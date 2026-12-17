# Grounding: transcribed
#!/usr/bin/env python3
"""Count tool invocations and paths touched in a subagent transcript."""
import json, re, sys, collections
p = sys.argv[1]; T = "$SCRATCH/bench4/t1"
runs = collections.Counter(); outside = []; seen = set(); ncalls = 0; timeline = []
for l in open(p):
    try: d = json.loads(l)
    except: continue
    m = d.get("message")
    if d.get("type") != "assistant" or not isinstance(m, dict): continue
    for b in m.get("content", []) if isinstance(m.get("content"), list) else []:
        if b.get("type") != "tool_use" or b["id"] in seen: continue
        seen.add(b["id"]); ncalls += 1; inp = b.get("input", {}); s = json.dumps(inp)
        cmd = inp.get("command", "") if b["name"] in ("Bash", "bash") else ""
        found = []
        for name in ("lean_reuse", "lean_find", "lean_try", "lean_goal"):
            n = len(re.findall(r"python3?\s+\S*%s\.py" % name, cmd))
            if n: runs[name + ".py"] += n; found.append(name)
        for sub in re.findall(r"python3?\s+\S*lean_server\.py\s+(\w+)", cmd):
            runs["lean_server " + sub] += 1; found.append("server-" + sub)
        if found: timeline.append((ncalls, ",".join(found)))
        for path in re.findall(r"/(?:tmp|home|root|etc|usr|opt)/[\w./\-]+", s):
            if path.startswith(T) or path.startswith("$SCRATCH/bench4/t1"): continue
            if re.match(r"/(opt/py315|root/\.elan|tmp/(tmp\w+|lean_server_\w+)\.?\w*)", path) or path.startswith("/root/.elan"): continue
            outside.append((ncalls, b["name"], path))
print("tool calls:", ncalls); print("goal-state/search tool invocations:", dict(runs))
print("first tool-script calls (call#, tool):", timeline[:12])
print("paths outside the tree:", sorted(set(x[2] for x in outside))[:15] or "none")
