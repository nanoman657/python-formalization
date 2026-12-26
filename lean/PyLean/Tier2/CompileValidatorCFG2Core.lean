import PyLean.Tier2.CompileValidatorCFG2IR

/-!
PyLean.Tier2.CompileValidatorCFG2Core — Decidable, kernel-reducible CFG basic-block
translation validator over CPython 3.15.2 `PyLean.Bytecode.Code` objects.
-/

namespace PyLean.Tier2.CompileValidatorCFG2

open PyLean.Bytecode
open PyLean.Bytecode.WP

/-! ### Fast Cache-Free Instruction Matchers -/

def isOp0 (c : Code) (pc : Nat) (op : Op) : Option Instr :=
  match c.instrs[pc]? with
  | some ins => if ins.cache.isEmpty && ins.op == op then some ins else none
  | none => none

theorem isOp0_spec (c : Code) (pc : Nat) (op : Op) (ins : Instr)
    (h : isOp0 c pc op = some ins) :
    c.instrs[pc]? = some { op := op, arg := ins.arg } := by
  unfold isOp0 at h
  cases hi : c.instrs[pc]? with
  | none => simp [hi] at h
  | some i =>
      simp only [hi] at h
      by_cases hc : (i.cache.isEmpty && i.op == op) = true
      · simp only [hc, ↓reduceIte, Option.some.injEq] at h
        subst h
        simp only [Bool.and_eq_true, beq_iff_eq] at hc
        cases i with
        | mk o a cs =>
            dsimp at hc
            have hcs : cs = [] := List.isEmpty_iff.mp hc.1
            subst hcs
            rw [hc.2]
      · simp [hc] at h

def valNotNull : Val → Bool
  | .null => false
  | _ => true

private theorem pack4_hi_fin : ∀ (a b : Fin 16), ((a.val <<< 4) ||| b.val) >>> 4 = a.val := by decide
private theorem pack4_lo_fin : ∀ (a b : Fin 16), ((a.val <<< 4) ||| b.val) &&& 15 = b.val := by decide

theorem pack4_hi (s1 s2 : Nat) (h1 : s1 < 16) (h2 : s2 < 16) :
    ((s1 <<< 4) ||| s2) >>> 4 = s1 :=
  pack4_hi_fin ⟨s1, h1⟩ ⟨s2, h2⟩

theorem pack4_lo (s1 s2 : Nat) (h1 : s1 < 16) (h2 : s2 < 16) :
    ((s1 <<< 4) ||| s2) &&& 15 = s2 :=
  pack4_lo_fin ⟨s1, h1⟩ ⟨s2, h2⟩

def checkArgEq (c : Code) (pc : Nat) (op : Op) (want stride : Nat) : Option Nat :=
  match isOp0 c pc op with
  | some ins => if ins.arg == want then some (pc + stride) else none
  | none => none

