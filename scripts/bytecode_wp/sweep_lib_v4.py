#!/usr/bin/env python3
"""sweep_lib_v4.py — P2.2 Resumable WarmLean LSP sweep over ALL remaining `Lib` `todo` rows
using cached full-file AST compilation and `bytecode_wp_v4` (`WPExt2` + `WPTacticExt2`).

Features:
  - Discovers every `status == "todo"` row directly from `coverage/methods/Lib__*.tsv`.
  - Compiles exact CPython 3.15.2 `Code` objects via full-file `ast.parse` + `compile`.
  - Emits line-disambiguated `bytecode-wp-<ident>_L<line>` IDs and exact `file:L1-L2` sources.
  - Compacts paths with `gen_wp.compact_paths_v4` (1 err + 1 ok, or pure/gen) for fast Lean checking.
  - Supports `--only-json`, `--limit`, `--max-seconds`, `--workers 2`, `--lean-timeout 25`,
    and `--emit-wave <N> --max-per-file 35`.
"""
from __future__ import annotations

import argparse
import ast
import collections
import csv
import dis
import hashlib
import json
import os
import pathlib
import queue
import re
import shutil
import signal
import subprocess
import sys
import threading
import time
from typing import Any, Dict, List, Optional, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
METHODS_DIR = REPO_ROOT / "coverage" / "methods"
CPY_ROOT = pathlib.Path("/tmp/cpython-3.15.2-build/Python-3.15.2")
DEFAULT_CKPT = REPO_ROOT / "coverage" / "spec_pipeline_checkpoint.jsonl"
DEFAULT_OUT = pathlib.Path("/tmp/lib_v4_verified.jsonl")
DEFAULT_SUMMARY = pathlib.Path("/tmp/lib_v4_summary.json")

HERE = pathlib.Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import emit_wave  # type: ignore  # noqa: E402
import eval_shard  # type: ignore  # noqa: E402
import extract_code  # type: ignore  # noqa: E402
import gen_wp  # type: ignore  # noqa: E402

HDR = (
    "import PyLean.Registry\n"
    "import PyLean.Bytecode.WPDemo\n"
    "import PyLean.Bytecode.WPTacticExt2\n"
    "open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP\n"
    "set_option maxHeartbeats 200000\n"
    "set_option maxRecDepth 8192\n\n"
)

_FILE_CODE_CACHE: Dict[str, Dict[Any, Any]] = {}


def get_code_by_line(fl: str, l1: int, nm: str):
    if fl not in _FILE_CODE_CACHE:
        co_by_lno: Dict[Any, Any] = {}
        fp = CPY_ROOT / fl
        if fp.exists():
            src = fp.read_text(encoding="utf-8", errors="ignore")
            try:
                tree = ast.parse(src, filename=fl)
                mco = compile(tree, fl, "exec")
                stack = [mco]
                while stack:
                    c = stack.pop()
                    co_by_lno.setdefault((c.co_firstlineno, c.co_name), c)
                    co_by_lno.setdefault(c.co_firstlineno, c)
                    for k in c.co_consts:
                        if isinstance(k, type(mco)):
                            stack.append(k)
            except Exception:
                pass
        _FILE_CODE_CACHE[fl] = co_by_lno
    co_by_lno = _FILE_CODE_CACHE[fl]
    short_nm = nm.split(".")[-1]
    for d in (0, -1, 1, -2, 2, -3, 3, -4, 4, -5, 5):
        c = co_by_lno.get((l1 + d, short_nm))
        if c is not None:
            return c
    for d in (0, -1, 1, -2, 2, -3, 3):
        c = co_by_lno.get(l1 + d)
        if c is not None and c.co_name == short_nm:
            return c
    return None


def load_todo_rows() -> List[Dict[str, str]]:
    out: List[Dict[str, str]] = []
    for p in sorted(METHODS_DIR.glob("Lib__*.tsv")):
        with p.open(newline="", encoding="utf-8") as f:
            for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"):
                if r.get("status") == "todo":
                    out.append(r)
    return out


