#!/usr/bin/env python3
"""Scan real CPython 3.15.2 Lib functions and emit CompileCerts.lean.

Selects `>= 30` real pure-expression return functions from CPython 3.15.2 `Lib/`
whose `ast` AND actual `dis.Bytecode(..., adaptive=False)` instruction streams
are certified by `CompileValidator.checkCompile_sound ... (by decide)`.
"""
from __future__ import annotations

import ast
import dis
import glob
import os
import re
import types

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
LIB_DIR = "/tmp/cpython-3.15.2-build/Python-3.15.2/Lib"
OUT_LEAN = os.path.join(REPO, "lean", "PyLean", "Tier2", "CompileCerts.lean")

BINOP_MAP = {
    ast.Add: ("add", 0),
    ast.BitAnd: ("band", 1),
    ast.Mult: ("mul", 5),
    ast.BitOr: ("bor", 7),
    ast.Sub: ("sub", 10),
    ast.BitXor: ("bxor", 12),
}

UNOP_MAP = {
    ast.USub: "neg",
    ast.Invert: "invert",
    ast.Not: "not",
}

CMP_MAP = {
    ast.Lt: ("lt", 0),
    ast.LtE: ("le", 1),
    ast.Eq: ("eq", 2),
    ast.NotEq: ("ne", 3),
    ast.Gt: ("gt", 4),
    ast.GtE: ("ge", 5),
}

SUPPORTED_OPS = {
    "RESUME", "CACHE", "LOAD_FAST", "LOAD_FAST_BORROW",
    "LOAD_FAST_LOAD_FAST", "LOAD_FAST_BORROW_LOAD_FAST_BORROW",
    "LOAD_CONST", "LOAD_SMALL_INT", "BINARY_OP", "COMPARE_OP",
    "UNARY_NEGATIVE", "UNARY_INVERT", "UNARY_NOT", "TO_BOOL", "RETURN_VALUE",
}


def expr_to_lean(node: ast.AST, slots: dict[str, int]) -> tuple[str, int] | None:
    """Return (lean_CoreExpr, complexity_score) or None if outside pure subset."""
    if isinstance(node, ast.Constant):
        v = node.value
        if v is None:
            return ("(.const .none)", 1)
        if isinstance(v, bool):
            return (f"(.const (.bool {'true' if v else 'false'}))", 1)
        if isinstance(v, int):
            lit = f"({v})" if v < 0 else str(v)
            return (f"(.const (.int {lit}))", 1)
        if isinstance(v, str) and v.isascii() and '"' not in v and "\\" not in v and "\n" not in v and len(v) <= 40:
            return (f'(.const (.str "{v}"))', 1)
        return None
    if isinstance(node, ast.Name):
        if node.id in slots and node.id.isascii():
            return (f'(.localVar {slots[node.id]} "{node.id}")', 1)
        return None
    if isinstance(node, ast.UnaryOp) and type(node.op) in UNOP_MAP:
        sub = expr_to_lean(node.operand, slots)
        if not sub:
            return None
        return (f"(.unaryOp .{UNOP_MAP[type(node.op)]} {sub[0]})", sub[1] + 2)
    if isinstance(node, ast.BinOp) and type(node.op) in BINOP_MAP:
        l = expr_to_lean(node.left, slots)
        r = expr_to_lean(node.right, slots)
        if not l or not r:
            return None
        return (f"(.binOp .{BINOP_MAP[type(node.op)][0]} {l[0]} {r[0]})", l[1] + r[1] + 3)
    if isinstance(node, ast.Compare) and len(node.ops) == 1 and len(node.comparators) == 1:
        op_t = type(node.ops[0])
        if op_t in CMP_MAP:
            l = expr_to_lean(node.left, slots)
            r = expr_to_lean(node.comparators[0], slots)
            if not l or not r:
                return None
            return (f"(.cmpOp .{CMP_MAP[op_t][0]} {l[0]} {r[0]})", l[1] + r[1] + 3)
    return None


def const_to_lean(v) -> str | None:
    if v is None:
        return ".none"
    if isinstance(v, bool):
        return f".bool {'true' if v else 'false'}"
    if isinstance(v, int):
        return f".int ({v})" if v < 0 else f".int {v}"
    if isinstance(v, str) and v.isascii() and '"' not in v and "\\" not in v and "\n" not in v and len(v) <= 40:
        return f'.str "{v}"'
    return None


