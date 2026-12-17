#!/usr/bin/env python3
"""lean_check: run the real `lake` and, when Lean reports errors, append automatic hints.

Called by the `lake` shim in scripts/shim/ for `lake env lean ...` and `lake build ...`.
Lean's own output is passed through unchanged and the exit code is Lean's. Only when the
output contains errors is a hints section appended:

  * an `Unknown identifier` / `Unknown constant` error: the helper `lean_find.py` is run on
    the name and its top matches are printed (a short local-variable note instead when the
    name looks like a hypothesis or variable);
  * an error of the same kind on the same line as in the previous check of that file (the
    error survived an edit): `lean_try.py` is run at that line, which tries rfl, decide,
    omega, simp, simp_all, grind and exact?, and its result is printed.

Every call is logged as one JSON line in <tree>/.scratch/lean_check.log.
"""
import hashlib, json, os, re, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
TREE = os.path.abspath(os.path.join(HERE, ".."))
LEAN_DIR = os.path.join(TREE, "lean")
SCRATCH = os.path.join(TREE, ".scratch")
STATE = os.path.join(SCRATCH, "lean_check_state.json")
LOG = os.path.join(SCRATCH, "lean_check.log")
REAL = os.environ.get("LEAN_REAL_LAKE") or os.path.expanduser("~/.elan/bin/lake")
MAX_FIND = 4
MAX_TRY = 2
FIND_LIMIT = 4

ERR = [
    re.compile(r"^(?P<f>\S[^:]*\.lean):(?P<l>\d+):(?P<c>\d+): error(?:\([^)]*\))?: (?P<m>.*)$"),
    re.compile(r"^error(?:\([^)]*\))?: (?P<f>\S[^:]*\.lean):(?P<l>\d+):(?P<c>\d+): (?P<m>.*)$"),
]
UNK = re.compile(r"[Uu]nknown (?:identifier|constant) (?:`([^`]+)`|'([^']+)')")


def unk_name(msg):
    m = UNK.search(msg)
    return (m.group(1) or m.group(2)) if m else None
LOCAL_NAME = re.compile(r"(?:[a-z][a-z0-9]{0,2}|[a-z]+')(?:\..*)?$")
TOP = re.compile(r"^(@\[|theorem|lemma|def|abbrev|instance|structure|inductive|class|namespace|"
                 r"section|end|mutual|open|variable|set_option|private|protected|noncomputable|"
                 r"macro|syntax|notation|attribute|example|import|#|/-|--)")


def child_env():
    env = dict(os.environ)
    env["LEAN_CHECK_ACTIVE"] = "1"
    env["LEAN_DIR"] = LEAN_DIR
    env["PATH"] = os.path.expanduser("~/.elan/bin") + ":" + env.get("PATH", "")
    return env


def run_child(argv, timeout):
    try:
        r = subprocess.run(argv, cwd=TREE, env=child_env(), capture_output=True, text=True,
                           timeout=timeout)
        return (r.stdout + r.stderr).strip()
    except subprocess.TimeoutExpired:
        return "(timed out after %ds)" % timeout


def parse_errors(text):
    errs = []
    for line in text.splitlines():
        for rx in ERR:
            m = rx.match(line)
            if m:
                errs.append((m.group("f"), int(m.group("l")), m.group("m").strip()))
                break
    return errs


def kind_of(msg):
    return re.sub(r"`[^`]*`", "`_`", msg)[:40]


def resolve(path):
    for cand in (os.path.abspath(path), os.path.join(LEAN_DIR, path), os.path.join(TREE, path)):
        if os.path.isfile(cand):
            return cand
    return None


def find_hint(name):
    if LOCAL_NAME.match(name):
        return ["`%s` looks like a local variable or hypothesis name, not a library lemma; check "
                "that it is in scope at this point (intro/obtain/rcases, a `match h :` binding)." % name]
    last = name.split(".")[-1]
    tries = [[last]]
    parts = [p for p in re.split(r"[_.]", last) if len(p) > 2]
    if len(parts) >= 2:
        tries.append(parts[:2])
    for words in tries:
        out = run_child(["python3", os.path.join(HERE, "lean_find.py")] + words +
                        ["--limit", "40"], 60)
        if out and "Found 0 matching" not in out.splitlines()[0]:
            lines = [l for l in out.splitlines() if l.strip()]
            ents, cur = [], None
            for l in lines[1:]:
                if l.startswith("["):
                    cur = [l[:190]]
                    ents.append(cur)
                elif cur is not None:
                    cur.append(l[:190])
            pref = ("Nat.", "List.", "Int.", "String.", "Char.", "Option.", "Bool.", "Except.")

            def nm_of(e):
                return e[0].split("] ", 1)[-1].split()[0]

            def rank(e):
                nm = nm_of(e)
                for i, pf in enumerate(pref):
                    if nm.startswith(pf):
                        return i
                return len(pref)
            proj = [e for e in ents if e[0].startswith("[proj]")][:3]
            std = sorted([e for e in ents if not e[0].startswith("[proj]")], key=rank)[:FIND_LIMIT]
            ents = proj + std
            return ["lean_find %s (project matches first, then Nat/List/Int/String/... before the rest):" % " ".join(words)] + \
                   ["  " + l for e in ents for l in e]
    return ["lean_find found nothing for %s (tried: %s)" % (name, "; ".join(" ".join(t) for t in tries))]


