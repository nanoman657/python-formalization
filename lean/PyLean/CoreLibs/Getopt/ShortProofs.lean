import PyLean.CoreLibs.Getopt.Statements

/-!
Proofs of `ShortHasArgSpec` (`short_has_arg`, Lib/getopt.py:220-228) and `ShortValues` (`do_shorts`,
Lib/getopt.py:204-218), over the model in `Model.lean`. `shortHasArg` is a walk down `shortopts`
(`findShort`); the two lemmas about `findShort` are the first-occurrence case and the no-match case
of `short_has_arg`.
-/

namespace PyLean.CoreLibs.Getopt

/-- `findShort [c]` finds the first occurrence of `c` (not `:`) in `pre ++ c :: post`, when no letter
of `pre` is `c`: the answer is the class of what follows it (Lib/getopt.py:223-227). -/
theorem findShort_first (c : Char) (hc : c ≠ ':') (pre post : Str) (hpre : ∀ x ∈ pre, x ≠ c) :
    findShort [c] (pre ++ c :: post) = some (shortClass post) := by
  induction pre with
  | nil =>
    simp [findShort, hc, shortClass]
    cases startsWith post (cs ":") <;> cases startsWith post (cs "::") <;> simp
  | cons x pre ih =>
    have hx : x ≠ c := hpre x (by simp)
    have ih' := ih (fun y hy => hpre y (by simp [hy]))
    simp [findShort, Ne.symm hx, ih']

/-- `findShort opt` finds nothing when no non-colon letter of `sh` equals `opt`. -/
theorem findShort_none (opt : Str) : ∀ (sh : Str), (∀ x ∈ sh, opt ≠ [x] ∨ x = ':') →
    findShort opt sh = none
  | [], _ => by simp [findShort]
  | c :: tl, h => by
    have hc := h c (by simp)
    have htl := findShort_none opt tl (fun x hx => h x (by simp [hx]))
    rcases hc with hne | heq
    · have hb : (opt == [c]) = false := beq_eq_false_iff_ne.mpr hne
      simp [findShort, hb, htl]
    · simp [findShort, heq, htl]

theorem shortHasArgSpec_proven : ShortHasArgSpec := by
  refine ⟨fun c pre post hc hpre => ?_, fun opt sh hsh => ?_⟩
  · simp only [shortHasArg, findShort_first c hc pre post hpre]
  · simp only [shortHasArg, findShort_none opt sh hsh]

/-- `do_shorts` (Lib/getopt.py:204-218), one clause per case: a letter with a required value takes the
rest of its cluster, or else the next argument, or else raises; an optional letter at the end of the
cluster gets `''`; a flag gets `''` and the cluster goes on; an error from `short_has_arg` propagates. -/
theorem shortValues_proven : ShortValues := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro opts c rest sh args hsh hne
    simp [doShorts, hsh, hne, HasArg.truthy, List.isEmpty_iff, cs]
  · intro opts c sh a rest hsh
    simp [doShorts, hsh, HasArg.truthy, cs]
  · intro opts c sh args hsh
    simp [doShorts, hsh, HasArg.truthy, cs]
  · intro opts c rest sh args hsh
    simp [doShorts, hsh, HasArg.truthy, cs]
  · intro opts c rest sh args e hsh
    simp [doShorts, hsh]
  · intro opts c sh hsh
    simp [doShorts, hsh, HasArg.truthy, cs]

end PyLean.CoreLibs.Getopt
