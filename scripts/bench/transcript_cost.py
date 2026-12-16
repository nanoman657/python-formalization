#!/usr/bin/env python3
"""Cost and context accounting for Claude Code subagent transcripts (.jsonl).

    transcript_cost.py [options] [ARM:]TRANSCRIPT.jsonl ...

Each argument is a transcript, optionally prefixed with an arm label
(`with:run3.jsonl`, `without:run1.jsonl`). Runs that share a label are averaged.
Only counts and sizes are printed, never transcript content.

What it reports per run:
  * token totals, de-duplicated by message id (a transcript holds one record per
    content block, and every block of a message repeats the same usage);
  * the figure the harness calls `subagent_tokens`: the context size on the last
    assistant turn plus that turn's output tokens (NOT cumulative consumption);
  * auto-compactions (compact_boundary records) and the peak context;
  * a cost-weighted total in input-token units, from assumed price ratios;
  * how much of the output was reasoning the transcript does not store;
  * time spent inside tools, tool-call counts and the most common Lean errors.

`--simulate T1,T2,...` replays every run's context series under a fixed
compaction threshold (tokens, or `none`) to compare arms at equal compaction
points. The replay assumes the agent behaves identically after a compaction.
"""
import argparse
import collections
import datetime as dt
import json
import re
import sys

USAGE_FIELDS = ("input_tokens", "output_tokens", "cache_read_input_tokens",
                "cache_creation_input_tokens")


def parse_ts(s):
    return dt.datetime.fromisoformat(s.replace("Z", "+00:00")).timestamp()


def tool_kind(name, inp):
    if name == "Read":
        return "read-file"
    if name in ("Write", "Edit"):
        return "edit"
    if name in ("Grep", "Glob"):
        return "search"
    if name in ("Bash", "bash"):
        cmd = inp.get("command", "")
        # Count only runs of the tools, not commands that merely mention them (cat, ls).
        m = re.search(r"python3?\s+\S*lean_server\.py\s+(\w+)", cmd)
        if m:
            return "lean_server:" + m.group(1)
        if re.search(r"python3?\s+\S*lean_goal\.py", cmd):
            return "lean_goal"
        if re.search(r"\blake build\b", cmd):
            return "lake-build"
        if re.search(r"lake env lean|\blean\b", cmd):
            return "lean-compile"
        if re.search(r"\b(grep|rg|find|ls)\b", cmd):
            return "search"
        if re.search(r"\b(cat|sed|head|tail|wc)\b", cmd):
            return "read-file"
        if "python" in cmd:
            return "python"
        return "bash-other"
    return name


def result_text(content):
    if isinstance(content, str):
        return content
    if isinstance(content, list):
        return "".join(b.get("text", "") for b in content if isinstance(b, dict))
    return ""


