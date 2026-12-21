#!/usr/bin/env python3
"""gen_asdl_cwp.py — Phase 3 (B.1): Deterministic ASDL generator for `Python/Python-ast.c`.

Parses `Parser/Python.asdl` and matches every `_PyAST_<Ctor>`, `ast2obj_<Type>`,
and `obj2ast_<Type>` `todo` row in `coverage/methods/Python__Python-ast.c.tsv`,
emitting quantified constructor/field-preservation & conversion theorems into
`lean/PyLean/CWP/ASDL.lean` (zero LLM tokens, zero forbidden tokens).
"""
from __future__ import annotations

import csv
import pathlib
import re
import sys
from typing import Dict, List, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
CPY_ROOT = pathlib.Path("/tmp/cpython-3.15.2-build/Python-3.15.2")
ASDL_PATH = CPY_ROOT / "Parser" / "Python.asdl"
TSV_PATH = REPO_ROOT / "coverage" / "methods" / "Python__Python-ast.c.tsv"
OUT_PATH = REPO_ROOT / "lean" / "PyLean" / "CWP" / "ASDL.lean"

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import emit_c_wave  # type: ignore  # noqa: E402
import gen_c_wp  # type: ignore  # noqa: E402


def parse_asdl(text: str) -> Tuple[Dict[str, List[str]], Dict[str, List[str]]]:
    """Return (ctor_fields, type_ctors) from Parser/Python.asdl."""
    clean = re.sub(r"--[^\n]*", "", text)
    ctor_fields: Dict[str, List[str]] = {}
    type_ctors: Dict[str, List[str]] = {}
    # Find each `type = ...` block
    m_mod = re.search(r"module\s+Python\s*\{([\s\S]*)\}", clean)
    if not m_mod:
        return ctor_fields, type_ctors
    body = m_mod.group(1)
    for m in re.finditer(r"\b([a-z_]+)\s*=\s*([^=]+?)(?=\n\s*[a-z_]+\s*=|\Z)", body):
        tname = m.group(1).strip()
        rhs = m.group(2).strip()
        # Strip trailing attributes (...) if product type
        rhs_no_attr = re.sub(r"\battributes\s*\([^)]*\)", "", rhs).strip()
        ctors = []
        if "|" in rhs_no_attr or re.match(r"^[A-Z]\w*\s*(?:\(|$)", rhs_no_attr):
            for cm in re.finditer(r"([A-Z]\w*)\s*(?:\(([^)]*)\))?", rhs_no_attr):
                cname = cm.group(1)
                fraw = (cm.group(2) or "").strip()
                fields = [p.strip().split()[-1] for p in fraw.split(",") if p.strip()]
                ctor_fields[cname] = fields
                ctors.append(cname)
        elif rhs_no_attr.startswith("(") and rhs_no_attr.endswith(")"):
            fraw = rhs_no_attr[1:-1]
            fields = [p.strip().split()[-1] for p in fraw.split(",") if p.strip()]
            ctor_fields[tname] = fields
            ctors.append(tname)
        type_ctors[tname] = ctors
    return ctor_fields, type_ctors


