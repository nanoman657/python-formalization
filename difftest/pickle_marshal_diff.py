"""Differential test: Lean model of `marshal.loads` (Python/marshal.c) vs. the running CPython.

Usage: python3 difftest/pickle_marshal_diff.py [--cases N] [--seed S]

Streams come from three generators:

* dumps: `marshal.dumps(value, version)` of random values at every version 0-6 (shared
  sub-objects give TYPE_REF and FLAG_REF from version 3), each possibly mutated (truncated,
  a byte flipped or replaced by a type code, FLAG_REF toggled, bytes inserted).
* grammar: hand-built streams over every type code, with sizes and digits at the edges of
  every check in r_object, references to valid, placeholder and missing slots, NULLs
  inside containers, unhashable keys, tuples reached before they are filled, `f`/`x`
  float texts, UTF-8 edge sequences and the 2000-level depth limit.
* random: random bytes after a random type code.

CPython runs in a worker subprocess (`--worker`), so a segmentation fault is an outcome:
`{"exc": "SIGSEGV"}`, compared by class with the model's `segfault`. Declared sizes that
allocate before reading (tuple, list, long) stay below 2**17, but CPython's `MemoryError` for a
huge declared size depends on the machine, so any `MemoryError` on either side is skipped and
counted, not compared. Set elements are compared as sorted lists on both sides.
Exits non-zero on any mismatch.
"""

import json
import random
import struct
import subprocess
import sys

import common

TYPE_CODES = b'0NSFT.iIlfgxys' + b'AaZztu)([{}<>cr:' + b'?'
FLAG = 0x80


def L(n):
    return struct.pack('<i', n)


def raw32(n):
    return struct.pack('<I', n % 2**32)


INT32 = [0, 1, -1, 2, 127, 128, 255, 256, 2**15 - 1, 2**15, 2**30 - 1, 2**30, 2**31 - 1, -2**31,
         -2**31 + 1, -2**15, -2**15 - 1, -5, 257, -6]
INT64 = [0, 1, -1, 2**31, -2**31 - 1, 2**32, 2**63 - 1, -2**63, 2**62, -2**62, 12345678901234]
FLOAT_TEXT = [b'1.5', b'-0', b'0', b'inf', b'-inf', b'nan', b'-nan', b'Infinity', b'1e400', b'-1e400',
              b'1e-400', b'4.9e-324', b'2.5e-324', b'1.7976931348623157e308', b'0x1p3', b'', b' 1',
              b'1 ', b'1_0', b'abc', b'1.5\x00zz', b'\x001', b'+.5', b'.', b'1e', b'1e+', b'9' * 30,
              b'0.1', b'123456789012345678901234567890', b'-1.0E-5', b'iNf', b'nAn', b'+inf']
UTF8 = [b'', b'a', b'abc', b'\xc3\xa9', b'\xe2\x82\xac', b'\xf0\x9f\x98\x80', b'\xed\xa0\x80',
        b'\xed\xbf\xbf', b'\xed\xa0\x80\xed\xb0\x80', b'\xc3(', b'\xe2\x82', b'\xc0\x80', b'\xf5\x80\x80\x80',
        b'\xff', b'\x80', b'a\xed\xa0', b'\xf4\x90\x80\x80', b'\xe0\x80\x80', b'\xc2\x80', b'\x00',
        b'\xef\xbf\xbf', b'\xf0\x90\x80\x80', b'\xed\x9f\xbf', b'\xee\x80\x80']
DOUBLES = [0.0, -0.0, 1.0, -1.0, 1.5, float('inf'), float('-inf'), float('nan'), 5e-324, 1e308,
           2.0**53, 2.0**53 + 2, 0.1, 3.0, 2.0**63, -2.0**63, 2.0**64, 255.0, 256.0, 1e16]
NAN_BITS = [0x7ff8000000000000, 0xfff8000000000000, 0x7ff0000000000001, 0x7ff4000000000000,
            0x7fffffffffffffff]


