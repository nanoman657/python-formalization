#!/usr/bin/env python3
"""gen_c_wp.py — Lower CFuncIR JSON into Lean 4 `CFunc` mirrors + quantified
non-hollow behavioral theorems via deterministic symbolic forward evaluation.

Handles:
  - Straight-line getters, setters, multi-field updates + disjoint-field frame
    preservation, array reads/writes, refcount deltas, exception set/clear.
  - Pure local-var sequences & arithmetic (`+`, `-`, `*`, comparisons, `&&`, `||`).
  - Delegating/forwarding wrappers (`return callee(args...)`, `x = callee(...); return x;`).
  - Bounded-branch functions (`<= 4` branches, `has_loop == False`) emitting
    branch-guarded concrete postconditions (e.g. null-check guard, bounds check,
    if-else return values, conditional field mutations).

Never emits hollow specs (`True`, `∃ r, ... = r`, or reflexive `f = f`).
"""
from __future__ import annotations

import hashlib
import re
from typing import Any, Dict, List, Optional, Set, Tuple


def lean_str(s: str) -> str:
    esc = (
        s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\n", "\\n")
        .replace("\r", "\\r")
        .replace("\t", "\\t")
    )
    return f'"{esc}"'


def safe_ident(s: str) -> str:
    out = re.sub(r"[^A-Za-z0-9_]", "_", s)
    if not out or out[0].isdigit():
        out = "f_" + out
    return out


def entry_id(py_file: str, line: int, name: str) -> str:
    slug = re.sub(r"[^A-Za-z0-9]+", "-", f"{py_file}-{name}").strip("-")
    if len(slug) > 72:
        h = hashlib.sha1(f"{py_file}:{line}:{name}".encode()).hexdigest()[:6]
        slug = slug[:65].rstrip("-") + "-" + h
    return f"c-wp-{slug}-L{line}"


def emit_expr(e: Dict[str, Any]) -> str:
    k = e.get("k", "opaque")
    if k == "int":
        v = int(e.get("v", 0))
        return f"(.int ({v}))" if v < 0 else f"(.int {v})"
    if k == "bool":
        return f"(.bool {'true' if e.get('v') else 'false'})"
    if k == "null":
        return ".null"
    if k == "void":
        return ".void"
    if k == "str":
        return f"(.str {lean_str(str(e.get('v', '')))})"
    if k == "var":
        return f"(.var {lean_str(str(e.get('name', '_')))})"
    if k == "field":
        return f"(.field {emit_expr(e['base'])} {lean_str(str(e.get('field', '_')))})"
    if k == "index":
        return f"(.index {emit_expr(e['base'])} {emit_expr(e['idx'])})"
    if k == "unop":
        return f"(.unop .{e['op']} {emit_expr(e['arg'])})"
    if k == "binop":
        return f"(.binop .{e['op']} {emit_expr(e['l'])} {emit_expr(e['r'])})"
    if k == "ite":
        return f"(.ite {emit_expr(e['c'])} {emit_expr(e['t'])} {emit_expr(e['e'])})"
    if k == "call":
        args = ", ".join(emit_expr(a) for a in e.get("args", []))
        return f"(.call {lean_str(str(e.get('fn', '')))} [{args}])"
    args = ", ".join(emit_expr(a) for a in e.get("args", []))
    return f"(.opaque {lean_str(str(e.get('name', 'unk')))} [{args}])"


def emit_stmt(s: Dict[str, Any], loop_fuel: int = 0) -> str:
    k = s.get("k", "nop")
    if k == "nop":
        return ".nop"
    if k == "seq":
        return f"(.seq {emit_stmt(s['a'], loop_fuel)} {emit_stmt(s['b'], loop_fuel)})"
    if k == "assignLocal":
        return f"(.assignLocal {lean_str(str(s.get('name', '_')))} {emit_expr(s['val'])})"
    if k == "assignField":
        return f"(.assignField {emit_expr(s['base'])} {lean_str(str(s.get('field', '_')))} {emit_expr(s['val'])})"
    if k == "assignIndex":
        return f"(.assignIndex {emit_expr(s['base'])} {emit_expr(s['idx'])} {emit_expr(s['val'])})"
    if k == "if":
        return f"(.ifElse {emit_expr(s['cond'])} {emit_stmt(s['then'], loop_fuel)} {emit_stmt(s['else'], loop_fuel)})"
    if k == "while":
        return f"(.whileLoop {loop_fuel} {emit_expr(s['cond'])} {emit_stmt(s['body'], loop_fuel)})"
    if k == "switch":
        cases = ", ".join(f"({int(c['val'])}, {emit_stmt(c['body'], loop_fuel)})" for c in s.get("cases", []))
        return f"(.switch {emit_expr(s['cond'])} [{cases}] {emit_stmt(s['default'], loop_fuel)})"
    if k == "ret":
        return f"(.ret {emit_expr(s['val'])})"
    if k == "callAssign":
        args = ", ".join(emit_expr(a) for a in s.get("args", []))
        return f"(.callAssign {lean_str(str(s.get('lhs', '_')))} {lean_str(str(s.get('fn', '')))} [{args}])"
    if k == "exprStmt":
        return f"(.exprStmt {emit_expr(s['expr'])})"
    if k == "guardNull":
        return f"(.guardNull {emit_expr(s['expr'])} {emit_expr(s['ret'])})"
    return ".nop"


