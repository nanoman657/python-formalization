import PyLean.CoreLibs.Namespace.Lemmas

/-!
Properties of construction (`namespace_new`, `namespace_init`, `_PyNamespace_New`), `==`
(`namespace_richcompare`), `__reduce__` and `__replace__`, over an abstract value type `V`.

Hypotheses: a dict's keys are distinct (`Dict.NodupKeys`, the invariant of every `dict`), where a
statement needs it. Nothing is assumed about the values: `ident` and `veq` are arbitrary.
-/

namespace PyLean.CoreLibs.Namespace

open PyLean

/-! ### Construction -/

/-- `namespace_init` (and the `namespace_new` that precedes it in `type_call`): for every starting
dict `d0` (a namespace being re-initialised by `ns.__init__(...)` or the empty one `new` makes),
every positional-argument list and keyword dict:
(a) two or more positional arguments are a `TypeError` naming `_PyType_Name` (cut at 200 bytes),
the dict untouched;
(b) with no positional argument, keywords with a non-`str` key are a `TypeError` that leaves the dict
alone; otherwise the call succeeds and every key reads the last keyword value, else the old value;
(c) with one positional argument `a`: if `dict(a)` fails the error is passed on and the dict is
untouched; if `dict(a)` has a non-`str` key the error is `keywords must be strings` and the dict is
untouched; then keywords with a non-`str` key give the same error but the positional dict is
already merged (the partial update stays); with both fine, the dict is `d0` updated by `dict(a)`,
then by the keywords (the later source wins, the earlier position is kept). -/
def NsInit : Prop :=
  ∀ (V : Type) (cls : Option Cls) (d0 : Dict V) (pos : List (Arg V)) (kwds : Dict V),
    (1 < pos.length →
      init cls d0 pos kwds =
        (.error (.typeError s!"{trunc200 (clsTypeName cls)} expected at most 1 argument, got {pos.length}"), d0)) ∧
    (pos = [] →
      (hasOnlyStrKeys kwds = false →
        init cls d0 pos kwds = (.error (.typeError "keywords must be strings"), d0)) ∧
      (hasOnlyStrKeys kwds = true →
        (init cls d0 pos kwds).1 = .ok () ∧
        ∀ k, lookup (init cls d0 pos kwds).2 k = (lookupLast kwds k).or (lookup d0 k))) ∧
    (∀ a, pos = [a] →
      (∀ e, callDict a = .error e → init cls d0 pos kwds = (.error e, d0)) ∧
      (∀ dict, callDict a = .ok dict → hasOnlyStrKeys dict = false →
        init cls d0 pos kwds = (.error (.typeError "keywords must be strings"), d0)) ∧
      (∀ dict, callDict a = .ok dict → hasOnlyStrKeys dict = true → hasOnlyStrKeys kwds = false →
        init cls d0 pos kwds = (.error (.typeError "keywords must be strings"), update d0 dict)) ∧
      (∀ dict, callDict a = .ok dict → hasOnlyStrKeys dict = true → hasOnlyStrKeys kwds = true →
        (init cls d0 pos kwds).1 = .ok () ∧
        ∀ k, lookup (init cls d0 pos kwds).2 k =
          (lookupLast kwds k).or ((lookupLast dict k).or (lookup d0 k))))

theorem nsInit_proven : NsInit := by
  intro V cls d0 pos kwds
  refine ⟨?_, ?_, ?_⟩
  · intro h
    simp [init, h]
  · intro hpos
    subst hpos
    refine ⟨?_, ?_⟩
    · intro h
      simp [init, validateKw, h]
    · intro h
      simp [init, validateKw, h]
      intro k
      rw [lookup_update]
  · intro a hpos
    subst hpos
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro e he
      cases a with
      | dictExact d => simp [callDict] at he
      | _ => simp [init, he]
    · intro dict hd hs
      cases a <;> simp [callDict] at hd <;> simp [init, callDict, validateKw, hd, hs]
    · intro dict hd hs hk
      cases a <;> simp [callDict] at hd <;> simp [init, callDict, validateKw, hd, hs, hk]
    · intro dict hd hs hk
      cases a <;> simp [callDict] at hd <;>
        simp [init, callDict, validateKw, hd, hs, hk] <;> intro k <;>
        rw [lookup_update, lookup_update]

/-- Construction from outside: `SimpleNamespace(...)` is `namespace_new` (an empty dict whatever
the arguments) followed by `namespace_init`; `_PyNamespace_New` does the same with the keywords but
skips the `str`-key check. For every class, with distinct keys:
(a) `SimpleNamespace(**kw)` with `str` keys keeps `kw`'s entries in order;
(b) `SimpleNamespace(d)` with a `str`-keyed dict `d` keeps `d`'s entries in order;
(c) `_PyNamespace_New(kw)` keeps `kw` in order whatever the key types, while `SimpleNamespace(**kw)`
refuses a `kw` with a non-`str` key. -/
def NsConstruct : Prop :=
  ∀ (V : Type) (cls : Option Cls) (kw d : Dict V),
    Dict.NodupKeys kw → Dict.NodupKeys d →
    (hasOnlyStrKeys kw = true → construct cls [] kw = .ok kw) ∧
    (hasOnlyStrKeys d = true → construct cls [.dictExact d] [] = .ok d) ∧
    pyNamespaceNew (some kw) = kw ∧
    (hasOnlyStrKeys kw = false → construct cls [] kw = .error (.typeError "keywords must be strings"))

