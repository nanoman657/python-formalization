import PyLean.Core

/-! Ordered dicts as used by `Objects/namespaceobject.c`.

`Dict V` is an insertion-ordered association list. `Key.str` is any `str` instance (including
subclasses, as `PyUnicode_Check` accepts them); `Key.other n` is any other hashable key. Keys are
compared by `DecidableEq`: a key class whose `__eq__`/`__hash__` runs Python code is out of scope.
The type invariant "keys are unique" is `Dict.Nodup`.

`Dict` is an abbreviation for a list, so every operation is applied as a plain function
(`Dict.find? d k`), never with dot notation, which would resolve to the `List` function. -/

namespace PyLean.CoreLibs.Namespace

inductive Key where
  | str (s : String)
  | other (n : Nat)
  deriving DecidableEq, Repr, Inhabited

abbrev Dict (V : Type) := List (Key × V)

namespace Dict

variable {V : Type}

def keys (d : Dict V) : List Key := List.map (·.1) d

/-- `PyDict_GetItemRef`: the value stored under `k`. -/
def find? (d : Dict V) (k : Key) : Option V :=
  match d with
  | [] => none
  | (k', v) :: rest => if k' = k then some v else find? rest k

/-- `d[k] = v`: replace in place (the position is kept) or append. -/
def set (d : Dict V) (k : Key) (v : V) : Dict V :=
  match d with
  | [] => [(k, v)]
  | (k', v') :: rest => if k' = k then (k, v) :: rest else (k', v') :: set rest k v

/-- `PyDict_Update(d, src)` for a dict `src`: items of `src` in order. -/
def update (d src : Dict V) : Dict V := List.foldl (fun acc p => set acc p.1 p.2) d src

/-- `PyArg_ValidateKeywordArguments` accepts the dict (`_PyDict_HasOnlyStringKeys`). -/
def allStr (d : Dict V) : Bool :=
  List.all d fun p => match p.1 with | .str _ => true | .other _ => false

def Nodup (d : Dict V) : Prop := List.Nodup (keys d)

theorem find?_set (d : Dict V) (k k' : Key) (v : V) :
    find? (set d k v) k' = if k' = k then some v else find? d k' := by
  induction d with
  | nil => simp only [set, find?]; by_cases h : k = k' <;> by_cases h' : k' = k <;> simp_all
  | cons p rest ih =>
    obtain ⟨a, b⟩ := p
    simp only [set, find?]
    by_cases h : a = k
    · subst h
      by_cases h' : k' = a
      · simp [find?, h']
      · have h'' : ¬ a = k' := fun e => h' e.symm
        simp [find?, h', h'']
    · simp only [h, ite_false, find?]
      by_cases h' : a = k'
      · subst h'; simp [h]
      · have h'' : ¬ k' = a := fun e => h' e.symm
        simp [h', ih]

theorem mem_keys_set (d : Dict V) (k k' : Key) (v : V) :
    k' ∈ keys (set d k v) ↔ k' = k ∨ k' ∈ keys d := by
  induction d with
  | nil => simp [set, keys]
  | cons p rest ih =>
    obtain ⟨a, b⟩ := p
    simp only [set, keys] at *
    by_cases h : a = k
    · subst h; simp
    · simp only [h, ite_false, List.map_cons, List.mem_cons, ih]
      constructor <;> intro h' <;> rcases h' with h' | h' | h' <;> simp_all

theorem keys_set_of_mem (d : Dict V) (k : Key) (v : V) (h : k ∈ keys d) :
    keys (set d k v) = keys d := by
  induction d with
  | nil => simp [keys] at h
  | cons p rest ih =>
    obtain ⟨a, b⟩ := p
    simp only [set, keys, List.map_cons, List.mem_cons] at *
    by_cases hk : a = k
    · subst hk; simp
    · simp only [hk, ite_false, List.map_cons, List.cons.injEq, true_and]
      rcases h with h | h
      · exact absurd h.symm hk
      · exact ih h

theorem keys_set_of_not_mem (d : Dict V) (k : Key) (v : V) (h : k ∉ keys d) :
    keys (set d k v) = keys d ++ [k] := by
  induction d with
  | nil => simp [set, keys]
  | cons p rest ih =>
    obtain ⟨a, b⟩ := p
    simp only [set, keys, List.map_cons, List.mem_cons, not_or] at *
    have hk : a ≠ k := fun e => h.1 e.symm
    simp only [hk, ite_false, List.map_cons, List.cons_append, List.cons.injEq, true_and]
    exact ih h.2

theorem nodup_set (d : Dict V) (k : Key) (v : V) (h : Nodup d) : Nodup (set d k v) := by
  unfold Nodup at *
  by_cases hk : k ∈ keys d
  · rw [keys_set_of_mem d k v hk]; exact h
  · rw [keys_set_of_not_mem d k v hk, List.nodup_append]
    refine ⟨h, by simp, ?_⟩
    intro a ha b hb hab
    simp only [List.mem_singleton] at hb
    subst hb; subst hab; exact hk ha

theorem nodup_update (d src : Dict V) (h : Nodup d) : Nodup (update d src) := by
  unfold update
  induction src generalizing d with
  | nil => exact h
  | cons p s ih => exact ih _ (nodup_set d p.1 p.2 h)

/-- Keys of `d` keep their positions: they are a prefix of the keys after any update. -/
theorem keys_prefix_update (d src : Dict V) : keys d <+: keys (update d src) := by
  unfold update
  induction src generalizing d with
  | nil => exact List.prefix_refl _
  | cons p s ih =>
    refine List.IsPrefix.trans ?_ (ih (set d p.1 p.2))
    by_cases hk : p.1 ∈ keys d
    · rw [keys_set_of_mem d _ _ hk]; exact List.prefix_refl _
    · rw [keys_set_of_not_mem d _ _ hk]; exact List.prefix_append _ _

theorem find?_eq_none_of_not_mem (s : Dict V) (k : Key) (h : k ∉ keys s) : find? s k = none := by
  induction s with
  | nil => rfl
  | cons q t ihq =>
    obtain ⟨a, b⟩ := q
    simp only [keys, List.map_cons, List.mem_cons, not_or] at h
    have h1 : ¬ a = k := fun e => h.1 e.symm
    simp only [find?, h1, ite_false]
    exact ihq h.2

/-- Lookup after an update: a key of `src` takes its value from `src`, otherwise from `d`. -/
theorem find?_update (d src : Dict V) (hs : Nodup src) (k : Key) :
    find? (update d src) k = (find? src k).or (find? d k) := by
  unfold update
  induction src generalizing d with
  | nil => simp [find?]
  | cons p s ih =>
    have hs2 : p.1 ∉ keys s ∧ Nodup s := by
      unfold Nodup keys at *; simp only [List.map_cons, List.nodup_cons] at hs; exact hs
    rw [List.foldl_cons, ih _ hs2.2, find?_set]
    simp only [find?]
    by_cases hk : p.1 = k
    · subst hk
      simp [find?_eq_none_of_not_mem s _ hs2.1]
    · have hk' : ¬ k = p.1 := fun e => hk e.symm
      simp [hk, hk']

theorem set_of_not_mem (d : Dict V) (k : Key) (v : V) (h : k ∉ keys d) :
    set d k v = d ++ [(k, v)] := by
  induction d with
  | nil => rfl
  | cons q r ihr =>
    obtain ⟨a, b⟩ := q
    simp only [keys, List.map_cons, List.mem_cons, not_or] at h
    have h1 : ¬ a = k := fun e => h.1 e.symm
    simp only [set, h1, ite_false, List.cons_append, List.cons.injEq, true_and]
    exact ihr h.2

/-- Updating a dict by a dict with disjoint keys appends. -/
theorem update_of_disjoint (pre s : Dict V) (h : List.Nodup (keys pre ++ keys s)) :
    update pre s = pre ++ s := by
  induction s generalizing pre with
  | nil => simp [update]
  | cons p t ih =>
    have hd := List.nodup_append.mp h
    have hp : p.1 ∉ keys pre := by
      intro hm; exact hd.2.2 _ hm p.1 (by simp [keys]) rfl
    have h2 : List.Nodup (keys (pre ++ [p]) ++ keys t) := by
      have hk : keys (pre ++ [p]) = keys pre ++ [p.1] := by simp [keys]
      have ht : keys (p :: t) = p.1 :: keys t := by simp [keys]
      rw [ht] at hd
      obtain ⟨A, B, D⟩ := hd
      rw [List.nodup_cons] at B
      rw [hk, List.nodup_append]
      refine ⟨List.nodup_append.mpr ⟨A, by simp, ?_⟩, B.2, ?_⟩
      · intro a ha b hb; simp only [List.mem_singleton] at hb; subst hb
        exact fun e => hp (e ▸ ha)
      · intro a ha b hb
        rcases List.mem_append.mp ha with ha | ha
        · exact D a ha b (List.mem_cons_of_mem _ hb)
        · simp only [List.mem_singleton] at ha; subst ha; exact fun e => B.1 (e ▸ hb)
    have e : update pre (p :: t) = update (pre ++ [p]) t := by
      have := set_of_not_mem pre p.1 p.2 hp
      simp only [update, List.foldl_cons, this]
    rw [e, ih _ h2]; simp

/-- Updating the empty dict by a duplicate-free dict gives that dict. -/
theorem update_nil_of_nodup (s : Dict V) (hs : Nodup s) : update [] s = s := by
  have h0 : List.Nodup (keys ([] : Dict V) ++ keys s) := by
    simp only [keys, List.map_nil, List.nil_append]; exact hs
  have := update_of_disjoint [] s h0
  simpa using this

end Dict

end PyLean.CoreLibs.Namespace
