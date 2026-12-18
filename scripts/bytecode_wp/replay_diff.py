#!/usr/bin/env python3
"""Universal differential replay checker over `sys.monitoring` traces.

Takes JSONL traces recorded by `trace_record.py` (from CPython 3.15.2 `Lib/test/`),
builds a standalone Python driver for each traced call using the module's pure-Python
constants/helpers + concrete trace arguments, compiles it on CPython 3.15.2, and
replays the bytecode through `pydiff` (`mod="bytecode", fn="run"` and `"quick"`),
asserting 100% agreement between CPython 3.15.2 and `PyLean.Bytecode`.

usage:
  replay_diff.py TRACE_JSONL [--funcs fn1,fn2] [--quick] [--pydiff PATH]
"""
import argparse
import ast
import importlib
import json
import os
import struct
import subprocess
import sys
import types

if sys.version_info[:2] != (3, 15):
    sys.exit(f"error: requires Python 3.15.x, got {sys.version.split()[0]}")


def enc_const(c, table):
    if c is None:
        return ["n"]
    if c is Ellipsis:
        return ["e"]
    if c is True:
        return ["t"]
    if c is False:
        return ["F"]
    if isinstance(c, int):
        return ["i", str(c)]
    if isinstance(c, float):
        return ["f", str(struct.unpack("<Q", struct.pack("<d", c))[0])]
    if isinstance(c, str):
        return ["s", c]
    if isinstance(c, bytes):
        return ["b", list(c)]
    if isinstance(c, tuple):
        return ["T", [enc_const(x, table) for x in c]]
    if isinstance(c, frozenset):
        return ["Z", [enc_const(x, table) for x in c]]
    if isinstance(c, slice):
        return ["S", [enc_const(c.start, table), enc_const(c.stop, table), enc_const(c.step, table)]]
    if isinstance(c, types.CodeType):
        return ["c", dump(c, table)]
    raise TypeError(type(c))


def dump(co, table):
    idx = len(table)
    table.append(None)
    names = []
    n = 0
    while True:
        try:
            names.append(co._varname_from_oparg(n))
            n += 1
        except (IndexError, ValueError):
            break
    table[idx] = dict(
        name=co.co_name, qualname=co.co_qualname, flags=co.co_flags, argcount=co.co_argcount,
        posonly=co.co_posonlyargcount, kwonly=co.co_kwonlyargcount, nlocalsplus=n,
        ncellvars=len(co.co_cellvars), nfreevars=len(co.co_freevars), stacksize=co.co_stacksize,
        consts=[enc_const(c, table) for c in co.co_consts], names=list(co.co_names),
        localsplus=names, code=list(co.co_code), exctable=list(co.co_exceptiontable), index=idx,
    )
    return idx


def py_expr(ev):
    t = ev["t"]
    if t == "none":
        return "None"
    if t == "bool":
        return "True" if ev["v"] else "False"
    if t == "int":
        return ev["v"]
    if t == "float":
        bits = int(ev["bits"])
        # Reconstruct exact IEEE-754 float expression without losing -0.0/NaN/Inf/subnormals
        f = struct.unpack("<d", struct.pack("<Q", bits))[0]
        if f != f:
            return "float('nan')"
        if f == float("inf"):
            return "float('inf')"
        if f == float("-inf"):
            return "float('-inf')"
        if bits == (1 << 63):
            return "-0.0"
        return repr(f)
    if t == "str":
        return repr(ev["v"])
    if t == "bytes":
        return repr(bytes(ev["v"]))
    if t == "tuple":
        inner = ", ".join(py_expr(x) for x in ev["v"])
        return f"({inner},)" if len(ev["v"]) == 1 else f"({inner})"
    if t == "list":
        return "[" + ", ".join(py_expr(x) for x in ev["v"]) + "]"
    raise ValueError(f"Unsupported value tag {t}")


def decode_val(ev):
    t = ev["t"]
    if t == "none":
        return None
    if t == "bool":
        return ev["v"]
    if t == "int":
        return int(ev["v"])
    if t == "float":
        return struct.unpack("<d", struct.pack("<Q", int(ev["bits"])))[0]
    if t == "str":
        return ev["v"]
    if t == "bytes":
        return bytes(ev["v"])
    if t == "tuple":
        return tuple(decode_val(x) for x in ev["v"])
    if t == "list":
        return [decode_val(x) for x in ev["v"]]
    raise ValueError(t)


def extract_pure_module_prefix(mod_name: str):
    """Extract top-level pure constants and def statements (skipping imports / __all__ side effects)."""
    mod = importlib.import_module(mod_name)
    src = open(mod.__file__, encoding="utf-8").read()
    tree = ast.parse(src)
    kept = []
    for node in tree.body:
        if isinstance(node, (ast.Import, ast.ImportFrom)):
            continue
        if isinstance(node, ast.If):
            # Skip `if __name__ == '__main__':` etc.
            continue
        seg = ast.get_source_segment(src, node)
        if seg:
            kept.append(seg)
    return "\n\n".join(kept)