theorem nsConstruct_proven : NsConstruct := by
  intro V cls kw d hkw hd
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h
    simp [construct, new, init, validateKw, h, update_nil_left kw hkw]
  · intro h
    simp [construct, new, init, validateKw, callDict, h, update_nil_left d hd]
  · simp [pyNamespaceNew, new, update_nil_left kw hkw]
  · intro h
    simp [construct, new, init, validateKw, h]

/-! ### Equality -/

/-- `namespace_richcompare` for every value comparison (`ident` is object identity, `veq` is
`==` with its truthiness, either may raise):
(a) with `<`, `<=`, `>`, `>=` the answer is `NotImplemented`, for two namespaces too;
(b) if either operand is not a namespace, `NotImplemented` (`other` stands for any such object);
(c) `!=` is `==` negated, an exception being the same exception;
(d) `==` answers `True` exactly when the lengths agree and every entry of the left dict is found in
the right with a value that compares equal through `PyObject_RichCompareBool` (identity first);
(e) the first entry of the left dict decides before the rest is looked at: a value comparison that
raises raises, an unequal one answers `False`, and a missing key answers `False`;
(f) for object identity that is reflexive, a namespace equals itself and never raises, whatever
`veq` does. -/
def NsEq : Prop :=
  ∀ (V : Type) (ident : V → V → Bool) (veq : V → V → Py Bool) (a b : Dict V),
    let rc := rcb ident veq
    (∀ op, op ≠ .eq → op ≠ .ne → richcompare rc (.ns a) (.ns b) op = .ok none) ∧
    (∀ op (x : Obj V), richcompare rc .other x op = .ok none ∧ richcompare rc x .other op = .ok none) ∧
    (richcompare rc (.ns a) (.ns b) .ne =
      (fun o => o.map (fun c => !c)) <$> richcompare rc (.ns a) (.ns b) .eq) ∧
    (richcompare rc (.ns a) (.ns b) .eq = .ok (some true) ↔
      a.length = b.length ∧ ∀ p ∈ a, ∃ w, lookup b p.1 = some w ∧ rc p.2 w = .ok true) ∧
    (∀ k av rest, a = (k, av) :: rest → a.length = b.length →
      (lookup b k = none → richcompare rc (.ns a) (.ns b) .eq = .ok (some false)) ∧
      (∀ bv, lookup b k = some bv → rc av bv = .ok false →
        richcompare rc (.ns a) (.ns b) .eq = .ok (some false)) ∧
      (∀ bv e, lookup b k = some bv → rc av bv = .error e →
        richcompare rc (.ns a) (.ns b) .eq = .error e)) ∧
    ((∀ v, ident v v = true) → Dict.NodupKeys a →
      richcompare rc (.ns a) (.ns a) .eq = .ok (some true))

theorem dictEqual_go_true {V : Type} (rc : V → V → Py Bool) (b : Dict V) :
    ∀ a : Dict V, dictEqual.go rc b a = .ok true ↔
      ∀ p ∈ a, ∃ w, lookup b p.1 = some w ∧ rc p.2 w = .ok true := by
  intro a
  induction a with
  | nil => simp [dictEqual.go]
  | cons p a ih =>
    obtain ⟨k, av⟩ := p
    rw [List.forall_mem_cons, ← ih]
    cases hl : lookup b k with
    | none => simp [dictEqual.go, hl]
    | some bv =>
      cases hr : rc av bv with
      | error e => simp [dictEqual.go, hl, hr]
      | ok c =>
        cases c with
        | false => simp [dictEqual.go, hl, hr]
        | true => simp [dictEqual.go, hl, hr]

