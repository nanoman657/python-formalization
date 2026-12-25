import PyLean.Binary64.StrtodLoop

/-!
Wave O5c (part 4b): `ofRat_mono`, `firstDigits_rv1_rel_Vt`, `scaleDown_loopPre_and_subGuard`,
`bexp_bounds_of_loopPre`, `strtodStep_bcnd_eq`, `finishUp_spec`, and `adjustStep_ovfl_spec`.
-/

namespace PyLean.Binary64

open F64

/-! ## Basic F64 / Rat helpers -/

theorem bexp_lt_2047 {x : F64} (hf : x.isFinite = true) : x.bexp < 2047 := by
  have hne := (isFinite_eq x).1 hf; unfold F64.bexp at hne ⊢; omega

theorem gt_of_finite {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true) :
    F64.gt x y = decide (y.toRat < x.toRat) := by
  show F64.lt y x = _; exact lt_of_finite hy hx

theorem rat_sub_nonneg {a b : Rat} (h : b ≤ a) : 0 ≤ a - b := by grind
theorem rat_lt_of_lt_of_le' {a b c : Rat} (h1 : a < b) (h2 : b ≤ c) : a < c := by grind

theorem ofRat_toRat_eq {x : F64} (hf : x.isFinite = true) (hs : x.sign = false) :
    ofRat x.toRat = x := by
  by_cases hz : x.isZero = true
  · rw [eq_zero_of_isZero hz, hs, zero_toRat, ofRat_zero]
  · have hnz : x.isZero = false := Bool.eq_false_iff.2 hz
    have hlim : Rat.abs x.toRat < overflowLimit := by
      have h1 := (ofRat_isFinite x.toRat).1
      -- prove directly from `x.isFinite = true`
      have hle : Rat.abs x.toRat ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
        have hnn := Rat.mul_nonneg (Rat.natCast_nonneg (a := x.mant)) (Rat.le_of_lt (pw_pos x.lsbExp))
        rw [abs_of_nonneg hnn]
        have hm : x.mant ≤ 2 ^ 53 - 1 := by have := mant_lt x; omega
        have hb : x.bexp ≤ 2046 := by have := bexp_lt_2047 hf; omega
        have hl : x.lsbExp ≤ 971 := by unfold F64.lsbExp; omega
        exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _)))
          (Rat.mul_le_mul_of_nonneg_left (pw_le hl) (Rat.natCast_nonneg))
      have hlt : ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 < overflowLimit := by
        unfold overflowLimit
        rw [show (971 : Int) = 1 + 970 by decide, pw_add, pw_one, ← Rat.mul_assoc]
        exact Rat.mul_lt_mul_of_pos_right (by decide +kernel) (pw_pos 970)
      exact rat_lt_of_le_of_lt hle hlt
    have hex := ofRat_exact (toRat_rep hf) hlim
    have hof : (ofRat x.toRat).isFinite = true := (ofRat_isFinite _).2 hlim
    exact toRat_inj hof hf (by
      cases hc : (ofRat x.toRat).isZero
      · rfl
      · exfalso
        have h0 : x.toRat = 0 := by rw [← hex, eq_zero_of_isZero hc, zero_toRat]
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at h0
        have hm0 : x.mant = 0 := by
          apply Classical.byContradiction; intro hmne
          have hpos := Rat.mul_pos (Rat.natCast_pos.2 (Nat.pos_of_ne_zero hmne)) (pw_pos x.lsbExp)
          exact Rat.ne_of_gt hpos h0
        have hbe0 : x.bexp = 0 ∧ x.frac = 0 := by unfold F64.mant at hm0; split at hm0 <;> omega
        have hz' : x.isZero = true := by
          unfold F64.isZero; rw [hbe0.1, hbe0.2]; decide
        exact hz hz') hex

theorem ofRat_mono {p q : Rat} (hp : 0 ≤ p) (hpq : p ≤ q) (hqf : (ofRat q).isFinite = true) :
    (ofRat p).isFinite = true ∧ (ofRat p).toRat ≤ (ofRat q).toRat := by
  have hq_lim : Rat.abs q < overflowLimit := (ofRat_isFinite q).1 hqf
  have hq_nn : 0 ≤ q := Rat.le_trans hp hpq
  rw [abs_of_nonneg hq_nn] at hq_lim
  have hpf : (ofRat p).isFinite = true :=
    (ofRat_isFinite p).2 (by rw [abs_of_nonneg hp]; exact rat_lt_of_le_of_lt hpq hq_lim)
  refine ⟨hpf, ?_⟩
  apply Classical.byContradiction; intro hgt
  have hlt : (ofRat q).toRat < (ofRat p).toRat := Rat.not_le.1 hgt
  have hnp := ofRat_nearest_rep p hpf (toRat_rep hqf)
  have hnq := ofRat_nearest_rep q hqf (toRat_rep hpf)
  have heq : p = q := by
    unfold Rat.abs at hnp hnq
    split at hnp <;> split at hnp <;> split at hnq <;> split at hnq <;> grind
  rw [heq] at hlt; exact Rat.lt_irrefl hlt

theorem toRat_nonneg_of_sign_false {x : F64} (hf : x.isFinite = true) (hs : x.sign = false) :
    0 ≤ x.toRat := by
  rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
  exact Rat.mul_nonneg (Rat.natCast_nonneg (a := x.mant)) (Rat.le_of_lt (pw_pos x.lsbExp))

theorem toRat_lt_overflowLimit {x : F64} (hf : x.isFinite = true) (hs : x.sign = false) :
    x.toRat < overflowLimit := by
  have hnn := toRat_nonneg_of_sign_false hf hs
  have h := (ofRat_isFinite x.toRat).1 (by rw [ofRat_toRat_eq hf hs]; exact hf)
  rwa [abs_of_nonneg hnn] at h

private theorem f64_div_mono {a b c : F64}
    (haf : a.isFinite = true) (has : a.sign = false)
    (hbf : b.isFinite = true) (hbs : b.sign = false)
    (hcf : c.isFinite = true) (hcs : c.sign = false) (hc_pos : 0 < c.toRat)
    (hab : a.toRat ≤ b.toRat) (hdf : (F64.div b c).isFinite = true) :
    (F64.div a c).isFinite = true ∧ (F64.div a c).sign = false ∧
      (F64.div a c).toRat ≤ (F64.div b c).toRat := by
  have hc_nz : c.isZero = false := by
    cases hz : c.isZero
    · rfl
    · exfalso; rw [eq_zero_of_isZero hz, zero_toRat] at hc_pos; exact Rat.lt_irrefl hc_pos
  have ha_nn := toRat_nonneg_of_sign_false haf has
  have hda : F64.div a c = ofRat (a.toRat / c.toRat) := by
    have h := div_of_finite haf hcf hc_nz
    simp only [has, hcs, Bool.bne_self_left, Bool.false_eq_true, ↓reduceIte] at h
    rw [h]; split
    · next hz => rw [hz, ofRat_zero]; rfl
    · rfl
  have hdb : F64.div b c = ofRat (b.toRat / c.toRat) := by
    have h := div_of_finite hbf hcf hc_nz
    simp only [hbs, hcs, Bool.bne_self_left, Bool.false_eq_true, ↓reduceIte] at h
    rw [h]; split
    · next hz => rw [hz, ofRat_zero]; rfl
    · rfl
  rw [hda] at *; rw [hdb] at hdf ⊢
  have hci := Rat.le_of_lt (rat_inv_pos hc_pos)
  have hq_nn : 0 ≤ a.toRat / c.toRat := by rw [Rat.div_def]; exact Rat.mul_nonneg ha_nn hci
  have hq_le : a.toRat / c.toRat ≤ b.toRat / c.toRat := by
    rw [Rat.div_def, Rat.div_def]; exact Rat.mul_le_mul_of_nonneg_right hab hci
  have hm := ofRat_mono hq_nn hq_le hdf
  exact ⟨hm.1, ofRat_nonneg_sign_false hq_nn, hm.2⟩

private theorem f64_mul_mono {a b c : F64}
    (haf : a.isFinite = true) (has : a.sign = false)
    (hbf : b.isFinite = true) (hbs : b.sign = false)
    (hcf : c.isFinite = true) (hcs : c.sign = false)
    (hab : a.toRat ≤ b.toRat) (hmf : (F64.mul b c).isFinite = true) :
    (F64.mul a c).isFinite = true ∧ (F64.mul a c).sign = false ∧
      (F64.mul a c).toRat ≤ (F64.mul b c).toRat := by
  have ha_nn := toRat_nonneg_of_sign_false haf has
  have hc_nn := toRat_nonneg_of_sign_false hcf hcs
  have hma : F64.mul a c = ofRat (a.toRat * c.toRat) := by
    have h := mul_of_finite haf hcf
    simp only [has, hcs, Bool.bne_self_left, Bool.false_eq_true, ↓reduceIte] at h
    rw [h]; split
    · next hz => rw [hz, ofRat_zero]; rfl
    · rfl
  have hmb : F64.mul b c = ofRat (b.toRat * c.toRat) := by
    have h := mul_of_finite hbf hcf
    simp only [hbs, hcs, Bool.bne_self_left, Bool.false_eq_true, ↓reduceIte] at h
    rw [h]; split
    · next hz => rw [hz, ofRat_zero]; rfl
    · rfl
  rw [hma] at *; rw [hmb] at hmf ⊢
  have hp_nn : 0 ≤ a.toRat * c.toRat := Rat.mul_nonneg ha_nn hc_nn
  have hp_le : a.toRat * c.toRat ≤ b.toRat * c.toRat := Rat.mul_le_mul_of_nonneg_right hab hc_nn
  have hm := ofRat_mono hp_nn hp_le hmf
  exact ⟨hm.1, ofRat_nonneg_sign_false hp_nn, hm.2⟩

theorem bexp_le_106_of_toRat_lt {x : F64} (hf : x.isFinite = true) (hs : x.sign = false)
    (hlt : x.toRat < pw (-916)) : x.bexp ≤ 106 := by
  apply Classical.byContradiction; intro hgt
  have hge107 : 107 ≤ x.bexp := by omega
  have h1 : pw (-916) ≤ x.toRat := by
    rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
    have hm : 2 ^ 52 ≤ x.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
    have hmq : pw 52 ≤ (x.mant : Rat) := by
      rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm
    have hl : (-968 : Int) ≤ x.lsbExp := by unfold F64.lsbExp; omega
    calc pw (-916) = pw 52 * pw (-968) := by rw [← pw_add]; exact congrArg pw (by decide)
      _ ≤ (x.mant : Rat) * pw x.lsbExp :=
          Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hmq (Rat.le_of_lt (pw_pos _)))
            (Rat.mul_le_mul_of_nonneg_left (pw_le hl) (Rat.natCast_nonneg (a := x.mant)))
  exact Rat.not_le.2 hlt h1

theorem toRat_ge_of_bexp_ge {x : F64} (hf : x.isFinite = true) (hs : x.sign = false)
    {b : Nat} (hb1 : 1 ≤ b) (hge : b ≤ x.bexp) : pw ((b : Int) - 1023) ≤ x.toRat := by
  rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
  have hm : 2 ^ 52 ≤ x.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
  have hmq : pw 52 ≤ (x.mant : Rat) := by
    rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm
  have hl : (b : Int) - 1075 ≤ x.lsbExp := by unfold F64.lsbExp; omega
  calc pw ((b : Int) - 1023) = pw 52 * pw ((b : Int) - 1075) := by
        rw [← pw_add]; exact congrArg pw (by omega)
    _ ≤ (x.mant : Rat) * pw x.lsbExp :=
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hmq (Rat.le_of_lt (pw_pos _)))
          (Rat.mul_le_mul_of_nonneg_left (pw_le hl) (Rat.natCast_nonneg (a := x.mant)))

theorem toRat_lt_of_bexp_le {x : F64} (hf : x.isFinite = true) (hs : x.sign = false)
    {b : Nat} (hb : x.bexp ≤ b) : x.toRat < pw ((b : Int) - 1022) := by
  rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
  by_cases hb0 : b = 0
  · subst hb0
    have hx0 : x.bexp = 0 := by omega
    have hm : x.mant < 2 ^ 52 := by unfold F64.mant; rw [hx0]; simp [frac_lt x]
    have hmq : (x.mant : Rat) < pw 52 := by
      rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_lt_natCast.2 hm
    have hl : x.lsbExp = -1074 := by unfold F64.lsbExp; rw [hx0]; decide
    rw [hl]
    have h1 := Rat.mul_lt_mul_of_pos_right hmq (pw_pos (-1074))
    rwa [← pw_add] at h1
  · have hm : x.mant < 2 ^ 53 := mant_lt x
    have hmq : (x.mant : Rat) < pw 53 := by
      rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_lt_natCast.2 hm
    have hl : x.lsbExp ≤ (b : Int) - 1075 := by unfold F64.lsbExp; omega
    have h1 := Rat.mul_le_mul_of_nonneg_left (pw_le hl) (Rat.natCast_nonneg (a := x.mant))
    have h2 := Rat.mul_lt_mul_of_pos_right hmq (pw_pos ((b : Int) - 1075))
    rw [← pw_add, show (53 : Int) + ((b : Int) - 1075) = (b : Int) - 1022 by omega] at h2
    exact rat_lt_of_le_of_lt h1 h2

/-! ## Tight `firstDigits` bound and `rv1` vs `V_t` -/

private theorem ofRat_nat_exact {n : Nat} (hlt : n < 2 ^ 53) :
    (ofRat (n : Rat)).isFinite = true ∧ (ofRat (n : Rat)).sign = false ∧ (ofRat (n : Rat)).toRat = (n : Rat) := by
  have hrep : Rep binary64 (n : Rat) :=
    ⟨n, 0, hlt, by decide, Or.inl (by rw [pw_zero, Rat.mul_one])⟩
  have hlim : Rat.abs (n : Rat) < overflowLimit := by
    rw [abs_of_nonneg Rat.natCast_nonneg]
    have h1 : (n : Rat) ≤ pw 53 := by
      rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 (by omega)
    exact rat_lt_of_le_of_lt h1 (pw_le_overflowLimit (e := 53) (by decide))
  exact ⟨(ofRat_isFinite _).2 hlim, ofRat_nonneg_sign_false Rat.natCast_nonneg, ofRat_exact hrep hlim⟩

theorem firstDigits_rv1_tight {dig : Nat → Nat} {nd : Nat}
    (hdig : ∀ i < nd, dig i ≤ 9) (hpos : 1 ≤ nd) (h0 : 1 ≤ dig 0) :
    let (y, z) := firstDigits dig nd
    let k := min nd 16
    let rv1 := if 9 < k then F64.add (F64.mul (tens (k - 9)) (ofInt y)) (ofInt z) else ofInt y
    rv1.isFinite = true ∧ rv1.sign = false ∧
      (decFold dig k < 2 ^ 53 → rv1.toRat = (decFold dig k : Rat)) ∧
      ((1 - 3 * pw (-53)) * (decFold dig k : Rat) ≤ rv1.toRat ∧
       rv1.toRat ≤ (1 + 3 * pw (-53)) * (decFold dig k : Rat)) := by
  by_cases h15 : nd ≤ 15
  · have hex := firstDigits_rv1_exact hdig h15
    dsimp only at hex ⊢
    rw [show min nd 16 = nd by omega] at hex ⊢
    obtain ⟨_, hf, hs, hr⟩ := hex
    rw [hr]
    have hnn : (0 : Rat) ≤ (decFold dig nd : Rat) := Rat.natCast_nonneg
    have h3 : 0 ≤ 3 * pw (-53) := Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos _))
    exact ⟨hf, hs, fun _ => rfl, by grind, by grind⟩
  · rw [firstDigits_eq]
    have hk : min nd 16 = 16 := by omega
    dsimp only
    rw [hk]
    simp only [show (9 : Nat) < 16 by decide, ↓reduceIte, show min nd 9 = 9 by omega,
      show (16 : Nat) - 9 = 7 by decide]
    have hy_lt : decFold dig 9 < 10 ^ 9 := decFold_lt fun i hi => hdig i (by omega)
    have hz_lt : decFold (fun i => dig (9 + i)) 7 < 10 ^ 7 :=
      decFold_lt fun i hi => hdig (9 + i) (by omega)
    have h16_eq : decFold dig 9 * 10 ^ 7 + decFold (fun i => dig (9 + i)) 7 = decFold dig 16 := by
      have := decFold_split dig 9 7; rw [show 9 + 7 = 16 by decide] at this; exact this.symm
    have h16_lo : 10 ^ 15 ≤ decFold dig 16 := decFold_ge_pow10 (n := 16) (by decide) h0
    have h16_hi : decFold dig 16 < 10 ^ 16 := decFold_lt fun i hi => hdig i (by omega)
    have hy_lo : 10 ^ 8 ≤ decFold dig 9 := decFold_ge_pow10 (n := 9) (by decide) h0
    obtain ⟨hyf, hyr⟩ := ofInt_small (n := (decFold dig 9 : Nat)) (by omega)
    rw [Rat.intCast_natCast] at hyr
    obtain ⟨hzf, hzr⟩ := ofInt_small (n := (decFold (fun i => dig (9 + i)) 7 : Nat)) (by omega)
    rw [Rat.intCast_natCast] at hzr
    obtain ⟨htf, htr⟩ := tens_exact 7 (by decide)
    have hprod_lt : decFold dig 9 * 10 ^ 7 < 10 ^ 16 := by
      calc decFold dig 9 * 10 ^ 7 < 10 ^ 9 * 10 ^ 7 := Nat.mul_lt_mul_of_pos_right hy_lt (by decide)
        _ = 10 ^ 16 := by decide
    have hprod_pos : 0 < decFold dig 9 * 10 ^ 7 := Nat.mul_pos (by omega) (by decide)
    let P : Rat := ((decFold dig 9 * 10 ^ 7 : Nat) : Rat)
    let Z : Rat := (decFold (fun i => dig (9 + i)) 7 : Rat)
    let D : Rat := (decFold dig 16 : Rat)
    have hPD : P + Z = D := by dsimp only [P, Z, D]; exact_mod_cast h16_eq
    have hZ_nn : 0 ≤ Z := Rat.natCast_nonneg
    have hP_pos : 0 < P := Rat.natCast_pos.2 hprod_pos
    have hD_nn : 0 ≤ D := Rat.natCast_nonneg
    have hm_eq : F64.mul (tens 7) (ofInt ((decFold dig 9 : Nat) : Int)) = ofRat P := by
      rw [mul_of_finite htf hyf, htr, hyr,
        show ((10 ^ 7 : Nat) : Rat) * (decFold dig 9 : Rat) = P by
          dsimp only [P]; rw [Rat.natCast_mul, Rat.mul_comm],
        ite_eq_right (Rat.ne_of_gt hP_pos)]
    have hP_lo : pw (-1022) ≤ P :=
      Rat.le_trans (show pw (-1022) ≤ 1 by rw [← pw_zero]; exact pw_le (by decide))
        (by dsimp only [P]; exact_mod_cast (by omega : 1 ≤ decFold dig 9 * 10 ^ 7))
    have hP_hi : P < overflowLimit :=
      rat_lt_of_le_of_lt (by dsimp only [P]; rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]; exact_mod_cast (by omega : decFold dig 9 * 10 ^ 7 ≤ 2 ^ 54))
        (pw_le_overflowLimit (e := 54) (by decide))
    obtain ⟨hmf, hms, hml, hmh⟩ := ofRat_rel_pos hP_lo hP_hi
    have hsum_pos : 0 < (ofRat P).toRat + Z := by
      have h1 : (1 / 2 : Rat) ≤ 1 - pw (-53) := by have := half_le_one_sub_pw53 (c := 1) (by decide); rwa [Rat.one_mul] at this
      have hp1 : 0 < (1 - pw (-53)) * P := Rat.mul_pos (rat_lt_of_lt_of_le (by decide +kernel) h1) hP_pos
      exact rat_lt_of_lt_of_le' (rat_lt_of_lt_of_le hp1 hml) (by grind)
    have hadd_eq : F64.add (F64.mul (tens 7) (ofInt ((decFold dig 9 : Nat) : Int)))
        (ofInt ((decFold (fun i => dig (9 + i)) 7 : Nat) : Int)) = ofRat ((ofRat P).toRat + Z) := by
      rw [hm_eq, add_of_finite hmf hzf, hzr, ite_eq_right (Rat.ne_of_gt hsum_pos)]
    have hsum_lo : (1 - pw (-53)) * D ≤ (ofRat P).toRat + Z := by
      have h1 : (1 - pw (-53)) * Z ≤ Z := by
        have := Rat.mul_le_mul_of_nonneg_right (show 1 - pw (-53) ≤ 1 by have := pw_pos (-53); grind) hZ_nn
        rwa [Rat.one_mul] at this
      rw [← hPD, Rat.mul_add]; exact rat_add_le_add hml h1
    have hsum_hi : (ofRat P).toRat + Z ≤ (1 + pw (-53)) * D := by
      have h1 : Z ≤ (1 + pw (-53)) * Z := by
        have := Rat.mul_le_mul_of_nonneg_right (show (1 : Rat) ≤ 1 + pw (-53) by have := pw_pos (-53); grind) hZ_nn
        rwa [Rat.one_mul] at this
      rw [← hPD, Rat.mul_add]; exact rat_add_le_add hmh h1
    have hsum_lo_1022 : pw (-1022) ≤ (ofRat P).toRat + Z := by
      have h1 : (1 / 2 : Rat) ≤ 1 - pw (-53) := by have := half_le_one_sub_pw53 (c := 1) (by decide); rwa [Rat.one_mul] at this
      have hD2 : (2 : Rat) ≤ D := by dsimp only [D]; exact_mod_cast (by omega : 2 ≤ decFold dig 16)
      have h2 : (1 : Rat) ≤ (1 - pw (-53)) * D :=
        Rat.le_trans (by decide +kernel : (1 : Rat) ≤ (1 / 2) * 2)
          (Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 (by decide)) (Rat.mul_le_mul_of_nonneg_left hD2 (Rat.le_trans (by decide +kernel) h1)))
      exact Rat.le_trans (by rw [← pw_zero]; exact pw_le (by decide)) (Rat.le_trans h2 hsum_lo)
    have hsum_hi_ov : (ofRat P).toRat + Z < overflowLimit := by
      have h1 : (1 + pw (-53)) ≤ 2 := by have := one_add_pw53_le_two (c := 1) (by decide); rwa [Rat.one_mul] at this
      have hD54 : D ≤ pw 54 := by
        dsimp only [D]; rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]
        exact_mod_cast (by omega : decFold dig 16 ≤ 2 ^ 54)
      have h2 : (1 + pw (-53)) * D ≤ pw 55 := by
        rw [show (55 : Int) = 1 + 54 by decide, pw_add, pw_one]
        exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 hD_nn) (Rat.mul_le_mul_of_nonneg_left hD54 (by decide))
      exact rat_lt_of_le_of_lt (Rat.le_trans hsum_hi h2) (pw_le_overflowLimit (e := 55) (by decide))
    obtain ⟨haf, has, hal, hah⟩ := ofRat_rel_pos hsum_lo_1022 hsum_hi_ov
    rw [hadd_eq]
    refine ⟨haf, has, ?_, ?_, ?_⟩
    · intro hlt53
      have hPlt : decFold dig 9 * 10 ^ 7 < 2 ^ 53 := by omega
      have hPex := (ofRat_nat_exact hPlt).2.2
      rw [hPex, hPD]
      exact (ofRat_nat_exact hlt53).2.2
    · have h1m_nn : 0 ≤ 1 - pw (-53) := by
        have := half_le_one_sub_pw53 (c := 1) (by decide); rw [Rat.one_mul] at this
        exact Rat.le_trans (by decide +kernel) this
      have hprod_ge : 1 - 3 * pw (-53) ≤ (1 - pw (-53)) * (1 - pw (-53)) := by
        have hsq : 0 ≤ pw (-53) * pw (-53) := Rat.mul_nonneg (Rat.le_of_lt (pw_pos _)) (Rat.le_of_lt (pw_pos _))
        have hp := Rat.le_of_lt (pw_pos (-53))
        grind
      exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hprod_ge hD_nn)
        (by rw [Rat.mul_assoc]; exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hsum_lo h1m_nn) hal)
    · have h1p_nn : 0 ≤ 1 + pw (-53) := rat_add_nonneg (by decide) (Rat.le_of_lt (pw_pos _))
      have hprod_le : (1 + pw (-53)) * (1 + pw (-53)) ≤ 1 + 3 * pw (-53) := by
        have hp := Rat.le_of_lt (pw_pos (-53))
        have hsq : pw (-53) * pw (-53) ≤ pw (-53) := by
          have := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans pw_neg53_le_half (by decide +kernel : (1 / 2 : Rat) ≤ 1)) hp
          rwa [Rat.mul_one] at this
        grind
      exact Rat.le_trans hah
        (Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hsum_hi h1p_nn)
          (by rw [← Rat.mul_assoc]; exact Rat.mul_le_mul_of_nonneg_right hprod_le hD_nn))

