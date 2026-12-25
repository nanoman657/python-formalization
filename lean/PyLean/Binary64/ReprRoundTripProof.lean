import PyLean.Binary64.DtoaShortestProof
import PyLean.Binary64.StrtodProof
import PyLean.Binary64.DtoaProps

/-!
# Proof of `ReprRoundTrip` (`float-repr-roundtrip`)

For every finite `x : F64`, `float_repr x = some r` and `PyFloat_FromString (.bytes r) = .ok x`.
Composes `dtoaShortestRoundTrip_proven` (mode-0 shortest digits round-trip to `x.abs`) with
`strtodCorrectlyRounded_proven` (`_Py_dg_strtod` rounds any valid decimal string to `ofRat`).
-/

namespace PyLean.Binary64

open scoped Classical

/-! ## 0. Small self-contained `List` and `F64` helpers -/

private theorem getLast!_single (a : Nat) : ([a] : List Nat).getLast! = a := rfl

private theorem getLast!_cons2 (a b : Nat) (l : List Nat) :
    (a :: b :: l).getLast! = (b :: l).getLast! := rfl

private theorem getLast!_append_ne : ∀ (l₁ l₂ : List Nat), l₂ ≠ [] →
    (l₁ ++ l₂).getLast! = l₂.getLast!
  | [], _, _ => rfl
  | [_], b :: bs, _ => rfl
  | _ :: a₂ :: as, b :: bs, h => getLast!_append_ne (a₂ :: as) (b :: bs) h

private theorem getLast?_append_ne : ∀ (l₁ l₂ : List Nat), l₂ ≠ [] →
    (l₁ ++ l₂).getLast? = l₂.getLast?
  | [], _, _ => rfl
  | [_], b :: bs, _ => rfl
  | _ :: a₂ :: as, b :: bs, h => getLast?_append_ne (a₂ :: as) (b :: bs) h

private theorem dropLast_append_ne : ∀ (l₁ l₂ : List Nat), l₂ ≠ [] →
    (l₁ ++ l₂).dropLast = l₁ ++ l₂.dropLast
  | [], _, _ => rfl
  | a :: as, b :: bs, h => by
    cases as with
    | nil => rfl
    | cons a₂ as₂ =>
      simp only [List.cons_append, List.dropLast_cons_cons]
      exact congrArg (a :: ·) (dropLast_append_ne (a₂ :: as₂) (b :: bs) h)

private theorem mem_of_getLast?_eq : ∀ {l : List Nat} {x : Nat}, l.getLast? = some x → x ∈ l
  | [], _, h => by cases h
  | [a], _, h => by simp only [List.getLast?_singleton, Option.some.injEq] at h; subst h; exact List.mem_cons_self
  | a :: b :: bs, x, h => by
    simp only [List.getLast?_cons_cons] at h
    exact List.mem_cons_of_mem a (mem_of_getLast?_eq h)

private theorem ne_nil_of_len_pos {l : List Nat} (h : 1 ≤ l.length) : l ≠ [] := by
  cases l with
  | nil => simp at h
  | cons _ _ => exact List.cons_ne_nil _ _

private theorem len_pos_of_ne_nil {l : List Nat} (h : l ≠ []) : 1 ≤ l.length := by
  cases l with
  | nil => exact absurd rfl h
  | cons _ _ => simp

private theorem contains_false_of_forall : ∀ {l : List Nat} {x : Nat}, (∀ c ∈ l, c ≠ x) → l.contains x = false
  | [], _, _ => rfl
  | a :: as, x, h => by
    simp only [List.contains_cons, Bool.or_eq_false_iff, beq_eq_false_iff_ne]
    exact ⟨(h a List.mem_cons_self).symm, contains_false_of_forall (fun c hc => h c (List.mem_cons_of_mem a hc))⟩

private theorem mem_of_mem_takeWhile {p : Nat → Bool} :
    ∀ {l : List Nat} {c : Nat}, c ∈ l.takeWhile p → c ∈ l
  | [], _, h => by simp at h
  | a :: as, c, h => by
    simp only [List.takeWhile_cons] at h
    cases hp : p a
    · simp [hp] at h
    · simp only [hp, ↓reduceIte, List.mem_cons] at h
      rcases h with rfl | hc
      · exact List.mem_cons_self
      · exact List.mem_cons_of_mem a (mem_of_mem_takeWhile hc)

private theorem abs_of_sign_false {x : F64} (hs : x.sign = false) : x.abs = x := by
  unfold F64.abs; rw [hs]; rfl

private theorem abs_abs (x : F64) : x.abs.abs = x.abs :=
  abs_of_sign_false (abs_fields x).1

private theorem neg_neg (x : F64) : x.neg.neg = x := by
  apply F64.ext
  unfold F64.neg
  have hlt := x.isLt
  by_cases h : 2 ^ 63 ≤ x.bits
  · rw [ite_eq_left h]
    have hb : (F64.ofBits (x.bits - 2 ^ 63)).bits = x.bits - 2 ^ 63 := by
      unfold F64.ofBits; exact Nat.mod_eq_of_lt (by omega)
    rw [hb, ite_eq_right (by omega : ¬(2 ^ 63 ≤ x.bits - 2 ^ 63)),
      show x.bits - 2 ^ 63 + 2 ^ 63 = x.bits by omega]
    unfold F64.ofBits; exact Nat.mod_eq_of_lt hlt
  · rw [ite_eq_right h]
    have hb : (F64.ofBits (x.bits + 2 ^ 63)).bits = x.bits + 2 ^ 63 := by
      unfold F64.ofBits; exact Nat.mod_eq_of_lt (by omega)
    rw [hb, ite_eq_left (by omega : 2 ^ 63 ≤ x.bits + 2 ^ 63),
      show x.bits + 2 ^ 63 - 2 ^ 63 = x.bits by omega]
    unfold F64.ofBits; exact Nat.mod_eq_of_lt hlt

private theorem abs_neg_restore (x : F64) : (if x.sign then x.abs.neg else x.abs) = x := by
  cases hs : x.sign
  · simp only [Bool.false_eq_true, ↓reduceIte]; exact abs_of_sign_false hs
  · simp only [↓reduceIte]; unfold F64.abs; rw [hs]; simp only [↓reduceIte]; exact neg_neg x

/-! ## 1. Well-formedness of `_Py_dg_dtoa x 0 0` and sign symmetry -/

private theorem bumpUp_wf : ∀ (s : List Nat) (k : Int),
    (∀ c ∈ s, isDigit c = true) →
    (s ≠ [] → 49 ≤ s.getLast!) →
    let r := bumpUp s k
    1 ≤ r.1.length ∧ r.1.length ≤ s.length + 1 ∧
    (∀ c ∈ r.1, isDigit c = true) ∧
    49 ≤ r.1.getLast! ∧ (r.2 = k ∨ r.2 = k + 1)
  | [], k, _, _ => by
    dsimp only [bumpUp]
    rw [getLast!_single]
    refine ⟨by decide, by decide, ?_, by decide, Or.inr rfl⟩
    intro c hc; simp only [List.mem_singleton] at hc; subst hc; decide
  | d :: ds, k, hdig, hlast => by
    unfold bumpUp
    have hd : isDigit d = true := hdig d List.mem_cons_self
    have hds : ∀ c ∈ ds, isDigit c = true := fun c hc => hdig c (List.mem_cons_of_mem d hc)
    simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at hd
    by_cases h57 : d = 57
    · rw [ite_eq_left (beq_iff_eq.2 h57)]
      cases ds with
      | nil =>
        dsimp only
        rw [getLast!_single]
        refine ⟨by decide, by simp, ?_, by decide, Or.inr rfl⟩
        intro c hc; simp only [List.mem_singleton] at hc; subst hc; decide
      | cons d2 ds2 =>
        have hlast' : (d2 :: ds2) ≠ [] → 49 ≤ (d2 :: ds2).getLast! := by
          intro _; have h1 := hlast (List.cons_ne_nil _ _)
          rwa [getLast!_cons2] at h1
        have ih := bumpUp_wf (d2 :: ds2) k hds hlast'
        dsimp only at ih ⊢
        refine ⟨ih.1, by simp only [List.length_cons] at ih ⊢; omega, ih.2.2.1, ih.2.2.2.1, ih.2.2.2.2⟩
    · rw [ite_eq_right (by rw [beq_eq_false_iff_ne.2 h57]; decide)]
      refine ⟨by simp, by simp, ?_, ?_, Or.inl rfl⟩
      · intro c hc
        rcases List.mem_cons.1 hc with rfl | hc'
        · simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq]; omega
        · exact hds c hc'
      · cases ds with
        | nil => rw [getLast!_single]; omega
        | cons d2 ds2 =>
          have h1 := hlast (List.cons_ne_nil _ _)
          rw [getLast!_cons2] at h1 ⊢; exact h1

private theorem smallIntDigits_mode0_wf {k : Nat} (hk : k ≤ 14) :
    ∀ (fuel i : Nat) (u : F64) (m : Nat) (s : List Nat),
      1 ≤ i → u.isFinite = true → u.toRat = (m : Rat) → m < 10 * 10 ^ k →
      (s = [] → 10 ^ k ≤ m) →
      (∀ c ∈ s, isDigit c = true) →
      (s ≠ [] → 49 ≤ s.getLast!) →
      (1 ≤ fuel ∨ s ≠ []) →
      let r := smallIntDigits (tens k) (-1) fuel i u s (k : Int)
      1 ≤ r.1.length ∧ r.1.length ≤ s.length + fuel ∧
      (∀ c ∈ r.1, isDigit c = true) ∧
      49 ≤ r.1.getLast! ∧ r.2 = (k : Int)
  | 0, _, _, _, s, _, _, _, _, _, hdig, hlast, hne => by
    rcases hne with h | hs
    · omega
    · dsimp only [smallIntDigits]; rw [Nat.add_zero]
      exact ⟨len_pos_of_ne_nil hs, Nat.le_refl _, hdig, hlast hs, rfl⟩
  | fuel + 1, i, u, m, s, hi, huf, hur, hmlt, hfirst, hdig, hlast, _ => by
    unfold smallIntDigits
    obtain ⟨hq_lt, hrm, hdiv_trunc, hu1f, hu1r, hu1z_iff, hmul⟩ := smallIntDigits_step hk huf hur hmlt
    have hq_nat : ((m / 10 ^ k : Nat) : Int).toNat = m / 10 ^ k := Int.toNat_natCast _
    rw [hdiv_trunc]; dsimp only; rw [hq_nat]
    have hdig_q : isDigit (48 + m / 10 ^ k) = true := by
      simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq]; omega
    let s' := (48 + m / 10 ^ k) :: s
    have hs'_dig : ∀ c ∈ s', isDigit c = true := fun c hc => by
      rcases List.mem_cons.1 hc with rfl | hc'
      · exact hdig_q
      · exact hdig c hc'
    have hs'_last : 49 ≤ s'.getLast! := by
      cases hs : s with
      | nil =>
        have hm_ge := hfirst hs
        have hq_ge : 1 ≤ m / 10 ^ k := Nat.div_pos hm_ge (Nat.pow_pos (by decide))
        dsimp only [s']; rw [hs, getLast!_single]; omega
      | cons a as =>
        have h1 := hlast (by rw [hs]; exact List.cons_ne_nil _ _)
        dsimp only [s']; rw [hs] at h1 ⊢; rw [getLast!_cons2]; exact h1
    by_cases hz : (F64.sub u (F64.mul (F64.ofInt ((m / 10 ^ k : Nat) : Int)) (tens k))).isZero = true
    · rw [ite_eq_left hz]
      exact ⟨by simp [s'], by simp [s'], hs'_dig, hs'_last, rfl⟩
    · rw [ite_eq_right hz]
      have hrem_nz : m % 10 ^ k ≠ 0 := fun h0 => hz (hu1z_iff.2 h0)
      have hmul' := hmul hrem_nz
      have hne_i : ((i : Int) == -1) = false := beq_eq_false_iff_ne.2 (by omega)
      rw [ite_eq_right (by rw [hne_i]; decide)]
      have hmlt' : 10 * (m % 10 ^ k) < 10 * 10 ^ k :=
        Nat.mul_lt_mul_of_pos_left hrm (by decide)
      have ih := smallIntDigits_mode0_wf hk fuel (i + 1) _ (10 * (m % 10 ^ k)) s'
        (by omega) hmul'.1 (by rw [hmul'.2, Nat.mul_comm]) hmlt' (fun h => by dsimp only [s'] at h; cases h) hs'_dig (fun _ => hs'_last)
        (Or.inr (List.cons_ne_nil _ _))
      dsimp only at ih
      refine ⟨ih.1, ?_, ih.2.2.1, ih.2.2.2.1, ih.2.2.2.2⟩
      simp only [s', List.length_cons] at ih; omega

private theorem shortestDigits_wf {S : Bigint} {even : Bool}
    (hSn : Normal S) (hSlo : 2 ^ 27 ≤ S.top) (hShi : S.top < 2 ^ 28) :
    ∀ (fuel : Nat) (b0 mlo mhi : Bigint) (s : List Nat) (k : Int) (r : List Nat × Int),
      Normal b0 → b0.val < 10 * S.val →
      (s = [] → S.val ≤ b0.val) →
      (∀ c ∈ s, isDigit c = true) →
      (s ≠ [] → 49 ≤ s.getLast!) →
      shortestDigits S even fuel b0 mlo mhi s k = some r →
      1 ≤ r.1.length ∧ r.1.length ≤ s.length + fuel + 1 ∧
      (∀ c ∈ r.1, isDigit c = true) ∧
      49 ≤ r.1.getLast! ∧ (r.2 = k ∨ r.2 = k + 1)
  | 0, _, _, _, _, _, _, _, _, _, _, _, h => by unfold shortestDigits at h; cases h
  | fuel + 1, b0, mlo, mhi, s, k, r, hb0n, hblt, hfirst, hdig, hlast, h => by
    unfold shortestDigits at h
    have hqr := quorem_normal hb0n hSn hblt hSlo hShi
    dsimp only at hqr
    generalize hqr_eq : quorem b0 S = qr at hqr h
    obtain ⟨q, b⟩ := qr
    dsimp only at hqr h
    obtain ⟨hval_eq, hrem_lt, hq_lt, hrem_n⟩ := hqr
    have hdig_q : isDigit (q + 48) = true := by
      simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq]; omega
    have hdig_q1 : q + 48 ≠ 57 → isDigit (q + 48 + 1) = true := fun hne => by
      simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq]; omega
    have hlast_cons : ∀ (d : Nat), (s = [] → 49 ≤ d) → 49 ≤ (d :: s).getLast! := fun d hd => by
      cases hs : s with
      | nil => rw [getLast!_single]; exact hd hs
      | cons a as =>
        have h1 := hlast (by rw [hs]; exact List.cons_ne_nil _ _)
        rw [hs] at h1; rw [getLast!_cons2]; exact h1
    have hq_first : s = [] → 1 ≤ q := fun hs => by
      have hge := hfirst hs
      by_cases hq0 : q = 0
      · rw [hq0, Nat.zero_mul, Nat.zero_add] at hval_eq; omega
      · omega
    have hround9 : ∀ (h_eq : some (bumpUp (57 :: s) k) = some r),
        1 ≤ r.1.length ∧ r.1.length ≤ s.length + (fuel + 1) + 1 ∧
        (∀ c ∈ r.1, isDigit c = true) ∧ 49 ≤ r.1.getLast! ∧ (r.2 = k ∨ r.2 = k + 1) := by
      intro h_eq; have hr := Option.some.inj h_eq; subst hr
      have hb := bumpUp_wf (57 :: s) k
        (fun c hc => by rcases List.mem_cons.1 hc with rfl | hc'; decide; exact hdig c hc')
        (fun _ => hlast_cons 57 (fun _ => by decide))
      dsimp only at hb
      exact ⟨hb.1, by simp only [List.length_cons] at hb; omega, hb.2.2.1, hb.2.2.2.1, hb.2.2.2.2⟩
    have hcons_q : ∀ (h_eq : some ((q + 48) :: s, k) = some r),
        1 ≤ r.1.length ∧ r.1.length ≤ s.length + (fuel + 1) + 1 ∧
        (∀ c ∈ r.1, isDigit c = true) ∧ 49 ≤ r.1.getLast! ∧ (r.2 = k ∨ r.2 = k + 1) := by
      intro h_eq; have hr := Option.some.inj h_eq; subst hr
      refine ⟨by simp, by simp only [List.length_cons]; omega, fun c hc => ?_,
        hlast_cons _ (fun hs => by have := hq_first hs; omega), Or.inl rfl⟩
      rcases List.mem_cons.1 hc with rfl | hc'
      · exact hdig_q
      · exact hdig c hc'
    have hcons_q1 : q + 48 ≠ 57 → ∀ (h_eq : some ((q + 48 + 1) :: s, k) = some r),
        1 ≤ r.1.length ∧ r.1.length ≤ s.length + (fuel + 1) + 1 ∧
        (∀ c ∈ r.1, isDigit c = true) ∧ 49 ≤ r.1.getLast! ∧ (r.2 = k ∨ r.2 = k + 1) := by
      intro hne h_eq; have hr := Option.some.inj h_eq; subst hr
      refine ⟨by simp, by simp only [List.length_cons]; omega, fun c hc => ?_,
        hlast_cons _ (fun _ => by omega), Or.inl rfl⟩
      rcases List.mem_cons.1 hc with rfl | hc'
      · exact hdig_q1 hne
      · exact hdig c hc'
    generalize hj1_eq : (if (diff S mhi).sign = true then (1 : Int) else cmp b (diff S mhi)) = j1 at h
    split at h
    · split at h
      · exact hround9 h
      · rename_i hne57
        have hne : q + 48 ≠ 57 := fun heq => hne57 (beq_iff_eq.2 heq)
        by_cases hjp : 0 < cmp b mlo
        · rw [ite_eq_left hjp] at h; exact hcons_q1 hne h
        · rw [ite_eq_right hjp] at h; exact hcons_q h
    · split at h
      · split at h
        · exact hcons_q h
        · split at h
          · split at h
            · split at h
              · exact hround9 h
              · rename_i hne57; exact hcons_q1 (fun heq => hne57 (beq_iff_eq.2 heq)) h
            · exact hcons_q h
          · exact hcons_q h
      · split at h
        · split at h
          · exact hround9 h
          · rename_i hne57; exact hcons_q1 (fun heq => hne57 (beq_iff_eq.2 heq)) h
        · have hb10_n : Normal (multadd b 10 0) := multadd_normal hrem_n (by decide) (by decide) (by decide)
          have hb10_lt : (multadd b 10 0).val < 10 * S.val := by
            rw [multadd_val, Nat.add_zero, Nat.mul_comm 10 S.val]
            exact Nat.mul_lt_mul_of_pos_right hrem_lt (by decide : 0 < 10)
          have hs'_dig : ∀ c ∈ (q + 48) :: s, isDigit c = true := fun c hc => by
            rcases List.mem_cons.1 hc with rfl | hc'; exact hdig_q; exact hdig c hc'
          have hs'_last : 49 ≤ ((q + 48) :: s).getLast! := hlast_cons _ (fun hs => by have := hq_first hs; omega)
          have ih := shortestDigits_wf hSn hSlo hShi fuel _ _ _ ((q + 48) :: s) k r
            hb10_n hb10_lt (fun hnil => by cases hnil) hs'_dig (fun _ => hs'_last) h
          refine ⟨ih.1, ?_, ih.2.2.1, ih.2.2.2.1, ih.2.2.2.2⟩
          simp only [List.length_cons] at ih; omega

