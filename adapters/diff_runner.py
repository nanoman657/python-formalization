#!/usr/bin/env python3
"""JSON-lines runtime differential-test adapter for ROMI Python targets.

Usage:
  python3 adapters/diff_runner.py --target path/to/file.py::qualname

Reads one JSON request per line on stdin:
  {"args": [...], "kwargs": {...}}
Optional fields:
  "fn": expected function/qualname sanity check
  "init_args": [...], "init_kwargs": {...}  (when targeting a class method)

Writes one JSON response per line on stdout:
  {"ok": <json_value>}
  {"exc": "<ClassName>", "msg": "<message>"}
  {"internal_error": "<reason>"}
"""

from __future__ import annotations

import argparse
import importlib.util
import json
import sys
from pathlib import Path
from typing import Any


def parse_target(target: str) -> tuple[Path, str]:
    if "::" not in target:
        raise ValueError(f"target must be <file.py>::<qualname>, got {target!r}")
    file_part, qual = target.split("::", 1)
    if not file_part or not qual:
        raise ValueError(f"invalid target {target!r}")
    return Path(file_part).resolve(), qual


def load_module(file_path: Path):
    if not file_path.exists():
        raise FileNotFoundError(f"target file not found: {file_path}")
    mod_name = f"_romi_target_{abs(hash(str(file_path)))}"
    spec = importlib.util.spec_from_file_location(mod_name, file_path)
    if spec is None or spec.loader is None:
        raise ImportError(f"could not load module spec for {file_path}")
    mod = importlib.util.module_from_spec(spec)
    sys.modules[mod_name] = mod
    spec.loader.exec_module(mod)
    return mod


def resolve_qualname(mod: Any, qualname: str) -> tuple[Any, Any | None]:
    """Return (attr, parent_obj). parent_obj is the owning class when attr is on a class."""
    parts = qualname.split(".")
    parent = None
    cur = mod
    for part in parts:
        parent = cur
        cur = getattr(cur, part)
    if not isinstance(parent, type):
        parent = None
    return cur, parent


def to_jsonable(value: Any) -> Any:
    if value is None or isinstance(value, (bool, int, float, str)):
        return value
    if isinstance(value, (bytes, bytearray)):
        return list(value)
    if isinstance(value, (list, tuple)):
        return [to_jsonable(v) for v in value]
    if isinstance(value, dict):
        return {str(k): to_jsonable(v) for k, v in value.items()}
    if isinstance(value, (set, frozenset)):
        items = [to_jsonable(v) for v in value]
        try:
            return sorted(items)
        except TypeError:
            return items
    return str(value)


def run_case(line: str, target_obj: Any, parent_cls: Any | None, expected_fn: str) -> dict[str, Any]:
    try:
        req = json.loads(line)
    except json.JSONDecodeError as exc:
        return {"internal_error": f"invalid JSON: {exc}"}
    if not isinstance(req, dict):
        return {"internal_error": "request must be a JSON object"}

    req_fn = req.get("fn")
    if req_fn is not None and req_fn not in (expected_fn, expected_fn.split(".")[-1]):
        return {"internal_error": f"fn mismatch: expected {expected_fn!r}, got {req_fn!r}"}

    args = req.get("args", [])
    kwargs = req.get("kwargs", {})
    if not isinstance(args, list) or not isinstance(kwargs, dict):
        return {"internal_error": "'args' must be a list and 'kwargs' must be an object"}

    try:
        if "init_args" in req or "init_kwargs" in req:
            if parent_cls is None:
                return {"internal_error": "init_args/init_kwargs provided for non-method target"}
            init_args = req.get("init_args", [])
            init_kwargs = req.get("init_kwargs", {})
            if not isinstance(init_args, list) or not isinstance(init_kwargs, dict):
                return {"internal_error": "'init_args' must be a list and 'init_kwargs' must be an object"}
            inst = parent_cls(*init_args, **init_kwargs)
            bound = getattr(inst, expected_fn.split(".")[-1])
            result = bound(*args, **kwargs)
        else:
            result = target_obj(*args, **kwargs)
    except Exception as exc:
        return {"exc": type(exc).__name__, "msg": str(exc)}

    try:
        return {"ok": to_jsonable(result)}
    except Exception as exc:
        return {"internal_error": f"result encoding failed: {exc}"}


def main() -> None:
    ap = argparse.ArgumentParser(description="JSONL differential-test runner for Python targets")
    ap.add_argument("--target", required=True, help="<path/to/file.py>::<qualname>")
    args = ap.parse_args()

    try:
        file_path, qualname = parse_target(args.target)
        mod = load_module(file_path)
        target_obj, parent_cls = resolve_qualname(mod, qualname)
    except Exception as exc:
        print(f"error: {exc}", file=sys.stderr)
        sys.exit(1)

    for raw in sys.stdin:
        line = raw.strip()
        if not line:
            continue
        resp = run_case(line, target_obj, parent_cls, qualname)
        print(json.dumps(resp, separators=(",", ":")), flush=True)


if __name__ == "__main__":
    main()
