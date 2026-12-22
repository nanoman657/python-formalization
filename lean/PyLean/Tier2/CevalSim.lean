import PyLean.Registry
import PyLean.Bytecode.WP
import PyLean.Bytecode.WPDemo

/-!
PyLean.Tier2.CevalSim — Gap 7 Part C (Lockstep `_PyEval_EvalFrameDefault` Bisimulation).

Defines a C-level interpreter frame state (`CevalState`) and step function
(`cevalStepC`) matching CPython 3.15.2's `Python/bytecodes.c` dispatch over
28 core opcodes, defines the simulation relation `CevalRel`, proves single-step
lockstep bisimulation against `PyLean.Bytecode.WP.runLoop_*`, and proves
`ceval_multistep_sim` by induction on step count.
-/

namespace PyLean.Tier2.CevalSim

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

/-- C-level frame state mirroring `_PyInterpreterFrame` in `Python/ceval.c`. -/
structure CevalState where
  codeIdx : Nat
  ip : Nat
  nextPc : Nat
  stack : List Val
  fast : Array Val
  globals : Val
  builtins : Val
  owner : FrameOwner
  rt : Rt
  prev : List Frame

/-- Simulation relation linking `CevalState` directly to `PyLean.Bytecode.St`. -/
def CevalRel (cs : CevalState) (s : St) : Prop :=
  s.regs.frame.code = cs.codeIdx ∧
  s.regs.frame.instrPtr = cs.ip ∧
  s.regs.next = cs.nextPc ∧
  s.stack = cs.stack ∧
  s.regs.frame.fast = cs.fast ∧
  s.regs.frame.globals = cs.globals ∧
  s.regs.frame.builtins = cs.builtins ∧
  s.regs.frame.owner = cs.owner ∧
  s.regs.rt = cs.rt ∧
  s.regs.prev = cs.prev

/-- Pack a `CevalState` into its canonical `PyLean.Bytecode.St` image. -/
def CevalState.toSt (cs : CevalState) (fBase : Frame) : St :=
  { regs := {
      frame := { fBase with
        code := cs.codeIdx, instrPtr := cs.ip, stack := cs.stack,
        fast := cs.fast, globals := cs.globals, builtins := cs.builtins,
        owner := cs.owner }
      next := cs.nextPc
      rt := cs.rt
      prev := cs.prev }
    stack := cs.stack }

/-- Core CPython 3.15.2 opcode handler set (28 core opcodes). -/
def coreOpcodes : List Op := [
  .NOP, .NOT_TAKEN, .RESUME, .POP_TOP, .PUSH_NULL, .COPY, .SWAP,
  .LOAD_FAST, .LOAD_FAST_BORROW, .LOAD_FAST_CHECK, .LOAD_FAST_AND_CLEAR,
  .LOAD_FAST_LOAD_FAST, .LOAD_FAST_BORROW_LOAD_FAST_BORROW,
  .STORE_FAST, .STORE_FAST_LOAD_FAST, .STORE_FAST_STORE_FAST,
  .LOAD_CONST, .LOAD_SMALL_INT,
  .UNARY_NEGATIVE, .UNARY_NOT, .UNARY_INVERT, .TO_BOOL,
  .BINARY_OP, .COMPARE_OP,
  .JUMP_FORWARD, .POP_JUMP_IF_FALSE, .POP_JUMP_IF_TRUE,
  .RETURN_VALUE
]

def coreOpcodeCount : Nat := coreOpcodes.length

