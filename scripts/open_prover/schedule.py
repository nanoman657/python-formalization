#!/usr/bin/env python3
"""schedule.py — Lever 5: File-Grouped Cache Batching + Dependency Scheduler.

Groups remaining `.open` entries by host file so shared file/definition prefixes
stay prompt-cached (`0.1x` reads), and topologically sorts entries bottom-up
using explicit `notes` cross-references and prop-symbol dependencies.

Emits:
  - `bench/open_schedule.json`
  - `bench/file_prefixes/<slug>.md`
"""
from __future__ import annotations

import argparse
import collections
import json
import pathlib
import re
from typing import Dict, List, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
LEAN_DIR = REPO_ROOT / "lean"


def is_still_open(entry: dict) -> bool:
    ef = entry.get("entry_file")
    if not ef:
        return True
    p = REPO_ROOT / ef
    if not p.exists():
        return True
    lines = p.read_text(encoding="utf-8", errors="ignore").splitlines()
    eid = entry["id"]
    ln: int | None = None
    # Search by exact quoted entry id first (immune to line shifts after edits)
    needle = f'"{eid}"'
    for i, text in enumerate(lines):
        if needle in text:
            ln = i + 1
            break
    if ln is None:
        ln = int(entry.get("entry_line") or 1)
    start = max(0, ln - 1)
    # Find start of this entry if `ln` points to prop/status inside it
    while start > 0 and "{ id :=" not in lines[start] and "st \"" not in lines[start] and "op \"" not in lines[start]:
        if start < ln - 8:
            start = max(0, ln - 1)
            break
        start -= 1
    end = start + 1
    while end < len(lines) and end < start + 25:
        if end > start and ("{ id :=" in lines[end] or re.match(r"^\s*(st|op|rf)\s+\"", lines[end])):
            break
        if lines[end].rstrip().endswith("},"):
            end += 1
            break
        end += 1
    snippet = "\n".join(lines[start:end])
    if "status := .open" in snippet or re.match(r"^\s*op\s+\"", lines[start]):
        return True
    if "status := .proven" in snippet or "status := .refuted" in snippet:
        return False
    return True


def build_dep_edges(entries: List[dict]) -> List[Tuple[str, str, str]]:
    """Return directed edges (prereq_id, dependent_id, reason)."""
    ids = {e["id"] for e in entries}
    edges: List[Tuple[str, str, str]] = []
    seen: Set[Tuple[str, str]] = set()
    # Map short prop name -> entry id (unique only)
    prop_counts = collections.Counter(e["prop"].split(".")[-1] for e in entries)
    prop_to_id = {
        e["prop"].split(".")[-1]: e["id"]
        for e in entries
        if prop_counts[e["prop"].split(".")[-1]] == 1
    }

    for e in entries:
        dep_id = e["id"]
        notes = e.get("notes") or ""
        # 1. Explicit entry-id mentions in notes
        for cand_id in ids:
            if cand_id == dep_id:
                continue
            if cand_id in notes:
                key = (cand_id, dep_id)
                if key not in seen:
                    seen.add(key)
                    edges.append((cand_id, dep_id, "notes_id"))
        # 2. Unique short prop mentions in notes ("Needs Foo" / "the Foo invariant")
        for short_prop, prereq_id in prop_to_id.items():
            if prereq_id == dep_id or len(short_prop) < 8:
                continue
            if re.search(rf"\b{re.escape(short_prop)}\b", notes):
                key = (prereq_id, dep_id)
                if key not in seen:
                    seen.add(key)
                    edges.append((prereq_id, dep_id, "notes_prop"))
    return edges


def topo_sort(items: List[str], edges: List[Tuple[str, str, str]]) -> Tuple[List[str], List[Tuple[str, str]]]:
    item_set = set(items)
    adj: Dict[str, List[str]] = collections.defaultdict(list)
    indeg: Dict[str, int] = {x: 0 for x in items}
    for u, v, _ in edges:
        if u in item_set and v in item_set and u != v:
            adj[u].append(v)
            indeg[v] += 1

    # Preserve original deterministic tie-break order (e.g. file grouping order)
    order_rank = {x: i for i, x in enumerate(items)}
    q = sorted([x for x in items if indeg[x] == 0], key=lambda x: order_rank[x])
    out: List[str] = []
    while q:
        u = q.pop(0)
        out.append(u)
        for v in adj[u]:
            indeg[v] -= 1
            if indeg[v] == 0:
                q.append(v)
                q.sort(key=lambda x: order_rank[x])

    cycles: List[Tuple[str, str]] = []
    if len(out) < len(items):
        rem = [x for x in items if x not in set(out)]
        for u, v, _ in edges:
            if u in rem and v in rem:
                cycles.append((u, v))
        out.extend(rem)
    return out, cycles


