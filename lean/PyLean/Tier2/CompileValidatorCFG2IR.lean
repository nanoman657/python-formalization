import PyLean.Bytecode.WPExt2

/-!
PyLean.Tier2.CompileValidatorCFG2IR — Abstract 82-opcode CFG basic-block IR
(`CondKind2`, `CfgOp2`, `CfgTerm2`, `CfgBlock2`, `CfgProg2`) with exact CPython 3.15.2
code-unit strides and static stack effects.
-/

namespace PyLean.Tier2.CompileValidatorCFG2

open PyLean.Bytecode

/-- Conditional jump opcode selector in `CfgTerm2`. -/
inductive CondKind2 where
  | ifFalse
  | ifTrue
  | ifNone
  | ifNotNone
  deriving Repr, DecidableEq, Inhabited

def CondKind2.toOp : CondKind2 → Op
  | .ifFalse => .POP_JUMP_IF_FALSE
  | .ifTrue => .POP_JUMP_IF_TRUE
  | .ifNone => .POP_JUMP_IF_NONE
  | .ifNotNone => .POP_JUMP_IF_NOT_NONE

/-- Straight-line semantic CFG IR instructions (no inline cache slots, decoded operands). -/
inductive CfgOp2 where
  -- Group 1 (35 ops): control hints, loads, stores, deletes, cells, stack, unary/toBool
  | nop
  | notTaken
  | popTop
  | pushNull
  | loadBuildClass
  | matchMapping
  | loadConst (idx : Nat)
  | loadSmallInt (n : Nat)
  | loadCommonConst (idx : Nat)
  | loadLocal (slot : Nat)
  | loadLocalBorrow (slot : Nat)
  | loadLocalCheck (slot : Nat)
  | loadLocalAndClear (slot : Nat)
  | loadLocal2 (s1 s2 : Nat)
  | loadLocalBorrow2 (s1 s2 : Nat)
  | storeLocal (slot : Nat)
  | storeLocalLoadLocal (s1 s2 : Nat)
  | storeLocalStoreLocal (s1 s2 : Nat)
  | deleteLocal (slot : Nat)
  | loadGlobal (nameIdx : Nat) (pushNull : Bool)
  | storeGlobal (nameIdx : Nat)
  | loadAttr (nameIdx : Nat) (pushMethod : Bool)
  | storeAttr (nameIdx : Nat)
  | deleteAttr (nameIdx : Nat)
  | loadSuperAttr (nameIdx : Nat) (loadSelf : Bool) (pushNull : Bool)
  | loadDeref (slot : Nat)
  | storeDeref (slot : Nat)
  | makeCell (slot : Nat)
  | copyFreeVars1
  | copy (depth : Nat)
  | swap (depth : Nat)
  | unaryNeg
  | unaryInvert
  | unaryNot
  | toBool
  -- Group 2 (35 ops): binary/cmp/subscr/slice, builders, comprehensions, format, calls, imports, iters
  | binOp (nbArg : Nat)
  | cmpOp (idx : Nat)
  | isOp (invert : Bool)
  | containsOp (invert : Bool)
  | storeSubscr
  | deleteSubscr
  | binarySlice
  | storeSlice
  | buildTuple (count : Nat)
  | buildList (count : Nat)
  | buildSet (count : Nat)
  | buildMap (count : Nat)
  | buildString (count : Nat)
  | buildSlice (argc : Nat)
  | unpackSeq (count : Nat)
  | listAppend (idx : Nat)
  | listExtend (idx : Nat)
  | setAdd (idx : Nat)
  | setUpdate (idx : Nat)
  | mapAdd (idx : Nat)
  | dictUpdate (idx : Nat)
  | dictMerge (idx : Nat)
  | convertValue (mode : Nat)
  | formatSimple
  | formatWithSpec
  | call (argc : Nat)
  | callKw (argc : Nat)
  | callFunctionEx (flags : Nat)
  | callIntrinsic1 (id : Nat)
  | callIntrinsic2 (id : Nat)
  | importName (nameIdx : Nat)
  | importFrom (nameIdx : Nat)
  | getIter
  | endFor
  | popIter
  deriving Repr, DecidableEq, Inhabited

/-- Partition predicate splitting `CfgOp2` across `Sound1` and `Sound2`. -/
def CfgOp2.isGroup1 : CfgOp2 → Bool
  | .nop | .notTaken | .popTop | .pushNull | .loadBuildClass | .matchMapping
  | .loadConst _ | .loadSmallInt _ | .loadCommonConst _
  | .loadLocal _ | .loadLocalBorrow _ | .loadLocalCheck _ | .loadLocalAndClear _
  | .loadLocal2 _ _ | .loadLocalBorrow2 _ _
  | .storeLocal _ | .storeLocalLoadLocal _ _ | .storeLocalStoreLocal _ _ | .deleteLocal _
  | .loadGlobal _ _ | .storeGlobal _ | .loadAttr _ _ | .storeAttr _ | .deleteAttr _
  | .loadSuperAttr _ _ _ | .loadDeref _ | .storeDeref _ | .makeCell _ | .copyFreeVars1
  | .copy _ | .swap _ | .unaryNeg | .unaryInvert | .unaryNot | .toBool => true
  | _ => false

