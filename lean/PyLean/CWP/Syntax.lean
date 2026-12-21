/-!
PyLean.CWP.Syntax — Typed source-level C AST and separated `CHeap` / `CState`
model for CPython 3.15.2 C-level verification.

Separating `CHeap` (fields, array slots, active exception, refcounts, nextObj)
from `CState` (read-only/local frame variables and return slot) guarantees by
construction that C-API calls (`String → List CVal → CHeap → CVal × CHeap`)
never clobber `locals` or `ret`, eliminating `defaultCEnv_ret` and local-map
term blowup.
-/

namespace PyLean.CWP

/-- Abstract values for source-level CPython C verification. -/
inductive CVal where
  | int : Int → CVal
  | bool : Bool → CVal
  | null : CVal
  | ptr : Nat → CVal
  | str : String → CVal
  | err : String → CVal
  | void : CVal
  | opaque : String → List CVal → CVal
  deriving Repr, Inhabited

mutual
def CVal.beq : CVal → CVal → Bool
  | .int a, .int b => a == b
  | .bool a, .bool b => a == b
  | .null, .null => true
  | .ptr a, .ptr b => a == b
  | .str a, .str b => a == b
  | .err a, .err b => a == b
  | .void, .void => true
  | .opaque n1 a1, .opaque n2 a2 => n1 == n2 && CVal.beqList a1 a2
  | _, _ => false

def CVal.beqList : List CVal → List CVal → Bool
  | [], [] => true
  | x :: xs, y :: ys => CVal.beq x y && CVal.beqList xs ys
  | _, _ => false
end

instance : BEq CVal := ⟨CVal.beq⟩

/-- Heap state: field-indexed object memory, array slots, exception, refcounts, allocator. -/
structure CHeap where
  fields : Nat → String → CVal
  arr : Nat → Int → CVal
  exc : Option String
  refcnt : Nat → Int
  nextObj : Nat

instance : Inhabited CHeap where
  default := {
    fields := fun _ _ => .null
    arr := fun _ _ => .null
    exc := none
    refcnt := fun _ => 0
    nextObj := 1
  }

def CHeap.empty : CHeap := default

def CHeap.setField (h : CHeap) (o : Nat) (f : String) (v : CVal) : CHeap :=
  { h with fields := fun o' f' => if o' = o ∧ f' = f then v else h.fields o' f' }

def CHeap.setArr (h : CHeap) (o : Nat) (i : Int) (v : CVal) : CHeap :=
  { h with arr := fun o' i' => if o' = o ∧ i' = i then v else h.arr o' i' }

def CHeap.setExc (h : CHeap) (e : Option String) : CHeap :=
  { h with exc := e }

def CHeap.setRefcnt (h : CHeap) (o : Nat) (n : Int) : CHeap :=
  { h with refcnt := fun o' => if o' = o then n else h.refcnt o' }

def CHeap.incRef (h : CHeap) (o : Nat) : CHeap :=
  h.setRefcnt o (h.refcnt o + 1)

def CHeap.decRef (h : CHeap) (o : Nat) : CHeap :=
  h.setRefcnt o (h.refcnt o - 1)

def CHeap.alloc (h : CHeap) : Nat × CHeap :=
  (h.nextObj, { h with nextObj := h.nextObj + 1, refcnt := fun o' => if o' = h.nextObj then 1 else h.refcnt o' })

/-- Bind function parameter names to argument values in a local frame map. -/
def bindArgs (loc : String → CVal) : List String → List CVal → String → CVal
  | p :: ps, a :: as => bindArgs (fun y => if y = p then a else loc y) ps as
  | _, _ => loc

/-- Execution state: local frame variables, heap, and optional early-return value. -/
structure CState where
  locals : String → CVal
  heap : CHeap
  ret : Option CVal

instance : Inhabited CState where
  default := { locals := fun _ => .null, heap := CHeap.empty, ret := none }

def CState.init (params : List String) (args : List CVal) (h : CHeap) : CState :=
  { locals := bindArgs (fun _ => .null) params args, heap := h, ret := none }

def CState.setLocal (st : CState) (x : String) (v : CVal) : CState :=
  { st with locals := fun y => if y = x then v else st.locals y }

def CState.setHeap (st : CState) (h : CHeap) : CState :=
  { st with heap := h }

def CState.setRet (st : CState) (v : CVal) : CState :=
  { st with ret := some v }

inductive CUnOp where
  | neg | pos | not | bnot | deref | addr
  deriving Repr, DecidableEq, Inhabited

inductive CBinOp where
  | add | sub | mul | div | mod
  | eq | ne | lt | le | gt | ge
  | and | or
  | band | bor | bxor | shl | shr
  deriving Repr, DecidableEq, Inhabited

inductive CExpr where
  | int : Int → CExpr
  | bool : Bool → CExpr
  | null : CExpr
  | void : CExpr
  | str : String → CExpr
  | var : String → CExpr
  | field : CExpr → String → CExpr
  | index : CExpr → CExpr → CExpr
  | unop : CUnOp → CExpr → CExpr
  | binop : CBinOp → CExpr → CExpr → CExpr
  | ite : CExpr → CExpr → CExpr → CExpr
  | call : String → List CExpr → CExpr
  | opaque : String → List CExpr → CExpr
  deriving Repr, Inhabited

inductive CStmt where
  | nop : CStmt
  | seq : CStmt → CStmt → CStmt
  | assignLocal : String → CExpr → CStmt
  | assignField : CExpr → String → CExpr → CStmt
  | assignIndex : CExpr → CExpr → CExpr → CStmt
  | ifElse : CExpr → CStmt → CStmt → CStmt
  | whileLoop : Nat → CExpr → CStmt → CStmt
  | switch : CExpr → List (Int × CStmt) → CStmt → CStmt
  | ret : CExpr → CStmt
  | callAssign : String → String → List CExpr → CStmt
  | exprStmt : CExpr → CStmt
  | guardNull : CExpr → CExpr → CStmt
  deriving Repr, Inhabited

structure CFunc where
  name : String
  pyFile : String
  lineStart : Nat
  lineEnd : Nat
  params : List String
  body : CStmt
  deriving Repr, Inhabited

end PyLean.CWP
