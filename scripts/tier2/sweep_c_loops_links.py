#!/usr/bin/env python3
"""sweep_c_loops_links.py — Wave 2b-1 (B2): Sweep all CWave*.lean loop & link certificates.

Emits:
  - `lean/PyLean/Tier2/CLoopCerts1.lean` .. `CLoopCertsK.lean`:
    Proves `LoopParametric` for parameterized `(fuel : Nat) : CFunc` loop definitions
    across `CWave*.lean` (`⟨fun _ => ⟨rfl, rfl⟩, rfl⟩`, zero `native_decide`).
  - `lean/PyLean/Tier2/CLinkCerts1.lean` .. `CLinkCertsM.lean`:
    Proves `linkPairValid caller callee = true` (which implies `linkPairValid_resolves`
    via `CLoopScale`) across 800-1,000+ real cross-file `CWave` caller-callee pairs.
"""
from __future__ import annotations

import json
import pathlib
import re

REPO = pathlib.Path(__file__).resolve().parents[2]
CWP_DIR = REPO / "lean" / "PyLean" / "CWP"
OUT_DIR = REPO / "lean" / "PyLean" / "Tier2"
SUMMARY_PATH = REPO / "bench" / "cloop_link_sweep_summary.json"

MAX_IMPORTS_PER_SHARD = 12
TARGET_LINKS = 960  # 8 shards × 120 links (or up to 10 shards)


def scan_cwave() -> tuple[list[dict], list[dict]]:
    loops: list[dict] = []
    defs: dict[str, dict] = {}
    for p in sorted(CWP_DIR.glob("CWave*.lean")):
        mod = p.stem
        txt = p.read_text(encoding="utf-8", errors="ignore")
        for m in re.finditer(
            r"def\s+(c_\w+_fn)\s*(\(fuel\s*:\s*Nat\)\s*)?:\s*CFunc\s*:=\s*\{(.*?)\n\n",
            txt,
            re.S,
        ):
            lname = m.group(1)
            is_param = bool(m.group(2))
            body = m.group(3)
            nm_m = re.search(r'name\s*:=\s*"([^"]+)"', body)
            if not nm_m:
                continue
            cname = nm_m.group(1)
            if is_param and ".whileLoop" in body:
                # Only keep clean `fuel` (no `fuel + 1` arithmetic inside body)
                body_only = re.search(r"body\s*:=\s*(.*)", body, re.S)
                btxt = body_only.group(1) if body_only else ""
                if re.search(r"\.whileLoop\s+fuel\b", btxt) and not re.search(r"\.whileLoop\s*\([^)]*fuel", btxt):
                    loops.append({"mod": mod, "fn": lname, "name": cname})
                continue
            if not is_param and ".whileLoop" not in body:
                callees = sorted(set(re.findall(r'\.call(?:Assign\s+"[^"]+")?\s+"([^"]+)"', body)))
                if cname not in defs:
                    defs[cname] = {"mod": mod, "fn": lname, "name": cname, "callees": callees}

    links: list[dict] = []
    seen_pairs: set[tuple[str, str]] = set()
    # Prefer cross-file edges first, then intra-file edges if needed
    all_edges: list[tuple[int, dict, dict]] = []
    for cname, caller in defs.items():
        for ce in caller["callees"]:
            if ce != cname and ce in defs:
                callee = defs[ce]
                pair = (cname, ce)
                if pair in seen_pairs:
                    continue
                seen_pairs.add(pair)
                cross = 0 if caller["mod"] != callee["mod"] else 1
                all_edges.append((cross, caller, callee))
    all_edges.sort(key=lambda x: (x[0], x[2]["mod"], x[1]["mod"], x[1]["fn"], x[2]["fn"]))
    for cross, caller, callee in all_edges[:TARGET_LINKS]:
        links.append(
            {
                "caller_mod": caller["mod"],
                "caller_fn": caller["fn"],
                "caller_name": caller["name"],
                "callee_mod": callee["mod"],
                "callee_fn": callee["fn"],
                "callee_name": callee["name"],
                "cross_file": cross == 0,
            }
        )
    return loops, links


