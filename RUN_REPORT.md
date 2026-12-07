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

# Second package: the rest of Python/marshal.c, apart from the fuel proofs

Requested by the user (relayed by the orchestrating session). Same branch. Files:
`lean/PyLean/Pickle/Marshal/ReadFloatStr.lean`, `FloatAscii.lean`, `Entry.lean`; registry entries in
`lean/PyLean/Pickle.lean`; inventory rows in `coverage/methods/Python__marshal.c.tsv`;
`difftest/marshal_diff.py` and `lean/PyLean/Pickle/Marshal/Diff.lean` (new cases `marshal_pyload`,
`marshal_pydump`, which call the C API through `ctypes.pythonapi`).
`coverage/registry.tsv` was not regenerated.

| # | Row | Status | Theorems | Build | Difftest |
|---|-----|--------|----------|-------|----------|
| 1 | r_float_str (:1127) | proven | `readerFloatStr_proven` (marshal-reader-float-str) | full `lake build` passes | seeds 11, 12 (below) |
| 2 | w_float_str (:371) | **open**, proven conditionally | `writerFloatStr_of_digits` (marshal-writer-float-str, open); open fact `DtoaDigitsAscii` (marshal-dtoa-digits-ascii) | passes | same |
| 3 | PyMarshal_ReadObjectFromString (:1907), PyMarshal_WriteObjectToString (:1986) | proven, rows now `modelled` | `readEntryPoint_proven`, `writeEntryPoint_proven` (marshal-read-entry, marshal-write-entry) | passes | `pyload` 4k and `pydump` 2k cases per seed agree |
| 4 | read_object (:1786) | proven | `readObjectOutcomes_proven` (marshal-read-object) | passes | in the loads cases |
| 5 | _PyMarshal_WriteObjectToString (:1929), marshal_dumps_impl (:2112) | proven (fuel not claimed) | `dumpsOutcomes_proven` (marshal-dumps-outcomes) | passes | in the dumps cases |
| 6 | MarshalFloatStrRoundtrip, FormatTextAccurate17 | left `.open`, notes unchanged | none | n/a | n/a |

Verification: `.claude/bin/lean-build` passes (3116 jobs). `.claude/bin/difftest marshal --cases 50000`:
seed 11 49722/49722 agree (278 skipped), seed 12 49707/49707 agree. `.claude/bin/audit`:
"4553 properties: 3861 proven, 594 refuted, 98 open, 0 failing". All new theorems compile with no
`sorry`; I checked axioms only for the first package's theorems (`#print axioms`), not these.

## What each statement pins, and what is not done

1. `ReaderFloatStr`: EOF at the length byte, short text (message depends on bytes vs file), and the
   outcome for a full text equal to `PyOS_string_to_double(text ++ [0])` (its ValueError or value);
   parse failures for the empty text, `abc`, `0x1p3`, a leading and a trailing space are proven by
   evaluation. On 3.15.2 a parse failure is `ValueError: could not convert string to float: '...'`,
   which the model already raised. The `none` that the model maps to `modelFuel` is the Binary64
   model's strtod fuel, not a C branch: I kept it (never a Python outcome) and documented it in the
   statement. Embedded NUL (`1.5\x00zz` is 1.5) is covered by the difftest, not a theorem.
2. **Not finished.** I proved that everything `format_float_short` adds itself (sign, `.`, `e`, zero
   padding, exponent digits, inf/nan) is ASCII, through `dropDot` and `fmtExp`, and that
   `WriterFloatStr` follows from `DtoaDigitsAscii`. The latter (every digit `_Py_dg_dtoa` returns is
   ASCII) needs dtoa's digit invariants (each generated digit is below 10 on three paths) and is left
   open as its own entry. So the review's request, to drop the hypothesis, is not met; the hypothesis
   moved from the registry statement to a named open fact. The existing `marshal-writer-floats`
   entry still credits the row with the `c < 256` hypothesis; I did not change it.
3. `ReadEntryPoint` and `WriteEntryPoint`: the entry points equal `loads` / `dumps` with code allowed;
   a `TYPE_CODE` byte is the 'disallowed' ValueError with `allow_code` false and is read on with it
   true; a code object (object fields `None`) is refused with `allow_code` false and written as
   `TYPE_CODE` with it true. The difftest heap has no code objects, so the code-allowed write is
   proven, not difftested. Audit events are not modelled.
4. `ReadObjectOutcomes`: empty data, the `TYPE_NULL` TypeError, and the depth check at both sides of
   the boundary. The audit hook and the stderr diagnostic are not modelled.
5. `DumpsOutcomes`: the exception for each error code, the inputs for unmarshallable and
   code-not-allowed, the depth check as a single `w_object` step, and `dumps` of None, StopIteration,
   Ellipsis, True, False, bytes and (version 2+) floats. The nested-too-deep error is not proven for a
   real 2001-deep structure: that needs `dumpsFuel` sufficiency, which I left alone; the difftest
   covers 1998-2001 nested lists. `SET_CHANGED_SIZE` can only come from an audit hook mutating the
   set, so no model walk produces it; NOMEMORY has no real input here.
