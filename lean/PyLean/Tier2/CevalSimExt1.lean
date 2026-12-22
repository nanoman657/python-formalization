import PyLean.Tier2.CevalSimExtBase

/-!
PyLean.Tier2.CevalSimExt1 — Family 1 opcodes (12 additional opcodes: stack,
control flow, locals, loop markers, caller-return) backed directly by
`PyLean.Bytecode.WP.runLoop_*`.
-/

namespace PyLean.Tier2.CevalSimExt

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

/-- Helper to split `xs` at index `k`: returns `(prefix, elem, suffix)` iff `k < xs.length`. -/
def splitAtIdx (xs : List Val) (k : Nat) : Option (List Val × Val × List Val) :=
  match k, xs with
  | 0, b :: rest => some ([], b, rest)
  | k' + 1, x :: rest =>
      (splitAtIdx rest k').map fun (p, b, s) => (x :: p, b, s)
  | _, [] => none

theorem splitAtIdx_sound :
    ∀ (xs : List Val) (k : Nat) (p : List Val) (b : Val) (rest : List Val),
      splitAtIdx xs k = some (p, b, rest) → xs = p ++ b :: rest ∧ p.length = k
  | [], _, _, _, _, h => by simp [splitAtIdx] at h
  | x :: xs, 0, p, b, rest, h => by
      simp only [splitAtIdx, Option.some.injEq, Prod.mk.injEq] at h
      rcases h with ⟨rfl, rfl, rfl⟩
      exact ⟨rfl, rfl⟩
  | x :: xs, k' + 1, p, b, rest, h => by
      simp only [splitAtIdx] at h
      cases h1 : splitAtIdx xs k' with
      | none => simp [h1] at h
      | some triple =>
          rcases triple with ⟨p', b', r'⟩
          simp only [h1, Option.map_some, Option.some.injEq, Prod.mk.injEq] at h
          rcases h with ⟨rfl, rfl, rfl⟩
          obtain ⟨heq, hlen⟩ := splitAtIdx_sound xs k' p' b' r' h1
          exact ⟨by simp [heq], by simp [hlen]⟩

/-- Family 1 step function: 12 stack/control/local/loop-marker/return opcodes. -/
def cevalStepFamily1 (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option CevalStateExt :=
  match P[cs.codeIdx]? with
  | none => none
  | some c =>
      match c.instrs[cs.nextPc]? with
      | none => none
      | some { op, arg, cache } =>
          if !cache.isEmpty then none else
          match op, cs.stack with
          | .RETURN_VALUE, v :: _ =>
              match cs.prev with
              | caller :: prevRest =>
                  if cs.owner == .thread then
                    some { codeIdx := caller.code
                           funcobj := caller.funcobj
                           globals := caller.globals
                           builtins := caller.builtins
                           locals := caller.locals
                           ip := caller.instrPtr
                           returnOffset := caller.returnOffset
                           nextPc := caller.instrPtr + caller.returnOffset
                           stack := v :: caller.stack
                           fast := caller.fast
                           owner := caller.owner
                           rt := { cs.rt with pyRecursionRemaining := cs.rt.pyRecursionRemaining + 1 }
                           prev := prevRest }
                  else none
              | [] => none
          | .LOAD_COMMON_CONSTANT, st =>
              (commonConstVal arg).map fun v =>
                { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := v :: st }
          | .COPY, st =>
              if arg = 0 then none
              else (splitAtIdx st (arg - 1)).map fun (top, b, rest) =>
                { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := b :: top ++ b :: rest }
          | .SWAP, t :: tail =>
              if arg < 2 then none
              else (splitAtIdx tail (arg - 2)).map fun (mid, b, rest) =>
                { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := b :: mid ++ t :: rest }
          | .IS_OP, r :: l :: rest =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                             stack := .bool (((if pyIs cs.rt l r then 1 else 0) ^^^ arg) != 0) :: rest }
          | .POP_JUMP_IF_NONE, v :: rest =>
              some { cs with ip := cs.nextPc, nextPc := condJumpNext c cs.nextPc arg (v == .none), stack := rest }
          | .POP_JUMP_IF_NOT_NONE, v :: rest =>
              some { cs with ip := cs.nextPc, nextPc := condJumpNext c cs.nextPc arg (!(v == .none)), stack := rest }
          | .END_FOR, _ :: rest =>
              some { cs with nextPc := cs.nextPc + 1, stack := rest }
          | .POP_ITER, _ :: _ :: rest =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := rest }
          | .JUMP_BACKWARD, st =>
              if cs.rt.pendingExc == .null then
                some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2 - arg, stack := st }
              else none
          | .JUMP_BACKWARD_NO_INTERRUPT, st =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1 - arg, stack := st }
          | .DELETE_FAST, st =>
              match cs.fast[arg]? with
              | some v =>
                  if (v == .null) == false then
                    some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                                   fast := cs.fast.setIfInBounds arg .null, stack := st }
                  else none
              | none => none
          | _, _ => none

