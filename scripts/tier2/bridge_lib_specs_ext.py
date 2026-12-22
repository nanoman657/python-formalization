#!/usr/bin/env python3
"""bridge_lib_specs_ext.py — Wave 2b-2 (Gap 5 / B1): Sweep Wave*.lean into LibBridgesExt shards.

Zero LLM tokens per function: instantiates existing `bytecode_wp` theorems at
`concreteOM P` (when no `om.call` is needed) or `concreteOMExt P ext` (when host/C-ext
calls are present), eliminating all abstract `om : ObjModel` hypotheses via
`PyLean.Tier2.ConcreteBridgeExt`.
"""
from __future__ import annotations

import glob
import json
import os
import pathlib
import re
from collections import Counter, defaultdict

REPO = pathlib.Path(__file__).resolve().parents[2]
BYTECODE_DIR = REPO / "lean" / "PyLean" / "Bytecode"
OUT_DIR = REPO / "lean" / "PyLean" / "Tier2"
LIB_BRIDGES_OLD = OUT_DIR / "LibBridges.lean"
SUMMARY_PATH = REPO / "bench" / "lib_bridges_ext_summary.json"

MAX_PER_SHARD = 75
MAX_IMPORTS_PER_SHARD = 5
SUBCHUNK_SIZE = 20

OBJECT_METHODS = {
    "__init__", "__repr__", "__str__", "__eq__", "__ne__", "__hash__",
    "__setattr__", "__getattribute__", "__delattr__", "__init_subclass__",
}
SUP_BINOPS = {0, 1, 5, 7, 10, 12, 13, 14, 18, 20, 23, 25, 26}


def lean_str(s: str) -> str:
    return (
        '"'
        + s.replace("\\", "\\\\")
        .replace('"', '\\"')
        .replace("\n", "\\n")
        .replace("\r", "\\r")
        .replace("\t", "\\t")
        + '"'
    )


def strip_outer_parens(s: str) -> str:
    s = s.strip()
    while s.startswith("(") and s.endswith(")"):
        depth = 0
        in_str = False
        wrap = True
        i = 0
        while i < len(s) - 1:
            ch = s[i]
            if ch == '"' and (i == 0 or s[i - 1] != "\\"):
                in_str = not in_str
            elif not in_str:
                if ch in "([{":
                    depth += 1
                elif ch in ")]}":
                    depth -= 1
                if depth == 0:
                    wrap = False
                    break
            i += 1
        if wrap:
            s = s[1:-1].strip()
        else:
            break
    return s


def split_top_level_args(s: str) -> list[str]:
    """Split whitespace-separated Lean application tokens at bracket/paren depth 0."""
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
        elif ch in "([{":
            depth += 1
            cur.append(ch)
        elif ch in ")]}":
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


def split_top_level_eq(s: str) -> tuple[str, str] | None:
    """Split `lhs = rhs` at top level (ignoring `==`, `!=`, `≤`, `≥`, `:=`, `=>`)."""
    depth = 0
    in_str = False
    i = 0
    while i < len(s):
        ch = s[i]
        if ch == '"' and (i == 0 or s[i - 1] != "\\"):
            in_str = not in_str
        elif not in_str:
            if ch in "([{":
                depth += 1
            elif ch in ")]}":
                depth -= 1
            elif ch == "=" and depth == 0:
                prev = s[i - 1] if i > 0 else " "
                nxt = s[i + 1] if i + 1 < len(s) else " "
                if prev in (" ", "\t") and nxt in (" ", "\t"):
                    return (s[:i].strip(), s[i + 1 :].strip())
        i += 1
    return None


def parse_binders(header: str) -> list[tuple[str, str]]:
    """Parse `∀ (a b : T1) (c : T2),` into ordered list `[(name, type), ...]`."""
    s = header.strip()
    if not s.startswith("∀ "):
        return []
    s = s[2:].rstrip(",")
    out: list[tuple[str, str]] = []
    i = 0
    while i < len(s):
        while i < len(s) and s[i].isspace():
            i += 1
        if i >= len(s):
            break
        if s[i] == "(":
            depth = 1
            j = i + 1
            while j < len(s) and depth > 0:
                if s[j] == "(":
                    depth += 1
                elif s[j] == ")":
                    depth -= 1
                j += 1
            chunk = s[i + 1 : j - 1].strip()
            if ":" not in chunk:
                return []
            lhs, rhs = chunk.split(":", 1)
            ty = rhs.strip()
            for nm in lhs.split():
                out.append((nm, ty))
            i = j
        else:
            return []
    return out


def replace_ident_outside_strings(text: str, mapping: dict[str, str]) -> str:
    """Replace whole-word identifiers according to `mapping`, skipping string literals."""
    if not mapping:
        return text
    pat = re.compile(
        r'"(?:\\.|[^"\\])*"|\b(' + "|".join(re.escape(k) for k in sorted(mapping, key=len, reverse=True)) + r")\b"
    )
    # Guard against matching `.foo` field names or qualified `a.foo`
    def repl(m: re.Match[str]) -> str:
        ident = m.group(1)
        if ident is None:
            return m.group(0)
        start = m.start()
        if start > 0 and text[start - 1] == ".":
            return m.group(0)
        return mapping[ident]

    return pat.sub(repl, text)


