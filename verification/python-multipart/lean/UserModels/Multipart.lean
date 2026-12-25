import UserModels.Basic

/-!
`MultipartParser` (`python_multipart/multipart.py`, `write`, `_internal_write`,
`finalize`). The patch does not touch `_internal_write`.

`loop`/`iter` mirror `_internal_write` branch by branch, with the same buffer
indices, the same `marks` (including negative, look-behind marks), the same
`find`/`rfind` calls and the two boundary regular expressions.

`step` is a byte-at-a-time machine with none of that; it is the specification
the loop is proven against.

A data callback's slice is recorded as one event per byte, so event lists do not
depend on how slices are cut. A raised `MultipartParseError` is `none`.
`index` and the header counters are non-negative in the source.
-/

namespace UserModels.MP

open UserModels

inductive St where
  | start | startBoundary | headerFieldStart | headerField | headerValueStart | headerValue
  | headerValueAlmostDone | headersAlmostDone | partDataStart | partData | endBoundary | end_
  | boundaryPadding | preamble
  deriving DecidableEq, Repr

inductive Ev where
  | partBegin | data (b : UInt8) | partEnd | headerBegin | field (b : UInt8) | value (b : UInt8)
  | headerEnd | headersFinished | end_
  deriving DecidableEq, Repr

/-- The parser attributes that persist between writes (`flags` as its two bits). -/
structure A where
  st : St := .start
  ix : Nat := 0
  part : Bool := false                    -- FLAG_PART_BOUNDARY
  last : Bool := false                    -- FLAG_LAST_BOUNDARY
  cnt : Nat := 0                          -- _current_header_count
  hs : Nat := 0                           -- _current_header_size
  deriving DecidableEq, Repr

structure Cfg where
  b : Bytes                               -- the boundary as given
  maxCount : Nat := 8
  maxSize : Nat := 4224

/-- `self.boundary = b"\r\n--" + boundary`. -/
def Cfg.B (g : Cfg) : Bytes := CR :: LF :: HYPHEN :: HYPHEN :: g.b

/-- `TOKEN_CHARS`. -/
def isToken (c : UInt8) : Bool :=
  (decide (65 ≤ c) && decide (c ≤ 90)) || (decide (97 ≤ c) && decide (c ≤ 122))
    || (decide (48 ≤ c) && decide (c ≤ 57))
    || [33, 35, 36, 37, 38, 39, 42, 43, 45, 46, 94, 95, 96, 124, 126].contains c

def isWS (c : UInt8) : Bool := c == SPACE || c == TAB

abbrev Out := Option (List Ev × A)

def emit (es : List Ev) (r : Out) : Out := r.map fun p => (es ++ p.1, p.2)

def ret (es : List Ev) (a : A) : Out := some (es, a)

/-- State after a delimiter line: a new part's headers. -/
def A.newPart (a : A) : A := { a with st := .headerFieldStart, ix := 0, cnt := 0, hs := 0 }

/-! ## The byte-at-a-time specification -/

def stepSB (g : Cfg) (a : A) (c : UInt8) : Out :=
  if a.ix = g.B.length - 2 then
    if c = HYPHEN then ret [] { a with st := .endBoundary, ix := a.ix + 1 }
    else if isWS c then ret [] { a with st := .boundaryPadding, ix := 0 }
    else if c ≠ CR then none
    else ret [] { a with ix := a.ix + 1 }
  else if a.ix = g.B.length - 1 then
    if c ≠ LF then none else ret [.partBegin] a.newPart
  else if g.B[a.ix + 2]? ≠ some c then none
  else ret [] { a with ix := a.ix + 1 }

/-- A preamble mismatch re-reads the byte with `index = 0`. -/
def resetPre (a : A) (c : UInt8) : Out := ret [] { a with ix := if c = CR then 1 else 0 }