class Grammar:
    def __init__(self, rng):
        self.r = rng
        self.depth = 0

    def flag(self):
        return FLAG if self.r.random() < 0.4 else 0

    def size32(self, small=False):
        r = self.r
        k = r.random()
        if k < 0.75:
            return L(r.choice([0, 0, 1, 1, 2, 3, 4]))
        if k < 0.85:
            return L(r.choice([-1, -2**31, -5]))
        if small:
            return L(r.choice([5, 9, 300, 70000]))
        return L(r.choice([5, 300, 2**31 - 1, 2**31 - 2, 70000]))

    def children(self, n):
        return b''.join(self.obj() for _ in range(n))

    def obj(self):
        r = self.r
        self.depth += 1
        try:
            if self.depth > 5:
                return bytes([r.choice(b'NTFi0')]) + (L(r.choice(INT32)) if r.random() < 0.3 else b'')
            return self._obj()
        finally:
            self.depth -= 1

    def _obj(self):
        r = self.r
        c = r.choice(TYPE_CODES)
        f = self.flag()
        head = bytes([c | f])
        if c in b'0NSFT.':
            return head
        if c == ord('i'):
            return head + L(r.choice(INT32))
        if c == ord('I'):
            return head + struct.pack('<q', r.choice(INT64))
        if c == ord('l'):
            n = r.choice([0, 1, -1, 2, -2, 3, -3, 4, 5, -5, 6, 7, -7, 70000, -70000, -2**31, 2**31 - 1, -(2**31 - 1), 64, -64])
            k = abs(n) if abs(n) < 100 else r.choice([0, 3])
            digits = []
            for j in range(k):
                d = r.choice([0, 1, 0x7fff, 0x4000, r.randrange(0x8000), 0x8000, 0xffff])
                digits.append(d)
            if digits and r.random() < 0.7 and digits[-1] in (0,) and r.random() < 0.5:
                digits[-1] = 1
            body = b''.join(struct.pack('<H', d) for d in digits)
            if r.random() < 0.1:
                body = body[:r.randrange(len(body) + 1)]
            return head + L(n) + body
        if c in b'gy':
            def one():
                if r.random() < 0.5:
                    return struct.pack('<d', r.choice(DOUBLES))
                if r.random() < 0.5:
                    return struct.pack('<Q', r.choice(NAN_BITS))
                return bytes(r.randrange(256) for _ in range(8))
            return head + one() + (one() if c == ord('y') else b'')
        if c in b'fx':
            def one():
                t = r.choice(FLOAT_TEXT)
                n = len(t) if r.random() < 0.9 else r.choice([len(t) + 1, 255, 0])
                return bytes([n % 256]) + t
            return head + one() + (one() if c == ord('x') else b'')
        if c == ord('s'):
            if r.random() < 0.8:
                b = bytes(r.randrange(256) for _ in range(r.choice([0, 1, 2, 5])))
                return head + L(len(b)) + b
            return head + self.size32()
        if c in b'Aa':
            b = bytes(r.choice([97, 98, 0, 127, 128, 233, 255]) for _ in range(r.choice([0, 1, 2, 3])))
            n = L(len(b)) if r.random() < 0.85 else self.size32()
            return head + n + b
        if c in b'Zz':
            b = bytes(r.choice([97, 98, 0, 127, 128, 233, 255]) for _ in range(r.choice([0, 1, 2, 3])))
            n = len(b) if r.random() < 0.9 else r.choice([255, len(b) + 1])
            return head + bytes([n]) + b
        if c in b'tu':
            b = b''.join(r.choice(UTF8) for _ in range(r.choice([0, 1, 1, 2])))
            n = L(len(b)) if r.random() < 0.9 else self.size32()
            return head + n + b
        if c == ord(')'):
            n = r.choice([0, 0, 1, 1, 2, 3])
            extra = r.choice([0, 0, 0, 0, 1, -1])
            return head + bytes([n]) + self.children(max(n + extra, 0))
        if c in b'([<>':
            if r.random() < 0.85:
                n = r.choice([0, 1, 1, 2, 3])
                return head + L(n) + self.children(n + r.choice([0, 0, 0, 0, -1]))
            return head + self.size32(small=True)
        if c in b'{}':
            n = r.choice([0, 1, 1, 2, 3])
            body = self.children(2 * n + r.choice([0, 0, 0, 1]))
            end = b'0' if r.random() < 0.85 else b''
            return head + body + end
        if c == ord('c'):
            parts = [L(r.choice(INT32)) for _ in range(5)] + [self.obj() for _ in range(8)] + \
                    [L(r.choice(INT32)), self.obj(), self.obj()]
            # never complete: the model leaves _PyCode_Validate abstract
            k = r.randrange(len(parts))
            body = b''.join(parts[:k])
            if r.random() < 0.5 and k > 0:
                body = body[:-1]
            return head + body
        if c == ord('r'):
            return head + L(r.choice([0, 0, 1, 1, 2, 3, 4, 5, 6, -1, 2**31 - 1]))
        if c == ord(':'):
            return head + self.children(r.choice([3, 3, 3, 2]))
        return head  # '?'

    def stream(self):
        r = self.r
        k = r.random()
        if k < 0.03:
            # the depth limit: nested small tuples
            n = r.choice([1998, 1999, 2000, 2001])
            return b')\x01' * (n - 1) + b'N'
        if k < 0.10:
            # a tuple reached through TYPE_REF before it is filled, or after
            i = r.choice([0, 0, 1])
            inner = r.choice([b'{r' + L(i) + b'N0', b'<' + L(1) + b'r' + L(i), b'>' + L(1) + b'r' + L(i),
                              b'r' + L(i), b'[' + L(1) + b'r' + L(i), b'}' + b'Nr' + L(i) + b'0',
                              b':r' + L(i) + b'NN'])
            pre = r.choice([b'', b'\xa9\x01N'])
            t = r.choice([b'\xa9\x02', b'\xa8' + L(2), b'\xdb' + L(2)])
            after = r.choice([b'N', b'<' + L(1) + b'r' + L(0), b'{r' + L(0) + b'N0', b'r' + L(0)])
            return b'[' + L(2) + pre + t + r.choice([b'N', b'']) + inner + after
        return self.obj() + (bytes(r.randrange(256) for _ in range(r.randrange(3))) if r.random() < 0.1 else b'')


