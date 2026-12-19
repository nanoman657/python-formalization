#!/usr/bin/env python3
"""batch_lib_pipeline.py — Resumable, checkpointed batch runner over all Lib todo rows.

Reads `coverage/methods/Lib__*.tsv`, filters `status == todo`, and for each row runs:
  1. Python 3.15 resolution (`bridge_gen.resolve_py_fn`)
  2. `gen_wp.is_phase1_eligible` + `explore_paths` + `validate_paths_for_review`
  3. Optional Lean bridge emission (`--emit-dir`)

Progress is appended to a JSONL checkpoint file so runs can be interrupted and resumed
without repeating completed rows.
"""
from __future__ import annotations

import argparse
import csv
import dis
import glob
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import bridge_gen
import gen_wp


def load_lib_todo_rows(repo_root: Path) -> list[tuple[str, str]]:
    rows = []
    for p in sorted(glob.glob(str(repo_root / "coverage/methods/Lib__*.tsv"))):
        with open(p, encoding="utf-8") as f:
            for row in csv.DictReader(f, delimiter="\t"):
                if row.get("status") == "todo":
                    rows.append((row["file"], row["name"]))
    return rows


def main() -> None:
    ap = argparse.ArgumentParser(description="Resumable batch pipeline over Lib todo rows.")
    ap.add_argument("--repo-root", default=".", help="Repository root containing coverage/methods/")
    ap.add_argument("--checkpoint", default="", help="JSONL checkpoint file for resume")
    ap.add_argument("--limit", type=int, default=0, help="Max rows to process (0 = all)")
    ap.add_argument("--has-external-spec", action="store_true", help="Treat rows as backed by external specs")
    ap.add_argument("--emit-dir", default="", help="Optional directory to write generated .lean bridge files")
    args = ap.parse_args()

    repo_root = Path(args.repo_root).resolve()
    rows = load_lib_todo_rows(repo_root)
    done_keys: set[str] = set()
    ckpt_path = Path(args.checkpoint) if args.checkpoint else None
    if ckpt_path and ckpt_path.exists():
        for line in ckpt_path.read_text(encoding="utf-8").splitlines():
            if line.strip():
                rec = json.loads(line)
                done_keys.add(rec["key"])

    op_by_num = {v: k for k, v in dis.opmap.items()}
    emit_dir = Path(args.emit_dir) if args.emit_dir else None
    if emit_dir:
        emit_dir.mkdir(parents=True, exist_ok=True)

    processed = resolved = eligible = passed = emitted = 0
    ckpt_f = open(ckpt_path, "a", encoding="utf-8") if ckpt_path else None
    try:
        for pf, nm in rows:
            key = f"{pf}::{nm}"
            if key in done_keys:
                continue
            if args.limit and processed >= args.limit:
                break
            processed += 1
            fn, err = bridge_gen.resolve_py_fn(pf, nm)
            if fn is None:
                rec = {"key": key, "status": "resolve_fail", "detail": err}
            else:
                resolved += 1
                co = fn.__code__
                elig, reason = gen_wp.is_phase1_eligible(
                    co, op_by_num, has_external_spec=args.has_external_spec
                )
                if not elig:
                    rec = {"key": key, "status": "ineligible", "detail": reason}
                else:
                    eligible += 1
                    heap_consts = {
                        i: f"k_{i}"
                        for i, c in enumerate(co.co_consts)
                        if not isinstance(c, (type(None), bool, int, float, str, bytes))
                    }
                    paths = gen_wp.explore_paths(co, op_by_num, heap_consts, max_paths=16, max_steps=200)
                    gate = gen_wp.validate_paths_for_review(paths) if paths else "no_path(16,200)"
                    if gate is not None:
                        rec = {"key": key, "status": "gate_fail", "detail": gate, "paths": len(paths)}
                    else:
                        passed += 1
                        rec = {"key": key, "status": "pass", "paths": len(paths)}
                        if emit_dir is not None:
                            try:
                                lean_src = bridge_gen.emit_lean_bridge_module(
                                    pf, nm, co, "PyLean.Bytecode.GeneratedBridge",
                                    has_external_spec=args.has_external_spec,
                                )
                                out_name = key.replace("/", "_").replace("::", "__").replace(".", "_") + ".lean"
                                (emit_dir / out_name).write_text(lean_src, encoding="utf-8")
                                emitted += 1
                            except Exception as e:
                                rec["emit_err"] = str(e)
            if ckpt_f is not None:
                ckpt_f.write(json.dumps(rec) + "\n")
    finally:
        if ckpt_f is not None:
            ckpt_f.close()

    print(
        f"Batch complete: total_todo={len(rows)} processed={processed} "
        f"resolved={resolved} eligible={eligible} gate_pass={passed} emitted={emitted}"
    )


if __name__ == "__main__":
    main()
