#!/usr/bin/env python3
"""validate_lib_compile_cfg2.py — Sweep CPython 3.15.2 Lib/ with CompileValidatorCFG2.

MUST be run with `/home/antigravity/py315/bin/python3` (CPython 3.15.2) so `co_code`
opcodes and cache strides match `PyLean.Bytecode.WP` 100%!
Skips all functions already certified in `CompileCertsCFG1..40.lean` (read-only; NEVER
modifies or deletes existing shards).
Emits `CompileCertsCFG2_1.lean` .. `CompileCertsCFG2_N.lean` (<= 100 certs/shard,
subchunks of 20, `t2-compile-cfg2-shard-k`) plus `CompileCertsCFG2All.lean`.
"""
from __future__ import annotations

import argparse
import ast
import dis
import glob
import json
import os
import pathlib
import re
import struct
import sys
import types
from collections import Counter

REPO = pathlib.Path(__file__).resolve().parents[2]
LIB_DIR = "/tmp/cpython-3.15.2-build/Python-3.15.2/Lib"
DEFAULT_OUT_DIR = REPO / "lean" / "PyLean" / "Tier2"
DEFAULT_SUMMARY_PATH = REPO / "bench" / "compile_cfg2_sweep_summary.json"

assert sys.version_info[:2] == (3, 15), f"Need Python 3.15, got {sys.version}"

OP_NAMES = dis.opname

# Exact 82-opcode set matching `CompileValidatorCFG2` (70 CfgOp2 + 10 CfgTerm2 + RESUME + CACHE).
STRIDE: dict[str, int] = {
    "RESUME": 2,
    "LOAD_ATTR": 10,
    "BINARY_OP": 6,
    "LOAD_GLOBAL": 5,
    "STORE_ATTR": 5,
    "TO_BOOL": 4,
    "CALL": 4,
    "CALL_KW": 4,
    "LOAD_SUPER_ATTR": 2,
    "COMPARE_OP": 2,
    "CONTAINS_OP": 2,
    "STORE_SUBSCR": 2,
    "UNPACK_SEQUENCE": 2,
    "CALL_FUNCTION_EX": 2,
    "GET_ITER": 2,
    "FOR_ITER": 2,
    "POP_JUMP_IF_FALSE": 2,
    "POP_JUMP_IF_TRUE": 2,
    "POP_JUMP_IF_NONE": 2,
    "POP_JUMP_IF_NOT_NONE": 2,
    "JUMP_BACKWARD": 2,
}

TERM_OPS = {
    "RETURN_VALUE",
    "RAISE_VARARGS",
    "JUMP_FORWARD",
    "JUMP_BACKWARD",
    "JUMP_BACKWARD_NO_INTERRUPT",
    "POP_JUMP_IF_FALSE",
    "POP_JUMP_IF_TRUE",
    "POP_JUMP_IF_NONE",
    "POP_JUMP_IF_NOT_NONE",
    "FOR_ITER",
}

STRAIGHT_OPS = {
    "NOP", "NOT_TAKEN", "POP_TOP", "PUSH_NULL", "LOAD_BUILD_CLASS", "MATCH_MAPPING",
    "LOAD_CONST", "LOAD_SMALL_INT", "LOAD_COMMON_CONSTANT",
    "LOAD_FAST", "LOAD_FAST_BORROW", "LOAD_FAST_CHECK", "LOAD_FAST_AND_CLEAR",
    "LOAD_FAST_LOAD_FAST", "LOAD_FAST_BORROW_LOAD_FAST_BORROW",
    "STORE_FAST", "STORE_FAST_LOAD_FAST", "STORE_FAST_STORE_FAST", "DELETE_FAST",
    "LOAD_GLOBAL", "STORE_GLOBAL", "LOAD_ATTR", "STORE_ATTR", "DELETE_ATTR",
    "LOAD_SUPER_ATTR", "LOAD_DEREF", "STORE_DEREF", "MAKE_CELL", "COPY_FREE_VARS",
    "COPY", "SWAP", "UNARY_NEGATIVE", "UNARY_INVERT", "UNARY_NOT", "TO_BOOL",
    "BINARY_OP", "COMPARE_OP", "IS_OP", "CONTAINS_OP", "STORE_SUBSCR", "DELETE_SUBSCR",
    "BINARY_SLICE", "STORE_SLICE",
    "BUILD_TUPLE", "BUILD_LIST", "BUILD_SET", "BUILD_MAP", "BUILD_STRING", "BUILD_SLICE",
    "UNPACK_SEQUENCE",
    "LIST_APPEND", "LIST_EXTEND", "SET_ADD", "SET_UPDATE", "MAP_ADD", "DICT_UPDATE", "DICT_MERGE",
    "CONVERT_VALUE", "FORMAT_SIMPLE", "FORMAT_WITH_SPEC",
    "CALL", "CALL_KW", "CALL_FUNCTION_EX", "CALL_INTRINSIC_1", "CALL_INTRINSIC_2",
    "IMPORT_NAME", "IMPORT_FROM",
    "GET_ITER", "END_FOR", "POP_ITER",
}

