import PyLean.DiffCore
import PyLean.CoreLibs.Namespace.Props

/-! Differential-testing handler for `corelibs` cases with `"fn": "namespace.<op>"`
(`difftest/namespace_diff.py` generates them; the encodings are described there).

Wired into `PyLean/CoreLibs/Diff.lean`, compiled, and checked against CPython 3.15.2 by the
differential test. -/

namespace PyLean.CoreLibs.Namespace

open Lean PyLean PyLean.Diff

/-- Values of the namespace dicts in the differential test. `bad` is an object whose repr and
`==` raise `ValueError: boom`. -/
inductive Val where
  | int (n : Int)
  | str (s : String)
  | nothing
  | bad
  deriving DecidableEq, Inhabited

def Val.repr : Val → Py String
  | .int n => .ok (toString n)
  | .str s => .ok ("'" ++ s ++ "'")
  | .nothing => .ok "None"
  | .bad => .error (.valueError "boom")

def Val.eq : Val → Val → Py Bool
  | .bad, _ => .error (.valueError "boom")
  | _, .bad => .error (.valueError "boom")
  | .int a, .int b => .ok (decide (a = b))
  | .str a, .str b => .ok (decide (a = b))
  | .nothing, .nothing => .ok true
  | _, _ => .ok false

def mkExc (cls msg : String) : PyExc :=
  match cls with
  | "TypeError" => .typeError msg
  | "ValueError" => .valueError msg
  | "KeyError" => .keyError msg
  | "IndexError" => .indexError msg
  | "OverflowError" => .overflowError msg
  | "ZeroDivisionError" => .zeroDivisionError msg
  | "AssertionError" => .assertionError msg
  | _ => .named cls msg

def parseKey (j : Json) : Except String Key := do
  let tag ← (← j.getArrVal? 0).getStr?
  let x ← j.getArrVal? 1
  match tag with
  | "s" => return .str (← x.getStr?)
  | "o" => return .other (← x.getStr?)
  | t => throw s!"bad key tag {t}"

def parseVal (j : Json) : Except String Val := do
  let tag ← (← j.getArrVal? 0).getStr?
  match tag with
  | "i" => return .int (← (← j.getArrVal? 1).getInt?)
  | "s" => return .str (← (← j.getArrVal? 1).getStr?)
  | "n" => return .nothing
  | "bad" => return .bad
  | t => throw s!"bad value tag {t}"

def parseDict (j : Json) : Except String (Dict Val) := do
  let items ← j.getArr?
  items.toList.mapM fun p => do
    let k ← parseKey (← p.getArrVal? 0)
    let v ← parseVal (← p.getArrVal? 1)
    return (k, v)

def optDict (j : Json) (key : String) : Except String (Option (Dict Val)) :=
  match j.getObjVal? key with
  | .ok .null | .error _ => .ok none
  | .ok v => some <$> parseDict v

def encKey : Key → Json
  | .str s => Json.arr #[toJson "s", toJson s]
  | .other r => Json.arr #[toJson "o", toJson r]

def encVal : Val → Json
  | .int n => Json.arr #[toJson "i", toJson n]
  | .str s => Json.arr #[toJson "s", toJson s]
  | .nothing => Json.arr #[toJson "n"]
  | .bad => Json.arr #[toJson "bad"]

