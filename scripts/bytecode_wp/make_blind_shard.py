#!/usr/bin/env python3
"""make_blind_shard.py — Create disjoint blind spec-proposal shards from Lib todo rows.

STRICTLY NEVER extracts or writes function source code / bodies to blind shard files.
Only `id`, `key`, `py_file`, `name`, `signature`, and `docstring` are exposed to workers.
"""
from __future__ import annotations

import argparse
import csv
import glob
import inspect
import json
import sys
from collections import defaultdict
from pathlib import Path
from typing import Dict, List, Set, Tuple

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import bridge_gen
import spec_filter

GUI_OR_LOW_YIELD_PREFIXES = (
    "Lib/idlelib/",
    "Lib/tkinter/",
    "Lib/turtle.py",
    "Lib/turtledemo/",
    "Lib/_pyrepl/",
    "Lib/curses/",
    "Lib/test/",
    "Lib/ensurepip/",
    "Lib/venv/",
    "Lib/antigravity.py",
    "Lib/this.py",
)

# High-value pure-stdlib modules to prioritize in early waves
PRIORITY_PREFIXES = (
    "Lib/bisect.py",
    "Lib/heapq.py",
    "Lib/fnmatch.py",
    "Lib/ipaddress.py",
    "Lib/colorsys.py",
    "Lib/stat.py",
    "Lib/textwrap.py",
    "Lib/difflib.py",
    "Lib/posixpath.py",
    "Lib/ntpath.py",
    "Lib/genericpath.py",
    "Lib/urllib/parse.py",
    "Lib/urllib/error.py",
    "Lib/base64.py",
    "Lib/quopri.py",
    "Lib/calendar.py",
    "Lib/fractions.py",
    "Lib/decimal.py",
    "Lib/statistics.py",
    "Lib/functools.py",
    "Lib/operator.py",
    "Lib/collections/",
    "Lib/string/",
    "Lib/string.py",
    "Lib/html/",
    "Lib/csv.py",
    "Lib/configparser.py",
    "Lib/json/",
    "Lib/re/",
    "Lib/shlex.py",
    "Lib/getopt.py",
    "Lib/argparse.py",
    "Lib/pathlib/",
    "Lib/email/",
    "Lib/datetime.py",
    "Lib/_pydatetime.py",
    "Lib/_strptime.py",
    "Lib/graphlib.py",
    "Lib/enum.py",
    "Lib/dataclasses.py",
    "Lib/copy.py",
    "Lib/pprint.py",
    "Lib/reprlib.py",
    "Lib/numbers.py",
    "Lib/ast.py",
    "Lib/tokenize.py",
    "Lib/keyword.py",
    "Lib/symtable.py",
    "Lib/zipimport.py",
    "Lib/tarfile.py",
    "Lib/zipfile/",
    "Lib/gzip.py",
    "Lib/bz2.py",
    "Lib/lzma.py",
    "Lib/hmac.py",
    "Lib/secrets.py",
    "Lib/uuid.py",
    "Lib/struct.py",
    "Lib/codecs.py",
    "Lib/locale.py",
    "Lib/tomllib/",
    "Lib/zoneinfo/",
    "Lib/mimetypes.py",
    "Lib/netrc.py",
    "Lib/mailbox.py",
    "Lib/inspect.py",
    "Lib/pyclbr.py",
    "Lib/logging/",
)


def file_sort_key(py_file: str) -> Tuple[int, str]:
    if any(py_file.startswith(p) for p in GUI_OR_LOW_YIELD_PREFIXES):
        return (2, py_file)
    for idx, p in enumerate(PRIORITY_PREFIXES):
        if py_file.startswith(p):
            return (0, f"{idx:03d}:{py_file}")
    return (1, py_file)


