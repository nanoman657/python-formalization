#!/usr/bin/env python3
"""scope3_meter.py — Hard 8,000,000 IET budget meter & circuit breaker (diff-bytes billing).

Reuses the cache-weighted IET formula and transcript/fallback helpers from
`scripts/open_prover/meter.py`:
  IET = 1.0 * fresh_in + 0.1 * cache_read + 1.25 * cache_write + 5.0 * out_incl_thinking

Critical fix vs `sweep_meter.py`: for already-tracked git files, bills ONLY
added/changed diff bytes (`git diff HEAD -- <f>` lines starting with `+`,
excluding `+++`) rather than the entire pre-existing file size. Newly created
untracked files are billed at their full byte size.

Tracks spend in `bench/scope3_meter_state.json` and appends an audit trail to
`bench/scope3_roi_ledger.jsonl`. Exits with code 42 immediately if
`total_iet >= HARD_CAP_IET` (8,000,000.0).
"""
from __future__ import annotations

import argparse
import json
import os
import pathlib
import subprocess
import sys
import time
from typing import Any, Dict, List, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "open_prover"))
import meter as base_meter  # type: ignore  # noqa: E402

STATE_PATH = REPO_ROOT / "bench" / "scope3_meter_state.json"
LEDGER_PATH = REPO_ROOT / "bench" / "scope3_roi_ledger.jsonl"
TARGET_IET = 7_890_000.0
HARD_CAP_IET = 8_000_000.0
OVER_CAP_EXIT = 42


def load_state() -> Dict[str, Any]:
    if STATE_PATH.exists():
        return json.loads(STATE_PATH.read_text(encoding="utf-8"))
    return {}


def save_state(state: Dict[str, Any]) -> None:
    STATE_PATH.parent.mkdir(parents=True, exist_ok=True)
    tmp = STATE_PATH.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(state, indent=2) + "\n", encoding="utf-8")
    os.replace(tmp, STATE_PATH)


def append_ledger(entry: Dict[str, Any]) -> None:
    LEDGER_PATH.parent.mkdir(parents=True, exist_ok=True)
    rec = dict(entry)
    rec.setdefault("ts_utc", time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()))
    with LEDGER_PATH.open("a", encoding="utf-8") as fh:
        fh.write(json.dumps(rec) + "\n")


def _rel_to_repo(f: str) -> str:
    p = pathlib.Path(f)
    if p.is_absolute():
        try:
            return str(p.resolve().relative_to(REPO_ROOT.resolve()))
        except ValueError:
            return str(p)
    return f


def _is_tracked(rel: str) -> bool:
    p = subprocess.run(
        ["git", "ls-files", "--error-unmatch", rel],
        cwd=str(REPO_ROOT),
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )
    return p.returncode == 0


def _diff_added_bytes(rel: str, base_ref: str = "HEAD") -> int:
    p = subprocess.run(
        ["git", "diff", "--no-color", "-U0", base_ref, "--", rel],
        cwd=str(REPO_ROOT),
        capture_output=True,
        text=True,
    )
    if p.returncode != 0:
        return 0
    total = 0
    for line in p.stdout.splitlines():
        if line.startswith("+") and not line.startswith("+++"):
            total += len((line[1:] + "\n").encode("utf-8", "ignore"))
    return total


def _estimate_fallback_step(
    turns: int, files: List[str], base_ref: str = "HEAD"
) -> Tuple[float, int, Dict[str, int]]:
    """Conservative IET estimate from turn overhead + diff bytes (tracked) or full bytes (new)."""
    n_turns = max(1, turns)
    fresh_in = n_turns * base_meter.DEFAULT_TURN_OVERHEAD_FRESH
    cache_read = n_turns * base_meter.DEFAULT_TURN_OVERHEAD_CACHE_READ
    out_tok = n_turns * base_meter.DEFAULT_TURN_OVERHEAD_OUT
    total_bytes = 0
    breakdown: Dict[str, int] = {}
    for f in files:
        rel = _rel_to_repo(f)
        p = pathlib.Path(f)
        if not p.is_absolute():
            p = REPO_ROOT / p
        if not (p.exists() and p.is_file()):
            continue
        if _is_tracked(rel):
            sz = _diff_added_bytes(rel, base_ref=base_ref)
        else:
            sz = p.stat().st_size
        total_bytes += sz
        breakdown[rel] = sz
        tok = sz / 4.0
        fresh_in += tok
        out_tok += tok * base_meter.FALLBACK_THINKING_MULT
    return base_meter.calc_iet(fresh_in, cache_read, 0.0, out_tok), total_bytes, breakdown


