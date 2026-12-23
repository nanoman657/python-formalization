#!/usr/bin/env python3
"""extract_c_ast.py — Macro-intercepted clang JSON AST extractor -> CFuncIR JSON.

For a given CPython 3.15.2 source file (e.g. `Modules/_queuemodule.c` or
`Objects/dictobject.c`), injects `c_wp_macro_stubs.h` after the top #include
block (preserving exact #line numbers), runs `clang -fsyntax-only -Xclang -ast-dump=json`,
falls back cleanly to raw clang AST if needed, matches `FunctionDecl` nodes to
`coverage/methods/*.tsv` rows, and lowers them to a compact deterministic `CFuncIR`.
"""
from __future__ import annotations

import argparse
import csv
import json
import os
import pathlib
import re
import subprocess
import sys
import tempfile
from typing import Any, Dict, List, Optional, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
SCRIPT_DIR = pathlib.Path(__file__).resolve().parent
STUBS_HEADER = SCRIPT_DIR / "c_wp_macro_stubs.h"
DEFAULT_CPY = pathlib.Path("/tmp/cpython-3.15.2-build/Python-3.15.2")
METHODS_DIR = REPO_ROOT / "coverage" / "methods"

EXTRA_INCLUDE_DIRS = [
    "Modules/_decimal/libmpdec",
    "Modules/expat",
    "Modules/_hacl/include",
    "Modules/_hacl",
    "Modules/_sqlite",
    "Modules/_ctypes",
    "Modules/_io",
    "Modules/cjkcodecs",
    "Modules/_blake2",
    "Objects",
    "Python",
    "Parser",
    "Include/internal/mimalloc",
]

BINOP_MAP = {
    "+": "add", "-": "sub", "*": "mul", "/": "div", "%": "mod",
    "==": "eq", "!=": "ne", "<": "lt", "<=": "le", ">": "gt", ">=": "ge",
    "&&": "and", "||": "or",
    "&": "band", "|": "bor", "^": "bxor", "<<": "shl", ">>": "shr",
}
COMPOUND_MAP = {
    "+=": "add", "-=": "sub", "*=": "mul", "/=": "div", "%=": "mod",
    "&=": "band", "|=": "bor", "^=": "bxor", "<<=": "shl", ">>=": "shr",
}
UNOP_MAP = {
    "-": "neg", "+": "pos", "!": "not", "~": "bnot", "*": "deref", "&": "addr",
}


def load_tsv_rows(rel_file: str, status_filter: Optional[str] = "todo") -> List[Dict[str, str]]:
    area = rel_file.split("/")[0]
    tsv_name = rel_file.replace("/", "__") + ".tsv"
    p = METHODS_DIR / tsv_name
    if not p.exists():
        # Try glob fallback for unusual path encodings
        rows = []
        for cand in sorted(METHODS_DIR.glob(f"{area}__*.tsv")):
            with cand.open(newline="", encoding="utf-8") as f:
                for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"):
                    if r["file"] == rel_file and (status_filter is None or r["status"] == status_filter):
                        rows.append(r)
        return rows
    with p.open(newline="", encoding="utf-8") as f:
        return [
            r for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\")
            if r["file"] == rel_file and (status_filter is None or r["status"] == status_filter)
        ]


def build_clang_cmd(src_path: pathlib.Path, orig_path: pathlib.Path, cpy: pathlib.Path, extra_defines: Optional[List[str]] = None) -> List[str]:
    rel = str(orig_path.relative_to(cpy)) if str(orig_path).startswith(str(cpy)) else orig_path.name
    cmd = [
        "clang", "-fsyntax-only", "-Xclang", "-ast-dump=json",
        "-Wno-everything",
        f"-I{cpy}",
        f"-I{cpy / 'Include'}",
        f"-I{cpy / 'Include' / 'internal'}",
    ]
    if orig_path.parent.name != "stringlib":
        cmd.append(f"-I{orig_path.parent}")
    for d in EXTRA_INCLUDE_DIRS:
        if rel.startswith(d):
            p = cpy / d
            if p.is_dir():
                cmd.append(f"-I{p}")
    # Also add parent subdirs for known multi-file modules
    if rel.startswith("Modules/_decimal/"):
        cmd.append(f"-I{cpy / 'Modules/_decimal/libmpdec'}")
    elif rel.startswith("Modules/_blake2/"):
        cmd.append(f"-I{cpy / 'Modules/_blake2'}")
        cmd.append(f"-I{cpy / 'Modules/_hacl/include'}")
    elif rel.startswith("Modules/_hacl/") or rel.startswith("Modules/_sha") or rel.startswith("Modules/_md5"):
        cmd.append(f"-I{cpy / 'Modules/_hacl/include'}")
        cmd.append(f"-I{cpy / 'Modules/_hacl'}")
    elif rel.startswith("Modules/pyexpat") or rel.startswith("Modules/expat"):
        cmd.append(f"-I{cpy / 'Modules/expat'}")
    elif rel.startswith("Modules/_ctypes"):
        cmd.append(f"-I{cpy / 'Modules/_ctypes'}")
    elif rel.startswith("Modules/_sqlite"):
        cmd.append(f"-I{cpy / 'Modules/_sqlite'}")
    elif rel.startswith("Modules/_io"):
        cmd.append(f"-I{cpy / 'Modules/_io'}")
    if rel.startswith("Modules/"):
        cmd.append("-DPy_BUILD_CORE_MODULE")
    else:
        cmd.append("-DPy_BUILD_CORE")
    cmd.append("-D_GNU_SOURCE")
    if extra_defines:
        cmd.extend(extra_defines)
    cmd.append(str(src_path))
    return cmd


def inject_stubs(src_text: str, orig_path: pathlib.Path) -> str:
    """Inject `#include "c_wp_macro_stubs.h"` after the initial #include block."""
    lines = src_text.splitlines(keepends=True)
    # Find the end of the leading include/comment/ifdef region (after Python.h include).
    insert_idx = 0
    saw_python_h = False
    for i, ln in enumerate(lines[:250]):
        s = ln.strip()
        if re.match(r'#\s*include\s*["<]Python\.h[">]', s):
            saw_python_h = True
            insert_idx = i + 1
        elif saw_python_h and re.match(r'#\s*include\b', s):
            insert_idx = i + 1
        elif saw_python_h and s and not s.startswith(("//", "/*", "*", "*/", "#")):
            break
    if not saw_python_h:
        return src_text
    # Ensure we aren't inside an unclosed #if (simple balance check on prefix).
    # Instead, just check that inserting right after Python.h / includes is balanced enough;
    # caller always falls back to raw clang if stubbed parse fails.
    prefix = "".join(lines[:insert_idx])
    suffix = "".join(lines[insert_idx:])
    return (
        f'#line 1 "{orig_path}"\n'
        + prefix
        + f'#include "{STUBS_HEADER}"\n'
        + f'#line {insert_idx + 1} "{orig_path}"\n'
        + suffix
    )


