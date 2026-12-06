"""Differential test of Objects/namespaceobject.c (types.SimpleNamespace): Lean model vs CPython.

Cases go to the `corelibs` handler as "fn": "namespace.<name>" (see
lean/PyLean/CoreLibs/Namespace/Diff.lean for the encodings):
  new, construct, init, repr, eq, reduce, replace.

  scripts/r python3 difftest/namespace_diff.py --cases 50000 --seed 1
"""

import random
import sys
import types
from collections import UserDict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from common import main  # noqa: E402

SN = types.SimpleNamespace

# `_PyNamespace_New` is not reachable from Python; the test extension in difftest/namespace_ext
# exposes it. Build it as its docstring says and point NSNEW_DIR at the directory (without it the
# `pynew` cases are not generated).
import os  # noqa: E402
if os.environ.get("NSNEW_DIR"):
    sys.path.insert(0, os.environ["NSNEW_DIR"])
try:
    import nsnew  # noqa: E402
except ImportError:
    nsnew = None

CLASS_DESCS = [
    ["Foo", "m.Foo"],
    ["a.b", "m.a.b"],
    ["x.Foo", "m.x.Foo"],
    ["namespace", "m.namespace"],
    ["SimpleNamespace", "m.SimpleNamespace"],
    ["L" * 210, "m." + "L" * 210],
]
_CLS_CACHE = {}


def get_cls(desc, init_defaults=None, mode=None):
    """The class for a descriptor (None: types.SimpleNamespace itself)."""
    if desc is None:
        return SN
    key = (desc[0], mode, None if init_defaults is None else id(init_defaults))
    if mode is None and key in _CLS_CACHE:
        return _CLS_CACHE[key]
    ns = {"__module__": "m"}
    if mode == "defaults":
        def __init__(self, _d=init_defaults):
            SN.__init__(self)
            self.__dict__.update(_d)
        ns["__init__"] = __init__
    elif mode == "raises":
        def __init__(self):
            raise ValueError("ctor")
        ns["__init__"] = __init__
    elif mode is not None:  # ("nonns", value)
        val = mode[1]
        def __new__(cls, *a, **k):
            return val
        ns["__new__"] = __new__
    c = type(desc[0], (SN,), ns)
    if mode is None:
        _CLS_CACHE[key] = c
    return c


class Atom:
    def __init__(self, id, grp, r):
        self.id, self.grp, self.r = id, grp, r

    def __repr__(self):
        return self.r

    def __eq__(self, o):
        if not isinstance(o, Atom):
            return NotImplemented
        return self.grp is not None and self.grp == o.grp

    __hash__ = object.__hash__


class Boom:
    def __init__(self, id):
        self.id = id

    def __repr__(self):
        raise ValueError("boom")

    def __eq__(self, o):
        raise ValueError("boom")

    __hash__ = object.__hash__


class Hook:
    def __init__(self, id, r, h, nss):
        self.id, self.r, self.h, self.nss = id, r, h, nss

    def __repr__(self):
        h = self.h
        if h[0] == "del":
            self.nss[h[1]].__dict__.pop(h[2], None)
        else:
            self.nss[h[1]].__dict__[h[2]] = Atom(h[3], None, h[4])
        return self.r


def build_val(v, reg, nss):
    kind = v[0]
    if kind == "atom":
        k = ("atom", v[1])
        if k not in reg:
            reg[k] = Atom(v[1], v[2], v[3])
        return reg[k]
    if kind == "ns":
        return nss[v[1]]
    if kind == "boom":
        k = ("boom", v[1])
        if k not in reg:
            reg[k] = Boom(v[1])
        return reg[k]
    if kind == "hook":
        k = ("hook", v[1])
        if k not in reg:
            reg[k] = Hook(v[1], v[2], v[3], nss)
        return reg[k]
    raise AssertionError(v)


def build_dict(d, reg, nss):
    return {k: build_val(v, reg, nss) for k, v in d}


def desc_val(o, nss):
    if isinstance(o, Atom):
        return ["atom", o.id, o.grp, o.r]
    if isinstance(o, Boom):
        return ["boom", o.id]
    if isinstance(o, Hook):
        return ["hook", o.id, o.r, o.h]
    for i, n in enumerate(nss):
        if n is o:
            return ["ns", i]
    raise AssertionError(o)