def load(path):
    msgs, order = {}, []
    tool_uses, seen_tools = {}, set()
    kinds, runtime, errors = collections.Counter(), collections.defaultdict(float), collections.Counter()
    runs_of_tool = collections.Counter()  # invocations; one command may run a tool several times
    visible_chars = 0
    compactions = []
    for line in open(path):
        try:
            rec = json.loads(line)
        except ValueError:
            continue
        if rec.get("type") == "system" and rec.get("subtype") == "compact_boundary":
            md = rec.get("compactMetadata") or {}
            compactions.append({k: md.get(k) for k in ("trigger", "preTokens", "postTokens", "durationMs")})
            continue
        m = rec.get("message")
        if not isinstance(m, dict):
            continue
        content = m.get("content")
        stamp = rec.get("timestamp")
        if rec.get("type") == "assistant":
            mid = m.get("id")
            usage = m.get("usage") or {}
            if mid not in msgs:
                order.append(mid)
                msgs[mid] = dict.fromkeys(USAGE_FIELDS, 0)
            for f in USAGE_FIELDS:
                msgs[mid][f] = max(msgs[mid][f], usage.get(f, 0) or 0)
            for b in content if isinstance(content, list) else []:
                bt = b.get("type")
                if bt == "text":
                    visible_chars += len(b.get("text", ""))
                elif bt == "thinking":
                    visible_chars += len(b.get("thinking", "") or "")
                elif bt == "tool_use" and b["id"] not in seen_tools:
                    seen_tools.add(b["id"])
                    inp = b.get("input", {})
                    visible_chars += len(json.dumps(inp))
                    k = tool_kind(b["name"], inp)
                    kinds[k] += 1
                    cmd = inp.get("command", "") if b["name"] in ("Bash", "bash") else ""
                    for sub in re.findall(r"python3?\s+\S*lean_server\.py\s+(\w+)", cmd):
                        runs_of_tool["lean_server " + sub] += 1
                    runs_of_tool["lean_goal.py"] += len(re.findall(r"python3?\s+\S*lean_goal\.py", cmd))
                    if stamp:
                        tool_uses[b["id"]] = (k, parse_ts(stamp))
        elif rec.get("type") == "user" and isinstance(content, list):
            for b in content:
                if b.get("type") != "tool_result" or b.get("tool_use_id") not in tool_uses:
                    continue
                k, t0 = tool_uses[b["tool_use_id"]]
                if stamp:
                    runtime[k] += parse_ts(stamp) - t0
                if k in ("lean-compile", "lake-build") or k.startswith("lean_server"):
                    for e in re.findall(r"error: ([^\n]{0,70})", result_text(b.get("content"))):
                        e = re.sub(r"[`'][^`']*[`']", "_", e)
                        errors[re.sub(r"\d+", "N", e)[:48]] += 1
    turns = [msgs[i] for i in order]
    runs_of_tool = +runs_of_tool  # drop zero counts
    return {"turns": turns, "kinds": kinds, "tool_runs": runs_of_tool, "runtime": runtime, "errors": errors,
            "visible_chars": visible_chars, "compactions": compactions}


def context_series(turns):
    return [t["input_tokens"] + t["cache_read_input_tokens"] + t["cache_creation_input_tokens"]
            for t in turns]


def drops(ctx):
    """Turn indices where the context fell below 80% of the previous turn (a compaction)."""
    return [n for n in range(1, len(ctx)) if ctx[n] < 0.8 * ctx[n - 1]]


def cost_parts(turns, a):
    tot = {f: sum(t[f] for t in turns) for f in USAGE_FIELDS}
    return {"output": a.out_mult * tot["output_tokens"] / 1e6,
            "write": a.write_mult * tot["cache_creation_input_tokens"] / 1e6,
            "read": a.read_mult * tot["cache_read_input_tokens"] / 1e6,
            "input": a.in_mult * tot["input_tokens"] / 1e6}, tot


def uncompacted_series(ctx):
    """Add each compaction's removed context back onto later turns."""
    raw, added = list(ctx), 0
    d = set(drops(ctx))
    for n in range(len(ctx)):
        if n in d:
            added += ctx[n - 1] - ctx[n]
        raw[n] = ctx[n] + added
    return raw


def simulate(run, threshold, a):
    """Cost of a run if it had compacted at `threshold` context tokens."""
    turns, ctx = run["turns"], context_series(run["turns"])
    parts, _ = cost_parts(turns, a)
    d = drops(ctx)
    write = parts["write"] - (a.write_mult * a.post_context / 1e6) * len(d)  # own compaction rewrite
    base = parts["output"] + parts["input"] + write
    offset, reads, n_comp = 0, 0.0, 0
    for c in uncompacted_series(ctx):
        c2 = c - offset
        reads += a.read_mult * c2 / 1e6
        if threshold and c2 >= threshold:
            offset += c2 - a.post_context
            n_comp += 1
    return base + reads + n_comp * a.overhead, n_comp


