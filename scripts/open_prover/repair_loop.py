#!/usr/bin/env python3
"""repair_loop.py — Lever 4: Warm Lean Server + Identifier-Completion Feedback.

Wraps `lean_server.py` (persistent `lake serve` LSP daemon) and `lean_find.py`
(project + Lean 4 core/Std declaration lookup) to emit terse (< 1.5k token)
stateless repair briefs whenever Lean reports errors or `unknown identifier`.

Usage:
  repair_loop.py --file lean/PyLean/Foo.lean [--max-errors 6] [--goal-line N]
  repair_loop.py --stop
"""
from __future__ import annotations

import argparse
import json
import os
import pathlib
import re
import subprocess
import sys
from typing import Dict, List, Set

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
LEAN_DIR = REPO_ROOT / "lean"
HERE = pathlib.Path(__file__).resolve().parent
LEAN_SERVER = HERE / "lean_server.py"
LEAN_FIND = HERE / "lean_find.py"

UNK_RE = re.compile(
    r"[Uu]nknown (?:identifier|constant) ['`]([A-Za-z_][A-Za-z0-9_.']*)['`]"
)
DIAG_LINE_RE = re.compile(r"^(?:error|warning)[^:]*:(\d+):(\d+):\s*(.+)|^.+?:(\d+):(\d+):\s*(error|warning):\s*(.+)")


def _env() -> dict:
    env = dict(os.environ)
    env["PATH"] = f"{os.path.expanduser('~/.elan/bin')}:{env.get('PATH', '')}"
    env["LEAN_DIR"] = str(LEAN_DIR)
    return env


def run_server(args_list: List[str], timeout_s: int = 120) -> str:
    proc = subprocess.run(
        [sys.executable, "-B", str(LEAN_SERVER)] + args_list,
        text=True, capture_output=True, env=_env(), timeout=timeout_s,
    )
    out = (proc.stdout or "") + ("\n" + proc.stderr if proc.stderr else "")
    if proc.returncode != 0 and not out.strip():
        out = f"ERROR exit={proc.returncode}"
    return out.strip()


def lookup_completions(ident: str, limit: int = 5) -> List[str]:
    """Query `lean_find.py` with full name, short name, and camel/snake token fallback."""
    short = ident.split(".")[-1]
    queries = [short]
    # Split camelCase or snake_case for fuzzy fallback if full short name misses
    parts = [p for p in re.split(r"_|(?=[A-Z])", short) if len(p) >= 3]
    if len(parts) >= 2:
        queries.append(f"{parts[0]} {parts[-1]}")
        queries.append(parts[-1])

    seen: Set[str] = set()
    hits: List[str] = []
    for q in queries:
        terms = q.split()
        try:
            proc = subprocess.run(
                [sys.executable, "-B", str(LEAN_FIND)] + terms + ["--limit", str(limit)],
                text=True, capture_output=True, env=_env(), timeout=20,
            )
            for ln in (proc.stdout or "").splitlines():
                s = ln.strip()
                if not s or s.startswith("Matches") or s.startswith("("):
                    continue
                if s not in seen:
                    seen.add(s)
                    hits.append(s[:180])
                if len(hits) >= limit:
                    return hits
        except subprocess.TimeoutExpired:
            continue
    return hits[:limit]


def build_brief(file_path: pathlib.Path, diag_out: str, goal_out: str, max_errors: int, max_chars: int = 5500) -> dict:
    unk_idents: List[str] = []
    seen_unk: Set[str] = set()
    for m in UNK_RE.finditer(diag_out):
        name = m.group(1)
        if name not in seen_unk:
            seen_unk.add(name)
            unk_idents.append(name)

    completions: Dict[str, List[str]] = {}
    for ident in unk_idents[:8]:
        completions[ident] = lookup_completions(ident, limit=5)

    lines = [f"# Stateless Repair Brief: `{file_path}`"]
    diag_snip = "\n".join(diag_out.splitlines()[: max_errors * 8])
    lines.append("\n## Diagnostics\n```\n" + (diag_snip or "(clean — 0 errors)") + "\n```")
    if goal_out:
        lines.append("\n## Goal State\n```\n" + "\n".join(goal_out.splitlines()[:40]) + "\n```")
    if completions:
        lines.append("\n## Identifier Completions (top 5)")
        for ident, hits in completions.items():
            lines.append(f"- `{ident}`:")
            if hits:
                for h in hits:
                    lines.append(f"  - `{h}`")
            else:
                lines.append("  - (no matches)")

    brief = "\n".join(lines) + "\n"
    if len(brief) > max_chars:
        brief = brief[: max_chars - 30] + "\n... (truncated)\n"
    return {
        "file": str(file_path),
        "unknown_idents": unk_idents,
        "completions": completions,
        "brief_chars": len(brief),
        "brief": brief,
    }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--file", default="")
    ap.add_argument("--goal-line", type=int, default=0)
    ap.add_argument("--max-errors", type=int, default=6)
    ap.add_argument("--stop", action="store_true")
    ap.add_argument("--json", action="store_true")
    args = ap.parse_args()

    if args.stop:
        print(run_server(["stop"], timeout_s=30))
        return 0
    if not args.file:
        ap.error("Specify --file or --stop")
    fpath = pathlib.Path(args.file)
    if not fpath.is_absolute():
        fpath = REPO_ROOT / fpath

    diag_out = run_server(["diag", str(fpath), "--max", "4000"], timeout_s=120)
    goal_out = ""
    if args.goal_line > 0:
        goal_out = run_server(["goal", str(fpath), str(args.goal_line), "--max", "2000"], timeout_s=60)

    res = build_brief(fpath, diag_out, goal_out, max_errors=args.max_errors)
    if args.json:
        print(json.dumps(res, indent=2))
    else:
        print(res["brief"])
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
