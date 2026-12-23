#!/usr/bin/env python3
"""Mechanical WP-statement, proof, and registry generator for CPython 3.15.2 bytecode.

Given extracted `CodeType` objects, symbolically explores straight-line and bounded-branch
execution paths (matching `PyLean.Bytecode.WPTactic.bytecode_wp` exactly) and emits:
  1. Zero-argument `Prop` specification (`def <SpecName> : Prop := ...`)
  2. Certified proof (`theorem <specName>_proven : <SpecName> := ...; bytecode_wp`)
  3. `PyLean.Registry.Entry` boilerplate for `Audit.lean` and `check_coverage.py --prefill`.

Cost: 0 LLM tokens.
"""
from __future__ import annotations

import dis
import re
import types
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Tuple

from extract_code import lean_ident, lean_str, lean_val, localsplus_list

# Opcodes supported by `bytecode_wp` (Phase 1 set).
PURE_OPS = {
    "RESUME", "NOT_TAKEN", "NOP", "PUSH_NULL", "EXTENDED_ARG",
    "LOAD_SMALL_INT", "LOAD_CONST", "LOAD_COMMON_CONSTANT",
    "LOAD_FAST", "LOAD_FAST_BORROW", "LOAD_FAST_CHECK", "LOAD_FAST_AND_CLEAR",
    "LOAD_FAST_LOAD_FAST", "LOAD_FAST_BORROW_LOAD_FAST_BORROW",
    "STORE_FAST", "STORE_FAST_STORE_FAST", "STORE_FAST_LOAD_FAST",
    "DELETE_FAST", "DELETE_DEREF",
    "MAKE_CELL", "COPY_FREE_VARS", "LOAD_DEREF", "STORE_DEREF",
    "POP_TOP", "COPY", "SWAP",
    "IS_OP", "UNARY_NOT",
    "BUILD_TUPLE", "BUILD_LIST", "BUILD_SLICE", "BUILD_STRING",
    "LIST_APPEND", "LIST_EXTEND", "SET_ADD", "MAP_ADD",
    "JUMP_FORWARD", "JUMP_BACKWARD", "JUMP_BACKWARD_NO_INTERRUPT",
    "POP_JUMP_IF_FALSE", "POP_JUMP_IF_TRUE",
    "POP_JUMP_IF_NONE", "POP_JUMP_IF_NOT_NONE",
    "END_FOR", "POP_ITER",
    "PUSH_EXC_INFO", "POP_EXCEPT", "RERAISE",
    "RETURN_GENERATOR", "END_SEND", "CLEANUP_THROW",
    "RETURN_VALUE",
}

EFFECT_OPS = {
    "LOAD_GLOBAL", "LOAD_ATTR", "LOAD_SUPER_ATTR", "STORE_ATTR", "STORE_GLOBAL",
    "LOAD_BUILD_CLASS",
    "DELETE_ATTR", "DELETE_GLOBAL", "DELETE_SUBSCR",
    "BINARY_OP", "BINARY_SLICE", "STORE_SLICE", "COMPARE_OP", "CONTAINS_OP", "STORE_SUBSCR",
    "TO_BOOL", "UNARY_NEGATIVE", "UNARY_INVERT", "UNARY_POSITIVE",
    "CONVERT_VALUE", "FORMAT_SIMPLE", "FORMAT_WITH_SPEC",
    "CALL", "CALL_KW", "CALL_FUNCTION_EX", "CALL_INTRINSIC_1", "CALL_INTRINSIC_2",
    "UNPACK_SEQUENCE", "UNPACK_EX", "BUILD_MAP", "BUILD_CONST_KEY_MAP", "BUILD_SET",
    "DICT_MERGE", "DICT_UPDATE", "SET_UPDATE",
    "MAKE_FUNCTION", "SET_FUNCTION_ATTRIBUTE",
    "LOAD_SPECIAL", "WITH_EXCEPT_START",
    "GET_ITER", "FOR_ITER", "CHECK_EXC_MATCH",
    "YIELD_VALUE", "SEND", "GET_YIELD_FROM_ITER",
    "GET_AWAITABLE", "GET_AITER", "GET_ANEXT", "END_ASYNC_FOR",
    "IMPORT_NAME", "IMPORT_FROM",
    "RAISE_VARARGS",
}

SUPPORTED_OPS = PURE_OPS | EFFECT_OPS | {"CACHE"}

COMMON_CONSTANTS = {
    0: '.cls "AssertionError"',
    1: '.cls "NotImplementedError"',
    2: '.cls "tuple"',
    3: '.builtin "all"',
    4: '.builtin "any"',
    5: '.cls "list"',
    6: '.cls "set"',
    7: ".none",
    8: '.str ""',
    9: ".bool true",
    10: ".bool false",
    11: ".int (-1)",
}


def instr_size(op_num: int, op_name: str) -> int:
    c = dis._inline_cache_entries
    return 1 + c.get(op_name, 0)


def decode_code(co: types.CodeType, op_by_num: dict) -> List[Tuple[int, str, int, int]]:
    """Return dict pc -> (op_name, arg, size) for all non-CACHE instructions, folding EXTENDED_ARG."""
    raw = co.co_code
    out = {}
    pc = 0
    ext = 0
    n_words = len(raw) // 2
    while pc < n_words:
        op_num = raw[2 * pc]
        raw_arg = raw[2 * pc + 1]
        op_name = op_by_num.get(op_num, f"UNKNOWN_{op_num}")
        sz = instr_size(op_num, op_name)
        if op_name == "EXTENDED_ARG":
            ext = (ext | raw_arg) << 8
            out[pc] = (op_name, raw_arg, sz)
        else:
            out[pc] = (op_name, ext | raw_arg, sz)
            ext = 0
        pc += sz
    return out


def classify_hollow_shape(instrs: dict) -> Optional[str]:
    """Return a rejection reason if `instrs` matches a shape that cannot yield a
    review-passing `PROPERTY` spec on its own (without a concrete domain bridge)."""
    ops = [op for _, (op, _, _) in sorted(instrs.items()) if op not in ("RESUME", "NOT_TAKEN", "NOP", "CACHE")]
    if not ops:
        return "hollow: empty body"
    op_set = set(ops)
    has_branch = any(op.startswith("POP_JUMP_IF") or op == "JUMP_FORWARD" for op in op_set)
    # 1. Pure constant return
    if op_set.issubset({"LOAD_CONST", "LOAD_SMALL_INT", "LOAD_COMMON_CONSTANT", "RETURN_VALUE"}):
        return "hollow: constant return"
    # 2. Single-field getter (e.g. `return self._x`)
    if not has_branch and ops.count("LOAD_ATTR") == 1 and op_set.issubset({"LOAD_FAST", "LOAD_FAST_BORROW", "LOAD_ATTR", "RETURN_VALUE"}):
        return "hollow: single-field getter (triage as trivial:)"
    # 3. Unconstrained raise-only stub (no branch, ends in RAISE_VARARGS)
    if not has_branch and "RAISE_VARARGS" in op_set and "RETURN_VALUE" not in op_set:
        return "hollow: unconstrained raise-only stub"
    # 4. Pure forwarder to a single call (no branch/arithmetic/comparison/container ops)
    call_count = ops.count("CALL") + ops.count("CALL_KW")
    non_fwd_ops = op_set - {
        "LOAD_FAST", "LOAD_FAST_BORROW", "LOAD_FAST_LOAD_FAST", "LOAD_FAST_BORROW_LOAD_FAST_BORROW",
        "LOAD_GLOBAL", "LOAD_ATTR", "LOAD_CONST", "LOAD_SMALL_INT", "LOAD_COMMON_CONSTANT",
        "PUSH_NULL", "CALL", "CALL_KW", "RETURN_VALUE",
    }
    if not has_branch and call_count == 1 and not non_fwd_ops:
        return "hollow: unconstrained single-call forwarder"
    # 5. Pure tuple/list packing with no branch or computation (e.g. `return (a, b)`)
    if not has_branch and op_set.issubset({
        "LOAD_FAST", "LOAD_FAST_BORROW", "LOAD_FAST_LOAD_FAST", "LOAD_FAST_BORROW_LOAD_FAST_BORROW",
        "LOAD_CONST", "LOAD_SMALL_INT", "LOAD_COMMON_CONSTANT",
        "BUILD_TUPLE", "BUILD_LIST", "RETURN_VALUE",
    }):
        return "hollow: pure tuple/list build with no branch or computation"
    return None


def is_phase1_eligible(
    co: types.CodeType,
    op_by_num: dict,
    *,
    has_external_spec: bool = False,
) -> Tuple[bool, str]:
    """Check whether `co` is eligible for Phase 1 zero-token WP generation."""
    instrs = decode_code(co, op_by_num)
    for pc, (op_name, arg, sz) in instrs.items():
        if op_name not in SUPPORTED_OPS:
            return False, f"unsupported opcode {op_name}"
        if op_name == "RAISE_VARARGS" and arg not in (0, 1, 2):
            return False, f"RAISE_VARARGS arg={arg}"
        if op_name == "BUILD_SLICE" and arg not in (2, 3):
            return False, f"BUILD_SLICE arg={arg}"
    if not has_external_spec:
        hollow = classify_hollow_shape(instrs)
        if hollow is not None:
            return False, hollow
    return True, "ok"


