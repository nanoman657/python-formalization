import PyLean.Core

/-!
`Objects/namespaceobject.c`, CPython 3.15.2: `types.SimpleNamespace`.

Object model (stated scope limits):
* A heap `Heap` of namespace objects, addressed by index (object identity). Each holds its type
  and its `ns_dict` (`Objects/namespaceobject.c:10-13`), an insertion-ordered dict.
* Dict keys are exact `str` or exact `int` (`Key`); their hash and `__eq__` cannot raise. A
  `str` subclass key with its own `__eq__`/`__hash__` is out of scope.
* Values (`Val`) are exact ints, references to heap namespaces, or opaque objects whose
  `__repr__` and `__eq__` are oracles (`Env`), fallible, and whose `__repr__` may mutate the heap
  (re-entrancy). An oracle's `__repr__` cannot itself call back into `repr` of a namespace.
* Namespace subclasses are direct subclasses of `SimpleNamespace` defined at module level, that do not override `__repr__` or `__eq__`. What calling the class with no arguments does is the type's `Ctor`.

Functions from other files are modelled only as far as these rows need them, and cited.
-/

namespace PyLean.CoreLibs.Namespace

open PyLean

inductive Key where
  | str (s : String)
  | int (n : Int)
  deriving DecidableEq, Repr, Inhabited

inductive Val where
  | int (n : Int)
  /-- A namespace object, by heap index. -/
  | ns (id : Nat)
  /-- Any other object, by identity; its `__repr__`/`__eq__` come from `Env`. -/
  | obj (id : Nat)
  deriving DecidableEq, Repr, Inhabited

/-- An exact `dict`, in insertion order. Type invariant: keys are distinct (`Dict.WF`). -/
abbrev Dict := List (Key × Val)

def Dict.WF (d : Dict) : Prop := (d.map Prod.fst).Nodup

/-- `_Py_dict_lookup` for keys whose `__eq__` cannot raise: the value stored under `k`. -/
def dictLookup : Dict → Key → Option Val
  | [], _ => none
  | (k', v) :: rest, k => if k' = k then some v else dictLookup rest k

/-- `PyDict_SetItem` (`insertdict`, Objects/dictobject.c): an existing key keeps its position and
gets the new value; a new key is appended. -/
def dictSet : Dict → Key → Val → Dict
  | [], k, v => [(k, v)]
  | (k', v') :: rest, k, v => if k' = k then (k', v) :: rest else (k', v') :: dictSet rest k v

/-- `PyDict_Update(a, b)` with `b` an exact dict (`dict_merge`, Objects/dictobject.c): every entry
of `b`, in order, is set into `a`. -/
def dictUpdate (a b : Dict) : Dict := b.foldl (fun acc kv => dictSet acc kv.1 kv.2) a

/-- `_PyDict_HasOnlyStringKeys`, Objects/dictobject.c:1798-1810. -/
def hasOnlyStringKeys (d : Dict) : Bool :=
  d.all fun kv => match kv.1 with | .str _ => true | .int _ => false

/-- What `type(self)()` does for a namespace type (used by `__replace__`). -/
inductive Ctor where
  /-- `tp_new` = `namespace_new`, `tp_init` = `namespace_init`: a fresh empty namespace. -/
  | default
  /-- An `__init__` taking no arguments that sets these attributes, in order. -/
  | prefill (d : Dict)
  /-- A `__new__` that returns an object which is not a namespace, of this type name. -/
  | returnsOther (tyName : String)
  /-- The call raises. -/
  | raises (e : PyExc)
  deriving DecidableEq, Repr, Inhabited

structure NsType where
  /-- `true` for `types.SimpleNamespace` itself. -/
  exact : Bool
  /-- The subclass's `__name__` (ignored when `exact`). -/
  name : String
  ctor : Ctor := .default
  /-- The subclass's `__module__` (ignored when `exact`). -/
  module : String := "__main__"
  deriving DecidableEq, Repr, Inhabited

def exactType : NsType := { exact := true, name := "SimpleNamespace" }

/-- `tp_name`: "types.SimpleNamespace" (Objects/namespaceobject.c:279), or a heap type's `__name__`. -/
def NsType.tpName (t : NsType) : String := if t.exact then "types.SimpleNamespace" else t.name

/-- `_PyType_Name`: `tp_name` after the last dot. -/
def NsType.shortName (t : NsType) : String := if t.exact then "SimpleNamespace" else t.name

