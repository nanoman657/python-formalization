#!/usr/bin/env python3
"""Fast Lean declaration/lemma name & signature lookup.

Aimed at `Unknown identifier` errors from guessing Lean 4 stdlib or project
lemma names. Searches both the project (`LEAN_DIR/PyLean`) and (optionally,
default on) the installed Lean 4 core/Std sources (`lean --print-prefix`).

usage:
  lean_find.py QUERY [QUERY ...] [--project-only | --std-only] [--limit N] [--kind KIND]

  All QUERY terms must match (case-insensitive substring against declaration
  name or signature; name matches rank above signature-only matches). Deprecated
  declarations are listed after current ones and marked `DEPRECATED, use NEW`.
  Examples:
    lean_find.py idxOf append
    lean_find.py nodup singleton --std-only
    lean_find.py floatPowCore --project-only

Env: LEAN_DIR = lake project dir (default: <script>/../lean).
"""
import argparse, os, re, subprocess, sys

LEAN_DIR = os.path.abspath(os.environ.get("LEAN_DIR") or
                           os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "lean"))

DECL_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*"
    r"(theorem|lemma|def|abbrev|structure|inductive|class|instance)\s+([A-Za-z_][A-Za-z0-9_'.]*)"
)
NS_RE = re.compile(r"^namespace\s+([A-Za-z_][A-Za-z0-9_'.]*)")
END_RE = re.compile(r"^end(?:\s+([A-Za-z_][A-Za-z0-9_'.]*))?\s*$")


def lean_std_src():
    env = dict(os.environ)
    env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + env.get("PATH", "")
    try:
        r = subprocess.run(["lake", "env", "lean", "--print-prefix"], cwd=LEAN_DIR, env=env,
                           capture_output=True, text=True, timeout=15)
        if r.returncode == 0:
            p = os.path.join(r.stdout.strip(), "src", "lean")
            if os.path.isdir(p):
                return p
    except Exception:
        pass
    return None


DEPRECATED_RE = re.compile(r"@\[[^\]]*\bdeprecated\b(?:\s+([A-Za-z_][A-Za-z0-9_'.]*))?")


def deprecation(lines, idx):
    """None if the declaration at `lines[idx]` is not deprecated; otherwise the name it was
    replaced by as written in the attribute (`contains_iff_mem` under `namespace List` means
    `List.contains_iff_mem`), or "" when the attribute names no replacement. The attribute
    `@[deprecated NEW (since := "...")]` sits on the lines just above the declaration, or on
    its own line."""
    block = [lines[idx]]
    j = idx - 1
    while j >= 0 and idx - j <= 4 and lines[j].lstrip().startswith("@["):
        block.append(lines[j])
        j -= 1
    m = DEPRECATED_RE.search(" ".join(reversed(block)))
    return None if not m else (m.group(1) or "")


def extract_sig(lines, start_idx):
    buf = []
    for j in range(start_idx, min(start_idx + 8, len(lines))):
        line = re.sub(r"--[^\n]*", "", lines[j])
        if ":=" in line:
            buf.append(line.split(":=", 1)[0])
            break
        if re.search(r"\bwhere\b", line):
            buf.append(re.split(r"\bwhere\b", line, maxsplit=1)[0])
            break
        buf.append(line)
    return re.sub(r"\s+", " ", " ".join(buf)).strip()


def search_root(root, label, queries, kind_filter):
    hits = []
    q_low = [q.lower() for q in queries]
    for dirpath, _, filenames in os.walk(root):
        for fn in sorted(filenames):
            if not fn.endswith(".lean"):
                continue
            path = os.path.join(dirpath, fn)
            rel = os.path.relpath(path, root)
            try:
                text = open(path, encoding="utf-8", errors="replace").read()
            except OSError:
                continue
            # Fast prefilter: every query term must appear somewhere in the file. A dotted
            # term such as `List.mem_filter` almost never appears literally: the declaration
            # is `theorem mem_filter` under `namespace List`, and the full name is only
            # assembled below. So test each dot-separated piece; the exact match against the
            # full name or the signature is still made per declaration.
            t_low = text.lower()
            if not all(piece in t_low for q in q_low for piece in q.split(".") if piece):
                continue
            lines = text.splitlines()
            ns_stack = []
            for idx, line in enumerate(lines):
                nm = NS_RE.match(line)
                if nm:
                    ns_stack.append(nm.group(1))
                    continue
                em = END_RE.match(line)
                if em and ns_stack:
                    ns_stack.pop()
                    continue
                m = DECL_RE.match(line)
                if not m:
                    continue
                kind, short_name = m.group(1), m.group(2)
                if kind_filter and kind != kind_filter:
                    continue
                full_name = ".".join(ns_stack + [short_name]) if ns_stack else short_name
                sig = extract_sig(lines, idx)
                fn_low = full_name.lower()
                sig_low = sig.lower()
                if not all((q in fn_low or q in sig_low) for q in q_low):
                    continue
                # Score: higher if all queries match in the declaration name itself
                name_hits = sum(1 for q in q_low if q in fn_low)
                exact_bonus = 2 if any(q == short_name.lower() or q == fn_low for q in q_low) else 0
                src_bonus = 1 if label == "proj" else 0
                dep = deprecation(lines, idx)
                # a deprecated name ranks one full name-hit below an equally good current one
                score = (name_hits * 3 + exact_bonus + src_bonus - (3 if dep is not None else 0),
                         -len(full_name))
                hits.append((score, label, rel, idx + 1, full_name, sig, dep))
    return hits


def main():
    ap = argparse.ArgumentParser(description="Search Lean 4 project & stdlib declarations by name/signature.")
    ap.add_argument("queries", nargs="+", help="Case-insensitive substrings (all must match)")
    ap.add_argument("--project-only", action="store_true", help="Search only LEAN_DIR/PyLean")
    ap.add_argument("--std-only", action="store_true", help="Search only installed Lean core/Std")
    ap.add_argument("--kind", default=None, help="Filter by kind: theorem, lemma, def, abbrev, structure, inductive")
    ap.add_argument("--limit", type=int, default=20, help="Max results (default: 20)")
    args = ap.parse_args()

    hits = []
    if not args.std_only:
        proj = os.path.join(LEAN_DIR, "PyLean")
        if os.path.isdir(proj):
            hits.extend(search_root(proj, "proj", args.queries, args.kind))
    if not args.project_only:
        std = lean_std_src()
        if std:
            hits.extend(search_root(std, "std", args.queries, args.kind))

    hits.sort(key=lambda x: (-x[0][0], -x[0][1], x[2], x[3]))
    print(f"Found {len(hits)} matching declarations (showing top {min(len(hits), args.limit)}):\n")
    for _, label, rel, ln, full_name, sig, dep in hits[: args.limit]:
        if len(sig) > 200:
            sig = sig[:197] + "..."
        flag = "" if dep is None else (f"  DEPRECATED, use {dep}" if dep else "  DEPRECATED")
        print(f"[{label}] {full_name}  ({rel}:{ln}){flag}")
        print(f"  {sig}")


if __name__ == "__main__":
    main()
