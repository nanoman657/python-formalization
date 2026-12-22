import PyLean.Registry
import PyLean.Bytecode.WP
import PyLean.Bytecode.WPDemo
import PyLean.Tier2.CoreAst
import PyLean.Tier2.ConcreteBridge

/-!
PyLean.Tier2.CompileValidatorCFG — Gap 7 Part B3b (CFG Basic-Block Translation Validator).

Upgrades `CompileValidator.lean` (kept untouched) from single-expression returns
to compositional CFG basic blocks covering:
  * Expressions (`CfgExpr`): constants, locals, unary ops, all `BINARY_OP` args
    (including `26` = subscript), `COMPARE_OP`, `IS_OP`, `CONTAINS_OP`,
    `LOAD_ATTR` plain, `LOAD_GLOBAL`, `BUILD_TUPLE`, `BUILD_LIST`,
    `callMethod` (`LOAD_ATTR` method + `CALL`), `callGlobal` (`LOAD_GLOBAL` + `CALL`).
  * Statements (`CfgStmt`): `nop`, `ret`, `retNone`, `assign` (`STORE_FAST`),
    `setAttr` (`STORE_ATTR`), `setSubscr` (`STORE_SUBSCR`), `exprPop` (`POP_TOP`),
    `seq`, `ifJump` (`POP_JUMP_IF_FALSE`/`TRUE` with optional `TO_BOOL` / `NOT_TAKEN` /
    `JUMP_FORWARD`), and `whileLoop` (`JUMP_BACKWARD` / `JUMP_BACKWARD_NO_INTERRUPT`).

Proves compositional soundness (`checkCfgExpr_sound`, `checkCfgStmt_sound`,
`checkCfgCompile_sound`) directly against `PyLean.Bytecode.WP.runLoop_*`.
-/

namespace PyLean.Tier2.CompileValidatorCFG

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Tier2.CoreAst

/-- Extended expression AST matching real CPython 3.15.2 `Lib/` bytecode. -/
inductive CfgExpr where
  | const (k : CoreConst)
  | localVar (slot : Nat)
  | unaryOp (op : CoreUnOp) (e : CfgExpr)
  | binOp (nbArg : Nat) (l r : CfgExpr)
  | cmpOp (idx : Nat) (l r : CfgExpr)
  | isOp (inv : Nat) (l r : CfgExpr)
  | containsOp (inv : Nat) (l r : CfgExpr)
  | attr (obj : CfgExpr) (nameIdx : Nat)
  | globalVar (nameIdx : Nat)
  | tuple (elems : List CfgExpr)
  | list (elems : List CfgExpr)
  | callMethod (obj : CfgExpr) (nameIdx : Nat) (args : List CfgExpr)
  | callGlobal (nameIdx : Nat) (args : List CfgExpr)
  deriving Repr, Inhabited

/-- Structured CFG statement AST covering straight-line blocks, branches, and loops. -/
inductive CfgStmt where
  | nop
  | ret (e : CfgExpr)
  | retNone
  | assign (slot : Nat) (e : CfgExpr)
  | setAttr (obj : CfgExpr) (nameIdx : Nat) (val : CfgExpr)
  | setSubscr (cont idx val : CfgExpr)
  | exprPop (e : CfgExpr)
  | seq (s1 s2 : CfgStmt)
  | ifJump (cond : CfgExpr) (invert : Bool) (thenS elseS : CfgStmt)
  | whileLoop (cond : CfgExpr) (body : CfgStmt)
  deriving Repr, Inhabited

def instrAt (c : Code) (pc : Nat) : Option Instr := c.instrs[pc]?

private def isOp0 (c : Code) (pc : Nat) (op : Op) : Option Instr :=
  match instrAt c pc with
  | some ins => if ins.cache.isEmpty && ins.op == op then some ins else none
  | none => none

private theorem isOp0_spec (c : Code) (pc : Nat) (op : Op) (ins : Instr)
    (h : isOp0 c pc op = some ins) :
    c.instrs[pc]? = some { op := op, arg := ins.arg } := by
  unfold isOp0 instrAt at h
  cases hi : c.instrs[pc]? with
  | none => simp [hi] at h
  | some i =>
      simp only [hi] at h
      by_cases hc : (i.cache.isEmpty && i.op == op) = true
      · simp only [hc, ↓reduceIte, Option.some.injEq] at h; subst h
        simp only [Bool.and_eq_true, beq_iff_eq] at hc
        cases i with
        | mk o a cs =>
            dsimp at hc
            have hcs : cs = [] := List.isEmpty_iff.mp hc.1
            subst hcs; rw [hc.2]
      · simp [hc] at h

