#!/usr/bin/env python3
"""theorem_pack.py — Lever 1: Minimal Theorem Pack Extractor.

Emits compact (~3k-5k token, <= 24 KB target) self-contained markdown packs per
`.open` Audit.lean entry containing ONLY:
  1. Entry metadata (id, prop FQN, statement, notes, entry_file:line, prop_file:line)
  2. Exact `prop` definition text
  3. Depth-2 transitive local definitions referenced by `prop` (capped cleanly)
  4. Closest already-proven sibling theorem + proof from the same file
  5. Top-20 IDF-ranked, scope-filtered helper lemma statements via `lean_reuse.py`

Usage:
  theorem_pack.py --all [--catalog bench/open_catalog.json] [--out-dir bench/packs]
  theorem_pack.py --id <entry-id> [...]
"""
from __future__ import annotations

import argparse
import json
import math
import os
import pathlib
import re
import sys
from collections import Counter, defaultdict
from typing import Dict, List, Optional, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
LEAN_DIR = REPO_ROOT / "lean"
os.environ.setdefault("LEAN_DIR", str(LEAN_DIR))

HERE = pathlib.Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import lean_reuse as lr  # noqa: E402

TOP_DECL_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*"
    r"(theorem|lemma|def|abbrev|structure|inductive|class|instance)\b"
)


def extract_block(lines: List[str], start_line: int, max_lines: int = 80) -> str:
    """Extract a top-level Lean declaration starting at 1-indexed `start_line`."""
    idx = max(0, start_line - 1)
    if idx >= len(lines):
        return ""
    out = [lines[idx]]
    for j in range(idx + 1, min(len(lines), idx + max_lines)):
        ln = lines[j]
        if ln and not ln[0].isspace():
            if TOP_DECL_RE.match(ln) or re.match(r"^(?:namespace|end|section|/-!|set_option|open|import)\b", ln):
                break
        out.append(ln)
    while out and not out[-1].strip():
        out.pop()
    if len(out) == max_lines:
        out.append("  -- ... (truncated)")
    return "\n".join(out)


def load_file_lines() -> Dict[str, List[str]]:
    cache: Dict[str, List[str]] = {}
    for p in sorted((LEAN_DIR / "PyLean").rglob("*.lean")):
        rel = str(p.relative_to(LEAN_DIR))
        if rel.startswith("PyLean/Bytecode/Wave"):
            continue
        cache[rel] = p.read_text(encoding="utf-8", errors="ignore").splitlines()
    return cache


def scan_non_wave_decls() -> List[dict]:
    """Scan lean/PyLean excluding generated Wave*.lean files (reusing lean_reuse logic)."""
    decls: List[dict] = []
    scan_root = LEAN_DIR / "PyLean"
    for p in sorted(scan_root.rglob("*.lean")):
        rel = str(p.relative_to(LEAN_DIR))
        if rel.startswith("PyLean/Bytecode/Wave"):
            continue
        # Temporarily reuse lean_reuse file scanner by passing a parent-like path?
        # lean_reuse.scan_lean_files walks directories, so parse directly using its regexes.
        txt = p.read_text(encoding="utf-8", errors="ignore")
        mod = rel[:-5].replace("/", ".")
        lines = txt.splitlines()
        cur_ns: List[str] = []
        imports: Set[str] = set()
        for ln in lines:
            m = re.match(r"^import\s+([A-Za-z0-9_.]+)", ln)
            if m:
                imports.add(m.group(1))
        lr.IMPORTS[mod] = imports
        i = 0
        while i < len(lines):
            ln = lines[i]
            m_ns = re.match(r"^namespace\s+([A-Za-z_][A-Za-z0-9_'.]*)", ln)
            if m_ns:
                cur_ns.append(m_ns.group(1))
                i += 1
                continue
            m_en = re.match(r"^end(?:\s+([A-Za-z_][A-Za-z0-9_'.]*))?\s*$", ln)
            if m_en and cur_ns:
                cur_ns.pop()
                i += 1
                continue
            m = lr.TOP_RE.match(ln)
            if m:
                kind, name = m.group(1), m.group(2)
                start = i
                # Gather block up to next top-level decl
                j = i + 1
                while j < len(lines):
                    nxt = lines[j]
                    if nxt and not nxt[0].isspace():
                        if lr.TOP_RE.match(nxt) or re.match(r"^(?:namespace|end|section|/-!|set_option|open|import)\b", nxt):
                            break
                    j += 1
                block = "\n".join(lines[start:j])
                # Split signature before `:=` or `where`
                sig = block
                if kind in ("theorem", "lemma", "def", "abbrev"):
                    m_eq = re.search(r":=|\bwhere\b", block)
                    if m_eq:
                        sig = block[: m_eq.start()]
                sig_flat = " ".join(sig.split())
                sig_idents = {x for x in lr.IDENT_RE.findall(sig_flat) if x not in lr.STOP_WORDS}
                all_idents = {x for x in lr.IDENT_RE.findall(block) if x not in lr.STOP_WORDS}
                decls.append({
                    "kind": kind,
                    "name": name,
                    "ns": ".".join(cur_ns),
                    "mod": mod,
                    "rel": rel,
                    "line": start + 1,
                    "sig": sig_flat,
                    "sig_idents": sig_idents,
                    "all_idents": all_idents,
                    "has_sorry": bool(re.search(r"\b(sorry|admit)\b", block)),
                })
                i = j
                continue
            i += 1
    return decls


