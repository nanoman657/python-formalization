import PyLean.Pickle.Marshal.Read

/-!
# The reader's pure helpers never raise the `allow_code` error

`hashCk`, `pyEq`, `dictSetItem` and `setAdd` (Read.lean) end in a value or in `TypeError`,
`RecursionError` (the C stack, `Cfg.hashStack` and `Cfg.eqStack`) or the crash `segfault`. Their
fuel is the C stack, not a model device, so running out of it is `RecursionError`, a Python
outcome. Same proofs as `FileFlagErrs.lean`, which shows none of them is an `EOFError`.
-/

namespace PyLean.Pickle.Marshal

open PyLean

/-- The exception is not `ValueError: unmarshalling code objects is disallowed`. -/
abbrev NotDis (e : PyExc) : Prop := e ≠ .valueError "unmarshalling code objects is disallowed"

/-! ## Traversals -/

theorem forM_notDis {α : Type} (f : α → Py Unit) (hf : ∀ x e, f x = .error e → NotDis e) :
    ∀ (l : List α) (e : PyExc), l.forM f = .error e → NotDis e
  | [], e, h => by
    have h' : (Except.ok () : Py Unit) = .error e := h
    cases h'
  | x :: xs, e, h => by
    simp only [List.forM] at h
    cases hfx : f x with
    | error e' =>
      rw [hfx] at h
      have h' : (Except.error e' : Py Unit) = .error e := h
      injection h' with he
      subst he
      exact hf x e' hfx
    | ok u =>
      rw [hfx] at h
      exact forM_notDis f hf xs e h

theorem allM_notDis {α : Type} (p : α → Py Bool) (hp : ∀ x e, p x = .error e → NotDis e) :
    ∀ (l : List α) (e : PyExc), l.allM p = .error e → NotDis e
  | [], e, h => by
    have h' : (Except.ok true : Py Bool) = .error e := h
    cases h'
  | x :: xs, e, h => by
    simp only [List.allM] at h
    cases hpx : p x with
    | error e' =>
      rw [hpx] at h
      have h' : (Except.error e' : Py Bool) = .error e := h
      injection h' with he
      subst he
      exact hp x e' hpx
    | ok b =>
      rw [hpx] at h
      cases b with
      | true => exact allM_notDis p hp xs e h
      | false =>
        have h' : (Except.ok false : Py Bool) = .error e := h
        cases h'

theorem anyM_notDis {α : Type} (p : α → Py Bool) (hp : ∀ x e, p x = .error e → NotDis e) :
    ∀ (l : List α) (e : PyExc), l.anyM p = .error e → NotDis e
  | [], e, h => by
    have h' : (Except.ok false : Py Bool) = .error e := h
    cases h'
  | x :: xs, e, h => by
    simp only [List.anyM] at h
    cases hpx : p x with
    | error e' =>
      rw [hpx] at h
      have h' : (Except.error e' : Py Bool) = .error e := h
      injection h' with he
      subst he
      exact hp x e' hpx
    | ok b =>
      rw [hpx] at h
      cases b with
      | true =>
        have h' : (Except.ok true : Py Bool) = .error e := h
        cases h'
      | false => exact anyM_notDis p hp xs e h

/-! ## `hashCk` and `pyEq` -/

