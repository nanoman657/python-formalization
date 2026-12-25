import Romi.DiffCore
import UserModels.QP
import UserModels.B64
import UserModels.QSForm
import UserModels.Multipart

/-! Difftest driver: byte strings travel as lists of integers. -/

open Lean Romi.Diff UserModels

def getBytes (j : Json) : Except String Bytes := do
  let a ← j.getArr?
  a.toList.mapM fun x => do return UInt8.ofNat (← x.getNat?)

def getChunks (j : Json) : Except String (List Bytes) := do
  let a ← (← field j "chunks").getArr?
  a.toList.mapM getBytes

def optNat (j : Json) (k : String) : Option Nat := (j.getObjValAs? Nat k).toOption

def encB (b : Bytes) : Json := toJson (b.map (·.toNat))

def encOpt {α} (enc : α → Json) : Option α → Json
  | some v => okJson enc v
  | none => excJson "Error" ""

def qpH : Handler := fun fn j =>
  match fn with
  | "orig" => some do return okJson encB (QP.run QP.writeOrig [] (← getChunks j))
  | "fixed" => some do return okJson encB (QP.run QP.writeFixed [] (← getChunks j))
  | "a2b" => some do return okJson encB (QP.a2bQP (← getChunks j).flatten)
  | _ => none

def b64H : Handler := fun fn j =>
  match fn with
  | "orig" => some do return encOpt encB (B64.run B64.writeOrig {} (← getChunks j))
  | "fixed" => some do return encOpt encB (B64.run B64.writeFixed {} (← getChunks j))
  | "strict" => some do return encOpt encB (B64.a2b true (← getChunks j).flatten)
  | "lax" => some do return encOpt encB (B64.a2b false (← getChunks j).flatten)
  | _ => none

def qsEv : QS.Ev → Json
  | .start => toJson "s"
  | .name b => toJson ["n", toString b.toNat]
  | .data b => toJson ["d", toString b.toNat]
  | .stop _ => toJson "e"

def qsH : Handler := fun fn j =>
  let fixed := (j.getObjValAs? Bool "fixed").toOption.getD false
  let strict := (j.getObjValAs? Bool "strict").toOption.getD false
  match fn with
  | "parse" => some do
    return encOpt (fun es => Json.arr (es.map qsEv).toArray)
      (QS.parse fixed strict (optNat j "max") (← getChunks j))
  | "form" => some do
    let lim : QS.Limits := { fields := optNat j "fields", size := optNat j "size" }
    return encOpt (fun l => Json.arr (l.map fun (n, v) =>
        Json.arr #[encB n, match v with | some v => encB v | none => Json.null]).toArray)
      (QS.formFields fixed strict lim (← getChunks j))
  | _ => none

def mpEv : MP.Ev → Json
  | .partBegin => toJson "B"
  | .data b => toJson ["d", toString b.toNat]
  | .partEnd => toJson "E"
  | .headerBegin => toJson "H"
  | .field b => toJson ["f", toString b.toNat]
  | .value b => toJson ["v", toString b.toNat]
  | .headerEnd => toJson "h"
  | .headersFinished => toJson "F"
  | .end_ => toJson "Z"

def stName : MP.St → String
  | .start => "START" | .startBoundary => "START_BOUNDARY" | .headerFieldStart => "HEADER_FIELD_START"
  | .headerField => "HEADER_FIELD" | .headerValueStart => "HEADER_VALUE_START"
  | .headerValue => "HEADER_VALUE" | .headerValueAlmostDone => "HEADER_VALUE_ALMOST_DONE"
  | .headersAlmostDone => "HEADERS_ALMOST_DONE" | .partDataStart => "PART_DATA_START"
  | .partData => "PART_DATA" | .endBoundary => "END_BOUNDARY" | .end_ => "END"
  | .boundaryPadding => "BOUNDARY_PADDING" | .preamble => "PREAMBLE"

def mpH : Handler := fun fn j =>
  match fn with
  | "parse" => some do
    let g : MP.Cfg :=
      { b := ← getBytes (← field j "b"), maxCount := ← getNat j "mc", maxSize := ← getNat j "ms" }
    let r := MP.writes g (optNat j "max") {} 0 (← getChunks j)
    return encOpt (fun (es, o) => Json.mkObj
      [("ev", Json.arr (es.map mpEv).toArray), ("st", toJson (stName o.a.st)),
       ("ix", toJson o.a.ix), ("fin", toJson (MP.finalize o.a).isSome)]) r
  | _ => none

def main : IO Unit := runDriver [("qp", qpH), ("b64", b64H), ("qs", qsH), ("mp", mpH)]
