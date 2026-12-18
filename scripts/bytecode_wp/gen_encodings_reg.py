#!/usr/bin/env python3
"""Generate lean/PyLean/Bytecode/EncodingsReg.lean from EncodingsData.lean."""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
DATA_FILE = ROOT / "lean/PyLean/Bytecode/EncodingsData.lean"
OUT_FILE = ROOT / "lean/PyLean/Bytecode/EncodingsReg.lean"

ENTRY_RE = re.compile(
    r'^def (entry_([A-Za-z0-9_]+)) : CharmapCodecEntry where\n'
    r'(?:.*\n)*?'
    r'  pyFile := "([^"]+)"',
    re.MULTILINE,
)


def main() -> None:
    text = DATA_FILE.read_text(encoding="utf-8")
    matches = ENTRY_RE.findall(text)
    if len(matches) != 70:
        raise SystemExit(f"expected 70 entries in {DATA_FILE}, found {len(matches)}")

    lines: list[str] = [
        "import PyLean.Registry",
        "import PyLean.Bytecode.EncodingsData",
        "import PyLean.Bytecode.EncodingsWP",
        "",
        "/-!",
        "Registry entries (`70 × 5 = 350` CPython 3.15.2 charmap codec functions) linking",
        "`PyLean.Bytecode.EncodingsWP` to `coverage/registry.tsv` and",
        "`coverage/methods/Lib__encodings__*.py.tsv`.",
        "Generated mechanically by `scripts/bytecode_wp/gen_encodings_reg.py`.",
        "-/",
        "",
        "namespace PyLean.Bytecode.EncodingsReg",
        "",
        "open PyLean.Registry",
        "open PyLean.Bytecode.Encodings",
        "open PyLean.Bytecode.EncodingsWP",
        "",
    ]

    for entry_def, mod_name, _py_file in matches:
        lines.extend([
            f"def CharmapSpec_{mod_name} : Prop := CharmapCodecSpec {entry_def}",
            "",
            f"theorem charmapSpec_{mod_name}_proven : CharmapSpec_{mod_name} :=",
            "  MatchesTemplate.toSpec ⟨rfl, rfl, rfl, rfl, fun _ => rfl⟩",
            "",
        ])

    lines.append("def entries : List Entry := [")
    for idx, (_entry_def, mod_name, py_file) in enumerate(matches):
        entry_id = "bcencodings-" + mod_name.replace("_", "-")
        comma = "," if idx + 1 < len(matches) else ""
        lines.extend([
            f'  {{ id := "{entry_id}", pyFile := "{py_file}"',
            '    pyFns := ["Codec.encode", "Codec.decode", "IncrementalEncoder.encode", "IncrementalDecoder.decode", "getregentry"]',
            f'    statement := "CPython 3.15.2 bytecode WP over evalFrame/runLoop for {py_file} covering Codec.encode, Codec.decode, IncrementalEncoder.encode, IncrementalDecoder.decode, and getregentry via MatchesTemplate."',
            f'    source := "{py_file} (CPython 3.15.2 bytecode WP)"',
            f'    status := .proven, prop := ``CharmapSpec_{mod_name}, thm := some ``charmapSpec_{mod_name}_proven }}{comma}',
        ])
    lines.extend([
        "]",
        "",
        "end PyLean.Bytecode.EncodingsReg",
        "",
    ])

    OUT_FILE.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote {OUT_FILE} ({len(matches)} entries)")


if __name__ == "__main__":
    main()