SUPPORTED_OPS = STRAIGHT_OPS | TERM_OPS | {"RESUME", "CACHE"}

COND_KIND = {
    "POP_JUMP_IF_FALSE": ".ifFalse",
    "POP_JUMP_IF_TRUE": ".ifTrue",
    "POP_JUMP_IF_NONE": ".ifNone",
    "POP_JUMP_IF_NOT_NONE": ".ifNotNone",
}


def lean_str(s: str) -> str:
    out = s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t")
    return f'"{out}"'


def val_to_lean(v) -> str | None:
    if v is None:
        return ".none"
    if v is Ellipsis:
        return ".ellipsis"
    if isinstance(v, bool):
        return ".bool true" if v else ".bool false"
    if isinstance(v, int):
        if abs(v) > (1 << 128):
            return None
        lit = f"({v})" if v < 0 else str(v)
        return f".int {lit}"
    if isinstance(v, float):
        bits = struct.unpack("<Q", struct.pack("<d", v))[0]
        return f".float ({bits} : UInt64)"
    if isinstance(v, bytes):
        if len(v) > 40:
            return None
        bs = ", ".join(f"({b} : UInt8)" for b in v)
        return f".bytes [{bs}]"
    if isinstance(v, str) and v.isascii() and len(v) <= 80 and all(32 <= ord(ch) < 127 or ch in "\n\r\t" for ch in v):
        return f".str {lean_str(v)}"
    return None


def code_to_instrs(co: types.CodeType, max_code_bytes: int) -> list[tuple[str, int]] | None:
    raw = co.co_code
    if len(raw) % 2 != 0 or len(raw) < 4 or len(raw) > max_code_bytes:
        return None
    instrs: list[tuple[str, int]] = []
    for i in range(0, len(raw), 2):
        op, arg = raw[i], raw[i + 1]
        nm = OP_NAMES[op]
        if nm == "CACHE" or op == 0:
            instrs.append(("CACHE", 0))
            continue
        if nm not in SUPPORTED_OPS:
            return None
        instrs.append((nm, arg))
    if not instrs or instrs[0][0] != "RESUME":
        return None
    return instrs


def load_existing_cfg1_sigs(cfg1_dir: pathlib.Path) -> tuple[set[tuple[str, str]], set[tuple]]:
    """Read existing CompileCertsCFG1..40.lean (read-only!) and validate_lib_compile_cfg keys."""
    old_keys: set[tuple[str, str]] = set()
    try:
        sys.path.insert(0, str(REPO / "scripts" / "tier2"))
        import validate_lib_compile_cfg as v1  # type: ignore
        for c in v1.collect_certs():
            old_keys.add((c["pyFile"], c["pyFn"]))
    except Exception:
        pass

    old_sigs: set[tuple] = set()
    ins_pat = re.compile(r"\{\s*op\s*:=\s*\.([A-Z0-9_]+),\s*arg\s*:=\s*(\d+)\s*\}")
    names_pat = re.compile(r"names\s*:=\s*#\[([^\]]*)\]")
    str_pat = re.compile(r'"((?:\\.|[^"\\])*)"')
    for p in sorted(cfg1_dir.glob("CompileCertsCFG*.lean")):
        if not re.match(r"^CompileCertsCFG\d+\.lean$", p.name):
            continue
        for line in p.read_text(encoding="utf-8", errors="ignore").splitlines():
            if "instrs := #[" not in line:
                continue
            ins = tuple((m.group(1), int(m.group(2))) for m in ins_pat.finditer(line))
            nm_m = names_pat.search(line)
            nms = tuple(str_pat.findall(nm_m.group(1))) if nm_m else ()
            if ins:
                old_sigs.add((ins, nms))
    return old_keys, old_sigs