def run_clang_ast(orig_path: pathlib.Path, cpy: pathlib.Path, use_stubs: bool = True, extra_defines: Optional[List[str]] = None) -> Tuple[Optional[Dict[str, Any]], str, str]:
    """Return (ast_json, mode, error_msg). mode in {'stubbed', 'raw', 'failed'}."""
    src_text = orig_path.read_text(encoding="utf-8", errors="replace")
    if use_stubs:
        injected = inject_stubs(src_text, orig_path)
        if injected != src_text:
            with tempfile.NamedTemporaryFile(mode="w", suffix=".c", dir=str(orig_path.parent), delete=False, encoding="utf-8") as tf:
                tf.write(injected)
                tmp_path = pathlib.Path(tf.name)
            try:
                cmd = build_clang_cmd(tmp_path, orig_path, cpy, extra_defines=extra_defines)
                proc = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
                if proc.returncode == 0 and proc.stdout.strip():
                    return json.loads(proc.stdout), "stubbed", ""
                stub_err = proc.stderr[:400]
            except Exception as e:
                stub_err = str(e)
            finally:
                try:
                    tmp_path.unlink()
                except OSError:
                    pass
        else:
            stub_err = "no Python.h"
    else:
        stub_err = "skipped"

    # Fallback: raw clang AST
    try:
        cmd = build_clang_cmd(orig_path, orig_path, cpy, extra_defines=extra_defines)
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
        if proc.stdout.strip():
            # clang may return non-zero on minor warnings/errors while still emitting valid AST JSON
            try:
                ast = json.loads(proc.stdout)
                return ast, "raw" if proc.returncode == 0 else "raw_partial", ""
            except json.JSONDecodeError as je:
                return None, "failed", f"json:{je}; stderr:{proc.stderr[:250]}"
        return None, "failed", f"stub:{stub_err} | raw:{proc.stderr[:250]}"
    except Exception as e:
        return None, "failed", str(e)


def _node_line(node: Dict[str, Any]) -> Tuple[int, int]:
    loc = node.get("loc") or {}
    rng = node.get("range") or {}
    b = rng.get("begin") or {}
    e = rng.get("end") or {}
    start = (
        loc.get("presumedLine")
        or (b.get("expansionLoc") or {}).get("presumedLine")
        or b.get("presumedLine")
        or b.get("line")
        or loc.get("line")
        or (b.get("expansionLoc") or {}).get("line")
        or 0
    )
    end = (
        e.get("presumedLine")
        or (e.get("expansionLoc") or {}).get("presumedLine")
        or e.get("line")
        or (e.get("expansionLoc") or {}).get("line")
        or start
    )
    return int(start), int(end)


def _node_file(node: Dict[str, Any]) -> str:
    loc = node.get("loc") or {}
    for k in ("presumedFile", "file"):
        if k in loc:
            return loc[k]
    rng = node.get("range") or {}
    b = rng.get("begin") or {}
    exp = b.get("expansionLoc") or {}
    for src in (exp, b):
        for k in ("presumedFile", "file"):
            if k in src:
                return src[k]
    inc = loc.get("includedFrom") or b.get("includedFrom") or {}
    if "file" in inc:
        return inc["file"]
    return ""


def _unwrap_expr(node: Optional[Dict[str, Any]]) -> Optional[Dict[str, Any]]:
    while node and node.get("kind") in (
        "ImplicitCastExpr", "ParenExpr", "CStyleCastExpr",
        "ExprWithCleanups", "MaterializeTemporaryExpr", "FullExpr",
        "ConstantExpr", "SubstNonTypeTemplateParmExpr",
    ):
        inner = node.get("inner") or []
        if not inner:
            break
        node = inner[0]
    return node


def _eval_enum_init(node: Optional[Dict[str, Any]]) -> Optional[int]:
    if not node:
        return None
    if node.get("kind") == "ConstantExpr" and "value" in node:
        sv = str(node["value"])
        if re.fullmatch(r"-?\d+", sv):
            return int(sv)
    uw = _unwrap_expr(node)
    if not uw:
        return None
    k = uw.get("kind", "")
    if k in ("IntegerLiteral", "CharacterLiteral"):
        try:
            return int(uw.get("value", 0))
        except (ValueError, TypeError):
            return None
    if k == "UnaryOperator" and uw.get("opcode") == "-":
        inner = uw.get("inner") or []
        sub = _eval_enum_init(inner[0]) if inner else None
        return -sub if sub is not None else None
    if k == "UnaryOperator" and uw.get("opcode") == "+":
        inner = uw.get("inner") or []
        return _eval_enum_init(inner[0]) if inner else None
    return None


def collect_enum_values(ast: Dict[str, Any]) -> Dict[str, int]:
    """Walk EnumDecl nodes in clang JSON AST to map EnumConstantDecl names to ints."""
    vals: Dict[str, int] = {}

    def walk(node: Any) -> None:
        if not isinstance(node, dict):
            return
        if node.get("kind") == "EnumDecl":
            next_val: Optional[int] = 0
            for ch in node.get("inner") or []:
                if ch.get("kind") == "EnumConstantDecl":
                    nm = ch.get("name", "")
                    ci = ch.get("inner") or []
                    explicit = _eval_enum_init(ci[0]) if ci else None
                    if explicit is not None:
                        cur = explicit
                    elif next_val is not None:
                        cur = next_val
                    else:
                        cur = None
                    if cur is not None:
                        if nm:
                            vals[nm] = cur
                        next_val = cur + 1
                    else:
                        next_val = None
            return
        for ch in node.get("inner") or []:
            walk(ch)

    walk(ast)
    return vals


_PYRUNTIME_LAYOUT_SUFFIXES = frozenset({"_ascii", "ob_base", "ob_base_", "ascii", "latin1", "data"})


