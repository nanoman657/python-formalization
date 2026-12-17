import PyLean.CoreLibs.Getopt.Model

/-!
Length facts about `do_longs` and `do_shorts` (Lib/getopt.py:155-172, 204-218): each gives back
no more arguments than it was given, so the loops in `Loops.lean` terminate.
-/

namespace PyLean.CoreLibs.Getopt

/-- `do_longs` gives back no more arguments than it was given. It consumes at most one. -/
theorem doLongs_length {opts : List Item} {opt : Str} {longopts args : List Str}
    {opts' : List Item} {args' : List Str}
    (h : doLongs opts opt longopts args = .ok (opts', args')) : args'.length ≤ args.length := by
  unfold doLongs at h
  dsimp only at h
  repeat' split at h
  all_goals first
    | (simp at h; done)
    | (simp only [Except.ok.injEq, Prod.mk.injEq] at h; obtain ⟨-, h2⟩ := h; subst h2; simp_all)
    | (simp only [Except.ok.injEq, Prod.mk.injEq] at h; subst h; simp_all)

/-- `do_shorts` gives back no more arguments than it was given. It consumes at most one. -/
theorem doShorts_length (shortopts : Str) (opts : List Item) (s : Str) (args : List Str)
    {opts' : List Item} {args' : List Str}
    (h : doShorts opts s shortopts args = .ok (opts', args')) : args'.length ≤ args.length := by
  induction s generalizing opts args with
  | nil => simp only [doShorts, Except.ok.injEq, Prod.mk.injEq] at h; obtain ⟨-, h2⟩ := h; subst h2; simp
  | cons c rest ih =>
    unfold doShorts at h
    repeat' split at h
    all_goals first
      | (simp at h; done)
      | exact ih _ _ h
      | (simp only [Except.ok.injEq, Prod.mk.injEq] at h; obtain ⟨-, h2⟩ := h; subst h2; simp_all)
      | (simp only [Except.ok.injEq, Prod.mk.injEq] at h; subst h; simp_all)

end PyLean.CoreLibs.Getopt
