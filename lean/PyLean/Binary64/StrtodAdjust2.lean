import PyLean.Binary64.StrtodAdjust

namespace PyLean.Binary64

open PyLean.Binary64 F64

/-! ## Isolated `Rat` linear helpers (keeps `grind` away from `pw 971`/`pw 918`) -/

private theorem rl_add_ge {a b c d : Rat} (ha : a = c - b) (hb : b ≤ d) : c ≤ a + d := by grind
private theorem rl_le_sub {a b c : Rat} (h : a + b ≤ c) : b ≤ c - a := by grind
private theorem rl_add_sub {a b c : Rat} : a + c - b = (a - b) + c := by grind
private theorem rl_sub_ge_add {a b c d e f : Rat} (h1 : a ≤ b - c) (h2 : d ≤ e) (h3 : d - c = b - c + f) : a + f ≤ e - c := by grind
private theorem rl_add_nonneg {a b : Rat} (ha : 0 ≤ a) : b ≤ a + b := by grind
private theorem rl_half_cancel {a b c : Rat} (h : (2 : Rat) * b = 1) : 2 * a * c * b = a * c := by grind
private theorem rl_sub_pos {a b : Rat} (h : a < b) : 0 < b - a := by grind
private theorem rl_err_band {a e d x : Rat} (hlo : (1 - d) * e ≤ a) (hhi : a ≤ (1 + d) * e) (hd : d * e ≤ x) :
    e - x ≤ a ∧ a ≤ e + x := by grind
private theorem rl_rv_plus_E {a b c : Rat} : a * c + (b - a) * c = b * c := by grind
private theorem rl_sub_add_half {a b c : Rat} (h : c + c = b) : a - b + c = a - c := by grind
private theorem rl_sum_lo {r e d u a v x y : Rat} (h1 : e * u - d * u ≤ a * u) (h2 : r + e * u = v) (h3 : x - y ≤ v) :
    x - (y + d * u) ≤ r + a * u := by grind
private theorem rl_le_double_sub {a b c : Rat} (h1 : a = 2 * b) (h2 : c ≤ b) : b ≤ a - c := by grind
private theorem rl_lt_double_sub {a b c : Rat} (h1 : a = 2 * b) (h2 : c < b) : b < a - c := by grind
private theorem rl_near_contra {s r a u h e : Rat}
    (h1 : r ≤ a - 2 * u) (h2 : a - (h * u + e * u) ≤ s) (h4 : e * u < h * u)
    (h5 : h * u + h * u = u) (h6 : 0 < u)
    (hnear : Rat.abs (s - r) ≤ Rat.abs (s - (a - u))) : False := by
  unfold Rat.abs at hnear; split at hnear <;> split at hnear <;> grind
private theorem rl_sum_hi {s a u h : Rat} (h5 : h * u + h * u = u) (hu : 0 < u)
    (hnear : Rat.abs (s - (a - u)) ≤ Rat.abs (s - a)) : s ≤ a - h * u := by
  unfold Rat.abs at hnear; split at hnear <;> split at hnear <;> grind
private theorem rl_rv1_m {a b u : Rat} : a * u = b * u - (b - a) * u := by grind
private theorem rl_ha_m_lo {m h e u a x : Rat}
    (hlo : x - (h + e) * u ≤ (x - u) - m * u + a * u) (h4 : h * u + h * u = u) :
    (m + h - e) * u ≤ a * u := by grind
private theorem rl_ha_m_hi {m h u a x : Rat}
    (hhi : (x - u) - m * u + a * u ≤ x - h * u) (h4 : h * u + h * u = u) :
    a * u ≤ (m + h) * u := by grind
private theorem rl_L_ge {l m h e a : Rat} (h1 : l + 1 ≤ m) (h2 : m + h - e ≤ a) (h3 : a < l + 1) (h4 : e < h) : False := by grind
private theorem rl_L_le {l m h a : Rat} (h1 : m + 1 ≤ l) (h2 : a ≤ m + h) (h3 : l ≤ a) (h4 : h < 1) : False := by grind
private theorem rl_sub_ge_sub {a m c e : Rat} (h : m + c - e ≤ a) : c - e ≤ a - m := by grind
private theorem rl_sub_le {a m c : Rat} (h : a ≤ m + c) : a - m ≤ c := by grind
private theorem rl_sub_lt_sub {a b c : Rat} (h : b < c) : a - c < a - b := by grind
private theorem rl_lt_add_pos {a b : Rat} (h : 0 < b) : a < a + b := by grind

/-! ## `adjustStep_ovfl_spec`: overflow case (`V_t ≥ overflowLimit`) -/

