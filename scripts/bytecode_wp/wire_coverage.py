#!/usr/bin/env python3
"""wire_coverage.py — Part 1a: Wire proven `bytecode-wp-*` registry entries into
`coverage/methods/Lib__*.tsv` and resolve the 15 withdrawn-but-modelled rows.

Uses the exact TSV dialect of `scripts/check_coverage.py` and never modifies
`coverage/review/*.tsv`.
"""
from __future__ import annotations

import collections
import csv
import inspect
import pathlib
import sys
from typing import Dict, List, Optional, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
METHODS_DIR = REPO_ROOT / "coverage" / "methods"
REVIEW_DIR = REPO_ROOT / "coverage" / "review"
REGISTRY_PATH = REPO_ROOT / "coverage" / "registry.tsv"
SCRIPT_DIR = pathlib.Path(__file__).resolve().parent

FIELDS = ["file", "line", "endline", "name", "signature", "status", "entry", "note"]
BW_NOTE = "bytecode-wp (CPython 3.15.2, E37 external spec)"

_BRIDGE_GEN = None


def _get_bridge_gen():
    global _BRIDGE_GEN
    if _BRIDGE_GEN is None:
        if str(SCRIPT_DIR) not in sys.path:
            sys.path.insert(0, str(SCRIPT_DIR))
        import bridge_gen  # type: ignore

        _BRIDGE_GEN = bridge_gen
    return _BRIDGE_GEN


def resolve_firstlineno(pyf: str, fn: str) -> Optional[int]:
    bg = _get_bridge_gen()
    res = bg.resolve_py_fn(pyf, fn)
    obj = res[0] if isinstance(res, tuple) else res
    if obj is None:
        return None
    if isinstance(obj, property):
        obj = obj.fget
    if obj is None:
        return None
    try:
        unwrapped = inspect.unwrap(obj)
    except Exception:
        unwrapped = obj
    co = getattr(unwrapped, "__code__", None) or getattr(obj, "__code__", None)
    return getattr(co, "co_firstlineno", None) if co is not None else None


def pick_disambiguated_index(rows: List[Dict[str, str]], indices: List[int], pyf: str, fn: str) -> Optional[int]:
    lno = resolve_firstlineno(pyf, fn)
    if not isinstance(lno, int):
        return None
    exact = [i for i in indices if int(rows[i]["line"]) <= lno <= int(rows[i]["endline"])]
    if len(exact) == 1:
        return exact[0]
    if len(exact) > 1:
        return None
    # Decorator-above-def: TSV `line` can sit at `def` while `co_firstlineno` is a decorator above.
    above = [(int(rows[i]["line"]) - lno, i) for i in indices if 0 < int(rows[i]["line"]) - lno <= 4]
    if not above:
        return None
    min_diff = min(d for d, _ in above)
    best = [i for d, i in above if d == min_diff]
    return best[0] if len(best) == 1 else None


def read_rows(path: pathlib.Path) -> List[Dict[str, str]]:
    with path.open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"))


def write_rows(path: pathlib.Path, rows: List[Dict[str, str]]) -> None:
    tmp = path.with_suffix(".tsv.tmp")
    with tmp.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(
            f, FIELDS, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\", lineterminator="\n"
        )
        writer.writeheader()
        writer.writerows(rows)
    tmp.replace(path)


def read_faithful() -> Set[Tuple[str, str]]:
    faithful: Set[Tuple[str, str]] = set()
    if REVIEW_DIR.exists():
        for p in sorted(REVIEW_DIR.glob("*.tsv")):
            for r in read_rows(p):
                if r.get("verdict") == "FAITHFUL":
                    faithful.add((r["file"], r["line"]))
    return faithful


def read_bw_registry() -> Tuple[Dict[Tuple[str, str], List[str]], Dict[Tuple[str, str, str], List[str]]]:
    import re as _re
    bw: Dict[Tuple[str, str], List[str]] = collections.defaultdict(list)
    bw_by_line: Dict[Tuple[str, str, str], List[str]] = collections.defaultdict(list)
    for ln in REGISTRY_PATH.read_text(encoding="utf-8").splitlines():
        cols = ln.split("\t")
        if len(cols) == 4 and cols[0].startswith("bytecode-wp-") and cols[1] == "proven":
            eid, _, pyf, fns = cols
            ml = _re.search(r"[_-]L(\d+)$", eid)
            lno = ml.group(1) if ml else None
            for fn in fns.split(","):
                fn = fn.strip()
                if not fn:
                    continue
                if lno is not None:
                    if eid not in bw_by_line[(pyf, lno, fn)]:
                        bw_by_line[(pyf, lno, fn)].append(eid)
                elif eid not in bw[(pyf, fn)]:
                    bw[(pyf, fn)].append(eid)
    return dict(bw), dict(bw_by_line)