def decode_op(op: str, arg: int, consts: tuple, names: tuple) -> tuple[str, tuple[int, int]] | None:
    """Return `(lean_ctor, (pops, pushes))` matching `checkCfgOp2` and `CfgOp2.stackEffect`."""
    if op == "NOP": return (".nop", (0, 0))
    if op == "NOT_TAKEN": return (".notTaken", (0, 0))
    if op == "POP_TOP": return (".popTop", (1, 0))
    if op == "PUSH_NULL": return (".pushNull", (0, 1))
    if op == "LOAD_BUILD_CLASS": return (".loadBuildClass", (0, 1))
    if op == "MATCH_MAPPING": return (".matchMapping", (1, 2))
    if op == "LOAD_CONST":
        if 0 <= arg < len(consts) and val_to_lean(consts[arg]) is not None:
            return (f".loadConst {arg}", (0, 1))
        return None
    if op == "LOAD_SMALL_INT":
        return (f".loadSmallInt {arg}", (0, 1)) if arg < 256 else None
    if op == "LOAD_COMMON_CONSTANT":
        return (f".loadCommonConst {arg}", (0, 1)) if arg < 12 else None
    if op == "LOAD_FAST": return (f".loadLocal {arg}", (0, 1))
    if op == "LOAD_FAST_BORROW": return (f".loadLocalBorrow {arg}", (0, 1))
    if op == "LOAD_FAST_CHECK": return (f".loadLocalCheck {arg}", (0, 1))
    if op == "LOAD_FAST_AND_CLEAR": return (f".loadLocalAndClear {arg}", (0, 1))
    if op == "LOAD_FAST_LOAD_FAST":
        return (f".loadLocal2 {arg >> 4} {arg & 15}", (0, 2))
    if op == "LOAD_FAST_BORROW_LOAD_FAST_BORROW":
        return (f".loadLocalBorrow2 {arg >> 4} {arg & 15}", (0, 2))
    if op == "STORE_FAST": return (f".storeLocal {arg}", (1, 0))
    if op == "STORE_FAST_LOAD_FAST":
        return (f".storeLocalLoadLocal {arg >> 4} {arg & 15}", (1, 1))
    if op == "STORE_FAST_STORE_FAST":
        return (f".storeLocalStoreLocal {arg >> 4} {arg & 15}", (2, 0))
    if op == "DELETE_FAST": return (f".deleteLocal {arg}", (0, 0))
    if op == "LOAD_GLOBAL":
        ni, p = arg >> 1, (arg & 1) == 1
        if ni < len(names):
            return (f".loadGlobal {ni} {'true' if p else 'false'}", (0, 2 if p else 1))
        return None
    if op == "STORE_GLOBAL":
        return (f".storeGlobal {arg}", (1, 0)) if arg < len(names) else None
    if op == "LOAD_ATTR":
        ni, p = arg >> 1, (arg & 1) == 1
        if ni < len(names):
            return (f".loadAttr {ni} {'true' if p else 'false'}", (1, 2 if p else 1))
        return None
    if op == "STORE_ATTR":
        return (f".storeAttr {arg}", (2, 0)) if arg < len(names) else None
    if op == "DELETE_ATTR":
        return (f".deleteAttr {arg}", (1, 0)) if arg < len(names) else None
    if op == "LOAD_SUPER_ATTR":
        ni, ls, p = arg >> 2, (arg & 2) != 0, (arg & 1) == 1
        if ni < len(names):
            return (f".loadSuperAttr {ni} {'true' if ls else 'false'} {'true' if p else 'false'}", (3, 2 if p else 1))
        return None
    if op == "LOAD_DEREF": return (f".loadDeref {arg}", (0, 1))
    if op == "STORE_DEREF": return (f".storeDeref {arg}", (1, 0))
    if op == "MAKE_CELL": return (f".makeCell {arg}", (0, 0))
    if op == "COPY_FREE_VARS":
        return (".copyFreeVars1", (0, 0)) if arg == 1 else None
    if op == "COPY":
        return (f".copy {arg}", (arg, arg + 1)) if arg > 0 else None
    if op == "SWAP":
        return (f".swap {arg}", (arg, arg)) if arg >= 2 else None
    if op == "UNARY_NEGATIVE": return (".unaryNeg", (1, 1))
    if op == "UNARY_INVERT": return (".unaryInvert", (1, 1))
    if op == "UNARY_NOT": return (".unaryNot", (1, 1))
    if op == "TO_BOOL": return (".toBool", (1, 1))
    if op == "BINARY_OP": return (f".binOp {arg}", (2, 1))
    if op == "COMPARE_OP":
        idx = arg >> 5
        return (f".cmpOp {idx}", (2, 1)) if idx < 6 else None
    if op == "IS_OP":
        if arg in (0, 1):
            return (f".isOp {'true' if arg == 1 else 'false'}", (2, 1))
        return None
    if op == "CONTAINS_OP":
        if arg in (0, 1):
            return (f".containsOp {'true' if arg == 1 else 'false'}", (2, 1))
        return None
    if op == "STORE_SUBSCR": return (".storeSubscr", (3, 0))
    if op == "DELETE_SUBSCR": return (".deleteSubscr", (2, 0))
    if op == "BINARY_SLICE": return (".binarySlice", (3, 1))
    if op == "STORE_SLICE": return (".storeSlice", (4, 0))
    if op == "BUILD_TUPLE": return (f".buildTuple {arg}", (arg, 1))
    if op == "BUILD_LIST": return (f".buildList {arg}", (arg, 1))
    if op == "BUILD_SET": return (f".buildSet {arg}", (arg, 1))
    if op == "BUILD_MAP": return (f".buildMap {arg}", (arg * 2, 1))
    if op == "BUILD_STRING": return (f".buildString {arg}", (arg, 1))
    if op == "BUILD_SLICE":
        return (f".buildSlice {arg}", (arg, 1)) if arg in (2, 3) else None
    if op == "UNPACK_SEQUENCE": return (f".unpackSeq {arg}", (1, arg))
    if op == "LIST_APPEND": return (f".listAppend {arg}", (arg + 1, arg)) if arg > 0 else None
    if op == "LIST_EXTEND": return (f".listExtend {arg}", (arg + 1, arg)) if arg > 0 else None
    if op == "SET_ADD": return (f".setAdd {arg}", (arg + 1, arg)) if arg > 0 else None
    if op == "SET_UPDATE": return (f".setUpdate {arg}", (arg + 1, arg)) if arg > 0 else None
    if op == "MAP_ADD": return (f".mapAdd {arg}", (arg + 2, arg)) if arg > 0 else None
    if op == "DICT_UPDATE": return (f".dictUpdate {arg}", (arg + 1, arg)) if arg > 0 else None
    if op == "DICT_MERGE": return (f".dictMerge {arg}", (arg + 4, arg + 3)) if arg > 0 else None
    if op == "CONVERT_VALUE":
        return (f".convertValue {arg}", (1, 1)) if arg in (1, 2, 3) else None
    if op == "FORMAT_SIMPLE": return (".formatSimple", (1, 1))
    if op == "FORMAT_WITH_SPEC": return (".formatWithSpec", (2, 1))
    if op == "CALL": return (f".call {arg}", (arg + 2, 1))
    if op == "CALL_KW": return (f".callKw {arg}", (arg + 3, 1))
    if op == "CALL_FUNCTION_EX": return (f".callFunctionEx {arg}", (4, 1))
    if op == "CALL_INTRINSIC_1": return (f".callIntrinsic1 {arg}", (1, 1))
    if op == "CALL_INTRINSIC_2": return (f".callIntrinsic2 {arg}", (2, 1))
    if op == "IMPORT_NAME":
        ni = arg >> 2
        if ni < len(names) and (arg & 2) != 0:
            return (f".importName {ni}", (2, 1))
        return None
    if op == "IMPORT_FROM":
        return (f".importFrom {arg}", (1, 2)) if arg < len(names) else None
    if op == "GET_ITER": return (".getIter", (1, 2))
    if op == "END_FOR": return (".endFor", (1, 0))
    if op == "POP_ITER": return (".popIter", (2, 0))
    return None