def report(label, path, run, a):
    turns = run["turns"]
    ctx = context_series(turns)
    parts, tot = cost_parts(turns, a)
    last = turns[-1]
    harness = ctx[-1] + last["output_tokens"]
    out = tot["output_tokens"]
    hidden = 1 - (run["visible_chars"] / a.chars_per_token) / out if out else 0.0
    print(f"== {label}: {path}")
    print(f"   turns={len(turns)}  tokens={tot}")
    print(f"   harness subagent_tokens (last context + last output) = {harness:,}   peak context = {max(ctx):,}")
    comp = run["compactions"]
    print(f"   compactions: {len(comp)} {comp if comp else ''}  context drops at turns {drops(ctx)}")
    total = sum(parts.values())
    print(f"   cost units (M): output {parts['output']:.2f} + write {parts['write']:.2f} + read {parts['read']:.2f}"
          f" + input {parts['input']:.2f} = {total:.2f}")
    print(f"   output tokens that are not visible text or tool input (reasoning): about {hidden * 100:.0f}%")
    rt = sum(run["runtime"].values())
    print(f"   time inside tools: {rt / 60:.1f} min   calls: {dict(run['kinds'].most_common())}")
    if run["tool_runs"]:
        print(f"   goal-state tool invocations: {dict(run['tool_runs'])}")
    if run["errors"]:
        print(f"   top Lean errors: {run['errors'].most_common(5)}")
    return total, tot, parts


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("transcripts", nargs="+")
    p.add_argument("--in-mult", type=float, default=1.0, help="price of fresh input (default 1)")
    p.add_argument("--write-mult", type=float, default=1.25, help="cache write, 5-minute TTL (assumed ratio)")
    p.add_argument("--read-mult", type=float, default=0.1, help="cache read (assumed ratio)")
    p.add_argument("--out-mult", type=float, default=5.0, help="output (assumed ratio)")
    p.add_argument("--chars-per-token", type=float, default=3.5)
    p.add_argument("--simulate", default="", help="comma list of thresholds in tokens, or 'none'")
    p.add_argument("--post-context", type=int, default=75_000, help="context right after a compaction")
    p.add_argument("--overhead", type=float, default=0.2,
                   help="estimated cost of one compaction in million units (summary call plus rewrite)")
    a = p.parse_args()

    arms = collections.OrderedDict()
    for spec in a.transcripts:
        label, _, path = spec.partition(":") if ":" in spec and not spec.startswith("/") else ("run", "", spec)
        arms.setdefault(label, []).append((path, load(path)))

    summary = {}
    for label, runs in arms.items():
        for path, run in runs:
            total, tot, parts = report(label, path, run, a)
            summary.setdefault(label, []).append((total, tot, parts))
    if len(summary) > 0:
        print("\n== per-arm averages (cost units in millions)")
        for label, rows in summary.items():
            n = len(rows)
            avg = lambda f: sum(f(r) for r in rows) / n
            print(f"   {label:10s} runs={n}  total={avg(lambda r: r[0]):.2f}  output={avg(lambda r: r[2]['output']):.2f}"
                  f"  write={avg(lambda r: r[2]['write']):.2f}  read={avg(lambda r: r[2]['read']):.2f}"
                  f"  output_tokens={avg(lambda r: r[1]['output_tokens']) / 1e3:.0f}k"
                  f"  cache_read_tokens={avg(lambda r: r[1]['cache_read_input_tokens']) / 1e6:.1f}M")
    if a.simulate:
        print("\n== same compaction threshold for every run (average cost, M units, [compactions per run])")
        labels = list(arms)
        print("   threshold  " + "  ".join(f"{l:>16s}" for l in labels))
        for item in a.simulate.split(","):
            t = None if item.strip() == "none" else int(item)
            cells = []
            for l in labels:
                res = [simulate(run, t, a) for _, run in arms[l]]
                cells.append(f"{sum(c for c, _ in res) / len(res):6.2f} [{sum(n for _, n in res) / len(res):4.1f}]")
            print(f"   {item.strip():>9s}  " + "  ".join(f"{c:>16s}" for c in cells))


if __name__ == "__main__":
    sys.exit(main())