class Values:
    def __init__(self, rng):
        self.r = rng
        self.pool = []

    def scalar(self):
        r = self.r
        k = r.randrange(10)
        if k == 0:
            return r.choice([None, True, False, Ellipsis, StopIteration])
        if k in (1, 2):
            return r.choice(INT32 + INT64 + [2**64, -2**64, 2**100, -2**100, 2**31 * 3, 2**45 + 7, 2**60])
        if k == 3:
            return r.choice(DOUBLES)
        if k == 4:
            return complex(r.choice(DOUBLES), r.choice(DOUBLES))
        if k == 5:
            return bytes(r.randrange(256) for _ in range(r.choice([0, 1, 2, 4])))
        if k == 6:
            s = ''.join(r.choice('ab\x00\x7f\xe9€\U0001f600\ud800') for _ in range(r.choice([0, 1, 2, 3])))
            return sys.intern(s) if r.random() < 0.3 else ''.join(list(s))
        if k == 7:
            return 'x' * r.choice([255, 256, 300]) if r.random() < 0.2 else ''.join(list('long ascii text'))
        return r.choice(INT32)

    def hashable(self, depth):
        r = self.r
        if self.pool and r.random() < 0.2:
            x = r.choice(self.pool)
            try:
                hash(x)
                return x
            except TypeError:
                pass
        k = r.randrange(6 if depth < 3 else 1)
        if k == 0 or k == 1:
            x = self.scalar()
        elif k == 2:
            x = tuple(self.hashable(depth + 1) for _ in range(r.choice([0, 1, 2, 3])))
        elif k == 3:
            x = frozenset(self.hashable(depth + 1) for _ in range(r.choice([0, 1, 2])))
        elif k == 4:
            x = frozendict({self.hashable(depth + 1): self.hashable(depth + 1) for _ in range(r.choice([0, 1, 2]))})
        else:
            x = slice(self.hashable(depth + 1), self.hashable(depth + 1), self.hashable(depth + 1))
        self.pool.append(x)
        return x

    def value(self, depth=0):
        r = self.r
        if self.pool and r.random() < 0.1:
            return r.choice(self.pool)
        k = r.randrange(8 if depth < 3 else 2)
        if k < 2:
            return self.hashable(depth)
        if k == 2:
            x = tuple(self.value(depth + 1) for _ in range(r.choice([0, 1, 2, 3])))
        elif k == 3:
            x = [self.value(depth + 1) for _ in range(r.choice([0, 1, 2, 3]))]
            if r.random() < 0.1:
                x.append(x)
        elif k == 4:
            x = {self.hashable(depth + 1): self.value(depth + 1) for _ in range(r.choice([0, 1, 2]))}
            if r.random() < 0.1:
                x['self'] = x
        elif k == 5:
            x = {self.hashable(depth + 1) for _ in range(r.choice([0, 1, 2]))}
        elif k == 6:
            x = frozendict({self.hashable(depth + 1): self.value(depth + 1) for _ in range(r.choice([0, 1, 2]))})
        else:
            x = bytearray(bytes(r.randrange(256) for _ in range(r.choice([0, 1, 2]))))
        self.pool.append(x)
        return x

    def special(self):
        """Values at the edges of the writer: unmarshallable objects, the depth limit,
        nested and tied sets, recursion through a frozendict, slices."""
        r = self.r
        k = r.randrange(11)
        if k == 0:
            return [self.value(), object()] if r.random() < 0.5 else (1, [frozenset({object()})])
        if k == 1:
            n = r.choice([1998, 1999, 2000, 2001])
            x = None
            for _ in range(n - 1):
                x = [x]
            return x
        if k == 2:
            x = frozenset()
            for _ in range(r.randrange(1, 9)):
                x = frozenset({x, r.choice(INT32)}) if r.random() < 0.5 else frozenset({x})
            return x
        if k == 3:
            nan1, nan2 = float('nan'), float('nan')
            return [nan1, {nan1, nan2, 1.5}, frozenset({nan2, nan1}), nan2]
        if k == 4:
            lst = []
            fd = frozendict({'a': lst})
            lst.append(fd)
            return fd if r.random() < 0.5 else [lst]
        if k == 5:
            sl = slice(self.value(), None, self.hashable(1))
            return [sl, sl, (sl,)]
        if k == 6:
            x = []
            x.append(x)
            d = {}
            d[1] = d
            return [x, d, x]
        if k == 7:
            s = {(1, 2), (2, 1), 'ab', b'ab', 1, 1.0, True, 2**70, -2**70}
            return [s, frozenset(s)]
        if k == 9:
            # a slice that contains a list that contains it: w_ref's recursion error (bit 31)
            lst = []
            sl = slice(None, None, lst)
            lst.append(sl)
            return sl if r.random() < 0.5 else [lst, sl]
        if k == 10:
            # a TYPE_LONG written with FLAG_REF, then once more as TYPE_REF
            x = r.choice([1, -1, 3, 2**15, 2**30, 2**31, 2**63]) * r.choice([1, 2**15 + 1, 2**100, 3 * 2**62]) + r.choice([0, 1, -1])
            return [x, x, -x, (x, x)]
        return {self.hashable(1): self.value(1) for _ in range(3)}


