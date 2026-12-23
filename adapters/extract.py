#!/usr/bin/env python3
"""Extract a Python function/method and resolve its stdlib calls against romi-index.json.

Usage:
  python3 adapters/extract.py path/to/file.py::qualname [--index romi-index.json] [--human]
"""

from __future__ import annotations

import argparse
import ast
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

# CPython stdlib modules whose pure-Python or C twins appear under alternate prefixes in romi-index.json.
MODULE_ALIASES: dict[str, list[str]] = {
    "datetime": ["datetime", "_pydatetime"],
    "decimal": ["decimal", "_pydecimal"],
    "bisect": ["bisect", "_bisect"],
    "heapq": ["heapq", "_heapq"],
    "json": ["json", "json.decoder", "json.encoder", "_json"],
    "functools": ["functools", "_functools"],
    "operator": ["operator", "_operator"],
    "collections": ["collections", "collections.abc", "_collections"],
    "email": [
        "email",
        "email._header_value_parser",
        "email.header",
        "email.message",
        "email.utils",
    ],
    "pickle": ["pickle", "_pickle"],
    "io": ["io", "_pyio", "_io"],
    "fractions": ["fractions"],
    "ipaddress": ["ipaddress"],
    "calendar": ["calendar"],
    "statistics": ["statistics"],
    "itertools": ["itertools"],
    "math": ["math"],
    "re": ["re", "re._parser", "re._compiler"],
}

BUILTIN_FEATURES: dict[str, tuple[str, str]] = {
    "Binary64": ("PyLean.Binary64.Model", "float literal/arithmetic"),
    "RangeSlice": ("PyLean.RangeSlice.Model", "range() or slice"),
    "DictSet": ("PyLean.DictSet.Views", "dict/set literal or constructor"),
    "StrSearch": ("PyLean.StrSearch.Model", "string search method"),
}

STR_SEARCH_METHODS = {
    "find", "rfind", "index", "rindex", "count",
    "startswith", "endswith", "split", "rsplit", "replace",
}


def parse_target(target: str) -> tuple[Path, str]:
    if "::" not in target:
        raise ValueError(f"target must be <file.py>::<qualname>, got {target!r}")
    file_part, qual = target.split("::", 1)
    if not file_part or not qual:
        raise ValueError(f"invalid target {target!r}")
    return Path(file_part), qual


def find_node(tree: ast.Module, qualname: str) -> ast.FunctionDef | ast.AsyncFunctionDef | ast.ClassDef | None:
    parts = qualname.split(".")
    cur_body: list[ast.stmt] = tree.body
    node: ast.AST | None = None
    for idx, part in enumerate(parts):
        found = None
        for stmt in cur_body:
            if isinstance(stmt, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)) and stmt.name == part:
                found = stmt
                break
        if found is None:
            return None
        node = found
        if idx + 1 < len(parts):
            cur_body = found.body  # type: ignore[assignment]
    return node  # type: ignore[return-value]


def collect_module_defs(tree: ast.Module) -> set[str]:
    names: set[str] = set()
    for stmt in tree.body:
        if isinstance(stmt, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)):
            names.add(stmt.name)
    return names


def collect_imports(tree: ast.Module) -> tuple[dict[str, str], dict[str, str]]:
    """Return (mod_aliases, imported_symbols).

    mod_aliases: local_name -> full_module_name (from `import a.b as c`)
    imported_symbols: local_name -> "module.symbol" (from `from m import x as y`)
    """
    mod_aliases: dict[str, str] = {}
    imported_syms: dict[str, str] = {}
    for node in ast.walk(tree):
        if isinstance(node, ast.Import):
            for alias in node.names:
                local = alias.asname or alias.name.split(".")[0]
                target = alias.name if alias.asname else alias.name.split(".")[0]
                mod_aliases[local] = target
        elif isinstance(node, ast.ImportFrom):
            if node.level == 0 and node.module:
                for alias in node.names:
                    if alias.name == "*":
                        continue
                    local = alias.asname or alias.name
                    imported_syms[local] = f"{node.module}.{alias.name}"
    return mod_aliases, imported_syms