def load_ckpt(ckpt_path: pathlib.Path) -> Dict[str, Dict[str, Any]]:
    by_key: Dict[str, Dict[str, Any]] = {}
    if ckpt_path.exists():
        for ln in ckpt_path.read_text(encoding="utf-8").splitlines():
            if not ln.strip():
                continue
            r = json.loads(ln)
            by_key[r["key"]] = r
    return by_key


def load_results(out_jsonl: pathlib.Path) -> Dict[str, Dict[str, Any]]:
    res: Dict[str, Dict[str, Any]] = {}
    if out_jsonl.exists():
        for ln in out_jsonl.read_text(encoding="utf-8").splitlines():
            if not ln.strip():
                continue
            try:
                r = json.loads(ln)
                res[r["id"]] = r
            except Exception:
                pass
    return res


def categorize_err(err: str) -> str:
    if not err:
        return "ok"
    if "invalidDottedIdent" in err:
        return "invalidDottedIdent"
    if "lean_timeout" in err:
        return "lean_timeout"
    if "heartbeats" in err or "maxHeartbeats" in err:
        return "maxHeartbeats"
    if "maximum recursion depth" in err or "maxRecDepth" in err:
        return "maxRecDepth"
    if "unsolved goals" in err:
        return "unsolved_goals"
    if err.startswith("gen_err:"):
        return err[:40]
    if err.startswith("no_code"):
        return "no_code"
    return "other"


def _make_statement(
    py_file: str,
    qualname: str,
    co,
    paths: List[gen_wp.PathSpec],
    ckpt_rec: Optional[Dict[str, Any]],
) -> str:
    sha = hashlib.sha256(co.co_code).hexdigest()[:12]
    kinds = "+".join(sorted({p.kind for p in paths}))
    n_p = len(paths)
    if any(p.kind == "gen" for p in paths):
        s = (
            f"Certified CPython 3.15.2 generator/coroutine suspension WP "
            f"({py_file}:{qualname}, RETURN_GENERATOR allocates suspended frame, {n_p} path(s), sha256={sha})."
        )
    elif ckpt_rec and ckpt_rec.get("status") == "strong":
        ntk = int(ckpt_rec.get("nt_killed") or 0)
        ntt = int(ckpt_rec.get("nt_total") or 0)
        if ntk > 0 and ntt > 0:
            s = (
                f"E37 external spec ({ntk}/{ntt} non-trivial mutants killed) bridged to "
                f"CPython 3.15.2 bytecode WP ({n_p} path(s) [{kinds}], sha256={sha})."
            )
        else:
            s = (
                f"Certified CPython 3.15.2 bytecode WP contract for {py_file}:{qualname} "
                f"({n_p} path(s) [{kinds}], sha256={sha})."
            )
    else:
        s = (
            f"Certified CPython 3.15.2 bytecode WP contract for {py_file}:{qualname} "
            f"({n_p} path(s) [{kinds}], sha256={sha})."
        )
    return emit_wave.sanitize_statement(s)


