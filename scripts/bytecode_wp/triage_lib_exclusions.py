#!/usr/bin/env python3
"""triage_lib_exclusions.py — Wave 1 (A1): Strict AST-verified exclusion triage for Lib `todo` rows.

Only marks genuinely out-of-scope `status == "todo"` rows in `coverage/methods/Lib__*.tsv`
using exact prefixes enforced by `scripts/check_coverage.py`:
  test-support: | platform: | no-behaviour: | trivial: | internal-bootstrap:

NEVER modifies existing `modelled` or `excluded` rows.
"""
from __future__ import annotations

import argparse
import ast
import collections
import csv
import json
import pathlib
import re
import textwrap
from typing import Dict, List, Optional, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
METHODS_DIR = REPO_ROOT / "coverage" / "methods"
CPY_ROOT = pathlib.Path("/tmp/cpython-3.15.2-build/Python-3.15.2")
CKPT_PATH = REPO_ROOT / "coverage" / "spec_pipeline_checkpoint.jsonl"
FIELDS = ["file", "line", "endline", "name", "signature", "status", "entry", "note"]

TEST_PATH_RE = re.compile(r"^Lib/(?:test/|unittest/|[^/]+/test/|[^/]+/[^/]+/test/|idlelib/idle_test/|tkinter/test/)")
TEST_FILES = frozenset({"Lib/doctest.py"})
PLATFORM_PREFIXES = (
    "Lib/tkinter/",
    "Lib/idlelib/",
    "Lib/turtledemo/",
    "Lib/curses/",
    "Lib/ensurepip/",
    "Lib/venv/",
    "Lib/_pyrepl/",
    "Lib/ctypes/macholib/",
    "Lib/asyncio/windows_",
    "Lib/asyncio/proactor_events.py",
)
PLATFORM_FILES = frozenset({
    "Lib/turtle.py",
    "Lib/webbrowser.py",
    "Lib/pty.py",
    "Lib/tty.py",
    "Lib/antigravity.py",
    "Lib/this.py",
    "Lib/ctypes/wintypes.py",
    "Lib/_osx_support.py",
    "Lib/nturl2path.py",
    "Lib/winsound.py",
})
BOOTSTRAP_FILES = frozenset({
    "Lib/importlib/_bootstrap.py",
    "Lib/importlib/_bootstrap_external.py",
})


def load_ckpt() -> Dict[str, Dict]:
    out: Dict[str, Dict] = {}
    if not CKPT_PATH.exists():
        return out
    for ln in CKPT_PATH.read_text(encoding="utf-8").splitlines():
        if not ln.strip():
            continue
        rec = json.loads(ln)
        k = rec.get("key") or f"{rec.get('py_file')}::{rec.get('name')}"
        out[k] = rec
    return out


_SRC_CACHE: Dict[str, List[str]] = {}
_AST_CACHE: Dict[str, Dict[int, List[ast.AST]]] = {}


def _load_file_ast_index(rel_file: str) -> Dict[int, List[ast.AST]]:
    if rel_file not in _AST_CACHE:
        idx: Dict[int, List[ast.AST]] = collections.defaultdict(list)
        p = CPY_ROOT / rel_file
        if p.exists():
            src = p.read_text(encoding="utf-8", errors="ignore")
            try:
                tree = ast.parse(src, filename=rel_file)
                for node in ast.walk(tree):
                    if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)):
                        idx[node.lineno].append(node)
            except SyntaxError:
                pass
        _AST_CACHE[rel_file] = dict(idx)
    return _AST_CACHE[rel_file]


def get_func_ast(rel_file: str, line: int, endline: int, name: str = "") -> Optional[ast.AST]:
    idx = _load_file_ast_index(rel_file)
    short = name.split(".")[-1] if name else ""
    if idx:
        for d in (0, -1, 1, -2, 2, -3, 3):
            cands = idx.get(line + d)
            if not cands:
                continue
            if short:
                matched = [n for n in cands if getattr(n, "name", "") == short]
                if len(matched) == 1:
                    return matched[0]
                if matched:
                    return matched[0]
            elif len(cands) == 1:
                return cands[0]
    if rel_file not in _SRC_CACHE:
        p = CPY_ROOT / rel_file
        _SRC_CACHE[rel_file] = p.read_text(encoding="utf-8", errors="ignore").splitlines() if p.exists() else []
    lines = _SRC_CACHE[rel_file]
    if not lines or line < 1 or endline < line or line > len(lines):
        return None
    snippet = textwrap.dedent("\n".join(lines[line - 1 : min(endline, len(lines))]))
    try:
        mod = ast.parse(snippet)
    except SyntaxError:
        return None
    if len(mod.body) == 1 and isinstance(mod.body[0], (ast.FunctionDef, ast.AsyncFunctionDef)):
        return mod.body[0]
    return None


def strip_docstring(body: List[ast.stmt]) -> List[ast.stmt]:
    if (
        body
        and isinstance(body[0], ast.Expr)
        and isinstance(body[0].value, ast.Constant)
        and isinstance(body[0].value.value, str)
    ):
        return body[1:]
    return body


def is_not_implemented_raise(stmt: ast.stmt) -> bool:
    if not isinstance(stmt, ast.Raise) or stmt.exc is None:
        return False
    exc = stmt.exc
    if isinstance(exc, ast.Name) and exc.id == "NotImplementedError":
        return True
    if isinstance(exc, ast.Call) and isinstance(exc.func, ast.Name) and exc.func.id == "NotImplementedError":
        return True
    return False


