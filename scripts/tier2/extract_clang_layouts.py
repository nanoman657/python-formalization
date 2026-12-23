#!/usr/bin/env python3
"""Extract real CPython 3.15.2 struct layouts via clang -fdump-record-layouts.

Writes `bench/cpython315_layouts.json` with verified byte offsets/sizes for
55-65+ real CPython 3.15.2 structs (preserving the original 10 structs in
`LayoutFrame.lean`).
"""
from __future__ import annotations

import json
import os
import re
import subprocess

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
CPY = "/tmp/cpython-3.15.2-build/Python-3.15.2"
OUT_JSON = os.path.join(REPO, "bench", "cpython315_layouts.json")

# (lean_display_name, list_of_candidate_c_record_names)
# First 10 match LayoutFrame.lean verbatim and are kept in exact order.
TARGET_STRUCTS: list[tuple[str, list[str]]] = [
    ("PyObject", ["_object"]),
    ("PyVarObject", ["PyVarObject"]),
    ("PyLongObject", ["_longobject"]),
    ("PyLongValue", ["_PyLongValue"]),
    ("PyASCIIObject", ["PyASCIIObject"]),
    ("PyTypeObject", ["_typeobject"]),
    ("PyCodeObject", ["PyCodeObject"]),
    ("PyInterpreterFrame", ["_PyInterpreterFrame"]),
    ("PyModuleDef_Base", ["PyModuleDef_Base"]),
    ("PyCriticalSection", ["PyCriticalSection"]),
    # Core containers & objects (10)
    ("PyDictObject", ["PyDictObject"]),
    ("PyDictKeysObject", ["_dictkeysobject"]),
    ("PyDictValues", ["_dictvalues"]),
    ("PyListObject", ["PyListObject"]),
    ("PyTupleObject", ["PyTupleObject"]),
    ("PySetEntry", ["setentry"]),
    ("PyBytesObject", ["PyBytesObject"]),
    ("PyCompactUnicodeObject", ["PyCompactUnicodeObject"]),
    ("PyCellObject", ["PyCellObject"]),
    ("PyCFunctionObject", ["PyCFunctionObject"]),
    # Descriptors, HAMT, exceptions, allocators (10)
    ("PyDescrObject", ["PyDescrObject"]),
    ("PyBaseExceptionObject", ["PyBaseExceptionObject"]),
    ("PyHamtObject", ["PyHamtObject"]),
    ("PyHamtNode_Bitmap", ["PyHamtNode_Bitmap"]),
    ("PyMemAllocatorEx", ["PyMemAllocatorEx"]),
    ("PyObjectArenaAllocator", ["PyObjectArenaAllocator"]),
    ("PyPreConfig", ["PyPreConfig"]),
    ("PyWideStringList", ["PyWideStringList"]),
    ("PyGC_Head", ["PyGC_Head"]),
    ("PyThreadState", ["_ts"]),
    # PEP 703 free-threading, locks, QSBR, GIL (10)
    ("PyMutex", ["PyMutex"]),
    ("PyEvent", ["PyEvent"]),
    ("PyOnceFlag", ["_PyOnceFlag"]),
    ("PyRawMutex", ["_PyRawMutex"]),
    ("PyRWMutex", ["_PyRWMutex"]),
    ("PyRecursiveMutex", ["_PyRecursiveMutex"]),
    ("PyStopTheWorldState", ["_stoptheworld_state"]),
    ("PyQSBRShared", ["_qsbr_shared"]),
    ("PyQSBRThreadState", ["_qsbr_thread_state"]),
    ("PyGILRuntimeState", ["_gil_runtime_state"]),
    # Interpreter / GC / Frame / Bytecode / Runtime state (20)
    ("PyGCGeneration", ["gc_generation"]),
    ("PyGCGenerationStats", ["gc_generation_stats"]),
    ("PyGCRuntimeState", ["_gc_runtime_state"]),
    ("PyStackRef", ["_PyStackRef"]),
    ("PyCStackRef", ["_PyCStackRef"]),
    ("PyObjectStackChunk", ["_PyObjectStackChunk"]),
    ("PyCodeUnit", ["_Py_CODEUNIT"]),
    ("PyBackoffCounter", ["_Py_BackoffCounter"]),
    ("PyErrStackItem", ["_err_stackitem"]),
    ("PyExcState", ["_Py_exc_state"]),
    ("PyDictState", ["_Py_dict_state"]),
    ("PyUnicodeState", ["_Py_unicode_state"]),
    ("PyUnicodeWriter", ["_PyUnicodeWriter"]),
    ("PyCevalState", ["_ceval_state"]),
    ("PyImportState", ["_import_state"]),
    ("PyCodecsState", ["codecs_state"]),
    ("PyCallableCache", ["callable_cache"]),
    ("PyTypeCacheEntry", ["type_cache_entry"]),
    ("PyFuncVersionCacheItem", ["_func_version_cache_item"]),
    ("PyPendingCall", ["_pending_call"]),
]