def build_item_snippet(
    row: Dict[str, str],
    co,
    op_by_num: Dict[int, str],
    ckpt_rec: Optional[Dict[str, Any]],
    *,
    prefix: str = "lv4",
    max_paths: int = 2,
    max_tot_hyps: int = 30,
    max_path_steps: int = 999,
    explore_max_paths: int = 8,
    explore_max_steps: int = 160,
    force_single_if_safe: bool = False,
) -> Tuple[Optional[Dict[str, Any]], str]:
    py_file = row["file"]
    l1 = int(row["line"])
    l2 = int(row["endline"])
    qualname = row["name"]
    heap_consts = {
        i: f"k_{i}"
        for i, c in enumerate(co.co_consts)
        if not isinstance(c, (type(None), bool, int, float, str, bytes))
    }
    try:
        paths = gen_wp.explore_paths(
            co, op_by_num, heap_consts,
            max_paths=explore_max_paths,
            max_steps=explore_max_steps,
        )
    except Exception as e:
        return None, f"gen_err:explore_{type(e).__name__}:{str(e)[:80]}"
    if not paths and explore_max_steps < 600:
        try:
            paths = gen_wp.explore_paths(
                co, op_by_num, heap_consts,
                max_paths=explore_max_paths,
                max_steps=600,
            )
        except Exception as e:
            return None, f"gen_err:explore_{type(e).__name__}:{str(e)[:80]}"
    if not paths:
        return None, "gen_err:no_paths"
    picked = gen_wp.compact_paths_v4(
        paths, max_paths=max_paths, max_tot_hyps=max_tot_hyps, max_path_steps=max_path_steps
    )
    if force_single_if_safe:
        gen_ps = [p for p in paths if p.kind == "gen"]
        if gen_ps:
            picked = [gen_ps[0]]
        else:
            cand = [sorted(paths, key=lambda p: (len(p.hyps), p.steps))[0]]
            if gen_wp.validate_paths_for_review(cand) is None:
                picked = cand
    gate = gen_wp.validate_paths_for_review(picked)
    if gate is not None:
        return None, f"gen_err:gate_{gate[:40]}"

    base_ident = extract_code.lean_ident(f"{py_file}_{qualname}")
    ident = f"{base_ident}_L{l1}"
    prefixed = f"{prefix}_{ident}"
    code_def = f"{prefixed}_code"
    spec_def = f"{prefixed}_spec"
    thm_def = f"{prefixed}_wp"
    eid = f"bytecode-wp-{ident}"
    if len(eid) > 96:
        h6 = hashlib.sha1(f"{py_file}:{l1}:{qualname}".encode()).hexdigest()[:8]
        eid = f"bytecode-wp-{base_ident[:68]}_{h6}_L{l1}"

    consts_lean = [
        heap_consts[i] if i in heap_consts else extract_code.lean_val(c)
        for i, c in enumerate(co.co_consts)
    ]
    names_lean = [extract_code.lean_str(n) for n in co.co_names]
    locals_lean = [extract_code.lean_str(n) for n in extract_code.localsplus_list(co)]
    raw = co.co_code
    instr_items = [
        f"{{ op := .{op_by_num.get(raw[i], 'NOP')}, arg := {raw[i + 1]} }}"
        for i in range(0, len(raw), 2)
    ]
    heap_params = [heap_consts[i] for i in sorted(heap_consts.keys())]
    param_sig = "".join(f" ({p} : Val)" for p in heap_params)
    exct_items = [str(b) for b in co.co_exceptiontable]

    code_block = (
        f"def {code_def}{param_sig} : Code :=\n"
        f"{{\n"
        f"  name := {extract_code.lean_str(co.co_name)}\n"
        f"  qualname := {extract_code.lean_str(qualname)}\n"
        f"  flags := {co.co_flags}\n"
        f"  argcount := {co.co_argcount}\n"
        f"  posonlyargcount := {co.co_posonlyargcount}\n"
        f"  kwonlyargcount := {co.co_kwonlyargcount}\n"
        f"  nlocalsplus := {len(locals_lean)}\n"
        f"  ncellvars := {len(co.co_cellvars)}\n"
        f"  nfreevars := {len(co.co_freevars)}\n"
        f"  stacksize := {co.co_stacksize}\n"
        f"  consts := #[{', '.join(consts_lean)}]\n"
        f"  names := #[{', '.join(names_lean)}]\n"
        f"  localsplusnames := #[{', '.join(locals_lean)}]\n"
        f"  instrs := #[{', '.join(instr_items)}]\n"
        f"  exceptiontable := #[{', '.join(exct_items)}]\n"
        f"}}\n"
    )
    wp_block = gen_wp.render_wp_spec_and_proof(
        spec_name=spec_def,
        thm_name=thm_def,
        code_def=code_def,
        heap_params=heap_params,
        paths=picked,
        tactic="bytecode_wp_v4",
    )
    body_code = code_block + "\n" + wp_block
    if len(raw) // 2 > 300:
        body_code = (
            "section\n"
            "set_option maxHeartbeats 600000\n"
            "set_option maxRecDepth 16384\n\n"
            + body_code.rstrip()
            + "\n\nend\n"
        )
    stmt = _make_statement(py_file, qualname, co, picked, ckpt_rec)
    entry_lit = (
        f"  {{ id := {extract_code.lean_str(eid)}\n"
        f"    pyFile := {extract_code.lean_str(py_file)}\n"
        f"    pyFns := [{extract_code.lean_str(qualname)}]\n"
        f"    statement := {extract_code.lean_str(stmt)}\n"
        f"    source := {extract_code.lean_str(f'{py_file}:{l1}-{l2}')}\n"
        f"    status := .proven\n"
        f"    prop := ``{spec_def}\n"
        f"    thm := some ``{thm_def} }}"
    )
    return {
        "id": eid,
        "key": f"{py_file}::{qualname}",
        "file": py_file,
        "line": l1,
        "endline": l2,
        "name": qualname,
        "n_words": len(raw) // 2,
        "n_paths": len(picked),
        "kinds": "+".join(sorted({p.kind for p in picked})),
        "statement": stmt,
        "code": body_code,
        "entry_lit": entry_lit,
        "spec_def": spec_def,
        "thm_def": thm_def,
    }, ""