def build_pack_index(decls: List[dict]) -> dict:
    by_name: Dict[str, List[dict]] = defaultdict(list)
    by_rel_thms: Dict[str, List[dict]] = defaultdict(list)
    prop_defs: Dict[str, Set[str]] = {}
    defs_in: Dict[str, Set[str]] = defaultdict(set)
    thms: List[dict] = []

    for d in decls:
        by_name[d["name"]].append(d)
        if d["kind"] in lr.DEF_KINDS:
            defs_in[d["name"]].add(d["mod"])
        if d["kind"] in ("def", "abbrev") and (": Prop" in d["sig"] or d["sig"].endswith("Prop")):
            prop_defs[d["name"]] = d["all_idents"]
        if d["kind"] in ("theorem", "lemma") and not d["has_sorry"]:
            eff = set(d["sig_idents"])
            for sym in d["sig_idents"]:
                if sym in prop_defs:
                    eff |= prop_defs[sym]
            d["eff_idents"] = eff
            thms.append(d)
            by_rel_thms[d["rel"]].append(d)

    # Recompute eff_idents once all prop_defs are populated
    for d in thms:
        eff = set(d["sig_idents"])
        for sym in d["sig_idents"]:
            if sym in prop_defs:
                eff |= prop_defs[sym]
        d["eff_idents"] = eff

    df: Counter = Counter()
    for d in thms:
        for sym in d["eff_idents"]:
            df[sym] += 1

    return {
        "decls": decls,
        "by_name": by_name,
        "by_rel_thms": by_rel_thms,
        "prop_defs": prop_defs,
        "defs_in": defs_in,
        "thms": thms,
        "df": df,
        "n_thms": max(len(thms), 1),
    }


