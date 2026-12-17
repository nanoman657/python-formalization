# Grounding: transcribed
#!/usr/bin/env python3
import json
D = "/root/.claude/projects/-home-user-python-formalization/<session-uuid>/subagents/agent-%s.jsonl"
runs = {"r3 with":"a8845a57d26c03deb","r4 with":"accccde2e4623c997","r6 with":"ad75c6e49a206b7ae",
        "r1 without":"aae7bbcc84b1efd35","r5 without":"adbcf5eedb3c52874","r2 without":"adbc4a952ae8ad3af"}
K = ("input_tokens","output_tokens","cache_read_input_tokens","cache_creation_input_tokens")
for name,aid in runs.items():
    msgs, order, extra = {}, [], {}
    for line in open(D % aid):
        try: d = json.loads(line)
        except: continue
        m = d.get("message")
        if d.get("type") != "assistant" or not isinstance(m, dict): continue
        mid = m.get("id"); u = m.get("usage") or {}
        if mid not in msgs: order.append(mid); msgs[mid] = {k:0 for k in K}; extra[mid] = {}
        for k in K: msgs[mid][k] = max(msgs[mid][k], u.get(k,0) or 0)
        cc = u.get("cache_creation")
        if isinstance(cc, dict): extra[mid] = cc
    ctx = [msgs[i]["input_tokens"]+msgs[i]["cache_read_input_tokens"]+msgs[i]["cache_creation_input_tokens"] for i in order]
    drops = [(n+1, ctx[n-1], ctx[n]) for n in range(1,len(ctx)) if ctx[n] < 0.8*ctx[n-1]]
    peak = max(ctx)
    t5 = sum(extra[i].get("ephemeral_5m_input_tokens",0) for i in order)
    t1 = sum(extra[i].get("ephemeral_1h_input_tokens",0) for i in order)
    tot = {k: sum(msgs[i][k] for i in order) for k in K}
    w125 = tot["input_tokens"] + 1.25*tot["cache_creation_input_tokens"] + 0.1*tot["cache_read_input_tokens"] + 5*tot["output_tokens"]
    print(f"{name:11s} turns={len(order):3d} final_ctx={ctx[-1]:>8,} peak_ctx={peak:>8,} drops(turn,prev,new)={drops}  cache_create 5m/1h={t5:,}/{t1:,}  cost_units(1.25x write)={w125/1e6:.2f}M")
