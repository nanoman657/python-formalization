import PyLean.Registry
import PyLean.CoreLibs.Namespace.Diff
import PyLean.CoreLibs.Namespace.Props
import PyLean.CoreLibs.Namespace.ReprProps

/-! Registry for the `Namespace` area of CoreLibs: `Objects/namespaceobject.c`
(`types.SimpleNamespace`), CPython 3.15.2. Rows `namespace_dealloc`, `namespace_traverse` and
`namespace_clear` are excluded in `coverage/methods/Objects__namespaceobject.c.tsv`. -/

namespace PyLean.CoreLibs.Namespace

open PyLean.Registry

def entries : List Entry := [
  { id := "namespace-init-semantics", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init", "namespace_new"]
    statement := "SimpleNamespace.__init__(*pos, **kw) on any starting dict: two or more positional arguments are a TypeError naming _PyType_Name of the class (cut at 200 bytes) and leave the dict alone; with no positional argument, keywords with a non-str key are a TypeError that leaves the dict alone, else every key reads the last keyword value, else the old value; with one positional argument, an error of dict(arg) is passed on, a non-str key of dict(arg) is the TypeError 'keywords must be strings' and leaves the dict alone, bad keywords after that give the same TypeError but keep the positional entries already merged, and with both fine the dict is the old one updated by dict(arg), then by the keywords."
    source := "Objects/namespaceobject.c:47-79, Python/getargs.c:1639-1651,2836-2870,2898-2917, Objects/dictobject.c:1798-1810,4060-4125"
    status := .proven
    prop := ``NsInit, thm := some ``nsInit_proven
    notes := "Generic over the value type. Difftest corelibs area namespace, fn init and construct: starting dicts, exact and subclass types (a dotted tp_name and a 210-byte name included), positional arguments that are exact dicts, other mappings, iterables of pairs, items of the wrong length or not sequences, iterators that raise, non-iterables, int and str keys, keywords with int keys together with a positional dict (partial update), duplicates in the positional argument and in the keywords. Scope: str subclasses as keys, dict(arg) of a mapping whose keys() or __getitem__ raises and Py_EnterRecursiveCall are not modelled; exact dicts and other mappings give the same dict because nothing mutates it in between." },
  { id := "namespace-construct-order", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_new", "namespace_init", "_PyNamespace_New"]
    statement := "SimpleNamespace(**kw) with str keys, and SimpleNamespace(d) with a str-keyed dict d, produce a namespace whose __dict__ has the entries of kw, or d, in the same order (namespace_new ignores its arguments and starts from an empty dict); _PyNamespace_New(kw) keeps kw in order whatever the key types, where SimpleNamespace(**kw) refuses a kw with a non-str key."
    source := "Objects/namespaceobject.c:28-43,47-79,322-336"
    status := .proven
    prop := ``NsConstruct, thm := some ``nsConstruct_proven
    notes := "Difftest as for namespace-init-semantics, fn new (SimpleNamespace.__new__ with arguments leaves an empty dict) and construct. _PyNamespace_New is not reachable from Python (it is an internal C function used for sys.implementation), so its non-validation is a theorem about the model only; no difftest case runs it." },
  { id := "namespace-repr-pure", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "When every value of a namespace prints as plain text and it is not already being printed, repr is name(key=repr, ...) over the entries with a non-empty str key, in insertion order, where name is 'namespace' for the exact type and tp_name for a subclass; non-str keys and the empty key are skipped; the heap and the Py_ReprEnter list are as before."
    source := "Objects/namespaceobject.c:93-174"
    status := .proven
    prop := ``NsReprPure, thm := some ``nsReprPure_proven
    notes := "Difftest corelibs area namespace, fn repr over random heaps (empty and non-str keys included, subclass names with dots). Atom values only; the other value kinds are in the entries below." },
  { id := "namespace-repr-guard", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "A namespace that is already on the Py_ReprEnter list prints as name(...) and nothing else happens (the heap is untouched), for every heap and fuel."
    source := "Objects/namespaceobject.c:93-110 (Py_ReprEnter returning > 0)"
    status := .proven
    prop := ``NsReprGuard, thm := some ``nsReprGuard_proven
    notes := "Reached in the difftest by repr cases whose namespaces hold each other or themselves (the nested call meets the guard)." },
  { id := "namespace-repr-self", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "A namespace holding itself under a non-empty str key prints name(key=name(...)): the nested call goes through the value's repr and meets the guard."
    source := "Objects/namespaceobject.c:93-174"
    status := .proven
    prop := ``NsReprSelf, thm := some ``nsReprSelf_proven
    notes := "Difftest: fn repr with ns values, including cycles of two and three namespaces." },
  { id := "namespace-repr-leave", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "Whatever the heap, the values (printing, raising, mutating or nested namespaces) and the fuel, the Py_ReprEnter list after namespace_repr is the list before it: Py_ReprLeave runs on the success path, on the error path of a raising __repr__, and on the guard path."
    source := "Objects/namespaceobject.c:93-174 (the error: label); invariant: a re-entrancy guard is released on every path"
    status := .proven
    prop := ``NsReprLeave, thm := some ``nsReprLeave_proven
    notes := "Difftest: every repr case calls repr twice; the second call would print name(...) if the first leaked the guard." },
  { id := "namespace-repr-snapshot", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "repr takes a snapshot of the keys and looks each one up again before printing it: when a value's __repr__ deletes the next key the entry is skipped, when it stores a new key the key is not printed (and is in the dict afterwards), when it replaces the next value the new value is printed."
    source := "Objects/namespaceobject.c:119-148 (PyDict_Keys, then PyDict_GetItemRef)"
    status := .proven
    prop := ``NsReprSnapshot, thm := some ``nsReprSnapshot_proven
    notes := "Difftest: hook values whose __repr__ pops, adds or overwrites keys of namespaces of the heap, themselves included." },
  { id := "namespace-repr-raise", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "If the value of the first printed entry raises in __repr__, repr raises that exception, no later value's __repr__ runs (the heap is unchanged), and the Py_ReprEnter list is restored."
    source := "Objects/namespaceobject.c:121-148"
    status := .proven
    prop := ``NsReprRaise, thm := some ``nsReprRaise_proven
    notes := "Difftest: boom values in random positions, with hooks after them." },
  { id := "namespace-eq", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_richcompare"]
    statement := "For any value comparison (identity first, then ==, either may raise): <, <=, >, >= and any operand that is not a namespace give NotImplemented; != is == negated, an exception staying the same; == is True exactly when the lengths agree and every entry of the left dict is found in the right with an equal value; the first entry of the left dict decides before the rest is looked at; and a namespace equals itself and never raises."
    source := "Objects/namespaceobject.c:196-207, Objects/dictobject.c:4622-4712"
    status := .proven
    prop := ``NsEq, thm := some ``nsEq_proven
    notes := "changed-in-3.15 row: mirrors the 3.15.2 body (Py_EQ/Py_NE check first, then the two type checks). Difftest corelibs area namespace, fn eq: all six operators, non-namespace operands, subclass instances on either side, key order differing, non-reflexive values (never equal), raising values reached or not reached, nested namespaces." },
  { id := "namespace-reduce-roundtrip", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_reduce"]
    statement := "__reduce__ returns (type(ns), (), ns.__dict__) and rebuilding from it the way copy and pickle do (call the class with no arguments, update __dict__ from the state) gives a namespace with the same entries in the same order, for every class and every dict, non-str keys included."
    source := "Objects/namespaceobject.c:213-224; Lib/copy.py _reconstruct; Lib/pickle.py load_build"
    status := .proven
    prop := ``NsReduce, thm := some ``nsReduce_proven
    notes := "Difftest corelibs area namespace, fn reduce. That the state is the live dict (not a copy) is not stated: the model has no identity." },
  { id := "namespace-replace", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_replace"]
    statement := "__replace__: a positional argument is a TypeError; a constructor that raises raises the same exception; one that returns a non-namespace is a TypeError naming the class of self and the type returned; otherwise the new dict reads, for every key, the keyword value, else the value in self, else the value the constructor left; for an exact namespace without keywords the copy has self's entries in self's order."
    source := "Objects/namespaceobject.c:228-259"
    status := .proven
    prop := ``NsReplace, thm := some ``nsReplace_proven
    notes := "Difftest corelibs area namespace, fn replace: subclasses whose constructor sets defaults, returns another object or raises; keywords with int keys (no validation here)." }
]

end PyLean.CoreLibs.Namespace
