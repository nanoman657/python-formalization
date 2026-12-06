"""Logic check for the Lean model, not a difftest.

This file transcribes lean/PyLean/CoreLibs/Namespace/Model.lean and Diff.lean line by line into
Python, generates cases with difftest/namespace_diff.py, and compares the transcription with the
interpreter that runs it. It shows that the model's logic matches a real CPython on these cases.
It does NOT establish agreement with CPython 3.15.2, which is the difftest's job, and it does not
check the Lean code itself. Run it as:
  python3 difftest/namespace_mirror_check.py 1 3000"""
import collections, random, sys
sys.path.insert(0, "/home/user/python-formalization/difftest")
import namespace_diff as nd


class PyErr(Exception):
    def __init__(self, cls, msg):
        super().__init__(msg); self.cls = cls; self.msg = msg


def key_of(k):  # JSON ["s", x] / ["o", r] -> hashable key
    return (k[0], k[1])


def set_item(d, k, v):
    if any(p[0] == k for p in d):
        return [(p[0], v) if p[0] == k else p for p in d]
    return d + [(k, v)]


def dict_update(d, src):
    for k, v in src:
        d = set_item(d, k, v)
    return d


def validate(d):
    if not all(k[0] == "s" for k, _ in d):
        raise PyErr("TypeError", "keywords must be strings")


def pos_step(ns, nargs, conv):
    if nargs == 0:
        return ns
    if conv[0] == "exc":
        raise PyErr(conv[1], conv[2])
    d = conv[1]
    validate(d)
    return dict_update(ns, d)


def init(name, ns, nargs, conv, kwds):
    """Returns (dict after the in-place updates, error or None), as initPositional/init do."""
    if 1 < nargs:
        return ns, PyErr("TypeError", f"{name} expected at most 1 argument, got {nargs}")
    try:
        ns1 = pos_step(ns, nargs, conv)
    except PyErr as e:
        return ns, e
    if kwds is None:
        return ns1, None
    try:
        validate(kwds)
    except PyErr as e:
        return ns1, e
    return dict_update(ns1, kwds), None


def val_repr(v):
    if v[0] == "i":
        return str(v[1])
    if v[0] == "s":
        return "'" + v[1] + "'"
    if v[0] == "n":
        return "None"
    raise PyErr("ValueError", "boom")


def repr_ns(name, d):
    items = []
    for k, v in d:
        if k[0] == "s" and len(k[1]) > 0:
            items.append(k[1] + "=" + val_repr(v))
    return name + "(" + ", ".join(items) + ")"


def val_eq(a, b):
    if a[0] == "bad" or b[0] == "bad":
        raise PyErr("ValueError", "boom")
    if a[0] == "i" and b[0] == "i":
        return a[1] == b[1]
    if a[0] == "s" and b[0] == "s":
        return a[1] == b[1]
    if a[0] == "n" and b[0] == "n":
        return True
    return False


def dict_eq(a, b):
    if len(a) != len(b):
        return False
    for k, v in a:
        w = next((p[1] for p in b if p[0] == k), None)
        if w is None and not any(p[0] == k for p in b):
            return False
        if not val_eq(v, w):
            return False
    return True


def rich(op, a, b):
    """namespace_richcompare (3.15.2) over operands: a list of pairs, or None for 'other'."""
    if op in ("==", "!=") and a is not None and b is not None:
        r = dict_eq(a, b)
        return r if op == "==" else (not r)
    return None


def cmp_all(op, a, b):
    r = rich(op, a, b)
    if r is not None:
        return r
    if op == "==":
        return False
    if op == "!=":
        return True
    raise PyErr("TypeError", "~'<' not supported")


def replace(npos, self_, made, kwargs):
    if 0 < npos:
        raise PyErr("TypeError", "__replace__() takes no positional arguments")
    if made[0] == "exc":
        raise PyErr(made[1], made[2])
    r = dict_update(made[1], self_)
    if kwargs is not None:
        r = dict_update(r, kwargs)
    return r


def K(j):
    return (j[0], j[1])


def V(j):
    return tuple(j)


def mirror(c):
    fn = c["fn"]
    try:
        if fn == "namespace.init":
            name = c["name"]
            ns = [(K(k), V(v)) for k, v in c["ns"]]
            conv = ("ok", [(K(k), V(v)) for k, v in c["conv"]["ok"]]) if "ok" in c["conv"] else ("exc", c["conv"]["exc"], c["conv"]["msg"])
            kwds = None if c["kwds"] is None else [(K(k), V(v)) for k, v in c["kwds"]]
            st, err = init(name, ns, c["nargs"], conv, kwds)
            state = [[list(k), list(v)] for k, v in st]
            res = None if err is None else {"exc": err.cls, "msg": err.msg}
            return {"ok": {"state": state, "res": res}}
        if fn == "namespace.repr":
            ns = [(K(k), V(v)) for k, v in c["ns"]]
            return {"ok": repr_ns(c["name"], ns)}
        if fn == "namespace.cmp":
            a = None if c["a"] is None else [(K(k), V(v)) for k, v in c["a"]]
            b = None if c["b"] is None else [(K(k), V(v)) for k, v in c["b"]]
            return {"ok": cmp_all(c["op"], a, b)}
        if fn == "namespace.reduce":
            ns = [(K(k), V(v)) for k, v in c["ns"]]
            return {"ok": [c["name"], [], [[list(k), list(v)] for k, v in ns]]}
        if fn == "namespace.replace":
            ns = [(K(k), V(v)) for k, v in c["ns"]]
            m = c["made"]
            made = ("ok", [(K(k), V(v)) for k, v in m["ok"]]) if "ok" in m else ("exc", m["exc"], m["msg"])
            kwargs = None if c["kwargs"] is None else [(K(k), V(v)) for k, v in c["kwargs"]]
            r = replace(c["npos"], ns, made, kwargs)
            return {"ok": [[list(k), list(v)] for k, v in r]}
    except PyErr as e:
        return {"exc": e.cls, "msg": e.msg}
    raise ValueError(fn)


def agree(py, mi):
    if "ok" in py or "ok" in mi:
        return py == mi
    if py["exc"] != mi.get("exc"):
        return False
    return mi["msg"].startswith("~") or py["msg"] == mi["msg"]


rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
N = int(sys.argv[2]) if len(sys.argv) > 2 else 3000
cases = [nd.gen_case(rng) for _ in range(N)]
bad = collections.Counter(); tot = collections.Counter(); shown = 0
for c in cases:
    py = nd.run_python(c)
    mi = mirror(c)
    tot[c["fn"]] += 1
    if not agree(py, mi):
        bad[c["fn"]] += 1
        if shown < 6:
            shown += 1
            print("MISMATCH", c, "\n  py:", py, "\n  mi:", mi)
for fn in sorted(tot):
    print(f"{fn:18s} {tot[fn] - bad[fn]}/{tot[fn]} agree")
print(f"python {sys.version.split()[0]}: {N - sum(bad.values())}/{N} agree (mirror of the Lean model logic)")
