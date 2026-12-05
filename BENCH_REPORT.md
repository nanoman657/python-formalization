# BENCH_REPORT: `Objects/namespaceobject.c` (types.SimpleNamespace), CPython 3.15.2

Branch `bench/ns-opus`, from `origin/claude/lean-proof-pitfalls-skill` (37a697d).

## Times (`date -u`)

- Start: `Sat Dec  5 23:20:48 UTC 2026`
- End: END_TIME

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

DIFFTEST_RESULTS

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

CHECKS

## Session cost

COST
