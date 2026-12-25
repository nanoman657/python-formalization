import PyLean.Binary64.StrtodScale

/-!
Wave O5c (part 1b): `scaleDown_mask_spec` and `scaleDown_spec` for `StrtodCorrectlyRounded`.
-/

namespace PyLean.Binary64

open F64

theorem ofRat_zero_of_le {q : Rat} (hnn : 0 ≤ q) (hle : q ≤ pw (-1075)) : ofRat q = d0 := by
  by_cases h0 : q = 0
  · subst h0; decide +kernel
  · have hq_pos : 0 < q := by grind
    have hlt_ov : Rat.abs q < overflowLimit := by
      rw [abs_of_nonneg hnn]
      have h1 : pw (-1075) ≤ pw 0 := pw_le (by decide)
      have h2 := pw_le_overflowLimit (e := 0) (by decide)
      grind
    have hfin : (ofRat q).isFinite = true := (ofRat_isFinite q).2 hlt_ov
    have hsgn : (ofRat q).sign = false := ofRat_nonneg_sign_false hnn
    have hzero : (ofRat q).toRat = 0 := by
      apply Classical.byContradiction; intro hne
      have hy_pos : 0 < (ofRat q).toRat := by
        have hnn' : 0 ≤ (ofRat q).toRat := by
          rw [toRat_of_finite hfin, hsgn, ite_eq_right (by decide)]
          exact Rat.mul_nonneg (Rat.natCast_nonneg (a := (ofRat q).mant)) (Rat.le_of_lt (pw_pos (ofRat q).lsbExp))
        grind
      have hge_min : pw (-1074) ≤ (ofRat q).toRat := by
        have hnz : (ofRat q).isZero = false := by
          cases hc : (ofRat q).isZero
          · rfl
          · exfalso; rw [toRat_of_isZero hc] at hy_pos; grind
        have hm1 : 1 ≤ (ofRat q).mant := mant_pos_of_not_zero hnz
        have hle_e : -1074 ≤ (ofRat q).lsbExp := by unfold F64.lsbExp; omega
        rw [toRat_of_finite hfin, hsgn, ite_eq_right (by decide)]
        calc pw (-1074) = 1 * pw (-1074) := (Rat.one_mul _).symm
          _ ≤ ((ofRat q).mant : Rat) * pw (-1074) :=
              Rat.mul_le_mul_of_nonneg_right (by exact_mod_cast hm1) (Rat.le_of_lt (pw_pos _))
          _ ≤ ((ofRat q).mant : Rat) * pw (ofRat q).lsbExp :=
              Rat.mul_le_mul_of_nonneg_left (pw_le hle_e) Rat.natCast_nonneg
      have h2 : 2 * pw (-1075) = pw (-1074) := by
        rw [show (-1074 : Int) = -1075 + 1 by decide, pw_succ]
      have hnear := ofRat_nearest q hfin d0_isFinite
      have hq0 : q - d0.toRat = q := by rw [d0_toRat]; grind
      rw [hq0, abs_of_nonneg hnn] at hnear
      by_cases hlt : q < pw (-1075)
      · have : q < (ofRat q).toRat - q := by grind
        rw [abs_of_nonpos (by grind : q - (ofRat q).toRat ≤ 0)] at hnear; grind
      · have hqeq : q = pw (-1075) := by grind
        by_cases hgt : pw (-1074) < (ofRat q).toRat
        · rw [abs_of_nonpos (by grind : q - (ofRat q).toRat ≤ 0)] at hnear; grind
        · have hy_eq : (ofRat q).toRat = pw (-1074) := by grind
          have htie : Rat.abs (q - (ofRat q).toRat) = Rat.abs (q - d0.toRat) := by
            rw [hq0, hy_eq, hqeq, show pw (-1075) - pw (-1074) = -pw (-1075) by grind, abs_neg]
          have hev := ofRat_tie q hfin d0_isFinite htie (by rw [d0_toRat]; grind)
          have hbe0 : (ofRat q).bexp = 0 := by
            apply Classical.byContradiction; intro hbe
            have hm52 : 2 ^ 52 ≤ (ofRat q).mant := by unfold F64.mant; rw [ite_eq_right hbe]; omega
            have hl : -1074 ≤ (ofRat q).lsbExp := by unfold F64.lsbExp; omega
            have h1 : pw (-1022) ≤ (ofRat q).toRat := by
              rw [toRat_of_finite hfin, hsgn, ite_eq_right (by decide)]
              calc pw (-1022) = pw 52 * pw (-1074) := by rw [← pw_add, show (52 : Int) + -1074 = -1022 by decide]
                _ ≤ ((ofRat q).mant : Rat) * pw (-1074) := Rat.mul_le_mul_of_nonneg_right
                    (by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm52)
                    (Rat.le_of_lt (pw_pos _))
                _ ≤ ((ofRat q).mant : Rat) * pw (ofRat q).lsbExp :=
                    Rat.mul_le_mul_of_nonneg_left (pw_le hl) Rat.natCast_nonneg
            have := pw_lt (show (-1074 : Int) < -1022 by decide); grind
          have hle_eq : (ofRat q).lsbExp = -1074 := by unfold F64.lsbExp; rw [hbe0]; rfl
          rw [toRat_of_finite hfin, hsgn, ite_eq_right (by decide), hle_eq] at hy_eq
          have hm1 : ((ofRat q).mant : Rat) = 1 := by
            have := congrArg (· * (pw (-1074))⁻¹) hy_eq
            rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos (-1074))), Rat.mul_one] at this
            exact this
          have hm_nat : (ofRat q).mant = 1 := by exact_mod_cast hm1
          rw [hm_nat] at hev; omega
    have hisZ : (ofRat q).isZero = true := by
      cases hc : (ofRat q).isZero
      · exfalso
        have hm1 : 1 ≤ (ofRat q).mant := mant_pos_of_not_zero hc
        rw [toRat_of_finite hfin, hsgn, ite_eq_right (by decide)] at hzero
        have := Rat.mul_pos (natCast_pos' hm1) (pw_pos (ofRat q).lsbExp); grind
      · rfl
    rw [eq_zero_of_isZero hisZ, hsgn]; rfl

private theorem div_ten_rel_step {rv : F64} {X Y c d : Rat}
    (hxf : rv.isFinite = true) (hxs : rv.sign = false)
    (hXp : 0 < X) (hYp : 0 < Y) (hc0 : 0 ≤ c) (hd0 : 0 ≤ d) (hcd : c + d ≤ 40)
    (hxl : (1 - c * pw (-53)) * X ≤ rv.toRat) (hxh : rv.toRat ≤ (1 + c * pw (-53)) * X)
    {y : F64} (hyf : y.isFinite = true) (hys : y.sign = false)
    (hyl : (1 - d * pw (-53)) * Y ≤ y.toRat) (hyh : y.toRat ≤ (1 + d * pw (-53)) * Y)
    (hlo : pw (-1022) ≤ 1 / 4 * (X / Y)) (hhi : 4 * (X / Y) < overflowLimit) :
    (F64.div rv y).isFinite = true ∧ (F64.div rv y).sign = false ∧
      (1 - (c + d + 17 / 16) * pw (-53)) * (X / Y) ≤ (F64.div rv y).toRat ∧
      (F64.div rv y).toRat ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X / Y) := by
  have hc1 := half_le_one_sub_pw53 (show c ≤ 40 by grind)
  have hd1 := half_le_one_sub_pw53 (show d ≤ 40 by grind)
  have hd2 := one_add_pw53_le_two (show d ≤ 40 by grind)
  have hXYp : 0 < X / Y := rat_div_pos hXp hYp
  apply div_rel_units hxf hxs hyf hys hXp hYp hc0 hd0 (by grind) hxl hxh hyl hyh
  · have hq : (1 / 4 : Rat) ≤ (1 - c * pw (-53)) / (1 + d * pw (-53)) := by
      rw [rat_le_div_iff (by grind)]
      have := Rat.mul_le_mul_of_nonneg_left hd2 (by decide +kernel : (0 : Rat) ≤ 1 / 4); grind
    have := Rat.mul_le_mul_of_nonneg_right hq (Rat.le_of_lt hXYp); grind
  · have hq : (1 + c * pw (-53)) / (1 - d * pw (-53)) ≤ 4 := by
      rw [rat_div_le_iff (by grind)]
      have := Rat.mul_le_mul_of_nonneg_left hd1 (by decide : (0 : Rat) ≤ 4); grind
    have := Rat.mul_le_mul_of_nonneg_right hq (Rat.le_of_lt hXYp); grind

private theorem mul_rel_step' {rv : F64} {X Y c d : Rat}
    (hxf : rv.isFinite = true) (hxs : rv.sign = false)
    (hXp : 0 < X) (hYp : 0 < Y) (hc0 : 0 ≤ c) (hd0 : 0 ≤ d) (hcd : c + d ≤ 40)
    (hxl : (1 - c * pw (-53)) * X ≤ rv.toRat) (hxh : rv.toRat ≤ (1 + c * pw (-53)) * X)
    {y : F64} (hyf : y.isFinite = true) (hys : y.sign = false)
    (hyl : (1 - d * pw (-53)) * Y ≤ y.toRat) (hyh : y.toRat ≤ (1 + d * pw (-53)) * Y)
    (hlo : pw (-1022) ≤ 1 / 4 * (X * Y)) (hhi : 4 * (X * Y) < overflowLimit) :
    (F64.mul rv y).isFinite = true ∧ (F64.mul rv y).sign = false ∧
      (1 - (c + d + 17 / 16) * pw (-53)) * (X * Y) ≤ (F64.mul rv y).toRat ∧
      (F64.mul rv y).toRat ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X * Y) := by
  have hc1 := half_le_one_sub_pw53 (show c ≤ 40 by grind)
  have hd1 := half_le_one_sub_pw53 (show d ≤ 40 by grind)
  have hc2 := one_add_pw53_le_two (show c ≤ 40 by grind)
  have hd2 := one_add_pw53_le_two (show d ≤ 40 by grind)
  have hXYp : 0 < X * Y := Rat.mul_pos hXp hYp
  apply mul_rel_units hxf hxs hyf hys hXp hYp hc0 hd0 (by grind) hxl hxh hyl hyh
  · have : (1 / 4 : Rat) ≤ (1 - c * pw (-53)) * (1 - d * pw (-53)) := by
      have := Rat.mul_le_mul_of_nonneg_right hc1 (show 0 ≤ 1 - d * pw (-53) by grind); grind
    have := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt hXYp); grind
  · have : (1 + c * pw (-53)) * (1 + d * pw (-53)) ≤ 4 := by
      have := Rat.mul_le_mul_of_nonneg_right hc2 (show 0 ≤ 1 + d * pw (-53) by
        have := Rat.mul_nonneg hd0 (Rat.le_of_lt (pw_pos (-53))); grind)
      have := Rat.mul_le_mul_of_nonneg_left hd2 (by decide : (0 : Rat) ≤ 2); grind
    have := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt hXYp); grind

theorem mask32_shift (sh : Nat) (hsh : sh ≤ 31) :
    (0xffffffff * 2 ^ sh) % 2 ^ 32 = 2 ^ 32 - 2 ^ sh := by
  have h1 : 0xffffffff = 2 ^ 32 - 1 := by decide
  rw [h1]
  have hp : 1 ≤ 2 ^ sh := Nat.one_le_two_pow
  have hle : 2 ^ sh ≤ 2 ^ 32 := Nat.pow_le_pow_right (by decide) (by omega)
  have heq : (2 ^ 32 - 1) * 2 ^ sh = (2 ^ sh - 1) * 2 ^ 32 + (2 ^ 32 - 2 ^ sh) := by
    rw [Nat.sub_mul, Nat.one_mul, Nat.sub_mul, Nat.one_mul, Nat.mul_comm (2 ^ sh) (2 ^ 32)]
    omega
  rw [heq, Nat.mul_add_mod_self_right, Nat.mod_eq_of_lt (by omega)]