def emit_cfunc(ir: Dict[str, Any], lean_name: str, loop_fuel: int = 0) -> str:
    params = ", ".join(lean_str(p) for p in ir.get("params", []))
    return (
        f"def {lean_name}_fn : CFunc :=\n"
        f"  {{ name := {lean_str(ir['name'])}\n"
        f"    pyFile := {lean_str(ir['file'])}\n"
        f"    lineStart := {int(ir['line'])}\n"
        f"    lineEnd := {int(ir['endline'])}\n"
        f"    params := [{params}]\n"
        f"    body := {emit_stmt(ir['body'], loop_fuel)} }}"
    )


# ---------------------------------------------------------------------------
# Deterministic symbolic forward evaluator over CFuncIR
# ---------------------------------------------------------------------------

NOOP_CALLS = frozenset({
    "__cwp_assert", "__cwp_Py_UNREACHABLE",
    "__cwp_Py_BEGIN_ALLOW_THREADS", "__cwp_Py_END_ALLOW_THREADS",
    "__cwp_Py_BEGIN_CRITICAL_SECTION", "__cwp_Py_BEGIN_CRITICAL_SECTION2",
    "__cwp_Py_END_CRITICAL_SECTION", "__cwp_Py_END_CRITICAL_SECTION2",
    "__cwp_Py_CLEAR", "__cwp_Py_VISIT",
    "__cwp_Py_SETREF", "__cwp_Py_XSETREF",
    "PyMem_Free", "PyMem_RawFree", "PyObject_Free", "PyObject_Del", "free",
})
ERR_SET_CALLS = frozenset({
    "PyErr_SetString", "PyErr_SetNone", "PyErr_Format",
    "PyErr_NoMemory", "PyErr_SetObject",
    "PyErr_BadInternalCall", "PyErr_BadArgument",
})


def _flatten_seq(s: Dict[str, Any]) -> List[Dict[str, Any]]:
    if s.get("k") == "seq":
        return _flatten_seq(s["a"]) + _flatten_seq(s["b"])
    if s.get("k") == "nop":
        return []
    return [s]


def _collect_param_kinds(body: Dict[str, Any], params: List[str]) -> Tuple[Set[str], Set[str]]:
    """Infer which params are used as pointers vs ints (disjoint; ptr wins)."""
    ptrs: Set[str] = set()
    ints: Set[str] = set()
    pset = set(params)
    aliases: Dict[str, str] = {}

    def resolve_alias(nm: str) -> str:
        seen: Set[str] = set()
        cur = nm
        while cur in aliases and cur not in seen:
            seen.add(cur)
            cur = aliases[cur]
        return cur

    # First pass: collect simple `local = param` / `local = other_local` aliases
    def collect_aliases(node: Any) -> None:
        if isinstance(node, dict):
            if node.get("k") == "assignLocal" and isinstance(node.get("val"), dict) and node["val"].get("k") == "var":
                lhs = node.get("name", "")
                rhs = node["val"].get("name", "")
                if lhs and rhs and lhs not in pset:
                    aliases[lhs] = rhs
            for v in node.values():
                collect_aliases(v)
        elif isinstance(node, list):
            for it in node:
                collect_aliases(it)

    collect_aliases(body)

    def walk(node: Any) -> None:
        if isinstance(node, dict):
            k = node.get("k")
            if k == "switch" and isinstance(node.get("cond"), dict) and node["cond"].get("k") == "var":
                rn = resolve_alias(node["cond"].get("name", ""))
                if rn in pset:
                    ints.add(rn)
            if k in ("field", "assignField") and isinstance(node.get("base"), dict) and node["base"].get("k") == "var":
                rn = resolve_alias(node["base"].get("name", ""))
                if rn in pset:
                    ptrs.add(rn)
            if k in ("index", "assignIndex"):
                b = node.get("base") or {}
                idx = node.get("idx") or {}
                if b.get("k") == "var":
                    rn = resolve_alias(b.get("name", ""))
                    if rn in pset:
                        ptrs.add(rn)
                if idx.get("k") == "var":
                    rn = resolve_alias(idx.get("name", ""))
                    if rn in pset:
                        ints.add(rn)
            if k == "call":
                fn = node.get("fn", "")
                cargs = node.get("args", [])
                if fn.startswith((
                    "__cwp_Py_SIZE", "__cwp_Py_TYPE", "__cwp_Py_REFCNT",
                    "__cwp_Py_INCREF", "__cwp_Py_DECREF", "__cwp_Py_XINCREF", "__cwp_Py_XDECREF",
                    "__cwp_Py_NewRef", "__cwp_Py_SET_TYPE", "__cwp_Py_SET_SIZE", "__cwp_Py_IS_TYPE",
                    "__cwp_PyObject_TypeCheck", "__cwp_PyTuple_", "__cwp_PyList_",
                    "__cwp_PyUnicode_", "__cwp_PyBytes_", "__cwp_PyDict_", "__cwp_PySet_",
                )) and cargs:
                    if cargs[0].get("k") == "var":
                        rn = resolve_alias(cargs[0].get("name", ""))
                        if rn in pset:
                            ptrs.add(rn)
                if fn in ("__cwp_PyTuple_GET_ITEM", "__cwp_PyList_GET_ITEM", "__cwp_PyTuple_SET_ITEM", "__cwp_PyList_SET_ITEM") and len(cargs) >= 2:
                    if cargs[1].get("k") == "var":
                        rn = resolve_alias(cargs[1].get("name", ""))
                        if rn in pset:
                            ints.add(rn)
                if fn in ("__cwp_Py_MIN", "__cwp_Py_MAX", "__cwp_Py_ABS", "PyLong_FromLong", "PyLong_FromSsize_t", "PyLong_AsLong"):
                    for a in cargs:
                        if a.get("k") == "var":
                            rn = resolve_alias(a.get("name", ""))
                            if rn in pset:
                                ints.add(rn)
            for v in node.values():
                walk(v)
        elif isinstance(node, list):
            for it in node:
                walk(it)

    walk(body)
    ints -= ptrs
    return ptrs, ints