def stepPre (g : Cfg) (a : A) (c : UInt8) : Out :=
  if a.ix < g.B.length then
    if g.B[a.ix]? = some c then ret [] { a with ix := a.ix + 1 } else resetPre a c
  else if a.ix = g.B.length then
    if c = CR then ret [] { a with ix := g.B.length + 1 }
    else if c = HYPHEN then ret [] { a with ix := g.B.length + 2 }
    else if isWS c then ret [] { a with ix := g.B.length + 3 }
    else resetPre a c
  else if a.ix = g.B.length + 1 then
    if c = LF then ret [.partBegin] a.newPart else resetPre a c
  else if a.ix = g.B.length + 2 then
    if c = HYPHEN then ret [.end_] { a with st := .end_ } else resetPre a c
  else
    if isWS c then ret [] a
    else if c = CR then ret [] { a with ix := g.B.length + 1 }
    else resetPre a c

def stepHF (g : Cfg) (a : A) (c : UInt8) : Out :=
  if c = CR ∧ a.ix = 0 then ret [] { a with st := .headersAlmostDone }
  else if a.hs + 1 > g.maxSize then none
  else if c = COLON then
    if a.ix = 0 then none else ret [] { a with st := .headerValueStart, hs := a.hs + 1 }
  else if isToken c then ret [.field c] { a with ix := a.ix + 1, hs := a.hs + 1 }
  else none

def stepHV (g : Cfg) (a : A) (c : UInt8) : Out :=
  if c = CR then ret [.headerEnd] { a with st := .headerValueAlmostDone, hs := 0 }
  else if a.hs + 1 > g.maxSize then none
  else if c = LF then none
  else ret [.value c] { a with hs := a.hs + 1 }

def stepHFS (g : Cfg) (a : A) (c : UInt8) : Out :=
  if c = CR then stepHF g { a with st := .headerField, ix := 0 } c
  else if a.cnt + 1 > g.maxCount then none
  else emit [.headerBegin] (stepHF g { a with st := .headerField, ix := 0, cnt := a.cnt + 1, hs := 0 } c)

/-- `PART_DATA` with `index = 0`. -/
def stepPD0 (g : Cfg) (a : A) (c : UInt8) : Out :=
  if g.B[0]? = some c then ret [] { a with ix := 1 } else ret [.data c] a

/-- The bytes of the delimiter matched so far. -/
def held (g : Cfg) (a : A) : Bytes := (g.B ++ [if a.part then CR else HYPHEN]).take a.ix

/-- Not a delimiter after all: the held bytes are data, and `c` is re-read. -/
def miss (g : Cfg) (a : A) (c : UInt8) : Out :=
  emit ((held g a).map .data) (stepPD0 g { a with ix := 0, part := false, last := false } c)

def stepPD (g : Cfg) (a : A) (c : UInt8) : Out :=
  if a.ix = 0 then stepPD0 g a c
  else if a.ix < g.B.length then
    if g.B[a.ix]? = some c then ret [] { a with ix := a.ix + 1 } else miss g a c
  else if a.ix = g.B.length then
    if c = CR then ret [] { a with part := true, ix := a.ix + 1 }
    else if c = HYPHEN then ret [] { a with last := true, ix := a.ix + 1 }
    else if isWS c then ret [] { a with st := .boundaryPadding, part := true, ix := 0 }
    else miss g a c
  else if a.part then
    if c = LF then ret [.partEnd, .partBegin] { a.newPart with part := false } else miss g a c
  else
    if c = HYPHEN then ret [.partEnd, .end_] { a with st := .end_ } else miss g a c

/-- `PART_DATA_START` giving up: the bytes after the headers' CRLF were data. -/
def giveUp (g : Cfg) (a : A) (bytes : Bytes) (c : UInt8) : Out :=
  emit (bytes.map .data) (stepPD0 g { a with st := .partData, ix := 0, part := false, last := false } c)

def stepPDS (g : Cfg) (a : A) (c : UInt8) : Out :=
  if a.ix = 2 ∧ c ≠ HYPHEN then giveUp g a [] c
  else if a.ix < g.B.length then
    if g.B[a.ix]? = some c then ret [] { a with ix := a.ix + 1 }
    else giveUp g a ((g.B.take a.ix).drop 2) c
  else if a.ix = g.B.length then
    if c = CR then ret [] { a with part := true, last := false, ix := a.ix + 1 }
    else if c = HYPHEN then ret [] { a with part := false, last := true, ix := a.ix + 1 }
    else if isWS c then ret [] { a with st := .boundaryPadding, part := true, last := false, ix := 0 }
    else giveUp g a ((g.B.take a.ix).drop 2) c
  else if a.part = true ∧ c = LF then ret [.partEnd, .partBegin] { a.newPart with part := false, last := false }
  else if a.last = true ∧ c = HYPHEN then ret [.partEnd, .end_] { a with st := .end_, part := false, last := false }
  else giveUp g a ((held g a).drop 2) c

