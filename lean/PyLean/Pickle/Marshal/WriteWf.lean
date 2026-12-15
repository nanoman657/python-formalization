import PyLean.Pickle.Marshal.RefProps

/-!
`marshal.dumps` with the `WFILE` buffer mirrored (`Python/marshal.c`, CPython 3.15.2).

`Write.lean` keeps the output as one list: `w_byte` and `w_string` append and never ask the buffer for room,
so the failure paths of `w_reserve` (marshal.c:138-170) cannot be expressed there. This file runs the same walk
(`w_object` :462-497, `w_complex_object` :500-776, `w_ref` :383-435, `w_complete` :438-456, the byte writers
:124-240, the int and float writers :256-380) over the bytes-writer state of `WFILE` (:108-119):

* `size` is `PyBytes_GET_SIZE(wf.str)`, which `_PyMarshal_WriteObjectToString` starts at 50 (:1937);
  the write position `ptr` is `out.length`, and `end` is `size`;
* `failed` is `ptr == NULL`, which `w_reserve` sets (with `end` and `buf`) when `_PyBytes_Resize` fails (:163-166);
  `wf.str` is then `NULL`, `wf.error` stays `WFERR_OK` and the walk goes on, writing nothing;
* `limit` is the allocator, a stated abstraction: `_PyBytes_Resize` (and `PyBytes_FromStringAndSize`) to a size
  above the limit fails, and `none` never fails. The default of every entry point is `none`.

The walk's monad keeps the writer when it raises (`ExceptT WErr (StateM WFile)`), as `wf` survives in C, so a
statement can ask whether a resize was refused before an error code was set.

Two things stay as in `Write.lean`: the first error code ends the model's walk (C keeps going after `w_reserve`
sets `WFERR_NOMEMORY`, and a later `W_SIZE` in the same frame could overwrite it; only the
`PY_SSIZE_T_MAX` overflow reaches this), and `FILE *` writers (`w_flush`) are not modelled.
-/

namespace PyLean.Pickle.Marshal.Wf

open PyLean
open PyLean.Pickle.Marshal
open PyLean.Binary64 (F64)

/-- The bytes-writer part of `WFILE` (marshal.c:108-119). -/
structure WFile where
  /-- The bytes written so far (`wf.buf` up to `wf.ptr`). Not meaningful once `failed`: the bytes object is gone. -/
  out : List Nat := []
  /-- `p->hashtable` (`none` when `version < 3`), as in `WSt`. -/
  table : Option (List (Val × Nat)) := none
  /-- `PyBytes_GET_SIZE(wf.str)`, so `end - buf`. -/
  size : Nat := 50
  /-- `wf.ptr == NULL` (and `wf.str == NULL`): a `_PyBytes_Resize` failed. -/
  failed : Bool := false
  /-- The allocator: a resize to a size above it fails; `none` is an allocator that never fails. -/
  limit : Option Nat := none
  deriving Repr, Inhabited

abbrev WM := ExceptT WErr (StateM WFile)

def wErr {α : Type} (e : WErr) : WM α := throw e

/-- Whether `_PyBytes_Resize` (or `PyBytes_FromStringAndSize`) to `n` bytes fails on the allocator `limit`. -/
def allocFails (limit : Option Nat) (n : Nat) : Bool :=
  match limit with
  | none => false
  | some l => decide (l < n)

/-- `w_reserve` for a bytes writer (marshal.c:138-170), on top of the arithmetic of `wReserve` (RefProps.lean).
Returns `w_reserve`'s result: `true` when the buffer now has room. -/
def wReserveM (needed : Nat) : WM Bool := do
  let s ← get
  match wReserve s.failed s.size needed with
  | .alreadyFailed => return false                       -- :143-144
  | .noMemory => wErr .noMemory                          -- :158-161
  | .grown n =>
    if allocFails s.limit n then                         -- :163-166
      set { s with failed := true }
      return false
    else
      set { s with size := n }                           -- :168-170
      return true

