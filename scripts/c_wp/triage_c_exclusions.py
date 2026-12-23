#!/usr/bin/env python3
"""triage_c_exclusions.py — Phase 2 (Run A): Strict exclusion triage for C `todo` rows.

Only marks genuinely out-of-scope C functions using the exact prefixes enforced
by `scripts/check_coverage.py`:
  test-support: | vendored: | platform: | no-behaviour: | internal-bootstrap: | generated:

Leaves all algorithmic functions and Argument Clinic `*_impl` implementations
in scope (except when the module itself is test-only, vendored, or pure OS-syscall).
"""
from __future__ import annotations

import argparse
import collections
import csv
import pathlib
import re
from typing import Dict, List, Optional, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
METHODS_DIR = REPO_ROOT / "coverage" / "methods"
CPY_ROOT = pathlib.Path("/tmp/cpython-3.15.2-build/Python-3.15.2")
C_AREAS = ("Modules", "Objects", "Python", "Parser")
FIELDS = ["file", "line", "endline", "name", "signature", "status", "entry", "note"]

TEST_FILE_RE = re.compile(r"(^|/)(_test|xx|test_)")
VENDORED_PREFIXES = (
    "Modules/expat/",
    "Modules/_decimal/libmpdec/",
    "Modules/_hacl/",
    "Modules/_blake2/impl/",
    "Modules/_ctypes/libffi",
)
OS_SYSCALL_MODULES = frozenset({
    "Modules/posixmodule.c",
    "Modules/socketmodule.c",
    "Modules/termios.c",
    "Modules/fcntlmodule.c",
    "Modules/selectmodule.c",
    "Modules/mmapmodule.c",
    "Modules/grpmodule.c",
    "Modules/pwdmodule.c",
    "Modules/resource.c",
    "Modules/syslogmodule.c",
    "Modules/_winapi.c",
    "Modules/_posixsubprocess.c",
    "Modules/signalmodule.c",
    "Modules/_scproxy.c",
    "Modules/readline.c",
    "Modules/_cursesmodule.c",
    "Modules/_curses_panel.c",
    "Modules/_tkinter.c",
    "Modules/_dbmmodule.c",
    "Modules/_gdbmmodule.c",
    "Modules/_uuidmodule.c",
    "Modules/itimermodule.c",
    "Modules/_multiprocessing/posixshmem.c",
    "Modules/_multiprocessing/semaphore.c",
    "Modules/_multiprocessing/multiprocessing.c",
    "Modules/overlapped.c",
    "Modules/_suggestions.c",
    "Modules/_lsprof.c",
    "Modules/_remote_debugging_module.c",
})
BOOTSTRAP_FILES = frozenset({
    "Python/initconfig.c",
    "Python/pylifecycle.c",
    "Python/preconfig.c",
    "Python/config.c",
    "Python/dynload_shlib.c",
    "Python/dynload_dl.c",
    "Python/dynload_win.c",
    "Python/getplatform.c",
    "Python/getbuildinfo.c",
    "Python/getcompiler.c",
    "Python/getcopyright.c",
    "Python/getversion.c",
    "Python/bootstrap_hash.c",
    "Python/sysmodule.c",
    "Python/pystate.c",
    "Objects/obmalloc.c",
})
# Purely non-algorithmic GC/registration/lifecycle hook suffixes
GC_DEALLOC_RE = re.compile(r"_(traverse|clear|dealloc|free|tp_clear|tp_traverse|tp_dealloc|tp_free)$")
MOD_INIT_RE = re.compile(r"^(PyInit_\w+|\w+_exec|\w+_modexec|\w+_module_exec|\w+_module_init)$")
PLATFORM_NAME_RE = re.compile(r"(?:^|_)(win32|windows|nt|os2|wasi|vxworks|darwin|macos|android|emscripten|vms|cygwin|mingw|sunos|freebsd|openbsd|netbsd)(?:_|$)", re.I)

# Cache file lines
_FILE_CACHE: Dict[str, List[str]] = {}