@dataclass
class SymState:
    pc: int
    steps: int
    stack: List[str]
    fast: Dict[int, str]
    rt_expr: str
    rt_vars: List[str] = field(default_factory=list)
    val_vars: List[str] = field(default_factory=list)
    bool_vars: List[str] = field(default_factory=list)
    str_vars: List[str] = field(default_factory=list)
    kw_vars: List[str] = field(default_factory=list)
    func_vars: List[str] = field(default_factory=list)
    hyps: List[Tuple[str, str]] = field(default_factory=list)
    initial_fast_reads: Dict[int, str] = field(default_factory=dict)
    stored_fast_slots: set = field(default_factory=set)
    counter: int = 0
    forked_err: bool = False
    loop_visits: Dict[int, int] = field(default_factory=dict)

    def clone(self) -> "SymState":
        return SymState(
            pc=self.pc,
            steps=self.steps,
            stack=list(self.stack),
            fast=dict(self.fast),
            rt_expr=self.rt_expr,
            rt_vars=list(self.rt_vars),
            val_vars=list(self.val_vars),
            bool_vars=list(self.bool_vars),
            str_vars=list(self.str_vars),
            kw_vars=list(self.kw_vars),
            func_vars=list(self.func_vars),
            hyps=list(self.hyps),
            initial_fast_reads=dict(self.initial_fast_reads),
            stored_fast_slots=set(self.stored_fast_slots),
            counter=self.counter,
            forked_err=self.forked_err,
            loop_visits=dict(self.loop_visits),
        )

    def fresh_val(self, prefix: str = "v") -> str:
        self.counter += 1
        name = f"{prefix}{self.counter}"
        self.val_vars.append(name)
        return name

    def fresh_rt(self) -> str:
        self.counter += 1
        name = f"rt{self.counter}"
        self.rt_vars.append(name)
        return name

    def fresh_bool(self, prefix: str = "b") -> str:
        self.counter += 1
        name = f"{prefix}{self.counter}"
        self.bool_vars.append(name)
        return name

    def fresh_str(self, prefix: str = "s") -> str:
        self.counter += 1
        name = f"{prefix}{self.counter}"
        self.str_vars.append(name)
        return name

    def fresh_kw(self, prefix: str = "kw") -> str:
        self.counter += 1
        name = f"{prefix}{self.counter}"
        self.kw_vars.append(name)
        return name

    def fresh_func(self, prefix: str = "fnobj") -> str:
        self.counter += 1
        name = f"{prefix}{self.counter}"
        self.func_vars.append(name)
        return name

    def read_fast(self, idx: int) -> str:
        if idx in self.fast:
            return self.fast[idx]
        v = f"arg{idx}"
        self.fast[idx] = v
        self.initial_fast_reads[idx] = v
        if v not in self.val_vars:
            self.val_vars.append(v)
        return v


@dataclass
class PathSpec:
    kind: str  # "ok" or "err"
    steps: int
    ret_expr: str
    final_rt: str
    err_pc: Optional[int]
    val_vars: List[str]
    bool_vars: List[str]
    rt_vars: List[str]
    initial_fast_reads: Dict[int, str]
    hyps: List[Tuple[str, str]]
    str_vars: List[str] = field(default_factory=list)
    kw_vars: List[str] = field(default_factory=list)
    func_vars: List[str] = field(default_factory=list)


