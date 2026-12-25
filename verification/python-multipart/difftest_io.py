#!/usr/bin/env python3
"""Differential test of the IO models (empty upload, File naming, parse_form, max_size)
against python-multipart, original and patched.

Run `./setup.sh` and `lake build diffio` (in lean/) first.
"""

import argparse
import io
import json
import math
import os
import random
import subprocess
import sys
import tempfile
from fractions import Fraction
from pathlib import Path

import pm_load

HERE = Path(__file__).resolve().parent
BIN = HERE / "lean" / ".lake" / "build" / "bin" / "diffio"
LIB = {False: pm_load.load("orig"), True: pm_load.load("fixed")}


class Boom(Exception):
    pass


def exc(name):
    return {"exc": name, "msg": ""}


def rbytes(rng, lo=0, hi=5):
    return bytes(rng.choice(b"ab\x00\xff") for _ in range(rng.randint(lo, hi)))


# ------------------------------------------------------------ octet-stream
def case_octet(rng):
    fixed = rng.random() < 0.5
    lib = LIB[fixed]
    chunks = [rbytes(rng, 0, 4) for _ in range(rng.choice([0, 0, 1, 1, 2, 3, 5]))]
    mx = rng.choice([None, None, None, 1, 2, 5])
    fail_at = rng.choice([None, None, None, 0, 1, 2])
    flush_fails, file_fails, end_fails = (rng.random() < 0.15 for _ in range(3))
    calls = []

    class Buffer(io.BytesIO):
        def flush(self):
            if flush_fails:
                raise OSError("disk full")

    class File(lib.multipart.File):
        def __init__(self, *a, **kw):
            super().__init__(*a, **kw)
            self._fileobj = Buffer()
            self.n = 0

        def on_data(self, data):
            if self.n == fail_at:
                raise Boom()
            self.n += 1
            return super().on_data(data)

    def on_file(f):
        calls.append(list(f.file_object.getvalue()))
        if file_fails:
            raise Boom()

    def on_end():
        calls.append("end")
        if end_fails:
            raise Boom()

    saved, lib.multipart.File = lib.multipart.File, File
    err = None
    try:
        cfg = {} if mx is None else {"MAX_BODY_SIZE": mx}
        p = lib.multipart.FormParser("application/octet-stream", None, on_file, on_end, config=cfg)
        for c in chunks:
            p.write(c)
        p.finalize()
    except Boom:
        err = "Sink"
    except AssertionError:
        err = "AssertionError"
    except lib.exceptions.FileError:
        err = "FileError"
    except OSError:
        err = "OSError"
    finally:
        lib.multipart.File = saved
    req = {"mod": "octet", "fn": "run", "fixed": fixed, "chunks": [list(c) for c in chunks],
           "flushFails": flush_fails, "onFileFails": file_fails, "onEndFails": end_fails}
    if mx is not None:
        req["max"] = mx
    if fail_at is not None:
        req["failAt"] = fail_at
    return req, {"ok": {"calls": calls, "err": err}}


# ------------------------------------------------------------------- files
TMP = tempfile.mkdtemp(prefix="pmdiff-")
os.mkdir(os.fsencode(TMP) + b"/\xff")
DIRS = [None, TMP.encode(), (TMP + "/").encode(), (TMP + "/nonexistent").encode(), TMP.encode() + b"\x00x",
        TMP.encode() + b"/\xff", TMP.encode() + b"/nonexistent\xc3"]


def gen_name(rng):
    atoms = [b"a", b"b", b".", b".", b".", b"/", b"\x00", b"\xff", b"\xc3\xa9", b"\xc3", b"\xed\xa0\x80",
             b"\xe0\x80\x80", b"\xf0\x9f\x98\x80", b"\xf4\x90\x80\x80", b"\xc0\xaf", b"..", b" ", b":", b"\\",
             b"x" * 300]
    r = rng.random()
    if r < 0.03:
        return None
    if r < 0.15:
        ext = bytes(rng.randrange(1, 256) for _ in range(rng.randint(1, 4)))
        return b"f." + ext
    return b"".join(rng.choice(atoms) for _ in range(rng.randint(0, 7)))