theorem mkWords_55_facts :
    (mkWords (55 * Exp_msk1) 0).isFinite = true ∧
    (mkWords (55 * Exp_msk1) 0).sign = false ∧
    (mkWords (55 * Exp_msk1) 0).bexp = 55 ∧
    (mkWords (55 * Exp_msk1) 0).frac = 0 ∧
    (mkWords (55 * Exp_msk1) 0).mant = 2 ^ 52 ∧
    mkWords (55 * Exp_msk1) 0 ≠ d0 ∧
    (mkWords (55 * Exp_msk1) 0).toRat = pw (-968) := by
  have h1 : (mkWords (55 * Exp_msk1) 0).bits = 55 * 2 ^ 52 := by
    unfold mkWords; rw [bits_ofBits]; decide
  have hs55 : (mkWords (55 * Exp_msk1) 0).sign = false := by unfold F64.sign; rw [h1]; decide
  have hb55 : (mkWords (55 * Exp_msk1) 0).bexp = 55 := by show (_ / 2 ^ 52) % 2048 = 55; rw [h1]
  have hf55 : (mkWords (55 * Exp_msk1) 0).isFinite = true := by rw [isFinite_eq, hb55]; decide
  have hfr55 : (mkWords (55 * Exp_msk1) 0).frac = 0 := by show _ % 2 ^ 52 = 0; rw [h1]
  have hm55 : (mkWords (55 * Exp_msk1) 0).mant = 2 ^ 52 := by unfold F64.mant; rw [hb55, hfr55]; decide
  have hne : mkWords (55 * Exp_msk1) 0 ≠ d0 := by
    intro hc; have := congrArg F64.bexp hc; rw [hb55, show d0.bexp = 0 by decide +kernel] at this; omega
  have hr55 : (mkWords (55 * Exp_msk1) 0).toRat = pw (-968) := by
    rw [toRat_of_finite hf55, hs55, ite_eq_right (by decide), hm55,
      show (mkWords (55 * Exp_msk1) 0).lsbExp = -1020 by unfold F64.lsbExp; rw [hb55]; decide,
      ← pw_natCast 52, ← pw_add]; rfl
  exact ⟨hf55, hs55, hb55, hfr55, hm55, hne, hr55⟩

theorem sulp_toRat_of_scale106_sub {rv : F64} (hs : rv.sign = false) (hb : rv.bexp < 107) :
    (sulp rv 106).toRat = pw (-968) := by
  unfold sulp
  have hE : (word0 rv &&& Exp_mask) / 2 ^ Exp_shift = rv.bexp := by
    rw [exp_word hs]; unfold Exp_shift; omega
  have hlt : decide ((word0 rv &&& Exp_mask) / 2 ^ Exp_shift < 2 * P + 1) = true := by
    rw [hE]; unfold P; exact decide_eq_true (by omega)
  simp only [show (106 != 0) = true by decide, hlt, Bool.and_self, ↓reduceIte, show P + 2 = 55 from rfl]
  exact mkWords_55_facts.2.2.2.2.2.2

theorem scaleDown_mask_spec {rv2 : F64} (hf : rv2.isFinite = true) (hs : rv2.sign = false)
    (hhi : rv2.bexp ≤ 1000) :
    let exf := (word0 rv2 &&& Exp_mask) / 2 ^ Exp_shift
    let rv3 :=
      if decide (exf < 2 * P + 1) then
        let j := 2 * P + 1 - exf
        if 32 ≤ j then
          let r := setWord1 rv2 0
          if 53 ≤ j then setWord0 r ((P + 2) * Exp_msk1)
          else setWord0 r (word0 r &&& ((0xffffffff * 2 ^ (j - 32)) % 2 ^ 32))
        else setWord1 rv2 (word1 rv2 &&& ((0xffffffff * 2 ^ j) % 2 ^ 32))
      else rv2
    rv3.isFinite = true ∧ rv3.sign = false ∧ 55 ≤ rv3.bexp ∧ rv3.bexp ≤ 1000 ∧ rv3 ≠ d0 ∧
      (rv3.bexp < 107 → 2 ^ (107 - rv3.bexp) ∣ rv3.mant) ∧
      (rv2.bexp ≤ 54 → rv3 = mkWords (55 * Exp_msk1) 0) ∧
      (55 ≤ rv2.bexp → rv2.bexp < 107 → rv3.bexp = rv2.bexp ∧ rv3.toRat ≤ rv2.toRat ∧
        rv2.toRat - rv3.toRat < pw (-968)) ∧
      (107 ≤ rv2.bexp → rv3 = rv2) := by
  intro exf rv3
  have hE : exf = rv2.bexp := by dsimp only [exf]; rw [exp_word hs]; unfold Exp_shift; omega
  have hP : 2 * P + 1 = 107 := rfl
  have hP2 : P + 2 = 55 := rfl
  obtain ⟨hw0, hw1, hfh⟩ := word_parts rv2
  simp only [hs, Bool.false_eq_true, ↓reduceIte, Nat.zero_add] at hw0
  have h55 := mkWords_55_facts
  by_cases h107 : rv2.bexp < 107
  · have hcond : decide (exf < 2 * P + 1) = true := by rw [hE, hP]; exact decide_eq_true h107
    by_cases h54 : rv2.bexp ≤ 54
    · have hj32 : 32 ≤ 107 - rv2.bexp := by omega
      have hj53 : 53 ≤ 107 - rv2.bexp := by omega
      have heq : rv3 = mkWords (55 * Exp_msk1) 0 := by
        dsimp only [rv3]; rw [hcond, hE, hP, ite_eq_left rfl, ite_eq_left hj32, ite_eq_left hj53]
        unfold setWord0 setWord1 mkWords word1
        rw [bits_ofBits_of_lt (by have := word0_lt rv2; omega)]
        have : (word0 rv2 * 2 ^ 32 + 0 % 2 ^ 32) % 2 ^ 32 = 0 := by omega
        rw [this, hP2]; rfl
      rw [heq]
      exact ⟨h55.1, h55.2.1, by rw [h55.2.2.1]; decide, by rw [h55.2.2.1]; decide, h55.2.2.2.2.2.1,
        fun _ => by rw [h55.2.2.1, h55.2.2.2.2.1]; exact Nat.dvd_refl _,
        fun _ => rfl, fun h => by omega, fun h => by omega⟩
    · have hb55 : 55 ≤ rv2.bexp := by omega
      let j := 107 - rv2.bexp
      have hj_bnds : 1 ≤ j ∧ j ≤ 52 := by omega
      have hrv3_bits : rv3.bits = rv2.bexp * 2 ^ 52 + (rv2.frac / 2 ^ j) * 2 ^ j := by
        by_cases hj32 : 32 ≤ j
        · have hj53 : ¬ 53 ≤ j := by omega
          let sh := j - 32
          have hsh20 : sh ≤ 20 := by omega
          have heq : rv3 = mkWords (word0 rv2 &&& (2 ^ 32 - 2 ^ sh)) 0 := by
            dsimp only [rv3]; rw [hcond, hE, hP, ite_eq_left rfl]
            change (if 32 ≤ j then _ else _) = _
            rw [ite_eq_left hj32, ite_eq_right hj53, mask32_shift sh (by omega)]
            unfold setWord0 setWord1 mkWords word0 word1
            have hw0_lt : rv2.bits / 2 ^ 32 < 2 ^ 32 := word0_lt rv2
            rw [bits_ofBits_of_lt (by omega)]
            have h1 : (rv2.bits / 2 ^ 32 * 2 ^ 32 + 0 % 2 ^ 32) / 2 ^ 32 = rv2.bits / 2 ^ 32 := by omega
            have h2 : (rv2.bits / 2 ^ 32 * 2 ^ 32 + 0 % 2 ^ 32) % 2 ^ 32 = 0 := by omega
            rw [h1, h2]
            have h3 : (rv2.bits / 2 ^ 32 &&& (2 ^ 32 - 2 ^ sh)) < 2 ^ 32 :=
              Nat.lt_of_le_of_lt Nat.and_le_left hw0_lt
            rw [Nat.mod_eq_of_lt h3]
          rw [heq, mkWords, bits_ofBits_of_lt (by
            have hlt : (word0 rv2 &&& (2 ^ 32 - 2 ^ sh)) < 2 ^ 32 := Nat.lt_of_le_of_lt Nat.and_le_left (word0_lt rv2)
            omega),
            land_high_mask (word0_lt rv2) (by omega), Nat.add_zero]
          have h20 : 2 ^ 20 = 2 ^ (20 - sh) * 2 ^ sh := by rw [← Nat.pow_add]; congr 1; omega
          have hdiv : (rv2.bexp * 2 ^ 20 + rv2.frac / 2 ^ 32) / 2 ^ sh =
              rv2.bexp * 2 ^ (20 - sh) + (rv2.frac / 2 ^ 32) / 2 ^ sh := by
            rw [h20, ← Nat.mul_assoc, Nat.mul_comm (rv2.bexp * 2 ^ (20 - sh)) (2 ^ sh), Nat.mul_add_div (Nat.two_pow_pos sh)]
          have hpowj : 2 ^ j = 2 ^ 32 * 2 ^ sh := by rw [← Nat.pow_add]; congr 1; omega
          have hdiv2 : (rv2.frac / 2 ^ 32) / 2 ^ sh = rv2.frac / 2 ^ j := by
            rw [Nat.div_div_eq_div_mul, hpowj]
          rw [hw0, hdiv, hdiv2, Nat.add_mul, Nat.mul_assoc, ← h20, Nat.add_mul,
            Nat.mul_assoc, show 2 ^ 20 * 2 ^ 32 = 2 ^ 52 by decide,
            Nat.mul_assoc, show 2 ^ sh * 2 ^ 32 = 2 ^ j by rw [Nat.mul_comm, ← hpowj]]
        · have hj31 : j ≤ 31 := by omega
          have heq : rv3 = mkWords (word0 rv2) (word1 rv2 &&& (2 ^ 32 - 2 ^ j)) := by
            dsimp only [rv3]; rw [hcond, hE, hP, ite_eq_left rfl]
            change (if 32 ≤ j then _ else _) = _
            rw [ite_eq_right hj32, mask32_shift j hj31]
            unfold setWord1
            have hw1_lt : word1 rv2 < 2 ^ 32 := by rw [hw1]; exact Nat.mod_lt _ (by decide)
            have h3 : (word1 rv2 &&& (2 ^ 32 - 2 ^ j)) < 2 ^ 32 := Nat.lt_of_le_of_lt Nat.and_le_left hw1_lt
            rw [Nat.mod_eq_of_lt h3]
          have hw1_lt : word1 rv2 < 2 ^ 32 := by rw [hw1]; exact Nat.mod_lt _ (by decide)
          rw [heq, mkWords, bits_ofBits_of_lt (by
            have h0lt := word0_lt rv2
            have h1lt : (word1 rv2 &&& (2 ^ 32 - 2 ^ j)) < 2 ^ 32 := Nat.lt_of_le_of_lt Nat.and_le_left hw1_lt
            omega),
            land_high_mask hw1_lt (by omega), hw0, hw1]
          have h32 : 2 ^ 32 = 2 ^ (32 - j) * 2 ^ j := by rw [← Nat.pow_add]; congr 1; omega
          have hfr_sp : rv2.frac = rv2.frac / 2 ^ 32 * 2 ^ 32 + rv2.frac % 2 ^ 32 := by
            have := Nat.div_add_mod rv2.frac (2 ^ 32); omega
          have hfr_div : rv2.frac / 2 ^ j = rv2.frac / 2 ^ 32 * 2 ^ (32 - j) + (rv2.frac % 2 ^ 32) / 2 ^ j := by
            calc rv2.frac / 2 ^ j
                = (rv2.frac / 2 ^ 32 * 2 ^ 32 + rv2.frac % 2 ^ 32) / 2 ^ j := by rw [← hfr_sp]
              _ = (rv2.frac / 2 ^ 32 * 2 ^ (32 - j) * 2 ^ j + rv2.frac % 2 ^ 32) / 2 ^ j := by
                    rw [h32, ← Nat.mul_assoc]
              _ = rv2.frac / 2 ^ 32 * 2 ^ (32 - j) + (rv2.frac % 2 ^ 32) / 2 ^ j := by
                    rw [Nat.mul_comm (rv2.frac / 2 ^ 32 * 2 ^ (32 - j)) (2 ^ j), Nat.mul_add_div (Nat.two_pow_pos j)]
          rw [Nat.add_mul, Nat.mul_assoc, show 2 ^ 20 * 2 ^ 32 = 2 ^ 52 by decide,
            hfr_div, Nat.add_mul, Nat.mul_assoc, ← h32, Nat.add_assoc]
      have hfr_le : (rv2.frac / 2 ^ j) * 2 ^ j ≤ rv2.frac := Nat.div_mul_le_self _ _
      have hfr_lt : (rv2.frac / 2 ^ j) * 2 ^ j < 2 ^ 52 := Nat.lt_of_le_of_lt hfr_le (frac_lt rv2)
      have h3s : rv3.sign = false := by unfold F64.sign; rw [hrv3_bits]; simp; omega
      have h3b : rv3.bexp = rv2.bexp := by show (rv3.bits / 2 ^ 52) % 2048 = _; rw [hrv3_bits]; omega
      have h3fr : rv3.frac = (rv2.frac / 2 ^ j) * 2 ^ j := by show rv3.bits % 2 ^ 52 = _; rw [hrv3_bits]; omega
      have h3f : rv3.isFinite = true := by rw [isFinite_eq, h3b]; omega
      have h3ne : rv3 ≠ d0 := by
        intro hc; have := congrArg F64.bexp hc; rw [h3b, show d0.bexp = 0 by decide +kernel] at this; omega
      have h3dvd : 2 ^ (107 - rv3.bexp) ∣ rv3.mant := by
        rw [h3b]; unfold F64.mant; rw [h3b, ite_eq_right (by omega), h3fr]
        have h1 : 2 ^ j ∣ 2 ^ 52 := Nat.pow_dvd_pow 2 (by omega)
        have h2 : 2 ^ j ∣ (rv2.frac / 2 ^ j) * 2 ^ j := Nat.dvd_mul_left _ _
        exact Nat.dvd_add h1 h2
      have h3le : rv3.toRat ≤ rv2.toRat := by
        rw [toRat_of_finite h3f, toRat_of_finite hf, h3s, hs,
          ite_eq_right (by decide), ite_eq_right (by decide)]
        have hl : rv3.lsbExp = rv2.lsbExp := by unfold F64.lsbExp; rw [h3b]
        rw [hl]
        have hm : rv3.mant ≤ rv2.mant := by
          simp only [F64.mant, h3b, ite_eq_right (show rv2.bexp ≠ 0 by omega), h3fr]; omega
        exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _))
      have h3diff : rv2.toRat - rv3.toRat < pw (-968) := by
        rw [toRat_of_finite h3f, toRat_of_finite hf, h3s, hs,
          ite_eq_right (by decide), ite_eq_right (by decide)]
        have hl : rv3.lsbExp = rv2.lsbExp := by unfold F64.lsbExp; rw [h3b]
        rw [hl]
        have hm_sub : rv2.mant - rv3.mant < 2 ^ j := by
          simp only [F64.mant, h3b, ite_eq_right (show rv2.bexp ≠ 0 by omega), h3fr]
          have hd := Nat.div_add_mod rv2.frac (2 ^ j)
          rw [Nat.mul_comm] at hd
          have hm := Nat.mod_lt rv2.frac (Nat.two_pow_pos j)
          omega
        have hm_r : (rv2.mant : Rat) - (rv3.mant : Rat) < pw (j : Int) := by
          rw [pw_natCast]
          have : (rv2.mant : Rat) = ((rv2.mant - rv3.mant : Nat) : Rat) + (rv3.mant : Rat) := by
            rw [← Rat.natCast_add]; congr 1
            simp only [F64.mant, h3b, ite_eq_right (show rv2.bexp ≠ 0 by omega), h3fr]; omega
          have hlt := Rat.natCast_lt_natCast.2 hm_sub
          grind
        have hmul := Rat.mul_lt_mul_of_pos_right hm_r (pw_pos rv2.lsbExp)
        rw [← pw_add] at hmul
        have hexp : (j : Int) + rv2.lsbExp = -968 := by
          unfold F64.lsbExp; omega
        rw [hexp] at hmul; grind
      exact ⟨h3f, h3s, by omega, by omega, h3ne, fun _ => h3dvd, fun h => by omega,
        fun _ _ => ⟨h3b, h3le, h3diff⟩, fun h => by omega⟩
  · have hcond : decide (exf < 2 * P + 1) = false := by rw [hE, hP]; exact decide_eq_false h107
    have heq : rv3 = rv2 := by dsimp only [rv3]; rw [hcond]; rfl
    rw [heq]
    have hne0 : rv2 ≠ d0 := by
      intro hc; have := congrArg F64.bexp hc; rw [show d0.bexp = 0 by decide +kernel] at this; omega
    exact ⟨hf, hs, by omega, hhi, hne0, fun h => by omega, fun h => by omega, fun _ h => by omega, fun _ => rfl⟩