def qual_val_arrays(text: str) -> str:
    """Add `: List Val` type ascription to untyped `[...].toArray` literals."""
    return re.sub(r"(\[[^\[\]]*\])\.toArray\b", r"(\1 : List Val).toArray", text)


def parse_existing_lib_bridges() -> set[tuple[str, str]]:
    """Return `(wave_mod, wp_thm_name)` already covered in `LibBridges.lean`."""
    out: set[tuple[str, str]] = set()
    if not LIB_BRIDGES_OLD.exists():
        return out
    txt = LIB_BRIDGES_OLD.read_text(encoding="utf-8")
    for m in re.finditer(r"PyLean\.Bytecode\.(Wave\w+)\.(w\w+_wp)", txt):
        out.add((m.group(1), m.group(2)))
    return out


def parse_entries(txt: str) -> dict[str, tuple[str, str, str]]:
    """Map `<wp_thm_name>` -> `(entry_id, pyFile, pyFn)`."""
    out: dict[str, tuple[str, str, str]] = {}
    for m in re.finditer(
        r'id\s*:=\s*"([^"]+)".*?pyFile\s*:=\s*"([^"]+)".*?pyFns\s*:=\s*\["([^"]+)"\].*?thm\s*:=\s*some\s*``(\w+)',
        txt,
        re.S,
    ):
        out[m.group(4)] = (m.group(1), m.group(2), m.group(3))
    return out


def split_conjuncts(body: str) -> list[str]:
    s = body.strip()
    if s.startswith("∀ "):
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


def proj_path(idx: int, total: int) -> str:
    if total == 1:
        return ""
    if idx == total - 1:
        return ".2" * idx
    return ".2" * idx + ".1"


def try_parse_ok_pair(rhs: str) -> tuple[str, str] | None:
    """Parse `.ok RES RTJ` into `(RES, RTJ)`."""
    rhs = rhs.strip()
    if not rhs.startswith(".ok "):
        return None
    toks = split_top_level_args(rhs[4:])
    if len(toks) != 2:
        return None
    return (strip_outer_parens(toks[0]), strip_outer_parens(toks[1]))


def is_fresh_rt_var(tok: str, rt_vars: set[str], unified_rt: dict[str, str]) -> bool:
    return bool(re.match(r"^rt\d+$", tok)) and tok in rt_vars and tok not in unified_rt


def is_plain_val_var(tok: str, val_vars: set[str]) -> bool:
    return bool(re.match(r"^[A-Za-z_]\w*$", tok)) and tok in val_vars


def is_simple_str_lit(tok: str) -> bool:
    return bool(re.match(r'^"(?:\\.|[^"\\])*"$', tok))


def unquote_str_lit(tok: str) -> str | None:
    try:
        return json.loads(tok)
    except Exception:
        return None


def resolve_map(tok: str, mapping: dict[str, str]) -> str:
    seen = set()
    cur = tok
    while cur in mapping and cur not in seen:
        seen.add(cur)
        cur = mapping[cur]
    return cur