def _parse_exc_table(co: types.CodeType):
    """Return list of (start_idx, end_idx, target_idx, depth, lasti) in instruction-word indices."""
    import dis as _dis
    entries = []
    if hasattr(_dis, "_parse_exception_table"):
        for e in _dis._parse_exception_table(co):
            entries.append((e.start // 2, e.end // 2, e.target // 2, e.depth, e.lasti))
    return entries


def _find_exc_handler(entries, pc: int):
    for start, end, target, depth, lasti in entries:
        if start <= pc < end:
            return (target, depth, lasti)
    return None


def _subst_bool_var(st: SymState, var: str, val_str: str) -> None:
    pat = re.compile(rf"\b{re.escape(var)}\b")
    st.hyps = [(hn, pat.sub(val_str, ht)) for hn, ht in st.hyps]
    st.stack = [pat.sub(val_str, item) for item in st.stack]
    st.fast = {k: pat.sub(val_str, v) for k, v in st.fast.items()}
    st.bool_vars = [b for b in st.bool_vars if b != var]


def explore_paths(
    co: types.CodeType,
    op_by_num: dict,
    heap_consts: Dict[int, str],
    max_paths: int = 8,
    max_steps: int = 200,
) -> List[PathSpec]:
    """Symbolically execute `co` along straight-line, bounded-branch, try/except, and bounded-loop paths."""
    instrs = decode_code(co, op_by_num)
    exc_entries = _parse_exc_table(co)
    consts_lean = []
    for idx, c in enumerate(co.co_consts):
        if idx in heap_consts:
            consts_lean.append(heap_consts[idx])
        else:
            consts_lean.append(lean_val(c))

    init = SymState(
        pc=0,
        steps=0,
        stack=[],
        fast={},
        rt_expr="{ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }",
    )
    worklist = [init]
    completed: List[PathSpec] = []

    def _fork_err(st: SymState, err_pc: int, hname: str, err_rhs_fn) -> None:
        """Fork one failure path per trace on an effectful op (into exc handler or top-level err)."""
        if st.forked_err or len(worklist) + len(completed) >= max_paths:
            return
        st.forked_err = True
        st_e = st.clone()
        ev = st_e.fresh_val("ev")
        rt_err = st_e.fresh_rt()
        st_e.hyps.append((f"{hname}_err{st_e.counter}", err_rhs_fn(ev, rt_err)))
        st_e.rt_expr = rt_err
        sz = instrs[err_pc][2] if err_pc in instrs else 1
        handler = _find_exc_handler(exc_entries, err_pc + sz - 1)
        if handler is not None:
            target, depth, lasti = handler
            st_e.rt_expr = f"tracebackHere P {{ f with instrPtr := {err_pc} }} ({ev}) ({rt_err})"
            st_e.stack = st_e.stack[:depth]
            if lasti:
                st_e.stack.append(f"Val.tagged {err_pc}")
            st_e.stack.append(ev)
            st_e.pc = target
            st_e.steps += 1
            worklist.append(st_e)
        else:
            completed.append(PathSpec(
                kind="err",
                steps=st_e.steps + 1,
                ret_expr=ev,
                final_rt=rt_err,
                err_pc=err_pc,
                val_vars=st_e.val_vars,
                bool_vars=st_e.bool_vars,
                rt_vars=st_e.rt_vars,
                initial_fast_reads=st_e.initial_fast_reads,
                hyps=st_e.hyps,
                str_vars=st_e.str_vars,
                kw_vars=st_e.kw_vars,
                func_vars=st_e.func_vars,
            ))

    while worklist and len(completed) < max_paths:
        st = worklist.pop(0)
        while st.steps < max_steps:
            if len(st.rt_expr) > 16384 or sum(len(x) for x in st.stack) > 65536:
                break
            if st.pc not in instrs:
                break
            op_name, arg, sz = instrs[st.pc]
            next_pc = st.pc + sz

            if op_name in ("RESUME", "NOT_TAKEN", "NOP"):
                st.steps += 1
                st.pc = next_pc
            elif op_name == "PUSH_NULL":
                st.stack.append(".null")
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_SMALL_INT":
                st.stack.append(f"Val.int {arg}")
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_CONST":
                st.stack.append(consts_lean[arg])
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_COMMON_CONSTANT":
                if arg not in COMMON_CONSTANTS:
                    break
                st.stack.append(COMMON_CONSTANTS[arg])
                st.steps += 1
                st.pc = next_pc
            elif op_name in ("LOAD_FAST", "LOAD_FAST_BORROW"):
                st.stack.append(st.read_fast(arg))
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_FAST_CHECK":
                v = st.read_fast(arg)
                st.hyps.append((f"hnn{st.counter}", f"(({v} : Val) == Val.null) = false"))
                st.stack.append(v)
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_FAST_AND_CLEAR":
                st.stack.append(st.read_fast(arg))
                st.fast[arg] = "Val.null"
                st.steps += 1
                st.pc = next_pc
            elif op_name in ("LOAD_FAST_LOAD_FAST", "LOAD_FAST_BORROW_LOAD_FAST_BORROW"):
                a = st.read_fast(arg >> 4)
                b = st.read_fast(arg & 15)
                st.stack.append(a)
                st.stack.append(b)
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_FAST":
                if not st.stack:
                    break
                v = st.stack.pop()
                st.fast[arg] = v
                st.stored_fast_slots.add(arg)
                st.hyps.append((f"hfsz{arg}_{st.counter}", f"{arg} < f.fast.size"))
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_FAST_LOAD_FAST":
                if not st.stack:
                    break
                v = st.stack.pop()
                st.fast[arg >> 4] = v
                st.stored_fast_slots.add(arg >> 4)
                st.hyps.append((f"hfsz{arg >> 4}_{st.counter}", f"{arg >> 4} < f.fast.size"))
                st.stack.append(st.read_fast(arg & 15))
                st.steps += 1
                st.pc = next_pc
            elif op_name == "MAKE_CELL":
                v = st.read_fast(arg)
                cell_ref = f"Val.ref ({st.rt_expr}).heap.size"
                push_expr = f"{{ ({st.rt_expr}) with heap := ({st.rt_expr}).heap.push (.cell ({v})) }}"
                if True:
                    rt_new = st.fresh_rt()
                    st.hyps.append((f"hmc{st.counter}", f"{push_expr} = {rt_new}"))
                else:
                    rt_new = push_expr
                st.fast[arg] = cell_ref
                st.stored_fast_slots.add(arg)
                st.hyps.append((f"hfsz{arg}_{st.counter}", f"{arg} < f.fast.size"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_DEREF":
                cell = st.read_fast(arg)
                v = st.fresh_val("dv")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hcell{st.counter}", f"cellGet ({cell}) ({st.rt_expr}) = .ok {v} {rt_new}"))
                st.hyps.append((f"hcellnn{st.counter}", f"({v} : Val) ≠ Val.null"))
                st.stack.append(v)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_DEREF":
                if not st.stack:
                    break
                v = st.stack.pop()
                cell = st.read_fast(arg)
                rt_new = st.fresh_rt()
                st.hyps.append((f"hcells{st.counter}", f"cellSet ({cell}) ({v}) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LIST_APPEND":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                item = st.stack.pop()
                lst = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hlapp{st.counter}",
                    f"(listAppend ({lst}) ({item}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_SPECIAL":
                if not st.stack:
                    break
                owner = st.stack.pop()
                m = st.fresh_val("sm")
                s_val = st.fresh_val("sself")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hspec{st.counter}",
                    f"∀ ctx, om.lookupSpecial ctx ({owner}) (specialName {arg}) ({st.rt_expr}) = .ok (some ({m}, {s_val})) {rt_new}",
                ))
                st.stack.append(m)
                st.stack.append(s_val)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "WITH_EXCEPT_START":
                if len(st.stack) < 5:
                    break
                val_e = st.stack[-1]
                exit_self = st.stack[-4]
                exit_func = st.stack[-5]
                res = st.fresh_val("wex")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hwex{st.counter}",
                    f"∀ ctx, (withExceptStartBody om ctx ({exit_func}) ({exit_self}) ({val_e}) : RM Val) ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_FAST_STORE_FAST":
                if len(st.stack) < 2:
                    break
                x = st.stack.pop()
                y = st.stack.pop()
                st.fast[arg >> 4] = x
                st.fast[arg & 15] = y
                st.stored_fast_slots.add(arg >> 4)
                st.stored_fast_slots.add(arg & 15)
                st.hyps.append((f"hfsz{arg >> 4}_{st.counter}", f"{arg >> 4} < f.fast.size"))
                st.hyps.append((f"hfsz{arg & 15}_{st.counter}", f"{arg & 15} < f.fast.size"))
                st.steps += 1
                st.pc = next_pc
            elif op_name == "POP_TOP":
                if not st.stack:
                    break
                st.stack.pop()
                st.steps += 1
                st.pc = next_pc
            elif op_name == "COPY":
                if arg < 1 or len(st.stack) < arg:
                    break
                st.stack.append(st.stack[-arg])
                st.steps += 1
                st.pc = next_pc
            elif op_name == "SWAP":
                if arg < 2 or len(st.stack) < arg:
                    break
                st.stack[-1], st.stack[-arg] = st.stack[-arg], st.stack[-1]
                st.steps += 1
                st.pc = next_pc
            elif op_name == "IS_OP":
                if len(st.stack) < 2:
                    break
                r = st.stack.pop()
                l = st.stack.pop()
                st.stack.append(f".bool (((if pyIs ({st.rt_expr}) ({l}) ({r}) then 1 else 0) ^^^ {arg}) != 0)")
                st.steps += 1
                st.pc = next_pc
            elif op_name == "UNARY_NOT":
                if not st.stack:
                    break
                top = st.stack.pop()
                if top.startswith(".bool "):
                    inner = top[len(".bool "):]
                    st.stack.append(f".bool (!({inner}))")
                else:
                    break
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BUILD_TUPLE":
                if len(st.stack) < arg:
                    break
                vs = st.stack[len(st.stack) - arg:]
                del st.stack[len(st.stack) - arg:]
                if arg == 0:
                    st.stack.append(".emptyTuple")
                else:
                    arr = "([" + ", ".join(vs) + "] : List Val).toArray"
                    st.stack.append(f".ref ({st.rt_expr}).heap.size")
                    next_rt = f"{{ {st.rt_expr} with heap := ({st.rt_expr}).heap.push (.tuple {arr}) }}"
                    if len(next_rt) > 1024:
                        rt_new = st.fresh_rt()
                        st.hyps.append((f"hbt{st.counter}", f"({next_rt} = {rt_new})"))
                        st.rt_expr = rt_new
                    else:
                        st.rt_expr = next_rt
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BUILD_LIST":
                if len(st.stack) < arg:
                    break
                vs = st.stack[len(st.stack) - arg:]
                del st.stack[len(st.stack) - arg:]
                arr = "([" + ", ".join(vs) + "] : List Val).toArray"
                st.stack.append(f".ref ({st.rt_expr}).heap.size")
                st.rt_expr = f"{{ {st.rt_expr} with heap := ({st.rt_expr}).heap.push (.list {arr}) }}"
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BUILD_SLICE":
                if len(st.stack) < arg:
                    break
                vs = st.stack[len(st.stack) - arg:]
                del st.stack[len(st.stack) - arg:]
                s0, s1 = vs[0], vs[1]
                s2 = vs[2] if arg == 3 else ".none"
                st.stack.append(f".ref ({st.rt_expr}).heap.size")
                st.rt_expr = f"{{ {st.rt_expr} with heap := ({st.rt_expr}).heap.push (.slice ({s0}) ({s1}) ({s2})) }}"
                st.steps += 1
                st.pc = next_pc
            elif op_name == "JUMP_FORWARD":
                st.steps += 1
                st.pc = next_pc + arg
            elif op_name in ("POP_JUMP_IF_FALSE", "POP_JUMP_IF_TRUE"):
                if not st.stack:
                    break
                top = st.stack.pop()
                st.steps += 1
                if top == ".bool true":
                    st.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else next_pc
                elif top == ".bool false":
                    st.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else next_pc
                else:
                    # Fork: cannot easily split arbitrary non-literal `.bool (...)` unless we add a hyp
                    # If top is `.bool <expr>`, we can add `hbr : (<expr>) = true` / `false`
                    if top.startswith(".bool "):
                        bexpr = top[len(".bool "):].strip()
                        if len(worklist) + len(completed) + 2 <= max_paths:
                            bvar = None
                            if bexpr in st.bool_vars:
                                bvar = bexpr
                            else:
                                refs = [bv for bv in st.bool_vars if re.search(rf"\b{re.escape(bv)}\b", bexpr)]
                                if len(refs) == 1:
                                    bvar = refs[0]
                            st_t = st.clone()
                            st_f = st.clone()
                            if bvar is not None:
                                # Substitute the bool variable directly so evalBool? sees a concrete Bool.
                                _subst_bool_var(st_t, bvar, "true")
                                _subst_bool_var(st_f, bvar, "false")
                                # Determine which branch corresponds to condition true/false.
                                if bexpr == bvar:
                                    st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else next_pc
                                    st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else next_pc
                                else:
                                    pat_bv = re.compile(rf"\b{re.escape(bvar)}\b")
                                    def _eval_simple_bool(expr: str) -> Optional[bool]:
                                        e = expr.replace("^^^", "^").replace("if ", "").replace(" then ", " if ").replace(" else ", " else ")
                                        try:
                                            # Handle CONTAINS_OP shape: (((if true then 1 else 0) ^^^ k) != 0)
                                            m = re.fullmatch(r"\(+\s*\(?\s*if\s+(true|false)\s+then\s+1\s+else\s+0\s*\)?\s*\^\^\^\s*(\d+)\s*\)?\s*!=\s*0\s*\)+", expr)
                                            if m:
                                                v = 1 if m.group(1) == "true" else 0
                                                return (v ^ int(m.group(2))) != 0
                                            m2 = re.fullmatch(r"!\(\s*(true|false)\s*\)", expr)
                                            if m2:
                                                return m2.group(1) == "false"
                                        except Exception:
                                            pass
                                        return None
                                    tv = _eval_simple_bool(pat_bv.sub("true", bexpr))
                                    fv = _eval_simple_bool(pat_bv.sub("false", bexpr))
                                    if tv is True and fv is False:
                                        st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else next_pc
                                        st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else next_pc
                                    elif tv is False and fv is True:
                                        st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else next_pc
                                        st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else next_pc
                                    else:
                                        st_t.hyps.append((f"hbr{st_t.counter}", f"({pat_bv.sub('true', bexpr)}) = true"))
                                        st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else next_pc
                                        st_f.hyps.append((f"hbr{st_f.counter}", f"({pat_bv.sub('false', bexpr)}) = false"))
                                        st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else next_pc
                            else:
                                st_t.hyps.append((f"hbr{st_t.counter}", f"({bexpr}) = true"))
                                st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else next_pc
                                st_f.hyps.append((f"hbr{st_f.counter}", f"({bexpr}) = false"))
                                st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else next_pc
                            worklist.append(st_t)
                            worklist.append(st_f)
                    break
            elif op_name in ("POP_JUMP_IF_NONE", "POP_JUMP_IF_NOT_NONE"):
                if not st.stack:
                    break
                top = st.stack.pop()
                st.steps += 1
                known_none = (top == ".none" or top == "Val.none") or any(ht in (f"{top} = .none", f"({top} : Val) = Val.none") for _, ht in st.hyps)
                known_not_none = (
                    any(ht in (f"{top} ≠ .none", f"({top} : Val) ≠ Val.none") for _, ht in st.hyps)
                    or top.startswith((
                        "Val.int", "Val.bool", "Val.str", "Val.bytes", "Val.float", "Val.ref",
                        ".int", ".bool", ".str", ".bytes", ".float", ".ref",
                    ))
                )
                if known_none:
                    st.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NONE" else next_pc
                elif known_not_none:
                    st.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NOT_NONE" else next_pc
                else:
                    if len(worklist) + len(completed) + 2 <= max_paths:
                        st_n = st.clone()
                        st_n.hyps.append((f"hnone{st_n.counter}", f"({top} : Val) = Val.none"))
                        st_n.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NONE" else next_pc
                        worklist.append(st_n)

                        st_nn = st.clone()
                        st_nn.hyps.append((f"hnn{st_nn.counter}", f"({top} : Val) ≠ Val.none"))
                        st_nn.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NOT_NONE" else next_pc
                        worklist.append(st_nn)
                    break
            elif op_name == "LOAD_GLOBAL":
                nm = co.co_names[arg >> 1]
                _fork_err(
                    st, st.pc, "hg",
                    lambda ev, rt_err, _nm=nm, _rt=st.rt_expr: (
                        f"∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → "
                        f"r.rt = {_rt} → loadGlobal e {lean_str(_nm)} r = .error (.exc {ev}) {{ r with rt := {rt_err} }}"
                    ),
                )
                v = st.fresh_val("g")
                rt_new = st.fresh_rt()
                h = (
                    f"hg{st.counter}",
                    f"∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → "
                    f"r.rt = {st.rt_expr} → loadGlobal e {lean_str(nm)} r = .ok {v} {{ r with rt := {rt_new} }}",
                )
                st.hyps.append(h)
                st.rt_expr = rt_new
                if arg & 1:
                    st.stack.append(v)
                    st.stack.append(".null")
                else:
                    st.stack.append(v)
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_ATTR":
                if not st.stack:
                    break
                owner = st.stack.pop()
                nm = co.co_names[arg >> 1]
                if arg & 1:
                    _fork_err(
                        st, st.pc, "hattr",
                        lambda ev, rt_err, _o=owner, _nm=nm, _rt=st.rt_expr: (
                            f"∀ ctx, om.getMethod ctx ({_o}) {lean_str(_nm)} ({_rt}) = .error (.exc {ev}) {rt_err}"
                        ),
                    )
                    rt_new = st.fresh_rt()
                    m = st.fresh_val("m")
                    s_val = st.fresh_val("self")
                    st.hyps.append((
                        f"hattr{st.counter}",
                        f"∀ ctx, om.getMethod ctx ({owner}) {lean_str(nm)} ({st.rt_expr}) = .ok ({m}, {s_val}) {rt_new}",
                    ))
                    st.stack.append(m)
                    st.stack.append(s_val)
                else:
                    _fork_err(
                        st, st.pc, "hattr",
                        lambda ev, rt_err, _o=owner, _nm=nm, _rt=st.rt_expr: (
                            f"∀ ctx, om.getAttr ctx ({_o}) {lean_str(_nm)} ({_rt}) = .error (.exc {ev}) {rt_err}"
                        ),
                    )
                    rt_new = st.fresh_rt()
                    v = st.fresh_val("a")
                    st.hyps.append((
                        f"hattr{st.counter}",
                        f"∀ ctx, om.getAttr ctx ({owner}) {lean_str(nm)} ({st.rt_expr}) = .ok {v} {rt_new}",
                    ))
                    st.stack.append(v)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_ATTR":
                if len(st.stack) < 2:
                    break
                owner = st.stack.pop()
                val = st.stack.pop()
                nm = co.co_names[arg]
                _fork_err(
                    st, st.pc, "hsattr",
                    lambda ev, rt_err, _o=owner, _nm=nm, _v=val, _rt=st.rt_expr: (
                        f"∀ ctx, om.setAttr ctx ({_o}) {lean_str(_nm)} ({_v}) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hsattr{st.counter}",
                    f"∀ ctx, om.setAttr ctx ({owner}) {lean_str(nm)} ({val}) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_GLOBAL":
                if not st.stack:
                    break
                val = st.stack.pop()
                nm = co.co_names[arg]
                _fork_err(
                    st, st.pc, "hsg",
                    lambda ev, rt_err, _nm=nm, _v=val, _rt=st.rt_expr: (
                        f"(dictSetStr f.globals {lean_str(_nm)} ({_v}) : RM Unit) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hsg{st.counter}",
                    f"(dictSetStr f.globals {lean_str(nm)} ({val}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BINARY_OP":
                if len(st.stack) < 2:
                    break
                r = st.stack.pop()
                l = st.stack.pop()
                _fork_err(
                    st, st.pc, "hbin",
                    lambda ev, rt_err, _a=arg, _l=l, _r=r, _rt=st.rt_expr: (
                        f"∀ ctx, om.binaryOp ctx {_a} ({_l}) ({_r}) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                res = st.fresh_val("res")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hbin{st.counter}",
                    f"∀ ctx, om.binaryOp ctx {arg} ({l}) ({r}) ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "COMPARE_OP":
                if len(st.stack) < 2:
                    break
                r = st.stack.pop()
                l = st.stack.pop()
                _fork_err(
                    st, st.pc, "hcmp",
                    lambda ev, rt_err, _a=arg, _l=l, _r=r, _rt=st.rt_expr: (
                        f"∀ ctx, evalCompareOp om ctx {_a} ({_l}) ({_r}) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                res = st.fresh_val("cmp")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hcmp{st.counter}",
                    f"∀ ctx, evalCompareOp om ctx {arg} ({l}) ({r}) ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CONTAINS_OP":
                if len(st.stack) < 2:
                    break
                r = st.stack.pop()
                l = st.stack.pop()
                _fork_err(
                    st, st.pc, "hcont",
                    lambda ev, rt_err, _r=r, _l=l, _rt=st.rt_expr: (
                        f"∀ ctx, om.contains ctx ({_r}) ({_l}) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                b = st.fresh_bool("in")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hcont{st.counter}",
                    f"∀ ctx, om.contains ctx ({r}) ({l}) ({st.rt_expr}) = .ok {b} {rt_new}",
                ))
                st.stack.append(f".bool (((if {b} then 1 else 0) ^^^ {arg}) != 0)")
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_SUBSCR":
                if len(st.stack) < 3:
                    break
                sub = st.stack.pop()
                cont = st.stack.pop()
                val = st.stack.pop()
                _fork_err(
                    st, st.pc, "hssub",
                    lambda ev, rt_err, _c=cont, _s=sub, _v=val, _rt=st.rt_expr: (
                        f"∀ ctx, om.setItem ctx ({_c}) ({_s}) ({_v}) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hssub{st.counter}",
                    f"∀ ctx, om.setItem ctx ({cont}) ({sub}) ({val}) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "TO_BOOL":
                if not st.stack:
                    break
                v = st.stack.pop()
                _fork_err(
                    st, st.pc, "htb",
                    lambda ev, rt_err, _v=v, _rt=st.rt_expr: (
                        f"∀ ctx, om.isTrue ctx ({_v}) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                b = st.fresh_bool("tb")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"htb{st.counter}",
                    f"∀ ctx, om.isTrue ctx ({v}) ({st.rt_expr}) = .ok {b} {rt_new}",
                ))
                st.stack.append(f".bool {b}")
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "UNARY_NEGATIVE":
                if not st.stack:
                    break
                v = st.stack.pop()
                res = st.fresh_val("neg")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hneg{st.counter}",
                    f"∀ ctx, om.negative ctx ({v}) ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "UNARY_INVERT":
                if not st.stack:
                    break
                v = st.stack.pop()
                res = st.fresh_val("inv")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hinv{st.counter}",
                    f"∀ ctx, om.invert ctx ({v}) ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CALL":
                if len(st.stack) < arg + 2:
                    break
                args_list = st.stack[len(st.stack) - arg:]
                del st.stack[len(st.stack) - arg:]
                self_or_null = st.stack.pop()
                callable_v = st.stack.pop()
                args_lean = "[" + ", ".join(args_list) + "]"
                st.hyps.append((
                    f"hnoMeth{st.counter}",
                    f"methodParts ({callable_v}) ({st.rt_expr}) = .ok none ({st.rt_expr})",
                ))
                st.hyps.append((
                    f"hnotFn{st.counter}",
                    f"isFunction ({callable_v}) ({st.rt_expr}) = .ok false ({st.rt_expr})",
                ))
                _fork_err(
                    st, st.pc, "hcall",
                    lambda ev, rt_err, _fn=callable_v, _s=self_or_null, _al=args_lean, _rt=st.rt_expr: (
                        f"∀ ctx, om.call ctx ({_fn}) (withSelf ({_s}) {_al}) [] ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                res = st.fresh_val("call")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hcall{st.counter}",
                    f"∀ ctx, om.call ctx ({callable_v}) (withSelf ({self_or_null}) {args_lean}) [] ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.hyps.append((
                    f"hpend{st.counter}",
                    f"{rt_new}.pendingExc = .null",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "EXTENDED_ARG":
                st.steps += 1
                st.pc = next_pc
            elif op_name == "UNPACK_SEQUENCE":
                if not st.stack:
                    break
                seq = st.stack.pop()
                items = [st.fresh_val("u") for _ in range(arg)]
                rt_new = st.fresh_rt()
                items_lean = "[" + ", ".join(items) + "]"
                st.hyps.append((
                    f"hunpack{st.counter}",
                    f"∀ ctx, (unpackIterable om ctx ({seq}) {arg} none : RM (List Val)) ({st.rt_expr}) = .ok {items_lean} {rt_new}",
                ))
                for it_v in reversed(items):
                    st.stack.append(it_v)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CONVERT_VALUE":
                if not st.stack:
                    break
                v = st.stack.pop()
                conv_fn = {1: "om.str", 2: "om.repr", 3: "om.ascii"}.get(arg, "om.str")
                _fork_err(
                    st, st.pc, "hconv",
                    lambda ev, rt_err, _fn=conv_fn, _v=v, _rt=st.rt_expr: (
                        f"∀ ctx, {_fn} ctx ({_v}) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                sv = st.fresh_str("cv")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hconv{st.counter}",
                    f"∀ ctx, {conv_fn} ctx ({v}) ({st.rt_expr}) = .ok (.str {sv}) {rt_new}",
                ))
                st.stack.append(f".str {sv}")
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "FORMAT_SIMPLE":
                if not st.stack:
                    break
                v = st.stack.pop()
                if v.startswith(".str "):
                    st.stack.append(v)
                else:
                    st.hyps.append((
                        f"hns{st.counter}",
                        f"∀ sv, ({v} : Val) ≠ Val.str sv",
                    ))
                    _fork_err(
                        st, st.pc, "hfmt",
                        lambda ev, rt_err, _v=v, _rt=st.rt_expr: (
                            f"∀ ctx, om.format ctx ({_v}) .null ({_rt}) = .error (.exc {ev}) {rt_err}"
                        ),
                    )
                    res = st.fresh_val("fmt")
                    rt_new = st.fresh_rt()
                    st.hyps.append((
                        f"hfmt{st.counter}",
                        f"∀ ctx, om.format ctx ({v}) .null ({st.rt_expr}) = .ok {res} {rt_new}",
                    ))
                    st.stack.append(res)
                    st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BUILD_STRING":
                if len(st.stack) < arg:
                    break
                vs = st.stack[len(st.stack) - arg:]
                del st.stack[len(st.stack) - arg:]
                vs_typed = [f"Val.str {v[5:]}" if v.startswith(".str ") else v for v in vs]
                vs_lean = "([" + ", ".join(vs_typed) + "] : List Val)"
                st.stack.append(f".str (String.join ({vs_lean}.map fun | Val.str sv => sv | _ => \"\"))")
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BINARY_SLICE":
                if len(st.stack) < 3:
                    break
                stop_v = st.stack.pop()
                start_v = st.stack.pop()
                cont = st.stack.pop()
                rt_alloc = f"{{ {st.rt_expr} with heap := ({st.rt_expr}).heap.push (.slice ({start_v}) ({stop_v}) .none) }}"
                slice_ref = f".ref ({st.rt_expr}).heap.size"
                _fork_err(
                    st, st.pc, "hslice",
                    lambda ev, rt_err, _c=cont, _sr=slice_ref, _ra=rt_alloc: (
                        f"∀ ctx, om.getItem ctx ({_c}) ({_sr}) ({_ra}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                res = st.fresh_val("sl")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hslice{st.counter}",
                    f"∀ ctx, om.getItem ctx ({cont}) ({slice_ref}) ({rt_alloc}) = .ok {res} {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BUILD_MAP":
                if len(st.stack) < 2 * arg:
                    break
                vs = st.stack[len(st.stack) - 2 * arg:]
                del st.stack[len(st.stack) - 2 * arg:]
                d = st.fresh_val("mp")
                rt0 = st.fresh_rt()
                rt_new = st.fresh_rt()
                vs_lean = "[" + ", ".join(f"({x})" for x in vs) + "]" if vs else "([] : List Val)"
                st.hyps.append((f"hmkd{st.counter}", f"mkDict ({st.rt_expr}) = .ok {d} {rt0}"))
                st.hyps.append((f"hdict{st.counter}", f"∀ e, (dictFromItems e ({vs_lean}) ({d}) : RM Unit) ({rt0}) = .ok () {rt_new}"))
                st.stack.append(d)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DICT_MERGE":
                if arg < 1 or len(st.stack) < arg + 4:
                    break
                mapping = st.stack.pop()
                target_d = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hdmerge{st.counter}",
                    f"∀ ctx, om.dictMerge ctx ({target_d}) ({mapping}) ({st.rt_expr}) = .ok none {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "MAKE_FUNCTION":
                if not st.stack:
                    break
                code_v = st.stack.pop()
                fn_v = st.fresh_val("fn")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hmkfn{st.counter}",
                    f"(makeFuncBody P f.globals f.builtins ({code_v}) : RM Val) ({st.rt_expr}) = .ok {fn_v} {rt_new}",
                ))
                st.stack.append(fn_v)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "SET_FUNCTION_ATTRIBUTE":
                if len(st.stack) < 2:
                    break
                fn_v = st.stack.pop()
                attr_v = st.stack.pop()
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hsfnattr{st.counter}",
                    f"(setFuncAttrBody {arg} ({attr_v}) ({fn_v}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.stack.append(fn_v)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CALL_FUNCTION_EX":
                if len(st.stack) < 4:
                    break
                kw_v = st.stack.pop()
                args_v = st.stack.pop()
                self_or_null = st.stack.pop()
                callable_v = st.stack.pop()
                st.hyps.append((
                    f"htup{st.counter}",
                    f"(isExactTuple ({args_v}) : RM Bool) ({st.rt_expr}) = .ok true ({st.rt_expr})",
                ))
                st.hyps.append((
                    f"hnotFn{st.counter}",
                    f"(isFunction ({callable_v}) : RM Bool) ({st.rt_expr}) = .ok false ({st.rt_expr})",
                ))
                _fork_err(
                    st, st.pc, "hcallex",
                    lambda ev, rt_err, _fn=callable_v, _av=args_v, _kw=kw_v, _rt=st.rt_expr: (
                        f"∀ ctx, om.callDict ctx ({_fn}) ({_av}) ({_kw}) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                res = st.fresh_val("callex")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hcallex{st.counter}",
                    f"∀ ctx, om.callDict ctx ({callable_v}) ({args_v}) ({kw_v}) ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.hyps.append((
                    f"hpend{st.counter}",
                    f"{rt_new}.pendingExc = .null",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CALL_KW":
                if len(st.stack) < arg + 3:
                    break
                kwnames = st.stack.pop()
                args_list = st.stack[len(st.stack) - arg:]
                del st.stack[len(st.stack) - arg:]
                self_or_null = st.stack.pop()
                callable_v = st.stack.pop()
                args_lean = "[" + ", ".join(args_list) + "]"
                kw = st.fresh_kw("kw")
                st.hyps.append((
                    f"hkw{st.counter}",
                    f"kwNames ({kwnames}) ({st.rt_expr}) = .ok {kw} ({st.rt_expr})",
                ))
                st.hyps.append((
                    f"hnoMeth{st.counter}",
                    f"methodParts ({callable_v}) ({st.rt_expr}) = .ok none ({st.rt_expr})",
                ))
                st.hyps.append((
                    f"hnotFn{st.counter}",
                    f"isFunction ({callable_v}) ({st.rt_expr}) = .ok false ({st.rt_expr})",
                ))
                _fork_err(
                    st, st.pc, "hcallkw",
                    lambda ev, rt_err, _fn=callable_v, _s=self_or_null, _al=args_lean, _kw=kw, _rt=st.rt_expr: (
                        f"∀ ctx, om.call ctx ({_fn}) (withSelf ({_s}) {_al}) {_kw} ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                res = st.fresh_val("callkw")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hcallkw{st.counter}",
                    f"∀ ctx, om.call ctx ({callable_v}) (withSelf ({self_or_null}) {args_lean}) {kw} ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.hyps.append((
                    f"hpend{st.counter}",
                    f"{rt_new}.pendingExc = .null",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "IMPORT_NAME":
                if len(st.stack) < 2:
                    break
                fromlist = st.stack.pop()
                level = st.stack.pop()
                nm_idx = arg >> 2
                nm = co.co_names[nm_idx] if nm_idx < len(co.co_names) else f"mod_{nm_idx}"
                if arg & 2:
                    _fork_err(
                        st, st.pc, "himp",
                        lambda ev, rt_err, _nm=nm, _fl=fromlist, _lv=level, _rt=st.rt_expr: (
                            f"∀ ctx (fr : Frame), om.importName ctx fr {lean_str(_nm)} ({_fl}) ({_lv}) ({_rt}) = .error (.exc {ev}) {rt_err}"
                        ),
                    )
                mod = st.fresh_val("mod")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"himp{st.counter}",
                    f"∀ ctx (fr : Frame), om.importName ctx fr {lean_str(nm)} ({fromlist}) ({level}) ({st.rt_expr}) = .ok {mod} {rt_new}",
                ))
                st.stack.append(mod)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "IMPORT_FROM":
                if not st.stack:
                    break
                mod = st.stack[-1]
                nm = co.co_names[arg] if arg < len(co.co_names) else f"attr_{arg}"
                st.hyps.append((
                    f"hnotlazy{st.counter}",
                    f"(om.isLazyImport ({mod}) : RM Bool) ({st.rt_expr}) = .ok false ({st.rt_expr})",
                ))
                v = st.fresh_val("impv")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"himpfrom{st.counter}",
                    f"∀ ctx, om.importFrom ctx ({mod}) {lean_str(nm)} ({st.rt_expr}) = .ok {v} {rt_new}",
                ))
                st.stack.append(v)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "COPY_FREE_VARS":
                if arg != 1:
                    break
                fn_v = st.fresh_func()
                c0 = st.fresh_val("cf")
                slot = len(co.co_varnames) + len(co.co_cellvars) + len(co.co_freevars) - 1
                st.hyps.append((f"hfn{st.counter}", f"getFunc f.funcobj ({st.rt_expr}) = .ok {fn_v} ({st.rt_expr})"))
                st.hyps.append((f"hcl{st.counter}", f"(tupleItems {fn_v}.closure : RM (Array Val)) ({st.rt_expr}) = .ok #[{c0}] ({st.rt_expr})"))
                st.hyps.append((f"hfsz{slot}_{st.counter}", f"{slot} < f.fast.size"))
                st.fast[slot] = c0
                st.stored_fast_slots.add(slot)
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DELETE_FAST":
                v = st.read_fast(arg)
                st.hyps.append((f"hnn{st.counter}", f"(({v} : Val) == Val.null) = false"))
                st.hyps.append((f"hfsz{arg}_{st.counter}", f"{arg} < f.fast.size"))
                st.fast[arg] = ".null"
                st.stored_fast_slots.add(arg)
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DELETE_DEREF":
                st.fast.pop(arg, None)
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DELETE_SUBSCR":
                if len(st.stack) < 2:
                    break
                sub = st.stack.pop()
                cont = st.stack.pop()
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hdelsub{st.counter}",
                    f"∀ ctx, om.delItem ctx ({cont}) ({sub}) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DELETE_ATTR":
                if not st.stack:
                    break
                owner = st.stack.pop()
                nm = co.co_names[arg] if arg < len(co.co_names) else f"attr_{arg}"
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hdelattr{st.counter}",
                    f"∀ ctx, om.delAttr ctx ({owner}) {lean_str(nm)} ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DELETE_GLOBAL":
                rt_new = st.fresh_rt()
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LIST_EXTEND":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                it = st.stack.pop()
                lst = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hlext{st.counter}",
                    f"∀ ctx, om.listExtend ctx ({lst}) ({it}) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DICT_UPDATE":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                upd = st.stack.pop()
                d_v = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hdupd{st.counter}",
                    f"∀ ctx, om.dictUpdate ctx ({d_v}) ({upd}) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "SET_UPDATE":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                it = st.stack.pop()
                s0 = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hsupd{st.counter}",
                    f"∀ ctx, om.setUpdate ctx ({s0}) ({it}) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "SET_ADD":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                item = st.stack.pop()
                s0 = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hexs{st.counter}",
                    f"(isExactSet ({s0}) : RM Bool) ({st.rt_expr}) = .ok true ({st.rt_expr})",
                ))
                st.hyps.append((
                    f"hsadd{st.counter}",
                    f"∀ ctx, (setAdd om ctx ({s0}) ({item}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "MAP_ADD":
                if arg < 1 or len(st.stack) < arg + 2:
                    break
                val_e = st.stack.pop()
                key_e = st.stack.pop()
                d_v = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hmadd{st.counter}",
                    f"∀ ctx, (dictSet om ctx ({d_v}) ({key_e}) ({val_e}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BUILD_CONST_KEY_MAP":
                if len(st.stack) < arg + 1:
                    break
                del st.stack[len(st.stack) - (arg + 1):]
                res = st.fresh_val("mp")
                rt_new = st.fresh_rt()
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BUILD_SET":
                if len(st.stack) < arg:
                    break
                vs = st.stack[len(st.stack) - arg:]
                del st.stack[len(st.stack) - arg:]
                sref = f"Val.ref ({st.rt_expr}).heap.size"
                rt_set = f"{{ ({st.rt_expr}) with heap := ({st.rt_expr}).heap.push (.set false #[]) }}"
                rt_new = st.fresh_rt()
                vs_lean = "[" + ", ".join(f"({x})" for x in vs) + "]" if vs else "([] : List Val)"
                st.hyps.append((f"hset{st.counter}", f"∀ e, (setAddAll e ({sref}) ({vs_lean}) : RM Unit) ({rt_set}) = .ok () {rt_new}"))
                st.stack.append(sref)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CALL_INTRINSIC_1":
                if not st.stack:
                    break
                v = st.stack.pop()
                res = st.fresh_val("intr")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hintr{st.counter}",
                    f"∀ ctx fr, om.intrinsic1 ctx fr {arg} ({v}) ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CALL_INTRINSIC_2":
                if len(st.stack) < 2:
                    break
                v1 = st.stack.pop()
                v2 = st.stack.pop()
                res = st.fresh_val("intr")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hintr2_{st.counter}",
                    f"∀ ctx fr, om.intrinsic2 ctx fr {arg} ({v2}) ({v1}) ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_SLICE":
                if len(st.stack) < 4:
                    break
                stop_v = st.stack.pop()
                start_v = st.stack.pop()
                cont = st.stack.pop()
                val_v = st.stack.pop()
                rt_alloc = f"{{ {st.rt_expr} with heap := ({st.rt_expr}).heap.push (.slice ({start_v}) ({stop_v}) .none) }}"
                slice_ref = f".ref ({st.rt_expr}).heap.size"
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hsslice{st.counter}",
                    f"∀ ctx, om.setItem ctx ({cont}) ({slice_ref}) ({val_v}) ({rt_alloc}) = .ok () {rt_new}",
                ))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_BUILD_CLASS":
                res = st.fresh_val("bc")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hbc{st.counter}",
                    f"∀ ctx, optItemOf om ctx f.builtins \"__build_class__\" ({st.rt_expr}) = .ok (some {res}) {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "FORMAT_WITH_SPEC":
                if len(st.stack) < 2:
                    break
                spec_v = st.stack.pop()
                val_v = st.stack.pop()
                res = st.fresh_val("fmt")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hfmt{st.counter}",
                    f"∀ ctx, om.format ctx ({val_v}) ({spec_v}) ({st.rt_expr}) = .ok {res} {rt_new}",
                ))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "UNARY_POSITIVE":
                if not st.stack:
                    break
                v = st.stack.pop()
                res = st.fresh_val("pos")
                rt_new = st.fresh_rt()
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_SUPER_ATTR":
                if len(st.stack) < 3:
                    break
                self_v = st.stack.pop()
                cls_v = st.stack.pop()
                global_super = st.stack.pop()
                nm_idx = arg >> 2
                nm = co.co_names[nm_idx] if nm_idx < len(co.co_names) else f"super_{nm_idx}"
                args_expr = (
                    f"[{cls_v}, {self_v}]"
                    if (arg & 2)
                    else f'(if ({arg} &&& 2 != 0) || ({global_super} == .cls "super") then [{cls_v}, {self_v}] else [])'
                )
                sup = st.fresh_val("sup")
                rt_sup = st.fresh_rt()
                st.hyps.append((
                    f"hsup{st.counter}",
                    f"∀ ctx, om.call ctx ({global_super}) {args_expr} [] ({st.rt_expr}) = .ok {sup} {rt_sup}",
                ))
                attr = st.fresh_val("sa")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hsuper{st.counter}",
                    f"∀ ctx, om.getAttr ctx ({sup}) {lean_str(nm)} ({rt_sup}) = .ok {attr} {rt_new}",
                ))
                st.stack.append(attr)
                if arg & 1:
                    st.stack.append(".null")
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "UNPACK_EX":
                break
            elif op_name == "MATCH_MAPPING":
                if not st.stack:
                    break
                subj = st.stack[-1]
                b = st.fresh_bool("ismap")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hmap{st.counter}",
                    f"(om.isMapping ({subj}) : RM Bool) ({st.rt_expr}) = .ok {b} {rt_new}",
                ))
                st.stack.append(f".bool {b}")
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "RETURN_GENERATOR":
                fn = st.fresh_func("fnobj")
                st.hyps.append((
                    f"hfunc{st.counter}",
                    f"getFunc f.funcobj ({st.rt_expr}) = .ok {fn} ({st.rt_expr})",
                ))
                stk_lean = "[" + ", ".join(reversed(st.stack)) + "]"
                fast_expr = "f.fast"
                for k in sorted(st.stored_fast_slots):
                    if k in st.fast:
                        fast_expr = f"({fast_expr}).setIfInBounds {k} ({st.fast[k]})"
                fast_upd = f", fast := {fast_expr}" if fast_expr != "f.fast" else ""
                completed.append(PathSpec(
                    kind="gen",
                    steps=st.steps + 2,
                    ret_expr=f".ref ({st.rt_expr}).heap.size",
                    final_rt=(
                        f"returnGenRt P (__CODE_APP__) {{ f with instrPtr := {st.pc}{fast_upd} }} "
                        f"{stk_lean} [entryFrame] {fn} ({st.rt_expr})"
                    ),
                    err_pc=None,
                    val_vars=list(st.val_vars),
                    bool_vars=list(st.bool_vars),
                    rt_vars=list(st.rt_vars),
                    initial_fast_reads=dict(st.initial_fast_reads),
                    hyps=list(st.hyps),
                    str_vars=list(st.str_vars),
                    kw_vars=list(st.kw_vars),
                    func_vars=list(st.func_vars),
                ))
                break
            elif op_name == "YIELD_VALUE":
                if not st.stack:
                    break
                yv = st.stack.pop()
                # Fork a yield-return path and continue resume path
                if len(completed) < max_paths:
                    completed.append(PathSpec(
                        kind="ok",
                        steps=st.steps + 1,
                        ret_expr=yv,
                        final_rt=st.rt_expr,
                        err_pc=None,
                        val_vars=list(st.val_vars),
                        bool_vars=list(st.bool_vars),
                        rt_vars=list(st.rt_vars),
                        initial_fast_reads=dict(st.initial_fast_reads),
                        hyps=list(st.hyps),
                        str_vars=list(st.str_vars),
                        kw_vars=list(st.kw_vars),
                        func_vars=list(st.func_vars),
                    ))
                res = st.fresh_val("sent")
                st.stack.append(res)
                st.steps += 1
                st.pc = next_pc
            elif op_name in ("GET_YIELD_FROM_ITER", "GET_AWAITABLE", "GET_AITER", "GET_ANEXT"):
                if not st.stack:
                    break
                v = st.stack.pop()
                res = st.fresh_val("gen")
                rt_new = st.fresh_rt()
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "SEND":
                if len(st.stack) < 2:
                    break
                st.stack.pop()
                res = st.fresh_val("send")
                rt_new = st.fresh_rt()
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc + arg
            elif op_name == "END_SEND":
                if len(st.stack) >= 2:
                    top = st.stack.pop()
                    st.stack.pop()
                    st.stack.append(top)
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CLEANUP_THROW":
                if len(st.stack) >= 3:
                    top = st.stack.pop()
                    st.stack.pop()
                    st.stack.pop()
                    st.stack.append(top)
                st.steps += 1
                st.pc = next_pc
            elif op_name == "END_ASYNC_FOR":
                if len(st.stack) >= 2:
                    st.stack.pop()
                    st.stack.pop()
                st.steps += 1
                st.pc = next_pc
            elif op_name == "GET_ITER":
                if not st.stack:
                    break
                obj = st.stack.pop()
                _fork_err(
                    st, st.pc, "hiter",
                    lambda ev, rt_err, _o=obj, _rt=st.rt_expr: (
                        f"∀ e c, (getIterStack e c ({_o}) : RM (List Val)) ({_rt}) = .error (.exc {ev}) {rt_err}"
                    ),
                )
                it = st.fresh_val("it")
                idx = st.fresh_val("idx")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hiter{st.counter}",
                    f"∀ e c, (getIterStack e c ({obj}) : RM (List Val)) ({st.rt_expr}) = .ok [{it}, {idx}] {rt_new}",
                ))
                st.stack.append(it)
                st.stack.append(idx)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "FOR_ITER":
                if len(st.stack) < 2:
                    break
                idx = st.stack[-1]
                it = st.stack[-2]
                visits = st.loop_visits.get(st.pc, 0)
                st.steps += 1
                if visits < 1 and len(worklist) + len(completed) + 1 < max_paths:
                    # Fork 1-step iteration path
                    st_step = st.clone()
                    st_step.loop_visits[st.pc] = visits + 1
                    item = st_step.fresh_val("item")
                    idx_new = st_step.fresh_val("idx")
                    rt_step = st_step.fresh_rt()
                    st_step.hyps.append((
                        f"hnext{st_step.counter}",
                        f"∀ e, (virtualNext e ({it}) ({idx}) : RM (Option (Val × Val))) ({st_step.rt_expr}) = .ok (some ({item}, {idx_new})) {rt_step}",
                    ))
                    st_step.stack[-1] = idx_new
                    st_step.stack.append(item)
                    st_step.rt_expr = rt_step
                    st_step.pc = next_pc
                    worklist.append(st_step)
                # Continue exhausted path (skips END_FOR directly to POP_ITER, keeping stack)
                rt_ex = st.fresh_rt()
                st.hyps.append((
                    f"hnext_end{st.counter}",
                    f"∀ e, (virtualNext e ({it}) ({idx}) : RM (Option (Val × Val))) ({st.rt_expr}) = .ok none {rt_ex}",
                ))
                st.rt_expr = rt_ex
                st.pc = next_pc + arg + 1
            elif op_name == "END_FOR":
                if not st.stack:
                    break
                st.stack.pop()
                st.steps += 1
                st.pc = next_pc
            elif op_name == "POP_ITER":
                if len(st.stack) < 2:
                    break
                st.stack.pop()
                st.stack.pop()
                st.steps += 1
                st.pc = next_pc
            elif op_name in ("JUMP_BACKWARD", "JUMP_BACKWARD_NO_INTERRUPT"):
                visits = st.loop_visits.get(st.pc, 0)
                if visits >= 1:
                    break
                if op_name == "JUMP_BACKWARD" and st.rt_expr != "rt":
                    st.hyps.append((f"hpend{st.counter}", f"({st.rt_expr}).pendingExc = .null"))
                st.loop_visits[st.pc] = visits + 1
                st.steps += 1
                st.pc = next_pc - arg
            elif op_name == "PUSH_EXC_INFO":
                if not st.stack:
                    break
                exc = st.stack.pop()
                prev_exc_expr = f"pushExcVal ({st.rt_expr})"
                st.rt_expr = f"setExcInfoVal ({exc}) ({st.rt_expr})"
                st.stack.append(prev_exc_expr)
                st.stack.append(exc)
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CHECK_EXC_MATCH":
                if len(st.stack) < 2:
                    break
                typ = st.stack.pop()
                exc = st.stack[-1]
                rt_v = st.fresh_rt()
                b = st.fresh_bool("excm")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hvalexc{st.counter}",
                    f"checkExceptTypeValid ({typ}) ({st.rt_expr}) = .ok () {rt_v}",
                ))
                st.hyps.append((
                    f"hexcm{st.counter}",
                    f"givenMatches ({exc}) 8 ({typ}) ({rt_v}) = .ok {b} {rt_new}",
                ))
                st.stack.append(f".bool {b}")
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "POP_EXCEPT":
                if not st.stack:
                    break
                prev_exc = st.stack.pop()
                st.rt_expr = f"setExcInfoVal (popExcVal ({prev_exc})) ({st.rt_expr})"
                st.steps += 1
                st.pc = next_pc
            elif op_name == "RERAISE":
                if arg == 0:
                    if not st.stack:
                        break
                    ev = st.stack.pop()
                    handler = _find_exc_handler(exc_entries, st.pc)
                    if handler is not None:
                        target, depth, lasti = handler
                        st.stack = st.stack[:depth]
                        if lasti:
                            st.stack.append(f"Val.tagged {st.pc}")
                        st.stack.append(ev)
                        st.pc = target
                        st.steps += 1
                    else:
                        completed.append(PathSpec(
                            kind="unwind",
                            steps=st.steps + 1,
                            ret_expr=ev,
                            final_rt=st.rt_expr,
                            err_pc=None,
                            val_vars=st.val_vars,
                            bool_vars=st.bool_vars,
                            rt_vars=st.rt_vars,
                            initial_fast_reads=st.initial_fast_reads,
                            hyps=st.hyps,
                            str_vars=st.str_vars,
                            kw_vars=st.kw_vars,
                    func_vars=st.func_vars,
                        ))
                        break
                elif arg == 1:
                    if len(st.stack) < 2:
                        break
                    ev = st.stack.pop()
                    lasti_v = st.stack[-1]
                    handler = _find_exc_handler(exc_entries, st.pc)
                    if handler is not None:
                        target, depth, lasti = handler
                        st.stack = st.stack[:depth]
                        if lasti:
                            st.stack.append(lasti_v)
                        st.stack.append(ev)
                        st.pc = target
                        st.steps += 1
                    else:
                        completed.append(PathSpec(
                            kind="unwind",
                            steps=st.steps + 1,
                            ret_expr=ev,
                            final_rt=st.rt_expr,
                            err_pc=None,
                            val_vars=st.val_vars,
                            bool_vars=st.bool_vars,
                            rt_vars=st.rt_vars,
                            initial_fast_reads=st.initial_fast_reads,
                            hyps=st.hyps,
                            str_vars=st.str_vars,
                            kw_vars=st.kw_vars,
                    func_vars=st.func_vars,
                        ))
                        break
                else:
                    break
            elif op_name == "RETURN_VALUE":
                if not st.stack:
                    break
                ret_v = st.stack.pop()
                completed.append(PathSpec(
                    kind="ok",
                    steps=st.steps + 2,  # RETURN_VALUE + INTERPRETER_EXIT
                    ret_expr=ret_v,
                    final_rt=st.rt_expr,
                    err_pc=None,
                    val_vars=st.val_vars,
                    bool_vars=st.bool_vars,
                    rt_vars=st.rt_vars,
                    initial_fast_reads=st.initial_fast_reads,
                    hyps=st.hyps,
                    str_vars=st.str_vars,
                    kw_vars=st.kw_vars,
                    func_vars=st.func_vars,
                ))
                break
            elif op_name == "RAISE_VARARGS" and arg in (0, 1, 2):
                if len(st.stack) < arg:
                    break
                cause_v = st.stack.pop() if arg == 2 else "Val.null"
                exc_v = st.stack.pop() if arg >= 1 else "Val.null"
                ev = st.fresh_val("ev")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hraise{st.counter}",
                    f"∀ ctx, doRaise om ctx ({exc_v}) ({cause_v}) ({st.rt_expr}) = .error (.exc {ev}) {rt_new}",
                ))
                handler = _find_exc_handler(exc_entries, st.pc)
                if handler is not None:
                    target, depth, lasti = handler
                    st.stack = st.stack[:depth]
                    if lasti:
                        st.stack.append(f"Val.tagged {st.pc}")
                    st.stack.append(ev)
                    st.rt_expr = f"tracebackHere P {{ f with instrPtr := {st.pc} }} ({ev}) ({rt_new})"
                    st.pc = target
                    st.steps += 1
                else:
                    completed.append(PathSpec(
                        kind="err",
                        steps=st.steps + 1,
                        ret_expr=ev,
                        final_rt=rt_new,
                        err_pc=st.pc,
                        val_vars=st.val_vars,
                        bool_vars=st.bool_vars,
                        rt_vars=st.rt_vars,
                        initial_fast_reads=st.initial_fast_reads,
                        hyps=st.hyps,
                        str_vars=st.str_vars,
                        kw_vars=st.kw_vars,
                    func_vars=st.func_vars,
                    ))
                    break
            else:
                break

    return completed


def render_path_prop(
    code_def: str,
    heap_params: List[str],
    p: PathSpec,
    trampoline: str = "WPDemo.trampolineCode",
) -> str:
    binders = ["(P : Program)", "(om : ObjModel)", "(f : Frame)", "(rt : Rt)"]
    if p.rt_vars:
        binders.append(f"({' '.join(p.rt_vars)} : Rt)")
    all_vals = list(heap_params) + p.val_vars
    if all_vals:
        binders.append(f"({' '.join(all_vals)} : Val)")
    if p.bool_vars:
        binders.append(f"({' '.join(p.bool_vars)} : Bool)")
    if p.str_vars:
        binders.append(f"({' '.join(p.str_vars)} : String)")
    if p.kw_vars:
        binders.append(f"({' '.join(p.kw_vars)} : List String)")
    if p.func_vars:
        binders.append(f"({' '.join(p.func_vars)} : FuncObj)")

    code_app = code_def + "".join(f" {hp}" for hp in heap_params)
    hyps = [
        f"P[0]? = some {trampoline}",
        f"P[f.code]? = some ({code_app})",
        "f.instrPtr = 0",
        "f.stack = []",
        "f.owner = .thread",
        "0 < rt.pyRecursionRemaining",
        "rt.pendingExc = .null",
    ]
    for idx in sorted(p.initial_fast_reads.keys()):
        v = p.initial_fast_reads[idx]
        hyps.append(f"f.fast[{idx}]? = some {v}")
    for _, hty in p.hyps:
        hyps.append(f"({hty})")

    if p.kind == "ok":
        concl = (
            f"∀ fuel : Nat, evalFrame P om (fuel + {p.steps}) f none rt = "
            f".ok ({p.ret_expr}) {{ {p.final_rt} with pyRecursionRemaining := ({p.final_rt}).pyRecursionRemaining + 1 }}"
        )
    elif p.kind == "gen":
        final_rt_sub = p.final_rt.replace("__CODE_APP__", code_app)
        concl = (
            f"∀ fuel : Nat, evalFrame P om (fuel + {p.steps}) f none rt = "
            f".ok ({p.ret_expr}) ({final_rt_sub})"
        )
    elif p.kind == "unwind":
        concl = (
            f"∀ fuel : Nat, evalFrame P om (fuel + {p.steps}) f none rt = "
            f".error (.exc ({p.ret_expr})) {{ {p.final_rt} with pyRecursionRemaining := ({p.final_rt}).pyRecursionRemaining + 1 }}"
        )
    else:
        concl = (
            f"∀ fuel : Nat, evalFrame P om (fuel + {p.steps}) f none rt = "
            f".error (.exc ({p.ret_expr})) (excFinalRt P {{ f with instrPtr := {p.err_pc} }} ({p.ret_expr}) ({p.final_rt}))"
        )

    return "∀ " + " ".join(binders) + ",\n    " + " →\n    ".join(hyps) + " →\n    " + concl


def validate_paths_for_review(paths: List[PathSpec]) -> Optional[str]:
    """Reject specs that assume every effectful callee succeeds without any failure path."""
    if not paths:
        return "empty path list"
    has_effect = any(
        any(h[0].startswith(("hg", "hattr", "hsattr", "hsg", "hbin", "hcmp", "hcont", "hssub", "htb", "hneg", "hinv", "hcall")) for h in p.hyps)
        for p in paths
    )
    has_err_path = any(
        p.kind in ("err", "unwind") or any(".error (.exc" in h[1] for h in p.hyps)
        for p in paths
    )
    if has_effect and not has_err_path:
        return "hollow: effectful callee(s) assumed to succeed with no failure path"
    return None


def compact_paths(paths: List[PathSpec], max_paths: int = 3, max_tot_hyps: int = 45) -> List[PathSpec]:
    """Keep all paths if compact; otherwise keep shortest err + ok seed plus shortest paths within budgets."""
    if len(paths) <= max_paths and sum(len(p.hyps) for p in paths) <= max_tot_hyps:
        return paths
    ok_ps = sorted((p for p in paths if p.kind == "ok"), key=lambda p: (len(p.hyps), p.steps))
    err_ps = sorted((p for p in paths if p.kind in ("err", "unwind")), key=lambda p: (len(p.hyps), p.steps))
    picked: List[PathSpec] = []
    used_ids: set = set()
    if err_ps:
        picked.append(err_ps[0])
        used_ids.add(id(err_ps[0]))
    if ok_ps:
        picked.append(ok_ps[0])
        used_ids.add(id(ok_ps[0]))
    for p in sorted(paths, key=lambda p: (len(p.hyps), p.steps)):
        if len(picked) >= max_paths:
            break
        if id(p) in used_ids:
            continue
        if sum(len(x.hyps) for x in picked) + len(p.hyps) <= max_tot_hyps:
            picked.append(p)
            used_ids.add(id(p))
    if not picked or validate_paths_for_review(picked) is not None:
        return paths
    return picked


def compact_paths_v4(
    paths: List[PathSpec],
    max_paths: int = 2,
    max_tot_hyps: int = 30,
    max_path_steps: int = 999,
) -> List[PathSpec]:
    """Lean-fast compaction: keep 1 shortest err/unwind + 1 shortest ok (or single shortest path when bloated)."""
    if not paths:
        return paths
    gen_ps = sorted((p for p in paths if p.kind == "gen"), key=lambda p: (len(p.hyps), p.steps))
    ok_ps = sorted((p for p in paths if p.kind == "ok"), key=lambda p: (len(p.hyps), p.steps))
    err_ps = sorted((p for p in paths if p.kind in ("err", "unwind")), key=lambda p: (len(p.hyps), p.steps))
    picked: List[PathSpec] = []
    used_ids: set = set()
    if gen_ps:
        picked.append(gen_ps[0])
        used_ids.add(id(gen_ps[0]))
    if err_ps and len(picked) < max_paths:
        picked.append(err_ps[0])
        used_ids.add(id(err_ps[0]))
    if ok_ps and len(picked) < max_paths:
        picked.append(ok_ps[0])
        used_ids.add(id(ok_ps[0]))
    for p in sorted(paths, key=lambda p: (len(p.hyps), p.steps)):
        if len(picked) >= max_paths:
            break
        if id(p) in used_ids:
            continue
        if sum(len(x.hyps) for x in picked) + len(p.hyps) <= max_tot_hyps:
            picked.append(p)
            used_ids.add(id(p))
    if len(picked) > 1 and (
        sum(len(p.hyps) for p in picked) > max_tot_hyps
        or any(p.steps > max_path_steps for p in picked)
    ):
        cand = [sorted(paths, key=lambda p: (len(p.hyps), p.steps))[0]]
        if validate_paths_for_review(cand) is None:
            return cand
    if not picked or validate_paths_for_review(picked) is not None:
        # Fallback: drop pure/ok extras if an effectful path lacks err
        if err_ps and ok_ps:
            return [err_ps[0], ok_ps[0]]
        if err_ps:
            return [err_ps[0]]
        return paths[:max_paths]
    return picked


def render_wp_spec_and_proof(
    spec_name: str,
    thm_name: str,
    code_def: str,
    heap_params: List[str],
    paths: List[PathSpec],
    trampoline: str = "WPDemo.trampolineCode",
    tactic: str = "bytecode_wp",
) -> str:
    reason = validate_paths_for_review(paths)
    if reason is not None:
        raise ValueError(f"{spec_name}: {reason} (supply concrete domain bridge or failure paths)")
    props = [render_path_prop(code_def, heap_params, p, trampoline=trampoline) for p in paths]
    if len(props) == 1:
        spec = f"def {spec_name} : Prop :=\n  {props[0]}\n"
        proof = (
            f"theorem {thm_name} : {spec_name} := by\n"
            f"  unfold {spec_name}\n"
            f"  intros\n"
            f"  {tactic}\n"
        )
    else:
        joined = " ∧\n  ".join(f"({pr})" for pr in props)
        spec = f"def {spec_name} : Prop :=\n  {joined}\n"
        subproofs = ",\n   ".join(f"by intros; {tactic}" for _ in props)
        proof = (
            f"theorem {thm_name} : {spec_name} := by\n"
            f"  unfold {spec_name}\n"
            f"  exact ⟨{subproofs}⟩\n"
        )
    return spec + "\n" + proof
