#!/usr/bin/env python3
"""reemit_wave16_exct.py — Part 1b: Re-verify & re-emit Wave1..16 rows with non-empty co_exceptiontable.

Modes:
  --verify-only --stream-jsonl <path> [--workers 2] [--batch-size 16] [--lean-timeout 30]
      Resolves all Wave1..16 entries whose real CPython 3.15.2 `co_exceptiontable` is
      non-empty (621 rows across 145 files) and re-verifies them via `reverify_deferred.check_batch`
      (which uses the fixed `bridge_gen.py` emitting real `exceptiontable := #[...]`).
  --apply --stream-jsonl <path> [--modified-out <path>]
      Rewrites affected Wave1..16 files:
        - Unaffected functions (`co_exceptiontable == b""`): kept verbatim.
        - Affected functions with `ok == True`: re-emitted with real `exceptiontable := #[...]`.
        - Affected functions with `ok == False`: dropped from the Wave file (and unwired if empty).
      Updates `coverage/spec_pipeline_checkpoint.jsonl` atomically for `ok == False` rows.
"""
from __future__ import annotations

import argparse
import collections
import concurrent.futures
import json
import os
import pathlib
import re
import sys
import threading
import time
from typing import Any, Dict, List, Optional, Tuple

HERE = pathlib.Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import bridge_gen  # noqa: E402
import emit_wave  # noqa: E402
import reverify_deferred  # noqa: E402

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
BC_DIR = REPO_ROOT / "lean" / "PyLean" / "Bytecode"
UMBRELLA = REPO_ROOT / "lean" / "PyLean" / "BytecodeWP.lean"
CKPT_PATH = REPO_ROOT / "coverage" / "spec_pipeline_checkpoint.jsonl"

WAVE_RE = re.compile(r"^Wave(\d+)")
ENTRY_START_RE = re.compile(r'^\s+\{ id := "([^"]+)"')
CODE_DEF_RE = re.compile(r"^def (\S+)_code\b")
NT_RE = re.compile(r"\((\d+)/(\d+) non-trivial mutants killed")


def parse_wave_file(path: pathlib.Path) -> Tuple[str, str, List[Tuple[str, str]], List[Tuple[str, str, Dict[str, Any]]]]:
    """Parse a uniform Wave*.lean file into (header, prefix, defs_list, entries_list).

    defs_list: [(ident, block_text)]
    entries_list: [(entry_id, entry_block_text, meta)]
    """
    txt = path.read_text(encoding="utf-8")
    mod_name = path.stem
    prefix = "w" + mod_name[4:]

    marker = "\ndef entries : List Entry := [\n"
    m_pos = txt.find(marker)
    if m_pos < 0:
        raise ValueError(f"{path}: missing `def entries : List Entry := [`")
    body_part = txt[:m_pos]
    entries_part = txt[m_pos + len(marker):]
    end_marker = "\n]\n"
    e_end = entries_part.rfind(end_marker)
    if e_end < 0:
        raise ValueError(f"{path}: missing closing `]` for entries")
    entries_raw = entries_part[:e_end]

    # Split header before first `def <ident>_code`
    m_first = re.search(r"^def \S+_code\b", body_part, re.M)
    if not m_first:
        raise ValueError(f"{path}: no `def *_code` found")
    header = body_part[: m_first.start()].rstrip() + "\n"
    defs_raw = body_part[m_first.start():]

    # Split defs by `^def \S+_code\b`
    starts = [m.start() for m in re.finditer(r"^def \S+_code\b", defs_raw, re.M)]
    defs_list: List[Tuple[str, str]] = []
    for i, s in enumerate(starts):
        e = starts[i + 1] if i + 1 < len(starts) else len(defs_raw)
        blk = defs_raw[s:e].strip()
        ident = CODE_DEF_RE.match(blk).group(1)  # type: ignore[union-attr]
        defs_list.append((ident, blk))

    # Split entries by `^\s+\{ id := "`
    e_starts = [m.start() for m in re.finditer(r'^\s+\{ id := "[^"]+"', entries_raw, re.M)]
    entries_list: List[Tuple[str, str, Dict[str, Any]]] = []
    for i, s in enumerate(e_starts):
        e = e_starts[i + 1] if i + 1 < len(e_starts) else len(entries_raw)
        eblk = entries_raw[s:e].rstrip()
        if eblk.endswith(","):
            eblk = eblk[:-1].rstrip()
        eid = re.search(r'id := "([^"]+)"', eblk).group(1)  # type: ignore[union-attr]
        py_file = re.search(r'pyFile := "([^"]+)"', eblk).group(1)  # type: ignore[union-attr]
        qualname = re.search(r'pyFns := \["([^"]+)"\]', eblk).group(1)  # type: ignore[union-attr]
        prop = re.search(r"prop := ``(\S+)", eblk).group(1)  # type: ignore[union-attr]
        stmt_m = re.search(r'statement := "([^"]*)"', eblk)
        nt_k, nt_t = 0, 0
        if stmt_m:
            nm = NT_RE.search(stmt_m.group(1))
            if nm:
                nt_k, nt_t = int(nm.group(1)), int(nm.group(2))
        ident = prop[:-5] if prop.endswith("_spec") else prop
        entries_list.append((eid, eblk, {
            "id": eid,
            "py_file": py_file,
            "name": qualname,
            "key": f"{py_file}::{qualname}",
            "prop": prop,
            "ident": ident,
            "nt_killed": nt_k,
            "nt_total": nt_t,
            "wave_file": path.name,
            "mod_name": mod_name,
            "prefix": prefix,
        }))

    if len(defs_list) != len(entries_list):
        raise ValueError(f"{path}: defs={len(defs_list)} != entries={len(entries_list)}")
    return header, prefix, defs_list, entries_list


