#!/usr/bin/env python3
"""eval_shard.py — Stage 2 (truth + E37 mutation filter) and optional Lean kernel verification.

NEVER writes function bodies/source code to repair JSON files.
"""
from __future__ import annotations

import argparse
import collections
import importlib.util
import json
import os
import subprocess
import sys
import threading
from pathlib import Path
from typing import Any, Dict, List, Optional, Set

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import bridge_gen
import spec_filter

_LEAN_ENV_LOCK = threading.Lock()
_LEAN_ENV_CACHE: Dict[str, Optional[Dict[str, str]]] = {}


def _get_lean_env(lean_dir: Path) -> Optional[Dict[str, str]]:
    key = str(lean_dir.resolve())
    with _LEAN_ENV_LOCK:
        if key in _LEAN_ENV_CACHE:
            return _LEAN_ENV_CACHE[key]
        base_env = os.environ.copy()
        base_env["PATH"] = f"{os.path.expanduser('~/.elan/bin')}:{base_env.get('PATH', '')}"
        try:
            proc = subprocess.run(
                ["lake", "env", "printenv", "LEAN_PATH"],
                cwd=key,
                env=base_env,
                text=True,
                capture_output=True,
                timeout=30,
            )
            lean_path = (proc.stdout or "").strip()
            if proc.returncode == 0 and lean_path:
                cached = dict(base_env)
                cached["LEAN_PATH"] = lean_path
                _LEAN_ENV_CACHE[key] = cached
                return cached
        except Exception:
            pass
        _LEAN_ENV_CACHE[key] = None
        return None