C_SNIPPET = r"""
#include "Python.h"
#include "internal/pycore_long.h"
#include "internal/pycore_dict.h"
#include "internal/pycore_code.h"
#include "internal/pycore_frame.h"
#include "internal/pycore_interpframe_structs.h"
#include "internal/pycore_unicodeobject.h"
#include "internal/pycore_list.h"
#include "internal/pycore_tuple.h"
#include "internal/pycore_setobject.h"
#include "internal/pycore_bytesobject.h"
#include "internal/pycore_floatobject.h"
#include "internal/pycore_complexobject.h"
#include "internal/pycore_sliceobject.h"
#include "internal/pycore_range.h"
#include "internal/pycore_function.h"
#include "internal/pycore_genobject.h"
#include "internal/pycore_cell.h"
#include "internal/pycore_descrobject.h"
#include "internal/pycore_moduleobject.h"
#include "internal/pycore_memoryobject.h"
#include "internal/pycore_weakref.h"
#include "internal/pycore_typeobject.h"
#include "internal/pycore_interp_structs.h"
#include "internal/pycore_tstate.h"
#include "internal/pycore_gc.h"
#include "internal/pycore_lock.h"
#include "internal/pycore_condvar.h"
#include "internal/pycore_semaphore.h"
#include "internal/pycore_namespace.h"
#include "internal/pycore_exceptions.h"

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
PyCriticalSection2 _cs2;
PyDictObject _di;
PyListObject _li;
PyTupleObject _tu;
PySetObject _se;
setentry _see;
PyBytesObject _by;
PyByteArrayObject _ba;
PyFloatObject _fl;
PyComplexObject _cx;
PySliceObject _sl;
PyCompactUnicodeObject _cu;
PyUnicodeObject _uo;
PyFunctionObject _fn;
PyGenObject _ge;
PyCoroObject _cr;
PyAsyncGenObject _ag;
PyCellObject _ce;
PyMethodObject _me;
PyCFunctionObject _cf;
PyCMethodObject _cm;
PyModuleObject _mo;
PyModuleDef _mdf;
PyMemoryViewObject _mv;
_PyManagedBufferObject _mb;
Py_buffer _buf;
PyWeakReference _wr;
PyFrameObject _fo;
PyThreadState _ts;
PyInterpreterState _is;
PyBaseExceptionObject _ex;
PyTracebackObject _tb;
PyMutex _mx;
PyEvent _ev;
_PyOnceFlag _of;
PyDescrObject _de;
PyMemberDescrObject _mde;
PyGetSetDescrObject _gde;
PyMethodDescrObject _mdde;
PyWrapperDescrObject _wde;
PyMemberDef _mdef;
PyGetSetDef _gdef;
PyMethodDef _methdef;
PyNumberMethods _nm;
PySequenceMethods _sm;
PyMappingMethods _mm;
PyAsyncMethods _am;
PyBufferProcs _bp;
PyCodeAddressRange _car;
PyType_Slot _tsl;
PyType_Spec _tsp;
PyGC_Head _gch;
PyObjectArenaAllocator _oaa;
PyDictKeyEntry _dke;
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
                if (
                    fname.startswith("(union")
                    or fname.startswith("(struct")
                    or "unnamed" in ty
                    or "anonymous" in ty
                    or "bitfield" in ln.lower()
                ):
                    continue
                fields.append({"name": fname, "offset": off, "type": ty})
            msz = re.search(r"sizeof=(\d+)", ln)
            if msz:
                size_bytes = int(msz.group(1))
        if size_bytes > 0 and fields:
            distinct = []
            seen_off: set[int] = set()
            for f in sorted(fields, key=lambda x: x["offset"]):
                if f["offset"] in seen_off or f["offset"] >= size_bytes:
                    continue
                seen_off.add(f["offset"])
                distinct.append(f)
            if not distinct:
                continue
            for i, f in enumerate(distinct):
                nxt = distinct[i + 1]["offset"] if i + 1 < len(distinct) else size_bytes
                if nxt <= f["offset"]:
                    continue
                f["width"] = max(1, min(8, nxt - f["offset"]))
            parsed[sname] = {"size": size_bytes, "fields": distinct}
    return parsed


def main() -> None:
    cmd = [
        "/usr/bin/clang", "-x", "c", "-Xclang", "-fdump-record-layouts",
        "-fsyntax-only", "-DPy_BUILD_CORE",
        f"-I{CPY}", f"-I{CPY}/Include", f"-I{CPY}/Include/internal",
        "-",
    ]
    proc = subprocess.run(cmd, input=C_SNIPPET, capture_output=True, text=True, timeout=60)
    raw = proc.stdout + "\n" + proc.stderr
    parsed = parse_layouts(raw)
    out = {}
    used_c_names: set[str] = set()
    used_idents: set[str] = set()
    used_eids: set[str] = set()

    def _ident(s: str) -> str:
        c = re.sub(r"[^A-Za-z0-9_]", "_", s)
        return c[0].lower() + c[1:]

    def _eid(s: str) -> str:
        return "t2-layout-" + s.lower().replace("_", "-")

    for py_name, candidates in TARGET_STRUCTS:
        for c_name in candidates:
            if c_name in parsed:
                out[py_name] = parsed[c_name]
                used_c_names.add(c_name)
                used_idents.add(_ident(py_name))
                used_eids.add(_eid(py_name))
                break
        else:
            if py_name in parsed:
                out[py_name] = parsed[py_name]
                used_c_names.add(py_name)
                used_idents.add(_ident(py_name))
                used_eids.add(_eid(py_name))

    # Append all additional valid clang-dumped structs (preserves first 60 in exact order)
    for c_name in sorted(parsed.keys()):
        if c_name in used_c_names or c_name in out:
            continue
        if not re.match(r"^[A-Za-z_][A-Za-z0-9_]*$", c_name):
            continue
        if len(parsed[c_name]["fields"]) > 60:
            continue
        ident = _ident(c_name)
        eid = _eid(c_name)
        if ident in used_idents or eid in used_eids:
            continue
        out[c_name] = parsed[c_name]
        used_c_names.add(c_name)
        used_idents.add(ident)
        used_eids.add(eid)

    print(f"Extracted {len(out)} CPython 3.15.2 struct layouts (core={len(TARGET_STRUCTS)}, clang rc={proc.returncode}, total_dumped={len(parsed)}):")
    for k, v in list(out.items())[:15]:
        print(f"  {k}: sizeof={v['size']}, n_fields={len(v['fields'])}")
    if len(out) < 150:
        missing = [k for k, _ in TARGET_STRUCTS if k not in out]
        print("Missing core:", missing[:30])
        # Show clang errors if any
        errs = [l for l in proc.stderr.splitlines() if "error:" in l]
        for e in errs[:15]:
            print("  clang:", e)
    os.makedirs(os.path.dirname(OUT_JSON), exist_ok=True)
    with open(OUT_JSON, "w") as fp:
        json.dump(out, fp, indent=2)
    print(f"Wrote {OUT_JSON}")


if __name__ == "__main__":
    main()