def scan_affected_rows() -> Tuple[List[pathlib.Path], List[Dict[str, Any]]]:
    w16_files = []
    for p in sorted(BC_DIR.glob("Wave*.lean")):
        m = WAVE_RE.match(p.stem)
        if m and 1 <= int(m.group(1)) <= 16:
            w16_files.append(p)

    affected: List[Dict[str, Any]] = []
    for p in w16_files:
        _, _, _, entries_list = parse_wave_file(p)
        for _, _, meta in entries_list:
            fobj, err = bridge_gen.resolve_py_fn(meta["py_file"], meta["name"])
            if fobj is None:
                raise RuntimeError(f"Cannot resolve {meta['key']} in {p.name}: {err}")
            co = fobj.__code__
            if co.co_exceptiontable:
                meta["exct_len"] = len(co.co_exceptiontable)
                meta["code_len"] = len(co.co_code)
                affected.append(meta)
    return w16_files, affected


def load_stream(stream_path: pathlib.Path) -> Dict[str, Dict[str, Any]]:
    res: Dict[str, Dict[str, Any]] = {}
    if not stream_path.exists():
        return res
    for ln in stream_path.read_text(encoding="utf-8").splitlines():
        if not ln.strip():
            continue
        o = json.loads(ln)
        res[o["key"]] = o
    return res


