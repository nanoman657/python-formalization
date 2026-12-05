---
name: lean-proof-pitfalls
description: Use before writing, fixing or reviewing Lean 4 code in this project (lean/PyLean; Lean 4.35.0 core, no Mathlib), and whenever a proof is slow, times out, or keeps failing on names or tactics. Gives toolchain facts, verified lemma names, patterns for fuel-indexed state-monad models, habits that save build runs, and stop rules for proofs too hard to finish.
---

# Lean in this project

This comes from a review of the `Python/marshal.c` formalization, where one file alone took
54 failing compiles. It keeps what changes an agent's actions: facts about this toolchain,
patterns that worked, and habits that would have saved runs. It leaves out generic advice on
reading Lean errors, and it cannot make a hard proof easier. Section 6 says when to stop
instead. `AGENTS.md` remains the playbook for what to model and prove.

## 1. Each session

```bash
export PATH="$HOME/.elan/bin:$PATH"   # the tool shell does not read ~/.profile
cd lean
lake build PyLean.Some.Module         # build what you import first
lake env lean PyLean/Some/File.lean   # check one file in seconds
```

- A missing or stale `.olean` gives `object file ... does not exist`, or errors about code you
  already changed. Rebuild the imported module before reading the errors.
- To iterate on proofs over a large model, build the model once and import it from a scratch
  file in `scratch/` (gitignored). That brought runs down to about 4 seconds.
- `lake build` replaces the `pydiff` binary. Do not build while a difftest is using it.
- Container setup (elan, the toolchain, CPython 3.15.2) is in `REMOTE_SESSION_SETUP.md`.

## 2. Toolchain facts

| Not available here | Use instead |
|---|---|
| `linarith`, `nlinarith` | `grind` (linear facts over `Rat`, products as atoms); `omega` for `Nat`/`Int` |
| `norm_num` | `decide` for `Nat` facts, `grind` for `Rat` |
| `by_contra` | `refine Classical.byContradiction fun h => ?_` |
| `split_ifs` | `split` on each `if`, with `dsimp only` to inline `have`s |
| `convert` | `rw` with explicit equalities |
| `conv_rhs` | a helper lemma, or `show` the exact form and `rw` |
| `abs_of_nonneg` | `abs_eq_ite` (Binary64) with `Rat.not_lt` |

- `Rat` names that exist (they compile in `Pickle/Marshal`): `Rat.le_trans`, `Rat.le_of_lt`,
  `Rat.not_lt`, `Rat.lt_of_le_of_ne`, `Rat.le_iff_lt_or_eq`, `Rat.mul_nonneg`,
  `Rat.natCast_nonneg` (give its type explicitly), `Rat.mul_le_mul_of_nonneg_left`/`_right`,
  `Rat.mul_lt_mul_of_pos_left`/`_right`.
- Names that do not exist: `Rat.lt_trans`, `Rat.lt_of_lt_of_le`, `Rat.lt_of_le_of_lt`,
  `Rat.lt_or_eq_of_le`, `Rat.eq_or_lt_of_le`, `Rat.le_of_not_lt`, `Rat.neg_nonpos`,
  `List.getLastD_singleton`, `List.dropLast_single`, `StateT.tryCatch`.
- Binary64 lemmas such as `ofRat_nearest`, `ofRat_toRat`, `toRat_inj`, `toRat_neg`,
  `toRat_of_isZero`, `eq_of_fields` and `abs_eq_ite` are in `lean/PyLean/Binary64/Lemmas.lean`.
  Open both `PyLean.Binary64` and `PyLean.Binary64.F64`.
- `autoImplicit` is on, because the lakefile does not disable it. An unqualified type name that
  is not in scope, such as `Bytes`, silently becomes a type variable. Qualify such names
  (`UnicodeObj.Bytes`).
- `open X (a b c)` fails as a whole if one name is not in `X`. Every later use then reports
  `Unknown constant`. Fix the first error, not the cascade.
- Lemmas appended after a file's closing `end <Namespace>` fall outside the namespace.
- The compiler tries to evaluate large literals such as `2 ^ (15 * 0x7FFFFFFF)`. Name the
  bound (`size32Max`) instead of writing it out.
- `grind` tries to evaluate large powers in context (`pw 970`). Prove small numeric facts
  before such hypotheses are introduced.
- The project checks closed concrete data with `decide +kernel`.

## 3. Patterns for fuel-indexed models in state monads

- Mutual `def`s over fuel can compile with well-founded recursion, which is irreducible, so
  `decide` and `rfl` get stuck even on tiny inputs. Add `termination_by structural fuel`.
- `simp` leaves `StateT.run (throw e) s` and `f <$> Except.error e` unreduced. Close them with
  `rfl`, or `<;> rfl` after a split.
