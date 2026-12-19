#!/usr/bin/env python3
"""c_wave_runner.py — Resumable blind C-API spec shard generator and CPython 3.15.2 evaluator.

Covers the 9,261 C `todo` rows in `coverage/methods/{Modules,Objects,Python,Parser}__*.tsv`.
Maps Python-exposed C-API / `_impl` functions to runtime callables (where resolvable),
exports blind shards (signature + docstring ONLY, zero C source code), evaluates blind
proposals against real CPython 3.15.2, and checkpoints outcomes in JSONL.
"""
from __future__ import annotations

import argparse
import collections
import csv
import glob
import importlib
import importlib.util
import inspect
import json
import os
import signal
import sys
from pathlib import Path
from typing import Any, Callable, Dict, List, Optional, Set, Tuple

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import c_pipeline

C_AREAS = ("Modules", "Objects", "Python", "Parser")

OBJECT_TYPE_MAP = {
    "Objects/listobject.c": ("builtins", "list"),
    "Objects/dictobject.c": ("builtins", "dict"),
    "Objects/setobject.c": ("builtins", "set"),
    "Objects/tupleobject.c": ("builtins", "tuple"),
    "Objects/unicodeobject.c": ("builtins", "str"),
    "Objects/bytesobject.c": ("builtins", "bytes"),
    "Objects/bytearrayobject.c": ("builtins", "bytearray"),
    "Objects/longobject.c": ("builtins", "int"),
    "Objects/floatobject.c": ("builtins", "float"),
    "Objects/complexobject.c": ("builtins", "complex"),
    "Objects/boolobject.c": ("builtins", "bool"),
    "Objects/rangeobject.c": ("builtins", "range"),
    "Objects/sliceobject.c": ("builtins", "slice"),
    "Objects/memoryobject.c": ("builtins", "memoryview"),
    "Objects/enumobject.c": ("builtins", "enumerate"),
    "Objects/typeobject.c": ("builtins", "type"),
    "Objects/odictobject.c": ("_collections", "OrderedDict"),
    "Objects/genericaliasobject.c": ("types", "GenericAlias"),
    "Objects/frameobject.c": ("types", "FrameType"),
    "Objects/codeobject.c": ("types", "CodeType"),
    "Objects/funcobject.c": ("types", "FunctionType"),
    "Objects/moduleobject.c": ("types", "ModuleType"),
    "Objects/typevarobject.c": ("typing", "TypeVar"),
}

MODULE_NAME_OVERRIDES = {
    "Modules/_collectionsmodule.c": "collections",
    "Modules/_functoolsmodule.c": "functools",
    "Modules/_operator.c": "operator",
    "Modules/_json.c": "_json",
    "Modules/_bisectmodule.c": "_bisect",
    "Modules/_heapqmodule.c": "_heapq",
    "Modules/_struct.c": "_struct",
    "Modules/binascii.c": "binascii",
    "Modules/mathmodule.c": "math",
    "Modules/cmathmodule.c": "cmath",
    "Modules/zlibmodule.c": "zlib",
    "Modules/arraymodule.c": "array",
    "Modules/itertoolsmodule.c": "itertools",
    "Modules/_stat.c": "_stat",
    "Modules/_randommodule.c": "_random",
    "Modules/_csv.c": "_csv",
    "Modules/_sha2.c": "_sha2",
    "Modules/_md5.c": "_md5",
    "Modules/_blake2/blake2b_impl.c": "_blake2",
    "Modules/_bz2module.c": "_bz2",
    "Modules/_lzma.c": "_lzma",
    "Modules/selectmodule.c": "select",
    "Modules/timemodule.c": "time",
    "Modules/unicodedata.c": "unicodedata",
    "Modules/_elementtree.c": "_elementtree",
    "Modules/_datetimemodule.c": "_datetime",
    "Modules/_asynciomodule.c": "_asyncio",
    "Modules/_pickle.c": "_pickle",
    "Modules/_zoneinfo.c": "_zoneinfo",
    "Modules/_ssl.c": "_ssl",
    "Modules/socketmodule.c": "_socket",
    "Modules/posixmodule.c": "os",
    "Modules/_hashopenssl.c": "_hashlib",
    "Modules/_sre/sre.c": "_sre",
    "Modules/pyexpat.c": "pyexpat",
    "Modules/_abc.c": "_abc",
    "Python/sysmodule.c": "sys",
    "Python/import.c": "_imp",
    "Python/context.c": "_contextvars",
    "Modules/faulthandler.c": "faulthandler",
    "Modules/hmacmodule.c": "_hmac",
    "Modules/gcmodule.c": "gc",
}

