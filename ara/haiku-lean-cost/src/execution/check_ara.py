# Grounding: reconstructed
"""Local structural check of this ARA, written from the schema's validation checklist.

NOT the official ARA validator (it was not obtained). It checks: mandatory files exist and are
non-trivial; PAPER.md frontmatter and Layer Index; required fields in each claim and experiment;
that ids resolve across layers (claims <-> experiments <-> tree <-> evidence records); that the tree
parses and each node has the fields its type needs; that every quoted «...» in a claim's Sources
really occurs at the cited path and line; that backticked repo paths in the markdown exist; and
that the counts declared in PAPER.md match the files.

usage: python3 -I check_ara.py ARA_DIR      (needs PyYAML for the tree; exits 1 on any error)
"""
import os, re, sys

ara = os.path.abspath(sys.argv[1])
repo = os.path.abspath(os.path.join(ara, "..", ".."))
errs, warns = [], []
def err(m): errs.append(m)
def warn(m): warns.append(m)
def read(p): return open(os.path.join(ara, p), encoding="utf-8").read()

# 1. mandatory files
for f in ["PAPER.md", "logic/problem.md", "logic/claims.md", "logic/concepts.md", "logic/experiments.md", "logic/related_work.md",
          "logic/solution/constraints.md", "src/environment.md", "trace/exploration_tree.yaml", "evidence/README.md"]:
    p = os.path.join(ara, f)
    if not os.path.isfile(p) or os.path.getsize(p) <= 10: err(f"missing or tiny: {f}")

# 2. PAPER.md
paper = read("PAPER.md")
m = re.match(r"---\n(.*?)\n---\n", paper, re.S)
if not m: err("PAPER.md has no frontmatter")
else:
    for k in ["title", "authors", "year", "venue", "doi", "ara_version", "domain", "keywords", "claims_summary", "abstract"]:
        if not re.search(rf"^{k}:", m.group(1), re.M): err(f"PAPER.md frontmatter lacks {k}")
if "## Layer Index" not in paper: err("PAPER.md lacks a Layer Index section")

# 3. claims
claims_txt = read("logic/claims.md")
claim_blocks = re.split(r"(?m)^## (?=C\d+:)", claims_txt)[1:]
claims = {}
req = ["Statement", "Conditions", "Sources", "Status", "Falsification criteria", "Proof", "Evidence basis", "Dependencies", "Tags"]
for b in claim_blocks:
    cid = re.match(r"(C\d+):", b).group(1); claims[cid] = b
    for f in req:
        if not re.search(rf"\*\*{re.escape(f)}\*\*:", b): err(f"{cid} lacks **{f}**")
    st = re.search(r"\*\*Status\*\*: (\S+)", b)
    if st and st.group(1) not in ("hypothesis", "supported", "refuted"): err(f"{cid} bad status {st.group(1)}")
    st_stm = re.search(r"\*\*Statement\*\*: (.*)", b)
    if st_stm and re.search(r"\d", st_stm.group(1)) and re.search(r"\d+(\.\d+)?%|\$\d|\d{2,}", st_stm.group(1)):
        warn(f"{cid} Statement contains numbers (schema: no run numbers in Statement)")
    # sources: every «quote» must occur at path[:line]
    for line in b.splitlines():
        mm = re.search(r"← (\S+?)(?::(\d+))? «(.*?)» \[(input|result)\]\s*$", line)
        if line.startswith("- ") and "←" in line and not mm: err(f"{cid} malformed Sources line: {line[:90]}"); continue
        if not mm: continue
        path, ln, quote = mm.group(1), mm.group(2), mm.group(3)
        full = next((c for c in (os.path.join(ara, path), os.path.join(repo, path)) if os.path.isfile(c)), None)
        if not full: err(f"{cid} source path missing: {path}"); continue
        lines = open(full, encoding="utf-8").read().splitlines()
        hay = lines[int(ln) - 1] if ln else "\n".join(lines)
        if ln and int(ln) > len(lines): err(f"{cid} line {ln} past end of {path}"); continue
        if quote not in hay: err(f"{cid} quote not found in {path}{':'+ln if ln else ''}: «{quote[:70]}»")

# 4. experiments
exp_txt = read("logic/experiments.md")
exp_blocks = re.split(r"(?m)^## (?=E\d+:)", exp_txt)[1:]
exps = {}
for b in exp_blocks:
    eid = re.match(r"(E\d+):", b).group(1); exps[eid] = b
    for f in ["Verifies", "Evidence", "Run", "Setup", "Procedure", "Metrics", "Expected outcome", "Baselines", "Dependencies"]:
        if not re.search(rf"\*\*{f}\*\*:", b): err(f"{eid} lacks **{f}**")
    for c in re.findall(r"C\d+", re.search(r"\*\*Verifies\*\*: (.*)", b).group(1)):
        if c not in claims: err(f"{eid} verifies unknown claim {c}")
    dep = re.search(r"\*\*Dependencies\*\*: (.*)", b).group(1)
    for e in re.findall(r"E\d+", dep):
        if e not in exp_blocks and e not in exps and not any(x.startswith(e + ":") for x in exp_blocks): err(f"{eid} depends on unknown {e}")
    ev = re.search(r"\*\*Evidence\*\*: (.*)", b).group(1).strip()
    if ev != "pending" and not os.path.isfile(os.path.join(ara, ev)): err(f"{eid} evidence path missing: {ev}")
for cid, b in claims.items():
    proof = re.search(r"\*\*Proof\*\*: (.*)", b).group(1)
    for e in re.findall(r"E\d+", proof):
        if e not in exps: err(f"{cid} proof cites unknown {e}")
        elif cid not in re.search(r"\*\*Verifies\*\*: (.*)", exps[e]).group(1): warn(f"{cid} cites {e} in Proof but {e} does not list it under Verifies")
    for d in re.findall(r"C\d+", re.search(r"\*\*Dependencies\*\*: (.*)", b).group(1)):
        if d not in claims: err(f"{cid} depends on unknown {d}")
