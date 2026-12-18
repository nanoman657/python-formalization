import PyLean.Core

/-!
Model of `Lib/encodings/punycode.py` (RFC 3492), CPython 3.15.2.

Representation: a Python `str` is a `List Nat` of code points, `bytes` /
`bytearray` are `List Nat` of byte values. Python `int`s are `Nat` where the
source keeps them nonnegative and `Int` where the source can go negative
(`pos` starts at -1, the threshold `T` is computed from `36*(j+1) - bias`).

Loops are well-founded recursions (`termination_by`) where the decreasing
measure is the input size, and fuel elsewhere (`selectiveFind`'s measure is
`len(str) - pos`). Fuel is never a Python outcome: every `fuel` argument is
passed as a bound that the loop cannot exceed (see the notes on each def).
-/

namespace PyLean.Encodings.Punycode

open PyLean

/-- `punycode.py:70-75` threshold `T(j, bias)`: `36*(j+1) - bias` clamped to [1, 26]. -/
def T (j : Nat) (bias : Int) : Nat :=
  let res : Int := 36 * ((j : Int) + 1) - bias
  if res < 1 then 1 else if res > 26 then 26 else res.toNat

theorem T_bounds (j : Nat) (bias : Int) : 1 ≤ T j bias ∧ T j bias ≤ 26 := by
  unfold T
  dsimp only
  split <;> (try split) <;> omega

/-- `digits = b"abc...z0123456789"`, indexed by a value below 36. -/
def digitByte (i : Nat) : Nat := if i < 26 then 97 + i else 22 + i

/-- `punycode.py:78-89` `generate_generalized_integer`, the loop from `j`.
Termination: after the first step `N` becomes `(N - t) / (36 - t) < N` since
`t >= 1` and `36 - t >= 10`. -/
def genAux (bias : Int) (N j : Nat) : List Nat :=
  if h : N < T j bias then [digitByte N]
  else
    digitByte (T j bias + (N - T j bias) % (36 - T j bias))
      :: genAux bias ((N - T j bias) / (36 - T j bias)) (j + 1)
termination_by N
decreasing_by
  all_goals
    have := T_bounds j bias
    simp_wf
    exact Nat.lt_of_le_of_lt (Nat.div_le_self _ _) (by omega)

def generateGeneralizedInteger (N : Nat) (bias : Int) : List Nat := genAux bias N 0

/-- `punycode.py:91-103` `adapt`. The `while delta > 455` loop of the source
is `adaptAux` (`termination_by delta`: `delta // 35 < delta` once `455 < delta`).
`numchars >= 1` at every call site (it is `len(base)` after an insertion or
`baselen + points + 1`), so the division by `numchars` is the Python one. -/
def adaptAux (delta : Nat) : Nat × Nat :=
  if h : 455 < delta then
    let r := adaptAux (delta / 35)
    (r.1, r.2 + 36)
  else (delta, 0)
termination_by delta
decreasing_by omega

def adapt (delta : Nat) (first : Bool) (numchars : Nat) : Nat :=
  let d0 := if first then delta / 700 else delta / 2
  let d1 := d0 + d0 / numchars
  let r := adaptAux d1
  r.2 + (36 * r.1) / (r.1 + 38)

/-- `punycode.py:106-115` `generate_integers`: bias starts at 72. -/
def generateIntegersAux (baselen : Nat) : List Nat → Nat → Nat → List Nat
  | [], _, _ => []
  | delta :: deltas, points, bias =>
    generateGeneralizedInteger delta bias
      ++ generateIntegersAux baselen deltas (points + 1)
           (adapt delta (points == 0) (baselen + points + 1))

def generateIntegers (baselen : Nat) (deltas : List Nat) : List Nat :=
  generateIntegersAux baselen deltas 0 72