def cmd_verify(args: argparse.Namespace) -> int:
    _, affected = scan_affected_rows()
    stream_path = pathlib.Path(args.stream_jsonl)
    stream_path.parent.mkdir(parents=True, exist_ok=True)
    cached = load_stream(stream_path)

    # Deduplicate pending by key (just in case)
    pending_by_key: Dict[str, Dict[str, Any]] = {}
    for meta in affected:
        k = meta["key"]
        if k not in cached and k not in pending_by_key:
            pending_by_key[k] = meta
    pending = list(pending_by_key.values())
    pending.sort(key=lambda r: r.get("code_len", 0))

    print(
        f"Affected Wave1..16 rows={len(affected)} cached={len(cached)} "
        f"pending={len(pending)} (workers={args.workers}, batch_size={args.batch_size}, timeout={args.lean_timeout}s)",
        flush=True,
    )

    lean_dir = REPO_ROOT / "lean"
    if pending:
        sized = [(r.get("code_len", 0), r) for r in pending]
        groups = reverify_deferred._make_adaptive_groups(sized, args.batch_size)
        lock = threading.Lock()
        done_ok = sum(1 for v in cached.values() if v.get("ok"))
        done_fail = sum(1 for v in cached.values() if not v.get("ok"))
        t_start = time.time()
        with stream_path.open("a", encoding="utf-8") as sf:
            with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
                futs = {
                    ex.submit(reverify_deferred.check_batch, grp, lean_dir, args.lean_timeout): grp
                    for grp in groups
                }
                for fut in concurrent.futures.as_completed(futs):
                    grp = futs[fut]
                    grp_res = fut.result()
                    with lock:
                        for item in grp_res:
                            cached[item["key"]] = item
                            sf.write(json.dumps(item) + "\n")
                            if item.get("ok"):
                                done_ok += 1
                            else:
                                done_fail += 1
                        sf.flush()
                        elapsed = time.time() - t_start
                        tot = done_ok + done_fail
                        print(
                            f"  progress {tot}/{len(affected)}: ok={done_ok} fail={done_fail} "
                            f"(grp={len(grp)}, {elapsed:.0f}s)",
                            flush=True,
                        )

    ok_cnt = 0
    fail_cnt = 0
    errs = collections.Counter()
    for meta in affected:
        item = cached.get(meta["key"])
        if item and item.get("ok"):
            ok_cnt += 1
        else:
            fail_cnt += 1
            e = (item or {}).get("err") or "missing"
            if "unsolved goals" in e:
                errs["unsolved_goals"] += 1
            elif "maxHeartbeats" in e or "deterministic timeout" in e:
                errs["maxHeartbeats"] += 1
            elif "TimeoutExpired" in e or "lean_timeout" in e:
                errs["lean_timeout"] += 1
            elif "maxRecDepth" in e:
                errs["maxRecDepth"] += 1
            elif "invalidDottedIdent" in e:
                errs["invalidDottedIdent"] += 1
            elif e.startswith("emit_err:"):
                errs["emit_err"] += 1
            else:
                errs[f"other:{e[:40]}"] += 1

    print(f"SUMMARY: total={len(affected)} ok={ok_cnt} fail={fail_cnt} errs={dict(errs.most_common())}")
    return 0


def unwire_from_umbrella(removed_mods: List[str]) -> None:
    if not removed_mods:
        return
    txt = UMBRELLA.read_text(encoding="utf-8")
    for mod in removed_mods:
        txt = txt.replace(f"import PyLean.Bytecode.{mod}\n", "")
        txt = txt.replace(f"  PyLean.Bytecode.{mod}.entries ++\n", "")
        txt = txt.replace(f" ++\n  PyLean.Bytecode.{mod}.entries", "")
    UMBRELLA.write_text(txt, encoding="utf-8")


