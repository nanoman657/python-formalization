#!/usr/bin/env python3
"""bridge_lib_specs_ext2.py — Extended Wave*.lean -> LibBridgesExt60..N sweep.

Non-destructive extension of `bridge_lib_specs_ext.py` targeting
`PyLean.Tier2.ConcreteBridgeExt2` (`concreteOMExt2 P ext`).

Safety invariants:
  * NEVER modifies or deletes `LibBridges.lean` or `LibBridgesExt1..59.lean`.
  * Emits ONLY `LibBridgesExt{k}.lean` with `k >= 60` plus `LibBridgesExt2All.lean`.
  * Strictly prefers `.ok` normal-return conjuncts over `.error` conjuncts.
  * Supports `--dry-run` (zero file writes/deletions) and `--limit-shards N`.
"""
from __future__ import annotations

import argparse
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
SUMMARY_PATH = REPO / "bench" / "lib_bridges_ext2_summary.json"

START_SHARD_IDX = 60
MAX_PER_SHARD = 75
MAX_IMPORTS_PER_SHARD = 5
SUBCHUNK_SIZE = 20

OBJECT_METHODS = {
    "__init__", "__repr__", "__str__", "__eq__", "__ne__", "__hash__",
    "__setattr__", "__getattribute__", "__delattr__", "__init_subclass__",
}
CMP_ORDER_OPS = {0, 1, 4, 5}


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
    while s.startswith("(") and s.endswith(")") and s != "()":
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
    if not mapping:
        return text
    pat = re.compile(
        r'"(?:\\.|[^"\\])*"|\b(' + "|".join(re.escape(k) for k in sorted(mapping, key=len, reverse=True)) + r")\b"
    )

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
    return re.sub(r"(\[[^\[\]]*\])\.toArray\b", r"(\1 : List Val).toArray", text)


def parse_existing_bridges() -> set[tuple[str, str]]:
    """Read `LibBridges.lean` and `LibBridgesExt1..59.lean` without modifying them."""
    out: set[tuple[str, str]] = set()
    sources: list[pathlib.Path] = []
    if LIB_BRIDGES_OLD.exists():
        sources.append(LIB_BRIDGES_OLD)
    for p in sorted(OUT_DIR.glob("LibBridgesExt*.lean")):
        m = re.fullmatch(r"LibBridgesExt(\d+)\.lean", p.name)
        if m and int(m.group(1)) < START_SHARD_IDX:
            sources.append(p)
    for src in sources:
        txt = src.read_text(encoding="utf-8")
        for m in re.finditer(r"PyLean\.Bytecode\.(Wave\w+)\.(w\w+_wp)", txt):
            out.add((m.group(1), m.group(2)))
    return out


def parse_entries(txt: str) -> dict[str, tuple[str, str, str]]:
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
    rhs = rhs.strip()
    if not rhs.startswith(".ok "):
        return None
    toks = split_top_level_args(rhs[4:])
    if len(toks) != 2:
        return None
    return (strip_outer_parens(toks[0]), strip_outer_parens(toks[1]))


def try_parse_err_pair(rhs: str) -> tuple[str, str] | None:
    rhs = rhs.strip()
    if not rhs.startswith(".error "):
        return None
    toks = split_top_level_args(rhs[7:])
    if len(toks) != 2:
        return None
    err_tok = strip_outer_parens(toks[0])
    if not err_tok.startswith(".exc "):
        return None
    ev = strip_outer_parens(err_tok[5:])
    rtj = strip_outer_parens(toks[1])
    return (ev, rtj)


def is_fresh_rt_var(tok: str, rt_vars: set[str], unified_rt: dict[str, str]) -> bool:
    return bool(re.match(r"^rt\d+$", tok)) and tok in rt_vars and tok not in unified_rt


def is_rt_var(tok: str, rt_vars: set[str]) -> bool:
    return bool(re.match(r"^rt\d+$", tok)) and tok in rt_vars


def is_plain_val_var(tok: str, val_vars: set[str]) -> bool:
    return bool(re.match(r"^[A-Za-z_]\w*$", tok)) and tok in val_vars


def is_simple_str_lit(tok: str) -> bool:
    return bool(re.match(r'^"(?:\\.|[^"\\])*"$', tok))


