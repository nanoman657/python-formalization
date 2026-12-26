#!/usr/bin/env python3
"""sweep_lib_ok.py — Resumable WarmLean LSP / `lean --stdin` parallel sweep using
`bytecode_wp_v5` (`WPExt3` + `WPTacticExt3`) with strict `--require-ok` normal-return
path enforcement.

Key fixes over `sweep_lib_v4.py`:
  1. `COMPARE_OP` with `arg & 16 != 0` emits `.bool b` (fixes 1,284 Wave1..18 + 185 Wave21
     `POP_JUMP_non_bool` failures where `bool(==)` etc. blocked branch exploration).
  2. `EXTENDED_ARG` advances `pc` with 0 extra steps (matches `stepInstr_dispatch_ext1`),
     and `condJumpNext` skips `NOT_TAKEN` with 0 extra steps.
  3. Supports `GET_LEN`, `UNPACK_EX`, `MATCH_KEYS`, `MATCH_SEQUENCE`, `DELETE_GLOBAL`,
     `DELETE_DEREF` matching `WPExt3Ops.lean`.
  4. Separates error-fork queue from normal-path queue so `_fork_err` never starves
     normal `RETURN_VALUE` paths.
  5. `--require-ok` strictly requires at least one concrete `kind == "ok"` normal-return
     path in the generated WP theorem; prefers shortest `.ok` path; NEVER falls back to
     `err_only`.
  6. `--emit-wave 22` writes `Wave22a.lean`, `Wave22b.lean`, ... (`<= 35` entries/file,
     `bytecode-wp-ok-<ident>` IDs) plus `Wave22All.lean` (never touches frozen files).
"""
from __future__ import annotations

import argparse
import ast
import collections
import csv
import dis
import hashlib
import heapq
import json
import os
import pathlib
import queue
import re
import shutil
import signal
import subprocess
import sys
import threading
import time
from dataclasses import dataclass, field
from typing import Any, Dict, List, Optional, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
METHODS_DIR = REPO_ROOT / "coverage" / "methods"
CPY_ROOT = pathlib.Path("/tmp/cpython-3.15.2-build/Python-3.15.2")
DEFAULT_OUT = pathlib.Path("/tmp/lib_ok_verified.jsonl")
DEFAULT_SUMMARY = pathlib.Path("/tmp/lib_ok_summary.json")

HERE = pathlib.Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import emit_wave  # type: ignore  # noqa: E402
import eval_shard  # type: ignore  # noqa: E402
import extract_code  # type: ignore  # noqa: E402
import gen_wp  # type: ignore  # noqa: E402

HDR = (
    "import PyLean.Registry\n"
    "import PyLean.Bytecode.WPDemo\n"
    "import PyLean.Bytecode.WPTacticExt3\n"
    "open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP\n"
    "set_option maxHeartbeats 400000\n"
    "set_option maxRecDepth 8192\n\n"
)

_FILE_CODE_CACHE: Dict[str, Tuple[Dict[Any, Any], Dict[str, List[Any]]]] = {}
_METHOD_LINES_CACHE: Optional[Dict[Tuple[str, str], Tuple[int, int]]] = None


def _get_method_lines() -> Dict[Tuple[str, str], Tuple[int, int]]:
    global _METHOD_LINES_CACHE
    if _METHOD_LINES_CACHE is None:
        mp: Dict[Tuple[str, str], Tuple[int, int]] = {}
        for p in sorted(METHODS_DIR.glob("Lib__*.tsv")):
            with p.open(newline="", encoding="utf-8") as f:
                for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"):
                    try:
                        mp.setdefault((r["file"], r["name"]), (int(r["line"]), int(r["endline"])))
                    except Exception:
                        pass
        _METHOD_LINES_CACHE = mp
    return _METHOD_LINES_CACHE


def get_code_obj(fl: str, nm: str, l1: int = 0, source: str = ""):
    if fl not in _FILE_CODE_CACHE:
        by_lno: Dict[Any, Any] = {}
        by_nm: Dict[str, List[Any]] = collections.defaultdict(list)
        fp = CPY_ROOT / fl
        if fp.exists():
            src = fp.read_text(encoding="utf-8", errors="ignore")
            try:
                tree = ast.parse(src, filename=fl)
                mco = compile(tree, fl, "exec")
                stack = [mco]
                while stack:
                    c = stack.pop()
                    by_lno.setdefault((c.co_firstlineno, c.co_name), c)
                    by_lno.setdefault(c.co_firstlineno, c)
                    by_nm[c.co_qualname].append(c)
                    by_nm[c.co_name].append(c)
                    for k in c.co_consts:
                        if isinstance(k, type(mco)):
                            stack.append(k)
            except Exception:
                pass
        _FILE_CODE_CACHE[fl] = (by_lno, by_nm)
    by_lno, by_nm = _FILE_CODE_CACHE[fl]
    short_nm = nm.split(".")[-1]
    if l1 <= 0 and ":" in source:
        m = re.match(r"(\d+)-(\d+)", source.split(":", 1)[1])
        if m:
            l1 = int(m.group(1))
    if l1 > 0:
        for d in (0, -1, 1, -2, 2, -3, 3, -4, 4, -5, 5):
            c = by_lno.get((l1 + d, short_nm))
            if c is not None:
                return c
        for d in (0, -1, 1, -2, 2, -3, 3):
            c = by_lno.get(l1 + d)
            if c is not None and c.co_name == short_nm:
                return c
    for key in (nm, short_nm):
        cs = by_nm.get(key)
        if cs:
            return cs[0]
    return None


@dataclass
class SymStateV5(gen_wp.SymState):
    int_vars: List[str] = field(default_factory=list)

    def clone(self) -> "SymStateV5":
        return SymStateV5(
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
            int_vars=list(self.int_vars),
        )

    def fresh_int(self, prefix: str = "ln") -> str:
        self.counter += 1
        name = f"{prefix}{self.counter}"
        self.int_vars.append(name)
        return name


@dataclass
class PathSpecV5(gen_wp.PathSpec):
    int_vars: List[str] = field(default_factory=list)


def _to_path_v5(kind: str, st: SymStateV5, steps: int, ret_expr: str, final_rt: str, err_pc: Optional[int]) -> PathSpecV5:
    return PathSpecV5(
        kind=kind,
        steps=steps,
        ret_expr=ret_expr,
        final_rt=final_rt,
        err_pc=err_pc,
        val_vars=list(st.val_vars),
        bool_vars=list(st.bool_vars),
        rt_vars=list(st.rt_vars),
        initial_fast_reads=dict(st.initial_fast_reads),
        hyps=list(st.hyps),
        str_vars=list(st.str_vars),
        kw_vars=list(st.kw_vars),
        func_vars=list(st.func_vars),
        int_vars=list(st.int_vars),
    )


def _eval_simple_bool(expr: str) -> Optional[bool]:
    m = re.fullmatch(
        r"\(+\s*\(?\s*if\s+(true|false)\s+then\s+1\s+else\s+0\s*\)?\s*\^\^\^\s*(\d+)\s*\)?\s*!=\s*0\s*\)+",
        expr,
    )
    if m:
        return ((1 if m.group(1) == "true" else 0) ^ int(m.group(2))) != 0
    m2 = re.fullmatch(r"!\(\s*(true|false)\s*\)", expr)
    if m2:
        return m2.group(1) == "false"
    return None


def _advance_not_taken(instrs: dict, pc: int) -> int:
    if pc in instrs and instrs[pc][0] == "NOT_TAKEN":
        return pc + instrs[pc][2]
    return pc