def load_checkpoint_keys(ckpt_path: Path) -> Set[str]:
    done: Set[str] = set()
    if not ckpt_path.exists():
        return done
    with open(ckpt_path, encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            try:
                rec = json.loads(line)
                if "key" in rec:
                    done.add(rec["key"])
            except Exception:
                continue
    return done


def load_lib_todo_grouped(repo_root: Path, done_keys: Set[str]) -> Dict[str, List[Tuple[str, str]]]:
    by_file: Dict[str, List[Tuple[str, str]]] = defaultdict(list)
    seen: Set[str] = set()
    for p in sorted(glob.glob(str(repo_root / "coverage/methods/Lib__*.tsv"))):
        with open(p, encoding="utf-8") as f:
            for row in csv.DictReader(f, delimiter="\t"):
                if row.get("status") != "todo":
                    continue
                pf, nm = row["file"], row["name"]
                key = f"{pf}::{nm}"
                if key in done_keys or key in seen:
                    continue
                seen.add(key)
                by_file[pf].append((pf, nm))
    return by_file


def trim_docstring(doc: str, max_chars: int) -> str:
    if max_chars <= 0 or len(doc) <= max_chars:
        return doc
    lines = doc.splitlines()
    raises_lines = [
        ln.strip() for ln in lines
        if any(tok in ln.lower() for tok in ("raises", ":raise", "valueerror", "typeerror", "keyerror", "indexerror", "oserror", "attributeerror"))
    ]
    head = doc[:max_chars]
    # Trim cleanly at last newline/space if reasonable
    cut = max(head.rfind("\n"), head.rfind(". "))
    if cut >= max_chars // 2:
        head = head[: cut + 1].rstrip()
    extra = ""
    if raises_lines:
        kept = []
        used = 0
        for rl in raises_lines:
            if rl in head or used + len(rl) > 180:
                continue
            kept.append(rl)
            used += len(rl) + 1
        if kept:
            extra = "\n" + "\n".join(kept)
    return head + extra + "\n...[trimmed]"


def extract_blind_meta(pf: str, nm: str, max_doc_chars: int = 1200) -> Dict[str, str]:
    fn, err = bridge_gen.resolve_py_fn(pf, nm)
    if fn is None:
        return {
            "key": f"{pf}::{nm}",
            "py_file": pf,
            "name": nm,
            "signature": "",
            "docstring": "",
            "resolve_err": err or "unknown",
        }
    try:
        sig = str(inspect.signature(fn))
    except Exception:
        sig = "(...)"
    try:
        doc = inspect.getdoc(fn) or ""
    except Exception:
        doc = ""
    doc = trim_docstring(doc, max_doc_chars)
    return {
        "key": f"{pf}::{nm}",
        "py_file": pf,
        "name": nm,
        "signature": sig,
        "docstring": doc,
        "resolve_err": "",
    }


def load_nt0_rows(ckpt_path: Path) -> List[Tuple[str, str]]:
    out: List[Tuple[str, str]] = []
    if not ckpt_path.exists():
        return out
    seen: Set[str] = set()
    with open(ckpt_path, encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            rec = json.loads(line)
            if rec.get("status") == "skip" and rec.get("reason") == "e37_no_nontrivial_mutants":
                k = rec["key"]
                if k not in seen:
                    seen.add(k)
                    out.append((rec["py_file"], rec["name"]))
    return out


def main() -> None:
    import math

    ap = argparse.ArgumentParser(description="Create blind JSON shards for Lib todo rows.")
    ap.add_argument("--repo-root", default="/tmp/bytecode-wp-wt")
    ap.add_argument("--checkpoint", default="coverage/spec_pipeline_checkpoint.jsonl")
    ap.add_argument("--num-shards", type=int, default=4, help="0 = auto ceil(len/shard_size) in --reprocess-nt0 mode")
    ap.add_argument("--shard-size", type=int, default=60)
    ap.add_argument("--out-dir", required=True)
    ap.add_argument("--exclude-files", nargs="*", default=[], help="Optional py_file prefixes to skip")
    ap.add_argument("--skip-nt0", action="store_true", help="Pre-filter rows with zero non-trivial E37 AST mutants")
    ap.add_argument("--reprocess-nt0", action="store_true", help="Shard previously skipped e37_no_nontrivial_mutants rows now unlocked by spec_filter")
    ap.add_argument("--max-doc-chars", type=int, default=1200, help="Truncate docstrings to this many chars (preserving Raises lines)")
    args = ap.parse_args()

    repo_root = Path(args.repo_root).resolve()
    ckpt_path = Path(args.checkpoint)
    if not ckpt_path.is_absolute():
        ckpt_path = repo_root / ckpt_path
    out_dir = Path(args.out_dir).resolve()
    out_dir.mkdir(parents=True, exist_ok=True)

    done_keys = load_checkpoint_keys(ckpt_path)
    if args.reprocess_nt0:
        by_file: Dict[str, List[Tuple[str, str]]] = defaultdict(list)
        for pf, nm in load_nt0_rows(ckpt_path):
            by_file[pf].append((pf, nm))
        sorted_files = sorted(by_file.keys(), key=file_sort_key)
        target_total = args.num_shards * args.shard_size if args.num_shards > 0 else 10**9
        require_nt = True
    else:
        by_file = load_lib_todo_grouped(repo_root, done_keys)
        sorted_files = sorted(by_file.keys(), key=file_sort_key)
        target_total = args.num_shards * args.shard_size
        require_nt = args.skip_nt0

    selected_meta: List[Dict] = []
    skipped_unresolvable: List[Dict] = []
    skipped_nt0: List[Dict] = []

    for pf in sorted_files:
        if any(pf.startswith(ex) for ex in args.exclude_files):
            continue
        for f_pf, nm in by_file[pf]:
            if len(selected_meta) >= target_total:
                break
            info = extract_blind_meta(f_pf, nm, max_doc_chars=args.max_doc_chars)
            if info["resolve_err"]:
                skipped_unresolvable.append(info)
                continue
            if require_nt:
                fn, _ = bridge_gen.resolve_py_fn(f_pf, nm)
                muts = spec_filter.generate_mutants(fn, max_mutants=16) if fn is not None else []
                nt_total = sum(1 for m in muts if m.kind != "return_none")
                if nt_total == 0:
                    skipped_nt0.append({
                        "key": info["key"],
                        "py_file": f_pf,
                        "name": nm,
                        "reason": "e37_no_nontrivial_mutants",
                    })
                    continue
            selected_meta.append(info)
        if len(selected_meta) >= target_total:
            break

    num_shards = args.num_shards if args.num_shards > 0 else math.ceil(len(selected_meta) / args.shard_size)
    # Partition into num_shards disjoint shards
    shards_written = 0
    for k in range(num_shards):
        chunk = selected_meta[k * args.shard_size : (k + 1) * args.shard_size]
        if not chunk:
            break
        blind_items = []
        meta_items = []
        for idx, item in enumerate(chunk):
            blind_items.append({
                "id": idx,
                "py_file": item["py_file"],
                "name": item["name"],
                "signature": item["signature"],
                "docstring": item["docstring"],
            })
            meta_items.append({
                "id": idx,
                "key": item["key"],
                "py_file": item["py_file"],
                "name": item["name"],
                "signature": item["signature"],
                "docstring": item["docstring"],
            })
        shard_idx = k + 1
        (out_dir / f"shard_{shard_idx}.json").write_text(
            json.dumps(blind_items, indent=2), encoding="utf-8"
        )
        (out_dir / f"meta_{shard_idx}.json").write_text(
            json.dumps(meta_items, indent=2), encoding="utf-8"
        )
        shards_written += 1
        files_in_shard = sorted({x["py_file"] for x in chunk})
        print(f"shard_{shard_idx}: {len(chunk)} rows across {len(files_in_shard)} files ({files_in_shard[:3]}{'...' if len(files_in_shard)>3 else ''})")

    if skipped_unresolvable:
        (out_dir / "unresolvable.json").write_text(
            json.dumps(skipped_unresolvable, indent=2), encoding="utf-8"
        )
        print(f"unresolvable skipped: {len(skipped_unresolvable)} (saved to unresolvable.json)")

    if args.reprocess_nt0:
        (out_dir / "still_nt0.json").write_text(
            json.dumps(skipped_nt0, indent=2), encoding="utf-8"
        )
        print(f"still_nt0 remaining: {len(skipped_nt0)} (saved to still_nt0.json)")
    elif args.skip_nt0:
        (out_dir / "pre_filtered_nt0.json").write_text(
            json.dumps(skipped_nt0, indent=2), encoding="utf-8"
        )
        print(f"pre_filtered_nt0 skipped: {len(skipped_nt0)} (saved to pre_filtered_nt0.json)")

    print(
        f"Total source candidates: {sum(len(v) for v in by_file.values())} | "
        f"already checkpointed: {len(done_keys)} | "
        f"shards written: {shards_written} ({len(selected_meta)} rows)"
    )


if __name__ == "__main__":
    main()
