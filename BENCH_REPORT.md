# BENCH_REPORT: Objects/namespaceobject.c (types.SimpleNamespace), CPython 3.15.2

Branch `bench/ns-sonnet`, created from `origin/claude/lean-proof-pitfalls-skill`.

## Times (`date -u`)
- Start: Sat Dec  5 23:20:50 UTC 2026
- End: Sat Dec  5 23:51:52 UTC 2026

## Result
- `lake build` (3100 jobs) and `lake env lean Audit.lean` pass: 4530 properties, 3844 proven, 592 refuted, 94 open, 0 failing. (The first full build, started before the CoreLibs registry import existed, ended with `PyLean.CoreLibs` failing; the rebuild after my last edit passed.)
- No `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, `implemented_by` or `@[extern]` in the new files (grep). `#print axioms` on all eight theorems shows only `propext`, `Quot.sound` and `Classical.choice`.
- Difftest `python3 difftest/namespace_diff.py --cases 50000 --seed {1,2,3}` against CPython 3.15.2 (built from the python.org tarball): 50000/50000 agree for each seed (cmp, init, new, reduce, replace, repr).

## Rows by status (coverage/methods/Objects__namespaceobject.c.tsv, 10 rows)
- modelled (7): namespace_new, namespace_init, namespace_repr, namespace_richcompare (the `changed-in-3.15:` note is removed: the model mirrors the 3.15.2 body, where only `==` and `!=` compare dicts), namespace_reduce, namespace_replace, _PyNamespace_New
- excluded (3): namespace_dealloc, namespace_traverse, namespace_clear, all `no-behaviour:` by the stated GC/finalization policy
- todo: none

## Registry entries (all proven; no refutations)
| id | pyFns | status |
|---|---|---|
| ns-new-copy | namespace_new, _PyNamespace_New | proven (`NewIsCopy`) |
| ns-init-update | namespace_init | proven (`InitSpec`) |
| ns-init-args | namespace_init | proven (`InitArgs`) |
| ns-repr-format | namespace_repr | proven (`ReprFormat`) |
| ns-repr-reentrancy | namespace_repr | proven (`ReprReentrancy`) |
| ns-richcompare | namespace_richcompare | proven (`CmpSpec`) |
| ns-reduce-roundtrip | namespace_reduce, namespace_new, namespace_init | proven (`ReduceRoundTrip`) |
| ns-replace-spec | namespace_replace | proven (`ReplaceSpec`) |

## Refutations and bug records
None. No `bugs/` file written. The duplicate search against python/cpython could not be run here (`gh` cannot read it), so nothing was triaged upstream.
One observed behaviour, not claimed as a bug: `namespace_init` is not atomic when the keyword dict has a non-str key. The positional dict is already stored when `TypeError("keywords must be strings")` is raised (`ns.__init__` called through `PyObject_Call` with ctypes gives `namespace(old=1, a=1)`). From pure Python the keyword dict cannot hold a non-str key, so it needs the C API. `InitSpec` states it and the difftest checks it.

## Files
`lean/PyLean/CoreLibs/Namespace.lean` (registry) and `Namespace/{Dict,Model,PropsInit,PropsRepr,PropsMisc,Diff}.lean`; `difftest/namespace_diff.py`; one import and one dispatcher line each in `CoreLibs.lean` and `CoreLibs/Diff.lean`; the tsv rows; eight lines appended to `coverage/registry.tsv`, copied from `Report.lean` (the regenerated file also differed in two other modules' entries, which I left alone).

## Open items and limits
- Nothing left `.open`.
- Scope limits (stated in `Model.lean`): dict keys compared by `DecidableEq` (key classes with Python `__eq__`/`__hash__` out of scope, so `PyDict_Update` from a dict cannot fail); a subclass overriding `__repr__`/`__eq__`/`__init__` only through the explicit callbacks `Pos.other` and `CtorOut`; `dict(arg)` is abstract (the difftest feeds the real result of `dict(arg)` into the model); `dict_equal` is modelled without mutation of the dict during value comparison; recursion limit and MemoryError are not outcomes.
- `ReprFormat` is proven for dicts of atoms with side-effect-free reprs. Mutation during repr (a value's repr deleting or adding keys), raising reprs, nested and cyclic namespaces are covered by `ReprReentrancy` (stack discipline, self-reference, first-item failure) and by the difftest, not by a general format theorem.
- `namespace_new` has no branch the model can show beyond the empty dict (allocation failure is out of scope); it is covered through `ns-new-copy` and `ns-reduce-roundtrip`.

## Decisions
- Used `Dict V` as an ordered association list with a `Nodup` invariant instead of a heap of dict objects. Object identity (for example `__reduce__` returning the same dict object) is therefore not claimed; the round trip is stated on contents and order.
- `Pos.other call` models `dict(arg)` as a function from the current namespace dict to the new dict and outcome, so re-entrancy and failure are expressible.
- The repr model has a heap of namespaces, atoms with arbitrary fallible reprs that can mutate the heap, and an explicit `Py_ReprEnter`/`Py_ReprLeave` stack.
- The permission to run `lake` locally was initially denied by the auto-mode classifier; I asked and continued after the user answered "1".
- Edited the two shared files only for the one import and one dispatcher line the task requires, plus the registry tsv lines.
- Elan, CPython 3.15.2 and the 50k difftests all ran locally.

## Session cost

```
claude-sonnet-5-5: {'messages': 59, 'input': 119, 'output': 120616, 'cache_read': 10654177, 'cache_write_1h': 248276, 'cache_write_5m': 0}  cost=$3.26
TOTAL_PRICED_USD=3.26
```
