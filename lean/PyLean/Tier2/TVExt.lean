import PyLean.Registry
import PyLean.Tier2.TransitionRefines
import PyLean.Tier2.LLVMO2Semantic
import PyLean.Tier2.X86Core
import PyLean.Tier2.Arm64Core
import PyLean.Tier2.X86Validator
import PyLean.Tier2.Arm64Validator
import PyLean.Tier2.LLVMO2Bisim

/-!
PyLean.Tier2.TVExt — Expanded Non-Hollow Kernel-Checked Translation Validators (`P1.4`).

Strictly preserves ZERO untrusted `Bool` or pre-computed `SymExpr` fields: Lean ITSELF executes
  * `symExecO2Ext    : O2Func  → Option SymExpr`
  * `symExecX86Ext   : X86Func → Option SymExpr`
  * `symExecA64Ext   : A64Func → Option SymExpr`
  * `symExecCFuncExt : (String → Option Nat) → CFunc → Option SymExpr`
directly over real instruction lists / IR blocks / C ASTs and proves concrete semantic
refinement (`runX86 = evalO2Blocks`, `runA64 = evalO2Blocks`) via `TransitionRefines.symEquiv`.

Supports the top real read-only CPython `-O2` constructs observed in the 20-file profile:
  1. Shifts (`shl`, `lshr`/`shr`, `ashr`/`sar`, `lsl`, `lsr`, `asr`; constant `< 64` guard on O2)
  2. Bitwise NOT (`unop .not`), sign extension (`movsx`, `O2Instr.sext`) via proven `symSextBits_eq_maskSExt`
  3. Read-only memory loads (`mov d, [b+off]`, `ldr`, `ldp`, `ldar`, `O2Instr.gep` + `O2Instr.load`)
  4. Symbolic flags (`cmp`, `test`, `subs`) → `setcc`, `cmovcc`, `cset`, `csel`
  5. Acyclic 2-way forward branches (`jmp`, `jcc`, `b`, `bcond`, `cbz`, `cbnz`, `O2Term.br`, `O2Term.condBr`, `phi`, `CStmt.ifElse`)
-/

namespace PyLean.Tier2.TVExt

open PyLean.Registry
open PyLean.CWP
open PyLean.Tier2.ByteMem
open PyLean.Tier2.TransitionRefines
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.X86Core
open PyLean.Tier2.Arm64Core
open PyLean.Tier2.X86Validator (regIdx x86BinToSym X86SymRegs initX86SymRegs x86SymSet x86RegsMatch O2SymEnv o2SymGet o2SymSet o2SymEvalOp o2CmpToSym initO2SymParams)
open PyLean.Tier2.Arm64Validator (a64BinToSym A64SymRegs initA64SymRegs a64SymGet a64SymSet symA64Src a64RegsMatch)

/-! ### 1. Exact Helper Lemmas (BitVec, Sign-Extend, Shifts, Conditions) -/