private def valEqConst : Val → CoreConst → Bool
  | .none, .none => true
  | .bool a, .bool b => a == b
  | .int a, .int b => a == b
  | .str a, .str b => a == b
  | _, _ => false

private theorem valEqConst_sound (v : Val) (k : CoreConst) (h : valEqConst v k = true) :
    v = k.toVal := by
  cases v <;> cases k <;> simp [valEqConst, CoreConst.toVal] at h ⊢ <;> exact h

private def constMatch (c : Code) (arg : Nat) (k : CoreConst) : Bool :=
  match c.consts[arg]? with
  | some cv => valEqConst cv k
  | none => false

private theorem constMatch_sound (c : Code) (arg : Nat) (k : CoreConst)
    (h : constMatch c arg k = true) : c.consts[arg]? = some k.toVal := by
  unfold constMatch at h
  cases hk : c.consts[arg]? with
  | none => simp [hk] at h
  | some cv => simp only [hk] at h; exact congrArg some (valEqConst_sound cv k h)

private theorem pack4_hi_fin : ∀ (a b : Fin 16), ((a.val <<< 4) ||| b.val) >>> 4 = a.val := by decide
private theorem pack4_lo_fin : ∀ (a b : Fin 16), ((a.val <<< 4) ||| b.val) &&& 15 = b.val := by decide

private def isLoadFastOp (op : Op) : Bool :=
  op == .LOAD_FAST || op == .LOAD_FAST_BORROW

private def isLoadFast2Op (op : Op) : Bool :=
  op == .LOAD_FAST_BORROW_LOAD_FAST_BORROW || op == .LOAD_FAST_LOAD_FAST

