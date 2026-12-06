import PyLean.DiffCore
import PyLean.CoreLibs.Namespace.ReprModel

/-! Differential-testing handler for `corelibs` cases with `"fn": "namespace.<name>"` (the
dispatcher in `CoreLibs/Diff.lean` strips the `namespace.` prefix). The generator is
`difftest/namespace_diff.py`.

Encodings. A key is a JSON string (`str`) or integer. A value is `["atom", id, grp|null, r]`,
`["ns", i]`, `["boom", id]` or `["hook", id, r, h]` with `h` = `["del", i, key]` or
`["put", i, key, id, r]`. A dict is a list of `[key, value]`. A class is `null` (exact
`types.SimpleNamespace`) or `[name, qualified name]`. -/

namespace PyLean.CoreLibs.Namespace

open Lean PyLean PyLean.Diff

def at' (j : Json) (i : Nat) : Except String Json := do
  match (← j.getArr?)[i]? with
  | some x => .ok x
  | none => .error s!"missing element {i}"

def tag (j : Json) : Except String String := do (← at' j 0).getStr?

def decOpt {α : Type} (f : Json → Except String α) : Json → Except String (Option α)
  | .null => .ok none
  | j => some <$> f j

def decKey : Json → Except String Key
  | .str s => .ok (.s s)
  | j => do return .o (← j.getInt?)

def encKey : Key → Json
  | .s s => toJson s
  | .o n => toJson n

def decHook (j : Json) : Except String Hook := do
  match ← tag j with
  | "del" => return .del (← (← at' j 1).getNat?) (← decKey (← at' j 2))
  | "put" =>
    return .put (← (← at' j 1).getNat?) (← decKey (← at' j 2)) (← (← at' j 3).getNat?)
      (← (← at' j 4).getStr?)
  | t => throw s!"bad hook {t}"

def encHook : Hook → Json
  | .del i k => Json.arr #[toJson "del", toJson i, encKey k]
  | .put i k id r => Json.arr #[toJson "put", toJson i, encKey k, toJson id, toJson r]

def decVal (j : Json) : Except String Val := do
  match ← tag j with
  | "atom" =>
    return .atom (← (← at' j 1).getNat?) (← decOpt Json.getNat? (← at' j 2)) (← (← at' j 3).getStr?)
  | "ns" => return .ns (← (← at' j 1).getNat?)
  | "boom" => return .boom (← (← at' j 1).getNat?)
  | "hook" => return .hook (← (← at' j 1).getNat?) (← (← at' j 2).getStr?) (← decHook (← at' j 3))
  | t => throw s!"bad value {t}"

def encVal : Val → Json
  | .atom id g r => Json.arr #[toJson "atom", toJson id, (match g with | some x => toJson x | none => Json.null), toJson r]
  | .ns i => Json.arr #[toJson "ns", toJson i]
  | .boom id => Json.arr #[toJson "boom", toJson id]
  | .hook id r h => Json.arr #[toJson "hook", toJson id, toJson r, encHook h]

def decList {α : Type} (f : Json → Except String α) (j : Json) : Except String (List α) := do
  (← j.getArr?).toList.mapM f

def decDict (j : Json) : Except String (Dict Val) :=
  decList (fun e => do return (← decKey (← at' e 0), ← decVal (← at' e 1))) j

def encDict (d : Dict Val) : Json :=
  Json.arr (d.toArray.map fun p => Json.arr #[encKey p.1, encVal p.2])

def decCls (j : Json) : Except String (Option Cls) :=
  decOpt (fun e => do return { name := ← (← at' e 0).getStr?, qual := ← (← at' e 1).getStr? }) j

def decItem (j : Json) : Except String (Item Val) := do
  match ← tag j with
  | "pair" => return .pair (← decKey (← at' j 1)) (← decVal (← at' j 2))
  | "badlen" => return .badLen (← (← at' j 1).getNat?)
  | "notseq" => return .notSeq
  | "boom" => return .boom
  | t => throw s!"bad item {t}"

def decArg (j : Json) : Except String (Arg Val) := do
  match ← tag j with
  | "dict" => return .dictExact (← decDict (← at' j 1))
  | "map" => return .mapping (← decDict (← at' j 1))
  | "pairs" => return .pairs (← decList decItem (← at' j 1))
  | "notiter" => return .notIter (← (← at' j 1).getStr?)
  | t => throw s!"bad arg {t}"

def encExc : PyExc → Json
  | e => Json.mkObj [("exc", toJson e.className), ("msg", toJson e.message)]

def encUnit : Py Unit → Json
  | .ok _ => Json.null
  | .error e => encExc e

def okJ (v : Json) : Except String Json := .ok (Json.mkObj [("ok", v)])

/-- `SimpleNamespace.__new__(cls, *pos, **kw)` and `cls(*pos, **kw)`. -/
def newCase (j : Json) : Except String Json := do
  let pos ← decList decArg (← field j "pos")
  let kw ← decDict (← field j "kw")
  okJ (encDict (new pos kw))

def constructCase (j : Json) : Except String Json := do
  let cls ← decCls (← field j "cls")
  let pos ← decList decArg (← field j "pos")
  let kw ← decDict (← field j "kw")
  match construct cls pos kw with
  | .ok d => okJ (Json.mkObj [("err", Json.null), ("dict", encDict d)])
  | .error e => okJ (Json.mkObj [("err", encExc e), ("dict", Json.null)])

/-- `ns.__init__(*pos, **kw)` on a namespace whose dict is `d0`. -/
def initCase (j : Json) : Except String Json := do
  let cls ← decCls (← field j "cls")
  let d0 ← decDict (← field j "d0")
  let pos ← decList decArg (← field j "pos")
  let kw ← decDict (← field j "kw")
  let (r, d) := init cls d0 pos kw
  okJ (Json.mkObj [("err", encUnit r), ("dict", encDict d)])

def decWorld (j : Json) : Except String World := do
  let nss ← decList (fun e => do
      return ({ cls := ← decCls (← field e "cls"), d := ← decDict (← field e "d") } : NsObj))
    (← field j "nss")
  return { nss := nss, stack := [] }

def encWorld (w : World) : Json := Json.arr (w.nss.toArray.map fun o => encDict o.d)

/-- `repr(nss[i])`, twice (the second call shows whether the first left the guard list clean). -/
def reprCase (j : Json) : Except String Json := do
  let w ← decWorld j
  let i ← getNat j "i"
  let (r1, w1) := nsReprTop w i
  let (r2, w2) := nsReprTop w1 i
  let enc : Py String → Json
    | .ok s => Json.mkObj [("ok", toJson s)]
    | .error e => encExc e
  okJ (Json.mkObj [("r1", enc r1), ("r2", enc r2), ("world", encWorld w2)])

/-- `nss[i].__op__(nss[k])`, or against a non-namespace when `k` is `null`. -/
def eqCase (j : Json) : Except String Json := do
  let w ← decWorld j
  let i ← getNat j "i"
  let opS ← getStr j "op"
  let op ← match opS with
    | "lt" => pure Op.lt | "le" => pure Op.le | "eq" => pure Op.eq
    | "ne" => pure Op.ne | "gt" => pure Op.gt | "ge" => pure Op.ge
    | _ => throw "bad op"
  let some a := w.nss[i]? | throw "bad i"
  let b : Obj Val ← match ← decOpt Json.getNat? (← field j "k") with
    | none => pure .other
    | some k => match w.nss[k]? with
      | some o => pure (.ns o.d)
      | none => throw "bad k"
  let fuel := w.nss.length + 1
  let rc := rcb identVal (veqVal fuel w)
  match richcompare rc (.ns a.d) b op with
  | .ok none => okJ (toJson "NotImplemented")
  | .ok (some c) => okJ (toJson c)
  | .error e => .ok (encExc e)

def reduceCase (j : Json) : Except String Json := do
  let cls ← decCls (← field j "cls")
  let d ← decDict (← field j "d")
  let r := reduce cls d
  let rb := match rebuild r with
    | .ok d' => encDict d'
    | .error e => encExc e
  okJ (Json.mkObj [("cls", match r.cls with | some c => toJson c.name | none => Json.null),
    ("nargs", toJson r.args.length), ("state", encDict r.state), ("rebuilt", rb)])

def decCtor (j : Json) : Except String (Ctor Val) := do
  match ← tag j with
  | "ns" => return .ns (← decDict (← at' j 1))
  | "nonns" => return .nonNs (← (← at' j 1).getStr?)
  | "raises" => return .raises (.valueError "ctor")
  | t => throw s!"bad ctor {t}"

def replaceCase (j : Json) : Except String Json := do
  let cls ← decCls (← field j "cls")
  let selfd ← decDict (← field j "selfd")
  let npos ← getNat j "npos"
  let ctor ← decCtor (← field j "ctor")
  let kw ← decOpt decDict (← field j "kw")
  match replace cls selfd npos ctor kw with
  | .ok d => okJ (encDict d)
  | .error e => .ok (encExc e)

/-- `_PyNamespace_New(kwds)` through the test extension `difftest/namespace_ext/nsnew.c`
(`kw` is `null` for a NULL `kwds`). -/
def pynewCase (j : Json) : Except String Json := do
  let kw ← decOpt decDict (← field j "kw")
  okJ (encDict (pyNamespaceNew kw))

def handler : Handler := fun fn j =>
  match fn with
  | "new" => some (newCase j)
  | "construct" => some (constructCase j)
  | "pynew" => some (pynewCase j)
  | "init" => some (initCase j)
  | "repr" => some (reprCase j)
  | "eq" => some (eqCase j)
  | "reduce" => some (reduceCase j)
  | "replace" => some (replaceCase j)
  | _ => none

end PyLean.CoreLibs.Namespace
