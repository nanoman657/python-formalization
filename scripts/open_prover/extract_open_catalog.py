#!/usr/bin/env python3
"""extract_open_catalog.py — Authoritative catalog of all `.open` Audit.lean entries.

Uses `lake env lean --stdin` importing `PyLean.All` so dynamically constructed IDs
(e.g. `CalStat/StatEntries.lean`'s `op "float-sqrt-rounded"`) are captured accurately,
then maps every entry's `prop` FQN and `id` to exact `.lean` source file and line numbers.
"""
from __future__ import annotations

import json
import os
import pathlib
import re
import subprocess
import sys
from typing import Dict, List, Optional, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
LEAN_DIR = REPO_ROOT / "lean"
OUT_PATH = REPO_ROOT / "bench" / "open_catalog.json"

LEAN_DUMP = r"""
import PyLean.All

open Lean PyLean PyLean.Registry

#eval show IO Unit from do
  for e in PyLean.allEntries do
    if e.status == .open then
      let j := Json.mkObj [
        ("id", Json.str e.id),
        ("prop", Json.str e.prop.toString),
        ("pyFile", Json.str e.pyFile),
        ("pyFns", Json.arr (e.pyFns.toArray.map Json.str)),
        ("statement", Json.str e.statement),
        ("source", Json.str e.source),
        ("notes", Json.str e.notes)
      ]
      IO.println j.compress
"""

DECL_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*"
    r"(?:theorem|lemma|def|abbrev|inductive|structure|class)\s+([A-Za-z_][A-Za-z0-9_'.]*)"
)
NS_RE = re.compile(r"^namespace\s+([A-Za-z_][A-Za-z0-9_'.]*)")
END_RE = re.compile(r"^end(?:\s+([A-Za-z_][A-Za-z0-9_'.]*))?\s*$")


def index_lean_files() -> Tuple[Dict[str, Tuple[str, int]], Dict[str, List[Tuple[str, int]]], Dict[str, str]]:
    """Return (fqn_to_loc, short_to_locs, rel_to_text) across lean/PyLean/**/*.lean."""
    fqn_to_loc: Dict[str, Tuple[str, int]] = {}
    short_to_locs: Dict[str, List[Tuple[str, int]]] = {}
    rel_to_text: Dict[str, str] = {}

    for p in sorted((LEAN_DIR / "PyLean").rglob("*.lean")):
        rel = str(p.relative_to(REPO_ROOT))
        # Skip generated Wave*.lean files (never declare .open entries)
        if "/Bytecode/Wave" in rel:
            continue
        txt = p.read_text(encoding="utf-8", errors="ignore")
        rel_to_text[rel] = txt
        ns_stack: List[str] = []
        for idx, line in enumerate(txt.splitlines(), 1):
            m_ns = NS_RE.match(line)
            if m_ns:
                ns_stack.append(m_ns.group(1))
                continue
            m_end = END_RE.match(line)
            if m_end and ns_stack:
                ns_stack.pop()
                continue
            m_d = DECL_RE.match(line)
            if m_d:
                short = m_d.group(1)
                prefix = ".".join(ns_stack)
                fqn = f"{prefix}.{short}" if prefix else short
                fqn_to_loc[fqn] = (rel, idx)
                short_to_locs.setdefault(short, []).append((rel, idx))
    return fqn_to_loc, short_to_locs, rel_to_text


def find_prop_loc(
    prop_fqn: str,
    fqn_to_loc: Dict[str, Tuple[str, int]],
    short_to_locs: Dict[str, List[Tuple[str, int]]],
    entry_file: Optional[str],
) -> Tuple[Optional[str], Optional[int]]:
    if prop_fqn in fqn_to_loc:
        return fqn_to_loc[prop_fqn]
    short = prop_fqn.split(".")[-1]
    # Try matching suffixes of prop_fqn against fqn keys
    parts = prop_fqn.split(".")
    for i in range(1, len(parts)):
        cand = ".".join(parts[i:])
        if cand in fqn_to_loc:
            return fqn_to_loc[cand]
    cands = short_to_locs.get(short, [])
    if len(cands) == 1:
        return cands[0]
    if cands and entry_file:
        # Prefer same directory/prefix as entry_file
        epref = str(pathlib.Path(entry_file).parent)
        same_dir = [c for c in cands if str(pathlib.Path(c[0]).parent) == epref]
        if same_dir:
            return same_dir[0]
        # Prefer file whose stem matches namespace segment
        ns_parts = set(prop_fqn.split(".")[:-1])
        same_ns = [c for c in cands if pathlib.Path(c[0]).stem in ns_parts]
        if same_ns:
            return same_ns[0]
    return (cands[0] if cands else (None, None))


