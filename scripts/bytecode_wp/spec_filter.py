#!/usr/bin/env python3
"""E37/E38 specification truth + AST mutation filter for CPython 3.15.2."""
from __future__ import annotations

import ast
import copy
import importlib
import inspect
import signal
import textwrap
from dataclasses import dataclass
from typing import Any, Callable, List, Optional, Tuple


class MutantTimeout(Exception):
    pass


def _alarm_handler(_signum, _frame):
    raise MutantTimeout("mutant timed out")


@dataclass
class Mutant:
    kind: str
    desc: str
    fn: Callable[..., Any]


@dataclass
class FilterResult:
    truth_ok: bool
    truth_err: Optional[str]
    total_mutants: int
    killed: int
    survived_kinds: List[str]
    killed_kinds: List[str]

    @property
    def kill_rate(self) -> float:
        return (self.killed / self.total_mutants) if self.total_mutants > 0 else 0.0

    @property
    def passed(self) -> bool:
        return self.truth_ok and self.total_mutants > 0 and self.killed >= 1

    @property
    def strong(self) -> bool:
        return self.truth_ok and self.total_mutants > 0 and self.kill_rate >= 0.5


def _get_func_ast_and_globals(fn: Callable[..., Any]) -> Tuple[ast.FunctionDef, dict, str]:
    src = inspect.getsource(fn)
    src = textwrap.dedent(src)
    tree = ast.parse(src)
    fdef = tree.body[0]
    assert isinstance(fdef, ast.FunctionDef)
    # Strip decorators so compiling the standalone def doesn't re-run class/module decorators
    fdef.decorator_list = []
    globs = dict(fn.__globals__)
    # Also include closure vars if any
    if fn.__closure__ and fn.__code__.co_freevars:
        for name, cell in zip(fn.__code__.co_freevars, fn.__closure__):
            try:
                globs[name] = cell.cell_contents
            except ValueError:
                pass
    return fdef, globs, fdef.name


def _compile_mutant(fdef: ast.FunctionDef, globs: dict, fn_name: str) -> Optional[Callable[..., Any]]:
    mod = ast.Module(body=[fdef], type_ignores=[])
    ast.fix_missing_locations(mod)
    ns = dict(globs)
    try:
        code = compile(mod, "<mutant>", "exec")
        exec(code, ns)
        return ns.get(fn_name)
    except Exception:
        return None


