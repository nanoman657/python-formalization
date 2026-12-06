import PyLean.CoreLibs.Namespace.Model

/-! Lemmas about the dict operations of the namespace model. -/

namespace PyLean.CoreLibs.Namespace

open PyLean

variable {V : Type}

/-- The last entry for `k` in `s` (the one a sequence of `setItem`s leaves). -/
def lookupLast (s : Dict V) (k : Key) : Option V := lookup s.reverse k

@[simp] theorem update_nil_right (d : Dict V) : update d [] = d := rfl

@[simp] theorem hasOnlyStrKeys_nil : hasOnlyStrKeys ([] : Dict V) = true := rfl

theorem lookup_append (a b : Dict V) (k : Key) :
    lookup (a ++ b) k = (lookup a k).or (lookup b k) := by
  induction a with
  | nil => simp [lookup]
  | cons p a ih =>
    obtain ⟨k', v⟩ := p
    by_cases h : k' = k <;> simp [lookup, h, ih]

theorem lookup_setItem (d : Dict V) (k : Key) (v : V) (k' : Key) :
    lookup (setItem d k v) k' = if k = k' then some v else lookup d k' := by
  induction d with
  | nil => simp [setItem, lookup]
  | cons p d ih =>
    obtain ⟨a, b⟩ := p
    by_cases h : a = k
    · subst h
      by_cases h2 : a = k' <;> simp [setItem, lookup, h2]
    · have hk : ¬ k = a := fun e => h e.symm
      by_cases h2 : a = k'
      · subst h2
        simp [setItem, lookup, h, hk]
      · simp [setItem, lookup, h, h2, ih]

theorem lookup_update (d s : Dict V) (k : Key) :
    lookup (update d s) k = (lookupLast s k).or (lookup d k) := by
  induction s generalizing d with
  | nil => simp [update, lookupLast, lookup]
  | cons p s ih =>
    have h1 : update d (p :: s) = update (setItem d p.1 p.2) s := rfl
    rw [h1, ih, lookup_setItem]
    unfold lookupLast
    rw [List.reverse_cons, lookup_append]
    by_cases h : p.1 = k <;> simp [lookup, h]

theorem lookup_delItem (d : Dict V) (k k' : Key) :
    lookup (delItem d k) k' = if k = k' then none else lookup d k' := by
  induction d with
  | nil => simp [delItem, lookup]
  | cons p d ih =>
    obtain ⟨a, b⟩ := p
    by_cases h : a = k
    · subst h
      by_cases h2 : a = k'
      · subst h2; simp [delItem, lookup, ih]
      · simp [delItem, lookup, h2, ih]
    · have hk : ¬ k = a := fun e => h e.symm
      by_cases h2 : a = k'
      · subst h2
        simp [delItem, lookup, h, hk]
      · simp [delItem, lookup, h, h2, ih]

theorem setItem_append_of_notMem (d : Dict V) (k : Key) (v : V) (h : k ∉ d.map Prod.fst) :
    setItem d k v = d ++ [(k, v)] := by
  induction d with
  | nil => simp [setItem]
  | cons p d ih =>
    obtain ⟨a, b⟩ := p
    simp only [List.map_cons, List.mem_cons, not_or] at h
    have hne : a ≠ k := fun e => h.1 e.symm
    simp [setItem, hne, ih h.2]

/-- Entries of a dict with distinct keys are found by their own key. -/
theorem lookup_of_mem (d : Dict V) (hd : Dict.NodupKeys d) (k : Key) (v : V) (h : (k, v) ∈ d) :
    lookup d k = some v := by
  induction d with
  | nil => simp at h
  | cons p d ih =>
    obtain ⟨a, b⟩ := p
    unfold Dict.NodupKeys at hd
    rw [List.map_cons, List.nodup_cons] at hd
    by_cases hk : a = k
    · subst hk
      simp only [List.mem_cons, Prod.mk.injEq] at h
      rcases h with ⟨_, rfl⟩ | h
      · simp [lookup]
      · exact absurd (List.mem_map.mpr ⟨_, h, rfl⟩) hd.1
    · simp only [List.mem_cons, Prod.mk.injEq] at h
      rcases h with ⟨h1, _⟩ | h
      · exact absurd h1.symm hk
      · simp [lookup, hk, ih hd.2 h]

/-- Appending fresh keys one by one: `update d s = d ++ s` when `d ++ s` has distinct keys. -/
theorem update_eq_append (s : Dict V) :
    ∀ d : Dict V, Dict.NodupKeys (d ++ s) → update d s = d ++ s := by
  induction s with
  | nil => intro d _; simp [update]
  | cons p s ih =>
    intro d hd
    have h1 : update d (p :: s) = update (setItem d p.1 p.2) s := rfl
    have hnm : p.1 ∉ d.map Prod.fst := by
      unfold Dict.NodupKeys at hd
      rw [List.map_append, List.nodup_append] at hd
      intro hm
      have := hd.2.2 p.1 hm p.1 (by simp) rfl
      exact this
    rw [h1, setItem_append_of_notMem d p.1 p.2 hnm]
    obtain ⟨a, b⟩ := p
    have : Dict.NodupKeys ((d ++ [(a, b)]) ++ s) := by
      unfold Dict.NodupKeys at *
      simpa using hd
    rw [ih _ this]
    simp

theorem update_nil_left (s : Dict V) (h : Dict.NodupKeys s) : update [] s = s := by
  simpa using update_eq_append s [] (by simpa using h)

end PyLean.CoreLibs.Namespace
