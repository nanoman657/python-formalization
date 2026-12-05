"""Differential test: Lean model of Objects/namespaceobject.c (types.SimpleNamespace) vs CPython.

Usage: python3 difftest/namespace_diff.py [--cases N] [--seed S]

Cases are `{"mod": "corelibs", "fn": "namespace.<op>", ...}`; the `corelibs` handler in
lean/PyLean/CoreLibs/Diff.lean dispatches `namespace.*` to lean/PyLean/CoreLibs/Namespace/Diff.lean.
Keys cross as ["s", text] or ["i", n]. Calls that the Python level cannot make (a non-str key in
the keyword dict of `__init__`, `_PyNamespace_New`) go through ctypes' `pythonapi`.
"""

import copy
import ctypes
import pickle
import sys
from pathlib import Path
from types import SimpleNamespace as S

sys.path.insert(0, str(Path(__file__).resolve().parent))
from common import main  # noqa: E402

_call = ctypes.pythonapi['PyObject_Call']
_call.restype = ctypes.py_object
_call.argtypes = [ctypes.py_object, ctypes.py_object, ctypes.c_void_p]
_call_kw = ctypes.pythonapi['PyObject_Call']
_call_kw.restype = ctypes.py_object
_call_kw.argtypes = [ctypes.py_object, ctypes.py_object, ctypes.py_object]
_new = ctypes.pythonapi['_PyNamespace_New']
_new.restype = ctypes.py_object
_new.argtypes = [ctypes.c_void_p]
_new_kw = ctypes.pythonapi['_PyNamespace_New']
_new_kw.restype = ctypes.py_object
_new_kw.argtypes = [ctypes.py_object]

STR_KEYS = ["a", "b", "c", "d", "", "x y", "é", "1", "__class__", "__dict__", "name"]
INT_KEYS = [0, 1, 2, 7, 2**40]
SUBS = {}


def sub(name):
    if name not in SUBS:
        SUBS[name] = type(name, (S,), {})
    return SUBS[name]


def val(rng):
    return rng.choice([0, 1, -1, 2, 5, 2**63, -2**64, 10**30, rng.randint(-9, 9)])


def key(rng, int_rate=0.2):
    return ["i", rng.choice(INT_KEYS)] if rng.random() < int_rate else ["s", rng.choice(STR_KEYS)]


def items(rng, n=None, int_rate=0.2, vals=val):
    n = rng.randint(0, 5) if n is None else n
    seen, out = set(), []
    for _ in range(n):
        k = key(rng, int_rate)
        if tuple(k) not in seen:
            seen.add(tuple(k))
            out.append([k, vals(rng)])
    return out


def pk(k):
    return k[1]


def to_dict(its):
    return {pk(k): v for k, v in its}


def enc_key(k):
    return ["s", k] if type(k) is str else ["i", k]


def enc_items(d):
    return [[enc_key(k), v] for k, v in d.items()]


def exc(e):
    return {"exc": type(e).__name__, "msg": str(e)}


# ---------------------------------------------------------------- init


class MyDict(dict):
    pass


class BadKeys:
    def keys(self):
        raise ValueError("keys boom")

    def __getitem__(self, k):
        raise KeyError(k)


def make_arg(spec):
    kind = spec["py"]["kind"]
    its = spec["py"].get("items", [])
    if kind == "dict":
        return to_dict(its)
    if kind == "mydict":
        return MyDict(to_dict(its))
    if kind == "pairs":
        return [(pk(k), v) for k, v in its]
    if kind == "badkeys":
        return BadKeys()
    return {"int": 5, "ints": [1], "triple": [(1, 2, 3)], "str": "ab", "none": None}[kind]


def gen_init(rng):
    old = items(rng)
    n = rng.choices([0, 1, 2, 3], [0.45, 0.4, 0.1, 0.05])[0]
    pos = []
    for i in range(n):
        kind = rng.choice(["dict", "dict", "mydict", "pairs", "pairs", "badkeys", "int", "ints", "triple",
                           "str", "none"])
        its = items(rng, int_rate=0.15)
        if kind == "pairs" and rng.random() < 0.3 and its:
            its = its + [[its[0][0], val(rng)]]  # duplicate key: dict(pairs) keeps the last
        spec = {"py": {"kind": kind, "items": its}}
        arg = make_arg(spec)
        if kind == "dict":
            spec["t"], spec["items"] = "exact", its
        else:
            spec["t"] = "call"
            try:
                spec["res"] = {"ok": enc_items(dict(arg))}
            except Exception as e:
                spec["res"] = exc(e)
        pos.append(spec)
    kw = None if rng.random() < 0.4 else items(rng, int_rate=0.08)
    return {"fn": "namespace.init", "old": old, "pos": pos, "kw": kw,
            "name": rng.choice(["SimpleNamespace", "Sub"])}


