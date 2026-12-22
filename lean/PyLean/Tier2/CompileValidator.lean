import PyLean.Tier2.ConcreteBridge
import PyLean.Tier2.CoreAst
import PyLean.Bytecode.WP
import PyLean.Bytecode.WPDemo

/-!
PyLean.Tier2.CompileValidator — Gap 7 Part B (Certified Translation Validator).

Defines a decidable translation validator `checkExprSlice`, `checkStmtSlice`,
and `checkCompile` matching `CoreExpr`/`CoreStmt` against actual CPython 3.15.2
`PyLean.Bytecode.Code` instruction arrays (including `CACHE` slot strides,
`LOAD_FAST_BORROW`, `LOAD_FAST_BORROW_LOAD_FAST_BORROW`, `LOAD_SMALL_INT`,
`BINARY_OP`, `COMPARE_OP`, `UNARY_*`, `TO_BOOL`, and `RETURN_VALUE`).
-/

namespace PyLean.Tier2.CompileValidator

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Tier2.ConcreteBridge
open PyLean.Tier2.CoreAst

/-- Shared pure integer binary operation evaluator (used in both spec & soundness). -/
def evalPureBinOp (op : CoreBinOp) (a b : Int) : Option Val :=
  match op with
  | .add => some (.int (a + b))
  | .sub => some (.int (a - b))
  | .mul => some (.int (a * b))
  | .band => some (.int (intAnd a b))
  | .bor => some (.int (intOr a b))
  | .bxor => some (.int (intXor a b))
  | _ => none

/-- Exact pure value computed by a `CoreExpr` on integer/boolean fast locals. -/
def evalPureExpr (fast : Array Val) : CoreExpr → Option Val
  | .const k => some k.toVal
  | .localVar slot _ => fast[slot]?
  | .unaryOp .neg e =>
      match evalPureExpr fast e with
      | some (.int a) => some (.int (-a))
      | _ => none
  | .unaryOp .invert e =>
      match evalPureExpr fast e with
      | some (.int a) => some (.int (-a - 1))
      | _ => none
  | .unaryOp .not e =>
      match evalPureExpr fast e with
      | some (.bool b) => some (.bool (!b))
      | _ => none
  | .binOp op l r =>
      match evalPureExpr fast l, evalPureExpr fast r with
      | some (.int a), some (.int b) => evalPureBinOp op a b
      | _, _ => none
  | .cmpOp op l r =>
      match evalPureExpr fast l, evalPureExpr fast r with
      | some (.int a), some (.int b) => some (.bool (cmpTable op.toIdx a b))
      | _, _ => none
  | _ => none

def isSupportedBinOp : CoreBinOp → Bool
  | .add | .sub | .mul | .band | .bor | .bxor => true
  | _ => false

theorem concrete_binop_of_pure (P : Program) (ctx : Ctx) (op : CoreBinOp)
    (a b : Int) (res : Val) (rt : Rt)
    (hs : isSupportedBinOp op = true)
    (hev : evalPureBinOp op a b = some res) :
    (concreteOM P).binaryOp ctx op.toNBArg (.int a) (.int b) rt = .ok res rt := by
  cases op <;> simp_all [isSupportedBinOp, evalPureBinOp, CoreBinOp.toNBArg]

def instrAt (c : Code) (pc : Nat) : Option Instr := c.instrs[pc]?

private theorem eq_mk_of_empty_cache (ins : Instr) (op : Op) (arg : Nat)
    (hop : ins.op = op) (harg : ins.arg = arg) (hc : ins.cache = []) :
    ins = { op := op, arg := arg } := by
  cases ins with
  | mk o a cs =>
      subst hop; subst harg; subst hc
      rfl

private theorem instrAt_eq_mk (c : Code) (pc : Nat) (ins : Instr) (op : Op) (arg : Nat)
    (hi : instrAt c pc = some ins) (hop : ins.op = op) (harg : ins.arg = arg)
    (hc : ins.cache.isEmpty = true) :
    c.instrs[pc]? = some { op := op, arg := arg } := by
  rw [instrAt] at hi
  rw [hi, eq_mk_of_empty_cache ins op arg hop harg (List.isEmpty_iff.mp hc)]

private def valEqConst : Val → CoreConst → Bool
  | .none, .none => true
  | .bool a, .bool b => a == b
  | .int a, .int b => a == b
  | .str a, .str b => a == b
  | _, _ => false

private theorem valEqConst_sound (v : Val) (k : CoreConst) (h : valEqConst v k = true) :
    v = k.toVal := by
  cases v <;> cases k <;> simp [valEqConst, CoreConst.toVal] at h ⊢ <;> exact h

private theorem pack4_hi_fin : ∀ (a b : Fin 16), ((a.val <<< 4) ||| b.val) >>> 4 = a.val := by decide
private theorem pack4_lo_fin : ∀ (a b : Fin 16), ((a.val <<< 4) ||| b.val) &&& 15 = b.val := by decide

private theorem pack4_hi (s1 s2 : Nat) (h1 : s1 < 16) (h2 : s2 < 16) :
    ((s1 <<< 4) ||| s2) >>> 4 = s1 :=
  pack4_hi_fin ⟨s1, h1⟩ ⟨s2, h2⟩

private theorem pack4_lo (s1 s2 : Nat) (h1 : s1 < 16) (h2 : s2 < 16) :
    ((s1 <<< 4) ||| s2) &&& 15 = s2 :=
  pack4_lo_fin ⟨s1, h1⟩ ⟨s2, h2⟩

private def constMatch (c : Code) (arg : Nat) (k : CoreConst) : Bool :=
  match c.consts[arg]? with
  | some cv => valEqConst cv k
  | none => false

private theorem constMatch_sound (c : Code) (arg : Nat) (k : CoreConst)
    (h : constMatch c arg k = true) :
    c.consts[arg]? = some k.toVal := by
  unfold constMatch at h
  cases hk : c.consts[arg]? with
  | none => simp [hk] at h
  | some cv =>
      simp only [hk] at h
      exact congrArg some (valEqConst_sound cv k h)

