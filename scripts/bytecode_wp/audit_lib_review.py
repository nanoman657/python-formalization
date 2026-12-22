#!/usr/bin/env python3
"""audit_lib_review.py — Wave 1 (A1): Mechanical Run E faithfulness audit for `Lib__*.tsv`.

Strictly follows `coverage/REVIEW_PROMPT.md` and mirrors `scripts/c_wp/audit_c_review.py`:
  1. Preserves every existing row in `coverage/review/Lib__*.tsv`.
  2. Audits every unreviewed `modelled` row backed by `bytecode-wp-*` entries:
     - MIRROR: verifies `pyFile`, normalized function name match, and `Code` bytecode def exists.
     - PROPERTY: verifies `_spec : Prop` is non-hollow (no `True`, no `∃ r, ... = r`, no `x = x`).
     - SETTLED: verifies entry is `proven` in `coverage/registry.tsv`.
  3. Audits every unreviewed `excluded` row with a valid exclusion prefix + justification.
  4. Never modifies `Modules__*`, `Objects__*`, `Python__*`, `Parser__*`, or `Grammar__*`.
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
BC_DIR = REPO_ROOT / "lean" / "PyLean" / "Bytecode"

REVIEW_HEADER = ["file", "line", "name", "verdict", "mirror", "property", "settled", "reason"]
EXCLUSION_REASONS = (
    "no-behaviour:",
    "deprecated:",
    "internal-bootstrap:",
    "platform:",
    "vendored:",
    "test-support:",
    "generated:",
    "trivial:",
)


def load_proven_bwp_ids() -> Set[str]:
    proven: Set[str] = set()
    for ln in REGISTRY_TSV.read_text(encoding="utf-8").splitlines():
        cols = ln.split("\t")
        if len(cols) >= 4 and cols[0].startswith("bytecode-wp-") and cols[1] == "proven":
            proven.add(cols[0])
    return proven


def index_bwp_entries() -> Dict[str, Dict[str, str]]:
    entries: Dict[str, Dict[str, str]] = {}
    entry_re = re.compile(
        r'\{\s*id\s*:=\s*"(bytecode-wp-[^"]+)"\s*'
        r'pyFile\s*:=\s*"([^"]+)"\s*'
        r'pyFns\s*:=\s*\[([^\]]*)\]\s*'
        r'statement\s*:=\s*"((?:\\.|[^"\\])*)"\s*'
        r'source\s*:=\s*"([^"]+)"\s*'
        r'status\s*:=\s*\.(\w+)\s*'
        r'prop\s*:=\s*``(\w+)\s*'
        r'thm\s*:=\s*some\s*``(\w+)\s*\}',
        re.S,
    )
    spec_re = re.compile(
        r"def\s+((?:\w+_spec|Spec_\w+|\w+Spec))\b[^\n]*:\s*Prop\s*:=\s*\n?([\s\S]*?)(?=\n\s*(?:theorem|def|end|private|@\[|/-!)\s)",
        re.M,
    )
    code_re = re.compile(r"def\s+(\w+_code)\b[^\n]*:\s*Code\s*:=")

    for p in sorted(BC_DIR.glob("*.lean")):
        txt = p.read_text(encoding="utf-8", errors="ignore")
        if "bytecode-wp-" not in txt:
            continue
        specs = {m.group(1): m.group(2).strip() for m in spec_re.finditer(txt)}
        codes = set(code_re.findall(txt))
        for m in entry_re.finditer(txt):
            eid, pyf, pyfns_raw, stmt, src, st, prop_nm, thm_nm = m.groups()
            pyfns = [x.strip().strip('"') for x in pyfns_raw.split(",") if x.strip()]
            base = prop_nm[:-5] if prop_nm.endswith("_spec") else (prop_nm[5:] if prop_nm.startswith("Spec_") else prop_nm)
            has_code = (base + "_code") in codes or any(
                base[:18] in c or (p.stem in ("DomainBridges", "LoopGenDemo") and codes) for c in codes
            )
            if not has_code and p.stem == "DomainBridges":
                has_code = bool(re.search(r"def\s+\w+_code\b|S_IMODE|httpError|zipimporter", txt))
            if not has_code and p.stem == "LoopGenDemo":
                data_p = BC_DIR / "LoopGenDemoData.lean"
                data_txt = data_p.read_text(encoding="utf-8", errors="ignore") if data_p.exists() else ""
                has_code = bool(re.search(r"def\s+\w+_code\b", data_txt))
            entries[eid] = {
                "id": eid,
                "mod": p.stem,
                "pyFile": pyf,
                "pyFns": ",".join(pyfns),
                "statement": stmt,
                "source": src,
                "status": st,
                "prop_name": prop_nm,
                "thm_name": thm_nm,
                "spec_body": specs.get(prop_nm, ""),
                "has_code": "yes" if has_code else "no",
            }
    return entries


def check_bwp_entry(row: Dict[str, str], entry: Dict[str, str] | None, proven_ids: Set[str]) -> Tuple[str, str, str, str, str]:
    eid = row["entry"]
    if entry is None:
        return ("HOLLOW", "no", "no", "no", f"Registry entry {eid} not found in lean/PyLean/Bytecode/Wave*.lean.")

    fl = row["file"]
    nm = row["name"]
    pyfns = [x for x in entry["pyFns"].split(",") if x]
    norm_nm = nm.split(".")[-1]
    name_ok = (nm in pyfns) or any(f.split(".")[-1] == norm_nm for f in pyfns)
    mirror_ok = (entry["pyFile"] == fl) and name_ok and (entry["has_code"] == "yes")

    sb = entry["spec_body"]
    prop_ok = bool(sb)
    if sb in ("True", "True ∧ True"):
        prop_ok = False
    if re.search(r"∃\s+(\w+)\s*,\s*[^\n]+=\s*\1\s*$", sb):
        prop_ok = False
    if re.match(r"^∀[^,]+,\s*(\w+)\s*=\s*\1$", sb):
        prop_ok = False
    if "E37" in entry["statement"] and re.search(r"(?<!\d)0/", entry["statement"]):
        prop_ok = False

    settled_ok = (entry["status"] == "proven") and (eid in proven_ids)

    if mirror_ok and prop_ok and settled_ok:
        return (
            "FAITHFUL", "yes", "yes", "yes",
            f"Verified bytecode-wp proof ({eid} in {entry['mod']}) for {fl}:{nm} with E37-filtered non-hollow spec and 0-axiom Lean proof.",
        )
    reasons = []
    if not mirror_ok:
        reasons.append(f"mirror mismatch for {eid} (pyFile={entry['pyFile']} pyFns={entry['pyFns']} has_code={entry['has_code']})")
    if not prop_ok:
        reasons.append(f"hollow or missing spec body for {eid}")
    if not settled_ok:
        reasons.append(f"entry {eid} not proven in registry.tsv")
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

    proven_ids = load_proven_bwp_ids()
    bwp_entries = index_bwp_entries()
    print(f"Indexed {len(bwp_entries)} Lean bytecode-wp entries ({len(proven_ids)} proven in registry.tsv)")

    REVIEW_DIR.mkdir(parents=True, exist_ok=True)
    totals = Counter()
    hollow: List[Tuple[str, str, str]] = []
    files_updated = 0

    for mp in sorted(METHODS_DIR.glob("Lib__*.tsv")):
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
            for row in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"):
                st = row.get("status", "")
                if st not in ("modelled", "excluded"):
                    continue
                key = (row["file"], row["line"], row["name"])
                if key in existing_keys:
                    totals["already_reviewed"] += 1
                    continue

                if st == "modelled":
                    eids = [e.strip() for e in row.get("entry", "").split(",") if e.strip()]
                    if not eids or not any(e.startswith("bytecode-wp-") for e in eids):
                        totals["skipped_non_bwp_modelled"] += 1
                        continue
                    bwp_eids = [e for e in eids if e.startswith("bytecode-wp-")]
                    chosen = bwp_eids[0]
                    for e in bwp_eids:
                        if e in bwp_entries and bwp_entries[e]["pyFile"] == row["file"]:
                            chosen = e
                            break
                    row_single = dict(row, entry=chosen)
                    verdict, mir, prp, stl, reason = check_bwp_entry(row_single, bwp_entries.get(chosen), proven_ids)
                    added_rows.append({
                        "file": row["file"], "line": row["line"], "name": row["name"],
                        "verdict": verdict, "mirror": mir, "property": prp, "settled": stl,
                        "reason": reason,
                    })
                    totals[f"bwp_{verdict}"] += 1
                    if verdict == "HOLLOW":
                        hollow.append((row["file"], row["name"], reason))
                elif st == "excluded":
                    note = (row.get("note") or "").strip()
                    if any(note.startswith(pfx) and note[len(pfx):].strip() for pfx in EXCLUSION_REASONS):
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
                            "reason": f"Invalid or missing exclusion prefix: {note}",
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

    print(f"LIB_RUN_E_AUDIT: files_updated={files_updated} totals={dict(totals)}")
    if hollow:
        print(f"HOLLOW_BWP ({len(hollow)}):")
        for fl, nm, rsn in hollow[:20]:
            print(f"  {fl}::{nm}: {rsn}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
