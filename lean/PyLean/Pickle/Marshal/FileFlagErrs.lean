import PyLean.Pickle.Marshal.Pieces

/-!
# Errors of the reader's pure helpers are never `EOFError`

`toFileErr` rewrites only the short-read `EOFError`. The reader lifts several pure helpers
(`hashCk`, `pyEq`, `dictSetItem`, `setAdd`, the UTF-8 decoder), and their errors pass through
`liftPy` unchanged on both paths. This file shows that none of them is an `EOFError`, so
`toFileErr` leaves each one alone. Every proof is by induction on the helper's fuel, with the
list traversals (`forM`, `allM`, `anyM`) handled once, generically.
-/

namespace PyLean.Pickle.Marshal

open PyLean

/-- The one short-read message `toFileErr` rewrites (`r_string` on the `loads` path). -/
def shortExc : PyExc := .named "EOFError" "marshal data too short"

theorem toFileErr_of_ne {e : PyExc} (h : e ≠ shortExc) : toFileErr e = e := by
  unfold toFileErr
  split
  · exact absurd rfl h
  · rfl

/-- The exception is not an `EOFError`. -/
def NotEof (e : PyExc) : Prop := e.className ≠ "EOFError"

theorem notEof_toFileErr {e : PyExc} (h : NotEof e) : toFileErr e = e := by
  by_cases hc : e = shortExc
  · exact absurd (by rw [hc]; rfl) h
  · exact toFileErr_of_ne hc

theorem notEof_modelFuel : NotEof .modelFuel := by
  unfold NotEof PyExc.className; decide

/-! ## Traversals -/

theorem forM_notEof {α : Type} (f : α → Py Unit) (hf : ∀ x e, f x = .error e → NotEof e) :
    ∀ (l : List α) (e : PyExc), l.forM f = .error e → NotEof e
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
      exact forM_notEof f hf xs e h

theorem allM_notEof {α : Type} (p : α → Py Bool) (hp : ∀ x e, p x = .error e → NotEof e) :
    ∀ (l : List α) (e : PyExc), l.allM p = .error e → NotEof e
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
      | true => exact allM_notEof p hp xs e h
      | false =>
        have h' : (Except.ok false : Py Bool) = .error e := h
        cases h'

theorem anyM_notEof {α : Type} (p : α → Py Bool) (hp : ∀ x e, p x = .error e → NotEof e) :
    ∀ (l : List α) (e : PyExc), l.anyM p = .error e → NotEof e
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
      | false => exact anyM_notEof p hp xs e h

/-! ## `hashCk` and `pyEq` -/

