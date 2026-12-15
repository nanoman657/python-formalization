import PyLean.Pickle.Marshal.Read

/-!
# What `hashCk`, `pyEq`, `keyEq`, `dictSetItem` and `setAdd` can raise

Their errors are only `RecursionError` (the guarded C stack, `Cfg.hashStack` and `Cfg.eqStack`),
`TypeError` (an unhashable key, reworded), or the crash `segfault` (a `NULL` tuple slot, or a
slice chain that runs off the stack). The three helper files `FuelReadHelpers`, `NoDisHelpers`
and `FileFlagErrs` derive their statements ("is not `modelFuel`", "is not a disallowed-code
error", "is not an `EOFError`") from this one.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- The only exceptions the pure helpers raise. -/
def PureErr (e : PyExc) : Prop :=
  (∃ m, e = .named "RecursionError" m) ∨ (∃ m, e = segfault m) ∨ ∃ m, e = .typeError m

theorem foldlM_pure {α β : Type} (f : α → β → Py α) (hf : ∀ a x e, f a x = .error e → PureErr e) :
    ∀ (l : List β) (a0 : α) (e : PyExc), l.foldlM f a0 = .error e → PureErr e
  | [], a0, e, he => by
    have h' : (Except.ok a0 : Py α) = .error e := he
    cases h'
  | x :: xs, a0, e, he => by
    simp only [List.foldlM] at he
    cases hfx : f a0 x with
    | error e' =>
      rw [hfx] at he
      have h' : (Except.error e' : Py α) = .error e := he
      injection h' with h''
      subst h''
      exact hf a0 x e' hfx
    | ok a1 =>
      rw [hfx] at he
      exact foldlM_pure f hf xs a1 e he

theorem bind_err {α β : Type} (x : Py α) (f : α → Py β) (e : PyExc)
    (he : (x >>= f) = .error e) : x = .error e ∨ ∃ a, x = .ok a ∧ f a = .error e := by
  cases x with
  | error e' => left; have h' : (Except.error e' : Py β) = .error e := he; injection h' with h''; rw [h'']
  | ok a => right; exact ⟨a, rfl, he⟩

/-- Tuples and frozendicts: the cache hit, the cycle, the guard, then the descent `rec`. -/
theorem guard_pure {m : String} (hc path : List Nat) (a : Nat) (fuel : Nat)
    (rec : Nat → Py (List Nat)) (hrec : ∀ n e, rec n = .error e → PureErr e) (e : PyExc)
    (he : (if a ∈ hc then Except.ok hc else
          if a ∈ path then Except.error (PyExc.named "RecursionError" m) else
          match fuel with
          | 0 => Except.error (PyExc.named "RecursionError" m)
          | n + 1 => (rec n >>= fun hc' => pure (a :: hc')) : Py (List Nat)) = .error e) : PureErr e := by
  by_cases h1 : a ∈ hc
  · simp only [h1, ite_true] at he; cases he
  · by_cases h2 : a ∈ path
    · simp only [h1, h2, ite_true, ite_false] at he
      cases he; exact Or.inl ⟨_, rfl⟩
    · simp only [h1, h2, ite_false] at he
      cases fuel with
      | zero => cases he; exact Or.inl ⟨_, rfl⟩
      | succ n =>
        rcases bind_err _ _ _ he with h3 | ⟨a', _, h4⟩
        · exact hrec n e h3
        · cases h4

