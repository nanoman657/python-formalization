import PyLean.Tier2.CevalSimExtBase

/-!
PyLean.Tier2.CevalSimExt4 — Family 4 opcodes (10 additional opcodes: iterators,
closures/cells, function creation, exception handling) backed directly by
`PyLean.Bytecode.WP.runLoop_*`.
-/

namespace PyLean.Tier2.CevalSimExt

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

/-- Family 4 step function: 10 iterator, closure, function, and exception opcodes. -/
def cevalStepFamily4 (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option CevalStateExt :=
  match P[cs.codeIdx]? with
  | none => none
  | some c =>
      match c.instrs[cs.nextPc]? with
      | none => none
      | some { op, arg, cache } =>
          if !cache.isEmpty then none else
          match op, cs.stack with
          | .GET_ITER, o :: rest =>
              match (getIterStack (stepEnv P om n { op := .GET_ITER, arg := arg } cs.nextPc) c o : RM (List Val)) cs.rt with
              | .ok [iter, idx] rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, rt := rt', stack := idx :: iter :: rest }
              | _ => none
          | .FOR_ITER, idx :: iter :: rest =>
              match (virtualNext (stepEnv P om n { op := .FOR_ITER, arg := arg } cs.nextPc) iter idx : RM (Option (Val × Val))) cs.rt with
              | .ok (some (v, idx')) rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, rt := rt', stack := v :: idx' :: iter :: rest }
              | .ok none rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2 + (arg + 1), rt := rt', stack := idx :: iter :: rest }
              | _ => none
          | .LOAD_DEREF, st =>
              match cs.fast[arg]? with
              | some cell =>
                  match (cellGet cell : RM Val) cs.rt with
                  | .ok v rt' =>
                      if v ≠ .null then
                        some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := v :: st }
                      else none
                  | _ => none
              | none => none
          | .STORE_DEREF, v :: rest =>
              match cs.fast[arg]? with
              | some cell =>
                  match (cellSet cell v : RM Unit) cs.rt with
                  | .ok () rt' =>
                      some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := rest }
                  | _ => none
              | none => none
          | .MAKE_FUNCTION, .code ci :: rest =>
              match P[ci]? with
              | some co =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                                 rt := { cs.rt with heap := cs.rt.heap.push (.func
                                   { code := ci, globals := cs.globals, builtins := cs.builtins,
                                     name := co.name, qualname := co.qualname, version := co.version }) },
                                 stack := .ref cs.rt.heap.size :: rest }
              | none => none
          | .MAKE_CELL, st =>
              match cs.fast[arg]? with
              | some v =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                                 rt := { cs.rt with heap := cs.rt.heap.push (.cell v) },
                                 fast := cs.fast.setIfInBounds arg (.ref cs.rt.heap.size),
                                 stack := st }
              | none => none
          | .PUSH_EXC_INFO, ev :: rest =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                             rt := setExcInfoVal ev cs.rt,
                             stack := ev :: pushExcVal cs.rt :: rest }
          | .CHECK_EXC_MATCH, matchTy :: ev :: rest =>
              match checkExceptTypeValid matchTy cs.rt with
              | .ok () rt1 =>
                  match givenMatches ev 8 matchTy rt1 with
                  | .ok matched rt2 =>
                      some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                                     rt := rt2, stack := .bool matched :: ev :: rest }
                  | _ => none
              | _ => none
          | .POP_EXCEPT, prevExc :: rest =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                             rt := setExcInfoVal (popExcVal prevExc) cs.rt,
                             stack := rest }
          | _, _ => none

