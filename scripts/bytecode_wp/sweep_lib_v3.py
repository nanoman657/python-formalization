#!/usr/bin/env python3
"""sweep_lib_v3.py — Wave 3b (A2): Resumable WarmLean LSP sweep over the 2,281
deferred strong `Lib` rows using `WPExt.lean` + `WPTacticExt.lean` (`bytecode_wp_v3`).

Supports:
  --workers 2 --lean-timeout 10 --max-seconds 500
  --skip-sweep --update-checkpoint --summary-out /tmp/wave19_summary.json
"""
from __future__ import annotations

import argparse
import collections
import json
import os
import pathlib
import queue
import shutil
import signal
import subprocess
import sys
import threading
import time
from typing import Any, Dict, List, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
HERE = pathlib.Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import bridge_gen  # type: ignore  # noqa: E402
import emit_wave  # type: ignore  # noqa: E402
import eval_shard  # type: ignore  # noqa: E402

DEFAULT_CKPT = REPO_ROOT / "coverage" / "spec_pipeline_checkpoint.jsonl"
DEFAULT_OUT = REPO_ROOT / "bench" / "lib_v3_verified.jsonl"
DEFAULT_SUMMARY = REPO_ROOT / "bench" / "lib_v3_sweep_summary.json"

HDR = (
    "import PyLean.Registry\n"
    "import PyLean.Bytecode.WPDemo\n"
    "import PyLean.Bytecode.WPTacticExt\n"
    "open PyLean.Registry PyLean.Bytecode PyLean.Bytecode.Uop PyLean.Bytecode.WP\n"
    "set_option maxHeartbeats 80000\n"
    "set_option maxRecDepth 4096\n\n"
)


def load_ckpt(ckpt_path: pathlib.Path) -> Tuple[List[str], Dict[str, Dict[str, Any]]]:
    order: List[str] = []
    by_key: Dict[str, Dict[str, Any]] = {}
    for ln in ckpt_path.read_text(encoding="utf-8").splitlines():
        if not ln.strip():
            continue
        r = json.loads(ln)
        k = r["key"]
        if k not in by_key:
            order.append(k)
        by_key[k] = r
    return order, by_key


def load_results(out_jsonl: pathlib.Path) -> Dict[str, Dict[str, Any]]:
    res: Dict[str, Dict[str, Any]] = {}
    if out_jsonl.exists():
        for ln in out_jsonl.read_text(encoding="utf-8").splitlines():
            if not ln.strip():
                continue
            try:
                r = json.loads(ln)
                res[r["key"]] = r
            except Exception:
                pass
    return res


def categorize_err(err: str) -> str:
    if not err:
        return "ok"
    if "invalidDottedIdent" in err:
        return "invalidDottedIdent"
    if "lean_timeout" in err:
        return "lean_timeout"
    if "heartbeats" in err or "maxHeartbeats" in err:
        return "maxHeartbeats"
    if "maximum recursion depth" in err or "maxRecDepth" in err:
        return "maxRecDepth"
    if "unsolved goals" in err:
        return "unsolved_goals"
    if err.startswith("emit_err:"):
        return "emit_err"
    if err.startswith("resolve:"):
        return "resolve_fail"
    return "other"