def _fold_pyruntime_field(expr: Dict[str, Any]) -> Dict[str, Any]:
    """Fold _PyRuntime.static_objects.singletons... / _Py_ID(...) field chains without colliding singletons."""
    base_direct = expr.get("base")
    fld = str(expr.get("field", ""))
    if isinstance(base_direct, dict) and base_direct.get("k") == "opaque":
        nm = str(base_direct.get("name", ""))
        if nm.startswith("_Py_ID:"):
            return base_direct if fld in _PYRUNTIME_LAYOUT_SUFFIXES else expr
        if nm.startswith("_PyRuntime:"):
            if fld in _PYRUNTIME_LAYOUT_SUFFIXES:
                return base_direct
            path = nm[len("_PyRuntime:"):]
            if path.endswith(".identifiers") or path == "identifiers":
                ident = fld[4:] if fld.startswith("_py_") else fld
                return {"k": "opaque", "name": f"_Py_ID:{ident}", "args": []}
            return {"k": "opaque", "name": f"_PyRuntime:{path}.{fld}", "args": []}
    fields: List[str] = []
    cur = expr
    while isinstance(cur, dict) and cur.get("k") == "field":
        fields.append(str(cur.get("field", "")))
        cur = cur.get("base")
    if isinstance(cur, dict) and cur.get("k") == "var" and cur.get("name") == "_PyRuntime":
        fields.reverse()
        if fields[:2] == ["static_objects", "singletons"]:
            if "identifiers" in fields:
                idx = fields.index("identifiers")
                if idx + 1 < len(fields):
                    ident = fields[idx + 1]
                    if ident.startswith("_py_"):
                        ident = ident[4:]
                    return {"k": "opaque", "name": f"_Py_ID:{ident}", "args": []}
            return {"k": "opaque", "name": f"_PyRuntime:{'.'.join(fields)}", "args": []}
    return expr


def lower_expr(node: Optional[Dict[str, Any]], depth: int = 0, enum_vals: Optional[Dict[str, int]] = None) -> Dict[str, Any]:
    if node is None or depth > 28:
        return {"k": "opaque", "name": "depth_or_null", "args": []}
    if node.get("kind") == "ConstantExpr" and "value" in node:
        sv = str(node["value"])
        if re.fullmatch(r"-?\d+", sv):
            return {"k": "int", "v": int(sv)}
    node = _unwrap_expr(node)
    if node is None:
        return {"k": "null"}
    kind = node.get("kind", "")
    inner = node.get("inner") or []

    if kind == "IntegerLiteral":
        try:
            v = int(node.get("value", "0"))
        except ValueError:
            v = 0
        return {"k": "int", "v": v}
    if kind == "CharacterLiteral":
        return {"k": "int", "v": int(node.get("value", 0))}
    if kind == "FloatingLiteral":
        return {"k": "opaque", "name": f"float_{node.get('value', '0')}", "args": []}
    if kind == "StringLiteral":
        val = str(node.get("value", ""))
        if val.startswith('"') and val.endswith('"'):
            val = val[1:-1]
        return {"k": "str", "v": val[:80]}
    if kind == "CXXBoolLiteralExpr":
        return {"k": "bool", "v": bool(node.get("value", False))}
    if kind == "DeclRefExpr":
        rd = node.get("referencedDecl") or {}
        name = rd.get("name") or ""
        if rd.get("kind") == "EnumConstantDecl":
            if enum_vals and name in enum_vals:
                return {"k": "int", "v": enum_vals[name]}
            return {"k": "opaque", "name": f"enum:{name}", "args": []}
        if name == "NULL":
            return {"k": "null"}
        if name in ("Py_None", "_Py_NoneStruct"):
            return {"k": "opaque", "name": "Py_None", "args": []}
        if name in ("Py_True", "_Py_TrueStruct"):
            return {"k": "bool", "v": True}
        if name in ("Py_False", "_Py_FalseStruct"):
            return {"k": "bool", "v": False}
        return {"k": "var", "name": name}
    if kind == "MemberExpr":
        name = node.get("name", "")
        base = lower_expr(inner[0], depth + 1, enum_vals) if inner else {"k": "opaque", "name": "no_base", "args": []}
        return _fold_pyruntime_field({"k": "field", "base": base, "field": name})
    if kind == "ArraySubscriptExpr":
        if len(inner) >= 2:
            return {"k": "index", "base": lower_expr(inner[0], depth + 1, enum_vals), "idx": lower_expr(inner[1], depth + 1, enum_vals)}
        return {"k": "opaque", "name": "bad_index", "args": []}
    if kind == "UnaryOperator":
        opc = node.get("opcode", "")
        if opc in UNOP_MAP and inner:
            return {"k": "unop", "op": UNOP_MAP[opc], "arg": lower_expr(inner[0], depth + 1, enum_vals)}
        if opc in ("++", "--") and inner:
            op = "add" if opc == "++" else "sub"
            return {"k": "binop", "op": op, "l": lower_expr(inner[0], depth + 1, enum_vals), "r": {"k": "int", "v": 1}}
        return {"k": "opaque", "name": f"unop_{opc}", "args": [lower_expr(inner[0], depth + 1, enum_vals)] if inner else []}
    if kind == "BinaryOperator":
        opc = node.get("opcode", "")
        if opc in BINOP_MAP and len(inner) >= 2:
            return {"k": "binop", "op": BINOP_MAP[opc], "l": lower_expr(inner[0], depth + 1, enum_vals), "r": lower_expr(inner[1], depth + 1, enum_vals)}
        if opc == "," and inner:
            return lower_expr(inner[-1], depth + 1, enum_vals)
        if opc == "=" and len(inner) >= 2:
            return lower_expr(inner[1], depth + 1, enum_vals)
        return {"k": "opaque", "name": f"binop_{opc}", "args": [lower_expr(x, depth + 1, enum_vals) for x in inner[:2]]}
    if kind == "ConditionalOperator" and len(inner) >= 3:
        return {"k": "ite", "c": lower_expr(inner[0], depth + 1, enum_vals), "t": lower_expr(inner[1], depth + 1, enum_vals), "e": lower_expr(inner[2], depth + 1, enum_vals)}
    if kind == "BinaryConditionalOperator" and len(inner) >= 2:
        c = lower_expr(inner[0], depth + 1, enum_vals)
        return {"k": "ite", "c": c, "t": c, "e": lower_expr(inner[1], depth + 1, enum_vals)}
    if kind == "CallExpr" and inner:
        callee = _unwrap_expr(inner[0])
        cname = ""
        if callee and callee.get("kind") == "DeclRefExpr":
            cname = (callee.get("referencedDecl") or {}).get("name", "")
        elif callee and callee.get("kind") == "MemberExpr":
            cname = callee.get("name", "")
        if not cname:
            cname = "indirect_call"
        args = [lower_expr(a, depth + 1, enum_vals) for a in inner[1:8]]
        return {"k": "call", "fn": cname, "args": args}
    if kind == "UnaryExprOrTypeTraitExpr":
        arg_t = node.get("argType", {}).get("qualType", "")
        return {"k": "opaque", "name": f"sizeof_{re.sub(r'[^A-Za-z0-9_]', '_', arg_t)}", "args": []}
    if kind == "CompoundLiteralExpr":
        return {"k": "opaque", "name": "compound_lit", "args": []}
    if kind == "InitListExpr":
        return {"k": "opaque", "name": "init_list", "args": [lower_expr(a, depth + 1, enum_vals) for a in inner[:4]]}
    if kind == "OpaqueValueExpr":
        return {"k": "opaque", "name": "opaque_val", "args": []}
    if kind == "StmtExpr":
        return {"k": "opaque", "name": "stmt_expr", "args": []}
    if kind == "PredefinedExpr":
        return {"k": "str", "v": str(node.get("name", ""))}
    return {"k": "opaque", "name": kind or "unknown", "args": []}