theorem cevalStepFamily4_sim (P : Program) (om : ObjModel) (n : Nat)
    (cs cs' : CevalStateExt) (s : St)
    (hrel : CevalRelExt cs s) (hstep : cevalStepFamily4 P om n cs = some cs') :
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepFamily4 at hstep
  cases hc : P[cs.codeIdx]? with
  | none => simp [hc] at hstep
  | some c =>
    have hcs : P[s.regs.frame.code]? = some c := by rw [hcode]; exact hc
    simp only [hc] at hstep
    cases hi : c.instrs[cs.nextPc]? with
    | none => simp [hi] at hstep
    | some ins =>
      have his : c.instrs[s.regs.next]? = some ins := by rw [hnext]; exact hi
      simp only [hi] at hstep
      rcases ins with ⟨op, arg, cache⟩
      by_cases hcache : cache.isEmpty = true
      · simp only [hcache, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hstep
        have hcs0 : cache = [] := List.isEmpty_iff.mp hcache
        subst hcs0
        cases op with
        | GET_ITER =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons o rest =>
            simp only [hs_eq] at hstep
            cases hg : (getIterStack (stepEnv P om n { op := .GET_ITER, arg := arg } cs.nextPc) c o : RM (List Val)) cs.rt with
            | error _ _ => simp [hg] at hstep
            | ok xs rt' =>
              cases xs with
              | nil => simp [hg] at hstep
              | cons iter t1 =>
                cases t1 with
                | nil => simp [hg] at hstep
                | cons idx t2 =>
                  cases t2 with
                  | cons _ _ => simp [hg] at hstep
                  | nil =>
                    simp only [hg, Option.some.injEq] at hstep; subst hstep
                    refine ⟨_, ?_, runLoop_GET_ITER_ok P om n s c arg o iter idx rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hnext, hrt]; exact hg)⟩
                    exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | FOR_ITER =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons idx t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons iter rest =>
              simp only [hs_eq] at hstep
              cases hv : (virtualNext (stepEnv P om n { op := .FOR_ITER, arg := arg } cs.nextPc) iter idx : RM (Option (Val × Val))) cs.rt with
              | error _ _ => simp [hv] at hstep
              | ok res rt' =>
                cases res with
                | none =>
                  simp only [hv, Option.some.injEq] at hstep; subst hstep
                  refine ⟨_, ?_, runLoop_FOR_ITER_done P om n s c arg idx iter rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hnext, hrt]; exact hv)⟩
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
                | some pair =>
                  rcases pair with ⟨v, idx'⟩
                  simp only [hv, Option.some.injEq] at hstep; subst hstep
                  refine ⟨_, ?_, runLoop_FOR_ITER_next P om n s c arg idx iter v idx' rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hnext, hrt]; exact hv)⟩
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | LOAD_DEREF =>
          cases hf : cs.fast[arg]? with
          | none => simp [hf] at hstep
          | some cell =>
            simp only [hf] at hstep
            cases hcg : (cellGet cell : RM Val) cs.rt with
            | error _ _ => simp [hcg] at hstep
            | ok v rt' =>
              simp only [hcg] at hstep
              by_cases hnn : v = .null
              · simp [hnn] at hstep
              · simp only [ne_eq, hnn, not_false_eq_true, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_LOAD_DEREF_ok P om n s c arg cell v rt' hcs his (by rw [hfast]; exact hf) (by rw [hrt]; exact hcg) hnn⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, rfl, hprev⟩
        | STORE_DEREF =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons v rest =>
            simp only [hs_eq] at hstep
            cases hf : cs.fast[arg]? with
            | none => simp [hf] at hstep
            | some cell =>
              simp only [hf] at hstep
              cases hcsg : (cellSet cell v : RM Unit) cs.rt with
              | error _ _ => simp [hcsg] at hstep
              | ok u rt' =>
                cases u
                simp only [hcsg, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_STORE_DEREF_ok P om n s c arg v cell rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hfast]; exact hf) (by rw [hrt]; exact hcsg)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | MAKE_FUNCTION =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons fval rest =>
            cases fval with
            | code ci =>
              simp only [hs_eq] at hstep
              cases hco : P[ci]? with
              | none => simp [hco] at hstep
              | some co =>
                simp only [hco, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_MAKE_FUNCTION_ok P om n s c arg ci co rest hcs his (by rw [hstk, hs_eq]) hco⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hrt], hfast, hown, by simp [hglob, hbuil, hrt], hprev⟩
            | _ => simp [hs_eq] at hstep
        | MAKE_CELL =>
          cases hf : cs.fast[arg]? with
          | none => simp [hf] at hstep
          | some v =>
            simp only [hf, Option.some.injEq] at hstep; subst hstep
            refine ⟨_, ?_, runLoop_MAKE_CELL P om n s c arg v hcs his (by rw [hfast]; exact hf)⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], hstk, by simp [hfast, hrt], hown, by simp [hrt], hprev⟩
        | PUSH_EXC_INFO =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons ev rest =>
            simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
            refine ⟨_, ?_, runLoop_PUSH_EXC_INFO P om n s c arg ev rest hcs his (by rw [hstk, hs_eq])⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hrt], hfast, hown, by simp [hrt], hprev⟩
        | CHECK_EXC_MATCH =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons matchTy t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons ev rest =>
              simp only [hs_eq] at hstep
              cases hval : checkExceptTypeValid matchTy cs.rt with
              | error _ _ => simp [hval] at hstep
              | ok u rt1 =>
                cases u
                simp only [hval] at hstep
                cases hmat : givenMatches ev 8 matchTy rt1 with
                | error _ _ => simp [hmat] at hstep
                | ok matched rt2 =>
                  simp only [hmat, Option.some.injEq] at hstep; subst hstep
                  refine ⟨_, ?_, runLoop_CHECK_EXC_MATCH_ok P om n s c arg matchTy ev matched rest rt1 rt2 hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hval) hmat⟩
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | POP_EXCEPT =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons prevExc rest =>
            simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
            refine ⟨_, ?_, runLoop_POP_EXCEPT P om n s c arg prevExc rest hcs his (by rw [hstk, hs_eq])⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, by simp [hrt], hprev⟩
        | _ => simp at hstep
      · simp [hcache] at hstep

end PyLean.Tier2.CevalSimExt