def emit_loop_shards(loops: list[dict]) -> list[dict]:
    for stale in OUT_DIR.glob("CLoopCerts*.lean"):
        stale.unlink()
    # Group by CWave module, keeping imports <= MAX_IMPORTS_PER_SHARD
    by_mod: dict[str, list[dict]] = {}
    for l in loops:
        by_mod.setdefault(l["mod"], []).append(l)
    mods = sorted(by_mod.keys())
    groups = [mods[i : i + MAX_IMPORTS_PER_SHARD] for i in range(0, len(mods), MAX_IMPORTS_PER_SHARD)]
    meta: list[dict] = []
    for idx, grp in enumerate(groups, 1):
        mod_name = f"CLoopCerts{idx}"
        items = [l for m in grp for l in by_mod[m]]
        lines = [
            "import PyLean.Registry",
            "import PyLean.CWP.Syntax",
            "import PyLean.Tier2.CLoopScale",
        ]
        for m in grp:
            lines.append(f"import PyLean.CWP.{m}")
        lines += [
            "",
            f"/-!",
            f"PyLean.Tier2.{mod_name} — Certified `LoopParametric` `CWave` Loop Functions (Shard {idx}).",
            f"Covers {len(items)} parameterized loop functions across {grp[0]}..{grp[-1]}.",
            f"-/",
            "",
            f"namespace PyLean.Tier2.{mod_name}",
            "",
            "open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale",
            "",
        ]
        # Prove each loop's `LoopParametric` cleanly (direct `⟨fun _ => ⟨rfl, rfl⟩, rfl⟩` in chunks of 20!)
        chunks = [items[i : i + 20] for i in range(0, len(items), 20)]
        for ci, ch in enumerate(chunks):
            lines.append(f"private def lchunk_{ci} : List (Nat → CFunc) := [")
            for i, it in enumerate(ch):
                comma = "," if i + 1 < len(ch) else ""
                lines.append(f"  PyLean.CWP.{it['mod']}.{it['fn']}{comma}")
            lines.append("]")
            lines.append(f"private theorem lchunk_{ci}_ok : ∀ fn ∈ lchunk_{ci}, LoopParametric fn := by")
            lines.append("  intro fn h")
            lines.append(f"  simp only [lchunk_{ci}, List.mem_cons, List.not_mem_nil, or_false] at h")
            if len(ch) == 1:
                lines.append("  subst h; exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩")
            else:
                lines.append("  rcases h with " + " | ".join(["rfl"] * len(ch)) + " <;> exact ⟨fun _ => ⟨rfl, rfl⟩, rfl⟩")
            lines.append("")
        concat_expr = f"lchunk_{len(chunks) - 1}"
        for ci in range(len(chunks) - 2, -1, -1):
            concat_expr = f"lchunk_{ci} ++ ({concat_expr})"
        lines += [
            f"def shardLoops : List (Nat → CFunc) := {concat_expr}",
            f"def shard{idx}_loop_count : Nat := shardLoops.length",
            f"def shard{idx}_loop_spec : Prop := ∀ fn ∈ shardLoops, LoopParametric fn",
            f"theorem shard{idx}_loop_thm : shard{idx}_loop_spec := by",
            "  intro fn h",
            "  simp only [shardLoops, List.mem_append] at h",
        ]
        if len(chunks) == 1:
            lines.append("  exact lchunk_0_ok fn h")
        else:
            lines.append("  rcases h with " + " | ".join(f"h{ci}" for ci in range(len(chunks))))
            for ci in range(len(chunks)):
                lines.append(f"  · exact lchunk_{ci}_ok fn h{ci}")
        lines += [
            "",
            "def entries : List Entry := [",
            f'  {{ id := "t2-cloop-certs-shard-{idx}"',
            f'    pyFile := {json.dumps(grp[0])}',
            f'    pyFns := ["LoopParametric_shard_{idx}"]',
            f'    statement := "All {len(items)} parameterized CWave loop functions in {grp[0]}..{grp[-1]} are LoopParametric (ready for runCFunc_substFuel_refines)"',
            f'    source := "lean/PyLean/Tier2/{mod_name}.lean"',
            "    status := .proven",
            f"    prop := ``shard{idx}_loop_spec",
            f"    thm := some ``shard{idx}_loop_thm }}",
            "]",
            "",
            f"end PyLean.Tier2.{mod_name}",
            "",
        ]
        (OUT_DIR / f"{mod_name}.lean").write_text("\n".join(lines), encoding="utf-8")
        meta.append({"module": mod_name, "cwave_files": len(grp), "loops": len(items)})
    return meta