def attr_chain(node: ast.AST) -> str | None:
    parts: list[str] = []
    cur = node
    while isinstance(cur, ast.Attribute):
        parts.append(cur.attr)
        cur = cur.value
    if isinstance(cur, ast.Name):
        parts.append(cur.id)
        return ".".join(reversed(parts))
    return None


def format_signature(node: ast.FunctionDef | ast.AsyncFunctionDef) -> str:
    prefix = "async def " if isinstance(node, ast.AsyncFunctionDef) else "def "
    args_str = ast.unparse(node.args)
    ret = f" -> {ast.unparse(node.returns)}" if node.returns is not None else ""
    return f"{prefix}{node.name}({args_str}){ret}"


def expand_prefixes(mod_name: str) -> list[str]:
    top = mod_name.split(".")[0]
    out: list[str] = [mod_name]
    for alias in MODULE_ALIASES.get(top, ()):
        if alias not in out:
            out.append(alias)
        if "." in mod_name:
            sub = alias + mod_name[len(top):]
            if sub not in out:
                out.append(sub)
    return out


def build_suffix_lookup(symbols: dict[str, dict]) -> dict[tuple[str, str], list[str]]:
    """Map (mod_prefix, method_name) -> matching symbol keys for base-class resolution."""
    out: dict[tuple[str, str], list[str]] = {}
    for key in symbols:
        if key.startswith(("c:", "grammar:")) or "@" in key:
            continue
        parts = key.split(".")
        if len(parts) < 2:
            continue
        method = parts[-1]
        for i in range(1, len(parts)):
            pref = ".".join(parts[:i])
            out.setdefault((pref, method), []).append(key)
    return out


def rank_symbol(key: str, info: dict, preferred_cls: str | None = None) -> tuple:
    rev = 0 if info["review_status"] == "FAITHFUL" else (1 if info["review_status"] == "UNREVIEWED" else 2)
    hyg = 0 if info["import_hygiene"] == "clean" else (1 if info["import_hygiene"] == "pulls_props" else 2)
    cls_rank = 2
    if preferred_cls:
        if f".{preferred_cls}." in key:
            cls_rank = 0
        elif "._Base" in key:
            cls_rank = 1
    return (rev, cls_rank, hyg, len(info["required_areas"]), key)


def resolve_symbol(
    candidate_fq: str,
    symbols: dict[str, dict],
    suffix_lookup: dict[tuple[str, str], list[str]],
) -> tuple[str, dict] | None:
    parts = candidate_fq.split(".")
    if len(parts) < 2:
        return None
    # Try exact or aliased prefix + remainder (including .__init__ / .__new__ for class calls).
    matches: list[tuple[str, dict, str | None]] = []
    for split_at in range(len(parts) - 1, 0, -1):
        mod_part = ".".join(parts[:split_at])
        rem_parts = parts[split_at:]
        rem = ".".join(rem_parts)
        for pref in expand_prefixes(mod_part):
            for exact in (f"{pref}.{rem}", f"{pref}.{rem}.__init__", f"{pref}.{rem}.__new__"):
                if exact in symbols:
                    matches.append((exact, symbols[exact], rem_parts[0] if len(rem_parts) >= 2 else None))
            if not matches and len(rem_parts) >= 1:
                method = rem_parts[-1]
                pref_cls = rem_parts[-2] if len(rem_parts) >= 2 else None
                for k in suffix_lookup.get((pref, method), ()):
                    # Avoid unrelated class methods when class is specified unless base class.
                    if pref_cls and f".{pref_cls}." not in k and "._Base" not in k:
                        continue
                    matches.append((k, symbols[k], pref_cls))
        if matches:
            break
    if not matches:
        return None
    best_k, best_info, _ = min(matches, key=lambda t: rank_symbol(t[0], t[1], t[2]))
    return best_k, best_info


