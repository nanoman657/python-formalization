#!/usr/bin/env python3
"""Scan Wave*.lean for pure-ObjModel Lib specs and emit PyLean/Tier2/LibBridges.lean.

Zero LLM tokens per function: instantiates existing bytecode_wp theorems at
`om := concreteOM P` (`Proto.builtinOM P`) using `lawfulBuiltin_proven`.
"""
from __future__ import annotations

import glob
import os
import re
from collections import Counter

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
BYTECODE_DIR = os.path.join(REPO, "lean", "PyLean", "Bytecode")
OUT_LEAN = os.path.join(REPO, "lean", "PyLean", "Tier2", "LibBridges.lean")

BAD_KEYS = (
    "om.getAttr", "om.getMethod", "loadGlobal", "om.call", "om.getItem",
    "om.setItem", "om.setAttr", "om.contains", "om.len", "om.getIter",
    "om.forIter", "doRaise", "storeGlobal", "buildList", "buildTuple",
    "buildMap", "makeFunction", "importName", "importFrom", "om.formatSimple",
    "om.convertValue", "loadName", "storeName", "loadDeref", "storeDeref",
    "om.deleteAttr", "om.deleteItem", "om.binarySubscr", "om.storeSubscr",
    "om.unary", "buildSlice", "om.callKw", "callMethod", "yield",
    "f.builtins", "f.globals", "rt.heap", "rt.cells", "rt.exc",
    "methodParts", "isFunction", "storeFast", "f.locals", "listAppend",
    "dictUpdate", "setAdd", "formatFn", "unpackSequence", "binarySlice",
    "storeSlice", "loadClosure", "loadSuperAttr", "checkExcMatch",
    "om.positive", "om.invert", "om.negative", "evalCompareOp", "is_", "contains",
)

# Binary ops directly proved in ConcreteBridge.lean for Int × Int -> Int.
INT_BINOPS: dict[int, str] = {
    0: "+",
    1: "intAnd",
    5: "*",
    7: "intOr",
    10: "-",
    12: "intXor",
    13: "+",
    14: "intAnd",
    18: "*",
    20: "intOr",
    23: "-",
    25: "intXor",
}

BINOP_LEMMA: dict[int, str] = {
    0: "concrete_binaryOp_add_int",
    1: "concrete_binaryOp_and_int",
    5: "concrete_binaryOp_mul_int",
    7: "concrete_binaryOp_or_int",
    10: "concrete_binaryOp_sub_int",
    12: "concrete_binaryOp_xor_int",
    13: "concrete_binaryOp_iadd_int",
    14: "concrete_binaryOp_iand_int",
    18: "concrete_binaryOp_imul_int",
    20: "concrete_binaryOp_ior_int",
    23: "concrete_binaryOp_isub_int",
    25: "concrete_binaryOp_ixor_int",
}

INFIX_OPS = {"+", "-", "*"}

CMP_SYM: dict[int, str] = {
    0: "<",
    1: "≤",
    2: "=",
    3: "≠",
    4: ">",
    5: "≥",
}

# Remove evalCompareOp / negative / invert from BAD_KEYS for our actual filter.
REAL_BAD_KEYS = tuple(
    k for k in BAD_KEYS if k not in ("evalCompareOp", "om.invert", "om.negative", "is_", "contains")
) + ("is_ ", "contains ")


def parse_entries(txt: str) -> dict[str, tuple[str, str, str]]:
    """Map <wp_thm_name> -> (entry_id, pyFile, pyFn)."""
    out: dict[str, tuple[str, str, str]] = {}
    for m in re.finditer(
        r'id\s*:=\s*"([^"]+)".*?pyFile\s*:=\s*"([^"]+)".*?pyFns\s*:=\s*\["([^"]+)"\].*?thm\s*:=\s*some\s*``(\w+)',
        txt,
        re.S,
    ):
        out[m.group(4)] = (m.group(1), m.group(2), m.group(3))
    return out


def split_conjuncts(body: str) -> list[str]:
    """Split a top-level conjunction of `∀ ...` branches."""
    s = body.strip()
    if s.startswith("∀"):
        return [s]
    parts = re.split(r"\)\s*∧\s*\n\s*\(", s)
    out = []
    for i, p in enumerate(parts):
        p = p.strip()
        if i == 0 and p.startswith("("):
            p = p[1:]
        if i == len(parts) - 1 and p.endswith(")"):
            p = p[:-1]
        out.append(p.strip())
    return out


