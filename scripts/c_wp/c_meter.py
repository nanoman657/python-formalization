#!/usr/bin/env python3
"""c_meter.py — Budget metering & hard 55M IET circuit breaker for C-WP formalization.

Reuses the cache-weighted IET formula and transcript/conservative-fallback logic
from `scripts/open_prover/meter.py`:
  IET = 1.0 * fresh_in + 0.1 * cache_read + 1.25 * cache_write + 5.0 * out_incl_thinking

Stores state in `bench/c_wp_meter_state.json` and appends ledger entries to
`bench/c_wp_roi_ledger.jsonl`. Exits with code 42 if `total_iet >= HARD_CAP_IET`.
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

STATE_PATH = REPO_ROOT / "bench" / "c_wp_meter_state.json"
LEDGER_PATH = REPO_ROOT / "bench" / "c_wp_roi_ledger.jsonl"
HARD_CAP_IET = 55_000_000.0
BUILD_GATE_IET = 16_000_000.0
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
    out = {
        "phase": phase or state.get("last_phase", ""),
        "note": note,
        "step_iet": round(step_iet, 1),
        "total_iet": round(total, 1),
        "hard_cap_iet": HARD_CAP_IET,
        "remaining_iet": round(remaining, 1),
        "pct_of_cap": round(100.0 * total / HARD_CAP_IET, 2),
        "meter_source": src,
        "status": "HARD_STOP" if total >= HARD_CAP_IET else "OK",
    }
    print(json.dumps(out))
    return OVER_CAP_EXIT if total >= HARD_CAP_IET else 0


def cmd_init(args: argparse.Namespace) -> int:
    tp = base_meter.find_transcript(args.transcript)
    t_usage = base_meter.read_transcript_usage(tp) if tp else None
    source = "transcript" if t_usage is not None else "fallback_conservative"
    state = {
        "started_at": time.time(),
        "hard_cap_iet": HARD_CAP_IET,
        "build_gate_iet": BUILD_GATE_IET,
        "meter_source": source,
        "transcript_path": str(tp) if tp else "",
        "start_usage": t_usage,
        "fresh_in": 0.0,
        "cache_read": 0.0,
        "cache_write": 0.0,
        "out": 0.0,
        "total_iet": 0.0,
        "turns": 0,
        "last_phase": "init",
        "phases": {},
    }
    save_state(state)
    append_ledger({
        "phase": "init",
        "note": "Initialized C-WP 55M IET budget meter",
        "hard_cap_iet": HARD_CAP_IET,
        "build_gate_iet": BUILD_GATE_IET,
        "meter_source": source,
        "total_iet": 0.0,
    })
    return _emit_status(state, phase="init", note="initialized")


def cmd_checkpoint(args: argparse.Namespace) -> int:
    state = load_state()
    if not state:
        print("ERROR: meter not initialized; run init first", file=sys.stderr)
        return 1
    turns = int(args.turns)
    fi = float(args.fresh_in)
    cr = float(args.cache_read)
    cw = float(args.cache_write)
    ot = float(args.out)

    if args.files:
        ft = base_meter.file_tokens(args.files)
        ot += ft * base_meter.FALLBACK_THINKING_MULT
    if args.files_read:
        fr = base_meter.file_tokens(args.files_read)
        if args.cached_read:
            cr += fr
        else:
            fi += fr
    if turns > 0:
        fi += turns * base_meter.DEFAULT_TURN_OVERHEAD_FRESH
        cr += turns * base_meter.DEFAULT_TURN_OVERHEAD_CACHE_READ
        ot += turns * base_meter.DEFAULT_TURN_OVERHEAD_OUT

    step_iet = base_meter.calc_iet(fi, cr, cw, ot)
    state["fresh_in"] += fi
    state["cache_read"] += cr
    state["cache_write"] += cw
    state["out"] += ot
    state["turns"] += turns
    state["total_iet"] = base_meter.calc_iet(
        state["fresh_in"], state["cache_read"], state["cache_write"], state["out"]
    )
    state["last_phase"] = args.phase
    state["phases"][args.phase] = round(state["phases"].get(args.phase, 0.0) + step_iet, 1)
    save_state(state)

    total, src = current_total_iet(state)
    append_ledger({
        "phase": args.phase,
        "note": args.note,
        "turns": turns,
        "step_iet": round(step_iet, 1),
        "total_iet": round(total, 1),
        "remaining_iet": round(HARD_CAP_IET - total, 1),
        "meter_source": src,
        "files_count": len(args.files or []),
    })
    return _emit_status(state, phase=args.phase, note=args.note, step_iet=step_iet)


def cmd_status(_args: argparse.Namespace) -> int:
    state = load_state()
    if not state:
        print("ERROR: meter not initialized", file=sys.stderr)
        return 1
    return _emit_status(state)


def main() -> int:
    ap = argparse.ArgumentParser(description="C-WP 55M IET budget meter")
    sub = ap.add_subparsers(dest="cmd", required=True)

    p_init = sub.add_parser("init")
    p_init.add_argument("--transcript", default=None)
    p_init.set_defaults(func=cmd_init)

    p_cp = sub.add_parser("checkpoint")
    p_cp.add_argument("--phase", required=True)
    p_cp.add_argument("--note", default="")
    p_cp.add_argument("--turns", type=int, default=1)
    p_cp.add_argument("--fresh-in", type=float, default=0.0)
    p_cp.add_argument("--cache-read", type=float, default=0.0)
    p_cp.add_argument("--cache-write", type=float, default=0.0)
    p_cp.add_argument("--out", type=float, default=0.0)
    p_cp.add_argument("--files", nargs="*", default=[])
    p_cp.add_argument("--files-read", nargs="*", default=[])
    p_cp.add_argument("--cached-read", action="store_true")
    p_cp.set_defaults(func=cmd_checkpoint)

    p_st = sub.add_parser("status")
    p_st.set_defaults(func=cmd_status)

    args = ap.parse_args()
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main())