6. Not attempted beyond what was there: both are research-sized (correct rounding of strtod and the
   17-digit dtoa), and `DtoaDigitsAscii` is the same kind of fact.

These reviews are the author's own, not independent.

## Item 2 follow-up (goal: prove `w_float_str` ASCII unconditionally): status, in progress

Files: `lean/PyLean/Pickle/Marshal/DtoaLimbs.lean`. Build 3118 jobs passes; audit
"4554 properties: 3862 proven, 594 refuted, 98 open, 0 failing".

Proven (new entry `marshal-dtoa-bigint-digits`, theorem `dtoaBigDigits_proven`): on the
multiple-precision path of `_Py_dg_dtoa`, for every mode other than 0 and 3 (so for `w_float_str`'s
mode 2 with 17 digits), every digit is below 116, with no use of the `log10` estimate or of floating
point. The proof is structural: all limbs of every bigint the path builds are below 2**32
(`multadd`, `mult`, `pow5mult`, `lshift`, `quorem`), the divisor's top limb is at least 2**26 after
`dshift` (normalization lemmas for `multadd`/`mult`/`pow5mult`, the leading-zero arithmetic of
`lshift`), and `quorem` takes its quotient digit from the top limbs, so it is at most 64
(`fixedDigits_lt`, `dtoaBig_digits_lt`).

Not proven, so item 2 is still open: (a) the small-integer path `smallIntDigits` (be >= 0 and
k <= 14), whose first digit `trunc(u / 10**k)` is small only because the `log10` estimate is not too
small; the floating-point quick path is not taken for 17 digits (`ilim = 17 > Quick_max = 14`). (b)
Settled since: `d2b(u)` has limbs below 2**32 is proven (`limbs32_d2b`), so the hypothesis of `DtoaBigDigits` is discharged for the real argument.
(c) The assembly of the paths into one statement about `_Py_dg_dtoa`. `DtoaDigitsAscii` is unchanged
as a statement; its entry note now says which part remains.

Last attempt, dropped: a glue theorem deriving `DtoaDigitsAscii` from a statement about the small-integer
path alone (a `smallPath` predicate copying `_Py_dg_dtoa`'s `k` estimate, then peeling its eight nested
`match`es). `split at h` on that term ran into simp's step limit; the file was deleted rather than left
unbuilt. Budget at this point: about $13.4 of $20.

What is left for item 2, in order: (1) the glue above (try `rcases hd : d2b u` and `generalize` on
`ds`, `k` instead of `split`); (2) the small-integer path: monotonicity of `ofRat` from
`ofRat_nearest`, the estimate evaluated at mantissa 1 for each exponent below 50 with
`decide +kernel`, the two-way case on `k = k1` or `k1 - 1`, then exactness of the integer arithmetic of
the later digits (`ofRat_exact`). Item 2 is not closed.

Glue probe, for the next attempt: `simp only [letFun] at h` on the unfolded `_Py_dg_dtoa` already
exceeds simp's step limit, so any plan that simplifies or splits the whole unfolded term will fail.
Needed instead: a decomposition lemma stated about `_Py_dg_dtoa` through `show`/`change` on explicit
intermediate values (or a copy of the function split into named pieces in the Pickle module), proven
equal to it by `rfl`.

Item 2, byte-level statement (new, proven): `writerFloatStrBytes_proven` (entry
`marshal-writer-float-str-bytes`, credits `w_float_str`). `w_float_str` writes `len(text) % 256` then
the text with each character reduced modulo 256 (C stores `char`), for every float and writer state,
with no hypothesis on the characters. This drops the `c < 256` hypothesis that `WriterFloats` carries.
It does not prove the text is ASCII; `marshal-writer-float-str` (ASCII) stays open behind
`marshal-dtoa-digits-ascii`, as above.

Glue probe 2 (why it blows up): `_Py_dg_dtoa` is written with `have`s (`let_fun`) whose bound names
(`u`, `ds`, `k0`, `k1`, ...) occur many times in the later body. `split at h` therefore cannot reach the
outer `if`s (it picks the `(2 == 2)` test deep inside), and `dsimp only [letFun]` / `simp only [letFun]`
zeta-reduce every `have`, which copies the bound expressions into each use and exceeds the step limit.
A glue proof must avoid zeta-reducing the whole body: restate the function as a chain of small named
`def`s (front: `u`, `d2b`, `k`; tail: the `bigPath` call) in the Pickle module, prove it equal to
`_Py_dg_dtoa` by `rfl`, and case-split on those.