def _extract_lvalue(node: Optional[Dict[str, Any]], enum_vals: Optional[Dict[str, int]] = None) -> Tuple[str, Dict[str, Any]]:
    node = _unwrap_expr(node)
    if not node:
        return "none", {}
    kind = node.get("kind", "")
    inner = node.get("inner") or []
    if kind == "DeclRefExpr":
        return "var", {"name": (node.get("referencedDecl") or {}).get("name", "_")}
    if kind == "MemberExpr" and inner:
        return "field", {"base": lower_expr(inner[0], enum_vals=enum_vals), "field": node.get("name", "_")}
    if kind == "ArraySubscriptExpr" and len(inner) >= 2:
        return "index", {"base": lower_expr(inner[0], enum_vals=enum_vals), "idx": lower_expr(inner[1], enum_vals=enum_vals)}
    return "other", {}


def _seq_stmts(stmts: List[Dict[str, Any]]) -> Dict[str, Any]:
    clean = [s for s in stmts if s and s.get("k") != "nop"]
    if not clean:
        return {"k": "nop"}
    acc = clean[-1]
    for s in reversed(clean[:-1]):
        acc = {"k": "seq", "a": s, "b": acc}
    return acc


def lower_stmt(node: Optional[Dict[str, Any]], depth: int = 0, enum_vals: Optional[Dict[str, int]] = None) -> Dict[str, Any]:
    if node is None or depth > 24:
        return {"k": "nop"}
    kind = node.get("kind", "")
    inner = node.get("inner") or []

    if kind in ("NullStmt", "EmptyDecl", "StaticAssertDecl"):
        return {"k": "nop"}
    if kind == "CompoundStmt":
        return _seq_stmts([lower_stmt(c, depth + 1, enum_vals) for c in inner])
    if kind == "DeclStmt":
        out = []
        for d in inner:
            if d.get("kind") == "VarDecl":
                vname = d.get("name", "_")
                d_inner = d.get("inner") or []
                if d_inner:
                    rhs = _unwrap_expr(d_inner[-1])
                    if rhs and rhs.get("kind") == "CallExpr":
                        ce = lower_expr(rhs, depth + 1, enum_vals)
                        out.append({"k": "callAssign", "lhs": vname, "fn": ce["fn"], "args": ce["args"]})
                    else:
                        out.append({"k": "assignLocal", "name": vname, "val": lower_expr(d_inner[-1], depth + 1, enum_vals)})
        return _seq_stmts(out)
    if kind == "ReturnStmt":
        if not inner:
            return {"k": "ret", "val": {"k": "void"}}
        return {"k": "ret", "val": lower_expr(inner[0], depth + 1, enum_vals)}
    if kind == "IfStmt":
        # Clang IfStmt inner: [cond, then, else?] (ignoring hasInit/hasVar by taking non-DeclStmt or last 2-3)
        cond_node = inner[0] if len(inner) >= 1 else None
        then_node = inner[1] if len(inner) >= 2 else None
        else_node = inner[2] if len(inner) >= 3 else None
        if node.get("hasVar") and len(inner) >= 3:
            cond_node, then_node = inner[1], inner[2]
            else_node = inner[3] if len(inner) >= 4 else None
        return {
            "k": "if",
            "cond": lower_expr(cond_node, depth + 1, enum_vals),
            "then": lower_stmt(then_node, depth + 1, enum_vals),
            "else": lower_stmt(else_node, depth + 1, enum_vals) if else_node else {"k": "nop"},
        }
    if kind == "WhileStmt" and len(inner) >= 2:
        return {
            "k": "while",
            "cond": lower_expr(inner[0], depth + 1, enum_vals),
            "body": lower_stmt(inner[1], depth + 1, enum_vals),
        }
    if kind == "DoStmt" and len(inner) >= 2:
        body = lower_stmt(inner[0], depth + 1, enum_vals)
        cond = lower_expr(inner[1], depth + 1, enum_vals)
        if (cond.get("k") == "int" and cond.get("v") == 0) or (cond.get("k") == "bool" and cond.get("v") is False):
            return body
        return {"k": "seq", "a": body, "b": {"k": "while", "cond": cond, "body": body}}
    if kind == "ForStmt":
        # Clang ForStmt inner typically: [init, null, cond, inc, body] (len 5)
        init_s = lower_stmt(inner[0], depth + 1, enum_vals) if len(inner) >= 1 else {"k": "nop"}
        cond_e = lower_expr(inner[2], depth + 1, enum_vals) if len(inner) >= 3 and inner[2] else {"k": "bool", "v": True}
        inc_s = lower_stmt(inner[3], depth + 1, enum_vals) if len(inner) >= 4 else {"k": "nop"}
        body_s = lower_stmt(inner[4], depth + 1, enum_vals) if len(inner) >= 5 else (lower_stmt(inner[-1], depth + 1, enum_vals) if inner else {"k": "nop"})
        return {"k": "seq", "a": init_s, "b": {"k": "while", "cond": cond_e, "body": _seq_stmts([body_s, inc_s])}}
    if kind == "SwitchStmt" and len(inner) >= 2:
        cond = lower_expr(inner[0], depth + 1, enum_vals)
        body_node = inner[1]
        cases = []
        default_s = {"k": "nop"}
        if body_node.get("kind") == "CompoundStmt":
            cur_val: Optional[int] = None
            cur_is_def = False
            cur_stmts: List[Dict[str, Any]] = []

            def flush():
                nonlocal cur_val, cur_is_def, cur_stmts, default_s
                if cur_is_def:
                    default_s = _seq_stmts(cur_stmts)
                elif cur_val is not None:
                    cases.append({"val": cur_val, "body": _seq_stmts(cur_stmts)})
                cur_val = None
                cur_is_def = False
                cur_stmts = []

            for ch in body_node.get("inner") or []:
                if ch.get("kind") == "CaseStmt":
                    flush()
                    ci = ch.get("inner") or []
                    ce = lower_expr(ci[0], depth + 1, enum_vals) if ci else {}
                    if ce.get("k") == "int":
                        cur_val = ce["v"]
                    if len(ci) >= 2:
                        cur_stmts.append(lower_stmt(ci[-1], depth + 1, enum_vals))
                elif ch.get("kind") == "DefaultStmt":
                    flush()
                    cur_is_def = True
                    di = ch.get("inner") or []
                    if di:
                        cur_stmts.append(lower_stmt(di[-1], depth + 1, enum_vals))
                elif ch.get("kind") == "BreakStmt":
                    continue
                else:
                    cur_stmts.append(lower_stmt(ch, depth + 1, enum_vals))
            flush()
        return {"k": "switch", "cond": cond, "cases": cases, "default": default_s}
    if kind == "LabelStmt" and inner:
        return lower_stmt(inner[-1], depth + 1, enum_vals)
    if kind in ("BreakStmt", "ContinueStmt"):
        return {"k": "nop"}
    if kind == "GotoStmt":
        return {"k": "nop"}
    if kind == "AttributedStmt" and inner:
        return lower_stmt(inner[-1], depth + 1, enum_vals)

    # Expression statements (assignments, compound assignments, ++/--, calls)
    unw = _unwrap_expr(node)
    if not unw:
        return {"k": "nop"}
    ek = unw.get("kind", "")
    ei = unw.get("inner") or []
    if ek == "BinaryOperator" and len(ei) >= 2:
        opc = unw.get("opcode", "")
        if opc == "=":
            lkind, linfo = _extract_lvalue(ei[0], enum_vals=enum_vals)
            rhs_unw = _unwrap_expr(ei[1])
            if lkind == "var" and rhs_unw and rhs_unw.get("kind") == "CallExpr":
                ce = lower_expr(rhs_unw, depth + 1, enum_vals)
                return {"k": "callAssign", "lhs": linfo["name"], "fn": ce["fn"], "args": ce["args"]}
            rhs = lower_expr(ei[1], depth + 1, enum_vals)
            if lkind == "var":
                return {"k": "assignLocal", "name": linfo["name"], "val": rhs}
            if lkind == "field":
                return {"k": "assignField", "base": linfo["base"], "field": linfo["field"], "val": rhs}
            if lkind == "index":
                return {"k": "assignIndex", "base": linfo["base"], "idx": linfo["idx"], "val": rhs}
        return {"k": "exprStmt", "expr": lower_expr(unw, depth + 1, enum_vals)}
    if ek == "CompoundAssignOperator" and len(ei) >= 2:
        opc = unw.get("opcode", "")
        bop = COMPOUND_MAP.get(opc)
        lkind, linfo = _extract_lvalue(ei[0], enum_vals=enum_vals)
        if bop:
            new_val = {"k": "binop", "op": bop, "l": lower_expr(ei[0], depth + 1, enum_vals), "r": lower_expr(ei[1], depth + 1, enum_vals)}
            if lkind == "var":
                return {"k": "assignLocal", "name": linfo["name"], "val": new_val}
            if lkind == "field":
                return {"k": "assignField", "base": linfo["base"], "field": linfo["field"], "val": new_val}
            if lkind == "index":
                return {"k": "assignIndex", "base": linfo["base"], "idx": linfo["idx"], "val": new_val}
    if ek == "UnaryOperator" and unw.get("opcode") in ("++", "--") and ei:
        op = "add" if unw.get("opcode") == "++" else "sub"
        lkind, linfo = _extract_lvalue(ei[0], enum_vals=enum_vals)
        new_val = {"k": "binop", "op": op, "l": lower_expr(ei[0], depth + 1, enum_vals), "r": {"k": "int", "v": 1}}
        if lkind == "var":
            return {"k": "assignLocal", "name": linfo["name"], "val": new_val}
        if lkind == "field":
            return {"k": "assignField", "base": linfo["base"], "field": linfo["field"], "val": new_val}
        if lkind == "index":
            return {"k": "assignIndex", "base": linfo["base"], "idx": linfo["idx"], "val": new_val}
    if ek == "CallExpr":
        return {"k": "exprStmt", "expr": lower_expr(unw, depth + 1, enum_vals)}
    return {"k": "nop"}


