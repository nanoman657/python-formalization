import PyLean.Registry
import PyLean.Bytecode.WP
import PyLean.Tier2.CevalSim

/-!
PyLean.Tier2.CevalSimExtBase — Extended C-level `_PyEval_EvalFrameDefault` state
and core 25-opcode lockstep simulation preserving all 10 `Frame` fields (including
`funcobj`, `locals`, `returnOffset`) without modifying `CevalSim.lean`.
-/

namespace PyLean.Tier2.CevalSimExt

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Tier2.CevalSim

/-- Extended C-level frame state mirroring all 10 fields of `Frame` plus `next`, `rt`, `prev`, `stack`. -/
structure CevalStateExt where
  codeIdx : Nat
  funcobj : Val
  globals : Val
  builtins : Val
  locals : Val
  ip : Nat
  returnOffset : Nat
  nextPc : Nat
  stack : List Val
  fast : Array Val
  owner : FrameOwner
  rt : Rt
  prev : List Frame

/-- Project an extended state to `CevalSim.CevalState`. -/
def CevalStateExt.toCore (cs : CevalStateExt) : CevalState :=
  { codeIdx := cs.codeIdx
    ip := cs.ip
    nextPc := cs.nextPc
    stack := cs.stack
    fast := cs.fast
    globals := cs.globals
    builtins := cs.builtins
    owner := cs.owner
    rt := cs.rt
    prev := cs.prev }

