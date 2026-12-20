#!/usr/bin/env python3
"""reverify_deferred.py — Zero-token recovery pass over `lean_verified == False` strong rows.

Reads `coverage/spec_pipeline_checkpoint.jsonl`, re-runs `eval_shard.verify_in_lean` in
parallel over all `strong == True` & `lean_verified == False` rows, writes a summary JSON
compatible with `emit_wave.py`, and optionally updates those rows in place in the checkpoint.
"""
from __future__ import annotations

import argparse
import collections
import concurrent.futures
import json
import sys
import time
from pathlib import Path
from typing import Any, Dict, List, Optional, Set

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import bridge_gen
import eval_shard


import re
import subprocess


_BATCH_HEADER = (
    "import PyLean.Registry\n"
    "import PyLean.Bytecode.WPDemo\n"
    "import PyLean.Bytecode.WPTactic\n\n"
)
_DIAG_RE = re.compile(r"^<stdin>:(\d+):\d+:\s*(error|warning)(?:\([^)]*\))?:\s*(.*)$")


def check_one(rec: Dict[str, Any], lean_dir: Path, timeout_s: int) -> Dict[str, Any]:
    fn, err = bridge_gen.resolve_py_fn(rec["py_file"], rec["name"])
    if fn is None:
        return {"key": rec["key"], "ok": False, "err": f"resolve:{err}"}
    ok, lean_err = eval_shard.verify_in_lean(
        rec["py_file"], rec["name"], fn.__code__, lean_dir, timeout_s=timeout_s
    )
    return {"key": rec["key"], "ok": ok, "err": lean_err}


def _strip_imports(lean_src: str) -> str:
    lines = lean_src.splitlines()
    out: List[str] = []
    skipping = True
    for ln in lines:
        if skipping and (ln.startswith("import ") or not ln.strip()):
            continue
        skipping = False
        out.append(ln)
    return "\n".join(out) + "\n"