def mutate(rng, data):
    k = rng.random()
    if not data or k < 0.4:
        return data
    i = rng.randrange(len(data))
    if k < 0.55:
        return data[:i]
    if k < 0.7:
        return data[:i] + bytes([data[i] ^ FLAG]) + data[i + 1:]
    if k < 0.82:
        return data[:i] + bytes([rng.choice(TYPE_CODES) | rng.choice([0, FLAG])]) + data[i + 1:]
    if k < 0.92:
        return data[:i] + bytes([rng.randrange(256)]) + data[i + 1:]
    return data[:i] + bytes(rng.randrange(256) for _ in range(rng.randrange(1, 4))) + data[i:]


def gen_case(rng):
    if rng.random() < 0.3:
        fn = "marshal_dumps" if rng.random() < 0.6 else "marshal_roundtrip"
        allow = rng.random() < 0.5
        if rng.random() < 0.12:
            # PyMarshal_WriteObjectToString: the C API, code always allowed
            fn, allow = "marshal_pydump", True
        return {"mod": "pickle", "fn": fn, "gseed": rng.randrange(2**62),
                "version": rng.choice([-1, 0, 1, 2, 3, 4, 5, 6, 6, 6, 7]),
                "allow_code": allow}
    k = rng.random()
    if k < 0.45:
        v = Values(rng).value()
        version = rng.choice([0, 1, 2, 3, 4, 5, 6, 6, 6])
        try:
            data = marshal_dumps(v, version)
        except (ValueError, RuntimeError):
            return None
        data = mutate(rng, data)
    elif k < 0.95:
        data = Grammar(rng).stream()
    else:
        data = bytes([rng.choice(TYPE_CODES) | rng.choice([0, FLAG])]) + \
            bytes(rng.randrange(256) for _ in range(rng.randrange(12)))
    allow = rng.random() < 0.5
    if b'c' in data or b'\xe3' in data:
        allow = rng.random() < 0.5
    if rng.random() < 0.12:
        # PyMarshal_ReadObjectFromString: the C API, code always allowed
        return {"mod": "pickle", "fn": "marshal_pyload", "data": list(data), "allow_code": True}
    return {"mod": "pickle", "fn": "marshal_loads", "data": list(data), "allow_code": allow}


