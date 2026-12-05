import PyLean.CoreLibs.Namespace.PropsInit

/-! Properties of `namespace_richcompare`, `namespace_reduce` and `namespace_replace`. -/

namespace PyLean.CoreLibs.Namespace

open PyLean

/-! ### `namespace_richcompare` -/

theorem find?_of_mem_nodup' {V : Type} (d : Dict V) (hd : Dict.Nodup d) (p : Key × V) (hp : p ∈ d) :
    Dict.find? d p.1 = some p.2 := by
  induction d with
  | nil => simp at hp
  | cons q r ih =>
    obtain ⟨a, b⟩ := q
    obtain ⟨k, v⟩ := p
    simp only [Dict.keys, List.map_cons, Dict.Nodup, List.nodup_cons] at hd
    simp only [List.mem_cons, Prod.mk.injEq] at hp
    rcases hp with ⟨rfl, rfl⟩ | hp
    · simp [Dict.find?]
    · have hne : a ≠ k := fun e => hd.1 (e ▸ List.mem_map_of_mem hp)
      simp only [Dict.find?, hne, ite_false]
      exact ih hd.2 hp

/-- Comparing a dict's own items against the dict: every pair of a suffix is found and identical. -/
theorem dictEqGo_refl {V : Type} (env : EqEnv V) (hid : ∀ x, env.ident x x = true)
    (a : Dict V) (ha : Dict.Nodup a) :
    ∀ l : Dict V, (∀ p ∈ l, p ∈ a) → dictEqGo env a l = .ok true := by
  intro l
  induction l with
  | nil => intro _; rfl
  | cons p l ih =>
    intro h
    obtain ⟨k, v⟩ := p
    have hf := find?_of_mem_nodup' a ha (k, v) (h _ (List.mem_cons_self ..))
    simp only [dictEqGo, hf, hid, ite_true]
    exact ih fun q hq => h q (List.mem_cons_of_mem _ hq)

/-- `namespace_richcompare` (the 3.15.2 body):
(1) only `==` and `!=` between two `SimpleNamespace` instances compare dicts; every other
operator (`<`, `<=`, `>`, `>=`) or operand is `NotImplemented`, with no value comparison run and
no exception possible;
(2) for `==`/`!=` of two instances the result is a `bool` or an exception raised by a value's
`__eq__`, never `NotImplemented`, and `!=` is `==` with the answer negated and the same exceptions;
(3) `ns == ns` is `True` and `ns != ns` is `False` for every value type and every `__eq__`,
because `PyObject_RichCompareBool` compares by identity first (so values that are not equal to
themselves, such as `nan`, or whose `__eq__` raises, do not matter). -/
def CmpSpec : Prop :=
  ∀ (V : Type) (env : EqEnv V) (a b : Dict V),
    (∀ (op : CmpOp) (x y : Option (Dict V)), ¬ (op = .eq ∨ op = .ne) →
      namespaceRichcompare env op x y = .ok .notImplemented)
    ∧ (∀ op : CmpOp, namespaceRichcompare env op none (some b) = .ok .notImplemented ∧
        namespaceRichcompare env op (some a) none = .ok .notImplemented)
    ∧ (∀ e : PyExc, namespaceRichcompare env .eq (some a) (some b) = .error e →
        namespaceRichcompare env .ne (some a) (some b) = .error e)
    ∧ (∀ x : Bool, namespaceRichcompare env .eq (some a) (some b) = .ok (.bool x) →
        namespaceRichcompare env .ne (some a) (some b) = .ok (.bool (!x)))
    ∧ (∀ x : CmpRes, namespaceRichcompare env .eq (some a) (some b) = .ok x → x ≠ .notImplemented)
    ∧ ((∀ x, env.ident x x = true) → Dict.Nodup a →
        namespaceRichcompare env .eq (some a) (some a) = .ok (.bool true) ∧
        namespaceRichcompare env .ne (some a) (some a) = .ok (.bool false))

theorem cmpSpec_proven : CmpSpec := by
  intro V env a b
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro op x y h
    simp [namespaceRichcompare, h]
  · intro op
    cases op <;> simp [namespaceRichcompare]
  · intro e h
    simp only [namespaceRichcompare, true_or, ite_true] at h ⊢
    cases hd : dictEq env a b with
    | error e' => rw [hd] at h; simpa using h
    | ok c => rw [hd] at h; simp at h
  · intro x h
    simp only [namespaceRichcompare, true_or, ite_true] at h ⊢
    cases hd : dictEq env a b with
    | error e' => rw [hd] at h; simp at h
    | ok c =>
      rw [hd] at h
      simp only [Except.ok.injEq, CmpRes.bool.injEq] at h
      simp [← h]
      cases c <;> rfl
  · intro x h
    simp only [namespaceRichcompare, true_or, ite_true] at h
    cases hd : dictEq env a b with
    | error e' => rw [hd] at h; simp at h
    | ok c => rw [hd] at h; simp at h; rw [← h]; simp
  · intro hid ha
    have hd : dictEq env a a = .ok true := by
      simp only [dictEq, ne_eq, not_true_eq_false, ite_false]
      exact dictEqGo_refl env hid a ha a (fun _ h => h)
    simp [namespaceRichcompare, hd]