def case_file(rng):
    fixed = rng.random() < 0.5
    lib = LIB[fixed]
    name = gen_name(rng)
    d = rng.choice(DIRS)
    keep_name, keep_ext = rng.random() < 0.5, rng.random() < 0.6
    cfg = {"UPLOAD_KEEP_FILENAME": keep_name, "UPLOAD_KEEP_EXTENSIONS": keep_ext}
    if d is not None:
        cfg["UPLOAD_DIR"] = d

    # The names, computed independently of the library.
    base = ext = None
    if name is not None:
        base, ext = os.path.splitext(os.path.basename(name))
    ext = ext or b""

    # Oracle for the system calls: do the same call ourselves.
    open_ok = tmp_ok = True
    if d is not None and keep_name and name is not None:
        path = os.path.join(d, base + ext if keep_ext else base)
        if b"\x00" not in path:
            try:
                with open(path, "w+b"):
                    pass
                os.unlink(path)
            except OSError:
                open_ok = False
    else:
        suffix = os.fsdecode(ext) if keep_ext else None
        tdir = None if d is None else os.fsdecode(d)
        if "\x00" not in (suffix or "") + (tdir or ""):
            try:
                tempfile.NamedTemporaryFile(suffix=suffix, dir=tdir).close()
            except OSError:
                tmp_ok = False

    f = lib.multipart.File(name, config=cfg)
    out = {"base": None if f._file_base is None else list(f._file_base), "ext": list(f._ext)}
    try:
        obj = f._get_disk_file()
        actual = f.actual_file_name
        kept = d is not None and keep_name and name is not None
        where = os.path.join(d, actual) if kept else actual    # a kept name is reported without its directory
        assert os.path.exists(where), where
        if kept:
            out["r"] = {"ok": {"path": list(actual)}}
        else:
            want = ext if keep_ext else None
            assert want is None or actual.endswith(want), (actual, want)
            parent = os.path.abspath(os.fsencode(tempfile.gettempdir() if d is None else d))
            assert os.path.dirname(os.fsencode(actual)) == parent, (actual, d)
            out["r"] = {"ok": {"temp": None if want is None else list(want), "dir": None if d is None else list(d)}}
        obj.close()
        if os.path.exists(where):
            os.unlink(where)
    except lib.exceptions.FileError:
        out["r"] = exc("FileError")
    except UnicodeDecodeError:
        out["r"] = exc("UnicodeDecodeError")
    except ValueError:
        out["r"] = exc("ValueError")
    req = {"mod": "file", "fn": "disk", "fixed": fixed, "name": None if name is None else list(name),
           "dir": None if d is None else list(d), "keepName": keep_name, "keepExt": keep_ext,
           "openOK": open_ok, "tmpOK": tmp_ok}
    return req, out


# -------------------------------------------------------------- parse_form
class Stream:
    def __init__(self, body, sched):
        self.body, self.sched = body, list(sched)

    def read(self, n):
        if self.sched:
            k = self.sched.pop(0)
            if k is None:
                raise OSError("read failed")
            n = min(n, k + 1)
        out, self.body = self.body[:n], self.body[n:]
        return out


def case_form(rng):
    fixed = rng.random() < 0.5
    lib = LIB[fixed]
    body = bytes(rng.randrange(97, 123) for _ in range(rng.choice([0, 1, 2, 3, 5, 9, 17])))
    sched = [None if rng.random() < 0.04 else rng.choice([0, 1, 2, 3, 7, 20]) for _ in range(rng.choice([0, 0, 1, 3, 8, 20]))]
    chunk = rng.choice([1, 2, 3, 4, 8, 100])
    cl = rng.choice([None, None, 0, 1, len(body), len(body) + 3, max(len(body) - 1, 0), rng.randint(0, 20)])
    fail_at = rng.choice([None, None, None, 0, 1, 3])
    got = []

    class Recorder:
        def write(self, b):
            if len(got) == fail_at:
                raise Boom()
            got.append(list(b))
            return len(b)

        def finalize(self):
            pass

    saved, lib.multipart.create_form_parser = lib.multipart.create_form_parser, lambda *a, **k: Recorder()
    headers = {"Content-Type": b"application/octet-stream"}
    if cl is not None:
        headers["Content-Length"] = str(cl).encode()
    try:
        lib.multipart.parse_form(headers, Stream(body, sched), None, None, chunk_size=chunk)
        out = {"ok": got}
    except Boom:
        out = exc("Sink")
    except OSError:
        out = exc("ReadError")
    finally:
        lib.multipart.create_form_parser = saved
    req = {"mod": "form", "fn": "parse", "fixed": fixed, "body": list(body), "sched": sched, "chunk": chunk}
    if cl is not None:
        req["cl"] = cl
    if fail_at is not None:
        req["failAt"] = fail_at
    return req, out


