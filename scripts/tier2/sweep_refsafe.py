#!/usr/bin/env python3
"""sweep_refsafe.py — Wave 2a (B4b): Sweep all CWave*.lean CFuncs with RefSafeSweep.checkRefSafeFull.

Parses every `def c_..._fn : CFunc := ...` across `lean/PyLean/CWP/CWave*.lean`,
filters conservatively via a Python mirror of `checkRefSafeFull` (never claiming
any unmatched decref/ownership-consuming function!), saves summary stats to
`bench/refsafe_sweep_summary.json`, and emits `lean/PyLean/Tier2/RefSafeCerts*.lean`
shards (<= 12 CWave imports each, proved in Lean via `checkRefSafeFull` without
`native_decide`).
"""
from __future__ import annotations

import json
import os
import pathlib
import re
from collections import Counter

REPO = pathlib.Path(__file__).resolve().parents[2]
CWP_DIR = REPO / "lean" / "PyLean" / "CWP"
OUT_DIR = REPO / "lean" / "PyLean" / "Tier2"
SUMMARY_PATH = REPO / "bench" / "refsafe_sweep_summary.json"

DECREF_NAMES = ("Py_DECREF", "Py_XDECREF", "__cwp_Py_DECREF", "__cwp_Py_XDECREF")
MAX_IMPORTS_PER_SHARD = 12


def scan_cwave_files() -> tuple[list[dict], Counter]:
    """Return list of `{mod, fn_name, py_file, safe_guess, reason}` for all CWave CFuncs."""
    results: list[dict] = []
    reasons: Counter = Counter()
    def_re = re.compile(
        r"def\s+(c_\w+_fn)\s*:\s*CFunc\s*:=\s*\{(.*?)\n\s*body\s*:=\s*(.*?)\s*\}",
        re.S,
    )
    pyf_re = re.compile(r'pyFile\s*:=\s*"([^"]+)"')
    params_re = re.compile(r"params\s*:=\s*\[([^\]]*)\]")
    # Conservative pre-filter matching Lean's `checkRefSafeFull`:
    #   - If a param has zero DECREF/XDECREF mentions anywhere in body, balance can only stay >= 0.
    #   - If a body mentions any DECREF/XDECREF on a param, conservatively exclude it from the
    #     auto-sweep unless it is a pure INCREF+DECREF pair (handled strictly by Lean).
    #   Wait: we can check exact decref arg pattern: `call "(?:__cwp_)?Py_X?DECREF" [(.var "p")]`.
    decref_var_re = re.compile(
        r'\.call\s+"(?:__cwp_)?Py_X?DECREF"\s*\[\s*\(\.var\s+"([^"]+)"\)\s*\]'
    )
    incref_var_re = re.compile(
        r'\.call\s+"(?:__cwp_)?(?:Py_X?INCREF|Py_NewRef)"\s*\[\s*\(\.var\s+"([^"]+)"\)\s*\]'
    )

    for p in sorted(CWP_DIR.glob("CWave*.lean")):
        mod = p.stem
        txt = p.read_text(encoding="utf-8", errors="ignore")
        # Split on `def c_..._fn : CFunc :=`
        chunks = re.split(r"(?=^def\s+c_\w+_fn\s*:\s*CFunc\s*:=)", txt, flags=re.M)
        for ch in chunks[1:]:
            m_name = re.match(r"def\s+(c_\w+_fn)\s*:\s*CFunc\s*:=", ch)
            if not m_name:
                continue
            fn_name = m_name.group(1)
            # Limit body slice to before next `def ` or `theorem `
            body_chunk = re.split(r"\n(?:def|theorem|/--)\s", ch, maxsplit=1)[0]
            m_pyf = pyf_re.search(body_chunk)
            py_file = m_pyf.group(1) if m_pyf else "Objects/object.c"
            m_params = params_re.search(body_chunk)
            params = re.findall(r'"([^"]+)"', m_params.group(1)) if m_params else []
            dec_vars = Counter(decref_var_re.findall(body_chunk))
            inc_vars = Counter(incref_var_re.findall(body_chunk))
            # Check if any param has a decref (possible drop below 0)
            risky = [pm for pm in params if dec_vars[pm] > 0]
            if risky:
                # Only skip if decref exceeds incref or control flow complicates order
                if any(dec_vars[pm] > inc_vars[pm] for pm in risky):
                    reasons["rejected_decref_exceeds_incref"] += 1
                    results.append({"mod": mod, "fn": fn_name, "py_file": py_file, "pass": False, "reason": "decref_exceeds_incref"})
                else:
                    reasons["rejected_decref_order_unverified"] += 1
                    results.append({"mod": mod, "fn": fn_name, "py_file": py_file, "pass": False, "reason": "decref_order_unverified"})
            else:
                # Check for non-var decrefs? They contribute 0 to refDeltaExprFull (safe wrt params)
                if any(k in body_chunk for k in DECREF_NAMES):
                    reasons["pass_nonparam_decref_only"] += 1
                else:
                    reasons["pass_no_decref"] += 1
                results.append({"mod": mod, "fn": fn_name, "py_file": py_file, "pass": True, "reason": "ok"})
    return results, reasons


