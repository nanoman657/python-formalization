import PyLean.Registry
import PyLean.CoreLibs.Namespace.Props

/-!
Registry for `types.SimpleNamespace`: CPython 3.15.2 `Objects/namespaceobject.c`.

Every entry is `open`. The model and proofs are in `CoreLibs/Namespace/`, but no entry is
`proven` yet: AGENTS.md requires the differential test against CPython 3.15.2 to agree before a
property is stated, and no 3.15.2 interpreter could be built in the session that wrote these
files. This file is not yet imported from `PyLean/CoreLibs.lean` (see `BENCH_REPORT.md`).
-/

namespace PyLean.CoreLibs.Namespace

open PyLean.Registry

def entries : List Entry := [
  { id := "namespace-init-arity", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "With more than one positional argument, __init__ raises TypeError naming the type and the count, and the namespace is unchanged."
    source := "PyArg_UnpackTuple, Python/getargs.c:2897-2906 and 2846-2865; namespace_init lines 51-53"
    status := .open, prop := ``InitArityUnchanged
    notes := "Model theorem initArityUnchanged_proven in Namespace/Props.lean, not compiled in this session. Waiting on the 3.15.2 difftest." },
  { id := "namespace-init-conversion", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "When the positional argument cannot be converted to a dict, __init__ raises that exception, leaves the namespace unchanged and does not read the keyword arguments."
    source := "namespace_init lines 54-63 and 72-78"
    status := .open, prop := ``InitConversionAtomic
    notes := "Model theorem initConversionAtomic_proven, not compiled. Waiting on the 3.15.2 difftest." },
  { id := "namespace-init-keys-positional", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "A positional mapping with a key that is not a str is rejected with TypeError 'keywords must be strings' before any of its entries are merged, and the keyword arguments are not read."
    source := "namespace_init lines 65-70; PyArg_ValidateKeywordArguments at Python/getargs.c:1639-1648 (message on line 1647)"
    status := .open, prop := ``InitPositionalKeysAtomic
    notes := "Model theorem initPositionalKeysAtomic_proven, not compiled. The message text is taken from getargs.c; not yet checked on 3.15.2." },
  { id := "namespace-init-keyword-after-positional", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init"]
    statement := "The positional mapping is merged before the keyword dict is checked, so when a keyword key is not a str the TypeError is raised with the positional entries already in the namespace."
    source := "namespace_init lines 65-66 (positional update) before lines 75-78 (keyword check)"
    status := .open, prop := ``InitKeywordFailureKeepsPositional
    notes := "Model theorem initKeywordFailureKeepsPositional_proven, not compiled. This describes a partial update on failure; it is not a claim that CPython guarantees atomicity. Waiting on the 3.15.2 difftest." },
  { id := "namespace-replace-keys-accepted", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_replace"]
    statement := "For a namespace result, __replace__ merges its keyword arguments with PyDict_Update and never raises for a keyword name."
    source := "namespace_replace lines 246-257"
    status := .open, prop := ``ReplaceKeywordNamesAccepted
    notes := "Model theorem replaceKeywordNamesAccepted_proven, not compiled. Waiting on the 3.15.2 difftest." },
  { id := "namespace-init-replace-disagree", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_init", "namespace_replace"]
    statement := "SimpleNamespace(**k) and ns.__replace__(**k) accept the same keyword dicts: for an empty namespace, both accept a key that is not a str or both reject it."
    source := "namespace_init line 75 (PyArg_ValidateKeywordArguments) against namespace_replace line 253 (PyDict_Update, no check)"
    status := .open, prop := ``InitAndReplaceAcceptSameKeywords
    notes := "CANDIDATE DEFECT, unverified. The model refutes it (initAndReplaceAcceptSameKeywords_refuted, not compiled). No bugs/*.yaml written: the reproducer must print REPRODUCED on CPython 3.15.2, and no 3.15.2 interpreter could be run. The upstream duplicate search could not be run from this container (gh cannot read python/cpython)." },
  { id := "namespace-richcompare-ordering", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_richcompare"]
    statement := "For every ordering operator (<, <=, >, >=) the namespace's richcompare returns NotImplemented, whatever the other operand is."
    source := "namespace_richcompare lines 198-206 (3.15.2)"
    status := .open, prop := ``OrderingNotImplemented
    notes := "Model theorem orderingNotImplemented_proven, not compiled. The 3.15.2 body differs from 3.14.7 (the repin entry); difftest on 3.15.2 pending." },
  { id := "namespace-richcompare-non-namespace", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_richcompare"]
    statement := "Between a namespace and an object that is not a namespace, namespace_richcompare returns NotImplemented for every operator."
    source := "namespace_richcompare lines 198-206 (3.15.2)"
    status := .open, prop := ``NonNamespaceNotImplemented
    notes := "Model theorem nonNamespaceNotImplemented_proven, not compiled. Waiting on the 3.15.2 difftest." },
  { id := "namespace-repr-hides-keys", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_repr"]
    statement := "repr shows only str keys with a non-empty name, so an added entry whose key is a non-str object or the empty string does not change the repr."
    source := "namespace_repr lines 124-143"
    status := .open, prop := ``ReprHidesUnshownKeys
    notes := "Statement only; no proof yet. The recursion guard (Py_ReprEnter) and the value repr callback are not modelled beyond a Py-valued function. Waiting on the 3.15.2 difftest." },
  { id := "namespace-new-arguments", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_new"]
    statement := "namespace_new creates an empty dict whatever its arguments are; the arguments are read only by __init__."
    source := "namespace_new lines 28-43"
    status := .open, prop := ``NewIgnoresArguments
    notes := "Definitional in the model, so the statement is close to trivial. Allocation failure is excluded (no MemoryError in PyExc). Not difftested." },
  { id := "namespace-new-from-kwds", pyFile := "Objects/namespaceobject.c"
    pyFns := ["_PyNamespace_New"]
    statement := "_PyNamespace_New(kwds) returns a namespace whose dict is kwds merged in order, with no keyword-name check."
    source := "_PyNamespace_New lines 321-336"
    status := .open, prop := ``NewFromKwdsNoCheck
    notes := "Definitional in the model. Internal callers: Python/sysmodule.c:3810, Python/import.c:3388, Python/crossinterp.c:1565, among others. Not reachable from Python directly, so the difftest can only cover it through the public constructors." },
  { id := "namespace-reduce-own-dict", pyFile := "Objects/namespaceobject.c"
    pyFns := ["namespace_reduce"]
    statement := "__reduce__ returns (type, (), state) where state is the namespace's own __dict__ object, not a copy."
    source := "namespace_reduce lines 213-224"
    status := .open, prop := ``ReduceReturnsOwnDict
    notes := "Definitional in the model: object identity is not modelled. Only the value of the state is checked by a difftest; aliasing is not." }
]

end PyLean.CoreLibs.Namespace
