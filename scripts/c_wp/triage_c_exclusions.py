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
