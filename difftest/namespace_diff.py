"""Differential test for Objects/namespaceobject.c (types.SimpleNamespace): Lean model vs CPython.

Cases are `{"mod": "corelibs", "fn": "namespace.<fn>", ...}`, handled by
lean/PyLean/CoreLibs/Namespace/Diff.lean.

Encodings: key {"s": str} | {"i": int}; value {"i": int} | {"n": heap index} | {"o": object index};
dict [[key, value], ...]; type {"exact", "name", "ctor"}; heap [{"ty", "d"}].
Objects: {"repr": s} or {"rraise": msg}, optional "eff": ["del", ns, key] | ["set", ns, key, int]
run before `__repr__` returns, and "eq": bool or an error message (`__eq__` raises ValueError).

  python3 difftest/namespace_diff.py --cases 50000 --seed 1
"""

import copy
import sys
import types
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from common import main  # noqa: E402

SN = types.SimpleNamespace


class Sub(SN):
    pass


class Sub2(SN):
    pass


class SubInit(SN):
    def __init__(self):
        self.z = 0
        self.a = 7


class SubBad(SN):
    def __new__(cls, *a, **k):
        return 42


class SubRaise(SN):
    def __init__(self, a):
        super().__init__(a=a)


CLASSES = {"SimpleNamespace": SN, "Sub": Sub, "Sub2": Sub2, "SubInit": SubInit,
           "SubBad": SubBad, "SubRaise": SubRaise}


def ty_json(name):
    if name == "SimpleNamespace":
        return {"exact": True, "name": name, "ctor": "default"}
    ctor = "default"
    if name == "SubInit":
        ctor = {"prefill": [[{"s": "z"}, {"i": 0}], [{"s": "a"}, {"i": 7}]]}
    elif name == "SubBad":
        ctor = {"other": "int"}
    elif name == "SubRaise":
        ctor = {"raise": "SubRaise.__init__() missing 1 required positional argument: 'a'"}
    return {"exact": False, "name": name, "ctor": ctor, "module": CLASSES[name].__module__}


KEYS = ["a", "b", "c", "x", "", "a1"]
INTS = [0, 1, -1, 2, 7, -5, 2**63, -2**64, 10**20]


def gen_key(rng, allow_int):
    if allow_int and rng.random() < 0.15:
        return {"i": rng.choice([0, 1, -3, 2**64])}
    return {"s": rng.choice(KEYS)}


def gen_val(rng, nheap, nobj, ns_ok=lambda j: True):
    r = rng.random()
    if r < 0.5 or (nheap == 0 and nobj == 0):
        return {"i": rng.choice(INTS)}
    if r < 0.8 and nheap:
        cands = [j for j in range(nheap) if ns_ok(j)]
        if cands:
            return {"n": rng.choice(cands)}
    if nobj:
        return {"o": rng.randrange(nobj)}
    return {"i": rng.choice(INTS)}


def gen_dict(rng, nheap, nobj, allow_int=True, maxlen=4, ns_ok=lambda j: True):
    d = {}
    for _ in range(rng.randint(0, maxlen)):
        k = gen_key(rng, allow_int)
        kk = ("s", k["s"]) if "s" in k else ("i", k["i"])
        d[kk] = (k, gen_val(rng, nheap, nobj, ns_ok))
    return [[k, v] for k, v in d.values()]


def gen_heap(rng, acyclic=False, names=("SimpleNamespace", "Sub", "Sub2"), nobj=0):
    n = rng.randint(1, 4)
    heap = []
    for i in range(n):
        ok = (lambda j, i=i: j > i) if acyclic else (lambda j: True)
        heap.append({"ty": ty_json(rng.choice(names)), "d": gen_dict(rng, n, nobj, ns_ok=ok)})
    return heap


def gen_objs(rng, nheap):
    objs = []
    for _ in range(rng.randint(0, 3)):
        o = {}
        if rng.random() < 0.15:
            o["rraise"] = rng.choice(["bad repr", "boom"])
        else:
            o["repr"] = rng.choice(["O", "<obj>", "x=1", ""])
        if rng.random() < 0.3:
            i = rng.randrange(nheap)
            k = rng.choice(KEYS)
            o["eff"] = ["del", i, k] if rng.random() < 0.5 else ["set", i, k, rng.choice(INTS)]
        e = rng.random()
        o["eq"] = True if e < 0.4 else (False if e < 0.8 else "eq raised")
        objs.append(o)
    return objs