def parse_operand(tok: str, env: dict[str, tuple[str, str]]) -> tuple[str, str] | None:
    """Return (kind, lean_expr) where kind in {'int', 'bool', 'none', 'str'}."""
    tok = tok.strip()
    while tok.startswith("(") and tok.endswith(")"):
        # ensure outer parens match
        depth = 0
        ok = True
        for idx, ch in enumerate(tok[:-1]):
            if ch == "(":
                depth += 1
            elif ch == ")":
                depth -= 1
            if depth == 0:
                ok = False
                break
        if ok:
            tok = tok[1:-1].strip()
        else:
            break
    m = re.match(r"^(?:Val)?\.int\s+(?:\((-?\d+)\)|(-?\d+))$", tok)
    if m:
        num = m.group(1) or m.group(2)
        return ("int", f"({num} : Int)")
    if tok in (".none", "Val.none"):
        return ("none", ".none")
    if tok in (".bool true", "Val.bool true"):
        return ("bool", "true")
    if tok in (".bool false", "Val.bool false"):
        return ("bool", "false")
    m = re.match(r'^(?:Val)?\.str\s+"([^"\\]*)"$', tok)
    if m:
        return ("str", f'"{m.group(1)}"')
    if tok in env:
        return env[tok]
    return None


def fmt_val(kind: str, expr: str) -> str:
    if kind == "int":
        return f"(.int ({expr}))"
    if kind == "bool":
        return f"(.bool ({expr}))"
    if kind == "none":
        return ".none"
    if kind == "str":
        return f"(.str ({expr}))"
    raise ValueError(kind)


def split_top_level_args(s: str) -> list[str]:
    args: list[str] = []
    cur: list[str] = []
    depth = 0
    in_str = False
    i = 0
    while i < len(s):
        ch = s[i]
        if ch == '"' and (i == 0 or s[i - 1] != "\\"):
            in_str = not in_str
            cur.append(ch)
        elif in_str:
            cur.append(ch)
        elif ch == "(":
            depth += 1
            cur.append(ch)
        elif ch == ")":
            depth -= 1
            cur.append(ch)
        elif ch.isspace() and depth == 0:
            if cur:
                args.append("".join(cur))
                cur = []
        else:
            cur.append(ch)
        i += 1
    if cur:
        args.append("".join(cur))
    return args


