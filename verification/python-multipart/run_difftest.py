#!/usr/bin/env python3
"""Differential test of the Lean models against python-multipart (original and patched).

Run `./setup.sh` and `lake build diffmain` (in lean/) first.
"""

import argparse
import binascii
import base64
import io
import json
import random
import subprocess
import sys
from pathlib import Path

import pm_load

HERE = Path(__file__).resolve().parent
BIN = HERE / "lean" / ".lake" / "build" / "bin" / "diffmain"
LIB = {False: pm_load.load("orig"), True: pm_load.load("fixed")}
INF = float("inf")


def split(rng, d):
    if rng.random() < 0.15:
        cuts = list(range(len(d) + 1))
    else:
        cuts = sorted(rng.randint(0, len(d)) for _ in range(rng.choice([0, 1, 2, 3, 6])))
    return [d[i:j] for i, j in zip([0] + cuts, cuts + [len(d)])]


def chunks_json(chunks):
    return [list(c) for c in chunks]


ERR = {"exc": "Error", "msg": ""}


# ----------------------------------------------------------------- decoders
def run_decoder(cls, chunks, lib):
    out = io.BytesIO()
    dec = cls(out)
    try:
        for c in chunks:
            dec.write(c)
        dec.finalize()
    except lib.exceptions.DecodeError:
        return ERR
    return {"ok": list(out.getvalue())}


def gen_qp(rng):
    atoms = [b"=", b"=", b"=", b"4", b"1", b"a", b"F", b"g", b"\r", b"\n", b" ", b"x", b"\r\n", b"==", b"=\r"]
    d = b"".join(rng.choice(atoms) for _ in range(rng.randint(0, 12)))
    if rng.random() < 0.05:
        d += bytes(rng.randrange(256) for _ in range(rng.randint(1, 6)))
    return d


def case_qp(rng):
    d = gen_qp(rng)
    ch = split(rng, d)
    fn = rng.choice(["orig", "fixed", "a2b"])
    if fn == "a2b":
        exp = {"ok": list(binascii.a2b_qp(d))}
    else:
        lib = LIB[fn == "fixed"]
        exp = run_decoder(lib.decoders.QuotedPrintableDecoder, ch, lib)
    return {"mod": "qp", "fn": fn, "chunks": chunks_json(ch)}, exp


def gen_b64(rng):
    if rng.random() < 0.5:
        d = base64.b64encode(bytes(rng.randrange(256) for _ in range(rng.randint(0, 9))))
        d = bytearray(d)
        for _ in range(rng.choice([0, 0, 1, 2, 3])):
            d.insert(rng.randint(0, len(d)), rng.choice(b"= \r\n\t!A"))
        if d and rng.random() < 0.2:
            del d[rng.randrange(len(d))]
        return bytes(d)
    return bytes(rng.choice(b"QUJDz09+/==  \r\n\t!-_\x00\xff") for _ in range(rng.randint(0, 14)))


def case_b64(rng):
    d = gen_b64(rng)
    ch = split(rng, d)
    fn = rng.choice(["orig", "fixed", "strict", "lax"])
    if fn in ("strict", "lax"):
        try:
            exp = {"ok": list(base64.b64decode(d, validate=fn == "strict"))}
        except binascii.Error:
            exp = ERR
    else:
        lib = LIB[fn == "fixed"]
        exp = run_decoder(lib.decoders.Base64Decoder, ch, lib)
    return {"mod": "b64", "fn": fn, "chunks": chunks_json(ch)}, exp


# -------------------------------------------------------------- querystring
def gen_qs(rng):
    return bytes(rng.choice(b"a=&&==b;%+ \x00") for _ in range(rng.randint(0, 14)))