def marshal_dumps(v, version):
    import marshal
    return marshal.dumps(v, version)


# ---------------------------------------------------------------- CPython side

CONTAINERS = (tuple, list, dict, frozendict, set, frozenset, slice)


def enc(x, seen, in_set):
    t = type(x)
    if x is None:
        return {"t": "None", "v": None}
    if t is bool:
        return {"t": "bool", "v": x}
    if x is Ellipsis:
        return {"t": "Ellipsis", "v": None}
    if x is StopIteration:
        return {"t": "StopIteration", "v": None}
    if t is int:
        return {"t": "int", "v": hex(x)}
    if t is float:
        return {"t": "float", "v": struct.unpack('<Q', struct.pack('<d', x))[0]}
    if t is complex:
        return {"t": "complex", "v": [struct.unpack('<Q', struct.pack('<d', p))[0] for p in (x.real, x.imag)]}
    if t is bytes:
        return {"t": "bytes", "v": list(x)}
    if t is str:
        return {"t": "str", "v": [ord(c) for c in x], "i": sys._is_interned(x)}
    if t in CONTAINERS:
        kind = t.__name__
        if not in_set:
            if id(x) in seen:
                return {"t": "ref", "v": seen[id(x)]}
            n = seen[id(x)] = len(seen)
        if t in (tuple, list):
            payload = [enc(e, seen, in_set) for e in x]
        elif t in (dict, frozendict):
            payload = [[enc(k, seen, in_set), enc(v, seen, in_set)] for k, v in x.items()]
        elif t in (set, frozenset):
            payload = [enc(e, seen, True) for e in x]
        else:
            payload = [enc(x.start, seen, in_set), enc(x.stop, seen, in_set), enc(x.step, seen, in_set)]
        if in_set:
            return {"t": kind, "v": payload}
        return {"t": kind, "id": n, "v": payload}
    return {"t": "other:" + t.__name__, "v": None}


