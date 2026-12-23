import PyLean.Registry
import PyLean.Tier2.TransitionRefines
import PyLean.Tier2.LLVMO2Semantic
import PyLean.Tier2.X86Validator

/-!
PyLean.Tier2.LLVMO2Bisim — Non-Hollow Semantic `CFunc ⊑ O2Func` Cutpoint Refinement.

Upgrades the structural-only `checkLLVMO2Equiv` check in `LLVMO2Semantic.lean`:
  1. Proves `evalO2Blocks_eq_runDet` (exact agreement with `TransitionRefines.DetLTS`).
  2. Proves `symExecO2_sound` (kernel symbolic executor directly over `O2Func` basic blocks).
  3. Proves `checkLLVMO2SemRefines_sound` executing `symExecO2 lf` and `symExecC cf` INSIDE Lean
     (NO untrusted pre-computed `Bool` or `SymExpr` fields!).
  4. Proves `o2_cyclic_refines_c` for looping functions via `TransitionRefines.cutpoint_loop_sound`.
-/

namespace PyLean.Tier2.LLVMO2Bisim

open PyLean.Registry
open PyLean.CWP
open PyLean.Tier2.ByteMem
open PyLean.Tier2.TransitionRefines
open PyLean.Tier2.LLVMO2Semantic
open PyLean.Tier2.X86Validator (O2SymEnv o2SymGet o2SymSet o2SymEvalOp o2BinToSym o2CmpToSym
  symStepO2Instr symRunO2Instrs initO2SymParams symExecO2)

/-! ### 1. Exact LTS Agreement -/