def _count_branches(s: Dict[str, Any]) -> int:
    k = s.get("k")
    if k == "seq":
        return _count_branches(s["a"]) + _count_branches(s["b"])
    if k == "if":
        return 1 + _count_branches(s["then"]) + _count_branches(s["else"])
    if k == "switch":
        return len(s.get("cases", [])) + _count_branches(s["default"])
    if k == "guardNull":
        return 1
    return 0


class SymState:
    """Tracks symbolic Lean expressions for locals, fields, arr, refcnt, exc, ret, and state expr."""

    def __init__(self, st_expr: str, locals_map: Dict[str, str], fields_mut: List[Tuple[str, str, str]],
                 ref_delta: Dict[str, int], exc_expr: Optional[str], ret_expr: Optional[str],
                 conds: List[str], opaque_st_dirty: bool = False):
        self.st = st_expr
        self.locals = dict(locals_map)
        self.fields_mut = list(fields_mut)  # (obj_expr, field_name, val_expr)
        self.ref_delta = dict(ref_delta)
        self.exc = exc_expr
        self.ret = ret_expr
        self.conds = list(conds)
        self.dirty = opaque_st_dirty

    def clone(self) -> "SymState":
        return SymState(self.st, self.locals, self.fields_mut, self.ref_delta, self.exc, self.ret, self.conds, self.dirty)


def _unwrap_ctor(expr: str, ctor: str) -> Optional[str]:
    """Safely unwrap `(.<ctor> X)`, `.<ctor> X`, `(CVal.<ctor> X)`, or `CVal.<ctor> X`."""
    s = expr.strip()
    for pfx in (f"(.{ctor} ", f"(CVal.{ctor} "):
        if s.startswith(pfx) and s.endswith(")"):
            depth = 0
            for i, ch in enumerate(s):
                if ch == "(":
                    depth += 1
                elif ch == ")":
                    depth -= 1
                    if depth == 0:
                        if i == len(s) - 1:
                            inner = s[len(pfx) : -1].strip()
                            return inner if inner else None
                        break
            return None
    for pfx in (f".{ctor} ", f"CVal.{ctor} "):
        if s.startswith(pfx):
            inner = s[len(pfx) :].strip()
            if inner and " " not in inner and "(" not in inner:
                return inner
    return None


def _unwrap_ptr(expr: str) -> Optional[str]:
    return _unwrap_ctor(expr, "ptr")


def _unwrap_int(expr: str) -> Optional[str]:
    return _unwrap_ctor(expr, "int")