def find_pydiff():
    here = os.path.dirname(os.path.abspath(__file__))
    return os.path.abspath(os.path.join(here, "..", "..", "lean", ".lake", "build", "bin", "pydiff"))


def main():
    ap = argparse.ArgumentParser(description="Replay sys.monitoring traces through PyLean pydiff")
    ap.add_argument("trace_jsonl", help="Path to JSONL trace file")
    ap.add_argument("--funcs", help="Optional comma-separated filter of qualnames")
    ap.add_argument("--quick", action="store_true", help="Run both `run` and `quick` (specialized) paths")
    ap.add_argument("--pydiff", default=find_pydiff(), help="Path to pydiff binary")
    args = ap.parse_args()

    recs = [json.loads(line) for line in open(args.trace_jsonl, encoding="utf-8") if line.strip()]
    if args.funcs:
        allowed = {x.strip() for x in args.funcs.split(",") if x.strip()}
        recs = [r for r in recs if r["qualname"] in allowed]
    non_local_recs = [r for r in recs if "<locals>" not in r["qualname"]]
    skipped_locals = len(recs) - len(non_local_recs)
    recs = non_local_recs
    if skipped_locals:
        print(f"Skipped {skipped_locals} non-top-level (<locals>) trace records.")
    if not recs:
        sys.exit("No matching traces to replay.")

    mod_prefixes = {}
    cases = []
    expected = []

    for r in recs:
        m = r["module"]
        if m not in mod_prefixes:
            mod_prefixes[m] = extract_pure_module_prefix(m)
        arg_exprs = [py_expr(a) for a in r["args"]]
        kw_exprs = [f"{k}={py_expr(v)}" for k, v in r["kwargs"].items()]
        call_src = f"{r['qualname']}({', '.join(arg_exprs + kw_exprs)})"

        # Compare exact float bits if float/tuple of floats, otherwise exact repr()!
        driver = (
            mod_prefixes[m]
            + "\n\n"
            + f"_res = {call_src}\n"
            + "if isinstance(_res, tuple):\n"
            + "    print('T:' + '|'.join(repr(x) for x in _res))\n"
            + "else:\n"
            + "    print(repr(_res))\n"
        )
        co = compile(driver, "<replay>", "exec")
        table = []
        main_idx = dump(co, table)

        # Compute exact expected CPython stdout/exc on this standalone driver
        import contextlib, io
        buf = io.StringIO()
        py_exc = None
        g = {"__name__": "__main__"}
        with contextlib.redirect_stdout(buf):
            try:
                exec(co, g)
            except BaseException as e:
                py_exc = [type(e).__name__, str(e)]

        for mode in (["run", "quick"] if args.quick else ["run"]):
            cases.append({
                "mod": "bytecode",
                "fn": mode,
                "codes": table,
                "main": main_idx,
                "qualname": r["qualname"],
                "trace_ret": r["ret"],
            })
            expected.append((buf.getvalue(), py_exc, r["qualname"], mode))

    proc = subprocess.run(
        [args.pydiff],
        input="".join(json.dumps(c) + "\n" for c in cases),
        capture_output=True,
        text=True,
        check=True,
    )
    outs = [json.loads(line) for line in proc.stdout.splitlines()]
    assert len(outs) == len(cases)

    mismatches = 0
    by_fn = {}
    for c, (py_out, py_exc, qname, mode), lo in zip(cases, expected, outs):
        st = by_fn.setdefault((qname, mode), [0, 0])
        st[0] += 1
        ok = False
        if "ok" in lo:
            lres = lo["ok"]
            if py_exc is None and lres["exc"] is None and lres["out"] == py_out:
                ok = True
            elif py_exc is not None and lres["exc"] is not None:
                if py_exc[0] == lres["exc"][0] and (lres["exc"][1].startswith("~") or py_exc[1] == lres["exc"][1]):
                    ok = True
        if ok:
            st[1] += 1
        else:
            mismatches += 1
            if mismatches <= 10:
                print(f"MISMATCH {qname} ({mode}): py=(out={py_out!r}, exc={py_exc!r}) lean={lo}", file=sys.stderr)

    for (q, mode), (tot, good) in sorted(by_fn.items()):
        print(f"  {q:28s} [{mode:5s}] {good}/{tot}")
    print(f"Replay total: {len(cases) - mismatches}/{len(cases)} agree ({mismatches} mismatches)")
    sys.exit(1 if mismatches else 0)


if __name__ == "__main__":
    main()