def run_init(c):
    cls = S if c["name"] == "SimpleNamespace" else sub("Sub")
    ns = cls()
    ns.__dict__.update(to_dict(c["old"]))
    args = tuple(make_arg(p) for p in c["pos"])
    try:
        if c["kw"] is None:
            _call(ns.__init__, args, None)
        else:
            _call_kw(ns.__init__, args, to_dict(c["kw"]))
        r = None
    except Exception as e:
        r = exc(e)
    return {"ok": {"d": enc_items(ns.__dict__), "r": r}}


def gen_new(rng):
    return {"fn": "namespace.new", "kw": None if rng.random() < 0.3 else items(rng, int_rate=0.3)}


def run_new(c):
    ns = _new(None) if c["kw"] is None else _new_kw(to_dict(c["kw"]))
    return {"ok": {"d": enc_items(ns.__dict__)}}


# ---------------------------------------------------------------- repr


class Atom:
    def __init__(self, idx, spec, world):
        self.idx, self.spec, self.world = idx, spec, world

    def __repr__(self):
        for act in self.spec["acts"]:
            if "del" in act:
                j, k = act["del"]
                self.world.nss[j].__dict__.pop(pk(k), None)
            else:
                j, k, v = act["set"]
                self.world.nss[j].__dict__[pk(k)] = self.world.ref(v)
        out = self.spec["out"]
        if "r" in out:
            return out["r"]
        if "raise" in out:
            raise ValueError(out["raise"])
        return 5


class World:
    def __init__(self, c):
        self.nss = []
        for spec in c["nss"]:
            self.nss.append(S() if spec["exact"] else sub(spec["name"])())
        self.atoms = [Atom(i, a, self) for i, a in enumerate(c["atoms"])]
        for ns, spec in zip(self.nss, c["nss"]):
            for k, v in spec["items"]:
                ns.__dict__[pk(k)] = self.ref(v)

    def ref(self, v):
        return self.atoms[v["a"]] if "a" in v else self.nss[v["n"]]

    def enc(self, v):
        if isinstance(v, Atom):
            return ["a", v.idx]
        return ["n", next(i for i, n in enumerate(self.nss) if n is v)]


TEXTS = ["", "1", "'q'", "a, b", "é", "x=1", "None", "(...)", "namespace(a=1)", "a" * 20]


def gen_repr(rng):
    nn, na = rng.randint(1, 4), rng.randint(1, 5)

    def ref(rng):
        return {"n": rng.randrange(nn)} if rng.random() < 0.3 else {"a": rng.randrange(na)}

    nss = []
    for _ in range(nn):
        exact = rng.random() < 0.7
        its = items(rng, vals=ref, int_rate=0.2)
        nss.append({"exact": exact, "name": rng.choice(["Foo", "Bar", "é"]), "items": its})
    atoms = []
    for _ in range(na):
        acts = []
        for _ in range(rng.choice([0, 0, 0, 1, 2])):
            j = rng.randrange(nn)
            if rng.random() < 0.5:
                acts.append({"del": [j, key(rng)]})
            else:
                acts.append({"set": [j, key(rng), ref(rng)]})
        r = rng.random()
        out = ({"r": rng.choice(TEXTS)} if r < 0.75 else {"raise": rng.choice(["boom", "x"])} if r < 0.88
               else {"bad": True})
        atoms.append({"acts": acts, "out": out})
    return {"fn": "namespace.repr", "nss": nss, "atoms": atoms, "root": rng.randrange(nn)}


def run_repr(c):
    w = World(c)
    try:
        r = {"ok": repr(w.nss[c["root"]])}
    except Exception as e:
        r = exc(e)
    heap = [[[enc_key(k), w.enc(v)] for k, v in n.__dict__.items()] for n in w.nss]
    return {"ok": {"r": r, "heap": heap}}


# ---------------------------------------------------------------- cmp


class Boom:
    def __eq__(self, other):
        raise ValueError("boom")

    __hash__ = None


def cv(rng):
    r = rng.random()
    if r < 0.6:
        return {"i": rng.choice([0, 1, 2, 2**70])}
    return {"nan": rng.randrange(2)} if r < 0.8 else {"boom": rng.randrange(2)}


