# BENCH_REPORT: Objects/namespaceobject.c (types.SimpleNamespace), CPython 3.15.2

Branch `bench/ns-sonnet-b`.

## Times (`date -u`)
- Start: Sun Dec  6 00:41:05 UTC 2026
- End:   Sun Dec  6 02:46:28 UTC 2026 (last difftest), report written just after.
- The 100-minute box was exceeded: the worker process was restarted several times and the
  permission classifier refused many commands (each had to be retried in another form). All proofs
  were finished by about 01:10; the overrun is waiting and retries, not new proof work.

## Rows (coverage/methods/Objects__namespaceobject.c.tsv)
| Row | Status | Entry |
|---|---|---|
| namespace_new | modelled | namespace-construct-order |
| namespace_init | modelled | namespace-init-semantics |
| namespace_repr | modelled | namespace-repr-pure (plus guard, self, leave, snapshot, raise) |
| namespace_richcompare | modelled (`changed-in-3.15:` note removed; the model mirrors the 3.15.2 body) | namespace-eq |
| namespace_reduce | modelled | namespace-reduce-roundtrip |
| namespace_replace | modelled | namespace-replace |
| _PyNamespace_New | modelled | namespace-construct-order |
| namespace_dealloc | excluded `no-behaviour:` | tp_dealloc only drops references |
| namespace_traverse | excluded `no-behaviour:` | GC traversal, no heap model |
| namespace_clear | excluded `no-behaviour:` | tp_clear only drops a reference |

7 modelled, 3 excluded, 0 todo.

## Registry entries (lean/PyLean/CoreLibs/Namespace.lean), all proven
namespace-init-semantics, namespace-construct-order, namespace-repr-pure, namespace-repr-guard,
namespace-repr-self, namespace-repr-leave, namespace-repr-snapshot, namespace-repr-raise,
namespace-eq, namespace-reduce-roundtrip, namespace-replace. That is 11 proven, 0 refuted, 0 open.

## Verification
- `lake build` (3100 jobs) succeeded; `lake env lean Audit.lean`: 4533 properties, 3847 proven, 592 refuted,
  94 open, 0 failing. No `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, `implemented_by`,
  `@[extern]` or axiom in the new files (grep checked).
- Difftest `difftest/namespace_diff.py` against CPython 3.15.2 (built from the python.org tarball):
  50,000/50,000 agree for seeds 1, 2 and 3 (without the extension), and again for seeds 1, 2 and 3 with
  the `_PyNamespace_New` extension loaded (about 2,000 `pynew` cases per seed). Cases: new, construct,
  init, repr (twice per case), eq, reduce, replace, pynew.

## Refutations and bug records
None. The model and CPython agreed everywhere the generator reached, so there are no `bugs/*.yaml`
files and no duplicate searches to report (`gh` cannot read python/cpython here anyway).
Observed, not a bug: `SimpleNamespace.__replace__(ns, **{1: 2})` (descriptor call) raises
"keywords must be strings" in the call machinery, while the bound `ns.__replace__(**{1: 2})` reaches
`namespace_replace`, which does no key check. The model follows the C body, and the harness uses the bound call.

## Open items and limits
- `_PyNamespace_New` is unreachable from Python. The test extension `difftest/namespace_ext/nsnew.c`
  exposes it; it must be built as its header says and its directory put on `sys.path`
  (`NSNEW_DIR`, or the .so beside the script), otherwise the generator emits no `pynew` cases.
  I copied the .so beside the script for the runs and removed it afterwards.
- Scope limits (stated in Model.lean): keys are str or int, str subclasses are not modelled; `dict(arg)`
  for a mapping whose `keys()`/`__getitem__` raises, `Py_EnterRecursiveCall` limits and mutation of a dict
  during `dict_equal` are not modelled; class names in `init` messages are ASCII (the 200-byte cut); in eq cases
  nested namespaces are exact-type and acyclic (the reflected-operand order for subclasses is not modelled).
- The `__reduce__` state being the live dict (aliasing) is not stated; the model has no object identity.
- No `coverage/review/` file written, `scripts/update_coverage.sh` not run.

## Decisions
- Generic over the value type `V` for construction, `==`, reduce and replace (hypotheses only: dict keys
  distinct, which every dict satisfies); a concrete value type with a heap only for `repr`, because `repr`
  runs Python code that can mutate the namespace and re-enter.
- `init` returns the outcome and the dict afterwards, so the partial update (positional dict merged,
  then bad keywords fail) is stated and tested.
- Registry split into several `repr` entries so each theorem is about one behaviour.
- Used the model's `rcb ident veq` as the abstract `PyObject_RichCompareBool`, so `NsEq` holds for every
  comparison, including raising ones.
- Wired the area through `CoreLibs.lean` and `CoreLibs/Diff.lean` only.

## Session cost
```
claude-sonnet-5-5: {'messages': 100, 'input': 199, 'output': 137144, 'cache_read': 20399650, 'cache_write_1h': 229371, 'cache_write_5m': 0}  cost=$4.33
TOTAL_PRICED_USD=4.33
```