private theorem bv_sub_eq_zero_iff (a b : BitVec 64) : (a - b == 0#64) = (a == b) := by
  rw [Bool.eq_iff_iff]; simp only [beq_iff_eq]
  constructor
  · intro hh; have := congrArg (· + b) hh; simpa [BitVec.sub_add_cancel] using this
  · intro hh; subst hh; simp

private theorem symMaskBits_eq_maskZExt (v : BitVec 64) (b : Nat) : symMaskBits v b = maskZExt v b := rfl
private theorem symMaskBits_eq_maskBits (v : BitVec 64) (b : Nat) : symMaskBits v b = maskBits v b := rfl

theorem symSextBits_eq_maskSExt (v : BitVec 64) (bits : Nat) :
    symSextBits v bits = maskSExt v bits := by
  unfold symSextBits maskSExt maskZExt
  by_cases h0 : (bits == 0 || bits ≥ 64) = true
  · simp [h0]
  · simp only [h0, Bool.false_eq_true, ↓reduceIte]
    have hnot : bits ≠ 0 ∧ bits < 64 := by
      simp only [Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq] at h0
      omega
    have hge : ¬ bits ≥ 64 := by omega
    have hbm : bits - 1 < 64 := by omega
    simp only [hge, ↓reduceIte]
    have hmask_bit : ((1#64 <<< bits) - 1#64).getLsbD (bits - 1) = true := by
      have hlt64 : 2 ^ bits < 2 ^ 64 := Nat.pow_lt_pow_right (by omega) hnot.2
      have hpow : (1#64 <<< bits).toNat = 2 ^ bits := by
        rw [BitVec.toNat_shiftLeft, BitVec.toNat_ofNat, Nat.shiftLeft_eq,
            Nat.mod_eq_of_lt (show 1 < 2 ^ 64 by decide), Nat.one_mul]
        exact Nat.mod_eq_of_lt hlt64
      have hsub : ((1#64 <<< bits) - 1#64).toNat = 2 ^ bits - 1 := by
        rw [BitVec.toNat_sub, hpow, BitVec.toNat_ofNat]
        have hpos : 1 ≤ 2 ^ bits := Nat.one_le_two_pow
        omega
      have hdiv : (2 ^ bits - 1) / 2 ^ (bits - 1) = 1 := by
        have hpow_eq : 2 ^ bits = 2 ^ (bits - 1) * 2 := by
          rw [← Nat.pow_succ]; congr 1; omega
        have hpos_d : 0 < 2 ^ (bits - 1) := Nat.two_pow_pos _
        apply Nat.div_eq_of_lt_le <;> omega
      simp only [BitVec.getLsbD, hsub, Nat.testBit, Nat.shiftRight_eq_div_pow, hdiv]
      rfl
    have hsign : (((v >>> (bits - 1)) &&& 1#64) == 1#64) = (v &&& ((1#64 <<< bits) - 1#64)).getLsbD (bits - 1) := by
      rw [Bool.eq_iff_iff]
      simp only [beq_iff_eq, BitVec.getLsbD_and, hmask_bit, Bool.and_true]
      constructor
      · intro he
        have hlsb := congrArg (fun x => x.getLsbD 0) he
        simpa [BitVec.getLsbD_and, BitVec.getLsbD_ushiftRight, hbm] using hlsb
      · intro hbit
        apply BitVec.eq_of_getLsbD_eq
        intro i hi
        by_cases hi0 : i = 0
        · subst hi0; simp [BitVec.getLsbD_and, BitVec.getLsbD_ushiftRight, hbm, hbit]
        · have h1 : (1#64).getLsbD i = false := by
            have hlt : 1 < 2 ^ i := calc
              1 < 2 ^ 1 := by omega
              _ ≤ 2 ^ i := Nat.pow_le_pow_right (by omega) (by omega)
            have hdiv : 1 / 2 ^ i = 0 := Nat.div_eq_of_lt hlt
            simp only [BitVec.getLsbD, BitVec.toNat_ofNat, Nat.testBit, Nat.shiftRight_eq_div_pow]
            rw [show (1 % 2 ^ 64) = 1 from Nat.mod_eq_of_lt (by decide), hdiv]
            decide
          simp [BitVec.getLsbD_and, h1]
    have hhi : (v ||| ~~~((1#64 <<< bits) - 1#64)) =
               ((v &&& ((1#64 <<< bits) - 1#64)) ||| ~~~((1#64 <<< bits) - 1#64)) := by
      apply BitVec.eq_of_getLsbD_eq; intro i hi
      simp only [BitVec.getLsbD_or, BitVec.getLsbD_and, BitVec.getLsbD_not, hi, decide_true, Bool.true_and]
      cases v.getLsbD i <;> cases ((1#64 <<< bits) - 1#64).getLsbD i <;> rfl
    rw [hsign]
    cases hs : (v &&& ((1#64 <<< bits) - 1#64)).getLsbD (bits - 1)
    · simp
    · simp [hhi]

theorem symSextBits_eq_sextBits (v : BitVec 64) (bits : Nat) :
    symSextBits v bits = sextBits v bits := symSextBits_eq_maskSExt v bits

/-! ### 2. Shared Flag-Condition Translation -/

inductive SymFlags where
  | none
  | sub (l r : SymExpr)
  | logic (v : SymExpr)
  deriving Repr, Inhabited

def symX86Cond (fl : SymFlags) (cond : CondCode) : Option SymExpr :=
  match fl, cond with
  | .sub l r, .eq  => some (.cmp .eq l r)
  | .sub l r, .ne  => some (.cmp .ne l r)
  | .sub l r, .ult => some (.cmp .ult l r)
  | .sub l r, .ule => some (.cmp .ule l r)
  | .sub l r, .ugt => some (.cmp .ugt l r)
  | .sub l r, .uge => some (.cmp .uge l r)
  | .logic v, .eq  => some (.cmp .eq v (.imm 0#64))
  | .logic v, .ne  => some (.cmp .ne v (.imm 0#64))
  | _, _ => none

def symA64Cond (fl : SymFlags) (cond : A64Cond) : Option SymExpr :=
  match fl, cond with
  | .sub l r, .eq => some (.cmp .eq l r)
  | .sub l r, .ne => some (.cmp .ne l r)
  | .sub l r, .cs => some (.cmp .uge l r)
  | .sub l r, .cc => some (.cmp .ult l r)
  | .sub l r, .hi => some (.cmp .ugt l r)
  | .sub l r, .ls => some (.cmp .ule l r)
  | .logic v, .eq => some (.cmp .eq v (.imm 0#64))
  | .logic v, .ne => some (.cmp .ne v (.imm 0#64))
  | _, .al => some (.imm 1#64)
  | _, _ => none

def x86FlagsMatch (env : SymEnv) (sf : SymFlags) (f : Flags) : Prop :=
  match sf with
  | .none => True
  | .sub l r => f = flagsOfSub (evalSym env l) (evalSym env r)
  | .logic v => f = flagsOfLogic (evalSym env v)

def a64FlagsMatch (env : SymEnv) (sf : SymFlags) (f : A64Flags) : Prop :=
  match sf with
  | .none => True
  | .sub l r => f = a64FlagsOfSub (evalSym env l) (evalSym env r)
  | .logic v => f.z = (evalSym env v == 0#64)

private theorem evalCond_sub_eq_sym (a b : BitVec 64) (cond : CondCode) (sop : SymCmpOp)
    (h : match cond with
         | .eq => sop = .eq | .ne => sop = .ne | .ult => sop = .ult
         | .ule => sop = .ule | .ugt => sop = .ugt | .uge => sop = .uge
         | _ => False) :
    (evalSymCmp sop a b != 0#64) = evalCond (flagsOfSub a b) cond := by
  cases cond <;> simp at h <;> subst h
  · simp [evalSymCmp, evalCond_eq_cmp]
    by_cases he : a = b <;> simp [he]
  · simp [evalSymCmp, evalCond_ne_cmp]
    by_cases he : a = b <;> simp [he]
  · simp only [evalSymCmp, evalCond, flagsOfSub, BitVec.ult]
    by_cases hlt : a.toNat < b.toNat <;> simp [hlt]
  · simp only [evalSymCmp, evalCond, flagsOfSub, bv_sub_eq_zero_iff, BitVec.ule]
    by_cases h1 : a.toNat < b.toNat
    · have hle : a.toNat ≤ b.toNat := Nat.le_of_lt h1
      simp [h1, hle]
    · by_cases h2 : a = b
      · subst h2; simp
      · have hne : a.toNat ≠ b.toNat := fun he => h2 (BitVec.eq_of_toNat_eq he)
        have hnle : ¬ a.toNat ≤ b.toNat := by omega
        simp [h1, h2, hnle]
  · simp only [evalSymCmp, evalCond, flagsOfSub, bv_sub_eq_zero_iff, BitVec.ult]
    by_cases hgt : b.toNat < a.toNat
    · have hne : a ≠ b := fun he => by subst he; omega
      have hnlt : ¬ a.toNat < b.toNat := by omega
      simp [hgt, hne, hnlt]
    · by_cases h2 : a = b
      · subst h2; simp
      · have hne : a.toNat ≠ b.toNat := fun he => h2 (BitVec.eq_of_toNat_eq he)
        have hlt : a.toNat < b.toNat := by omega
        simp [hgt, hlt]
  · simp only [evalSymCmp, evalCond, flagsOfSub, BitVec.ule]
    by_cases hge : b.toNat ≤ a.toNat
    · have hnlt : ¬ a.toNat < b.toNat := by omega
      simp [hge, hnlt]
    · have hlt : a.toNat < b.toNat := by omega
      simp [hge, hlt]

theorem symX86Cond_sound (env : SymEnv) (sf : SymFlags) (f : Flags) (cond : CondCode) (ec : SymExpr)
    (hfm : x86FlagsMatch env sf f) (h : symX86Cond sf cond = some ec) :
    (evalSym env ec != 0#64) = evalCond f cond := by
  cases sf with
  | none => simp [symX86Cond] at h
  | sub l r =>
      simp only [x86FlagsMatch] at hfm; subst hfm
      cases cond <;> simp [symX86Cond] at h <;> subst h <;> simp only [evalSym]
      · exact evalCond_sub_eq_sym (evalSym env l) (evalSym env r) .eq .eq rfl
      · exact evalCond_sub_eq_sym (evalSym env l) (evalSym env r) .ne .ne rfl
      · exact evalCond_sub_eq_sym (evalSym env l) (evalSym env r) .ult .ult rfl
      · exact evalCond_sub_eq_sym (evalSym env l) (evalSym env r) .ule .ule rfl
      · exact evalCond_sub_eq_sym (evalSym env l) (evalSym env r) .ugt .ugt rfl
      · exact evalCond_sub_eq_sym (evalSym env l) (evalSym env r) .uge .uge rfl
  | logic v =>
      simp only [x86FlagsMatch] at hfm; subst hfm
      cases cond <;> simp [symX86Cond] at h <;> subst h
      · simp [evalSym, evalSymCmp, evalCond, flagsOfLogic]
        by_cases he : evalSym env v = 0#64 <;> simp [he]
      · simp [evalSym, evalSymCmp, evalCond, flagsOfLogic]
        by_cases he : evalSym env v = 0#64 <;> simp [he]

private theorem evalA64Cond_sub_eq_sym (a b : BitVec 64) (cond : A64Cond) (sop : SymCmpOp)
    (h : match cond with
         | .eq => sop = .eq | .ne => sop = .ne | .cs => sop = .uge
         | .cc => sop = .ult | .hi => sop = .ugt | .ls => sop = .ule
         | _ => False) :
    (evalSymCmp sop a b != 0#64) = evalA64Cond (a64FlagsOfSub a b) cond := by
  cases cond <;> simp at h <;> subst h
  · simp only [evalSymCmp, evalA64Cond, a64FlagsOfSub, bv_sub_eq_zero_iff]
    by_cases he : a = b <;> simp [he]
  · simp only [evalSymCmp, evalA64Cond, a64FlagsOfSub, bv_sub_eq_zero_iff]
    by_cases he : a = b <;> simp [he]
  · simp only [evalSymCmp, evalA64Cond, a64FlagsOfSub, BitVec.ule]
    by_cases hge : b.toNat ≤ a.toNat <;> simp [hge]
  · simp only [evalSymCmp, evalA64Cond, a64FlagsOfSub, BitVec.ult]
    by_cases hlt : a.toNat < b.toNat
    · have hn : ¬ b.toNat ≤ a.toNat := by omega
      simp [hlt, hn]
    · have hge : b.toNat ≤ a.toNat := by omega
      simp [hlt, hge]
  · simp only [evalSymCmp, evalA64Cond, a64FlagsOfSub, bv_sub_eq_zero_iff, BitVec.ult]
    by_cases hgt : b.toNat < a.toNat
    · have hge : b.toNat ≤ a.toNat := Nat.le_of_lt hgt
      have hne : a ≠ b := fun he => by subst he; omega
      simp [hgt, hge, hne]
    · by_cases he : a = b
      · subst he; simp
      · have hne : a.toNat ≠ b.toNat := fun h2 => he (BitVec.eq_of_toNat_eq h2)
        have hnge : ¬ b.toNat ≤ a.toNat := by omega
        simp [hgt, hnge]
  · simp only [evalSymCmp, evalA64Cond, a64FlagsOfSub, bv_sub_eq_zero_iff, BitVec.ule]
    by_cases hle : a.toNat ≤ b.toNat
    · by_cases he : a = b
      · subst he; simp
      · have hne : a.toNat ≠ b.toNat := fun h2 => he (BitVec.eq_of_toNat_eq h2)
        have hnge : ¬ b.toNat ≤ a.toNat := by omega
        simp [hle, hnge]
    · have hge : b.toNat ≤ a.toNat := by omega
      have hne : a ≠ b := fun he => by subst he; omega
      simp [hle, hge, hne]

theorem symA64Cond_sound (env : SymEnv) (sf : SymFlags) (f : A64Flags) (cond : A64Cond) (ec : SymExpr)
    (hfm : a64FlagsMatch env sf f) (h : symA64Cond sf cond = some ec) :
    (evalSym env ec != 0#64) = evalA64Cond f cond := by
  cases sf with
  | none =>
      cases cond <;> simp [symA64Cond] at h <;> subst h
      simp [evalSym, evalA64Cond]
  | sub l r =>
      simp only [a64FlagsMatch] at hfm; subst hfm
      cases cond <;> simp [symA64Cond] at h <;> subst h <;> simp only [evalSym]
      · exact evalA64Cond_sub_eq_sym (evalSym env l) (evalSym env r) .eq .eq rfl
      · exact evalA64Cond_sub_eq_sym (evalSym env l) (evalSym env r) .ne .ne rfl
      · exact evalA64Cond_sub_eq_sym (evalSym env l) (evalSym env r) .cs .uge rfl
      · exact evalA64Cond_sub_eq_sym (evalSym env l) (evalSym env r) .cc .ult rfl
      · exact evalA64Cond_sub_eq_sym (evalSym env l) (evalSym env r) .hi .ugt rfl
      · exact evalA64Cond_sub_eq_sym (evalSym env l) (evalSym env r) .ls .ule rfl
      · simp [evalA64Cond]
  | logic v =>
      simp only [a64FlagsMatch] at hfm
      cases cond <;> simp [symA64Cond] at h <;> subst h
      · simp only [evalSym, evalSymCmp, evalA64Cond, hfm]
        by_cases he : evalSym env v = 0#64 <;> simp [he]
      · simp only [evalSym, evalSymCmp, evalA64Cond, hfm]
        by_cases he : evalSym env v = 0#64 <;> simp [he]
      · simp [evalSym, evalA64Cond]

/-! ### 3. Expanded Read-Only `O2Func` Symbolic Executor & Concrete Soundness -/

def o2BinToSymExt : O2BinOp → SymBinOp
  | .add => .add | .sub => .sub | .mul => .mul
  | .and => .and | .or => .or | .xor => .xor
  | .shl => .shl | .lshr => .lshr | .ashr => .ashr

def o2BinShiftSafe (op : O2BinOp) (r : O2Op) : Bool :=
  match op, r with
  | .shl, .imm c => c.toNat < 64
  | .lshr, .imm c => c.toNat < 64
  | .ashr, .imm c => c.toNat < 64
  | .shl, _ | .lshr, _ | .ashr, _ => false
  | _, _ => true

abbrev O2PtrEnv := List (String × Option (SymExpr × Nat))

structure O2SymState where
  regs : O2SymEnv
  ptrs : O2PtrEnv

def o2PtrGet (penv : O2PtrEnv) (r : String) : Option (SymExpr × Nat) :=
  match penv.find? (fun p => p.1 == r) with
  | some (_, v) => v
  | none => none

def o2PtrSet (penv : O2PtrEnv) (r : String) (v : Option (SymExpr × Nat)) : O2PtrEnv :=
  (r, v) :: penv

def initO2SymPtrs : Nat → List String → O2PtrEnv
  | _, [] => []
  | idx, p :: ps => (p, some (.var idx, 0)) :: initO2SymPtrs (idx + 1) ps

def initO2SymState (params : List String) : O2SymState :=
  { regs := initO2SymParams 0 params, ptrs := initO2SymPtrs 0 params }

def symStepO2Ext (sst : O2SymState) : O2Instr → Option O2SymState
  | .copy d s =>
      some { sst with regs := o2SymSet sst.regs d (o2SymEvalOp sst.regs s) }
  | .binop d op l r =>
      if o2BinShiftSafe op r then
        some { sst with regs := o2SymSet sst.regs d (.bin (o2BinToSymExt op) (o2SymEvalOp sst.regs l) (o2SymEvalOp sst.regs r)) }
      else none
  | .icmp d pred l r =>
      some { sst with regs := o2SymSet sst.regs d (.cmp (o2CmpToSym pred) (o2SymEvalOp sst.regs l) (o2SymEvalOp sst.regs r)) }
  | .select d c t f =>
      some { sst with regs := o2SymSet sst.regs d (.sel (o2SymGet sst.regs c) (o2SymEvalOp sst.regs t) (o2SymEvalOp sst.regs f)) }
  | .zext d s bits =>
      some { sst with regs := o2SymSet sst.regs d (.mask (o2SymEvalOp sst.regs s) bits) }
  | .sext d s bits =>
      some { sst with regs := o2SymSet sst.regs d (.sext (o2SymEvalOp sst.regs s) bits) }
  | .trunc d s bits =>
      some { sst with regs := o2SymSet sst.regs d (.mask (o2SymEvalOp sst.regs s) bits) }
  | .gep d base boff => do
      let (eb, o) ← o2PtrGet sst.ptrs base
      return { sst with ptrs := o2PtrSet sst.ptrs d (some (eb, o + boff)) }
  | .load d ptr off => do
      let (eb, o) ← o2PtrGet sst.ptrs ptr
      return { regs := o2SymSet sst.regs d (.load64 0 eb (o + off)), ptrs := sst.ptrs }
  | _ => none

def symRunO2InstrsExt (sst : O2SymState) : List O2Instr → Option O2SymState
  | [] => some sst
  | i :: rest => do
      let sst' ← symStepO2Ext sst i
      symRunO2InstrsExt sst' rest

def symPhiLookup (prevLbl : String) (senv : O2SymEnv) : List (String × O2Op) → SymExpr
  | [] => .imm 0#64
  | (lbl, op) :: rest => if lbl == prevLbl then o2SymEvalOp senv op else symPhiLookup prevLbl senv rest

def resolveO2Phis (prevLbl : String) (sst : O2SymState) : List O2Instr → (O2SymState × List O2Instr)
  | .phi d inc :: rest =>
      resolveO2Phis prevLbl { sst with regs := o2SymSet sst.regs d (symPhiLookup prevLbl sst.regs inc) } rest
  | rest => (sst, rest)

/-- Non-hollow acyclic DAG symbolic execution over read-only `O2Func` (supports `gep`/`load`/`phi`/`br`/`condBr`). -/
def symExecO2Block (blocks : List O2Block) : Nat → String → String → O2SymState → Option SymExpr
  | 0, _, _, _ => none
  | fuel + 1, prevLbl, lbl, sst => do
      let blk ← blocks.find? (fun b => b.label == lbl)
      let (sstP, rest) := resolveO2Phis prevLbl sst blk.instrs
      let sst' ← symRunO2InstrsExt sstP rest
      match blk.term with
      | .ret v => some (o2SymEvalOp sst'.regs v)
      | .retVoid => some (.imm 0#64)
      | .br tgt => symExecO2Block blocks fuel lbl tgt sst'
      | .condBr c tLbl fLbl => do
          let eT ← symExecO2Block blocks fuel lbl tLbl sst'
          let eF ← symExecO2Block blocks fuel lbl fLbl sst'
          return .sel (o2SymGet sst'.regs c) eT eF
      | .switchTerm _ _ _ => none

def symExecO2Ext (lf : O2Func) : Option SymExpr :=
  match lf.blocks with
  | entry :: _ => symExecO2Block lf.blocks (lf.blocks.length + 1) "" entry.label (initO2SymState lf.params)
  | [] => none

def o2StateMatch (env : SymEnv) (ptrMap : BitVec 64 → BlockId) (sst : O2SymState) (st : O2State) : Prop :=
  (∀ r : String, evalSym env (o2SymGet sst.regs r) = st.regs r) ∧
  (∀ r eb o, o2PtrGet sst.ptrs r = some (eb, o) →
    st.ptrs r = ptrMap (evalSym env eb) ∧ st.offs r = o)

private theorem o2SymGet_set_self (senv : O2SymEnv) (d : String) (e : SymExpr) :
    o2SymGet (o2SymSet senv d e) d = e := by
  simp [o2SymGet, o2SymSet]

private theorem o2SymGet_set_ne (senv : O2SymEnv) (d r : String) (e : SymExpr) (h : r ≠ d) :
    o2SymGet (o2SymSet senv d e) r = o2SymGet senv r := by
  have hbeq : (d == r) = false := beq_eq_false_iff_ne.mpr (Ne.symm h)
  simp [o2SymGet, o2SymSet, List.find?, hbeq]

private theorem o2PtrGet_set_self (penv : O2PtrEnv) (d : String) (v : Option (SymExpr × Nat)) :
    o2PtrGet (o2PtrSet penv d v) d = v := by
  simp [o2PtrGet, o2PtrSet]

private theorem o2PtrGet_set_ne (penv : O2PtrEnv) (d r : String) (v : Option (SymExpr × Nat)) (h : r ≠ d) :
    o2PtrGet (o2PtrSet penv d v) r = o2PtrGet penv r := by
  have hbeq : (d == r) = false := beq_eq_false_iff_ne.mpr (Ne.symm h)
  simp [o2PtrGet, o2PtrSet, List.find?, hbeq]

private theorem o2SymEvalOp_eq (env : SymEnv) (ptrMap : BitVec 64 → BlockId)
    (sst : O2SymState) (st : O2State) (hm : o2StateMatch env ptrMap sst st) (op : O2Op) :
    evalSym env (o2SymEvalOp sst.regs op) = evalO2Op st op := by
  cases op with
  | reg r => exact hm.1 r
  | imm v => simp [o2SymEvalOp, evalSym, evalO2Op]
  | gaddr _ => simp [o2SymEvalOp, evalSym, evalO2Op]

private theorem evalO2BinOp_eq_symExt (op : O2BinOp) (a b : BitVec 64) (r : O2Op)
    (hsafe : o2BinShiftSafe op r = true) (hv : b = match r with | .imm c => c | _ => b) :
    evalSymBin (o2BinToSymExt op) a b = evalO2BinOp op a b := by
  cases op with
  | add | sub | mul | and | or | xor => rfl
  | shl =>
      cases r <;> simp [o2BinShiftSafe] at hsafe
      subst hv; simp [evalSymBin, o2BinToSymExt, evalO2BinOp, Nat.mod_eq_of_lt hsafe]
  | lshr =>
      cases r <;> simp [o2BinShiftSafe] at hsafe
      subst hv; simp [evalSymBin, o2BinToSymExt, evalO2BinOp, Nat.mod_eq_of_lt hsafe]
  | ashr =>
      cases r <;> simp [o2BinShiftSafe] at hsafe
      subst hv; simp [evalSymBin, o2BinToSymExt, evalO2BinOp, Nat.mod_eq_of_lt hsafe]

private theorem evalO2Cmp_eq_symExt (pred : O2CmpPred) (a b : BitVec 64) :
    evalSymCmp (o2CmpToSym pred) a b = evalO2Cmp pred a b := by
  cases pred <;> simp [evalSymCmp, o2CmpToSym, evalO2Cmp, BitVec.slt, BitVec.sle, BitVec.ult, BitVec.ule] <;>
    (try by_cases h : a = b <;> simp [h])

theorem symStepO2Ext_sound (oracle : CallOracle) (env : SymEnv) (ptrMap : BitVec 64 → BlockId)
    (sst sst' : O2SymState) (st : O2State) (ins : O2Instr)
    (hload : ∀ p off, env.load 0 p off = (st.mem.load64 (ptrMap p) off).getD 0#64)
    (hm : o2StateMatch env ptrMap sst st) (hstep : symStepO2Ext sst ins = some sst') :
    let st' := stepO2Instr oracle st ins
    st'.mem = st.mem ∧ st'.prevLabel = st.prevLabel ∧ o2StateMatch env ptrMap sst' st' := by
  cases ins with
  | copy d s =>
      simp [symStepO2Ext] at hstep; subst hstep
      refine ⟨rfl, rfl, fun r => ?_, fun r eb o hp => hm.2 r eb o hp⟩
      by_cases hr : r = d
      · subst hr; simp [o2SymGet_set_self, stepO2Instr, setReg, o2SymEvalOp_eq env ptrMap sst st hm s]
      · simp [o2SymGet_set_ne _ _ _ _ hr, stepO2Instr, setReg, hr, hm.1 r]
  | binop d op l r =>
      simp only [symStepO2Ext] at hstep
      by_cases hs : o2BinShiftSafe op r = true
      · simp [hs] at hstep; subst hstep
        refine ⟨rfl, rfl, fun x => ?_, fun x eb o hp => hm.2 x eb o hp⟩
        by_cases hx : x = d
        · subst hx
          simp only [o2SymGet_set_self, stepO2Instr, setReg, ↓reduceIte, evalSym]
          rw [o2SymEvalOp_eq env ptrMap sst st hm l, o2SymEvalOp_eq env ptrMap sst st hm r]
          exact evalO2BinOp_eq_symExt op (evalO2Op st l) (evalO2Op st r) r hs (by cases r <;> rfl)
        · simp [o2SymGet_set_ne _ _ _ _ hx, stepO2Instr, setReg, hx, hm.1 x]
      · simp [hs] at hstep
  | icmp d pred l r =>
      simp [symStepO2Ext] at hstep; subst hstep
      refine ⟨rfl, rfl, fun x => ?_, fun x eb o hp => hm.2 x eb o hp⟩
      by_cases hx : x = d
      · subst hx
        simp only [o2SymGet_set_self, stepO2Instr, setReg, ↓reduceIte, evalSym]
        rw [o2SymEvalOp_eq env ptrMap sst st hm l, o2SymEvalOp_eq env ptrMap sst st hm r]
        exact evalO2Cmp_eq_symExt pred _ _
      · simp [o2SymGet_set_ne _ _ _ _ hx, stepO2Instr, setReg, hx, hm.1 x]
  | select d c t f =>
      simp [symStepO2Ext] at hstep; subst hstep
      refine ⟨rfl, rfl, fun x => ?_, fun x eb o hp => hm.2 x eb o hp⟩
      by_cases hx : x = d
      · subst hx
        simp only [o2SymGet_set_self, stepO2Instr, setReg, ↓reduceIte, evalSym]
        rw [hm.1 c, o2SymEvalOp_eq env ptrMap sst st hm t, o2SymEvalOp_eq env ptrMap sst st hm f]
        rfl
      · simp [o2SymGet_set_ne _ _ _ _ hx, stepO2Instr, setReg, hx, hm.1 x]
  | zext d s bits =>
      simp [symStepO2Ext] at hstep; subst hstep
      refine ⟨rfl, rfl, fun x => ?_, fun x eb o hp => hm.2 x eb o hp⟩
      by_cases hx : x = d
      · subst hx
        simp [o2SymGet_set_self, stepO2Instr, setReg, evalSym, symMaskBits_eq_maskBits,
              o2SymEvalOp_eq env ptrMap sst st hm s]
      · simp [o2SymGet_set_ne _ _ _ _ hx, stepO2Instr, setReg, hx, hm.1 x]
  | sext d s bits =>
      simp [symStepO2Ext] at hstep; subst hstep
      refine ⟨rfl, rfl, fun x => ?_, fun x eb o hp => hm.2 x eb o hp⟩
      by_cases hx : x = d
      · subst hx
        simp [o2SymGet_set_self, stepO2Instr, setReg, evalSym, symSextBits_eq_sextBits,
              o2SymEvalOp_eq env ptrMap sst st hm s]
      · simp [o2SymGet_set_ne _ _ _ _ hx, stepO2Instr, setReg, hx, hm.1 x]
  | trunc d s bits =>
      simp [symStepO2Ext] at hstep; subst hstep
      refine ⟨rfl, rfl, fun x => ?_, fun x eb o hp => hm.2 x eb o hp⟩
      by_cases hx : x = d
      · subst hx
        simp [o2SymGet_set_self, stepO2Instr, setReg, evalSym, symMaskBits_eq_maskBits,
              o2SymEvalOp_eq env ptrMap sst st hm s]
      · simp [o2SymGet_set_ne _ _ _ _ hx, stepO2Instr, setReg, hx, hm.1 x]
  | gep d base boff =>
      simp only [symStepO2Ext, bind, Option.bind, pure] at hstep
      cases hpb : o2PtrGet sst.ptrs base with
      | none => simp [hpb] at hstep
      | some bo =>
          rcases bo with ⟨eb, o⟩
          simp [hpb] at hstep; subst hstep
          have ⟨hp_eq, ho_eq⟩ := hm.2 base eb o hpb
          refine ⟨rfl, rfl, fun x => hm.1 x, fun x eb' o' hp => ?_⟩
          by_cases hx : x = d
          · subst hx
            simp only [o2PtrGet_set_self, Option.some.injEq, Prod.mk.injEq] at hp
            rcases hp with ⟨rfl, rfl⟩
            simp [stepO2Instr, hp_eq, ho_eq]
          · simp only [o2PtrGet_set_ne _ _ _ _ hx] at hp
            have ⟨h1, h2⟩ := hm.2 x eb' o' hp
            exact ⟨by simp [stepO2Instr, hx, h1], by simp [stepO2Instr, hx, h2]⟩
  | load d ptr off =>
      simp only [symStepO2Ext, bind, Option.bind, pure] at hstep
      cases hpp : o2PtrGet sst.ptrs ptr with
      | none => simp [hpp] at hstep
      | some bo =>
          rcases bo with ⟨eb, o⟩
          simp [hpp] at hstep; subst hstep
          have ⟨hp_eq, ho_eq⟩ := hm.2 ptr eb o hpp
          refine ⟨rfl, rfl, fun x => ?_, fun x eb' o' hp => hm.2 x eb' o' hp⟩
          by_cases hx : x = d
          · subst hx
            simp [o2SymGet_set_self, stepO2Instr, setReg, evalSym, hp_eq, ho_eq, hload]
          · simp [o2SymGet_set_ne _ _ _ _ hx, stepO2Instr, setReg, hx, hm.1 x]
  | _ => simp [symStepO2Ext] at hstep

private theorem symPhiLookup_eq (env : SymEnv) (ptrMap : BitVec 64 → BlockId)
    (sst : O2SymState) (st : O2State) (hm : o2StateMatch env ptrMap sst st) :
    ∀ inc, evalSym env (symPhiLookup st.prevLabel sst.regs inc) = phiLookup st inc
  | [] => by simp [symPhiLookup, phiLookup, evalSym]
  | (lbl, op) :: rest => by
      simp only [symPhiLookup, phiLookup]
      by_cases hl : (lbl == st.prevLabel) = true
      · simp [hl, o2SymEvalOp_eq env ptrMap sst st hm op]
      · simp [hl, symPhiLookup_eq env ptrMap sst st hm rest]

theorem symRunO2InstrsExt_sound (oracle : CallOracle) (env : SymEnv) (ptrMap : BitVec 64 → BlockId)
    (m0 : Mem) (hload : ∀ p off, env.load 0 p off = (m0.load64 (ptrMap p) off).getD 0#64) :
    ∀ instrs sst sst' st,
      st.mem = m0 →
      o2StateMatch env ptrMap sst st →
      symRunO2InstrsExt sst instrs = some sst' →
      let st' := runO2Instrs oracle st instrs
      st'.mem = m0 ∧ st'.prevLabel = st.prevLabel ∧ o2StateMatch env ptrMap sst' st'
  | [], sst, sst', st, hmem, hm, h => by
      simp [symRunO2InstrsExt] at h; subst h; exact ⟨hmem, rfl, hm⟩
  | i :: rest, sst, sst', st, hmem, hm, h => by
      simp only [symRunO2InstrsExt, bind, Option.bind] at h
      cases hs : symStepO2Ext sst i with
      | none => simp [hs] at h
      | some sst1 =>
          simp [hs] at h
          have hload' : ∀ p off, env.load 0 p off = (st.mem.load64 (ptrMap p) off).getD 0#64 := by
            intro p off; rw [hmem]; exact hload p off
          have ⟨hmem1, hpl1, hm1⟩ := symStepO2Ext_sound oracle env ptrMap sst sst1 st i hload' hm hs
          have ⟨hmem2, hpl2, hm2⟩ := symRunO2InstrsExt_sound oracle env ptrMap m0 hload rest sst1 sst'
            (stepO2Instr oracle st i) (by rw [hmem1, hmem]) hm1 h
          exact ⟨hmem2, by simp only [runO2Instrs]; rw [hpl2, hpl1], hm2⟩

theorem resolveO2Phis_sound (oracle : CallOracle) (env : SymEnv) (ptrMap : BitVec 64 → BlockId) :
    ∀ instrs sst sst' rest st,
      o2StateMatch env ptrMap sst st →
      resolveO2Phis st.prevLabel sst instrs = (sst', rest) →
      ∃ stMid,
        runO2Instrs oracle st instrs = runO2Instrs oracle stMid rest ∧
        stMid.mem = st.mem ∧ stMid.prevLabel = st.prevLabel ∧
        o2StateMatch env ptrMap sst' stMid
  | .phi d inc :: tl, sst, sst', rest, st, hm, h => by
      simp only [resolveO2Phis] at h
      let st1 := stepO2Instr oracle st (.phi d inc)
      have hm1 : o2StateMatch env ptrMap
          { sst with regs := o2SymSet sst.regs d (symPhiLookup st.prevLabel sst.regs inc) } st1 := by
        refine ⟨fun x => ?_, fun x eb o hp => hm.2 x eb o hp⟩
        by_cases hx : x = d
        · subst hx
          simp [o2SymGet_set_self, st1, stepO2Instr, setReg, symPhiLookup_eq env ptrMap sst st hm inc]
        · simp [o2SymGet_set_ne _ _ _ _ hx, st1, stepO2Instr, setReg, hx, hm.1 x]
      exact resolveO2Phis_sound oracle env ptrMap tl _ sst' rest st1 hm1 h
  | [], sst, sst', rest, st, hm, h => by
      simp [resolveO2Phis] at h; rcases h with ⟨rfl, rfl⟩; exact ⟨st, rfl, rfl, rfl, hm⟩
  | .copy .. :: _, _, _, _, _, hm, h | .binop .. :: _, _, _, _, _, hm, h
  | .icmp .. :: _, _, _, _, _, hm, h | .select .. :: _, _, _, _, _, hm, h
  | .zext .. :: _, _, _, _, _, hm, h | .sext .. :: _, _, _, _, _, hm, h
  | .trunc .. :: _, _, _, _, _, hm, h | .gep .. :: _, _, _, _, _, hm, h
  | .alloca .. :: _, _, _, _, _, hm, h | .load .. :: _, _, _, _, _, hm, h
  | .store .. :: _, _, _, _, _, hm, h | .call .. :: _, _, _, _, _, hm, h => by
      simp [resolveO2Phis] at h; rcases h with ⟨rfl, rfl⟩; exact ⟨_, rfl, rfl, rfl, hm⟩

theorem symExecO2Block_sound (oracle : CallOracle) (env : SymEnv) (ptrMap : BitVec 64 → BlockId)
    (m0 : Mem) (blocks : List O2Block)
    (hload : ∀ p off, env.load 0 p off = (m0.load64 (ptrMap p) off).getD 0#64) :
    ∀ k lbl sst st e,
      st.mem = m0 →
      o2StateMatch env ptrMap sst st →
      symExecO2Block blocks k st.prevLabel lbl sst = some e →
      evalO2Blocks oracle blocks k lbl st = some (evalSym env e)
  | 0, _, _, _, _, _, _, h => by simp [symExecO2Block] at h
  | k + 1, lbl, sst, st, e, hmem, hm, h => by
      simp only [symExecO2Block, bind, Option.bind, pure] at h
      simp only [evalO2Blocks, findO2Block]
      cases hf : blocks.find? (fun b => b.label == lbl) with
      | none => simp [hf] at h
      | some blk =>
          simp only [hf] at h
          cases hres : resolveO2Phis st.prevLabel sst blk.instrs with
          | mk sstP rest =>
              simp only [hres] at h
              obtain ⟨stMid, hrun_eq, hmemMid, hplMid, hmMid⟩ :=
                resolveO2Phis_sound oracle env ptrMap blk.instrs sst sstP rest st hm hres
              cases hrun : symRunO2InstrsExt sstP rest with
              | none => simp [hrun] at h
              | some sst' =>
                  simp only [hrun] at h
                  have ⟨hmem', _, hm'⟩ := symRunO2InstrsExt_sound oracle env ptrMap m0 hload
                    rest sstP sst' stMid (by rw [hmemMid, hmem]) hmMid hrun
                  have hblklbl : blk.label = lbl := by
                    have hp := List.find?_some hf; simpa using hp
                  simp only [hblklbl]
                  have hrun_eq' : runO2Instrs oracle st blk.instrs = runO2Instrs oracle stMid rest := hrun_eq
                  let stEnd : O2State := { runO2Instrs oracle stMid rest with prevLabel := lbl }
                  have hmFinal : o2StateMatch env ptrMap sst' stEnd := hm'
                  have hmemEnd : stEnd.mem = m0 := hmem'
                  have hterm_eq : ({ runO2Instrs oracle st blk.instrs with prevLabel := lbl } : O2State) = stEnd := by
                    simp [stEnd, hrun_eq']
                  simp only [hterm_eq]
                  cases ht : blk.term with
                  | ret v =>
                      simp [ht] at h; subst h
                      exact congrArg some (o2SymEvalOp_eq env ptrMap sst' stEnd hmFinal v).symm
                  | retVoid =>
                      simp [ht] at h; subst h; simp [evalSym]
                  | br tgt =>
                      simp [ht] at h
                      exact symExecO2Block_sound oracle env ptrMap m0 blocks hload k tgt sst' stEnd e hmemEnd hmFinal h
                  | condBr c tLbl fLbl =>
                      simp only [ht] at h
                      cases hT : symExecO2Block blocks k lbl tLbl sst' with
                      | none => simp [hT] at h
                      | some eT =>
                          cases hF : symExecO2Block blocks k lbl fLbl sst' with
                          | none => simp [hT, hF] at h
                          | some eF =>
                              simp [hT, hF] at h; subst h
                              have hc_eq : evalSym env (o2SymGet sst'.regs c) = stEnd.regs c := hmFinal.1 c
                              simp only [evalSym, hc_eq]
                              rw [hrun_eq']
                              by_cases hc : (stEnd.regs c != 0#64) = true
                              · rw [ite_eq_left hc]
                                have hc' : ((runO2Instrs oracle stMid rest).regs c != 0) = true := hc
                                rw [ite_eq_left hc']
                                exact symExecO2Block_sound oracle env ptrMap m0 blocks hload k tLbl sst' stEnd eT hmemEnd hmFinal hT
                              · rw [ite_eq_right hc]
                                have hc' : ((runO2Instrs oracle stMid rest).regs c != 0) = false := by
                                  cases h' : ((runO2Instrs oracle stMid rest).regs c != 0#64) <;> simp_all [stEnd]
                                rw [ite_eq_right (by rw [hc']; decide)]
                                exact symExecO2Block_sound oracle env ptrMap m0 blocks hload k fLbl sst' stEnd eF hmemEnd hmFinal hF
                  | switchTerm _ _ _ => simp [ht] at h

private theorem initO2SymMatch_aux (env : SymEnv) (ptrMap : BitVec 64 → BlockId)
    (st : O2State) :
    ∀ idx params,
      (∀ i p, params[i]? = some p → st.regs p = env.vars (idx + i) ∧
        st.ptrs p = ptrMap (env.vars (idx + i)) ∧ st.offs p = 0) →
      (∀ r, (∀ p ∈ params, r ≠ p) → evalSym env (o2SymGet (initO2SymParams idx params) r) = st.regs r →
        evalSym env (o2SymGet (initO2SymParams idx params) r) = st.regs r) →
      ∀ r, (r ∈ params → evalSym env (o2SymGet (initO2SymParams idx params) r) = st.regs r) ∧
           (∀ eb o, o2PtrGet (initO2SymPtrs idx params) r = some (eb, o) →
             st.ptrs r = ptrMap (evalSym env eb) ∧ st.offs r = o)
  | idx, [], _, _, r => by
      constructor
      · intro h; cases h
      · intro eb o h; simp [initO2SymPtrs, o2PtrGet] at h
  | idx, p :: ps, hinit, _, r => by
      constructor
      · intro hmem
        by_cases hr : r = p
        · subst hr
          have ⟨hreg, _, _⟩ := hinit 0 r rfl
          simp [initO2SymParams, o2SymGet, evalSym, hreg]
        · have hmem' : r ∈ ps := (List.mem_cons.mp hmem).resolve_left hr
          have hbeq : (p == r) = false := beq_eq_false_iff_ne.mpr (Ne.symm hr)
          have hih := initO2SymMatch_aux env ptrMap st (idx + 1) ps
            (fun i q hq => by
              have hq' : (p :: ps)[i + 1]? = some q := hq
              have := hinit (i + 1) q hq'
              rwa [show idx + 1 + i = idx + (i + 1) by omega])
            (fun _ _ hh => hh) r
          simpa [initO2SymParams, o2SymGet, List.find?, hbeq] using hih.1 hmem'
      · intro eb o hp
        by_cases hr : r = p
        · subst hr
          simp only [initO2SymPtrs, o2PtrGet, List.find?, beq_self_eq_true, Option.some.injEq, Prod.mk.injEq] at hp
          rcases hp with ⟨rfl, rfl⟩
          have ⟨_, hptr, hoff⟩ := hinit 0 r rfl
          exact ⟨by simpa [evalSym] using hptr, hoff⟩
        · have hbeq : (p == r) = false := beq_eq_false_iff_ne.mpr (Ne.symm hr)
          simp only [initO2SymPtrs, o2PtrGet, List.find?, hbeq] at hp
          have hih := initO2SymMatch_aux env ptrMap st (idx + 1) ps
            (fun i q hq => by
              have := hinit (i + 1) q hq
              rwa [show idx + 1 + i = idx + (i + 1) by omega])
            (fun _ _ hh => hh) r
          exact hih.2 eb o hp

private theorem o2SymGet_init_not_mem (r : String) :
    ∀ idx params, r ∉ params → o2SymGet (initO2SymParams idx params) r = .imm 0#64
  | _, [], _ => rfl
  | idx, p :: ps, hnm => by
      have hr : r ≠ p := fun he => hnm (by simp [he])
      have hnm' : r ∉ ps := fun hm => hnm (List.mem_cons_of_mem p hm)
      have hbeq : (p == r) = false := beq_eq_false_iff_ne.mpr (Ne.symm hr)
      simp only [initO2SymParams, o2SymGet, List.find?, hbeq]
      exact o2SymGet_init_not_mem r (idx + 1) ps hnm'

/-- **Concrete Soundness Theorem for `symExecO2Ext`:** -/
theorem symExecO2Ext_sound (oracle : CallOracle) (env : SymEnv) (ptrMap : BitVec 64 → BlockId)
    (lf : O2Func) (st0 : O2State) (e : SymExpr)
    (hpl : st0.prevLabel = "")
    (hload : ∀ p off, env.load 0 p off = (st0.mem.load64 (ptrMap p) off).getD 0#64)
    (hargs : ∀ i p, lf.params[i]? = some p →
      st0.regs p = env.vars i ∧ st0.ptrs p = ptrMap (env.vars i) ∧ st0.offs p = 0)
    (hdef : ∀ r, r ∉ lf.params → st0.regs r = 0#64)
    (h : symExecO2Ext lf = some e) :
    match lf.blocks with
    | [] => False
    | entry :: _ =>
        evalO2Blocks oracle lf.blocks (lf.blocks.length + 1) entry.label st0 = some (evalSym env e) := by
  unfold symExecO2Ext at h
  cases hb : lf.blocks with
  | nil => simp [hb] at h
  | cons entry rest =>
      simp only [hb] at h ⊢
      have hm0 : o2StateMatch env ptrMap (initO2SymState lf.params) st0 := by
        refine ⟨fun r => ?_, fun r eb o hp => ?_⟩
        · by_cases hmem : r ∈ lf.params
          · exact (initO2SymMatch_aux env ptrMap st0 0 lf.params
              (fun i p hp => by simpa using hargs i p hp) (fun _ _ hh => hh) r).1 hmem
          · simp [initO2SymState, o2SymGet_init_not_mem r 0 lf.params hmem, evalSym, hdef r hmem]
        · exact (initO2SymMatch_aux env ptrMap st0 0 lf.params
            (fun i p hp => by simpa using hargs i p hp) (fun _ _ hh => hh) r).2 eb o hp
      rw [← hpl] at h
      exact symExecO2Block_sound oracle env ptrMap st0.mem (entry :: rest) hload
        ((entry :: rest).length + 1) entry.label (initO2SymState lf.params) st0 e rfl hm0 h

/-! ### 4. Expanded Read-Only `X86Func` Symbolic Executor & Concrete Soundness -/

structure X86SymState where
  regs : X86SymRegs
  flags : SymFlags := .none

def sysvRegIdx : Reg64 → Nat
  | .rdi => 0 | .rsi => 1 | .rdx => 2 | .rcx => 3 | .r8 => 4 | .r9 => 5
  | .rax => 6 | .rbx => 7 | .rsp => 8 | .rbp => 9 | .r10 => 10 | .r11 => 11
  | .r12 => 12 | .r13 => 13 | .r14 => 14 | .r15 => 15

def initX86SymRegsSysV : X86SymRegs := fun r => .var (sysvRegIdx r)

def initX86SymState : X86SymState := { regs := initX86SymRegsSysV }

def symX86SrcExt (st : X86SymState) : X86Src → Option SymExpr
  | .reg r => some (st.regs r)
  | .imm v => some (.imm v)
  | .mem (.baseOff b off) =>
      if 0 ≤ off then some (.load64 0 (st.regs b) off.toNat) else none
  | .mem (.baseIdx _ _ _ _) => none

def symStepX86Ext (st : X86SymState) : X86Instr → Option X86SymState
  | .nop => some st
  | .mfence => some st
  | .mov d s => do
      let e ← symX86SrcExt st s
      return { st with regs := x86SymSet st.regs d e }
  | .movzx d s bits => do
      let e ← symX86SrcExt st s
      return { st with regs := x86SymSet st.regs d (.mask e bits) }
  | .movsx d s bits => do
      let e ← symX86SrcExt st s
      return { st with regs := x86SymSet st.regs d (.sext e bits) }
  | .binop op d s => do
      let sop ← x86BinToSym op
      let e ← symX86SrcExt st s
      return { regs := x86SymSet st.regs d (.bin sop (st.regs d) e), flags := .none }
  | .unop .neg d => some { regs := x86SymSet st.regs d (.bin .sub (.imm 0#64) (st.regs d)), flags := .none }
  | .unop .not d => some { regs := x86SymSet st.regs d (.bin .xor (st.regs d) (.imm (~~~0#64))), flags := .none }
  | .unop .inc d => some { regs := x86SymSet st.regs d (.bin .add (st.regs d) (.imm 1#64)), flags := .none }
  | .unop .dec d => some { regs := x86SymSet st.regs d (.bin .sub (st.regs d) (.imm 1#64)), flags := .none }
  | .xchg a b =>
      let va := st.regs a; let vb := st.regs b
      some { st with regs := x86SymSet (x86SymSet st.regs a vb) b va }
  | .lea d (.baseOff b off) =>
      some { st with regs := x86SymSet st.regs d (.bin .add (st.regs b) (.imm (BitVec.ofInt 64 off))) }
  | .lea d (.baseIdx b idx sc off) =>
      some { st with regs := x86SymSet st.regs d (.bin .add (.bin .add (st.regs b) (.bin .mul (st.regs idx) (.imm (BitVec.ofNat 64 sc)))) (.imm (BitVec.ofInt 64 off))) }
  | .cmp l r => do
      let er ← symX86SrcExt st r
      return { st with flags := .sub (st.regs l) er }
  | .test l r => do
      let er ← symX86SrcExt st r
      return { st with flags := .logic (.bin .and (st.regs l) er) }
  | .setcc cond d => do
      let ec ← symX86Cond st.flags cond
      return { st with regs := x86SymSet st.regs d (.sel ec (.imm 1#64) (.imm 0#64)) }
  | .cmovcc cond d s => do
      let ec ← symX86Cond st.flags cond
      let es ← symX86SrcExt st s
      return { st with regs := x86SymSet st.regs d (.sel ec es (st.regs d)) }
  | _ => none

def symExecX86DAG (code : List X86Instr) : Nat → Nat → X86SymState → Option SymExpr
  | 0, _, _ => none
  | fuel + 1, pc, st =>
      match code[pc]? with
      | none => none
      | some .ret => some (st.regs .rax)
      | some (.jmp tgt) => if pc < tgt then symExecX86DAG code fuel tgt st else none
      | some (.jcc cond tgt) =>
          if pc < tgt then do
            let ec ← symX86Cond st.flags cond
            let eT ← symExecX86DAG code fuel tgt st
            let eF ← symExecX86DAG code fuel (pc + 1) st
            return .sel ec eT eF
          else none
      | some ins => do
          let st' ← symStepX86Ext st ins
          symExecX86DAG code fuel (pc + 1) st'

def symExecX86Ext (xf : X86Func) : Option SymExpr :=
  symExecX86DAG xf.code (xf.code.length + 1) 0 initX86SymState

private theorem symX86SrcExt_sound (env : SymEnv) (ss : X86SymState) (st : X86State)
    (hm : x86RegsMatch env ss.regs st)
    (hload : ∀ p off, env.load 0 p off = (st.mem.load64 (st.ptrMap p) off).getD 0#64)
    (s : X86Src) (e : SymExpr) (h : symX86SrcExt ss s = some e) :
    evalSym env e = evalSrc st s := by
  cases s with
  | reg r => simp [symX86SrcExt] at h; subst h; exact hm r
  | imm v => simp [symX86SrcExt] at h; subst h; simp [evalSym, evalSrc]
  | mem a =>
      cases a with
      | baseOff b off =>
          simp only [symX86SrcExt] at h
          by_cases hnn : 0 ≤ off
          · simp [hnn] at h; subst h
            simp [evalSym, evalSrc, loadAddr64, hload, hm b]
          · simp [hnn] at h
      | baseIdx _ _ _ _ => simp [symX86SrcExt] at h

theorem symStepX86Ext_sound (oracle : X86CallOracle) (env : SymEnv)
    (ss ss' : X86SymState) (st : X86State) (ins : X86Instr)
    (hm : x86RegsMatch env ss.regs st)
    (hfm : x86FlagsMatch env ss.flags st.flags)
    (hload : ∀ p off, env.load 0 p off = (st.mem.load64 (st.ptrMap p) off).getD 0#64)
    (hstep : symStepX86Ext ss ins = some ss') :
    let st' := stepX86Instr oracle st ins
    st'.pc = st.pc + 1 ∧ st'.halted = st.halted ∧ st'.retVal = st.retVal ∧
    st'.mem = st.mem ∧ st'.ptrMap = st.ptrMap ∧
    x86RegsMatch env ss'.regs st' ∧ x86FlagsMatch env ss'.flags st'.flags := by
  cases ins with
  | nop | mfence =>
      simp [symStepX86Ext] at hstep; subst hstep
      exact ⟨rfl, rfl, rfl, rfl, rfl, hm, hfm⟩
  | mov d s =>
      simp only [symStepX86Ext, bind, Option.bind, pure] at hstep
      cases hs : symX86SrcExt ss s with
      | none => simp [hs] at hstep
      | some e =>
          simp [hs] at hstep; subst hstep
          refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, hfm⟩
          by_cases hr : r = d
          · subst hr; simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, symX86SrcExt_sound env ss st hm hload s e hs]
          · simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hr, hm r]
  | movzx d s bits =>
      simp only [symStepX86Ext, bind, Option.bind, pure] at hstep
      cases hs : symX86SrcExt ss s with
      | none => simp [hs] at hstep
      | some e =>
          simp [hs] at hstep; subst hstep
          refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, hfm⟩
          by_cases hr : r = d
          · subst hr
            simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, evalSym, symMaskBits_eq_maskZExt, symX86SrcExt_sound env ss st hm hload s e hs]
          · simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hr, hm r]
  | movsx d s bits =>
      simp only [symStepX86Ext, bind, Option.bind, pure] at hstep
      cases hs : symX86SrcExt ss s with
      | none => simp [hs] at hstep
      | some e =>
          simp [hs] at hstep; subst hstep
          refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, hfm⟩
          by_cases hr : r = d
          · subst hr
            simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, evalSym, symSextBits_eq_maskSExt, symX86SrcExt_sound env ss st hm hload s e hs]
          · simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hr, hm r]
  | binop op d s =>
      simp only [symStepX86Ext, bind, Option.bind, pure] at hstep
      cases ho : x86BinToSym op with
      | none => simp [ho] at hstep
      | some sop =>
          cases hs : symX86SrcExt ss s with
          | none => simp [ho, hs] at hstep
          | some e =>
              simp [ho, hs] at hstep; subst hstep
              refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, trivial⟩
              by_cases hr : r = d
              · subst hr
                simp only [x86SymSet, stepX86Instr, X86State.setReg, ↓reduceIte, evalSym]
                rw [hm r, symX86SrcExt_sound env ss st hm hload s e hs]
                cases op <;> simp [x86BinToSym] at ho <;> subst ho <;> rfl
              · simp [x86SymSet, stepX86Instr, X86State.setReg, hr, hm r]
  | unop uop d =>
      cases uop <;> simp [symStepX86Ext] at hstep
      · subst hstep; refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, trivial⟩
        by_cases hr : r = d
        · subst hr; simp [x86SymSet, stepX86Instr, X86State.setReg, evalSym, evalSymBin, evalX86Un, hm r]
        · simp [x86SymSet, stepX86Instr, X86State.setReg, hr, hm r]
      · subst hstep; refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, trivial⟩
        by_cases hr : r = d
        · subst hr
          have hnot : evalSym env (.bin .xor (ss.regs r) (.imm (~~~0#64))) = ~~~st.regs r := by
            simp only [evalSym, evalSymBin, hm r]
            apply BitVec.eq_of_getLsbD_eq; intro i hi
            rw [BitVec.getLsbD_xor, BitVec.getLsbD_not, BitVec.getLsbD_not]
            simp only [hi, decide_true, Bool.true_and, BitVec.getLsbD_zero, Bool.not_false, Bool.xor_true]
          simpa [x86SymSet, stepX86Instr, X86State.setReg, evalX86Un] using hnot
        · simp [x86SymSet, stepX86Instr, X86State.setReg, hr, hm r]
      · subst hstep; refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, trivial⟩
        by_cases hr : r = d
        · subst hr; simp [x86SymSet, stepX86Instr, X86State.setReg, evalSym, evalSymBin, evalX86Un, hm r]
        · simp [x86SymSet, stepX86Instr, X86State.setReg, hr, hm r]
      · subst hstep; refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, trivial⟩
        by_cases hr : r = d
        · subst hr; simp [x86SymSet, stepX86Instr, X86State.setReg, evalSym, evalSymBin, evalX86Un, hm r]
        · simp [x86SymSet, stepX86Instr, X86State.setReg, hr, hm r]
  | xchg a b =>
      simp [symStepX86Ext] at hstep; subst hstep
      refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, hfm⟩
      by_cases hrb : r = b
      · subst hrb
        by_cases hab : r = a
        · subst hab; simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hm r]
        · simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hm a]
      · by_cases hra : r = a
        · subst hra; simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hrb, hm b]
        · simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hrb, hra, hm r]
  | lea d a =>
      cases a with
      | baseOff b off =>
          simp [symStepX86Ext] at hstep; subst hstep
          refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, hfm⟩
          by_cases hr : r = d
          · subst hr; simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, evalSym, evalSymBin, evalAddr, hm b]
          · simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hr, hm r]
      | baseIdx b idx sc off =>
          simp [symStepX86Ext] at hstep; subst hstep
          refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, hfm⟩
          by_cases hr : r = d
          · subst hr; simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, evalSym, evalSymBin, evalAddr, hm b, hm idx]
          · simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hr, hm r]
  | cmp l r =>
      simp only [symStepX86Ext, bind, Option.bind, pure] at hstep
      cases hs : symX86SrcExt ss r with
      | none => simp [hs] at hstep
      | some er =>
          simp [hs] at hstep; subst hstep
          exact ⟨rfl, rfl, rfl, rfl, rfl, hm, by
            simp [x86FlagsMatch, stepX86Instr, hm l, symX86SrcExt_sound env ss st hm hload r er hs]⟩
  | test l r =>
      simp only [symStepX86Ext, bind, Option.bind, pure] at hstep
      cases hs : symX86SrcExt ss r with
      | none => simp [hs] at hstep
      | some er =>
          simp [hs] at hstep; subst hstep
          exact ⟨rfl, rfl, rfl, rfl, rfl, hm, by
            simp [x86FlagsMatch, stepX86Instr, evalSym, evalSymBin, hm l, symX86SrcExt_sound env ss st hm hload r er hs]⟩
  | setcc cond d =>
      simp only [symStepX86Ext, bind, Option.bind, pure] at hstep
      cases hc : symX86Cond ss.flags cond with
      | none => simp [hc] at hstep
      | some ec =>
          simp [hc] at hstep; subst hstep
          refine ⟨rfl, rfl, rfl, rfl, rfl, fun r => ?_, hfm⟩
          by_cases hr : r = d
          · subst hr
            simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, evalSym,
                  symX86Cond_sound env ss.flags st.flags cond ec hfm hc]
          · simp [x86SymSet, stepX86Instr, X86State.setReg, X86State.advance, hr, hm r]
  | cmovcc cond d s =>
      simp only [symStepX86Ext, bind, Option.bind, pure] at hstep
      cases hc : symX86Cond ss.flags cond with
      | none => simp [hc] at hstep
      | some ec =>
          cases hs : symX86SrcExt ss s with
          | none => simp [hc, hs] at hstep
          | some es =>
              simp [hc, hs] at hstep; subst hstep
              refine ⟨by dsimp only [stepX86Instr]; cases evalCond st.flags cond <;> rfl,
                      by dsimp only [stepX86Instr]; cases evalCond st.flags cond <;> rfl,
                      by dsimp only [stepX86Instr]; cases evalCond st.flags cond <;> rfl,
                      by dsimp only [stepX86Instr]; cases evalCond st.flags cond <;> rfl,
                      by dsimp only [stepX86Instr]; cases evalCond st.flags cond <;> rfl, fun r => ?_,
                      by dsimp only [stepX86Instr]; cases evalCond st.flags cond <;> exact hfm⟩
              have hce := symX86Cond_sound env ss.flags st.flags cond ec hfm hc
              have hse := symX86SrcExt_sound env ss st hm hload s es hs
              by_cases hr : r = d
              · subst hr
                simp only [x86SymSet, stepX86Instr, ↓reduceIte, evalSym, hce]
                cases hfl : evalCond st.flags cond <;> simp [X86State.setReg, X86State.advance, hse, hm r]
              · simp only [x86SymSet, stepX86Instr, hr, ↓reduceIte]
                cases hfl : evalCond st.flags cond <;> simp [X86State.setReg, X86State.advance, hr, hm r]
  | _ => simp [symStepX86Ext] at hstep

private theorem symExecX86DAG_other {code : List X86Instr} {fuel pc : Nat} {ss : X86SymState}
    {ins : X86Instr} (hget : code[pc]? = some ins)
    (h1 : ins ≠ .ret) (h2 : ∀ t, ins ≠ .jmp t) (h3 : ∀ c t, ins ≠ .jcc c t) :
    symExecX86DAG code (fuel + 1) pc ss = (symStepX86Ext ss ins >>= symExecX86DAG code fuel (pc + 1)) := by
  cases ins <;> simp_all [symExecX86DAG]

theorem symExecX86DAG_sound (oracle : X86CallOracle) (env : SymEnv) (xf : X86Func) :
    ∀ k pc ss st e,
      st.pc = pc → st.halted = false → st.retVal = none →
      x86RegsMatch env ss.regs st →
      x86FlagsMatch env ss.flags st.flags →
      (∀ p off, env.load 0 p off = (st.mem.load64 (st.ptrMap p) off).getD 0#64) →
      symExecX86DAG xf.code k pc ss = some e →
      runX86 oracle xf (k + 1) st = some (evalSym env e)
  | 0, _, _, _, _, _, _, _, _, _, _, h => by simp [symExecX86DAG] at h
  | k + 1, pc, ss, st, e, hpc, hhalt, hret, hm, hfm, hload, h => by
      cases hget : xf.code[pc]? with
      | none => simp [symExecX86DAG, hget] at h
      | some ins =>
          by_cases hret_i : ins = .ret
          · subst hret_i
            simp [symExecX86DAG, hget] at h; subst h
            have hstep : stepX86 oracle xf st = some { st with halted := true, retVal := some (st.regs .rax) } := by
              simp [stepX86, hhalt, hpc, hget, stepX86Instr]
            simp only [runX86, hret, hstep, hm .rax]
          · by_cases hjm : ∃ t, ins = .jmp t
            · rcases hjm with ⟨tgt, rfl⟩
              simp only [symExecX86DAG, hget] at h
              by_cases hlt : pc < tgt
              · simp [hlt] at h
                have hstep : stepX86 oracle xf st = some { st with pc := tgt } := by
                  simp [stepX86, hhalt, hpc, hget, stepX86Instr]
                have hih := symExecX86DAG_sound oracle env xf k tgt ss { st with pc := tgt } e
                  rfl hhalt hret hm hfm hload h
                rw [runX86, hret, hstep]; exact hih
              · simp [hlt] at h
            · by_cases hjc : ∃ c t, ins = .jcc c t
              · rcases hjc with ⟨cond, tgt, rfl⟩
                simp only [symExecX86DAG, hget] at h
                by_cases hlt : pc < tgt
                · simp only [hlt, ↓reduceIte, bind, Option.bind, pure] at h
                  cases hc : symX86Cond ss.flags cond with
                  | none => simp [hc] at h
                  | some ec =>
                      cases hT : symExecX86DAG xf.code k tgt ss with
                      | none => simp [hc, hT] at h
                      | some eT =>
                          cases hF : symExecX86DAG xf.code k (pc + 1) ss with
                          | none => simp [hc, hT, hF] at h
                          | some eF =>
                              simp [hc, hT, hF] at h; subst h
                              have hce := symX86Cond_sound env ss.flags st.flags cond ec hfm hc
                              simp only [evalSym, hce]
                              by_cases hfl : evalCond st.flags cond = true
                              · have hstep : stepX86 oracle xf st = some { st with pc := tgt } := by
                                  simp [stepX86, hhalt, hpc, hget, stepX86Instr, hfl]
                                have hih := symExecX86DAG_sound oracle env xf k tgt ss { st with pc := tgt } eT
                                  rfl hhalt hret hm hfm hload hT
                                rw [runX86, hret, hstep, if_pos hfl]; exact hih
                              · have hfl' : evalCond st.flags cond = false := by
                                  cases h' : evalCond st.flags cond <;> simp_all
                                have hstep : stepX86 oracle xf st = some st.advance := by
                                  simp [stepX86, hhalt, hpc, hget, stepX86Instr, hfl']
                                have hih := symExecX86DAG_sound oracle env xf k (pc + 1) ss st.advance eF
                                  (by simp [X86State.advance, hpc]) hhalt hret hm hfm hload hF
                                rw [runX86, hret, hstep, if_neg hfl]; exact hih
                · simp [hlt] at h
              · have hnon : symExecX86DAG xf.code (k + 1) pc ss =
                    (symStepX86Ext ss ins >>= symExecX86DAG xf.code k (pc + 1)) :=
                  symExecX86DAG_other hget hret_i (fun t ht => hjm ⟨t, ht⟩) (fun c t ht => hjc ⟨c, t, ht⟩)
                rw [hnon] at h
                simp only [bind, Option.bind] at h
                cases hs : symStepX86Ext ss ins with
                | none => simp [hs] at h
                | some ss' =>
                    simp [hs] at h
                    have ⟨hpc', hhalt', hret', hmem', hpm', hm', hfm'⟩ :=
                      symStepX86Ext_sound oracle env ss ss' st ins hm hfm hload hs
                    have hstep : stepX86 oracle xf st = some (stepX86Instr oracle st ins) := by
                      simp [stepX86, hhalt, hpc, hget]
                    rw [runX86, hret, hstep]
                    exact symExecX86DAG_sound oracle env xf k (pc + 1) ss' (stepX86Instr oracle st ins) e
                      (by omega) (by simpa [hhalt] using hhalt') (by simpa [hret] using hret')
                      hm' hfm' (by intro p off; rw [hmem', hpm']; exact hload p off) h

theorem symExecX86Ext_sound (oracle : X86CallOracle) (env : SymEnv) (xf : X86Func) (st : X86State) (e : SymExpr)
    (hpc : st.pc = 0) (hhalt : st.halted = false) (hret : st.retVal = none)
    (hinit : ∀ r : Reg64, env.vars (sysvRegIdx r) = st.regs r)
    (hload : ∀ p off, env.load 0 p off = (st.mem.load64 (st.ptrMap p) off).getD 0#64)
    (h : symExecX86Ext xf = some e) :
    runX86 oracle xf (xf.code.length + 2) st = some (evalSym env e) :=
  symExecX86DAG_sound oracle env xf (xf.code.length + 1) 0 initX86SymState st e
    hpc hhalt hret (fun r => by simpa [initX86SymState, initX86SymRegsSysV, evalSym] using hinit r)
    trivial hload h

/-! ### 5. Expanded Read-Only `A64Func` Symbolic Executor & Concrete Soundness -/

structure A64SymState where
  regs : A64SymRegs
  flags : SymFlags := .none

def initA64SymState : A64SymState := { regs := initA64SymRegs }

def symStepA64Ext (st : A64SymState) : A64Instr → Option A64SymState
  | .nop => some st
  | .dmb => some st
  | .mov d s => some { st with regs := a64SymSet st.regs d (symA64Src st.regs s) }
  | .adrp d page => some { st with regs := a64SymSet st.regs d (.imm page) }
  | .binop op d l r sf => do
      let sop ← a64BinToSym op
      let el := a64SymGet st.regs l
      let er := symA64Src st.regs r
      let res := .bin sop el er
      let fl := if sf then
          match op with
          | .sub => .sub el er
          | _ => .logic res
        else st.flags
      return { regs := a64SymSet st.regs d res, flags := fl }
  | .cmp l r =>
      some { st with flags := .sub (a64SymGet st.regs l) (symA64Src st.regs r) }
  | .cset d cond => do
      let ec ← symA64Cond st.flags cond
      return { st with regs := a64SymSet st.regs d (.sel ec (.imm 1#64) (.imm 0#64)) }
  | .csel d t f cond => do
      let ec ← symA64Cond st.flags cond
      return { st with regs := a64SymSet st.regs d (.sel ec (a64SymGet st.regs t) (a64SymGet st.regs f)) }
  | .ldr d b off =>
      some { st with regs := a64SymSet st.regs d (.load64 0 (a64SymGet st.regs b) off) }
  | .ldp d1 d2 b off =>
      let base := a64SymGet st.regs b
      let r1 := a64SymSet st.regs d1 (.load64 0 base off)
      some { st with regs := a64SymSet r1 d2 (.load64 0 base (off + 8)) }
  | .ldar d b =>
      some { st with regs := a64SymSet st.regs d (.load64 0 (a64SymGet st.regs b) 0) }
  | _ => none

def symExecA64DAG (code : List A64Instr) : Nat → Nat → A64SymState → Option SymExpr
  | 0, _, _ => none
  | fuel + 1, pc, st =>
      match code[pc]? with
      | none => none
      | some .ret => some (a64SymGet st.regs x0)
      | some (.b tgt) => if pc < tgt then symExecA64DAG code fuel tgt st else none
      | some (.bcond cond tgt) =>
          if pc < tgt then do
            let ec ← symA64Cond st.flags cond
            let eT ← symExecA64DAG code fuel tgt st
            let eF ← symExecA64DAG code fuel (pc + 1) st
            return .sel ec eT eF
          else none
      | some (.cbz r tgt) =>
          if pc < tgt then do
            let eT ← symExecA64DAG code fuel tgt st
            let eF ← symExecA64DAG code fuel (pc + 1) st
            return .sel (.cmp .eq (a64SymGet st.regs r) (.imm 0#64)) eT eF
          else none
      | some (.cbnz r tgt) =>
          if pc < tgt then do
            let eT ← symExecA64DAG code fuel tgt st
            let eF ← symExecA64DAG code fuel (pc + 1) st
            return .sel (.cmp .ne (a64SymGet st.regs r) (.imm 0#64)) eT eF
          else none
      | some ins => do
          let st' ← symStepA64Ext st ins
          symExecA64DAG code fuel (pc + 1) st'

def symExecA64Ext (af : A64Func) : Option SymExpr :=
  symExecA64DAG af.code (af.code.length + 1) 0 initA64SymState

private theorem symA64Src_eq (env : SymEnv) (sr : A64SymRegs) (st : A64State)
    (hm : a64RegsMatch env sr st) (s : A64Src) :
    evalSym env (symA64Src sr s) = evalA64Src st s := by
  cases s with
  | reg r => exact hm r
  | imm v => simp [symA64Src, evalSym, evalA64Src]

private theorem a64SetReg_match (env : SymEnv) (sr : A64SymRegs) (st : A64State)
    (d : A64Reg) (e : SymExpr) (hm : a64RegsMatch env sr st) :
    a64RegsMatch env (a64SymSet sr d e) (st.setReg d (evalSym env e)) := by
  intro r
  by_cases hdz : d = xzr
  · subst hdz
    simp only [a64SymSet, a64SymGet, A64State.setReg, ↓reduceIte]
    exact hm r
  · by_cases hr : r = d
    · subst hr
      simp only [a64SymSet, a64SymGet, hdz, ↓reduceIte, A64State.setReg, A64State.getReg]
    · by_cases hrz : r = xzr
      · subst hrz
        simp [a64SymSet, a64SymGet, A64State.setReg, A64State.getReg, evalSym]
      · have hmr := hm r
        simp only [a64SymGet, A64State.getReg, hrz, ↓reduceIte] at hmr
        simp only [a64SymSet, a64SymGet, hdz, hr, hrz, ↓reduceIte, A64State.setReg, A64State.getReg]
        exact hmr

private theorem a64SetReg_pc (st : A64State) (d : A64Reg) (v : BitVec 64) : (st.setReg d v).pc = st.pc := by
  unfold A64State.setReg; by_cases h : d = xzr <;> simp [h]
private theorem a64SetReg_halted (st : A64State) (d : A64Reg) (v : BitVec 64) : (st.setReg d v).halted = st.halted := by
  unfold A64State.setReg; by_cases h : d = xzr <;> simp [h]
private theorem a64SetReg_retVal (st : A64State) (d : A64Reg) (v : BitVec 64) : (st.setReg d v).retVal = st.retVal := by
  unfold A64State.setReg; by_cases h : d = xzr <;> simp [h]
private theorem a64SetReg_mem (st : A64State) (d : A64Reg) (v : BitVec 64) : (st.setReg d v).mem = st.mem := by
  unfold A64State.setReg; by_cases h : d = xzr <;> simp [h]
private theorem a64SetReg_ptrMap (st : A64State) (d : A64Reg) (v : BitVec 64) : (st.setReg d v).ptrMap = st.ptrMap := by
  unfold A64State.setReg; by_cases h : d = xzr <;> simp [h]
private theorem a64SetReg_flags (st : A64State) (d : A64Reg) (v : BitVec 64) : (st.setReg d v).flags = st.flags := by
  unfold A64State.setReg; by_cases h : d = xzr <;> simp [h]

theorem symStepA64Ext_sound (oracle : A64CallOracle) (env : SymEnv)
    (ss ss' : A64SymState) (st : A64State) (ins : A64Instr)
    (hm : a64RegsMatch env ss.regs st)
    (hfm : a64FlagsMatch env ss.flags st.flags)
    (hload : ∀ p off, env.load 0 p off = (st.mem.load64 (st.ptrMap p) off).getD 0#64)
    (hstep : symStepA64Ext ss ins = some ss') :
    let st' := stepA64Instr oracle st ins
    st'.pc = st.pc + 1 ∧ st'.halted = st.halted ∧ st'.retVal = st.retVal ∧
    st'.mem = st.mem ∧ st'.ptrMap = st.ptrMap ∧
    a64RegsMatch env ss'.regs st' ∧ a64FlagsMatch env ss'.flags st'.flags := by
  cases ins with
  | nop | dmb =>
      simp [symStepA64Ext] at hstep; subst hstep
      exact ⟨rfl, rfl, rfl, rfl, rfl, hm, hfm⟩
  | mov d s =>
      simp [symStepA64Ext] at hstep; subst hstep
      refine ⟨by simp [stepA64Instr, A64State.advance, a64SetReg_pc],
              by simp [stepA64Instr, A64State.advance, a64SetReg_halted],
              by simp [stepA64Instr, A64State.advance, a64SetReg_retVal],
              by simp [stepA64Instr, A64State.advance, a64SetReg_mem],
              by simp [stepA64Instr, A64State.advance, a64SetReg_ptrMap], fun rx => ?_,
              by simpa [stepA64Instr, A64State.advance, a64SetReg_flags] using hfm⟩
      have hrm := a64SetReg_match env ss.regs st d (symA64Src ss.regs s) hm rx
      rw [symA64Src_eq env ss.regs st hm s] at hrm
      exact hrm
  | adrp d page =>
      simp [symStepA64Ext] at hstep; subst hstep
      refine ⟨by simp [stepA64Instr, A64State.advance, a64SetReg_pc],
              by simp [stepA64Instr, A64State.advance, a64SetReg_halted],
              by simp [stepA64Instr, A64State.advance, a64SetReg_retVal],
              by simp [stepA64Instr, A64State.advance, a64SetReg_mem],
              by simp [stepA64Instr, A64State.advance, a64SetReg_ptrMap], fun rx => ?_,
              by simpa [stepA64Instr, A64State.advance, a64SetReg_flags] using hfm⟩
      have hrm := a64SetReg_match env ss.regs st d (.imm page) hm rx
      have hev : evalSym env (.imm page) = page := by simp [evalSym]
      rw [hev] at hrm
      exact hrm
  | binop op d l r sf =>
      simp only [symStepA64Ext, bind, Option.bind, pure] at hstep
      cases ho : a64BinToSym op with
      | none => simp [ho] at hstep
      | some sop =>
          simp [ho] at hstep; subst hstep
          have hbin : evalSymBin sop (st.getReg l) (evalA64Src st r) =
                      evalA64Bin op (st.getReg l) (evalA64Src st r) := by
            cases op <;> simp [a64BinToSym] at ho <;> subst ho <;> rfl
          have heval : evalSym env (.bin sop (a64SymGet ss.regs l) (symA64Src ss.regs r)) =
                       evalA64Bin op (st.getReg l) (evalA64Src st r) := by
            simp only [evalSym, hm l, symA64Src_eq env ss.regs st hm r, hbin]
          refine ⟨rfl,
                  by simp [stepA64Instr, a64SetReg_halted],
                  by simp [stepA64Instr, a64SetReg_retVal],
                  by simp [stepA64Instr, a64SetReg_mem],
                  by simp [stepA64Instr, a64SetReg_ptrMap], ?_, ?_⟩
          · intro rx
            have hrm := a64SetReg_match env ss.regs st d (.bin sop (a64SymGet ss.regs l) (symA64Src ss.regs r)) hm rx
            rw [heval] at hrm
            exact hrm
          · cases sf with
            | false => exact hfm
            | true =>
                cases op <;> simp [a64FlagsMatch, stepA64Instr, evalSym, hm l, symA64Src_eq env ss.regs st hm r, hbin]
  | cmp l r =>
      simp [symStepA64Ext] at hstep; subst hstep
      exact ⟨rfl, rfl, rfl, rfl, rfl, hm, by
        simp [a64FlagsMatch, stepA64Instr, hm l, symA64Src_eq env ss.regs st hm r]⟩
  | cset d cond =>
      simp only [symStepA64Ext, bind, Option.bind, pure] at hstep
      cases hc : symA64Cond ss.flags cond with
      | none => simp [hc] at hstep
      | some ec =>
          simp [hc] at hstep; subst hstep
          have hce := symA64Cond_sound env ss.flags st.flags cond ec hfm hc
          refine ⟨by simp [stepA64Instr, A64State.advance, a64SetReg_pc],
                  by simp [stepA64Instr, A64State.advance, a64SetReg_halted],
                  by simp [stepA64Instr, A64State.advance, a64SetReg_retVal],
                  by simp [stepA64Instr, A64State.advance, a64SetReg_mem],
                  by simp [stepA64Instr, A64State.advance, a64SetReg_ptrMap], fun rx => ?_,
                  by simpa [stepA64Instr, A64State.advance, a64SetReg_flags] using hfm⟩
          have hrm := a64SetReg_match env ss.regs st d (.sel ec (.imm 1#64) (.imm 0#64)) hm rx
          have hev : evalSym env (.sel ec (.imm 1#64) (.imm 0#64)) =
                     (if evalA64Cond st.flags cond then 1#64 else 0#64) := by
            simp [evalSym, hce]
          rw [hev] at hrm; exact hrm
  | csel d t f cond =>
      simp only [symStepA64Ext, bind, Option.bind, pure] at hstep
      cases hc : symA64Cond ss.flags cond with
      | none => simp [hc] at hstep
      | some ec =>
          simp [hc] at hstep; subst hstep
          have hce := symA64Cond_sound env ss.flags st.flags cond ec hfm hc
          refine ⟨by simp [stepA64Instr, A64State.advance, a64SetReg_pc],
                  by simp [stepA64Instr, A64State.advance, a64SetReg_halted],
                  by simp [stepA64Instr, A64State.advance, a64SetReg_retVal],
                  by simp [stepA64Instr, A64State.advance, a64SetReg_mem],
                  by simp [stepA64Instr, A64State.advance, a64SetReg_ptrMap], fun rx => ?_,
                  by simpa [stepA64Instr, A64State.advance, a64SetReg_flags] using hfm⟩
          have hrm := a64SetReg_match env ss.regs st d (.sel ec (a64SymGet ss.regs t) (a64SymGet ss.regs f)) hm rx
          have hev : evalSym env (.sel ec (a64SymGet ss.regs t) (a64SymGet ss.regs f)) =
                     (if evalA64Cond st.flags cond then st.getReg t else st.getReg f) := by
            simp [evalSym, hce, hm t, hm f]
          rw [hev] at hrm; exact hrm
  | ldr d b off =>
      simp [symStepA64Ext] at hstep; subst hstep
      refine ⟨by simp [stepA64Instr, A64State.advance, a64SetReg_pc],
              by simp [stepA64Instr, A64State.advance, a64SetReg_halted],
              by simp [stepA64Instr, A64State.advance, a64SetReg_retVal],
              by simp [stepA64Instr, A64State.advance, a64SetReg_mem],
              by simp [stepA64Instr, A64State.advance, a64SetReg_ptrMap], fun rx => ?_,
              by simpa [stepA64Instr, A64State.advance, a64SetReg_flags] using hfm⟩
      have hrm := a64SetReg_match env ss.regs st d (.load64 0 (a64SymGet ss.regs b) off) hm rx
      have hev : evalSym env (.load64 0 (a64SymGet ss.regs b) off) =
                 (st.mem.load64 (st.ptrMap (st.getReg b)) off).getD 0#64 := by
        simp [evalSym, hm b, hload]
      rw [hev] at hrm; exact hrm
  | ldp d1 d2 b off =>
      simp [symStepA64Ext] at hstep; subst hstep
      refine ⟨by simp [stepA64Instr, A64State.advance, a64SetReg_pc],
              by simp [stepA64Instr, A64State.advance, a64SetReg_halted],
              by simp [stepA64Instr, A64State.advance, a64SetReg_retVal],
              by simp [stepA64Instr, A64State.advance, a64SetReg_mem],
              by simp [stepA64Instr, A64State.advance, a64SetReg_ptrMap], fun rx => ?_,
              by simpa [stepA64Instr, A64State.advance, a64SetReg_flags] using hfm⟩
      have hm1 := a64SetReg_match env ss.regs st d1 (.load64 0 (a64SymGet ss.regs b) off) hm
      have hm2 := a64SetReg_match env (a64SymSet ss.regs d1 (.load64 0 (a64SymGet ss.regs b) off))
        (st.setReg d1 (evalSym env (.load64 0 (a64SymGet ss.regs b) off)))
        d2 (.load64 0 (a64SymGet ss.regs b) (off + 8)) hm1 rx
      have hev1 : evalSym env (.load64 0 (a64SymGet ss.regs b) off) =
                  (st.mem.load64 (st.ptrMap (st.getReg b)) off).getD 0#64 := by
        simp [evalSym, hm b, hload]
      have hev2 : evalSym env (.load64 0 (a64SymGet ss.regs b) (off + 8)) =
                  (st.mem.load64 (st.ptrMap (st.getReg b)) (off + 8)).getD 0#64 := by
        simp [evalSym, hm b, hload]
      rw [hev1, hev2] at hm2; exact hm2
  | ldar d b =>
      simp [symStepA64Ext] at hstep; subst hstep
      refine ⟨by simp [stepA64Instr, A64State.advance, a64SetReg_pc],
              by simp [stepA64Instr, A64State.advance, a64SetReg_halted],
              by simp [stepA64Instr, A64State.advance, a64SetReg_retVal],
              by simp [stepA64Instr, A64State.advance, a64SetReg_mem],
              by simp [stepA64Instr, A64State.advance, a64SetReg_ptrMap], fun rx => ?_,
              by simpa [stepA64Instr, A64State.advance, a64SetReg_flags] using hfm⟩
      have hrm := a64SetReg_match env ss.regs st d (.load64 0 (a64SymGet ss.regs b) 0) hm rx
      have hev : evalSym env (.load64 0 (a64SymGet ss.regs b) 0) =
                 (st.mem.load64 (st.ptrMap (st.getReg b)) 0).getD 0#64 := by
        simp [evalSym, hm b, hload]
      rw [hev] at hrm; exact hrm
  | _ => simp [symStepA64Ext] at hstep

private theorem symExecA64DAG_other {code : List A64Instr} {fuel pc : Nat} {ss : A64SymState}
    {ins : A64Instr} (hget : code[pc]? = some ins)
    (h1 : ins ≠ .ret) (h2 : ∀ t, ins ≠ .b t) (h3 : ∀ c t, ins ≠ .bcond c t)
    (h4 : ∀ r t, ins ≠ .cbz r t) (h5 : ∀ r t, ins ≠ .cbnz r t) :
    symExecA64DAG code (fuel + 1) pc ss = (symStepA64Ext ss ins >>= symExecA64DAG code fuel (pc + 1)) := by
  cases ins <;> simp_all [symExecA64DAG]

theorem symExecA64DAG_sound (oracle : A64CallOracle) (env : SymEnv) (af : A64Func) :
    ∀ k pc ss st e,
      st.pc = pc → st.halted = false → st.retVal = none →
      a64RegsMatch env ss.regs st →
      a64FlagsMatch env ss.flags st.flags →
      (∀ p off, env.load 0 p off = (st.mem.load64 (st.ptrMap p) off).getD 0#64) →
      symExecA64DAG af.code k pc ss = some e →
      runA64 oracle af (k + 1) st = some (evalSym env e)
  | 0, _, _, _, _, _, _, _, _, _, _, h => by simp [symExecA64DAG] at h
  | k + 1, pc, ss, st, e, hpc, hhalt, hret, hm, hfm, hload, h => by
      cases hget : af.code[pc]? with
      | none => simp [symExecA64DAG, hget] at h
      | some ins =>
          by_cases hri : ins = .ret
          · subst hri
            simp [symExecA64DAG, hget] at h; subst h
            have hstep : stepA64 oracle af st = some { st with halted := true, retVal := some (st.getReg x0) } := by
              simp [stepA64, hhalt, hpc, hget, stepA64Instr]
            simp only [runA64, hret, hstep, hm x0]
          · by_cases hb : ∃ t, ins = .b t
            · rcases hb with ⟨tgt, rfl⟩
              simp only [symExecA64DAG, hget] at h
              by_cases hlt : pc < tgt
              · simp [hlt] at h
                have hstep : stepA64 oracle af st = some { st with pc := tgt } := by
                  simp [stepA64, hhalt, hpc, hget, stepA64Instr]
                have hih := symExecA64DAG_sound oracle env af k tgt ss { st with pc := tgt } e
                  rfl hhalt hret hm hfm hload h
                rw [runA64, hret, hstep]; exact hih
              · simp [hlt] at h
            · by_cases hbc : ∃ c t, ins = .bcond c t
              · rcases hbc with ⟨cond, tgt, rfl⟩
                simp only [symExecA64DAG, hget] at h
                by_cases hlt : pc < tgt
                · simp only [hlt, ↓reduceIte, bind, Option.bind, pure] at h
                  cases hc : symA64Cond ss.flags cond with
                  | none => simp [hc] at h
                  | some ec =>
                      cases hT : symExecA64DAG af.code k tgt ss with
                      | none => simp [hc, hT] at h
                      | some eT =>
                          cases hF : symExecA64DAG af.code k (pc + 1) ss with
                          | none => simp [hc, hT, hF] at h
                          | some eF =>
                              simp [hc, hT, hF] at h; subst h
                              have hce := symA64Cond_sound env ss.flags st.flags cond ec hfm hc
                              simp only [evalSym, hce]
                              by_cases hfl : evalA64Cond st.flags cond = true
                              · have hstep : stepA64 oracle af st = some { st with pc := tgt } := by
                                  simp [stepA64, hhalt, hpc, hget, stepA64Instr, hfl]
                                have hih := symExecA64DAG_sound oracle env af k tgt ss { st with pc := tgt } eT
                                  rfl hhalt hret hm hfm hload hT
                                rw [runA64, hret, hstep, if_pos hfl]; exact hih
                              · have hfl' : evalA64Cond st.flags cond = false := by
                                  cases h' : evalA64Cond st.flags cond <;> simp_all
                                have hstep : stepA64 oracle af st = some st.advance := by
                                  simp [stepA64, hhalt, hpc, hget, stepA64Instr, hfl']
                                have hih := symExecA64DAG_sound oracle env af k (pc + 1) ss st.advance eF
                                  (by simp [A64State.advance, hpc]) hhalt hret hm hfm hload hF
                                rw [runA64, hret, hstep, if_neg hfl]; exact hih
                · simp [hlt] at h
              · by_cases hcz : ∃ r t, ins = .cbz r t
                · rcases hcz with ⟨r, tgt, rfl⟩
                  simp only [symExecA64DAG, hget] at h
                  by_cases hlt : pc < tgt
                  · simp only [hlt, ↓reduceIte, bind, Option.bind, pure] at h
                    cases hT : symExecA64DAG af.code k tgt ss with
                    | none => simp [hT] at h
                    | some eT =>
                        cases hF : symExecA64DAG af.code k (pc + 1) ss with
                        | none => simp [hT, hF] at h
                        | some eF =>
                            simp [hT, hF] at h; subst h
                            have hz_eq : (evalSym env (.cmp .eq (a64SymGet ss.regs r) (.imm 0#64)) != 0#64) =
                                         (st.getReg r == 0#64) := by
                              simp only [evalSym, evalSymCmp, hm r]
                              by_cases hz : st.getReg r = 0#64 <;> simp [hz]
                            simp only [evalSym] at hz_eq ⊢
                            rw [hz_eq]
                            by_cases hz : (st.getReg r == 0#64) = true
                            · have hstep : stepA64 oracle af st = some { st with pc := tgt } := by
                                simp [stepA64, hhalt, hpc, hget, stepA64Instr, hz]
                              have hih := symExecA64DAG_sound oracle env af k tgt ss { st with pc := tgt } eT
                                rfl hhalt hret hm hfm hload hT
                              rw [runA64, hret, hstep, if_pos hz]; exact hih
                            · have hz' : (st.getReg r == 0#64) = false := by
                                cases h' : (st.getReg r == 0#64) <;> simp_all
                              have hstep : stepA64 oracle af st = some st.advance := by
                                simp [stepA64, hhalt, hpc, hget, stepA64Instr, hz']
                              have hih := symExecA64DAG_sound oracle env af k (pc + 1) ss st.advance eF
                                (by simp [A64State.advance, hpc]) hhalt hret hm hfm hload hF
                              rw [runA64, hret, hstep, if_neg hz]; exact hih
                  · simp [hlt] at h
                · by_cases hcn : ∃ r t, ins = .cbnz r t
                  · rcases hcn with ⟨r, tgt, rfl⟩
                    simp only [symExecA64DAG, hget] at h
                    by_cases hlt : pc < tgt
                    · simp only [hlt, ↓reduceIte, bind, Option.bind, pure] at h
                      cases hT : symExecA64DAG af.code k tgt ss with
                      | none => simp [hT] at h
                      | some eT =>
                          cases hF : symExecA64DAG af.code k (pc + 1) ss with
                          | none => simp [hT, hF] at h
                          | some eF =>
                              simp [hT, hF] at h; subst h
                              have hz_eq : (evalSym env (.cmp .ne (a64SymGet ss.regs r) (.imm 0#64)) != 0#64) =
                                           (st.getReg r != 0#64) := by
                                simp only [evalSym, evalSymCmp, hm r]
                                by_cases hz : st.getReg r = 0#64 <;> simp [hz]
                              simp only [evalSym] at hz_eq ⊢
                              rw [hz_eq]
                              by_cases hz : (st.getReg r != 0#64) = true
                              · have hstep : stepA64 oracle af st = some { st with pc := tgt } := by
                                  simp [stepA64, hhalt, hpc, hget, stepA64Instr, hz]
                                have hih := symExecA64DAG_sound oracle env af k tgt ss { st with pc := tgt } eT
                                  rfl hhalt hret hm hfm hload hT
                                rw [runA64, hret, hstep, if_pos hz]; exact hih
                              · have hz' : (st.getReg r != 0#64) = false := by
                                  cases h' : (st.getReg r != 0#64) <;> simp_all
                                have hstep : stepA64 oracle af st = some st.advance := by
                                  simp [stepA64, hhalt, hpc, hget, stepA64Instr, hz']
                                have hih := symExecA64DAG_sound oracle env af k (pc + 1) ss st.advance eF
                                  (by simp [A64State.advance, hpc]) hhalt hret hm hfm hload hF
                                rw [runA64, hret, hstep, if_neg hz]; exact hih
                    · simp [hlt] at h
                  · have hnon : symExecA64DAG af.code (k + 1) pc ss =
                        (symStepA64Ext ss ins >>= symExecA64DAG af.code k (pc + 1)) :=
                      symExecA64DAG_other hget hri (fun t ht => hb ⟨t, ht⟩) (fun c t ht => hbc ⟨c, t, ht⟩)
                        (fun r t ht => hcz ⟨r, t, ht⟩) (fun r t ht => hcn ⟨r, t, ht⟩)
                    rw [hnon] at h
                    simp only [bind, Option.bind] at h
                    cases hs : symStepA64Ext ss ins with
                    | none => simp [hs] at h
                    | some ss' =>
                        simp [hs] at h
                        have ⟨hpc', hhalt', hret', hmem', hpm', hm', hfm'⟩ :=
                          symStepA64Ext_sound oracle env ss ss' st ins hm hfm hload hs
                        have hstep : stepA64 oracle af st = some (stepA64Instr oracle st ins) := by
                          simp [stepA64, hhalt, hpc, hget]
                        rw [runA64, hret, hstep]
                        exact symExecA64DAG_sound oracle env af k (pc + 1) ss' (stepA64Instr oracle st ins) e
                          (by omega) (by simpa [hhalt] using hhalt') (by simpa [hret] using hret')
                          hm' hfm' (by intro p off; rw [hmem', hpm']; exact hload p off) h

theorem symExecA64Ext_sound (oracle : A64CallOracle) (env : SymEnv) (af : A64Func) (st : A64State) (e : SymExpr)
    (hpc : st.pc = 0) (hhalt : st.halted = false) (hret : st.retVal = none)
    (hinit : ∀ r : A64Reg, env.vars r.val = st.getReg r)
    (hload : ∀ p off, env.load 0 p off = (st.mem.load64 (st.ptrMap p) off).getD 0#64)
    (h : symExecA64Ext af = some e) :
    runA64 oracle af (af.code.length + 2) st = some (evalSym env e) :=
  symExecA64DAG_sound oracle env af (af.code.length + 1) 0 initA64SymState st e
    hpc hhalt hret (fun r => by
      by_cases hrz : r = xzr
      · subst hrz; simp [a64SymGet, A64State.getReg, evalSym]
      · simpa [initA64SymState, initA64SymRegs, a64SymGet, hrz, evalSym] using hinit r)
    trivial hload h

/-! ### 6. Expanded `CFunc` Symbolic Executor (`shl`/`shr`, `cmp`, `field`, `call`, `ifElse`) -/

def cBinToSymExt : CBinOp → Option (Sum SymBinOp SymCmpOp)
  | .add => some (.inl .add) | .sub => some (.inl .sub) | .mul => some (.inl .mul)
  | .band => some (.inl .and) | .bor => some (.inl .or) | .bxor => some (.inl .xor)
  | .shl => some (.inl .shl) | .shr => some (.inl .lshr)
  | .eq => some (.inr .eq) | .ne => some (.inr .ne)
  | .lt => some (.inr .slt) | .le => some (.inr .sle)
  | .gt => some (.inr .sgt) | .ge => some (.inr .sge)
  | _ => none

def symEvalCExprExt (fieldOff : String → Option Nat) (senv : O2SymEnv) : CExpr → Option SymExpr
  | .int n => some (.imm (BitVec.ofInt 64 n))
  | .bool b => some (.imm (if b then 1#64 else 0#64))
  | .var name => some (o2SymGet senv name)
  | .field base f => do
      let eb ← symEvalCExprExt fieldOff senv base
      let off ← fieldOff f
      return .load64 0 eb off
  | .unop .neg e => do
      let ve ← symEvalCExprExt fieldOff senv e
      return .bin .sub (.imm 0#64) ve
  | .unop .bnot e => do
      let ve ← symEvalCExprExt fieldOff senv e
      return .bin .xor ve (.imm (~~~0#64))
  | .unop .not e => do
      let ve ← symEvalCExprExt fieldOff senv e
      return .cmp .eq ve (.imm 0#64)
  | .binop op l r => do
      let el ← symEvalCExprExt fieldOff senv l
      let er ← symEvalCExprExt fieldOff senv r
      match cBinToSymExt op with
      | some (.inl sop) => some (.bin sop el er)
      | some (.inr cop) => some (.cmp cop el er)
      | none => none
  | .ite c t f => do
      let ec ← symEvalCExprExt fieldOff senv c
      let et ← symEvalCExprExt fieldOff senv t
      let ef ← symEvalCExprExt fieldOff senv f
      return .sel ec et ef
  | _ => none

def symExecCStmtExt (fieldOff : String → Option Nat) (senv : O2SymEnv) : CStmt → Option (O2SymEnv × Option SymExpr)
  | .nop => some (senv, none)
  | .ret e => do
      let ve ← symEvalCExprExt fieldOff senv e
      return (senv, some ve)
  | .assignLocal x e => do
      let ve ← symEvalCExprExt fieldOff senv e
      return (o2SymSet senv x ve, none)
  | .seq s1 s2 => do
      let (senv1, r1) ← symExecCStmtExt fieldOff senv s1
      match r1 with
      | some v => return (senv1, some v)
      | none => symExecCStmtExt fieldOff senv1 s2
  | .ifElse c sT sF => do
      let ec ← symEvalCExprExt fieldOff senv c
      let (_, rT) ← symExecCStmtExt fieldOff senv sT
      let (_, rF) ← symExecCStmtExt fieldOff senv sF
      match rT, rF with
      | some vT, some vF => return (senv, some (.sel ec vT vF))
      | _, _ => none
  | _ => none

def symExecCFuncExt (fieldOff : String → Option Nat) (cf : CFunc) : Option SymExpr := do
  let (_, r) ← symExecCStmtExt fieldOff (initO2SymParams 0 cf.params) cf.body
  r.orElse (fun _ => some (.imm 0#64))

/-! ### 7. Extended Normalization, Commutative Equivalence & End-to-End Checkers -/

private theorem eval_symMaskBits_cmp (env : SymEnv) (op : SymCmpOp) (a b : SymExpr) (bits : Nat)
    (hbits : bits ≥ 1) :
    symMaskBits (evalSymCmp op (evalSym env a) (evalSym env b)) bits =
      evalSymCmp op (evalSym env a) (evalSym env b) := by
  have hm0 : symMaskBits 0#64 bits = 0#64 := by
    unfold symMaskBits; by_cases h : bits ≥ 64 <;> simp [h]
  have hm1 : symMaskBits 1#64 bits = 1#64 := by
    unfold symMaskBits
    by_cases h : bits ≥ 64
    · simp [h]
    · simp only [h, ↓reduceIte]
      apply BitVec.eq_of_getLsbD_eq; intro i hi
      by_cases hi0 : i = 0
      · subst hi0
        have hpos : 1 < 2 ^ bits := by
          calc 1 < 2 ^ 1 := by omega
            _ ≤ 2 ^ bits := Nat.pow_le_pow_right (by omega) hbits
        have hlt64 : 2 ^ bits < 2 ^ 64 := Nat.pow_lt_pow_right (by omega) (by omega)
        have hpow : (1#64 <<< bits).toNat = 2 ^ bits := by
          rw [BitVec.toNat_shiftLeft, BitVec.toNat_ofNat, Nat.shiftLeft_eq,
              Nat.mod_eq_of_lt (show 1 < 2 ^ 64 by decide), Nat.one_mul]
          exact Nat.mod_eq_of_lt hlt64
        have hsub : ((1#64 <<< bits) - 1#64).toNat = 2 ^ bits - 1 := by
          rw [BitVec.toNat_sub, hpow, BitVec.toNat_ofNat]; omega
        have hodd : (2 ^ bits - 1) % 2 = 1 := by
          have hev : 2 ^ bits = 2 * 2 ^ (bits - 1) := by
            rw [Nat.mul_comm, ← Nat.pow_succ]; congr 1; omega
          have hp : 0 < 2 ^ (bits - 1) := Nat.two_pow_pos _
          omega
        rw [BitVec.getLsbD_and]
        have h1 : (1#64).getLsbD 0 = true := by decide
        have hm : ((1#64 <<< bits) - 1#64).getLsbD 0 = true := by
          simp only [BitVec.getLsbD, hsub, Nat.testBit, Nat.shiftRight_zero]
          rw [Nat.and_comm, Nat.and_one_is_mod, hodd]
          rfl
        rw [h1, hm]; rfl
      · have h1 : (1#64).getLsbD i = false := by
          have hlt : 1 < 2 ^ i := by
            calc 1 < 2 ^ 1 := by omega
              _ ≤ 2 ^ i := Nat.pow_le_pow_right (by omega) (by omega)
          have hdiv : 1 / 2 ^ i = 0 := Nat.div_eq_of_lt hlt
          simp only [BitVec.getLsbD, BitVec.toNat_ofNat, Nat.testBit, Nat.shiftRight_eq_div_pow]
          rw [show 1 % 2 ^ 64 = 1 from Nat.mod_eq_of_lt (by decide), hdiv]; rfl
        simp [BitVec.getLsbD_and, h1]
  have hbit : ∀ p : Bool, symMaskBits (if p then 1#64 else 0#64) bits = (if p then 1#64 else 0#64) := by
    intro p; cases p <;> simp [hm0, hm1]
  cases op <;> exact hbit _

private theorem eval_sel_cmp_10 (env : SymEnv) (op : SymCmpOp) (a b : SymExpr) :
    (if evalSymCmp op (evalSym env a) (evalSym env b) != 0#64 then 1#64 else 0#64) =
      evalSymCmp op (evalSym env a) (evalSym env b) := by
  have hsel : ∀ p : Bool, (if (if p then 1#64 else 0#64) != 0#64 then 1#64 else 0#64) = (if p then 1#64 else 0#64) := by
    intro p; cases p <;> decide
  cases op <;> exact hsel _

private theorem eval_mkAdd' (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkAdd l r) = evalSym env l + evalSym env r := by
  unfold mkAdd
  split <;> simp_all [evalSym, evalSymBin]

private theorem eval_mkSub' (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkSub l r) = evalSym env l - evalSym env r := by
  unfold mkSub
  split
  · simp [evalSym]
  · simp [evalSym]
  · cases heq : symEq l r with
    | true =>
        have h : l = r := symEq_eq l r heq
        subst h
        simp [heq, evalSym]
    | false =>
        simp [heq, evalSym, evalSymBin]

private theorem eval_mkMul' (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkMul l r) = evalSym env l * evalSym env r := by
  unfold mkMul
  split <;> simp_all [evalSym, evalSymBin]

private theorem eval_mkAnd' (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkAnd l r) = evalSym env l &&& evalSym env r := by
  unfold mkAnd
  split
  · simp [evalSym]
  · simp [evalSym]
  · simp [evalSym]
  · cases heq : symEq l r with
    | true =>
        have h : l = r := symEq_eq l r heq
        subst h
        simp [heq]
    | false =>
        simp [heq, evalSym, evalSymBin]

private theorem eval_mkOr' (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkOr l r) = evalSym env l ||| evalSym env r := by
  unfold mkOr
  split
  · simp [evalSym]
  · simp [evalSym]
  · simp [evalSym]
  · cases heq : symEq l r with
    | true =>
        have h : l = r := symEq_eq l r heq
        subst h
        simp [heq]
    | false =>
        simp [heq, evalSym, evalSymBin]

private theorem eval_mkXor' (env : SymEnv) (l r : SymExpr) :
    evalSym env (mkXor l r) = evalSym env l ^^^ evalSym env r := by
  unfold mkXor
  split
  · simp [evalSym]
  · simp [evalSym]
  · simp [evalSym]
  · cases heq : symEq l r with
    | true =>
        have h : l = r := symEq_eq l r heq
        subst h
        simp [heq, evalSym]
    | false =>
        simp [heq, evalSym, evalSymBin]

private theorem eval_mkShift' (env : SymEnv) (op : SymBinOp)
    (h0 : ∀ x, evalSymBin op x 0#64 = x) (l r : SymExpr) :
    evalSym env (mkShift op l r) = evalSymBin op (evalSym env l) (evalSym env r) := by
  unfold mkShift
  split
  · simp [evalSym]
  · simp only [evalSym]; exact (h0 _).symm
  · simp [evalSym]

def mkNormCmp (op : SymCmpOp) (l r : SymExpr) : SymExpr :=
  match l, r with
  | .imm a, .imm b => .imm (evalSymCmp op a b)
  | l', r' => .cmp op l' r'

private theorem eval_mkNormCmp (env : SymEnv) (op : SymCmpOp) (l r : SymExpr) :
    evalSym env (mkNormCmp op l r) = evalSym env (.cmp op l r) := by
  unfold mkNormCmp
  split <;> simp [evalSym]

private def mkNormSelEq (c t f : SymExpr) : SymExpr :=
  if symEq t f then t else .sel c t f

private theorem eval_mkNormSelEq (env : SymEnv) (c t f : SymExpr) :
    evalSym env (mkNormSelEq c t f) = evalSym env (.sel c t f) := by
  unfold mkNormSelEq
  by_cases heq : symEq t f = true
  · simp only [heq, ↓reduceIte, evalSym]
    rw [symEq_eq t f heq]
    split <;> rfl
  · simp only [heq, Bool.false_eq_true, ↓reduceIte]

def mkNormSelFull (c t f : SymExpr) : SymExpr :=
  match c with
  | .imm cv => if cv != 0#64 then t else f
  | .cmp op a b =>
      match t, f with
      | .imm 1#64, .imm 0#64 => .cmp op a b
      | t', f' => mkNormSelEq (.cmp op a b) t' f'
  | c' => mkNormSelEq c' t f

private theorem eval_mkNormSelFull (env : SymEnv) (c t f : SymExpr) :
    evalSym env (mkNormSelFull c t f) = evalSym env (.sel c t f) := by
  unfold mkNormSelFull
  cases c with
  | imm cv =>
      simp only [evalSym]
      split <;> rfl
  | cmp op a b =>
      dsimp only []
      split
      · simp only [evalSym]; exact (eval_sel_cmp_10 env op a b).symm
      · exact eval_mkNormSelEq env (.cmp op a b) _ _
  | _ => exact eval_mkNormSelEq env _ t f

def mkNormMaskFull (e : SymExpr) (bits : Nat) : SymExpr :=
  match e with
  | .imm v => .imm (symMaskBits v bits)
  | .cmp op a b => if bits ≥ 1 then .cmp op a b else .mask (.cmp op a b) bits
  | .sel c (.imm 1#64) (.imm 0#64) =>
      if bits ≥ 1 then .sel c (.imm 1#64) (.imm 0#64)
      else .mask (.sel c (.imm 1#64) (.imm 0#64)) bits
  | e' => if bits ≥ 64 then e' else .mask e' bits

private theorem eval_mkNormMaskFull (env : SymEnv) (e : SymExpr) (bits : Nat) :
    evalSym env (mkNormMaskFull e bits) = evalSym env (.mask e bits) := by
  unfold mkNormMaskFull
  split
  · simp [evalSym]
  · rename_i op a b
    by_cases hb : bits ≥ 1
    · simp only [hb, ↓reduceIte, evalSym]
      exact (eval_symMaskBits_cmp env op a b bits hb).symm
    · simp only [hb, ↓reduceIte]
  · rename_i c
    by_cases hb : bits ≥ 1
    · simp only [hb, ↓reduceIte, evalSym]
      by_cases hc : (evalSym env c != 0#64) = true
      · simp only [hc, ↓reduceIte]
        have hm1 : symMaskBits 1#64 bits = 1#64 := by
          have := eval_symMaskBits_cmp env .eq (.imm 0#64) (.imm 0#64) bits hb
          simpa [evalSymCmp, evalSym] using this
        exact hm1.symm
      · simp only [hc, Bool.false_eq_true, ↓reduceIte]
        unfold symMaskBits; by_cases h64 : bits ≥ 64 <;> simp [h64]
    · simp only [hb, ↓reduceIte]
  · by_cases h64 : bits ≥ 64
    · simp [h64, evalSym, symMaskBits]
    · simp only [h64, ↓reduceIte]

def mkNormSext (e : SymExpr) (bits : Nat) : SymExpr :=
  match e with
  | .imm v => .imm (symSextBits v bits)
  | e' => if bits == 0 || bits ≥ 64 then e' else .sext e' bits

private theorem eval_mkNormSext (env : SymEnv) (e : SymExpr) (bits : Nat) :
    evalSym env (mkNormSext e bits) = evalSym env (.sext e bits) := by
  unfold mkNormSext
  cases e with
  | imm v => simp [evalSym]
  | _ =>
      dsimp only []
      by_cases hb : (bits == 0 || decide (bits ≥ 64)) = true
      · simp [hb, evalSym, symSextBits]
      · simp only [hb, Bool.false_eq_true, ↓reduceIte]

mutual
/-- Purely structural normalizer (compiles to `brecOn`, never `WellFounded.fix`) so
`by decide` reduces in the Lean kernel across `SymExpr.call` lists. -/
def normSymStruct : SymExpr → SymExpr
  | .bin .add l r => mkAdd (normSymStruct l) (normSymStruct r)
  | .bin .sub l r => mkSub (normSymStruct l) (normSymStruct r)
  | .bin .mul l r => mkMul (normSymStruct l) (normSymStruct r)
  | .bin .and l r => mkAnd (normSymStruct l) (normSymStruct r)
  | .bin .or l r => mkOr (normSymStruct l) (normSymStruct r)
  | .bin .xor l r => mkXor (normSymStruct l) (normSymStruct r)
  | .bin .shl l r => mkShift .shl (normSymStruct l) (normSymStruct r)
  | .bin .lshr l r => mkShift .lshr (normSymStruct l) (normSymStruct r)
  | .bin .ashr l r => mkShift .ashr (normSymStruct l) (normSymStruct r)
  | .cmp op l r => mkNormCmp op (normSymStruct l) (normSymStruct r)
  | .sel c t f => mkNormSelFull (normSymStruct c) (normSymStruct t) (normSymStruct f)
  | .mask e bits => mkNormMaskFull (normSymStruct e) bits
  | .sext e bits => mkNormSext (normSymStruct e) bits
  | .load64 mid b off => .load64 mid (normSymStruct b) off
  | .call fn args => .call fn (normSymStructList args)
  | .imm v => .imm v
  | .var i => .var i

def normSymStructList : List SymExpr → List SymExpr
  | [] => []
  | x :: xs => normSymStruct x :: normSymStructList xs
end

mutual
private theorem eval_normSymStruct (env : SymEnv) : ∀ (e : SymExpr),
    evalSym env (normSymStruct e) = evalSym env e
  | .bin op l r => by
      have ihl := eval_normSymStruct env l
      have ihr := eval_normSymStruct env r
      cases op
      · simpa [normSymStruct, evalSym, evalSymBin, ihl, ihr] using eval_mkAdd' env (normSymStruct l) (normSymStruct r)
      · simpa [normSymStruct, evalSym, evalSymBin, ihl, ihr] using eval_mkSub' env (normSymStruct l) (normSymStruct r)
      · simpa [normSymStruct, evalSym, evalSymBin, ihl, ihr] using eval_mkMul' env (normSymStruct l) (normSymStruct r)
      · simpa [normSymStruct, evalSym, evalSymBin, ihl, ihr] using eval_mkAnd' env (normSymStruct l) (normSymStruct r)
      · simpa [normSymStruct, evalSym, evalSymBin, ihl, ihr] using eval_mkOr' env (normSymStruct l) (normSymStruct r)
      · simpa [normSymStruct, evalSym, evalSymBin, ihl, ihr] using eval_mkXor' env (normSymStruct l) (normSymStruct r)
      · have h0 : ∀ x, evalSymBin .shl x 0#64 = x := by intro x; simp [evalSymBin]
        simpa [normSymStruct, evalSym, ihl, ihr] using eval_mkShift' env .shl h0 (normSymStruct l) (normSymStruct r)
      · have h0 : ∀ x, evalSymBin .lshr x 0#64 = x := by intro x; simp [evalSymBin]
        simpa [normSymStruct, evalSym, ihl, ihr] using eval_mkShift' env .lshr h0 (normSymStruct l) (normSymStruct r)
      · have h0 : ∀ x, evalSymBin .ashr x 0#64 = x := by intro x; simp [evalSymBin]
        simpa [normSymStruct, evalSym, ihl, ihr] using eval_mkShift' env .ashr h0 (normSymStruct l) (normSymStruct r)
  | .cmp op l r => by
      simp only [normSymStruct, eval_mkNormCmp, evalSym,
                 eval_normSymStruct env l, eval_normSymStruct env r]
  | .sel c t f => by
      simp only [normSymStruct, eval_mkNormSelFull, evalSym,
                 eval_normSymStruct env c, eval_normSymStruct env t, eval_normSymStruct env f]
  | .mask e bits => by
      simp only [normSymStruct, eval_mkNormMaskFull, evalSym, eval_normSymStruct env e]
  | .sext e bits => by
      simp only [normSymStruct, eval_mkNormSext, evalSym, eval_normSymStruct env e]
  | .load64 mid b off => by
      simp only [normSymStruct, evalSym, eval_normSymStruct env b]
  | .call fn args => by
      simp only [normSymStruct, evalSym, eval_normSymStructList env args]
  | .imm v => by simp only [normSymStruct]
  | .var i => by simp only [normSymStruct]

private theorem eval_normSymStructList (env : SymEnv) : ∀ (xs : List SymExpr),
    (normSymStructList xs).map (evalSym env) = xs.map (evalSym env)
  | [] => rfl
  | x :: xs => by
      simp only [normSymStructList, List.map_cons,
                 eval_normSymStruct env x, eval_normSymStructList env xs]
end

def normSymExt (e : SymExpr) : SymExpr := normSymStruct (normSymStruct e)

theorem normSymExt_sound (env : SymEnv) (e : SymExpr) :
    evalSym env (normSymExt e) = evalSym env e := by
  unfold normSymExt
  rw [eval_normSymStruct, eval_normSymStruct]

def isCommBin : SymBinOp → Bool
  | .add | .mul | .and | .or | .xor => true
  | _ => false

def isCommCmp : SymCmpOp → Bool
  | .eq | .ne => true
  | _ => false

private theorem evalSymBin_comm (op : SymBinOp) (h : isCommBin op = true) (a b : BitVec 64) :
    evalSymBin op a b = evalSymBin op b a := by
  cases op <;> simp [isCommBin] at h <;> simp only [evalSymBin]
  · exact BitVec.add_comm a b
  · exact BitVec.mul_comm a b
  · exact BitVec.and_comm a b
  · exact BitVec.or_comm a b
  · exact BitVec.xor_comm a b

private theorem evalSymCmp_comm (op : SymCmpOp) (h : isCommCmp op = true) (a b : BitVec 64) :
    evalSymCmp op a b = evalSymCmp op b a := by
  cases op <;> simp [isCommCmp] at h <;> simp only [evalSymCmp]
  · by_cases he : a = b
    · subst he; simp
    · have hne : b ≠ a := Ne.symm he; simp [he, hne]
  · by_cases he : a = b
    · subst he; simp
    · have hne : b ≠ a := Ne.symm he; simp [he, hne]

mutual
def symEquivComm : SymExpr → SymExpr → Bool
  | .imm a, .imm b => a == b
  | .var i, .var j => i == j
  | .bin op1 l1 r1, .bin op2 l2 r2 =>
      (op1 == op2) &&
      ((symEquivComm l1 l2 && symEquivComm r1 r2) ||
       (isCommBin op1 && symEquivComm l1 r2 && symEquivComm r1 l2))
  | .cmp op1 l1 r1, .cmp op2 l2 r2 =>
      (op1 == op2) &&
      ((symEquivComm l1 l2 && symEquivComm r1 r2) ||
       (isCommCmp op1 && symEquivComm l1 r2 && symEquivComm r1 l2))
  | .sel c1 t1 f1, .sel c2 t2 f2 =>
      symEquivComm c1 c2 && symEquivComm t1 t2 && symEquivComm f1 f2
  | .mask e1 b1, .mask e2 b2 => (b1 == b2) && symEquivComm e1 e2
  | .sext e1 b1, .sext e2 b2 => (b1 == b2) && symEquivComm e1 e2
  | .load64 m1 b1 o1, .load64 m2 b2 o2 => (m1 == m2) && (o1 == o2) && symEquivComm b1 b2
  | .call f1 a1, .call f2 a2 => (f1 == f2) && symEquivListComm a1 a2
  | _, _ => false

def symEquivListComm : List SymExpr → List SymExpr → Bool
  | [], [] => true
  | x :: xs, y :: ys => symEquivComm x y && symEquivListComm xs ys
  | _, _ => false
end

mutual
theorem symEquivComm_sound : ∀ (a b : SymExpr), symEquivComm a b = true →
    ∀ env : SymEnv, evalSym env a = evalSym env b
  | .imm x, .imm y, h, _ => by simp [symEquivComm] at h; subst h; rfl
  | .var i, .var j, h, _ => by simp [symEquivComm] at h; subst h; rfl
  | .bin op1 l1 r1, .bin op2 l2 r2, h, env => by
      simp only [symEquivComm, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
      rcases h with ⟨rfl, ⟨hl, hr⟩ | ⟨⟨hcm, hlr⟩, hrl⟩⟩
      · simp only [evalSym, symEquivComm_sound l1 l2 hl env, symEquivComm_sound r1 r2 hr env]
      · simp only [evalSym, symEquivComm_sound l1 r2 hlr env, symEquivComm_sound r1 l2 hrl env]
        exact evalSymBin_comm op1 hcm _ _
  | .cmp op1 l1 r1, .cmp op2 l2 r2, h, env => by
      simp only [symEquivComm, Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at h
      rcases h with ⟨rfl, ⟨hl, hr⟩ | ⟨⟨hcm, hlr⟩, hrl⟩⟩
      · simp only [evalSym, symEquivComm_sound l1 l2 hl env, symEquivComm_sound r1 r2 hr env]
      · simp only [evalSym, symEquivComm_sound l1 r2 hlr env, symEquivComm_sound r1 l2 hrl env]
        exact evalSymCmp_comm op1 hcm _ _
  | .sel c1 t1 f1, .sel c2 t2 f2, h, env => by
      simp only [symEquivComm, Bool.and_eq_true] at h
      rcases h with ⟨⟨hc, ht⟩, hf⟩
      simp only [evalSym, symEquivComm_sound c1 c2 hc env,
                 symEquivComm_sound t1 t2 ht env, symEquivComm_sound f1 f2 hf env]
  | .mask e1 b1, .mask e2 b2, h, env => by
      simp only [symEquivComm, Bool.and_eq_true, beq_iff_eq] at h
      rcases h with ⟨rfl, he⟩
      simp only [evalSym, symEquivComm_sound e1 e2 he env]
  | .sext e1 b1, .sext e2 b2, h, env => by
      simp only [symEquivComm, Bool.and_eq_true, beq_iff_eq] at h
      rcases h with ⟨rfl, he⟩
      simp only [evalSym, symEquivComm_sound e1 e2 he env]
  | .load64 m1 b1 o1, .load64 m2 b2 o2, h, env => by
      simp only [symEquivComm, Bool.and_eq_true, beq_iff_eq] at h
      rcases h with ⟨⟨rfl, rfl⟩, hb⟩
      simp only [evalSym, symEquivComm_sound b1 b2 hb env]
  | .call f1 a1, .call f2 a2, h, env => by
      simp only [symEquivComm, Bool.and_eq_true, beq_iff_eq] at h
      rcases h with ⟨rfl, ha⟩
      simp only [evalSym, symEquivListComm_sound a1 a2 ha env]
  | .imm _, .var _, h, _ | .imm _, .bin .., h, _ | .imm _, .cmp .., h, _
  | .imm _, .sel .., h, _ | .imm _, .mask .., h, _ | .imm _, .sext .., h, _
  | .imm _, .load64 .., h, _ | .imm _, .call .., h, _
  | .var _, .imm _, h, _ | .var _, .bin .., h, _ | .var _, .cmp .., h, _
  | .var _, .sel .., h, _ | .var _, .mask .., h, _ | .var _, .sext .., h, _
  | .var _, .load64 .., h, _ | .var _, .call .., h, _
  | .bin .., .imm _, h, _ | .bin .., .var _, h, _ | .bin .., .cmp .., h, _
  | .bin .., .sel .., h, _ | .bin .., .mask .., h, _ | .bin .., .sext .., h, _
  | .bin .., .load64 .., h, _ | .bin .., .call .., h, _
  | .cmp .., .imm _, h, _ | .cmp .., .var _, h, _ | .cmp .., .bin .., h, _
  | .cmp .., .sel .., h, _ | .cmp .., .mask .., h, _ | .cmp .., .sext .., h, _
  | .cmp .., .load64 .., h, _ | .cmp .., .call .., h, _
  | .sel .., .imm _, h, _ | .sel .., .var _, h, _ | .sel .., .bin .., h, _
  | .sel .., .cmp .., h, _ | .sel .., .mask .., h, _ | .sel .., .sext .., h, _
  | .sel .., .load64 .., h, _ | .sel .., .call .., h, _
  | .mask .., .imm _, h, _ | .mask .., .var _, h, _ | .mask .., .bin .., h, _
  | .mask .., .cmp .., h, _ | .mask .., .sel .., h, _ | .mask .., .sext .., h, _
  | .mask .., .load64 .., h, _ | .mask .., .call .., h, _
  | .sext .., .imm _, h, _ | .sext .., .var _, h, _ | .sext .., .bin .., h, _
  | .sext .., .cmp .., h, _ | .sext .., .sel .., h, _ | .sext .., .mask .., h, _
  | .sext .., .load64 .., h, _ | .sext .., .call .., h, _
  | .load64 .., .imm _, h, _ | .load64 .., .var _, h, _ | .load64 .., .bin .., h, _
  | .load64 .., .cmp .., h, _ | .load64 .., .sel .., h, _ | .load64 .., .mask .., h, _
  | .load64 .., .sext .., h, _ | .load64 .., .call .., h, _
  | .call .., .imm _, h, _ | .call .., .var _, h, _ | .call .., .bin .., h, _
  | .call .., .cmp .., h, _ | .call .., .sel .., h, _ | .call .., .mask .., h, _
  | .call .., .sext .., h, _ | .call .., .load64 .., h, _ => by
      simp [symEquivComm] at h

theorem symEquivListComm_sound : ∀ (a b : List SymExpr), symEquivListComm a b = true →
    ∀ env : SymEnv, a.map (evalSym env) = b.map (evalSym env)
  | [], [], _, _ => rfl
  | x :: xs, y :: ys, h, env => by
      simp only [symEquivListComm, Bool.and_eq_true] at h
      simp only [List.map_cons, symEquivComm_sound x y h.1 env, symEquivListComm_sound xs ys h.2 env]
  | [], _ :: _, h, _ | _ :: _, [], h, _ => by simp [symEquivListComm] at h
end

def symEquivExt (a b : SymExpr) : Bool := symEquivComm (normSymExt a) (normSymExt b)

theorem symEquivExt_sound (a b : SymExpr) (h : symEquivExt a b = true) (env : SymEnv) :
    evalSym env a = evalSym env b := by
  rw [← normSymExt_sound env a, ← normSymExt_sound env b]
  exact symEquivComm_sound _ _ h env

def checkX86ExtRefinesO2 (lf : O2Func) (xf : X86Func) : Bool :=
  match symExecO2Ext lf, symExecX86Ext xf with
  | some eO2, some eX86 => symEquivExt eX86 eO2
  | _, _ => false

theorem checkX86ExtRefinesO2_sound (lf : O2Func) (xf : X86Func)
    (h : checkX86ExtRefinesO2 lf xf = true)
    (oracleX : X86CallOracle) (oracleO : CallOracle)
    (env : SymEnv) (stX : X86State) (stO : O2State)
    (hpc : stX.pc = 0) (hhalt : stX.halted = false) (hret : stX.retVal = none)
    (hinitX : ∀ r : Reg64, env.vars (sysvRegIdx r) = stX.regs r)
    (hloadX : ∀ p off, env.load 0 p off = (stX.mem.load64 (stX.ptrMap p) off).getD 0#64)
    (hplO : stO.prevLabel = "")
    (hloadO : ∀ p off, env.load 0 p off = (stO.mem.load64 (stX.ptrMap p) off).getD 0#64)
    (hargsO : ∀ i p, lf.params[i]? = some p →
      stO.regs p = env.vars i ∧ stO.ptrs p = stX.ptrMap (env.vars i) ∧ stO.offs p = 0)
    (hdefO : ∀ r, r ∉ lf.params → stO.regs r = 0#64) :
    match lf.blocks with
    | [] => False
    | entry :: _ =>
        runX86 oracleX xf (xf.code.length + 2) stX =
          evalO2Blocks oracleO lf.blocks (lf.blocks.length + 1) entry.label stO := by
  unfold checkX86ExtRefinesO2 at h
  cases ho : symExecO2Ext lf with
  | none => simp [ho] at h
  | some eO2 =>
      cases hx : symExecX86Ext xf with
      | none => simp [ho, hx] at h
      | some eX86 =>
          simp [ho, hx] at h
          have hO := symExecO2Ext_sound oracleO env stX.ptrMap lf stO eO2 hplO hloadO hargsO hdefO ho
          have hX := symExecX86Ext_sound oracleX env xf stX eX86 hpc hhalt hret hinitX hloadX hx
          have heq := symEquivExt_sound eX86 eO2 h env
          cases hb : lf.blocks with
          | nil => simp [hb] at hO
          | cons entry rest =>
              simp only [hb] at hO ⊢
              rw [hX, hO, heq]

def checkArm64ExtRefinesO2 (lf : O2Func) (af : A64Func) : Bool :=
  match symExecO2Ext lf, symExecA64Ext af with
  | some eO2, some eA64 => symEquivExt eA64 eO2
  | _, _ => false

theorem checkArm64ExtRefinesO2_sound (lf : O2Func) (af : A64Func)
    (h : checkArm64ExtRefinesO2 lf af = true)
    (oracleA : A64CallOracle) (oracleO : CallOracle)
    (env : SymEnv) (stA : A64State) (stO : O2State)
    (hpc : stA.pc = 0) (hhalt : stA.halted = false) (hret : stA.retVal = none)
    (hinitA : ∀ r : A64Reg, env.vars r.val = stA.getReg r)
    (hloadA : ∀ p off, env.load 0 p off = (stA.mem.load64 (stA.ptrMap p) off).getD 0#64)
    (hplO : stO.prevLabel = "")
    (hloadO : ∀ p off, env.load 0 p off = (stO.mem.load64 (stA.ptrMap p) off).getD 0#64)
    (hargsO : ∀ i p, lf.params[i]? = some p →
      stO.regs p = env.vars i ∧ stO.ptrs p = stA.ptrMap (env.vars i) ∧ stO.offs p = 0)
    (hdefO : ∀ r, r ∉ lf.params → stO.regs r = 0#64) :
    match lf.blocks with
    | [] => False
    | entry :: _ =>
        runA64 oracleA af (af.code.length + 2) stA =
          evalO2Blocks oracleO lf.blocks (lf.blocks.length + 1) entry.label stO := by
  unfold checkArm64ExtRefinesO2 at h
  cases ho : symExecO2Ext lf with
  | none => simp [ho] at h
  | some eO2 =>
      cases ha : symExecA64Ext af with
      | none => simp [ho, ha] at h
      | some eA64 =>
          simp [ho, ha] at h
          have hO := symExecO2Ext_sound oracleO env stA.ptrMap lf stO eO2 hplO hloadO hargsO hdefO ho
          have hA := symExecA64Ext_sound oracleA env af stA eA64 hpc hhalt hret hinitA hloadA ha
          have heq := symEquivExt_sound eA64 eO2 h env
          cases hb : lf.blocks with
          | nil => simp [hb] at hO
          | cons entry rest =>
              simp only [hb] at hO ⊢
              rw [hA, hO, heq]

def checkLLVMO2ExtRefinesC (fieldOff : String → Option Nat) (lf : O2Func) (cf : CFunc) : Bool :=
  (lf.params.length == cf.params.length) &&
  match symExecO2Ext lf, symExecCFuncExt fieldOff cf with
  | some eO2, some eC => symEquivExt eO2 eC
  | _, _ => false

theorem checkLLVMO2ExtRefinesC_sound (fieldOff : String → Option Nat) (lf : O2Func) (cf : CFunc)
    (h : checkLLVMO2ExtRefinesC fieldOff lf cf = true) :
    lf.params.length = cf.params.length ∧
    ∃ eO2 eC,
      symExecO2Ext lf = some eO2 ∧
      symExecCFuncExt fieldOff cf = some eC ∧
      ∀ env : SymEnv, evalSym env eO2 = evalSym env eC := by
  unfold checkLLVMO2ExtRefinesC at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  refine ⟨h.1, ?_⟩
  have hr := h.2
  cases ho : symExecO2Ext lf with
  | none => simp [ho] at hr
  | some eO2 =>
      cases hc : symExecCFuncExt fieldOff cf with
      | none => simp [ho, hc] at hr
      | some eC =>
          simp [ho, hc] at hr
          exact ⟨eO2, eC, rfl, rfl, symEquivExt_sound eO2 eC hr⟩

/-! ### 8. Registry Entries -/

def symSextBits_eq_spec : Prop :=
  ∀ (v : BitVec 64) (bits : Nat), symSextBits v bits = maskSExt v bits

theorem symSextBits_eq_thm : symSextBits_eq_spec := symSextBits_eq_maskSExt

def symX86Cond_sound_spec : Prop :=
  ∀ (env : SymEnv) (sf : SymFlags) (f : Flags) (cond : CondCode) (ec : SymExpr),
    x86FlagsMatch env sf f → symX86Cond sf cond = some ec →
    (evalSym env ec != 0#64) = evalCond f cond

theorem symX86Cond_sound_thm : symX86Cond_sound_spec := symX86Cond_sound

def symA64Cond_sound_spec : Prop :=
  ∀ (env : SymEnv) (sf : SymFlags) (f : A64Flags) (cond : A64Cond) (ec : SymExpr),
    a64FlagsMatch env sf f → symA64Cond sf cond = some ec →
    (evalSym env ec != 0#64) = evalA64Cond f cond

theorem symA64Cond_sound_thm : symA64Cond_sound_spec := symA64Cond_sound

def checkX86ExtRefinesO2_sound_spec : Prop :=
  ∀ (lf : O2Func) (xf : X86Func), checkX86ExtRefinesO2 lf xf = true →
    ∀ (oracleX : X86CallOracle) (oracleO : CallOracle)
      (env : SymEnv) (stX : X86State) (stO : O2State),
      stX.pc = 0 → stX.halted = false → stX.retVal = none →
      (∀ r : Reg64, env.vars (sysvRegIdx r) = stX.regs r) →
      (∀ p off, env.load 0 p off = (stX.mem.load64 (stX.ptrMap p) off).getD 0#64) →
      stO.prevLabel = "" →
      (∀ p off, env.load 0 p off = (stO.mem.load64 (stX.ptrMap p) off).getD 0#64) →
      (∀ i p, lf.params[i]? = some p →
        stO.regs p = env.vars i ∧ stO.ptrs p = stX.ptrMap (env.vars i) ∧ stO.offs p = 0) →
      (∀ r, r ∉ lf.params → stO.regs r = 0#64) →
      match lf.blocks with
      | [] => False
      | entry :: _ =>
          runX86 oracleX xf (xf.code.length + 2) stX =
            evalO2Blocks oracleO lf.blocks (lf.blocks.length + 1) entry.label stO

theorem checkX86ExtRefinesO2_sound_thm : checkX86ExtRefinesO2_sound_spec := checkX86ExtRefinesO2_sound

def checkArm64ExtRefinesO2_sound_spec : Prop :=
  ∀ (lf : O2Func) (af : A64Func), checkArm64ExtRefinesO2 lf af = true →
    ∀ (oracleA : A64CallOracle) (oracleO : CallOracle)
      (env : SymEnv) (stA : A64State) (stO : O2State),
      stA.pc = 0 → stA.halted = false → stA.retVal = none →
      (∀ r : A64Reg, env.vars r.val = stA.getReg r) →
      (∀ p off, env.load 0 p off = (stA.mem.load64 (stA.ptrMap p) off).getD 0#64) →
      stO.prevLabel = "" →
      (∀ p off, env.load 0 p off = (stO.mem.load64 (stA.ptrMap p) off).getD 0#64) →
      (∀ i p, lf.params[i]? = some p →
        stO.regs p = env.vars i ∧ stO.ptrs p = stA.ptrMap (env.vars i) ∧ stO.offs p = 0) →
      (∀ r, r ∉ lf.params → stO.regs r = 0#64) →
      match lf.blocks with
      | [] => False
      | entry :: _ =>
          runA64 oracleA af (af.code.length + 2) stA =
            evalO2Blocks oracleO lf.blocks (lf.blocks.length + 1) entry.label stO

theorem checkArm64ExtRefinesO2_sound_thm : checkArm64ExtRefinesO2_sound_spec := checkArm64ExtRefinesO2_sound

def checkLLVMO2ExtRefinesC_sound_spec : Prop :=
  ∀ (fieldOff : String → Option Nat) (lf : O2Func) (cf : CFunc),
    checkLLVMO2ExtRefinesC fieldOff lf cf = true →
    lf.params.length = cf.params.length ∧
    ∃ eO2 eC, symExecO2Ext lf = some eO2 ∧ symExecCFuncExt fieldOff cf = some eC ∧
      ∀ env : SymEnv, evalSym env eO2 = evalSym env eC

theorem checkLLVMO2ExtRefinesC_sound_thm : checkLLVMO2ExtRefinesC_sound_spec := checkLLVMO2ExtRefinesC_sound

def entries : List Entry := [
  { id := "tier2-tvext-sext-exact"
    pyFile := "lean/PyLean/Tier2/TVExt.lean"
    pyFns := ["symSextBits", "symSextBits_eq_maskSExt"]
    statement := "Symbolic sign-extension matches concrete X86Core.maskSExt and LLVMO2Semantic.sextBits identically on all 64-bit values and widths."
    source := "Scope 3 expanded non-hollow TV validator"
    status := .proven, prop := ``symSextBits_eq_spec, thm := some ``symSextBits_eq_thm },
  { id := "tier2-tvext-x86-cond-sound"
    pyFile := "lean/PyLean/Tier2/TVExt.lean"
    pyFns := ["symX86Cond", "symX86Cond_sound"]
    statement := "Symbolic x86-64 flag condition evaluation (cmp/test -> eq/ne/ult/ule/ugt/uge) matches concrete X86Core.evalCond exactly."
    source := "Scope 3 expanded non-hollow TV validator"
    status := .proven, prop := ``symX86Cond_sound_spec, thm := some ``symX86Cond_sound_thm },
  { id := "tier2-tvext-a64-cond-sound"
    pyFile := "lean/PyLean/Tier2/TVExt.lean"
    pyFns := ["symA64Cond", "symA64Cond_sound"]
    statement := "Symbolic AArch64 flag condition evaluation (cmp/subs/logic -> eq/ne/cs/cc/hi/ls/al) matches concrete Arm64Core.evalA64Cond exactly."
    source := "Scope 3 expanded non-hollow TV validator"
    status := .proven, prop := ``symA64Cond_sound_spec, thm := some ``symA64Cond_sound_thm },
  { id := "tier2-tvext-x86-validator-sound"
    pyFile := "lean/PyLean/Tier2/TVExt.lean"
    pyFns := ["checkX86ExtRefinesO2", "checkX86ExtRefinesO2_sound"]
    statement := "Concrete end-to-end x86-64 DAG validator executes symExecO2Ext and symExecX86Ext inside Lean and proves exact runX86 = evalO2Blocks return-value equality."
    source := "Scope 3 expanded non-hollow TV validator"
    status := .proven, prop := ``checkX86ExtRefinesO2_sound_spec, thm := some ``checkX86ExtRefinesO2_sound_thm },
  { id := "tier2-tvext-arm64-validator-sound"
    pyFile := "lean/PyLean/Tier2/TVExt.lean"
    pyFns := ["checkArm64ExtRefinesO2", "checkArm64ExtRefinesO2_sound"]
    statement := "Concrete end-to-end AArch64 DAG validator executes symExecO2Ext and symExecA64Ext inside Lean and proves exact runA64 = evalO2Blocks return-value equality."
    source := "Scope 3 expanded non-hollow TV validator"
    status := .proven, prop := ``checkArm64ExtRefinesO2_sound_spec, thm := some ``checkArm64ExtRefinesO2_sound_thm },
  { id := "tier2-tvext-o2-c-validator-sound"
    pyFile := "lean/PyLean/Tier2/TVExt.lean"
    pyFns := ["checkLLVMO2ExtRefinesC", "checkLLVMO2ExtRefinesC_sound"]
    statement := "Non-hollow expanded C-to-LLVM-O2 DAG validator executes symExecO2Ext and symExecCFuncExt (shifts, sext, gep/load/field, ifElse/condBr) inside Lean and proves symbolic equivalence."
    source := "Scope 2 expanded non-hollow semantic refinement"
    status := .proven, prop := ``checkLLVMO2ExtRefinesC_sound_spec, thm := some ``checkLLVMO2ExtRefinesC_sound_thm }
]

end PyLean.Tier2.TVExt
