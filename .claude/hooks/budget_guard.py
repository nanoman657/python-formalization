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
An optional "resets": [{"at": "2026-12-06T08:00:00Z", "limit_usd": 20}] starts a new budget
period at each time given: from then on only spending after that time counts, against the new
limit, and a raise typed earlier no longer applies. A session that is still working at that
time just goes on; one that already stopped waits for a message, as before.
State per session is kept in ~/.claude/budget-guard/<session_id>.json, outside the repository.

The spend is an estimate: transcript tokens times list prices. On this project's sessions it
came within a few percent of the platform's figure. Any error makes the hook do nothing
(the error goes to ~/.claude/budget-guard/errors.log), so a broken guard never blocks work.

`budget_guard.py --report` prints the estimate for the newest session on this machine.
"""
import datetime
import glob
import json
import math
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


def epoch(text):
    """Seconds since 1970 for an ISO-8601 time such as 2026-12-06T08:00:00Z."""
    t = datetime.datetime.fromisoformat(text.strip().replace("Z", "+00:00"))
    if t.tzinfo is None:
        t = t.replace(tzinfo=datetime.timezone.utc)
    return t.timestamp()


def period(cfg, now):
    """The budget period at time now: (name, start or None, limit). Later resets win."""
    name, start, limit = "start", None, float(cfg["limit_usd"])
    for r in sorted(cfg.get("resets") or [], key=lambda r: epoch(r["at"])):
        t = epoch(r["at"])
        if now >= t:
            name, start, limit = r["at"], t, float(r["limit_usd"])
    return name, start, limit


def spend(files, since=None):
    """Estimated USD spent, counting only messages written at or after since (epoch seconds)."""
    best = {}  # message id -> (model, usage, time) with the largest output count seen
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
                    best[mid] = (m.get("model"), u, d.get("timestamp"))
    total = 0.0
    for model, u, ts in best.values():
        if since is not None and ts:
            try:
                if epoch(ts) < since:
                    continue
            except ValueError:
                pass  # an unreadable time counts, so the estimate errs high
        total += message_cost(model, u)
    return total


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


def suggest(limit, cost):
    """A raised limit worth typing: half as much again, and at least $1 above the spend."""
    return math.ceil(max(limit * 1.5, cost + 1))


def upcoming(cfg, now):
    """Sentences on the resets still ahead, for the agent."""
    out = []
    for r in sorted(cfg.get("resets") or [], key=lambda r: epoch(r["at"])):
        if epoch(r["at"]) > now:
            out.append(f" At {r['at']} the budget resets: spending from then on counts against "
                       f"a new ${float(r['limit_usd']):.2f} budget.")
    return "".join(out)


def handle(ev):
    event = ev.get("hook_event_name", "")
    sid = ev.get("session_id") or "unknown"
    project = os.environ.get("CLAUDE_PROJECT_DIR") or ev.get("cwd") or os.getcwd()
    cfg = load_config(project)
    now = time.time()
    pname, pstart, limit = period(cfg, now)
    st = load_state(sid)
    new_period = st.get("period", "start") != pname
    if new_period:
        st = {}  # a raise or warning from an earlier period no longer applies
    st["period"] = pname
    limit = float(st.get("limit_usd") or limit)
    warn_at = sorted(float(x) for x in cfg.get("warn_at", []))
    tp = ev.get("transcript_path")
    cost = spend(session_files(tp, sid), pstart) if tp else 0.0
    since = f" since the reset at {pname}" if pstart is not None else ""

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
                           f"Estimated spend{since}: ${cost:.2f}." + upcoming(cfg, now))
        elif cost >= limit:
            context(event, f"Budget guard: estimated spend{since} (${cost:.2f}) has reached the ${limit:.2f} "
                           "budget. Any tool call will stop the session again. Answer without "
                           "tools, or the person can raise the budget with a line such as "
                           f"'budget {suggest(limit, cost)}'.")
        return

    if event == "SessionStart":
        if new_period:
            save_state(sid, st)
        context(event, f"Budget guard: this session has a budget of ${limit:.2f} (estimated "
                       f"spend{since} ${cost:.2f}). You will get a note at "
                       + ", ".join(f"{w:.0%}" for w in warn_at)
                       + " of it; at 100% the session stops until the person raises the budget."
                       + upcoming(cfg, now) + " Run .claude/bin/budget to check the spend.")
        return

    if event == "PostToolUse":
        if cost >= limit:
            msg = (f"Budget guard: estimated spend{since} (${cost:.2f}) reached this session's "
                   f"${limit:.2f} budget, so the session stopped. To continue, send a message "
                   f"with a line such as 'budget {suggest(limit, cost)}'.")
            emit({"continue": False, "stopReason": msg, "systemMessage": msg})
            return
        warned = set(st.get("warned", []))
        due = [w for w in warn_at if cost >= w * limit and w not in warned]
        if due:
            st["warned"] = sorted(warned | set(due))
            save_state(sid, st)
            context(event, f"Budget guard: estimated spend{since} is ${cost:.2f}, {cost / limit:.0%} "
                           f"of this session's ${limit:.2f} budget. Finish the step you are on, then "
                           "commit and push your work and bring your report up to date. The "
                           f"session stops at ${limit:.2f}." + upcoming(cfg, now))
        elif new_period:
            save_state(sid, st)
            context(event, f"Budget guard: the budget reset at {pname}. Estimated spend since then: "
                           f"${cost:.2f} of a new ${limit:.2f} budget. Carry on with your work."
                           + upcoming(cfg, now))


def report():
    files = [p for p in glob.glob(os.path.expanduser("~/.claude/projects/*/*.jsonl"))]
    if not files:
        print("no session transcript found")
        return
    main = max(files, key=os.path.getmtime)
    sid = os.path.basename(main)[:-len(".jsonl")]
    project = os.environ.get("CLAUDE_PROJECT_DIR") or os.getcwd()
    cfg = load_config(project)
    now = time.time()
    pname, pstart, limit = period(cfg, now)
    st = load_state(sid)
    if st.get("period", "start") == pname:
        limit = float(st.get("limit_usd") or limit)
    cost = spend(session_files(main, sid), pstart)
    since = f" since the reset at {pname}" if pstart is not None else ""
    print(f"estimated spend{since} ${cost:.2f} of ${limit:.2f} budget ({cost / limit:.0%}), "
          f"session {sid}." + upcoming(cfg, now))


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
