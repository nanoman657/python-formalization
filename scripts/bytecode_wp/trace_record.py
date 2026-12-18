#!/usr/bin/env python3
"""PEP 669 `sys.monitoring` call-trace recorder over CPython 3.15.2 `Lib/test/`.

Records exact `(qualname, args, kwargs, ret, exc)` JSONL traces for every function
in a target stdlib module while CPython's own `Lib/test/` suite runs, with zero
tracing overhead on non-target code (`sys.monitoring.set_local_events`).

Must be executed with CPython 3.15.2 (`/home/antigravity/py315/bin/python3`).

usage:
  trace_record.py --target-module colorsys --test-module test.test_colorsys --out traces/colorsys.jsonl
"""
import argparse
import collections
import csv
import importlib
import json
import os
import struct
import sys
import types
import unittest

if sys.version_info[:2] != (3, 15):
    sys.exit(f"error: requires Python 3.15.x, got {sys.version.split()[0]}")

TOOL_ID = 0  # sys.monitoring.DEBUGGER_ID


def enc_val(v, depth=0):
    """Encode JSON-safe representation keeping exact float IEEE-754 bits and int/bool distinction."""
    if depth > 4:
        return None, False
    if v is None:
        return {"t": "none"}, True
    if isinstance(v, bool):
        return {"t": "bool", "v": v}, True
    if isinstance(v, int):
        return {"t": "int", "v": str(v)}, True
    if isinstance(v, float):
        bits = struct.unpack("<Q", struct.pack("<d", v))[0]
        return {"t": "float", "bits": str(bits), "repr": repr(v)}, True
    if isinstance(v, str):
        if len(v) > 512:
            return None, False
        return {"t": "str", "v": v}, True
    if isinstance(v, bytes):
        if len(v) > 256:
            return None, False
        return {"t": "bytes", "v": list(v)}, True
    if isinstance(v, tuple):
        if len(v) > 16:
            return None, False
        items = []
        for x in v:
            ex, ok = enc_val(x, depth + 1)
            if not ok:
                return None, False
            items.append(ex)
        return {"t": "tuple", "v": items}, True
    if isinstance(v, list):
        if len(v) > 16:
            return None, False
        items = []
        for x in v:
            ex, ok = enc_val(x, depth + 1)
            if not ok:
                return None, False
            items.append(ex)
        return {"t": "list", "v": items}, True
    return None, False


def collect_target_codes(mod):
    target_file = os.path.realpath(mod.__file__)
    codes = set()
    visited = set()

    def scan_obj(o, d=0):
        if d > 3 or id(o) in visited:
            return
        visited.add(id(o))
        if isinstance(o, types.CodeType):
            if os.path.realpath(o.co_filename) == target_file or o.co_filename == f"<frozen {mod.__name__}>":
                codes.add(o)
                for c in o.co_consts:
                    scan_obj(c, d + 1)
        elif isinstance(o, types.FunctionType):
            scan_obj(o.__code__, d + 1)
        elif isinstance(o, type):
            for v in o.__dict__.values():
                scan_obj(v, d + 1)
        elif isinstance(o, (staticmethod, classmethod)):
            scan_obj(o.__func__, d + 1)

    for v in mod.__dict__.values():
        scan_obj(v)
    return target_file, codes


