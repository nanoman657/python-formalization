#!/usr/bin/env python3
"""E37/E38 specification truth + AST mutation filter for CPython 3.15.2."""
from __future__ import annotations

import ast
import copy
import inspect
import signal
import textwrap
from dataclasses import dataclass
from typing import Any, Callable, List, Optional, Set, Tuple

FuncNode = ast.FunctionDef | ast.AsyncFunctionDef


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


def _get_func_ast_and_globals(fn: Callable[..., Any]) -> Tuple[FuncNode, dict, str]:
    src = inspect.getsource(fn)
    dedented = textwrap.dedent(src)
    try:
        tree = ast.parse(dedented)
    except IndentationError:
        lines = src.splitlines()
        first = next((l for l in lines if l.strip()), "")
        ind = len(first) - len(first.lstrip(" \t"))
        fixed = [l[ind:] if len(l) >= ind and l[:ind].strip() == "" else l for l in lines]
        tree = ast.parse("\n".join(fixed))
    fdef = tree.body[0]
    assert isinstance(fdef, (ast.FunctionDef, ast.AsyncFunctionDef))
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


def _compile_mutant(
    fdef: FuncNode,
    globs: dict,
    fn_name: str,
    orig_fn: Optional[Callable[..., Any]] = None,
) -> Optional[Callable[..., Any]]:
    mod = ast.Module(body=[fdef], type_ignores=[])
    ast.fix_missing_locations(mod)
    ns = dict(globs)
    try:
        code = compile(mod, "<mutant>", "exec")
        exec(code, ns)
        return ns.get(fn_name)
    except Exception:
        if orig_fn is None:
            return None
    # Fallback: replace default-arg expressions (e.g. class-body sentinels like _write / _noarg_)
    # with None to compile, then restore the original function's __defaults__ / __kwdefaults__.
    try:
        f2 = copy.deepcopy(fdef)
        f2.args.defaults = [ast.Constant(value=None) for _ in f2.args.defaults]
        f2.args.kw_defaults = [
            ast.Constant(value=None) if d is not None else None for d in f2.args.kw_defaults
        ]
        mod2 = ast.Module(body=[f2], type_ignores=[])
        ast.fix_missing_locations(mod2)
        ns2 = dict(globs)
        code2 = compile(mod2, "<mutant>", "exec")
        exec(code2, ns2)
        m_fn = ns2.get(fn_name)
        if m_fn is not None:
            m_fn.__defaults__ = orig_fn.__defaults__
            m_fn.__kwdefaults__ = orig_fn.__kwdefaults__
        return m_fn
    except Exception:
        return None


def _loaded_names(stmts: List[ast.stmt]) -> Set[str]:
    names: Set[str] = set()
    for st in stmts:
        for n in ast.walk(st):
            if isinstance(n, ast.Name) and isinstance(n.ctx, ast.Load):
                names.add(n.id)
    return names


def _loaded_attrs(stmts: List[ast.stmt]) -> Set[Tuple[str, str]]:
    attrs: Set[Tuple[str, str]] = set()
    for st in stmts:
        for n in ast.walk(st):
            if isinstance(n, ast.Attribute) and isinstance(n.ctx, ast.Load) and isinstance(n.value, ast.Name):
                attrs.add((n.value.id, n.attr))
    return attrs


def _stored_names(node: ast.AST) -> Set[str]:
    return {
        n.id for n in ast.walk(node)
        if isinstance(n, ast.Name) and isinstance(n.ctx, ast.Store)
    }


def _replace_child_expr(root: ast.AST, target_idx: int, new_expr: ast.expr) -> Optional[FuncNode]:
    """Replace expression node at pre-order ast.walk index `target_idx` inside a copy of `root`."""
    m = copy.deepcopy(root)
    m_nodes = list(ast.walk(m))
    target = m_nodes[target_idx]
    for parent in m_nodes:
        for field, val in ast.iter_fields(parent):
            if val is target:
                setattr(parent, field, new_expr)
                return m  # type: ignore[return-value]
            if isinstance(val, list):
                for i, elem in enumerate(val):
                    if elem is target:
                        val[i] = new_expr
                        return m  # type: ignore[return-value]
    return None


