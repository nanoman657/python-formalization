import PyLean.Pickle.Marshal.Read

/-!
`marshal.dumps` (`Python/marshal.c`, CPython 3.15.2): `marshal_dumps_impl` (:2112-2117),
`_PyMarshal_WriteObjectToString` (:1929-1983), `w_object` (:462-497),
`w_complex_object` (:500-776), `w_ref` (:383-435), `w_complete` (:438-456) and the byte
writers, over the heap of `Read.lean`.

Writing never stops on an error: `p->error` is set and the rest of the walk returns early or
writes into a buffer that is thrown away. Only the first error code survives (every
`w_object` returns at once when `p->error` is set), and it alone decides the exception
(:1955-1980), replacing any exception set on the way (`w_ref`'s "cannot marshal recursion"
message is replaced by "unmarshallable object"). So the model raises the code (`WErr`) at
the first error.

Reference counts are an input: `unique v` is `_PyObject_IsUniquelyReferenced(v)` when the
walk first meets `v`. A `set` element is never unique when written: `_PySet_NextEntryRef`
and the `items` tuple hold it (:654-713).

The C stack is modelled by `cstack`, the number of nested `w_object` frames, counted
across the nested writers that a set's sort keys start (:672-673); past `WCfg.stack` frames
CPython overflows its stack, the exception `segfault`. `MemoryError` and buffer objects other than
`bytearray` are out of scope. The audit hook is `WCfg.audit` (`AuditRes`); a set that changes during the
walk is the hook's `mutate`, and `setEntries` the entries the walk then meets.
-/

namespace PyLean.Pickle.Marshal

open PyLean
open PyLean.Binary64 (F64)

/-- `WFERR_*` (marshal.c:101-106). -/
inductive WErr where
  | unmarshallable
  | nestedTooDeep
  | noMemory
  | codeNotAllowed
  | setChangedSize
  /-- Not a marshal error: `segfault` or `modelFuel`. -/
  | py (e : PyExc)
  deriving Repr, DecidableEq, Inhabited

/-- What an audit hook does on the event `marshal.dumps` (`PySys_Audit("marshal.dumps", "Oi", x, version)`,
marshal.c:1933), which runs once at the start of every `_PyMarshal_WriteObjectToString`, the outermost call and
the one a set's sort keys start for each element (:672-673):
* `pass`: it returns;
* `raise e`: it raises `e`. The outermost call returns `NULL` with `e` set, which `marshal.dumps` raises; a
  nested call returns `NULL`, which the set branch turns into `WFERR_UNMARSHALLABLE` (:674-678), so `e` is lost;
* `mutate rest`: it returns after adding elements to, or removing them from, the `set` whose element it was
  called for, so that the entries `_PySet_NextEntryRef` meets after that element (:666) are `rest`, in order.
  Which entries those are depends on the hash table (an element added in a slot before the cursor is never met,
  one removed after it is skipped, a resize rehashes), so the hook names them. A frozenset cannot change, and
  the outermost call walks no set yet, so there it has no effect: the heap of `dumps` is the one the walk
  sees. A hook that changes some other set, or `__buffer__` code that changes a set, is out of scope. -/
inductive AuditRes where
  | pass
  | raise (e : PyExc)
  | mutate (rest : List Val)
  deriving Repr, DecidableEq, Inhabited

structure WCfg where
  /-- `_PyObject_IsUniquelyReferenced(v)` when the walk first meets `v`. -/
  unique : Val → Bool
  /-- Nested `w_object` frames the C stack holds. -/
  stack : Nat
  /-- The audit hook, per object and version. No hook is installed by default. -/
  audit : Val → Int → AuditRes := fun _ _ => .pass

structure WSt where
  /-- The bytes written so far. -/
  out : List Nat := []
  /-- `p->hashtable` (`none` when `version < 3`): object, value (index, with bit 31 while
  a code object, slice or frozendict is being written). -/
  table : Option (List (Val × Nat)) := none
  deriving Repr, Inhabited

abbrev WM := StateT WSt (Except WErr)

def wErr {α : Type} (e : WErr) : WM α := throw e

/-- `w_byte` (marshal.c:124-127). -/
def wByte (c : Nat) : WM Unit := modify fun s => { s with out := s.out ++ [c % 256] }

/-- `w_string` (marshal.c:173-195), to a bytes object. -/
def wString (b : List Nat) : WM Unit := modify fun s => { s with out := s.out ++ b.map (· % 256) }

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

/-- The number of base-`2 ^ 15` digits of `d` counted by `do { d >>= 15; l++; } while (d)`. -/
def shortCount (d : Nat) : Nat := if d < 2 ^ 15 then 1 else shortCount (d / 2 ^ 15) + 1
termination_by d
decreasing_by omega

/-- `do { w_short(d & MASK, p); d >>= 15; } while (d)` (marshal.c:285-289, :326-330). -/
def wShortsWhile (d : Nat) : WM Unit := do
  wShort (d % 2 ^ 15)
  if d / 2 ^ 15 ≠ 0 then wShortsWhile (d / 2 ^ 15)
termination_by d
decreasing_by omega