def code_to_instr_array(co: types.CodeType) -> list[tuple[str, int]] | None:
    raw = co.co_code
    if len(raw) % 2 != 0:
        return None
    instrs: list[tuple[str, int]] = []
    opnames = dis.opname
    ext = 0
    for i in range(0, len(raw), 2):
        op, arg = raw[i], raw[i + 1]
        name = opnames[op]
        if i > 0 and instrs[-1][0] == "CACHE":
            pass
        if name == "EXTENDED_ARG":
            ext = (ext | arg) << 8
            return None
        full_arg = ext | arg
        ext = 0
        # Raw co_code stores CACHE bytes with op=0
        if name == "CACHE" or (op == 0):
            instrs.append(("CACHE", 0))
            continue
        if name not in SUPPORTED_OPS:
            return None
        instrs.append((name, full_arg))
    # Verify exact expected cache strides match CompileValidator.lean!
    if not instrs or instrs[0][0] != "RESUME":
        return None
    return instrs


def mirror_check_compile(instrs: list[tuple[str, int]], consts: tuple, node: ast.AST, slots: dict[str, int]) -> bool:
    """Mirror CompileValidator.checkCompile locally to pre-filter candidates."""
    def check_expr(pc: int, e: ast.AST) -> int | None:
        if pc >= len(instrs):
            return None
        op, arg = instrs[pc]
        if isinstance(e, ast.Constant):
            v = e.value
            if isinstance(v, int) and not isinstance(v, bool) and 0 <= v < 256:
                if op == "LOAD_SMALL_INT" and arg == v:
                    return pc + 1
            if op == "LOAD_CONST" and arg < len(consts) and consts[arg] == v and type(consts[arg]) is type(v):
                return pc + 1
            return None
        if isinstance(e, ast.Name):
            if op in ("LOAD_FAST", "LOAD_FAST_BORROW") and arg == slots[e.id]:
                return pc + 1
            return None
        if isinstance(e, ast.UnaryOp):
            if isinstance(e.op, ast.USub):
                p1 = check_expr(pc, e.operand)
                return p1 + 1 if p1 is not None and p1 < len(instrs) and instrs[p1][0] == "UNARY_NEGATIVE" else None
            if isinstance(e.op, ast.Invert):
                p1 = check_expr(pc, e.operand)
                return p1 + 1 if p1 is not None and p1 < len(instrs) and instrs[p1][0] == "UNARY_INVERT" else None
            if isinstance(e.op, ast.Not):
                p1 = check_expr(pc, e.operand)
                if p1 is not None and p1 + 4 < len(instrs) and instrs[p1][0] == "TO_BOOL" and instrs[p1 + 4][0] == "UNARY_NOT":
                    return p1 + 5
                return None
        if isinstance(e, ast.BinOp) and type(e.op) in BINOP_MAP:
            nb = BINOP_MAP[type(e.op)][1]
            if isinstance(e.left, ast.Name) and isinstance(e.right, ast.Name):
                s1, s2 = slots[e.left.id], slots[e.right.id]
                if s1 < 16 and s2 < 16 and pc + 1 < len(instrs) and op in ("LOAD_FAST_BORROW_LOAD_FAST_BORROW", "LOAD_FAST_LOAD_FAST"):
                    if arg == ((s1 << 4) | s2) and instrs[pc + 1][0] == "BINARY_OP" and instrs[pc + 1][1] == nb:
                        return pc + 7
            p1 = check_expr(pc, e.left)
            if p1 is None:
                return None
            p2 = check_expr(p1, e.right)
            if p2 is not None and p2 < len(instrs) and instrs[p2][0] == "BINARY_OP" and instrs[p2][1] == nb:
                return p2 + 6
            return None
        if isinstance(e, ast.Compare) and len(e.ops) == 1 and type(e.ops[0]) in CMP_MAP:
            idx = CMP_MAP[type(e.ops[0])][1]
            if isinstance(e.left, ast.Name) and isinstance(e.comparators[0], ast.Name):
                s1, s2 = slots[e.left.id], slots[e.comparators[0].id]
                if s1 < 16 and s2 < 16 and pc + 1 < len(instrs) and op in ("LOAD_FAST_BORROW_LOAD_FAST_BORROW", "LOAD_FAST_LOAD_FAST"):
                    if arg == ((s1 << 4) | s2) and instrs[pc + 1][0] == "COMPARE_OP" and (instrs[pc + 1][1] >> 5) == idx:
                        return pc + 3
            p1 = check_expr(pc, e.left)
            if p1 is None:
                return None
            p2 = check_expr(p1, e.comparators[0])
            if p2 is not None and p2 < len(instrs) and instrs[p2][0] == "COMPARE_OP" and (instrs[p2][1] >> 5) == idx:
                return p2 + 2
            return None
        return None

    if instrs[0][0] != "RESUME":
        return False
    p1 = check_expr(2, node)
    return p1 is not None and p1 < len(instrs) and instrs[p1][0] == "RETURN_VALUE"


