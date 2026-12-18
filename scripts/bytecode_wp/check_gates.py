#!/usr/bin/env python3
"""Phase 3 Mechanical Pre-Review Gates for `PyLean.Bytecode`.

Runs cheap, deterministic quality gates before human/LLM faithfulness review:
  1. Forbidden-token grep (`sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`,
     `axiom `, `implemented_by`, `@[extern]`) across `lean/PyLean/Bytecode/*.lean`
     and `lean/PyLean/BytecodeWP.lean`.
  2. Lean axiom audit (`Lean.collectAxioms`) over `PyLean.BytecodeWP.entries`
     (only `propext`, `Classical.choice`, `Quot.sound` permitted).
  3. Registry consistency check between `coverage/registry.tsv` (`bytecode-wp-*` rows)
     and `PyLean.BytecodeWP.entries`.
  4. Optional differential replay gate via `scripts/bytecode_wp/replay_diff.py` (`--traces`).
  5. Optional mutation sanity check (`--check-mutation`) verifying that a mutated
     theorem/constant is rejected by the Lean kernel.

usage:
  check_gates.py [--skip-lean] [--traces TRACE.jsonl] [--check-mutation]
"""
from __future__ import annotations

import argparse
import os
import re
import subprocess
import sys
import tempfile

FORBIDDEN_PATTERNS = [
    ("sorry", re.compile(r"\bsorry\b")),
    ("admit", re.compile(r"\badmit\b")),
    ("native_decide", re.compile(r"\bnative_decide\b")),
    ("bv_decide", re.compile(r"\bbv_decide\b")),
    ("ofReduceBool", re.compile(r"\bofReduceBool\b")),
    ("axiom", re.compile(r"^\s*axiom\s+", re.MULTILINE)),
    ("implemented_by", re.compile(r"\bimplemented_by\b")),
    ("@[extern]", re.compile(r"@\[extern\]")),
]


def find_repo_root() -> str:
    here = os.path.dirname(os.path.abspath(__file__))
    return os.path.abspath(os.path.join(here, "..", ".."))


def strip_lean_comments_and_strings(text: str) -> str:
    """Remove Lean line comments (`--`), block comments (`/- -/`), and string literals."""
    out = []
    i = 0
    n = len(text)
    block_depth = 0
    while i < n:
        if block_depth > 0:
            if text[i : i + 2] == "/-":
                block_depth += 1
                i += 2
            elif text[i : i + 2] == "-/":
                block_depth -= 1
                i += 2
            else:
                if text[i] == "\n":
                    out.append("\n")
                i += 1
        elif text[i : i + 2] == "/-":
            block_depth = 1
            i += 2
        elif text[i : i + 2] == "--":
            while i < n and text[i] != "\n":
                i += 1
        elif text[i] == '"':
            i += 1
            while i < n and text[i] != '"':
                if text[i] == "\\":
                    i += 2
                else:
                    i += 1
            i += 1
        else:
            out.append(text[i])
            i += 1
    return "".join(out)


def check_forbidden_tokens(repo: str) -> list[str]:
    bc_dir = os.path.join(repo, "lean", "PyLean", "Bytecode")
    files = [
        os.path.join(bc_dir, f)
        for f in sorted(os.listdir(bc_dir))
        if f.endswith(".lean")
    ]
    umbrella = os.path.join(repo, "lean", "PyLean", "BytecodeWP.lean")
    if os.path.isfile(umbrella):
        files.append(umbrella)

    hits = []
    for path in files:
        raw = open(path, encoding="utf-8").read()
        code = strip_lean_comments_and_strings(raw)
        rel = os.path.relpath(path, repo)
        for label, pat in FORBIDDEN_PATTERNS:
            for m in pat.finditer(code):
                line_no = code.count("\n", 0, m.start()) + 1
                hits.append(f"{rel}:{line_no}: forbidden token `{label}`")
    return hits


