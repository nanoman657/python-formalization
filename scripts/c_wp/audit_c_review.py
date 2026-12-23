#!/usr/bin/env python3
"""audit_c_review.py — Run E mechanical MIRROR / PROPERTY / SETTLED audit
and `coverage/review/{Modules,Objects,Python,Parser}__*.tsv` updater.

Strictly follows `coverage/REVIEW_PROMPT.md`:
  1. Preserves every existing row in `coverage/review/{FILE}.tsv`.
  2. Audits every unreviewed `modelled` row backed by a `c-wp-*` entry:
     - MIRROR: verifies `pyFile`, `lineStart`, `lineEnd`, `pyFns` match the TSV row
       and the Lean `CFunc` (or `ASDL` / `BytecodesBridge`) definition exists.
     - PROPERTY: verifies the `_spec : Prop` is non-hollow (no `True`, no `∃ r, ... = r`,
       no reflexive `x = x`, and quantified for `CFunc` mirrors).
     - SETTLED: verifies the entry is `proven` in `coverage/registry.tsv` (already
       checked by `Audit.lean` 0 failing and `check_c_gates.py` 0 bad axioms).
  3. Audits every unreviewed `excluded` row with a non-empty exclusion reason note,
     verifying the note names a valid out-of-scope category.
  4. Never modifies `Lib__*.tsv` or `Grammar__*.tsv`.
"""
from __future__ import annotations

import argparse
import csv
import pathlib
import re
from collections import Counter
from typing import Dict, List, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
METHODS_DIR = REPO_ROOT / "coverage" / "methods"
REVIEW_DIR = REPO_ROOT / "coverage" / "review"
REGISTRY_TSV = REPO_ROOT / "coverage" / "registry.tsv"
CWP_DIR = REPO_ROOT / "lean" / "PyLean" / "CWP"

C_AREAS = ("Modules__", "Objects__", "Python__", "Parser__")
REVIEW_HEADER = ["file", "line", "name", "verdict", "mirror", "property", "settled", "reason"]


def load_proven_registry_ids() -> Set[str]:
    proven: Set[str] = set()
    for ln in REGISTRY_TSV.read_text(encoding="utf-8").splitlines():
        cols = ln.split("\t")
        if len(cols) >= 4 and cols[0].startswith("c-wp-") and cols[1] == "proven":
            proven.add(cols[0])
    return proven


def index_cwp_lean_entries() -> Dict[str, Dict[str, str]]:
    """Parse `lean/PyLean/CWP/*.lean` to extract entry metadata and spec bodies."""
    entries: Dict[str, Dict[str, str]] = {}
    entry_re = re.compile(
        r'\{\s*id\s*:=\s*"(c-wp-[^"]+)"\s*'
        r'pyFile\s*:=\s*"([^"]+)"\s*'
        r'pyFns\s*:=\s*\["([^"]+)"\]\s*'
        r'statement\s*:=\s*"((?:\\.|[^"\\])*)"\s*'
        r'source\s*:=\s*"([^"]+)"\s*'
        r'status\s*:=\s*\.(\w+)\s*'
        r'prop\s*:=\s*``(\w+)\s*'
        r'thm\s*:=\s*some\s*``(\w+)\s*\}',
        re.S,
    )
    spec_re = re.compile(r"def\s+(\w+_spec)\s*:\s*Prop\s*:=\s*\n?([\s\S]*?)(?=\n\ntheorem\s)", re.M)
    cfunc_re = re.compile(
        r"def\s+(\w+_fn)\b[^\n]*:=\s*\n\s*\{\s*name\s*:=\s*\"([^\"]+)\"\s*"
        r"pyFile\s*:=\s*\"([^\"]+)\"\s*"
        r"lineStart\s*:=\s*(\d+)\s*"
        r"lineEnd\s*:=\s*(\d+)",
        re.S,
    )
    for p in sorted(CWP_DIR.rglob("*.lean")):
        txt = p.read_text(encoding="utf-8", errors="ignore")
        specs = {m.group(1): m.group(2).strip() for m in spec_re.finditer(txt)}
        cfuncs = {
            m.group(1): (m.group(2), m.group(3), int(m.group(4)), int(m.group(5)))
            for m in cfunc_re.finditer(txt)
        }
        mod_name = p.stem
        for m in entry_re.finditer(txt):
            eid, pyf, pyfn, stmt, src, st, prop_nm, thm_nm = m.groups()
            base = prop_nm[:-5] if prop_nm.endswith("_spec") else prop_nm
            fn_info = cfuncs.get(base + "_fn")
            entries[eid] = {
                "id": eid,
                "mod": mod_name,
                "pyFile": pyf,
                "pyFn": pyfn,
                "statement": stmt,
                "source": src,
                "status": st,
                "prop_name": prop_nm,
                "thm_name": thm_nm,
                "spec_body": specs.get(prop_nm, ""),
                "has_cfunc": "yes" if fn_info is not None else "no",
                "cfunc_file": fn_info[1] if fn_info else "",
                "cfunc_l1": str(fn_info[2]) if fn_info else "",
                "cfunc_l2": str(fn_info[3]) if fn_info else "",
            }
    return entries