def collect_func_decls(ast: Dict[str, Any], target_path: pathlib.Path, allow_template_files: bool = False) -> Dict[str, List[Dict[str, Any]]]:
    """Collect FunctionDecl definitions originating in target_path (or template wrappers when allow_template_files)."""
    by_name: Dict[str, List[Dict[str, Any]]] = {}
    target_str = str(target_path)
    target_base = target_path.name
    cur_file = ""
    for node in ast.get("inner") or []:
        f = _node_file(node)
        if f and "c_wp_macro_stubs.h" not in f:
            cur_file = f
        if node.get("kind") != "FunctionDecl":
            continue
        inner = node.get("inner") or []
        has_body = any(c.get("kind") == "CompoundStmt" for c in inner)
        if not has_body:
            continue
        # Prefer the FunctionDecl's own loc file (not a nested expansion/header)
        nf = f if f else cur_file
        if nf and "c_wp_macro_stubs.h" in nf:
            continue
        if allow_template_files:
            if nf and nf.startswith("/usr/include/"):
                continue
        else:
            # If stubbed via #line, nf matches target_base; also allow matching when cur_file is empty
            if nf and not (nf == target_str or nf.endswith("/" + target_base)):
                continue
        name = node.get("name", "")
        if name:
            by_name.setdefault(name, []).append(node)
    return by_name


def parse_clinic_file(c_path: pathlib.Path) -> Dict[str, Dict[str, Any]]:
    """Parse clinic/*.c.h for parameter types and docstrings (best-effort)."""
    clinic = c_path.parent / "clinic" / (c_path.name + ".h")
    if not clinic.exists():
        return {}
    info: Dict[str, Dict[str, Any]] = {}
    text = clinic.read_text(encoding="utf-8", errors="replace")
    for m in re.finditer(r"static\s+[\w\s\*]+\s+(\w+_impl)\s*\(([^)]*)\);", text):
        fn, params_raw = m.group(1), m.group(2)
        params = [p.strip() for p in params_raw.split(",") if p.strip() and p.strip() != "void"]
        info[fn] = {"params": params}
    return info