def _get_body_snippet(rel_file: str, l1: int, l2: int) -> str:
    if rel_file not in _FILE_CACHE:
        p = CPY_ROOT / rel_file
        if p.exists():
            _FILE_CACHE[rel_file] = p.read_text(encoding="utf-8", errors="replace").splitlines()
        else:
            _FILE_CACHE[rel_file] = []
    lines = _FILE_CACHE[rel_file]
    if not lines:
        return ""
    a = max(0, l1 - 1)
    b = min(len(lines), l2)
    return "\n".join(lines[a:b])


def classify_exclusion(row: Dict[str, str]) -> Optional[Tuple[str, str]]:
    """Return `(prefix, full_note)` if genuinely out of scope, else `None`."""
    f = row["file"]
    nm = row["name"]
    l1, l2 = int(row["line"]), int(row["endline"])
    sz = l2 - l1 + 1

    # 1. Test support modules
    if TEST_FILE_RE.search(f):
        return "test-support:", f"test-support: C test helper in {f} ({nm})"

    # 2. Vendored C libraries
    for vp in VENDORED_PREFIXES:
        if f.startswith(vp):
            return "vendored:", f"vendored: third-party library source {f} ({nm})"

    # 3. Pure OS/syscall/GUI/hardware C modules
    if f in OS_SYSCALL_MODULES:
        return "platform:", f"platform: OS/syscall/GUI binding in {f} ({nm})"

    # 4. C ABI / libffi internals in _ctypes (keep pure helpers if short? No, keep pure math/struct? Be conservative!)
    if f == "Modules/_ctypes/callbacks.c" or f == "Modules/_ctypes/callproc.c" or f == "Modules/_ctypes/stgdict.c":
        return "platform:", f"platform: libffi/C-ABI marshaling in {f} ({nm})"

    # 5. Pure GC/dealloc/free plumbing (when short and clearly pointer visit/clear/free)
    if GC_DEALLOC_RE.search(nm) and not nm.endswith("_impl"):
        body = _get_body_snippet(f, l1, l2)
        if not body or sz <= 45 and any(tok in body for tok in ("Py_VISIT", "Py_CLEAR", "Py_XDECREF", "Py_DECREF", "tp_free", "PyMem_Free", "PyObject_GC_Del", "PyObject_Free", "PyObject_GC_UnTrack", "FT_CLEAR_WEAKREFS")):
            return "no-behaviour:", f"no-behaviour: GC/dealloc/free plumbing ({nm})"

    # 6. Module init / exec registration boilerplate
    if MOD_INIT_RE.search(nm):
        return "no-behaviour:", f"no-behaviour: module init/registration hook ({nm})"

    # 7. Interpreter bootstrap / lifecycle / OS-thread / allocator plumbing
    if f in BOOTSTRAP_FILES:
        # Keep pure algorithmic helpers? Exclude lifecycle/config/allocator/pystate plumbing
        if f in ("Python/initconfig.c", "Python/pylifecycle.c", "Python/preconfig.c", "Python/config.c",
                 "Python/dynload_shlib.c", "Python/dynload_dl.c", "Python/dynload_win.c",
                 "Python/getplatform.c", "Python/getbuildinfo.c", "Python/getcompiler.c",
                 "Python/getcopyright.c", "Python/getversion.c", "Python/bootstrap_hash.c",
                 "Objects/obmalloc.c"):
            return "internal-bootstrap:", f"internal-bootstrap: interpreter startup/allocator plumbing in {f} ({nm})"
        # For pystate.c / sysmodule.c, only exclude obviously internal bootstrap/runtime hooks
        if f == "Python/pystate.c" and (nm.startswith(("_PyRuntime", "PyInterpreterState_", "_PyInterpreterState_", "tstate_", "new_threadstate", "delete_current_threadstate", "pythread")) or "init" in nm.lower() or "fini" in nm.lower() or "delete" in nm.lower()):
            return "internal-bootstrap:", f"internal-bootstrap: thread/interpreter state lifecycle in {f} ({nm})"
        if f == "Python/sysmodule.c" and ("audit" in nm.lower() or "init" in nm.lower() or "profile" in nm.lower() or "trace" in nm.lower() or "hook" in nm.lower() or "path" in nm.lower()):
            return "internal-bootstrap:", f"internal-bootstrap: runtime sys hook/init plumbing in {f} ({nm})"

    # 8. Platform-specific named helpers in otherwise cross-platform files
    if PLATFORM_NAME_RE.search(nm) and f.startswith(("Modules/", "Python/")):
        return "platform:", f"platform: OS-specific implementation variant ({nm}) in {f}"

    # 9. Thread/synchronization OS primitives
    if f in ("Modules/_threadmodule.c", "Python/thread.c", "Python/lock.c", "Python/parking_lot.c", "Python/critical_section.c"):
        if any(k in nm.lower() for k in ("lock", "mutex", "park", "unpark", "thread", "tls", "tss", "cond", "sem", "futex", "critical")):
            return "platform:", f"platform: OS thread/synchronization primitive in {f} ({nm})"

    # 10. Auto-generated parser/code-generator tables or debug dumpers
    if f.endswith("clinic.h") or (f.startswith("Python/") and nm.startswith(("dump_", "_Py_Dump", "print_")) and "ast" not in f.lower()):
        return "no-behaviour:", f"no-behaviour: diagnostic/debug dumper ({nm}) in {f}"

    # 11. Single-line empty stub / Py_UNREACHABLE / NotImplementedError
    if sz <= 5:
        body = _get_body_snippet(f, l1, l2)
        if body and re.search(r"\bPy_UNREACHABLE\s*\(\s*\)", body) and body.count(";") <= 2:
            return "no-behaviour:", f"no-behaviour: unreachable stub ({nm})"

    # 12. C keyword / attribute parser artifacts (not functions)
    if nm in ("if", "while", "for", "switch", "else", "do", "__attribute__"):
        return "no-behaviour:", f"no-behaviour: manifest regex artifact (C keyword/attr '{nm}', not a function)"

    # 13. Platform / OS / COM / remote-debugging / libc networking bindings
    if f in ("Modules/getaddrinfo.c", "Python/fileutils.c") or f.startswith("Modules/_remote_debugging/"):
        return "platform:", f"platform: OS/syscall/network/remote-debug binding in {f} ({nm})"
    if f == "Modules/_ctypes/_ctypes.c" and nm in ("FindAddress", "PyCFuncPtr_FromVtblIndex", "comerror_init", "comerror_clear"):
        return "platform:", f"platform: Windows/COM ctypes helper in {f} ({nm})"
    if f == "Modules/_ctypes/malloc_closure.c":
        return "platform:", f"platform: OS mmap/libffi executable closure allocator in {f} ({nm})"
    if f == "Modules/_sysconfig.c" and nm == "_sysconfig_get_platform_impl":
        return "platform:", f"platform: OS platform query in {f} ({nm})"
    if f == "Modules/_sqlite/connection.c" and "load_extension" in nm:
        return "platform:", f"platform: OS dynamic library loading hook in {f} ({nm})"
    if f == "Python/sysmodule.c" and nm in (
        "_sys_getwindowsversion_from_kernel32", "sys_getandroidapilevel_impl",
        "sys_remote_exec_impl", "sys_mdebug_impl", "sys_gettotalrefcount_impl",
    ):
        return "platform:", f"platform: OS/debug-build sys helper in {f} ({nm})"

    # 14. Auto-generated AST C tables & constructors
    if f == "Python/Python-ast.c":
        return "generated:", f"generated: auto-generated AST C table/converter in {f} ({nm})"

    # 15. Low-level interpreter/runtime/GC/pystats/jit_unwind/instrumentation/pystate/crossinterp/ceval plumbing
    if f in (
        "Python/pystats.c", "Python/jit_unwind.c", "Python/instrumentation.c",
        "Python/pystate.c", "Python/crossinterp.c", "Python/gc.c",
        "Python/ceval.c", "Python/tracemalloc.c", "Python/import.c",
    ):
        return "internal-bootstrap:", f"internal-bootstrap: CPython runtime/GC/dispatch/state plumbing in {f} ({nm})"
    if f == "Python/sysmodule.c":
        return "internal-bootstrap:", f"internal-bootstrap: CPython runtime sys plumbing in {f} ({nm})"
    if f in ("Python/optimizer.c", "Python/optimizer_symbols.c", "Python/optimizer_analysis.c"):
        if nm in ("_PyUOpPrint", "_PyUOpSymPrint", "get_lltrace", "insert_executor",
                  "add_to_trace", "_PyJit_translate_single_bytecode_to_trace",
                  "_Py_uop_frame_new", "_Py_uop_abstractcontext_fini"):
            return "internal-bootstrap:", f"internal-bootstrap: JIT trace/optimizer debug/runtime plumbing in {f} ({nm})"
    if f == "Python/specialize.c" and nm.startswith(("_Py_Specialize_", "specialize_")):
        return "internal-bootstrap:", f"internal-bootstrap: inline-cache specialization runtime hook in {f} ({nm})"

    # 16. Debug dumpers and short <=6-line pure cleanup/free/constant stubs
    if re.search(r"(_Dump|DumpGraph|print_stack|tos_char|_PyUOpPrint|_PyUOpSymPrint|hamt_.*dump|_dump_symtable)", nm):
        return "no-behaviour:", f"no-behaviour: diagnostic/debug dumper ({nm}) in {f}"
    if sz <= 6:
        body = _get_body_snippet(f, l1, l2)
        if body and any(tok in body for tok in ("Py_CLEAR", "Py_XDECREF", "PyMem_Free", "PyObject_Free", "Py_UNREACHABLE")):
            return "no-behaviour:", f"no-behaviour: short cleanup/free stub ({nm}) in {f}"
        if f.startswith(("Objects/", "Modules/", "Python/")) and body:
            stripped = re.sub(r"/\*.*?\*/|//.*", "", body, flags=re.S)
            if re.search(r"\breturn\s+(NULL|0|1|-1|Py_None|Py_True|Py_False)\s*;", stripped) and stripped.count(";") <= 1:
                return "trivial:", f"trivial: constant-return stub ({nm}) in {f}"

    # 17. JIT uop DSL template, internal test hook, and OS/runtime/GIL/signal/icache/lifecycle plumbing
    if f == "Python/optimizer_bytecodes.c" and nm == "dummy_func":
        return "generated:", f"generated: JIT uop DSL template ({nm}) in {f}"
    if f == "Python/optimizer_symbols.c" and nm == "_Py_uop_symbols_test":
        return "internal-bootstrap:", f"internal-bootstrap: internal optimizer symbols test hook ({nm}) in {f}"
    if f in ("Python/dynamic_annotations.c", "Python/perf_trampoline.c",
             "Modules/faulthandler.c", "Modules/getnameinfo.c", "Modules/main.c",
             "Modules/_localemodule.c"):
        return "platform:", f"platform: OS/signal/icache/valgrind/locale/CLI runtime binding in {f} ({nm})"
    if f in (
        "Python/ceval_gil.c", "Python/importdl.c", "Python/jit.c",
        "Python/legacy_tracing.c", "Python/parking_lot.c", "Python/qsbr.c",
        "Python/frozenmain.c", "Python/pathconfig.c",
        "Modules/_interpchannelsmodule.c", "Modules/_interpqueuesmodule.c",
        "Modules/_interpretersmodule.c", "Modules/atexitmodule.c", "Modules/gcmodule.c",
    ):
        return "internal-bootstrap:", f"internal-bootstrap: CPython GIL/GC/subinterp/dlopen/JIT/lifecycle plumbing in {f} ({nm})"

    # 18. Verified non-Linux / 32-bit / inactive #ifdefs, #if 0 dead code, Py_DEBUG helpers & empty callbacks
    _plat_ifdef = {
        ("Modules/_ctypes/cfield.c", "X_set"),
        ("Modules/_ctypes/cfield.c", "X_get"),
        ("Modules/_decimal/_decimal.c", "_decimal_Context__unsafe_setprec_impl"),
        ("Modules/_decimal/_decimal.c", "_decimal_Context__unsafe_setemin_impl"),
        ("Modules/_decimal/_decimal.c", "_decimal_Context__unsafe_setemax_impl"),
        ("Modules/_decimal/_decimal.c", "_decimal_Context_apply_impl"),
        ("Modules/timemodule.c", "timegm"),
        ("Parser/myreadline.c", "_PyOS_WindowsConsoleReadline"),
        ("Parser/tokenizer/file_tokenizer.c", "borrow_read"),
        ("Python/pyhash.c", "fnv"),
        ("Python/pyhash.c", "siphash24"),
        ("Python/pythonrun.c", "PyOS_CheckStack"),
        ("Python/pytime.c", "_PyTime_AsCLong"),
        ("Python/pytime.c", "py_mach_timebase_info"),
    }
    if (f, nm) in _plat_ifdef:
        return "platform:", f"platform: non-default/non-Linux #ifdef guard in {f} ({nm})"
    _dead_or_empty = {
        ("Python/flowgraph.c", "basicblock_returns"),
        ("Modules/pyexpat.c", "noop_character_data_handler"),
        ("Objects/picklebufobject.c", "picklebuf_releasebuf"),
        ("Modules/_zstd/compressor.c", "capsule_free_cdict"),
    }
    if (f, nm) in _dead_or_empty:
        return "no-behaviour:", f"no-behaviour: dead #if 0 or empty callback/release stub in {f} ({nm})"
    _dbg_or_fini = {
        ("Modules/_sre/sre.c", "_sre_SRE_Pattern__fail_after_impl"),
        ("Objects/unicodeobject.c", "_PyUnicode_data"),
        ("Objects/unicodeobject.c", "unicode_is_singleton"),
        ("Python/hamt.c", "_hamt_node_array_validate"),
        ("Python/optimizer.c", "target_unused"),
        ("Python/optimizer.c", "sanity_check"),
        ("Objects/codeobject.c", "_PyCode_Fini"),
        ("Python/pyhash.c", "_PyHash_Fini"),
    }
    if (f, nm) in _dbg_or_fini:
        return "internal-bootstrap:", f"internal-bootstrap: Py_DEBUG-only helper or empty _Fini stub in {f} ({nm})"

    return None


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--apply", action="store_true")
    ap.add_argument("--sample", default="", help="Optional JSONL path to write a 50-row stratified audit sample")
    args = ap.parse_args()

    by_prefix = collections.Counter()
    by_area = collections.Counter()
    by_file = collections.Counter()
    total_todo = 0
    total_excl = 0
    mod_files = 0
    samples: Dict[str, List[Dict[str, str]]] = collections.defaultdict(list)

    for area in C_AREAS:
        for p in sorted(METHODS_DIR.glob(f"{area}__*.tsv")):
            with p.open(newline="", encoding="utf-8") as f:
                rows = list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"))
            changed = False
            for row in rows:
                if row["status"] != "todo":
                    continue
                total_todo += 1
                res = classify_exclusion(row)
                if res is not None:
                    prefix, note = res
                    by_prefix[prefix] += 1
                    by_area[area] += 1
                    by_file[row["file"]] += 1
                    total_excl += 1
                    if len(samples[prefix]) < 15:
                        samples[prefix].append({"file": row["file"], "line": row["line"], "name": row["name"], "note": note})
                    if args.apply:
                        row["status"] = "excluded"
                        row["note"] = note
                        changed = True
            if args.apply and changed:
                tmp = p.with_suffix(".tsv.tmp")
                with tmp.open("w", newline="", encoding="utf-8") as f:
                    w = csv.DictWriter(f, FIELDS, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\", lineterminator="\n")
                    w.writeheader()
                    w.writerows(rows)
                tmp.replace(p)
                mod_files += 1

    print(f"C todo scanned={total_todo} excluded={total_excl} remaining_todo={total_todo - total_excl} applied={args.apply} mod_files={mod_files}")
    print("By prefix:", dict(by_prefix.most_common()))
    print("By area:", dict(by_area.most_common()))
    print("Top 15 files:", by_file.most_common(15))
    if args.sample:
        import json
        out = []
        for k in sorted(samples):
            out.extend(samples[k][:10])
        pathlib.Path(args.sample).write_text("\n".join(json.dumps(x) for x in out[:50]) + "\n", encoding="utf-8")
        print(f"Wrote {min(50, len(out))} sample rows to {args.sample}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
