#!/usr/bin/env python3
"""sweep_meter.py — Hard 6,000,000 IET budget meter & circuit breaker for the full sweep.

Reuses the cache-weighted IET formula and transcript/fallback helpers from
`scripts/open_prover/meter.py`:
  IET = 1.0 * fresh_in + 0.1 * cache_read + 1.25 * cache_write + 5.0 * out_incl_thinking

Tracks spend in `bench/full_sweep_meter_state.json` and appends an audit trail to
`bench/full_sweep_roi_ledger.jsonl`. Exits with code 42 immediately if
`total_iet >= HARD_CAP_IET` (6,000,000.0).
"""
from __future__ import annotations

import argparse
import json
import os
import pathlib
import sys
import time
from typing import Any, Dict, List

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "scripts" / "open_prover"))
import meter as base_meter  # type: ignore  # noqa: E402

STATE_PATH = REPO_ROOT / "bench" / "full_sweep_meter_state.json"
LEDGER_PATH = REPO_ROOT / "bench" / "full_sweep_roi_ledger.jsonl"
HARD_CAP_IET = 6_000_000.0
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


def _estimate_fallback_step(turns: int, files: List[str]) -> tuple[float, int]:
    """Conservative IET estimate from turn overhead + actual byte size of files written/edited."""
    n_turns = max(1, turns)
    fresh_in = n_turns * base_meter.DEFAULT_TURN_OVERHEAD_FRESH
    cache_read = n_turns * base_meter.DEFAULT_TURN_OVERHEAD_CACHE_READ
    out_tok = n_turns * base_meter.DEFAULT_TURN_OVERHEAD_OUT
    total_bytes = 0
    for f in files:
        p = pathlib.Path(f)
        if not p.is_absolute():
            p = REPO_ROOT / p
        if p.exists() and p.is_file():
            sz = p.stat().st_size
            total_bytes += sz
            tok = sz / 4.0
            fresh_in += tok
            out_tok += tok * base_meter.FALLBACK_THINKING_MULT
    return base_meter.calc_iet(fresh_in, cache_read, 0.0, out_tok), total_bytes


def current_total_iet(state: Dict[str, Any]) -> tuple[float, str]:
    tp_raw = state.get("transcript_path") or ""
    if state.get("meter_source") == "transcript" and tp_raw and state.get("start_usage"):
        cur = base_meter.read_transcript_usage(pathlib.Path(tp_raw))
        su = state["start_usage"]
        if cur:
            fi = max(0.0, cur["fresh_in"] - su["fresh_in"])
            cr = max(0.0, cur["cache_read"] - su["cache_read"])
            cw = max(0.0, cur["cache_write"] - su["cache_write"])
            ot = max(0.0, cur["out"] - su["out"])
            return base_meter.calc_iet(fi, cr, cw, ot), "transcript"
    return float(state.get("total_iet", 0.0)), "fallback_conservative"


def _emit_status(state: Dict[str, Any], phase: str = "", note: str = "", step_iet: float = 0.0) -> int:
    total, src = current_total_iet(state)
    remaining = HARD_CAP_IET - total
    over = total >= HARD_CAP_IET
    out = {
        "phase": phase or state.get("last_phase", ""),
        "note": note,
        "step_iet": round(step_iet, 1),
        "total_iet": round(total, 1),
        "hard_cap_iet": HARD_CAP_IET,
        "remaining_iet": round(remaining, 1),
        "pct_of_cap": round(100.0 * total / HARD_CAP_IET, 2),
        "meter_source": src,
        "status": "OVER_CAP_STOP" if over else "OK",
    }
    print(json.dumps(out))
    return OVER_CAP_EXIT if over else 0


def cmd_init(args: argparse.Namespace) -> int:
    tp = base_meter.find_transcript(args.transcript or None)
    start_usage = base_meter.read_transcript_usage(tp) if tp else None
    source = "transcript" if start_usage is not None else "fallback_conservative"
    state = {
        "hard_cap_iet": HARD_CAP_IET,
        "meter_source": source,
        "transcript_path": str(tp) if tp else "",
        "start_usage": start_usage,
        "total_iet": 0.0,
        "last_phase": "init",
        "init_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
    }
    save_state(state)
    append_ledger({
        "phase": "init",
        "note": args.note or "Initialized full sweep 6M IET hard-stop meter",
        "hard_cap_iet": HARD_CAP_IET,
        "meter_source": source,
        "total_iet": 0.0,
    })
    return _emit_status(state, phase="init", note=args.note or "initialized")


def cmd_status(_args: argparse.Namespace) -> int:
    state = load_state()
    if not state:
        print(json.dumps({"error": "meter not initialized"}))
        return 1
    return _emit_status(state)


def cmd_checkpoint(args: argparse.Namespace) -> int:
    state = load_state()
    if not state:
        print(json.dumps({"error": "meter not initialized"}))
        return 1
    prev_total, src = current_total_iet(state)
    total_bytes = 0
    if src == "transcript":
        cur_total = prev_total
        step_iet = max(0.0, cur_total - float(state.get("total_iet", 0.0)))
    else:
        step_iet, total_bytes = _estimate_fallback_step(args.turns, args.files or [])
        cur_total = prev_total + step_iet
    state["total_iet"] = cur_total
    state["last_phase"] = args.phase
    save_state(state)
    append_ledger({
        "phase": args.phase,
        "note": args.note or "",
        "turns": args.turns,
        "files_count": len(args.files or []),
        "files_bytes": total_bytes,
        "step_iet": round(step_iet, 1),
        "total_iet": round(cur_total, 1),
        "remaining_iet": round(HARD_CAP_IET - cur_total, 1),
        "meter_source": src,
    })
    return _emit_status(state, phase=args.phase, note=args.note or "", step_iet=step_iet)


def main() -> int:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)

    p_init = sub.add_parser("init")
    p_init.add_argument("--transcript", default="")
    p_init.add_argument("--note", default="")
    p_init.set_defaults(func=cmd_init)

    p_st = sub.add_parser("status")
    p_st.set_defaults(func=cmd_status)

    p_ck = sub.add_parser("checkpoint")
    p_ck.add_argument("--phase", required=True)
    p_ck.add_argument("--turns", type=int, default=1)
    p_ck.add_argument("--files", nargs="*", default=[])
    p_ck.add_argument("--note", default="")
    p_ck.set_defaults(func=cmd_checkpoint)

    args = ap.parse_args()
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main())