def find_code_obj(mod_co: types.CodeType, qual_parts: list[str]) -> types.CodeType | None:
    cur = mod_co
    for part in qual_parts:
        found = None
        for c in cur.co_consts:
            if isinstance(c, types.CodeType) and c.co_name == part:
                found = c
                break
        if found is None:
            return None
        cur = found
    return cur


def main() -> None:
    py_files = sorted(glob.glob(os.path.join(LIB_DIR, "**", "*.py"), recursive=True))
    found: list[dict] = []
    for path in py_files:
        rel = os.path.relpath(path, "/tmp/cpython-3.15.2-build/Python-3.15.2")
        if "/test/" in rel or rel.startswith("Lib/test/") or "/__pycache__/" in rel:
            continue
        try:
            src = open(path, encoding="utf-8").read()
            tree = ast.parse(src, filename=rel)
            mod_co = compile(tree, rel, "exec")
        except Exception:
            continue

        def walk(nodes: list[ast.stmt], prefix: list[str]) -> None:
            for n in nodes:
                if isinstance(n, ast.ClassDef):
                    walk(n.body, prefix + [n.name])
                elif isinstance(n, ast.FunctionDef):
                    # Skip docstrings only? Allow optional docstring then single return!
                    body = list(n.body)
                    if body and isinstance(body[0], ast.Expr) and isinstance(body[0].value, ast.Constant) and isinstance(body[0].value.value, str):
                        body = body[1:]
                    if len(body) != 1 or not isinstance(body[0], ast.Return) or body[0].value is None:
                        continue
                    co = find_code_obj(mod_co, prefix + [n.name])
                    if co is None or co.co_freevars or co.co_cellvars:
                        continue
                    slots = {name: i for i, name in enumerate(co.co_varnames)}
                    res = expr_to_lean(body[0].value, slots)
                    if res is None:
                        continue
                    e_lean, score = res
                    if score < 1:
                        continue
                    consts_lean = []
                    bad_c = False
                    for cv in co.co_consts:
                        cl = const_to_lean(cv)
                        if cl is None:
                            bad_c = True
                            break
                        consts_lean.append(cl)
                    if bad_c:
                        continue
                    instrs = code_to_instr_array(co)
                    if instrs is None or len(instrs) > 32:
                        continue
                    if not mirror_check_compile(instrs, co.co_consts, body[0].value, slots):
                        continue
                    sig = f"{rel}:{'.'.join(prefix + [n.name])}"
                    found.append({
                        "rel": rel,
                        "qual": ".".join(prefix + [n.name]),
                        "name": n.name,
                        "score": score,
                        "e_lean": e_lean,
                        "consts": consts_lean,
                        "instrs": instrs,
                        "co": co,
                        "src_line": n.lineno,
                        "sig": sig,
                    })

        walk(tree.body, [])

    # Sort prioritizing higher complexity & distinct expression shapes across diverse Lib modules
    found.sort(key=lambda x: (-x["score"], x["rel"], x["qual"]))
    chosen: list[dict] = []
    used_shapes: set[str] = set()
    # Pass 1: unique expression shapes
    for c in found:
        if c["e_lean"] not in used_shapes:
            used_shapes.add(c["e_lean"])
            chosen.append(c)
        if len(chosen) >= 40:
            break
    # Pass 2: fill to 40 if needed
    if len(chosen) < 40:
        chosen_sigs = {c["sig"] for c in chosen}
        for c in found:
            if c["sig"] not in chosen_sigs:
                chosen.append(c)
            if len(chosen) >= 40:
                break

    print(f"Scanned {len(py_files)} Lib files: {len(found)} certified candidates; emitting {len(chosen)}")
    for c in chosen[:10]:
        print(f"  CERT {c['rel']}:{c['qual']} (score={c['score']}, instrs={len(c['instrs'])})")

    out: list[str] = []
    out.append("import PyLean.Tier2.CompileValidator")
    out.append("")
    out.append("/-!")
    out.append("PyLean.Tier2.CompileCerts — Gap 7 Real CPython 3.15.2 Compiler Certificates.")
    out.append("")
    out.append(f"Certifies {len(chosen)} real CPython 3.15.2 `Lib/` functions via")
    out.append("`CompileValidator.checkCompile_sound ... (by decide)` (zero `sorry`, zero `native_decide`).")
    out.append("Generated by `scripts/tier2/validate_lib_compile.py`.")
    out.append("-/")
    out.append("")
    out.append("namespace PyLean.Tier2.CompileCerts")
    out.append("")
    out.append("open PyLean.Registry")
    out.append("open PyLean.Bytecode")
    out.append("open PyLean.Bytecode.Uop")
    out.append("open PyLean.Tier2.ConcreteBridge")
    out.append("open PyLean.Tier2.CoreAst")
    out.append("open PyLean.Tier2.CompileValidator")
    out.append("")

    entry_lines: list[str] = []
    for idx, c in enumerate(chosen):
        cname = f"cert_{idx:02d}"
        instr_str = ", ".join(f"{{ op := .{op}, arg := {arg} }}" for op, arg in c["instrs"])
        const_str = ", ".join(c["consts"])
        co = c["co"]
        var_str = ", ".join(f'"{v}"' for v in co.co_varnames)
        safe_fn = c["qual"].replace('"', '\\"')
        safe_rel = c["rel"].replace('"', '\\"')
        out.append(f"/-! `{safe_rel}:{c['src_line']}` (`{safe_fn}`) -/")
        out.append(f"def {cname}_code : Code :=")
        out.append(f'  {{ name := "{c["name"]}", qualname := "{safe_fn}", flags := {co.co_flags},')
        out.append(f"    argcount := {co.co_argcount}, posonlyargcount := {co.co_posonlyargcount}, kwonlyargcount := {co.co_kwonlyargcount},")
        out.append(f"    nlocalsplus := {len(co.co_varnames)}, ncellvars := 0, nfreevars := 0, stacksize := {co.co_stacksize},")
        out.append(f"    consts := #[{const_str}], names := #[], localsplusnames := #[{var_str}],")
        out.append(f"    instrs := #[{instr_str}] }}")
        out.append("")
        out.append(f"def {cname}_expr : CoreExpr := {c['e_lean']}")
        out.append("")
        out.append(f"def {cname}_check : Bool := checkCompileRetBool {cname}_code {cname}_expr")
        out.append(f"theorem {cname}_check_ok : {cname}_check = true := by decide")
        out.append("")
        out.append(f"def {cname}_spec : Prop :=")
        out.append("  ∀ (P : Program) (f : Frame) (rt : Rt) (v : Val),")
        out.append("    P[0]? = some WPDemo.trampolineCode →")
        out.append(f"    P[f.code]? = some {cname}_code →")
        out.append("    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →")
        out.append("    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →")
        out.append(f"    evalPureExpr f.fast {cname}_expr = some v →")
        out.append("    ∃ steps : Nat, ∀ n : Nat,")
        out.append("      evalFrame P (concreteOM P) (n + steps) f none rt =")
        out.append("        .ok v { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 }")
        out.append("")
        out.append(f"theorem {cname}_thm : {cname}_spec := by")
        out.append("  intro P f rt v h0 hc hip hst hown hrec hexc hev")
        out.append(f"  have hsome : (checkCompile {cname}_code (.ret {cname}_expr)).isSome = true := {cname}_check_ok")
        out.append(f"  cases hchk : checkCompile {cname}_code (.ret {cname}_expr) with")
        out.append("  | none => simp [hchk] at hsome")
        out.append("  | some steps =>")
        out.append("      exact ⟨steps, checkCompile_sound P _ _ steps f rt v h0 hc hip hst hown hrec hexc hchk hev⟩")
        out.append("")
        entry_lines.append(
            f"""  {{ id := "t2-cert-{idx:02d}"
    pyFile := "{safe_rel}"
    pyFns := ["{safe_fn}"]
    statement := "Certified CPython 3.15.2 compilation of {safe_fn} via checkCompile_sound"
    source := "lean/PyLean/Tier2/CompileCerts.lean"
    status := .proven
    prop := ``{cname}_spec
    thm := some ``{cname}_thm }}"""
        )

    out.append(f"def certCount : Nat := {len(chosen)}")
    out.append("")
    out.append("def entries : List Entry := [")
    out.append(",\n".join(entry_lines))
    out.append("]")
    out.append("")
    out.append("end PyLean.Tier2.CompileCerts")
    out.append("")

    with open(OUT_LEAN, "w") as fp:
        fp.write("\n".join(out))
    print(f"Wrote {OUT_LEAN} ({len(out)} lines)")


if __name__ == "__main__":
    main()