def check_batch(
    recs: List[Dict[str, Any]], lean_dir: Path, timeout_s: int
) -> List[Dict[str, Any]]:
    if len(recs) <= 1:
        return [check_one(r, lean_dir, timeout_s) for r in recs]

    immediate: Dict[str, Dict[str, Any]] = {}
    blocks: List[tuple[int, int, Dict[str, Any]]] = []
    parts: List[str] = [_BATCH_HEADER]
    cur_line = _BATCH_HEADER.count("\n") + 1

    for idx, rec in enumerate(recs):
        fn, err = bridge_gen.resolve_py_fn(rec["py_file"], rec["name"])
        if fn is None:
            immediate[rec["key"]] = {"key": rec["key"], "ok": False, "err": f"resolve:{err}"}
            continue
        try:
            src = bridge_gen.emit_lean_bridge_module(
                rec["py_file"], rec["name"], fn.__code__, f"Check_{idx}", has_external_spec=True
            )
        except Exception as e:
            immediate[rec["key"]] = {
                "key": rec["key"],
                "ok": False,
                "err": f"emit_err:{type(e).__name__}:{str(e)[:160]}",
            }
            continue
        body = _strip_imports(src)
        n_lines = body.count("\n")
        start_line = cur_line
        end_line = cur_line + n_lines - 1
        blocks.append((start_line, end_line, rec))
        parts.append(body)
        parts.append("\n")
        cur_line = end_line + 2

    if not blocks:
        return [immediate[r["key"]] for r in recs]

    combined = "".join(parts)
    cached_env = eval_shard._get_lean_env(lean_dir)
    if cached_env is not None:
        cmd = ["lean", "--stdin"]
        env = cached_env
    else:
        import os
        cmd = ["lake", "env", "lean", "--stdin"]
        env = os.environ.copy()
        env["PATH"] = f"{os.path.expanduser('~/.elan/bin')}:{env.get('PATH', '')}"

    batch_timeout = timeout_s if len(blocks) <= 1 else max(45, len(blocks) * 10)
    try:
        proc = subprocess.run(
            cmd,
            cwd=str(lean_dir),
            env=env,
            input=combined,
            text=True,
            capture_output=True,
            timeout=batch_timeout,
        )
    except (subprocess.TimeoutExpired, Exception) as exc:
        if len(blocks) <= 1:
            out_map = dict(immediate)
            for _, _, rec in blocks:
                out_map[rec["key"]] = {"key": rec["key"], "ok": False, "err": f"lean_timeout:{timeout_s}s"}
            return [out_map[r["key"]] for r in recs]
        print(f"  [bisect timeout len={len(blocks)} t={batch_timeout}s: {type(exc).__name__}]", flush=True)
        mid = len(blocks) // 2
        out_map = dict(immediate)
        for res in check_batch([r for _, _, r in blocks[:mid]], lean_dir, timeout_s):
            out_map[res["key"]] = res
        for res in check_batch([r for _, _, r in blocks[mid:]], lean_dir, timeout_s):
            out_map[res["key"]] = res
        return [out_map[r["key"]] for r in recs]

    raw_out = (proc.stderr or "") + ("\n" + proc.stdout if proc.stdout else "")
    block_errs: Dict[str, List[str]] = {rec["key"]: [] for _, _, rec in blocks}
    unmapped_error = False

    cur_block_key: str | None = None
    cur_is_bad = False
    for line in raw_out.splitlines():
        m = _DIAG_RE.match(line)
        if m:
            ln_no = int(m.group(1))
            sev = m.group(2)
            msg = m.group(3)
            owner = None
            for s_ln, e_ln, rec in blocks:
                if s_ln <= ln_no <= e_ln:
                    owner = rec["key"]
                    break
            is_sorry = "declaration uses `sorry`" in msg
            if sev == "error" or is_sorry:
                if owner is None:
                    unmapped_error = True
                    cur_block_key = None
                    cur_is_bad = False
                else:
                    cur_block_key = owner
                    cur_is_bad = True
                    block_errs[owner].append(line)
            else:
                cur_block_key = None
                cur_is_bad = False
        elif cur_is_bad and cur_block_key is not None and line.strip():
            block_errs[cur_block_key].append(line)

    if unmapped_error or (proc.returncode != 0 and all(len(v) == 0 for v in block_errs.values())):
        if len(blocks) <= 1:
            out_map = dict(immediate)
            for _, _, rec in blocks:
                out_map[rec["key"]] = check_one(rec, lean_dir, timeout_s)
            return [out_map[r["key"]] for r in recs]
        print(f"  [bisect unmapped len={len(blocks)} rc={proc.returncode}]", flush=True)
        mid = len(blocks) // 2
        out_map = dict(immediate)
        for res in check_batch([r for _, _, r in blocks[:mid]], lean_dir, timeout_s):
            out_map[res["key"]] = res
        for res in check_batch([r for _, _, r in blocks[mid:]], lean_dir, timeout_s):
            out_map[res["key"]] = res
        return [out_map[r["key"]] for r in recs]

    out_map = dict(immediate)
    for _, _, rec in blocks:
        errs = block_errs[rec["key"]]
        if not errs:
            out_map[rec["key"]] = {"key": rec["key"], "ok": True, "err": ""}
        else:
            snippet = " ".join(e.strip() for e in errs[:6])[:240]
            out_map[rec["key"]] = {"key": rec["key"], "ok": False, "err": snippet}
    return [out_map[r["key"]] for r in recs]


def _code_byte_len(rec: Dict[str, Any]) -> int:
    fn, _ = bridge_gen.resolve_py_fn(rec["py_file"], rec["name"])
    if fn is None:
        return 0
    return len(fn.__code__.co_code)


def _make_adaptive_groups(batch: List[tuple[int, Dict[str, Any]]], max_bsize: int) -> List[List[Dict[str, Any]]]:
    t1_rows = [r for blen, r in batch if blen <= 350]
    t2_rows = [r for blen, r in batch if 350 < blen <= 600]
    t3_rows = [r for blen, r in batch if 600 < blen <= 1000]
    long_rows = [r for blen, r in batch if blen > 1000]
    groups: List[List[Dict[str, Any]]] = []
    if max_bsize <= 1:
        for _, r in batch:
            groups.append([r])
        return groups
    for i in range(0, len(t1_rows), max_bsize):
        groups.append(t1_rows[i : i + max_bsize])
    t2_sz = min(8, max_bsize)
    for i in range(0, len(t2_rows), t2_sz):
        groups.append(t2_rows[i : i + t2_sz])
    t3_sz = min(4, max_bsize)
    for i in range(0, len(t3_rows), t3_sz):
        groups.append(t3_rows[i : i + t3_sz])
    for r in long_rows:
        groups.append([r])
    return groups