def main():
    ap = argparse.ArgumentParser(description="Record sys.monitoring traces over CPython Lib/test/")
    ap.add_argument("--target-module", required=True, help="Stdlib module to monitor (e.g. colorsys)")
    ap.add_argument("--test-module", required=True, help="Test module (e.g. test.test_colorsys)")
    ap.add_argument("--out", required=True, help="Output JSONL trace file")
    ap.add_argument("--max-per-fn", type=int, default=200, help="Max deduplicated traces per qualname")
    ap.add_argument("--repo", default=None, help="Repo root to cross-check todo TSV coverage")
    args = ap.parse_args()

    mod = importlib.import_module(args.target_module)
    target_file, target_codes = collect_target_codes(mod)

    M = sys.monitoring
    E = M.events
    try:
        M.use_tool_id(TOOL_ID, "bytecode_wp_tracer")
    except ValueError:
        M.free_tool_id(TOOL_ID)
        M.use_tool_id(TOOL_ID, "bytecode_wp_tracer")

    call_stack = []
    traces_by_fn = collections.defaultdict(list)
    seen_keys = set()
    total_calls = collections.Counter()
    skipped_unserializable = collections.Counter()

    def extract_args(co, frame):
        locs = frame.f_locals
        n_pos = co.co_argcount + co.co_kwonlyargcount
        pos_names = co.co_varnames[: co.co_argcount]
        kw_names = co.co_varnames[co.co_argcount : n_pos]
        pos_vals = []
        for nm in pos_names:
            ev, ok = enc_val(locs.get(nm))
            if not ok:
                return None, False
            pos_vals.append(ev)
        kw_vals = {}
        for nm in kw_names:
            ev, ok = enc_val(locs.get(nm))
            if not ok:
                return None, False
            kw_vals[nm] = ev
        if co.co_flags & 0x04:  # CO_VARARGS
            return None, False
        if co.co_flags & 0x08:  # CO_VARKEYWORDS
            return None, False
        return (pos_vals, kw_vals), True

    def on_start(code, offset):
        if code.co_qualname == "<module>":
            return M.DISABLE
        frame = sys._getframe(1)
        packed, ok = extract_args(code, frame)
        total_calls[code.co_qualname] += 1
        call_stack.append((id(frame), code.co_qualname, code.co_firstlineno, packed, ok))

    def on_return(code, offset, retval):
        frame = sys._getframe(1)
        fid = id(frame)
        while call_stack and call_stack[-1][0] != fid:
            call_stack.pop()
        if not call_stack:
            return
        _, qname, firstln, packed, ok = call_stack.pop()
        if not ok:
            skipped_unserializable[qname] += 1
            return
        er, r_ok = enc_val(retval)
        if not r_ok:
            skipped_unserializable[qname] += 1
            return
        pos_vals, kw_vals = packed
        rec = {
            "module": args.target_module,
            "qualname": qname,
            "firstlineno": firstln,
            "args": pos_vals,
            "kwargs": kw_vals,
            "ret": er,
            "exc": None,
        }
        key = (qname, json.dumps((pos_vals, kw_vals), sort_keys=True))
        if key not in seen_keys and len(traces_by_fn[qname]) < args.max_per_fn:
            seen_keys.add(key)
            traces_by_fn[qname].append(rec)

    def on_unwind(code, offset, exception):
        frame = sys._getframe(1)
        fid = id(frame)
        while call_stack and call_stack[-1][0] != fid:
            call_stack.pop()
        if not call_stack:
            return
        _, qname, firstln, packed, ok = call_stack.pop()
        if not ok:
            skipped_unserializable[qname] += 1
            return
        pos_vals, kw_vals = packed
        rec = {
            "module": args.target_module,
            "qualname": qname,
            "firstlineno": firstln,
            "args": pos_vals,
            "kwargs": kw_vals,
            "ret": None,
            "exc": [type(exception).__name__, str(exception)],
        }
        key = (qname, json.dumps((pos_vals, kw_vals), sort_keys=True))
        if key not in seen_keys and len(traces_by_fn[qname]) < args.max_per_fn:
            seen_keys.add(key)
            traces_by_fn[qname].append(rec)

    M.register_callback(TOOL_ID, E.PY_START, on_start)
    M.register_callback(TOOL_ID, E.PY_RETURN, on_return)
    M.register_callback(TOOL_ID, E.PY_UNWIND, on_unwind)
    local_mask = E.PY_START | E.PY_RETURN | E.PY_UNWIND
    for c in target_codes:
        M.set_local_events(TOOL_ID, c, local_mask)

    try:
        suite = unittest.defaultTestLoader.loadTestsFromName(args.test_module)
        runner = unittest.TextTestRunner(verbosity=0, stream=open(os.devnull, "w"))
        res = runner.run(suite)
        assert res.wasSuccessful(), f"Test suite {args.test_module} failed: {res.failures} {res.errors}"
    finally:
        for c in target_codes:
            try:
                M.set_local_events(TOOL_ID, c, 0)
            except Exception:
                pass
        M.free_tool_id(TOOL_ID)

    os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
    all_recs = [r for q in sorted(traces_by_fn) for r in traces_by_fn[q]]
    with open(args.out, "w", encoding="utf-8") as f:
        for r in all_recs:
            f.write(json.dumps(r) + "\n")

    print(f"Module `{args.target_module}` via `{args.test_module}` -> {len(all_recs)} unique serializable traces across {len(traces_by_fn)} functions (from {sum(total_calls.values())} raw calls):")
    for q in sorted(total_calls):
        print(f"  {q:30s}: total={total_calls[q]:5d}  unique_kept={len(traces_by_fn[q]):3d}  skipped={skipped_unserializable[q]:3d}")

    if args.repo:
        rel_tsv = "Lib__" + args.target_module.replace(".", "__") + ".py.tsv"
        tsv_path = os.path.join(args.repo, "coverage", "methods", rel_tsv)
        if os.path.isfile(tsv_path):
            todos = [r["name"] for r in csv.DictReader(open(tsv_path), delimiter="\t") if r["status"] == "todo"]
            hit = [n for n in todos if total_calls[n] > 0]
            print(f"  Lib/test coverage of `{rel_tsv}` todo rows: {len(hit)}/{len(todos)} hit")


if __name__ == "__main__":
    main()
