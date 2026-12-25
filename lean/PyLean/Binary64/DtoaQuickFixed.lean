import PyLean.Binary64.DtoaDigits

/-!
Floating-point quick-path accuracy proof for `_Py_dg_dtoa` mode 3:
`halfUlp10_eq`, `sub_ofInt_exact`, `mul10_err_le`, `eps1_bounds`,
`quickDigits_mode3_correct`, and `dtoaQuick_mode3_correct`.
-/

namespace PyLean.Binary64

open F64 Bigint

private theorem gt_of_finite {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true) :
    F64.gt x y = decide (y.toRat < x.toRat) :=
  lt_of_finite hy hx

private theorem rat_sub_mul' (a b c : Rat) : (a - b) * c = a * c - b * c := by
  rw [Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul, ← Rat.sub_eq_add_neg]

private theorem abs_le_bnds {x e : Rat} (h : Rat.abs x ≤ e) : -e ≤ x ∧ x ≤ e := by
  rw [abs_eq_ite] at h; split at h <;> exact ⟨by grind, by grind⟩

private theorem rat_lt_of_le_of_lt' {a b c : Rat} (h1 : a ≤ b) (h2 : b < c) : a < c := by grind

private theorem ofRat_err_abs_le {q b e : Rat}
    (hb : Rat.abs q ≤ b) (hb_hi : b ≤ pw 9)
    (he_rel : pw (-53) * b ≤ e) (he_min : pw (-53) ≤ e) :
    (ofRat q).isFinite = true ∧ Rat.abs ((ofRat q).toRat - q) ≤ e := by
  by_cases hn : pw (-1022) ≤ Rat.abs q
  · have hlim : Rat.abs q < overflowLimit :=
      rat_lt_of_le_of_lt' (Rat.le_trans hb hb_hi) (pw_le_overflowLimit (e := 9) (by decide))
    obtain ⟨hf, herr⟩ := ofRat_err_rel hn hlim
    exact ⟨hf, Rat.le_trans herr (Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hb (Rat.le_of_lt (pw_pos (-53)))) he_rel)⟩
  · obtain ⟨hf, herr⟩ := ofRat_err_subnormal_abs (Rat.not_le.1 hn)
    exact ⟨hf, Rat.le_trans herr (Rat.le_trans (pw_le (by decide : (-1075 : Int) ≤ -53)) he_min)⟩

private theorem ofRat_err_rel_pos {q : Rat}
    (hlo : pw (-52) ≤ q) (hhi : q ≤ pw 9) :
    (ofRat q).isFinite = true ∧ Rat.abs ((ofRat q).toRat - q) ≤ pw (-53) * q := by
  have hq_nn : 0 ≤ q := Rat.le_trans (Rat.le_of_lt (pw_pos (-52))) hlo
  have hn : pw (-1022) ≤ Rat.abs q := by
    rw [abs_of_nonneg hq_nn]
    exact Rat.le_trans (pw_le (by decide : (-1022 : Int) ≤ -52)) hlo
  have hlim : Rat.abs q < overflowLimit := by
    rw [abs_of_nonneg hq_nn]
    exact rat_lt_of_le_of_lt' hhi (pw_le_overflowLimit (e := 9) (by decide))
  obtain ⟨hf, herr⟩ := ofRat_err_rel hn hlim
  rw [abs_of_nonneg hq_nn] at herr
  exact ⟨hf, herr⟩

/-! ## 1. Uniform half-ulp helper and exact float steps -/

theorem halfUlp10_eq (ndigits : Int) :
    (if 0 ≤ ndigits then mkRat 1 (2 * 10 ^ ndigits.toNat) else mkRat (10 ^ (-ndigits).toNat) 2) =
      pow10Q (-ndigits) / 2 := by
  by_cases h : 0 ≤ ndigits
  · simp only [h, ↓reduceIte]
    have hc : -(ndigits.toNat : Int) = -ndigits := by omega
    have hp : pow10Q (-(ndigits.toNat : Int)) = (((10 ^ ndigits.toNat : Nat) : Rat))⁻¹ :=
      pow10Q_neg_natCast ndigits.toNat
    rw [hc] at hp
    rw [hp, Rat.mkRat_eq_div, Rat.div_def, Rat.div_def, show ((1 : Int) : Rat) = 1 from rfl,
      Rat.one_mul, Rat.natCast_mul, show ((2 : Nat) : Rat) = 2 from rfl]
    have h10ne : ((10 ^ ndigits.toNat : Nat) : Rat) ≠ 0 :=
      Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
    have hinv : ((2 : Rat) * ((10 ^ ndigits.toNat : Nat) : Rat))⁻¹ =
        ((10 ^ ndigits.toNat : Nat) : Rat)⁻¹ * (2 : Rat)⁻¹ :=
      Rat.inv_eq_of_mul_eq_one (by
        have h2 : (2 : Rat) * (2 : Rat)⁻¹ = 1 := Rat.mul_inv_cancel 2 (by decide)
        have h10 : ((10 ^ ndigits.toNat : Nat) : Rat) * ((10 ^ ndigits.toNat : Nat) : Rat)⁻¹ = 1 :=
          Rat.mul_inv_cancel _ h10ne
        grind)
    exact hinv
  · simp only [h, ↓reduceIte]
    have hc : ((-ndigits).toNat : Int) = -ndigits := by omega
    have hp : pow10Q ((-ndigits).toNat : Int) = ((10 ^ (-ndigits).toNat : Nat) : Rat) :=
      pow10Q_natCast (-ndigits).toNat
    rw [hc] at hp
    rw [hp, Rat.mkRat_eq_div]; simp

private theorem le_one_sub_pw53_of_lt1' {u : F64}
    (hf : u.isFinite = true) (hlo : 0 ≤ u.toRat) (hhi : u.toRat < 1) :
    u.toRat ≤ 1 - pw (-53) := by
  by_cases hz : u.toRat = 0
  · rw [hz]
    have : pw (-53) ≤ 1 := by decide +kernel
    grind
  · have hs : u.sign = false := by
      cases hc : u.sign
      · rfl
      · exfalso
        rw [toRat_of_finite hf, hc, ite_eq_left rfl] at hlo hz
        have hnn : 0 ≤ (u.mant : Rat) * pw u.lsbExp :=
          Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
        grind
    by_cases hle12 : u.toRat ≤ pw (-1)
    · have : pw (-1) ≤ 1 - pw (-53) := by decide +kernel
      grind
    · have h12 : pw (-1) < u.toRat := by grind
      have hu_lsb : -53 ≤ u.lsbExp := by
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at h12
        have hm_lt : (u.mant : Rat) < pw 53 := by
          rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
          exact Rat.natCast_lt_natCast.2 (mant_lt _)
        have : pw (-1) < pw (53 + u.lsbExp) := by
          rw [pw_add]
          exact rat_lt_of_lt_of_le h12 (Rat.le_of_lt (Rat.mul_lt_mul_of_pos_right hm_lt (pw_pos _)))
        refine Classical.byContradiction fun h => ?_
        have := pw_le (a := 53 + u.lsbExp) (b := -1) (by omega); grind
      obtain ⟨M, hM⟩ := grid_multiple (M := u.mant) hu_lsb
      have h1eq : (1 : Rat) = ((2 ^ 53 : Nat) : Rat) * pw (-53) := by
        rw [← pw_natCast, ← pw_add]; exact pw_zero.symm
      have hu_eq : u.toRat = (M : Rat) * pw (-53) := by
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hM]
      have hMlt : M < 2 ^ 53 := by
        rw [hu_eq, h1eq] at hhi
        exact Rat.natCast_lt_natCast.1 (rat_lt_of_mul_lt_mul_right' hhi (pw_pos _))
      have hMle : (M : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := by exact_mod_cast (by omega : M ≤ 2 ^ 53 - 1)
      have h2 : ((2 ^ 53 - 1 : Nat) : Rat) * pw (-53) = 1 - pw (-53) := by
        have : ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 53 : Nat) : Rat) := by
          exact_mod_cast (by decide : 2 ^ 53 - 1 + 1 = 2 ^ 53)
        grind
      have := Rat.mul_le_mul_of_nonneg_right hMle (Rat.le_of_lt (pw_pos (-53)))
      grind

private theorem ofRat_mul10_lt10' {q : Rat} (hlo : 0 ≤ q) (hhi : q ≤ 10 * (1 - pw (-53))) :
    (ofRat q).isFinite = true ∧ 0 ≤ (ofRat q).toRat ∧ (ofRat q).toRat < 10 := by
  have hlim : Rat.abs q < overflowLimit := by
    rw [abs_of_nonneg hlo]
    have hp4 := pw_le_overflowLimit (e := 4) (by decide)
    have h10p : (10 : Rat) ≤ pw 4 := by decide +kernel
    have := pw_pos (-53); grind
  have hfin : (ofRat q).isFinite = true := (ofRat_isFinite q).2 hlim
  have hge0 : 0 ≤ (ofRat q).toRat :=
    ofRat_ge_of_rep' ⟨0, 0, by decide, by decide, Or.inl (by simp)⟩ hlo hfin
  have h9_rep : Rep binary64 (10 - pw (-49)) := by
    refine ⟨10 * 2 ^ 49 - 1, -49, by decide, by decide, Or.inl ?_⟩
    have hsub : ((10 * 2 ^ 49 - 1 : Nat) : Rat) = ((10 * 2 ^ 49 : Nat) : Rat) - 1 := by
      have : ((10 * 2 ^ 49 - 1 : Nat) : Rat) + 1 = ((10 * 2 ^ 49 : Nat) : Rat) := by
        exact_mod_cast (by decide : 10 * 2 ^ 49 - 1 + 1 = 10 * 2 ^ 49)
      grind
    rw [hsub, Rat.natCast_mul, ← pw_natCast 49]
    have : pw 49 * pw (-49) = 1 := by rw [← pw_add]; exact pw_zero
    grind
  have hq_lt_mid : q < 10 - pw (-50) := by
    have : pw (-50) < 10 * pw (-53) := by decide +kernel
    grind
  have hlt10 : (ofRat q).toRat < 10 := by
    refine Classical.byContradiction fun hc => ?_
    have hge10 : 10 ≤ (ofRat q).toRat := by grind
    have hnear := ofRat_nearest_rep q hfin h9_rep
    have ha1 : Rat.abs (q - (ofRat q).toRat) = (ofRat q).toRat - q := by
      rw [abs_of_nonpos (by grind)]; grind
    have ha2 : Rat.abs (q - (10 - pw (-49))) ≤ 10 - pw (-50) - (10 - pw (-49)) ∨
        Rat.abs (q - (10 - pw (-49))) = (10 - pw (-49)) - q := by
      rw [abs_eq_ite]; split
      · right; grind
      · left; grind
    have h2 : pw (-49) = 2 * pw (-50) := by rw [show (-49 : Int) = (-50) + 1 by omega, pw_succ]
    rcases ha2 with hl | hr
    · rw [ha1] at hnear; grind
    · rw [ha1, hr] at hnear; grind
  exact ⟨hfin, hge0, hlt10⟩

