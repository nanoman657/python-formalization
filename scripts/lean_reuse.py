#!/usr/bin/env python3
"""Reuse finder: list proven theorems about the definitions a target mentions.

Replaces 9-16 exploratory grep/view calls at the start of a proof by extracting
the project definitions referenced by a target declaration (plus optional 1-hop
expansion) and ranking matching proven theorem/lemma *statements* (no proofs)
by inverse-document-frequency (IDF) so specific definitions outrank common types.

usage:
  lean_reuse.py TARGET [--depth N] [--limit N] [--dir SUBDIR]
      TARGET is a declaration name (e.g. PowTwin).
  lean_reuse.py --sym SYM [SYM ...] [--limit N] [--dir SUBDIR]
      Directly list proven theorems whose statement mentions any of SYM.

Env: LEAN_DIR = lake project dir (default: <script>/../lean).
"""
import argparse, math, os, re, sys
from collections import Counter, defaultdict

LEAN_DIR = os.path.abspath(os.environ.get("LEAN_DIR") or
                           os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "lean"))

TOP_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*"
    r"(theorem|lemma|def|abbrev|structure|inductive|class)\s+([A-Za-z_][A-Za-z0-9_'.]*)"
)
IDENT_RE = re.compile(r"\b([A-Za-z_][A-Za-z0-9_']*)\b")
BLOCK_COMMENT_RE = re.compile(r"/-[^-]*?(?:-/|$)")
STOP_WORDS = {
    "Prop", "Type", "Sort", "Nat", "Int", "Bool", "String", "Char", "List", "Array",
    "Option", "Except", "Result", "Unit", "Prod", "Sum", "True", "False", "And", "Or",
    "Not", "Eq", "Ne", "LE", "LT", "GE", "GT", "Some", "None", "ok", "error", "some",
    "none", "true", "false", "fun", "let", "in", "if", "then", "else", "match", "with",
    "do", "return", "by", "where", "for", "of", "and", "or", "not", "is", "to", "at",
    "forall", "exists", "have", "show", "from", "import", "open", "namespace", "end",
    "section", "variable", "theorem", "lemma", "def", "abbrev", "structure", "inductive",
    "class", "instance", "private", "protected", "noncomputable", "partial", "sorry",
    "length", "map", "get", "set", "fst", "snd", "val", "mk", "nil", "cons", "append",
}


def strip_line_comments(text):
    return re.sub(r"--[^\n]*", "", text)


def split_sig_body(chunk_text):
    """Split a declaration into (signature, body) at top-level `:=`, `where`, or `|`."""
    depth = 0
    n = len(chunk_text)
    for i, ch in enumerate(chunk_text):
        if ch in "([{⟨":
            depth += 1
        elif ch in ")]}⟩":
            depth = max(0, depth - 1)
        elif depth == 0:
            if ch == ":" and i + 1 < n and chunk_text[i + 1] == "=":
                return chunk_text[:i].rstrip(), chunk_text[i + 2:]
            if chunk_text[i:i + 5] == "where" and (i == 0 or not chunk_text[i - 1].isalnum()) and (
                i + 5 == n or not chunk_text[i + 5].isalnum()
            ):
                return chunk_text[:i].rstrip(), chunk_text[i + 5:]
            if ch == "|" and (i == 0 or chunk_text[i - 1] == "\n" or chunk_text[:i].endswith("\n  ")):
                return chunk_text[:i].rstrip(), chunk_text[i:]
    return chunk_text.rstrip(), ""


def scan_lean_files(root_dir):
    decls = []
    for dirpath, _, filenames in os.walk(root_dir):
        for fn in sorted(filenames):
            if not fn.endswith(".lean"):
                continue
            path = os.path.join(dirpath, fn)
            rel = os.path.relpath(path, LEAN_DIR)
            mod = rel[:-5].replace(os.sep, ".")
            try:
                lines = open(path, encoding="utf-8", errors="replace").read().splitlines()
            except OSError:
                continue
            starts = []
            for idx, line in enumerate(lines):
                m = TOP_RE.match(line)
                if m:
                    starts.append((idx, m.group(1), m.group(2)))
            for k, (st, kind, name) in enumerate(starts):
                end = starts[k + 1][0] if k + 1 < len(starts) else len(lines)
                raw = "\n".join(lines[st:end])
                is_thm = kind in ("theorem", "lemma")
                if is_thm:
                    sig, body = split_sig_body(raw)
                    sig_clean = strip_line_comments(sig)
                    has_sorry = "sorry" in body and bool(re.search(r"\bsorry\b", strip_line_comments(body)))
                    decls.append({
                        "kind": kind,
                        "name": name,
                        "mod": mod,
                        "rel": rel,
                        "line": st + 1,
                        "sig": re.sub(r"\s+", " ", sig_clean).strip(),
                        "has_sorry": has_sorry,
                        "sig_idents": set(IDENT_RE.findall(sig_clean)) - STOP_WORDS,
                        "all_idents": None,
                    })
                else:
                    clean = strip_line_comments(raw)
                    decls.append({
                        "kind": kind,
                        "name": name,
                        "mod": mod,
                        "rel": rel,
                        "line": st + 1,
                        "sig": lines[st].strip(),
                        "has_sorry": False,
                        "sig_idents": set(),
                        "all_idents": set(IDENT_RE.findall(clean)) - STOP_WORDS,
                    })
    return decls