theorem cevalStepFamily1_sim (P : Program) (om : ObjModel) (n : Nat)
    (cs cs' : CevalStateExt) (s : St)
    (hrel : CevalRelExt cs s) (hstep : cevalStepFamily1 P om n cs = some cs') :
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepFamily1 at hstep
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
        | RETURN_VALUE =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons v rest =>
            cases hpv : cs.prev with
            | nil => simp [hs_eq, hpv] at hstep
            | cons caller prevRest =>
              by_cases ho : (cs.owner == .thread) = true
              · simp only [hs_eq, hpv, ho, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                have ho' : s.regs.frame.owner = .thread := by rw [hown]; simpa using ho
                refine ⟨_, ?_, runLoop_RETURN_VALUE_caller P om n s c arg v rest caller prevRest hcs his (by rw [hstk, hs_eq]) (by rw [hprev, hpv]) ho'⟩
                exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, by simp [hrt], rfl⟩
              · simp [hs_eq, hpv, ho] at hstep
        | LOAD_COMMON_CONSTANT =>
          cases hv : commonConstVal arg with
          | none => simp [hv] at hstep
          | some v =>
            simp only [hv, Option.map_some, Option.some.injEq] at hstep; subst hstep
            refine ⟨_, ?_, runLoop_LOAD_COMMON_CONSTANT P om n s c arg v hcs his hv⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, hrt, hprev⟩
        | COPY =>
          by_cases ha : arg = 0
          · simp [ha] at hstep
          · simp only [ha, ↓reduceIte] at hstep
            cases hsp : splitAtIdx cs.stack (arg - 1) with
            | none => simp [hsp] at hstep
            | some triple =>
              rcases triple with ⟨top, b, rest⟩
              simp only [hsp, Option.map_some, Option.some.injEq] at hstep; subst hstep
              obtain ⟨heq, hlen⟩ := splitAtIdx_sound cs.stack (arg - 1) top b rest hsp
              refine ⟨_, ?_, runLoop_COPY P om n s c arg top b rest hcs his (by rw [hstk, heq]) (by omega)⟩
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
        | SWAP =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons t tail =>
            by_cases ha : arg < 2
            · simp [hs_eq, ha] at hstep
            · simp only [hs_eq, ha, ↓reduceIte] at hstep
              cases hsp : splitAtIdx tail (arg - 2) with
              | none => simp [hsp] at hstep
              | some triple =>
                rcases triple with ⟨mid, b, rest⟩
                simp only [hsp, Option.map_some, Option.some.injEq] at hstep; subst hstep
                obtain ⟨heq, hlen⟩ := splitAtIdx_sound tail (arg - 2) mid b rest hsp
                refine ⟨_, ?_, runLoop_SWAP P om n s c arg t b mid rest hcs his (by rw [hstk, hs_eq, heq]; simp) (by omega)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
        | IS_OP =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons r tail =>
            cases tail with
            | nil => simp [hs_eq] at hstep
            | cons l rest =>
              simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
              refine ⟨_, ?_, runLoop_IS_OP P om n s c arg l r rest hcs his (by rw [hstk, hs_eq])⟩
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hrt], hfast, hown, hrt, hprev⟩
        | POP_JUMP_IF_NONE =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons v rest =>
            simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
            refine ⟨_, ?_, runLoop_POP_JUMP_IF_NONE P om n s c arg v rest hcs his (by rw [hstk, hs_eq])⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
        | POP_JUMP_IF_NOT_NONE =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons v rest =>
            simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
            refine ⟨_, ?_, runLoop_POP_JUMP_IF_NOT_NONE P om n s c arg v rest hcs his (by rw [hstk, hs_eq])⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
        | END_FOR =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons v rest =>
            simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
            refine ⟨_, ?_, runLoop_END_FOR P om n s c arg v rest hcs his (by rw [hstk, hs_eq])⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
        | POP_ITER =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons a tail =>
            cases tail with
            | nil => simp [hs_eq] at hstep
            | cons b rest =>
              simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
              refine ⟨_, ?_, runLoop_POP_ITER P om n s c arg a b rest hcs his (by rw [hstk, hs_eq])⟩
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
        | JUMP_BACKWARD =>
          by_cases hp : (cs.rt.pendingExc == .null) = true
          · simp only [hp, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
            have hp' : s.regs.rt.pendingExc = .null := by rw [hrt]; simpa using hp
            refine ⟨_, ?_, runLoop_JUMP_BACKWARD P om n s c arg hcs his hp'⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], hstk, hfast, hown, hrt, hprev⟩
          · simp [hp] at hstep
        | JUMP_BACKWARD_NO_INTERRUPT =>
          simp only [Option.some.injEq] at hstep; subst hstep
          refine ⟨_, ?_, runLoop_JUMP_BACKWARD_NO_INTERRUPT P om n s c arg hcs his⟩
          exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], hstk, hfast, hown, hrt, hprev⟩
        | DELETE_FAST =>
          cases hf : cs.fast[arg]? with
          | none => simp [hf] at hstep
          | some v =>
            simp only [hf] at hstep
            by_cases hnn : (v == .null) = false
            · simp only [hnn, beq_self_eq_true, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
              refine ⟨_, ?_, runLoop_DELETE_FAST P om n s c arg v hcs his (by rw [hfast]; exact hf) hnn⟩
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], hstk, by simp [hfast], hown, hrt, hprev⟩
            · simp [hnn] at hstep
        | _ => simp at hstep
      · simp [hcache] at hstep

end PyLean.Tier2.CevalSimExt