/-- Match a single `CoreExpr` at `pc`, returning `(endPc, stepCount)` if valid. -/
def checkExprSlice (c : Code) (pc : Nat) : CoreExpr → Option (Nat × Nat)
  | .const (.int n) =>
      match instrAt c pc with
      | some ins =>
          if ins.cache.isEmpty then
            if n ≥ 0 ∧ n < 256 ∧ ins.op == .LOAD_SMALL_INT ∧ ins.arg == n.toNat then
              some (pc + 1, 1)
            else if ins.op == .LOAD_CONST ∧ constMatch c ins.arg (.int n) then
              some (pc + 1, 1)
            else none
          else none
      | none => none
  | .const k =>
      match instrAt c pc with
      | some ins =>
          if ins.cache.isEmpty ∧ ins.op == .LOAD_CONST ∧ constMatch c ins.arg k then
            some (pc + 1, 1)
          else none
      | none => none
  | .localVar slot _ =>
      match instrAt c pc with
      | some ins =>
          if ins.cache.isEmpty ∧ (ins.op == .LOAD_FAST ∨ ins.op == .LOAD_FAST_BORROW) ∧ ins.arg == slot then
            some (pc + 1, 1)
          else none
      | none => none
  | .unaryOp .neg e =>
      match checkExprSlice c pc e with
      | some (pc1, k1) =>
          match instrAt c pc1 with
          | some ins =>
              if ins.cache.isEmpty ∧ ins.op == .UNARY_NEGATIVE then some (pc1 + 1, k1 + 1) else none
          | none => none
      | none => none
  | .unaryOp .invert e =>
      match checkExprSlice c pc e with
      | some (pc1, k1) =>
          match instrAt c pc1 with
          | some ins =>
              if ins.cache.isEmpty ∧ ins.op == .UNARY_INVERT then some (pc1 + 1, k1 + 1) else none
          | none => none
      | none => none
  | .unaryOp .not e =>
      match checkExprSlice c pc e with
      | some (pc1, k1) =>
          match instrAt c pc1, instrAt c (pc1 + 4) with
          | some ins1, some ins2 =>
              if ins1.cache.isEmpty ∧ ins1.op == .TO_BOOL ∧ ins2.cache.isEmpty ∧ ins2.op == .UNARY_NOT then
                some (pc1 + 5, k1 + 2)
              else none
          | _, _ => none
      | none => none
  | .binOp op (.localVar s1 _) (.localVar s2 _) =>
      if !isSupportedBinOp op then none
      else
        match instrAt c pc, instrAt c (pc + 1) with
        | some ins1, some ins2 =>
            if ins1.cache.isEmpty ∧ ins2.cache.isEmpty ∧
               (ins1.op == .LOAD_FAST_BORROW_LOAD_FAST_BORROW ∨ ins1.op == .LOAD_FAST_LOAD_FAST) ∧
               ins2.op == .BINARY_OP ∧
               s1 < 16 ∧ s2 < 16 ∧ ins1.arg == ((s1 <<< 4) ||| s2) ∧ ins2.arg == op.toNBArg then
              some (pc + 7, 2)
            else none
        | _, _ => none
  | .binOp op l r =>
      if !isSupportedBinOp op then none
      else
        match checkExprSlice c pc l with
        | some (pc1, k1) =>
            match checkExprSlice c pc1 r with
            | some (pc2, k2) =>
                match instrAt c pc2 with
                | some ins =>
                    if ins.cache.isEmpty ∧ ins.op == .BINARY_OP ∧ ins.arg == op.toNBArg then
                      some (pc2 + 6, k1 + k2 + 1)
                    else none
                | none => none
            | none => none
        | none => none
  | .cmpOp op (.localVar s1 _) (.localVar s2 _) =>
      match instrAt c pc, instrAt c (pc + 1) with
      | some ins1, some ins2 =>
          if ins1.cache.isEmpty ∧ ins2.cache.isEmpty ∧
             (ins1.op == .LOAD_FAST_BORROW_LOAD_FAST_BORROW ∨ ins1.op == .LOAD_FAST_LOAD_FAST) ∧
             ins2.op == .COMPARE_OP ∧
             s1 < 16 ∧ s2 < 16 ∧ ins1.arg == ((s1 <<< 4) ||| s2) ∧ ins2.arg >>> 5 == op.toIdx then
            some (pc + 3, 2)
          else none
      | _, _ => none
  | .cmpOp op l r =>
      match checkExprSlice c pc l with
      | some (pc1, k1) =>
          match checkExprSlice c pc1 r with
          | some (pc2, k2) =>
              match instrAt c pc2 with
              | some ins =>
                  if ins.cache.isEmpty ∧ ins.op == .COMPARE_OP ∧ ins.arg >>> 5 == op.toIdx then
                    some (pc2 + 2, k1 + k2 + 1)
                  else none
              | none => none
          | none => none
      | none => none
  | _ => none

def checkRetSlice (c : Code) (pc : Nat) : CoreStmt → Option Nat
  | .ret e =>
      match checkExprSlice c pc e with
      | some (pc1, k1) =>
          match instrAt c pc1 with
          | some ins =>
              if ins.cache.isEmpty ∧ ins.op == .RETURN_VALUE then some (k1 + 2) else none
          | none => none
      | none => none
  | .retConst k =>
      match checkExprSlice c pc (.const k) with
      | some (pc1, k1) =>
          match instrAt c pc1 with
          | some ins =>
              if ins.cache.isEmpty ∧ ins.op == .RETURN_VALUE then some (k1 + 2) else none
          | none => none
      | none => none
  | _ => none

def checkCompile (c : Code) (s : CoreStmt) : Option Nat :=
  match instrAt c 0 with
  | some ins =>
      if ins.cache.isEmpty ∧ ins.op == .RESUME then (checkRetSlice c 2 s).map (· + 1) else none
  | none => none

def checkCompileRetBool (c : Code) (e : CoreExpr) : Bool :=
  (checkCompile c (.ret e)).isSome

/-! ### Soundness Theorems -/