theorem firstDigits_rv1_rel_Vt {dig : Nat → Nat} {nd : Nat} {e1 : Int} {rv1 : F64} {V_t : Rat}
    (hdig : ∀ i < nd, dig i ≤ 9) (hpos : 1 ≤ nd) (h0 : 1 ≤ dig 0)
    (hrv1_def : let (y, z) := firstDigits dig nd; let k := min nd 16;
      rv1 = if 9 < k then F64.add (F64.mul (tens (k - 9)) (ofInt y)) (ofInt z) else ofInt y)
    (hV_lo : (decFold dig (min nd 16) : Rat) * pow10Q e1 ≤ V_t)
    (hV_hi : V_t < ((decFold dig (min nd 16) + 1 : Nat) : Rat) * pow10Q e1)
    (hV_eq_le16 : nd ≤ 16 → V_t = (decFold dig (min nd 16) : Rat) * pow10Q e1) :
    rv1.isFinite = true ∧ rv1.sign = false ∧
      (1 - 12 * pw (-53)) * (V_t / pow10Q e1) ≤ rv1.toRat ∧
      rv1.toRat ≤ (1 + 12 * pw (-53)) * (V_t / pow10Q e1) := by
  have ht := firstDigits_rv1_tight hdig hpos h0
  dsimp only at ht hrv1_def
  rw [← hrv1_def] at ht
  let k := min nd 16
  let nk := decFold dig k
  let X0 := V_t / pow10Q e1
  have hX0_lo : (nk : Rat) ≤ X0 := by
    dsimp only [X0, nk, k]; rw [Rat.div_def]
    have h := Rat.mul_le_mul_of_nonneg_right hV_lo (Rat.le_of_lt (rat_inv_pos (pow10Q_pos e1)))
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (pow10Q_ne e1), Rat.mul_one] at h
  have hX0_hi : X0 < (nk : Rat) + 1 := by
    dsimp only [X0, nk, k]; rw [Rat.div_def]
    have h := Rat.mul_lt_mul_of_pos_right hV_hi (rat_inv_pos (pow10Q_pos e1))
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (pow10Q_ne e1), Rat.mul_one, Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl] at h
  have hX0_nn : 0 ≤ X0 := Rat.le_trans Rat.natCast_nonneg hX0_lo
  refine ⟨ht.1, ht.2.1, ?_, ?_⟩
  · by_cases h16 : nd ≤ 16
    · have hX0_eq : X0 = (nk : Rat) := by
        dsimp only [X0, nk, k]; rw [hV_eq_le16 h16, Rat.div_def, Rat.mul_assoc, Rat.mul_inv_cancel _ (pow10Q_ne e1), Rat.mul_one]
      change (1 - 12 * pw (-53)) * X0 ≤ rv1.toRat
      rw [hX0_eq]
      exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (one_sub_pw53_mono (by decide)) Rat.natCast_nonneg) ht.2.2.2.1
    · have hnk_ge15 : 10 ^ 15 ≤ nk := by
        dsimp only [nk, k]; rw [show min nd 16 = 16 by omega]
        exact decFold_ge_pow10 (n := 16) (by decide) h0
      by_cases h53 : nk < 2 ^ 53
      · rw [ht.2.2.1 h53]
        -- Need `(1 - 12 * pw (-53)) * X0 ≤ nk`; since `X0 < nk + 1` and `nk ≥ 10^15`,
        -- `12 * pw (-53) * nk ≥ 12 * 10^15 / 2^53 > 1.33 > 1`!
        have h12 : (1 : Rat) ≤ 12 * pw (-53) * (nk : Rat) := by
          have h1 : (2 ^ 53 : Nat) ≤ 12 * 10 ^ 15 := by decide
          have h2 : (2 ^ 53 : Nat) ≤ 12 * nk := Nat.le_trans h1 (Nat.mul_le_mul_left 12 hnk_ge15)
          have h3 : pw 53 ≤ 12 * (nk : Rat) := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
            exact_mod_cast h2
          have h4 := Rat.mul_le_mul_of_nonneg_right h3 (Rat.le_of_lt (pw_pos (-53)))
          rw [← pw_add, show (53 : Int) + -53 = 0 by decide, pw_zero] at h4
          have h5 : 12 * (nk : Rat) * pw (-53) = 12 * pw (-53) * (nk : Rat) := by grind
          rwa [← h5]
        have h1m_nn : 0 ≤ 1 - 12 * pw (-53) := Rat.le_trans (by decide +kernel) (half_le_one_sub_pw53 (by decide))
        have h1 : (1 - 12 * pw (-53)) * X0 ≤ (1 - 12 * pw (-53)) * ((nk : Rat) + 1) :=
          Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hX0_hi) h1m_nn
        have hp : 0 ≤ 12 * pw (-53) := Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos _))
        grind
      · -- `2 ^ 53 ≤ nk`, so `1 ≤ pw (-53) * nk`, and `rv1 ≥ (1 - 3 * pw (-53)) * nk`.
        have h1p : (1 : Rat) ≤ pw (-53) * (nk : Rat) := by
          have h3 : pw 53 ≤ (nk : Rat) := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 (by omega)
          have h4 := Rat.mul_le_mul_of_nonneg_right h3 (Rat.le_of_lt (pw_pos (-53)))
          rw [← pw_add, show (53 : Int) + -53 = 0 by decide, pw_zero, Rat.mul_comm] at h4
          exact h4
        have h1m_nn : 0 ≤ 1 - 12 * pw (-53) := Rat.le_trans (by decide +kernel) (half_le_one_sub_pw53 (by decide))
        have h1 : (1 - 12 * pw (-53)) * X0 ≤ (1 - 12 * pw (-53)) * ((nk : Rat) + 1) :=
          Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hX0_hi) h1m_nn
        have hp : 0 ≤ pw (-53) := Rat.le_of_lt (pw_pos _)
        have h2 : (1 - 12 * pw (-53)) * ((nk : Rat) + 1) ≤ (1 - 3 * pw (-53)) * (nk : Rat) := by
          have h3 : (1 : Rat) ≤ 9 * pw (-53) * (nk : Rat) := by grind
          grind
        exact Rat.le_trans h1 (Rat.le_trans h2 ht.2.2.2.1)
  · have h1 : (1 + 3 * pw (-53)) * (nk : Rat) ≤ (1 + 12 * pw (-53)) * (nk : Rat) :=
      Rat.mul_le_mul_of_nonneg_right (one_add_pw53_mono (by decide)) Rat.natCast_nonneg
    have h2 : (1 + 12 * pw (-53)) * (nk : Rat) ≤ (1 + 12 * pw (-53)) * X0 :=
      Rat.mul_le_mul_of_nonneg_left hX0_lo (rat_add_nonneg (by decide) (Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos _))))
    exact Rat.le_trans ht.2.2.2.2 (Rat.le_trans h1 h2)

/-! ## `LoopPre` and `SubGuard` after `scaleDown` -/

/-- Raw (pre-mask) body of `scaleDown` for `e0 ≥ 16`. -/
def scaleDownRaw (rv0 : F64) (e0 : Nat) : F64 :=
  let i := e0 &&& 15
  let rv1 := if i != 0 then F64.div rv0 (tens i) else rv0
  let e1 := e0 / 16
  (List.range 5).foldl
    (fun rv j => if (e1 / 2 ^ j) &&& 1 != 0 then F64.mul rv (tinytens j) else rv) rv1

private def nMaxSub (j : Nat) : Nat :=
  match j with
  | 0 => 2 | 1 => 22 | 2 => 222 | 3 => 2225 | 4 => 22250
  | 5 => 222507 | 6 => 2225073 | 7 => 22250738 | 8 => 222507385
  | 9 => 2225073858 | 10 => 22250738585 | 11 => 222507385850
  | 12 => 2225073858507 | 13 => 22250738585072 | 14 => 222507385850720
  | _ => 2225073858507201

private theorem nMaxSub_gt_div :
    ∀ j : Fin 16, 10 ^ (308 + j.val) < (nMaxSub j.val + 1) * 2 ^ 1022 := by
  decide +kernel

private theorem nMaxSub_gap_le12 :
    ∀ j : Fin 13, nMaxSub j.val * 2 ^ 1074 < (2 ^ 52 - 64) * 10 ^ (308 + j.val) := by
  decide +kernel

theorem rat_natCast_sub {a b : Nat} (h : b ≤ a) :
    ((a - b : Nat) : Rat) = (a : Rat) - (b : Rat) := by
  have : ((a - b : Nat) : Rat) + (b : Rat) = (a : Rat) := by
    rw [← Rat.natCast_add, Nat.sub_add_cancel h]
  grind

private theorem ofRat_eq_ofBits_mid {c : F64} {q : Rat}
    (hf : c.isFinite = true) (hs : c.sign = false) (hb : 1 ≤ c.bexp) (hfr : c.frac ≠ 0)
    (hlo : ((2 * c.mant - 1 : Nat) : Rat) * pw (c.lsbExp - 1) < q)
    (hhi : q < ((2 * c.mant + 1 : Nat) : Rat) * pw (c.lsbExp - 1)) :
    ofRat q = c := by
  have hnz : c.isZero = false := by
    unfold F64.isZero; rw [Bool.and_eq_false_iff, beq_eq_false_iff_ne]; left; omega
  have hc_val : c.toRat = (c.mant : Rat) * pw c.lsbExp := by
    rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
  have hm_ge1 : 1 ≤ c.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
  have hdlo : dtoaHalfLo c = pw (c.lsbExp - 1) := by
    unfold dtoaHalfLo; rw [ite_eq_right (by intro ⟨_, h0⟩; exact hfr h0)]
  have hdhi : dtoaHalfHi c = pw (c.lsbExp - 1) := rfl
  have h2e : pw c.lsbExp = 2 * pw (c.lsbExp - 1) := by
    conv => lhs; rw [show c.lsbExp = 1 + (c.lsbExp - 1) by omega]
    rw [pw_add, pw_one]
  have h1 : c.toRat - dtoaHalfLo c = ((2 * c.mant - 1 : Nat) : Rat) * pw (c.lsbExp - 1) := by
    rw [hc_val, hdlo, h2e, rat_natCast_sub (by omega), Rat.natCast_mul, Rat.natCast_ofNat,
      show ((1 : Nat) : Rat) = 1 from rfl, rat_sub_mul, Rat.one_mul, Rat.mul_assoc]; grind
  have h2 : c.toRat + dtoaHalfHi c = ((2 * c.mant + 1 : Nat) : Rat) * pw (c.lsbExp - 1) := by
    rw [hc_val, hdhi, h2e, Rat.natCast_add, Rat.natCast_mul, Rat.natCast_ofNat,
      show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul, Rat.mul_assoc]; grind
  exact ofRat_eq_of_in_interval hf hs hnz (Or.inl ⟨by rwa [h1], by rwa [h2]⟩)

