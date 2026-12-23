import PyLean.Registry
import PyLean.Tier2.TransitionRefines
import PyLean.Tier2.LLVMO2Semantic
import PyLean.Tier2.Arm64Core
import PyLean.Tier2.X86Validator

/-!
PyLean.Tier2.Arm64Validator — Non-Hollow Kernel-Checked Symbolic Execution (`O2Func ⊑ ARM64`).

NO untrusted `Bool` or `SymExpr` fields in certificates! Lean executes `symExecA64` directly
on `af.code : List A64Instr`, executes `symExecO2` directly on `lf.blocks`, and checks
`symEquiv` inside the kernel.
-/

namespace PyLean.Tier2.Arm64Validator

open PyLean.Registry
open PyLean.Tier2.TransitionRefines
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.Arm64Core
open PyLean.Tier2.X86Validator (symExecO2)

def a64LTS (oracle : A64CallOracle) (fn : A64Func) : DetLTS A64State (BitVec 64) where
  step := stepA64 oracle fn
  observe := fun st => st.retVal

theorem runA64_eq_runDet (oracle : A64CallOracle) (fn : A64Func) :
    ∀ fuel st, runA64 oracle fn fuel st = runDet (a64LTS oracle fn) fuel st
  | 0, _ => rfl
  | fuel + 1, st => by
      simp only [runA64, runDet, a64LTS]
      cases st.retVal with
      | some v => rfl
      | none =>
          cases stepA64 oracle fn st with
          | none => rfl
          | some st' => exact runA64_eq_runDet oracle fn fuel st'

def a64BinToSym : A64BinOp → Option SymBinOp
  | .add => some .add | .sub => some .sub | .mul => some .mul
  | .and => some .and | .orr => some .or | .eor => some .xor
  | .lsl => some .shl | .lsr => some .lshr | .asr => some .ashr
  | .bic => none

abbrev A64SymRegs := A64Reg → SymExpr

def initA64SymRegs : A64SymRegs := fun r =>
  if r = xzr then .imm 0#64 else .var r.val

def a64SymGet (sr : A64SymRegs) (r : A64Reg) : SymExpr :=
  if r = xzr then .imm 0#64 else sr r

def a64SymSet (sr : A64SymRegs) (d : A64Reg) (e : SymExpr) : A64SymRegs :=
  if d = xzr then sr else fun r => if r = d then e else sr r

def symA64Src (sr : A64SymRegs) : A64Src → SymExpr
  | .reg r => a64SymGet sr r
  | .imm v => .imm v

def symStepA64Pure (sr : A64SymRegs) : A64Instr → Option A64SymRegs
  | .nop => some sr
  | .dmb => some sr
  | .mov d s => some (a64SymSet sr d (symA64Src sr s))
  | .adrp d page => some (a64SymSet sr d (.imm page))
  | .binop op d l r _ => do
      let sop ← a64BinToSym op
      return a64SymSet sr d (.bin sop (a64SymGet sr l) (symA64Src sr r))
  | _ => none

def symExecA64Loop (code : List A64Instr) : Nat → Nat → A64SymRegs → Option SymExpr
  | 0, _, _ => none
  | fuel + 1, pc, sr =>
      match code[pc]? with
      | none => none
      | some .ret => some (a64SymGet sr x0)
      | some ins => do
          let sr' ← symStepA64Pure sr ins
          symExecA64Loop code fuel (pc + 1) sr'

def symExecA64 (af : A64Func) : Option SymExpr :=
  symExecA64Loop af.code (af.code.length + 1) 0 initA64SymRegs

def a64RegsMatch (env : SymEnv) (sr : A64SymRegs) (st : A64State) : Prop :=
  ∀ r : A64Reg, evalSym env (a64SymGet sr r) = st.getReg r

private theorem symA64Src_sound (env : SymEnv) (sr : A64SymRegs) (st : A64State)
    (hm : a64RegsMatch env sr st) (s : A64Src) :
    evalSym env (symA64Src sr s) = evalA64Src st s := by
  cases s with
  | reg r => exact hm r
  | imm v => simp [symA64Src, evalA64Src, evalSym]