def stepPad (a : A) (c : UInt8) : Out :=
  if a.ix = 0 then
    if isWS c then ret [] a else if c = CR then ret [] { a with ix := 1 } else none
  else if c ≠ LF then none
  else if a.part then ret [.partEnd, .partBegin] { a.newPart with part := false }
  else ret [.partBegin] a.newPart

def step (g : Cfg) (a : A) (c : UInt8) : Out :=
  match a.st with
  | .start =>
    if c = CR ∨ c = LF then ret [] a
    else if c = HYPHEN then stepSB g { a with st := .startBoundary, ix := 0 } c
    else stepPre g { a with st := .preamble, ix := 0 } c
  | .startBoundary => stepSB g a c
  | .preamble => stepPre g a c
  | .headerFieldStart => stepHFS g a c
  | .headerField => stepHF g a c
  | .headerValueStart =>
    if c = SPACE then
      if a.hs + 1 > g.maxSize then none else ret [] { a with hs := a.hs + 1 }
    else stepHV g { a with st := .headerValue } c
  | .headerValue => stepHV g a c
  | .headerValueAlmostDone => if c ≠ LF then none else ret [] { a with st := .headerFieldStart }
  | .headersAlmostDone =>
    if c ≠ LF then none
    else ret [.headersFinished] { a with st := .partDataStart, ix := 2, part := false, last := false }
  | .partDataStart => stepPDS g a c
  | .partData => stepPD g a c
  | .boundaryPadding => stepPad a c
  | .endBoundary =>
    if a.ix = g.B.length - 1 then
      if c ≠ HYPHEN then none else ret [.end_] { a with st := .end_, ix := a.ix + 1 }
    else ret [] a
  | .end_ => ret [] a

def steps (g : Cfg) : A → Bytes → Out
  | a, [] => ret [] a
  | a, c :: s =>
    match step g a c with
    | none => none
    | some (es, a') => emit es (steps g a' s)

/-! ## The mirror of `_internal_write` -/

/-- Loop position, attributes and `marks`. -/
structure S where
  i : Nat
  a : A
  hf : Option Nat := none                 -- marks["header_field"]
  hv : Option Nat := none                 -- marks["header_value"]
  pd : Option Int := none                 -- marks["part_data"]

/-- `data[s:e]` for `0 <= s`, `0 <= e`. -/
def slice (d : Bytes) (s e : Nat) : Bytes := (d.take e).drop s

/-- `data.startswith(p, i, len(data))`. -/
def startsAt (d : Bytes) (i : Nat) (p : Bytes) : Bool := p.isPrefixOf (d.drop i)

/-- `data.find(p, i, len(data))`. -/
def findSub (p : Bytes) : Bytes → Option Nat
  | [] => if p = [] then some 0 else none
  | c :: s => if p.isPrefixOf (c :: s) then some 0 else (findSub p s).map (· + 1)

def findFrom (d : Bytes) (p : Bytes) (i : Nat) : Option Nat := (findSub p (d.drop i)).map (· + i)

/-- `re.search` for `B(?=look)` from `i`. -/
def searchRe (B : Bytes) (look : Bytes → Bool) : Bytes → Option Nat
  | [] => none
  | c :: s =>
    if B.isPrefixOf (c :: s) && look ((c :: s).drop B.length) then some 0
    else (searchRe B look s).map (· + 1)

def searchFrom (d B : Bytes) (look : Bytes → Bool) (i : Nat) : Option Nat :=
  (searchRe B look (d.drop i)).map (· + i)

