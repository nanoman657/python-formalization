import PyLean.CoreLibs.Namespace.Dict

/-! Model of `Objects/namespaceobject.c` (CPython 3.15.2), the type behind
`types.SimpleNamespace`.

Scope limits, stated once:
* Dict keys are compared by identity-like `DecidableEq` (`Dict.lean`): key classes with Python
  `__eq__`/`__hash__` are out of scope, so `PyDict_Update` from a dict never fails here (its
  `< 0` branches need an out-of-memory or an `__eq__` that raises).
* A namespace subclass is modelled by its display name only: one overriding `__repr__`, `__eq__`
  or `__init__` behaves as the base type except where a function takes the subclass's behaviour
  as an explicit callback (`Pos.other`, `CtorOut`).
* Memory errors and the recursion limit are not Python outcomes of the model. -/

namespace PyLean.CoreLibs.Namespace

open PyLean

/-! ### `namespace_new` and `_PyNamespace_New` -/

/-- `namespace_new` (namespaceobject.c:28-43): the instance gets `ns_dict = PyDict_New()`. -/
def namespaceNew {V : Type} : Dict V := []

/-- `_PyNamespace_New(kwds)` (namespaceobject.c:322-336). -/
def pyNamespaceNew {V : Type} (kwds : Option (Dict V)) : Dict V :=
  let ns : Dict V := namespaceNew
  match kwds with
  | none => ns
  | some k => Dict.update ns k

/-! ### `namespace_init` -/

/-- The optional positional argument of `SimpleNamespace(mapping_or_iterable, /, **kwargs)`.
`exactDict` is `PyDict_CheckExact(arg)`. `other call` stands for `dict(arg)`
(namespaceobject.c:60): arbitrary Python code that sees the namespace's current dict, may change
it, and may fail. It returns the namespace dict afterwards and the built dict or the exception. -/
inductive Pos (V : Type) where
  | exactDict (d : Dict V)
  | other (call : Dict V → Dict V × Py (Dict V))

/-- Lines 54-71: the handling of `arg`. Returns the namespace dict afterwards and the outcome. -/
def initPositional {V : Type} (d : Dict V) (p : Pos V) : Dict V × Py Unit :=
  let r : Dict V × Py (Dict V) :=
    match p with
    | .exactDict s => (d, .ok s)
    | .other call => call d
  match r.2 with
  | .error e => (r.1, .error e)
  | .ok s =>
    if Dict.allStr s then (Dict.update r.1 s, .ok ())
    else (r.1, .error (.typeError "keywords must be strings"))

/-- `namespace_init` (namespaceobject.c:47-79). `name` is `_PyType_Name(Py_TYPE(ns))`; `pos` is
the positional tuple; `kwds` is the keyword dict (`none` is `NULL`). Returns the namespace's dict
after the call, which is observable also when the call raises, and the outcome. -/
def namespaceInit {V : Type} (name : String) (d : Dict V) (pos : List (Pos V))
    (kwds : Option (Dict V)) : Dict V × Py Unit :=
  if pos.length > 1 then
    (d, .error (.typeError s!"{name} expected at most 1 argument, got {pos.length}"))
  else
    let r1 : Dict V × Py Unit :=
      match pos with
      | [] => (d, .ok ())
      | p :: _ => initPositional d p
    match r1.2 with
    | .error e => (r1.1, .error e)
    | .ok _ =>
      match kwds with
      | none => (r1.1, .ok ())
      | some k =>
        if Dict.allStr k then (Dict.update r1.1 k, .ok ())
        else (r1.1, .error (.typeError "keywords must be strings"))

/-! ### `namespace_repr` -/

/-- A value stored in a namespace: an arbitrary object (`atom n`) or a namespace of the heap. -/
inductive Val where
  | atom (n : Nat)
  | ref (n : Nat)
  deriving DecidableEq, Repr

/-- A namespace instance. `exact` is `Py_IS_TYPE(ns, &_PyNamespace_Type)`; `tpName` is
`Py_TYPE(ns)->tp_name`. -/
structure NSObj where
  exact : Bool
  tpName : String
  dict : Dict Val

/-- `name` of line 101-102. -/
def NSObj.name (o : NSObj) : String := if o.exact then "namespace" else o.tpName

abbrev Heap := Nat → NSObj

/-- `PyObject_Repr` of an atom: arbitrary Python code that may mutate the heap and may raise. -/
structure ReprEnv where
  atomRepr : Nat → Heap → Heap × Py String

/-- `Py_ReprLeave`: removes the last occurrence of `id` from the per-thread list. -/
def reprLeave (id : Nat) (stack : List Nat) : List Nat := (stack.reverse.erase id).reverse

