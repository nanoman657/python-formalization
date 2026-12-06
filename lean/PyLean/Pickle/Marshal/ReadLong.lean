import PyLean.Pickle.Marshal.LongProps

/-!
# `r_PyLong`: every outcome of the reader, errors included

`r_PyLong` (Python/marshal.c:1063-1113) reads a signed count `n`, rejects a count outside
`±SIZE32_MAX` (:1065-1070), and reads `|n|` shorts through `_w_digits32` (:1012-1059), which
rejects a short with its top bit set ("digit out of range in long", :1031-1035 and :1043-1047) and
a zero last short ("unnormalized long data", :1048-1052). The model groups the shorts into 30-bit
digits as C does; `longSpec` below reads them flat, one loop over `|n|` shorts, and
`rPyLong_spec` says the two agree on the value, the position and every exception.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- The `EOFError` of `r_string` (marshal.c:867-879, :926-927). -/
def eofMsg (rd : Bool) : PyExc :=
  eofError (if rd then "EOF read where not expected" else "marshal data too short")

/-- `k` shorts read in order from `b`, each checked as `_w_digits32` checks it; with `last`, the
final one must also be nonzero. -/
def shortsSpec (rd last : Bool) : Nat → List Nat → Except PyExc (List Nat)
  | 0, _ => .ok []
  | k + 1, b =>
    if b.length < 2 then .error (eofMsg rd)
    else if 2 ^ 15 ≤ leNat (b.take 2) then
      .error (.valueError "bad marshal data (digit out of range in long)")
    else if last = true ∧ k = 0 ∧ leNat (b.take 2) = 0 then
      .error (.valueError "bad marshal data (unnormalized long data)")
    else
      match shortsSpec rd last k (b.drop 2) with
      | .ok ms => .ok (leNat (b.take 2) :: ms)
      | .error e => .error e

/-- The flat reading of a `TYPE_LONG` payload at the start of `b`: the value and the number of
bytes consumed, or the exception. -/
def longSpec (rd : Bool) (b : List Nat) : Except PyExc (Int × Nat) :=
  if b.length < 4 then .error (eofMsg rd)
  else
    let n := signed 32 (leNat (b.take 4))
    if n < -size32Max ∨ n > size32Max then
      .error (.valueError "bad marshal data (long size out of range)")
    else
      match shortsSpec rd true n.natAbs (b.drop 4) with
      | .error e => .error e
      | .ok ms => .ok (if n < 0 then -(val15 ms 0 : Int) else (val15 ms 0 : Int), 4 + 2 * n.natAbs)

theorem rStringRunSpec (n : Nat) (s : RSt) :
    (rString n).run s = if s.data.length - s.pos < n then .error (eofMsg s.readable)
      else .ok ((s.data.drop s.pos).take n, { s with pos := s.pos + n }) := by
  unfold rString eofMsg
  by_cases h : s.data.length - s.pos < n <;> simp [h] <;> rfl

theorem rShort_run (s : RSt) :
    rShort.run s = if s.data.length - s.pos < 2 then .error (eofMsg s.readable)
      else .ok (signed 16 (leNat ((s.data.drop s.pos).take 2)), { s with pos := s.pos + 2 }) := by
  unfold rShort
  rw [StateT.run_bind, rStringRunSpec]
  by_cases h : s.data.length - s.pos < 2 <;> simp [h] <;> rfl

theorem rLong_run (s : RSt) :
    rLong.run s = if s.data.length - s.pos < 4 then .error (eofMsg s.readable)
      else .ok (signed 32 (leNat ((s.data.drop s.pos).take 4)), { s with pos := s.pos + 4 }) := by
  unfold rLong
  rw [StateT.run_bind, rStringRunSpec]
  by_cases h : s.data.length - s.pos < 4 <;> simp [h] <;> rfl