def to_heap(root, keep):
    """The object graph as the model's heap: one entry per object, sets in iteration order."""
    heap, addr = [], {}

    def val(x):
        if x is None:
            return "None"
        if x is True:
            return "True"
        if x is False:
            return "False"
        if x is Ellipsis:
            return "Ellipsis"
        if x is StopIteration:
            return "StopIteration"
        if type(x) is tuple and len(x) == 0:
            return "()"
        if id(x) in addr:
            return addr[id(x)]
        a = addr[id(x)] = len(heap)
        heap.append(None)
        keep.append(x)
        heap[a] = obj(x)
        return a

    def obj(x):
        t = type(x)
        if t is int:
            return {"t": "int", "v": hex(x)}
        if t is float:
            return {"t": "float", "v": struct.unpack('<Q', struct.pack('<d', x))[0]}
        if t is complex:
            return {"t": "complex", "v": [struct.unpack('<Q', struct.pack('<d', p))[0] for p in (x.real, x.imag)]}
        if t is bytes:
            return {"t": "bytes", "v": list(x)}
        if t is bytearray:
            return {"t": "bytearray", "v": list(x)}
        if t is str:
            return {"t": "str", "v": [ord(c) for c in x], "i": sys._is_interned(x)}
        if t in (tuple, list, set, frozenset):
            return {"t": t.__name__, "v": [val(e) for e in x]}
        if t in (dict, frozendict):
            return {"t": t.__name__, "v": [[val(k), val(v)] for k, v in x.items()]}
        if t is slice:
            return {"t": "slice", "v": [val(x.start), val(x.stop), val(x.step)]}
        return {"t": "other", "v": t.__name__}

    return heap, val(root)


def dumps_case(c):
    import marshal
    keep = []
    gen = Values(random.Random(c["gseed"]))
    v = gen.special() if gen.r.random() < 0.25 else gen.value()
    keep.append(v)
    heap, root = to_heap(v, keep)
    try:
        if c["fn"] == "marshal_pydump":
            import ctypes
            w = ctypes.pythonapi.PyMarshal_WriteObjectToString
            w.restype = ctypes.py_object
            w.argtypes = [ctypes.py_object, ctypes.c_int]
            b = w(v, c["version"])
        else:
            b = marshal.dumps(v, c["version"], allow_code=c["allow_code"])
        if c["fn"] in ("marshal_dumps", "marshal_pydump"):
            res = {"ok": list(b)}
        else:
            try:
                res = {"ok": enc(marshal.loads(b, allow_code=c["allow_code"]), {}, False)}
            except Exception as e:
                res = {"exc": type(e).__name__, "msg": str(e)}
    except Exception as e:
        res = {"exc": type(e).__name__, "msg": str(e)}
    return {"heap": heap, "root": root, "res": res}


def worker():
    import marshal
    import resource
    # A huge tuple or list header allocates before reading; keep that from taking the machine.
    resource.setrlimit(resource.RLIMIT_AS, (4 << 30, 4 << 30))
    sys.setrecursionlimit(100000)
    for line in sys.stdin:
        c = json.loads(line)
        if c["fn"] not in ("marshal_loads", "marshal_pyload"):
            sys.stdout.write(json.dumps(dumps_case(c)) + "\n")
            sys.stdout.flush()
            continue
        try:
            if c["fn"] == "marshal_pyload":
                import ctypes
                f = ctypes.pythonapi.PyMarshal_ReadObjectFromString
                f.restype = ctypes.py_object
                f.argtypes = [ctypes.c_char_p, ctypes.c_ssize_t]
                d = bytes(c["data"])
                v = f(d, len(d))
            else:
                v = marshal.loads(bytes(c["data"]), allow_code=c["allow_code"])
            out = {"ok": enc(v, {}, False)}
        except Exception as e:
            out = {"exc": type(e).__name__, "msg": str(e)}
        sys.stdout.write(json.dumps(out) + "\n")
        sys.stdout.flush()


