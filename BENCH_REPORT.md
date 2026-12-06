# BENCH_REPORT: `Objects/namespaceobject.c` (types.SimpleNamespace), branch `bench/ns-haiku`

**Status.** The Lean compiles, `lake build` and the audit pass, and the differential test agrees with
CPython 3.15.2 on 50,000 cases for each of seeds 1, 2 and 3. Four rows are modelled through nine
registry entries (eight proven, one refuted). Three rows are excluded. Three rows stay `todo`, with reasons
below.

## Times (from `date -u`)

- Start: `Sun Dec  6 03:56:48 UTC 2026`
- End: `Sun Dec  6 04:48:02 UTC 2026`

## Blockers, and how they were resolved

The first part of the session was blocked by the auto-mode permission classifier, which denied:

1. `./configure` for CPython 3.15.2 in the background, then in the foreground, then out of tree.
2. `lake env lean PyLean/CoreLibs/Namespace/Model.lean`, once with `timeout` and pipes, once plain.

The user then granted permission to build CPython 3.15.2 locally and to run `lake build` and
`lake env lean`. The blocked commands were retried and all succeeded:

- CPython 3.15.2 was configured out of tree (`configure` exit 0) and built and installed (exit 0). The interpreter
  is `3.15.2 (main, Dec  6 2026, 04:38:52) [GCC 13.3.0]`, marshal version 6. It is in the scratch directory, not the repository.
- `lake env lean` on `Model.lean` reported no errors. The modules were then wired into the CoreLibs graph,
  and the full `lake build` passed.
- `lake env lean Audit.lean` passed.

## Done means, item by item

1. **Passes.** `lake build`: exit 0, `Build completed successfully (3094 jobs)`, no error lines. `lake env lean Audit.lean`:
   exit 0, `4534 properties: 3844 proven, 593 refuted, 97 open, 0 failing`. The new files contain no `sorry`, `admit`,
   `native_decide`, `bv_decide`, `ofReduceBool`, `implemented_by`, `@[extern]` or `axiom` (checked by grep).
2. **Rows** (`coverage/methods/Objects__namespaceobject.c.tsv`):

   | row | status | entry (registry id) | note |
   |---|---|---|---|
   | `namespace_init` | modelled | namespace-init-arity, namespace-init-conversion, namespace-init-keys-positional, namespace-init-keyword-after-positional, namespace-init-replace-disagree (refuted) | |
   | `namespace_repr` | modelled | namespace-repr-hides-keys | |
   | `namespace_richcompare` | modelled | namespace-richcompare-ordering, namespace-richcompare-non-namespace | `changed-in-3.15:` removed: the difftest agrees with 3.15.2 |
   | `namespace_replace` | modelled | namespace-replace-keys-accepted, namespace-init-replace-disagree (refuted) | |
   | `namespace_dealloc` | excluded | | `no-behaviour:` (GC and dealloc policy) |
   | `namespace_traverse` | excluded | | `no-behaviour:` (GC traversal, no heap model) |
   | `namespace_clear` | excluded | | `no-behaviour:` (tp_clear only drops refs, no finalization model) |
   | `namespace_new` | todo | | the only statement in the model is `new a b = []`, which is trivial; no coverage claimed |
   | `namespace_reduce` | todo | | only definitional statements in the model; the state values are difftested, aliasing is not modelled |
   | `_PyNamespace_New` | todo | | internal constructor; not reachable from Python directly, so no difftest case; definitional statement only |

