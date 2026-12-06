"""Differential test for types.SimpleNamespace: Lean model vs the running CPython.

Model: lean/PyLean/CoreLibs/Namespace/ (Objects/namespaceobject.c, CPython 3.15.2).
Cases use the `corelibs` handler with fn "namespace.<op>" (see Namespace/Diff.lean):

  init     __init__(arg?, arg2?, **kwds) on a namespace holding `ns`
  repr      repr(ns)
  cmp      a <op> b, where an operand of None is the int 5
  replace  ns.__replace__(*pos, **kwargs) with the type's own call in `made`
  reduce   ns.__reduce__()

Encodings shared with the Lean side:
  key   ["s", name] for a str key, ["o", repr] for any other key
  value ["i", n] | ["s", text] | ["n"] (None) | ["bad"] (a Bad object: repr and == raise ValueError)
  dict  [[key, value], ...] in insertion order

Run from the repository root (CPython 3.15.2 is required; see BENCH_REPORT.md):
  python3 difftest/namespace_diff.py --cases 50000 --seed 1
"""

import operator
import sys
from pathlib import Path
from types import SimpleNamespace

sys.path.insert(0, str(Path(__file__).resolve().parent))
from common import main, py_result  # noqa: E402

KEYS = ["a", "b", "c", "xy", "_z"]
INTS = [0, 1, -1, 2, 3, 7, -7, 2**31, -2**31]
OTHER_KEYS = [0, 1, -1, 2]


class Bad:
    """A value whose repr and == raise, so every path that calls them is observable."""

    def __repr__(self):
        raise ValueError("boom")

    def __eq__(self, other):
        raise ValueError("boom")

    __hash__ = object.__hash__


class Sub(SimpleNamespace):
    pass


class SubSet(SimpleNamespace):
    def __init__(self, *a, **k):
        super().__init__(*a, **k)
        self.z = 9


class Need(SimpleNamespace):
    def __init__(self, x):
        super().__init__(x=x)


CLASSES = {"SimpleNamespace": SimpleNamespace, "Sub": Sub}
REPLACE_CLASSES = {"plain": SimpleNamespace, "setsz": SubSet, "needarg": Need}
CMP_OPS = {"<": operator.lt, "<=": operator.le, "==": operator.eq, "!=": operator.ne,
           ">": operator.gt, ">=": operator.ge}


# ---- encodings --------------------------------------------------------------------------

def gen_key(rng):
    if rng.random() < 0.8:
        return ["s", rng.choice(KEYS + [""])]
    return ["o", str(rng.choice(OTHER_KEYS))]


def gen_val(rng):
    r = rng.random()
    if r < 0.45:
        return ["i", rng.choice(INTS)]
    if r < 0.8:
        return ["s", rng.choice(["x", "yz", ""])]
    if r < 0.9:
        return ["n"]
    return ["bad"]


def gen_dict(rng, maxlen=4):
    n = rng.randint(0, maxlen)
    entries, seen = [], set()
    while len(entries) < n:
        k = gen_key(rng)
        if (k[0], k[1]) in seen:
            continue
        seen.add((k[0], k[1]))
        entries.append([k, gen_val(rng)])
    return entries


def py_key(k):
    return k[1] if k[0] == "s" else int(k[1])


def py_val(v):
    tag = v[0]
    if tag == "i" or tag == "s":
        return v[1]
    if tag == "n":
        return None
    return Bad()


def fill(ns, entries):
    for k, v in entries:
        ns.__dict__[py_key(k)] = py_val(v)


def enc_key(k):
    return ["s", k] if isinstance(k, str) else ["o", repr(k)]


def enc_val(v):
    if isinstance(v, Bad):
        return ["bad"]
    if v is None:
        return ["n"]
    if isinstance(v, str):
        return ["s", v]
    if isinstance(v, int):
        return ["i", v]
    raise AssertionError(f"unexpected value {v!r}")


def enc_dict(d):
    return [[enc_key(k), enc_val(v)] for k, v in d.items()]


def outcome(thunk):
    """The `{"ok": v}` or `{"exc", "msg"}` shape of a call, as the generator records it."""
    try:
        return {"ok": thunk()}
    except Exception as e:
        return {"exc": type(e).__name__, "msg": str(e)}


# ---- generators -------------------------------------------------------------------------

