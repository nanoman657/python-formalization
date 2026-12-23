#!/usr/bin/env python3
"""Extract CPython 3.15.2 opcode handlers & stack effects from Python/bytecodes.c."""
from __future__ import annotations

import json
import os
import re

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
BYTECODES_C = "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/bytecodes.c"
OUT_JSON = os.path.join(REPO, "bench", "ceval_opcodes_315.json")

CORE_OPS = [
    # Core (25)
    "NOP", "NOT_TAKEN", "RESUME", "POP_TOP", "PUSH_NULL",
    "LOAD_FAST", "LOAD_FAST_BORROW", "LOAD_FAST_CHECK", "LOAD_FAST_AND_CLEAR",
    "LOAD_FAST_LOAD_FAST", "LOAD_FAST_BORROW_LOAD_FAST_BORROW",
    "STORE_FAST", "STORE_FAST_LOAD_FAST", "STORE_FAST_STORE_FAST",
    "LOAD_CONST", "LOAD_SMALL_INT",
    "UNARY_NEGATIVE", "UNARY_NOT", "UNARY_INVERT", "TO_BOOL",
    "BINARY_OP", "COMPARE_OP",
    "JUMP_FORWARD", "POP_JUMP_IF_FALSE", "POP_JUMP_IF_TRUE",
    # Family 1 (12)
    "RETURN_VALUE", "LOAD_COMMON_CONSTANT", "COPY", "SWAP", "IS_OP",
    "POP_JUMP_IF_NONE", "POP_JUMP_IF_NOT_NONE",
    "END_FOR", "POP_ITER", "JUMP_BACKWARD", "JUMP_BACKWARD_NO_INTERRUPT", "DELETE_FAST",
    # Family 2 (14)
    "BUILD_TUPLE", "BUILD_LIST", "BUILD_SLICE", "BUILD_SET", "BUILD_MAP", "BUILD_STRING",
    "UNPACK_SEQUENCE", "BINARY_SLICE", "DELETE_SUBSCR", "STORE_SUBSCR",
    "CONTAINS_OP", "CONVERT_VALUE", "FORMAT_SIMPLE", "FORMAT_WITH_SPEC",
    # Family 3 (8)
    "STORE_GLOBAL", "LOAD_ATTR", "STORE_ATTR", "LOAD_SUPER_ATTR",
    "LOAD_SPECIAL", "CALL", "CALL_KW", "CALL_FUNCTION_EX",
    # Family 4 (9)
    "GET_ITER", "FOR_ITER", "LOAD_DEREF", "STORE_DEREF",
    "MAKE_FUNCTION", "MAKE_CELL", "PUSH_EXC_INFO", "CHECK_EXC_MATCH", "POP_EXCEPT",
    # Family 5 (6) + cross-frame/generator (2) = 76
    "LOAD_GLOBAL", "IMPORT_NAME", "IMPORT_FROM", "COPY_FREE_VARS",
    "RAISE_VARARGS", "RERAISE", "YIELD_VALUE", "INTERPRETER_EXIT",
]


def main() -> None:
    txt = open(BYTECODES_C, encoding="utf-8").read()
    # Extract inst(NAME, (inputs -- outputs)) { ... }
    extracted: dict[str, dict] = {}
    for m in re.finditer(r"(?:inst|pure\s+inst|macro)\((\w+),\s*\(([^)]*)--([^)]*)\)\)", txt):
        name, ins_s, outs_s = m.group(1), m.group(2).strip(), m.group(3).strip()
        ins = [x.strip() for x in ins_s.split(",") if x.strip()]
        outs = [x.strip() for x in outs_s.split(",") if x.strip()]
        extracted[name] = {
            "pops": len(ins),
            "pushes": len(outs),
            "inputs": ins,
            "outputs": outs,
        }
    matched = {op: extracted[op] for op in CORE_OPS if op in extracted}
    os.makedirs(os.path.dirname(OUT_JSON), exist_ok=True)
    with open(OUT_JSON, "w") as fp:
        json.dump(matched, fp, indent=2)
    print(f"Parsed {len(extracted)} definitions from bytecodes.c; matched {len(matched)}/{len(CORE_OPS)} core opcodes")
    for op in CORE_OPS[:10]:
        if op in matched:
            print(f"  {op}: pops={matched[op]['pops']} pushes={matched[op]['pushes']}")


if __name__ == "__main__":
    main()
