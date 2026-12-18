#!/usr/bin/env python3
"""Deterministic 0-token batch sweep over CPython 3.15.2 `Lib/` `todo` functions.

Scans `coverage/methods/Lib__*.py.tsv` for `todo` rows whose CPython 3.15.2 bytecode
is Phase-1 eligible, generates:
  - `lean/PyLean/Bytecode/<Prefix>Data.lean`
  - `lean/PyLean/Bytecode/<Prefix>Reg.lean`
with zero-argument `Prop` specifications, `by intros; bytecode_wp` proofs, and
`PyLean.Registry.Entry` definitions.

Must be run with CPython 3.15.2 (`vendor/cpython-3.15/python`).
"""
from __future__ import annotations

import argparse
import csv
import os
import sys
from typing import List, Tuple

if sys.version_info[:2] != (3, 15):
    sys.exit(f"error: requires Python 3.15.x, got {sys.version.split()[0]}")

from extract_code import (
    collect_code_objects,
    compute_span_sha256,
    find_repo_root,
    lean_ident,
    lean_str,
    lean_val,
    load_op_table,
    render_code_literal,
)
from gen_wp import explore_paths, is_phase1_eligible, render_wp_spec_and_proof


def discover_todo_rows(repo_root: str, pylib: str, module_filter: str | None = None):
    methods_dir = os.path.join(repo_root, "coverage", "methods")
    tsvs = sorted(f for f in os.listdir(methods_dir) if f.startswith("Lib__") and f.endswith(".py.tsv"))
    out = []
    for tsv in tsvs:
        rel_sub = tsv[len("Lib__"):-len(".tsv")].replace("__", "/")
        py_rel = f"Lib/{rel_sub}"
        if module_filter and module_filter not in py_rel:
            continue
        py_path = os.path.join(pylib, rel_sub)
        if not os.path.isfile(py_path):
            continue
        rows = list(csv.DictReader(open(os.path.join(methods_dir, tsv), encoding="utf-8"), delimiter="\t"))
        todo_rows = [r for r in rows if r.get("status") == "todo"]
        if todo_rows:
            out.append((py_rel, py_path, todo_rows))
    return out