private theorem checkExprSlice_const_sound (P : Program) (c : Code) (pc : Nat) (k : CoreConst)
    (endPc steps : Nat) (s : St) (n : Nat)
    (hc : P[s.regs.frame.code]? = some c) (hpc : s.regs.next = pc)
    (hchk : checkExprSlice c pc (.const k) = some (endPc, steps)) :
    runLoop P (concreteOM P) (n + steps) s =
      runLoop P (concreteOM P) n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := endPc }
          stack := k.toVal :: s.stack } := by
  cases k with
  | int m =>
      simp only [checkExprSlice] at hchk
      cases hi : instrAt c pc with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases hcs : ins.cache.isEmpty = true
          · simp only [hcs, ↓reduceIte] at hchk
            by_cases hs : m ≥ 0 ∧ m < 256 ∧ (ins.op == .LOAD_SMALL_INT) = true ∧ (ins.arg == m.toNat) = true
            · simp only [hs, ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at hchk
              obtain ⟨rfl, rfl⟩ := hchk
              have hins : c.instrs[s.regs.next]? = some { op := .LOAD_SMALL_INT, arg := m.toNat } := by
                rw [hpc]; exact instrAt_eq_mk c pc ins .LOAD_SMALL_INT m.toNat hi (by simpa using hs.2.2.1) (by simpa using hs.2.2.2) hcs
              have hcast : ((m.toNat : Nat) : Int) = m := by omega
              simpa [CoreConst.toVal, hpc, hcast] using runLoop_LOAD_SMALL_INT P (concreteOM P) n s c m.toNat hc hins
            · simp only [hs, ↓reduceIte] at hchk
              by_cases hlc : (ins.op == .LOAD_CONST) = true ∧ constMatch c ins.arg (.int m) = true
              · simp only [hlc, ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at hchk
                obtain ⟨rfl, rfl⟩ := hchk
                have hins : c.instrs[s.regs.next]? = some { op := .LOAD_CONST, arg := ins.arg } := by
                  rw [hpc]; exact instrAt_eq_mk c pc ins .LOAD_CONST ins.arg hi (by simpa using hlc.1) rfl hcs
                have hk' : c.consts[ins.arg]? = some (.int m) := constMatch_sound c ins.arg (.int m) hlc.2
                simpa [CoreConst.toVal, hpc] using runLoop_LOAD_CONST P (concreteOM P) n s c ins.arg (.int m) hc hins hk'
              · simp only [hlc, ↓reduceIte] at hchk; cases hchk
          · simp only [hcs, Bool.false_eq_true, ↓reduceIte] at hchk; cases hchk
  | none =>
      simp only [checkExprSlice] at hchk
      cases hi : instrAt c pc with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          split at hchk
          · rename_i hcond
            simp only [Option.some.injEq, Prod.mk.injEq] at hchk
            obtain ⟨rfl, rfl⟩ := hchk
            have hins : c.instrs[s.regs.next]? = some { op := .LOAD_CONST, arg := ins.arg } := by
              rw [hpc]; exact instrAt_eq_mk c pc ins .LOAD_CONST ins.arg hi (by simpa using hcond.2.1) rfl hcond.1
            have hk' : c.consts[ins.arg]? = some .none := constMatch_sound c ins.arg .none hcond.2.2
            simpa [CoreConst.toVal, hpc] using runLoop_LOAD_CONST P (concreteOM P) n s c ins.arg .none hc hins hk'
          · cases hchk
  | bool b =>
      simp only [checkExprSlice] at hchk
      cases hi : instrAt c pc with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          split at hchk
          · rename_i hcond
            simp only [Option.some.injEq, Prod.mk.injEq] at hchk
            obtain ⟨rfl, rfl⟩ := hchk
            have hins : c.instrs[s.regs.next]? = some { op := .LOAD_CONST, arg := ins.arg } := by
              rw [hpc]; exact instrAt_eq_mk c pc ins .LOAD_CONST ins.arg hi (by simpa using hcond.2.1) rfl hcond.1
            have hk' : c.consts[ins.arg]? = some (.bool b) := constMatch_sound c ins.arg (.bool b) hcond.2.2
            simpa [CoreConst.toVal, hpc] using runLoop_LOAD_CONST P (concreteOM P) n s c ins.arg (.bool b) hc hins hk'
          · cases hchk
  | str st =>
      simp only [checkExprSlice] at hchk
      cases hi : instrAt c pc with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          split at hchk
          · rename_i hcond
            simp only [Option.some.injEq, Prod.mk.injEq] at hchk
            obtain ⟨rfl, rfl⟩ := hchk
            have hins : c.instrs[s.regs.next]? = some { op := .LOAD_CONST, arg := ins.arg } := by
              rw [hpc]; exact instrAt_eq_mk c pc ins .LOAD_CONST ins.arg hi (by simpa using hcond.2.1) rfl hcond.1
            have hk' : c.consts[ins.arg]? = some (.str st) := constMatch_sound c ins.arg (.str st) hcond.2.2
            simpa [CoreConst.toVal, hpc] using runLoop_LOAD_CONST P (concreteOM P) n s c ins.arg (.str st) hc hins hk'
          · cases hchk

private theorem checkExprSlice_var_sound (P : Program) (c : Code) (pc slot : Nat) (name : String)
    (endPc steps : Nat) (s : St) (n : Nat) (v : Val)
    (hc : P[s.regs.frame.code]? = some c) (hpc : s.regs.next = pc)
    (hv : s.regs.frame.fast[slot]? = some v)
    (hchk : checkExprSlice c pc (.localVar slot name) = some (endPc, steps)) :
    runLoop P (concreteOM P) (n + steps) s =
      runLoop P (concreteOM P) n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := endPc }
          stack := v :: s.stack } := by
  simp only [checkExprSlice] at hchk
  cases hi : instrAt c pc with
  | none => simp [hi] at hchk
  | some ins =>
      simp only [hi] at hchk
      split at hchk
      · rename_i hcond
        simp only [Option.some.injEq, Prod.mk.injEq] at hchk
        obtain ⟨rfl, rfl⟩ := hchk
        have harg : ins.arg = slot := by simpa using hcond.2.2
        rcases hcond.2.1 with hlf | hlfb
        · have hins : c.instrs[s.regs.next]? = some { op := .LOAD_FAST, arg := slot } := by
            rw [hpc]; exact instrAt_eq_mk c pc ins .LOAD_FAST slot hi (by simpa using hlf) harg hcond.1
          simpa [hpc] using runLoop_LOAD_FAST P (concreteOM P) n s c slot v hc hins hv
        · have hins : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_BORROW, arg := slot } := by
            rw [hpc]; exact instrAt_eq_mk c pc ins .LOAD_FAST_BORROW slot hi (by simpa using hlfb) harg hcond.1
          simpa [hpc] using runLoop_LOAD_FAST_BORROW P (concreteOM P) n s c slot v hc hins hv
      · cases hchk

