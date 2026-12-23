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


def emit_stmt(s: Dict[str, Any], loop_fuel: int | str = 0) -> str:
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


def emit_cfunc(ir: Dict[str, Any], lean_name: str, loop_fuel: int | str = 0) -> str:
    params = ", ".join(lean_str(p) for p in ir.get("params", []))
    sig = f"def {lean_name}_fn (fuel : Nat) : CFunc :=" if loop_fuel == "fuel" else f"def {lean_name}_fn : CFunc :="
    return (
        f"{sig}\n"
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
        return max(1, len(s.get("cases", []))) + _count_branches(s["default"])
    if k == "guardNull":
        return 1
    return 0


class SymState:
    """Tracks symbolic Lean expressions for locals, fields, arr, refcnt, exc, ret, lets, and state expr."""

    def __init__(self, st_expr: str, locals_map: Dict[str, str], fields_mut: List[Tuple[str, str, str]],
                 ref_delta: Dict[str, int], exc_expr: Optional[str], ret_expr: Optional[str],
                 conds: List[str], opaque_st_dirty: bool = False,
                 lets: Optional[List[Tuple[str, str]]] = None, share_lets: bool = False):
        self.st = st_expr
        self.locals = dict(locals_map)
        self.fields_mut = list(fields_mut)  # (obj_expr, field_name, val_expr)
        self.ref_delta = dict(ref_delta)
        self.exc = exc_expr
        self.ret = ret_expr
        self.conds = list(conds)
        self.dirty = opaque_st_dirty
        self.lets = lets if (share_lets and lets is not None) else (list(lets) if lets is not None else [])

    def clone(self) -> "SymState":
        return SymState(
            self.st, self.locals, self.fields_mut, self.ref_delta,
            self.exc, self.ret, self.conds, self.dirty, lets=self.lets,
        )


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
        if len(bexpr) > 1800 or len(st1) > 12000:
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
        if len(bexpr) > 1800 or len(iexpr) > 1800 or len(st2) > 12000:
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
        r = _eval_sym_expr(e["r"], SymState(l[1], sym.locals, [], {}, None, None, [], lets=sym.lets, share_lets=True), ptrs, ints)
        if not r:
            return None
        if len(l[0]) > 2000 or len(r[0]) > 2000 or len(r[1]) > 12000:
            return None
        return f"(evalBinOp .{op} {l[0]} {r[0]})", r[1]
    if k == "ite":
        c = _eval_sym_expr(e["c"], sym, ptrs, ints)
        if not c:
            return None
        t = _eval_sym_expr(e["t"], SymState(c[1], sym.locals, [], {}, None, None, [], lets=sym.lets, share_lets=True), ptrs, ints)
        el = _eval_sym_expr(e["e"], SymState(c[1], sym.locals, [], {}, None, None, [], lets=sym.lets, share_lets=True), ptrs, ints)
        if not (t and el):
            return None
        v_expr = f"(cond ({c[0]}).truthy {t[0]} {el[0]})"
        st_expr = t[1] if t[1] == el[1] else f"(cond ({c[0]}).truthy {t[1]} {el[1]})"
        if len(v_expr) > 4000 or len(st_expr) > 6000:
            return None
        return v_expr, st_expr
    if k == "call":
        fn = e.get("fn", "")
        raw_args = e.get("args", [])
        ev_args = []
        st_cur = sym.st
        for a in raw_args:
            ev = _eval_sym_expr(a, SymState(st_cur, sym.locals, [], {}, None, None, [], lets=sym.lets, share_lets=True), ptrs, ints)
            if not ev:
                return None
            ev_args.append(ev[0])
            st_cur = ev[1]
            if len(st_cur) > 12000:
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
        o0_2 = _unwrap_ptr(ev_args[0]) if len(ev_args) == 2 else None
        k1_2 = _unwrap_int(ev_args[1]) if len(ev_args) == 2 else None
        if fn in (
            "__cwp_Py_SIZE", "__cwp_PyTuple_GET_SIZE", "__cwp_PyList_GET_SIZE",
            "__cwp_PyUnicode_GET_LENGTH", "__cwp_PyBytes_GET_SIZE",
            "__cwp_PyDict_GET_SIZE", "__cwp_PySet_GET_SIZE",
            "PyTuple_GET_SIZE", "PyList_GET_SIZE", "PyDict_GET_SIZE",
            "PySet_GET_SIZE", "PyUnicode_GET_LENGTH", "PyBytes_GET_SIZE",
            "PyTuple_Size", "PyList_Size", "PyDict_Size",
            "PySet_Size", "PyUnicode_GetLength", "PyBytes_Size",
        ) and o0 is not None:
            return f"({st_cur}.fields {o0} \"__size__\")", st_cur
        if fn in ("__cwp_Py_IS_TYPE", "__cwp_PyObject_TypeCheck") and o0_2 is not None:
            return f"(CVal.bool ({st_cur}.fields {o0_2} \"__type__\" == {ev_args[1]}))", st_cur
        if fn in ("__cwp_PyList_GET_ITEM", "__cwp_PyTuple_GET_ITEM", "PyList_GET_ITEM", "PyTuple_GET_ITEM") and o0_2 is not None and k1_2 is not None:
            return f"({st_cur}.arr {o0_2} {k1_2})", st_cur
        if fn in ("__cwp_Py_IsNone", "Py_IsNone") and len(ev_args) == 1:
            return f"(CVal.bool ({ev_args[0]} == CVal.opaque \"Py_None\" []))", st_cur
        if fn == "__cwp_Py_Is" and len(ev_args) == 2:
            return f"(CVal.bool ({ev_args[0]} == {ev_args[1]}))", st_cur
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
        if fn == "PyErr_SetString" and len(ev_args) == 2:
            m_str = re.fullmatch(r'\(?CVal\.str ("(?:\\.|[^"\\])*")\)?', ev_args[1].strip())
            if m_str:
                return "CVal.void", f"({st_cur}.setExc (some {m_str.group(1)}))"
        if fn == "PyErr_Format":
            return "CVal.null", f"({st_cur}.setExc (some \"error\"))"
        if fn == "PyErr_SetObject":
            return "CVal.void", f"({st_cur}.setExc (some \"error\"))"
        if fn == "PyErr_BadArgument" and not ev_args:
            return "(CVal.int 0)", f"({st_cur}.setExc (some \"TypeError\"))"
        if fn == "PyErr_BadInternalCall" and not ev_args:
            return "CVal.void", f"({st_cur}.setExc (some \"SystemError\"))"
        if fn == "PyErr_NoMemory" and not ev_args:
            return "CVal.null", f"({st_cur}.setExc (some \"MemoryError\"))"
        # Generic callee: let-bind `defaultCEnv` call to prevent term blowup
        arg_list = ", ".join(ev_args)
        if len(arg_list) > 2000 or len(st_cur) > 12000:
            return None
        rhs = f"defaultCEnv {lean_str(fn)} [{arg_list}] {st_cur}"
        if len(rhs) > 5000:
            return None
        vn = f"s_{len(sym.lets) + 1}"
        sym.lets.append((vn, rhs))
        return f"{vn}.1", f"{vn}.2"
    if k == "opaque":
        nm = str(e.get("name", "unk"))
        raw_args = e.get("args", [])
        if not raw_args:
            return f"(CVal.opaque {lean_str(nm)} [])", sym.st
        ev_args = []
        st_cur = sym.st
        for a in raw_args:
            ev = _eval_sym_expr(a, SymState(st_cur, sym.locals, [], {}, None, None, [], lets=sym.lets, share_lets=True), ptrs, ints)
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
            val_e = ev[0]
            if len(val_e) > 220:
                vn = f"v_{len(cur.lets) + 1}"
                cur.lets.append((vn, val_e))
                cur.locals[s["name"]] = vn
            else:
                cur.locals[s["name"]] = val_e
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
            if not bv:
                return None
            vv = _eval_sym_expr(s["val"], SymState(bv[1], cur.locals, [], {}, None, None, [], lets=cur.lets, share_lets=True), ptrs, ints)
            if not vv:
                return None
            bexpr = bv[0]
            fld = str(s["field"])
            oexpr = _unwrap_ptr(bexpr)
            if oexpr is not None:
                cur.fields_mut.append((oexpr, fld, vv[0]))
                cur.st = f"({vv[1]}.setField {oexpr} {lean_str(fld)} {vv[0]})"
            else:
                if len(bexpr) > 1800 or len(vv[0]) > 1800 or len(vv[1]) > 12000:
                    return None
                cur.dirty = True
                cur.st = f"(setFieldVal {vv[1]} {bexpr} {lean_str(fld)} {vv[0]})"
            if len(cur.st) > 400 and len(cur.st) <= 12000:
                hn = f"h_{len(cur.lets) + 1}"
                cur.lets.append((hn, cur.st))
                cur.st = hn
        elif k == "assignIndex":
            bv = _eval_sym_expr(s["base"], cur, ptrs, ints)
            if not bv:
                return None
            iv = _eval_sym_expr(s["idx"], SymState(bv[1], cur.locals, [], {}, None, None, [], lets=cur.lets, share_lets=True), ptrs, ints)
            if not iv:
                return None
            vv = _eval_sym_expr(s["val"], SymState(iv[1], cur.locals, [], {}, None, None, [], lets=cur.lets, share_lets=True), ptrs, ints)
            if not vv:
                return None
            bexpr, iexpr = bv[0], iv[0]
            oexpr = _unwrap_ptr(bexpr)
            kexpr = _unwrap_int(iexpr)
            if oexpr is not None and kexpr is not None:
                cur.st = f"({vv[1]}.setArr {oexpr} {kexpr} {vv[0]})"
            else:
                if len(bexpr) > 1800 or len(iexpr) > 1800 or len(vv[0]) > 1800 or len(vv[1]) > 12000:
                    return None
                cur.dirty = True
                cur.st = f"(setIndexVal {vv[1]} {bexpr} {iexpr} {vv[0]})"
            if len(cur.st) > 400 and len(cur.st) <= 12000:
                hn = f"h_{len(cur.lets) + 1}"
                cur.lets.append((hn, cur.st))
                cur.st = hn
        elif k == "ret":
            ev = _eval_sym_expr(s["val"], cur, ptrs, ints)
            if not ev:
                return None
            cur.ret = ev[0]
            cur.st = ev[1]
        else:
            return None
        if len(cur.st) > 12000:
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


def _format_path_clause(conds: List[str], cl: List[str], lets: List[Tuple[str, str]]) -> str:
    """Wrap path postcondition with only the live `let`-bound `defaultCEnv` bindings."""
    post = " ∧ ".join(cl)
    inner = f"({' → '.join(conds)} → ({post}))" if conds else f"({post})"
    if not lets:
        return inner
    used_text = inner
    live: List[Tuple[str, str]] = []
    for vn, rhs in reversed(lets):
        if re.search(rf"\b{re.escape(vn)}\b", used_text):
            live.append((vn, rhs))
            used_text = used_text + " " + rhs
    live.reverse()
    if not live:
        return inner
    prefix = "".join(f"let {vn} := {rhs}; " for vn, rhs in live)
    return f"({prefix}{inner})"


def _count_whiles(s: Dict[str, Any]) -> int:
    k = s.get("k")
    if k == "while":
        return 1 + _count_whiles(s["body"])
    if k == "seq":
        return _count_whiles(s["a"]) + _count_whiles(s["b"])
    if k == "if":
        return _count_whiles(s["then"]) + _count_whiles(s["else"])
    if k == "switch":
        return sum(_count_whiles(c["body"]) for c in s.get("cases", [])) + _count_whiles(s["default"])
    return 0


def _count_branches_all(s: Dict[str, Any]) -> int:
    k = s.get("k")
    if k == "seq":
        return _count_branches_all(s["a"]) + _count_branches_all(s["b"])
    if k == "while":
        return _count_branches_all(s["body"])
    if k == "if":
        return 1 + _count_branches_all(s["then"]) + _count_branches_all(s["else"])
    if k == "switch":
        return len(s.get("cases", [])) + _count_branches_all(s["default"])
    if k == "guardNull":
        return 1
    return 0


_SYM_TOKEN_RE = re.compile(r"\b(?:h|h_\d+|o_\w+|i_\w+|a_\w+|s_\d+|v_\d+|defaultCEnv|fieldVal|indexVal)\b")


def _strip_outer_parens(s: str) -> str:
    s = s.strip()
    while s.startswith("(") and s.endswith(")"):
        depth = 0
        in_str = False
        esc = False
        wraps = True
        for i, ch in enumerate(s):
            if in_str:
                if esc:
                    esc = False
                elif ch == "\\":
                    esc = True
                elif ch == '"':
                    in_str = False
                continue
            if ch == '"':
                in_str = True
            elif ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
                if depth == 0 and i < len(s) - 1:
                    wraps = False
                    break
        if wraps and depth == 0 and not in_str:
            s = s[1:-1].strip()
        else:
            break
    return s


def _split_lean_apps(s: str) -> List[str]:
    """Split a Lean application expression into top-level tokens respecting parens and strings."""
    toks: List[str] = []
    i, n = 0, len(s)
    while i < n:
        while i < n and s[i].isspace():
            i += 1
        if i >= n:
            break
        start = i
        if s[i] == "(":
            depth = 0
            in_str = False
            esc = False
            while i < n:
                ch = s[i]
                if in_str:
                    if esc:
                        esc = False
                    elif ch == "\\":
                        esc = True
                    elif ch == '"':
                        in_str = False
                else:
                    if ch == '"':
                        in_str = True
                    elif ch == "(":
                        depth += 1
                    elif ch == ")":
                        depth -= 1
                        if depth == 0:
                            i += 1
                            break
                i += 1
            toks.append(s[start:i])
        elif s[i] == '"':
            i += 1
            esc = False
            while i < n:
                ch = s[i]
                if esc:
                    esc = False
                elif ch == "\\":
                    esc = True
                elif ch == '"':
                    i += 1
                    break
                i += 1
            toks.append(s[start:i])
        else:
            while i < n and not s[i].isspace() and s[i] not in ("(", ")", '"'):
                i += 1
            toks.append(s[start:i])
    return toks


def _unescape_lean_str(tok: str) -> Optional[str]:
    if len(tok) < 2 or tok[0] != '"' or tok[-1] != '"':
        return None
    out: List[str] = []
    i = 1
    end = len(tok) - 1
    while i < end:
        ch = tok[i]
        if ch == "\\" and i + 1 < end:
            nxt = tok[i + 1]
            if nxt == "n":
                out.append("\n")
            elif nxt == "r":
                out.append("\r")
            elif nxt == "t":
                out.append("\t")
            elif nxt in ('"', "\\"):
                out.append(nxt)
            else:
                return None
            i += 2
        else:
            out.append(ch)
            i += 1
    return "".join(out)


def _cval_truthy(tag: str, val: Any) -> bool:
    if tag in ("null", "void", "err"):
        return False
    if tag == "bool":
        return bool(val)
    if tag == "int":
        return val != 0
    if tag == "ptr":
        return True
    if tag == "str":
        return len(val) > 0
    if tag == "opaque":
        return val not in ("Py_None", "Py_False")
    return True


def _eval_ground_bool(expr: str) -> Optional[bool]:
    s = _strip_outer_parens(expr)
    if s == "true":
        return True
    if s == "false":
        return False
    m = re.fullmatch(r"(.+)\.(truthy|isNull)", s)
    if m:
        sub = _eval_ground_cval(m.group(1))
        if sub is None:
            return None
        tag, v = sub
        return _cval_truthy(tag, v) if m.group(2) == "truthy" else (tag == "null")
    return None


def _eval_ground_cval(expr: str) -> Optional[Tuple[str, Any]]:
    """Evaluate ground Lean CVal / evalUnOp / evalBinOp / cond expressions matching Semantics.lean."""
    s = _strip_outer_parens(expr)
    if s == "CVal.null":
        return ("null", None)
    if s == "CVal.void":
        return ("void", None)
    toks = _split_lean_apps(s)
    if not toks:
        return None
    head = toks[0]
    if head == "CVal.int" and len(toks) == 2:
        t1 = _strip_outer_parens(toks[1])
        if re.fullmatch(r"-?\d+", t1):
            return ("int", int(t1))
        return None
    if head == "CVal.bool" and len(toks) == 2:
        if toks[1] == "true":
            return ("bool", True)
        if toks[1] == "false":
            return ("bool", False)
        return None
    if head == "CVal.str" and len(toks) == 2:
        sv = _unescape_lean_str(toks[1])
        return ("str", sv) if sv is not None else None
    if head == "CVal.opaque" and len(toks) >= 2:
        nm = _unescape_lean_str(toks[1])
        return ("opaque", nm if nm is not None else s)
    if head == "cond" and len(toks) == 4:
        bv = _eval_ground_bool(toks[1])
        if bv is None:
            return None
        return _eval_ground_cval(toks[2] if bv else toks[3])
    if head == "cond" and len(toks) == 5 and toks[2] in (".truthy", ".isNull"):
        bv = _eval_ground_bool(toks[1] + toks[2])
        if bv is None:
            return None
        return _eval_ground_cval(toks[3] if bv else toks[4])
    if head == "evalUnOp" and len(toks) == 3:
        op = toks[1]
        sub = _eval_ground_cval(toks[2])
        if sub is None:
            return None
        tag, val = sub
        if op == ".not":
            return ("bool", not _cval_truthy(tag, val))
        if op == ".neg" and tag == "int":
            return ("int", -val)
        if op == ".pos" and tag == "int":
            return ("int", val)
        if op == ".bnot" and tag == "int":
            return ("int", -(val + 1))
        return ("opaque", s)
    if head == "evalBinOp" and len(toks) == 4:
        op = toks[1]
        lv = _eval_ground_cval(toks[2])
        rv = _eval_ground_cval(toks[3])
        if lv is None or rv is None:
            return None
        lt, lval = lv
        rt, rval = rv
        if op == ".add" and lt == "int" and rt == "int":
            return ("int", lval + rval)
        if op == ".sub" and lt == "int" and rt == "int":
            return ("int", lval - rval)
        if op == ".mul" and lt == "int" and rt == "int":
            return ("int", lval * rval)
        if op == ".div" and lt == "int" and rt == "int" and rval != 0:
            return ("int", int(lval // rval))
        if op == ".mod" and lt == "int" and rt == "int" and rval != 0:
            return ("int", int(lval % rval))
        if op == ".eq":
            return ("bool", (lt, lval) == (rt, rval))
        if op == ".ne":
            return ("bool", (lt, lval) != (rt, rval))
        if op == ".lt" and lt == "int" and rt == "int":
            return ("bool", lval < rval)
        if op == ".le" and lt == "int" and rt == "int":
            return ("bool", lval <= rval)
        if op == ".gt" and lt == "int" and rt == "int":
            return ("bool", lval > rval)
        if op == ".ge" and lt == "int" and rt == "int":
            return ("bool", lval >= rval)
        if op == ".and":
            return ("bool", _cval_truthy(lt, lval) and _cval_truthy(rt, rval))
        if op == ".or":
            return ("bool", _cval_truthy(lt, lval) or _cval_truthy(rt, rval))
        if op == ".band" and lt == "int" and rt == "int" and lval >= 0 and rval >= 0:
            return ("int", lval & rval)
        if op == ".bor" and lt == "int" and rt == "int" and lval >= 0 and rval >= 0:
            return ("int", lval | rval)
        if op == ".bxor" and lt == "int" and rt == "int" and lval >= 0 and rval >= 0:
            return ("int", lval ^ rval)
        if op == ".shl" and lt == "int" and rt == "int" and lval >= 0 and 0 <= rval <= 64:
            return ("int", lval << rval)
        if op == ".shr" and lt == "int" and rt == "int" and lval >= 0 and rval >= 0:
            return ("int", lval >> rval)
        return ("opaque", s)
    return None


def _is_trivial_false_cond(cond: str) -> bool:
    nc = cond.strip()
    if nc in ("(CVal.int 0).truthy = true", "(CVal.bool false).truthy = true", "(CVal.bool true).truthy = false"):
        return True
    if re.fullmatch(r"\(CVal\.int (?:\(-?[1-9]\d*\)|[1-9]\d*)\)\.truthy = false", nc):
        return True
    m = re.fullmatch(r"(.+)\.(truthy|isNull)\s*=\s*(true|false)", nc)
    if not m:
        return False
    c_expr = _strip_outer_parens(m.group(1))
    prop_kind = m.group(2)
    want_bool = m.group(3) == "true"
    # Mask string literals before checking for symbolic/free tokens
    masked = re.sub(r'"(?:\\.|[^"\\])*"', '""', c_expr)
    if "CVal.opaque" in masked or _SYM_TOKEN_RE.search(masked):
        return False
    val = _eval_ground_cval(c_expr)
    if val is None:
        return True  # conservatively reject unevaluated ground condition
    tag, v = val
    actual = _cval_truthy(tag, v) if prop_kind == "truthy" else (tag == "null")
    return actual != want_bool


def _build_sig_env(ir: Dict[str, Any], body: Dict[str, Any]) -> Tuple[Set[str], Set[str], str, str, Dict[str, str], str]:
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
    return ptrs, ints, " ".join(binders), ", ".join(arg_exprs), init_locals, src


def _build_clauses_for(fn_call: str, a_str: str, res: SymState,
                       include_ret: bool = True, allow_noop_heap: bool = False) -> List[str]:
    clauses: List[str] = []
    heap_expr = f"(callCFuncHeap {fn_call} [{a_str}] h)"
    ret_expr = f"callCFuncRet {fn_call} [{a_str}] h"
    # Field updates + frame preservation (when no opaque dirty call happened)
    is_dirty = res.dirty or any("defaultCEnv" in rhs for _, rhs in res.lets)
    if res.fields_mut and not is_dirty:
        mut_objs = sorted({o for o, _, _ in res.fields_mut})
        if len(mut_objs) <= 3:
            alias_pairs = [
                f"{a} ≠ {b}"
                for a in mut_objs
                for b in mut_objs
                if a != b
            ]
            alias_pfx = (" → ".join(alias_pairs) + " → ") if alias_pairs else ""
            seen_final: Dict[Tuple[str, str], str] = {}
            for oexpr, fld, vexpr in res.fields_mut:
                seen_final[(oexpr, fld)] = vexpr
            for (oexpr, fld), vexpr in list(seen_final.items())[:4]:
                if len(vexpr) <= 1200:
                    clauses.append(f"({alias_pfx}{heap_expr}.fields {oexpr} {lean_str(fld)} = {vexpr})")
            o0 = res.fields_mut[0][0]
            mut_fields = sorted({fld for o, fld, _ in res.fields_mut if o == o0})
            if len(mut_fields) <= 4:
                hyps = " → ".join(f"f' ≠ {lean_str(mf)}" for mf in mut_fields)
                clauses.append(f"({alias_pfx}∀ f' : String, {hyps} → {heap_expr}.fields {o0} f' = h.fields {o0} f')")
    # Refcount deltas (when clean)
    if res.ref_delta and not is_dirty:
        for oexpr, delta in list(res.ref_delta.items())[:2]:
            if delta > 0:
                clauses.append(f"{heap_expr}.refcnt {oexpr} = h.refcnt {oexpr} + {delta}")
            elif delta < 0:
                clauses.append(f"{heap_expr}.refcnt {oexpr} = h.refcnt {oexpr} - {-delta}")
    # Exception state (only when no dirty call can overwrite exc)
    if res.exc == "some" and not is_dirty:
        clauses.append(f"{heap_expr}.exc.isSome = true")
    elif res.exc == "none" and not is_dirty:
        clauses.append(f"{heap_expr}.exc = none")
    # Return value
    if include_ret and res.ret is not None and len(res.ret) <= 2000:
        clauses.append(f"{ret_expr} = {res.ret}")
    # Heap-transition delegation when no return/field/exc clause emitted
    if not clauses and res.st != "h" and len(res.st) <= 3000:
        clauses.append(f"{heap_expr}.fields = ({res.st}).fields")
        clauses.append(f"{heap_expr}.exc = ({res.st}).exc")
    # Non-hollow no-op frame preservation (only allowed when a sibling branch mutates/returns or non-nop body preserves heap)
    if not clauses and allow_noop_heap and res.st == "h" and res.ret is None:
        clauses.append(f"{heap_expr} = h")
    return clauses


def _pack_clauses(clauses: List[str], soft_cap: int = 2000, single_cap: int = 3000) -> List[str]:
    """Keep all clauses if within soft_cap; otherwise greedily pack shortest let-light conjuncts."""
    if not clauses:
        return []
    if len(" ∧\n    ".join(clauses)) <= soft_cap:
        return clauses
    ordered = sorted(clauses, key=lambda c: (c.count("let s_"), len(c)))
    if len(ordered[0]) > single_cap:
        return []
    picked = [ordered[0]]
    for c in ordered[1:]:
        cand_join = " ∧\n    ".join(picked + [c])
        limit = 3 if len(cand_join) <= 1500 else 2
        if len(picked) < limit and len(cand_join) <= soft_cap:
            picked.append(c)
        elif len(picked) >= 2:
            break
    return picked


def _strip_whiles(s: Dict[str, Any]) -> Dict[str, Any]:
    k = s.get("k")
    if k == "while":
        return {"k": "nop"}
    if k == "seq":
        return {"k": "seq", "a": _strip_whiles(s["a"]), "b": _strip_whiles(s["b"])}
    if k == "if":
        return {"k": "if", "cond": s["cond"], "then": _strip_whiles(s["then"]), "else": _strip_whiles(s["else"])}
    if k == "switch":
        return {
            "k": "switch",
            "cond": s["cond"],
            "cases": [{"val": c["val"], "body": _strip_whiles(c["body"])} for c in s.get("cases", [])],
            "default": _strip_whiles(s["default"]),
        }
    return s


def _has_ret(s: Dict[str, Any]) -> bool:
    k = s.get("k")
    if k in ("ret", "guardNull"):
        return True
    if k == "seq":
        return _has_ret(s["a"]) or _has_ret(s["b"])
    if k == "if":
        return _has_ret(s["then"]) or _has_ret(s["else"])
    if k == "switch":
        return any(_has_ret(c["body"]) for c in s.get("cases", [])) or _has_ret(s["default"])
    if k == "while":
        return _has_ret(s["body"])
    return False


def _run_zero_fuel_spec(ir: Dict[str, Any], lean_name: str) -> Optional[Tuple[str, str, str]]:
    """Fallback for stubborn looping functions: prove exact `fuel = 0` (`while` skipped) postconditions."""
    body = ir.get("body", {})
    stripped = _strip_whiles(body)
    stmts = _flatten_seq(stripped)
    if not stmts:
        return None
    ptrs, ints, b_str, a_str, init_locals, src = _build_sig_env(ir, body)
    fn_call = f"({lean_name}_fn 0)"
    paths: List[Tuple[List[str], SymState]] = []
    nodes_budget = [120]

    def walk(rem: List[Dict[str, Any]], cur: SymState, conds: List[str], depth: int = 0) -> None:
        if nodes_budget[0] <= 0 or len(paths) >= 4 or depth > 24:
            return
        nodes_budget[0] -= 1
        for idx, s in enumerate(rem):
            if len(paths) >= 4:
                return
            if cur.ret is not None:
                paths.append((conds, cur))
                return
            k = s.get("k")
            if k == "if":
                cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                if not cev or len(cev[0]) > 1800:
                    return
                c_expr, st_c = cev
                ct = f"({c_expr}).truthy = true"
                cf = f"({c_expr}).truthy = false"
                tail = rem[idx + 1 :]
                t_seq = _flatten_seq(s["then"])
                e_seq = _flatten_seq(s["else"])
                branches = [(ct, t_seq), (cf, e_seq)]
                if any(_has_ret(x) for x in e_seq) and not any(_has_ret(x) for x in t_seq):
                    branches.reverse()
                for bc, bseq in branches:
                    if len(paths) >= 4:
                        return
                    if not _is_contradictory(conds, bc) and not _is_trivial_false_cond(bc):
                        cur_b = cur.clone(); cur_b.st = st_c
                        walk(bseq + tail, cur_b, conds + [bc], depth + 1)
                return
            if k == "switch":
                cases = s.get("cases", [])
                cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                if not cev or len(cev[0]) > 1800:
                    return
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
                    walk(_flatten_seq(s["default"]) + tail, cur_d, conds, depth + 1)
                    return
                for c in dedup_cases[:4]:
                    if len(paths) >= 4:
                        return
                    v = int(c["val"])
                    v_lit = f"({v})" if v < 0 else f"{v}"
                    bc = f"{kexpr} = {v_lit}" if kexpr is not None else f"{c_expr} = CVal.int {v_lit}"
                    if not _is_contradictory(conds, bc):
                        cur_c = cur.clone(); cur_c.st = st_sw
                        walk(_flatten_seq(c["body"]) + tail, cur_c, conds + [bc], depth + 1)
                return
            if k == "guardNull":
                ev = _eval_sym_expr(s["expr"], cur, ptrs, ints)
                if not ev or len(ev[0]) > 1800:
                    return
                ve, st_g = ev
                cn = f"({ve}).isNull = true"
                cok = f"({ve}).isNull = false"
                if not _is_contradictory(conds, cn) and not _is_trivial_false_cond(cn):
                    cur_null = cur.clone(); cur_null.st = st_g
                    rv = _eval_sym_expr(s["ret"], cur_null, ptrs, ints)
                    if rv:
                        cur_null.ret = rv[0]
                        cur_null.st = rv[1]
                        paths.append((conds + [cn], cur_null))
                tail = rem[idx + 1 :]
                if len(paths) < 4 and not _is_contradictory(conds, cok) and not _is_trivial_false_cond(cok):
                    cur_ok = cur.clone(); cur_ok.st = st_g
                    walk(tail, cur_ok, conds + [cok], depth + 1)
                return
            nxt = _run_straight_line([s], cur, ptrs, ints)
            if nxt is None:
                return
            cur = nxt
        paths.append((conds, cur))

    sym0 = SymState("h", init_locals, [], {}, None, None, [])
    walk(stmts, sym0, [], 0)
    paths = [(conds, res) for conds, res in paths if not any(_is_trivial_false_cond(c) for c in conds)]
    if not paths:
        return None
    raw_clauses = [_build_clauses_for(fn_call, a_str, res, allow_noop_heap=False) for _, res in paths]
    allow_pure_void = (not any(bool(cl) for cl in raw_clauses)) and stripped.get("k") != "nop"
    cand_clauses: List[str] = []
    for (conds, res), cl in zip(paths, raw_clauses):
        if not cl and res.st == "h" and res.ret is None and (allow_pure_void or any(bool(c0) for c0 in raw_clauses)):
            cl = _build_clauses_for(fn_call, a_str, res, allow_noop_heap=True)
        if not cl:
            continue
        cand_clauses.append(_format_path_clause(conds, cl, res.lets))
    p_clauses = _pack_clauses(cand_clauses, soft_cap=2000, single_cap=3000)
    if not p_clauses:
        return None
    joined = " ∧\n    ".join(p_clauses)
    if not _is_non_hollow_spec(joined):
        return None
    prop = f"def {lean_name}_spec : Prop :=\n  ∀ {b_str},\n    {joined}"
    desc = f"{ir['name']} satisfies exact fuel=0 loop-exit/prefix postconditions on {len(p_clauses)} path(s)"
    return prop, desc, src


def _run_greedy_single_path(ir: Dict[str, Any], lean_name: str, force_zero_fuel: bool = False) -> Optional[Tuple[str, str, str]]:
    """Linear greedy single-path evaluator for wide-branching or stubborn looping C functions."""
    raw_body = ir.get("body", {})
    has_loop = bool(ir.get("has_loop") or _count_whiles(raw_body) > 0)
    if force_zero_fuel:
        body = _strip_whiles(raw_body)
        use_fuel_binder = False
        fn_call = f"({lean_name}_fn 0)"
    elif has_loop:
        body = raw_body
        use_fuel_binder = True
        fn_call = f"({lean_name}_fn (fuel + 2))"
    else:
        body = raw_body
        use_fuel_binder = False
        fn_call = f"{lean_name}_fn"
    stmts = _flatten_seq(body)
    if not stmts:
        return None
    ptrs, ints, b_str, a_str, init_locals, src = _build_sig_env(ir, body)
    cur = SymState("h", init_locals, [], {}, None, None, [])
    rem = list(stmts)
    conds: List[str] = []
    for _step in range(300):
        if not rem or cur.ret is not None:
            break
        s = rem.pop(0)
        k = s.get("k")
        if k == "while":
            if force_zero_fuel:
                continue
            cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
            if not cev or len(cev[0]) > 1800:
                return None
            cf = f"({cev[0]}).truthy = false"
            if _is_contradictory(conds, cf) or _is_trivial_false_cond(cf):
                return None
            cur.st = cev[1]
            conds.append(cf)
        elif k == "if":
            cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
            if not cev or len(cev[0]) > 1800:
                return None
            c_expr, st_c = cev
            ct = f"({c_expr}).truthy = true"
            cf = f"({c_expr}).truthy = false"
            ts = _flatten_seq(s["then"])
            es = _flatten_seq(s["else"])
            t_short_ret = any(_has_ret(x) for x in ts) and len(ts) <= 10
            e_short_ret = any(_has_ret(x) for x in es) and len(es) <= 10
            if t_short_ret and not e_short_ret:
                order = [(ct, ts), (cf, es)]
            elif e_short_ret and not t_short_ret:
                order = [(cf, es), (ct, ts)]
            elif len(es) <= len(ts):
                order = [(cf, es), (ct, ts)]
            else:
                order = [(ct, ts), (cf, es)]
            picked = None
            for bc, bseq in order:
                if not _is_contradictory(conds, bc) and not _is_trivial_false_cond(bc):
                    picked = (bc, bseq)
                    break
            if picked is None:
                return None
            cur.st = st_c
            conds.append(picked[0])
            rem = picked[1] + rem
        elif k == "switch":
            cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
            if not cev or len(cev[0]) > 1800:
                return None
            c_expr, st_sw = cev
            kexpr = _unwrap_int(c_expr)
            dedup_cases: List[Dict[str, Any]] = []
            seen_vals: List[int] = []
            for c in s.get("cases", []):
                v = int(c["val"])
                if v not in seen_vals:
                    seen_vals.append(v)
                    dedup_cases.append(c)
            if not dedup_cases:
                cur.st = st_sw
                rem = _flatten_seq(s["default"]) + rem
            else:
                ordered_cases = [c for c in dedup_cases if _has_ret(c["body"])] + [
                    c for c in dedup_cases if not _has_ret(c["body"])
                ]
                chosen = None
                for c in ordered_cases:
                    v = int(c["val"])
                    v_lit = f"({v})" if v < 0 else f"{v}"
                    bc = f"{kexpr} = {v_lit}" if kexpr is not None else f"{c_expr} = CVal.int {v_lit}"
                    if not _is_contradictory(conds, bc):
                        chosen = (bc, c)
                        break
                cur.st = st_sw
                if chosen is not None:
                    conds.append(chosen[0])
                    rem = _flatten_seq(chosen[1]["body"]) + rem
                else:
                    if kexpr is not None:
                        def_conds = [f"({kexpr} == {f'({v})' if v < 0 else v}) = false" for v in seen_vals]
                    else:
                        val_lits = ", ".join(f"({v})" if v < 0 else str(v) for v in seen_vals)
                        def_conds = [f"(∀ k ∈ [{val_lits}], {c_expr} ≠ CVal.int k)"]
                    conds.extend(def_conds)
                    rem = _flatten_seq(s["default"]) + rem
        elif k == "guardNull":
            ev = _eval_sym_expr(s["expr"], cur, ptrs, ints)
            if not ev or len(ev[0]) > 1800:
                return None
            ve, st_g = ev
            cn = f"({ve}).isNull = true"
            cok = f"({ve}).isNull = false"
            if not _is_contradictory(conds, cn) and not _is_trivial_false_cond(cn):
                cur.st = st_g
                rv = _eval_sym_expr(s["ret"], cur, ptrs, ints)
                if not rv:
                    return None
                cur.ret = rv[0]
                cur.st = rv[1]
                conds.append(cn)
                break
            if not _is_contradictory(conds, cok) and not _is_trivial_false_cond(cok):
                cur.st = st_g
                conds.append(cok)
            else:
                return None
        else:
            nxt = _run_straight_line([s], cur, ptrs, ints)
            if nxt is None:
                return None
            cur = nxt
    if rem and cur.ret is None:
        return None
    if any(_is_trivial_false_cond(c) for c in conds):
        return None
    cl = _build_clauses_for(fn_call, a_str, cur, allow_noop_heap=(body.get("k") != "nop"))
    if not cl:
        return None
    pc = _format_path_clause(conds, cl, cur.lets)
    if len(cl) > 1 and len(pc) > 2500:
        pc = _format_path_clause(conds, [min(cl, key=len)], cur.lets)
    if len(pc) > 16000 or not _is_non_hollow_spec(pc):
        return None
    forall_hdr = f"∀ (fuel : Nat) {b_str}," if use_fuel_binder else f"∀ {b_str},"
    prop = f"def {lean_name}_spec : Prop :=\n  {forall_hdr}\n    {pc}"
    tag = "fuel=0 single-path" if force_zero_fuel else ("bounded loop single-path" if use_fuel_binder else "single-path")
    desc = f"{ir['name']} satisfies exact {tag} postcondition"
    return prop, desc, src


def synthesize_loop_spec(ir: Dict[str, Any], lean_name: str) -> Optional[Tuple[str, str, str]]:
    """Synthesize a universal `∀ (fuel : Nat)` bounded-unroll behavioral spec for loop functions."""
    n_lines = int(ir.get("lines", int(ir.get("endline", 0)) - int(ir.get("line", 0)) + 1))
    if n_lines > 1500:
        return None
    body = ir.get("body", {})
    try:
        n_whiles = _count_whiles(body)
        if n_whiles < 1 or n_whiles > 80:
            return None
        n_branches_all = _count_branches_all(body)
        emitted_len = len(emit_stmt(body, loop_fuel="fuel"))
    except RecursionError:
        return None
    if emitted_len > 350000:
        return None
    stmts = _flatten_seq(body)
    if not stmts:
        return None

    ptrs, ints, b_str, a_str, init_locals, src = _build_sig_env(ir, body)
    fn_call = f"({lean_name}_fn (fuel + 2))"

    def _run_loop_attempt(best_effort: bool, max_paths: int) -> Optional[Tuple[str, str, str]]:
        nodes_budget = [120]

        def collect_loop_paths(
            rem: List[Dict[str, Any]],
            cur: SymState,
            conds: List[str],
            out: List[Tuple[List[str], SymState]],
            unrolls_left: int = 1,
            cap: int = 10,
            depth: int = 0,
        ) -> bool:
            if nodes_budget[0] <= 0:
                return best_effort
            nodes_budget[0] -= 1
            if len(out) >= cap:
                return best_effort
            if best_effort and depth > 24:
                return True
            for idx, s in enumerate(rem):
                if cur.ret is not None:
                    out.append((conds, cur))
                    return True
                k = s.get("k")
                if k == "while":
                    cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                    if not cev or len(cev[0]) > 1800:
                        return False
                    c_expr, st_c = cev
                    ct = f"({c_expr}).truthy = true"
                    cf = f"({c_expr}).truthy = false"
                    tail = rem[idx + 1 :]
                    added = False
                    # Path A: 0-iteration exit
                    if not _is_contradictory(conds, cf) and not _is_trivial_false_cond(cf):
                        cur_0 = cur.clone(); cur_0.st = st_c
                        a_out: List[Tuple[List[str], SymState]] = []
                        ok_a = collect_loop_paths(tail, cur_0, conds + [cf], a_out, unrolls_left, cap - len(out), depth + 1)
                        if (ok_a or best_effort) and a_out:
                            out.extend(a_out[: max(0, cap - len(out))])
                            added = True
                    # Path B: 1-iteration best-effort (early return or exit after 1 iter)
                    if unrolls_left > 0 and len(out) < cap and not _is_contradictory(conds, ct) and not _is_trivial_false_cond(ct):
                        cur_1 = cur.clone(); cur_1.st = st_c
                        b_out: List[Tuple[List[str], SymState]] = []
                        ok_b = collect_loop_paths(_flatten_seq(s["body"]), cur_1, conds + [ct], b_out, 0, min(4, cap), depth + 1)
                        if (ok_b or best_effort) and b_out:
                            cand_out: List[Tuple[List[str], SymState]] = []
                            for b_conds, b_cur in b_out:
                                if len(out) + len(cand_out) >= cap:
                                    break
                                if b_cur.ret is not None:
                                    cand_out.append((b_conds, b_cur))
                                else:
                                    cev2 = _eval_sym_expr(s["cond"], b_cur, ptrs, ints)
                                    if cev2 and len(cev2[0]) <= 1800:
                                        cf2 = f"({cev2[0]}).truthy = false"
                                        if not _is_contradictory(b_conds, cf2) and not _is_trivial_false_cond(cf2):
                                            cur_exit = b_cur.clone(); cur_exit.st = cev2[1]
                                            t_out: List[Tuple[List[str], SymState]] = []
                                            ok_t = collect_loop_paths(tail, cur_exit, b_conds + [cf2], t_out, 0, cap - len(out) - len(cand_out), depth + 1)
                                            if (ok_t or best_effort) and t_out:
                                                cand_out.extend(t_out[: max(0, cap - len(out) - len(cand_out))])
                            if cand_out:
                                out.extend(cand_out)
                                added = True
                    return added
                if k == "if":
                    cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                    if not cev or len(cev[0]) > 1800:
                        return False
                    c_expr, st_c = cev
                    ct = f"({c_expr}).truthy = true"
                    cf = f"({c_expr}).truthy = false"
                    tail = rem[idx + 1 :]
                    t_seq = _flatten_seq(s["then"])
                    e_seq = _flatten_seq(s["else"])
                    branches = [(ct, t_seq), (cf, e_seq)]
                    if best_effort and any(_has_ret(x) for x in e_seq) and not any(_has_ret(x) for x in t_seq):
                        branches.reverse()
                    before = len(out)
                    ok_any = False
                    for bc, bseq in branches:
                        if len(out) >= cap:
                            break
                        if not _is_contradictory(conds, bc) and not _is_trivial_false_cond(bc):
                            cur_b = cur.clone(); cur_b.st = st_c
                            ok_b = collect_loop_paths(bseq + tail, cur_b, conds + [bc], out, unrolls_left, cap, depth + 1)
                            if not best_effort and not ok_b:
                                return False
                            ok_any = ok_any or ok_b
                    return (ok_any or len(out) > before) if best_effort else True
                if k == "switch":
                    cases = s.get("cases", [])
                    if not best_effort and len(cases) > 10:
                        return False
                    cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                    if not cev or len(cev[0]) > 1800:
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
                        return collect_loop_paths(_flatten_seq(s["default"]) + tail, cur_d, conds, out, unrolls_left, cap, depth + 1)
                    sampled = dedup_cases[:4] if (best_effort and len(dedup_cases) > 6) else dedup_cases
                    before = len(out)
                    for c in sampled:
                        if len(out) >= cap:
                            break
                        v = int(c["val"])
                        v_lit = f"({v})" if v < 0 else f"{v}"
                        bc = f"{kexpr} = {v_lit}" if kexpr is not None else f"{c_expr} = CVal.int {v_lit}"
                        if not _is_contradictory(conds, bc):
                            cur_c = cur.clone(); cur_c.st = st_sw
                            ok_c = collect_loop_paths(_flatten_seq(c["body"]) + tail, cur_c, conds + [bc], out, unrolls_left, cap, depth + 1)
                            if not best_effort and not ok_c:
                                return False
                    if not (best_effort and len(dedup_cases) > 10) and len(out) < cap:
                        if kexpr is not None:
                            def_conds = [f"({kexpr} == {f'({v})' if v < 0 else v}) = false" for v in seen_vals]
                        else:
                            val_lits = ", ".join(f"({v})" if v < 0 else str(v) for v in seen_vals)
                            def_conds = [f"(∀ k ∈ [{val_lits}], {c_expr} ≠ CVal.int k)"]
                        cur_d = cur.clone(); cur_d.st = st_sw
                        ok_d = collect_loop_paths(_flatten_seq(s["default"]) + tail, cur_d, conds + def_conds, out, unrolls_left, cap, depth + 1)
                        if not best_effort and not ok_d:
                            return False
                    return (len(out) > before) if best_effort else True
                if k == "guardNull":
                    ev = _eval_sym_expr(s["expr"], cur, ptrs, ints)
                    if not ev or len(ev[0]) > 1800:
                        return False
                    ve, st_g = ev
                    cn = f"({ve}).isNull = true"
                    cok = f"({ve}).isNull = false"
                    tail = rem[idx + 1 :]
                    before = len(out)
                    if not _is_contradictory(conds, cn) and not _is_trivial_false_cond(cn):
                        cur_null = cur.clone(); cur_null.st = st_g
                        rv = _eval_sym_expr(s["ret"], cur_null, ptrs, ints)
                        if rv:
                            cur_null.ret = rv[0]
                            cur_null.st = rv[1]
                            out.append((conds + [cn], cur_null))
                        elif not best_effort:
                            return False
                    if len(out) < cap and not _is_contradictory(conds, cok) and not _is_trivial_false_cond(cok):
                        cur_ok = cur.clone(); cur_ok.st = st_g
                        ok_k = collect_loop_paths(tail, cur_ok, conds + [cok], out, unrolls_left, cap, depth + 1)
                        if not best_effort and not ok_k:
                            return False
                    return (len(out) > before) if best_effort else True
                nxt = _run_straight_line([s], cur, ptrs, ints)
                if nxt is None:
                    return False
                cur = nxt
            out.append((conds, cur))
            return True

        paths: List[Tuple[List[str], SymState]] = []
        sym0 = SymState("h", init_locals, [], {}, None, None, [])
        ok = collect_loop_paths(stmts, sym0, [], paths, unrolls_left=1, cap=max_paths, depth=0)
        if (not ok and not best_effort) or not paths:
            return None
        paths = [(conds, res) for conds, res in paths if not any(_is_trivial_false_cond(c) for c in conds)]
        if not paths:
            return None
        raw_clauses = [_build_clauses_for(fn_call, a_str, res, allow_noop_heap=False) for _, res in paths]
        allow_pure_void = (not any(bool(cl) for cl in raw_clauses)) and body.get("k") != "nop"
        cand_clauses: List[str] = []
        for (conds, res), cl in zip(paths, raw_clauses):
            if not cl and res.st == "h" and res.ret is None:
                cl = _build_clauses_for(fn_call, a_str, res, allow_noop_heap=(True if (allow_pure_void or any(bool(c0) for c0 in raw_clauses)) else False))
            if not cl:
                continue
            cand_clauses.append(_format_path_clause(conds, cl, res.lets))
        p_clauses = _pack_clauses(cand_clauses, soft_cap=2000, single_cap=3000)
        if not p_clauses:
            return None
        joined = " ∧\n    ".join(p_clauses)
        if not _is_non_hollow_spec(joined):
            return None
        prop = f"def {lean_name}_spec : Prop :=\n  ∀ (fuel : Nat) {b_str},\n    {joined}"
        mode_tag = "bounded loop" if best_effort else "loop"
        desc = f"{ir['name']} satisfies universal fuel bounded-unroll postconditions on {len(p_clauses)} {mode_tag} path(s)"
        return prop, desc, src

    if n_whiles <= 3 and n_branches_all <= 6 and emitted_len <= 7000:
        res = _run_loop_attempt(best_effort=False, max_paths=10)
        if res is not None:
            return res
    res = _run_loop_attempt(best_effort=True, max_paths=4)
    if res is not None:
        return res
    res = _run_zero_fuel_spec(ir, lean_name)
    if res is not None:
        return res
    res = _run_greedy_single_path(ir, lean_name, force_zero_fuel=False)
    if res is not None:
        return res
    return _run_greedy_single_path(ir, lean_name, force_zero_fuel=True)


def synthesize_spec(ir: Dict[str, Any], lean_name: str, single_path_only: bool = False) -> Optional[Tuple[str, str, str]]:
    """Synthesize a non-hollow quantified behavioral `(prop_def, statement, source)` from CFuncIR."""
    n_lines = int(ir.get("lines", int(ir.get("endline", 0)) - int(ir.get("line", 0)) + 1))
    if n_lines > 1500:
        return None
    body = ir.get("body", {})
    has_loop = bool(ir.get("has_loop") or _count_whiles(body) > 0)
    if single_path_only:
        res = _run_greedy_single_path(ir, lean_name, force_zero_fuel=False)
        if res is not None or not has_loop:
            return res
        return _run_greedy_single_path(ir, lean_name, force_zero_fuel=True)
    try:
        if has_loop:
            return synthesize_loop_spec(ir, lean_name)
        n_branches = _count_branches(body)
        emitted_len = len(emit_stmt(body))
    except RecursionError:
        return None

    ptrs, ints, b_str, a_str, init_locals, src = _build_sig_env(ir, body)

    stmts = _flatten_seq(body)
    if not stmts:
        return None

    fn_call = f"{lean_name}_fn"

    def build_clauses(res: SymState, include_ret: bool = True, allow_noop_heap: bool = False) -> List[str]:
        return _build_clauses_for(fn_call, a_str, res, include_ret=include_ret, allow_noop_heap=allow_noop_heap)

    # Case A: Pure straight-line (0 branches)
    if n_branches == 0:
        sym0 = SymState("h", init_locals, [], {}, None, None, [])
        res = _run_straight_line(stmts, sym0, ptrs, ints)
        if res is None:
            return None
        clauses = build_clauses(res, allow_noop_heap=(body.get("k") != "nop"))
        if not clauses:
            return None
        if res.lets:
            body_prop = _format_path_clause([], clauses, res.lets)
        else:
            body_prop = " ∧\n    ".join(clauses)
        if not _is_non_hollow_spec(body_prop) or len(body_prop) > 4500:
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
                if not cev or len(cev[0]) > 1800:
                    return False
                c_expr, st_c = cev
                ct = f"({c_expr}).truthy = true"
                cf = f"({c_expr}).truthy = false"
                tail = rem[idx + 1 :]
                if not _is_contradictory(conds, ct) and not _is_trivial_false_cond(ct):
                    cur_t = cur.clone(); cur_t.st = st_c
                    if not collect_paths(_flatten_seq(s["then"]) + tail, cur_t, conds + [ct], out, max_paths):
                        return False
                if not _is_contradictory(conds, cf) and not _is_trivial_false_cond(cf):
                    cur_e = cur.clone(); cur_e.st = st_c
                    if not collect_paths(_flatten_seq(s["else"]) + tail, cur_e, conds + [cf], out, max_paths):
                        return False
                return True
            if s.get("k") == "switch":
                cases = s.get("cases", [])
                if len(cases) > 10:
                    return False
                cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                if not cev or len(cev[0]) > 1800:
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
                if not ev or len(ev[0]) > 1800:
                    return False
                ve, st_g = ev
                cn = f"({ve}).isNull = true"
                cok = f"({ve}).isNull = false"
                if not _is_contradictory(conds, cn) and not _is_trivial_false_cond(cn):
                    cur_null = cur.clone(); cur_null.st = st_g
                    rv = _eval_sym_expr(s["ret"], cur_null, ptrs, ints)
                    if not rv:
                        return False
                    cur_null.ret = rv[0]
                    cur_null.st = rv[1]
                    out.append((conds + [cn], cur_null))
                tail = rem[idx + 1 :]
                if not _is_contradictory(conds, cok) and not _is_trivial_false_cond(cok):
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

    if 1 <= n_branches <= 6 and not (n_branches >= 3 and emitted_len > 6000):
        paths: List[Tuple[List[str], SymState]] = []
        sym0 = SymState("h", init_locals, [], {}, None, None, [])
        if collect_paths(stmts, sym0, [], paths, max_paths=12) and paths:
            paths = [(conds, res) for conds, res in paths if not any(_is_trivial_false_cond(c) for c in conds)]
            if paths:
                raw_clauses = [build_clauses(res, allow_noop_heap=False) for _, res in paths]
                has_non_noop = any(bool(cl) for cl in raw_clauses)
                allow_pure_void = (not has_non_noop) and body.get("k") != "nop"
                p_clauses: List[str] = []
                ok_all = has_non_noop or allow_pure_void
                for (conds, res), cl in zip(paths, raw_clauses):
                    if not cl and (has_non_noop or allow_pure_void) and res.st == "h" and res.ret is None:
                        cl = build_clauses(res, allow_noop_heap=True)
                    if not cl:
                        ok_all = False
                        break
                    p_clauses.append(_format_path_clause(conds, cl, res.lets))
                if ok_all and p_clauses:
                    joined = " ∧\n    ".join(p_clauses)
                    if len(joined) > 2000:
                        p_clauses = _pack_clauses(p_clauses, soft_cap=2000, single_cap=3000)
                        joined = " ∧\n    ".join(p_clauses)
                    join_cap = 3600 if n_branches >= 4 else 4500
                    if p_clauses and len(joined) <= join_cap and _is_non_hollow_spec(joined):
                        prop = f"def {lean_name}_spec : Prop :=\n  ∀ {b_str},\n    {joined}"
                        desc = f"{ir['name']} satisfies exact postconditions on {len(p_clauses)} branch path(s)"
                        return prop, desc, src

    # Case C: Bounded-path fallback (`c_wp` v3) for larger/branching/partial-opaque non-loop C functions
    if emitted_len > 350000 or n_lines > 1200:
        return _run_greedy_single_path(ir, lean_name, force_zero_fuel=False)

    nodes_budget_b = [120]

    def collect_paths_bounded(
        rem: List[Dict[str, Any]],
        cur: SymState,
        conds: List[str],
        out: List[Tuple[List[str], SymState]],
        max_paths: int = 4,
        depth: int = 0,
    ) -> None:
        if nodes_budget_b[0] <= 0 or len(out) >= max_paths or depth > 20:
            return
        nodes_budget_b[0] -= 1
        for idx, s in enumerate(rem):
            if len(out) >= max_paths:
                return
            if cur.ret is not None:
                out.append((conds, cur))
                return
            k = s.get("k")
            if k == "if":
                cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                if not cev or len(cev[0]) > 1800:
                    return
                c_expr, st_c = cev
                ct = f"({c_expr}).truthy = true"
                cf = f"({c_expr}).truthy = false"
                tail = rem[idx + 1 :]
                # Prioritize shorter/early-return branch first
                t_seq = _flatten_seq(s["then"])
                e_seq = _flatten_seq(s["else"])
                branches = [(ct, t_seq), (cf, e_seq)]
                if any(x.get("k") == "ret" for x in e_seq) and not any(x.get("k") == "ret" for x in t_seq):
                    branches.reverse()
                for bc, bseq in branches:
                    if len(out) >= max_paths:
                        return
                    if not _is_contradictory(conds, bc) and not _is_trivial_false_cond(bc):
                        cur_b = cur.clone(); cur_b.st = st_c
                        collect_paths_bounded(bseq + tail, cur_b, conds + [bc], out, max_paths, depth + 1)
                return
            if k == "switch":
                cases = s.get("cases", [])
                cev = _eval_sym_expr(s["cond"], cur, ptrs, ints)
                if not cev or len(cev[0]) > 1800:
                    return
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
                    collect_paths_bounded(_flatten_seq(s["default"]) + tail, cur_d, conds, out, max_paths, depth + 1)
                    return
                sampled = dedup_cases[:4] if len(dedup_cases) > 10 else dedup_cases
                for c in sampled:
                    if len(out) >= max_paths:
                        return
                    v = int(c["val"])
                    v_lit = f"({v})" if v < 0 else f"{v}"
                    bc = f"{kexpr} = {v_lit}" if kexpr is not None else f"{c_expr} = CVal.int {v_lit}"
                    if not _is_contradictory(conds, bc):
                        cur_c = cur.clone(); cur_c.st = st_sw
                        collect_paths_bounded(_flatten_seq(c["body"]) + tail, cur_c, conds + [bc], out, max_paths, depth + 1)
                if len(dedup_cases) <= 10 and len(out) < max_paths:
                    if kexpr is not None:
                        def_conds = [f"({kexpr} == {f'({v})' if v < 0 else v}) = false" for v in seen_vals]
                    else:
                        val_lits = ", ".join(f"({v})" if v < 0 else str(v) for v in seen_vals)
                        def_conds = [f"(∀ k ∈ [{val_lits}], {c_expr} ≠ CVal.int k)"]
                    cur_d = cur.clone(); cur_d.st = st_sw
                    collect_paths_bounded(_flatten_seq(s["default"]) + tail, cur_d, conds + def_conds, out, max_paths, depth + 1)
                return
            if k == "guardNull":
                ev = _eval_sym_expr(s["expr"], cur, ptrs, ints)
                if not ev or len(ev[0]) > 1800:
                    return
                ve, st_g = ev
                cn = f"({ve}).isNull = true"
                cok = f"({ve}).isNull = false"
                if not _is_contradictory(conds, cn) and not _is_trivial_false_cond(cn):
                    cur_null = cur.clone(); cur_null.st = st_g
                    rv = _eval_sym_expr(s["ret"], cur_null, ptrs, ints)
                    if rv:
                        cur_null.ret = rv[0]
                        cur_null.st = rv[1]
                        out.append((conds + [cn], cur_null))
                tail = rem[idx + 1 :]
                if len(out) < max_paths and not _is_contradictory(conds, cok) and not _is_trivial_false_cond(cok):
                    cur_ok = cur.clone(); cur_ok.st = st_g
                    collect_paths_bounded(tail, cur_ok, conds + [cok], out, max_paths, depth + 1)
                return
            nxt = _run_straight_line([s], cur, ptrs, ints)
            if nxt is None:
                return
            cur = nxt
        out.append((conds, cur))

    paths_b: List[Tuple[List[str], SymState]] = []
    sym0 = SymState("h", init_locals, [], {}, None, None, [])
    collect_paths_bounded(stmts, sym0, [], paths_b, max_paths=4, depth=0)
    paths_b = [(conds, res) for conds, res in paths_b if not any(_is_trivial_false_cond(c) for c in conds)]
    if not paths_b:
        return _run_greedy_single_path(ir, lean_name, force_zero_fuel=False)
    raw_clauses_b = [build_clauses(res, allow_noop_heap=False) for _, res in paths_b]
    allow_pure_void_b = (not any(bool(cl) for cl in raw_clauses_b)) and body.get("k") != "nop"
    cand_clauses_b: List[str] = []
    for (conds, res), cl in zip(paths_b, raw_clauses_b):
        if not cl and res.st == "h" and res.ret is None and (allow_pure_void_b or any(bool(c0) for c0 in raw_clauses_b)):
            cl = build_clauses(res, allow_noop_heap=True)
        if not cl:
            continue
        cand_clauses_b.append(_format_path_clause(conds, cl, res.lets))
    p_clauses_b = _pack_clauses(cand_clauses_b, soft_cap=2000, single_cap=3000)
    if not p_clauses_b:
        return _run_greedy_single_path(ir, lean_name, force_zero_fuel=False)
    joined_b = " ∧\n    ".join(p_clauses_b)
    if not _is_non_hollow_spec(joined_b):
        return _run_greedy_single_path(ir, lean_name, force_zero_fuel=False)
    prop_b = f"def {lean_name}_spec : Prop :=\n  ∀ {b_str},\n    {joined_b}"
    desc_b = f"{ir['name']} satisfies exact postconditions on {len(p_clauses_b)} concrete branch path(s)"
    return prop_b, desc_b, src


def emit_entry_snippet(
    ir: Dict[str, Any],
    lean_name: str,
    spec_override: Optional[Tuple[str, str, str]] = None,
    proof_override: Optional[str] = None,
    single_path_only: bool = False,
) -> Optional[Dict[str, Any]]:
    spec = spec_override or synthesize_spec(ir, lean_name, single_path_only=single_path_only)
    if spec is None:
        return None
    prop_def, stmt, src = spec
    eid = entry_id(ir["file"], int(ir["line"]), ir["name"])
    is_loop = bool(ir.get("has_loop") or _count_whiles(ir.get("body", {})) > 0) and spec_override is None
    proof = proof_override or (
        f"by unfold {lean_name}_spec {lean_name}_fn; c_wp_v3 <;> "
        f"(try simp_all only [Bool.or_true, Bool.true_or, Bool.or_false, Bool.false_or, "
        f"Bool.and_true, Bool.true_and, Bool.and_false, Bool.false_and, "
        f"Bool.cond_true, Bool.cond_false, Bool.not_true, Bool.not_false, "
        f"Bool.not_eq_true', Bool.not_eq_false', ↓reduceIte]; try c_wp_v3)"
    )
    cfunc_code = emit_cfunc(ir, lean_name, loop_fuel='fuel' if is_loop else 0)
    core_code = (
        f"/-- Mirror of `{ir['file']}:{ir['line']}-{ir['endline']}` (`{ir['name']}`). -/\n"
        f"{cfunc_code}\n\n"
        f"{prop_def}\n\n"
        f"theorem {lean_name}_thm : {lean_name}_spec := {proof}\n"
    )
    if len(cfunc_code) > 25000:
        code = f"section\nset_option maxRecDepth 8192\n{core_code}end\n"
    else:
        code = core_code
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
