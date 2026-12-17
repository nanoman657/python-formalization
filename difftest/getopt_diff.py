"""Differential test: Lean model of Lib/getopt.py vs. the running CPython 3.15.2.

Usage: python3 difftest/getopt_diff.py [--cases N] [--seed S]
Run it with the 3.15.2 interpreter (/opt/py315/bin/python3). Exits non-zero on any mismatch.

Every case is compared in full: the value, or the GetoptError's class, `str(e)` and `e.opt`.
The shared `common.agree` ignores `opt`, so this file compares the decoded results itself.
Lean side: lean/PyLean/CoreLibs/Getopt/Diff.lean. Area `getopt` of the `corelibs` handler.
"""

import argparse
import os
import random
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import common  # noqa: E402

if sys.version_info[:3] != (3, 15, 2):
    sys.exit(f"getopt_diff.py needs CPython 3.15.2, got {sys.version.split()[0]}")

import getopt as go  # noqa: E402

LETTERS = ["a", "b", "c", "x"]
SHORT_PIECES = ["a", "b", "c", "x", ":", ":", "-", "+", "=", "?", "é"]
LONG_POOL = ["foo", "foobar", "fo", "f", "bar", "baz", "x", "xy", "", "=", "foo=", "bar=", "baz=?",
             "fo=?", "x=", "=?", "fo=", "ab", "a=b", "baz=", "bar=x"]
LONG_NAMES = ["foo", "foobar", "fo", "f", "bar", "baz", "x", "xy", "ab", "zz", "é"]
VALUES = ["", "v", "a=b", "=", "?", "-", "--", "-a", "x y", "é"]
ENVS = [None, None, None, "", "1", "yes", " "]
MSGS = ["", "m", "option --foo requires argument", "a b", "é", "=", "%s"]


def rand_word(rng, pieces, lo=0, hi=4):
    return "".join(rng.choice(pieces) for _ in range(rng.randint(lo, hi)))


def rand_longopts(rng):
    if rng.random() < 0.1:
        return rand_word(rng, ["foo", "fo", "x", "=", "?", "b"], 1, 4)  # a str is one name
    return [rng.choice(LONG_POOL) for _ in range(rng.randint(0, 5))]


def rand_shortopts(rng):
    s = rand_word(rng, SHORT_PIECES, 0, 6)
    r = rng.random()
    if r < 0.2:
        s = "-" + s
    elif r < 0.35:
        s = "+" + s
    return s


def rand_arg(rng, longopts):
    names = [n.split("=")[0] for n in longopts if isinstance(n, str)] or LONG_NAMES
    r = rng.random()
    if r < 0.12:
        return rng.choice(["", "-", "--", "---", "--=", "-=", "=", "-:", "-+", "+x", "x", "é", "a b"])
    if r < 0.40:
        return "-" + rand_word(rng, SHORT_PIECES, 1, 4)
    if r < 0.70:
        name = rng.choice(names)
        if rng.random() < 0.4:
            name = name[: rng.randint(0, len(name))]  # prefixes
        tail = rng.choice(VALUES) if rng.random() < 0.5 else ""
        return "--" + name + ("=" + tail if rng.random() < 0.5 else "")
    if r < 0.85:
        return rng.choice(LETTERS + ["--" + rng.choice(LONG_NAMES)])
    return rng.choice(VALUES + LONG_NAMES)


def rand_items(rng):
    items = []
    for _ in range(rng.randint(0, 2)):
        if rng.random() < 0.3:
            items.append([None, [rng.choice(VALUES) for _ in range(rng.randint(0, 2))]])
        else:
            items.append([rng.choice(["-a", "--foo", "-b", "--x"]), rng.choice(VALUES)])
    return items