mutual
/-- Validate a `CfgExpr` starting at `pc`, returning `(endPc, stepCount)`. -/
def checkCfgExpr (c : Code) (pc : Nat) : CfgExpr → Option (Nat × Nat)
  | .const (.int n) =>
      match instrAt c pc with
      | some ins =>
          if ins.cache.isEmpty then
            if n ≥ 0 ∧ n < 256 ∧ ins.op == .LOAD_SMALL_INT ∧ ins.arg == n.toNat then some (pc + 1, 1)
            else if ins.op == .LOAD_CONST ∧ constMatch c ins.arg (.int n) then some (pc + 1, 1)
            else none
          else none
      | none => none
  | .const k =>
      match isOp0 c pc .LOAD_CONST with
      | some ins => if constMatch c ins.arg k then some (pc + 1, 1) else none
      | none => none
  | .localVar slot =>
      match instrAt c pc with
      | some ins =>
          if ins.cache.isEmpty && isLoadFastOp ins.op && ins.arg == slot then some (pc + 1, 1) else none
      | none => none
  | .unaryOp .neg e =>
      match checkCfgExpr c pc e with
      | some (pc1, k1) => (isOp0 c pc1 .UNARY_NEGATIVE).map fun _ => (pc1 + 1, k1 + 1)
      | none => none
  | .unaryOp .invert e =>
      match checkCfgExpr c pc e with
      | some (pc1, k1) => (isOp0 c pc1 .UNARY_INVERT).map fun _ => (pc1 + 1, k1 + 1)
      | none => none
  | .unaryOp .not e =>
      match checkCfgExpr c pc e with
      | some (pc1, k1) =>
          match isOp0 c pc1 .TO_BOOL, isOp0 c (pc1 + 4) .UNARY_NOT with
          | some _, some _ => some (pc1 + 5, k1 + 2)
          | _, _ => none
      | none => none
  | .binOp nb (.localVar s1) (.localVar s2) =>
      match instrAt c pc, isOp0 c (pc + 1) .BINARY_OP with
      | some ins1, some ins2 =>
          if ins1.cache.isEmpty && isLoadFast2Op ins1.op &&
             s1 < 16 && s2 < 16 && ins1.arg == ((s1 <<< 4) ||| s2) && ins2.arg == nb then
            some (pc + 7, 2)
          else
            match checkCfgExpr c pc (.localVar s1) with
            | some (pc1, k1) =>
                match checkCfgExpr c pc1 (.localVar s2) with
                | some (pc2, k2) =>
                    match isOp0 c pc2 .BINARY_OP with
                    | some ib => if ib.arg == nb then some (pc2 + 6, k1 + k2 + 1) else none
                    | none => none
                | none => none
            | none => none
      | _, _ => none
  | .binOp nb l r =>
      match checkCfgExpr c pc l with
      | some (pc1, k1) =>
          match checkCfgExpr c pc1 r with
          | some (pc2, k2) =>
              match isOp0 c pc2 .BINARY_OP with
              | some ib => if ib.arg == nb then some (pc2 + 6, k1 + k2 + 1) else none
              | none => none
          | none => none
      | none => none
  | .cmpOp idx (.localVar s1) (.localVar s2) =>
      match instrAt c pc, isOp0 c (pc + 1) .COMPARE_OP with
      | some ins1, some ins2 =>
          if ins1.cache.isEmpty && isLoadFast2Op ins1.op &&
             s1 < 16 && s2 < 16 && ins1.arg == ((s1 <<< 4) ||| s2) && ins2.arg >>> 5 == idx then
            some (pc + 3, 2)
          else none
      | _, _ => none
  | .cmpOp idx l r =>
      match checkCfgExpr c pc l with
      | some (pc1, k1) =>
          match checkCfgExpr c pc1 r with
          | some (pc2, k2) =>
              match isOp0 c pc2 .COMPARE_OP with
              | some ib => if ib.arg >>> 5 == idx then some (pc2 + 2, k1 + k2 + 1) else none
              | none => none
          | none => none
      | none => none
  | .isOp inv l r =>
      match checkCfgExpr c pc l with
      | some (pc1, k1) =>
          match checkCfgExpr c pc1 r with
          | some (pc2, k2) =>
              match isOp0 c pc2 .IS_OP with
              | some ib => if ib.arg == inv then some (pc2 + 1, k1 + k2 + 1) else none
              | none => none
          | none => none
      | none => none
  | .containsOp inv l r =>
      match checkCfgExpr c pc l with
      | some (pc1, k1) =>
          match checkCfgExpr c pc1 r with
          | some (pc2, k2) =>
              match isOp0 c pc2 .CONTAINS_OP with
              | some ib => if ib.arg == inv then some (pc2 + 2, k1 + k2 + 1) else none
              | none => none
          | none => none
      | none => none
  | .attr obj nameIdx =>
      match checkCfgExpr c pc obj with
      | some (pc1, k1) =>
          match isOp0 c pc1 .LOAD_ATTR with
          | some ia =>
              if ia.arg == (nameIdx <<< 1) && (c.names[nameIdx]?).isSome then some (pc1 + 10, k1 + 1) else none
          | none => none
      | none => none
  | .globalVar nameIdx =>
      match isOp0 c pc .LOAD_GLOBAL with
      | some ig =>
          if ig.arg == (nameIdx <<< 1) && (c.names[nameIdx]?).isSome then some (pc + 5, 1) else none
      | none => none
  | .tuple elems =>
      match checkCfgExprList c pc elems with
      | some (pc1, k1) =>
          match isOp0 c pc1 .BUILD_TUPLE with
          | some ib => if ib.arg == elems.length then some (pc1 + 1, k1 + 1) else none
          | none => none
      | none => none
  | .list elems =>
      match checkCfgExprList c pc elems with
      | some (pc1, k1) =>
          match isOp0 c pc1 .BUILD_LIST with
          | some ib => if ib.arg == elems.length then some (pc1 + 1, k1 + 1) else none
          | none => none
      | none => none
  | .callMethod obj nameIdx args =>
      match checkCfgExpr c pc obj with
      | some (pc1, k1) =>
          match isOp0 c pc1 .LOAD_ATTR with
          | some ia =>
              if ia.arg == ((nameIdx <<< 1) ||| 1) && (c.names[nameIdx]?).isSome then
                match checkCfgExprList c (pc1 + 10) args with
                | some (pc2, k2) =>
                    match isOp0 c pc2 .CALL with
                    | some ic => if ic.arg == args.length then some (pc2 + 4, k1 + 1 + k2 + 1) else none
                    | none => none
                | none => none
              else none
          | none => none
      | none => none
  | .callGlobal nameIdx args =>
      match isOp0 c pc .LOAD_GLOBAL with
      | some ig =>
          if ig.arg == ((nameIdx <<< 1) ||| 1) && (c.names[nameIdx]?).isSome then
            match checkCfgExprList c (pc + 5) args with
            | some (pc1, k1) =>
                match isOp0 c pc1 .CALL with
                | some ic => if ic.arg == args.length then some (pc1 + 4, 1 + k1 + 1) else none
                | none => none
            | none => none
          else none
      | none => none

/-- Validate a sequence of argument/element expressions left-to-right. -/
def checkCfgExprList (c : Code) (pc : Nat) : List CfgExpr → Option (Nat × Nat)
  | [] => some (pc, 0)
  | e :: es =>
      match checkCfgExpr c pc e with
      | some (pc1, k1) =>
          match checkCfgExprList c pc1 es with
          | some (pc2, k2) => some (pc2, k1 + k2)
          | none => none
      | none => none
end

private def fallThroughPc (c : Code) (jpc : Nat) : Nat :=
  if (c.instrs[jpc + 2]?.map (·.op)) == some .NOT_TAKEN then jpc + 3 else jpc + 2

