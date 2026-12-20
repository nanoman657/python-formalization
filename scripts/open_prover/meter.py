#!/usr/bin/env python3
"""meter.py — Deterministic cache-weighted IET metering & append-only ROI ledger.

Formula:
  IET = 1.0 * fresh_in + 0.1 * cache_read + 1.25 * cache_write + 5.0 * out_incl_thinking

If an active conversation transcript.jsonl with real token-usage fields is found,
it reads delta usage from there (`meter_source = "transcript"`). Otherwise it uses
a deterministic conservative estimator (`chars/4` for read/written files plus a
`3x` thinking multiplier on written/assistant output, weighted by `5.0x` IET) and
tags records with `meter_source = "fallback_conservative"`.
"""
from __future__ import annotations

import argparse
import glob
import json
import os
import pathlib
import sys
import time
from typing import Any, Dict, List, Optional, Tuple

WEIGHT_FRESH_IN = 1.0
WEIGHT_CACHE_READ = 0.1
WEIGHT_CACHE_WRITE = 1.25
WEIGHT_OUT = 5.0
FALLBACK_THINKING_MULT = 3.0
DEFAULT_TURN_OVERHEAD_FRESH = 600
DEFAULT_TURN_OVERHEAD_CACHE_READ = 12000
DEFAULT_TURN_OVERHEAD_OUT = 350

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
STATE_PATH = REPO_ROOT / "bench" / "part1c_meter_state.json"
LEDGER_PATH = REPO_ROOT / "bench" / "part1c_roi_ledger.jsonl"
BRAIN_GLOB = "/home/antigravity/.gemini/jetski/brain/**/transcript.jsonl"


def calc_iet(fresh_in: float, cache_read: float, cache_write: float, out_tokens: float) -> float:
    return (
        WEIGHT_FRESH_IN * fresh_in
        + WEIGHT_CACHE_READ * cache_read
        + WEIGHT_CACHE_WRITE * cache_write
        + WEIGHT_OUT * out_tokens
    )


def find_transcript(explicit: Optional[str] = None) -> Optional[pathlib.Path]:
    if explicit:
        p = pathlib.Path(explicit)
        return p if p.exists() else None
    matches = sorted(glob.glob(BRAIN_GLOB, recursive=True), key=lambda x: os.path.getmtime(x), reverse=True)
    return pathlib.Path(matches[0]) if matches else None


def read_transcript_usage(path: pathlib.Path) -> Optional[Dict[str, float]]:
    """Return cumulative usage totals from transcript.jsonl if usage fields exist."""
    totals = {"fresh_in": 0.0, "cache_read": 0.0, "cache_write": 0.0, "out": 0.0, "turns": 0.0}
    found = False
    try:
        for line in path.read_text(encoding="utf-8", errors="ignore").splitlines():
            if not line.strip():
                continue
            obj = json.loads(line)
            usage = obj.get("usage")
            if isinstance(usage, dict):
                fi = float(usage.get("input_tokens", usage.get("fresh_input_tokens", 0)) or 0)
                cr = float(usage.get("cache_read_input_tokens", usage.get("cache_read", 0)) or 0)
                cw = float(usage.get("cache_creation_input_tokens", usage.get("cache_write", 0)) or 0)
                ot = float(usage.get("output_tokens", usage.get("out_tokens", 0)) or 0)
                if fi or cr or cw or ot:
                    totals["fresh_in"] += fi
                    totals["cache_read"] += cr
                    totals["cache_write"] += cw
                    totals["out"] += ot
                    totals["turns"] += 1
                    found = True
    except Exception:
        return None
    return totals if found else None


def file_tokens(paths: List[str]) -> int:
    total_chars = 0
    for raw in paths:
        p = pathlib.Path(raw)
        if not p.is_absolute():
            p = REPO_ROOT / p
        if p.exists() and p.is_file():
            try:
                total_chars += p.stat().st_size
            except OSError:
                pass
    return total_chars // 4


def load_state() -> Dict[str, Any]:
    if STATE_PATH.exists():
        return json.loads(STATE_PATH.read_text(encoding="utf-8"))
    return {"tasks": {}}


