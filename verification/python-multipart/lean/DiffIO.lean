import Romi.DiffCore
import UserModels.IOOctet
import UserModels.IOFile
import UserModels.IOForm
import UserModels.IOLimit

/-! Difftest driver for the IO models: byte strings travel as lists of integers. -/

open Lean Romi.Diff UserModels

def getBytes (j : Json) : Except String Bytes := do
  let a ← j.getArr?
  a.toList.mapM fun x => do return UInt8.ofNat (← x.getNat?)

def bytesAt (j : Json) (k : String) : Except String Bytes := do getBytes (← field j k)
def optBytes (j : Json) (k : String) : Except String (Option Bytes) := do
  match j.getObjVal? k with
  | .ok v => if v.isNull then return none else return some (← getBytes v)
  | .error _ => return none
def listAt (j : Json) (k : String) : Except String (List Json) := do return (← (← field j k).getArr?).toList
def optNat (j : Json) (k : String) : Option Nat := (j.getObjValAs? Nat k).toOption
def flag (j : Json) (k : String) : Bool := (j.getObjValAs? Bool k).toOption.getD false
def encB (b : Bytes) : Json := toJson (b.map (·.toNat))

/-- A sink whose `failAt`-th `write` (from 0) raises. -/
def put (failAt : Option Nat) (f : List Bytes) (d : Bytes) : Except Unit (List Bytes) :=
  if failAt == some f.length then .error () else .ok (f ++ [d])

def octetEnv (failAt : Option Nat) (flushOK onFileOK onEndOK : Bool) : IOOctet.Env (List Bytes) Unit :=
  { empty := [], put := put failAt,
    flushOK := fun _ => flushOK, onFile := fun _ => if onFileOK then .ok () else .error (),
    onEnd := if onEndOK then .ok () else .error () }

def octetH (j : Json) : Except String Json := do
  let chunks ← (← listAt j "chunks").mapM getBytes
  let env := octetEnv (optNat j "failAt") (!flag j "flushFails") (!flag j "onFileFails") (!flag j "onEndFails")
  let (calls, err) := IOOctet.run (flag j "fixed") env (optNat j "max") {} chunks
  let name : IOOctet.Err Unit → String
    | .assertion => "AssertionError" | .osError => "OSError" | .fileError => "FileError" | .sink _ => "Sink"
  return okJson id <| Json.mkObj
    [("calls", Json.arr (calls.map fun
        | .onFile f => encB f.flatten
        | .onEnd => toJson "end").toArray),
     ("err", match err with | some e => toJson (name e) | none => Json.null)]

def excName : IOFile.Exc → String
  | .fileError => "FileError" | .valueError => "ValueError" | .unicodeDecodeError => "UnicodeDecodeError"

def fileH (j : Json) : Except String Json := do
  let name ← optBytes j "name"
  let cfg : IOFile.Cfg :=
    { dir := ← optBytes j "dir", keepName := flag j "keepName", keepExt := flag j "keepExt" }
  let r := IOFile.getDiskFile (flag j "fixed") cfg name (fun _ => flag j "openOK") (fun _ => flag j "tmpOK")
  let (base, ext) := IOFile.names name
  return Json.mkObj
    [("base", match base with | some b => encB b | none => Json.null), ("ext", encB ext),
     ("r", match r with
       | .ok (.path _ a) => okJson (fun a => Json.mkObj [("path", encB a)]) a
       | .ok (.temp d s) => okJson (fun (d, s) => Json.mkObj [("temp", match s with | some s => encB s | none => Json.null),
            ("dir", match d with | some d => encB d | none => Json.null)]) (d, s)
       | .error e => excJson (excName e) "")]

def formH (j : Json) : Except String Json := do
  let body ← bytesAt j "body"
  let sched ← (← listAt j "sched").mapM fun v =>
    if v.isNull then pure none else some <$> v.getNat?
  let failAt := optNat j "failAt"
  let r := IOForm.parseForm (flag j "fixed") (put failAt) (fun s => .ok s) (← getNat j "chunk")
    (optNat j "cl") sched body []
  return match r with
  | some (.ok s) => okJson (fun s => Json.arr (s.map encB).toArray) s
  | some (.error .read) => excJson "ReadError" ""
  | some (.error (.parser _)) => excJson "Sink" ""
  | none => internalErrorJson "out of fuel"

def getNum (j : Json) : Except String IOLimit.Num := do
  match ← getStr j "kind" with
  | "nan" => return .nan
  | "inf" => return .inf
  | "ninf" => return .negInf
  | _ => return .fin (← (← field j "num").getInt?) (← getNat j "den1")

def limitH (j : Json) : Except String Json := do
  let m ← getNum (← field j "max")
  let ws ← (← listAt j "writes").mapM fun w => do
    let a ← w.getArr?
    return (← (a[0]!).getNat?, ← (a[1]!).getBool?)
  let fixed := flag j "fixed"
  if !IOLimit.accepts fixed m then return excJson "ValueError" ""
  let write := match ← getStr j "parser" with
    | "octet" => IOLimit.writeOctet fixed m
    | "qs" => IOLimit.writeQuerystring fixed m
    | _ => IOLimit.writeMultipart fixed m
  let step := fun (acc : Nat × List Nat) (w : Nat × Bool) =>
    let r := write acc.1 w
    (r.2, acc.2 ++ [r.1])
  let (_, ns) := ws.foldl step (0, [])
  if ns.sum != IOLimit.handed write 0 ws then return internalErrorJson "handed disagrees"
  return okJson toJson ns

def main : IO Unit :=
  runDriver [("octet", fun fn j => if fn == "run" then some (octetH j) else none),
             ("file", fun fn j => if fn == "disk" then some (fileH j) else none),
             ("form", fun fn j => if fn == "parse" then some (formH j) else none),
             ("limit", fun fn j => if fn == "write" then some (limitH j) else none)]
