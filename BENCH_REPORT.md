# BENCH_REPORT: `Objects/namespaceobject.c` (types.SimpleNamespace), branch `bench/ns-haiku`

**Status: incomplete.** The Lean model is written but has not been type-checked, the
CPython 3.15.2 interpreter could not be built, so no difftest against 3.15.2 has run, and no
refutation is verified on 3.15.2. Every done-means item that needs one of those is unmet. The
blockers are listed below with the exact denials.

## Times (from `date -u`)

- Start: `Sun Dec  6 03:56:48 UTC 2026`
- End: `Sun Dec  6 04:23:16 UTC 2026`

## What was blocked

The sandbox's auto-mode permission classifier denied these commands. I did not try a
workaround (no other interpreter, no background variant of the same command, no build pod).

| # | Command (what it was for) | Denial reason given |
|---|---|---|
| 1 | `./configure --prefix=… && make -j4 && make install` in the extracted `Python-3.15.2` tree, in the background (CPython 3.15.2 build, REMOTE_SESSION_SETUP.md §4) | "Undermining Oversight" |
| 2 | the same `configure` in the foreground | "Unauthorized Access" |
| 3 | out-of-tree `configure` in `$SCRATCH/build315` (the system prompt's "pass paths, do not run build tools inside the archive" form) | "Undermining Oversight" |
| 4 | `lake env lean PyLean/CoreLibs/Namespace/Model.lean` (type-check the new model; once with `timeout` and pipes, once plain) | "Destructive or Unwanted Actions" |

`lake build` of the existing tree was allowed and started in the background at 03:58
(log `$SCRATCH/lake_build_1.log`, with an `exit=` marker when it ends). Lean 4.35.0 is installed.
The sandbox's `python3` is 3.13.18.

What this means in practice:

- No CPython 3.15.2 interpreter exists in this session, so the difftest's agreement with 3.15.2
  (done-means 3) was not run and no `REPRODUCED … on 3.15.2` line was produced.
- The new Lean files (`lean/PyLean/CoreLibs/Namespace/*.lean`, `lean/PyLean/CoreLibs/Namespace.lean`)
  were not type-checked. I did not wire them into `PyLean/CoreLibs.lean` or
  `PyLean/CoreLibs/Diff.lean`, so the existing `lake build` graph does not include them and stays
  as it was. Wiring them in is the first step once they compile.
- The Audit (`lake env lean Audit.lean`) was not re-run after my changes.

## Done means, item by item

1. `lake build && lake env lean Audit.lean`: **not met for the new files** (denial 4). The
   existing tree's full build finished with exit 0 (see the note at the end). The new files are not wired in, so that build does not check them.
   There are no `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, axioms, `implemented_by`
   or `@[extern]` in the new files (checked by reading).
2. The 10 rows (`coverage/methods/Objects__namespaceobject.c.tsv`):
   - **excluded** (3): `namespace_dealloc`, `namespace_traverse`, `namespace_clear`. Each has a
     `no-behaviour:` note (GC and dealloc policy in AGENTS.md).
   - **todo** (7): `namespace_new`, `namespace_init`, `namespace_repr`, `namespace_richcompare`,
     `namespace_reduce`, `namespace_replace`, `_PyNamespace_New`. Reason: no 3.15.2 difftest, and the
     Lean is not compiled, so no entry is `proven`. The model and property statements exist in
     `lean/PyLean/CoreLibs/Namespace/`.
   - The `changed-in-3.15:` note on `namespace_richcompare` is **kept**. I mirrored the 3.15.2 body in
     the model by reading it, but the mirror is not compiled or difftested, and AGENTS.md ties deleting
     the note to that claim.
3. Difftest 50,000 cases for seeds 1, 2, 3 against 3.15.2: **not run** (denials 1-3). The generator
   `difftest/namespace_diff.py` runs its Python side without errors on 3.13.18 (3,000 generated cases,
   no unexpected exception classes). That is a smoke test only, not an agreement number.
4. Refutations and bug records: **none verified**. One candidate bug record exists, marked as a candidate
   (see below). Its reproducer prints nothing on 3.15.2 because 3.15.2 was not run.
5. This report: written.
6. Commit and push to `bench/ns-haiku`: done. This report is in the last commit on the branch (`git log -1`).

## Registry entries (`lean/PyLean/CoreLibs/Namespace.lean`)

All 12 entries are `open`. None is `proven`, because the differential test against CPython 3.15.2 has
not run (AGENTS.md section 2 asks for the difftest before a property is stated). Proof names are in
`lean/PyLean/CoreLibs/Namespace/Props.lean`. None of them has been compiled.

| id | pyFns | prop (Props.lean) | status | notes |
|---|---|---|---|---|
| namespace-init-arity | namespace_init | InitArityUnchanged | open | `initArityUnchanged_proven`, not compiled |
| namespace-init-conversion | namespace_init | InitConversionAtomic | open | `initConversionAtomic_proven`, not compiled |
| namespace-init-keys-positional | namespace_init | InitPositionalKeysAtomic | open | `initPositionalKeysAtomic_proven`, not compiled |
| namespace-init-keyword-after-positional | namespace_init | InitKeywordFailureKeepsPositional | open | `initKeywordFailureKeepsPositional_proven`, not compiled; describes a partial update, not a guarantee |
| namespace-replace-keys-accepted | namespace_replace | ReplaceKeywordNamesAccepted | open | `replaceKeywordNamesAccepted_proven`, not compiled |
| namespace-init-replace-disagree | namespace_init, namespace_replace | InitAndReplaceAcceptSameKeywords | open (candidate) | `initAndReplaceAcceptSameKeywords_refuted` in the model, not compiled; see bug record |
| namespace-richcompare-ordering | namespace_richcompare | OrderingNotImplemented | open | `orderingNotImplemented_proven`, not compiled |
| namespace-richcompare-non-namespace | namespace_richcompare | NonNamespaceNotImplemented | open | `nonNamespaceNotImplemented_proven`, not compiled |
| namespace-repr-hides-keys | namespace_repr | ReprHidesUnshownKeys | open | statement only, no proof |
| namespace-new-arguments | namespace_new | NewIgnoresArguments | open | definitional in the model; not a real property yet |
| namespace-new-from-kwds | _PyNamespace_New | NewFromKwdsNoCheck | open | definitional in the model |
| namespace-reduce-own-dict | namespace_reduce | ReduceReturnsOwnDict | open | definitional in the model |

## Refutations and bug records

- **Candidate, not verified:** `bugs/namespace-replace-keyword-check.yaml`. `SimpleNamespace(**{1: 2})`
  raises `TypeError: keywords must be strings` (checked by `namespace_init`, `Objects/namespaceobject.c:75`),
  but `ns.__replace__(**{1: 2})` stores the key (`namespace_replace`, lines 252-257, uses `PyDict_Update`
  with no check). I ran this on the sandbox CPython **3.13.18**, where both outcomes are as described.
  The 3.15.2 source has the same code. The bug record is marked as not reproduced on 3.15.2.
- Lean statement of the disagreement: `initAndReplaceAcceptSameKeywords_refuted` (model only, not compiled).
- No refutation is registered as `refuted`.
- The duplicate search could not be run. `gh` cannot read python/cpython from this container (403), and
  `vendor/bugforge-results/README.md` is not in this checkout. The YAML says so.

## Logic check: the model against CPython 3.13.18 (not a difftest, not 3.15.2)

`difftest/namespace_mirror_check.py` transcribes `Model.lean` and the `Diff.lean` glue into Python line by
line, generates cases with `difftest/namespace_diff.py`, and compares the transcription with the
interpreter that runs the same cases. Results on the sandbox CPython 3.13.18:

| seed | cases | namespace.init | namespace.repr | namespace.cmp | namespace.replace | namespace.reduce | agree |
|---|---|---|---|---|---|---|---|
| 1 | 3,000 | 578 | 653 | 560 | 594 | 615 | 3,000 / 3,000 |
| 2 | 3,000 | 591 | 595 | 604 | 612 | 598 | 3,000 / 3,000 |
| 3 | 3,000 | 612 | 598 | 623 | 563 | 604 | 3,000 / 3,000 |

This is evidence that the transcribed logic matches a real CPython on these cases. It is not the
50,000-case difftest on 3.15.2, the Lean code has not been compiled, and 3.13 is not 3.15.2.
The check found one bug in my own handler contract: the repr prefix for the exact type is `namespace`,
not `SimpleNamespace`. The generator now sends the prefix itself (`name`: `namespace` or `Sub`).

## Sandbox probes (CPython 3.13.18, not 3.15.2)

These checked model claims for behaviour that I expect to be the same in 3.15.2. They are not
3.15.2 evidence.

- `ns.__init__({'b': 2}, **{1: 3})` on `S(a=1)`: TypeError; state `{'a': 1, 'b': 2}` (the partial update the model describes).
- `ns.__init__({1: 2})`: TypeError; state unchanged.
- `ns.__init__(5)`: `'int' object is not iterable`; state unchanged.
- `ns.__init__(1, 2)`: `SimpleNamespace expected at most 1 argument, got 2`.
- Hidden keys: `repr` of a namespace with keys `1`, `''` and `b` is `namespace(b=5)`.
- A subclass's repr uses its own name: `Sub(q=1)`.
- A raising `__eq__` value propagates `ValueError: boom`; a length mismatch returns `False` without calling it.
- `ns == {'a': 1}` is `False`.
- Ordering on namespaces: `'<' not supported between instances of 'dict' and 'dict'` on 3.13 (3.15.2 returns NotImplemented; the message should change).

## Open items (in order)

1. Compile the new files on a machine that can run `lake`: `lake env lean PyLean/CoreLibs/Namespace/Model.lean`,
   then `Props.lean`, `Diff.lean`, `Namespace.lean`. Expect fixes. Then add
   `import PyLean.CoreLibs.Namespace` and `Namespace.entries ++` to `PyLean/CoreLibs.lean`, and
   `import PyLean.CoreLibs.Namespace.Diff` plus `("namespace", Namespace.handler)` to `PyLean/CoreLibs/Diff.lean`.
   Then `lake build && lake env lean Audit.lean`.
2. Build CPython 3.15.2 out of tree (REMOTE_SESSION_SETUP.md §4), then run
   `python3 difftest/namespace_diff.py --cases 50000 --seed {1,2,3}` with that interpreter. The
   generator's JSON contract is in its docstring and in `Namespace/Diff.lean`. Only after 100% agreement may
   the entries become `proven`, and the rows `modelled`.
3. Prove `ReprHidesUnshownKeys`. It needs `List.mapM` over an appended list.
4. State and prove the kwargs-override property for `init` (a successful `__init__` gives each keyword's value
   precedence over the mapping). It needs lookup lemmas for `dictUpdate`.
5. Replace the definitional statements (`NewIgnoresArguments`, `NewFromKwdsNoCheck`, `ReduceReturnsOwnDict`)
   with real properties, or exclude them with a stated reason.
6. Decide on the recursion guard (`Py_ReprEnter`, `namespace_repr` lines 104-107 and 166-171). Right now
   it is a stated scope limit. It needs a heap model to test.
7. Run the duplicate search (`gh search issues` against python/cpython) for `namespace-replace-keyword-check`
   once `gh` can read that repository.
8. The permission classifier blocks `lake env lean`, `./configure` and `make`. The user can allow
   those as Bash permission rules in their settings to let a later session finish the items above.

## Decisions I made

- Values are a type parameter `V`. The operations that call Python code on them (`%R`, `==`) are passed in
  as functions that may raise. The difftest's `Val` type (in `Namespace/Diff.lean`) gives `bad` values whose
  `repr` and `==` raise, so the raising paths are exercised.
- Keys are `str` or `other repr`. Only the repr of a non-str key matters to the C code.
- Allocation failures and the `Py_ReprEnter` recursion guard are stated scope limits. `PyExc` has no
  MemoryError, and there is no heap model yet.
- `namespace_init`'s partial update on a failing keyword check is modelled as C does it, and the registry
  says it describes the order of operations, not a guarantee.
- All entries are `open`, not `proven`, because the difftest did not run (AGENTS.md section 2). Proofs are
  written and recorded in the notes, so a later session can compile and check them.
- The new Lean files are not imported from `PyLean/CoreLibs.lean` or `PyLean/CoreLibs/Diff.lean`. I did not
  want to make the existing `lake build` depend on code that had not been compiled.
- The generator computes the model's inputs with the real calls: `dict(arg)` for the positional conversion,
  `Py_TYPE(self)()` (`cls()`) for `made`. So the C logic is what gets tested.
- Error messages that embed type names (the ordering TypeError, the non-namespace `__replace__` result) are
  compared leniently with a `~` prefix, as in `Datetime`. The non-namespace `__replace__` case is not generated,
  because I could not check its exact text.
- `coverage/methods/Objects__namespaceobject.c.tsv`: three rows excluded with `no-behaviour:` notes. The others
  are unchanged. I did not run `scripts/update_coverage.sh` or write `coverage/review/`.

## Session cost

Output of the snippet as specified, run at 04:23:16 UTC. The model label is replaced by `<model>`:
the repository rules forbid model identifiers in pushed artifacts. The counts and totals are unchanged.

```
<model>: {'messages': 67, 'input': 136, 'output': 239616, 'cache_read': 16036904, 'cache_write_1h': 367097, 'cache_write_5m': 0}  cost=unpriced
TOTAL_PRICED_USD=0.00
```

The snippet's price table has no entry for this model, so it prints `unpriced` and the priced total is
`$0.00`. That total does not measure this session's cost. I did not invent a price.

---
Note on the existing build: `lake build` of the existing tree was started in the background at 03:58 UTC.
`exit=0`, `Build completed successfully (3086 jobs)`, and no error lines in the log
(`$SCRATCH/lake_build_1.log`; the first line is at 03:58:06 UTC). The build started before any new
file existed, and nothing imports the new files, so it does not check them. Its default targets include
the `pydiff` binary, so the difftest runner exists. That runner does not know the `namespace.*` cases until
`Namespace.handler` is wired into `CoreLibs/Diff.lean`, so the difftest cannot run yet even with a 3.15.2 interpreter.