def main() -> int:
    bw_map, bw_by_line = read_bw_registry()
    faithful = read_faithful()
    stats = collections.Counter()
    modified_files = 0
    total_bw_ids = len(
        {eid for eids in bw_map.values() for eid in eids}
        | {eid for eids in bw_by_line.values() for eid in eids}
    )

    for p in sorted(METHODS_DIR.glob("*.tsv")):
        rows = read_rows(p)
        changed = False

        # Precompute disambiguated target row index for multi-row keys in Lib__*.tsv
        allowed_idx: Dict[Tuple[str, str], Optional[int]] = {}
        if p.name.startswith("Lib__"):
            by_key: Dict[Tuple[str, str], List[int]] = collections.defaultdict(list)
            for idx, row in enumerate(rows):
                key = (row["file"], row["name"])
                if key in bw_map and row["status"] != "excluded":
                    by_key[key].append(idx)
            for key, indices in by_key.items():
                if len(indices) > 1:
                    chosen = pick_disambiguated_index(rows, indices, key[0], key[1])
                    allowed_idx[key] = chosen
                    if chosen is None:
                        stats["ambiguous_skipped"] += 1
                        print(f"AMBIGUOUS SKIP: {key[0]} {key[1]} candidates={[rows[i]['line'] for i in indices]}", file=sys.stderr)
                    else:
                        stats["multi_row_disambiguated"] += 1

        for idx, row in enumerate(rows):
            key = (row["file"], row["name"])
            rline = (row["file"], row["line"])
            exact_line_ids = bw_by_line.get((row["file"], row["line"], row["name"]))
            bw_ids = exact_line_ids or bw_map.get(key)

            # 1. Cleanup of withdrawn:-note-but-modelled contradictions
            if row["status"] == "modelled" and row["note"].startswith("withdrawn:"):
                if row["file"] == "Objects/dictobject.c" and rline in faithful:
                    row["note"] = ""
                    stats["dictobject_withdrawn_cleared"] += 1
                    changed = True
                elif row["file"] == "Lib/_ast_unparse.py" and row["name"] == "Unparser.set_precedence":
                    row["note"] = BW_NOTE
                    stats["withdrawn_cleared"] += 1
                    changed = True
                elif row["file"] == "Lib/numbers.py":
                    if bw_ids:
                        row["entry"] = ",".join(bw_ids)
                        row["note"] = BW_NOTE
                        stats["numbers_rewired_bw"] += 1
                        stats["withdrawn_cleared"] += 1
                    else:
                        row["status"] = "todo"
                        row["entry"] = ""
                        stats["numbers_reset_to_todo"] += 1
                    changed = True

            # 2. Wire surviving proven bytecode-wp-* entries into Lib__*.tsv
            if p.name.startswith("Lib__") and bw_ids:
                if row["status"] == "excluded":
                    stats["excluded_preserved"] += 1
                    continue
                if not exact_line_ids and key in allowed_idx and allowed_idx[key] != idx:
                    if allowed_idx[key] is not None:
                        stats["sibling_rows_left_unwired"] += 1
                    continue
                if row["status"] == "modelled":
                    existing = [e for e in row["entry"].split(",") if e]
                    added = False
                    for bw_id in bw_ids:
                        if bw_id not in existing:
                            existing.append(bw_id)
                            added = True
                            stats["already_modelled_appended"] += 1
                        else:
                            stats["already_modelled_present"] += 1
                    if added:
                        row["entry"] = ",".join(existing)
                        changed = True
                elif row["status"] == "todo":
                    row["status"] = "modelled"
                    row["entry"] = ",".join(bw_ids)
                    note = row["note"]
                    if not note:
                        row["note"] = BW_NOTE
                    elif note.startswith("changed-in-3.15:"):
                        row["note"] = BW_NOTE
                        stats["changed_315_cleared"] += 1
                    elif note.startswith("withdrawn:"):
                        row["note"] = BW_NOTE
                        stats["withdrawn_cleared"] += 1
                    else:
                        row["note"] = f"{note}; {BW_NOTE}"
                    stats["bw_wired"] += 1
                    changed = True

        if changed:
            write_rows(p, rows)
            modified_files += 1

    # Verify zero remaining modelled+withdrawn contradictions
    rem = 0
    for p in sorted(METHODS_DIR.glob("*.tsv")):
        for row in read_rows(p):
            if row["status"] == "modelled" and row["note"].startswith("withdrawn:"):
                rem += 1
                print(f"ERROR still modelled+withdrawn: {p.name}:{row['line']} {row['name']}", file=sys.stderr)

    print(f"BW_PROVEN_IN_REGISTRY={total_bw_ids} MODIFIED_TSVS={modified_files}")
    for k in sorted(stats):
        print(f"  {k}={stats[k]}")
    print(f"withdrawn_modelled_remaining={rem}")
    return 0 if rem == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
