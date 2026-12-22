import PyLean.CWP.WPExt

/-!
PyLean.CWP.WPLoop — Extended `c_wp_loop` tactic supporting:
  - Per-branch `let`-bound `defaultCEnv` chains
  - `CVal.*.injEq` reduction for switch/if hypotheses
  - Double `switchStep_of_not_mem` rewriting for nested `switch` inside `if`
  - Safe bounded loop unfolding via `execStmt_while_succ` on `fuel + 2`

Lives in its own module so `WPExt` and `CWave1..22` do not need to be rebuilt.
-/

namespace PyLean.CWP

/-- Extended bounded kernel-safe C-WP tactic with loop-step unfolding, `CVal`
injectivity, and nested `switchStep_of_not_mem` discharge. -/
macro "c_wp_loop" : tactic => `(tactic|
  (repeat (any_goals (first | (apply And.intro) | (intro)))
   all_goals (
     try intros
     -- Phase 1: normalize hypotheses & zeta-unfold `let s_k` WITHOUT unfolding `runCFunc`/`execStmt_while_succ`
     try (simp (config := { failIfUnchanged := false, zetaDelta := true }) only
            [c_wp_simp,
             CVal.int.injEq, CVal.ptr.injEq, CVal.bool.injEq, CVal.str.injEq,
             Option.isSome_none, Option.isSome_some,
             Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, ↓reduceIte,
             Bool.not_true, Bool.not_false,
             Bool.not_eq_true', Bool.not_eq_false',
             Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and,
             Bool.or_true, Bool.or_false, Bool.true_or, Bool.false_or,
             and_true, true_and, and_false, false_and,
             or_true, true_or, or_false, false_or,
             beq_self_eq_true, bne_self_eq_false,
             ne_eq, not_false_eq_true, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq] at *)
     -- Phase 2: unfold `runCFunc`/`execStmt_while_succ` WITH `*` active so `↓reduceIte` prunes dead branches/loops on the fly
     try (simp (config := { failIfUnchanged := false }) only
            [*, runCFunc, callCFuncRet, callCFuncHeap, CState.init,
             c_wp_simp, execStmt_while_succ, CHeap.setField,
             CVal.int.injEq, CVal.ptr.injEq, CVal.bool.injEq, CVal.str.injEq,
             Option.isSome_none, Option.isSome_some,
             Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, ↓reduceIte,
             Bool.not_true, Bool.not_false,
             Bool.not_eq_true', Bool.not_eq_false',
             Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and,
             Bool.or_true, Bool.or_false, Bool.true_or, Bool.false_or,
             and_true, true_and, and_false, false_and,
             or_true, true_or, or_false, false_or,
             beq_self_eq_true, bne_self_eq_false,
             ne_eq, not_false_eq_true, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq])
     try (rw [switchStep_of_not_mem (hno := by assumption)])
     try (simp (config := { failIfUnchanged := false }) only
            [*, ↓reduceIte, ne_eq, c_wp_simp, execStmt_while_succ,
             Option.isSome_none, Option.isSome_some, Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq])
     try (rw [switchStep_of_not_mem (hno := by assumption)])
     try (simp (config := { failIfUnchanged := false }) only
            [*, ↓reduceIte, ne_eq, c_wp_simp, execStmt_while_succ,
             Option.isSome_none, Option.isSome_some, Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq])
     try (first
       | rfl
       | assumption
       | contradiction
       | (simp (config := { failIfUnchanged := false }) only
            [*, Bool.false_eq_true, Bool.true_eq_false, reduceCtorEq,
             Int.reduceEq, Int.reduceBEq, Nat.reduceBEq] at *; contradiction)
       | omega
       | decide
       | (split <;>
          simp (config := { failIfUnchanged := false }) only
            [*, ↓reduceIte, ne_eq, c_wp_simp, execStmt_while_succ,
             Option.isSome_none, Option.isSome_some, Option.getD_some, Option.getD_none,
             Bool.false_eq_true, Bool.true_eq_false, reduceCtorEq,
             String.reduceEq, Char.reduceEq, Int.reduceEq, Int.reduceBEq, Nat.reduceBEq] <;>
          (first | rfl | assumption | contradiction | omega | decide))))))

end PyLean.CWP