MODULE_DIR_OVERRIDES = {
    "Modules/_decimal/": "_decimal",
    "Modules/_ctypes/": "_ctypes",
    "Modules/_io/": "_io",
    "Modules/_sqlite/": "_sqlite3",
    "Modules/_multiprocessing/": "_multiprocessing",
}

EXTRA_PREFIX_HINTS = {
    "Python/bltinmodule.c": ("builtin",),
    "Objects/unicodeobject.c": ("unicode",),
    "Modules/posixmodule.c": ("os", "posix"),
    "Modules/socketmodule.c": ("sock", "socket"),
    "Modules/_sqlite/connection.c": ("pysqlite",),
    "Modules/_sqlite/cursor.c": ("pysqlite",),
    "Modules/_sre/sre.c": ("_sre", "sre"),
}


class SpecTimeout(Exception):
    pass


def _alarm(_s, _f):
    raise SpecTimeout("timed out")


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


def candidate_py_name(c_fn: str, prefix_hints: Tuple[str, ...] = ()) -> List[str]:
    names = []
    base = c_fn
    if base.endswith("_impl"):
        base = base[:-5]
    names.append(base)
    # Only strip leading prefixes that actually match the owning module/type stem.
    for hint in prefix_hints:
        h = hint.strip("_").lower()
        if not h:
            continue
        for pref in (f"{hint}_", f"_{h}_", f"{h}_"):
            if base.startswith(pref):
                stripped = base[len(pref):]
                if stripped and stripped not in names:
                    names.append(stripped)
    return names


def resolve_c_callable(c_file: str, c_fn: str) -> Tuple[Optional[Any], str]:
    """Best-effort resolution of a C-API / `_impl` function to its live Python callable."""
    mod_name: Optional[str] = None
    type_name: Optional[str] = None
    if c_file in OBJECT_TYPE_MAP:
        mod_name, type_name = OBJECT_TYPE_MAP[c_file]
    elif c_file in MODULE_NAME_OVERRIDES:
        mod_name = MODULE_NAME_OVERRIDES[c_file]
    elif c_file.startswith("Modules/"):
        for dpref, mname in MODULE_DIR_OVERRIDES.items():
            if c_file.startswith(dpref):
                mod_name = mname
                break
        if mod_name is None and c_file.endswith(".c") and "/" not in c_file[8:]:
            stem = c_file[8:-2]
            for cand in (stem, stem.removesuffix("module"), f"_{stem.removesuffix('module')}"):
                try:
                    importlib.import_module(cand)
                    mod_name = cand
                    break
                except Exception:
                    continue
        if mod_name is None:
            parts = c_file.split("/")
            if len(parts) >= 3:
                dname = parts[1]
                for cand in (dname, dname.lstrip("_"), f"_{dname.lstrip('_')}"):
                    try:
                        importlib.import_module(cand)
                        mod_name = cand
                        break
                    except Exception:
                        continue
    elif c_file == "Python/bltinmodule.c":
        mod_name = "builtins"

    if mod_name is None:
        return None, ""
    try:
        mod = importlib.import_module(mod_name)
    except Exception:
        return None, ""

    target = getattr(mod, type_name, None) if type_name else mod
    if target is None:
        return None, ""
    prefix = f"{mod_name}.{type_name}" if type_name else mod_name
    hints: List[str] = [mod_name]
    if mod_name.startswith("_"):
        hints.append(mod_name.lstrip("_"))
    if type_name:
        hints.append(type_name)
        hints.append(f"{mod_name}_{type_name}")
    hints.extend(EXTRA_PREFIX_HINTS.get(c_file, ()))
    cands = candidate_py_name(c_fn, tuple(hints))
    for nm in cands:
        if hasattr(target, nm):
            obj = getattr(target, nm)
            if callable(obj):
                return obj, f"{prefix}.{nm}"

    if c_file == "Modules/socketmodule.c" and c_fn.startswith("sock_"):
        sock_cls = getattr(mod, "socket", None)
        meth = c_fn[5:].removesuffix("_impl")
        if isinstance(sock_cls, type) and meth and hasattr(sock_cls, meth):
            obj = getattr(sock_cls, meth)
            if callable(obj):
                return obj, f"{mod_name}.socket.{meth}"

    if type_name is None:
        for cand_nm in cands:
            for cls_name, cls_obj in vars(mod).items():
                if not isinstance(cls_obj, type):
                    continue
                for pref in (f"{cls_name}_", f"{cls_name.lower()}_"):
                    if cand_nm.startswith(pref):
                        meth = cand_nm[len(pref):]
                        if meth and hasattr(cls_obj, meth):
                            obj = getattr(cls_obj, meth)
                            if callable(obj):
                                return obj, f"{mod_name}.{cls_name}.{meth}"
    return None, ""


