import PyLean.Binary64.DtoaQuickFixed
import PyLean.Binary64.Props4
import PyLean.Binary64.CompareProps

/-!
Proof of `DtoaFixedCorrect` (`dtoa-fixed-correct`):
for every non-negative finite `x : F64` and `-308 ≤ ndigits ≤ 323`,
`_Py_dg_dtoa x 3 ndigits` returns digits whose decimal value lies within
half a ulp of `10 ^ (-ndigits)` from `x.toRat`.
-/

namespace PyLean.Binary64

open F64 Bigint

/-! ## 1. Small-integer exactness in mode 3 -/

private theorem f64_of_nat_exact {n : Nat} (hn : n < 2 ^ 53) :
    (ofRat (n : Rat)).isFinite = true ∧ (ofRat (n : Rat)).toRat = (n : Rat) := by
  have hrep : Rep binary64 (n : Rat) := ⟨n, 0, hn, by decide, Or.inl (by simp [pw_zero])⟩
  have hlim : Rat.abs (n : Rat) < overflowLimit := by
    rw [abs_of_nonneg (Rat.natCast_nonneg (a := n))]
    have hp := pw_le_overflowLimit (e := 53) (by decide)
    have hlt : (n : Rat) < pw 53 := by
      rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
      exact Rat.natCast_lt_natCast.2 hn
    grind
  exact ⟨(ofRat_isFinite _).2 hlim, ofRat_exact hrep hlim⟩