theorem hashCk_notDis (h : Heap) : ∀ (fuel : Nat) (path : List Nat) (v : Val) (e : PyExc),
    hashCk h fuel path v = .error e → NotDis e
  | 0, _, _, e, he => by
    unfold hashCk at he
    have h' : (Except.error (PyExc.named "RecursionError" "~Stack overflow while hashing") : Py Unit)
        = .error e := he
    injection h' with h''
    subst h''
    simp [NotDis]
  | fuel + 1, path, v, e, he => by
    unfold hashCk at he
    cases v with
    | ref a =>
      cases hg : h.get a with
      | list _ => simp only [hg] at he; cases he; simp [NotDis, unhashable]
      | dict _ => simp only [hg] at he; cases he; simp [NotDis, unhashable]
      | set _ => simp only [hg] at he; cases he; simp [NotDis, unhashable]
      | bytearray _ => simp only [hg] at he; cases he; simp [NotDis, unhashable]
      | tuple items =>
        simp only [hg] at he
        split at he
        · cases he; simp [NotDis]
        · refine forM_notDis _ (fun x e' hx => ?_) items e he
          cases x with
          | none => cases hx; simp [NotDis, segfault]
          | some y => exact hashCk_notDis h fuel (a :: path) y e' hx
      | frozendict kvs =>
        simp only [hg] at he
        split at he
        · cases he; simp [NotDis]
        · refine forM_notDis _ (fun x e' hx => ?_) kvs e he
          exact hashCk_notDis h fuel (a :: path) x.2 e' hx
      | slice s t u =>
        simp only [hg] at he
        cases hs : hashCk h fuel path s with
        | error e1 =>
          rw [hs] at he
          have h' : (Except.error e1 : Py Unit) = .error e := he
          injection h' with h''
          subst h''
          exact hashCk_notDis h fuel path s e1 hs
        | ok _ =>
          rw [hs] at he
          cases ht : hashCk h fuel path t with
          | error e2 =>
            rw [ht] at he
            have h' : (Except.error e2 : Py Unit) = .error e := he
            injection h' with h''
            subst h''
            exact hashCk_notDis h fuel path t e2 ht
          | ok _ =>
            rw [ht] at he
            exact hashCk_notDis h fuel path u e he
      | _ => simp only [hg] at he; cases he
    | _ => cases he

/-- `if ← A then B else pure false`: an error from either condition or branch. -/
theorem ifM_notDis {A B : Py Bool} (hA : ∀ e, A = .error e → NotDis e)
    (hB : ∀ e, B = .error e → NotDis e) :
    ∀ e, (do if ← A then B else pure false : Py Bool) = .error e → NotDis e := by
  intro e he
  cases hA' : A with
  | error e' =>
    rw [hA'] at he
    have h' : (Except.error e' : Py Bool) = .error e := he
    injection h' with h''
    subst h''
    exact hA e' hA'
  | ok b =>
    rw [hA'] at he
    cases b with
    | true => exact hB e he
    | false =>
      have h' : (Except.ok false : Py Bool) = .error e := he
      cases h'

/-! ## `pyEq` and its tuple walker -/

theorem eqSlots_notDis (h : Heap) (n : Nat)
    (hp : ∀ (a b : Val) (e : PyExc), pyEq h n a b = .error e → NotDis e) :
    ∀ (l : List (Option Val × Option Val)) (e : PyExc),
      pyEq.eqSlots h n l = .error e → NotDis e
  | [], e, he => by
    unfold pyEq.eqSlots at he
    cases he
  | (some x, some y) :: rest, e, he => by
    unfold pyEq.eqSlots at he
    cases hxy : pyEq h n x y with
    | error e' =>
      rw [hxy] at he
      have h' : (Except.error e' : Py Bool) = .error e := he
      injection h' with h''
      subst h''
      exact hp x y e' hxy
    | ok b =>
      rw [hxy] at he
      cases b with
      | true => exact eqSlots_notDis h n hp rest e he
      | false =>
        have h' : (Except.ok false : Py Bool) = .error e := he
        cases h'
  | (none, _) :: _, e, he => by
    unfold pyEq.eqSlots at he
    cases he
    simp [NotDis, segfault]
  | (some _, none) :: _, e, he => by
    unfold pyEq.eqSlots at he
    cases he
    simp [NotDis, segfault]

theorem pyEq_notDis (h : Heap) : ∀ (n : Nat) (a b : Val) (e : PyExc),
    pyEq h n a b = .error e → NotDis e
  | 0, _, _, e, he => by
    unfold pyEq at he
    have h' : (Except.error (PyExc.named "RecursionError" "~Stack overflow in comparison") : Py Bool)
        = .error e := he
    injection h' with h''
    subst h''
    simp [NotDis]
  | n + 1, a, b, e, he => by
    have hp := pyEq_notDis h n
    unfold pyEq at he
    repeat' split at he
    all_goals first
      | cases he
      | exact eqSlots_notDis h n hp _ e he
      | exact allM_notDis _ (fun x e' hx => by
          obtain ⟨k, v⟩ := x
          exact anyM_notDis _ (fun y e'' hy => by
            obtain ⟨k', v'⟩ := y
            exact ifM_notDis (fun e3 h3 => hp _ _ _ h3) (fun e4 h4 => hp _ _ _ h4) e'' hy)
            _ e' hx) _ e he
      | exact allM_notDis _ (fun x e' hx => anyM_notDis _ (fun y e'' hy => hp _ _ _ hy) _ e' hx) _ e he
      | exact anyM_notDis _ (fun y e' hy => hp _ _ _ hy) _ e he


/-- A `TypeError` is not an `EOFError` (`className` of `typeError` is `"TypeError"`). -/
theorem notDis_of_eq_typeError {e : PyExc} {m : String} (he : PyExc.typeError m = e) : NotDis e := by
  rw [← he]
  simp [NotDis]

/-! ## `dictSetItem`, `setAdd` -/

theorem dictGo_notDis (h : Heap) (es : Nat) (k v : Val) : ∀ (l : List (Val × Val)) (e : PyExc),
    dictSetItem.go h es k v l = .error e → NotDis e
  | [], e, he => by
    unfold dictSetItem.go at he
    cases he
  | (k', v') :: rest, e, he => by
    unfold dictSetItem.go at he
    cases hq : pyEq h es k' k with
    | error e1 =>
      rw [hq] at he
      have h' : (Except.error e1 : Py _) = .error e := he
      injection h' with h''
      subst h''
      exact pyEq_notDis h _ _ _ _ hq
    | ok b =>
      rw [hq] at he
      cases b with
      | true =>
        have h' : (Except.ok _ : Py _) = .error e := he
        cases h'
      | false =>
        cases hg : dictSetItem.go h es k v rest with
        | error e1 =>
          rw [hg] at he
          have h' : (Except.error e1 : Py _) = .error e := he
          injection h' with h''
          subst h''
          exact dictGo_notDis h es k v rest e1 hg
        | ok r =>
          rw [hg] at he
          have h' : (Except.ok _ : Py _) = .error e := he
          cases h'

theorem dictSetItem_notDis (h : Heap) (hs es : Nat) (kvs : List (Val × Val)) (k v : Val) (e : PyExc)
    (he : dictSetItem h hs es kvs k v = .error e) : NotDis e := by
  unfold dictSetItem at he
  have hr := hashCk_notDis h hs [] k
  generalize hk : hashCk h hs [] k = r at he hr
  cases r with
  | error e1 =>
    have hn : NotDis e1 := hr e1 rfl
    split at he
    all_goals (try contradiction)
    all_goals (try (first
      | exact notDis_of_eq_typeError he
      | (cases he; exact notDis_of_eq_typeError rfl)
      | (cases he; simp [NotDis])
      | (rw [← he]; simp [NotDis])))
    all_goals (try simp_all [NotDis, PyExc.className])
  | ok u =>
    exact dictGo_notDis h es k v kvs e he

theorem setAdd_notDis (h : Heap) (hs es : Nat) (xs : List Val) (k : Val) (e : PyExc)
    (he : setAdd h hs es xs k = .error e) : NotDis e := by
  unfold setAdd at he
  have hr := hashCk_notDis h hs [] k
  generalize hk : hashCk h hs [] k = r at he hr
  cases r with
  | error e1 =>
    have hn : NotDis e1 := hr e1 rfl
    split at he
    all_goals (try contradiction)
    all_goals (try (first
      | exact notDis_of_eq_typeError he
      | (cases he; exact notDis_of_eq_typeError rfl)
      | (cases he; simp [NotDis])
      | (rw [← he]; simp [NotDis])))
    all_goals (try simp_all [NotDis, PyExc.className])
  | ok u =>
    cases ha : xs.anyM (fun x => pyEq h es x k) with
    | error e' =>
      rw [ha] at he
      have h' : (Except.error e' : Py (List Val)) = .error e := he
      injection h' with h''
      subst h''
      exact anyM_notDis _ (fun x e'' hx => pyEq_notDis h _ x k e'' hx) xs e' ha
    | ok b =>
      rw [ha] at he
      cases b with
      | true =>
        have h' : (Except.ok xs : Py (List Val)) = .error e := he
        cases h'
      | false =>
        have h' : (Except.ok (xs ++ [k]) : Py (List Val)) = .error e := he
        cases h'

end PyLean.Pickle.Marshal