Glue done (`lean/PyLean/Pickle/Marshal/DtoaGlue.lean`): `_Py_dg_dtoa dd 2 17` restated as small named
pieces (`dU`, `dFront`, `dK`, `dSplit`, `dTail`, `dFull`) and proven equal by `rfl` (`dFull_eq`); the
earlier failure came from splitting the `have` chain. `dtoaDigitsAscii_of : SmallIntPathAscii →
DtoaDigitsAscii` and `writerFloatStr_of_small : SmallIntPathAscii → WriterFloatStr` are proven: the
special, zero and multiple-precision cases (via `dtoaBig_digits_lt`, `limbs32_d2b`,
`dSplit_s2_nonneg`) are closed. The one open fact is now the new entry `marshal-dtoa-smallint-ascii`
(`SmallIntPathAscii`): the small-integer path (be >= 0, k <= 14) of `_Py_dg_dtoa dd 2 17` gives digits
below 128. Item 2 is therefore reduced to that single floating-point statement; it is still open.

Groundwork for `SmallIntPathAscii` (`lean/PyLean/Pickle/Marshal/DtoaMono.lean`, all proven, build
3122 jobs): `ofRat_toRat_mono` (rounding to a double is monotone, from `ofRat_nearest`),
`ofRat_le_rep` and `rep_le_ofRat` (rounding stays within a representable bound), and the exact value
of the finite operations, `toRat_add_of_finite`, `toRat_mul_of_finite`, `toRat_div_of_finite`. These
are the F64 plumbing the small-integer proof needs. Still to do for that proof, in order:
(1) `Rep binary64 n` for integers below 2**53, to use `ofRat_exact` on `L * ds`, `u - L * ds` and
`10 * u1`; (2) the digit loop `smallIntDigits`: with `ds = 10**j` (j <= 14) and `-10 * ds <= u <= 20 * ds`
integer, every digit is at most 20 and the next `u` stays in the same range; (3) the starting bound
`u < 20 * 10**k` from the estimate (`dK`): evaluate the estimate at mantissa 1 for each exponent below 50
(`decide +kernel`) and use monotonicity in the mantissa, with the case `k = k1` or `k1 - 1`.
Item 2 remains open: `marshal-writer-float-str`, `marshal-dtoa-digits-ascii`,
`marshal-dtoa-smallint-ascii`. Budget at this point: $16 of $20.

Step (1) of the list above is done: `rep_int` (`DtoaMono.lean`): every integer with absolute value
below 2**53 is a double (`Rep binary64`), so `ofRat_exact` applies to `L * ds`, `u - L * ds` and
`10 * u1`. Steps (2) and (3) remain; item 2 is still open.

Digit-loop groundwork (`lean/PyLean/Pickle/Marshal/DtoaSmall.lean`, proven): `IV x n` (x finite, equal to
the integer n, |n| < 2**53) with `abs_lt_overflow`, `IV_ofInt`, `IV_mul`, `IV_sub`: exact integer
arithmetic on doubles. Next, for step (2): (a) `rat_le_div` / `rat_div_le` (F*b <= a gives F <= a/b, and
the upper twin; sketched, with `Rat.div_mul_cancel` and `Rat.mul_lt_mul_of_pos_right`); (b)
`trunc_bracket`: F <= p <= C for integers F, C gives F <= truncInt p <= C (`Rat.le_floor_iff`,
`Rat.ceil_le_iff`, `Rat.le_ceil`, `Rat.floor_le`); (c) a division bracket `floor(a/b) <= div x y <= ceil(a/b)`
from `ofRat_le_rep` / `rep_le_ofRat` (no error analysis needed, only monotonicity); (d) the loop invariant
`|u1| <= ds`, `u' = 10 * u1`, digits `<= 48 + 20`. Then step (3). The person extended the budget by $10;
the budget guard still showed the $20 cap when this was written ($18 spent).

Also proven in `DtoaSmall.lean`: `rat_le_div`, `rat_div_le` (items (a) above) and `trunc_bracket`
(item (b)). Left for step (2): the division bracket (c) and the loop invariant (d); then step (3).

Also proven: `div_bracket` (DtoaSmall.lean): for finite integer doubles with `-10 b <= a <= 20 b`, the
computed `x / y` lies between `floor (a / b)` and `ceil (a / b)` and is finite, using only monotonicity
of rounding. With `trunc_bracket` this gives `floor (a / b) <= L <= ceil (a / b)` for the digit
`L = truncInt (u / ds)`. Left: the loop invariant (d) (`|u1| <= ds`, next `u = 10 * u1` exact, digits
`<= 20`) assembled over `smallIntDigits`, then step (3), the starting bound from the estimate.

### Item 2 status at budget exhaustion

