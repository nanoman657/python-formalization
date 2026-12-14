import PyLean.DiffCore
import PyLean.Pickle.Marshal.WriteWf

/-!
Differential-testing cases for `marshal` (`"mod": "pickle"`, `fn` starting `marshal_`).

* `marshal_loads`: `{"data": [bytes], "allow_code": bool}` returns the loaded value.
* `marshal_dumps`: `{"heap": [obj], "root": val, "version": int, "allow_code": bool}`
  returns the bytes. Every object is shared (the harness keeps them all alive), so
  `unique` is false throughout; the C stack is ample.
* `marshal_roundtrip`: the same arguments; returns `loads(dumps(...))`.

A heap object is `{"t": kind, "v": payload}` as below, with containers holding values;
a value is a heap index or one of `"None"`, `"True"`, `"False"`, `"Ellipsis"`,
`"StopIteration"`, `"()"`.

A value is `{"t": kind, "v": payload}`. Containers (tuple, list, dict, frozendict, set,
frozenset, slice) also carry `"id"`, numbered in order of first visit, and a container met
again is `{"t": "ref", "v": id}`; inside a set or frozenset element nothing carries an id
(elements are hashable, so acyclic), and the harness sorts set elements on both sides.
Ints are hex text, floats their 64 bits, strs their code points with `"i"`, whether the
object is interned. `difftest/pickle_marshal_diff.py` encodes CPython's result the same way.
-/

namespace PyLean.Pickle.Marshal

open Lean PyLean PyLean.Diff

def hexStr (i : Int) : String :=
  (if i < 0 then "-0x" else "0x") ++ String.ofList (Nat.toDigits 16 i.natAbs)

abbrev EM := StateM (List Val)

def tagged (kind : String) (payload : Json) : Json := Json.mkObj [("t", kind), ("v", payload)]

/-- A container: an id on first visit (assigned before its children), a reference after. -/
def wrap (inSet : Bool) (v : Val) (kind : String) (payload : EM Json) : EM Json := do
  if inSet then return tagged kind (← payload)
  let seen ← get
  match seen.findIdx? (· == v) with
  | some n => return tagged "ref" (toJson n)
  | none =>
    set (seen ++ [v])
    return Json.mkObj [("t", kind), ("id", toJson seen.length), ("v", ← payload)]

