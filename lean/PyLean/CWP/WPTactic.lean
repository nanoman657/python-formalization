import PyLean.CWP.WP

/-!
PyLean.CWP.WPTactic — Ultra-fast, kernel-safe `c_wp` tactic over separated `CHeap`.
Splits conjunctions and introduces hypotheses BEFORE `simp`, eliminating
quadratic `simp_all` and `WellFounded.fix` blowups.
-/

namespace PyLean.CWP

/-- Fast, bounded, kernel-safe `c_wp` tactic. -/
macro "c_wp" : tactic => `(tactic|
  (try intros
   try (and_intros <;> (try intros))
   all_goals (
     try (simp (config := { failIfUnchanged := false }) only
            [runCFunc, callCFuncRet, callCFuncHeap, CState.init, c_wp_simp,
             Option.isSome_none, Option.isSome_some,
             Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, ↓reduceIte,
             Bool.not_true, Bool.not_false,
             Bool.not_eq_true', Bool.not_eq_false',
             Bool.and_true, Bool.and_false,
             Bool.or_true, Bool.or_false,
             beq_self_eq_true, bne_self_eq_false,
             ne_eq, not_false_eq_true, reduceCtorEq,
             String.reduceEq, Char.reduceEq] at *)
     try (simp (config := { failIfUnchanged := false }) only
            [*, ↓reduceIte, Bool.false_eq_true, Bool.true_eq_false,
             Bool.not_eq_true', Bool.not_eq_false', Bool.not_true, Bool.not_false,
             c_wp_simp, CHeap.setField,
             Option.isSome_none, Option.isSome_some,
             Option.getD_some, Option.getD_none,
             reduceCtorEq, String.reduceEq, Char.reduceEq])
     try (first | rfl | assumption | omega | decide))))

end PyLean.CWP