def resolve_from_path(py_path: str) -> Optional[Any]:
    if not py_path:
        return None
    parts = py_path.split(".")
    for split_i in range(len(parts) - 1, 0, -1):
        mod_name = ".".join(parts[:split_i])
        try:
            obj: Any = importlib.import_module(mod_name)
        except Exception:
            continue
        ok = True
        for attr in parts[split_i:]:
            if hasattr(obj, attr):
                obj = getattr(obj, attr)
            else:
                ok = False
                break
        if ok and callable(obj):
            return obj
    return None


def cmd_make_shard(args) -> None:
    repo_root = Path(args.repo_root).resolve()
    ckpt_path = Path(args.checkpoint)
    if not ckpt_path.is_absolute():
        ckpt_path = repo_root / ckpt_path
    out_dir = Path(args.out_dir).resolve()
    out_dir.mkdir(parents=True, exist_ok=True)

    done = load_checkpoint_keys(ckpt_path)
    rows = c_pipeline.load_c_todo_rows(repo_root)

    # Prioritize resolvable c_api_method / type_slot rows first
    prioritized: List[Tuple[int, Dict[str, str], Optional[Any], str]] = []
    for r in rows:
        key = f"{r['file']}::{r['name']}"
        if key in done:
            continue
        kind = c_pipeline.classify_c_fn(r["name"])
        if (
            kind == "c_api_method"
            or kind == "type_slot"
            or r["file"] in OBJECT_TYPE_MAP
            or r["file"] in MODULE_NAME_OVERRIDES
            or r["file"] == "Python/bltinmodule.c"
            or r["file"].startswith("Modules/")
        ):
            obj, py_path = resolve_c_callable(r["file"], r["name"])
            if obj is not None:
                prioritized.append((0, r, obj, py_path))
                if len([x for x in prioritized if x[0] == 0]) >= args.shard_size:
                    break
            elif kind == "c_api_method":
                prioritized.append((1, r, None, ""))
    prioritized.sort(key=lambda x: (x[0], x[1]["file"], x[1]["name"]))
    selected = prioritized[: args.shard_size]

    blind_items = []
    meta_items = []
    for idx, (_prio, r, obj, py_path) in enumerate(selected):
        sig = ""
        doc = ""
        if obj is not None:
            try:
                sig = str(inspect.signature(obj))
            except Exception:
                sig = "(...)"
            try:
                doc = inspect.getdoc(obj) or ""
            except Exception:
                doc = ""
            if len(doc) > 1000:
                doc = doc[:1000] + "\n...[truncated]"
        item = {
            "id": idx,
            "key": f"{r['file']}::{r['name']}",
            "c_file": r["file"],
            "name": r["name"],
            "area": r["area"],
            "kind": c_pipeline.classify_c_fn(r["name"]),
            "py_callable_path": py_path,
            "signature": sig,
            "docstring": doc,
        }
        meta_items.append(item)
        blind_items.append({
            "id": idx,
            "c_file": r["file"],
            "name": r["name"],
            "kind": item["kind"],
            "py_callable_path": py_path,
            "signature": sig,
            "docstring": doc,
        })

    (out_dir / "c_shard.json").write_text(json.dumps(blind_items, indent=2), encoding="utf-8")
    (out_dir / "c_meta.json").write_text(json.dumps(meta_items, indent=2), encoding="utf-8")
    n_res = sum(1 for x in meta_items if x["py_callable_path"])
    print(f"C shard written: {len(meta_items)} rows ({n_res} resolved to live CPython 3.15.2 callables)")


