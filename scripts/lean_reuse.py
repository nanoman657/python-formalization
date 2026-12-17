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


_NEXT_TOKEN = re.compile(r"/-|--|\"|'")
_NEXT_BLOCK_TOKEN = re.compile(r"/-|-/")
_STRING_BODY = re.compile(r'(?:\\.|[^"\\])*"', re.S)
_CHAR_LIT = re.compile(r"'(?:\\(?:x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|.)|[^\\'])'")


DEF_KINDS = ("def", "abbrev", "structure", "inductive", "class")
IMPORTS = {}      # module -> the modules it imports directly; filled in by scan_lean_files
_VISIBLE = {}


def visible(mod):
    """The module itself and everything it imports, transitively: the modules whose
    definitions a declaration in `mod` can refer to."""
    if mod not in _VISIBLE:
        seen, stack = {mod}, [mod]
        while stack:
            for m in IMPORTS.get(stack.pop(), ()):
                if m not in seen:
                    seen.add(m)
                    stack.append(m)
        _VISIBLE[mod] = seen
    return _VISIBLE[mod]


def _newlines(seg):
    return "\n" * seg.count("\n")


def strip_comments(text, keep_strings=False):
    """Remove Lean comments: `--` to end of line and nested `/- ... -/` blocks (which include
    docstrings `/-- ... -/` and module docs `/-! ... -/`). Unless keep_strings, the contents of
    string and character literals are blanked too, so that prose inside them is not read as code.
    Every newline is kept, so line numbers do not change."""
    out, i, n, depth = [], 0, len(text), 0
    while i < n:
        if depth:
            m = _NEXT_BLOCK_TOKEN.search(text, i)
            if not m:
                out.append(_newlines(text[i:]))
                break
            out.append(_newlines(text[i:m.start()]))
            depth += 1 if m.group(0) == "/-" else -1
            i = m.end()
            continue
        m = _NEXT_TOKEN.search(text, i)
        if not m:
            out.append(text[i:])
            break
        out.append(text[i:m.start()])
        t, i = m.group(0), m.end()
        if t == "/-":
            depth = 1
        elif t == "--":
            j = text.find("\n", i)
            i = n if j < 0 else j       # the newline itself is kept by the next pass
        elif t == '"':
            sm = _STRING_BODY.match(text, i)
            if not sm:
                out.append(text[m.start():])
                break
            body = text[i:sm.end() - 1]
            out.append('"' + (body if keep_strings else _newlines(body)) + '"')
            i = sm.end()
        else:  # a quote: a character literal, unless it is the prime of an identifier such as `x'`
            prev = text[m.start() - 1] if m.start() else " "
            cm = None if (prev.isalnum() or prev in "_'") else _CHAR_LIT.match(text, m.start())
            if cm:
                out.append(cm.group(0) if keep_strings else "''")
                i = cm.end()
            else:
                out.append("'")
    return "".join(out)


_BINDER_RE = re.compile(r"[(\[{\u2983]\s*((?:[A-Za-z_][A-Za-z0-9_']*\s+)*[A-Za-z_][A-Za-z0-9_']*)\s*:(?!=)")
_QUANT_RE = re.compile(r"(?:\u2200|\u2203|\u03bb|\bfun\b)\s*((?:[A-Za-z_][A-Za-z0-9_']*\s*)+?)\s*"
                       r"(?:,|=>|\u21a6|:(?!=)|\u2208|\u2209|<|>|\u2264|\u2265)")