def run_python_all(cases):
    """Run every case in worker processes; a worker that dies takes its case down as SIGSEGV."""
    out = []
    i = 0
    while i < len(cases):
        p = subprocess.Popen([sys.executable, __file__, "--worker"], stdin=subprocess.PIPE,
                             stdout=subprocess.PIPE, text=True)
        while i < len(cases):
            try:
                p.stdin.write(json.dumps(cases[i]) + "\n")
                p.stdin.flush()
            except BrokenPipeError:
                pass
            line = p.stdout.readline()
            if not line:
                p.wait()
                sig = -p.returncode if p.returncode and p.returncode < 0 else p.returncode
                out.append({"exc": "SIGSEGV" if sig == 11 else f"died:{p.returncode}", "msg": ""})
                i += 1
                break
            out.append(json.loads(line))
            i += 1
        else:
            p.stdin.close()
            p.wait()
    return out


def canon(j):
    if isinstance(j, list):
        return [canon(e) for e in j]
    if isinstance(j, dict):
        d = {k: canon(v) for k, v in j.items()}
        if d.get("t") in ("set", "frozenset"):
            d["v"] = sorted(d["v"], key=lambda e: json.dumps(e, sort_keys=True))
        return d
    return j


def agree(py, lean):
    if "harness_error" in lean:
        return False
    if "ok" in py or "ok" in lean:
        return "ok" in py and "ok" in lean and canon(py["ok"]) == canon(lean["ok"])
    if py["exc"] != lean.get("exc"):
        return False
    return py["exc"] == "SIGSEGV" or lean["msg"].startswith("~") or py["msg"] == lean["msg"]


def main():
    import argparse
    sys.setrecursionlimit(100000)
    ap = argparse.ArgumentParser()
    ap.add_argument("--cases", type=int, default=20000)
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--dump", help="write the cases, as sent to the model, to this file")
    args = ap.parse_args()
    rng = random.Random(args.seed)
    cases = []
    while len(cases) < args.cases:
        c = gen_case(rng)
        if c is not None:
            cases.append(c)
    py = run_python_all(cases)
    for c, p in zip(cases, py):
        if c["fn"] not in ("marshal_loads", "marshal_pyload") and "heap" in p:
            c["heap"], c["root"] = p["heap"], p["root"]
    for i, (c, p) in enumerate(zip(cases, py)):
        if "res" in p:
            py[i] = p["res"]
        elif c["fn"] not in ("marshal_loads", "marshal_pyload"):
            c["heap"], c["root"] = [], "None"
    if args.dump:
        with open(args.dump, "w") as f:
            for c in cases:
                f.write(json.dumps(c) + "\n")
    lean = common.run_lean(cases)
    bad = 0
    kinds = {}
    skipped = 0
    for c, p, lo in zip(cases, py, lean):
        if lo.get("exc") == "MemoryError" or p.get("exc") == "MemoryError":
            # Allocation outcomes depend on the machine's memory: the model's cap
            # (diffCfg.maxSlots) on one side, CPython's real allocation on the other.
            skipped += 1
            continue
        ok = agree(p, lo)
        key = c["fn"][8:] + ":" + ("ok" if "ok" in p else p["exc"])
        tot = kinds.setdefault(key, [0, 0])
        tot[0] += 1
        tot[1] += ok
        if not ok:
            bad += 1
            if bad <= 20:
                what = bytes(c['data']) if 'data' in c else (c['fn'], c['version'], c['heap'][:6], c['root'])
                print(f"MISMATCH {what!r} allow_code={c['allow_code']}\n  python: {p}\n  lean:   {lo}",
                      file=sys.stderr)
    for k, (n, good) in sorted(kinds.items()):
        print(f"{k:24s} {good}/{n}")
    n = len(cases) - skipped
    print(f"skipped (allocation over the model's cap): {skipped}")
    print(f"python {sys.version.split()[0]}: {n - bad}/{n} agree")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    if "--worker" in sys.argv:
        worker()
    else:
        main()
