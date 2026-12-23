#!/usr/bin/env python3
"""sweep_c_v2.py — Wave 3a (A3): Resumable bounded C-WP v2 sweep over remaining C `todo` rows.

Discovers every C file in `coverage/methods/{Modules,Objects,Python,Parser}__*.tsv` with
remaining `status == "todo"` rows (excluding `Python/bytecodes.c` DSL file), extracts ASTs
via `extract_c_ast.extract_file`, synthesizes bounded-path specs via upgraded
`gen_c_wp.emit_entry_snippet`, verifies in Lean using `verify_c_batch.verify_batch_fast`
(`--workers 2`, safe process-group kills), and checkpoints every result to
`bench/c_v2_verified.jsonl`.

Supports `--max-files`, `--offset`, `--max-seconds`, and `--emit-wave <N>` to stay safely
within VM RAM/CPU and command timeout ceilings.
"""
from __future__ import annotations

import argparse
import collections
import concurrent.futures
import csv
import json
import pathlib
import sys
import threading
import time
from typing import Any, Dict, List, Set, Tuple

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
METHODS_DIR = REPO_ROOT / "coverage" / "methods"
DEFAULT_OUT = REPO_ROOT / "bench" / "c_v2_verified.jsonl"
DEFAULT_SUMMARY = REPO_ROOT / "bench" / "c_v2_sweep_summary.json"
DEFAULT_DONE_FILES = REPO_ROOT / "bench" / "c_v2_done_files.txt"

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import emit_c_wave  # type: ignore  # noqa: E402
import extract_c_ast  # type: ignore  # noqa: E402
import gen_c_wp  # type: ignore  # noqa: E402
import verify_c_batch  # type: ignore  # noqa: E402

C_AREAS = ("Modules", "Objects", "Python", "Parser")


def discover_todo_files() -> List[Tuple[str, int]]:
    counts: Dict[str, int] = collections.Counter()
    for area in C_AREAS:
        for p in sorted(METHODS_DIR.glob(f"{area}__*.tsv")):
            with p.open(newline="", encoding="utf-8") as f:
                for r in csv.DictReader(f, delimiter="\t", quoting=csv.QUOTE_NONE, escapechar="\\"):
                    if r.get("status") == "todo" and r["file"] != "Python/bytecodes.c":
                        counts[r["file"]] += 1
    # Sort descending by todo count so biggest wins happen first.
    return sorted(counts.items(), key=lambda kv: (-kv[1], kv[0]))


def load_done_keys(out_jsonl: pathlib.Path) -> Set[Tuple[str, int, str]]:
    done: Set[Tuple[str, int, str]] = set()
    if out_jsonl.exists():
        for ln in out_jsonl.read_text(encoding="utf-8").splitlines():
            if not ln.strip():
                continue
            try:
                r = json.loads(ln)
                done.add((r["file"], int(r["line"]), r["name"]))
            except Exception:
                pass
    return done


def load_done_files(path: pathlib.Path) -> Set[str]:
    if not path.exists():
        return set()
    return {ln.strip() for ln in path.read_text(encoding="utf-8").splitlines() if ln.strip()}