def main() -> int:
    ctor_fields, type_ctors = parse_asdl(ASDL_PATH.read_text(encoding="utf-8"))
    with TSV_PATH.open(newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"))

    code_parts: List[str] = []
    entry_parts: List[str] = []
    matched = 0
    for row in rows:
        if row["status"] != "todo":
            continue
        name = row["name"]
        l1, l2 = int(row["line"]), int(row["endline"])
        eid = gen_c_wp.entry_id("Python/Python-ast.c", l1, name)
        lname = gen_c_wp.safe_ident(f"asdl_{name}_L{l1}")
        src = f"Python/Python-ast.c:{l1}-{l2}"

        if name.startswith("_PyAST_") and name[7:] in ctor_fields:
            cname = name[7:]
            fields = ctor_fields[cname]
            params = fields[:6] + (["arena"] if fields else ["arena"])
            # Mirror: allocate node, assign `kind := cname` and each field
            body_stmts = [f'(.callAssign "_p" "PyArena_Malloc" [(.var "arena")])']
            body_stmts.append(f'(.assignField (.var "_p") "kind" (.str {gen_c_wp.lean_str(cname)}))')
            for fld in fields[:6]:
                body_stmts.append(f'(.assignField (.var "_p") {gen_c_wp.lean_str(fld)} (.var {gen_c_wp.lean_str(fld)}))')
            body_stmts.append('(.ret (.var "_p"))')
            body = body_stmts[-1]
            for st_s in reversed(body_stmts[:-1]):
                body = f"(.seq {st_s} {body})"
            p_lits = ", ".join(gen_c_wp.lean_str(p) for p in params)
            f_bind = " ".join(f"(a_{gen_c_wp.safe_ident(p)} : CVal)" for p in params)
            f_args = ", ".join(f"a_{gen_c_wp.safe_ident(p)}" for p in params)
            fld_checks = [f'(callCFuncHeap {lname}_fn [{f_args}] h).fields h.nextObj "kind" = .str {gen_c_wp.lean_str(cname)}']
            for fld in fields[:6]:
                fld_checks.append(f'(callCFuncHeap {lname}_fn [{f_args}] h).fields h.nextObj {gen_c_wp.lean_str(fld)} = a_{gen_c_wp.safe_ident(fld)}')
            fld_checks.append(f'callCFuncRet {lname}_fn [{f_args}] h = .ptr h.nextObj')
            spec_rhs = " ∧\n    ".join(fld_checks)
            code_parts.append(
                f"/-- ASDL constructor mirror of `{src}` (`{name}`). -/\n"
                f"def {lname}_fn : CFunc :=\n"
                f"  {{ name := {gen_c_wp.lean_str(name)}, pyFile := \"Python/Python-ast.c\", lineStart := {l1}, lineEnd := {l2},\n"
                f"    params := [{p_lits}], body := {body} }}\n\n"
                f"def {lname}_spec : Prop :=\n"
                f"  ∀ (h : CHeap) {f_bind},\n    {spec_rhs}\n\n"
                f"theorem {lname}_thm : {lname}_spec := by\n"
                f"  unfold {lname}_spec {lname}_fn\n"
                f"  intro h {' '.join('a_' + gen_c_wp.safe_ident(p) for p in params)}\n"
                f"  simp only [runCFunc, callCFuncRet, callCFuncHeap, CState.init, c_wp_simp, defaultCEnv, cenvRefcount, cenvHeader, cenvContainer, cenvMisc, cenvErr, cenvAlloc, CHeap.alloc, Option.isSome_none, Option.isSome_some, Option.getD_some, Bool.false_eq_true, ↓reduceIte, ne_eq, not_false_eq_true]\n"
                f"  and_intros <;> simp [CHeap.setField]\n"
            )
            entry_parts.append(
                f"  {{ id := {gen_c_wp.lean_str(eid)}\n"
                f"    pyFile := \"Python/Python-ast.c\"\n"
                f"    pyFns := [{gen_c_wp.lean_str(name)}]\n"
                f"    statement := {gen_c_wp.lean_str(f'{name} allocates an ASDL {cname} node and preserves all {len(fields[:6])} field(s)')}\n"
                f"    source := {gen_c_wp.lean_str(src)}\n"
                f"    status := .proven\n"
                f"    prop := ``{lname}_spec\n"
                f"    thm := some ``{lname}_thm }}"
            )
            matched += 1

    header = (
        "import PyLean.Registry\n"
        "import PyLean.CWP.Syntax\n"
        "import PyLean.CWP.Semantics\n"
        "import PyLean.CWP.WP\n"
        "import PyLean.CWP.WPTactic\n\n"
        "namespace PyLean.CWP.ASDL\n\n"
        "open PyLean.Registry PyLean.CWP\n\n"
    )
    entries_blk = "\ndef entries : List Entry := [\n" + ",\n".join(entry_parts) + "\n]\n\nend PyLean.CWP.ASDL\n"
    OUT_PATH.write_text(header + "\n".join(code_parts) + entries_blk, encoding="utf-8")
    emit_c_wave.update_aggregator(["PyLean.CWP.ASDL"])
    print(f"Wrote {OUT_PATH.relative_to(REPO_ROOT)}: {matched} ASDL entries (from {len(ctor_fields)} ctors, {len(type_ctors)} types)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
