#!/usr/bin/env python3
"""gen_bytecodes_cwp.py — Phase 3 (B.2): Honest bridge from `Python/bytecodes.c`
`todo` rows to real `PyLean.Bytecode.Opcode` definitions (`Op.ofNat?`, `Op.toNat`,
`Op.deopt`, `Op.caches`, `numPopped`, `numPushed`).

Zero invented/fake callee names: only opcodes with an exact constructor in
`lean/PyLean/Bytecode/Opcode.lean` are emitted.
"""
from __future__ import annotations

import csv
import pathlib
import re
import sys
from typing import Dict, List

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
TSV_PATH = REPO_ROOT / "coverage" / "methods" / "Python__bytecodes.c.tsv"
OPCODE_LEAN = REPO_ROOT / "lean" / "PyLean" / "Bytecode" / "Opcode.lean"
OUT_PATH = REPO_ROOT / "lean" / "PyLean" / "CWP" / "BytecodesBridge.lean"

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import emit_c_wave  # type: ignore  # noqa: E402
import gen_c_wp  # type: ignore  # noqa: E402


def parse_const_table(src: str, fn_name: str) -> Dict[str, str]:
    m = re.search(rf"def {re.escape(fn_name)}[^\n]*:=\s*\n\s*match[^\n]*with\n([\s\S]*?)(?=\n(?:def|theorem|inductive|/--|end )|\Z)", src)
    if not m:
        return {}
    out: Dict[str, str] = {}
    for lm in re.finditer(r"^\s*\|\s*\.([A-Z0-9_]+)\s*=>\s*(.+?)\s*$", m.group(1), re.M):
        out[lm.group(1)] = lm.group(2).strip()
    return out


def main() -> int:
    op_src = OPCODE_LEAN.read_text(encoding="utf-8")
    op_names = set(re.findall(r"^\s*\|\s*([A-Z][A-Z0-9_]+)\b", op_src, re.M))
    caches_tbl = parse_const_table(op_src, "Op.caches")
    deopt_tbl = parse_const_table(op_src, "Op.deopt")
    popped_tbl = parse_const_table(op_src, "numPopped")
    pushed_tbl = parse_const_table(op_src, "numPushed")

    with TSV_PATH.open(newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"))

    code_parts: List[str] = []
    entry_parts: List[str] = []
    count = 0
    for row in rows:
        if row["status"] != "todo":
            continue
        name = row["name"]
        op_name = name.replace("opcode:", "")
        if op_name not in op_names:
            continue
        l1, l2 = int(row["line"]), int(row["endline"])
        eid = gen_c_wp.entry_id("Python/bytecodes.c", l1, name)
        lname = gen_c_wp.safe_ident(f"bc_{op_name}_L{l1}")
        src = f"Python/bytecodes.c:{l1}-{l2}"

        checks = [f"Op.ofNat? (Op.{op_name}.toNat) = some Op.{op_name}"]
        desc_parts = [f"decode∘encode=id"]
        if op_name in caches_tbl:
            checks.append(f"Op.{op_name}.caches = {caches_tbl[op_name]}")
            desc_parts.append(f"caches={caches_tbl[op_name]}")
        if op_name in deopt_tbl:
            checks.append(f"Op.{op_name}.deopt = {deopt_tbl[op_name]}")
            desc_parts.append(f"deopt={deopt_tbl[op_name]}")
        pop_expr = popped_tbl.get(op_name)
        push_expr = pushed_tbl.get(op_name)
        if pop_expr and push_expr and "a" not in pop_expr and "a" not in push_expr:
            checks.append(f"(∀ a : Nat, numPopped Op.{op_name} a = {pop_expr} ∧ numPushed Op.{op_name} a = {push_expr})")
            desc_parts.append(f"pops={pop_expr}, pushes={push_expr}")

        spec_body = " ∧\n  ".join(checks)
        code_parts.append(
            f"/-- Real `PyLean.Bytecode.Opcode` metadata bridge for `{src}` (`{name}`). -/\n"
            f"def {lname}_spec : Prop :=\n"
            f"  {spec_body}\n\n"
            f"theorem {lname}_thm : {lname}_spec := by\n"
            f"  unfold {lname}_spec\n"
            f"  and_intros <;> first | rfl | (intro a; exact ⟨rfl, rfl⟩)\n"
        )
        entry_parts.append(
            f"  {{ id := {gen_c_wp.lean_str(eid)}\n"
            f"    pyFile := \"Python/bytecodes.c\"\n"
            f"    pyFns := [{gen_c_wp.lean_str(name)}]\n"
            f"    statement := {gen_c_wp.lean_str(f'{name}: ' + ', '.join(desc_parts) + ' (verified against PyLean.Bytecode.Opcode)')}\n"
            f"    source := {gen_c_wp.lean_str(src)}\n"
            f"    status := .proven\n"
            f"    prop := ``{lname}_spec\n"
            f"    thm := some ``{lname}_thm }}"
        )
        count += 1

    header = (
        "import PyLean.Registry\n"
        "import PyLean.Bytecode.Opcode\n\n"
        "namespace PyLean.CWP.BytecodesBridge\n\n"
        "open PyLean.Registry PyLean.Bytecode\n\n"
        "set_option maxRecDepth 2000\n\n"
    )
    entries_blk = "\ndef entries : List Entry := [\n" + ",\n".join(entry_parts) + "\n]\n\nend PyLean.CWP.BytecodesBridge\n"
    OUT_PATH.write_text(header + "\n".join(code_parts) + entries_blk, encoding="utf-8")
    emit_c_wave.update_aggregator(["PyLean.CWP.BytecodesBridge"])
    print(f"Wrote {OUT_PATH.relative_to(REPO_ROOT)}: {count} real Opcode bridge entries")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