/-- `w_byte` (marshal.c:124-127): `(p)->ptr != (p)->end || w_reserve((p), 1)`. -/
def wByte (c : Nat) : WM Unit := do
  let s ← get
  let room ← if !s.failed && s.out.length != s.size then pure true else wReserveM 1
  if room then
    modify fun s => { s with out := s.out ++ [c % 256] }

/-- `w_string` (marshal.c:173-195), to a bytes object. -/
def wString (b : List Nat) : WM Unit := do
  let s ← get
  let n := b.length
  if n == 0 || s.failed then return                      -- `!n || p->ptr == NULL`
  let m := s.size - s.out.length                         -- `p->end - p->ptr`
  let room ← if n ≤ m then pure true else wReserveM (n - m)
  if room then
    modify fun s => { s with out := s.out ++ b.map (· % 256) }

/-- `w_short` (marshal.c:198-202). -/
def wShort (x : Int) : WM Unit := do
  wByte (x % 256).toNat
  wByte (x / 256 % 256).toNat

/-- `w_long` (marshal.c:205-211): the low 32 bits, little-endian. -/
def wLong (x : Int) : WM Unit := do
  wByte (x % 256).toNat
  wByte (x / 2 ^ 8 % 256).toNat
  wByte (x / 2 ^ 16 % 256).toNat
  wByte (x / 2 ^ 24 % 256).toNat

/-- `W_SIZE` (marshal.c:214-224) on a 64-bit build. -/
def wSize (n : Nat) : WM Unit := do
  if n > size32Max then wErr .unmarshallable
  wLong n

/-- `w_pstring` (marshal.c:229-233). -/
def wPString (b : List Nat) : WM Unit := do
  wSize b.length
  wString b

/-- `w_short_pstring` (marshal.c:236-240): `Py_SAFE_DOWNCAST` to `unsigned char`. -/
def wShortPString (b : List Nat) : WM Unit := do
  wByte (b.length % 256)
  wString b

/-! ## Ints -/

/-- `do { w_short(d & MASK, p); d >>= 15; } while (d)` (marshal.c:285-289, :326-330). -/
def wShortsWhile (d : Nat) : WM Unit := do
  wShort (d % 2 ^ 15)
  if d / 2 ^ 15 ≠ 0 then wShortsWhile (d / 2 ^ 15)
termination_by d
decreasing_by omega

/-- The `for (i = 0; i < n - 1; i++)` loop of `_r_digits32` (marshal.c:280-287). -/
def wLowDigits : List Nat → WM Unit
  | [] => pure ()
  | d :: ds => do
    wShort (d % 2 ^ 15)
    wShort (d / 2 ^ 15 % 2 ^ 15)
    wLowDigits ds

/-- `_r_digits32` (marshal.c:256-295). -/
def rDigits32 (digits : List Nat) (negative : Bool) : WM Unit := do
  let n := digits.length
  let top := digits.getLastD 0
  let l := (n - 1) * marshalRatio + shortCount top
  if l > size32Max then wErr .unmarshallable
  wLong (if negative then -(l : Int) else l)
  wLowDigits digits.dropLast
  wShortsWhile top

/-- The `!long_export.digits` path of `w_PyLong` (marshal.c:315-331). -/
def wPyLongValue (x : Int) : WM Unit := do
  let absValue := x.natAbs
  let l := shortCount absValue
  wLong (if x < 0 then -(l : Int) else l)
  wShortsWhile absValue

/-- The digits path of `w_PyLong` (marshal.c:333-356). -/
def wPyLongDigits (x : Int) : WM Unit := rDigits32 (digits30 x.natAbs) (decide (x < 0))

/-- `w_PyLong` (marshal.c:299-357). -/
def wPyLong (x : Int) (flag : Nat) : WM Unit := do
  wByte (108 + flag)
  if x = 0 then wLong 0; return
  if fitsLong x then wPyLongValue x else wPyLongDigits x