def gen_item(rng):
    r = rng.random()
    if r < 0.6:
        return {"pair": [gen_key(rng, True), {"i": rng.choice(INTS)}]}
    if r < 0.7:
        return {"tup": rng.choice([0, 1, 2, 3])}
    if r < 0.75:
        return {"int": 5}
    if r < 0.9:
        return {"set": [rng.choice(KEYS[:4]), {"i": rng.choice(INTS)}]}
    return {"raise": "gen raised"}


def gen_arg(rng):
    r = rng.random()
    if r < 0.45:
        return {"dict": gen_dict(rng, 0, 0, allow_int=rng.random() < 0.3)}
    if r < 0.9:
        return {"iter": [gen_item(rng) for _ in range(rng.randint(0, 4))]}
    return {"noiter": "int"}


def gen_kwds(rng):
    if rng.random() < 0.3:
        return None
    return gen_dict(rng, 0, 0, allow_int=False, maxlen=3)


def gen_case(rng):
    fn = rng.choice(["construct", "init", "repr", "repr", "cmp", "copy", "replace"])
    c = {"mod": "corelibs", "fn": "namespace." + fn}
    if fn in ("construct", "init"):
        nargs = rng.choice([0, 1, 1, 1, 2])
        c["args"] = [gen_arg(rng) for _ in range(nargs)]
        c["kwds"] = gen_kwds(rng)
        if fn == "construct":
            c["heap"] = []
            c["ty"] = ty_json(rng.choice(["SimpleNamespace", "Sub"]))
        else:
            c["heap"] = [{"ty": ty_json(rng.choice(["SimpleNamespace", "Sub"])),
                          "d": gen_dict(rng, 0, 0, maxlen=3)}]
            c["self"] = 0
    elif fn == "repr":
        heap = gen_heap(rng, nobj=3)
        c["objs"] = gen_objs(rng, len(heap))
        n = len(c["objs"])
        for o in heap:  # drop references to objects that do not exist
            o["d"] = [kv for kv in o["d"] if "o" not in kv[1] or kv[1]["o"] < n]
        c["heap"], c["self"] = heap, rng.randrange(len(heap))
    elif fn == "cmp":
        heap = gen_heap(rng, acyclic=True, nobj=2)
        c["objs"] = [{"repr": "O", "eq": o["eq"]} for o in gen_objs(rng, len(heap))]
        n = len(c["objs"])
        for o in heap:
            o["d"] = [kv for kv in o["d"] if "o" not in kv[1] or kv[1]["o"] < n]
        if len(heap) >= 2 and rng.random() < 0.4:  # make two namespaces with the same dict
            heap[1]["d"] = [[k, v] for k, v in heap[0]["d"] if "n" not in v]
            heap[0]["d"] = [[k, v] for k, v in heap[0]["d"] if "n" not in v]
            if rng.random() < 0.5:
                heap[1]["d"].reverse()
            if n and rng.random() < 0.5:  # same keys, other objects as values
                heap[1]["d"] = [[k, {"o": rng.randrange(n)} if rng.random() < 0.5 else v]
                                for k, v in heap[1]["d"]]
            c["heap"], c["self"] = heap, rng.choice([0, 1])
            c["other"] = 1 - c["self"] if rng.random() < 0.8 else c["self"]
        else:
            c["heap"], c["self"] = heap, rng.randrange(len(heap))
            c["other"] = None if rng.random() < 0.15 else rng.randrange(len(heap))
        c["op"] = rng.choice(["eq", "eq", "ne", "ne", "lt", "le", "gt", "ge"])
    elif fn == "copy":
        c["heap"] = gen_heap(rng)
        c["self"] = rng.randrange(len(c["heap"]))
    else:
        heap = gen_heap(rng, names=tuple(CLASSES))
        c["heap"], c["self"] = heap, rng.randrange(len(heap))
        c["nargs"] = rng.choice([0, 0, 0, 0, 1, 2])
        c["kwds"] = gen_kwds(rng)
    return c


# ---- CPython side ----

