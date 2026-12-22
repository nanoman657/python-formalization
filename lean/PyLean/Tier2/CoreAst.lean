import PyLean.Registry
import PyLean.PyGrammar.Ast
import PyLean.Bytecode.WP

/-!
PyLean.Tier2.CoreAst — Gap 7 Part A (Minimal Core Python AST & Desugarer).

Defines a compact 22-constructor `CoreExpr`/`CoreStmt` IR aligned directly with
`PyLean.Bytecode.ObjModel`, `Val`, `Rt`, and `Array Val` fast locals, plus a
total desugarer from `PyLean.PyGrammar.Ast`.
-/

namespace PyLean.Tier2.CoreAst

open PyLean.Registry
open PyLean.PyGrammar
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

inductive CoreUnOp where
  | neg | not | invert
  deriving Repr, DecidableEq, Inhabited

inductive CoreBinOp where
  | add | band | floordiv | lshift | mul | mod | bor | rshift | sub | bxor
  deriving Repr, DecidableEq, Inhabited

def CoreBinOp.toNBArg : CoreBinOp → Nat
  | .add => 0
  | .band => 1
  | .floordiv => 2
  | .lshift => 3
  | .mul => 5
  | .mod => 6
  | .bor => 7
  | .rshift => 9
  | .sub => 10
  | .bxor => 12

inductive CoreCmpOp where
  | lt | le | eq | ne | gt | ge
  deriving Repr, DecidableEq, Inhabited

def CoreCmpOp.toIdx : CoreCmpOp → Nat
  | .lt => 0
  | .le => 1
  | .eq => 2
  | .ne => 3
  | .gt => 4
  | .ge => 5

inductive CoreConst where
  | none
  | bool (b : Bool)
  | int (n : Int)
  | str (s : String)
  deriving Repr, DecidableEq, Inhabited

def CoreConst.toVal : CoreConst → Val
  | .none => .none
  | .bool b => .bool b
  | .int n => .int n
  | .str s => .str s

/-- 13-constructor core Python expression IR. -/
inductive CoreExpr where
  | const (v : CoreConst)
  | localVar (slot : Nat) (name : String)
  | unaryOp (op : CoreUnOp) (operand : CoreExpr)
  | binOp (op : CoreBinOp) (lhs rhs : CoreExpr)
  | cmpOp (op : CoreCmpOp) (lhs rhs : CoreExpr)
  | boolAnd (lhs rhs : CoreExpr)
  | boolOr (lhs rhs : CoreExpr)
  | ifExp (test body orelse : CoreExpr)
  | tuple (elts : List CoreExpr)
  | list (elts : List CoreExpr)
  | subscr (val idx : CoreExpr)
  | attr (val : CoreExpr) (name : String)
  | call (fn : CoreExpr) (args : List CoreExpr)
  deriving Repr, Inhabited

/-- 9-constructor core Python statement IR (total: 22 Core IR constructors). -/
inductive CoreStmt where
  | pass
  | seq (a b : CoreStmt)
  | assign (slot : Nat) (name : String) (val : CoreExpr)
  | augAssign (slot : Nat) (name : String) (op : CoreBinOp) (val : CoreExpr)
  | expr (e : CoreExpr)
  | ifElse (test : CoreExpr) (body orelse : CoreStmt)
  | whileLoop (fuel : Nat) (test : CoreExpr) (body : CoreStmt)
  | ret (e : CoreExpr)
  | retConst (v : CoreConst)
  deriving Repr, Inhabited

/-! ### Desugarer from `PyLean.PyGrammar.Ast` -/

private def cpsToString (cps : List Nat) : Option String :=
  let rec go : List Nat → Option (List Char)
    | [] => some []
    | n :: rest =>
        if h : n < 128 then
          (go rest).map (Char.ofNat n :: ·)
        else
          none
  (go cps).map String.ofList

private def lookupSlot (names : List String) (target : String) : Option Nat :=
  let rec go (i : Nat) : List String → Option Nat
    | [] => none
    | n :: rest => if n == target then some i else go (i + 1) rest
  go 0 names

private def desugarUnOp : Ast → Option CoreUnOp
  | .node .USub _ _ => some .neg
  | .node .Not _ _ => some .not
  | .node .Invert _ _ => some .invert
  | _ => none

private def desugarBinOp : Ast → Option CoreBinOp
  | .node .Add _ _ => some .add
  | .node .BitAnd _ _ => some .band
  | .node .FloorDiv _ _ => some .floordiv
  | .node .LShift _ _ => some .lshift
  | .node .Mult _ _ => some .mul
  | .node .Mod _ _ => some .mod
  | .node .BitOr _ _ => some .bor
  | .node .RShift _ _ => some .rshift
  | .node .Sub _ _ => some .sub
  | .node .BitXor _ _ => some .bxor
  | _ => none