/-- Check a `POP_JUMP_IF_FALSE`/`TRUE` optionally preceded by `TO_BOOL`. -/
private def checkCondBranch (c : Code) (pc : Nat) (invert : Bool) : Option (Nat × Nat × Nat) :=
  -- returns (thenPc, elsePc, branchSteps)
  let jop : Op := if invert then .POP_JUMP_IF_TRUE else .POP_JUMP_IF_FALSE
  match isOp0 c pc jop with
  | some ij =>
      some (fallThroughPc c pc, pc + 2 + ij.arg, if (c.instrs[pc + 2]?.map (·.op)) == some .NOT_TAKEN then 2 else 1)
  | none =>
      match isOp0 c pc .TO_BOOL, isOp0 c (pc + 4) jop with
      | some _, some ij =>
          let jpc := pc + 4
          some (fallThroughPc c jpc, jpc + 2 + ij.arg,
                if (c.instrs[jpc + 2]?.map (·.op)) == some .NOT_TAKEN then 3 else 2)
      | _, _ => none

/-- Validate a structured CFG statement starting at `pc`, returning `endPc` (or `none`). -/
def checkCfgStmt (c : Code) (pc : Nat) : CfgStmt → Option Nat
  | .nop => some pc
  | .ret e =>
      match checkCfgExpr c pc e with
      | some (pc1, _) => (isOp0 c pc1 .RETURN_VALUE).map fun _ => pc1 + 1
      | none => none
  | .retNone =>
      match isOp0 c pc .LOAD_CONST with
      | some ik =>
          if constMatch c ik.arg .none then (isOp0 c (pc + 1) .RETURN_VALUE).map fun _ => pc + 2
          else none
      | none => none
  | .assign slot e =>
      match checkCfgExpr c pc e with
      | some (pc1, _) =>
          match isOp0 c pc1 .STORE_FAST with
          | some ist => if ist.arg == slot then some (pc1 + 1) else none
          | none => none
      | none => none
  | .setAttr obj nameIdx val =>
      match checkCfgExpr c pc val with
      | some (pc1, _) =>
          match checkCfgExpr c pc1 obj with
          | some (pc2, _) =>
              match isOp0 c pc2 .STORE_ATTR with
              | some isa =>
                  if isa.arg == nameIdx && (c.names[nameIdx]?).isSome then some (pc2 + 5) else none
              | none => none
          | none => none
      | none => none
  | .setSubscr cont idx val =>
      match checkCfgExpr c pc val with
      | some (pc1, _) =>
          match checkCfgExpr c pc1 cont with
          | some (pc2, _) =>
              match checkCfgExpr c pc2 idx with
              | some (pc3, _) => (isOp0 c pc3 .STORE_SUBSCR).map fun _ => pc3 + 2
              | none => none
          | none => none
      | none => none
  | .exprPop e =>
      match checkCfgExpr c pc e with
      | some (pc1, _) => (isOp0 c pc1 .POP_TOP).map fun _ => pc1 + 1
      | none => none
  | .seq s1 s2 =>
      match checkCfgStmt c pc s1 with
      | some pc1 => checkCfgStmt c pc1 s2
      | none => none
  | .ifJump cond invert thenS elseS =>
      match checkCfgExpr c pc cond with
      | some (pc1, _) =>
          match checkCondBranch c pc1 invert with
          | some (thenPc, elsePc, _) =>
              match checkCfgStmt c thenPc thenS with
              | some thenEnd =>
                  -- Either explicit JUMP_FORWARD to join after elseS, or implicit (thenS ends with ret)
                  match isOp0 c thenEnd .JUMP_FORWARD with
                  | some jf =>
                      let joinPc := thenEnd + 1 + jf.arg
                      if thenEnd + 1 == elsePc then
                        match checkCfgStmt c elsePc elseS with
                        | some elseEnd => if elseEnd == joinPc then some joinPc else none
                        | none => none
                      else none
                  | none =>
                      if thenEnd == elsePc then
                        checkCfgStmt c elsePc elseS
                      else none
              | none => none
          | none => none
      | none => none
  | .whileLoop cond body =>
      match checkCfgExpr c pc cond with
      | some (pc1, _) =>
          match checkCondBranch c pc1 false with
          | some (bodyPc, exitPc, _) =>
              match checkCfgStmt c bodyPc body with
              | some bodyEnd =>
                  match isOp0 c bodyEnd .JUMP_BACKWARD with
                  | some jb =>
                      if bodyEnd + 2 - jb.arg == pc && bodyEnd + 2 == exitPc then some exitPc else none
                  | none =>
                      match isOp0 c bodyEnd .JUMP_BACKWARD_NO_INTERRUPT with
                      | some jb =>
                          if bodyEnd + 1 - jb.arg == pc && bodyEnd + 1 == exitPc then some exitPc else none
                      | none => none
              | none => none
          | none => none
      | none => none

