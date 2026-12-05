import PyLean.CoreLibs.Namespace.Model

/-! Properties of `types.SimpleNamespace` (Objects/namespaceobject.c, CPython 3.15.2). -/

namespace PyLean.CoreLibs.Namespace

open PyLean

/-! ## Dict lemmas -/

theorem dictSet_of_not_mem (k : Key) (v : Val) :
    ∀ acc : Dict, k ∉ acc.map Prod.fst → dictSet acc k v = acc ++ [(k, v)]
  | [], _ => rfl
  | (k', v') :: rest, h => by
    simp only [List.map_cons, List.mem_cons, not_or] at h
    simp only [dictSet, List.cons_append]
    rw [if_neg (fun e => h.1 e.symm), dictSet_of_not_mem k v rest h.2]

theorem foldl_dictSet_fresh :
    ∀ (d acc : Dict), (d.map Prod.fst).Nodup → (∀ k ∈ d.map Prod.fst, k ∉ acc.map Prod.fst) →
      d.foldl (fun acc kv => dictSet acc kv.1 kv.2) acc = acc ++ d
  | [], acc, _, _ => by simp
  | (k, v) :: rest, acc, hnd, hfresh => by
    simp only [List.map_cons, List.nodup_cons] at hnd
    simp only [List.foldl_cons]
    have hk : k ∉ acc.map Prod.fst := hfresh k (by simp)
    rw [dictSet_of_not_mem k v acc hk, foldl_dictSet_fresh rest (acc ++ [(k, v)]) hnd.2]
    · simp
    · intro k' hk' hin
      simp only [List.map_append, List.map_cons, List.map_nil, List.mem_append, List.mem_cons,
        List.not_mem_nil, or_false] at hin
      rcases hin with hin | hin
      · exact hfresh k' (by simp [hk']) hin
      · exact hnd.1 (hin ▸ hk')

/-- Copying a dict with distinct keys into an empty dict gives the same entries in the same order. -/
theorem dictUpdate_nil (d : Dict) (hwf : Dict.WF d) : dictUpdate [] d = d := by
  unfold dictUpdate
  simpa using foldl_dictSet_fresh d [] hwf (by simp)

theorem dictLookup_of_mem :
    ∀ (d : Dict), Dict.WF d → ∀ k v, (k, v) ∈ d → dictLookup d k = some v
  | [], _, _, _, h => by simp at h
  | (k', v') :: rest, hwf, k, v, hmem => by
    simp only [Dict.WF, List.map_cons, List.nodup_cons] at hwf
    simp only [List.mem_cons, Prod.mk.injEq] at hmem
    simp only [dictLookup]
    rcases hmem with ⟨rfl, rfl⟩ | hmem
    · simp
    · have hne : k' ≠ k := by
        intro e; subst e; exact hwf.1 (List.mem_map.2 ⟨(k', v), hmem, rfl⟩)
      rw [if_neg hne]; exact dictLookup_of_mem rest hwf.2 k v hmem

/-! ## namespace_init / namespace_new: a dict argument and the iterable of its items agree -/

/-- The items of a dict, as a generator of 2-tuples (`d.items()`). -/
def pairsOf (d : Dict) : List IterItem := d.map fun kv => .pair kv.1 kv.2

theorem mergeFromSeq2_pairs (self : Nat) :
    ∀ (d acc : Dict) (i : Nat) (h : Heap),
      mergeFromSeq2 self (pairsOf d) i acc h = .ok (d.foldl (fun acc kv => dictSet acc kv.1 kv.2) acc, h)
  | [], _, _, _ => rfl
  | (k, v) :: rest, acc, i, h => by
    simp only [pairsOf, List.map_cons, mergeFromSeq2, List.foldl_cons]
    exact mergeFromSeq2_pairs self rest _ _ h

/-- `SimpleNamespace(d, **kw)` behaves like `SimpleNamespace(iter(d.items()), **kw)` (the exact-dict
fast path at line 56 agrees with the `dict(arg)` path at line 60), and, when `kw` is absent,
like `SimpleNamespace(**d)`, both on any existing namespace (`__init__` called again merges).
A dict argument with a non-`str` key raises `TypeError("keywords must be strings")` on both paths.
Hypothesis: `d` has distinct keys (dict type invariant). -/
def InitArgForms : Prop :=
  ∀ (h : Heap) (self : Nat) (d : Dict) (kw : Option Dict), Dict.WF d →
    namespaceInit h self [.dict d] kw = namespaceInit h self [.iter (pairsOf d)] kw ∧
    (self < h.length → hasOnlyStringKeys d = true →
      namespaceInit h self [.dict d] none = namespaceInit h self [] (some d)) ∧
    (self < h.length → hasOnlyStringKeys d = false →
      namespaceInit h self [.dict d] kw = .error (.typeError "keywords must be strings"))

theorem initArgForms_proven : InitArgForms := by
  intro h self d kw hwf
  refine ⟨?_, ?_, ?_⟩
  · simp only [namespaceInit, dictOfArg, mergeFromSeq2_pairs]
    have : d.foldl (fun acc kv => dictSet acc kv.1 kv.2) [] = d := dictUpdate_nil d hwf
    rw [this]
  · intro hlt hs
    have ⟨o, ho⟩ : ∃ o, h[self]? = some o := ⟨h[self], List.getElem?_eq_getElem hlt⟩
    simp [namespaceInit, initKwds, hs, ho]
  · intro hlt hs
    have ⟨o, ho⟩ : ∃ o, h[self]? = some o := ⟨h[self], List.getElem?_eq_getElem hlt⟩
    simp [namespaceInit, hs, ho]

/-! ## namespace_reduce + namespace_new: `copy.copy` round trip -/

theorem setDict_last (h : Heap) (x : NsObj) (d : Dict) :
    setDict (h ++ [x]) h.length d = h ++ [{ x with dict := d }] := by
  apply List.ext_getElem?
  intro n
  simp only [setDict, List.getElem?_modify]
  rcases Nat.lt_trichotomy n h.length with hn | hn | hn
  · rw [List.getElem?_append_left hn, List.getElem?_append_left hn]
    simp [show h.length ≠ n by omega]
  · subst hn; simp
  · rw [List.getElem?_append_right (by omega), List.getElem?_append_right (by omega)]
    simp [show h.length ≠ n by omega, show n - h.length ≠ 0 by omega]

/-- `copy.copy(ns)` goes through `__reduce__` (`(type(ns), (), ns.__dict__)`, the namespace's own
dict) and `_reconstruct`, and yields a fresh namespace of the same type with the same entries in
the same order, leaving every existing object unchanged. Hypotheses: the dict has distinct keys
(type invariant); the type's constructor is the default `namespace_new`/`namespace_init` (a
subclass `__init__` that sets attributes changes what `cls()` returns). -/
def CopyRoundTrip : Prop :=
  ∀ (h : Heap) (i : Nat) (o : NsObj), h[i]? = some o → Dict.WF o.dict → o.ty.ctor = .default →
    namespaceReduce h i = .ok { cls := o.ty, args := [], stateOf := i } ∧
    copyNs h i = .ok (h ++ [o], h.length)

theorem copyRoundTrip_proven : CopyRoundTrip := by
  intro h i o ho hwf hc
  have hlt : i < h.length := by
    rcases Nat.lt_or_ge i h.length with hl | hl
    · exact hl
    · rw [List.getElem?_eq_none hl] at ho; cases ho
  refine ⟨by simp [namespaceReduce, ho], ?_⟩
  simp only [copyNs, namespaceReduce, ho, reconstruct, callType, hc, construct, namespaceNew,
    namespaceInit, List.getElem?_append_right (Nat.le_refl _), Nat.sub_self,
    List.getElem?_cons_zero, initKwds, List.getElem?_append_left hlt, setDict_last]
  simp [dictUpdate_nil _ hwf, List.getElem?_append_left hlt, ho]

/-! ## namespace_richcompare -/

def CmpResult.neg : CmpResult → CmpResult
  | .bool b => .bool (!b)
  | .notImplemented => .notImplemented

/-- The comparison slot (Objects/namespaceobject.c:195-207, changed in 3.15):
* ordering operators return `NotImplemented` for every pair of operands;
* `==`/`!=` with a non-namespace return `NotImplemented`;
* `!=` is exactly the negation of `==`, with the same exceptions;
* `ns == ns` is `True` (and `ns != ns` is `False`) for every namespace, whatever its values'
  `__eq__` does, even raising, because `PyObject_RichCompareBool` checks identity first.
Quantified over all oracles `env`, heaps, and fuel ≥ 1. Hypothesis: dict keys distinct. -/
def RichcompareProps : Prop :=
  ∀ (env : Env) (fuel : Nat) (h : Heap),
    (∀ i rhs op, op ≠ .eq → op ≠ .ne → nsCompare env fuel h i rhs op = .ok .notImplemented) ∧
    (∀ i op, nsCompare env fuel h i .other op = .ok .notImplemented) ∧
    (∀ i j, nsCompare env fuel h i (.ns j) .ne = (nsCompare env fuel h i (.ns j) .eq).map CmpResult.neg) ∧
    (∀ i o, h[i]? = some o → Dict.WF o.dict →
      nsCompare env fuel h i (.ns i) .eq = .ok (.bool true) ∧
      nsCompare env fuel h i (.ns i) .ne = .ok (.bool false))

theorem dictEqLoop_self (veq : Val → Val → Py Bool) (hrefl : ∀ v, veq v v = .ok true)
    (d : Dict) (hwf : Dict.WF d) : ∀ l : Dict, (∀ kv ∈ l, kv ∈ d) → dictEqLoop veq d l = .ok true
  | [], _ => rfl
  | (k, v) :: rest, hsub => by
    simp only [dictEqLoop]
    rw [dictLookup_of_mem d hwf k v (hsub _ (by simp))]
    simp only [hrefl]
    exact dictEqLoop_self veq hrefl d hwf rest (fun kv hkv => hsub kv (by simp [hkv]))

theorem richcompareProps_proven : RichcompareProps := by
  intro env fuel h
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i rhs op h1 h2
    simp [nsCompare, namespaceRichcompare, h1, h2]
  · intro i op
    simp only [nsCompare, namespaceRichcompare]
    split <;> rfl
  · intro i j
    simp only [nsCompare, namespaceRichcompare, dictRichCompare]
    cases h[i]? <;> cases h[j]? <;> simp only [] <;> try rfl
    rename_i a b
    cases dictEqual _ a.dict b.dict with
    | error e => rfl
    | ok c => cases c <;> rfl
  · intro i o ho hwf
    have hrefl : ∀ v, valEqBool env (nsEqFuel env h fuel) v v = .ok true := by
      intro v; simp [valEqBool]
    have hloop := dictEqLoop_self _ hrefl o.dict hwf o.dict (fun _ h => h)
    simp [nsCompare, namespaceRichcompare, dictRichCompare, dictEqual, ho, hloop]

/-! ## namespace_replace -/

/-- `ns.__replace__(**kw)` equals `copy.copy(ns)` followed by `__init__(**kw)` on the copy (twin:
two routes to "copy with changes"), for a namespace type whose constructor is the default one;
`kw` holds only `str` keys, as every Python-level call does. Positional arguments are refused
before the type is called. A constructor that returns a non-namespace is refused with the
`TypeError` of lines 238-244. -/
def ReplaceProps : Prop :=
  ∀ (h : Heap) (i : Nat) (o : NsObj), h[i]? = some o →
    (o.ty.ctor = .default → ∀ kw, hasOnlyStringKeys kw = true →
      namespaceReplace h i 0 (some kw) =
        (match copyNs h i with
         | .ok (h', y) => (namespaceInit h' y [] (some kw)).map (·, y)
         | .error e => .error e)) ∧
    (∀ n kw, n ≠ 0 →
      namespaceReplace h i n kw = .error (.typeError "__replace__() takes no positional arguments")) ∧
    (∀ tn, o.ty.ctor = .returnsOther tn → ∀ kw,
      namespaceReplace h i 0 kw = .error (.typeError
        s!"expect types.SimpleNamespace type, but {o.ty.fqName}() returned '{tn}' object"))

theorem replaceProps_proven : ReplaceProps := by
  intro h i o ho
  have hlt : i < h.length := by
    rcases Nat.lt_or_ge i h.length with hl | hl
    · exact hl
    · rw [List.getElem?_eq_none hl] at ho; cases ho
  refine ⟨?_, ?_, ?_⟩
  · intro hc kw hs
    simp only [namespaceReplace, copyNs, namespaceReduce, reconstruct, ho, callType, hc, construct,
      namespaceNew, namespaceInit, List.getElem?_append_right (Nat.le_refl _), Nat.sub_self,
      List.getElem?_cons_zero, initKwds, List.getElem?_append_left hlt, setDict_last]
    simp [List.getElem?_append_left hlt, ho, hs, setDict_last, Except.map, List.getElem?_append_right]
  · intro n kw hn
    simp [namespaceReplace, hn]
  · intro tn hc kw
    simp [namespaceReplace, ho, callType, hc]

/-! ## _PyNamespace_New -/

/-- `_PyNamespace_New(kwds)` (the C-API constructor behind `sys.implementation` and
`time.get_clock_info`) agrees with `SimpleNamespace(**kwds)` when every key is a `str`, and with
`SimpleNamespace()` for `NULL`; unlike the type call it does not validate keys, so a non-`str` key
is accepted where `SimpleNamespace(**kwds)` raises (a twin difference, not reachable from Python). -/
def PyNamespaceNewTwin : Prop :=
  ∀ (h : Heap) (kw : Dict),
    pyNamespaceNew h none = construct h exactType [] none ∧
    (hasOnlyStringKeys kw = true → pyNamespaceNew h (some kw) = construct h exactType [] (some kw)) ∧
    (hasOnlyStringKeys kw = false →
      pyNamespaceNew h (some kw) = .ok (h ++ [{ ty := exactType, dict := dictUpdate [] kw }], h.length) ∧
      construct h exactType [] (some kw) = .error (.typeError "keywords must be strings"))

theorem pyNamespaceNewTwin_proven : PyNamespaceNewTwin := by
  intro h kw
  refine ⟨?_, ?_, ?_⟩
  · simp [pyNamespaceNew, construct, namespaceNew, namespaceInit, initKwds]
  · intro hs
    simp [pyNamespaceNew, construct, namespaceNew, namespaceInit, initKwds, hs, setDict_last]
  · intro hs
    simp [pyNamespaceNew, construct, namespaceNew, namespaceInit, initKwds, hs, setDict_last]

/-! ## namespace_repr -/

/-- Re-entrancy guard (lines 104-107): a namespace whose only visible entry refers to itself
renders as `name(k=name(...))` with no further recursion, for any key `k ≠ ""`, any type, and any
oracle; entries with non-`str` or empty keys (lines 125) are skipped. Fuel ≥ 2. -/
def ReprSelfCycle : Prop :=
  ∀ (env : Env) (fuel : Nat) (h : Heap) (i : Nat) (o : NsObj) (k : String) (hidden : Dict),
    h[i]? = some o → k ≠ "" →
    (∀ kv ∈ hidden, kv.1 = .str "" ∨ ∃ n, kv.1 = .int n) →
    o.dict = hidden ++ [(.str k, .ns i)] →
    let name := if o.ty.exact then "namespace" else o.ty.tpName
    nsRepr env (fuel + 2) [] h i = .ok (name ++ "(" ++ k ++ "=" ++ name ++ "(...)" ++ ")", h)

theorem reprLoop_hidden (vr : Heap → Val → Py (String × Heap)) (self : Nat) (h : Heap)
    (pairs : List String) (rest : List Key) :
    ∀ hidden : Dict, (∀ kv ∈ hidden, kv.1 = .str "" ∨ ∃ n, kv.1 = .int n) →
      reprLoop vr self (hidden.map Prod.fst ++ rest) pairs h = reprLoop vr self rest pairs h
  | [], _ => rfl
  | (k, v) :: more, hh => by
    have ih := reprLoop_hidden vr self h pairs rest more (fun kv hkv => hh kv (by simp [hkv]))
    rcases hh (k, v) (by simp) with e | ⟨n, e⟩
    · simp only at e; subst e
      simp [reprLoop, ih]
    · simp only at e; subst e
      simp [reprLoop, ih]

theorem reprSelfCycle_proven : ReprSelfCycle := by
  intro env fuel h i o k hidden ho hk hh hd
  have hlen : k.length > 0 := by
    rcases Nat.eq_zero_or_pos k.length with e | e
    · exact absurd (String.length_eq_zero_iff.1 e) hk
    · exact e
  have hlook : dictLookup o.dict (.str k) = some (.ns i) := by
    rw [hd]
    clear hd
    induction hidden with
    | nil => simp [dictLookup]
    | cons kv more ih =>
      rcases hh kv (by simp) with e | ⟨n, e⟩
      · have : kv.1 ≠ .str k := by rw [e]; intro e'; cases e'; exact hk rfl
        simp only [List.cons_append, dictLookup]
        rw [if_neg this]; exact ih (fun kv hkv => hh kv (by simp [hkv]))
      · have : kv.1 ≠ .str k := by rw [e]; intro e'; cases e'
        simp only [List.cons_append, dictLookup]
        rw [if_neg this]; exact ih (fun kv hkv => hh kv (by simp [hkv]))
  show nsRepr env ((fuel + 1) + 1) [] h i = _
  simp only [nsRepr, ho, List.not_mem_nil, if_false]
  rw [show List.map Prod.fst o.dict = hidden.map Prod.fst ++ [Key.str k] by rw [hd]; simp,
    reprLoop_hidden _ _ _ _ _ hidden hh]
  simp [reprLoop, hlen, ho, hlook, String.append_assoc]

end PyLean.CoreLibs.Namespace
