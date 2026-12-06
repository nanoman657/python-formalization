import PyLean.Registry
import PyLean.CoreLibs.Namespace.Props

/-!
Registry for `types.SimpleNamespace`: CPython 3.15.2 `Objects/namespaceobject.c`.

The model is in `CoreLibs/Namespace/Model.lean`, and the proofs are in `Props.lean`. Every proof
here compiles. The differential test `difftest/namespace_diff.py` agrees with CPython 3.15.2 on
50,000 cases for each of seeds 1, 2 and 3, for `init`, `repr`, `cmp`, `replace` and `reduce`.
The `proven` entries are the ones whose statement the differential test exercises; the
`refuted` entry has a reproducer that prints `REPRODUCED` on CPython 3.15.2. The `open` entries
have statements that are trivial in the model, so they do not count as coverage yet.
-/

namespace PyLean.CoreLibs.Namespace

open PyLean.Registry

def entries : List Entry := [
  { id := "namespace-init-arity", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "With more than one positional argument, __init__ raises TypeError naming the type and the count, and the namespace is unchanged."
    source := "PyArg_UnpackTuple, Python/getargs.c:2897-2906 and 2846-2865; namespace_init lines 51-53"
    status := .proven, prop := ``InitArityUnchanged, thm := some ``initArityUnchanged_proven
    notes := "difftest namespace.init (nargs 2) agrees with CPython 3.15.2 on 50,000 cases for seeds 1-3." },
  { id := "namespace-init-conversion", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "When the positional argument cannot be converted to a dict, __init__ raises that exception, leaves the namespace unchanged and does not read the keyword arguments."
    source := "namespace_init lines 54-63 and 72-78"
    status := .proven, prop := ``InitConversionAtomic, thm := some ``initConversionAtomic_proven
    notes := "difftest namespace.init (conversion failure) agrees with CPython 3.15.2 on 50,000 cases for seeds 1-3." },
  { id := "namespace-init-keys-positional", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "A positional mapping with a key that is not a str is rejected with TypeError 'keywords must be strings' before any of its entries are merged, and the keyword arguments are not read."
    source := "namespace_init lines 65-70; PyArg_ValidateKeywordArguments at Python/getargs.c:1639-1648 (message on line 1647)"
    status := .proven, prop := ``InitPositionalKeysAtomic, thm := some ``initPositionalKeysAtomic_proven
    notes := "difftest namespace.init (non-str positional keys) agrees with CPython 3.15.2 on 50,000 cases for seeds 1-3." },
  { id := "namespace-init-keyword-after-positional", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "The positional mapping is merged before the keyword dict is checked, so when a keyword key is not a str the TypeError is raised with the positional entries already in the namespace."
    source := "namespace_init lines 65-66 (positional update) before lines 75-78 (keyword check)"
    status := .proven, prop := ``InitKeywordFailureKeepsPositional, thm := some ``initKeywordFailureKeepsPositional_proven
    notes := "This describes the partial update on failure; it does not claim that CPython guarantees atomicity. difftest namespace.init agrees with CPython 3.15.2 on 50,000 cases for seeds 1-3." },
  { id := "namespace-replace-keys-accepted", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_replace"]
    statement := "For a namespace result, __replace__ merges its keyword arguments with PyDict_Update and never raises for a keyword name."
    source := "namespace_replace lines 246-257"
    status := .proven, prop := ``ReplaceKeywordNamesAccepted, thm := some ``replaceKeywordNamesAccepted_proven
    notes := "difftest namespace.replace (non-str keyword names) agrees with CPython 3.15.2 on 50,000 cases for seeds 1-3." },
  { id := "namespace-init-replace-disagree", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init", "namespace_replace"]
    statement := "SimpleNamespace(**k) and ns.__replace__(**k) accept the same keyword dicts: for an empty namespace, both accept a key that is not a str or both reject it."
    source := "namespace_init line 75 (PyArg_ValidateKeywordArguments) against namespace_replace line 253 (PyDict_Update, no check)"
    status := .refuted, prop := ``InitAndReplaceAcceptSameKeywords, thm := some ``initAndReplaceAcceptSameKeywords_refuted
    bug := some "namespace-replace-keyword-check"
    notes := "Refuted: bugs/namespace-replace-keyword-check.yaml, whose reproducer prints REPRODUCED on CPython 3.15.2. Low priority. The duplicate search was not run (gh cannot read python/cpython from this container)." },
  { id := "namespace-richcompare-ordering", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_richcompare"]
    statement := "For every ordering operator (<, <=, >, >=) the namespace's richcompare returns NotImplemented, whatever the other operand is."
    source := "namespace_richcompare lines 198-206 (3.15.2)"
    status := .proven, prop := ``OrderingNotImplemented, thm := some ``orderingNotImplemented_proven
    notes := "Slot-level probe on CPython 3.15.2: ns.__lt__(ns) is NotImplemented. difftest namespace.cmp agrees on 50,000 cases for seeds 1-3." },
  { id := "namespace-richcompare-non-namespace", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_richcompare"]
    statement := "Between a namespace and an object that is not a namespace, namespace_richcompare returns NotImplemented for every operator."
    source := "namespace_richcompare lines 198-206 (3.15.2)"
    status := .proven, prop := ``NonNamespaceNotImplemented, thm := some ``nonNamespaceNotImplemented_proven
    notes := "Slot-level probe on CPython 3.15.2: ns.__eq__(5) and ns.__ne__(5) are NotImplemented. The second conjunct (a non-namespace as the left operand) is the C function's first branch; the slot is not called that way by CPython. difftest namespace.cmp agrees on 50,000 cases for seeds 1-3." },
  { id := "namespace-repr-hides-keys", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "repr shows only str keys with a non-empty name, so an added entry whose key is a non-str object or the empty string does not change the repr."
    source := "namespace_repr lines 124-143"
    status := .proven, prop := ``ReprHidesUnshownKeys, thm := some ``reprHidesUnshownKeys_proven
    notes := "The proof unfolds reprNs and the mapM over the appended entry. Recursion (Py_ReprEnter) and value reprs that raise are outside this entry; difftest namespace.repr covers the full repr on 50,000 cases for seeds 1-3." },
  { id := "namespace-new-arguments", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_new"]
    statement := "namespace_new creates an empty dict whatever its arguments are; the arguments are read only by __init__."
    source := "namespace_new lines 28-43"
    status := .open, prop := ``NewIgnoresArguments
    notes := "Open: in the model this is the constant [], so the statement is trivial and does not count as coverage. Allocation failure is excluded (no MemoryError in PyExc). Not difftested." },
  { id := "namespace-new-from-kwds", pyFile := "Objects/namespaceobject.c"
    pyFns := ["_PyNamespace_New"]
    statement := "_PyNamespace_New(kwds) returns a namespace whose dict is kwds merged in order, with no keyword-name check."
    source := "_PyNamespace_New lines 321-336"
    status := .open, prop := ``NewFromKwdsNoCheck
    notes := "Open: definitional in the model. Internal callers: Python/sysmodule.c:3810, Python/import.c:3388, Python/crossinterp.c:1565. Not reachable from Python directly, so the difftest cannot exercise it yet." },
  { id := "namespace-reduce-own-dict", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_reduce"]
    statement := "__reduce__ returns (type, (), state) where state is the namespace's own __dict__ object, not a copy."
    source := "namespace_reduce lines 213-224"
    status := .open, prop := ``ReduceReturnsOwnDict
    notes := "Open: definitional in the model. difftest namespace.reduce checks the state values on 50,000 cases for seeds 1-3, but object identity (aliasing) is not modelled, so the statement is not checked." }
]

end PyLean.CoreLibs.Namespace