/-- Exact CPython 3.15.2 code-unit stride (`1 + inline cache slots`). -/
def CfgOp2.stride : CfgOp2 → Nat
  | .loadAttr _ _ => 10
  | .binOp _ => 6
  | .loadGlobal _ _ | .storeAttr _ => 5
  | .toBool | .call _ | .callKw _ => 4
  | .loadSuperAttr _ _ _ | .cmpOp _ | .containsOp _ | .storeSubscr
  | .unpackSeq _ | .callFunctionEx _ | .getIter => 2
  | _ => 1

/-- Static stack requirement and push count `(pops, pushes)` for each `CfgOp2`. -/
def CfgOp2.stackEffect : CfgOp2 → Nat × Nat
  | .nop | .notTaken | .deleteLocal _ | .makeCell _ | .copyFreeVars1 => (0, 0)
  | .pushNull | .loadBuildClass | .loadConst _ | .loadSmallInt _ | .loadCommonConst _
  | .loadLocal _ | .loadLocalBorrow _ | .loadLocalCheck _ | .loadLocalAndClear _
  | .loadDeref _ => (0, 1)
  | .loadLocal2 _ _ | .loadLocalBorrow2 _ _ => (0, 2)
  | .popTop | .storeLocal _ | .storeGlobal _ | .deleteAttr _ | .storeDeref _ | .endFor => (1, 0)
  | .storeLocalStoreLocal _ _ | .storeAttr _ | .deleteSubscr | .popIter => (2, 0)
  | .storeSubscr => (3, 0)
  | .storeSlice => (4, 0)
  | .storeLocalLoadLocal _ _ | .unaryNeg | .unaryInvert | .unaryNot | .toBool
  | .convertValue _ | .formatSimple | .callIntrinsic1 _ => (1, 1)
  | .matchMapping | .importFrom _ | .getIter => (1, 2)
  | .binOp _ | .cmpOp _ | .isOp _ | .containsOp _ | .formatWithSpec
  | .callIntrinsic2 _ | .importName _ => (2, 1)
  | .binarySlice => (3, 1)
  | .loadGlobal _ p => (0, if p then 2 else 1)
  | .loadAttr _ p => (1, if p then 2 else 1)
  | .loadSuperAttr _ _ p => (3, if p then 2 else 1)
  | .copy d => (d, d + 1)
  | .swap d => (d, d)
  | .buildTuple n | .buildList n | .buildSet n | .buildString n | .buildSlice n => (n, 1)
  | .buildMap n => (n * 2, 1)
  | .unpackSeq n => (1, n)
  | .listAppend i | .listExtend i | .setAdd i | .setUpdate i | .dictUpdate i => (i + 1, i)
  | .mapAdd i => (i + 2, i)
  | .dictMerge i => (i + 4, i + 3)
  | .call argc => (argc + 2, 1)
  | .callKw argc => (argc + 3, 1)
  | .callFunctionEx _ => (4, 1)

/-- Structured CFG basic-block terminators with resolved target block entry PCs. -/
inductive CfgTerm2 where
  | fallthrough (target : Nat)
  | retVal
  | raiseVarargs (argc : Nat)
  | jumpForward (target : Nat)
  | jumpBackward (target : Nat) (noInterrupt : Bool)
  | popJumpIf (kind : CondKind2) (thenTarget elseTarget : Nat)
  | forIter (bodyTarget exitTarget : Nat)
  deriving Repr, DecidableEq, Inhabited

def CfgTerm2.targets : CfgTerm2 → List Nat
  | .fallthrough t | .jumpForward t | .jumpBackward t _ => [t]
  | .retVal | .raiseVarargs _ => []
  | .popJumpIf _ t1 t2 | .forIter t1 t2 => [t1, t2]

/-- A single validated CFG basic block with its static stack entry depth. -/
structure CfgBlock2 where
  entryPc : Nat
  entryDepth : Nat
  ops : List CfgOp2
  term : CfgTerm2
  deriving Repr, Inhabited

/-- A closed CFG program entry rooted at `pc = 2` (after `RESUME` at `pc = 0`). -/
structure CfgProg2 where
  blocks : List CfgBlock2
  deriving Repr, Inhabited

end PyLean.Tier2.CompileValidatorCFG2
