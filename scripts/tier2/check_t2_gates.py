#!/usr/bin/env python3
"""check_t2_gates.py — Mechanical soundness & quality gates for `PyLean.Tier2`.

Checks:
  1. Zero forbidden tokens (`sorry`, `admit`, `native_decide`, `bv_decide`,
     `ofReduceBool`, `axiom `, `implemented_by`, `@[extern]`) and zero hollow
     boilerplate specs in `lean/PyLean/Tier2.lean` and `lean/PyLean/Tier2/**/*.lean`.
  2. Lean axiom audit (`Lean.collectAxioms`) over `PyLean.Tier2.entries`
     (only `propext`, `Classical.choice`, `Quot.sound` permitted).
  3. Registry consistency (`coverage/registry.tsv` `t2-*` rows match `PyLean.Tier2.entries`).
"""
from __future__ import annotations

import argparse
import os
import pathlib
import re
import subprocess
import sys
import tempfile

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "bytecode_wp"))
import check_gates as base_gates  # type: ignore  # noqa: E402


def scan_forbidden_and_hollow() -> tuple[list[str], list[str]]:
    t2_dir = REPO_ROOT / "lean" / "PyLean" / "Tier2"
    files: list[pathlib.Path] = []
    agg = REPO_ROOT / "lean" / "PyLean" / "Tier2.lean"
    if agg.exists():
        files.append(agg)
    if t2_dir.exists():
        files.extend(sorted(t2_dir.rglob("*.lean")))

    bad_tok: list[str] = []
    hollow: list[str] = []
    for p in files:
        raw = p.read_text(encoding="utf-8", errors="ignore")
        clean = base_gates.strip_lean_comments_and_strings(raw)
        rel = str(p.relative_to(REPO_ROOT))
        for name, pat in base_gates.FORBIDDEN_PATTERNS:
            if pat.search(clean):
                bad_tok.append(f"{rel}: forbidden token `{name}`")
        for m in re.finditer(r"def\s+(\w+_spec)\s*:\s*Prop\s*:=\s*\n?([^\n]+)", clean):
            sname, rhs = m.group(1), m.group(2).strip()
            if rhs in ("True", "True ∧ True") or re.match(r"^∃\s+(\w+)\s*,\s*.+=\s*\1$", rhs):
                hollow.append(f"{rel}: hollow spec `{sname}` := {rhs}")
            elif re.match(r"^∀[^,]+,\s*(\w+)\s*=\s*\1$", rhs):
                hollow.append(f"{rel}: reflexive tautology `{sname}` := {rhs}")
    return bad_tok, hollow


def run_axiom_audit() -> tuple[int, list[str]]:
    lean_code = """import PyLean.Tier2
import Lean

open Lean

#eval show MetaM Unit from do
  let env ← getEnv
  let c := env.find? ``PyLean.Tier2.entries
  if c.isNone then
    throwError "PyLean.Tier2.entries missing"
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let entriesExpr := mkConst ``PyLean.Tier2.entries
  let entries ← unsafe Meta.evalExpr (List PyLean.Registry.Entry)
    (mkApp (mkConst ``List [0]) (mkConst ``PyLean.Registry.Entry)) entriesExpr
  let mut bad : Nat := 0
  let mut proven : Nat := 0
  for e in entries do
    if e.status == .proven then
      proven := proven + 1
      match e.thm with
      | none =>
          IO.println s!"BAD_NO_THM {e.id}"
          bad := bad + 1
      | some thmName =>
          let axioms ← Lean.collectAxioms thmName
          for ax in axioms do
            if !allowed.contains ax then
              IO.println s!"BAD_AXIOM {e.id} {ax}"
              bad := bad + 1
  IO.println s!"T2_AXIOM_AUDIT proven={proven} bad={bad}"
"""
    with tempfile.NamedTemporaryFile(mode="w", suffix=".lean", dir=str(REPO_ROOT / "lean"), delete=False, encoding="utf-8") as tf:
        tf.write(lean_code)
        tmp = tf.name
    try:
        env = dict(os.environ)
        env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + env.get("PATH", "")
        proc = subprocess.run(["lake", "env", "lean", tmp], cwd=str(REPO_ROOT / "lean"), capture_output=True, text=True, env=env, timeout=180)
        lines = [l.strip() for l in (proc.stdout + "\n" + proc.stderr).splitlines() if l.strip()]
        bad_lines = [l for l in lines if l.startswith("BAD_")]
        summary = [l for l in lines if l.startswith("T2_AXIOM_AUDIT")]
        if proc.returncode != 0 or not summary:
            return 1, lines[-10:]
        m = re.search(r"proven=(\d+)\s+bad=(\d+)", summary[-1])
        if not m or int(m.group(2)) != 0:
            return 1, bad_lines + summary
        print(f"  PASS: {m.group(1)} proven, 0 bad axioms.")
        return 0, []
    finally:
        try:
            os.unlink(tmp)
        except OSError:
            pass


def check_registry_consistency() -> tuple[int, str]:
    reg_path = REPO_ROOT / "coverage" / "registry.tsv"
    if not reg_path.exists():
        return 1, "coverage/registry.tsv missing"
    reg_ids = set()
    for ln in reg_path.read_text(encoding="utf-8").splitlines():
        cols = ln.split("\t")
        if len(cols) >= 4 and cols[0].startswith("t2-"):
            reg_ids.add(cols[0])
    lean_ids = set()
    t2_dir = REPO_ROOT / "lean" / "PyLean" / "Tier2"
    for p in sorted(t2_dir.rglob("*.lean")) if t2_dir.exists() else []:
        for m in re.finditer(r'id\s*:=\s*"(t2-[^"]+)"', p.read_text(encoding="utf-8", errors="ignore")):
            lean_ids.add(m.group(1))
    only_reg = sorted(reg_ids - lean_ids)
    only_lean = sorted(lean_ids - reg_ids)
    if only_reg or only_lean:
        return 1, f"mismatch: only_reg={len(only_reg)} {only_reg[:3]} only_lean={len(only_lean)} {only_lean[:3]}"
    return 0, f"all {len(reg_ids)} `t2-*` rows match PyLean.Tier2.entries."


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--skip-lean", action="store_true")
    args = ap.parse_args()

    print("[1/3] Forbidden-token & hollow-spec scan across lean/PyLean/Tier2...")
    bad_tok, hollow = scan_forbidden_and_hollow()
    if bad_tok:
        for b in bad_tok[:20]:
            print("  FAIL:", b)
        return 1
    if hollow:
        for h in hollow[:20]:
            print("  FAIL:", h)
        return 1
    print("  PASS: 0 forbidden tokens, 0 hollow boilerplate specs.")

    if args.skip_lean:
        print("[2/3..3/3] Skipped (--skip-lean).")
        return 0

    print("[2/3] Lean axiom audit over PyLean.Tier2.entries...")
    rc, errs = run_axiom_audit()
    if rc != 0:
        for e in errs[:20]:
            print("  FAIL:", e)
        return 1

    print("[3/3] Registry consistency check (coverage/registry.tsv vs PyLean.Tier2)...")
    rc2, msg = check_registry_consistency()
    if rc2 != 0:
        print("  FAIL:", msg)
        return 1
    print("  PASS:", msg)

    print("All Tier 2 mechanical gates PASSED.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