private theorem add_self_nat_exact {u : F64} {n : Nat}
    (hf : u.isFinite = true) (hr : u.toRat = (n : Rat)) (hn : 2 * n < 2 ^ 53) :
    (F64.add u u).isFinite = true ∧ (F64.add u u).toRat = ((2 * n : Nat) : Rat) := by
  rw [add_of_finite hf hf, hr]
  have hsum : (n : Rat) + (n : Rat) = ((2 * n : Nat) : Rat) := by
    rw [Rat.natCast_mul, show ((2 : Nat) : Rat) = 2 from rfl]; grind
  rw [hsum]
  by_cases hz : 2 * n = 0
  · rw [hz]; simp [zero_isFinite, zero_toRat]
  · rw [ite_eq_right (Rat.ne_of_gt (natCast_pos' (Nat.pos_of_ne_zero hz)))]
    exact f64_of_nat_exact hn

private theorem mul_5_tens_exact {k : Nat} (hk : k ≤ 14) :
    (F64.mul (F64.ofInt 5) (tens k)).isFinite = true ∧
      (F64.mul (F64.ofInt 5) (tens k)).toRat = ((5 * 10 ^ k : Nat) : Rat) := by
  obtain ⟨h5f, h5r⟩ := ofInt_small (n := 5) (by decide)
  obtain ⟨htf, htr⟩ := tens_exact k (by omega)
  rw [mul_of_finite h5f htf, h5r, htr, show ((5 : Int) : Rat) = 5 by decide +kernel,
    show (5 : Rat) * ((10 ^ k : Nat) : Rat) = ((5 * 10 ^ k : Nat) : Rat) by
      rw [Rat.natCast_mul, show ((5 : Nat) : Rat) = 5 from rfl]]
  have hpos : 0 < 5 * 10 ^ k := Nat.mul_pos (by decide) (Nat.pow_pos (by decide))
  rw [ite_eq_right (Rat.ne_of_gt (natCast_pos' hpos))]
  have hlt : 5 * 10 ^ k < 2 ^ 53 :=
    Nat.lt_of_le_of_lt (Nat.mul_le_mul_left 5 (Nat.pow_le_pow_right (by decide) hk)) (by decide)
  exact f64_of_nat_exact hlt

theorem smallIntDigits_mode3_correct {k : Nat} (hk : k ≤ 14) {x_rat : Rat} :
    ∀ (ndigits : Int) (ilim : Int) (fuel : Nat) (i : Nat) (u : F64) (m t : Nat) (s : List Nat),
    ilim = ndigits + (k : Int) + 1 →
    1 ≤ i → (i : Int) ≤ ilim → s.length + 1 = i →
    u.isFinite = true → u.toRat = (m : Rat) → m < 10 * 10 ^ k →
    10 ^ k ∣ 10 ^ t * m → t < fuel →
    (∀ d ∈ s, isDigit d = true) →
    (revDigitsNat s : Rat) * pow10Q ((k : Int) + 1 - s.length) +
        (m : Rat) * pow10Q (-(s.length : Int)) = x_rat →
    let r := smallIntDigits (tens k) ilim fuel i u s (k : Int)
    Rat.abs (digitsValue { digits := r.1.reverse, decpt := r.2 + 1, sign := false } - x_rat) ≤
      pow10Q (-ndigits) / 2
  | _, _, 0, _, _, _, _, _, _, _, _, _, _, _, _, _, htf, _, _ => by omega
  | ndigits, ilim, fuel + 1, i, u, m, t, s, hil, hi, hile, hlen, huf, hur, hmlt, hdvd, htf, hdig, hinv => by
    dsimp only
    unfold smallIntDigits
    obtain ⟨hq_lt, hrm, hdiv_trunc, hu1f, hu1r, hu1z_iff, hmul⟩ :=
      smallIntDigits_step hk huf hur hmlt
    obtain ⟨htf', htr⟩ := tens_exact k (by omega)
    let q := m / 10 ^ k
    let r := m % 10 ^ k
    let u1 := F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))
    have hdm : 10 ^ k * q + r = m := Nat.div_add_mod m (10 ^ k)
    have hq_nat : (q : Int).toNat = q := Int.toNat_natCast q
    let s' := (48 + q) :: s
    have hs'_dig : ∀ d ∈ s', isDigit d = true := by
      intro d hd; simp only [s', List.mem_cons] at hd
      rcases hd with rfl | hd'
      · unfold isDigit; simp only [Bool.and_eq_true, decide_eq_true_eq]; omega
      · exact hdig d hd'
    have hs'_rev : revDigitsNat s' = 10 * revDigitsNat s + q := by
      rw [revDigitsNat_cons, show 48 + q - 48 = q by omega]
    have hinv_split : (revDigitsNat s' : Rat) * pow10Q ((k : Int) + 1 - s'.length) +
        (r : Rat) * pow10Q (-(s.length : Int)) = x_rat := by
      rw [hs'_rev, List.length_cons, Rat.natCast_add, Rat.natCast_mul,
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
      rw [← hinv, hm_eq, Rat.add_mul, Rat.add_mul, show ((10 : Nat) : Rat) = 10 from rfl, hterm1, hterm2]
      grind
    simp only [hdiv_trunc]
    change Rat.abs (digitsValue
      { digits := (if u1.isZero = true then (s', (k : Int))
                   else if ((i : Int) == ilim) = true then
                     if F64.gt (F64.add u1 u1) (tens k) || (F64.eq (F64.add u1 u1) (tens k) && (q : Int) % 2 == 1) then
                       bumpUp s' (k : Int)
                     else (s'.dropWhile (· == 48), (k : Int))
                   else smallIntDigits (tens k) ilim fuel (i + 1) (F64.mul u1 (F64.ofInt 10)) s' (k : Int)).1.reverse,
        decpt := (if u1.isZero = true then (s', (k : Int))
                   else if ((i : Int) == ilim) = true then
                     if F64.gt (F64.add u1 u1) (tens k) || (F64.eq (F64.add u1 u1) (tens k) && (q : Int) % 2 == 1) then
                       bumpUp s' (k : Int)
                     else (s'.dropWhile (· == 48), (k : Int))
                   else smallIntDigits (tens k) ilim fuel (i + 1) (F64.mul u1 (F64.ofInt 10)) s' (k : Int)).2 + 1,
        sign := false } - x_rat) ≤ pow10Q (-ndigits) / 2
    by_cases hrz : r = 0
    · have hu1z : u1.isZero = true := hu1z_iff.2 hrz
      rw [ite_eq_left hu1z, digitsValue_finish]
      rw [hrz, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, Rat.add_zero] at hinv_split
      rw [hinv_split, Rat.sub_self, abs_of_nonneg (a := 0) (by decide)]
      exact rat_div_nonneg (Rat.le_of_lt (pow10Q_pos _)) (by decide)
    · have hu1nz : u1.isZero = false := Bool.eq_false_iff.2 (fun h => hrz (hu1z_iff.1 h))
      rw [ite_eq_right (by simp [hu1nz])]
      by_cases hdone : (i : Int) = ilim
      · simp only [show ((i : Int) == ilim) = true by simp [hdone], ↓reduceIte]
        have h2r_lt : 2 * r < 2 ^ 53 := by
          have : r < 10 ^ 14 := Nat.lt_of_lt_of_le hrm (Nat.pow_le_pow_right (by decide) hk)
          omega
        obtain ⟨hu2f, hu2r⟩ := add_self_nat_exact hu1f hu1r h2r_lt
        have hexp_eq : -(s.length : Int) = -ndigits - (k : Int) := by omega
        have hpow_split : (r : Rat) * pow10Q (-(s.length : Int)) =
            (r : Rat) / ((10 ^ k : Nat) : Rat) * pow10Q (-ndigits) := by
          have h10ne : ((10 ^ k : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
          rw [hexp_eq, show -ndigits - (k : Int) = -ndigits + -(k : Int) by omega, pow10Q_add,
            pow10Q_neg_natCast k, Rat.div_def]
          grind
        have hpow_s' : pow10Q ((k : Int) + 1 - s'.length) = pow10Q (-ndigits) := by
          rw [List.length_cons]; exact congrArg pow10Q (by omega)
        have h10pos : (0 : Rat) < ((10 ^ k : Nat) : Rat) := natCast_pos' (Nat.pow_pos (by decide))
        by_cases hup : (F64.gt (F64.add u1 u1) (tens k) ||
            (F64.eq (F64.add u1 u1) (tens k) && (q : Int) % 2 == 1)) = true
        · rw [ite_eq_left hup, digitsValue_finish, digitsValue_bumpUp s' (k : Int) (by simp [s']) hs'_dig,
            Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul, hpow_s']
          have hge_half : 10 ^ k ≤ 2 * r := by
            rcases Bool.or_eq_true _ _ ▸ hup with hgt | heq
            · unfold F64.gt at hgt; rw [lt_of_finite htf' hu2f, hu2r, htr, decide_eq_true_eq] at hgt
              exact Nat.le_of_lt (Rat.natCast_lt_natCast.1 hgt)
            · have heq1 := (Bool.and_eq_true _ _ ▸ heq).1
              rw [eq_of_finite hu2f htf', hu2r, htr, decide_eq_true_eq] at heq1
              exact Nat.le_of_eq (by exact_mod_cast heq1.symm)
          have hdiff : ((revDigitsNat s' : Nat) : Rat) * pow10Q (-ndigits) + pow10Q (-ndigits) - x_rat =
              (1 - (r : Rat) / ((10 ^ k : Nat) : Rat)) * pow10Q (-ndigits) := by
            rw [← hinv_split, hpow_s', hpow_split]; grind
          have hfrac_nn : 0 ≤ 1 - (r : Rat) / ((10 ^ k : Nat) : Rat) := by
            have : (r : Rat) / ((10 ^ k : Nat) : Rat) ≤ 1 := (rat_div_le_iff h10pos).2 (by
              rw [Rat.one_mul]; exact_mod_cast Nat.le_of_lt hrm)
            grind
          have hfrac_le : 1 - (r : Rat) / ((10 ^ k : Nat) : Rat) ≤ 1 / 2 := by
            have hhalf : (1 / 2 : Rat) ≤ (r : Rat) / ((10 ^ k : Nat) : Rat) := by
              rw [rat_le_div_iff h10pos]
              have h2r : ((10 ^ k : Nat) : Rat) ≤ 2 * (r : Rat) := by exact_mod_cast hge_half
              grind
            grind
          rw [hdiff, abs_of_nonneg (Rat.mul_nonneg hfrac_nn (Rat.le_of_lt (pow10Q_pos _)))]
          have := Rat.mul_le_mul_of_nonneg_right hfrac_le (Rat.le_of_lt (pow10Q_pos (-ndigits)))
          simpa [Rat.div_def, Rat.mul_comm] using this
        · have hup_f : (F64.gt (F64.add u1 u1) (tens k) ||
              (F64.eq (F64.add u1 u1) (tens k) && (q : Int) % 2 == 1)) = false :=
            Bool.eq_false_iff.2 hup
          rw [ite_eq_right (by simp [hup_f]), digitsValue_finish]
          change Rat.abs ((revDigitsNat (stripTrailingZeros s') : Rat) *
            pow10Q ((k : Int) + 1 - (stripTrailingZeros s').length) - x_rat) ≤ _
          rw [digitsValue_stripTrailingZeros s' (k : Int), hpow_s']
          have hle_half : 2 * r ≤ 10 ^ k := by
            refine Classical.byContradiction fun hc => ?_
            have hgt : 10 ^ k < 2 * r := by omega
            have hb : F64.gt (F64.add u1 u1) (tens k) = true := by
              unfold F64.gt; rw [lt_of_finite htf' hu2f, hu2r, htr, decide_eq_true_eq]
              exact Rat.natCast_lt_natCast.2 hgt
            simp [hb] at hup_f
          have hdiff : ((revDigitsNat s' : Nat) : Rat) * pow10Q (-ndigits) - x_rat =
              -((r : Rat) / ((10 ^ k : Nat) : Rat) * pow10Q (-ndigits)) := by
            rw [← hinv_split, hpow_s', hpow_split]; grind
          have hfrac_le : (r : Rat) / ((10 ^ k : Nat) : Rat) ≤ 1 / 2 := by
            rw [rat_div_le_iff h10pos]
            have h2r : 2 * (r : Rat) ≤ ((10 ^ k : Nat) : Rat) := by exact_mod_cast hle_half
            grind
          rw [hdiff, abs_neg, abs_of_nonneg (Rat.mul_nonneg (rat_div_nonneg (Rat.natCast_nonneg (a := r)) (Rat.le_of_lt h10pos)) (Rat.le_of_lt (pow10Q_pos _)))]
          have := Rat.mul_le_mul_of_nonneg_right hfrac_le (Rat.le_of_lt (pow10Q_pos (-ndigits)))
          simpa [Rat.div_def, Rat.mul_comm] using this
      · simp only [show ((i : Int) == ilim) = false by simp [hdone], Bool.false_eq_true, ↓reduceIte]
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
            rw [Nat.succ_eq_add_one, Nat.sub_add_cancel ht_pos] at this; exact this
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
        exact smallIntDigits_mode3_correct hk ndigits ilim fuel (i + 1) _ (r * 10) (t - 1) s'
          hil (by omega) (by omega) (by simp [s', hlen]) hmf hmr (by omega) hdvd' (by omega) hs'_dig hinv'

/-! ## 2. Bigint `fixedDigits` correctness in mode 3 -/

theorem fixedDigits_mode3_correct (S : Bigint) (ndigits ilim k : Int) (x_rat : Rat)
    (hSn : Normal S) (hSlo : 2 ^ 27 ≤ S.top) (hShi : S.top < 2 ^ 28)
    (hil : ilim = ndigits + k + 1) :
    ∀ (fuel : Nat) (i : Nat) (b : Bigint) (s : List Nat),
    1 ≤ i → (i : Int) ≤ ilim → ilim.toNat - i < fuel → s.length + 1 = i →
    Normal b → b.val < 10 * S.val →
    (∀ d ∈ s, isDigit d = true) →
    (revDigitsNat s : Rat) * pow10Q (k + 1 - s.length) +
        (b.val : Rat) / (S.val : Rat) * pow10Q (k - s.length) = x_rat →
    ∃ r, fixedDigits S ilim fuel i b s k = some r ∧
      Rat.abs (digitsValue { digits := r.1.reverse, decpt := r.2 + 1, sign := false } - x_rat) ≤
        pow10Q (-ndigits) / 2
  | 0, _, _, _, _, hile, hfuel, _, _, _, _, _ => by omega
  | fuel + 1, i, b, s, hi, hile, hfuel, hlen, hbn, hblt, hdig, hinv => by
    have hSpos : 0 < S.val := by
      have hge := (limbsVal_lt_top_succ S.x hSn.limbs hSn.ne).2
      change S.top * 2 ^ (32 * (S.x.length - 1)) ≤ S.val at hge
      have hmul : 0 < S.top * 2 ^ (32 * (S.x.length - 1)) := Nat.mul_pos (by omega) (Nat.two_pow_pos _)
      omega
    have hSrat_pos : (0 : Rat) < (S.val : Rat) := natCast_pos' hSpos
    have hSne : (S.val : Rat) ≠ 0 := Rat.ne_of_gt hSrat_pos
    unfold fixedDigits
    obtain ⟨hdm, hrem_lt, hq_lt, hrem_n⟩ := quorem_normal hbn hSn hblt hSlo hShi
    generalize hqr : quorem b S = qr at hdm hrem_lt hq_lt hrem_n ⊢
    obtain ⟨q, b1⟩ := qr
    dsimp only at hdm hrem_lt hq_lt hrem_n ⊢
    let dig := q + 48
    let s' := dig :: s
    have hs'_dig : ∀ d ∈ s', isDigit d = true := by
      intro d hd; simp only [s', List.mem_cons] at hd
      rcases hd with rfl | hd'
      · unfold isDigit; simp only [Bool.and_eq_true, decide_eq_true_eq]; omega
      · exact hdig d hd'
    have hs'_rev : revDigitsNat s' = 10 * revDigitsNat s + q := by
      rw [revDigitsNat_cons, show dig - 48 = q by omega]
    have hinv_split : (revDigitsNat s' : Rat) * pow10Q (k + 1 - s'.length) +
        (b1.val : Rat) / (S.val : Rat) * pow10Q (k - s.length) = x_rat := by
      rw [hs'_rev, List.length_cons, Rat.natCast_add, Rat.natCast_mul,
        show ((10 : Nat) : Rat) = 10 from rfl,
        show k + 1 - ((s.length + 1 : Nat) : Int) = k - s.length by omega]
      have hterm1 : (10 : Rat) * (revDigitsNat s : Rat) * pow10Q (k - s.length) =
          (revDigitsNat s : Rat) * pow10Q (k + 1 - s.length) := by
        rw [show k + 1 - s.length = (k - s.length) + 1 by omega, pow10Q_succ]; grind
      have hb_rat : (b.val : Rat) / (S.val : Rat) = (q : Rat) + (b1.val : Rat) / (S.val : Rat) := by
        have hq_nat : (b.val : Rat) = (q : Rat) * (S.val : Rat) + (b1.val : Rat) := by
          exact_mod_cast hdm
        rw [hq_nat, Rat.div_def, Rat.add_mul, Rat.mul_assoc, Rat.mul_inv_cancel _ hSne, Rat.mul_one, ← Rat.div_def]
      rw [← hinv, hb_rat, Rat.add_mul, Rat.add_mul, hterm1]; grind
    by_cases hz : b1.isZero = true
    · simp only [hz, ↓reduceIte]
      have hb10 : b1.val = 0 := (bigint_isZero_iff_val_zero hrem_n).1 hz
      refine ⟨(s', k), rfl, ?_⟩
      rw [digitsValue_finish]
      rw [hb10, show ((0 : Nat) : Rat) = 0 from rfl, Rat.div_def, Rat.zero_mul, Rat.zero_mul, Rat.add_zero] at hinv_split
      rw [hinv_split, Rat.sub_self, abs_of_nonneg (a := 0) (by decide)]
      exact rat_div_nonneg (Rat.le_of_lt (pow10Q_pos _)) (by decide)
    · have hnz : b1.isZero = false := Bool.eq_false_iff.2 hz
      have hb1_ne : b1.val ≠ 0 := fun h => hz ((bigint_isZero_iff_val_zero hrem_n).2 h)
      simp only [hnz, Bool.false_eq_true, ↓reduceIte]
      by_cases hdone : ilim ≤ (i : Int)
      · simp only [hdone, ↓reduceIte]
        have hi_eq : (i : Int) = ilim := by omega
        have hpow_s' : pow10Q (k + 1 - s'.length) = pow10Q (-ndigits) := by
          rw [List.length_cons]; exact congrArg pow10Q (by omega)
        have hpow_s : pow10Q (k - s.length) = pow10Q (-ndigits) := congrArg pow10Q (by omega)
        have hb2_n : Normal (lshift b1 1) := lshift_normal hrem_n hb1_ne
        have hb2_v : (lshift b1 1).val = 2 * b1.val := by
          rw [lshiftValue_proven b1 1 hrem_n.limbs, Nat.mul_comm]
        have hcmp := cmpSpec_proven (lshift b1 1) S hb2_n hSn
        by_cases hup : (decide (0 < cmp (lshift b1 1) S) || (cmp (lshift b1 1) S == 0 && dig % 2 == 1)) = true
        · rw [ite_eq_left hup]
          refine ⟨bumpUp s' k, rfl, ?_⟩
          rw [digitsValue_finish, digitsValue_bumpUp s' k (by simp [s']) hs'_dig,
            Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul, hpow_s']
          have hge_half : S.val ≤ 2 * b1.val := by
            rcases Bool.or_eq_true _ _ ▸ hup with hgt | heq
            · have := hcmp.2.2.1 (decide_eq_true_eq.mp hgt); rw [hb2_v] at this; omega
            · have h0 : cmp (lshift b1 1) S = 0 := beq_iff_eq.1 (Bool.and_eq_true _ _ ▸ heq).1
              have := hcmp.2.1.1 h0; rw [hb2_v] at this; omega
          have hdiff : ((revDigitsNat s' : Nat) : Rat) * pow10Q (-ndigits) + pow10Q (-ndigits) - x_rat =
              (1 - (b1.val : Rat) / (S.val : Rat)) * pow10Q (-ndigits) := by
            rw [← hinv_split, hpow_s', hpow_s]; grind
          have hfrac_nn : 0 ≤ 1 - (b1.val : Rat) / (S.val : Rat) := by
            have : (b1.val : Rat) / (S.val : Rat) ≤ 1 := (rat_div_le_iff hSrat_pos).2 (by
              rw [Rat.one_mul]; exact_mod_cast Nat.le_of_lt hrem_lt)
            grind
          have hfrac_le : 1 - (b1.val : Rat) / (S.val : Rat) ≤ 1 / 2 := by
            have hhalf : (1 / 2 : Rat) ≤ (b1.val : Rat) / (S.val : Rat) := by
              rw [rat_le_div_iff hSrat_pos]
              have h2b : (S.val : Rat) ≤ 2 * (b1.val : Rat) := by exact_mod_cast hge_half
              grind
            grind
          rw [hdiff, abs_of_nonneg (Rat.mul_nonneg hfrac_nn (Rat.le_of_lt (pow10Q_pos _)))]
          have := Rat.mul_le_mul_of_nonneg_right hfrac_le (Rat.le_of_lt (pow10Q_pos (-ndigits)))
          simpa [Rat.div_def, Rat.mul_comm] using this
        · have hup_f : (decide (0 < cmp (lshift b1 1) S) || (cmp (lshift b1 1) S == 0 && dig % 2 == 1)) = false :=
            Bool.eq_false_iff.2 hup
          rw [ite_eq_right hup]
          refine ⟨(stripTrailingZeros s', k), rfl, ?_⟩
          rw [digitsValue_finish, digitsValue_stripTrailingZeros s' k, hpow_s']
          have hle_half : 2 * b1.val ≤ S.val := by
            refine Classical.byContradiction fun hc => ?_
            have hlt : S.val < (lshift b1 1).val := by rw [hb2_v]; omega
            have hgt : 0 < cmp (lshift b1 1) S := by
              by_cases h1 : cmp (lshift b1 1) S < 0
              · have := hcmp.1.1 h1; omega
              · by_cases h2 : cmp (lshift b1 1) S = 0
                · have := hcmp.2.1.1 h2; omega
                · omega
            simp [decide_eq_true hgt] at hup_f
          have hdiff : ((revDigitsNat s' : Nat) : Rat) * pow10Q (-ndigits) - x_rat =
              -((b1.val : Rat) / (S.val : Rat) * pow10Q (-ndigits)) := by
            rw [← hinv_split, hpow_s', hpow_s]; grind
          have hfrac_le : (b1.val : Rat) / (S.val : Rat) ≤ 1 / 2 := by
            rw [rat_div_le_iff hSrat_pos]
            have h2b : 2 * (b1.val : Rat) ≤ (S.val : Rat) := by exact_mod_cast hle_half
            grind
          rw [hdiff, abs_neg, abs_of_nonneg (Rat.mul_nonneg (rat_div_nonneg (Rat.natCast_nonneg (a := b1.val)) (Rat.le_of_lt hSrat_pos)) (Rat.le_of_lt (pow10Q_pos _)))]
          have := Rat.mul_le_mul_of_nonneg_right hfrac_le (Rat.le_of_lt (pow10Q_pos (-ndigits)))
          simpa [Rat.div_def, Rat.mul_comm] using this
      · simp only [hdone, ↓reduceIte]
        have hblt' : (multadd b1 10 0).val < 10 * S.val := by
          rw [multadd_val, Nat.add_zero, Nat.mul_comm 10 S.val]
          exact Nat.mul_lt_mul_of_pos_right hrem_lt (by decide)
        have hinv' : (revDigitsNat s' : Rat) * pow10Q (k + 1 - s'.length) +
            ((multadd b1 10 0).val : Rat) / (S.val : Rat) * pow10Q (k - s'.length) = x_rat := by
          have hterm : ((multadd b1 10 0).val : Rat) / (S.val : Rat) * pow10Q (k - s'.length) =
              (b1.val : Rat) / (S.val : Rat) * pow10Q (k - s.length) := by
            rw [multadd_val, Nat.add_zero, Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl,
              List.length_cons, show k - (s.length : Int) = (k - ((s.length + 1 : Nat) : Int)) + 1 by omega,
              pow10Q_succ]
            simp only [Rat.div_def]; grind
          rw [hterm]; exact hinv_split
        exact fixedDigits_mode3_correct S ndigits ilim k x_rat hSn hSlo hShi hil
          fuel (i + 1) (multadd b1 10 0) s' (by omega) (by omega) (by omega) (by simp [s', hlen])
          (multadd_normal hrem_n (m := 10) (a := 0) (by decide) (by decide) (by decide))
          hblt' hs'_dig hinv'

/-! ## 3. Atomic big-path, dispatch, and `dtoaFixedCorrect_proven` -/

private theorem dtoa_mode3_big_ok {u : F64}
    {b0 : Bigint} {be : Int} {bbits : Nat} {i1 : Int} {denorm : Bool}
    {k0 ndigits ilim0 ilim1 : Int} {kc : Bool}
    (huf : u.isFinite = true) (hus : u.sign = false) (hnz : u.isZero = false)
    (hd2b : d2b u = (b0, be, bbits))
    (hb0_n : Normal b0) (hb0_nz : b0.val ≠ 0)
    (hbe_lo : -1074 ≤ be) (hbe_hi : be ≤ 1023)
    (hb_val : (b0.val : Rat) * pw be = u.toRat)
    (hi1_eq : i1 = (bbits : Int) + be - 1)
    (hk_lo : -324 ≤ k0) (hk_hi : k0 ≤ 308)
    (hu_lo : pow10Q k0 * (1 / 4) ≤ u.toRat) (hu_hi : u.toRat < pow10Q (k0 + 1))
    (hkc_f : kc = false → pow10Q k0 ≤ u.toRat)
    (hk_be_nn : 0 ≤ be → 0 ≤ k0)
    (hnd_lo : -308 ≤ ndigits) (hnd_hi : ndigits ≤ 323)
    (hil0 : ilim0 = ndigits + k0 + 1) (hil1 : ilim1 = ndigits + k0) :
    ∃ out,
      (if 0 ≤ be && k0 ≤ Int_max then
        let ds' := tens k0.toNat
        if ndigits < 0 && ilim0 ≤ 0 then
          if ilim0 < 0 || F64.le u (F64.mul (F64.ofInt 5) ds') then
            some { digits := ([] : List Nat).reverse, decpt := -1 - ndigits + 1, sign := false }
          else some { digits := ([49] : List Nat).reverse, decpt := k0 + 1 + 1, sign := false }
        else
          let r := smallIntDigits ds' ilim0 40 1 u [] k0
          some { digits := r.1.reverse, decpt := r.2 + 1, sign := false }
      else
        let j : Int := (bbits : Int) - i1 - 1
        let (b2a, s2a) : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
        let (b2, s2, b5, s5) : Int × Int × Nat × Nat :=
          if 0 ≤ k0 then (b2a, s2a + k0, 0, k0.toNat) else (b2a - k0, s2a, (-k0).toNat, 0)
        match dtoaBig u 3 b0 be bbits denorm kc b2 s2 b5 s5 k0 ilim0 ilim1 ndigits with
        | none => none
        | some r => some { digits := r.1.reverse, decpt := r.2 + 1, sign := false }) = some out ∧
      Rat.abs (digitsValue out - u.toRat) ≤ pow10Q (-ndigits) / 2 := by
  have hu_nn : 0 ≤ u.toRat := by
    rw [toRat_of_finite huf, hus, ite_eq_right (by decide)]
    exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
  by_cases hsi : (0 ≤ be && k0 ≤ Int_max) = true
  · simp only [hsi, ↓reduceIte]
    have hsi' : 0 ≤ be ∧ k0 ≤ 14 := by
      unfold Int_max at hsi; simp only [Bool.and_eq_true, decide_eq_true_eq] at hsi; exact hsi
    have hk_nn : 0 ≤ k0 := hk_be_nn hsi'.1
    have hk_eq : (k0.toNat : Int) = k0 := by omega
    by_cases hneg : (ndigits < 0 && ilim0 ≤ 0) = true
    · simp only [hneg, ↓reduceIte]
      have hneg' : ndigits < 0 ∧ ilim0 ≤ 0 := by
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hneg; exact hneg
      by_cases hlt0 : (ilim0 < 0 || F64.le u (F64.mul (F64.ofInt 5) (tens k0.toNat))) = true
      · simp only [hlt0, ↓reduceIte]
        refine ⟨_, rfl, ?_⟩
        rw [digitsValue_finish, revDigitsNat_nil, show ((0 : Nat) : Rat) = 0 from rfl,
          Rat.zero_mul, show (0 : Rat) - u.toRat = -u.toRat by grind, abs_neg, abs_of_nonneg hu_nn]
        rcases Bool.or_eq_true _ _ ▸ hlt0 with hlt | hle
        · have hlt' : ilim0 < 0 := decide_eq_true_eq.mp hlt
          have hle_p : pow10Q (k0 + 1) ≤ pow10Q (-ndigits) / 2 := by
            have h1 : k0 + 1 ≤ -ndigits - 1 := by omega
            have h2 := pow10Q_le h1
            have h3 : pow10Q (-ndigits) = 10 * pow10Q (-ndigits - 1) := by
              have := pow10Q_succ (-ndigits - 1)
              rwa [show -ndigits - 1 + 1 = -ndigits by omega] at this
            rw [h3]; have := pow10Q_pos (-ndigits - 1); grind
          grind
        · obtain ⟨h5tf, h5tr⟩ := mul_5_tens_exact (k := k0.toNat) (by omega)
          rw [le_of_finite huf h5tf, h5tr, decide_eq_true_eq] at hle
          have h5eq : ((5 * 10 ^ k0.toNat : Nat) : Rat) = 5 * pow10Q k0 := by
            rw [Rat.natCast_mul, show ((5 : Nat) : Rat) = 5 from rfl, ← pow10Q_natCast, hk_eq]
          rw [h5eq] at hle
          have h5le : 5 * pow10Q k0 ≤ pow10Q (-ndigits) / 2 := by
            have h1 : k0 + 1 ≤ -ndigits := by omega
            have h2 := pow10Q_le h1
            rw [pow10Q_succ] at h2; grind
          grind
      · have hlt0_f : (ilim0 < 0 || F64.le u (F64.mul (F64.ofInt 5) (tens k0.toNat))) = false :=
          Bool.eq_false_iff.2 hlt0
        simp only [hlt0_f, Bool.false_eq_true, ↓reduceIte]
        have hi0 : ilim0 = 0 := by
          have : ¬ (ilim0 < 0) := by
            intro h; have : (ilim0 < 0 || F64.le u (F64.mul (F64.ofInt 5) (tens k0.toNat))) = true := by simp [h]
            simp [this] at hlt0_f
          omega
        obtain ⟨h5tf, h5tr⟩ := mul_5_tens_exact (k := k0.toNat) (by omega)
        have hgt5 : 5 * pow10Q k0 < u.toRat := by
          have hnot_le : F64.le u (F64.mul (F64.ofInt 5) (tens k0.toNat)) = false := by
            cases hc : F64.le u (F64.mul (F64.ofInt 5) (tens k0.toNat))
            · rfl
            · simp [hc] at hlt0_f
          rw [le_of_finite huf h5tf, h5tr, decide_eq_false_iff_not] at hnot_le
          have h5eq : ((5 * 10 ^ k0.toNat : Nat) : Rat) = 5 * pow10Q k0 := by
            rw [Rat.natCast_mul, show ((5 : Nat) : Rat) = 5 from rfl, ← pow10Q_natCast, hk_eq]
          rw [h5eq] at hnot_le; grind
        refine ⟨_, rfl, ?_⟩
        rw [digitsValue_finish, revDigitsNat_cons, revDigitsNat_nil, List.length_cons, List.length_nil,
          show 49 - 48 = 1 by decide, Nat.mul_zero, Nat.zero_add, show ((1 : Nat) : Rat) = 1 from rfl,
          Rat.one_mul, show k0 + 1 + 1 - ((0 + 1 : Nat) : Int) = k0 + 1 by omega, pow10Q_succ,
          show -ndigits = k0 + 1 by omega, pow10Q_succ]
        rw [pow10Q_succ] at hu_hi
        rw [abs_of_nonneg (by grind)]; grind
    · have hneg_f : (ndigits < 0 && ilim0 ≤ 0) = false := Bool.eq_false_iff.2 hneg
      simp only [hneg_f, Bool.false_eq_true, ↓reduceIte]
      have h1_le_il : (1 : Int) ≤ ilim0 := by
        by_cases hnd : ndigits < 0
        · have : ¬ (ilim0 ≤ 0) := fun h => hneg (by simp [hnd, h])
          omega
        · omega
      let m := b0.val * 2 ^ be.toNat
      have hu_nat : u.toRat = (m : Rat) := by
        rw [← hb_val, Rat.natCast_mul, ← pw_natCast, show (be.toNat : Int) = be by omega]
      have hm_hi : m < 10 * 10 ^ k0.toNat := by
        have hk1 : ((k0.toNat + 1 : Nat) : Int) = k0 + 1 := by omega
        have htmp : u.toRat < pow10Q ((k0.toNat + 1 : Nat) : Int) := by rwa [hk1]
        rw [pow10Q_natCast, Nat.pow_succ, Nat.mul_comm, hu_nat] at htmp
        exact Rat.natCast_lt_natCast.1 htmp
      have hinv : (revDigitsNat [] : Rat) * pow10Q ((k0.toNat : Int) + 1 - ([] : List Nat).length) +
          (m : Rat) * pow10Q (-(([] : List Nat).length : Int)) = u.toRat := by
        rw [revDigitsNat_nil, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, Rat.zero_add,
          List.length_nil, show -((0 : Nat) : Int) = 0 by decide, pow10Q_zero, Rat.mul_one, hu_nat]
      have hres := smallIntDigits_mode3_correct (k := k0.toNat) (by omega) ndigits ilim0 40 1 u m k0.toNat []
        (by omega) (by omega) h1_le_il rfl huf hu_nat hm_hi (Nat.dvd_mul_right _ _) (by omega) (by simp) hinv
      dsimp only at hres
      rw [hk_eq] at hres
      exact ⟨_, rfl, hres⟩
  · simp only [hsi, Bool.false_eq_true, ↓reduceIte]
    let j : Int := (bbits : Int) - i1 - 1
    let b2a : Int := if 0 ≤ j then 0 else -j
    let s2a : Int := if 0 ≤ j then j else 0
    let b20 : Int := if 0 ≤ k0 then b2a else b2a - k0
    let s20 : Int := if 0 ≤ k0 then s2a + k0 else s2a
    let b5 : Nat := if 0 ≤ k0 then 0 else (-k0).toNat
    let s5 : Nat := if 0 ≤ k0 then k0.toNat else 0
    have hb20_nn : 0 ≤ b20 := by dsimp [b20, b2a]; split <;> split <;> omega
    have hs20_nn : 0 ≤ s20 := by dsimp [s20, s2a]; split <;> split <;> omega
    have hb5_hi : b5 ≤ 324 := by dsimp [b5]; split <;> omega
    have hs5_hi : s5 ≤ 308 := by dsimp [s5]; split <;> omega
    have hpow_eq : (b0.val : Rat) * pw b20 * ((5 ^ b5 : Nat) : Rat) /
        (pw s20 * ((5 ^ s5 : Nat) : Rat)) = u.toRat / pow10Q k0 := by
      have hj_eq : j = -be := by dsimp [j]; rw [hi1_eq]; omega
      have hbs_diff : b2a - s2a = be := by dsimp [b2a, s2a]; split <;> omega
      have h5cast : ∀ m : Nat, (5 : Rat) ^ m = ((5 ^ m : Nat) : Rat) := by
        intro m; induction m with
        | zero => simp
        | succ m ih => rw [Nat.pow_succ, Rat.pow_succ, ih, Rat.natCast_mul]; rfl
      rw [← hb_val, pow10Q_mul_pw k0]
      by_cases hkn : 0 ≤ k0
      · simp only [b20, s20, b5, s5, hkn, ↓reduceIte, Nat.pow_zero]
        have hk_eq : (k0.toNat : Int) = k0 := by omega
        have h1 : pw b2a / pw (s2a + k0) = pw be / pw k0 := by
          rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add]
          exact congrArg pw (by omega)
        have h5z : (5 : Rat) ^ k0 = ((5 ^ k0.toNat : Nat) : Rat) := by
          have htmp : (5 : Rat) ^ (k0.toNat : Int) = ((5 ^ k0.toNat : Nat) : Rat) := by
            rw [Rat.zpow_natCast, h5cast]
          rwa [hk_eq] at htmp
        have h5ne : ((5 ^ k0.toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        rw [h5z, show ((1 : Nat) : Rat) = 1 from rfl, Rat.mul_one]
        simp only [Rat.div_def] at h1 ⊢
        have hi1' : (pw (s2a + k0) * ((5 ^ k0.toNat : Nat) : Rat))⁻¹ =
            (pw (s2a + k0))⁻¹ * ((5 ^ k0.toNat : Nat) : Rat)⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pw_ne (s2a + k0); grind)
        have hi2' : (((5 ^ k0.toNat : Nat) : Rat) * pw k0)⁻¹ =
            ((5 ^ k0.toNat : Nat) : Rat)⁻¹ * (pw k0)⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pw_ne k0; grind)
        rw [hi1', hi2']; grind
      · simp only [b20, s20, b5, s5, hkn, ↓reduceIte, Nat.pow_zero]
        have hk_eq : k0 = -((-k0).toNat : Int) := by omega
        have h1 : pw (b2a - k0) / pw s2a = pw be / pw k0 := by
          rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add]
          exact congrArg pw (by omega)
        have h5z : (5 : Rat) ^ k0 = (((5 ^ (-k0).toNat : Nat) : Rat))⁻¹ := by
          have htmp : (5 : Rat) ^ (-((-k0).toNat : Int)) = (((5 ^ (-k0).toNat : Nat) : Rat))⁻¹ := by
            rw [Rat.zpow_neg, Rat.zpow_natCast, h5cast]
          rwa [← hk_eq] at htmp
        have h5ne : ((5 ^ (-k0).toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        rw [h5z, show ((1 : Nat) : Rat) = 1 from rfl, Rat.mul_one]
        simp only [Rat.div_def] at h1 ⊢
        have hi2' : (((5 ^ (-k0).toNat : Nat) : Rat)⁻¹ * pw k0)⁻¹ =
            ((5 ^ (-k0).toNat : Nat) : Rat) * (pw k0)⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pw_ne k0; grind)
        rw [hi2']; grind
    have hp_b2 : (if 0 ≤ k0 then (b2a, s2a + k0, 0, k0.toNat) else (b2a - k0, s2a, (-k0).toNat, 0)).1 = b20 := by
      dsimp only [b20]; split <;> rfl
    have hp_s2 : (if 0 ≤ k0 then (b2a, s2a + k0, 0, k0.toNat) else (b2a - k0, s2a, (-k0).toNat, 0)).2.1 = s20 := by
      dsimp only [s20]; split <;> rfl
    have hp_b5 : (if 0 ≤ k0 then (b2a, s2a + k0, 0, k0.toNat) else (b2a - k0, s2a, (-k0).toNat, 0)).2.2.1 = b5 := by
      dsimp only [b5]; split <;> rfl
    have hp_s5 : (if 0 ≤ k0 then (b2a, s2a + k0, 0, k0.toNat) else (b2a - k0, s2a, (-k0).toNat, 0)).2.2.2 = s5 := by
      dsimp only [s5]; split <;> rfl
    have hba1 : (if 0 ≤ j then ((0 : Int), j) else (-j, 0)).1 = b2a := by dsimp only [b2a]; split <;> rfl
    have hba2 : (if 0 ≤ j then ((0 : Int), j) else (-j, 0)).2 = s2a := by dsimp only [s2a]; split <;> rfl
    simp only [show (bbits : Int) - i1 - 1 = j from rfl, hba1, hba2, hp_b2, hp_s2, hp_b5, hp_s5]
    have hsetup := dtoaBig_fixed_setup (denorm := denorm) (k_check := kc) (ilim0 := ilim0) (ilim1 := ilim1)
      (ndigits := ndigits) 3 (Or.inr rfl) huf hus hnz hd2b hb0_n hb0_nz hbe_lo hbe_hi hb_val hpow_eq
      hk_lo hk_hi hb5_hi hs5_hi hb20_nn hs20_nn hu_lo hu_hi hkc_f
    unfold dtoaBig
    dsimp only at hsetup ⊢
    simp only [show (3 == 0) = false by decide, show (3 == 3) = true by decide,
      Bool.false_eq_true, ↓reduceIte, Bool.and_true, Bool.false_and] at hsetup ⊢
    let p2 : Int × Int × Int :=
      if (decide (0 < b20) && decide (0 < s20)) = true then
        let i := min b20 s20; (b20 - i, b20 - i, s20 - i)
      else (b20, b20, s20)
    let p3 : Bigint × Bigint := if 0 < b5 then (pow5mult b0 b5, i2b 1) else (b0, i2b 1)
    let S0 : Bigint := if 0 < s5 then pow5mult (i2b 1) s5 else i2b 1
    let ii : Nat := dshift S0 p2.2.2
    let b2 : Bigint := if 0 < p2.1 + ii then lshift p3.1 (p2.1 + ii).toNat else p3.1
    let S1 : Bigint := if 0 < p2.2.2 + ii then lshift S0 (p2.2.2 + ii).toNat else S0
    let p4 : Bigint × Bigint × Int × Int :=
      if (kc && decide (cmp b2 S1 < 0)) = true then (multadd b2 10 0, p3.2, k0 - 1, ilim1)
      else (b2, p3.2, k0, ilim0)
    change Normal p4.1 ∧ Normal S1 ∧ p4.1.val ≠ 0 ∧ S1.val ≠ 0 ∧
      2 ^ 27 ≤ S1.top ∧ S1.top < 2 ^ 28 ∧
      S1.val ≤ p4.1.val ∧ p4.1.val < 10 * S1.val ∧
      (p4.1.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q p4.2.2.1 ∧
      ∃ t : Nat, t ≤ 1090 ∧ S1.val ∣ 10 ^ t * p4.1.val at hsetup
    obtain ⟨hb3n, hS1n, _, hS1nz, hS1lo, hS1hi, _, hb3lt, hrat_b3, _⟩ := hsetup
    have hilim_eq : p4.2.2.2 = ndigits + p4.2.2.1 + 1 := by
      dsimp only [p4]; split <;> dsimp only <;> omega
    have hk_bnds : -325 ≤ p4.2.2.1 ∧ p4.2.2.1 ≤ 308 := by
      dsimp only [p4]; split <;> dsimp only <;> omega
    have hS1pos : (0 : Rat) < (S1.val : Rat) := natCast_pos' (Nat.pos_of_ne_zero hS1nz)
    have hpk_pos : 0 < pow10Q p4.2.2.1 := pow10Q_pos _
    have hu_eq_b3 : u.toRat = (p4.1.val : Rat) / (S1.val : Rat) * pow10Q p4.2.2.1 := by
      rw [hrat_b3, Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one]
    have hfzv : ∀ (b3 S1 : Bigint) (k ilim : Int),
        Normal b3 → Normal S1 → S1.val ≠ 0 → 2 ^ 27 ≤ S1.top → S1.top < 2 ^ 28 →
        b3.val < 10 * S1.val → (b3.val : Rat) / (S1.val : Rat) = u.toRat / pow10Q k →
        ilim = ndigits + k + 1 → -325 ≤ k ∧ k ≤ 308 →
        ∃ out,
          (match (match (if decide (ilim ≤ 0) = true then
              if ilim < 0 then some (some ([], -1 - ndigits))
              else
                let S2 := multadd S1 5 0
                if cmp b3 S2 ≤ 0 then some (some ([], -1 - ndigits))
                else some (some ([49], k + 1))
            else none) with
           | some r => r
           | none => fixedDigits S1 ilim 1300 1 b3 [] k) with
           | none => none
           | some r' => some { digits := r'.1.reverse, decpt := r'.2 + 1, sign := false }) = some out ∧
          Rat.abs (digitsValue out - u.toRat) ≤ pow10Q (-ndigits) / 2 := by
      intro b3 S1 k ilim hb3n hS1n hS1nz hS1lo hS1hi hb3lt hrat_b3 hilim_eq hk_bnds
      have hS1pos : (0 : Rat) < (S1.val : Rat) := natCast_pos' (Nat.pos_of_ne_zero hS1nz)
      have hpk_pos : 0 < pow10Q k := pow10Q_pos _
      have hu_eq_b3 : u.toRat = (b3.val : Rat) / (S1.val : Rat) * pow10Q k := by
        rw [hrat_b3, Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one]
      by_cases hfz : ilim ≤ 0
      · simp only [hfz, decide_true, ↓reduceIte]
        by_cases hlt : ilim < 0
        · simp only [hlt, ↓reduceIte]
          refine ⟨_, rfl, ?_⟩
          rw [digitsValue_finish, revDigitsNat_nil, show ((0 : Nat) : Rat) = 0 from rfl,
            Rat.zero_mul, show (0 : Rat) - u.toRat = -u.toRat by grind, abs_neg, abs_of_nonneg hu_nn]
          have hu_lt10 : u.toRat < 10 * pow10Q k := by
            rw [hu_eq_b3]
            have : (b3.val : Rat) / (S1.val : Rat) < 10 :=
              (Rat.div_lt_iff hS1pos).2 (by exact_mod_cast hb3lt)
            exact Rat.mul_lt_mul_of_pos_right this hpk_pos
          have h1 : pow10Q (k + 1) ≤ pow10Q (-ndigits - 1) := pow10Q_le (by omega)
          rw [pow10Q_succ] at h1
          have h2 : pow10Q (-ndigits) = 10 * pow10Q (-ndigits - 1) := by
            have := pow10Q_succ (-ndigits - 1)
            rwa [show -ndigits - 1 + 1 = -ndigits by omega] at this
          rw [h2]; have := pow10Q_pos (-ndigits - 1); grind
        · simp only [hlt, ↓reduceIte]
          have hi0 : ilim = 0 := by omega
          have hk1_eq : -ndigits = k + 1 := by omega
          have hS2n : Normal (multadd S1 5 0) :=
            multadd_normal hS1n (m := 5) (a := 0) (by decide) (by decide) (by decide)
          have hS2v : (multadd S1 5 0).val = 5 * S1.val := by
            rw [multadd_val, Nat.add_zero, Nat.mul_comm]
          have hcmp := cmpSpec_proven b3 (multadd S1 5 0) hb3n hS2n
          by_cases hle : cmp b3 (multadd S1 5 0) ≤ 0
          · simp only [hle, ↓reduceIte]
            refine ⟨_, rfl, ?_⟩
            rw [digitsValue_finish, revDigitsNat_nil, show ((0 : Nat) : Rat) = 0 from rfl,
              Rat.zero_mul, show (0 : Rat) - u.toRat = -u.toRat by grind, abs_neg, abs_of_nonneg hu_nn,
              hk1_eq, pow10Q_succ, hu_eq_b3]
            have hb_le5 : b3.val ≤ 5 * S1.val := by
              by_cases hc : cmp b3 (multadd S1 5 0) < 0
              · have := hcmp.1.1 hc; rw [hS2v] at this; omega
              · have : cmp b3 (multadd S1 5 0) = 0 := by omega
                have := hcmp.2.1.1 this; rw [hS2v] at this; omega
            have hdiv_le : (b3.val : Rat) / (S1.val : Rat) ≤ 5 :=
              (rat_div_le_iff hS1pos).2 (by exact_mod_cast hb_le5)
            have := Rat.mul_le_mul_of_nonneg_right hdiv_le (Rat.le_of_lt hpk_pos)
            grind
          · simp only [hle, ↓reduceIte]
            refine ⟨_, rfl, ?_⟩
            have hb_gt5 : 5 * S1.val < b3.val := by
              have := hcmp.2.2.1 (by omega); rw [hS2v] at this; omega
            have hdiv_gt5 : (5 : Rat) < (b3.val : Rat) / (S1.val : Rat) :=
              (Rat.lt_div_iff hS1pos).2 (by exact_mod_cast hb_gt5)
            have hdiv_lt10 : (b3.val : Rat) / (S1.val : Rat) < 10 :=
              (Rat.div_lt_iff hS1pos).2 (by exact_mod_cast hb3lt)
            rw [digitsValue_finish, revDigitsNat_cons, revDigitsNat_nil, List.length_cons, List.length_nil,
              show 49 - 48 = 1 by decide, Nat.mul_zero, Nat.zero_add, show ((1 : Nat) : Rat) = 1 from rfl,
              Rat.one_mul, show k + 1 + 1 - ((0 + 1 : Nat) : Int) = k + 1 by omega,
              hk1_eq, pow10Q_succ, hu_eq_b3]
            have h1 := Rat.mul_lt_mul_of_pos_right hdiv_gt5 hpk_pos
            have h2 := Rat.mul_lt_mul_of_pos_right hdiv_lt10 hpk_pos
            rw [abs_of_nonneg (by grind)]; grind
      · simp only [hfz, decide_false, Bool.false_eq_true, ↓reduceIte]
        have hinv : (revDigitsNat [] : Rat) * pow10Q (k + 1 - ([] : List Nat).length) +
            (b3.val : Rat) / (S1.val : Rat) * pow10Q (k - ([] : List Nat).length) = u.toRat := by
          rw [revDigitsNat_nil, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, Rat.zero_add,
            List.length_nil, show k - ((0 : Nat) : Int) = k by omega, ← hu_eq_b3]
        obtain ⟨r, hr, herr⟩ := fixedDigits_mode3_correct S1 ndigits ilim k u.toRat
          hS1n hS1lo hS1hi hilim_eq 1300 1 b3 []
          (by decide) (by omega) (by omega) rfl hb3n hb3lt (by simp) hinv
        rw [hr]
        exact ⟨_, rfl, herr⟩
    exact hfzv p4.1 S1 p4.2.2.1 p4.2.2.2 hb3n hS1n hS1nz hS1lo hS1hi hb3lt hrat_b3 hilim_eq hk_bnds

private theorem dtoa_mode3_dispatch {u : F64}
    {b0 : Bigint} {be : Int} {bbits : Nat} {i1 : Int} {denorm : Bool}
    {k0 k1 ndigits : Int} {kc : Bool}
    (huf : u.isFinite = true) (hus : u.sign = false) (hnz : u.isZero = false)
    (hd2b : d2b u = (b0, be, bbits))
    (hb0_n : Normal b0) (hb0_nz : b0.val ≠ 0)
    (hbe_lo : -1074 ≤ be) (hbe_hi : be ≤ 1023)
    (hb_val : (b0.val : Rat) * pw be = u.toRat)
    (hi1_eq : i1 = (bbits : Int) + be - 1)
    (hk_lo : -324 ≤ k0) (hk_hi : k0 ≤ 308)
    (hu_lo : pow10Q k0 * (1 / 4) ≤ u.toRat) (hu_hi : u.toRat < pow10Q (k0 + 1))
    (hkc_f : kc = false → -1 ≤ k0 ∧ k0 ≤ 22 ∧ pow10Q k0 ≤ u.toRat)
    (hk_eq : k0 = k1 → u.toRat < pow10Q (k0 + 1) * (1 - mkRat 1 (10 ^ 9)))
    (hk_m1 : k0 = k1 - 1 → kc = false ∧ -1 ≤ k0 ∧ k0 ≤ 21 ∧ u.toRat ≤ pow10Q (k0 + 1) * (1 - pw (-53)))
    (hk_cases : k0 = k1 ∨ k0 = k1 - 1)
    (hk_be_nn : 0 ≤ be → 0 ≤ k0)
    (hnd_lo : -308 ≤ ndigits) (hnd_hi : ndigits ≤ 323)
    (hm3 : mode3Limits ndigits k0 = (ndigits + k0 + 1, ndigits + k0, ndigits)) :
    let j : Int := (bbits : Int) - i1 - 1
    let (b2a, s2a) : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
    let (b2, s2, b5, s5) : Int × Int × Nat × Nat :=
      if 0 ≤ k0 then (b2a, s2a + k0, 0, k0.toNat) else (b2a - k0, s2a, (-k0).toNat, 0)
    let (ilim, ilim1, ndigits') : Int × Int × Int := mode3Limits ndigits k0
    let finish (r : List Nat × Int) : Option DtoaOut :=
      some { digits := r.1.reverse, decpt := r.2 + 1, sign := false }
    let bigPath : Option DtoaOut :=
      if 0 ≤ be && k0 ≤ Int_max then
        let ds' := tens k0.toNat
        if ndigits' < 0 && ilim ≤ 0 then
          if ilim < 0 || F64.le u (F64.mul (F64.ofInt 5) ds') then
            finish ([], -1 - ndigits')
          else finish ([49], k0 + 1)
        else finish (smallIntDigits ds' ilim 40 1 u [] k0)
      else
        match dtoaBig u 3 b0 be bbits denorm kc b2 s2 b5 s5 k0 ilim ilim1 ndigits' with
        | none => none
        | some r => finish r
    ∃ out,
      (if 0 ≤ ilim && ilim ≤ Quick_max then
        match dtoaQuick u k0 ilim ilim1 ndigits' kc with
        | some r => finish r
        | none => bigPath
      else bigPath) = some out ∧
      Rat.abs (digitsValue out - u.toRat) ≤ pow10Q (-ndigits) / 2 := by
  rw [hm3]
  dsimp only
  have hbig := dtoa_mode3_big_ok (denorm := denorm) (kc := kc) (ilim0 := ndigits + k0 + 1) (ilim1 := ndigits + k0)
    huf hus hnz hd2b hb0_n hb0_nz hbe_lo hbe_hi hb_val hi1_eq hk_lo hk_hi hu_lo hu_hi
    (fun h => (hkc_f h).2.2) hk_be_nn hnd_lo hnd_hi rfl rfl
  by_cases hq : (0 ≤ ndigits + k0 + 1 && ndigits + k0 + 1 ≤ Quick_max) = true
  · simp only [hq, ↓reduceIte]
    have hq' : 0 ≤ ndigits + k0 + 1 ∧ ndigits + k0 + 1 ≤ 14 := by
      unfold Quick_max at hq; simp only [Bool.and_eq_true, decide_eq_true_eq] at hq; exact hq
    cases hqr : dtoaQuick u k0 (ndigits + k0 + 1) (ndigits + k0) ndigits kc with
    | none => exact hbig
    | some r =>
      refine ⟨_, rfl, ?_⟩
      exact dtoaQuick_mode3_correct huf hus hnz hk_lo hk_hi hu_lo hu_hi hkc_f hk_eq hk_m1 hk_cases
        rfl rfl hq'.1 hq'.2 hqr
  · simp only [hq, Bool.false_eq_true, ↓reduceIte]
    exact hbig

theorem dtoaFixedCorrect_proven : DtoaFixedCorrect := by
  intro x ndigits hx hs hnd_lo hnd_hi
  rw [halfUlp10_eq ndigits]
  by_cases hz : x.isZero = true
  · unfold _Py_dg_dtoa
    have hsign : (word0 x &&& Sign_bit != 0) = false := by rw [sign_word x, hs]
    have hnot_inf : ((word0 x &&& Exp_mask) == Exp_mask) = false := by
      rw [exp_word hs, beq_eq_false_iff_ne, ne_eq]
      intro hc
      have hbe : x.bexp = 2047 := by
        have h1 : (x.bexp * 2 ^ 20) / 2 ^ 20 = Exp_mask / 2 ^ 20 := congrArg (· / 2 ^ 20) hc
        rw [Nat.mul_div_cancel _ (by decide : 0 < 2 ^ 20), show Exp_mask / 2 ^ 20 = 2047 by decide] at h1
        exact h1
      exact (isFinite_eq x).1 hx hbe
    simp only [hsign, hnot_inf, hz, Bool.false_eq_true, ↓reduceIte]
    refine ⟨_, rfl, ?_⟩
    rw [toRat_of_isZero hz, digitsValue_eq_mul_pow10Q]
    simp only [List.foldl_cons, List.foldl_nil, show 48 - 48 = 0 by decide,
      Nat.mul_zero, Nat.zero_add, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul,
      Rat.sub_self, abs_of_nonneg (a := 0) (by decide)]
    exact rat_div_nonneg (Rat.le_of_lt (pow10Q_pos _)) (by decide)
  · have hnz : x.isZero = false := Bool.eq_false_iff.2 hz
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
        s = false → y = x →
        (∃ out, fn false x = some out ∧ Rat.abs (digitsValue out - x.toRat) ≤ pow10Q (-ndigits) / 2) →
        ∃ out, fn s y = some out ∧ Rat.abs (digitsValue out - x.toRat) ≤ pow10Q (-ndigits) / 2 := by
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
        let (ilim, ilim1, ndigits') : Int × Int × Int := mode3Limits ndigits k
        let finish (r : List Nat × Int) : Option DtoaOut :=
          some { digits := r.1.reverse, decpt := r.2 + 1, sign := s' }
        let bigPath : Option DtoaOut :=
          if 0 ≤ be && k ≤ Int_max then
            let ds' := tens k.toNat
            if ndigits' < 0 && ilim ≤ 0 then
              if ilim < 0 || F64.le u' (F64.mul (F64.ofInt 5) ds') then
                finish ([], -1 - ndigits')
              else finish ([49], k + 1)
            else finish (smallIntDigits ds' ilim 40 1 u' [] k)
          else
            match dtoaBig u' 3 b be bbits denorm k_check b2 s2 b5 s5 k ilim ilim1 ndigits' with
            | none => none
            | some r => finish r
        if 0 ≤ ilim && ilim ≤ Quick_max then
          match dtoaQuick u' k ilim ilim1 ndigits' k_check with
          | some r => finish r
          | none => bigPath
        else bigPath)
      (word0 x &&& Sign_bit != 0) (if word0 x &&& Sign_bit != 0 then setWord0 x (word0 x - Sign_bit) else x)
      hsign (by rw [hstep1 _ _ _ hsign]) ?_
    rw [hstep1 _ _ _ hnot_inf, hstep1 _ _ _ hnz]
    have hd2b_n := d2b_normal hx hs hnz
    have hd2b_s := d2bSpec_proven x hx hs hnz
    have hk_spec := dtoa_k_spec hx hs hnz
    dsimp only at hd2b_n hd2b_s
    clear hsign hnot_inf hstep1 hwrap
    generalize hd2b : d2b x = b_res at hd2b_n hd2b_s hk_spec ⊢
    obtain ⟨b0, be, bbits⟩ := b_res
    dsimp only at hd2b_n hd2b_s
    obtain ⟨hb0_n, hb0_nz, hbe_lo, hbe_hi, _, _⟩ := hd2b_n
    obtain ⟨hb_val, _, _, _⟩ := hd2b_s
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
    obtain ⟨hk_lo, hk_hi, _, hu_hi, hu_lo, hkc_f, hk_eq, hk_m1, hk_be_nn⟩ := hk_spec
    have hk_cases : k_res.1 = k1 ∨ k_res.1 = k1 - 1 := by
      dsimp only [k_res]; split
      · split
        · exact Or.inr rfl
        · exact Or.inl rfl
      · exact Or.inl rfl
    have hd2_eq := dtoa_d2_i1_spec hx hs hnz
    dsimp only at hd2_eq; rw [hd2b] at hd2_eq
    have hi1_eq : d_res.2.1 = (bbits : Int) + be - 1 := hd2_eq.2.2.2.2.2.2.1
    have hm3 := (mode3NoWrap_proven ndigits k_res.1 (by omega) (by omega) (by omega) (by omega)).1
    have hclamp : clampNdigits ndigits = ndigits := by
      unfold clampNdigits precisionMax
      rw [ite_eq_right (by omega), ite_eq_right (by omega)]
    rw [hclamp] at hm3
    exact dtoa_mode3_dispatch (denorm := d_res.2.2) (k1 := k1) hx hs hnz hd2b hb0_n hb0_nz
      hbe_lo hbe_hi hb_val hi1_eq hk_lo hk_hi hu_lo hu_hi hkc_f hk_eq hk_m1 hk_cases
      hk_be_nn hnd_lo hnd_hi hm3

end PyLean.Binary64
