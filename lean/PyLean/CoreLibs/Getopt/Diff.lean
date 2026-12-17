import Lean.Data.Json
import PyLean.DiffCore
import PyLean.CoreLibs.Getopt.Loops

/-!
Differential-testing handler for the `getopt` area (`"mod": "corelibs"`, `"fn": "getopt.<name>"`).
Cases are built by `difftest/getopt_diff.py`. Encoding: a Python `str` is a JSON string; a list is a
JSON array; an `opts` item is `[name, value]`, or `[null, [args...]]` for `(None, prog_args)`;
`has_arg` is `false`, `true` or `"?"`. A result is `{"ok": v}`, or
`{"exc": "GetoptError", "msg": m, "opt": o}`.
-/

namespace PyLean.CoreLibs.Getopt

open Lean PyLean PyLean.Diff

def jStr (s : Str) : Json := toJson (String.ofList s)
def jStrs (l : List Str) : Json := Json.arr (l.map jStr).toArray

def jHas : HasArg → Json
  | .no => Json.bool false
  | .yes => Json.bool true
  | .question => Json.str "?"

def jItem : Item → Json
  | .pair n v => Json.arr #[jStr n, jStr v]
  | .prog xs => Json.arr #[Json.null, jStrs xs]

def jItems (l : List Item) : Json := Json.arr (l.map jItem).toArray

/-- A call result, as the difftest encodes it. -/
def encRes {α : Type} (enc : α → Json) : GRes α → Json
  | .ok v => Json.mkObj [("ok", enc v)]
  | .error e => Json.mkObj [("exc", toJson "GetoptError"), ("msg", jStr e.msg), ("opt", jStr e.opt)]

def gStrs (j : Json) (k : String) : Except String (List Str) := do
  let arr ← (← field j k).getArr?
  arr.toList.mapM fun x => do return (← x.getStr?).toList

def gItem (x : Json) : Except String Item := do
  let a ← x.getArr?
  let n := a[0]?
  let v := a[1]?
  match n, v with
  | some .null, some vs => return .prog (← (vs.getArr?).bind (fun arr => arr.toList.mapM fun y => do return (← y.getStr?).toList))
  | some n, some v => return .pair (← n.getStr?).toList (← v.getStr?).toList
  | _, _ => throw "bad item"

def gItems (j : Json) (k : String) : Except String (List Item) := do
  let arr ← (← field j k).getArr?
  arr.toList.mapM gItem

/-- `longopts`: a JSON string is one name (`str`), a JSON array is an iterable of names. -/
def gLongopts (j : Json) (k : String) : Except String (Str ⊕ List Str) := do
  match ← field j k with
  | .str s => return .inl s.toList
  | v => return .inr (← (← v.getArr?).toList.mapM fun y => do return (← y.getStr?).toList)

def gEnv (j : Json) : Except String (Option Str) :=
  match j.getObjVal? "env" with
  | .ok (.str s) => .ok (some s.toList)
  | _ => .ok none

def run (fn : String) (j : Json) : Except String Json :=
  match fn with
  | "getopt" => do
    let args ← gStrs j "args"
    let sh ← getStr j "shortopts"
    let lo ← gLongopts j "longopts"
    return encRes (fun p => Json.arr #[jItems p.1, jStrs p.2]) (getopt args sh.toList lo)
  | "gnu_getopt" => do
    let args ← gStrs j "args"
    let sh ← getStr j "shortopts"
    let lo ← gLongopts j "longopts"
    let env ← gEnv j
    return encRes (fun p => Json.arr #[jItems p.1, jStrs p.2]) (gnuGetopt args sh.toList lo env)
  | "do_longs" => do
    let opts ← gItems j "opts"
    let opt ← getStr j "opt"
    let lo ← gStrs j "longopts"
    let args ← gStrs j "args"
    return encRes (fun p => Json.arr #[jItems p.1, jStrs p.2]) (doLongs opts opt.toList lo args)
  | "long_has_args" => do
    let opt ← getStr j "opt"
    let lo ← gStrs j "longopts"
    return encRes (fun p => Json.arr #[jHas p.1, jStr p.2]) (longHasArgs opt.toList lo)
  | "do_shorts" => do
    let opts ← gItems j "opts"
    let optstring ← getStr j "optstring"
    let sh ← getStr j "shortopts"
    let args ← gStrs j "args"
    return encRes (fun p => Json.arr #[jItems p.1, jStrs p.2]) (doShorts opts optstring.toList sh.toList args)
  | "short_has_arg" => do
    let opt ← getStr j "opt"
    let sh ← getStr j "shortopts"
    return encRes jHas (shortHasArg opt.toList sh.toList)
  | "GetoptError.__init__" => do
    let msg ← getStr j "msg"
    let opt ← getStr j "opt"
    let e := GetoptError.init msg.toList opt.toList
    return Json.mkObj [("ok", Json.arr #[jStr e.msg, jStr e.opt, jStrs [e.msg, e.opt], jStr e.str])]
  | "GetoptError.__str__" => do
    let msg ← getStr j "msg"
    let opt ← getStr j "opt"
    return Json.mkObj [("ok", jStr ((GetoptError.init msg.toList opt.toList).str))]
  | _ => throw s!"unknown fn getopt.{fn}"

def handler : Handler := fun fn j => some (run fn j)

end PyLean.CoreLibs.Getopt
