# Run report: Python/marshal.c, references and longs rows

Branch: session branch. CPython 3.15.2 source from the python.org tarball; line numbers cite it.
Interpreter for smoke tests: /opt/py315/bin/python3.

Files: `lean/PyLean/Pickle/Marshal/ReadLong.lean` (row 1), `lean/PyLean/Pickle/Marshal/RefProps.lean`
(rows 2-6), registry entries in `lean/PyLean/Pickle.lean`, inventory rows in
`coverage/methods/Python__marshal.c.tsv`, difftest generators in `difftest/marshal_diff.py`.

| # | Row | Status | Theorems | Build | Difftest |
|---|-----|--------|----------|-------|----------|
| 1 | r_PyLong (:1063) | proven | `rPyLongErrors_proven` (entry marshal-reader-long) | full `lake build` passes (3110 jobs) | marshal seeds 1/2/3 x 50000: 49700, 49699, 49699 agree (300 skipped as allocation-capped) |
| 2 | w_PyLong (:299) | proven | `wPyLongBytes_proven` (marshal-w-pylong) | full `lake build` passes (3110 jobs) | marshal seeds 1/2/3 x 50000: 49700, 49699, 49699 agree (300 skipped as allocation-capped) |
| 3 | w_init_refs (:786) | proven, inventory row now `modelled` | `wInitRefs_proven` (marshal-w-init-refs) | full `lake build` passes (3110 jobs) | marshal seeds 1/2/3 x 50000: 49700, 49699, 49699 agree (300 skipped as allocation-capped) |
| 4 | r_ref (:1186) | proven | `rRefBehaviour_proven` (marshal-r-ref) | full `lake build` passes (3110 jobs) | marshal seeds 1/2/3 x 50000: 49700, 49699, 49699 agree (300 skipped as allocation-capped) |
| 5 | w_ref (:383) | proven | `wRef_behaviour_proven`, `wRefTwice_proven` (marshal-w-ref, marshal-w-ref-twice) | full `lake build` passes (3110 jobs) | marshal seeds 1/2/3 x 50000: 49700, 49699, 49699 agree (300 skipped as allocation-capped) |
| 6 | w_reserve (:138) | proven, modelled (not excluded) | `wReserve_proven` (marshal-w-reserve) | full `lake build` passes (3110 jobs) | n/a, model-only (see below) |

Axioms of every new theorem: propext, Classical.choice, Quot.sound only. No sorry.

## Choices and what each statement pins

1. `RPyLongErrors`: `rPyLong.run s` equals a flat reference `longSpec` (count, then |n| shorts in one
   loop) on value, new position and exception, for every state. It also spells out the size error
   (count -2**31), the digit error after k valid shorts, and the unnormalized error for either sign.
   Smoke-tested on 3.15.2 (messages and EOF text match).
2. `WPyLongBytes`: first byte is 108 + flag, then the count and shorts; zero; count past SIZE32_MAX is
   unmarshallable; and through `dumps` the first byte of an out-of-32-bit int is 0xec iff version >= 3
   and not uniquely referenced (3.15.2 shows `\xec` for a shared 2**100 and `l` for a unique one).
3. `WInitRefs` credits `initW` (CrashProps) with a theorem that unfolds it: the gate (table exists iff
   version >= 3), `dumps` starts from it (rfl), below version 3 `w_ref` writes nothing, from version 3
   a shared object is the first entry. The hashtable allocation failure is not modelled.
4. `RRefBehaviour`: a flagged int is registered at `refs.length`, a later `TYPE_REF` returns the same
   heap address and allocates nothing; negative, past-the-end and placeholder indices are the
   "invalid reference" ValueError.
5. `WRefBehaviour` (all five cases of `w_ref`, from any state, including the bit-31 recursion error and
   the 'too many objects' error) and `WRefTwice` (an object written twice is entered at the first
   index and then `TYPE_REF index`; a marked object written again before `w_complete` is the error).
6. `WReserve`: I modelled the NOMEMORY outcome instead of excluding it, because the review rejected
   'allocator outcome' and `size + max(delta, needed) > PY_SSIZE_T_MAX` is deterministic arithmetic
   (NOMEMORY is also what `WErr.toPy` turns into `MemoryError`). Model-only: it needs a buffer of
   about 2**62 bytes, so no difftest reaches it. A failing `_PyBytes_Resize` and the FILE* branch are
   not modelled.

## Not done / limits

- 'too many objects' (2**31 objects) and the count-past-SIZE32_MAX clause are model-only.
- The difftest keeps every object alive, so the uniquely-referenced early return of `w_ref` is not
  difftested (`WCfg.unique` is an oracle).

## Final verification

- `.claude/bin/lean-build`: passes, 3110 jobs. One lemma I named `rString_run` clashed with
  `FileFlag.lean`; renamed `rStringRunSpec`.
- `.claude/bin/difftest marshal --cases 50000 --seed N`, N = 1, 2, 3: 49700/49700, 49699/49699 and
  49699/49699 agree; the difference is the cases skipped because a declared size allocates past the
  model's cap (about 300 per seed, CPython's outcome there depends on the machine). The generators
  now include a slice-list cycle (w_ref recursion), a shared long (FLAG_REF then TYPE_REF) and long
  counts 2**31-1 and -(2**31-1), but the difftest cannot show that these particular cases were hit
  and passed beyond the totals above.
- `.claude/bin/audit`: "4546 properties: 3856 proven, 594 refuted, 96 open, 0 failing".
- Not run: `check_bugs` (no refutations added), `scripts/update_coverage.sh` (forbidden).
- All reviews of these rows are by the same author as the proofs, so they are not independent.