Item 2 (`w_float_str` ASCII, unconditional) is **not closed**. Everything except one fact is proven:
the small-integer path of `_Py_dg_dtoa dd 2 17` (`be >= 0`, `k <= 14`) gives digits < 128
(`SmallIntPathAscii`, still `.open`). `DtoaSmall.wip.txt` holds the in-progress digit-loop
invariant `small_digits` (compiles up to one `sorry` in the `succ` case; kept out of `.lean` so the
build and audit stay sorry-free). Remaining: finish `small_digits` (trunc_bracket, `|u1| <= 10^j`,
`IV_mul` by 10, `bumpUp_lt`), prove the starting bound `u < 20*10^k` from `dK`, then close
`SmallIntPathAscii`. Item 6 was not started.

### Item 2 update (budget raised to $30)

`small_digits` is now proven sorry-free (DtoaSmall.lean): from an integer start `n` in
`[-10*10^j, 20*10^j]` every digit the small-integer loop emits is below 128. DtoaStart.lean proves
`smallIntPathAscii_of : SmallStart -> SmallIntPathAscii` and `writerFloatStr_of_start`. The only
remaining gap is `SmallStart`: on the small-integer path `|dd|` is an integer `n <= 20*10^k`. That
needs (a) the d2b value (`b * 2^be = |dd|`), (b) the dFront mantissa in [1,2) with `|dd| < 2^(i1+1)`,
(c) a monotone lower bound on the float estimate `ds` of dtoa.c:2400 (`F64.sub/mul/add` through
`ofRat_toRat_mono`, then kernel evaluation at mantissa 1 for each exponent), and (d) the `u < tens k1`
correction step. Not started.

Note on (a): `D2bSpec` (Binary64/OpenProps.lean) is itself still `.open`, so the d2b value fact has
to be proven from `lo0bits`/`shl32` first. That, with (b)-(d), is the remaining work for item 2.

### Item 2 closed: `w_float_str` output is ASCII, unconditionally

`writerFloatStr_proven : WriterFloatStr` (no digit-code hypothesis), via
`dtoaDigitsAscii_proven` and `smallIntPathAscii_proven`. The last gap was the small-integer path of
`_Py_dg_dtoa dd 2 17`; it is closed without d2b integrality:

* `small_digits2` (DtoaSmall2.lean): invariant `|u| <= 20*10^j`, preserved by every step because
  rounding is monotone and `20`, `L+2`, `2*10^j`, `20*10^j` are representable; each digit is `48+L`
  with `L <= 20`.
* `start_bound` (DtoaBound.lean): `k <= 14` gives `|dd| <= 20*10^k`. The binary64 estimate `ds` of
  dtoa.c:2400 is monotone in the mantissa (`ds_mono`, DtoaEst.lean); its value at mantissa 1 is
  tabulated by the kernel for `4 <= i1 <= 1023` (`dsTable`, `decide +kernel`).
* DtoaFront.lean: bits of `dU` and `dFront` (mantissa in `[1,2)`, `i1 = bexp - 1023`), value bounds
  from the exponent field.
* DtoaFinal.lean: `smallStart_proven`, then the three registry rows become proven.

Superseded: `small_digits` (integer-start version, DtoaSmall.lean) is kept; `D2bSpec` is no longer
needed here. Item 6 (MarshalFloatStrRoundtrip, FormatTextAccurate17) is not started.

### Item 6 (`MarshalFloatStrRoundtrip`, `FormatTextAccurate17`): still open; first foundation step done

Item 6 is not closed. `FloatText.marshalFloatStrRoundtrip_of` still derives
`MarshalFloatStrRoundtrip` only from two unproven statements:
- `StrtodCorrectlyRounded` (Binary64 row `strtod-correctly-rounded`): the full `_Py_dg_strtod`
  correction loop and `bigcomp`, with termination and an error bound. Nothing proven yet.
- `FormatTextAccurate17`: needs `_Py_dg_dtoa` mode 2 correct to 17 digits, which needs `quorem`
  (`QuoremSpec`), `b2d` (`B2dSpec`), `ratio` (`RatioBound`) and a digit-loop error analysis.
  `DtoaFixedCorrect` is mode 3 only and is still open.

Done in this step: `Pickle/Marshal/D2bProof.lean` proves `D2bSpec` (`d2bSpec_proven`) for `d2b`
(dtoa.c:1039-1082): odd integer times a power of two, equal to the float, with the exact bit
count, for normal and denormal inputs. It unfolds the real `d2b` model (`d2b_eq`, `d2b_core`,
`limbs_bits`). The Binary64 row `dtoa-d2b` still shows `.open` because Binary64 files are not
touched in this package; no Pickle registry row was added for it. Next on the ladder: `QuoremSpec`,
`B2dSpec`, `RatioBound`, mode-2 correctness, then `FormatTextAccurate17`; `StrtodCorrectlyRounded` is separate.