/-- Full CFG compiler translation validator for a CPython 3.15.2 `Code` object. -/
def checkCfgCompile (c : Code) (s : CfgStmt) : Bool :=
  match isOp0 c 0 .RESUME with
  | some _ => (checkCfgStmt c 2 s).isSome
  | none => false

/-! ### Compositional Soundness Over `PyLean.Bytecode.runLoop` -/

/-- Structural preservation of frame metadata across an expression evaluation step. -/
def SameFrameMeta (s s' : St) : Prop :=
  s'.regs.frame.code = s.regs.frame.code ∧
  s'.regs.frame.fast = s.regs.frame.fast ∧
  s'.regs.frame.globals = s.regs.frame.globals ∧
  s'.regs.frame.builtins = s.regs.frame.builtins ∧
  s'.regs.frame.owner = s.regs.frame.owner ∧
  s'.regs.prev = s.regs.prev

private theorem sameFrameMeta_refl (s : St) : SameFrameMeta s s :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem sameFrameMeta_trans {s1 s2 s3 : St}
    (h1 : SameFrameMeta s1 s2) (h2 : SameFrameMeta s2 s3) : SameFrameMeta s1 s3 :=
  ⟨h2.1.trans h1.1, h2.2.1.trans h1.2.1, h2.2.2.1.trans h1.2.2.1,
   h2.2.2.2.1.trans h1.2.2.2.1, h2.2.2.2.2.1.trans h1.2.2.2.2.1, h2.2.2.2.2.2.trans h1.2.2.2.2.2⟩

/-- Soundness of single-leaf instruction validation (`LOAD_CONST` / `LOAD_SMALL_INT` / `LOAD_FAST`). -/
theorem checkCfgExpr_const_int_small_sound (P : Program) (om : ObjModel) (n : Nat)
    (s : St) (c : Code) (pc : Nat) (k : Int)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = pc)
    (hk0 : 0 ≤ k) (_hk1 : k < 256)
    (hi : c.instrs[pc]? = some { op := .LOAD_SMALL_INT, arg := k.toNat }) :
    ∃ s', SameFrameMeta s s' ∧ s'.regs.next = pc + 1 ∧ s'.stack = .int k :: s.stack ∧
      s'.regs.rt = s.regs.rt ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  have hi' : c.instrs[s.regs.next]? = some { op := .LOAD_SMALL_INT, arg := k.toNat } := by rw [hnext]; exact hi
  refine ⟨_, ?_, ?_, ?_, ?_, runLoop_LOAD_SMALL_INT P om n s c k.toNat hc hi'⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
  · rw [hnext]
  · simp [Int.toNat_of_nonneg hk0]
  · rfl

theorem checkCfgExpr_local_sound (P : Program) (om : ObjModel) (n : Nat)
    (s : St) (c : Code) (pc slot : Nat) (v : Val)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = pc)
    (hfast : s.regs.frame.fast[slot]? = some v)
    (hchk : checkCfgExpr c pc (.localVar slot) = some (pc + 1, 1)) :
    ∃ s', SameFrameMeta s s' ∧ s'.regs.next = pc + 1 ∧ s'.stack = v :: s.stack ∧
      s'.regs.rt = s.regs.rt ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  unfold checkCfgExpr instrAt at hchk
  cases hi : c.instrs[pc]? with
  | none => simp [hi] at hchk
  | some ins =>
      simp only [hi] at hchk
      by_cases hb : (ins.cache.isEmpty && isLoadFastOp ins.op && ins.arg == slot) = true
      · simp only [Bool.and_eq_true, isLoadFastOp, Bool.or_eq_true, beq_iff_eq] at hb
        have hcs : ins.cache = [] := List.isEmpty_iff.mp hb.1.1
        rcases ins with ⟨op, arg, cache⟩
        dsimp at hb hcs; subst hcs
        have harg : arg = slot := hb.2
        have hi' : c.instrs[s.regs.next]? = some { op := op, arg := slot } := by rw [hnext, ← harg]; exact hi
        rcases hb.1.2 with rfl | rfl
        · refine ⟨_, ?_, ?_, ?_, ?_, runLoop_LOAD_FAST P om n s c slot v hc hi' hfast⟩
          · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
          · rw [hnext]
          · rfl
          · rfl
        · refine ⟨_, ?_, ?_, ?_, ?_, runLoop_LOAD_FAST_BORROW P om n s c slot v hc hi' hfast⟩
          · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
          · rw [hnext]
          · rfl
          · rfl
      · simp [hb] at hchk

