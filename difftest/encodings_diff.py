"""Differential test: Lean model of Lib/encodings/punycode.py vs. the running CPython.

Usage: python3 difftest/encodings_diff.py [--cases N] [--seed S]

A case is {"mod": "encodings", "fn": <name>, ...arguments}. A `str` argument is a
list of code points, `bytes` a list of byte values. A UnicodeDecodeError is compared
as "encoding|start|end|reason" (positions included). Exits non-zero on any mismatch.
See difftest/common.py.

Generators stay inside the domain the source can reach: `selective_find` gets
pos in [-1, len-1] (a larger pos raises IndexError in the source, which the model
does not reach from insertion_unsort), `adapt` gets numchars >= 1 (the only values
the source passes), `generate_integers` gets nonnegative deltas.
"""

import sys
import codecs

import common
from encodings import punycode as P

M = sys.maxsize
CP_ALPH = [0x61, 0x7A, 0x41, 0x2D, 0x30, 0x39, 0x2F, 0x3A, 0x40, 0x5B, 0x60, 0x7B, 0x7F, 0x80,
           0xFF, 0x100, 0x3B1, 0x430, 0x2603, 0xFFFD, 0xD800, 0xDFFF, 0xFFFF, 0x10000, 0x10FFFF,
           0x1F600, 0x0, 0x20]
ASCII_CP = [c for c in CP_ALPH if c < 128]
BYTE_ALPH = [0x61, 0x7A, 0x41, 0x5A, 0x30, 0x39, 0x2D, 0x2D, 0x5B, 0x40, 0x3A, 0x2F, 0x60,
             0x7B, 0x00, 0x7F, 0x80, 0xFF, 0x20, 0x61, 0x62, 0x31, 0x2E]
ERRORS = ["strict", "replace", "ignore"]


def rand_text(rng, alph, n):
    return [rng.choice(alph) for _ in range(n)]


def rand_str(rng):
    alph = CP_ALPH if rng.random() < 0.6 else ASCII_CP + [0x3B1, 0x2603, 0x10000]
    return rand_text(rng, alph, rng.choice([0, 1, 2, 3, 4, 6, 8, rng.randint(0, 25)]))


def rand_bytes(rng):
    return rand_text(rng, BYTE_ALPH, rng.choice([0, 1, 2, 3, 5, 8, rng.randint(0, 30)]))


def rand_errors(rng):
    return rng.choice(ERRORS + ERRORS + ["bogus"]) if rng.random() < 0.97 else "bogus"


def edge_bias(rng):
    return rng.choice([-M, -2 ** 63, -100, -1, 0, 1, 2, 35, 36, 37, 72, 100, 200, 500, 2 ** 63,
                       M, rng.randint(-40, 200)])


def edge_nat(rng):
    return rng.choice([0, 1, 2, 9, 10, 25, 26, 27, 35, 36, 37, 71, 72, 73, 455, 456, 700,
                       701, 1000, 2 ** 20, 2 ** 40 + 3, 2 ** 64, rng.randint(0, 5000)])