Next rung, `QuoremSpec`: found it cannot be proven as stated. The row has no hypothesis that `b`
is trimmed. `Pickle/Marshal/QuoremGap.lean` proves `quoremSpec_untrimmed_refuted : ¬ QuoremSpec`
with `b = [5, 0]`, `S = [2^27]`: `quorem` returns digit 1 and a remainder of 4160749573, above `S`.
This is the model of `cmp` comparing limb counts first, not a CPython bug, since callers keep `b`
trimmed. The corrected statement (trimmed `b`, limbs below 2^32) is the next thing to prove; the
Binary64 row still needs that hypothesis added by whoever owns that file.

`QuoremSpec` rung, corrected statement proven: `Pickle/Marshal/QuoremProof.lean` proves
`quoremSpecFixed_proven : QuoremSpecFixed`. Hypotheses: 32-bit limbs on `b` and `S`,
`b.wds ≤ S.wds` (the guard dtoa.c checks under `#ifdef DEBUG`, `Bug("oversize b in quorem")`, which
is the same condition the `[5,0]` counterexample violates), `2^27 ≤ S.top < 2^28` and
`b.val < 10 * S.val`. Conclusion: `b.val = q * S.val + r.val ∧ r.val < S.val`. The proof unfolds
`quorem`, `quoremSub`, `trimKeep1` and `cmp`, covers the `b.wds < S.wds` early return, both
branches of the first estimate, and the extra subtraction. The Binary64 row `dtoa-quorem` is
untouched and still `.open`. Item 6 is still not closed: `B2dSpec`, `RatioBound`, mode-2
correctness, `FormatTextAccurate17` and `StrtodCorrectlyRounded` remain unproven.

`B2dSpec` rung: also false as stated. `Pickle/Marshal/B2dGap.lean` proves
`b2dSpec_wide_limbs_refuted : ¬ B2dSpec` with limbs `[0, 2^42, 1]`: a limb at or above `2^32` carries
into the exponent field and `b2d` gives biased exponent 2047. A model-level gap (the model's limbs
are `Nat`; C limbs are `ULong`), not a CPython bug. The corrected statement needs `Limbs32` on the
top three limbs, plus a characterization of `hi0bits`.

`B2dSpec` rung, corrected statement proven: `Pickle/Marshal/B2dProof.lean` proves
`b2dSpecFixed_proven : B2dSpecFixed` (no sorry). Hypotheses: the top three limbs `b2d` reads are
below `2^32`. The original `a.val ≠ 0` is not needed, so the statement is stronger. Conclusion:
`(b2d a).1.bexp = 1023 ∧ (b2d a).2 = 32 - hi0bits a.top`. The proof goes through `hi0bits_spec`
(`hi0bits y ≤ 32 ∧ y < 2^(32 - hi0bits y)`, from the four `hiStep`s and the bit-31/bit-30 tests) and
covers all three branches of `b2d` (`k < Ebits`, `k' ≠ 0`, `k' = 0`). The Binary64 row is untouched
and still `.open`. Item 6 is still not closed: `RatioBound`, mode-2 correctness of `_Py_dg_dtoa`,
`FormatTextAccurate17` and `StrtodCorrectlyRounded` remain unproven.

`RatioBound` rung: also false as stated. `Pickle/Marshal/RatioGap.lean` proves
`ratioBound_far_sizes_refuted : ¬ RatioBound` with `a = 2^1280` (41 limbs), `b = 1`: `ratio` adds
`k * Exp_msk1 = 1280 * 2^20` to the high word of `da`, which carries out of the exponent field into the
sign bit, so the result is not near `a / b`. A model-level gap (the C callers keep the operands close in
size), not a CPython bug. The corrected statement needs a bound on `k` (so `1023 + k < 2047`) and then the
2.5-ulp analysis of `b2d` plus one correctly rounded division, which is not started. The Binary64 row is
untouched. Item 6 is still not closed: corrected `RatioBound`, mode-2 correctness, `FormatTextAccurate17`
and `StrtodCorrectlyRounded` remain unproven.

Scope of the corrected `RatioBound` rung (not started in Lean; budget stop). It needs, in order: (1) a
mantissa lemma for `mkWords (Exp_1 ||| X) w1` (`mant = X*2^32 + w1` for `2^20 ≤ X < 2^21`; follows from
`bexp_mk` and `Exp_1 = 1023*2^20`); (2) for each of the three `b2d` branches, `mant (b2d a).1 = T / 2^(e+11)`
where `T` is the top three limbs, which needs disjointness of the `shl32 ... ||| ... / 2^t` pieces;
(3) the `setWord0` exponent shift stays below 2047 under a stated bound on `k`; (4) both operands then are
truncations of `a`, `b` to 53 bits (relative error below `2^-52`), and `F64.div` is correctly rounded
(`div_spec`), giving the 2.5-ulp bound over a quotient in `(1/2, 2)`. Estimated at several hundred lines of
Lean; the remaining budget (about $11 of $40) does not cover it, and the rungs after it (mode-2
correctness, `FormatTextAccurate17`, `StrtodCorrectlyRounded`) are larger still. Item 6 is not closed and
the two Pickle rows stay `.open`.