theorem nsEq_proven : NsEq := by
  intro V ident veq a b rc
  have key : ∀ op, richcompare rc (.ns a) (.ns b) op =
      if op = .eq ∨ op = .ne then
        (match dictEqual rc a b with
          | .error e => .error e
          | .ok c => .ok (some (decide (c = (op = .eq)))))
      else .ok none := fun op => rfl
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro op h1 h2
    rw [key]
    simp [h1, h2]
  · intro op x
    cases x <;> simp [richcompare]
  · rw [key, key]
    cases h : dictEqual rc a b with
    | error e => simp [Functor.map, Except.map]
    | ok c => cases c <;> simp [Functor.map, Except.map]
  · rw [key]
    simp only [true_or, if_true]
    constructor
    · intro h
      unfold dictEqual at h
      by_cases hl : a.length = b.length
      · refine ⟨hl, ?_⟩
        rw [if_neg (by simpa using hl)] at h
        cases hg : dictEqual.go rc b a with
        | error e => simp [hg] at h
        | ok c =>
          cases c with
          | false => simp [hg] at h
          | true => exact (dictEqual_go_true rc b a).1 hg
      · rw [if_pos hl] at h
        simp at h
    · rintro ⟨hl, h⟩
      have : dictEqual rc a b = .ok true := by
        unfold dictEqual
        rw [if_neg (by simpa using hl)]
        exact (dictEqual_go_true rc b a).2 h
      simp [this]
  · intro k av rest ha hl
    subst ha
    have hl2 : rest.length + 1 = b.length := by simpa using hl
    refine ⟨?_, ?_, ?_⟩
    · intro hk
      rw [key]
      simp [dictEqual, hl2, dictEqual.go, hk]
    · intro bv hk hr
      rw [key]
      simp [dictEqual, hl2, dictEqual.go, hk, hr]
    · intro bv e hk hr
      rw [key]
      simp [dictEqual, hl2, dictEqual.go, hk, hr]
  · intro hid hnd
    have : dictEqual rc a a = .ok true := by
      unfold dictEqual
      rw [if_neg (by simp)]
      rw [dictEqual_go_true]
      intro p hp
      refine ⟨p.2, lookup_of_mem a hnd p.1 p.2 hp, ?_⟩
      simp [rc, rcb, hid]
    simp [richcompare, this]

/-! ### `__reduce__` and `__replace__` -/

/-- `__reduce__` returns `(type(ns), (), ns.__dict__)`, and rebuilding from it with what `copy` and
`pickle` do (call the class with no arguments, update `__dict__` from the state) gives a namespace
with the same entries in the same order, for every class and every dict with distinct keys, and
non-`str` keys included. -/
def NsReduce : Prop :=
  ∀ (V : Type) (cls : Option Cls) (d : Dict V), Dict.NodupKeys d →
    (reduce cls d).cls = cls ∧ (reduce cls d).args = [] ∧ (reduce cls d).state = d ∧
    rebuild (reduce cls d) = .ok d

theorem nsReduce_proven : NsReduce := by
  intro V cls d hd
  refine ⟨rfl, rfl, rfl, ?_⟩
  simp [rebuild, reduce, construct, new, init, validateKw, update_nil_left d hd]

/-- `__replace__` of a namespace whose class has constructor outcome `ctor` and dict `selfd`, with
`npos` positional arguments and keyword dict `kwargs`:
(a) any positional argument is a `TypeError`;
(b) a constructor that raises raises the same exception, and one that returns a non-namespace is a
`TypeError` naming the class of `self` and the type returned;
(c) otherwise the new dict reads, for every key, the keyword value, else the value in `self`, else
the value the constructor left (so a subclass's defaults survive only where `self` lacks the key);
(d) for a class whose constructor leaves the dict empty and no keywords, the copy has `self`'s
entries in `self`'s order (distinct keys). -/
def NsReplace : Prop :=
  ∀ (V : Type) (cls : Option Cls) (selfd : Dict V) (npos : Nat) (ctor : Ctor V) (kwargs : Option (Dict V)),
    (npos ≠ 0 →
      replace cls selfd npos ctor kwargs =
        .error (.typeError "__replace__() takes no positional arguments")) ∧
    (npos = 0 → ∀ e, ctor = .raises e → replace cls selfd npos ctor kwargs = .error e) ∧
    (npos = 0 → ∀ tn, ctor = .nonNs tn →
      replace cls selfd npos ctor kwargs =
        .error (.typeError s!"expect types.SimpleNamespace type, but {(cls.map (·.qual)).getD "types.SimpleNamespace"}() returned '{tn}' object")) ∧
    (npos = 0 → ∀ rd, ctor = .ns rd → ∃ d, replace cls selfd npos ctor kwargs = .ok d ∧
      ∀ k, lookup d k =
        (match kwargs with
          | none => none
          | some kw => lookupLast kw k).or ((lookupLast selfd k).or (lookup rd k))) ∧
    (Dict.NodupKeys selfd → replace cls selfd 0 (.ns []) none = .ok selfd)

theorem nsReplace_proven : NsReplace := by
  intro V cls selfd npos ctor kwargs
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro h
    simp [replace, h]
  · intro h e he
    subst h; subst he
    simp [replace]
  · intro h tn ht
    subst h; subst ht
    simp [replace]
  · intro h rd hr
    subst h; subst hr
    cases kwargs with
    | none =>
      refine ⟨update rd selfd, by simp [replace], ?_⟩
      intro k
      rw [lookup_update]
      simp
    | some kw =>
      refine ⟨update (update rd selfd) kw, by simp [replace], ?_⟩
      intro k
      rw [lookup_update, lookup_update]
  · intro hd
    simp [replace, update_nil_left selfd hd]

end PyLean.CoreLibs.Namespace