def make_pack(entry: dict, idx: dict, file_lines: Dict[str, List[str]], max_bytes: int = 20000) -> Tuple[str, dict]:
    prop_fqn = entry["prop"]
    short_prop = prop_fqn.split(".")[-1]
    prop_rel = (entry.get("prop_file") or "").removeprefix("lean/")
    prop_line = entry.get("prop_line") or 1
    entry_rel = (entry.get("entry_file") or "").removeprefix("lean/")
    entry_line = entry.get("entry_line") or 1

    # Locate exact decl object for target prop
    target_decl = None
    for d in idx["by_name"].get(short_prop, []):
        if d["rel"] == prop_rel and abs(d["line"] - prop_line) <= 2:
            target_decl = d
            break
    if target_decl is None:
        cands = idx["by_name"].get(short_prop, [])
        if cands:
            target_decl = cands[0]
            prop_rel = target_decl["rel"]
            prop_line = target_decl["line"]

    prop_text = extract_block(file_lines.get(prop_rel, []), prop_line, max_lines=50)
    target_mod = target_decl["mod"] if target_decl else prop_rel.removesuffix(".lean").replace("/", ".")
    target_ns = target_decl["ns"] if target_decl else ""
    target_pkg = target_mod.rsplit(".", 1)[0]
    vis_mods = lr.visible(target_mod)

    # Depth-2 transitive local defs referenced by prop
    direct_syms: Set[str] = set()
    if target_decl:
        direct_syms = {
            s for s in target_decl["all_idents"]
            if s != short_prop and s in idx["defs_in"] and bool(idx["defs_in"][s] & vis_mods)
        }
    else:
        raw_syms = {x for x in lr.IDENT_RE.findall(prop_text) if x not in lr.STOP_WORDS}
        direct_syms = {s for s in raw_syms if s != short_prop and s in idx["defs_in"]}

    depth1_decls: List[dict] = []
    seen_defs: Set[str] = {short_prop}
    frontier = set(direct_syms)
    for hop in (1, 2):
        nxt: Set[str] = set()
        for sym in sorted(frontier):
            if sym in seen_defs:
                continue
            seen_defs.add(sym)
            # Prefer def in same file, then visible module
            cands = [d for d in idx["by_name"].get(sym, []) if d["kind"] in lr.DEF_KINDS]
            same_file = [d for d in cands if d["rel"] == prop_rel]
            same_vis = [d for d in cands if d["mod"] in vis_mods]
            chosen = (same_file or same_vis or cands)
            if not chosen:
                continue
            d0 = chosen[0]
            depth1_decls.append((hop, d0))
            if hop == 1:
                for s2 in d0["all_idents"]:
                    if s2 not in seen_defs and s2 in idx["defs_in"] and (idx["defs_in"][s2] & vis_mods):
                        nxt.add(s2)
        frontier = nxt

    # Closest proven sibling theorem in same file (prefer same namespace + symbol overlap)
    siblings = [t for t in idx["by_rel_thms"].get(prop_rel, []) if t["name"] != short_prop]
    if not siblings:
        # fallback to same package
        siblings = [t for t in idx["thms"] if t["mod"].startswith(target_pkg) and t["name"] != short_prop]
    target_syms = direct_syms | {short_prop}
    def sib_score(t: dict) -> Tuple[int, int, int]:
        same_ns = 1 if (target_ns and t["ns"] == target_ns) else 0
        overlap = len(t["eff_idents"] & target_syms)
        dist = -abs(t["line"] - prop_line) if t["rel"] == prop_rel else -10000
        return (overlap, same_ns, dist)

    best_sib = max(siblings, key=sib_score) if siblings else None
    sib_block = extract_block(file_lines.get(best_sib["rel"], []), best_sib["line"], max_lines=45) if best_sib else "(none)"

    # Top-20 IDF-ranked helper lemma statements
    expanded_syms = set(direct_syms) | {d["name"] for _, d in depth1_decls}
    n_thms = idx["n_thms"]
    df = idx["df"]
    max_df = max(150, int(0.05 * n_thms))
    spec_direct = {s for s in direct_syms if 0 < df[s] <= max_df}
    spec_extra = {s for s in (expanded_syms - direct_syms) if 0 < df[s] <= max_df}
    use_direct = spec_direct if (spec_direct or spec_extra) else direct_syms
    use_expanded = (spec_direct | spec_extra) if (spec_direct or spec_extra) else expanded_syms

    def idf(sym: str) -> float:
        return math.log((n_thms + 1) / (df[sym] + 1))

    def same_def(sym: str, mod: str) -> bool:
        if sym not in idx["defs_in"]:
            return True
        return bool(idx["defs_in"][sym] & vis_mods & lr.visible(mod))

    hits = []
    for t in idx["thms"]:
        if t["name"] == short_prop:
            continue
        if best_sib and t["rel"] == best_sib["rel"] and t["line"] == best_sib["line"]:
            continue
        # Filter to visible modules or same package for tighter pack relevance
        if t["mod"] not in vis_mods and not t["mod"].startswith(target_pkg):
            continue
        cand = {s for s in (t["eff_idents"] & use_expanded) if s not in t["sig_idents"] or same_def(s, t["mod"])}
        md = cand & use_direct
        me = cand - md
        if not md and not me:
            continue
        same_pkg_b = 1 if t["mod"].startswith(target_pkg) else 0
        same_file_b = 1 if t["rel"] == prop_rel else 0
        score = 3.0 * sum(idf(s) for s in md) + 1.0 * sum(idf(s) for s in me) + 2.0 * same_file_b + 1.0 * same_pkg_b
        msorted = sorted(md | me, key=lambda s: -idf(s))
        hits.append((score, t, msorted))
    hits.sort(key=lambda x: (-x[0], x[1]["rel"], x[1]["line"]))

    # Render compact markdown pack
    parts: List[str] = [
        f"# Theorem Pack: `{entry['id']}`",
        f"- **Prop FQN:** `{prop_fqn}`",
        f"- **Entry:** `{entry_rel}:{entry_line}` | **Prop:** `{prop_rel}:{prop_line}`",
        f"- **Python:** `{entry.get('pyFile','')}` (`{', '.join(entry.get('pyFns',[]))}`)",
        f"- **Statement:** {entry.get('statement','')}",
        f"- **Source:** {entry.get('source','')}",
    ]
    if entry.get("notes"):
        parts.append(f"- **Notes / Hint:** {entry['notes']}")
    parts.append("\n## Target `Prop`\n```lean\n" + (prop_text or f"-- not found: {prop_fqn}") + "\n```")

    # Sort local defs: hop 1 first, same file first, cap total budget so pack stays compact
    depth1_decls.sort(key=lambda hd: (hd[0], 0 if hd[1]["rel"] == prop_rel else 1, hd[1]["rel"], hd[1]["line"]))
    def_lines = ["\n## Transitive Local Definitions (depth <= 2)"]
    def_budget = max(4500, max_bytes // 2)
    def_used = 0
    def_shown = 0
    for hop, d0 in depth1_decls:
        blk = extract_block(file_lines.get(d0["rel"], []), d0["line"], max_lines=(35 if hop == 1 else 20))
        if len(blk) > 1600:
            blk = blk[:1550] + "\n-- ... (truncated)"
        chunk = f"### [d{hop}] `{d0['name']}` (`{d0['rel']}:{d0['line']}`)\n```lean\n{blk}\n```"
        if def_used + len(chunk) > def_budget and def_shown >= 4:
            def_lines.append(f"- ... (+{len(depth1_decls) - def_shown} more defs omitted for pack cap)")
            break
        def_lines.append(chunk)
        def_used += len(chunk)
        def_shown += 1
    if def_shown == 0:
        def_lines.append("(none matched)")
    parts.append("\n".join(def_lines))

    if best_sib:
        if len(sib_block) > 2200:
            sib_block = sib_block[:2150] + "\n-- ... (truncated)"
        parts.append(
            f"\n## Closest Proven Sibling (`{best_sib['rel']}:{best_sib['line']}` — `{best_sib['name']}`)\n"
            f"```lean\n{sib_block}\n```"
        )

    lem_lines = [f"\n## Top-20 Reusable Lemmas ({len(hits)} matched in scope)"]
    for score, t, msorted in hits[:20]:
        sig = t["sig"]
        if len(sig) > 200:
            sig = sig[:197] + "..."
        lem_lines.append(f"- `[{score:4.1f}]` (`{','.join(msorted[:4])}`) `{t['rel']}:{t['line']}`: `{sig}`")
    if not hits:
        lem_lines.append("(none matched in visible scope)")
    parts.append("\n".join(lem_lines))

    text = "\n".join(parts) + "\n"
    if len(text.encode("utf-8")) > max_bytes:
        text = text[: max_bytes - 40] + "\n\n... (pack capped)\n"

    meta = {
        "id": entry["id"],
        "prop": prop_fqn,
        "prop_rel": prop_rel,
        "prop_line": prop_line,
        "entry_rel": entry_rel,
        "entry_line": entry_line,
        "direct_syms": sorted(direct_syms),
        "defs_shown": def_shown,
        "lemmas_matched": len(hits),
        "lemmas_shown": min(20, len(hits)),
        "bytes": len(text.encode("utf-8")),
    }
    return text, meta


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--catalog", default="bench/open_catalog.json")
    ap.add_argument("--out-dir", default="bench/packs")
    ap.add_argument("--all", action="store_true")
    ap.add_argument("--id", nargs="*", default=[])
    ap.add_argument("--max-bytes", type=int, default=20000)
    args = ap.parse_args()

    catalog = json.loads((REPO_ROOT / args.catalog).read_text(encoding="utf-8"))
    if args.id:
        want = set(args.id)
        targets = [e for e in catalog if e["id"] in want]
    elif args.all:
        targets = catalog
    else:
        ap.error("Specify --all or --id ...")

    file_lines = load_file_lines()
    decls = scan_non_wave_decls()
    idx = build_pack_index(decls)

    out_dir = REPO_ROOT / args.out_dir
    out_dir.mkdir(parents=True, exist_ok=True)
    sizes = []
    index_out = []
    for e in targets:
        text, meta = make_pack(e, idx, file_lines, max_bytes=args.max_bytes)
        (out_dir / f"{e['id']}.md").write_text(text, encoding="utf-8")
        sizes.append(meta["bytes"])
        index_out.append(meta)

    if args.all:
        (out_dir / "_index.json").write_text(json.dumps(index_out, indent=2) + "\n", encoding="utf-8")
    sizes.sort()
    med = sizes[len(sizes) // 2] if sizes else 0
    avg = sum(sizes) // max(len(sizes), 1)
    mx = sizes[-1] if sizes else 0
    print(f"PACKS: generated={len(targets)} decls={len(decls)} thms={len(idx['thms'])} bytes(med={med}, avg={avg}, max={mx})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