def try_compile_branch(
    mod: str,
    ns: str,
    spec_name: str,
    pi: int,
    n_parts: int,
    branch: str,
    entry_meta: tuple[str, str, str] | None,
) -> dict | None:
    """Attempt to compile one branch into a concrete ObjModel-free Lean theorem."""
    lines = [l.strip() for l in branch.splitlines() if l.strip()]
    if not lines:
        return None
    header = lines[0]
    if not header.startswith("∀ "):
        return None
    # Require `∀ fuel : Nat, evalFrame P om (fuel + K) f none rt = .ok (<ret>) <final_rt>`
    concl = lines[-1]
    mc = re.match(
        r"^∀ fuel : Nat, evalFrame P om \(fuel \+ (\d+)\) f none rt = \.ok \((.+)\) \{ (.+) with pyRecursionRemaining := .* \+ 1 \}$",
        concl,
    )
    if not mc:
        return None
    fuel_k = int(mc.group(1))
    ret_tok = mc.group(2).strip()
    final_rt_raw = mc.group(3).strip()

    # Check binder vars to know exact positional arguments to the Wave theorem.
    # Extract `(rt1 ... : Rt)` and `(arg0 ... : Val)` from header.
    rt_vars: list[str] = []
    val_vars: list[str] = []
    for bm in re.finditer(r"\(([^()]+?)\s*:\s*(Rt|Val)\)", header):
        names = bm.group(1).split()
        ty = bm.group(2)
        if ty == "Rt":
            rt_vars.extend(names)
        else:
            val_vars.extend(names)
    if not rt_vars or rt_vars[0] != "rt":
        return None

    hyps = lines[1:-1]
    # First 7 hypotheses are standard frame preamble:
    # P[0]?, P[f.code]?, f.instrPtr, f.stack, f.owner, 0 < rt.pyRecursionRemaining, rt.pendingExc
    if len(hyps) < 7:
        return None
    if not (
        hyps[0].startswith("P[0]? = some")
        and hyps[1].startswith("P[f.code]? = some")
        and hyps[2].startswith("f.instrPtr = 0")
        and hyps[3].startswith("f.stack = []")
        and hyps[4].startswith("f.owner = .thread")
        and hyps[5].startswith("0 < rt.pyRecursionRemaining")
        and hyps[6].startswith("rt.pendingExc = .null")
    ):
        return None

    # Parse remaining hypotheses strictly.
    fast_args: list[tuple[int, str]] = []  # (slot, var_name)
    size_guards: list[int] = []
    env: dict[str, tuple[str, str]] = {}  # val_var -> (kind, lean_expr)
    extra_props: list[tuple[str, str]] = []  # concrete preconditions on args
    used_arg_kinds: dict[str, str] = {}  # arg_var -> 'int' | 'bool'
    val_assign: dict[str, str] = {}  # val_var -> concrete Val expr
    rt_assign: dict[str, str] = {"rt": "rt"}
    has_non_trivial_op = False

    def strip_parens(s: str) -> str:
        s = s.strip()
        while s.startswith("(") and s.endswith(")"):
            depth = 0
            wrap = True
            for idx, ch in enumerate(s[:-1]):
                if ch == "(":
                    depth += 1
                elif ch == ")":
                    depth -= 1
                if depth == 0:
                    wrap = False
                    break
            if wrap:
                s = s[1:-1].strip()
            else:
                break
        return s

    def ensure_arg(var: str, kind: str) -> bool:
        if var in env:
            return env[var][0] == kind
        if not re.match(r"^arg\d+$", var):
            return False
        used_arg_kinds[var] = kind
        env[var] = (kind, f"{var}_v")
        val_assign[var] = fmt_val(kind, f"{var}_v")
        return True

    def check_rt_expr(expr: str) -> str | None:
        expr = strip_parens(expr)
        if expr == "{ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }":
            return "({ rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 })"
        if re.match(r"^rt\d+$", expr) and expr in rt_assign:
            return rt_assign[expr]
        return None

    # Track order of hypotheses for passing into the Wave theorem.
    hyp_terms: list[str] = []

    for h in hyps[7:]:
        h_clean = h.rstrip("→").strip()
        # Strip one outer pair of parens
        if h_clean.startswith("(") and h_clean.endswith(")"):
            depth = 0
            wrap = True
            for idx, ch in enumerate(h_clean[:-1]):
                if ch == "(":
                    depth += 1
                elif ch == ")":
                    depth -= 1
                if depth == 0:
                    wrap = False
                    break
            if wrap:
                h_clean = h_clean[1:-1].strip()

        mf = re.match(r"^f\.fast\[(\d+)\]\? = some (arg\d+)$", h_clean)
        if mf:
            slot, var = int(mf.group(1)), mf.group(2)
            fast_args.append((slot, var))
            hyp_terms.append(f"hfast_{slot}")
            continue

        ms = re.match(r"^(\d+) < f\.fast\.size$", h_clean)
        if ms:
            sz = int(ms.group(1))
            size_guards.append(sz)
            hyp_terms.append(f"hsz_{sz}")
            continue

        mneq = re.match(r"^(arg\d+) ≠ \.none$", h_clean)
        if mneq:
            var = mneq.group(1)
            # An Int or Bool Val is trivially ≠ .none!
            if var not in used_arg_kinds:
                used_arg_kinds[var] = "int"
                env[var] = ("int", f"{var}_v")
                val_assign[var] = fmt_val("int", f"{var}_v")
            hyp_terms.append("(by simp)")
            continue

        meq = re.match(r"^(arg\d+) = \.none$", h_clean)
        if meq:
            return None  # skip = .none trivial paths unless handled explicitly

        mbin = re.match(
            r"^∀ ctx, om\.binaryOp ctx (\d+) (.+) = \.ok (\w+) (\w+)$", h_clean
        )
        if mbin:
            nb = int(mbin.group(1))
            if nb not in INT_BINOPS:
                return None
            rest = split_top_level_args(mbin.group(2))
            if len(rest) != 3:
                return None
            l_tok, r_tok, rt_tok = rest
            out_v, out_rt = mbin.group(3), mbin.group(4)
            # infer arg types as int
            for t in (l_tok, r_tok):
                t0 = t.strip("()")
                if re.match(r"^arg\d+$", t0):
                    if not ensure_arg(t0, "int"):
                        return None
            lv = parse_operand(l_tok, env)
            rv = parse_operand(r_tok, env)
            rtc = check_rt_expr(rt_tok)
            if not lv or not rv or not rtc or lv[0] != "int" or rv[0] != "int":
                return None
            op_s = INT_BINOPS[nb]
            if op_s in INFIX_OPS:
                res_expr = f"({lv[1]} {op_s} {rv[1]})"
            else:
                res_expr = f"({op_s} {lv[1]} {rv[1]})"
            env[out_v] = ("int", res_expr)
            val_assign[out_v] = fmt_val("int", res_expr)
            rt_assign[out_rt] = rtc
            hyp_terms.append(
                f"(fun ctx => {BINOP_LEMMA[nb]} P ctx ({lv[1]}) ({rv[1]}) {rtc})"
            )
            has_non_trivial_op = True
            continue

        mcmp = re.match(
            r"^∀ ctx, evalCompareOp om ctx (\d+) (.+) = \.ok (\w+) (\w+)$", h_clean
        )
        if mcmp:
            arg = int(mcmp.group(1))
            op = arg >> 5
            if op >= 6:
                return None
            rest = split_top_level_args(mcmp.group(2))
            if len(rest) != 3:
                return None
            l_tok, r_tok, rt_tok = rest
            out_v, out_rt = mcmp.group(3), mcmp.group(4)
            for t in (l_tok, r_tok):
                t0 = t.strip("()")
                if re.match(r"^arg\d+$", t0):
                    if not ensure_arg(t0, "int"):
                        return None
            lv = parse_operand(l_tok, env)
            rv = parse_operand(r_tok, env)
            rtc = check_rt_expr(rt_tok)
            if not lv or not rv or not rtc or lv[0] != "int" or rv[0] != "int":
                return None
            res_expr = f"(cmpTable {op} ({lv[1]}) ({rv[1]}))"
            env[out_v] = ("bool", res_expr)
            val_assign[out_v] = fmt_val("bool", res_expr)
            rt_assign[out_rt] = rtc
            hyp_terms.append(
                f"(fun ctx => concrete_evalCompareOp_int P ctx {arg} ({lv[1]}) ({rv[1]}) {rtc} (by decide))"
            )
            has_non_trivial_op = True
            continue

        mneg = re.match(r"^∀ ctx, om\.negative ctx (.+) = \.ok (\w+) (\w+)$", h_clean)
        if mneg:
            rest = split_top_level_args(mneg.group(1))
            if len(rest) != 2:
                return None
            x_tok, rt_tok = rest
            out_v, out_rt = mneg.group(2), mneg.group(3)
            t0 = x_tok.strip("()")
            if re.match(r"^arg\d+$", t0):
                if not ensure_arg(t0, "int"):
                    return None
            xv = parse_operand(x_tok, env)
            rtc = check_rt_expr(rt_tok)
            if not xv or not rtc or xv[0] != "int":
                return None
            res_expr = f"(-({xv[1]}))"
            env[out_v] = ("int", res_expr)
            val_assign[out_v] = fmt_val("int", res_expr)
            rt_assign[out_rt] = rtc
            hyp_terms.append(
                f"(fun ctx => concrete_neg_int P ctx ({xv[1]}) {rtc})"
            )
            has_non_trivial_op = True
            continue

        minv = re.match(r"^∀ ctx, om\.invert ctx (.+) = \.ok (\w+) (\w+)$", h_clean)
        if minv:
            rest = split_top_level_args(minv.group(1))
            if len(rest) != 2:
                return None
            x_tok, rt_tok = rest
            out_v, out_rt = minv.group(2), minv.group(3)
            t0 = x_tok.strip("()")
            if re.match(r"^arg\d+$", t0):
                if not ensure_arg(t0, "int"):
                    return None
            xv = parse_operand(x_tok, env)
            rtc = check_rt_expr(rt_tok)
            if not xv or not rtc or xv[0] != "int":
                return None
            res_expr = f"(-({xv[1]}) - 1)"
            env[out_v] = ("int", res_expr)
            val_assign[out_v] = fmt_val("int", res_expr)
            rt_assign[out_rt] = rtc
            hyp_terms.append(
                f"(fun ctx => concrete_invert_int P ctx ({xv[1]}) {rtc})"
            )
            has_non_trivial_op = True
            continue

        mtrue = re.match(
            r"^∀ ctx, om\.isTrue ctx (.+) = \.ok (true|false) (\w+)$", h_clean
        )
        if mtrue:
            want_b = mtrue.group(2)
            rest = split_top_level_args(mtrue.group(1))
            if len(rest) != 2:
                return None
            x_tok, rt_tok = rest
            out_rt = mtrue.group(3)
            t0 = x_tok.strip("()")
            if re.match(r"^arg\d+$", t0) and t0 not in env:
                if not ensure_arg(t0, "bool"):
                    return None
            xv = parse_operand(x_tok, env)
            rtc = check_rt_expr(rt_tok)
            if not xv or not rtc:
                return None
            rt_assign[out_rt] = rtc
            if xv[0] == "bool":
                if xv[1] in ("true", "false"):
                    if xv[1] != want_b:
                        return None
                    hyp_terms.append(
                        f"(fun ctx => concrete_isTrue_bool P ctx {want_b} {rtc})"
                    )
                else:
                    hname = f"htrue_{len(extra_props)}"
                    extra_props.append((hname, f"{xv[1]} = {want_b}"))
                    hyp_terms.append(
                        f"(fun ctx => by rw [{hname}]; exact concrete_isTrue_bool P ctx {want_b} {rtc})"
                    )
            elif xv[0] == "int":
                hname = f"htrue_{len(extra_props)}"
                extra_props.append((hname, f"({xv[1]} != 0) = {want_b}"))
                hyp_terms.append(
                    f"(fun ctx => by simpa [{hname}] using concrete_isTrue_int P ctx ({xv[1]}) {rtc})"
                )
            elif xv[0] == "none":
                if want_b != "false":
                    return None
                hyp_terms.append(f"(fun ctx => concrete_isTrue_none P ctx {rtc})")
            else:
                return None
            has_non_trivial_op = True
            continue

        # Any unhandled hypothesis shape -> skip this branch cleanly.
        return None

    # Ensure every val_var and rt_var in binder list has a concrete assignment!
    for rv in rt_vars:
        if rv not in rt_assign:
            return None
    for vv in val_vars:
        if vv not in val_assign:
            # Unused arg in fast[]? Assign int parameter if argN, else bail.
            if re.match(r"^arg\d+$", vv):
                ensure_arg(vv, "int")
            else:
                return None

    rt0 = strip_parens(ret_tok)
    if re.match(r"^arg\d+$", rt0) and rt0 not in env:
        ensure_arg(rt0, "int")
    ret_parsed = parse_operand(ret_tok, env)
    if not ret_parsed:
        return None
    ret_val_expr = fmt_val(ret_parsed[0], ret_parsed[1])

    final_rt = check_rt_expr(final_rt_raw)
    if not final_rt:
        return None

    # Must have at least one non-trivial op or branch guard or concrete arg return.
    if not has_non_trivial_op:
        # Pure constant/arg return — allowed only if tagged pure_const
        kind = "const"
    else:
        kind = "op"

    # Build theorem name and metadata
    base = spec_name[:-5]  # strip _spec
    wp_name = base + "_wp"
    code_name = base + "_code"
    if entry_meta:
        orig_id, py_file, py_fn = entry_meta
    else:
        orig_id, py_file, py_fn = base, f"Lib/{base}.py", base

    # Build projection path into `<ns>.<wp_name>`
    proj = ""
    if n_parts > 1:
        proj = ".2" * pi + (".1" if pi < n_parts - 1 else "")

    return {
        "kind": kind,
        "mod": mod,
        "ns": ns,
        "base": base,
        "wp_name": wp_name,
        "code_name": code_name,
        "proj": proj,
        "pi": pi,
        "n_parts": n_parts,
        "fuel_k": fuel_k,
        "rt_vars": rt_vars,
        "val_vars": val_vars,
        "rt_assign": rt_assign,
        "val_assign": val_assign,
        "used_arg_kinds": used_arg_kinds,
        "fast_args": fast_args,
        "size_guards": size_guards,
        "extra_props": extra_props,
        "hyp_terms": hyp_terms,
        "ret_val_expr": ret_val_expr,
        "final_rt": final_rt,
        "py_file": py_file,
        "py_fn": py_fn,
        "orig_id": orig_id,
    }