private theorem scaleDown_bit_step {e1 j : Nat} {rv : F64} {X c : Rat}
    (hj : j < 4)
    (hrvf : rv.isFinite = true) (hrvs : rv.sign = false)
    (hXlo : pw (-850) ≤ X) (hXhi : X ≤ ((10 ^ 16 : Nat) : Rat))
    (hc0 : 0 ≤ c) (hc : c ≤ 25)
    (hxl : (1 - c * pw (-53)) * X ≤ rv.toRat) (hxh : rv.toRat ≤ (1 + c * pw (-53)) * X)
    (hnext_lo : ((e1 / 2 ^ j) &&& 1 != 0) = true → pw (-850) ≤ X * pow10Q (-((16 * 2 ^ j : Nat) : Int))) :
    let rv' := if (e1 / 2 ^ j) &&& 1 != 0 then F64.mul rv (tinytens j) else rv
    let X' := if (e1 / 2 ^ j) &&& 1 != 0 then X * pow10Q (-((16 * 2 ^ j : Nat) : Int)) else X
    rv'.isFinite = true ∧ rv'.sign = false ∧
      pw (-850) ≤ X' ∧ X' ≤ ((10 ^ 16 : Nat) : Rat) ∧
      (1 - (c + 3) * pw (-53)) * X' ≤ rv'.toRat ∧ rv'.toRat ≤ (1 + (c + 3) * pw (-53)) * X' := by
  intro rv' X'
  by_cases hb : ((e1 / 2 ^ j) &&& 1 != 0) = true
  · simp only [rv', X', hb, ↓reduceIte]
    obtain ⟨htf, hts, htl, hth⟩ := tinytens_rel j (by omega)
    simp only [hj, ↓reduceIte] at htl hth
    have hXp : 0 < X := rat_lt_of_lt_of_le (pw_pos (-850)) hXlo
    have hYp : 0 < pow10Q (-((16 * 2 ^ j : Nat) : Int)) := pow10Q_pos _
    have hYle1 : pow10Q (-((16 * 2 ^ j : Nat) : Int)) ≤ 1 := by
      rw [← pow10Q_zero]; exact pow10Q_le (by omega)
    have hX'lo : pw (-850) ≤ X * pow10Q (-((16 * 2 ^ j : Nat) : Int)) := hnext_lo hb
    have hX'hi : X * pow10Q (-((16 * 2 ^ j : Nat) : Int)) ≤ ((10 ^ 16 : Nat) : Rat) := by
      have := Rat.mul_le_mul_of_nonneg_left hYle1 (Rat.le_of_lt hXp); grind
    have hlo : pw (-1022) ≤ 1 / 4 * (X * pow10Q (-((16 * 2 ^ j : Nat) : Int))) := by
      have h1 : pw (-1022) ≤ 1 / 4 * pw (-850) := by
        rw [show (1 / 4 : Rat) = pw (-2) by decide +kernel, ← pw_add]; exact pw_le (by decide)
      grind
    have hhi : 4 * (X * pow10Q (-((16 * 2 ^ j : Nat) : Int))) < overflowLimit := by
      have h1 : ((10 ^ 16 : Nat) : Rat) ≤ pw 54 := by
        rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]
        exact Rat.natCast_le_natCast.2 pow10_16_le_pow2_54
      have h2 : 4 * pw 54 = pw 56 := by
        rw [show (56 : Int) = 2 + 54 by decide, pw_add, show pw 2 = 4 by decide +kernel]
      have h3 := pw_le_overflowLimit (e := 56) (by decide)
      grind
    obtain ⟨hmf, hms, hml, hmh⟩ := mul_rel_step' (c := c) (d := 1) hrvf hrvs hXp hYp hc0 (by decide) (by grind)
      hxl hxh htf hts (by simpa using htl) (by simpa using hth) hlo hhi
    have hp := pw_pos (-53)
    have hP : 0 ≤ X * pow10Q (-((16 * 2 ^ j : Nat) : Int)) := Rat.mul_nonneg (Rat.le_of_lt hXp) (Rat.le_of_lt hYp)
    exact ⟨hmf, hms, hX'lo, hX'hi, by grind, by grind⟩
  · simp only [rv', X', hb, ↓reduceIte]
    have hp := pw_pos (-53)
    have hXp : 0 ≤ X := Rat.le_of_lt (rat_lt_of_lt_of_le (pw_pos (-850)) hXlo)
    exact ⟨hrvf, hrvs, hXlo, hXhi, by grind, by grind⟩

