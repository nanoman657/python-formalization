#!/usr/bin/env python3
"""skeleton_runner.py — Lever 2: Skeleton-Only Proving + Kernel-Safe Leaf Tactic Battery.

Wraps `lean_try.py` (which uses `focus (({t}); done)` and excludes forbidden tactics
like `native_decide`/`bv_decide`).

Modes:
  --skeleton FILE --line-range A:B [--apply]
      Finds every `sorry` leaf inside lines A..B of FILE, runs the kernel-safe tactic
      battery on each leaf in order (substituting closed leaves into a working copy),
      and reports closed leaves + remaining open leaves (never mutates FILE unless --apply).
  --direct [--catalog bench/open_catalog.json] [--limit N]
      Zero-token pre-screen testing whether any remaining `.open` entry's `Prop` is
      closed outright by a single kernel-safe battery tactic.
"""
from __future__ import annotations

import argparse
import json
import os
import pathlib
import re
import subprocess
import sys
import tempfile
from typing import Dict, List, Optional, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
LEAN_DIR = REPO_ROOT / "lean"
HERE = pathlib.Path(__file__).resolve().parent
LEAN_TRY = HERE / "lean_try.py"

SAFE_TACTICS = ["rfl", "decide", "omega", "simp", "simp_all", "grind", "exact?"]
DIRECT_TACTICS = ["rfl", "omega", "simp", "simp_all", "grind"]
FORBIDDEN_OUT = re.compile(r"\b(sorry|admit|native_decide|bv_decide|ofReduceBool|implemented_by)\b|@\[extern\]")


def run_lean_try(file_path: pathlib.Path, line_1idx: int, tactics: List[str], timeout_s: int = 45) -> Tuple[Optional[str], str]:
    env = dict(os.environ)
    env["PATH"] = f"{os.path.expanduser('~/.elan/bin')}:{env.get('PATH', '')}"
    env["LEAN_DIR"] = str(LEAN_DIR)
    cmd = [
        sys.executable, "-B", str(LEAN_TRY),
        str(file_path), str(line_1idx),
        "--tactics", ",".join(tactics),
    ]
    try:
        proc = subprocess.run(cmd, text=True, capture_output=True, env=env, timeout=timeout_s)
    except subprocess.TimeoutExpired:
        return None, "timeout"
    out = (proc.stdout or "") + "\n" + (proc.stderr or "")
    m_hit = re.search(r"CLOSED by:\s*(.+)", out)
    if m_hit:
        tac = m_hit.group(1).strip()
        # Prefer `Try this:` concrete term if exact? succeeded
        if tac == "exact?":
            m_try = re.search(r"Try this:\s*(.+)", out)
            if m_try:
                tac = m_try.group(1).strip()
        if FORBIDDEN_OUT.search(tac):
            return None, f"rejected_forbidden:{tac}"
        return tac, out.strip()
    return None, out.strip()[:400]


def find_sorry_positions(lines: List[str], start_line: int, end_line: int) -> List[Tuple[int, int, int]]:
    """Return list of (line_idx_0, col_start, col_end) for word `sorry` outside line comments."""
    hits: List[Tuple[int, int, int]] = []
    lo = max(0, start_line - 1)
    hi = min(len(lines), end_line)
    for idx in range(lo, hi):
        ln = lines[idx]
        code = ln.split("--", 1)[0]
        for m in re.finditer(r"\bsorry\b", code):
            hits.append((idx, m.start(), m.end()))
    return hits