def compile_branch(
    mod: str,
    ns: str,
    spec_name: str,
    pi: int,
    n_parts: int,
    branch: str,
    entry_meta: tuple[str, str, str] | None,
) -> dict | None:
    lines = [l.strip() for l in branch.splitlines() if l.strip()]
    if len(lines) < 9:
        return None
    header = lines[0]
    concl = lines[-1]
    if not header.startswith("∀ ") or not header.endswith(","):
        return None
    if not re.match(r"^∀ fuel : Nat, evalFrame P om \(fuel \+ \d+\) f none rt = \.ok ", concl):
        return None

    binders = parse_binders(header)
    if not binders:
        return None
    binder_names = [nm for nm, _ in binders]
    if "P" not in binder_names or "om" not in binder_names or "f" not in binder_names or "rt" not in binder_names:
        return None
    rt_vars = {nm for nm, ty in binders if ty == "Rt"}
    val_vars = {nm for nm, ty in binders if ty == "Val"}

    hyps = lines[1:-1]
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

    # Parse every hyp[7:] into a structured record.
    parsed: list[dict] = []
    unified_rt: dict[str, str] = {}
    self_sub: dict[str, str] = {}
    has_call = False
    mp_hyps: list[tuple[int, str, str]] = []  # (idx, M, RTI)
    if_hyps: list[tuple[int, str, str]] = []  # (idx, M, RTI)
    call_records: list[int] = []

    for idx, raw_h in enumerate(hyps[7:]):
        hs = strip_outer_parens(raw_h.rstrip("→").strip())
        # 1. Frame preamble passthroughs
        if re.match(r"^f\.fast\[\d+\]\? = some \w+$", hs):
            parsed.append({"kind": "pass", "text": hs})
            continue
        if re.match(r"^\d+ < f\.fast\.size$", hs):
            parsed.append({"kind": "pass", "text": hs})
            continue
        if re.match(r"^rt\d*\.pendingExc = \.null$", hs):
            parsed.append({"kind": "pass", "text": hs})
            continue

        # 2. ∀ ctx, om.<op> ...
        if hs.startswith("∀ ctx, "):
            eqp = split_top_level_eq(hs[len("∀ ctx, ") :])
            if eqp is None:
                return None
            lhs, rhs = eqp
            ltoks = split_top_level_args(lhs)
            okp = try_parse_ok_pair(rhs)
            if okp is None:
                return None
            res, rtj = okp
            head = ltoks[0] if ltoks else ""

            if head == "om.getAttr" and len(ltoks) == 5 and ltoks[1] == "ctx":
                obj = strip_outer_parens(ltoks[2])
                nm_tok = ltoks[3]
                rti = strip_outer_parens(ltoks[4])
                if not is_simple_str_lit(nm_tok):
                    return None
                nm_val = unquote_str_lit(nm_tok)
                if nm_val is None or nm_val in ("__class__", "__dict__") or nm_val in OBJECT_METHODS:
                    return None
                if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                    return None
                unified_rt[rtj] = rti
                parsed.append({"kind": "getattr", "obj": obj, "name": nm_tok, "res": res, "rti": rti, "rtj": rtj})
                continue

            if head == "om.getMethod" and len(ltoks) == 5 and ltoks[1] == "ctx":
                obj = strip_outer_parens(ltoks[2])
                nm_tok = ltoks[3]
                rti = strip_outer_parens(ltoks[4])
                if not is_simple_str_lit(nm_tok):
                    return None
                nm_val = unquote_str_lit(nm_tok)
                if nm_val is None or nm_val in ("__class__", "__dict__"):
                    return None
                rm = re.match(r"^([^,]+),\s*([^,]+)$", res)
                if not rm:
                    return None
                m_var = rm.group(1).strip()
                s_var = rm.group(2).strip()
                if not is_plain_val_var(s_var, val_vars) or s_var in self_sub:
                    return None
                if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                    return None
                unified_rt[rtj] = rti
                self_sub[s_var] = ".null"
                parsed.append({"kind": "getmethod", "obj": obj, "name": nm_tok, "m": m_var, "s": s_var, "rti": rti, "rtj": rtj})
                continue

            if head == "om.setAttr" and len(ltoks) == 6 and ltoks[1] == "ctx" and res == "()":
                obj = strip_outer_parens(ltoks[2])
                nm_tok = ltoks[3]
                val = strip_outer_parens(ltoks[4])
                rti = strip_outer_parens(ltoks[5])
                if not is_simple_str_lit(nm_tok):
                    return None
                nm_val = unquote_str_lit(nm_tok)
                if nm_val is None or nm_val in OBJECT_METHODS:
                    return None
                if not (re.match(r"^rt\d+$", rtj) and rtj in rt_vars):
                    return None
                parsed.append({"kind": "setattr", "obj": obj, "name": nm_tok, "val": val, "rti": rti, "rtj": rtj})
                continue

            if head == "om.call" and len(ltoks) == 6 and ltoks[1] == "ctx":
                fn = strip_outer_parens(ltoks[2])
                args = ltoks[3]
                kw = ltoks[4]
                rti = strip_outer_parens(ltoks[5])
                if not (re.match(r"^rt\d+$", rtj) and rtj in rt_vars):
                    return None
                has_call = True
                call_records.append(len(parsed))
                parsed.append({"kind": "call", "fn": fn, "args": args, "kw": kw, "res": res, "rti": rti, "rtj": rtj})
                continue

            if head == "om.isTrue" and len(ltoks) == 4 and ltoks[1] == "ctx" and res in ("true", "false"):
                v = strip_outer_parens(ltoks[2])
                rti = strip_outer_parens(ltoks[3])
                if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                    return None
                unified_rt[rtj] = rti
                parsed.append({"kind": "istrue", "v": v, "b": res, "rti": rti, "rtj": rtj})
                continue

            if head == "om.binaryOp" and len(ltoks) == 6 and ltoks[1] == "ctx" and re.match(r"^\d+$", ltoks[2]):
                nb = int(ltoks[2])
                if nb not in SUP_BINOPS:
                    return None
                lhs_op = ltoks[3]
                rhs_op = ltoks[4]
                rti = strip_outer_parens(ltoks[5])
                if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                    return None
                unified_rt[rtj] = rti
                parsed.append({"kind": "binop", "nb": nb, "l": lhs_op, "r": rhs_op, "res": res, "rti": rti, "rtj": rtj})
                continue

            if head == "evalCompareOp" and len(ltoks) == 6 and ltoks[1] == "om" and ltoks[2] == "ctx" and re.match(r"^\d+$", ltoks[3]):
                arg = int(ltoks[3])
                if (arg >> 5) >= 6:
                    return None
                lhs_op = ltoks[4]
                rhs_op = ltoks[5]
                # wait: evalCompareOp om ctx arg l r rt -> 7 tokens!
                return None

            if head == "evalCompareOp" and len(ltoks) == 7 and ltoks[1] == "om" and ltoks[2] == "ctx" and re.match(r"^\d+$", ltoks[3]):
                arg = int(ltoks[3])
                if (arg >> 5) >= 6:
                    return None
                lhs_op = ltoks[4]
                rhs_op = ltoks[5]
                rti = strip_outer_parens(ltoks[6])
                if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                    return None
                unified_rt[rtj] = rti
                parsed.append({"kind": "cmp", "arg": arg, "l": lhs_op, "r": rhs_op, "res": res, "rti": rti, "rtj": rtj})
                continue

            if head in ("om.negative", "om.invert") and len(ltoks) == 4 and ltoks[1] == "ctx":
                v = ltoks[2]
                rti = strip_outer_parens(ltoks[3])
                if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                    return None
                unified_rt[rtj] = rti
                parsed.append({"kind": "neg" if head == "om.negative" else "inv", "v": v, "res": res, "rti": rti, "rtj": rtj})
                continue

            return None

        # 3. loadGlobal
        mlg = re.match(
            r'^∀ e \(r : Regs\), r\.frame\.globals = f\.globals → r\.frame\.builtins = f\.builtins → r\.rt = (.+) → loadGlobal e ("(?:\\.|[^"\\])*") r = \.ok (\S+) \{ r with rt := (\S+) \}$',
            hs,
        )
        if mlg:
            rti = strip_outer_parens(mlg.group(1))
            nm_tok = mlg.group(2)
            res = strip_outer_parens(mlg.group(3))
            rtj = strip_outer_parens(mlg.group(4))
            if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                return None
            unified_rt[rtj] = rti
            parsed.append({"kind": "loadglobal", "name": nm_tok, "res": res, "rti": rti, "rtj": rtj})
            continue

        # 4. methodParts / isFunction
        mmp = re.match(r"^methodParts (.+) = \.ok none (.+)$", hs)
        if mmp:
            ltoks = split_top_level_args(mmp.group(1).strip())
            if len(ltoks) != 2:
                return None
            m_expr = strip_outer_parens(ltoks[0])
            rti = strip_outer_parens(ltoks[1])
            rtj = strip_outer_parens(mmp.group(2))
            if rti != rtj:
                return None
            mp_hyps.append((len(parsed), m_expr, rti))
            parsed.append({"kind": "mp", "m": m_expr, "rti": rti})
            continue

        mif = re.match(r"^isFunction (.+) = \.ok false (.+)$", hs)
        if mif:
            ltoks = split_top_level_args(mif.group(1).strip())
            if len(ltoks) != 2:
                return None
            m_expr = strip_outer_parens(ltoks[0])
            rti = strip_outer_parens(ltoks[1])
            rtj = strip_outer_parens(mif.group(2))
            if rti != rtj:
                return None
            if_hyps.append((len(parsed), m_expr, rti))
            parsed.append({"kind": "ifn", "m": m_expr, "rti": rti})
            continue

        # 5. Pure equality/inequality with no abstract ops
        if (
            (" = " in hs or " ≠ " in hs)
            and not any(k in hs for k in ("om.", "evalCompareOp", "loadGlobal", "methodParts", "isFunction", "∀ "))
        ):
            parsed.append({"kind": "pure", "text": hs})
            continue

        return None

    # Pair methodParts / isFunction with exact matching om.call
    # Check that unified_rt has no cycles and resolve transitively.
    rt_map: dict[str, str] = {}
    for k in unified_rt:
        cur = k
        seen = set()
        while cur in unified_rt:
            if cur in seen:
                return None
            seen.add(cur)
            cur = unified_rt[cur]
        # Replace inner unified rt vars inside composite expressions too
        rt_map[k] = cur
    # Fixpoint pass for composite expressions like `{ rt1 with ... }`
    for k in list(rt_map):
        rt_map[k] = qual_val_arrays(replace_ident_outside_strings(rt_map[k], rt_map))

    full_sub = dict(rt_map)
    full_sub.update(self_sub)

    def sub_expr(e: str) -> str:
        return qual_val_arrays(replace_ident_outside_strings(e, full_sub))

    def sub_rt(e: str) -> str:
        return qual_val_arrays(replace_ident_outside_strings(e, rt_map))

    # Reject any reference to an eliminated self var in `!= .null` or `≠ .null`
    for p in parsed:
        if p["kind"] == "pure":
            txt_p = p["text"]
            for s_var in self_sub:
                if re.search(rf"\b{re.escape(s_var)}\b", txt_p) and ("≠ .null" in txt_p or "!= .null" in txt_p or "≠ Val.null" in txt_p):
                    return None

    # Reject contradictory X = .none / X ≠ .none or ConcreteTruthy X true/false
    eq_none = set()
    ne_none = set()
    truthy_map: dict[tuple[str, str], set[str]] = defaultdict(set)
    for p in parsed:
        if p["kind"] == "pure":
            t = sub_expr(p["text"])
            m1 = re.match(r"^(\w+)\s*=\s*(?:Val)?\.none$", t)
            m2 = re.match(r"^(\w+)\s*≠\s*(?:Val)?\.none$", t)
            if m1:
                eq_none.add(m1.group(1))
            if m2:
                ne_none.add(m2.group(1))
        elif p["kind"] == "istrue":
            truthy_map[(sub_rt(p["rti"]), sub_expr(p["v"]))].add(p["b"])
    if eq_none & ne_none:
        return None
    if any(len(bs) > 1 for bs in truthy_map.values()):
        return None

    # Pair every methodParts and isFunction strictly to an om.call with matching callee & resolved rti
    call_name_by_idx: dict[int, str] = {}
    for ci, cidx in enumerate(call_records):
        call_name_by_idx[cidx] = f"hcall_{ci}"

    mp_target: dict[int, str] = {}
    for pidx, m_expr, rti in mp_hyps:
        sm, srti = sub_expr(m_expr), sub_rt(rti)
        matched = None
        for cidx in call_records:
            if cidx > pidx:
                cp = parsed[cidx]
                if sub_expr(cp["fn"]) == sm and sub_rt(cp["rti"]) == srti:
                    matched = call_name_by_idx[cidx]
                    break
        if matched is None:
            return None
        mp_target[pidx] = matched

    if_target: dict[int, str] = {}
    for pidx, m_expr, rti in if_hyps:
        sm, srti = sub_expr(m_expr), sub_rt(rti)
        matched = None
        for cidx in call_records:
            if cidx > pidx:
                cp = parsed[cidx]
                if sub_expr(cp["fn"]) == sm and sub_rt(cp["rti"]) == srti:
                    matched = call_name_by_idx[cidx]
                    break
        if matched is None:
            return None
        if_target[pidx] = matched

    # Also ensure every eliminated `rt` var wasn't kept as a binder by mistake, and drop `om`
    eliminated = set(rt_map.keys()) | set(self_sub.keys()) | {"om"}
    new_binders: list[str] = []
    for nm, ty in binders:
        if nm in eliminated:
            continue
        new_binders.append(f"({nm} : {ty})")
        if nm == "P" and has_call:
            new_binders.append("(ext : HostExt)")

    # Qualify `<base>_code` inside preamble & anywhere else
    def qual_code(s: str) -> str:
        return re.sub(r"\b(w\w+_code)\b", rf"{ns}.\1", s)

    # Build topological order of unified_rt for compact let-bindings inside proof
    rt_lets: list[tuple[str, str]] = []
    _vis: dict[str, int] = {}
    _rt_keys = set(unified_rt.keys())
    def _topo(k: str) -> None:
        st = _vis.get(k, 0)
        if st == 2:
            return
        if st == 1:
            raise ValueError("cycle")
        _vis[k] = 1
        rhs_raw = unified_rt[k]
        for dep in re.findall(r"\brt\d+\b", re.sub(r'"(?:\\.|[^"\\])*"', '""', rhs_raw)):
            if dep in _rt_keys:
                _topo(dep)
        _vis[k] = 2
        rt_lets.append((k, qual_val_arrays(replace_ident_outside_strings(rhs_raw, self_sub))))
    try:
        for _k in unified_rt:
            _topo(_k)
    except ValueError:
        return None

    def proof_rt(e: str) -> str:
        return qual_val_arrays(replace_ident_outside_strings(e, self_sub))

    preamble_hyps = [qual_code(h.rstrip("→").strip()) for h in hyps[:7]]
    new_hyps: list[str] = []
    intro_names: list[str] = ["h0", "hc", "hip", "hst", "hown", "hrec", "hexc"]
    exact_args: list[str] = ["h0", "hc", "hip", "hst", "hown", "hrec", "hexc"]

    suf = "Ext" if has_call else ""
    om_expr = "(concreteOMExt P ext)" if has_call else "(concreteOM P)"
    ext_arg = " ext" if has_call else ""

    wp_binder_args: list[str] = []
    for nm, _ty in binders:
        if nm == "om":
            wp_binder_args.append(om_expr)
        elif nm in self_sub:
            wp_binder_args.append(self_sub[nm])
        else:
            wp_binder_args.append(nm)

    call_counter = 0
    for pidx, p in enumerate(parsed):
        k = p["kind"]
        if k in ("pass", "pure"):
            hn = f"hp_{pidx}"
            new_hyps.append(sub_expr(p["text"]))
            intro_names.append(hn)
            exact_args.append(hn)
        elif k == "getattr":
            hn = f"hga_{pidx}"
            rti = sub_rt(p["rti"])
            prti = proof_rt(p["rti"])
            obj = sub_expr(p["obj"])
            nm_tok = p["name"]
            res = sub_expr(p["res"])
            new_hyps.append(f"ConcreteAttrRead ({rti}) ({obj}) {nm_tok} ({res})")
            intro_names.append(hn)
            exact_args.append(
                f"(fun ctx => concreteOM{suf}_getAttr_of_read P{ext_arg} ctx _ _ _ _ {hn})"
            )
        elif k == "getmethod":
            hn = f"hgm_{pidx}"
            rti = sub_rt(p["rti"])
            obj = sub_expr(p["obj"])
            nm_tok = p["name"]
            m_var = sub_expr(p["m"])
            new_hyps.append(f"ConcreteMethodRead ({rti}) ({obj}) {nm_tok} ({m_var})")
            intro_names.append(hn)
            exact_args.append(
                f"(fun ctx => concreteOM{suf}_getMethod_of_read P{ext_arg} ctx _ _ _ _ {hn})"
            )
        elif k == "setattr":
            hn = f"hsa_{pidx}"
            rti = sub_rt(p["rti"])
            rtj = sub_rt(p["rtj"])
            obj = sub_expr(p["obj"])
            nm_tok = p["name"]
            val = sub_expr(p["val"])
            new_hyps.append(f"ConcreteAttrWrite ({rti}) ({rtj}) ({obj}) {nm_tok} ({val})")
            intro_names.append(hn)
            exact_args.append(
                f"(fun ctx => concreteOM{suf}_setAttr_of_write P{ext_arg} ctx _ _ _ _ _ {hn})"
            )
        elif k == "call":
            hn = call_name_by_idx[pidx]
            rti = sub_rt(p["rti"])
            rtj = sub_rt(p["rtj"])
            fn = sub_expr(p["fn"])
            args = sub_expr(p["args"])
            kw = sub_expr(p["kw"])
            res = sub_expr(p["res"])
            new_hyps.append(f"ConcreteExtCall ext ({fn}) ({args}) ({kw}) ({rti}) ({rtj}) ({res})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt_call_of_ext P ext ctx {hn})")
            call_counter += 1
        elif k == "loadglobal":
            hn = f"hlg_{pidx}"
            rti = sub_rt(p["rti"])
            nm_tok = p["name"]
            res = sub_expr(p["res"])
            new_hyps.append(f"ConcreteGlobalRead ({rti}) f {nm_tok} ({res})")
            intro_names.append(hn)
            exact_args.append(f"(concrete_loadGlobal_of_read _ _ _ _ {hn})")
        elif k == "istrue":
            hn = f"htr_{pidx}"
            rti = sub_rt(p["rti"])
            v = sub_expr(p["v"])
            b = p["b"]
            new_hyps.append(f"ConcreteTruthy ({rti}) ({v}) {b}")
            intro_names.append(hn)
            exact_args.append(
                f"(fun ctx => concreteOM{suf}_isTrue_of_truthy P{ext_arg} ctx _ _ _ {hn})"
            )
        elif k == "binop":
            hn = f"hbo_{pidx}"
            rti = sub_rt(p["rti"])
            nb = p["nb"]
            l = sub_expr(p["l"])
            r = sub_expr(p["r"])
            res = sub_expr(p["res"])
            new_hyps.append(f"ConcreteBinOp ({rti}) {nb} ({l}) ({r}) ({res})")
            intro_names.append(hn)
            exact_args.append(
                f"(fun ctx => concreteOM{suf}_binaryOp_of_op P{ext_arg} ctx _ _ _ _ _ {hn})"
            )
        elif k == "cmp":
            hn = f"hcm_{pidx}"
            rti = sub_rt(p["rti"])
            arg = p["arg"]
            l = sub_expr(p["l"])
            r = sub_expr(p["r"])
            res = sub_expr(p["res"])
            new_hyps.append(f"ConcreteCompare {arg} ({l}) ({r}) ({res})")
            intro_names.append(hn)
            exact_args.append(
                f"(fun ctx => concreteOM{suf}_evalCompareOp_of_cmp P{ext_arg} ctx _ _ _ _ _ {hn})"
            )
        elif k == "neg":
            hn = f"hng_{pidx}"
            rti = sub_rt(p["rti"])
            v = sub_expr(p["v"])
            res = sub_expr(p["res"])
            new_hyps.append(f"ConcreteNeg ({v}) ({res})")
            intro_names.append(hn)
            exact_args.append(
                f"(fun ctx => concreteOM{suf}_negative_of_neg P{ext_arg} ctx _ _ _ {hn})"
            )
        elif k == "inv":
            hn = f"hiv_{pidx}"
            rti = sub_rt(p["rti"])
            v = sub_expr(p["v"])
            res = sub_expr(p["res"])
            new_hyps.append(f"ConcreteInv ({v}) ({res})")
            intro_names.append(hn)
            exact_args.append(
                f"(fun ctx => concreteOM{suf}_invert_of_inv P{ext_arg} ctx _ _ _ {hn})"
            )
        elif k == "mp":
            exact_args.append(f"(concreteExtCall_methodParts {mp_target[pidx]} _)")
        elif k == "ifn":
            exact_args.append(f"(concreteExtCall_isFunction {if_target[pidx]} _)")
        else:
            return None

    new_concl = concl.replace("evalFrame P om ", f"evalFrame P {om_expr} ", 1)
    new_concl = sub_expr(new_concl)
    new_concl = qual_code(new_concl)
    # Remove possible stray trailing `)` from `split_conjuncts`
    while new_concl.count(")") > new_concl.count("(") and new_concl.endswith(")"):
        new_concl = new_concl[:-1]

    # Final safety guard: zero bare `om` identifiers outside strings in spec
    full_spec_check = "\n".join(new_binders + preamble_hyps + new_hyps + [new_concl])
    stripped_no_str = re.sub(r'"(?:\\.|[^"\\])*"', '""', full_spec_check)
    if re.search(r"\bom\b", stripped_no_str):
        return None
    # Also ensure no stray eliminated variable remains
    for ev in list(rt_map.keys()) + list(self_sub.keys()):
        if re.search(rf"(?<!\.)\b{re.escape(ev)}\b", stripped_no_str):
            return None

    # Exact intro list matches new_binders (dropping `om`, keeping `ext` if has_call) + intro_names
    intro_binders: list[str] = []
    for nm, ty in binders:
        if nm in eliminated:
            continue
        intro_binders.append(nm)
        if nm == "P" and has_call:
            intro_binders.append("ext")

    proj = proj_path(pi, n_parts)
    wp_name = spec_name[:-5] + "_wp"
    py_file = entry_meta[1] if entry_meta else "Lib"
    py_fn = entry_meta[2] if entry_meta else spec_name[:-5]

    return {
        "wave_mod": mod,
        "ns": ns,
        "spec_name": spec_name,
        "wp_name": wp_name,
        "proj": proj,
        "has_call": has_call,
        "py_file": py_file,
        "py_fn": py_fn,
        "new_binders": new_binders,
        "intro_binders": intro_binders,
        "preamble_hyps": preamble_hyps,
        "new_hyps": new_hyps,
        "new_concl": new_concl,
        "intro_names": intro_names,
        "wp_binder_args": wp_binder_args,
        "exact_args": exact_args,
        "rt_lets": rt_lets,
    }