def cmd_apply(args: argparse.Namespace) -> int:
    stream_path = pathlib.Path(args.stream_jsonl)
    cached = load_stream(stream_path)
    w16_files, affected = scan_affected_rows()
    affected_by_file: Dict[str, List[Dict[str, Any]]] = collections.defaultdict(list)
    for meta in affected:
        affected_by_file[meta["wave_file"]].append(meta)

    missing = [m["key"] for m in affected if m["key"] not in cached]
    if missing:
        print(f"ERROR: {len(missing)} affected rows missing from {stream_path}: {missing[:5]}", file=sys.stderr)
        return 1

    modified_mods: List[str] = []
    removed_mods: List[str] = []
    reemitted = 0
    dropped = 0
    dropped_rows: Dict[str, str] = {}

    for p in w16_files:
        if p.name not in affected_by_file:
            continue
        header, prefix, defs_list, entries_list = parse_wave_file(p)
        def_map = dict(defs_list)
        affected_keys = {m["key"] for m in affected_by_file[p.name]}

        # Ensure set_option maxRecDepth 4096 is present
        if "set_option maxRecDepth" not in header:
            header = header.rstrip() + "\n\nset_option maxRecDepth 4096\n"

        new_defs: List[str] = []
        new_entries: List[str] = []
        for eid, eblk, meta in entries_list:
            key = meta["key"]
            ident = meta["ident"]
            if key not in affected_keys:
                new_defs.append(def_map[ident])
                new_entries.append(eblk)
                continue
            res = cached[key]
            if res.get("ok"):
                fobj, err = bridge_gen.resolve_py_fn(meta["py_file"], meta["name"])
                if fobj is None:
                    raise RuntimeError(f"resolve failed during apply for {key}: {err}")
                d_blk, e_blk = emit_wave.emit_single_fn_items(
                    prefix, meta["py_file"], meta["name"], fobj.__code__,
                    meta["nt_killed"], meta["nt_total"],
                )
                new_defs.append(d_blk.strip())
                new_entries.append(e_blk.rstrip())
                reemitted += 1
            else:
                dropped += 1
                dropped_rows[key] = res.get("err") or "exct_reemit_failed"

        if not new_entries:
            p.unlink()
            removed_mods.append(p.stem)
            print(f"  REMOVED empty {p.name}")
            continue

        # Update function count in header doc comment
        header = re.sub(
            rf"(Wave \d+ \({re.escape(p.stem)}\):\s*)\d+(\s+CPython)",
            rf"\g<1>{len(new_entries)}\g<2>",
            header,
        )
        new_txt = (
            header.rstrip()
            + "\n\n"
            + "\n\n".join(new_defs)
            + "\n\ndef entries : List Entry := [\n"
            + ",\n".join(new_entries)
            + "\n]\n\n"
            + f"end PyLean.Bytecode.{p.stem}\n"
        )
        tmp = p.with_suffix(".lean.tmp")
        tmp.write_text(new_txt, encoding="utf-8")
        os.replace(tmp, p)
        modified_mods.append(f"PyLean.Bytecode.{p.stem}")

    unwire_from_umbrella(removed_mods)

    # Update checkpoint atomically for dropped rows
    ckpt_lines = CKPT_PATH.read_text(encoding="utf-8").splitlines()
    out_lines: List[str] = []
    seen_keys: set[str] = set()
    flipped = 0
    for ln in ckpt_lines:
        if not ln.strip():
            continue
        r = json.loads(ln)
        k = r["key"]
        if k in seen_keys:
            raise RuntimeError(f"Duplicate key in checkpoint: {k}")
        seen_keys.add(k)
        if k in dropped_rows:
            if r.get("lean_verified"):
                flipped += 1
            r["lean_verified"] = False
            r["lean_err"] = dropped_rows[k]
        out_lines.append(json.dumps(r))
    tmp_ckpt = CKPT_PATH.with_suffix(".jsonl.tmp")
    tmp_ckpt.write_text("\n".join(out_lines) + "\n", encoding="utf-8")
    os.replace(tmp_ckpt, CKPT_PATH)

    if args.modified_out:
        mp = pathlib.Path(args.modified_out)
        mp.parent.mkdir(parents=True, exist_ok=True)
        mp.write_text("\n".join(modified_mods) + "\n", encoding="utf-8")

    print(
        f"APPLY DONE: modified_files={len(modified_mods)} removed_files={len(removed_mods)} "
        f"reemitted_ok={reemitted} dropped_fail={dropped} ckpt_flipped={flipped} ckpt_unique={len(seen_keys)}"
    )
    return 0


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--verify-only", action="store_true")
    ap.add_argument("--apply", action="store_true")
    ap.add_argument("--stream-jsonl", required=True)
    ap.add_argument("--modified-out", default="")
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--batch-size", type=int, default=16)
    ap.add_argument("--lean-timeout", type=int, default=30)
    args = ap.parse_args()
    if args.verify_only:
        return cmd_verify(args)
    if args.apply:
        return cmd_apply(args)
    ap.error("Specify --verify-only or --apply")
    return 1


if __name__ == "__main__":
    raise SystemExit(main())