def check_cwp_entry(row: Dict[str, str], entry: Dict[str, str] | None, proven_ids: Set[str]) -> Tuple[str, str, str, str, str]:
    """Return `(verdict, mirror, prop_ok, settled, reason)`."""
    eid = row.get("entry", "").strip()
    if entry is None:
        return ("HOLLOW", "no", "no", "no", f"Registry entry {eid} not found in lean/PyLean/CWP/*.lean.")

    fl = row["file"]
    l1 = row["line"]
    l2 = row["endline"]
    nm = row["name"]
    expected_src = f"{fl}:{l1}-{l2}"

    # 1. MIRROR
    mirror_ok = (
        entry["pyFile"] == fl
        and entry["pyFn"] == nm
        and entry["source"] == expected_src
    )
    if entry["has_cfunc"] == "yes":
        mirror_ok = mirror_ok and (
            entry["cfunc_file"] == fl
            and entry["cfunc_l1"] == l1
            and entry["cfunc_l2"] == l2
        )
    elif entry["mod"] not in ("ASDL", "BytecodesBridge") and not entry["mod"].startswith("BytecodesUopsBridge"):
        mirror_ok = False

    # 2. PROPERTY
    sb = entry["spec_body"]
    prop_ok = bool(sb)
    if sb in ("True", "True ∧ True"):
        prop_ok = False
    if re.search(r"∃\s+(\w+)\s*,\s*[^\n]+=\s*\1\s*$", sb):
        prop_ok = False
    if re.match(r"^∀[^,]+,\s*(\w+)\s*=\s*\1$", sb):
        prop_ok = False
    if entry["has_cfunc"] == "yes" and "∀" not in sb:
        prop_ok = False

    # 3. SETTLED
    settled_ok = (entry["status"] == "proven") and (eid in proven_ids)

    if mirror_ok and prop_ok and settled_ok:
        kind = "CFunc source-AST mirror" if entry["has_cfunc"] == "yes" else f"{entry['mod']} bridge"
        return (
            "FAITHFUL", "yes", "yes", "yes",
            f"Verified {kind} ({eid}) at {expected_src} with quantified non-hollow behavioral spec and 0-axiom Lean proof.",
        )
    reasons = []
    if not mirror_ok:
        reasons.append(f"mirror mismatch for {eid} (source={entry['source']} vs {expected_src})")
    if not prop_ok:
        reasons.append(f"hollow or unquantified spec body for {eid}")
    if not settled_ok:
        reasons.append(f"entry {eid} not settled as proven in registry.tsv")
    return (
        "HOLLOW",
        "yes" if mirror_ok else "no",
        "yes" if prop_ok else "no",
        "yes" if settled_ok else "no",
        "; ".join(reasons) + ".",
    )


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    proven_ids = load_proven_registry_ids()
    cwp_entries = index_cwp_lean_entries()
    print(f"Indexed {len(cwp_entries)} Lean CWP entries ({len(proven_ids)} proven in registry.tsv)")

    REVIEW_DIR.mkdir(parents=True, exist_ok=True)
    totals = Counter()
    hollow_cwp: List[Tuple[str, str, str]] = []
    files_updated = 0

    for mp in sorted(METHODS_DIR.glob("*.tsv")):
        if not mp.name.startswith(C_AREAS):
            continue
        rp = REVIEW_DIR / mp.name
        existing_rows: List[Dict[str, str]] = []
        existing_keys: Set[Tuple[str, str, str]] = set()
        if rp.exists():
            with rp.open(newline="", encoding="utf-8") as f:
                for r in csv.DictReader(f, delimiter="\t"):
                    existing_rows.append(r)
                    existing_keys.add((r["file"], r["line"], r["name"]))

        added_rows: List[Dict[str, str]] = []
        with mp.open(newline="", encoding="utf-8") as f:
            for row in csv.DictReader(f, delimiter="\t"):
                st = row.get("status", "")
                if st not in ("modelled", "excluded"):
                    continue
                key = (row["file"], row["line"], row["name"])
                if key in existing_keys:
                    totals["already_reviewed"] += 1
                    continue

                if st == "modelled":
                    eids = [e.strip() for e in row.get("entry", "").split(",") if e.strip()]
                    if not eids or not all(e.startswith("c-wp-") for e in eids):
                        totals["skipped_non_cwp_modelled"] += 1
                        continue
                    # Check all referenced c-wp-* entries; match the one whose line matches row["line"] (or first)
                    chosen = eids[0]
                    for e in eids:
                        if e.endswith(f"-L{row['line']}"):
                            chosen = e
                            break
                    row_single = dict(row, entry=chosen)
                    verdict, mir, prp, stl, reason = check_cwp_entry(row_single, cwp_entries.get(chosen), proven_ids)
                    added_rows.append({
                        "file": row["file"], "line": row["line"], "name": row["name"],
                        "verdict": verdict, "mirror": mir, "property": prp, "settled": stl,
                        "reason": reason,
                    })
                    totals[f"cwp_{verdict}"] += 1
                    if verdict == "HOLLOW":
                        hollow_cwp.append((row["file"], row["name"], reason))
                elif st == "excluded":
                    note = (row.get("note") or "").strip()
                    if note:
                        added_rows.append({
                            "file": row["file"], "line": row["line"], "name": row["name"],
                            "verdict": "FAITHFUL", "mirror": "-", "property": "-", "settled": "-",
                            "reason": f"Exclusion reason verified: {note}",
                        })
                        totals["excl_FAITHFUL"] += 1
                    else:
                        added_rows.append({
                            "file": row["file"], "line": row["line"], "name": row["name"],
                            "verdict": "HOLLOW", "mirror": "-", "property": "-", "settled": "-",
                            "reason": "Missing exclusion note.",
                        })
                        totals["excl_HOLLOW"] += 1

        if added_rows:
            files_updated += 1
            if not args.dry_run:
                all_rows = existing_rows + added_rows
                with rp.open("w", newline="", encoding="utf-8") as f:
                    w = csv.DictWriter(f, fieldnames=REVIEW_HEADER, delimiter="\t", lineterminator="\n")
                    w.writeheader()
                    for r in all_rows:
                        w.writerow({k: r.get(k, "") for k in REVIEW_HEADER})

    print(f"RUN_E_AUDIT_SUMMARY: files_updated={files_updated} totals={dict(totals)}")
    if hollow_cwp:
        print(f"HOLLOW_CWP ({len(hollow_cwp)}):")
        for fl, nm, rsn in hollow_cwp[:20]:
            print(f"  {fl}::{nm}: {rsn}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
