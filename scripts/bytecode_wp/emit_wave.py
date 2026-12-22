#!/usr/bin/env python3
"""emit_wave.py — Emit Lean 4 Wave<N>.lean module(s) from verified eval_shard summaries
and wire them into lean/PyLean/BytecodeWP.lean.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import sys
from pathlib import Path
from typing import Dict, List, Set

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import bridge_gen
import dis
import extract_code
import gen_wp

FORBIDDEN_WORDS = (
    "sorry", "admit", "axiom", "native_decide", "bv_decide",
    "ofReduceBool", "implemented_by", "extern",
)


def sanitize_statement(s: str) -> str:
    for w in FORBIDDEN_WORDS:
        s = re.sub(rf"\b{w}\b", f"[{w}]", s, flags=re.IGNORECASE)
    return s


def existing_wave_keys(bc_dir: Path) -> Set[str]:
    keys: Set[str] = set()
    for p in sorted(bc_dir.glob("Wave*.lean")):
        txt = p.read_text(encoding="utf-8")
        for m in re.finditer(r'source := "([^"]+)"', txt):
            src = m.group(1)
            if ":" in src:
                pf, nm = src.split(":", 1)
                keys.add(f"{pf}::{nm}")
    return keys


def emit_single_fn_items(
    prefix: str,
    py_file: str,
    qualname: str,
    co,
    nt_killed: int,
    nt_total: int,
    *,
    v3: bool = False,
) -> tuple[str, str]:
    op_by_num = {v: k for k, v in dis.opmap.items()}
    heap_consts = {
        i: f"k_{i}"
        for i, c in enumerate(co.co_consts)
        if not isinstance(c, (type(None), bool, int, float, str, bytes))
    }
    paths = gen_wp.explore_paths(co, op_by_num, heap_consts, max_paths=16, max_steps=200)
    if v3 and paths:
        paths = gen_wp.compact_paths(paths)
    gate = gen_wp.validate_paths_for_review(paths) if paths else "no_path"
    if gate is not None:
        raise ValueError(f"{py_file}::{qualname} failed gate: {gate}")

    ident = f"{prefix}_{extract_code.lean_ident(f'{py_file}_{qualname}')}"
    code_def_name = f"{ident}_code"
    spec_name = f"{ident}_spec"
    thm_name = f"{ident}_wp"
    sha = hashlib.sha256(co.co_code).hexdigest()[:16]

    consts_lean = [
        heap_consts[i] if i in heap_consts else extract_code.lean_val(c)
        for i, c in enumerate(co.co_consts)
    ]
    names_lean = [extract_code.lean_str(n) for n in co.co_names]
    locals_lean = [extract_code.lean_str(n) for n in extract_code.localsplus_list(co)]
    raw = co.co_code
    instr_items = []
    for i in range(0, len(raw), 2):
        op_num, arg = raw[i], raw[i + 1]
        op_name = op_by_num.get(op_num, "NOP")
        instr_items.append(f"{{ op := .{op_name}, arg := {arg} }}")

    heap_params = [heap_consts[i] for i in sorted(heap_consts.keys())]
    param_sig = "".join(f" ({p} : Val)" for p in heap_params)

    exct_items = [str(b) for b in co.co_exceptiontable]

    code_block = (
        f"def {code_def_name}{param_sig} : Code :=\n"
        f"{{\n"
        f"  name := {extract_code.lean_str(co.co_name)}\n"
        f"  qualname := {extract_code.lean_str(qualname)}\n"
        f"  flags := {co.co_flags}\n"
        f"  argcount := {co.co_argcount}\n"
        f"  posonlyargcount := {co.co_posonlyargcount}\n"
        f"  kwonlyargcount := {co.co_kwonlyargcount}\n"
        f"  nlocalsplus := {len(locals_lean)}\n"
        f"  ncellvars := {len(co.co_cellvars)}\n"
        f"  nfreevars := {len(co.co_freevars)}\n"
        f"  stacksize := {co.co_stacksize}\n"
        f"  consts := #[{', '.join(consts_lean)}]\n"
        f"  names := #[{', '.join(names_lean)}]\n"
        f"  localsplusnames := #[{', '.join(locals_lean)}]\n"
        f"  instrs := #[{', '.join(instr_items)}]\n"
        f"  exceptiontable := #[{', '.join(exct_items)}]\n"
        f"}}\n"
    )

    wp_block = gen_wp.render_wp_spec_and_proof(
        spec_name=spec_name,
        thm_name=thm_name,
        code_def=code_def_name,
        heap_params=heap_params,
        paths=paths,
        tactic="bytecode_wp_v3" if v3 else "bytecode_wp",
    )

    stmt = sanitize_statement(
        f"Certified bytecode WP with E37 blind external spec ({nt_killed}/{nt_total} non-trivial mutants killed, {len(paths)} paths, sha256={sha})."
    )
    entry_id = f"bytecode-wp-{prefix}-{extract_code.lean_ident(f'{py_file}_{qualname}')}".replace("_", "-")
    entry_block = (
        f"  {{ id := {extract_code.lean_str(entry_id)}\n"
        f"    pyFile := {extract_code.lean_str(py_file)}\n"
        f"    pyFns := [{extract_code.lean_str(qualname)}]\n"
        f"    statement := {extract_code.lean_str(stmt)}\n"
        f"    source := {extract_code.lean_str(f'{py_file}:{qualname}')}\n"
        f"    status := .proven\n"
        f"    prop := ``{spec_name}\n"
        f"    thm := some ``{thm_name} }}"
    )
    return code_block + "\n" + wp_block, entry_block


def wire_into_bytecode_wp(umbrella_path: Path, modules: List[str]) -> None:
    txt = umbrella_path.read_text(encoding="utf-8")
    for mod in modules:
        imp = f"import PyLean.Bytecode.{mod}"
        if imp not in txt:
            # Insert after last import line
            lines = txt.splitlines()
            last_imp = max(i for i, l in enumerate(lines) if l.startswith("import "))
            lines.insert(last_imp + 1, imp)
            txt = "\n".join(lines) + "\n"
        app = f"PyLean.Bytecode.{mod}.entries"
        if app not in txt:
            txt = txt.replace(
                "  PyLean.Bytecode.DomainBridges.entries",
                "  PyLean.Bytecode.DomainBridges.entries ++\n  " + app,
            )
    umbrella_path.write_text(txt, encoding="utf-8")


def _chunk_suffix(ci: int) -> str:
    """Bijective base-26 lowercase suffix: 0->'a', ..., 25->'z', 26->'aa', 27->'ab', ..."""
    chars: List[str] = []
    n = ci
    while True:
        chars.append(chr(ord("a") + (n % 26)))
        n = n // 26 - 1
        if n < 0:
            break
    return "".join(reversed(chars))


def main() -> None:
    ap = argparse.ArgumentParser(description="Emit Lean Wave<N>.lean module(s) from verified summaries.")
    ap.add_argument("--repo-root", default="/tmp/bytecode-wp-wt")
    ap.add_argument("--wave", type=int, required=True)
    ap.add_argument("--summaries", nargs="+", required=True)
    ap.add_argument("--max-per-file", type=int, default=30)
    ap.add_argument("--v3", action="store_true", help="Import WPTacticExt, compact paths, and use bytecode_wp_v3")
    args = ap.parse_args()

    repo_root = Path(args.repo_root).resolve()
    bc_dir = repo_root / "lean/PyLean/Bytecode"
    umbrella = repo_root / "lean/PyLean/BytecodeWP.lean"
    already = existing_wave_keys(bc_dir)

    candidates: List[Dict] = []
    seen: Set[str] = set()
    for sp in args.summaries:
        data = json.loads(Path(sp).read_text(encoding="utf-8"))
        for r in data.get("rows", []):
            if not (r.get("strong") and r.get("lean_verified")):
                continue
            k = r["key"]
            if k in already or k in seen:
                continue
            seen.add(k)
            candidates.append(r)

    if not candidates:
        print(f"Wave {args.wave}: 0 new Lean-verified functions to emit.")
        return

    chunks = [candidates[i : i + args.max_per_file] for i in range(0, len(candidates), args.max_per_file)]
    emitted_mods: List[str] = []
    total_emitted = 0

    for ci, chunk in enumerate(chunks):
        suffix = "" if len(chunks) == 1 else _chunk_suffix(ci)
        mod_name = f"Wave{args.wave}{suffix}"
        ns = f"PyLean.Bytecode.{mod_name}"
        prefix = f"w{args.wave}{suffix}"

        defs_blocks: List[str] = []
        entry_blocks: List[str] = []
        used_ids: Set[str] = set()

        for r in chunk:
            fn, err = bridge_gen.resolve_py_fn(r["py_file"], r["name"])
            if fn is None:
                continue
            try:
                d_blk, e_blk = emit_single_fn_items(
                    prefix, r["py_file"], r["name"], fn.__code__,
                    r.get("nt_killed", 0), r.get("nt_total", 0),
                    v3=args.v3,
                )
            except Exception as e:
                print(f"  WARN skipped {r['key']}: {e}")
                continue
            # Ensure unique entry id inside file
            m = re.search(r'id := "([^"]+)"', e_blk)
            if m and m.group(1) in used_ids:
                continue
            if m:
                used_ids.add(m.group(1))
            defs_blocks.append(d_blk)
            entry_blocks.append(e_blk)

        if not entry_blocks:
            continue

        out_path = bc_dir / f"{mod_name}.lean"
        tac_imp = "import PyLean.Bytecode.WPTacticExt\n" if args.v3 else "import PyLean.Bytecode.WPTactic\n"
        tac_label = "bytecode_wp_v3" if args.v3 else "bytecode_wp"
        src = (
            "import PyLean.Registry\n"
            "import PyLean.Bytecode.WPDemo\n"
            f"{tac_imp}\n"
            f"/-!\nWave {args.wave} ({mod_name}): {len(entry_blocks)} CPython 3.15.2 functions passing\n"
            f"blind external-spec truth check, E37 mutation filter, and Lean `{tac_label}` kernel verification.\n"
            "Generated mechanically by `scripts/bytecode_wp/emit_wave.py`.\n-/\n\n"
            f"namespace {ns}\n\n"
            "open PyLean.Registry\n"
            "open PyLean.Bytecode\n"
            "open PyLean.Bytecode.Uop\n"
            "open PyLean.Bytecode.WP\n\n"
            "set_option maxRecDepth 4096\n\n"
            + "\n\n".join(defs_blocks)
            + "\n\ndef entries : List Entry := [\n"
            + ",\n".join(entry_blocks)
            + "\n]\n\n"
            f"end {ns}\n"
        )
        out_path.write_text(src, encoding="utf-8")
        emitted_mods.append(mod_name)
        total_emitted += len(entry_blocks)
        print(f"Wrote {out_path} ({len(entry_blocks)} functions)")

    if emitted_mods:
        wire_into_bytecode_wp(umbrella, emitted_mods)
        print(f"Wired {emitted_mods} into {umbrella} (total emitted: {total_emitted})")


if __name__ == "__main__":
    main()