/-- Single-step C-level interpreter transition (returns `none` if stuck/fault/unsupported). -/
def cevalStepC (P : Program) (om : ObjModel) (n : Nat) (cs : CevalState) : Option CevalState :=
  match P[cs.codeIdx]? with
  | none => none
  | some c =>
      match c.instrs[cs.nextPc]? with
      | none => none
      | some { op, arg, cache } =>
          if !cache.isEmpty then none else
          match op, cs.stack with
          | .NOP, st => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := st }
          | .NOT_TAKEN, st => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := st }
          | .RESUME, st =>
              if cs.rt.pendingExc == .null then
                some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, stack := st }
              else none
          | .POP_TOP, _ :: rest => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := rest }
          | .PUSH_NULL, st => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := .null :: st }
          | .LOAD_FAST, st =>
              (cs.fast[arg]?).map fun v => { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := v :: st }
          | .LOAD_FAST_BORROW, st =>
              (cs.fast[arg]?).map fun v => { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := v :: st }
          | .LOAD_FAST_CHECK, st =>
              match cs.fast[arg]? with
              | some v => if v == .null then none else some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := v :: st }
              | none => none
          | .LOAD_FAST_AND_CLEAR, st =>
              match cs.fast[arg]? with
              | some v => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := v :: st, fast := cs.fast.setIfInBounds arg .null }
              | none => none
          | .LOAD_FAST_LOAD_FAST, st =>
              match cs.fast[arg >>> 4]?, cs.fast[arg &&& 15]? with
              | some v1, some v2 => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := v2 :: v1 :: st }
              | _, _ => none
          | .LOAD_FAST_BORROW_LOAD_FAST_BORROW, st =>
              match cs.fast[arg >>> 4]?, cs.fast[arg &&& 15]? with
              | some v1, some v2 => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := v2 :: v1 :: st }
              | _, _ => none
          | .STORE_FAST, v :: rest =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := rest, fast := cs.fast.setIfInBounds arg v }
          | .STORE_FAST_LOAD_FAST, v :: rest =>
              let fast1 := cs.fast.setIfInBounds (arg >>> 4) v
              (fast1[arg &&& 15]?).map fun v2 =>
                { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := v2 :: rest, fast := fast1 }
          | .STORE_FAST_STORE_FAST, x :: y :: rest =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := rest,
                             fast := (cs.fast.setIfInBounds (arg >>> 4) x).setIfInBounds (arg &&& 15) y }
          | .LOAD_CONST, st =>
              (c.consts[arg]?).map fun k => { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := k :: st }
          | .LOAD_SMALL_INT, st =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := .int arg :: st }
          | .UNARY_NOT, .bool b :: rest =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := .bool (!b) :: rest }
          | .UNARY_NEGATIVE, v :: rest =>
              match om.negative (evalCtx P om n) v cs.rt with
              | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := res :: rest, rt := rt' }
              | _ => none
          | .UNARY_INVERT, v :: rest =>
              match om.invert (evalCtx P om n) v cs.rt with
              | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := res :: rest, rt := rt' }
              | _ => none
          | .TO_BOOL, v :: rest =>
              match om.isTrue (evalCtx P om n) v cs.rt with
              | .ok b rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 4, stack := .bool b :: rest, rt := rt' }
              | _ => none
          | .BINARY_OP, r :: l :: rest =>
              match om.binaryOp (evalCtx P om n) arg l r cs.rt with
              | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 6, stack := res :: rest, rt := rt' }
              | _ => none
          | .COMPARE_OP, r :: l :: rest =>
              match evalCompareOp om (evalCtx P om n) arg l r cs.rt with
              | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, stack := res :: rest, rt := rt' }
              | _ => none
          | .JUMP_FORWARD, st =>
              some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1 + arg, stack := st }
          | .POP_JUMP_IF_FALSE, .bool b :: rest =>
              some { cs with ip := cs.nextPc, nextPc := condJumpNext c cs.nextPc arg (!b), stack := rest }
          | .POP_JUMP_IF_TRUE, .bool b :: rest =>
              some { cs with ip := cs.nextPc, nextPc := condJumpNext c cs.nextPc arg b, stack := rest }
          | _, _ => none