/-! ## References -/

/-- `w_ref` (marshal.c:383-435): `some flag` to go on to `w_complex_object` with that
flag, `none` when a `TYPE_REF` was written. -/
def wRef (cfg : WCfg) (h : Heap) (shared : Bool) (version : Int) (v : Val) : WM (Option Nat) := do
  let s ← get
  let some t := s.table | return some 0
  if version < 3 then return some 0
  if cfg.unique v && !shared && !isInternedStr h v then return some 0
  match tableGet t v with
  | some w =>
    if w ≥ bit31 then wErr .unmarshallable  -- "cannot marshal recursion %T objects"
    wByte 114
    wLong w
    return none
  | none =>
    let w := t.length
    if w ≥ 0x7fffffff then wErr .unmarshallable  -- "too many objects"
    let w := if marksIncomplete h v then w + bit31 else w
    set { s with table := some (t ++ [(v, w)]) }
    return some 0x80

/-- `w_complete` (marshal.c:438-456): clear the mark. -/
def wComplete (cfg : WCfg) (shared : Bool) (version : Int) (v : Val) : WM Unit := do
  let s ← get
  let some t := s.table | return
  if version < 3 then return
  if cfg.unique v && !shared then return
  set { s with table := some (t.map fun (k, w) => if k == v then (k, w % bit31) else (k, w)) }

def liftExcept {α : Type} : Except WErr α → WM α
  | .ok a => pure a
  | .error e => throw e

/-- `PyOS_double_to_string(v, 'g', 17, 0, NULL)` (marshal.c:373); see `Write.floatStr`. -/
def floatStr (x : F64) : WM (List Nat) :=
  match Binary64.PyOS_double_to_string x 103 17 {} with
  | some (ps, _) => pure (Binary64.render ps)
  | none => throw (.py .modelFuel)

/-- `w_float_bin` (marshal.c:360-368). -/
def wFloatBin (x : F64) : WM Unit := wString (leBytes8 x)

/-- `w_float_str` (marshal.c:371-380). -/
def wFloatStr (x : F64) : WM Unit := do
  wShortPString (← floatStr x)

/-! ## The walk -/

/-- What `_PyMarshal_WriteObjectToString` returns once the walk is over (marshal.c:1951-1983), for the nested
writer a set's sort keys start: `none` is `NULL` (an exception is pending). -/
def finishString (r : Except WErr Unit) (s : WFile) : Except WErr (Option (List Nat)) :=
  match r with
  | .error (.py e) => .error (.py e)
  | .error _ => .ok none                    -- an error code: :1959-1979, returns NULL
  | .ok () => if s.failed then .ok none     -- `wf.str == NULL` with `wf.error == WFERR_OK`: :1980-1983
              else .ok (some s.out)

mutual

/-- `w_object` (marshal.c:462-497). `depth` is `p->depth` on entry, `cstack` the C frames
already in use, `shared` that `v` is known not to be uniquely referenced. -/
def wObject (cfg : WCfg) (h : Heap) (version : Int) (allowCode : Bool) :
    Nat → Nat → Nat → Bool → Option Val → WM Unit
  | 0, _, _, _, _ => throw (.py .modelFuel)
  | fuel + 1, depth, cstack, shared, v => do
    if cstack + 1 > cfg.stack then throw (.py (segfault "C stack overflow in w_object"))
    let depth := depth + 1
    if depth > maxDepth then wErr .nestedTooDeep
    match v with
    | none => wByte 48
    | some .none => wByte 78
    | some .stopIter => wByte 83
    | some .ellipsis => wByte 46
    | some .false => wByte 70
    | some .true => wByte 84
    | some x =>
      match ← wRef cfg h shared version x with
      | none => pure ()
      | some flag => wComplexObject cfg h version allowCode fuel depth (cstack + 1) shared x flag
termination_by structural fuel _ _ _ _ => fuel