`RatioBound` rung, step 1 done (`Pickle/Marshal/RatioProof.lean`, proven, no `sorry`): `b2d_mant` shows
that for limbs below `2^32` and a nonzero top limb, `mant (b2d a).1 = T / 2^(43 - hi0bits y)`, where `T` is the
top three limbs as one number, in all three branches of `b2d` (`k < Ebits`, `k' ≠ 0`, `k' = 0`). Supporting
lemmas: `mant_mk`, `shl_or_div`, `shl_or_div3`, `div_top3`. `hi0bits_spec` in `B2dProof.lean` was
strengthened with the lower bound `0 < y → 2^(31 - hi0bits y) ≤ y` (the earlier statement still follows).
Still missing for `RatioBound`: the `setWord0` exponent-shift step with a bound on `k`, and the 2.5-ulp
bound with `div_spec`. Item 6 is still not closed; both Pickle rows stay `.open`.

`RatioBound` rung, step 2 done (`Pickle/Marshal/RatioProof.lean`, proven, no `sorry`): `b2d_form` shows that
`(b2d a).1 = mkWords (Exp_1 ||| X) w1` with `X < 2^21` and `w1 < 2^32` in all three branches; `toRat_of_one`
shows that a double with exponent field `1023` and bits below `2^63` is `dyadic mant (-52)`; `b2d_toRat`
combines them with `b2d_mant`: `(b2d a).1.toRat = dyadic (T / 2^(43 - hi0bits y)) (-52)`, same hypotheses as
`b2d_mant`. Still missing for `RatioBound`: the `setWord0` exponent-shift step with a bound on `k`, and the
2.5-ulp bound with `div_spec` (rational reasoning without Mathlib, the costly part). Item 6 is not closed;
both Pickle rows stay `.open`.

`RatioBound` rung, step 3 done (`Pickle/Marshal/RatioProof.lean`, proven, no `sorry`): `shift_bits`, `shift_bexp`
and `shift_mant` show that `ratio`'s `setWord0 x (word0 x + k * Exp_msk1)` adds `k` to the exponent field and keeps
the fraction (hypotheses: `x.bits < 2^63`, `x.bexp + k < 2047`, and `x.bexp ≠ 0` for the mantissa). Still missing:
the 2.5-ulp bound via `div_spec`, then the three rungs after it. Item 6 is not closed; both Pickle rows stay `.open`.

`RatioBound` rung, step 4 started (`Pickle/Marshal/RatioBound.lean`, proven, no `sorry`, imported and audited):
`ofRat_half_ulp` (a finite `ofRat Q` is within half an ulp of `Q`), `ofRat_lsb_ge` (the same bound at a grid
spacing `pw j ≤ Q`), with helpers `abs_cases'`, `rep_succ`, `rep_pred`. The next lemma, `val_window` (a limb list's
value lies in the interval its top three limbs give), is written but its three-limb case exhausts memory under
`grind`; it is not committed. Not started: `ratio_eq`, then `RatioBoundFixed` (the corrected 2.5-ulp bound, with
limbs below `2^32`, nonzero top limbs and the exponent gap at most 1000 as stated hypotheses). The rungs after it
(mode-2 digit loop, `FormatTextAccurate17`, `StrtodCorrectlyRounded`) are untouched. Audit: 4556 properties,
3866 proven, 594 refuted, 96 open, 0 failing. Item 6 is not closed; both Pickle rows stay `.open`.

Stopped here at about $36 of the $60 cap. Item 6 is not closed; both Pickle rows (`marshal-float-str-roundtrip`,
`marshal-format-text-accurate17`) stay `.open`. Proven and committed on the ladder: `RatioProof.lean`, `RatioBound.lean`
(`ofRat_half_ulp`, `ofRat_lsb_ge`), `B2dProof`, `QuoremProof`, `RatioGap` (`ratioBound_far_sizes_refuted`).
Blocked: `val_window` (limb-window interval for `limbsVal`). Its `[y, n1]` case exhausts memory under 16 GB. Bisecting
the heavy step was inconclusive: the variants were run in parallel, so the memory guard killed whichever ran first. A
fresh attempt should run one variant at a time, or restructure the low-length cases by padding to the general four-limb
form. Not started: `ratio_eq`, `RatioBoundFixed`, mode-2 digit-loop correctness of `_Py_dg_dtoa`, `FormatTextAccurate17`,
`StrtodCorrectlyRounded`. The last rung is by far the largest; `FloatText.marshalFloatStrRoundtrip_of` already derives
`MarshalFloatStrRoundtrip` from it and `FormatTextAccurate17`.

### Update: RatioBound limb-window lemmas proven

`lean/PyLean/Pickle/Marshal/RatioBound.lean` now also holds, sorry-free: `val_window`
(top-three-limb window brackets a bigint within one unit), `val_interval` (the `b2d` mantissa
brackets `Bigint.val`) and `b2d_props`. Still missing for the corrected `RatioBoundFixed`:
`ratio_eq` and the 2.5-ulp bound itself. Item 6 is not closed; both Pickle rows stay `.open`.