def find_target_symbols(decls, target_name, depth):
    by_name = defaultdict(list)
    project_defs = set()
    for d in decls:
        by_name[d["name"]].append(d)
        if d["kind"] in ("def", "abbrev", "structure", "inductive", "class"):
            project_defs.add(d["name"])

    targets = by_name.get(target_name, [])
    if not targets:
        targets = [d for d in decls if d["name"].endswith("." + target_name)]
    if not targets:
        return None, set(), set()

    direct = set()
    for t in targets:
        idents = t["all_idents"] if t["all_idents"] is not None else t["sig_idents"]
        direct |= (idents & project_defs) - {t["name"]}

    expanded = set(direct)
    frontier = set(direct)
    for _ in range(depth):
        nxt = set()
        for sym in frontier:
            for d in by_name.get(sym, []):
                if d["kind"] in ("def", "abbrev") and d["all_idents"] is not None:
                    nxt |= (d["all_idents"] & project_defs) - expanded - {target_name}
        expanded |= nxt
        frontier = nxt

    return targets, direct, expanded


def main():
    ap = argparse.ArgumentParser(description="Find proven Lean theorems mentioning a target's definitions.")
    ap.add_argument("targets", nargs="+", help="Target declaration name (or symbol names with --sym)")
    ap.add_argument("--sym", action="store_true", help="Treat arguments as direct symbol names to search")
    ap.add_argument("--depth", type=int, default=1, help="1-hop def expansion depth (default: 1)")
    ap.add_argument("--limit", type=int, default=20, help="Max theorems to print (default: 20)")
    ap.add_argument("--dir", default="PyLean", help="Subdirectory under LEAN_DIR to scan (default: PyLean)")
    ap.add_argument("--include-sorry", action="store_true", help="Include theorems whose proof has sorry")
    args = ap.parse_args()

    scan_root = os.path.join(LEAN_DIR, args.dir)
    if not os.path.isdir(scan_root):
        sys.exit(f"error: directory not found: {scan_root}")

    decls = scan_lean_files(scan_root)
    target_mods = set()
    target_names = set()

    if args.sym:
        direct = set(args.targets)
        expanded = set(args.targets)
    else:
        tname = args.targets[0]
        targets, direct, expanded = find_target_symbols(decls, tname, args.depth)
        if not targets:
            sys.exit(f"Target declaration `{tname}` not found under {scan_root}")
        target_mods = {t["mod"].rsplit(".", 1)[0] for t in targets}
        target_names = {t["name"] for t in targets}
        print(f"Target: {tname} ({', '.join(t['rel'] + ':' + str(t['line']) for t in targets)})")
        print(f"Direct defs ({len(direct)}): {', '.join(sorted(direct)) or '(none)'}")
        extra = sorted(expanded - direct)
        if extra:
            print(f"1-hop defs  ({len(extra)}): {', '.join(extra)}")
        print()

    if not expanded:
        sys.exit("No project definitions found to match against.")

    # Expand `: Prop` defs referenced in theorem signatures (e.g. `theorem powSpec_proven : PowSpec`)
    prop_defs = {}
    for d in decls:
        if d["kind"] in ("def", "abbrev") and d["all_idents"] is not None:
            if ": Prop" in d["sig"] or d["sig"].endswith("Prop"):
                prop_defs[d["name"]] = d["all_idents"]

    # Compute document frequency over all proven theorems so specific defs outrank ubiquitous types
    thms = [
        d for d in decls
        if d["kind"] in ("theorem", "lemma")
        and d["name"] not in target_names
        and (args.include_sorry or not d["has_sorry"])
    ]
    for d in thms:
        eff = set(d["sig_idents"])
        for sym in d["sig_idents"]:
            if sym in prop_defs:
                eff |= prop_defs[sym]
        d["eff_idents"] = eff

    n_thms = max(len(thms), 1)
    df = Counter()
    for d in thms:
        for sym in d["eff_idents"] & expanded:
            df[sym] += 1

    # Drop ubiquitous symbols (e.g. F64, float, isNaN) unless explicitly requested with --sym
    max_df = max(150, int(0.05 * n_thms))
    if not args.sym:
        specific_direct = {s for s in direct if 0 < df[s] <= max_df}
        specific_extra = {s for s in (expanded - direct) if 0 < df[s] <= max_df}
        # Fall back to unfiltered if everything was ubiquitous
        if specific_direct or specific_extra:
            direct = specific_direct
            expanded = specific_direct | specific_extra

    def idf(sym):
        return math.log((n_thms + 1) / (df[sym] + 1))

    hits = []
    for d in thms:
        matched_direct = d["eff_idents"] & direct
        matched_extra = (d["eff_idents"] & expanded) - matched_direct
        if not matched_direct and not matched_extra:
            continue
        same_pkg = 1 if any(d["mod"].startswith(m) for m in target_mods) else 0
        # IDF-weighted score: direct defs weigh 3x, 1-hop defs 1x, small bonus for same package
        score = (
            3.0 * sum(idf(s) for s in matched_direct)
            + 1.0 * sum(idf(s) for s in matched_extra)
            + 1.5 * same_pkg
        )
        matched_sorted = sorted(matched_direct | matched_extra, key=lambda s: -idf(s))
        hits.append((score, d, matched_sorted))

    hits.sort(key=lambda x: (-x[0], x[1]["rel"], x[1]["line"]))
    print(f"Matching proven theorems ({len(hits)} total, showing top {min(len(hits), args.limit)}):\n")
    for score, d, matched in hits[: args.limit]:
        sig = d["sig"]
        if len(sig) > 220:
            sig = sig[:217] + "..."
        print(f"[{score:4.1f}] ({', '.join(matched[:6])}) {d['rel']}:{d['line']}")
        print(f"  {sig}")


if __name__ == "__main__":
    main()
