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
    "RESUME", "NOT_TAKEN", "NOP", "PUSH_NULL",
    "LOAD_SMALL_INT", "LOAD_CONST", "LOAD_COMMON_CONSTANT",
    "LOAD_FAST", "LOAD_FAST_BORROW",
    "LOAD_FAST_LOAD_FAST", "LOAD_FAST_BORROW_LOAD_FAST_BORROW",
    "STORE_FAST", "STORE_FAST_STORE_FAST",
    "POP_TOP", "COPY", "SWAP",
    "IS_OP", "UNARY_NOT",
    "BUILD_TUPLE", "BUILD_LIST", "BUILD_SLICE",
    "JUMP_FORWARD",
    "POP_JUMP_IF_FALSE", "POP_JUMP_IF_TRUE",
    "POP_JUMP_IF_NONE", "POP_JUMP_IF_NOT_NONE",
    "RETURN_VALUE",
}

EFFECT_OPS = {
    "LOAD_GLOBAL", "LOAD_ATTR", "STORE_ATTR", "STORE_GLOBAL",
    "BINARY_OP", "COMPARE_OP", "CONTAINS_OP", "STORE_SUBSCR",
    "TO_BOOL", "UNARY_NEGATIVE", "UNARY_INVERT",
    "CALL", "CALL_KW",
    "UNPACK_SEQUENCE", "BUILD_MAP", "BUILD_SET",
    "IMPORT_NAME", "IMPORT_FROM",
    "RAISE_VARARGS",
}

SUPPORTED_OPS = PURE_OPS | EFFECT_OPS | {"CACHE"}

COMMON_CONSTANTS = {
    0: '.cls "AssertionError"',
    1: '.cls "NotImplementedError"',
    2: '.cls "tuple"',
    3: '.cls "all"',
    4: '.cls "any"',
    5: '.cls "list"',
    6: '.cls "set"',
}


def instr_size(op_num: int, op_name: str) -> int:
    c = dis._inline_cache_entries
    return 1 + c.get(op_name, 0)


def decode_code(co: types.CodeType, op_by_num: dict) -> List[Tuple[int, str, int, int]]:
    """Return list of (pc, op_name, arg, size) for all non-CACHE instructions indexed by pc."""
    raw = co.co_code
    out = {}
    pc = 0
    n_words = len(raw) // 2
    while pc < n_words:
        op_num = raw[2 * pc]
        arg = raw[2 * pc + 1]
        op_name = op_by_num.get(op_num, f"UNKNOWN_{op_num}")
        sz = instr_size(op_num, op_name)
        out[pc] = (op_name, arg, sz)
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


def is_phase1_eligible(co: types.CodeType, op_by_num: dict) -> Tuple[bool, str]:
    """Check whether `co` is eligible for Phase 1 zero-token WP generation."""
    if co.co_cellvars or co.co_freevars:
        return False, "has cellvars/freevars"
    # Generator / coroutine / asyncgen flags
    if co.co_flags & (0x20 | 0x80 | 0x100 | 0x200):
        return False, "generator/coroutine"
    instrs = decode_code(co, op_by_num)
    for pc, (op_name, arg, sz) in instrs.items():
        if op_name not in SUPPORTED_OPS:
            return False, f"unsupported opcode {op_name}"
        if op_name == "RAISE_VARARGS" and arg != 1:
            return False, f"RAISE_VARARGS arg={arg}"
        if op_name == "BUILD_SLICE" and arg not in (2, 3):
            return False, f"BUILD_SLICE arg={arg}"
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
    hyps: List[Tuple[str, str]] = field(default_factory=list)
    initial_fast_reads: Dict[int, str] = field(default_factory=dict)
    stored_fast_slots: set = field(default_factory=set)
    counter: int = 0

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
            hyps=list(self.hyps),
            initial_fast_reads=dict(self.initial_fast_reads),
            stored_fast_slots=set(self.stored_fast_slots),
            counter=self.counter,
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