def extract_shared_prefix(host_file: str, group: List[dict], pack_index: Dict[str, dict]) -> str:
    """Extract imports + shared pack defs referenced by >= 2 open entries in this host file."""
    slug = host_file.replace("/", "__").replace(".lean", "")
    lines = [
        f"# Shared File Prefix: `{host_file}`",
        f"- **Open entries in file:** {len(group)}",
        f"- **Entries:** {', '.join('`' + e['id'] + '`' for e in group)}",
    ]
    # Imports from prop_files & entry_file
    seen_imports: List[str] = []
    for fpath in sorted({host_file} | {e["prop_file"] for e in group if e.get("prop_file")}):
        p = REPO_ROOT / fpath
        if not p.exists():
            continue
        imps = [ln.strip() for ln in p.read_text(encoding="utf-8", errors="ignore").splitlines()[:40] if ln.startswith("import ")]
        if imps:
            lines.append(f"\n## Imports (`{fpath}`)\n```lean\n" + "\n".join(imps) + "\n```")
            seen_imports.extend(imps)

    # Shared direct symbols across >= 2 entries in this host file
    sym_cnt = collections.Counter()
    for e in group:
        meta = pack_index.get(e["id"], {})
        for s in set(meta.get("direct_syms", [])):
            sym_cnt[s] += 1
    shared_syms = [s for s, c in sym_cnt.most_common(25) if c >= 2]
    lines.append(f"\n## Shared Direct Symbols (`>= 2` entries): {len(shared_syms)}")
    if shared_syms:
        lines.append(", ".join(f"`{s}` ({sym_cnt[s]})" for s in shared_syms))
    else:
        lines.append("(single entry or disjoint symbol sets)")

    # Compact table of all entries in this file (for cross-lemma awareness inside cache prefix)
    lines.append("\n## Entries Summary")
    for e in group:
        lines.append(f"- `{e['id']}` (`{e['prop']}` @ `{e.get('prop_file')}:{e.get('prop_line')}`): {e.get('statement','')[:140]}")
        if e.get("notes"):
            lines.append(f"  - *Hint:* {e['notes'][:220]}")
    return "\n".join(lines) + "\n"


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--catalog", default="bench/open_catalog.json")
    ap.add_argument("--packs-index", default="bench/packs/_index.json")
    ap.add_argument("--out", default="bench/open_schedule.json")
    ap.add_argument("--prefix-dir", default="bench/file_prefixes")
    ap.add_argument("--include-closed", action="store_true")
    args = ap.parse_args()

    catalog = json.loads((REPO_ROOT / args.catalog).read_text(encoding="utf-8"))
    pack_index_list = json.loads((REPO_ROOT / args.packs_index).read_text(encoding="utf-8"))
    pack_index = {x["id"]: x for x in pack_index_list}

    active = catalog if args.include_closed else [e for e in catalog if is_still_open(e)]
    edges = build_dep_edges(active)

    # Group by entry_file; order host files smallest-first (tractable waves first), with Bytecode last
    by_host: Dict[str, List[dict]] = collections.defaultdict(list)
    for e in active:
        by_host[e.get("entry_file") or "UNKNOWN"].append(e)

    def file_priority(hf: str) -> Tuple[int, int, str]:
        if hf.endswith("Bytecode.lean"):
            return (2, len(by_host[hf]), hf)
        if hf.endswith("Binary64.lean"):
            return (1, len(by_host[hf]), hf)
        return (0, len(by_host[hf]), hf)

    host_order = sorted(by_host.keys(), key=file_priority)

    # Initial flat order grouped by host file
    flat_ids: List[str] = []
    for hf in host_order:
        # Sort within file by prop_line
        g = sorted(by_host[hf], key=lambda e: (e.get("prop_file") or "", int(e.get("prop_line") or 0)))
        flat_ids.extend(e["id"] for e in g)

    # Topological sort globally (preserving host-file grouping on ties)
    global_order, cycles = topo_sort(flat_ids, edges)

    # Also build file-grouped waves honoring intra-file topo order
    by_id = {e["id"]: e for e in active}
    prefix_dir = REPO_ROOT / args.prefix_dir
    prefix_dir.mkdir(parents=True, exist_ok=True)
    # Remove stale prefix files when regenerating
    for old in prefix_dir.glob("*.md"):
        old.unlink()

    waves = []
    for hf in host_order:
        ids_in_file = [e["id"] for e in by_host[hf]]
        ordered_in_file, _ = topo_sort(ids_in_file, edges)
        group = [by_id[eid] for eid in ordered_in_file]
        slug = hf.replace("/", "__").replace(".lean", "")
        prefix_path = prefix_dir / f"{slug}.md"
        prefix_path.write_text(extract_shared_prefix(hf, group, pack_index), encoding="utf-8")
        waves.append({
            "host_file": hf,
            "prefix_file": str(prefix_path.relative_to(REPO_ROOT)),
            "count": len(group),
            "entry_ids": ordered_in_file,
        })

    out_obj = {
        "total_scheduled": len(active),
        "total_catalog": len(catalog),
        "closed_skipped": len(catalog) - len(active),
        "host_files": len(waves),
        "dep_edges": [{"prereq": u, "dependent": v, "reason": r} for u, v, r in edges],
        "cycles": cycles,
        "global_order": global_order,
        "waves": waves,
    }
    out_path = REPO_ROOT / args.out
    out_path.write_text(json.dumps(out_obj, indent=2) + "\n", encoding="utf-8")

    # Smoke assertion printouts
    print(f"SCHEDULE: scheduled={len(active)}/{len(catalog)} (closed_skipped={len(catalog)-len(active)}) files={len(waves)} edges={len(edges)} cycles={len(cycles)}")
    for u, v, r in edges[:12]:
        print(f"  DEP [{r}]: {u} -> {v}")
    return 0 if len(cycles) == 0 else 2


if __name__ == "__main__":
    raise SystemExit(main())