theorem hashCk_notEof (h : Heap) : ∀ (fuel : Nat) (path : List Nat) (v : Val) (e : PyExc),
    hashCk h fuel path v = .error e → NotEof e
  | 0, _, _, e, he => by
    unfold hashCk at he
    have h' : (Except.error (PyExc.named "RecursionError" "~Stack overflow while hashing") : Py Unit)
        = .error e := he
    injection h' with h''
    subst h''
    simp [NotEof, PyExc.className]
  | fuel + 1, path, v, e, he => by
    unfold hashCk at he
    cases v with
    | ref a =>
      cases hg : h.get a with
      | list _ => simp only [hg] at he; cases he; simp [NotEof, PyExc.className, unhashable]
      | dict _ => simp only [hg] at he; cases he; simp [NotEof, PyExc.className, unhashable]
      | set _ => simp only [hg] at he; cases he; simp [NotEof, PyExc.className, unhashable]
      | bytearray _ => simp only [hg] at he; cases he; simp [NotEof, PyExc.className, unhashable]
      | tuple items =>
        simp only [hg] at he
        split at he
        · cases he; simp [NotEof, PyExc.className]
        · refine forM_notEof _ (fun x e' hx => ?_) items e he
          cases x with
          | none => cases hx; simp [NotEof, PyExc.className, segfault]
          | some y => exact hashCk_notEof h fuel (a :: path) y e' hx
      | frozendict kvs =>
        simp only [hg] at he
        split at he
        · cases he; simp [NotEof, PyExc.className]
        · refine forM_notEof _ (fun x e' hx => ?_) kvs e he
          exact hashCk_notEof h fuel (a :: path) x.2 e' hx
      | slice s t u =>
        simp only [hg] at he
        cases hs : hashCk h fuel path s with
        | error e1 =>
          rw [hs] at he
          have h' : (Except.error e1 : Py Unit) = .error e := he
          injection h' with h''
          subst h''
          exact hashCk_notEof h fuel path s e1 hs
        | ok _ =>
          rw [hs] at he
          cases ht : hashCk h fuel path t with
          | error e2 =>
            rw [ht] at he
            have h' : (Except.error e2 : Py Unit) = .error e := he
            injection h' with h''
            subst h''
            exact hashCk_notEof h fuel path t e2 ht
          | ok _ =>
            rw [ht] at he
            exact hashCk_notEof h fuel path u e he
      | _ => simp only [hg] at he; cases he
    | _ => cases he

/-- `if ← A then B else pure false`: an error from either condition or branch. -/
theorem ifM_notEof {A B : Py Bool} (hA : ∀ e, A = .error e → NotEof e)
    (hB : ∀ e, B = .error e → NotEof e) :
    ∀ e, (do if ← A then B else pure false : Py Bool) = .error e → NotEof e := by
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

theorem eqSlots_notEof (h : Heap) (n : Nat)
    (hp : ∀ (a b : Val) (e : PyExc), pyEq h n a b = .error e → NotEof e) :
    ∀ (l : List (Option Val × Option Val)) (e : PyExc),
      pyEq.eqSlots h n l = .error e → NotEof e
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
      | true => exact eqSlots_notEof h n hp rest e he
      | false =>
        have h' : (Except.ok false : Py Bool) = .error e := he
        cases h'
  | (none, _) :: _, e, he => by
    unfold pyEq.eqSlots at he
    cases he
    simp [NotEof, PyExc.className, segfault]
  | (some _, none) :: _, e, he => by
    unfold pyEq.eqSlots at he
    cases he
    simp [NotEof, PyExc.className, segfault]

theorem pyEq_notEof (h : Heap) : ∀ (n : Nat) (a b : Val) (e : PyExc),
    pyEq h n a b = .error e → NotEof e
  | 0, _, _, e, he => by
    unfold pyEq at he
    have h' : (Except.error (PyExc.named "RecursionError" "~Stack overflow in comparison") : Py Bool)
        = .error e := he
    injection h' with h''
    subst h''
    simp [NotEof, PyExc.className]
  | n + 1, a, b, e, he => by
    have hp := pyEq_notEof h n
    unfold pyEq at he
    repeat' split at he
    all_goals first
      | cases he
      | exact eqSlots_notEof h n hp _ e he
      | exact allM_notEof _ (fun x e' hx => by
          obtain ⟨k, v⟩ := x
          exact anyM_notEof _ (fun y e'' hy => by
            obtain ⟨k', v'⟩ := y
            exact ifM_notEof (fun e3 h3 => hp _ _ _ h3) (fun e4 h4 => hp _ _ _ h4) e'' hy)
            _ e' hx) _ e he
      | exact allM_notEof _ (fun x e' hx => anyM_notEof _ (fun y e'' hy => hp _ _ _ hy) _ e' hx) _ e he
      | exact anyM_notEof _ (fun y e' hy => hp _ _ _ hy) _ e he


/-- A `TypeError` is not an `EOFError` (`className` of `typeError` is `"TypeError"`). -/
theorem notEof_of_eq_typeError {e : PyExc} {m : String} (he : PyExc.typeError m = e) : NotEof e := by
  rw [← he]
  simp [NotEof, PyExc.className]

/-! ## `dictSetItem`, `setAdd` -/

theorem dictGo_notEof (h : Heap) (es : Nat) (k v : Val) : ∀ (l : List (Val × Val)) (e : PyExc),
    dictSetItem.go h es k v l = .error e → NotEof e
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
      exact pyEq_notEof h _ _ _ _ hq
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
          exact dictGo_notEof h es k v rest e1 hg
        | ok r =>
          rw [hg] at he
          have h' : (Except.ok _ : Py _) = .error e := he
          cases h'

theorem dictSetItem_notEof (h : Heap) (hs es : Nat) (kvs : List (Val × Val)) (k v : Val) (e : PyExc)
    (he : dictSetItem h hs es kvs k v = .error e) : NotEof e := by
  unfold dictSetItem at he
  have hr := hashCk_notEof h hs [] k
  generalize hk : hashCk h hs [] k = r at he hr
  cases r with
  | error e1 =>
    have hn : NotEof e1 := hr e1 rfl
    split at he
    all_goals (try contradiction)
    all_goals (try (first
      | exact notEof_of_eq_typeError he
      | (cases he; exact notEof_of_eq_typeError rfl)
      | (cases he; simp [NotEof, PyExc.className])
      | (rw [← he]; simp [NotEof, PyExc.className])))
    all_goals (try simp_all [NotEof, PyExc.className])
  | ok u =>
    exact dictGo_notEof h es k v kvs e he

theorem setAdd_notEof (h : Heap) (hs es : Nat) (xs : List Val) (k : Val) (e : PyExc)
    (he : setAdd h hs es xs k = .error e) : NotEof e := by
  unfold setAdd at he
  have hr := hashCk_notEof h hs [] k
  generalize hk : hashCk h hs [] k = r at he hr
  cases r with
  | error e1 =>
    have hn : NotEof e1 := hr e1 rfl
    split at he
    all_goals (try contradiction)
    all_goals (try (first
      | exact notEof_of_eq_typeError he
      | (cases he; exact notEof_of_eq_typeError rfl)
      | (cases he; simp [NotEof, PyExc.className])
      | (rw [← he]; simp [NotEof, PyExc.className])))
    all_goals (try simp_all [NotEof, PyExc.className])
  | ok u =>
    cases ha : xs.anyM (fun x => pyEq h es x k) with
    | error e' =>
      rw [ha] at he
      have h' : (Except.error e' : Py (List Val)) = .error e := he
      injection h' with h''
      subst h''
      exact anyM_notEof _ (fun x e'' hx => pyEq_notEof h _ x k e'' hx) xs e' ha
    | ok b =>
      rw [ha] at he
      cases b with
      | true =>
        have h' : (Except.ok xs : Py (List Val)) = .error e := he
        cases h'
      | false =>
        have h' : (Except.ok (xs ++ [k]) : Py (List Val)) = .error e := he
        cases h'

/-! ## UTF-8 decoding (`UnicodeObj.utf8Decode`, `surrogatepass`) -/

theorem decodeError_notEof (enc : String) (input : UnicodeObj.Bytes) (start stop : Nat) (reason : String) :
    NotEof (UnicodeObj.decodeError enc input start stop reason) := by
  unfold UnicodeObj.decodeError
  split <;> simp [NotEof, PyExc.className]

theorem decodeHandlerCall_notEof (h : UnicodeObj.ErrHandler) (enc : String)
    (code : UnicodeObj.EncCode) (input : UnicodeObj.Bytes) (start stop : Nat) (reason : String)
    (e : PyExc) (he : UnicodeObj.decodeHandlerCall h enc code input start stop reason = .error e) :
    NotEof e := by
  unfold UnicodeObj.decodeHandlerCall at he
  dsimp only at he
  repeat' split at he
  all_goals first
    | contradiction
    | (injection he with h2; subst h2; exact decodeError_notEof _ _ _ _ _)
    | (injection he with h2; subst h2; simp [NotEof, PyExc.className,
        UnicodeObj.wrongExceptionType])
    | (injection he with h2; subst h2; exact decodeHandlerCall_notEof _ _ _ _ _ _ _ _ ‹_›)

theorem utf8DecodeLoop_notEof (input : UnicodeObj.Bytes) (h : UnicodeObj.ErrHandler) (consumed : Bool) :
    ∀ (fuel pos : Nat) (rest : List Nat) (out : UnicodeObj.Str) (e : PyExc),
      UnicodeObj.utf8DecodeLoop input h consumed fuel pos rest out = .error e → NotEof e
  | 0, _, _, _, e, he => by
    unfold UnicodeObj.utf8DecodeLoop at he
    have h' : (Except.error PyExc.modelFuel : Py (UnicodeObj.Str × Nat)) = .error e := he
    injection h' with h''
    subst h''
    exact notEof_modelFuel
  | _ + 1, _, [], _, e, he => by
    unfold UnicodeObj.utf8DecodeLoop at he
    have h' : (Except.ok _ : Py (UnicodeObj.Str × Nat)) = .error e := he
    cases h'
  | fuel + 1, pos, b0 :: tl, out, e, he => by
    unfold UnicodeObj.utf8DecodeLoop at he
    dsimp only at he
    repeat' split at he
    all_goals first
      | contradiction
      | exact utf8DecodeLoop_notEof input _ consumed fuel _ _ _ _ he
      | (injection he with h2; subst h2; exact decodeHandlerCall_notEof _ _ _ _ _ _ _ _ ‹_›)

/-- `utf8Decode` never raises `EOFError`. -/
theorem utf8Decode_notEof (input : UnicodeObj.Bytes) (h : UnicodeObj.ErrHandler) (e : PyExc)
    (he : UnicodeObj.utf8Decode input h = .error e) : NotEof e := by
  unfold UnicodeObj.utf8Decode at he
  cases hl : UnicodeObj.utf8DecodeLoop input h false (input.length + 1) 0 input [] with
  | error e1 =>
    rw [hl] at he
    have h' : (Except.error e1 : Py UnicodeObj.Str) = .error e := he
    injection h' with h''
    subst h''
    exact utf8DecodeLoop_notEof _ _ _ _ _ _ _ _ hl
  | ok r =>
    rw [hl] at he
    have h' : (Except.ok _ : Py UnicodeObj.Str) = .error e := he
    cases h'