def main() -> None:
    ap = argparse.ArgumentParser(description="Re-verify lean_deferred strong rows in parallel.")
    ap.add_argument("--repo-root", default="/tmp/bytecode-wp-wt")
    ap.add_argument("--checkpoint", default="coverage/spec_pipeline_checkpoint.jsonl")
    ap.add_argument("--summary-out", required=True)
    ap.add_argument("--workers", type=int, default=4)
    ap.add_argument("--lean-timeout", type=int, default=30)
    ap.add_argument("--batch-size", type=int, default=16, help="Max functions per lean --stdin invocation for short fns (1 = legacy single-row)")
    ap.add_argument(
        "--filter-errors",
        nargs="*",
        default=["maxRecDepth", "callKw", "excMatch", "has type", "lean_timeout"],
        help="Only re-verify rows whose previous lean_err contains one of these substrings (empty = all)",
    )
    ap.add_argument("--update-checkpoint", action="store_true")
    ap.add_argument(
        "--update-only",
        action="store_true",
        help="Skip running pending targets; immediately write summary-out (and checkpoint if --update-checkpoint) from cached stream-jsonl",
    )
    ap.add_argument(
        "--wall-limit",
        type=int,
        default=0,
        help="Stop submitting new groups once elapsed seconds reach this limit (0 = unlimited)",
    )
    ap.add_argument(
        "--stream-jsonl",
        default="",
        help="Optional JSONL file to cache/resume per-row {key, ok, err} results incrementally",
    )
    ap.add_argument(
        "--limit",
        type=int,
        default=0,
        help="Run at most N remaining un-cached targets in this invocation (0 = all)",
    )
    ap.add_argument(
        "--keys-file",
        default="",
        help="Optional path to newline-delimited keys file restricting targets to that set",
    )
    args = ap.parse_args()

    repo_root = Path(args.repo_root).resolve()
    lean_dir = repo_root / "lean"
    ckpt_path = Path(args.checkpoint)
    if not ckpt_path.is_absolute():
        ckpt_path = repo_root / ckpt_path

    allowed_keys: Optional[Set[str]] = None
    if args.keys_file:
        allowed_keys = {
            ln.strip() for ln in Path(args.keys_file).read_text(encoding="utf-8").splitlines() if ln.strip()
        }

    all_recs: List[Dict[str, Any]] = []
    for line in ckpt_path.read_text(encoding="utf-8").splitlines():
        if line.strip():
            all_recs.append(json.loads(line))

    targets = [
        r for r in all_recs
        if r.get("strong") and not r.get("lean_verified")
        and (allowed_keys is None or r["key"] in allowed_keys)
        and (not args.filter_errors or any(sub in (r.get("lean_err") or "") for sub in args.filter_errors))
    ]

    recovered: Dict[str, Dict[str, Any]] = {}
    stream_path = Path(args.stream_jsonl) if args.stream_jsonl else None
    if stream_path is not None and stream_path.exists():
        for line in stream_path.read_text(encoding="utf-8").splitlines():
            line = line.strip()
            if not line:
                continue
            try:
                rec = json.loads(line)
                if "key" in rec:
                    recovered[rec["key"]] = rec
            except Exception:
                continue

    pending = [r for r in targets if r["key"] not in recovered]
    if args.update_only:
        batch: List[tuple[int, Dict[str, Any]]] = []
        sized_pending: List[tuple[int, Dict[str, Any]]] = []
        remaining = len(pending)
    else:
        sized_pending = sorted(((_code_byte_len(r), r) for r in pending), key=lambda x: (x[0], x[1]["key"]))
        batch = sized_pending[: args.limit] if args.limit and args.limit > 0 else sized_pending
        remaining = len(sized_pending) - len(batch)

    print(
        f"Targets={len(targets)} cached={len(targets) - len(pending)} "
        f"running_batch={len(batch)} remaining_after={remaining} "
        f"(workers={args.workers}, batch_size={args.batch_size}, timeout={args.lean_timeout}s, "
        f"wall_limit={args.wall_limit}s, update_only={args.update_only}, "
        f"len_range={batch[0][0] if batch else 0}..{batch[-1][0] if batch else 0}B)...",
        flush=True,
    )

    done_in_batch = 0
    ok_batch = 0
    fail_batch = 0
    t_start = time.monotonic()
    wall_stopped = False

    if batch:
        stream_fh = None
        if stream_path is not None:
            stream_path.parent.mkdir(parents=True, exist_ok=True)
            stream_fh = open(stream_path, "a", encoding="utf-8")
        try:
            bsize = max(1, args.batch_size)
            groups = _make_adaptive_groups(batch, bsize)
            g_idx = 0
            in_flight: Dict[concurrent.futures.Future, List[Dict[str, Any]]] = {}

            def _submit_next(ex: concurrent.futures.ThreadPoolExecutor) -> bool:
                nonlocal g_idx, wall_stopped
                if g_idx >= len(groups):
                    return False
                if args.wall_limit > 0 and (time.monotonic() - t_start) >= args.wall_limit:
                    wall_stopped = True
                    return False
                g = groups[g_idx]
                g_idx += 1
                if bsize == 1:
                    fut = ex.submit(check_one, g[0], lean_dir, args.lean_timeout)
                else:
                    fut = ex.submit(check_batch, g, lean_dir, args.lean_timeout)
                in_flight[fut] = g
                return True

            with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
                for _ in range(args.workers):
                    if not _submit_next(ex):
                        break
                while in_flight:
                    done_futs, _ = concurrent.futures.wait(
                        in_flight.keys(), return_when=concurrent.futures.FIRST_COMPLETED
                    )
                    for fut in done_futs:
                        g = in_flight.pop(fut)
                        raw = fut.result()
                        res_list = [raw] if bsize == 1 else raw
                        for res in res_list:
                            recovered[res["key"]] = res
                            if stream_fh is not None:
                                stream_fh.write(json.dumps(res) + "\n")
                            done_in_batch += 1
                            if res["ok"]:
                                ok_batch += 1
                            else:
                                fail_batch += 1
                        if stream_fh is not None:
                            stream_fh.flush()
                        dt = time.monotonic() - t_start
                        if bsize > 1 or done_in_batch % 10 == 0 or done_in_batch == len(batch):
                            print(
                                f"  progress {done_in_batch}/{len(batch)}: batch_ok={ok_batch}, batch_def={fail_batch} "
                                f"(grp={len(g)}, {dt:.0f}s, {dt/done_in_batch:.2f}s/row)",
                                flush=True,
                            )
                        _submit_next(ex)
            if wall_stopped:
                rem_now = len([r for r in targets if r["key"] not in recovered])
                print(
                    f"  [wall_limit={args.wall_limit}s reached: stopped cleanly with {done_in_batch} done, "
                    f"remaining_now={rem_now}]",
                    flush=True,
                )
        finally:
            if stream_fh is not None:
                stream_fh.close()

    err_counts = collections.Counter()
    ok_cnt = 0
    fail_cnt = 0
    target_keys = {r["key"] for r in targets}
    for k, res in recovered.items():
        if k not in target_keys:
            continue
        if res.get("ok"):
            ok_cnt += 1
        else:
            fail_cnt += 1
            err_counts[(res.get("err") or "")[:90]] += 1

    out_rows: List[Dict[str, Any]] = []
    flipped = 0
    for r in all_recs:
        k = r["key"]
        if k in recovered and recovered[k].get("ok"):
            r_new = dict(r)
            if not r_new.get("lean_verified"):
                flipped += 1
            r_new["lean_verified"] = True
            r_new["lean_err"] = ""
            out_rows.append(r_new)
        elif k in recovered:
            r_new = dict(r)
            r_new["lean_err"] = recovered[k].get("err", "")
            out_rows.append(r_new)
        else:
            out_rows.append(r)

    summary = {
        "total_targets": len(targets),
        "completed": ok_cnt + fail_cnt,
        "remaining": remaining,
        "recovered": ok_cnt,
        "still_deferred": fail_cnt,
        "top_errors": err_counts.most_common(12),
        "rows": [r for r in out_rows if r["key"] in recovered and r.get("lean_verified")],
    }
    Path(args.summary_out).parent.mkdir(parents=True, exist_ok=True)
    Path(args.summary_out).write_text(json.dumps(summary, indent=2), encoding="utf-8")

    if args.update_checkpoint:
        with open(ckpt_path, "w", encoding="utf-8") as cf:
            for r in out_rows:
                cf.write(json.dumps(r) + "\n")
        print(f"Updated checkpoint {ckpt_path} ({flipped} rows flipped to lean_verified=True, {ok_cnt + fail_cnt} updated)", flush=True)

    print(
        f"Summary: ok={ok_cnt} still_def={fail_cnt} remaining={remaining} "
        f"(total_targets={len(targets)})",
        flush=True,
    )
    for msg, cnt in err_counts.most_common(10):
        print(f"  {cnt:3d}  {msg}", flush=True)


if __name__ == "__main__":
    main()