def cond_jump_next(instrs: list[tuple[str, int]], pc: int, arg: int, jump: bool) -> int:
    if jump:
        return pc + 2 + arg
    if pc + 2 < len(instrs) and instrs[pc + 2][0] == "NOT_TAKEN":
        return pc + 3
    return pc + 2


def build_cfg_prog(
    instrs: list[tuple[str, int]], consts: tuple, names: tuple
) -> tuple[list[dict], set[str]] | None:
    """Two-pass CFG builder verifying closed edges, strides, operands, and unique stack depths."""
    n = len(instrs)
    if n < 4 or instrs[0][0] != "RESUME":
        return None
    pc_depth: dict[int, int] = {2: 0}
    leaders: set[int] = {2}
    work: list[int] = [2]
    used_ops: set[str] = {"RESUME"}

    def push_edge(tgt: int, d: int, is_leader: bool) -> bool:
        if tgt < 0 or tgt >= n or instrs[tgt][0] == "CACHE":
            return False
        if tgt in pc_depth:
            if pc_depth[tgt] != d:
                return False
        else:
            pc_depth[tgt] = d
            work.append(tgt)
        if is_leader:
            leaders.add(tgt)
        return True

    while work:
        pc = work.pop()
        d = pc_depth[pc]
        op, arg = instrs[pc]
        if op == "CACHE":
            return None
        used_ops.add(op)
        if op in TERM_OPS:
            if op == "RETURN_VALUE":
                if d < 1:
                    return None
            elif op == "RAISE_VARARGS":
                if arg >= 3 or d < arg:
                    return None
            elif op == "JUMP_FORWARD":
                if not push_edge(pc + 1 + arg, d, True):
                    return None
            elif op == "JUMP_BACKWARD":
                if arg > pc + 2 or not push_edge(pc + 2 - arg, d, True):
                    return None
            elif op == "JUMP_BACKWARD_NO_INTERRUPT":
                if arg > pc + 1 or not push_edge(pc + 1 - arg, d, True):
                    return None
            elif op in COND_KIND:
                if d < 1:
                    return None
                t1 = cond_jump_next(instrs, pc, arg, False)
                t2 = cond_jump_next(instrs, pc, arg, True)
                if not push_edge(t1, d - 1, True) or not push_edge(t2, d - 1, True):
                    return None
            elif op == "FOR_ITER":
                if d < 2:
                    return None
                if not push_edge(pc + 2, d + 1, True) or not push_edge(pc + 2 + arg + 1, d, True):
                    return None
        else:
            dec = decode_op(op, arg, consts, names)
            if dec is None:
                return None
            _, (pops, pushes) = dec
            if pops > d:
                return None
            stride = STRIDE.get(op, 1)
            if not push_edge(pc + stride, d - pops + pushes, False):
                return None

    blocks: list[dict] = []
    for entry in sorted(leaders):
        cur = entry
        ops_lean: list[str] = []
        term_lean = None
        while True:
            if cur >= n:
                return None
            op, arg = instrs[cur]
            if op in TERM_OPS:
                if op == "RETURN_VALUE":
                    term_lean = ".retVal"
                elif op == "RAISE_VARARGS":
                    term_lean = f".raiseVarargs {arg}"
                elif op == "JUMP_FORWARD":
                    term_lean = f".jumpForward {cur + 1 + arg}"
                elif op == "JUMP_BACKWARD":
                    term_lean = f".jumpBackward {cur + 2 - arg} false"
                elif op == "JUMP_BACKWARD_NO_INTERRUPT":
                    term_lean = f".jumpBackward {cur + 1 - arg} true"
                elif op in COND_KIND:
                    t1 = cond_jump_next(instrs, cur, arg, False)
                    t2 = cond_jump_next(instrs, cur, arg, True)
                    term_lean = f".popJumpIf {COND_KIND[op]} {t1} {t2}"
                elif op == "FOR_ITER":
                    term_lean = f".forIter {cur + 2} {cur + 2 + arg + 1}"
                break
            dec = decode_op(op, arg, consts, names)
            if dec is None:
                return None
            ctor, _ = dec
            ops_lean.append(ctor)
            cur += STRIDE.get(op, 1)
            if cur in leaders:
                term_lean = f".fallthrough {cur}"
                break
        blocks.append(
            {
                "entryPc": entry,
                "entryDepth": pc_depth[entry],
                "ops": ops_lean,
                "term": term_lean,
            }
        )
    # Mirror-verify closure against blockDepthTable
    table = {b["entryPc"]: b["entryDepth"] for b in blocks}
    if table.get(2) != 0:
        return None
    return blocks, used_ops