private theorem pow10_neg255_ge_pw : pw (-850) ≤ pow10Q (-255) := by
  rw [show (-850 : Int) = -((850 : Nat) : Int) from rfl, pw_neg, pw_natCast,
    show (-255 : Int) = -((255 : Nat) : Int) from rfl, pow10Q_neg_natCast]
  exact rat_inv_le_of_le (natCast_pos' (Nat.pow_pos (by decide)))
    (Rat.natCast_le_natCast.2 (pow10_pow_le (k := 85) (by decide : 10 ^ 3 ≤ 2 ^ 10)))

theorem scaleDown_spec {rv0 : F64} {e0 : Nat} {V_t V : Rat}
    (hpos : 0 < e0)
    (hf : rv0.isFinite = true) (hs : rv0.sign = false)
    (hVlo : pow10Q (-(e0 : Int)) ≤ V_t)
    (hVhi : V_t ≤ ((10 ^ 16 : Nat) : Rat) * pow10Q (-(e0 : Int)))
    (hV_ub : V ≤ (1 + pw (-56)) * V_t) (hV_nn : 0 ≤ V)
    (hrv_l : (1 - 12 * pw (-53)) * (V_t / pow10Q (-(e0 : Int))) ≤ rv0.toRat)
    (hrv_h : rv0.toRat ≤ (1 + 12 * pw (-53)) * (V_t / pow10Q (-(e0 : Int)))) :
    match scaleDown rv0 e0 with
    | .ok (rv, scale) => InitClose rv V_t scale ∧ e0 ≤ 511
    | .error .undfl => ofRat V = d0
    | .error _ => False := by
  let X0 := V_t / pow10Q (-(e0 : Int))
  have hX0lo : 1 ≤ X0 := by
    dsimp only [X0]
    rw [show (1 : Rat) = pow10Q (-(e0 : Int)) / pow10Q (-(e0 : Int)) by
      rw [Rat.div_def, Rat.mul_inv_cancel _ (pow10Q_ne _)], Rat.div_def, Rat.div_def]
    exact Rat.mul_le_mul_of_nonneg_right hVlo (Rat.le_of_lt (rat_inv_pos (pow10Q_pos (-(e0 : Int)))))
  have hX0hi : X0 ≤ ((10 ^ 16 : Nat) : Rat) := by
    dsimp only [X0]; rw [Rat.div_def]
    have hmul := Rat.mul_le_mul_of_nonneg_right hVhi (Rat.le_of_lt (rat_inv_pos (pow10Q_pos (-(e0 : Int)))))
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel (pow10Q (-(e0 : Int))) (pow10Q_ne (-(e0 : Int))), Rat.mul_one] at hmul
  have hX0p : 0 < X0 := rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX0lo
  have hX0nn : 0 ≤ X0 := Rat.le_of_lt hX0p
  unfold scaleDown
  let i := e0 &&& 15
  have hi_eq : i = e0 % 16 := by simpa [i] using Nat.and_two_pow_sub_one_eq_mod e0 4
  have hi_lt : i < 16 := by omega
  let e1 := e0 / 16
  have he0_eq : e0 = 16 * e1 + i := by omega
  have hX1_hi : X0 * pow10Q (-(i : Int)) ≤ ((10 ^ 16 : Nat) : Rat) := by
    have h1 := Rat.mul_le_mul_of_nonneg_left (show pow10Q (-(i : Int)) ≤ 1 by
      rw [← pow10Q_zero]; exact pow10Q_le (by omega)) hX0nn
    rw [Rat.mul_one] at h1
    exact Rat.le_trans h1 hX0hi
  have hX1_lo50 : pw (-50) ≤ X0 * pow10Q (-(i : Int)) := by
    have ha := Rat.mul_le_mul_of_nonneg_right hX0lo (Rat.le_of_lt (pow10Q_pos (-(i : Int))))
    rw [Rat.one_mul] at ha
    have hb : pow10Q (-15) ≤ pow10Q (-(i : Int)) := pow10Q_le (by omega)
    have hc : pw (-50) ≤ pow10Q (-15) := by
      rw [show (-50 : Int) = -((50 : Nat) : Int) from rfl, pw_neg, pw_natCast,
        show (-15 : Int) = -((15 : Nat) : Int) from rfl, pow10Q_neg_natCast]
      exact rat_inv_le_of_le (natCast_pos' (by decide)) (Rat.natCast_le_natCast.2 (by decide))
    exact Rat.le_trans hc (Rat.le_trans hb ha)
  have hstep1 : (if i != 0 then F64.div rv0 (tens i) else rv0).isFinite = true ∧
      (if i != 0 then F64.div rv0 (tens i) else rv0).sign = false ∧
      (1 - 14 * pw (-53)) * (X0 * pow10Q (-(i : Int))) ≤ (if i != 0 then F64.div rv0 (tens i) else rv0).toRat ∧
      (if i != 0 then F64.div rv0 (tens i) else rv0).toRat ≤ (1 + 14 * pw (-53)) * (X0 * pow10Q (-(i : Int))) := by
    by_cases hi0 : (i != 0) = true
    · simp only [hi0, ↓reduceIte]
      obtain ⟨htf, htr⟩ := tens_exact i (by omega)
      have hts := tens_sign_false i (by omega)
      have hdiv_eq : X0 / pow10Q (i : Int) = X0 * pow10Q (-(i : Int)) := by
        rw [Rat.div_def, pow10Q_neg]
      have hlo : pw (-1022) ≤ 1 / 4 * (X0 / pow10Q (i : Int)) := by
        rw [hdiv_eq]
        have h3 : pw (-1022) ≤ 1 / 4 * pw (-50) := by
          rw [show (1 / 4 : Rat) = pw (-2) by decide +kernel, ← pw_add]; exact pw_le (by decide)
        exact Rat.le_trans h3 (Rat.mul_le_mul_of_nonneg_left hX1_lo50 (by decide +kernel : (0 : Rat) ≤ 1 / 4))
      have hhi : 4 * (X0 / pow10Q (i : Int)) < overflowLimit := by
        rw [hdiv_eq]
        have h2 : ((10 ^ 16 : Nat) : Rat) ≤ pw 54 := by
          rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]
          exact Rat.natCast_le_natCast.2 pow10_16_le_pow2_54
        have h3 : 4 * pw 54 = pw 56 := by
          rw [show (56 : Int) = 2 + 54 by decide, pw_add, show pw 2 = 4 by decide +kernel]
        have h4 := pw_le_overflowLimit (e := 56) (by decide)
        have h5 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans hX1_hi h2) (by decide : (0 : Rat) ≤ 4)
        rw [h3] at h5
        exact rat_lt_of_le_of_lt h5 h4
      obtain ⟨hdf, hds, hdl, hdh⟩ := div_ten_rel_step (c := 12) (d := 0) hf hs hX0p (pow10Q_pos (i : Int))
        (by decide) (by decide) (by decide +kernel) hrv_l hrv_h htf hts
        (by rw [htr, pow10Q_natCast, Rat.zero_mul, show (1 : Rat) - 0 = 1 by decide +kernel, Rat.one_mul]; exact Rat.le_refl)
        (by rw [htr, pow10Q_natCast, Rat.zero_mul, Rat.add_zero, Rat.one_mul]; exact Rat.le_refl)
        hlo hhi
      rw [hdiv_eq] at hdl hdh
      have hP : 0 ≤ X0 * pow10Q (-(i : Int)) := Rat.mul_nonneg hX0nn (Rat.le_of_lt (pow10Q_pos (-(i : Int))))
      have hc1 : 1 - 14 * pw (-53) ≤ 1 - (12 + 0 + 17 / 16) * pw (-53) := one_sub_pw53_mono (by decide +kernel)
      have hc2 : 1 + (12 + 0 + 17 / 16) * pw (-53) ≤ 1 + 14 * pw (-53) := one_add_pw53_mono (by decide +kernel)
      exact ⟨hdf, hds,
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc1 hP) hdl,
        Rat.le_trans hdh (Rat.mul_le_mul_of_nonneg_right hc2 hP)⟩
    · have hiz : i = 0 := by
        cases hc : (i != 0)
        · exact bne_eq_false_iff_eq.1 hc
        · exact absurd hc hi0
      rw [ite_eq_right hi0, hiz, show -((0 : Nat) : Int) = 0 from rfl, pow10Q_zero, Rat.mul_one]
      have hc1 : 1 - 14 * pw (-53) ≤ 1 - 12 * pw (-53) := one_sub_pw53_mono (by decide)
      have hc2 : 1 + 12 * pw (-53) ≤ 1 + 14 * pw (-53) := one_add_pw53_mono (by decide)
      exact ⟨hf, hs,
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc1 hX0nn) hrv_l,
        Rat.le_trans hrv_h (Rat.mul_le_mul_of_nonneg_right hc2 hX0nn)⟩
  let rv1 := if i != 0 then F64.div rv0 (tens i) else rv0
  change rv1.isFinite = true ∧ rv1.sign = false ∧
    (1 - 14 * pw (-53)) * (X0 * pow10Q (-(i : Int))) ≤ rv1.toRat ∧
    rv1.toRat ≤ (1 + 14 * pw (-53)) * (X0 * pow10Q (-(i : Int))) at hstep1
  change match (if e1 == 0 then pure (rv1, 0) else if 32 ≤ e1 then throw StrtodExit.undfl else _) with
    | Except.ok (rv, scale) => _ | Except.error StrtodExit.undfl => _ | Except.error _ => _
  by_cases he1z : (e1 == 0) = true
  · simp only [he1z, ↓reduceIte]
    have he1_eq : e1 = 0 := by simpa using he1z
    have hV_eq : V_t = X0 * pow10Q (-(i : Int)) := by
      have : e0 = i := by omega
      dsimp only [X0]; rw [← this, Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one]
    have hlo_v : pw (-51) ≤ rv1.toRat := by
      have hhalf : (1 / 2 : Rat) ≤ 1 - 14 * pw (-53) := half_le_one_sub_pw53 (by decide)
      rw [show (-51 : Int) = -1 + -50 by decide, pw_add, show pw (-1) = 1 / 2 by decide +kernel]
      have ha := Rat.mul_le_mul_of_nonneg_left hX1_lo50 (by decide +kernel : (0 : Rat) ≤ 1 / 2)
      have hb := Rat.mul_le_mul_of_nonneg_right hhalf (Rat.le_of_lt (rat_lt_of_lt_of_le (pw_pos (-50)) hX1_lo50))
      exact Rat.le_trans ha (Rat.le_trans hb hstep1.2.2.1)
    have hhi_v : rv1.toRat < pw 56 := by
      have h1 : X0 * pow10Q (-(i : Int)) ≤ pw 54 := by
        have hb : ((10 ^ 16 : Nat) : Rat) ≤ pw 54 := by
          rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]
          exact Rat.natCast_le_natCast.2 pow10_16_le_pow2_54
        exact Rat.le_trans hX1_hi hb
      have htwo : 1 + 14 * pw (-53) ≤ 2 := one_add_pw53_le_two (by decide)
      have h4 : 2 * pw 54 < pw 56 := by
        have := pw_lt (show (55 : Int) < 56 by decide)
        rw [show (55 : Int) = 1 + 54 by decide, pw_add, pw_one] at this; exact this
      have ha := Rat.mul_le_mul_of_nonneg_right htwo (Rat.le_of_lt (rat_lt_of_lt_of_le (pw_pos (-50)) hX1_lo50))
      have hb := Rat.mul_le_mul_of_nonneg_left h1 (by decide : (0 : Rat) ≤ 2)
      exact rat_lt_of_le_of_lt (Rat.le_trans hstep1.2.2.2 (Rat.le_trans ha hb)) h4
    have hbe := bexp_bounds_of_toRat hstep1.1 hstep1.2.1 hlo_v hhi_v (by decide)
    have hne0 : rv1 ≠ d0 := by
      intro hc; rw [hc, show d0.toRat = 0 by decide +kernel] at hlo_v
      exact Rat.not_lt.2 hlo_v (pw_pos (-51))
    refine ⟨⟨⟨hstep1.1, hstep1.2.1, Or.inl ⟨rfl, by omega⟩⟩, hne0, Or.inl ?_⟩, by omega⟩
    exact rel_err_to_sulp (c := 14) hstep1.1 hstep1.2.1 (by omega) (Or.inl rfl) (by decide) (by decide)
      (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one]; exact rat_lt_of_lt_of_le (pow10Q_pos _) hVlo)
      (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, hV_eq]; exact hstep1.2.2.1)
      (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, hV_eq]; exact hstep1.2.2.2)
  · simp only [he1z, Bool.false_eq_true, ↓reduceIte]
    have he1_pos : 1 ≤ e1 := by
      cases hc : (e1 == 0)
      · have hne : e1 ≠ 0 := beq_eq_false_iff_ne.1 hc; omega
      · exact absurd hc he1z
    by_cases h32 : 32 ≤ e1
    · simp only [h32, ↓reduceIte]
      apply ofRat_zero_of_le hV_nn
      have hVt_le : V_t ≤ pow10Q (-496) := by
        have h1 : pow10Q (-(e0 : Int)) ≤ pow10Q (-512) := pow10Q_le (by omega)
        have h2 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.natCast_nonneg : (0 : Rat) ≤ ((10 ^ 16 : Nat) : Rat))
        have h3 : ((10 ^ 16 : Nat) : Rat) * pow10Q (-512) = pow10Q (-496) := by
          rw [← pow10Q_natCast 16, ← pow10Q_add, show ((16 : Nat) : Int) + -512 = -496 by decide]
        rw [← h3]
        exact Rat.le_trans hVhi h2
      have hpow : pow10Q (-496) ≤ pw (-1076) := by
        rw [show (-496 : Int) = -((496 : Nat) : Int) from rfl, pow10Q_neg_natCast,
          show (-1076 : Int) = -((1076 : Nat) : Int) from rfl, pw_neg, pw_natCast]
        have hnat : 2 ^ 1076 ≤ 10 ^ 496 := by
          have h1 : 2 ^ 1076 ≤ 2 ^ 1088 := Nat.pow_le_pow_right (by decide) (by decide)
          have h2 : 2 ^ 1088 ≤ 10 ^ 340 := by
            have := pow2_pow_le (k := 68) (by decide : 2 ^ 16 ≤ 10 ^ 5)
            rwa [show 16 * 68 = 1088 by decide, show 5 * 68 = 340 by decide] at this
          have h3 : 10 ^ 340 ≤ 10 ^ 496 := Nat.pow_le_pow_right (by decide) (by decide)
          exact Nat.le_trans h1 (Nat.le_trans h2 h3)
        exact rat_inv_le_of_le (natCast_pos' (Nat.two_pow_pos 1076)) (Rat.natCast_le_natCast.2 hnat)
      have h2m : (1 + pw (-56)) * pw (-1076) ≤ pw (-1075) := by
        have hle1 : 1 + pw (-56) ≤ 2 := by
          have h := rat_add_le_add (Rat.le_refl (a := (1 : Rat))) (show pw (-56) ≤ 1 by rw [← pw_zero]; exact pw_le (by decide))
          rwa [show (1 : Rat) + 1 = 2 by decide +kernel] at h
        have h2 : 2 * pw (-1076) = pw (-1075) := by
          rw [show (-1075 : Int) = -1076 + 1 by decide, pw_succ]
        rw [← h2]; exact Rat.mul_le_mul_of_nonneg_right hle1 (Rat.le_of_lt (pw_pos (-1076)))
      have h1 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans hVt_le hpow)
        (rat_add_nonneg (by decide : (0 : Rat) ≤ 1) (Rat.le_of_lt (pw_pos (-56))))
      exact Rat.le_trans hV_ub (Rat.le_trans h1 h2m)
    · simp only [h32, ↓reduceIte]
      have he1_le : e1 ≤ 31 := by omega
      have he0_le : e0 ≤ 511 := by omega
      let b0 := (e1 / 2 ^ 0) &&& 1 != 0
      let b1 := (e1 / 2 ^ 1) &&& 1 != 0
      let b2 := (e1 / 2 ^ 2) &&& 1 != 0
      let b3 := (e1 / 2 ^ 3) &&& 1 != 0
      let b4 := (e1 / 2 ^ 4) &&& 1 != 0
      have hb_sum : i + (if b0 then 16 else 0) + (if b1 then 32 else 0) +
          (if b2 then 64 else 0) + (if b3 then 128 else 0) + (if b4 then 256 else 0) = e0 := by
        have hbit : ∀ n : Nat, n < 32 →
            (if (n / 2 ^ 0) &&& 1 != 0 then 16 else 0) +
            (if (n / 2 ^ 1) &&& 1 != 0 then 32 else 0) +
            (if (n / 2 ^ 2) &&& 1 != 0 then 64 else 0) +
            (if (n / 2 ^ 3) &&& 1 != 0 then 128 else 0) +
            (if (n / 2 ^ 4) &&& 1 != 0 then 256 else 0) = 16 * n := by decide
        have h := hbit e1 (by omega)
        dsimp only [b0, b1, b2, b3, b4]; omega
      have hlo_sub : ∀ (m : Nat), m ≤ 255 → pw (-850) ≤ X0 * pow10Q (-(m : Int)) := by
        intro m hm
        have h1 : pow10Q (-255) ≤ pow10Q (-(m : Int)) := pow10Q_le (by omega)
        have h2 := Rat.mul_le_mul_of_nonneg_right hX0lo (Rat.le_of_lt (pow10Q_pos (-(m : Int))))
        rw [Rat.one_mul] at h2
        exact Rat.le_trans pow10_neg255_ge_pw (Rat.le_trans h1 h2)
      have hX1_hi : X0 * pow10Q (-(i : Int)) ≤ ((10 ^ 16 : Nat) : Rat) := by
        have h1 := Rat.mul_le_mul_of_nonneg_left (show pow10Q (-(i : Int)) ≤ 1 by
          rw [← pow10Q_zero]; exact pow10Q_le (by omega)) (Rat.le_of_lt hX0p)
        rw [Rat.mul_one] at h1
        exact Rat.le_trans h1 hX0hi
      let f0 := if (e1 / 2 ^ 0) &&& 1 != 0 then F64.mul rv1 (tinytens 0) else rv1
      let X_0 := if (e1 / 2 ^ 0) &&& 1 != 0 then X0 * pow10Q (-(i : Int)) * pow10Q (-((16 * 2 ^ 0 : Nat) : Int)) else X0 * pow10Q (-(i : Int))
      have hX_0_eq : X_0 = X0 * pow10Q (-((i + (if b0 then 16 else 0) : Nat) : Int)) := by
        dsimp only [X_0, b0]; split
        · rw [Rat.mul_assoc, ← pow10Q_add]; congr 2; omega
        · simp
      have hs0 := scaleDown_bit_step (e1 := e1) (j := 0) (by decide) hstep1.1 hstep1.2.1
        (hlo_sub i (by omega)) hX1_hi (by decide) (by decide) hstep1.2.2.1 hstep1.2.2.2
        (fun _ => by
          rw [Rat.mul_assoc, ← pow10Q_add, show -(i : Int) + -((16 * 2 ^ 0 : Nat) : Int) = -((i + 16 : Nat) : Int) by omega]
          exact hlo_sub (i + 16) (by omega))
      let f1 := if (e1 / 2 ^ 1) &&& 1 != 0 then F64.mul f0 (tinytens 1) else f0
      let X_1 := if (e1 / 2 ^ 1) &&& 1 != 0 then X_0 * pow10Q (-((16 * 2 ^ 1 : Nat) : Int)) else X_0
      have hX_1_eq : X_1 = X0 * pow10Q (-((i + (if b0 then 16 else 0) + (if b1 then 32 else 0) : Nat) : Int)) := by
        dsimp only [X_1, b1]; rw [hX_0_eq]; split
        · rw [Rat.mul_assoc, ← pow10Q_add]; congr 2; omega
        · simp
      have hs1 := scaleDown_bit_step (e1 := e1) (j := 1) (by decide) hs0.1 hs0.2.1
        hs0.2.2.1 hs0.2.2.2.1 (by decide +kernel) (by decide +kernel) hs0.2.2.2.2.1 hs0.2.2.2.2.2
        (fun _ => by
          change pw (-850) ≤ X_0 * pow10Q (-((16 * 2 ^ 1 : Nat) : Int))
          rw [hX_0_eq, Rat.mul_assoc, ← pow10Q_add,
            show -((i + (if b0 then 16 else 0) : Nat) : Int) + -((16 * 2 ^ 1 : Nat) : Int) =
              -((i + (if b0 then 16 else 0) + 32 : Nat) : Int) by omega]
          exact hlo_sub _ (by split <;> omega))
      let f2 := if (e1 / 2 ^ 2) &&& 1 != 0 then F64.mul f1 (tinytens 2) else f1
      let X_2 := if (e1 / 2 ^ 2) &&& 1 != 0 then X_1 * pow10Q (-((16 * 2 ^ 2 : Nat) : Int)) else X_1
      have hX_2_eq : X_2 = X0 * pow10Q (-((i + (if b0 then 16 else 0) + (if b1 then 32 else 0) + (if b2 then 64 else 0) : Nat) : Int)) := by
        dsimp only [X_2, b2]; rw [hX_1_eq]; split
        · rw [Rat.mul_assoc, ← pow10Q_add]; congr 2; omega
        · simp
      have hs2 := scaleDown_bit_step (e1 := e1) (j := 2) (by decide) hs1.1 hs1.2.1
        hs1.2.2.1 hs1.2.2.2.1 (by decide +kernel) (by decide +kernel) hs1.2.2.2.2.1 hs1.2.2.2.2.2
        (fun _ => by
          change pw (-850) ≤ X_1 * pow10Q (-((16 * 2 ^ 2 : Nat) : Int))
          rw [hX_1_eq, Rat.mul_assoc, ← pow10Q_add,
            show -((i + (if b0 then 16 else 0) + (if b1 then 32 else 0) : Nat) : Int) + -((16 * 2 ^ 2 : Nat) : Int) =
              -((i + (if b0 then 16 else 0) + (if b1 then 32 else 0) + 64 : Nat) : Int) by omega]
          exact hlo_sub _ (by split <;> split <;> omega))
      let f3 := if (e1 / 2 ^ 3) &&& 1 != 0 then F64.mul f2 (tinytens 3) else f2
      let X_3 := if (e1 / 2 ^ 3) &&& 1 != 0 then X_2 * pow10Q (-((16 * 2 ^ 3 : Nat) : Int)) else X_2
      have hX_3_eq : X_3 = X0 * pow10Q (-((i + (if b0 then 16 else 0) + (if b1 then 32 else 0) + (if b2 then 64 else 0) + (if b3 then 128 else 0) : Nat) : Int)) := by
        dsimp only [X_3, b3]; rw [hX_2_eq]; split
        · rw [Rat.mul_assoc, ← pow10Q_add]; congr 2; omega
        · simp
      have hs3 := scaleDown_bit_step (e1 := e1) (j := 3) (by decide) hs2.1 hs2.2.1
        hs2.2.2.1 hs2.2.2.2.1 (by decide +kernel) (by decide +kernel) hs2.2.2.2.2.1 hs2.2.2.2.2.2
        (fun _ => by
          change pw (-850) ≤ X_2 * pow10Q (-((16 * 2 ^ 3 : Nat) : Int))
          rw [hX_2_eq, Rat.mul_assoc, ← pow10Q_add,
            show -((i + (if b0 then 16 else 0) + (if b1 then 32 else 0) + (if b2 then 64 else 0) : Nat) : Int) + -((16 * 2 ^ 3 : Nat) : Int) =
              -((i + (if b0 then 16 else 0) + (if b1 then 32 else 0) + (if b2 then 64 else 0) + 128 : Nat) : Int) by omega]
          exact hlo_sub _ (by split <;> split <;> split <;> omega))
      have hc26 : (((14 + 3) + 3) + 3) + 3 = (26 : Rat) := by decide +kernel
      rw [hc26] at hs3
      have hscale_iff : (e1 &&& 16 != 0) = b4 := by
        have h1 : e1 &&& 16 = if 16 ≤ e1 then 16 else 0 := by
          have : e1 < 32 := by omega
          have hbit : ∀ n : Nat, n < 32 → (n &&& 16) = if 16 ≤ n then 16 else 0 := by decide
          exact hbit e1 this
        have h2 : (e1 / 2 ^ 4) &&& 1 = if 16 ≤ e1 then 1 else 0 := by
          have : e1 < 32 := by omega
          have hbit : ∀ n : Nat, n < 32 → ((n / 16) &&& 1) = if 16 ≤ n then 1 else 0 := by decide
          exact hbit e1 this
        dsimp only [b4]; rw [h1, h2]; split <;> decide
      by_cases hb4 : b4 = true
      · have hsc_eq : (if e1 &&& 16 != 0 then 2 * P else 0) = 106 := by rw [hscale_iff, hb4]; decide
        have hf4_eq : (if (e1 / 2 ^ 4) &&& 1 != 0 then F64.mul f3 (tinytens 4) else f3) = F64.mul f3 (tinytens 4) := by
          change (if b4 = true then _ else _) = _; rw [hb4]; rfl
        have hX4_eq : X_3 * (pw 106 * pow10Q (-256)) = V_t * pw 106 := by
          rw [hX_3_eq]
          have he : i + (if b0 then 16 else 0) + (if b1 then 32 else 0) +
              (if b2 then 64 else 0) + (if b3 then 128 else 0) + 256 = e0 := by
            simpa only [hb4, ↓reduceIte] using hb_sum
          dsimp only [X0]
          have h1 : pow10Q (-((i + (if b0 then 16 else 0) + (if b1 then 32 else 0) +
              (if b2 then 64 else 0) + (if b3 then 128 else 0) : Nat) : Int)) * pow10Q (-256) =
              pow10Q (-(e0 : Int)) := by
            rw [← pow10Q_add]; congr 1; omega
          have h2 : V_t / pow10Q (-(e0 : Int)) * pow10Q (-(e0 : Int)) = V_t := by
            rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one]
          calc V_t / pow10Q (-(e0 : Int)) * pow10Q _ * (pw 106 * pow10Q (-256))
              = (V_t / pow10Q (-(e0 : Int)) * (pow10Q _ * pow10Q (-256))) * pw 106 := by
                  rw [Rat.mul_comm (pw 106), ← Rat.mul_assoc, Rat.mul_assoc (V_t / _)]
            _ = V_t * pw 106 := by rw [h1, h2]
        obtain ⟨ht4f, ht4s, ht4l, ht4h⟩ := tinytens_rel 4 (by decide)
        simp only [show ¬ (4 : Nat) < 4 by decide, ↓reduceIte] at ht4l ht4h
        have hX4_hi : V_t * pw 106 < pw (-600) := by
          have h1 : X_3 * (pw 106 * pow10Q (-256)) ≤ ((10 ^ 16 : Nat) : Rat) * (pw 106 * pow10Q (-256)) :=
            Rat.mul_le_mul_of_nonneg_right hs3.2.2.2.1 (Rat.mul_nonneg (Rat.le_of_lt (pw_pos _)) (Rat.le_of_lt (pow10Q_pos _)))
          have h2 : ((10 ^ 16 : Nat) : Rat) * pow10Q (-256) = pow10Q (-240) := by
            rw [← pow10Q_natCast 16, ← pow10Q_add, show ((16 : Nat) : Int) + -256 = -240 by decide]
          have h3 : pow10Q (-240) ≤ pw (-768) := by
            rw [show (-240 : Int) = -((240 : Nat) : Int) from rfl, pow10Q_neg_natCast,
              show (-768 : Int) = -((768 : Nat) : Int) from rfl, pw_neg, pw_natCast]
            have hnat : 2 ^ 768 ≤ 10 ^ 240 := by
              have := pow2_pow_le (k := 48) (by decide : 2 ^ 16 ≤ 10 ^ 5)
              rwa [show 16 * 48 = 768 by decide, show 5 * 48 = 240 by decide] at this
            exact rat_inv_le_of_le (natCast_pos' (Nat.two_pow_pos 768)) (Rat.natCast_le_natCast.2 hnat)
          have h4 : pw 106 * pw (-768) = pw (-662) := by
            rw [← pw_add, show (106 : Int) + -768 = -662 by decide]
          have h5 := pw_lt (show (-662 : Int) < -600 by decide)
          rw [hX4_eq] at h1
          have h6 := Rat.mul_le_mul_of_nonneg_left h3 (Rat.le_of_lt (pw_pos 106))
          have h7 : ((10 ^ 16 : Nat) : Rat) * (pw 106 * pow10Q (-256)) = pw 106 * (((10 ^ 16 : Nat) : Rat) * pow10Q (-256)) := by
            rw [Rat.mul_comm (pw 106), ← Rat.mul_assoc, Rat.mul_comm _ (pw 106)]
          rw [h7, h2] at h1
          exact rat_lt_of_le_of_lt (Rat.le_trans h1 (h4 ▸ h6)) h5
        have hX3p : 0 < X_3 := rat_lt_of_lt_of_le (pw_pos (-850)) hs3.2.2.1
        have hT4p : 0 < pw 106 * pow10Q (-256) := Rat.mul_pos (pw_pos 106) (pow10Q_pos (-256))
        have hX4p : 0 < V_t * pw 106 := by rw [← hX4_eq]; exact Rat.mul_pos hX3p hT4p
        let rv2 := F64.mul f3 (tinytens 4)
        have hrv2_f_s_b : rv2.isFinite = true ∧ rv2.sign = false ∧ rv2.bexp ≤ 1000 ∧
            (V_t * pw 106 < pw (-970) → rv2.toRat ≤ pw (-968)) ∧
            (pw (-970) ≤ V_t * pw 106 →
              (1 - 29 * pw (-53)) * (V_t * pw 106) ≤ rv2.toRat ∧
              rv2.toRat ≤ (1 + 29 * pw (-53)) * (V_t * pw 106)) := by
          by_cases htiny : V_t * pw 106 < pw (-970)
          · have hprod_pos : 0 < f3.toRat * (tinytens 4).toRat := by
              have h1m26 : (0 : Rat) < 1 - 26 * pw (-53) :=
                rat_lt_of_lt_of_le (by decide +kernel : (0 : Rat) < 1 / 2) (half_le_one_sub_pw53 (by decide))
              have h1m1 : (0 : Rat) < 1 - pw (-53) := by
                have h := half_le_one_sub_pw53 (c := 1) (by decide); rw [Rat.one_mul] at h
                exact rat_lt_of_lt_of_le (by decide +kernel : (0 : Rat) < 1 / 2) h
              have hf3p : 0 < f3.toRat := rat_lt_of_lt_of_le (Rat.mul_pos h1m26 hX3p) hs3.2.2.2.2.1
              have ht4p : 0 < (tinytens 4).toRat := rat_lt_of_lt_of_le (Rat.mul_pos h1m1 hT4p) ht4l
              exact Rat.mul_pos hf3p ht4p
            have hprod_le : f3.toRat * (tinytens 4).toRat ≤ pw (-968) := by
              have h2a : (1 + 26 * pw (-53) : Rat) ≤ 2 := one_add_pw53_le_two (by decide)
              have h2b : (1 + pw (-53) : Rat) ≤ 2 := by
                have h := one_add_pw53_le_two (c := 1) (by decide); rwa [Rat.one_mul] at h
              have hf3u : f3.toRat ≤ 2 * X_3 :=
                Rat.le_trans hs3.2.2.2.2.2 (Rat.mul_le_mul_of_nonneg_right h2a (Rat.le_of_lt hX3p))
              have ht4u : (tinytens 4).toRat ≤ 2 * (pw 106 * pow10Q (-256)) :=
                Rat.le_trans ht4h (Rat.mul_le_mul_of_nonneg_right h2b (Rat.le_of_lt hT4p))
              have hpr : f3.toRat * (tinytens 4).toRat ≤ 4 * (V_t * pw 106) := by
                have hf3nn : 0 ≤ f3.toRat :=
                  Rat.le_of_lt (rat_lt_of_lt_of_le (Rat.mul_pos
                    (rat_lt_of_lt_of_le (by decide +kernel : (0 : Rat) < 1 / 2) (half_le_one_sub_pw53 (by decide))) hX3p) hs3.2.2.2.2.1)
                calc f3.toRat * (tinytens 4).toRat
                    ≤ f3.toRat * (2 * (pw 106 * pow10Q (-256))) := Rat.mul_le_mul_of_nonneg_left ht4u hf3nn
                  _ ≤ (2 * X_3) * (2 * (pw 106 * pow10Q (-256))) :=
                      Rat.mul_le_mul_of_nonneg_right hf3u (Rat.mul_nonneg (by decide) (Rat.le_of_lt hT4p))
                  _ = 4 * (V_t * pw 106) := by
                      rw [← hX4_eq, Rat.mul_assoc, Rat.mul_comm X_3, Rat.mul_assoc,
                        ← Rat.mul_assoc (2 : Rat) 2, show (2 : Rat) * 2 = 4 by decide +kernel,
                        Rat.mul_comm (pw 106 * pow10Q (-256)) X_3]
              have h4p : 4 * pw (-970) = pw (-968) := by
                rw [show (-968 : Int) = 2 + -970 by decide, pw_add, show pw 2 = 4 by decide +kernel]
              exact Rat.le_trans hpr (h4p ▸ Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt htiny) (by decide : (0 : Rat) ≤ 4))
            have hlim : Rat.abs (f3.toRat * (tinytens 4).toRat) < overflowLimit := by
              rw [abs_of_nonneg (Rat.le_of_lt hprod_pos)]
              have h1 := pw_le (show (-968 : Int) ≤ 0 by decide)
              have h2 := pw_le_overflowLimit (e := 0) (by decide)
              exact rat_lt_of_le_of_lt (Rat.le_trans hprod_le h1) h2
            have hrv2_eq : rv2 = ofRat (f3.toRat * (tinytens 4).toRat) := by
              dsimp only [rv2]; rw [mul_of_finite hs3.1 ht4f, ite_eq_right (Rat.ne_of_gt hprod_pos)]
            have h2f : rv2.isFinite = true := by rw [hrv2_eq]; exact (ofRat_isFinite _).2 hlim
            have h2s : rv2.sign = false := by rw [hrv2_eq]; exact ofRat_nonneg_sign_false (Rat.le_of_lt hprod_pos)
            have h2le : rv2.toRat ≤ pw (-968) := by
              rw [hrv2_eq]
              have hrep : Rep binary64 (pw (-968)) := ⟨1, -968, by decide, by decide, Or.inl (by simp)⟩
              exact ofRat_le_of_rep' hrep hprod_le (by rw [← hrv2_eq]; exact h2f)
            have h2b : rv2.bexp ≤ 1000 := by
              by_cases hb0 : rv2.bexp = 0
              · omega
              · have hm52 : 2 ^ 52 ≤ rv2.mant := by unfold F64.mant; rw [ite_eq_right hb0]; omega
                have hge : pw (rv2.lsbExp + 52) ≤ rv2.toRat := by
                  rw [toRat_of_finite h2f, h2s, ite_eq_right (by decide), pw_add,
                    show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw rv2.lsbExp)]
                  exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm52) (Rat.le_of_lt (pw_pos _))
                apply Classical.byContradiction; intro hgt
                have hlt := pw_lt (show (-968 : Int) < rv2.lsbExp + 52 by unfold F64.lsbExp; omega)
                exact Rat.not_le.2 hlt (Rat.le_trans hge h2le)
            exact ⟨h2f, h2s, h2b, fun _ => h2le, fun h => absurd h (Rat.not_le.2 htiny)⟩
          · have hge970 : pw (-970) ≤ V_t * pw 106 := Rat.not_lt.1 htiny
            have hlo : pw (-1022) ≤ 1 / 4 * (X_3 * (pw 106 * pow10Q (-256))) := by
              rw [hX4_eq]
              have h1 : pw (-1022) ≤ 1 / 4 * pw (-970) := by
                rw [show (1 / 4 : Rat) = pw (-2) by decide +kernel, ← pw_add]; exact pw_le (by decide)
              exact Rat.le_trans h1 (Rat.mul_le_mul_of_nonneg_left hge970 (by decide +kernel : (0 : Rat) ≤ 1 / 4))
            have hhi : 4 * (X_3 * (pw 106 * pow10Q (-256))) < overflowLimit := by
              rw [hX4_eq]
              have h1 : 4 * pw (-600) = pw (-598) := by
                rw [show (-598 : Int) = 2 + -600 by decide, pw_add, show pw 2 = 4 by decide +kernel]
              have h2 := pw_le (show (-598 : Int) ≤ 0 by decide)
              have h3 := pw_le_overflowLimit (e := 0) (by decide)
              have h4 := Rat.mul_lt_mul_of_pos_left hX4_hi (by decide : (0 : Rat) < 4)
              rw [h1] at h4
              exact rat_lt_trans (rat_lt_of_lt_of_le h4 h2) h3
            obtain ⟨hmf, hms, hml, hmh⟩ := mul_rel_step' (c := 26) (d := 1) hs3.1 hs3.2.1 hX3p hT4p
              (by decide) (by decide) (by decide +kernel) hs3.2.2.2.2.1 hs3.2.2.2.2.2
              ht4f ht4s (by simpa using ht4l) (by simpa using ht4h) hlo hhi
            rw [hX4_eq] at hml hmh
            have h2l : (1 - 29 * pw (-53)) * (V_t * pw 106) ≤ rv2.toRat := by
              have hc : (1 - 29 * pw (-53) : Rat) ≤ 1 - (26 + 1 + 17 / 16) * pw (-53) := one_sub_pw53_mono (by decide +kernel)
              exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt hX4p)) hml
            have h2h : rv2.toRat ≤ (1 + 29 * pw (-53)) * (V_t * pw 106) := by
              have hc : (1 + (26 + 1 + 17 / 16) * pw (-53) : Rat) ≤ 1 + 29 * pw (-53) := one_add_pw53_mono (by decide +kernel)
              exact Rat.le_trans hmh (Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt hX4p))
            have h2lo_b : pw (-971) ≤ rv2.toRat := by
              have hh : (1 / 2 : Rat) ≤ 1 - 29 * pw (-53) := half_le_one_sub_pw53 (by decide)
              rw [show (-971 : Int) = -1 + -970 by decide, pw_add, show pw (-1) = 1 / 2 by decide +kernel]
              have ha := Rat.mul_le_mul_of_nonneg_left hge970 (by decide +kernel : (0 : Rat) ≤ 1 / 2)
              have hb := Rat.mul_le_mul_of_nonneg_right hh (Rat.le_of_lt hX4p)
              exact Rat.le_trans ha (Rat.le_trans hb h2l)
            have h2hi_b : rv2.toRat < pw (-598) := by
              have h2 : (1 + 29 * pw (-53) : Rat) ≤ 2 := one_add_pw53_le_two (by decide)
              have h3 : 2 * pw (-600) < pw (-598) := by
                have := pw_lt (show (-599 : Int) < -598 by decide)
                rw [show (-599 : Int) = 1 + -600 by decide, pw_add, pw_one] at this; exact this
              have ha := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt hX4p)
              have hb := Rat.mul_lt_mul_of_pos_left hX4_hi (by decide : (0 : Rat) < 2)
              exact rat_lt_trans (rat_lt_of_le_of_lt (Rat.le_trans h2h ha) hb) h3
            have hbe := bexp_bounds_of_toRat hmf hms h2lo_b h2hi_b (by decide)
            have hbe_hi : rv2.bexp ≤ 1000 := by have : rv2.bexp < (-598 + 1023).toNat := hbe.2; omega
            exact ⟨hmf, hms, hbe_hi, fun h => absurd h htiny, fun _ => ⟨h2l, h2h⟩⟩
        have hmask := scaleDown_mask_spec hrv2_f_s_b.1 hrv2_f_s_b.2.1 hrv2_f_s_b.2.2.1
        dsimp only at hmask
        obtain ⟨h3f, h3s, h3blo, h3bhi, h3ne, h3dvd, h3_54, h3_mid, h3_hi⟩ := hmask
        let rv3 := if decide ((word0 rv2 &&& Exp_mask) / 2 ^ Exp_shift < 2 * P + 1) then
          let j := 2 * P + 1 - (word0 rv2 &&& Exp_mask) / 2 ^ Exp_shift
          if 32 ≤ j then
            let r := setWord1 rv2 0
            if 53 ≤ j then setWord0 r ((P + 2) * Exp_msk1)
            else setWord0 r (word0 r &&& ((0xffffffff * 2 ^ (j - 32)) % 2 ^ 32))
          else setWord1 rv2 (word1 rv2 &&& ((0xffffffff * 2 ^ j) % 2 ^ 32))
        else rv2
        have h3s' : rv3.sign = false := h3s
        have h3ne' : rv3 ≠ d0 := h3ne
        have h3nz : rv3.isZero = false := by
          cases hc : rv3.isZero
          · rfl
          · exfalso; exact h3ne' (by rw [eq_zero_of_isZero hc, h3s']; rfl)
        have hfold_rv2 :
            List.foldl (fun rv j => if (e1 / 2 ^ j) &&& 1 != 0 then F64.mul rv (tinytens j) else rv)
              rv1 (List.range 5) = rv2 := by
          change (if (e1 / 2 ^ 4) &&& 1 != 0 then F64.mul f3 (tinytens 4) else f3) = rv2
          exact hf4_eq
        have hstep_match :
            (if rv3.isZero then throw StrtodExit.undfl else pure (rv3, 106) : Except StrtodExit (F64 × Nat)) =
            Except.ok (rv3, 106) := by
          rw [h3nz]; rfl
        rw [hfold_rv2, hsc_eq]
        simp only [show (106 != 0) = true by decide, Bool.true_and]
        change match (if rv3.isZero then throw StrtodExit.undfl else pure (rv3, 106) : Except StrtodExit (F64 × Nat)) with
          | Except.ok (rv, scale) => _ | Except.error StrtodExit.undfl => _ | Except.error _ => _
        rw [hstep_match]
        refine ⟨⟨⟨h3f, h3s, Or.inr ⟨rfl, Or.inr ⟨h3blo, h3bhi, h3dvd⟩⟩⟩, h3ne, Or.inl ?_⟩, he0_le⟩
        have hhp29 : (1 / 2 : Rat) ≤ 1 - 29 * pw (-53) := half_le_one_sub_pw53 (by decide)
        have habs_le : ∀ {a b c : Rat}, -c ≤ a - b → a - b ≤ c → Rat.abs (a - b) ≤ c := by
          intro a b c h1 h2; rw [abs_eq_ite]; split
          · have h := Rat.neg_le_neg h1; rwa [Rat.neg_neg] at h
          · exact h2
        by_cases h54 : rv2.bexp ≤ 54
        · have h3_eq : rv3 = mkWords (55 * Exp_msk1) 0 := h3_54 h54
          have h3b55 : rv3.bexp = 55 := by rw [h3_eq]; exact mkWords_55_facts.2.2.1
          have h3t : rv3.toRat = pw (-968) := by rw [h3_eq]; exact mkWords_55_facts.2.2.2.2.2.2
          rw [sulp_toRat_of_scale106_sub h3s' (by omega), h3t]
          have h2_lt : rv2.toRat < pw (-968) := by
            rw [toRat_of_finite hrv2_f_s_b.1, hrv2_f_s_b.2.1, ite_eq_right (by decide)]
            have hm_lt : (rv2.mant : Rat) < pw 53 := by
              rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
              exact Rat.natCast_lt_natCast.2 (mant_lt rv2)
            have hle_e : rv2.lsbExp ≤ -1021 := by unfold F64.lsbExp; omega
            have h1 := Rat.mul_lt_mul_of_pos_right hm_lt (pw_pos rv2.lsbExp)
            rw [← pw_add] at h1
            exact rat_lt_of_lt_of_le h1 (pw_le (by omega))
          have hX4_le : V_t * pw 106 ≤ 2 * pw (-968) := by
            by_cases ht : V_t * pw 106 < pw (-970)
            · have h970 := pw_le (show (-970 : Int) ≤ -968 by decide)
              have h1 := Rat.le_trans (Rat.le_of_lt ht) h970
              have h2 : 1 * pw (-968) ≤ 2 * pw (-968) := Rat.mul_le_mul_of_nonneg_right (by decide) (Rat.le_of_lt (pw_pos (-968)))
              rw [Rat.one_mul] at h2
              exact Rat.le_trans h1 h2
            · have h2l := (hrv2_f_s_b.2.2.2.2 (Rat.not_lt.1 ht)).1
              have h1 := Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hhp29 (Rat.le_of_lt hX4p)) (Rat.le_trans h2l (Rat.le_of_lt h2_lt))
              have h2 := Rat.mul_le_mul_of_nonneg_left h1 (by decide : (0 : Rat) ≤ 2)
              rw [← Rat.mul_assoc, show (2 : Rat) * (1 / 2) = 1 by decide +kernel, Rat.one_mul] at h2
              exact h2
          have hp := Rat.le_of_lt (pw_pos (-968))
          apply habs_le
          · have h1 : -((64 : Rat) * pw (-968)) ≤ -(1 * pw (-968)) := Rat.neg_le_neg (Rat.mul_le_mul_of_nonneg_right (by decide) hp)
            have h2 : -(1 * pw (-968)) = pw (-968) - 2 * pw (-968) := by
              rw [show (2 : Rat) * pw (-968) = pw (-968) + pw (-968) by rw [show (2 : Rat) = 1 + 1 by decide +kernel, Rat.add_mul, Rat.one_mul],
                Rat.one_mul, Rat.sub_eq_add_neg, Rat.neg_add, ← Rat.add_assoc, Rat.add_neg_cancel, Rat.zero_add]
            have h3 : pw (-968) - 2 * pw (-968) ≤ pw (-968) - V_t * pw 106 := by
              rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]; exact rat_add_le_add Rat.le_refl (Rat.neg_le_neg hX4_le)
            exact Rat.le_trans h1 (h2 ▸ h3)
          · have h1 : pw (-968) - V_t * pw 106 ≤ pw (-968) := by
              rw [Rat.sub_eq_add_neg]; have := rat_add_le_add (a := pw (-968)) (c := -(V_t * pw 106)) (d := 0) Rat.le_refl
                (rat_neg_nonpos (Rat.le_of_lt hX4p))
              rwa [Rat.add_zero] at this
            have h2 : 1 * pw (-968) ≤ 64 * pw (-968) := Rat.mul_le_mul_of_nonneg_right (by decide) hp
            rw [Rat.one_mul] at h2
            exact Rat.le_trans h1 h2
        · by_cases h107 : rv2.bexp < 107
          · obtain ⟨h3b_eq, h3le2, h3diff⟩ := h3_mid (by omega) h107
            have h3b_eq' : rv3.bexp = rv2.bexp := h3b_eq
            have h3le2' : rv3.toRat ≤ rv2.toRat := h3le2
            have h3diff' : rv2.toRat - rv3.toRat < pw (-968) := h3diff
            rw [sulp_toRat_of_scale106_sub h3s' (by omega)]
            have h3nn : 0 ≤ rv3.toRat := by
              rw [toRat_of_finite h3f, h3s, ite_eq_right (by decide)]
              exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
            by_cases ht : V_t * pw 106 < pw (-970)
            · have h2le := hrv2_f_s_b.2.2.2.1 ht
              have h970_le := pw_le (show (-970 : Int) ≤ -968 by decide)
              have hp := Rat.le_of_lt (pw_pos (-968))
              have h3le : rv3.toRat ≤ pw (-968) := Rat.le_trans h3le2' h2le
              have hXle : V_t * pw 106 ≤ pw (-968) := Rat.le_trans (Rat.le_of_lt ht) h970_le
              apply habs_le
              · have h1 : -(64 * pw (-968)) ≤ -(1 * pw (-968)) := Rat.neg_le_neg (Rat.mul_le_mul_of_nonneg_right (by decide) hp)
                rw [Rat.one_mul] at h1
                have h2 : -pw (-968) ≤ rv3.toRat - V_t * pw 106 := by
                  rw [Rat.sub_eq_add_neg]
                  have := rat_add_le_add h3nn (Rat.neg_le_neg hXle); rwa [Rat.zero_add] at this
                exact Rat.le_trans h1 h2
              · have h1 : rv3.toRat - V_t * pw 106 ≤ pw (-968) := by
                  rw [Rat.sub_eq_add_neg]
                  have := rat_add_le_add h3le (rat_neg_nonpos (Rat.le_of_lt hX4p)); rwa [Rat.add_zero] at this
                have h2 : 1 * pw (-968) ≤ 64 * pw (-968) := Rat.mul_le_mul_of_nonneg_right (by decide) hp
                rw [Rat.one_mul] at h2
                exact Rat.le_trans h1 h2
            · obtain ⟨h2l, h2h⟩ := hrv2_f_s_b.2.2.2.2 (Rat.not_lt.1 ht)
              have h2_lt : rv2.toRat < pw (-916) := by
                rw [toRat_of_finite hrv2_f_s_b.1, hrv2_f_s_b.2.1, ite_eq_right (by decide)]
                have hm_lt : (rv2.mant : Rat) < pw 53 := by
                  rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
                  exact Rat.natCast_lt_natCast.2 (mant_lt rv2)
                have hle_e : rv2.lsbExp ≤ -969 := by unfold F64.lsbExp; omega
                have h1 := Rat.mul_lt_mul_of_pos_right hm_lt (pw_pos rv2.lsbExp)
                rw [← pw_add] at h1
                exact rat_lt_of_lt_of_le h1 (pw_le (by omega))
              have hX4_lt : V_t * pw 106 ≤ pw (-915) := by
                have h1 := Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hhp29 (Rat.le_of_lt hX4p)) (Rat.le_trans h2l (Rat.le_of_lt h2_lt))
                have h2 := Rat.mul_le_mul_of_nonneg_left h1 (by decide : (0 : Rat) ≤ 2)
                rw [← Rat.mul_assoc, show (2 : Rat) * (1 / 2) = 1 by decide +kernel, Rat.one_mul] at h2
                have h3 : 2 * pw (-916) = pw (-915) := by
                  rw [show (-915 : Int) = 1 + -916 by decide, pw_add, pw_one]
                rw [h3] at h2; exact h2
              have h2lo_e : -(29 * pw (-968)) ≤ rv2.toRat - V_t * pw 106 := by
                have h1 : -(29 * pw (-53) * (V_t * pw 106)) ≤ rv2.toRat - V_t * pw 106 := by
                  rw [rat_sub_mul, Rat.one_mul] at h2l
                  rw [Rat.sub_eq_add_neg] at h2l ⊢
                  have h := rat_add_le_add h2l (Rat.le_refl (a := -(V_t * pw 106)))
                  have he : V_t * pw 106 + -(29 * pw (-53) * (V_t * pw 106)) + -(V_t * pw 106) = -(29 * pw (-53) * (V_t * pw 106)) := by
                    rw [Rat.add_comm (V_t * pw 106), Rat.add_assoc, Rat.add_neg_cancel, Rat.add_zero]
                  rwa [he] at h
                have h2 := Rat.mul_le_mul_of_nonneg_left hX4_lt
                  (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 29) (Rat.le_of_lt (pw_pos (-53))))
                have h3 : 29 * pw (-53) * pw (-915) = 29 * pw (-968) := by
                  rw [Rat.mul_assoc, ← pw_add, show (-53 : Int) + -915 = -968 by decide]
                rw [h3] at h2
                exact Rat.le_trans (Rat.neg_le_neg h2) h1
              have h2hi_e : rv2.toRat - V_t * pw 106 ≤ 29 * pw (-968) := by
                have h1 : rv2.toRat - V_t * pw 106 ≤ 29 * pw (-53) * (V_t * pw 106) := by
                  rw [Rat.add_mul, Rat.one_mul] at h2h
                  rw [Rat.sub_eq_add_neg]
                  have h := rat_add_le_add h2h (Rat.le_refl (a := -(V_t * pw 106)))
                  have he : V_t * pw 106 + 29 * pw (-53) * (V_t * pw 106) + -(V_t * pw 106) = 29 * pw (-53) * (V_t * pw 106) := by
                    rw [Rat.add_comm (V_t * pw 106), Rat.add_assoc, Rat.add_neg_cancel, Rat.add_zero]
                  rwa [he] at h
                have h2 := Rat.mul_le_mul_of_nonneg_left hX4_lt
                  (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 29) (Rat.le_of_lt (pw_pos (-53))))
                have h3 : 29 * pw (-53) * pw (-915) = 29 * pw (-968) := by
                  rw [Rat.mul_assoc, ← pw_add, show (-53 : Int) + -915 = -968 by decide]
                rw [h3] at h2
                exact Rat.le_trans h1 h2
              have hp := Rat.le_of_lt (pw_pos (-968))
              apply habs_le
              · have hsplit : ∀ a b c : Rat, a - b = (c - b) - (c - a) := by intros; grind
                rw [hsplit rv3.toRat _ rv2.toRat, Rat.sub_eq_add_neg]
                have hsum := rat_add_le_add h2lo_e (Rat.neg_le_neg (Rat.le_of_lt h3diff'))
                have h30 : -(64 * pw (-968)) ≤ -(29 * pw (-968)) + -pw (-968) := by
                  rw [← Rat.neg_add, show 29 * pw (-968) + pw (-968) = 30 * pw (-968) by
                    rw [show (30 : Rat) = 29 + 1 by decide +kernel, Rat.add_mul, Rat.one_mul]]
                  exact Rat.neg_le_neg (Rat.mul_le_mul_of_nonneg_right (by decide) hp)
                exact Rat.le_trans h30 hsum
              · have hle : rv3.toRat - V_t * pw 106 ≤ rv2.toRat - V_t * pw 106 := by
                  rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]; exact rat_add_le_add h3le2' Rat.le_refl
                have h29 : 29 * pw (-968) ≤ 64 * pw (-968) := Rat.mul_le_mul_of_nonneg_right (by decide) hp
                exact Rat.le_trans hle (Rat.le_trans h2hi_e h29)
          · have hge107 : 107 ≤ rv2.bexp := by omega
            have h3_eq : rv3 = rv2 := h3_hi hge107
            have h2_ge : pw (-916) ≤ rv2.toRat := by
              rw [toRat_of_finite hrv2_f_s_b.1, hrv2_f_s_b.2.1, ite_eq_right (by decide)]
              have hm52 : 2 ^ 52 ≤ rv2.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
              calc pw (-916) = pw 52 * pw (-968) := by rw [← pw_add, show (52 : Int) + -968 = -916 by decide]
                _ ≤ (rv2.mant : Rat) * pw rv2.lsbExp := by
                    have hm52_q : pw 52 ≤ (rv2.mant : Rat) := by
                      rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]
                      exact Rat.natCast_le_natCast.2 hm52
                    have ha := Rat.mul_le_mul_of_nonneg_right hm52_q (Rat.le_of_lt (pw_pos (-968)))
                    have hb := Rat.mul_le_mul_of_nonneg_left
                      (pw_le (show (-968 : Int) ≤ rv2.lsbExp by unfold F64.lsbExp; omega))
                      (Rat.natCast_nonneg (a := rv2.mant))
                    exact Rat.le_trans ha hb
            have hnot_tiny : pw (-970) ≤ V_t * pw 106 := by
              apply Classical.byContradiction; intro hlt
              have h2le := hrv2_f_s_b.2.2.2.1 (Rat.not_le.1 hlt)
              have hlt' := pw_lt (show (-968 : Int) < -916 by decide)
              exact Rat.not_le.2 hlt' (Rat.le_trans h2_ge h2le)
            obtain ⟨h2l, h2h⟩ := hrv2_f_s_b.2.2.2.2 hnot_tiny
            rw [h3_eq]
            exact rel_err_to_sulp (c := 29) hrv2_f_s_b.1 hrv2_f_s_b.2.1 (by omega)
              (Or.inr ⟨rfl, hge107⟩) (by decide) (by decide) hX4p h2l h2h
      · have hb4f : b4 = false := Bool.eq_false_iff.2 hb4
        have hsc_eq : (if e1 &&& 16 != 0 then 2 * P else 0) = 0 := by rw [hscale_iff, hb4f]; decide
        have hf4_eq : (if (e1 / 2 ^ 4) &&& 1 != 0 then F64.mul f3 (tinytens 4) else f3) = f3 := by
          change (if b4 = true then _ else _) = _; rw [hb4f]; rfl
        have hX3_eq_Vt : X_3 = V_t := by
          rw [hX_3_eq]
          have he : i + (if b0 then 16 else 0) + (if b1 then 32 else 0) +
              (if b2 then 64 else 0) + (if b3 then 128 else 0) = e0 := by
            simpa only [hb4f, Bool.false_eq_true, ↓reduceIte, Nat.add_zero] using hb_sum
          rw [he]; dsimp only [X0]
          rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one]
        have hf3_lo : pw (-851) ≤ f3.toRat := by
          have hh : (1 / 2 : Rat) ≤ 1 - 26 * pw (-53) := half_le_one_sub_pw53 (by decide)
          rw [show (-851 : Int) = -1 + -850 by decide, pw_add, show pw (-1) = 1 / 2 by decide +kernel]
          have ha := Rat.mul_le_mul_of_nonneg_left hs3.2.2.1 (by decide +kernel : (0 : Rat) ≤ 1 / 2)
          have hb := Rat.mul_le_mul_of_nonneg_right hh (Rat.le_of_lt (rat_lt_of_lt_of_le (pw_pos (-850)) hs3.2.2.1))
          exact Rat.le_trans ha (Rat.le_trans hb hs3.2.2.2.2.1)
        have hf3_hi : f3.toRat < pw 56 := by
          have h2 : (1 + 26 * pw (-53) : Rat) ≤ 2 := one_add_pw53_le_two (by decide)
          have h1 : X_3 ≤ pw 54 := Rat.le_trans hs3.2.2.2.1 (by
            rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]
            exact Rat.natCast_le_natCast.2 pow10_16_le_pow2_54)
          have h4 : 2 * pw 54 < pw 56 := by
            have := pw_lt (show (55 : Int) < 56 by decide)
            rw [show (55 : Int) = 1 + 54 by decide, pw_add, pw_one] at this; exact this
          have ha := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt (rat_lt_of_lt_of_le (pw_pos (-850)) hs3.2.2.1))
          have hb := Rat.mul_le_mul_of_nonneg_left h1 (by decide : (0 : Rat) ≤ 2)
          exact rat_lt_of_le_of_lt (Rat.le_trans hs3.2.2.2.2.2 (Rat.le_trans ha hb)) h4
        have hbe3 := bexp_bounds_of_toRat hs3.1 hs3.2.1 hf3_lo hf3_hi (by decide)
        have hbe3_lo : 172 ≤ f3.bexp := hbe3.1
        have hf3_ne : f3 ≠ d0 := by
          intro hc; have := congrArg F64.bexp hc; rw [show d0.bexp = 0 by decide +kernel] at this; omega
        have hf3_nz : f3.isZero = false := by
          cases hc : f3.isZero
          · rfl
          · exfalso; exact hf3_ne (by rw [eq_zero_of_isZero hc, hs3.2.1]; rfl)
        have hfold_f3 :
            List.foldl (fun rv j => if (e1 / 2 ^ j) &&& 1 != 0 then F64.mul rv (tinytens j) else rv)
              rv1 (List.range 5) = f3 := by
          change (if (e1 / 2 ^ 4) &&& 1 != 0 then F64.mul f3 (tinytens 4) else f3) = f3
          exact hf4_eq
        have hstep_match :
            (if f3.isZero then throw StrtodExit.undfl else pure (f3, 0) : Except StrtodExit (F64 × Nat)) =
            Except.ok (f3, 0) := by
          rw [hf3_nz]; rfl
        rw [hfold_f3, hsc_eq]
        simp only [show (0 != 0) = false by decide, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
        change match (if f3.isZero then throw StrtodExit.undfl else pure (f3, 0) : Except StrtodExit (F64 × Nat)) with
          | Except.ok (rv, scale) => _ | Except.error StrtodExit.undfl => _ | Except.error _ => _
        rw [hstep_match]
        refine ⟨⟨⟨hs3.1, hs3.2.1, Or.inl ⟨rfl, by omega⟩⟩, hf3_ne, Or.inl ?_⟩, he0_le⟩
        exact rel_err_to_sulp (c := 26) hs3.1 hs3.2.1 (by omega) (Or.inl rfl) (by decide) (by decide)
          (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, ← hX3_eq_Vt]
              exact rat_lt_of_lt_of_le (pw_pos (-850)) hs3.2.2.1)
          (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, ← hX3_eq_Vt]; exact hs3.2.2.2.2.1)
          (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, ← hX3_eq_Vt]; exact hs3.2.2.2.2.2)

end PyLean.Binary64