def _run_in_fork(fn_thunk: Callable[[], Any], timeout_s: int) -> Tuple[str, str]:
    r_fd, w_fd = os.pipe()
    pid = os.fork()
    if pid == 0:
        os.close(r_fd)
        signal.signal(signal.SIGALRM, _alarm)
        signal.alarm(timeout_s)
        try:
            res = bool(fn_thunk())
            payload = json.dumps({"ok": res, "err": ""}).encode("utf-8")
        except BaseException as e:
            payload = json.dumps({"ok": False, "err": f"{type(e).__name__}: {e}"}).encode("utf-8")
        finally:
            signal.alarm(0)
        try:
            view = memoryview(payload)
            while view:
                written = os.write(w_fd, view)
                view = view[written:]
        except OSError:
            pass
        os.close(w_fd)
        os._exit(0)

    os.close(w_fd)
    chunks: List[bytes] = []
    try:
        while True:
            chunk = os.read(r_fd, 4096)
            if not chunk:
                break
            chunks.append(chunk)
    finally:
        os.close(r_fd)
    _, status = os.waitpid(pid, 0)
    if os.WIFSIGNALED(status):
        return ("signal", f"signal:{os.WTERMSIG(status)}")
    raw = b"".join(chunks).decode("utf-8", errors="replace").strip()
    if not raw:
        return ("false_or_exc", f"empty_child_exit:{os.waitstatus_to_exitcode(status)}")
    try:
        data = json.loads(raw)
    except Exception as e:
        return ("false_or_exc", f"bad_child_payload:{e}")
    if data.get("ok"):
        return ("ok", "")
    return ("false_or_exc", str(data.get("err", "")))


def cmd_eval_shard(args) -> None:
    repo_root = Path(args.repo_root).resolve()
    ckpt_path = Path(args.checkpoint)
    if not ckpt_path.is_absolute():
        ckpt_path = repo_root / ckpt_path

    metas = json.loads(Path(args.meta).read_text(encoding="utf-8"))
    spec = importlib.util.spec_from_file_location("c_proposals", str(args.proposals))
    if spec is None or spec.loader is None:
        raise RuntimeError(f"Could not load {args.proposals}")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    proposals = getattr(mod, "PROPOSALS", {})
    skipped = getattr(mod, "SKIPPED", {})

    counts = collections.Counter()
    skip_reasons = collections.Counter()
    rows_out: List[Dict[str, Any]] = []

    for m in metas:
        rid = m["id"]
        key = m["key"]
        if rid in skipped or rid not in proposals or proposals[rid] is None:
            reason = str(skipped.get(rid, "no_proposal"))
            counts["skip"] += 1
            skip_reasons[reason[:60]] += 1
            rows_out.append({
                "id": rid, "key": key, "c_file": m["c_file"], "name": m["name"],
                "kind": m["kind"], "py_callable_path": m.get("py_callable_path", ""),
                "status": "skip", "reason": reason, "truth_ok": False, "fake_killed": False,
            })
            continue

        fn = resolve_from_path(m.get("py_callable_path", ""))
        if fn is None:
            counts["resolve_fail"] += 1
            rows_out.append({
                "id": rid, "key": key, "c_file": m["c_file"], "name": m["name"],
                "kind": m["kind"], "py_callable_path": m.get("py_callable_path", ""),
                "status": "resolve_fail", "truth_ok": False, "fake_killed": False,
            })
            continue

        spec_fn = proposals[rid]
        kind, detail = _run_in_fork(lambda: spec_fn(fn), timeout_s=3)
        truth_ok = (kind == "ok")
        truth_err = "" if truth_ok else (detail or "spec returned False on real C callable")

        # Behavioral sanity check: spec must reject trivial dummy stubs (return None / return 0 / identity)
        fake_killed = False
        if truth_ok:
            fakes = [
                lambda *a, **kw: None,
                lambda *a, **kw: 0,
                lambda *a, **kw: "",
                lambda *a, **kw: False,
                lambda *a, **kw: True,
                lambda *a, **kw: (a[0] if a else None),
            ]
            killed_cnt = 0
            for fake in fakes:
                f_kind, _ = _run_in_fork(lambda f=fake: spec_fn(f), timeout_s=2)
                if f_kind != "ok":
                    killed_cnt += 1
            fake_killed = killed_cnt == len(fakes)

        if truth_ok:
            counts["truth_ok"] += 1
        else:
            counts["truth_fail"] += 1
        if truth_ok and fake_killed:
            counts["strong_c_spec"] += 1

        rows_out.append({
            "id": rid, "key": key, "c_file": m["c_file"], "name": m["name"],
            "kind": m["kind"], "py_callable_path": m.get("py_callable_path", ""),
            "status": "strong" if (truth_ok and fake_killed) else ("weak" if truth_ok else "truth_fail"),
            "truth_ok": truth_ok, "truth_err": truth_err, "fake_killed": fake_killed,
        })

    summary = {
        "total": len(metas),
        "counts": dict(counts),
        "top_skip_reasons": skip_reasons.most_common(10),
        "rows": rows_out,
    }
    Path(args.summary_out).write_text(json.dumps(summary, indent=2), encoding="utf-8")

    if args.commit_checkpoint:
        done = load_checkpoint_keys(ckpt_path)
        ckpt_path.parent.mkdir(parents=True, exist_ok=True)
        added = 0
        with open(ckpt_path, "a", encoding="utf-8") as cf:
            for r in rows_out:
                if r["key"] in done:
                    continue
                cf.write(json.dumps(r) + "\n")
                added += 1
        print(f"C checkpoint updated: +{added} records -> {ckpt_path}")

    print(
        f"[C shard] total={len(metas)} skip={counts['skip']} "
        f"truth_ok={counts['truth_ok']} truth_fail={counts['truth_fail']} "
        f"strong_c_spec={counts['strong_c_spec']}"
    )