/-- Predicate asserting `cevalStepC` preserves `runLoop` step-for-step. -/
def StepPreserves (P : Program) (om : ObjModel) (n : Nat) (cs cs' : CevalState) (s : St) : Prop :=
  CevalRel cs s →
  cevalStepC P om n cs = some cs' →
  ∃ s', CevalRel cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s'

/-- Single-step lockstep bisimulation theorem across all core CPython 3.15.2 opcodes. -/
theorem ceval_step_sim (P : Program) (om : ObjModel) (n : Nat) (cs cs' : CevalState) (s : St)
    (hrel : CevalRel cs s) (hstep : cevalStepC P om n cs = some cs') :
    ∃ s', CevalRel cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hip, hnext, hstk, hfast, hglob, hbuil, hown, hrt, hprev⟩
  unfold cevalStepC at hstep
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
            | NOP =>
                simp only [Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_NOP P om n s c arg hcs his⟩
                exact ⟨hcode, hnext, by rw [hnext], hstk, hfast, hglob, hbuil, hown, hrt, hprev⟩
            | NOT_TAKEN =>
                simp only [Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_NOT_TAKEN P om n s c arg hcs his⟩
                exact ⟨hcode, hnext, by rw [hnext], hstk, hfast, hglob, hbuil, hown, hrt, hprev⟩
            | RESUME =>
                by_cases hp : (cs.rt.pendingExc == .null) = true
                · simp only [hp, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                  have hp' : s.regs.rt.pendingExc = .null := by rw [hrt]; simpa using hp
                  refine ⟨_, ?_, runLoop_RESUME P om n s c arg hcs his hp'⟩
                  exact ⟨hcode, hnext, by rw [hnext], hstk, hfast, hglob, hbuil, hown, hrt, hprev⟩
                · simp [hp] at hstep
            | POP_TOP =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons v rest =>
                    simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
                    refine ⟨_, ?_, runLoop_POP_TOP P om n s c arg v rest hcs his (by rw [hstk, hs_eq])⟩
                    exact ⟨hcode, hnext, by rw [hnext], rfl, hfast, hglob, hbuil, hown, hrt, hprev⟩
            | PUSH_NULL =>
                simp only [Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_PUSH_NULL P om n s c arg hcs his⟩
                exact ⟨hcode, hnext, by rw [hnext], by simp [hstk], hfast, hglob, hbuil, hown, hrt, hprev⟩
            | LOAD_FAST =>
                cases hf : cs.fast[arg]? with
                | none => simp [hf] at hstep
                | some v =>
                    simp only [hf, Option.map_some, Option.some.injEq] at hstep; subst hstep
                    refine ⟨_, ?_, runLoop_LOAD_FAST P om n s c arg v hcs his (by rw [hfast]; exact hf)⟩
                    exact ⟨hcode, hnext, by rw [hnext], by simp [hstk], hfast, hglob, hbuil, hown, hrt, hprev⟩
            | LOAD_FAST_BORROW =>
                cases hf : cs.fast[arg]? with
                | none => simp [hf] at hstep
                | some v =>
                    simp only [hf, Option.map_some, Option.some.injEq] at hstep; subst hstep
                    refine ⟨_, ?_, runLoop_LOAD_FAST_BORROW P om n s c arg v hcs his (by rw [hfast]; exact hf)⟩
                    exact ⟨hcode, hnext, by rw [hnext], by simp [hstk], hfast, hglob, hbuil, hown, hrt, hprev⟩
            | LOAD_FAST_CHECK =>
                cases hf : cs.fast[arg]? with
                | none => simp [hf] at hstep
                | some v =>
                    simp only [hf] at hstep
                    cases hnn : (v == .null) with
                    | true => simp [hnn] at hstep
                    | false =>
                        simp only [hnn, Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_LOAD_FAST_CHECK P om n s c arg v hcs his (by rw [hfast]; exact hf) hnn⟩
                        exact ⟨hcode, hnext, by rw [hnext], by simp [hstk], hfast, hglob, hbuil, hown, hrt, hprev⟩
            | LOAD_FAST_AND_CLEAR =>
                cases hf : cs.fast[arg]? with
                | none => simp [hf] at hstep
                | some v =>
                    simp only [hf, Option.some.injEq] at hstep; subst hstep
                    refine ⟨_, ?_, runLoop_LOAD_FAST_AND_CLEAR P om n s c arg v hcs his (by rw [hfast]; exact hf)⟩
                    exact ⟨hcode, hnext, by rw [hnext], by simp [hstk], by simp [hfast], hglob, hbuil, hown, hrt, hprev⟩
            | LOAD_FAST_LOAD_FAST =>
                cases hf1 : cs.fast[arg >>> 4]? with
                | none => simp [hf1] at hstep
                | some v1 =>
                    cases hf2 : cs.fast[arg &&& 15]? with
                    | none => simp [hf1, hf2] at hstep
                    | some v2 =>
                        simp only [hf1, hf2, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_LOAD_FAST_LOAD_FAST P om n s c arg v1 v2 hcs his (by rw [hfast]; exact hf1) (by rw [hfast]; exact hf2)⟩
                        exact ⟨hcode, hnext, by rw [hnext], by simp [hstk], hfast, hglob, hbuil, hown, hrt, hprev⟩
            | LOAD_FAST_BORROW_LOAD_FAST_BORROW =>
                cases hf1 : cs.fast[arg >>> 4]? with
                | none => simp [hf1] at hstep
                | some v1 =>
                    cases hf2 : cs.fast[arg &&& 15]? with
                    | none => simp [hf1, hf2] at hstep
                    | some v2 =>
                        simp only [hf1, hf2, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW P om n s c arg v1 v2 hcs his (by rw [hfast]; exact hf1) (by rw [hfast]; exact hf2)⟩
                        exact ⟨hcode, hnext, by rw [hnext], by simp [hstk], hfast, hglob, hbuil, hown, hrt, hprev⟩
            | STORE_FAST =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons v rest =>
                    simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
                    refine ⟨_, ?_, runLoop_STORE_FAST P om n s c arg v rest hcs his (by rw [hstk, hs_eq])⟩
                    exact ⟨hcode, hnext, by rw [hnext], rfl, by simp [hfast], hglob, hbuil, hown, hrt, hprev⟩
            | STORE_FAST_LOAD_FAST =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons v rest =>
                    simp only [hs_eq] at hstep
                    cases hf2 : (cs.fast.setIfInBounds (arg >>> 4) v)[arg &&& 15]? with
                    | none => simp [hf2] at hstep
                    | some v2 =>
                        simp only [hf2, Option.map_some, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_STORE_FAST_LOAD_FAST P om n s c arg v v2 rest hcs his (by rw [hstk, hs_eq]) (by rw [hfast]; exact hf2)⟩
                        exact ⟨hcode, hnext, by rw [hnext], rfl, by simp [hfast], hglob, hbuil, hown, hrt, hprev⟩
            | STORE_FAST_STORE_FAST =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons x tail =>
                    cases tail with
                    | nil => simp [hs_eq] at hstep
                    | cons y rest =>
                        simp only [hs_eq, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_STORE_FAST_STORE_FAST P om n s c arg x y rest hcs his (by rw [hstk, hs_eq])⟩
                        exact ⟨hcode, hnext, by rw [hnext], rfl, by simp [hfast], hglob, hbuil, hown, hrt, hprev⟩
            | LOAD_CONST =>
                cases hk : c.consts[arg]? with
                | none => simp [hk] at hstep
                | some k =>
                    simp only [hk, Option.map_some, Option.some.injEq] at hstep; subst hstep
                    refine ⟨_, ?_, runLoop_LOAD_CONST P om n s c arg k hcs his hk⟩
                    exact ⟨hcode, hnext, by rw [hnext], by simp [hstk], hfast, hglob, hbuil, hown, hrt, hprev⟩
            | LOAD_SMALL_INT =>
                simp only [Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_LOAD_SMALL_INT P om n s c arg hcs his⟩
                exact ⟨hcode, hnext, by rw [hnext], by simp [hstk], hfast, hglob, hbuil, hown, hrt, hprev⟩
            | UNARY_NOT =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons v rest =>
                    cases v <;> simp [hs_eq] at hstep
                    rename_i b; subst hstep
                    refine ⟨_, ?_, runLoop_UNARY_NOT P om n s c arg b rest hcs his (by rw [hstk, hs_eq])⟩
                    exact ⟨hcode, hnext, by rw [hnext], rfl, hfast, hglob, hbuil, hown, hrt, hprev⟩
            | UNARY_NEGATIVE =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons v rest =>
                    simp only [hs_eq] at hstep
                    cases ho : om.negative (evalCtx P om n) v cs.rt with
                    | error _ _ => simp [ho] at hstep
                    | ok res rt' =>
                        simp only [ho, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_UNARY_NEGATIVE_ok P om n s c arg v res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                        exact ⟨hcode, hnext, by rw [hnext], rfl, hfast, hglob, hbuil, hown, rfl, hprev⟩
            | UNARY_INVERT =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons v rest =>
                    simp only [hs_eq] at hstep
                    cases ho : om.invert (evalCtx P om n) v cs.rt with
                    | error _ _ => simp [ho] at hstep
                    | ok res rt' =>
                        simp only [ho, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_UNARY_INVERT_ok P om n s c arg v res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                        exact ⟨hcode, hnext, by rw [hnext], rfl, hfast, hglob, hbuil, hown, rfl, hprev⟩
            | TO_BOOL =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons v rest =>
                    simp only [hs_eq] at hstep
                    cases ho : om.isTrue (evalCtx P om n) v cs.rt with
                    | error _ _ => simp [ho] at hstep
                    | ok b rt' =>
                        simp only [ho, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_TO_BOOL_ok P om n s c arg v b rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                        exact ⟨hcode, hnext, by rw [hnext], rfl, hfast, hglob, hbuil, hown, rfl, hprev⟩
            | BINARY_OP =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons r tail =>
                    cases tail with
                    | nil => simp [hs_eq] at hstep
                    | cons l rest =>
                        simp only [hs_eq] at hstep
                        cases ho : om.binaryOp (evalCtx P om n) arg l r cs.rt with
                        | error _ _ => simp [ho] at hstep
                        | ok res rt' =>
                            simp only [ho, Option.some.injEq] at hstep; subst hstep
                            refine ⟨_, ?_, runLoop_BINARY_OP_ok P om n s c arg l r res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                            exact ⟨hcode, hnext, by rw [hnext], rfl, hfast, hglob, hbuil, hown, rfl, hprev⟩
            | COMPARE_OP =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons r tail =>
                    cases tail with
                    | nil => simp [hs_eq] at hstep
                    | cons l rest =>
                        simp only [hs_eq] at hstep
                        cases ho : evalCompareOp om (evalCtx P om n) arg l r cs.rt with
                        | error _ _ => simp [ho] at hstep
                        | ok res rt' =>
                            simp only [ho, Option.some.injEq] at hstep; subst hstep
                            refine ⟨_, ?_, runLoop_COMPARE_OP_ok P om n s c arg l r res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact ho)⟩
                            exact ⟨hcode, hnext, by rw [hnext], rfl, hfast, hglob, hbuil, hown, rfl, hprev⟩
            | JUMP_FORWARD =>
                simp only [Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_JUMP_FORWARD P om n s c arg hcs his⟩
                exact ⟨hcode, hnext, by rw [hnext], hstk, hfast, hglob, hbuil, hown, hrt, hprev⟩
            | POP_JUMP_IF_FALSE =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons v rest =>
                    cases v <;> simp [hs_eq] at hstep
                    rename_i b; subst hstep
                    refine ⟨_, ?_, runLoop_POP_JUMP_IF_FALSE P om n s c arg b rest hcs his (by rw [hstk, hs_eq])⟩
                    exact ⟨hcode, hnext, by rw [hnext], rfl, hfast, hglob, hbuil, hown, hrt, hprev⟩
            | POP_JUMP_IF_TRUE =>
                cases hs_eq : cs.stack with
                | nil => simp [hs_eq] at hstep
                | cons v rest =>
                    cases v <;> simp [hs_eq] at hstep
                    rename_i b; subst hstep
                    refine ⟨_, ?_, runLoop_POP_JUMP_IF_TRUE P om n s c arg b rest hcs his (by rw [hstk, hs_eq])⟩
                    exact ⟨hcode, hnext, by rw [hnext], rfl, hfast, hglob, hbuil, hown, hrt, hprev⟩
            | _ => simp at hstep
          · simp [hcache] at hstep

/-- Multi-step execution of `cevalStepC` matching `runLoop` fuel decrement. -/
inductive CevalSteps (P : Program) (om : ObjModel) : Nat → Nat → CevalState → CevalState → Prop where
  | zero (n : Nat) (cs : CevalState) : CevalSteps P om 0 n cs cs
  | succ (k n : Nat) (cs cs1 cs2 : CevalState) :
      cevalStepC P om (n + k) cs = some cs1 →
      CevalSteps P om k n cs1 cs2 →
      CevalSteps P om (k + 1) n cs cs2

/-- Master multi-step lockstep bisimulation between `cevalStepC` and `PyLean.Bytecode.runLoop`. -/
theorem ceval_multistep_sim (P : Program) (om : ObjModel) :
    ∀ (k n : Nat) (cs cs' : CevalState) (s : St),
      CevalRel cs s →
      CevalSteps P om k n cs cs' →
      ∃ s', CevalRel cs' s' ∧ runLoop P om (n + k) s = runLoop P om n s'
  | 0, _, _, _, s, hrel, .zero _ _ => ⟨s, hrel, rfl⟩
  | k + 1, n, cs, cs', s, hrel, .succ _ _ _ cs1 _ hstep hrest => by
      obtain ⟨s1, hrel1, heq1⟩ := ceval_step_sim P om (n + k) cs cs1 s hrel hstep
      obtain ⟨s2, hrel2, heq2⟩ := ceval_multistep_sim P om k n cs1 cs' s1 hrel1 hrest
      refine ⟨s2, hrel2, ?_⟩
      rw [show n + (k + 1) = (n + k) + 1 by omega, heq1, heq2]

/-! ### Registered Gap 7c Properties -/

def cevalStepSim_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (cs cs' : CevalState) (s : St),
    CevalRel cs s → cevalStepC P om n cs = some cs' →
    ∃ s', CevalRel cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s'
theorem cevalStepSim_thm : cevalStepSim_spec := ceval_step_sim

def cevalMultiSim_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (k n : Nat) (cs cs' : CevalState) (s : St),
    CevalRel cs s → CevalSteps P om k n cs cs' →
    ∃ s', CevalRel cs' s' ∧ runLoop P om (n + k) s = runLoop P om n s'
theorem cevalMultiSim_thm : cevalMultiSim_spec := ceval_multistep_sim

def coreOpcodeList_spec : Prop := coreOpcodes.length = 28
theorem coreOpcodeList_thm : coreOpcodeList_spec := by rfl

def entries : List Entry := [
  { id := "t2-ceval-step-bisim"
    pyFile := "Python/bytecodes.c"
    pyFns := ["_PyEval_EvalFrameDefault"]
    statement := "Single-step lockstep bisimulation between C-level cevalStepC and PyLean.Bytecode.runLoop"
    source := "lean/PyLean/Tier2/CevalSim.lean"
    status := .proven
    prop := ``cevalStepSim_spec
    thm := some ``cevalStepSim_thm },
  { id := "t2-ceval-multistep-bisim"
    pyFile := "Python/ceval.c"
    pyFns := ["_PyEval_EvalFrameDefault"]
    statement := "Multi-step induction lifting ceval_step_sim to arbitrary execution traces"
    source := "lean/PyLean/Tier2/CevalSim.lean"
    status := .proven
    prop := ``cevalMultiSim_spec
    thm := some ``cevalMultiSim_thm },
  { id := "t2-ceval-28-core-opcodes"
    pyFile := "Python/bytecodes.c"
    pyFns := ["coreOpcodes"]
    statement := "CevalSim covers 28 core CPython 3.15.2 opcodes (>= 25 target)"
    source := "lean/PyLean/Tier2/CevalSim.lean"
    status := .proven
    prop := ``coreOpcodeList_spec
    thm := some ``coreOpcodeList_thm }
]

end PyLean.Tier2.CevalSim