3. **Difftest agrees with CPython 3.15.2 on 50,000 cases for each of seeds 1, 2 and 3.** Command:
   `python3 difftest/namespace_diff.py --cases 50000 --seed N`, run with the 3.15.2 interpreter.

   | seed | cmp | init | reduce | replace | repr | total |
   |---|---|---|---|---|---|---|
   | 1 | 9963 / 9963 | 9862 / 9862 | 10157 / 10157 | 9912 / 9912 | 10106 / 10106 | 50000 / 50000 |
   | 2 | 9981 / 9981 | 9959 / 9959 | 10068 / 10068 | 10018 / 10018 | 9974 / 9974 | 50000 / 50000 |
   | 3 | 10021 / 10021 | 10018 / 10018 | 9986 / 9986 | 10025 / 10025 | 9950 / 9950 | 50000 / 50000 |

   The first run on seed 1 gave 39,843 / 50,000. All 10,157 mismatches were `reduce` cases, and the cause was
   a handler bug. The handler returned the bare array, but the generator's `py_result` wraps results as `{"ok": …}`.
   The state values already matched. The wrapper is fixed in `CoreLibs/Namespace/Diff.lean`, the build was
   rerun, and all three seeds were then run again and agree.

4. **Refutation.** `namespace-init-replace-disagree` is `refuted`, with `bugs/namespace-replace-keyword-check.yaml`.
   Its reproducer, run on CPython 3.15.2, printed:
   `ctor rejects non-str keyword: True ; __replace__ keeps it: True` and then
   `REPRODUCED namespace-replace-keyword-check`.
   CPython `main` was not run, because no main interpreter is in this checkout (`vendor/` is not in git).
5. **This report.** Written.
6. **Commit and push.** The last commit on `bench/ns-haiku` contains this report. See `git log -1`.

## Registry entries (`lean/PyLean/CoreLibs/Namespace.lean`)

| id | status | prop / theorem | notes |
|---|---|---|---|
| namespace-init-arity | proven | `InitArityUnchanged` / `initArityUnchanged_proven` | difftest init agrees |
| namespace-init-conversion | proven | `InitConversionAtomic` / `initConversionAtomic_proven` | difftest init agrees |
| namespace-init-keys-positional | proven | `InitPositionalKeysAtomic` / `initPositionalKeysAtomic_proven` | difftest init agrees |
| namespace-init-keyword-after-positional | proven | `InitKeywordFailureKeepsPositional` / `initKeywordFailureKeepsPositional_proven` | describes the partial update; not a guarantee |
| namespace-replace-keys-accepted | proven | `ReplaceKeywordNamesAccepted` / `replaceKeywordNamesAccepted_proven` | difftest replace agrees |
| namespace-init-replace-disagree | refuted | `InitAndReplaceAcceptSameKeywords` / `initAndReplaceAcceptSameKeywords_refuted` | bug `namespace-replace-keyword-check` |
| namespace-richcompare-ordering | proven | `OrderingNotImplemented` / `orderingNotImplemented_proven` | slot probe on 3.15.2 and difftest cmp agree |
| namespace-richcompare-non-namespace | proven | `NonNamespaceNotImplemented` / `nonNamespaceNotImplemented_proven` | slot probe on 3.15.2 and difftest cmp agree |
| namespace-repr-hides-keys | proven | `ReprHidesUnshownKeys` / `reprHidesUnshownKeys_proven` | difftest repr agrees |
| namespace-new-arguments | open | `NewIgnoresArguments` | trivial in the model; no coverage claimed |
| namespace-new-from-kwds | open | `NewFromKwdsNoCheck` | definitional; not reachable from Python directly |
| namespace-reduce-own-dict | open | `ReduceReturnsOwnDict` | definitional; aliasing not modelled |

All twelve entries compile. The audit counts for this module are eight proven, one refuted and three open.

## Refutations and bug records

- **`namespace-replace-keyword-check`** (`bugs/namespace-replace-keyword-check.yaml`), refuted on CPython 3.15.2.
  `SimpleNamespace(**{1: 2})` raises `TypeError: keywords must be strings`. `ns.__replace__(**{1: 2})` stores the key,
  because `namespace_replace` uses `PyDict_Update` with no check (`Objects/namespaceobject.c:252-257`). Priority P4, low likelihood.
  The duplicate search was **not run**: `gh` cannot read python/cpython from this container, and `vendor/bugforge-results`
  is not in this checkout. Nothing has been filed. The human reviewer decides.