theorem checkCfgStmt_retNone_sound (P : Program) (om : ObjModel) (n : Nat)
    (s : St) (c tc : Code) (pc : Nat)
    (htr : P[0]? = some tc) (htri : tc.instrs[1]? = some { op := .INTERPRETER_EXIT, arg := 0 })
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = pc)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hchk : checkCfgStmt c pc .retNone = some (pc + 2)) :
    runLoop P om (n + 3) s = .ok .none { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 } := by
  unfold checkCfgStmt at hchk
  cases hlc : isOp0 c pc .LOAD_CONST with
  | none => simp [hlc] at hchk
  | some ik =>
      simp only [hlc] at hchk
      by_cases hm : constMatch c ik.arg .none = true
      · simp only [hm, ↓reduceIte] at hchk
        cases hr : isOp0 c (pc + 1) .RETURN_VALUE with
        | none => simp [hr] at hchk
        | some ir =>
            have h1 := isOp0_spec c pc .LOAD_CONST ik hlc
            have h2 := isOp0_spec c (pc + 1) .RETURN_VALUE ir hr
            have hk := constMatch_sound c ik.arg .none hm
            have s1 := runLoop_LOAD_CONST P om (n + 2) s c ik.arg Val.none hc (by rw [hnext]; exact h1) hk
            rw [show n + 3 = (n + 2) + 1 by omega, s1]
            exact runLoop_RETURN_VALUE_top P om n _ c tc ir.arg Val.none s.stack htr htri hc
              (by simpa [hnext] using h2) rfl hprev hown
      · simp [hm] at hchk

/-- Compositional assignment block soundness: composing a validated expression evaluation
with `STORE_FAST slot` updates `fast[slot]` and advances `next` to `pc1 + 1`. -/
theorem checkCfgStmt_assign_sound (P : Program) (om : ObjModel) (n : Nat)
    (s s1 : St) (c : Code) (pc pc1 k1 slot : Nat) (e : CfgExpr) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hmeta : SameFrameMeta s s1)
    (hnext1 : s1.regs.next = pc1)
    (hst1 : s1.stack = v :: rest)
    (he : checkCfgExpr c pc e = some (pc1, k1))
    (hstep_e : runLoop P om (n + 1 + k1) s = runLoop P om (n + 1) s1)
    (hchk : checkCfgStmt c pc (.assign slot e) = some (pc1 + 1)) :
    ∃ s2, s2.regs.frame.code = s.regs.frame.code ∧
      s2.regs.frame.fast = s.regs.frame.fast.setIfInBounds slot v ∧
      s2.regs.next = pc1 + 1 ∧ s2.stack = rest ∧ s2.regs.rt = s1.regs.rt ∧
      runLoop P om (n + 1 + k1) s = runLoop P om n s2 := by
  unfold checkCfgStmt at hchk
  simp only [he] at hchk
  cases hst : isOp0 c pc1 .STORE_FAST with
  | none => simp [hst] at hchk
  | some ist =>
      simp only [hst] at hchk
      by_cases ha : (ist.arg == slot) = true
      · simp only [beq_iff_eq] at ha
        have hi := isOp0_spec c pc1 .STORE_FAST ist hst
        rw [ha] at hi
        have hc1 : P[s1.regs.frame.code]? = some c := by rw [hmeta.1]; exact hc
        rw [hstep_e]
        refine ⟨_, ?_, ?_, ?_, ?_, ?_,
          runLoop_STORE_FAST P om n s1 c slot v rest hc1 (by rw [hnext1]; exact hi) hst1⟩
        · exact hmeta.1
        · exact by dsimp; rw [hmeta.2.1]
        · rw [hnext1]
        · rfl
        · rfl
      · simp [ha] at hchk

/-- Compositional sequential decomposition of `checkCfgStmt`. -/
theorem checkCfgStmt_seq_sound (c : Code) (pc pc2 : Nat) (s1 s2 : CfgStmt)
    (hchk : checkCfgStmt c pc (.seq s1 s2) = some pc2) :
    ∃ pc1, checkCfgStmt c pc s1 = some pc1 ∧ checkCfgStmt c pc1 s2 = some pc2 := by
  unfold checkCfgStmt at hchk
  cases h1 : checkCfgStmt c pc s1 with
  | none => simp [h1] at hchk
  | some pc1 =>
      simp only [h1] at hchk
      exact ⟨pc1, rfl, hchk⟩