def collect_bridges() -> tuple[list[dict], dict[str, int]]:
    already = parse_existing_lib_bridges()
    bridges: list[dict] = []
    stats = Counter()
    wave_files = sorted(glob.glob(str(BYTECODE_DIR / "Wave*.lean")))
    for path in wave_files:
        mod = os.path.basename(path)[:-5]
        txt = open(path, encoding="utf-8").read()
        mns = re.search(r"^namespace\s+([\w.]+)", txt, re.M)
        if not mns:
            continue
        ns = mns.group(1)
        entries = parse_entries(txt)
        parts = txt.split("\ndef ")
        for p in parts[1:]:
            mhead = re.match(r"^(w\w+_spec)\s*:\s*Prop\s*:=\s*\n", p)
            if not mhead:
                continue
            spec_name = mhead.group(1)
            wp_name = spec_name[:-5] + "_wp"
            stats["specs_seen"] += 1
            if (mod, wp_name) in already:
                stats["skipped_in_lib_bridges_old"] += 1
                continue
            body_end = p.find("\n\ntheorem ")
            if body_end < 0:
                continue
            body = p[mhead.end() : body_end]
            conjs = split_conjuncts(body)
            best = None
            for pi, c in enumerate(conjs):
                cand = compile_branch(mod, ns, spec_name, pi, len(conjs), c, entries.get(wp_name))
                if cand is None:
                    continue
                if best is None:
                    best = cand
                elif best["has_call"] and not cand["has_call"]:
                    best = cand
                elif best["has_call"] == cand["has_call"] and len(cand["new_hyps"]) < len(best["new_hyps"]):
                    best = cand
            if best is not None:
                bridges.append(best)
                stats["bridged"] += 1
                stats["pure_concreteOM" if not best["has_call"] else "concreteOMExt"] += 1
            else:
                stats["not_bridged"] += 1
    bridges.sort(key=lambda b: (b["wave_mod"], b["spec_name"]))
    return bridges, dict(stats)