/-- `%T` / `%N` (`_PyType_GetFullyQualifiedName`, Objects/typeobject.c): `module.qualname`, with the
module left out for `builtins` and `__main__`. Subclasses here are module-level, so qualname = name. -/
def NsType.fqName (t : NsType) : String :=
  if t.exact then "types.SimpleNamespace"
  else if t.module = "builtins" ∨ t.module = "__main__" then t.name else t.module ++ "." ++ t.name

structure NsObj where
  ty : NsType
  dict : Dict
  deriving DecidableEq, Repr, Inhabited

abbrev Heap := List NsObj

/-- A dangling reference is not a Python state; it is reported as `modelFuel`. -/
def getNs (h : Heap) (i : Nat) : Py NsObj :=
  match h[i]? with
  | some o => .ok o
  | none => .error .modelFuel

def setDict (h : Heap) (i : Nat) (d : Dict) : Heap :=
  h.modify i fun o => { o with dict := d }

/-- Every namespace reference in the heap points into the heap, and every dict has distinct keys. -/
def Heap.WF (h : Heap) : Prop :=
  ∀ o ∈ h, Dict.WF o.dict ∧ ∀ kv ∈ o.dict, ∀ j, kv.2 = .ns j → j < h.length

/-! ## namespace_new, Objects/namespaceobject.c:27-43 -/

/-- `namespace_new`: `tp_alloc` then `ns_dict = PyDict_New()`. `args` and `kwds` are ignored.
Allocation failure (`MemoryError`) is out of scope. -/
def namespaceNew {α β : Type} (h : Heap) (ty : NsType) (_args : α) (_kwds : β) : Heap × Nat :=
  (h ++ [{ ty := ty, dict := [] }], h.length)

/-! ## namespace_init, Objects/namespaceobject.c:46-79 -/

/-- One step of the iterator over the positional argument, when it is not a dict. -/
inductive IterItem where
  /-- yields a 2-tuple `(k, v)` -/
  | pair (k : Key) (v : Val)
  /-- yields the tuple `tuple(range(n))` -/
  | tup (n : Nat)
  /-- yields an int, which is not iterable -/
  | notSeq (n : Int)
  /-- before yielding the next item, the generator sets attribute `k` of the namespace being
  initialised (re-entrancy) -/
  | setAttr (k : String) (v : Val)
  /-- the generator raises -/
  | raise (e : PyExc)
  deriving DecidableEq, Repr, Inhabited

inductive InitArg where
  /-- an exact dict -/
  | dict (d : Dict)
  /-- an iterable without `keys` (a generator) -/
  | iter (items : List IterItem)
  /-- an object of this type name that is not iterable and has no `keys` -/
  | notIterable (tyName : String)
  deriving DecidableEq, Repr, Inhabited

/-- `PyDict_MergeFromSeq2(d, seq2, 1)` (`merge_from_seq2_lock_held`, Objects/dictobject.c:4052-4141)
into the fresh dict made by `dict(arg)`, with the side effects of the iterator on the heap.
`i` is the element index used in messages. -/
def mergeFromSeq2 (self : Nat) : List IterItem → Nat → Dict → Heap → Py (Dict × Heap)
  | [], _, d, h => .ok (d, h)
  | .pair k v :: rest, i, d, h => mergeFromSeq2 self rest (i + 1) (dictSet d k v) h
  | .tup n :: rest, i, d, h =>
    if n = 2 then mergeFromSeq2 self rest (i + 1) (dictSet d (.int 0) (.int 1)) h
    else .error (.valueError s!"dictionary update sequence element #{i} has length {n}; 2 is required")
  | .notSeq _ :: _, _, _, _ => .error (.typeError "object is not iterable")
  | .setAttr k v :: rest, i, d, h =>
    match h[self]? with
    | some o => mergeFromSeq2 self rest i d (setDict h self (dictSet o.dict (.str k) v))
    | none => .error .modelFuel
  | .raise e :: _, _, _, _ => .error e

/-- `PyObject_CallOneArg(&PyDict_Type, arg)` (`dict_update_arg`, Objects/dictobject.c): a mapping
is copied, any other iterable is merged pairwise, a non-iterable raises from `PyObject_GetIter`. -/
def dictOfArg (self : Nat) (arg : InitArg) (h : Heap) : Py (Dict × Heap) :=
  match arg with
  | .dict d => .ok (dictUpdate [] d, h)
  | .iter items => mergeFromSeq2 self items 0 [] h
  | .notIterable tn => .error (.typeError s!"'{tn}' object is not iterable")