def main():
    ap = argparse.ArgumentParser(description="Deterministic Phase-1 batch sweep over Lib/ todo functions.")
    ap.add_argument("--pylib", required=True, help="Path to CPython 3.15.2 Lib directory.")
    ap.add_argument("--repo", default=None, help="Repository root.")
    ap.add_argument("--filter", default=None, help="Optional substring filter on Lib/ path (e.g. Lib/stat.py).")
    ap.add_argument("--limit", type=int, default=50, help="Max functions to emit in one batch.")
    ap.add_argument("--max-paths", type=int, default=4, help="Max symbolic paths per function.")
    ap.add_argument("--prefix", default="AutoBatch1", help="Lean file/namespace prefix under PyLean.Bytecode.")
    ap.add_argument("--straight-line-only", action="store_true", help="Only emit single-path straight-line functions.")
    ap.add_argument("--dry-run", action="store_true", help="Only report eligible functions without writing files.")
    args = ap.parse_args()

    repo = os.path.abspath(args.repo or find_repo_root())
    op_by_num = load_op_table(repo)
    mods = discover_todo_rows(repo, args.pylib, args.filter)

    selected = []
    skipped_reasons = {}

    for py_rel, py_path, todo_rows in mods:
        try:
            src = open(py_path, encoding="utf-8").read()
            co_mod = compile(src, py_rel, "exec")
        except Exception:
            continue
        src_lines = src.splitlines()
        by_q = collect_code_objects(co_mod)

        for r in todo_rows:
            q = r["name"]
            co = by_q.get(q)
            if co is None:
                continue
            ok, reason = is_phase1_eligible(co, op_by_num)
            if not ok:
                skipped_reasons[reason] = skipped_reasons.get(reason, 0) + 1
                continue
            heap_idx = {}
            heap_params = []
            for idx, c in enumerate(co.co_consts):
                try:
                    lean_val(c)
                except TypeError:
                    pname = f"const{idx}"
                    heap_idx[idx] = pname
                    heap_params.append(pname)
            paths = explore_paths(co, op_by_num, heap_idx, max_paths=(1 if args.straight_line_only else args.max_paths))
            if not paths:
                skipped_reasons["no complete path"] = skipped_reasons.get("no complete path", 0) + 1
                continue
            if args.straight_line_only and any(h[0].startswith(("hbr", "hnone", "hnn", "hfsz")) for h in paths[0].hyps):
                skipped_reasons["branching/store_fast"] = skipped_reasons.get("branching/store_fast", 0) + 1
                continue
            sha = compute_span_sha256(src_lines, int(r["line"]), int(r["endline"]))
            selected.append((py_rel, r, co, heap_idx, heap_params, paths, sha))
            if len(selected) >= args.limit:
                break
        if len(selected) >= args.limit:
            break

    print(f"Eligible & path-complete functions found: {len(selected)}")
    if args.dry_run:
        for py_rel, r, co, _, _, paths, _ in selected[:30]:
            print(f"  {py_rel}:{r['line']} {r['name']} ({len(paths)} path(s))")
        print("Top skip reasons:")
        for reason, cnt in sorted(skipped_reasons.items(), key=lambda kv: -kv[1])[:15]:
            print(f"  {cnt:5d}  {reason}")
        return

    data_path = os.path.join(repo, "lean", "PyLean", "Bytecode", f"{args.prefix}Data.lean")
    reg_path = os.path.join(repo, "lean", "PyLean", "Bytecode", f"{args.prefix}Reg.lean")
    data_ns = f"PyLean.Bytecode.{args.prefix}Data"
    reg_ns = f"PyLean.Bytecode.{args.prefix}Reg"

    data_lines = [
        "import PyLean.Bytecode.State",
        "",
        "/-!",
        f"Mechanically extracted CPython 3.15.2 bytecode objects (`{len(selected)}` functions).",
        "Generated by `scripts/bytecode_wp/batch_sweep.py` (0 LLM tokens).",
        "-/",
        "",
        f"namespace {data_ns}",
        "",
        "open PyLean.Bytecode",
        "",
    ]

    reg_lines = [
        "import PyLean.Registry",
        "import PyLean.Bytecode.WP",
        "import PyLean.Bytecode.WPTactic",
        "import PyLean.Bytecode.WPDemo",
        f"import {data_ns}",
        "",
        "/-!",
        f"Mechanically generated CPython 3.15.2 bytecode WP proofs and registry entries (`{len(selected)}` functions).",
        "Generated by `scripts/bytecode_wp/batch_sweep.py` (0 LLM tokens).",
        "-/",
        "",
        f"namespace {reg_ns}",
        "",
        "open PyLean.Registry",
        "open PyLean.Bytecode",
        "open PyLean.Bytecode.Uop",
        "open PyLean.Bytecode.WP",
        f"open {data_ns}",
        "",
    ]

    entries_code = []
    seen_idents = set()

    for idx_i, (py_rel, r, co, heap_idx, heap_params, paths, sha) in enumerate(selected):
        mod_stem = lean_ident(py_rel[4:-3])
        fn_stem = lean_ident(r["name"])
        base = f"{mod_stem}_{fn_stem}"
        if base in seen_idents:
            base = f"{base}_{idx_i}"
        seen_idents.add(base)

        code_def = f"{base}_code"
        spec_name = f"Spec_{base}"
        thm_name = f"spec_{base}_proven"
        entry_id = f"bytecode-wp-{py_rel[4:-3].replace('/', '-')}-{r['name'].replace('.', '-').replace('_', '-').lower()}"
        entry_id = entry_id[:80]

        sig_params = "".join(f" ({p} : Val)" for p in heap_params)
        data_lines.append(f"/-- `{py_rel}:{r['line']}-{r['endline']}` (`{r['name']}`, sha256={sha}). -/")
        data_lines.append(f"def {code_def}{sig_params} : Code :=")
        data_lines.append(render_code_literal(co, op_by_num, heap_consts=heap_idx))
        data_lines.append("")

        reg_lines.append(render_wp_spec_and_proof(spec_name, thm_name, code_def, heap_params, paths))

        stmt = f"{py_rel} {r['name']} executes its CPython 3.15.2 bytecode ({len(paths)} certified WP path(s))."
        src_loc = f"{py_rel}:{r['line']}-{r['endline']}"
        entries_code.append(
            f"  {{ id := {lean_str(entry_id)}\n"
            f"    pyFile := {lean_str(py_rel)}\n"
            f"    pyFns := [{lean_str(r['name'])}]\n"
            f"    statement := {lean_str(stmt)}\n"
            f"    source := {lean_str(src_loc)}\n"
            f"    status := .proven, prop := ``{spec_name}, thm := some ``{thm_name} }}"
        )

    data_lines.append(f"end {data_ns}")
    data_lines.append("")

    reg_lines.append("def entries : List Entry := [")
    reg_lines.append(",\n".join(entries_code))
    reg_lines.append("]")
    reg_lines.append("")
    reg_lines.append(f"end {reg_ns}")
    reg_lines.append("")

    with open(data_path, "w", encoding="utf-8") as f:
        f.write("\n".join(data_lines))
    with open(reg_path, "w", encoding="utf-8") as f:
        f.write("\n".join(reg_lines))
    print(f"Wrote {data_path} and {reg_path} ({len(selected)} functions).")


if __name__ == "__main__":
    main()