private theorem dtoaBig_mode0_wf_setup {u : F64} {b0 : Bigint} {be : Int} {bbits : Nat}
    {denorm k_check : Bool} {b20 s20 : Int} {b5 s5 : Nat} {k0 ilim0 ilim1 ndigits : Int}
    (hf : u.isFinite = true) (hs : u.sign = false) (hz : u.isZero = false)
    (hb0_norm : Normal b0) (hb0_nz : b0.val ≠ 0)
    (hbe_lo : -1074 ≤ be) (hbb_lo : 1 ≤ bbits) (hbb_hi : bbits ≤ 53)
    (hb_lb : 2 ^ (bbits - 1) ≤ b0.val) (hb_ub : b0.val < 2 ^ bbits)
    (hb_val : (b0.val : Rat) * pw be = u.toRat)
    (hdenorm : denorm = decide (u.bexp = 0))
    (hpow_eq : (b0.val : Rat) * pw b20 * ((5 ^ b5 : Nat) : Rat) /
        (pw s20 * ((5 ^ s5 : Nat) : Rat)) = u.toRat / pow10Q k0)
    (hk0_lo : -324 ≤ k0) (hk0_hi : k0 ≤ 308)
    (hb5_hi : b5 ≤ 324) (hs5_hi : s5 ≤ 308)
    (hb20_nn : 0 ≤ b20) (hs20_nn : 0 ≤ s20)
    (hu_lo : pow10Q k0 * (1 / 4) ≤ u.toRat) (hu_hi : u.toRat < pow10Q (k0 + 1))
    (hkc_f : k_check = false → pow10Q k0 ≤ u.toRat) :
    ∃ (S1 b3 mlo mhi4 : Bigint) (k : Int),
      dtoaBig u 0 b0 be bbits denorm k_check b20 s20 b5 s5 k0 ilim0 ilim1 ndigits =
        shortestDigits S1 (word1 u % 2 == 0) 40 b3 mlo mhi4 [] k ∧
      Normal b3 ∧ Normal S1 ∧ 2 ^ 27 ≤ S1.top ∧ S1.top < 2 ^ 28 ∧
      S1.val ≤ b3.val ∧ b3.val < 10 * S1.val ∧ -325 ≤ k ∧ k ≤ 308 := by
  let i0 : Int := if denorm then be + ((Bias : Int) + (P - 1) - 1 + 1) else 1 + (P : Int) - bbits
  have hi0_s : i0 = be - u.lsbExp + 1 ∧ 1 ≤ i0 := by
    dsimp only [i0]; rw [hdenorm]
    exact dtoaBig_i0_eq hf hs hz hb_val hbe_lo hbb_lo hbb_hi hb_lb hb_ub
  let b21 : Int := b20 + i0
  let s21 : Int := s20 + i0
  let p2 : Int × Int × Int :=
    if (decide (0 < b20) && decide (0 < s21)) = true then
      let i := min b20 s21; (b21 - i, b20 - i, s21 - i)
    else (b21, b20, s21)
  have hp2_nn : 0 ≤ p2.1 ∧ 0 ≤ p2.2.1 ∧ 0 ≤ p2.2.2 := by
    dsimp only [p2]; split <;> simp only [Int.min_def] <;> (try split) <;> omega
  have hp2_diff : p2.1 - p2.2.2 = b20 - s20 := by
    dsimp only [p2]; split <;> simp only [Int.min_def] <;> (try split) <;> omega
  let p3 : Bigint × Bigint :=
    if 0 < b5 then
      let mh := pow5mult (i2b 1) b5
      (mult mh b0, mh)
    else (b0, i2b 1)
  have hb1_spec : Normal p3.1 ∧ p3.1.val = b0.val * 5 ^ b5 := by
    dsimp only [p3]
    by_cases h5 : 0 < b5
    · simp only [h5, ↓reduceIte]
      have h1n : Normal (i2b 1) := normal_i2b (by decide)
      have h1v : (i2b 1).val = 1 := s2bValue_proven.2 1
      have hmn : Normal (pow5mult (i2b 1) b5) := pow5mult_normal h1n (by omega)
      have hmv : (pow5mult (i2b 1) b5).val = 5 ^ b5 := by
        rw [pow5multValue_proven (i2b 1) b5 (by omega), h1v, Nat.one_mul]
      have hmnz : (pow5mult (i2b 1) b5).val ≠ 0 := by rw [hmv]; exact nat_pow_ne_zero (by decide) b5
      refine ⟨mult_normal hmn hb0_norm hmnz hb0_nz, ?_⟩
      rw [multValue_proven, hmv, Nat.mul_comm]
    · have hz5 : b5 = 0 := by omega
      subst hz5; simp [hb0_norm]
  let S0 : Bigint := if 0 < s5 then pow5mult (i2b 1) s5 else i2b 1
  have hS0_spec : Normal S0 ∧ S0.val = 5 ^ s5 := by
    dsimp only [S0]
    by_cases h5 : 0 < s5
    · simp only [h5, ↓reduceIte]
      have h1n : Normal (i2b 1) := normal_i2b (by decide)
      have h1v : (i2b 1).val = 1 := s2bValue_proven.2 1
      refine ⟨pow5mult_normal h1n (by omega), ?_⟩
      rw [pow5multValue_proven (i2b 1) s5 (by omega), h1v, Nat.one_mul]
    · have hz5 : s5 = 0 := by omega
      subst hz5; simp [normal_i2b (by decide : 1 < 2 ^ 32), s2bValue_proven.2 1]
  have hS0_nz : S0.val ≠ 0 := by rw [hS0_spec.2]; exact nat_pow_ne_zero (by decide) s5
  have hb1_nz : p3.1.val ≠ 0 := by rw [hb1_spec.2]; exact Nat.mul_ne_zero hb0_nz (nat_pow_ne_zero (by decide) b5)
  let spec_case : Bool :=
    word1 u == 0 && (word0 u &&& Bndry_mask) == 0 && (word0 u &&& (Exp_mask &&& 0xffefffff)) != 0
  let b23 : Int := if spec_case then p2.1 + 1 else p2.1
  let s23 : Int := if spec_case then p2.2.2 + 1 else p2.2.2
  have hs23_nn : 0 ≤ s23 := by dsimp only [s23]; split <;> omega
  have hb23_nn : 0 ≤ b23 := by dsimp only [b23]; split <;> omega
  have h23_diff : b23 - s23 = b20 - s20 := by dsimp only [b23, s23]; split <;> omega
  let ii : Nat := dshift S0 s23
  let b2 : Bigint := if 0 < b23 + ii then lshift p3.1 (b23 + ii).toNat else p3.1
  let S1 : Bigint := if 0 < s23 + ii then lshift S0 (s23 + ii).toNat else S0
  have hS1_spec : Normal S1 ∧ 2 ^ 27 ≤ S1.top ∧ S1.top < 2 ^ 28 ∧ S1.val = S0.val * 2 ^ (s23 + ii).toNat := by
    have hdb := dshift_top_bounds hS0_spec.1 hS0_nz hs23_nn
    dsimp only [S1]
    by_cases hpos : 0 < s23 + ii
    · simp only [hpos, ↓reduceIte]
      exact ⟨lshift_normal hS0_spec.1 hS0_nz, hdb.1, hdb.2, lshiftValue_proven S0 _ hS0_spec.1.limbs⟩
    · have hz' : s23 + ii = 0 := by omega
      have hz_d : s23 + (dshift S0 s23 : Int) = 0 := hz'
      simp only [hz_d] at hdb
      simp only [hz', show ¬ (0 : Int) < 0 by decide, ↓reduceIte]
      have h0 : (0 : Int).toNat = 0 := rfl
      rw [h0] at hdb ⊢
      have heq : lshift S0 0 = S0 := by simp [lshift]
      rw [heq] at hdb
      exact ⟨hS0_spec.1, hdb.1, hdb.2, by simp⟩
  have hb2_spec : Normal b2 ∧ b2.val = p3.1.val * 2 ^ (b23 + ii).toNat := by
    dsimp only [b2]
    by_cases hpos : 0 < b23 + ii
    · simp only [hpos, ↓reduceIte]
      exact ⟨lshift_normal hb1_spec.1 hb1_nz, lshiftValue_proven p3.1 _ hb1_spec.1.limbs⟩
    · have hz' : b23 + ii = 0 := by omega
      simp only [hz', show ¬ (0 : Int) < 0 by decide, ↓reduceIte]
      exact ⟨hb1_spec.1, by simp⟩
  have hS1_nz : S1.val ≠ 0 := by
    rw [hS1_spec.2.2.2]; exact Nat.mul_ne_zero hS0_nz (nat_pow_ne_zero (by decide) _)
  have hmul_inv : ∀ (a b : Rat), a ≠ 0 → b ≠ 0 → (a * b)⁻¹ = a⁻¹ * b⁻¹ := fun a b ha hb =>
    Rat.inv_eq_of_mul_eq_one (by
      calc a * b * (a⁻¹ * b⁻¹) = a * (b * (b⁻¹ * a⁻¹)) := by rw [Rat.mul_assoc, Rat.mul_comm a⁻¹ b⁻¹]
        _ = a * ((b * b⁻¹) * a⁻¹) := by rw [← Rat.mul_assoc b]
        _ = a * a⁻¹ := by rw [Rat.mul_inv_cancel b hb, Rat.one_mul]
        _ = 1 := Rat.mul_inv_cancel a ha)
  have hratio_b2 : (b2.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q k0 := by
    rw [hb2_spec.2, hS1_spec.2.2.2, hb1_spec.2, hS0_spec.2, ← hpow_eq]
    rw [Rat.natCast_mul, Rat.natCast_mul, Rat.natCast_mul, ← pw_natCast, ← pw_natCast]
    have h1 : pw ((b23 + ii).toNat : Int) / pw ((s23 + ii).toNat : Int) = pw b20 / pw s20 := by
      rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add]
      exact congrArg pw (by omega)
    have h5ne : ((5 ^ s5 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
    simp only [Rat.div_def] at h1 ⊢
    have hi1 := hmul_inv (pw ((s23 + ii).toNat : Int)) ((5 ^ s5 : Nat) : Rat) (pw_ne _) h5ne
    have hi2 := hmul_inv (pw s20) ((5 ^ s5 : Nat) : Rat) (pw_ne _) h5ne
    rw [Rat.mul_comm ((5 ^ s5 : Nat) : Rat) (pw ((s23 + ii).toNat : Int)), hi1, hi2]
    calc (b0.val : Rat) * ((5 ^ b5 : Nat) : Rat) * pw ((b23 + ii).toNat : Int) *
            ((pw ((s23 + ii).toNat : Int))⁻¹ * ((5 ^ s5 : Nat) : Rat)⁻¹)
        = (b0.val : Rat) * ((5 ^ b5 : Nat) : Rat) *
            (pw ((b23 + ii).toNat : Int) * (pw ((s23 + ii).toNat : Int))⁻¹) *
            ((5 ^ s5 : Nat) : Rat)⁻¹ := by simp [Rat.mul_assoc]
      _ = (b0.val : Rat) * ((5 ^ b5 : Nat) : Rat) *
            (pw b20 * (pw s20)⁻¹) * ((5 ^ s5 : Nat) : Rat)⁻¹ := by rw [h1]
      _ = (b0.val : Rat) * pw b20 * ((5 ^ b5 : Nat) : Rat) *
            ((pw s20)⁻¹ * ((5 ^ s5 : Nat) : Rat)⁻¹) := by
          simp only [Rat.mul_assoc]
          rw [← Rat.mul_assoc ((5 ^ b5 : Nat) : Rat) (pw b20),
              Rat.mul_comm ((5 ^ b5 : Nat) : Rat) (pw b20),
              Rat.mul_assoc (pw b20)]
  let p4 : Bigint × Bigint × Int × Int :=
    if (k_check && decide (cmp b2 S1 < 0)) = true then
      (multadd b2 10 0, multadd p3.2 10 0, k0 - 1, ilim1)
    else (b2, p3.2, k0, ilim0)
  have hp4_spec : Normal p4.1 ∧ S1.val ≤ p4.1.val ∧ p4.1.val < 10 * S1.val ∧ -325 ≤ p4.2.2.1 ∧ p4.2.2.1 ≤ 308 := by
    have hS1_pos : (0 : Rat) < (S1.val : Rat) := natCast_pos' (by omega)
    dsimp only [p4]
    by_cases hc : (k_check && decide (cmp b2 S1 < 0)) = true
    · simp only [hc, ↓reduceIte]
      have hcmp' : cmp b2 S1 < 0 := by simp only [Bool.and_eq_true, decide_eq_true_eq] at hc; exact hc.2
      have hlt : b2.val < S1.val := (cmpSpec_proven b2 S1 hb2_spec.1 hS1_spec.1).1.1 hcmp'
      have hmn_b := multadd_normal hb2_spec.1 (m := 10) (a := 0) (by decide) (by decide) (by decide)
      have hmv_b : (multadd b2 10 0).val = b2.val * 10 := by rw [multadd_val, Nat.add_zero]
      have hb2_ge14 : (1 / 4 : Rat) * (S1.val : Rat) ≤ (b2.val : Rat) := by
        have h1 : (1 / 4 : Rat) ≤ (b2.val : Rat) / (S1.val : Rat) := by
          rw [hratio_b2, rat_le_div_iff (pow10Q_pos k0)]; grind
        exact (rat_le_div_iff hS1_pos).1 h1
      have hb3_ge : S1.val ≤ b2.val * 10 := by
        have : (S1.val : Rat) ≤ ((b2.val * 10 : Nat) : Rat) := by
          rw [Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl]; grind
        exact Rat.natCast_le_natCast.1 this
      have hb3_lt : b2.val * 10 < 10 * S1.val := by
        rw [Nat.mul_comm 10 S1.val]; exact Nat.mul_lt_mul_of_pos_right hlt (by decide)
      exact ⟨hmn_b, by rw [hmv_b]; exact hb3_ge, by rw [hmv_b]; exact hb3_lt, by omega, by omega⟩
    · simp only [Bool.eq_false_iff.2 hc, Bool.false_eq_true, ↓reduceIte]
      have hge_S1 : S1.val ≤ b2.val := by
        by_cases hkf : k_check = false
        · have h1 : (1 : Rat) ≤ (b2.val : Rat) / (S1.val : Rat) := by
            rw [hratio_b2, rat_le_div_iff (pow10Q_pos k0), Rat.one_mul]; exact hkc_f hkf
          have h2 : (S1.val : Rat) ≤ (b2.val : Rat) := by
            have := (rat_le_div_iff hS1_pos).1 h1; rwa [Rat.one_mul] at this
          exact Rat.natCast_le_natCast.1 h2
        · have hkt : k_check = true := by cases h : k_check with | false => exact absurd h hkf | true => rfl
          have hnl : ¬ (cmp b2 S1 < 0) := fun hlt => hc (by rw [hkt, decide_eq_true hlt]; rfl)
          exact Classical.byContradiction fun h => hnl ((cmpSpec_proven b2 S1 hb2_spec.1 hS1_spec.1).1.2 (by omega))
      have hlt_10 : b2.val < 10 * S1.val := by
        have h1 : (b2.val : Rat) / (S1.val : Rat) < 10 := by
          rw [hratio_b2, Rat.div_lt_iff (pow10Q_pos k0)]
          rwa [pow10Q_succ] at hu_hi
        have h2 : (b2.val : Rat) < ((10 * S1.val : Nat) : Rat) := by
          rw [Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl]
          exact (Rat.div_lt_iff hS1_pos).1 h1
        exact Rat.natCast_lt_natCast.1 h2
      exact ⟨hb2_spec.1, hge_S1, hlt_10, by omega, by omega⟩
  let mhi3 : Bigint := if 0 < p2.2.1 + ii then lshift p4.2.1 (p2.2.1 + ii).toNat else p4.2.1
  let mlo : Bigint := mhi3
  let mhi4 : Bigint := if spec_case then lshift mhi3 1 else mhi3
  have hdtoa_eq : dtoaBig u 0 b0 be bbits denorm k_check b20 s20 b5 s5 k0 ilim0 ilim1 ndigits =
      shortestDigits S1 (word1 u % 2 == 0) 40 p4.1 mlo mhi4 [] p4.2.2.1 := by
    have hb23_eq : (if spec_case = true then (p2.1 + 1, p2.2.2 + 1) else (p2.1, p2.2.2)) = (b23, s23) := by
      dsimp only [b23, s23]; split <;> rfl
    unfold dtoaBig; dsimp only
    simp only [show ((0 : Nat) == 0) = true by decide, show ((0 : Nat) == 3) = false by decide,
      Bool.true_and, Bool.and_false, ↓reduceIte, Nat.sub_self, bne_self_eq_false, Bool.false_eq_true]
    rw [show (if (decide (0 < b20) && decide (0 < s20 + i0)) = true then
        let i := min b20 (s20 + i0); (b20 + i0 - i, b20 - i, s20 + i0 - i)
      else (b20 + i0, b20, s20 + i0)) = p2 from rfl]
    rw [show (if 0 < b5 then (if 0 < b5 then (mult (pow5mult (i2b 1) b5) b0, pow5mult (i2b 1) b5) else (b0, i2b 1))
      else (b0, i2b 1)) = p3 by dsimp only [p3]; by_cases h5 : 0 < b5 <;> simp [h5]]
    rw [show (if spec_case = true then (p2.1 + 1, p2.2.2 + 1) else (p2.1, p2.2.2)) = (b23, s23) from hb23_eq]
  exact ⟨S1, p4.1, mlo, mhi4, p4.2.2.1, hdtoa_eq,
    hp4_spec.1, hS1_spec.1, hS1_spec.2.1, hS1_spec.2.2.1,
    hp4_spec.2.1, hp4_spec.2.2.1, hp4_spec.2.2.2.1, hp4_spec.2.2.2.2⟩

private def dtoaMode0Body (sign : Bool) (u : F64) : Option DtoaOut :=
  if (word0 u &&& Exp_mask) == Exp_mask then
    let isInfBits := word1 u == 0 && (word0 u &&& 0xfffff) == 0
    some { digits := if isInfBits then [73, 110, 102, 105, 110, 105, 116, 121] else [78, 97, 78]
           decpt := 9999, sign }
  else if u.isZero then some { digits := [48], decpt := 1, sign }
  else
    let (b, be, bbits) := d2b u
    let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
    let (d2', i1, denorm) : F64 × Int × Bool :=
      if i0 != 0 then
        (mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u), (i0 : Int) - Bias, false)
      else
        let i : Int := bbits + be + ((Bias : Int) + (P - 1) - 1)
        let x : Nat :=
          if 32 < i then shl32 (word0 u) (64 - i).toNat ||| (word1 u / 2 ^ (i - 32).toNat)
          else shl32 (word1 u) (32 - i).toNat
        let d := F64.ofInt x
        (setWord0 d (word0 d + 2 ^ 32 - 31 * Exp_msk1), i - ((Bias : Int) + (P - 1) - 1 + 1), true)
    let ds := F64.add
      (F64.add (F64.mul (F64.sub d2' (F64.ofBits 0x3ff8000000000000))
          (F64.ofRat (mkRat 289529654602168 (10 ^ 15))))
        (F64.ofRat (mkRat 1760912590558 (10 ^ 13))))
      (F64.mul (F64.ofInt i1) (F64.ofRat (mkRat 301029995663981 (10 ^ 15))))
    let k0 := ds.truncInt
    let k1 := if F64.lt ds d0 && F64.ne ds (F64.ofInt k0) then k0 - 1 else k0
    let (k, k_check) : Int × Bool :=
      if 0 ≤ k1 && k1 ≤ Ten_pmax then
        (if F64.lt u (tens k1.toNat) then k1 - 1 else k1, false)
      else (k1, true)
    let j : Int := (bbits : Int) - i1 - 1
    let (b2a, s2a) : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
    let (b2, s2, b5, s5) : Int × Int × Nat × Nat :=
      if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)
    let finish (r : List Nat × Int) : Option DtoaOut :=
      some { digits := r.1.reverse, decpt := r.2 + 1, sign }
    if 0 ≤ be && k ≤ Int_max then
      let ds' := tens k.toNat
      finish (smallIntDigits ds' (-1) 40 1 u [] k)
    else
      match dtoaBig u 0 b be bbits denorm k_check b2 s2 b5 s5 k (-1) (-1) 0 with
      | none => none
      | some r => finish r

private theorem dtoa_mode0_eq_body (x : F64) :
    _Py_dg_dtoa x 0 0 = dtoaMode0Body x.sign x.abs := by
  have hsw := sign_word x
  have h0 : _Py_dg_dtoa x 0 0 =
      dtoaMode0Body (word0 x &&& Sign_bit != 0)
        (if word0 x &&& Sign_bit != 0 then setWord0 x (word0 x - Sign_bit) else x) := rfl
  rw [h0, hsw]
  exact congrArg (dtoaMode0Body x.sign) (clear_sign x)

private theorem dtoaMode0Body_sign (s : Bool) (u : F64) :
    dtoaMode0Body s u = (dtoaMode0Body false u).map fun out => { out with sign := s } := by
  have htail : ∀ (cond : Bool) (r1 : List Nat × Int) (r2 : Option (List Nat × Int)),
      (if cond = true then some ({ digits := r1.1.reverse, decpt := r1.2 + 1, sign := s } : DtoaOut)
       else match r2 with
         | none => none
         | some r => some ({ digits := r.1.reverse, decpt := r.2 + 1, sign := s } : DtoaOut)) =
      Option.map (fun (out : DtoaOut) => { out with sign := s })
        (if cond = true then some ({ digits := r1.1.reverse, decpt := r1.2 + 1, sign := false } : DtoaOut)
         else match r2 with
           | none => none
           | some r => some ({ digits := r.1.reverse, decpt := r.2 + 1, sign := false } : DtoaOut)) := by
    intro cond r1 r2
    cases cond
    · cases r2 <;> rfl
    · rfl
  unfold dtoaMode0Body
  by_cases h1 : ((word0 u &&& Exp_mask) == Exp_mask) = true
  · rw [ite_eq_left h1, ite_eq_left h1]; rfl
  · rw [ite_eq_right h1, ite_eq_right h1]
    by_cases h2 : u.isZero = true
    · rw [ite_eq_left h2, ite_eq_left h2]; rfl
    · rw [ite_eq_right h2, ite_eq_right h2]
      exact htail _ _ _

private theorem dtoa_mode0_abs_sign (x : F64) :
    _Py_dg_dtoa x 0 0 = (_Py_dg_dtoa x.abs 0 0).map fun out => { out with sign := x.sign } := by
  rw [dtoa_mode0_eq_body x, dtoa_mode0_eq_body x.abs, (abs_fields x).1, abs_abs x]
  exact dtoaMode0Body_sign x.sign x.abs

private theorem dtoa_mode0_wf_core {x : F64} {b0 : Bigint} {be : Int} {bbits : Nat}
    {denorm k_check : Bool} {i1 k : Int} {out : DtoaOut}
    (hx : x.isFinite = true) (hs : x.sign = false) (hz : x.isZero = false)
    (hb0_n : Normal b0) (hb0_nz : b0.val ≠ 0)
    (hbe_lo : -1074 ≤ be) (hbe_hi : be ≤ 1023) (hbb_lo : 1 ≤ bbits) (hbb_hi : bbits ≤ 53)
    (hb_lb : 2 ^ (bbits - 1) ≤ b0.val) (hb_ub : b0.val < 2 ^ bbits)
    (hb_val : (b0.val : Rat) * pw be = x.toRat)
    (hdenorm : denorm = decide (x.bexp = 0))
    (hi1_eq : i1 = (bbits : Int) + be - 1)
    (hk_lo : (-324 : Int) ≤ k) (hk_hi : k ≤ 308)
    (hu_lo : pow10Q k * (1 / 4) ≤ x.toRat) (hu_hi : x.toRat < pow10Q (k + 1))
    (hkc_f : k_check = false → pow10Q k ≤ x.toRat)
    (hk_be_nn : 0 ≤ be → 0 ≤ k)
    (hsi_kc : 0 ≤ be → k ≤ 14 → k_check = false)
    (hout :
      let j : Int := (bbits : Int) - i1 - 1
      let (b2a, s2a) : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
      let (b2, s2, b5, s5) : Int × Int × Nat × Nat :=
        if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)
      let finish (r : List Nat × Int) : Option DtoaOut :=
        some { digits := r.1.reverse, decpt := r.2 + 1, sign := false }
      (if 0 ≤ be && k ≤ Int_max then
        finish (smallIntDigits (tens k.toNat) (-1) 40 1 x [] k)
      else
        match dtoaBig x 0 b0 be bbits denorm k_check b2 s2 b5 s5 k (-1) (-1) 0 with
        | none => none
        | some r => finish r) = some out) :
    out.sign = false ∧
    1 ≤ out.digits.length ∧ out.digits.length ≤ 41 ∧
    (∀ c ∈ out.digits, isDigit c = true) ∧
    49 ≤ out.digits.headD 0 ∧
    -330 ≤ out.decpt ∧ out.decpt ≤ 320 := by
  have hrev_head : ∀ (l : List Nat), 1 ≤ l.length → l.reverse.headD 0 = l.getLast! := by
    intro l hl
    cases hrev : l.reverse with
    | nil =>
      have hlen : l.reverse.length = 0 := by rw [hrev]; rfl
      rw [List.length_reverse] at hlen; omega
    | cons a as =>
      have hl' : l = as.reverse ++ [a] := by
        have := congrArg List.reverse hrev; simpa using this
      rw [hl', getLast!_append_ne _ _ (List.cons_ne_nil _ _), getLast!_single]
      rfl
  dsimp only at hout
  by_cases hsi : (decide (0 ≤ be) && decide (k ≤ Int_max)) = true
  · rw [ite_eq_left hsi] at hout
    have hsi' := Bool.and_eq_true_iff.1 hsi
    have hbe_nn : 0 ≤ be := of_decide_eq_true hsi'.1
    have hk14 : k ≤ 14 := of_decide_eq_true hsi'.2
    have hk_nn : 0 ≤ k := hk_be_nn hbe_nn
    have hkc : k_check = false := hsi_kc hbe_nn hk14
    have hm_val : x.toRat = ((b0.val * 2 ^ be.toNat : Nat) : Rat) := by
      have hbe_n : pw be = ((2 ^ be.toNat : Nat) : Rat) := by
        rw [← pw_natCast, show (be.toNat : Int) = be by omega]
      rw [← hb_val, hbe_n, Rat.natCast_mul]
    have hkn : (k.toNat : Int) = k := by omega
    have hm_lo : 10 ^ k.toNat ≤ b0.val * 2 ^ be.toNat := by
      have hge := hkc_f hkc
      rw [hm_val, ← hkn, pow10Q_natCast] at hge
      exact Rat.natCast_le_natCast.1 hge
    have hm_hi : b0.val * 2 ^ be.toNat < 10 * 10 ^ k.toNat := by
      rw [hm_val, ← hkn, show (k.toNat : Int) + 1 = ((k.toNat + 1 : Nat) : Int) by omega,
        pow10Q_natCast, Nat.pow_succ, Nat.mul_comm (10 ^ k.toNat) 10] at hu_hi
      exact Rat.natCast_lt_natCast.1 hu_hi
    have hwf := smallIntDigits_mode0_wf (k := k.toNat) (by omega) 40 1 x (b0.val * 2 ^ be.toNat) []
      (by decide) hx hm_val hm_hi (fun _ => hm_lo) (fun _ hc => by cases hc) (fun h => absurd rfl h) (Or.inl (by decide))
    rw [hkn] at hwf
    have hinj := Option.some.inj hout
    rw [← hinj]
    refine ⟨rfl, by simpa using hwf.1, by simp only [List.length_reverse]; have := hwf.2.1; simp at this; omega,
      fun c hc => hwf.2.2.1 c (List.mem_reverse.1 hc),
      by rw [hrev_head _ hwf.1]; exact hwf.2.2.2.1,
      by dsimp only; rw [hwf.2.2.2.2]; omega, by dsimp only; rw [hwf.2.2.2.2]; omega⟩
  · rw [ite_eq_right hsi] at hout
    let j : Int := (bbits : Int) - i1 - 1
    let p_bs : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
    let p_k : Int × Int × Nat × Nat :=
      if 0 ≤ k then (p_bs.1, p_bs.2 + k, 0, k.toNat) else (p_bs.1 - k, p_bs.2, (-k).toNat, 0)
    have hj_eq : j = -be := by dsimp only [j]; omega
    have hpbs_nn : 0 ≤ p_bs.1 ∧ 0 ≤ p_bs.2 ∧ p_bs.1 - p_bs.2 = be := by
      dsimp only [p_bs]
      by_cases hj0 : 0 ≤ j
      · rw [ite_eq_left hj0]; dsimp only; omega
      · rw [ite_eq_right hj0]; dsimp only; omega
    have hpk_bounds : p_k.1 - p_k.2.1 = be - k ∧ 0 ≤ p_k.1 ∧ 0 ≤ p_k.2.1 ∧
        p_k.2.2.1 ≤ 324 ∧ p_k.2.2.2 ≤ 308 := by
      dsimp only [p_k]
      by_cases hk0 : 0 ≤ k
      · rw [ite_eq_left hk0]; dsimp only; omega
      · rw [ite_eq_right hk0]; dsimp only; omega
    have hpow_eq : (b0.val : Rat) * pw p_k.1 * ((5 ^ p_k.2.2.1 : Nat) : Rat) /
        (pw p_k.2.1 * ((5 ^ p_k.2.2.2 : Nat) : Rat)) = x.toRat / pow10Q k := by
      rw [← hb_val]
      have hpw_ratio : pw p_k.1 / pw p_k.2.1 = pw be / pw k := by
        rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add]
        exact congrArg pw (by omega)
      have h5_ratio : ((5 ^ p_k.2.2.1 : Nat) : Rat) / ((5 ^ p_k.2.2.2 : Nat) : Rat) = (pow10Q k / pw k)⁻¹ := by
        by_cases hk0 : 0 ≤ k
        · dsimp only [p_k]; rw [ite_eq_left hk0]; dsimp only; rw [Nat.pow_zero]
          have hpow10 : pow10Q k = ((2 ^ k.toNat : Nat) : Rat) * ((5 ^ k.toNat : Nat) : Rat) := by
            rw [← Rat.natCast_mul, ← Nat.mul_pow, ← pow10Q_natCast, show (k.toNat : Int) = k by omega]
          have hpwk : pw k = ((2 ^ k.toNat : Nat) : Rat) := by
            rw [← pw_natCast, show (k.toNat : Int) = k by omega]
          have h2ne : ((2 ^ k.toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
          rw [hpow10, hpwk, show ((1 : Nat) : Rat) = 1 from rfl, Rat.div_def, Rat.div_def, Rat.one_mul,
            Rat.mul_comm ((2 ^ k.toNat : Nat) : Rat), Rat.mul_assoc, Rat.mul_inv_cancel _ h2ne, Rat.mul_one]
        · dsimp only [p_k]; rw [ite_eq_right hk0]; dsimp only; rw [Nat.pow_zero]
          have hpow10 : pow10Q k = (((2 ^ (-k).toNat : Nat) : Rat) * ((5 ^ (-k).toNat : Nat) : Rat))⁻¹ := by
            rw [← Rat.natCast_mul, ← Nat.mul_pow, ← pow10Q_neg_natCast, show -((-k).toNat : Int) = k by omega]
          have hpwk : pw k = ((2 ^ (-k).toNat : Nat) : Rat)⁻¹ := by
            rw [← pw_natCast, ← pw_neg, show -((-k).toNat : Int) = k by omega]
          have h2ne : ((2 ^ (-k).toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
          have h5ne : ((5 ^ (-k).toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
          have hinv_mul : (((2 ^ (-k).toNat : Nat) : Rat) * ((5 ^ (-k).toNat : Nat) : Rat))⁻¹ =
              ((2 ^ (-k).toNat : Nat) : Rat)⁻¹ * ((5 ^ (-k).toNat : Nat) : Rat)⁻¹ :=
            Rat.inv_eq_of_mul_eq_one (by
              calc (((2 ^ (-k).toNat : Nat) : Rat) * ((5 ^ (-k).toNat : Nat) : Rat)) *
                    (((2 ^ (-k).toNat : Nat) : Rat)⁻¹ * ((5 ^ (-k).toNat : Nat) : Rat)⁻¹)
                  = ((2 ^ (-k).toNat : Nat) : Rat) * (((5 ^ (-k).toNat : Nat) : Rat) *
                    (((5 ^ (-k).toNat : Nat) : Rat)⁻¹ * ((2 ^ (-k).toNat : Nat) : Rat)⁻¹)) := by
                    rw [Rat.mul_assoc, Rat.mul_comm (((2 ^ (-k).toNat : Nat) : Rat)⁻¹)]
                _ = ((2 ^ (-k).toNat : Nat) : Rat) * (((5 ^ (-k).toNat : Nat) : Rat) *
                    ((5 ^ (-k).toNat : Nat) : Rat)⁻¹ * ((2 ^ (-k).toNat : Nat) : Rat)⁻¹) := by
                    rw [← Rat.mul_assoc (((5 ^ (-k).toNat : Nat) : Rat))]
                _ = 1 := by rw [Rat.mul_inv_cancel _ h5ne, Rat.one_mul, Rat.mul_inv_cancel _ h2ne])
          rw [hpow10, hpwk, show ((1 : Nat) : Rat) = 1 from rfl, Rat.div_def, Rat.div_def,
            show (1 : Rat)⁻¹ = 1 by decide +kernel, Rat.mul_one, hinv_mul, Rat.inv_inv, Rat.mul_assoc,
            Rat.mul_comm (((5 ^ (-k).toNat : Nat) : Rat)⁻¹), ← Rat.mul_assoc,
            Rat.inv_mul_cancel _ h2ne, Rat.one_mul, Rat.inv_inv]
      have h5ne : ((5 ^ p_k.2.2.2 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
      have hinv : (pw p_k.2.1 * ((5 ^ p_k.2.2.2 : Nat) : Rat))⁻¹ = (pw p_k.2.1)⁻¹ * ((5 ^ p_k.2.2.2 : Nat) : Rat)⁻¹ :=
        Rat.inv_eq_of_mul_eq_one (by
          calc pw p_k.2.1 * ((5 ^ p_k.2.2.2 : Nat) : Rat) * ((pw p_k.2.1)⁻¹ * ((5 ^ p_k.2.2.2 : Nat) : Rat)⁻¹)
              = pw p_k.2.1 * (((5 ^ p_k.2.2.2 : Nat) : Rat) * (((5 ^ p_k.2.2.2 : Nat) : Rat)⁻¹ * (pw p_k.2.1)⁻¹)) := by
                rw [Rat.mul_assoc, Rat.mul_comm (pw p_k.2.1)⁻¹]
            _ = pw p_k.2.1 * ((((5 ^ p_k.2.2.2 : Nat) : Rat) * ((5 ^ p_k.2.2.2 : Nat) : Rat)⁻¹) * (pw p_k.2.1)⁻¹) := by
                rw [← Rat.mul_assoc (((5 ^ p_k.2.2.2 : Nat) : Rat))]
            _ = 1 := by rw [Rat.mul_inv_cancel _ h5ne, Rat.one_mul, Rat.mul_inv_cancel _ (pw_ne _)])
      have hinv2 : (pow10Q k / pw k)⁻¹ = pw k / pow10Q k := by
        rw [Rat.div_def, Rat.div_def]
        exact Rat.inv_eq_of_mul_eq_one (by
          calc pow10Q k * (pw k)⁻¹ * (pw k * (pow10Q k)⁻¹)
              = pow10Q k * (((pw k)⁻¹ * pw k) * (pow10Q k)⁻¹) := by simp [Rat.mul_assoc]
            _ = 1 := by rw [Rat.inv_mul_cancel _ (pw_ne _), Rat.one_mul, Rat.mul_inv_cancel _ (pow10Q_ne _)])
      rw [hinv2] at h5_ratio
      rw [Rat.div_def, hinv]
      calc (b0.val : Rat) * pw p_k.1 * ((5 ^ p_k.2.2.1 : Nat) : Rat) * ((pw p_k.2.1)⁻¹ * ((5 ^ p_k.2.2.2 : Nat) : Rat)⁻¹)
          = (b0.val : Rat) * (pw p_k.1 / pw p_k.2.1) * (((5 ^ p_k.2.2.1 : Nat) : Rat) / ((5 ^ p_k.2.2.2 : Nat) : Rat)) := by
            simp only [Rat.div_def]; grind
        _ = (b0.val : Rat) * (pw be / pw k) * (pw k / pow10Q k) := by rw [hpw_ratio, h5_ratio]
        _ = (b0.val : Rat) * pw be * ((pw k)⁻¹ * pw k) * (pow10Q k)⁻¹ := by simp only [Rat.div_def]; grind
        _ = (b0.val : Rat) * pw be / pow10Q k := by rw [Rat.inv_mul_cancel _ (pw_ne _), Rat.mul_one, Rat.div_def]
    have hbig := dtoaBig_mode0_wf_setup (b20 := p_k.1) (s20 := p_k.2.1) (b5 := p_k.2.2.1) (s5 := p_k.2.2.2)
      (k0 := k) (ilim0 := -1) (ilim1 := -1) (ndigits := 0)
      hx hs hz hb0_n hb0_nz hbe_lo hbb_lo hbb_hi hb_lb hb_ub hb_val hdenorm hpow_eq hk_lo hk_hi
      hpk_bounds.2.2.2.1 hpk_bounds.2.2.2.2 hpk_bounds.2.1 hpk_bounds.2.2.1
      hu_lo hu_hi hkc_f
    obtain ⟨S1, b3, mlo, mhi4, k_out, hdb_eq, hb3n, hS1n, hS1lo, hS1hi, hb3ge, hb3lt, hko_lo, hko_hi⟩ := hbig
    change (match dtoaBig x 0 b0 be bbits denorm k_check p_k.1 p_k.2.1 p_k.2.2.1 p_k.2.2.2 k (-1) (-1) 0 with
      | none => none | some r => some { digits := r.1.reverse, decpt := r.2 + 1, sign := false }) = some out at hout
    rw [hdb_eq] at hout
    cases hsh : shortestDigits S1 (word1 x % 2 == 0) 40 b3 mlo mhi4 [] k_out with
    | none => rw [hsh] at hout; cases hout
    | some r =>
      rw [hsh] at hout
      have hinj := Option.some.inj hout
      have hwf := shortestDigits_wf hS1n hS1lo hS1hi 40 b3 mlo mhi4 [] k_out r
        hb3n hb3lt (fun _ => hb3ge) (fun _ hc => by cases hc) (fun h => absurd rfl h) hsh
      rw [← hinj]
      refine ⟨rfl, by simpa using hwf.1, by simp only [List.length_reverse]; have := hwf.2.1; simp at this; omega,
        fun c hc => hwf.2.2.1 c (List.mem_reverse.1 hc),
        by rw [hrev_head _ hwf.1]; exact hwf.2.2.2.1,
        by dsimp only; rcases hwf.2.2.2.2 with h | h <;> omega,
        by dsimp only; rcases hwf.2.2.2.2 with h | h <;> omega⟩

private theorem dtoa_mode0_wf {x : F64} (hx : x.isFinite = true) (hs : x.sign = false) (hz : x.isZero = false) :
    ∃ out : DtoaOut, _Py_dg_dtoa x 0 0 = some out ∧
      F64.ofRat (digitsValue out) = x ∧
      out.sign = false ∧
      1 ≤ out.digits.length ∧ out.digits.length ≤ 41 ∧
      (∀ c ∈ out.digits, isDigit c = true) ∧
      49 ≤ out.digits.headD 0 ∧
      -330 ≤ out.decpt ∧ out.decpt ≤ 320 := by
  obtain ⟨out, hout, hrt⟩ := dtoaShortestRoundTrip_proven x hx hs hz
  refine ⟨out, hout, hrt, ?_⟩
  rw [dtoa_mode0_eq_body x, hs, abs_of_sign_false hs] at hout
  have hnot_inf : ((word0 x &&& Exp_mask) == Exp_mask) = false := by
    rw [exp_word hs, beq_eq_false_iff_ne, ne_eq]
    intro hc
    have hbe : x.bexp = 2047 := by
      have h1 : (x.bexp * 2 ^ 20) / 2 ^ 20 = Exp_mask / 2 ^ 20 := congrArg (· / 2 ^ 20) hc
      rw [Nat.mul_div_cancel _ (by decide : 0 < 2 ^ 20), show Exp_mask / 2 ^ 20 = 2047 by decide] at h1
      exact h1
    unfold F64.isFinite at hx; simp only [bne_iff_ne] at hx; exact hx hbe
  unfold dtoaMode0Body at hout
  rw [ite_eq_right (by rw [hnot_inf]; decide), ite_eq_right (by rw [hz]; decide)] at hout
  have hd2b_n := d2b_normal hx hs hz
  have hd2b_s := d2bSpec_proven x hx hs hz
  have hk_spec := dtoa_k_spec hx hs hz
  have hd2_eq := dtoa_d2_i1_spec hx hs hz
  dsimp only at hd2b_n hd2b_s hd2_eq
  generalize hd2b : d2b x = b_res at hd2b_n hd2b_s hk_spec hd2_eq hout
  obtain ⟨b0, be, bbits⟩ := b_res
  dsimp only at hd2b_n hd2b_s hd2_eq
  obtain ⟨hb0_n, hb0_nz, hbe_lo, hbe_hi, hbb_lo, hbb_hi⟩ := hd2b_n
  obtain ⟨hb_val, _, hb_lb, hb_ub⟩ := hd2b_s
  let i0 : Nat := (word0 x / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
  let d_res : F64 × Int × Bool :=
    if i0 != 0 then
      (mkWords ((word0 x &&& Frac_mask) ||| Exp_1) (word1 x), (i0 : Int) - Bias, false)
    else
      let i : Int := bbits + be + ((Bias : Int) + (P - 1) - 1)
      let x' : Nat :=
        if 32 < i then shl32 (word0 x) (64 - i).toNat ||| (word1 x / 2 ^ (i - 32).toNat)
        else shl32 (word1 x) (32 - i).toNat
      let d := F64.ofInt x'
      (setWord0 d (word0 d + 2 ^ 32 - 31 * Exp_msk1), i - ((Bias : Int) + (P - 1) - 1 + 1), true)
  let ds := F64.add
    (F64.add (F64.mul (F64.sub d_res.1 (F64.ofBits 0x3ff8000000000000))
        (F64.ofRat (mkRat 289529654602168 (10 ^ 15))))
      (F64.ofRat (mkRat 1760912590558 (10 ^ 13))))
    (F64.mul (F64.ofInt d_res.2.1) (F64.ofRat (mkRat 301029995663981 (10 ^ 15))))
  let k0 := ds.truncInt
  let k1 := if F64.lt ds d0 && F64.ne ds (F64.ofInt k0) then k0 - 1 else k0
  let k_res : Int × Bool :=
    if 0 ≤ k1 && k1 ≤ Ten_pmax then
      (if F64.lt x (tens k1.toNat) then k1 - 1 else k1, false)
    else (k1, true)
  change (-324 : Int) ≤ k_res.1 ∧ k_res.1 ≤ 308 ∧
    pow10Q (k_res.1 - 1) ≤ x.toRat ∧ x.toRat < pow10Q (k_res.1 + 1) ∧
    pow10Q k_res.1 * (1 / 4) ≤ x.toRat ∧
    (k_res.2 = false → -1 ≤ k_res.1 ∧ k_res.1 ≤ 22 ∧ pow10Q k_res.1 ≤ x.toRat) ∧
    (k_res.1 = k1 → x.toRat < pow10Q (k_res.1 + 1) * (1 - mkRat 1 (10 ^ 9))) ∧
    (k_res.1 = k1 - 1 → k_res.2 = false ∧ -1 ≤ k_res.1 ∧ k_res.1 ≤ 21 ∧ x.toRat ≤ pow10Q (k_res.1 + 1) * (1 - pw (-53))) ∧
    (0 ≤ be → 0 ≤ k_res.1) at hk_spec
  obtain ⟨hk_lo, hk_hi, _, hu_hi, hu_lo, hkc_f, _, _, hk_be_nn⟩ := hk_spec
  have hi1_eq : d_res.2.1 = (bbits : Int) + be - 1 := hd2_eq.2.2.2.2.2.2.1
  have hdenorm : d_res.2.2 = decide (x.bexp = 0) := by
    have hi0_eq : i0 = x.bexp := by
      dsimp only [i0]
      obtain ⟨hw0, _, hfh⟩ := word_parts x
      simp only [hs, Bool.false_eq_true, ↓reduceIte, Nat.zero_add] at hw0
      rw [hw0, show Exp_mask / 2 ^ 20 = 2047 by decide,
        Nat.mul_comm x.bexp (2 ^ 20), Nat.mul_add_div (by decide : 0 < 2 ^ 20),
        Nat.div_eq_of_lt hfh, Nat.add_zero]
      rw [show (2047 : Nat) = 2 ^ 11 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
      have hb_lt : x.bexp < 2 ^ 11 := by unfold F64.bexp; have := x.isLt; omega
      exact Nat.mod_eq_of_lt hb_lt
    dsimp only [d_res]; rw [hi0_eq]; by_cases h0 : x.bexp = 0 <;> simp [h0]
  have hsi_kc : 0 ≤ be → k_res.1 ≤ 14 → k_res.2 = false := by
    intro hbe_nn hk14
    have hk_nn : 0 ≤ k_res.1 := hk_be_nn hbe_nn
    dsimp only [k_res] at hk14 hk_nn ⊢
    by_cases h : (0 ≤ k1 && k1 ≤ Ten_pmax) = true
    · rw [ite_eq_left h]
    · rw [ite_eq_right h] at hk14 hk_nn
      exfalso; apply h; unfold Ten_pmax
      simp only [Bool.and_eq_true, decide_eq_true_eq]; exact ⟨hk_nn, Int.le_trans hk14 (by decide)⟩
  exact dtoa_mode0_wf_core hx hs hz hb0_n hb0_nz hbe_lo hbe_hi hbb_lo hbb_hi hb_lb hb_ub hb_val
    hdenorm hi1_eq hk_lo hk_hi hu_lo hu_hi (fun h => (hkc_f h).2.2) hk_be_nn hsi_kc hout

/-! ## 2. Exact `scanFrom` and `fmtExp` parsing lemmas -/

private theorem at_append_left {a b : List Nat} {i : Nat} (hi : i < a.length) :
    at_ (a ++ b) i = at_ a i := by
  simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_append_left hi]

private theorem at_append_right {a b : List Nat} {i : Nat} (hi : a.length ≤ i) :
    at_ (a ++ b) i = at_ b (i - a.length) := by
  simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_append_right hi]

private theorem at_ge_len {s : List Nat} {i : Nat} (hi : s.length ≤ i) : at_ s i = 0 := by
  simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_eq_none hi, Option.getD_none]

private theorem scan_eq_of_run (s : List Nat) (p : Nat → Bool) :
    ∀ (fuel i j : Nat), i ≤ j → j - i < fuel →
      (∀ k, i ≤ k → k < j → p (at_ s k) = true) →
      p (at_ s j) = false →
      scan s p fuel i = j
  | 0, _, _, _, hlt, _, _ => by omega
  | fuel + 1, i, j, hij, hlt, hrun, hstop => by
    unfold scan
    by_cases heq : i = j
    · subst heq; rw [ite_eq_right (by rw [hstop]; decide)]
    · have hpi : p (at_ s i) = true := hrun i (Nat.le_refl _) (by omega)
      rw [ite_eq_left hpi]
      exact scan_eq_of_run s p fuel (i + 1) j (by omega) (by omega)
        (fun k h1 h2 => hrun k (by omega) h2) hstop

private theorem scanFrom_eq {s : List Nat} {p : Nat → Bool} {i j : Nat}
    (hij : i ≤ j) (hj : j ≤ s.length)
    (hrun : ∀ k, i ≤ k → k < j → p (at_ s k) = true)
    (hstop : p (at_ s j) = false) :
    scanFrom s p i = j :=
  scan_eq_of_run s p (s.length + 1) i j hij (by omega) hrun hstop

private def fmtExpOk (exp : Int) : Bool :=
  let fe := fmtExp exp
  match fe with
  | sgn :: digs =>
    (sgn == (if exp < 0 then 45 else 43)) &&
    decide (2 ≤ digs.length) && decide (digs.length ≤ 3) &&
    digs.all isDigit &&
    let q1 := scanFrom digs (· == 48) 0
    let q2 := scanFrom digs isDigit q1
    let lz := q1 != 0
    let abs_e := expDigits digs q1 q2
    (q2 == digs.length) && !(q2 == q1 && !lz) && (abs_e == exp.natAbs) && decide (q2 - q1 ≤ 9)
  | [] => false

private def fmtExpNatOk (n : Nat) : Bool :=
  let digs := (toString n).toList.map Char.toNat
  let padded := if digs.length < 2 then 48 :: digs else digs
  decide (2 ≤ padded.length) && decide (padded.length ≤ 3) &&
  padded.all isDigit &&
  let q1 := scanFrom padded (· == 48) 0
  let q2 := scanFrom padded isDigit q1
  let lz := q1 != 0
  let abs_e := expDigits padded q1 q2
  (q2 == padded.length) && !(q2 == q1 && !lz) && (abs_e == n) && decide (q2 - q1 ≤ 9)

private def checkAllFmtExp : Nat → Bool
  | 0 => true
  | n + 1 => fmtExpNatOk n && checkAllFmtExp n

private theorem checkAllFmtExp_336 : checkAllFmtExp 336 = true := by
  decide +kernel

private theorem checkAllFmtExp_mem : ∀ {N n : Nat}, checkAllFmtExp N = true → n < N → fmtExpNatOk n = true
  | 0, _, _, hlt => absurd hlt (Nat.not_lt_zero _)
  | N + 1, n, h, hlt => by
    unfold checkAllFmtExp at h
    have h' := Bool.and_eq_true_iff.1 h
    by_cases heq : n = N
    · subst heq; exact h'.1
    · exact checkAllFmtExp_mem h'.2 (by omega)

private theorem fmtExp_spec {exp : Int} (hlo : -335 ≤ exp) (hhi : exp ≤ 325) :
    fmtExpOk exp = true := by
  have hnat : fmtExpNatOk exp.natAbs = true := checkAllFmtExp_mem checkAllFmtExp_336 (by omega)
  unfold fmtExpOk fmtExp
  dsimp only
  simp only [beq_self_eq_true, Bool.true_and]
  exact hnat

private theorem scanFrom_shift (pre suf : List Nat) (p : Nat → Bool)
    (hp0 : p 0 = false) (i : Nat) (hi : i ≤ suf.length) :
    scanFrom (pre ++ suf) p (pre.length + i) = pre.length + scanFrom suf p i := by
  have hsb := scanFrom_bounds (s := suf) (p := p) hp0 i
  have hle : scanFrom suf p i ≤ suf.length := by
    apply Classical.byContradiction; intro hgt
    have hgt' : suf.length < scanFrom suf p i := by omega
    have := hsb.2.1 suf.length hi hgt'
    rw [at_ge_len (Nat.le_refl _), hp0] at this; cases this
  apply scanFrom_eq (by omega) (by simp only [List.length_append]; omega)
  · intro k h1 h2
    rw [at_append_right (by omega)]
    exact hsb.2.1 (k - pre.length) (by omega) (by omega)
  · rw [at_append_right (by omega), Nat.add_sub_cancel_left]
    exact hsb.2.2

private theorem expDigits_shift (pre suf : List Nat) (q1 q2 : Nat) :
    expDigits (pre ++ suf) (pre.length + q1) (pre.length + q2) = expDigits suf q1 q2 := by
  unfold expDigits
  rw [show pre.length + q2 - (pre.length + q1) = q2 - q1 by omega]
  congr 1; funext acc k
  rw [show pre.length + q1 + k = pre.length + (q1 + k) by omega,
    at_append_right (by omega), Nat.add_sub_cancel_left]

/-! ## 3. `decFold` / `digitsValue` connection -/

private theorem range_succ_cons : ∀ n : Nat,
    List.range (n + 1) = 0 :: (List.range n).map (· + 1)
  | 0 => rfl
  | n + 1 => by
    have h1 : List.range (n + 1 + 1) = List.range (n + 1) ++ [n + 1] := List.range_succ
    have h2 : (List.range (n + 1)).map (· + 1) = (List.range n).map (· + 1) ++ [n + 1] := by
      rw [List.range_succ, List.map_append, List.map_singleton]
    rw [h1, h2, range_succ_cons n, List.cons_append]

private theorem foldl_digits_eq_decFold (d : List Nat) :
    d.foldl (fun acc c => 10 * acc + (c - 48)) 0 = decFold (fun i => at_ d i - 48) d.length := by
  have hgo : ∀ (l : List Nat) (init : Nat),
      l.foldl (fun acc c => 10 * acc + (c - 48)) init =
        (List.range l.length).foldl (fun acc i => 10 * acc + (at_ l i - 48)) init := by
    intro l
    induction l with
    | nil => intro init; rfl
    | cons a as ih =>
      intro init
      simp only [List.foldl_cons, List.length_cons]
      rw [ih, range_succ_cons, List.foldl_cons, List.foldl_map]
      rfl
  exact hgo d 0

private theorem digitsValue_eq_pow10Q (out : DtoaOut) :
    digitsValue out =
      (decFold (fun i => at_ out.digits i - 48) out.digits.length : Rat) *
        pow10Q (out.decpt - out.digits.length) := by
  unfold digitsValue
  rw [foldl_digits_eq_decFold]
  by_cases he : 0 ≤ out.decpt - out.digits.length
  · rw [ite_eq_left he, Rat.natCast_mul, ← pow10Q_natCast,
      show ((out.decpt - out.digits.length).toNat : Int) = out.decpt - out.digits.length by omega]
  · rw [ite_eq_right he, Rat.mkRat_eq_div, Rat.intCast_natCast, Rat.div_def]
    have hpow : pow10Q (out.decpt - out.digits.length) =
        ((10 ^ (-(out.decpt - out.digits.length)).toNat : Nat) : Rat)⁻¹ := by
      rw [← pow10Q_neg_natCast,
        show -((-(out.decpt - out.digits.length)).toNat : Int) = out.decpt - out.digits.length by omega]
    rw [hpow]

/-! ## 4. `formatRRender` and `dropDot` simplification -/

private def formatRRender (out : DtoaOut) : List Nat :=
  let d := out.digits
  let dp := out.decpt
  let use_exp : Bool := decide (dp ≤ -4) || decide (16 < dp)
  let exp : Int := if use_exp then dp - 1 else 0
  let decpt : Int := if use_exp then 1 else dp
  let vstart : Int := if decpt ≤ 0 then decpt - 1 else 0
  let vend : Int :=
    if !use_exp then (if decpt < d.length then d.length else decpt + 1)
    else (if decpt < d.length then d.length else decpt)
  let signP : List Piece := if out.sign then [.chars [45]] else []
  let leftP : List Piece :=
    if decpt ≤ 0 then [.zeros (decpt - vstart).toNat, .chars [46], .zeros (0 - decpt).toNat]
    else [.zeros (0 - vstart).toNat]
  let midP : List Piece :=
    if 0 < decpt && decpt ≤ d.length then [.chars (d.take decpt.toNat), .chars [46], .chars (d.drop decpt.toNat)]
    else [.chars d]
  let rightP : List Piece :=
    if (d.length : Int) < decpt then [.zeros (decpt - d.length).toNat, .chars [46], .zeros (vend - decpt).toNat]
    else [.zeros (vend - d.length).toNat]
  render (format_float_short.dropDot (signP ++ leftP ++ midP ++ rightP) ++
    if use_exp then [.chars (101 :: fmtExp exp)] else [])

private theorem float_repr_eq_formatRRender {x : F64} {out : DtoaOut}
    (hout : _Py_dg_dtoa x 0 0 = some out) (h0dig : isDigit (out.digits.headD 0) = true) :
    float_repr x = some (formatRRender out) := by
  unfold float_repr PyOS_double_to_string
  dsimp only
  rw [ite_eq_right (by decide), ite_eq_right (by decide), ite_eq_right (by decide),
    ite_eq_right (by decide), ite_eq_right (by decide), ite_eq_right (by decide),
    ite_eq_left (by decide)]
  unfold format_float_short
  rw [hout]; dsimp only [Option.map]
  rw [ite_eq_right (by rw [h0dig]; simp)]
  congr 1; unfold formatRRender
  simp only [show (114 == 101) = false by decide, show (114 == 102) = false by decide,
    show (114 == 103) = false by decide, Bool.false_eq_true, Bool.false_and, Bool.and_true, ↓reduceIte]
  by_cases hue : (decide (out.decpt ≤ -4) || decide (16 < out.decpt)) = true
  · simp only [hue, ↓reduceIte, Bool.not_true, Bool.false_eq_true]
  · simp only [Bool.eq_false_iff.2 hue, Bool.false_eq_true, ↓reduceIte, Bool.not_false]

private theorem dropDot_body (body : List Piece) :
    render (format_float_short.dropDot body) =
      let r := render body
      if r.getLast? = some 46 then r.dropLast else r := by
  have hgo : ∀ (ps : List Piece),
      render (format_float_short.dropDot.go ps).reverse =
        if (render ps.reverse).getLast? = some 46 then (render ps.reverse).dropLast else render ps.reverse := by
    intro ps
    induction ps with
    | nil => simp [format_float_short.dropDot.go, render]
    | cons p rest ih =>
      cases p with
      | zeros n =>
        cases n with
        | zero =>
          simp only [format_float_short.dropDot.go, List.reverse_cons, render, List.map_append,
            List.map_singleton, Piece.render, List.replicate_zero, List.flatten_append,
            List.flatten_singleton, List.append_nil] at ih ⊢
          exact ih
        | succ m =>
          simp only [format_float_short.dropDot.go, List.reverse_cons, render, List.map_append,
            List.map_singleton, Piece.render, List.flatten_append, List.flatten_singleton]
          have hne : List.replicate (m + 1) 48 ≠ [] := by simp
          have hlast : (List.replicate (m + 1) 48).getLast? = some 48 := by
            rw [List.replicate_succ', getLast?_append_ne _ _ (List.cons_ne_nil _ _), List.getLast?_singleton]
          rw [getLast?_append_ne _ _ hne, hlast, ite_eq_right (by decide)]
      | chars c =>
        cases c with
        | nil =>
          simp only [format_float_short.dropDot.go, List.reverse_cons, render, List.map_append,
            List.map_singleton, Piece.render, List.flatten_append, List.flatten_singleton,
            List.append_nil] at ih ⊢
          exact ih
        | cons a as =>
          simp only [format_float_short.dropDot.go, List.reverse_cons, render, List.map_append,
            List.map_singleton, Piece.render, List.flatten_append, List.flatten_singleton]
          rw [getLast?_append_ne _ _ (List.cons_ne_nil _ _)]
          by_cases h46 : (a :: as).getLast? = some 46
          · rw [ite_eq_left (beq_iff_eq.2 h46), ite_eq_left h46]
            simp only [List.reverse_cons, List.map_append, List.map_singleton, Piece.render,
              List.flatten_append, List.flatten_singleton]
            rw [dropLast_append_ne _ _ (List.cons_ne_nil _ _)]
          · rw [ite_eq_right (by rw [beq_eq_false_iff_ne.2 h46]; decide), ite_eq_right h46]
            simp only [List.reverse_cons, List.map_append, List.map_singleton, Piece.render,
              List.flatten_append, List.flatten_singleton]
  unfold format_float_short.dropDot
  have := hgo body.reverse
  simpa using this

private theorem no_underscore_or_space_of_valid {r : List Nat}
    (hr_ne : r ≠ [])
    (hchars : ∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101) :
    (!(r.takeWhile (· != 0)).contains 95) = true ∧
    float_from_string_inner.scanLimit r isSpace r.length 0 = 0 ∧
    float_from_string_inner.trimEnd r 0 (r.length - 0) r.length = r.length := by
  have hchar_props : ∀ c ∈ r, c ≠ 0 ∧ c ≠ 95 ∧ isSpace c = false := fun c hc => by
    rcases hchars c hc with hd | rfl | rfl | rfl | rfl
    · simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at hd
      refine ⟨by omega, by omega, ?_⟩
      simp only [isSpace, Bool.or_eq_false_iff, Bool.and_eq_false_iff, beq_eq_false_iff_ne, decide_eq_false_iff_not]
      exact ⟨by omega, Or.inr (by omega)⟩
    · decide
    · decide
    · decide
    · decide
  refine ⟨?_, ?_, ?_⟩
  · rw [Bool.not_eq_true']
    exact contains_false_of_forall fun c hc => (hchar_props c (mem_of_mem_takeWhile hc)).2.1
  · unfold float_from_string_inner.scanLimit float_from_string_inner.scanLimit.go
    have hsp0 : isSpace (at_ r 0) = false := by
      cases hr : r with
      | nil => exact absurd hr hr_ne
      | cons a as => exact (hchar_props a (by rw [hr]; exact List.mem_cons_self)).2.2
    simp only [hsp0, Bool.and_false, Bool.false_eq_true, ↓reduceIte]
  · cases hlen : r.length with
    | zero => exact absurd (List.eq_nil_of_length_eq_zero hlen) hr_ne
    | succ m =>
      rw [Nat.sub_zero]; unfold float_from_string_inner.trimEnd
      have hspL : isSpace (at_ r m) = false := by
        have hlt : m < r.length := by omega
        have hmem : at_ r m ∈ r := by
          simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hlt, Option.getD_some]
          exact List.getElem_mem hlt
        exact (hchar_props _ hmem).2.2
      simp only [Nat.add_sub_cancel, hspL, Bool.and_false, Bool.false_eq_true, ↓reduceIte]

/-! ## 5. Modular `strtodParse` theorems for the 4 `formatRRender` layouts -/

private theorem parse_exp_tail {pre : List Nat} {exp : Int}
    (hlo : -335 ≤ exp) (hhi : exp ≤ 325) :
    let suf := 101 :: fmtExp exp
    let r := pre ++ suf
    let c := at_ r pre.length
    let c1 := at_ r (pre.length + 1)
    let (esign, q0) : Bool × Nat :=
      if c1 == 45 then (true, pre.length + 2) else if c1 == 43 then (false, pre.length + 2) else (false, pre.length + 1)
    let q1 := scanFrom r (· == 48) q0
    let lz' : Bool := q1 != q0
    let q2 := scanFrom r isDigit q1
    let abs_exp := expDigits r q1 q2
    let e1 : Int := if 9 < q2 - q1 || MAX_ABS_EXP < abs_exp then MAX_ABS_EXP else abs_exp
    let e2 := if esign then -e1 else e1
    (c == 101 || c == 69) = true ∧
    e2 = exp ∧
    (if q2 == q1 && !lz' then pre.length else q2) = r.length := by
  have hnat : fmtExpNatOk exp.natAbs = true := checkAllFmtExp_mem checkAllFmtExp_336 (by omega)
  unfold fmtExpNatOk at hnat; dsimp only at hnat
  let digs := (let d := (toString exp.natAbs).toList.map Char.toNat; if d.length < 2 then 48 :: d else d)
  let sgn : Nat := if exp < 0 then 45 else 43
  have hfe : fmtExp exp = sgn :: digs := rfl
  simp only [Bool.and_eq_true, Bool.not_eq_true', Bool.and_eq_false_iff,
    beq_iff_eq, decide_eq_true_eq, List.all_eq_true] at hnat
  obtain ⟨⟨⟨hd_lo, hd_hi⟩, hdigs⟩, ⟨⟨⟨hq2_len, hnot_empty⟩, habs_eq⟩, hq_le9⟩⟩ := hnat
  dsimp only; rw [hfe]
  have hc : at_ (pre ++ 101 :: sgn :: digs) pre.length = 101 := by
    rw [at_append_right (Nat.le_refl _), Nat.sub_self]; rfl
  have hc1 : at_ (pre ++ 101 :: sgn :: digs) (pre.length + 1) = sgn := by
    rw [at_append_right (by omega), Nat.add_sub_cancel_left]; rfl
  have hsplit : pre ++ 101 :: sgn :: digs = (pre ++ [101, sgn]) ++ digs := by simp [List.append_assoc]
  have hpre_len : (pre ++ [101, sgn]).length = pre.length + 2 := by simp
  have hq0_eq : (if at_ (pre ++ 101 :: sgn :: digs) (pre.length + 1) == 45 then (true, pre.length + 2)
      else if at_ (pre ++ 101 :: sgn :: digs) (pre.length + 1) == 43 then (false, pre.length + 2)
      else (false, pre.length + 1)) = (decide (exp < 0), pre.length + 2) := by
    rw [hc1]; dsimp only [sgn]; by_cases hneg : exp < 0 <;> simp [hneg]
  rw [hc, hq0_eq]; dsimp only
  have hq1_eq : scanFrom (pre ++ 101 :: sgn :: digs) (· == 48) (pre.length + 2) =
      (pre.length + 2) + scanFrom digs (· == 48) 0 := by
    have h := scanFrom_shift (pre ++ [101, sgn]) digs (· == 48) (by decide) 0 (Nat.zero_le _)
    rwa [← hsplit, hpre_len, Nat.add_zero] at h
  have hq1_le : scanFrom digs (· == 48) 0 ≤ digs.length := by
    have hsb := scanFrom_bounds (s := digs) (p := (· == 48)) (by decide) 0
    apply Classical.byContradiction; intro hgt
    have := hsb.2.1 digs.length (Nat.zero_le _) (by omega)
    rw [at_ge_len (Nat.le_refl _)] at this; revert this; decide
  have hq2_eq : scanFrom (pre ++ 101 :: sgn :: digs) isDigit (scanFrom (pre ++ 101 :: sgn :: digs) (· == 48) (pre.length + 2)) =
      (pre.length + 2) + scanFrom digs isDigit (scanFrom digs (· == 48) 0) := by
    rw [hq1_eq]
    have h := scanFrom_shift (pre ++ [101, sgn]) digs isDigit (by decide) (scanFrom digs (· == 48) 0) hq1_le
    rwa [← hsplit, hpre_len] at h
  have hexp_eq : expDigits (pre ++ 101 :: sgn :: digs)
      (scanFrom (pre ++ 101 :: sgn :: digs) (· == 48) (pre.length + 2))
      (scanFrom (pre ++ 101 :: sgn :: digs) isDigit (scanFrom (pre ++ 101 :: sgn :: digs) (· == 48) (pre.length + 2))) =
      expDigits digs (scanFrom digs (· == 48) 0) (scanFrom digs isDigit (scanFrom digs (· == 48) 0)) := by
    rw [hq2_eq, hq1_eq]
    have h := expDigits_shift (pre ++ [101, sgn]) digs (scanFrom digs (· == 48) 0)
      (scanFrom digs isDigit (scanFrom digs (· == 48) 0))
    rwa [← hsplit, hpre_len] at h
  rw [hexp_eq, hq2_eq, hq1_eq]
  change scanFrom digs isDigit (scanFrom digs (· == 48) 0) = digs.length at hq2_len
  change expDigits digs (scanFrom digs (· == 48) 0) (scanFrom digs isDigit (scanFrom digs (· == 48) 0)) = exp.natAbs at habs_eq
  change (scanFrom digs isDigit (scanFrom digs (· == 48) 0) == scanFrom digs (· == 48) 0) = false ∨
      (!scanFrom digs (· == 48) 0 != 0) = false at hnot_empty
  change scanFrom digs isDigit (scanFrom digs (· == 48) 0) - scanFrom digs (· == 48) 0 ≤ 9 at hq_le9
  rw [habs_eq, hq2_len]
  have hne_or : ((pre.length + 2 + digs.length == pre.length + 2 + scanFrom digs (· == 48) 0) &&
      !(pre.length + 2 + scanFrom digs (· == 48) 0 != pre.length + 2)) = false := by
    rcases hnot_empty with h1 | h2
    · rw [Bool.and_eq_false_iff]; left; rw [beq_eq_false_iff_ne] at h1 ⊢; omega
    · rw [Bool.and_eq_false_iff]; right; simp only [Bool.not_eq_false', bne_iff_ne] at h2 ⊢; omega
  have hnot_big : (decide (9 < pre.length + 2 + digs.length - (pre.length + 2 + scanFrom digs (· == 48) 0)) ||
      decide (MAX_ABS_EXP < exp.natAbs)) = false := by
    rw [Bool.or_eq_false_iff, decide_eq_false_iff_not, decide_eq_false_iff_not]
    unfold MAX_ABS_EXP; omega
  refine ⟨by decide, ?_, ?_⟩
  · rw [hnot_big]; simp only [Bool.false_eq_true, ↓reduceIte]
    by_cases hneg : exp < 0 <;> simp [hneg] <;> omega
  · rw [ite_eq_right (by rw [hne_or]; decide)]
    simp only [List.length_append, List.length_cons]; omega

private theorem exp_chars_valid {exp : Int} (hlo : -335 ≤ exp) (hhi : exp ≤ 325) :
    ∀ c ∈ (101 :: fmtExp exp), isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101 := by
  intro c hc
  rcases List.mem_cons.1 hc with rfl | hc'
  · exact Or.inr (Or.inr (Or.inr (Or.inr rfl)))
  · have hnat : fmtExpNatOk exp.natAbs = true := checkAllFmtExp_mem checkAllFmtExp_336 (by omega)
    unfold fmtExpNatOk at hnat; dsimp only at hnat
    let digs := (let d := (toString exp.natAbs).toList.map Char.toNat; if d.length < 2 then 48 :: d else d)
    have hfe : fmtExp exp = (if exp < 0 then 45 else 43) :: digs := rfl
    rw [hfe] at hc'
    simp only [Bool.and_eq_true, Bool.not_eq_true', Bool.and_eq_false_iff,
      beq_iff_eq, decide_eq_true_eq, List.all_eq_true] at hnat
    obtain ⟨⟨⟨_, _⟩, hdigs⟩, _⟩ := hnat
    rcases List.mem_cons.1 hc' with rfl | hcd
    · by_cases hlt : exp < 0 <;> simp [hlt]
    · exact Or.inl (hdigs _ hcd)

private theorem sgn_parse_eq (sign : Bool) (body : List Nat) (h0 : at_ body 0 ≠ 45) (h1 : at_ body 0 ≠ 43) :
    let sgnL : List Nat := if sign then [45] else []
    (if at_ (sgnL ++ body) 0 == 45 then (true, 0 + 1)
     else if at_ (sgnL ++ body) 0 == 43 then (false, 0 + 1) else (false, 0)) = (sign, sgnL.length) := by
  cases sign
  · simp only [Bool.false_eq_true, ↓reduceIte, List.nil_append, List.length_nil]
    rw [ite_eq_right (by rw [beq_eq_false_iff_ne.2 h0]; decide),
      ite_eq_right (by rw [beq_eq_false_iff_ne.2 h1]; decide)]
  · simp only [↓reduceIte, List.cons_append, List.nil_append, List.length_singleton]
    have h45 : at_ (45 :: body) 0 = 45 := rfl
    rw [h45, ite_eq_left (by decide)]

private theorem parse_suf_eq (use_exp : Bool) (exp : Int) (pre : List Nat)
    (hlo : -335 ≤ exp) (hhi : exp ≤ 325) (hf0 : use_exp = false → exp = 0) :
    let r' := pre ++ (if use_exp then 101 :: fmtExp exp else [])
    let c := at_ r' pre.length
    (if c == 101 || c == 69 then
      let s00' := pre.length
      let c1 := at_ r' (pre.length + 1)
      let (esign, q0) : Bool × Nat :=
        if c1 == 45 then (true, pre.length + 2) else if c1 == 43 then (false, pre.length + 2) else (false, pre.length + 1)
      let q1 := scanFrom r' (· == 48) q0
      let lz' : Bool := q1 != q0
      let q2 := scanFrom r' isDigit q1
      let abs_exp := expDigits r' q1 q2
      let e1 : Int := if 9 < q2 - q1 || MAX_ABS_EXP < abs_exp then MAX_ABS_EXP else abs_exp
      let e2 := if esign then -e1 else e1
      (e2, if q2 == q1 && !lz' then s00' else q2)
    else (0, pre.length)) = (exp, r'.length) := by
  cases use_exp
  · simp only [Bool.false_eq_true, ↓reduceIte, List.append_nil, at_ge_len (Nat.le_refl _),
      show (0 == 101 || 0 == 69) = false by decide, hf0 rfl]
  · simp only [↓reduceIte]
    have hpe := parse_exp_tail (pre := pre) hlo hhi
    dsimp only at hpe
    rw [ite_eq_left hpe.1, hpe.2.1, hpe.2.2]

private theorem parse_case1 {out : DtoaOut} {r : List Nat}
    (hlen1 : 1 ≤ out.digits.length) (hlen41 : out.digits.length ≤ 41)
    (hdig : ∀ c ∈ out.digits, isDigit c = true) (hd0_ne48 : at_ out.digits 0 ≠ 48)
    (hdp_lo : -3 ≤ out.decpt) (hdp_hi : out.decpt ≤ 0)
    (hr_eq : r = (if out.sign then [45] else []) ++ [48, 46] ++ List.replicate (0 - out.decpt).toNat 48 ++ out.digits) :
    r ≠ [] ∧
    (∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101) ∧
    ∃ p : Parsed, strtodParse r 0 = some p ∧ p.se = r.length ∧ p.sign = out.sign ∧
      parsedValue r p = digitsValue out := by
  let d := out.digits
  have hd_len : d.length = out.digits.length := rfl
  let sgnL : List Nat := if out.sign then [45] else []
  let k0 := (0 - out.decpt).toNat
  have hk0_le : k0 ≤ 3 := by dsimp only [k0]; omega
  have hd_at_dig : ∀ i < d.length, isDigit (at_ d i) = true := fun i hi => by
    have hmem : at_ d i ∈ d := by
      simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some]
      exact List.getElem_mem hi
    exact hdig _ hmem
  have hr_eq' : r = sgnL ++ ([48, 46] ++ List.replicate k0 48 ++ d) := by
    rw [hr_eq]; simp [sgnL, k0, d, List.append_assoc]
  have hne_r : r ≠ [] := by rw [hr_eq']; intro h; have := congrArg List.length h; simp at this
  have hch_r : ∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101 := by
    rw [hr_eq']; intro c hc
    simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false, List.mem_replicate] at hc
    rcases hc with hc | ((rfl | rfl) | ⟨_, rfl⟩) | hc
    · cases hs : out.sign <;> simp [sgnL, hs] at hc; exact Or.inr (Or.inl hc)
    · left; decide
    · right; right; right; left; rfl
    · left; decide
    · left; exact hdig c hc
  refine ⟨hne_r, hch_r, ?_⟩
  have hlen_r : r.length = sgnL.length + 2 + k0 + d.length := by
    rw [hr_eq']; simp [List.length_append, List.length_replicate]; omega
  have hbody0 : at_ ([48, 46] ++ List.replicate k0 48 ++ d) 0 = 48 := rfl
  have hp0_eq := sgn_parse_eq out.sign ([48, 46] ++ List.replicate k0 48 ++ d)
    (by rw [hbody0]; decide) (by rw [hbody0]; decide)
  change (if at_ (sgnL ++ ([48, 46] ++ List.replicate k0 48 ++ d)) 0 == 45 then (true, 0 + 1)
    else if at_ (sgnL ++ ([48, 46] ++ List.replicate k0 48 ++ d)) 0 == 43 then (false, 0 + 1)
    else (false, 0)) = (out.sign, sgnL.length) at hp0_eq
  rw [← hr_eq'] at hp0_eq
  have hat_0 : at_ r sgnL.length = 48 := by
    rw [hr_eq', at_append_right (Nat.le_refl _), Nat.sub_self]; rfl
  have hat_dot : at_ r (sgnL.length + 1) = 46 := by
    rw [hr_eq', at_append_right (by omega), Nat.add_sub_cancel_left]; rfl
  have hat_z : ∀ j < k0, at_ r (sgnL.length + 2 + j) = 48 := fun j hj => by
    have hsp : r = (sgnL ++ [48, 46]) ++ (List.replicate k0 48 ++ d) := by rw [hr_eq']; simp [List.append_assoc]
    have hpl : (sgnL ++ [48, 46]).length = sgnL.length + 2 := by simp
    rw [hsp, at_append_right (by rw [hpl]; omega), hpl, Nat.add_sub_cancel_left,
      at_append_left (by simp [hj])]
    simp [at_, List.getD_eq_getElem?_getD, List.getElem?_replicate, hj]
  have hat_d : ∀ j < d.length, at_ r (sgnL.length + 2 + k0 + j) = at_ d j := fun j hj => by
    have hsp : r = (sgnL ++ [48, 46] ++ List.replicate k0 48) ++ d := by rw [hr_eq']; simp [List.append_assoc]
    have hpl : (sgnL ++ [48, 46] ++ List.replicate k0 48).length = sgnL.length + 2 + k0 := by
      simp [List.length_append]; omega
    rw [hsp, at_append_right (by rw [hpl]; omega), hpl, Nat.add_sub_cancel_left]
  have hp1 : scanFrom r (· == 48) sgnL.length = sgnL.length + 1 :=
    scanFrom_eq (by omega) (by omega) (fun k h1 h2 => by rw [show k = sgnL.length by omega, hat_0]; decide)
      (by rw [hat_dot]; decide)
  have hp2 : scanFrom r isDigit (sgnL.length + 1) = sgnL.length + 1 :=
    scanFrom_eq (Nat.le_refl _) (by omega) (fun k h1 h2 => by omega) (by rw [hat_dot]; decide)
  have hq1 : scanFrom r (· == 48) (sgnL.length + 2) = sgnL.length + 2 + k0 :=
    scanFrom_eq (by omega) (by omega)
      (fun k h1 h2 => by rw [show k = sgnL.length + 2 + (k - (sgnL.length + 2)) by omega, hat_z _ (by omega)]; decide)
      (by rw [show sgnL.length + 2 + k0 = sgnL.length + 2 + k0 + 0 by omega, hat_d 0 (by omega)]; exact beq_eq_false_iff_ne.2 hd0_ne48)
  have hq2 : scanFrom r isDigit (sgnL.length + 2 + k0) = r.length :=
    scanFrom_eq (by omega) (Nat.le_refl _)
      (fun k h1 h2 => by rw [show k = sgnL.length + 2 + k0 + (k - (sgnL.length + 2 + k0)) by omega, hat_d _ (by omega)]; exact hd_at_dig _ (by omega))
      (by rw [at_ge_len (Nat.le_refl _)]; decide)
  unfold strtodParse
  simp only [hp0_eq, hp1, hp2, hat_dot, beq_self_eq_true, ↓reduceIte,
    show sgnL.length + 1 - (sgnL.length + 1) = 0 by omega,
    show sgnL.length + 1 + 1 = sgnL.length + 2 by omega, hq1, hq2,
    Nat.zero_add, show r.length - (sgnL.length + 2 + k0) = d.length by omega,
    show sgnL.length + 2 + k0 - (sgnL.length + 2) = k0 by omega,
    show (d.length == 0) = false by rw [beq_eq_false_iff_ne]; omega, Bool.false_and, Bool.false_eq_true,
    show (MAX_DIGITS < d.length || MAX_DIGITS < k0 + d.length) = false by
      unfold MAX_DIGITS; rw [Bool.or_eq_false_iff, decide_eq_false_iff_not, decide_eq_false_iff_not]; omega,
    at_ge_len (Nat.le_refl r.length), show (0 == 101 || 0 == 69) = false by decide]
  refine ⟨_, rfl, rfl, rfl, ?_⟩
  rw [parsedValue_eq_pow10Q, digitsValue_eq_pow10Q]
  have hnd0_le : (d.length : Int) - ((k0 + d.length : Nat) : Int) ≤ 0 := by omega
  dsimp only; rw [ite_eq_left hnd0_le]
  have hfold : decFold (sigDig r (sgnL.length + 2 + k0) d.length) d.length =
      decFold (fun i => at_ d i - 48) d.length :=
    decFold_congr fun i hi => by
      unfold sigDig sigChar
      rw [ite_eq_left (by omega : (i : Int) < d.length), hat_d i hi]
  rw [hfold]
  congr 2; dsimp only [k0, d]; omega

private theorem parse_case2a {out : DtoaOut} {r : List Nat}
    (hlen1 : out.digits.length = 1)
    (hdig : ∀ c ∈ out.digits, isDigit c = true) (hd0_ne48 : at_ out.digits 0 ≠ 48)
    (hdp_lo : -330 ≤ out.decpt) (hdp_hi : out.decpt ≤ 320)
    (hr_eq : r = ((if out.sign then [45] else []) ++ out.digits) ++ (101 :: fmtExp (out.decpt - 1))) :
    r ≠ [] ∧
    (∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101) ∧
    ∃ p : Parsed, strtodParse r 0 = some p ∧ p.se = r.length ∧ p.sign = out.sign ∧
      parsedValue r p = digitsValue out := by
  let d := out.digits
  have hd_len : d.length = 1 := hlen1
  let sgnL : List Nat := if out.sign then [45] else []
  let exp := out.decpt - 1
  have hr_eq' : r = sgnL ++ (d ++ (101 :: fmtExp exp)) := by rw [hr_eq]; simp [sgnL, d, exp, List.append_assoc]
  have hne_r : r ≠ [] := by rw [hr_eq']; intro h; have := congrArg List.length h; simp [hd_len] at this
  have hch_r : ∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101 := by
    rw [hr_eq]; intro c hc
    simp only [List.mem_append] at hc
    rcases hc with (hc | hc) | hc
    · cases hs : out.sign <;> simp [hs] at hc; exact Or.inr (Or.inl hc)
    · left; exact hdig c hc
    · exact exp_chars_valid (by omega) (by omega) c hc
  refine ⟨hne_r, hch_r, ?_⟩
  have hd0_dig : isDigit (at_ d 0) = true := by
    have h0 : 0 < d.length := by omega
    have hmem : at_ d 0 ∈ d := by
      simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h0, Option.getD_some]
      exact List.getElem_mem h0
    exact hdig _ hmem
  have hd0_bounds : 48 ≤ at_ d 0 ∧ at_ d 0 ≤ 57 := by
    simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at hd0_dig; exact hd0_dig
  have hbody0 : at_ (d ++ (101 :: fmtExp exp)) 0 = at_ d 0 := at_append_left (by omega)
  have hp0_eq := sgn_parse_eq out.sign (d ++ (101 :: fmtExp exp))
    (by rw [hbody0]; omega) (by rw [hbody0]; omega)
  change (if at_ (sgnL ++ (d ++ (101 :: fmtExp exp))) 0 == 45 then (true, 0 + 1)
    else if at_ (sgnL ++ (d ++ (101 :: fmtExp exp))) 0 == 43 then (false, 0 + 1)
    else (false, 0)) = (out.sign, sgnL.length) at hp0_eq
  rw [← hr_eq'] at hp0_eq
  have hat_d0 : at_ r sgnL.length = at_ d 0 := by
    rw [hr_eq', at_append_right (Nat.le_refl _), Nat.sub_self, hbody0]
  have hsd_len : (sgnL ++ d).length = sgnL.length + 1 := by simp [hd_len]
  have hat_e : at_ r (sgnL.length + 1) = 101 := by
    rw [hr_eq, show (if out.sign then [45] else []) ++ out.digits = sgnL ++ d from rfl,
      ← hsd_len, at_append_right (Nat.le_refl _), Nat.sub_self]; rfl
  have hp1 : scanFrom r (· == 48) sgnL.length = sgnL.length :=
    scanFrom_eq (Nat.le_refl _) (by rw [hr_eq']; simp) (fun k h1 h2 => by omega)
      (by rw [hat_d0]; exact beq_eq_false_iff_ne.2 hd0_ne48)
  have hp2 : scanFrom r isDigit sgnL.length = sgnL.length + 1 :=
    scanFrom_eq (by omega) (by rw [hr_eq']; simp [hd_len])
      (fun k h1 h2 => by rw [show k = sgnL.length by omega, hat_d0]; exact hd0_dig)
      (by rw [hat_e]; decide)
  have hsuf := parse_suf_eq true exp (sgnL ++ d) (by dsimp only [exp]; omega) (by dsimp only [exp]; omega)
    (fun h => by cases h)
  dsimp only at hsuf
  simp only [↓reduceIte] at hsuf
  rw [show (sgnL ++ d) ++ 101 :: fmtExp exp = r from hr_eq.symm, hsd_len] at hsuf
  have hne46 : (at_ r (sgnL.length + 1) == 46) = false := by rw [hat_e]; decide
  unfold strtodParse
  simp only [hp0_eq, hp1, hp2, hne46, Bool.false_eq_true, ↓reduceIte,
    show sgnL.length + 1 - sgnL.length = 1 by omega,
    show (1 == 0) = false by decide, Bool.false_and,
    show (MAX_DIGITS < 1 || MAX_DIGITS < 0) = false by decide]
  rw [hsuf]; dsimp only
  refine ⟨_, rfl, rfl, rfl, ?_⟩
  rw [parsedValue_eq_pow10Q, digitsValue_eq_pow10Q]
  dsimp only
  rw [show ((1 : Nat) : Int) - ((0 : Nat) : Int) = 1 by decide,
    ite_eq_right (by decide : ¬((1 : Int) ≤ 0))]
  have hfold : decFold (sigDig r sgnL.length 1) 1 = decFold (fun i => at_ d i - 48) d.length := by
    rw [hd_len]
    exact decFold_congr fun i hi => by
      have hi0 : i = 0 := by omega
      subst hi0; unfold sigDig sigChar
      rw [ite_eq_left (by decide : ((0 : Nat) : Int) < 1), Nat.add_zero, hat_d0]
  rw [hfold]; congr 2; dsimp only [exp, d]; omega

private theorem parse_case2b {out : DtoaOut} {r : List Nat} {use_exp : Bool} {exp decpt : Int} {zpad : Nat}
    (hlen1 : 1 ≤ out.digits.length) (hlen41 : out.digits.length ≤ 41)
    (hdig : ∀ c ∈ out.digits, isDigit c = true) (hd0_ne48 : at_ out.digits 0 ≠ 48)
    (hdec_pos : 0 < decpt) (hdec_le : decpt ≤ out.digits.length)
    (hexp_lo : -335 ≤ exp) (hexp_hi : exp ≤ 325)
    (hf0 : use_exp = false → exp = 0) (hexp_dp : exp + decpt = out.decpt)
    (hzpad_le : zpad ≤ 1)
    (hfrac_pos : 1 ≤ (out.digits.drop decpt.toNat ++ List.replicate zpad 48).length)
    (hr_eq : r = ((if out.sign then [45] else []) ++ out.digits.take decpt.toNat ++ [46] ++
        (out.digits.drop decpt.toNat ++ List.replicate zpad 48)) ++
        (if use_exp then 101 :: fmtExp exp else [])) :
    r ≠ [] ∧
    (∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101) ∧
    ∃ p : Parsed, strtodParse r 0 = some p ∧ p.se = r.length ∧ p.sign = out.sign ∧
      parsedValue r p = digitsValue out := by
  let d := out.digits
  have hd_len : d.length = out.digits.length := rfl
  let sgnL : List Nat := if out.sign then [45] else []
  let fracD := d.drop decpt.toNat ++ List.replicate zpad 48
  let pre := sgnL ++ d.take decpt.toNat ++ [46] ++ fracD
  have hd_at_dig : ∀ i < d.length, isDigit (at_ d i) = true := fun i hi => by
    have hmem : at_ d i ∈ d := by
      simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some]
      exact List.getElem_mem hi
    exact hdig _ hmem
  have hfrac_dig : ∀ c ∈ fracD, isDigit c = true := fun c hc => by
    simp only [fracD, List.mem_append, List.mem_replicate] at hc
    rcases hc with hc | ⟨_, rfl⟩
    · exact hdig c (List.mem_of_mem_drop hc)
    · decide
  have hr_pre : r = pre ++ (if use_exp then 101 :: fmtExp exp else []) := hr_eq
  have hne_r : r ≠ [] := by rw [hr_pre]; intro h; have := congrArg List.length h; simp [pre] at this
  have hch_r : ∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101 := by
    rw [hr_pre]; intro c hc
    simp only [List.mem_append, pre, List.mem_singleton] at hc
    rcases hc with (((hc | hc) | rfl) | hc) | hc
    · cases hs : out.sign <;> simp [sgnL, hs] at hc; exact Or.inr (Or.inl hc)
    · left; exact hdig c (List.mem_of_mem_take hc)
    · right; right; right; left; rfl
    · left; exact hfrac_dig c hc
    · cases hue : use_exp
      · simp [hue] at hc
      · simp only [hue, ↓reduceIte] at hc; exact exp_chars_valid hexp_lo hexp_hi c hc
  refine ⟨hne_r, hch_r, ?_⟩
  have htake_len : (d.take decpt.toNat).length = decpt.toNat := by simp [hd_len]; omega
  have hfrac_len : fracD.length = (d.length - decpt.toNat) + zpad := by
    simp [fracD, List.length_append, List.length_drop, List.length_replicate]
  have hpre_len : pre.length = sgnL.length + decpt.toNat + 1 + fracD.length := by
    simp [pre, htake_len]; omega
  have hr_eq' : r = sgnL ++ (d.take decpt.toNat ++ [46] ++ fracD ++ (if use_exp then 101 :: fmtExp exp else [])) := by
    rw [hr_pre]; simp [pre, List.append_assoc]
  have hat_take : ∀ j < decpt.toNat, at_ r (sgnL.length + j) = at_ d j := fun j hj => by
    have hsp : r = sgnL ++ (d.take decpt.toNat ++ ([46] ++ fracD ++ (if use_exp then 101 :: fmtExp exp else []))) := by
      rw [hr_pre]; simp [pre, List.append_assoc]
    rw [hsp, at_append_right (by omega), Nat.add_sub_cancel_left, at_append_left (by rw [htake_len]; exact hj)]
    simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_take_of_lt hj]
  have hat_dot : at_ r (sgnL.length + decpt.toNat) = 46 := by
    have hsp : r = (sgnL ++ d.take decpt.toNat) ++ (46 :: (fracD ++ (if use_exp then 101 :: fmtExp exp else []))) := by
      rw [hr_pre]; simp [pre, List.append_assoc]
    have hpl : (sgnL ++ d.take decpt.toNat).length = sgnL.length + decpt.toNat := by simp [htake_len]
    rw [hsp, at_append_right (by rw [hpl]; exact Nat.le_refl _), hpl, Nat.sub_self]; rfl
  have hat_frac : ∀ j < fracD.length, at_ r (sgnL.length + decpt.toNat + 1 + j) = at_ fracD j := fun j hj => by
    have hsp : r = (sgnL ++ d.take decpt.toNat ++ [46]) ++ (fracD ++ (if use_exp then 101 :: fmtExp exp else [])) := by
      rw [hr_pre]; simp [pre, List.append_assoc]
    have hpl : (sgnL ++ d.take decpt.toNat ++ [46]).length = sgnL.length + decpt.toNat + 1 := by
      simp [List.length_append, htake_len]; omega
    rw [hsp, at_append_right (by rw [hpl]; omega), hpl, Nat.add_sub_cancel_left, at_append_left hj]
  have hat_after : isDigit (at_ r pre.length) = false := by
    rw [hr_pre, at_append_right (Nat.le_refl _), Nat.sub_self]
    cases use_exp
    · simp only [Bool.false_eq_true, ↓reduceIte]; decide
    · simp only [↓reduceIte]; show isDigit 101 = false; decide
  have hd0_dig := hd_at_dig 0 (by omega)
  have hd0_bounds : 48 ≤ at_ d 0 ∧ at_ d 0 ≤ 57 := by
    simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at hd0_dig; exact hd0_dig
  have hbody0 : at_ (d.take decpt.toNat ++ [46] ++ fracD ++ (if use_exp then 101 :: fmtExp exp else [])) 0 = at_ d 0 := by
    rw [List.append_assoc, List.append_assoc, at_append_left (by rw [htake_len]; omega)]
    simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_take_of_lt (by omega : 0 < decpt.toNat)]
  have hp0_eq := sgn_parse_eq out.sign (d.take decpt.toNat ++ [46] ++ fracD ++ (if use_exp then 101 :: fmtExp exp else []))
    (by rw [hbody0]; omega) (by rw [hbody0]; omega)
  change (if at_ (sgnL ++ (d.take decpt.toNat ++ [46] ++ fracD ++ (if use_exp then 101 :: fmtExp exp else []))) 0 == 45
    then (true, 0 + 1)
    else if at_ (sgnL ++ (d.take decpt.toNat ++ [46] ++ fracD ++ (if use_exp then 101 :: fmtExp exp else []))) 0 == 43
    then (false, 0 + 1) else (false, 0)) = (out.sign, sgnL.length) at hp0_eq
  rw [← hr_eq'] at hp0_eq
  have hp1 : scanFrom r (· == 48) sgnL.length = sgnL.length :=
    scanFrom_eq (Nat.le_refl _) (by rw [hr_pre]; simp [pre]) (fun k h1 h2 => by omega)
      (by rw [show sgnL.length = sgnL.length + 0 by omega, hat_take 0 (by omega)]; exact beq_eq_false_iff_ne.2 hd0_ne48)
  have hp2 : scanFrom r isDigit sgnL.length = sgnL.length + decpt.toNat :=
    scanFrom_eq (by omega) (by rw [hr_pre]; simp [pre, htake_len])
      (fun k h1 h2 => by rw [show k = sgnL.length + (k - sgnL.length) by omega, hat_take _ (by omega)]; exact hd_at_dig _ (by omega))
      (by rw [hat_dot]; decide)
  have hq2 : scanFrom r isDigit (sgnL.length + decpt.toNat + 1) = pre.length :=
    scanFrom_eq (by omega) (by rw [hr_pre]; simp)
      (fun k h1 h2 => by
        rw [show k = sgnL.length + decpt.toNat + 1 + (k - (sgnL.length + decpt.toNat + 1)) by omega,
          hat_frac _ (by omega)]
        have hj : k - (sgnL.length + decpt.toNat + 1) < fracD.length := by omega
        exact hfrac_dig _ (by
          simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj, Option.getD_some]
          exact List.getElem_mem hj))
      hat_after
  have hsuf := parse_suf_eq use_exp exp pre hexp_lo hexp_hi hf0
  dsimp only at hsuf; rw [← hr_pre] at hsuf
  have hfl_eq : pre.length - (sgnL.length + decpt.toNat + 1) = fracD.length := by omega
  have hnd_eq : decpt.toNat + fracD.length = d.length + zpad := by omega
  have hnot_max : (MAX_DIGITS < d.length + zpad || MAX_DIGITS < fracD.length) = false := by
    unfold MAX_DIGITS
    rw [Bool.or_eq_false_iff, decide_eq_false_iff_not, decide_eq_false_iff_not]; omega
  unfold strtodParse
  simp only [hp0_eq, hp1, hp2, hat_dot, beq_self_eq_true, ↓reduceIte,
    show sgnL.length + decpt.toNat - sgnL.length = decpt.toNat by omega,
    show (decpt.toNat == 0) = false by rw [beq_eq_false_iff_ne]; omega, Bool.false_eq_true,
    hq2, Nat.zero_add, hfl_eq, hnd_eq,
    show (d.length + zpad == 0) = false by rw [beq_eq_false_iff_ne]; omega, Bool.false_and, hnot_max]
  rw [hsuf]; dsimp only
  refine ⟨_, rfl, rfl, rfl, ?_⟩
  rw [parsedValue_eq_pow10Q, digitsValue_eq_pow10Q]
  dsimp only
  have hnd0_val : ((d.length + zpad : Nat) : Int) - fracD.length = decpt := by omega
  rw [hnd0_val, ite_eq_right (by omega : ¬(decpt ≤ 0))]
  have hfold_z : decFold (sigDig r sgnL.length decpt) (d.length + zpad) =
      decFold (fun i => at_ d i - 48) d.length * 10 ^ zpad := by
    rw [decFold_zero_suffix (a := d.length) (b := zpad) (fun i hi => by
      unfold sigDig sigChar
      rw [ite_eq_right (by omega : ¬(((d.length + i : Nat) : Int) < decpt)),
        show sgnL.length + (d.length + i + 1) = sgnL.length + decpt.toNat + 1 + (d.length - decpt.toNat + i) by omega,
        hat_frac _ (by omega)]
      dsimp only [fracD]
      have hdl : (d.drop decpt.toNat).length = d.length - decpt.toNat := by simp
      rw [at_append_right (by rw [hdl]; omega), hdl, Nat.add_sub_cancel_left]
      simp [at_, List.getD_eq_getElem?_getD, List.getElem?_replicate, hi])]
    congr 1
    exact decFold_congr fun i hi => by
      unfold sigDig sigChar
      by_cases hi_lt : i < decpt.toNat
      · rw [ite_eq_left (by omega : (i : Int) < decpt), hat_take i hi_lt]
      · rw [ite_eq_right (by omega : ¬((i : Int) < decpt)),
          show sgnL.length + (i + 1) = sgnL.length + decpt.toNat + 1 + (i - decpt.toNat) by omega,
          hat_frac _ (by omega)]
        dsimp only [fracD]
        rw [at_append_left (by simp; omega)]
        simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_drop, show decpt.toNat + (i - decpt.toNat) = i by omega]
  rw [hfold_z, Rat.natCast_mul, ← pow10Q_natCast, Rat.mul_assoc, ← pow10Q_add]
  congr 2; omega

private theorem parse_case3 {out : DtoaOut} {r : List Nat}
    (hlen1 : 1 ≤ out.digits.length)
    (hdig : ∀ c ∈ out.digits, isDigit c = true) (hd0_ne48 : at_ out.digits 0 ≠ 48)
    (hlt_d : (out.digits.length : Int) < out.decpt) (hdp_hi : out.decpt ≤ 16)
    (hr_eq : r = (if out.sign then [45] else []) ++ out.digits ++
        List.replicate (out.decpt - out.digits.length).toNat 48 ++ [46, 48]) :
    r ≠ [] ∧
    (∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101) ∧
    ∃ p : Parsed, strtodParse r 0 = some p ∧ p.se = r.length ∧ p.sign = out.sign ∧
      parsedValue r p = digitsValue out := by
  let d := out.digits
  have hd_len : d.length = out.digits.length := rfl
  let dp := out.decpt
  have hdp_def : dp = out.decpt := rfl
  let sgnL : List Nat := if out.sign then [45] else []
  let zpad := (dp - d.length).toNat
  have hzpad_eq : d.length + zpad = dp.toNat := by dsimp only [zpad]; omega
  have hd_at_dig : ∀ i < d.length, isDigit (at_ d i) = true := fun i hi => by
    have hmem : at_ d i ∈ d := by
      simp only [at_, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some]
      exact List.getElem_mem hi
    exact hdig _ hmem
  have hr_eq' : r = sgnL ++ (d ++ List.replicate zpad 48 ++ [46, 48]) := by
    rw [hr_eq]; simp [sgnL, d, dp, zpad, List.append_assoc]
  have hne_r : r ≠ [] := by rw [hr_eq']; intro h; have := congrArg List.length h; simp at this
  have hch_r : ∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101 := by
    rw [hr_eq]; intro c hc
    simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false, List.mem_replicate] at hc
    rcases hc with ((hc | hc) | ⟨_, rfl⟩) | rfl | rfl
    · cases hs : out.sign <;> simp [hs] at hc; exact Or.inr (Or.inl hc)
    · left; exact hdig c hc
    · left; decide
    · right; right; right; left; rfl
    · left; decide
  refine ⟨hne_r, hch_r, ?_⟩
  have hlen_r : r.length = sgnL.length + dp.toNat + 2 := by
    rw [hr_eq']; simp [List.length_append, List.length_replicate]; omega
  have hd0_dig := hd_at_dig 0 (by omega)
  have hd0_bounds : 48 ≤ at_ d 0 ∧ at_ d 0 ≤ 57 := by
    simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at hd0_dig; exact hd0_dig
  have hbody0 : at_ (d ++ List.replicate zpad 48 ++ [46, 48]) 0 = at_ d 0 := by
    rw [List.append_assoc, at_append_left (by omega)]
  have hp0_eq := sgn_parse_eq out.sign (d ++ List.replicate zpad 48 ++ [46, 48])
    (by rw [hbody0]; omega) (by rw [hbody0]; omega)
  change (if at_ (sgnL ++ (d ++ List.replicate zpad 48 ++ [46, 48])) 0 == 45 then (true, 0 + 1)
    else if at_ (sgnL ++ (d ++ List.replicate zpad 48 ++ [46, 48])) 0 == 43 then (false, 0 + 1)
    else (false, 0)) = (out.sign, sgnL.length) at hp0_eq
  rw [← hr_eq'] at hp0_eq
  have hat_d : ∀ j < d.length, at_ r (sgnL.length + j) = at_ d j := fun j hj => by
    rw [hr_eq', at_append_right (by omega), Nat.add_sub_cancel_left, List.append_assoc, at_append_left hj]
  have hat_z : ∀ j < zpad, at_ r (sgnL.length + d.length + j) = 48 := fun j hj => by
    have hsp : r = (sgnL ++ d) ++ (List.replicate zpad 48 ++ [46, 48]) := by rw [hr_eq']; simp [List.append_assoc]
    have hpl : (sgnL ++ d).length = sgnL.length + d.length := by simp
    rw [hsp, at_append_right (by rw [hpl]; omega), hpl, Nat.add_sub_cancel_left, at_append_left (by simp [hj])]
    simp [at_, List.getD_eq_getElem?_getD, hj]
  have hpl_dz : (sgnL ++ d ++ List.replicate zpad 48).length = sgnL.length + dp.toNat := by
    simp [List.length_append, List.length_replicate]; omega
  have hr_dot : r = (sgnL ++ d ++ List.replicate zpad 48) ++ [46, 48] := by rw [hr_eq]
  have hat_dot : at_ r (sgnL.length + dp.toNat) = 46 := by
    rw [hr_dot, at_append_right (by rw [hpl_dz]; exact Nat.le_refl _), hpl_dz, Nat.sub_self]; rfl
  have hat_last0 : at_ r (sgnL.length + dp.toNat + 1) = 48 := by
    rw [hr_dot, at_append_right (by rw [hpl_dz]; omega), hpl_dz, Nat.add_sub_cancel_left]; rfl
  have hp1 : scanFrom r (· == 48) sgnL.length = sgnL.length :=
    scanFrom_eq (Nat.le_refl _) (by omega) (fun k h1 h2 => by omega)
      (by rw [show sgnL.length = sgnL.length + 0 by omega, hat_d 0 (by omega)]; exact beq_eq_false_iff_ne.2 hd0_ne48)
  have hp2 : scanFrom r isDigit sgnL.length = sgnL.length + dp.toNat :=
    scanFrom_eq (by omega) (by omega)
      (fun k h1 h2 => by
        by_cases hkd : k - sgnL.length < d.length
        · rw [show k = sgnL.length + (k - sgnL.length) by omega, hat_d _ hkd]; exact hd_at_dig _ hkd
        · rw [show k = sgnL.length + d.length + (k - sgnL.length - d.length) by omega,
            hat_z _ (by omega)]; decide)
      (by rw [hat_dot]; decide)
  have hq2 : scanFrom r isDigit (sgnL.length + dp.toNat + 1) = r.length :=
    scanFrom_eq (by omega) (Nat.le_refl _)
      (fun k h1 h2 => by rw [show k = sgnL.length + dp.toNat + 1 by omega, hat_last0]; decide)
      (by rw [at_ge_len (Nat.le_refl _)]; decide)
  have hnot_max : (MAX_DIGITS < dp.toNat + 1 || MAX_DIGITS < 1) = false := by
    unfold MAX_DIGITS; rw [Bool.or_eq_false_iff, decide_eq_false_iff_not, decide_eq_false_iff_not]; omega
  unfold strtodParse
  simp only [hp0_eq, hp1, hp2, hat_dot, beq_self_eq_true, ↓reduceIte,
    show sgnL.length + dp.toNat - sgnL.length = dp.toNat by omega,
    show (dp.toNat == 0) = false by rw [beq_eq_false_iff_ne]; omega, Bool.false_eq_true,
    hq2, Nat.zero_add, show r.length - (sgnL.length + dp.toNat + 1) = 1 by omega,
    show (dp.toNat + 1 == 0) = false by rw [beq_eq_false_iff_ne]; omega, Bool.false_and, hnot_max,
    at_ge_len (Nat.le_refl r.length), show (0 == 101 || 0 == 69) = false by decide]
  refine ⟨_, rfl, rfl, rfl, ?_⟩
  rw [parsedValue_eq_pow10Q, digitsValue_eq_pow10Q]
  dsimp only
  have hnd0_val : ((dp.toNat + 1 : Nat) : Int) - ((1 : Nat) : Int) = dp := by omega
  rw [hnd0_val, ite_eq_right (by omega : ¬(dp ≤ 0))]
  have hfold_z : decFold (sigDig r sgnL.length dp) (dp.toNat + 1) =
      decFold (fun i => at_ d i - 48) d.length * 10 ^ (zpad + 1) := by
    rw [show dp.toNat + 1 = d.length + (zpad + 1) by omega]
    rw [decFold_zero_suffix (a := d.length) (b := zpad + 1) (fun i hi => by
      unfold sigDig sigChar
      by_cases hiz : i < zpad
      · rw [ite_eq_left (by omega : ((d.length + i : Nat) : Int) < dp),
          show sgnL.length + (d.length + i) = sgnL.length + d.length + i by omega, hat_z i hiz]
      · have hi_eq : i = zpad := by omega
        subst hi_eq
        rw [ite_eq_right (by omega : ¬(((d.length + zpad : Nat) : Int) < dp)),
          show sgnL.length + (d.length + zpad + 1) = sgnL.length + dp.toNat + 1 by omega,
          hat_last0])]
    congr 1
    exact decFold_congr fun i hi => by
      unfold sigDig sigChar
      rw [ite_eq_left (by omega : (i : Int) < dp), hat_d i hi]
  rw [hfold_z, Rat.natCast_mul, ← pow10Q_natCast, Rat.mul_assoc, ← pow10Q_add]
  congr 2; dsimp only [zpad]; omega

private theorem formatRRender_parse_spec {out : DtoaOut}
    (hlen1 : 1 ≤ out.digits.length) (hlen41 : out.digits.length ≤ 41)
    (hdig : ∀ c ∈ out.digits, isDigit c = true)
    (hhead : 49 ≤ out.digits.headD 0)
    (hdp_lo : -330 ≤ out.decpt) (hdp_hi : out.decpt ≤ 320) :
    let r := formatRRender out
    r ≠ [] ∧
    (∀ c ∈ r, isDigit c = true ∨ c = 45 ∨ c = 43 ∨ c = 46 ∨ c = 101) ∧
    ∃ p : Parsed, strtodParse r 0 = some p ∧ p.se = r.length ∧ p.sign = out.sign ∧
      parsedValue r p = digitsValue out := by
  intro r
  let d := out.digits
  have hd_len : d.length = out.digits.length := rfl
  let dp := out.decpt
  have hdp_def : dp = out.decpt := rfl
  let use_exp : Bool := decide (dp ≤ -4) || decide (16 < dp)
  let exp : Int := if use_exp then dp - 1 else 0
  let decpt : Int := if use_exp then 1 else dp
  let vstart : Int := if decpt ≤ 0 then decpt - 1 else 0
  let vend : Int :=
    if !use_exp then (if decpt < d.length then d.length else decpt + 1)
    else (if decpt < d.length then d.length else decpt)
  let signP : List Piece := if out.sign then [.chars [45]] else []
  let leftP : List Piece :=
    if decpt ≤ 0 then [.zeros (decpt - vstart).toNat, .chars [46], .zeros (0 - decpt).toNat]
    else [.zeros (0 - vstart).toNat]
  let midP : List Piece :=
    if 0 < decpt && decpt ≤ d.length then [.chars (d.take decpt.toNat), .chars [46], .chars (d.drop decpt.toNat)]
    else [.chars d]
  let rightP : List Piece :=
    if (d.length : Int) < decpt then [.zeros (decpt - d.length).toNat, .chars [46], .zeros (vend - decpt).toNat]
    else [.zeros (vend - d.length).toNat]
  have hd0_ne48 : at_ out.digits 0 ≠ 48 := by
    cases hd : out.digits with
    | nil => rw [hd] at hlen1; simp at hlen1
    | cons a as =>
      rw [hd] at hhead; simp only [List.headD_cons] at hhead
      show a ≠ 48; omega
  have hr_split : r =
      (let b := render (signP ++ leftP ++ midP ++ rightP); if b.getLast? = some 46 then b.dropLast else b) ++
      (if use_exp then 101 :: fmtExp exp else []) := by
    dsimp only [r]; unfold formatRRender
    dsimp only; unfold render
    rw [List.map_append, List.flatten_append]
    have hdd := dropDot_body (signP ++ leftP ++ midP ++ rightP)
    unfold render at hdd; rw [hdd]
    by_cases hue : (decide (out.decpt ≤ -4) || decide (16 < out.decpt)) = true
    · simp only [use_exp, exp, dp, hue, ↓reduceIte, List.map_cons, List.map_nil, Piece.render,
        List.flatten_cons, List.flatten_nil, List.append_nil]
    · simp only [use_exp, dp, Bool.eq_false_iff.2 hue, Bool.false_eq_true, ↓reduceIte, List.map_nil, List.flatten_nil]
  let sgnL : List Nat := if out.sign then [45] else []
  by_cases hle0 : decpt ≤ 0
  · have hue_f : use_exp = false := by
      cases hue : use_exp; rfl
      dsimp only [decpt] at hle0; rw [hue] at hle0; simp at hle0
    have hdp_eq : decpt = dp := by dsimp only [decpt]; rw [hue_f]; rfl
    have hdp_lo3 : -3 ≤ dp := by
      dsimp only [use_exp] at hue_f
      rw [Bool.or_eq_false_iff, decide_eq_false_iff_not, decide_eq_false_iff_not] at hue_f; omega
    have hbody_eq : render (signP ++ leftP ++ midP ++ rightP) =
        sgnL ++ [48, 46] ++ List.replicate (0 - dp).toNat 48 ++ d := by
      have hv_eq : vstart = decpt - 1 := by dsimp only [vstart]; rw [ite_eq_left hle0]
      have hve_eq : vend = d.length := by
        dsimp only [vend]; rw [hue_f]; simp only [Bool.not_false, ↓reduceIte]
        rw [ite_eq_left (by omega)]
      have hmid_f : ((decide (0 < decpt) && decide (decpt ≤ d.length)) = true) → False := by
        simp only [Bool.and_eq_true, decide_eq_true_eq]; omega
      have hnot_lt : ¬((d.length : Int) < decpt) := by omega
      dsimp only [signP, leftP, midP, rightP]
      rw [ite_eq_left hle0, hv_eq, hve_eq, ite_eq_right hmid_f, ite_eq_right hnot_lt, hdp_eq]
      simp only [render, List.map_append, List.map_cons, List.map_nil, Piece.render,
        List.flatten_append, List.flatten_cons, List.flatten_nil,
        show (dp - (dp - 1)).toNat = 1 by omega, show ((d.length : Int) - d.length).toNat = 0 by omega,
        List.replicate_one, List.append_nil, List.append_assoc]
      cases hs : out.sign <;> simp [sgnL, hs, Piece.render]
    have hnot46 : (render (signP ++ leftP ++ midP ++ rightP)).getLast? ≠ some 46 := by
      rw [hbody_eq, getLast?_append_ne _ _ (ne_nil_of_len_pos hlen1)]
      intro heq; have := hdig 46 (mem_of_getLast?_eq heq); revert this; decide
    have hr_eq : r = sgnL ++ [48, 46] ++ List.replicate (0 - dp).toNat 48 ++ d := by
      rw [hr_split]; dsimp only; rw [ite_eq_right hnot46, hue_f, ite_eq_right (by decide), List.append_nil, hbody_eq]
    exact parse_case1 hlen1 hlen41 hdig hd0_ne48 hdp_lo3 (by omega) hr_eq
  · have hdec_pos : 0 < decpt := by omega
    by_cases hle_d : decpt ≤ d.length
    · have hv_eq : vstart = 0 := by dsimp only [vstart]; rw [ite_eq_right hle0]
      have hbody_eq : render (signP ++ leftP ++ midP ++ rightP) =
          sgnL ++ d.take decpt.toNat ++ [46] ++ d.drop decpt.toNat ++ List.replicate (vend - d.length).toNat 48 := by
        have hmid_t : (decide (0 < decpt) && decide (decpt ≤ d.length)) = true := by
          simp only [Bool.and_eq_true, decide_eq_true_eq]; exact ⟨hdec_pos, hle_d⟩
        have hnot_lt : ¬((d.length : Int) < decpt) := by omega
        dsimp only [signP, leftP, midP, rightP]
        rw [ite_eq_right hle0, hv_eq, ite_eq_left hmid_t, ite_eq_right hnot_lt]
        simp only [render, List.map_append, List.map_cons, List.map_nil, Piece.render,
          List.flatten_append, List.flatten_cons, List.flatten_nil,
          show (0 - (0 : Int)).toNat = 0 by decide, List.replicate_zero, List.append_nil, List.nil_append, List.append_assoc]
        cases hs : out.sign <;> simp [sgnL, hs, Piece.render]
      by_cases hdrop : decpt = d.length ∧ use_exp = true
      · have hdec1 : decpt = 1 := by dsimp only [decpt]; rw [hdrop.2]; rfl
        have hlen_eq1 : out.digits.length = 1 := by omega
        have hve1 : vend = 1 := by
          dsimp only [vend]; rw [hdrop.2]; simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
          rw [ite_eq_right (by omega)]; exact hdec1
        have hbody_dot : render (signP ++ leftP ++ midP ++ rightP) = sgnL ++ d ++ [46] := by
          rw [hbody_eq, hdec1, hve1, show (1 : Int).toNat = 1 by decide,
            List.take_of_length_le (by omega), List.drop_of_length_le (by omega),
            show (1 - (d.length : Int)).toNat = 0 by omega,
            List.replicate_zero, List.append_nil, List.append_nil]
        have hr_eq : r = (sgnL ++ d) ++ (101 :: fmtExp (dp - 1)) := by
          rw [hr_split]; dsimp only
          rw [hbody_dot, getLast?_append_ne _ _ (List.cons_ne_nil _ _),
            List.getLast?_singleton, ite_eq_left rfl, dropLast_append_ne _ _ (List.cons_ne_nil _ _),
            List.dropLast_singleton, List.append_nil, hdrop.2, ite_eq_left rfl]
          dsimp only [exp]; rw [hdrop.2]; rfl
        exact parse_case2a hlen_eq1 hdig hd0_ne48 hdp_lo hdp_hi hr_eq
      · have hextra : 1 ≤ (d.drop decpt.toNat ++ List.replicate (vend - d.length).toNat 48).length := by
          simp only [List.length_append, List.length_drop, List.length_replicate]
          by_cases hlt : decpt < d.length
          · omega
          · have heq : decpt = d.length := by omega
            have hue_f : use_exp = false := by cases hue : use_exp; rfl; exact absurd ⟨heq, hue⟩ hdrop
            have hve : vend = decpt + 1 := by
              dsimp only [vend]; rw [hue_f]; simp only [Bool.not_false, ↓reduceIte]
              rw [ite_eq_right (by omega)]
            omega
        have hfrac_dig : ∀ c ∈ (d.drop decpt.toNat ++ List.replicate (vend - d.length).toNat 48), isDigit c = true := by
          intro c hc; simp only [List.mem_append, List.mem_replicate] at hc
          rcases hc with hc | ⟨_, rfl⟩
          · exact hdig c (List.mem_of_mem_drop hc)
          · decide
        have hnot46 : (render (signP ++ leftP ++ midP ++ rightP)).getLast? ≠ some 46 := by
          have hb : render (signP ++ leftP ++ midP ++ rightP) =
              sgnL ++ d.take decpt.toNat ++ [46] ++ (d.drop decpt.toNat ++ List.replicate (vend - d.length).toNat 48) := by
            rw [hbody_eq]; simp [List.append_assoc]
          rw [hb, getLast?_append_ne _ _ (ne_nil_of_len_pos hextra)]
          intro heq; have := hfrac_dig 46 (mem_of_getLast?_eq heq); revert this; decide
        have hr_eq : r = (sgnL ++ d.take decpt.toNat ++ [46] ++
            (d.drop decpt.toNat ++ List.replicate (vend - d.length).toNat 48)) ++
            (if use_exp then 101 :: fmtExp exp else []) := by
          rw [hr_split]; dsimp only; rw [ite_eq_right hnot46, hbody_eq]; simp [List.append_assoc]
        have hzpad_le : (vend - d.length).toNat ≤ 1 := by
          dsimp only [vend]; cases use_exp <;> by_cases hlt : decpt < d.length <;> simp [hlt] <;> omega
        have hexp_lo' : -335 ≤ exp := by
          dsimp only [exp]; cases use_exp <;> simp <;> omega
        have hexp_hi' : exp ≤ 325 := by
          dsimp only [exp]; cases use_exp <;> simp <;> omega
        exact parse_case2b hlen1 hlen41 hdig hd0_ne48 hdec_pos hle_d
          hexp_lo' hexp_hi'
          (fun hf => by dsimp only [exp]; rw [hf]; rfl)
          (by dsimp only [exp, decpt]; cases use_exp <;> simp <;> omega)
          hzpad_le hextra hr_eq
    · have hue_f : use_exp = false := by
        cases hue : use_exp; rfl
        dsimp only [decpt] at hle_d; rw [hue] at hle_d; simp at hle_d; omega
      have hdp_eq : decpt = dp := by dsimp only [decpt]; rw [hue_f]; rfl
      have hdp_hi16 : dp ≤ 16 := by
        dsimp only [use_exp] at hue_f
        rw [Bool.or_eq_false_iff, decide_eq_false_iff_not, decide_eq_false_iff_not] at hue_f; omega
      have hlt_d : (d.length : Int) < decpt := by omega
      have hv_eq : vstart = 0 := by dsimp only [vstart]; rw [ite_eq_right hle0]
      have hve_eq : vend = decpt + 1 := by
        dsimp only [vend]; rw [hue_f]; simp only [Bool.not_false, ↓reduceIte]
        rw [ite_eq_right (by omega)]
      have hbody_eq : render (signP ++ leftP ++ midP ++ rightP) =
          sgnL ++ d ++ List.replicate (dp - d.length).toNat 48 ++ [46, 48] := by
        have hmid_f : ((decide (0 < decpt) && decide (decpt ≤ d.length)) = true) → False := by
          simp only [Bool.and_eq_true, decide_eq_true_eq]; omega
        dsimp only [signP, leftP, midP, rightP]
        rw [ite_eq_right hle0, hv_eq, hve_eq, ite_eq_right hmid_f, ite_eq_left hlt_d, hdp_eq]
        simp only [render, List.map_append, List.map_cons, List.map_nil, Piece.render,
          List.flatten_append, List.flatten_cons, List.flatten_nil,
          show (0 - (0 : Int)).toNat = 0 by decide, show (dp + 1 - dp).toNat = 1 by omega,
          List.replicate_zero, List.replicate_one, List.append_nil, List.nil_append, List.append_assoc]
        cases hs : out.sign <;> simp [sgnL, hs, Piece.render]
      have hnot46 : (render (signP ++ leftP ++ midP ++ rightP)).getLast? ≠ some 46 := by
        rw [hbody_eq, getLast?_append_ne _ _ (List.cons_ne_nil _ _)]; decide
      have hr_eq : r = sgnL ++ d ++ List.replicate (dp - d.length).toNat 48 ++ [46, 48] := by
        rw [hr_split]; dsimp only; rw [ite_eq_right hnot46, hue_f, ite_eq_right (by decide), List.append_nil, hbody_eq]
      exact parse_case3 hlen1 hdig hd0_ne48 (by omega) hdp_hi16 hr_eq

/-! ## 6. Main Theorem: `reprRoundTrip_proven` -/

private theorem repr_zero_false :
    float_repr (F64.zero false) = some [48, 46, 48] ∧ PyFloat_FromString (.bytes [48, 46, 48]) = .ok (F64.zero false) := by
  decide +kernel

private theorem repr_zero_true :
    float_repr (F64.zero true) = some [45, 48, 46, 48] ∧ PyFloat_FromString (.bytes [45, 48, 46, 48]) = .ok (F64.zero true) := by
  decide +kernel

theorem reprRoundTrip_proven : ReprRoundTrip := by
  intro x hx
  by_cases hz : x.isZero = true
  · have hcases : x = F64.zero false ∨ x = F64.zero true := by
      unfold F64.isZero at hz
      simp only [Bool.and_eq_true, beq_iff_eq] at hz
      have hbe : x.bexp = 0 := hz.1
      have hfr : x.frac = 0 := hz.2
      unfold F64.bexp at hbe; unfold F64.frac at hfr
      have hlt := x.isLt
      cases hs : x.sign
      · left; apply F64.ext
        unfold F64.sign at hs; simp only [decide_eq_false_iff_not, Nat.not_le] at hs
        show x.bits = 0; omega
      · right; apply F64.ext
        unfold F64.sign at hs; simp only [decide_eq_true_eq] at hs
        show x.bits = 2 ^ 63; omega
    rcases hcases with rfl | rfl
    · exact ⟨[48, 46, 48], repr_zero_false.1, repr_zero_false.2⟩
    · exact ⟨[45, 48, 46, 48], repr_zero_true.1, repr_zero_true.2⟩
  · have hzf : x.isZero = false := by cases h : x.isZero; rfl; exact absurd h hz
    have habs := abs_fields x
    have huf : x.abs.isFinite = true := by unfold F64.isFinite at hx ⊢; rw [habs.2.1]; exact hx
    have hus : x.abs.sign = false := habs.1
    have huz : x.abs.isZero = false := by
      unfold F64.isZero at hzf ⊢; rw [habs.2.1, habs.2.2]; exact hzf
    obtain ⟨out0, hout0, hrt0, _, hlen1, hlen41, hdig, hhead, hdp_lo, hdp_hi⟩ :=
      dtoa_mode0_wf huf hus huz
    let out : DtoaOut := { out0 with sign := x.sign }
    have hout : _Py_dg_dtoa x 0 0 = some out := by
      rw [dtoa_mode0_abs_sign x, hout0]; rfl
    have h0dig : isDigit (out.digits.headD 0) = true := by
      cases hd : out.digits with
      | nil => rw [hd] at hlen1; simp at hlen1
      | cons a as => exact hdig a (by rw [hd]; exact List.mem_cons_self)
    have hrepr_eq : float_repr x = some (formatRRender out) :=
      float_repr_eq_formatRRender hout h0dig
    obtain ⟨hr_ne, hr_chars, p, hparse, hp_se, hp_sign, hp_val⟩ :=
      formatRRender_parse_spec (out := out) hlen1 hlen41 hdig hhead hdp_lo hdp_hi
    let r := formatRRender out
    refine ⟨r, hrepr_eq, ?_⟩
    have hno := no_underscore_or_space_of_valid hr_ne hr_chars
    have hstrtod := strtodCorrectlyRounded_proven r 0 p hparse
    have hdval : digitsValue out = digitsValue out0 := rfl
    rw [hp_val, hdval, hrt0] at hstrtod
    cases habs_res : strtodAbs r p with
    | none => rw [habs_res] at hstrtod; cases hstrtod
    | some v =>
      rw [habs_res] at hstrtod
      simp only [Option.map, Option.some.injEq] at hstrtod
      obtain ⟨rv, er⟩ := v
      dsimp only at hstrtod; subst hstrtod
      have hval_eq : strtodValue r p = some (x, er) := by
        unfold strtodValue; rw [habs_res]; simp only [Option.map, hp_sign]
        exact congrArg (fun z => some (z, er)) (abs_neg_restore x)
      have hdg_eq : _Py_dg_strtod r 0 = some (x, r.length, er) := by
        unfold _Py_dg_strtod; rw [hparse]; dsimp only; rw [hval_eq, hp_se]
      have hlen_pos : 1 ≤ r.length := len_pos_of_ne_nil hr_ne
      have hlen_ne0 : (r.length == 0) = false := beq_eq_false_iff_ne.2 (by omega)
      have hascii : _PyOS_ascii_strtod r 0 = some (x, r.length, er) := by
        unfold _PyOS_ascii_strtod; rw [hdg_eq]; simp [hlen_ne0]
      have hstd : PyOS_string_to_double r 0 true none = some (.ok x, r.length) := by
        unfold PyOS_string_to_double; rw [hascii]; simp [hlen_ne0]
      unfold PyFloat_FromString _Py_string_to_number_with_underscores
      dsimp only
      rw [ite_eq_left hno.1]
      unfold float_from_string_inner
      rw [hno.2.1, ite_eq_right (by simp only [beq_iff_eq]; omega),
        hno.2.2, hstd]
      simp [r]

end PyLean.Binary64