/-- The `for (i = 0; i < n - 1; i++)` loop of `_r_digits32` (marshal.c:280-287): two shorts
for each digit below the top one. -/
def wLowDigits : List Nat → WM Unit
  | [] => pure ()
  | d :: ds => do
    wShort (d % 2 ^ 15)
    wShort (d / 2 ^ 15 % 2 ^ 15)
    wLowDigits ds

/-- `_r_digits32` (marshal.c:256-295): `digits` are the 30-bit digits, least significant
first, the last nonzero. -/
def rDigits32 (digits : List Nat) (negative : Bool) : WM Unit := do
  let n := digits.length
  let top := digits.getLastD 0
  let l := (n - 1) * marshalRatio + shortCount top
  if l > size32Max then wErr .unmarshallable
  wLong (if negative then -(l : Int) else l)
  wLowDigits digits.dropLast
  wShortsWhile top

/-- The 30-bit digits of `|x|`, least significant first (`ob_digit`). -/
def digits30 (n : Nat) : List Nat :=
  if n < 2 ^ 30 then [n] else (n % 2 ^ 30) :: digits30 (n / 2 ^ 30)
termination_by n
decreasing_by omega

/-- Whether `x` fits a C `long` (`PyLong_AsLongAndOverflow` without overflow). -/
def fitsLong (x : Int) : Bool := decide (-(2 ^ 63) ≤ x) && decide (x < 2 ^ 63)

/-- The `!long_export.digits` path of `w_PyLong` (marshal.c:315-331), taken when `x` fits a
`long`: `l` counts the shorts of `|x|` with the sign, then the shorts follow. -/
def wPyLongValue (x : Int) : WM Unit := do
  let absValue := x.natAbs
  let l := shortCount absValue
  wLong (if x < 0 then -(l : Int) else l)
  wShortsWhile absValue

/-- The digits path of `w_PyLong` (marshal.c:333-356): `_r_digits32` over `ob_digit`. -/
def wPyLongDigits (x : Int) : WM Unit := rDigits32 (digits30 x.natAbs) (decide (x < 0))

/-- `w_PyLong` (marshal.c:299-357). `PyLong_Export` (Objects/longobject.c:6883-6922) gives
`value` when `x` fits a `long` and the digits otherwise. -/
def wPyLong (x : Int) (flag : Nat) : WM Unit := do
  wByte (108 + flag)
  if x = 0 then wLong 0; return
  if fitsLong x then wPyLongValue x else wPyLongDigits x

/-! ## References -/

def bit31 : Nat := 0x80000000

/-- `_Py_hashtable_get_entry`. -/
def tableGet (t : List (Val × Nat)) (v : Val) : Option Nat := (t.find? (·.1 == v)).map (·.2)

def isInternedStr (h : Heap) : Val → Bool
  | .ref a => match h.get a with | .str _ i => i | _ => false
  | _ => false

/-- Code objects, slices and frozendicts are marked while being written (:417). -/
def marksIncomplete (h : Heap) : Val → Bool
  | .ref a => match h.get a with | .code _ | .slice _ _ _ | .frozendict _ => true | _ => false
  | _ => false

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

/-- `PyFloat_Pack8(v, buf, 1)` on an IEEE little-endian build: the 64 bits, little-endian. -/
def leBytes8 (x : F64) : List Nat :=
  [x.bits % 256, x.bits / 2 ^ 8 % 256, x.bits / 2 ^ 16 % 256, x.bits / 2 ^ 24 % 256,
   x.bits / 2 ^ 32 % 256, x.bits / 2 ^ 40 % 256, x.bits / 2 ^ 48 % 256, x.bits / 2 ^ 56 % 256]

def liftExcept {α : Type} : Except WErr α → WM α
  | .ok a => pure a
  | .error e => throw e

/-! ## Unicode -/

def isAscii (s : List Nat) : Bool := s.all (· < 128)

/-- `PyUnicode_AsEncodedString(v, "utf8", "surrogatepass")`: never fails on a `str`. -/
def utf8Bytes (s : List Nat) : List Nat := s.flatMap UnicodeObj.utf8EncodeChar

/-- `PyOS_double_to_string(v, 'g', 17, 0, NULL)` (marshal.c:373). C returns `NULL` only when an
allocation fails (`Balloc` in `_Py_dg_dtoa`, or the buffer of `format_float_short`), and marshal.c:374-377
then sets `WFERR_NOMEMORY`; the model has no allocator, so it has no such branch. Its `none` is the
Binary64 dtoa model running out of fuel (`_Py_dg_dtoa`, Binary64/Dtoa.lean:244-245), reported as
`modelFuel`, which is never a Python outcome (as `rFloatStr` does with the strtod fuel). -/
def floatStr (x : F64) : WM (List Nat) :=
  match Binary64.PyOS_double_to_string x 103 17 {} with
  | some (ps, _) => pure (Binary64.render ps)
  | none => throw (.py .modelFuel)

/-- `w_float_bin` (marshal.c:360-368): `PyFloat_Pack8(v, buf, 1)` (the eight bytes
little-endian; an IEEE build never fails), then `w_string`. -/
def wFloatBin (x : F64) : WM Unit := wString (leBytes8 x)

