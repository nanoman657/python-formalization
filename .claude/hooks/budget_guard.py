#!/usr/bin/env python3
"""Budget guard: a spending cap for one Claude Code session.

Runs as a hook (see .claude/settings.json):
  SessionStart      tells the agent its budget.
  PostToolUse       after each tool call, estimates the session's spend from its transcript.
                    At each warning fraction it tells the agent to wrap up; at the limit it
                    stops the agent ("continue": false). The session then waits for a person.
  UserPromptSubmit  a person raises the limit by typing a line such as "budget 40" (new
                    limit in USD) or "budget +10" (add to it), then the agent can go on.

Settings come from .claude/budget.json: {"limit_usd": 25, "warn_at": [0.8, 0.9]}.
State per session is kept in ~/.claude/budget-guard/<session_id>.json, outside the repository.

The spend is an estimate: transcript tokens times list prices. On this project's sessions it
came within a few percent of the platform's figure. Any error makes the hook do nothing
(the error goes to ~/.claude/budget-guard/errors.log), so a broken guard never blocks work.

`budget_guard.py --report` prints the estimate for the newest session on this machine.
"""
import glob
import json
import os
import re
import sys
import time
import traceback

# USD per million tokens. A cache write costs 1.25x the input price (5-minute cache) or 2x
# (1-hour cache). "long" applies when the whole prompt is above "above" tokens.
PRICES = {
    "claude-opus-5-5": {"in": 4.00, "out": 20.00, "read": 0.20},
    "claude-sonnet-5-5": {"in": 2.00, "out": 10.00, "read": 0.10},
    "claude-haiku-5-5": {"in": 0.10, "out": 0.50, "read": 0.01,
                         "above": 100_000, "long": {"in": 0.50, "out": 2.50, "read": 0.05}},
    "claude-fable-5-2": {"in": 8.00, "out": 40.00, "read": 0.40},
}
UNKNOWN = PRICES["claude-fable-5-2"]  # a model not listed is priced high, never low

STATE_DIR = os.path.expanduser("~/.claude/budget-guard")
DEFAULTS = {"limit_usd": 25.0, "warn_at": [0.8, 0.9]}
RAISE = re.compile(r"(?im)^\s*budget\s*[:=]?\s*(\+)?\s*\$?(\d+(?:\.\d+)?)\s*$")


def price(model, prompt_tokens):
    p = PRICES.get(model)
    if p is None:
        for name, q in PRICES.items():  # dated or suffixed IDs
            if model and model.startswith(name):
                p = q
                break
    p = p or UNKNOWN
    if "long" in p and prompt_tokens > p["above"]:
        return p["long"]
    return p


def message_cost(model, u):
    inp = u.get("input_tokens") or 0
    read = u.get("cache_read_input_tokens") or 0
    write = u.get("cache_creation_input_tokens") or 0
    w1h = (u.get("cache_creation") or {}).get("ephemeral_1h_input_tokens") or 0
    w5m = max(write - w1h, 0)
    p = price(model, inp + read + write)
    return (inp * p["in"] + (u.get("output_tokens") or 0) * p["out"] + read * p["read"]
            + w5m * p["in"] * 1.25 + w1h * p["in"] * 2) / 1e6


def session_files(transcript_path, session_id):
    """The main transcript and every subagent transcript of the session."""
    d = os.path.dirname(transcript_path)
    for _ in range(4):
        main = os.path.join(d, session_id + ".jsonl")
        if os.path.exists(main):
            return [main] + glob.glob(os.path.join(d, session_id, "**", "*.jsonl"), recursive=True)
        d = os.path.dirname(d)
    return [transcript_path]


def spend(files):
    best = {}  # message id -> (model, usage) with the largest output count seen
    for path in files:
        try:
            fh = open(path, encoding="utf-8", errors="replace")
        except OSError:
            continue
        with fh:
            for line in fh:
                if '"usage"' not in line:
                    continue
                try:
                    d = json.loads(line)
                except ValueError:
                    continue
                m = d.get("message") or {}
                u, mid = m.get("usage"), m.get("id")
                if d.get("type") != "assistant" or not u or not mid:
                    continue
                old = best.get(mid)
                if old is None or (u.get("output_tokens") or 0) >= (old[1].get("output_tokens") or 0):
                    best[mid] = (m.get("model"), u)
    return sum(message_cost(model, u) for model, u in best.values())


def load_config(project_dir):
    cfg = dict(DEFAULTS)
    try:
        with open(os.path.join(project_dir, ".claude", "budget.json"), encoding="utf-8") as fh:
            cfg.update(json.load(fh))
    except (OSError, ValueError):
        pass
    return cfg