class Obj:
    def __init__(self, spec, nss):
        self.spec, self.nss = spec, nss

    def __repr__(self):
        eff = self.spec.get("eff")
        if eff:
            d = self.nss[eff[1]].__dict__
            if eff[0] == "del":
                d.pop(eff[2], None)
            else:
                d[eff[2]] = eff[3]
        if "rraise" in self.spec:
            raise ValueError(self.spec["rraise"])
        return self.spec["repr"]

    def __eq__(self, other):
        e = self.spec["eq"]
        if isinstance(e, str):
            raise ValueError(e)
        return e

    __hash__ = None


def key_py(k):
    return k["s"] if "s" in k else k["i"]


def val_py(v, nss, objs):
    if "i" in v:
        return v["i"]
    if "n" in v:
        return nss[v["n"]]
    return objs[v["o"]]


def build(c):
    nss = [SN.__new__(CLASSES[o["ty"]["name"]]) for o in c["heap"]]
    objs = [Obj(s, nss) for s in c.get("objs", [])]
    for o, ns in zip(c["heap"], nss):
        for k, v in o["d"]:
            ns.__dict__[key_py(k)] = val_py(v, nss, objs)
    return nss, objs


def enc_key(k):
    return {"s": k} if isinstance(k, str) else {"i": k}


def enc_obj(ns, nss):
    d = []
    for k, v in ns.__dict__.items():
        if isinstance(v, int):
            ev = {"i": v}
        else:
            ev = {"n": next(i for i, x in enumerate(nss) if x is v)}
        d.append([enc_key(k), ev])
    return {"ty": type(ns).__name__, "d": d}


def dict_py(d):
    return {key_py(k): val_py(v, [], []) for k, v in d}


def arg_py(a, target):
    if "dict" in a:
        return dict_py(a["dict"])
    if "noiter" in a:
        return 5

    def gen():
        for it in a["iter"]:
            if "pair" in it:
                yield (key_py(it["pair"][0]), it["pair"][1]["i"])
            elif "tup" in it:
                yield tuple(range(it["tup"]))
            elif "int" in it:
                yield it["int"]
            elif "set" in it:
                setattr(target[0], it["set"][0], it["set"][1]["i"])
            else:
                raise ValueError(it["raise"])
    return gen()


def call(thunk):
    try:
        return {"ok": thunk()}
    except Exception as e:
        return {"exc": type(e).__name__, "msg": str(e)}


def run_python(c):
    fn = c["fn"].split(".", 1)[1]
    nss, objs = build(c)
    if fn == "construct":
        cls = CLASSES[c["ty"]["name"]]
        target = [None]

        def go():
            # the generator's setattr needs the object being initialised: create it first
            ns = cls.__new__(cls)
            target[0] = ns
            nss.append(ns)
            args = [arg_py(a, target) for a in c["args"]]
            cls.__init__(ns, *args, **dict_py(c["kwds"] or []))
            return enc_obj(ns, nss)
        return call(go)
    if fn == "init":
        ns = nss[c["self"]]
        args = [arg_py(a, [ns]) for a in c["args"]]
        kw = dict_py(c["kwds"] or [])

        def go():
            type(ns).__init__(ns, *args, **kw)
            return enc_obj(ns, nss)
        return call(go)
    if fn == "repr":
        return call(lambda: repr(nss[c["self"]]))
    if fn == "cmp":
        a = nss[c["self"]]
        b = 5 if c["other"] is None else nss[c["other"]]
        meth = getattr(SN, "__%s__" % c["op"])

        def go():
            r = meth(a, b)
            return "NotImplemented" if r is NotImplemented else str(r)
        return call(go)
    if fn == "copy":
        ns = nss[c["self"]]

        def go():
            r = ns.__reduce__()
            y = copy.copy(ns)
            nss.append(y)
            return {"copy": enc_obj(y, nss), "same_type": r[0] is type(ns), "args": len(r[1]),
                    "state_is_dict": r[2] is ns.__dict__, "orig": enc_obj(ns, nss)}
        return call(go)
    ns = nss[c["self"]]
    kw = dict_py(c["kwds"] or [])

    def go():
        r = ns.__replace__(*range(c["nargs"]), **kw)
        nss.append(r)
        return {"res": enc_obj(r, nss), "orig": enc_obj(ns, nss)}
    return call(go)


if __name__ == "__main__":
    main(gen_case, run_python, default_cases=50000)