def extract_target(file_path: Path, qualname: str, index_path: Path) -> dict:
    if not file_path.exists():
        raise FileNotFoundError(f"source file not found: {file_path}")
    source = file_path.read_text(encoding="utf-8")
    source_lines = source.splitlines()
    tree = ast.parse(source, filename=str(file_path))

    node = find_node(tree, qualname)
    if node is None:
        raise LookupError(f"symbol {qualname!r} not found in {file_path}")

    decorators = getattr(node, "decorator_list", [])
    start_line = min([node.lineno] + [d.lineno for d in decorators])
    end_line = node.end_lineno or node.lineno
    snippet = "\n".join(source_lines[start_line - 1:end_line])
    docstring = ast.get_docstring(node) if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef, ast.ClassDef)) else None
    signature = format_signature(node) if isinstance(node, (ast.FunctionDef, ast.AsyncFunctionDef)) else f"class {node.name}"

    mod_defs = collect_module_defs(tree)
    mod_aliases, imported_syms = collect_imports(tree)

    index = json.loads(index_path.read_text(encoding="utf-8"))
    symbols: dict[str, dict] = index["symbols"]
    suffix_lookup = build_suffix_lookup(symbols)

    local_helpers: set[str] = set()
    stdlib_refs: set[str] = set()
    active_modules: set[str] = set()
    attr_methods: set[str] = set()
    builtins_seen: set[str] = set()
    target_name = node.name

    # Collect imported module prefixes referenced anywhere inside the target.
    for sub in ast.walk(node):
        if isinstance(sub, ast.Constant) and isinstance(sub.value, float):
            builtins_seen.add("Binary64")
        elif isinstance(sub, ast.Slice):
            builtins_seen.add("RangeSlice")
        elif isinstance(sub, (ast.Dict, ast.Set, ast.DictComp, ast.SetComp)):
            builtins_seen.add("DictSet")
        elif isinstance(sub, ast.Name):
            if sub.id in mod_aliases:
                active_modules.add(mod_aliases[sub.id])
            elif sub.id in imported_syms:
                fq = imported_syms[sub.id]
                stdlib_refs.add(fq)
                active_modules.add(fq.rsplit(".", 1)[0])
        elif isinstance(sub, ast.Call):
            if isinstance(sub.func, ast.Name):
                fname = sub.func.id
                if fname in mod_defs and fname != target_name:
                    local_helpers.add(fname)
                if fname == "range":
                    builtins_seen.add("RangeSlice")
                elif fname in ("dict", "set"):
                    builtins_seen.add("DictSet")
                elif fname == "float":
                    builtins_seen.add("Binary64")
                if fname in imported_syms:
                    stdlib_refs.add(imported_syms[fname])
            elif isinstance(sub.func, ast.Attribute):
                chain = attr_chain(sub.func)
                if chain:
                    head, *rest = chain.split(".")
                    if head in mod_aliases:
                        stdlib_refs.add(".".join([mod_aliases[head]] + rest))
                    elif head in imported_syms:
                        stdlib_refs.add(".".join([imported_syms[head]] + rest))
                if sub.func.attr in STR_SEARCH_METHODS:
                    builtins_seen.add("StrSearch")
                attr_methods.add(sub.func.attr)
        elif isinstance(sub, ast.Attribute):
            chain = attr_chain(sub)
            if chain:
                head, *rest = chain.split(".")
                if head in mod_aliases:
                    stdlib_refs.add(".".join([mod_aliases[head]] + rest))
                elif head in imported_syms:
                    stdlib_refs.add(".".join([imported_syms[head]] + rest))
            attr_methods.add(sub.attr)

    # Resolve direct stdlib references.
    resolved: dict[str, dict] = {}
    for ref in sorted(stdlib_refs):
        hit = resolve_symbol(ref, symbols, suffix_lookup)
        if hit is not None:
            k, info = hit
            resolved[ref] = {"symbol": k, **info}

    # Resolve .method() calls on objects created from active stdlib modules (e.g., net.overlaps).
    for method in sorted(attr_methods):
        if method.startswith("__"):
            continue
        cands: list[tuple[str, dict]] = []
        for mod in sorted(active_modules):
            for pref in expand_prefixes(mod):
                for k in suffix_lookup.get((pref, method), ()):
                    cands.append((k, symbols[k]))
        if cands:
            best_k, best_info = min(cands, key=lambda kv: rank_symbol(kv[0], kv[1]))
            ref_key = f"*.{method}"
            if best_k not in {v["symbol"] for v in resolved.values()}:
                resolved[ref_key] = {"symbol": best_k, **best_info}

    recommended_imports: set[str] = set()
    required_areas: set[str] = set()
    known_bugs: list[dict] = []
    seen_bugs: set[str] = set()

    for ref, info in resolved.items():
        recommended_imports.add(info["lean_module"])
        required_areas.update(info["required_areas"])
        for bid in info.get("known_bugs", ()):
            if bid not in seen_bugs:
                seen_bugs.add(bid)
                known_bugs.append({"bug_id": bid, "symbol": info["symbol"], "ref": ref})

    builtin_hits: list[dict] = []
    for area in sorted(builtins_seen):
        mod, reason = BUILTIN_FEATURES[area]
        recommended_imports.add(mod)
        required_areas.update(["Core", area])
        builtin_hits.append({"area": area, "lean_module": mod, "reason": reason})

    if recommended_imports:
        required_areas.add("Core")

    return {
        "target": f"{file_path}::{qualname}",
        "file": str(file_path),
        "qualname": qualname,
        "start_line": start_line,
        "end_line": end_line,
        "signature": signature,
        "docstring": docstring,
        "source": snippet,
        "local_helpers": sorted(local_helpers),
        "imports_in_scope": {
            "modules": dict(sorted(mod_aliases.items())),
            "symbols": dict(sorted(imported_syms.items())),
        },
        "stdlib_matches": dict(sorted(resolved.items())),
        "builtin_features": builtin_hits,
        "recommended_imports": sorted(recommended_imports),
        "required_areas": sorted(required_areas),
        "known_bugs": known_bugs,
    }


