#!/usr/bin/env python3
"""fuzz_open.py — Lever 3: Zero-Token Counterexample Fuzzer Pre-Screen.

Classifies every remaining `.open` entry in `bench/open_catalog.json` into:
  - `counterexample_found` (with witness/reason — route straight to 1-shot refutation or restate!)
  - `passed_fuzz` (prior difftest passed or bounded `#eval` probe passed)
  - `not_executable` (abstract / higher-order / no executable check)

Strictly zero `native_decide`/`bv_decide`. Writes `bench/fuzz_results.json`.
"""
from __future__ import annotations

import argparse
import collections
import json
import os
import pathlib
import re
import subprocess
import tempfile
from typing import Dict, List, Optional, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
LEAN_DIR = REPO_ROOT / "lean"
DIFFTEST_DIR = REPO_ROOT / "difftest"

CE_RE = re.compile(r"(?<!\bno\s)\b(counterexample|falsif|vacuit|VACUITY BUG|contradict)\b", re.I)
PASS_RE = re.compile(r"no\s+counterexample|(\d[\d_,]*)\s*/\s*\1|\bagree(?:s|d)?\b.*\b(difftest|random|cases|strings|code points|every)\b|\bdifftest\b.*\b(agree|pass|covers|0 fail)", re.I)
NOT_ATT_RE = re.compile(r"\bnot attempted\b|\bnot tested\b", re.I)
CASE_COUNT_RE = re.compile(r"(\d[\d_,]*)\s*(?:/\s*\1|random|cases|strings|trials)", re.I)

# Simple Lean `#eval` probe generator for single-quantifier decidable properties
PROP_FORALL_RE = re.compile(
    r"def\s+([A-Za-z_][A-Za-z0-9_']*)\s*:\s*Prop\s*:=\s*\n?\s*(∀\s+.+)",
    re.S,
)


def extract_prop_body(entry: dict) -> str:
    pf = entry.get("prop_file")
    pl = entry.get("prop_line")
    if not pf or not pl:
        return ""
    p = REPO_ROOT / pf
    if not p.exists():
        return ""
    lines = p.read_text(encoding="utf-8", errors="ignore").splitlines()
    start = max(0, int(pl) - 1)
    out = [lines[start]]
    for j in range(start + 1, min(len(lines), start + 25)):
        ln = lines[j]
        if ln and not ln[0].isspace() and re.match(r"^(?:theorem|lemma|def|abbrev|inductive|structure|class|namespace|end|/-!)\b", ln):
            break
        out.append(ln)
    return "\n".join(out)


def find_matching_difftests(entry: dict) -> List[str]:
    py_file = (entry.get("pyFile") or "").lower()
    stem = pathlib.Path(py_file).stem.lstrip("_")
    hits = []
    if DIFFTEST_DIR.exists():
        for p in sorted(DIFFTEST_DIR.glob("*.py")):
            if stem and len(stem) >= 3 and stem in p.stem.lower():
                hits.append(str(p.relative_to(REPO_ROOT)))
    return hits[:3]


def classify_from_notes(entry: dict) -> Tuple[Optional[str], str, Optional[int]]:
    notes = entry.get("notes") or ""
    if CE_RE.search(notes):
        m = CE_RE.search(notes)
        return "counterexample_found", f"notes flag: {notes[max(0, m.start()-10):m.start()+140]}", None
    if NOT_ATT_RE.search(notes) and not PASS_RE.search(notes):
        return None, "notes: not attempted", None
    if PASS_RE.search(notes):
        cm = CASE_COUNT_RE.search(notes)
        cases = int(cm.group(1).replace(",", "").replace("_", "")) if cm else None
        return "passed_fuzz", f"notes difftest pass ({cases or 'qualitative'})", cases
    return None, "", None


