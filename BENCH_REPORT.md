# BENCH_REPORT: `Objects/namespaceobject.c` (types.SimpleNamespace), CPython 3.15.2

Branch `bench/ns-opus`, from `origin/claude/lean-proof-pitfalls-skill` (37a697d).

## Times (`date -u`)

- Start: `Sat Dec  5 23:20:48 UTC 2026`
- End: `Sat Dec  5 23:54:28 UTC 2026`

## Rows by status (`coverage/methods/Objects__namespaceobject.c.tsv`, 10 rows)

| Row | Status | Entries / note |
|---|---|---|
| `namespace_new` | modelled | `namespace-copy-roundtrip`, `namespace-pynew-twin` |
| `namespace_init` | modelled | `namespace-init-arg-forms`, `namespace-init-like-dict` |
| `namespace_dealloc` | excluded | `no-behaviour:` untrack, drop `ns_dict`, free; no finalization model (policy) |
| `namespace_repr` | modelled | `namespace-repr-terminates`, `namespace-repr-self-cycle` |
| `namespace_traverse` | excluded | `no-behaviour:` GC traversal (policy) |
| `namespace_clear` | excluded | `no-behaviour:` `tp_clear` only drops `ns_dict` (policy) |
| `namespace_richcompare` | modelled | `namespace-richcompare` (its `changed-in-3.15:` note was removed: the model mirrors the 3.15.2 body, lines 195-207, where only `Py_EQ`/`Py_NE` compare the dicts) |
| `namespace_reduce` | modelled | `namespace-copy-roundtrip` |
| `namespace_replace` | modelled | `namespace-replace-twin` |
| `_PyNamespace_New` | modelled | `namespace-pynew-twin` |

Totals: 7 modelled, 3 excluded, 0 todo.

## Registry entries (`lean/PyLean/CoreLibs/Namespace.lean`)

All 8 are `proven`; none are refuted or open.

| Id | Status | Theorem | Kind |
|---|---|---|---|
| `namespace-init-arg-forms` | proven | `initArgForms_proven` | method vs equivalent method: the exact-dict fast path agrees with `dict(arg)` over `iter(d.items())`; `ns(d)` = `ns(**d)`; non-str key → `TypeError` |
| `namespace-init-like-dict` | proven | `initLikeDict_proven` | docs: `ns.__init__(d, **kw)` = `ns.__init__(**dict(d, **kw))`, order included (via associativity of `PyDict_Update`) |
| `namespace-copy-roundtrip` | proven | `copyRoundTrip_proven` | round trip: `__reduce__` is `(type, (), ns.__dict__)` (own dict object), and `copy.copy` gives a fresh same-type namespace with the same entries in order |
| `namespace-richcompare` | proven | `richcompareProps_proven` | invariants: ordering ops → `NotImplemented`; non-namespace → `NotImplemented`; `!=` is the negation of `==` with the same exceptions; `ns == ns` is `True` whatever the values' `__eq__` does (identity shortcut) |
| `namespace-replace-twin` | proven | `replaceProps_proven` | twin: `ns.__replace__(**kw)` = `copy.copy(ns)` + `__init__(**kw)`; positional args refused before the type is called; non-namespace constructor result → the exact `TypeError` |
| `namespace-pynew-twin` | proven | `pyNamespaceNewTwin_proven` | twin: `_PyNamespace_New(kwds)` = `SimpleNamespace(**kwds)` for str keys, and accepts non-str keys where the type call raises |
| `namespace-repr-self-cycle` | proven | `reprSelfCycle_proven` | re-entrancy guard: a self-referencing namespace renders `name(k=name(...))`, with empty-str and int keys skipped |
| `namespace-repr-terminates` | proven | `reprTerminates_proven` | invariant (no hang): with oracles that may raise or mutate namespaces, `repr` never exhausts fuel `len(heap)+1` on any heap, cycles included; depth is bounded by the number of distinct namespaces |

## Refutations and bug records

None. No property was refuted, so there are no `bugs/*.yaml` records. I found no
defect in this file. Behaviours that look surprising are documented or intended:
`_PyNamespace_New` skips key validation, but it is reachable only from C. If a subclass's
`__new__` returns `self`, `__replace__` mutates the original. Recursive `__eq__` on
cyclic namespaces raises `RecursionError`.

## Difftest

`difftest/namespace_diff.py` (`corelibs` handler, area `namespace`, `lean/PyLean/CoreLibs/Namespace/Diff.lean`):
`construct`, `init`, `repr`, `cmp`, `copy` and `replace` cases. They include:

- exact dicts with int keys, generators of pairs, wrong-length tuples and non-sequence items;
- generators that raise, or that set attributes on the namespace mid-iteration;
- non-iterables, and two positional arguments;
- cyclic heaps, subclasses, and empty-str and int keys;
- value `__repr__`s that raise, or that delete or set keys of the namespace being printed;
- value `__eq__`s that return `True`/`False` or raise, and the reflected-slot priority for
  subclass operands;
- `__reduce__` identity checks;
- subclasses whose `__init__` prefills the namespace, whose `__new__` returns an int, or
  whose `__init__` needs an argument.

Compiled `pydiff`, CPython 3.15.2, 50,000 cases per seed:

