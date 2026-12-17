#!/usr/bin/env python3
"""Print the Lean goal state before a given line.

usage: lean_goal.py FILE LINE [--max N] [--all] [--fast]
--fast: cut file after the enclosing declaration and replace the proofs of all
earlier theorems/lemmas by `sorry` (temp copy only) so only the target proof runs.
Inserts `trace_state` (same indent as LINE) into a temp copy of FILE, runs
`lake env lean` from the lake project, and prints only the trace output
(plus any errors at/after that point with --all). FILE is never modified.
"""
import os, re, subprocess, sys, tempfile

LEAN_DIR = os.environ.get("LEAN_DIR") or os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "lean")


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


DECL = re.compile(r"^(theorem|lemma)\b")
TOP = re.compile(r"^(@\[|theorem|lemma|def|abbrev|instance|structure|inductive|class|namespace|section|end|mutual|open|variable|set_option|private|protected|noncomputable|macro|syntax|notation|attribute|example|#)")

def blocks(src):
    starts = [i for i, l in enumerate(src) if TOP.match(l)]
    return [(st, (starts[k + 1] if k + 1 < len(starts) else len(src))) for k, st in enumerate(starts)]

def sorry_body(lines):
    text = "\n".join(lines)
    depth = 0
    for i, ch in enumerate(text):
        if ch in "([{⟨": depth += 1
        elif ch in ")]}⟩": depth -= 1
        elif ch == ":" and depth == 0 and text[i:i + 2] == ":=":
            if re.search(r"\bwhere\b", text[:i]) or re.search(r"(?m)^\s*\|", text[:i]):
                return lines            # equation-compiler arms: keep as is
            return (text[:i] + ":= sorry").split("\n")
    return lines  # pattern-matching style or no `:=`: keep

def fast(src, line):
    t = line - 1                    # 0-based target
    bl = blocks(src)
    # end of the block containing the target; drop everything after
    end = next((e for st, e in bl if st <= t < e), len(src))
    out, newline = [], None
    prev_end = 0
    for st, e in bl:
        if e > end: break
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
    fast.newline = newline if newline else line
    return out

def main():
    a = sys.argv[1:]
    if len(a) < 2:
        sys.exit(__doc__)
    path, line = os.path.abspath(a[0]), int(a[1])
    mx = int(a[a.index("--max") + 1]) if "--max" in a else 4000
    show_all = "--all" in a
    src = open(path).read().split("\n")
    if not 1 <= line <= len(src):
        sys.exit("line out of range")
    if "--fast" in a:
        src = fast(src, line)
        line = fast.newline
    indent = re.match(r"\s*", src[line - 1]).group(0)
    src.insert(line - 1, indent + "trace_state")
    # temp copy inside the checkout (see scratch_dir); `lake env lean` resolves imports from LEAN_DIR,
    # so where the copy lives does not matter
    with tempfile.NamedTemporaryFile("w", prefix="lean_goal_", suffix=".lean", delete=False, dir=scratch_dir()) as f:
        f.write("\n".join(src))
        tmp = f.name
    env = dict(os.environ, PATH=os.path.expanduser("~/.elan/bin") + ":" + os.environ["PATH"])
    try:
        r = subprocess.run(["lake", "env", "lean", tmp], cwd=LEAN_DIR, env=env,
                           capture_output=True, text=True, timeout=1500)
    finally:
        os.unlink(tmp)
    out = r.stdout + r.stderr
    # Lean prints info messages (trace_state) with NO "file:L:C:" header, so the
    # goal is any header-less text; headed messages are warnings/errors.
    hdr = re.compile(r"(?m)^" + re.escape(tmp) + r":(\d+):(\d+): (\w+):")
    parts = hdr.split(out)          # [pre, ln, col, sev, body, ln, col, sev, body, ...]
    goal = parts[0].strip()
    bodies = []
    for i in range(1, len(parts), 4):
        ln, sev, body = int(parts[i]), parts[i + 2], parts[i + 3]
        if sev == "warning" and body.lstrip().startswith("declaration uses `sorry`"):
            # one-line warning; any trailing text is a header-less info message (our goal)
            _, _, rest = body.partition("\n")
            goal += ("\n" if goal and rest.strip() else "") + rest.strip()
            body = ""
        bodies.append((ln, sev, body))
    # headerless goal text can also trail a headed message; split at first blank-line-free goal marker
    for ln, sev, body in bodies:
        if sev == "error" and ln < line:
            print(f"[note] earlier error at line {ln}: elaboration may stop before here")
    if goal:
        print(goal[:mx])
    else:
        print("no goal printed (line not inside a tactic block, error before it, or timeout).")
    if show_all:
        for ln, sev, body in bodies:
            if sev != "warning":
                print(f"--- {sev} at line {ln}:{body.rstrip()[:mx]}")
if __name__ == "__main__":
    main()
