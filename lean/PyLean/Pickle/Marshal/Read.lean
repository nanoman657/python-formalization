import PyLean.Core
import PyLean.UnicodeObj.CodecUtf8
import PyLean.Binary64.Dtoa

/-!
`marshal.loads` (`Python/marshal.c`, CPython 3.15.2): `marshal_loads_impl` (:2135-2153),
`read_object` (:1786-1806), `r_object` (:1199-1783) and its readers on the in-memory path
(`p->ptr != NULL`).

Objects live on a heap and values are addresses, so the reference list `p->refs` can make
objects shared and cyclic, and a tuple can be reached through `TYPE_REF` before its slots
are filled (`Obj.tuple` keeps `NULL` slots as `none`). Python's own operations that
`r_object` calls on loaded values are mirrored where they decide the outcome:
`PyDict_SetItem` and `PySet_Add` hash the key (`hashCk`) and look it up by equality
(`pyEq`), and their `TypeError` is reworded by `dict_unhashable_type` and
`set_unhashable_type`.

Scope, stated as limits:
* `MemoryError` is not modelled: `PyTuple_New(n)`, `PyList_New(n)` and `PyLongWriter_Create`
  allocate the declared size before any element is read.
* The audit hook of `read_object` (`PySys_Audit`, :1793-1801) is `Cfg.audit`, on the event `LoadEv`;
  `readObjectCore` and `loadsCore` are the walk after it, the reader with no hook installed.
* A code object (`TYPE_CODE` with `allow_code=True` and every field read) goes through
  `_PyCode_Validate` and `_PyCode_New`, given here as the abstract `Cfg.newCode`. A code
  object then hashes and compares by identity only.
* Reading from a file (`marshal.load`) is modelled only by `RSt.readable`, which changes the
  message of a short `r_string` read (marshal.c:926-927). The stream's `read(0)` type check is
  in `Pieces.lean`; the stream's `read() returned too much data` error is not modelled.
* A segmentation fault in CPython is the exception `segfault`, which is not a Python
  outcome: properties state that it does not happen.
-/

namespace PyLean.Pickle.Marshal

open PyLean
open PyLean.Binary64 (F64)

/-- Values `r_object` returns without allocating, and heap addresses. -/
inductive Val where
  | none
  | false
  | true
  | ellipsis
  /-- `PyExc_StopIteration`, the class (`TYPE_STOPITER`). -/
  | stopIter
  /-- `PyTuple_New(0)`, the empty-tuple singleton. -/
  | emptyTuple
  | ref (a : Nat)
  deriving Repr, DecidableEq, Inhabited

/-- The fields `r_object` reads for `TYPE_CODE` (marshal.c:1594-1638). -/
structure CodeFields where
  argcount : Int
  posonlyargcount : Int
  kwonlyargcount : Int
  stacksize : Int
  flags : Int
  code : Val
  consts : Val
  names : Val
  localsplusnames : Val
  localspluskinds : Val
  filename : Val
  name : Val
  qualname : Val
  firstlineno : Int
  linetable : Val
  exceptiontable : Val
  deriving Repr, DecidableEq, Inhabited

inductive Obj where
  | int (i : Int)
  | float (x : F64)
  | complex (re im : F64)
  | bytes (b : List Nat)
  /-- Code points, and whether the object is interned. -/
  | str (s : List Nat) (interned : Bool)
  /-- Slots; `none` is a `NULL` slot not yet filled. -/
  | tuple (items : List (Option Val))
  | list (items : List (Option Val))
  | dict (kvs : List (Val × Val))
  | frozendict (kvs : List (Val × Val))
  /-- Elements in insertion order; iteration order is not modelled. -/
  | set (xs : List Val)
  | frozenset (xs : List Val)
  | slice (start stop step : Val)
  | code (c : CodeFields)
  /-- Only as `dumpsCore` input: a `bytearray` (a buffer object that is not `bytes`). -/
  | bytearray (b : List Nat)
  /-- Only as `dumpsCore` input: an object of a type marshal does not support. -/
  | other (tname : String)
  deriving Repr, DecidableEq, Inhabited

abbrev Heap := List Obj

def Heap.get (h : Heap) (a : Nat) : Obj := h.getD a default

/-- Not a Python outcome: CPython dereferences a `NULL` slot. -/
def segfault (what : String) : PyExc := .named "SIGSEGV" what

def eofError (msg : String) : PyExc := .named "EOFError" msg

/-- `MAX_MARSHAL_STACK_DEPTH` on Linux (marshal.c:43-55). -/
def maxDepth : Nat := 2000

/-- `SIZE32_MAX` (marshal.c:213). -/
def size32Max : Int := 0x7FFFFFFF

/-- The audit event `read_object` raises before it reads (marshal.c:1793-1801): `marshal.loads` with the bytes
from `rf.ptr` to `rf.end` (all of them, trailing bytes included) on the in-memory path, `marshal.load` with no
arguments when reading a file. -/
inductive LoadEv where
  | loads (data : List Nat)
  | load
  deriving Repr, DecidableEq, Inhabited

