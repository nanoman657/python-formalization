import Romi.DiffCore
import UserModels.Header
import UserModels.HeaderFile

open Lean Romi.Diff UserModels

def getB (j : Json) : Except String Bytes := do
  let a ← j.getArr?
  a.toList.mapM fun x => do return UInt8.ofNat (← x.getNat?)

def encB (b : Bytes) : Json := toJson (b.map (·.toNat))

def hdrH : Handler := fun fn j =>
  match fn with
  | "parse" => some do
    let r := Header.parseOptionsHeader (← getB (← field j "value"))
    return okJson id (Json.arr #[encB r.1, Json.arr (r.2.map fun p => Json.arr #[encB p.1, encB p.2]).toArray])
  | _ => none

def fileH : Handler := fun fn j =>
  match fn with
  | "name" => some do
    let nt ← getBool j "nt"
    let k ← getBool j "keep"
    let name ← getB (← field j "name")
    if nt then return okJson encB (HeaderFile.saveName nt k name)
    else
      let fixed ← getBool j "fixed"
      let dir ← getB (← field j "dir")
      let busy ← (← (← field j "busy").getArr?).toList.mapM getB
      return match HeaderFile.openKept fixed (busy.contains ·) k dir name with
      | .ok p => okJson encB p
      | .fileError => excJson "FileError" ""
      | .valueError => excJson "ValueError" ""
  | "spill" => some do
    let max := (j.getObjValAs? Nat "max").toOption
    let fixed ← getBool j "fixed"
    let ops ← (← (← field j "ops").getArr?).toList.mapM fun o => do
      return ({ isFlush := ← getBool o "flush", data := ← getB (← field o "data"), ok := ← getBool o "ok" } : HeaderFile.Op)
    let r := HeaderFile.run fixed max {} ops
    let f := r.1
    return okJson id (Json.mkObj [("content", encB f.obj.content), ("pos", toJson f.obj.pos),
      ("mem", toJson f.inMemory), ("size", toJson f.written), ("raised", toJson r.2)])
  | _ => none

def main : IO Unit := runDriver [("hdr", hdrH), ("file", fileH)]