def gen_case(rng):
    fn = rng.choice(["getopt", "getopt", "gnu", "gnu", "gnu", "do_longs", "long_has_args",
                     "do_shorts", "do_shorts", "short_has_arg", "init", "str"])
    if fn in ("getopt", "gnu"):
        lo = rand_longopts(rng)
        args = [rand_arg(rng, lo) for _ in range(rng.randint(0, 5))]
        case = {"fn": "getopt.getopt" if fn == "getopt" else "getopt.gnu_getopt", "args": args,
                "shortopts": rand_shortopts(rng), "longopts": lo}
        if fn == "gnu":
            case["env"] = rng.choice(ENVS)
        return case
    if fn == "do_longs":
        lo = [rng.choice(LONG_POOL) for _ in range(rng.randint(0, 4))]
        name = rng.choice(lo + LONG_NAMES) if rng.random() < 0.8 else rand_word(rng, ["f", "o", "=", "x", "a"], 0, 4)
        if rng.random() < 0.5 and name:
            name = name[: rng.randint(0, len(name))]
        if rng.random() < 0.6:
            name += "=" + rng.choice(VALUES)
        args = [rand_arg(rng, lo) for _ in range(rng.randint(0, 3))]
        return {"fn": "getopt.do_longs", "opts": rand_items(rng), "opt": name, "longopts": lo, "args": args}
    if fn == "long_has_args":
        lo = [rng.choice(LONG_POOL) for _ in range(rng.randint(0, 5))]
        pick = rng.choice(lo + LONG_NAMES) if lo and rng.random() < 0.8 else rand_word(rng, ["f", "o", "=", "?", "b"], 0, 3)
        return {"fn": "getopt.long_has_args", "opt": pick[: rng.randint(0, len(pick))] if rng.random() < 0.6 else pick,
                "longopts": lo}
    if fn == "do_shorts":
        sh = rand_shortopts(rng)
        optstring = rand_word(rng, LETTERS + [":", "-", "=", "?", "+"], 1, 4)
        args = [rand_arg(rng, []) for _ in range(rng.randint(0, 3))]
        return {"fn": "getopt.do_shorts", "opts": rand_items(rng), "optstring": optstring, "shortopts": sh,
                "args": args}
    if fn == "short_has_arg":
        opt = rng.choice(LETTERS + [":", "-", "", "ab", "?", "+", "é", "="])
        return {"fn": "getopt.short_has_arg", "opt": opt, "shortopts": rand_shortopts(rng)}
    if fn == "init":
        return {"fn": "getopt.GetoptError.__init__", "msg": rng.choice(MSGS), "opt": rng.choice(["", "a", "foo", "x="])}
    return {"fn": "getopt.GetoptError.__str__", "msg": rng.choice(MSGS), "opt": rng.choice(["", "a"])}


def enc_items(opts):
    return [[None, list(v)] if n is None else [n, v] for n, v in opts]


def dec_items(items):
    return [(None, list(x[1])) if x[0] is None else (x[0], x[1]) for x in items]


def run_python(c):
    fn = c["fn"]
    os.environ.pop("POSIXLY_CORRECT", None)
    if c.get("env") is not None:
        os.environ["POSIXLY_CORRECT"] = c["env"]
    try:
        if fn == "getopt.getopt":
            opts, args = go.getopt(list(c["args"]), c["shortopts"], c["longopts"])
            v = [enc_items(opts), list(args)]
        elif fn == "getopt.gnu_getopt":
            opts, args = go.gnu_getopt(list(c["args"]), c["shortopts"], c["longopts"])
            v = [enc_items(opts), list(args)]
        elif fn == "getopt.do_longs":
            opts, args = go.do_longs(dec_items(c["opts"]), c["opt"], list(c["longopts"]), list(c["args"]))
            v = [enc_items(opts), list(args)]
        elif fn == "getopt.long_has_args":
            has_arg, name = go.long_has_args(c["opt"], list(c["longopts"]))
            v = [has_arg, name]
        elif fn == "getopt.do_shorts":
            opts, args = go.do_shorts(dec_items(c["opts"]), c["optstring"], c["shortopts"], list(c["args"]))
            v = [enc_items(opts), list(args)]
        elif fn == "getopt.short_has_arg":
            v = go.short_has_arg(c["opt"], c["shortopts"])
        elif fn == "getopt.GetoptError.__init__":
            e = go.GetoptError(c["msg"], c["opt"])
            v = [e.msg, e.opt, list(e.args), str(e)]
        elif fn == "getopt.GetoptError.__str__":
            v = str(go.GetoptError(c["msg"], c["opt"]))
        else:
            raise ValueError(fn)
        return {"ok": v}
    except go.GetoptError as e:
        return {"exc": type(e).__name__, "msg": str(e), "opt": e.opt}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cases", type=int, default=50000)
    ap.add_argument("--seed", type=int, default=0)
    args = ap.parse_args()
    rng = random.Random(args.seed)
    cases = []
    while len(cases) < args.cases:
        c = gen_case(rng)
        c["mod"] = "corelibs"
        cases.append(c)

    mismatches, by_fn = 0, {}
    for c, lo in zip(cases, common.run_lean(cases)):
        py = run_python(c)
        ok = "harness_error" not in lo and py == lo
        tot = by_fn.setdefault(c["fn"], [0, 0])
        tot[0] += 1
        tot[1] += ok
        if not ok:
            mismatches += 1
            if mismatches <= 20:
                print(f"MISMATCH {c}\n  python: {py}\n  lean:   {lo}", file=sys.stderr)
    for fn, (n, good) in sorted(by_fn.items()):
        print(f"{fn:34s} {good}/{n}")
    print(f"python {sys.version.split()[0]} seed {args.seed}: {len(cases) - mismatches}/{len(cases)} agree")
    sys.exit(1 if mismatches else 0)


if __name__ == "__main__":
    main()