def gen_cmp(rng):
    a = items(rng, vals=cv, int_rate=0.2)
    r = rng.random()
    if r < 0.45:
        b = [[k, cv(rng) if rng.random() < 0.3 else v] for k, v in a]
    elif r < 0.55:
        b = None
    else:
        b = items(rng, vals=cv, int_rate=0.2)
    return {"fn": "namespace.cmp", "op": rng.choice(["eq"] * 4 + ["ne"] * 4 + ["lt", "le", "gt", "ge"]),
            "a": a, "b": b, "same": rng.random() < 0.15, "asub": rng.random() < 0.3, "bsub": rng.random() < 0.3}


def run_cmp(c):
    nan = [float("nan"), float("nan")]
    boom = [Boom(), Boom()]

    def conv(v):
        return v["i"] if "i" in v else nan[v["nan"]] if "nan" in v else boom[v["boom"]]

    def mk(its, subflag):
        ns = sub("Sub")() if subflag else S()
        ns.__dict__.update({pk(k): conv(v) for k, v in its})
        return ns

    a = mk(c["a"], c["asub"])
    b = a if c["same"] else (5 if c["b"] is None else mk(c["b"], c["bsub"]))
    try:
        r = getattr(a, f"__{c['op']}__")(b)
        r = {"ok": "NotImplemented" if r is NotImplemented else r}
    except Exception as e:
        r = exc(e)
    return {"ok": {"r": r}}


# ---------------------------------------------------------------- reduce


def gen_reduce(rng):
    return {"fn": "namespace.reduce", "items": items(rng, int_rate=0.3)}


def run_reduce(c):
    ns = S()
    ns.__dict__.update(to_dict(c["items"]))
    r = ns.__reduce__()
    shape = r[0] is S and r[1] == () and len(r) == 3 and r[2] is ns.__dict__
    return {"ok": {"d": enc_items(copy.copy(ns).__dict__),
                   "pk": enc_items(pickle.loads(pickle.dumps(ns)).__dict__), "shape": shape}}


# ---------------------------------------------------------------- replace


def gen_replace(rng):
    kind = rng.choice(["plain", "plain", "defaults", "defaults", "err", "nonns"])
    c = {"fn": "namespace.replace", "self": items(rng, int_rate=0.2), "npos": rng.choice([0] * 8 + [1, 2]),
         "kw": None if rng.random() < 0.4 else items(rng, int_rate=0.0), "kind": kind, "selfTy": "WD"}
    if kind == "plain":
        c["ctor"] = {"t": "ns", "items": []}
        c["selfTy"] = "SimpleNamespace"
    elif kind == "defaults":
        c["ctor"] = {"t": "ns", "items": items(rng, int_rate=0.0)}
    elif kind == "err":
        c["ctor"] = {"t": "err", "exc": "ValueError", "msg": "ctor"}
    else:
        c["ctor"] = {"t": "nonns", "resTy": "int"}
    return c


def run_replace(c):
    armed = [False]
    kind = c["kind"]
    if kind == "plain":
        cls = S
    else:
        defaults = to_dict(c["ctor"]["items"]) if kind == "defaults" else {}

        def init(self, **kw):
            if armed[0] and kind == "err":
                raise ValueError("ctor")
            S.__init__(self, **defaults, **kw)

        def new(cls, *a, **k):
            if armed[0] and kind == "nonns":
                return 5
            return S.__new__(cls)

        cls = type("WD", (S,), {"__init__": init, "__new__": new})
    ns = cls()
    ns.__dict__.clear()
    ns.__dict__.update(to_dict(c["self"]))
    armed[0] = True
    try:
        out = ns.__replace__(*([0] * c["npos"]), **({} if c["kw"] is None else to_dict(c["kw"])))
        r = {"ok": enc_items(out.__dict__)}
    except Exception as e:
        r = exc(e)
    return {"ok": {"r": r}}


GENS = [gen_init, gen_init, gen_init, gen_new, gen_repr, gen_repr, gen_repr, gen_cmp, gen_cmp, gen_cmp,
        gen_reduce, gen_replace, gen_replace]
RUNS = {"init": run_init, "new": run_new, "repr": run_repr, "cmp": run_cmp, "reduce": run_reduce,
        "replace": run_replace}


def gen_case(rng):
    c = rng.choice(GENS)(rng)
    c["mod"] = "corelibs"
    return c


def run_python(c):
    return RUNS[c["fn"].split(".", 1)[1]](c)


if __name__ == "__main__":
    main(gen_case, run_python)