def case_qs(rng):
    d = gen_qs(rng)
    ch = split(rng, d)
    fixed, strict = rng.random() < 0.5, rng.random() < 0.5
    lib = LIB[fixed]
    mx = rng.choice([None, None, None, 1, 2, 3, 6])
    req = {"mod": "qs", "fixed": fixed, "strict": strict, "chunks": chunks_json(ch)}
    if mx is not None:
        req["max"] = mx
    if rng.random() < 0.5:
        ev = []

        def data(tag):
            return lambda x, s, e: ev.extend([tag, str(b)] for b in x[s:e])

        p = lib.multipart.QuerystringParser(
            {"on_field_start": lambda: ev.append("s"), "on_field_end": lambda: ev.append("e"),
             "on_field_name": data("n"), "on_field_data": data("d")},
            strict_parsing=strict, max_size=INF if mx is None else mx)
        try:
            for c in ch:
                p.write(c)
            p.finalize()
            exp = {"ok": ev}
        except lib.exceptions.FormParserError:
            exp = ERR
        req["fn"] = "parse"
    else:
        fields = []
        limits = {k: rng.choice([None, None, 0, 1, 2, 4]) for k in ("fields", "size")}
        cfg = {}
        if limits["fields"] is not None:
            cfg["MAX_FIELDS"] = limits["fields"]
            req["fields"] = limits["fields"]
        if limits["size"] is not None:
            cfg["MAX_FIELD_SIZE"] = limits["size"]
            req["size"] = limits["size"]
        req.pop("max", None)
        fp = lib.multipart.FormParser(
            "application/x-www-form-urlencoded",
            lambda f: fields.append([list(f.field_name), None if f.value is None else list(f.value)]),
            None, config=cfg)
        fp.parser.strict_parsing = strict
        try:
            for c in ch:
                fp.write(c)
            fp.finalize()
            exp = {"ok": fields}
        except lib.exceptions.FormParserError:
            exp = ERR
        req["fn"] = "form"
    return req, exp


# ---------------------------------------------------------------- multipart
def gen_mp(rng):
    b = rng.choice([b"b", b"ab", b"--", b"a-", b"-", b" ", b"bb", b"a:b", b"xyz"])
    atoms = [b"\r\n--" + b, b"\r\n--" + b, b"--" + b, b"\r\n", b"\r", b"\n", b"-", b"--", b" ", b"\t", b"x",
             b"q" * 5, b":", b"a: v", b"a:  w ", b"\r\n\r\n", b[:1], b"\r\n-", b"\r\n--", b"\x00", b"@:"]
    d = b"".join(rng.choice(atoms) for _ in range(rng.randint(0, 14)))
    r = rng.random()
    if r < 0.6:
        d = b"--" + b + b"\r\n" + rng.choice([b"a: v\r\n\r\n", b"\r\n", b"a:v\r\nb: w\r\n\r\n"]) + d
        if rng.random() < 0.5:
            d += b"\r\n--" + b + rng.choice([b"--", b"--\r\n", b"\r\n", b" \r\n", b""])
    elif r < 0.7:
        d = rng.choice([b"", b"\r\n", b"pre\r\n", b"- x\r\n", b"\r\r"]) + b"--" + b + d
    return b, d


def case_mp(rng):
    b, d = gen_mp(rng)
    ch = split(rng, d)
    fixed = rng.random() < 0.5
    lib = LIB[fixed]
    mc = rng.choice([8, 8, 8, 0, 1, 2])
    ms = rng.choice([4224, 4224, 4224, 0, 1, 3, 4, 7])
    mx = rng.choice([None, None, None, None, 1, 5, 17])
    req = {"mod": "mp", "fn": "parse", "b": list(b), "mc": mc, "ms": ms, "chunks": chunks_json(ch)}
    if mx is not None:
        req["max"] = mx
    ev = []

    def data(tag):
        return lambda x, s, e: ev.extend([tag, str(c)] for c in x[s:e])

    def note(tag):
        return lambda: ev.append(tag)

    p = lib.multipart.MultipartParser(
        b,
        {"on_part_begin": note("B"), "on_part_data": data("d"), "on_part_end": note("E"),
         "on_header_begin": note("H"), "on_header_field": data("f"), "on_header_value": data("v"),
         "on_header_end": note("h"), "on_headers_finished": note("F"), "on_end": note("Z")},
        max_size=INF if mx is None else mx, max_header_count=mc, max_header_size=ms)
    try:
        for c in ch:
            p.write(c)
    except lib.exceptions.FormParserError:
        return req, ERR
    fin = True
    try:
        p.finalize()
    except lib.exceptions.FormParserError:
        fin = False
    return req, {"ok": {"ev": ev, "st": lib.multipart.MultipartState(p.state).name, "ix": p.index, "fin": fin}}


AREAS = {"qp": case_qp, "b64": case_b64, "qs": case_qs, "mp": case_mp}


def run(area, seed, n):
    rng = random.Random(f"{area}-{seed}")
    cases = [AREAS[area](rng) for _ in range(n)]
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
    ap.add_argument("--areas", default=",".join(AREAS))
    args = ap.parse_args()
    ok = True
    for area in args.areas.split(","):
        for seed in args.seeds.split(","):
            ok &= run(area, int(seed), args.cases)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
