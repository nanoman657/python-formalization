# Grounding: transcribed
#!/usr/bin/env python3
import json, re, collections, datetime as dt
D="/root/.claude/projects/-home-user-python-formalization/<session-uuid>/subagents/agent-%s.jsonl"
runs={"r3 with":"a8845a57d26c03deb","r4 with":"accccde2e4623c997","r6 with":"ad75c6e49a206b7ae",
      "r1 without":"aae7bbcc84b1efd35","r5 without":"adbcf5eedb3c52874","r2 without":"adbc4a952ae8ad3af"}
def ts(s): return dt.datetime.fromisoformat(s.replace("Z","+00:00")).timestamp()
def kind(name, inp):
    if name in ("Read",): return "read-file"
    if name in ("Write","Edit"): return "edit"
    if name in ("Grep","Glob"): return "search"
    if name in ("Bash","bash"):
        c=inp.get("command","")
        if "lean_server.py" in c: return "lean_server"
        if "lean_goal.py" in c: return "lean_goal"
        if re.search(r"lake build",c): return "lake-build"
        if re.search(r"lake env lean|\blean\b",c): return "lean-compile"
        if re.search(r"\b(grep|rg|find|ls)\b",c): return "search"
        if re.search(r"\b(cat|sed|head|tail|wc)\b",c): return "read-file"
        if "python" in c: return "python"
        return "bash-other"
    return name
def textof(c):
    if isinstance(c,str): return c
    if isinstance(c,list): return "".join(b.get("text","") for b in c if isinstance(b,dict))
    return ""
for name,aid in runs.items():
    uses={}; res_bytes=collections.Counter(); res_n=collections.Counter(); lat=collections.defaultdict(list)
    think=text=tuin=0; written=0; errs=collections.Counter(); first_reuse=None; n_asst=0
    seen_tool=set()
    for l in open(D%aid):
        try:d=json.loads(l)
        except: continue
        m=d.get("message"); t=d.get("timestamp")
        if not isinstance(m,dict): continue
        c=m.get("content")
        if d.get("type")=="assistant" and isinstance(c,list):
            for b in c:
                bt=b.get("type")
                if bt=="thinking": think+=len(b.get("thinking","") or "")
                elif bt=="text": text+=len(b.get("text",""))
                elif bt=="tool_use" and b["id"] not in seen_tool:
                    seen_tool.add(b["id"]); inp=b.get("input",{}); k=kind(b["name"],inp)
                    uses[b["id"]]=(k,t); tuin+=len(json.dumps(inp))
                    if b["name"]=="Write": written+=len(inp.get("content",""))
                    if b["name"]=="Edit": written+=len(inp.get("new_string",""))
                    if first_reuse is None and re.search(r"powSpec|FloatPow|floatPowCore_eq",json.dumps(inp)): first_reuse=len(seen_tool)
        elif d.get("type")=="user" and isinstance(c,list):
            for b in c:
                if b.get("type")=="tool_result" and b.get("tool_use_id") in uses:
                    k,t0=uses[b["tool_use_id"]]; s=textof(b.get("content"))
                    res_bytes[k]+=len(s); res_n[k]+=1
                    if t and t0: lat[k].append(ts(t)-ts(t0))
                    if k in("lean-compile","lean_server","lake-build"):
                        for e in re.findall(r"error: ([^\n]{0,70})",s):
                            e=re.sub(r"[`'][^`']*[`']","_",e); e=re.sub(r"\d+","N",e); errs[e[:48]]+=1
    tot=sum(res_bytes.values())
    print(f"== {name}: tool-result bytes {tot/1e3:.0f}k; assistant chars: thinking {think/1e3:.0f}k text {text/1e3:.0f}k tool-input {tuin/1e3:.0f}k; code written via Edit/Write {written/1e3:.0f}k chars; first call mentioning FloatPow/powSpec = tool #{first_reuse}")
    for k,v in res_bytes.most_common(6):
        L=lat[k]; mean=sum(L)/len(L) if L else 0
        print(f"   {k:13s} calls={res_n[k]:3d} result_bytes={v/1e3:6.0f}k  mean_runtime={mean:6.1f}s  total_runtime={sum(L)/60:5.1f}min")
    print("   top error kinds:",errs.most_common(5))