def run_axiom_audit(repo: str) -> tuple[int, int, str]:
    lean_dir = os.path.join(repo, "lean")
    env = os.environ.copy()
    elan_bin = os.path.expanduser("~/.elan/bin")
    env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"
    script = """import Lean
import PyLean.BytecodeWP
open Lean in
#eval show MetaM Unit from do
  let allowed : Std.HashSet Name := Std.HashSet.ofList [``propext, ``Classical.choice, ``Quot.sound]
  let mut proven := 0
  let mut bad := 0
  for e in PyLean.BytecodeWP.entries do
    match e.thm with
    | some thm =>
      let axioms ← Lean.collectAxioms thm
      let badAx := axioms.filter (!allowed.contains ·)
      if !badAx.isEmpty then
        IO.println s!"BAD AXIOMS in {e.id}: {badAx.toList}"
        bad := bad + 1
      else
        proven := proven + 1
    | none =>
      IO.println s!"MISSING THM in {e.id}"
      bad := bad + 1
  IO.println s!"AXIOM_AUDIT: {proven} proven, {bad} bad (total {PyLean.BytecodeWP.entries.length})"
  if bad > 0 then throwError "axiom audit failed"
"""
    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        cwd=lean_dir,
        env=env,
        input=script,
        text=True,
        capture_output=True,
    )
    out = (proc.stdout + proc.stderr).strip()
    m = re.search(r"AXIOM_AUDIT:\s*(\d+)\s+proven,\s*(\d+)\s+bad", out)
    if proc.returncode != 0 or not m:
        return 0, 1, out
    return int(m.group(1)), int(m.group(2)), out


def check_registry_consistency(repo: str) -> tuple[int, list[str]]:
    reg_path = os.path.join(repo, "coverage", "registry.tsv")
    tsv_ids = set()
    with open(reg_path, encoding="utf-8") as f:
        for line in f:
            line = line.rstrip("\n")
            if not line:
                continue
            eid = line.split("\t", 1)[0]
            if eid.startswith("bytecode-wp-"):
                tsv_ids.add(eid)

    lean_dir = os.path.join(repo, "lean")
    env = os.environ.copy()
    elan_bin = os.path.expanduser("~/.elan/bin")
    env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"
    script = """import PyLean.BytecodeWP
#eval show IO Unit from do
  for e in PyLean.BytecodeWP.entries do
    if e.id.startsWith "bytecode-wp-" then
      IO.println e.id
"""
    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        cwd=lean_dir,
        env=env,
        input=script,
        text=True,
        capture_output=True,
    )
    if proc.returncode != 0:
        return len(tsv_ids), [f"failed to dump Lean registry IDs: {proc.stderr.strip()}"]
    lean_ids = {ln.strip() for ln in proc.stdout.splitlines() if ln.strip()}
    missing = sorted(tsv_ids - lean_ids)
    return len(tsv_ids), [f"in registry.tsv but missing from PyLean.BytecodeWP.entries: {eid}" for eid in missing]


def run_mutation_check(repo: str) -> tuple[bool, str]:
    """Verify the Lean kernel rejects a mutated stat mask theorem (`4095` -> `4094`)."""
    lean_dir = os.path.join(repo, "lean")
    env = os.environ.copy()
    elan_bin = os.path.expanduser("~/.elan/bin")
    env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"
    mutated = """import PyLean.Bytecode.DomainBridges
theorem mutated_stat_mask_must_fail (mode : Nat) :
    (mode &&& 4094) &&& (mode &&& 61440) = 0 := by
  exact PyLean.Bytecode.DomainBridges.stat_imode_ifmt_disjoint mode
"""
    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        cwd=lean_dir,
        env=env,
        input=mutated,
        text=True,
        capture_output=True,
    )
    if proc.returncode != 0:
        return True, "mutation rejected by Lean kernel as expected"
    return False, "UNEXPECTED: mutated theorem was accepted by Lean kernel!"


def run_replay_diff(repo: str, traces: str) -> tuple[bool, str]:
    py315 = os.path.join(repo, "vendor", "cpython-3.15", "python")
    if not os.path.isfile(py315):
        py315 = sys.executable
    script = os.path.join(repo, "scripts", "bytecode_wp", "replay_diff.py")
    proc = subprocess.run(
        [py315, script, traces, "--quick"],
        cwd=repo,
        text=True,
        capture_output=True,
    )
    return proc.returncode == 0, (proc.stdout + proc.stderr).strip()