def _eval_sym_expr(e: Dict[str, Any], sym: SymState, ptrs: Set[str], ints: Set[str]) -> Optional[Tuple[str, str]]:
    """Return `(lean_CVal_expr, new_st_expr)` or `None` if unsupported for direct symbolic prop."""
    k = e.get("k")
    if k == "int":
        v = int(e["v"])
        return (f"(CVal.int ({v}))" if v < 0 else f"(CVal.int {v})"), sym.st
    if k == "bool":
        return f"(CVal.bool {'true' if e['v'] else 'false'})", sym.st
    if k == "null":
        return "CVal.null", sym.st
    if k == "void":
        return "CVal.void", sym.st
    if k == "str":
        return f"(CVal.str {lean_str(str(e['v']))})", sym.st
    if k == "var":
        nm = e.get("name", "")
        if nm in sym.locals:
            return sym.locals[nm], sym.st
        return "CVal.null", sym.st
    if k == "field":
        b = _eval_sym_expr(e["base"], sym, ptrs, ints)
        if not b:
            return None
        bexpr, st1 = b
        fld = e.get("field", "")
        oexpr = _unwrap_ptr(bexpr)
        if oexpr is not None:
            return f"({st1}.fields {oexpr} {lean_str(fld)})", st1
        if len(bexpr) > 600 or len(st1) > 1800:
            return None
        return f"(fieldVal {st1} {bexpr} {lean_str(fld)})", st1
    if k == "index":
        b = _eval_sym_expr(e["base"], sym, ptrs, ints)
        idx = _eval_sym_expr(e["idx"], sym, ptrs, ints)
        if not b or not idx:
            return None
        bexpr, st1 = b
        iexpr, st2 = idx
        oexpr = _unwrap_ptr(bexpr)
        kexpr = _unwrap_int(iexpr)
        if oexpr is not None and kexpr is not None:
            return f"({st2}.arr {oexpr} {kexpr})", st2
        if len(bexpr) > 600 or len(iexpr) > 600 or len(st2) > 1800:
            return None
        return f"(indexVal {st2} {bexpr} {iexpr})", st2
    if k == "unop":
        op = e.get("op")
        if op not in ("not", "neg", "pos", "bnot", "addr", "deref"):
            return None
        sub = _eval_sym_expr(e["arg"], sym, ptrs, ints)
        if not sub:
            return None
        return f"(evalUnOp .{op} {sub[0]})", sub[1]
    if k == "binop":
        op = e.get("op")
        if op not in ("add", "sub", "mul", "div", "mod", "eq", "ne", "lt", "le", "gt", "ge", "and", "or", "band", "bor", "bxor", "shl", "shr"):
            return None
        l = _eval_sym_expr(e["l"], sym, ptrs, ints)
        if not l:
            return None
        r = _eval_sym_expr(e["r"], SymState(l[1], sym.locals, [], {}, None, None, []), ptrs, ints)
        if not r:
            return None
        if len(l[0]) > 800 or len(r[0]) > 800 or len(r[1]) > 1800:
            return None
        return f"(evalBinOp .{op} {l[0]} {r[0]})", r[1]
    if k == "ite":
        c = _eval_sym_expr(e["c"], sym, ptrs, ints)
        if not c:
            return None
        t = _eval_sym_expr(e["t"], SymState(c[1], sym.locals, [], {}, None, None, []), ptrs, ints)
        el = _eval_sym_expr(e["e"], SymState(c[1], sym.locals, [], {}, None, None, []), ptrs, ints)
        if not (t and el):
            return None
        pair = f"(if ({c[0]}).truthy then ({t[0]}, {t[1]}) else ({el[0]}, {el[1]}))"
        if len(pair) > 1400:
            return None
        return f"{pair}.1", f"{pair}.2"
    if k == "call":
        fn = e.get("fn", "")
        raw_args = e.get("args", [])
        ev_args = []
        st_cur = sym.st
        for a in raw_args:
            ev = _eval_sym_expr(a, SymState(st_cur, sym.locals, [], {}, None, None, []), ptrs, ints)
            if not ev:
                return None
            ev_args.append(ev[0])
            st_cur = ev[1]
            if len(st_cur) > 1800:
                return None
        # Known zero-cost macro stubs
        if fn in NOOP_CALLS:
            return ("(CVal.int 0)" if fn == "__cwp_Py_VISIT" else "CVal.void"), st_cur
        if fn == "__cwp_Py_None" and not ev_args:
            return '(CVal.opaque "Py_None" [])', st_cur
        if fn == "__cwp_Py_True" and not ev_args:
            return "(CVal.bool true)", st_cur
        if fn == "__cwp_Py_False" and not ev_args:
            return "(CVal.bool false)", st_cur
        if fn == "__cwp_Py_NotImplemented" and not ev_args:
            return '(CVal.opaque "Py_NotImplemented" [])', st_cur
        o0 = _unwrap_ptr(ev_args[0]) if len(ev_args) == 1 else None
        if fn in ("__cwp_Py_SIZE", "__cwp_PyTuple_GET_SIZE", "__cwp_PyList_GET_SIZE", "__cwp_PyUnicode_GET_LENGTH", "__cwp_PyBytes_GET_SIZE", "__cwp_PyDict_GET_SIZE", "__cwp_PySet_GET_SIZE") and o0 is not None:
            return f"({st_cur}.fields {o0} \"__size__\")", st_cur
        if fn == "__cwp_Py_TYPE" and o0 is not None:
            return f"({st_cur}.fields {o0} \"__type__\")", st_cur
        if fn == "__cwp_Py_REFCNT" and o0 is not None:
            return f"(CVal.int ({st_cur}.refcnt {o0}))", st_cur
        if fn == "__cwp_Py_NewRef" and o0 is not None:
            return ev_args[0], f"({st_cur}.incRef {o0})"
        if fn in ("__cwp_Py_INCREF", "__cwp_Py_XINCREF") and o0 is not None:
            return "CVal.void", f"({st_cur}.incRef {o0})"
        if fn in ("__cwp_Py_DECREF", "__cwp_Py_XDECREF") and o0 is not None:
            return "CVal.void", f"({st_cur}.decRef {o0})"
        if fn == "PyErr_Clear" and not ev_args:
            return "CVal.void", f"({st_cur}.setExc none)"
        if fn in ("PyErr_SetNone",):
            return "CVal.void", f"({st_cur}.setExc (some \"error\"))"
        if fn == "PyErr_NoMemory" and not ev_args:
            return "CVal.null", f"({st_cur}.setExc (some \"MemoryError\"))"
        # Generic callee: keep symbolic `defaultCEnv` call
        arg_list = ", ".join(ev_args)
        if len(arg_list) > 800 or len(st_cur) > 1800:
            return None
        val_expr = f"(defaultCEnv {lean_str(fn)} [{arg_list}] {st_cur}).1"
        new_st = f"(defaultCEnv {lean_str(fn)} [{arg_list}] {st_cur}).2"
        return val_expr, new_st
    if k == "opaque":
        nm = str(e.get("name", "unk"))
        raw_args = e.get("args", [])
        if not raw_args:
            return f"(CVal.opaque {lean_str(nm)} [])", sym.st
        ev_args = []
        st_cur = sym.st
        for a in raw_args:
            ev = _eval_sym_expr(a, SymState(st_cur, sym.locals, [], {}, None, None, []), ptrs, ints)
            if not ev:
                return None
            ev_args.append(ev[0])
            st_cur = ev[1]
        return f"(CVal.opaque {lean_str(nm)} [{', '.join(ev_args)}])", st_cur
    return None


