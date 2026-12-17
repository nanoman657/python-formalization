# Grounding: transcribed
"""Estimate a Claude Code session's API cost from its local transcripts.

Reads every *.jsonl under ~/.claude/projects (subagent transcripts included), counts each
assistant message once by message id (Claude Code writes one line per content block, all
with the same usage), and prices tokens per model. Prices: $ per million tokens, Claude API
list prices as of 2026-11; check them before relying on the totals. Cache writes cost 1.25x
input for the 5-minute cache and 2x input for the 1-hour cache.

Not counted: requests that leave no transcript line, such as a /goal stop-hook evaluator.
"""
import collections
import glob
import json
import os
import sys

PRICE = {  # model: (input, output, cache read)
    "claude-opus-5-5": (4.00, 20.00, 0.20),
    "claude-sonnet-5-5": (2.00, 10.00, 0.10),
}
root = sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser("~/.claude/projects")
seen = set()
tokens = collections.defaultdict(collections.Counter)
for path in glob.glob(os.path.join(root, "**", "*.jsonl"), recursive=True):
    with open(path, encoding="utf-8") as fh:
        for line in fh:
            try:
                d = json.loads(line)
            except ValueError:
                continue
            m = d.get("message") or {}
            u, mid = m.get("usage"), m.get("id")
            if d.get("type") != "assistant" or not u or not mid or mid in seen:
                continue
            seen.add(mid)
            w1h = (u.get("cache_creation") or {}).get("ephemeral_1h_input_tokens", 0)
            tokens[m.get("model")].update(
                messages=1,
                input=u.get("input_tokens", 0),
                output=u.get("output_tokens", 0),
                cache_read=u.get("cache_read_input_tokens", 0),
                cache_write_1h=w1h,
                cache_write_5m=u.get("cache_creation_input_tokens", 0) - w1h,
            )
total = 0.0
for model, t in sorted(tokens.items(), key=lambda kv: str(kv[0])):
    p = PRICE.get(model)
    if p is None:
        print(f"{model}: {dict(t)}  cost=unpriced")
        continue
    cost = (t["input"] * p[0] + t["output"] * p[1] + t["cache_read"] * p[2]
            + t["cache_write_5m"] * p[0] * 1.25 + t["cache_write_1h"] * p[0] * 2) / 1e6
    total += cost
    print(f"{model}: {dict(t)}  cost=${cost:.2f}")
print(f"TOTAL_PRICED_USD={total:.2f}")