def _replace_stmt_at(
    root: FuncNode, parent_idx: int, field: str, list_idx: int, new_stmt: ast.stmt
) -> FuncNode:
    m = copy.deepcopy(root)
    parent = list(ast.walk(m))[parent_idx]
    lst = getattr(parent, field)
    lst[list_idx] = new_stmt
    return m


def _iter_stmt_slots(nodes: List[ast.AST], doc_stmt: Optional[ast.stmt]):
    for p_idx, parent in enumerate(nodes):
        for field in ("body", "orelse", "finalbody"):
            lst = getattr(parent, field, None)
            if not isinstance(lst, list):
                continue
            for i, st in enumerate(lst):
                if st is doc_stmt:
                    continue
                yield p_idx, field, i, lst, st


def generate_mutants(fn: Callable[..., Any], max_mutants: int = 16) -> List[Mutant]:
    try:
        orig_fdef, globs, fn_name = _get_func_ast_and_globals(fn)
    except Exception:
        return []

    raw_specs: List[Tuple[str, str, FuncNode]] = []

    def add_mut(kind: str, desc: str, mut_fdef: Optional[FuncNode]) -> None:
        if mut_fdef is not None and len(raw_specs) < max_mutants:
            raw_specs.append((kind, desc, mut_fdef))

    # Walk indices of mutable nodes in orig_fdef
    nodes = list(ast.walk(orig_fdef))
    doc_stmt: Optional[ast.stmt] = None
    doc_node: Optional[ast.Constant] = None
    if (
        orig_fdef.body
        and isinstance(orig_fdef.body[0], ast.Expr)
        and isinstance(orig_fdef.body[0].value, ast.Constant)
        and isinstance(orig_fdef.body[0].value.value, str)
    ):
        doc_stmt = orig_fdef.body[0]
        doc_node = orig_fdef.body[0].value

    # 1. Flip comparisons
    cmp_flip = {
        ast.Lt: ast.GtE, ast.LtE: ast.Gt, ast.Gt: ast.LtE, ast.GtE: ast.Lt,
        ast.Eq: ast.NotEq, ast.NotEq: ast.Eq, ast.Is: ast.IsNot, ast.IsNot: ast.Is,
        ast.In: ast.NotIn, ast.NotIn: ast.In,
    }
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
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
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.BinOp) and type(node.op) in bin_flip:
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[idx]
            assert isinstance(m_node, ast.BinOp)
            new_op = bin_flip[type(node.op)]
            m_node.op = new_op()
            add_mut("swap_binop", f"{type(node.op).__name__}->{new_op.__name__}", m)

    # 3. Negate if conditions
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.If):
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[idx]
            assert isinstance(m_node, ast.If)
            m_node.test = ast.UnaryOp(op=ast.Not(), operand=m_node.test)
            add_mut("negate_if", "negate_if", m)

    # 4. Perturb constants (skip docstring at body[0])
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.Constant) and node is not doc_node:
            val = node.value
            if isinstance(val, bool):
                new_val: Any = not val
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
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.Raise):
            m = copy.deepcopy(orig_fdef)
            m_nodes = list(ast.walk(m))
            target = m_nodes[idx]
            for parent in m_nodes:
                for field in ("body", "orelse", "finalbody"):
                    lst = getattr(parent, field, None)
                    if isinstance(lst, list):
                        for i, st in enumerate(lst):
                            if st is target:
                                lst[i] = ast.Return(value=ast.Constant(value=None))
            add_mut("swallow_raise", "raise->return None", m)

    # 6. Swap boolean ops (And <-> Or)
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.BoolOp):
            new_bop = ast.Or() if isinstance(node.op, ast.And) else ast.And()
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[idx]
            assert isinstance(m_node, ast.BoolOp)
            m_node.op = new_bop
            add_mut("swap_boolop", f"{type(node.op).__name__}->{type(new_bop).__name__}", m)

    # 7. Flip unary ops (Not/Invert unwrap, USub <-> UAdd)
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.UnaryOp):
            if isinstance(node.op, (ast.Not, ast.Invert)):
                m = _replace_child_expr(orig_fdef, idx, copy.deepcopy(node.operand))
                add_mut("flip_unaryop", f"unwrap_{type(node.op).__name__}", m)
            elif isinstance(node.op, (ast.USub, ast.UAdd)):
                new_uop = ast.UAdd() if isinstance(node.op, ast.USub) else ast.USub()
                m = copy.deepcopy(orig_fdef)
                m_node = list(ast.walk(m))[idx]
                assert isinstance(m_node, ast.UnaryOp)
                m_node.op = new_uop
                add_mut("flip_unaryop", f"{type(node.op).__name__}->{type(new_uop).__name__}", m)

    # 8. Swap augmented assignment ops
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.AugAssign) and type(node.op) in bin_flip:
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[idx]
            assert isinstance(m_node, ast.AugAssign)
            new_op = bin_flip[type(node.op)]
            m_node.op = new_op()
            add_mut("swap_augassign", f"{type(node.op).__name__}->{new_op.__name__}", m)

    # 9. Flip ternary IfExp branches
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.IfExp):
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[idx]
            assert isinstance(m_node, ast.IfExp)
            m_node.body, m_node.orelse = m_node.orelse, m_node.body
            add_mut("flip_ifexp", "swap_ifexp", m)

    # 10. Mutate subscript slices
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.Subscript) and isinstance(node.slice, ast.Slice):
            sl = node.slice
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[idx]
            assert isinstance(m_node, ast.Subscript) and isinstance(m_node.slice, ast.Slice)
            if sl.lower is not None:
                m_node.slice.lower = None
                desc = "slice_drop_lower"
            elif sl.upper is not None:
                m_node.slice.upper = None
                desc = "slice_drop_upper"
            elif sl.step is not None:
                m_node.slice.step = None
                desc = "slice_drop_step"
            else:
                m_node.slice.step = ast.UnaryOp(op=ast.USub(), operand=ast.Constant(value=1))
                desc = "slice_reverse"
            add_mut("mutate_subscript_slice", desc, m)

    # 11. Mutate structured return expressions (distinct from trivial return None)
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.Return) and node.value is not None:
            v = node.value
            new_val_node: Optional[ast.expr] = None
            desc = ""
            if isinstance(v, ast.List):
                new_val_node = ast.List(elts=[], ctx=ast.Load()) if v.elts else ast.List(elts=[ast.Constant(value=None)], ctx=ast.Load())
                desc = "ret_list"
            elif isinstance(v, ast.Tuple):
                if len(v.elts) >= 2:
                    elts = [copy.deepcopy(e) for e in v.elts]
                    elts[0], elts[1] = elts[1], elts[0]
                    new_val_node = ast.Tuple(elts=elts, ctx=ast.Load())
                    desc = "ret_tuple_swap"
                elif len(v.elts) == 1:
                    new_val_node = ast.Tuple(elts=[], ctx=ast.Load())
                    desc = "ret_tuple_empty"
                else:
                    new_val_node = ast.Tuple(elts=[ast.Constant(value=None)], ctx=ast.Load())
                    desc = "ret_tuple_nonempty"
            elif isinstance(v, ast.Dict):
                new_val_node = (
                    ast.Dict(keys=[], values=[])
                    if (v.keys or v.values)
                    else ast.Dict(keys=[ast.Constant(value="_mut")], values=[ast.Constant(value=0)])
                )
                desc = "ret_dict"
            elif isinstance(v, ast.Set):
                new_val_node = (
                    ast.Call(func=ast.Name(id="set", ctx=ast.Load()), args=[], keywords=[])
                    if v.elts
                    else ast.Set(elts=[ast.Constant(value=0)])
                )
                desc = "ret_set"
            elif isinstance(v, ast.ListComp):
                new_val_node = ast.List(elts=[], ctx=ast.Load())
                desc = "ret_listcomp_empty"
            elif isinstance(v, ast.DictComp):
                new_val_node = ast.Dict(keys=[], values=[])
                desc = "ret_dictcomp_empty"
            elif isinstance(v, ast.SetComp):
                new_val_node = ast.Call(func=ast.Name(id="set", ctx=ast.Load()), args=[], keywords=[])
                desc = "ret_setcomp_empty"
            elif isinstance(v, ast.JoinedStr):
                new_val_node = ast.JoinedStr(values=[ast.Constant(value="X")] + [copy.deepcopy(x) for x in v.values])
                desc = "ret_fstring_prefix"
            if new_val_node is not None:
                m = copy.deepcopy(orig_fdef)
                m_node = list(ast.walk(m))[idx]
                assert isinstance(m_node, ast.Return)
                m_node.value = new_val_node
                add_mut("mutate_return_expr", desc, m)

    # 12. Mutate yield / yield from (preserve generator-function status so `fn(...) is not None` cannot falsely kill)
    yield_stmt_idxs: Set[int] = set()
    for p_idx, field, i, _lst, st in _iter_stmt_slots(nodes, doc_stmt):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(st, ast.Expr) and isinstance(st.value, (ast.Yield, ast.YieldFrom)):
            yield_stmt_idxs.add(nodes.index(st.value))
            if isinstance(st.value, ast.Yield) and st.value.value is not None and not (
                isinstance(st.value.value, ast.Constant) and st.value.value.value is None
            ):
                new_st: ast.stmt = ast.Expr(value=ast.Yield(value=ast.Constant(value=None)))
                desc = "yield_val->yield_None"
            else:
                new_st = ast.If(test=ast.Constant(value=False), body=[copy.deepcopy(st)], orelse=[])
                desc = "yield_stmt->empty_gen"
            add_mut("mutate_yield", desc, _replace_stmt_at(orig_fdef, p_idx, field, i, new_st))
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if idx in yield_stmt_idxs:
            continue
        if isinstance(node, ast.Yield) and node.value is not None:
            if not (isinstance(node.value, ast.Constant) and node.value.value is None):
                m = copy.deepcopy(orig_fdef)
                m_node = list(ast.walk(m))[idx]
                assert isinstance(m_node, ast.Yield)
                m_node.value = ast.Constant(value=None)
                add_mut("mutate_yield", "yield_val->None", m)

    # 13. Drop loop body (safe: skip if For target var is loaded after loop)
    for _p_idx, _field, i, lst, st in _iter_stmt_slots(nodes, doc_stmt):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(st, (ast.For, ast.AsyncFor, ast.While)):
            if isinstance(st, (ast.For, ast.AsyncFor)):
                t_names = _stored_names(st.target)
                if t_names & _loaded_names(lst[i + 1 :]):
                    continue
            st_idx = nodes.index(st)
            m = copy.deepcopy(orig_fdef)
            m_node = list(ast.walk(m))[st_idx]
            assert isinstance(m_node, (ast.For, ast.AsyncFor, ast.While))
            m_node.body = [ast.Break()]
            add_mut("drop_loop_body", f"drop_{type(st).__name__.lower()}_body", m)

    # 14. Drop side-effecting statements & unused/attribute/subscript assignments + try handlers
    for p_idx, field, i, lst, st in _iter_stmt_slots(nodes, doc_stmt):
        if len(raw_specs) >= max_mutants:
            break
        after = lst[i + 1 :]
        if isinstance(st, ast.Expr) and (
            isinstance(st.value, ast.Call)
            or (isinstance(st.value, ast.Await) and isinstance(st.value.value, ast.Call))
        ):
            add_mut("drop_stmt", "drop_expr_call", _replace_stmt_at(orig_fdef, p_idx, field, i, ast.Pass()))
        elif isinstance(st, ast.Delete):
            add_mut("drop_stmt", "drop_delete", _replace_stmt_at(orig_fdef, p_idx, field, i, ast.Pass()))
        elif isinstance(st, ast.Assign):
            if all(isinstance(t, ast.Attribute) for t in st.targets):
                t_attrs = {(t.value.id, t.attr) for t in st.targets if isinstance(t.value, ast.Name)}
                if not (t_attrs & _loaded_attrs(after)):
                    add_mut("mutate_attr_assign", "drop_attr_assign", _replace_stmt_at(orig_fdef, p_idx, field, i, ast.Pass()))
            elif all(isinstance(t, ast.Subscript) for t in st.targets):
                add_mut("drop_stmt", "drop_subscr_assign", _replace_stmt_at(orig_fdef, p_idx, field, i, ast.Pass()))
            elif all(isinstance(t, ast.Name) for t in st.targets):
                t_names = {t.id for t in st.targets}
                if not (t_names & _loaded_names(after)):
                    add_mut("drop_stmt", "drop_unused_assign", _replace_stmt_at(orig_fdef, p_idx, field, i, ast.Pass()))
        elif isinstance(st, ast.AnnAssign) and isinstance(st.target, (ast.Attribute, ast.Subscript)) and st.value is not None:
            add_mut("mutate_attr_assign", "drop_ann_assign", _replace_stmt_at(orig_fdef, p_idx, field, i, ast.Pass()))
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.Try):
            for hi, h in enumerate(node.handlers):
                if len(raw_specs) >= max_mutants:
                    break
                if len(h.body) == 1 and isinstance(h.body[0], ast.Pass):
                    continue
                m = copy.deepcopy(orig_fdef)
                m_node = list(ast.walk(m))[idx]
                assert isinstance(m_node, ast.Try)
                m_node.handlers[hi].body = [ast.Pass()]
                add_mut("drop_stmt", "drop_try_handler", m)

    # 15. Hollow-resistant call mutations
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.Return) and node.value is not None:
            v = node.value
            call = v.value if isinstance(v, ast.Await) and isinstance(v.value, ast.Call) else (v if isinstance(v, ast.Call) else None)
            if call is None:
                continue
            pos_args = [a for a in call.args if not isinstance(a, ast.Starred)]
            if pos_args:
                m = copy.deepcopy(orig_fdef)
                m_node = list(ast.walk(m))[idx]
                assert isinstance(m_node, ast.Return)
                m_node.value = copy.deepcopy(pos_args[0])
                add_mut("mutate_call", "bypass_return_call_arg", m)
            elif isinstance(call.func, ast.Attribute) and not (
                isinstance(call.func.value, ast.Name) and call.func.value.id in ("self", "cls")
            ):
                m = copy.deepcopy(orig_fdef)
                m_node = list(ast.walk(m))[idx]
                assert isinstance(m_node, ast.Return)
                m_node.value = copy.deepcopy(call.func.value)
                add_mut("mutate_call", "bypass_return_call_recv", m)

    # 16. Return None mutation (excluded from nt_total by callers; kept LAST)
    for idx, node in enumerate(nodes):
        if len(raw_specs) >= max_mutants:
            break
        if isinstance(node, ast.Return) and node.value is not None:
            if not (isinstance(node.value, ast.Constant) and node.value.value is None):
                m = copy.deepcopy(orig_fdef)
                m_node = list(ast.walk(m))[idx]
                assert isinstance(m_node, ast.Return)
                m_node.value = ast.Constant(value=None)
                add_mut("return_none", "return->return None", m)

    mutants: List[Mutant] = []
    for kind, desc, m_fdef in raw_specs:
        m_fn = _compile_mutant(m_fdef, globs, fn_name, orig_fn=fn)
        if m_fn is not None:
            mutants.append(Mutant(kind=kind, desc=desc, fn=m_fn))
    return mutants


def run_spec_filter(fn: Callable[..., Any], spec_fn: Callable[[Callable[..., Any]], bool],
                    timeout_s: int = 2, max_mutants: int = 16) -> FilterResult:
    old_handler = signal.signal(signal.SIGALRM, _alarm_handler)
    try:
        # Truth check
        signal.setitimer(signal.ITIMER_REAL, timeout_s, 0.25)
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
            signal.setitimer(signal.ITIMER_REAL, 0)

        if not truth_ok:
            return FilterResult(False, truth_err, 0, 0, [], [])

        mutants = generate_mutants(fn, max_mutants=max_mutants)
        killed = 0
        killed_kinds: List[str] = []
        survived_kinds: List[str] = []
        for mut in mutants:
            signal.setitimer(signal.ITIMER_REAL, timeout_s, 0.25)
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
                signal.setitimer(signal.ITIMER_REAL, 0)

        return FilterResult(True, None, len(mutants), killed, survived_kinds, killed_kinds)
    finally:
        signal.setitimer(signal.ITIMER_REAL, 0)
        signal.signal(signal.SIGALRM, old_handler)
