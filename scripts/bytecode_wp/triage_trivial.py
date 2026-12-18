#!/usr/bin/env python3
"""Conservatively triage true single-field getters in `coverage/methods/Lib__*.py.tsv`
as `excluded` with a `trivial:` justification, matching `AGENTS.md`:

  "`trivial:` is only for a body that returns one field with no branch; it says
   there is nothing to prove, and it does not count as coverage."

Only marks a `todo` row `excluded` when:
  1. Its AST node is a `FunctionDef` matching the row's `(line, endline)` and `name` tail.
  2. It takes a parameter `self` (first arg) and no decorators other than optionally `@property`.
  3. Its body (excluding an optional leading string docstring) is a single statement:
     `return self.<attr>` (an `ast.Attribute` directly on `ast.Name('self')`).
  4. It has no existing `note` (to avoid clobbering `changed-in-3.15:` or `review:` notes).
"""
from __future__ import annotations

import argparse
import ast
import csv
import os
import sys


def find_repo_root() -> str:
    here = os.path.dirname(os.path.abspath(__file__))
    return os.path.abspath(os.path.join(here, "..", ".."))


def is_single_field_getter(node: ast.AST) -> str | None:
    if not isinstance(node, ast.FunctionDef):
        return None
    # Only allow no decorators or a single @property decorator
    for d in node.decorator_list:
        if not (isinstance(d, ast.Name) and d.id == "property"):
            return None
    # Must have `self` as the first positional parameter
    pos_args = node.args.posonlyargs + node.args.args
    if not pos_args or pos_args[0].arg != "self":
        return None
    if len(pos_args) != 1 or node.args.vararg or node.args.kwonlyargs or node.args.kwarg:
        return None
    # Body must be [return self.<attr>] with optional leading docstring
    body = list(node.body)
    if (
        body
        and isinstance(body[0], ast.Expr)
        and isinstance(body[0].value, ast.Constant)
        and isinstance(body[0].value.value, str)
    ):
        body = body[1:]
    if len(body) != 1 or not isinstance(body[0], ast.Return):
        return None
    val = body[0].value
    if (
        isinstance(val, ast.Attribute)
        and isinstance(val.value, ast.Name)
        and val.value.id == "self"
    ):
        return val.attr
    return None


def main() -> None:
    ap = argparse.ArgumentParser(description="Conservatively mark single-field getters as trivial: excluded.")
    ap.add_argument("--pylib", required=True, help="Path to CPython 3.15.2 Lib directory.")
    ap.add_argument("--repo", default=None, help="Repository root.")
    ap.add_argument("--dry-run", action="store_true", help="Report matches without modifying TSVs.")
    args = ap.parse_args()

    repo = os.path.abspath(args.repo or find_repo_root())
    methods_dir = os.path.join(repo, "coverage", "methods")
    tsvs = sorted(f for f in os.listdir(methods_dir) if f.startswith("Lib__") and f.endswith(".py.tsv"))

    total_excluded = 0
    files_changed = 0
    samples: list[str] = []

    for tsv in tsvs:
        rel_sub = tsv[len("Lib__") : -len(".tsv")].replace("__", "/")
        py_path = os.path.join(args.pylib, rel_sub)
        if not os.path.isfile(py_path):
            continue
        try:
            src = open(py_path, encoding="utf-8").read()
            tree = ast.parse(src, filename=f"Lib/{rel_sub}")
        except Exception:
            continue

        # Index FunctionDef nodes by (lineno, end_lineno)
        defs_by_span: dict[tuple[int, int], ast.FunctionDef] = {}
        for node in ast.walk(tree):
            if isinstance(node, ast.FunctionDef) and node.end_lineno is not None:
                defs_by_span[(node.lineno, node.end_lineno)] = node

        tsv_path = os.path.join(methods_dir, tsv)
        with open(tsv_path, encoding="utf-8", newline="") as f:
            reader = csv.reader(f, delimiter="\t")
            header = next(reader)
            rows = list(reader)

        changed = False
        for row in rows:
            if len(row) < 8:
                continue
            py_file, line_s, endline_s, name, sig, status, entry, note = row[:8]
            if status != "todo" or note.strip():
                continue
            try:
                span = (int(line_s), int(endline_s))
            except ValueError:
                continue
            fn_node = defs_by_span.get(span)
            if fn_node is None:
                continue
            if name.split(".")[-1] != fn_node.name:
                continue
            attr = is_single_field_getter(fn_node)
            if attr is None:
                continue
            ret_line = fn_node.body[-1].lineno
            row[5] = "excluded"
            row[6] = ""
            row[7] = f"trivial: returns self.{attr} (:{ret_line}), one field with no branch."
            changed = True
            total_excluded += 1
            if len(samples) < 15:
                samples.append(f"  {py_file}:{line_s} {name} -> self.{attr}")

        if changed:
            files_changed += 1
            if not args.dry_run:
                with open(tsv_path, "w", encoding="utf-8", newline="") as f:
                    writer = csv.writer(f, delimiter="\t", lineterminator="\n")
                    writer.writerow(header)
                    writer.writerows(rows)

    mode = "DRY RUN — would exclude" if args.dry_run else "Excluded"
    print(f"{mode} {total_excluded} single-field getters across {files_changed} files.")
    for s in samples:
        print(s)


if __name__ == "__main__":
    main()