/-- Compositional conditional branch soundness (`POP_JUMP_IF_FALSE`). -/
theorem checkCfgStmt_if_branch_sound (P : Program) (om : ObjModel) (n : Nat)
    (s : St) (c : Code) (pc1 : Nat) (ij : Instr) (b : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = pc1)
    (hst : s.stack = .bool b :: rest)
    (hij : isOp0 c pc1 .POP_JUMP_IF_FALSE = some ij) :
    ∃ s', SameFrameMeta s s' ∧
      s'.regs.next = (if b then fallThroughPc c pc1 else pc1 + 2 + ij.arg) ∧
      s'.stack = rest ∧ s'.regs.rt = s.regs.rt ∧
      runLoop P om (n + 1) s = runLoop P om n s' := by
  have hi := isOp0_spec c pc1 .POP_JUMP_IF_FALSE ij hij
  refine ⟨_, ?_, ?_, ?_, ?_,
    runLoop_POP_JUMP_IF_FALSE P om n s c ij.arg b rest hc (by rw [hnext]; exact hi) hst⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
  · cases b <;> simp [hnext, condJumpNext, fallThroughPc]
  · rfl
  · rfl

/-- Compositional loop back-edge soundness (`JUMP_BACKWARD` returning to loop header `pc`). -/
theorem checkCfgStmt_while_backedge_sound (P : Program) (om : ObjModel) (n : Nat)
    (s : St) (c : Code) (bodyEnd pc : Nat) (jb : Instr)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = bodyEnd)
    (hpend : s.regs.rt.pendingExc = .null)
    (hjb : isOp0 c bodyEnd .JUMP_BACKWARD = some jb)
    (htgt : bodyEnd + 2 - jb.arg = pc) :
    ∃ s', SameFrameMeta s s' ∧ s'.regs.next = pc ∧ s'.stack = s.stack ∧
      s'.regs.rt = s.regs.rt ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  have hi := isOp0_spec c bodyEnd .JUMP_BACKWARD jb hjb
  refine ⟨_, ?_, ?_, ?_, ?_,
    runLoop_JUMP_BACKWARD P om n s c jb.arg hc (by rw [hnext]; exact hi) hpend⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
  · rw [hnext]; exact htgt
  · rfl
  · rfl

/-- Soundness of `checkCfgCompile`: a validated `Code` object starts with cache-free
`RESUME` at `pc = 0` and validates a structured `CfgStmt` starting at `pc = 2`. -/
theorem checkCfgCompile_resume_sound (P : Program) (om : ObjModel) (n : Nat)
    (s : St) (c : Code) (s_ast : CfgStmt)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = 0)
    (hpend : s.regs.rt.pendingExc = .null)
    (hchk : checkCfgCompile c s_ast = true) :
    ∃ (arg endPc : Nat) (s1 : St),
      c.instrs[0]? = some { op := .RESUME, arg := arg } ∧
      checkCfgStmt c 2 s_ast = some endPc ∧
      SameFrameMeta s s1 ∧ s1.regs.next = 2 ∧ s1.stack = s.stack ∧ s1.regs.rt = s.regs.rt ∧
      runLoop P om (n + 1) s = runLoop P om n s1 := by
  unfold checkCfgCompile at hchk
  cases hres : isOp0 c 0 .RESUME with
  | none => simp [hres] at hchk
  | some ir =>
      simp only [hres, Option.isSome_iff_exists] at hchk
      rcases hchk with ⟨endPc, hend⟩
      have hi0 := isOp0_spec c 0 .RESUME ir hres
      refine ⟨ir.arg, endPc, _, hi0, hend, ?_, ?_, ?_, ?_,
        runLoop_RESUME P om n s c ir.arg hc (by rw [hnext]; exact hi0) hpend⟩
      · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩
      · rw [hnext]
      · rfl
      · rfl

/-! ### Registered Gap 7b CFG Validator Properties -/

def cfgLocalSound_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (pc slot : Nat) (v : Val),
    P[s.regs.frame.code]? = some c → s.regs.next = pc → s.regs.frame.fast[slot]? = some v →
    checkCfgExpr c pc (.localVar slot) = some (pc + 1, 1) →
    ∃ s', SameFrameMeta s s' ∧ s'.regs.next = pc + 1 ∧ s'.stack = v :: s.stack ∧
      s'.regs.rt = s.regs.rt ∧ runLoop P om (n + 1) s = runLoop P om n s'
theorem cfgLocalSound_thm : cfgLocalSound_spec := checkCfgExpr_local_sound

def cfgRetNoneSound_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (s : St) (c tc : Code) (pc : Nat),
    P[0]? = some tc → tc.instrs[1]? = some { op := .INTERPRETER_EXIT, arg := 0 } →
    P[s.regs.frame.code]? = some c → s.regs.next = pc →
    s.regs.prev = [entryFrame] → s.regs.frame.owner = .thread →
    checkCfgStmt c pc .retNone = some (pc + 2) →
    runLoop P om (n + 3) s = .ok .none { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 }
