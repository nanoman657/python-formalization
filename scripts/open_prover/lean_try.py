#!/usr/bin/env python3
"""Tactic battery: try a list of cheap Lean closers at FILE:LINE in one run.

Inserts a `first | ...` probe at LINE in a temp copy of FILE (never modifies
FILE), runs `lake env lean` (with --fast truncation + sorry on earlier theorems
by default), and reports the first tactic that closes the current goal (plus
any `Try this:` suggestion from `exact?`).

usage:
  lean_try.py FILE LINE [--no-fast] [--tactics "rfl,decide,omega,simp,simp_all,grind,exact?"]

Env: LEAN_DIR = lake project dir (default: <script>/../lean).
"""
import argparse, os, re, subprocess, sys, tempfile

LEAN_DIR = os.path.abspath(os.environ.get("LEAN_DIR") or
                           os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "lean"))


def scratch_dir():
    """Directory for temporary .lean files: $LEAN_TOOLS_TMP if set, else <project>/.scratch
    (inside the checkout; git-ignored), else the system temp dir if that cannot be created."""
    d = os.environ.get("LEAN_TOOLS_TMP") or os.path.join(os.path.dirname(os.path.abspath(LEAN_DIR)), ".scratch")
    try:
        os.makedirs(d, exist_ok=True)
        if os.access(d, os.W_OK):
            return d
    except OSError:
        pass
    return tempfile.gettempdir()

DEFAULT_TACTICS = ["rfl", "decide", "omega", "simp", "simp_all", "grind", "exact?"]

DECL = re.compile(r"^(theorem|lemma)\b")
TOP = re.compile(
    r"^(@\[|theorem|lemma|def|abbrev|instance|structure|inductive|class|namespace|section|end|"
    r"mutual|open|variable|set_option|private|protected|noncomputable|macro|syntax|notation|attribute|example|#)"
)


def blocks(src):
    starts = [i for i, l in enumerate(src) if TOP.match(l)]
    return [(st, (starts[k + 1] if k + 1 < len(starts) else len(src))) for k, st in enumerate(starts)]


def sorry_body(lines):
    text = "\n".join(lines)
    depth = 0
    for i, ch in enumerate(text):
        if ch in "([{⟨":
            depth += 1
        elif ch in ")]}⟩":
            depth -= 1
        elif ch == ":" and depth == 0 and text[i:i + 2] == ":=":
            if re.search(r"\bwhere\b", text[:i]) or re.search(r"(?m)^\s*\|", text[:i]):
                return lines
            return (text[:i] + ":= sorry").split("\n")
    return lines


def fast_slice(src, line):
    t = line - 1
    bl = blocks(src)
    end = next((e for st, e in bl if st <= t < e), len(src))
    out, newline = [], None
    prev_end = 0
    for st, e in bl:
        if e > end:
            break
        out += src[prev_end:st]
        chunk = src[st:e]
        if st <= t < e:
            newline = len(out) + (t - st) + 1
            out += chunk
        elif DECL.match(src[st]):
            out += sorry_body(chunk) + [""]
        else:
            out += chunk
        prev_end = e
    return out, (newline if newline else line)


def main():
    ap = argparse.ArgumentParser(description="Try a battery of Lean closers at FILE:LINE.")
    ap.add_argument("file", help="Path to .lean file")
    ap.add_argument("line", type=int, help="1-based line number inside a tactic block")
    ap.add_argument("--no-fast", action="store_true", help="Elaborate the full file instead of --fast")
    ap.add_argument("--tactics", default=",".join(DEFAULT_TACTICS),
                    help="Comma-separated tactics to try in order")
    ap.add_argument("--timeout", type=int, default=120, help="Timeout in seconds (default: 120)")
    args = ap.parse_args()

    path = os.path.abspath(args.file)
    src = open(path, encoding="utf-8").read().split("\n")
    if not 1 <= args.line <= len(src):
        sys.exit("line out of range")

    line = args.line
    if not args.no_fast:
        src, line = fast_slice(src, line)

    indent = re.match(r"\s*", src[line - 1]).group(0)
    tactics = [t.strip() for t in args.tactics.split(",") if t.strip()]
    # Wrap each tactic in `focus (...; done)` so it checks only the current goal even when
    # multiple goals are pending (e.g. right after `constructor`), then prints a marker.
    arms = " | ".join(f'focus (({t}); done; trace "TRY_HIT: {t}")' for t in tactics)
    probe = f"{indent}first | {arms} | (trace \"TRY_MISS\"; sorry)"
    # Replace from `line - 1` to end of proof? Inserting before `line` is enough; if it closes
    # the goal, subsequent tactics in the same branch may warn/error, which we ignore.
    src.insert(line - 1, probe)

    with tempfile.NamedTemporaryFile("w", prefix="lean_try_", suffix=".lean", delete=False, dir=scratch_dir()) as f:
        f.write("\n".join(src))
        tmp = f.name

    env = dict(os.environ)
    env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + env.get("PATH", "")
    try:
        r = subprocess.run(["lake", "env", "lean", tmp], cwd=LEAN_DIR, env=env,
                           capture_output=True, text=True, timeout=args.timeout)
    finally:
        if os.path.exists(tmp):
            os.unlink(tmp)

    out = r.stdout + r.stderr
    hits = re.findall(r"TRY_HIT: (.+)", out)
    try_this = re.findall(r"Try this:\s*\n?\s*(?:(?:\[apply\]\s*)?)(.+)", out)
    if hits:
        print(f"CLOSED by: {hits[0].strip()}")
        for s in try_this:
            print(f"  Try this: {s.strip()}")
        sys.exit(0)
    elif "TRY_MISS" in out:
        print("NO CLOSER matched from:", ", ".join(tactics))
        sys.exit(1)
    else:
        print("Probe did not reach target line (earlier error or not in a tactic block).")
        for m in re.finditer(re.escape(tmp) + r":(\d+):\d+: error: ([^\n]+)", out):
            print(f"  line {m.group(1)}: {m.group(2)}")
        sys.exit(2)


if __name__ == "__main__":
    main()