/-- `\r\n|--|(?>[ \t]+)(?:\r\n|\r\Z|\Z)|\r\Z|-\Z|\Z` (`_preamble_re`). -/
def lookPre (r : Bytes) : Bool :=
  [CR, LF].isPrefixOf r || [HYPHEN, HYPHEN].isPrefixOf r
    || ((r.takeWhile isWS != [])
        && ([CR, LF].isPrefixOf (r.dropWhile isWS) || r.dropWhile isWS == [CR] || r.dropWhile isWS == []))
    || r == [CR] || r == [HYPHEN] || r == []

/-- `\r\n|--|[ \t]|\r\Z|-\Z|\Z` (`_boundary_re`). -/
def lookData (r : Bytes) : Bool :=
  [CR, LF].isPrefixOf r || [HYPHEN, HYPHEN].isPrefixOf r || (r.head?.any isWS)
    || r == [CR] || r == [HYPHEN] || r == []

/-- `data.rfind(boundary[:1], lo, len(data))`: the last CR at or after `lo`. -/
def rfindCR (d : Bytes) (lo : Nat) : Option Nat :=
  match (d.drop lo).reverse.findIdx? (· == CR) with
  | some k => some (d.length - 1 - k)
  | none => none

/-- "Tail may hold a partial boundary": the new `index`, given the old one (0). -/
def tailIndex (g : Cfg) (d : Bytes) (i : Nat) : Nat :=
  match rfindCR d (max i (d.length + 1 - g.B.length)) with
  | some k => if (d.drop k).isPrefixOf g.B then d.length - k else 0
  | none => 0

/-- `data_callback(name, end_i)`: the bytes handed to the callback. `entry` is
the state at entry of this `write`, whose `flags` select the look-behind. -/
def lookBehind (g : Cfg) (entry : A) (d : Bytes) (mark endI : Int) : Bytes :=
  if endI ≤ mark then []
  else if 0 ≤ mark then slice d mark.toNat endI.toNat
  else
    let n := (-mark).toNat
    (if n ≤ g.B.length then g.B.take n
     else if entry.part then (g.B ++ [CR, LF]).take n
     else if entry.last then (g.B ++ [HYPHEN, HYPHEN, CR, LF]).take n
     else [])
    ++ (if 0 < endI then slice d 0 endI.toNat else [])

def partData (g : Cfg) (entry : A) (d : Bytes) (pd : Option Int) (endI : Int) : List Ev :=
  match pd with
  | none => []
  | some m => (lookBehind g entry d m endI).map .data

abbrev It := Option (List Ev × S)

/-- `PART_DATA` after the bulk search: `c = data[i]`, `ix = index`, `prev = prev_index`. -/
def iterData (g : Cfg) (entry : A) (d : Bytes) (s : S) (i ix prev : Nat) (c : UInt8) : It :=
  let B := g.B
  -- `if index == 0 and prev_index > 0: i -= 1`, then `i += 1`
  let next (ix : Nat) := if ix = 0 ∧ 0 < prev then i else i + 1
  let go (es : List Ev) (a : A) (pd : Option Int) : It :=
    some (es, { s with i := next a.ix, a := a, pd := pd })
  let a := { s.a with ix := ix }
  if ix < B.length then
    if B[ix]? = some c then go [] { a with ix := ix + 1 } s.pd
    else go [] { a with ix := 0 } s.pd
  else if ix = B.length then
    if c = CR then go [] { a with part := true, ix := ix + 1 } s.pd
    else if c = HYPHEN then go [] { a with last := true, ix := ix + 1 } s.pd
    else if isWS c then
      go (partData g entry d s.pd ((i : Int) - B.length))
        { a with st := .boundaryPadding, part := true, ix := 0 } none
    else go [] { a with ix := 0 } s.pd
  else if ix = B.length + 1 then
    if a.part then
      if c = LF then
        some (partData g entry d s.pd ((i : Int) - ix) ++ [.partEnd, .partBegin],
          { s with i := i + 1, a := { a.newPart with part := false }, pd := none })
      else go [] { a with ix := 0, part := false } s.pd
    else if a.last then
      if c = HYPHEN then
        go (partData g entry d s.pd ((i : Int) - ix) ++ [.partEnd, .end_]) { a with st := .end_ } none
      else go [] { a with ix := 0, last := false } s.pd
    else go [] a s.pd
  else go [] a s.pd

