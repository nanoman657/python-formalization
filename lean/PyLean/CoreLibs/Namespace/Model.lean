import PyLean.Core

/-!
`types.SimpleNamespace`: CPython 3.15.2 `Objects/namespaceobject.c`.

A namespace is modelled by its `__dict__`: an insertion-ordered list of `(key, value)`
pairs with distinct keys (`Dict`). A key is a `str`, or another object of which only the
repr matters here (`Key.other`). Values are a type parameter `V`. Where the C code calls
Python code on a value (`%R` in `namespace_repr`, `==` in the dict comparison that
`namespace_richcompare` delegates to), the model takes that operation as an argument that may
raise, so the raising paths are part of the model.

Scope limits, stated rather than modelled:
* allocation failures (`PyExc` has no MemoryError), so `PyDict_New` and `tp_alloc` never fail;
* the recursion guard of `namespace_repr` (`Py_ReprEnter`): values are not heap objects here;
* object identity: `__reduce__` returns the live dict, modelled as the dict value itself;
* GC traversal, clearing and deallocation, which the coverage table excludes by policy.
-/

namespace PyLean.CoreLibs.Namespace

/-- A key of a namespace `__dict__`: a `str`, or any other object (kept as its repr). -/
inductive Key where
  | str (s : String)
  | other (repr : String)
  deriving DecidableEq, Repr, Inhabited

/-- An insertion-ordered dict with distinct keys (the `PyDict` invariant). -/
abbrev Dict (V : Type) := List (Key × V)

section
variable {V : Type}

/-- `d[k] = v`: an existing key keeps its position, a new key is appended. -/
def setItem (d : Dict V) (k : Key) (v : V) : Dict V :=
  if d.any (fun p => decide (p.1 = k)) then
    d.map (fun p => if decide (p.1 = k) then (k, v) else p)
  else d ++ [(k, v)]

/-- `PyDict_Update(d, src)`: `setItem` for each entry of `src`, in order. -/
def dictUpdate (d : Dict V) : Dict V → Dict V
  | [] => d
  | (k, v) :: rest => dictUpdate (setItem d k v) rest

/-- `PyArg_ValidateKeywordArguments`: every key must be a `str`. -/
def validateKeywords (d : Dict V) : Py Unit :=
  if d.all (fun p => match p.1 with | .str _ => true | .other _ => false) then .ok ()
  else .error (.typeError "keywords must be strings")

/-! ### `namespace_init` (Objects/namespaceobject.c:46-79) -/

/-- Lines 54-71: the positional argument. `conv` is `dict(arg)`, or `arg` itself when it is an
exact dict (line 56-57); it is used only when `nargs = 1`. The returned dict is the dict after
the in-place update that the C code makes, which is unchanged on error. -/
def initPositional (ns : Dict V) (nargs : Nat) (conv : Py (Dict V)) : Dict V × Py Unit :=
  if nargs = 0 then (ns, .ok ())
  else
    match conv with
    | .error e => (ns, .error e)
    | .ok d =>
      match validateKeywords d with
      | .error e => (ns, .error e)
      | .ok () => (dictUpdate ns d, .ok ())

/-- Lines 46-79. `name` is `_PyType_Name(Py_TYPE(ns))`, used in the argument-count message
(`PyArg_UnpackTuple`, Python/getargs.c:2865). `nargs` is the number of positional arguments,
and `kwds` is `none` when there are no keyword arguments (line 72). Returns the dict after the
C code's in-place updates, which keep the entries applied before a failing step, and the result. -/
def init (name : String) (ns : Dict V) (nargs : Nat) (conv : Py (Dict V))
    (kwds : Option (Dict V)) : Dict V × Py Unit :=
  if 1 < nargs then
    (ns, .error (.typeError s!"{name} expected at most 1 argument, got {nargs}"))
  else
    match initPositional ns nargs conv with
    | (ns1, .error e) => (ns1, .error e)
    | (ns1, .ok ()) =>
      match kwds with
      | none => (ns1, .ok ())
      | some k =>
        match validateKeywords k with
        | .error e => (ns1, .error e)
        | .ok () => (dictUpdate ns1 k, .ok ())

/-! ### `namespace_new` (Objects/namespaceobject.c:28-43) and `_PyNamespace_New` (321-336) -/

/-- Lines 33-41 with allocation succeeding: the new object's dict is empty. `namespace_new`
does not read its `args` or `kwds`; those are read by `namespace_init`. -/
def new {α β : Type} (_args : α) (_kwds : β) : Dict V := []

/-- `_PyNamespace_New(kwds)`, lines 322-335: `namespace_new`, then `PyDict_Update` with `kwds`.
There is no keyword check on this path. -/
def newFromKwds (kwds : Option (Dict V)) : Dict V :=
  match kwds with
  | none => []
  | some k => dictUpdate [] k

/-! ### `namespace_repr` (Objects/namespaceobject.c:93-174), without the `Py_ReprEnter` guard -/

