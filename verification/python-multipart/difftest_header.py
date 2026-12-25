#!/usr/bin/env python3
"""Differential test of the header-parsing and File models against python-multipart.

Run `./setup.sh` and `lake build diffheader` (in lean/) first.
"""

import argparse
import json
import logging
import ntpath
import os
import random
import shutil
import subprocess
import sys
import tempfile
import types
from pathlib import Path

import pm_load

HERE = Path(__file__).resolve().parent
BIN = HERE / "lean" / ".lake" / "build" / "bin" / "diffheader"
LIBS = [pm_load.load("orig"), pm_load.load("fixed")]
logging.disable(logging.CRITICAL)


def gen_header(rng):
    atoms = [";", ";", "=", "=", '"', '"', "\\", "\\", " ", "\t", "a", "B", "*", ":", "/", "filename", "FileName",
             "name", "C:\\", "\\\\", "text/plain", "\xc0", "\xd7", "\xde", "\xdf", "\xe9", "\xb5", "\r", "\n",
             "\x00", "\x0b", "\xa0", "\x85", '; filename="', '; name="', '\\"']
    return "".join(rng.choice(atoms) for _ in range(rng.randint(0, 14)))


def case_parse(rng):
    value = gen_header(rng)
    lib = rng.choice(LIBS)
    arg = value if rng.random() < 0.5 else value.encode("latin-1")
    ctype, opts = lib.multipart.parse_options_header(arg)
    exp = {"ok": [list(ctype), [[list(k), list(v)] for k, v in opts.items()]]}
    return {"mod": "hdr", "fn": "parse", "value": list(value.encode("latin-1"))}, exp


def gen_name(rng):
    atoms = [b"/", b".", b".", b"..", b"a", b"b", b":", b"\\", b" ", b"C:", b"\\\\", b"//", b"\\\\?\\UNC\\", b"?",
             b"unc", b".txt", b"\xff"]
    r = rng.random()
    if r < 0.05:  # around NAME_MAX
        return rng.choice([b"", b"d/", b"."]) + b"n" * rng.randint(250, 260) + rng.choice([b"", b".t", b".txtxtx"])
    if r < 0.12:
        atoms = atoms + [b"\x00"] * 4
    return b"".join(rng.choice(atoms) for _ in range(rng.randint(0, 8)))


class NameCase:
    """A `File` flushed into a fresh directory (posix), or `File.__init__` run with `ntpath` (Windows).

    The directory already holds subdirectories "b" and "a.txt", which the file system refuses to open."""

    BUSY = (b"b", b"a.txt")

    def __init__(self):
        self.root = tempfile.mkdtemp()
        self.updir = os.path.join(self.root, "up")
        os.mkdir(self.updir)
        for d in self.BUSY:
            os.mkdir(os.path.join(os.fsencode(self.updir), d))

    def __call__(self, rng):
        name = gen_name(rng)
        which = rng.randrange(2)
        lib = LIBS[which]
        nt, keep = rng.random() < 0.5, rng.random() < 0.5
        req = {"mod": "file", "fn": "name", "nt": nt, "keep": keep, "name": list(name)}
        if nt:
            m = lib.multipart
            real = m.os
            m.os = types.SimpleNamespace(path=ntpath)
            try:
                f = m.File(name)
            finally:
                m.os = real
            return req, {"ok": list(f._file_base + (f._ext if keep else b""))}
        updir = os.fsencode(self.updir)
        req.update(fixed=which == 1, dir=list(updir), busy=[list(os.path.join(updir, d)) for d in self.BUSY])
        f = lib.multipart.File(name, config={"UPLOAD_DIR": self.updir, "UPLOAD_KEEP_FILENAME": True,
                                              "UPLOAD_KEEP_EXTENSIONS": keep, "MAX_MEMORY_FILE_SIZE": 0})
        try:
            f.write(b"x")
        except (lib.exceptions.FileError, ValueError) as e:
            assert sorted(os.listdir(updir)) == sorted(self.BUSY) and os.listdir(self.root) == ["up"]
            kind = "FileError" if isinstance(e, lib.exceptions.FileError) else "ValueError"
            return req, {"exc": kind, "msg": ""}
        f.close()
        written = sorted(set(os.listdir(updir)) - set(self.BUSY))
        assert written == [f.actual_file_name], (name, written, f.actual_file_name)
        assert os.listdir(self.root) == ["up"]
        path = os.path.join(updir, written[0])
        os.unlink(path)
        return req, {"ok": list(path)}


def case_spill(rng):
    which = rng.randrange(2)
    lib = LIBS[which]
    ops = [{"flush": rng.random() < 0.15,
            "data": [rng.randrange(256) for _ in range(rng.choice([0, 1, 1, 2, 5, 9]))],
            "ok": rng.random() < 0.6}
           for _ in range(rng.randint(0, 5))]
    mx = rng.choice([None, 0, 1, 2, 5, 8, 100])
    req = {"mod": "file", "fn": "spill", "ops": ops, "fixed": which == 1}
    if mx is not None:
        req["max"] = mx
    config = {"MAX_MEMORY_FILE_SIZE": mx}
    f = lib.multipart.File(b"a", config=config)
    raised = []
    for op in ops:
        config["UPLOAD_DIR"] = None if op["ok"] else "/nonexistent-upload-dir"
        data = bytes(op["data"])
        try:
            if op["flush"]:
                f.flush_to_disk()
            elif rng.random() < 0.5:
                f.write(data)
            else:
                f.on_data(data)
            raised.append(False)
        except lib.exceptions.FileError:
            raised.append(True)
    pos = f.file_object.tell()
    f.file_object.seek(0)
    exp = {"ok": {"content": list(f.file_object.read()), "pos": pos, "mem": f.in_memory, "size": f.size,
                  "raised": raised}}
    f.close()
    return req, exp


def run(area, make, seed, n):
    rng = random.Random(f"{area}-{seed}")
    cases = [make(rng) for _ in range(n)]
    stdin = "".join(json.dumps(c, separators=(",", ":")) + "\n" for c, _ in cases)
    proc = subprocess.run([str(BIN)], input=stdin, capture_output=True, text=True, check=True)
    lines = proc.stdout.splitlines()
    assert len(lines) == n, (len(lines), n)
    bad = [(c, e, json.loads(o)) for (c, e), o in zip(cases, lines) if json.loads(o) != e]
    errs = sum("exc" in e for _, e in cases)
    print(f"{area} seed={seed}: {n - len(bad)}/{n} agree ({errs} of them errors)", flush=True)
    for c, e, o in sorted(bad, key=lambda t: len(json.dumps(t[0])))[:3]:
        print(f"  MISMATCH {c}\n    python={e}\n    lean  ={o}", file=sys.stderr)
    return not bad


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--cases", type=int, default=50000)
    ap.add_argument("--seeds", default="0,1,2")
    ap.add_argument("--areas", default="parse,name,spill")
    args = ap.parse_args()
    name_case = NameCase()
    makers = {"parse": case_parse, "name": name_case, "spill": case_spill}
    ok = True
    for area in args.areas.split(","):
        for seed in args.seeds.split(","):
            ok &= run(area, makers[area], int(seed), args.cases)
    shutil.rmtree(name_case.root)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
