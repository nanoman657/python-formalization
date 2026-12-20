#!/usr/bin/env python3
"""bridge_gen.py — Automated E37 external-spec + bytecode_wp → Lean 4 module compiler.

Given a Python function (`Lib/foo.py::Bar.baz`) and optional E37-verified external
spec summary, mechanically emits a self-contained Lean 4 module containing:
  1. Exact CPython 3.15.2 `Code` definition (`extract_code.emit_code_def`).
  2. Multi-path WP `Prop` + `theorem ... := by ... bytecode_wp` (`gen_wp.render_wp_spec_and_proof`).
  3. `PyLean.Registry.Entry` wired to the generated `Prop` and theorem.
"""
from __future__ import annotations

import argparse
import dis
import hashlib
import importlib
import sys
import types
from pathlib import Path
from typing import Any, Callable, Optional, Tuple

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import extract_code
import gen_wp


def resolve_py_fn(py_file: str, qualname: str) -> Tuple[Optional[Callable[..., Any]], Optional[str]]:
    mod_name = py_file.removeprefix("Lib/").removesuffix(".py").replace("/", ".")
    if mod_name.endswith(".__init__"):
        mod_name = mod_name[:-9]
    try:
        obj: Any = importlib.import_module(mod_name)
    except Exception as e:
        return None, f"import_err:{type(e).__name__}:{e}"
    for part in qualname.split("."):
        if isinstance(obj, type):
            found = None
            for cls in obj.__mro__:
                if part in cls.__dict__:
                    found = cls.__dict__[part]
                    break
            if found is None:
                return None, f"attr_missing:{part}"
            if isinstance(found, property):
                obj = found.fget
            elif isinstance(found, (staticmethod, classmethod)):
                obj = found.__func__
            else:
                obj = found
        else:
            if not hasattr(obj, part):
                return None, f"attr_missing:{part}"
            obj = getattr(obj, part)
    if not callable(obj) or not hasattr(obj, "__code__"):
        return None, f"not_py_func:{type(obj).__name__}"
    return obj, None


def emit_lean_bridge_module(
    py_file: str,
    qualname: str,
    co: types.CodeType,
    namespace: str,
    *,
    has_external_spec: bool = True,
    external_spec_note: str = "",
    max_paths: int = 16,
    max_steps: int = 200,
) -> str:
    op_by_num = {v: k for k, v in dis.opmap.items()}
    elig, reason = gen_wp.is_phase1_eligible(co, op_by_num, has_external_spec=has_external_spec)
    if not elig:
        raise ValueError(f"{py_file}::{qualname} not eligible: {reason}")

    heap_consts = {
        i: f"k_{i}"
        for i, c in enumerate(co.co_consts)
        if not isinstance(c, (type(None), bool, int, float, str, bytes))
    }
    paths = gen_wp.explore_paths(co, op_by_num, heap_consts, max_paths=max_paths, max_steps=max_steps)
    gate = gen_wp.validate_paths_for_review(paths) if paths else "no_path"
    if gate is not None:
        raise ValueError(f"{py_file}::{qualname} failed review gate: {gate}")

    ident = extract_code.lean_ident(f"{py_file}_{qualname}")
    code_def_name = f"{ident}_code"
    spec_name = f"{ident}_spec"
    thm_name = f"{ident}_wp"
    sha = hashlib.sha256(co.co_code).hexdigest()[:16]

    # Emit Code literal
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
    )

    stmt_note = external_spec_note or f"Certified bytecode WP bridge for {py_file}:{qualname} ({len(paths)} paths, sha256={sha})."
    entry_block = (
        f"def entries : List Entry := [\n"
        f"  {{ id := {extract_code.lean_str(f'bytecode-wp-{ident}')}\n"
        f"    pyFile := {extract_code.lean_str(py_file)}\n"
        f"    pyFns := [{extract_code.lean_str(qualname)}]\n"
        f"    statement := {extract_code.lean_str(stmt_note)}\n"
        f"    source := {extract_code.lean_str(f'{py_file}:{qualname}')}\n"
        f"    status := .proven\n"
        f"    prop := ``{spec_name}\n"
        f"    thm := some ``{thm_name} }}\n"
        f"]\n"
    )

    return (
        f"import PyLean.Registry\n"
        f"import PyLean.Bytecode.WPDemo\n"
        f"import PyLean.Bytecode.WPTactic\n\n"
        f"namespace {namespace}\n\n"
        f"open PyLean.Registry\n"
        f"open PyLean.Bytecode\n"
        f"open PyLean.Bytecode.Uop\n"
        f"open PyLean.Bytecode.WP\n\n"
        f"set_option maxRecDepth 4096\n\n"
        f"{code_block}\n"
        f"{wp_block}\n"
        f"{entry_block}\n"
        f"end {namespace}\n"
    )


def main() -> None:
    ap = argparse.ArgumentParser(description="Emit a Lean 4 bytecode_wp bridge module for a Python function.")
    ap.add_argument("target", help="Target in the form Lib/path/to/file.py::qualname")
    ap.add_argument("--namespace", default="PyLean.Bytecode.GeneratedBridge")
    ap.add_argument("--out", help="Output .lean file path (prints to stdout if omitted)")
    ap.add_argument("--note", default="", help="Optional external-spec description")
    args = ap.parse_args()

    py_file, qualname = args.target.split("::", 1)
    fn, err = resolve_py_fn(py_file, qualname)
    if fn is None:
        raise SystemExit(f"Failed to resolve {args.target}: {err}")
    lean_src = emit_lean_bridge_module(
        py_file, qualname, fn.__code__, args.namespace, external_spec_note=args.note
    )
    if args.out:
        Path(args.out).write_text(lean_src, encoding="utf-8")
        print(f"Wrote {args.out} ({len(lean_src)} bytes)")
    else:
        print(lean_src)


if __name__ == "__main__":
    main()