def is_no_behaviour(fn: ast.AST) -> bool:
    body = strip_docstring(getattr(fn, "body", []))
    if not body:
        return True
    for s in body:
        if isinstance(s, ast.Pass):
            continue
        if isinstance(s, ast.Expr) and isinstance(s.value, ast.Constant) and s.value.value is Ellipsis:
            continue
        if is_not_implemented_raise(s):
            continue
        return False
    return True


def is_decorator_stub(fn: ast.AST) -> Optional[str]:
    decs = []
    for d in getattr(fn, "decorator_list", []):
        if isinstance(d, ast.Name):
            decs.append(d.id)
        elif isinstance(d, ast.Attribute):
            decs.append(d.attr)
    if "overload" in decs:
        return "overload"
    if "abstractmethod" in decs and is_no_behaviour(fn):
        return "abstractmethod"
    return None


def is_trivial_body(fn: ast.AST) -> bool:
    body = strip_docstring(getattr(fn, "body", []))
    if len(body) != 1:
        return False
    s = body[0]
    if isinstance(s, ast.Return):
        v = s.value
        if v is None or isinstance(v, ast.Constant):
            return True
        if isinstance(v, ast.Name):
            return True
        if isinstance(v, ast.Attribute) and isinstance(v.value, ast.Name) and v.value.id == "self":
            return True
        return False
    if isinstance(s, ast.Assign) and len(s.targets) == 1:
        t, v = s.targets[0], s.value
        if (
            isinstance(t, ast.Attribute)
            and isinstance(t.value, ast.Name)
            and t.value.id == "self"
            and isinstance(v, (ast.Name, ast.Constant))
        ):
            return True
    return False


def classify_todo(row: Dict[str, str], ckpt: Dict[str, Dict]) -> Optional[str]:
    fl = row["file"]
    nm = row["name"]
    if TEST_PATH_RE.match(fl) or fl in TEST_FILES:
        return f"test-support: {fl} is part of CPython's test suite/unittest/doctest infrastructure, not runtime stdlib behaviour."
    if any(fl.startswith(pfx) for pfx in PLATFORM_PREFIXES) or fl in PLATFORM_FILES:
        return f"platform: {fl} is GUI/TTY/OS-specific stdlib outside portable formal semantics."
    if fl in BOOTSTRAP_FILES:
        return f"internal-bootstrap: {fl} is low-level importlib bootstrap infrastructure."

    rec = ckpt.get(f"{fl}::{nm}") or ckpt.get(f"{fl}:{nm}")
    try:
        l1 = int(row["line"])
        l2 = int(row["endline"])
    except ValueError:
        return None
    fn = get_func_ast(fl, l1, l2, nm)
    if fn is not None:
        dstub = is_decorator_stub(fn)
        if dstub == "overload":
            return f"no-behaviour: AST-verified @overload typing stub in {fl}:{l1}-{l2}."
        if dstub == "abstractmethod":
            return f"no-behaviour: AST-verified @abstractmethod stub in {fl}:{l1}-{l2} (pass/.../raise NotImplementedError only)."
        if is_no_behaviour(fn):
            return f"no-behaviour: AST-verified stub in {fl}:{l1}-{l2} (docstring/pass/.../raise NotImplementedError only)."
        if is_trivial_body(fn):
            return f"trivial: AST-verified single-statement body with no branches/calls/loops in {fl}:{l1}-{l2}."
        # Also catch simple __init__ doing strictly self.x = arg/const assignments
        body = strip_docstring(getattr(fn, "body", []))
        if body and nm.endswith(".__init__") and all(
            isinstance(s, ast.Assign)
            and len(s.targets) == 1
            and isinstance(s.targets[0], ast.Attribute)
            and isinstance(s.targets[0].value, ast.Name)
            and s.targets[0].value.id == "self"
            and isinstance(s.value, (ast.Name, ast.Constant))
            for s in body
        ):
            return f"trivial: AST-verified field-only __init__ in {fl}:{l1}-{l2}."

    if rec and rec.get("status") == "skip":
        raw_rsn = rec.get("reason") or rec.get("truth_err") or ""
        rsn = str(raw_rsn).lower()
        if any(tok in rsn for tok in ("tk/tcl", "tkinter", "gui", "windows ", "win32", "curses", "tty", "termios", "posix-only", "macos", "replaces current process")):
            return f"platform: checkpoint skip ({raw_rsn})."
        if "abstract" in rsn and "notimplemented" in rsn:
            return f"no-behaviour: checkpoint skip ({raw_rsn})."
        if "bootstrap" in rsn:
            return f"internal-bootstrap: checkpoint skip ({raw_rsn})."
    return None


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    ckpt = load_ckpt()
    counts = collections.Counter()
    files_changed = 0

    for mp in sorted(METHODS_DIR.glob("Lib__*.tsv")):
        with mp.open(newline="", encoding="utf-8") as f:
            rows = list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"))
        changed = False
        for row in rows:
            if row["status"] != "todo":
                continue
            note = classify_todo(row, ckpt)
            if note is not None:
                # Sanitize tabs/newlines for TSV safety
                note = note.replace("\t", " ").replace("\n", " ").replace("\r", " ").strip()
                row["status"] = "excluded"
                row["entry"] = ""
                row["note"] = note
                prefix = note.split(":", 1)[0]
                counts[prefix] += 1
                changed = True
        if changed:
            files_changed += 1
            if not args.dry_run:
                with mp.open("w", newline="", encoding="utf-8") as f:
                    w = csv.DictWriter(
                        f,
                        FIELDS,
                        delimiter="\t",
                        quoting=csv.QUOTE_NONE,
                        escapechar="\\",
                        lineterminator="\n",
                    )
                    w.writeheader()
                    w.writerows(rows)

    print(f"LIB_TRIAGE: files_changed={files_changed} excluded_total={sum(counts.values())} by_reason={dict(counts)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