def load_proposals_module(path: Path):
    spec = importlib.util.spec_from_file_location(f"proposals_{path.stem}", str(path))
    if spec is None or spec.loader is None:
        raise RuntimeError(f"Could not load proposals from {path}")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def load_checkpoint_keys(ckpt_path: Path) -> Set[str]:
    done: Set[str] = set()
    if not ckpt_path.exists():
        return done
    with open(ckpt_path, encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            try:
                rec = json.loads(line)
                if "key" in rec:
                    done.add(rec["key"])
            except Exception:
                continue
    return done


def verify_in_lean(py_file: str, qualname: str, co: Any, lean_dir: Path, timeout_s: int = 45) -> tuple[bool, str]:
    try:
        lean_src = bridge_gen.emit_lean_bridge_module(
            py_file, qualname, co, "PyLean.Bytecode.CheckTmp", has_external_spec=True
        )
    except Exception as e:
        return False, f"emit_err:{type(e).__name__}:{str(e)[:160]}"

    cached_env = _get_lean_env(lean_dir)
    if cached_env is not None:
        cmd = ["lean", "--stdin"]
        env = cached_env
    else:
        cmd = ["lake", "env", "lean", "--stdin"]
        env = os.environ.copy()
        env["PATH"] = f"{os.path.expanduser('~/.elan/bin')}:{env.get('PATH', '')}"

    try:
        proc = subprocess.run(
            cmd,
            cwd=str(lean_dir),
            env=env,
            input=lean_src,
            text=True,
            capture_output=True,
            timeout=timeout_s,
        )
    except subprocess.TimeoutExpired:
        return False, f"lean_timeout:{timeout_s}s"
    except Exception as e:
        return False, f"lean_exec_err:{type(e).__name__}:{str(e)[:160]}"

    if proc.returncode == 0 and "declaration uses `sorry`" not in (proc.stdout + proc.stderr):
        return True, ""
    raw_err = (proc.stderr or proc.stdout).strip()
    lines = raw_err.splitlines()
    err_idx = next((i for i, l in enumerate(lines) if "error:" in l or "error(" in l), 0)
    err_txt = " ".join(l.strip() for l in lines[err_idx:])
    return False, err_txt[:220]


def main() -> None:
    ap = argparse.ArgumentParser(description="Evaluate a blind spec shard against CPython 3.15.2 and Lean.")
    ap.add_argument("--repo-root", default="/tmp/bytecode-wp-wt")
    ap.add_argument("--meta", required=True)
    ap.add_argument("--proposals", required=True)
    ap.add_argument("--checkpoint", default="coverage/spec_pipeline_checkpoint.jsonl")
    ap.add_argument("--repair-out", default="")
    ap.add_argument("--summary-out", required=True)
    ap.add_argument("--verify-lean", action="store_true")
    ap.add_argument("--commit-checkpoint", action="store_true")
    ap.add_argument("--update-existing", action="store_true", help="Update existing checkpoint entries in place (preserving order, atomic write)")
    ap.add_argument("--timeout", type=int, default=3)
    ap.add_argument("--max-mutants", type=int, default=16)
    ap.add_argument("--lean-timeout", type=int, default=45)
    args = ap.parse_args()

    repo_root = Path(args.repo_root).resolve()
    lean_dir = repo_root / "lean"
    ckpt_path = Path(args.checkpoint)
    if not ckpt_path.is_absolute():
        ckpt_path = repo_root / ckpt_path

    metas = json.loads(Path(args.meta).read_text(encoding="utf-8"))
    mod = load_proposals_module(Path(args.proposals))
    proposals = getattr(mod, "PROPOSALS", {})
    skipped = getattr(mod, "SKIPPED", {})

    rows_out: List[Dict[str, Any]] = []
    repair_items: List[Dict[str, Any]] = []
    counts = collections.Counter()
    skip_reasons = collections.Counter()

    for m in metas:
        rid = m["id"]
        key = m["key"]
        pf = m["py_file"]
        nm = m["name"]

        if rid in skipped or rid not in proposals or proposals[rid] is None:
            reason = str(skipped.get(rid, "no_proposal"))
            counts["skip"] += 1
            skip_reasons[reason[:60]] += 1
            rows_out.append({
                "id": rid, "key": key, "py_file": pf, "name": nm,
                "status": "skip", "reason": reason,
                "truth_ok": False, "strong": False, "lean_verified": False,
            })
            continue

        fn, res_err = bridge_gen.resolve_py_fn(pf, nm)
        if fn is None:
            counts["resolve_fail"] += 1
            rows_out.append({
                "id": rid, "key": key, "py_file": pf, "name": nm,
                "status": "resolve_fail", "reason": res_err or "unknown",
                "truth_ok": False, "strong": False, "lean_verified": False,
            })
            continue

        spec_fn = proposals[rid]
        fr = spec_filter.run_spec_filter(fn, spec_fn, timeout_s=args.timeout, max_mutants=args.max_mutants)
        nt_total = len([k for k in fr.killed_kinds + fr.survived_kinds if k != "return_none"])
        nt_killed = len([k for k in fr.killed_kinds if k != "return_none"])
        nt_rate = (nt_killed / nt_total) if nt_total else fr.kill_rate
        strong = bool(fr.truth_ok and nt_killed >= 1 and nt_rate >= 0.5)

        if fr.truth_ok:
            counts["truth_ok"] += 1
        else:
            counts["truth_fail"] += 1

        rec: Dict[str, Any] = {
            "id": rid,
            "key": key,
            "py_file": pf,
            "name": nm,
            "status": "strong" if strong else ("weak" if fr.truth_ok else "truth_fail"),
            "truth_ok": fr.truth_ok,
            "truth_err": fr.truth_err,
            "all_killed": fr.killed,
            "all_total": fr.total_mutants,
            "nt_killed": nt_killed,
            "nt_total": nt_total,
            "nt_rate": round(nt_rate, 3),
            "strong": strong,
            "lean_verified": False,
            "lean_err": "",
        }

        if not strong:
            repair_items.append({
                "id": rid,
                "py_file": pf,
                "name": nm,
                "signature": m.get("signature", ""),
                "docstring": m.get("docstring", ""),
                "truth_ok": fr.truth_ok,
                "truth_err": fr.truth_err,
                "killed_kinds": fr.killed_kinds,
                "survived_kinds": fr.survived_kinds,
                "nt_killed": nt_killed,
                "nt_total": nt_total,
            })
        else:
            counts["strong"] += 1
            if args.verify_lean:
                ok_lean, lean_err = verify_in_lean(pf, nm, fn.__code__, lean_dir, timeout_s=args.lean_timeout)
                rec["lean_verified"] = ok_lean
                rec["lean_err"] = lean_err
                if ok_lean:
                    counts["lean_verified"] += 1
                else:
                    counts["lean_deferred"] += 1

        rows_out.append(rec)

    summary = {
        "meta": str(args.meta),
        "proposals": str(args.proposals),
        "total": len(metas),
        "counts": dict(counts),
        "top_skip_reasons": skip_reasons.most_common(10),
        "rows": rows_out,
    }
    Path(args.summary_out).write_text(json.dumps(summary, indent=2), encoding="utf-8")

    if args.repair_out:
        Path(args.repair_out).write_text(json.dumps(repair_items, indent=2), encoding="utf-8")

    if args.commit_checkpoint:
        ckpt_path.parent.mkdir(parents=True, exist_ok=True)
        if args.update_existing:
            existing_rows: List[Dict[str, Any]] = []
            idx_by_key: Dict[str, int] = {}
            if ckpt_path.exists():
                for line in ckpt_path.read_text(encoding="utf-8").splitlines():
                    line = line.strip()
                    if not line:
                        continue
                    rec = json.loads(line)
                    idx_by_key[rec["key"]] = len(existing_rows)
                    existing_rows.append(rec)
            updated_cnt = 0
            added_cnt = 0
            for r in rows_out:
                k = r["key"]
                if k in idx_by_key:
                    existing_rows[idx_by_key[k]] = r
                    updated_cnt += 1
                else:
                    idx_by_key[k] = len(existing_rows)
                    existing_rows.append(r)
                    added_cnt += 1
            uniq_keys = {rec["key"] for rec in existing_rows}
            assert len(uniq_keys) == len(existing_rows), (
                f"duplicate keys in checkpoint: {len(existing_rows)} vs {len(uniq_keys)}"
            )
            tmp_path = ckpt_path.with_suffix(ckpt_path.suffix + f".tmp.{os.getpid()}")
            tmp_path.write_text(
                "".join(json.dumps(rec) + "\n" for rec in existing_rows),
                encoding="utf-8",
            )
            os.replace(tmp_path, ckpt_path)
            print(
                f"Checkpoint updated atomically: {updated_cnt} replaced, +{added_cnt} added, "
                f"{len(existing_rows)} unique -> {ckpt_path}"
            )
        else:
            done = load_checkpoint_keys(ckpt_path)
            added = 0
            with open(ckpt_path, "a", encoding="utf-8") as cf:
                for r in rows_out:
                    if r["key"] in done:
                        continue
                    cf.write(json.dumps(r) + "\n")
                    added += 1
            print(f"Checkpoint updated: +{added} records -> {ckpt_path}")

    print(
        f"[{Path(args.meta).name}] total={len(metas)} skip={counts['skip']} "
        f"truth_ok={counts['truth_ok']} truth_fail={counts['truth_fail']} "
        f"strong={counts['strong']} lean_ok={counts['lean_verified']} lean_def={counts['lean_deferred']} "
        f"repair_items={len(repair_items)}"
    )
    sys.stdout.flush()
    sys.stderr.flush()
    os._exit(0)


if __name__ == "__main__":
    main()
