#!/usr/bin/env python3
"""emit_c_wave.py — Emit verified C-WP entries into `lean/PyLean/CWP/CWave<N><sfx>.lean`
and update `lean/PyLean/CWP.lean` aggregator imports & `entries`.
"""
from __future__ import annotations

import argparse
import json
import pathlib
import re
from typing import Dict, List

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
CWP_DIR = REPO_ROOT / "lean" / "PyLean" / "CWP"
CWP_AGG = REPO_ROOT / "lean" / "PyLean" / "CWP.lean"


def base26(idx: int) -> str:
    """Bijective base-26 suffix: 0 -> a, 25 -> z, 26 -> aa, ..."""
    out = []
    n = idx
    while True:
        out.append(chr(ord("a") + (n % 26)))
        n = n // 26 - 1
        if n < 0:
            break
    return "".join(reversed(out))


def update_aggregator(new_mods: List[str]) -> None:
    text = CWP_AGG.read_text(encoding="utf-8")
    existing_imports = set(re.findall(r"^import\s+(PyLean\.CWP\.CWave\w+)\s*$", text, re.MULTILINE))
    existing_entries = set(re.findall(r"(PyLean\.CWP\.CWave\w+)\.entries", text))

    # Also support non-wave modules like PyLean.CWP.ASDL, PyLean.CWP.BytecodesBridge
    all_mods_imp = set(re.findall(r"^import\s+(PyLean\.CWP\.\w+)\s*$", text, re.MULTILINE))
    all_mods_ent = set(re.findall(r"(PyLean\.CWP\.\w+)\.entries", text))

    to_imp = [m for m in new_mods if m not in all_mods_imp]
    to_ent = [m for m in new_mods if m not in all_mods_ent]
    if not to_imp and not to_ent:
        return

    lines = text.splitlines()
    # Insert imports right after the last `import PyLean.CWP.` line
    last_imp = max(i for i, l in enumerate(lines) if l.startswith("import PyLean.CWP."))
    for offset, m in enumerate(to_imp, 1):
        lines.insert(last_imp + offset, f"import {m}")

    text2 = "\n".join(lines) + "\n"
    if to_ent:
        # Rebuild entries list cleanly
        m_blk = re.search(r"def entries : List Entry :=\s*\n([\s\S]*?)\n\nend PyLean\.CWP", text2)
        if m_blk:
            body = m_blk.group(1).strip()
            parts = [] if body == "[]" else [p.strip() for p in body.split("++") if p.strip()]
            for m in to_ent:
                ref = f"{m}.entries"
                if ref not in parts:
                    parts.append(ref)
            new_body = "  " + " ++\n  ".join(parts)
            text2 = text2[: m_blk.start(1)] + new_body + text2[m_blk.end(1) :]
    CWP_AGG.write_text(text2, encoding="utf-8")


def emit_wave(items: List[Dict], wave: int, max_per_file: int = 35, prefix: str = "CWave") -> List[str]:
    CWP_DIR.mkdir(parents=True, exist_ok=True)
    mods: List[str] = []
    # Deduplicate by id
    seen = set()
    uniq = []
    for it in items:
        if it["id"] not in seen:
            seen.add(it["id"])
            uniq.append(it)
    for chunk_idx in range(0, len(uniq), max_per_file):
        chunk = uniq[chunk_idx : chunk_idx + max_per_file]
        sfx = base26(chunk_idx // max_per_file)
        mod_short = f"{prefix}{wave}{sfx}"
        mod_full = f"PyLean.CWP.{mod_short}"
        out_path = CWP_DIR / f"{mod_short}.lean"
        header = (
            "import PyLean.Registry\n"
            "import PyLean.CWP.Syntax\n"
            "import PyLean.CWP.Semantics\n"
            "import PyLean.CWP.WP\n"
            "import PyLean.CWP.WPTactic\n"
            "import PyLean.CWP.WPExt\n"
            "import PyLean.CWP.WPLoop\n"
            "import PyLean.CWP.WPLoopV3\n\n"
            f"namespace {mod_full}\n\n"
            "open PyLean.Registry PyLean.CWP\n\n"
        )
        body = "\n".join(it["code"] for it in chunk)
        entries_block = "\ndef entries : List Entry := [\n" + ",\n".join(it["entry_lit"] for it in chunk) + "\n]\n"
        footer = f"\nend {mod_full}\n"
        out_path.write_text(header + body + entries_block + footer, encoding="utf-8")
        mods.append(mod_full)
        print(f"Wrote {out_path.relative_to(REPO_ROOT)} ({len(chunk)} entries)")
    update_aggregator(mods)
    return mods


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--wave", type=int, required=True)
    ap.add_argument("--in", dest="inp", required=True, help="JSON or JSONL of verified snippets")
    ap.add_argument("--max-per-file", type=int, default=35)
    ap.add_argument("--prefix", default="CWave")
    args = ap.parse_args()

    p = pathlib.Path(args.inp)
    raw = p.read_text(encoding="utf-8").strip()
    if p.suffix == ".jsonl":
        items = [json.loads(ln) for ln in raw.splitlines() if ln.strip()]
    else:
        items = json.loads(raw)
    emit_wave(items, wave=args.wave, max_per_file=args.max_per_file, prefix=args.prefix)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
