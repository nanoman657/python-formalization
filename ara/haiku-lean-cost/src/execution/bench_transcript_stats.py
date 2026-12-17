# Grounding: transcribed
#!/usr/bin/env python3
"""Summarize a subagent transcript: model, tokens, tool counts, lean/lake use, timing.
usage: transcript_stats.py FILE.jsonl
Prints a compact summary only (never the content)."""
import json, re, sys, collections

p = sys.argv[1]
tools = collections.Counter()
bash_kinds = collections.Counter()
models = collections.Counter()
usage = collections.Counter()
ts = []
turns = 0
seen_ids = set()
seen_tool = set()
results_err = 0
lake_calls = []   # (timestamp, command prefix)
goal_calls = 0
server_calls = 0
trace_state_edits = 0
for line in open(p):
    try:
        d = json.loads(line)
    except Exception:
        continue
    t = d.get("timestamp")
    if t:
        ts.append(t)
    m = d.get("message")
    if d.get("type") == "assistant" and isinstance(m, dict):
        mid = m.get("id")
        if mid not in seen_ids:
            seen_ids.add(mid)
            turns += 1
            models[m.get("model", "?")] += 1
            u = m.get("usage") or {}
            for k in ("input_tokens", "output_tokens", "cache_read_input_tokens", "cache_creation_input_tokens"):
                usage[k] += u.get(k, 0) or 0
        for c in m.get("content", []) if isinstance(m.get("content"), list) else []:
            if c.get("type") == "tool_use" and c.get("id") not in seen_tool:
                seen_tool.add(c.get("id"))
                name = c.get("name")
                tools[name] += 1
                inp = c.get("input", {})
                if name in ("Bash", "bash"):
                    cmd = inp.get("command", "")
                    if re.search(r"lean_goal\.py", cmd):
                        bash_kinds["lean_goal.py"] += 1
                    if re.search(r"lean_server\.py", cmd):
                        bash_kinds["lean_server.py"] += 1
                    if re.search(r"\blake build\b", cmd):
                        bash_kinds["lake build"] += 1
                    if re.search(r"lake env lean", cmd):
                        bash_kinds["lake env lean"] += 1
                    if re.search(r"difftest/\w+_diff\.py", cmd):
                        bash_kinds["difftest"] += 1
                    if re.search(r"Audit\.lean", cmd):
                        bash_kinds["audit"] += 1
                if name in ("Write", "Edit"):
                    s = json.dumps(inp)
                    if "trace_state" in s:
                        trace_state_edits += 1
print("model(s):", dict(models))
print("assistant turns:", turns)
print("tokens:", dict(usage), " total_out+in+cc:", usage["input_tokens"] + usage["output_tokens"] + usage["cache_creation_input_tokens"], " cache_read:", usage["cache_read_input_tokens"])
print("tools:", dict(tools.most_common()))
print("bash kinds:", dict(bash_kinds))
print("edits mentioning trace_state:", trace_state_edits)
if ts:
    print("first", min(ts), "last", max(ts))