def cmd_classify_internals(args) -> None:
    repo_root = Path(args.repo_root).resolve()
    ckpt_path = Path(args.checkpoint)
    if not ckpt_path.is_absolute():
        ckpt_path = repo_root / ckpt_path

    done = load_checkpoint_keys(ckpt_path)
    rows = c_pipeline.load_c_todo_rows(repo_root)

    classified: List[Dict[str, Any]] = []
    remaining_by_kind = collections.Counter()
    remaining_live = 0

    for r in rows:
        key = f"{r['file']}::{r['name']}"
        if key in done:
            continue
        kind = c_pipeline.classify_c_fn(r["name"])
        obj, _ = resolve_c_callable(r["file"], r["name"])
        if kind == "internal_helper" and obj is None:
            classified.append({
                "id": -1,
                "key": key,
                "c_file": r["file"],
                "name": r["name"],
                "kind": "internal_helper",
                "py_callable_path": "",
                "status": "skip",
                "reason": "non_python_internal_helper",
                "truth_ok": False,
                "fake_killed": False,
            })
        else:
            remaining_by_kind[kind] += 1
            if obj is not None:
                remaining_live += 1

    added = 0
    if args.commit_checkpoint:
        ckpt_path.parent.mkdir(parents=True, exist_ok=True)
        with open(ckpt_path, "a", encoding="utf-8") as cf:
            for rec in classified:
                if rec["key"] in done:
                    continue
                done.add(rec["key"])
                cf.write(json.dumps(rec) + "\n")
                added += 1
        print(f"C checkpoint updated: +{added} internal_helper skips -> {ckpt_path}")

    print(
        f"[classify-internals] classified={len(classified)} committed={added} | "
        f"remaining={sum(remaining_by_kind.values())} (live_resolvable={remaining_live}) "
        f"by_kind={dict(remaining_by_kind)}"
    )


def main() -> None:
    ap = argparse.ArgumentParser(description="Resumable C-API blind spec shard runner.")
    sub = ap.add_subparsers(dest="cmd", required=True)

    p_mk = sub.add_parser("make-shard")
    p_mk.add_argument("--repo-root", default="/tmp/bytecode-wp-wt")
    p_mk.add_argument("--checkpoint", default="coverage/c_pipeline_checkpoint.jsonl")
    p_mk.add_argument("--shard-size", type=int, default=60)
    p_mk.add_argument("--out-dir", required=True)
    p_mk.set_defaults(func=cmd_make_shard)

    p_ev = sub.add_parser("eval-shard")
    p_ev.add_argument("--repo-root", default="/tmp/bytecode-wp-wt")
    p_ev.add_argument("--meta", required=True)
    p_ev.add_argument("--proposals", required=True)
    p_ev.add_argument("--checkpoint", default="coverage/c_pipeline_checkpoint.jsonl")
    p_ev.add_argument("--summary-out", required=True)
    p_ev.add_argument("--commit-checkpoint", action="store_true")
    p_ev.set_defaults(func=cmd_eval_shard)

    p_ci = sub.add_parser("classify-internals")
    p_ci.add_argument("--repo-root", default="/tmp/bytecode-wp-wt")
    p_ci.add_argument("--checkpoint", default="coverage/c_pipeline_checkpoint.jsonl")
    p_ci.add_argument("--commit-checkpoint", action="store_true")
    p_ci.set_defaults(func=cmd_classify_internals)

    args = ap.parse_args()
    args.func(args)


if __name__ == "__main__":
    main()