/-- `punycode.py:10-20` `segregate`, the extended part: `sorted(set(...))` of the
non-ASCII code points, modelled by inserting into a sorted list without
duplicates (the same result as `sorted(set(x))`). -/
def sortedInsert (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x < y then x :: y :: ys else if x == y then y :: ys else y :: sortedInsert x ys

def setSorted (xs : List Nat) : List Nat := xs.foldl (fun acc x => sortedInsert x acc) []

def segregate (text : List Nat) : List Nat × List Nat :=
  (text.filter (· < 128), setSorted (text.filter (fun c => ¬ (c < 128))))

/-- `punycode.py:22-28` `selective_len`: the count of characters below `max`. -/
def selectiveLen : List Nat → Nat → Nat
  | [], _ => 0
  | c :: cs, m => (if c < m then 1 else 0) + selectiveLen cs m

/-- `punycode.py:30-46` `selective_find`. `pos` is the index of the last
examined character (-1 at the start). Returns `(index, pos)`, or `(-1, -1)`
when `char` does not occur after `pos`. Termination: `pos` increases and is
bounded by `len(str)`. -/
def selectiveFindAux (s : List Nat) (char : Nat) (index : Int) (q : Nat) : Int × Int :=
  if _h : q ≥ s.length then (-1, -1)
  else
    let c := s.getD q 0
    if c == char then (index + 1, q)
    else if c < char then selectiveFindAux s char (index + 1) (q + 1)
    else selectiveFindAux s char index (q + 1)
termination_by s.length - q
decreasing_by all_goals omega

/-- Python `selective_find(str, char, index, pos)`: the loop examines position
`pos + 1` first. `pos` is -1 at the start, so the examined index is `(pos + 1).toNat`
(the source never passes `pos < -1`). -/
def selectiveFind (s : List Nat) (char : Nat) (index pos : Int) : Int × Int :=
  selectiveFindAux s char index (pos + 1).toNat

/-- The inner `while 1` loop of `insertion_unsort` for one extended character
`c`: repeatedly `selective_find`, emitting `delta - 1` for each occurrence.
`fuel` is `len(str) + 1`: `pos` strictly increases on each found occurrence
and never exceeds `len(str)`, so the loop runs at most `len(str)` times. -/
def unsortLoop (s : List Nat) (c : Nat) (fuel : Nat) (index pos delta oldindex : Int) :
    List Int × Int :=
  match fuel with
  | 0 => ([], oldindex)
  | fuel + 1 =>
    let (index', pos') := selectiveFind s c index pos
    if index' == -1 then ([], oldindex)
    else
      let delta' := delta + index' - oldindex
      let (rest, oi) := unsortLoop s c fuel index' pos' 0 index'
      ((delta' - 1) :: rest, oi)

/-- `punycode.py:48-68` `insertion_unsort`. -/
def insertionUnsortAux (s : List Nat) : List Nat → Nat → Int → List Int
  | [], _, _ => []
  | c :: cs, oldchar, oldindex =>
    let curlen := selectiveLen s c
    let delta : Int := ((curlen : Int) + 1) * ((c : Int) - (oldchar : Int))
    let (res, oi) := unsortLoop s c (s.length + 1) (-1) (-1) delta oldindex
    res ++ insertionUnsortAux s cs c oi

def insertionUnsort (s : List Nat) (extended : List Nat) : List Int :=
  insertionUnsortAux s extended 0x80 (-1)

/-- `punycode.py:117-124` `punycode_encode`. -/
def punycodeEncode (text : List Nat) : List Nat :=
  let (base, extended) := segregate text
  let deltas := insertionUnsort text extended
  let ext := generateIntegers base.length (deltas.map Int.toNat)
  if base.isEmpty then ext else base ++ [45] ++ ext

/-- ASCII uppercasing of a byte string, `bytes.upper()`. -/
def upperByte (b : Nat) : Nat := if 97 ≤ b ∧ b ≤ 122 then b - 32 else b

/-- `punycode.py:127-155` `decode_generalized_number`. `errors` is the Python
`errors` argument. Failures are `Py` exceptions: `UnicodeDecodeError` with the
message `"punycode|start|end|reason"` (the Python side formats it the same way).
Non-strict failures return `(extpos', none)`. Termination: `extpos` increases
through the `if h : extpos < ext.length` guard. -/
def decodeGenAux (ext : List Nat) (errors : String) (bias : Int) (extpos j : Nat)
    (result w : Nat) : Py (Nat × Option Nat) :=
  if h : extpos < ext.length then
    let char := ext[extpos]
    let extpos' := extpos + 1
    let digitOpt : Option Nat :=
      if 0x41 ≤ char ∧ char ≤ 0x5A then some (char - 0x41)
      else if 0x30 ≤ char ∧ char ≤ 0x39 then some (char - 22)
      else none
    match digitOpt with
    | none =>
      if errors == "strict" then
        .error (.named "UnicodeDecodeError"
          s!"punycode|{extpos}|{extpos'}|Invalid extended code point '{char}'")
      else .ok (extpos', none)
    | some digit =>
      let t := T j bias
      if digit < t then .ok (extpos', some (result + digit * w))
      else decodeGenAux ext errors bias extpos' (j + 1) (result + digit * w) (w * (36 - t))
  else if errors == "strict" then
    .error (.named "UnicodeDecodeError" s!"punycode|{extpos}|{extpos + 1}|incomplete punycode string")
  else .ok (extpos + 1, none)
termination_by ext.length - extpos
decreasing_by all_goals (simp_wf; omega)

def decodeGeneralizedNumber (ext : List Nat) (extpos : Nat) (bias : Int) (errors : String) :
    Py (Nat × Option Nat) :=
  decodeGenAux ext errors bias extpos 0 0 1

/-- `punycode.py:158-186` `insertion_sort`. `fuel = len(extended) + 1` bounds the
`while extpos < len(extended)` loop: every iteration consumes at least one byte
(`decode_generalized_number` returns `extpos' >= extpos + 1`), so the loop runs
at most `len(extended)` times. -/
def insertionSortAux (ext : List Nat) (errors : String) :
    Nat → List Nat → Int → Int → Int → Nat → Py (List Nat)
  | 0, base, _, _, _, _ => .ok base
  | fuel + 1, base, pos, char, bias, extpos =>
    if extpos < ext.length then do
      let (newpos, delta?) ← decodeGeneralizedNumber ext extpos bias errors
      match delta? with
      | none => .ok base
      | some delta =>
        let pos1 : Int := pos + (delta : Int) + 1
        let char1 : Int := char + pos1 / ((base.length : Int) + 1)
        if char1 > 0x10FFFF ∧ errors == "strict" then
          .error (.named "UnicodeDecodeError"
            s!"punycode|{pos1 - 1}|{pos1}|Invalid character U+{String.ofList (Nat.toDigits 16 char1.toNat)}")
        else
          -- `char` is reassigned to ord('?') in the non-strict case, and that
          -- value is what the next iteration starts from.
          let char2 : Int := if char1 > 0x10FFFF then 63 else char1
          let pos2 : Nat := (pos1 % ((base.length : Int) + 1)).toNat
          let base' := base.take pos2 ++ [char2.toNat] ++ base.drop pos2
          let bias' : Nat := adapt delta (extpos == 0) base'.length
          insertionSortAux ext errors fuel base' pos2 char2 bias' newpos
    else .ok base

def insertionSort (base : List Nat) (ext : List Nat) (errors : String) : Py (List Nat) :=
  insertionSortAux ext errors (ext.length + 1) base (-1) 0x80 72 0

/-- `punycode.py:188-210` `punycode_decode`, for `bytes` input. Returns the
decoded `str` as code points. -/
def asciiDecode (text : List Nat) (errors : String) : Py (List Nat) :=
  match text.findIdx? (· ≥ 128) with
  | none => .ok text
  | some i =>
    if errors == "strict" then
      .error (.named "UnicodeDecodeError" s!"ascii|{i}|{i + 1}|ordinal not in range(128)")
    else if errors == "replace" then
      .ok (text.map fun b => if b ≥ 128 then 0xFFFD else b)
    else .ok (text.filter (· < 128))

/-- `text.rfind(b"-")`: the last index of a dash, if any. -/
def lastDash (text : List Nat) : Option Nat :=
  (List.range text.length).reverse.find? (fun i => text.getD i 0 == 45)

def punycodeDecode (text : List Nat) (errors : String) : Py (List Nat) :=
  match lastDash text with
  | none => insertSortOr text 0 (text.map upperByte) errors
  | some pos =>
    match asciiDecode (text.take pos) errors with
    | .error e => .error e
    | .ok base => insertSortOr base (pos + 1) ((text.drop (pos + 1)).map upperByte) errors
where
  /-- The `try: insertion_sort(...) except UnicodeDecodeError as exc: re-raise
  with offset = pos + 1` clause. Errors from `insertion_sort` are positioned in
  `extended`, so the offset is added here. -/
  insertSortOr (base : List Nat) (offset : Nat) (ext : List Nat) (errors : String) : Py (List Nat) :=
    match insertionSort base ext errors with
    | .ok r => .ok r
    | .error (.named "UnicodeDecodeError" msg) =>
      .error (.named "UnicodeDecodeError" (shiftMsg offset msg))
    | .error e => .error e
  /-- Shift `start|end` by `offset` in a `"punycode|start|end|reason"` message. -/
  shiftMsg (offset : Nat) (msg : String) : String :=
    match msg.splitOn "|" with
    | [enc, s, e, reason] =>
      let s' := (s.toInt?.getD 0) + offset
      let e' := (e.toInt?.getD 0) + offset
      s!"{enc}|{s'}|{e'}|{reason}"
    | _ => msg

end PyLean.Encodings.Punycode