def emit_shards(passing: list[dict], max_shards: int | None = None) -> list[tuple[str, int, int]]:
    # Group by CWave module first so imports stay <= MAX_IMPORTS_PER_SHARD
    by_mod: dict[str, list[dict]] = {}
    for r in passing:
        by_mod.setdefault(r["mod"], []).append(r)
    mods = sorted(by_mod.keys())
    mod_groups = [mods[i : i + MAX_IMPORTS_PER_SHARD] for i in range(0, len(mods), MAX_IMPORTS_PER_SHARD)]
    if max_shards is not None:
        mod_groups = mod_groups[:max_shards]

    emitted: list[tuple[str, int, int]] = []
    for idx, grp in enumerate(mod_groups, 1):
        mod_name = f"RefSafeCerts{idx}"
        out_path = OUT_DIR / f"{mod_name}.lean"
        fns = [r for m in grp for r in by_mod[m]]
        lines = [
            "import PyLean.Registry",
            "import PyLean.CWP.Syntax",
            "import PyLean.Tier2.RefSafeSweep",
        ]
        for m in grp:
            lines.append(f"import PyLean.CWP.{m}")
        lines += [
            "",
            f"/-!",
            f"PyLean.Tier2.{mod_name} — Verified `RefSafeSweep.checkRefSafeFull` Certificates (Shard {idx}).",
            "",
            f"Certifies {len(fns)} real CPython 3.15.2 `CFunc`s across {len(grp)} `CWave` modules",
            f"({grp[0]} .. {grp[-1]}) with zero unmatched parameter decrefs via kernel",
            f"reduction (`by decide +kernel`, zero `native_decide`).",
            f"Generated by `scripts/tier2/sweep_refsafe.py`.",
            f"-/",
            "",
            f"namespace PyLean.Tier2.{mod_name}",
            "",
            "open PyLean.Registry",
            "open PyLean.CWP",
            "open PyLean.Tier2.RefSafeSweep",
            "",
            "",
        ]
        # Chunk into groups of 30 so `by rfl` stays way below default maxRecDepth (512).
        chunks = [fns[i : i + 30] for i in range(0, len(fns), 30)]
        for ci, ch in enumerate(chunks):
            lines.append(f"private def chunk_{ci} : List CFunc := [")
            for i, r in enumerate(ch):
                comma = "," if i + 1 < len(ch) else ""
                lines.append(f"  PyLean.CWP.{r['mod']}.{r['fn']}{comma}")
            lines.append("]")
            lines.append(f"private theorem chunk_{ci}_ok : ∀ fn ∈ chunk_{ci}, checkRefSafeFull fn = true := by")
            lines.append("  intro fn h")
            lines.append(f"  simp only [chunk_{ci}, List.mem_cons, List.not_mem_nil, or_false] at h")
            if len(ch) == 1:
                lines.append("  subst h; rfl")
            else:
                lines.append("  rcases h with " + " | ".join(["rfl"] * len(ch)) + " <;> rfl")
            lines.append("")
        concat_expr = f"chunk_{len(chunks) - 1}"
        for ci in range(len(chunks) - 2, -1, -1):
            concat_expr = f"chunk_{ci} ++ ({concat_expr})"
        lines += [
            f"def shardFns : List CFunc := {concat_expr}",
            "",
            f"def shard{idx}_refsafe_count : Nat := shardFns.length",
            "",
            f"def shard{idx}_refsafe_spec : Prop :=",
            f"  ∀ fn ∈ shardFns, checkRefSafeFull fn = true",
            "",
            f"theorem shard{idx}_refsafe_thm : shard{idx}_refsafe_spec := by",
            "  intro fn h",
            "  simp only [shardFns, List.mem_append] at h",
        ]
        if len(chunks) == 1:
            lines.append("  exact chunk_0_ok fn h")
        else:
            lines.append("  rcases h with " + " | ".join(f"h{ci}" for ci in range(len(chunks))))
            for ci in range(len(chunks)):
                lines.append(f"  · exact chunk_{ci}_ok fn h{ci}")
        lines += [
            "",
            "def entries : List Entry := [",
            f'  {{ id := "t2-gc-refsafe-shard-{idx}"',
            f'    pyFile := {json.dumps(grp[0])}',
            f'    pyFns := ["checkRefSafeFull_shard_{idx}"]',
            f'    statement := "All {len(fns)} CWave CFuncs in {grp[0]}..{grp[-1]} satisfy recursive RefSafeSweep.checkRefSafeFull"',
            f'    source := "lean/PyLean/Tier2/{mod_name}.lean"',
            "    status := .proven",
            f"    prop := ``shard{idx}_refsafe_spec",
            f"    thm := some ``shard{idx}_refsafe_thm }}",
            "]",
            "",
            f"end PyLean.Tier2.{mod_name}",
            "",
        ]
        out_path.write_text("\n".join(lines), encoding="utf-8")
        emitted.append((mod_name, len(grp), len(fns)))
    return emitted


def main() -> None:
    import argparse

    ap = argparse.ArgumentParser()
    ap.add_argument("--max-shards", type=int, default=None)
    args = ap.parse_args()

    results, reasons = scan_cwave_files()
    passing = [r for r in results if r["pass"]]
    rejected = [r for r in results if not r["pass"]]
    emitted = emit_shards(passing, max_shards=args.max_shards)
    summary = {
        "total_cwave_fns": len(results),
        "passing_fns": len(passing),
        "rejected_fns": len(rejected),
        "reasons": dict(reasons),
        "shards": [{"module": m, "cwave_files": nc, "fns": nf} for m, nc, nf in emitted],
        "rejected_sample": rejected[:25],
    }
    SUMMARY_PATH.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    print(f"REFSAVE_SWEEP: total={len(results)} pass={len(passing)} rejected={len(rejected)} reasons={dict(reasons)}")
    print(f"Emitted {len(emitted)} shards:")
    for m, nc, nf in emitted:
        print(f"  {m}: {nc} CWave files, {nf} CFuncs")
    print(f"Summary written to {SUMMARY_PATH}")


if __name__ == "__main__":
    main()