def pack_shards(bridges: list[dict]) -> list[list[dict]]:
    shards: list[list[dict]] = []
    cur: list[dict] = []
    cur_mods: set[str] = set()
    for b in bridges:
        wm = b["wave_mod"]
        new_mods = cur_mods | {wm}
        if cur and (len(cur) >= MAX_PER_SHARD or len(new_mods) > MAX_IMPORTS_PER_SHARD):
            shards.append(cur)
            cur = [b]
            cur_mods = {wm}
        else:
            cur.append(b)
            cur_mods = new_mods
    if cur:
        shards.append(cur)
    return shards


def emit_shards(shards: list[list[dict]]) -> list[dict]:
    for stale in OUT_DIR.glob("LibBridgesExt*.lean"):
        stale.unlink()
    meta: list[dict] = []
    for idx, ch in enumerate(shards, 1):
        mod_name = f"LibBridgesExt{idx}"
        imports = sorted({b["wave_mod"] for b in ch})
        lines = [
            "import PyLean.Tier2.ConcreteBridgeExt",
            *[f"import PyLean.Bytecode.{m}" for m in imports],
            "",
            f"/-!",
            f"PyLean.Tier2.{mod_name} — Auto-generated Gap 5 Concrete `ObjModel` Bridges (Shard {idx}, {len(ch)} real `Lib` functions).",
            f"Eliminates abstract `om : ObjModel` at 0 LLM tokens/function via `ConcreteBridgeExt`.",
            f"-/",
            "",
            f"namespace PyLean.Tier2.{mod_name}",
            "",
            "open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP",
            "open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt",
            "",
            "set_option linter.unusedVariables false",
            "",
        ]
        for i, b in enumerate(ch):
            all_hyps = b["preamble_hyps"] + b["new_hyps"]
            lines.append(f"private def b_{i}_spec : Prop :=")
            lines.append(f"  ∀ {' '.join(b['new_binders'])},")
            for h in all_hyps:
                lines.append(f"    ({h}) →")
            lines.append(f"    {b['new_concl']}")
            lines.append(f"private theorem b_{i}_thm : b_{i}_spec := by")
            lines.append(f"  intro {' '.join(b['intro_binders'])} {' '.join(b['intro_names'])}")
            for rk, rrhs in b["rt_lets"]:
                lines.append(f"  let {rk} := {rrhs}")
            lines.append(
                f"  have hw := ({b['ns']}.{b['wp_name']}{b['proj']}) {' '.join(b['wp_binder_args'])}"
            )
            lines.append(f"  exact hw {' '.join(b['exact_args'])}")
            lines.append("")

        # Chunk conjunctions in groups of SUBCHUNK_SIZE for shallow elaboration
        sub_ranges = [range(s, min(s + SUBCHUNK_SIZE, len(ch))) for s in range(0, len(ch), SUBCHUNK_SIZE)]
        for si, rng in enumerate(sub_ranges):
            items = list(rng)
            sp = f"b_{items[-1]}_spec"
            tm = f"b_{items[-1]}_thm"
            for j in reversed(items[:-1]):
                sp = f"b_{j}_spec ∧ ({sp})"
                tm = f"⟨b_{j}_thm, {tm}⟩"
            lines.append(f"private def chunk_{si}_spec : Prop := {sp}")
            lines.append(f"private theorem chunk_{si}_thm : chunk_{si}_spec := {tm}")
            lines.append("")

        full_sp = f"chunk_{len(sub_ranges) - 1}_spec"
        full_tm = f"chunk_{len(sub_ranges) - 1}_thm"
        for si in range(len(sub_ranges) - 2, -1, -1):
            full_sp = f"chunk_{si}_spec ∧ ({full_sp})"
            full_tm = f"⟨chunk_{si}_thm, {full_tm}⟩"

        pure_cnt = sum(1 for b in ch if not b["has_call"])
        ext_cnt = len(ch) - pure_cnt
        lines += [
            f"def shard{idx}_bridge_count : Nat := {len(ch)}",
            f"def shard{idx}_bridge_spec : Prop := {full_sp}",
            f"theorem shard{idx}_bridge_thm : shard{idx}_bridge_spec := {full_tm}",
            "",
            "def entries : List Entry := [",
            f'  {{ id := "t2-lib-bridge-ext-shard-{idx}"',
            f'    pyFile := {lean_str(ch[0]["py_file"])}',
            f'    pyFns := ["libBridgesExt_shard_{idx}"]',
            f'    statement := "Concrete ObjModel bridges for {len(ch)} real Lib functions ({pure_cnt} pure concreteOM, {ext_cnt} concreteOMExt)"',
            f'    source := "lean/PyLean/Tier2/{mod_name}.lean"',
            "    status := .proven",
            f"    prop := ``shard{idx}_bridge_spec",
            f"    thm := some ``shard{idx}_bridge_thm }}",
            "]",
            "",
            f"end PyLean.Tier2.{mod_name}",
            "",
        ]
        (OUT_DIR / f"{mod_name}.lean").write_text("\n".join(lines), encoding="utf-8")
        meta.append(
            {
                "module": mod_name,
                "count": len(ch),
                "pure_concreteOM": pure_cnt,
                "concreteOMExt": ext_cnt,
                "imports": imports,
            }
        )
    return meta


def main() -> None:
    bridges, stats = collect_bridges()
    shards = pack_shards(bridges)
    meta = emit_shards(shards)
    summary = {
        "total_bridged": len(bridges),
        "pure_concreteOM": stats.get("pure_concreteOM", 0),
        "concreteOMExt": stats.get("concreteOMExt", 0),
        "skipped_in_lib_bridges_old": stats.get("skipped_in_lib_bridges_old", 0),
        "not_bridged": stats.get("not_bridged", 0),
        "specs_seen": stats.get("specs_seen", 0),
        "shards": len(meta),
        "per_shard": meta,
    }
    SUMMARY_PATH.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    print(
        "LIB_BRIDGES_EXT_SWEEP:",
        json.dumps({k: v for k, v in summary.items() if k != "per_shard"}),
    )
    print(f"Summary written to {SUMMARY_PATH}")


if __name__ == "__main__":
    main()