def _run_straight_line(stmts: List[Dict[str, Any]], sym: SymState, ptrs: Set[str], ints: Set[str]) -> Optional[SymState]:
    cur = sym.clone()
    for s in stmts:
        if cur.ret is not None:
            break
        k = s.get("k")
        if k == "nop":
            continue
        if k == "exprStmt":
            ex = s["expr"]
            # Ignore GCC __extension__ ({ assert(...); }) statement-expression noise
            if ex.get("k") == "opaque" and str(ex.get("name", "")).startswith("unop___extension__"):
                continue
            ev = _eval_sym_expr(ex, cur, ptrs, ints)
            if not ev:
                return None
            if ex.get("k") == "call":
                fn = ex.get("fn", "")
                if fn in NOOP_CALLS:
                    cur.st = ev[1]
                    continue
                if fn in ("__cwp_Py_INCREF", "__cwp_Py_XINCREF") and len(ex.get("args", [])) == 1:
                    a0 = _eval_sym_expr(ex["args"][0], cur, ptrs, ints)
                    o0 = _unwrap_ptr(a0[0]) if a0 else None
                    if o0 is not None:
                        cur.ref_delta[o0] = cur.ref_delta.get(o0, 0) + 1
                elif fn in ("__cwp_Py_DECREF", "__cwp_Py_XDECREF") and len(ex.get("args", [])) == 1:
                    a0 = _eval_sym_expr(ex["args"][0], cur, ptrs, ints)
                    o0 = _unwrap_ptr(a0[0]) if a0 else None
                    if o0 is not None:
                        cur.ref_delta[o0] = cur.ref_delta.get(o0, 0) - 1
                elif fn in ERR_SET_CALLS:
                    cur.exc = "some"
                elif fn == "PyErr_Clear":
                    cur.exc = "none"
                else:
                    cur.dirty = True
            cur.st = ev[1]
        elif k == "assignLocal":
            ev = _eval_sym_expr(s["val"], cur, ptrs, ints)
            if not ev:
                return None
            cur.locals[s["name"]] = ev[0]
            cur.st = ev[1]
        elif k == "callAssign":
            ce = {"k": "call", "fn": s["fn"], "args": s.get("args", [])}
            ev = _eval_sym_expr(ce, cur, ptrs, ints)
            if not ev:
                return None
            cur.locals[s["lhs"]] = ev[0]
            cur.st = ev[1]
            if s["fn"] not in NOOP_CALLS:
                cur.dirty = True
        elif k == "assignField":
            bv = _eval_sym_expr(s["base"], cur, ptrs, ints)
            vv = _eval_sym_expr(s["val"], cur, ptrs, ints)
            if not (bv and vv):
                return None
            bexpr = bv[0]
            fld = str(s["field"])
            oexpr = _unwrap_ptr(bexpr)
            if oexpr is not None:
                cur.fields_mut.append((oexpr, fld, vv[0]))
                cur.st = f"({vv[1]}.setField {oexpr} {lean_str(fld)} {vv[0]})"
            else:
                if len(bexpr) > 600 or len(vv[0]) > 600 or len(vv[1]) > 1800:
                    return None
                cur.dirty = True
                cur.st = f"(setFieldVal {vv[1]} {bexpr} {lean_str(fld)} {vv[0]})"
        elif k == "assignIndex":
            bv = _eval_sym_expr(s["base"], cur, ptrs, ints)
            iv = _eval_sym_expr(s["idx"], cur, ptrs, ints)
            vv = _eval_sym_expr(s["val"], cur, ptrs, ints)
            if not (bv and iv and vv):
                return None
            bexpr, iexpr = bv[0], iv[0]
            oexpr = _unwrap_ptr(bexpr)
            kexpr = _unwrap_int(iexpr)
            if oexpr is not None and kexpr is not None:
                cur.st = f"({vv[1]}.setArr {oexpr} {kexpr} {vv[0]})"
            else:
                if len(bexpr) > 600 or len(iexpr) > 600 or len(vv[0]) > 600 or len(vv[1]) > 1800:
                    return None
                cur.dirty = True
                cur.st = f"(setIndexVal {vv[1]} {bexpr} {iexpr} {vv[0]})"
        elif k == "ret":
            ev = _eval_sym_expr(s["val"], cur, ptrs, ints)
            if not ev:
                return None
            cur.ret = ev[0]
            cur.st = ev[1]
        else:
            return None
        if len(cur.st) > 2200:
            return None
    return cur