/-- `w_complex_object` (marshal.c:500-776). -/
def wComplexObject (cfg : WCfg) (h : Heap) (version : Int) (allowCode : Bool) :
    Nat → Nat → Nat → Bool → Val → Nat → WM Unit
  | 0, _, _, _, _, _ => throw (.py .modelFuel)
  | fuel + 1, depth, cstack, shared, v, flag => do
    let obj : Obj := match v with
      | .emptyTuple => .tuple []
      | .ref a => h.get a
      | _ => .other "?"
    let wo (x : Option Val) : WM Unit := wObject cfg h version allowCode fuel depth cstack false x
    match obj with
    | .int x =>
      if !fitsLong x then wPyLong x flag
      else if x / 2 ^ 31 ≠ 0 ∧ x / 2 ^ 31 ≠ -1 then wPyLong x flag
      else
        wByte (105 + flag)
        wLong x
    | .float x =>
      if version > 1 then
        wByte (103 + flag)
        wFloatBin x
      else
        wByte (102 + flag)
        wFloatStr x
    | .complex re im =>
      if version > 1 then
        wByte (121 + flag)
        wString (leBytes8 re)
        wString (leBytes8 im)
      else
        wByte (120 + flag)
        wShortPString (← floatStr re)
        wShortPString (← floatStr im)
    | .bytes b =>
      wByte (115 + flag)
      wPString b
    | .str s interned =>
      if version ≥ 4 && isAscii s then
        if s.length < 256 then
          wByte ((if interned then 90 else 122) + flag)
          wShortPString s
        else
          wByte ((if interned then 65 else 97) + flag)
          wPString s
      else
        wByte ((if version ≥ 3 && interned then 116 else 117) + flag)
        wPString (utf8Bytes s)
    | .tuple items =>
      let n := items.length
      if version ≥ 4 && n < 256 then
        wByte (41 + flag)
        wByte n
      else
        wByte (40 + flag)
        wSize n
      items.forM wo
    | .list items =>
      wByte (91 + flag)
      wSize items.length
      items.forM wo
    | .dict kvs =>
      wByte (123 + flag)
      kvs.forM fun (k, x) => do wo (some k); wo (some x)
      wo none
    | .frozendict kvs =>
      if version < 6 then
        wByte 63
        wErr .unmarshallable
      wByte (125 + flag)
      kvs.forM fun (k, x) => do wo (some k); wo (some x)
      wo none
      wComplete cfg shared version v
    | .set xs | .frozenset xs =>
      wByte ((if obj matches .set _ then 60 else 62) + flag)
      wSize xs.length
      -- the sort keys: `_PyMarshal_WriteObjectToString(value, ...)` in a new writer (:654-702)
      let mut items : List (List Nat × Nat × Val) := []
      let mut i := 0
      let mut changed := false
      for x in setEntries (cfg.audit · version) (obj matches .set _) xs.length xs do
        if i == xs.length then
          changed := true
          break
        -- the audit event of the nested `_PyMarshal_WriteObjectToString` (:1933)
        match cfg.audit x version with
        | .raise _ => wErr .unmarshallable
        | _ => pure ()
        match ← liftExcept (writeString cfg h version allowCode (← get).limit fuel cstack x) with
        | none => wErr .unmarshallable
        | some dump =>
          items := items ++ [(dump, i, x)]
          i := i + 1
      if changed || i != xs.length then wErr .setChangedSize
      for (_, _, x) in sortKeys items do
        wObject cfg h version allowCode fuel depth cstack true (some x)
    | .code c =>
      if !allowCode then wErr .codeNotAllowed
      wByte (99 + flag)
      wLong c.argcount
      wLong c.posonlyargcount
      wLong c.kwonlyargcount
      wLong c.stacksize
      wLong c.flags
      wo c.code
      wo c.consts
      wo c.names
      wo c.localsplusnames
      wo c.localspluskinds
      wo c.filename
      wo c.name
      wo c.qualname
      wLong c.firstlineno
      wo c.linetable
      wo c.exceptiontable
      wComplete cfg shared version v
    | .bytearray b =>
      wByte (115 + flag)
      wPString b
    | .slice s t u =>
      if version < 5 then
        wByte 63
        wErr .unmarshallable
      wByte (58 + flag)
      wo s
      wo t
      wo u
      wComplete cfg shared version v
    | .other _ =>
      wByte (63 + flag)
      wErr .unmarshallable