theorem truncInt_bounds_0_9' {u : F64}
    (hf : u.isFinite = true) (hlo : 0 ≤ u.toRat) (hhi : u.toRat < 10) :
    0 ≤ u.truncInt ∧ u.truncInt ≤ 9 ∧
      (u.truncInt : Rat) ≤ u.toRat ∧ u.toRat < (u.truncInt : Rat) + 1 := by
  have htr : u.truncInt = u.floorInt := truncInt_eq_floor_of_nonneg hf hlo
  rw [htr]
  have hfl : (u.floorInt : Rat) ≤ u.toRat ∧ u.toRat < (u.floorInt : Rat) + 1 :=
    ⟨Rat.floor_le u.toRat, rat_lt_floor_add_one u.toRat⟩
  have h0 : (0 : Int) ≤ u.floorInt := by
    refine Classical.byContradiction fun hc => ?_
    have : (u.floorInt : Rat) + 1 ≤ 0 := by exact_mod_cast (by omega : u.floorInt + 1 ≤ 0)
    grind
  have h9 : u.floorInt ≤ 9 := by
    refine Classical.byContradiction fun hc => ?_
    have : ((10 : Int) : Rat) ≤ (u.floorInt : Rat) := Rat.intCast_le_intCast.2 (by omega)
    rw [show ((10 : Int) : Rat) = 10 by decide +kernel] at this
    grind
  exact ⟨h0, h9, hfl.1, hfl.2⟩

theorem sub_ofInt_exact {u : F64} {L : Int}
    (hf : u.isFinite = true) (hL0 : 0 ≤ L) (hL9 : L ≤ 9)
    (hlo : (L : Rat) ≤ u.toRat) (hhi : u.toRat < (L : Rat) + 1) :
    (F64.sub u (F64.ofInt L)).isFinite = true ∧
      0 ≤ (F64.sub u (F64.ofInt L)).toRat ∧
      (F64.sub u (F64.ofInt L)).toRat < 1 ∧
      (F64.sub u (F64.ofInt L)).toRat = u.toRat - (L : Rat) := by
  obtain ⟨hLf, hLr⟩ := ofInt_small (n := L) (by omega)
  unfold F64.sub
  rw [add_of_finite hf (by rw [neg_isFinite]; exact hLf), toRat_neg, hLr]
  by_cases hz : u.toRat + -(L : Rat) = 0
  · rw [ite_eq_left hz, zero_toRat]
    exact ⟨zero_isFinite _, Rat.le_refl, by decide, by grind⟩
  · rw [ite_eq_right hz]
    have hdiff_lo : 0 ≤ u.toRat + -(L : Rat) := by grind
    have hdiff_hi : u.toRat + -(L : Rat) < 1 := by grind
    have hlim : Rat.abs (u.toRat + -(L : Rat)) < overflowLimit := by
      rw [abs_of_nonneg hdiff_lo]
      have hp4 := pw_le_overflowLimit (e := 4) (by decide)
      have h1p : (1 : Rat) ≤ pw 4 := by decide +kernel
      grind
    have hfin : (ofRat (u.toRat + -(L : Rat))).isFinite = true := (ofRat_isFinite _).2 hlim
    have hrep : Rep binary64 (u.toRat + -(L : Rat)) := by
      by_cases hL0' : L = 0
      · subst hL0'; simp only [Rat.intCast_zero, Rat.neg_zero, Rat.add_zero]
        exact toRat_rep hf
      · have hs : u.sign = false := by
          cases hc : u.sign
          · rfl
          · exfalso
            rw [toRat_of_finite hf, hc, ite_eq_left rfl] at hlo
            have h1 : (1 : Rat) ≤ (L : Rat) := by
              have := Rat.intCast_le_intCast.2 (show (1 : Int) ≤ L by omega)
              rwa [show ((1 : Int) : Rat) = 1 from rfl] at this
            have hnn : 0 ≤ (u.mant : Rat) * pw u.lsbExp :=
              Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
            grind
        have hlsb : -52 ≤ u.lsbExp := by
          have h1 : (1 : Rat) ≤ u.toRat := by
            have : (1 : Rat) ≤ (L : Rat) := by
              have := Rat.intCast_le_intCast.2 (show (1 : Int) ≤ L by omega)
              rwa [show ((1 : Int) : Rat) = 1 from rfl] at this
            grind
          rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at h1
          have hm_lt : (u.mant : Rat) < pw 53 := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
            exact Rat.natCast_lt_natCast.2 (mant_lt _)
          refine Classical.byContradiction fun hc => ?_
          have h1' := Rat.mul_lt_mul_of_pos_right hm_lt (pw_pos u.lsbExp)
          have h2' : pw 53 * pw u.lsbExp ≤ pw 0 := by
            rw [← pw_add]; exact pw_le (by omega)
          rw [pw_zero] at h2'; grind
        obtain ⟨M, hM⟩ := grid_multiple (M := u.mant) hlsb
        have hu_eq : u.toRat = (M : Rat) * pw (-52) := by
          rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hM]
        have hLeq : (L : Rat) = ((L.toNat * 2 ^ 52 : Nat) : Rat) * pw (-52) := by
          rw [Rat.natCast_mul, ← pw_natCast 52, Rat.mul_assoc, ← pw_add,
            show ((52 : Nat) : Int) + -52 = 0 by omega, pw_zero, Rat.mul_one,
            ← Rat.intCast_natCast, show (L.toNat : Int) = L by omega]
        have hsub_ge : L.toNat * 2 ^ 52 ≤ M := by
          rw [hu_eq, hLeq] at hlo
          exact Rat.natCast_le_natCast.1 (rat_le_of_mul_le_mul_right' hlo (pw_pos _))
        have hsub_lt : M - L.toNat * 2 ^ 52 < 2 ^ 52 := by
          have hhi' : (M : Rat) * pw (-52) < ((L.toNat * 2 ^ 52 + 2 ^ 52 : Nat) : Rat) * pw (-52) := by
            rw [Rat.natCast_add, ← pw_natCast 52, Rat.add_mul, ← pw_add]
            simpa [hu_eq, hLeq] using hhi
          have hlt' : M < L.toNat * 2 ^ 52 + 2 ^ 52 :=
            Rat.natCast_lt_natCast.1 (rat_lt_of_mul_lt_mul_right' hhi' (pw_pos _))
          omega
        refine ⟨M - L.toNat * 2 ^ 52, -52, Nat.lt_trans hsub_lt (by decide : 2 ^ 52 < 2 ^ 53),
          by decide, Or.inl ?_⟩
        have : ((M - L.toNat * 2 ^ 52 : Nat) : Rat) = (M : Rat) - ((L.toNat * 2 ^ 52 : Nat) : Rat) := by
          have : ((M - L.toNat * 2 ^ 52 : Nat) : Rat) + ((L.toNat * 2 ^ 52 : Nat) : Rat) = (M : Rat) := by
            exact_mod_cast Nat.sub_add_cancel hsub_ge
          grind
        rw [this, hu_eq, hLeq]; grind
    have hex : (ofRat (u.toRat + -(L : Rat))).toRat = u.toRat + -(L : Rat) := ofRat_exact hrep hlim
    exact ⟨hfin, by grind, by grind, by grind⟩

theorem mul10_err_le {u1 : F64}
    (hf : u1.isFinite = true) (hlo : 0 ≤ u1.toRat) (hhi : u1.toRat < 1) :
    (F64.mul u1 (F64.ofInt 10)).isFinite = true ∧
      0 ≤ (F64.mul u1 (F64.ofInt 10)).toRat ∧
      (F64.mul u1 (F64.ofInt 10)).toRat < 10 ∧
      Rat.abs ((F64.mul u1 (F64.ofInt 10)).toRat - 10 * u1.toRat) ≤ 5 * pw (-52) := by
  obtain ⟨h10f, h10r⟩ := ofInt_small (n := 10) (by decide)
  rw [mul_of_finite hf h10f, h10r, show ((10 : Int) : Rat) = 10 by decide +kernel]
  have hle1 : u1.toRat ≤ 1 - pw (-53) := le_one_sub_pw53_of_lt1' hf hlo hhi
  by_cases hz : u1.toRat * 10 = 0
  · rw [ite_eq_left hz, zero_toRat]
    refine ⟨zero_isFinite _, Rat.le_refl, by decide, ?_⟩
    have : 10 * u1.toRat = 0 := by grind
    rw [this, Rat.sub_self, abs_of_nonneg (a := 0) (by decide)]
    exact Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos _))
  · rw [ite_eq_right hz]
    have hmul_hi : u1.toRat * 10 ≤ 10 * (1 - pw (-53)) := by
      have := Rat.mul_le_mul_of_nonneg_right hle1 (by decide : (0 : Rat) ≤ 10); grind
    obtain ⟨mf, mlo, mlt⟩ := ofRat_mul10_lt10' (Rat.mul_nonneg hlo (by decide)) hmul_hi
    have herr : Rat.abs ((ofRat (u1.toRat * 10)).toRat - u1.toRat * 10) ≤ 5 * pw (-52) := by
      have h5 : pw (-53) * 10 = 5 * pw (-52) := by
        rw [show (-52 : Int) = (-53) + 1 by omega, pw_succ]; grind
      have hb_hi : Rat.abs (u1.toRat * 10) ≤ 10 := by
        rw [abs_of_nonneg (Rat.mul_nonneg hlo (by decide))]; grind
      have h10_le : (10 : Rat) ≤ pw 9 := by decide +kernel
      have hmin : pw (-53) ≤ 5 * pw (-52) := by
        rw [show (-52 : Int) = (-53) + 1 by omega, pw_succ]; have := pw_pos (-53); grind
      exact (ofRat_err_abs_le hb_hi h10_le (by rw [h5]; exact Rat.le_refl) hmin).2
    exact ⟨mf, mlo, mlt, by simpa [Rat.mul_comm] using herr⟩

/-! ## 2. Exact `eps1` bounds for `dtoaQuick` -/