def explore_paths(
    co: types.CodeType,
    op_by_num: dict,
    heap_consts: Dict[int, str],
    max_paths: int = 6,
    max_steps: int = 120,
) -> List[PathSpec]:
    """Symbolically execute `co` along straight-line / bounded-branch paths."""
    instrs = decode_code(co, op_by_num)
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

    while worklist and len(completed) < max_paths:
        st = worklist.pop(0)
        while st.steps < max_steps:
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
                    arr = "[" + ", ".join(vs) + "].toArray"
                    st.stack.append(f".ref ({st.rt_expr}).heap.size")
                    st.rt_expr = f"{{ {st.rt_expr} with heap := ({st.rt_expr}).heap.push (.tuple {arr}) }}"
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BUILD_LIST":
                if len(st.stack) < arg:
                    break
                vs = st.stack[len(st.stack) - arg:]
                del st.stack[len(st.stack) - arg:]
                arr = "[" + ", ".join(vs) + "].toArray"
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
                st.rt_expr = f"{{ {st.rt_expr} with heap := ({st.rt_expr}).heap.push (.slice {s0} {s1} {s2}) }}"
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
                        bexpr = top[len(".bool "):]
                        if len(worklist) + len(completed) + 2 <= max_paths:
                            st_t = st.clone()
                            st_t.hyps.append((f"hbr{st_t.counter}", f"({bexpr}) = true"))
                            st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else next_pc
                            worklist.append(st_t)

                            st_f = st.clone()
                            st_f.hyps.append((f"hbr{st_f.counter}", f"({bexpr}) = false"))
                            st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else next_pc
                            worklist.append(st_f)
                    break
            elif op_name in ("POP_JUMP_IF_NONE", "POP_JUMP_IF_NOT_NONE"):
                if not st.stack:
                    break
                top = st.stack.pop()
                st.steps += 1
                if top == ".none":
                    st.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NONE" else next_pc
                else:
                    if len(worklist) + len(completed) + 2 <= max_paths:
                        st_n = st.clone()
                        st_n.hyps.append((f"hnone{st_n.counter}", f"{top} = .none"))
                        st_n.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NONE" else next_pc
                        worklist.append(st_n)

                        st_nn = st.clone()
                        st_nn.hyps.append((f"hnn{st_nn.counter}", f"{top} ≠ .none"))
                        st_nn.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NOT_NONE" else next_pc
                        worklist.append(st_nn)
                    break
            elif op_name == "LOAD_GLOBAL":
                nm = co.co_names[arg >> 1]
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
                rt_new = st.fresh_rt()
                if arg & 1:
                    m = st.fresh_val("m")
                    s_val = st.fresh_val("self")
                    st.hyps.append((
                        f"hattr{st.counter}",
                        f"∀ ctx, om.getMethod ctx ({owner}) {lean_str(nm)} ({st.rt_expr}) = .ok ({m}, {s_val}) {rt_new}",
                    ))
                    st.stack.append(m)
                    st.stack.append(s_val)
                else:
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
                res = st.fresh_val("call")
                rt_new = st.fresh_rt()
                args_lean = "[" + ", ".join(args_list) + "]"
                st.hyps.append((
                    f"hnoMeth{st.counter}",
                    f"methodParts ({callable_v}) ({st.rt_expr}) = .ok none ({st.rt_expr})",
                ))
                st.hyps.append((
                    f"hnotFn{st.counter}",
                    f"isFunction ({callable_v}) ({st.rt_expr}) = .ok false ({st.rt_expr})",
                ))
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
                ))
                break
            elif op_name == "RAISE_VARARGS" and arg == 1:
                if not st.stack:
                    break
                exc_v = st.stack.pop()
                # Check if exceptiontable is empty (uncaught top-level)
                if len(co.co_exceptiontable) == 0:
                    ev = st.fresh_val("ev")
                    rt_new = st.fresh_rt()
                    st.hyps.append((
                        f"hraise{st.counter}",
                        f"∀ ctx, doRaise om ctx ({exc_v}) Val.null ({st.rt_expr}) = .error (.exc {ev}) {rt_new}",
                    ))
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
    has_err_path = any(p.kind == "err" for p in paths)
    if has_effect and not has_err_path:
        return "hollow: effectful callee(s) assumed to succeed with no failure path"
    return None


def render_wp_spec_and_proof(
    spec_name: str,
    thm_name: str,
    code_def: str,
    heap_params: List[str],
    paths: List[PathSpec],
    trampoline: str = "WPDemo.trampolineCode",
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
            f"  bytecode_wp\n"
        )
    else:
        joined = " ∧\n  ".join(f"({pr})" for pr in props)
        spec = f"def {spec_name} : Prop :=\n  {joined}\n"
        subproofs = ",\n   ".join("by intros; bytecode_wp" for _ in props)
        proof = (
            f"theorem {thm_name} : {spec_name} := by\n"
            f"  unfold {spec_name}\n"
            f"  exact ⟨{subproofs}⟩\n"
        )
    return spec + "\n" + proof