theorem shortsSpec_len (rd last : Bool) : ∀ (k : Nat) (b ms : List Nat),
    shortsSpec rd last k b = .ok ms → ms.length = k := by
  intro k
  induction k with
  | zero => intro b ms h; simp [shortsSpec] at h; simp [← h]
  | succ k ih =>
    intro b ms h
    unfold shortsSpec at h
    split at h <;> try (simp at h; done)
    split at h <;> try (simp at h; done)
    split at h <;> try (simp at h; done)
    split at h
    · rename_i ms' hm
      simp at h; subst h; simp [ih _ _ hm]
    · simp at h

theorem shortsSpec_add (rd last : Bool) (a b : Nat) (hb : last = false ∨ 1 ≤ b) :
    ∀ l : List Nat, shortsSpec rd last (a + b) l =
      match shortsSpec rd false a l with
      | .error e => .error e
      | .ok m1 =>
        match shortsSpec rd last b (l.drop (2 * a)) with
        | .error e => .error e
        | .ok m2 => .ok (m1 ++ m2) := by
  induction a with
  | zero =>
    intro l
    simp only [Nat.zero_add, shortsSpec, Nat.mul_zero, List.drop_zero]
    cases shortsSpec rd last b l <;> rfl
  | succ a ih =>
    intro l
    rw [show a + 1 + b = (a + b) + 1 by omega]
    have hne : ¬ (last = true ∧ a + b = 0) := by
      rintro ⟨h1, h2⟩
      rcases hb with hb | hb
      · rw [hb] at h1; exact absurd h1 (by simp)
      · omega
    rw [shortsSpec.eq_2 rd last l (a + b), shortsSpec.eq_2 rd false l a]
    by_cases h1 : l.length < 2
    · simp [h1]
    · by_cases h2 : 2 ^ 15 ≤ leNat (l.take 2)
      · simp [h1, h2]
      · simp only [h1, h2, ite_false]
        have e1 : ¬ (last = true ∧ a + b = 0 ∧ leNat (l.take 2) = 0) := fun h => hne ⟨h.1, h.2.1⟩
        have e2 : ¬ (false = true ∧ a = 0 ∧ leNat (l.take 2) = 0) := by simp
        simp only [e1, e2, ite_false]
        rw [ih (l.drop 2), show 2 * (a + 1) = 2 + 2 * a by omega, ← List.drop_drop]
        cases shortsSpec rd false a (l.drop 2) with
        | error e => rfl
        | ok m1 =>
          cases shortsSpec rd last b ((l.drop 2).drop (2 * a)) <;> rfl

theorem leNat_take2 (l : List Nat) (h : 2 ≤ l.length) : leNat (l.take 2) < 2 ^ 16 := by
  match l, h with
  | a :: b :: rest, _ => simp [leNat]; omega

theorem signed16_neg (x : Nat) (hx : x < 2 ^ 16) :
    (signed 16 x < 0 ∨ signed 16 x > marshalBase) ↔ 2 ^ 15 ≤ x := by
  simp only [signed, marshalBase]
  split <;> simp <;> omega

theorem signed16_val (x : Nat) (hx : x < 2 ^ 15) : signed 16 x = (x : Int) := by
  simp only [signed]
  rw [Nat.mod_eq_of_lt (by omega)]
  simp; omega