### Update: corrected ratio bound proven (`RatioBoundFixed`)

`lean/PyLean/Pickle/Marshal/RatioEq.lean` (sorry-free, builds, audit unchanged at 4556 properties,
0 failing) holds `div_norm`, `ratio_eq`, `quot_core` and `ratio_bound_fixed`: for bigints with
limbs below `2^32`, nonzero top limbs and exponent difference `|K| ≤ 1000`, `ratio a b` is within
`5/2 * 2^lsbExp` of `a.val / b.val`. This is the corrected statement; the unrestricted `RatioBound`
stays refuted by `ratioBound_far_sizes_refuted` (it is not weakened, the new theorem is separate and
registers no row). Remaining rungs: mode-2 digit-loop correctness of `_Py_dg_dtoa`,
`FormatTextAccurate17`, `StrtodCorrectlyRounded` (largest, untouched). Item 6 is not closed; both
Pickle rows stay `.open`.

## Update: `quorem` remainder facts (`QuoremSpecLimbs`)

`QuoremProof.lean` now proves `quoremSpecLimbs_proven`: under the `QuoremSpecFixed` hypotheses,
`quorem b S` also returns a remainder with `Limbs32` limbs and `r.wds ≤ S.wds`. `quoremSpecFixed_proven`
is derived from it. This is the loop-invariant step the mode-2 digit loop `fixedDigits` needs.

Still missing for item 6 (so both Pickle rows stay `.open`): a `TopNz` fact for the remainder,
the `fixedDigits` value invariant with `bumpUp`/`stripTrailingZeros`, the quick path and
`smallIntDigits` (F64 error analysis), the k-estimate/setup, `FormatTextAccurate17`, and
`StrtodCorrectlyRounded` (a Binary64 row). Item 6 is not closed.

## Update: remainder `Normal` and bigint facts for the `fixedDigits` loop

- `QuoremSpecLimbs` now also gives `Normal b → Normal (quorem b S).2`.
- New `Pickle/Marshal/FixedDigitsBig.lean`: for a nonzero `Normal` remainder, `lshift b 1` and
  `multadd b 10 0` stay `Normal` with values `2*b` and `10*b`, and `multadd b 10 0` has at most
  `S.wds` limbs when `S.top < 2^28`. These are the bigint steps of `fixedDigits`
  (dtoa.c:2756-2787).
- No registry row changed. `FormatTextAccurate17` and `marshal-float-str-roundtrip` stay `.open`.
  **Item 6 is not closed.** Still missing: the `fixedDigits` accuracy invariant, the quick and
  small-int digit paths, the k-estimate, and `StrtodCorrectlyRounded` (a Binary64 row).

## Update: `fixedDigits` accuracy (mode-2 bigint digit loop) proven

- New `Pickle/Marshal/FixedDigitsVal.lean`: digit-string values (`dval`, `val10`, `p10`) and
  `strip_val` / `bump_val` (`stripTrailingZeros` keeps the value, `bumpUp` adds one unit in the last place).
- New `Pickle/Marshal/FixedDigitsSpec.lean`: `fixedDigits_spec`. For a `Normal` divisor `S` with top
  limb in `[2^27, 2^28)`, remainder `b < 10*S`, invariant `B0*10^len(s) = 10*dval s*S + b`, and
  `ilim ≥ 1`, any `some r` result has ASCII digits and
  `|val10 r - B0/S * 10^k| ≤ 10^(k+1-ilim) / 2` (the loop's exact exit, round-up with `bumpUp`, and
  round-down with `stripTrailingZeros`, each analysed; the early `b1 = 0` exit is exact). No `sorry`.
- No registry row changed; audit: 4556 properties, 3866 proven, 594 refuted, 96 open, 0 failing.
  **Item 6 is not closed.** Still missing: the quick F64 path and `smallIntDigits`, the k-estimate and
  setup (`B0 < 10*S`, `S.top` range), `FormatTextAccurate17` assembly, and `StrtodCorrectlyRounded`
  (a Binary64 row I may not edit). Both Pickle rows stay `.open`.

## Update: S1 top-limb bounds (rung 3 prerequisite)
`Marshal/S1Top.lean`: `S1_top_bounds` proves `2^27 ≤ S.top < 2^28` for the `dshift`-normalised
divisor of `_Py_dg_dtoa` (lower bound sharpens `S1_top`; the upper bound is new), which is the
shape `fixedDigits_spec` assumes. No registry row changed; item 6 is still NOT closed
(`FormatTextAccurate17` still needs the quick F64 path, the k-estimate, rendering and
`StrtodCorrectlyRounded`, a Binary64 row outside this scope).