/-- The preamble's delimiter search: `find`, a quick look, else the regex. -/
def preFound (B d : Bytes) (i : Nat) : Option Nat :=
  match findFrom d B i with
  | none => none
  | some i0 =>
    let after := i0 + B.length
    if after = d.length ∨ startsAt d after [CR, LF] ∨ startsAt d after [HYPHEN, HYPHEN]
        ∨ (after + 1 = d.length ∧ (d[after]? = some CR ∨ d[after]? = some HYPHEN)) then some i0
    else searchFrom d B lookPre i0

/-- The part-data search after `find` hit `i0` without a following CRLF. -/
def pdFound (B d : Bytes) (i0 : Nat) : Option Nat :=
  let after := i0 + B.length
  if after = d.length ∨ startsAt d after [HYPHEN, HYPHEN] ∨ startsAt d after [SPACE]
      ∨ startsAt d after [TAB]
      ∨ (after + 1 = d.length ∧ (d[after]? = some CR ∨ d[after]? = some HYPHEN)) then some i0
  else searchFrom d B lookData after

/-- The body of the `while i < length` loop. -/
def iter (g : Cfg) (entry : A) (d : Bytes) (s : S) (c : UInt8) : It :=
  let B := g.B
  let bl := B.length
  let len := d.length
  let i := s.i
  let a := s.a
  let to (i : Nat) (es : List Ev) (a : A) : It := some (es, { s with i := i, a := a })
  match a.st with
  | .start =>
    let i' := if c = CR ∨ c = LF then i + ((d.drop i).takeWhile (fun x => x == CR || x == LF)).length else i
    match d[i']? with
    | none => to len [] a
    | some c' => to i' [] { a with st := if c' = HYPHEN then .startBoundary else .preamble, ix := 0 }
  | .startBoundary =>
    if a.ix = 0 ∧ startsAt d i (B.drop 2) then to (i + (bl - 2)) [] { a with ix := bl - 2 }
    else if a.ix = bl - 2 then
      if c = HYPHEN then to (i + 1) [] { a with st := .endBoundary, ix := a.ix + 1 }
      else if isWS c then to (i + 1) [] { a with st := .boundaryPadding, ix := 0 }
      else if c ≠ CR then none
      else to (i + 1) [] { a with ix := a.ix + 1 }
    else if a.ix = bl - 1 then
      if c ≠ LF then none else to (i + 1) [.partBegin] a.newPart
    else if B[a.ix + 2]? ≠ some c then none
    else to (i + 1) [] { a with ix := a.ix + 1 }
  | .preamble =>
    if a.ix = 0 then
      match preFound B d i with
      | some i0 => to (i0 + bl) [] { a with ix := bl }
      | none => to len [] { a with ix := tailIndex g d i }
    else if a.ix < bl then
      if B[a.ix]? = some c then to (i + 1) [] { a with ix := a.ix + 1 }
      else to i [] { a with ix := 0 }
    else if a.ix = bl then
      if c = CR then to (i + 1) [] { a with ix := bl + 1 }
      else if c = HYPHEN then to (i + 1) [] { a with ix := bl + 2 }
      else if isWS c then to (i + 1) [] { a with ix := bl + 3 }
      else to i [] { a with ix := 0 }
    else if a.ix = bl + 1 then
      if c = LF then to (i + 1) [.partBegin] a.newPart else to i [] { a with ix := 0 }
    else if a.ix = bl + 2 then
      if c = HYPHEN then to (i + 1) [.end_] { a with st := .end_ } else to i [] { a with ix := 0 }
    else
      let i' := i + ((d.drop i).takeWhile isWS).length        -- `_BOUNDARY_PADDING_RE`
      match d[i']? with
      | none => to len [] a
      | some c' =>
        if c' = CR then to (i' + 1) [] { a with ix := bl + 1 } else to i' [] { a with ix := 0 }
  | .headerFieldStart =>
    if startsAt d i [CR, LF] then
      to (i + 2) [.headersFinished] { a with st := .partDataStart, ix := 2, part := false, last := false }
    else
      let a := { a with ix := 0 }
      if c ≠ CR then
        if a.cnt + 1 > g.maxCount then none
        else some ([.headerBegin],
          { s with a := { a with st := .headerField, cnt := a.cnt + 1, hs := 0 }, hf := some i })
      else some ([], { s with a := { a with st := .headerField }, hf := some i })
  | .headerField =>
    if c = CR ∧ a.ix = 0 then
      some ([], { s with i := i + 1, a := { a with st := .headersAlmostDone }, hf := none })
    else
      let colon := ((d.drop i).findIdx? (· == COLON)).map (· + i)
      let e := colon.getD len
      let amount := if colon = none then e - i else e - i + 1
      if a.hs + amount > g.maxSize then none
      else if (slice d i e).any (fun x => !isToken x) then none
      else
        let a := { a with ix := a.ix + (e - i), hs := a.hs + amount }
        match colon with
        | none => to len [] a
        | some k =>
          if a.ix = 0 then none
          else
            some ((match s.hf with | some m => (slice d m k).map .field | none => []),
              { s with i := k + 1, a := { a with st := .headerValueStart }, hf := none })
  | .headerValueStart =>
    if c = SPACE then
      if a.hs + 1 > g.maxSize then none else to (i + 1) [] { a with hs := a.hs + 1 }
    else some ([], { s with a := { a with st := .headerValue }, hv := some i })
  | .headerValue =>
    let cr := ((d.drop i).findIdx? (· == CR)).map (· + i)
    let e := cr.getD len
    if a.hs + (e - i) > g.maxSize then none
    else if (slice d i e).contains LF then none
    else
      let a := { a with hs := a.hs + (e - i) }
      match cr with
      | some k =>
        let es := (match s.hv with | some m => (slice d m k).map .value | none => []) ++ [.headerEnd]
        let a := { a with hs := 0 }
        if startsAt d k [CR, LF] then
          some (es, { s with i := k + 2, a := { a with st := .headerFieldStart }, hv := none })
        else some (es, { s with i := k + 1, a := { a with st := .headerValueAlmostDone }, hv := none })
      | none => to len [] a
  | .headerValueAlmostDone =>
    if c ≠ LF then none else to (i + 1) [] { a with st := .headerFieldStart }
  | .headersAlmostDone =>
    if c ≠ LF then none
    else to (i + 1) [.headersFinished] { a with st := .partDataStart, ix := 2, part := false, last := false }
  | .partDataStart =>
    let give (bytes : Bytes) (a : A) : It :=
      some (bytes.map .data, { s with a := { a with st := .partData, ix := 0 }, pd := some i })
    if a.ix = 2 ∧ c ≠ HYPHEN then give [] a
    else if a.ix < bl then
      if B[a.ix]? = some c then to (i + 1) [] { a with ix := a.ix + 1 }
      else give ((B.take a.ix).drop 2) a
    else if a.ix = bl then
      if c = CR then to (i + 1) [] { a with part := true, last := false, ix := a.ix + 1 }
      else if c = HYPHEN then to (i + 1) [] { a with part := false, last := true, ix := a.ix + 1 }
      else if isWS c then to (i + 1) [] { a with st := .boundaryPadding, part := true, last := false, ix := 0 }
      else give ((B.take a.ix).drop 2) a
    else if a.part = true ∧ c = LF then
      to (i + 1) [.partEnd, .partBegin] { a.newPart with part := false, last := false }
    else if a.last = true ∧ c = HYPHEN then
      to (i + 1) [.partEnd, .end_] { a with st := .end_, part := false, last := false }
    else
      let trailer := if a.part then CR else HYPHEN
      give (((B ++ [trailer]).take a.ix).drop 2) { a with part := false, last := false }
  | .partData =>
    if a.ix = 0 then
      match findFrom d B i with
      | some i0 =>
        let after := i0 + bl
        if startsAt d after [CR, LF] then
          some (partData g entry d s.pd i0 ++ [.partEnd, .partBegin],
            { s with i := after + 2, a := a.newPart, pd := none })
        else
          match pdFound B d i0 with
          | some j =>
            match d[j + bl - 1]? with
            | some c' => iterData g entry d s (j + bl - 1) (bl - 1) 0 c'
            | none => none                                   -- unreachable: the match lies in `data`
          | none => to len [] { a with ix := tailIndex g d i }
      | none => to len [] { a with ix := tailIndex g d i }
    else iterData g entry d s i a.ix a.ix c
  | .boundaryPadding =>
    if a.ix = 0 then
      let i' := i + ((d.drop i).takeWhile isWS).length
      match d[i']? with
      | none => to len [] a
      | some c' => if c' = CR then to (i' + 1) [] { a with ix := 1 } else none
    else if c = LF then
      if a.part then to (i + 1) [.partEnd, .partBegin] { a.newPart with part := false }
      else to (i + 1) [.partBegin] a.newPart
    else none
  | .endBoundary =>
    if a.ix = bl - 1 then
      if c ≠ HYPHEN then none else to (i + 1) [.end_] { a with st := .end_, ix := a.ix + 1 }
    else to (i + 1) [] a
  | .end_ => to len [] a

/-- `while i < length`. Running out of fuel is `none`; the equivalence theorem
shows it never happens. -/
def loop (g : Cfg) (entry : A) (d : Bytes) : Nat → S → It
  | fuel, s =>
    match d[s.i]? with
    | none => some ([], s)
    | some c =>
      match fuel with
      | 0 => none
      | fuel + 1 =>
        match iter g entry d s c with
        | none => none
        | some (es, s') => (loop g entry d fuel s').map fun p => (es ++ p.1, p.2)

/-- The `marks` dictionary left behind by the previous `write`. -/
def marksOf (a : A) : Option Nat × Option Nat × Option Int :=
  (if a.st = .headerField then some 0 else none,
   if a.st = .headerValue then some 0 else none,
   if a.st = .partData then some (-(a.ix : Int)) else none)

/-- The three `data_callback(..., remaining=True)` calls after the loop. -/
def flush (g : Cfg) (entry : A) (d : Bytes) (s : S) : List Ev × (Option Nat × Option Nat × Option Int) :=
  let len := d.length
  let endI : Int := (len : Int) - s.a.ix
  let e1 := match s.hf with | some m => (slice d m len).map Ev.field | none => []
  let e2 := match s.hv with | some m => (slice d m len).map Ev.value | none => []
  let e3 := partData g entry d s.pd endI
  (e1 ++ e2 ++ e3,
   (s.hf.map fun _ => 0, s.hv.map fun _ => 0, s.pd.map fun _ => endI - (len : Int)))

/-- A parser object: attributes and marks. -/
structure Obj where
  a : A := {}
  marks : Option Nat × Option Nat × Option Int := (none, none, none)

/-- `_internal_write`. -/
def write (g : Cfg) (o : Obj) (d : Bytes) : Option (List Ev × Obj) :=
  match loop g o.a d (4 * d.length + 4)
      { i := 0, a := o.a, hf := o.marks.1, hv := o.marks.2.1, pd := o.marks.2.2 } with
  | none => none
  | some (es, s) =>
    let f := flush g o.a d s
    some (es ++ f.1, { a := s.a, marks := f.2 })

/-! ## `write` with `max_size`, and `finalize` -/

/-- `data_len` after the `max_size` check (`write`); `none` is `max_size = inf`. -/
def truncate (max : Option Nat) (size : Nat) (d : Bytes) : Bytes :=
  match max with
  | none => d
  | some m => if size + d.length > m then d.take (m - size) else d

def writes (g : Cfg) (max : Option Nat) : Obj → Nat → List Bytes → Option (List Ev × Obj)
  | o, _, [] => some ([], o)
  | o, size, d :: ds =>
    match write g o (truncate max size d) with
    | none => none
    | some (es, o') =>
      (writes g max o' (size + (truncate max size d).length) ds).map fun p => (es ++ p.1, p.2)

/-- `finalize`: only a parser still in `PREAMBLE` raises. -/
def finalize (a : A) : Option Unit := if a.st = .preamble then none else some ()

/-- A new parser, `write` each chunk, `finalize`. -/
def parse (g : Cfg) (max : Option Nat) (chunks : List Bytes) : Option (List Ev) :=
  match writes g max {} 0 chunks with
  | none => none
  | some (es, o) => (finalize o.a).map fun _ => es

end UserModels.MP