/-- Lines 124-143: one item. Only `str` keys whose length is positive are shown (line 125);
the item is `key=repr(value)` (line 130, `%U=%R`). -/
def reprItem (rv : V → Py String) : Key × V → Py (Option String)
  | (.str s, v) => if s.isEmpty then .ok none else (fun r => some (s ++ "=" ++ r)) <$> rv v
  | (.other _, _) => .ok none

/-- Lines 109-163: `name(item, item, ...)`, the items joined by `", "` (line 154-158).
`rv` is `PyObject_Repr` on a value and may raise. The first raising value is the error. -/
def reprNs (name : String) (rv : V → Py String) (d : Dict V) : Py String := do
  let items ← d.mapM (reprItem rv)
  return name ++ "(" ++ ", ".intercalate (items.filterMap id) ++ ")"

/-! ### `dict_richcompare` for the `==` and `!=` that `namespace_richcompare` delegates to -/

/-- `dict_equal`: the lengths must agree, then each key of `a` must be in `b` with an equal value.
`eqV` is `PyObject_RichCompare(.., Py_EQ)` on values and may raise. -/
def getValue (d : Dict V) (k : Key) : Option V :=
  (d.find? (fun p => decide (p.1 = k))).map Prod.snd

def dictEqLoop (eqV : V → V → Py Bool) (b : Dict V) : Dict V → Py Bool
  | [] => .ok true
  | (k, v) :: rest =>
    match getValue b k with
    | none => .ok false
    | some w => do
      let same ← eqV v w
      if same then dictEqLoop eqV b rest else .ok false

def dictEq (eqV : V → V → Py Bool) (a b : Dict V) : Py Bool :=
  if a.length ≠ b.length then .ok false else dictEqLoop eqV b a

/-- The comparison operators, as `Py_LT` ... `Py_GE`. -/
inductive CmpOp where
  | lt | le | eq | ne | gt | ge
  deriving DecidableEq, Repr

/-- `dict_richcompare`: `==` and `!=` compare the dicts; the ordering operators are not
implemented for dicts (`NotImplemented`, modelled as `none`). -/
def dictRichCompare (eqV : V → V → Py Bool) : CmpOp → Dict V → Dict V → Py (Option Bool)
  | .eq, a, b => (fun r => some r) <$> dictEq eqV a b
  | .ne, a, b => (fun r => some (!r)) <$> dictEq eqV a b
  | _, _, _ => .ok none

/-! ### `namespace_richcompare` (Objects/namespaceobject.c:196-207, as in 3.15.2) -/

/-- An operand: a namespace (its dict, `PyObject_TypeCheck` passes for subclasses too), or any
object that is not a namespace. -/
inductive Operand (V : Type) where
  | ns (d : Dict V)
  | other

/-- Lines 198-206: when `op` is `==` or `!=` and both operands are namespaces, the dicts are
compared with `dictCmp` (which may raise). Otherwise the result is `NotImplemented` (`none`),
line 206. In particular every ordering operator returns `NotImplemented`. -/
def richCompare (dictCmp : CmpOp → Dict V → Dict V → Py (Option Bool)) (op : CmpOp)
    (a b : Operand V) : Py (Option Bool) :=
  match op, a, b with
  | .eq, .ns x, .ns y => dictCmp .eq x y
  | .ne, .ns x, .ns y => dictCmp .ne x y
  | _, _, _ => .ok none

/-! ### `namespace_replace` (Objects/namespaceobject.c:227-259) -/

/-- Lines 230-257. `nPos` counts the positional arguments (`_PyArg_NoPositional`, line 230).
`made` is the result of `Py_TYPE(self)()` (line 234): `some d` when it is a namespace with dict
`d`, and `none` when it is another object, which the C code rejects (lines 238-244; that message is
not modelled here). `kwargs` is `none` when there are no keyword arguments. The keyword dict is
merged with `PyDict_Update` (line 253), not checked with `PyArg_ValidateKeywordArguments`. -/
def replace (nPos : Nat) (self : Dict V) (made : Py (Option (Dict V)))
    (kwargs : Option (Dict V)) : Py (Dict V) :=
  if 0 < nPos then .error (.typeError "__replace__() takes no positional arguments")
  else
    match made with
    | .error e => .error e
    | .ok none => .error (.typeError "~expect types.SimpleNamespace type, but returned a non-namespace object")
    | .ok (some d) =>
      let r := dictUpdate d self
      match kwargs with
      | none => .ok r
      | some k => .ok (dictUpdate r k)

/-! ### `namespace_reduce` (Objects/namespaceobject.c:213-224) -/

/-- `(Py_TYPE(ns), (), ns->ns_dict)`: the third item is the namespace's own dict. -/
def reduce (cls : String) (d : Dict V) : String × List Unit × Dict V := (cls, [], d)

end

end PyLean.CoreLibs.Namespace
