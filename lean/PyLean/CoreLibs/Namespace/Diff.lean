import PyLean.DiffCore
import PyLean.CoreLibs.Namespace.Model

/-! Differential-testing handler for `corelibs` cases with `"fn": "namespace.<name>"`
(`Objects/namespaceobject.c`). The dispatcher in `CoreLibs/Diff.lean` strips the `namespace.`
prefix. Keys cross as `["s", text]` or `["i", n]`. -/

namespace PyLean.CoreLibs.Namespace

open Lean PyLean PyLean.Diff

def decKey (j : Json) : Except String Key := do
  match (← j.getArr?).toList with
  | [t, v] => if (← t.getStr?) = "s" then pure (.str (← v.getStr?)) else pure (.other (← v.getNat?))
  | _ => throw "bad key"

def encKey : Key → Json
  | .str s => Json.arr #[Json.str "s", Json.str s]
  | .other n => Json.arr #[Json.str "i", toJson n]

def decItemsWith {V : Type} (dv : Json → Except String V) (j : Json) : Except String (Dict V) := do
  (← j.getArr?).toList.mapM fun it => do
    match (← it.getArr?).toList with
    | [k, v] => pure (← decKey k, ← dv v)
    | _ => throw "bad item"

def encItemsWith {V : Type} (ev : V → Json) (d : Dict V) : Json :=
  Json.arr (d.map fun p => Json.arr #[encKey p.1, ev p.2]).toArray

def decItems : Json → Except String (Dict Int) := decItemsWith (·.getInt?)
def encItems : Dict Int → Json := encItemsWith toJson

def decOptItemsWith {V : Type} (dv : Json → Except String V) (j : Json) (key : String) :
    Except String (Option (Dict V)) :=
  match j.getObjVal? key with
  | .ok .null | .error _ => .ok none
  | .ok v => some <$> decItemsWith dv v

def encExc (e : PyExc) : Json := Json.mkObj [("exc", toJson e.className), ("msg", toJson e.message)]

/-- A Python exception as it crosses from the generator. -/
def decExc (j : Json) : Except String PyExc := do
  pure (.named (← getStr j "exc") (← getStr j "msg"))

/-! ### `init` -/

def decPos (j : Json) : Except String (Pos Int) := do
  match j.getObjVal? "t" with
  | .ok t =>
    if (← t.getStr?) = "exact" then pure (.exactDict (← decItems (← field j "items")))
    else
      let res ← field j "res"
      match res.getObjVal? "ok" with
      | .ok v => do let s ← decItems v; pure (.other fun d => (d, .ok s))
      | .error _ => do let e ← decExc res; pure (.other fun d => (d, .error e))
  | .error _ => throw "bad pos"

def initHandler (j : Json) : Except String Json := do
  let old ← decItems (← field j "old")
  let name ← getStr j "name"
  let pos ← (← (← field j "pos").getArr?).toList.mapM decPos
  let kw ← decOptItemsWith (·.getInt?) j "kw"
  let (d, r) := namespaceInit name old pos kw
  let rj := match r with | .ok _ => Json.null | .error e => encExc e
  pure (Json.mkObj [("ok", Json.mkObj [("d", encItems d), ("r", rj)])])

def newHandler (j : Json) : Except String Json := do
  let kw ← decOptItemsWith (·.getInt?) j "kw"
  pure (Json.mkObj [("ok", Json.mkObj [("d", encItems (pyNamespaceNew kw))])])

/-! ### `repr` -/

def decVal (j : Json) : Except String Val :=
  match j.getObjVal? "a", j.getObjVal? "n" with
  | .ok v, _ => do pure (.atom (← v.getNat?))
  | _, .ok v => do pure (.ref (← v.getNat?))
  | _, _ => throw "bad val"

def encVal : Val → Json
  | .atom n => Json.arr #[Json.str "a", toJson n]
  | .ref n => Json.arr #[Json.str "n", toJson n]

def dictDel {V : Type} (d : Dict V) (k : Key) : Dict V := d.filter fun p => p.1 ≠ k

inductive Act where
  | del (j : Nat) (k : Key)
  | set (j : Nat) (k : Key) (v : Val)

inductive AtomOut where
  | text (s : String)
  | raise (msg : String)
  | badType

structure AtomSpec where
  acts : List Act
  out : AtomOut

def decAct (j : Json) : Except String Act :=
  match j.getObjVal? "del", j.getObjVal? "set" with
  | .ok v, _ => do
    match (← v.getArr?).toList with
    | [a, k] => pure (.del (← a.getNat?) (← decKey k))
    | _ => throw "bad del"
  | _, .ok v => do
    match (← v.getArr?).toList with
    | [a, k, x] => pure (.set (← a.getNat?) (← decKey k) (← decVal x))
    | _ => throw "bad set"
  | _, _ => throw "bad act"

def decAtom (j : Json) : Except String AtomSpec := do
  let acts ← (← (← field j "acts").getArr?).toList.mapM decAct
  let o ← field j "out"
  let out ← match o.getObjVal? "r", o.getObjVal? "raise" with
    | .ok v, _ => do pure (AtomOut.text (← v.getStr?))
    | _, .ok v => do pure (AtomOut.raise (← v.getStr?))
    | _, _ => pure AtomOut.badType
  pure { acts, out }

def decNS (j : Json) : Except String NSObj := do
  pure { exact := ← getBool j "exact", tpName := ← getStr j "name",
         dict := ← decItemsWith decVal (← field j "items") }

def applyAct (h : Heap) : Act → Heap
  | .del j k => fun i => if i = j then { h i with dict := dictDel (h i).dict k } else h i
  | .set j k v => fun i => if i = j then { h i with dict := Dict.set (h i).dict k v } else h i

def atomRepr (atoms : List AtomSpec) (n : Nat) (h : Heap) : Heap × Py String :=
  match atoms[n]? with
  | none => (h, .error (.named "AssertionError" "no such atom"))
  | some a =>
    let h' := a.acts.foldl applyAct h
    match a.out with
    | .text s => (h', .ok s)
    | .raise m => (h', .error (.valueError m))
    | .badType => (h', .error (.typeError "Atom.__repr__() must return a str, not int"))

def reprHandler (j : Json) : Except String Json := do
  let nss ← (← (← field j "nss").getArr?).toList.mapM decNS
  let atoms ← (← (← field j "atoms").getArr?).toList.mapM decAtom
  let root ← getNat j "root"
  let h0 : Heap := fun i => (nss[i]?).getD { exact := true, tpName := "", dict := [] }
  let env : ReprEnv := { atomRepr := atomRepr atoms }
  let (_, h, r) := reprNS env 64 [] h0 root
  let rj := match r with
    | .ok s => Json.mkObj [("ok", toJson s)]
    | .error e => encExc e
  let heapJ := Json.arr ((List.range nss.length).map fun i => encItemsWith encVal (h i).dict).toArray
  pure (Json.mkObj [("ok", Json.mkObj [("r", rj), ("heap", heapJ)])])

/-! ### `cmp` -/

inductive CV where
  | int (n : Int)
  | nan (id : Nat)
  | boom (id : Nat)
  deriving DecidableEq

def decCV (j : Json) : Except String CV :=
  match j.getObjVal? "i", j.getObjVal? "nan", j.getObjVal? "boom" with
  | .ok v, _, _ => do pure (.int (← v.getInt?))
  | _, .ok v, _ => do pure (.nan (← v.getNat?))
  | _, _, .ok v => do pure (.boom (← v.getNat?))
  | _, _, _ => throw "bad cv"

/-- `a is b` and `a == b` for the three kinds of value the generator stores. -/
def cvEnv : EqEnv CV where
  ident a b := decide (a = b)
  eqV a b :=
    match a, b with
    | .boom _, _ | _, .boom _ => .error (.valueError "boom")
    | .nan _, _ | _, .nan _ => .ok false
    | .int x, .int y => .ok (x == y)

def decOp (s : String) : Except String CmpOp :=
  match s with
  | "lt" => pure .lt | "le" => pure .le | "eq" => pure .eq | "ne" => pure .ne
  | "gt" => pure .gt | "ge" => pure .ge
  | _ => throw "bad op"

def cmpHandler (j : Json) : Except String Json := do
  let op ← decOp (← getStr j "op")
  let a ← decOptItemsWith decCV j "a"
  let same ← getBool j "same"
  let b ← decOptItemsWith decCV j "b"
  let b := if same then a else b
  let r := match namespaceRichcompare cvEnv op a b with
    | .ok .notImplemented => Json.mkObj [("ok", Json.str "NotImplemented")]
    | .ok (.bool x) => Json.mkObj [("ok", Json.bool x)]
    | .error e => encExc e
  pure (Json.mkObj [("ok", Json.mkObj [("r", r)])])

/-! ### `reduce` -/

def reduceHandler (j : Json) : Except String Json := do
  let d ← decItems (← field j "items")
  let r := namespaceReduce (0 : Nat) d
  let y := reconstruct "SimpleNamespace" r
  pure (Json.mkObj [("ok", Json.mkObj [("d", encItems y), ("pk", encItems y),
    ("shape", Json.bool (r.callable == 0 && r.args.isEmpty))])])

/-! ### `replace` -/

def replaceHandler (j : Json) : Except String Json := do
  let sd ← decItems (← field j "self")
  let npos ← getNat j "npos"
  let selfTy ← getStr j "selfTy"
  let kw ← decOptItemsWith (·.getInt?) j "kw"
  let c ← field j "ctor"
  let ctor ← match ← getStr c "t" with
    | "ns" => do pure (CtorOut.ns (← decItems (← field c "items")))
    | "err" => do pure (CtorOut.err (← decExc c))
    | _ => do pure (CtorOut.notNamespace (← getStr c "resTy"))
  let r := match namespaceReplace selfTy sd npos ctor kw with
    | .ok d => Json.mkObj [("ok", encItems d)]
    | .error e => encExc e
  pure (Json.mkObj [("ok", Json.mkObj [("r", r)])])

def handler : Handler := fun fn j =>
  match fn with
  | "init" => some (initHandler j)
  | "new" => some (newHandler j)
  | "repr" => some (reprHandler j)
  | "cmp" => some (cmpHandler j)
  | "reduce" => some (reduceHandler j)
  | "replace" => some (replaceHandler j)
  | _ => none

end PyLean.CoreLibs.Namespace