private theorem tinytens2_eq : tinytens 2 = F64.ofBits 0x32a50ffd44f4a73d := by
  unfold tinytens; simp only [show (2 : Nat) < 4 by decide, ↓reduceIte, show 16 * 2 ^ 2 = 64 by decide]
  let c : F64 := F64.ofBits 0x32a50ffd44f4a73d
  have hc : c.isFinite = true ∧ c.sign = false ∧ c.bexp = 810 ∧ c.frac ≠ 0 ∧
      c.mant = 5928554968950589 ∧ c.lsbExp = -265 := by decide +kernel
  apply ofRat_eq_ofBits_mid hc.1 hc.2.1 (by omega) hc.2.2.2.1
  · rw [hc.2.2.2.2.1, hc.2.2.2.2.2, show (-265 : Int) - 1 = -((266 : Nat) : Int) by decide,
      pw_neg, pw_natCast, Rat.mkRat_eq_div, Rat.div_def, Rat.intCast_one, Rat.one_mul]
    have hlt : (2 * 5928554968950589 - 1) * 10 ^ 64 < 2 ^ 266 := by decide +kernel
    have h2p : (0 : Rat) < ((2 ^ 266 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
    have h10p : (0 : Rat) < ((10 ^ 64 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
    have hm := Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlt) (Rat.mul_pos (rat_inv_pos h2p) (rat_inv_pos h10p))
    rw [Rat.natCast_mul] at hm
    have hL : ((2 * 5928554968950589 - 1 : Nat) : Rat) * ((10 ^ 64 : Nat) : Rat) *
        (((2 ^ 266 : Nat) : Rat)⁻¹ * ((10 ^ 64 : Nat) : Rat)⁻¹) =
        ((2 * 5928554968950589 - 1 : Nat) : Rat) * ((2 ^ 266 : Nat) : Rat)⁻¹ := by
      have := Rat.ne_of_gt h10p; grind
    have hR : ((2 ^ 266 : Nat) : Rat) * (((2 ^ 266 : Nat) : Rat)⁻¹ * ((10 ^ 64 : Nat) : Rat)⁻¹) =
        ((10 ^ 64 : Nat) : Rat)⁻¹ := by
      have := Rat.ne_of_gt h2p; grind
    rwa [hL, hR] at hm
  · rw [hc.2.2.2.2.1, hc.2.2.2.2.2, show (-265 : Int) - 1 = -((266 : Nat) : Int) by decide,
      pw_neg, pw_natCast, Rat.mkRat_eq_div, Rat.div_def, Rat.intCast_one, Rat.one_mul]
    have hlt : 2 ^ 266 < (2 * 5928554968950589 + 1) * 10 ^ 64 := by decide +kernel
    have h2p : (0 : Rat) < ((2 ^ 266 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
    have h10p : (0 : Rat) < ((10 ^ 64 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
    have hm := Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlt) (Rat.mul_pos (rat_inv_pos h2p) (rat_inv_pos h10p))
    rw [Rat.natCast_mul] at hm
    have hL : ((2 ^ 266 : Nat) : Rat) * (((2 ^ 266 : Nat) : Rat)⁻¹ * ((10 ^ 64 : Nat) : Rat)⁻¹) =
        ((10 ^ 64 : Nat) : Rat)⁻¹ := by
      have := Rat.ne_of_gt h2p; grind
    have hR : ((2 * 5928554968950589 + 1 : Nat) : Rat) * ((10 ^ 64 : Nat) : Rat) *
        (((2 ^ 266 : Nat) : Rat)⁻¹ * ((10 ^ 64 : Nat) : Rat)⁻¹) =
        ((2 * 5928554968950589 + 1 : Nat) : Rat) * ((2 ^ 266 : Nat) : Rat)⁻¹ := by
      have := Rat.ne_of_gt h10p; grind
    rwa [hL, hR] at hm

private theorem tinytens4_eq : tinytens 4 = F64.ofBits 0x1168062864ac6f43 := by
  unfold tinytens; simp only [show ¬ ((4 : Nat) < 4) by decide, ↓reduceIte]
  let c0 : F64 := F64.ofBits 0x0e18062864ac6f43
  have hc0 : c0.isFinite = true ∧ c0.sign = false ∧ c0.bexp = 225 ∧ c0.frac ≠ 0 ∧
      c0.mant = 6762169998536515 ∧ c0.lsbExp = -850 := by decide +kernel
  have hq : F64.ofRat (mkRat (2 ^ 53) (10 ^ 256)) = c0 := by
    apply ofRat_eq_ofBits_mid hc0.1 hc0.2.1 (by omega) hc0.2.2.2.1
    · rw [hc0.2.2.2.2.1, hc0.2.2.2.2.2, show (-850 : Int) - 1 = -((851 : Nat) : Int) by decide,
        pw_neg, pw_natCast, Rat.mkRat_eq_div, Rat.div_def]
      have hlt : (2 * 6762169998536515 - 1) * 10 ^ 256 < 2 ^ 53 * 2 ^ 851 := by decide +kernel
      have h2p : (0 : Rat) < ((2 ^ 851 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
      have h10p : (0 : Rat) < ((10 ^ 256 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
      have hm := Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlt) (Rat.mul_pos (rat_inv_pos h2p) (rat_inv_pos h10p))
      rw [Rat.natCast_mul, Rat.natCast_mul] at hm
      have hL : ((2 * 6762169998536515 - 1 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat) *
          (((2 ^ 851 : Nat) : Rat)⁻¹ * ((10 ^ 256 : Nat) : Rat)⁻¹) =
          ((2 * 6762169998536515 - 1 : Nat) : Rat) * ((2 ^ 851 : Nat) : Rat)⁻¹ := by
        have := Rat.ne_of_gt h10p; grind
      have hR : ((2 ^ 53 : Nat) : Rat) * ((2 ^ 851 : Nat) : Rat) *
          (((2 ^ 851 : Nat) : Rat)⁻¹ * ((10 ^ 256 : Nat) : Rat)⁻¹) =
          ((2 ^ 53 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat)⁻¹ := by
        have := Rat.ne_of_gt h2p; grind
      rw [hL, hR] at hm; exact hm
    · rw [hc0.2.2.2.2.1, hc0.2.2.2.2.2, show (-850 : Int) - 1 = -((851 : Nat) : Int) by decide,
        pw_neg, pw_natCast, Rat.mkRat_eq_div, Rat.div_def]
      have hlt : 2 ^ 53 * 2 ^ 851 < (2 * 6762169998536515 + 1) * 10 ^ 256 := by decide +kernel
      have h2p : (0 : Rat) < ((2 ^ 851 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
      have h10p : (0 : Rat) < ((10 ^ 256 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
      have hm := Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlt) (Rat.mul_pos (rat_inv_pos h2p) (rat_inv_pos h10p))
      rw [Rat.natCast_mul, Rat.natCast_mul] at hm
      have hL : ((2 ^ 53 : Nat) : Rat) * ((2 ^ 851 : Nat) : Rat) *
          (((2 ^ 851 : Nat) : Rat)⁻¹ * ((10 ^ 256 : Nat) : Rat)⁻¹) =
          ((2 ^ 53 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat)⁻¹ := by
        have := Rat.ne_of_gt h2p; grind
      have hR : ((2 * 6762169998536515 + 1 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat) *
          (((2 ^ 851 : Nat) : Rat)⁻¹ * ((10 ^ 256 : Nat) : Rat)⁻¹) =
          ((2 * 6762169998536515 + 1 : Nat) : Rat) * ((2 ^ 851 : Nat) : Rat)⁻¹ := by
        have := Rat.ne_of_gt h10p; grind
      rw [hL, hR] at hm; exact hm
  rw [hq]
  let c4 : F64 := F64.ofBits 0x1168062864ac6f43
  have hc4 : c4.isFinite = true ∧ c4.sign = false ∧ c4.bexp = 278 ∧ c4.mant = 6762169998536515 ∧ c4.lsbExp = -797 := by
    decide +kernel
  have hp53 : (F64.ofInt (2 ^ 53)).isFinite = true ∧ (F64.ofInt (2 ^ 53)).sign = false ∧
      (F64.ofInt (2 ^ 53)).toRat = pw 53 := by
    have h : F64.ofInt (2 ^ 53) = F64.ofBits 0x4340000000000000 := by decide +kernel
    rw [h]; decide +kernel
  have hm := mul_of_finite hp53.1 hc0.1
  have hprod_eq : (F64.ofInt (2 ^ 53)).toRat * c0.toRat = c4.toRat := by
    rw [hp53.2.2, toRat_of_finite hc0.1, hc0.2.1, ite_eq_right (by decide),
      toRat_of_finite hc4.1, hc4.2.1, ite_eq_right (by decide),
      hc0.2.2.2.2.1, hc0.2.2.2.2.2, hc4.2.2.2.1, hc4.2.2.2.2,
      Rat.mul_comm (pw 53), Rat.mul_assoc, ← pw_add]
    exact congrArg (fun x => ((6762169998536515 : Nat) : Rat) * x) (congrArg pw (by decide))
  have hc4_nz : c4.toRat ≠ 0 := by
    rw [toRat_of_finite hc4.1, hc4.2.1, ite_eq_right (by decide), hc4.2.2.2.1]
    exact Rat.ne_of_gt (Rat.mul_pos (by decide) (pw_pos _))
  rw [hprod_eq, ite_eq_right hc4_nz] at hm
  rw [hm]; exact ofRat_toRat_eq hc4.1 hc4.2.1

private theorem mul_ofBits_eq {a b c : F64}
    (haf : a.isFinite = true) (has : a.sign = false)
    (hbf : b.isFinite = true) (hbs : b.sign = false)
    (hcf : c.isFinite = true) (hcs : c.sign = false) (hcb : 1 ≤ c.bexp) (hcfr : c.frac ≠ 0)
    (he : a.lsbExp + b.lsbExp + 52 = c.lsbExp)
    (hlo : (2 * c.mant - 1) * 2 ^ 51 < a.mant * b.mant)
    (hhi : a.mant * b.mant < (2 * c.mant + 1) * 2 ^ 51) :
    F64.mul a b = c := by
  have ha_val : a.toRat = (a.mant : Rat) * pw a.lsbExp := by rw [toRat_of_finite haf, has, ite_eq_right (by decide)]
  have hb_val : b.toRat = (b.mant : Rat) * pw b.lsbExp := by rw [toRat_of_finite hbf, hbs, ite_eq_right (by decide)]
  have hab_pos : 0 < a.mant * b.mant := Nat.lt_of_le_of_lt (Nat.zero_le _) hlo
  have hprod_eq : a.toRat * b.toRat = ((a.mant * b.mant : Nat) : Rat) * pw (a.lsbExp + b.lsbExp) := by
    rw [ha_val, hb_val, Rat.natCast_mul, pw_add]; grind
  have hprod_nz : a.toRat * b.toRat ≠ 0 := by
    rw [hprod_eq]; exact Rat.ne_of_gt (Rat.mul_pos (Rat.natCast_pos.2 hab_pos) (pw_pos _))
  rw [mul_of_finite haf hbf, ite_eq_right hprod_nz, hprod_eq]
  apply ofRat_eq_ofBits_mid hcf hcs hcb hcfr
  · have h51 : pw (c.lsbExp - 1) = ((2 ^ 51 : Nat) : Rat) * pw (a.lsbExp + b.lsbExp) := by
      rw [← pw_natCast 51, ← pw_add]; exact congrArg pw (by omega)
    rw [h51, ← Rat.mul_assoc, ← Rat.natCast_mul]
    exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlo) (pw_pos _)
  · have h51 : pw (c.lsbExp - 1) = ((2 ^ 51 : Nat) : Rat) * pw (a.lsbExp + b.lsbExp) := by
      rw [← pw_natCast 51, ← pw_add]; exact congrArg pw (by omega)
    rw [h51, ← Rat.mul_assoc, ← Rat.natCast_mul]
    exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hhi) (pw_pos _)

private theorem sub_boundary_chain :
    let r1 : F64 := F64.ofBits 0x42803085e53e599c
    let r2 : F64 := F64.ofBits 0x35354fdd7f73bf3b
    let r3 : F64 := F64.ofBits 0x06afffffffffffff
    F64.mul r1 (tinytens 2) = r2 ∧ F64.mul r2 (tinytens 4) = r3 ∧
      r1.isFinite = true ∧ r1.sign = false ∧
      r2.isFinite = true ∧ r2.sign = false ∧
      r3.isFinite = true ∧ r3.sign = false ∧ r3.bexp = 106 := by
  dsimp only
  rw [tinytens2_eq, tinytens4_eq]
  have h1 : F64.mul (F64.ofBits 0x42803085e53e599c) (F64.ofBits 0x32a50ffd44f4a73d) =
      F64.ofBits 0x35354fdd7f73bf3b :=
    mul_ofBits_eq (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
      (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  have h2 : F64.mul (F64.ofBits 0x35354fdd7f73bf3b) (F64.ofBits 0x1168062864ac6f43) =
      F64.ofBits 0x06afffffffffffff :=
    mul_ofBits_eq (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
      (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
  exact ⟨h1, h2, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

theorem rat_sub_le_of_abs_sub_le {a b c : Rat} (h : Rat.abs (a - c) ≤ b) : a - b ≤ c := by
  unfold Rat.abs at h; split at h <;> grind

theorem rat_sub_le_sub_left {a b c : Rat} (h : b ≤ c) : a - c ≤ a - b := by grind

theorem rat_sub_lt_self {a b : Rat} (hb : 0 < b) : a - b < a := by grind

private theorem rat_cancel_right_inv {a b : Rat} (ha : a ≠ 0) : a * (b⁻¹ * a⁻¹) = b⁻¹ := by
  rw [Rat.mul_comm b⁻¹, ← Rat.mul_assoc, Rat.mul_inv_cancel _ ha, Rat.one_mul]

private theorem rat_cancel_mid_inv {a b c : Rat} (hb : b ≠ 0) : c * b * (b⁻¹ * a⁻¹) = c * a⁻¹ := by
  rw [Rat.mul_assoc, ← Rat.mul_assoc b, Rat.mul_inv_cancel _ hb, Rat.one_mul]

private theorem rat_cancel_far_inv {a b c : Rat} (hb : b ≠ 0) : c * b * (a⁻¹ * b⁻¹) = c * a⁻¹ := by
  rw [Rat.mul_comm a⁻¹, rat_cancel_mid_inv hb]

private theorem rat_inv_pair_cancel {a b : Rat} (ha : a ≠ 0) (hb : b ≠ 0) :
    (a⁻¹ * b⁻¹) * (a * b) = 1 := by
  rw [Rat.mul_assoc, ← Rat.mul_assoc b⁻¹, Rat.mul_comm b⁻¹ a, Rat.mul_assoc a,
    Rat.inv_mul_cancel _ hb, Rat.mul_one, Rat.inv_mul_cancel _ ha]

private def scaleDownMask (rv2 : F64) (sc : Nat) : F64 :=
  let exf := (word0 rv2 &&& Exp_mask) / 2 ^ Exp_shift
  if sc != 0 && decide (exf < 2 * P + 1) then
    let j := 2 * P + 1 - exf
    if 32 ≤ j then
      let r := setWord1 rv2 0
      if 53 ≤ j then setWord0 r ((P + 2) * Exp_msk1)
      else setWord0 r (word0 r &&& ((0xffffffff * 2 ^ (j - 32)) % 2 ^ 32))
    else setWord1 rv2 (word1 rv2 &&& ((0xffffffff * 2 ^ j) % 2 ^ 32))
  else rv2

private theorem scaleDown_ok_ge16 {rv0 rv2 : F64} {e0 sc : Nat}
    (h16 : 16 ≤ e0) (hlt : e0 < 512) (h : scaleDown rv0 e0 = .ok (rv2, sc)) :
    sc = (if (e0 / 16) &&& 16 != 0 then 2 * P else 0) ∧
    rv2 = scaleDownMask (scaleDownRaw rv0 e0) sc := by
  have he1_ne : (e0 / 16 == 0) = false := by rw [beq_eq_false_iff_ne]; omega
  have he1_lt : ¬ (32 ≤ e0 / 16) := by omega
  have hstep : ∀ (a : Bool) (b : Prop) [Decidable b] (t1 t2 t3 : Except StrtodExit (F64 × Nat)),
      a = false → ¬ b → (if a = true then t1 else if b then t2 else t3) = t3 := by
    intro a b _ t1 t2 t3 ha hb; rw [ha, ite_eq_right (by decide), ite_eq_right hb]
  let sc0 := if (e0 / 16) &&& 16 != 0 then 2 * P else 0
  let rv3 := scaleDownMask (scaleDownRaw rv0 e0) sc0
  have hdef : scaleDown rv0 e0 =
      (if rv3.isZero = true then throw .undfl else pure (rv3, sc0)) := by
    have h1 := hstep (e0 / 16 == 0) (32 ≤ e0 / 16)
      (pure (if (e0 &&& 15 != 0) = true then rv0.div (tens (e0 &&& 15)) else rv0, 0))
      (do let __r : Unit ← throw StrtodExit.undfl; pure (rv3, sc0))
      (if rv3.isZero = true then (do let __r : Unit ← throw StrtodExit.undfl; pure (rv3, sc0)) else pure (rv3, sc0))
      he1_ne he1_lt
    have h2 : scaleDown rv0 e0 =
        (if (e0 / 16 == 0) = true then pure (if (e0 &&& 15 != 0) = true then rv0.div (tens (e0 &&& 15)) else rv0, 0)
         else if 32 ≤ e0 / 16 then (do let __r : Unit ← throw StrtodExit.undfl; pure (rv3, sc0))
         else if rv3.isZero = true then (do let __r : Unit ← throw StrtodExit.undfl; pure (rv3, sc0)) else pure (rv3, sc0)) := rfl
    rw [h2, h1]
    cases hz : rv3.isZero <;> rfl
  rw [hdef] at h
  cases hz : rv3.isZero
  · rw [hz] at h
    simp only [Bool.false_eq_true, ↓reduceIte, pure, Except.pure, Except.ok.injEq, Prod.mk.injEq] at h
    exact ⟨h.2.symm, h.1.symm.trans (by dsimp only [rv3]; rw [h.2])⟩
  · rw [hz] at h
    simp only [↓reduceIte, throw, throwThe, MonadExceptOf.throw] at h; cases h

theorem scaleDown_loopPre_and_subGuard {dig : Nat → Nat} {nd e0 : Nat} {rv1 rv2 : F64} {scale : Nat}
    {V_t V : Rat}
    (hpos : 0 < e0) (hnd_pos : 1 ≤ nd) (hdig : ∀ i < nd, dig i ≤ 9) (h0 : 1 ≤ dig 0)
    (hrv1_def : let (y, z) := firstDigits dig nd; let k := min nd 16;
      rv1 = if 9 < k then F64.add (F64.mul (tens (k - 9)) (ofInt y)) (ofInt z) else ofInt y)
    (hV_lo_nk : (decFold dig (min nd 16) : Rat) * pow10Q (-(e0 : Int)) ≤ V_t)
    (hV_hi_nk : V_t < ((decFold dig (min nd 16) + 1 : Nat) : Rat) * pow10Q (-(e0 : Int)))
    (hV_eq_le16 : nd ≤ 16 → V_t = (decFold dig (min nd 16) : Rat) * pow10Q (-(e0 : Int)))
    (hV_ub : V ≤ (1 + pw (-56)) * V_t) (hV_nn : 0 ≤ V)
    (hsd : scaleDown rv1 e0 = .ok (rv2, scale)) :
    InitClose rv2 V_t scale ∧ e0 ≤ 511 ∧ LoopPre V_t scale ∧ SubGuard rv2 V_t scale := by
  let k := min nd 16
  let nk := decFold dig k
  have hnk_ge1 : 1 ≤ nk :=
    Nat.le_trans (Nat.one_le_pow _ _ (by decide)) (decFold_ge_pow10 (dig := dig) (n := k) (by omega) h0)
  have hnk_lt16 : nk < 10 ^ 16 :=
    Nat.lt_of_lt_of_le (decFold_lt (dig := dig) (n := k) (fun i hi => hdig i (by omega)))
      (Nat.pow_le_pow_right (by decide) (by omega))
  have hVlo : pow10Q (-(e0 : Int)) ≤ V_t := by
    have h1 : (1 : Rat) * pow10Q (-(e0 : Int)) ≤ (nk : Rat) * pow10Q (-(e0 : Int)) :=
      Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hnk_ge1) (Rat.le_of_lt (pow10Q_pos _))
    rw [Rat.one_mul] at h1; exact Rat.le_trans h1 hV_lo_nk
  have hVhi : V_t ≤ ((10 ^ 16 : Nat) : Rat) * pow10Q (-(e0 : Int)) :=
    Rat.le_trans (Rat.le_of_lt hV_hi_nk)
      (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (Nat.succ_le_of_lt hnk_lt16)) (Rat.le_of_lt (pow10Q_pos _)))
  have hrel := firstDigits_rv1_rel_Vt hdig hnd_pos h0 hrv1_def hV_lo_nk hV_hi_nk hV_eq_le16
  have hspec := scaleDown_spec hpos hrel.1 hrel.2.1 hVlo hVhi hV_ub hV_nn hrel.2.2.1 hrel.2.2.2
  rw [hsd] at hspec
  obtain ⟨hic, he0_le⟩ := hspec
  have hVt_pos : 0 < V_t := rat_lt_of_lt_of_le (pow10Q_pos _) hVlo
  have hsc_e0 : (scale = 0 → e0 < 256) ∧ (scale = 106 → 256 ≤ e0) := by
    by_cases h16 : 16 ≤ e0
    · have hsc_eq := (scaleDown_ok_ge16 h16 (by omega) hsd).1
      have hand16 : ∀ n : Nat, n < 32 → (n &&& 16 != 0) = decide (16 ≤ n) := by
        have h : ∀ m : Fin 32, (m.val &&& 16 != 0) = decide (16 ≤ m.val) := by decide
        intro n hn; exact h ⟨n, hn⟩
      rw [hand16 (e0 / 16) (by omega), show 2 * P = 106 from rfl] at hsc_eq
      constructor <;> intro h <;> (by_cases hge : 16 ≤ e0 / 16 <;> simp [hge] at hsc_eq <;> omega)
    · have hb : (e0 / 16 == 0) = true := beq_iff_eq.2 (by omega)
      have hsd0 : scaleDown rv1 e0 = pure (if (e0 &&& 15 != 0) = true then rv1.div (tens (e0 &&& 15)) else rv1, 0) := by
        have hif : ∀ (a : Bool) (t1 t2 : Except StrtodExit (F64 × Nat)), a = true → (if a = true then t1 else t2) = t1 := by
          intro a t1 t2 ha; rw [ha, if_pos rfl]
        exact hif (e0 / 16 == 0) _ _ hb
      rw [hsd0] at hsd
      simp only [pure, Except.pure, Except.ok.injEq, Prod.mk.injEq] at hsd
      exact ⟨fun _ => by omega, fun h => by omega⟩
  have hlp : LoopPre V_t scale := by
    refine ⟨hVt_pos, ?_, ?_⟩
    · intro hsc0
      have he0_255 : e0 ≤ 255 := by have := hsc_e0.1 hsc0; omega
      have h1 : pow10Q (-255) ≤ pow10Q (-(e0 : Int)) := pow10Q_le (by omega)
      have h2 : pw (-850) ≤ pow10Q (-255) := by
        rw [show (-850 : Int) = -((850 : Nat) : Int) from rfl, pw_neg, pw_natCast,
          show (-255 : Int) = -((255 : Nat) : Int) from rfl, pow10Q_neg_natCast]
        have hle : 10 ^ 255 ≤ 2 ^ 850 := pow10_pow_le (k := 85) (by decide : 10 ^ 3 ≤ 2 ^ 10)
        exact rat_inv_le_of_le (Rat.natCast_pos.2 (Nat.pow_pos (by decide))) (Rat.natCast_le_natCast.2 hle)
      exact Rat.le_trans h2 (Rat.le_trans h1 hVlo)
    · intro hsc106
      have he0_256 : 256 ≤ e0 := hsc_e0.2 hsc106
      have h1 : V_t ≤ ((10 ^ 16 : Nat) : Rat) * pow10Q (-256) :=
        Rat.le_trans hVhi (Rat.mul_le_mul_of_nonneg_left (pow10Q_le (by omega)) Rat.natCast_nonneg)
      have h2 : ((10 ^ 16 : Nat) : Rat) * pow10Q (-256) = pow10Q (-240) := by
        rw [show ((10 ^ 16 : Nat) : Rat) = pow10Q 16 by rw [show (16 : Int) = ((16 : Nat) : Int) from rfl, pow10Q_natCast],
          ← pow10Q_add]; exact congrArg pow10Q (by decide)
      rw [h2] at h1
      have h3 : pow10Q (-240) * pw 106 < pw (-590) := by
        have hpow : 2 ^ 696 < 10 ^ 240 := by decide +kernel
        have h10p : (0 : Rat) < ((10 ^ 240 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
        rw [show (-240 : Int) = -((240 : Nat) : Int) from rfl, pow10Q_neg_natCast]
        have hlt := Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hpow) (rat_inv_pos h10p)
        rw [Rat.mul_inv_cancel _ (Rat.ne_of_gt h10p)] at hlt
        have hmul := Rat.mul_lt_mul_of_pos_right hlt (pw_pos (-590))
        rw [Rat.one_mul, ← pw_natCast 696, Rat.mul_comm (pw (696 : Nat)),
          Rat.mul_assoc, ← pw_add, show ((696 : Nat) : Int) + -590 = 106 by decide] at hmul
        exact hmul
      exact rat_lt_of_le_of_lt (Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos 106))) h3
  have hsg : SubGuard rv2 V_t scale := by
    intro hsc106
    -- Helper: if `V_t * pw 106 < (1 - 64 * pw (-52)) * pw (-916)`, then `InitClose` forces `rv2.bexp ≤ 106`!
    have hbe_of_gap : V_t * pw 106 < (1 - 64 * pw (-52)) * pw (-916) → rv2.bexp ≤ 106 := by
      intro hgap
      apply Classical.byContradiction; intro hgt106
      have hge107 : 107 ≤ rv2.bexp := by omega
      rcases hic.2.2 with hclose | ⟨h0', _, _⟩
      · have hle : rv2.toRat - 64 * (sulp rv2 106).toRat ≤ V_t * pw 106 := by
          rw [hsc106, show ((106 : Nat) : Int) = 106 from rfl] at hclose
          exact rat_sub_le_of_abs_sub_le hclose
        have hsulp : (sulp rv2 106).toRat = pw rv2.lsbExp := by
          have h := sulp_toRat_of_scaled (hsc106 ▸ hic.1)
          have hne := hic.2.1
          simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, show ¬ (rv2.bexp < 107) by omega] at h
          have hmul := congrArg (· * pw 106) h.2.2
          rwa [Rat.mul_assoc, ← pw_add, show (-((106 : Nat) : Int)) + 106 = 0 by decide, pw_zero, Rat.mul_one,
            ← pw_add, show rv2.lsbExp - 106 + 106 = rv2.lsbExp by omega] at hmul
        have hsu_le : (sulp rv2 106).toRat ≤ pw (-52) * rv2.toRat := by
          rw [hsulp, toRat_of_finite hic.1.1, hic.1.2.1, ite_eq_right (by decide)]
          have hm : 2 ^ 52 ≤ rv2.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
          have hmq : pw 52 ≤ (rv2.mant : Rat) := by
            rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm
          have h1 := Rat.mul_le_mul_of_nonneg_left (Rat.mul_le_mul_of_nonneg_right hmq (Rat.le_of_lt (pw_pos rv2.lsbExp)))
            (Rat.le_of_lt (pw_pos (-52)))
          rwa [← Rat.mul_assoc, ← pw_add, show (-52 : Int) + 52 = 0 by decide, pw_zero, Rat.one_mul] at h1
        have hrv_ge : pw (-916) ≤ rv2.toRat := toRat_ge_of_bexp_ge hic.1.1 hic.1.2.1 (by omega) hge107
        have h1m_nn : (0 : Rat) ≤ 1 - 64 * pw (-52) := by decide +kernel
        have h1 : (1 - 64 * pw (-52)) * pw (-916) ≤ (1 - 64 * pw (-52)) * rv2.toRat :=
          Rat.mul_le_mul_of_nonneg_left hrv_ge h1m_nn
        have h2 : (1 - 64 * pw (-52)) * rv2.toRat ≤ rv2.toRat - 64 * (sulp rv2 106).toRat := by
          rw [rat_sub_mul, Rat.one_mul, Rat.mul_assoc]
          exact rat_sub_le_sub_left (Rat.mul_le_mul_of_nonneg_left hsu_le (by decide : (0 : Rat) ≤ 64))
        exact Rat.not_le.2 hgap (Rat.le_trans h1 (Rat.le_trans h2 hle))
      · omega
    have hstrong : V_t * pw 106 < pw (-916) → rv2.bexp ≤ 106 := by
      intro hlt916
      have hVt_lt : V_t < pw (-1022) := by
        have h1 := Rat.mul_lt_mul_of_pos_right hlt916 (pw_pos (-106))
        rwa [Rat.mul_assoc, ← pw_add, show (106 : Int) + -106 = 0 by decide, pw_zero, Rat.mul_one,
          ← pw_add, show (-916 : Int) + -106 = -1022 by decide] at h1
      have he0_308 : 308 ≤ e0 := by
        apply Classical.byContradiction; intro hlt308
        have h1 : 10 ^ 307 < 2 ^ 1022 := by decide +kernel
        have h2 : pw (-1022) < pow10Q (-307) := by
          rw [show (-1022 : Int) = -((1022 : Nat) : Int) from rfl, pw_neg, pw_natCast,
            show (-307 : Int) = -((307 : Nat) : Int) from rfl, pow10Q_neg_natCast]
          exact rat_inv_lt_of_lt (Rat.natCast_pos.2 (Nat.pow_pos (by decide))) (Rat.natCast_lt_natCast.2 h1)
        exact Rat.not_le.2 hVt_lt (Rat.le_of_lt (rat_lt_of_lt_of_le h2 (Rat.le_trans (pow10Q_le (by omega)) hVlo)))
      by_cases he0_324 : 324 ≤ e0
      · -- Case 2: `e0 ≥ 324` ⇒ `V_t * pw 106 < pw (-917) < (1 - 64 * pw (-52)) * pw (-916)`.
        apply hbe_of_gap
        have h1 : 2 ^ 1023 < 10 ^ 308 := by decide +kernel
        have hV308 : V_t ≤ pow10Q (-308) := by
          have h := Rat.le_trans hVhi (Rat.mul_le_mul_of_nonneg_left (pow10Q_le (by omega : -(e0 : Int) ≤ -324)) Rat.natCast_nonneg)
          rw [show ((10 ^ 16 : Nat) : Rat) = pow10Q 16 by rw [show (16 : Int) = ((16 : Nat) : Int) from rfl, pow10Q_natCast],
            ← pow10Q_add, show (16 : Int) + -324 = -308 by decide] at h
          exact h
        have hlt1023 : pow10Q (-308) < pw (-1023) := by
          rw [show (-308 : Int) = -((308 : Nat) : Int) from rfl, pow10Q_neg_natCast,
            show (-1023 : Int) = -((1023 : Nat) : Int) from rfl, pw_neg, pw_natCast]
          exact rat_inv_lt_of_lt (Rat.natCast_pos.2 (Nat.pow_pos (by decide))) (Rat.natCast_lt_natCast.2 h1)
        have h2 := Rat.mul_lt_mul_of_pos_right (rat_lt_of_le_of_lt hV308 hlt1023) (pw_pos 106)
        rw [← pw_add, show (-1023 : Int) + 106 = -917 by decide] at h2
        have h3 : pw (-917) ≤ (1 - 64 * pw (-52)) * pw (-916) := by
          rw [show (-917 : Int) = -1 + -916 by decide, pw_add]
          exact Rat.mul_le_mul_of_nonneg_right (by decide +kernel) (Rat.le_of_lt (pw_pos _))
        exact rat_lt_of_lt_of_le' h2 h3
      · -- `308 ≤ e0 ≤ 323`:
        let j : Fin 16 := ⟨e0 - 308, by omega⟩
        have he0_eq : 308 + j.val = e0 := by dsimp only [j]; omega
        have hnk_le_max : nk ≤ nMaxSub j.val := by
          apply Classical.byContradiction; intro hgt
          have hge : nMaxSub j.val + 1 ≤ nk := by omega
          have hlt_pow := nMaxSub_gt_div j; rw [he0_eq] at hlt_pow
          have h1 : pw (-1022) < ((nMaxSub j.val + 1 : Nat) : Rat) * pow10Q (-(e0 : Int)) := by
            rw [show (-1022 : Int) = -((1022 : Nat) : Int) from rfl, pw_neg, pw_natCast, pow10Q_neg_natCast]
            have h2p : (0 : Rat) < ((2 ^ 1022 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
            have h10p : (0 : Rat) < ((10 ^ e0 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
            have hmul := Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlt_pow) (Rat.mul_pos (rat_inv_pos h2p) (rat_inv_pos h10p))
            rw [Rat.natCast_mul] at hmul
            have hL : ((10 ^ e0 : Nat) : Rat) * (((2 ^ 1022 : Nat) : Rat)⁻¹ * ((10 ^ e0 : Nat) : Rat)⁻¹) =
                ((2 ^ 1022 : Nat) : Rat)⁻¹ := rat_cancel_right_inv (Rat.ne_of_gt h10p)
            have hR : ((nMaxSub j.val + 1 : Nat) : Rat) * ((2 ^ 1022 : Nat) : Rat) *
                (((2 ^ 1022 : Nat) : Rat)⁻¹ * ((10 ^ e0 : Nat) : Rat)⁻¹) =
                ((nMaxSub j.val + 1 : Nat) : Rat) * ((10 ^ e0 : Nat) : Rat)⁻¹ :=
              rat_cancel_mid_inv (Rat.ne_of_gt h2p)
            rwa [hL, hR] at hmul
          exact Rat.not_le.2 hVt_lt (Rat.le_of_lt (rat_lt_of_lt_of_le h1
            (Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hge) (Rat.le_of_lt (pow10Q_pos _))) hV_lo_nk)))
        by_cases he0_320 : e0 ≤ 320
        · -- Subcase 3a: `308 ≤ e0 ≤ 320` ⇒ `nd < 16` ⇒ `V_t = nk * 10^-e0` ⇒ `hbe_of_gap`!
          have hnd_le16 : nd ≤ 16 := by
            apply Classical.byContradiction; intro hgt16
            have hnk15 : 10 ^ 15 ≤ nk := by
              dsimp only [nk, k]; rw [show min nd 16 = 16 by omega]
              exact decFold_ge_pow10 (n := 16) (by decide) h0
            have hV307 : pow10Q (-307) ≤ V_t := by
              have h1 : ((10 ^ 15 : Nat) : Rat) * pow10Q (-320) ≤ (nk : Rat) * pow10Q (-(e0 : Int)) :=
                Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hnk15) (Rat.le_of_lt (pow10Q_pos _)))
                  (Rat.mul_le_mul_of_nonneg_left (pow10Q_le (by omega)) Rat.natCast_nonneg)
              rw [show ((10 ^ 15 : Nat) : Rat) = pow10Q 15 by rw [show (15 : Int) = ((15 : Nat) : Int) from rfl, pow10Q_natCast],
                ← pow10Q_add, show (15 : Int) + -320 = -305 by decide] at h1
              exact Rat.le_trans (pow10Q_le (by decide)) (Rat.le_trans h1 hV_lo_nk)
            have h1 : 10 ^ 307 < 2 ^ 1022 := by decide +kernel
            have h2 : pw (-1022) < pow10Q (-307) := by
              rw [show (-1022 : Int) = -((1022 : Nat) : Int) from rfl, pw_neg, pw_natCast,
                show (-307 : Int) = -((307 : Nat) : Int) from rfl, pow10Q_neg_natCast]
              exact rat_inv_lt_of_lt (Rat.natCast_pos.2 (Nat.pow_pos (by decide))) (Rat.natCast_lt_natCast.2 h1)
            exact Rat.not_le.2 hVt_lt (Rat.le_of_lt (rat_lt_of_lt_of_le h2 hV307))
          have hVt_eq : V_t = (nk : Rat) * pow10Q (-(e0 : Int)) := hV_eq_le16 hnd_le16
          apply hbe_of_gap
          rw [hVt_eq]
          let j13 : Fin 13 := ⟨e0 - 308, by omega⟩
          have hgap_nat := nMaxSub_gap_le12 j13
          rw [show 308 + j13.val = e0 by dsimp only [j13]; omega] at hgap_nat
          have hnk_gap : nk * 2 ^ 1074 < (2 ^ 52 - 64) * 10 ^ e0 :=
            Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ (show nk ≤ nMaxSub j13.val from hnk_le_max)) hgap_nat
          have h10p : (0 : Rat) < ((10 ^ e0 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
          have h2p : (0 : Rat) < ((2 ^ 1074 : Nat) : Rat) := Rat.natCast_pos.2 (Nat.pow_pos (by decide))
          have hmul := Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hnk_gap) (Rat.mul_pos (rat_inv_pos h10p) (rat_inv_pos h2p))
          rw [Rat.natCast_mul, Rat.natCast_mul] at hmul
          have hL : (nk : Rat) * ((2 ^ 1074 : Nat) : Rat) * (((10 ^ e0 : Nat) : Rat)⁻¹ * ((2 ^ 1074 : Nat) : Rat)⁻¹) =
              (nk : Rat) * pow10Q (-(e0 : Int)) := by
            rw [pow10Q_neg_natCast]; exact rat_cancel_far_inv (Rat.ne_of_gt h2p)
          have hR : ((2 ^ 52 - 64 : Nat) : Rat) * ((10 ^ e0 : Nat) : Rat) * (((10 ^ e0 : Nat) : Rat)⁻¹ * ((2 ^ 1074 : Nat) : Rat)⁻¹) =
              (1 - 64 * pw (-52)) * pw (-1022) := by
            have h10ne := Rat.ne_of_gt h10p
            have h52 : ((2 ^ 52 - 64 : Nat) : Rat) * ((2 ^ 1074 : Nat) : Rat)⁻¹ = (1 - 64 * pw (-52)) * pw (-1022) := by
              rw [show (-1022 : Int) = -((1022 : Nat) : Int) from rfl, show (-52 : Int) = -((52 : Nat) : Int) from rfl,
                pw_neg, pw_neg, pw_natCast, pw_natCast, rat_sub_mul, Rat.one_mul, Rat.mul_assoc,
                rat_natCast_sub (by decide : 64 ≤ 2 ^ 52), rat_sub_mul]
              have hsplit : ((2 ^ 1074 : Nat) : Rat) = ((2 ^ 52 : Nat) : Rat) * ((2 ^ 1022 : Nat) : Rat) := by
                rw [← Rat.natCast_mul, ← Nat.pow_add]
              have hne52 : ((2 ^ 52 : Nat) : Rat) ≠ 0 := by decide
              have hne1022 : ((2 ^ 1022 : Nat) : Rat) ≠ 0 :=
                Rat.ne_of_gt (Rat.natCast_pos.2 (Nat.pow_pos (by decide)))
              have hne1074 : ((2 ^ 1074 : Nat) : Rat) ≠ 0 :=
                Rat.ne_of_gt (Rat.natCast_pos.2 (Nat.pow_pos (by decide)))
              have hinv_prod : ((2 ^ 52 : Nat) : Rat)⁻¹ * ((2 ^ 1022 : Nat) : Rat)⁻¹ = ((2 ^ 1074 : Nat) : Rat)⁻¹ := by
                have hmul1 : (((2 ^ 52 : Nat) : Rat)⁻¹ * ((2 ^ 1022 : Nat) : Rat)⁻¹) * ((2 ^ 1074 : Nat) : Rat) = 1 := by
                  rw [hsplit]; exact rat_inv_pair_cancel hne52 hne1022
                have h := congrArg (· * ((2 ^ 1074 : Nat) : Rat)⁻¹) hmul1
                rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ hne1074, Rat.mul_one, Rat.one_mul] at h
              have h2_52 : ((2 ^ 52 : Nat) : Rat) * ((2 ^ 1074 : Nat) : Rat)⁻¹ = ((2 ^ 1022 : Nat) : Rat)⁻¹ := by
                rw [← hinv_prod, ← Rat.mul_assoc, Rat.mul_inv_cancel _ hne52, Rat.one_mul]
              rw [h2_52, hinv_prod, show ((64 : Nat) : Rat) = 64 from rfl]
            have heq : ((2 ^ 52 - 64 : Nat) : Rat) * ((10 ^ e0 : Nat) : Rat) *
                (((10 ^ e0 : Nat) : Rat)⁻¹ * ((2 ^ 1074 : Nat) : Rat)⁻¹) =
                ((2 ^ 52 - 64 : Nat) : Rat) * ((2 ^ 1074 : Nat) : Rat)⁻¹ :=
              rat_cancel_mid_inv h10ne
            rw [heq, h52]
          rw [hL, hR] at hmul
          have hmul106 := Rat.mul_lt_mul_of_pos_right hmul (pw_pos 106)
          rw [Rat.mul_assoc (1 - 64 * pw (-52)), ← pw_add, show (-1022 : Int) + 106 = -916 by decide] at hmul106
          exact hmul106
        · -- Subcase 3b: `e0 ∈ {321, 322, 323}`! `e0 / 16 = 20` (`tinytens 2` and `tinytens 4`)!
          have he0_cases : (e0 = 321 ∧ nk ≤ 22250738585072) ∨
              (e0 = 322 ∧ nk ≤ 222507385850720) ∨ (e0 = 323 ∧ nk ≤ 2225073858507201) := by
            have h13 : e0 = 321 ∨ e0 = 322 ∨ e0 = 323 := by omega
            rcases h13 with rfl | rfl | rfl
            · left; exact ⟨rfl, hnk_le_max⟩
            · right; left; exact ⟨rfl, hnk_le_max⟩
            · right; right; exact ⟨rfl, hnk_le_max⟩
          have hnk_lt53 : nk < 2 ^ 53 := by
            rcases he0_cases with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, h⟩ <;> omega
          have hrv1_eq_nk : rv1.toRat = (nk : Rat) := by
            have ht := firstDigits_rv1_tight hdig hnd_pos h0
            dsimp only at ht hrv1_def; rw [← hrv1_def] at ht
            exact ht.2.2.1 hnk_lt53
          -- Bound `d1 := F64.div rv1 (tens (e0 - 320))` by `r1 := F64.ofBits 0x42803085e53e599c`!
          let r1 : F64 := F64.ofBits 0x42803085e53e599c
          let r2 : F64 := F64.ofBits 0x35354fdd7f73bf3b
          let r3 : F64 := F64.ofBits 0x06afffffffffffff
          have hchain := sub_boundary_chain
          dsimp only at hchain
          obtain ⟨hr12, hr23, hr1f, hr1s, hr2f, hr2s, hr3f, hr3s, hr3b⟩ := hchain
          let d1 := F64.div rv1 (tens (e0 - 320))
          have hd1_ok : d1.isFinite = true ∧ d1.sign = false ∧ d1.toRat ≤ r1.toRat := by
            have ht := tens_exact (e0 - 320) (by omega)
            have ht_pos : 0 < (tens (e0 - 320)).toRat := by rw [ht.2]; exact Rat.natCast_pos.2 (Nat.pow_pos (by decide))
            have ht_nz : (tens (e0 - 320)).isZero = false := by
              cases hz : (tens (e0 - 320)).isZero
              · rfl
              · exfalso; rw [eq_zero_of_isZero hz, zero_toRat] at ht_pos; exact Rat.lt_irrefl ht_pos
            have hq_pos : 0 < (nk : Rat) / ((10 ^ (e0 - 320) : Nat) : Rat) := by
              rw [Rat.div_def]
              exact Rat.mul_pos (Rat.natCast_pos.2 (by omega)) (rat_inv_pos (Rat.natCast_pos.2 (Nat.pow_pos (by decide))))
            have hdiv_eq : d1 = ofRat ((nk : Rat) / ((10 ^ (e0 - 320) : Nat) : Rat)) := by
              dsimp only [d1]; have h := div_of_finite hrel.1 ht.1 ht_nz
              rw [hrv1_eq_nk, ht.2, ite_eq_right (Rat.ne_of_gt hq_pos)] at h
              exact h
            have hq_le : (nk : Rat) / ((10 ^ (e0 - 320) : Nat) : Rat) ≤ r1.toRat := by
              have hr1_val : r1.toRat = ((4556951262222748 : Nat) : Rat) * pw (-11) := by decide +kernel
              rw [hr1_val, Rat.div_def]
              rcases he0_cases with ⟨rfl, hle⟩ | ⟨rfl, hle⟩ | ⟨rfl, hle⟩
              · have h1 : (nk : Rat) ≤ (22250738585072 : Rat) := Rat.natCast_le_natCast.2 hle
                have h2 : (22250738585072 : Rat) * ((10 ^ 1 : Nat) : Rat)⁻¹ ≤ ((4556951262222748 : Nat) : Rat) * pw (-11) := by decide +kernel
                exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 (by decide +kernel)) h2
              · have h1 : (nk : Rat) ≤ (222507385850720 : Rat) := Rat.natCast_le_natCast.2 hle
                have h2 : (222507385850720 : Rat) * ((10 ^ 2 : Nat) : Rat)⁻¹ ≤ ((4556951262222748 : Nat) : Rat) * pw (-11) := by decide +kernel
                exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 (by decide +kernel)) h2
              · have h1 : (nk : Rat) ≤ (2225073858507201 : Rat) := Rat.natCast_le_natCast.2 hle
                have h2 : (2225073858507201 : Rat) * ((10 ^ 3 : Nat) : Rat)⁻¹ ≤ ((4556951262222748 : Nat) : Rat) * pw (-11) := by decide +kernel
                exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 (by decide +kernel)) h2
            have hq_nn : 0 ≤ (nk : Rat) / ((10 ^ (e0 - 320) : Nat) : Rat) := Rat.le_of_lt hq_pos
            have hq_lim : Rat.abs ((nk : Rat) / ((10 ^ (e0 - 320) : Nat) : Rat)) < overflowLimit := by
              rw [abs_of_nonneg hq_nn]; exact rat_lt_of_le_of_lt hq_le (toRat_lt_overflowLimit hr1f hr1s)
            rw [hdiv_eq]
            exact ⟨(ofRat_isFinite _).2 hq_lim, ofRat_nonneg_sign_false hq_nn,
              ofRat_le_of_rep' (toRat_rep hr1f) hq_le ((ofRat_isFinite _).2 hq_lim)⟩
          have ht2 := tinytens_rel 2 (by decide)
          have ht4 := tinytens_rel 4 (by decide)
          have hm1 := f64_mul_mono hd1_ok.1 hd1_ok.2.1 hr1f hr1s ht2.1 ht2.2.1 hd1_ok.2.2 (by rw [hr12]; exact hr2f)
          rw [hr12] at hm1
          have hm2 := f64_mul_mono hm1.1 hm1.2.1 hr2f hr2s ht4.1 ht4.2.1 hm1.2.2 (by rw [hr23]; exact hr3f)
          rw [hr23] at hm2
          let raw := F64.mul (F64.mul d1 (tinytens 2)) (tinytens 4)
          have hraw_lt : raw.toRat < pw (-916) :=
            rat_lt_of_le_of_lt hm2.2.2 (toRat_lt_of_bexp_le (b := 106) hr3f hr3s (by omega))
          have hraw_be : raw.bexp ≤ 106 :=
            bexp_le_106_of_toRat_lt hm2.1 hm2.2.1 hraw_lt
          have hraw_eq : scaleDownRaw rv1 e0 = raw := by
            unfold scaleDownRaw; dsimp only
            have he1_20 : e0 / 16 = 20 := by omega
            have hi_val : e0 &&& 15 = e0 - 320 := by
              have : e0 &&& 15 = e0 % 16 := Nat.and_two_pow_sub_one_eq_mod e0 4; omega
            have hi_ne0 : ((e0 - 320) != 0) = true := by rw [bne_iff_ne]; omega
            rw [he1_20, hi_val, hi_ne0, ite_eq_left rfl]
            show List.foldl _ d1 [0, 1, 2, 3, 4] = raw
            simp only [List.foldl_cons, List.foldl_nil,
              show ((20 / 2 ^ 0) &&& 1 != 0) = false by decide,
              show ((20 / 2 ^ 1) &&& 1 != 0) = false by decide,
              show ((20 / 2 ^ 2) &&& 1 != 0) = true by decide,
              show ((20 / 2 ^ 3) &&& 1 != 0) = false by decide,
              show ((20 / 2 ^ 4) &&& 1 != 0) = true by decide,
              Bool.false_eq_true, ↓reduceIte]
            rfl
          have hrv2_m := (scaleDown_ok_ge16 (by omega) (by omega) hsd).2
          rw [hraw_eq, hsc106] at hrv2_m
          have hms := scaleDown_mask_spec hm2.1 hm2.2.1 (show raw.bexp ≤ 1000 by omega)
          have hms' : (let rv3 := scaleDownMask raw 106;
              (raw.bexp ≤ 54 → rv3 = mkWords (55 * Exp_msk1) 0) ∧
              (55 ≤ raw.bexp → raw.bexp < 107 → rv3.bexp = raw.bexp)) :=
            ⟨hms.2.2.2.2.2.2.1, fun h1 h2 => (hms.2.2.2.2.2.2.2.1 h1 h2).1⟩
          rw [← hrv2_m] at hms'
          by_cases h54 : raw.bexp ≤ 54
          · rw [hms'.1 h54]; decide
          · rw [hms'.2 (by omega) (by omega)]; exact hraw_be
    exact ⟨fun hlt => Rat.le_of_lt (toRat_lt_of_bexp_le hic.1.1 hic.1.2.1 (hstrong hlt)),
           fun hlt => hstrong (rat_lt_trans hlt (rat_sub_lt_self (pw_pos (-969))))⟩
  exact ⟨hic, he0_le, hlp, hsg⟩

/-! ## `bexp` bounds from `LoopPre`, and `strtodStep` `bcnd` preservation -/

theorem bexp_bounds_of_loopPre {rv : F64} {V_t : Rat} {scale : Nat}
    (hv : ScaledValid rv scale) (hlp : LoopPre V_t scale)
    (hclose : Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ 65 * (sulp rv scale).toRat) :
    (scale = 0 → 160 ≤ rv.bexp) ∧ (scale = 106 → rv.bexp < 1000) := by
  constructor
  · intro hsc0; subst hsc0
    have hV850 := hlp.2.1 rfl
    have hbe108 : 108 ≤ rv.bexp := by rcases hv.2.2 with ⟨_, h⟩ | ⟨h, _⟩ <;> omega
    have hsulp : (sulp rv 0).toRat = pw rv.lsbExp := by
      have h := (sulp_toRat_of_scaled hv).2.2
      simpa only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero, pw_zero, Rat.mul_one, ↓reduceIte] using h
    have hsu_le : (sulp rv 0).toRat ≤ pw (-52) * rv.toRat := by
      rw [hsulp, toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
      have hm : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
      have hmq : pw 52 ≤ (rv.mant : Rat) := by
        rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm
      have h1 := Rat.mul_le_mul_of_nonneg_left (Rat.mul_le_mul_of_nonneg_right hmq (Rat.le_of_lt (pw_pos rv.lsbExp)))
        (Rat.le_of_lt (pw_pos (-52)))
      rwa [← Rat.mul_assoc, ← pw_add, show (-52 : Int) + 52 = 0 by decide, pw_zero, Rat.one_mul] at h1
    have hV_le : V_t ≤ rv.toRat + 65 * (sulp rv 0).toRat := by
      rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at hclose
      have hle : ∀ {a b c : Rat}, Rat.abs (a - c) ≤ b → c ≤ a + b := fun h => by
        unfold Rat.abs at h; split at h <;> grind
      exact hle hclose
    have h2 : rv.toRat + 65 * (sulp rv 0).toRat ≤ 2 * rv.toRat := by
      have hnn := toRat_nonneg_of_sign_false hv.1 hv.2.1
      have h65 : 65 * pw (-52) ≤ 1 := by decide +kernel
      have h1 : 65 * (sulp rv 0).toRat ≤ rv.toRat := by
        have := Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hsu_le (by decide : (0 : Rat) ≤ 65))
          (by rw [← Rat.mul_assoc]; exact Rat.mul_le_mul_of_nonneg_right h65 hnn)
        rwa [Rat.one_mul] at this
      have hstep : ∀ {a b : Rat}, b ≤ a → a + b ≤ 2 * a := fun h => by grind
      exact hstep h1
    have hrv_ge : pw (-851) ≤ rv.toRat := by
      have h1 : pw (-850) ≤ 2 * rv.toRat := Rat.le_trans hV850 (Rat.le_trans hV_le h2)
      have h2' := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt (pw_pos (-1)))
      rw [← pw_add, show (-1 : Int) + -850 = -851 by decide, ← Rat.mul_assoc,
        show pw (-1) * 2 = 1 by decide +kernel, Rat.one_mul] at h2'
      exact h2'
    apply Classical.byContradiction; intro hlt160
    have hrv_lt : rv.toRat < pw (-863) :=
      toRat_lt_of_bexp_le hv.1 hv.2.1 (show rv.bexp ≤ 159 by omega)
    exact Rat.not_le.2 (rat_lt_trans hrv_lt (pw_lt (by decide : (-863 : Int) < -851))) hrv_ge
  · intro hsc106; subst hsc106
    have hV590 := hlp.2.2 rfl
    apply Classical.byContradiction; intro hge1000
    have hge1000' : 1000 ≤ rv.bexp := by omega
    have hsulp : (sulp rv 106).toRat = pw rv.lsbExp := by
      have h := sulp_toRat_of_scaled hv
      have hne : rv ≠ d0 := by intro hc; rw [hc, d0_facts.2.2.1] at hge1000'; omega
      simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, show ¬ (rv.bexp < 107) by omega] at h
      have hmul := congrArg (· * pw 106) h.2.2
      rwa [Rat.mul_assoc, ← pw_add, show (-((106 : Nat) : Int)) + 106 = 0 by decide, pw_zero, Rat.mul_one,
        ← pw_add, show rv.lsbExp - 106 + 106 = rv.lsbExp by omega] at hmul
    have hsu_le : (sulp rv 106).toRat ≤ pw (-52) * rv.toRat := by
      rw [hsulp, toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
      have hm : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
      have hmq : pw 52 ≤ (rv.mant : Rat) := by
        rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm
      have h1 := Rat.mul_le_mul_of_nonneg_left (Rat.mul_le_mul_of_nonneg_right hmq (Rat.le_of_lt (pw_pos rv.lsbExp)))
        (Rat.le_of_lt (pw_pos (-52)))
      rwa [← Rat.mul_assoc, ← pw_add, show (-52 : Int) + 52 = 0 by decide, pw_zero, Rat.one_mul] at h1
    have hrv_ge : pw (-23) ≤ rv.toRat := toRat_ge_of_bexp_ge hv.1 hv.2.1 (by omega) hge1000'
    have h65 : 65 * pw (-52) ≤ (1 / 2 : Rat) := by decide +kernel
    have hle : rv.toRat - 65 * (sulp rv 106).toRat ≤ V_t * pw 106 := by
      rw [show ((106 : Nat) : Int) = 106 from rfl] at hclose
      exact rat_sub_le_of_abs_sub_le hclose
    have hhalf : (1 / 2 : Rat) * rv.toRat ≤ rv.toRat - 65 * (sulp rv 106).toRat := by
      have hnn := toRat_nonneg_of_sign_false hv.1 hv.2.1
      have h1 : 65 * (sulp rv 106).toRat ≤ (1 / 2 : Rat) * rv.toRat :=
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hsu_le (by decide))
          (by rw [← Rat.mul_assoc]; exact Rat.mul_le_mul_of_nonneg_right h65 hnn)
      have hstep : ∀ {a b : Rat}, b ≤ (1 / 2 : Rat) * a → (1 / 2 : Rat) * a ≤ a - b := fun h => by grind
      exact hstep h1
    have h24 : pw (-24) ≤ (1 / 2 : Rat) * rv.toRat := by
      rw [show (-24 : Int) = -1 + -23 by decide, pw_add, show pw (-1) = 1 / 2 by decide +kernel]
      exact Rat.mul_le_mul_of_nonneg_left hrv_ge (by decide +kernel)
    exact Rat.not_le.2 (rat_lt_trans hV590 (pw_lt (by decide : (-590 : Int) < -24)))
      (Rat.le_trans h24 (Rat.le_trans hhalf hle))

/-- Standalone copy of the `finishUp` closure inside `adjustStep`. -/
def strtodFinishUp (scale nd bcnd : Nat) (dsign : Bool) (rv' : F64) (y : Nat) (aadj : F64) : Step :=
  let z := word0 rv' &&& Exp_mask
  if bcnd == nd && scale == 0 && y == z then
    let L := aadj.truncInt
    let a := F64.sub aadj (F64.ofInt L)
    if dsign || word1 rv' != 0 || (word0 rv' &&& Bndry_mask) != 0 then
      if F64.lt a (F64.ofRat (mkRat 4999999 10000000)) ||
          F64.gt a (F64.ofRat (mkRat 5000001 10000000)) then .brk rv' bcnd
      else .cont rv' bcnd
    else if F64.lt a (F64.div (F64.ofRat (mkRat 4999999 10000000)) d2) then .brk rv' bcnd
    else .cont rv' bcnd
  else .cont rv' bcnd

private def StepBcnd (P_brk P_cont : Nat → Prop) (P_exit : Prop) : Step → Prop
  | .brk _ b => P_brk b
  | .cont _ b => P_cont b
  | .exit _ => P_exit

private theorem stepBcnd_ite {P_brk P_cont : Nat → Prop} {P_exit : Prop}
    {c : Prop} [Decidable c] {a b : Step}
    (ha : StepBcnd P_brk P_cont P_exit a) (hb : StepBcnd P_brk P_cont P_exit b) :
    StepBcnd P_brk P_cont P_exit (if c then a else b) := by
  by_cases hc : c
  · rw [ite_eq_left hc]; exact ha
  · rw [ite_eq_right hc]; exact hb

private theorem stepBcnd_mono {P1 Q1 P2 Q2 : Nat → Prop} {E1 E2 : Prop} {s : Step}
    (h1 : ∀ b, P1 b → Q1 b) (h2 : ∀ b, P2 b → Q2 b) (he : E1 → E2)
    (hs : StepBcnd P1 P2 E1 s) : StepBcnd Q1 Q2 E2 s := by
  cases s with
  | brk _ b => exact h1 b hs
  | cont _ b => exact h2 b hs
  | exit _ => exact he hs

theorem strtodFinishUp_bcnd (scale nd bcnd : Nat) (dsign : Bool) (rv' : F64) (y : Nat) (aadj : F64) :
    match strtodFinishUp scale nd bcnd dsign rv' y aadj with
    | .brk _ b => b = bcnd
    | .cont _ b => b = bcnd
    | .exit _ => False := by
  change StepBcnd (· = bcnd) (· = bcnd) False (strtodFinishUp scale nd bcnd dsign rv' y aadj)
  unfold strtodFinishUp
  refine stepBcnd_ite (stepBcnd_ite (stepBcnd_ite rfl rfl) (stepBcnd_ite rfl rfl)) rfl

theorem adjustStep_bcnd_eq (rv : F64) (scale nd bcnd : Nat) (dsign : Bool) (delta bs : Bigint) :
    match adjustStep rv scale nd bcnd dsign delta bs with
    | .brk _ b => b = bcnd
    | .cont _ b => b = bcnd
    | .exit _ => True := by
  change StepBcnd (· = bcnd) (· = bcnd) True (adjustStep rv scale nd bcnd dsign delta bs)
  have hfin : ∀ rv' y aa, StepBcnd (· = bcnd) (· = bcnd) True (strtodFinishUp scale nd bcnd dsign rv' y aa) :=
    fun rv' y aa => stepBcnd_mono (fun _ h => h) (fun _ h => h) (fun _ => trivial)
      (strtodFinishUp_bcnd scale nd bcnd dsign rv' y aa)
  have hgo : ∀ aa aa1, StepBcnd (· = bcnd) (· = bcnd) True (let y := word0 rv &&& Exp_mask
      if y == Exp_msk1 * (1024 + Bias - 1) then
        let rv1 := setWord0 rv (word0 rv + 2 ^ 32 - P * Exp_msk1)
        let rv2 := F64.add rv1 (F64.mul aa1 (ulpD rv1))
        if Exp_msk1 * (1024 + Bias - P) ≤ (word0 rv2 &&& Exp_mask) then
          if word0 rv == Big0 && word1 rv == Big1 then Step.exit .ovfl
          else Step.cont (mkWords Big0 Big1) bcnd
        else strtodFinishUp scale nd bcnd dsign (setWord0 rv2 (word0 rv2 + P * Exp_msk1)) y aa
      else
        let (aadj', aadj1') :=
          if scale != 0 && decide (y ≤ 2 * P * Exp_msk1) then
            let (a2, a12) :=
              if F64.le aa (F64.ofInt 0x7fffffff) then
                let z0 := (aa.truncInt).toNat; let z := if z0 ≤ 0 then 1 else z0; let a := F64.ofInt z
                (a, if dsign then a else a.neg)
              else (aa, aa1)
            (a2, setWord0 a12 (word0 a12 + (2 * P + 1) * Exp_msk1 + 2 ^ 32 - y))
          else (aa, aa1)
        strtodFinishUp scale nd bcnd dsign (F64.add rv (F64.mul aadj1' (ulpD rv))) y aadj') := by
    intro aa aa1
    exact stepBcnd_ite (stepBcnd_ite (stepBcnd_ite trivial rfl) (hfin _ _ _)) (hfin _ _ _)
  unfold adjustStep
  exact stepBcnd_ite (stepBcnd_ite (hgo _ _) (stepBcnd_ite (stepBcnd_ite (stepBcnd_ite rfl trivial) (hgo _ _)) (hgo _ _))) (hgo _ _)

theorem strtodStepCont_bcnd_eq (rv : F64) (scale nd bcnd : Nat) (odd : Bool) (delta0 bs : Bigint) :
    match strtodStepCont rv scale nd bcnd odd delta0 bs with
    | .brk _ b => b = bcnd ∨ b = nd
    | .cont _ b => b = bcnd
    | .exit _ => True := by
  change StepBcnd (fun b => b = bcnd ∨ b = nd) (· = bcnd) True (strtodStepCont rv scale nd bcnd odd delta0 bs)
  have hdrop : ∀ b, (b = bcnd ∨ b = nd) →
      StepBcnd (fun b' => b' = bcnd ∨ b' = nd) (· = bcnd) True (dropDown rv scale nd b) := by
    intro b hb; unfold dropDown
    exact stepBcnd_ite (stepBcnd_ite hb (stepBcnd_ite hb trivial)) hb
  have hadj : ∀ b, b = bcnd → StepBcnd (fun b' => b' = bcnd ∨ b' = nd) (· = bcnd) True
      (adjustStep rv scale nd b delta0.sign { delta0 with sign := false } bs) := by
    intro b hb; rw [hb]
    exact stepBcnd_mono (fun _ h => Or.inl h) (fun _ h => h) (fun _ => trivial)
      (adjustStep_bcnd_eq rv scale nd bcnd delta0.sign { delta0 with sign := false } bs)
  have htail : ∀ (i : Int) (b : Nat), (b = bcnd ∨ b = nd) → (i ≤ 0 ∨ b = bcnd) →
      StepBcnd (fun b' => b' = bcnd ∨ b' = nd) (· = bcnd) True
        (if i < 0 then
          if delta0.sign || word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0
              || decide ((word0 rv &&& Exp_mask) ≤ (2 * P + 1) * Exp_msk1) then .brk rv b
          else if ({ delta0 with sign := false } : Bigint).x0 == 0 && ({ delta0 with sign := false } : Bigint).wds ≤ 1 then .brk rv b
          else if 0 < cmp (lshift { delta0 with sign := false } 1) bs then dropDown rv scale nd b else .brk rv b
        else if i == 0 then
          let afterBoundary : Step :=
            if !odd then .brk rv b
            else if delta0.sign then .brk (F64.add rv (sulp rv scale)) b
            else
              let r := F64.sub rv (sulp rv scale)
              if r.isZero then if nd < b then .brk r b else .exit .undfl
              else .brk r b
          if delta0.sign then
            if (word0 rv &&& Bndry_mask) == Bndry_mask && word1 rv == word1Top rv scale then
              .brk (mkWords ((word0 rv &&& Exp_mask) + Exp_msk1) 0) b
            else afterBoundary
          else if (word0 rv &&& Bndry_mask) == 0 && word1 rv == 0 then dropDown rv scale nd b
          else afterBoundary
        else adjustStep rv scale nd b delta0.sign { delta0 with sign := false } bs) := by
    intro i b hb hib
    have hab : StepBcnd (fun b' => b' = bcnd ∨ b' = nd) (· = bcnd) True
        (if !odd then .brk rv b
         else if delta0.sign then .brk (F64.add rv (sulp rv scale)) b
         else
           let r := F64.sub rv (sulp rv scale)
           if r.isZero then if nd < b then .brk r b else .exit .undfl
           else .brk r b) :=
      stepBcnd_ite hb (stepBcnd_ite hb (stepBcnd_ite (stepBcnd_ite hb trivial) hb))
    by_cases hilt : i < 0
    · rw [ite_eq_left hilt]
      exact stepBcnd_ite hb (stepBcnd_ite hb (stepBcnd_ite (hdrop b hb) hb))
    · rw [ite_eq_right hilt]
      by_cases hi0 : (i == 0) = true
      · rw [ite_eq_left hi0]
        exact stepBcnd_ite (stepBcnd_ite hb hab) (stepBcnd_ite (hdrop b hb) hab)
      · rw [ite_eq_right hi0]
        have hi_ne0 : i ≠ 0 := by rw [← beq_eq_false_iff_ne]; exact Bool.eq_false_iff.2 hi0
        have hb_eq : b = bcnd := by rcases hib with hle | heq; omega; exact heq
        exact hadj b hb_eq
  unfold strtodStepCont; dsimp only
  by_cases h1 : (decide (nd < bcnd) && decide (cmp { delta0 with sign := false } bs ≤ 0)) = true
  · rw [ite_eq_left h1]
    by_cases h2 : delta0.sign = true
    · rw [ite_eq_left h2]; exact Or.inl rfl
    · rw [ite_eq_right h2]
      by_cases h3 : (word1 rv == 0 && (word0 rv &&& Bndry_mask) == 0) = true
      · rw [ite_eq_left h3]
        by_cases h4 : 2 ≤ (((word0 rv &&& Exp_mask) / 2 ^ Exp_shift : Nat) : Int) - (scale : Int)
        · rw [ite_eq_left h4]; exact Or.inl rfl
        · rw [ite_eq_right h4]; exact htail (-1) nd (Or.inr rfl) (Or.inl (by decide))
      · rw [ite_eq_right h3]; exact htail (-1) nd (Or.inr rfl) (Or.inl (by decide))
  · rw [ite_eq_right h1]; exact htail (cmp { delta0 with sign := false } bs) bcnd (Or.inl rfl) (Or.inr rfl)

theorem strtodStep_bcnd_eq (bd0 : Bigint) (e : Int) (nd scale bcnd : Nat) (rv : F64) :
    match strtodStep bd0 e nd scale bcnd rv with
    | .brk _ b => b = bcnd ∨ b = nd
    | .cont _ b => b = bcnd
    | .exit _ => True :=
  strtodStepCont_bcnd_eq rv scale nd bcnd _ _ _

/-! ## Exact F64 arithmetic helpers for `adjustStep` -/

theorem ulpD_spec_of_normal {rv : F64} (hf : rv.isFinite = true) (hs : rv.sign = false)
    (hb : 53 ≤ rv.bexp) :
    (ulpD rv).isFinite = true ∧ (ulpD rv).sign = false ∧ (ulpD rv).toRat = pw rv.lsbExp := by
  have h := ulpSpec_proven rv hs (by omega) hf
  have hbits : (ulpD rv).bits = (rv.bexp - 52) * 2 ^ 52 := by
    have hlt := bexp_lt_2047 hf
    have h1 := word0_exp_mask_eq hs
    unfold ulpD mkWords
    rw [h1, show Exp_msk1 = 2 ^ 20 by decide, show P = 53 by rfl]
    have hsub : (rv.bexp * 2 ^ 20 + 2 ^ 32 - 52 * 2 ^ 20) % 2 ^ 32 = (rv.bexp - 52) * 2 ^ 20 := by
      rw [show rv.bexp * 2 ^ 20 + 2 ^ 32 - 52 * 2 ^ 20 = 2 ^ 32 + (rv.bexp - 52) * 2 ^ 20 by omega,
        Nat.add_mod_left, Nat.mod_eq_of_lt (by omega)]
    rw [hsub, bits_ofBits_of_lt (by omega)]; omega
  have huf : (ulpD rv).isFinite = true := by
    rw [isFinite_eq]; show ((ulpD rv).bits / 2 ^ 52) % 2048 ≠ 2047; rw [hbits]
    have := bexp_lt_2047 hf; omega
  have hus : (ulpD rv).sign = false := by
    show decide (2 ^ 63 ≤ (ulpD rv).bits) = false; rw [hbits]
    have := bexp_lt_2047 hf
    rw [decide_eq_false_iff_not]; omega
  exact ⟨huf, hus, h.1⟩

theorem mul_pow2_exact {x p : F64} {e : Int}
    (hxf : x.isFinite = true) (hpf : p.isFinite = true) (_hps : p.sign = false)
    (hp_val : p.toRat = pw e)
    (hlo : -1022 ≤ x.lsbExp + e) (hhi : (x.bexp : Int) + e ≤ 2046) (hxb1 : 1 ≤ x.bexp) :
    (F64.mul x p).isFinite = true ∧ (F64.mul x p).sign = x.sign ∧
      (F64.mul x p).toRat = x.toRat * pw e := by
  have hrep : Rep binary64 (x.toRat * pw e) := by
    refine ⟨x.mant, x.lsbExp + e, mant_lt x, by show (-1074 : Int) ≤ x.lsbExp + e; omega, ?_⟩
    rw [toRat_of_finite hxf, pw_add, ← Rat.mul_assoc]
    cases x.sign
    · left; simp only [Bool.false_eq_true, ↓reduceIte]
    · right; simp only [↓reduceIte, Rat.neg_mul]
  have hlim : Rat.abs (x.toRat * pw e) < overflowLimit := by
    have hab : Rat.abs (x.toRat * pw e) = (x.mant : Rat) * pw (x.lsbExp + e) := by
      rw [toRat_of_finite hxf, pw_add, ← Rat.mul_assoc]
      cases x.sign
      · simp only [Bool.false_eq_true, ↓reduceIte]
        exact abs_of_nonneg (Rat.mul_nonneg (Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))) (Rat.le_of_lt (pw_pos _)))
      · simp only [↓reduceIte, Rat.neg_mul, abs_neg]
        exact abs_of_nonneg (Rat.mul_nonneg (Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))) (Rat.le_of_lt (pw_pos _)))
    rw [hab]
    have hm : x.mant ≤ 2 ^ 53 - 1 := by have := mant_lt x; omega
    have hl : x.lsbExp + e ≤ 971 := by unfold F64.lsbExp; omega
    have hle : (x.mant : Rat) * pw (x.lsbExp + e) ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 :=
      Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _)))
        (Rat.mul_le_mul_of_nonneg_left (pw_le hl) Rat.natCast_nonneg)
    have hlt : ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 < overflowLimit := by
      unfold overflowLimit
      rw [show (971 : Int) = 1 + 970 by decide, pw_add, pw_one, ← Rat.mul_assoc]
      exact Rat.mul_lt_mul_of_pos_right (by decide +kernel) (pw_pos 970)
    exact rat_lt_of_le_of_lt hle hlt
  have hxnz : x.toRat ≠ 0 := by
    rw [toRat_of_finite hxf]
    have hm_pos : 0 < x.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
    have hp_pos := Rat.mul_pos (Rat.natCast_pos.2 hm_pos) (pw_pos x.lsbExp)
    cases x.sign
    · simp only [Bool.false_eq_true, ↓reduceIte]; exact Rat.ne_of_gt hp_pos
    · simp only [↓reduceIte]; exact Rat.ne_of_lt (by grind)
  have hprod_nz : x.toRat * p.toRat ≠ 0 := by
    rw [hp_val]; intro h0
    have h1 := congrArg (· * pw (-e)) h0
    rw [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, Rat.zero_mul] at h1
    exact hxnz h1
  have hm := mul_of_finite hxf hpf
  rw [ite_eq_right hprod_nz, hp_val] at hm
  rw [hm]
  refine ⟨(ofRat_isFinite _).2 hlim, ?_, ofRat_exact hrep hlim⟩
  have hex := ofRat_exact hrep hlim
  cases hsx : x.sign
  · have hx_pos : 0 < x.toRat := by
      rw [toRat_of_finite hxf, hsx, ite_eq_right (by decide)]
      have hm_pos : 0 < x.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
      exact Rat.mul_pos (Rat.natCast_pos.2 hm_pos) (pw_pos x.lsbExp)
    exact ofRat_nonneg_sign_false (Rat.le_of_lt (Rat.mul_pos hx_pos (pw_pos e)))
  · have hx_neg : x.toRat < 0 := by
      rw [toRat_of_finite hxf, hsx, ite_eq_left rfl]
      have hm_pos : 0 < x.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
      have := Rat.mul_pos (Rat.natCast_pos.2 hm_pos) (pw_pos x.lsbExp); grind
    have hp_neg : x.toRat * pw e < 0 := by
      have := Rat.mul_lt_mul_of_pos_right hx_neg (pw_pos e); rwa [Rat.zero_mul] at this
    cases hso : (ofRat (x.toRat * pw e)).sign
    · exfalso
      have hnn := toRat_nonneg_of_sign_false ((ofRat_isFinite _).2 hlim) hso
      rw [hex] at hnn; exact Rat.not_le.2 hp_neg hnn
    · rfl

theorem sub_floor_exact {x : F64} (hf : x.isFinite = true) (hs : x.sign = false)
    (hlo : pw (-1) ≤ x.toRat) (hhi : x.toRat < 130) :
    let L := x.truncInt
    let a := F64.sub x (F64.ofInt L)
    0 ≤ L ∧ L < 130 ∧ (L : Rat) ≤ x.toRat ∧ x.toRat < (L : Rat) + 1 ∧
      a.isFinite = true ∧ a.sign = false ∧ a.toRat = x.toRat - (L : Rat) := by
  intro L a
  have hnn : 0 ≤ x.toRat := Rat.le_trans (Rat.le_of_lt (pw_pos (-1))) hlo
  have htr : L = x.floorInt := truncInt_eq_floor_of_nonneg hf hnn
  have hfl : (L : Rat) ≤ x.toRat ∧ x.toRat < (L : Rat) + 1 := by
    rw [htr]; unfold F64.floorInt
    refine ⟨Rat.floor_le x.toRat, ?_⟩
    have h := Rat.lt_floor_add_one x.toRat
    rwa [Rat.intCast_add, Rat.intCast_one] at h
  have hL_nn : 0 ≤ L := by
    apply Classical.byContradiction; intro hlt
    have hle : (L : Rat) + 1 ≤ 0 := by exact_mod_cast (by omega : L + 1 ≤ 0)
    exact Rat.not_le.2 (rat_lt_of_lt_of_le' hfl.2 hle) hnn
  have hL_lt : L < 130 := by
    apply Classical.byContradiction; intro hge
    have h130 : (130 : Rat) ≤ (L : Rat) := by exact_mod_cast (by omega : 130 ≤ L)
    exact Rat.not_le.2 hhi (Rat.le_trans h130 hfl.1)
  have hLf : (F64.ofInt L).isFinite = true ∧ (F64.ofInt L).toRat = (L : Rat) :=
    ofInt_small (n := L) (by omega)
  have hLs : (F64.ofInt L).sign = false := by
    unfold F64.ofInt
    exact ofRat_nonneg_sign_false (by exact_mod_cast hL_nn)
  have hsub : a = ofRat (x.toRat - (L : Rat)) := by
    dsimp only [a]; unfold F64.sub
    have hnf := neg_fields (F64.ofInt L)
    have hneg_fin : (F64.ofInt L).neg.isFinite = true := by
      rw [isFinite_eq] at hLf ⊢; rw [hnf.2.1]; exact hLf.1
    have hadd := add_of_finite hf hneg_fin
    rw [toRat_neg (F64.ofInt L), hLf.2, ← Rat.sub_eq_add_neg] at hadd
    rw [hadd]; split
    · next hz =>
      rw [hz, ofRat_zero, hs, hnf.1, hLs]; decide
    · rfl
  have hdiff_nn : 0 ≤ x.toRat - (L : Rat) := rat_sub_nonneg hfl.1
  have hdiff_lt1 : x.toRat - (L : Rat) < 1 := by grind
  have hbe_lo : 1022 ≤ x.bexp := by
    apply Classical.byContradiction; intro hlt
    exact Rat.not_le.2 (toRat_lt_of_bexp_le hf hs (show x.bexp ≤ 1021 by omega)) hlo
  have hbe_hi : x.bexp ≤ 1030 := by
    apply Classical.byContradiction; intro hgt
    have hge := toRat_ge_of_bexp_ge hf hs (by omega) (show 1031 ≤ x.bexp by omega)
    have h130 : (130 : Rat) ≤ pw 8 := by decide +kernel
    exact Rat.not_le.2 hhi (Rat.le_trans h130 hge)
  have hlsb : -53 ≤ x.lsbExp ∧ x.lsbExp ≤ -45 := by unfold F64.lsbExp; omega
  have hrep : Rep binary64 (x.toRat - (L : Rat)) := by
    let k : Nat := (-x.lsbExp).toNat
    have hk : (k : Int) = -x.lsbExp := by omega
    have hL_eq : (L : Rat) = ((L.toNat * 2 ^ k : Nat) : Rat) * pw x.lsbExp := by
      rw [Rat.natCast_mul, ← pw_natCast k, Rat.mul_assoc, ← pw_add, hk, Int.add_left_neg, pw_zero, Rat.mul_one]
      exact_mod_cast (by omega : L = (L.toNat : Int))
    have hx_eq : x.toRat = (x.mant : Rat) * pw x.lsbExp := by
      rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
    have hle_nat : L.toNat * 2 ^ k ≤ x.mant := by
      have h1 : ((L.toNat * 2 ^ k : Nat) : Rat) * pw x.lsbExp ≤ (x.mant : Rat) * pw x.lsbExp := by
        rw [← hL_eq, ← hx_eq]; exact hfl.1
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (-x.lsbExp)))
      rw [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one,
        Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h2
      exact Rat.natCast_le_natCast.1 h2
    refine ⟨x.mant - L.toNat * 2 ^ k, x.lsbExp, Nat.lt_of_le_of_lt (Nat.sub_le _ _) (mant_lt x),
      by show (-1074 : Int) ≤ x.lsbExp; omega, Or.inl ?_⟩
    rw [hx_eq, hL_eq, ← rat_sub_mul, rat_natCast_sub hle_nat]
  have hlim : Rat.abs (x.toRat - (L : Rat)) < overflowLimit := by
    rw [abs_of_nonneg hdiff_nn]
    exact rat_lt_trans hdiff_lt1 (by rw [← pw_zero]; exact pw_le_overflowLimit (e := 0) (by decide))
  refine ⟨hL_nn, hL_lt, hfl.1, hfl.2, ?_, ?_, ?_⟩
  · rw [hsub]; exact (ofRat_isFinite _).2 hlim
  · rw [hsub]; exact ofRat_nonneg_sign_false hdiff_nn
  · rw [hsub]; exact ofRat_exact hrep hlim

/-! ## `finishUp_spec`: soundness of early `.brk` inside `adjustStep` -/

theorem const_4999999_bounds :
    let cLo := F64.ofRat (mkRat 4999999 10000000)
    let cHi := F64.ofRat (mkRat 5000001 10000000)
    let cLo2 := F64.div cLo d2
    cLo.isFinite = true ∧ cHi.isFinite = true ∧ cLo2.isFinite = true ∧
      cLo.toRat ≤ pw (-1) - pw (-24) ∧
      pw (-1) + pw (-24) ≤ cHi.toRat ∧
      cLo2.toRat ≤ pw (-2) - pw (-25) := by
  decide +kernel

theorem finishUp_spec {scale nd bcnd : Nat} {dsign : Bool} {rv rv' aadj : F64} {y : Nat} {V V_t : Rat}
    (hv : ScaledValid rv scale)
    (hbe_lo : scale = 0 → 160 ≤ rv.bexp)
    (hy : y = word0 rv &&& Exp_mask)
    (hmode : (bcnd = nd ∧ V = V_t) ∨ (nd < bcnd ∧ 0 < V - V_t ∧ V - V_t < pw (-56) * V_t))
    (hdsign : dsign = true ↔ rv.toRat < V_t * pw (scale : Int))
    (hv'_f : rv'.isFinite = true) (hv'_s : rv'.sign = false)
    (ha_f : aadj.isFinite = true) (ha_s : aadj.sign = false)
    (ha_lo : pw (-1) ≤ aadj.toRat) (ha_hi : aadj.toRat < 130)
    (hcore : scale = 0 → rv'.bexp = rv.bexp →
      (aadj = d1 ∧ rv'.toRat = (if dsign then rv.toRat + pw rv.lsbExp else rv.toRat - pw rv.lsbExp) ∧
        pw (-1) * pw rv.lsbExp < Rat.abs (rv.toRat - V_t) ∧
        Rat.abs (rv.toRat - V_t) ≤ (1 + pw (-48)) * pw rv.lsbExp) ∨
      (rv' = ofRat (if dsign then rv.toRat + aadj.toRat * pw rv.lsbExp else rv.toRat - aadj.toRat * pw rv.lsbExp) ∧
        Rat.abs (aadj.toRat * pw rv.lsbExp - Rat.abs (rv.toRat - V_t)) ≤ pw (-40) * pw rv.lsbExp)) :
    ∀ rv_out b_out, strtodFinishUp scale nd bcnd dsign rv' y aadj = .brk rv_out b_out →
      StepDone scale nd V (.brk rv_out b_out) := by
  intro rv_out b_out hbrk
  unfold strtodFinishUp at hbrk
  dsimp only at hbrk
  by_cases hgate : (bcnd == nd && scale == 0 && y == (word0 rv' &&& Exp_mask)) = true
  · simp only [hgate, ↓reduceIte] at hbrk
    simp only [Bool.and_eq_true, beq_iff_eq] at hgate
    obtain ⟨⟨hbcnd, hsc0⟩, hyz⟩ := hgate
    have hV_eq : V = V_t := by rcases hmode with ⟨_, h⟩ | ⟨hlt, _, _⟩; exact h; omega
    have hbe_eq : rv'.bexp = rv.bexp := by
      rw [hy, word0_exp_mask_eq hv.2.1, word0_exp_mask_eq hv'_s] at hyz
      have hE : Exp_msk1 = 2 ^ 20 := rfl; rw [hE] at hyz; omega
    have hbe160 : 160 ≤ rv.bexp := hbe_lo hsc0
    have hbe'_160 : 160 ≤ rv'.bexp := by omega
    have hv'_nz : rv'.isZero = false := by
      unfold F64.isZero; rw [Bool.and_eq_false_iff, beq_eq_false_iff_ne]; left; omega
    have hlsb_eq : rv'.lsbExp = rv.lsbExp := by unfold F64.lsbExp; rw [hbe_eq]
    have hsub := sub_floor_exact ha_f ha_s ha_lo ha_hi
    dsimp only at hsub
    obtain ⟨hL_nn, hL_lt, hL_le, hL_hi, haf', has', ha_eq⟩ := hsub
    let a := F64.sub aadj (F64.ofInt aadj.truncInt)
    have hc := const_4999999_bounds
    dsimp only at hc
    obtain ⟨hcLo_f, hcHi_f, hcLo2_f, hcLo_b, hcHi_b, hcLo2_b⟩ := hc
    have hu_pos : 0 < pw rv.lsbExp := pw_pos rv.lsbExp
    have hrv_out_eq : rv_out = rv' ∧ b_out = nd := by
      split at hbrk
      · split at hbrk
        · cases hbrk; exact ⟨rfl, hbcnd⟩
        · cases hbrk
      · split at hbrk
        · cases hbrk; exact ⟨rfl, hbcnd⟩
        · cases hbrk
    rw [hrv_out_eq.1, hrv_out_eq.2, stepDone_brk_eq, hsc0, hV_eq]
    show (if (0 : Nat) != 0 then _ else rv') = ofRat V_t
    simp only [show ((0 : Nat) != 0) = false by decide, Bool.false_eq_true, ↓reduceIte]
    -- Show `V_t` is strictly inside `(rv'.toRat - dtoaHalfLo rv', rv'.toRat + dtoaHalfHi rv')`!
    have hdhi : dtoaHalfHi rv' = pw (-1) * pw rv.lsbExp := by
      unfold dtoaHalfHi; rw [hlsb_eq, show rv.lsbExp - 1 = -1 + rv.lsbExp by omega, pw_add]
    have hdlo_nz : rv'.frac ≠ 0 → dtoaHalfLo rv' = pw (-1) * pw rv.lsbExp := by
      intro hfr; unfold dtoaHalfLo
      rw [ite_eq_right (by intro ⟨_, h0⟩; exact hfr h0), hlsb_eq,
        show rv.lsbExp - 1 = -1 + rv.lsbExp by omega, pw_add]
    have hdlo_z : rv'.frac = 0 → dtoaHalfLo rv' = pw (-2) * pw rv.lsbExp := by
      intro hfr; unfold dtoaHalfLo
      rw [ite_eq_left ⟨by omega, hfr⟩, hlsb_eq,
        show rv.lsbExp - 2 = -2 + rv.lsbExp by omega, pw_add]
    have hVt_in : rv'.toRat - dtoaHalfLo rv' < V_t ∧ V_t < rv'.toRat + dtoaHalfHi rv' := by
      rcases hcore hsc0 hbe_eq with ⟨_, hrv'_val, hE_gt, hE_le⟩ | ⟨hrv'_of, herr⟩
      · -- Case 1: `aadj = d1`, `rv' = rv ± u`, `0.5 u < |rv - V_t| ≤ (1 + 2^-48) u`
        cases hds : dsign
        · -- `dsign = false`: `V_t ≤ rv`
          have hV_le : V_t ≤ rv.toRat := by
            apply Rat.not_lt.1; intro hlt
            have := hdsign.2 (by rwa [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one])
            rw [hds] at this; exact Bool.noConfusion this
          rw [abs_of_nonneg (rat_sub_nonneg hV_le)] at hE_gt hE_le
          simp only [hds, Bool.false_eq_true, ↓reduceIte] at hrv'_val
          rw [hrv'_val, hdhi]
          constructor
          · have hlo_ge : pw (-2) * pw rv.lsbExp ≤ dtoaHalfLo rv' := by
              by_cases hfr : rv'.frac = 0
              · rw [hdlo_z hfr]; exact Rat.le_refl
              · rw [hdlo_nz hfr]; exact Rat.mul_le_mul_of_nonneg_right (pw_le (by decide)) (Rat.le_of_lt hu_pos)
            have h1 : pw (-48) < pw (-2) := pw_lt (by decide)
            have h2 := Rat.mul_lt_mul_of_pos_right h1 hu_pos
            grind
          · grind
        · -- `dsign = true`: `rv < V_t`, and `rv'.frac ≠ 0` since `rv' = rv + u > 2^(rv.bexp-1023)`!
          have hV_gt : rv.toRat < V_t := by
            have := hdsign.1 hds; rwa [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at this
          have habs : Rat.abs (rv.toRat - V_t) = V_t - rv.toRat := by
            rw [abs_of_nonpos (by grind)]; grind
          rw [habs] at hE_gt hE_le
          simp only [hds, ↓reduceIte] at hrv'_val
          have hfr_ne : rv'.frac ≠ 0 := by
            intro hfr0
            have h1 : rv'.toRat = pw ((rv.bexp : Int) - 1023) := by
              rw [toRat_of_finite hv'_f, hv'_s, ite_eq_right (by decide)]
              have hm : rv'.mant = 2 ^ 52 := by unfold F64.mant; rw [ite_eq_right (by omega), hfr0, Nat.add_zero]
              rw [hm, hlsb_eq, ← pw_natCast 52, ← pw_add]; unfold F64.lsbExp
              exact congrArg pw (by omega)
            have h2 : pw ((rv.bexp : Int) - 1023) ≤ rv.toRat := toRat_ge_of_bexp_ge hv.1 hv.2.1 (by omega) (Nat.le_refl _)
            rw [hrv'_val] at h1; grind
          rw [hrv'_val, hdlo_nz hfr_ne, hdhi]
          have h1 : pw (-48) < pw (-1) := pw_lt (by decide)
          have h2 := Rat.mul_lt_mul_of_pos_right h1 hu_pos
          grind
      · -- Case 2: `rv' = ofRat (rv ± aadj * u)` and `|aadj * u - |rv - V_t|| ≤ 2^-40 * u`!
        let target := if dsign then rv.toRat + aadj.toRat * pw rv.lsbExp else rv.toRat - aadj.toRat * pw rv.lsbExp
        have htarget_err : Rat.abs (target - V_t) ≤ pw (-40) * pw rv.lsbExp := by
          dsimp only [target]
          cases hds : dsign
          · have hV_le : V_t ≤ rv.toRat := by
              apply Rat.not_lt.1; intro hlt
              have := hdsign.2 (by rwa [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one])
              rw [hds] at this; exact Bool.noConfusion this
            rw [abs_of_nonneg (rat_sub_nonneg hV_le)] at herr
            simp only [Bool.false_eq_true, ↓reduceIte]
            have heq : rv.toRat - aadj.toRat * pw rv.lsbExp - V_t = -(aadj.toRat * pw rv.lsbExp - (rv.toRat - V_t)) := by grind
            rw [heq, abs_neg]; exact herr
          · have hV_gt : rv.toRat < V_t := by
              have := hdsign.1 hds; rwa [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at this
            have habs : Rat.abs (rv.toRat - V_t) = V_t - rv.toRat := by rw [abs_of_nonpos (by grind)]; grind
            rw [habs] at herr; simp only [↓reduceIte]
            have heq : rv.toRat + aadj.toRat * pw rv.lsbExp - V_t = aadj.toRat * pw rv.lsbExp - (V_t - rv.toRat) := by grind
            rw [heq]; exact herr
        have hnear_half : Rat.abs (rv'.toRat - target) ≤ pw (-1) * pw rv.lsbExp := by
          have hrv_eq : rv.toRat = (rv.mant : Rat) * pw rv.lsbExp := by
            rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
          have hrv'_eq : rv'.toRat = (rv'.mant : Rat) * pw rv.lsbExp := by
            rw [toRat_of_finite hv'_f, hv'_s, ite_eq_right (by decide), hlsb_eq]
          have ht_lim : Rat.abs target < overflowLimit := (ofRat_isFinite target).1 (by rw [← hrv'_of]; exact hv'_f)
          have hlt_b : rv'.bexp ≤ 2046 := by have := bexp_lt_2047 hv'_f; omega
          by_cases hle : rv'.toRat ≤ target
          · rw [abs_of_nonpos (by grind)]
            show -(rv'.toRat - target) ≤ pw (-1) * pw rv.lsbExp
            by_cases htop : rv'.bexp = 2046 ∧ rv'.mant = 2 ^ 53 - 1
            · -- `rv' = BigMax`, so `target < overflowLimit = BigMax + pw (-1) * u`!
              have hlsb971 : rv.lsbExp = 971 := by rw [← hlsb_eq]; unfold F64.lsbExp; rw [htop.1]; decide
              have hov : overflowLimit = ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 + pw (-1) * pw 971 := by
                unfold overflowLimit
                rw [show (971 : Int) = 1 + 970 by decide, pw_add, pw_one, ← Rat.mul_assoc]
                have h1 : ((2 ^ 54 - 1 : Nat) : Rat) = ((2 ^ 53 - 1 : Nat) : Rat) * 2 + 1 := by decide +kernel
                have hp : pw (-1) * (2 * pw 970) = pw 970 := by
                  rw [← Rat.mul_assoc, show pw (-1) * 2 = 1 by decide +kernel, Rat.one_mul]
                rw [h1, Rat.add_mul, Rat.one_mul, hp]
              have htnn : 0 ≤ target := Rat.le_trans (toRat_nonneg_of_sign_false hv'_f hv'_s) hle
              rw [abs_of_nonneg htnn, hov] at ht_lim
              rw [hrv'_eq, htop.2, hlsb971]; grind
            · -- `rv'.toRat + u` is `Rep binary64`!
              have hrep_up : Rep binary64 (rv'.toRat + pw rv.lsbExp) := by
                by_cases hmmax : rv'.mant < 2 ^ 53 - 1
                · refine ⟨rv'.mant + 1, rv.lsbExp, by show rv'.mant + 1 < 2 ^ 53; omega,
                    by show (-1074 : Int) ≤ rv.lsbExp; rw [← hlsb_eq]; unfold F64.lsbExp; omega, Or.inl ?_⟩
                  rw [hrv'_eq, Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul]
                · have hm53 : rv'.mant = 2 ^ 53 - 1 := by have := mant_lt rv'; omega
                  refine ⟨2 ^ 52, rv.lsbExp + 1, by decide,
                    by show (-1074 : Int) ≤ rv.lsbExp + 1; rw [← hlsb_eq]; unfold F64.lsbExp; omega, Or.inl ?_⟩
                  rw [hrv'_eq, hm53, pw_add, pw_one, Rat.mul_comm (pw rv.lsbExp) 2, ← Rat.mul_assoc,
                    show ((2 ^ 52 : Nat) : Rat) * 2 = ((2 ^ 53 - 1 : Nat) : Rat) + 1 by decide +kernel,
                    Rat.add_mul, Rat.one_mul]
              have hnear := ofRat_nearest_rep target (by rw [← hrv'_of]; exact hv'_f) hrep_up
              rw [← hrv'_of] at hnear
              have h1 : Rat.abs (target - rv'.toRat) = target - rv'.toRat := abs_of_nonneg (by grind)
              rw [h1] at hnear
              have h2 : pw (-1) * pw rv.lsbExp + pw (-1) * pw rv.lsbExp = pw rv.lsbExp := by
                rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
              unfold Rat.abs at hnear; split at hnear <;> grind
          · -- `target < rv'.toRat`
            rw [abs_of_nonneg (by grind)]
            have hrep_dn : Rep binary64 (rv'.toRat - pw rv.lsbExp) := by
              have hm_ge : 2 ^ 52 ≤ rv'.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
              refine ⟨rv'.mant - 1, rv.lsbExp, by show rv'.mant - 1 < 2 ^ 53; have := mant_lt rv'; omega,
                by show (-1074 : Int) ≤ rv.lsbExp; rw [← hlsb_eq]; unfold F64.lsbExp; omega, Or.inl ?_⟩
              rw [hrv'_eq, rat_natCast_sub (by omega), show ((1 : Nat) : Rat) = 1 from rfl, rat_sub_mul, Rat.one_mul]
            have hnear := ofRat_nearest_rep target (by rw [← hrv'_of]; exact hv'_f) hrep_dn
            rw [← hrv'_of] at hnear
            have h1 : Rat.abs (target - rv'.toRat) = rv'.toRat - target := by rw [abs_of_nonpos (by grind)]; grind
            rw [h1] at hnear
            have h2 : pw (-1) * pw rv.lsbExp + pw (-1) * pw rv.lsbExp = pw rv.lsbExp := by
              rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
            unfold Rat.abs at hnear; split at hnear <;> grind
        -- Now express `rv'.toRat - target = (k - a.toRat) * u` (if `dsign = true`) or `(k + a.toRat) * u` (if `dsign = false`) for an integer `k`!
        have hrv_eq : rv.toRat = (rv.mant : Rat) * pw rv.lsbExp := by
          rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
        have hrv'_eq : rv'.toRat = (rv'.mant : Rat) * pw rv.lsbExp := by
          rw [toRat_of_finite hv'_f, hv'_s, ite_eq_right (by decide), hlsb_eq]
        have ha_nn : 0 ≤ a.toRat := by rw [ha_eq]; exact rat_sub_nonneg hL_le
        have ha_lt1 : a.toRat < 1 := by rw [ha_eq]; grind
        have hdiff_k : ∃ k : Int,
            rv'.toRat - target = (if dsign then (k : Rat) - a.toRat else (k : Rat) + a.toRat) * pw rv.lsbExp := by
          dsimp only [target]
          cases dsign
          · refine ⟨(rv'.mant : Int) - (rv.mant : Int) + aadj.truncInt, ?_⟩
            simp only [Bool.false_eq_true, ↓reduceIte, hrv'_eq, hrv_eq]
            rw [ha_eq, Rat.intCast_add, Rat.intCast_sub, Rat.intCast_natCast, Rat.intCast_natCast]; grind
          · refine ⟨(rv'.mant : Int) - (rv.mant : Int) - aadj.truncInt, ?_⟩
            simp only [↓reduceIte, hrv'_eq, hrv_eq]
            rw [ha_eq, Rat.intCast_sub, Rat.intCast_sub, Rat.intCast_natCast, Rat.intCast_natCast]; grind
        obtain ⟨k, hk_eq⟩ := hdiff_k
        have hk_abs : Rat.abs (if dsign then (k : Rat) - a.toRat else (k : Rat) + a.toRat) ≤ pw (-1) := by
          rw [hk_eq] at hnear_half
          have h1 := Rat.mul_le_mul_of_nonneg_right hnear_half (Rat.le_of_lt (pw_pos (-rv.lsbExp)))
          have hmul_abs : ∀ {x y : Rat}, 0 < y → Rat.abs (x * y) = Rat.abs x * y := by
            intro x y hy
            by_cases hx : 0 ≤ x
            · rw [abs_of_nonneg hx, abs_of_nonneg (Rat.mul_nonneg hx (Rat.le_of_lt hy))]
            · have hlt : x < 0 := Rat.not_le.1 hx
              have hxy : x * y ≤ 0 := Rat.le_of_lt (by have := Rat.mul_lt_mul_of_pos_right hlt hy; rwa [Rat.zero_mul] at this)
              rw [abs_of_nonpos (Rat.le_of_lt hlt), abs_of_nonpos hxy, Rat.neg_mul]
          rw [hmul_abs hu_pos, Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one,
            Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h1
          exact h1
        have hcase_a : (a.toRat ≤ pw (-1) - pw (-24) ∨ pw (-1) + pw (-24) ≤ a.toRat) ∧
            (dsign = false → rv'.frac = 0 → a.toRat ≤ pw (-2) - pw (-25)) := by
          by_cases hbr : (dsign || word1 rv' != 0 || (word0 rv' &&& Bndry_mask) != 0) = true
          · simp only [hbr, ↓reduceIte] at hbrk
            by_cases hcmp : (F64.lt a (F64.ofRat (mkRat 4999999 10000000)) ||
                F64.gt a (F64.ofRat (mkRat 5000001 10000000))) = true
            · rw [Bool.or_eq_true, lt_of_finite haf' hcLo_f, gt_of_finite haf' hcHi_f,
                decide_eq_true_eq, decide_eq_true_eq] at hcmp
              refine ⟨by rcases hcmp with h1 | h2; exact Or.inl (Rat.le_trans (Rat.le_of_lt h1) hcLo_b); exact Or.inr (Rat.le_trans hcHi_b (Rat.le_of_lt h2)), ?_⟩
              intro hdsf hfr0
              exfalso
              have hbn := (bndry_zero_iff hv'_s).2 hfr0
              simp only [hdsf, Bool.false_or, Bool.or_eq_true, bne_iff_ne, ne_eq] at hbr
              rcases hbr with h1 | h2
              · exact h1 hbn.1
              · exact h2 hbn.2
            · dsimp only [a] at hcmp; simp only [hcmp, Bool.false_eq_true, ↓reduceIte] at hbrk; cases hbrk
          · simp only [hbr, Bool.false_eq_true, ↓reduceIte] at hbrk
            by_cases hcmp : F64.lt a (F64.div (F64.ofRat (mkRat 4999999 10000000)) d2) = true
            · rw [lt_of_finite haf' hcLo2_f, decide_eq_true_eq] at hcmp
              have ha_le : a.toRat ≤ pw (-2) - pw (-25) := Rat.le_trans (Rat.le_of_lt hcmp) hcLo2_b
              have h1 : pw (-2) - pw (-25) ≤ pw (-1) - pw (-24) := by decide +kernel
              exact ⟨Or.inl (Rat.le_trans ha_le h1), fun _ _ => ha_le⟩
            · dsimp only [a] at hcmp; simp only [hcmp, Bool.false_eq_true, ↓reduceIte] at hbrk; cases hbrk
        -- Now compute `k` from `hk_abs`!
        have heps_lt : pw (-40) < pw (-25) := pw_lt (by decide)
        have heps_lt24 : pw (-40) < pw (-24) := pw_lt (by decide)
        have hV_near_t : target - pw (-40) * pw rv.lsbExp ≤ V_t ∧ V_t ≤ target + pw (-40) * pw rv.lsbExp := by
          unfold Rat.abs at htarget_err; split at htarget_err <;> grind
        -- Case split on `dsign`:
        cases hds : dsign
        · simp only [hds, Bool.false_eq_true, ↓reduceIte] at hk_eq hk_abs
          -- `|k + a.toRat| ≤ 1/2` with `0 ≤ a.toRat < 1` ⇒ `k = 0` (when `a ≤ 1/2`) or `k = -1` (when `a ≥ 1/2`)!
          have hk01 : (k = 0 ∧ a.toRat ≤ pw (-1) - pw (-24)) ∨ (k = -1 ∧ pw (-1) + pw (-24) ≤ a.toRat) := by
            rcases hcase_a.1 with hlo' | hhi'
            · left; refine ⟨?_, hlo'⟩
              have hhalf : pw (-1) = 1 / 2 := by decide +kernel
              have h24 : (0 : Rat) < pw (-24) := pw_pos (-24)
              have hk_le0 : k ≤ 0 := by
                apply Classical.byContradiction; intro hgt; have h1 : (1 : Rat) ≤ (k : Rat) := by exact_mod_cast (by omega : 1 ≤ k)
                unfold Rat.abs at hk_abs; split at hk_abs <;> grind
              have hk_ge0 : 0 ≤ k := by
                apply Classical.byContradiction; intro hlt
                have h1 : (k : Rat) ≤ -1 := by
                  have := Rat.intCast_le_intCast.2 (by omega : k ≤ -1)
                  rwa [show ((-1 : Int) : Rat) = -1 by decide +kernel] at this
                unfold Rat.abs at hk_abs; split at hk_abs <;> grind
              omega
            · right; refine ⟨?_, hhi'⟩
              have hhalf : pw (-1) = 1 / 2 := by decide +kernel
              have h24 : (0 : Rat) < pw (-24) := pw_pos (-24)
              have hk_le : k ≤ -1 := by
                apply Classical.byContradiction; intro hgt; have h1 : (0 : Rat) ≤ (k : Rat) := by exact_mod_cast (by omega : 0 ≤ k)
                unfold Rat.abs at hk_abs; split at hk_abs <;> grind
              have hk_ge : -1 ≤ k := by
                apply Classical.byContradiction; intro hlt
                have h1 : (k : Rat) ≤ -2 := by
                  have := Rat.intCast_le_intCast.2 (by omega : k ≤ -2)
                  rwa [show ((-2 : Int) : Rat) = -2 by decide +kernel] at this
                unfold Rat.abs at hk_abs; split at hk_abs <;> grind
              omega
          rcases hk01 with ⟨hk0, hlo'⟩ | ⟨hkm1, hhi'⟩
          · rw [hk0, Rat.intCast_zero, Rat.zero_add] at hk_eq
            constructor
            · by_cases hfr : rv'.frac = 0
              · rw [hdlo_z hfr]
                have ha2 := hcase_a.2 hds hfr
                have hgap := Rat.mul_lt_mul_of_pos_right (show a.toRat + pw (-40) < pw (-2) by grind) hu_pos
                rw [Rat.add_mul] at hgap; grind
              · rw [hdlo_nz hfr]
                have hgap := Rat.mul_lt_mul_of_pos_right (show a.toRat + pw (-40) < pw (-1) by grind) hu_pos
                rw [Rat.add_mul] at hgap; grind
            · rw [hdhi]
              have hgap := Rat.mul_lt_mul_of_pos_right (show pw (-40) < pw (-1) by exact pw_lt (by decide)) hu_pos
              have ha_u : 0 ≤ a.toRat * pw rv.lsbExp := Rat.mul_nonneg ha_nn (Rat.le_of_lt hu_pos)
              grind
          · rw [hkm1, show ((-1 : Int) : Rat) = -1 by decide +kernel] at hk_eq
            have hfr_ne : rv'.frac ≠ 0 := by
              intro hfr0
              have ha2 := hcase_a.2 hds hfr0
              have hcontra : pw (-2) - pw (-25) < pw (-1) + pw (-24) := by decide +kernel
              exact Rat.not_le.2 hcontra (Rat.le_trans hhi' ha2)
            rw [hdlo_nz hfr_ne, hdhi]
            have h1ma_pos : 0 < (1 - a.toRat) * pw rv.lsbExp := Rat.mul_pos (by grind) hu_pos
            have h1ma_lt : (1 - a.toRat) + pw (-40) < pw (-1) := by
              have : (1 : Rat) - pw (-1) = pw (-1) := by decide +kernel
              grind
            have hgap1 := Rat.mul_lt_mul_of_pos_right h1ma_lt hu_pos
            have hgap2 := Rat.mul_lt_mul_of_pos_right (show pw (-40) < pw (-1) by exact pw_lt (by decide)) hu_pos
            rw [Rat.add_mul] at hgap1; grind
        · simp only [hds, ↓reduceIte] at hk_eq hk_abs
          have hk01 : (k = 0 ∧ a.toRat ≤ pw (-1) - pw (-24)) ∨ (k = 1 ∧ pw (-1) + pw (-24) ≤ a.toRat) := by
            rcases hcase_a.1 with hlo' | hhi'
            · left; refine ⟨?_, hlo'⟩
              have hhalf : pw (-1) = 1 / 2 := by decide +kernel
              have h24 : (0 : Rat) < pw (-24) := pw_pos (-24)
              have hk_le0 : k ≤ 0 := by
                apply Classical.byContradiction; intro hgt; have h1 : (1 : Rat) ≤ (k : Rat) := by exact_mod_cast (by omega : 1 ≤ k)
                unfold Rat.abs at hk_abs; split at hk_abs <;> grind
              have hk_ge0 : 0 ≤ k := by
                apply Classical.byContradiction; intro hlt
                have h1 : (k : Rat) ≤ -1 := by
                  have := Rat.intCast_le_intCast.2 (by omega : k ≤ -1)
                  rwa [show ((-1 : Int) : Rat) = -1 by decide +kernel] at this
                unfold Rat.abs at hk_abs; split at hk_abs <;> grind
              omega
            · right; refine ⟨?_, hhi'⟩
              have hhalf : pw (-1) = 1 / 2 := by decide +kernel
              have h24 : (0 : Rat) < pw (-24) := pw_pos (-24)
              have hk_le : k ≤ 1 := by
                apply Classical.byContradiction; intro hgt; have h1 : (2 : Rat) ≤ (k : Rat) := by exact_mod_cast (by omega : 2 ≤ k)
                unfold Rat.abs at hk_abs; split at hk_abs <;> grind
              have hk_ge : 1 ≤ k := by
                apply Classical.byContradiction; intro hlt; have h1 : (k : Rat) ≤ 0 := by exact_mod_cast (by omega : k ≤ 0)
                unfold Rat.abs at hk_abs; split at hk_abs <;> grind
              omega
          rcases hk01 with ⟨hk0, hlo'⟩ | ⟨hk1, hhi'⟩
          · rw [hk0, Rat.intCast_zero] at hk_eq
            have hlo_ge : pw (-2) * pw rv.lsbExp ≤ dtoaHalfLo rv' := by
              by_cases hfr : rv'.frac = 0
              · rw [hdlo_z hfr]; exact Rat.le_refl
              · rw [hdlo_nz hfr]; exact Rat.mul_le_mul_of_nonneg_right (pw_le (by decide)) (Rat.le_of_lt hu_pos)
            rw [hdhi]
            have hgap1 := Rat.mul_lt_mul_of_pos_right (show pw (-40) < pw (-2) by exact pw_lt (by decide)) hu_pos
            have hgap2 := Rat.mul_lt_mul_of_pos_right (show a.toRat + pw (-40) < pw (-1) by grind) hu_pos
            have ha_u : 0 ≤ a.toRat * pw rv.lsbExp := Rat.mul_nonneg ha_nn (Rat.le_of_lt hu_pos)
            rw [Rat.add_mul] at hgap2; grind
          · rw [hk1, Rat.intCast_one] at hk_eq
            have hfr_ne : rv'.frac ≠ 0 := by
              intro hfr0
              have h1 : rv'.toRat = pw ((rv.bexp : Int) - 1023) := by
                rw [toRat_of_finite hv'_f, hv'_s, ite_eq_right (by decide)]
                have hm : rv'.mant = 2 ^ 52 := by unfold F64.mant; rw [ite_eq_right (by omega), hfr0, Nat.add_zero]
                rw [hm, hlsb_eq, ← pw_natCast 52, ← pw_add]; unfold F64.lsbExp
                exact congrArg pw (by omega)
              have h2 : pw ((rv.bexp : Int) - 1023) ≤ rv.toRat := toRat_ge_of_bexp_ge hv.1 hv.2.1 (by omega) (Nat.le_refl _)
              have h3 : rv.toRat < target := by
                dsimp only [target]; simp only [hds, ↓reduceIte]
                have := Rat.mul_pos (rat_lt_of_lt_of_le (pw_pos (-1)) ha_lo) hu_pos; grind
              have h4 : target < rv'.toRat := by
                have := Rat.mul_pos (by grind : 0 < 1 - a.toRat) hu_pos; grind
              grind
            rw [hdlo_nz hfr_ne, hdhi]
            have h1ma_pos : 0 < (1 - a.toRat) * pw rv.lsbExp := Rat.mul_pos (by grind) hu_pos
            have h1ma_lt : (1 - a.toRat) + pw (-40) < pw (-1) := by
              have : (1 : Rat) - pw (-1) = pw (-1) := by decide +kernel
              grind
            have hgap1 := Rat.mul_lt_mul_of_pos_right h1ma_lt hu_pos
            have hgap2 := Rat.mul_lt_mul_of_pos_right (show pw (-40) < pw (-1) by exact pw_lt (by decide)) hu_pos
            rw [Rat.add_mul] at hgap1; grind
    symm; exact ofRat_eq_of_in_interval hv'_f hv'_s hv'_nz (Or.inl hVt_in)
  · simp only [hgate, Bool.false_eq_true, ↓reduceIte] at hbrk; cases hbrk

/-! ## `adjustStep_ovfl_spec`: overflow case (`V_t ≥ overflowLimit`) -/

theorem bigMax_ext :
    let bm := mkWords Big0 Big1
    bm.isFinite = true ∧ bm.sign = false ∧ bm.bexp = 2046 ∧ bm.frac = 2 ^ 52 - 1 ∧
      bm.toRat = ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 ∧
      word0 bm = Big0 ∧ word1 bm = Big1 := by
  have h := bigMax_facts
  refine ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, ?_, by decide, by decide⟩
  rw [toRat_of_finite h.1, h.2.1, ite_eq_right (by decide), h.2.2.2.2.1, h.2.2.2.2.2.1]

theorem overflowLimit_eq_bigMax_add :
    overflowLimit = (mkWords Big0 Big1).toRat + pw (-1) * pw 971 := by
  rw [bigMax_ext.2.2.2.2.1]
  unfold overflowLimit
  rw [show (971 : Int) = 1 + 970 by decide, pw_add, pw_one, ← Rat.mul_assoc]
  have h1 : pw (-1) * (2 * pw 970) = pw 970 := by
    rw [← Rat.mul_assoc, show pw (-1) * 2 = 1 by decide +kernel, Rat.one_mul]
  have h2 : ((2 ^ 54 - 1 : Nat) : Rat) = ((2 ^ 53 - 1 : Nat) : Rat) * 2 + 1 := by decide +kernel
  rw [h1, h2, Rat.add_mul, Rat.one_mul]

theorem bigint_wds_bounds {a : Bigint} (ha : Normal a) (hpos : 0 < a.val) :
    2 ^ (32 * (a.wds - 1)) ≤ a.val ∧ a.val < 2 ^ (32 * a.wds) := by
  have hlt : ∀ l : List Nat, Limbs32 l → Bigint.limbsVal l < 2 ^ (32 * l.length) := by
    intro l; induction l with
    | nil => intro _; simp [Bigint.limbsVal]
    | cons d ds ih =>
      intro hlim
      have hd : d < 2 ^ 32 := hlim d (by simp)
      have hds := ih (fun x hx => hlim x (by simp [hx]))
      simp only [Bigint.limbsVal, List.length_cons]
      have hpow : 2 ^ (32 * (ds.length + 1)) = 2 ^ 32 * 2 ^ (32 * ds.length) := by
        rw [Nat.mul_add, Nat.mul_one, Nat.pow_add, Nat.mul_comm]
      rw [hpow]
      have : d + 2 ^ 32 * Bigint.limbsVal ds < 2 ^ 32 * (Bigint.limbsVal ds).succ := by omega
      exact Nat.lt_of_lt_of_le this (Nat.mul_le_mul_left _ hds)
  have hge : ∀ l : List Nat, l ≠ [] → l.getLast! ≠ 0 → 2 ^ (32 * (l.length - 1)) ≤ Bigint.limbsVal l := by
    intro l; induction l with
    | nil => intro h; exact absurd rfl h
    | cons d ds ih =>
      intro _ hlast
      cases ds with
      | nil => simp [Bigint.limbsVal, List.getLast!] at hlast ⊢; omega
      | cons d2 ds2 =>
        have hlast' : (d2 :: ds2).getLast! ≠ 0 := by simpa [List.getLast!] using hlast
        have hih := ih (by simp) hlast'
        simp only [Bigint.limbsVal, List.length_cons, Nat.add_sub_cancel] at hih ⊢
        have hpow : 2 ^ (32 * (ds2.length + 1)) = 2 ^ 32 * 2 ^ (32 * ds2.length) := by
          rw [Nat.mul_add, Nat.mul_one, Nat.pow_add, Nat.mul_comm]
        rw [hpow]
        have := Nat.mul_le_mul_left (2 ^ 32) hih
        omega
  have hne : a.x ≠ [] := ha.ne
  have htop : a.x.getLast! ≠ 0 := by
    cases hxs : a.x with
    | nil => exact absurd hxs hne
    | cons d ds =>
      cases ds with
      | nil =>
        have hv : a.val = d := by unfold Bigint.val; rw [hxs]; simp [Bigint.limbsVal]
        simp [List.getLast!]; omega
      | cons d2 ds2 =>
        have htop' := ha.top
        rcases htop' with h1 | hne0
        · unfold Bigint.wds at h1; rw [hxs] at h1; simp at h1
        · unfold Bigint.top at hne0; rw [hxs] at hne0; exact hne0
  exact ⟨hge a.x hne htop, hlt a.x ha.limbs⟩

theorem ratio_wds_diff_of_bounds {a b : Bigint} (ha : Normal a) (hb : Normal b)
    (hbnz : b.val ≠ 0) (hlo : (1 : Rat) < (a.val : Rat) / (b.val : Rat))
    (hhi : (a.val : Rat) / (b.val : Rat) < pw 800) :
    -900 ≤ 32 * ((a.wds : Int) - b.wds) ∧ 32 * ((a.wds : Int) - b.wds) ≤ 900 := by
  have hanz : a.val ≠ 0 := by
    intro h0; rw [h0, show ((0 : Nat) : Rat) = 0 from rfl, Rat.div_def, Rat.zero_mul] at hlo
    exact Rat.not_le.2 hlo (by decide)
  have hap : 0 < a.val := Nat.pos_of_ne_zero hanz
  have hbp : 0 < b.val := Nat.pos_of_ne_zero hbnz
  have hba := bigint_wds_bounds ha hap
  have hbb := bigint_wds_bounds hb hbp
  have hab_lt : b.val < a.val := by
    have h1 := Rat.mul_lt_mul_of_pos_right hlo (Rat.natCast_pos.2 hbp)
    rw [Rat.one_mul, Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt (Rat.natCast_pos.2 hbp)), Rat.mul_one] at h1
    exact Rat.natCast_lt_natCast.1 h1
  have hab_hi : a.val < b.val * 2 ^ 800 := by
    have h1 := Rat.mul_lt_mul_of_pos_right hhi (Rat.natCast_pos.2 hbp)
    rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt (Rat.natCast_pos.2 hbp)), Rat.mul_one,
      show (800 : Int) = ((800 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm, ← Rat.natCast_mul] at h1
    exact Rat.natCast_lt_natCast.1 h1
  have hlow : b.wds ≤ a.wds := by
    apply Classical.byContradiction; intro hgt
    have h1 : a.val < 2 ^ (32 * a.wds) := hba.2
    have h2 : 2 ^ (32 * a.wds) ≤ 2 ^ (32 * (b.wds - 1)) := Nat.pow_le_pow_right (by decide) (by omega)
    have h3 : 2 ^ (32 * (b.wds - 1)) ≤ b.val := hbb.1
    omega
  have hhigh : a.wds ≤ b.wds + 26 := by
    apply Classical.byContradiction; intro hgt
    have h1 : 2 ^ (32 * (a.wds - 1)) ≤ a.val := hba.1
    have h2 : b.val * 2 ^ 800 < 2 ^ (32 * b.wds) * 2 ^ 800 :=
      Nat.mul_lt_mul_of_pos_right hbb.2 (Nat.pow_pos (by decide))
    rw [← Nat.pow_add] at h2
    have h3 : 2 ^ (32 * b.wds + 800) ≤ 2 ^ (32 * (a.wds - 1)) := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  omega

/-- Standalone copy of the `adjust` closure inside `adjustStep` (prevents `whnf` on `0x7fffffff`). -/
def adjustBody (rv : F64) (scale nd bcnd : Nat) (dsign : Bool) (aadj aadj1 : F64) : Step :=
  let y := word0 rv &&& Exp_mask
  if y == Exp_msk1 * (1024 + Bias - 1) then
    let rv1 := setWord0 rv (word0 rv + 2 ^ 32 - P * Exp_msk1)
    let rv2 := F64.add rv1 (F64.mul aadj1 (ulpD rv1))
    if Exp_msk1 * (1024 + Bias - P) ≤ (word0 rv2 &&& Exp_mask) then
      if word0 rv == Big0 && word1 rv == Big1 then .exit .ovfl
      else .cont (mkWords Big0 Big1) bcnd
    else strtodFinishUp scale nd bcnd dsign (setWord0 rv2 (word0 rv2 + P * Exp_msk1)) y aadj
  else
    let (aadj', aadj1') : F64 × F64 :=
      if scale != 0 && decide (y ≤ 2 * P * Exp_msk1) then
        let (a2, a12) : F64 × F64 :=
          if F64.le aadj (F64.ofInt 0x7fffffff) then
            let z0 := (aadj.truncInt).toNat
            let z := if z0 ≤ 0 then 1 else z0
            let a := F64.ofInt z
            (a, if dsign then a else a.neg)
          else (aadj, aadj1)
        let a3 := setWord0 a12 (word0 a12 + (2 * P + 1) * Exp_msk1 + 2 ^ 32 - y)
        (a2, a3)
      else (aadj, aadj1)
    let adj := F64.mul aadj1' (ulpD rv)
    strtodFinishUp scale nd bcnd dsign (F64.add rv adj) y aadj'

theorem adjustStep_eq_body (rv : F64) (scale nd bcnd : Nat) (dsign : Bool) (delta bs : Bigint) :
    let aadj0 := ratio delta bs
    adjustStep rv scale nd bcnd dsign delta bs =
      if F64.le aadj0 d2 then
        if dsign then adjustBody rv scale nd bcnd dsign d1 d1
        else if word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0 then
          if word1 rv == 1 && word0 rv == 0 then
            if nd < bcnd then .brk rv bcnd else .exit .undfl
          else adjustBody rv scale nd bcnd dsign d1 dm1
        else
          let a := if F64.lt aadj0 d1 then dHalf else F64.mul aadj0 dHalf
          adjustBody rv scale nd bcnd dsign a a.neg
      else
        let a := F64.mul aadj0 dHalf
        adjustBody rv scale nd bcnd dsign a (if dsign then a else a.neg) := rfl

theorem adjustBody_y2046 (rv : F64) (scale nd bcnd : Nat) (dsign : Bool) (aadj aadj1 : F64)
    (hy : (word0 rv &&& Exp_mask) = Exp_msk1 * (1024 + Bias - 1)) :
    let rv1 := setWord0 rv (word0 rv + 2 ^ 32 - P * Exp_msk1)
    let rv2 := F64.add rv1 (F64.mul aadj1 (ulpD rv1))
    adjustBody rv scale nd bcnd dsign aadj aadj1 =
      if Exp_msk1 * (1024 + Bias - P) ≤ (word0 rv2 &&& Exp_mask) then
        if word0 rv == Big0 && word1 rv == Big1 then .exit .ovfl
        else .cont (mkWords Big0 Big1) bcnd
      else strtodFinishUp scale nd bcnd dsign (setWord0 rv2 (word0 rv2 + P * Exp_msk1)) (word0 rv &&& Exp_mask) aadj := by
  have hyb : ((word0 rv &&& Exp_mask) == Exp_msk1 * (1024 + Bias - 1)) = true := beq_iff_eq.2 hy
  have hif : ∀ (c : Bool) (t e : Step), c = true → (if c = true then t else e) = t := fun _ _ _ h => by rw [h]; rfl
  exact hif ((word0 rv &&& Exp_mask) == Exp_msk1 * (1024 + Bias - 1)) _ _ hyb

theorem adjustBody_ne2046 (rv : F64) (scale nd bcnd : Nat) (dsign : Bool) (aadj aadj1 : F64)
    (hy : (word0 rv &&& Exp_mask) ≠ Exp_msk1 * (1024 + Bias - 1)) :
    let y := word0 rv &&& Exp_mask
    let (aadj', aadj1') : F64 × F64 :=
      if scale != 0 && decide (y ≤ 2 * P * Exp_msk1) then
        let (a2, a12) : F64 × F64 :=
          if F64.le aadj (F64.ofInt 0x7fffffff) then
            let z0 := (aadj.truncInt).toNat
            let z := if z0 ≤ 0 then 1 else z0
            let a := F64.ofInt z
            (a, if dsign then a else a.neg)
          else (aadj, aadj1)
        let a3 := setWord0 a12 (word0 a12 + (2 * P + 1) * Exp_msk1 + 2 ^ 32 - y)
        (a2, a3)
      else (aadj, aadj1)
    adjustBody rv scale nd bcnd dsign aadj aadj1 =
      strtodFinishUp scale nd bcnd dsign (F64.add rv (F64.mul aadj1' (ulpD rv))) y aadj' := by
  have hyb : ((word0 rv &&& Exp_mask) == Exp_msk1 * (1024 + Bias - 1)) = false := beq_eq_false_iff_ne.2 hy
  have hif : ∀ (c : Bool) (t e : Step), c = false → (if c = true then t else e) = e := fun _ _ _ h => by rw [h]; rfl
  exact hif ((word0 rv &&& Exp_mask) == Exp_msk1 * (1024 + Bias - 1)) _ _ hyb

theorem adjustStep_y2046_pos {rv : F64} {scale nd bcnd : Nat} {delta bs : Bigint}
    (hy : (word0 rv &&& Exp_mask) = Exp_msk1 * (1024 + Bias - 1)) :
    let aadj0 := ratio delta bs
    let aadj := if F64.le aadj0 d2 then d1 else F64.mul aadj0 dHalf
    let rv1 := setWord0 rv (word0 rv + 2 ^ 32 - P * Exp_msk1)
    let rv2 := F64.add rv1 (F64.mul aadj (ulpD rv1))
    adjustStep rv scale nd bcnd true delta bs =
      if Exp_msk1 * (1024 + Bias - P) ≤ (word0 rv2 &&& Exp_mask) then
        if word0 rv == Big0 && word1 rv == Big1 then .exit .ovfl
        else .cont (mkWords Big0 Big1) bcnd
      else strtodFinishUp scale nd bcnd true (setWord0 rv2 (word0 rv2 + P * Exp_msk1)) (word0 rv &&& Exp_mask) aadj := by
  intro aadj0 aadj rv1 rv2
  let f : F64 → Step := fun a =>
    let rv2' := F64.add rv1 (F64.mul a (ulpD rv1))
    if Exp_msk1 * (1024 + Bias - P) ≤ (word0 rv2' &&& Exp_mask) then
      if word0 rv == Big0 && word1 rv == Big1 then .exit .ovfl
      else .cont (mkWords Big0 Big1) bcnd
    else strtodFinishUp scale nd bcnd true (setWord0 rv2' (word0 rv2' + P * Exp_msk1)) (word0 rv &&& Exp_mask) a
  change adjustStep rv scale nd bcnd true delta bs = f aadj
  by_cases hle : F64.le aadj0 d2 = true
  · have h1 : adjustStep rv scale nd bcnd true delta bs = adjustBody rv scale nd bcnd true d1 d1 := by
      rw [adjustStep_eq_body]; change (if F64.le aadj0 d2 = true then _ else _) = _
      rw [ite_eq_left hle, ite_eq_left rfl]
    have ha : aadj = d1 := by dsimp only [aadj]; rw [hle, ite_eq_left rfl]
    exact h1.trans ((adjustBody_y2046 rv scale nd bcnd true d1 d1 hy).trans (congrArg f ha.symm))
  · have h1 : adjustStep rv scale nd bcnd true delta bs =
        adjustBody rv scale nd bcnd true (F64.mul aadj0 dHalf) (F64.mul aadj0 dHalf) := by
      rw [adjustStep_eq_body]; change (if F64.le aadj0 d2 = true then _ else _) = _
      rw [ite_eq_right hle]
      change adjustBody rv scale nd bcnd true (F64.mul aadj0 dHalf)
        (if true = true then F64.mul aadj0 dHalf else (F64.mul aadj0 dHalf).neg) = _
      rw [ite_eq_left rfl]
    have ha : aadj = F64.mul aadj0 dHalf := by dsimp only [aadj]; rw [ite_eq_right hle]
    exact h1.trans ((adjustBody_y2046 rv scale nd bcnd true _ _ hy).trans (congrArg f ha.symm))


end PyLean.Binary64