theorem adjustStep_ovfl_spec {rv : F64} {nd bcnd : Nat} {dsign : Bool} {delta bs : Bigint} {V_t : Rat}
    (hf : rv.isFinite = true) (hs : rv.sign = false) (hbe : rv.bexp = 2046)
    (hVt_ov : overflowLimit ≤ V_t) (hVt_hi : V_t < pw 1200)
    (hE_le : rv ≠ mkWords Big0 Big1 → V_t - rv.toRat ≤ 65 * pw 971)
    (hgt : pw (-1) * (sulp rv 0).toRat < Rat.abs (rv.toRat - V_t))
    (hbs_n : Normal bs) (hdelta_n : Normal delta) (hbs_pos : 0 < bs.val)
    (hratio : (delta.val : Rat) / (bs.val : Rat) = 2 * Rat.abs (rv.toRat - V_t) / (sulp rv 0).toRat)
    (hdsign : dsign = true ↔ rv.toRat < V_t) :
    if rv = mkWords Big0 Big1 then
      adjustStep rv 0 nd bcnd dsign delta bs = .exit .ovfl
    else
      adjustStep rv 0 nd bcnd dsign delta bs = .cont (mkWords Big0 Big1) bcnd := by
  have hsu : (sulp rv 0).toRat = pw 971 := by
    have hv : ScaledValid rv 0 := ⟨hf, hs, Or.inl ⟨rfl, by omega⟩⟩
    have h := (sulp_toRat_of_scaled hv).2.2
    simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero, pw_zero, Rat.mul_one, ↓reduceIte] at h
    rw [h]; unfold F64.lsbExp; rw [hbe]; exact congrArg pw (by decide)
  have hrv_le_bm : rv.toRat ≤ (mkWords Big0 Big1).toRat := by
    rw [toRat_of_finite hf, hs, ite_eq_right (by decide), bigMax_ext.2.2.2.2.1]
    have hm : rv.mant ≤ 2 ^ 53 - 1 := by have := mant_lt rv; omega
    have hl : rv.lsbExp = 971 := by unfold F64.lsbExp; rw [hbe]; decide
    rw [hl]; exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos 971))
  have hrv_lt_Vt : rv.toRat < V_t := by
    have hbm_lt : (mkWords Big0 Big1).toRat < overflowLimit := by
      rw [overflowLimit_eq_bigMax_add]
      exact rl_lt_add_pos (Rat.mul_pos (pw_pos (-1)) (pw_pos 971))
    exact rat_lt_of_lt_of_le' (rat_lt_of_le_of_lt hrv_le_bm hbm_lt) hVt_ov
  have hds : dsign = true := hdsign.2 hrv_lt_Vt
  have habs : Rat.abs (rv.toRat - V_t) = V_t - rv.toRat := by
    have h : ∀ {a b : Rat}, a < b → Rat.abs (a - b) = b - a := fun h => by
      rw [abs_of_nonpos (by grind)]; grind
    exact h hrv_lt_Vt
  have hq_gt1 : (1 : Rat) < (delta.val : Rat) / (bs.val : Rat) := by
    rw [hratio, hsu, habs]
    rw [hsu, habs] at hgt
    have hp := pw_pos 971
    have h1 : pw 971 < 2 * (V_t - rv.toRat) := by
      have h2 := Rat.mul_lt_mul_of_pos_left hgt (by decide : (0 : Rat) < 2)
      rwa [← Rat.mul_assoc, show (2 : Rat) * pw (-1) = 1 by decide +kernel, Rat.one_mul] at h2
    have h3 := Rat.mul_lt_mul_of_pos_right h1 (rat_inv_pos hp)
    rwa [Rat.mul_inv_cancel _ (Rat.ne_of_gt hp), ← Rat.div_def] at h3
  have hq_lt800 : (delta.val : Rat) / (bs.val : Rat) < pw 800 := by
    rw [hratio, hsu, habs]
    have hrv_nn := toRat_nonneg_of_sign_false hf hs
    have hsub_lt : V_t - rv.toRat < pw 1200 := by
      have h : ∀ {a b c : Rat}, 0 ≤ b → a < c → a - b < c := fun h1 h2 => by grind
      exact h hrv_nn hVt_hi
    have h1 : 2 * (V_t - rv.toRat) < 2 * pw 1200 :=
      Rat.mul_lt_mul_of_pos_left hsub_lt (by decide : (0 : Rat) < 2)
    have h2 := Rat.mul_lt_mul_of_pos_right h1 (rat_inv_pos (pw_pos 971))
    rw [← Rat.div_def] at h2
    have h3 : 2 * pw 1200 * (pw 971)⁻¹ = pw 230 := by
      rw [← pw_one, ← pw_neg, ← pw_add, ← pw_add]; exact congrArg pw (by decide)
    rw [h3] at h2
    exact rat_lt_trans h2 (pw_lt (by decide))
  have hanz : delta.val ≠ 0 := by
    intro h0; rw [h0, show ((0 : Nat) : Rat) = 0 from rfl, Rat.div_def, Rat.zero_mul] at hq_gt1
    exact Rat.not_le.2 hq_gt1 (by decide)
  have hwds := ratio_wds_diff_of_bounds hdelta_n hbs_n (Nat.ne_of_gt hbs_pos) hq_gt1 hq_lt800
  clear hVt_hi hq_lt800
  have hrr := ratio_rel_err hdelta_n hbs_n hanz (Nat.ne_of_gt hbs_pos) hwds.1 hwds.2
  dsimp only at hrr
  obtain ⟨ha0_f, ha0_s, ha0_lo, ha0_hi⟩ := hrr
  have hy_eq : word0 rv &&& Exp_mask = Exp_msk1 * (1024 + Bias - 1) := by
    rw [word0_exp_mask_eq hs, hbe]; decide
  have hrv1 := setWord0_sub53 hf hs (by omega)
  dsimp only at hrv1
  let rv1 := setWord0 rv (word0 rv + 2 ^ 32 - P * Exp_msk1)
  have hrv1_be : rv1.bexp = 1993 := by dsimp only [rv1]; rw [hrv1.2.2.1, hbe]
  have hulp1 := ulpD_spec_of_normal hrv1.1 hrv1.2.1 (by omega)
  have hulp1_val : (ulpD rv1).toRat = pw 918 := by
    rw [hulp1.2.2]; unfold F64.lsbExp; rw [hrv1_be]; exact congrArg pw (by decide)
  have hd2_facts : d2.isFinite = true ∧ d2.sign = false ∧ d2.toRat = 2 := by decide +kernel
  have hd1_facts : d1.isFinite = true ∧ d1.sign = false ∧ d1.toRat = 1 ∧ d1.bexp = 1023 := by decide +kernel
  have hhalf_f : dHalf.isFinite = true ∧ dHalf.sign = false ∧ dHalf.toRat = pw (-1) :=
    ⟨dHalf_facts.1, dHalf_facts.2.1, dHalf_facts.2.2⟩
  by_cases hbm : rv = mkWords Big0 Big1
  · -- Case 1: `rv = BigMax` → `.exit .ovfl`!
    simp only [hbm, ↓reduceIte]
    have hrv1_val : rv1.toRat = pw 971 - pw 918 := by
      dsimp only [rv1]; rw [hrv1.2.2.2.2, hbm, bigMax_ext.2.2.2.2.1, Rat.mul_assoc, ← pw_add,
        show (971 : Int) + -53 = 918 by decide]
      have h1 : ((2 ^ 53 - 1 : Nat) : Rat) = pw 53 - 1 := by
        rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
      rw [h1, rat_sub_mul, Rat.one_mul, ← pw_add, show (53 : Int) + 918 = 971 by decide]
    have hexit_of_a1 : ∀ (a1 : F64), a1.isFinite = true → a1.sign = false → (1 : Rat) ≤ a1.toRat →
        Exp_msk1 * (1024 + Bias - P) ≤ (word0 (F64.add rv1 (F64.mul a1 (ulpD rv1))) &&& Exp_mask) := by
      intro a1 ha1f ha1s ha1_ge1
      have ha1_pos : 0 < a1.toRat := rat_lt_of_lt_of_le (by decide) ha1_ge1
      have hprod_pos : 0 < a1.toRat * pw 918 := Rat.mul_pos ha1_pos (pw_pos 918)
      have hmul_eq : F64.mul a1 (ulpD rv1) = ofRat (a1.toRat * pw 918) := by
        have hm := mul_of_finite ha1f hulp1.1
        rw [hulp1_val, ite_eq_right (Rat.ne_of_gt hprod_pos)] at hm; exact hm
      by_cases hmul_fin : (F64.mul a1 (ulpD rv1)).isFinite = true
      · have hmul_s : (F64.mul a1 (ulpD rv1)).sign = false := by
          rw [hmul_eq]; exact ofRat_nonneg_sign_false (Rat.le_of_lt hprod_pos)
        have hmul_ge : pw 918 ≤ (F64.mul a1 (ulpD rv1)).toRat := by
          rw [hmul_eq]
          have hrep : Rep binary64 (pw 918) := ⟨1, 918, by decide, by decide, Or.inl (by rw [show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul])⟩
          have hge1 : pw 918 ≤ a1.toRat * pw 918 := by
            have := Rat.mul_le_mul_of_nonneg_right ha1_ge1 (Rat.le_of_lt (pw_pos 918)); rwa [Rat.one_mul] at this
          exact ofRat_ge_of_rep' hrep hge1 (by rw [← hmul_eq]; exact hmul_fin)
        have hsum_ge : pw 971 ≤ rv1.toRat + (F64.mul a1 (ulpD rv1)).toRat :=
          rl_add_ge hrv1_val hmul_ge
        have hsum_pos : 0 < rv1.toRat + (F64.mul a1 (ulpD rv1)).toRat :=
          rat_lt_of_lt_of_le (pw_pos 971) hsum_ge
        have hadd_eq : F64.add rv1 (F64.mul a1 (ulpD rv1)) = ofRat (rv1.toRat + (F64.mul a1 (ulpD rv1)).toRat) := by
          have ha := add_of_finite hrv1.1 hmul_fin
          rw [ite_eq_right (Rat.ne_of_gt hsum_pos)] at ha; exact ha
        by_cases hadd_fin : (F64.add rv1 (F64.mul a1 (ulpD rv1))).isFinite = true
        · have hadd_s : (F64.add rv1 (F64.mul a1 (ulpD rv1))).sign = false := by
            rw [hadd_eq]; exact ofRat_nonneg_sign_false (Rat.le_of_lt hsum_pos)
          have hrep971 : Rep binary64 (pw 971) := ⟨1, 971, by decide, by decide, Or.inl (by rw [show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul])⟩
          have hadd_ge : pw 971 ≤ (F64.add rv1 (F64.mul a1 (ulpD rv1))).toRat := by
            rw [hadd_eq]; exact ofRat_ge_of_rep' hrep971 hsum_ge (by rw [← hadd_eq]; exact hadd_fin)
          have hbe1994 : 1994 ≤ (F64.add rv1 (F64.mul a1 (ulpD rv1))).bexp := by
            apply Classical.byContradiction; intro hlt
            exact Rat.not_le.2 (toRat_lt_of_bexp_le hadd_fin hadd_s (show (F64.add rv1 (F64.mul a1 (ulpD rv1))).bexp ≤ 1993 by omega)) hadd_ge
          rw [word0_exp_mask_eq hadd_s, show Exp_msk1 = 2 ^ 20 by decide, show Bias = 1023 by rfl, show P = 53 by rfl]; omega
        · -- `F64.add` overflowed to `+inf`!
          have hinf : F64.add rv1 (F64.mul a1 (ulpD rv1)) = F64.inf false := by
            rw [hadd_eq] at hadd_fin ⊢
            have hge := Rat.not_lt.1 (fun h => hadd_fin ((ofRat_isFinite _).2 h))
            rw [abs_of_nonneg (Rat.le_of_lt hsum_pos)] at hge
            exact ofRat_inf_of_ge hge
          rw [hinf]; decide
      · -- `F64.mul` overflowed to `+inf`, so `F64.add rv1 (+inf) = +inf`!
        have hminf : F64.mul a1 (ulpD rv1) = F64.inf false := by
          rw [hmul_eq] at hmul_fin ⊢
          have hge := Rat.not_lt.1 (fun h => hmul_fin ((ofRat_isFinite _).2 h))
          rw [abs_of_nonneg (Rat.le_of_lt hprod_pos)] at hge
          exact ofRat_inf_of_ge hge
        have hadd_inf : F64.add rv1 (F64.inf false) = F64.inf false := by
          unfold F64.add
          rw [isNaN_false_of_finite hrv1.1, isInf_false_of_finite hrv1.1,
            show (F64.inf false).isNaN = false by decide, show (F64.inf false).isInf = true by decide]; rfl
        rw [hminf, hadd_inf]; decide
    have hbm_cond : (word0 (mkWords Big0 Big1) == Big0 && word1 (mkWords Big0 Big1) == Big1) = true := by
      rw [bigMax_ext.2.2.2.2.2.1, bigMax_ext.2.2.2.2.2.2]; decide
    have hy_bm : (word0 (mkWords Big0 Big1) &&& Exp_mask) = Exp_msk1 * (1024 + Bias - 1) := by
      rw [← hbm]; exact hy_eq
    rw [hds, adjustStep_eq_body]
    change (if F64.le (ratio delta bs) d2 = true then _ else _) = _
    by_cases hle2 : F64.le (ratio delta bs) d2 = true
    · rw [ite_eq_left hle2, ite_eq_left rfl, adjustBody_y2046 _ _ _ _ _ _ _ hy_bm]
      have hge := hexit_of_a1 d1 hd1_facts.1 hd1_facts.2.1 (by rw [hd1_facts.2.2.1]; exact Rat.le_refl)
      dsimp only [rv1] at hge; rw [hbm] at hge
      change (if Exp_msk1 * (1024 + Bias - P) ≤ _ then _ else _) = _
      rw [ite_eq_left hge, ite_eq_left hbm_cond]
    · rw [ite_eq_right hle2]
      change adjustBody _ _ _ _ _ (F64.mul (ratio delta bs) dHalf)
        (if true = true then F64.mul (ratio delta bs) dHalf else (F64.mul (ratio delta bs) dHalf).neg) = _
      rw [ite_eq_left rfl, adjustBody_y2046 _ _ _ _ _ _ _ hy_bm]
      have hgt2 : (2 : Rat) < (ratio delta bs).toRat := by
        rw [le_of_finite ha0_f hd2_facts.1, hd2_facts.2.2, decide_eq_true_eq] at hle2
        exact Rat.not_le.1 hle2
      have ha0_be : 1024 ≤ (ratio delta bs).bexp := by
        apply Classical.byContradiction; intro hlt
        exact Rat.not_le.2 (toRat_lt_of_bexp_le ha0_f ha0_s (show (ratio delta bs).bexp ≤ 1023 by omega)) (Rat.le_of_lt hgt2)
      have ha_ex := mul_pow2_exact ha0_f hhalf_f.1 hhalf_f.2.1 hhalf_f.2.2
        (by unfold F64.lsbExp; omega)
        (by have := bexp_lt_2047 ha0_f; omega) (by omega)
      have ha_ge1 : (1 : Rat) ≤ (F64.mul (ratio delta bs) dHalf).toRat := by
        rw [ha_ex.2.2]
        have := Rat.mul_lt_mul_of_pos_right hgt2 (pw_pos (-1))
        rw [show (2 : Rat) * pw (-1) = 1 by decide +kernel] at this
        exact Rat.le_of_lt this
      have hge := hexit_of_a1 (F64.mul (ratio delta bs) dHalf) ha_ex.1 (by rw [ha_ex.2.1]; exact ha0_s) ha_ge1
      dsimp only [rv1] at hge; rw [hbm] at hge
      change (if Exp_msk1 * (1024 + Bias - P) ≤ _ then _ else _) = _
      rw [ite_eq_left hge, ite_eq_left hbm_cond]
  · -- Case 2: `rv ≠ BigMax`, `rv.bexp = 2046`, `V_t - rv.toRat ≤ 65 * pw 971` → `.cont BigMax bcnd`!
    simp only [hbm, ↓reduceIte]
    have hE_le65 := hE_le hbm
    have hm_le : rv.mant ≤ 2 ^ 53 - 2 := by
      have hmlt := mant_lt rv
      apply Classical.byContradiction; intro hgt; have hm53 : rv.mant = 2 ^ 53 - 1 := by omega
      apply hbm; apply toRat_inj hf bigMax_ext.1
      · unfold F64.isZero; rw [Bool.and_eq_false_iff, beq_eq_false_iff_ne]; left; omega
      · rw [toRat_of_finite hf, hs, ite_eq_right (by decide), bigMax_ext.2.2.2.2.1, hm53]
        have hl : rv.lsbExp = 971 := by unfold F64.lsbExp; rw [hbe]; decide
        rw [hl]
    have hbm_sub : pw 971 ≤ (mkWords Big0 Big1).toRat - rv.toRat := by
      rw [toRat_of_finite hf, hs, ite_eq_right (by decide), bigMax_ext.2.2.2.2.1]
      have hl : rv.lsbExp = 971 := by unfold F64.lsbExp; rw [hbe]; decide
      rw [hl, ← rat_sub_mul]
      have h1 : (1 : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) - (rv.mant : Rat) := by
        have h2 : ((rv.mant + 1 : Nat) : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := Rat.natCast_le_natCast.2 (by omega)
        rw [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl] at h2
        exact rl_le_sub h2
      have h3 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos 971))
      rwa [Rat.one_mul] at h3
    have hV_sub_ge : mkRat 3 2 * pw 971 ≤ V_t - rv.toRat := by
      have h1 : overflowLimit - rv.toRat = ((mkWords Big0 Big1).toRat - rv.toRat) + pw (-1) * pw 971 := by
        rw [overflowLimit_eq_bigMax_add]; exact rl_add_sub
      have h2 : mkRat 3 2 = 1 + pw (-1) := by decide +kernel
      rw [h2, Rat.add_mul, Rat.one_mul]
      exact rl_sub_ge_add hbm_sub hVt_ov h1
    have hq_ge3 : (3 : Rat) ≤ (delta.val : Rat) / (bs.val : Rat) := by
      rw [hratio, hsu, habs, Rat.div_def]
      have h1 : 3 * pw 971 ≤ 2 * (V_t - rv.toRat) := by
        have := Rat.mul_le_mul_of_nonneg_left hV_sub_ge (by decide : (0 : Rat) ≤ 2)
        rwa [← Rat.mul_assoc, show (2 : Rat) * mkRat 3 2 = 3 by decide +kernel] at this
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (rat_inv_pos (pw_pos 971)))
      rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos 971)), Rat.mul_one] at h2
    have hq_le130 : (delta.val : Rat) / (bs.val : Rat) ≤ 130 := by
      rw [hratio, hsu, habs, Rat.div_def]
      have h1 := Rat.mul_le_mul_of_nonneg_left hE_le65 (by decide : (0 : Rat) ≤ 2)
      have h265 : (2 : Rat) * 65 = 130 := by decide +kernel
      rw [← Rat.mul_assoc, h265] at h1
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (rat_inv_pos (pw_pos 971)))
      rwa [Rat.mul_assoc (130 : Rat), Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos 971)), Rat.mul_one] at h2
    have ha0_gt2 : (2 : Rat) < (ratio delta bs).toRat := by
      have h1 : (2 : Rat) < (1 - 4 * pw (-52)) * 3 := by decide +kernel
      have h2 : (1 - 4 * pw (-52)) * 3 ≤ (1 - 4 * pw (-52)) * ((delta.val : Rat) / (bs.val : Rat)) :=
        Rat.mul_le_mul_of_nonneg_left hq_ge3 (by decide +kernel)
      exact rat_lt_of_lt_of_le' h1 (Rat.le_trans h2 ha0_lo)
    have ha0_lt132 : (ratio delta bs).toRat < 132 := by
      have h1 : (1 + 4 * pw (-52)) * 130 < 132 := by decide +kernel
      have h2 := Rat.mul_le_mul_of_nonneg_left hq_le130 (by decide +kernel : 0 ≤ 1 + 4 * pw (-52))
      exact rat_lt_of_le_of_lt (Rat.le_trans ha0_hi h2) h1
    have hle2_f : F64.le (ratio delta bs) d2 = false := by
      rw [le_of_finite ha0_f hd2_facts.1, hd2_facts.2.2, decide_eq_false_iff_not]
      exact Rat.not_le.2 ha0_gt2
    have ha0_be_lo : 1024 ≤ (ratio delta bs).bexp := by
      apply Classical.byContradiction; intro hlt
      exact Rat.not_le.2 (toRat_lt_of_bexp_le ha0_f ha0_s (show (ratio delta bs).bexp ≤ 1023 by omega)) (Rat.le_of_lt ha0_gt2)
    have ha0_be_hi : (ratio delta bs).bexp ≤ 1030 := by
      apply Classical.byContradiction; intro hgt
      have hge := toRat_ge_of_bexp_ge ha0_f ha0_s (by omega) (show 1031 ≤ (ratio delta bs).bexp by omega)
      have h132 : (132 : Rat) ≤ pw 8 := by decide +kernel
      exact Rat.not_le.2 ha0_lt132 (Rat.le_trans h132 hge)
    have ha_ex := mul_pow2_exact ha0_f hhalf_f.1 hhalf_f.2.1 hhalf_f.2.2
      (by unfold F64.lsbExp; omega) (by omega) (by omega)
    let aadj := F64.mul (ratio delta bs) dHalf
    have ha_f : aadj.isFinite = true := ha_ex.1
    have ha_s : aadj.sign = false := by dsimp only [aadj]; rw [ha_ex.2.1]; exact ha0_s
    have ha_lo : 1 < aadj.toRat := by
      dsimp only [aadj]; rw [ha_ex.2.2]
      have := Rat.mul_lt_mul_of_pos_right ha0_gt2 (pw_pos (-1))
      rwa [show (2 : Rat) * pw (-1) = 1 by decide +kernel] at this
    have ha_hi : aadj.toRat < 66 := by
      dsimp only [aadj]; rw [ha_ex.2.2]
      have := Rat.mul_lt_mul_of_pos_right ha0_lt132 (pw_pos (-1))
      rwa [show (132 : Rat) * pw (-1) = 66 by decide +kernel] at this
    have ha_be : 1023 ≤ aadj.bexp ∧ aadj.bexp ≤ 1029 := by
      constructor
      · apply Classical.byContradiction; intro hlt
        exact Rat.not_le.2 (toRat_lt_of_bexp_le ha_f ha_s (show aadj.bexp ≤ 1022 by omega)) (Rat.le_of_lt ha_lo)
      · apply Classical.byContradiction; intro hgt
        have hge := toRat_ge_of_bexp_ge ha_f ha_s (by omega) (show 1030 ≤ aadj.bexp by omega)
        have h66 : (66 : Rat) ≤ pw 7 := by decide +kernel
        exact Rat.not_le.2 ha_hi (Rat.le_trans h66 hge)
    have hadj_ex := mul_pow2_exact ha_f hulp1.1 hulp1.2.1 hulp1_val
      (by unfold F64.lsbExp; omega) (by omega) (by omega)
    let adj := F64.mul aadj (ulpD rv1)
    let rv2 := F64.add rv1 adj
    have hsum_pos : 0 < rv1.toRat + adj.toRat :=
      rat_lt_of_lt_of_le (Rat.mul_pos (rat_lt_of_lt_of_le (by decide) (Rat.le_of_lt ha_lo)) (pw_pos 918))
        (by rw [hadj_ex.2.2]; exact rl_add_nonneg (toRat_nonneg_of_sign_false hrv1.1 hrv1.2.1))
    have hrv2_eq : rv2 = ofRat (rv1.toRat + adj.toRat) := by
      dsimp only [rv2]; have h := add_of_finite hrv1.1 hadj_ex.1
      rw [ite_eq_right (Rat.ne_of_gt hsum_pos)] at h; exact h
    have hnot_bm_cond : (word0 rv == Big0 && word1 rv == Big1) = false := by
      rw [Bool.and_eq_false_iff, beq_eq_false_iff_ne, beq_eq_false_iff_ne]
      apply Classical.byContradiction; intro hboth
      have h1 : word0 rv = Big0 ∧ word1 rv = Big1 := by
        exact ⟨Classical.byContradiction (fun h => hboth (Or.inl h)), Classical.byContradiction (fun h => hboth (Or.inr h))⟩
      apply hbm; apply F64.ext
      have h2 := word_parts rv
      have h3 : rv.bits = word0 rv * 2 ^ 32 + word1 rv := by
        unfold word0 word1; omega
      have h4 : (mkWords Big0 Big1).bits = Big0 * 2 ^ 32 + Big1 := by decide +kernel
      rw [h3, h4, h1.1, h1.2]
    rw [hds, adjustStep_eq_body]
    change (if F64.le (ratio delta bs) d2 = true then _ else _) = _
    rw [ite_eq_right (by rw [hle2_f]; decide)]
    change adjustBody _ _ _ _ _ aadj (if true = true then aadj else aadj.neg) = _
    rw [ite_eq_left rfl, adjustBody_y2046 _ _ _ _ _ _ _ hy_eq]
    change (if Exp_msk1 * (1024 + Bias - P) ≤ (word0 rv2 &&& Exp_mask) then
        if word0 rv == Big0 && word1 rv == Big1 then Step.exit StrtodExit.ovfl else Step.cont (mkWords Big0 Big1) bcnd
      else strtodFinishUp 0 nd bcnd true (setWord0 rv2 (word0 rv2 + P * Exp_msk1)) (word0 rv &&& Exp_mask) aadj) =
      Step.cont (mkWords Big0 Big1) bcnd
    by_cases hov : Exp_msk1 * (1024 + Bias - P) ≤ (word0 rv2 &&& Exp_mask)
    · rw [ite_eq_left hov, ite_eq_right (by rw [hnot_bm_cond]; decide)]
    · -- `rv2.bexp < 1994`: show `setWord0 rv2 (+P) = BigMax` AND `strtodFinishUp` returns `.cont`!
      rw [ite_eq_right hov]
      -- Compute `aadj` error relative to `E := (V_t - rv.toRat) / pw 971`:
      let E := (V_t - rv.toRat) / pw 971
      have hE_eq : (delta.val : Rat) / (bs.val : Rat) * pw (-1) = E := by
        dsimp only [E]; rw [hratio, hsu, habs, Rat.div_def, Rat.div_def]
        exact rl_half_cancel (by decide +kernel)
      have ha_err_lo : (1 - 4 * pw (-52)) * E ≤ aadj.toRat := by
        dsimp only [aadj]; rw [ha_ex.2.2, ← hE_eq, ← Rat.mul_assoc]
        exact Rat.mul_le_mul_of_nonneg_right ha0_lo (Rat.le_of_lt (pw_pos (-1)))
      have ha_err_hi : aadj.toRat ≤ (1 + 4 * pw (-52)) * E := by
        dsimp only [aadj]; rw [ha_ex.2.2, ← hE_eq, ← Rat.mul_assoc]
        exact Rat.mul_le_mul_of_nonneg_right ha0_hi (Rat.le_of_lt (pw_pos (-1)))
      have hE_le65' : E ≤ 65 := by
        dsimp only [E]; rw [Rat.div_def]
        have h1 := Rat.mul_le_mul_of_nonneg_right hE_le65 (Rat.le_of_lt (rat_inv_pos (pw_pos 971)))
        rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos 971)), Rat.mul_one] at h1
      have hE_pos : 0 < E := by dsimp only [E]; rw [Rat.div_def]; exact Rat.mul_pos (rl_sub_pos hrv_lt_Vt) (rat_inv_pos (pw_pos 971))
      have ha_sub_E : E - pw (-43) ≤ aadj.toRat ∧ aadj.toRat ≤ E + pw (-43) := by
        have h465 : 4 * pw (-52) * 65 ≤ pw (-43) := by
          have h1 : (4 : Rat) * pw (-52) * 65 = 260 * pw (-52) := by
            have : ∀ {x : Rat}, 4 * x * 65 = 260 * x := fun {x} => by grind
            exact this
          rw [h1]
          have h2 : (260 : Rat) ≤ pw 9 := by decide +kernel
          have h3 := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt (pw_pos (-52)))
          rwa [← pw_add, show (9 : Int) + -52 = -43 by decide] at h3
        have h1 : 4 * pw (-52) * E ≤ pw (-43) :=
          Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hE_le65' (by decide +kernel)) h465
        exact rl_err_band ha_err_lo ha_err_hi h1
      -- Lower bound on `rv1.toRat + adj.toRat`:
      have hrv1_plus_E : rv1.toRat + E * pw 918 = V_t * pw (-53) := by
        dsimp only [rv1, E]; rw [hrv1.2.2.2.2, Rat.div_def, Rat.mul_assoc,
          show (pw 971)⁻¹ * pw 918 = pw (-53) by rw [← pw_neg, ← pw_add]; exact congrArg pw (by decide)]
        exact rl_rv_plus_E
      have hVt_53_ge : pw 971 - pw (-1) * pw 918 ≤ V_t * pw (-53) := by
        have h1 := Rat.mul_le_mul_of_nonneg_right hVt_ov (Rat.le_of_lt (pw_pos (-53)))
        rw [overflowLimit_eq_bigMax_add, bigMax_ext.2.2.2.2.1, Rat.add_mul,
          Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (971 : Int) + -53 = 918 by decide] at h1
        have h2 : ((2 ^ 53 - 1 : Nat) : Rat) * pw 918 + pw (-1) * pw 918 = pw 971 - pw (-1) * pw 918 := by
          have h3 : ((2 ^ 53 - 1 : Nat) : Rat) = pw 53 - 1 := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
          rw [h3, rat_sub_mul, Rat.one_mul, ← pw_add, show (53 : Int) + 918 = 971 by decide]
          have h4 : pw (-1) + pw (-1) = 1 := by decide +kernel
          have h5 : pw (-1) * pw 918 + pw (-1) * pw 918 = pw 918 := by rw [← Rat.add_mul, h4, Rat.one_mul]
          exact rl_sub_add_half h5
        rwa [h2] at h1
      have hsum_lo : pw 971 - (pw (-1) + pw (-43)) * pw 918 ≤ rv1.toRat + adj.toRat := by
        rw [hadj_ex.2.2]
        have h1 : (E - pw (-43)) * pw 918 ≤ aadj.toRat * pw 918 :=
          Rat.mul_le_mul_of_nonneg_right ha_sub_E.1 (Rat.le_of_lt (pw_pos 918))
        rw [rat_sub_mul] at h1
        rw [Rat.add_mul]
        exact rl_sum_lo h1 hrv1_plus_E hVt_53_ge
      -- `rv2` must be finite (otherwise `rv2 = F64.inf false`, contradicting `¬ hov`)!
      have hrv2_f : rv2.isFinite = true := by
        apply Classical.byContradiction; intro hnf
        have hinf : rv2 = F64.inf false := by
          rw [hrv2_eq] at hnf ⊢
          have hge := Rat.not_lt.1 (fun h => hnf ((ofRat_isFinite _).2 h))
          rw [abs_of_nonneg (Rat.le_of_lt hsum_pos)] at hge
          exact ofRat_inf_of_ge hge
        exact hov (by rw [hinf]; decide)
      have hrv2_s : rv2.sign = false := by rw [hrv2_eq]; exact ofRat_nonneg_sign_false (Rat.le_of_lt hsum_pos)
      have hrv2_be_lt : rv2.bexp < 1994 := by
        apply Classical.byContradiction; intro hge; apply hov
        rw [word0_exp_mask_eq hrv2_s, show Exp_msk1 = 2 ^ 20 by decide, show Bias = 1023 by rfl, show P = 53 by rfl]; omega
      -- Since `rv2.bexp ≤ 1993`, `rv2.toRat ≤ pw 971 - pw 918`; and since `rv1 + adj > pw 971 - 1.5 * pw 918`,
      -- `rv2.toRat` MUST equal `pw 971 - pw 918`!
      have hbm53_val : (pw 971 - pw 918 : Rat) = ((2 ^ 53 - 1 : Nat) : Rat) * pw 918 := by
        have h3 : ((2 ^ 53 - 1 : Nat) : Rat) = pw 53 - 1 := by
          rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
        rw [h3, rat_sub_mul, Rat.one_mul, ← pw_add, show (53 : Int) + 918 = 971 by decide]
      have hbm53_rep : Rep binary64 (pw 971 - pw 918) :=
        ⟨2 ^ 53 - 1, 918, by decide, by decide, Or.inl hbm53_val⟩
      have hrv2_le : rv2.toRat ≤ pw 971 - pw 918 := by
        rw [toRat_of_finite hrv2_f, hrv2_s, ite_eq_right (by decide), hbm53_val]
        have hm : rv2.mant ≤ 2 ^ 53 - 1 := Nat.le_sub_one_of_lt (mant_lt rv2)
        have hl : rv2.lsbExp ≤ 918 := by
          unfold F64.lsbExp
          have : ∀ {b : Nat}, b < 1994 → ((max b 1 : Nat) : Int) - 1075 ≤ 918 := fun h => by omega
          exact this hrv2_be_lt
        have hnn : (0 : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := Rat.natCast_le_natCast.2 (Nat.zero_le _)
        exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _)))
          (Rat.mul_le_mul_of_nonneg_left (pw_le hl) hnn)
      have hrv2_ge : pw 971 - pw 918 ≤ rv2.toRat := by
        apply Classical.byContradiction; intro hlt
        have hlt' : rv2.toRat < pw 971 - pw 918 := Rat.not_le.1 hlt
        -- Then `rv2.toRat ≤ pw 971 - 2 * pw 918`!
        have hrv2_le2 : rv2.toRat ≤ pw 971 - 2 * pw 918 := by
          by_cases h1993 : rv2.bexp = 1993
          · have hltm : rv2.mant < 2 ^ 53 - 1 := by
              apply Classical.byContradiction; intro hge
              have hm53 : rv2.mant = 2 ^ 53 - 1 := by
                have hml := mant_lt rv2
                have : ∀ {m : Nat}, m < 2 ^ 53 → ¬(m < 2 ^ 53 - 1) → m = 2 ^ 53 - 1 := fun a b => by omega
                exact this hml hge
              have heq : rv2.toRat = pw 971 - pw 918 := by
                rw [toRat_of_finite hrv2_f, hrv2_s, ite_eq_right (by decide), hm53, hbm53_val]
                have hl : rv2.lsbExp = 918 := by unfold F64.lsbExp; rw [h1993]; decide
                rw [hl]
              rw [heq] at hlt'; exact Rat.lt_irrefl hlt'
            rw [toRat_of_finite hrv2_f, hrv2_s, ite_eq_right (by decide)]
            have hl : rv2.lsbExp = 918 := by unfold F64.lsbExp; rw [h1993]; decide
            rw [hl]
            have h1 : ((2 ^ 53 - 2 : Nat) : Rat) * pw 918 = pw 971 - 2 * pw 918 := by
              have h3 : ((2 ^ 53 - 2 : Nat) : Rat) = pw 53 - 2 := by
                rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
              rw [h3, rat_sub_mul, ← pw_add, show (53 : Int) + 918 = 971 by decide]
            rw [← h1]
            exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (Nat.le_sub_one_of_lt hltm)) (Rat.le_of_lt (pw_pos 918))
          · have hbe1992 : rv2.bexp ≤ 1992 := by
              have : ∀ {b : Nat}, b < 1994 → b ≠ 1993 → b ≤ 1992 := fun a b => by omega
              exact this hrv2_be_lt h1993
            have hlt2 := toRat_lt_of_bexp_le (b := 1992) hrv2_f hrv2_s hbe1992
            rw [show ((1992 : Nat) : Int) - 1022 = 970 by decide] at hlt2
            have hle2 : pw 970 ≤ pw 971 - 2 * pw 918 := by
              have h1 : pw 971 = 2 * pw 970 := by rw [← pw_one, ← pw_add]; exact congrArg pw (by decide)
              have h2 : 2 * pw 918 ≤ pw 970 := by
                rw [← pw_one, ← pw_add]; exact pw_le (by decide)
              exact rl_le_double_sub h1 h2
            exact Rat.le_trans (Rat.le_of_lt hlt2) hle2
        have hnear := ofRat_nearest_rep (rv1.toRat + adj.toRat) (by rw [← hrv2_eq]; exact hrv2_f) hbm53_rep
        rw [← hrv2_eq] at hnear
        have h43 : pw (-43) < pw (-1) := pw_lt (by decide)
        have hhalf : pw (-1) * pw 918 + pw (-1) * pw 918 = pw 918 := by
          rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
        have hpos918 := pw_pos 918
        have h43_u := Rat.mul_lt_mul_of_pos_right h43 hpos918
        rw [Rat.add_mul] at hsum_lo
        exact rl_near_contra hrv2_le2 hsum_lo h43_u hhalf hpos918 hnear
      have hrv2_val : rv2.toRat = pw 971 - pw 918 := Rat.le_antisymm hrv2_le hrv2_ge
      have hrv2_be : rv2.bexp = 1993 := by
        apply Classical.byContradiction; intro hne
        have hbe1992 : rv2.bexp ≤ 1992 := by
          have : ∀ {b : Nat}, b < 1994 → b ≠ 1993 → b ≤ 1992 := fun a b => by omega
          exact this hrv2_be_lt hne
        have hlt := toRat_lt_of_bexp_le (b := 1992) hrv2_f hrv2_s hbe1992
        rw [show ((1992 : Nat) : Int) - 1022 = 970 by decide] at hlt
        have h1 : pw 970 < pw 971 - pw 918 := by
          have ha : pw 971 = 2 * pw 970 := by rw [← pw_one, ← pw_add]; exact congrArg pw (by decide)
          have hb : pw 918 < pw 970 := pw_lt (by decide)
          exact rl_lt_double_sub ha hb
        rw [hrv2_val] at hlt; exact Rat.not_lt.2 (Rat.le_of_lt h1) hlt
      have hsh := setWord0_add53 hrv2_f hrv2_s (by rw [hrv2_be]; decide) (by rw [hrv2_be]; decide)
      dsimp only at hsh
      have hrv'_eq_bm : setWord0 rv2 (word0 rv2 + P * Exp_msk1) = mkWords Big0 Big1 := by
        apply toRat_inj hsh.1 bigMax_ext.1
        · unfold F64.isZero; rw [Bool.and_eq_false_iff, beq_eq_false_iff_ne]; left; rw [hsh.2.2.1, hrv2_be]; decide
        · rw [hsh.2.2.2.2, hrv2_val, hbm53_val, Rat.mul_assoc, ← pw_add,
            show (918 : Int) + 53 = 971 by decide, bigMax_ext.2.2.2.2.1]
      -- Also `rv1 + adj ≤ pw 971 - pw (-1) * pw 918` (otherwise `rv2 = pw 971`, contradicting `rv2.toRat = pw 971 - pw 918`)!
      have hsum_hi : rv1.toRat + adj.toRat ≤ pw 971 - pw (-1) * pw 918 := by
        have hrep971 : Rep binary64 (pw 971) := ⟨1, 971, by decide, by decide, Or.inl (by rw [show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul])⟩
        have hnear := ofRat_nearest_rep (rv1.toRat + adj.toRat) (by rw [← hrv2_eq]; exact hrv2_f) hrep971
        rw [← hrv2_eq, hrv2_val] at hnear
        have hhalf : pw (-1) * pw 918 + pw (-1) * pw 918 = pw 918 := by
          rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
        exact rl_sum_hi hhalf (pw_pos 918) hnear
      -- Show `strtodFinishUp 0 nd bcnd true (mkWords Big0 Big1) (word0 rv &&& Exp_mask) aadj = .cont (mkWords Big0 Big1) bcnd`!
      have hfin_cont : strtodFinishUp 0 nd bcnd true (mkWords Big0 Big1) (word0 rv &&& Exp_mask) aadj =
          Step.cont (mkWords Big0 Big1) bcnd := by
        unfold strtodFinishUp
        by_cases hgate : (bcnd == nd && (0 : Nat) == 0 && (word0 rv &&& Exp_mask) == (word0 (mkWords Big0 Big1) &&& Exp_mask)) = true
        · rw [ite_eq_left hgate]
          let m : Nat := (2 ^ 53 - 1) - rv.mant
          have hrv1_m : rv1.toRat = (pw 971 - pw 918) - (m : Rat) * pw 918 := by
            dsimp only [rv1, m]; rw [hrv1.2.2.2.2, toRat_of_finite hf, hs, ite_eq_right (by decide), hbm53_val]
            have hl : rv.lsbExp = 971 := by unfold F64.lsbExp; rw [hbe]; decide
            rw [hl, Rat.mul_assoc, ← pw_add, show (971 : Int) + -53 = 918 by decide,
              rat_natCast_sub (a := 2 ^ 53 - 1) (b := rv.mant) (by omega)]
            exact rl_rv1_m
          have ha_m_lo : (m : Rat) + pw (-1) - pw (-43) ≤ aadj.toRat := by
            rw [hrv1_m, hadj_ex.2.2] at hsum_lo
            have h4 : pw (-1) * pw 918 + pw (-1) * pw 918 = pw 918 := by
              rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
            have h1 : ((m : Rat) + pw (-1) - pw (-43)) * pw 918 ≤ aadj.toRat * pw 918 :=
              rl_ha_m_lo hsum_lo h4
            have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (-918)))
            rwa [Rat.mul_assoc, ← pw_add, show (918 : Int) + -918 = 0 by decide, pw_zero, Rat.mul_one,
              Rat.mul_assoc, ← pw_add, show (918 : Int) + -918 = 0 by decide, pw_zero, Rat.mul_one] at h2
          have ha_m_hi : aadj.toRat ≤ (m : Rat) + pw (-1) := by
            rw [hrv1_m, hadj_ex.2.2] at hsum_hi
            have h4 : pw (-1) * pw 918 + pw (-1) * pw 918 = pw 918 := by
              rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
            have h1 : aadj.toRat * pw 918 ≤ ((m : Rat) + pw (-1)) * pw 918 :=
              rl_ha_m_hi hsum_hi h4
            have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (-918)))
            rwa [Rat.mul_assoc, ← pw_add, show (918 : Int) + -918 = 0 by decide, pw_zero, Rat.mul_one,
              Rat.mul_assoc, ← pw_add, show (918 : Int) + -918 = 0 by decide, pw_zero, Rat.mul_one] at h2
          have hsub := sub_floor_exact ha_f ha_s (Rat.le_trans (by decide +kernel) (Rat.le_of_lt ha_lo)) (rat_lt_trans ha_hi (by decide +kernel))
          dsimp only at hsub
          obtain ⟨_, _, hL_le, hL_hi, haf', _, ha_sub_eq⟩ := hsub
          have hL_eq : aadj.truncInt = (m : Int) := by
            have h43_lt : pw (-43) < pw (-1) := pw_lt (by decide)
            have hhalf_lt1 : pw (-1) < 1 := by decide +kernel
            have h1 : (m : Int) ≤ aadj.truncInt := by
              apply Classical.byContradiction; intro hlt
              have h2 : (aadj.truncInt : Rat) + 1 ≤ (m : Rat) := by exact_mod_cast (by omega : aadj.truncInt + 1 ≤ (m : Int))
              exact rl_L_ge h2 ha_m_lo hL_hi h43_lt
            have h2 : aadj.truncInt ≤ (m : Int) := by
              apply Classical.byContradiction; intro hgt
              have h3 : (m : Rat) + 1 ≤ (aadj.truncInt : Rat) := by exact_mod_cast (by omega : (m : Int) + 1 ≤ aadj.truncInt)
              exact rl_L_le h3 ha_m_hi hL_le hhalf_lt1
            omega
          have hc := const_4999999_bounds
          dsimp only at hc
          have ha_val_lo : pw (-1) - pw (-43) ≤ (F64.sub aadj (F64.ofInt aadj.truncInt)).toRat := by
            rw [ha_sub_eq, hL_eq, Rat.intCast_natCast]; exact rl_sub_ge_sub ha_m_lo
          have ha_val_hi : (F64.sub aadj (F64.ofInt aadj.truncInt)).toRat ≤ pw (-1) := by
            rw [ha_sub_eq, hL_eq, Rat.intCast_natCast]; exact rl_sub_le ha_m_hi
          have hlt_f : F64.lt (F64.sub aadj (F64.ofInt aadj.truncInt)) (F64.ofRat (mkRat 4999999 10000000)) = false := by
            rw [lt_of_finite haf' hc.1, decide_eq_false_iff_not]
            have h1 : pw (-1) - pw (-24) < pw (-1) - pw (-43) := rl_sub_lt_sub (pw_lt (by decide : (-43 : Int) < -24))
            exact Rat.not_lt.2 (Rat.le_trans hc.2.2.2.1 (Rat.le_of_lt (rat_lt_of_lt_of_le h1 ha_val_lo)))
          have hgt_f : F64.gt (F64.sub aadj (F64.ofInt aadj.truncInt)) (F64.ofRat (mkRat 5000001 10000000)) = false := by
            rw [gt_of_finite haf' hc.2.1, decide_eq_false_iff_not]
            have h1 : pw (-1) < pw (-1) + pw (-24) := rl_lt_add_pos (pw_pos (-24))
            exact Rat.not_lt.2 (Rat.le_trans ha_val_hi (Rat.le_of_lt (rat_lt_of_lt_of_le h1 hc.2.2.2.2.1)))
          have hcond_f : ((true && F64.lt (F64.sub aadj (F64.ofInt aadj.truncInt)) (F64.ofRat (mkRat 4999999 10000000))) ||
              F64.gt (F64.sub aadj (F64.ofInt aadj.truncInt)) (F64.ofRat (mkRat 5000001 10000000))) = false := by
            rw [hlt_f, hgt_f]; rfl
          have hif : ∀ (c : Bool) (t e : Step), c = false → (if c = true then t else e) = e := fun _ _ _ h => by rw [h]; rfl
          exact hif _ _ _ hcond_f
        · exact ite_eq_right hgate
      exact (congrArg (fun x => strtodFinishUp 0 nd bcnd true x (word0 rv &&& Exp_mask) aadj) hrv'_eq_bm).trans hfin_cont

end PyLean.Binary64