private def desugarCmpOp : Ast → Option CoreCmpOp
  | .node .Lt _ _ => some .lt
  | .node .LtE _ _ => some .le
  | .node .Eq _ _ => some .eq
  | .node .NotEq _ _ => some .ne
  | .node .Gt _ _ => some .gt
  | .node .GtE _ _ => some .ge
  | _ => none

private def desugarConst : PyConst → Option CoreConst
  | .none => some .none
  | .true_ => some (.bool true)
  | .false_ => some (.bool false)
  | .int v => some (.int v)
  | .str cps => (cpsToString cps).map .str
  | _ => none

mutual
/-- Desugar a `PyGrammar.Ast` expression node using exact `AstGen.lean` field order. -/
def desugarExpr (locals : List String) : Ast → Option CoreExpr
  | .node .Constant [.const v, _] _ => (desugarConst v).map .const
  | .node .Name [.ident cps, _] _ => do
      let s ← cpsToString cps
      let slot ← lookupSlot locals s
      pure (.localVar slot s)
  | .node .UnaryOp [op, operand] _ => do
      let uop ← desugarUnOp op
      let e ← desugarExpr locals operand
      pure (.unaryOp uop e)
  | .node .BinOp [l, op, r] _ => do
      let bop ← desugarBinOp op
      let le ← desugarExpr locals l
      let re ← desugarExpr locals r
      pure (.binOp bop le re)
  | .node .Compare [l, .seq [op], .seq [r]] _ => do
      let cop ← desugarCmpOp op
      let le ← desugarExpr locals l
      let re ← desugarExpr locals r
      pure (.cmpOp cop le re)
  | .node .BoolOp [.node .And _ _, .seq [l, r]] _ => do
      let le ← desugarExpr locals l
      let re ← desugarExpr locals r
      pure (.boolAnd le re)
  | .node .BoolOp [.node .Or _ _, .seq [l, r]] _ => do
      let le ← desugarExpr locals l
      let re ← desugarExpr locals r
      pure (.boolOr le re)
  | .node .IfExp [t, b, e] _ => do
      let te ← desugarExpr locals t
      let be ← desugarExpr locals b
      let ee ← desugarExpr locals e
      pure (.ifExp te be ee)
  | _ => none

/-- Desugar a `PyGrammar.Ast` statement node using exact `AstGen.lean` field order. -/
def desugarStmt (locals : List String) : Ast → Option CoreStmt
  | .node .Pass [] _ => some .pass
  | .node .Return [.null] _ => some (.retConst .none)
  | .node .Return [.node .Constant [.const v, _] _] _ => (desugarConst v).map .retConst
  | .node .Return [e] _ => (desugarExpr locals e).map .ret
  | .node .Expr [e] _ => (desugarExpr locals e).map .expr
  | .node .Assign [.seq [.node .Name [.ident cps, _] _], e, _] _ => do
      let s ← cpsToString cps
      let slot ← lookupSlot locals s
      let ve ← desugarExpr locals e
      pure (.assign slot s ve)
  | .node .AugAssign [.node .Name [.ident cps, _] _, op, e] _ => do
      let s ← cpsToString cps
      let slot ← lookupSlot locals s
      let bop ← desugarBinOp op
      let ve ← desugarExpr locals e
      pure (.augAssign slot s bop ve)
  | .node .If [t, .seq b, .seq o] _ => do
      let te ← desugarExpr locals t
      let bs ← desugarStmtList locals b
      let os ← desugarStmtList locals o
      pure (.ifElse te bs os)
  | _ => none

def desugarStmtList (locals : List String) : List Ast → Option CoreStmt
  | [] => some .pass
  | [s] => desugarStmt locals s
  | s :: rest => do
      let a ← desugarStmt locals s
      let b ← desugarStmtList locals rest
      pure (.seq a b)
end

/-! ### Direct Semantics over `PyLean.Bytecode.ObjModel` & `Rt` -/