def format_human(data: dict) -> str:
    lines = [
        f"Target: {data['target']} (lines {data['start_line']}-{data['end_line']})",
        f"Signature: {data['signature']}",
    ]
    if data["docstring"]:
        first_doc = data["docstring"].splitlines()[0]
        lines.append(f"Docstring: {first_doc}")
    if data["local_helpers"]:
        lines.append(f"Local helpers: {', '.join(data['local_helpers'])}")
    lines.append(f"Required areas: {', '.join(data['required_areas']) or '(none)'}")
    lines.append(f"Recommended imports: {', '.join(data['recommended_imports']) or '(none)'}")
    if data["stdlib_matches"]:
        lines.append("Stdlib matches:")
        for ref, info in data["stdlib_matches"].items():
            lines.append(
                f"  - {ref} -> {info['symbol']} "
                f"[{info['review_status']}, {info['import_hygiene']}] "
                f"({info['lean_module']})"
            )
    if data["builtin_features"]:
        lines.append("Builtin features:")
        for b in data["builtin_features"]:
            lines.append(f"  - {b['area']}: {b['reason']} ({b['lean_module']})")
    if data["known_bugs"]:
        lines.append("Known upstream bugs:")
        for b in data["known_bugs"]:
            lines.append(f"  ! {b['bug_id']} (via {b['symbol']})")
    return "\n".join(lines)


def main() -> None:
    ap = argparse.ArgumentParser(description="Extract Python function and resolve PyLean dependencies")
    ap.add_argument("target", help="<path/to/file.py>::<qualname>")
    ap.add_argument("--index", type=Path, default=ROOT / "romi-index.json")
    ap.add_argument("--human", action="store_true", help="Print human-readable summary")
    args = ap.parse_args()

    try:
        file_path, qualname = parse_target(args.target)
        data = extract_target(file_path, qualname, args.index)
    except Exception as exc:
        print(f"error: {exc}", file=sys.stderr)
        sys.exit(1)

    if args.human:
        print(format_human(data))
    else:
        print(json.dumps(data, indent=2))


if __name__ == "__main__":
    main()