/-- The keyword-argument half of `namespace_init` (lines 72-78). -/
def initKwds (self : Nat) (kwds : Option Dict) (h : Heap) : Py Heap :=
  match kwds with
  | none => .ok h
  | some kw =>
    if !hasOnlyStringKeys kw then .error (.typeError "keywords must be strings")
    else match h[self]? with
      | some o => .ok (setDict h self (dictUpdate o.dict kw))
      | none => .error .modelFuel

/-- `namespace_init`, Objects/namespaceobject.c:46-79. `args` is the positional tuple, `kwds` the
keyword dict (`NULL` is `none`). Returns the heap afterwards. -/
def namespaceInit (h : Heap) (self : Nat) (args : List InitArg) (kwds : Option Dict) : Py Heap :=
  match h[self]? with
  | none => .error .modelFuel
  | some o =>
    -- line 51: PyArg_UnpackTuple(args, _PyType_Name(Py_TYPE(ns)), 0, 1, &arg)
    match args with
    | _ :: _ :: _ =>
      .error (.typeError s!"{o.ty.shortName} expected at most 1 argument, got {args.length}")
    | [] => initKwds self kwds h
    | [arg] =>
      -- lines 55-64: dict = arg if PyDict_CheckExact(arg) else dict(arg)
      let dictRes : Py (Dict × Heap) :=
        match arg with
        | .dict d => .ok (d, h)
        | _ => dictOfArg self arg h
      match dictRes with
      | .error e => .error e
      | .ok (dict, h1) =>
        -- lines 65-66: PyArg_ValidateKeywordArguments(dict) || PyDict_Update(ns->ns_dict, dict)
        if !hasOnlyStringKeys dict then .error (.typeError "keywords must be strings")
        else match h1[self]? with
          | none => .error .modelFuel
          | some o1 => initKwds self kwds (setDict h1 self (dictUpdate o1.dict dict))

/-- `SimpleNamespace(*args, **kwds)` for type `ty`: `type_call` runs `tp_new` then `tp_init`. -/
def construct (h : Heap) (ty : NsType) (args : List InitArg) (kwds : Option Dict) :
    Py (Heap × Nat) :=
  let (h1, i) := namespaceNew h ty args kwds
  match namespaceInit h1 i args kwds with
  | .ok h2 => .ok (h2, i)
  | .error e => .error e

/-! ## namespace_repr, Objects/namespaceobject.c:92-174 -/

/-- Oracles for the opaque objects (`Val.obj`). -/
structure Env where
  /-- `repr(o)`: may raise, and may mutate namespaces in the heap. -/
  objRepr : Nat → Heap → Py (String × Heap)
  /-- result of `o.__eq__(other)` coerced by `PyObject_IsTrue`; may raise. -/
  objEq : Nat → Py Bool