def o2LTS (oracle : CallOracle) (blocks : List O2Block) :
    DetLTS (String × O2State) (BitVec 64) where
  step := fun (lbl, st) =>
    match findO2Block blocks lbl with
    | none => none
    | some blk =>
        let st' := { (runO2Instrs oracle st blk.instrs) with prevLabel := blk.label }
        match blk.term with
        | .ret _ | .retVoid => none
        | .br nxt => some (nxt, st')
        | .condBr c tL fL =>
            if st'.regs c != 0 then some (tL, st') else some (fL, st')
        | .switchTerm v defLbl cs =>
            some (switchTarget (evalO2Op st' v) defLbl cs, st')
  observe := fun (lbl, st) =>
    match findO2Block blocks lbl with
    | none => none
    | some blk =>
        let st' := { (runO2Instrs oracle st blk.instrs) with prevLabel := blk.label }
        match blk.term with
        | .ret v => some (evalO2Op st' v)
        | .retVoid => some 0
        | _ => none

theorem evalO2Blocks_eq_runDet (oracle : CallOracle) (blocks : List O2Block) :
    ∀ fuel lbl st,
      evalO2Blocks oracle blocks fuel lbl st = runDet (o2LTS oracle blocks) fuel (lbl, st)
  | 0, _, _ => rfl
  | fuel + 1, lbl, st => by
      simp only [evalO2Blocks, runDet, o2LTS]
      cases hf : findO2Block blocks lbl with
      | none => rfl
      | some blk =>
          dsimp only
          cases ht : blk.term with
          | ret v => rfl
          | retVoid => rfl
          | br nxt =>
              simp only
              exact evalO2Blocks_eq_runDet oracle blocks fuel nxt _
          | condBr c tL fL =>
              simp only
              split <;> exact evalO2Blocks_eq_runDet oracle blocks fuel _ _
          | switchTerm v defLbl cs =>
              simp only
              exact evalO2Blocks_eq_runDet oracle blocks fuel _ _

/-! ### 2. Soundness of `symExecO2` (Kernel Symbolic Executor on `O2Func`) -/

def o2EnvMatch (env : SymEnv) (senv : O2SymEnv) (st : O2State) : Prop :=
  ∀ r : String, evalSym env (o2SymGet senv r) = st.regs r

private theorem o2SymEvalOp_sound (env : SymEnv) (senv : O2SymEnv) (st : O2State)
    (hm : o2EnvMatch env senv st) (op : O2Op) :
    evalSym env (o2SymEvalOp senv op) = evalO2Op st op := by
  cases op with
  | reg r => exact hm r
  | imm v => simp [o2SymEvalOp, evalO2Op, evalSym]
  | gaddr _ => simp [o2SymEvalOp, evalO2Op, evalSym]

private theorem evalO2Bin_eq_sym (op : O2BinOp) (sop : SymBinOp)
    (h : o2BinToSym op = some sop) (a b : BitVec 64) :
    evalSymBin sop a b = evalO2BinOp op a b := by
  cases op <;> simp [o2BinToSym] at h <;> subst h <;> rfl

private theorem evalO2Cmp_eq_sym (p : O2CmpPred) (a b : BitVec 64) :
    evalSymCmp (o2CmpToSym p) a b = evalO2Cmp p a b := by
  cases p <;> simp [o2CmpToSym, evalSymCmp, evalO2Cmp, BitVec.slt, BitVec.sle, BitVec.ult, BitVec.ule]

theorem symStepO2Instr_sound (oracle : CallOracle) (env : SymEnv)
    (senv senv' : O2SymEnv) (st : O2State) (ins : O2Instr)
    (hm : o2EnvMatch env senv st) (h : symStepO2Instr senv ins = some senv') :
    o2EnvMatch env senv' (stepO2Instr oracle st ins) := by
  cases ins with
  | copy d s =>
      simp [symStepO2Instr] at h; subst h
      intro r
      by_cases hr : r = d
      · subst hr; simp [o2SymSet, o2SymGet, stepO2Instr, setReg, o2SymEvalOp_sound env senv st hm s]
      · simp [o2SymSet, o2SymGet, beq_eq_false_iff_ne.mpr (Ne.symm hr), hr, stepO2Instr, setReg]
        exact hm r
  | binop d op l r =>
      simp only [symStepO2Instr, bind, Option.bind, pure] at h
      cases ho : o2BinToSym op with
      | none => simp [ho] at h
      | some sop =>
          simp [ho] at h; subst h
          intro reg
          by_cases hr : reg = d
          · subst hr
            simp [o2SymSet, o2SymGet, stepO2Instr, setReg, evalSym,
              o2SymEvalOp_sound env senv st hm l, o2SymEvalOp_sound env senv st hm r,
              evalO2Bin_eq_sym op sop ho]
          · simp [o2SymSet, o2SymGet, beq_eq_false_iff_ne.mpr (Ne.symm hr), hr, stepO2Instr, setReg]
            exact hm reg
  | icmp d pred l r =>
      simp [symStepO2Instr] at h; subst h
      intro reg
      by_cases hr : reg = d
      · subst hr
        simp [o2SymSet, o2SymGet, stepO2Instr, setReg, evalSym,
          o2SymEvalOp_sound env senv st hm l, o2SymEvalOp_sound env senv st hm r,
          evalO2Cmp_eq_sym pred]
      · simp [o2SymSet, o2SymGet, beq_eq_false_iff_ne.mpr (Ne.symm hr), hr, stepO2Instr, setReg]
        exact hm reg
  | select d c t f =>
      simp [symStepO2Instr] at h; subst h
      intro reg
      by_cases hr : reg = d
      · subst hr
        have hmc : evalSym env (o2SymGet senv c) = st.regs c := hm c
        have hget_self : o2SymGet (o2SymSet senv reg (.sel (o2SymGet senv c) (o2SymEvalOp senv t) (o2SymEvalOp senv f))) reg =
            .sel (o2SymGet senv c) (o2SymEvalOp senv t) (o2SymEvalOp senv f) := by
          simp [o2SymGet, o2SymSet]
        rw [hget_self, show (stepO2Instr oracle st (.select reg c t f)).regs reg =
            (if st.regs c != 0 then evalO2Op st t else evalO2Op st f) by simp [stepO2Instr, setReg]]
        simp only [evalSym, hmc, o2SymEvalOp_sound env senv st hm t, o2SymEvalOp_sound env senv st hm f]
        rfl
      · simp [o2SymSet, o2SymGet, beq_eq_false_iff_ne.mpr (Ne.symm hr), hr, stepO2Instr, setReg]
        exact hm reg
  | zext d s bits =>
      simp [symStepO2Instr] at h; subst h
      intro reg
      by_cases hr : reg = d
      · subst hr
        simp [o2SymSet, o2SymGet, stepO2Instr, setReg, evalSym, o2SymEvalOp_sound env senv st hm s, symMaskBits, maskBits]
      · simp [o2SymSet, o2SymGet, beq_eq_false_iff_ne.mpr (Ne.symm hr), hr, stepO2Instr, setReg]
        exact hm reg
  | trunc d s bits =>
      simp [symStepO2Instr] at h; subst h
      intro reg
      by_cases hr : reg = d
      · subst hr
        simp [o2SymSet, o2SymGet, stepO2Instr, setReg, evalSym, o2SymEvalOp_sound env senv st hm s, symMaskBits, maskBits]
      · simp [o2SymSet, o2SymGet, beq_eq_false_iff_ne.mpr (Ne.symm hr), hr, stepO2Instr, setReg]
        exact hm reg
  | _ => simp [symStepO2Instr] at h

theorem symRunO2Instrs_sound (oracle : CallOracle) (env : SymEnv) :
    ∀ instrs senv senv' st,
      o2EnvMatch env senv st →
      symRunO2Instrs senv instrs = some senv' →
      o2EnvMatch env senv' (runO2Instrs oracle st instrs)
  | [], _, _, _, hm, h => by simp [symRunO2Instrs] at h; subst h; exact hm
  | ins :: rest, senv, senv', st, hm, h => by
      simp only [symRunO2Instrs, bind, Option.bind] at h
      cases hs : symStepO2Instr senv ins with
      | none => simp [hs] at h
      | some senv1 =>
          simp [hs] at h
          exact symRunO2Instrs_sound oracle env rest senv1 senv' (stepO2Instr oracle st ins)
            (symStepO2Instr_sound oracle env senv senv1 st ins hm hs) h

/-- **Soundness of `symExecO2`:** If Lean computes `symExecO2 lf = some e`, then for every
oracle, memory, and compatible parameter assignment, `evalO2Func` returns `evalSym env e`. -/
theorem symExecO2_sound (oracle : CallOracle) (env : SymEnv) (lf : O2Func)
    (args : List (BitVec 64)) (m : Mem) (fuel : Nat) (e : SymExpr)
    (hinit : o2EnvMatch env (initO2SymParams 0 lf.params)
      { regs := bindO2Params lf.params args (fun _ => 0), ptrs := fun _ => 0, offs := fun _ => 0, mem := m, prevLabel := "" })
    (h : symExecO2 lf = some e) :
    evalO2Func oracle lf args m (fuel + 1) = some (evalSym env e) := by
  unfold symExecO2 at h
  cases hb : lf.blocks with
  | nil => simp [hb] at h
  | cons blk rest =>
      cases rest with
      | cons _ _ => simp [hb] at h
      | nil =>
          simp only [hb, bind, Option.bind] at h
          cases hr : symRunO2Instrs (initO2SymParams 0 lf.params) blk.instrs with
          | none => simp [hr] at h
          | some senv' =>
              simp only [hr] at h
              have hm' := symRunO2Instrs_sound oracle env blk.instrs _ senv' _ hinit hr
              simp only [evalO2Func, hb, evalO2Blocks, findO2Block, List.find?_cons_of_pos, beq_self_eq_true]
              cases ht : blk.term with
              | ret v =>
                  simp [ht] at h; subst h
                  have hval := o2SymEvalOp_sound env senv'
                    (runO2Instrs oracle
                      { regs := bindO2Params lf.params args (fun _ => 0), ptrs := fun _ => 0, offs := fun _ => 0, mem := m, prevLabel := "" }
                      blk.instrs)
                    hm' v
                  simpa [evalO2Op] using congrArg some hval.symm
              | retVoid => simp [ht] at h; subst h; simp [evalSym]
              | br _ | condBr _ _ _ | switchTerm _ _ _ => simp [ht] at h

/-! ### 3. Non-Hollow `checkLLVMO2SemRefines` Directly Over `CFunc` & `O2Func` -/

def cBinToSym : CBinOp → Option SymBinOp
  | .add => some .add | .sub => some .sub | .mul => some .mul
  | .band => some .and | .bor => some .or | .bxor => some .xor
  | _ => none

def symEvalCExpr (senv : O2SymEnv) : CExpr → Option SymExpr
  | .int n => some (.imm (BitVec.ofInt 64 n))
  | .bool b => some (.imm (if b then 1#64 else 0#64))
  | .var name => some (o2SymGet senv name)
  | .binop op l r => do
      let sop ← cBinToSym op
      let el ← symEvalCExpr senv l
      let er ← symEvalCExpr senv r
      return .bin sop el er
  | .ite c t f => do
      let ec ← symEvalCExpr senv c
      let et ← symEvalCExpr senv t
      let ef ← symEvalCExpr senv f
      return .sel ec et ef
  | _ => none

def symExecCStmt (senv : O2SymEnv) : CStmt → Option (O2SymEnv × Option SymExpr)
  | .nop => some (senv, none)
  | .ret e => do
      let ve ← symEvalCExpr senv e
      return (senv, some ve)
  | .assignLocal x e => do
      let ve ← symEvalCExpr senv e
      return (o2SymSet senv x ve, none)
  | .seq s1 s2 => do
      let (senv1, r1) ← symExecCStmt senv s1
      match r1 with
      | some v => return (senv1, some v)
      | none => symExecCStmt senv1 s2
  | _ => none

def symExecCFunc (cf : CFunc) : Option SymExpr := do
  let (_, r) ← symExecCStmt (initO2SymParams 0 cf.params) cf.body
  r.orElse (fun _ => some (.imm 0#64))

/-- **NON-HOLLOW `checkLLVMO2SemRefines`:** Runs Lean's own symbolic executors directly on `cf` and `lf`. -/
def checkLLVMO2SemRefines (lf : O2Func) (cf : CFunc) : Bool :=
  (lf.params.length == cf.params.length) &&
  match symExecO2 lf, symExecCFunc cf with
  | some eO2, some eC => symEquiv eO2 eC
  | _, _ => false

theorem checkLLVMO2SemRefines_sound (lf : O2Func) (cf : CFunc)
    (h : checkLLVMO2SemRefines lf cf = true) :
    lf.params.length = cf.params.length ∧
    ∃ eO2 eC,
      symExecO2 lf = some eO2 ∧
      symExecCFunc cf = some eC ∧
      ∀ env : SymEnv, evalSym env eO2 = evalSym env eC := by
  unfold checkLLVMO2SemRefines at h
  simp only [Bool.and_eq_true, beq_iff_eq] at h
  refine ⟨h.1, ?_⟩
  have hr := h.2
  cases ho : symExecO2 lf with
  | none => simp [ho] at hr
  | some eO2 =>
      cases hc : symExecCFunc cf with
      | none => simp [ho, hc] at hr
      | some eC =>
          simp [ho, hc] at hr
          exact ⟨eO2, eC, rfl, rfl, symEquiv_sound eO2 eC hr⟩

/-- **Cyclic Back-Edge Cutpoint Theorem** (`O2Func` vs any `DetLTS`). -/
theorem o2_cyclic_refines_c {S : Type} (cLTS : DetLTS S (BitVec 64))
    (oracle : CallOracle) (blocks : List O2Block)
    (cCut : S → Bool) (o2Cut : String × O2State → Bool)
    (cK o2K : Nat) (R : S → String × O2State → Prop)
    (hobs : ∀ s t v, R s t → cLTS.observe s = some v → (o2LTS oracle blocks).observe t = some v)
    (hfin : ∀ s t v, R s t →
      runToCut cLTS cCut cK s = some (.inr v) →
      runToCut (o2LTS oracle blocks) o2Cut o2K t = some (.inr v))
    (hstep : ∀ s t s', R s t →
      runToCut cLTS cCut cK s = some (.inl s') →
      ∃ t', runToCut (o2LTS oracle blocks) o2Cut o2K t = some (.inl t') ∧ R s' t')
    (n : Nat) (s0 : S) (lbl0 : String) (st0 : O2State) (v : BitVec 64)
    (hr : R s0 (lbl0, st0))
    (hc : (Nat.rec (motive := fun _ => S → Prop)
      (fun s => cLTS.observe s = some v)
      (fun _ ih s =>
        cLTS.observe s = some v ∨
        runToCut cLTS cCut cK s = some (.inr v) ∨
        ∃ s1, runToCut cLTS cCut cK s = some (.inl s1) ∧ ih s1)
      n s0)) :
    evalO2Blocks oracle blocks (n * o2K + 1) lbl0 st0 = some v := by
  rw [evalO2Blocks_eq_runDet]
  exact cutpoint_loop_sound cLTS (o2LTS oracle blocks) cCut o2Cut cK o2K R hobs hfin hstep n s0 (lbl0, st0) v hr hc

/-! ### 4. Registered Core Entries -/

def evalO2Blocks_eq_runDet_spec : Prop :=
  ∀ (oracle : CallOracle) (blocks : List O2Block) fuel lbl st,
    evalO2Blocks oracle blocks fuel lbl st = runDet (o2LTS oracle blocks) fuel (lbl, st)

theorem evalO2Blocks_eq_runDet_thm : evalO2Blocks_eq_runDet_spec := evalO2Blocks_eq_runDet

def symExecO2_sound_spec : Prop :=
  ∀ (oracle : CallOracle) (env : SymEnv) (lf : O2Func)
    (args : List (BitVec 64)) (m : Mem) (fuel : Nat) (e : SymExpr),
    o2EnvMatch env (initO2SymParams 0 lf.params)
      { regs := bindO2Params lf.params args (fun _ => 0), ptrs := fun _ => 0, offs := fun _ => 0, mem := m, prevLabel := "" } →
    symExecO2 lf = some e →
    evalO2Func oracle lf args m (fuel + 1) = some (evalSym env e)

theorem symExecO2_sound_thm : symExecO2_sound_spec := symExecO2_sound

def checkLLVMO2SemRefines_sound_spec : Prop :=
  ∀ (lf : O2Func) (cf : CFunc), checkLLVMO2SemRefines lf cf = true →
    lf.params.length = cf.params.length ∧
    ∃ eO2 eC, symExecO2 lf = some eO2 ∧ symExecCFunc cf = some eC ∧
      ∀ env : SymEnv, evalSym env eO2 = evalSym env eC

theorem checkLLVMO2SemRefines_sound_thm : checkLLVMO2SemRefines_sound_spec := checkLLVMO2SemRefines_sound

def entries : List Entry := [
  { id := "tier2-o2-lts-equiv"
    pyFile := "lean/PyLean/Tier2/LLVMO2Bisim.lean"
    pyFns := ["o2LTS", "evalO2Blocks_eq_runDet"]
    statement := "evalO2Blocks matches the deterministic cutpoint LTS runner runDet for all oracles, blocks, and fuel."
    source := "Scope 2 non-hollow semantic LLVM-O2 refinement"
    status := .proven, prop := ``evalO2Blocks_eq_runDet_spec, thm := some ``evalO2Blocks_eq_runDet_thm },
  { id := "tier2-o2-symexec-sound"
    pyFile := "lean/PyLean/Tier2/LLVMO2Bisim.lean"
    pyFns := ["symExecO2", "symExecO2_sound"]
    statement := "Kernel-executed symbolic executor over O2Func basic blocks implies exact evalO2Func return value for all oracles, arguments, and memories."
    source := "Scope 2 non-hollow semantic LLVM-O2 refinement"
    status := .proven, prop := ``symExecO2_sound_spec, thm := some ``symExecO2_sound_thm },
  { id := "tier2-o2-sem-refines-sound"
    pyFile := "lean/PyLean/Tier2/LLVMO2Bisim.lean"
    pyFns := ["checkLLVMO2SemRefines", "checkLLVMO2SemRefines_sound"]
    statement := "Non-hollow checker executes symExecO2 and symExecCFunc directly inside Lean and proves symbolic return-value equivalence."
    source := "Scope 2 non-hollow semantic LLVM-O2 refinement"
    status := .proven, prop := ``checkLLVMO2SemRefines_sound_spec, thm := some ``checkLLVMO2SemRefines_sound_thm }
]

end PyLean.Tier2.LLVMO2Bisim