/-- Embed an updated `CevalSim.CevalState` back into `CevalStateExt`. -/
def CevalStateExt.ofCore (cs : CevalStateExt) (c' : CevalState) : CevalStateExt :=
  { cs with
    codeIdx := c'.codeIdx
    ip := c'.ip
    nextPc := c'.nextPc
    stack := c'.stack
    fast := c'.fast
    globals := c'.globals
    builtins := c'.builtins
    owner := c'.owner
    rt := c'.rt
    prev := c'.prev }

/-- Full simulation relation linking `CevalStateExt` to `PyLean.Bytecode.St`. -/
def CevalRelExt (cs : CevalStateExt) (s : St) : Prop :=
  s.regs.frame.code = cs.codeIdx ∧
  s.regs.frame.funcobj = cs.funcobj ∧
  s.regs.frame.globals = cs.globals ∧
  s.regs.frame.builtins = cs.builtins ∧
  s.regs.frame.locals = cs.locals ∧
  s.regs.frame.instrPtr = cs.ip ∧
  s.regs.frame.returnOffset = cs.returnOffset ∧
  s.regs.next = cs.nextPc ∧
  s.stack = cs.stack ∧
  s.regs.frame.fast = cs.fast ∧
  s.regs.frame.owner = cs.owner ∧
  s.regs.rt = cs.rt ∧
  s.regs.prev = cs.prev

/-- Lift `CevalSim.cevalStepC` (25 core opcodes) directly over `CevalStateExt`. -/
def cevalStepCoreExt (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option CevalStateExt :=
  (cevalStepC P om n cs.toCore).map cs.ofCore

/-- Single-step bisimulation for all 25 core opcodes, preserving all 13 `CevalRelExt` fields. -/
theorem cevalStepCoreExt_sim (P : Program) (om : ObjModel) (n : Nat)
    (cs cs' : CevalStateExt) (s : St)
    (hrel : CevalRelExt cs s) (hstep : cevalStepCoreExt P om n cs = some cs') :
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepCoreExt at hstep
  cases hcore : cevalStepC P om n cs.toCore with
  | none => simp [hcore] at hstep
  | some c' =>
    simp only [hcore, Option.map_some, Option.some.injEq] at hstep; subst hstep
    unfold cevalStepC at hcore
    dsimp only [CevalStateExt.toCore] at hcore
    cases hc : P[cs.codeIdx]? with
    | none => simp [hc] at hcore
    | some c =>
      have hcs : P[s.regs.frame.code]? = some c := by rw [hcode]; exact hc
      simp only [hc] at hcore
      cases hi : c.instrs[cs.nextPc]? with
      | none => simp [hi] at hcore
      | some ins =>
        have his : c.instrs[s.regs.next]? = some ins := by rw [hnext]; exact hi
        simp only [hi] at hcore
        rcases ins with ⟨op, arg, cache⟩
        by_cases hcache : cache.isEmpty = true
        · simp only [hcache, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hcore
          have hcs0 : cache = [] := List.isEmpty_iff.mp hcache
          subst hcs0
          cases op with
          | NOP =>
            simp only [Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
            refine ⟨_, ?_, runLoop_NOP P om n s c arg hcs his⟩
            dsimp only [CevalRelExt, CevalStateExt.ofCore]
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], hstk, hfast, hown, hrt, hprev⟩
          | NOT_TAKEN =>
            simp only [Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
            refine ⟨_, ?_, runLoop_NOT_TAKEN P om n s c arg hcs his⟩
            dsimp only [CevalRelExt, CevalStateExt.ofCore]
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], hstk, hfast, hown, hrt, hprev⟩
          | RESUME =>
            by_cases hp : (cs.rt.pendingExc == .null) = true
            · simp only [hp, ↓reduceIte, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              have hp' : s.regs.rt.pendingExc = .null := by rw [hrt]; simpa using hp
              refine ⟨_, ?_, runLoop_RESUME P om n s c arg hcs his hp'⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], hstk, hfast, hown, hrt, hprev⟩
            · simp [hp] at hcore
          | POP_TOP =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons v rest =>
              simp only [hs_eq, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              refine ⟨_, ?_, runLoop_POP_TOP P om n s c arg v rest hcs his (by rw [hstk, hs_eq])⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
          | PUSH_NULL =>
            simp only [Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
            refine ⟨_, ?_, runLoop_PUSH_NULL P om n s c arg hcs his⟩
            dsimp only [CevalRelExt, CevalStateExt.ofCore]
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, hrt, hprev⟩
          | LOAD_FAST =>
            cases hf : cs.fast[arg]? with
            | none => simp [hf] at hcore
            | some v =>
              simp only [hf, Option.map_some, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              refine ⟨_, ?_, runLoop_LOAD_FAST P om n s c arg v hcs his (by rw [hfast]; exact hf)⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, hrt, hprev⟩
          | LOAD_FAST_BORROW =>
            cases hf : cs.fast[arg]? with
            | none => simp [hf] at hcore
            | some v =>
              simp only [hf, Option.map_some, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              refine ⟨_, ?_, runLoop_LOAD_FAST_BORROW P om n s c arg v hcs his (by rw [hfast]; exact hf)⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, hrt, hprev⟩
          | LOAD_FAST_CHECK =>
            cases hf : cs.fast[arg]? with
            | none => simp [hf] at hcore
            | some v =>
              simp only [hf] at hcore
              cases hnn : (v == .null) with
              | true => simp [hnn] at hcore
              | false =>
                simp only [hnn, Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                refine ⟨_, ?_, runLoop_LOAD_FAST_CHECK P om n s c arg v hcs his (by rw [hfast]; exact hf) hnn⟩
                dsimp only [CevalRelExt, CevalStateExt.ofCore]
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, hrt, hprev⟩
          | LOAD_FAST_AND_CLEAR =>
            cases hf : cs.fast[arg]? with
            | none => simp [hf] at hcore
            | some v =>
              simp only [hf, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              refine ⟨_, ?_, runLoop_LOAD_FAST_AND_CLEAR P om n s c arg v hcs his (by rw [hfast]; exact hf)⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], by simp [hfast], hown, hrt, hprev⟩
          | LOAD_FAST_LOAD_FAST =>
            cases hf1 : cs.fast[arg >>> 4]? with
            | none => simp [hf1] at hcore
            | some v1 =>
              cases hf2 : cs.fast[arg &&& 15]? with
              | none => simp [hf1, hf2] at hcore
              | some v2 =>
                simp only [hf1, hf2, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                refine ⟨_, ?_, runLoop_LOAD_FAST_LOAD_FAST P om n s c arg v1 v2 hcs his (by rw [hfast]; exact hf1) (by rw [hfast]; exact hf2)⟩
                dsimp only [CevalRelExt, CevalStateExt.ofCore]
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, hrt, hprev⟩
          | LOAD_FAST_BORROW_LOAD_FAST_BORROW =>
            cases hf1 : cs.fast[arg >>> 4]? with
            | none => simp [hf1] at hcore
            | some v1 =>
              cases hf2 : cs.fast[arg &&& 15]? with
              | none => simp [hf1, hf2] at hcore
              | some v2 =>
                simp only [hf1, hf2, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                refine ⟨_, ?_, runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW P om n s c arg v1 v2 hcs his (by rw [hfast]; exact hf1) (by rw [hfast]; exact hf2)⟩
                dsimp only [CevalRelExt, CevalStateExt.ofCore]
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, hrt, hprev⟩
          | STORE_FAST =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons v rest =>
              simp only [hs_eq, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              refine ⟨_, ?_, runLoop_STORE_FAST P om n s c arg v rest hcs his (by rw [hstk, hs_eq])⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, by simp [hfast], hown, hrt, hprev⟩
          | STORE_FAST_LOAD_FAST =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons v rest =>
              simp only [hs_eq] at hcore
              cases hf2 : (cs.fast.setIfInBounds (arg >>> 4) v)[arg &&& 15]? with
              | none => simp [hf2] at hcore
              | some v2 =>
                simp only [hf2, Option.map_some, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                refine ⟨_, ?_, runLoop_STORE_FAST_LOAD_FAST P om n s c arg v v2 rest hcs his (by rw [hstk, hs_eq]) (by rw [hfast]; exact hf2)⟩
                dsimp only [CevalRelExt, CevalStateExt.ofCore]
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, by simp [hfast], hown, hrt, hprev⟩
          | STORE_FAST_STORE_FAST =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons x tail =>
              cases tail with
              | nil => simp [hs_eq] at hcore
              | cons y rest =>
                simp only [hs_eq, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                refine ⟨_, ?_, runLoop_STORE_FAST_STORE_FAST P om n s c arg x y rest hcs his (by rw [hstk, hs_eq])⟩
                dsimp only [CevalRelExt, CevalStateExt.ofCore]
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, by simp [hfast], hown, hrt, hprev⟩
          | LOAD_CONST =>
            cases hk : c.consts[arg]? with
            | none => simp [hk] at hcore
            | some k =>
              simp only [hk, Option.map_some, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              refine ⟨_, ?_, runLoop_LOAD_CONST P om n s c arg k hcs his hk⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, hrt, hprev⟩
          | LOAD_SMALL_INT =>
            simp only [Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
            refine ⟨_, ?_, runLoop_LOAD_SMALL_INT P om n s c arg hcs his⟩
            dsimp only [CevalRelExt, CevalStateExt.ofCore]
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hstk], hfast, hown, hrt, hprev⟩
          | UNARY_NOT =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons v rest =>
              cases v <;> simp [hs_eq] at hcore
              rename_i b; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              refine ⟨_, ?_, runLoop_UNARY_NOT P om n s c arg b rest hcs his (by rw [hstk, hs_eq])⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
          | UNARY_NEGATIVE =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons v rest =>
              simp only [hs_eq] at hcore
              cases ho : om.negative (evalCtx P om n) v cs.rt with
              | error _ _ => simp [ho] at hcore
              | ok res rt' =>
                simp only [ho, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                refine ⟨_, ?_, runLoop_UNARY_NEGATIVE_ok P om n s c arg v res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                dsimp only [CevalRelExt, CevalStateExt.ofCore]
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
          | UNARY_INVERT =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons v rest =>
              simp only [hs_eq] at hcore
              cases ho : om.invert (evalCtx P om n) v cs.rt with
              | error _ _ => simp [ho] at hcore
              | ok res rt' =>
                simp only [ho, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                refine ⟨_, ?_, runLoop_UNARY_INVERT_ok P om n s c arg v res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                dsimp only [CevalRelExt, CevalStateExt.ofCore]
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
          | TO_BOOL =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons v rest =>
              simp only [hs_eq] at hcore
              cases ho : om.isTrue (evalCtx P om n) v cs.rt with
              | error _ _ => simp [ho] at hcore
              | ok b rt' =>
                simp only [ho, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                refine ⟨_, ?_, runLoop_TO_BOOL_ok P om n s c arg v b rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                dsimp only [CevalRelExt, CevalStateExt.ofCore]
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
          | BINARY_OP =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons r tail =>
              cases tail with
              | nil => simp [hs_eq] at hcore
              | cons l rest =>
                simp only [hs_eq] at hcore
                cases ho : om.binaryOp (evalCtx P om n) arg l r cs.rt with
                | error _ _ => simp [ho] at hcore
                | ok res rt' =>
                  simp only [ho, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                  refine ⟨_, ?_, runLoop_BINARY_OP_ok P om n s c arg l r res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                  dsimp only [CevalRelExt, CevalStateExt.ofCore]
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
          | COMPARE_OP =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons r tail =>
              cases tail with
              | nil => simp [hs_eq] at hcore
              | cons l rest =>
                simp only [hs_eq] at hcore
                cases ho : evalCompareOp om (evalCtx P om n) arg l r cs.rt with
                | error _ _ => simp [ho] at hcore
                | ok res rt' =>
                  simp only [ho, Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
                  refine ⟨_, ?_, runLoop_COMPARE_OP_ok P om n s c arg l r res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                  dsimp only [CevalRelExt, CevalStateExt.ofCore]
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
          | JUMP_FORWARD =>
            simp only [Option.some.injEq] at hcore; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
            refine ⟨_, ?_, runLoop_JUMP_FORWARD P om n s c arg hcs his⟩
            dsimp only [CevalRelExt, CevalStateExt.ofCore]
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], hstk, hfast, hown, hrt, hprev⟩
          | POP_JUMP_IF_FALSE =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons v rest =>
              cases v <;> simp [hs_eq] at hcore
              rename_i b; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              refine ⟨_, ?_, runLoop_POP_JUMP_IF_FALSE P om n s c arg b rest hcs his (by rw [hstk, hs_eq])⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
          | POP_JUMP_IF_TRUE =>
            cases hs_eq : cs.stack with
            | nil => simp [hs_eq] at hcore
            | cons v rest =>
              cases v <;> simp [hs_eq] at hcore
              rename_i b; subst hcore; dsimp only [CevalRelExt, CevalStateExt.ofCore]
              refine ⟨_, ?_, runLoop_POP_JUMP_IF_TRUE P om n s c arg b rest hcs his (by rw [hstk, hs_eq])⟩
              dsimp only [CevalRelExt, CevalStateExt.ofCore]
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
          | _ => simp at hcore
        · simp [hcache] at hcore

end PyLean.Tier2.CevalSimExt