def save_state(state: Dict[str, Any]) -> None:
    STATE_PATH.parent.mkdir(parents=True, exist_ok=True)
    tmp = STATE_PATH.with_suffix(".json.tmp")
    tmp.write_text(json.dumps(state, indent=2) + "\n", encoding="utf-8")
    os.replace(tmp, STATE_PATH)


def append_ledger(entry: Dict[str, Any]) -> None:
    LEDGER_PATH.parent.mkdir(parents=True, exist_ok=True)
    entry = dict(entry)
    entry.setdefault("ts_utc", time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()))
    with LEDGER_PATH.open("a", encoding="utf-8") as fh:
        fh.write(json.dumps(entry, sort_keys=False) + "\n")


def cmd_source(args: argparse.Namespace) -> int:
    tp = find_transcript(args.transcript)
    if tp and read_transcript_usage(tp):
        print(f"transcript:{tp}")
    else:
        print("fallback_conservative")
    return 0


def cmd_start(args: argparse.Namespace) -> int:
    state = load_state()
    tp = find_transcript(args.transcript)
    t_usage = read_transcript_usage(tp) if tp else None
    source = "transcript" if t_usage is not None else "fallback_conservative"
    state["tasks"][args.task] = {
        "task": args.task,
        "started_at": time.time(),
        "cap_iet": float(args.cap_iet),
        "max_turns": int(args.max_turns),
        "max_wall_min": float(args.max_wall_min),
        "meter_source": source,
        "transcript_path": str(tp) if tp else "",
        "start_usage": t_usage,
        "fresh_in": 0.0,
        "cache_read": 0.0,
        "cache_write": 0.0,
        "out": 0.0,
        "turns": 0,
        "spent_iet": 0.0,
        "steps": [],
    }
    save_state(state)
    print(json.dumps({"task": args.task, "cap_iet": args.cap_iet, "meter_source": source}))
    return 0


def _current_metrics(task: Dict[str, Any]) -> Tuple[float, int, float, str]:
    wall_min = (time.time() - float(task["started_at"])) / 60.0
    tp_raw = task.get("transcript_path") or ""
    if task.get("meter_source") == "transcript" and tp_raw and task.get("start_usage"):
        cur = read_transcript_usage(pathlib.Path(tp_raw))
        su = task["start_usage"]
        if cur:
            fi = max(0.0, cur["fresh_in"] - su["fresh_in"])
            cr = max(0.0, cur["cache_read"] - su["cache_read"])
            cw = max(0.0, cur["cache_write"] - su["cache_write"])
            ot = max(0.0, cur["out"] - su["out"])
            turns = max(int(task["turns"]), int(cur["turns"] - su["turns"]))
            return calc_iet(fi, cr, cw, ot), turns, wall_min, "transcript"
    return float(task["spent_iet"]), int(task["turns"]), wall_min, "fallback_conservative"


def cmd_log_step(args: argparse.Namespace) -> int:
    state = load_state()
    if args.task not in state["tasks"]:
        print(f"ERROR: unknown task {args.task}", file=sys.stderr)
        return 1
    task = state["tasks"][args.task]
    turns = int(args.turns)
    fi = float(args.fresh_in)
    cr = float(args.cache_read)
    cw = float(args.cache_write)
    ot = float(args.out)

    # Add deterministic file-size estimates in fallback mode
    if args.files_read:
        fr_tok = file_tokens(args.files_read)
        if args.cached_read:
            cr += fr_tok
        else:
            fi += fr_tok
    if args.files_written:
        fw_tok = file_tokens(args.files_written)
        ot += fw_tok * FALLBACK_THINKING_MULT
    if fi == 0 and cr == 0 and cw == 0 and ot == 0 and turns > 0:
        fi += turns * DEFAULT_TURN_OVERHEAD_FRESH
        cr += turns * DEFAULT_TURN_OVERHEAD_CACHE_READ
        ot += turns * DEFAULT_TURN_OVERHEAD_OUT
    elif turns > 0:
        # Always include minimal turn framing overhead in conservative mode
        fi += turns * (DEFAULT_TURN_OVERHEAD_FRESH * 0.5)
        cr += turns * (DEFAULT_TURN_OVERHEAD_CACHE_READ * 0.5)

    step_iet = calc_iet(fi, cr, cw, ot)
    task["fresh_in"] += fi
    task["cache_read"] += cr
    task["cache_write"] += cw
    task["out"] += ot
    task["turns"] += turns
    task["spent_iet"] = calc_iet(task["fresh_in"], task["cache_read"], task["cache_write"], task["out"])
    task["steps"].append({
        "ts": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "note": args.note or "",
        "turns": turns,
        "step_iet": round(step_iet, 1),
        "cum_iet": round(task["spent_iet"], 1),
    })
    save_state(state)
    return _print_check(task)


