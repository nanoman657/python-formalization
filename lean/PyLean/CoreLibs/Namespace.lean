import PyLean.Registry
import PyLean.CoreLibs.Namespace.Diff
import PyLean.CoreLibs.Namespace.Props
import PyLean.CoreLibs.Namespace.ReprTerm
import PyLean.CoreLibs.Namespace.InitKw

/-! Registry for the `Namespace` area of CoreLibs: Objects/namespaceobject.c
(`types.SimpleNamespace`), CPython 3.15.2.

Scope limits (see `Namespace/Model.lean`): dict keys are exact `str`/`int`; values are exact ints,
namespaces, or opaque objects whose `__repr__`/`__eq__` are oracles; subclasses do not override
`__repr__`/`__eq__`. Excluded rows: `namespace_dealloc`, `namespace_traverse`, `namespace_clear`
(GC traversal and reference dropping, `no-behaviour:` by policy). -/

namespace PyLean.CoreLibs.Namespace

open PyLean.Registry

def entries : List Entry := [
  { id := "namespace-init-arg-forms", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "For every namespace (exact or subclass, already populated or not), every dict d with distinct keys and every keyword dict: ns.__init__(d, **kw) has the same outcome as ns.__init__(iter(d.items()), **kw) (the PyDict_CheckExact fast path agrees with the dict(arg) path); ns.__init__(d) equals ns.__init__(**d) when d's keys are all str; and a non-str key raises TypeError('keywords must be strings') whatever kw is."
    source := "method vs equivalent method; docs: SimpleNamespace(mapping_or_iterable=(), /, **kwargs) initialises like dict()"
    status := .proven, prop := ``InitArgForms, thm := some ``initArgForms_proven
    notes := "Difftest namespace.init / namespace.construct: exact dicts with int keys, generators of pairs, wrong-length tuples, non-sequence items, generators that raise or set attributes on the namespace mid-iteration, non-iterables, two positional arguments, subclasses." },
  { id := "namespace-init-like-dict", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "For every namespace (exact or subclass, already populated or not), every dict d with distinct str keys and every str-keyed kwargs dict: ns.__init__(d, **kw) leaves exactly the namespace that ns.__init__(**dict(d, **kw)) leaves, entries in the same order, keyword values overriding the mapping's in place."
    source := "docs (Doc/library/types.rst): SimpleNamespace may be initialized in the same way as dict; all such keys must be strings"
    status := .proven, prop := ``InitLikeDict, thm := some ``initLikeDict_proven
    notes := "Proof goes through associativity of PyDict_Update on insertion-ordered dicts (dictUpdate_assoc)." },
  { id := "namespace-copy-roundtrip", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_reduce", "namespace_new"]
    statement := "For every well-formed namespace whose type has the default constructor: __reduce__() is (type(ns), (), ns.__dict__) with the namespace's own dict object, and copy.copy(ns) (reduce, then cls() through namespace_new and namespace_init, then __dict__.update(state)) is a fresh namespace of the same type with the same entries in the same order, every existing object unchanged."
    source := "round-trip: Lib/copy.py _reconstruct over namespace_reduce"
    status := .proven, prop := ``CopyRoundTrip, thm := some ``copyRoundTrip_proven
    notes := "Difftest namespace.copy checks r[0] is type(ns), len(r[1]) == 0, r[2] is ns.__dict__, and the copy's entries, with nested and self-referencing namespaces and non-str keys." },
  { id := "namespace-richcompare", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_richcompare"]
    statement := "For every heap, every oracle for other objects' __eq__ (which may raise) and fuel >= 0: <, <=, >, >= return NotImplemented for every operand; == and != with a non-namespace return NotImplemented; ns != other is exactly the negation of ns == other, with the same exceptions; and ns == ns is True (ns != ns False) for every namespace with distinct dict keys, whatever its values' __eq__ does, because PyObject_RichCompareBool checks identity first."
    source := "invariant (== reflexive on identical objects, != is not ==); 3.15 change: only Py_EQ/Py_NE compare dicts"
    status := .proven, prop := ``RichcompareProps, thm := some ``richcompareProps_proven
    notes := "Mirrors the 3.15.2 body (Objects/namespaceobject.c:195-207). Difftest namespace.cmp calls SimpleNamespace.__op__(a, b) for all six ops, with nested namespaces, ints, and objects whose __eq__ returns True/False or raises; dict_equal is modelled for values that do not mutate the dicts." },
  { id := "namespace-replace-twin", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_replace"]
    statement := "For every namespace whose type has the default constructor and every str-keyed kwargs dict, ns.__replace__(**kw) equals copy.copy(ns) followed by __init__(**kw) on the copy (same heap, same result object); any positional argument raises TypeError('__replace__() takes no positional arguments') before the type is called; a type whose call returns a non-namespace raises the TypeError 'expect types.SimpleNamespace type, but T() returned 'X' object'."
    source := "twin: two routes to a changed copy (copy.replace documentation)"
    status := .proven, prop := ``ReplaceProps, thm := some ``replaceProps_proven
    notes := "Difftest namespace.replace also covers subclasses whose __init__ sets attributes (prefilled result), whose __new__ returns an int, and whose __init__ needs an argument." },
  { id := "namespace-pynew-twin", pyFile := "Objects/namespaceobject.c"
    pyFns := ["_PyNamespace_New", "namespace_new"]
    statement := "_PyNamespace_New(kwds) gives the same heap and object as SimpleNamespace(**kwds) when kwds is NULL or all its keys are str; with a non-str key it succeeds (no validation) where SimpleNamespace(**kwds) raises TypeError('keywords must be strings')."
    source := "twin: C-API constructor vs type call"
    status := .proven, prop := ``PyNamespaceNewTwin, thm := some ``pyNamespaceNewTwin_proven
    notes := "Not reachable from Python with arbitrary input (callers: sys.implementation, time.get_clock_info), so the difftest does not exercise it directly; it shares namespace_new and PyDict_Update with the tested paths." },
  { id := "namespace-repr-self-cycle", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "For every heap, oracle and fuel >= 2, a namespace whose dict is any run of entries with empty-str or int keys followed by one entry k -> itself (k a non-empty str) has repr name(k=name(...)), where name is 'namespace' for the exact type and the subclass __name__ otherwise: the hidden keys are skipped and the Py_ReprEnter guard stops the recursion."
    source := "invariant: recursion guard; key filter at line 125"
    status := .proven, prop := ``ReprSelfCycle, thm := some ``reprSelfCycle_proven },
  { id := "namespace-repr-terminates", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "repr(ns) never runs away: for every well-formed heap of namespaces (cycles allowed) and every oracle for other objects' __repr__ that may raise or mutate namespaces but creates none and keeps references valid, the model with fuel len(heap)+1 never exhausts its fuel, so namespace_repr's recursion depth is bounded by the number of distinct namespaces."
    source := "invariant: no hang (Py_ReprEnter, lines 104-107)"
    status := .proven, prop := ``ReprTerminates, thm := some ``reprTerminates_proven
    notes := "Difftest namespace.repr: cyclic heaps, subclasses, empty and non-str keys, value reprs that raise, and value reprs that delete or set keys of namespaces being printed (the loop re-looks up each key, line 128)." }
]

end PyLean.CoreLibs.Namespace
