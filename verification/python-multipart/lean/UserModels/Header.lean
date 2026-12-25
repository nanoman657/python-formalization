import UserModels.Basic

/-!
`_parseparam` and `parse_options_header` (`python_multipart/multipart.py:199-257`).

A header is a `str` whose characters are all below 256 (bytes input is decoded
as latin-1, `multipart.py:230-231`), modelled as its latin-1 bytes. A `str`
with characters above U+00FF is outside the model.
-/

namespace UserModels.Header

open UserModels

def QUOTE : UInt8 := 34
def STAR : UInt8 := 42
def SEMI : UInt8 := 59
def BSL : UInt8 := 92

/-- `" \t"`, the only characters the parser strips. -/
def isWS (c : UInt8) : Bool := c == SPACE || c == TAB

/-- `str.lower` on one latin-1 character. -/
def lowerB (c : UInt8) : UInt8 :=
  if (65 ≤ c && c ≤ 90) || (192 ≤ c && c ≤ 214) || (216 ≤ c && c ≤ 222) then c + 32 else c

def lower (s : Bytes) : Bytes := s.map lowerB
def lstrip (s : Bytes) : Bytes := s.dropWhile isWS
def rstrip (s : Bytes) : Bytes := (s.reverse.dropWhile isWS).reverse
def strip (s : Bytes) : Bytes := rstrip (lstrip s)

/-- The scanning loop (`multipart.py:201-214`): split on `;` outside
quoted-strings. `cur` is `s[start:end]`. -/
def scan : Bool → Bool → Bytes → Bytes → List Bytes
  | _, _, cur, [] => [cur]
  | quoted, escaped, cur, c :: s =>
    if escaped then scan quoted false (cur ++ [c]) s
    else if quoted && c == BSL then scan quoted true (cur ++ [c]) s
    else if c == QUOTE then scan (!quoted) false (cur ++ [c]) s
    else if c == SEMI && !quoted then cur :: scan quoted false [] s
    else scan quoted false (cur ++ [c]) s

/-- `s.partition("=")`: key, whether "=" occurred, value. -/
def partitionEq (s : Bytes) : Bytes × Bool × Bytes :=
  match s.dropWhile (· != EQ) with
  | [] => (s, false, [])
  | _ :: v => (s.takeWhile (· != EQ), true, v)

/-- The body of the second loop (`multipart.py:218-220`). -/
def normalize (segment : Bytes) : Bytes :=
  let (key, eq, val) := partitionEq segment
  strip (if eq then lower (rstrip key) ++ [EQ] ++ lstrip val else segment)

def parseparam (s : Bytes) : List Bytes := (scan false false [] s).map normalize

/-- `str.replace` of the two characters `a b` by `z`, left to right, non-overlapping. -/
def replace2 (a b z : UInt8) : Bytes → Bytes
  | x :: y :: s => if x == a && y == b then z :: replace2 a b z s else x :: replace2 a b z (y :: s)
  | s => s

/-- Unquoting (`multipart.py:250-251`). -/
def unquote (val : Bytes) : Bytes :=
  if 2 ≤ val.length ∧ val.head? = some QUOTE ∧ val.getLast? = some QUOTE then
    replace2 BSL QUOTE QUOTE (replace2 BSL BSL BSL (val.drop 1).dropLast)
  else val

/-- `val[1:3] == ":\\" or val[:2] == "\\\\"` (`multipart.py:254-255`). -/
def ie6 (val : Bytes) : Bool := (val.drop 1).take 2 == [COLON, BSL] || val.take 2 == [BSL, BSL]

/-- `val.split("\\")[-1]`. -/
def afterLastBsl (val : Bytes) : Bytes := (val.reverse.takeWhile (· != BSL)).reverse

def FILENAME : Bytes := [102, 105, 108, 101, 110, 97, 109, 101]

/-- A `dict` as its items in insertion order; assignment keeps the first position. -/
abbrev Dict := List (Bytes × Bytes)

def insert : Dict → Bytes → Bytes → Dict
  | [], k, v => [(k, v)]
  | (k', v') :: d, k, v => if k' = k then (k, v) :: d else (k', v') :: insert d k v

/-- One iteration over `segments` (`multipart.py:236-256`). -/
def addSegment (options : Dict) (segment : Bytes) : Dict :=
  let (key, _, val) := partitionEq segment
  if key.contains STAR then options
  else
    let val := unquote val
    let val := if key = FILENAME ∧ ie6 val = true then afterLastBsl val else val
    insert options key val

/-- `parse_options_header` (`multipart.py:224-257`). -/
def parseOptionsHeader (value : Bytes) : Bytes × Dict :=
  if value = [] then ([], [])
  else if !value.contains SEMI then (strip (lower value), [])
  else
    match parseparam value with
    | [] => ([], [])                                        -- unreachable: `scan` is non-empty
    | ctype :: segments => (lower ctype, segments.foldl addSegment [])

end UserModels.Header