private theorem setWord0_sub_52_exp {e0 : F64}
    (hs : e0.sign = false) (hlo : 1025 ≤ e0.bexp) (hhi : e0.bexp ≤ 1029) :
    let e1 := setWord0 e0 (word0 e0 + 2 ^ 32 - (P - 1) * Exp_msk1)
    e1.isFinite = true ∧ e1.sign = false ∧ e1.toRat = e0.toRat * pw (-52) := by
  dsimp only
  obtain ⟨hw0, hw1, hfh⟩ := word_parts e0
  simp only [hs, Bool.false_eq_true, ↓reduceIte, Nat.zero_add] at hw0
  have h52 : (P - 1) * Exp_msk1 = 52 * 2 ^ 20 := by decide
  have hw_eq : (word0 e0 + 2 ^ 32 - (P - 1) * Exp_msk1) % 2 ^ 32 =
      (e0.bexp - 52) * 2 ^ 20 + e0.frac / 2 ^ 32 := by
    rw [hw0, h52]
    have hsub : e0.bexp * 2 ^ 20 + e0.frac / 2 ^ 32 + 2 ^ 32 - 52 * 2 ^ 20 =
        (e0.bexp - 52) * 2 ^ 20 + e0.frac / 2 ^ 32 + 2 ^ 32 := by omega
    rw [hsub, Nat.add_mod_right]
    exact Nat.mod_eq_of_lt (by omega)
  have hbits : (setWord0 e0 (word0 e0 + 2 ^ 32 - (P - 1) * Exp_msk1)).bits =
      (e0.bexp - 52) * 2 ^ 52 + e0.frac := by
    unfold setWord0 mkWords
    rw [hw_eq, hw1]
    have hlt64 : ((e0.bexp - 52) * 2 ^ 20 + e0.frac / 2 ^ 32) * 2 ^ 32 + e0.frac % 2 ^ 32 < 2 ^ 64 := by
      have := frac_lt e0; omega
    rw [bits_ofBits_of_lt hlt64]
    have := frac_lt e0; omega
  have hbe : (setWord0 e0 (word0 e0 + 2 ^ 32 - (P - 1) * Exp_msk1)).bexp = e0.bexp - 52 := by
    unfold F64.bexp; rw [hbits, Nat.mul_comm (e0.bexp - 52) (2 ^ 52),
      Nat.mul_add_div (by decide : 0 < 2 ^ 52), Nat.div_eq_of_lt (frac_lt e0), Nat.add_zero]
    exact Nat.mod_eq_of_lt (by omega)
  have hfr : (setWord0 e0 (word0 e0 + 2 ^ 32 - (P - 1) * Exp_msk1)).frac = e0.frac := by
    unfold F64.frac; rw [hbits, Nat.mul_comm (e0.bexp - 52) (2 ^ 52), Nat.mul_add_mod]
    exact Nat.mod_eq_of_lt (frac_lt e0)
  have hsf : (setWord0 e0 (word0 e0 + 2 ^ 32 - (P - 1) * Exp_msk1)).sign = false := by
    unfold F64.sign; rw [hbits]
    have hlt63 : (e0.bexp - 52) * 2 ^ 52 + e0.frac < 2 ^ 63 := by
      have hb : (e0.bexp - 52) * 2 ^ 52 ≤ 1029 * 2 ^ 52 := Nat.mul_le_mul_right _ (by omega)
      have := frac_lt e0
      exact Nat.lt_of_lt_of_le (Nat.add_lt_add_of_le_of_lt hb this) (by decide)
    exact decide_eq_false (Nat.not_le.2 hlt63)
  have hfin : (setWord0 e0 (word0 e0 + 2 ^ 32 - (P - 1) * Exp_msk1)).isFinite = true := by
    rw [isFinite_eq, hbe]; omega
  refine ⟨hfin, hsf, ?_⟩
  rw [toRat_of_finite hfin, toRat_of_finite ((isFinite_eq e0).2 (by omega)), hsf, hs,
    ite_eq_right (by decide), ite_eq_right (by decide)]
  have hm_eq : (setWord0 e0 (word0 e0 + 2 ^ 32 - (P - 1) * Exp_msk1)).mant = e0.mant := by
    unfold F64.mant; rw [hbe, hfr]; simp [show e0.bexp - 52 ≠ 0 by omega, show e0.bexp ≠ 0 by omega]
  have hl_eq : (setWord0 e0 (word0 e0 + 2 ^ 32 - (P - 1) * Exp_msk1)).lsbExp = e0.lsbExp + (-52) := by
    unfold F64.lsbExp; rw [hbe, Nat.max_eq_left (by omega), Nat.max_eq_left (by omega)]; omega
  rw [hm_eq, hl_eq, pw_add, Rat.mul_assoc]

theorem eps1_bounds {ieps : Nat} {u2 : F64}
    (hie_lo : 2 ≤ ieps) (hie_hi : ieps ≤ 8)
    (hu2f : u2.isFinite = true) (_hu2s : u2.sign = false)
    (hu2_lo : (1 / 5 : Rat) ≤ u2.toRat) (hu2_hi : u2.toRat < 10) :
    let eps0 := F64.add (F64.mul (F64.ofInt (ieps : Int)) u2) (F64.ofInt 7)
    let eps1 := setWord0 eps0 (word0 eps0 + 2 ^ 32 - (P - 1) * Exp_msk1)
    eps1.isFinite = true ∧ eps1.sign = false ∧
      ((ieps : Rat) * u2.toRat + 699 / 100) * pw (-52) ≤ eps1.toRat ∧
      eps1.toRat ≤ 88 * pw (-52) := by
  dsimp only
  obtain ⟨hief, hier⟩ := ofInt_small (n := (ieps : Int)) (by show (ieps : Int).natAbs < 2 ^ 53; rw [Int.natAbs_natCast]; omega)
  obtain ⟨h7f, h7r⟩ := ofInt_small (n := 7) (by decide)
  rw [Rat.intCast_natCast] at hier
  rw [show ((7 : Int) : Rat) = 7 by decide +kernel] at h7r
  have hprod_lo : (2 / 5 : Rat) ≤ (ieps : Rat) * u2.toRat := by
    have h1 := Rat.mul_le_mul_of_nonneg_right (show (2 : Rat) ≤ (ieps : Rat) by exact_mod_cast hie_lo)
      (by grind : 0 ≤ u2.toRat)
    have h2 := Rat.mul_le_mul_of_nonneg_left hu2_lo (by decide : (0 : Rat) ≤ 2)
    grind
  have hprod_hi : (ieps : Rat) * u2.toRat < 80 := by
    have h1 := Rat.mul_le_mul_of_nonneg_right (show (ieps : Rat) ≤ 8 by exact_mod_cast hie_hi)
      (by grind : 0 ≤ u2.toRat)
    grind
  have hlim_p : Rat.abs ((ieps : Rat) * u2.toRat) < overflowLimit := by
    rw [abs_of_nonneg (by grind)]
    have hp7 := pw_le_overflowLimit (e := 7) (by decide)
    have h80 : (80 : Rat) ≤ pw 7 := by decide +kernel
    grind
  have hpm_eq : F64.mul (F64.ofInt (ieps : Int)) u2 = ofRat ((ieps : Rat) * u2.toRat) := by
    rw [mul_of_finite hief hu2f, hier, ite_eq_right (by grind)]
  have hpm_fin : (F64.mul (F64.ofInt (ieps : Int)) u2).isFinite = true := by
    rw [hpm_eq]; exact (ofRat_isFinite _).2 hlim_p
  have hpm_err : Rat.abs ((F64.mul (F64.ofInt (ieps : Int)) u2).toRat - (ieps : Rat) * u2.toRat) ≤
      40 * pw (-52) := by
    rw [hpm_eq]
    have hlo52 : pw (-52) ≤ (ieps : Rat) * u2.toRat :=
      Rat.le_trans (by decide +kernel : pw (-52) ≤ 2 / 5) hprod_lo
    have hhi9 : (ieps : Rat) * u2.toRat ≤ pw 9 :=
      Rat.le_trans (Rat.le_of_lt hprod_hi) (by decide +kernel : (80 : Rat) ≤ pw 9)
    have h40 : pw (-53) * 80 = 40 * pw (-52) := by
      rw [show (-52 : Int) = (-53) + 1 by omega, pw_succ]; grind
    have hle80 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hprod_hi) (Rat.le_of_lt (pw_pos (-53)))
    exact Rat.le_trans (ofRat_err_rel_pos hlo52 hhi9).2 (by rw [← h40]; exact hle80)
  have hpm_lo : (1 / 4 : Rat) ≤ (F64.mul (F64.ofInt (ieps : Int)) u2).toRat := by
    have : 40 * pw (-52) < 1 / 100 := by decide +kernel
    rw [abs_eq_ite] at hpm_err; split at hpm_err <;> grind
  have hpm_hi : (F64.mul (F64.ofInt (ieps : Int)) u2).toRat < 81 := by
    have : 40 * pw (-52) < 1 := by decide +kernel
    rw [abs_eq_ite] at hpm_err; split at hpm_err <;> grind
  let eps0 := F64.add (F64.mul (F64.ofInt (ieps : Int)) u2) (F64.ofInt 7)
  have hsum_eq : eps0 = ofRat ((F64.mul (F64.ofInt (ieps : Int)) u2).toRat + 7) := by
    dsimp only [eps0]; rw [add_of_finite hpm_fin h7f, h7r, ite_eq_right (by grind)]
  have hlim_s : Rat.abs ((F64.mul (F64.ofInt (ieps : Int)) u2).toRat + 7) < overflowLimit := by
    rw [abs_of_nonneg (by grind)]
    have hp7 := pw_le_overflowLimit (e := 7) (by decide)
    have h88 : (88 : Rat) ≤ pw 7 := by decide +kernel
    grind
  have heps0_fin : eps0.isFinite = true := by rw [hsum_eq]; exact (ofRat_isFinite _).2 hlim_s
  have heps0_err : Rat.abs (eps0.toRat - ((F64.mul (F64.ofInt (ieps : Int)) u2).toRat + 7)) ≤
      44 * pw (-52) := by
    rw [hsum_eq]
    have hlo52 : pw (-52) ≤ (F64.mul (F64.ofInt (ieps : Int)) u2).toRat + 7 :=
      Rat.le_trans (by decide +kernel : pw (-52) ≤ 7) (by grind)
    have hhi9 : (F64.mul (F64.ofInt (ieps : Int)) u2).toRat + 7 ≤ pw 9 :=
      Rat.le_trans (show (F64.mul (F64.ofInt (ieps : Int)) u2).toRat + 7 ≤ 88 by grind)
        (by decide +kernel : (88 : Rat) ≤ pw 9)
    have h44 : pw (-53) * 88 = 44 * pw (-52) := by
      rw [show (-52 : Int) = (-53) + 1 by omega, pw_succ]; grind
    have hle88 := Rat.mul_le_mul_of_nonneg_left
      (show (F64.mul (F64.ofInt (ieps : Int)) u2).toRat + 7 ≤ 88 by grind) (Rat.le_of_lt (pw_pos (-53)))
    exact Rat.le_trans (ofRat_err_rel_pos hlo52 hhi9).2 (by rw [← h44]; exact hle88)
  have h84 : 84 * pw (-52) < 1 / 100 := by decide +kernel
  have heps0_lo : (ieps : Rat) * u2.toRat + 699 / 100 ≤ eps0.toRat := by
    rw [abs_eq_ite] at hpm_err heps0_err; split at hpm_err <;> split at heps0_err <;> grind
  have heps0_hi : eps0.toRat ≤ 88 := by
    rw [abs_eq_ite] at hpm_err heps0_err; split at hpm_err <;> split at heps0_err <;> grind
  have heps0_gt4 : (4 : Rat) < eps0.toRat := by grind
  have heps0_s : eps0.sign = false := by
    cases hc : eps0.sign
    · rfl
    · exfalso; rw [toRat_of_finite heps0_fin, hc, ite_eq_left rfl] at heps0_gt4
      have := Rat.mul_nonneg (Rat.natCast_nonneg (a := eps0.mant)) (Rat.le_of_lt (pw_pos eps0.lsbExp))
      grind
  have heps0_be : 1025 ≤ eps0.bexp ∧ eps0.bexp ≤ 1029 := by
    have heq : eps0.toRat = (eps0.mant : Rat) * pw eps0.lsbExp := by
      rw [toRat_of_finite heps0_fin, heps0_s, ite_eq_right (by decide)]
    have hbe0 : eps0.bexp ≠ 0 := by
      intro h0
      have hl : eps0.lsbExp = -1074 := by unfold F64.lsbExp; simp [h0]
      rw [heq, hl] at heps0_gt4
      have hm : (eps0.mant : Rat) < ((2 ^ 53 : Nat) : Rat) := Rat.natCast_lt_natCast.2 (mant_lt eps0)
      have h1 := Rat.mul_lt_mul_of_pos_right hm (pw_pos (-1074))
      have h2 := Rat.mul_le_mul_of_nonneg_left (pw_le (by decide : (-1074 : Int) ≤ -52)) (Rat.natCast_nonneg (a := 2 ^ 53))
      have h3 : ((2 ^ 53 : Nat) : Rat) * pw (-52) = 2 := by decide +kernel
      have h4 : (eps0.mant : Rat) * pw (-1074) < 4 :=
        rat_lt_of_lt_of_le (rat_lt_of_lt_of_le h1 h2) (by rw [h3]; decide)
      exact Rat.not_lt.2 (Rat.le_of_lt heps0_gt4) h4
    have hl : eps0.lsbExp = (eps0.bexp : Int) - 1075 := by
      unfold F64.lsbExp; rw [Nat.max_eq_left (by omega)]
    have hm_lo : ((2 ^ 52 : Nat) : Rat) ≤ (eps0.mant : Rat) := by
      unfold F64.mant; simp [hbe0]; exact_mod_cast (by omega : 2 ^ 52 ≤ 2 ^ 52 + eps0.frac)
    have hm_hi : (eps0.mant : Rat) < ((2 ^ 53 : Nat) : Rat) := Rat.natCast_lt_natCast.2 (mant_lt eps0)
    rw [heq, hl] at heps0_gt4 heps0_hi
    constructor
    · refine Classical.byContradiction fun hc => ?_
      have h1 := Rat.mul_lt_mul_of_pos_right hm_hi (pw_pos ((eps0.bexp : Int) - 1075))
      have h2 := Rat.mul_le_mul_of_nonneg_left (pw_le (show (eps0.bexp : Int) - 1075 ≤ -51 by omega))
        (Rat.natCast_nonneg (a := 2 ^ 53))
      have h3 : ((2 ^ 53 : Nat) : Rat) * pw (-51) = 4 := by decide +kernel
      grind
    · refine Classical.byContradiction fun hc => ?_
      have h1 := Rat.mul_le_mul_of_nonneg_right hm_lo (Rat.le_of_lt (pw_pos ((eps0.bexp : Int) - 1075)))
      have h2 := Rat.mul_le_mul_of_nonneg_left (pw_le (show -45 ≤ (eps0.bexp : Int) - 1075 by omega))
        (Rat.natCast_nonneg (a := 2 ^ 52))
      have h3 : ((2 ^ 52 : Nat) : Rat) * pw (-45) = 128 := by decide +kernel
      grind
  obtain ⟨hfin1, hs1, hr1⟩ := setWord0_sub_52_exp heps0_s heps0_be.1 heps0_be.2
  refine ⟨hfin1, hs1, ?_, ?_⟩
  · rw [hr1]; exact Rat.mul_le_mul_of_nonneg_right heps0_lo (Rat.le_of_lt (pw_pos _))
  · rw [hr1]; exact Rat.mul_le_mul_of_nonneg_right heps0_hi (Rat.le_of_lt (pw_pos _))