for e, b in exps.items():
    for c in re.findall(r"C\d+", re.search(r"\*\*Verifies\*\*: (.*)", b).group(1)):
        if c in claims and e not in re.search(r"\*\*Proof\*\*: (.*)", claims[c]).group(1) and not re.search(r"\*\*Evidence\*\*: pending", b): warn(f"{e} verifies {c} but {c} Proof does not cite {e}")

# 5. concepts, related work
nconc = len(re.findall(r"(?m)^## ", read("logic/concepts.md")))
if nconc < 5: err("fewer than 5 concepts")
if len(exps) < 3: err("fewer than 3 experiments")

# 6. tree
try:
    import yaml
    tree = yaml.safe_load(read("trace/exploration_tree.yaml"))["tree"]
except Exception as ex:
    tree = None; err(f"tree does not parse: {ex}")
nodes = {}
def walk(ns, parent=None):
    for n in ns:
        if n.get("id") in nodes: err(f"duplicate node id {n.get('id')}")
        nodes[n["id"]] = n
        for k in ["id", "type", "support_level", "title", "description"] if n.get("type") != "decision" and n.get("type") != "pivot" and n.get("type") != "experiment" and n.get("type") != "dead_end" else ["id", "type", "support_level", "title"]:
            if k not in n: err(f"node {n.get('id')} lacks {k}")
        need = {"question": ["description"], "experiment": ["result"], "dead_end": ["hypothesis", "failure_mode", "lesson"],
                "decision": ["choice", "alternatives"], "pivot": ["from", "to", "trigger"]}.get(n["type"])
        if need is None: err(f"node {n['id']} unknown type {n['type']}")
        else:
            for k in need:
                if k not in n: err(f"node {n['id']} ({n['type']}) lacks {k}")
        if n.get("support_level") not in ("explicit", "inferred"): err(f"node {n['id']} bad support_level")
        walk(n.get("children", []) or [], n["id"])
if tree: walk(tree)
for nid, n in nodes.items():
    for d in n.get("also_depends_on", []) or []:
        if d not in nodes: err(f"{nid} also_depends_on unknown {d}")
    for c in n.get("evidence", []) or []:
        if c not in claims: err(f"{nid} evidence cites unknown claim {c}")
for f in sorted(os.listdir(os.path.join(ara, "evidence/results"))):
    t = read("evidence/results/" + f)
    mt = re.search(r"\*\*Trace node\*\*: (N\d+)", t); mc = re.search(r"\*\*Claim\*\*: (.*)", t)
    if not mt or not mc: err(f"results/{f} lacks Trace node or Claim header"); continue
    if mt.group(1) not in nodes: err(f"results/{f} trace node {mt.group(1)} not in tree")
    elif not f.startswith(mt.group(1)): warn(f"results/{f} name does not start with its node id")
    for c in re.findall(r"C\d+", mc.group(1)):
        if c not in claims: err(f"results/{f} cites unknown claim {c}")
# experiments' evidence files point at nodes whose type is experiment or dead_end
# 7. backticked repo paths exist
for root, _, files in os.walk(ara):
    for f in files:
        if not f.endswith(".md") or "src/prompts" in root: continue
        rel = os.path.relpath(os.path.join(root, f), ara)
        for p in re.findall(r"`((?:src|evidence|logic|trace|scripts|coverage|lean|difftest)/[A-Za-z0-9_./\-*]+)`", open(os.path.join(root, f), encoding="utf-8").read()):
            p = p.rstrip(".")
            if "*" in p or p.endswith("/"): continue
            if not (os.path.exists(os.path.join(ara, p)) or os.path.exists(os.path.join(repo, p))):
                err(f"{rel}: path does not exist: {p}")
# 8. declared counts
pc = lambda pat: re.search(pat, paper)
if f"{len(claims)} claims" not in paper: err(f"PAPER.md count of claims differs from {len(claims)}")
if f"{len(exps)} experiments" not in paper: err(f"PAPER.md count of experiments differs from {len(exps)}")
nsup = sum("**Status**: supported" in b for b in claims.values()); nhyp = sum("**Status**: hypothesis" in b for b in claims.values())
if f"{nsup} supported" not in paper or f"{nhyp} hypotheses" not in paper: err(f"PAPER.md supported/hypothesis counts differ from {nsup}/{nhyp}")
if f"{len(nodes)} nodes" not in paper: err(f"PAPER.md node count differs from {len(nodes)}")
nres = len(os.listdir(os.path.join(ara, "evidence/results")))
if f"{nres} run records" not in paper: err(f"PAPER.md run-record count differs from {nres}")
nexec = len(os.listdir(os.path.join(ara, "src/execution")))
if f"{nexec} scripts" not in paper: err(f"PAPER.md script count differs from {nexec}")
for f in sorted(os.listdir(os.path.join(ara, "src/execution"))):
    first = open(os.path.join(ara, "src/execution", f), encoding="utf-8").readline().strip()
    if first not in ("# Grounding: transcribed", "# Grounding: reconstructed"): err(f"src/execution/{f} first line is not a Grounding line")

print(f"claims {len(claims)} (supported {nsup}, hypothesis {nhyp}), experiments {len(exps)}, tree nodes {len(nodes)}, results {nres}, scripts {nexec}")
for w in warns: print("WARN ", w)
for e in errs: print("ERROR", e)
print(f"{len(errs)} errors, {len(warns)} warnings")
sys.exit(1 if errs else 0)