/-- Structural soundness proof for `checkExprSlice`. -/
theorem checkExprSlice_sound (P : Program) (c : Code) :
    ∀ (e : CoreExpr) (pc endPc steps : Nat) (s : St) (n : Nat) (v : Val),
      P[s.regs.frame.code]? = some c →
      s.regs.next = pc →
      checkExprSlice c pc e = some (endPc, steps) →
      evalPureExpr s.regs.frame.fast e = some v →
      ∃ ip : Nat,
        runLoop P (concreteOM P) (n + steps) s =
          runLoop P (concreteOM P) n
            { regs := { s.regs with frame := { s.regs.frame with instrPtr := ip }, next := endPc }
              stack := v :: s.stack }
  | .const k, pc, endPc, steps, s, n, v, hc, hpc, hchk, hev => by
      simp only [evalPureExpr, Option.some.injEq] at hev
      subst hev
      exact ⟨pc, checkExprSlice_const_sound P c pc k endPc steps s n hc hpc hchk⟩
  | .localVar slot name, pc, endPc, steps, s, n, v, hc, hpc, hchk, hev => by
      simp only [evalPureExpr] at hev
      exact ⟨pc, checkExprSlice_var_sound P c pc slot name endPc steps s n v hc hpc hev hchk⟩
  | .unaryOp .neg e, pc, endPc, steps, s, n, v, hc, hpc, hchk, hev => by
      simp only [checkExprSlice] at hchk
      cases h1 : checkExprSlice c pc e with
      | none => simp [h1] at hchk
      | some p1 =>
          obtain ⟨pc1, k1⟩ := p1
          simp only [h1] at hchk
          cases hi : instrAt c pc1 with
          | none => simp [hi] at hchk
          | some ins =>
              simp only [hi] at hchk
              split at hchk
              · rename_i hcond
                simp only [Option.some.injEq, Prod.mk.injEq] at hchk
                obtain ⟨rfl, rfl⟩ := hchk
                simp only [evalPureExpr] at hev
                cases hv1 : evalPureExpr s.regs.frame.fast e with
                | none => simp [hv1] at hev
                | some val1 =>
                    cases val1 <;> simp_all
                    rename_i a
                    subst hev
                    obtain ⟨ip1, hs1⟩ := checkExprSlice_sound P c e pc pc1 k1 s (n + 1) (.int a) hc hpc h1 hv1
                    have hins : c.instrs[pc1]? = some { op := .UNARY_NEGATIVE, arg := ins.arg } :=
                      instrAt_eq_mk c pc1 ins .UNARY_NEGATIVE ins.arg hi (by simpa using hcond.2) rfl (by simp [hcond.1])
                    refine ⟨pc1, ?_⟩
                    rw [show n + (k1 + 1) = (n + 1) + k1 by omega, hs1]
                    exact runLoop_UNARY_NEGATIVE_ok P (concreteOM P) n
                      { regs := { s.regs with frame := { s.regs.frame with instrPtr := ip1 }, next := pc1 }
                        stack := .int a :: s.stack }
                      c ins.arg (.int a) (.int (-a)) s.stack s.regs.rt hc hins rfl (concrete_neg_int P _ a s.regs.rt)
              · cases hchk
  | .unaryOp .invert e, pc, endPc, steps, s, n, v, hc, hpc, hchk, hev => by
      simp only [checkExprSlice] at hchk
      cases h1 : checkExprSlice c pc e with
      | none => simp [h1] at hchk
      | some p1 =>
          obtain ⟨pc1, k1⟩ := p1
          simp only [h1] at hchk
          cases hi : instrAt c pc1 with
          | none => simp [hi] at hchk
          | some ins =>
              simp only [hi] at hchk
              split at hchk
              · rename_i hcond
                simp only [Option.some.injEq, Prod.mk.injEq] at hchk
                obtain ⟨rfl, rfl⟩ := hchk
                simp only [evalPureExpr] at hev
                cases hv1 : evalPureExpr s.regs.frame.fast e with
                | none => simp [hv1] at hev
                | some val1 =>
                    cases val1 <;> simp_all
                    rename_i a
                    subst hev
                    obtain ⟨ip1, hs1⟩ := checkExprSlice_sound P c e pc pc1 k1 s (n + 1) (.int a) hc hpc h1 hv1
                    have hins : c.instrs[pc1]? = some { op := .UNARY_INVERT, arg := ins.arg } :=
                      instrAt_eq_mk c pc1 ins .UNARY_INVERT ins.arg hi (by simpa using hcond.2) rfl (by simp [hcond.1])
                    refine ⟨pc1, ?_⟩
                    rw [show n + (k1 + 1) = (n + 1) + k1 by omega, hs1]
                    exact runLoop_UNARY_INVERT_ok P (concreteOM P) n
                      { regs := { s.regs with frame := { s.regs.frame with instrPtr := ip1 }, next := pc1 }
                        stack := .int a :: s.stack }
                      c ins.arg (.int a) (.int (-a - 1)) s.stack s.regs.rt hc hins rfl (concrete_invert_int P _ a s.regs.rt)
              · cases hchk
  | .unaryOp .not e, pc, endPc, steps, s, n, v, hc, hpc, hchk, hev => by
      simp only [checkExprSlice] at hchk
      cases h1 : checkExprSlice c pc e with
      | none => simp [h1] at hchk
      | some p1 =>
          obtain ⟨pc1, k1⟩ := p1
          simp only [h1] at hchk
          cases hi1 : instrAt c pc1 with
          | none => simp [hi1] at hchk
          | some ins1 =>
              cases hi2 : instrAt c (pc1 + 4) with
              | none => simp [hi1, hi2] at hchk
              | some ins2 =>
                  simp only [hi1, hi2] at hchk
                  split at hchk
                  · rename_i hcond
                    simp only [Option.some.injEq, Prod.mk.injEq] at hchk
                    obtain ⟨rfl, rfl⟩ := hchk
                    simp only [evalPureExpr] at hev
                    cases hv1 : evalPureExpr s.regs.frame.fast e with
                    | none => simp [hv1] at hev
                    | some val1 =>
                        cases val1 <;> simp_all
                        rename_i b
                        subst hev
                        obtain ⟨ip1, hs1⟩ := checkExprSlice_sound P c e pc pc1 k1 s (n + 2) (.bool b) hc hpc h1 hv1
                        have hins1 : c.instrs[pc1]? = some { op := .TO_BOOL, arg := ins1.arg } :=
                          instrAt_eq_mk c pc1 ins1 .TO_BOOL ins1.arg hi1 (by simpa using hcond.2.1) rfl (by simp [hcond.1])
                        have hins2 : c.instrs[pc1 + 4]? = some { op := .UNARY_NOT, arg := ins2.arg } :=
                          instrAt_eq_mk c (pc1 + 4) ins2 .UNARY_NOT ins2.arg hi2 (by simpa using hcond.2.2.2) rfl (by simp [hcond.2.2.1])
                        refine ⟨pc1 + 4, ?_⟩
                        rw [show n + (k1 + 2) = (n + 2) + k1 by omega, hs1]
                        rw [runLoop_TO_BOOL_ok P (concreteOM P) (n + 1)
                          { regs := { s.regs with frame := { s.regs.frame with instrPtr := ip1 }, next := pc1 }
                            stack := .bool b :: s.stack }
                          c ins1.arg (.bool b) b s.stack s.regs.rt hc hins1 rfl (concrete_isTrue_bool P _ b s.regs.rt)]
                        exact runLoop_UNARY_NOT P (concreteOM P) n
                          { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc1 }, next := pc1 + 4 }
                            stack := .bool b :: s.stack }
                          c ins2.arg b s.stack hc hins2 rfl
                  · cases hchk
  | .binOp op l r, pc, endPc, steps, s, n, v, hc, hpc, hchk, hev => by
      by_cases hll : ∃ s1 n1 s2 n2, l = .localVar s1 n1 ∧ r = .localVar s2 n2
      · obtain ⟨s1, n1, s2, n2, rfl, rfl⟩ := hll
        simp only [evalPureExpr] at hev
        cases hvl : s.regs.frame.fast[s1]? with
        | none => simp only [hvl] at hev; cases hev
        | some vl =>
            cases hvr : s.regs.frame.fast[s2]? with
            | none => simp only [hvl, hvr] at hev; cases hev
            | some vr =>
                cases vl <;> cases vr <;> simp only [hvl, hvr] at hev <;> try cases hev
                rename_i a b
                have hsup : isSupportedBinOp op = true := by
                  cases op <;> simp [isSupportedBinOp, evalPureBinOp] at hev ⊢
                have hbin := fun ctx => concrete_binop_of_pure P ctx op a b v s.regs.rt hsup hev
                simp only [checkExprSlice, hsup, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hchk
                cases hi1 : instrAt c pc with
                | none => simp [hi1] at hchk
                | some ins1 =>
                    cases hi2 : instrAt c (pc + 1) with
                    | none => simp [hi1, hi2] at hchk
                    | some ins2 =>
                        simp only [hi1, hi2] at hchk
                        split at hchk
                        · rename_i hcond
                          simp only [Option.some.injEq, Prod.mk.injEq] at hchk
                          obtain ⟨rfl, rfl⟩ := hchk
                          have hs1_lt : s1 < 16 := hcond.2.2.2.2.1
                          have hs2_lt : s2 < 16 := hcond.2.2.2.2.2.1
                          have harg_eq : ins1.arg = (s1 <<< 4) ||| s2 := by simpa using hcond.2.2.2.2.2.2.1
                          have hbarg_eq : ins2.arg = op.toNBArg := by simpa using hcond.2.2.2.2.2.2.2
                          have hhi : ins1.arg >>> 4 = s1 := by rw [harg_eq]; exact pack4_hi s1 s2 hs1_lt hs2_lt
                          have hlo : ins1.arg &&& 15 = s2 := by rw [harg_eq]; exact pack4_lo s1 s2 hs1_lt hs2_lt
                          have hins2 : c.instrs[pc + 1]? = some { op := .BINARY_OP, arg := op.toNBArg } :=
                            instrAt_eq_mk c (pc + 1) ins2 .BINARY_OP op.toNBArg hi2 (by simpa using hcond.2.2.2.1) hbarg_eq hcond.2.1
                          have hstep1 : runLoop P (concreteOM P) (n + 2) s =
                              runLoop P (concreteOM P) (n + 1)
                                { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }
                                  stack := .int b :: .int a :: s.stack } := by
                            rw [show n + 2 = (n + 1) + 1 by omega]
                            rcases hcond.2.2.1 with hbb | hll2
                            · have hins1 : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := ins1.arg } := by
                                rw [hpc]; exact instrAt_eq_mk c pc ins1 .LOAD_FAST_BORROW_LOAD_FAST_BORROW ins1.arg hi1 (by simpa using hbb) rfl hcond.1
                              simpa [hpc] using runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW P (concreteOM P) (n + 1) s c
                                ins1.arg (.int a) (.int b) hc hins1 (by rw [hhi]; exact hvl) (by rw [hlo]; exact hvr)
                            · have hins1 : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_LOAD_FAST, arg := ins1.arg } := by
                                rw [hpc]; exact instrAt_eq_mk c pc ins1 .LOAD_FAST_LOAD_FAST ins1.arg hi1 (by simpa using hll2) rfl hcond.1
                              simpa [hpc] using runLoop_LOAD_FAST_LOAD_FAST P (concreteOM P) (n + 1) s c
                                ins1.arg (.int a) (.int b) hc hins1 (by rw [hhi]; exact hvl) (by rw [hlo]; exact hvr)
                          refine ⟨pc + 1, ?_⟩
                          rw [hstep1]
                          simpa [Nat.add_assoc] using runLoop_BINARY_OP_ok P (concreteOM P) n
                            { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }
                              stack := .int b :: .int a :: s.stack }
                            c op.toNBArg (.int a) (.int b) v s.stack s.regs.rt hc hins2 rfl (hbin _)
                        · cases hchk
      · simp only [evalPureExpr] at hev
        cases hvl : evalPureExpr s.regs.frame.fast l with
        | none => simp only [hvl] at hev; cases hev
        | some vl =>
            cases hvr : evalPureExpr s.regs.frame.fast r with
            | none => simp only [hvl, hvr] at hev; cases hev
            | some vr =>
                cases vl <;> cases vr <;> simp only [hvl, hvr] at hev <;> try cases hev
                rename_i a b
                have hsup : isSupportedBinOp op = true := by
                  cases op <;> simp [isSupportedBinOp, evalPureBinOp] at hev ⊢
                have hbin := fun ctx => concrete_binop_of_pure P ctx op a b v s.regs.rt hsup hev
                have hfb : checkExprSlice c pc (.binOp op l r) =
                    (match checkExprSlice c pc l with
                     | some (pc1, k1) =>
                         match checkExprSlice c pc1 r with
                         | some (pc2, k2) =>
                             match instrAt c pc2 with
                             | some ins =>
                                 if ins.cache.isEmpty ∧ ins.op == .BINARY_OP ∧ ins.arg == op.toNBArg then
                                   some (pc2 + 6, k1 + k2 + 1)
                                 else none
                             | none => none
                         | none => none
                     | none => none) := by
                  cases l <;> (try simp [checkExprSlice, hsup])
                  cases r <;> (try simp [checkExprSlice, hsup])
                  exact absurd ⟨_, _, _, _, rfl, rfl⟩ hll
                rw [hfb] at hchk
                cases h1 : checkExprSlice c pc l with
                | none => simp [h1] at hchk
                | some p1 =>
                    obtain ⟨pc1, k1⟩ := p1
                    simp only [h1] at hchk
                    cases h2 : checkExprSlice c pc1 r with
                    | none => simp [h2] at hchk
                    | some p2 =>
                        obtain ⟨pc2, k2⟩ := p2
                        simp only [h2] at hchk
                        cases hi : instrAt c pc2 with
                        | none => simp [hi] at hchk
                        | some ins =>
                            simp only [hi] at hchk
                            split at hchk
                            · rename_i hcond
                              simp only [Option.some.injEq, Prod.mk.injEq] at hchk
                              obtain ⟨rfl, rfl⟩ := hchk
                              have hbarg_eq : ins.arg = op.toNBArg := by simpa using hcond.2.2
                              have hins : c.instrs[pc2]? = some { op := .BINARY_OP, arg := op.toNBArg } :=
                                instrAt_eq_mk c pc2 ins .BINARY_OP op.toNBArg hi (by simpa using hcond.2.1) hbarg_eq hcond.1
                              obtain ⟨ip1, hs1⟩ := checkExprSlice_sound P c l pc pc1 k1 s (n + k2 + 1) (.int a) hc hpc h1 hvl
                              obtain ⟨ip2, hs2⟩ := checkExprSlice_sound P c r pc1 pc2 k2
                                { regs := { s.regs with frame := { s.regs.frame with instrPtr := ip1 }, next := pc1 }
                                  stack := .int a :: s.stack }
                                (n + 1) (.int b) hc rfl h2 hvr
                              refine ⟨pc2, ?_⟩
                              rw [show n + (k1 + k2 + 1) = (n + k2 + 1) + k1 by omega, hs1,
                                  show n + k2 + 1 = (n + 1) + k2 by omega, hs2]
                              exact runLoop_BINARY_OP_ok P (concreteOM P) n
                                { regs := { s.regs with frame := { s.regs.frame with instrPtr := ip2 }, next := pc2 }
                                  stack := .int b :: .int a :: s.stack }
                                c op.toNBArg (.int a) (.int b) v s.stack s.regs.rt hc hins rfl (hbin _)
                            · cases hchk
  | .cmpOp op l r, pc, endPc, steps, s, n, v, hc, hpc, hchk, hev => by
      by_cases hll : ∃ s1 n1 s2 n2, l = .localVar s1 n1 ∧ r = .localVar s2 n2
      · obtain ⟨s1, n1, s2, n2, rfl, rfl⟩ := hll
        simp only [evalPureExpr] at hev
        cases hvl : s.regs.frame.fast[s1]? with
        | none => simp only [hvl] at hev; cases hev
        | some vl =>
            cases hvr : s.regs.frame.fast[s2]? with
            | none => simp only [hvl, hvr] at hev; cases hev
            | some vr =>
                cases vl <;> cases vr <;> simp only [hvl, hvr, Option.some.injEq] at hev <;> try contradiction
                rename_i a b
                subst hev
                have hop_lt : op.toIdx < 6 := by cases op <;> decide
                simp only [checkExprSlice] at hchk
                cases hi1 : instrAt c pc with
                | none => simp [hi1] at hchk
                | some ins1 =>
                    cases hi2 : instrAt c (pc + 1) with
                    | none => simp [hi1, hi2] at hchk
                    | some ins2 =>
                        simp only [hi1, hi2] at hchk
                        split at hchk
                        · rename_i hcond
                          simp only [Option.some.injEq, Prod.mk.injEq] at hchk
                          obtain ⟨rfl, rfl⟩ := hchk
                          have hs1_lt : s1 < 16 := hcond.2.2.2.2.1
                          have hs2_lt : s2 < 16 := hcond.2.2.2.2.2.1
                          have harg_eq : ins1.arg = (s1 <<< 4) ||| s2 := by simpa using hcond.2.2.2.2.2.2.1
                          have hcarg_eq : ins2.arg >>> 5 = op.toIdx := by simpa using hcond.2.2.2.2.2.2.2
                          have hhi : ins1.arg >>> 4 = s1 := by rw [harg_eq]; exact pack4_hi s1 s2 hs1_lt hs2_lt
                          have hlo : ins1.arg &&& 15 = s2 := by rw [harg_eq]; exact pack4_lo s1 s2 hs1_lt hs2_lt
                          have hins2 : c.instrs[pc + 1]? = some { op := .COMPARE_OP, arg := ins2.arg } :=
                            instrAt_eq_mk c (pc + 1) ins2 .COMPARE_OP ins2.arg hi2 (by simpa using hcond.2.2.2.1) rfl hcond.2.1
                          have hstep1 : runLoop P (concreteOM P) (n + 2) s =
                              runLoop P (concreteOM P) (n + 1)
                                { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }
                                  stack := .int b :: .int a :: s.stack } := by
                            rw [show n + 2 = (n + 1) + 1 by omega]
                            rcases hcond.2.2.1 with hbb | hll2
                            · have hins1 : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := ins1.arg } := by
                                rw [hpc]; exact instrAt_eq_mk c pc ins1 .LOAD_FAST_BORROW_LOAD_FAST_BORROW ins1.arg hi1 (by simpa using hbb) rfl hcond.1
                              simpa [hpc] using runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW P (concreteOM P) (n + 1) s c
                                ins1.arg (.int a) (.int b) hc hins1 (by rw [hhi]; exact hvl) (by rw [hlo]; exact hvr)
                            · have hins1 : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_LOAD_FAST, arg := ins1.arg } := by
                                rw [hpc]; exact instrAt_eq_mk c pc ins1 .LOAD_FAST_LOAD_FAST ins1.arg hi1 (by simpa using hll2) rfl hcond.1
                              simpa [hpc] using runLoop_LOAD_FAST_LOAD_FAST P (concreteOM P) (n + 1) s c
                                ins1.arg (.int a) (.int b) hc hins1 (by rw [hhi]; exact hvl) (by rw [hlo]; exact hvr)
                          refine ⟨pc + 1, ?_⟩
                          rw [hstep1]
                          simpa [Nat.add_assoc] using runLoop_COMPARE_OP_ok P (concreteOM P) n
                            { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }
                              stack := .int b :: .int a :: s.stack }
                            c ins2.arg (.int a) (.int b) (.bool (cmpTable op.toIdx a b)) s.stack s.regs.rt hc hins2 rfl
                            (by rw [← hcarg_eq]; exact concrete_evalCompareOp_int P (evalCtx P (concreteOM P) n) ins2.arg a b s.regs.rt (by omega))
                        · cases hchk
      · simp only [evalPureExpr] at hev
        cases hvl : evalPureExpr s.regs.frame.fast l with
        | none => simp only [hvl] at hev; cases hev
        | some vl =>
            cases hvr : evalPureExpr s.regs.frame.fast r with
            | none => simp only [hvl, hvr] at hev; cases hev
            | some vr =>
                cases vl <;> cases vr <;> simp only [hvl, hvr, Option.some.injEq] at hev <;> try contradiction
                rename_i a b
                subst hev
                have hop_lt : op.toIdx < 6 := by cases op <;> decide
                have hfb : checkExprSlice c pc (.cmpOp op l r) =
                    (match checkExprSlice c pc l with
                     | some (pc1, k1) =>
                         match checkExprSlice c pc1 r with
                         | some (pc2, k2) =>
                             match instrAt c pc2 with
                             | some ins =>
                                 if ins.cache.isEmpty ∧ ins.op == .COMPARE_OP ∧ ins.arg >>> 5 == op.toIdx then
                                   some (pc2 + 2, k1 + k2 + 1)
                                 else none
                             | none => none
                         | none => none
                     | none => none) := by
                  cases l <;> (try simp [checkExprSlice])
                  cases r <;> (try simp [checkExprSlice])
                  exact absurd ⟨_, _, _, _, rfl, rfl⟩ hll
                rw [hfb] at hchk
                cases h1 : checkExprSlice c pc l with
                | none => simp [h1] at hchk
                | some p1 =>
                    obtain ⟨pc1, k1⟩ := p1
                    simp only [h1] at hchk
                    cases h2 : checkExprSlice c pc1 r with
                    | none => simp [h2] at hchk
                    | some p2 =>
                        obtain ⟨pc2, k2⟩ := p2
                        simp only [h2] at hchk
                        cases hi : instrAt c pc2 with
                        | none => simp [hi] at hchk
                        | some ins =>
                            simp only [hi] at hchk
                            split at hchk
                            · rename_i hcond
                              simp only [Option.some.injEq, Prod.mk.injEq] at hchk
                              obtain ⟨rfl, rfl⟩ := hchk
                              have hcarg_eq : ins.arg >>> 5 = op.toIdx := by simpa using hcond.2.2
                              have hins : c.instrs[pc2]? = some { op := .COMPARE_OP, arg := ins.arg } :=
                                instrAt_eq_mk c pc2 ins .COMPARE_OP ins.arg hi (by simpa using hcond.2.1) rfl hcond.1
                              obtain ⟨ip1, hs1⟩ := checkExprSlice_sound P c l pc pc1 k1 s (n + k2 + 1) (.int a) hc hpc h1 hvl
                              obtain ⟨ip2, hs2⟩ := checkExprSlice_sound P c r pc1 pc2 k2
                                { regs := { s.regs with frame := { s.regs.frame with instrPtr := ip1 }, next := pc1 }
                                  stack := .int a :: s.stack }
                                (n + 1) (.int b) hc rfl h2 hvr
                              refine ⟨pc2, ?_⟩
                              rw [show n + (k1 + k2 + 1) = (n + k2 + 1) + k1 by omega, hs1,
                                  show n + k2 + 1 = (n + 1) + k2 by omega, hs2]
                              exact runLoop_COMPARE_OP_ok P (concreteOM P) n
                                { regs := { s.regs with frame := { s.regs.frame with instrPtr := ip2 }, next := pc2 }
                                  stack := .int b :: .int a :: s.stack }
                                c ins.arg (.int a) (.int b) (.bool (cmpTable op.toIdx a b)) s.stack s.regs.rt hc hins rfl
                                (by rw [← hcarg_eq]; exact concrete_evalCompareOp_int P (evalCtx P (concreteOM P) n) ins.arg a b s.regs.rt (by omega))
                            · cases hchk
  | .boolAnd _ _, _, _, _, _, _, _, _, _, hchk, _ => by simp [checkExprSlice] at hchk
  | .boolOr _ _, _, _, _, _, _, _, _, _, hchk, _ => by simp [checkExprSlice] at hchk
  | .ifExp _ _ _, _, _, _, _, _, _, _, _, hchk, _ => by simp [checkExprSlice] at hchk
  | .tuple _, _, _, _, _, _, _, _, _, hchk, _ => by simp [checkExprSlice] at hchk
  | .list _, _, _, _, _, _, _, _, _, hchk, _ => by simp [checkExprSlice] at hchk
  | .subscr _ _, _, _, _, _, _, _, _, _, hchk, _ => by simp [checkExprSlice] at hchk
  | .attr _ _, _, _, _, _, _, _, _, _, hchk, _ => by simp [checkExprSlice] at hchk
  | .call _ _, _, _, _, _, _, _, _, _, hchk, _ => by simp [checkExprSlice] at hchk