structure RSt where
  /-- The buffer, `rf.ptr` to `rf.end`. -/
  data : List Nat
  /-- `rf.ptr - s`. -/
  pos : Nat := 0
  /-- `rf.refs`; `none` is the `Py_None` placeholder of `r_ref_reserve`. -/
  refs : List (Option Val) := []
  heap : Heap := []
  /-- `rf.readable` is set (a file, `marshal.load`). A short `r_string` read then reports
  `EOF read where not expected` (marshal.c:926-927), not `marshal data too short` (:873-874). -/
  readable : Bool := false
  /-- Tuples and frozendicts whose hash is cached although no dict key or set element reaches them: the
  tuples under a key that `PyDict_SetItem` or `PySet_Add` found equal to a stored one and dropped
  (the hash was computed and stored on the dropped key's tuples, but only the stored key is kept).
  The full cache is `cacheOf heap ++ hashed`. -/
  hashed : List Nat := []
  deriving Repr, Inhabited

abbrev RM := StateT RSt (Except PyExc)

def liftPy {α : Type} : Py α → RM α
  | .ok a => pure a
  | .error e => throw e

/-! ## Readers -/

/-- `r_string` on the `loads` path (marshal.c:867-879). -/
def rString (n : Nat) : RM (List Nat) := do
  let s ← get
  let left := s.data.length - s.pos
  if left < n then
    throw (eofError (if s.readable then "EOF read where not expected" else "marshal data too short"))
  set { s with pos := s.pos + n }
  return (s.data.drop s.pos).take n

/-- `r_byte` on the `loads` path (marshal.c:935-959): `(unsigned char) *p->ptr++`. -/
def rByte : RM Nat := do
  let s ← get
  if s.pos < s.data.length then
    set { s with pos := s.pos + 1 }
    return s.data.getD s.pos 0 % 256
  throw (eofError "EOF read where not expected")

/-- Little-endian unsigned value of a byte list. -/
def leNat : List Nat → Nat
  | [] => 0
  | b :: bs => b % 256 + 256 * leNat bs

/-- Two's-complement reading of the low `bits` bits of `x`. -/
def signed (bits : Nat) (x : Nat) : Int :=
  if x % 2 ^ bits < 2 ^ (bits - 1) then (x % 2 ^ bits : Nat) else (x % 2 ^ bits : Nat) - (2 ^ bits : Int)

/-- `r_short` (marshal.c:962-975). On error C returns -1 with the exception set, and every
caller (`_w_digits32`) tests `md < 0` and keeps the exception, so the model raises. -/
def rShort : RM Int := do
  let b ← rString 2
  return signed 16 (leNat b)

/-- `r_long` (marshal.c:978-995), sign-extended from 32 bits. Every caller tests the error
right after the call, so the model raises. -/
def rLong : RM Int := do
  let b ← rString 4
  return signed 32 (leNat b)

/-- `r_long64` (marshal.c:999-1008): `_PyLong_FromByteArray(buf, 8, little, signed)`. -/
def rLong64 : RM Int := do
  let b ← rString 8
  return signed 64 (leNat b)

/-- `PyLong_MARSHAL_BASE` (marshal.c:247). -/
def marshalBase : Int := 2 ^ 15

/-- `marshal_ratio`: 30-bit digits on this build (`layout->bits_per_digit / 15`). -/
def marshalRatio : Nat := 2

/-- The inner `for (j ...)` loops of `_w_digits32` (marshal.c:1023-1050): `cnt - j` shorts
remain; `top` is the loop for the top digit, which also refuses a zero last short. -/
def digitShorts (top : Bool) (cnt : Nat) : Nat → Nat → Nat → RM Nat
  | 0, _, d => pure d
  | r + 1, j, d => do
    let md ← rShort
    if md < 0 ∨ md > marshalBase then
      throw (.valueError "bad marshal data (digit out of range in long)")
    if top ∧ md = 0 ∧ j = cnt - 1 then
      throw (.valueError "bad marshal data (unnormalized long data)")
    digitShorts top cnt r (j + 1) (d + md.toNat * 2 ^ (15 * j))

/-- The outer `for (i = 0; i < size - 1; i++)` of `_w_digits32` (marshal.c:1020-1030). -/
def lowDigits : Nat → RM (List Nat)
  | 0 => pure []
  | k + 1 => do
    let d ← digitShorts false marshalRatio marshalRatio 0 0
    let ds ← lowDigits k
    return d :: ds

/-- Value of little-endian base-`2 ^ 30` digits. -/
def digitsValue : List Nat → Nat
  | [] => 0
  | d :: ds => d + 2 ^ 30 * digitsValue ds

/-- `r_PyLong` (marshal.c:1063-1113) with `_w_digits32` (:1012-1059). C's `/` and `%`
truncate towards zero, so `n = 0` gives one digit and no top shorts. -/
def rPyLong : RM Int := do
  let n ← rLong
  if n < -size32Max ∨ n > size32Max then
    throw (.valueError "bad marshal data (long size out of range)")
  let size : Int := 1 + Int.tdiv ((n.natAbs : Int) - 1) marshalRatio
  let shortsTop : Int := 1 + Int.tmod ((n.natAbs : Int) - 1) marshalRatio
  let lows ← lowDigits (size.toNat - 1)
  let top ← digitShorts true shortsTop.toNat shortsTop.toNat 0 0
  let mag : Int := digitsValue (lows ++ [top])
  -- PyLongWriter_Finish normalizes, so a zero magnitude is 0 whatever the sign.
  return if n < 0 then -mag else mag

/-- `r_float_bin` (marshal.c:1116-1122): `PyFloat_Unpack8(buf, 1)`, the eight bytes
little-endian. -/
def rFloatBin : RM F64 := do
  let b ← rString 8
  return F64.ofBits (leNat b)

/-- `r_float_str` (marshal.c:1127-1143): a length byte, that many bytes, a `NUL`, and
`PyOS_string_to_double(buf, NULL, NULL)`. -/
def rFloatStr : RM F64 := do
  let n ← rByte
  let b ← rString n
  match Binary64.PyOS_string_to_double (b ++ [0]) 0 false none with
  | none => throw .modelFuel
  | some (r, _) => liftPy r

/-! ## The reference list -/

/-- `r_ref_reserve` (marshal.c:1147-1160). -/
def rRefReserve (flag : Bool) : RM Nat := do
  if flag then
    let s ← get
    let idx := s.refs.length
    if idx ≥ 0x7ffffffe then throw (.valueError "bad marshal data (index list too large)")
    set { s with refs := s.refs ++ [none] }
    return idx
  else return 0

/-- `r_ref_insert` (marshal.c:1171-1179) for a non-`NULL` object. -/
def rRefInsert (o : Val) (idx : Nat) (flag : Bool) : RM Val := do
  if flag then modify fun s => { s with refs := s.refs.set idx (some o) }
  return o

/-- `r_ref` (marshal.c:1186-1196). -/
def rRef (o : Val) : RM Val := do
  modify fun s => { s with refs := s.refs ++ [some o] }
  return o

/-- The `R_REF` macro (marshal.c:1225-1228). -/
def rRefIf (flag : Bool) (o : Val) : RM Val := if flag then rRef o else pure o

def alloc (o : Obj) : RM Val := do
  let s ← get
  set { s with heap := s.heap ++ [o] }
  return .ref s.heap.length

def setObj (a : Nat) (o : Obj) : RM Unit :=
  modify fun s => { s with heap := s.heap.set a o }

def getObj (a : Nat) : RM Obj := do return (← get).heap.get a

/-! ## Hashing and equality of loaded values -/

/-- `Py_TYPE(v)->tp_name`. -/
def typeName (h : Heap) : Val → String
  | .none => "NoneType"
  | .false | .true => "bool"
  | .ellipsis => "ellipsis"
  | .stopIter => "type"
  | .emptyTuple => "tuple"
  | .ref a =>
    match h.get a with
    | .int _ => "int" | .float _ => "float" | .complex _ _ => "complex"
    | .bytes _ => "bytes" | .str _ _ => "str" | .tuple _ => "tuple" | .list _ => "list"
    | .dict _ => "dict" | .frozendict _ => "frozendict" | .set _ => "set"
    | .frozenset _ => "frozenset" | .slice _ _ _ => "slice" | .code _ => "code"
    | .bytearray _ => "bytearray" | .other t => t

def unhashable (h : Heap) (v : Val) : PyExc := .typeError s!"unhashable type: '{typeName h v}'"

/-- The tuples and frozendicts that hashing `v` caches: `v` itself when it is one, and what its hash
descends into: the items of a tuple, the values of a frozendict (its keys were hashed when they were
inserted), the three parts of a slice. `f` bounds the descent; a hashed object is acyclic, so
`heap.length` suffices. -/
def reach (h : Heap) : Nat → Val → List Nat
  | 0, _ => []
  | f + 1, .ref a =>
    match h.get a with
    | .tuple items => a :: items.flatMap (fun | some x => reach h f x | none => [])
    | .frozendict kvs => a :: kvs.flatMap (fun (_, x) => reach h f x)
    | .slice s t u => reach h f s ++ reach h f t ++ reach h f u
    | _ => []
  | _, _ => []

/-- The hashes `ob_hash`/`ma_hash` that are stored because a dict or set holds the key: every key of a
dict or frozendict and every element of a set or frozenset was hashed when it was added, so the
tuples and frozendicts under it are cached. -/
def cacheOf (h : Heap) : List Nat :=
  h.flatMap fun
    | .dict kvs | .frozendict kvs => kvs.flatMap fun (k, _) => reach h h.length k
    | .set xs | .frozenset xs => xs.flatMap (reach h h.length)
    | _ => []

/-- Whether `PyObject_Hash(v)` succeeds, and the cache afterwards. `hc` is the set of tuples and
frozendicts whose hash is already stored (`cacheOf heap ++ RSt.hashed`): `tuple_hash` and `frozendict_hash` return
the stored hash before anything else (Objects/tupleobject.c:375-378, Objects/dictobject.c:8406-8409),
so a cached object costs no stack and cannot overflow it. Otherwise they guard the descent with
`_Py_EnterRecursiveCall` (Objects/tupleobject.c:387, Objects/dictobject.c:8418), so a cycle
through them exhausts the stack and raises `RecursionError`; `fuel` is the stack room left, in
frames (`Cfg.hashStack`), and `path` holds the tuples and frozendicts being hashed. The hash is
stored only when every item hashed (tupleobject.c:405-411, dictobject.c:8419-8444).
Frozenset hashes reuse the stored element hashes (no descent), frozendict keys likewise (only
values are hashed). A slice hashes start, stop and step in order and has NO recursion guard
(Objects/sliceobject.c:651-672): its frames use the same stack room, but nothing refuses at the
end, so on a chain of slices CPython overflows the C stack, the exception `segfault`. -/
def hashCk (h : Heap) : List Nat → Nat → List Nat → Val → Py (List Nat)
  | hc, fuel, path, v =>
    match v with
    | .ref a =>
      match h.get a with
      | .list _ | .dict _ | .set _ | .bytearray _ => .error (unhashable h v)
      | .tuple items =>
        if a ∈ hc then .ok hc
        else if a ∈ path then .error (.named "RecursionError" "~Stack overflow while hashing a tuple")
        else match fuel with
          | 0 => .error (.named "RecursionError" "~Stack overflow while hashing a tuple")
          | fuel + 1 => do
            let hc' ← items.foldlM (fun hc x =>
              match x with
              | none => .error (segfault "tuplehash: NULL item")
              | some x => hashCk h hc fuel (a :: path) x) hc
            return a :: hc'
      | .frozendict kvs =>
        if a ∈ hc then .ok hc
        else if a ∈ path then .error (.named "RecursionError" "~Stack overflow while hashing a frozendict")
        else match fuel with
          | 0 => .error (.named "RecursionError" "~Stack overflow while hashing a frozendict")
          | fuel + 1 => do
            let hc' ← kvs.foldlM (fun hc (_, x) => hashCk h hc fuel (a :: path) x) hc
            return a :: hc'
      | .slice s t u =>
        match fuel with
        | 0 => .error (segfault "slice_hash: C stack overflow")
        | fuel + 1 => do
          let hc ← hashCk h hc fuel path s
          let hc ← hashCk h hc fuel path t
          hashCk h hc fuel path u
      | _ => .ok hc
    | _ => .ok hc
