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
from pathlib import Path
from typing import Any, Dict, List

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import bridge_gen
import eval_shard


def check_one(rec: Dict[str, Any], lean_dir: Path, timeout_s: int) -> Dict[str, Any]:
    fn, err = bridge_gen.resolve_py_fn(rec["py_file"], rec["name"])
    if fn is None:
        return {"key": rec["key"], "ok": False, "err": f"resolve:{err}"}
    ok, lean_err = eval_shard.verify_in_lean(
        rec["py_file"], rec["name"], fn.__code__, lean_dir, timeout_s=timeout_s
    )
    return {"key": rec["key"], "ok": ok, "err": lean_err}


def main() -> None:
    ap = argparse.ArgumentParser(description="Re-verify lean_deferred strong rows in parallel.")
    ap.add_argument("--repo-root", default="/tmp/bytecode-wp-wt")
    ap.add_argument("--checkpoint", default="coverage/spec_pipeline_checkpoint.jsonl")
    ap.add_argument("--summary-out", required=True)
    ap.add_argument("--workers", type=int, default=4)
    ap.add_argument("--lean-timeout", type=int, default=30)
    ap.add_argument(
        "--filter-errors",
        nargs="*",
        default=["maxRecDepth", "callKw", "excMatch", "has type", "lean_timeout"],
        help="Only re-verify rows whose previous lean_err contains one of these substrings (empty = all)",
    )
    ap.add_argument("--update-checkpoint", action="store_true")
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
    args = ap.parse_args()

    repo_root = Path(args.repo_root).resolve()
    lean_dir = repo_root / "lean"
    ckpt_path = Path(args.checkpoint)
    if not ckpt_path.is_absolute():
        ckpt_path = repo_root / ckpt_path

    all_recs: List[Dict[str, Any]] = []
    for line in ckpt_path.read_text(encoding="utf-8").splitlines():
        if line.strip():
            all_recs.append(json.loads(line))

    targets = [
        r for r in all_recs
        if r.get("strong") and not r.get("lean_verified")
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
    batch = pending[: args.limit] if args.limit and args.limit > 0 else pending
    remaining = len(pending) - len(batch)

    print(
        f"Targets={len(targets)} cached={len(targets) - len(pending)} "
        f"running_batch={len(batch)} remaining_after={remaining} "
        f"(workers={args.workers}, timeout={args.lean_timeout}s)...",
        flush=True,
    )

    done_in_batch = 0
    ok_batch = 0
    fail_batch = 0

    if batch:
        stream_fh = None
        if stream_path is not None:
            stream_path.parent.mkdir(parents=True, exist_ok=True)
            stream_fh = open(stream_path, "a", encoding="utf-8")
        try:
            with concurrent.futures.ThreadPoolExecutor(max_workers=args.workers) as ex:
                futs = [ex.submit(check_one, r, lean_dir, args.lean_timeout) for r in batch]
                for fut in concurrent.futures.as_completed(futs):
                    res = fut.result()
                    recovered[res["key"]] = res
                    if stream_fh is not None:
                        stream_fh.write(json.dumps(res) + "\n")
                        stream_fh.flush()
                    done_in_batch += 1
                    if res["ok"]:
                        ok_batch += 1
                    else:
                        fail_batch += 1
                    if done_in_batch % 10 == 0 or done_in_batch == len(batch):
                        print(
                            f"  progress {done_in_batch}/{len(batch)}: batch_ok={ok_batch}, batch_def={fail_batch}",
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