def gen_init(rng):
    c = {"fn": "namespace.init", "name": rng.choice(["SimpleNamespace", "Sub"]),
         "ns": gen_dict(rng), "nargs": rng.choice([0, 1, 1, 1, 2]),
         "kind": rng.choice(["dict", "dict", "pairs", "int"]), "items": gen_dict(rng)}
    if c["kind"] == "int":
        c["conv"] = outcome(lambda: dict(5))
    else:
        c["conv"] = {"ok": c["items"]}
    c["kwds"] = gen_dict(rng, 3) if rng.random() < 0.3 else None
    if c["nargs"] == 0:
        c["conv"] = {"ok": []}
    return c


def run_init(c):
    ns = CLASSES[c["name"]]()
    fill(ns, c["ns"])
    args = []
    if c["nargs"] >= 1:
        if c["kind"] == "dict":
            args.append({py_key(k): py_val(v) for k, v in c["items"]})
        elif c["kind"] == "pairs":
            args.append([(py_key(k), py_val(v)) for k, v in c["items"]])
        else:
            args.append(5)
    if c["nargs"] == 2:
        args.append({})
    res = None
    kw = {} if c["kwds"] is None else {py_key(k): py_val(v) for k, v in c["kwds"]}
    try:
        ns.__init__(*args, **kw)
    except Exception as e:
        res = {"exc": type(e).__name__, "msg": str(e)}
    return {"state": enc_dict(ns.__dict__), "res": res}


def gen_repr(rng):
    # "name" is the prefix repr uses: "namespace" for the exact type, the class name otherwise.
    return {"fn": "namespace.repr", "name": rng.choice(["namespace", "Sub"]),
            "ns": gen_dict(rng)}


def run_repr(c):
    ns = Sub() if c["name"] == "Sub" else SimpleNamespace()
    fill(ns, c["ns"])
    return repr(ns)


def gen_cmp(rng):
    op = rng.choice(list(CMP_OPS))
    a = None if rng.random() < 0.2 else gen_dict(rng, 3)
    b = None if rng.random() < 0.2 else gen_dict(rng, 3)
    if a is None and b is None:
        b = gen_dict(rng, 3)
    if a is not None and b is not None and rng.random() < 0.4:
        b = [[k, v] for k, v in a]  # equal keys and values, so == is not always False
    return {"fn": "namespace.cmp", "op": op, "a": a, "b": b}


def run_cmp(c):
    def operand(entries):
        if entries is None:
            return 5
        ns = SimpleNamespace()
        fill(ns, entries)
        return ns

    return CMP_OPS[c["op"]](operand(c["a"]), operand(c["b"]))


def gen_replace(rng):
    sub = rng.choice(["plain", "plain", "setsz", "needarg"])
    cls = REPLACE_CLASSES[sub]
    made = outcome(lambda: enc_dict(cls().__dict__))
    return {"fn": "namespace.replace", "sub": sub, "ns": gen_dict(rng, 3),
            "npos": rng.choice([0, 0, 0, 1]),
            "kwargs": None if rng.random() < 0.2 else gen_dict(rng, 3), "made": made}


def run_replace(c):
    cls = REPLACE_CLASSES[c["sub"]]
    self_ = cls.__new__(cls)
    fill(self_, c["ns"])
    args = [1] * c["npos"]
    kw = {} if c["kwargs"] is None else {py_key(k): py_val(v) for k, v in c["kwargs"]}
    return enc_dict(self_.__replace__(*args, **kw).__dict__)


def gen_reduce(rng):
    return {"fn": "namespace.reduce", "name": rng.choice(["SimpleNamespace", "Sub"]),
            "ns": gen_dict(rng, 3)}


def run_reduce(c):
    ns = CLASSES[c["name"]]()
    fill(ns, c["ns"])
    cls, args, state = ns.__reduce__()
    return [cls.__name__, list(args), enc_dict(state)]


GENERATORS = [gen_init, gen_repr, gen_cmp, gen_replace, gen_reduce]


def gen_case(rng):
    case = rng.choice(GENERATORS)(rng)
    case["mod"] = "corelibs"
    return case


def run_python(c):
    fn = c["fn"]
    if fn == "namespace.init":
        return py_result(lambda: run_init(c))
    if fn == "namespace.repr":
        return py_result(lambda: run_repr(c))
    if fn == "namespace.cmp":
        return py_result(lambda: run_cmp(c))
    if fn == "namespace.replace":
        return py_result(lambda: run_replace(c))
    if fn == "namespace.reduce":
        return py_result(lambda: run_reduce(c))
    raise ValueError(fn)


if __name__ == "__main__":
    main(gen_case, run_python)
