#!/usr/bin/env python3
"""verify_c_batch.py — Bounded Lean verification sweep for C-WP snippets.

Caches `LEAN_PATH` once and invokes `lean --stdin` directly with process-group
kills (`start_new_session=True` + `os.killpg(SIGKILL)`) on timeout so orphan
`lean --stdin` processes can NEVER accumulate.
"""
from __future__ import annotations

import argparse
import concurrent.futures
import json
import os
import pathlib
import signal
import subprocess
import sys
import threading
import time
from typing import Any, Dict, List, Optional

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
SCRIPT_DIR = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(SCRIPT_DIR))
import extract_c_ast  # type: ignore  # noqa: E402
import gen_c_wp  # type: ignore  # noqa: E402

HEADER = (
    "import PyLean.Registry\n"
    "import PyLean.CWP.Syntax\n"
    "import PyLean.CWP.Semantics\n"
    "import PyLean.CWP.WP\n"
    "import PyLean.CWP.WPTactic\n"
    "import PyLean.CWP.WPExt\n"
    "import PyLean.CWP.WPLoop\n"
    "import PyLean.CWP.WPLoopV3\n"
    "open PyLean.Registry PyLean.CWP\n\n"
)

_CACHED_ENV: Optional[Dict[str, str]] = None
_CACHED_LEAN_BIN: Optional[str] = None
_ENV_LOCK = threading.Lock()


def _get_lean_cmd_and_env() -> tuple[str, Dict[str, str]]:
    global _CACHED_ENV, _CACHED_LEAN_BIN
    with _ENV_LOCK:
        if _CACHED_ENV is None or _CACHED_LEAN_BIN is None:
            env = dict(os.environ)
            env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + env.get("PATH", "")
            lp = subprocess.check_output(
                ["lake", "env", "printenv", "LEAN_PATH"],
                cwd=str(REPO_ROOT / "lean"),
                env=env,
                text=True,
                timeout=30,
            ).strip()
            lb = subprocess.check_output(
                ["lake", "env", "which", "lean"],
                cwd=str(REPO_ROOT / "lean"),
                env=env,
                text=True,
                timeout=30,
            ).strip()
            env["LEAN_PATH"] = lp
            _CACHED_ENV = env
            _CACHED_LEAN_BIN = lb
        return _CACHED_LEAN_BIN, _CACHED_ENV


def _run_lean_stdin(src: str, timeout_s: int) -> tuple[int, str, str, bool]:
    lean_bin, env = _get_lean_cmd_and_env()
    proc = subprocess.Popen(
        [lean_bin, "--stdin"],
        cwd=str(REPO_ROOT / "lean"),
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        env=env,
        start_new_session=True,
    )
    try:
        out, err = proc.communicate(input=src, timeout=timeout_s)
        return proc.returncode, out, err, False
    except subprocess.TimeoutExpired:
        try:
            os.killpg(proc.pid, signal.SIGKILL)
        except OSError:
            pass
        try:
            proc.communicate(timeout=5)
        except Exception:
            pass
        return -1, "", f"lean_timeout:{timeout_s}s", True


def verify_one_snippet(snip: Dict[str, Any], timeout_s: int = 30) -> tuple[bool, str]:
    rc, out, err, timed_out = _run_lean_stdin(HEADER + snip["code"], timeout_s=timeout_s)
    if rc == 0:
        return True, ""
    if timed_out:
        return False, f"lean_timeout:{timeout_s}s"
    msg = (err or out).strip().replace("\n", " ")[:260]
    return False, msg


def verify_batch_fast(snips: List[Dict[str, Any]], timeout_s: int = 30) -> List[Dict[str, Any]]:
    if not snips:
        return []
    combined = HEADER + "\n".join(s["code"] for s in snips)
    eff_timeout = timeout_s if len(snips) == 1 else min(60, timeout_s + 2 * len(snips))
    rc, out, err, timed_out = _run_lean_stdin(combined, timeout_s=eff_timeout)
    if rc == 0:
        return [dict(s, ok=True, err="") for s in snips]
    if len(snips) == 1:
        msg = f"lean_timeout:{eff_timeout}s" if timed_out else (err or out).strip().replace("\n", " ")[:260]
        return [dict(snips[0], ok=False, err=msg)]
    mid = len(snips) // 2
    return verify_batch_fast(snips[:mid], timeout_s=timeout_s) + verify_batch_fast(snips[mid:], timeout_s=timeout_s)