def cmd_init(args: argparse.Namespace) -> int:
    state = {
        "target_iet": TARGET_IET,
        "hard_cap_iet": HARD_CAP_IET,
        "meter_source": "fallback_diff_bytes",
        "transcript_path": "",
        "start_usage": None,
        "total_iet": 0.0,
        "last_phase": "init",
        "init_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
    }
    tpath = base_meter.find_transcript()
    if tpath is not None:
        usage = base_meter.read_transcript_usage(tpath)
        if usage is not None:
            state["meter_source"] = "transcript"
            state["transcript_path"] = str(tpath)
            state["start_usage"] = usage
    save_state(state)
    append_ledger(
        {
            "phase": "init",
            "note": args.note or "Scope 1+2+3 under 7.89M target / 8.00M hard cap",
            "target_iet": TARGET_IET,
            "hard_cap_iet": HARD_CAP_IET,
            "meter_source": state["meter_source"],
            "total_iet": 0.0,
        }
    )
    print(json.dumps(state, indent=2))
    return 0


def cmd_checkpoint(args: argparse.Namespace) -> int:
    state = load_state()
    if not state:
        print("ERROR: meter not initialized; run `init` first", file=sys.stderr)
        return 1
    files = args.files or []
    src = state.get("meter_source", "fallback_diff_bytes")
    step_iet = 0.0
    total_bytes = 0
    breakdown: Dict[str, int] = {}

    if src == "transcript" and state.get("transcript_path") and state.get("start_usage"):
        tpath = pathlib.Path(state["transcript_path"])
        cur = base_meter.read_transcript_usage(tpath)
        if cur is not None:
            su = state["start_usage"]
            fi = max(0.0, cur.get("fresh_in", 0.0) - su.get("fresh_in", 0.0))
            cr = max(0.0, cur.get("cache_read", 0.0) - su.get("cache_read", 0.0))
            cw = max(0.0, cur.get("cache_write", 0.0) - su.get("cache_write", 0.0))
            ot = max(0.0, cur.get("out_tokens", 0.0) - su.get("out_tokens", 0.0))
            new_total = base_meter.calc_iet(fi, cr, cw, ot)
            step_iet = max(0.0, new_total - float(state.get("total_iet", 0.0)))
            state["total_iet"] = new_total
        else:
            step_iet, total_bytes, breakdown = _estimate_fallback_step(args.turns, files, args.base_ref)
            state["total_iet"] = float(state.get("total_iet", 0.0)) + step_iet
            src = "fallback_diff_bytes"
    else:
        step_iet, total_bytes, breakdown = _estimate_fallback_step(args.turns, files, args.base_ref)
        state["total_iet"] = float(state.get("total_iet", 0.0)) + step_iet

    state["last_phase"] = args.phase
    total_iet = float(state["total_iet"])
    remaining = max(0.0, HARD_CAP_IET - total_iet)
    save_state(state)

    rec = {
        "phase": args.phase,
        "note": args.note or "",
        "turns": args.turns,
        "files_count": len(files),
        "files_bytes": total_bytes,
        "step_iet": round(step_iet, 1),
        "total_iet": round(total_iet, 1),
        "remaining_iet": round(remaining, 1),
        "pct_of_cap": round(100.0 * total_iet / HARD_CAP_IET, 2),
        "meter_source": src,
    }
    if breakdown and len(breakdown) <= 20:
        rec["bytes_breakdown"] = breakdown
    append_ledger(rec)
    print(json.dumps(rec, indent=2))
    if total_iet >= HARD_CAP_IET:
        print(
            f"OVER_CAP_STOP: total_iet={total_iet:.1f} >= HARD_CAP_IET={HARD_CAP_IET:.1f}",
            file=sys.stderr,
        )
        return OVER_CAP_EXIT
    return 0


def cmd_status(_args: argparse.Namespace) -> int:
    state = load_state()
    if not state:
        print("NOT_INITIALIZED")
        return 1
    total_iet = float(state.get("total_iet", 0.0))
    out = {
        **state,
        "remaining_iet": round(max(0.0, HARD_CAP_IET - total_iet), 1),
        "pct_of_cap": round(100.0 * total_iet / HARD_CAP_IET, 2),
    }
    print(json.dumps(out, indent=2))
    return OVER_CAP_EXIT if total_iet >= HARD_CAP_IET else 0


def main() -> int:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)
    p_init = sub.add_parser("init")
    p_init.add_argument("--note", default="")
    p_init.set_defaults(func=cmd_init)

    p_ckpt = sub.add_parser("checkpoint")
    p_ckpt.add_argument("--phase", required=True)
    p_ckpt.add_argument("--turns", type=int, default=1)
    p_ckpt.add_argument("--files", nargs="*", default=[])
    p_ckpt.add_argument("--base-ref", default="HEAD")
    p_ckpt.add_argument("--note", default="")
    p_ckpt.set_defaults(func=cmd_checkpoint)

    p_stat = sub.add_parser("status")
    p_stat.set_defaults(func=cmd_status)

    args = ap.parse_args()
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main())