/-! ## 3. Signed-error invariant for `quickDigits` -/

private theorem dHalf_add_sub_err {eps2 : F64}
    (hef : eps2.isFinite = true) (hlo : 0 ≤ eps2.toRat) (hhi : eps2.toRat < 1 / 2) :
    (F64.add dHalf eps2).isFinite = true ∧
      1 / 2 + eps2.toRat - pw (-53) ≤ (F64.add dHalf eps2).toRat ∧
      (F64.sub dHalf eps2).isFinite = true ∧
      (F64.sub dHalf eps2).toRat ≤ 1 / 2 - eps2.toRat + pw (-53) := by
  have hd_f : dHalf.isFinite = true := by decide +kernel
  have hd_r : dHalf.toRat = 1 / 2 := by decide +kernel
  have ha_eq : F64.add dHalf eps2 = ofRat (1 / 2 + eps2.toRat) := by
    rw [add_of_finite hd_f hef, hd_r, ite_eq_right (by grind)]
  have ha_lim : Rat.abs (1 / 2 + eps2.toRat) < overflowLimit := by
    rw [abs_of_nonneg (by grind)]
    have hp1 := pw_le_overflowLimit (e := 1) (by decide)
    have h1 : (1 : Rat) ≤ pw 1 := by decide +kernel
    grind
  have ha_fin : (F64.add dHalf eps2).isFinite = true := by rw [ha_eq]; exact (ofRat_isFinite _).2 ha_lim
  have ha_lo : 1 / 2 + eps2.toRat - pw (-53) ≤ (F64.add dHalf eps2).toRat := by
    rw [ha_eq]
    have hlo52 : pw (-52) ≤ 1 / 2 + eps2.toRat :=
      Rat.le_trans (by decide +kernel : pw (-52) ≤ 1 / 2) (by grind)
    have hhi9 : 1 / 2 + eps2.toRat ≤ pw 9 :=
      Rat.le_trans (show 1 / 2 + eps2.toRat ≤ 1 by grind) (by decide +kernel : (1 : Rat) ≤ pw 9)
    have hle : pw (-53) * (1 / 2 + eps2.toRat) ≤ pw (-53) := by
      have := Rat.mul_le_mul_of_nonneg_left (show 1 / 2 + eps2.toRat ≤ 1 by grind) (Rat.le_of_lt (pw_pos (-53)))
      grind
    have hb := abs_le_bnds (Rat.le_trans (ofRat_err_rel_pos hlo52 hhi9).2 hle)
    grind
  have hs_lim : Rat.abs (1 / 2 + -eps2.toRat) < overflowLimit := by
    rw [abs_of_nonneg (by grind)]
    have hp0 := pw_le_overflowLimit (e := 0) (by decide)
    have h1 : (1 : Rat) = pw 0 := pw_zero.symm
    exact rat_lt_of_lt_of_le (show (1 / 2 : Rat) + -eps2.toRat < 1 by grind) (Rat.le_of_lt (h1 ▸ hp0))
  have hs_fin : (F64.sub dHalf eps2).isFinite = true := by
    unfold F64.sub; rw [add_of_finite hd_f (by rw [neg_isFinite]; exact hef), toRat_neg, hd_r]
    by_cases hz : (1 / 2 : Rat) + -eps2.toRat = 0
    · rw [ite_eq_left hz]; exact zero_isFinite _
    · rw [ite_eq_right hz]; exact (ofRat_isFinite _).2 hs_lim
  have hs_hi : (F64.sub dHalf eps2).toRat ≤ 1 / 2 - eps2.toRat + pw (-53) := by
    unfold F64.sub; rw [add_of_finite hd_f (by rw [neg_isFinite]; exact hef), toRat_neg, hd_r]
    by_cases hz : (1 / 2 : Rat) + -eps2.toRat = 0
    · rw [ite_eq_left hz, zero_toRat]
      have := pw_pos (-53); grind
    · rw [ite_eq_right hz]
      have hb_abs : Rat.abs ((1 / 2 : Rat) + -eps2.toRat) ≤ 1 := by
        rw [abs_of_nonneg (by grind)]; grind
      have h1_le9 : (1 : Rat) ≤ pw 9 := by decide +kernel
      have hb := abs_le_bnds (ofRat_err_abs_le hb_abs h1_le9
        (by rw [Rat.mul_one]; exact Rat.le_refl) Rat.le_refl).2
      grind
  exact ⟨ha_fin, ha_lo, hs_fin, hs_hi⟩