/-- Master end-to-end compiler preservation theorem over `concreteOM P`. -/
theorem checkCompile_sound (P : Program) (c : Code) (e : CoreExpr) (steps : Nat)
    (f : Frame) (rt : Rt) (v : Val)
    (h0 : P[0]? = some WPDemo.trampolineCode)
    (hc : P[f.code]? = some c)
    (hip : f.instrPtr = 0) (hst : f.stack = []) (hown : f.owner = .thread)
    (hrec : 0 < rt.pyRecursionRemaining) (hexc : rt.pendingExc = .null)
    (hchk : checkCompile c (.ret e) = some steps)
    (hev : evalPureExpr f.fast e = some v) :
    ∀ n : Nat,
      evalFrame P (concreteOM P) (n + steps) f none rt =
        .ok v { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 } := by
  simp only [checkCompile, checkRetSlice] at hchk
  cases hi0 : instrAt c 0 with
  | none => simp [hi0] at hchk
  | some ins0 =>
      simp only [hi0] at hchk
      split at hchk
      · rename_i hres_cond
        cases h1 : checkExprSlice c 2 e with
        | none => simp [h1] at hchk
        | some p1 =>
            obtain ⟨pc1, k1⟩ := p1
            simp only [h1] at hchk
            cases hir : instrAt c pc1 with
            | none => simp [hir] at hchk
            | some insr =>
                simp only [hir] at hchk
                split at hchk
                · rename_i hret_cond
                  simp only [Option.map_some, Option.some.injEq] at hchk
                  subst hchk
                  intro n
                  rw [evalFrame_enter P (concreteOM P) (n + (k1 + 2 + 1)) f rt hrec]
                  dsimp only [enterState]
                  simp only [hip, hst]
                  have hres_op : c.instrs[0]? = some { op := .RESUME, arg := ins0.arg } :=
                    instrAt_eq_mk c 0 ins0 .RESUME ins0.arg hi0 (by simpa using hres_cond.2) rfl hres_cond.1
                  rw [show n + (k1 + 2 + 1) = (n + 2 + k1) + 1 by omega]
                  rw [runLoop_RESUME P (concreteOM P) (n + 2 + k1) _ c ins0.arg hc hres_op (by simpa [enterState] using hexc)]
                  obtain ⟨ip1, hexpr⟩ := checkExprSlice_sound P c e 2 pc1 k1
                    { regs := { rt := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
                                frame := { f with instrPtr := 0 }
                                prev := [entryFrame]
                                next := 2 }
                      stack := [] }
                    (n + 2) v hc rfl h1 hev
                  rw [hexpr]
                  have hret_op : c.instrs[pc1]? = some { op := .RETURN_VALUE, arg := insr.arg } :=
                    instrAt_eq_mk c pc1 insr .RETURN_VALUE insr.arg hir (by simpa using hret_cond.2) rfl hret_cond.1
                  have htr : WPDemo.trampolineCode.instrs[1]? = some { op := .INTERPRETER_EXIT, arg := 0 } := rfl
                  exact runLoop_RETURN_VALUE_top P (concreteOM P) n _ c WPDemo.trampolineCode
                    insr.arg v [] h0 htr hc hret_op rfl rfl hown
                · cases hchk
      · cases hchk