/-- `w_float_str` (marshal.c:371-380): `PyOS_double_to_string(v, 'g', 17, 0)`, then
`w_short_pstring` of the text. -/
def wFloatStr (x : F64) : WM Unit := do
  wShortPString (← floatStr x)

/-! ## The walk -/

/-- Bytes compare by `memcmp` then length, as `PyList_Sort` on `(dump, index, value)`
compares them (the index breaks ties, so values are never compared). -/
def bytesLt : List Nat → List Nat → Bool
  | [], [] => false
  | [], _ :: _ => true
  | _ :: _, [] => false
  | a :: as, b :: bs => a < b || (a == b && bytesLt as bs)

def keyLt (x y : List Nat × Nat × Val) : Bool :=
  bytesLt x.1 y.1 || (x.1 == y.1 && x.2.1 < y.2.1)

/-- An insertion sort by `keyLt`; the keys are distinct (distinct indices), so any correct
sort gives this order. -/
def sortKeys (xs : List (List Nat × Nat × Val)) : List (List Nat × Nat × Val) :=
  xs.foldr (fun x acc => insertKey x acc) []
where
  insertKey (x : List Nat × Nat × Val) : List (List Nat × Nat × Val) → List (List Nat × Nat × Val)
    | [] => [x]
    | y :: ys => if keyLt x y then x :: y :: ys else y :: insertKey x ys

/-- The entries `_PySet_NextEntryRef(v, &pos, &value, &hash)` returns to the set branch's loop (marshal.c:666), from
the `n` entries `xs` of the set: after an element whose audit event (:672-673, :1933) the hook answers with `mutate rest`, the
entries left are `rest` when `isSet` (a frozenset cannot change). The loop breaks at the entry after its `n`th
(:667-671), so no entry past that one is asked for: `k` counts the entries still allowed before it. -/
def setEntries (audit : Val → AuditRes) (isSet : Bool) : Nat → List Val → List Val
  | _, [] => []
  | 0, x :: _ => [x]
  | k + 1, x :: rest =>
    x :: setEntries audit isSet k (match audit x with
      | .mutate r => if isSet then r else rest
      | _ => rest)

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
        match ← liftExcept (writeString cfg h version allowCode fuel cstack x) with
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

/-- `_PyMarshal_WriteObjectToString` as the set branch calls it: a fresh `WFILE` (depth 0,
its own hashtable) on the same C stack; `none` when it fails. -/
def writeString (cfg : WCfg) (h : Heap) (version : Int) (allowCode : Bool) :
    Nat → Nat → Val → Except WErr (Option (List Nat))
  | 0, _, _ => .error (.py .modelFuel)
  | fuel + 1, cstack, x =>
    let init : WSt := { table := if version ≥ 3 then some [] else none }
    -- the element is held by `_PySet_NextEntryRef`, so it is not unique
    match (wObject cfg h version allowCode fuel 0 cstack true (some x)).run init with
    | .ok (_, s) => .ok (some s.out)
    | .error (.py e) => .error (.py e)
    | .error _ => .ok none
termination_by structural fuel _ _ => fuel

end

/-- The exception `_PyMarshal_WriteObjectToString` raises for an error code (:1959-1979). -/
def WErr.toPy : WErr → PyExc
  | .noMemory => .named "MemoryError" ""
  | .nestedTooDeep => .valueError "object too deeply nested to marshal"
  | .codeNotAllowed => .valueError "marshalling code objects is disallowed"
  | .setChangedSize => .named "RuntimeError" "set changed size during iteration"
  | .unmarshallable => .valueError "unmarshallable object"
  | .py e => e

/-- Enough fuel for any walk that does not overflow `stack`: every nested model call is a
`w_object` frame, a `w_complex_object` frame or a nested writer, and each adds to the C
stack count or follows one that does. -/
def dumpsFuel (cfg : WCfg) : Nat := 3 * cfg.stack + 6

/-- `marshal.dumps(value, version, allow_code=...)` (`marshal_dumps_impl`, marshal.c:2112-2117,
and `_PyMarshal_WriteObjectToString`, :1929-1983). -/
def dumpsCore (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (allowCode : Bool) : Py (List Nat) :=
  let init : WSt := { table := if version ≥ 3 then some [] else none }
  match (wObject cfg h version allowCode (dumpsFuel cfg) 0 0 false (some v)).run init with
  | .ok (_, s) => .ok s.out
  | .error e => .error e.toPy

/-- `_PyMarshal_WriteObjectToString` with its audit event (marshal.c:1933): a hook that raises ends the call
with that exception; otherwise the walk. `dumpsCore` is the walk alone, which is `marshal.dumps` when no hook
is installed. -/
def dumps (cfg : WCfg) (h : Heap) (v : Val) (version : Int) (allowCode : Bool) : Py (List Nat) :=
  match cfg.audit v version with
  | .raise e => .error e
  | _ => dumpsCore cfg h v version allowCode

end PyLean.Pickle.Marshal