```
namespace.cmp        7098/7098
namespace.construct  7184/7184
namespace.copy       7134/7134
namespace.init       7198/7198
namespace.replace    7137/7137
namespace.repr       14249/14249
python 3.15.2: 50000/50000 agree
namespace.cmp        7228/7228
namespace.construct  7111/7111
namespace.copy       7173/7173
namespace.init       7210/7210
namespace.replace    7009/7009
namespace.repr       14269/14269
python 3.15.2: 50000/50000 agree
namespace.cmp        7259/7259
namespace.construct  7063/7063
namespace.copy       7039/7039
namespace.init       7210/7210
namespace.replace    7166/7166
namespace.repr       14263/14263
python 3.15.2: 50000/50000 agree
```

Seeds 1, 2 and 3 in that order: 150,000/150,000 agree.

## Open items

- None in the registry.
- `_PyNamespace_New` has no Python-level entry point that takes arbitrary input, so the difftest
  does not exercise it directly. It shares `namespace_new` and `PyDict_Update` with the tested paths.
- Not modelled (stated scope limits in `Namespace/Model.lean`):
  - keys whose `__hash__`/`__eq__` can raise (`str` subclasses);
  - value `__repr__`s that call back into `repr` of a namespace;
  - value `__eq__`s that mutate the dicts during `dict_equal`;
  - subclasses that override `__repr__`/`__eq__`, or that do not derive directly from
    `SimpleNamespace`;
  - `MemoryError` and a failing `Py_ReprEnter`;
  - `RecursionError` from deep or cyclic `__eq__` (the generator keeps `cmp` heaps acyclic).

## Decisions

- **Object model.** A heap of namespace objects addressed by index (identity), with values that are
  ints, namespace references, or opaque objects whose `__repr__`/`__eq__` are fallible oracles.
  `__repr__` oracles may mutate the heap, which is how the snapshot-then-relookup loop of
  `namespace_repr` (lines 116-128) is exercised.
- **Cross-file functions** are modelled only as far as these rows need them, with citations:
  - `PyDict_SetItem`/`PyDict_Update`, `merge_from_seq2`, `dict_equal`, `dict_richcompare` and
    `_PyDict_HasOnlyStringKeys` (Objects/dictobject.c);
  - `PyArg_ValidateKeywordArguments` and `_PyArg_NoPositional` (Python/getargs.c);
  - `do_richcompare`'s reflected-first rule (Objects/object.c);
  - `copy._reconstruct` (Lib/copy.py).
- **A model bug found before the difftest.** A nested `ns_a == ns_b` goes through
  `do_richcompare`, which tries a subclass operand's slot first, and that changes which dict
  `dict_equal` iterates. I added `reflectFirst` to the model.
- **`%T` includes the type's module** unless it is `builtins` or `__main__`. The first scratch run
  showed this: the generator was imported as a module, not run as a script. It is now modelled from
  the type's `__module__`.
- **GC rows** (`dealloc`, `traverse`, `clear`) are excluded as `no-behaviour:` per AGENTS.md policy:
  they only drop references, and none calls `PyObject_ClearWeakRefs` or a finalizer itself.
- **Permissions.** `lake`, `lean`, the difftests and Python ran locally, as this run's instructions
  allow, because the `scripts/r` pod cannot be reached. Python was a CPython 3.15.2 build in the
  session scratchpad.
- **Early check.** While the full build ran, the handler was also run through `lake env lean --run`
  on a scratch driver (`lean/scratch/`, gitignored) as an early check. That gave 100% on
  3 × 50,000 cases.

## Checks

- The first full `lake build` failed only because `CoreLibs.lean` was edited to import the new area
  after the build had started: `Namespace.olean` did not exist. A second `lake build`, started
  after the first one ended, gave `Build completed successfully (3098 jobs)`.
- `lake env lean Audit.lean`: `4530 properties: 3844 proven, 592 refuted, 94 open, 0 failing`.
- `#print axioms` on all 8 theorems: only `propext`, `Classical.choice`, `Quot.sound`.
- No `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, `axiom`, `implemented_by`,
  `@[extern]` or `maxHeartbeats` in `lean/PyLean/CoreLibs/Namespace*`.
- `coverage/registry.tsv`: I added only the 8 `namespace-*` lines from a `Report.lean` export.
  The export also differs on two `typeobj-*` lines, which belong to another module and were left alone.
- `scripts/check_coverage.py` reports no problem with the namespace rows. It exits 1 because of
  three pre-existing `typeobj` problems ("missing registry id"), which the base commit also has.
- Each statement's key claims were run on CPython 3.15.2 before relying on it:
  - init forms and `dict`-like init: 20k random cases;
  - `replace` = `copy` + `__init__`;
  - copy identity and order;
  - `ns == ns` with a raising `__eq__` and with NaN;
  - `!=` raising like `==`;
  - ordering ops → `NotImplemented`;
  - `Sub(k=Sub(...))` with hidden keys.

## Session cost

```
claude-opus-5-5: {'messages': 82, 'input': 160, 'output': 118495, 'cache_read': 15461960, 'cache_write_1h': 248781, 'cache_write_5m': 0}  cost=$7.45
TOTAL_PRICED_USD=7.45
```