def enc_dict(d, nss):
    return [[k, desc_val(v, nss)] for k, v in d.items()]


class MyDict(dict):
    pass


def build_arg(a, reg):
    kind = a[0]
    if kind == "dict":
        return build_dict(a[1], reg, [])
    if kind == "map":
        d = build_dict(a[1], reg, [])
        return MyDict(d) if len(d) % 2 == 0 else UserDict(d)
    if kind == "pairs":
        items = a[1]
        if any(it[0] == "boom" for it in items):
            def gen():
                for it in items:
                    if it[0] == "boom":
                        raise ValueError("boom")
                    yield one(it)
            return gen()
        return [one(it) for it in items]
    if kind == "notiter":
        return {"int": 5, "NoneType": None, "float": 2.5}[a[1]]
    raise AssertionError(a)


def one(it):
    if it[0] == "pair":
        return (it[1], build_val(it[2], REG, []))
    if it[0] == "badlen":
        return tuple(range(it[1]))
    if it[0] == "notseq":
        return 5
    raise AssertionError(it)


REG = {}


def exc_of(e):
    return {"exc": type(e).__name__, "msg": str(e)}


def run_call(f):
    try:
        f()
        return None
    except Exception as e:
        return exc_of(e)


def run_python(c):
    global REG
    REG = {}
    fn = c["fn"].split(".", 1)[1]
    reg = REG
    if fn == "new":
        pos = [build_arg(a, reg) for a in c["pos"]]
        kw = build_dict(c["kw"], reg, [])
        o = SN.__new__(SN, *pos, **kw)
        return {"ok": enc_dict(o.__dict__, [])}
    if fn == "pynew":
        kw = None if c["kw"] is None else build_dict(c["kw"], reg, [])
        return {"ok": enc_dict(nsnew.new(kw).__dict__, [])}
    if fn == "construct":
        cls = get_cls(c["cls"])
        pos = [build_arg(a, reg) for a in c["pos"]]
        kw = build_dict(c["kw"], reg, [])
        try:
            o = cls(*pos, **kw)
        except Exception as e:
            return {"ok": {"err": exc_of(e), "dict": None}}
        return {"ok": {"err": None, "dict": enc_dict(o.__dict__, [])}}
    if fn == "init":
        cls = get_cls(c["cls"])
        ns = cls()
        ns.__dict__.update(build_dict(c["d0"], reg, []))
        pos = [build_arg(a, reg) for a in c["pos"]]
        kw = build_dict(c["kw"], reg, [])
        err = run_call(lambda: ns.__init__(*pos, **kw))
        return {"ok": {"err": err, "dict": enc_dict(ns.__dict__, [])}}
    if fn == "repr":
        nss = [get_cls(o["cls"])() for o in c["nss"]]
        for ns, o in zip(nss, c["nss"]):
            ns.__dict__.update(build_dict(o["d"], reg, nss))
        outs = []
        for _ in range(2):
            try:
                outs.append({"ok": repr(nss[c["i"]])})
            except Exception as e:
                outs.append(exc_of(e))
        return {"ok": {"r1": outs[0], "r2": outs[1],
                       "world": [enc_dict(n.__dict__, nss) for n in nss]}}
    if fn == "eq":
        nss = [get_cls(o["cls"])() for o in c["nss"]]
        for ns, o in zip(nss, c["nss"]):
            ns.__dict__.update(build_dict(o["d"], reg, nss))
        a = nss[c["i"]]
        b = nss[c["k"]] if c["k"] is not None else 5
        try:
            r = getattr(a, "__%s__" % c["op"])(b)
        except Exception as e:
            return exc_of(e)
        if r is NotImplemented:
            return {"ok": "NotImplemented"}
        assert r is True or r is False
        return {"ok": r}
    if fn == "reduce":
        cls = get_cls(c["cls"])
        ns = cls()
        ns.__dict__.update(build_dict(c["d"], reg, []))
        r = ns.__reduce__()
        o = r[0](*r[1])
        o.__dict__.update(r[2])
        return {"ok": {"cls": None if r[0] is SN else r[0].__name__, "nargs": len(r[1]),
                       "state": enc_dict(r[2], []), "rebuilt": enc_dict(o.__dict__, [])}}
    if fn == "replace":
        ctor = c["ctor"]
        if ctor[0] == "ns":
            defaults = build_dict(ctor[1], reg, [])
            cls = get_cls(c["cls"], defaults, "defaults") if c["cls"] is not None else SN
        elif ctor[0] == "nonns":
            cls = get_cls(c["cls"], None, ("nonns", {"int": 5, "str": "s", "NoneType": None}[ctor[1]]))
        else:
            cls = get_cls(c["cls"], None, "raises")
        ns = SN.__new__(cls)
        ns.__dict__.update(build_dict(c["selfd"], reg, []))
        kw = build_dict(c["kw"], reg, []) if c["kw"] is not None else {}
        try:
            o = ns.__replace__(*([0] * c["npos"]), **kw)
        except Exception as e:
            return exc_of(e)
        return {"ok": enc_dict(o.__dict__, [])}
    raise AssertionError(fn)