# ---------------------------------------------------------------- max_size
def gen_max(rng):
    return rng.choice([math.nan, math.inf, -math.inf, 0, 1, 2, 5, -1, 0.5, 1.0, 1.5, 2.75, 0.999999, 7.25,
                       10**30, -(10**30), float(2**52), rng.randint(-3, 40), rng.uniform(-2, 30),
                       Fraction(rng.randint(-5, 90), rng.randint(1, 7))])


def num_json(x):
    if isinstance(x, float) and math.isnan(x):
        return {"kind": "nan"}
    if isinstance(x, float) and math.isinf(x):
        return {"kind": "inf" if x > 0 else "ninf"}
    n, d = x.as_integer_ratio()
    return {"kind": "fin", "num": n, "den1": d - 1}


def case_limit(rng):
    fixed = rng.random() < 0.5
    lib = LIB[fixed]
    mx = gen_max(rng)
    writes = [(rng.choice([0, 1, 2, 3, 7, 20]), rng.random() < 0.25) for _ in range(rng.randint(0, 6))]
    kind = rng.choice(["octet", "qs", "mp"])
    handed = []
    raising = False

    def on_data(data, start, end):
        if raising:
            raise Boom()

    def loop(data, length):  # stands for the parsing loop: it receives `length` bytes and returns it
        handed.append(length)
        if raising:
            raise Boom()
        return length

    try:
        if kind == "octet":
            p = lib.multipart.OctetStreamParser({"on_data": on_data}, max_size=mx)
        elif kind == "qs":
            p = lib.multipart.QuerystringParser({}, max_size=mx)
            p._internal_write = loop
        else:
            p = lib.multipart.MultipartParser(b"b", {}, max_size=mx)
            p._internal_write = loop
        for n, raising in writes:
            before = p._current_size
            try:
                r = p.write(b"a" * n)
            except Boom:
                r = None
            if kind == "octet":
                handed.append(p._current_size - before)  # counted before the callback
                assert r is None or r == handed[-1]
        out = {"ok": handed}
    except ValueError as e:
        assert "max_size" in str(e), e
        out = exc("ValueError")
    req = {"mod": "limit", "fn": "write", "fixed": fixed, "parser": kind, "max": num_json(mx),
           "writes": [list(w) for w in writes]}
    return req, out


AREAS = {"octet": case_octet, "file": case_file, "form": case_form, "limit": case_limit}


def run(area, seed, n):
    rng = random.Random(f"{area}-{seed}")
    cases = [AREAS[area](rng) for _ in range(n)]
    stdin = "".join(json.dumps(c, separators=(",", ":")) + "\n" for c, _ in cases)
    proc = subprocess.run([str(BIN)], input=stdin, capture_output=True, text=True, check=True)
    lines = proc.stdout.splitlines()
    assert len(lines) == n, (len(lines), n)
    bad = [(c, e, json.loads(o)) for (c, e), o in zip(cases, lines) if json.loads(o) != e]
    errs = sum("exc" in e or "exc" in e.get("r", {}) for _, e in cases)
    print(f"{area} seed={seed}: {n - len(bad)}/{n} agree ({errs} of them errors)", flush=True)
    for c, e, o in sorted(bad, key=lambda t: len(json.dumps(t[0])))[:3]:
        print(f"  MISMATCH {c}\n    python={e}\n    lean  ={o}", file=sys.stderr)
    return not bad


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cases", type=int, default=50000)
    ap.add_argument("--seeds", default="0,1,2")
    ap.add_argument("--areas", default=",".join(AREAS))
    args = ap.parse_args()
    ok = True
    for area in args.areas.split(","):
        for seed in args.seeds.split(","):
            ok &= run(area, int(seed), args.cases)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