def _match_rows_from_ast(
    rows: List[Dict[str, str]],
    ast: Dict[str, Any],
    orig_path: pathlib.Path,
    rel_file: str,
    clinic: Dict[str, Dict[str, Any]],
    enum_vals: Dict[str, int],
    alias_stringlib: bool = False,
) -> Tuple[List[Dict[str, Any]], List[Dict[str, str]]]:
    decls = collect_func_decls(ast, orig_path, allow_template_files=alias_stringlib)
    if alias_stringlib:
        for nm, lst in list(decls.items()):
            for pfx in ("ascii_", "asciilib_", "ucs1_", "ucs1lib_", "ucs2_", "ucs2lib_", "ucs4_", "ucs4lib_"):
                if nm.startswith(pfx):
                    decls.setdefault("stringlib_" + nm[len(pfx):], lst)
    extracted: List[Dict[str, Any]] = []
    still_unmatched: List[Dict[str, str]] = []
    for row in rows:
        name = row["name"]
        l1, l2 = int(row["line"]), int(row["endline"])
        cands = decls.get(name, [])
        chosen = None
        if len(cands) == 1:
            chosen = cands[0]
        elif len(cands) > 1:
            for c in cands:
                cs, ce = _node_line(c)
                if l1 - 3 <= cs <= l2 + 3:
                    chosen = c
                    break
            if chosen is None:
                chosen = cands[0]
        if chosen is None:
            still_unmatched.append(row)
            continue

        params = []
        param_types = []
        body_node = None
        for ch in chosen.get("inner") or []:
            if ch.get("kind") == "ParmVarDecl":
                params.append(ch.get("name") or f"arg{len(params)}")
                param_types.append((ch.get("type") or {}).get("qualType", ""))
            elif ch.get("kind") == "CompoundStmt":
                body_node = ch
        ret_type = (chosen.get("type") or {}).get("qualType", "").split("(")[0].strip()
        body_ir = lower_stmt(body_node, enum_vals=enum_vals)
        has_loop = '"k": "while"' in json.dumps(body_ir)
        extracted.append({
            "file": rel_file,
            "name": name,
            "line": l1,
            "endline": l2,
            "lines": l2 - l1 + 1,
            "sig": row["signature"],
            "note": row.get("note", ""),
            "ret_type": ret_type,
            "params": params,
            "param_types": param_types,
            "clinic": clinic.get(name),
            "has_loop": has_loop,
            "body": body_ir,
        })
    return extracted, still_unmatched


def _run_stringlib_template_ast(orig_path: pathlib.Path, cpy: pathlib.Path, header_inc: str = "Objects/stringlib/asciilib.h") -> Tuple[Optional[Dict[str, Any]], str, str]:
    """Wrap Objects/stringlib/*.h in a temp .c file with Python.h + template header."""
    wrapper = (
        '#include "Python.h"\n'
        '#include "pycore_unicodeobject.h"\n'
        '#include "pycore_bytesobject.h"\n'
        '#include "pycore_bytes_methods.h"\n'
        f'#include "{header_inc}"\n'
        f'#include "{STUBS_HEADER}"\n'
        f'#include "{orig_path}"\n'
    )
    with tempfile.NamedTemporaryFile(mode="w", suffix=".c", dir=str(orig_path.parent), delete=False, encoding="utf-8") as tf:
        tf.write(wrapper)
        tmp_path = pathlib.Path(tf.name)
    try:
        cmd = build_clang_cmd(tmp_path, orig_path, cpy)
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
        if proc.stdout.strip():
            try:
                ast = json.loads(proc.stdout)
                return ast, "stringlib_wrap" if proc.returncode == 0 else "stringlib_partial", ""
            except json.JSONDecodeError as je:
                return None, "failed", f"json:{je}; stderr:{proc.stderr[:200]}"
        return None, "failed", proc.stderr[:250]
    except Exception as e:
        return None, "failed", str(e)
    finally:
        try:
            tmp_path.unlink()
        except OSError:
            pass


def _run_sre_template_ast(orig_path: pathlib.Path, cpy: pathlib.Path) -> Tuple[Optional[Dict[str, Any]], str, str]:
    """Wrap Modules/_sre/sre_lib.h using the preamble of Modules/_sre/sre.c."""
    sre_c = cpy / "Modules" / "_sre" / "sre.c"
    if not sre_c.exists():
        return None, "failed", "sre.c missing"
    lines = sre_c.read_text(encoding="utf-8", errors="replace").splitlines(keepends=True)
    cut = 0
    for i, ln in enumerate(lines):
        if 'include "sre_lib.h"' in ln:
            cut = i
            break
    if cut == 0:
        return None, "failed", "sre_lib.h include not found in sre.c"
    preamble = "".join(lines[:cut])
    wrapper = (
        f'#line 1 "{sre_c}"\n'
        + preamble
        + f'#include "{STUBS_HEADER}"\n'
        + f'#include "{orig_path}"\n'
    )
    with tempfile.NamedTemporaryFile(mode="w", suffix=".c", dir=str(orig_path.parent), delete=False, encoding="utf-8") as tf:
        tf.write(wrapper)
        tmp_path = pathlib.Path(tf.name)
    try:
        cmd = build_clang_cmd(tmp_path, orig_path, cpy)
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
        if proc.stdout.strip():
            try:
                ast = json.loads(proc.stdout)
                return ast, "sre_wrap" if proc.returncode == 0 else "sre_partial", ""
            except json.JSONDecodeError as je:
                return None, "failed", f"json:{je}; stderr:{proc.stderr[:200]}"
        return None, "failed", proc.stderr[:250]
    except Exception as e:
        return None, "failed", str(e)
    finally:
        try:
            tmp_path.unlink()
        except OSError:
            pass