/-- The `while` loop, lines 124-148, over the snapshot `keys` (line 116, `PyDict_Keys`).
Each key is looked up again in the namespace's current dict (line 128), because an earlier
value's `__repr__` may have changed it. `valRepr` is `%R` of a value (line 130). -/
def reprLoop (valRepr : Heap → Val → Py (String × Heap)) (self : Nat) :
    List Key → List String → Heap → Py (List String × Heap)
  | [], pairs, h => .ok (pairs, h)
  | k :: ks, pairs, h =>
    match k with
    | .int _ => reprLoop valRepr self ks pairs h
    | .str s =>
      if s.length > 0 then
        match h[self]? with
        | none => .error .modelFuel
        | some o =>
          match dictLookup o.dict k with
          | none => reprLoop valRepr self ks pairs h
          | some v =>
            match valRepr h v with
            | .error e => .error e
            | .ok (r, h') => reprLoop valRepr self ks (pairs ++ [s ++ "=" ++ r]) h'
      else reprLoop valRepr self ks pairs h

/-- `namespace_repr`. `stack` is the thread's `Py_ReprEnter` list; it is restored on every exit
(line 171), which this functional model gets by passing it down. -/
def nsRepr (env : Env) : Nat → List Nat → Heap → Nat → Py (String × Heap)
  | 0, _, _, _ => .error .modelFuel
  | fuel + 1, stack, h, self =>
    match h[self]? with
    | none => .error .modelFuel
    | some o =>
      -- lines 101-102
      let name := if o.ty.exact then "namespace" else o.ty.tpName
      -- lines 104-107: Py_ReprEnter
      if self ∈ stack then .ok (name ++ "(...)", h)
      else
        let valRepr : Heap → Val → Py (String × Heap) := fun h v =>
          match v with
          | .int n => .ok (toString n, h)
          | .obj j => env.objRepr j h
          | .ns j => nsRepr env fuel (self :: stack) h j
        match reprLoop valRepr self (o.dict.map Prod.fst) [] h with
        | .error e => .error e
        | .ok (pairs, h') => .ok (name ++ "(" ++ ", ".intercalate pairs ++ ")", h')

/-! ## namespace_richcompare, Objects/namespaceobject.c:195-207 -/

inductive CmpOp where
  | lt | le | eq | ne | gt | ge
  deriving DecidableEq, Repr, Inhabited

/-- The other operand: a namespace (or subclass instance), or something else. -/
inductive Operand where
  | ns (id : Nat)
  | other
  deriving DecidableEq, Repr, Inhabited

inductive CmpResult where
  | bool (b : Bool)
  | notImplemented
  deriving DecidableEq, Repr, Inhabited

/-- `PyObject_RichCompareBool(a, b, Py_EQ)` (Objects/object.c) for the values of this model:
identity first; then `do_richcompare`'s dispatch. `nsEq` is `ns_a == ns_b` for two different
namespaces. An int and a namespace both return `NotImplemented`, so identity decides (`False`). -/
def valEqBool (env : Env) (nsEq : Nat → Nat → Py Bool) (a b : Val) : Py Bool :=
  if a = b then .ok true else
  match a, b with
  | .int m, .int n => .ok (decide (m = n))
  | .ns i, .ns j => nsEq i j
  | .obj o, _ => env.objEq o
  | _, .obj o => env.objEq o
  | _, _ => .ok false

/-- `dict_equal_lock_held`, Objects/dictobject.c:4622-4681, with value comparisons that do not
mutate the dicts: lengths first, then each entry of `a` in order is looked up in `b`. -/
def dictEqLoop (veq : Val → Val → Py Bool) (b : Dict) : Dict → Py Bool
  | [] => .ok true
  | (k, av) :: rest =>
    match dictLookup b k with
    | none => .ok false
    | some bv =>
      match veq av bv with
      | .error e => .error e
      | .ok false => .ok false
      | .ok true => dictEqLoop veq b rest

def dictEqual (veq : Val → Val → Py Bool) (a b : Dict) : Py Bool :=
  if a.length ≠ b.length then .ok false else dictEqLoop veq b a

/-- `dict_richcompare`, Objects/dictobject.c:4694-4711, for two exact dicts. -/
def dictRichCompare (veq : Val → Val → Py Bool) (a b : Dict) (op : CmpOp) : Py CmpResult :=
  if op = .eq ∨ op = .ne then
    match dictEqual veq a b with
    | .error e => .error e
    | .ok c => .ok (.bool (c == (op == .eq)))
  else .ok .notImplemented

/-- `namespace_richcompare`, Objects/namespaceobject.c:195-207. `self` is the namespace whose slot
runs; `dictCmp` is `PyObject_RichCompare` on the two `ns_dict`s. -/
def namespaceRichcompare (dictCmp : Dict → Dict → CmpOp → Py CmpResult) (h : Heap)
    (self : Nat) (rhs : Operand) (op : CmpOp) : Py CmpResult :=
  if op = .eq ∨ op = .ne then
    match rhs with
    | .ns j =>
      match h[self]?, h[j]? with
      | some a, some b => dictCmp a.dict b.dict op
      | _, _ => .error .modelFuel
    | .other => .ok .notImplemented
  else .ok .notImplemented

/-- `do_richcompare` (Objects/object.c) tries the right operand's slot first when its type is a
strict subtype of the left operand's type. Subclasses here derive directly from
`SimpleNamespace`, so that is: the left is exact and the right is a subclass instance. -/
def reflectFirst (h : Heap) (i j : Nat) : Bool :=
  match h[i]?, h[j]? with
  | some a, some b => a.ty.exact && !b.ty.exact
  | _, _ => false

/-- `ns_a == ns_b` (inside `PyObject_RichCompareBool`) with fuel: `do_richcompare`'s choice of
slot, then `namespace_richcompare(…, Py_EQ)` over `dict_richcompare`, whose value comparisons
recurse into nested namespaces. The slot never returns `NotImplemented` for two namespaces. -/
def nsEqFuel (env : Env) (h : Heap) : Nat → Nat → Nat → Py Bool
  | 0, _, _ => .error .modelFuel
  | fuel + 1, i, j =>
    let (x, y) := if reflectFirst h i j then (j, i) else (i, j)
    match namespaceRichcompare (dictRichCompare (valEqBool env (nsEqFuel env h fuel))) h x
        (.ns y) .eq with
    | .ok (.bool b) => .ok b
    | .ok .notImplemented => .ok false
    | .error e => .error e

/-- The full comparison slot with the concrete `dict_richcompare`. -/
def nsCompare (env : Env) (fuel : Nat) (h : Heap) (self : Nat) (rhs : Operand) (op : CmpOp) :
    Py CmpResult :=
  namespaceRichcompare (dictRichCompare (valEqBool env (nsEqFuel env h fuel))) h self rhs op

/-! ## namespace_reduce, Objects/namespaceobject.c:212-224 -/

/-- The result of `__reduce__`: `(type(ns), (), ns.__dict__)`. The third item is the namespace's
own dict object (identified by its owner), not a copy. -/
structure Reduced where
  cls : NsType
  args : List Val
  stateOf : Nat
  deriving DecidableEq, Repr

def namespaceReduce (h : Heap) (self : Nat) : Py Reduced :=
  match h[self]? with
  | some o => .ok { cls := o.ty, args := [], stateOf := self }
  | none => .error .modelFuel

/-- `PyObject_CallNoArgs(type)` for a namespace type, per its `Ctor`. Returns the new heap and
either a namespace id or the type name of a non-namespace result. -/
def callType (h : Heap) (ty : NsType) : Py (Heap × Sum Nat String) :=
  match ty.ctor with
  | .default =>
    match construct h ty [] none with
    | .ok (h1, i) => .ok (h1, .inl i)
    | .error e => .error e
  | .prefill d => .ok (h ++ [{ ty := ty, dict := dictUpdate [] d }], .inl h.length)
  | .returnsOther tn => .ok (h, .inr tn)
  | .raises e => .error e

/-- `copy._reconstruct(x, None, cls, args, state)`, Lib/copy.py: `y = cls(*args)` (here `args` is
empty), then, as `y` has no `__setstate__`, `y.__dict__.update(state)`. -/
def reconstruct (h : Heap) (r : Reduced) : Py (Heap × Nat) :=
  match callType h r.cls with
  | .error e => .error e
  | .ok (_, .inr tn) => .error (.named "AttributeError" s!"'{tn}' object has no attribute '__dict__'")
  | .ok (h1, .inl y) =>
    match h1[r.stateOf]?, h1[y]? with
    | some src, some yo => .ok (setDict h1 y (dictUpdate yo.dict src.dict), y)
    | _, _ => .error .modelFuel

/-- `copy.copy(ns)`: `object.__reduce_ex__(4)` calls the overridden `__reduce__`, then `_reconstruct`. -/
def copyNs (h : Heap) (self : Nat) : Py (Heap × Nat) :=
  match namespaceReduce h self with
  | .error e => .error e
  | .ok r => reconstruct h r

/-! ## namespace_replace, Objects/namespaceobject.c:227-259 -/

/-- `namespace_replace`. `nargs` is the number of positional arguments, `kwargs` the keywords
(`NULL` is `none`). -/
def namespaceReplace (h : Heap) (self : Nat) (nargs : Nat) (kwargs : Option Dict) :
    Py (Heap × Nat) :=
  -- line 230: _PyArg_NoPositional("__replace__", args)
  if nargs ≠ 0 then .error (.typeError "__replace__() takes no positional arguments") else
  match h[self]? with
  | none => .error .modelFuel
  | some o =>
    -- line 234
    match callType h o.ty with
    | .error e => .error e
    -- lines 238-244
    | .ok (_, .inr tn) =>
      .error (.typeError s!"expect types.SimpleNamespace type, but {o.ty.fqName}() returned '{tn}' object")
    | .ok (h1, .inl r) =>
      match h1[r]?, h1[self]? with
      | some ro, some so =>
        -- lines 246-251
        let h2 := setDict h1 r (dictUpdate ro.dict so.dict)
        -- lines 252-257
        match kwargs with
        | none => .ok (h2, r)
        | some kw =>
          match h2[r]? with
          | some ro2 => .ok (setDict h2 r (dictUpdate ro2.dict kw), r)
          | none => .error .modelFuel
      | _, _ => .error .modelFuel

/-! ## _PyNamespace_New, Objects/namespaceobject.c:321-336 -/

/-- `_PyNamespace_New(kwds)`: `namespace_new(&_PyNamespace_Type, NULL, NULL)` then
`PyDict_Update(ns_dict, kwds)`, with no key validation. -/
def pyNamespaceNew (h : Heap) (kwds : Option Dict) : Py (Heap × Nat) :=
  let (h1, i) := namespaceNew h exactType () ()
  match kwds with
  | none => .ok (h1, i)
  | some kw =>
    match h1[i]? with
    | some o => .ok (setDict h1 i (dictUpdate o.dict kw), i)
    | none => .error .modelFuel

end PyLean.CoreLibs.Namespace