## Probes on CPython 3.15.2 (slot level)

- `ns.__lt__(SimpleNamespace())`, `ns.__ne__(5)`, `ns.__eq__(5)`, `ns.__lt__(5)`: all `NotImplemented`.
- `ns.__eq__(SimpleNamespace(a=1))` with the same dict: `True`. With a different dict: `False`.
- On the sandbox CPython 3.13.18, the ordering comparison raises `'<' not supported between instances of 'dict' and 'dict'`.
  That is the change the 3.15 `namespace_richcompare` makes: ordering now returns NotImplemented at the slot.

## Logic check against CPython 3.13.18 (superseded)

`difftest/namespace_mirror_check.py` transcribes the model into Python and compares it with the interpreter on
generated cases (3,000 per seed, seeds 1-3, all agree). It is a logic check, superseded by the 3.15.2 difftest.
It found one bug in the handler contract early on: the repr prefix for the exact type is `namespace`, not `SimpleNamespace`.

## Open items

1. **Three rows are `todo`.** `namespace_new`, `namespace_reduce` and `_PyNamespace_New` have only definitional
   statements in the model. Each needs a non-trivial property before it can count. For `__new__`, that means a
   difftest case with arbitrary arguments and a non-definitional Lean statement. For `__reduce__`, it means the
   round trip `SimpleNamespace(**state)` for keys that are distinct, which needs `dictUpdate` lemmas. `_PyNamespace_New`
   is reached from Python only through `sys.implementation` and the like, and only with str keys, so that path needs
   a stated limit.
2. **Recursion guard.** `namespace_repr`'s `Py_ReprEnter` is outside the model, because there is no heap model. It needs
   a heap model or an explicit exclusion.
3. **Values whose repr or `==` re-enters the namespace** (mutation during repr or comparison) are not modelled: values are
   functions. The difftest does not test that path.
4. **Duplicate search** for `namespace-replace-keyword-check` was not run (see above).
5. **CPython main** was not run for the reproducer. No main interpreter is in this checkout.
6. **Coverage table.** I edited the status and entry columns of `coverage/methods/Objects__namespaceobject.c.tsv` by hand.
   I did not run `scripts/update_coverage.sh` or `check_coverage.py --prefill`, so the table has not been cross-checked
   against a generated `registry.tsv`.

## Decisions I made

- The new modules are wired into `PyLean/CoreLibs.lean` and `PyLean/CoreLibs/Diff.lean`, because the build is green now.
- An entry is `proven` only when its theorem compiles and the difftest agrees with CPython 3.15.2 on the relevant
  operations. `changed-in-3.15:` was removed from the richcompare row for that reason.
- Trivial statements (`rfl` in the model) stay `open`. They do not count as coverage.
- The candidate defect is now a `refuted` entry, because its reproducer prints `REPRODUCED` on 3.15.2. Its priority stays low,
  and nothing is filed.
- The init and repr properties follow the order of C operations, so the partial update on a failing keyword check is modelled
  and described. The registry does not present it as a guarantee.
- Error messages that embed type names are compared leniently (`~` prefix). The non-namespace `__replace__` result is not
  generated, because its exact text was not checked.
- The generator computes the model's inputs with the real calls: `dict(arg)` for the positional conversion and `cls()`
  for `made`. So the C logic is what gets tested.
- Local `lake` and `lean` were used under the permission the user granted. The `scripts/r` pod route was not used.

## Session cost

Output of the snippet as specified, run at 04:48:02 UTC. The model label is replaced by `<model>`:
the repository rules forbid model identifiers in pushed artifacts. The counts and totals are unchanged.

```
<model>: {'messages': 106, 'input': 214, 'output': 326523, 'cache_read': 32943679, 'cache_write_1h': 467245, 'cache_write_5m': 0}  cost=unpriced
TOTAL_PRICED_USD=0.00
```

The snippet's price table has no entry for this model, so it prints `unpriced` and the priced total is
`$0.00`. That total does not measure this session's cost. I did not invent a price.