termination_by structural _ fuel => fuel

/-- A numeric view: `bool`, `int`, `float` and `complex` compare by value across types. -/
inductive Num where
  | int (i : Int)
  | flt (x : F64)
  | cpx (re im : F64)

def numOf (h : Heap) : Val → Option Num
  | .false => some (.int 0)
  | .true => some (.int 1)
  | .ref a =>
    match h.get a with
    | .int i => some (.int i)
    | .float x => some (.flt x)
    | .complex re im => some (.cpx re im)
    | _ => none
  | _ => none

/-- `float == float`: IEEE equality (`float_richcompare`, Objects/floatobject.c). -/
def fEq (x y : F64) : Bool :=
  !x.isNaN && !y.isNaN &&
    (if x.isFinite && y.isFinite then decide (x.toRat = y.toRat) else x.bits == y.bits)

/-- `float == int`, exact (`float_richcompare`). -/
def fiEq (x : F64) (i : Int) : Bool := x.isFinite && decide (x.toRat = (i : Rat))

def realEq : Num → Num → Bool
  | .int a, .int b => a == b
  | .int a, .flt y => fiEq y a
  | .flt x, .int b => fiEq x b
  | .flt x, .flt y => fEq x y
  | _, _ => false

def isZeroF (x : F64) : Bool := x.isZero