def _run_stringlib_bytes_ast(orig_path: pathlib.Path, cpy: pathlib.Path) -> Tuple[Optional[Dict[str, Any]], str, str]:
    """Wrap Objects/stringlib/{ctype,count,find,replace,repr,split,fastsearch}.h using bytesobject.c conventions."""
    extra_fs = '#include "Objects/stringlib/fastsearch.h"\n' if orig_path.name != "fastsearch.h" else ""
    wrapper = (
        '#include "Python.h"\n'
        '#include "pycore_bytes_methods.h"\n'
        '#define STRINGLIB_GET_EMPTY() NULL\n'
        '#include "Objects/stringlib/stringdefs.h"\n'
        '#define STRINGLIB_MUTABLE 0\n'
        '#define STRINGLIB_WANT_CONTAINS_OBJ 1\n'
        + extra_fs
        + f'#include "{STUBS_HEADER}"\n'
        + f'#include "{orig_path}"\n'
    )
    with tempfile.NamedTemporaryFile(mode="w", suffix=".c", dir=str(orig_path.parent), delete=False, encoding="utf-8") as tf:
        tf.write(wrapper)
        tmp_path = pathlib.Path(tf.name)
    try:
        cmd = build_clang_cmd(tmp_path, orig_path, cpy)
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
        if proc.stdout.strip():
            try:
                ast = json.loads(proc.stdout)
                return ast, "stringlib_bytes" if proc.returncode == 0 else "stringlib_bytes_partial", ""
            except json.JSONDecodeError as je:
                return None, "failed", f"json:{je}; stderr:{proc.stderr[:200]}"
        return None, "failed", proc.stderr[:250]
    except Exception as e:
        return None, "failed", str(e)
    finally:
        try:
            tmp_path.unlink()
        except OSError:
            pass


def _run_unicode_stringlib_ast(orig_path: pathlib.Path, cpy: pathlib.Path, header_inc: str = "") -> Tuple[Optional[Dict[str, Any]], str, str]:
    """Wrap Objects/stringlib/{unicode_format,codecs}.h using Objects/unicodeobject.c preamble."""
    uni_c = cpy / "Objects" / "unicodeobject.c"
    if not uni_c.exists():
        return None, "failed", "unicodeobject.c missing"
    target_inc = f'stringlib/{orig_path.name}'
    lines = uni_c.read_text(encoding="utf-8", errors="replace").splitlines(keepends=True)
    cut = 0
    for i, ln in enumerate(lines):
        if target_inc in ln and ln.lstrip().startswith("#include"):
            cut = i
            break
    if cut == 0:
        return None, "failed", f"{target_inc} include not found in unicodeobject.c"
    preamble = "".join(lines[:cut])
    inc_line = f'#include "{header_inc}"\n' if header_inc else ""
    wrapper = (
        f'#line 1 "{uni_c}"\n'
        + preamble
        + inc_line
        + f'#include "{STUBS_HEADER}"\n'
        + f'#include "{orig_path}"\n'
    )
    with tempfile.NamedTemporaryFile(mode="w", suffix=".c", dir=str(orig_path.parent), delete=False, encoding="utf-8") as tf:
        tf.write(wrapper)
        tmp_path = pathlib.Path(tf.name)
    try:
        cmd = build_clang_cmd(tmp_path, orig_path, cpy)
        proc = subprocess.run(cmd, capture_output=True, text=True, timeout=60)
        if proc.stdout.strip():
            try:
                ast = json.loads(proc.stdout)
                return ast, "unicode_sl_wrap" if proc.returncode == 0 else "unicode_sl_partial", ""
            except json.JSONDecodeError as je:
                return None, "failed", f"json:{je}; stderr:{proc.stderr[:200]}"
        return None, "failed", proc.stderr[:250]
    except Exception as e:
        return None, "failed", str(e)
    finally:
        try:
            tmp_path.unlink()
        except OSError:
            pass