theorem quickDigits_mode3_correct (eps2 : F64) (m : Nat) (e0 q0 : Rat) (ilim0 k : Int)
    (hil : ilim0 = (m : Int) + 1) (hm : m ≤ 13)
    (hef : eps2.isFinite = true) (hlo_e : 0 ≤ eps2.toRat) (hhi_e : eps2.toRat < 1)
    (he0 : 0 ≤ e0)
    (heps : ((10 ^ m : Nat) : Rat) * (e0 + (5 / 9 : Rat) * pw (-52)) + pw (-53) < eps2.toRat) :
    ∀ (fuel : Nat) (i : Nat) (u : F64) (s : List Nat) (r : List Nat × Int),
    1 ≤ i → i ≤ m + 1 → s.length + 1 = i →
    u.isFinite = true → 0 ≤ u.toRat → u.toRat < 10 →
    (∀ d ∈ s, isDigit d = true) →
    Rat.abs (u.toRat - (((10 ^ s.length : Nat) : Rat) * q0 - (10 * revDigitsNat s : Rat))) ≤
      ((10 ^ s.length : Nat) : Rat) * e0 +
        (((10 ^ s.length - 1 : Nat) : Rat) / 9) * 5 * pw (-52) →
    quickDigits eps2 fuel ilim0 i u s k = some r →
    Rat.abs (digitsValue { digits := r.1.reverse, decpt := r.2 + 1, sign := false } -
        q0 * pow10Q k) ≤ pow10Q (k - (m : Int)) / 2
  | 0, _, _, _, _, _, _, _, _, _, _, _, _, hq => by cases hq
  | fuel + 1, i, u, s, r, hi1, him, hlen, huf, hlo, hhi, hdig, herr, hq => by
    unfold quickDigits at hq
    obtain ⟨hL0, hL9, hLlo, hLhi⟩ := truncInt_bounds_0_9' huf hlo hhi
    let L := u.truncInt
    let u1 := F64.sub u (F64.ofInt L)
    let ilim := if u1.isZero then (i : Int) else ilim0
    let s' := (48 + L.toNat) :: s
    obtain ⟨hu1f, hu1lo, hu1hi, hu1eq⟩ := sub_ofInt_exact huf hL0 hL9 hLlo hLhi
    have hs'_dig : ∀ d ∈ s', isDigit d = true := by
      intro d hd; simp only [s', List.mem_cons] at hd
      rcases hd with rfl | hd'
      · unfold isDigit; simp only [Bool.and_eq_true, decide_eq_true_eq]; omega
      · exact hdig d hd'
    have hs'_rev : revDigitsNat s' = 10 * revDigitsNat s + L.toNat := by
      rw [revDigitsNat_cons, show 48 + L.toNat - 48 = L.toNat by omega]
    have hL_cast : (L.toNat : Rat) = (L : Rat) := by
      rw [← Rat.intCast_natCast, show (L.toNat : Int) = L by omega]
    let j := s.length
    let qj : Rat := ((10 ^ j : Nat) : Rat) * q0 - (10 * revDigitsNat s : Rat)
    let ej : Rat := ((10 ^ j : Nat) : Rat) * e0 +
        (((10 ^ j - 1 : Nat) : Rat) / 9) * 5 * pw (-52)
    have hej_le : ej ≤ ((10 ^ j : Nat) : Rat) * (e0 + (5 / 9 : Rat) * pw (-52)) := by
      dsimp only [ej]
      have h1 : ((10 ^ j - 1 : Nat) : Rat) ≤ ((10 ^ j : Nat) : Rat) := by
        exact_mod_cast Nat.sub_le (10 ^ j) 1
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (show (0 : Rat) ≤ 5 / 9 * pw (-52) by
        exact Rat.mul_nonneg (by decide +kernel) (Rat.le_of_lt (pw_pos _)))
      have h3 : ((10 ^ j - 1 : Nat) : Rat) / 9 * 5 * pw (-52) =
          ((10 ^ j - 1 : Nat) : Rat) * (5 / 9 * pw (-52)) := by
        simp only [Rat.div_def]; grind
      rw [h3, Rat.mul_add]
      grind
    have hej_scale : ((10 ^ (m - j) : Nat) : Rat) * ej < eps2.toRat - pw (-53) := by
      have h1 := Rat.mul_le_mul_of_nonneg_left hej_le (Rat.natCast_nonneg (a := 10 ^ (m - j)))
      have hpow : ((10 ^ (m - j) : Nat) : Rat) * ((10 ^ j : Nat) : Rat) = ((10 ^ m : Nat) : Rat) := by
        rw [← Rat.natCast_mul, ← Nat.pow_add, show m - j + j = m by omega]
      rw [← Rat.mul_assoc, hpow] at h1
      grind
    have h10mj_ge1 : (1 : Rat) ≤ ((10 ^ (m - j) : Nat) : Rat) := by
      exact_mod_cast Nat.pow_pos (by decide : 0 < 10)
    have hej_lt_eps : ej < eps2.toRat - pw (-53) := by
      have hej_nn : 0 ≤ ej := by
        exact Rat.le_trans (abs_nonneg _) herr
      have := Rat.mul_le_mul_of_nonneg_right h10mj_ge1 hej_nn
      rw [Rat.one_mul] at this; grind
    have hval_lo_diff : q0 * pow10Q k - ((revDigitsNat s' : Nat) : Rat) * pow10Q (k + 1 - s'.length) =
        (qj - (L : Rat)) * pow10Q (k - j) := by
      rw [hs'_rev, List.length_cons,
        show k + 1 - ((s.length + 1 : Nat) : Int) = k - j by omega,
        Rat.natCast_add, Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl, hL_cast]
      have h10j : ((10 ^ j : Nat) : Rat) * pow10Q (k - j) = pow10Q k := by
        rw [← pow10Q_natCast j, ← pow10Q_add, show (j : Int) + (k - j) = k by omega]
      dsimp only [qj]
      have h10j' : ((10 ^ j : Nat) : Rat) * q0 * pow10Q (k - j) = q0 * pow10Q k := by
        rw [Rat.mul_comm ((10 ^ j : Nat) : Rat) q0, Rat.mul_assoc, h10j]
      rw [rat_sub_mul', rat_sub_mul', h10j']; grind
    have hpow_le_m : pow10Q (k - j) = ((10 ^ (m - j) : Nat) : Rat) * pow10Q (k - m) := by
      rw [← pow10Q_natCast (m - j), ← pow10Q_add]
      exact congrArg pow10Q (by omega)
    change (if ((i : Int) == ilim) = true then
        if F64.gt u1 (F64.add dHalf eps2) = true then some (bumpUp s' k)
        else if F64.lt u1 (F64.sub dHalf eps2) = true then some (stripTrailingZeros s', k)
        else none
      else quickDigits eps2 fuel ilim (i + 1) (F64.mul u1 (F64.ofInt 10)) s' k) = some r at hq
    by_cases hdone : (i : Int) = ilim
    · simp only [show ((i : Int) == ilim) = true by simp [hdone], ↓reduceIte] at hq
      have hd_f : dHalf.isFinite = true := by decide +kernel
      have hd_r : dHalf.toRat = 1 / 2 := by decide +kernel
      have heps_lt_half : eps2.toRat < 1 / 2 := by
        refine Classical.byContradiction fun hc => ?_
        have hge : 1 / 2 ≤ eps2.toRat := by grind
        by_cases hgt : F64.gt u1 (F64.add dHalf eps2) = true
        · have ha_eq : F64.add dHalf eps2 = ofRat (1 / 2 + eps2.toRat) := by
            rw [add_of_finite hd_f hef, hd_r, ite_eq_right (by grind)]
          have ha_lim : Rat.abs (1 / 2 + eps2.toRat) < overflowLimit := by
            rw [abs_of_nonneg (by grind)]
            have hp1 := pw_le_overflowLimit (e := 1) (by decide)
            have h2 : (2 : Rat) = pw 1 := pw_one.symm; grind
          have ha_fin : (F64.add dHalf eps2).isFinite = true := by rw [ha_eq]; exact (ofRat_isFinite _).2 ha_lim
          have ha_ge1 : 1 ≤ (F64.add dHalf eps2).toRat := by
            rw [ha_eq]; exact ofRat_ge_of_rep' ⟨1, 0, by decide, by decide, Or.inl (by simp)⟩
              (by grind) ((ofRat_isFinite _).2 ha_lim)
          rw [gt_of_finite hu1f ha_fin, decide_eq_true_eq] at hgt; grind
        · simp only [Bool.eq_false_iff.2 hgt, Bool.false_eq_true, ↓reduceIte] at hq
          by_cases hlt : F64.lt u1 (F64.sub dHalf eps2) = true
          · have hs_fin : (F64.sub dHalf eps2).isFinite = true := by
              unfold F64.sub; rw [add_of_finite hd_f (by rw [neg_isFinite]; exact hef), toRat_neg, hd_r]
              by_cases hz : (1 / 2 : Rat) + -eps2.toRat = 0
              · rw [ite_eq_left hz]; exact zero_isFinite _
              · rw [ite_eq_right hz]; apply (ofRat_isFinite _).2
                rw [abs_of_nonpos (by grind)]
                have hp0 := pw_le_overflowLimit (e := 0) (by decide)
                have h1 : (1 : Rat) = pw 0 := pw_zero.symm; grind
            have hs_le0 : (F64.sub dHalf eps2).toRat ≤ 0 := by
              unfold F64.sub; rw [add_of_finite hd_f (by rw [neg_isFinite]; exact hef), toRat_neg, hd_r]
              by_cases hz : (1 / 2 : Rat) + -eps2.toRat = 0
              · rw [ite_eq_left hz, zero_toRat]; exact Rat.le_refl
              · rw [ite_eq_right hz]
                exact ofRat_le_of_rep' ⟨0, 0, by decide, by decide, Or.inl (by simp)⟩ (by grind : (1 / 2 : Rat) + -eps2.toRat ≤ 0)
                  ((ofRat_isFinite _).2 (by
                    rw [abs_of_nonpos (by grind)]
                    have hp0 := pw_le_overflowLimit (e := 0) (by decide)
                    have h1 : (1 : Rat) = pw 0 := pw_zero.symm; grind))
            rw [lt_of_finite hu1f hs_fin, decide_eq_true_eq] at hlt; grind
          · simp only [Bool.eq_false_iff.2 hlt, Bool.false_eq_true, ↓reduceIte] at hq
            cases hq
      obtain ⟨ha_fin, ha_lo, hs_fin, hs_hi⟩ := dHalf_add_sub_err hef hlo_e heps_lt_half
      by_cases hgt : F64.gt u1 (F64.add dHalf eps2) = true
      · simp only [hgt, ↓reduceIte] at hq
        injection hq with hr_eq; subst hr_eq
        rw [gt_of_finite hu1f ha_fin, decide_eq_true_eq] at hgt
        have hnz1 : u1.isZero = false := by
          cases hc : u1.isZero
          · rfl
          · exfalso; rw [toRat_of_isZero hc] at hgt
            have : pw (-53) < 1 / 2 := by decide +kernel
            grind
        have hjm : j = m := by dsimp only [ilim] at hdone; simp only [hnz1, Bool.false_eq_true, ↓reduceIte] at hdone; omega
        rw [digitsValue_finish, digitsValue_bumpUp s' k (by simp [s']) hs'_dig]
        have hhi_diff : ((revDigitsNat s' + 1 : Nat) : Rat) * pow10Q (k + 1 - s'.length) - q0 * pow10Q k =
            ((L : Rat) + 1 - qj) * pow10Q (k - j) := by
          rw [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul,
            List.length_cons, show k + 1 - ((s.length + 1 : Nat) : Int) = k - j by omega]
          have : ((revDigitsNat s' : Nat) : Rat) * pow10Q (k - j) - q0 * pow10Q k =
              -(qj - (L : Rat)) * pow10Q (k - j) := by
            have := hval_lo_diff; rw [List.length_cons, show k + 1 - ((s.length + 1 : Nat) : Int) = k - j by omega] at this
            grind
          grind
        rw [hhi_diff, hjm, abs_mul, abs_of_nonneg (Rat.le_of_lt (pow10Q_pos _))]
        have hbnd : Rat.abs ((L : Rat) + 1 - qj) ≤ 1 / 2 := by
          have herr_m : Rat.abs (u.toRat - qj) ≤ ej := herr
          rw [abs_eq_ite] at herr_m ⊢; split at herr_m <;> split <;> grind
        have := Rat.mul_le_mul_of_nonneg_right hbnd (Rat.le_of_lt (pow10Q_pos (k - m)))
        simpa [Rat.div_def, Rat.mul_comm] using this
      · simp only [Bool.eq_false_iff.2 hgt, Bool.false_eq_true, ↓reduceIte] at hq
        by_cases hlt : F64.lt u1 (F64.sub dHalf eps2) = true
        · simp only [hlt, ↓reduceIte] at hq
          injection hq with hr_eq; subst hr_eq
          rw [lt_of_finite hu1f hs_fin, decide_eq_true_eq] at hlt
          rw [digitsValue_finish, digitsValue_stripTrailingZeros s' k, abs_sub_comm, hval_lo_diff,
            abs_mul, abs_of_nonneg (Rat.le_of_lt (pow10Q_pos _)), hpow_le_m, ← Rat.mul_assoc]
          have h1 : Rat.abs (qj - (L : Rat)) * ((10 ^ (m - j) : Nat) : Rat) ≤ 1 / 2 := by
            have herr_j : Rat.abs (u.toRat - qj) ≤ ej := herr
            have hlt_abs : Rat.abs (qj - (L : Rat)) ≤ 1 / 2 := by
              rw [abs_eq_ite] at herr_j ⊢; split at herr_j <;> split <;> grind
            by_cases hjm : j = m
            · subst hjm; simp; exact hlt_abs
            · have hz1 : u1.isZero = true := by
                cases hc : u1.isZero
                · exfalso; dsimp only [ilim] at hdone; simp only [hc, Bool.false_eq_true, ↓reduceIte] at hdone; omega
                · rfl
              have h01 : u1.toRat = 0 := toRat_of_isZero hz1
              have hdiff_eq : Rat.abs (qj - (L : Rat)) = Rat.abs (u.toRat - qj) := by
                rw [show qj - (L : Rat) = -(u.toRat - qj) by grind, abs_neg]
              rw [hdiff_eq]
              have hmul := Rat.mul_le_mul_of_nonneg_right herr_j (Rat.natCast_nonneg (a := 10 ^ (m - j)))
              grind
          have := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pow10Q_pos (k - m)))
          simpa [Rat.div_def, Rat.mul_comm] using this
        · simp only [Bool.eq_false_iff.2 hlt, Bool.false_eq_true, ↓reduceIte] at hq
          cases hq
    · simp only [show ((i : Int) == ilim) = false by simp [hdone], Bool.false_eq_true, ↓reduceIte] at hq
      have hne_z : u1.isZero = false := by
        cases hc : u1.isZero
        · rfl
        · exfalso; apply hdone; dsimp only [ilim]; simp [hc]
      have hilim_eq : ilim = ilim0 := by dsimp only [ilim]; simp [hne_z]
      have hilt : i < m + 1 := by dsimp only [ilim] at hdone; simp only [hne_z, Bool.false_eq_true, ↓reduceIte] at hdone; omega
      rw [hilim_eq] at hq
      obtain ⟨mf, mlo, mlt, merr⟩ := mul10_err_le hu1f hu1lo hu1hi
      have herr' : Rat.abs ((F64.mul u1 (F64.ofInt 10)).toRat -
            (((10 ^ s'.length : Nat) : Rat) * q0 - (10 * revDigitsNat s' : Rat))) ≤
          ((10 ^ s'.length : Nat) : Rat) * e0 +
            (((10 ^ s'.length - 1 : Nat) : Rat) / 9) * 5 * pw (-52) := by
        have hq_step : ((10 ^ s'.length : Nat) : Rat) * q0 - (10 * revDigitsNat s' : Rat) =
            10 * (qj - (L : Rat)) := by
          dsimp only [qj]; rw [List.length_cons, show 10 ^ (s.length + 1) = 10 ^ s.length * 10 from Nat.pow_succ 10 s.length,
            hs'_rev, Rat.natCast_mul, Rat.natCast_add, Rat.natCast_mul,
            show ((10 : Nat) : Rat) = 10 from rfl, hL_cast]
          grind
        have hdiff_s : (F64.mul u1 (F64.ofInt 10)).toRat - 10 * (qj - (L : Rat)) =
            ((F64.mul u1 (F64.ofInt 10)).toRat - 10 * u1.toRat) + 10 * (u.toRat - qj) := by grind
        have htri := abs_triangle ((F64.mul u1 (F64.ofInt 10)).toRat - 10 * u1.toRat) (10 * (u.toRat - qj))
        rw [abs_mul, abs_of_nonneg (a := (10 : Rat)) (by decide)] at htri
        have h10_sub : ((10 ^ (j + 1) - 1 : Nat) : Rat) = 10 * ((10 ^ j - 1 : Nat) : Rat) + 9 := by
          have hp : 1 ≤ 10 ^ j := Nat.pow_pos (by decide)
          have hnat : 10 ^ (j + 1) - 1 = 10 * (10 ^ j - 1) + 9 := by
            rw [Nat.pow_succ]; omega
          exact_mod_cast hnat
        have he_step : 5 * pw (-52) + 10 * ej =
            ((10 ^ s'.length : Nat) : Rat) * e0 +
              (((10 ^ s'.length - 1 : Nat) : Rat) / 9) * 5 * pw (-52) := by
          dsimp only [ej]
          rw [List.length_cons, h10_sub, show 10 ^ (j + 1) = 10 ^ j * 10 from Nat.pow_succ 10 j,
            Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl]
          simp only [Rat.div_def]
          have h9 : (9 : Rat) * (9 : Rat)⁻¹ = 1 := Rat.mul_inv_cancel 9 (by decide)
          grind
        rw [hq_step, hdiff_s]
        have := Rat.mul_le_mul_of_nonneg_left herr (by decide : (0 : Rat) ≤ 10)
        grind
      exact quickDigits_mode3_correct eps2 m e0 q0 ilim0 k hil hm hef hlo_e hhi_e he0 heps
        fuel (i + 1) (F64.mul u1 (F64.ofInt 10)) s' r
        (by omega) (by omega) (by simp [s', hlen]) mf mlo mlt hs'_dig herr' hq

/-! ## 4. `dtoaQuick_mode3_correct` -/

private theorem dtoaQuick_body {u : F64} {ndigits : Int} {r : List Nat × Int}
    (huf : u.isFinite = true) (hus : u.sign = false)
    (u2 : F64) (ieps : Nat) (ilim k : Int)
    (hu2f : u2.isFinite = true) (hu2s : u2.sign = false)
    (hu2_lo : (1 / 5 : Rat) ≤ u2.toRat) (hu2_hi : u2.toRat < 10)
    (hie_lo : 2 ≤ ieps) (hie_hi : ieps ≤ 8)
    (hil_lo : 0 ≤ ilim) (hil_hi : ilim ≤ 14) (hil_eq : ilim = ndigits + k + 1)
    (hq0_lt10 : ilim = 0 → u.toRat / pow10Q k < 10)
    (hu2_err : Rat.abs (u2.toRat - u.toRat / pow10Q k) ≤ (ieps : Rat) * u2.toRat * pw (-52))
    (hr : (let eps0 := F64.add (F64.mul (F64.ofInt (ieps : Int)) u2) (F64.ofInt 7)
           let eps1 := setWord0 eps0 (word0 eps0 + 2 ^ 32 - (P - 1) * Exp_msk1)
           if ilim == 0 then
             let u3 := F64.sub u2 (F64.ofInt 5)
             if F64.gt u3 eps1 then some ([49], k + 1)
             else if F64.lt u3 eps1.neg then some ([], -1 - ndigits)
             else none
           else
             let eps2 := F64.mul eps1 (tens (ilim - 1).toNat)
             quickDigits eps2 (ilim.toNat + 1) ilim 1 u2 [] k) = some r) :
    Rat.abs (digitsValue { digits := r.1.reverse, decpt := r.2 + 1, sign := false } - u.toRat) ≤
      pow10Q (-ndigits) / 2 := by
  obtain ⟨he1f, _he1s, he1_lo, he1_hi⟩ := eps1_bounds hie_lo hie_hi hu2f hu2s hu2_lo hu2_hi
  dsimp only at he1f he1_lo he1_hi hr
  generalize heps1_e : setWord0 (F64.add (F64.mul (F64.ofInt (ieps : Int)) u2) (F64.ofInt 7))
      (word0 (F64.add (F64.mul (F64.ofInt (ieps : Int)) u2) (F64.ofInt 7)) + 2 ^ 32 - (P - 1) * Exp_msk1) =
      eps1 at he1f he1_lo he1_hi hr
  clear heps1_e
  by_cases hiz : ilim = 0
  · simp only [hiz, beq_self_eq_true, ↓reduceIte] at hr
    obtain ⟨h5f, h5r⟩ := ofInt_small (n := 5) (by decide)
    rw [show ((5 : Int) : Rat) = 5 by decide +kernel] at h5r
    have hu3_f : (F64.sub u2 (F64.ofInt 5)).isFinite = true := by
      unfold F64.sub; rw [add_of_finite hu2f (by rw [neg_isFinite]; exact h5f), toRat_neg, h5r]
      by_cases hz : u2.toRat + -5 = 0
      · rw [ite_eq_left hz]; exact zero_isFinite _
      · rw [ite_eq_right hz]; apply (ofRat_isFinite _).2
        have hlim : Rat.abs (u2.toRat + -5) < 5 := by rw [abs_eq_ite]; split <;> grind
        have hp3 := pw_le_overflowLimit (e := 3) (by decide)
        have h58 : (5 : Rat) ≤ pw 3 := by decide +kernel
        grind
    have hu3_err : Rat.abs ((F64.sub u2 (F64.ofInt 5)).toRat - (u2.toRat - 5)) ≤ (5 / 2 : Rat) * pw (-52) := by
      unfold F64.sub; rw [add_of_finite hu2f (by rw [neg_isFinite]; exact h5f), toRat_neg, h5r]
      by_cases hz : u2.toRat + -5 = 0
      · rw [ite_eq_left hz, zero_toRat]
        have : u2.toRat - 5 = 0 := by grind
        rw [this, Rat.sub_self, abs_of_nonneg (a := 0) (by decide)]
        exact Rat.mul_nonneg (by decide +kernel) (Rat.le_of_lt (pw_pos _))
      · rw [ite_eq_right hz]
        have hb5 : Rat.abs (u2.toRat + -5) ≤ 5 := by rw [abs_eq_ite]; split <;> grind
        have h5_le9 : (5 : Rat) ≤ pw 9 := by decide +kernel
        have h52 : pw (-53) * 5 = (5 / 2 : Rat) * pw (-52) := by
          rw [show (-52 : Int) = (-53) + 1 by omega, pw_succ]; grind
        have hmin : pw (-53) ≤ (5 / 2 : Rat) * pw (-52) := by
          rw [show (-52 : Int) = (-53) + 1 by omega, pw_succ]; have := pw_pos (-53); grind
        have he := (ofRat_err_abs_le hb5 h5_le9 (by rw [h52]; exact Rat.le_refl) hmin).2
        simpa [Rat.sub_eq_add_neg] using he
    have hslack : (ieps : Rat) * u2.toRat * pw (-52) + (5 / 2 : Rat) * pw (-52) < eps1.toRat := by
      have h52_lt : (5 / 2 : Rat) < 699 / 100 := by decide +kernel
      have h1 : (ieps : Rat) * u2.toRat + 5 / 2 < (ieps : Rat) * u2.toRat + 699 / 100 :=
        Rat.add_lt_add_left.2 h52_lt
      have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos (-52))
      rw [Rat.add_mul] at h2
      exact rat_lt_of_lt_of_le h2 he1_lo
    have hk1_eq : k + 1 = -ndigits := by omega
    have hpk_pos : 0 < pow10Q k := pow10Q_pos k
    have hhalf_eq : pow10Q (-ndigits) / 2 = 5 * pow10Q k := by
      rw [← hk1_eq, pow10Q_succ]; simp only [Rat.div_def]; grind
    by_cases hgt : F64.gt (F64.sub u2 (F64.ofInt 5)) eps1 = true
    · simp only [hgt, ↓reduceIte] at hr
      injection hr with hr_eq; subst hr_eq
      rw [gt_of_finite hu3_f he1f, decide_eq_true_eq] at hgt
      have hq0_gt5 : 5 < u.toRat / pow10Q k := by
        rw [abs_eq_ite] at hu3_err hu2_err; split at hu3_err <;> split at hu2_err <;> grind
      have hu_gt : 5 * pow10Q k < u.toRat := (Rat.lt_div_iff hpk_pos).1 hq0_gt5
      have hu_lt : u.toRat < 10 * pow10Q k := (Rat.div_lt_iff hpk_pos).1 (hq0_lt10 hiz)
      rw [digitsValue_finish, revDigitsNat_cons, revDigitsNat_nil,
        List.length_cons, List.length_nil,
        show 49 - 48 = 1 by decide, Nat.mul_zero, Nat.zero_add,
        show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul,
        show (k + 1 + 1 - ((0 + 1 : Nat) : Int)) = k + 1 by omega,
        pow10Q_succ, hhalf_eq, abs_of_nonneg (by grind)]
      grind
    · simp only [Bool.eq_false_iff.2 hgt, Bool.false_eq_true, ↓reduceIte] at hr
      by_cases hlt : F64.lt (F64.sub u2 (F64.ofInt 5)) eps1.neg = true
      · simp only [hlt, ↓reduceIte] at hr
        injection hr with hr_eq; subst hr_eq
        rw [lt_of_finite hu3_f (by rw [neg_isFinite]; exact he1f), toRat_neg, decide_eq_true_eq] at hlt
        have hq0_lt5 : u.toRat / pow10Q k < 5 := by
          rw [abs_eq_ite] at hu3_err hu2_err; split at hu3_err <;> split at hu2_err <;> grind
        have hu_lt5 : u.toRat < 5 * pow10Q k := (Rat.div_lt_iff hpk_pos).1 hq0_lt5
        have hu_nn : 0 ≤ u.toRat := by
          rw [toRat_of_finite huf, hus, ite_eq_right (by decide)]
          exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
        rw [digitsValue_finish, revDigitsNat_nil, show ((0 : Nat) : Rat) = 0 from rfl,
          Rat.zero_mul, show (0 : Rat) - u.toRat = -u.toRat by grind, abs_neg,
          abs_of_nonneg hu_nn, hhalf_eq]
        grind
      · simp only [Bool.eq_false_iff.2 hlt, Bool.false_eq_true, ↓reduceIte] at hr
        cases hr
  · simp only [show (ilim == 0) = false by simp [hiz], Bool.false_eq_true, ↓reduceIte] at hr
    let m := (ilim - 1).toNat
    have hm_le : m ≤ 13 := by omega
    have hilim_m : ilim = (m : Int) + 1 := by omega
    obtain ⟨htm_f, htm_r⟩ := tens_exact m (by omega)
    have h10m_pos : (0 : Rat) < ((10 ^ m : Nat) : Rat) := natCast_pos' (Nat.pow_pos (by decide))
    have h10m_ge1 : (1 : Rat) ≤ ((10 ^ m : Nat) : Rat) := by exact_mod_cast Nat.pow_pos (by decide : 0 < 10)
    have h10m_le : ((10 ^ m : Nat) : Rat) ≤ ((10 ^ 13 : Nat) : Rat) := by
      exact_mod_cast Nat.pow_le_pow_right (by decide) hm_le
    have he1_pos : (6 : Rat) * pw (-52) ≤ eps1.toRat := by
      have hnn : (0 : Rat) ≤ (ieps : Rat) * u2.toRat :=
        Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_trans (by decide +kernel : (0 : Rat) ≤ 1 / 5) hu2_lo)
      have h1 : (6 : Rat) ≤ (ieps : Rat) * u2.toRat + 699 / 100 := by
        have h6 : (6 : Rat) ≤ 699 / 100 := by decide +kernel
        have h0 : 0 + (699 / 100 : Rat) ≤ (ieps : Rat) * u2.toRat + 699 / 100 :=
          Rat.add_le_add_right.2 hnn
        rw [Rat.zero_add] at h0
        exact Rat.le_trans h6 h0
      exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (-52)))) he1_lo
    have hprod_pos : 6 * pw (-52) ≤ eps1.toRat * ((10 ^ m : Nat) : Rat) := by
      have := Rat.mul_le_mul_of_nonneg_left h10m_ge1 (show (0 : Rat) ≤ eps1.toRat by
        have := pw_pos (-52); grind)
      rw [Rat.mul_one] at this; grind
    have hprod_hi : eps1.toRat * ((10 ^ m : Nat) : Rat) < 1 / 2 := by
      have h1 := Rat.mul_le_mul_of_nonneg_right he1_hi (Rat.le_of_lt h10m_pos)
      have h2 := Rat.mul_le_mul_of_nonneg_left h10m_le (show (0 : Rat) ≤ 88 * pw (-52) by
        exact Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos _)))
      have h3 : 88 * pw (-52) * ((10 ^ 13 : Nat) : Rat) < 1 / 2 := by
        rw [show (-52 : Int) = -((52 : Nat) : Int) from rfl, pw_neg, pw_natCast, Rat.div_def,
          show (1 : Rat) * (2 : Rat)⁻¹ = (2 : Rat)⁻¹ by grind]
        have h252 : (0 : Rat) < ((2 ^ 52 : Nat) : Rat) := natCast_pos' (by decide)
        have hnat : ((88 * 10 ^ 13 * 2 : Nat) : Rat) < ((2 ^ 52 : Nat) : Rat) :=
          Rat.natCast_lt_natCast.2 (by decide)
        rw [Rat.natCast_mul, Rat.natCast_mul, show ((88 : Nat) : Rat) = 88 from rfl,
          show ((2 : Nat) : Rat) = 2 from rfl] at hnat
        have := Rat.mul_lt_mul_of_pos_right hnat (Rat.mul_pos (rat_inv_pos h252) (by decide +kernel : (0 : Rat) < (2 : Rat)⁻¹))
        have hci : ((2 ^ 52 : Nat) : Rat) * (((2 ^ 52 : Nat) : Rat))⁻¹ = 1 :=
          Rat.mul_inv_cancel _ (Rat.ne_of_gt h252)
        have hc2 : (2 : Rat) * (2 : Rat)⁻¹ = 1 := Rat.mul_inv_cancel 2 (by decide)
        grind
      grind
    have hprod_lo52 : pw (-52) ≤ eps1.toRat * ((10 ^ m : Nat) : Rat) :=
      Rat.le_trans (by have := pw_pos (-52); grind) hprod_pos
    have hprod_hi9 : eps1.toRat * ((10 ^ m : Nat) : Rat) ≤ pw 9 :=
      Rat.le_trans (Rat.le_of_lt hprod_hi) (by decide +kernel : (1 / 2 : Rat) ≤ pw 9)
    let eps2 := F64.mul eps1 (tens m)
    have hprod_gt0 : 0 < eps1.toRat * ((10 ^ m : Nat) : Rat) :=
      rat_lt_of_lt_of_le (Rat.mul_pos (by decide) (pw_pos (-52))) hprod_pos
    have he2_eq : eps2 = ofRat (eps1.toRat * ((10 ^ m : Nat) : Rat)) := by
      dsimp only [eps2]; rw [mul_of_finite he1f htm_f, htm_r, ite_eq_right (Rat.ne_of_gt hprod_gt0)]
    obtain ⟨he2_fin_o, he2_err_o⟩ := ofRat_err_rel_pos hprod_lo52 hprod_hi9
    have he2_fin : eps2.isFinite = true := by rw [he2_eq]; exact he2_fin_o
    have he2_err : Rat.abs (eps2.toRat - eps1.toRat * ((10 ^ m : Nat) : Rat)) ≤
        pw (-53) * (eps1.toRat * ((10 ^ m : Nat) : Rat)) := by
      rw [he2_eq]; exact he2_err_o
    have he2_b := abs_le_bnds he2_err
    have he2_lo : (1 - pw (-53)) * (eps1.toRat * ((10 ^ m : Nat) : Rat)) ≤ eps2.toRat := by grind
    have he2_hi : eps2.toRat < 1 := by
      have : pw (-53) < 1 / 2 := by decide +kernel
      grind
    have he2_nn : 0 ≤ eps2.toRat := by
      have : pw (-53) < 1 := by decide +kernel
      have : 0 ≤ (1 - pw (-53)) * (eps1.toRat * ((10 ^ m : Nat) : Rat)) :=
        Rat.mul_nonneg (by grind) (Rat.le_of_lt hprod_gt0)
      grind
    have hheps : ((10 ^ m : Nat) : Rat) * ((ieps : Rat) * u2.toRat * pw (-52) + (5 / 9 : Rat) * pw (-52)) +
        pw (-53) < eps2.toRat := by
      have h1 : (ieps : Rat) * u2.toRat + 5 / 9 + 1 / 2 <
          (1 - pw (-53)) * ((ieps : Rat) * u2.toRat + 699 / 100) := by
        have h2 : pw (-53) * 87 < 1 := by decide +kernel
        have h3 : (ieps : Rat) * u2.toRat + 699 / 100 ≤ 87 := by
          have := Rat.mul_le_mul_of_nonneg_right (show (ieps : Rat) ≤ 8 by exact_mod_cast hie_hi)
            (by grind : 0 ≤ u2.toRat)
          grind
        have := Rat.mul_le_mul_of_nonneg_left h3 (Rat.le_of_lt (pw_pos (-53)))
        grind
      have h2 : ((10 ^ m : Nat) : Rat) * pw (-52) * ((ieps : Rat) * u2.toRat + 5 / 9 + 1 / 2) <
          ((10 ^ m : Nat) : Rat) * pw (-52) * ((1 - pw (-53)) * ((ieps : Rat) * u2.toRat + 699 / 100)) :=
        Rat.mul_lt_mul_of_pos_left h1 (Rat.mul_pos h10m_pos (pw_pos (-52)))
      have h3 : ((10 ^ m : Nat) : Rat) * pw (-52) * ((1 - pw (-53)) * ((ieps : Rat) * u2.toRat + 699 / 100)) ≤
          (1 - pw (-53)) * (eps1.toRat * ((10 ^ m : Nat) : Rat)) := by
        have hp_nn : 0 ≤ (1 - pw (-53)) * ((10 ^ m : Nat) : Rat) :=
          Rat.mul_nonneg (by
            have : pw (-53) < 1 := by decide +kernel
            grind) (Rat.le_of_lt h10m_pos)
        have hm' := Rat.mul_le_mul_of_nonneg_left he1_lo hp_nn
        have heq_l : (1 - pw (-53)) * ((10 ^ m : Nat) : Rat) * (((ieps : Rat) * u2.toRat + 699 / 100) * pw (-52)) =
            ((10 ^ m : Nat) : Rat) * pw (-52) * ((1 - pw (-53)) * ((ieps : Rat) * u2.toRat + 699 / 100)) := by
          grind
        have heq_r : (1 - pw (-53)) * ((10 ^ m : Nat) : Rat) * eps1.toRat =
            (1 - pw (-53)) * (eps1.toRat * ((10 ^ m : Nat) : Rat)) := by
          grind
        rw [heq_l, heq_r] at hm'
        exact hm'
      have h4 : pw (-53) ≤ ((10 ^ m : Nat) : Rat) * pw (-52) * (1 / 2) := by
        have h2p : pw (-52) = 2 * pw (-53) := by rw [show (-52 : Int) = (-53) + 1 by omega, pw_succ]
        rw [h2p]
        have := Rat.mul_le_mul_of_nonneg_right h10m_ge1 (Rat.le_of_lt (pw_pos (-53)))
        grind
      grind
    have herr0 : Rat.abs (u2.toRat - (((10 ^ ([] : List Nat).length : Nat) : Rat) * (u.toRat / pow10Q k) -
          (10 * revDigitsNat [] : Rat))) ≤
        ((10 ^ ([] : List Nat).length : Nat) : Rat) * ((ieps : Rat) * u2.toRat * pw (-52)) +
          (((10 ^ ([] : List Nat).length - 1 : Nat) : Rat) / 9) * 5 * pw (-52) := by
      have h0 : (0 : Rat) / 9 * 5 * pw (-52) = 0 := by
        rw [Rat.div_def, Rat.zero_mul, Rat.zero_mul, Rat.zero_mul]
      simpa [List.length_nil, revDigitsNat_nil, h0, Rat.sub_eq_add_neg, Rat.neg_zero, Rat.add_zero] using hu2_err
    have he0_nn : 0 ≤ (ieps : Rat) * u2.toRat * pw (-52) :=
      Rat.mul_nonneg (Rat.mul_nonneg Rat.natCast_nonneg (by grind)) (Rat.le_of_lt (pw_pos _))
    have hres := quickDigits_mode3_correct eps2 m ((ieps : Rat) * u2.toRat * pw (-52))
      (u.toRat / pow10Q k) ilim k hilim_m hm_le he2_fin he2_nn he2_hi he0_nn hheps
      (ilim.toNat + 1) 1 u2 [] r (by omega) (by omega) rfl hu2f (by grind) hu2_hi (by simp) herr0 hr
    have hq_cancel : u.toRat / pow10Q k * pow10Q k = u.toRat := by
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne k), Rat.mul_one]
    rw [hq_cancel, show k - (m : Int) = -ndigits by omega] at hres
    exact hres

private theorem q0_rel_err (y : F64) (q0 c : Rat)
    (hy : 1 / 5 ≤ y.toRat) (hc0 : 0 ≤ c) (hc8 : c ≤ 8)
    (hrel : Rat.abs (y.toRat - q0) ≤ c * pw (-52) * q0) :
    Rat.abs (y.toRat - q0) ≤ (c + 1 / 2) * y.toRat * pw (-52) := by
  have hq_ub : q0 ≤ (1001 / 1000 : Rat) * y.toRat := by
    have h8 : 8 * pw (-52) ≤ 1 / 10000 := by decide +kernel
    have h1 : c * pw (-52) ≤ 1 / 10000 := by
      have := Rat.mul_le_mul_of_nonneg_right hc8 (Rat.le_of_lt (pw_pos (-52))); grind
    have hq_nn : 0 ≤ q0 := by
      by_cases h : q0 < 0
      · have hneg : c * pw (-52) * q0 ≤ 0 := by
          have := Rat.mul_nonneg (Rat.mul_nonneg hc0 (Rat.le_of_lt (pw_pos (-52)))) (show 0 ≤ -q0 by grind)
          grind
        rw [abs_eq_ite] at hrel; split at hrel <;> grind
      · grind
    have := Rat.mul_le_mul_of_nonneg_right h1 hq_nn
    rw [abs_eq_ite] at hrel; split at hrel <;> grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hq_ub (Rat.mul_nonneg hc0 (Rat.le_of_lt (pw_pos (-52))))
  have h2 : c * (1001 / 1000 : Rat) ≤ c + 1 / 2 := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_right h2 (Rat.mul_nonneg (by grind : 0 ≤ y.toRat) (Rat.le_of_lt (pw_pos (-52))))
  grind

theorem dtoaQuick_mode3_correct {u : F64} {k0 k1 ilim0 ilim1 ndigits : Int} {kc : Bool}
    {r : List Nat × Int}
    (huf : u.isFinite = true) (hus : u.sign = false) (hnz : u.isZero = false)
    (hk_lo : -324 ≤ k0) (hk_hi : k0 ≤ 308)
    (hu_lo : pow10Q k0 * (1 / 4) ≤ u.toRat) (hu_hi : u.toRat < pow10Q (k0 + 1))
    (hkc_f : kc = false → -1 ≤ k0 ∧ k0 ≤ 22 ∧ pow10Q k0 ≤ u.toRat)
    (hk_eq : k0 = k1 → u.toRat < pow10Q (k0 + 1) * (1 - mkRat 1 (10 ^ 9)))
    (hk_m1 : k0 = k1 - 1 → kc = false ∧ -1 ≤ k0 ∧ k0 ≤ 21 ∧ u.toRat ≤ pow10Q (k0 + 1) * (1 - pw (-53)))
    (hk_cases : k0 = k1 ∨ k0 = k1 - 1)
    (hil0 : ilim0 = ndigits + k0 + 1) (hil1 : ilim1 = ndigits + k0)
    (h0 : 0 ≤ ilim0) (h14 : ilim0 ≤ 14)
    (hq : dtoaQuick u k0 ilim0 ilim1 ndigits kc = some r) :
    Rat.abs (digitsValue { digits := r.1.reverse, decpt := r.2 + 1, sign := false } - u.toRat) ≤
      pow10Q (-ndigits) / 2 := by
  have hqs := quickScale_spec huf hus hnz hk_lo hk_hi hu_lo hu_hi hkc_f hk_eq hk_m1 hk_cases
  unfold dtoaQuick at hq
  generalize hqs_e : quickScale u k0 = qs at hqs hq
  obtain ⟨u1, ieps1⟩ := qs
  dsimp only at hqs hq
  obtain ⟨hu1f, hu1s, hie1_lo, hie1_hi, hu1_err, hu1_lt10, hu1_ge1, hu1_ge15⟩ := hqs
  by_cases hadj : (kc && F64.lt u1 d1 && decide (0 < ilim0)) = true
  · simp only [hadj, ↓reduceIte] at hq
    by_cases hil1_le : ilim1 ≤ 0
    · simp only [hil1_le, ↓reduceIte] at hq; cases hq
    · simp only [hil1_le, ↓reduceIte] at hq
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hadj
      have hu1_lt1 : u1.toRat < 1 := by
        have hlt_d1 := hadj.1.2
        rw [lt_of_finite hu1f (by decide +kernel : d1.isFinite = true),
          (by decide +kernel : d1.toRat = 1), decide_eq_true_eq] at hlt_d1
        exact hlt_d1
      have hu1_ge : (1 / 5 : Rat) ≤ u1.toRat := hu1_ge15 hadj.1.1
      obtain ⟨hu2f, hu2lo, hu2hi, hu2_err10⟩ := mul10_err_le hu1f (by grind) hu1_lt1
      have hu2s : (F64.mul u1 (F64.ofInt 10)).sign = false := by
        cases hc : (F64.mul u1 (F64.ofInt 10)).sign
        · rfl
        · exfalso
          have hpos : 1 ≤ (F64.mul u1 (F64.ofInt 10)).toRat := by
            have : 5 * pw (-52) < 1 := by decide +kernel
            rw [abs_eq_ite] at hu2_err10; split at hu2_err10 <;> grind
          rw [toRat_of_finite hu2f, hc, ite_eq_left rfl] at hpos
          have := Rat.mul_nonneg (Rat.natCast_nonneg (a := (F64.mul u1 (F64.ofInt 10)).mant))
            (Rat.le_of_lt (pw_pos (F64.mul u1 (F64.ofInt 10)).lsbExp)); grind
      have hu2_ge15 : (1 / 5 : Rat) ≤ (F64.mul u1 (F64.ofInt 10)).toRat := by
        have : 5 * pw (-52) < 1 := by decide +kernel
        rw [abs_eq_ite] at hu2_err10; split at hu2_err10 <;> grind
      have hq0_eq : u.toRat / pow10Q (k0 - 1) = 10 * (u.toRat / pow10Q k0) := by
        rw [show k0 = (k0 - 1) + 1 by omega, pow10Q_succ, Rat.div_def, Rat.div_def]
        have hinv : (10 * pow10Q (k0 - 1))⁻¹ = (10 : Rat)⁻¹ * (pow10Q (k0 - 1))⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by
            have h1 := Rat.mul_inv_cancel (10 : Rat) (by decide)
            have h2 := Rat.mul_inv_cancel (pow10Q (k0 - 1)) (pow10Q_ne _)
            grind)
        have h10 := Rat.inv_mul_cancel (10 : Rat) (by decide)
        rw [hinv]; grind
      have hrel1 := q0_rel_err u1 (u.toRat / pow10Q k0) ((ieps1 : Rat) - 1 / 2) hu1_ge
        (by
          have : (2 : Rat) ≤ (ieps1 : Rat) := by exact_mod_cast hie1_lo
          grind)
        (by
          have : (ieps1 : Rat) ≤ 7 := by exact_mod_cast hie1_hi
          grind) hu1_err
      have hmul_err : Rat.abs ((F64.mul u1 (F64.ofInt 10)).toRat - 10 * u1.toRat) ≤
          (1 / 2 : Rat) * (10 * u1.toRat) * pw (-52) := by
        obtain ⟨h10f, h10r⟩ := ofInt_small (n := 10) (by decide)
        rw [mul_of_finite hu1f h10f, h10r, show ((10 : Int) : Rat) = 10 by decide +kernel,
          ite_eq_right (by grind)]
        have hlo52 : pw (-52) ≤ u1.toRat * 10 :=
          Rat.le_trans (by decide +kernel : pw (-52) ≤ 2) (by grind)
        have hhi9 : u1.toRat * 10 ≤ pw 9 :=
          Rat.le_trans (show u1.toRat * 10 ≤ 10 by grind) (by decide +kernel : (10 : Rat) ≤ pw 9)
        have h2 : pw (-52) = 2 * pw (-53) := by rw [show (-52 : Int) = (-53) + 1 by omega, pw_succ]
        have he := (ofRat_err_rel_pos hlo52 hhi9).2
        have hb := abs_le_bnds he
        rw [abs_eq_ite]; split <;> grind
      have htot_err : Rat.abs ((F64.mul u1 (F64.ofInt 10)).toRat - u.toRat / pow10Q (k0 - 1)) ≤
          ((ieps1 + 1 : Nat) : Rat) * (F64.mul u1 (F64.ofInt 10)).toRat * pw (-52) := by
        rw [hq0_eq]
        have htri := abs_triangle ((F64.mul u1 (F64.ofInt 10)).toRat - 10 * u1.toRat)
          (10 * u1.toRat - 10 * (u.toRat / pow10Q k0))
        rw [show ((F64.mul u1 (F64.ofInt 10)).toRat - 10 * u1.toRat) +
              (10 * u1.toRat - 10 * (u.toRat / pow10Q k0)) =
              (F64.mul u1 (F64.ofInt 10)).toRat - 10 * (u.toRat / pow10Q k0) by grind,
            show 10 * u1.toRat - 10 * (u.toRat / pow10Q k0) = 10 * (u1.toRat - u.toRat / pow10Q k0) by grind,
            abs_mul, abs_of_nonneg (a := (10 : Rat)) (by decide)] at htri
        have h10s_ub : 10 * u1.toRat ≤ (1001 / 1000 : Rat) * (F64.mul u1 (F64.ofInt 10)).toRat := by
          have : 5 * pw (-52) ≤ 1 / 10000 := by decide +kernel
          rw [abs_eq_ite] at hu2_err10; split at hu2_err10 <;> grind
        have h10r_b := Rat.mul_le_mul_of_nonneg_left hrel1 (by decide : (0 : Rat) ≤ 10)
        rw [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl]
        have hp_nn : 0 ≤ (F64.mul u1 (F64.ofInt 10)).toRat * pw (-52) :=
          Rat.mul_nonneg (by grind) (Rat.le_of_lt (pw_pos _))
        have hcoef : ((ieps1 : Rat) - 1 / 2 + 1 / 2 + 1 / 2) * (1001 / 1000 : Rat) ≤ (ieps1 : Rat) + 1 := by
          have : (ieps1 : Rat) ≤ 7 := by exact_mod_cast hie1_hi
          grind
        have hmc := Rat.mul_le_mul_of_nonneg_right hcoef hp_nn
        have hm1 := Rat.mul_le_mul_of_nonneg_left h10s_ub
          (show 0 ≤ ((ieps1 : Rat) - 1 / 2 + 1 / 2 + 1 / 2) * pw (-52) by
            have : (2 : Rat) ≤ (ieps1 : Rat) := by exact_mod_cast hie1_lo
            exact Rat.mul_nonneg (by grind) (Rat.le_of_lt (pw_pos _)))
        grind
      exact dtoaQuick_body huf hus (F64.mul u1 (F64.ofInt 10)) (ieps1 + 1) ilim1 (k0 - 1)
        hu2f hu2s hu2_ge15 hu2hi (by omega) (by omega) (by omega) (by omega) (by omega)
        (fun h => by omega) htot_err hq
  · simp only [Bool.eq_false_iff.2 hadj, Bool.false_eq_true, ↓reduceIte] at hq
    have hu1_ge15' : (1 / 5 : Rat) ≤ u1.toRat := by
      by_cases hkf : kc = false
      · have := hu1_ge1 hkf; grind
      · have hkt : kc = true := by cases h : kc with | false => exact absurd h hkf | true => rfl
        exact hu1_ge15 hkt
    have hq0_lt10 : u.toRat / pow10Q k0 < 10 := by
      rw [Rat.div_lt_iff (pow10Q_pos k0)]
      rwa [pow10Q_succ] at hu_hi
    have hrel := q0_rel_err u1 (u.toRat / pow10Q k0) ((ieps1 : Rat) - 1 / 2) hu1_ge15'
      (by
        have : (2 : Rat) ≤ (ieps1 : Rat) := by exact_mod_cast hie1_lo
        grind)
      (by
        have : (ieps1 : Rat) ≤ 7 := by exact_mod_cast hie1_hi
        grind) hu1_err
    have htot_err : Rat.abs (u1.toRat - u.toRat / pow10Q k0) ≤ (ieps1 : Rat) * u1.toRat * pw (-52) := by
      have hp_nn : 0 ≤ u1.toRat * pw (-52) := Rat.mul_nonneg (by grind) (Rat.le_of_lt (pw_pos _))
      have := Rat.mul_le_mul_of_nonneg_right (show (ieps1 : Rat) - 1 / 2 + 1 / 2 ≤ (ieps1 : Rat) by grind) hp_nn
      grind
    exact dtoaQuick_body huf hus u1 ieps1 ilim0 k0 hu1f hu1s hu1_ge15' hu1_lt10 hie1_lo (by omega) h0 h14 hil0
      (fun _ => hq0_lt10) htot_err hq

end PyLean.Binary64