def _print_check(task: Dict[str, Any]) -> int:
    spent, turns, wall_min, src = _current_metrics(task)
    cap = float(task["cap_iet"])
    pct = (spent / cap * 100.0) if cap > 0 else 999.0
    reasons = []
    if spent > cap:
        reasons.append(f"iet {spent:.0f} > cap {cap:.0f}")
    if turns > int(task["max_turns"]):
        reasons.append(f"turns {turns} > max {task['max_turns']}")
    if wall_min > float(task["max_wall_min"]):
        reasons.append(f"wall_min {wall_min:.1f} > max {task['max_wall_min']:.1f}")
    status = "OVERBUDGET" if reasons else "OK"
    print(json.dumps({
        "task": task["task"],
        "status": status,
        "spent_iet": round(spent, 1),
        "cap_iet": round(cap, 1),
        "pct_used": round(pct, 1),
        "turns": turns,
        "max_turns": task["max_turns"],
        "wall_min": round(wall_min, 2),
        "meter_source": src,
        "reasons": reasons,
    }))
    return 2 if reasons else 0


def cmd_check(args: argparse.Namespace) -> int:
    state = load_state()
    if args.task not in state["tasks"]:
        print(f"ERROR: unknown task {args.task}", file=sys.stderr)
        return 1
    return _print_check(state["tasks"][args.task])


def cmd_ledger_append(args: argparse.Namespace) -> int:
    obj = json.loads(args.json)
    append_ledger(obj)
    print(json.dumps({"appended": True, "ledger": str(LEDGER_PATH)}))
    return 0


def main() -> int:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)

    p_src = sub.add_parser("source")
    p_src.add_argument("--transcript", default=None)
    p_src.set_defaults(func=cmd_source)

    p_start = sub.add_parser("start")
    p_start.add_argument("--task", required=True)
    p_start.add_argument("--cap-iet", type=float, required=True)
    p_start.add_argument("--max-turns", type=int, default=25)
    p_start.add_argument("--max-wall-min", type=float, default=45.0)
    p_start.add_argument("--transcript", default=None)
    p_start.set_defaults(func=cmd_start)

    p_log = sub.add_parser("log-step")
    p_log.add_argument("--task", required=True)
    p_log.add_argument("--turns", type=int, default=1)
    p_log.add_argument("--fresh-in", type=float, default=0.0)
    p_log.add_argument("--cache-read", type=float, default=0.0)
    p_log.add_argument("--cache-write", type=float, default=0.0)
    p_log.add_argument("--out", type=float, default=0.0)
    p_log.add_argument("--files-read", nargs="*", default=[])
    p_log.add_argument("--cached-read", action="store_true")
    p_log.add_argument("--files-written", nargs="*", default=[])
    p_log.add_argument("--note", default="")
    p_log.set_defaults(func=cmd_log_step)

    p_chk = sub.add_parser("check")
    p_chk.add_argument("--task", required=True)
    p_chk.set_defaults(func=cmd_check)

    p_led = sub.add_parser("ledger-append")
    p_led.add_argument("--json", required=True)
    p_led.set_defaults(func=cmd_ledger_append)

    args = ap.parse_args()
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main())