def extract_file(rel_file: str, cpy: pathlib.Path = DEFAULT_CPY, status_filter: Optional[str] = "todo") -> Dict[str, Any]:
    orig_path = cpy / rel_file
    rows = load_tsv_rows(rel_file, status_filter=status_filter)
    if not orig_path.exists():
        return {"file": rel_file, "mode": "missing", "error": "file not found", "total_rows": len(rows), "extracted": []}

    clinic = parse_clinic_file(orig_path)
    is_stringlib_hdr = rel_file.startswith("Objects/stringlib/") and rel_file.endswith(".h")
    if is_stringlib_hdr:
        ast, mode, err = None, "stringlib", ""
    else:
        ast, mode, err = run_clang_ast(orig_path, cpy, use_stubs=True)
    extracted: List[Dict[str, Any]] = []
    remaining_rows = list(rows)
    enum_vals: Dict[str, int] = {}

    if ast is not None:
        enum_vals.update(collect_enum_values(ast))
        got, remaining_rows = _match_rows_from_ast(remaining_rows, ast, orig_path, rel_file, clinic, enum_vals)
        extracted.extend(got)

    # Header template wrapper for Modules/_sre/sre_lib.h
    if remaining_rows and rel_file == "Modules/_sre/sre_lib.h":
        ast_sre, mode_sre, err_sre = _run_sre_template_ast(orig_path, cpy)
        if ast_sre is not None:
            ev_sre = collect_enum_values(ast_sre)
            for k, v in ev_sre.items():
                enum_vals.setdefault(k, v)
            decls_sre = collect_func_decls(ast_sre, orig_path)
            # Alias sre_ucs1_X -> sre_X inside _match_rows_from_ast via temporary row rewrite
            aliased_rows = []
            orig_map = {}
            for r in remaining_rows:
                ar = dict(r)
                if r["name"].startswith("sre_") and ("sre_ucs1_" + r["name"][4:]) in decls_sre:
                    ar["name"] = "sre_ucs1_" + r["name"][4:]
                    orig_map[ar["name"]] = r["name"]
                aliased_rows.append(ar)
            got_sre, rem_sre = _match_rows_from_ast(aliased_rows, ast_sre, orig_path, rel_file, clinic, enum_vals)
            for g in got_sre:
                if g["name"] in orig_map:
                    g["name"] = orig_map[g["name"]]
            restored_rem = []
            for r in rem_sre:
                rr = dict(r)
                if rr["name"] in orig_map:
                    rr["name"] = orig_map[rr["name"]]
                restored_rem.append(rr)
            if got_sre:
                extracted.extend(got_sre)
                remaining_rows = restored_rem
                mode = f"{mode}+{mode_sre}"
        elif not err:
            err = err_sre

    # Header template wrapper for Objects/stringlib/*.h
    if remaining_rows and is_stringlib_hdr:
        base_nm = orig_path.name
        if base_nm in ("ctype.h", "count.h", "find.h", "replace.h", "repr.h", "split.h", "fastsearch.h"):
            ast_b, mode_b, err_b = _run_stringlib_bytes_ast(orig_path, cpy)
            if ast_b is not None:
                ev_b = collect_enum_values(ast_b)
                for k, v in ev_b.items():
                    enum_vals.setdefault(k, v)
                got_b, remaining_rows = _match_rows_from_ast(remaining_rows, ast_b, orig_path, rel_file, clinic, enum_vals, alias_stringlib=True)
                if got_b:
                    extracted.extend(got_b)
                    mode = f"{mode}+{mode_b}"
            elif not err:
                err = err_b
        if remaining_rows and base_nm in ("unicode_format.h", "codecs.h"):
            uni_hdrs = ("",) if base_nm == "unicode_format.h" else ("Objects/stringlib/ucs4lib.h", "Objects/stringlib/ucs2lib.h", "Objects/stringlib/ucs1lib.h")
            for uh in uni_hdrs:
                if not remaining_rows:
                    break
                ast_u, mode_u, err_u = _run_unicode_stringlib_ast(orig_path, cpy, header_inc=uh)
                if ast_u is not None:
                    ev_u = collect_enum_values(ast_u)
                    for k, v in ev_u.items():
                        enum_vals.setdefault(k, v)
                    decls_u = collect_func_decls(ast_u, orig_path, allow_template_files=True)
                    # Also alias ucs2_/ucs4_/ucs1_ prefixes for codecs.h
                    aliased_rows = []
                    orig_map = {}
                    for r in remaining_rows:
                        ar = dict(r)
                        if r["name"].startswith("stringlib_"):
                            suf = r["name"][len("stringlib_"):]
                            for pfx in ("ucs2lib_", "ucs4lib_", "ucs1lib_", "asciilib_", "ucs2_", "ucs4_", "ucs1_"):
                                if (pfx + suf) in decls_u:
                                    ar["name"] = pfx + suf
                                    orig_map[ar["name"]] = r["name"]
                                    break
                        aliased_rows.append(ar)
                    got_u, rem_u = _match_rows_from_ast(aliased_rows, ast_u, orig_path, rel_file, clinic, enum_vals, alias_stringlib=True)
                    for g in got_u:
                        if g["name"] in orig_map:
                            g["name"] = orig_map[g["name"]]
                    restored_rem = []
                    for r in rem_u:
                        rr = dict(r)
                        if rr["name"] in orig_map:
                            rr["name"] = orig_map[rr["name"]]
                        restored_rem.append(rr)
                    if got_u:
                        extracted.extend(got_u)
                        remaining_rows = restored_rem
                        mode = f"{mode}+{mode_u}"
                elif not err:
                    err = err_u
        for hdr_inc in ("Objects/stringlib/asciilib.h", "Objects/stringlib/ucs1lib.h", "Objects/stringlib/byteslib.h"):
            if not remaining_rows:
                break
            if not (cpy / hdr_inc).exists():
                continue
            ast_sl, mode_sl, err_sl = _run_stringlib_template_ast(orig_path, cpy, header_inc=hdr_inc)
            if ast_sl is not None:
                ev_sl = collect_enum_values(ast_sl)
                for k, v in ev_sl.items():
                    enum_vals.setdefault(k, v)
                got_sl, remaining_rows = _match_rows_from_ast(remaining_rows, ast_sl, orig_path, rel_file, clinic, enum_vals, alias_stringlib=True)
                if got_sl:
                    extracted.extend(got_sl)
                    mode = f"{mode}+{mode_sl}"
            elif not err:
                err = err_sl

    # Secondary #ifdef fallback passes ONLY when relevant macro guards appear
    if remaining_rows and not rel_file.endswith("bytecodes.c") and not (rel_file.startswith("Objects/stringlib/") and rel_file.endswith(".h")) and rel_file != "Modules/_sre/sre_lib.h":
        src_text = orig_path.read_text(encoding="utf-8", errors="replace")
        fallback_specs = []
        if not extracted or any(m in src_text for m in ("_Py_TIER2", "Py_STATS", "_Py_JIT")):
            fallback_specs.append(["-D_Py_TIER2=1", "-DPy_STATS=1", "-D_Py_JIT=1"])
        if "Py_GIL_DISABLED" in src_text:
            fallback_specs.append(["-DPy_GIL_DISABLED=1", "-D_Py_TIER2=1"])
        modes = [mode]
        for defs in fallback_specs:
            if not remaining_rows:
                break
            ast2, mode2, err2 = run_clang_ast(orig_path, cpy, use_stubs=True, extra_defines=defs)
            if ast2 is not None:
                ev2 = collect_enum_values(ast2)
                for k, v in ev2.items():
                    enum_vals.setdefault(k, v)
                got2, remaining_rows = _match_rows_from_ast(remaining_rows, ast2, orig_path, rel_file, clinic, enum_vals)
                if got2:
                    extracted.extend(got2)
                    modes.append(f"{mode2}({','.join(defs)})")
            elif not err:
                err = err2
        mode = "+".join(modes)

    if ast is None and not extracted:
        return {"file": rel_file, "mode": mode, "error": err, "total_rows": len(rows), "extracted": []}

    # Keep deterministic order matching input TSV rows
    order = {(r["file"], int(r["line"]), r["name"]): i for i, r in enumerate(rows)}
    extracted.sort(key=lambda x: order.get((x["file"], int(x["line"]), x["name"]), 10**9))
    unmatched = [r["name"] for r in remaining_rows]

    return {
        "file": rel_file,
        "mode": mode,
        "error": err,
        "total_rows": len(rows),
        "matched": len(extracted),
        "unmatched": unmatched,
        "extracted": extracted,
    }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("files", nargs="+", help="Relative CPython C file paths (e.g. Modules/_queuemodule.c)")
    ap.add_argument("--cpy", default=str(DEFAULT_CPY))
    ap.add_argument("--status", default="todo", help="TSV status filter (or 'all')")
    ap.add_argument("--out", default="", help="Optional JSON output path")
    args = ap.parse_args()

    cpy = pathlib.Path(args.cpy)
    st = None if args.status == "all" else args.status
    results = []
    for rel in args.files:
        res = extract_file(rel, cpy=cpy, status_filter=st)
        print(f"{rel}: mode={res['mode']} matched={res.get('matched', 0)}/{res['total_rows']} err={res.get('error', '')[:80]}")
        results.append(res)

    if args.out:
        outp = pathlib.Path(args.out)
        outp.parent.mkdir(parents=True, exist_ok=True)
        outp.write_text(json.dumps(results if len(results) > 1 else results[0], indent=1), encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