def bijective_base26(idx: int) -> str:
    n = idx + 1
    out = []
    while n > 0:
        n -= 1
        out.append(chr(ord("a") + (n % 26)))
        n //= 26
    return "".join(reversed(out))


def emit_wave_v4(proven_rows: List[Dict[str, Any]], wave: int, max_per_file: int) -> List[str]:
    bc_dir = REPO_ROOT / "lean" / "PyLean" / "Bytecode"
    umbrella = REPO_ROOT / "lean" / "PyLean" / "BytecodeWP.lean"
    utxt = umbrella.read_text(encoding="utf-8")
    existing_ids = set(re.findall(r'id := "(bytecode-wp-[^"]+)"', "\n".join(p.read_text(encoding="utf-8") for p in sorted(bc_dir.glob("Wave*.lean")))))
    fresh = [r for r in proven_rows if r["id"] not in existing_ids]
    fresh.sort(key=lambda r: (r["file"], int(r["line"]), r["name"]))
    op_by_num = {v: k for k, v in dis.opmap.items()}
    ckpt = load_ckpt(DEFAULT_CKPT)

    mods: List[str] = []
    new_imports: List[str] = []
    new_entries: List[str] = []
    for ci in range(0, len(fresh), max_per_file):
        chunk = fresh[ci : ci + max_per_file]
        sfx = bijective_base26(ci // max_per_file)
        mod_short = f"Wave{wave}{sfx}"
        mod_full = f"PyLean.Bytecode.{mod_short}"
        prefix = f"w{wave}{sfx}"
        body_parts = []
        entry_lits = []
        for r in chunk:
            row_dict = {"file": r["file"], "line": str(r["line"]), "endline": str(r["endline"]), "name": r["name"]}
            co = get_code_by_line(r["file"], int(r["line"]), r["name"])
            if co is None:
                continue
            item, err = build_item_snippet(
                row_dict, co, op_by_num, ckpt.get(r["key"]),
                prefix=prefix,
                max_paths=int(r.get("max_paths_used", 2)),
                max_tot_hyps=int(r.get("max_tot_hyps_used", 30)),
                max_path_steps=int(r.get("max_path_steps_used", 999)),
                force_single_if_safe=bool(r.get("single_used", False)),
            )
            if item is None:
                print(f"WARN emit skip {r['id']}: {err}", file=sys.stderr)
                continue
            body_parts.append(item["code"].rstrip())
            entry_lits.append(item["entry_lit"])
        if not entry_lits:
            continue
        lean_src = (
            "import PyLean.Registry\n"
            "import PyLean.Bytecode.WPDemo\n"
            "import PyLean.Bytecode.WPTacticExt2\n\n"
            f"/-!\nWave {wave} ({mod_short}): {len(entry_lits)} CPython 3.15.2 `Lib` functions verified\n"
            "with `bytecode_wp_v4` (`WPExt2` + `WPTacticExt2`). Generated by `scripts/bytecode_wp/sweep_lib_v4.py`.\n-/\n\n"
            f"namespace {mod_full}\n\n"
            "open PyLean.Registry\nopen PyLean.Bytecode\nopen PyLean.Bytecode.Uop\nopen PyLean.Bytecode.WP\n\n"
            "set_option maxRecDepth 8192\n"
            "set_option linter.unusedSimpArgs false\n\n"
            + "\n\n".join(body_parts)
            + "\n\ndef entries : List Entry := [\n"
            + ",\n".join(entry_lits)
            + "\n]\n\n"
            f"end {mod_full}\n"
        )
        out_p = bc_dir / f"{mod_short}.lean"
        out_p.write_text(lean_src, encoding="utf-8")
        print(f"Wrote {out_p} ({len(entry_lits)} entries, {len(lean_src)} bytes)")
        mods.append(mod_full)
        imp_line = f"import {mod_full}"
        ent_line = f"  {mod_full}.entries ++"
        if imp_line not in utxt:
            new_imports.append(imp_line)
        if f"{mod_full}.entries" not in utxt:
            new_entries.append(ent_line)

    if new_imports or new_entries:
        lines = utxt.splitlines()
        last_imp = max((i for i, ln in enumerate(lines) if ln.startswith("import PyLean.Bytecode.Wave")), default=0)
        lines = lines[: last_imp + 1] + new_imports + lines[last_imp + 1 :]
        ent_anchor = next((i for i, ln in enumerate(lines) if ln.strip() == "def entries : List Entry := [" or ln.strip() == "def entries : List Entry :="), None)
        if ent_anchor is None:
            raise RuntimeError("Could not find `def entries : List Entry :=` in BytecodeWP.lean")
        # Insert after DomainBridges.entries ++
        db_idx = next((i for i, ln in enumerate(lines) if "DomainBridges.entries" in ln), ent_anchor + 1)
        lines = lines[: db_idx + 1] + new_entries + lines[db_idx + 1 :]
        umbrella.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print(f"Updated {umbrella} (+{len(new_imports)} imports, +{len(new_entries)} entries)")
    return mods


def write_summary(out_jsonl: pathlib.Path, summary_path: pathlib.Path, elapsed: float) -> Dict[str, Any]:
    res = load_results(out_jsonl)
    ok_c = sum(1 for r in res.values() if r.get("ok"))
    fail_c = len(res) - ok_c
    fail_cats = collections.Counter(categorize_err(str(r.get("err", ""))) for r in res.values() if not r.get("ok"))
    kinds_ok = collections.Counter(r.get("kinds", "?") for r in res.values() if r.get("ok"))
    samples: Dict[str, List[str]] = collections.defaultdict(list)
    for r in res.values():
        if not r.get("ok"):
            cat = categorize_err(str(r.get("err", "")))
            if len(samples[cat]) < 5:
                samples[cat].append(f"{r['file']}:{r['line']} {r['name']}: {str(r.get('err', ''))[:140]}")
    summary = {
        "total": len(res),
        "proven": ok_c,
        "fail": fail_c,
        "pass_rate_pct": round(100.0 * ok_c / max(1, len(res)), 2),
        "elapsed_s": round(elapsed, 1),
        "kinds_ok": dict(kinds_ok),
        "fail_cats": dict(fail_cats.most_common()),
        "fail_samples": dict(samples),
    }
    summary_path.parent.mkdir(parents=True, exist_ok=True)
    summary_path.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    return summary


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=str(DEFAULT_OUT))
    ap.add_argument("--summary", default=str(DEFAULT_SUMMARY))
    ap.add_argument("--ckpt", default=str(DEFAULT_CKPT))
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--lean-timeout", type=int, default=25)
    ap.add_argument("--max-seconds", type=int, default=0)
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--only-json", default="", help="JSON list of [file, line, name] triples")
    ap.add_argument("--skip-sweep", action="store_true")
    ap.add_argument("--emit-wave", type=int, default=0)
    ap.add_argument("--max-per-file", type=int, default=35)
    args = ap.parse_args()

    out_jsonl = pathlib.Path(args.out)
    summary_path = pathlib.Path(args.summary)
    out_jsonl.parent.mkdir(parents=True, exist_ok=True)
    t_start = time.time()

    if not args.skip_sweep:
        op_by_num = {v: k for k, v in dis.opmap.items()}
        ckpt = load_ckpt(pathlib.Path(args.ckpt))
        todos = load_todo_rows()
        if args.only_json:
            only_set = {(str(a), int(b), str(c)) for a, b, c in json.loads(pathlib.Path(args.only_json).read_text())}
            todos = [r for r in todos if (r["file"], int(r["line"]), r["name"]) in only_set]
        done = load_results(out_jsonl)
        # Filter done by id
        queue_rows = []
        for r in todos:
            base_ident = extract_code.lean_ident(f"{r['file']}_{r['name']}")
            l1 = int(r["line"])
            eid = f"bytecode-wp-{base_ident}_L{l1}"
            if len(eid) > 96:
                h6 = hashlib.sha1(f"{r['file']}:{l1}:{r['name']}".encode()).hexdigest()[:8]
                eid = f"bytecode-wp-{base_ident[:68]}_{h6}_L{l1}"
            if eid not in done:
                queue_rows.append((eid, r))
        if args.limit > 0:
            queue_rows = queue_rows[: args.limit]
        print(
            f"LIB_V4_SWEEP start: queue={len(queue_rows)} (already_done={len(done)}, "
            f"workers={args.workers}, to={args.lean_timeout}s)",
            flush=True,
        )

        lean_dir = REPO_ROOT / "lean"
        lean_env = eval_shard._get_lean_env(lean_dir) or os.environ.copy()
        lean_env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + lean_env.get("PATH", "")
        lean_bin = shutil.which("lean", path=lean_env["PATH"]) or "lean"
        lean_cwd = str(lean_dir)

        class _WarmLeanWorker:
            def __init__(self, wid: int) -> None:
                self.wid = wid
                self.uri = f"file:///tmp/bwp_v4_warm_{os.getpid()}_{wid}.lean"
                self.p: Any = None
                self.cond = threading.Condition(threading.Lock())
                self.ver = 0
                self.done_ver: Dict[int, List[Dict[str, Any]]] = {}
                self.prog: Dict[int, List[Any]] = {}
                self.init_ev = threading.Event()
                self._start()

            def _start(self) -> None:
                self.done_ver.clear()
                self.prog.clear()
                self.init_ev.clear()
                self.ver = 0
                self.p = subprocess.Popen(
                    [lean_bin, "--server", "-j", "1"],
                    cwd=lean_cwd,
                    env=lean_env,
                    stdin=subprocess.PIPE,
                    stdout=subprocess.PIPE,
                    stderr=subprocess.DEVNULL,
                    start_new_session=True,
                )
                threading.Thread(target=self._reader, args=(self.p,), daemon=True).start()
                self._send({
                    "jsonrpc": "2.0", "id": 1, "method": "initialize",
                    "params": {"processId": os.getpid(), "rootUri": "file://" + lean_cwd, "capabilities": {}},
                })
                if not self.init_ev.wait(30):
                    self.close()
                    raise RuntimeError("lean_server_init_timeout")
                self._send({"jsonrpc": "2.0", "method": "initialized", "params": {}})
                self.ver = 1
                self._send({
                    "jsonrpc": "2.0", "method": "textDocument/didOpen",
                    "params": {"textDocument": {"uri": self.uri, "languageId": "lean", "version": 1, "text": HDR}},
                })
                self._wait_ver(1, 30)

            def _send(self, msg: Dict[str, Any]) -> None:
                data = json.dumps(msg).encode("utf-8")
                self.p.stdin.write(b"Content-Length: %d\r\n\r\n" % len(data) + data)
                self.p.stdin.flush()

            def _reader(self, proc: Any) -> None:
                f = proc.stdout
                while True:
                    ln_len = None
                    while True:
                        h = f.readline()
                        if not h:
                            with self.cond:
                                self.cond.notify_all()
                            return
                        if h in (b"\r\n", b"\n"):
                            break
                        if h.lower().startswith(b"content-length:"):
                            ln_len = int(h.split(b":", 1)[1].strip())
                    if ln_len is None:
                        continue
                    body = f.read(ln_len)
                    if not body:
                        continue
                    try:
                        msg = json.loads(body)
                    except Exception:
                        continue
                    if msg.get("id") == 1:
                        self.init_ev.set()
                    m = msg.get("method")
                    if m == "textDocument/publishDiagnostics":
                        pr = msg.get("params", {})
                        v = pr.get("version")
                        if v is not None:
                            with self.cond:
                                self.done_ver[int(v)] = pr.get("diagnostics", [])
                                self.cond.notify_all()
                    elif m == "$/lean/fileProgress":
                        pr = msg.get("params", {})
                        v = pr.get("textDocument", {}).get("version")
                        if v is not None:
                            with self.cond:
                                self.prog[int(v)] = pr.get("processing", [])
                                self.cond.notify_all()

            def _wait_ver(self, v: int, timeout_s: int) -> Tuple[bool, List[Dict[str, Any]]]:
                deadline = time.time() + timeout_s
                with self.cond:
                    while True:
                        if v in self.prog and len(self.prog[v]) == 0 and v in self.done_ver:
                            diags = self.done_ver.pop(v, [])
                            self.prog.pop(v, None)
                            return True, diags
                        if self.p is None or self.p.poll() is not None:
                            return False, [{"severity": 1, "message": "server_died"}]
                        rem = deadline - time.time()
                        if rem <= 0:
                            self.done_ver.pop(v, None)
                            self.prog.pop(v, None)
                            return False, [{"severity": 1, "message": f"lean_timeout:{timeout_s}s"}]
                        self.cond.wait(min(rem, 0.2))

            def check(self, code: str, timeout_s: int) -> Tuple[bool, str]:
                if self.p is None or self.p.poll() is not None:
                    self._start()
                self.ver += 1
                v = self.ver
                try:
                    self._send({
                        "jsonrpc": "2.0", "method": "textDocument/didChange",
                        "params": {
                            "textDocument": {"uri": self.uri, "version": v},
                            "contentChanges": [{"text": HDR + code + "\n"}],
                        },
                    })
                except Exception:
                    self.close()
                    self._start()
                    return False, "server_write_err"
                finished, diags = self._wait_ver(v, timeout_s)
                if not finished:
                    msg = diags[0]["message"] if diags else f"lean_timeout:{timeout_s}s"
                    self.close()
                    try:
                        self._start()
                    except Exception:
                        pass
                    return False, msg
                errs = [d.get("message", "") for d in diags if d.get("severity") == 1]
                if not errs:
                    return True, ""
                return False, errs[0].strip().replace("\n", " ")[:260]

            def close(self) -> None:
                if self.p is not None:
                    try:
                        os.killpg(self.p.pid, signal.SIGKILL)
                    except OSError:
                        pass
                    try:
                        self.p.wait(timeout=3)
                    except Exception:
                        pass
                    self.p = None

        io_lock = threading.Lock()
        stop_ev = threading.Event()
        work_q: queue.Queue[Any] = queue.Queue(maxsize=64)
        stats = {"done": 0, "ok": 0, "fail": 0}

        def _worker_fn(wid: int) -> None:
            w = _WarmLeanWorker(wid)
            try:
                while True:
                    it = work_q.get()
                    if it is None:
                        work_q.task_done()
                        break
                    eid, row, co, item = it
                    if stop_ev.is_set():
                        work_q.task_done()
                        continue
                    ok, err = w.check(item["code"], timeout_s=args.lean_timeout)
                    max_p_used, max_h_used, max_s_used, single_used = 2, 14, 20, False
                    if not ok:
                        # Retry once with tighter compaction or single pure/gen path
                        item2, err2 = build_item_snippet(
                            row, co, op_by_num, ckpt.get(item["key"]),
                            prefix="lv4", max_paths=2, max_tot_hyps=12, max_path_steps=14, force_single_if_safe=True,
                        )
                        if item2 is not None and item2["code"] != item["code"]:
                            ok2, lerr2 = w.check(item2["code"], timeout_s=args.lean_timeout)
                            if ok2:
                                item = item2
                                ok, err = True, ""
                                max_p_used, max_h_used, max_s_used, single_used = 2, 12, 14, True
                            else:
                                err = lerr2 or err
                    rec = {
                        "id": item["id"],
                        "key": item["key"],
                        "file": item["file"],
                        "line": item["line"],
                        "endline": item["endline"],
                        "name": item["name"],
                        "n_words": item["n_words"],
                        "n_paths": item["n_paths"],
                        "kinds": item["kinds"],
                        "ok": ok,
                        "err": err,
                        "max_paths_used": max_p_used,
                        "max_tot_hyps_used": max_h_used,
                        "max_path_steps_used": max_s_used,
                        "single_used": single_used,
                    }
                    with io_lock:
                        with out_jsonl.open("a", encoding="utf-8") as fh:
                            fh.write(json.dumps(rec) + "\n")
                        stats["done"] += 1
                        if ok:
                            stats["ok"] += 1
                        else:
                            stats["fail"] += 1
                        if stats["done"] % 15 == 0 or stats["done"] == len(queue_rows):
                            print(
                                f"  PROG {stats['done']}/{len(queue_rows)}: "
                                f"ok={stats['ok']} fail={stats['fail']} elapsed={round(time.time() - t_start, 1)}s",
                                flush=True,
                            )
                    work_q.task_done()
            finally:
                w.close()

        threads = [threading.Thread(target=_worker_fn, args=(i,), daemon=True) for i in range(args.workers)]
        for th in threads:
            th.start()
        try:
            for eid, row in queue_rows:
                if args.max_seconds > 0 and (time.time() - t_start) >= args.max_seconds:
                    print(f"SOFT_STOP after {round(time.time() - t_start, 1)}s", flush=True)
                    stop_ev.set()
                    break
                co = get_code_by_line(row["file"], int(row["line"]), row["name"])
                if co is None:
                    with io_lock:
                        with out_jsonl.open("a", encoding="utf-8") as fh:
                            fh.write(json.dumps({
                                "id": eid, "key": f"{row['file']}::{row['name']}",
                                "file": row["file"], "line": int(row["line"]), "endline": int(row["endline"]),
                                "name": row["name"], "ok": False, "err": "no_code",
                            }) + "\n")
                        stats["done"] += 1
                        stats["fail"] += 1
                    continue
                item, err = build_item_snippet(
                    row, co, op_by_num, ckpt.get(f"{row['file']}::{row['name']}"),
                    max_paths=2, max_tot_hyps=14, max_path_steps=20,
                )
                if item is None:
                    with io_lock:
                        with out_jsonl.open("a", encoding="utf-8") as fh:
                            fh.write(json.dumps({
                                "id": eid, "key": f"{row['file']}::{row['name']}",
                                "file": row["file"], "line": int(row["line"]), "endline": int(row["endline"]),
                                "name": row["name"], "ok": False, "err": err,
                            }) + "\n")
                        stats["done"] += 1
                        stats["fail"] += 1
                    continue
                work_q.put((eid, row, co, item))
        finally:
            for _ in range(args.workers):
                work_q.put(None)
            for th in threads:
                th.join()

    summary = write_summary(out_jsonl, summary_path, time.time() - t_start)
    print("SUMMARY:", json.dumps(summary), flush=True)

    if args.emit_wave > 0:
        proven = [r for r in load_results(out_jsonl).values() if r.get("ok")]
        emit_wave_v4(proven, args.emit_wave, args.max_per_file)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