def local_names(text, decl_name=None):
    """Names bound inside a declaration: its own parameters and the variables of `forall`,
    `exists` and `fun`. They are not references to project definitions that happen to share
    the name (`lo`, `env`, `opt`, ...)."""
    names = set()
    for m in _BINDER_RE.finditer(text):
        before = text[max(0, m.start() - 80):m.start()].rstrip()
        if (not before or before[-1] in ")}]\u2984\u2200\u2203\u03bb\u2192:" or before.endswith("fun")
                or (decl_name and before.endswith(decl_name))):
            names.update(m.group(1).split())
    for m in _QUANT_RE.finditer(text):
        names.update(m.group(1).split())
    return names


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
                text = open(path, encoding="utf-8", errors="replace").read()
            except OSError:
                continue
            # Comments and docstrings are not code. Left in, prose such as "class that does not
            # derive ..." is read as a declaration, and the words of the next declaration's
            # docstring count as identifiers of the previous one. `code` has comments removed and
            # strings blanked (for matching); `shown` keeps the strings (for display).
            stripped = strip_comments(text)
            IMPORTS[mod] = re.findall(r"(?m)^import\s+([A-Za-z0-9_.]+)", stripped)
            code = stripped.split("\n")
            shown = strip_comments(text, keep_strings=True).split("\n")
            starts = []
            for idx, line in enumerate(code):
                m = TOP_RE.match(line)
                if m:
                    starts.append((idx, m.group(1), m.group(2)))
            for k, (st, kind, name) in enumerate(starts):
                end = starts[k + 1][0] if k + 1 < len(starts) else len(code)
                raw = "\n".join(code[st:end])
                is_thm = kind in ("theorem", "lemma")
                if is_thm:
                    sig_code, body = split_sig_body(raw)
                    sig_shown, _ = split_sig_body("\n".join(shown[st:end]))
                    decls.append({
                        "kind": kind,
                        "name": name,
                        "mod": mod,
                        "rel": rel,
                        "line": st + 1,
                        "sig": re.sub(r"\s+", " ", sig_shown).strip(),
                        "has_sorry": bool(re.search(r"\bsorry\b", body)),
                        "sig_idents": (set(IDENT_RE.findall(sig_code)) - STOP_WORDS) - local_names(sig_code, name),
                        "all_idents": None,
                    })
                else:
                    decls.append({
                        "kind": kind,
                        "name": name,
                        "mod": mod,
                        "rel": rel,
                        "line": st + 1,
                        "sig": shown[st].strip(),
                        "has_sorry": False,
                        "sig_idents": set(),
                        "all_idents": (set(IDENT_RE.findall(raw)) - STOP_WORDS) - local_names(raw, name),
                    })
    return decls


def find_target_symbols(decls, target_name, depth):
    by_name = defaultdict(list)
    defs_in = defaultdict(set)      # definition name -> the modules that define something of that name
    for d in decls:
        by_name[d["name"]].append(d)
        if d["kind"] in DEF_KINDS:
            defs_in[d["name"]].add(d["mod"])
    project_defs = set(defs_in)

    def in_scope(sym, mod):
        """Is a definition called `sym` visible from `mod`? Names are matched across the whole
        project, so two modules that each define their own `cs` or `startsWith` would
        otherwise be taken for the same thing."""
        return bool(defs_in.get(sym, ()) & visible(mod))

    targets = by_name.get(target_name, [])
    if not targets:
        targets = [d for d in decls if d["name"].endswith("." + target_name)]
    if not targets:
        return None, set(), set()

    direct = set()
    for t in targets:
        idents = t["all_idents"] if t["all_idents"] is not None else t["sig_idents"]
        direct |= {s for s in idents & project_defs if in_scope(s, t["mod"])} - {t["name"]}

    target_scope = set().union(*(visible(t["mod"]) for t in targets))
    expanded = set(direct)
    frontier = set(direct)
    for _ in range(depth):
        nxt = set()
        for sym in frontier:
            for d in by_name.get(sym, []):
                if d["kind"] in ("def", "abbrev") and d["all_idents"] is not None and d["mod"] in target_scope:
                    nxt |= {s for s in d["all_idents"] & project_defs if in_scope(s, d["mod"])} - expanded - {target_name}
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
    target_modules = set()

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
        target_modules = {t["mod"] for t in targets}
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

    defs_in = defaultdict(set)
    for d in decls:
        if d["kind"] in DEF_KINDS:
            defs_in[d["name"]].add(d["mod"])

    def same_def(sym, mod):
        """Can `sym` mean one and the same definition in the target and in a lemma of module
        `mod`? Some module that defines `sym` must be visible from both. Without a target
        (--sym) every match counts."""
        if not target_modules or sym not in defs_in:
            return True
        return any(defs_in[sym] & visible(tm) & visible(mod) for tm in target_modules)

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
        # symbols that came from expanding a `: Prop` definition are taken as they are; the
        # others must be the same definition for the target and the lemma
        cand = {s for s in d["eff_idents"] & expanded if s not in d["sig_idents"] or same_def(s, d["mod"])}
        matched_direct = cand & direct
        matched_extra = cand - matched_direct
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