/-! ### `namespace_reduce` -/

/-- `namespace_reduce` returns `(type(ns), (), ns.__dict__)`, and rebuilding from it the way
`copy.copy` (`copy._reconstruct`) and `pickle` (`load_build`) do — `type()` then
`__dict__[k] = v` for each state item — gives a namespace whose dict has the same items in the same
order, whatever the keys and values (including non-`str` keys and an unprintable value). -/
def ReduceRoundTrip : Prop :=
  ∀ (T V : Type) (ty : T) (name : String) (d : Dict V), Dict.Nodup d →
    (namespaceReduce ty d).callable = ty ∧ (namespaceReduce ty d).args = [] ∧
    reconstruct name (namespaceReduce ty d) = d

theorem reduceRoundTrip_proven : ReduceRoundTrip := by
  intro T V ty name d hd
  refine ⟨rfl, rfl, ?_⟩
  simp only [reconstruct, namespaceReduce, namespaceInit, List.length_nil, namespaceNew]
  simpa using Dict.update_nil_of_nodup d hd

/-! ### `namespace_replace` -/

/-- `ns.__replace__(**changes)` (3.13+):
(1) a positional argument raises `TypeError("__replace__() takes no positional arguments")` before
`type(self)()` is called, whatever that would give;
(2) otherwise an exception from `type(self)()` propagates, and a result that is not a
`SimpleNamespace` raises the `expect ... returned ...` `TypeError`;
(3) otherwise the result's dict, starting from what `type(self)()` built (a subclass `__init__` can
add defaults), takes the items of `self.__dict__` and then of `changes`: each name maps to the
change if given, else to the old value, else to the constructor's default, no key of the
constructor's dict moves, and a dict with unique keys stays so;
(4) with an empty constructor dict and no changes the result is `self.__dict__` itself: same items,
same order. -/
def ReplaceSpec : Prop :=
  ∀ (V : Type) (selfTy : String) (sd : Dict V) (ctor : CtorOut V) (kw : Option (Dict V)),
    Dict.Nodup sd → nodupOpt kw →
    (∀ (n : Nat), n ≠ 0 →
      namespaceReplace selfTy sd n ctor kw = .error (.typeError "__replace__() takes no positional arguments"))
    ∧ (∀ e, namespaceReplace selfTy sd 0 (.err e) kw = .error e)
    ∧ (∀ resTy, namespaceReplace selfTy sd 0 (.notNamespace resTy) kw =
        .error (.typeError s!"expect types.SimpleNamespace type, but {selfTy}() returned '{resTy}' object"))
    ∧ (∀ r : Dict V, Dict.Nodup r →
        ∃ out, namespaceReplace selfTy sd 0 (.ns r) kw = .ok out ∧ Dict.Nodup out ∧
          (Dict.keys r <+: Dict.keys out) ∧
          ∀ k, Dict.find? out k = (lookupOpt kw k).or ((Dict.find? sd k).or (Dict.find? r k)))
    ∧ namespaceReplace selfTy sd 0 (.ns []) none = .ok sd

theorem replaceSpec_proven : ReplaceSpec := by
  intro V selfTy sd ctor kw hsd hkw
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro n hn; simp [namespaceReplace, hn]
  · intro e; simp [namespaceReplace]
  · intro resTy; simp [namespaceReplace]
  · intro r hr
    have h1 := Dict.nodup_update r sd hr
    cases kw with
    | none =>
      refine ⟨Dict.update r sd, by simp [namespaceReplace], h1, Dict.keys_prefix_update r sd, ?_⟩
      intro k
      simp [lookupOpt, Dict.find?_update r sd hsd k]
    | some k =>
      simp only [nodupOpt] at hkw
      refine ⟨Dict.update (Dict.update r sd) k, by simp [namespaceReplace],
        Dict.nodup_update _ k h1,
        List.IsPrefix.trans (Dict.keys_prefix_update r sd) (Dict.keys_prefix_update _ k), ?_⟩
      intro k'
      simp only [lookupOpt, Option.bind_some]
      rw [Dict.find?_update _ k hkw, Dict.find?_update r sd hsd]
  · simp [namespaceReplace]
    exact Dict.update_nil_of_nodup sd hsd

end PyLean.CoreLibs.Namespace
