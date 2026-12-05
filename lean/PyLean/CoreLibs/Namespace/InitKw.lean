import PyLean.CoreLibs.Namespace.Props

/-! `namespace_init`: positional mapping and keyword arguments combine as `dict(d, **kw)` does. -/

namespace PyLean.CoreLibs.Namespace

open PyLean

def keysOf (d : Dict) : List Key := d.map Prod.fst

theorem dictSet_idem (k : Key) (v v' : Val) :
    ∀ a : Dict, dictSet (dictSet a k v') k v = dictSet a k v
  | [] => by simp [dictSet]
  | (k0, v0) :: r => by
    by_cases e : k0 = k
    · simp [dictSet, e]
    · simp [dictSet, e, dictSet_idem k v v' r]

theorem mem_keys_dictSet (k : Key) (v : Val) :
    ∀ (a : Dict) (x : Key), x ∈ keysOf (dictSet a k v) ↔ x ∈ keysOf a ∨ x = k
  | [], x => by simp [dictSet, keysOf]
  | (k0, v0) :: r, x => by
    have ih := mem_keys_dictSet k v r x
    by_cases e : k0 = k
    · subst e
      simp only [dictSet, if_true, keysOf, List.map_cons, List.mem_cons]
      constructor
      · intro h; exact Or.inl h
      · rintro (h | h)
        · exact h
        · exact Or.inl h
    · simp only [dictSet, e, if_false, keysOf, List.map_cons, List.mem_cons] at ih ⊢
      rw [ih, or_assoc]

theorem nodup_keys_dictSet (k : Key) (v : Val) :
    ∀ a : Dict, (keysOf a).Nodup → (keysOf (dictSet a k v)).Nodup
  | [], _ => by simp [dictSet, keysOf]
  | (k0, v0) :: r, hnd => by
    simp only [keysOf, List.map_cons, List.nodup_cons] at hnd
    by_cases e : k0 = k
    · simpa [dictSet, e, keysOf] using hnd
    · simp only [dictSet, e, if_false, keysOf, List.map_cons, List.nodup_cons]
      refine ⟨?_, nodup_keys_dictSet k v r hnd.2⟩
      intro hm
      have := (mem_keys_dictSet k v r k0).1 hm
      rcases this with h | h
      · exact hnd.1 h
      · exact e h

theorem dictSet_comm_present (k1 k2 : Key) (v1 v2 : Val) (hne : k1 ≠ k2) :
    ∀ a : Dict, k1 ∈ keysOf a →
      dictSet (dictSet a k1 v1) k2 v2 = dictSet (dictSet a k2 v2) k1 v1
  | [], h => by simp [keysOf] at h
  | (k0, v0) :: r, h => by
    by_cases e1 : k0 = k1
    · subst e1
      simp [dictSet, hne]
    · by_cases e2 : k0 = k2
      · subst e2
        simp [dictSet, e1]
      · have h' : k1 ∈ keysOf r := by
          simp [keysOf] at h; rcases h with h | h
          · exact absurd h.symm e1
          · simpa [keysOf] using h
        simp [dictSet, e1, e2, dictSet_comm_present k1 k2 v1 v2 hne r h']

theorem dictUpdate_cons (a : Dict) (k : Key) (v : Val) (rest : Dict) :
    dictUpdate a ((k, v) :: rest) = dictUpdate (dictSet a k v) rest := rfl

theorem dictUpdate_dictSet_present (k : Key) (v : Val) :
    ∀ (e a : Dict), k ∈ keysOf a → k ∉ keysOf e →
      dictUpdate (dictSet a k v) e = dictSet (dictUpdate a e) k v
  | [], _, _, _ => rfl
  | (k', v') :: rest, a, ha, he => by
    simp only [keysOf, List.map_cons, List.mem_cons, not_or] at he
    have hne : k ≠ k' := he.1
    rw [dictUpdate_cons, dictUpdate_cons, dictSet_comm_present k k' v v' hne a ha]
    exact dictUpdate_dictSet_present k v rest (dictSet a k' v')
      ((mem_keys_dictSet k' v' a k).2 (Or.inl ha)) (by simpa [keysOf] using he.2)

/-- Setting one more entry in the source of an update is the same as setting it afterwards. -/
theorem dictUpdate_dictSet (k : Key) (v : Val) :
    ∀ (e a : Dict), (keysOf e).Nodup → dictUpdate a (dictSet e k v) = dictSet (dictUpdate a e) k v
  | [], _, _ => rfl
  | (k', v') :: rest, a, hnd => by
    simp only [keysOf, List.map_cons, List.nodup_cons] at hnd
    by_cases e : k' = k
    · subst e
      simp only [dictSet, if_true, dictUpdate_cons]
      rw [← dictUpdate_dictSet_present k' v rest (dictSet a k' v')
        ((mem_keys_dictSet k' v' a k').2 (Or.inr rfl)) hnd.1, dictSet_idem]
    · simp only [dictSet, e, if_false, dictUpdate_cons]
      exact dictUpdate_dictSet k v rest (dictSet a k' v') hnd.2

theorem dictUpdate_assoc :
    ∀ (c a b : Dict), (keysOf b).Nodup → dictUpdate a (dictUpdate b c) = dictUpdate (dictUpdate a b) c
  | [], _, _, _ => rfl
  | (k, v) :: rest, a, b, hb => by
    rw [dictUpdate_cons, dictUpdate_cons,
      dictUpdate_assoc rest a (dictSet b k v) (nodup_keys_dictSet k v b hb),
      dictUpdate_dictSet k v b a hb]

theorem allStr_dictUpdate :
    ∀ (b a : Dict), hasOnlyStringKeys a = true → hasOnlyStringKeys b = true →
      hasOnlyStringKeys (dictUpdate a b) = true
  | [], a, ha, _ => ha
  | (k, v) :: rest, a, ha, hb => by
    rw [dictUpdate_cons]
    simp only [hasOnlyStringKeys, List.all_cons, Bool.and_eq_true] at hb
    apply allStr_dictUpdate rest _ _ hb.2
    simp only [hasOnlyStringKeys, List.all_eq_true] at ha ⊢
    intro kv hkv
    have hk : kv.1 ∈ keysOf (dictSet a k v) := List.mem_map.2 ⟨kv, hkv, rfl⟩
    rcases (mem_keys_dictSet k v a kv.1).1 hk with h | h
    · obtain ⟨kv', hkv', e⟩ := List.mem_map.1 h
      have := ha kv' hkv'
      rw [← e]; exact this
    · rw [h]; exact hb.1

theorem setDict_setDict (h : Heap) (i : Nat) (d1 d2 : Dict) :
    setDict (setDict h i d1) i d2 = setDict h i d2 := by
  apply List.ext_getElem?
  intro n
  simp only [setDict, List.getElem?_modify]
  by_cases e : i = n
  · subst e; cases h[i]? <;> simp
  · simp [e]

/-- `SimpleNamespace(d, **kw)` gives the namespace `SimpleNamespace(**dict(d, **kw))` gives: the
same entries in the same order, keyword values overriding the mapping's in place (docs: "may be
initialized in the same way as dict"). Holds for `__init__` on any existing namespace, exact or
subclass. Hypotheses: `d` has distinct keys (type invariant); `d` and `kw` have only `str` keys
(the documented requirement "All such keys must be strings"; otherwise `InitArgForms` gives the
`TypeError`). -/
def InitLikeDict : Prop :=
  ∀ (h : Heap) (self : Nat) (d kw : Dict), self < h.length → Dict.WF d →
    hasOnlyStringKeys d = true → hasOnlyStringKeys kw = true →
    namespaceInit h self [.dict d] (some kw) = namespaceInit h self [] (some (dictUpdate d kw))

theorem initLikeDict_proven : InitLikeDict := by
  intro h self d kw hlt hwf hd hkw
  have ho : h[self]? = some h[self] := List.getElem?_eq_getElem hlt
  have hs : hasOnlyStringKeys (dictUpdate d kw) = true := allStr_dictUpdate kw d hd hkw
  have hset : (setDict h self (dictUpdate h[self].dict d))[self]? =
      some { h[self] with dict := dictUpdate h[self].dict d } := by
    simp [setDict, ho]
  simp only [namespaceInit, ho, hd, hkw, hs, initKwds, hset, setDict_setDict, Bool.not_true,
    Bool.false_eq_true, if_false]
  rw [dictUpdate_assoc kw h[self].dict d hwf]

end PyLean.CoreLibs.Namespace
