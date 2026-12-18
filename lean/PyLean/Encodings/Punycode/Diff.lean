import PyLean.DiffCore
import PyLean.Encodings.Punycode.Model

/-!
Differential-testing handler for `punycode` cases (`"mod": "encodings_punycode"`).

Every argument is JSON: a `str` is a list of code points, `bytes` a list of byte
values, `errors` a string. A result is `{"ok": v}` or `{"exc", "msg"}` as for every
module; a `UnicodeDecodeError` is encoded as `msg = "<encoding>|<start>|<end>|<reason>"`
on both sides, so positions are compared too.
-/

namespace PyLean.Encodings.Punycode

open Lean PyLean PyLean.Diff

def encNats (l : List Nat) : Json := Json.arr (l.map toJson).toArray

def encInts (l : List Int) : Json := Json.arr (l.map toJson).toArray

def getNatL (j : Json) (key : String) : Except String (List Nat) := do
  let arr ← (← field j key).getArr?
  arr.toList.mapM (·.getNat?)

def getIntL (j : Json) (key : String) : Except String (List Int) := do
  let arr ← (← field j key).getArr?
  arr.toList.mapM (·.getInt?)

def okJ (v : Json) : Except String Json := .ok (Json.mkObj [("ok", v)])

def codecDecode (text : List Nat) (errors : String) : Py (List Nat × Nat) :=
  if errors == "strict" || errors == "replace" || errors == "ignore" then
    (fun r => (r, text.length)) <$> punycodeDecode text errors
  else .error (.named "UnicodeError" s!"Unsupported error handling: {errors}")

def run (fn : String) (j : Json) : Except String Json := do
  match fn with
  | "T" =>
    let n ← getNat j "j"
    let b ← getInt j "bias"
    okJ (toJson (T n b))
  | "generate_generalized_integer" =>
    let n ← getNat j "N"
    let b ← getInt j "bias"
    okJ (encNats (generateGeneralizedInteger n b))
  | "adapt" =>
    let d ← getNat j "delta"
    let f ← getBool j "first"
    let k ← getNat j "numchars"
    okJ (toJson (adapt d f k))
  | "generate_integers" =>
    let bl ← getNat j "baselen"
    let ds ← getNatL j "deltas"
    okJ (encNats (generateIntegers bl ds))
  | "segregate" =>
    let t ← getNatL j "text"
    let (b, e) := segregate t
    okJ (Json.arr #[encNats b, encNats e])
  | "selective_len" =>
    let t ← getNatL j "str"
    let m ← getNat j "max"
    okJ (toJson (selectiveLen t m))
  | "selective_find" =>
    let t ← getNatL j "str"
    let c ← getNat j "char"
    let i ← getInt j "index"
    let p ← getInt j "pos"
    let (a, b) := selectiveFind t c i p
    okJ (Json.arr #[toJson a, toJson b])
  | "insertion_unsort" =>
    let t ← getNatL j "str"
    let e ← getNatL j "extended"
    okJ (encInts (insertionUnsort t e))
  | "punycode_encode" =>
    let t ← getNatL j "text"
    okJ (encNats (punycodeEncode t))
  | "decode_generalized_number" =>
    let e ← getNatL j "extended"
    let p ← getNat j "extpos"
    let b ← getInt j "bias"
    let er ← getStr j "errors"
    let enc : Nat × Option Nat → Json := fun (a, r) =>
      Json.arr #[toJson a, match r with | none => Json.null | some v => toJson v]
    pure (encPy enc (decodeGeneralizedNumber e p b er))
  | "insertion_sort" =>
    let b ← getNatL j "base"
    let e ← getNatL j "extended"
    let er ← getStr j "errors"
    pure (encPy encNats (insertionSort b e er))
  | "punycode_decode" =>
    let t ← getNatL j "text"
    let er ← getStr j "errors"
    pure (encPy encNats (punycodeDecode t er))
  | "Codec.encode" =>
    let t ← getNatL j "input"
    okJ (Json.arr #[encNats (punycodeEncode t), toJson t.length])
  | "Codec.decode" | "IncrementalDecoder.decode" =>
    let t ← getNatL j "input"
    let er ← getStr j "errors"
    if fn == "Codec.decode" then
      pure (encPy (fun (r, n) => Json.arr #[encNats r, toJson n]) (codecDecode t er))
    else
      pure (encPy encNats (if er == "strict" || er == "replace" || er == "ignore" then
        punycodeDecode t er
      else .error (.named "UnicodeError" s!"Unsupported error handling: {er}")))
  | "IncrementalEncoder.encode" =>
    let t ← getNatL j "input"
    okJ (encNats (punycodeEncode t))
  | other => throw s!"unknown fn {other}"

def handler : Handler := fun fn j =>
  if fn ∈ ["T", "generate_generalized_integer", "adapt", "generate_integers", "segregate",
      "selective_len", "selective_find", "insertion_unsort", "punycode_encode",
      "decode_generalized_number", "insertion_sort", "punycode_decode", "Codec.encode",
      "Codec.decode", "IncrementalDecoder.decode", "IncrementalEncoder.encode"]
  then some (run fn j) else none

end PyLean.Encodings.Punycode