theorem digitShorts_run (top : Bool) (cnt : Nat) : ∀ (r j d : Nat) (s : RSt), j + r = cnt →
    (digitShorts top cnt r j d).run s =
      match shortsSpec s.readable top r (s.data.drop s.pos) with
      | .ok ms => .ok (d + val15 ms j, { s with pos := s.pos + 2 * r })
      | .error e => .error e := by
  intro r
  induction r with
  | zero => intro j d s _; simp [digitShorts, shortsSpec]; rfl
  | succ r ih =>
    intro j d s hj
    rw [digitShorts, StateT.run_bind, rShort_run, shortsSpec.eq_2]
    by_cases h1 : s.data.length - s.pos < 2
    · have h1' : (s.data.drop s.pos).length < 2 := by simp; omega
      simp [h1, h1']; rfl
    · have h1' : ¬ (s.data.drop s.pos).length < 2 := by simp; omega
      have hx16 := leNat_take2 (s.data.drop s.pos) (by omega)
      simp only [h1, h1', ite_false, bind, Except.bind]
      by_cases hbad : 2 ^ 15 ≤ leNat (List.take 2 (List.drop s.pos s.data))
      · have hs := (signed16_neg _ hx16).2 hbad
        simp only [hs, hbad, ite_true]
        rfl
      · have hs : ¬ (signed 16 (leNat (List.take 2 (List.drop s.pos s.data))) < 0 ∨
            signed 16 (leNat (List.take 2 (List.drop s.pos s.data))) > marshalBase) :=
          fun h => hbad ((signed16_neg _ hx16).1 h)
        have hv := signed16_val _ (by omega : leNat (List.take 2 (List.drop s.pos s.data)) < 2 ^ 15)
        simp only [hs, hbad, ite_false]
        rw [hv]
        by_cases hun : top = true ∧ leNat (List.take 2 (List.drop s.pos s.data)) = 0 ∧ r = 0
        · have hj' : j = cnt - 1 := by omega
          have hun' : top = true ∧ ((leNat (List.take 2 (List.drop s.pos s.data)) : Nat) : Int) = 0 ∧
              j = cnt - 1 := ⟨hun.1, by simp [hun.2.1], hj'⟩
          simp only [hun, hun', ite_true]
          rfl
        · have hun' : ¬ (top = true ∧ ((leNat (List.take 2 (List.drop s.pos s.data)) : Nat) : Int) = 0 ∧
              j = cnt - 1) := by
            rintro ⟨h1, h2, h3⟩
            exact hun ⟨h1, by omega, by omega⟩
          simp only [hun, hun', ite_false]
          have := ih (j + 1) (d + (leNat (List.take 2 (List.drop s.pos s.data))) * 2 ^ (15 * j))
            { s with pos := s.pos + 2 } (by omega)
          show (digitShorts top cnt r (j + 1) _).run _ = _
          rw [Int.toNat_natCast, this]
          have hun2 : ¬ (top = true ∧ r = 0 ∧ leNat (List.take 2 (List.drop s.pos s.data)) = 0) :=
            fun h => hun ⟨h.1, h.2.2, h.2.1⟩
          simp only [hun2, ite_false, List.drop_drop]
          cases hm : shortsSpec s.readable top r (List.drop (s.pos + 2) s.data) with
          | error e => rfl
          | ok ms =>
            simp only [val15, Nat.add_assoc]
            rw [show s.pos + (2 + 2 * r) = s.pos + 2 * (r + 1) by omega]

theorem bind_cons_run (m : RM (List Nat)) (c : Nat) (s : RSt) :
    (StateT.bind m fun ds => (pure (c :: ds) : RM (List Nat))).run s =
      match m.run s with
      | .ok (ds, s') => .ok (c :: ds, s')
      | .error e => .error e := by
  show (m s >>= fun p => (pure (c :: p.1) : RM (List Nat)) p.2) =
    (match m s with
      | .ok (ds, s') => .ok (c :: ds, s')
      | .error e => .error e)
  cases m s with
  | error e => rfl
  | ok p => rfl

theorem lowDigits_run (k : Nat) : ∀ s : RSt, (lowDigits k).run s =
    match shortsSpec s.readable false (2 * k) (s.data.drop s.pos) with
    | .ok ms => .ok (pairVals ms, { s with pos := s.pos + 4 * k })
    | .error e => .error e := by
  induction k with
  | zero => intro s; simp [lowDigits, shortsSpec, pairVals]; rfl
  | succ k ih =>
    intro s
    rw [lowDigits, StateT.run_bind, digitShorts_run false marshalRatio marshalRatio 0 0 s (by simp)]
    rw [show 2 * (k + 1) = marshalRatio + 2 * k by simp [marshalRatio]; omega,
      shortsSpec_add s.readable false marshalRatio (2 * k) (Or.inl rfl)]
    cases h1 : shortsSpec s.readable false marshalRatio (s.data.drop s.pos) with
    | error e => rfl
    | ok m1 =>
      have hl := shortsSpec_len _ _ _ _ _ h1
      match m1, hl with
      | [a, b], _ =>
        simp only [bind, Except.bind]
        rw [bind_cons_run, ih]
        simp only [List.drop_drop, marshalRatio]
        cases h2 : shortsSpec s.readable false (2 * k) (List.drop (s.pos + 2 * 2) s.data) with
        | error e => rfl
        | ok m2 =>
          simp [pairVals, val15, Nat.add_assoc]
          rw [show s.pos + 2 * 2 = s.pos + 4 by omega] at *
          omega

theorem statebind_run {α β : Type} (m : RM α) (f : α → RM β) (s : RSt) :
    (StateT.bind m f).run s = (m.run s >>= fun p => (f p.1).run p.2) := rfl

theorem rPyLong_spec (s : RSt) :
    rPyLong.run s = match longSpec s.readable (s.data.drop s.pos) with
      | .ok (v, c) => .ok (v, { s with pos := s.pos + c })
      | .error e => .error e := by
  unfold rPyLong
  rw [StateT.run_bind, rLong_run]
  by_cases h4 : s.data.length - s.pos < 4
  · have h4' : (s.data.drop s.pos).length < 4 := by simp; omega
    simp [h4, longSpec, h4']; rfl
  · have h4' : ¬ (s.data.drop s.pos).length < 4 := by simp; omega
    simp only [h4, ite_false, bind, Except.bind]
    unfold longSpec
    simp only [h4', ite_false]
    generalize hn : signed 32 (leNat (List.take 4 (List.drop s.pos s.data))) = n
    by_cases hr : n < -size32Max ∨ n > size32Max
    · simp only [hr, ite_true]; rfl
    · simp only [hr, ite_false]
      by_cases hz : n = 0
      · subst hz
        have e1 : (1 + (-1 : Int).tdiv (marshalRatio : Int)).toNat - 1 = 0 := by decide
        have e2 : (1 + (-1 : Int).tmod (marshalRatio : Int)).toNat = 0 := by decide
        simp only [Int.natAbs_zero, Int.ofNat_zero, Int.zero_sub]
        rw [e1, e2]
        rfl
      · obtain ⟨q, t, ht1, ht2, hqt, e1, e2⟩ : ∃ q t : Nat, 1 ≤ t ∧ t ≤ 2 ∧ n.natAbs = 2 * q + t ∧
            (1 + Int.tdiv ((n.natAbs : Int) - 1) (marshalRatio : Int)).toNat - 1 = q ∧
            (1 + Int.tmod ((n.natAbs : Int) - 1) (marshalRatio : Int)).toNat = t := by
          refine ⟨(n.natAbs - 1) / 2, 1 + (n.natAbs - 1) % 2, by omega, by omega, by omega, ?_, ?_⟩
          · simp only [marshalRatio]; rw [Int.tdiv_eq_ediv_of_nonneg (by omega)]; omega
          · simp only [marshalRatio]; rw [Int.tmod_eq_emod_of_nonneg (by omega)]; omega
        rw [e1, e2, hqt, statebind_run, lowDigits_run]
        simp only [List.drop_drop]
        rw [shortsSpec_add s.readable true (2 * q) t (Or.inr ht1)]
        cases hA : shortsSpec s.readable false (2 * q) (List.drop (s.pos + 4) s.data) with
        | error e => rfl
        | ok m1 =>
          have hl := shortsSpec_len _ _ _ _ _ hA
          simp only [bind, Except.bind]
          rw [statebind_run, digitShorts_run true t t 0 0 _ (by omega)]
          simp only [List.drop_drop]
          rw [show 2 * (2 * q) = 4 * q by omega]
          cases hB : shortsSpec s.readable true t (List.drop (s.pos + 4 + 4 * q) s.data) with
          | error e => rfl
          | ok m2 =>
            have hv : digitsValue (pairVals m1 ++ [0 + val15 m2 0]) = val15 (m1 ++ m2) 0 := by
              rw [digitsValue_pairs m1 _ (by omega), val15_append, hl, Nat.zero_add]
            simp only [bind, Except.bind, hv]
            rw [show s.pos + 4 + 4 * q + 2 * t = s.pos + (4 + 2 * (2 * q + t)) by omega]
            rfl

theorem shortsSpec_valid (rd : Bool) (ds : List Nat) (hlt : ∀ a ∈ ds, a < 2 ^ 15) (tail : List Nat) :
    shortsSpec rd false ds.length (ds.flatMap shortLE ++ tail) = .ok ds := by
  induction ds with
  | nil => rfl
  | cons a as ih =>
    have ha := hlt a (by simp)
    have hrest := ih (fun b hb => hlt b (by simp [hb]))
    rw [List.length_cons, shortsSpec.eq_2]
    have hl : ¬ ((a :: as).flatMap shortLE ++ tail).length < 2 := by simp [shortLE]
    have ht : (((a :: as).flatMap shortLE ++ tail).take 2) = shortLE a := by
      simp [shortLE]
    have hd : (((a :: as).flatMap shortLE ++ tail).drop 2) = as.flatMap shortLE ++ tail := by
      simp [shortLE]
    rw [ht, hd, leNat_shortLE a (by omega)]
    simp only [hl, ite_false, show ¬ (2 ^ 15 ≤ a) by omega, hrest]
    simp

theorem longSpec_head (rd : Bool) (x : Int) (h1 : -(2 ^ 31) ≤ x) (h2 : x < 2 ^ 31) (rest : List Nat) :
    longSpec rd (longLE x ++ rest) =
      if x < -size32Max ∨ x > size32Max then
        .error (.valueError "bad marshal data (long size out of range)")
      else
        match shortsSpec rd true x.natAbs rest with
        | .error e => .error e
        | .ok ms => .ok (if x < 0 then -(val15 ms 0 : Int) else (val15 ms 0 : Int), 4 + 2 * x.natAbs) := by
  have hlen : (longLE x).length = 4 := by simp [longLE]
  have e : signed 32 (leNat (longLE x)) = x := by
    simp only [leNat, longLE, signed]; omega
  unfold longSpec
  rw [if_neg (by simp [hlen])]
  simp only [List.take_left' hlen, List.drop_left' hlen, e, size32Max]
  rfl

theorem flat_length (ds : List Nat) : (ds.flatMap shortLE).length = 2 * ds.length := by
  induction ds with
  | nil => rfl
  | cons a as ih => simp [shortLE] at ih ⊢; omega

theorem spec_after_valid (rd last : Bool) (ds : List Nat) (hlt : ∀ a ∈ ds, a < 2 ^ 15)
    (X : List Nat) :
    shortsSpec rd last (ds.length + 1) (ds.flatMap shortLE ++ X) =
      match shortsSpec rd last 1 X with
      | .error e => .error e
      | .ok m2 => .ok (ds ++ m2) := by
  rw [shortsSpec_add rd last ds.length 1 (Or.inr (Nat.le_refl 1)), shortsSpec_valid rd ds hlt X,
    List.drop_left' (by rw [flat_length])]

theorem shortsSpec_one_bad (rd last : Bool) (bad : Nat) (rest : List Nat) (hb1 : 2 ^ 15 ≤ bad)
    (hb2 : bad < 2 ^ 16) : shortsSpec rd last 1 (shortLE bad ++ rest) =
      .error (.valueError "bad marshal data (digit out of range in long)") := by
  have ht : (shortLE bad ++ rest).take 2 = shortLE bad := by simp [shortLE]
  have hn : leNat (shortLE bad) = bad := leNat_shortLE bad hb2
  rw [shortsSpec.eq_2, ht, hn]
  simp [shortLE, hb1]
  intro h; omega

theorem shortsSpec_one_zero (rd : Bool) (rest : List Nat) :
    shortsSpec rd true 1 (shortLE 0 ++ rest) =
      .error (.valueError "bad marshal data (unnormalized long data)") := by
  have ht : (shortLE 0 ++ rest).take 2 = shortLE 0 := by simp [shortLE]
  have hn : leNat (shortLE 0) = 0 := leNat_shortLE 0 (by omega)
  rw [shortsSpec.eq_2, ht, hn]
  simp [shortLE]
  intro h; omega

/-- **`r_PyLong` reads a count and that many shorts, and rejects bad data exactly as C does.**
For every reader state (position, buffer, whether it is a file), the model of `r_PyLong`
(through `_w_digits32`'s grouping into 30-bit digits) gives what the flat loop `longSpec` gives:
the same value, the same new position, the same exception.
The exceptions, in the order they are tried: `EOFError` for a short buffer at the count or at
any short; `ValueError "bad marshal data (long size out of range)"` for a count of `-2 ^ 31`
(the only 32-bit count beyond `SIZE32_MAX`); `"digit out of range in long"` for a short with
its top bit set; `"unnormalized long data"` for a zero last short.
Spelled out: (a) the count `-2 ^ 31` is the size error whatever follows; (b) after `k` valid
shorts, a short of `0x8000` or more is the digit error; (c) after `k` valid shorts, a zero short
that is the last of `k + 1` is the unnormalized error, for either sign. -/
def RPyLongErrors : Prop :=
  (∀ s : RSt, rPyLong.run s = match longSpec s.readable (s.data.drop s.pos) with
      | .ok (v, c) => .ok (v, { s with pos := s.pos + c })
      | .error e => .error e) ∧
  (∀ (s : RSt) (rest : List Nat), s.data.drop s.pos = longLE (-(2 ^ 31)) ++ rest →
      rPyLong.run s = .error (.valueError "bad marshal data (long size out of range)")) ∧
  (∀ (s : RSt) (ds : List Nat) (bad : Nat) (neg : Bool) (rest : List Nat),
      (∀ a ∈ ds, a < 2 ^ 15) → 2 ^ 15 ≤ bad → bad < 2 ^ 16 → ds.length + 1 ≤ 2 ^ 31 - 1 →
      s.data.drop s.pos = longLE (if neg then -((ds.length + 1 : Nat) : Int) else (ds.length + 1 : Nat))
        ++ ds.flatMap shortLE ++ shortLE bad ++ rest →
      rPyLong.run s = .error (.valueError "bad marshal data (digit out of range in long)")) ∧
  (∀ (s : RSt) (ds : List Nat) (neg : Bool) (rest : List Nat),
      (∀ a ∈ ds, a < 2 ^ 15) → ds.length + 1 ≤ 2 ^ 31 - 1 →
      s.data.drop s.pos = longLE (if neg then -((ds.length + 1 : Nat) : Int) else (ds.length + 1 : Nat))
        ++ ds.flatMap shortLE ++ shortLE 0 ++ rest →
      rPyLong.run s = .error (.valueError "bad marshal data (unnormalized long data)"))

theorem rPyLongErrors_proven : RPyLongErrors := by
  refine ⟨rPyLong_spec, ?_, ?_, ?_⟩
  · intro s rest hs
    rw [rPyLong_spec, hs, longSpec_head _ _ (by omega) (by omega)]
    simp [size32Max]
  · intro s ds bad neg rest hds hb1 hb2 hn hs
    simp only [List.append_assoc] at hs
    have hna : (if neg then -((ds.length + 1 : Nat) : Int) else ((ds.length + 1 : Nat) : Int)).natAbs
        = ds.length + 1 := by split <;> omega
    rw [rPyLong_spec, hs, longSpec_head _ _ (by split <;> omega) (by split <;> omega), if_neg (by
      simp only [size32Max]; split <;> omega), hna, spec_after_valid _ _ ds hds,
      shortsSpec_one_bad _ _ bad rest hb1 hb2]
  · intro s ds neg rest hds hn hs
    simp only [List.append_assoc] at hs
    have hna : (if neg then -((ds.length + 1 : Nat) : Int) else ((ds.length + 1 : Nat) : Int)).natAbs
        = ds.length + 1 := by split <;> omega
    rw [rPyLong_spec, hs, longSpec_head _ _ (by split <;> omega) (by split <;> omega), if_neg (by
      simp only [size32Max]; split <;> omega), hna, spec_after_valid _ _ ds hds,
      shortsSpec_one_zero _ rest]

end PyLean.Pickle.Marshal