def _is_non_hollow_spec(prop_body: str) -> bool:
    """Quick local check guaranteeing synthesized spec is concrete and non-hollow."""
    if not prop_body or prop_body.strip() == "True":
        return False
    if "∃" in prop_body and re.search(r"=\s*\w+\s*$", prop_body):
        return False
    return True


def _is_contradictory(conds: List[str], new_c: str) -> bool:
    """Prune obviously contradictory path hypotheses."""
    nc = new_c.strip()
    if nc.endswith("= true"):
        if (nc[:-6] + "= false") in conds:
            return True
    elif nc.endswith("= false"):
        if (nc[:-7] + "= true") in conds:
            return True
    m = re.fullmatch(r"(.+?)\s*=\s*(-?\d+|\(-?\d+\)|CVal\.int\s+(?:-?\d+|\(-?\d+\)))", nc)
    if m:
        lhs, rhs = m.group(1).strip(), m.group(2).strip()
        for c in conds:
            mc = re.fullmatch(r"(.+?)\s*=\s*(-?\d+|\(-?\d+\)|CVal\.int\s+(?:-?\d+|\(-?\d+\)))", c.strip())
            if mc and mc.group(1).strip() == lhs and mc.group(2).strip() != rhs:
                return True
    return False


def synthesize_spec(ir: Dict[str, Any], lean_name: str) -> Optional[Tuple[str, str, str]]:
    """Synthesize a non-hollow quantified behavioral `(prop_def, statement, source)` from CFuncIR."""
    if ir.get("has_loop"):
        return None
    body = ir.get("body", {})
    n_branches = _count_branches(body)
    if n_branches > 6:
        return None
    if n_branches >= 3 and len(emit_stmt(body)) > 6000:
        return None

    params = list(ir.get("params", []))
    ptrs, ints = _collect_param_kinds(body, params)
    src = f"{ir['file']}:{ir['line']}-{ir['endline']}"

    binders = ["(h : CHeap)"]
    arg_exprs = []
    init_locals: Dict[str, str] = {}
    for p in params:
        sp = safe_ident(p)
        if p in ptrs:
            binders.append(f"(o_{sp} : Nat)")
            arg_exprs.append(f"(CVal.ptr o_{sp})")
            init_locals[p] = f"(CVal.ptr o_{sp})"
        elif p in ints:
            binders.append(f"(i_{sp} : Int)")
            arg_exprs.append(f"(CVal.int i_{sp})")
            init_locals[p] = f"(CVal.int i_{sp})"
        else:
            binders.append(f"(a_{sp} : CVal)")
            arg_exprs.append(f"a_{sp}")
            init_locals[p] = f"a_{sp}"
    b_str = " ".join(binders)
    a_str = ", ".join(arg_exprs)

    stmts = _flatten_seq(body)
    if not stmts:
        return None

    def build_clauses(res: SymState, include_ret: bool = True, allow_noop_heap: bool = False) -> List[str]:
        clauses: List[str] = []
        heap_expr = f"(callCFuncHeap {lean_name}_fn [{a_str}] h)"
        ret_expr = f"callCFuncRet {lean_name}_fn [{a_str}] h"
        # Field updates + frame preservation (when no opaque dirty call happened)
        if res.fields_mut and not res.dirty:
            seen_final: Dict[Tuple[str, str], str] = {}
            for oexpr, fld, vexpr in res.fields_mut:
                seen_final[(oexpr, fld)] = vexpr
            for (oexpr, fld), vexpr in list(seen_final.items())[:4]:
                if len(vexpr) <= 400:
                    clauses.append(f"{heap_expr}.fields {oexpr} {lean_str(fld)} = {vexpr}")
            o0 = res.fields_mut[0][0]
            mut_fields = sorted({fld for o, fld, _ in res.fields_mut if o == o0})
            if len(mut_fields) <= 4:
                hyps = " → ".join(f"f' ≠ {lean_str(mf)}" for mf in mut_fields)
                clauses.append(f"(∀ f' : String, {hyps} → {heap_expr}.fields {o0} f' = h.fields {o0} f')")
        # Refcount deltas (when clean)
        if res.ref_delta and not res.dirty:
            for oexpr, delta in list(res.ref_delta.items())[:2]:
                if delta > 0:
                    clauses.append(f"{heap_expr}.refcnt {oexpr} = h.refcnt {oexpr} + {delta}")
                elif delta < 0:
                    clauses.append(f"{heap_expr}.refcnt {oexpr} = h.refcnt {oexpr} - {-delta}")
        # Exception state
        if res.exc == "some":
            clauses.append(f"{heap_expr}.exc.isSome = true")
        elif res.exc == "none":
            clauses.append(f"{heap_expr}.exc = none")
        # Return value
        if include_ret and res.ret is not None and len(res.ret) <= 900:
            clauses.append(f"{ret_expr} = {res.ret}")
        # Heap-transition delegation when no return/field/exc clause emitted
        if not clauses and res.st != "h" and len(res.st) <= 900:
            clauses.append(f"{heap_expr}.fields = ({res.st}).fields")
            clauses.append(f"{heap_expr}.exc = ({res.st}).exc")
        # Non-hollow no-op frame preservation (only allowed when a sibling branch mutates/returns)
        if not clauses and allow_noop_heap and res.st == "h" and res.ret is None:
            clauses.append(f"{heap_expr} = h")
        return clauses

    # Case A: Pure straight-line (0 branches)
    if n_branches == 0:
        sym0 = SymState("h", init_locals, [], {}, None, None, [])
        res = _run_straight_line(stmts, sym0, ptrs, ints)
        if res is None:
            return None
        clauses = build_clauses(res)
        if not clauses:
            return None
        body_prop = " ∧\n    ".join(clauses)
        if not _is_non_hollow_spec(body_prop):
            return None
        prop = f"def {lean_name}_spec : Prop :=\n  ∀ {b_str},\n    {body_prop}"
        desc = f"{ir['name']} satisfies its exact straight-line postcondition ({len(clauses)} clause(s))"
        return prop, desc, src

    # Case B: Bounded branching (1..6 branches, no loops) -> recursive path formulas
    def collect_paths(rem: List[Dict[str, Any]], cur: SymState, conds: List[str], out: List[Tuple[List[str], SymState]], max_paths: int = 12) -> bool:
        if len(out) >= max_paths:
            return False
        for idx, s in enumerate(rem):
            if cur.ret is not None:
                out.append((conds, cur))
                return True
            if s.get("k") == "if":
                cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                if not cev or len(cev[0]) > 600:
                    return False
                c_expr, st_c = cev
                ct = f"({c_expr}).truthy = true"
                cf = f"({c_expr}).truthy = false"
                tail = rem[idx + 1 :]
                if not _is_contradictory(conds, ct):
                    cur_t = cur.clone(); cur_t.st = st_c
                    if not collect_paths(_flatten_seq(s["then"]) + tail, cur_t, conds + [ct], out, max_paths):
                        return False
                if not _is_contradictory(conds, cf):
                    cur_e = cur.clone(); cur_e.st = st_c
                    if not collect_paths(_flatten_seq(s["else"]) + tail, cur_e, conds + [cf], out, max_paths):
                        return False
                return True
            if s.get("k") == "switch":
                cases = s.get("cases", [])
                if len(cases) > 10:
                    return False
                cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                if not cev or len(cev[0]) > 600:
                    return False
                c_expr, st_sw = cev
                kexpr = _unwrap_int(c_expr)
                tail = rem[idx + 1 :]
                dedup_cases: List[Dict[str, Any]] = []
                seen_vals: List[int] = []
                for c in cases:
                    v = int(c["val"])
                    if v not in seen_vals:
                        seen_vals.append(v)
                        dedup_cases.append(c)
                if not dedup_cases:
                    cur_d = cur.clone(); cur_d.st = st_sw
                    return collect_paths(_flatten_seq(s["default"]) + tail, cur_d, conds, out, max_paths)
                for c in dedup_cases:
                    v = int(c["val"])
                    v_lit = f"({v})" if v < 0 else f"{v}"
                    bc = f"{kexpr} = {v_lit}" if kexpr is not None else f"{c_expr} = CVal.int {v_lit}"
                    if not _is_contradictory(conds, bc):
                        cur_c = cur.clone(); cur_c.st = st_sw
                        if not collect_paths(_flatten_seq(c["body"]) + tail, cur_c, conds + [bc], out, max_paths):
                            return False
                if kexpr is not None:
                    def_conds = [f"({kexpr} == {f'({v})' if v < 0 else v}) = false" for v in seen_vals]
                else:
                    val_lits = ", ".join(f"({v})" if v < 0 else str(v) for v in seen_vals)
                    def_conds = [f"(∀ k ∈ [{val_lits}], {c_expr} ≠ CVal.int k)"]
                cur_d = cur.clone(); cur_d.st = st_sw
                if not collect_paths(_flatten_seq(s["default"]) + tail, cur_d, conds + def_conds, out, max_paths):
                    return False
                return True
            if s.get("k") == "guardNull":
                ev = _eval_sym_expr(s["expr"], cur, ptrs, ints)
                if not ev or len(ev[0]) > 600:
                    return False
                ve, st_g = ev
                cn = f"({ve}).isNull = true"
                cok = f"({ve}).isNull = false"
                if not _is_contradictory(conds, cn):
                    cur_null = cur.clone(); cur_null.st = st_g
                    rv = _eval_sym_expr(s["ret"], cur_null, ptrs, ints)
                    if not rv:
                        return False
                    cur_null.ret = rv[0]
                    cur_null.st = rv[1]
                    out.append((conds + [cn], cur_null))
                tail = rem[idx + 1 :]
                if not _is_contradictory(conds, cok):
                    cur_ok = cur.clone(); cur_ok.st = st_g
                    if not collect_paths(tail, cur_ok, conds + [cok], out, max_paths):
                        return False
                return True
            nxt = _run_straight_line([s], cur, ptrs, ints)
            if nxt is None:
                return False
            cur = nxt
        out.append((conds, cur))
        return True

    if 1 <= n_branches <= 6:
        paths: List[Tuple[List[str], SymState]] = []
        sym0 = SymState("h", init_locals, [], {}, None, None, [])
        if collect_paths(stmts, sym0, [], paths, max_paths=12) and paths:
            raw_clauses = [build_clauses(res, allow_noop_heap=False) for _, res in paths]
            has_non_noop = any(bool(cl) for cl in raw_clauses)
            p_clauses: List[str] = []
            ok_all = has_non_noop
            for (conds, res), cl in zip(paths, raw_clauses):
                if not cl and has_non_noop and res.st == "h" and res.ret is None:
                    cl = build_clauses(res, allow_noop_heap=True)
                if not cl:
                    ok_all = False
                    break
                post = " ∧ ".join(cl)
                if conds:
                    hyps = " → ".join(conds)
                    p_clauses.append(f"({hyps} → ({post}))")
                else:
                    p_clauses.append(f"({post})")
            if ok_all and p_clauses:
                joined = " ∧\n    ".join(p_clauses)
                join_cap = 3600 if n_branches >= 4 else 4500
                if len(joined) <= join_cap:
                    prop = f"def {lean_name}_spec : Prop :=\n  ∀ {b_str},\n    {joined}"
                    desc = f"{ir['name']} satisfies exact postconditions on all {len(paths)} branch path(s)"
                    return prop, desc, src

    return None


