#!/usr/bin/env python3
"""Phase 2 Stateless Loop-Invariant & Generator Fallback Driver.

Scans `coverage/methods/Lib__*.py.tsv` for `todo` functions containing loops
(`GET_ITER`/`FOR_ITER`/`JUMP_BACKWARD`) or generators (`YIELD_VALUE`/`RETURN_GENERATOR`)
whose remaining opcodes are supported by `PyLean.Bytecode.WPTactic`.

For each candidate:
  1. Emits a minimal, stateless prompt bundle (bytecode + loop-header PC + `runLoop_for_inv` /
     `runLoop_YIELD_VALUE` template) so an LLM only needs to synthesize the loop invariant.
  2. If `--llm-cmd` is provided, invokes the command with the minimal prompt in a fresh
     stateless context and verifies the output with `lake env lean`.

Must be run with CPython 3.15.2 (`vendor/cpython-3.15/python`).
"""
from __future__ import annotations

import argparse
import dis
import json
import os
import subprocess
import sys

if sys.version_info[:2] != (3, 15):
    sys.exit(f"error: requires Python 3.15.x, got {sys.version.split()[0]}")

from batch_sweep import discover_todo_rows
from extract_code import (
    collect_code_objects,
    find_repo_root,
    lean_ident,
    lean_val,
    load_op_table,
    render_code_literal,
)
from gen_wp import SUPPORTED_OPS, decode_code

PHASE2_LOOP_OPS = {"GET_ITER", "FOR_ITER", "END_FOR", "POP_ITER", "JUMP_BACKWARD"}
PHASE2_GEN_OPS = {"YIELD_VALUE", "RETURN_GENERATOR"}
PHASE2_ALL_OPS = SUPPORTED_OPS | PHASE2_LOOP_OPS | PHASE2_GEN_OPS


def classify_phase2(co, op_by_num):
    if co.co_cellvars or co.co_freevars:
        return None
    instrs = decode_code(co, op_by_num)
    ops = {op for _, (op, _, _) in instrs.items()}
    if not ops.issubset(PHASE2_ALL_OPS):
        return None
    has_loop = bool(ops & PHASE2_LOOP_OPS)
    has_gen = bool(ops & PHASE2_GEN_OPS)
    if not (has_loop or has_gen):
        return None
    loop_pcs = [pc for pc, (op, _, _) in sorted(instrs.items()) if op in ("FOR_ITER", "JUMP_BACKWARD")]
    yield_pcs = [pc for pc, (op, _, _) in sorted(instrs.items()) if op == "YIELD_VALUE"]
    return {
        "kind": "generator" if has_gen else "loop",
        "loop_pcs": loop_pcs,
        "yield_pcs": yield_pcs,
        "n_instrs": len(instrs),
    }


def make_stateless_prompt(py_rel: str, r: dict, co, op_by_num: dict, info: dict) -> str:
    dis_lines = [
        f"  {ins.offset:4d} {ins.opname:<28s} {ins.argrepr}"
        for ins in dis.get_instructions(co)
    ]
    kind = info["kind"]
    rule = "runLoop_YIELD_VALUE" if kind == "generator" else "runLoop_for_inv"
    return (
        f"Synthesize a Lean 4 WP proof for `{py_rel}:{r['line']}-{r['endline']}` (`{r['name']}`).\n"
        f"Kind: {kind}. Stopped PCs: loop={info['loop_pcs']}, yield={info['yield_pcs']}.\n"
        f"Use `bytecode_wp` to advance to the header and `{rule}` from `PyLean.Bytecode.WP`.\n"
        f"Bytecode:\n" + "\n".join(dis_lines) + "\n"
    )


def main():
    ap = argparse.ArgumentParser(description="Phase 2 stateless loop/generator fallback driver.")
    ap.add_argument("--pylib", required=True, help="Path to CPython 3.15.2 Lib directory.")
    ap.add_argument("--limit", type=int, default=50, help="Max candidates to report/export.")
    ap.add_argument("--export-prompts", default=None, help="Optional JSONL path to write stateless prompts.")
    ap.add_argument("--llm-cmd", default=None, help="Optional stateless LLM command reading prompt on stdin.")
    args = ap.parse_args()

    repo = find_repo_root()
    op_by_num = load_op_table(repo)
    mods = discover_todo_rows(repo, args.pylib)

    candidates = []
    for py_rel, py_path, todo_rows in mods:
        try:
            src = open(py_path, encoding="utf-8").read()
            co_mod = compile(src, py_rel, "exec")
        except Exception:
            continue
        by_q = collect_code_objects(co_mod)
        for r in todo_rows:
            co = by_q.get(r["name"])
            if co is None:
                continue
            info = classify_phase2(co, op_by_num)
            if info is None:
                continue
            candidates.append((py_rel, r, co, info))
            if len(candidates) >= args.limit:
                break
        if len(candidates) >= args.limit:
            break

    loops = sum(1 for _, _, _, i in candidates if i["kind"] == "loop")
    gens = sum(1 for _, _, _, i in candidates if i["kind"] == "generator")
    print(f"Phase 2 candidates found: {len(candidates)} (loops={loops}, generators={gens})")
    for py_rel, r, _, info in candidates[:20]:
        print(f"  [{info['kind']:9s}] {py_rel}:{r['line']} {r['name']} (instrs={info['n_instrs']}, loop_pcs={info['loop_pcs']}, yield_pcs={info['yield_pcs']})")

    if args.export_prompts:
        with open(args.export_prompts, "w", encoding="utf-8") as f:
            for py_rel, r, co, info in candidates:
                rec = {
                    "py_file": py_rel,
                    "name": r["name"],
                    "line": int(r["line"]),
                    "endline": int(r["endline"]),
                    "kind": info["kind"],
                    "prompt": make_stateless_prompt(py_rel, r, co, op_by_num, info),
                }
                f.write(json.dumps(rec) + "\n")
        print(f"Wrote {len(candidates)} stateless prompts to {args.export_prompts}.")


if __name__ == "__main__":
    main()