def is_trivial_body(blocks: list[dict]) -> bool:
    if len(blocks) != 1:
        return False
    b = blocks[0]
    if b["term"] == ".retVal" and len(b["ops"]) <= 1:
        if not b["ops"]:
            return True
        if b["ops"][0] in (".loadCommonConst 7", ".loadConst 0"):
            return True
    return False


def collect_certs(max_code_bytes: int) -> tuple[list[dict], Counter, dict]:
    old_keys, old_sigs = load_existing_cfg1_sigs(DEFAULT_OUT_DIR)
    certs: list[dict] = []
    seen_ids: set[str] = set()
    op_hist: Counter = Counter()
    skipped_old = 0
    skipped_trivial = 0
    py_files = sorted(glob.glob(os.path.join(LIB_DIR, "**", "*.py"), recursive=True))

    for path in py_files:
        rel = os.path.relpath(path, "/tmp/cpython-3.15.2-build/Python-3.15.2")
        if "/test/" in rel or rel.startswith("Lib/test/") or "/__pycache__/" in rel:
            continue
        try:
            src = open(path, encoding="utf-8").read()
            tree = ast.parse(src, filename=rel)
            mod_co = compile(tree, rel, "exec")
        except Exception:
            continue

        def walk_co(co: types.CodeType, prefix: list[str]) -> None:
            nonlocal skipped_old, skipped_trivial
            for c in co.co_consts:
                if not isinstance(c, types.CodeType):
                    continue
                qual_parts = prefix + [c.co_name]
                qual = ".".join(qual_parts)
                if (rel, qual) in old_keys:
                    skipped_old += 1
                    walk_co(c, qual_parts)
                    continue
                if any(not (isinstance(nm, str) and nm.isascii()) for nm in c.co_names):
                    walk_co(c, qual_parts)
                    continue
                instrs = code_to_instrs(c, max_code_bytes)
                if instrs is not None:
                    sig = (tuple(instrs), tuple(c.co_names))
                    if sig in old_sigs:
                        skipped_old += 1
                        walk_co(c, qual_parts)
                        continue
                    built = build_cfg_prog(instrs, c.co_consts, c.co_names)
                    if built is not None:
                        blocks, used_ops = built
                        if is_trivial_body(blocks):
                            skipped_trivial += 1
                        else:
                            # Emit exact Val for every referenced const; .null only for unreferenced slots.
                            consts_lean = []
                            for cv in c.co_consts:
                                vl = val_to_lean(cv)
                                consts_lean.append(vl if vl is not None else ".null")
                            slug = re.sub(r"[^a-zA-Z0-9]+", "_", f"{rel}_{qual}").strip("_").lower()
                            if slug not in seen_ids:
                                seen_ids.add(slug)
                                for u in used_ops:
                                    op_hist[u] += 1
                                certs.append(
                                    {
                                        "slug": slug,
                                        "pyFile": rel,
                                        "pyFn": qual,
                                        "nlocalsplus": len(c.co_varnames) + len(set(c.co_cellvars) - set(c.co_varnames)) + len(c.co_freevars),
                                        "instrs": instrs,
                                        "consts_lean": consts_lean,
                                        "names": list(c.co_names),
                                        "blocks": blocks,
                                        "used_ops": sorted(used_ops),
                                    }
                                )
                walk_co(c, qual_parts)

        walk_co(mod_co, [])

    meta = {
        "old_keys": len(old_keys),
        "old_sigs": len(old_sigs),
        "skipped_old": skipped_old,
        "skipped_trivial": skipped_trivial,
    }
    return certs, op_hist, meta