def write_summary(ckpt_path: pathlib.Path, out_jsonl: pathlib.Path, summary_path: pathlib.Path) -> Dict[str, Any]:
    _, by_key = load_ckpt(ckpt_path)
    deferred = [r for r in by_key.values() if r.get("status") == "strong" and not r.get("lean_verified")]
    res = load_results(out_jsonl)
    st = collections.Counter()
    fail_cats = collections.Counter()
    fail_samples: Dict[str, List[str]] = collections.defaultdict(list)
    for k, r in res.items():
        if r.get("ok"):
            st["proven"] += 1
        else:
            st["fail"] += 1
            cat = categorize_err(str(r.get("err", "")))
            fail_cats[cat] += 1
            if len(fail_samples[cat]) < 3:
                fail_samples[cat].append(f"{k}: {str(r.get('err', ''))[:120]}")
    summary = {
        "total_deferred_in_ckpt": len(deferred),
        "processed_unique": len(res),
        "remaining": len([r for r in deferred if r["key"] not in res]),
        "proven": st.get("proven", 0),
        "fail": st.get("fail", 0),
        "pass_rate_pct": round(100.0 * st.get("proven", 0) / max(1, len(res)), 2),
        "fail_cats": dict(fail_cats.most_common()),
        "fail_samples": dict(fail_samples),
    }
    summary_path.parent.mkdir(parents=True, exist_ok=True)
    summary_path.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    return summary


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--ckpt", default=str(DEFAULT_CKPT))
    ap.add_argument("--out", default=str(DEFAULT_OUT))
    ap.add_argument("--summary", default=str(DEFAULT_SUMMARY))
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--lean-timeout", type=int, default=10)
    ap.add_argument("--max-seconds", type=int, default=500)
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--skip-sweep", action="store_true")
    ap.add_argument("--update-checkpoint", action="store_true")
    ap.add_argument("--summary-out", default="")
    ap.add_argument("--only-keys", default="")
    args = ap.parse_args()

    ckpt_path = pathlib.Path(args.ckpt)
    out_jsonl = pathlib.Path(args.out)
    summary_path = pathlib.Path(args.summary)
    out_jsonl.parent.mkdir(parents=True, exist_ok=True)
    lean_dir = REPO_ROOT / "lean"

    if not args.skip_sweep:
        _, by_key = load_ckpt(ckpt_path)
        done = load_results(out_jsonl)
        only_set: Set[str] | None = None
        if args.only_keys:
            only_set = set(json.loads(pathlib.Path(args.only_keys).read_text(encoding="utf-8")))
        import dis as _dis
        import re as _re
        wpt_txt = (lean_dir / "PyLean/Bytecode/WPTactic.lean").read_text(encoding="utf-8")
        handled_ops = set(_re.findall(r"\|\s*``Op\.(\w+)", wpt_txt))
        new12 = {
            "CALL_INTRINSIC_1", "DICT_MERGE", "LIST_APPEND", "LIST_EXTEND",
            "DICT_UPDATE", "SET_UPDATE", "SET_ADD", "MAP_ADD",
            "DELETE_ATTR", "MAKE_FUNCTION", "SET_FUNCTION_ATTRIBUTE", "WITH_EXCEPT_START",
        }
        op_by_num = {v: k for k, v in _dis.opmap.items()}
        deferred = [
            r for r in by_key.values()
            if r.get("status") == "strong" and not r.get("lean_verified")
            and (only_set is None or r["key"] in only_set)
        ]
        tier_counts = collections.Counter()
        scored: List[Tuple[int, int, str, Dict[str, Any]]] = []
        for r in deferred:
            if r["key"] in done:
                continue
            fn, _ = bridge_gen.resolve_py_fn(r["py_file"], r["name"])
            if fn is None:
                continue
            raw = fn.__code__.co_code
            n_words = len(raw) // 2
            if only_set is not None:
                t = 0
            else:
                ops = {op_by_num.get(raw[i], "NOP") for i in range(0, len(raw), 2)}
                miss = ops - handled_ops - {"CACHE", "NOP", "NOT_TAKEN", "RESUME"}
                e = str(r.get("lean_err") or "")
                if "unsolved goals" in e:
                    if miss and miss.issubset(new12):
                        t = 0 if n_words <= 180 else 3
                    elif not miss and n_words <= 180:
                        t = 1
                    else:
                        continue
                elif any(k in e for k in ("heartbeats", "timeout", "recursion depth")):
                    if not (miss - new12) and n_words <= 180:
                        t = 2
                    else:
                        continue
                else:
                    continue
            tier_counts[t] += 1
            scored.append((t, n_words, r["key"], r))
        scored.sort(key=lambda x: (x[0], x[1], x[2]))
        todo = [x[3] for x in scored]
        if args.limit > 0:
            todo = todo[: args.limit]
        print(
            f"LIB_V3_SWEEP start (WarmLean LSP): todo={len(todo)} "
            f"(tiers={dict(sorted(tier_counts.items()))}, deferred_in_ckpt={len(deferred)}, "
            f"already_done={len(done)}, workers={args.workers}, hb=80000, to={args.lean_timeout}s)",
            flush=True,
        )

        lean_env = eval_shard._get_lean_env(lean_dir) or os.environ.copy()
        lean_env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + lean_env.get("PATH", "")
        lean_bin = shutil.which("lean", path=lean_env["PATH"]) or "lean"
        lean_cwd = str(lean_dir)

        class _WarmLeanWorker:
            def __init__(self, wid: int) -> None:
                self.wid = wid
                self.uri = f"file:///tmp/bwp_v3_warm_{os.getpid()}_{wid}.lean"
                self.p: Any = None
                self.cond = threading.Condition(threading.Lock())
                self.ver = 0
                self.done_ver: Dict[int, List[Dict[str, Any]]] = {}
                self.prog: Dict[int, List[Any]] = {}
                self.init_ev = threading.Event()
                self._start()

            def _start(self) -> None:
                self.done_ver.clear()
                self.prog.clear()
                self.init_ev.clear()
                self.ver = 0
                self.p = subprocess.Popen(
                    [lean_bin, "--server", "-j", "1"],
                    cwd=lean_cwd,
                    env=lean_env,
                    stdin=subprocess.PIPE,
                    stdout=subprocess.PIPE,
                    stderr=subprocess.DEVNULL,
                    start_new_session=True,
                )
                threading.Thread(target=self._reader, args=(self.p,), daemon=True).start()
                self._send({
                    "jsonrpc": "2.0", "id": 1, "method": "initialize",
                    "params": {
                        "processId": os.getpid(),
                        "rootUri": "file://" + lean_cwd,
                        "capabilities": {},
                    },
                })
                if not self.init_ev.wait(30):
                    self.close()
                    raise RuntimeError("lean_server_init_timeout")
                self._send({"jsonrpc": "2.0", "method": "initialized", "params": {}})
                self.ver = 1
                self._send({
                    "jsonrpc": "2.0", "method": "textDocument/didOpen",
                    "params": {
                        "textDocument": {
                            "uri": self.uri, "languageId": "lean", "version": 1, "text": HDR,
                        }
                    },
                })
                self._wait_ver(1, 45)

            def _send(self, msg: Dict[str, Any]) -> None:
                data = json.dumps(msg).encode("utf-8")
                self.p.stdin.write(b"Content-Length: %d\r\n\r\n" % len(data) + data)
                self.p.stdin.flush()

            def _reader(self, proc: Any) -> None:
                f = proc.stdout
                while True:
                    ln_len = None
                    while True:
                        h = f.readline()
                        if not h:
                            with self.cond:
                                self.cond.notify_all()
                            return
                        if h in (b"\r\n", b"\n"):
                            break
                        if h.lower().startswith(b"content-length:"):
                            ln_len = int(h.split(b":", 1)[1].strip())
                    if ln_len is None:
                        continue
                    body = f.read(ln_len)
                    if not body:
                        continue
                    try:
                        msg = json.loads(body)
                    except Exception:
                        continue
                    if msg.get("id") == 1:
                        self.init_ev.set()
                    m = msg.get("method")
                    if m == "textDocument/publishDiagnostics":
                        pr = msg.get("params", {})
                        v = pr.get("version")
                        if v is not None:
                            with self.cond:
                                self.done_ver[int(v)] = pr.get("diagnostics", [])
                                self.cond.notify_all()
                    elif m == "$/lean/fileProgress":
                        pr = msg.get("params", {})
                        v = pr.get("textDocument", {}).get("version")
                        if v is not None:
                            with self.cond:
                                self.prog[int(v)] = pr.get("processing", [])
                                self.cond.notify_all()

            def _wait_ver(self, v: int, timeout_s: int) -> Tuple[bool, List[Dict[str, Any]]]:
                deadline = time.time() + timeout_s
                with self.cond:
                    while True:
                        if v in self.prog and len(self.prog[v]) == 0 and v in self.done_ver:
                            diags = self.done_ver.pop(v, [])
                            self.prog.pop(v, None)
                            return True, diags
                        if self.p is None or self.p.poll() is not None:
                            return False, [{"severity": 1, "message": "server_died"}]
                        rem = deadline - time.time()
                        if rem <= 0:
                            self.done_ver.pop(v, None)
                            self.prog.pop(v, None)
                            return False, [{"severity": 1, "message": f"lean_timeout:{timeout_s}s"}]
                        self.cond.wait(min(rem, 0.2))

            def check(self, code: str, timeout_s: int) -> Tuple[bool, str]:
                if self.p is None or self.p.poll() is not None:
                    self._start()
                self.ver += 1
                v = self.ver
                try:
                    self._send({
                        "jsonrpc": "2.0", "method": "textDocument/didChange",
                        "params": {
                            "textDocument": {"uri": self.uri, "version": v},
                            "contentChanges": [{"text": HDR + code + "\n"}],
                        },
                    })
                except Exception:
                    self.close()
                    self._start()
                    return False, "server_write_err"
                finished, diags = self._wait_ver(v, timeout_s)
                if not finished:
                    msg = diags[0]["message"] if diags else f"lean_timeout:{timeout_s}s"
                    self.close()
                    try:
                        self._start()
                    except Exception:
                        pass
                    return False, msg
                errs = [d.get("message", "") for d in diags if d.get("severity") == 1]
                if not errs:
                    return True, ""
                return False, errs[0].strip().replace("\n", " ")[:240]

            def close(self) -> None:
                if self.p is not None:
                    try:
                        os.killpg(self.p.pid, signal.SIGKILL)
                    except OSError:
                        pass
                    try:
                        self.p.wait(timeout=3)
                    except Exception:
                        pass
                    self.p = None

        t_start = time.time()
        io_lock = threading.Lock()
        stop_ev = threading.Event()
        work_q: queue.Queue[Any] = queue.Queue(maxsize=64)
        tot_ok = 0
        tot_fail = 0
        tot_done = 0

        def _worker(wid: int) -> None:
            nonlocal tot_ok, tot_fail, tot_done
            w = _WarmLeanWorker(wid)
            try:
                while True:
                    item = work_q.get()
                    if item is None:
                        work_q.task_done()
                        break
                    r, d_blk, pre_err = item
                    if stop_ev.is_set():
                        work_q.task_done()
                        continue
                    if pre_err is not None:
                        ok, err = False, pre_err
                    else:
                        ok, err = w.check(d_blk, timeout_s=args.lean_timeout)
                    rec = {"key": r["key"], "py_file": r["py_file"], "name": r["name"], "ok": ok, "err": err}
                    with io_lock:
                        with out_jsonl.open("a", encoding="utf-8") as fh:
                            fh.write(json.dumps(rec) + "\n")
                        tot_done += 1
                        if ok:
                            tot_ok += 1
                        else:
                            tot_fail += 1
                        if tot_done % 40 == 0:
                            print(
                                f"  PROGRESS: done={tot_done}/{len(todo)} ok={tot_ok} fail={tot_fail} "
                                f"({100.0*tot_ok/max(1,tot_done):.1f}%) elapsed={round(time.time()-t_start,1)}s",
                                flush=True,
                            )
                    work_q.task_done()
            finally:
                w.close()

        threads = [threading.Thread(target=_worker, args=(i,), daemon=True) for i in range(args.workers)]
        for th in threads:
            th.start()

        try:
            for idx, r in enumerate(todo):
                if args.max_seconds > 0 and (time.time() - t_start) >= args.max_seconds:
                    print(f"SOFT_STOP after {round(time.time()-t_start,1)}s (queued {idx}/{len(todo)})", flush=True)
                    stop_ev.set()
                    break
                while work_q.qsize() > 16:
                    if args.max_seconds > 0 and (time.time() - t_start) >= args.max_seconds:
                        stop_ev.set()
                        break
                    time.sleep(0.2)
                if stop_ev.is_set():
                    print(f"SOFT_STOP waiting for in-flight items after {round(time.time()-t_start,1)}s", flush=True)
                    break
                fn, rerr = bridge_gen.resolve_py_fn(r["py_file"], r["name"])
                if fn is None:
                    work_q.put((r, "", f"resolve:{rerr}"))
                    continue
                try:
                    d_blk, _ = emit_wave.emit_single_fn_items(
                        f"chk_{idx}", r["py_file"], r["name"], fn.__code__,
                        r.get("nt_killed", 0), r.get("nt_total", 0), v3=True,
                    )
                    work_q.put((r, d_blk, None))
                except Exception as e:
                    work_q.put((r, "", f"emit_err:{type(e).__name__}:{str(e)[:160]}"))
        finally:
            for _ in range(args.workers):
                work_q.put(None)
            for th in threads:
                th.join(timeout=60)

    summary = write_summary(ckpt_path, out_jsonl, summary_path)
    print("SUMMARY:", json.dumps(summary), flush=True)

    if args.update_checkpoint or args.summary_out:
        order, by_key = load_ckpt(ckpt_path)
        res = load_results(out_jsonl)
        newly_verified: List[Dict[str, Any]] = []
        updated = 0
        for k in order:
            r = by_key[k]
            v = res.get(k)
            if v is not None and r.get("status") == "strong" and not r.get("lean_verified"):
                if v.get("ok"):
                    r["lean_verified"] = True
                    r["lean_err"] = ""
                    newly_verified.append(dict(r))
                    updated += 1
                else:
                    r["lean_err"] = str(v.get("err", ""))[:240]
        if args.update_checkpoint and updated > 0:
            tmp = ckpt_path.with_suffix(".jsonl.tmp")
            with tmp.open("w", encoding="utf-8") as fh:
                for k in order:
                    fh.write(json.dumps(by_key[k]) + "\n")
            tmp.replace(ckpt_path)
            print(f"Updated {ckpt_path}: +{updated} lean_verified (total unique keys={len(order)})", flush=True)
        if args.summary_out:
            so = pathlib.Path(args.summary_out)
            so.parent.mkdir(parents=True, exist_ok=True)
            so.write_text(json.dumps({"rows": newly_verified}, indent=2) + "\n", encoding="utf-8")
            print(f"Wrote {len(newly_verified)} newly verified rows to {so}", flush=True)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
