import PyLean.Registry
import PyLean.CoreLibs.Namespace.Diff
import PyLean.CoreLibs.Namespace.PropsInit
import PyLean.CoreLibs.Namespace.PropsRepr
import PyLean.CoreLibs.Namespace.PropsMisc

/-! Registry for the `Namespace` area of CoreLibs: Objects/namespaceobject.c, CPython 3.15.2
(`types.SimpleNamespace`). `namespace_dealloc`, `namespace_traverse` and `namespace_clear` are
`excluded` in `coverage/methods/Objects__namespaceobject.c.tsv`. -/

namespace PyLean.CoreLibs.Namespace

open PyLean.Registry

def entries : List Entry := [
  { id := "ns-new-copy", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_new", "_PyNamespace_New"]
    statement := "_PyNamespace_New(kwds) starts from namespace_new's empty dict and PyDict_Update's it: for any duplicate-free kwds the dict has kwds's items in order, and NULL gives the empty dict."
    source := "invariant: C-level constructor equals dict(kwds); namespaceobject.c:28-43, 322-336", status := .proven
    prop := ``NewIsCopy, thm := some ``newIsCopy_proven },
  { id := "ns-init-update", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "With no positional argument or an exact dict, __init__ updates in place and never resets: str-keyed arguments succeed, old keys keep their positions, a name maps to the keyword value, else the positional value, else the old value. A non-str key in the positional dict raises TypeError before anything is stored; a non-str key in the keyword dict raises it after the positional dict was already stored."
    source := "SimpleNamespace(mapping_or_iterable, /, **kwargs) signature (namespaceobject.c:273); invariant: validation order", status := .proven
    prop := ``InitSpec, thm := some ``initSpec_proven },
  { id := "ns-init-args", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "Two or more positional arguments raise TypeError '<type> expected at most 1 argument, got n' and leave the dict alone. A positional argument that is not an exact dict is run through dict(arg) against the current dict: a raise propagates without looking at the keywords and keeps what dict(arg) left; success continues as for an exact dict."
    source := "namespaceobject.c:51-71; re-entrancy of dict(arg)", status := .proven
    prop := ``InitArgs, thm := some ``initArgs_proven },
  { id := "ns-repr-format", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "For a namespace not being printed whose dict holds atoms with side-effect-free reprs, repr is <name>(k=v, ...): name is 'namespace' for the exact type else tp_name; the items are the non-empty str keys in dict order; other keys are skipped; the stack of namespaces being printed is unchanged."
    source := "namespaceobject.c:93-174; types.SimpleNamespace docs (repr shows the attributes)", status := .proven
    prop := ``ReprFormat, thm := some ``reprFormat_proven },
  { id := "ns-repr-reentrancy", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "A namespace already being printed prints as <name>(...) without running any value's repr; the printing stack is the same after repr returns or raises, at every depth; if the first item's value raises, repr raises that exception at once and the heap is as the failing repr left it."
    source := "invariant: Py_ReprEnter/Py_ReprLeave pairing on every path; namespaceobject.c:104-107, 166-171", status := .proven
    prop := ``ReprReentrancy, thm := some ``reprReentrancy_proven },
  { id := "ns-richcompare", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_richcompare"]
    statement := "Only == and != between two SimpleNamespace instances compare dicts; every other operator or operand gives NotImplemented with no value comparison and no exception; != negates == with the same exceptions; ns == ns is True and ns != ns False whatever the values' __eq__ (identity shortcut)."
    source := "namespaceobject.c:196-207 (3.15.2 body); dict_equal dictobject.c:4622-4681", status := .proven
    prop := ``CmpSpec, thm := some ``cmpSpec_proven },
  { id := "ns-reduce-roundtrip", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_reduce", "namespace_new", "namespace_init"]
    statement := "__reduce__ returns (type, (), __dict__); rebuilding as copy._reconstruct and pickle.load_build do (type() then __dict__[k] = v) gives a namespace with the same items in the same order, for any keys and values."
    source := "pickle/copy protocol: reduce then reconstruct is the identity; Lib/copy.py:242-266, Lib/pickle.py:1854-1876", status := .proven
    prop := ``ReduceRoundTrip, thm := some ``reduceRoundTrip_proven },
  { id := "ns-replace-spec", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_replace"]
    statement := "__replace__: a positional argument raises TypeError before type(self)() runs; its exception propagates; a non-namespace result raises the 'expect ... returned ...' TypeError; otherwise each name maps to the change, else the old value, else the constructor's default, no key of the constructor's dict moves, and with an empty constructor dict and no changes the result is self.__dict__."
    source := "namespaceobject.c:228-259; copy.replace protocol (docs: Return a copy of the namespace object with new values for the specified attributes)", status := .proven
    prop := ``ReplaceSpec, thm := some ``replaceSpec_proven }
]

end PyLean.CoreLibs.Namespace