def fmt_prog(blocks: list[dict]) -> str:
    bs = []
    for b in blocks:
        ops_s = ", ".join(b["ops"])
        bs.append(f"{{ entryPc := {b['entryPc']}, entryDepth := {b['entryDepth']}, ops := [{ops_s}], term := {b['term']} }}")
    return f"{{ blocks := [{', '.join(bs)}] }}"


def emit_shards(
    certs: list[dict], out_dir: pathlib.Path, max_per_shard: int, limit_shards: int | None
) -> list[dict]:
    out_dir.mkdir(parents=True, exist_ok=True)
    for stale in out_dir.glob("CompileCertsCFG2_*.lean"):
        stale.unlink()
    all_path = out_dir / "CompileCertsCFG2All.lean"
    if all_path.exists():
        all_path.unlink()

    shards = [certs[i : i + max_per_shard] for i in range(0, len(certs), max_per_shard)]
    if limit_shards is not None:
        shards = shards[:limit_shards]
    meta: list[dict] = []
    for idx, ch in enumerate(shards, 1):
        mod_name = f"CompileCertsCFG2_{idx}"
        lines = [
            "import PyLean.Registry",
            "import PyLean.Bytecode.State",
            "import PyLean.Tier2.CompileValidatorCFG2",
            "",
            "/-!",
            f"PyLean.Tier2.{mod_name} — Certified CPython 3.15.2 CFG2 Compiler Certificates (Shard {idx}, {len(ch)} real `Lib/` functions).",
            "Proved by kernel reduction (`rfl`, zero `native_decide`).",
            "-/",
            "",
            f"namespace PyLean.Tier2.{mod_name}",
            "",
            "open PyLean.Registry PyLean.Bytecode PyLean.Tier2.CompileValidatorCFG2",
            "",
            "set_option maxRecDepth 2048",
            "",
            "private structure CfgCert2 where",
            "  code : Code",
            "  prog : CfgProg2",
            "",
        ]
        subs = [ch[i : i + 20] for i in range(0, len(ch), 20)]
        for si, sub in enumerate(subs):
            lines.append(f"private def cchunk_{si} : List CfgCert2 := [")
            for i, c in enumerate(sub):
                ins_s = ", ".join(f"{{ op := .{op}, arg := {arg} }}" for op, arg in c["instrs"])
                co_s = ", ".join(c["consts_lean"])
                nm_s = ", ".join(lean_str(x) for x in c["names"])
                prog_s = fmt_prog(c["blocks"])
                comma = "," if i + 1 < len(sub) else ""
                lines.append(
                    f"  {{ code := {{ nlocalsplus := {c['nlocalsplus']}, instrs := #[{ins_s}], consts := #[{co_s}], names := #[{nm_s}] }}, prog := {prog_s} }}{comma}"
                )
            lines.append("]")
            lines.append(f"private theorem cchunk_{si}_ok : ∀ x ∈ cchunk_{si}, checkCfgCompile2 x.code x.prog = true := by")
            lines.append("  intro x h")
            lines.append(f"  simp only [cchunk_{si}, List.mem_cons, List.not_mem_nil, or_false] at h")
            if len(sub) == 1:
                lines.append("  subst h; rfl")
            else:
                lines.append("  rcases h with " + " | ".join(["rfl"] * len(sub)) + " <;> rfl")
            lines.append("")
        concat_expr = f"cchunk_{len(subs) - 1}"
        for si in range(len(subs) - 2, -1, -1):
            concat_expr = f"cchunk_{si} ++ ({concat_expr})"
        lines += [
            f"private def shardCerts : List CfgCert2 := {concat_expr}",
            f"def shard{idx}_cfg2_count : Nat := shardCerts.length",
            f"def shard{idx}_cfg2_spec : Prop := ∀ x ∈ shardCerts, checkCfgCompile2 x.code x.prog = true",
            f"theorem shard{idx}_cfg2_thm : shard{idx}_cfg2_spec := by",
            "  intro x h",
            "  simp only [shardCerts, List.mem_append] at h",
        ]
        if len(subs) == 1:
            lines.append("  exact cchunk_0_ok x h")
        else:
            lines.append("  rcases h with " + " | ".join(f"h{si}" for si in range(len(subs))))
            for si in range(len(subs)):
                lines.append(f"  · exact cchunk_{si}_ok x h{si}")
        lines += [
            "",
            "def entries : List Entry := [",
            f'  {{ id := "t2-compile-cfg2-shard-{idx}"',
            f'    pyFile := {lean_str(ch[0]["pyFile"])}',
            f'    pyFns := ["checkCfgCompile2_shard_{idx}"]',
            f'    statement := "All {len(ch)} real CPython 3.15.2 Lib functions in {mod_name} pass checkCfgCompile2"',
            f'    source := "lean/PyLean/Tier2/{mod_name}.lean"',
            "    status := .proven",
            f"    prop := ``shard{idx}_cfg2_spec",
            f"    thm := some ``shard{idx}_cfg2_thm }}",
            "]",
            "",
            f"end PyLean.Tier2.{mod_name}",
            "",
        ]
        (out_dir / f"{mod_name}.lean").write_text("\n".join(lines), encoding="utf-8")
        meta.append({"module": mod_name, "certs": len(ch)})

    # Emit umbrella CompileCertsCFG2All.lean
    all_lines = [
        "import PyLean.Registry",
        *[f"import PyLean.Tier2.{m['module']}" for m in meta],
        "",
        "/-!",
        f"PyLean.Tier2.CompileCertsCFG2All — Umbrella re-export for {len(meta)} CFG2 shards ({sum(m['certs'] for m in meta)} certs).",
        "-/",
        "",
        "namespace PyLean.Tier2.CompileCertsCFG2All",
        "",
        "open PyLean.Registry",
        "",
        f"def total_cfg2_certs : Nat := {sum(m['certs'] for m in meta)}",
        "def entries : List Entry :=",
    ]
    if not meta:
        all_lines.append("  []")
    else:
        for i, m in enumerate(meta):
            suffix = " ++" if i + 1 < len(meta) else ""
            all_lines.append(f"  PyLean.Tier2.{m['module']}.entries{suffix}")
    all_lines += ["", "end PyLean.Tier2.CompileCertsCFG2All", ""]
    all_path.write_text("\n".join(all_lines), encoding="utf-8")
    return meta


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true", help="Count certs without writing Lean files")
    ap.add_argument("--limit-shards", type=int, default=None, help="Emit at most N shards")
    ap.add_argument("--out-dir", type=pathlib.Path, default=DEFAULT_OUT_DIR)
    ap.add_argument("--max-code-bytes", type=int, default=240)
    ap.add_argument("--max-per-shard", type=int, default=100)
    ap.add_argument("--summary-path", type=pathlib.Path, default=DEFAULT_SUMMARY_PATH)
    args = ap.parse_args()

    certs, op_hist, dedup = collect_certs(args.max_code_bytes)
    n_shards = (len(certs) + args.max_per_shard - 1) // args.max_per_shard
    stats = {
        "total_new_certs": len(certs),
        "estimated_cumulative": dedup["old_keys"] + len(certs),
        "shards": n_shards,
        "max_code_bytes": args.max_code_bytes,
        "max_per_shard": args.max_per_shard,
        "dedup": dedup,
        "distinct_ops_used": len(op_hist),
        "ops_used": dict(op_hist.most_common()),
        "has_for_iter": sum(1 for c in certs if "FOR_ITER" in c["used_ops"]),
        "has_call_kw": sum(1 for c in certs if "CALL_KW" in c["used_ops"]),
        "has_call_ex": sum(1 for c in certs if "CALL_FUNCTION_EX" in c["used_ops"]),
        "has_super": sum(1 for c in certs if "LOAD_SUPER_ATTR" in c["used_ops"]),
        "has_raise": sum(1 for c in certs if "RAISE_VARARGS" in c["used_ops"]),
        "has_import": sum(1 for c in certs if "IMPORT_NAME" in c["used_ops"]),
        "has_closure": sum(1 for c in certs if "LOAD_DEREF" in c["used_ops"] or "STORE_DEREF" in c["used_ops"] or "COPY_FREE_VARS" in c["used_ops"]),
        "has_fstring": sum(1 for c in certs if "BUILD_STRING" in c["used_ops"] or "FORMAT_SIMPLE" in c["used_ops"]),
        "has_build_map": sum(1 for c in certs if "BUILD_MAP" in c["used_ops"]),
        "has_slice": sum(1 for c in certs if "BINARY_SLICE" in c["used_ops"] or "BUILD_SLICE" in c["used_ops"] or "STORE_SLICE" in c["used_ops"]),
        "has_unpack": sum(1 for c in certs if "UNPACK_SEQUENCE" in c["used_ops"]),
    }
    if args.dry_run:
        print("COMPILE_CFG2_DRY_RUN:", json.dumps({k: v for k, v in stats.items() if k != "ops_used"}, indent=2))
        print("OPS_USED_TOP:", op_hist.most_common(40))
        return

    meta = emit_shards(certs, args.out_dir, args.max_per_shard, args.limit_shards)
    stats["emitted_shards"] = len(meta)
    stats["emitted_certs"] = sum(m["certs"] for m in meta)
    stats["shard_list"] = meta
    args.summary_path.parent.mkdir(parents=True, exist_ok=True)
    args.summary_path.write_text(json.dumps(stats, indent=2) + "\n", encoding="utf-8")
    print("COMPILE_CFG2_SWEEP:", json.dumps({k: v for k, v in stats.items() if k not in ("shard_list", "ops_used")}))
    print(f"Summary written to {args.summary_path}")


if __name__ == "__main__":
    main()
