import PyLean.Binary64.DtoaDigits

/-!
Proof of `DtoaShortestRoundTrip` (`dtoa-shortest-roundtrip`):
for every positive nonzero finite `x : F64`, `_Py_dg_dtoa x 0 0` returns digits
whose exact decimal value rounds back to `x`.
-/

namespace PyLean.Binary64

open F64 Bigint

private theorem rat_div_lt_div_right' {a b c : Rat} (hc : 0 < c) : a / c < b / c ↔ a < b := by
  rw [Rat.div_def, Rat.div_def]
  exact ⟨fun h => rat_lt_of_mul_lt_mul_right' h (rat_inv_pos hc),
         fun h => Rat.mul_lt_mul_of_pos_right h (rat_inv_pos hc)⟩

/-! ## 1. Exactness of `smallIntDigits` in mode 0 -/

theorem smallIntDigits_mode0_exact {k : Nat} (hk : k ≤ 14) {x_rat : Rat} :
    ∀ (fuel : Nat) (i : Nat) (u : F64) (m t : Nat) (s : List Nat),
    1 ≤ i → u.isFinite = true → u.toRat = (m : Rat) → m < 10 * 10 ^ k →
    10 ^ k ∣ 10 ^ t * m → t < fuel →
    (revDigitsNat s : Rat) * pow10Q ((k : Int) + 1 - s.length) +
        (m : Rat) * pow10Q (-(s.length : Int)) = x_rat →
    let r := smallIntDigits (tens k) (-1) fuel i u s (k : Int)
    digitsValue { digits := r.1.reverse, decpt := r.2 + 1, sign := false } = x_rat
  | 0, _, _, _, _, _, _, _, _, _, _, htf, _ => by omega
  | fuel + 1, i, u, m, t, s, hi, huf, hur, hmlt, hdvd, htf, hinv => by
    dsimp only
    unfold smallIntDigits
    obtain ⟨hq_lt, hrm, hdiv_trunc, hu1f, hu1r, hu1z_iff, hmul⟩ :=
      smallIntDigits_step hk huf hur hmlt
    let q := m / 10 ^ k
    let r := m % 10 ^ k
    let u1 := F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))
    have hdm : 10 ^ k * q + r = m := Nat.div_add_mod m (10 ^ k)
    have hq_nat : (q : Int).toNat = q := Int.toNat_natCast q
    let s' := (48 + q) :: s
    have hs'_rev : revDigitsNat s' = 10 * revDigitsNat s + q := by
      rw [revDigitsNat_cons, show 48 + q - 48 = q by omega]
    have hinv_split : (revDigitsNat s' : Rat) * pow10Q ((k : Int) + 1 - s'.length) +
        (r : Rat) * pow10Q (-(s.length : Int)) = x_rat := by
      rw [hs'_rev, List.length_cons, Rat.natCast_add, Rat.natCast_mul,
        show (10 : Nat) = 10 from rfl,
        show ((k : Int) + 1 - ((s.length + 1 : Nat) : Int)) = (k : Int) - s.length by omega]
      have hterm1 : (10 : Rat) * (revDigitsNat s : Rat) * pow10Q ((k : Int) - s.length) =
          (revDigitsNat s : Rat) * pow10Q ((k : Int) + 1 - s.length) := by
        rw [show (k : Int) + 1 - s.length = ((k : Int) - s.length) + 1 by omega, pow10Q_succ]
        grind
      have hterm2 : (q : Rat) * pow10Q ((k : Int) - s.length) =
          ((10 ^ k * q : Nat) : Rat) * pow10Q (-(s.length : Int)) := by
        rw [Rat.natCast_mul, ← pow10Q_natCast k,
          show (k : Int) - s.length = (k : Int) + -(s.length : Int) by omega, pow10Q_add]
        grind
      have hm_eq : (m : Rat) = ((10 ^ k * q : Nat) : Rat) + (r : Rat) := by
        exact_mod_cast hdm.symm
      rw [← hinv, hm_eq]
      rw [Rat.add_mul, Rat.add_mul, show ((10 : Nat) : Rat) = 10 from rfl, hterm1, hterm2]
      grind
    simp only [hdiv_trunc, hq_nat]
    change digitsValue
      { digits := (if u1.isZero = true then (s', (k : Int))
                   else if ((i : Int) == -1) = true then
                     if F64.gt (F64.add u1 u1) (tens k) || (F64.eq (F64.add u1 u1) (tens k) && (q : Int) % 2 == 1) then
                       bumpUp s' (k : Int)
                     else (s'.dropWhile (· == 48), (k : Int))
                   else smallIntDigits (tens k) (-1) fuel (i + 1) (F64.mul u1 (F64.ofInt 10)) s' (k : Int)).1.reverse,
        decpt := (if u1.isZero = true then (s', (k : Int))
                   else if ((i : Int) == -1) = true then
                     if F64.gt (F64.add u1 u1) (tens k) || (F64.eq (F64.add u1 u1) (tens k) && (q : Int) % 2 == 1) then
                       bumpUp s' (k : Int)
                     else (s'.dropWhile (· == 48), (k : Int))
                   else smallIntDigits (tens k) (-1) fuel (i + 1) (F64.mul u1 (F64.ofInt 10)) s' (k : Int)).2 + 1,
        sign := false } = x_rat
    by_cases hrz : r = 0
    · have hu1z : u1.isZero = true := hu1z_iff.2 hrz
      rw [ite_eq_left hu1z, digitsValue_finish]
      rw [hrz, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, Rat.add_zero] at hinv_split
      exact hinv_split
    · have hu1nz : u1.isZero = false := Bool.eq_false_iff.2 (fun h => hrz (hu1z_iff.1 h))
      have hne_m1 : ((i : Int) == -1) = false := by
        simp only [beq_eq_false_iff_ne, ne_eq]; omega
      rw [ite_eq_right (by simp [hu1nz]), ite_eq_right (by simp [hne_m1])]
      obtain ⟨hmf, hmr⟩ := hmul hrz
      have ht_pos : 0 < t := by
        refine Classical.byContradiction fun hc => ?_
        have ht0 : t = 0 := by omega
        subst ht0
        simp only [Nat.pow_zero, Nat.one_mul] at hdvd
        have h1 : 10 ^ k ∣ r := by
          have : m - q * 10 ^ k = r := by have := Nat.mul_comm q (10 ^ k); omega
          rw [← this]; exact Nat.dvd_sub hdvd ⟨q, by rw [Nat.mul_comm]⟩
        exact hrz (Nat.eq_zero_of_dvd_of_lt h1 hrm)
      have hdvd' : 10 ^ k ∣ 10 ^ (t - 1) * (r * 10) := by
        have hpow : 10 ^ t = 10 ^ (t - 1) * 10 := by
          have := Nat.pow_succ 10 (t - 1)
          rw [Nat.succ_eq_add_one, Nat.sub_add_cancel ht_pos] at this
          exact this
        have heq : 10 ^ t * m = 10 ^ t * (q * 10 ^ k) + 10 ^ (t - 1) * (r * 10) := by
          have : m = 10 ^ k * q + r := hdm.symm
          rw [this, Nat.mul_add]; congr 1
          · rw [Nat.mul_comm q]
          · rw [hpow, Nat.mul_assoc, Nat.mul_comm 10 r]
        have hd1 : 10 ^ k ∣ 10 ^ t * (q * 10 ^ k) :=
          ⟨10 ^ t * q, by rw [Nat.mul_comm (10 ^ k) (10 ^ t * q), Nat.mul_assoc]⟩
        have : 10 ^ t * m - 10 ^ t * (q * 10 ^ k) = 10 ^ (t - 1) * (r * 10) := by omega
        rw [← this]; exact Nat.dvd_sub hdvd hd1
      have hinv' : (revDigitsNat s' : Rat) * pow10Q ((k : Int) + 1 - s'.length) +
          ((r * 10 : Nat) : Rat) * pow10Q (-(s'.length : Int)) = x_rat := by
        have hterm : ((r * 10 : Nat) : Rat) * pow10Q (-(s'.length : Int)) =
            (r : Rat) * pow10Q (-(s.length : Int)) := by
          rw [Rat.natCast_mul, List.length_cons, show ((10 : Nat) : Rat) = 10 from rfl,
            show -(s.length : Int) = -((s.length + 1 : Nat) : Int) + 1 by omega, pow10Q_succ]
          grind
        rw [hterm]; exact hinv_split
      exact smallIntDigits_mode0_exact hk fuel (i + 1) _ (r * 10) (t - 1) s'
        (by omega) hmf hmr (by omega) hdvd' (by omega) hinv'

/-! ## 2. Bit-level characterizations for `dtoaBig` mode 0 -/

private theorem exp_bndry_extract (be hi : Nat) (hbe : be < 2048) (hhi : hi < 2 ^ 20) :
    (be * 2 ^ 20 + hi) &&& (2046 * 2 ^ 20) = (be / 2) * 2 ^ 21 := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [Nat.testBit_and, show be * 2 ^ 20 + hi = hi + be * 2 ^ 20 by omega]
  by_cases hlt : i < 21
  · have h2 : (2046 * 2 ^ 20).testBit i = false := by
      rw [show 2046 * 2 ^ 20 = 1023 <<< 21 by decide, Nat.testBit_shiftLeft]
      simp [show ¬ 21 ≤ i by omega]
    have h3 : ((be / 2) * 2 ^ 21).testBit i = false := by
      rw [show (be / 2) * 2 ^ 21 = (be / 2) <<< 21 from by rw [Nat.shiftLeft_eq], Nat.testBit_shiftLeft]
      simp [show ¬ 21 ≤ i by omega]
    rw [h2, h3, Bool.and_false]
  · have hge : 21 ≤ i := by omega
    have h1 : (hi + be * 2 ^ 20).testBit i = be.testBit (i - 20) := by
      rw [show hi + be * 2 ^ 20 = (be <<< 20) ||| hi from by
            rw [Nat.shiftLeft_eq, Nat.add_comm hi (be * 2 ^ 20), Nat.mul_comm be (2 ^ 20),
                Nat.two_pow_add_eq_or_of_lt hhi, Nat.mul_comm (2 ^ 20) be],
          Nat.testBit_or, Nat.testBit_shiftLeft,
          Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hhi (Nat.pow_le_pow_right (by decide : 0 < 2) (show 20 ≤ i by omega)))]
      simp [show 20 ≤ i by omega]
    have h2 : (2046 * 2 ^ 20).testBit i = (1023 : Nat).testBit (i - 21) := by
      rw [show 2046 * 2 ^ 20 = 1023 <<< 21 by decide, Nat.testBit_shiftLeft]
      simp [hge]
    have h3 : ((be / 2) * 2 ^ 21).testBit i = be.testBit (i - 20) := by
      rw [show (be / 2) * 2 ^ 21 = (be / 2) <<< 21 from by rw [Nat.shiftLeft_eq], Nat.testBit_shiftLeft,
          Nat.testBit_div_two]
      simp [hge, show i - 21 + 1 = i - 20 by omega]
    rw [h1, h2, h3]
    by_cases h10 : i - 21 < 10
    · have : (1023 : Nat).testBit (i - 21) = true := by
        rw [show (1023 : Nat) = 2 ^ 10 - 1 by decide, Nat.testBit_two_pow_sub_one]; simp [h10]
      rw [this, Bool.and_true]
    · have hzero : be.testBit (i - 20) = false :=
        Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (show be < 2 ^ 11 from hbe)
          (Nat.pow_le_pow_right (by decide : 0 < 2) (show 11 ≤ i - 20 by omega)))
      rw [hzero, Bool.false_and]

theorem spec_case_iff {u : F64} (hs : u.sign = false) :
    (word1 u == 0 && (word0 u &&& Bndry_mask) == 0 &&
      (word0 u &&& (Exp_mask &&& 0xffefffff)) != 0) = true ↔
      2 ≤ u.bexp ∧ u.frac = 0 := by
  obtain ⟨hw0, hw1, hfh⟩ := word_parts u
  simp only [hs, Bool.false_eq_true, ↓reduceIte, Nat.zero_add] at hw0
  have hfr : word0 u &&& Bndry_mask = u.frac / 2 ^ 32 := by
    rw [show Bndry_mask = Frac_mask by decide]; exact frac_word u
  have hexp : word0 u &&& (Exp_mask &&& 0xffefffff) = (u.bexp / 2) * 2 ^ 21 := by
    rw [hw0, show Exp_mask &&& 0xffefffff = 2046 * 2 ^ 20 by decide]
    exact exp_bndry_extract u.bexp (u.frac / 2 ^ 32) (bexp_lt u) hfh
  simp only [hw1, hfr, hexp, Bool.and_eq_true, beq_iff_eq, bne_iff_ne, ne_eq]
  constructor
  · intro ⟨⟨h1, h2⟩, h3⟩
    exact ⟨by omega, by omega⟩
  · intro ⟨hbe, hf0⟩
    exact ⟨⟨by simp [hf0], by simp [hf0]⟩, by omega⟩

theorem even_iff {u : F64} : (word1 u % 2 == 0) = true ↔ u.mant % 2 = 0 := by
  obtain ⟨_, hw1, _⟩ := word_parts u
  rw [hw1, beq_iff_eq]
  unfold F64.mant
  split <;> omega

theorem dtoaBig_i0_eq {u : F64} {b0 : Bigint} {be : Int} {bbits : Nat}
    (hf : u.isFinite = true) (hs : u.sign = false) (hz : u.isZero = false)
    (hb_val : (b0.val : Rat) * pw be = u.toRat)
    (hbe_lo : -1074 ≤ be) (hbb_lo : 1 ≤ bbits) (hbb_hi : bbits ≤ 53)
    (hb_lb : 2 ^ (bbits - 1) ≤ b0.val) (hb_ub : b0.val < 2 ^ bbits) :
    let i0 : Int := if decide (u.bexp = 0) then be + ((Bias : Int) + (P - 1) - 1 + 1)
                    else 1 + (P : Int) - bbits
    i0 = be - u.lsbExp + 1 ∧ 1 ≤ i0 := by
  dsimp only
  by_cases h0 : u.bexp = 0
  · simp only [h0, decide_true, ↓reduceIte]
    have hlsb : u.lsbExp = -1074 := by unfold F64.lsbExp; simp [h0]
    rw [hlsb]
    unfold Bias P
    omega
  · simp only [h0, decide_false, Bool.false_eq_true, ↓reduceIte]
    let sh : Nat := 53 - bbits
    have hval' : u.toRat = ((b0.val * 2 ^ sh : Nat) : Rat) * pw (be - sh) := by
      rw [← hb_val, Rat.natCast_mul, ← pw_natCast sh, Rat.mul_assoc, ← pw_add]
      exact congrArg ((b0.val : Rat) * pw ·) (by omega)
    have hm_lo : 2 ^ 52 ≤ b0.val * 2 ^ sh := by
      have := Nat.mul_le_mul_right (2 ^ sh) hb_lb
      rwa [← Nat.pow_add, show bbits - 1 + sh = 52 by omega] at this
    have hm_hi : b0.val * 2 ^ sh < 2 ^ 53 := by
      have := Nat.mul_lt_mul_of_pos_right hb_ub (Nat.two_pow_pos sh)
      rwa [← Nat.pow_add, show bbits + sh = 53 by omega] at this
    have he_ge : -1074 ≤ be - sh := by
      have := lsbExp_ge u
      have hu_eq : u.toRat = (u.mant : Rat) * pw u.lsbExp := by
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
      refine Classical.byContradiction fun hc => ?_
      have hlt : be - sh < u.lsbExp := by omega
      have hxm : 2 ^ 52 ≤ u.mant := by unfold F64.mant; simp [h0]
      rw [hu_eq] at hval'
      exact canon_no_lt hm_hi hxm hval'.symm hlt
    have hlsb := (eq_lsbExp_mant_of_canon hf hs hz hm_hi (Or.inl hm_lo) he_ge hval').1
    unfold P
    omega

/-! ## 3. Mode-0 `dtoaBig` setup -/

private theorem dtoaBig_mode0_setup {u : F64} {b0 : Bigint} {be : Int} {bbits : Nat}
    {denorm k_check : Bool} {b20 s20 : Int} {b5 s5 : Nat} {k0 ilim0 ilim1 ndigits : Int}
    (hf : u.isFinite = true) (hs : u.sign = false) (hz : u.isZero = false)
    (hb0_norm : Normal b0) (hb0_nz : b0.val ≠ 0)
    (hbe_lo : -1074 ≤ be) (hbe_hi : be ≤ 1023)
    (hbb_lo : 1 ≤ bbits) (hbb_hi : bbits ≤ 53)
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
      Normal b3 ∧ Normal S1 ∧ Normal mlo ∧ Normal mhi4 ∧
      2 ^ 27 ≤ S1.top ∧ S1.top < 2 ^ 28 ∧
      b3.val < 10 * S1.val ∧
      (b3.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q k ∧
      (mlo.val : Rat) / (S1.val : Rat) = dtoaHalfLo u / pow10Q k ∧
      (mhi4.val : Rat) / (S1.val : Rat) = dtoaHalfHi u / pow10Q k ∧
      S1.val < 10 ^ 39 * mhi4.val := by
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
  have hp2_mdiff : p2.2.1 - p2.2.2 = b20 - s20 - i0 := by
    dsimp only [p2]; split <;> simp only [Int.min_def] <;> (try split) <;> omega
  let p3 : Bigint × Bigint :=
    if 0 < b5 then
      let mh := pow5mult (i2b 1) b5
      (mult mh b0, mh)
    else (b0, i2b 1)
  have hb1_spec : Normal p3.1 ∧ p3.1.val = b0.val * 5 ^ b5 ∧
      Normal p3.2 ∧ p3.2.val = 5 ^ b5 := by
    dsimp only [p3]
    by_cases h5 : 0 < b5
    · simp only [h5, ↓reduceIte]
      have h1n : Normal (i2b 1) := normal_i2b (by decide)
      have h1v : (i2b 1).val = 1 := s2bValue_proven.2 1
      have hmn : Normal (pow5mult (i2b 1) b5) := pow5mult_normal h1n (by omega)
      have hmv : (pow5mult (i2b 1) b5).val = 5 ^ b5 := by
        rw [pow5multValue_proven (i2b 1) b5 (by omega), h1v, Nat.one_mul]
      have hmnz : (pow5mult (i2b 1) b5).val ≠ 0 := by rw [hmv]; exact nat_pow_ne_zero (by decide) b5
      refine ⟨mult_normal hmn hb0_norm hmnz hb0_nz, ?_, hmn, hmv⟩
      rw [multValue_proven, hmv, Nat.mul_comm]
    · have hz5 : b5 = 0 := by omega
      subst hz5
      simp [hb0_norm, normal_i2b (by decide : 1 < 2 ^ 32), s2bValue_proven.2 1]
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
      subst hz5
      simp [normal_i2b (by decide : 1 < 2 ^ 32), s2bValue_proven.2 1]
  have hS0_nz : S0.val ≠ 0 := by rw [hS0_spec.2]; exact nat_pow_ne_zero (by decide) s5
  have hb1_nz : p3.1.val ≠ 0 := by rw [hb1_spec.2.1]; exact Nat.mul_ne_zero hb0_nz (nat_pow_ne_zero (by decide) b5)
  have hmhi1_nz : p3.2.val ≠ 0 := by rw [hb1_spec.2.2.2]; exact nat_pow_ne_zero (by decide) b5
  let spec_case : Bool :=
    word1 u == 0 && (word0 u &&& Bndry_mask) == 0 && (word0 u &&& (Exp_mask &&& 0xffefffff)) != 0
  let b23 : Int := if spec_case then p2.1 + 1 else p2.1
  let s23 : Int := if spec_case then p2.2.2 + 1 else p2.2.2
  have hs23_nn : 0 ≤ s23 := by dsimp only [s23]; split <;> omega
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
  have hb23_nn : 0 ≤ b23 := by dsimp only [b23]; split <;> omega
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
      calc a * b * (a⁻¹ * b⁻¹) = a * (b * (b⁻¹ * a⁻¹)) := by
            rw [Rat.mul_assoc, Rat.mul_comm a⁻¹ b⁻¹]
        _ = a * ((b * b⁻¹) * a⁻¹) := by rw [← Rat.mul_assoc b]
        _ = a * a⁻¹ := by rw [Rat.mul_inv_cancel b hb, Rat.one_mul]
        _ = 1 := Rat.mul_inv_cancel a ha)
  have hratio_b2 : (b2.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q k0 := by
    rw [hb2_spec.2, hS1_spec.2.2.2, hb1_spec.2.1, hS0_spec.2, ← hpow_eq]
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
  have hratio_mhi1 : (p3.2.val : Rat) * pw ((p2.2.1 + ii).toNat : Int) / (S1.val : Rat) =
      dtoaHalfLo u / pow10Q k0 := by
    rw [hS1_spec.2.2.2, hb1_spec.2.2.2, hS0_spec.2, Rat.natCast_mul, ← pw_natCast]
    have hpow_b : ((5 ^ b5 : Nat) : Rat) * pw b20 / (((5 ^ s5 : Nat) : Rat) * pw s20) =
        pw be / pow10Q k0 := by
      have hb0_ne : (b0.val : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pos_of_ne_zero hb0_nz))
      have hmul := hpow_eq
      rw [← hb_val] at hmul
      have : (b0.val : Rat) * (pw b20 * ((5 ^ b5 : Nat) : Rat) / (pw s20 * ((5 ^ s5 : Nat) : Rat))) =
          (b0.val : Rat) * (pw be / pow10Q k0) := by
        simpa only [Rat.div_def, Rat.mul_assoc] using hmul
      have hcancel : (b0.val : Rat)⁻¹ * ((b0.val : Rat) * (pw b20 * ((5 ^ b5 : Nat) : Rat) / (pw s20 * ((5 ^ s5 : Nat) : Rat)))) =
          (b0.val : Rat)⁻¹ * ((b0.val : Rat) * (pw be / pow10Q k0)) :=
        congrArg ((b0.val : Rat)⁻¹ * ·) this
      rw [← Rat.mul_assoc, ← Rat.mul_assoc, Rat.inv_mul_cancel _ hb0_ne, Rat.one_mul, Rat.one_mul] at hcancel
      simpa only [Rat.mul_comm ((5 ^ b5 : Nat) : Rat) (pw b20),
        Rat.mul_comm ((5 ^ s5 : Nat) : Rat) (pw s20)] using hcancel
    have hhalf_eq : dtoaHalfLo u = pw be * pw (-i0 - (if spec_case then 1 else 0)) := by
      unfold dtoaHalfLo
      by_cases hsc : spec_case = true
      · have h2 : 2 ≤ u.bexp ∧ u.frac = 0 := (spec_case_iff hs).1 hsc
        simp only [hsc, h2, and_self, ↓reduceIte, ← pw_add]
        exact congrArg pw (by omega)
      · have h2 : ¬ (2 ≤ u.bexp ∧ u.frac = 0) := fun h => hsc ((spec_case_iff hs).2 h)
        simp only [hsc, h2, Bool.false_eq_true, ↓reduceIte, ← pw_add]
        exact congrArg pw (by omega)
    have hdiff_m : ((p2.2.1 + ii).toNat : Int) - ((s23 + ii).toNat : Int) =
        (b20 - s20) + (-i0 - (if spec_case then 1 else 0)) := by
      dsimp only [s23]; split <;> omega
    have h1 : pw ((p2.2.1 + ii).toNat : Int) / pw ((s23 + ii).toNat : Int) =
        pw b20 / pw s20 * pw (-i0 - (if spec_case then 1 else 0)) := by
      rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add, ← pw_add]
      exact congrArg pw (by omega)
    have h5ne : ((5 ^ s5 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
    have hi1 := hmul_inv (pw ((s23 + ii).toNat : Int)) ((5 ^ s5 : Nat) : Rat) (pw_ne _) h5ne
    have hi2 := hmul_inv (pw s20) ((5 ^ s5 : Nat) : Rat) (pw_ne _) h5ne
    rw [hhalf_eq]
    rw [show pw be * pw (-i0 - if spec_case then 1 else 0) / pow10Q k0 =
        pw be / pow10Q k0 * pw (-i0 - if spec_case then 1 else 0) by
        simp only [Rat.div_def]; grind]
    rw [← hpow_b]
    simp only [Rat.div_def] at h1 ⊢
    rw [Rat.mul_comm ((5 ^ s5 : Nat) : Rat) (pw ((s23 + ii).toNat : Int)), hi1,
      Rat.mul_comm ((5 ^ s5 : Nat) : Rat) (pw s20), hi2]
    calc ((5 ^ b5 : Nat) : Rat) * pw ((p2.2.1 + ii).toNat : Int) *
            ((pw ((s23 + ii).toNat : Int))⁻¹ * ((5 ^ s5 : Nat) : Rat)⁻¹)
        = ((5 ^ b5 : Nat) : Rat) *
            (pw ((p2.2.1 + ii).toNat : Int) * (pw ((s23 + ii).toNat : Int))⁻¹) *
            ((5 ^ s5 : Nat) : Rat)⁻¹ := by simp [Rat.mul_assoc]
      _ = ((5 ^ b5 : Nat) : Rat) *
            (pw b20 * (pw s20)⁻¹ * pw (-i0 - if spec_case then 1 else 0)) *
            ((5 ^ s5 : Nat) : Rat)⁻¹ := by rw [h1]
      _ = ((5 ^ b5 : Nat) : Rat) * pw b20 * ((pw s20)⁻¹ * ((5 ^ s5 : Nat) : Rat)⁻¹) *
            pw (-i0 - if spec_case then 1 else 0) := by grind
  let p4 : Bigint × Bigint × Int × Int :=
    if (k_check && decide (cmp b2 S1 < 0)) = true then
      (multadd b2 10 0, multadd p3.2 10 0, k0 - 1, ilim1)
    else (b2, p3.2, k0, ilim0)
  have hp4_spec : Normal p4.1 ∧ Normal p4.2.1 ∧ p4.2.1.val ≠ 0 ∧
      S1.val ≤ p4.1.val ∧ p4.1.val < 10 * S1.val ∧
      (p4.1.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q p4.2.2.1 ∧
      (p4.2.1.val : Rat) * pw ((p2.2.1 + ii).toNat : Int) / (S1.val : Rat) =
        dtoaHalfLo u / pow10Q p4.2.2.1 := by
    have hS1_pos : (0 : Rat) < (S1.val : Rat) := natCast_pos' (by omega)
    dsimp only [p4]
    by_cases hc : (k_check && decide (cmp b2 S1 < 0)) = true
    · simp only [hc, ↓reduceIte]
      have hcmp' : cmp b2 S1 < 0 := by simp only [Bool.and_eq_true, decide_eq_true_eq] at hc; exact hc.2
      have hlt : b2.val < S1.val := (cmpSpec_proven b2 S1 hb2_spec.1 hS1_spec.1).1.1 hcmp'
      have hmn_b := multadd_normal hb2_spec.1 (m := 10) (a := 0) (by decide) (by decide) (by decide)
      have hmv_b : (multadd b2 10 0).val = b2.val * 10 := by rw [multadd_val, Nat.add_zero]
      have hmn_m := multadd_normal hb1_spec.2.2.1 (m := 10) (a := 0) (by decide) (by decide) (by decide)
      have hmv_m : (multadd p3.2 10 0).val = p3.2.val * 10 := by rw [multadd_val, Nat.add_zero]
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
      have hdiv10 : ∀ (a : Rat), a * 10 / (S1.val : Rat) = (a / (S1.val : Rat)) * 10 := by
        intro a; simp only [Rat.div_def]; grind
      have hpk1 : ∀ (x : Rat), x / pow10Q (k0 - 1) = (x / pow10Q k0) * 10 := by
        intro x
        rw [show k0 = (k0 - 1) + 1 by omega, pow10Q_succ, Rat.div_def, Rat.div_def,
          hmul_inv 10 (pow10Q (k0 - 1)) (by decide) (pow10Q_ne _)]
        have : (10 : Rat)⁻¹ * 10 = 1 := Rat.inv_mul_cancel 10 (by decide)
        grind
      refine ⟨hmn_b, hmn_m, by rw [hmv_m]; exact Nat.mul_ne_zero hmhi1_nz (by decide),
        by rw [hmv_b]; exact hb3_ge, by rw [hmv_b]; exact hb3_lt, ?_, ?_⟩
      · rw [hmv_b, Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl, hdiv10, hratio_b2, hpk1]
      · rw [hmv_m, Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl,
          show (p3.2.val : Rat) * 10 * pw ((p2.2.1 + ii).toNat : Int) =
            ((p3.2.val : Rat) * pw ((p2.2.1 + ii).toNat : Int)) * 10 by grind,
          hdiv10, hratio_mhi1, hpk1]
    · simp only [Bool.eq_false_iff.2 hc, Bool.false_eq_true, ↓reduceIte]
      have hge_S1 : S1.val ≤ b2.val := by
        by_cases hkf : k_check = false
        · have h1 : (1 : Rat) ≤ (b2.val : Rat) / (S1.val : Rat) := by
            rw [hratio_b2, rat_le_div_iff (pow10Q_pos k0), Rat.one_mul]; exact hkc_f hkf
          have h2 : (S1.val : Rat) ≤ (b2.val : Rat) := by
            have := (rat_le_div_iff hS1_pos).1 h1; rwa [Rat.one_mul] at this
          exact Rat.natCast_le_natCast.1 h2
        · have hkt : k_check = true := by cases h : k_check with | false => exact absurd h hkf | true => rfl
          have hnl : ¬ (cmp b2 S1 < 0) := by
            intro hlt; apply hc; rw [hkt, decide_eq_true hlt]; rfl
          exact Classical.byContradiction fun h => hnl ((cmpSpec_proven b2 S1 hb2_spec.1 hS1_spec.1).1.2 (by omega))
      have hlt_10 : b2.val < 10 * S1.val := by
        have h1 : (b2.val : Rat) / (S1.val : Rat) < 10 := by
          rw [hratio_b2, Rat.div_lt_iff (pow10Q_pos k0)]
          rwa [show k0 + 1 = k0 + 1 from rfl, pow10Q_succ] at hu_hi
        have h2 : (b2.val : Rat) < ((10 * S1.val : Nat) : Rat) := by
          rw [Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl]
          exact (Rat.div_lt_iff hS1_pos).1 h1
        exact Rat.natCast_lt_natCast.1 h2
      exact ⟨hb2_spec.1, hb1_spec.2.2.1, hmhi1_nz, hge_S1, hlt_10, hratio_b2, hratio_mhi1⟩
  let mhi3 : Bigint := if 0 < p2.2.1 + ii then lshift p4.2.1 (p2.2.1 + ii).toNat else p4.2.1
  let mlo : Bigint := mhi3
  let mhi4 : Bigint := if spec_case then lshift mhi3 1 else mhi3
  have hmhi3_spec : Normal mhi3 ∧ mhi3.val = p4.2.1.val * 2 ^ (p2.2.1 + ii).toNat := by
    dsimp only [mhi3]
    by_cases hpos : 0 < p2.2.1 + ii
    · simp only [hpos, ↓reduceIte]
      exact ⟨lshift_normal hp4_spec.2.1 hp4_spec.2.2.1, lshiftValue_proven p4.2.1 _ hp4_spec.2.1.limbs⟩
    · have hz' : p2.2.1 + ii = 0 := by omega
      simp only [hz', show ¬ (0 : Int) < 0 by decide, ↓reduceIte]
      exact ⟨hp4_spec.2.1, by simp⟩
  have hmhi3_nz : mhi3.val ≠ 0 := by
    rw [hmhi3_spec.2]; exact Nat.mul_ne_zero hp4_spec.2.2.1 (nat_pow_ne_zero (by decide) _)
  have hmlo_ratio : (mlo.val : Rat) / (S1.val : Rat) = dtoaHalfLo u / pow10Q p4.2.2.1 := by
    change (mhi3.val : Rat) / (S1.val : Rat) = _
    rw [hmhi3_spec.2, Rat.natCast_mul, ← pw_natCast]
    exact hp4_spec.2.2.2.2.2.2
  have hmhi4_spec : Normal mhi4 ∧ (mhi4.val : Rat) / (S1.val : Rat) = dtoaHalfHi u / pow10Q p4.2.2.1 := by
    dsimp only [mhi4]
    by_cases hsc : spec_case = true
    · simp only [hsc, ↓reduceIte]
      refine ⟨lshift_normal hmhi3_spec.1 hmhi3_nz, ?_⟩
      rw [lshiftValue_proven mhi3 1 hmhi3_spec.1.limbs, Rat.natCast_mul, show ((2 ^ 1 : Nat) : Rat) = 2 from rfl]
      have h2 : dtoaHalfLo u * 2 = dtoaHalfHi u := by
        have hsc' := (spec_case_iff hs).1 hsc
        unfold dtoaHalfLo dtoaHalfHi
        simp only [hsc', and_self, ↓reduceIte]
        rw [Rat.mul_comm, show u.lsbExp - 1 = (u.lsbExp - 2) + 1 by omega, pw_succ]
      rw [show (mhi3.val : Rat) * 2 / (S1.val : Rat) = ((mhi3.val : Rat) / (S1.val : Rat)) * 2 by
            simp only [Rat.div_def]; grind,
          show (mhi3.val : Rat) / (S1.val : Rat) = dtoaHalfLo u / pow10Q p4.2.2.1 from hmlo_ratio,
          show dtoaHalfLo u / pow10Q p4.2.2.1 * 2 = (dtoaHalfLo u * 2) / pow10Q p4.2.2.1 by
            simp only [Rat.div_def]; grind, h2]
    · simp only [Bool.eq_false_iff.2 hsc, Bool.false_eq_true, ↓reduceIte]
      refine ⟨hmhi3_spec.1, ?_⟩
      have h2 : dtoaHalfLo u = dtoaHalfHi u := by
        have hsc' : ¬ (2 ≤ u.bexp ∧ u.frac = 0) := fun h => hsc ((spec_case_iff hs).2 h)
        unfold dtoaHalfLo dtoaHalfHi
        simp only [hsc', ↓reduceIte]
      rw [← h2]; exact hmlo_ratio
  have hterm : S1.val < 10 ^ 39 * mhi4.val := by
    have hS1_pos : (0 : Rat) < (S1.val : Rat) := natCast_pos' (by omega)
    have hp_pos : (0 : Rat) < pow10Q p4.2.2.1 := pow10Q_pos _
    have hb3_lt : (p4.1.val : Rat) < ((2 ^ 54 : Nat) : Rat) * (mhi4.val : Rat) := by
      have h1 : u.toRat < ((2 ^ 54 : Nat) : Rat) * dtoaHalfHi u := by
        unfold dtoaHalfHi
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
        have hm : (u.mant : Rat) < ((2 ^ 53 : Nat) : Rat) := Rat.natCast_lt_natCast.2 (mant_lt u)
        have h2 : ((2 ^ 54 : Nat) : Rat) * pw (u.lsbExp - 1) = ((2 ^ 53 : Nat) : Rat) * pw u.lsbExp := by
          rw [← pw_natCast 54, ← pw_natCast 53, ← pw_add, ← pw_add]; exact congrArg pw (by omega)
        rw [h2]; exact Rat.mul_lt_mul_of_pos_right hm (pw_pos u.lsbExp)
      have h2 : (p4.1.val : Rat) / (S1.val : Rat) <
          ((2 ^ 54 : Nat) : Rat) * ((mhi4.val : Rat) / (S1.val : Rat)) := by
        rw [hp4_spec.2.2.2.2.2.1, hmhi4_spec.2]
        rw [show ((2 ^ 54 : Nat) : Rat) * (dtoaHalfHi u / pow10Q p4.2.2.1) =
              ((2 ^ 54 : Nat) : Rat) * dtoaHalfHi u / pow10Q p4.2.2.1 by simp only [Rat.div_def]; grind]
        exact (rat_div_lt_div_right' hp_pos).2 h1
      rw [show ((2 ^ 54 : Nat) : Rat) * ((mhi4.val : Rat) / (S1.val : Rat)) =
            (((2 ^ 54 : Nat) : Rat) * (mhi4.val : Rat)) / (S1.val : Rat) by simp only [Rat.div_def]; grind] at h2
      exact (rat_div_lt_div_right' hS1_pos).1 h2
    have hb3_nat : p4.1.val < 2 ^ 54 * mhi4.val := by
      have : (p4.1.val : Rat) < ((2 ^ 54 * mhi4.val : Nat) : Rat) := by rwa [Rat.natCast_mul]
      exact Rat.natCast_lt_natCast.1 this
    have h254 : 2 ^ 54 < 10 ^ 39 := by decide
    have hm_pos : 0 < mhi4.val := by omega
    exact Nat.lt_of_le_of_lt hp4_spec.2.2.2.1
      (Nat.lt_trans hb3_nat (Nat.mul_lt_mul_of_pos_right h254 hm_pos))
  have hdtoa_eq : dtoaBig u 0 b0 be bbits denorm k_check b20 s20 b5 s5 k0 ilim0 ilim1 ndigits =
      shortestDigits S1 (word1 u % 2 == 0) 40 p4.1 mlo mhi4 [] p4.2.2.1 := by
    have hb23_eq : (if spec_case = true then (p2.1 + 1, p2.2.2 + 1) else (p2.1, p2.2.2)) = (b23, s23) := by
      dsimp only [b23, s23]; split <;> rfl
    unfold dtoaBig
    dsimp only
    simp only [show ((0 : Nat) == 0) = true by decide, show ((0 : Nat) == 3) = false by decide,
      Bool.true_and, Bool.and_false, ↓reduceIte, Nat.sub_self, bne_self_eq_false, Bool.false_eq_true]
    rw [show (if (decide (0 < b20) && decide (0 < s20 + i0)) = true then
        let i := min b20 (s20 + i0); (b20 + i0 - i, b20 - i, s20 + i0 - i)
      else (b20 + i0, b20, s20 + i0)) = p2 from rfl]
    rw [show (if 0 < b5 then (if 0 < b5 then (mult (pow5mult (i2b 1) b5) b0, pow5mult (i2b 1) b5) else (b0, i2b 1))
      else (b0, i2b 1)) = p3 by dsimp only [p3]; by_cases h5 : 0 < b5 <;> simp [h5]]
    rw [show (if spec_case = true then (p2.1 + 1, p2.2.2 + 1) else (p2.1, p2.2.2)) = (b23, s23) from hb23_eq]
  exact ⟨S1, p4.1, mlo, mhi4, p4.2.2.1, hdtoa_eq,
    hp4_spec.1, hS1_spec.1, hmhi3_spec.1, hmhi4_spec.1,
    hS1_spec.2.1, hS1_spec.2.2.1, hp4_spec.2.2.2.2.1,
    hp4_spec.2.2.2.2.2.1, hmlo_ratio, hmhi4_spec.2, hterm⟩

/-! ## 4. Steele–White invariant for `shortestDigits` -/

theorem shortestDigits_ok {u : F64} (S : Bigint) (even : Bool)
    (huf : u.isFinite = true) (hus : u.sign = false) (hnz : u.isZero = false)
    (hSn : Normal S) (hSlo : 2 ^ 27 ≤ S.top) (hShi : S.top < 2 ^ 28)
    (heven : even = true ↔ u.mant % 2 = 0) :
    ∀ (fuel : Nat) (b0 mlo mhi : Bigint) (s : List Nat) (k : Int),
    1 ≤ fuel → Normal b0 → Normal mlo → Normal mhi → b0.val < 10 * S.val →
    (∀ d ∈ s, isDigit d = true) →
    (revDigitsNat s : Rat) * pow10Q (k + 1 - s.length) +
        (b0.val : Rat) / (S.val : Rat) * pow10Q (k - s.length) = u.toRat →
    (mlo.val : Rat) / (S.val : Rat) * pow10Q (k - s.length) = dtoaHalfLo u →
    (mhi.val : Rat) / (S.val : Rat) * pow10Q (k - s.length) = dtoaHalfHi u →
    S.val < 10 ^ (fuel - 1) * mhi.val →
    ∃ r, shortestDigits S even fuel b0 mlo mhi s k = some r ∧
      ofRat (digitsValue { digits := r.1.reverse, decpt := r.2 + 1, sign := false }) = u
  | 0, _, _, _, _, _, hf1, _, _, _, _, _, _, _, _, _ => by omega
  | fuel + 1, b0, mlo, mhi, s, k, _, hbn, hmlon, hmhin, hblt, hdig, hinv, hlo, hhi, hterm => by
    unfold shortestDigits
    obtain ⟨hval_eq, hrem_lt, hq_lt, hrem_n⟩ := quorem_normal hbn hSn hblt hSlo hShi
    let q := (quorem b0 S).1
    let b := (quorem b0 S).2
    let dig := q + 48
    let j := cmp b mlo
    let delta := diff S mhi
    let j1 : Int := if delta.sign then 1 else cmp b delta
    have hS_pos : 0 < S.val := by
      have hge := (limbsVal_lt_top_succ S.x hSn.limbs hSn.ne).2
      change S.top * 2 ^ (32 * (S.x.length - 1)) ≤ S.val at hge
      have := Nat.mul_pos (by omega : 0 < S.top) (Nat.two_pow_pos (32 * (S.x.length - 1)))
      omega
    have hSr_pos : (0 : Rat) < (S.val : Rat) := natCast_pos' hS_pos
    have hSr_ne : (S.val : Rat) ≠ 0 := Rat.ne_of_gt hSr_pos
    have hdig_ok : isDigit dig = true := by
      unfold isDigit; simp only [dig, Bool.and_eq_true, decide_eq_true_eq]; omega
    have hs'_dig : ∀ d ∈ dig :: s, isDigit d = true := by
      intro d hd; simp only [List.mem_cons] at hd
      rcases hd with rfl | hd'
      · exact hdig_ok
      · exact hdig d hd'
    let P10 : Rat := pow10Q (k - s.length)
    have hP10_pos : 0 < P10 := pow10Q_pos _
    let v_lo : Rat := (revDigitsNat (dig :: s) : Rat) * pow10Q (k + 1 - (dig :: s).length)
    let v_hi : Rat := ((revDigitsNat (dig :: s) + 1 : Nat) : Rat) * pow10Q (k + 1 - (dig :: s).length)
    have hdiff_lo : u.toRat - v_lo = (b.val : Rat) / (S.val : Rat) * P10 := by
      dsimp only [v_lo, P10]
      rw [revDigitsNat_cons, show dig - 48 = q by omega, List.length_cons,
        show k + 1 - ((s.length + 1 : Nat) : Int) = k - s.length by omega,
        Rat.natCast_add, Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl,
        ← hinv, hval_eq, Rat.natCast_add, Rat.natCast_mul]
      have ht1 : (10 : Rat) * (revDigitsNat s : Rat) * pow10Q (k - s.length) =
          (revDigitsNat s : Rat) * pow10Q (k + 1 - s.length) := by
        rw [show k + 1 - s.length = (k - s.length) + 1 by omega, pow10Q_succ]; grind
      have ht2 : ((q : Rat) * (S.val : Rat) + (b.val : Rat)) / (S.val : Rat) =
          (q : Rat) + (b.val : Rat) / (S.val : Rat) := by
        rw [Rat.div_def, Rat.add_mul, Rat.mul_assoc, Rat.mul_inv_cancel _ hSr_ne, Rat.mul_one, ← Rat.div_def]
      rw [Rat.add_mul, ht1, ht2, Rat.add_mul]; grind
    have hdiff_hi : v_hi - u.toRat = ((S.val - b.val : Nat) : Rat) / (S.val : Rat) * P10 := by
      have hvhi_eq : v_hi = v_lo + P10 := by
        dsimp only [v_hi, v_lo, P10]
        rw [List.length_cons, show k + 1 - ((s.length + 1 : Nat) : Int) = k - s.length by omega,
          Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul]
      have hsub : ((S.val - b.val : Nat) : Rat) = (S.val : Rat) - (b.val : Rat) := by
        have : ((S.val - b.val : Nat) : Rat) + (b.val : Rat) = (S.val : Rat) := by
          exact_mod_cast Nat.sub_add_cancel (Nat.le_of_lt hrem_lt)
        grind
      rw [hvhi_eq, hsub, show v_lo + P10 - u.toRat = P10 - (u.toRat - v_lo) by grind, hdiff_lo]
      have : ((S.val : Rat) - (b.val : Rat)) / (S.val : Rat) = 1 - (b.val : Rat) / (S.val : Rat) := by
        rw [Rat.div_def, Rat.sub_eq_add_neg, Rat.add_mul, Rat.mul_inv_cancel _ hSr_ne,
          Rat.neg_mul, ← Rat.div_def, ← Rat.sub_eq_add_neg]
      rw [this]; grind
    have hlo_ge0 : v_lo ≤ u.toRat := by
      have hnn : 0 ≤ (b.val : Rat) / (S.val : Rat) * P10 :=
        Rat.mul_nonneg (rat_div_nonneg Rat.natCast_nonneg (Rat.le_of_lt hSr_pos)) (Rat.le_of_lt hP10_pos)
      grind
    have hhi_gt : u.toRat < v_hi := by
      have hrem_lt' : b.val < S.val := hrem_lt
      have hpos : 0 < ((S.val - b.val : Nat) : Rat) / (S.val : Rat) * P10 :=
        Rat.mul_pos (rat_div_pos (natCast_pos' (by omega)) hSr_pos) hP10_pos
      grind
    have hhi_pos_d : 0 < dtoaHalfHi u := pw_pos _
    have hlo_pos_d : 0 < dtoaHalfLo u := by unfold dtoaHalfLo; split <;> exact pw_pos _
    have hok_lo_out : (u.toRat - dtoaHalfLo u < v_lo ∨ (even = true ∧ v_lo = u.toRat - dtoaHalfLo u)) →
        ofRat (digitsValue { digits := (dig :: s).reverse, decpt := k + 1, sign := false }) = u := by
      intro hc
      rw [digitsValue_finish]
      apply ofRat_eq_of_in_interval huf hus hnz
      rcases hc with hl | ⟨hev, heq⟩
      · exact Or.inl ⟨hl, by grind⟩
      · exact Or.inr ⟨heven.1 hev, Or.inl heq⟩
    have hok_hi_val : ∀ (r : List Nat × Int),
        (revDigitsNat r.1 : Rat) * pow10Q (r.2 + 1 - r.1.length) = v_hi →
        (v_hi < u.toRat + dtoaHalfHi u ∨ (even = true ∧ v_hi = u.toRat + dtoaHalfHi u)) →
        ofRat (digitsValue { digits := r.1.reverse, decpt := r.2 + 1, sign := false }) = u := by
      intro r hr hc
      rw [digitsValue_finish, hr]
      apply ofRat_eq_of_in_interval huf hus hnz
      rcases hc with hlt | ⟨hev, heq⟩
      · exact Or.inl ⟨by grind, hlt⟩
      · exact Or.inr ⟨heven.1 hev, Or.inr heq⟩
    have hok_hi_branch : (v_hi < u.toRat + dtoaHalfHi u ∨ (even = true ∧ v_hi = u.toRat + dtoaHalfHi u)) →
        ∃ r, (if dig == 57 then some (bumpUp (57 :: s) k) else some ((dig + 1) :: s, k)) = some r ∧
          ofRat (digitsValue { digits := r.1.reverse, decpt := r.2 + 1, sign := false }) = u := by
      intro hc
      by_cases h57 : dig = 57
      · simp only [h57, beq_self_eq_true, ↓reduceIte]
        refine ⟨bumpUp (57 :: s) k, rfl, hok_hi_val _ ?_ hc⟩
        have hb := digitsValue_bumpUp (57 :: s) k (by simp) (by simpa [h57] using hs'_dig)
        simpa [v_hi, h57] using hb
      · simp only [show (dig == 57) = false by simp [h57], Bool.false_eq_true, ↓reduceIte]
        refine ⟨((dig + 1) :: s, k), rfl, hok_hi_val _ ?_ hc⟩
        dsimp only [v_hi]
        rw [List.length_cons, List.length_cons, revDigitsNat_cons (dig + 1) s, revDigitsNat_cons dig s,
          show dig + 1 - 48 = dig - 48 + 1 by omega, Nat.add_assoc]
    obtain ⟨hj_lt, hj_eq, hj_gt⟩ := cmpSpec_proven b mlo hrem_n hmlon
    obtain ⟨hd_val, hd_sign⟩ := diffValue_proven S mhi hSn hmhin
    have hdelta_n : Normal delta := diff_normal hSn hmhin
    have hj1_lt_iff : 0 < j1 ↔ S.val - b.val < mhi.val := by
      dsimp only [j1]
      by_cases hds : delta.sign = true
      · simp only [hds, ↓reduceIte]
        have hlt_Sm : S.val < mhi.val := hd_sign.1 hds
        exact ⟨fun _ => by omega, fun _ => by decide⟩
      · have hdf : delta.sign = false := Bool.eq_false_iff.2 hds
        simp only [hdf, Bool.false_eq_true, ↓reduceIte]
        have hle_mS : mhi.val ≤ S.val := by
          refine Classical.byContradiction fun h => hds (hd_sign.2 (by omega))
        have hd_eq : delta.val = S.val - mhi.val := by
          have : delta.val + mhi.val = S.val := by simpa [Nat.min_eq_right hle_mS, Nat.max_eq_left hle_mS] using hd_val
          omega
        have hc := (cmpSpec_proven b delta hrem_n hdelta_n).2.2
        have hrem_lt' : b.val < S.val := hrem_lt
        rw [hc, hd_eq]
        omega
    have hj1_eq_iff : j1 = 0 ↔ S.val - b.val = mhi.val := by
      dsimp only [j1]
      by_cases hds : delta.sign = true
      · simp only [hds, ↓reduceIte]
        have hlt_Sm : S.val < mhi.val := hd_sign.1 hds
        exact ⟨fun h => by omega, fun h => by omega⟩
      · have hdf : delta.sign = false := Bool.eq_false_iff.2 hds
        simp only [hdf, Bool.false_eq_true, ↓reduceIte]
        have hle_mS : mhi.val ≤ S.val := by
          refine Classical.byContradiction fun h => hds (hd_sign.2 (by omega))
        have hd_eq : delta.val = S.val - mhi.val := by
          have : delta.val + mhi.val = S.val := by simpa [Nat.min_eq_right hle_mS, Nat.max_eq_left hle_mS] using hd_val
          omega
        have hc := (cmpSpec_proven b delta hrem_n hdelta_n).2.1
        have hrem_lt' : b.val < S.val := hrem_lt
        rw [hc, hd_eq]
        omega
    have hscale_lt : ∀ (a c : Nat), a < c → (a : Rat) / (S.val : Rat) * P10 < (c : Rat) / (S.val : Rat) * P10 :=
      fun a c h => Rat.mul_lt_mul_of_pos_right ((rat_div_lt_div_right' hSr_pos).2 (Rat.natCast_lt_natCast.2 h)) hP10_pos
    have hscale_eq : ∀ (a c : Nat), a = c → (a : Rat) / (S.val : Rat) * P10 = (c : Rat) / (S.val : Rat) * P10 :=
      fun a c h => by rw [h]
    change ∃ r,
      (if (j1 == 0 && even) = true then
        if (dig == 57) = true then some (bumpUp (57 :: s) k)
        else some ((if 0 < j then dig + 1 else dig) :: s, k)
      else if (decide (j < 0) || (j == 0 && even)) = true then
        if b.isZero = true then some (dig :: s, k)
        else if 0 < j1 then
          if (decide (0 < cmp (lshift b 1) S) || (cmp (lshift b 1) S == 0 && dig % 2 == 1)) = true then
            if (dig == 57) = true then some (bumpUp (57 :: s) k) else some ((dig + 1) :: s, k)
          else some (dig :: s, k)
        else some (dig :: s, k)
      else if 0 < j1 then
        if (dig == 57) = true then some (bumpUp (57 :: s) k) else some ((dig + 1) :: s, k)
      else shortestDigits S even fuel (multadd b 10 0) (multadd mlo 10 0) (multadd mhi 10 0) (dig :: s) k) = some r ∧ _
    by_cases hb1 : (j1 == 0 && even) = true
    · simp only [hb1, ↓reduceIte]
      simp only [Bool.and_eq_true, beq_iff_eq] at hb1
      have hhi_eq : v_hi = u.toRat + dtoaHalfHi u := by
        have := hscale_eq _ _ (hj1_eq_iff.1 hb1.1)
        rw [hhi, ← hdiff_hi] at this; grind
      by_cases h57 : dig = 57
      · simp only [h57, beq_self_eq_true, ↓reduceIte]
        refine ⟨bumpUp (57 :: s) k, rfl, hok_hi_val _ ?_ (Or.inr ⟨hb1.2, hhi_eq⟩)⟩
        have hb := digitsValue_bumpUp (57 :: s) k (by simp) (by simpa [h57] using hs'_dig)
        simpa [v_hi, h57] using hb
      · simp only [show (dig == 57) = false by simp [h57], Bool.false_eq_true, ↓reduceIte]
        by_cases hjpos : 0 < j
        · simp only [hjpos, ↓reduceIte]
          refine ⟨((dig + 1) :: s, k), rfl, hok_hi_val _ ?_ (Or.inr ⟨hb1.2, hhi_eq⟩)⟩
          dsimp only [v_hi]
          rw [List.length_cons, List.length_cons, revDigitsNat_cons (dig + 1) s, revDigitsNat_cons dig s,
            show dig + 1 - 48 = dig - 48 + 1 by omega, Nat.add_assoc]
        · simp only [hjpos, ↓reduceIte]
          refine ⟨(dig :: s, k), rfl, hok_lo_out ?_⟩
          by_cases hlt0 : j < 0
          · left; have := hscale_lt _ _ (hj_lt.1 hlt0); rw [hlo, ← hdiff_lo] at this; grind
          · right; have heq0 : j = 0 := by omega
            have := hscale_eq _ _ (hj_eq.1 heq0); rw [hlo, ← hdiff_lo] at this
            exact ⟨hb1.2, by grind⟩
    · simp only [Bool.eq_false_iff.2 hb1, Bool.false_eq_true, ↓reduceIte]
      by_cases hb2 : (decide (j < 0) || (j == 0 && even)) = true
      · simp only [hb2, ↓reduceIte]
        have hlo_ok : u.toRat - dtoaHalfLo u < v_lo ∨ (even = true ∧ v_lo = u.toRat - dtoaHalfLo u) := by
          simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hb2
          rcases hb2 with hlt | ⟨heq, hev⟩
          · left; have := hscale_lt _ _ (hj_lt.1 hlt); rw [hlo, ← hdiff_lo] at this; grind
          · right; have := hscale_eq _ _ (hj_eq.1 heq); rw [hlo, ← hdiff_lo] at this
            exact ⟨hev, by grind⟩
        by_cases hbz : b.isZero = true
        · simp only [hbz, ↓reduceIte]
          exact ⟨(dig :: s, k), rfl, hok_lo_out hlo_ok⟩
        · simp only [Bool.eq_false_iff.2 hbz, Bool.false_eq_true, ↓reduceIte]
          by_cases hj1p : 0 < j1
          · simp only [hj1p, ↓reduceIte]
            have hhi_lt : v_hi < u.toRat + dtoaHalfHi u := by
              have := hscale_lt _ _ (hj1_lt_iff.1 hj1p)
              rw [hhi, ← hdiff_hi] at this; grind
            split
            · exact hok_hi_branch (Or.inl hhi_lt)
            · exact ⟨(dig :: s, k), rfl, hok_lo_out hlo_ok⟩
          · simp only [hj1p, ↓reduceIte]
            exact ⟨(dig :: s, k), rfl, hok_lo_out hlo_ok⟩
      · simp only [Bool.eq_false_iff.2 hb2, Bool.false_eq_true, ↓reduceIte]
        by_cases hj1p : 0 < j1
        · simp only [hj1p, ↓reduceIte]
          have hhi_lt : v_hi < u.toRat + dtoaHalfHi u := by
            have := hscale_lt _ _ (hj1_lt_iff.1 hj1p)
            rw [hhi, ← hdiff_hi] at this; grind
          exact hok_hi_branch (Or.inl hhi_lt)
        · simp only [hj1p, ↓reduceIte]
          have hmhi_le_S : mhi.val ≤ S.val := by
            have h1 : ¬ (S.val - b.val < mhi.val) := fun h => hj1p (hj1_lt_iff.2 h)
            omega
          have hfuel_pos : 1 ≤ fuel := by
            refine Classical.byContradiction fun hc => ?_
            have hf0 : fuel = 0 := by omega
            subst hf0; simp at hterm; omega
          have hterm' : S.val < 10 ^ (fuel - 1) * (multadd mhi 10 0).val := by
            rw [multadd_val, Nat.add_zero]
            have hpow : 10 ^ fuel = 10 ^ (fuel - 1) * 10 := by
              have := Nat.pow_succ 10 (fuel - 1)
              rw [Nat.succ_eq_add_one, Nat.sub_add_cancel hfuel_pos] at this; exact this
            simp only [Nat.add_sub_cancel] at hterm
            rw [hpow, Nat.mul_assoc, Nat.mul_comm 10 mhi.val] at hterm
            exact hterm
          have hscale10 : ∀ (a : Bigint),
              ((multadd a 10 0).val : Rat) / (S.val : Rat) * pow10Q (k - (dig :: s).length) =
                (a.val : Rat) / (S.val : Rat) * P10 := by
            intro a
            dsimp only [P10]
            rw [multadd_val, Nat.add_zero, Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl,
              List.length_cons, show k - (s.length : Int) = (k - ((s.length + 1 : Nat) : Int)) + 1 by omega,
              pow10Q_succ]
            simp only [Rat.div_def]; grind
          have hinv' : (revDigitsNat (dig :: s) : Rat) * pow10Q (k + 1 - (dig :: s).length) +
              ((multadd b 10 0).val : Rat) / (S.val : Rat) * pow10Q (k - (dig :: s).length) = u.toRat := by
            rw [hscale10 b, ← hdiff_lo]; dsimp only [v_lo]; grind
          have hblt' : (multadd b 10 0).val < 10 * S.val := by
            rw [multadd_val, Nat.add_zero, Nat.mul_comm 10 S.val]
            exact Nat.mul_lt_mul_of_pos_right hrem_lt (by decide)
          exact shortestDigits_ok S even huf hus hnz hSn hSlo hShi heven
            fuel (multadd b 10 0) (multadd mlo 10 0) (multadd mhi 10 0) (dig :: s) k
            hfuel_pos
            (multadd_normal hrem_n (m := 10) (a := 0) (by decide) (by decide) (by decide))
            (multadd_normal hmlon (m := 10) (a := 0) (by decide) (by decide) (by decide))
            (multadd_normal hmhin (m := 10) (a := 0) (by decide) (by decide) (by decide))
            hblt' hs'_dig hinv'
            (by rw [hscale10 mlo, hlo]) (by rw [hscale10 mhi, hhi]) hterm'

/-! ## 5. Atomic mode-0 helper and `dtoaShortestRoundTrip_proven` -/

private theorem dtoa_mode0_big_ok {u : F64}
    {b0 : Bigint} {be : Int} {bbits : Nat} {i1 : Int} {denorm : Bool} {k : Int} {kc : Bool}
    (huf : u.isFinite = true) (hus : u.sign = false) (hnz : u.isZero = false)
    (hb0_n : Normal b0) (hb0_nz : b0.val ≠ 0)
    (hbe_lo : -1074 ≤ be) (hbe_hi : be ≤ 1023)
    (hbb_lo : 1 ≤ bbits) (hbb_hi : bbits ≤ 53)
    (hb_lb : 2 ^ (bbits - 1) ≤ b0.val) (hb_ub : b0.val < 2 ^ bbits)
    (hb_val : (b0.val : Rat) * pw be = u.toRat)
    (hdenorm : denorm = decide (u.bexp = 0))
    (hi1_eq : i1 = (bbits : Int) + be - 1)
    (hk_lo : -324 ≤ k) (hk_hi : k ≤ 308)
    (hu_lo : pow10Q k * (1 / 4) ≤ u.toRat) (hu_hi : u.toRat < pow10Q (k + 1))
    (hkc_f : kc = false → -1 ≤ k ∧ k ≤ 22 ∧ pow10Q k ≤ u.toRat)
    (hk_be_nn : 0 ≤ be → 0 ≤ k)
    (hsi_kc : 0 ≤ be → k ≤ 14 → kc = false) :
    ∃ (out : DtoaOut),
      (if 0 ≤ be && k ≤ Int_max then
        let ds' := tens k.toNat
        if (0 : Int) < 0 && (-1 : Int) ≤ 0 then
          if (-1 : Int) < 0 || F64.le u (F64.mul (F64.ofInt 5) ds') then
            some { digits := ([] : List Nat).reverse, decpt := -1 - (0 : Int) + 1, sign := false }
          else some { digits := ([49] : List Nat).reverse, decpt := k + 1 + 1, sign := false }
        else
          let r := smallIntDigits ds' (-1) 40 1 u [] k
          some { digits := r.1.reverse, decpt := r.2 + 1, sign := false }
      else
        let j : Int := (bbits : Int) - i1 - 1
        let (b2a, s2a) : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
        let (b2, s2, b5, s5) : Int × Int × Nat × Nat :=
          if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)
        match dtoaBig u 0 b0 be bbits denorm kc b2 s2 b5 s5 k (-1) (-1) 0 with
        | none => none
        | some r => some { digits := r.1.reverse, decpt := r.2 + 1, sign := false }) = some out ∧
      ofRat (digitsValue out) = u := by
  by_cases hsi : (0 ≤ be && k ≤ Int_max) = true
  · have hneg_false : ((0 : Int) < 0 && (-1 : Int) ≤ 0) = false := by decide
    simp only [hsi, ↓reduceIte, hneg_false, Bool.false_eq_true]
    have hsi' : 0 ≤ be ∧ k ≤ 14 := by
      unfold Int_max at hsi; simp only [Bool.and_eq_true, decide_eq_true_eq] at hsi; exact hsi
    have hk_nn : 0 ≤ k := hk_be_nn hsi'.1
    have hkc_false : kc = false := hsi_kc hsi'.1 hsi'.2
    have hk_eq : (k.toNat : Int) = k := by omega
    let m := b0.val * 2 ^ be.toNat
    have hu_nat : u.toRat = (m : Rat) := by
      rw [← hb_val, Rat.natCast_mul, ← pw_natCast, show (be.toNat : Int) = be by omega]
    have hm_hi : m < 10 * 10 ^ k.toNat := by
      have hk1 : ((k.toNat + 1 : Nat) : Int) = k + 1 := by omega
      have htmp : u.toRat < pow10Q ((k.toNat + 1 : Nat) : Int) := by rwa [hk1]
      rw [pow10Q_natCast, Nat.pow_succ, Nat.mul_comm, hu_nat] at htmp
      exact Rat.natCast_lt_natCast.1 htmp
    have hinv : (revDigitsNat [] : Rat) * pow10Q ((k.toNat : Int) + 1 - ([] : List Nat).length) +
        (m : Rat) * pow10Q (-(([] : List Nat).length : Int)) = u.toRat := by
      rw [revDigitsNat_nil, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, Rat.zero_add,
        List.length_nil, show -((0 : Nat) : Int) = 0 by decide, pow10Q_zero, Rat.mul_one, hu_nat]
    have hex := smallIntDigits_mode0_exact (k := k.toNat) (by omega) 40 1 u m k.toNat []
      (by omega) huf hu_nat hm_hi (Nat.dvd_mul_right _ _) (by omega) hinv
    dsimp only at hex
    rw [hk_eq] at hex
    exact ⟨_, rfl, by rw [hex]; exact ofRat_toRat huf hnz⟩
  · simp only [hsi, Bool.false_eq_true, ↓reduceIte]
    let j : Int := (bbits : Int) - i1 - 1
    let b2a : Int := if 0 ≤ j then 0 else -j
    let s2a : Int := if 0 ≤ j then j else 0
    let b20 : Int := if 0 ≤ k then b2a else b2a - k
    let s20 : Int := if 0 ≤ k then s2a + k else s2a
    let b5 : Nat := if 0 ≤ k then 0 else (-k).toNat
    let s5 : Nat := if 0 ≤ k then k.toNat else 0
    have hb20_nn : 0 ≤ b20 := by dsimp [b20, b2a]; split <;> split <;> omega
    have hs20_nn : 0 ≤ s20 := by dsimp [s20, s2a]; split <;> split <;> omega
    have hb5_hi : b5 ≤ 324 := by dsimp [b5]; split <;> omega
    have hs5_hi : s5 ≤ 308 := by dsimp [s5]; split <;> omega
    have hpow_eq : (b0.val : Rat) * pw b20 * ((5 ^ b5 : Nat) : Rat) /
        (pw s20 * ((5 ^ s5 : Nat) : Rat)) = u.toRat / pow10Q k := by
      have hj_eq : j = -be := by dsimp [j]; rw [hi1_eq]; omega
      have hbs_diff : b2a - s2a = be := by dsimp [b2a, s2a]; split <;> omega
      have h5cast : ∀ m : Nat, (5 : Rat) ^ m = ((5 ^ m : Nat) : Rat) := by
        intro m; induction m with
        | zero => simp
        | succ m ih => rw [Nat.pow_succ, Rat.pow_succ, ih, Rat.natCast_mul]; rfl
      rw [← hb_val, pow10Q_mul_pw k]
      by_cases hkn : 0 ≤ k
      · simp only [b20, s20, b5, s5, hkn, ↓reduceIte, Nat.pow_zero]
        have hk_eq : (k.toNat : Int) = k := by omega
        have h1 : pw b2a / pw (s2a + k) = pw be / pw k := by
          rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add]
          exact congrArg pw (by omega)
        have h5z : (5 : Rat) ^ k = ((5 ^ k.toNat : Nat) : Rat) := by
          have htmp : (5 : Rat) ^ (k.toNat : Int) = ((5 ^ k.toNat : Nat) : Rat) := by
            rw [Rat.zpow_natCast, h5cast]
          rwa [hk_eq] at htmp
        have h5ne : ((5 ^ k.toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        rw [h5z, show ((1 : Nat) : Rat) = 1 from rfl, Rat.mul_one]
        simp only [Rat.div_def] at h1 ⊢
        have hi1 : (pw (s2a + k) * ((5 ^ k.toNat : Nat) : Rat))⁻¹ =
            (pw (s2a + k))⁻¹ * ((5 ^ k.toNat : Nat) : Rat)⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pw_ne (s2a + k); grind)
        have hi2 : (((5 ^ k.toNat : Nat) : Rat) * pw k)⁻¹ =
            ((5 ^ k.toNat : Nat) : Rat)⁻¹ * (pw k)⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pw_ne k; grind)
        rw [hi1, hi2]; grind
      · simp only [b20, s20, b5, s5, hkn, ↓reduceIte, Nat.pow_zero]
        have hk_eq : k = -((-k).toNat : Int) := by omega
        have h1 : pw (b2a - k) / pw s2a = pw be / pw k := by
          rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add]
          exact congrArg pw (by omega)
        have h5z : (5 : Rat) ^ k = (((5 ^ (-k).toNat : Nat) : Rat))⁻¹ := by
          have htmp : (5 : Rat) ^ (-((-k).toNat : Int)) = (((5 ^ (-k).toNat : Nat) : Rat))⁻¹ := by
            rw [Rat.zpow_neg, Rat.zpow_natCast, h5cast]
          rwa [← hk_eq] at htmp
        have h5ne : ((5 ^ (-k).toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        rw [h5z, show ((1 : Nat) : Rat) = 1 from rfl, Rat.mul_one]
        simp only [Rat.div_def] at h1 ⊢
        have hi2 : (((5 ^ (-k).toNat : Nat) : Rat)⁻¹ * pw k)⁻¹ =
            ((5 ^ (-k).toNat : Nat) : Rat) * (pw k)⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pw_ne k; grind)
        rw [hi2]; grind
    have hp_b2 : (if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)).1 = b20 := by
      dsimp only [b20]; split <;> rfl
    have hp_s2 : (if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)).2.1 = s20 := by
      dsimp only [s20]; split <;> rfl
    have hp_b5 : (if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)).2.2.1 = b5 := by
      dsimp only [b5]; split <;> rfl
    have hp_s5 : (if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)).2.2.2 = s5 := by
      dsimp only [s5]; split <;> rfl
    have hba1 : (if 0 ≤ j then ((0 : Int), j) else (-j, 0)).1 = b2a := by dsimp only [b2a]; split <;> rfl
    have hba2 : (if 0 ≤ j then ((0 : Int), j) else (-j, 0)).2 = s2a := by dsimp only [s2a]; split <;> rfl
    simp only [show (bbits : Int) - i1 - 1 = j from rfl, hba1, hba2, hp_b2, hp_s2, hp_b5, hp_s5]
    obtain ⟨S1, b3, mlo, mhi4, k_out, hdb_eq, hb3n, hS1n, hmlon, hmhi4n, hS1lo, hS1hi,
      hb3lt, hrat_b3, hrat_lo, hrat_hi, hterm⟩ :=
      dtoaBig_mode0_setup (ilim0 := -1) (ilim1 := -1) (ndigits := 0)
        huf hus hnz hb0_n hb0_nz hbe_lo hbe_hi hbb_lo hbb_hi hb_lb hb_ub hb_val hdenorm
        hpow_eq hk_lo hk_hi hb5_hi hs5_hi hb20_nn hs20_nn hu_lo hu_hi (fun h => (hkc_f h).2.2)
    rw [hdb_eq]
    have hscale : ∀ (q : Rat), q / pow10Q k_out * pow10Q (k_out - (([] : List Nat).length : Int)) = q := by
      intro q
      rw [List.length_nil, show k_out - ((0 : Nat) : Int) = k_out by omega,
        Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne k_out), Rat.mul_one]
    have hinv : (revDigitsNat [] : Rat) * pow10Q (k_out + 1 - ([] : List Nat).length) +
        (b3.val : Rat) / (S1.val : Rat) * pow10Q (k_out - ([] : List Nat).length) = u.toRat := by
      rw [revDigitsNat_nil, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, Rat.zero_add,
        hrat_b3, hscale]
    obtain ⟨r, hr, hrt⟩ := shortestDigits_ok S1 (word1 u % 2 == 0) huf hus hnz
      hS1n hS1lo hS1hi even_iff 40 b3 mlo mhi4 [] k_out
      (by decide) hb3n hmlon hmhi4n hb3lt (by simp) hinv
      (by rw [hrat_lo, hscale]) (by rw [hrat_hi, hscale]) hterm
    rw [hr]
    exact ⟨_, rfl, hrt⟩

theorem dtoaShortestRoundTrip_proven : DtoaShortestRoundTrip := by
  intro x hx hs hz
  unfold _Py_dg_dtoa
  have hsign : (word0 x &&& Sign_bit != 0) = false := by rw [sign_word x, hs]
  have hnot_inf : ((word0 x &&& Exp_mask) == Exp_mask) = false := by
    rw [exp_word hs, beq_eq_false_iff_ne, ne_eq]
    intro hc
    have hbe : x.bexp = 2047 := by
      have h1 : (x.bexp * 2 ^ 20) / 2 ^ 20 = Exp_mask / 2 ^ 20 := congrArg (· / 2 ^ 20) hc
      rw [Nat.mul_div_cancel _ (by decide : 0 < 2 ^ 20), show Exp_mask / 2 ^ 20 = 2047 by decide] at h1
      exact h1
    exact (isFinite_eq x).1 hx hbe
  have hstep1 : ∀ (c : Bool) {α : Type} (t e : α), c = false → (if c = true then t else e) = e :=
    fun _ _ _ _ h => by simp [h]
  have hwrap : ∀ (fn : Bool → F64 → Option DtoaOut) (s : Bool) (y : F64),
      s = false → y = x → (∃ out, fn false x = some out ∧ ofRat (digitsValue out) = x) →
      ∃ out, fn s y = some out ∧ ofRat (digitsValue out) = x := by
    intro fn s y hs' hy' h; subst hs'; subst hy'; exact h
  refine hwrap (fun s' u' =>
    if (word0 u' &&& Exp_mask) == Exp_mask then
      let isInfBits := word1 u' == 0 && (word0 u' &&& 0xfffff) == 0
      some { digits := if isInfBits then [73, 110, 102, 105, 110, 105, 116, 121] else [78, 97, 78]
             decpt := 9999, sign := s' }
    else if u'.isZero then some { digits := [48], decpt := 1, sign := s' }
    else
      let (b, be, bbits) := d2b u'
      let i0 : Nat := (word0 u' / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
      let (d2', i1, denorm) : F64 × Int × Bool :=
        if i0 != 0 then
          (mkWords ((word0 u' &&& Frac_mask) ||| Exp_1) (word1 u'), (i0 : Int) - Bias, false)
        else
          let i : Int := bbits + be + ((Bias : Int) + (P - 1) - 1)
          let x' : Nat :=
            if 32 < i then shl32 (word0 u') (64 - i).toNat ||| (word1 u' / 2 ^ (i - 32).toNat)
            else shl32 (word1 u') (32 - i).toNat
          let d := F64.ofInt x'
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
          (if F64.lt u' (tens k1.toNat) then k1 - 1 else k1, false)
        else (k1, true)
      let j : Int := (bbits : Int) - i1 - 1
      let (b2a, s2a) : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
      let (b2, s2, b5, s5) : Int × Int × Nat × Nat :=
        if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)
      let finish (r : List Nat × Int) : Option DtoaOut :=
        some { digits := r.1.reverse, decpt := r.2 + 1, sign := s' }
      if 0 ≤ be && k ≤ Int_max then
        let ds' := tens k.toNat
        if (0 : Int) < 0 && (-1 : Int) ≤ 0 then
          if (-1 : Int) < 0 || F64.le u' (F64.mul (F64.ofInt 5) ds') then
            finish ([], -1 - (0 : Int))
          else finish ([49], k + 1)
        else finish (smallIntDigits ds' (-1) 40 1 u' [] k)
      else
        match dtoaBig u' 0 b be bbits denorm k_check b2 s2 b5 s5 k (-1) (-1) 0 with
        | none => none
        | some r => finish r)
    (word0 x &&& Sign_bit != 0) (if word0 x &&& Sign_bit != 0 then setWord0 x (word0 x - Sign_bit) else x)
    hsign (by rw [hstep1 _ _ _ hsign]) ?_
  dsimp only
  rw [hstep1 _ _ _ hnot_inf, hstep1 _ _ _ hz]
  have hd2b_n := d2b_normal hx hs hz
  have hd2b_s := d2bSpec_proven x hx hs hz
  have hk_spec := dtoa_k_spec hx hs hz
  dsimp only at hd2b_n hd2b_s
  generalize hd2b : d2b x = b_res at hd2b_n hd2b_s hk_spec ⊢
  obtain ⟨b0, be, bbits⟩ := b_res
  dsimp only at hd2b_n hd2b_s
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
  have hd2_eq := dtoa_d2_i1_spec hx hs hz
  dsimp only at hd2_eq; rw [hd2b] at hd2_eq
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
      exact Nat.mod_eq_of_lt (bexp_lt x)
    dsimp only [d_res]
    rw [hi0_eq]
    by_cases h0 : x.bexp = 0
    · simp [h0]
    · simp [h0]
  have hsi_kc : 0 ≤ be → k_res.1 ≤ 14 → k_res.2 = false := by
    intro hbe_nn hk14
    have hk_nn : 0 ≤ k_res.1 := hk_be_nn hbe_nn
    dsimp only [k_res] at hk14 hk_nn ⊢
    by_cases h : (0 ≤ k1 && k1 ≤ Ten_pmax) = true
    · rw [ite_eq_left h]
    · rw [ite_eq_right h] at hk14 hk_nn
      exfalso
      apply h
      unfold Ten_pmax
      simp only [Bool.and_eq_true, decide_eq_true_eq]
      exact ⟨hk_nn, Int.le_trans hk14 (by decide)⟩
  exact dtoa_mode0_big_ok hx hs hz hb0_n hb0_nz hbe_lo hbe_hi hbb_lo hbb_hi hb_lb hb_ub
    hb_val hdenorm hi1_eq hk_lo hk_hi hu_lo hu_hi hkc_f hk_be_nn hsi_kc

end PyLean.Binary64
