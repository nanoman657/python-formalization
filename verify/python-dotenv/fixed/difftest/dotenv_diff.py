"""Differential test: the Lean models against python-dotenv on CPython 3.15.2.

Usage: python dotenv_diff.py --lean <path to dotenvdiff> [--cases N] [--seed S]
"""

from __future__ import annotations

import argparse
import builtins
import io
import json
import logging
import os
import random
import subprocess
import sys
import tempfile
from pathlib import Path
from unittest import mock

import dotenv
import dotenv.cli
import dotenv.main
from click.testing import CliRunner
from dotenv.parser import parse_stream
from dotenv.variables import parse_variables

logging.disable(logging.CRITICAL)

ATOMS = (
    ["a", "b", "A", "1", "x", "é", "ß", "İ", "²", "_", ".", ";", "%", "/"] * 2
    + ["=", "#", " ", "\n", "'", '"', "\\"] * 6
    + ["\t", "\r", "\r\n", "$", "{", "}", ":", "-"] * 3
    + ["export", "export ", "${", "${a}", ":-", "\\'", '\\"', "\\\\", "\\n"] * 3
    + ["\x0b", "\x0c", "\x1c", "\x1f", "\x85", "\xa0", "\u1680", "\u2028", "\u3000", "\ufeff", "\x00"]
    + ["n", "t", "r", "v", "f", "d"]
)


def text(rng: random.Random, n: int = 30) -> str:
    return "".join(rng.choice(ATOMS) for _ in range(rng.randint(0, rng.choice([2, 8, n]))))


def line(rng: random.Random) -> str:
    ws = lambda: rng.choice(["", "", "", " ", "\t", "  ", "\xa0"])
    key = rng.choice(["a", "b", "A", "k", "'a b'", "'x'", "export", "a.b", "a#b", "", "é", "'a=b'"])
    body = rng.choice([
        "", "v", text(rng, 6), "'" + text(rng, 6) + "'", '"' + text(rng, 6) + '"',
        "${a}", "${b:-z}", "x${A:-${b}}y", "'${a}'", "v #c", "#c", "v#c", "'", '"',
    ])
    pre = rng.choice(["", "", "", "export ", "export\t", " "])
    eq = rng.choice(["=", "=", "=", ""])
    tail = rng.choice(["", "", "", " #c", "#c", " junk"])
    end = rng.choice(["\n", "\n", "\n", "\r\n", "\r", ""])
    return ws() + pre + key + ws() + eq + ws() + body + ws() + tail + end


def doc(rng: random.Random) -> str:
    if rng.random() < 0.08:
        return "".join(rng.choice(["q='abc\n", "k=1\n", "b=2\n", "k='v'\n", "c=x'y\n", "k=\"\n",
                                   "a=\"z\n", "\n"]) for _ in range(rng.randint(1, 6)))
    if rng.random() < 0.4:
        return text(rng, 40)
    parts = []
    for _ in range(rng.randint(0, 6)):
        parts.append(rng.choice([line(rng), line(rng), line(rng), "\n", "# c\n", "  \n", text(rng, 8)]))
    bom = "\ufeff" if rng.random() < 0.05 else ""
    return bom + "".join(parts)


def key(rng: random.Random) -> str:
    return rng.choice(["a", "b", "A", "k", "x", "a b", "export", "é", "", "zz", text(rng, 4)])


def cps(s):
    return None if s is None else [ord(c) for c in s]


def env_list(d):
    return [[cps(k), cps(v)] for k, v in d]


def environ(rng: random.Random) -> list:
    names = rng.sample(["a", "b", "A", "k", "x", "é", "export"], rng.randint(0, 3))
    return [(n, rng.choice(["", "1", "env", "${a}", "v w"])) for n in names]


def ok(v):
    return {"ok": v}


def exc(e: BaseException):
    return {"exc": type(e).__name__, "msg": str(e)}