def generate_mutants(fn: Callable[..., Any], max_mutants: int = 16) -> List[Mutant]:
    try:
        orig_fdef, globs, fn_name = _get_func_ast_and_globals(fn)
    except Exception:
        return []

    raw_specs: List[Tuple[str, str, ast.FunctionDef]] = []

    def add_mut(kind: str, desc: str, mut_fdef: ast.FunctionDef) -> None:
        if len(raw_specs) < max_mutants:
            raw_specs.append((kind, desc, mut_fdef))

    # Walk indices of mutable nodes in orig_fdef
    nodes = list(ast.walk(orig_fdef))

    # 1. Flip comparisons
    cmp_flip = {
        ast.Lt: ast.GtE, ast.LtE: ast.Gt, ast.Gt: ast.LtE, ast.GtE: ast.Lt,
        ast.Eq: ast.NotEq, ast.NotEq: ast.Eq, ast.Is: ast.IsNot, ast.IsNot: ast.Is,
        ast.In: ast.NotIn, ast.NotIn: ast.In,
    }
    for idx, node in enumerate(nodes):
        if isinstance(node, ast.Compare) and node.ops:
            op_cls = type(node.ops[0])
            if op_cls in cmp_flip:
                m = copy.deepcopy(orig_fdef)
                m_node = list(ast.walk(m))[idx]
                assert isinstance(m_node, ast.Compare)
                m_node.ops[0] = cmp_flip[op_cls]()
                add_mut("flip_compare", f"{op_cls.__name__}->{cmp_flip[op_cls].__name__}", m)

    # 2. Swap binary ops
    bin_flip = {
        ast.Add: ast.Sub, ast.Sub: ast.Add, ast.Mult: ast.Add,
        ast.BitAnd: ast.BitOr, ast.BitOr: ast.BitAnd, ast.BitXor: ast.BitAnd,
        ast.Mod: ast.Add, ast.FloorDiv: ast.Mult, ast.Div: ast.Mult,
        ast.LShift: ast.RShift, ast.RShift: ast.LShift,
    }
    for idx, node in enumerate(nodes):
        if isinstance(node, ast.BinOp) and type(node.op) in bin_flip:
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[idx]
            assert isinstance(m_node, ast.BinOp)
            new_op = bin_flip[type(node.op)]
            m_node.op = new_op()
            add_mut("swap_binop", f"{type(node.op).__name__}->{new_op.__name__}", m)

    # 3. Negate if conditions
    for idx, node in enumerate(nodes):
        if isinstance(node, ast.If):
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[idx]
            assert isinstance(m_node, ast.If)
            m_node.test = ast.UnaryOp(op=ast.Not(), operand=m_node.test)
            add_mut("negate_if", "negate_if", m)

    # 4. Perturb constants (skip docstring at body[0])
    doc_node = None
    if orig_fdef.body and isinstance(orig_fdef.body[0], ast.Expr) and isinstance(orig_fdef.body[0].value, ast.Constant):
        doc_node = orig_fdef.body[0].value
    for idx, node in enumerate(nodes):
        if isinstance(node, ast.Constant) and node is not doc_node:
            val = node.value
            if isinstance(val, bool):
                new_val = not val
            elif isinstance(val, int):
                new_val = val + 1 if val != 0 else 1
            elif isinstance(val, float):
                new_val = val + 1.0 if val != 0.0 else 1.0
            elif isinstance(val, str):
                if not val:
                    new_val = "X"
                else:
                    c0 = "X" if val[0] != "X" else "Y"
                    new_val = c0 + val[1:]
            elif isinstance(val, bytes):
                if not val:
                    new_val = b"X"
                else:
                    b0 = b"X" if val[:1] != b"X" else b"Y"
                    new_val = b0 + val[1:]
            else:
                continue
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[idx]
            assert isinstance(m_node, ast.Constant)
            m_node.value = new_val
            add_mut("perturb_const", f"{val!r}->{new_val!r}", m)

    # 5. Swallow raise -> return None
    for idx, node in enumerate(nodes):
        if isinstance(node, ast.Raise):
            m = copy.deepcopy(orig_fdef)
            m_nodes = list(ast.walk(m))
            target = m_nodes[idx]
            for parent in ast.walk(m):
                for field in ("body", "orelse", "finalbody"):
                    lst = getattr(parent, field, None)
                    if isinstance(lst, list):
                        for i, st in enumerate(lst):
                            if st is target:
                                lst[i] = ast.Return(value=ast.Constant(value=None))
            add_mut("swallow_raise", "raise->return None", m)

    # 6. Return None mutation (always gives at least 1 mutant for any value-returning function)
    for idx, node in enumerate(nodes):
        if isinstance(node, ast.Return) and node.value is not None:
            if not (isinstance(node.value, ast.Constant) and node.value.value is None):
                m = copy.deepcopy(orig_fdef)
                m_node = list(ast.walk(m))[idx]
                assert isinstance(m_node, ast.Return)
                m_node.value = ast.Constant(value=None)
                add_mut("return_none", "return->return None", m)

    mutants: List[Mutant] = []
    for kind, desc, m_fdef in raw_specs:
        m_fn = _compile_mutant(m_fdef, globs, fn_name)
        if m_fn is not None:
            mutants.append(Mutant(kind=kind, desc=desc, fn=m_fn))
    return mutants


def run_spec_filter(fn: Callable[..., Any], spec_fn: Callable[[Callable[..., Any]], bool],
                    timeout_s: int = 2, max_mutants: int = 16) -> FilterResult:
    old_handler = signal.signal(signal.SIGALRM, _alarm_handler)
    try:
        # Truth check
        signal.alarm(timeout_s)
        try:
            ok = bool(spec_fn(fn))
            truth_ok = ok
            truth_err = None if ok else "spec returned False on real fn"
        except KeyboardInterrupt:
            raise
        except BaseException as e:
            truth_ok = False
            truth_err = f"{type(e).__name__}: {e}"
        finally:
            signal.alarm(0)

        if not truth_ok:
            return FilterResult(False, truth_err, 0, 0, [], [])

        mutants = generate_mutants(fn, max_mutants=max_mutants)
        killed = 0
        killed_kinds: List[str] = []
        survived_kinds: List[str] = []
        for mut in mutants:
            signal.alarm(timeout_s)
            try:
                res = bool(spec_fn(mut.fn))
                if not res:
                    killed += 1
                    killed_kinds.append(mut.kind)
                else:
                    survived_kinds.append(mut.kind)
            except KeyboardInterrupt:
                raise
            except BaseException:
                killed += 1
                killed_kinds.append(mut.kind)
            finally:
                signal.alarm(0)

        return FilterResult(True, None, len(mutants), killed, survived_kinds, killed_kinds)
    finally:
        signal.signal(signal.SIGALRM, old_handler)