/-! ### Registered Gap 7b Properties -/

def checkCompile_sound_spec : Prop :=
  ∀ (P : Program) (c : Code) (e : CoreExpr) (steps : Nat) (f : Frame) (rt : Rt) (v : Val),
    P[0]? = some WPDemo.trampolineCode → P[f.code]? = some c →
    f.instrPtr = 0 → f.stack = [] → f.owner = .thread →
    0 < rt.pyRecursionRemaining → rt.pendingExc = .null →
    checkCompile c (.ret e) = some steps → evalPureExpr f.fast e = some v →
    ∀ n : Nat,
      evalFrame P (concreteOM P) (n + steps) f none rt =
        .ok v { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 + 1 }
theorem checkCompile_sound_thm : checkCompile_sound_spec := checkCompile_sound

def entries : List Entry := [
  { id := "t2-compile-sound-ret"
    pyFile := "Python/compile.c"
    pyFns := ["_PyAST_Compile", "checkCompile_sound"]
    statement := "Soundness of decidable CPython 3.15.2 translation validator over CoreExpr return functions"
    source := "lean/PyLean/Tier2/CompileValidator.lean"
    status := .proven
    prop := ``checkCompile_sound_spec
    thm := some ``checkCompile_sound_thm }
]

end PyLean.Tier2.CompileValidator
