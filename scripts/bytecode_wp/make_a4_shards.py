#!/usr/bin/env python3
"""make_a4_shards.py — Build strictly blind A4 repair shards from `weak`/`truth_fail` Lib rows.

STRICTLY NEVER extracts or writes function source code / bodies to blind shard files.
Only `id`, `py_file`, `name`, `signature`, and `docstring` are exposed to workers.
"""
from __future__ import annotations

import argparse
import dis
import inspect
import json
import math
import pathlib
import re
import sys
from typing import Any, Dict, List

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
HERE = pathlib.Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import bridge_gen  # type: ignore  # noqa: E402
import spec_filter  # type: ignore  # noqa: E402

SKIP_PREFIXES = (
    "Lib/idlelib/",
    "Lib/tkinter/",
    "Lib/turtle.py",
    "Lib/turtledemo/",
    "Lib/_pyrepl/",
    "Lib/curses/",
    "Lib/test/",
)


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--ckpt", default=str(REPO_ROOT / "coverage" / "spec_pipeline_checkpoint.jsonl"))
    ap.add_argument("--out-dir", default="/tmp/a4_shards")
    ap.add_argument("--shard-size", type=int, default=60)
    ap.add_argument("--max-shards", type=int, default=10)
    args = ap.parse_args()

    out_dir = pathlib.Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    for old in out_dir.glob("shard_*.json"):
        old.unlink()
    for old in out_dir.glob("meta_*.json"):
        old.unlink()

    wpt_txt = (
        (REPO_ROOT / "lean/PyLean/Bytecode/WPTactic.lean").read_text(encoding="utf-8")
        + (REPO_ROOT / "lean/PyLean/Bytecode/WPTacticExt.lean").read_text(encoding="utf-8")
    )
    handled = set(re.findall(r"\|\s*``Op\.(\w+)", wpt_txt)) | {"CACHE", "NOP", "NOT_TAKEN", "RESUME"}
    op_by_num = {v: k for k, v in dis.opmap.items()}

    candidates: List[tuple[str, int, str, Dict[str, Any]]] = []
    ckpt_rows = [
        json.loads(ln)
        for ln in pathlib.Path(args.ckpt).read_text(encoding="utf-8").splitlines()
        if ln.strip()
    ]
    for r in ckpt_rows:
        if r.get("status") not in ("weak", "truth_fail"):
            continue
        pf = r["py_file"]
        if any(pf.startswith(p) for p in SKIP_PREFIXES):
            continue
        nm = r["name"]
        fn, _ = bridge_gen.resolve_py_fn(pf, nm)
        if fn is None or not hasattr(fn, "__code__"):
            continue
        raw = fn.__code__.co_code
        n_words = len(raw) // 2
        if n_words > 150:
            continue
        ops = {op_by_num.get(raw[i], "NOP") for i in range(0, len(raw), 2)}
        if ops - handled:
            continue
        try:
            muts = spec_filter.generate_mutants(fn, max_mutants=16)
        except Exception:
            continue
        nt_total = sum(1 for m in muts if m.kind != "return_none")
        if nt_total == 0:
            continue
        try:
            sig = str(inspect.signature(fn))
        except Exception:
            sig = "(...)"
        doc = (inspect.getdoc(fn) or "")[:500]
        candidates.append((pf, n_words, nm, {
            "key": r["key"], "py_file": pf, "name": nm,
            "signature": sig, "docstring": doc,
            "prev_status": r.get("status", ""),
        }))

    candidates.sort(key=lambda x: (x[0], x[1], x[2]))
    cap = args.shard_size * args.max_shards
    selected = [x[3] for x in candidates[:cap]]
    num_shards = min(args.max_shards, math.ceil(len(selected) / args.shard_size)) if selected else 0

    for k in range(num_shards):
        chunk = selected[k * args.shard_size : (k + 1) * args.shard_size]
        idx = k + 1
        blind = [
            {"id": i, "py_file": x["py_file"], "name": x["name"], "signature": x["signature"], "docstring": x["docstring"]}
            for i, x in enumerate(chunk)
        ]
        meta = [
            {"id": i, "key": x["key"], "py_file": x["py_file"], "name": x["name"], "signature": x["signature"], "docstring": x["docstring"]}
            for i, x in enumerate(chunk)
        ]
        (out_dir / f"shard_{idx}.json").write_text(json.dumps(blind, indent=2), encoding="utf-8")
        (out_dir / f"meta_{idx}.json").write_text(json.dumps(meta, indent=2), encoding="utf-8")
        print(f"shard_{idx}: {len(chunk)} rows")

    print(f"A4_SHARDS_DONE: eligible={len(candidates)} selected={len(selected)} shards={num_shards}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