def state_path(session_id):
    return os.path.join(STATE_DIR, re.sub(r"[^A-Za-z0-9_.-]", "_", session_id) + ".json")


def load_state(session_id):
    try:
        with open(state_path(session_id), encoding="utf-8") as fh:
            return json.load(fh)
    except (OSError, ValueError):
        return {}


def save_state(session_id, st):
    os.makedirs(STATE_DIR, exist_ok=True)
    tmp = state_path(session_id) + ".tmp"
    with open(tmp, "w", encoding="utf-8") as fh:
        json.dump(st, fh)
    os.replace(tmp, state_path(session_id))


def emit(obj):
    json.dump(obj, sys.stdout)
    sys.stdout.write("\n")


def context(event, text):
    emit({"hookSpecificOutput": {"hookEventName": event, "additionalContext": text}})


def handle(ev):
    event = ev.get("hook_event_name", "")
    sid = ev.get("session_id") or "unknown"
    project = os.environ.get("CLAUDE_PROJECT_DIR") or ev.get("cwd") or os.getcwd()
    cfg = load_config(project)
    st = load_state(sid)
    limit = float(st.get("limit_usd") or cfg["limit_usd"])
    warn_at = sorted(float(x) for x in cfg.get("warn_at", []))
    tp = ev.get("transcript_path")
    cost = spend(session_files(tp, sid)) if tp else 0.0

    if event == "UserPromptSubmit":
        m = None
        for m in RAISE.finditer(ev.get("prompt") or ""):
            pass
        if m:
            amount = float(m.group(2))
            limit = limit + amount if m.group(1) else amount
            st["limit_usd"] = limit
            # Warnings already passed under the new limit stay quiet; the rest fire again later.
            st["warned"] = [w for w in st.get("warned", []) if cost >= w * limit]
            save_state(sid, st)
            context(event, f"Budget guard: the person set this session's budget to ${limit:.2f}. "
                           f"Estimated spend so far: ${cost:.2f}.")
        elif cost >= limit:
            context(event, f"Budget guard: estimated spend ${cost:.2f} has reached the ${limit:.2f} "
                           "budget. Any tool call will stop the session again. Answer without "
                           "tools, or the person can raise the budget with a line such as "
                           f"'budget {max(limit * 1.5, limit + 1):.0f}'.")
        return

    if event == "SessionStart":
        context(event, f"Budget guard: this session has a budget of ${limit:.2f} (estimated "
                       f"spend so far ${cost:.2f}). You will get a note at "
                       + ", ".join(f"{w:.0%}" for w in warn_at)
                       + " of it; at 100% the session stops until the person raises the budget. "
                       "Run .claude/bin/budget to check the spend.")
        return

    if event == "PostToolUse":
        if cost >= limit:
            msg = (f"Budget guard: estimated spend ${cost:.2f} reached this session's "
                   f"${limit:.2f} budget, so the session stopped. To continue, send a message "
                   f"with a line such as 'budget {max(limit * 1.5, limit + 1):.0f}'.")
            emit({"continue": False, "stopReason": msg, "systemMessage": msg})
            return
        warned = set(st.get("warned", []))
        due = [w for w in warn_at if cost >= w * limit and w not in warned]
        if due:
            st["warned"] = sorted(warned | set(due))
            save_state(sid, st)
            context(event, f"Budget guard: estimated spend is ${cost:.2f}, {cost / limit:.0%} of "
                           f"this session's ${limit:.2f} budget. Finish the step you are on, then "
                           "commit and push your work and bring your report up to date. The "
                           f"session stops at ${limit:.2f}.")


def report():
    files = [p for p in glob.glob(os.path.expanduser("~/.claude/projects/*/*.jsonl"))]
    if not files:
        print("no session transcript found")
        return
    main = max(files, key=os.path.getmtime)
    sid = os.path.basename(main)[:-len(".jsonl")]
    project = os.environ.get("CLAUDE_PROJECT_DIR") or os.getcwd()
    limit = float(load_state(sid).get("limit_usd") or load_config(project)["limit_usd"])
    cost = spend(session_files(main, sid))
    print(f"estimated spend ${cost:.2f} of ${limit:.2f} budget ({cost / limit:.0%}), session {sid}")


def main():
    if "--report" in sys.argv[1:]:
        report()
        return
    try:
        handle(json.load(sys.stdin))
    except Exception:
        try:
            os.makedirs(STATE_DIR, exist_ok=True)
            with open(os.path.join(STATE_DIR, "errors.log"), "a", encoding="utf-8") as fh:
                fh.write(time.strftime("%Y-%m-%dT%H:%M:%SZ ", time.gmtime()) + traceback.format_exc())
        except OSError:
            pass


if __name__ == "__main__":
    main()
