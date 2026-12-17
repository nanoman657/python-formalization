import PyLean.CoreLibs.Getopt.Statements

/-!
Proof of `GnuIsGetopt` (`gnu_getopt`, Lib/getopt.py:94-153). With `+` in front of `shortopts`, or with
POSIXLY_CORRECT set and neither `-` nor `+` in front, the mode is `all_options_first` without
`return_in_order` (Lib/getopt.py:117-128). In that mode the loop of `gnu_getopt` (Lib/getopt.py:130-151)
does what the loop of `getopt` does (Lib/getopt.py:83-92), argument by argument (`gnuLoop_plus_aux`).
-/

namespace PyLean.CoreLibs.Getopt

/-- An argument that starts with `--` starts with `-`, and it is not the lone `-`. -/
theorem startsWith_dashdash {a : Str} (h : startsWith a (cs "--") = true) :
    startsWith a (cs "-") = true ∧ a ≠ cs "-" := by
  unfold startsWith at h ⊢
  rw [List.isPrefixOf_iff_prefix] at h
  have hl := h.length_le
  refine ⟨?_, fun heq => ?_⟩
  · rw [List.isPrefixOf_iff_prefix]
    exact (show cs "-" <+: cs "--" from ⟨['-'], rfl⟩).trans h
  · rw [heq] at hl
    exact absurd hl (by decide)

/-- `flushProg` with `return_in_order` off and no program arguments pending does nothing
(Lib/getopt.py:136, 141: the flush happens only with `return_in_order`). -/
theorem flushProg_fst_nil (opts : List Item) : (flushProg false opts []).fst = opts := by
  simp [flushProg]

theorem flushProg_snd_nil (opts : List Item) : (flushProg false opts []).snd = [] := by
  simp [flushProg]

/-- With `all_options_first` and without `return_in_order`, `gnu_getopt`'s loop on `args` (with the
`prog_args` list empty) is `getopt`'s loop on `args`. Induction on the length of `args`: each `do_longs`
or `do_shorts` gives back no more arguments than it was given (`doLongs_length`, `doShorts_length`). -/
theorem gnuLoop_plus_aux (sh : Str) (lo : List Str) (n : Nat) :
    ∀ (args : List Str) (opts : List Item), args.length ≤ n →
      gnuLoop sh lo true false opts [] args = getoptLoop sh lo opts args := by
  induction n with
  | zero =>
    intro args opts hn
    cases args with
    | nil => rw [gnuLoop.eq_1, getoptLoop.eq_1]
    | cons a rest => simp at hn
  | succ n ih =>
    intro args opts hn
    cases args with
    | nil => rw [gnuLoop.eq_1, getoptLoop.eq_1]
    | cons a rest =>
      have hrest : rest.length ≤ n := by simp only [List.length_cons] at hn; omega
      rw [gnuLoop.eq_def, getoptLoop.eq_def]
      dsimp only
      rw [flushProg_fst_nil, flushProg_snd_nil]
      by_cases h1 : a = cs "--"
      · subst h1
        have hsw : (startsWith (cs "--") (cs "-") && cs "--" != cs "-") = true := by decide
        simp [hsw]
      · have h1' : (a == cs "--") = false := beq_eq_false_iff_ne.mpr h1
        by_cases h2 : startsWith a (cs "--") = true
        · obtain ⟨h3, h4⟩ := startsWith_dashdash h2
          have hsw : (startsWith a (cs "-") && a != cs "-") = true := by simp [h3, h4]
          simp only [h1', h2, hsw, Bool.false_eq_true, ite_false, ite_true]
          rcases hd : doLongs opts (List.drop 2 a) lo rest with e | ⟨opts', args'⟩
          · rfl
          · have hl := doLongs_length hd
            exact ih args' opts' (by omega)
        · have h2' : startsWith a (cs "--") = false := by simpa using h2
          by_cases h3 : (startsWith a (cs "-") && a != cs "-") = true
          · simp only [h1', h2', h3, Bool.false_eq_true, ite_false, ite_true]
            rcases hd : doShorts opts (List.drop 1 a) sh rest with e | ⟨opts', args'⟩
            · rfl
            · have hl := doShorts_length sh opts (List.drop 1 a) rest hd
              exact ih args' opts' (by omega)
          · simp only [h1', h2', h3, Bool.false_eq_true, ite_false]
            simp

/-- The loop of `gnu_getopt` in the `+` mode is the loop of `getopt`, for any arguments. -/
theorem gnuLoop_plus_eq (sh : Str) (lo : List Str) (opts : List Item) (args : List Str) :
    gnuLoop sh lo true false opts [] args = getoptLoop sh lo opts args :=
  gnuLoop_plus_aux sh lo args.length args opts (Nat.le_refl _)

/-- `gnuMode` with a leading `+` (Lib/getopt.py:122-124). -/
theorem gnuMode_plus (s : Str) (env : Option Str) : gnuMode ('+' :: s) env = (s, false, true) := rfl

/-- `gnuMode` with neither `-` nor `+` in front (Lib/getopt.py:125-128). -/
theorem gnuMode_plain (s : Str) (env : Option Str) (h1 : startsWith s (cs "-") = false)
    (h2 : startsWith s (cs "+") = false) : gnuMode s env = (s, false, envTruthy env) := by
  unfold gnuMode
  simp [h1, h2]

/-- `gnu_getopt` is `getopt` in the `+` mode, for any environment, and in the POSIXLY_CORRECT mode for
`shortopts` with neither `-` nor `+` in front (Lib/getopt.py:94-153). -/
theorem gnuIsGetopt_proven : GnuIsGetopt := by
  refine ⟨fun args s lo env => ?_, fun args s lo env h1 h2 h3 => ?_⟩
  · unfold gnuGetopt getopt
    rw [gnuMode_plus]
    exact gnuLoop_plus_eq s (normLongopts lo) [] args
  · unfold gnuGetopt getopt
    rw [gnuMode_plain s env h1 h2, h3]
    exact gnuLoop_plus_eq s (normLongopts lo) [] args

end PyLean.CoreLibs.Getopt