def encVal (h : Heap) : Nat → Bool → Val → EM Json
  | 0, _, _ => pure (tagged "FUEL" Json.null)
  | fuel + 1, inSet, v =>
    let slot : Option Val → EM Json
      | none => pure (tagged "NULL" Json.null)
      | some x => encVal h fuel inSet x
    let pair : Val × Val → EM Json := fun (k, x) => do
      return Json.arr #[← encVal h fuel inSet k, ← encVal h fuel inSet x]
    match v with
    | .none => pure (tagged "None" Json.null)
    | .false => pure (tagged "bool" (toJson false))
    | .true => pure (tagged "bool" (toJson true))
    | .ellipsis => pure (tagged "Ellipsis" Json.null)
    | .stopIter => pure (tagged "StopIteration" Json.null)
    | .emptyTuple => wrap inSet v "tuple" (pure (Json.arr #[]))
    | .ref a =>
      match h.get a with
      | .int i => pure (tagged "int" (toJson (hexStr i)))
      | .float x => pure (tagged "float" (toJson x.bits))
      | .complex re im => pure (tagged "complex" (Json.arr #[toJson re.bits, toJson im.bits]))
      | .bytes b => pure (tagged "bytes" (toJson b))
      | .str s i => pure (Json.mkObj [("t", "str"), ("v", toJson s), ("i", toJson i)])
      | .tuple items => wrap inSet v "tuple" (do return Json.arr (← items.mapM slot).toArray)
      | .list items => wrap inSet v "list" (do return Json.arr (← items.mapM slot).toArray)
      | .dict kvs => wrap inSet v "dict" (do return Json.arr (← kvs.mapM pair).toArray)
      | .frozendict kvs => wrap inSet v "frozendict" (do return Json.arr (← kvs.mapM pair).toArray)
      | .set xs => wrap inSet v "set" (do return Json.arr (← xs.mapM (encVal h fuel true)).toArray)
      | .frozenset xs =>
        wrap inSet v "frozenset" (do return Json.arr (← xs.mapM (encVal h fuel true)).toArray)
      | .slice s t u => wrap inSet v "slice" (do
          return Json.arr #[← encVal h fuel inSet s, ← encVal h fuel inSet t, ← encVal h fuel inSet u])
      | .code _ => pure (tagged "code" Json.null)
      | .bytearray b => pure (tagged "bytearray" (toJson b))
      | .other t => pure (tagged "other" (toJson t))

def loadsJson (r : Py (Val × Heap)) : Json :=
  encPy (fun (v, h) => (encVal h (h.length + 4) false v).run' []) r

/-- The size of a `bytes` value and of a `tuple` value on the heap, for the harness's code constructor. -/
def bytesLenV (h : Heap) : Val → Option Nat
  | .ref a => match h.get a with | .bytes b => some b.length | _ => none
  | _ => none

def tupleLenV (h : Heap) : Val → Option Nat
  | .emptyTuple => some 0
  | .ref a => match h.get a with | .tuple xs => some xs.length | _ => none
  | _ => none

def isStrV (h : Heap) : Val → Bool
  | .ref a => match h.get a with | .str _ _ => true | _ => false
  | _ => false

/-- The first check of `_PyCode_Validate` (Objects/codeobject.c:446-466), which `r_object` calls on a code object
it has read in full (Python/marshal.c:1697): counts and the types of the fields; a failure is
`PyErr_BadInternalCall`, `SystemError` with the file and line. The rest of `_PyCode_Validate` and `_PyCode_New`
are not modelled, so a code object that passes this check is a harness error. -/
def diffNewCode (h : Heap) (c : CodeFields) : Py Unit :=
  if c.argcount < c.posonlyargcount || c.posonlyargcount < 0 || c.kwonlyargcount < 0 ||
      c.stacksize < 0 || c.flags < 0 || (bytesLenV h c.code).isNone || (tupleLenV h c.consts).isNone ||
      (tupleLenV h c.names).isNone || (tupleLenV h c.localsplusnames).isNone ||
      (bytesLenV h c.localspluskinds).isNone ||
      tupleLenV h c.localsplusnames != bytesLenV h c.localspluskinds ||
      !isStrV h c.name || !isStrV h c.qualname || !isStrV h c.filename ||
      (bytesLenV h c.linetable).isNone || (bytesLenV h c.exceptiontable).isNone then
    .error (.named "SystemError" "Objects/codeobject.c:465: bad argument to internal function")
  else .error (.named "HARNESS" "code object completed")

/-- The difftest never builds a code object: `diffNewCode` refuses one whose fields fail the first check of
`_PyCode_Validate`, and reaching the rest is a harness error. A tuple or list over `2 ^ 22` slots is a
`MemoryError` here, and the harness skips such cases: CPython's outcome for them depends on the machine's
memory. -/
def diffCfg (allowCode : Bool) : Cfg :=
  { allowCode, newCode := diffNewCode
    maxSlots := 2 ^ 22, hashStack := 2 ^ 20, eqStack := 2 ^ 20 }

def getByteList (j : Json) (key : String) : Except String (List Nat) := do
  let a ← (← field j key).getArr?
  a.toList.mapM fun b => b.getNat?

def parseHex (s : String) : Except String Int := do
  let (neg, r) := if s.startsWith "-" then (true, (s.drop 1).toString) else (false, s)
  unless r.startsWith "0x" do throw s!"bad hex {s}"
  let v ← (r.drop 2).toString.toList.foldlM (fun (a : Nat) c => do
    let d ← if '0' ≤ c ∧ c ≤ '9' then pure (c.toNat - 48)
      else if 'a' ≤ c ∧ c ≤ 'f' then pure (c.toNat - 87)
      else throw s!"bad hex {s}"
    return a * 16 + d) 0
  return if neg then -(v : Int) else v

def getVal (j : Json) : Except String Val := do
  match j with
  | .str "None" => return .none
  | .str "True" => return .true
  | .str "False" => return .false
  | .str "Ellipsis" => return .ellipsis
  | .str "StopIteration" => return .stopIter
  | .str "()" => return .emptyTuple
  | _ => return .ref (← j.getNat?)

def getVals (j : Json) : Except String (List Val) := do (← j.getArr?).toList.mapM getVal

def getPairs (j : Json) : Except String (List (Val × Val)) := do
  (← j.getArr?).toList.mapM fun p => do
    match (← p.getArr?).toList with
    | [k, v] => return (← getVal k, ← getVal v)
    | _ => throw "bad pair"

def getObjJ (j : Json) : Except String Obj := do
  let v ← field j "v"
  match ← getStr j "t" with
  | "int" => return .int (← parseHex (← v.getStr?))
  | "float" => return .float (Binary64.F64.ofBits (← v.getNat?))
  | "complex" =>
    match (← v.getArr?).toList with
    | [a, b] => return .complex (Binary64.F64.ofBits (← a.getNat?)) (Binary64.F64.ofBits (← b.getNat?))
    | _ => throw "bad complex"
  | "bytes" => return .bytes (← (← v.getArr?).toList.mapM Json.getNat?)
  | "bytearray" => return .bytearray (← (← v.getArr?).toList.mapM Json.getNat?)
  | "str" => return .str (← (← v.getArr?).toList.mapM (·.getNat?)) (← getBool j "i")
  | "tuple" => return .tuple ((← getVals v).map some)
  | "list" => return .list ((← getVals v).map some)
  | "dict" => return .dict (← getPairs v)
  | "frozendict" => return .frozendict (← getPairs v)
  | "set" => return .set (← getVals v)
  | "frozenset" => return .frozenset (← getVals v)
  | "slice" =>
    match ← getVals v with
    | [a, b, c] => return .slice a b c
    | _ => throw "bad slice"
  | "other" => return .other (← v.getStr?)
  | t => throw s!"bad kind {t}"

def diffWCfg : WCfg := { unique := fun _ => false, stack := 1000000 }

def run (fn : String) (j : Json) : Except String Json := do
  match fn with
  | "marshal_loads" =>
    let d ← getByteList j "data"
    let ac ← getBool j "allow_code"
    return loadsJson (loads (diffCfg ac) d)
  | "marshal_pyload" =>
    -- PyMarshal_ReadObjectFromString: code always allowed
    let d ← getByteList j "data"
    return loadsJson (loads (diffCfg true) d)
  | "marshal_dumps" | "marshal_roundtrip" | "marshal_pydump" =>
    let heap ← (← (← field j "heap").getArr?).toList.mapM getObjJ
    let root ← getVal (← field j "root")
    let version ← getInt j "version"
    let ac ← getBool j "allow_code"
    -- PyMarshal_WriteObjectToString: code always allowed (the case carries allow_code = true)
    -- the writer that mirrors the WFILE buffer, on the allocator that never fails, must agree with the
    -- abstract writer on every case; a disagreement is reported as a harness error
    let out := Wf.dumps diffWCfg none heap root version ac
    if decide (out = dumps diffWCfg heap root version ac) = false then
      throw "Wf.dumps (WFILE buffer) and dumps (abstract writer) disagree"
    if fn == "marshal_dumps" || fn == "marshal_pydump" then return encPy (fun b => toJson b) out
    else return loadsJson (out >>= loads (diffCfg ac))
  | _ => throw s!"unknown fn {fn}"

end PyLean.Pickle.Marshal