theorem hashCk_pure (h : Heap) : ∀ (fuel : Nat) (hc : List Nat) (path : List Nat) (v : Val) (e : PyExc),
    hashCk h hc fuel path v = .error e → PureErr e := by
  intro fuel
  induction fuel with
  | zero =>
    intro hc path v e he
    unfold hashCk at he
    cases v with
    | ref a =>
      cases hg : h.get a <;> simp only [hg] at he <;> try (cases he; done)
      all_goals first
        | (cases he; simp [PureErr, unhashable, segfault]; done)
        | exact guard_pure hc path a 0 (fun _ => Except.ok []) (fun _ _ h' => by cases h') e he
        | skip
    | _ => cases he
  | succ n ih =>
    intro hc path v e he
    unfold hashCk at he
    cases v with
    | ref a =>
      cases hg : h.get a <;> simp only [hg] at he <;> try (cases he; done)
      all_goals first
        | (cases he; simp [PureErr, unhashable, segfault]; done)
        | skip
      · rename_i items
        exact guard_pure hc path a (n + 1)
          (fun _ => items.foldlM (fun hc x =>
              match x with
              | none => .error (segfault "tuplehash: NULL item")
              | some x => hashCk h hc n (a :: path) x) hc)
          (fun _ e' h' => foldlM_pure _ (fun a0 x e'' hx => by
            cases x with
            | none => cases hx; simp [PureErr, segfault]
            | some y => exact ih a0 (a :: path) y e'' hx) _ _ e' h') e he
      · rename_i kvs
        exact guard_pure hc path a (n + 1)
          (fun _ => kvs.foldlM (fun hc (x : Val × Val) => hashCk h hc n (a :: path) x.2) hc)
          (fun _ e' h' => foldlM_pure _ (fun a0 x e'' hx => ih a0 (a :: path) x.2 e'' hx) _ _ e' h') e he
      · rename_i s1 t1 u1
        rcases bind_err _ _ _ he with h1 | ⟨a1, h1, h2⟩
        · exact ih _ _ _ e h1
        · rcases bind_err _ _ _ h2 with h3 | ⟨a2, h3, h4⟩
          · exact ih _ _ _ e h3
          · exact ih _ _ _ e h4
    | _ => cases he