def cmd_skeleton(args: argparse.Namespace) -> int:
    src_path = pathlib.Path(args.skeleton)
    if not src_path.is_absolute():
        src_path = REPO_ROOT / src_path
    lines = src_path.read_text(encoding="utf-8").splitlines()
    a_str, b_str = args.line_range.split(":", 1)
    start_l, end_l = int(a_str), int(b_str)

    leaves = find_sorry_positions(lines, start_l, end_l)
    if not leaves:
        print(json.dumps({"file": str(src_path), "closed": [], "open": [], "note": "no sorry leaves found"}))
        return 0

    tactics = [t.strip() for t in args.tactics.split(",") if t.strip()]
    closed = []
    still_open = []
    work_lines = list(lines)

    # Create a temp working file in the same directory so relative Lean imports/paths work cleanly
    tmp_dir = REPO_ROOT / ".scratch"
    tmp_dir.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile("w", suffix=".lean", dir=str(tmp_dir), delete=False, encoding="utf-8") as tf:
        tmp_path = pathlib.Path(tf.name)
        tf.write("\n".join(work_lines) + "\n")

    try:
        # Process leaves one by one (re-scanning line offsets only when replacing inline)
        for li, cs, ce in leaves:
            orig_ln = work_lines[li]
            # Build a probe copy with the target `sorry` removed (lean_try inserts `first | ...` at line)
            probe_lines = list(work_lines)
            # Determine if `sorry` sits alone on its line (optionally after a `·` bullet)
            stripped_code = orig_ln.split("--", 1)[0].strip()
            bullet_m = re.match(r"^(\s*·\s*)sorry\s*$", orig_ln.split("--", 1)[0])
            if stripped_code == "sorry" or bullet_m:
                # Replace sorry line with blank line; lean_try inserts the tactic at li+1
                prefix_keep = bullet_m.group(1) if bullet_m else orig_ln[: len(orig_ln) - len(orig_ln.lstrip())]
                probe_lines[li] = prefix_keep + "-- leaf"
                tmp_path.write_text("\n".join(probe_lines) + "\n", encoding="utf-8")
                tac, detail = run_lean_try(tmp_path, li + 1, tactics, timeout_s=args.timeout)
                if tac:
                    work_lines[li] = prefix_keep + tac
                    closed.append({"line": li + 1, "tactic": tac})
                else:
                    still_open.append({"line": li + 1, "detail": detail[:240]})
            else:
                # Inline sorry: replace just this occurrence with a probe using `first | ...`
                arms = " | ".join(f'focus (({t}); done; trace "TRY_HIT: {t}")' for t in tactics)
                before = work_lines[li][:cs].rstrip()
                is_tactic_pos = before.endswith("<;>") or before.endswith("=>") or before.endswith("by") or before.endswith(";")
                probe_rep = f"(first | {arms})" if is_tactic_pos else f"(by first | {arms})"
                probe_lines[li] = orig_ln[:cs] + probe_rep + orig_ln[ce:]
                tmp_path.write_text("\n".join(probe_lines) + "\n", encoding="utf-8")
                env = dict(os.environ)
                env["PATH"] = f"{os.path.expanduser('~/.elan/bin')}:{env.get('PATH', '')}"
                try:
                    proc = subprocess.run(
                        ["lake", "env", "lean", str(tmp_path)],
                        text=True, capture_output=True, cwd=str(LEAN_DIR), env=env, timeout=args.timeout,
                    )
                    out = (proc.stdout or "") + "\n" + (proc.stderr or "")
                    m_hit = re.search(r"TRY_HIT:\s*(.+)", out)
                    if m_hit:
                        tac = m_hit.group(1).strip()
                        if not FORBIDDEN_OUT.search(tac):
                            rep = tac if is_tactic_pos else f"(by {tac})"
                            work_lines[li] = work_lines[li][:cs] + rep + work_lines[li][ce:]
                            closed.append({"line": li + 1, "tactic": tac, "inline": True})
                            continue
                    still_open.append({"line": li + 1, "inline": True, "detail": out.strip()[:240]})
                except subprocess.TimeoutExpired:
                    still_open.append({"line": li + 1, "inline": True, "detail": "timeout"})
    finally:
        if tmp_path.exists():
            tmp_path.unlink()

    if args.apply and closed:
        src_path.write_text("\n".join(work_lines) + "\n", encoding="utf-8")

    result = {
        "file": str(src_path.relative_to(REPO_ROOT)) if src_path.is_relative_to(REPO_ROOT) else str(src_path),
        "total_leaves": len(leaves),
        "closed": closed,
        "open": still_open,
        "applied": bool(args.apply and closed),
    }
    print(json.dumps(result, indent=2))
    return 0


def cmd_direct(args: argparse.Namespace) -> int:
    catalog = json.loads((REPO_ROOT / args.catalog).read_text(encoding="utf-8"))
    if args.limit > 0:
        catalog = catalog[: args.limit]
    # Group by prop_file so each module is imported only once!
    by_mod: Dict[str, List[dict]] = {}
    for e in catalog:
        pf = (e.get("prop_file") or "").removeprefix("lean/")
        if not pf.startswith("PyLean/") or not pf.endswith(".lean"):
            continue
        mod = pf[:-5].replace("/", ".")
        by_mod.setdefault(mod, []).append(e)

    env = dict(os.environ)
    env["PATH"] = f"{os.path.expanduser('~/.elan/bin')}:{env.get('PATH', '')}"
    wins = []
    tested = 0
    arms = " | ".join(f'focus (({t}); done; trace "HIT:{t}")' for t in DIRECT_TACTICS)
    for mod, items in sorted(by_mod.items()):
        lines = [f"import {mod}"]
        for i, e in enumerate(items):
            pfqn = e["prop"]
            lines.append(f"theorem _direct_{i} : {pfqn} := by first | {arms}")
        code = "\n".join(lines) + "\n"
        try:
            proc = subprocess.run(
                ["lake", "env", "lean", "--stdin"],
                input=code, text=True, capture_output=True,
                cwd=str(LEAN_DIR), env=env, timeout=args.timeout,
            )
            out = (proc.stdout or "") + "\n" + (proc.stderr or "")
            # Check which _direct_<i> had no error on its line
            err_lines = {int(m.group(1)) for m in re.finditer(r"<stdin>:(\d+):\d+:\s*error:", out)}
            for i, e in enumerate(items):
                tested += 1
                ln = i + 2
                if ln not in err_lines and proc.returncode == 0:
                    wins.append({"id": e["id"], "prop": e["prop"], "mod": mod})
                elif ln not in err_lines and "error:" not in "\n".join(
                    l for l in out.splitlines() if f"<stdin>:{ln}:" in l
                ):
                    wins.append({"id": e["id"], "prop": e["prop"], "mod": mod})
        except subprocess.TimeoutExpired:
            pass
    out_obj = {"tested": tested, "modules": len(by_mod), "wins": wins}
    out_path = REPO_ROOT / args.out
    out_path.write_text(json.dumps(out_obj, indent=2) + "\n", encoding="utf-8")
    print(f"DIRECT: tested={tested} modules={len(by_mod)} wins={len(wins)}")
    for w in wins:
        print(f"  WIN: {w['id']} ({w['prop']})")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--skeleton", default="", help="Lean file containing sorry leaves")
    ap.add_argument("--line-range", default="1:999999", help="1-indexed A:B line range")
    ap.add_argument("--tactics", default=",".join(SAFE_TACTICS))
    ap.add_argument("--timeout", type=int, default=45)
    ap.add_argument("--apply", action="store_true")
    ap.add_argument("--direct", action="store_true")
    ap.add_argument("--catalog", default="bench/open_catalog.json")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--out", default="bench/direct_wins.json")
    args = ap.parse_args()
    if args.direct:
        return cmd_direct(args)
    if args.skeleton:
        return cmd_skeleton(args)
    ap.error("Specify --skeleton or --direct")
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