def encDict (d : Dict Val) : Json :=
  Json.arr ((d.map fun p => Json.arr #[encKey p.1, encVal p.2]).toArray)

def encRes (r : Py Unit) : Json :=
  match r with
  | .ok () => Json.null
  | .error e => Json.mkObj [("exc", toJson e.className), ("msg", toJson e.message)]

/-- `{"ok": v}` or `{"exc", "msg"}` for the outcome of `Py_TYPE(self)()` in `made`. -/
def parseMade (j : Json) : Except String (Py (Option (Dict Val))) :=
  match j.getObjVal? "ok" with
  | .ok okJ => do return .ok (some (← parseDict okJ))
  | .error _ => do
    let cls ← getStr j "exc"
    let msg ← getStr j "msg"
    return .error (mkExc cls msg)

def parseConv (j : Json) : Except String (Py (Dict Val)) :=
  match j.getObjVal? "ok" with
  | .ok okJ => do return .ok (← parseDict okJ)
  | .error _ => do
    let cls ← getStr j "exc"
    let msg ← getStr j "msg"
    return .error (mkExc cls msg)

/-- `init`: `ns`, `nargs`, `conv` (the first positional argument as a dict, or its error), `kwds`.
Result: the final dict and the outcome. -/
def runInit (j : Json) : Except String Json := do
  let name ← getStr j "name"
  let ns ← parseDict (← field j "ns")
  let nargs ← getNat j "nargs"
  let conv ← parseConv (← field j "conv")
  let kwds ← optDict j "kwds"
  let (st, r) := init name ns nargs conv kwds
  return Json.mkObj [("ok", Json.mkObj [("state", encDict st), ("res", encRes r)])]

/-- `repr`: `name` is `namespace` or the subclass name. -/
def runRepr (j : Json) : Except String Json := do
  let name ← getStr j "name"
  let ns ← parseDict (← field j "ns")
  return encPy (fun (s : String) => toJson s) (reprNs name Val.repr ns)

def opOf (s : String) : Except String CmpOp :=
  match s with
  | "<" => .ok .lt
  | "<=" => .ok .le
  | "==" => .ok .eq
  | "!=" => .ok .ne
  | ">" => .ok .gt
  | ">=" => .ok .ge
  | _ => .error s!"bad operator {s}"

/-- A JSON `null` operand is an int that is not a namespace. -/
def operandOf (j : Json) : Except String (Operand Val) :=
  match j with
  | .null => .ok .other
  | _ => do return .ns (← parseDict j)

/-- Python's operator protocol on the model: the namespace's richcompare, then the reflected
result (also NotImplemented here), then identity for `==` and `!=`. An ordering operator that is
NotImplemented on both sides raises TypeError; its message embeds type names, so it is not
compared exactly. -/
def cmpAll (op : CmpOp) (a b : Operand Val) : Py Bool :=
  match richCompare (dictRichCompare Val.eq) op a b with
  | .error e => .error e
  | .ok (some r) => .ok r
  | .ok none =>
    match op with
    | .eq => .ok false
    | .ne => .ok true
    | _ => .error (.typeError "~'<' not supported between instances of the operand types")

def runCmp (j : Json) : Except String Json := do
  let op ← opOf (← getStr j "op")
  let a ← operandOf (← field j "a")
  let b ← operandOf (← field j "b")
  return encPy (fun (x : Bool) => Json.bool x) (cmpAll op a b)

/-- `replace`: `ns` is self's dict, `npos` the positional count, `made` the outcome of
`Py_TYPE(self)()`, `kwargs` the keyword dict. -/
def runReplace (j : Json) : Except String Json := do
  let ns ← parseDict (← field j "ns")
  let npos ← getNat j "npos"
  let made ← parseMade (← field j "made")
  let kwargs ← optDict j "kwargs"
  return encPy encDict (replace npos ns made kwargs)

/-- `reduce`: `[type name, [], state]`. -/
def runReduce (j : Json) : Except String Json := do
  let name ← getStr j "name"
  let ns ← parseDict (← field j "ns")
  let (c, args, d) := reduce name ns
  return Json.mkObj [("ok", Json.arr #[toJson c, Json.arr (args.map fun _ => Json.null).toArray, encDict d])]

def run (fn : String) (j : Json) : Except String Json :=
  match fn with
  | "init" => runInit j
  | "repr" => runRepr j
  | "cmp" => runCmp j
  | "replace" => runReplace j
  | "reduce" => runReduce j
  | _ => throw s!"unknown fn namespace.{fn}"

def handler : Handler := fun fn j => some (run fn j)

end PyLean.CoreLibs.Namespace