def run_files(files: List[str], out_jsonl: pathlib.Path, workers: int = 2, timeout_s: int = 30, batch_size: int = 16, status_filter: str = "todo") -> Dict[str, Any]:
    out_jsonl.parent.mkdir(parents=True, exist_ok=True)
    lock = threading.Lock()
    stats = {"files": 0, "extracted": 0, "synthesized": 0, "ok": 0, "fail": 0, "no_spec": 0, "le50_ext": 0, "le50_syn": 0, "le50_ok": 0}
    st_flt = None if status_filter == "all" else status_filter

    done_keys = set()
    if out_jsonl.exists():
        for ln in out_jsonl.read_text(encoding="utf-8").splitlines():
            if ln.strip():
                try:
                    r = json.loads(ln)
                    done_keys.add((r["file"], r["line"], r["name"]))
                except Exception:
                    pass

    all_snips: List[Dict[str, Any]] = []
    no_spec_recs: List[Dict[str, Any]] = []
    for rel in files:
        res = extract_c_ast.extract_file(rel, status_filter=st_flt)
        stats["files"] += 1
        for ir in res.get("extracted", []):
            key = (ir["file"], int(ir["line"]), ir["name"])
            if key in done_keys:
                continue
            stats["extracted"] += 1
            if ir["lines"] <= 50:
                stats["le50_ext"] += 1
            lname = gen_c_wp.safe_ident(f"c_{ir['file']}_{ir['name']}_L{ir['line']}")
            snip = gen_c_wp.emit_entry_snippet(ir, lname)
            if snip is None:
                stats["no_spec"] += 1
                no_spec_recs.append({
                    "id": gen_c_wp.entry_id(ir["file"], int(ir["line"]), ir["name"]),
                    "file": ir["file"], "line": int(ir["line"]), "endline": int(ir["endline"]),
                    "name": ir["name"], "lines": ir["lines"], "has_loop": ir["has_loop"],
                    "status": "no_spec", "ok": False, "err": "needs_spec",
                })
            else:
                stats["synthesized"] += 1
                if ir["lines"] <= 50:
                    stats["le50_syn"] += 1
                snip["lines"] = ir["lines"]
                snip["has_loop"] = ir["has_loop"]
                all_snips.append(snip)

    if no_spec_recs:
        with out_jsonl.open("a", encoding="utf-8") as fh:
            for r in no_spec_recs:
                fh.write(json.dumps(r) + "\n")

    batches = [all_snips[i : i + batch_size] for i in range(0, len(all_snips), batch_size)]

    def _run_batch(b: List[Dict[str, Any]]) -> None:
        results = verify_batch_fast(b, timeout_s=timeout_s)
        with lock:
            with out_jsonl.open("a", encoding="utf-8") as fh:
                for r in results:
                    rec = {
                        "id": r["id"], "file": r["file"], "line": r["line"], "endline": r["endline"],
                        "name": r["name"], "lean_name": r["lean_name"], "lines": r.get("lines", 0),
                        "has_loop": r.get("has_loop", False),
                        "status": "proven" if r["ok"] else "lean_fail",
                        "ok": r["ok"], "err": r.get("err", ""),
                    }
                    if r["ok"]:
                        rec["code"] = r["code"]
                        rec["entry_lit"] = r["entry_lit"]
                        rec["statement"] = r["statement"]
                        rec["source"] = r["source"]
                        stats["ok"] += 1
                        if r.get("lines", 999) <= 50:
                            stats["le50_ok"] += 1
                    else:
                        stats["fail"] += 1
                    fh.write(json.dumps(rec) + "\n")

    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as ex:
        list(ex.map(_run_batch, batches))

    return stats


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("files", nargs="*")
    ap.add_argument("--files-list", default="")
    ap.add_argument("--out", required=True)
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--lean-timeout", type=int, default=30)
    ap.add_argument("--batch-size", type=int, default=16)
    ap.add_argument("--status", default="todo")
    args = ap.parse_args()

    files = list(args.files)
    if args.files_list:
        files.extend(ln.strip() for ln in pathlib.Path(args.files_list).read_text().splitlines() if ln.strip())
    t0 = time.time()
    stats = run_files(files, pathlib.Path(args.out), workers=args.workers, timeout_s=args.lean_timeout, batch_size=args.batch_size, status_filter=args.status)
    stats["wall_s"] = round(time.time() - t0, 1)
    print(json.dumps(stats))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
