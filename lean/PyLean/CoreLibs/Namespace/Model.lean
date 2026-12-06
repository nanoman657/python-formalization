import PyLean.Core

/-!
Model of `Objects/namespaceobject.c` (CPython 3.15.2), the type behind `types.SimpleNamespace`.

A namespace is its `ns_dict`: an insertion-ordered dict. Generic parts (construction, `==`,
`__reduce__`, `__replace__`) are modelled over an abstract value type `V`; the repr is modelled over
a concrete value type `Val` with a heap, because `repr` runs Python code (the values' `__repr__`) that
can mutate the namespace being printed and can re-enter `repr` on the same namespace.

Scope limits (stated, not hidden): keys are `str` or `int` (the two hashable kinds the difftest
builds; `str` subclasses are not modelled), classes are modelled by name, `ns_dict` is never NULL
(`tp_clear` is excluded), `Py_EnterRecursiveCall` limits are not modelled, and a `__eq__`/`__repr__`
that mutates a dict while `dict_equal` iterates it is not modelled (the repr's mutation is).
-/

namespace PyLean.CoreLibs.Namespace

open PyLean

/-! ### Dicts -/

/-- A dict key: a `str`, or an `int` (any non-`str` hashable). -/
inductive Key where
  | s (str : String)
  | o (n : Int)
  deriving DecidableEq, Repr, Inhabited

/-- An insertion-ordered dict. Invariant of every real dict: the keys are distinct (`Nodup`). -/
abbrev Dict (V : Type) := List (Key × V)

def Dict.NodupKeys {V : Type} (d : Dict V) : Prop := (d.map Prod.fst).Nodup

/-- `d[k]` (the entry for `k`, if any). -/
def lookup {V : Type} : Dict V → Key → Option V
  | [], _ => none
  | (k', v) :: rest, k => if k' = k then some v else lookup rest k

/-- `d[k] = v`: an existing key keeps its position, a new key goes last. -/
def setItem {V : Type} : Dict V → Key → V → Dict V
  | [], k, v => [(k, v)]
  | (k', v') :: rest, k, v => if k' = k then (k, v) :: rest else (k', v') :: setItem rest k v

/-- `PyDict_Update(d, src)`: `src` in its own order, each entry through `setItem`. -/
def update {V : Type} (d src : Dict V) : Dict V :=
  src.foldl (fun acc p => setItem acc p.1 p.2) d

/-- `del d[k]`. -/
def delItem {V : Type} : Dict V → Key → Dict V
  | [], _ => []
  | (a, b) :: rest, k => if a = k then delItem rest k else (a, b) :: delItem rest k

/-- `_PyDict_HasOnlyStringKeys` (Objects/dictobject.c:1798-1810; for the general kind it checks
`PyUnicode_Check` on every key). -/
def hasOnlyStrKeys {V : Type} (d : Dict V) : Bool :=
  d.all fun p => match p.1 with
    | .s _ => true
    | .o _ => false

/-- `PyArg_ValidateKeywordArguments` (Python/getargs.c:1639-1651). -/
def validateKw {V : Type} (d : Dict V) : Py Unit :=
  if hasOnlyStrKeys d then .ok () else .error (.typeError "keywords must be strings")

/-! ### Classes -/

/-- A class of namespace objects. `name` is `tp_name` (for a heap type, `__name__`), `qual` is the
fully qualified name `%T` prints. `none` stands for `types.SimpleNamespace` itself. -/
structure Cls where
  name : String
  qual : String
  deriving DecidableEq, Repr, Inhabited

/-- `_PyType_Name` (Objects/typeobject.c): the part of `tp_name` after the last `.`. -/
def typeName (n : String) : String :=
  match n.splitOn "." with
  | [] => n
  | parts => parts.getLast!

/-- `%.200s` keeps at most 200 bytes; the model's names are ASCII. -/
def trunc200 (s : String) : String := String.ofList (s.toList.take 200)

/-- `_PyType_Name(Py_TYPE(ns))`. -/
def clsTypeName : Option Cls → String
  | none => "SimpleNamespace"
  | some c => typeName c.name

/-! ### `namespace_new`, `namespace_init`, `_PyNamespace_New` -/

/-- An element of an iterable handed to `dict(...)`: a 2-item sequence, a sequence of another
length, a non-sequence, or an iterator step that raises. -/
inductive Item (V : Type) where
  | pair (k : Key) (v : V)
  | badLen (n : Nat)
  | notSeq
  | boom
  deriving Repr

/-- The optional positional argument of `SimpleNamespace(mapping_or_iterable=(), /, **kwargs)`. -/
inductive Arg (V : Type) where
  /-- an exact `dict` (used as is) -/
  | dictExact (d : Dict V)
  /-- any other mapping with `keys()` (copied by `dict(arg)`) -/
  | mapping (d : Dict V)
  /-- an iterable of items (`dict(arg)` through `PyDict_MergeFromSeq2`) -/
  | pairs (items : List (Item V))
  /-- an object that is not iterable; `tn` is its type's name -/
  | notIter (tn : String)
  deriving Repr

/-- `PyDict_MergeFromSeq2` (Objects/dictobject.c:4060-4125), items numbered from `i`. -/
def mergeFromSeq2 {V : Type} : Nat → List (Item V) → Dict V → Py (Dict V)
  | _, [], d => .ok d
  | i, .pair k v :: rest, d => mergeFromSeq2 (i + 1) rest (setItem d k v)
  | _, .notSeq :: _, _ => .error (.typeError "object is not iterable")
  | _, .boom :: _, _ => .error (.valueError "boom")
  | i, .badLen n :: _, _ =>
    .error (.valueError s!"dictionary update sequence element #{i} has length {n}; 2 is required")

/-- `dict(arg)` for an `arg` that is not an exact dict (`PyObject_CallOneArg(&PyDict_Type, arg)`). -/
def callDict {V : Type} : Arg V → Py (Dict V)
  | .dictExact d => .ok d
  | .mapping d => .ok d
  | .pairs items => mergeFromSeq2 0 items []
  | .notIter tn => .error (.typeError s!"'{tn}' object is not iterable")

/-- `namespace_new` (Objects/namespaceobject.c:28-43): it ignores `args`/`kwds`; the dict is empty. -/
def new {V : Type} (_args : List (Arg V)) (_kwds : Dict V) : Dict V := []

/-- `namespace_init` (Objects/namespaceobject.c:47-79) on the object whose dict is `d0`. Returns the
outcome and the dict afterwards: the positional dict is merged before the keywords are validated,
so a failure on the keywords leaves the positional entries in place. -/
def init {V : Type} (cls : Option Cls) (d0 : Dict V) (pos : List (Arg V)) (kwds : Dict V) :
    Py Unit × Dict V :=
  -- PyArg_UnpackTuple(args, _PyType_Name(Py_TYPE(ns)), 0, 1, &arg)
  if pos.length > 1 then
    (.error (.typeError s!"{trunc200 (clsTypeName cls)} expected at most 1 argument, got {pos.length}"), d0)
  else
    let step2 (d1 : Dict V) : Py Unit × Dict V :=
      -- if (kwds == NULL) return 0; PyArg_ValidateKeywordArguments(kwds); PyDict_Update
      match validateKw kwds with
      | .error e => (.error e, d1)
      | .ok _ => (.ok (), update d1 kwds)
    match pos with
    | [] => step2 d0
    | arg :: _ =>
      match (match arg with
          | .dictExact d => Except.ok d
          | a => callDict a) with
      | .error e => (.error e, d0)
      | .ok dict =>
        match validateKw dict with
        | .error e => (.error e, d0)
        | .ok _ => step2 (update d0 dict)

/-- `type_call` on a namespace type: `namespace_new`, then `namespace_init` on the new object. -/
def construct {V : Type} (cls : Option Cls) (pos : List (Arg V)) (kwds : Dict V) : Py (Dict V) :=
  match init cls (new pos kwds) pos kwds with
  | (.ok _, d) => .ok d
  | (.error e, _) => .error e

/-- `_PyNamespace_New` (Objects/namespaceobject.c:322-336): no key validation. -/
def pyNamespaceNew {V : Type} (kwds : Option (Dict V)) : Dict V :=
  match kwds with
  | none => new [] []
  | some k => update (new [] []) k

/-! ### `namespace_richcompare` -/

inductive Op where
  | lt | le | eq | ne | gt | ge
  deriving DecidableEq, Repr

/-- The two operands of a comparison: a namespace (instance of the type or a subclass) with its
dict, or any other object. -/
inductive Obj (V : Type) where
  | ns (d : Dict V)
  | other
  deriving Repr

/-- `dict_equal` (Objects/dictobject.c:4622-4681) given `PyObject_RichCompareBool(_, _, Py_EQ)` as
`rcb`: lengths first, then `a`'s entries in insertion order, stopping at the first mismatch or
exception. -/
def dictEqual {V : Type} (rcb : V → V → Py Bool) (a b : Dict V) : Py Bool :=
  if a.length ≠ b.length then .ok false
  else
    let rec go : Dict V → Py Bool
      | [] => .ok true
      | (k, av) :: rest =>
        match lookup b k with
        | none => .ok false
        | some bv =>
          match rcb av bv with
          | .error e => .error e
          | .ok false => .ok false
          | .ok true => go rest
    go a

/-- `PyObject_RichCompareBool(v, w, Py_EQ)`: identity first, then `==` (the value's `__eq__`
protocol, with its truthiness) `veq`. -/
def rcb {V : Type} (ident : V → V → Bool) (veq : V → V → Py Bool) (v w : V) : Py Bool :=
  if ident v w then .ok true else veq v w

/-- `namespace_richcompare` (Objects/namespaceobject.c:196-207). `none` is `NotImplemented`. -/
def richcompare {V : Type} (rc : V → V → Py Bool) (self oth : Obj V) (op : Op) : Py (Option Bool) :=
  match self, oth with
  | .ns a, .ns b =>
    if op = .eq ∨ op = .ne then
      -- PyObject_RichCompare(dict, dict, op) → dict_richcompare
      match dictEqual rc a b with
      | .error e => .error e
      | .ok c => .ok (some (decide (c = (op = .eq))))
    else .ok none
  | _, _ => .ok none

/-! ### `namespace_reduce`, `namespace_replace` -/

/-- The tuple `__reduce__` returns: `(type(ns), (), ns.__dict__)`. -/
structure Reduced (V : Type) where
  cls : Option Cls
  args : List V
  state : Dict V

/-- `namespace_reduce` (Objects/namespaceobject.c:213-224). -/
def reduce {V : Type} (cls : Option Cls) (d : Dict V) : Reduced V :=
  { cls := cls, args := [], state := d }

/-- Rebuilding from a reduce tuple the way `copy`/`pickle` do: call `cls(*args)`, then
`obj.__dict__.update(state)`. (`copy._reconstruct` and `pickle.load_build` both do this for a dict
state; neither validates keys.) -/
def rebuild {V : Type} (r : Reduced V) : Py (Dict V) :=
  match construct r.cls [] [] with
  | .error e => .error e
  | .ok d => .ok (update d r.state)

/-- What calling `type(self)()` yields in `namespace_replace`. -/
inductive Ctor (V : Type) where
  /-- a namespace; its dict is whatever the subclass's `__new__`/`__init__` left in it -/
  | ns (d : Dict V)
  /-- some other object (a `__new__` that returns one); `tn` is `%T` of it -/
  | nonNs (tn : String)
  /-- the call raises -/
  | raises (e : PyExc)

/-- `namespace_replace` (Objects/namespaceobject.c:228-259) on `self` of class `cls` with dict
`selfd`, `npos` positional arguments, keyword arguments `kwargs` (none if no keywords). -/
def replace {V : Type} (cls : Option Cls) (selfd : Dict V) (npos : Nat) (ctor : Ctor V)
    (kwargs : Option (Dict V)) : Py (Dict V) :=
  if npos ≠ 0 then .error (.typeError "__replace__() takes no positional arguments")
  else
    match ctor with
    | .raises e => .error e
    | .nonNs tn =>
      .error (.typeError s!"expect types.SimpleNamespace type, but {(cls.map (·.qual)).getD "types.SimpleNamespace"}() returned '{tn}' object")
    | .ns rd =>
      let d1 := update rd selfd
      match kwargs with
      | none => .ok d1
      | some kw => .ok (update d1 kw)

end PyLean.CoreLibs.Namespace