# ---------------------------------------------------------------- generation

STR_KEYS = ["a", "b", "c", "x", "y", "", "é", "a b", "1", "_", "__class__", "__dict__", "z", "k"]
INT_KEYS = [0, 1, -1, 2, 10, 2 ** 64, -(2 ** 63)]
REPRS = ["1", "x", "'s'", "None", "é", "a, b", "", "namespace(a=1)", "Foo(...)", "(", "a=b"]


class Gen:
    def __init__(self, rng):
        self.rng = rng
        self.atoms = {}

    def atom(self):
        i = self.rng.randrange(6)
        if i not in self.atoms:
            self.atoms[i] = (self.rng.choice([None, None, 0, 1, 2]), self.rng.choice(REPRS))
        g, r = self.atoms[i]
        return ["atom", i, g, r]

    def key(self, int_p=0.15):
        rng = self.rng
        if rng.random() < int_p:
            return rng.choice(INT_KEYS)
        return rng.choice(STR_KEYS)

    def keys(self, n, int_p=0.15):
        out = []
        for _ in range(n * 3):
            if len(out) == n:
                break
            k = self.key(int_p)
            if k not in out:
                out.append(k)
        return out

    def atom_dict(self, maxn=4, int_p=0.15):
        n = self.rng.randrange(maxn + 1)
        return [[k, self.atom()] for k in self.keys(n, int_p)]

    def cls(self, p_exact=0.5):
        return None if self.rng.random() < p_exact else self.rng.choice(CLASS_DESCS)

    def item(self):
        r = self.rng.random()
        if r < 0.7:
            return ["pair", self.key(0.2), self.atom()]
        if r < 0.82:
            return ["badlen", self.rng.choice([0, 1, 3, 4])]
        if r < 0.92:
            return ["notseq"]
        return ["boom"]

    def arg(self):
        r = self.rng.random()
        if r < 0.3:
            return ["dict", self.atom_dict(4, 0.15)]
        if r < 0.5:
            return ["map", self.atom_dict(4, 0.15)]
        if r < 0.9:
            return ["pairs", [self.item() for _ in range(self.rng.randrange(5))]]
        return ["notiter", self.rng.choice(["int", "NoneType", "float"])]

    def pos(self):
        r = self.rng.random()
        if r < 0.35:
            return []
        if r < 0.85:
            return [self.arg()]
        return [self.arg() for _ in range(self.rng.choice([2, 2, 3]))]


def gen_case(rng):
    g = Gen(rng)
    t = rng.random()
    if nsnew is not None and rng.random() < 0.04:
        kw = None if rng.random() < 0.15 else g.atom_dict(4, 0.4)
        return {"mod": "corelibs", "fn": "namespace.pynew", "kw": kw}
    if t < 0.07:
        return {"mod": "corelibs", "fn": "namespace.new", "pos": g.pos(), "kw": g.atom_dict(3, 0.0)}
    if t < 0.22:
        return {"mod": "corelibs", "fn": "namespace.construct", "cls": g.cls(), "pos": g.pos(),
                "kw": g.atom_dict(3, 0.1)}
    if t < 0.42:
        return {"mod": "corelibs", "fn": "namespace.init", "cls": g.cls(), "d0": g.atom_dict(3, 0.2),
                "pos": g.pos(), "kw": g.atom_dict(3, 0.1)}
    if t < 0.62:
        return gen_repr(rng, g)
    if t < 0.80:
        return gen_eq(rng, g)
    if t < 0.88:
        return {"mod": "corelibs", "fn": "namespace.reduce", "cls": g.cls(), "d": g.atom_dict(4, 0.25)}
    return gen_replace(rng, g)


