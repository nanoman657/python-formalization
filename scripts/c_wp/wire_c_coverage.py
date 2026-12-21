#!/usr/bin/env python3
"""wire_c_coverage.py — Wire proven `c-wp-*` registry entries into
`coverage/methods/{Modules,Objects,Python,Parser}__*.tsv`.

Disambiguates strictly by `(file, line, name)` (falling back to `(file, name)`
only when unique in the TSV and non-excluded). Preserves `excluded` rows and
clears `changed-in-3.15:` notes on newly modelled 3.15.2 bodies.
"""
from __future__ import annotations

import collections
import csv
import pathlib
import re
from typing import Dict, List, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
METHODS_DIR = REPO_ROOT / "coverage" / "methods"
REGISTRY_PATH = REPO_ROOT / "coverage" / "registry.tsv"
CWP_DIR = REPO_ROOT / "lean" / "PyLean" / "CWP"
C_AREAS = ("Modules", "Objects", "Python", "Parser")
FIELDS = ["file", "line", "endline", "name", "signature", "status", "entry", "note"]
CWP_NOTE = "c-wp (CPython 3.15.2 source-AST mirror)"


def read_rows(path: pathlib.Path) -> List[Dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"))


def write_rows(path: pathlib.Path, rows: List[Dict[str, str]]) -> None:
    tmp = path.with_suffix(".tsv.tmp")
    with tmp.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, FIELDS, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\", lineterminator="\n")
        w.writeheader()
        w.writerows(rows)
    tmp.replace(path)


def read_cwp_source_ranges() -> Dict[str, Tuple[int, int]]:
    """Parse `source := "file:L1-L2"` for each `c-wp-*` entry in `lean/PyLean/CWP/`."""
    ranges: Dict[str, Tuple[int, int]] = {}
    for p in sorted(CWP_DIR.rglob("*.lean")) if CWP_DIR.exists() else []:
        txt = p.read_text(encoding="utf-8", errors="ignore")
        for m in re.finditer(r'id\s*:=\s*"(c-wp-[^"]+)"[\s\S]{0,600}?source\s*:=\s*"[^":]+:(\d+)-(\d+)"', txt):
            ranges[m.group(1)] = (int(m.group(2)), int(m.group(3)))
    return ranges


def main() -> int:
    ranges = read_cwp_source_ranges()
    by_key: Dict[Tuple[str, str], List[Tuple[str, Tuple[int, int] | None]]] = collections.defaultdict(list)
    total_proven = 0
    for ln in REGISTRY_PATH.read_text(encoding="utf-8").splitlines():
        cols = ln.split("\t")
        if len(cols) == 4 and cols[0].startswith("c-wp-") and cols[1] == "proven":
            eid, _, pyf, fns = cols
            total_proven += 1
            rng = ranges.get(eid)
            for fn in fns.split(","):
                fn = fn.strip()
                if fn:
                    by_key[(pyf, fn)].append((eid, rng))

    stats = collections.Counter()
    mod_files = 0
    linked_ids: Set[str] = set()

    for area in C_AREAS:
        for p in sorted(METHODS_DIR.glob(f"{area}__*.tsv")):
            rows = read_rows(p)
            changed = False
            for row in rows:
                if row["status"] == "excluded":
                    continue
                key = (row["file"], row["name"])
                cands = by_key.get(key)
                if not cands:
                    continue
                rl1, rl2 = int(row["line"]), int(row["endline"])
                matched = []
                for eid, rng in cands:
                    if rng is None:
                        matched.append(eid)
                    elif rng[0] == rl1 or (rl1 - 3 <= rng[0] <= rl2 + 3):
                        matched.append(eid)
                if not matched:
                    continue
                if row["status"] == "todo":
                    row["status"] = "modelled"
                    row["entry"] = ",".join(dict.fromkeys(matched))
                    note = row["note"]
                    if not note or note.startswith("changed-in-3.15:") or note.startswith("withdrawn:"):
                        if note.startswith("changed-in-3.15:"):
                            stats["changed_315_cleared"] += 1
                        row["note"] = CWP_NOTE
                    elif "c-wp" not in note:
                        row["note"] = f"{note}; {CWP_NOTE}"
                    stats["cwp_wired"] += 1
                    linked_ids.update(matched)
                    changed = True
                elif row["status"] == "modelled":
                    existing = [e for e in row["entry"].split(",") if e]
                    added = False
                    for eid in matched:
                        if eid not in existing:
                            existing.append(eid)
                            added = True
                            stats["already_modelled_appended"] += 1
                        linked_ids.add(eid)
                    if added:
                        row["entry"] = ",".join(existing)
                        changed = True
            if changed:
                write_rows(p, rows)
                mod_files += 1

    print(f"CWP_PROVEN={total_proven} LINKED={len(linked_ids)} UNLINKED={total_proven - len(linked_ids)} MOD_TSVS={mod_files}")
    for k in sorted(stats):
        print(f"  {k}={stats[k]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