def write_summary(out_jsonl: pathlib.Path, done_files_path: pathlib.Path, summary_path: pathlib.Path, clang_errs: Dict[str, str]) -> Dict[str, Any]:
    rows_by_id: Dict[str, Dict[str, Any]] = {}
    if out_jsonl.exists():
        for ln in out_jsonl.read_text(encoding="utf-8").splitlines():
            if not ln.strip():
                continue
            try:
                r = json.loads(ln)
                rows_by_id[r["id"]] = r
            except Exception:
                pass
    st = collections.Counter(r.get("status", "?") for r in rows_by_id.values())
    by_area = collections.Counter(r["file"].split("/")[0] for r in rows_by_id.values() if r.get("status") == "proven")
    fail_top = collections.Counter(str(r.get("err", ""))[:80] for r in rows_by_id.values() if r.get("status") == "lean_fail")
    todo_files = discover_todo_files()
    done_files = load_done_files(done_files_path)
    summary = {
        "total_todo_files": len(todo_files),
        "done_files": len(done_files),
        "remaining_files": len([f for f, _ in todo_files if f not in done_files]),
        "unique_records": len(rows_by_id),
        "proven": st.get("proven", 0),
        "lean_fail": st.get("lean_fail", 0),
        "no_spec": st.get("no_spec", 0),
        "proven_by_area": dict(by_area),
        "top_lean_fails": fail_top.most_common(10),
        "clang_errors_count": len(clang_errs),
        "clang_errors_sample": list(clang_errs.items())[:10],
    }
    summary_path.write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    return summary


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=str(DEFAULT_OUT))
    ap.add_argument("--summary", default=str(DEFAULT_SUMMARY))
    ap.add_argument("--done-files", default=str(DEFAULT_DONE_FILES))
    ap.add_argument("--workers", type=int, default=2)
    ap.add_argument("--lean-timeout", type=int, default=35)
    ap.add_argument("--max-heartbeats", type=int, default=35000)
    ap.add_argument("--batch-size", type=int, default=24)
    ap.add_argument("--pool-size", type=int, default=48)
    ap.add_argument("--max-files", type=int, default=0, help="0 = all remaining files")
    ap.add_argument("--max-seconds", type=int, default=0, help="Soft wall-clock stop before host timeout")
    ap.add_argument("--emit-wave", type=int, default=0, help="If >0, emit all proven rows in --out as CWave<N>*")
    ap.add_argument("--max-per-file", type=int, default=25)
    ap.add_argument("--skip-sweep", action="store_true")
    args = ap.parse_args()

    out_jsonl = pathlib.Path(args.out)
    summary_path = pathlib.Path(args.summary)
    done_files_path = pathlib.Path(args.done_files)
    out_jsonl.parent.mkdir(parents=True, exist_ok=True)
    clang_errs: Dict[str, str] = {}

    if not args.skip_sweep:
        import os as _os
        import queue as _queue
        import signal as _signal
        import subprocess as _subprocess

        t_start = time.time()
        todo_files = discover_todo_files()
        done_files = load_done_files(done_files_path)
        done_keys = load_done_keys(out_jsonl)
        file_queue = [(f, n) for f, n in todo_files if f not in done_files]
        if args.max_files > 0:
            file_queue = file_queue[: args.max_files]
        print(
            f"C_V2_SWEEP start (WarmLean LSP): queue={len(file_queue)} files "
            f"(total_todo_files={len(todo_files)}, already_done_files={len(done_files)}, "
            f"done_keys={len(done_keys)}, workers={args.workers}, hb={args.max_heartbeats}, to={args.lean_timeout}s)",
            flush=True,
        )

        fast_hdr = verify_c_batch.HEADER + f"set_option maxHeartbeats {args.max_heartbeats}\n"
        lean_bin, lean_env = verify_c_batch._get_lean_cmd_and_env()
        lean_cwd = str(REPO_ROOT / "lean")

        class _WarmLeanWorker:
            def __init__(self, wid: int) -> None:
                self.wid = wid
                self.uri = f"file:///tmp/cwp_warm_{_os.getpid()}_{wid}.lean"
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
                self.p = _subprocess.Popen(
                    [lean_bin, "--server", "-j", "1"],
                    cwd=lean_cwd,
                    env=lean_env,
                    stdin=_subprocess.PIPE,
                    stdout=_subprocess.PIPE,
                    stderr=_subprocess.DEVNULL,
                    start_new_session=True,
                )
                threading.Thread(target=self._reader, args=(self.p,), daemon=True).start()
                self._send({
                    "jsonrpc": "2.0", "id": 1, "method": "initialize",
                    "params": {
                        "processId": _os.getpid(),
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
                            "uri": self.uri, "languageId": "lean", "version": 1, "text": fast_hdr,
                        }
                    },
                })
                self._wait_ver(1, 30)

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
                            "contentChanges": [{"text": fast_hdr + code + "\n"}],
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
                        _os.killpg(self.p.pid, _signal.SIGKILL)
                    except OSError:
                        pass
                    try:
                        self.p.wait(timeout=3)
                    except Exception:
                        pass
                    self.p = None

        io_lock = threading.Lock()
        stop_ev = threading.Event()
        work_q: _queue.Queue[Any] = _queue.Queue(maxsize=128)
        file_rem: Dict[str, int] = {}
        file_stats: Dict[str, List[int]] = {}  # rel -> [ok, fail, nospec]
        tot_ok = 0
        tot_fail = 0
        tot_files_done = 0

        def _mark_file_complete(rel: str) -> None:
            nonlocal tot_files_done
            with done_files_path.open("a", encoding="utf-8") as df:
                df.write(rel + "\n")
            ok_c, fail_c, ns_c = file_stats.pop(rel, [0, 0, 0])
            tot_files_done += 1
            print(
                f"  DONE {rel}: ok={ok_c} fail={fail_c} nospec={ns_c} "
                f"(files_done={tot_files_done}, tot_ok={tot_ok}, tot_fail={tot_fail}, "
                f"elapsed={round(time.time() - t_start, 1)}s)",
                flush=True,
            )

        def _worker_fn(wid: int) -> None:
            nonlocal tot_ok, tot_fail
            w = _WarmLeanWorker(wid)
            try:
                while True:
                    item = work_q.get()
                    if item is None:
                        work_q.task_done()
                        break
                    rel, s = item
                    if stop_ev.is_set():
                        work_q.task_done()
                        continue
                    ok, err = w.check(s["code"], timeout_s=args.lean_timeout)
                    if not ok and "_ir" in s:
                        try:
                            sp_snip = gen_c_wp.emit_entry_snippet(s["_ir"], s["lean_name"], single_path_only=True)
                        except RecursionError:
                            sp_snip = None
                        if sp_snip is not None and sp_snip["code"] != s["code"]:
                            sp_ok, sp_err = w.check(sp_snip["code"], timeout_s=args.lean_timeout)
                            if sp_ok:
                                s = sp_snip
                                ok, err = True, ""
                            else:
                                err = sp_err or err
                    rec: Dict[str, Any] = {
                        "id": s["id"], "file": s["file"], "line": int(s["line"]), "endline": int(s["endline"]),
                        "name": s["name"], "lean_name": s["lean_name"], "lines": s.get("lines", 0),
                        "has_loop": s.get("has_loop", False),
                        "status": "proven" if ok else "lean_fail",
                        "ok": ok, "err": err,
                    }
                    if ok:
                        rec["code"] = s["code"]
                        rec["entry_lit"] = s["entry_lit"]
                        rec["statement"] = s["statement"]
                        rec["source"] = s["source"]
                    with io_lock:
                        with out_jsonl.open("a", encoding="utf-8") as fh:
                            fh.write(json.dumps(rec) + "\n")
                        if ok:
                            tot_ok += 1
                            file_stats[rel][0] += 1
                        else:
                            tot_fail += 1
                            file_stats[rel][1] += 1
                        file_rem[rel] -= 1
                        if file_rem[rel] == 0:
                            del file_rem[rel]
                            _mark_file_complete(rel)
                    work_q.task_done()
            finally:
                w.close()

        threads = [threading.Thread(target=_worker_fn, args=(i,), daemon=True) for i in range(args.workers)]
        for th in threads:
            th.start()

        try:
            for f_idx, (rel, n_todo) in enumerate(file_queue, 1):
                if args.max_seconds > 0 and (time.time() - t_start) >= args.max_seconds:
                    print(f"SOFT_STOP after {round(time.time() - t_start, 1)}s (queued {f_idx - 1}/{len(file_queue)} files)", flush=True)
                    stop_ev.set()
                    break
                # Keep queue small so soft-stop finishes quickly without abandoning files mid-flight.
                while work_q.qsize() > 24:
                    if args.max_seconds > 0 and (time.time() - t_start) >= args.max_seconds:
                        stop_ev.set()
                        break
                    time.sleep(0.2)
                if stop_ev.is_set():
                    print(f"SOFT_STOP waiting for in-flight items after {round(time.time() - t_start, 1)}s", flush=True)
                    break
                if rel == "Python/ceval.c":
                    print(f"[{f_idx}/{len(file_queue)}] {rel} SKIP_GIANT_AST (clang json >6GB RAM; left remaining)", flush=True)
                    continue
                def _ext_alarm(signum: int, frame: Any) -> None:
                    raise TimeoutError("extract_timeout:35s")
                _prev_alrm = _signal.signal(_signal.SIGALRM, _ext_alarm)
                _signal.alarm(35)
                try:
                    res = extract_c_ast.extract_file(rel, status_filter="todo")
                except Exception as e:
                    with io_lock:
                        clang_errs[rel] = f"{type(e).__name__}:{str(e)[:120]}"
                        if not isinstance(e, TimeoutError):
                            with done_files_path.open("a", encoding="utf-8") as df:
                                df.write(rel + "\n")
                            tot_files_done += 1
                    print(f"[{f_idx}/{len(file_queue)}] {rel} EXTRACT_EXC: {clang_errs[rel]}", flush=True)
                    continue
                finally:
                    _signal.alarm(0)
                    _signal.signal(_signal.SIGALRM, _prev_alrm)

                if res.get("mode") in ("failed", "missing"):
                    clang_errs[rel] = str(res.get("error", res.get("mode")))[:120]

                no_specs: List[Dict[str, Any]] = []
                snips: List[Dict[str, Any]] = []
                for ir in res.get("extracted", []):
                    key = (ir["file"], int(ir["line"]), ir["name"])
                    if key in done_keys:
                        continue
                    done_keys.add(key)
                    lname = gen_c_wp.safe_ident(f"c_{ir['file']}_{ir['name']}_L{ir['line']}")
                    gen_err = "needs_spec"
                    def _gen_alarm(signum: int, frame: Any) -> None:
                        raise TimeoutError("gen_timeout:10s")
                    _prev_galrm = _signal.signal(_signal.SIGALRM, _gen_alarm)
                    _signal.alarm(10)
                    try:
                        snip = gen_c_wp.emit_entry_snippet(ir, lname)
                    except RecursionError:
                        snip = None
                        gen_err = "recursion_error"
                    except TimeoutError:
                        snip = None
                        gen_err = "gen_timeout:10s"
                    finally:
                        _signal.alarm(0)
                        _signal.signal(_signal.SIGALRM, _prev_galrm)
                    if snip is None:
                        no_specs.append({
                            "id": gen_c_wp.entry_id(ir["file"], int(ir["line"]), ir["name"]),
                            "file": ir["file"], "line": int(ir["line"]), "endline": int(ir["endline"]),
                            "name": ir["name"], "lines": ir.get("lines", 0), "has_loop": bool(ir.get("has_loop")),
                            "status": "no_spec", "ok": False, "err": gen_err,
                        })
                    else:
                        snip["lines"] = ir.get("lines", 0)
                        snip["has_loop"] = bool(ir.get("has_loop"))
                        snip["_ir"] = ir
                        snips.append(snip)

                with io_lock:
                    if no_specs:
                        with out_jsonl.open("a", encoding="utf-8") as fh:
                            for r in no_specs:
                                fh.write(json.dumps(r) + "\n")
                    file_stats[rel] = [0, 0, len(no_specs)]
                    if not snips:
                        _mark_file_complete(rel)
                    else:
                        file_rem[rel] = len(snips)
                for s in snips:
                    work_q.put((rel, s))
        finally:
            for _ in range(args.workers):
                work_q.put(None)
            for th in threads:
                th.join(timeout=60)


    summary = write_summary(out_jsonl, done_files_path, summary_path, clang_errs)
    print("SUMMARY:", json.dumps(summary), flush=True)

    if args.emit_wave > 0:
        rows_by_id: Dict[str, Dict[str, Any]] = {}
        if out_jsonl.exists():
            for ln in out_jsonl.read_text(encoding="utf-8").splitlines():
                if ln.strip():
                    r = json.loads(ln)
                    if r.get("status") == "proven":
                        rows_by_id[r["id"]] = r
        proven = sorted(rows_by_id.values(), key=lambda r: (r["file"], int(r["line"]), r["name"]))
        print(f"Emitting {len(proven)} proven entries as CWave{args.emit_wave}* (max_per_file={args.max_per_file})...", flush=True)
        emit_c_wave.emit_wave(proven, wave=args.emit_wave, max_per_file=args.max_per_file, prefix="CWave")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