def gen_case(rng):
    fn = rng.choice(["T", "generate_generalized_integer", "adapt", "generate_integers",
                     "segregate", "selective_len", "selective_find", "insertion_unsort",
                     "punycode_encode", "decode_generalized_number", "insertion_sort",
                     "punycode_decode", "Codec.encode", "Codec.decode",
                     "IncrementalDecoder.decode", "IncrementalEncoder.encode"])
    c = {"mod": "encodings", "fn": fn}
    if fn == "T":
        c.update(j=rng.choice([0, 1, 2, 3, rng.randint(0, 60)]), bias=edge_bias(rng))
    elif fn == "generate_generalized_integer":
        c.update(N=edge_nat(rng), bias=edge_bias(rng) if rng.random() < 0.3 else rng.randint(-5, 200))
    elif fn == "adapt":
        c.update(delta=edge_nat(rng), first=rng.random() < 0.5, numchars=rng.choice([1, 2, 3, rng.randint(1, 60)]))
    elif fn == "generate_integers":
        c.update(baselen=rng.randint(0, 20), deltas=[edge_nat(rng) for _ in range(rng.randint(0, 6))])
    elif fn == "segregate":
        c.update(text=rand_str(rng))
    elif fn == "selective_len":
        s = rand_str(rng)
        c.update(str=s, max=rng.choice([0, 1, 0x80, 0x100, 0x10FFFF, 0x110000, rng.randint(0, 0x10FFFF)]))
    elif fn == "selective_find":
        s = rand_str(rng)
        if not s:
            return None
        c.update(str=s, char=rng.choice(s + CP_ALPH), index=rng.choice([-1, 0, 1, 2, rng.randint(-1, 9)]),
                 pos=rng.randint(-1, len(s) - 1))
    elif fn == "insertion_unsort":
        s = rand_str(rng)
        if rng.random() < 0.8:
            ext = sorted({c for c in s if c >= 128})
        else:
            ext = rand_text(rng, CP_ALPH, rng.randint(0, 4))
        c.update(str=s, extended=ext)
    elif fn == "punycode_encode":
        c.update(text=rand_str(rng))
    elif fn == "decode_generalized_number":
        b = rand_bytes(rng)
        c.update(extended=b, extpos=rng.randint(0, len(b) + 1), bias=rng.randint(-5, 150) if rng.random() < 0.9 else edge_bias(rng),
                 errors=rand_errors(rng))
    elif fn == "insertion_sort":
        c.update(base=rand_str(rng), extended=rand_bytes(rng), errors=rand_errors(rng))
    elif fn == "punycode_decode":
        c.update(text=rand_bytes(rng), errors=rand_errors(rng))
    elif fn == "Codec.encode":
        c.update(input=rand_str(rng))
    elif fn in ("Codec.decode", "IncrementalDecoder.decode"):
        c.update(input=rand_bytes(rng), errors=rand_errors(rng))
    elif fn == "IncrementalEncoder.encode":
        c.update(input=rand_str(rng))
    return c


def cps(s):
    return "".join(chr(c) for c in s)


def enc(v):
    if isinstance(v, (bytes, bytearray)):
        return list(v)
    if isinstance(v, str):
        return [ord(c) for c in v]
    if isinstance(v, (tuple, list)):
        return [enc(x) for x in v]
    return v


def run_python(c):
    fn = c["fn"]

    def call():
        if fn == "T":
            return P.T(c["j"], c["bias"])
        if fn == "generate_generalized_integer":
            return P.generate_generalized_integer(c["N"], c["bias"])
        if fn == "adapt":
            return P.adapt(c["delta"], c["first"], c["numchars"])
        if fn == "generate_integers":
            return P.generate_integers(c["baselen"], c["deltas"])
        if fn == "segregate":
            b, e = P.segregate(cps(c["text"]))
            return [list(b), [ord(x) for x in e]]
        if fn == "selective_len":
            return P.selective_len(cps(c["str"]), c["max"])
        if fn == "selective_find":
            return list(P.selective_find(cps(c["str"]), chr(c["char"]), c["index"], c["pos"]))
        if fn == "insertion_unsort":
            return P.insertion_unsort(cps(c["str"]), [chr(x) for x in c["extended"]])
        if fn == "punycode_encode":
            return P.punycode_encode(cps(c["text"]))
        if fn == "decode_generalized_number":
            return enc(P.decode_generalized_number(bytes(c["extended"]), c["extpos"], c["bias"], c["errors"]))
        if fn == "insertion_sort":
            return enc(P.insertion_sort(cps(c["base"]), bytes(c["extended"]), c["errors"]))
        if fn == "punycode_decode":
            return enc(P.punycode_decode(bytes(c["text"]), c["errors"]))
        if fn == "Codec.encode":
            return enc(P.Codec().encode(cps(c["input"])))
        if fn == "Codec.decode":
            return enc(P.Codec().decode(bytes(c["input"]), c["errors"]))
        if fn == "IncrementalDecoder.decode":
            return enc(P.IncrementalDecoder(c["errors"]).decode(bytes(c["input"])))
        if fn == "IncrementalEncoder.encode":
            return enc(P.IncrementalEncoder().encode(cps(c["input"])))
        raise AssertionError(fn)

    try:
        return {"ok": call()}
    except UnicodeDecodeError as e:
        return {"exc": "UnicodeDecodeError", "msg": f"{e.encoding}|{e.start}|{e.end}|{e.reason}"}
    except Exception as e:
        return {"exc": type(e).__name__, "msg": str(e)}


if __name__ == "__main__":
    common.main(gen_case, run_python)