def explore_paths_v5(
    co,
    op_by_num: Dict[int, str],
    heap_consts: Dict[int, str],
    *,
    max_ok_paths: int = 2,
    max_err_paths: int = 2,
    max_steps: int = 400,
    max_expansions: int = 256,
) -> List[PathSpecV5]:
    """Explore shortest concrete `.ok` normal-return path(s) without error-fork starvation,
    plus shortest `.error` / `unwind` path(s) for non-hollowness."""
    instrs = gen_wp.decode_code(co, op_by_num)
    exc_entries = gen_wp._parse_exc_table(co)
    consts_lean = [
        heap_consts[i] if i in heap_consts else gen_wp.lean_val(c)
        for i, c in enumerate(co.co_consts)
    ]

    init = SymStateV5(
        pc=0,
        steps=0,
        stack=[],
        fast={},
        rt_expr="{ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }",
    )
    seq = 0
    # Priority queue for normal-return exploration: shortest (hyps, steps) first!
    ok_heap: List[Tuple[int, int, int, SymStateV5]] = [(0, 0, seq, init)]
    err_queue: List[SymStateV5] = []
    ok_completed: List[PathSpecV5] = []
    err_completed: List[PathSpecV5] = []

    def _push_ok(st_next: SymStateV5) -> None:
        nonlocal seq
        seq += 1
        heapq.heappush(ok_heap, (len(st_next.hyps), st_next.steps, seq, st_next))

    def _fork_err(st: SymStateV5, err_pc: int, hname: str, err_rhs_fn) -> None:
        if st.forked_err or len(err_completed) + len(err_queue) >= max_err_paths:
            return
        st.forked_err = True
        st_e = st.clone()
        ev = st_e.fresh_val("ev")
        rt_err = st_e.fresh_rt()
        st_e.hyps.append((f"{hname}_err{st_e.counter}", err_rhs_fn(ev, rt_err)))
        st_e.rt_expr = rt_err
        sz = instrs[err_pc][2] if err_pc in instrs else 1
        handler = gen_wp._find_exc_handler(exc_entries, err_pc + sz - 1)
        if handler is not None:
            target, depth, lasti = handler
            st_e.rt_expr = f"tracebackHere P {{ f with instrPtr := {err_pc} }} ({ev}) ({rt_err})"
            st_e.stack = st_e.stack[:depth]
            if lasti:
                st_e.stack.append(f"Val.tagged {err_pc}")
            st_e.stack.append(ev)
            st_e.pc = target
            st_e.steps += 1
            err_queue.append(st_e)
        else:
            err_completed.append(_to_path_v5("err", st_e, st_e.steps + 1, ev, rt_err, err_pc))

    def _run_one(st: SymStateV5, is_err_lane: bool) -> None:
        while st.steps < max_steps:
            if len(st.rt_expr) > 16384 or sum(len(x) for x in st.stack) > 65536:
                break
            if st.pc not in instrs:
                break
            op_name, arg, sz = instrs[st.pc]
            next_pc = st.pc + sz

            if op_name == "EXTENDED_ARG":
                # Fused into next instruction in Exec.lean:stepInstr (0 extra runLoop steps).
                st.pc = next_pc
            elif op_name in ("RESUME", "NOT_TAKEN", "NOP"):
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
                if arg not in gen_wp.COMMON_CONSTANTS:
                    break
                st.stack.append(gen_wp.COMMON_CONSTANTS[arg])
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
                st.stack.append(st.read_fast(arg >> 4))
                st.stack.append(st.read_fast(arg & 15))
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_FAST":
                if not st.stack:
                    break
                st.fast[arg] = st.stack.pop()
                st.stored_fast_slots.add(arg)
                st.hyps.append((f"hfsz{arg}_{st.counter}", f"{arg} < f.fast.size"))
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_FAST_LOAD_FAST":
                if not st.stack:
                    break
                st.fast[arg >> 4] = st.stack.pop()
                st.stored_fast_slots.add(arg >> 4)
                st.hyps.append((f"hfsz{arg >> 4}_{st.counter}", f"{arg >> 4} < f.fast.size"))
                st.stack.append(st.read_fast(arg & 15))
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_FAST_STORE_FAST":
                if len(st.stack) < 2:
                    break
                st.fast[arg >> 4] = st.stack.pop()
                st.fast[arg & 15] = st.stack.pop()
                st.stored_fast_slots.add(arg >> 4)
                st.stored_fast_slots.add(arg & 15)
                st.hyps.append((f"hfsz{arg >> 4}_{st.counter}", f"{arg >> 4} < f.fast.size"))
                st.hyps.append((f"hfsz{arg & 15}_{st.counter}", f"{arg & 15} < f.fast.size"))
                st.steps += 1
                st.pc = next_pc
            elif op_name == "MAKE_CELL":
                v = st.read_fast(arg)
                cell_ref = f"Val.ref ({st.rt_expr}).heap.size"
                push_expr = f"{{ ({st.rt_expr}) with heap := ({st.rt_expr}).heap.push (.cell ({v})) }}"
                rt_new = st.fresh_rt()
                st.hyps.append((f"hmc{st.counter}", f"{push_expr} = {rt_new}"))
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
            elif op_name == "DELETE_DEREF":
                cell = st.read_fast(arg)
                old = st.fresh_val("old")
                rt1 = st.fresh_rt()
                rt2 = st.fresh_rt()
                st.hyps.append((f"hcdg{st.counter}", f"cellGet ({cell}) ({st.rt_expr}) = .ok {old} {rt1}"))
                st.hyps.append((f"hcdgnn{st.counter}", f"(({old} : Val) == Val.null) = false"))
                st.hyps.append((f"hcds{st.counter}", f"cellSet ({cell}) Val.null ({rt1}) = .ok () {rt2}"))
                st.rt_expr = rt2
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DELETE_GLOBAL":
                nm = co.co_names[arg] if arg < len(co.co_names) else f"g_{arg}"
                rt_new = st.fresh_rt()
                st.hyps.append((f"hdg{st.counter}", f"(dictPopStr f.globals {gen_wp.lean_str(nm)} : RM Bool) ({st.rt_expr}) = .ok true {rt_new}"))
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
                if not top.startswith(".bool "):
                    break
                st.stack.append(f".bool (!({top[6:]}))")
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
                next_rt = f"{{ {st.rt_expr} with heap := ({st.rt_expr}).heap.push (.list {arr}) }}"
                if len(next_rt) > 1024:
                    rt_new = st.fresh_rt()
                    st.hyps.append((f"hbl{st.counter}", f"({next_rt} = {rt_new})"))
                    st.rt_expr = rt_new
                else:
                    st.rt_expr = next_rt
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
            elif op_name == "JUMP_FORWARD":
                st.steps += 1
                st.pc = next_pc + arg
            elif op_name in ("POP_JUMP_IF_FALSE", "POP_JUMP_IF_TRUE"):
                if not st.stack:
                    break
                top = st.stack.pop()
                st.steps += 1
                fall_pc = _advance_not_taken(instrs, next_pc)
                if top == ".bool true":
                    st.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else fall_pc
                elif top == ".bool false":
                    st.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else fall_pc
                elif top.startswith(".bool "):
                    bexpr = top[6:].strip()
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
                        gen_wp._subst_bool_var(st_t, bvar, "true")
                        gen_wp._subst_bool_var(st_f, bvar, "false")
                        if bexpr == bvar:
                            st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else fall_pc
                            st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else fall_pc
                        else:
                            pat_bv = re.compile(rf"\b{re.escape(bvar)}\b")
                            tv = _eval_simple_bool(pat_bv.sub("true", bexpr))
                            fv = _eval_simple_bool(pat_bv.sub("false", bexpr))
                            if tv is True and fv is False:
                                st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else fall_pc
                                st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else fall_pc
                            elif tv is False and fv is True:
                                st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else fall_pc
                                st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else fall_pc
                            else:
                                st_t.hyps.append((f"hbr{st_t.counter}", f"({pat_bv.sub('true', bexpr)}) = true"))
                                st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else fall_pc
                                st_f.hyps.append((f"hbr{st_f.counter}", f"({pat_bv.sub('false', bexpr)}) = false"))
                                st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else fall_pc
                    else:
                        st_t.hyps.append((f"hbr{st_t.counter}", f"({bexpr}) = true"))
                        st_t.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_TRUE" else fall_pc
                        st_f.hyps.append((f"hbr{st_f.counter}", f"({bexpr}) = false"))
                        st_f.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_FALSE" else fall_pc
                    if is_err_lane:
                        if len(err_queue) + len(err_completed) < max_err_paths:
                            err_queue.append(st_t)
                            err_queue.append(st_f)
                    else:
                        _push_ok(st_t)
                        _push_ok(st_f)
                    break
                else:
                    break
            elif op_name in ("POP_JUMP_IF_NONE", "POP_JUMP_IF_NOT_NONE"):
                if not st.stack:
                    break
                top = st.stack.pop()
                st.steps += 1
                fall_pc = _advance_not_taken(instrs, next_pc)
                known_none = top in (".none", "Val.none") or any(
                    ht in (f"{top} = .none", f"({top} : Val) = Val.none") for _, ht in st.hyps
                )
                known_not_none = (
                    any(ht in (f"{top} ≠ .none", f"({top} : Val) ≠ Val.none") for _, ht in st.hyps)
                    or top.startswith((
                        "Val.int", "Val.bool", "Val.str", "Val.bytes", "Val.float", "Val.ref",
                        ".int", ".bool", ".str", ".bytes", ".float", ".ref",
                    ))
                )
                if known_none:
                    st.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NONE" else fall_pc
                elif known_not_none:
                    st.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NOT_NONE" else fall_pc
                else:
                    st_n = st.clone()
                    st_n.hyps.append((f"hnone{st_n.counter}", f"({top} : Val) = Val.none"))
                    st_n.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NONE" else fall_pc
                    st_nn = st.clone()
                    st_nn.hyps.append((f"hnn{st_nn.counter}", f"({top} : Val) ≠ Val.none"))
                    st_nn.pc = (next_pc + arg) if op_name == "POP_JUMP_IF_NOT_NONE" else fall_pc
                    if is_err_lane:
                        if len(err_queue) + len(err_completed) < max_err_paths:
                            err_queue.append(st_n)
                            err_queue.append(st_nn)
                    else:
                        _push_ok(st_n)
                        _push_ok(st_nn)
                    break
            elif op_name == "LOAD_GLOBAL":
                nm = co.co_names[arg >> 1]
                if not is_err_lane:
                    _fork_err(st, st.pc, "hg", lambda ev, rt_e, _nm=nm, _rt=st.rt_expr: (
                        f"∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → "
                        f"r.rt = {_rt} → loadGlobal e {gen_wp.lean_str(_nm)} r = .error (.exc {ev}) {{ r with rt := {rt_e} }}"
                    ))
                v = st.fresh_val("g")
                rt_new = st.fresh_rt()
                st.hyps.append((
                    f"hg{st.counter}",
                    f"∀ e (r : Regs), r.frame.globals = f.globals → r.frame.builtins = f.builtins → "
                    f"r.rt = {st.rt_expr} → loadGlobal e {gen_wp.lean_str(nm)} r = .ok {v} {{ r with rt := {rt_new} }}",
                ))
                st.rt_expr = rt_new
                st.stack.append(v)
                if arg & 1:
                    st.stack.append(".null")
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_ATTR":
                if not st.stack:
                    break
                owner = st.stack.pop()
                nm = co.co_names[arg >> 1]
                if arg & 1:
                    if not is_err_lane:
                        _fork_err(st, st.pc, "hattr", lambda ev, rt_e, _o=owner, _nm=nm, _rt=st.rt_expr: (
                            f"∀ ctx, om.getMethod ctx ({_o}) {gen_wp.lean_str(_nm)} ({_rt}) = .error (.exc {ev}) {rt_e}"
                        ))
                    rt_new = st.fresh_rt()
                    m_v = st.fresh_val("m")
                    s_v = st.fresh_val("self")
                    st.hyps.append((f"hattr{st.counter}", f"∀ ctx, om.getMethod ctx ({owner}) {gen_wp.lean_str(nm)} ({st.rt_expr}) = .ok ({m_v}, {s_v}) {rt_new}"))
                    st.stack.extend([m_v, s_v])
                else:
                    if not is_err_lane:
                        _fork_err(st, st.pc, "hattr", lambda ev, rt_e, _o=owner, _nm=nm, _rt=st.rt_expr: (
                            f"∀ ctx, om.getAttr ctx ({_o}) {gen_wp.lean_str(_nm)} ({_rt}) = .error (.exc {ev}) {rt_e}"
                        ))
                    rt_new = st.fresh_rt()
                    v = st.fresh_val("a")
                    st.hyps.append((f"hattr{st.counter}", f"∀ ctx, om.getAttr ctx ({owner}) {gen_wp.lean_str(nm)} ({st.rt_expr}) = .ok {v} {rt_new}"))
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
                if not is_err_lane:
                    _fork_err(st, st.pc, "hsattr", lambda ev, rt_e, _o=owner, _nm=nm, _v=val, _rt=st.rt_expr: (
                        f"∀ ctx, om.setAttr ctx ({_o}) {gen_wp.lean_str(_nm)} ({_v}) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                rt_new = st.fresh_rt()
                st.hyps.append((f"hsattr{st.counter}", f"∀ ctx, om.setAttr ctx ({owner}) {gen_wp.lean_str(nm)} ({val}) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "STORE_GLOBAL":
                if not st.stack:
                    break
                val = st.stack.pop()
                nm = co.co_names[arg]
                if not is_err_lane:
                    _fork_err(st, st.pc, "hsg", lambda ev, rt_e, _nm=nm, _v=val, _rt=st.rt_expr: (
                        f"(dictSetStr f.globals {gen_wp.lean_str(_nm)} ({_v}) : RM Unit) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                rt_new = st.fresh_rt()
                st.hyps.append((f"hsg{st.counter}", f"(dictSetStr f.globals {gen_wp.lean_str(nm)} ({val}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "BINARY_OP":
                if len(st.stack) < 2:
                    break
                r = st.stack.pop()
                l = st.stack.pop()
                if not is_err_lane:
                    _fork_err(st, st.pc, "hbin", lambda ev, rt_e, _a=arg, _l=l, _r=r, _rt=st.rt_expr: (
                        f"∀ ctx, om.binaryOp ctx {_a} ({_l}) ({_r}) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                res = st.fresh_val("res")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hbin{st.counter}", f"∀ ctx, om.binaryOp ctx {arg} ({l}) ({r}) ({st.rt_expr}) = .ok {res} {rt_new}"))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "COMPARE_OP":
                if len(st.stack) < 2:
                    break
                r = st.stack.pop()
                l = st.stack.pop()
                if not is_err_lane:
                    _fork_err(st, st.pc, "hcmp", lambda ev, rt_e, _a=arg, _l=l, _r=r, _rt=st.rt_expr: (
                        f"∀ ctx, evalCompareOp om ctx {_a} ({_l}) ({_r}) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                rt_new = st.fresh_rt()
                if arg & 16:
                    # CPython 3.15 bool(op) comparisons always return Val.bool (WP.lean:816).
                    b = st.fresh_bool("cmpb")
                    st.hyps.append((f"hcmp{st.counter}", f"∀ ctx, evalCompareOp om ctx {arg} ({l}) ({r}) ({st.rt_expr}) = .ok (.bool {b}) {rt_new}"))
                    st.stack.append(f".bool {b}")
                else:
                    res = st.fresh_val("cmp")
                    st.hyps.append((f"hcmp{st.counter}", f"∀ ctx, evalCompareOp om ctx {arg} ({l}) ({r}) ({st.rt_expr}) = .ok {res} {rt_new}"))
                    st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CONTAINS_OP":
                if len(st.stack) < 2:
                    break
                r = st.stack.pop()
                l = st.stack.pop()
                if not is_err_lane:
                    _fork_err(st, st.pc, "hcont", lambda ev, rt_e, _r=r, _l=l, _rt=st.rt_expr: (
                        f"∀ ctx, om.contains ctx ({_r}) ({_l}) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                b = st.fresh_bool("in")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hcont{st.counter}", f"∀ ctx, om.contains ctx ({r}) ({l}) ({st.rt_expr}) = .ok {b} {rt_new}"))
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
                if not is_err_lane:
                    _fork_err(st, st.pc, "hssub", lambda ev, rt_e, _c=cont, _s=sub, _v=val, _rt=st.rt_expr: (
                        f"∀ ctx, om.setItem ctx ({_c}) ({_s}) ({_v}) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                rt_new = st.fresh_rt()
                st.hyps.append((f"hssub{st.counter}", f"∀ ctx, om.setItem ctx ({cont}) ({sub}) ({val}) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "TO_BOOL":
                if not st.stack:
                    break
                v = st.stack.pop()
                if not is_err_lane:
                    _fork_err(st, st.pc, "htb", lambda ev, rt_e, _v=v, _rt=st.rt_expr: (
                        f"∀ ctx, om.isTrue ctx ({_v}) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                b = st.fresh_bool("tb")
                rt_new = st.fresh_rt()
                st.hyps.append((f"htb{st.counter}", f"∀ ctx, om.isTrue ctx ({v}) ({st.rt_expr}) = .ok {b} {rt_new}"))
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
                st.hyps.append((f"hneg{st.counter}", f"∀ ctx, om.negative ctx ({v}) ({st.rt_expr}) = .ok {res} {rt_new}"))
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
                st.hyps.append((f"hinv{st.counter}", f"∀ ctx, om.invert ctx ({v}) ({st.rt_expr}) = .ok {res} {rt_new}"))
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
                st.hyps.append((f"hnoMeth{st.counter}", f"methodParts ({callable_v}) ({st.rt_expr}) = .ok none ({st.rt_expr})"))
                st.hyps.append((f"hnotFn{st.counter}", f"isFunction ({callable_v}) ({st.rt_expr}) = .ok false ({st.rt_expr})"))
                if not is_err_lane:
                    _fork_err(st, st.pc, "hcall", lambda ev, rt_e, _fn=callable_v, _s=self_or_null, _al=args_lean, _rt=st.rt_expr: (
                        f"∀ ctx, om.call ctx ({_fn}) (withSelf ({_s}) {_al}) [] ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                res = st.fresh_val("call")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hcall{st.counter}", f"∀ ctx, om.call ctx ({callable_v}) (withSelf ({self_or_null}) {args_lean}) [] ({st.rt_expr}) = .ok {res} {rt_new}"))
                st.hyps.append((f"hpend{st.counter}", f"{rt_new}.pendingExc = .null"))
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
                st.hyps.append((f"hkw{st.counter}", f"kwNames ({kwnames}) ({st.rt_expr}) = .ok {kw} ({st.rt_expr})"))
                st.hyps.append((f"hnoMeth{st.counter}", f"methodParts ({callable_v}) ({st.rt_expr}) = .ok none ({st.rt_expr})"))
                st.hyps.append((f"hnotFn{st.counter}", f"isFunction ({callable_v}) ({st.rt_expr}) = .ok false ({st.rt_expr})"))
                if not is_err_lane:
                    _fork_err(st, st.pc, "hcallkw", lambda ev, rt_e, _fn=callable_v, _s=self_or_null, _al=args_lean, _kw=kw, _rt=st.rt_expr: (
                        f"∀ ctx, om.call ctx ({_fn}) (withSelf ({_s}) {_al}) {_kw} ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                res = st.fresh_val("callkw")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hcallkw{st.counter}", f"∀ ctx, om.call ctx ({callable_v}) (withSelf ({self_or_null}) {args_lean}) {kw} ({st.rt_expr}) = .ok {res} {rt_new}"))
                st.hyps.append((f"hpend{st.counter}", f"{rt_new}.pendingExc = .null"))
                st.stack.append(res)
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
                st.hyps.append((f"htup{st.counter}", f"(isExactTuple ({args_v}) : RM Bool) ({st.rt_expr}) = .ok true ({st.rt_expr})"))
                st.hyps.append((f"hnotFn{st.counter}", f"(isFunction ({callable_v}) : RM Bool) ({st.rt_expr}) = .ok false ({st.rt_expr})"))
                if not is_err_lane:
                    _fork_err(st, st.pc, "hcallex", lambda ev, rt_e, _fn=callable_v, _av=args_v, _kw=kw_v, _rt=st.rt_expr: (
                        f"∀ ctx, om.callDict ctx ({_fn}) ({_av}) ({_kw}) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                res = st.fresh_val("callex")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hcallex{st.counter}", f"∀ ctx, om.callDict ctx ({callable_v}) ({args_v}) ({kw_v}) ({st.rt_expr}) = .ok {res} {rt_new}"))
                st.hyps.append((f"hpend{st.counter}", f"{rt_new}.pendingExc = .null"))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "GET_LEN":
                if not st.stack:
                    break
                o = st.stack[-1]
                k = st.fresh_int("ln")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hlen{st.counter}", f"∀ ctx, om.length ctx ({o}) ({st.rt_expr}) = .ok {k} {rt_new}"))
                st.stack.append(f".int {k}")
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "UNPACK_SEQUENCE":
                if not st.stack:
                    break
                seq_v = st.stack.pop()
                items = [st.fresh_val("u") for _ in range(arg)]
                rt_new = st.fresh_rt()
                st.hyps.append((f"hunpack{st.counter}", f"∀ ctx, (unpackIterable om ctx ({seq_v}) {arg} none : RM (List Val)) ({st.rt_expr}) = .ok [{', '.join(items)}] {rt_new}"))
                st.stack.extend(reversed(items))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "UNPACK_EX":
                if not st.stack:
                    break
                seq_v = st.stack.pop()
                before = arg & 255
                after = arg >> 8
                items = [st.fresh_val("ux") for _ in range(before + 1 + after)]
                rt_new = st.fresh_rt()
                st.hyps.append((f"hunpackex{st.counter}", f"∀ ctx, (unpackIterable om ctx ({seq_v}) {before} (some {after}) : RM (List Val)) ({st.rt_expr}) = .ok [{', '.join(items)}] {rt_new}"))
                st.stack.extend(reversed(items))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "MATCH_KEYS":
                if len(st.stack) < 2:
                    break
                keys = st.stack[-1]
                subj = st.stack[-2]
                res = st.fresh_val("mk")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hmk{st.counter}", f"∀ ctx, om.matchKeys ctx ({subj}) ({keys}) ({st.rt_expr}) = .ok {res} {rt_new}"))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "MATCH_MAPPING":
                if not st.stack:
                    break
                subj = st.stack[-1]
                b = st.fresh_bool("ismap")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hmap{st.counter}", f"(om.isMapping ({subj}) : RM Bool) ({st.rt_expr}) = .ok {b} {rt_new}"))
                st.stack.append(f".bool {b}")
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "MATCH_SEQUENCE":
                if not st.stack:
                    break
                subj = st.stack[-1]
                b = st.fresh_bool("isseq")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hseq{st.counter}", f"(om.isSequence ({subj}) : RM Bool) ({st.rt_expr}) = .ok {b} {rt_new}"))
                st.stack.append(f".bool {b}")
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CONVERT_VALUE":
                if not st.stack:
                    break
                v = st.stack.pop()
                conv_fn = {1: "om.str", 2: "om.repr", 3: "om.ascii"}.get(arg, "om.str")
                if not is_err_lane:
                    _fork_err(st, st.pc, "hconv", lambda ev, rt_e, _fn=conv_fn, _v=v, _rt=st.rt_expr: (
                        f"∀ ctx, {_fn} ctx ({_v}) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                sv = st.fresh_str("cv")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hconv{st.counter}", f"∀ ctx, {conv_fn} ctx ({v}) ({st.rt_expr}) = .ok (.str {sv}) {rt_new}"))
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
                    st.hyps.append((f"hns{st.counter}", f"∀ sv, ({v} : Val) ≠ Val.str sv"))
                    if not is_err_lane:
                        _fork_err(st, st.pc, "hfmt", lambda ev, rt_e, _v=v, _rt=st.rt_expr: (
                            f"∀ ctx, om.format ctx ({_v}) .null ({_rt}) = .error (.exc {ev}) {rt_e}"
                        ))
                    res = st.fresh_val("fmt")
                    rt_new = st.fresh_rt()
                    st.hyps.append((f"hfmt{st.counter}", f"∀ ctx, om.format ctx ({v}) .null ({st.rt_expr}) = .ok {res} {rt_new}"))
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
                st.hyps.append((f"hfmt{st.counter}", f"∀ ctx, om.format ctx ({val_v}) ({spec_v}) ({st.rt_expr}) = .ok {res} {rt_new}"))
                st.stack.append(res)
                st.rt_expr = rt_new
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
                if not is_err_lane:
                    _fork_err(st, st.pc, "hslice", lambda ev, rt_e, _c=cont, _sr=slice_ref, _ra=rt_alloc: (
                        f"∀ ctx, om.getItem ctx ({_c}) ({_sr}) ({_ra}) = .error (.exc {ev}) {rt_e}"
                    ))
                res = st.fresh_val("sl")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hslice{st.counter}", f"∀ ctx, om.getItem ctx ({cont}) ({slice_ref}) ({rt_alloc}) = .ok {res} {rt_new}"))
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
                st.hyps.append((f"hsslice{st.counter}", f"∀ ctx, om.setItem ctx ({cont}) ({slice_ref}) ({val_v}) ({rt_alloc}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "CALL_INTRINSIC_1":
                if not st.stack:
                    break
                v = st.stack.pop()
                res = st.fresh_val("intr")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hintr{st.counter}", f"∀ ctx fr, om.intrinsic1 ctx fr {arg} ({v}) ({st.rt_expr}) = .ok {res} {rt_new}"))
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
                st.hyps.append((f"hintr2_{st.counter}", f"∀ ctx fr, om.intrinsic2 ctx fr {arg} ({v2}) ({v1}) ({st.rt_expr}) = .ok {res} {rt_new}"))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_BUILD_CLASS":
                res = st.fresh_val("bc")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hbc{st.counter}", f"∀ ctx, optItemOf om ctx f.builtins \"__build_class__\" ({st.rt_expr}) = .ok (some {res}) {rt_new}"))
                st.stack.append(res)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DELETE_SUBSCR":
                if len(st.stack) < 2:
                    break
                sub = st.stack.pop()
                cont = st.stack.pop()
                rt_new = st.fresh_rt()
                st.hyps.append((f"hdelsub{st.counter}", f"∀ ctx, om.delItem ctx ({cont}) ({sub}) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DELETE_ATTR":
                if not st.stack:
                    break
                owner = st.stack.pop()
                nm = co.co_names[arg] if arg < len(co.co_names) else f"attr_{arg}"
                rt_new = st.fresh_rt()
                st.hyps.append((f"hdelattr{st.counter}", f"∀ ctx, om.delAttr ctx ({owner}) {gen_wp.lean_str(nm)} ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LIST_APPEND":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                item = st.stack.pop()
                lst = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((f"hlapp{st.counter}", f"(listAppend ({lst}) ({item}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LIST_EXTEND":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                it = st.stack.pop()
                lst = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((f"hlext{st.counter}", f"∀ ctx, om.listExtend ctx ({lst}) ({it}) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DICT_UPDATE":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                upd = st.stack.pop()
                d_v = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((f"hdupd{st.counter}", f"∀ ctx, om.dictUpdate ctx ({d_v}) ({upd}) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "DICT_MERGE":
                if arg < 1 or len(st.stack) < arg + 4:
                    break
                mapping = st.stack.pop()
                target_d = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((f"hdmerge{st.counter}", f"∀ ctx, om.dictMerge ctx ({target_d}) ({mapping}) ({st.rt_expr}) = .ok none {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "SET_UPDATE":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                it = st.stack.pop()
                s0 = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((f"hsupd{st.counter}", f"∀ ctx, om.setUpdate ctx ({s0}) ({it}) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "SET_ADD":
                if arg < 1 or len(st.stack) < arg + 1:
                    break
                item = st.stack.pop()
                s0 = st.stack[-arg]
                rt_new = st.fresh_rt()
                st.hyps.append((f"hexs{st.counter}", f"(isExactSet ({s0}) : RM Bool) ({st.rt_expr}) = .ok true ({st.rt_expr})"))
                st.hyps.append((f"hsadd{st.counter}", f"∀ ctx, (setAdd om ctx ({s0}) ({item}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}"))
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
                st.hyps.append((f"hmadd{st.counter}", f"∀ ctx, (dictSet om ctx ({d_v}) ({key_e}) ({val_e}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}"))
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "MAKE_FUNCTION":
                if not st.stack:
                    break
                code_v = st.stack.pop()
                fn_v = st.fresh_val("fn")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hmkfn{st.counter}", f"(makeFuncBody P f.globals f.builtins ({code_v}) : RM Val) ({st.rt_expr}) = .ok {fn_v} {rt_new}"))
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
                st.hyps.append((f"hsfnattr{st.counter}", f"(setFuncAttrBody {arg} ({attr_v}) ({fn_v}) : RM Unit) ({st.rt_expr}) = .ok () {rt_new}"))
                st.stack.append(fn_v)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "LOAD_SPECIAL":
                if not st.stack:
                    break
                owner = st.stack.pop()
                m_v = st.fresh_val("sm")
                s_v = st.fresh_val("sself")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hspec{st.counter}", f"∀ ctx, om.lookupSpecial ctx ({owner}) (specialName {arg}) ({st.rt_expr}) = .ok (some ({m_v}, {s_v})) {rt_new}"))
                st.stack.extend([m_v, s_v])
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
                st.hyps.append((f"hwex{st.counter}", f"∀ ctx, (withExceptStartBody om ctx ({exit_func}) ({exit_self}) ({val_e}) : RM Val) ({st.rt_expr}) = .ok {res} {rt_new}"))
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
                st.hyps.append((f"hsup{st.counter}", f"∀ ctx, om.call ctx ({global_super}) {args_expr} [] ({st.rt_expr}) = .ok {sup} {rt_sup}"))
                attr = st.fresh_val("sa")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hsuper{st.counter}", f"∀ ctx, om.getAttr ctx ({sup}) {gen_wp.lean_str(nm)} ({rt_sup}) = .ok {attr} {rt_new}"))
                st.stack.append(attr)
                if arg & 1:
                    st.stack.append(".null")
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
                if (arg & 2) and not is_err_lane:
                    _fork_err(st, st.pc, "himp", lambda ev, rt_e, _nm=nm, _fl=fromlist, _lv=level, _rt=st.rt_expr: (
                        f"∀ ctx (fr : Frame), om.importName ctx fr {gen_wp.lean_str(_nm)} ({_fl}) ({_lv}) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                mod = st.fresh_val("mod")
                rt_new = st.fresh_rt()
                st.hyps.append((f"himp{st.counter}", f"∀ ctx (fr : Frame), om.importName ctx fr {gen_wp.lean_str(nm)} ({fromlist}) ({level}) ({st.rt_expr}) = .ok {mod} {rt_new}"))
                st.stack.append(mod)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "IMPORT_FROM":
                if not st.stack:
                    break
                mod = st.stack[-1]
                nm = co.co_names[arg] if arg < len(co.co_names) else f"attr_{arg}"
                st.hyps.append((f"hnotlazy{st.counter}", f"(om.isLazyImport ({mod}) : RM Bool) ({st.rt_expr}) = .ok false ({st.rt_expr})"))
                v = st.fresh_val("impv")
                rt_new = st.fresh_rt()
                st.hyps.append((f"himpfrom{st.counter}", f"∀ ctx, om.importFrom ctx ({mod}) {gen_wp.lean_str(nm)} ({st.rt_expr}) = .ok {v} {rt_new}"))
                st.stack.append(v)
                st.rt_expr = rt_new
                st.steps += 1
                st.pc = next_pc
            elif op_name == "GET_ITER":
                if not st.stack:
                    break
                obj = st.stack.pop()
                if not is_err_lane:
                    _fork_err(st, st.pc, "hiter", lambda ev, rt_e, _o=obj, _rt=st.rt_expr: (
                        f"∀ e c, (getIterStack e c ({_o}) : RM (List Val)) ({_rt}) = .error (.exc {ev}) {rt_e}"
                    ))
                it = st.fresh_val("it")
                idx = st.fresh_val("idx")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hiter{st.counter}", f"∀ e c, (getIterStack e c ({obj}) : RM (List Val)) ({st.rt_expr}) = .ok [{it}, {idx}] {rt_new}"))
                st.stack.extend([it, idx])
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
                # Prefer exhausted exit first (shortest normal return)!
                if visits < 1 and not is_err_lane:
                    st_step = st.clone()
                    st_step.loop_visits[st.pc] = visits + 1
                    item = st_step.fresh_val("item")
                    idx_new = st_step.fresh_val("idx")
                    rt_step = st_step.fresh_rt()
                    st_step.hyps.append((f"hnext{st_step.counter}", f"∀ e, (virtualNext e ({it}) ({idx}) : RM (Option (Val × Val))) ({st_step.rt_expr}) = .ok (some ({item}, {idx_new})) {rt_step}"))
                    st_step.stack[-1] = idx_new
                    st_step.stack.append(item)
                    st_step.rt_expr = rt_step
                    st_step.pc = next_pc
                    _push_ok(st_step)
                rt_ex = st.fresh_rt()
                st.hyps.append((f"hnext_end{st.counter}", f"∀ e, (virtualNext e ({it}) ({idx}) : RM (Option (Val × Val))) ({st.rt_expr}) = .ok none {rt_ex}"))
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
                st.stack.extend([prev_exc_expr, exc])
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
                st.hyps.append((f"hvalexc{st.counter}", f"checkExceptTypeValid ({typ}) ({st.rt_expr}) = .ok () {rt_v}"))
                st.hyps.append((f"hexcm{st.counter}", f"givenMatches ({exc}) 8 ({typ}) ({rt_v}) = .ok {b} {rt_new}"))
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
            elif op_name == "RERAISE" and arg in (0, 1):
                if arg == 0 and not st.stack:
                    break
                if arg == 1 and len(st.stack) < 2:
                    break
                ev = st.stack.pop()
                lasti_v = st.stack[-1] if arg == 1 else f"Val.tagged {st.pc}"
                handler = gen_wp._find_exc_handler(exc_entries, st.pc)
                if handler is not None:
                    target, depth, lasti = handler
                    st.stack = st.stack[:depth]
                    if lasti:
                        st.stack.append(lasti_v)
                    st.stack.append(ev)
                    st.pc = target
                    st.steps += 1
                else:
                    target_list = err_completed if is_err_lane else err_completed
                    target_list.append(_to_path_v5("unwind", st, st.steps + 1, ev, st.rt_expr, None))
                    break
            elif op_name == "RAISE_VARARGS" and arg in (0, 1, 2):
                if len(st.stack) < arg:
                    break
                cause_v = st.stack.pop() if arg == 2 else "Val.null"
                exc_v = st.stack.pop() if arg >= 1 else "Val.null"
                ev = st.fresh_val("ev")
                rt_new = st.fresh_rt()
                st.hyps.append((f"hraise{st.counter}", f"∀ ctx, doRaise om ctx ({exc_v}) ({cause_v}) ({st.rt_expr}) = .error (.exc {ev}) {rt_new}"))
                handler = gen_wp._find_exc_handler(exc_entries, st.pc)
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
                    err_completed.append(_to_path_v5("err", st, st.steps + 1, ev, rt_new, st.pc))
                    break
            elif op_name == "RETURN_VALUE":
                if not st.stack:
                    break
                ret_v = st.stack.pop()
                ok_completed.append(_to_path_v5("ok", st, st.steps + 2, ret_v, st.rt_expr, None))
                break
            else:
                break

    expansions = 0
    while ok_heap and len(ok_completed) < max_ok_paths and expansions < max_expansions:
        expansions += 1
        _, _, _, st = heapq.heappop(ok_heap)
        _run_one(st, is_err_lane=False)

    err_expansions = 0
    while err_queue and len(err_completed) < max_err_paths and err_expansions < 32:
        err_expansions += 1
        _run_one(err_queue.pop(0), is_err_lane=True)

    return ok_completed + err_completed


def render_path_prop_v5(
    code_def: str,
    heap_params: List[str],
    p: PathSpecV5,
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
    if p.int_vars:
        binders.append(f"({' '.join(p.int_vars)} : Int)")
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
        hyps.append(f"f.fast[{idx}]? = some {p.initial_fast_reads[idx]}")
    for _, hty in p.hyps:
        hyps.append(f"({hty})")

    if p.kind == "ok":
        concl = (
            f"∀ fuel : Nat, evalFrame P om (fuel + {p.steps}) f none rt = "
            f".ok ({p.ret_expr}) {{ {p.final_rt} with pyRecursionRemaining := ({p.final_rt}).pyRecursionRemaining + 1 }}"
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


def render_wp_spec_and_proof_v5(
    spec_name: str,
    thm_name: str,
    code_def: str,
    heap_params: List[str],
    paths: List[PathSpecV5],
    tactic: str = "bytecode_wp_v5",
) -> str:
    reason = gen_wp.validate_paths_for_review(paths)
    if reason is not None:
        raise ValueError(f"{spec_name}: {reason}")
    props = [render_path_prop_v5(code_def, heap_params, p) for p in paths]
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


def select_paths_require_ok(paths: List[PathSpecV5], require_ok: bool) -> Tuple[Optional[List[PathSpecV5]], str]:
    ok_ps = sorted((p for p in paths if p.kind == "ok"), key=lambda p: (len(p.hyps), p.steps))
    err_ps = sorted((p for p in paths if p.kind in ("err", "unwind")), key=lambda p: (len(p.hyps), p.steps))
    if require_ok and not ok_ps:
        return None, "no_ok_path"
    picked: List[PathSpecV5] = []
    if ok_ps:
        ok0 = ok_ps[0]
        if gen_wp.validate_paths_for_review([ok0]) is None:
            picked = [ok0]
        elif err_ps:
            picked = [err_ps[0], ok0]
        else:
            return None, "ok_path_needs_err_partner"
    elif err_ps:
        picked = [err_ps[0]]
    else:
        return None, "no_paths"
    gate = gen_wp.validate_paths_for_review(picked)
    if gate is not None:
        return None, f"gate:{gate[:48]}"
    if require_ok and not any(p.kind == "ok" for p in picked):
        return None, "require_ok_post_check_failed"
    return picked, ""


def make_ok_entry_id(py_file: str, l1: int, qualname: str) -> str:
    base_ident = extract_code.lean_ident(f"{py_file}_{qualname}")
    eid = f"bytecode-wp-ok-{base_ident}_L{l1}"
    if len(eid) > 96:
        h8 = hashlib.sha1(f"{py_file}:{l1}:{qualname}".encode()).hexdigest()[:8]
        eid = f"bytecode-wp-ok-{base_ident[:65]}_{h8}_L{l1}"
    return eid


def build_item_v5(
    target: Dict[str, Any],
    co,
    op_by_num: Dict[int, str],
    *,
    prefix: str = "lok",
    require_ok: bool = True,
    max_steps: int = 400,
) -> Tuple[Optional[Dict[str, Any]], str]:
    py_file = target["file"]
    l1 = int(target.get("line") or co.co_firstlineno)
    l2 = int(target.get("endline") or l1)
    qualname = target["name"]
    heap_consts = {
        i: f"k_{i}"
        for i, c in enumerate(co.co_consts)
        if not isinstance(c, (type(None), bool, int, float, str, bytes))
    }
    try:
        paths = explore_paths_v5(co, op_by_num, heap_consts, max_ok_paths=2, max_err_paths=2, max_steps=max_steps)
    except Exception as e:
        return None, f"gen_err:explore_{type(e).__name__}:{str(e)[:80]}"
    if not any(p.kind == "ok" for p in paths) and max_steps < 800:
        try:
            paths = explore_paths_v5(co, op_by_num, heap_consts, max_ok_paths=2, max_err_paths=2, max_steps=800, max_expansions=512)
        except Exception as e:
            return None, f"gen_err:explore800_{type(e).__name__}:{str(e)[:80]}"

    picked, pick_err = select_paths_require_ok(paths, require_ok=require_ok)
    if picked is None:
        return None, pick_err

    base_ident = extract_code.lean_ident(f"{py_file}_{qualname}")
    ident = f"{base_ident}_L{l1}"
    prefixed = f"{prefix}_{ident}"
    code_def = f"{prefixed}_code"
    spec_def = f"{prefixed}_spec"
    thm_def = f"{prefixed}_wp"
    eid = make_ok_entry_id(py_file, l1, qualname)

    consts_lean = [
        heap_consts[i] if i in heap_consts else extract_code.lean_val(c)
        for i, c in enumerate(co.co_consts)
    ]
    names_lean = [extract_code.lean_str(n) for n in co.co_names]
    locals_lean = [extract_code.lean_str(n) for n in extract_code.localsplus_list(co)]
    raw = co.co_code
    instr_items = [
        f"{{ op := .{op_by_num.get(raw[i], 'NOP')}, arg := {raw[i + 1]} }}"
        for i in range(0, len(raw), 2)
    ]
    heap_params = [heap_consts[i] for i in sorted(heap_consts.keys())]
    param_sig = "".join(f" ({p} : Val)" for p in heap_params)
    exct_items = [str(b) for b in co.co_exceptiontable]

    code_block = (
        f"def {code_def}{param_sig} : Code :=\n"
        f"{{\n"
        f"  name := {extract_code.lean_str(co.co_name)}\n"
        f"  qualname := {extract_code.lean_str(qualname)}\n"
        f"  flags := {co.co_flags}\n"
        f"  argcount := {co.co_argcount}\n"
        f"  posonlyargcount := {co.co_posonlyargcount}\n"
        f"  kwonlyargcount := {co.co_kwonlyargcount}\n"
        f"  nlocalsplus := {len(locals_lean)}\n"
        f"  ncellvars := {len(co.co_cellvars)}\n"
        f"  nfreevars := {len(co.co_freevars)}\n"
        f"  stacksize := {co.co_stacksize}\n"
        f"  consts := #[{', '.join(consts_lean)}]\n"
        f"  names := #[{', '.join(names_lean)}]\n"
        f"  localsplusnames := #[{', '.join(locals_lean)}]\n"
        f"  instrs := #[{', '.join(instr_items)}]\n"
        f"  exceptiontable := #[{', '.join(exct_items)}]\n"
        f"}}\n"
    )
    wp_block = render_wp_spec_and_proof_v5(spec_def, thm_def, code_def, heap_params, picked, tactic="bytecode_wp_v5")
    body_code = code_block + "\n" + wp_block
    n_words = len(raw) // 2
    ok_steps = min((p.steps for p in picked if p.kind == "ok"), default=0)
    if n_words > 250 or ok_steps > 35:
        body_code = (
            "section\n"
            "set_option maxHeartbeats 800000\n"
            "set_option maxRecDepth 16384\n\n"
            + body_code.rstrip()
            + "\n\nend\n"
        )
    sha = hashlib.sha256(co.co_code).hexdigest()[:12]
    kinds = "+".join(sorted({p.kind for p in picked}))
    stmt = emit_wave.sanitize_statement(
        f"Certified CPython 3.15.2 normal-return bytecode WP contract for {py_file}:{qualname} "
        f"({len(picked)} path(s) [{kinds}], sha256={sha})."
    )
    entry_lit = (
        f"  {{ id := {extract_code.lean_str(eid)}\n"
        f"    pyFile := {extract_code.lean_str(py_file)}\n"
        f"    pyFns := [{extract_code.lean_str(qualname)}]\n"
        f"    statement := {extract_code.lean_str(stmt)}\n"
        f"    source := {extract_code.lean_str(f'{py_file}:{l1}-{l2}')}\n"
        f"    status := .proven\n"
        f"    prop := ``{spec_def}\n"
        f"    thm := some ``{thm_def} }}"
    )
    return {
        "id": eid,
        "key": f"{py_file}::{qualname}",
        "file": py_file,
        "line": l1,
        "endline": l2,
        "name": qualname,
        "source": target.get("source", f"{py_file}:{l1}-{l2}"),
        "n_words": n_words,
        "n_paths": len(picked),
        "kinds": kinds,
        "has_ok_path": any(p.kind == "ok" for p in picked),
        "ok_steps": ok_steps,
        "ok_hyps": min((len(p.hyps) for p in picked if p.kind == "ok"), default=0),
        "statement": stmt,
        "code": body_code,
        "entry_lit": entry_lit,
        "spec_def": spec_def,
        "thm_def": thm_def,
    }, ""


def load_targets(targets_path: pathlib.Path) -> List[Dict[str, Any]]:
    raw_txt = targets_path.read_text(encoding="utf-8")
    mlines = _get_method_lines()
    items: List[Any]
    if targets_path.suffix == ".jsonl":
        items = [json.loads(ln) for ln in raw_txt.splitlines() if ln.strip()]
    else:
        parsed = json.loads(raw_txt)
        if isinstance(parsed, dict) and "targets" in parsed:
            items = parsed["targets"]
        elif isinstance(parsed, list):
            items = parsed
        else:
            raise ValueError(f"Unsupported targets JSON schema in {targets_path}")

    out: List[Dict[str, Any]] = []
    seen: Set[Tuple[str, int, str]] = set()
    for it in items:
        if isinstance(it, list):
            fl = str(it[0])
            if len(it) >= 3:
                l1, nm = int(it[1]), str(it[2])
            else:
                l1, nm = mlines.get((fl, str(it[1])), (0, 0))[0], str(it[1])
            l2 = mlines.get((fl, nm), (l1, l1))[1]
            src = f"{fl}:{l1}-{l2}" if l1 > 0 else f"{fl}:{nm}"
        elif isinstance(it, dict):
            fl = str(it.get("file") or it.get("py_file") or "")
            nm = str(it.get("name") or "")
            if not fl or not nm:
                continue
            src = str(it.get("source") or "")
            l1 = int(it.get("line") or 0)
            l2 = int(it.get("endline") or 0)
            if l1 <= 0 and ":" in src:
                m = re.match(r"(\d+)-(\d+)", src.split(":", 1)[1])
                if m:
                    l1, l2 = int(m.group(1)), int(m.group(2))
            if l1 <= 0 and (fl, nm) in mlines:
                l1, l2 = mlines[(fl, nm)]
            if l2 < l1:
                l2 = l1
            if not src:
                src = f"{fl}:{l1}-{l2}" if l1 > 0 else f"{fl}:{nm}"
        else:
            continue
        k = (fl, l1, nm)
        if k in seen:
            continue
        seen.add(k)
        out.append({"file": fl, "line": l1, "endline": l2, "name": nm, "source": src})
    return out


def _kill_pg(proc: Any) -> None:
    if proc is None:
        return
    try:
        os.killpg(proc.pid, signal.SIGKILL)
    except OSError:
        pass
    try:
        proc.wait(timeout=3)
    except Exception:
        pass


class _WarmLeanWorker:
    def __init__(self, wid: int, lean_bin: str, lean_cwd: str, lean_env: Dict[str, str]) -> None:
        self.wid = wid
        self.lean_bin = lean_bin
        self.lean_cwd = lean_cwd
        self.lean_env = lean_env
        self.uri = f"file:///tmp/bwp_ok_warm_{os.getpid()}_{wid}.lean"
        self.p: Any = None
        self.cond = threading.Condition(threading.Lock())
        self.ver = 0
        self.done_ver: Dict[int, List[Dict[str, Any]]] = {}
        self.prog: Dict[int, List[Any]] = {}
        self.init_ev = threading.Event()
        self._start()

    def _start(self) -> None:
        self.done_ver.clear()
        self.prog.clear()
        self.init_ev.clear()
        self.ver = 0
        self.p = subprocess.Popen(
            [self.lean_bin, "--server", "-j", "1"],
            cwd=self.lean_cwd,
            env=self.lean_env,
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.DEVNULL,
            start_new_session=True,
        )
        threading.Thread(target=self._reader, args=(self.p,), daemon=True).start()
        self._send({
            "jsonrpc": "2.0", "id": 1, "method": "initialize",
            "params": {"processId": os.getpid(), "rootUri": "file://" + self.lean_cwd, "capabilities": {}},
        })
        if not self.init_ev.wait(45):
            self.close()
            raise RuntimeError("lean_server_init_timeout")
        self._send({"jsonrpc": "2.0", "method": "initialized", "params": {}})
        self.ver = 1
        self._send({
            "jsonrpc": "2.0", "method": "textDocument/didOpen",
            "params": {"textDocument": {"uri": self.uri, "languageId": "lean", "version": 1, "text": HDR}},
        })
        self._wait_ver(1, 45)

    def _send(self, msg: Dict[str, Any]) -> None:
        data = json.dumps(msg).encode("utf-8")
        self.p.stdin.write(b"Content-Length: %d\r\n\r\n" % len(data) + data)
        self.p.stdin.flush()

    def _reader(self, proc: Any) -> None:
        f = proc.stdout
        while True:
            ln_len = None
            while True:
                h = f.readline()
                if not h:
                    with self.cond:
                        self.cond.notify_all()
                    return
                if h in (b"\r\n", b"\n"):
                    break
                if h.lower().startswith(b"content-length:"):
                    ln_len = int(h.split(b":", 1)[1].strip())
            if ln_len is None:
                continue
            body = f.read(ln_len)
            if not body:
                continue
            try:
                msg = json.loads(body)
            except Exception:
                continue
            if msg.get("id") == 1:
                self.init_ev.set()
            m = msg.get("method")
            if m == "textDocument/publishDiagnostics":
                pr = msg.get("params", {})
                v = pr.get("version")
                if v is not None:
                    with self.cond:
                        self.done_ver[int(v)] = pr.get("diagnostics", [])
                        self.cond.notify_all()
            elif m == "$/lean/fileProgress":
                pr = msg.get("params", {})
                v = pr.get("textDocument", {}).get("version")
                if v is not None:
                    with self.cond:
                        self.prog[int(v)] = pr.get("processing", [])
                        self.cond.notify_all()

    def _wait_ver(self, v: int, timeout_s: int) -> Tuple[bool, List[Dict[str, Any]]]:
        deadline = time.time() + timeout_s
        with self.cond:
            while True:
                if v in self.prog and len(self.prog[v]) == 0 and v in self.done_ver:
                    diags = self.done_ver.pop(v, [])
                    self.prog.pop(v, None)
                    return True, diags
                if self.p is None or self.p.poll() is not None:
                    return False, [{"severity": 1, "message": "server_died"}]
                rem = deadline - time.time()
                if rem <= 0:
                    self.done_ver.pop(v, None)
                    self.prog.pop(v, None)
                    return False, [{"severity": 1, "message": f"lean_timeout:{timeout_s}s"}]
                self.cond.wait(min(rem, 0.2))

    def check(self, code: str, timeout_s: int) -> Tuple[bool, str]:
        if self.p is None or self.p.poll() is not None:
            self._start()
        self.ver += 1
        v = self.ver
        try:
            self._send({
                "jsonrpc": "2.0", "method": "textDocument/didChange",
                "params": {
                    "textDocument": {"uri": self.uri, "version": v},
                    "contentChanges": [{"text": HDR + code + "\n"}],
                },
            })
        except Exception:
            self.close()
            try:
                self._start()
            except Exception:
                pass
            return False, "server_write_err"
        finished, diags = self._wait_ver(v, timeout_s)
        if not finished:
            msg = diags[0]["message"] if diags else f"lean_timeout:{timeout_s}s"
            self.close()
            try:
                self._start()
            except Exception:
                pass
            return False, msg
        errs = [d.get("message", "") for d in diags if d.get("severity") == 1]
        if not errs:
            return True, ""
        return False, errs[0].strip().replace("\n", " ")[:280]

    def close(self) -> None:
        _kill_pg(self.p)
        self.p = None


class _StdinLeanWorker:
    def __init__(self, wid: int, lean_bin: str, lean_cwd: str, lean_env: Dict[str, str]) -> None:
        self.wid = wid
        self.lean_bin = lean_bin
        self.lean_cwd = lean_cwd
        self.lean_env = lean_env

    def check(self, code: str, timeout_s: int) -> Tuple[bool, str]:
        proc = subprocess.Popen(
            [self.lean_bin, "--stdin"],
            cwd=self.lean_cwd,
            env=self.lean_env,
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            start_new_session=True,
        )
        try:
            out, err = proc.communicate(HDR + code + "\n", timeout=timeout_s)
        except subprocess.TimeoutExpired:
            _kill_pg(proc)
            return False, f"lean_timeout:{timeout_s}s"
        if proc.returncode == 0:
            return True, ""
        msg = (out + "\n" + err).strip().replace("\n", " ")
        return False, msg[:280]

    def close(self) -> None:
        pass


def load_results(out_jsonl: pathlib.Path) -> Dict[str, Dict[str, Any]]:
    res: Dict[str, Dict[str, Any]] = {}
    if out_jsonl.exists():
        for ln in out_jsonl.read_text(encoding="utf-8").splitlines():
            if not ln.strip():
                continue
            try:
                r = json.loads(ln)
                res[r["id"]] = r
            except Exception:
                pass
    return res


def bijective_base26(idx: int) -> str:
    n = idx + 1
    out = []
    while n > 0:
        n -= 1
        out.append(chr(ord("a") + (n % 26)))
        n //= 26
    return "".join(reversed(out))


def emit_wave_ok(proven_rows: List[Dict[str, Any]], wave: int, max_per_file: int, require_ok: bool) -> List[str]:
    bc_dir = REPO_ROOT / "lean" / "PyLean" / "Bytecode"
    rows = [r for r in proven_rows if r.get("ok") and (not require_ok or r.get("has_ok_path"))]
    rows.sort(key=lambda r: (r["file"], int(r["line"]), r["name"]))
    seen_ids: Set[str] = set()
    fresh: List[Dict[str, Any]] = []
    for r in rows:
        if r["id"] not in seen_ids:
            seen_ids.add(r["id"])
            fresh.append(r)

    op_by_num = {v: k for k, v in dis.opmap.items()}
    mods: List[str] = []
    for ci in range(0, len(fresh), max_per_file):
        chunk = fresh[ci : ci + max_per_file]
        sfx = bijective_base26(ci // max_per_file)
        mod_short = f"Wave{wave}{sfx}"
        mod_full = f"PyLean.Bytecode.{mod_short}"
        prefix = f"w{wave}{sfx}"
        body_parts: List[str] = []
        entry_lits: List[str] = []
        for r in chunk:
            co = get_code_obj(r["file"], r["name"], int(r["line"]), str(r.get("source", "")))
            if co is None:
                continue
            item, err = build_item_v5(
                r, co, op_by_num, prefix=prefix, require_ok=require_ok, max_steps=int(r.get("max_steps_used", 400)),
            )
            if item is None:
                print(f"WARN emit skip {r['id']}: {err}", file=sys.stderr)
                continue
            body_parts.append(item["code"].rstrip())
            entry_lits.append(item["entry_lit"])
        if not entry_lits:
            continue
        lean_src = (
            "import PyLean.Registry\n"
            "import PyLean.Bytecode.WPDemo\n"
            "import PyLean.Bytecode.WPTacticExt3\n\n"
            f"/-!\nWave {wave} ({mod_short}): {len(entry_lits)} CPython 3.15.2 `Lib` functions verified\n"
            "with `bytecode_wp_v5` (`WPExt3` + `WPTacticExt3`, normal-return `.ok` path required).\n"
            "Generated by `scripts/bytecode_wp/sweep_lib_ok.py`.\n-/\n\n"
            f"namespace {mod_full}\n\n"
            "open PyLean.Registry\nopen PyLean.Bytecode\nopen PyLean.Bytecode.Uop\nopen PyLean.Bytecode.WP\n\n"
            "set_option maxRecDepth 8192\n"
            "set_option linter.unusedSimpArgs false\n\n"
            + "\n\n".join(body_parts)
            + "\n\ndef entries : List Entry := [\n"
            + ",\n".join(entry_lits)
            + "\n]\n\n"
            f"end {mod_full}\n"
        )
        out_p = bc_dir / f"{mod_short}.lean"
        out_p.write_text(lean_src, encoding="utf-8")
        print(f"Wrote {out_p} ({len(entry_lits)} entries, {len(lean_src)} bytes)")
        mods.append(mod_short)

    if mods:
        all_short = f"Wave{wave}All"
        all_full = f"PyLean.Bytecode.{all_short}"
        imps = "\n".join(f"import PyLean.Bytecode.{m}" for m in mods)
        expr = " ++\n  ".join(f"PyLean.Bytecode.{m}.entries" for m in mods)
        all_src = (
            f"{imps}\n\n"
            f"/-!\n{all_short}: umbrella module collecting {len(mods)} Wave {wave} shards.\n"
            "Generated by `scripts/bytecode_wp/sweep_lib_ok.py`.\n"
            "Wire into `PyLean.BytecodeWP` via `import PyLean.Bytecode."
            f"{all_short}` and `{all_full}.entries ++`.\n-/\n\n"
            f"namespace {all_full}\n\n"
            "def entries : List PyLean.Registry.Entry :=\n"
            f"  {expr}\n\n"
            f"end {all_full}\n"
        )
        all_p = bc_dir / f"{all_short}.lean"
        all_p.write_text(all_src, encoding="utf-8")
        print(f"Wrote {all_p} ({len(mods)} shards)")
    return mods


def categorize_err(err: str) -> str:
    if not err:
        return "ok"
    for tag in ("no_ok_path", "no_code", "lean_timeout", "maxHeartbeats", "maxRecDepth", "unsolved goals"):
        if tag in err:
            return tag.replace(" ", "_")
    return err[:40]


def write_summary(out_jsonl: pathlib.Path, summary_path: pathlib.Path, elapsed: float) -> Dict[str, Any]:
    res = load_results(out_jsonl)
    ok_c = sum(1 for r in res.values() if r.get("ok"))
    has_ok_c = sum(1 for r in res.values() if r.get("ok") and r.get("has_ok_path"))
    fail_cats = collections.Counter(categorize_err(str(r.get("err", ""))) for r in res.values() if not r.get("ok"))
    summary = {
        "total": len(res),
        "proven": ok_c,
        "proven_with_ok_path": has_ok_c,
        "fail": len(res) - ok_c,
        "pass_rate_pct": round(100.0 * ok_c / max(1, len(res)), 2),
        "elapsed_s": round(elapsed, 1),
        "kinds_ok": dict(collections.Counter(r.get("kinds", "?") for r in res.values() if r.get("ok"))),
        "fail_cats": dict(fail_cats.most_common()),
    }
    summary_path.parent.mkdir(parents=True, exist_ok=True)
    summary_path.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    return summary


def main() -> int:
    ap = argparse.ArgumentParser(description="Resumable bytecode_wp_v5 sweep requiring normal-return .ok paths.")
    ap.add_argument("--targets", required=True, help="JSON/JSONL target list (e.g. /tmp/err_only_profile.json)")
    ap.add_argument("--out", default=str(DEFAULT_OUT))
    ap.add_argument("--summary", default=str(DEFAULT_SUMMARY))
    ap.add_argument("--require-ok", action="store_true", help="Strictly require at least one kind=='ok' path")
    ap.add_argument("--backend", choices=("lsp", "stdin"), default="lsp")
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--lean-timeout", type=int, default=30)
    ap.add_argument("--max-steps", type=int, default=400)
    ap.add_argument("--max-seconds", type=int, default=0)
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--resume", action="store_true", help="Skip IDs already present in --out JSONL")
    ap.add_argument("--skip-sweep", action="store_true")
    ap.add_argument("--dry-run", action="store_true", help="Generate snippets without invoking Lean")
    ap.add_argument("--emit-wave", type=int, default=0)
    ap.add_argument("--max-per-file", type=int, default=35)
    args = ap.parse_args()

    out_jsonl = pathlib.Path(args.out)
    summary_path = pathlib.Path(args.summary)
    out_jsonl.parent.mkdir(parents=True, exist_ok=True)
    t_start = time.time()

    if not args.skip_sweep:
        if not args.resume and out_jsonl.exists() and not args.dry_run:
            out_jsonl.unlink()
        op_by_num = {v: k for k, v in dis.opmap.items()}
        targets = load_targets(pathlib.Path(args.targets))
        done = load_results(out_jsonl) if args.resume else {}
        queue_rows: List[Tuple[str, Dict[str, Any]]] = []
        for t in targets:
            eid = make_ok_entry_id(t["file"], int(t["line"]), t["name"])
            if eid not in done:
                queue_rows.append((eid, t))
        if args.limit > 0:
            queue_rows = queue_rows[: args.limit]
        print(
            f"LIB_OK_SWEEP start: queue={len(queue_rows)} (already_done={len(done)}, "
            f"require_ok={args.require_ok}, backend={args.backend}, workers={args.workers}, to={args.lean_timeout}s)",
            flush=True,
        )

        if args.dry_run:
            gen_ok = 0
            gen_fail = collections.Counter()
            for eid, t in queue_rows:
                co = get_code_obj(t["file"], t["name"], int(t["line"]), str(t.get("source", "")))
                if co is None:
                    gen_fail["no_code"] += 1
                    continue
                item, err = build_item_v5(t, co, op_by_num, require_ok=args.require_ok, max_steps=args.max_steps)
                if item is None:
                    gen_fail[categorize_err(err)] += 1
                else:
                    gen_ok += 1
            print(f"DRY_RUN: gen_ok={gen_ok}/{len(queue_rows)} fail={dict(gen_fail.most_common())}", flush=True)
            return 0

        lean_dir = REPO_ROOT / "lean"
        lean_env = eval_shard._get_lean_env(lean_dir) or os.environ.copy()
        lean_env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + lean_env.get("PATH", "")
        lean_bin = shutil.which("lean", path=lean_env["PATH"]) or "lean"
        lean_cwd = str(lean_dir)

        io_lock = threading.Lock()
        stop_ev = threading.Event()
        work_q: queue.Queue[Any] = queue.Queue(maxsize=64)
        stats = {"done": 0, "ok": 0, "fail": 0}

        def _make_worker(wid: int):
            if args.backend == "stdin":
                return _StdinLeanWorker(wid, lean_bin, lean_cwd, lean_env)
            return _WarmLeanWorker(wid, lean_bin, lean_cwd, lean_env)

        def _worker_fn(wid: int) -> None:
            w = _make_worker(wid)
            try:
                while True:
                    it = work_q.get()
                    if it is None:
                        work_q.task_done()
                        break
                    item = it
                    if stop_ev.is_set():
                        work_q.task_done()
                        continue
                    ok, err = w.check(item["code"], timeout_s=args.lean_timeout)
                    rec = {
                        "id": item["id"],
                        "key": item["key"],
                        "file": item["file"],
                        "line": item["line"],
                        "endline": item["endline"],
                        "name": item["name"],
                        "source": item["source"],
                        "n_words": item["n_words"],
                        "n_paths": item["n_paths"],
                        "kinds": item["kinds"],
                        "has_ok_path": bool(item["has_ok_path"]),
                        "ok_steps": item["ok_steps"],
                        "ok_hyps": item["ok_hyps"],
                        "max_steps_used": args.max_steps,
                        "ok": bool(ok and (not args.require_ok or item["has_ok_path"])),
                        "err": err,
                    }
                    with io_lock:
                        with out_jsonl.open("a", encoding="utf-8") as fh:
                            fh.write(json.dumps(rec) + "\n")
                        stats["done"] += 1
                        stats["ok" if rec["ok"] else "fail"] += 1
                        if stats["done"] % 15 == 0 or stats["done"] == len(queue_rows):
                            print(
                                f"  PROG {stats['done']}/{len(queue_rows)}: "
                                f"ok={stats['ok']} fail={stats['fail']} elapsed={round(time.time() - t_start, 1)}s",
                                flush=True,
                            )
                    work_q.task_done()
            finally:
                w.close()

        threads = [threading.Thread(target=_worker_fn, args=(i,), daemon=True) for i in range(args.workers)]
        for th in threads:
            th.start()
        try:
            for eid, t in queue_rows:
                if args.max_seconds > 0 and (time.time() - t_start) >= args.max_seconds:
                    print(f"SOFT_STOP after {round(time.time() - t_start, 1)}s", flush=True)
                    stop_ev.set()
                    break
                co = get_code_obj(t["file"], t["name"], int(t["line"]), str(t.get("source", "")))
                if co is None:
                    with io_lock:
                        with out_jsonl.open("a", encoding="utf-8") as fh:
                            fh.write(json.dumps({
                                "id": eid, "key": f"{t['file']}::{t['name']}",
                                "file": t["file"], "line": int(t["line"]), "endline": int(t["endline"]),
                                "name": t["name"], "source": t.get("source", ""),
                                "has_ok_path": False, "ok": False, "err": "no_code",
                            }) + "\n")
                        stats["done"] += 1
                        stats["fail"] += 1
                    continue
                item, err = build_item_v5(t, co, op_by_num, require_ok=args.require_ok, max_steps=args.max_steps)
                if item is None:
                    with io_lock:
                        with out_jsonl.open("a", encoding="utf-8") as fh:
                            fh.write(json.dumps({
                                "id": eid, "key": f"{t['file']}::{t['name']}",
                                "file": t["file"], "line": int(t["line"]), "endline": int(t["endline"]),
                                "name": t["name"], "source": t.get("source", ""),
                                "has_ok_path": False, "ok": False, "err": err,
                            }) + "\n")
                        stats["done"] += 1
                        stats["fail"] += 1
                    continue
                work_q.put(item)
        finally:
            for _ in range(args.workers):
                work_q.put(None)
            for th in threads:
                th.join()

    summary = write_summary(out_jsonl, summary_path, time.time() - t_start)
    print("SUMMARY:", json.dumps(summary), flush=True)

    if args.emit_wave > 0:
        proven = [r for r in load_results(out_jsonl).values() if r.get("ok")]
        emit_wave_ok(proven, args.emit_wave, args.max_per_file, require_ok=args.require_ok)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
