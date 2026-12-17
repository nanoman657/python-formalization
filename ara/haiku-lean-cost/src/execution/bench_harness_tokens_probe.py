# Grounding: transcribed
#!/usr/bin/env python3
"""For each subagent transcript, compute candidate definitions of the harness's subagent_tokens."""
import json, sys
D = "/root/.claude/projects/-home-user-python-formalization/<session-uuid>/subagents/agent-%s.jsonl"
runs = {  # name: (agent id, harness figure)
 "r3 with":   ("a8845a57d26c03deb", 335680),
 "r4 with":   ("accccde2e4623c997", 365412),
 "r6 with":   ("ad75c6e49a206b7ae", 363487),
 "r1 without":("aae7bbcc84b1efd35", 113380),
 "r5 without":("adbcf5eedb3c52874", 89103),
 "r2 without":("adbc4a952ae8ad3af", 171643),
}
K = ("input_tokens","output_tokens","cache_read_input_tokens","cache_creation_input_tokens")
for name,(aid,h) in runs.items():
    msgs = {}      # message id -> last usage seen (first and max both tracked)
    order = []
    for line in open(D % aid):
        try: d = json.loads(line)
        except: continue
        m = d.get("message")
        if d.get("type") != "assistant" or not isinstance(m, dict): continue
        mid = m.get("id"); u = m.get("usage") or {}
        if mid not in msgs: order.append(mid); msgs[mid] = {k:0 for k in K}
        for k in K:   # take max per field across the repeated blocks of one message
            msgs[mid][k] = max(msgs[mid][k], u.get(k,0) or 0)
    tot = {k: sum(msgs[i][k] for i in order) for k in K}
    last = msgs[order[-1]]
    ctx_last = last["input_tokens"]+last["cache_read_input_tokens"]+last["cache_creation_input_tokens"]
    cands = {
      "sum in+out":                    tot["input_tokens"]+tot["output_tokens"],
      "sum in+out+cache_create":       tot["input_tokens"]+tot["output_tokens"]+tot["cache_creation_input_tokens"],
      "sum out only":                  tot["output_tokens"],
      "sum out+cache_create":          tot["output_tokens"]+tot["cache_creation_input_tokens"],
      "last ctx (in+cr+cc)":           ctx_last,
      "last ctx + last out":           ctx_last+last["output_tokens"],
      "sum everything":                sum(tot.values()),
    }
    print(f"== {name}  harness={h:,}  turns={len(order)}  totals={tot}")
    for c,v in cands.items():
        print(f"   {c:28s} {v:>12,}   ratio to harness {v/h:6.2f}")