class Env:
    """Replace os.environ with a fresh mapping that keeps putenv's checks."""

    def __init__(self, pairs):
        self.pairs = pairs

    def __enter__(self):
        self.saved = dict(os.environ)
        os.environ.clear()
        for k, v in self.pairs:
            os.environ[k] = v
        return self

    def __exit__(self, *a):
        os.environ.clear()
        os.environ.update(self.saved)


TMP = Path(tempfile.mkdtemp())


def gen(fn: str, rng: random.Random):
    """One case: (request fields, expected response from the real library)."""
    if fn == "parse":
        t = doc(rng)
        out = [[cps(b.key), cps(b.value), cps(b.original.string), b.original.line, b.error]
               for b in parse_stream(io.StringIO(t))]
        return {"text": cps(t)}, ok(out)
    if fn == "values":
        t, e, interp = doc(rng), environ(rng), rng.random() < 0.8
        with Env(e):
            out = dotenv.dotenv_values(stream=io.StringIO(t), interpolate=interp)
        return {"text": cps(t), "environ": env_list(e), "interpolate": interp}, ok(env_list(out.items()))
    if fn == "load":
        t, e = doc(rng), environ(rng)
        if rng.random() < 0.25:
            t += rng.choice(["\n'=x'=1\nnew=2\n", "\nk=\ud800\n", "\n'\udfff'\n", "\nk=\udc80\n",
                             "\n\ud800=1\n", "\n'a=b'=\ud800\n", "\n'\x00'=\ud800\n", "\nq=\udc80\x00\n"])
        override, interp = rng.random() < 0.5, rng.random() < 0.8
        if rng.random() < 0.15:
            e.append(("PYTHON_DOTENV_DISABLED", rng.choice(["1", "TRUE", "t", "Yes", "y", "0", "", "no", "ｔrue"])))
        with Env(e):
            try:
                res = ok(dotenv.load_dotenv(stream=io.StringIO(t), override=override, interpolate=interp))
            except ValueError as x:
                res = exc(x)
                if isinstance(x, UnicodeEncodeError):
                    res["msg"] = "~"
            after = dict(os.environ)
        # compare the environment as a mapping
        return ({"text": cps(t), "environ": env_list(e), "override": override, "interpolate": interp},
                ok([sorted(env_list(after.items())), res]))
    if fn == "set_key":
        raw = doc(rng)
        mode = rng.choice(["always", "always", "auto", "never", "bogus", ""])
        export = rng.random() < 0.3
        k, v = key(rng), rng.choice([text(rng, 8), "", "abc", "é²", "a'b\\c", "${a}"])
        if rng.random() < 0.03:
            k, v = rng.choice([(k + "\udcff", v), (k, v + "\ud800")])
        p = TMP / "s.env"
        p.write_bytes(raw.encode())
        before = p.read_bytes()
        try:
            dotenv.set_key(p, k, v, quote_mode=mode, export=export)
            res = ok(cps(p.read_bytes().decode()))
        except ValueError as x:
            assert p.read_bytes() == before and not list(TMP.glob(".tmp_*"))
            res = exc(x)
            res["msg"] = "~"
        return {"raw": cps(raw), "mode": cps(mode), "export": export, "key": cps(k), "value": cps(v)}, res
    if fn == "unset_key":
        raw = None if rng.random() < 0.05 else doc(rng)
        k = key(rng)
        p = TMP / "u.env"
        p.unlink(missing_ok=True)
        if raw is not None:
            p.write_bytes(raw.encode())
        before = p.read_bytes() if p.exists() else None
        try:
            removed, _ = dotenv.unset_key(p, k)
        except ValueError as x:
            assert p.read_bytes() == before and not list(TMP.glob(".tmp_*"))
            res = exc(x)
            res["msg"] = "~"
        else:
            res = ok([cps(p.read_bytes().decode() if p.exists() else None), removed])
        return {"raw": cps(raw), "key": cps(k)}, res
    if fn == "cli_string":
        pick = lambda: rng.choice([None, "", text(rng, 6), "set", "a b", " x ", "v"])
        a = {n: pick() for n in ["path", "action", "key", "value", "quote"]}
        if rng.random() < 0.3:
            a["action"] = "".join(rng.choice(["a", " ", "'", '"', "\\", "\n", "$", ";", "#", "\xa0"])
                                  for _ in range(rng.randint(1, 8)))
        try:
            res = ok(cps(dotenv.get_cli_string(**a)))
        except ValueError as x:
            res = exc(x)
        return {n: cps(v) for n, v in a.items()}, res
    if fn in ("list", "get", "run_env"):
        t, e = doc(rng), environ(rng)
        with Env(e):
            vals = dotenv.dotenv_values(stream=io.StringIO(t))
        if fn == "run_env":
            override = rng.random() < 0.5
            if rng.random() < 0.3:
                t += rng.choice(["\n'a=b'=1\n", "\nN=a\x00b\n", "\n'q\x00'=1\n",
                                 "\n'=x'=1\n", "\n'=a=b'=1\n", "\n'='=1\n"])
            p = TMP / "r.env"
            p.write_bytes(t.encode())
            child = {}
            real_execve = os.execve

            def spy(path, args, env):
                child.clear()
                child.update(env)
                return real_execve(path, args, env)  # converts env, then finds no such file

            with Env(e), mock.patch.object(os, "execve", spy):
                r = CliRunner().invoke(dotenv.cli.cli, ["-f", str(p), "run",
                                       "--override" if override else "--no-override", "/no/such/cmd"])
            with Env(e):
                vals = dotenv.main.DotEnv(p, override=override, encoding="utf-8").dict()
            if isinstance(r.exception, ValueError):
                res = exc(r.exception)
            else:
                assert r.exit_code == 1 and isinstance(r.exception, SystemExit), r.exception
                res = ok(sorted(env_list(child.items())))
            return {"override": override, "environ": env_list(e), "values": env_list(vals.items())}, res
        p = TMP / "l.env"
        p.write_bytes(b"")
        with mock.patch.object(dotenv.cli, "dotenv_values", lambda **kw: vals):
            if fn == "list":
                f = rng.choice(["simple", "shell", "export"])
                out = []
                with mock.patch.object(dotenv.cli.click, "echo", lambda s, err=False: err or out.append(s + "\n")):
                    r = CliRunner().invoke(dotenv.cli.cli, ["-f", str(p), "list", "--format", f])
                assert r.exit_code == 0, r.output
                return {"format": f, "values": env_list(vals.items())}, ok(cps("".join(out)))
            k = rng.choice(list(vals) or ["a"]) if rng.random() < 0.7 else key(rng)
            out = []
            with mock.patch.object(dotenv.cli.click, "echo", lambda s: out.append(s)):
                r = CliRunner().invoke(dotenv.cli.cli, ["-f", str(p), "get", "--", k])
            assert r.exit_code in (0, 1), r.output
            return {"key": cps(k), "values": env_list(vals.items())}, ok(cps(out[0]) if r.exit_code == 0 else None)
    if fn == "warn_line":
        t = rng.choice([doc(rng), "\n" * rng.randint(0, 3) + rng.choice(["", " \n", "\r\n"]) + "=x\n" + doc(rng)])
        seen = []
        with mock.patch.object(dotenv.main.logger, "warning", lambda m, line: seen.append(line)):
            list(dotenv.main.with_warn_for_invalid_lines(parse_stream(io.StringIO(t))))
        return {"text": cps(t)}, ok(seen)
    if fn == "interpolate":
        e = environ(rng)
        piece = ["${", "}", ":-", "a", "b", "x", "{", "$", ":", " "]
        t = "".join(rng.choice(piece) for _ in range(rng.randint(0, 14)))
        if rng.random() < 0.05:
            t = "${q:-" * rng.randint(30, 36) + "${a}" + "}" * rng.randint(28, 36)
        with Env(e):
            out = "".join(x.resolve(os.environ) for x in parse_variables(t))
        return {"text": cps(t), "environ": env_list(e)}, ok(cps(out))
    if fn == "disabled":
        v = rng.choice([None, "", "1", "t", "T", "tRuE", "yes", "Y", "on", "0", "ｙ", "ye\u017f", text(rng, 5)])
        if v is not None and "\x00" in v:
            v = "x"
        with Env([] if v is None else [("PYTHON_DOTENV_DISABLED", v)]):
            out = dotenv.main._load_dotenv_disabled()
        return {"var": cps(v)}, ok(out)
    if fn == "newlines":
        raw = text(rng, 30)
        p = TMP / "n.env"
        p.write_bytes(raw.encode())
        with open(p, encoding="utf-8") as f:
            return {"raw": cps(raw)}, ok(cps(f.read()))
    if fn == "rewrite":
        names = ["open", "lstat", "mktemp", "body", "close", "chmod", "replace"]
        kinds = ["OSError", "PermissionError", "FileNotFoundError", "ValueError", "KeyError"]
        errs = {n: (rng.choice(kinds) if rng.random() < 0.15 else None) for n in names}
        regular = rng.random() < 0.7
        d = Path(tempfile.mkdtemp(dir=TMP))
        p = d / "w.env"
        if regular:
            p.write_text("old")
        else:  # a symlink, so lstat is not S_ISREG
            (d / "target").write_text("old")
            p.symlink_to(d / "target")
        boom = {n: None if e is None else getattr(builtins, e) for n, e in errs.items()}
        real_open, real_lstat, real_tmp = open, os.lstat, tempfile.NamedTemporaryFile
        real_chmod, real_replace = os.chmod, os.replace

        def guard(n, f):
            def g(*a, **k):
                if boom[n]:
                    raise boom[n]("injected")
                return f(*a, **k)
            return g

        class FailingClose:
            def __init__(self, f):
                self.f = f
                self.name = f.name

            def __enter__(self):
                return self.f

            def __exit__(self, *a):
                self.f.close()
                if boom["close"]:
                    raise boom["close"]("injected")

        def make_temp(*a, **k):
            return FailingClose(guard("mktemp", real_tmp)(*a, **k))

        discard_fails = rng.random() < 0.3

        def no_unlink(self, *a, **k):
            raise OSError("cannot unlink")

        extra = [mock.patch.object(Path, "unlink", no_unlink),
                 mock.patch.object(Path, "chmod", lambda *a, **k: None)] if discard_fails else []
        for x in extra:
            x.start()
        raised = None
        with mock.patch("builtins.open", guard("open", real_open)), \
             mock.patch.object(os, "lstat", guard("lstat", real_lstat)), \
             mock.patch.object(tempfile, "NamedTemporaryFile", make_temp), \
             mock.patch.object(os, "chmod", guard("chmod", real_chmod)), \
             mock.patch.object(os, "replace", guard("replace", real_replace)):
            try:
                with dotenv.main.rewrite(p, encoding="utf-8") as (_, dest):
                    if boom["body"]:
                        raise boom["body"]("injected")
                    dest.write("new")
            except Exception as x:
                raised = type(x).__name__
        for x in extra:
            x.stop()
        left = any(d.glob(".tmp_*"))
        fields = dict(errs, discard_fails=discard_fails, regular=regular, old=cps("old"), new=cps("new"))
        return fields, ok([cps(p.read_text()), raised, left])
    if fn == "walk_frames":
        self_file = dotenv.main.__file__
        here = __file__
        names = [self_file, here, "<gone>", "<also>"]
        chain = [rng.choice(names) for _ in range(rng.randint(0, 5))]
        code = "f(lambda: ff(), 0)"
        ns: dict = {}

        def call(i):
            if i == len(chain):
                return dotenv.find_dotenv("no-such-file")
            src = "def g(c, i):\n    return c(i + 1)\n"
            exec(compile(src, chain[i], "exec"), ns)
            return ns["g"](call, i)

        seen = []
        hide = rng.random() < 0.3  # every frame but the chain's missing: the stack runs out
        real_exists = os.path.exists
        with mock.patch.object(dotenv.main, "_walk_to_root", lambda p: seen.append(p) or iter(())), \
             mock.patch.object(sys, "gettrace", lambda: None), \
             mock.patch.object(sys.modules["__main__"], "__file__", __file__), \
             mock.patch.object(os.path, "exists", lambda p: False if hide else real_exists(p)):
            call(0)
        # innermost frame first: find_dotenv itself, then the chain reversed, then the harness
        stack = [[cps(self_file), True]]
        for name in reversed(chain):
            stack.append([cps(name), not hide and os.path.exists(name)])
        stack.append([cps(here), not hide])
        expected = cps(seen[0]) if seen else None
        return {"self": cps(self_file), "stack": stack}, ok(expected), "dirname"
    if fn == "find_up":
        root = Path(tempfile.mkdtemp(dir=TMP))
        d = root
        for i in range(rng.randint(0, 3)):
            d = d / f"d{i}"
        d.mkdir(parents=True, exist_ok=True)
        dirs = [str(d), *map(str, d.parents)]
        present = []
        for x in dirs[: len(d.relative_to(root).parts) + 1]:
            if rng.random() < 0.3:
                (Path(x) / ".env").write_text("")
                present.append(x + "/.env")
        raise_ = rng.random() < 0.5
        old = os.getcwd()
        os.chdir(d)
        try:
            try:
                res = ok(cps(dotenv.find_dotenv(usecwd=True, raise_error_if_not_found=raise_)))
            except OSError as x:
                res = exc(x)
                res["exc"] = "OSError"
        finally:
            os.chdir(old)
        return ({"dirs": [cps(x) for x in dirs], "present": [cps(x) for x in present], "raise": raise_}, res)
    raise ValueError(fn)