def check_property_quality(repo: str) -> tuple[int, list[str]]:
    """Reject hollow auto-generated `bytecode-wp-*` statements that only claim bytecode execution."""
    lean_dir = os.path.join(repo, "lean")
    env = os.environ.copy()
    elan_bin = os.path.expanduser("~/.elan/bin")
    env["PATH"] = f"{elan_bin}:{env.get('PATH', '')}"
    script = """import PyLean.BytecodeWP
#eval show IO Unit from do
  for e in PyLean.BytecodeWP.entries do
    if e.id.startsWith "bytecode-wp-" then
      IO.println s!"{e.id}\\t{e.statement}"
"""
    proc = subprocess.run(
        ["lake", "env", "lean", "--stdin"],
        cwd=lean_dir,
        env=env,
        input=script,
        text=True,
        capture_output=True,
    )
    if proc.returncode != 0:
        return 0, [f"failed to inspect statements: {proc.stderr.strip()}"]
    checked = 0
    hits = []
    hollow_pat = re.compile(r"executes its CPython 3\.15\.2 bytecode \(1 certified WP path\(s\)\)")
    for line in proc.stdout.splitlines():
        if "\t" not in line:
            continue
        eid, stmt = line.split("\t", 1)
        checked += 1
        if hollow_pat.search(stmt):
            hits.append(f"{eid}: hollow single-path execution-certificate statement")
    return checked, hits


def main() -> None:
    ap = argparse.ArgumentParser(description="Run Phase 3 mechanical pre-review gates for PyLean.Bytecode.")
    ap.add_argument("--repo", default=None, help="Repository root.")
    ap.add_argument("--skip-lean", action="store_true", help="Skip Lean axiom audit and registry dump.")
    ap.add_argument("--traces", default=None, help="Optional JSONL trace file for replay_diff.py.")
    ap.add_argument("--check-mutation", action="store_true", help="Run mutation sanity check against Lean kernel.")
    args = ap.parse_args()

    repo = os.path.abspath(args.repo or find_repo_root())
    failed = False

    print("[1/5] Forbidden-token scan across lean/PyLean/Bytecode/...")
    hits = check_forbidden_tokens(repo)
    if hits:
        failed = True
        for h in hits[:30]:
            print(f"  FAIL: {h}")
        if len(hits) > 30:
            print(f"  ... and {len(hits) - 30} more")
    else:
        print("  PASS: 0 forbidden tokens found.")

    if not args.skip_lean:
        print("[2/5] Lean axiom audit over PyLean.BytecodeWP.entries...")
        proven, bad, msg = run_axiom_audit(repo)
        if bad > 0:
            failed = True
            print(f"  FAIL:\n{msg}")
        else:
            print(f"  PASS: {proven} proven, 0 bad axioms.")

        print("[3/5] Registry consistency check (coverage/registry.tsv vs PyLean.BytecodeWP)...")
        n_tsv, reg_errs = check_registry_consistency(repo)
        if reg_errs:
            failed = True
            for e in reg_errs[:20]:
                print(f"  FAIL: {e}")
        else:
            print(f"  PASS: all {n_tsv} `bytecode-wp-*` rows match PyLean.BytecodeWP.entries.")

        print("[4/5] PROPERTY-quality lint gate (reject hollow 1-path boilerplate)...")
        n_checked, prop_errs = check_property_quality(repo)
        if prop_errs:
            failed = True
            for e in prop_errs[:20]:
                print(f"  FAIL: {e}")
        else:
            print(f"  PASS: {n_checked} `bytecode-wp-*` entries checked, 0 hollow boilerplate statements.")
    else:
        print("[2/5] SKIPPED (--skip-lean)")
        print("[3/5] SKIPPED (--skip-lean)")
        print("[4/5] SKIPPED (--skip-lean)")

    if args.check_mutation:
        print("[5/5] Mutation sanity check (mutated stat mask must be rejected)...")
        ok, msg = run_mutation_check(repo)
        if not ok:
            failed = True
            print(f"  FAIL: {msg}")
        else:
            print(f"  PASS: {msg}")
    else:
        print("[5/5] Mutation check skipped (pass --check-mutation to enable).")

    if args.traces:
        print("[extra] Differential replay gate (replay_diff.py)...")
        ok, msg = run_replay_diff(repo, args.traces)
        if not ok:
            failed = True
            print(f"  FAIL:\n{msg}")
        else:
            print(f"  PASS:\n{msg}")

    if failed:
        sys.exit(1)
    print("All Phase 3 mechanical gates PASSED.")


if __name__ == "__main__":
    main()
