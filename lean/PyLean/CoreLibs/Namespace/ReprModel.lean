import PyLean.CoreLibs.Namespace.Model

/-!
Model of `namespace_repr` (Objects/namespaceobject.c:93-174) over a heap.

The repr calls `repr(value)` on each value, which is Python code. Values can therefore mutate the
namespaces being printed (`Hook`), raise (`boom`), or print a namespace again (`ns i`, which meets
the `Py_ReprEnter` guard when `i` is being printed).
-/

namespace PyLean.CoreLibs.Namespace

open PyLean

/-- A mutation a value's `__repr__` performs on the heap. -/
inductive Hook where
  /-- `nss[i].__dict__.pop(k, None)` -/
  | del (i : Nat) (k : Key)
  /-- `nss[i].__dict__[k] = Atom(id, None, r)` -/
  | put (i : Nat) (k : Key) (id : Nat) (r : String)
  deriving Repr, Inhabited

/-- The values a namespace can hold in the model. -/
inductive Val where
  /-- an object with `__repr__` returning `r`; `==` is true for atoms of the same group `grp`
  (`none`: never equal to another object, like NaN) -/
  | atom (id : Nat) (grp : Option Nat) (r : String)
  /-- the namespace `nss[i]` -/
  | ns (i : Nat)
  /-- `__repr__` and `__eq__` raise `ValueError("boom")` -/
  | boom (id : Nat)
  /-- `__repr__` performs a mutation, then returns `r` -/
  | hook (id : Nat) (r : String) (h : Hook)
  deriving Repr, Inhabited

/-- A namespace object: its class and its `ns_dict`. -/
structure NsObj where
  cls : Option Cls
  d : Dict Val
  deriving Inhabited

/-- The heap, and the interpreter's `Py_ReprEnter` list (most recent first). -/
structure World where
  nss : List NsObj
  stack : List Nat
  deriving Inhabited

def World.setDict (w : World) (i : Nat) (f : Dict Val → Dict Val) : World :=
  { w with nss := w.nss.modify i (fun o => { o with d := f o.d }) }

def applyHook (w : World) : Hook → World
  | .del i k => w.setDict i (fun d => delItem d k)
  | .put i k id r => w.setDict i (fun d => setItem d k (.atom id none r))

/-- `repr(v)` for a value, given `recur`, the repr of namespace `nss[j]`. -/
def reprVal (recur : World → Nat → Py String × World) (w : World) : Val → Py String × World
  | .atom _ _ r => (.ok r, w)
  | .boom _ => (.error (.valueError "boom"), w)
  | .hook _ r h => (.ok r, applyHook w h)
  | .ns j => recur w j

/-- The loop `while ((key = PyIter_Next(keys_iter)) != NULL)` over the snapshot `keys` of the dict
of `nss[i]`: each key is looked up again in the live dict (`PyDict_GetItemRef`); a key that is gone
is skipped, a failing `repr` ends the loop. `acc` holds the items so far, most recent first. -/
def reprLoop (recur : World → Nat → Py String × World) (i : Nat) :
    World → List Key → List String → Py (List String) × World
  | w, [], acc => (.ok acc.reverse, w)
  | w, k :: ks, acc =>
    match k with
    | .o _ => reprLoop recur i w ks acc
    | .s name =>
      if name = "" then reprLoop recur i w ks acc
      else
        match (w.nss[i]?).bind (fun o => lookup o.d k) with
        | none => reprLoop recur i w ks acc
        | some v =>
          match reprVal recur w v with
          | (.error e, w') => (.error e, w')
          | (.ok s, w') => reprLoop recur i w' ks ((name ++ "=" ++ s) :: acc)

/-- `namespace_repr` of `nss[i]`, with fuel for the recursion through `ns j` values. -/
def nsRepr : Nat → World → Nat → Py String × World
  | 0, w, _ => (.error .modelFuel, w)
  | fuel + 1, w, i =>
    match w.nss[i]? with
    | none => (.error .modelFuel, w)
    | some o =>
      let name := match o.cls with
        | none => "namespace"
        | some c => c.name
      -- i = Py_ReprEnter(ns); if (i != 0) return "%s(...)"
      if i ∈ w.stack then (.ok (name ++ "(...)"), w)
      else
        let w1 : World := { w with stack := i :: w.stack }
        -- keys = PyDict_Keys(d)
        let (r, w2) := reprLoop (nsRepr fuel) i w1 (o.d.map Prod.fst) []
        -- Py_ReprLeave(ns), on the success and the error path alike
        let w3 : World := { w2 with stack := w2.stack.erase i }
        match r with
        | .error e => (.error e, w3)
        | .ok items => (.ok (name ++ "(" ++ ", ".intercalate items ++ ")"), w3)

/-- Fuel that suffices: every nested call is on a namespace not yet on the stack. -/
def nsReprTop (w : World) (i : Nat) : Py String × World := nsRepr (w.nss.length + 1) w i

/-! ### `==` on values, for nested namespaces -/

/-- Object identity of two values (distinct constructors are distinct objects). -/
def identVal : Val → Val → Bool
  | .atom a _ _, .atom b _ _ => a == b
  | .ns i, .ns j => i == j
  | .boom a, .boom b => a == b
  | .hook a _ _, .hook b _ _ => a == b
  | _, _ => false

/-- `a == b` for two values that are not identical, as a truth value, with fuel for nesting. -/
def veqVal : Nat → World → Val → Val → Py Bool
  | 0, _, _, _ => .error .modelFuel
  | fuel + 1, w, v1, v2 =>
    match v1, v2 with
    | .boom _, _ => .error (.valueError "boom")
    | _, .boom _ => .error (.valueError "boom")
    | .atom _ (some g) _, .atom _ (some h) _ => .ok (g == h)
    | .ns i, .ns j =>
      match w.nss[i]?, w.nss[j]? with
      | some a, some b =>
        match richcompare (rcb identVal (veqVal fuel w)) (.ns a.d) (.ns b.d) .eq with
        | .error e => .error e
        | .ok r => .ok (r.getD false)
      | _, _ => .error .modelFuel
    | _, _ => .ok false

/-- `ns[i] == ns[j]` on the heap `w` (both are namespaces). -/
def nsEq (w : World) (i j : Nat) : Py (Option Bool) :=
  match w.nss[i]?, w.nss[j]? with
  | some a, some b =>
    richcompare (rcb identVal (veqVal (w.nss.length + 1) w)) (.ns a.d) (.ns b.d) .eq
  | _, _ => .error .modelFuel

end PyLean.CoreLibs.Namespace