/-- `==` on numbers (`long_richcompare`, `float_richcompare`, `complex_richcompare`). -/
def numEq : Num → Num → Bool
  | .cpx r1 i1, .cpx r2 i2 => fEq r1 r2 && fEq i1 i2
  | .cpx r i, b => isZeroF i && realEq (.flt r) b
  | a, .cpx r i => isZeroF i && realEq a (.flt r)
  | a, b => realEq a b

/-- The view of a tuple: the singleton is the empty tuple. -/
def tupleItems (h : Heap) : Val → Option (List (Option Val))
  | .emptyTuple => some []
  | .ref a => match h.get a with | .tuple items => some items | _ => none
  | _ => none

/-- `PyObject_RichCompareBool(a, b, Py_EQ)` between hashable values, identity first. -/
def pyEq (h : Heap) : Nat → Val → Val → Py Bool
  | 0, _, _ => .error (.named "RecursionError" "~Stack overflow in comparison")
  | fuel + 1, a, b =>
    if a = b then .ok true
    else match numOf h a, numOf h b with
    | some x, some y => .ok (numEq x y)
    | some _, none | none, some _ => .ok false
    | none, none =>
      match tupleItems h a, tupleItems h b with
      | some xs, some ys =>
        if xs.length != ys.length then .ok false
        else eqSlots h fuel (xs.zip ys)
      | some _, none | none, some _ => .ok false
      | none, none =>
        match a, b with
        | .ref p, .ref q =>
          match h.get p, h.get q with
          | .str s _, .str t _ => .ok (s == t)
          | .bytes s, .bytes t => .ok (s == t)
          | .frozenset xs, .frozenset ys =>
            if xs.length != ys.length then .ok false
            else xs.allM fun x => ys.anyM fun y => pyEq h fuel x y
          | .frozendict xs, .frozendict ys =>
            if xs.length != ys.length then .ok false
            else xs.allM fun (k, v) => ys.anyM fun (k', v') => do
              if ← pyEq h fuel k k' then pyEq h fuel v v' else pure false
          | .slice s t u, .slice s' t' u' =>
            eqSlots h fuel [(some s, some s'), (some t, some t'), (some u, some u')]
          | _, _ => .ok false
        | _, _ => .ok false
where
  /-- Element by element, as `tuple_richcompare` does. -/
  eqSlots (h : Heap) (fuel : Nat) : List (Option Val × Option Val) → Py Bool
    | [] => .ok true
    | (some x, some y) :: rest => do
      if ← pyEq h fuel x y then eqSlots h fuel rest else pure false
    | _ :: _ => .error (segfault "tuple_richcompare: NULL item")

/-- The key comparison of a dict or set lookup (`_Py_dict_lookup`, Objects/dictobject.c, `set_lookkey`,
Objects/setobject.c): a stored key that is the same object is found at once, and otherwise
`PyObject_RichCompare` runs only on an entry whose stored hash equals the hash of the key looked
up. `hv` is `Cfg.hashVal` of the heap. -/
def keyEq (hv : Val → Nat) (h : Heap) (es : Nat) (k' k : Val) : Py Bool :=
  if k' = k then .ok true
  else if hv k' = hv k then pyEq h es k' k else .ok false

/-- `PyDict_SetItem(d, key, val)` for a dict being loaded: hash, then replace the value of
an equal key (keeping the old key) or append, comparing only keys with the same hash. A hash
`TypeError` is reworded by `dict_unhashable_type` (Objects/dictobject.c:2441-2459); other
exceptions pass. The result also carries `RSt.hashed` afterwards. -/
def dictSetItem (h : Heap) (hd : List Nat) (hv : Val → Nat) (hs es : Nat)
    (kvs : List (Val × Val)) (k v : Val) : Py (List (Val × Val) × List Nat) := do
  match hashCk h (cacheOf h ++ hd) hs [] k with
  | .error (.typeError m) => .error (.typeError s!"cannot use '{typeName h k}' as a dict key ({m})")
  | .error e => .error e
  | .ok hc' =>
    let rec go : List (Val × Val) → Py (List (Val × Val))
      | [] => .ok [(k, v)]
      | (k', v') :: rest => do
        if ← keyEq hv h es k' k then .ok ((k', v) :: rest)
        else return (k', v') :: (← go rest)
    let kvs' ← go kvs
    -- A key found equal is dropped, and its hash stays cached outside the dict.
    return (kvs', if kvs'.length = kvs.length then hc' else hd)

/-- `PySet_Add(s, key)`: hash, then add unless an equal element with the same hash is present.
The hash `TypeError` is reworded by `set_unhashable_type` (Objects/setobject.c:346-358). -/
def setAdd (h : Heap) (hd : List Nat) (hv : Val → Nat) (hs es : Nat) (xs : List Val) (k : Val) :
    Py (List Val × List Nat) := do
  match hashCk h (cacheOf h ++ hd) hs [] k with
  | .error (.typeError m) => .error (.typeError s!"cannot use '{typeName h k}' as a set element ({m})")
  | .error e => .error e
  | .ok hc' =>
    if ← xs.anyM fun x => keyEq hv h es x k then .ok (xs, hc') else .ok (xs ++ [k], hd)

/-- The read-only part of a load: `rf.allow_code`, the abstract code constructor and the audit hook. -/
structure Cfg where
  allowCode : Bool
  /-- `_PyCode_Validate(&con)` then `_PyCode_New(&con)` (marshal.c:1641-1664). -/
  newCode : Heap → CodeFields → Py Unit
  /-- Allocation is abstract: `PyTuple_New(n)` and `PyList_New(n)` raise `MemoryError` (no
  message, `PyErr_NoMemory`) when `n` exceeds this, and succeed otherwise. Where CPython's
  real limit lies depends on the machine, so properties quantify over it. -/
  maxSlots : Nat
  /-- C stack room, in frames, for the nested hash calls of `PyObject_Hash` on a tuple, a frozendict
  or a slice (`tuplehash` and `frozendict_hash` call `_Py_EnterRecursiveCall`, Objects/tupleobject.c:387,
  Objects/dictobject.c:8418). A chain of tuples that refer to each other through `TYPE_REF`s is as
  deep as the data makes it, so on CPython the hash of a long chain raises `RecursionError`
  (`Stack overflow ... while hashing a tuple`) once the stack is used up: about 130,000 tuples on
  an 8 MB stack. The room depends on the machine, so properties quantify over it. -/
  hashStack : Nat
  /-- The same for the nested `PyObject_RichCompare` calls of an equality test of loaded keys
  (`RecursionError`, `Stack overflow ... in comparison`; about 100,000 on an 8 MB stack). -/
  eqStack : Nat
  /-- The audit hook on `LoadEv`: it returns or raises. No hook is installed by default. -/
  audit : LoadEv → Py Unit := fun _ => .ok ()
  /-- `PyObject_Hash` of a loaded value that hashes, as a number: the string hashes are
  randomized per process, so the values are abstract. `hash_congr` is the contract of the
  builtin types: objects that compare equal have equal hashes (so `1`, `True` and `1.0`, and
  equal tuples, collide). Dict and set lookups compare only keys with equal hashes (`keyEq`). -/
  hashVal : Heap → Val → Nat := fun _ _ => 0
  hash_congr : ∀ (h : Heap) (fuel : Nat) (a b : Val), pyEq h fuel a b = .ok true → hashVal h a = hashVal h b := by
    intros; rfl

/-! ## `r_object` -/

/-- Whether a 1-byte-kind or decoded `str` is a cached singleton (the empty string and the
Latin-1 characters), which are interned. -/
def cachedStr (s : List Nat) : Bool := s.length == 0 || (s.length == 1 && decide (s.headD 0 < 256))

def strObj (s : List Nat) (interned : Bool) : Obj := .str s (interned || cachedStr s)

/-- The size check after `n = r_long(p)` of `TYPE_STRING`, `TYPE_TUPLE`, ... -/
def checkSize (n : Int) (what : String) : RM Nat := do
  if n < 0 ∨ n > size32Max then throw (.valueError s!"bad marshal data ({what} size out of range)")
  return n.toNat

/-- `r_byte` at the top of `r_object` (marshal.c:1209-1215): EOF is reworded. -/
def rCode : RM Nat :=
  tryCatch rByte fun e =>
    if e.className == "EOFError" then throw (eofError "EOF read where object expected")
    else throw e

/-- Store `x` in slot `i` of the tuple or list at `a` (`PyTuple_SET_ITEM`, `PyList_SET_ITEM`). -/
def setSlot (a i : Nat) (x : Val) : RM Unit := do
  match ← getObj a with
  | .tuple items => setObj a (.tuple (items.set i (some x)))
  | .list items => setObj a (.list (items.set i (some x)))
  | _ => pure ()

/-- `_read_ascii` (marshal.c:1356-1374): `PyUnicode_FromKindAndData(1BYTE_KIND, ptr, n)`
(Latin-1, any byte), interned when `is_interned`. -/
def readAscii (flag : Bool) (n : Nat) (interned : Bool) : RM (Option Val) := do
  let b ← rString n
  some <$> rRefIf flag (← alloc (strObj b interned))

/-- `TYPE_INTERNED`/`TYPE_UNICODE` (marshal.c:1376-1406): `PyUnicode_DecodeUTF8(buf, n,
"surrogatepass")`, the empty-string constant for `n == 0`. -/
def readUnicode (flag : Bool) (interned : Bool) : RM (Option Val) := do
  let n ← checkSize (← rLong) "string"
  let s ← if n ≠ 0 then do
      let b ← rString n
      liftPy (UnicodeObj.utf8Decode b .surrogatepass)
    else pure []
  some <$> rRefIf flag (← alloc (strObj s interned))

mutual

/-- `r_object` (marshal.c:1199-1783). `depth` is `p->depth` on entry. `none` is a `NULL`
result without an exception (`TYPE_NULL`, or a slice with a `NULL` part). -/
def rObject (cfg : Cfg) : Nat → Nat → RM (Option Val)
  | 0, _ => throw .modelFuel
  | fuel + 1, depth => do
    let code ← rCode
    if depth + 1 > maxDepth then throw (.valueError "recursion limit exceeded")
    let depth := depth + 1
    let flag := code ≥ 0x80
    let type := code % 0x80
    match type with
    | 48 /- '0' TYPE_NULL -/ => return none
    | 78 /- 'N' -/ => return some .none
    | 83 /- 'S' -/ => return some .stopIter
    | 46 /- '.' -/ => return some .ellipsis
    | 70 /- 'F' -/ => return some .false
    | 84 /- 'T' -/ => return some .true
    | 105 /- 'i' TYPE_INT -/ => do
      let n ← rLong
      some <$> (rRefIf flag (← alloc (.int n)))
    | 73 /- 'I' TYPE_INT64 -/ => do
      let n ← rLong64
      some <$> (rRefIf flag (← alloc (.int n)))
    | 108 /- 'l' TYPE_LONG -/ => do
      let n ← rPyLong
      some <$> (rRefIf flag (← alloc (.int n)))
    | 102 /- 'f' TYPE_FLOAT -/ => do
      let x ← rFloatStr
      some <$> (rRefIf flag (← alloc (.float x)))
    | 103 /- 'g' TYPE_BINARY_FLOAT -/ => do
      let x ← rFloatBin
      some <$> (rRefIf flag (← alloc (.float x)))
    | 120 /- 'x' TYPE_COMPLEX -/ => do
      let re ← rFloatStr
      let im ← rFloatStr
      some <$> (rRefIf flag (← alloc (.complex re im)))
    | 121 /- 'y' TYPE_BINARY_COMPLEX -/ => do
      let re ← rFloatBin
      let im ← rFloatBin
      some <$> (rRefIf flag (← alloc (.complex re im)))
    | 115 /- 's' TYPE_STRING -/ => do
      let n ← checkSize (← rLong) "bytes object"
      let b ← rString n
      some <$> (rRefIf flag (← alloc (.bytes b)))
    | 65 /- 'A' -/ => do
      let n ← checkSize (← rLong) "string"
      readAscii flag n true
    | 97 /- 'a' -/ => do
      let n ← checkSize (← rLong) "string"
      readAscii flag n false
    | 90 /- 'Z' -/ => do
      let n ← rByte
      readAscii flag n true
    | 122 /- 'z' -/ => do
      let n ← rByte
      readAscii flag n false
    | 116 /- 't' TYPE_INTERNED -/ => readUnicode flag true
    | 117 /- 'u' TYPE_UNICODE -/ => readUnicode flag false
    | 41 /- ')' TYPE_SMALL_TUPLE -/ => do
      let n ← rByte
      readTuple cfg fuel depth flag n
    | 40 /- '(' TYPE_TUPLE -/ => do
      let n ← checkSize (← rLong) "tuple"
      readTuple cfg fuel depth flag n
    | 91 /- '[' TYPE_LIST -/ => do
      let n ← checkSize (← rLong) "list"
      if n > cfg.maxSlots then throw (.named "MemoryError" "")
      let v ← alloc (.list (List.replicate n none))
      let v ← rRefIf flag v
      let .ref a := v | return some v
      fillSlots cfg fuel depth a "list" 0 n
      return some v
    | 123 /- '{' TYPE_DICT -/ => do
      let v ← alloc (.dict [])
      let v ← rRefIf flag v
      let .ref a := v | return some v
      dictLoop cfg fuel depth a
      return some v
    | 125 /- '}' TYPE_FROZENDICT -/ => do
      let v ← alloc (.dict [])
      let idx ← rRefReserve flag
      let .ref a := v | return some v
      dictLoop cfg fuel depth a
      -- PyFrozenDict_New(v): a new frozendict with v's items.
      let .dict kvs ← getObj a | return some v
      let f ← alloc (.frozendict kvs)
      some <$> rRefInsert f idx flag
    | 60 /- '<' TYPE_SET -/ => do
      let n ← checkSize (← rLong) "set"
      let v ← alloc (.set [])
      let v ← rRefIf flag v
      let .ref a := v | return some v
      setLoop cfg fuel depth a n
      return some v
    | 62 /- '>' TYPE_FROZENSET -/ => do
      let n ← checkSize (← rLong) "set"
      if n = 0 then
        -- `frozenset()`: a new empty frozenset in 3.15.2.
        let v ← alloc (.frozenset [])
        some <$> rRefIf flag v
      else
        let v ← alloc (.frozenset [])
        let idx ← rRefReserve flag
        let .ref a := v | return some v
        setLoop cfg fuel depth a n
        some <$> rRefInsert v idx flag
    | 99 /- 'c' TYPE_CODE -/ => do
      if !cfg.allowCode then throw (.valueError "unmarshalling code objects is disallowed")
      let idx ← rRefReserve flag
      let argcount ← rLong
      let posonly ← rLong
      let kwonly ← rLong
      let stacksize ← rLong
      let flags ← rLong
      let code ← codeField cfg fuel depth
      let consts ← codeField cfg fuel depth
      let names ← codeField cfg fuel depth
      let lpnames ← codeField cfg fuel depth
      let lpkinds ← codeField cfg fuel depth
      let filename ← codeField cfg fuel depth
      let name ← codeField cfg fuel depth
      let qualname ← codeField cfg fuel depth
      let firstlineno ← rLong
      let linetable ← codeField cfg fuel depth
      let exctable ← codeField cfg fuel depth
      let con : CodeFields := ⟨argcount, posonly, kwonly, stacksize, flags, code, consts,
        names, lpnames, lpkinds, filename, name, qualname, firstlineno, linetable, exctable⟩
      liftPy (cfg.newCode (← get).heap con)
      let v ← alloc (.code con)
      some <$> rRefInsert v idx flag
    | 114 /- 'r' TYPE_REF -/ => do
      let n ← rLong
      let s ← get
      if n < 0 ∨ n ≥ s.refs.length then throw (.valueError "bad marshal data (invalid reference)")
      match s.refs.getD n.toNat none with
      | none => throw (.valueError "bad marshal data (invalid reference)")
      | some v => return some v
    | 58 /- ':' TYPE_SLICE -/ => do
      let idx ← rRefReserve flag
      let some start ← rObject cfg fuel depth | return none
      let some stop ← rObject cfg fuel depth | return none
      let some step ← rObject cfg fuel depth | return none
      let v ← alloc (.slice start stop step)
      some <$> rRefInsert v idx flag
    | _ => throw (.valueError "bad marshal data (unknown type code)")
termination_by structural fuel _ => fuel

/-- `_read_tuple` (marshal.c:1408-1426): `PyTuple_New(n)` (the singleton for 0), `R_REF`,
then the items. -/
def readTuple (cfg : Cfg) : Nat → Nat → Bool → Nat → RM (Option Val)
  | 0, _, _, _ => throw .modelFuel
  | fuel + 1, depth, flag, n => do
    if n = 0 then return some (← rRefIf flag .emptyTuple)
    if n > cfg.maxSlots then throw (.named "MemoryError" "")
    let v ← alloc (.tuple (List.replicate n none))
    let v ← rRefIf flag v
    let .ref a := v | return some v
    fillSlots cfg fuel depth a "tuple" 0 n
    return some v
termination_by structural fuel _ _ _ => fuel

/-- The item loops of `TYPE_TUPLE` and `TYPE_LIST`: slot `i` onwards, `k` items left. -/
def fillSlots (cfg : Cfg) : Nat → Nat → Nat → String → Nat → Nat → RM Unit
  | 0, _, _, _, _, _ => throw .modelFuel
  | _ + 1, _, _, _, _, 0 => pure ()
  | fuel + 1, depth, a, what, i, k + 1 => do
    let some x ← rObject cfg fuel depth
      | throw (.typeError s!"NULL object in marshal data for {what}")
    setSlot a i x
    fillSlots cfg fuel depth a what (i + 1) k
termination_by structural fuel _ _ _ _ _ => fuel

/-- The `for (;;)` of `TYPE_DICT`/`TYPE_FROZENDICT` (marshal.c:1471-1490): a `NULL` key or
value ends the loop without an exception, the pair being dropped. -/
def dictLoop (cfg : Cfg) : Nat → Nat → Nat → RM Unit
  | 0, _, _ => throw .modelFuel
  | fuel + 1, depth, a => do
    let some key ← rObject cfg fuel depth | pure ()
    let some val ← rObject cfg fuel depth | pure ()
    let s ← get
    let .dict kvs := s.heap.get a | pure ()
    let (kvs, hc) ← liftPy (dictSetItem s.heap s.hashed (cfg.hashVal s.heap) cfg.hashStack cfg.eqStack kvs key val)
    setObj a (.dict kvs)
    modify fun s => { s with hashed := hc }
    dictLoop cfg fuel depth a
termination_by structural fuel _ _ => fuel

/-- The element loop of `TYPE_SET`/`TYPE_FROZENSET` (marshal.c:1532-1551). -/
def setLoop (cfg : Cfg) : Nat → Nat → Nat → Nat → RM Unit
  | 0, _, _, _ => throw .modelFuel
  | _ + 1, _, _, 0 => pure ()
  | fuel + 1, depth, a, k + 1 => do
    let some x ← rObject cfg fuel depth
      | throw (.typeError "NULL object in marshal data for set")
    let s ← get
    let xs := match s.heap.get a with | .set xs | .frozenset xs => xs | _ => []
    let (xs, hc) ← liftPy (setAdd s.heap s.hashed (cfg.hashVal s.heap) cfg.hashStack cfg.eqStack xs x)
    match s.heap.get a with
    | .set _ => setObj a (.set xs)
    | _ => setObj a (.frozenset xs)
    modify fun s => { s with hashed := hc }
    setLoop cfg fuel depth a k
termination_by structural fuel _ _ _ => fuel

/-- One object field of `TYPE_CODE`: `NULL` goes to `code_error`, which raises
`TypeError` when no exception is set (marshal.c:1666-1670). -/
def codeField (cfg : Cfg) : Nat → Nat → RM Val
  | 0, _ => throw .modelFuel
  | fuel + 1, depth => do
    let some v ← rObject cfg fuel depth
      | throw (.typeError "NULL object in marshal data for code object")
    return v
termination_by structural fuel _ => fuel

end

/-- `read_object` after its audit event (marshal.c:1802-1805): `r_object`, and `TypeError` for a `NULL` with no
exception set. -/
def readObjectCore (cfg : Cfg) (fuel : Nat) : RM Val := do
  let some v ← rObject cfg fuel 0
    | throw (.typeError "NULL object in marshal data for object")
  return v

/-- `read_object` (marshal.c:1786-1806). The audit event comes first: `marshal.loads` with the unread bytes when
the buffer is in memory (`rf.ptr && rf.end`), else `marshal.load` (a file, `rf.readable`); a hook that raises ends
the call with its exception. The `PyErr_Occurred()` check at :1789-1792 never fires from `marshal.loads`,
`marshal.load` or `PyMarshal_ReadObjectFromString`, which call it with no exception set. -/
def readObject (cfg : Cfg) (fuel : Nat) : RM Val := do
  let s ← get
  liftPy (cfg.audit (if s.readable then .load else .loads (s.data.drop s.pos)))
  readObjectCore cfg fuel

/-- Enough fuel: every `r_object` call reads a byte first, and every model call along a
path is an `r_object` call or one of its loops. -/
def loadsFuel (data : List Nat) : Nat := 4 * data.length + 8

/-- `marshal.loads` with no audit hook installed: the walk of `read_object` after its event. -/
def loadsCore (cfg : Cfg) (data : List Nat) : Py (Val × Heap) :=
  match (readObjectCore cfg (loadsFuel data)).run { data } with
  | .ok (v, s) => .ok (v, s.heap)
  | .error e => .error e

/-- `marshal.loads(bytes, allow_code=...)` (`marshal_loads_impl`, marshal.c:2135-2153): the
value and the heap it lives in. Trailing bytes are ignored (but are part of the audit event). -/
def loads (cfg : Cfg) (data : List Nat) : Py (Val × Heap) :=
  match (readObject cfg (loadsFuel data)).run { data } with
  | .ok (v, s) => .ok (v, s.heap)
  | .error e => .error e

/-- `read_object` is its audit event, then `readObjectCore`. -/
theorem readObject_run (cfg : Cfg) (fuel : Nat) (s : RSt) :
    (readObject cfg fuel).run s = (match cfg.audit (if s.readable then .load else .loads (s.data.drop s.pos)) with
      | .error e => .error e
      | .ok () => (readObjectCore cfg fuel).run s) := by
  unfold readObject
  simp only [StateT.run_bind, StateT.run_get, pure_bind]
  cases cfg.audit (if s.readable then .load else .loads (s.data.drop s.pos)) <;> rfl

/-- `marshal.loads` is its audit event, then `loadsCore`. -/
theorem loads_eq (cfg : Cfg) (data : List Nat) :
    loads cfg data = (match cfg.audit (.loads data) with
      | .error e => .error e
      | .ok () => loadsCore cfg data) := by
  unfold loads loadsCore
  rw [readObject_run]
  simp only [show ({ data } : RSt).readable = false from rfl, show ({ data } : RSt).pos = 0 from rfl,
    List.drop_zero, Bool.false_eq_true, ite_false]
  cases cfg.audit (.loads data) <;> rfl

theorem loads_noHook (cfg : Cfg) (data : List Nat) (h : cfg.audit (.loads data) = .ok ()) :
    loads cfg data = loadsCore cfg data := by
  rw [loads_eq, h]

end PyLean.Pickle.Marshal