/-- Pure expression evaluator aligned directly with `PyLean.Bytecode.WP`. -/
def evalCoreExpr (om : ObjModel) (ctx : Ctx) (fast : Array Val) : CoreExpr → Rt → Option (Val × Rt)
  | .const k, rt => some (k.toVal, rt)
  | .localVar slot _, rt => fast[slot]?.map (·, rt)
  | .unaryOp .neg e, rt =>
      match evalCoreExpr om ctx fast e rt with
      | some (v, rt1) =>
          match om.negative ctx v rt1 with
          | .ok res rt2 => some (res, rt2)
          | _ => none
      | none => none
  | .unaryOp .invert e, rt =>
      match evalCoreExpr om ctx fast e rt with
      | some (v, rt1) =>
          match om.invert ctx v rt1 with
          | .ok res rt2 => some (res, rt2)
          | _ => none
      | none => none
  | .unaryOp .not e, rt =>
      match evalCoreExpr om ctx fast e rt with
      | some (v, rt1) =>
          match om.isTrue ctx v rt1 with
          | .ok b rt2 => some (.bool (!b), rt2)
          | _ => none
      | none => none
  | .binOp op l r, rt =>
      match evalCoreExpr om ctx fast l rt with
      | some (lv, rt1) =>
          match evalCoreExpr om ctx fast r rt1 with
          | some (rv, rt2) =>
              match om.binaryOp ctx op.toNBArg lv rv rt2 with
              | .ok res rt3 => some (res, rt3)
              | _ => none
          | none => none
      | none => none
  | .cmpOp op l r, rt =>
      match evalCoreExpr om ctx fast l rt with
      | some (lv, rt1) =>
          match evalCoreExpr om ctx fast r rt1 with
          | some (rv, rt2) =>
              match evalCompareOp om ctx (op.toIdx <<< 5) lv rv rt2 with
              | .ok res rt3 => some (res, rt3)
              | _ => none
          | none => none
      | none => none
  | .boolAnd l r, rt =>
      match evalCoreExpr om ctx fast l rt with
      | some (lv, rt1) =>
          match om.isTrue ctx lv rt1 with
          | .ok false rt2 => some (lv, rt2)
          | .ok true rt2 => evalCoreExpr om ctx fast r rt2
          | _ => none
      | none => none
  | .boolOr l r, rt =>
      match evalCoreExpr om ctx fast l rt with
      | some (lv, rt1) =>
          match om.isTrue ctx lv rt1 with
          | .ok true rt2 => some (lv, rt2)
          | .ok false rt2 => evalCoreExpr om ctx fast r rt2
          | _ => none
      | none => none
  | .ifExp t b e, rt =>
      match evalCoreExpr om ctx fast t rt with
      | some (tv, rt1) =>
          match om.isTrue ctx tv rt1 with
          | .ok true rt2 => evalCoreExpr om ctx fast b rt2
          | .ok false rt2 => evalCoreExpr om ctx fast e rt2
          | _ => none
      | none => none
  | _, _ => none

/-! ### Registered Gap 7a Properties -/

def desugar_roundtrip_spec : Prop :=
  ∀ (locals : List String) (name : String) (slot : Nat),
    lookupSlot locals name = some slot →
    desugarExpr locals (.node .Name [.ident (name.toList.map Char.toNat), .node .Load [] none] none) =
      some (.localVar slot name) ∨
    ∃ c ∈ name.toList, c.toNat ≥ 128

theorem desugar_roundtrip_thm : desugar_roundtrip_spec := by
  intro locals name slot hslot
  by_cases hascii : ∀ c ∈ name.toList, c.toNat < 128
  · left
    have hstr : cpsToString (name.toList.map Char.toNat) = some name := by
      unfold cpsToString
      have hgo : ∀ cs : List Char, (∀ c ∈ cs, c.toNat < 128) →
          cpsToString.go (cs.map Char.toNat) = some cs := by
        intro cs
        induction cs with
        | nil => intro _; simp [cpsToString.go]
        | cons c rest ih =>
            intro h
            have hc : c.toNat < 128 := h c (by simp)
            have hr := ih (fun x hx => h x (by simp [hx]))
            simp [cpsToString.go, hc, hr, Char.ofNat_toNat]
      simp [hgo name.toList hascii]
    simp [desugarExpr, hstr, hslot]
  · right
    rcases Classical.em (∃ c ∈ name.toList, c.toNat ≥ 128) with h | hn
    · exact h
    · exfalso
      apply hascii
      intro c hc
      rcases Classical.em (c.toNat < 128) with hlt | hge
      · exact hlt
      · exact absurd ⟨c, hc, by omega⟩ hn

def binop_toNBArg_lt_spec : Prop :=
  ∀ op : CoreBinOp, op.toNBArg < 13
theorem binop_toNBArg_lt_thm : binop_toNBArg_lt_spec := by
  intro op; cases op <;> decide

def entries : List Entry := [
  { id := "t2-coreast-desugar-name"
    pyFile := "Parser/Python.asdl"
    pyFns := ["desugarExpr"]
    statement := "desugarExpr maps ASCII PyGrammar.Ast Name nodes directly to their fast-local slot"
    source := "lean/PyLean/Tier2/CoreAst.lean"
    status := .proven
    prop := ``desugar_roundtrip_spec
    thm := some ``desugar_roundtrip_thm },
  { id := "t2-coreast-binop-nbarg"
    pyFile := "Python/codegen.c"
    pyFns := ["CoreBinOp.toNBArg"]
    statement := "All CoreBinOp CPython 3.15 NB_* tags satisfy nb < 13"
    source := "lean/PyLean/Tier2/CoreAst.lean"
    status := .proven
    prop := ``binop_toNBArg_lt_spec
    thm := some ``binop_toNBArg_lt_thm }
]

end PyLean.Tier2.CoreAst