termination_by structural fuel _ _ _ _ _ => fuel

/-- `_PyMarshal_WriteObjectToString` as the set branch calls it: a fresh `WFILE` (depth 0, its own
hashtable, a new 50-byte bytes object, :1937-1939) on the same C stack and the same allocator; `none` when it
returns `NULL`. -/
def writeString (cfg : WCfg) (h : Heap) (version : Int) (allowCode : Bool) (limit : Option Nat) :
    Nat → Nat → Val → Except WErr (Option (List Nat))
  | 0, _, _ => .error (.py .modelFuel)
  | fuel + 1, cstack, x =>
    if allocFails limit 50 then .ok none
    else
      let init : WFile :=
        { table := if version ≥ 3 then some [] else none, limit := limit }
      -- the element is held by `_PySet_NextEntryRef`, so it is not unique
      let (r, s) := (wObject cfg h version allowCode fuel 0 cstack true (some x)).run.run init
      finishString r s
termination_by structural fuel _ _ => fuel

end

/-- Enough fuel for any walk that does not overflow `stack` (see `Write.dumpsFuel`). -/
def dumpsFuel (cfg : WCfg) : Nat := 3 * cfg.stack + 6

/-- The writer `_PyMarshal_WriteObjectToString` builds (marshal.c:1936-1950): a 50-byte bytes object, and the
reference table when `version ≥ 3`. -/
def initFile (alloc : Option Nat) (version : Int) : WFile :=
  { table := if version ≥ 3 then some [] else none, limit := alloc }

/-- The writer after the walk of `marshal.dumps(v, version)` (marshal.c:1951). -/
def walkFile (cfg : WCfg) (alloc : Option Nat) (h : Heap) (v : Val) (version : Int) (allowCode : Bool) :
    Except WErr Unit × WFile :=
  (wObject cfg h version allowCode (dumpsFuel cfg) 0 0 false (some v)).run.run (initFile alloc version)

/-- `_PyMarshal_WriteObjectToString` without its audit event (marshal.c:1936-1983), on the allocator `alloc`.
* the 50-byte bytes object may not be allocated: `NULL`, `MemoryError` (:1937-1939);
* the walk ends with `wf.error == WFERR_OK` and `wf.str == NULL` (a resize failed): `NULL` with the pending
  `MemoryError` (:1980-1983);
* it ends with an error code: that code decides the exception, replacing a pending `MemoryError`
  (:1959-1979);
* otherwise the bytes. The final `_PyBytes_Resize` (:1951-1955) shrinks the object, which the allocator
  abstraction never refuses. -/
def dumpsCore (cfg : WCfg) (alloc : Option Nat) (h : Heap) (v : Val) (version : Int) (allowCode : Bool) :
    Py (List Nat) :=
  if allocFails alloc 50 then .error (WErr.noMemory.toPy)
  else
    match walkFile cfg alloc h v version allowCode with
    | (.error e, _) => .error e.toPy
    | (.ok (), s) => if s.failed then .error (WErr.noMemory.toPy) else .ok s.out

/-- `_PyMarshal_WriteObjectToString` with its audit event (marshal.c:1933), as `Write.dumps`. -/
def dumps (cfg : WCfg) (alloc : Option Nat) (h : Heap) (v : Val) (version : Int) (allowCode : Bool) :
    Py (List Nat) :=
  match cfg.audit v version with
  | .raise e => .error e
  | _ => dumpsCore cfg alloc h v version allowCode

end PyLean.Pickle.Marshal.Wf