def main() -> None:
    files = sorted(glob.glob(os.path.join(BYTECODE_DIR, "Wave*.lean")))
    total_specs = 0
    total_pure_op_funcs = 0
    total_pure_const_funcs = 0
    op_candidates: list[dict] = []
    const_candidates: list[dict] = []

    for f in files:
        mod = os.path.basename(f)[:-5]
        txt = open(f).read()
        entries_map = parse_entries(txt)
        lines = txt.splitlines()
        ns = next((l.split()[1] for l in lines[:40] if l.startswith("namespace ")), f"PyLean.Bytecode.{mod}")
        i = 0
        while i < len(lines):
            m = re.match(r"def (\w+_spec) : Prop :=", lines[i])
            if m:
                total_specs += 1
                sn = m.group(1)
                j = i + 1
                while j < len(lines) and not lines[j].startswith("theorem "):
                    j += 1
                if j < len(lines) and (sn[:-5] + "_wp") in lines[j]:
                    body = "\n".join(lines[i + 1 : j]).strip()
                    parts = split_conjuncts(body)
                    meta = entries_map.get(sn[:-5] + "_wp")
                    got_op = False
                    got_const = False
                    for pi, p in enumerate(parts):
                        if "= .ok (" not in p or ".error" in p:
                            continue
                        if any(k in p for k in REAL_BAD_KEYS):
                            continue
                        cand = try_compile_branch(mod, ns, sn, pi, len(parts), p, meta)
                        if cand is None:
                            continue
                        if cand["kind"] == "op" and not got_op:
                            op_candidates.append(cand)
                            got_op = True
                            total_pure_op_funcs += 1
                            break
                        elif cand["kind"] == "const" and not got_const:
                            const_candidates.append(cand)
                            got_const = True
                i = j
            else:
                i += 1
        # count pure const funcs not in op_candidates

    op_bases = {c["base"] for c in op_candidates}
    const_only = [c for c in const_candidates if c["base"] not in op_bases]
    total_pure_const_funcs = len(const_only)

    print(f"Scanned {len(files)} Wave*.lean files ({total_specs} specs)")
    print(f"Compiled pure-op concrete Lib functions: {total_pure_op_funcs}")
    print(f"Compiled pure-const/arg concrete Lib functions: {total_pure_const_funcs}")
    print(f"Total 0-tok/fn bridgeable Lib functions: {total_pure_op_funcs + total_pure_const_funcs}")

    # Pick ALL pure-op candidates first (they have non-trivial arithmetic/cmp/bool specs!).
    # Limit module count? Group by mod to keep imports clean and fast.
    selected = list(op_candidates)
    if len(selected) < 60:
        # Sort const_only preferring modules already imported!
        imported_mods = {c["mod"] for c in selected}
        const_only.sort(key=lambda c: (0 if c["mod"] in imported_mods else 1, c["mod"], c["base"]))
        selected.extend(const_only[: 60 - len(selected)])
    # Also cap to keep Lean file compact and compile fast (target 60 functions across minimal modules).
    if len(selected) > 65:
        by_mod = Counter(c["mod"] for c in selected)
        selected.sort(key=lambda c: (-by_mod[c["mod"]], c["mod"], c["base"]))
        selected = selected[:65]

    mods = sorted({c["mod"] for c in selected})
    print(f"Selected {len(selected)} Lib functions ({sum(1 for c in selected if c['kind']=='op')} op, {sum(1 for c in selected if c['kind']=='const')} const) across {len(mods)} Wave modules")

    # Emit Lean file
    out: list[str] = []
    out.append("import PyLean.Tier2.ConcreteBridge")
    for mod in mods:
        out.append(f"import PyLean.Bytecode.{mod}")
    out.append("")
    out.append("/-!")
    out.append("PyLean.Tier2.LibBridges — Auto-generated Gap 5 Concrete `ObjModel` Bridges.")
    out.append("")
    out.append(f"Instantiates {len(selected)} real CPython 3.15.2 `Lib` bytecode WP theorems at")
    out.append("`concreteOM P` (`Proto.builtinOM P`) via `lawfulBuiltin_proven`, eliminating")
    out.append("all abstract `om : ObjModel` hypotheses at 0 LLM tokens per function.")
    out.append("Generated by `scripts/tier2/bridge_lib_specs.py`.")
    out.append("-/")
    out.append("")
    out.append("namespace PyLean.Tier2.LibBridges")
    out.append("")
    out.append("open PyLean.Registry")
    out.append("open PyLean.Bytecode")
    out.append("open PyLean.Bytecode.Uop")
    out.append("open PyLean.Bytecode.WP")
    out.append("open PyLean.Tier2.ConcreteBridge")
    out.append("")
    out.append("set_option linter.unusedVariables false")
    out.append("")

    entry_lines: list[str] = []
    for idx, c in enumerate(selected):
        tname = f"lib_{idx:02d}_{c['base']}"
        slug = re.sub(r"[^a-zA-Z0-9_-]", "-", c["orig_id"]).lower()
        eid = f"t2-lib-{idx:02d}"
        # binders
        binders = ["(P : Program)", "(f : Frame)", "(rt : Rt)"]
        for var in sorted(c["used_arg_kinds"].keys()):
            ty = "Int" if c["used_arg_kinds"][var] == "int" else "Bool"
            binders.append(f"({var}_v : {ty})")
        hyps = [
            "P[0]? = some WPDemo.trampolineCode",
            f"P[f.code]? = some {c['ns']}.{c['code_name']}",
            "f.instrPtr = 0",
            "f.stack = []",
            "f.owner = .thread",
            "0 < rt.pyRecursionRemaining",
            "rt.pendingExc = .null",
        ]
        for slot, var in c["fast_args"]:
            hyps.append(f"f.fast[{slot}]? = some {c['val_assign'][var]}")
        for sz in c["size_guards"]:
            hyps.append(f"{sz} < f.fast.size")
        for _, prop in c["extra_props"]:
            hyps.append(prop)
        concl = (
            f"∀ fuel : Nat, evalFrame P (concreteOM P) (fuel + {c['fuel_k']}) f none rt = "
            f".ok {c['ret_val_expr']} {{ {c['final_rt']} with pyRecursionRemaining := ({c['final_rt']}).pyRecursionRemaining + 1 }}"
        )
        out.append(f"def {tname}_spec : Prop :=")
        out.append(f"  ∀ {' '.join(binders)},")
        for h in hyps:
            out.append(f"    {h} →")
        out.append(f"    {concl}")
        out.append("")

        # Proof: apply exact conjunct of wp theorem.
        intro_names = ["P", "f", "rt"] + [f"{v}_v" for v in sorted(c["used_arg_kinds"].keys())]
        intro_names += ["h0", "hc", "hip", "hst", "hown", "hrec", "hexc"]
        intro_names += [f"hfast_{slot}" for slot, _ in c["fast_args"]]
        intro_names += [f"hsz_{sz}" for sz in c["size_guards"]]
        intro_names += [hn for hn, _ in c["extra_props"]]

        app_args = ["P", "(concreteOM P)", "f"]
        for rv in c["rt_vars"]:
            app_args.append(c["rt_assign"][rv])
        for vv in c["val_vars"]:
            app_args.append(c["val_assign"][vv])
        app_args += ["h0", "hc", "hip", "hst", "hown", "hrec", "hexc"]
        app_args += c["hyp_terms"]

        wp_ref = f"({c['ns']}.{c['wp_name']}{c['proj']})"
        out.append(f"theorem {tname}_thm : {tname}_spec := by")
        out.append(f"  intro {' '.join(intro_names)}")
        out.append(f"  exact {wp_ref} {' '.join(app_args)}")
        out.append("")

        # Clean pyFile & pyFn
        py_file = c["py_file"].replace('"', '\\"')
        py_fn = c["py_fn"].replace('"', '\\"')
        stmt = (
            f"Concrete ObjModel bridge of {py_fn} ({c['kind']}, "
            f"abstract om eliminated via lawfulBuiltin_proven)"
        )
        entry_lines.append(
            f"""  {{ id := "{eid}"
    pyFile := "{py_file}"
    pyFns := ["{py_fn}"]
    statement := "{stmt}"
    source := "lean/PyLean/Tier2/LibBridges.lean"
    status := .proven
    prop := ``{tname}_spec
    thm := some ``{tname}_thm }}"""
        )

    out.append(f"def bridgedCount : Nat := {len(selected)}")
    out.append("")
    out.append("def entries : List Entry := [")
    out.append(",\n".join(entry_lines))
    out.append("]")
    out.append("")
    out.append("end PyLean.Tier2.LibBridges")
    out.append("")

    with open(OUT_LEAN, "w") as fp:
        fp.write("\n".join(out))
    print(f"Wrote {OUT_LEAN} ({len(out)} lines)")


if __name__ == "__main__":
    main()