theorem checkArgEq_spec {c : Code} {pc : Nat} {op : Op} {want stride pc' : Nat}
    (h : checkArgEq c pc op want stride = some pc') :
    pc' = pc + stride ∧ c.instrs[pc]? = some { op := op, arg := want } := by
  unfold checkArgEq at h
  cases hi : isOp0 c pc op with
  | none => simp [hi] at h
  | some ins =>
      simp only [hi] at h
      by_cases ha : (ins.arg == want) = true
      · simp only [ha, ↓reduceIte, Option.some.injEq] at h
        refine ⟨h.symm, ?_⟩
        have hsp := isOp0_spec c pc op ins hi
        rw [beq_iff_eq.mp ha] at hsp
        exact hsp
      · simp [ha] at h

def checkAnyArg (c : Code) (pc : Nat) (op : Op) (stride : Nat) : Option Nat :=
  (isOp0 c pc op).map fun _ => pc + stride

theorem checkAnyArg_spec {c : Code} {pc : Nat} {op : Op} {stride pc' : Nat}
    (h : checkAnyArg c pc op stride = some pc') :
    pc' = pc + stride ∧ ∃ arg, c.instrs[pc]? = some { op := op, arg := arg } := by
  unfold checkAnyArg at h
  cases hi : isOp0 c pc op with
  | none => simp [hi] at h
  | some ins =>
      simp only [hi, Option.map_some, Option.some.injEq] at h
      exact ⟨h.symm, ins.arg, isOp0_spec c pc op ins hi⟩

def checkNameArg (c : Code) (pc : Nat) (op : Op) (nameIdx stride : Nat) : Option Nat :=
  match isOp0 c pc op with
  | some ins => if ins.arg == nameIdx && (c.names[nameIdx]?).isSome then some (pc + stride) else none
  | none => none

theorem checkNameArg_spec {c : Code} {pc : Nat} {op : Op} {nameIdx stride pc' : Nat}
    (h : checkNameArg c pc op nameIdx stride = some pc') :
    pc' = pc + stride ∧ c.instrs[pc]? = some { op := op, arg := nameIdx } ∧
      ∃ nm, c.names[nameIdx]? = some nm := by
  unfold checkNameArg at h
  cases hi : isOp0 c pc op with
  | none => simp [hi] at h
  | some ins =>
      simp only [hi] at h
      by_cases ha : (ins.arg == nameIdx && (c.names[nameIdx]?).isSome) = true
      · simp only [ha, ↓reduceIte, Option.some.injEq] at h
        simp only [Bool.and_eq_true, beq_iff_eq, Option.isSome_iff_exists] at ha
        have hsp := isOp0_spec c pc op ins hi
        rw [ha.1] at hsp
        exact ⟨h.symm, hsp, ha.2⟩
      · simp [ha] at h

def checkPack4 (c : Code) (pc : Nat) (op : Op) (s1 s2 : Nat) : Option Nat :=
  match isOp0 c pc op with
  | some ins => if s1 < 16 && s2 < 16 && ins.arg == ((s1 <<< 4) ||| s2) then some (pc + 1) else none
  | none => none

theorem checkPack4_spec {c : Code} {pc : Nat} {op : Op} {s1 s2 pc' : Nat}
    (h : checkPack4 c pc op s1 s2 = some pc') :
    pc' = pc + 1 ∧ ∃ arg, c.instrs[pc]? = some { op := op, arg := arg } ∧
      arg >>> 4 = s1 ∧ arg &&& 15 = s2 := by
  unfold checkPack4 at h
  cases hi : isOp0 c pc op with
  | none => simp [hi] at h
  | some ins =>
      simp only [hi] at h
      by_cases ha : (s1 < 16 && s2 < 16 && ins.arg == ((s1 <<< 4) ||| s2)) = true
      · simp only [ha, ↓reduceIte, Option.some.injEq] at h
        simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ha
        refine ⟨h.symm, ins.arg, isOp0_spec c pc op ins hi, ?_, ?_⟩
        · rw [ha.2]; exact pack4_hi s1 s2 ha.1.1 ha.1.2
        · rw [ha.2]; exact pack4_lo s1 s2 ha.1.1 ha.1.2
      · simp [ha] at h

def checkArgPos (c : Code) (pc : Nat) (op : Op) (want : Nat) : Option Nat :=
  match isOp0 c pc op with
  | some ins => if ins.arg == want && 0 < want then some (pc + 1) else none
  | none => none

theorem checkArgPos_spec {c : Code} {pc : Nat} {op : Op} {want pc' : Nat}
    (h : checkArgPos c pc op want = some pc') :
    pc' = pc + 1 ∧ 0 < want ∧ c.instrs[pc]? = some { op := op, arg := want } := by
  unfold checkArgPos at h
  cases hi : isOp0 c pc op with
  | none => simp [hi] at h
  | some ins =>
      simp only [hi] at h
      by_cases ha : (ins.arg == want && 0 < want) = true
      · simp only [ha, ↓reduceIte, Option.some.injEq] at h
        simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at ha
        have hsp := isOp0_spec c pc op ins hi
        rw [ha.1] at hsp
        exact ⟨h.symm, ha.2, hsp⟩
      · simp [ha] at h

/-- Validate a single `CfgOp2` at `pc`, returning the next instruction PC (`pc + op.stride`). -/
def checkCfgOp2 (c : Code) (pc : Nat) : CfgOp2 → Option Nat
  | .nop => checkAnyArg c pc .NOP 1
  | .notTaken => checkAnyArg c pc .NOT_TAKEN 1
  | .popTop => checkAnyArg c pc .POP_TOP 1
  | .pushNull => checkAnyArg c pc .PUSH_NULL 1
  | .loadBuildClass => checkAnyArg c pc .LOAD_BUILD_CLASS 1
  | .matchMapping => checkAnyArg c pc .MATCH_MAPPING 1
  | .loadConst idx =>
      match isOp0 c pc .LOAD_CONST with
      | some ins =>
          if ins.arg == idx then
            match c.consts[idx]? with
            | some v => if valNotNull v then some (pc + 1) else none
            | none => none
          else none
      | none => none
  | .loadSmallInt n =>
      match isOp0 c pc .LOAD_SMALL_INT with
      | some ins => if ins.arg == n && n < 256 then some (pc + 1) else none
      | none => none
  | .loadCommonConst idx =>
      match isOp0 c pc .LOAD_COMMON_CONSTANT with
      | some ins => if ins.arg == idx && idx < 12 then some (pc + 1) else none
      | none => none
  | .loadLocal slot => checkArgEq c pc .LOAD_FAST slot 1
  | .loadLocalBorrow slot => checkArgEq c pc .LOAD_FAST_BORROW slot 1
  | .loadLocalCheck slot => checkArgEq c pc .LOAD_FAST_CHECK slot 1
  | .loadLocalAndClear slot => checkArgEq c pc .LOAD_FAST_AND_CLEAR slot 1
  | .loadLocal2 s1 s2 => checkPack4 c pc .LOAD_FAST_LOAD_FAST s1 s2
  | .loadLocalBorrow2 s1 s2 => checkPack4 c pc .LOAD_FAST_BORROW_LOAD_FAST_BORROW s1 s2
  | .storeLocal slot => checkArgEq c pc .STORE_FAST slot 1
  | .storeLocalLoadLocal s1 s2 => checkPack4 c pc .STORE_FAST_LOAD_FAST s1 s2
  | .storeLocalStoreLocal s1 s2 => checkPack4 c pc .STORE_FAST_STORE_FAST s1 s2
  | .deleteLocal slot => checkArgEq c pc .DELETE_FAST slot 1
  | .loadGlobal nameIdx p =>
      match isOp0 c pc .LOAD_GLOBAL with
      | some ins =>
          if ins.arg >>> 1 == nameIdx && ins.arg &&& 1 == (if p then 1 else 0) &&
             (c.names[nameIdx]?).isSome then some (pc + 5) else none
      | none => none
  | .storeGlobal nameIdx => checkNameArg c pc .STORE_GLOBAL nameIdx 1
  | .loadAttr nameIdx p =>
      match isOp0 c pc .LOAD_ATTR with
      | some ins =>
          if ins.arg >>> 1 == nameIdx && ins.arg &&& 1 == (if p then 1 else 0) &&
             (c.names[nameIdx]?).isSome then some (pc + 10) else none
      | none => none
  | .storeAttr nameIdx => checkNameArg c pc .STORE_ATTR nameIdx 5
  | .deleteAttr nameIdx => checkNameArg c pc .DELETE_ATTR nameIdx 1
  | .loadSuperAttr nameIdx loadSelf p =>
      match isOp0 c pc .LOAD_SUPER_ATTR with
      | some ins =>
          if ins.arg >>> 2 == nameIdx && (ins.arg &&& 2 != 0) == loadSelf &&
             ins.arg &&& 1 == (if p then 1 else 0) && (c.names[nameIdx]?).isSome then
            some (pc + 2)
          else none
      | none => none
  | .loadDeref slot => checkArgEq c pc .LOAD_DEREF slot 1
  | .storeDeref slot => checkArgEq c pc .STORE_DEREF slot 1
  | .makeCell slot => checkArgEq c pc .MAKE_CELL slot 1
  | .copyFreeVars1 => checkArgEq c pc .COPY_FREE_VARS 1 1
  | .copy depth => checkArgPos c pc .COPY depth
  | .swap depth =>
      match isOp0 c pc .SWAP with
      | some ins => if ins.arg == depth && 2 ≤ depth then some (pc + 1) else none
      | none => none
  | .unaryNeg => checkAnyArg c pc .UNARY_NEGATIVE 1
  | .unaryInvert => checkAnyArg c pc .UNARY_INVERT 1
  | .unaryNot => checkAnyArg c pc .UNARY_NOT 1
  | .toBool => checkAnyArg c pc .TO_BOOL 4
  | .binOp nbArg => checkArgEq c pc .BINARY_OP nbArg 6
  | .cmpOp idx =>
      match isOp0 c pc .COMPARE_OP with
      | some ins => if idx < 6 && ins.arg >>> 5 == idx then some (pc + 2) else none
      | none => none
  | .isOp inv => checkArgEq c pc .IS_OP (if inv then 1 else 0) 1
  | .containsOp inv => checkArgEq c pc .CONTAINS_OP (if inv then 1 else 0) 2
  | .storeSubscr => checkAnyArg c pc .STORE_SUBSCR 2
  | .deleteSubscr => checkAnyArg c pc .DELETE_SUBSCR 1
  | .binarySlice => checkAnyArg c pc .BINARY_SLICE 1
  | .storeSlice => checkAnyArg c pc .STORE_SLICE 1
  | .buildTuple n => checkArgEq c pc .BUILD_TUPLE n 1
  | .buildList n => checkArgEq c pc .BUILD_LIST n 1
  | .buildSet n => checkArgEq c pc .BUILD_SET n 1
  | .buildMap n => checkArgEq c pc .BUILD_MAP n 1
  | .buildString n => checkArgEq c pc .BUILD_STRING n 1
  | .buildSlice argc =>
      match isOp0 c pc .BUILD_SLICE with
      | some ins => if ins.arg == argc && (argc == 2 || argc == 3) then some (pc + 1) else none
      | none => none
  | .unpackSeq n => checkArgEq c pc .UNPACK_SEQUENCE n 2
  | .listAppend i => checkArgPos c pc .LIST_APPEND i
  | .listExtend i => checkArgPos c pc .LIST_EXTEND i
  | .setAdd i => checkArgPos c pc .SET_ADD i
  | .setUpdate i => checkArgPos c pc .SET_UPDATE i
  | .mapAdd i => checkArgPos c pc .MAP_ADD i
  | .dictUpdate i => checkArgPos c pc .DICT_UPDATE i
  | .dictMerge i => checkArgPos c pc .DICT_MERGE i
  | .convertValue mode =>
      match isOp0 c pc .CONVERT_VALUE with
      | some ins => if ins.arg == mode && (mode == 1 || mode == 2 || mode == 3) then some (pc + 1) else none
      | none => none
  | .formatSimple => checkAnyArg c pc .FORMAT_SIMPLE 1
  | .formatWithSpec => checkAnyArg c pc .FORMAT_WITH_SPEC 1
  | .call argc => checkArgEq c pc .CALL argc 4
  | .callKw argc => checkArgEq c pc .CALL_KW argc 4
  | .callFunctionEx flags => checkArgEq c pc .CALL_FUNCTION_EX flags 2
  | .callIntrinsic1 id => checkArgEq c pc .CALL_INTRINSIC_1 id 1
  | .callIntrinsic2 id => checkArgEq c pc .CALL_INTRINSIC_2 id 1
  | .importName nameIdx =>
      match isOp0 c pc .IMPORT_NAME with
      | some ins =>
          if ins.arg >>> 2 == nameIdx && ((ins.arg &&& 2) == 0) == false &&
             (c.names[nameIdx]?).isSome then some (pc + 1) else none
      | none => none
  | .importFrom nameIdx => checkNameArg c pc .IMPORT_FROM nameIdx 1
  | .getIter => checkAnyArg c pc .GET_ITER 2
  | .endFor => checkAnyArg c pc .END_FOR 1
  | .popIter => checkAnyArg c pc .POP_ITER 1

def checkCfgOps2 (c : Code) (pc : Nat) : List CfgOp2 → Option Nat
  | [] => some pc
  | op :: rest =>
      match checkCfgOp2 c pc op with
      | some pc1 => checkCfgOps2 c pc1 rest
      | none => none

/-- Validate a CFG block terminator at `pc`, ensuring exact target PC calculation. -/
def checkCfgTerm2 (c : Code) (pc : Nat) : CfgTerm2 → Option Unit
  | .fallthrough tgt => if pc == tgt then some () else none
  | .retVal => (isOp0 c pc .RETURN_VALUE).map fun _ => ()
  | .raiseVarargs argc =>
      match isOp0 c pc .RAISE_VARARGS with
      | some ins => if ins.arg == argc && argc < 3 then some () else none
      | none => none
  | .jumpForward tgt =>
      match isOp0 c pc .JUMP_FORWARD with
      | some ins => if pc + 1 + ins.arg == tgt then some () else none
      | none => none
  | .jumpBackward tgt false =>
      match isOp0 c pc .JUMP_BACKWARD with
      | some ins => if ins.arg ≤ pc + 2 && pc + 2 - ins.arg == tgt then some () else none
      | none => none
  | .jumpBackward tgt true =>
      match isOp0 c pc .JUMP_BACKWARD_NO_INTERRUPT with
      | some ins => if ins.arg ≤ pc + 1 && pc + 1 - ins.arg == tgt then some () else none
      | none => none
  | .popJumpIf kind thenTgt elseTgt =>
      match isOp0 c pc kind.toOp with
      | some ins =>
          if condJumpNext c pc ins.arg false == thenTgt &&
             condJumpNext c pc ins.arg true == elseTgt then some ()
          else none
      | none => none
  | .forIter bodyTgt exitTgt =>
      match isOp0 c pc .FOR_ITER with
      | some ins =>
          if pc + 2 == bodyTgt && pc + 2 + (ins.arg + 1) == exitTgt then some () else none
      | none => none

def checkStackOps (d : Nat) : List CfgOp2 → Option Nat
  | [] => some d
  | op :: rest =>
      let (pops, pushes) := op.stackEffect
      if pops ≤ d then checkStackOps (d - pops + pushes) rest else none

def lookupDepth (table : List (Nat × Nat)) (pc : Nat) : Option Nat :=
  match table with
  | [] => none
  | hd :: rest => if hd.1 == pc then some hd.2 else lookupDepth rest pc

theorem lookupDepth_mem {table : List (Nat × Nat)} {pc d : Nat}
    (h : lookupDepth table pc = some d) : (pc, d) ∈ table := by
  induction table with
  | nil => simp [lookupDepth] at h
  | cons hd tl ih =>
      cases hd with
      | mk p dp =>
          unfold lookupDepth at h
          by_cases he : (p == pc) = true
          · simp only [he, ↓reduceIte, Option.some.injEq] at h
            rw [beq_iff_eq.mp he, h]
            exact List.Mem.head _
          · simp only [he, Bool.false_eq_true, ↓reduceIte] at h
            exact List.Mem.tail _ (ih h)

def checkEdgeDepth (table : List (Nat × Nat)) (tgt want : Nat) : Bool :=
  match lookupDepth table tgt with
  | some d => d == want
  | none => false

theorem checkEdgeDepth_sound {table : List (Nat × Nat)} {tgt want : Nat}
    (h : checkEdgeDepth table tgt want = true) : (tgt, want) ∈ table := by
  unfold checkEdgeDepth at h
  cases hl : lookupDepth table tgt with
  | none => simp [hl] at h
  | some d =>
      simp only [hl, beq_iff_eq] at h
      subst h
      exact lookupDepth_mem hl

def checkTermEdges (table : List (Nat × Nat)) (d : Nat) : CfgTerm2 → Bool
  | .fallthrough t | .jumpForward t | .jumpBackward t _ => checkEdgeDepth table t d
  | .retVal => 1 ≤ d
  | .raiseVarargs argc => argc ≤ d
  | .popJumpIf _ t1 t2 => 1 ≤ d && checkEdgeDepth table t1 (d - 1) && checkEdgeDepth table t2 (d - 1)
  | .forIter t1 t2 => 2 ≤ d && checkEdgeDepth table t1 (d + 1) && checkEdgeDepth table t2 d

def blockDepthTable (blocks : List CfgBlock2) : List (Nat × Nat) :=
  blocks.map fun b => (b.entryPc, b.entryDepth)

def checkCfgBlock2 (c : Code) (table : List (Nat × Nat)) (b : CfgBlock2) : Bool :=
  match checkCfgOps2 c b.entryPc b.ops, checkStackOps b.entryDepth b.ops with
  | some endPc, some endD =>
      match checkCfgTerm2 c endPc b.term with
      | some () => checkTermEdges table endD b.term
      | none => false
  | _, _ => false

/-- Validate a complete closed CFG program against a CPython 3.15.2 `Code` object. -/
def checkCfgCompile2 (c : Code) (prog : CfgProg2) : Bool :=
  let table := blockDepthTable prog.blocks
  match isOp0 c 0 .RESUME with
  | some _ => checkEdgeDepth table 2 0 && prog.blocks.all (checkCfgBlock2 c table)
  | none => false

end PyLean.Tier2.CompileValidatorCFG2