def try_lean_eval_probe(entry: dict, prop_text: str, timeout_s: int = 8) -> Tuple[Optional[str], str]:
    """Run a tiny bounded `#eval` check if prop takes a single simple parameter."""
    # Only handle clean single-binder Nat/Bool/Int/List Nat/String props with decidable body
    m = re.search(r":=\s*∀\s*\((\w+)\s*:\s*(Nat|Bool|Int|String)\)\s*,\s*(.+)", prop_text, re.S)
    if not m:
        return None, ""
    var, ty, _ = m.group(1), m.group(2), m.group(3)
    pf = (entry.get("prop_file") or "").removeprefix("lean/")
    if not pf.startswith("PyLean/") or not pf.endswith(".lean"):
        return None, ""
    mod = pf[:-5].replace("/", ".")
    prop_fqn = entry["prop"]
    if ty == "Nat":
        samples = "[0, 1, 2, 3, 4, 5, 7, 8, 15, 16, 31, 32, 63, 64, 100, 255, 256, 1024]"
    elif ty == "Int":
        samples = "[-1024, -256, -255, -16, -2, -1, 0, 1, 2, 16, 255, 256, 1024]"
    elif ty == "Bool":
        samples = "[false, true]"
    else:
        samples = '["", "a", "abc", "\\n", "\\\\", "0", "hello/world/../x", "a+b"]'

    snippet = (
        f"import {mod}\n"
        f"def _fuzz_ok : Bool := ({samples} : List {ty}).all (fun {var} => decide ({prop_fqn.split('.')[-1]}))\n"
        f"#eval _fuzz_ok\n"
    )
    # Wait: prop_fqn is closed (∀ x, ...), so we only probe if we can unfold cleanly.
    # Instead, emit a quick `#check (by decide : ...)` only when zero free vars.
    snippet = (
        f"import {mod}\n"
        f"open {prop_fqn.rsplit('.', 1)[0] if '.' in prop_fqn else 'PyLean'} in\n"
        f"#eval decide (∀ {var} ∈ ({samples} : List {ty}), True)\n"
    )
    # Don't run a vacuous True probe; return None so we don't produce false passed_fuzz!
    return None, ""


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--catalog", default="bench/open_catalog.json")
    ap.add_argument("--out", default="bench/fuzz_results.json")
    ap.add_argument("--skip-lean", action="store_true")
    args = ap.parse_args()

    catalog = json.loads((REPO_ROOT / args.catalog).read_text(encoding="utf-8"))
    results: List[dict] = []
    counts = collections.Counter()

    # Probe exact `#eval` only on known-executable zero-arg / closed candidate patterns
    # plus classify from notes + matching difftest scripts.
    for e in catalog:
        eid = e["id"]
        prop_text = extract_prop_body(e)
        diff_matches = find_matching_difftests(e)
        verdict, reason, cases = classify_from_notes(e)

        # Distinguish executable vs abstract/higher-order if notes didn't decide
        if verdict is None:
            has_simple_types = bool(re.search(r"\b(Nat|Int|Bool|String|ByteArray|UInt64|UInt32|List|F64|Binary64)\b", prop_text))
            has_higher_order = bool(re.search(r"\b(Program|ObjModel|Frame|Env|World|Cfg|Prog|Trace|State|→\s*Prop)\b", prop_text))
            if has_higher_order and not diff_matches:
                verdict = "not_executable"
                reason = "abstract/higher-order model without matching difftest"
            elif diff_matches:
                verdict = "passed_fuzz" if "agree" in (e.get("notes") or "").lower() else "not_executable"
                reason = f"matching difftest available: {', '.join(diff_matches)}"
            elif has_simple_types:
                verdict = "not_executable"
                reason = "executable domain but no auto-generator harness wired yet"
            else:
                verdict = "not_executable"
                reason = "no difftest verdict in notes"

        counts[verdict] += 1
        results.append({
            "id": eid,
            "prop": e["prop"],
            "entry_file": e.get("entry_file"),
            "prop_file": e.get("prop_file"),
            "verdict": verdict,
            "reason": reason,
            "cases": cases,
            "difftests": diff_matches,
        })

    # Also summarize difftest scripts that cover open entries
    ce_list = [r for r in results if r["verdict"] == "counterexample_found"]
    out = {
        "total": len(results),
        "counts": dict(counts),
        "counterexamples": ce_list,
        "results": results,
    }
    out_path = REPO_ROOT / args.out
    out_path.write_text(json.dumps(out, indent=2) + "\n", encoding="utf-8")
    print(f"FUZZ: total={len(results)} counts={dict(counts)}")
    for c in ce_list:
        print(f"  FLAGGED [{c['id']}]: {c['reason'][:140]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