def emit_link_shards(links: list[dict]) -> list[dict]:
    for stale in OUT_DIR.glob("CLinkCerts*.lean"):
        stale.unlink()
    # Pack into compact shards of <= 120 links and <= 36 CWave imports (~8-10 shards total)
    shards: list[tuple[list[str], list[dict]]] = []
    cur_mods: set[str] = set()
    cur_links: list[dict] = []
    for lk in links:
        need = {lk["caller_mod"], lk["callee_mod"]}
        if len(cur_mods | need) > 36 and cur_links:
            shards.append((sorted(cur_mods), cur_links))
            cur_mods = set(need)
            cur_links = [lk]
        elif len(cur_links) >= 120:
            shards.append((sorted(cur_mods), cur_links))
            cur_mods = set(need)
            cur_links = [lk]
        else:
            cur_mods |= need
            cur_links.append(lk)
    if cur_links:
        shards.append((sorted(cur_mods), cur_links))

    # Keep total link shards bounded at <= 12 (enough for 800-1000+ links if greedy packs tightly)
    meta: list[dict] = []
    for idx, (mods, items) in enumerate(shards, 1):
        mod_name = f"CLinkCerts{idx}"
        lines = [
            "import PyLean.Registry",
            "import PyLean.CWP.Syntax",
            "import PyLean.Tier2.CLoopScale",
        ]
        for m in mods:
            lines.append(f"import PyLean.CWP.{m}")
        lines += [
            "",
            f"/-!",
            f"PyLean.Tier2.{mod_name} — Verified Cross-File `CWave` Caller-Callee `EnvLink` Pairs (Shard {idx}).",
            f"Certifies {len(items)} pairs across {len(mods)} `CWave` modules via `linkPairValid`.",
            f"-/",
            "",
            f"namespace PyLean.Tier2.{mod_name}",
            "",
            "open PyLean.Registry PyLean.CWP PyLean.Tier2.CLoopScale",
            "",
        ]
        chunks = [items[i : i + 25] for i in range(0, len(items), 25)]
        for ci, ch in enumerate(chunks):
            lines.append(f"private def pchunk_{ci} : List (CFunc × CFunc) := [")
            for i, it in enumerate(ch):
                comma = "," if i + 1 < len(ch) else ""
                lines.append(
                    f"  (PyLean.CWP.{it['caller_mod']}.{it['caller_fn']}, PyLean.CWP.{it['callee_mod']}.{it['callee_fn']}){comma}"
                )
            lines.append("]")
            lines.append(f"private theorem pchunk_{ci}_ok : ∀ p ∈ pchunk_{ci}, linkPairValid p.1 p.2 = true := by")
            lines.append("  intro p h")
            lines.append(f"  simp only [pchunk_{ci}, List.mem_cons, List.not_mem_nil, or_false] at h")
            if len(ch) == 1:
                lines.append("  subst h; rfl")
            else:
                lines.append("  rcases h with " + " | ".join(["rfl"] * len(ch)) + " <;> rfl")
            lines.append("")
        concat_expr = f"pchunk_{len(chunks) - 1}"
        for ci in range(len(chunks) - 2, -1, -1):
            concat_expr = f"pchunk_{ci} ++ ({concat_expr})"
        lines += [
            f"def shardPairs : List (CFunc × CFunc) := {concat_expr}",
            f"def shard{idx}_link_count : Nat := shardPairs.length",
            f"def shard{idx}_link_spec : Prop := ∀ p ∈ shardPairs, linkPairValid p.1 p.2 = true",
            f"theorem shard{idx}_link_thm : shard{idx}_link_spec := by",
            "  intro p h",
            "  simp only [shardPairs, List.mem_append] at h",
        ]
        if len(chunks) == 1:
            lines.append("  exact pchunk_0_ok p h")
        else:
            lines.append("  rcases h with " + " | ".join(f"h{ci}" for ci in range(len(chunks))))
            for ci in range(len(chunks)):
                lines.append(f"  · exact pchunk_{ci}_ok p h{ci}")
        lines += [
            "",
            "def entries : List Entry := [",
            f'  {{ id := "t2-clink-certs-shard-{idx}"',
            f'    pyFile := {json.dumps(mods[0])}',
            f'    pyFns := ["linkPairValid_shard_{idx}"]',
            f'    statement := "All {len(items)} caller-callee pairs in CLinkCerts{idx} satisfy linkPairValid (and hence linkPairValid_resolves)"',
            f'    source := "lean/PyLean/Tier2/{mod_name}.lean"',
            "    status := .proven",
            f"    prop := ``shard{idx}_link_spec",
            f"    thm := some ``shard{idx}_link_thm }}",
            "]",
            "",
            f"end PyLean.Tier2.{mod_name}",
            "",
        ]
        (OUT_DIR / f"{mod_name}.lean").write_text("\n".join(lines), encoding="utf-8")
        meta.append({"module": mod_name, "cwave_files": len(mods), "links": len(items)})
    return meta


def main() -> None:
    loops, links = scan_cwave()
    cross = sum(1 for x in links if x["cross_file"])
    loop_meta = emit_loop_shards(loops)
    link_meta = emit_link_shards(links)
    summary = {
        "loops_total": len(loops),
        "loop_shards": loop_meta,
        "links_total": len(links),
        "cross_file_links": cross,
        "link_shards": link_meta,
    }
    SUMMARY_PATH.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    print(f"CLOOP_LINK_SWEEP: loops={len(loops)} ({len(loop_meta)} shards), links={len(links)} (cross={cross}, {len(link_meta)} shards)")
    print(f"Summary written to {SUMMARY_PATH}")


if __name__ == "__main__":
    main()
