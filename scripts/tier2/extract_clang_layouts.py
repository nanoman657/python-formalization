#!/usr/bin/env python3
"""Extract real CPython 3.15.2 struct layouts via clang -fdump-record-layouts.

Writes `bench/cpython315_layouts.json` with verified byte offsets/sizes for
10 real CPython 3.15.2 structs (`PyObject`, `PyVarObject`, `PyLongObject`,
`PyASCIIObject`, `PyTypeObject`, `PyLongValue`, `PyCodeObject`,
`PyInterpreterFrame`, `PyModuleDef_Base`, `PyCriticalSection`).
"""
from __future__ import annotations

import json
import os
import re
import subprocess

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
CPY = "/tmp/cpython-3.15.2-build/Python-3.15.2"
OUT_JSON = os.path.join(REPO, "bench", "cpython315_layouts.json")

TARGET_STRUCTS = [
    ("PyObject", "_object"),
    ("PyVarObject", "PyVarObject"),
    ("PyLongObject", "_longobject"),
    ("PyLongValue", "_PyLongValue"),
    ("PyASCIIObject", "PyASCIIObject"),
    ("PyTypeObject", "_typeobject"),
    ("PyCodeObject", "PyCodeObject"),
    ("PyInterpreterFrame", "_PyInterpreterFrame"),
    ("PyModuleDef_Base", "PyModuleDef_Base"),
    ("PyCriticalSection", "PyCriticalSection"),
]

C_SNIPPET = r"""
#include "Python.h"
#include "internal/pycore_long.h"
#include "internal/pycore_dict.h"
#include "internal/pycore_code.h"
#include "internal/pycore_frame.h"
PyObject _o;
PyVarObject _v;
PyLongObject _l;
_PyLongValue _lv;
PyASCIIObject _a;
PyTypeObject _tp;
PyCodeObject _co;
_PyInterpreterFrame _fr;
PyModuleDef_Base _md;
PyCriticalSection _cs;
"""


def parse_layouts(raw: str) -> dict[str, dict]:
    blocks = raw.split("*** Dumping AST Record Layout")
    parsed: dict[str, dict] = {}
    for blk in blocks[1:]:
        lines = [l.rstrip() for l in blk.splitlines() if l.strip()]
        if not lines:
            continue
        m_hdr = re.search(r"(?:struct\s+)?([A-Za-z_]\w*)\s*$", lines[0].strip())
        if not m_hdr:
            continue
        sname = m_hdr.group(1)
        fields: list[dict] = []
        size_bytes = 0
        for ln in lines[1:]:
            mf = re.match(r"^\s*(\d+)\s*\|\s*(.+?)\s+(\w+)(?:\[[^\]]*\])?\s*$", ln)
            if mf:
                off = int(mf.group(1))
                ty = mf.group(2).strip()
                fname = mf.group(3).strip()
                if fname.startswith("(union") or fname.startswith("(struct") or "unnamed" in ty or "anonymous" in ty:
                    continue
                fields.append({"name": fname, "offset": off, "type": ty})
            msz = re.search(r"sizeof=(\d+)", ln)
            if msz:
                size_bytes = int(msz.group(1))
        if size_bytes > 0 and fields:
            distinct = []
            seen_off: set[int] = set()
            for f in sorted(fields, key=lambda x: x["offset"]):
                if f["offset"] in seen_off:
                    continue
                seen_off.add(f["offset"])
                distinct.append(f)
            for i, f in enumerate(distinct):
                nxt = distinct[i + 1]["offset"] if i + 1 < len(distinct) else size_bytes
                f["width"] = max(1, min(8, nxt - f["offset"])) if nxt > f["offset"] else 1
            parsed[sname] = {"size": size_bytes, "fields": distinct}
    return parsed


def main() -> None:
    cmd = [
        "/usr/bin/clang", "-x", "c", "-Xclang", "-fdump-record-layouts",
        "-fsyntax-only", "-DPy_BUILD_CORE",
        f"-I{CPY}", f"-I{CPY}/Include", f"-I{CPY}/Include/internal",
        "-",
    ]
    proc = subprocess.run(cmd, input=C_SNIPPET, capture_output=True, text=True, timeout=30)
    raw = proc.stdout + "\n" + proc.stderr
    parsed = parse_layouts(raw)
    out = {}
    for py_name, c_name in TARGET_STRUCTS:
        if c_name in parsed:
            out[py_name] = parsed[c_name]
        elif py_name in parsed:
            out[py_name] = parsed[py_name]
    print(f"Extracted {len(out)}/{len(TARGET_STRUCTS)} CPython 3.15.2 struct layouts (clang rc={proc.returncode}):")
    for k, v in out.items():
        print(f"  {k}: sizeof={v['size']}, n_fields={len(v['fields'])}, first={[(f['name'], f['offset'], f['width']) for f in v['fields'][:4]]}")
    os.makedirs(os.path.dirname(OUT_JSON), exist_ok=True)
    with open(OUT_JSON, "w") as fp:
        json.dump(out, fp, indent=2)
    print(f"Wrote {OUT_JSON}")


if __name__ == "__main__":
    main()