/-- `PyObject_Repr(value)` (line 130's `%R`): an atom runs its Python `__repr__`; a namespace
goes through `rec`, `namespace_repr` itself. -/
def reprVal (env : ReprEnv) (rec : List Nat → Heap → Nat → List Nat × Heap × Py String)
    (stack : List Nat) (h : Heap) : Val → List Nat × Heap × Py String
  | .atom n => let q := env.atomRepr n h; (stack, q.1, q.2)
  | .ref j => rec stack h j

/-- Lines 124-148: the loop over the key snapshot. `rec stack heap j` is `PyObject_Repr` of the
namespace `j`. `acc` holds the `pairs` list. Returns the repr stack, the heap and the pairs. -/
def reprLoop (env : ReprEnv) (rec : List Nat → Heap → Nat → List Nat × Heap × Py String)
    (id : Nat) (stack : List Nat) : List Key → Heap → List String →
    List Nat × Heap × Py (List String)
  | [], h, acc => (stack, h, .ok acc)
  | k :: ks, h, acc =>
    match k with
    | .other _ => reprLoop env rec id stack ks h acc
    | .str s =>
      if s.length = 0 then reprLoop env rec id stack ks h acc
      else
        match Dict.find? (h id).dict k with
        | none => reprLoop env rec id stack ks h acc
        | some v =>
          let r := reprVal env rec stack h v
          match r.2.2 with
          | .error e => (r.1, r.2.1, .error e)
          | .ok rs => reprLoop env rec id r.1 ks r.2.1 (acc ++ [s ++ "=" ++ rs])

/-- `namespace_repr` (namespaceobject.c:93-174) with the nested reprs of namespaces, which for a
value that is itself a namespace is `PyObject_Repr` reaching `namespace_repr` again. -/
def reprNS (env : ReprEnv) : Nat → List Nat → Heap → Nat → List Nat × Heap × Py String
  | 0, stack, h, _ => (stack, h, .error .modelFuel)
  | f + 1, stack, h, id =>
    let name := (h id).name
    if id ∈ stack then (stack, h, .ok (name ++ "(...)"))
    else
      let stack1 := stack ++ [id]
      let r := reprLoop env (reprNS env f) id stack1 (Dict.keys (h id).dict) h []
      let stack3 := reprLeave id r.1
      match r.2.2 with
      | .error e => (stack3, r.2.1, .error e)
      | .ok pairs => (stack3, r.2.1, .ok (name ++ "(" ++ ", ".intercalate pairs ++ ")"))

/-! ### `namespace_richcompare` -/

inductive CmpOp where
  | lt | le | eq | ne | gt | ge
  deriving DecidableEq, Repr

inductive CmpRes where
  | notImplemented
  | bool (b : Bool)
  deriving DecidableEq, Repr

/-- The two comparisons `dict_equal` makes on values (dictobject.c:4672 `PyObject_RichCompareBool`):
`ident` is `aval is bval`; `eqV` is `a == b` followed by `PyObject_IsTrue`, and may raise. -/
structure EqEnv (V : Type) where
  ident : V → V → Bool
  eqV : V → V → Py Bool

/-- The loop of `dict_equal_lock_held` (dictobject.c:4633-4680). -/
def dictEqGo {V : Type} (env : EqEnv V) (b : Dict V) : Dict V → Py Bool
  | [] => .ok true
  | (k, av) :: rest =>
    match Dict.find? b k with
    | none => .ok false
    | some bv =>
      if env.ident av bv then dictEqGo env b rest
      else
        match env.eqV av bv with
        | .error e => .error e
        | .ok true => dictEqGo env b rest
        | .ok false => .ok false

/-- `dict_equal` (dictobject.c:4622-4681). -/
def dictEq {V : Type} (env : EqEnv V) (a b : Dict V) : Py Bool :=
  if a.length ≠ b.length then .ok false else dictEqGo env b a

/-- `namespace_richcompare` (namespaceobject.c:196-207, the 3.15.2 body) through
`dict_richcompare` (dictobject.c:4695-4712). `self`/`other` are `some dict` when the object is an
instance of `SimpleNamespace` (`PyObject_TypeCheck`). -/
def namespaceRichcompare {V : Type} (env : EqEnv V) (op : CmpOp) (self other : Option (Dict V)) :
    Py CmpRes :=
  if op = .eq ∨ op = .ne then
    match self, other with
    | some a, some b =>
      match dictEq env a b with
      | .error e => .error e
      | .ok cmp => .ok (.bool (cmp == (op == .eq)))
    | _, _ => .ok .notImplemented
  else .ok .notImplemented

/-! ### `namespace_reduce` -/

/-- The tuple `(type(ns), (), ns.__dict__)`. `T` is the type of classes. -/
structure Reduce (T V : Type) where
  callable : T
  args : List V
  state : Dict V

/-- `namespace_reduce` (namespaceobject.c:213-224). -/
def namespaceReduce {T V : Type} (ty : T) (d : Dict V) : Reduce T V := ⟨ty, [], d⟩

/-- What `copy._reconstruct` (Lib/copy.py:242-266) and `pickle.load_build`
(Lib/pickle.py:1854-1876) do with a reduce tuple of an exact `SimpleNamespace`: call
`callable(*args)`, which is `namespace_new` then `namespace_init` with the empty argument tuple,
then store each state item with `__dict__[k] = v` (`update`). -/
def reconstruct {T V : Type} (name : String) (r : Reduce T V) : Dict V :=
  let y := (namespaceInit name (namespaceNew : Dict V) [] none).1
  Dict.update y r.state

/-! ### `namespace_replace` -/

/-- What `PyObject_CallNoArgs(type(self))` gave (namespaceobject.c:234): an exception, an object
that is not a `SimpleNamespace` (with its type's qualified name), or a namespace instance with
its dict. -/
inductive CtorOut (V : Type) where
  | err (e : PyExc)
  | notNamespace (resTy : String)
  | ns (d : Dict V)

/-- `namespace_replace` (namespaceobject.c:228-259). `npos` is the size of the positional tuple,
`selfTy` the qualified type name `%T` prints, `kwargs` the keyword dict (`none` is `NULL`). -/
def namespaceReplace {V : Type} (selfTy : String) (selfDict : Dict V) (npos : Nat)
    (ctor : CtorOut V) (kwargs : Option (Dict V)) : Py (Dict V) :=
  if npos ≠ 0 then .error (.typeError "__replace__() takes no positional arguments")
  else
    match ctor with
    | .err e => .error e
    | .notNamespace resTy =>
      .error (.typeError s!"expect types.SimpleNamespace type, but {selfTy}() returned '{resTy}' object")
    | .ns r =>
      let r1 := Dict.update r selfDict
      match kwargs with
      | none => .ok r1
      | some k => .ok (Dict.update r1 k)

end PyLean.CoreLibs.Namespace