def load_state():
    try:
        with open(STATE) as f:
            return json.load(f)
    except Exception:
        return {"files": {}}


def save_state(st):
    try:
        os.makedirs(SCRATCH, exist_ok=True)
        with open(STATE, "w") as f:
            json.dump(st, f)
    except Exception:
        pass


def main():
    t0 = time.time()
    args = sys.argv[1:]
    p = subprocess.Popen([REAL] + args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                         text=True, bufsize=1, errors="replace")
    buf = []
    for line in p.stdout:
        sys.stdout.write(line)
        sys.stdout.flush()
        buf.append(line)
    rc = p.wait()
    text = "".join(buf)
    errs = parse_errors(text)
    rec = {"t": time.strftime("%H:%M:%S"), "args": args[:4], "rc": rc, "errors": len(errs),
           "unknown": [], "try": [], "secs": round(time.time() - t0, 1)}
    hints = []
    if errs:
        t1 = time.time()
        # unknown identifiers (distinct, in order)
        seen = []
        for f, l, m in errs:
            nm = unk_name(m)
            if nm and nm not in [s[0] for s in seen]:
                seen.append((nm, f, l))
        for name, f, l in seen[:MAX_FIND]:
            body = find_hint(name)
            hints.append("unknown identifier `%s` (%s:%d): %s" % (name, f, l, body[0]))
            hints += body[1:]
            rec["unknown"].append(name)
        # errors that survived an edit
        st = load_state()
        by_file = {}
        for f, l, m in errs:
            by_file.setdefault(f, []).append((kind_of(m), l, m))
        tried_now = 0
        for f, cur in by_file.items():
            path = resolve(f)
            fs = st["files"].setdefault(path or f, {"prev": [], "tried": []})
            prev = {(k, l) for k, l in fs["prev"]}
            src = open(path, encoding="utf-8", errors="replace").read().split("\n") if path else []
            done_lines = set()
            for k, l, m in cur:
                if (k, l) not in prev or unk_name(m) or l in done_lines or not path:
                    continue
                if not (1 <= l <= len(src)):
                    continue
                text_l = src[l - 1]
                if not text_l.strip() or TOP.match(text_l) or not text_l.startswith("  "):
                    continue
                key = "%d:%s" % (l, hashlib.sha1(text_l.encode()).hexdigest()[:8])
                if key in fs["tried"] or tried_now >= MAX_TRY:
                    continue
                done_lines.add(l)
                tried_now += 1
                fs["tried"].append(key)
                out = run_child(["python3", os.path.join(HERE, "lean_try.py"), path, str(l),
                                 "--timeout", "60"], 90)
                first = out.splitlines()[0] if out else "(no output)"
                rec["try"].append({"file": f, "line": l, "result": first[:80]})
                if first.startswith("CLOSED by") or first.startswith("NO CLOSER"):
                    hints.append("error persists at %s:%d (\"%s\"): lean_try says: %s" % (f, l, m[:50], first))
                    for extra in out.splitlines()[1:4]:
                        hints.append("  " + extra[:160])
            fs["prev"] = [[k, l] for k, l, _ in cur]
        # files that compiled cleanly this time forget their previous errors
        save_state(st)
        rec["hint_secs"] = round(time.time() - t1, 1)
    else:
        # a clean run of a file clears its history
        st = load_state()
        changed = False
        for a in args:
            if a.endswith(".lean"):
                path = resolve(a)
                if path and path in st["files"]:
                    st["files"][path]["prev"] = []
                    changed = True
        if changed:
            save_state(st)
    if hints:
        sys.stdout.write("\n---- lean_check hints (automatic; added by the lake wrapper, not part of Lean's output) ----\n")
        sys.stdout.write("\n".join(hints) + "\n----\n")
        sys.stdout.flush()
    rec["hints"] = len(hints)
    try:
        os.makedirs(SCRATCH, exist_ok=True)
        with open(LOG, "a") as f:
            f.write(json.dumps(rec) + "\n")
    except Exception:
        pass
    sys.exit(rc)


if __name__ == "__main__":
    main()