def unquote_str_lit(tok: str) -> str | None:
    try:
        return json.loads(tok)
    except Exception:
        return None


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

    is_ok_concl = bool(re.match(r"^∀ fuel : Nat, evalFrame P om \(fuel \+ \d+\) f none rt = \.ok ", concl))
    is_err_concl = bool(re.match(r"^∀ fuel : Nat, evalFrame P om \(fuel \+ \d+\) f none rt = \.error ", concl))
    if not (is_ok_concl or is_err_concl):
        return None

    binders = parse_binders(header)
    if not binders:
        return None
    binder_names = [nm for nm, _ in binders]
    if not all(k in binder_names for k in ("P", "om", "f", "rt")):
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

    parsed: list[dict] = []
    unified_rt: dict[str, str] = {}
    self_sub: dict[str, str] = {}
    has_ext = False
    mp_hyps: list[tuple[int, str, str]] = []
    if_hyps: list[tuple[int, str, str]] = []
    call_records: list[tuple[int, bool]] = []  # (pidx, is_err)

    for raw_h in hyps[7:]:
        hs = strip_outer_parens(raw_h.rstrip("→").strip())

        # 1. Frame preamble passthroughs
        if (
            re.match(r"^f\.fast\[\d+\]\? = some \w+$", hs)
            or re.match(r"^\d+ < f\.fast\.size$", hs)
            or re.match(r"^rt\d*\.pendingExc = \.null$", hs)
        ):
            parsed.append({"kind": "pass", "text": hs})
            continue

        # 2. `((om.isLazyImport (v) : RM Bool) (rti) = .ok b (rtj))` or `.error (.exc ev) rtj`
        mlz = re.match(r"^\(om\.isLazyImport (.+) : RM Bool\)\s+(.+)$", hs)
        if mlz:
            eqp = split_top_level_eq(hs)
            if eqp is None:
                return None
            lhs_l, rhs_l = eqp
            lt_l = split_top_level_args(strip_outer_parens(lhs_l))
            if len(lt_l) < 2:
                return None
            rti = strip_outer_parens(lt_l[-1])
            head_l = strip_outer_parens(" ".join(lt_l[:-1]))
            mhl = re.match(r"^om\.isLazyImport\s+(.+)\s*:\s*RM Bool$", head_l)
            if not mhl:
                return None
            v_expr = strip_outer_parens(mhl.group(1))
            okp = try_parse_ok_pair(rhs_l)
            errp = try_parse_err_pair(rhs_l)
            if okp is not None and okp[0] in ("true", "false"):
                has_ext = True
                parsed.append({"kind": "islazy", "v": v_expr, "b": okp[0], "rti": rti, "rtj": okp[1]})
                continue
            if errp is not None:
                has_ext = True
                parsed.append({"kind": "islazy_err", "v": v_expr, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                continue
            return None

        # 3. `∀ ctx (fr : Frame), om.importName ...` / `∀ ctx fr, om.intrinsic1 ...`
        minm = re.match(r"^∀ ctx (?:\(fr : Frame\)|fr),\s*(.+)$", hs)
        if minm:
            eqp = split_top_level_eq(minm.group(1))
            if eqp is None:
                return None
            lhs, rhs = eqp
            ltoks = split_top_level_args(lhs)
            head = ltoks[0] if ltoks else ""
            okp = try_parse_ok_pair(rhs)
            errp = try_parse_err_pair(rhs)
            if head == "om.importName" and len(ltoks) == 7 and ltoks[1] == "ctx" and ltoks[2] == "fr":
                nm_tok, fl_tok, lv_tok, rti = ltoks[3], strip_outer_parens(ltoks[4]), strip_outer_parens(ltoks[5]), strip_outer_parens(ltoks[6])
                if not is_simple_str_lit(nm_tok):
                    return None
                if okp is not None:
                    has_ext = True
                    parsed.append({"kind": "importname", "name": nm_tok, "fl": fl_tok, "lv": lv_tok, "res": okp[0], "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "importname_err", "name": nm_tok, "fl": fl_tok, "lv": lv_tok, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue
            if head == "om.intrinsic1" and len(ltoks) == 6 and ltoks[1] == "ctx" and ltoks[2] == "fr":
                n_tok, v_tok, rti = ltoks[3], strip_outer_parens(ltoks[4]), strip_outer_parens(ltoks[5])
                if okp is not None:
                    has_ext = True
                    parsed.append({"kind": "intrinsic1", "n": n_tok, "v": v_tok, "res": okp[0], "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "intrinsic1_err", "n": n_tok, "v": v_tok, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue
            return None

        # 4. `∀ e, (dictFromItems e (([] : List Val)) (d) : RM Unit) (rti) = .ok () rtj`
        mdf = re.match(
            r"^∀ e,\s*\(dictFromItems e \(\(\[\] : List Val\)\) \((.+)\) : RM Unit\)\s+\((.+)\)\s*=\s*\.ok \(\)\s+(\S+)$",
            hs,
        )
        if mdf:
            rti = strip_outer_parens(mdf.group(2))
            rtj = strip_outer_parens(mdf.group(3))
            if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                return None
            unified_rt[rtj] = rti
            parsed.append({"kind": "dictfromitems_nil"})
            continue

        # 5. `∀ ctx, ...`
        if hs.startswith("∀ ctx, "):
            eqp = split_top_level_eq(hs[len("∀ ctx, ") :])
            if eqp is None:
                return None
            lhs, rhs = eqp
            ltoks = split_top_level_args(lhs)
            okp = try_parse_ok_pair(rhs)
            errp = try_parse_err_pair(rhs)
            head = ltoks[0] if ltoks else ""
            if okp is None and errp is None:
                return None

            if head == "om.getAttr" and len(ltoks) == 5 and ltoks[1] == "ctx":
                obj, nm_tok, rti = strip_outer_parens(ltoks[2]), ltoks[3], strip_outer_parens(ltoks[4])
                if not is_simple_str_lit(nm_tok):
                    return None
                nm_val = unquote_str_lit(nm_tok)
                if nm_val is None or nm_val in OBJECT_METHODS:
                    return None
                if okp is not None:
                    res, rtj = okp
                    if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                        return None
                    unified_rt[rtj] = rti
                    parsed.append({"kind": "getattr", "obj": obj, "name": nm_tok, "res": res, "rti": rti, "rtj": rtj})
                    continue
                if errp is not None:
                    if nm_val in ("__class__", "__dict__"):
                        return None
                    ev, rtj = errp
                    if not is_rt_var(rtj, rt_vars):
                        return None
                    parsed.append({"kind": "getattr_err", "obj": obj, "name": nm_tok, "ev": ev, "rti": rti, "rtj": rtj})
                    continue

            if head == "om.getMethod" and len(ltoks) == 5 and ltoks[1] == "ctx":
                obj, nm_tok, rti = strip_outer_parens(ltoks[2]), ltoks[3], strip_outer_parens(ltoks[4])
                if not is_simple_str_lit(nm_tok):
                    return None
                nm_val = unquote_str_lit(nm_tok)
                if nm_val is None or nm_val in ("__class__", "__dict__"):
                    return None
                if okp is not None:
                    res, rtj = okp
                    rm = re.match(r"^([^,]+),\s*([^,]+)$", res)
                    if not rm:
                        return None
                    m_var, s_var = rm.group(1).strip(), rm.group(2).strip()
                    if not is_plain_val_var(s_var, val_vars) or s_var in self_sub:
                        return None
                    if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                        return None
                    unified_rt[rtj] = rti
                    self_sub[s_var] = ".null"
                    parsed.append({"kind": "getmethod", "obj": obj, "name": nm_tok, "m": m_var, "s": s_var, "rti": rti, "rtj": rtj})
                    continue
                if errp is not None:
                    if nm_val in OBJECT_METHODS:
                        return None
                    ev, rtj = errp
                    if not is_rt_var(rtj, rt_vars):
                        return None
                    parsed.append({"kind": "getmethod_err", "obj": obj, "name": nm_tok, "ev": ev, "rti": rti, "rtj": rtj})
                    continue

            if head == "om.setAttr" and len(ltoks) == 6 and ltoks[1] == "ctx":
                obj, nm_tok, val, rti = strip_outer_parens(ltoks[2]), ltoks[3], strip_outer_parens(ltoks[4]), strip_outer_parens(ltoks[5])
                if not is_simple_str_lit(nm_tok):
                    return None
                nm_val = unquote_str_lit(nm_tok)
                if nm_val is None or nm_val in OBJECT_METHODS:
                    return None
                if okp is not None and okp[0] == "()":
                    if not is_rt_var(okp[1], rt_vars):
                        return None
                    parsed.append({"kind": "setattr", "obj": obj, "name": nm_tok, "val": val, "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    if not is_rt_var(errp[1], rt_vars):
                        return None
                    parsed.append({"kind": "setattr_err", "obj": obj, "name": nm_tok, "val": val, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.delAttr" and len(ltoks) == 5 and ltoks[1] == "ctx":
                obj, nm_tok, rti = strip_outer_parens(ltoks[2]), ltoks[3], strip_outer_parens(ltoks[4])
                if not is_simple_str_lit(nm_tok):
                    return None
                if okp is not None and okp[0] == "()":
                    has_ext = True
                    parsed.append({"kind": "delattr", "obj": obj, "name": nm_tok, "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "delattr_err", "obj": obj, "name": nm_tok, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.call" and len(ltoks) == 6 and ltoks[1] == "ctx":
                fn, args, kw, rti = strip_outer_parens(ltoks[2]), ltoks[3], ltoks[4], strip_outer_parens(ltoks[5])
                if okp is not None:
                    if not is_rt_var(okp[1], rt_vars):
                        return None
                    has_ext = True
                    call_records.append((len(parsed), False))
                    parsed.append({"kind": "call", "fn": fn, "args": args, "kw": kw, "res": okp[0], "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    if not is_rt_var(errp[1], rt_vars):
                        return None
                    has_ext = True
                    call_records.append((len(parsed), True))
                    parsed.append({"kind": "call_err", "fn": fn, "args": args, "kw": kw, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.callDict" and len(ltoks) == 6 and ltoks[1] == "ctx":
                fn, args, kw, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4]), strip_outer_parens(ltoks[5])
                if okp is not None:
                    has_ext = True
                    parsed.append({"kind": "calldict", "fn": fn, "args": args, "kw": kw, "res": okp[0], "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "calldict_err", "fn": fn, "args": args, "kw": kw, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.isTrue" and len(ltoks) == 4 and ltoks[1] == "ctx":
                v, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3])
                if okp is not None and okp[0] in ("true", "false"):
                    res, rtj = okp
                    if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                        return None
                    unified_rt[rtj] = rti
                    parsed.append({"kind": "istrue", "v": v, "b": res, "rti": rti, "rtj": rtj})
                    continue
                if errp is not None:
                    parsed.append({"kind": "istrue_err", "v": v, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.binaryOp" and len(ltoks) == 6 and ltoks[1] == "ctx" and re.match(r"^\d+$", ltoks[2]):
                nb = int(ltoks[2])
                if nb > 26:
                    return None
                lhs_op, rhs_op, rti = strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4]), strip_outer_parens(ltoks[5])
                if okp is not None:
                    res, rtj = okp
                    if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                        return None
                    unified_rt[rtj] = rti
                    parsed.append({"kind": "binop", "nb": nb, "l": lhs_op, "r": rhs_op, "res": res, "rti": rti, "rtj": rtj})
                    continue
                if errp is not None:
                    parsed.append({"kind": "binop_err", "nb": nb, "l": lhs_op, "r": rhs_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "evalCompareOp" and len(ltoks) == 7 and ltoks[1] == "om" and ltoks[2] == "ctx" and re.match(r"^\d+$", ltoks[3]):
                arg = int(ltoks[3])
                op = arg >> 5
                if op >= 6:
                    return None
                lhs_op, rhs_op, rti = strip_outer_parens(ltoks[4]), strip_outer_parens(ltoks[5]), strip_outer_parens(ltoks[6])
                if okp is not None:
                    res, rtj = okp
                    if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                        return None
                    unified_rt[rtj] = rti
                    parsed.append({"kind": "cmp", "arg": arg, "l": lhs_op, "r": rhs_op, "res": res, "rti": rti, "rtj": rtj})
                    continue
                if errp is not None:
                    if op not in CMP_ORDER_OPS:
                        return None
                    parsed.append({"kind": "cmp_err", "arg": arg, "l": lhs_op, "r": rhs_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.contains" and len(ltoks) == 5 and ltoks[1] == "ctx":
                c_op, item_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4])
                if okp is not None and okp[0] in ("true", "false"):
                    res, rtj = okp
                    if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                        return None
                    unified_rt[rtj] = rti
                    parsed.append({"kind": "contains", "c": c_op, "item": item_op, "b": res, "rti": rti, "rtj": rtj})
                    continue
                if errp is not None:
                    parsed.append({"kind": "contains_err", "c": c_op, "item": item_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.getItem" and len(ltoks) == 5 and ltoks[1] == "ctx":
                c_op, k_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4])
                if okp is not None:
                    res, rtj = okp
                    if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                        return None
                    unified_rt[rtj] = rti
                    parsed.append({"kind": "getitem", "c": c_op, "k": k_op, "res": res, "rti": rti, "rtj": rtj})
                    continue
                if errp is not None:
                    parsed.append({"kind": "getitem_err", "c": c_op, "k": k_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.setItem" and len(ltoks) == 6 and ltoks[1] == "ctx":
                c_op, k_op, v_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4]), strip_outer_parens(ltoks[5])
                if okp is not None and okp[0] == "()":
                    parsed.append({"kind": "setitem", "c": c_op, "k": k_op, "v": v_op, "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    parsed.append({"kind": "setitem_err", "c": c_op, "k": k_op, "v": v_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.delItem" and len(ltoks) == 5 and ltoks[1] == "ctx":
                c_op, k_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4])
                if okp is not None and okp[0] == "()":
                    parsed.append({"kind": "delitem", "c": c_op, "k": k_op, "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    parsed.append({"kind": "delitem_err", "c": c_op, "k": k_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head in ("om.negative", "om.invert") and len(ltoks) == 4 and ltoks[1] == "ctx":
                v, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3])
                base_k = "neg" if head == "om.negative" else "inv"
                if okp is not None:
                    res, rtj = okp
                    if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                        return None
                    unified_rt[rtj] = rti
                    parsed.append({"kind": base_k, "v": v, "res": res, "rti": rti, "rtj": rtj})
                    continue
                if errp is not None:
                    parsed.append({"kind": base_k + "_err", "v": v, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.importFrom" and len(ltoks) == 5 and ltoks[1] == "ctx":
                m_op, nm_tok, rti = strip_outer_parens(ltoks[2]), ltoks[3], strip_outer_parens(ltoks[4])
                if not is_simple_str_lit(nm_tok):
                    return None
                if okp is not None:
                    has_ext = True
                    parsed.append({"kind": "importfrom", "m": m_op, "name": nm_tok, "res": okp[0], "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "importfrom_err", "m": m_op, "name": nm_tok, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.format" and len(ltoks) == 5 and ltoks[1] == "ctx":
                v_op, spec_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4])
                if okp is not None:
                    has_ext = True
                    parsed.append({"kind": "format", "v": v_op, "spec": spec_op, "res": okp[0], "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "format_err", "v": v_op, "spec": spec_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head in ("om.repr", "om.str") and len(ltoks) == 4 and ltoks[1] == "ctx":
                v_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3])
                bk = "repr" if head == "om.repr" else "str"
                if okp is not None:
                    has_ext = True
                    parsed.append({"kind": bk, "v": v_op, "res": okp[0], "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": bk + "_err", "v": v_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.lookupSpecial" and len(ltoks) == 5 and ltoks[1] == "ctx":
                o_op, n_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4])
                if okp is not None:
                    has_ext = True
                    parsed.append({"kind": "lookupspecial", "o": o_op, "n": n_op, "res": okp[0], "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "lookupspecial_err", "o": o_op, "n": n_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.dictMerge" and len(ltoks) == 5 and ltoks[1] == "ctx":
                d_op, o_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4])
                if okp is not None:
                    has_ext = True
                    parsed.append({"kind": "dictmerge", "d": d_op, "o": o_op, "res": okp[0], "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "dictmerge_err", "d": d_op, "o": o_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.dictUpdate" and len(ltoks) == 5 and ltoks[1] == "ctx":
                d_op, o_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4])
                if okp is not None and okp[0] == "()":
                    has_ext = True
                    parsed.append({"kind": "dictupdate", "d": d_op, "o": o_op, "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "dictupdate_err", "d": d_op, "o": o_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            if head == "om.listExtend" and len(ltoks) == 5 and ltoks[1] == "ctx":
                l_op, o_op, rti = strip_outer_parens(ltoks[2]), strip_outer_parens(ltoks[3]), strip_outer_parens(ltoks[4])
                if okp is not None and okp[0] == "()":
                    has_ext = True
                    parsed.append({"kind": "listextend", "l": l_op, "o": o_op, "rti": rti, "rtj": okp[1]})
                    continue
                if errp is not None:
                    has_ext = True
                    parsed.append({"kind": "listextend_err", "l": l_op, "o": o_op, "ev": errp[0], "rti": rti, "rtj": errp[1]})
                    continue

            return None

        # 6. loadGlobal (.ok or .error)
        mlg_ok = re.match(
            r'^∀ e \(r : Regs\), r\.frame\.globals = f\.globals → r\.frame\.builtins = f\.builtins → r\.rt = (.+) → loadGlobal e ("(?:\\.|[^"\\])*") r = \.ok (\S+) \{ r with rt := (\S+) \}$',
            hs,
        )
        if mlg_ok:
            rti, nm_tok, res, rtj = strip_outer_parens(mlg_ok.group(1)), mlg_ok.group(2), strip_outer_parens(mlg_ok.group(3)), strip_outer_parens(mlg_ok.group(4))
            if not is_fresh_rt_var(rtj, rt_vars, unified_rt):
                return None
            unified_rt[rtj] = rti
            parsed.append({"kind": "loadglobal", "name": nm_tok, "res": res, "rti": rti, "rtj": rtj})
            continue

        mlg_err = re.match(
            r'^∀ e \(r : Regs\), r\.frame\.globals = f\.globals → r\.frame\.builtins = f\.builtins → r\.rt = (.+) → loadGlobal e ("(?:\\.|[^"\\])*") r = \.error \(\.exc (\S+)\) \{ r with rt := (\S+) \}$',
            hs,
        )
        if mlg_err:
            rti, nm_tok, ev, rtj = strip_outer_parens(mlg_err.group(1)), mlg_err.group(2), strip_outer_parens(mlg_err.group(3)), strip_outer_parens(mlg_err.group(4))
            if not is_rt_var(rtj, rt_vars):
                return None
            parsed.append({"kind": "loadglobal_err", "name": nm_tok, "ev": ev, "rti": rti, "rtj": rtj})
            continue

        # 7. methodParts / isFunction
        mmp = re.match(r"^methodParts (.+) = \.ok none (.+)$", hs)
        if mmp:
            ltoks = split_top_level_args(mmp.group(1).strip())
            if len(ltoks) != 2:
                return None
            m_expr, rti, rtj = strip_outer_parens(ltoks[0]), strip_outer_parens(ltoks[1]), strip_outer_parens(mmp.group(2))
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
            m_expr, rti, rtj = strip_outer_parens(ltoks[0]), strip_outer_parens(ltoks[1]), strip_outer_parens(mif.group(2))
            if rti != rtj:
                return None
            if_hyps.append((len(parsed), m_expr, rti))
            parsed.append({"kind": "ifn", "m": m_expr, "rti": rti})
            continue

        # 8. Pure `∀ sv, X ≠ .str sv` / pure equality/inequality
        if (
            re.match(r"^∀\s+\w+\s*,\s*.+\s*≠\s*(?:Val)?\.str\s+\w+$", hs)
            and not any(k in hs for k in ("om.", "evalCompareOp", "loadGlobal", "methodParts", "isFunction"))
        ):
            parsed.append({"kind": "pure", "text": hs})
            continue

        if (
            (" = " in hs or " ≠ " in hs)
            and not any(k in hs for k in ("om.", "evalCompareOp", "loadGlobal", "methodParts", "isFunction", "∀ "))
        ):
            parsed.append({"kind": "pure", "text": hs})
            continue

        return None

    # Resolve transitive rt unification map
    rt_map: dict[str, str] = {}
    for k in unified_rt:
        cur = k
        seen: set[str] = set()
        while cur in unified_rt:
            if cur in seen:
                return None
            seen.add(cur)
            cur = unified_rt[cur]
        rt_map[k] = cur
    for k in list(rt_map):
        rt_map[k] = qual_val_arrays(replace_ident_outside_strings(rt_map[k], rt_map))

    full_sub = dict(rt_map)
    full_sub.update(self_sub)

    def sub_expr(e: str) -> str:
        return qual_val_arrays(replace_ident_outside_strings(e, full_sub))

    def sub_rt(e: str) -> str:
        return qual_val_arrays(replace_ident_outside_strings(e, rt_map))

    # Reject eliminated self vars in `≠ .null`
    for p in parsed:
        if p["kind"] == "pure":
            txt_p = p["text"]
            for s_var in self_sub:
                if re.search(rf"\b{re.escape(s_var)}\b", txt_p) and (
                    "≠ .null" in txt_p or "!= .null" in txt_p or "≠ Val.null" in txt_p
                ):
                    return None

    # Reject contradictory X = .none / X ≠ .none or ConcreteTruthy X true/false
    eq_none: set[str] = set()
    ne_none: set[str] = set()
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

    # Pair methodParts / isFunction strictly to matching om.call or om.call_err
    call_meta_by_idx: dict[int, tuple[str, bool]] = {}
    for ci, (cidx, is_err_c) in enumerate(call_records):
        call_meta_by_idx[cidx] = (f"hcall_{ci}", is_err_c)

    mp_target: dict[int, tuple[str, bool]] = {}
    for pidx, m_expr, rti in mp_hyps:
        sm, srti = sub_expr(m_expr), sub_rt(rti)
        matched = None
        for cidx, _ in call_records:
            if cidx > pidx:
                cp = parsed[cidx]
                if sub_expr(cp["fn"]) == sm and sub_rt(cp["rti"]) == srti:
                    matched = call_meta_by_idx[cidx]
                    break
        if matched is None:
            return None
        mp_target[pidx] = matched

    if_target: dict[int, tuple[str, bool]] = {}
    for pidx, m_expr, rti in if_hyps:
        sm, srti = sub_expr(m_expr), sub_rt(rti)
        matched = None
        for cidx, _ in call_records:
            if cidx > pidx:
                cp = parsed[cidx]
                if sub_expr(cp["fn"]) == sm and sub_rt(cp["rti"]) == srti:
                    matched = call_meta_by_idx[cidx]
                    break
        if matched is None:
            return None
        if_target[pidx] = matched

    eliminated = set(rt_map.keys()) | set(self_sub.keys()) | {"om"}
    new_binders: list[str] = []
    for nm, ty in binders:
        if nm in eliminated:
            continue
        new_binders.append(f"({nm} : {ty})")
        if nm == "P" and has_ext:
            new_binders.append("(ext : HostExt2)")

    def qual_code(s: str) -> str:
        return re.sub(r"\b(w\w+_code)\b", rf"{ns}.\1", s)

    # Topological rt_lets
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

    preamble_hyps = [qual_code(h.rstrip("→").strip()) for h in hyps[:7]]
    new_hyps: list[str] = []
    intro_names: list[str] = ["h0", "hc", "hip", "hst", "hown", "hrec", "hexc"]
    exact_args: list[str] = ["h0", "hc", "hip", "hst", "hown", "hrec", "hexc"]

    ext_arg = "ext" if has_ext else "HostExt2.empty"
    om_expr = f"(concreteOMExt2 P {ext_arg})"

    wp_binder_args: list[str] = []
    for nm, _ty in binders:
        if nm == "om":
            wp_binder_args.append(om_expr)
        elif nm in self_sub:
            wp_binder_args.append(self_sub[nm])
        else:
            wp_binder_args.append(nm)

    for pidx, p in enumerate(parsed):
        k = p["kind"]
        if k in ("pass", "pure"):
            hn = f"hp_{pidx}"
            new_hyps.append(sub_expr(p["text"]))
            intro_names.append(hn)
            exact_args.append(hn)
        elif k == "dictfromitems_nil":
            exact_args.append("(fun e => concrete_dictFromItems_nil e _ _)")
        elif k == "getattr":
            hn = f"hga_{pidx}"
            new_hyps.append(f"ConcreteAttrRead2 ({sub_rt(p['rti'])}) ({sub_expr(p['obj'])}) {p['name']} ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_getAttr_of_read P {ext_arg} ctx _ _ _ _ {hn})")
        elif k == "getattr_err":
            hn = f"hgae_{pidx}"
            new_hyps.append(f"ConcreteAttrErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['obj'])}) {p['name']} ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_getAttr_of_err P {ext_arg} ctx _ _ _ _ _ {hn})")
        elif k == "getmethod":
            hn = f"hgm_{pidx}"
            new_hyps.append(f"ConcreteMethodRead ({sub_rt(p['rti'])}) ({sub_expr(p['obj'])}) {p['name']} ({sub_expr(p['m'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_getMethod_of_read P {ext_arg} ctx _ _ _ _ {hn})")
        elif k == "getmethod_err":
            hn = f"hgme_{pidx}"
            new_hyps.append(f"ConcreteMethodErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['obj'])}) {p['name']} ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_getMethod_of_err P {ext_arg} ctx _ _ _ _ _ {hn})")
        elif k == "setattr":
            hn = f"hsa_{pidx}"
            new_hyps.append(f"ConcreteAttrWrite ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['obj'])}) {p['name']} ({sub_expr(p['val'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_setAttr_of_write P {ext_arg} ctx _ _ _ _ _ {hn})")
        elif k == "setattr_err":
            hn = f"hsae_{pidx}"
            new_hyps.append(f"ConcreteAttrWriteErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['obj'])}) {p['name']} ({sub_expr(p['val'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_setAttr_of_err P {ext_arg} ctx _ _ _ _ _ _ {hn})")
        elif k == "delattr":
            hn = f"hda_{pidx}"
            new_hyps.append(f"ConcreteExtDelAttr ext ({sub_expr(p['obj'])}) {p['name']} ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_delAttr_of_ext P ext ctx {hn})")
        elif k == "delattr_err":
            hn = f"hdae_{pidx}"
            new_hyps.append(f"ConcreteExtDelAttrErr ext ({sub_expr(p['obj'])}) {p['name']} ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_delAttr_of_err P ext ctx {hn})")
        elif k == "call":
            hn = call_meta_by_idx[pidx][0]
            new_hyps.append(f"ConcreteExtCall2 ext ({sub_expr(p['fn'])}) ({sub_expr(p['args'])}) ({sub_expr(p['kw'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_call_of_ext P ext ctx {hn})")
        elif k == "call_err":
            hn = call_meta_by_idx[pidx][0]
            new_hyps.append(f"ConcreteExtCall2Err ext ({sub_expr(p['fn'])}) ({sub_expr(p['args'])}) ({sub_expr(p['kw'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_call_of_err P ext ctx {hn})")
        elif k == "calldict":
            hn = f"hcd_{pidx}"
            new_hyps.append(f"ConcreteExtCallDict ext ({sub_expr(p['fn'])}) ({sub_expr(p['args'])}) ({sub_expr(p['kw'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_callDict_of_ext P ext ctx {hn})")
        elif k == "calldict_err":
            hn = f"hcde_{pidx}"
            new_hyps.append(f"ConcreteExtCallDictErr ext ({sub_expr(p['fn'])}) ({sub_expr(p['args'])}) ({sub_expr(p['kw'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_callDict_of_err P ext ctx {hn})")
        elif k == "importname":
            hn = f"him_{pidx}"
            new_hyps.append(f"∀ (fr : Frame), ConcreteExtImportName ext fr {p['name']} ({sub_expr(p['fl'])}) ({sub_expr(p['lv'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx fr => concreteOMExt2_importName_of_ext P ext ctx ({hn} fr))")
        elif k == "importname_err":
            hn = f"hime_{pidx}"
            new_hyps.append(f"∀ (fr : Frame), ConcreteExtImportNameErr ext fr {p['name']} ({sub_expr(p['fl'])}) ({sub_expr(p['lv'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx fr => concreteOMExt2_importName_of_err P ext ctx ({hn} fr))")
        elif k == "importfrom":
            hn = f"hif_{pidx}"
            new_hyps.append(f"ConcreteExtImportFrom ext ({sub_expr(p['m'])}) {p['name']} ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_importFrom_of_ext P ext ctx {hn})")
        elif k == "importfrom_err":
            hn = f"hife_{pidx}"
            new_hyps.append(f"ConcreteExtImportFromErr ext ({sub_expr(p['m'])}) {p['name']} ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_importFrom_of_err P ext ctx {hn})")
        elif k == "islazy":
            hn = f"hlz_{pidx}"
            new_hyps.append(f"ConcreteExtIsLazyImport ext ({sub_expr(p['v'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) {p['b']}")
            intro_names.append(hn)
            exact_args.append(f"(concreteOMExt2_isLazyImport_of_ext P ext {hn})")
        elif k == "islazy_err":
            hn = f"hlze_{pidx}"
            new_hyps.append(f"ConcreteExtIsLazyImportErr ext ({sub_expr(p['v'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(concreteOMExt2_isLazyImport_of_err P ext {hn})")
        elif k == "format":
            hn = f"hfm_{pidx}"
            new_hyps.append(f"ConcreteExtFormat ext ({sub_expr(p['v'])}) ({sub_expr(p['spec'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_format_of_ext P ext ctx {hn})")
        elif k == "format_err":
            hn = f"hfme_{pidx}"
            new_hyps.append(f"ConcreteExtFormatErr ext ({sub_expr(p['v'])}) ({sub_expr(p['spec'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_format_of_err P ext ctx {hn})")
        elif k == "repr":
            hn = f"hrp_{pidx}"
            new_hyps.append(f"ConcreteExtRepr ext ({sub_expr(p['v'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_repr_of_ext P ext ctx {hn})")
        elif k == "repr_err":
            hn = f"hrpe_{pidx}"
            new_hyps.append(f"ConcreteExtReprErr ext ({sub_expr(p['v'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_repr_of_err P ext ctx {hn})")
        elif k == "str":
            hn = f"hst_{pidx}"
            new_hyps.append(f"ConcreteExtStr ext ({sub_expr(p['v'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_str_of_ext P ext ctx {hn})")
        elif k == "str_err":
            hn = f"hste_{pidx}"
            new_hyps.append(f"ConcreteExtStrErr ext ({sub_expr(p['v'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_str_of_err P ext ctx {hn})")
        elif k == "lookupspecial":
            hn = f"hls_{pidx}"
            new_hyps.append(f"ConcreteExtLookupSpecial ext ({sub_expr(p['o'])}) ({sub_expr(p['n'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_lookupSpecial_of_ext P ext ctx {hn})")
        elif k == "lookupspecial_err":
            hn = f"hlse_{pidx}"
            new_hyps.append(f"ConcreteExtLookupSpecialErr ext ({sub_expr(p['o'])}) ({sub_expr(p['n'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_lookupSpecial_of_err P ext ctx {hn})")
        elif k == "dictmerge":
            hn = f"hdm_{pidx}"
            new_hyps.append(f"ConcreteExtDictMerge ext ({sub_expr(p['d'])}) ({sub_expr(p['o'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_dictMerge_of_ext P ext ctx {hn})")
        elif k == "dictmerge_err":
            hn = f"hdme_{pidx}"
            new_hyps.append(f"ConcreteExtDictMergeErr ext ({sub_expr(p['d'])}) ({sub_expr(p['o'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_dictMerge_of_err P ext ctx {hn})")
        elif k == "dictupdate":
            hn = f"hdu_{pidx}"
            new_hyps.append(f"ConcreteExtDictUpdate ext ({sub_expr(p['d'])}) ({sub_expr(p['o'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_dictUpdate_of_ext P ext ctx {hn})")
        elif k == "dictupdate_err":
            hn = f"hdue_{pidx}"
            new_hyps.append(f"ConcreteExtDictUpdateErr ext ({sub_expr(p['d'])}) ({sub_expr(p['o'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_dictUpdate_of_err P ext ctx {hn})")
        elif k == "listextend":
            hn = f"hle_{pidx}"
            new_hyps.append(f"ConcreteExtListExtend ext ({sub_expr(p['l'])}) ({sub_expr(p['o'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_listExtend_of_ext P ext ctx {hn})")
        elif k == "listextend_err":
            hn = f"hlee_{pidx}"
            new_hyps.append(f"ConcreteExtListExtendErr ext ({sub_expr(p['l'])}) ({sub_expr(p['o'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_listExtend_of_err P ext ctx {hn})")
        elif k == "intrinsic1":
            hn = f"hin_{pidx}"
            new_hyps.append(f"∀ (fr : Frame), ConcreteExtIntrinsic1 ext fr ({sub_expr(p['n'])}) ({sub_expr(p['v'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx fr => concreteOMExt2_intrinsic1_of_ext P ext ctx ({hn} fr))")
        elif k == "intrinsic1_err":
            hn = f"hine_{pidx}"
            new_hyps.append(f"∀ (fr : Frame), ConcreteExtIntrinsic1Err ext fr ({sub_expr(p['n'])}) ({sub_expr(p['v'])}) ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx fr => concreteOMExt2_intrinsic1_of_err P ext ctx ({hn} fr))")
        elif k == "loadglobal":
            hn = f"hlg_{pidx}"
            new_hyps.append(f"ConcreteGlobalRead ({sub_rt(p['rti'])}) f {p['name']} ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(concrete_loadGlobal_of_read _ _ _ _ {hn})")
        elif k == "loadglobal_err":
            hn = f"hlge_{pidx}"
            new_hyps.append(f"ConcreteGlobalMiss ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) f {p['name']} ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(concrete_loadGlobal_of_miss _ _ _ _ _ {hn})")
        elif k == "istrue":
            hn = f"htr_{pidx}"
            new_hyps.append(f"ConcreteTruthy ({sub_rt(p['rti'])}) ({sub_expr(p['v'])}) {p['b']}")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_isTrue_of_truthy P {ext_arg} ctx _ _ _ {hn})")
        elif k == "istrue_err":
            hn = f"htre_{pidx}"
            new_hyps.append(f"ConcreteTruthyErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['v'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_isTrue_of_err P {ext_arg} ctx _ _ _ _ {hn})")
        elif k == "binop":
            hn = f"hbo_{pidx}"
            new_hyps.append(f"ConcreteBinOp2 ({sub_rt(p['rti'])}) {p['nb']} ({sub_expr(p['l'])}) ({sub_expr(p['r'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_binaryOp_of_op P {ext_arg} ctx _ _ _ _ _ {hn})")
        elif k == "binop_err":
            hn = f"hboe_{pidx}"
            new_hyps.append(f"ConcreteBinOpErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) {p['nb']} ({sub_expr(p['l'])}) ({sub_expr(p['r'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_binaryOp_of_err P {ext_arg} ctx _ _ _ _ _ _ {hn})")
        elif k == "cmp":
            hn = f"hcm_{pidx}"
            new_hyps.append(f"ConcreteCompare {p['arg']} ({sub_expr(p['l'])}) ({sub_expr(p['r'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_evalCompareOp_of_cmp P {ext_arg} ctx _ _ _ _ _ {hn})")
        elif k == "cmp_err":
            hn = f"hcme_{pidx}"
            new_hyps.append(f"ConcreteCompareErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) {p['arg']} ({sub_expr(p['l'])}) ({sub_expr(p['r'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_evalCompareOp_of_err P {ext_arg} ctx _ _ _ _ _ _ {hn})")
        elif k == "contains":
            hn = f"hct_{pidx}"
            new_hyps.append(f"ConcreteContains ({sub_rt(p['rti'])}) ({sub_expr(p['c'])}) ({sub_expr(p['item'])}) {p['b']}")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_contains_of_mem P {ext_arg} ctx _ _ _ _ {hn})")
        elif k == "contains_err":
            hn = f"hcte_{pidx}"
            new_hyps.append(f"ConcreteContainsErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['c'])}) ({sub_expr(p['item'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_contains_of_err P {ext_arg} ctx _ _ _ _ _ {hn})")
        elif k == "getitem":
            hn = f"hgi_{pidx}"
            new_hyps.append(f"ConcreteGetItem ({sub_rt(p['rti'])}) ({sub_expr(p['c'])}) ({sub_expr(p['k'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_getItem_of_get P {ext_arg} ctx _ _ _ _ {hn})")
        elif k == "getitem_err":
            hn = f"hgie_{pidx}"
            new_hyps.append(f"ConcreteGetItemErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['c'])}) ({sub_expr(p['k'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_getItem_of_err P {ext_arg} ctx _ _ _ _ _ {hn})")
        elif k == "setitem":
            hn = f"hsi_{pidx}"
            new_hyps.append(f"ConcreteSetItem ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['c'])}) ({sub_expr(p['k'])}) ({sub_expr(p['v'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_setItem_of_set P {ext_arg} ctx _ _ _ _ _ {hn})")
        elif k == "setitem_err":
            hn = f"hsie_{pidx}"
            new_hyps.append(f"ConcreteSetItemErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['c'])}) ({sub_expr(p['k'])}) ({sub_expr(p['v'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_setItem_of_err P {ext_arg} ctx _ _ _ _ _ _ {hn})")
        elif k == "delitem":
            hn = f"hdi_{pidx}"
            new_hyps.append(f"ConcreteDelItem ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['c'])}) ({sub_expr(p['k'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_delItem_of_del P {ext_arg} ctx _ _ _ _ {hn})")
        elif k == "delitem_err":
            hn = f"hdie_{pidx}"
            new_hyps.append(f"ConcreteDelItemErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['c'])}) ({sub_expr(p['k'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_delItem_of_err P {ext_arg} ctx _ _ _ _ _ {hn})")
        elif k == "neg":
            hn = f"hng_{pidx}"
            new_hyps.append(f"ConcreteNeg ({sub_expr(p['v'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_negative_of_neg P {ext_arg} ctx _ _ _ {hn})")
        elif k == "neg_err":
            hn = f"hnge_{pidx}"
            new_hyps.append(f"ConcreteNegErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['v'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_negative_of_err P {ext_arg} ctx _ _ _ _ {hn})")
        elif k == "inv":
            hn = f"hiv_{pidx}"
            new_hyps.append(f"ConcreteInv ({sub_expr(p['v'])}) ({sub_expr(p['res'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_invert_of_inv P {ext_arg} ctx _ _ _ {hn})")
        elif k == "inv_err":
            hn = f"hive_{pidx}"
            new_hyps.append(f"ConcreteInvErr ({sub_rt(p['rti'])}) ({sub_rt(p['rtj'])}) ({sub_expr(p['v'])}) ({sub_expr(p['ev'])})")
            intro_names.append(hn)
            exact_args.append(f"(fun ctx => concreteOMExt2_invert_of_err P {ext_arg} ctx _ _ _ _ {hn})")
        elif k == "mp":
            tgt, is_err_c = mp_target[pidx]
            lem = "concreteExtCall2Err_methodParts" if is_err_c else "concreteExtCall2_methodParts"
            exact_args.append(f"({lem} {tgt} _)")
        elif k == "ifn":
            tgt, is_err_c = if_target[pidx]
            lem = "concreteExtCall2Err_isFunction" if is_err_c else "concreteExtCall2_isFunction"
            exact_args.append(f"({lem} {tgt} _)")
        else:
            return None

    new_concl = concl.replace("evalFrame P om ", f"evalFrame P {om_expr} ", 1)
    new_concl = sub_expr(new_concl)
    new_concl = qual_code(new_concl)
    while new_concl.count(")") > new_concl.count("(") and new_concl.endswith(")"):
        new_concl = new_concl[:-1]

    # Safety guard: zero bare `om` or eliminated variable identifiers outside strings
    full_spec_check = "\n".join(new_binders + preamble_hyps + new_hyps + [new_concl])
    stripped_no_str = re.sub(r'"(?:\\.|[^"\\])*"', '""', full_spec_check)
    if re.search(r"\bom\b", stripped_no_str):
        return None
    for ev in list(rt_map.keys()) + list(self_sub.keys()):
        if re.search(rf"(?<!\.)\b{re.escape(ev)}\b", stripped_no_str):
            return None

    intro_binders: list[str] = []
    for nm, _ty in binders:
        if nm in eliminated:
            continue
        intro_binders.append(nm)
        if nm == "P" and has_ext:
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
        "is_ok": is_ok_concl,
        "has_ext": has_ext,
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


def branch_rank(cand: dict) -> tuple[int, int, int]:
    """STRICTLY prefer `.ok` over `.error`, then pure over `HostExt2`, then fewer hyps."""
    return (0 if cand["is_ok"] else 1, 1 if cand["has_ext"] else 0, len(cand["new_hyps"]))


def collect_bridges() -> tuple[list[dict], dict[str, int]]:
    already = parse_existing_bridges()
    bridges: list[dict] = []
    stats = Counter()
    stats["already_bridged_prior"] = len(already)
    wave_files = sorted(glob.glob(str(BYTECODE_DIR / "Wave*.lean")))
    stats["wave_files_seen"] = len(wave_files)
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
                stats["skipped_prior"] += 1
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
                if best is None or branch_rank(cand) < branch_rank(best):
                    best = cand
            if best is not None:
                bridges.append(best)
                stats["bridged_new"] += 1
                stats["ok_new" if best["is_ok"] else "err_new"] += 1
                stats["pure_new" if not best["has_ext"] else "hostext2_new"] += 1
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


def clean_ext2_outputs() -> None:
    """Delete ONLY `LibBridgesExt{k}.lean` with `k >= 60` and `LibBridgesExt2All.lean`."""
    for p in OUT_DIR.glob("LibBridgesExt*.lean"):
        m = re.fullmatch(r"LibBridgesExt(\d+)\.lean", p.name)
        if m and int(m.group(1)) >= START_SHARD_IDX:
            p.unlink()
    agg = OUT_DIR / "LibBridgesExt2All.lean"
    if agg.exists():
        agg.unlink()


def emit_shards(shards: list[list[dict]]) -> list[dict]:
    clean_ext2_outputs()
    meta: list[dict] = []
    shard_mods: list[str] = []
    for offset, ch in enumerate(shards):
        idx = START_SHARD_IDX + offset
        mod_name = f"LibBridgesExt{idx}"
        shard_mods.append(mod_name)
        imports = sorted({b["wave_mod"] for b in ch})
        lines = [
            "import PyLean.Tier2.ConcreteBridgeExt2",
            *[f"import PyLean.Bytecode.{m}" for m in imports],
            "",
            "/-!",
            f"PyLean.Tier2.{mod_name} — Auto-generated ConcreteBridgeExt2 Shards (Shard {idx}, {len(ch)} real `Lib` functions).",
            "Eliminates abstract `om : ObjModel` via `ConcreteBridgeExt2`, strictly preferring `.ok` conjuncts.",
            "-/",
            "",
            f"namespace PyLean.Tier2.{mod_name}",
            "",
            "open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP",
            "open PyLean.Tier2.ConcreteBridge PyLean.Tier2.ConcreteBridgeExt PyLean.Tier2.ConcreteBridgeExt2",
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
            lines.append(f"  have hw := ({b['ns']}.{b['wp_name']}{b['proj']}) {' '.join(b['wp_binder_args'])}")
            lines.append(f"  exact hw {' '.join(b['exact_args'])}")
            lines.append("")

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

        ok_cnt = sum(1 for b in ch if b["is_ok"])
        err_cnt = len(ch) - ok_cnt
        ext_cnt = sum(1 for b in ch if b["has_ext"])
        pure_cnt = len(ch) - ext_cnt
        lines += [
            f"def shard{idx}_bridge_count : Nat := {len(ch)}",
            f"def shard{idx}_bridge_spec : Prop := {full_sp}",
            f"theorem shard{idx}_bridge_thm : shard{idx}_bridge_spec := {full_tm}",
            "",
            "def entries : List Entry := [",
            f'  {{ id := "t2-lib-bridge-ext-shard-{idx}"',
            f'    pyFile := {lean_str(ch[0]["py_file"])}',
            f'    pyFns := ["libBridgesExt_shard_{idx}"]',
            f'    statement := "ConcreteBridgeExt2 bridges for {len(ch)} real Lib functions ({ok_cnt} ok, {err_cnt} err; {pure_cnt} pure, {ext_cnt} HostExt2)"',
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
                "shard_index": idx,
                "count": len(ch),
                "ok": ok_cnt,
                "err": err_cnt,
                "pure": pure_cnt,
                "hostext2": ext_cnt,
                "imports": imports,
            }
        )

    agg_lines = [
        "import PyLean.Registry",
        *[f"import PyLean.Tier2.{m}" for m in shard_mods],
        "",
        "/-!",
        f"PyLean.Tier2.LibBridgesExt2All — Umbrella aggregator for {len(shard_mods)} extended bridge shards (indices >= {START_SHARD_IDX}).",
        "-/",
        "",
        "namespace PyLean.Tier2.LibBridgesExt2All",
        "",
        "open PyLean.Registry",
        "",
    ]
    if shard_mods:
        count_expr = " + ".join(f"PyLean.Tier2.{m}.shard{START_SHARD_IDX + i}_bridge_count" for i, m in enumerate(shard_mods))
        entries_expr = " ++\n  ".join(f"PyLean.Tier2.{m}.entries" for m in shard_mods)
    else:
        count_expr = "0"
        entries_expr = "[]"
    agg_lines += [
        f"def total_bridge_count : Nat := {count_expr}",
        "",
        "def entries : List Entry :=",
        f"  {entries_expr}",
        "",
        "end PyLean.Tier2.LibBridgesExt2All",
        "",
    ]
    (OUT_DIR / "LibBridgesExt2All.lean").write_text("\n".join(agg_lines), encoding="utf-8")
    return meta


def main() -> None:
    ap = argparse.ArgumentParser(description="Generate LibBridgesExt60..N shards using ConcreteBridgeExt2.")
    ap.add_argument("--dry-run", action="store_true", help="Count only; do not write or delete any files.")
    ap.add_argument("--limit-shards", type=int, default=None, help="Emit at most N shards (e.g. --limit-shards 1).")
    args = ap.parse_args()

    bridges, stats = collect_bridges()
    shards = pack_shards(bridges)
    if args.limit_shards is not None:
        shards = shards[: max(0, args.limit_shards)]

    prior = stats.get("already_bridged_prior", 0)
    summary = {
        "dry_run": args.dry_run,
        "limit_shards": args.limit_shards,
        "wave_files_seen": stats.get("wave_files_seen", 0),
        "specs_seen": stats.get("specs_seen", 0),
        "already_bridged_prior": prior,
        "skipped_prior": stats.get("skipped_prior", 0),
        "bridged_new": stats.get("bridged_new", 0),
        "ok_new": stats.get("ok_new", 0),
        "err_new": stats.get("err_new", 0),
        "pure_new": stats.get("pure_new", 0),
        "hostext2_new": stats.get("hostext2_new", 0),
        "not_bridged": stats.get("not_bridged", 0),
        "total_cumulative": prior + stats.get("bridged_new", 0),
        "shards_planned": len(pack_shards(bridges)),
        "shards_selected": len(shards),
        "start_shard_idx": START_SHARD_IDX,
        "end_shard_idx": START_SHARD_IDX + len(shards) - 1 if shards else None,
    }

    if args.dry_run:
        print("LIB_BRIDGES_EXT2_DRY_RUN:", json.dumps(summary))
        return

    meta = emit_shards(shards)
    summary["per_shard"] = meta
    SUMMARY_PATH.parent.mkdir(parents=True, exist_ok=True)
    SUMMARY_PATH.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    print("LIB_BRIDGES_EXT2_SWEEP:", json.dumps({k: v for k, v in summary.items() if k != "per_shard"}))
    print(f"Summary written to {SUMMARY_PATH}")


if __name__ == "__main__":
    main()