def find_entry_loc(
    eid: str,
    prop_fqn: str,
    rel_to_text: Dict[str, str],
) -> Tuple[Optional[str], Optional[int]]:
    short_prop = prop_fqn.split(".")[-1]
    # Exact quoted id match first
    needle = f'"{eid}"'
    for rel, txt in rel_to_text.items():
        if needle in txt:
            for idx, line in enumerate(txt.splitlines(), 1):
                if needle in line:
                    return rel, idx
    # Fallback: match ``ShortProp in an entry-like file
    prop_needle = f"``{short_prop}"
    candidates = []
    for rel, txt in rel_to_text.items():
        if prop_needle in txt and ("status" in txt or "Entry" in txt):
            for idx, line in enumerate(txt.splitlines(), 1):
                if prop_needle in line and "open" in "\n".join(txt.splitlines()[max(0, idx - 8): idx + 2]):
                    candidates.append((rel, idx))
    if candidates:
        return candidates[0]
    # Fallback 2: last segment of id
    suffix = eid.split("-", 2)[-1] if eid.count("-") >= 2 else eid
    sneedle = f'"{suffix}"'
    for rel, txt in rel_to_text.items():
        if sneedle in txt and "Entry" in txt:
            for idx, line in enumerate(txt.splitlines(), 1):
                if sneedle in line:
                    return rel, idx
    return None, None


def main() -> int:
    env = dict(os.environ)
    env["PATH"] = f"{os.path.expanduser('~/.elan/bin')}:{env.get('PATH', '')}"
    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        input=LEAN_DUMP,
        text=True,
        capture_output=True,
        cwd=str(LEAN_DIR),
        env=env,
        timeout=180,
    )
    if proc.returncode != 0:
        print("ERROR running Lean dump:\nSTDOUT:", proc.stdout[-2000:], "\nSTDERR:", proc.stderr[-2000:], file=sys.stderr)
        return 1

    entries: List[Dict] = []
    for line in proc.stdout.splitlines():
        line = line.strip()
        if not line.startswith("{"):
            continue
        entries.append(json.loads(line))

    fqn_to_loc, short_to_locs, rel_to_text = index_lean_files()
    missing_prop = []
    missing_entry = []
    for e in entries:
        ef, el = find_entry_loc(e["id"], e["prop"], rel_to_text)
        pf, pl = find_prop_loc(e["prop"], fqn_to_loc, short_to_locs, ef)
        e["entry_file"] = ef
        e["entry_line"] = el
        e["prop_file"] = pf
        e["prop_line"] = pl
        if not pf:
            missing_prop.append((e["id"], e["prop"]))
        if not ef:
            missing_entry.append((e["id"], e["prop"]))

    OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    OUT_PATH.write_text(json.dumps(entries, indent=2) + "\n", encoding="utf-8")

    host_files = sorted({e["entry_file"] for e in entries if e["entry_file"]})
    prop_files = sorted({e["prop_file"] for e in entries if e["prop_file"]})
    print(f"WROTE {OUT_PATH}: total={len(entries)} entry_files={len(host_files)} prop_files={len(prop_files)}")
    print(f"MISSING entry_file={len(missing_entry)}: {missing_entry}")
    print(f"MISSING prop_file={len(missing_prop)}: {missing_prop}")
    return 0 if (not missing_prop and not missing_entry) else 2


if __name__ == "__main__":
    raise SystemExit(main())