WEIGHTS = {
    "parse": 30, "values": 20, "load": 10, "set_key": 8, "unset_key": 6, "cli_string": 6, "list": 3,
    "get": 2, "run_env": 1, "warn_line": 3, "interpolate": 8, "disabled": 3, "newlines": 2, "rewrite": 2, "walk_frames": 2, "find_up": 1,
}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--lean", required=True)
    ap.add_argument("--cases", type=int, default=50000)
    ap.add_argument("--seed", type=int, default=1)
    args = ap.parse_args()
    rng = random.Random(args.seed)
    fns = rng.choices(list(WEIGHTS), weights=list(WEIGHTS.values()), k=args.cases)
    proc = subprocess.Popen([args.lean], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)
    bad, counts = [], {}
    for fn in fns:
        case = gen(fn, rng)
        fields, want = case[0], case[1]
        proc.stdin.write(json.dumps({"mod": "dotenv", "fn": fn, **fields}) + "\n")
        proc.stdin.flush()
        got = json.loads(proc.stdout.readline())
        if len(case) == 3 and "ok" in got:  # walk_frames: the model returns the file, Python its dirname
            if got["ok"] is not None:
                got = {"ok": cps(os.path.dirname(os.path.abspath("".join(map(chr, got["ok"])))))}
        if fn in ("load", "run_env") and "ok" in got:
            if fn == "load":
                got = {"ok": [sorted(got["ok"][0]), got["ok"][1]]}
            else:
                got = {"ok": sorted(got["ok"])}
        if "msg" in got and want.get("msg") == "~":
            got["msg"] = "~"
        if fn == "load" and "ok" in got and want["ok"][1].get("msg") == "~" and "msg" in got["ok"][1]:
            got["ok"][1]["msg"] = "~"
        if fn == "find_up" and "exc" in got:
            got["exc"] = "OSError"
        if got != want:
            bad.append((fn, fields, want, got))
        counts[fn] = counts.get(fn, 0) + 1
    proc.stdin.close()
    for fn in WEIGHTS:
        print(f"{fn:12s} {counts.get(fn, 0):6d} cases, {sum(1 for b in bad if b[0] == fn)} mismatches")
    for fn, fields, want, got in bad[:6]:
        dec = {k: ("".join(map(chr, v)) if isinstance(v, list) and v and isinstance(v[0], int) else v)
               for k, v in fields.items()}
        print("MISMATCH", fn, repr(dec)[:600], "\n   python:", json.dumps(want)[:400], "\n   lean:  ", json.dumps(got)[:400])
    print(f"seed {args.seed}: {args.cases - len(bad)}/{args.cases} agree")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