## Plan for closing item 6 (user allowed a Pickle-side proof of `StrtodCorrectlyRounded`)
Not started; needs a separate funded session (estimate: thousands of Lean lines). Order:
1. `strtodAbs` entry cases: `nd = 0`, `stripZeros`, `firstDigits`/`rv1` exact (<= 16 digits fit in 2^63), fast path (already `strtodFastPathExact_proven`).
2. `scaleUp`/`scaleDown`: initial `rv2` is within a small number of ulps of the true value, `bc.scale` bookkeeping, `Except` exits (`ovfl`/`undfl`) agree with `ofRat` at the range ends.
3. `strtodStep` one-pass lemmas: `sd2b`/`s2b` values, `bb`, `bd`, `bs` big-integer setup (delta = |rv - x| scaled), `ratio`-based `adjustStep` error bound, `dropDown`/boundary cases.
4. Loop: a decreasing measure (|delta|/ulp) so `strtodLoop` exits within the 64-pass fuel, exit value is the correctly rounded neighbour; `bigcomp` only for nd > 40 (not needed by the marshal round trip, which has <= 17 digits).
5. Restating step 4 as `StrtodCorrectlyRounded` (or a nd <= 17 restriction fed to `marshalFloatStrRoundtrip_of`, which needs a one-line change in FloatText).
6. `FormatTextAccurate17`: k-estimate and `b3 < 10*S`, quick F64 path (`dtoaQuick`/`smallIntDigits`), `PyOS_double_to_string` rendering, 255-byte bound.

## Update: the two exits of `strtodAbs` (`StrtodCorrectlyRounded` slice)
New `Pickle/Marshal/StrtodExits.lean`, imported by `Pickle.lean`, no `sorry`:
- `ofRat_huge` (`overflowLimit ≤ q` rounds to `+inf`) and `ofRat_tiny` (`2q < 2^-1074` rounds to `+0`),
  from the existing `ofRat_cases`/`ofRat_nearest` lemmas.
- Exit equations `scaleUp_ovfl`, `scaleDown_undfl`, `strtodFast_none_of`, and
  `strtodAbs_ovfl`/`strtodAbs_undfl` (what the model returns on those exits).
- Digit bounds `fold_lo`/`fold_hi` and `parsedValue_huge`/`parsedValue_tiny`.
- `strtodAbs_ovfl_correct` (`336 ≤ p.e + p.nd`) and `strtodAbs_undfl_correct` (`p.e + p.nd ≤ -512`):
  the `StrtodCorrectlyRounded` conclusion holds in those two regimes.
- `strtodParse_digits` derives those digit hypotheses from `strtodParse` (every significant digit is a
  decimal digit, and the first is nonzero when `nd > 0`), via `scan_run`; so `strtodAbs_ovfl_of_parse`
  and `strtodAbs_undfl_of_parse` state the two exits for any parse `strtodParse` produced, with no
  digit assumption left. Axioms: `propext`, `Classical.choice`, `Quot.sound` only.
Limits: the whole window `-512 < p.e + p.nd < 336` (every ordinary input) still
needs the correction loop, `bigcomp` and the borderline overflow check. **`StrtodCorrectlyRounded`
and item 6 are NOT closed; both Pickle rows stay `.open`.**

## Update: the Clinger fast path of `strtodAbs` (`StrtodCorrectlyRounded` slice)
New `Pickle/Marshal/StrtodFast.lean`, imported by `Pickle.lean`, no `sorry`, standard axioms only:
- `strtodAbs_fast_correct`: for a parse `strtodParse` produced with `0 < p.nd`, if the digits left after
  `stripZeros` number `i0 ≤ 15` and `e = p.e + (p.nd - i0)` lies in `[-22, 22 + (15 - i0)]`, then
  `(strtodAbs s p).map Prod.fst = some (ofRat (parsedValue s p))`. This covers all three fast-path
  shapes (`e = 0`, one multiply or divide by `tens`, and the two-step multiply for `e > 22`).
- `strtodAbs_nd_zero_correct`: the `p.nd = 0` case (`d0 = ofRat 0`).
- Supporting lemmas: `dfold` (the digit fold) with `dfold_lt/pos/tail/congr`, `stripZeros_spec`,
  `fd_inv` (what `firstDigits` computes), `mul_ofInt`/`add_ofInt` (exact small-integer arithmetic),
  `rv1_val` (the starting `rv` is exactly the digit integer), `fast_value` (`strtodFast` on that
  integer), `mk_shrink`/`mk_grow` (`mkRat` bookkeeping against `parsedValue`).
Limits: this is one slice of the middle window. The scale-up/scale-down paths, the correction loop,
`bigcomp`, the borderline overflow and the denormals are still unproven, and so is the whole
`FormatTextAccurate17` ladder. **`StrtodCorrectlyRounded` and item 6 are NOT closed; both Pickle
rows (`marshal-float-str-roundtrip`, `marshal-format-text-accurate17`) stay `.open`.**