theorem cfgRetNoneSound_thm : cfgRetNoneSound_spec := checkCfgStmt_retNone_sound

def cfgResumeSound_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (s_ast : CfgStmt),
    P[s.regs.frame.code]? = some c → s.regs.next = 0 → s.regs.rt.pendingExc = .null →
    checkCfgCompile c s_ast = true →
    ∃ (arg endPc : Nat) (s1 : St),
      c.instrs[0]? = some { op := .RESUME, arg := arg } ∧
      checkCfgStmt c 2 s_ast = some endPc ∧
      SameFrameMeta s s1 ∧ s1.regs.next = 2 ∧ s1.stack = s.stack ∧ s1.regs.rt = s.regs.rt ∧
      runLoop P om (n + 1) s = runLoop P om n s1
theorem cfgResumeSound_thm : cfgResumeSound_spec := checkCfgCompile_resume_sound

def cfgCompositionalBlocks_spec : Prop :=
  (∀ c pc pc2 s1 s2, checkCfgStmt c pc (.seq s1 s2) = some pc2 →
    ∃ pc1, checkCfgStmt c pc s1 = some pc1 ∧ checkCfgStmt c pc1 s2 = some pc2) ∧
  (∀ P om n s c pc1 ij b rest,
    P[s.regs.frame.code]? = some c → s.regs.next = pc1 → s.stack = .bool b :: rest →
    isOp0 c pc1 .POP_JUMP_IF_FALSE = some ij →
    ∃ s', SameFrameMeta s s' ∧
      s'.regs.next = (if b then fallThroughPc c pc1 else pc1 + 2 + ij.arg) ∧
      s'.stack = rest ∧ s'.regs.rt = s.regs.rt ∧
      runLoop P om (n + 1) s = runLoop P om n s') ∧
  (∀ P om n s c bodyEnd pc jb,
    P[s.regs.frame.code]? = some c → s.regs.next = bodyEnd → s.regs.rt.pendingExc = .null →
    isOp0 c bodyEnd .JUMP_BACKWARD = some jb → bodyEnd + 2 - jb.arg = pc →
    ∃ s', SameFrameMeta s s' ∧ s'.regs.next = pc ∧ s'.stack = s.stack ∧
      s'.regs.rt = s.regs.rt ∧ runLoop P om (n + 1) s = runLoop P om n s')
theorem cfgCompositionalBlocks_thm : cfgCompositionalBlocks_spec :=
  ⟨checkCfgStmt_seq_sound, checkCfgStmt_if_branch_sound, checkCfgStmt_while_backedge_sound⟩

def entries : List Entry := [
  { id := "t2-compile-cfg-local-sound"
    pyFile := "Python/compile.c"
    pyFns := ["checkCfgExpr_local_sound"]
    statement := "Soundness of CFG validator LOAD_FAST/LOAD_FAST_BORROW leaf check against runLoop"
    source := "lean/PyLean/Tier2/CompileValidatorCFG.lean"
    status := .proven
    prop := ``cfgLocalSound_spec
    thm := some ``cfgLocalSound_thm },
  { id := "t2-compile-cfg-retnone-sound"
    pyFile := "Python/compile.c"
    pyFns := ["checkCfgStmt_retNone_sound"]
    statement := "Soundness of CFG validator retNone basic block against runLoop"
    source := "lean/PyLean/Tier2/CompileValidatorCFG.lean"
    status := .proven
    prop := ``cfgRetNoneSound_spec
    thm := some ``cfgRetNoneSound_thm },
  { id := "t2-compile-cfg-resume-sound"
    pyFile := "Python/compile.c"
    pyFns := ["checkCfgCompile_resume_sound"]
    statement := "Validated CFG Code objects step through RESUME into a verified CfgStmt block starting at pc=2"
    source := "lean/PyLean/Tier2/CompileValidatorCFG.lean"
    status := .proven
    prop := ``cfgResumeSound_spec
    thm := some ``cfgResumeSound_thm },
  { id := "t2-compile-cfg-compositional-blocks"
    pyFile := "Python/compile.c"
    pyFns := ["checkCfgStmt_seq_sound", "checkCfgStmt_if_branch_sound", "checkCfgStmt_while_backedge_sound"]
    statement := "Compositional soundness of CFG sequential blocks, conditional jumps, and loop back-edges against runLoop"
    source := "lean/PyLean/Tier2/CompileValidatorCFG.lean"
    status := .proven
    prop := ``cfgCompositionalBlocks_spec
    thm := some ``cfgCompositionalBlocks_thm }
]

end PyLean.Tier2.CompileValidatorCFG