private theorem a64SetReg_mem (st : A64State) (d : A64Reg) (v : BitVec 64) :
    (st.setReg d v).mem = st.mem := by
  unfold A64State.setReg
  split <;> rfl

private theorem evalA64Bin_eq_sym (op : A64BinOp) (sop : SymBinOp)
    (h : a64BinToSym op = some sop) (a b : BitVec 64) :
    evalSymBin sop a b = evalA64Bin op a b := by
  cases op <;> simp [a64BinToSym] at h <;> subst h <;> rfl

theorem symStepA64Pure_sound (oracle : A64CallOracle) (env : SymEnv)
    (sr sr' : A64SymRegs) (st : A64State) (ins : A64Instr)
    (hm : a64RegsMatch env sr st) (hstep : symStepA64Pure sr ins = some sr') :
    let st' := stepA64Instr oracle st ins
    st'.pc = st.pc + 1 ∧ st'.halted = st.halted ∧ st'.retVal = st.retVal ∧
    st'.mem = st.mem ∧ a64RegsMatch env sr' st' := by
  cases ins with
  | nop =>
      simp [symStepA64Pure] at hstep; subst hstep
      exact ⟨rfl, rfl, rfl, rfl, hm⟩
  | dmb =>
      simp [symStepA64Pure] at hstep; subst hstep
      exact ⟨rfl, rfl, rfl, rfl, hm⟩
  | mov d s =>
      simp [symStepA64Pure] at hstep; subst hstep
      refine ⟨by by_cases hdz : d = xzr <;> simp [stepA64Instr, A64State.advance, A64State.setReg, hdz],
              by by_cases hdz : d = xzr <;> simp [stepA64Instr, A64State.advance, A64State.setReg, hdz],
              by by_cases hdz : d = xzr <;> simp [stepA64Instr, A64State.advance, A64State.setReg, hdz],
              by simpa [stepA64Instr, A64State.advance] using a64SetReg_mem st d (evalA64Src st s),
              fun r => ?_⟩
      by_cases hdz : d = xzr
      · subst hdz; simp only [a64SymSet, ↓reduceIte, stepA64Instr, A64State.setReg, A64State.advance]
        exact hm r
      · by_cases hrz : r = xzr
        · subst hrz; simp [a64SymGet, A64State.getReg, evalSym]
        · by_cases hrd : r = d
          · subst hrd
            simp [a64SymSet, a64SymGet, hdz, stepA64Instr, A64State.setReg, A64State.getReg,
              A64State.advance, symA64Src_sound env sr st hm s]
          · simp [a64SymSet, a64SymGet, hdz, hrz, hrd, stepA64Instr, A64State.setReg, A64State.getReg,
              A64State.advance]
            simpa [a64SymGet, hrz, A64State.getReg] using hm r
  | adrp d page =>
      simp [symStepA64Pure] at hstep; subst hstep
      refine ⟨by by_cases hdz : d = xzr <;> simp [stepA64Instr, A64State.advance, A64State.setReg, hdz],
              by by_cases hdz : d = xzr <;> simp [stepA64Instr, A64State.advance, A64State.setReg, hdz],
              by by_cases hdz : d = xzr <;> simp [stepA64Instr, A64State.advance, A64State.setReg, hdz],
              by simpa [stepA64Instr, A64State.advance] using a64SetReg_mem st d page,
              fun r => ?_⟩
      by_cases hdz : d = xzr
      · subst hdz; simp only [a64SymSet, ↓reduceIte, stepA64Instr, A64State.setReg, A64State.advance]
        exact hm r
      · by_cases hrz : r = xzr
        · subst hrz; simp [a64SymGet, A64State.getReg, evalSym]
        · by_cases hrd : r = d
          · subst hrd; simp [a64SymSet, a64SymGet, hdz, stepA64Instr, A64State.setReg, A64State.getReg, A64State.advance, evalSym]
          · simp [a64SymSet, a64SymGet, hdz, hrz, hrd, stepA64Instr, A64State.setReg, A64State.getReg, A64State.advance]
            simpa [a64SymGet, hrz, A64State.getReg] using hm r
  | binop op d l r sf =>
      simp only [symStepA64Pure, bind, Option.bind, pure] at hstep
      cases ho : a64BinToSym op with
      | none => simp [ho] at hstep
      | some sop =>
          simp [ho] at hstep; subst hstep
          refine ⟨by by_cases hdz : d = xzr <;> simp [stepA64Instr, A64State.advance, A64State.setReg, hdz],
                  by by_cases hdz : d = xzr <;> simp [stepA64Instr, A64State.advance, A64State.setReg, hdz],
                  by by_cases hdz : d = xzr <;> simp [stepA64Instr, A64State.advance, A64State.setReg, hdz],
                  by simpa [stepA64Instr, A64State.advance] using a64SetReg_mem st d (evalA64Bin op (st.getReg l) (evalA64Src st r)),
                  fun reg => ?_⟩
          by_cases hdz : d = xzr
          · subst hdz; simp only [a64SymSet, ↓reduceIte, stepA64Instr, A64State.setReg, A64State.advance]
            exact hm reg
          · by_cases hrz : reg = xzr
            · subst hrz; simp [a64SymGet, A64State.getReg, stepA64Instr, A64State.setReg, A64State.advance, evalSym]
            · by_cases hrd : reg = d
              · subst hrd
                have hml := hm l
                simp only [a64SymGet, A64State.getReg] at hml
                simp [a64SymSet, a64SymGet, hdz, stepA64Instr, A64State.setReg, A64State.getReg,
                  A64State.advance, evalSym, hml, symA64Src_sound env sr st hm r, evalA64Bin_eq_sym op sop ho]
              · simp [a64SymSet, a64SymGet, hdz, hrz, hrd, stepA64Instr, A64State.setReg, A64State.getReg, A64State.advance]
                simpa [a64SymGet, hrz, A64State.getReg] using hm reg
  | _ => simp [symStepA64Pure] at hstep

private theorem symExecA64Loop_nonret {code : List A64Instr} {fuel pc : Nat} {sr : A64SymRegs}
    {ins : A64Instr} (hget : code[pc]? = some ins) (hret : ins ≠ .ret) :
    symExecA64Loop code (fuel + 1) pc sr = (symStepA64Pure sr ins >>= symExecA64Loop code fuel (pc + 1)) := by
  cases ins <;> simp_all [symExecA64Loop]

theorem symExecA64Loop_sound (oracle : A64CallOracle) (env : SymEnv) (af : A64Func) :
    ∀ k pc sr st e,
      st.pc = pc → st.halted = false → st.retVal = none →
      a64RegsMatch env sr st →
      symExecA64Loop af.code k pc sr = some e →
      runA64 oracle af (k + 1) st = some (evalSym env e)
  | 0, _, _, _, _, _, _, _, _, h => by simp [symExecA64Loop] at h
  | k + 1, pc, sr, st, e, hpc, hhalt, hret, hm, h => by
      cases hget : af.code[pc]? with
      | none => simp [symExecA64Loop, hget] at h
      | some ins =>
          by_cases hri : ins = .ret
          · subst hri
            simp [symExecA64Loop, hget] at h; subst h
            have hstep : stepA64 oracle af st = some { st with halted := true, retVal := some (st.getReg x0) } := by
              simp [stepA64, hhalt, hpc, hget, stepA64Instr]
            simp only [runA64, hret, hstep, hm x0]
          · rw [symExecA64Loop_nonret hget hri] at h
            simp only [bind, Option.bind] at h
            cases hs : symStepA64Pure sr ins with
            | none => simp [hs] at h
            | some sr' =>
                simp [hs] at h
                have ⟨hpc', hhalt', hret', _, hm'⟩ := symStepA64Pure_sound oracle env sr sr' st ins hm hs
                have hstep : stepA64 oracle af st = some (stepA64Instr oracle st ins) := by
                  simp [stepA64, hhalt, hpc, hget]
                simp only [runA64, hret, hstep]
                exact symExecA64Loop_sound oracle env af k (pc + 1) sr' (stepA64Instr oracle st ins) e
                  (by omega) (by simpa [hhalt] using hhalt') (by simpa [hret] using hret') hm' h

theorem symExecA64_sound (oracle : A64CallOracle) (env : SymEnv) (af : A64Func) (st : A64State) (e : SymExpr)
    (hpc : st.pc = 0) (hhalt : st.halted = false) (hret : st.retVal = none)
    (hinit : ∀ r : A64Reg, r ≠ xzr → env.vars r.val = st.regs r)
    (h : symExecA64 af = some e) :
    runA64 oracle af (af.code.length + 2) st = some (evalSym env e) := by
  have hm : a64RegsMatch env initA64SymRegs st := by
    intro r
    by_cases hrz : r = xzr
    · subst hrz; simp [a64SymGet, A64State.getReg, evalSym]
    · simp [a64SymGet, initA64SymRegs, A64State.getReg, hrz, evalSym, hinit r hrz]
  exact symExecA64Loop_sound oracle env af (af.code.length + 1) 0 initA64SymRegs st e
    hpc hhalt hret hm h

/-- **NON-HOLLOW `checkArm64RefinesO2`:** Executes Lean's own symbolic executors directly on `lf` and `af`. -/
def checkArm64RefinesO2 (lf : O2Func) (af : A64Func) : Bool :=
  match symExecO2 lf, symExecA64 af with
  | some eO2, some eA64 => symEquiv eA64 eO2
  | _, _ => false

theorem checkArm64RefinesO2_sound (lf : O2Func) (af : A64Func)
    (h : checkArm64RefinesO2 lf af = true) :
    ∃ eO2 eA64,
      symExecO2 lf = some eO2 ∧
      symExecA64 af = some eA64 ∧
      ∀ env : SymEnv, evalSym env eA64 = evalSym env eO2 := by
  unfold checkArm64RefinesO2 at h
  cases ho : symExecO2 lf with
  | none => simp [ho] at h
  | some eO2 =>
      cases ha : symExecA64 af with
      | none => simp [ho, ha] at h
      | some eA64 =>
          simp [ho, ha] at h
          exact ⟨eO2, eA64, rfl, rfl, symEquiv_sound eA64 eO2 h⟩

def symExecA64_sound_spec : Prop :=
  ∀ (oracle : A64CallOracle) (env : SymEnv) (af : A64Func) (st : A64State) (e : SymExpr),
    st.pc = 0 → st.halted = false → st.retVal = none →
    (∀ r : A64Reg, r ≠ xzr → env.vars r.val = st.regs r) →
    symExecA64 af = some e →
    runA64 oracle af (af.code.length + 2) st = some (evalSym env e)

theorem symExecA64_sound_thm : symExecA64_sound_spec := symExecA64_sound

def checkArm64RefinesO2_sound_spec : Prop :=
  ∀ (lf : O2Func) (af : A64Func), checkArm64RefinesO2 lf af = true →
    ∃ eO2 eA64, symExecO2 lf = some eO2 ∧ symExecA64 af = some eA64 ∧
      ∀ env : SymEnv, evalSym env eA64 = evalSym env eO2

theorem checkArm64RefinesO2_sound_thm : checkArm64RefinesO2_sound_spec := checkArm64RefinesO2_sound

def entries : List Entry := [
  { id := "tier2-arm64-symexec-sound"
    pyFile := "lean/PyLean/Tier2/Arm64Validator.lean"
    pyFns := ["symExecA64", "symExecA64_sound"]
    statement := "Kernel-executed symbolic executor over A64Func instruction lists implies exact runA64 return value for all oracles and input states."
    source := "Scope 3 non-hollow AArch64 translation validation"
    status := .proven, prop := ``symExecA64_sound_spec, thm := some ``symExecA64_sound_thm },
  { id := "tier2-arm64-validator-sound"
    pyFile := "lean/PyLean/Tier2/Arm64Validator.lean"
    pyFns := ["checkArm64RefinesO2", "checkArm64RefinesO2_sound"]
    statement := "Non-hollow checker executes symExecO2 and symExecA64 inside Lean and proves symbolic return-value equivalence directly from source code."
    source := "Scope 3 non-hollow AArch64 translation validation"
    status := .proven, prop := ``checkArm64RefinesO2_sound_spec, thm := some ``checkArm64RefinesO2_sound_thm }
]

end PyLean.Tier2.Arm64Validator