/-- A stored key that is a different object and does not compare equal is passed over, whatever the
hashes say: with equal hashes `pyEq` runs and says `false`, with different hashes it is not run. -/
theorem keyEq_false (hv : Val → Nat) (h : Heap) (es : Nat) (k' k : Val) (hne : k' ≠ k)
    (hp : pyEq h es k' k = .ok false) : keyEq hv h es k' k = .ok false := by
  unfold keyEq
  by_cases h2 : hv k' = hv k
  · simp [hne, h2, hp]
  · simp [hne, h2]

/-- `pyEq` answers `true` for the same object, so a `false` answer is already a different object. -/
theorem keyEq_of_pyEq (hv : Val → Nat) (h : Heap) (es : Nat) (k' k : Val)
    (hp : pyEq h (es + 1) k' k = .ok false) : keyEq hv h (es + 1) k' k = .ok false := by
  by_cases e : k' = k
  · subst e
    unfold pyEq at hp
    simp at hp
  · exact keyEq_false hv h _ k' k e hp

/-! ## Any predicate `P` of exceptions that the stack errors satisfy -/

section generic
variable {P : PyExc → Prop} (hpure : ∀ e, PureErr e → P e)
  (hpy : ∀ (h : Heap) (n : Nat) (a b : Val) (e : PyExc), pyEq h n a b = .error e → P e)
include hpure

theorem hashCk_P (h : Heap) (hc : List Nat) (fuel : Nat) (path : List Nat) (v : Val) (e : PyExc)
    (he : hashCk h hc fuel path v = .error e) : P e :=
  hpure e (hashCk_pure h fuel hc path v e he)

include hpy in
theorem keyEq_P (hv : Val → Nat) (h : Heap) (es : Nat) (k' k : Val) (e : PyExc)
    (he : keyEq hv h es k' k = .error e) : P e := by
  unfold keyEq at he
  by_cases h1 : k' = k
  · simp only [h1, ite_true] at he; cases he
  · by_cases h2 : hv k' = hv k
    · simp only [h1, h2, ite_false, ite_true] at he; exact hpy _ _ _ _ _ he
    · simp only [h1, h2, ite_false] at he; cases he

include hpy in
theorem dictGo_P (hv : Val → Nat) (h : Heap) (es : Nat) (k v : Val) :
    ∀ (l : List (Val × Val)) (e : PyExc),
    dictSetItem.go h hv es k v l = .error e → P e
  | [], e, he => by
    unfold dictSetItem.go at he
    cases he
  | (k', v') :: rest, e, he => by
    unfold dictSetItem.go at he
    cases hq : keyEq hv h es k' k with
    | error e1 =>
      rw [hq] at he
      have h' : (Except.error e1 : Py _) = .error e := he
      injection h' with h''
      subst h''
      exact keyEq_P hpure hpy hv h es k' k e1 hq
    | ok b =>
      rw [hq] at he
      cases b with
      | true =>
        have h' : (Except.ok _ : Py _) = .error e := he
        cases h'
      | false =>
        cases hg : dictSetItem.go h hv es k v rest with
        | error e1 =>
          rw [hg] at he
          have h' : (Except.error e1 : Py _) = .error e := he
          injection h' with h''
          subst h''
          exact dictGo_P hv h es k v rest e1 hg
        | ok r =>
          rw [hg] at he
          have h' : (Except.ok _ : Py _) = .error e := he
          cases h'

include hpy in
theorem dictSetItem_P (h : Heap) (hd : List Nat) (hv : Val → Nat) (hs es : Nat)
    (kvs : List (Val × Val)) (k v : Val) (e : PyExc)
    (he : dictSetItem h hd hv hs es kvs k v = .error e) : P e := by
  unfold dictSetItem at he
  cases hr : hashCk h (cacheOf h ++ hd) hs [] k with
  | error e1 =>
    simp only [hr] at he
    split at he
    · cases he; exact hpure _ (Or.inr (Or.inr ⟨_, rfl⟩))
    · rename_i e' _ heq
      injection heq with h3
      subst h3
      cases he
      exact hashCk_P hpure h (cacheOf h ++ hd) hs [] k _ hr
    · rename_i heq
      cases heq
  | ok hc' =>
    simp only [hr] at he
    rcases bind_err _ _ _ he with h1 | ⟨a, _, h2⟩
    · exact dictGo_P hpure hpy hv h es k v kvs e h1
    · cases h2

include hpy in
theorem setAdd_P (h : Heap) (hd : List Nat) (hv : Val → Nat) (hs es : Nat) (xs : List Val) (k : Val)
    (e : PyExc) (he : setAdd h hd hv hs es xs k = .error e) : P e := by
  unfold setAdd at he
  cases hr : hashCk h (cacheOf h ++ hd) hs [] k with
  | error e1 =>
    simp only [hr] at he
    split at he
    · cases he; exact hpure _ (Or.inr (Or.inr ⟨_, rfl⟩))
    · rename_i e' _ heq
      injection heq with h3
      subst h3
      cases he
      exact hashCk_P hpure h (cacheOf h ++ hd) hs [] k _ hr
    · rename_i heq
      cases heq
  | ok hc' =>
    simp only [hr] at he
    rcases bind_err _ _ _ he with h1 | ⟨a, _, h2⟩
    · have key : ∀ (l : List Val) (e : PyExc), l.anyM (fun x => keyEq hv h es x k) = .error e → P e := by
        intro l
        induction l with
        | nil => intro e h'; cases h'
        | cons x xs ih =>
          intro e h'
          simp only [List.anyM] at h'
          cases hq : keyEq hv h es x k with
          | error e1 =>
            rw [hq] at h'
            have h'' : (Except.error e1 : Py Bool) = .error e := h'
            injection h'' with h3
            subst h3
            exact keyEq_P hpure hpy hv h es x k _ hq
          | ok b =>
            rw [hq] at h'
            cases b with
            | true => cases h'
            | false => exact ih e h'
      exact key xs e h1
    · cases a <;> simp at h2

end generic