- Inside `do`, an `if`, `match` or `let x ← if …` becomes a `have __do_jp` join point, so bind
  lemmas do not match. `dsimp only` inlines it. An `if` distributes over bind only after
  `split` or `by_cases`.
- `unfold f` on a large `do` definition produced a goal over 1,000 lines. `rw [f]` rewrites
  one equation and gave about 400. Follow it with `repeat' split` for one small goal per arm.
- For "two runs of the reader agree" theorems, a simulation worked: one lemma per monad
  construct (bind, `dite`, a `get`-bind under an agreement relation), each primitive proven
  alone, then one mutual induction over fuel driven by a `first | …` macro. See
  `Pickle/Marshal/FileFlag.lean`.

## 4. Slow proofs and timeouts

- A heartbeat timeout is a symptom. The mutual proof in `FileFlag.lean` timed out at 200,000,
  400,000, 2,000,000 and 4,000,000 heartbeats. The cause was failing `exact`/`apply`
  alternatives in a `first | …` block, each of which made `isDefEq` unfold the recursive reader
  before failing.
- What fixed it: wrap each alternative in `with_reducible` so a mismatch fails at once, put
  specific alternatives (induction hypotheses, named lemmas) before generic ones, and move any
  step that needs a definition unfolded into a named lemma.
- Find the cost by bisecting. Stop the proof after `rw`/`dsimp only` and look at the goal's
  size, or stub the other mutual theorems in a scratch copy and probe one.
- `omega` over eight `Int` digits with a `2^63` bound was too slow. Restating the encoding in
  `Nat` on `(x % 2^64).toNat` made it cheap.
- After fixing the cause, remove any raised `maxHeartbeats` and recheck. `FileFlag.lean` still
  sets `maxHeartbeats 2000000`, and whether it is needed has not been tested.

## 5. Habits that save runs

- Probe in batches. Put the `#check`s, small `example`s and side goals you are unsure of in one
  scratch file and compile once. One probe file of five candidate tactics settled which ones
  closed the `Rat` side goals.
- `try` and `first` hide which step failed. Remove `try` while debugging. End an alternative
  that can make progress without closing the goal with `done`.
- To see a remaining goal, end the proof with `done`, which prints it. Do not use `sorry` as a
  placeholder.
- If the same error survives three fixes, stop guessing. Print the goal, or change the
  representation: `cases` a structure and `subst` instead of `rw`, or a named lemma with
  explicit arguments. If edits have scrambled a file's order, rewrite it in dependency order.
- Edit Lean with the editor tool, not a script. Scripted replacements went wrong three times,
  and twice nothing was written, so the next compile tested the old file.
- Watch a background build by a marker you write into its log (`echo exit=$?`), not by
  process name.
- Before proving a statement, read the C source it cites and run it on CPython 3.15.2. In this
  session one theorem held only because the model ran the same reader on both paths. A
  docstring also said `MemoryError` could not happen, when CPython raised it.
- After proving, run `#print axioms` on the final theorem. For a conditional theorem, run the
  model on known inputs to show its hypotheses can hold, so the result is not vacuous.

## 6. When the limit is the proof, not the process

These rules do not make hard proofs easier. They keep a hard proof from turning into a false,
weakened or endless one.

- Some properties are research-sized here, such as correct rounding in `_Py_dg_strtod` and the
  accuracy of 17-digit `dtoa`. Do not start them inside another task. What worked: prove
  everything around the hard part, state it as a named open `Prop`, prove
  `target_of (h : HardProp) : Target`, and check `HardProp` numerically.
- Report such a result as "proven assuming X, which is open". Do not call it proven.
- If a goal has not changed after several rounds of different tactics, leave the entry `.open`
  with a note on what is missing. Do not raise heartbeats, add a hypothesis, or weaken the
  statement to finish.
- Review verdicts written by the model's author are not independent. Say so.
- When a hook repeats the same status with nothing new, do the next unblocked item, or ask once
  for the decision you need. Repeating the status does not move the work.

## 7. Before reporting

1. `lake build && lake env lean Audit.lean` passes. The audit reports old results if the
   build failed.
2. No `sorry`, `admit`, `native_decide`, `bv_decide`, `ofReduceBool`, new axioms,
   `implemented_by` or `@[extern]`.
3. Every registry entry you call proven names a theorem that exists in the build.
4. To regenerate `coverage/registry.tsv`, run `lake env lean Report.lean` from `lean/` into a
   temporary file, compare it, then copy it over. `scripts/update_coverage.sh` writes the file
   directly and commits. `check_coverage.py --prefill` can change other modules' rows, so
   revert any that are not yours.