def gen_repr(rng, g):
    n = rng.randrange(1, 5)
    nss = []
    for idx in range(n):
        d = []
        for k in g.keys(rng.randrange(0, 5), 0.2):
            r = rng.random()
            if r < 0.55:
                v = g.atom()
            elif r < 0.72:
                v = ["ns", rng.randrange(n)]
            elif r < 0.78:
                v = ["boom", rng.randrange(2)]
            else:
                tgt = rng.randrange(n)
                hk = rng.choice(STR_KEYS[:6] + [rng.choice(INT_KEYS)])
                if rng.random() < 0.5:
                    h = ["del", tgt, hk]
                else:
                    h = ["put", tgt, hk, 10 + rng.randrange(3), rng.choice(REPRS)]
                v = ["hook", rng.randrange(4), rng.choice(REPRS), h]
            d.append([k, v])
        nss.append({"cls": g.cls(0.6), "d": d})
    # a hook id must always have the same content: use distinct ids per hook object
    seen = {}
    for o in nss:
        for e in o["d"]:
            v = e[1]
            if v[0] == "hook":
                key = v[1]
                if key in seen and seen[key] != v:
                    v[1] = 100 + len(seen)
                    key = v[1]
                seen[key] = v
    return {"mod": "corelibs", "fn": "namespace.repr", "nss": nss, "i": rng.randrange(n)}


OPS = ["lt", "le", "eq", "ne", "gt", "ge"]


def gen_eq(rng, g):
    n = rng.randrange(2, 6)
    nss = []
    for idx in range(n):
        d = []
        for k in g.keys(rng.randrange(0, 5), 0.2):
            r = rng.random()
            if r < 0.65:
                v = g.atom()
            elif r < 0.8 and idx > 0:
                v = ["ns", rng.randrange(idx)]
            else:
                v = ["boom", rng.randrange(2)]
            d.append([k, v])
        nss.append({"cls": None, "d": d})
    i = rng.randrange(n)
    k = rng.randrange(n)
    r = rng.random()
    if r < 0.1:
        k = None
    elif r < 0.25:
        k = i
    elif r < 0.65 and i != k:
        d = [list(e) for e in nss[i]["d"]]
        rng.shuffle(d)
        if d and rng.random() < 0.4:
            j = rng.randrange(len(d))
            d[j] = [d[j][0], g.atom()]
        nss[k]["d"] = d
        # nested refs must stay acyclic: only refs below the index
        nss[k]["d"] = [e for e in nss[k]["d"] if e[1][0] != "ns" or e[1][1] < k]
    for o in nss:  # nested ns refs below their own index only (acyclic)
        pass
    # subclass instances on top level only
    if rng.random() < 0.3:
        nss[i]["cls"] = rng.choice(CLASS_DESCS)
    if k is not None and rng.random() < 0.3:
        nss[k]["cls"] = rng.choice(CLASS_DESCS)
    # nested referenced namespaces must be exact
    referenced = {e[1][1] for o in nss for e in o["d"] if e[1][0] == "ns"}
    for j in referenced:
        nss[j]["cls"] = None
    op = rng.choice(OPS) if rng.random() < 0.3 else rng.choice(["eq", "eq", "ne"])
    return {"mod": "corelibs", "fn": "namespace.eq", "nss": nss, "i": i, "k": k, "op": op}


def gen_replace(rng, g):
    cls = g.cls(0.35)
    selfd = g.atom_dict(4, 0.25)
    npos = 0 if rng.random() < 0.85 else rng.choice([1, 2])
    if cls is None:
        ctor = ["ns", []]
    else:
        r = rng.random()
        if r < 0.6:
            ctor = ["ns", g.atom_dict(3, 0.2)]
        elif r < 0.8:
            ctor = ["nonns", rng.choice(["int", "str", "NoneType"])]
        else:
            ctor = ["raises"]
    kw = None if rng.random() < 0.3 else g.atom_dict(3, 0.15)
    return {"mod": "corelibs", "fn": "namespace.replace", "cls": cls, "selfd": selfd, "npos": npos,
            "ctor": ctor, "kw": kw}


if __name__ == "__main__":
    main(gen_case, run_python)