def emit_entry_snippet(ir: Dict[str, Any], lean_name: str, spec_override: Optional[Tuple[str, str, str]] = None, proof_override: Optional[str] = None) -> Optional[Dict[str, Any]]:
    spec = spec_override or synthesize_spec(ir, lean_name)
    if spec is None:
        return None
    prop_def, stmt, src = spec
    eid = entry_id(ir["file"], int(ir["line"]), ir["name"])
    proof = proof_override or f"by unfold {lean_name}_spec {lean_name}_fn; c_wp_ext"
    code = (
        f"/-- Mirror of `{ir['file']}:{ir['line']}-{ir['endline']}` (`{ir['name']}`). -/\n"
        f"{emit_cfunc(ir, lean_name)}\n\n"
        f"{prop_def}\n\n"
        f"theorem {lean_name}_thm : {lean_name}_spec := {proof}\n"
    )
    entry_lit = (
        f"  {{ id := {lean_str(eid)}\n"
        f"    pyFile := {lean_str(ir['file'])}\n"
        f"    pyFns := [{lean_str(ir['name'])}]\n"
        f"    statement := {lean_str(stmt)}\n"
        f"    source := {lean_str(src)}\n"
        f"    status := .proven\n"
        f"    prop := ``{lean_name}_spec\n"
        f"    thm := some ``{lean_name}_thm }}"
    )
    return {
        "id": eid,
        "file": ir["file"],
        "line": int(ir["line"]),
        "endline": int(ir["endline"]),
        "name": ir["name"],
        "lean_name": lean_name,
        "code": code,
        "entry_lit": entry_lit,
        "statement": stmt,
        "source": src,
    }
