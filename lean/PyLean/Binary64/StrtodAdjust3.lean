import PyLean.Binary64.StrtodAdjust2

namespace PyLean.Binary64

open PyLean.Binary64 F64

/-! ## `LoopRank`, helper lemmas, `ofRat_near_err`, and `adjust_sub106_spec` -/

/-- Three-level convergence rank for the non-overflow `strtod` adjustment loop.
    Guarantees termination in `≤ 4` steps (well within `fuel = 64`). -/
def LoopRank (rv : F64) (V_t : Rat) (scale : Nat) (r : Nat) : Prop :=
  ScaledValid rv scale ∧ SubGuard rv V_t scale ∧ (1 ≤ r → rv ≠ d0) ∧
  (if r = 0 then
     Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ pw (-1) * (sulp rv scale).toRat
   else if r = 1 then
     Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ mkRat 9 10 * (sulp rv scale).toRat ∧
     ((scale = 106 ∧ rv.bexp ≤ 106) ∨ rv.toRat < V_t * pw (scale : Int) ∨ rv.frac ≠ 0)
   else if r = 2 then
     Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ mkRat 11 10 * (sulp rv scale).toRat
   else
     Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ 65 * (sulp rv scale).toRat)

private theorem r3_err_le {e u : Rat} (hu : 0 ≤ u) (h : e ≤ mkRat 9 10 * u ∨ e ≤ mkRat 11 10 * u ∨ e ≤ 65 * u) :
    e ≤ 65 * u := by
  have h1 : mkRat 9 10 ≤ (65 : Rat) := by decide +kernel
  have h2 : mkRat 11 10 ≤ (65 : Rat) := by decide +kernel
  rcases h with h | h | h
  · exact Rat.le_trans h (Rat.mul_le_mul_of_nonneg_right h1 hu)
  · exact Rat.le_trans h (Rat.mul_le_mul_of_nonneg_right h2 hu)
  · exact h

theorem loopRank_err_le65 {rv : F64} {V_t : Rat} {scale r : Nat}
    (hr : LoopRank rv V_t scale r) :
    Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ 65 * (sulp rv scale).toRat := by
  have hsu := sulp_toRat_of_scaled hr.1
  have hu : 0 ≤ (sulp rv scale).toRat := toRat_nonneg_of_sign_false hsu.1 hsu.2.1
  have h := hr.2.2.2
  by_cases h0 : r = 0
  · rw [ite_eq_left h0] at h
    exact Rat.le_trans h (Rat.mul_le_mul_of_nonneg_right (by decide +kernel) hu)
  · rw [ite_eq_right h0] at h
    by_cases h1 : r = 1
    · rw [ite_eq_left h1] at h; exact r3_err_le hu (Or.inl h.1)
    · rw [ite_eq_right h1] at h
      by_cases h2 : r = 2
      · rw [ite_eq_left h2] at h; exact r3_err_le hu (Or.inr (Or.inl h))
      · rw [ite_eq_right h2] at h; exact h

theorem loopRank_ge1_of_gt {rv : F64} {V_t : Rat} {scale r : Nat}
    (hr : LoopRank rv V_t scale r)
    (hgt : pw (-1) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int))) :
    1 ≤ r := by
  by_cases h0 : r = 0
  · exfalso; have h := hr.2.2.2; rw [ite_eq_left h0] at h; exact Rat.not_le.2 hgt h
  · omega

/-! ## Isolated linear `Rat` helpers (keeps `grind` away from `pw (-968)`/`pw 106`) -/

private theorem rl3_abs_eq_pos {a b : Rat} (h : a < b) : Rat.abs (a - b) = b - a := by
  rw [abs_of_nonpos (by grind)]; grind
private theorem rl3_abs_eq_neg {a b : Rat} (h : b ≤ a) : Rat.abs (a - b) = a - b := by
  rw [abs_of_nonneg (by grind)]
private theorem rl3_sub_le_of_sub_le {a b c : Rat} (h : a - c ≤ b) : a - b ≤ c := by grind
private theorem rl3_pred_pow2 {a u h : Rat} (h5 : h * u + h * u = u) : a * u - h * u = (2 * a - 1) * (h * u) := by grind
private theorem rl3_sub_lt_of_lt_add {x a b : Rat} (h : x < a + b) : x - a < b := by grind
private theorem rl3_le_add_of_nonneg {a b c : Rat} (h1 : a ≤ b) (h2 : 0 ≤ c) : a ≤ b + c := by grind
private theorem rl3_mul4_65 {x : Rat} : 4 * x * 65 = 260 * x := by grind
private theorem rl3_mul4_2 {x : Rat} : 4 * x * 2 = 8 * x := by grind
private theorem rl3_neg_nonpos {x : Rat} (h : 0 ≤ x) : -x ≤ 0 := by grind
private theorem rl3_sub_lt_self {a b : Rat} (h : 0 < b) : a - b < a := by grind
private theorem rl3_lt_add1 {a b c d : Rat} (h1 : a ≤ b + c) (h2 : b < d) (h3 : c < 1) : a < d + 1 := by grind
private theorem rl3_add_neg {a b : Rat} : a + -b = a - b := by grind
private theorem rl3_one_sub_lt_half {e h : Rat} (h1 : h < e) (h2 : h + h = 1) : 1 - e < h := by grind
private theorem rl3_sub_lt_of_le_add {k e c h : Rat} (h1 : k ≤ e + c) (h2 : c < h) : k - e < h := by grind
private theorem rl3_v_eq_k_sub_e {k u v e : Rat} (h : k * u - v = e * u) : v - 0 = (k - e) * u := by grind
private theorem rl3_z_lt_2 {z e c : Rat} (h1 : z ≤ e + c) (h2 : e ≤ mkRat 11 10) (h3 : c < mkRat 1 10) : z < 2 := by
  have hm1 : mkRat 11 10 + mkRat 1 10 < 2 := by decide +kernel
  grind
private theorem rl3_e_sub1_le_half {e : Rat} (h : e ≤ mkRat 11 10) : e - 1 ≤ mkRat 1 2 := by
  have hm : mkRat 11 10 - 1 ≤ mkRat 1 2 := by decide +kernel
  grind
private theorem rl3_one_sub_e_le_half {e : Rat} (h : mkRat 1 2 < e) : 1 - e ≤ mkRat 1 2 := by
  have hm : mkRat 1 2 + mkRat 1 2 = 1 := by decide +kernel
  grind
private theorem rl3_e_sub1_le_11 {e c : Rat} (h1 : e ≤ 1 + c) (h2 : c ≤ mkRat 1 10) : e - 1 ≤ mkRat 11 10 := by
  have hm : mkRat 1 10 ≤ mkRat 11 10 := by decide +kernel
  grind
private theorem rl3_one_sub_e_le_11 {e : Rat} (h : mkRat 1 2 < e) : 1 - e ≤ mkRat 11 10 := by
  have hm : (1 : Rat) - mkRat 1 2 ≤ mkRat 11 10 := by decide +kernel
  grind
private theorem rl3_e_sub_z_le_11 {e z c : Rat} (h1 : e - 1 - c < z) (h2 : c ≤ mkRat 1 10) : e - z ≤ mkRat 11 10 := by
  have hm : 1 + mkRat 1 10 = mkRat 11 10 := by decide +kernel
  grind
private theorem rl3_z_sub_e_le_11 {e z c : Rat} (h1 : z ≤ e + c) (h2 : c ≤ mkRat 1 10) : z - e ≤ mkRat 11 10 := by
  have hm : mkRat 1 10 ≤ mkRat 11 10 := by decide +kernel
  grind
private theorem rl3_sub_lt_sub {v a b : Rat} (h : v < a) : v - b < a - b := by grind
private theorem rl3_sub_lt_sub2 {v a b c : Rat} (h : v < a - c) : v - b < a - b - c := by grind
private theorem rl3_half_contra {e h : Rat} (h1 : h < e) (h2 : e < 1 - h) (h3 : h + h = 1) : False := by grind
private theorem rl3_z_lt_d {z e c d h : Rat} (h1 : z ≤ e + c) (h2 : e < d - h) (h3 : c < h) : z < d := by grind
private theorem rl3_one_le_prod {d c : Rat} (h1 : d * 2 ≤ c) (h2 : d * c ≤ d) : 1 ≤ (1 - d) * (1 + c) := by grind
private theorem rl3_one_sub_pos {d : Rat} (h : d < 1) : 0 < 1 - d := by grind
private theorem rl3_e_le_of_mul {a e b : Rat} (ha : 0 < a) (h1 : a * (2 * e) ≤ 2) (h2 : 1 ≤ a * b) : e ≤ b := by
  have h3 : a * e ≤ 1 := by
    have hmul : 2 * (a * e) = a * (2 * e) := by grind
    have hle2 : 2 * (a * e) ≤ 2 := by rw [hmul]; exact h1
    grind
  have h4 : a * e ≤ a * b := Rat.le_trans h3 h2
  have h5 := Rat.mul_le_mul_of_nonneg_left h4 (Rat.le_of_lt (rat_inv_pos ha))
  rwa [← Rat.mul_assoc, ← Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt ha), Rat.one_mul, Rat.one_mul] at h5
private theorem rl3_mul2_half {a e h : Rat} (hh : 2 * h = 1) : a * (2 * e) * h = a * e := by grind
private theorem rl3_le66 {e c : Rat} (h1 : e ≤ 65) (h2 : c ≤ 1) : e + c ≤ 66 := by grind
private theorem rl3_floor_lo {e c a l : Rat} (h1 : e - c ≤ a) (h2 : a < l + 1) : e - 1 - c < l := by grind
private theorem rl3_err_band {a e d x : Rat} (hlo : (1 - d) * e ≤ a) (hhi : a ≤ (1 + d) * e) (hd : d * e ≤ x) :
    e - x ≤ a ∧ a ≤ e + x := by grind
private theorem rl3_abs_diff_unit {k z v u e r : Rat}
    (he : k * u - v = e * u) (h1 : e - z ≤ r) (h2 : z - e ≤ r) (hu : 0 ≤ u) :
    Rat.abs ((k - z) * u - v) ≤ r * u := by
  have h3 : (k - z) * u - v = (e - z) * u := by grind
  rw [h3]; unfold Rat.abs; split
  · exact Rat.mul_le_mul_of_nonneg_right h1 hu
  · have : -((e - z) * u) = (z - e) * u := by grind
    rw [this]; exact Rat.mul_le_mul_of_nonneg_right h2 hu
private theorem rl3_abs_diff_add {k z v u e r : Rat}
    (he : v - k * u = e * u) (h1 : e - z ≤ r) (h2 : z - e ≤ r) (hu : 0 ≤ u) :
    Rat.abs ((k + z) * u - v) ≤ r * u := by
  have h3 : (k + z) * u - v = (z - e) * u := by grind
  rw [h3]; unfold Rat.abs; split
  · exact Rat.mul_le_mul_of_nonneg_right h2 hu
  · have : -((z - e) * u) = (e - z) * u := by grind
    rw [this]; exact Rat.mul_le_mul_of_nonneg_right h1 hu

theorem sulp106_eq_pw968 {rv : F64} (hv : ScaledValid rv 106) (hbe : rv.bexp ≤ 106) :
    (sulp rv 106).toRat = pw (-968) := by
  have h := (sulp_toRat_of_scaled hv).2.2
  rw [show ((106 : Nat) : Int) = 106 from rfl, ite_eq_right (by decide)] at h
  have h1 : (sulp rv 106).toRat * pw (-106) = pw (-1074) := by
    by_cases h0 : rv = d0
    · rwa [ite_eq_left h0] at h
    · have hbe' : rv.bexp < 2 * P + 1 := by unfold P; omega
      have hbe2 : rv.bexp ≤ 2 * P := by unfold P; omega
      rw [ite_eq_right h0] at h
      split at h
      · exact h
      · omega
  have h2 := congrArg (fun q => q * pw 106) h1
  rw [Rat.mul_assoc, ← pw_add, ← pw_add, show (-106 : Int) + 106 = 0 by decide,
    pw_zero, Rat.mul_one, show (-1074 : Int) + 106 = -968 by decide] at h2
  exact h2

theorem sub106_or_ge_pw916 {rv : F64} {V_t : Rat}
    (hv : ScaledValid rv 106) (hsg : SubGuard rv V_t 106) (hb : 107 ≤ rv.bexp)
    (hgt : pw (-1) * (sulp rv 106).toRat < Rat.abs (rv.toRat - V_t * pw 106)) :
    pw (-916) ≤ V_t * pw 106 := by
  apply Classical.byContradiction; intro hlt
  have hVt_lt : V_t * pw 106 < pw (-916) := Rat.not_le.1 hlt
  have hsg' := hsg rfl
  have hrv_le : rv.toRat ≤ pw (-916) := hsg'.1 hVt_lt
  have hrv_ge : pw (-916) ≤ rv.toRat := by
    have h := toRat_ge_of_bexp_ge hv.1 hv.2.1 (by omega) hb
    rwa [show ((107 : Nat) : Int) - 1023 = -916 by decide] at h
  have hrv_eq : rv.toRat = pw (-916) := Rat.le_antisymm hrv_le hrv_ge
  have hVt_ge : pw (-916) - pw (-969) ≤ V_t * pw 106 := by
    apply Classical.byContradiction; intro hlt2
    have := hsg'.2 (Rat.not_le.1 hlt2); omega
  have hbe_eq : rv.bexp = 107 := by
    apply Classical.byContradiction; intro hne
    have hge := toRat_ge_of_bexp_ge hv.1 hv.2.1 (by omega) (show 108 ≤ rv.bexp by omega)
    rw [show ((108 : Nat) : Int) - 1023 = -915 by decide, hrv_eq] at hge
    exact Rat.not_lt.2 hge (pw_lt (by decide))
  have hsu : (sulp rv 106).toRat = pw (-968) := by
    rw [sulp_toRat_of_normal hv.1 hv.2.1 (by omega) (Or.inr ⟨rfl, hb⟩)]
    unfold F64.lsbExp; rw [hbe_eq]; exact congrArg pw (by decide)
  rw [hrv_eq, hsu, rl3_abs_eq_neg (Rat.le_of_lt hVt_lt)] at hgt
  have hle : pw (-916) - V_t * pw 106 ≤ pw (-1) * pw (-968) := by
    rw [← pw_add, show (-1 : Int) + -968 = -969 by decide]
    exact rl3_sub_le_of_sub_le hVt_ge
  exact Rat.not_le.2 hgt hle

/-! ## `strtodFinishUp` and `adjustBody` structural helpers -/

theorem strtodFinishUp_cases (scale nd bcnd : Nat) (dsign : Bool) (rv' : F64) (y : Nat) (aadj : F64) :
    strtodFinishUp scale nd bcnd dsign rv' y aadj = .brk rv' bcnd ∨
    strtodFinishUp scale nd bcnd dsign rv' y aadj = .cont rv' bcnd := by
  unfold strtodFinishUp
  split <;> (dsimp only; split <;> first | (split <;> first | exact Or.inl rfl | exact Or.inr rfl) | exact Or.inr rfl)

theorem strtodFinishUp_scale106 (nd bcnd : Nat) (dsign : Bool) (rv' : F64) (y : Nat) (aadj : F64) :
    strtodFinishUp 106 nd bcnd dsign rv' y aadj = .cont rv' bcnd := by
  unfold strtodFinishUp
  have hf : (bcnd == nd && (106 : Nat) == 0 && y == (word0 rv' &&& Exp_mask)) = false := by
    rw [show ((106 : Nat) == 0) = false by decide, Bool.and_false, Bool.false_and]
  split <;> (dsimp only; exact ite_eq_right (by rw [hf]; decide))

theorem adjustBody_normal_ne2046 {rv : F64} {scale nd bcnd : Nat} {dsign : Bool} {aadj aadj1 : F64}
    (hs : rv.sign = false) (hbe_ne : rv.bexp ≠ 2046)
    (hnorm : scale = 0 ∨ 107 ≤ rv.bexp) :
    adjustBody rv scale nd bcnd dsign aadj aadj1 =
      strtodFinishUp scale nd bcnd dsign (F64.add rv (F64.mul aadj1 (ulpD rv)))
        (word0 rv &&& Exp_mask) aadj := by
  have hy_ne : (word0 rv &&& Exp_mask) ≠ Exp_msk1 * (1024 + Bias - 1) := by
    rw [word0_exp_mask_eq hs, show Exp_msk1 = 2 ^ 20 by decide, show Bias = 1023 by rfl]; omega
  rw [adjustBody_ne2046 rv scale nd bcnd dsign aadj aadj1 hy_ne]
  have hcond : (scale != 0 && decide ((word0 rv &&& Exp_mask) ≤ 2 * P * Exp_msk1)) = false := by
    rcases hnorm with rfl | hb107
    · rw [show ((0 : Nat) != 0) = false by decide, Bool.false_and]
    · rw [Bool.and_eq_false_iff]; right; rw [decide_eq_false_iff_not]
      rw [word0_exp_mask_eq hs, show Exp_msk1 = 2 ^ 20 by decide, show P = 53 by rfl]; omega
  have hstep : ∀ (c : Bool) (t : F64 × F64), c = false →
      (let p := if c = true then t else (aadj, aadj1);
       strtodFinishUp scale nd bcnd dsign (F64.add rv (F64.mul p.2 (ulpD rv))) (word0 rv &&& Exp_mask) p.1) =
      strtodFinishUp scale nd bcnd dsign (F64.add rv (F64.mul aadj1 (ulpD rv))) (word0 rv &&& Exp_mask) aadj :=
    fun _ _ h => by rw [h]; rfl
  exact hstep _ _ hcond

theorem adjustBody_sub106 {rv : F64} {nd bcnd : Nat} {dsign : Bool} {aadj aadj1 : F64}
    (hs : rv.sign = false) (hbe_le : rv.bexp ≤ 106)
    (haf : aadj.isFinite = true) (ha_le : aadj.toRat ≤ (0x7fffffff : Rat)) :
    let z0 := (aadj.truncInt).toNat
    let z := if z0 ≤ 0 then 1 else z0
    let a := F64.ofInt z
    let a12 := if dsign then a else a.neg
    let a3 := setWord0 a12 (word0 a12 + (2 * P + 1) * Exp_msk1 + 2 ^ 32 - (word0 rv &&& Exp_mask))
    adjustBody rv 106 nd bcnd dsign aadj aadj1 =
      .cont (F64.add rv (F64.mul a3 (ulpD rv))) bcnd := by
  intro z0 z a a12 a3
  have hy_ne : (word0 rv &&& Exp_mask) ≠ Exp_msk1 * (1024 + Bias - 1) := by
    rw [word0_exp_mask_eq hs, show Exp_msk1 = 2 ^ 20 by decide, show Bias = 1023 by rfl]; omega
  rw [adjustBody_ne2046 rv 106 nd bcnd dsign aadj aadj1 hy_ne]
  have hcond1 : ((106 : Nat) != 0 && decide ((word0 rv &&& Exp_mask) ≤ 2 * P * Exp_msk1)) = true := by
    rw [show ((106 : Nat) != 0) = true by decide, Bool.true_and, decide_eq_true_eq,
      word0_exp_mask_eq hs, show Exp_msk1 = 2 ^ 20 by decide, show P = 53 by rfl]; omega
  have h7f := ofInt_small (n := (0x7fffffff : Int)) (by decide)
  have hcond2 : F64.le aadj (F64.ofInt 0x7fffffff) = true := by
    rw [le_of_finite haf h7f.1, h7f.2, decide_eq_true_eq]
    exact ha_le
  have hstep : ∀ (c1 c2 : Bool), c1 = true → c2 = true →
      (let p : F64 × F64 := if c1 = true then
        let q : F64 × F64 := if c2 = true then (a, a12) else (aadj, aadj1)
        (q.1, setWord0 q.2 (word0 q.2 + (2 * P + 1) * Exp_msk1 + 2 ^ 32 - (word0 rv &&& Exp_mask)))
       else (aadj, aadj1);
       strtodFinishUp 106 nd bcnd dsign (F64.add rv (F64.mul p.2 (ulpD rv))) (word0 rv &&& Exp_mask) p.1) =
      strtodFinishUp 106 nd bcnd dsign (F64.add rv (F64.mul a3 (ulpD rv))) (word0 rv &&& Exp_mask) a :=
    fun _ _ h1 h2 => by rw [h1, h2]; rfl
  exact (hstep _ _ hcond1 hcond2).trans (strtodFinishUp_scale106 nd bcnd dsign _ _ _)

/-! ## `setWord0_add_exp_anySign`: exponent shift preserving either sign -/

theorem setWord0_add_exp_anySign {x : F64} {d : Nat}
    (hf : x.isFinite = true) (hb1 : 1 ≤ x.bexp) (hhi : x.bexp + d ≤ 2046) :
    let y := setWord0 x (word0 x + d * Exp_msk1)
    y.isFinite = true ∧ y.sign = x.sign ∧ y.bexp = x.bexp + d ∧
      y.frac = x.frac ∧ y.toRat = x.toRat * pw (d : Int) := by
  intro y
  obtain ⟨hw0, hw1, hfh⟩ := word_parts x
  have hbe_lt := bexp_lt_2047 hf
  have hEx : Exp_msk1 = 2 ^ 20 := rfl
  have hw1lt : word1 x < 2 ^ 32 := by rw [hw1]; exact Nat.mod_lt _ (by decide)
  have hfr_lt := frac_lt x
  have hw0_lt : word0 x + d * 2 ^ 20 < 2 ^ 32 := by
    cases hxs : x.sign <;> rw [hxs] at hw0
    · rw [ite_eq_right (by decide)] at hw0; omega
    · rw [ite_eq_left rfl] at hw0; omega
  have hbits : y.bits = (word0 x + d * 2 ^ 20) * 2 ^ 32 + word1 x := by
    dsimp only [y, setWord0, mkWords]
    rw [hEx, Nat.mod_eq_of_lt hw0_lt]
    exact bits_ofBits_of_lt (by omega)
  have hxbits : x.bits = word0 x * 2 ^ 32 + word1 x := by unfold word0 word1; omega
  have hy_bits : y.bits = (if x.sign then 2 ^ 63 else 0) + (x.bexp + d) * 2 ^ 52 + x.frac := by
    rw [hbits, hw1]
    have h2 : x.frac = x.frac % 2 ^ 32 + 2 ^ 32 * (x.frac / 2 ^ 32) := by omega
    cases hxs : x.sign <;> rw [hxs] at hw0
    · rw [ite_eq_right (by decide)] at hw0; rw [ite_eq_right (by decide)]; omega
    · rw [ite_eq_left rfl] at hw0; rw [ite_eq_left rfl]; omega
  have hys : y.sign = x.sign := by
    show decide (2 ^ 63 ≤ y.bits) = x.sign
    cases hxs : x.sign <;> rw [hy_bits, hxs]
    · rw [ite_eq_right (by decide), decide_eq_false_iff_not]; omega
    · rw [ite_eq_left rfl, decide_eq_true_eq]; omega
  have hyb : y.bexp = x.bexp + d := by
    show (y.bits / 2 ^ 52) % 2048 = _
    cases hxs : x.sign <;> rw [hy_bits, hxs]
    · rw [ite_eq_right (by decide)]; omega
    · rw [ite_eq_left rfl]; omega
  have hyf : y.frac = x.frac := by
    show y.bits % 2 ^ 52 = _
    cases hxs : x.sign <;> rw [hy_bits, hxs]
    · rw [ite_eq_right (by decide)]; omega
    · rw [ite_eq_left rfl]; omega
  have hyfin : y.isFinite = true := by rw [isFinite_eq, hyb]; omega
  have hyt : y.toRat = x.toRat * pw (d : Int) := by
    rw [toRat_of_finite hyfin, toRat_of_finite hf, hys]
    have hym : y.mant = x.mant := by
      unfold F64.mant; rw [hyb, hyf, ite_eq_right (by omega), ite_eq_right (by omega)]
    have hyl : y.lsbExp = x.lsbExp + (d : Int) := by
      unfold F64.lsbExp; rw [hyb]; omega
    rw [hym, hyl, pw_add]
    cases x.sign
    · simp only [Bool.false_eq_true, ↓reduceIte, Rat.mul_assoc]
    · simp only [↓reduceIte, Rat.neg_mul, Rat.mul_assoc]
  exact ⟨hyfin, hys, hyb, hyf, hyt⟩

/-! ## `ofRat_near_err`: universal rounding bound + exact power-of-2 quarter-ULP bound -/

private theorem rl_abs_le_half {x r u h : Rat} (h5 : h * u + h * u = u) (hu : 0 < u)
    (_h1 : r ≤ x) (hnear : Rat.abs (x - r) ≤ Rat.abs (x - (r + u))) : x - r ≤ h * u := by
  unfold Rat.abs at hnear; split at hnear <;> split at hnear <;> grind

private theorem rl_abs_le_half_dn {x r u h : Rat} (h5 : h * u + h * u = u) (hu : 0 < u)
    (_h1 : x ≤ r) (hnear : Rat.abs (x - r) ≤ Rat.abs (x - (r - u))) : r - x ≤ h * u := by
  unfold Rat.abs at hnear; split at hnear <;> split at hnear <;> grind

private theorem rl_abs_of_le_sub {x r u : Rat} (h1 : r ≤ x) (h2 : x - r ≤ u) : Rat.abs (r - x) ≤ u := by
  unfold Rat.abs; split <;> grind

private theorem rl_abs_of_ge_sub {x r u : Rat} (h1 : x ≤ r) (h2 : r - x ≤ u) : Rat.abs (r - x) ≤ u := by
  unfold Rat.abs; split <;> grind

theorem ofRat_near_err {x : Rat} {rv' : F64}
    (heq : rv' = ofRat x) (hf : rv'.isFinite = true) (hs : rv'.sign = false)
    (hb2 : 2 ≤ rv'.bexp) (hx_ov : x < overflowLimit) :
    Rat.abs (rv'.toRat - x) ≤ pw (-1) * pw rv'.lsbExp ∧
    (rv'.frac = 0 → x ≤ rv'.toRat → rv'.toRat - x ≤ pw (-2) * pw rv'.lsbExp) := by
  have hbe_lt := bexp_lt_2047 hf
  have hlsb_lo : -1073 ≤ rv'.lsbExp := by unfold F64.lsbExp; omega
  have hlsb_hi : rv'.lsbExp ≤ 971 := by unfold F64.lsbExp; omega
  have hpos_u := pw_pos rv'.lsbExp
  have hhalf_u : pw (-1) * pw rv'.lsbExp + pw (-1) * pw rv'.lsbExp = pw rv'.lsbExp := by
    rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
  have hrv_val : rv'.toRat = (rv'.mant : Rat) * pw rv'.lsbExp := by
    rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
  have hpred_pow2 : rv'.frac = 0 → x ≤ rv'.toRat → rv'.toRat - x ≤ pw (-2) * pw rv'.lsbExp := by
    intro hfr hle
    have hm52 : rv'.mant = 2 ^ 52 := by
      unfold F64.mant; rw [ite_eq_right (by omega), hfr, Nat.add_zero]
    have hpred_val : rv'.toRat - pw (-1) * pw rv'.lsbExp = ((2 ^ 53 - 1 : Nat) : Rat) * pw (rv'.lsbExp - 1) := by
      rw [hrv_val, hm52]
      have h1 : ((2 ^ 53 - 1 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) - 1 := by decide +kernel
      have h2 : pw (rv'.lsbExp - 1) = pw (-1) * pw rv'.lsbExp := by
        rw [← pw_add]; exact congrArg pw (by omega)
      rw [h1, h2]
      exact rl3_pred_pow2 hhalf_u
    have hrep : Rep binary64 (rv'.toRat - pw (-1) * pw rv'.lsbExp) :=
      ⟨2 ^ 53 - 1, rv'.lsbExp - 1, by decide, by show (-1074 : Int) ≤ rv'.lsbExp - 1; omega, Or.inl hpred_val⟩
    have hnear := ofRat_nearest_rep x (by rw [← heq]; exact hf) hrep
    rw [← heq] at hnear
    have hq_u : pw (-1) * (pw (-1) * pw rv'.lsbExp) + pw (-1) * (pw (-1) * pw rv'.lsbExp) = pw (-1) * pw rv'.lsbExp := by
      rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
    have hres := rl_abs_le_half_dn hq_u (Rat.mul_pos (pw_pos (-1)) hpos_u) hle hnear
    rwa [← Rat.mul_assoc, ← pw_add, show (-1 : Int) + -1 = -2 by decide] at hres
  constructor
  · by_cases hle : rv'.toRat ≤ x
    · by_cases hbm : rv'.bexp = 2046 ∧ rv'.mant = 2 ^ 53 - 1
      · have hlsb971 : rv'.lsbExp = 971 := by unfold F64.lsbExp; rw [hbm.1]; decide
        have hbm_eq : rv'.toRat = (mkWords Big0 Big1).toRat := by
          rw [hrv_val, hbm.2, hlsb971, bigMax_ext.2.2.2.2.1]
        have hlt : x - rv'.toRat < pw (-1) * pw rv'.lsbExp := by
          rw [hbm_eq, hlsb971]
          rw [overflowLimit_eq_bigMax_add] at hx_ov
          exact rl3_sub_lt_of_lt_add hx_ov
        exact rl_abs_of_le_sub hle (Rat.le_of_lt hlt)
      · have hrep_up : Rep binary64 (rv'.toRat + pw rv'.lsbExp) := by
          by_cases htop : rv'.mant = 2 ^ 53 - 1
          · have hlt2046 : rv'.bexp < 2046 := by omega
            refine ⟨2 ^ 52, rv'.lsbExp + 1, by decide, by show (-1074 : Int) ≤ rv'.lsbExp + 1; omega, Or.inl ?_⟩
            rw [hrv_val, htop]
            have h1 : ((2 ^ 53 - 1 : Nat) : Rat) * pw rv'.lsbExp + pw rv'.lsbExp =
                (((2 ^ 53 - 1 : Nat) : Rat) + 1) * pw rv'.lsbExp := by
              rw [Rat.add_mul, Rat.one_mul]
            rw [h1]
            have h2 : ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 52 : Nat) : Rat) * 2 := by decide +kernel
            rw [h2, Rat.mul_assoc, ← pw_one, ← pw_add]; exact congrArg (fun z => _ * pw z) (by omega)
          · have hmlt : rv'.mant + 1 < 2 ^ 53 := by have := mant_lt rv'; omega
            refine ⟨rv'.mant + 1, rv'.lsbExp, hmlt, by show (-1074 : Int) ≤ rv'.lsbExp; omega, Or.inl ?_⟩
            rw [hrv_val, Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul]
        have hnear := ofRat_nearest_rep x (by rw [← heq]; exact hf) hrep_up
        rw [← heq] at hnear
        exact rl_abs_of_le_sub hle (rl_abs_le_half hhalf_u hpos_u hle hnear)
    · have hlt : x < rv'.toRat := Rat.not_le.1 hle
      by_cases hfr : rv'.frac = 0
      · have h1 := hpred_pow2 hfr (Rat.le_of_lt hlt)
        have h2 : pw (-2) * pw rv'.lsbExp ≤ pw (-1) * pw rv'.lsbExp :=
          Rat.mul_le_mul_of_nonneg_right (pw_le (by decide)) (Rat.le_of_lt hpos_u)
        exact rl_abs_of_ge_sub (Rat.le_of_lt hlt) (Rat.le_trans h1 h2)
      · have hge1 : 1 ≤ rv'.mant := by
          unfold F64.mant; rw [ite_eq_right (by omega)]; omega
        have hrep_dn : Rep binary64 (rv'.toRat - pw rv'.lsbExp) := by
          refine ⟨rv'.mant - 1, rv'.lsbExp, Nat.lt_of_le_of_lt (Nat.sub_le _ _) (mant_lt rv'),
            by show (-1074 : Int) ≤ rv'.lsbExp; omega, Or.inl ?_⟩
          rw [hrv_val, rat_natCast_sub hge1, show ((1 : Nat) : Rat) = 1 from rfl, rat_sub_mul, Rat.one_mul]
        have hnear := ofRat_nearest_rep x (by rw [← heq]; exact hf) hrep_dn
        rw [← heq] at hnear
        exact rl_abs_of_ge_sub (Rat.le_of_lt hlt) (rl_abs_le_half_dn hhalf_u hpos_u (Rat.le_of_lt hlt) hnear)
  · exact hpred_pow2

/-! ## Exact grid representation for `scale = 106`, `rv.bexp ≤ 106` -/

private theorem grid_toRat_of_sub106 {rv : F64}
    (hv : ScaledValid rv 106) (hne : rv ≠ d0) (hbe_le : rv.bexp ≤ 106) :
    ∃ k : Nat, 1 ≤ k ∧ k < 2 ^ 52 ∧ rv.toRat = (k : Rat) * pw (-968) := by
  have hsub : 55 ≤ rv.bexp ∧ rv.bexp ≤ 1000 ∧ (rv.bexp < 107 → 2 ^ (107 - rv.bexp) ∣ rv.mant) := by
    rcases hv.2.2 with ⟨h, _⟩ | ⟨_, h⟩
    · omega
    · rcases h with rfl | h
      · exact absurd rfl hne
      · exact h
  have hdvd : 2 ^ (107 - rv.bexp) ∣ rv.mant := hsub.2.2 (by omega)
  obtain ⟨k, hk⟩ := hdvd
  have hk_pos : 1 ≤ k := by
    have hm_ge : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
    have hpow_le : 2 ^ (107 - rv.bexp) ≤ 2 ^ 52 := Nat.pow_le_pow_right (by decide) (by omega)
    by_cases h0 : k = 0
    · rw [h0, Nat.mul_zero] at hk; omega
    · omega
  have hk_lt : k < 2 ^ 52 := by
    have hm_lt := mant_lt rv
    have hpow_ge2 : 2 ≤ 2 ^ (107 - rv.bexp) := by
      have := Nat.pow_le_pow_right (by decide : 0 < 2) (show 1 ≤ 107 - rv.bexp by omega)
      omega
    have : 2 * k < 2 ^ 53 := by
      have : 2 * k ≤ 2 ^ (107 - rv.bexp) * k := Nat.mul_le_mul_right k hpow_ge2
      omega
    omega
  refine ⟨k, hk_pos, hk_lt, ?_⟩
  rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide), hk, Rat.natCast_mul]
  have h1 : ((2 ^ (107 - rv.bexp) : Nat) : Rat) = pw ((107 - rv.bexp : Nat) : Int) := by
    rw [pw_natCast]
  rw [h1, Rat.mul_comm (pw _), Rat.mul_assoc, ← pw_add]
  have hlsb : ((107 - rv.bexp : Nat) : Int) + rv.lsbExp = -968 := by unfold F64.lsbExp; omega
  rw [hlsb]

private theorem grid_ofRat_scaledValid {k : Nat} (hk_lt : k < 2 ^ 53) :
    let rv' := ofRat ((k : Rat) * pw (-968))
    ScaledValid rv' 106 ∧ rv'.toRat = (k : Rat) * pw (-968) ∧
      (k = 0 → rv' = d0) ∧ (k < 2 ^ 52 → rv'.bexp ≤ 106) ∧ (2 ^ 52 ≤ k → rv'.bexp = 107) := by
  intro rv'
  have hrep : Rep binary64 ((k : Rat) * pw (-968)) := ⟨k, -968, hk_lt, by decide, Or.inl rfl⟩
  have hnn : 0 ≤ (k : Rat) * pw (-968) := Rat.mul_nonneg (Rat.natCast_le_natCast.2 (Nat.zero_le k)) (Rat.le_of_lt (pw_pos (-968)))
  have hlt_ov : Rat.abs ((k : Rat) * pw (-968)) < overflowLimit := by
    rw [abs_of_nonneg hnn]
    have h1 : (k : Rat) * pw (-968) < pw 53 * pw (-968) := by
      have hk' : (k : Rat) < pw 53 := by
        rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
        exact Rat.natCast_lt_natCast.2 hk_lt
      exact Rat.mul_lt_mul_of_pos_right hk' (pw_pos (-968))
    rw [← pw_add, show (53 : Int) + -968 = -915 by decide] at h1
    have h2 : pw (-915) < pw 971 := pw_lt (by decide)
    have h3 : pw 971 ≤ overflowLimit := by
      rw [overflowLimit_eq_bigMax_add, bigMax_ext.2.2.2.2.1]
      have h1' : (1 : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := by decide +kernel
      have h2' := Rat.mul_le_mul_of_nonneg_right h1' (Rat.le_of_lt (pw_pos 971))
      rw [Rat.one_mul] at h2'
      have h3' : 0 ≤ pw (-1) * pw 971 := Rat.le_of_lt (Rat.mul_pos (pw_pos (-1)) (pw_pos 971))
      exact rl3_le_add_of_nonneg h2' h3'
    exact rat_lt_of_lt_of_le' (rat_lt_trans h1 h2) h3
  have hrv_fin : rv'.isFinite = true := (ofRat_isFinite _).2 hlt_ov
  have hrv_val : rv'.toRat = (k : Rat) * pw (-968) := ofRat_exact hrep hlt_ov
  have hrv_s : rv'.sign = false := ofRat_nonneg_sign_false hnn
  have hk0 : k = 0 → rv' = d0 := by
    intro h0; subst h0; dsimp only [rv']
    rw [show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul]; decide +kernel
  have hk_lt52 : k < 2 ^ 52 → rv'.bexp ≤ 106 := by
    intro hlt
    apply Classical.byContradiction; intro hgt
    have hge := toRat_ge_of_bexp_ge hrv_fin hrv_s (by omega) (show 107 ≤ rv'.bexp by omega)
    rw [hrv_val, show ((107 : Nat) : Int) - 1023 = -916 by decide] at hge
    have h52 : pw (-916) = ((2 ^ 52 : Nat) : Rat) * pw (-968) := by
      rw [← pw_natCast, ← pw_add]; exact congrArg pw (by decide)
    rw [h52] at hge
    have h1 := Rat.mul_le_mul_of_nonneg_right hge (Rat.le_of_lt (pw_pos 968))
    rw [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (-968 : Int) + 968 = 0 by decide, pw_zero, Rat.mul_one, Rat.mul_one] at h1
    exact Rat.not_le.2 (Rat.natCast_lt_natCast.2 hlt) h1
  have hk_ge52 : 2 ^ 52 ≤ k → rv'.bexp = 107 := by
    intro hge
    have h1 : rv'.bexp ≤ 107 := by
      apply Classical.byContradiction; intro hgt
      have hge108 := toRat_ge_of_bexp_ge hrv_fin hrv_s (by omega) (show 108 ≤ rv'.bexp by omega)
      rw [hrv_val, show ((108 : Nat) : Int) - 1023 = -915 by decide] at hge108
      have h53 : pw (-915) = ((2 ^ 53 : Nat) : Rat) * pw (-968) := by
        rw [← pw_natCast, ← pw_add]; exact congrArg pw (by decide)
      rw [h53] at hge108
      have h2 := Rat.mul_le_mul_of_nonneg_right hge108 (Rat.le_of_lt (pw_pos 968))
      rw [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (-968 : Int) + 968 = 0 by decide, pw_zero, Rat.mul_one, Rat.mul_one] at h2
      exact Rat.not_le.2 (Rat.natCast_lt_natCast.2 hk_lt) h2
    have h2 : 107 ≤ rv'.bexp := by
      apply Classical.byContradiction; intro hlt
      have hlt106 := toRat_lt_of_bexp_le (b := 106) hrv_fin hrv_s (by omega)
      rw [hrv_val, show ((106 : Nat) : Int) - 1022 = -916 by decide] at hlt106
      have h52 : pw (-916) = ((2 ^ 52 : Nat) : Rat) * pw (-968) := by
        rw [← pw_natCast, ← pw_add]; exact congrArg pw (by decide)
      rw [h52] at hlt106
      have h3 := Rat.mul_lt_mul_of_pos_right hlt106 (pw_pos 968)
      rw [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (-968 : Int) + 968 = 0 by decide, pw_zero, Rat.mul_one, Rat.mul_one] at h3
      exact Rat.not_le.2 h3 (Rat.natCast_le_natCast.2 hge)
    omega
  have hsv : ScaledValid rv' 106 := by
    refine ⟨hrv_fin, hrv_s, Or.inr ⟨rfl, ?_⟩⟩
    by_cases h0 : k = 0
    · left; exact hk0 h0
    · right
      have hbe55 : 55 ≤ rv'.bexp := by
        apply Classical.byContradiction; intro hlt
        have hlt54 := toRat_lt_of_bexp_le (b := 54) hrv_fin hrv_s (by omega)
        rw [hrv_val, show ((54 : Nat) : Int) - 1022 = -968 by decide] at hlt54
        have hk1 : (1 : Rat) ≤ (k : Rat) := Rat.natCast_le_natCast.2 (show 1 ≤ k by omega)
        have h1 := Rat.mul_le_mul_of_nonneg_right hk1 (Rat.le_of_lt (pw_pos (-968)))
        rw [Rat.one_mul] at h1
        exact Rat.not_le.2 hlt54 h1
      have hbe107 : rv'.bexp ≤ 107 := by
        by_cases h52 : k < 2 ^ 52
        · have := hk_lt52 h52; omega
        · have := hk_ge52 (by omega); omega
      refine ⟨hbe55, by omega, fun hlt107 => ?_⟩
      have hval := toRat_of_finite hrv_fin
      rw [hrv_val, hrv_s, ite_eq_right (by decide)] at hval
      have hlsb : rv'.lsbExp = (rv'.bexp : Int) - 1075 := by unfold F64.lsbExp; omega
      rw [hlsb] at hval
      have hmul := congrArg (fun q => q * pw (1075 - (rv'.bexp : Int))) hval
      rw [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, ← pw_add,
        show (-968 : Int) + (1075 - (rv'.bexp : Int)) = ((107 - rv'.bexp : Nat) : Int) by omega,
        show ((rv'.bexp : Int) - 1075) + (1075 - (rv'.bexp : Int)) = 0 by omega,
        pw_zero, Rat.mul_one, pw_natCast, ← Rat.natCast_mul] at hmul
      have hnat : k * 2 ^ (107 - rv'.bexp) = rv'.mant := Rat.natCast_inj.1 hmul
      exact ⟨k, by rw [← hnat, Nat.mul_comm]⟩
  exact ⟨hsv, hrv_val, hk0, hk_lt52, hk_ge52⟩

/-! ## `adjust_sub106_spec`: subnormal-grid step (`scale = 106`, `rv.bexp ≤ 106`) -/

theorem adjust_sub106_spec {rv : F64} {nd bcnd r : Nat} {dsign : Bool} {delta bs : Bigint} {V_t : Rat}
    (hlp : LoopPre V_t 106)
    (hrank : LoopRank rv V_t 106 r) (hbe_le : rv.bexp ≤ 106)
    (hgt : pw (-1) * (sulp rv 106).toRat < Rat.abs (rv.toRat - V_t * pw 106))
    (hbs_n : Normal bs) (hdelta_n : Normal delta) (hbs_pos : 0 < bs.val)
    (hratio : (delta.val : Rat) / (bs.val : Rat) = 2 * Rat.abs (rv.toRat - V_t * pw 106) / (sulp rv 106).toRat)
    (hdsign : dsign = true ↔ rv.toRat < V_t * pw 106) :
    ∃ (rv' : F64) (r' : Nat), r' < r ∧ LoopRank rv' V_t 106 r' ∧
      adjustStep rv 106 nd bcnd dsign delta bs = .cont rv' bcnd := by
  have hr1 : 1 ≤ r := loopRank_ge1_of_gt hrank hgt
  have hne0 : rv ≠ d0 := hrank.2.2.1 hr1
  have hv : ScaledValid rv 106 := hrank.1
  have hbe55 : 55 ≤ rv.bexp := by
    rcases hv.2.2 with ⟨h, _⟩ | ⟨_, h⟩
    · omega
    · rcases h with rfl | h; exact absurd rfl hne0; exact h.1
  have hsu : (sulp rv 106).toRat = pw (-968) := sulp106_eq_pw968 hv hbe_le
  obtain ⟨k, hk_pos, hk_lt52, hrv_k⟩ := grid_toRat_of_sub106 hv hne0 hbe_le
  have hE_le65_raw := loopRank_err_le65 hrank
  rw [hsu] at hE_le65_raw hgt hratio
  let VtS := V_t * pw 106
  let E := Rat.abs (rv.toRat - VtS) / pw (-968)
  have hE_gt_half : pw (-1) < E := by
    dsimp only [E, VtS]; rw [Rat.div_def]
    have h1 := Rat.mul_lt_mul_of_pos_right hgt (rat_inv_pos (pw_pos (-968)))
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos (-968))), Rat.mul_one] at h1
  have hE_le65 : E ≤ 65 := by
    dsimp only [E, VtS]; rw [Rat.div_def]
    have h1 := Rat.mul_le_mul_of_nonneg_right hE_le65_raw (Rat.le_of_lt (rat_inv_pos (pw_pos (-968))))
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos (-968))), Rat.mul_one] at h1
  have hq_eq : (delta.val : Rat) / (bs.val : Rat) = 2 * E := by
    dsimp only [E, VtS]; rw [hratio, Rat.div_def, Rat.div_def, Rat.mul_assoc]
  have hq_gt1 : (1 : Rat) < (delta.val : Rat) / (bs.val : Rat) := by
    rw [hq_eq]
    have h1 := Rat.mul_lt_mul_of_pos_left hE_gt_half (by decide : (0 : Rat) < 2)
    rwa [show (2 : Rat) * pw (-1) = 1 by decide +kernel] at h1
  have hq_le130 : (delta.val : Rat) / (bs.val : Rat) ≤ 130 := by
    rw [hq_eq]
    have h1 := Rat.mul_le_mul_of_nonneg_left hE_le65 (by decide : (0 : Rat) ≤ 2)
    rwa [show (2 : Rat) * 65 = 130 by decide +kernel] at h1
  have hanz : delta.val ≠ 0 := by
    intro h0; rw [h0, show ((0 : Nat) : Rat) = 0 from rfl, Rat.div_def, Rat.zero_mul] at hq_gt1
    exact Rat.not_le.2 hq_gt1 (by decide)
  have hwds := ratio_wds_diff_of_bounds hdelta_n hbs_n (Nat.ne_of_gt hbs_pos) hq_gt1
    (rat_lt_of_le_of_lt hq_le130 (by
      have h1 : (130 : Rat) < pw 8 := by decide +kernel
      exact rat_lt_trans h1 (pw_lt (by decide))))
  have hrr := ratio_rel_err hdelta_n hbs_n hanz (Nat.ne_of_gt hbs_pos) hwds.1 hwds.2
  dsimp only at hrr
  obtain ⟨ha0_f, ha0_s, ha0_lo, ha0_hi⟩ := hrr
  have hd2_facts : d2.isFinite = true ∧ d2.sign = false ∧ d2.toRat = 2 := by decide +kernel
  have hd1_facts : d1.isFinite = true ∧ d1.sign = false ∧ d1.toRat = 1 ∧ d1.bexp = 1023 := by decide +kernel
  have hhalf_f : dHalf.isFinite = true ∧ dHalf.sign = false ∧ dHalf.toRat = pw (-1) :=
    ⟨dHalf_facts.1, dHalf_facts.2.1, dHalf_facts.2.2⟩
  have h465 : 4 * pw (-52) * 65 ≤ pw (-43) := by
    rw [rl3_mul4_65]
    have h2 := Rat.mul_le_mul_of_nonneg_right (show (260 : Rat) ≤ pw 9 by decide +kernel) (Rat.le_of_lt (pw_pos (-52)))
    rwa [← pw_add, show (9 : Int) + -52 = -43 by decide] at h2
  have hword0_nz : word0 rv ≠ 0 := by
    have h1 := word0_exp_mask_eq hv.2.1
    have h2 : word0 rv &&& Exp_mask ≤ word0 rv := Nat.and_le_left
    rw [h1, show Exp_msk1 = 2 ^ 20 by decide] at h2; omega
  have hnot_u1 : (word1 rv == 1 && word0 rv == 0) = false := by
    rw [Bool.and_eq_false_iff]; right; exact beq_eq_false_iff_ne.2 hword0_nz
  have hbody_step : ∀ (aadj aadj1 : F64),
      aadj.isFinite = true → aadj.sign = false → aadj.toRat ≤ 66 →
      let z0 := (aadj.truncInt).toNat
      let z := if z0 ≤ 0 then 1 else z0
      (1 ≤ z ∧ z ≤ 66) ∧
      ((z = 1 ∧ E ≤ 1 + pw (-43)) ∨ (E - 1 - pw (-43) < (z : Rat) ∧ (z : Rat) ≤ E + pw (-43))) →
      ∃ (rv' : F64) (r' : Nat), r' < r ∧ LoopRank rv' V_t 106 r' ∧
        adjustBody rv 106 nd bcnd dsign aadj aadj1 = .cont rv' bcnd := by
    intro aadj aadj1 haf has ha_le66 z0 z ⟨⟨hz1, hz66⟩, hz_spec⟩
    have hbody := adjustBody_sub106 (nd := nd) (bcnd := bcnd) (dsign := dsign) (aadj1 := aadj1)
      hv.2.1 hbe_le haf (Rat.le_trans ha_le66 (by decide +kernel))
    dsimp only at hbody
    let a := F64.ofInt (z : Int)
    let a12 := if dsign then a else a.neg
    let a3 := setWord0 a12 (word0 a12 + (2 * P + 1) * Exp_msk1 + 2 ^ 32 - (word0 rv &&& Exp_mask))
    have ha_sm := ofInt_small (n := (z : Int)) (by omega)
    have ha_f : a.isFinite = true := ha_sm.1
    have ha_val : a.toRat = (z : Rat) := by dsimp only [a]; rw [ha_sm.2, Rat.intCast_natCast]
    have ha_s : a.sign = false := by
      cases hs' : a.sign
      · rfl
      · exfalso
        have hle0 : a.toRat ≤ 0 := by
          rw [toRat_of_finite ha_f, hs', ite_eq_left rfl]
          exact rl3_neg_nonpos (Rat.mul_nonneg (Rat.natCast_le_natCast.2 (Nat.zero_le a.mant)) (Rat.le_of_lt (pw_pos a.lsbExp)))
        rw [ha_val] at hle0
        exact Rat.not_lt.2 hle0 (Rat.natCast_lt_natCast.2 (show 0 < z by omega))
    have ha_be : 1023 ≤ a.bexp ∧ a.bexp ≤ 1029 := by
      constructor
      · apply Classical.byContradiction; intro hlt
        have h1 := toRat_lt_of_bexp_le (b := 1022) ha_f ha_s (by omega)
        rw [ha_val, show ((1022 : Nat) : Int) - 1022 = 0 by decide, pw_zero] at h1
        exact Rat.not_le.2 h1 (Rat.natCast_le_natCast.2 hz1)
      · apply Classical.byContradiction; intro hgt
        have h1 := toRat_ge_of_bexp_ge ha_f ha_s (by omega) (show 1030 ≤ a.bexp by omega)
        rw [ha_val, show ((1030 : Nat) : Int) - 1023 = 7 by decide] at h1
        have h2 : (z : Rat) < pw 7 := rat_lt_of_le_of_lt (Rat.natCast_le_natCast.2 hz66) (by decide +kernel)
        exact Rat.not_le.2 h2 h1
    have ha12_facts : a12.isFinite = true ∧ a12.bexp = a.bexp ∧
        a12.toRat = (if dsign then (z : Rat) else -(z : Rat)) := by
      dsimp only [a12]
      cases dsign
      · simp only [Bool.false_eq_true, ↓reduceIte]
        exact ⟨by rw [neg_isFinite]; exact ha_f, (neg_fields a).2.1, by rw [toRat_neg, ha_val]⟩
      · rw [ite_eq_left rfl, ite_eq_left rfl]; exact ⟨ha_f, rfl, ha_val⟩
    have ha3_eq : a3 = setWord0 a12 (word0 a12 + (107 - rv.bexp) * Exp_msk1) := by
      dsimp only [a3]; unfold setWord0 mkWords
      apply congrArg F64.ofBits
      have hy := word0_exp_mask_eq hv.2.1
      have hEx : Exp_msk1 = 2 ^ 20 := rfl
      have hP : P = 53 := rfl
      have hmod : (word0 a12 + (2 * P + 1) * Exp_msk1 + 2 ^ 32 - (word0 rv &&& Exp_mask)) % 2 ^ 32 =
          (word0 a12 + (107 - rv.bexp) * Exp_msk1) % 2 ^ 32 := by
        rw [hy, hEx, hP]
        have heq : word0 a12 + 107 * 2 ^ 20 + 2 ^ 32 - rv.bexp * 2 ^ 20 =
            (word0 a12 + (107 - rv.bexp) * 2 ^ 20) + 2 ^ 32 := by omega
        rw [heq, Nat.add_mod_right]
      rw [hmod]
    have ha3_sh := setWord0_add_exp_anySign (d := 107 - rv.bexp) ha12_facts.1 (by omega) (by omega)
    dsimp only at ha3_sh
    rw [← ha3_eq] at ha3_sh
    have hulp := ulpD_spec_of_normal hv.1 hv.2.1 (by omega)
    have hadj := mul_pow2_exact ha3_sh.1 hulp.1 hulp.2.1 hulp.2.2
      (by unfold F64.lsbExp; rw [ha3_sh.2.2.1, ha12_facts.2.1]; omega)
      (by unfold F64.lsbExp; rw [ha3_sh.2.2.1, ha12_facts.2.1]; omega)
      (by omega)
    have hadj_val : (F64.mul a3 (ulpD rv)).toRat = (if dsign then (z : Rat) else -(z : Rat)) * pw (-968) := by
      rw [hadj.2.2, ha3_sh.2.2.2.2, ha12_facts.2.2, Rat.mul_assoc, ← pw_add]
      have hexp : ((107 - rv.bexp : Nat) : Int) + rv.lsbExp = -968 := by unfold F64.lsbExp; omega
      rw [hexp]
    cases hds : dsign
    · rw [hds] at hadj_val
      simp only [Bool.false_eq_true, ↓reduceIte] at hadj_val
      have hVt_le_rv : VtS ≤ rv.toRat := Rat.not_lt.1 (fun h => by rw [hdsign.2 h] at hds; cases hds)
      have hE_eq : rv.toRat - VtS = E * pw (-968) := by
        dsimp only [E]; rw [rl3_abs_eq_neg hVt_le_rv, Rat.div_def, Rat.mul_assoc,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt (pw_pos (-968))), Rat.mul_one]
      have hE_lt_k : E < (k : Rat) := by
        have hVt_pos : 0 < VtS := Rat.mul_pos hlp.1 (pw_pos 106)
        have h1 : E * pw (-968) < (k : Rat) * pw (-968) := by
          rw [← hE_eq, hrv_k]; exact rl3_sub_lt_self hVt_pos
        have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos 968)
        rwa [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (-968 : Int) + 968 = 0 by decide, pw_zero, Rat.mul_one, Rat.mul_one] at h2
      have hz_le_k : z ≤ k := by
        rcases hz_spec with ⟨hz1', _⟩ | ⟨_, hz_hi⟩
        · omega
        · have h1 : (z : Rat) < (k : Rat) + 1 :=
            rl3_lt_add1 hz_hi hE_lt_k (by rw [← pw_zero]; exact pw_lt (by decide))
          have h2 : (z : Rat) < ((k + 1 : Nat) : Rat) := by rwa [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl]
          have := Rat.natCast_lt_natCast.1 h2; omega
      have hsum_eq : rv.toRat + (F64.mul a3 (ulpD rv)).toRat = ((k - z : Nat) : Rat) * pw (-968) := by
        rw [hrv_k, hadj_val, rat_natCast_sub hz_le_k, rat_sub_mul, Rat.neg_mul]; exact rl3_add_neg
      have hadd_eq : F64.add rv (F64.mul a3 (ulpD rv)) = ofRat (((k - z : Nat) : Rat) * pw (-968)) := by
        rw [add_of_finite hv.1 hadj.1, hsum_eq]
        by_cases hkz : k - z = 0
        · rw [hkz, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, ite_eq_left rfl, hv.2.1, Bool.false_and]
          decide +kernel
        · have hpos : ((k - z : Nat) : Rat) * pw (-968) ≠ 0 :=
            Rat.ne_of_gt (Rat.mul_pos (Rat.natCast_lt_natCast.2 (show 0 < k - z by omega)) (pw_pos (-968)))
          rw [ite_eq_right hpos]
      have hgrid := grid_ofRat_scaledValid (k := k - z) (by omega)
      dsimp only at hgrid
      let rv' := ofRat (((k - z : Nat) : Rat) * pw (-968))
      have hrv'_be : rv'.bexp ≤ 106 := hgrid.2.2.2.1 (by omega)
      have hsg' : SubGuard rv' V_t 106 := by
        intro _; refine ⟨fun _ => ?_, fun _ => hrv'_be⟩
        exact Rat.le_of_lt (by
          have h := toRat_lt_of_bexp_le (b := 106) hgrid.1.1 hgrid.1.2.1 hrv'_be
          rwa [show ((106 : Nat) : Int) - 1022 = -916 by decide] at h)
      have hsu' : (sulp rv' 106).toRat = pw (-968) := sulp106_eq_pw968 hgrid.1 hrv'_be
      by_cases hkz0 : k - z = 0
      · have hkz_eq : k = z := by omega
        have hE_ge_half : (k : Rat) - E < pw (-1) := by
          rcases hz_spec with ⟨hz1', _⟩ | ⟨_, hz_hi⟩
          · have hk1 : k = 1 := by omega
            rw [hk1, show ((1 : Nat) : Rat) = 1 from rfl]
            exact rl3_one_sub_lt_half hE_gt_half (by decide +kernel)
          · rw [← hkz_eq] at hz_hi
            exact rl3_sub_lt_of_le_add hz_hi (pw_lt (by decide))
        have herr0 : Rat.abs (rv'.toRat - VtS) ≤ pw (-1) * (sulp rv' 106).toRat := by
          rw [hgrid.2.1, hkz0, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul, hsu']
          have hVt_pos : 0 < VtS := Rat.mul_pos hlp.1 (pw_pos 106)
          rw [rl3_abs_eq_pos hVt_pos, rl3_v_eq_k_sub_e (by rwa [hrv_k] at hE_eq)]
          exact Rat.le_of_lt (Rat.mul_lt_mul_of_pos_right hE_ge_half (pw_pos (-968)))
        refine ⟨rv', 0, by omega, ⟨hgrid.1, hsg', fun h => by omega, ?_⟩, ?_⟩
        · rw [ite_eq_left rfl]; exact herr0
        · rw [← hds, hbody, hadd_eq]
      · have hrv'_ne0 : rv' ≠ d0 := by
          intro h0; have h1 : rv'.toRat = ((k - z : Nat) : Rat) * pw (-968) := hgrid.2.1
          rw [h0, show d0.toRat = 0 by decide +kernel] at h1
          have hpos : (0 : Rat) < ((k - z : Nat) : Rat) * pw (-968) :=
            Rat.mul_pos (Rat.natCast_lt_natCast.2 (show 0 < k - z by omega)) (pw_pos (-968))
          exact Rat.ne_of_gt hpos h1.symm
        have hE_eq' : (k : Rat) * pw (-968) - VtS = E * pw (-968) := by rwa [hrv_k] at hE_eq
        by_cases hr0_case : E - (z : Rat) ≤ pw (-1) ∧ (z : Rat) - E ≤ pw (-1)
        · have herr0 : Rat.abs (rv'.toRat - VtS) ≤ pw (-1) * (sulp rv' 106).toRat := by
            rw [hgrid.2.1, rat_natCast_sub hz_le_k, hsu']
            exact rl3_abs_diff_unit hE_eq' hr0_case.1 hr0_case.2 (Rat.le_of_lt (pw_pos (-968)))
          refine ⟨rv', 0, by omega, ⟨hgrid.1, hsg', fun h => by omega, ?_⟩, ?_⟩
          · rw [ite_eq_left rfl]; exact herr0
          · rw [← hds, hbody, hadd_eq]
        · have hr_ge3 : 3 ≤ r := by
            apply Classical.byContradiction; intro hlt3
            have hE_le11 : E ≤ mkRat 11 10 := by
              have h := hrank.2.2.2; rw [ite_eq_right (by omega)] at h
              by_cases hr1' : r = 1
              · rw [ite_eq_left hr1', hsu] at h
                have h1 := Rat.mul_le_mul_of_nonneg_right h.1 (Rat.le_of_lt (rat_inv_pos (pw_pos (-968))))
                rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos (-968))), Rat.mul_one, ← Rat.div_def] at h1
                exact Rat.le_trans h1 (by decide +kernel)
              · have hr2' : r = 2 := by omega
                rw [ite_eq_right hr1', ite_eq_left hr2', hsu] at h
                have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (rat_inv_pos (pw_pos (-968))))
                rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos (-968))), Rat.mul_one, ← Rat.div_def] at h1
            have hz_eq1 : z = 1 := by
              rcases hz_spec with ⟨h1, _⟩ | ⟨_, hhi⟩
              · exact h1
              · have h43 : pw (-43) < mkRat 1 10 := rat_lt_trans (pw_lt (by decide : (-43 : Int) < -4)) (by decide +kernel)
                have hlt2 : (z : Rat) < 2 := rl3_z_lt_2 hhi hE_le11 h43
                have := Rat.natCast_lt_natCast.1 (show (z : Rat) < ((2 : Nat) : Rat) from hlt2); omega
            apply hr0_case; rw [hz_eq1, show ((1 : Nat) : Rat) = 1 from rfl]
            have hhalf : pw (-1) = mkRat 1 2 := by decide +kernel
            rw [hhalf]; rw [hhalf] at hE_gt_half
            exact ⟨rl3_e_sub1_le_half hE_le11, rl3_one_sub_e_le_half hE_gt_half⟩
          have herr2 : Rat.abs (rv'.toRat - VtS) ≤ mkRat 11 10 * (sulp rv' 106).toRat := by
            rw [hgrid.2.1, rat_natCast_sub hz_le_k, hsu']
            have h43 : pw (-43) ≤ mkRat 1 10 := Rat.le_of_lt (rat_lt_trans (pw_lt (by decide : (-43 : Int) < -4)) (by decide +kernel))
            rcases hz_spec with ⟨hz1', hE_le⟩ | ⟨hlo, hhi⟩
            · rw [hz1', show ((1 : Nat) : Rat) = 1 from rfl]
              have hhalf : pw (-1) = mkRat 1 2 := by decide +kernel
              rw [hhalf] at hE_gt_half
              exact rl3_abs_diff_unit hE_eq' (rl3_e_sub1_le_11 hE_le h43) (rl3_one_sub_e_le_11 hE_gt_half)
                (Rat.le_of_lt (pw_pos (-968)))
            · exact rl3_abs_diff_unit hE_eq' (rl3_e_sub_z_le_11 hlo h43) (rl3_z_sub_e_le_11 hhi h43)
                (Rat.le_of_lt (pw_pos (-968)))
          refine ⟨rv', 2, by omega, ⟨hgrid.1, hsg', fun _ => hrv'_ne0, ?_⟩, ?_⟩
          · rw [ite_eq_right (by decide), ite_eq_right (by decide), ite_eq_left rfl]; exact herr2
          · rw [← hds, hbody, hadd_eq]
    · rw [hds] at hadj_val
      simp only [↓reduceIte] at hadj_val
      have hrv_lt_Vt : rv.toRat < VtS := hdsign.1 hds
      have hE_eq : VtS - rv.toRat = E * pw (-968) := by
        dsimp only [E]; rw [rl3_abs_eq_pos hrv_lt_Vt, Rat.div_def, Rat.mul_assoc,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt (pw_pos (-968))), Rat.mul_one]
      have hsum_eq : rv.toRat + (F64.mul a3 (ulpD rv)).toRat = ((k + z : Nat) : Rat) * pw (-968) := by
        rw [hrv_k, hadj_val, Rat.natCast_add, Rat.add_mul]
      have hadd_eq : F64.add rv (F64.mul a3 (ulpD rv)) = ofRat (((k + z : Nat) : Rat) * pw (-968)) := by
        rw [add_of_finite hv.1 hadj.1, hsum_eq]
        have hpos : ((k + z : Nat) : Rat) * pw (-968) ≠ 0 :=
          Rat.ne_of_gt (Rat.mul_pos (Rat.natCast_lt_natCast.2 (show 0 < k + z by omega)) (pw_pos (-968)))
        rw [ite_eq_right hpos]
      have hgrid := grid_ofRat_scaledValid (k := k + z) (by omega)
      dsimp only at hgrid
      let rv' := ofRat (((k + z : Nat) : Rat) * pw (-968))
      have hrv'_ne0 : rv' ≠ d0 := by
        intro h0; have h1 : rv'.toRat = ((k + z : Nat) : Rat) * pw (-968) := hgrid.2.1
        rw [h0, show d0.toRat = 0 by decide +kernel] at h1
        have hpos : (0 : Rat) < ((k + z : Nat) : Rat) * pw (-968) :=
          Rat.mul_pos (Rat.natCast_lt_natCast.2 (show 0 < k + z by omega)) (pw_pos (-968))
        exact Rat.ne_of_gt hpos h1.symm
      have hsu' : (sulp rv' 106).toRat = pw (-968) := by
        by_cases h52 : k + z < 2 ^ 52
        · exact sulp106_eq_pw968 hgrid.1 (hgrid.2.2.2.1 h52)
        · have hbe' := hgrid.2.2.2.2 (by omega)
          rw [sulp_toRat_of_normal hgrid.1.1 hgrid.1.2.1 (by omega) (Or.inr ⟨rfl, by omega⟩)]
          unfold F64.lsbExp; rw [hbe']; exact congrArg pw (by decide)
      have hsg' : SubGuard rv' V_t 106 := by
        intro _
        have h52_val : pw (-916) = ((2 ^ 52 : Nat) : Rat) * pw (-968) := by
          rw [← pw_natCast, ← pw_add]; exact congrArg pw (by decide)
        constructor
        · intro hlt916
          have hE_lt : E < ((2 ^ 52 - k : Nat) : Rat) := by
            have h1 : E * pw (-968) < ((2 ^ 52 - k : Nat) : Rat) * pw (-968) := by
              rw [← hE_eq, hrv_k, rat_natCast_sub (by omega), rat_sub_mul, ← h52_val]
              exact rl3_sub_lt_sub hlt916
            have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos 968)
            rwa [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (-968 : Int) + 968 = 0 by decide, pw_zero, Rat.mul_one, Rat.mul_one] at h2
          have hkz_le : k + z ≤ 2 ^ 52 := by
            rcases hz_spec with ⟨hz1', _⟩ | ⟨_, hz_hi⟩
            · omega
            · have hlt1 : (z : Rat) < ((2 ^ 52 - k + 1 : Nat) : Rat) := by
                rw [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl]
                exact rl3_lt_add1 hz_hi hE_lt (by rw [← pw_zero]; exact pw_lt (by decide))
              have := Rat.natCast_lt_natCast.1 hlt1; omega
          rw [hgrid.2.1, h52_val]
          exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hkz_le) (Rat.le_of_lt (pw_pos (-968)))
        · intro hlt969
          have hE_lt : E < ((2 ^ 52 - k : Nat) : Rat) - pw (-1) := by
            have h1 : E * pw (-968) < (((2 ^ 52 - k : Nat) : Rat) - pw (-1)) * pw (-968) := by
              rw [← hE_eq, hrv_k, rat_sub_mul, rat_natCast_sub (by omega), rat_sub_mul, ← h52_val,
                ← pw_add, show (-1 : Int) + -968 = -969 by decide]
              exact rl3_sub_lt_sub2 hlt969
            have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos 968)
            rwa [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (-968 : Int) + 968 = 0 by decide, pw_zero, Rat.mul_one, Rat.mul_one] at h2
          have hkz_lt : k + z < 2 ^ 52 := by
            have hgap2 : 2 ≤ 2 ^ 52 - k := by
              apply Classical.byContradiction; intro hlt
              have hgap1 : 2 ^ 52 - k = 1 := by omega
              rw [hgap1, show ((1 : Nat) : Rat) = 1 from rfl] at hE_lt
              exact rl3_half_contra hE_gt_half hE_lt (by decide +kernel)
            rcases hz_spec with ⟨hz1', _⟩ | ⟨_, hz_hi⟩
            · omega
            · have hlt1 : (z : Rat) < ((2 ^ 52 - k : Nat) : Rat) :=
                rl3_z_lt_d hz_hi hE_lt (pw_lt (by decide))
              have := Rat.natCast_lt_natCast.1 hlt1; omega
          exact hgrid.2.2.2.1 hkz_lt
      have hE_eq' : VtS - (k : Rat) * pw (-968) = E * pw (-968) := by rwa [hrv_k] at hE_eq
      by_cases hr0_case : E - (z : Rat) ≤ pw (-1) ∧ (z : Rat) - E ≤ pw (-1)
      · have herr0 : Rat.abs (rv'.toRat - VtS) ≤ pw (-1) * (sulp rv' 106).toRat := by
          rw [hgrid.2.1, Rat.natCast_add, hsu']
          exact rl3_abs_diff_add hE_eq' hr0_case.1 hr0_case.2 (Rat.le_of_lt (pw_pos (-968)))
        refine ⟨rv', 0, by omega, ⟨hgrid.1, hsg', fun h => by omega, ?_⟩, ?_⟩
        · rw [ite_eq_left rfl]; exact herr0
        · rw [← hds, hbody, hadd_eq]
      · have hr_ge3 : 3 ≤ r := by
          apply Classical.byContradiction; intro hlt3
          have hE_le11 : E ≤ mkRat 11 10 := by
            have h := hrank.2.2.2; rw [ite_eq_right (by omega)] at h
            by_cases hr1' : r = 1
            · rw [ite_eq_left hr1', hsu] at h
              have h1 := Rat.mul_le_mul_of_nonneg_right h.1 (Rat.le_of_lt (rat_inv_pos (pw_pos (-968))))
              rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos (-968))), Rat.mul_one, ← Rat.div_def] at h1
              exact Rat.le_trans h1 (by decide +kernel)
            · have hr2' : r = 2 := by omega
              rw [ite_eq_right hr1', ite_eq_left hr2', hsu] at h
              have h1 := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (rat_inv_pos (pw_pos (-968))))
              rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos (-968))), Rat.mul_one, ← Rat.div_def] at h1
          have hz_eq1 : z = 1 := by
            rcases hz_spec with ⟨h1, _⟩ | ⟨_, hhi⟩
            · exact h1
            · have h43 : pw (-43) < mkRat 1 10 := rat_lt_trans (pw_lt (by decide : (-43 : Int) < -4)) (by decide +kernel)
              have hlt2 : (z : Rat) < 2 := rl3_z_lt_2 hhi hE_le11 h43
              have := Rat.natCast_lt_natCast.1 (show (z : Rat) < ((2 : Nat) : Rat) from hlt2); omega
          apply hr0_case; rw [hz_eq1, show ((1 : Nat) : Rat) = 1 from rfl]
          have hhalf : pw (-1) = mkRat 1 2 := by decide +kernel
          rw [hhalf]; rw [hhalf] at hE_gt_half
          exact ⟨rl3_e_sub1_le_half hE_le11, rl3_one_sub_e_le_half hE_gt_half⟩
        have herr2 : Rat.abs (rv'.toRat - VtS) ≤ mkRat 11 10 * (sulp rv' 106).toRat := by
          rw [hgrid.2.1, Rat.natCast_add, hsu']
          have h43 : pw (-43) ≤ mkRat 1 10 := Rat.le_of_lt (rat_lt_trans (pw_lt (by decide : (-43 : Int) < -4)) (by decide +kernel))
          rcases hz_spec with ⟨hz1', hE_le⟩ | ⟨hlo, hhi⟩
          · rw [hz1', show ((1 : Nat) : Rat) = 1 from rfl]
            have hhalf : pw (-1) = mkRat 1 2 := by decide +kernel
            rw [hhalf] at hE_gt_half
            exact rl3_abs_diff_add hE_eq' (rl3_e_sub1_le_11 hE_le h43) (rl3_one_sub_e_le_11 hE_gt_half)
              (Rat.le_of_lt (pw_pos (-968)))
          · exact rl3_abs_diff_add hE_eq' (rl3_e_sub_z_le_11 hlo h43) (rl3_z_sub_e_le_11 hhi h43)
              (Rat.le_of_lt (pw_pos (-968)))
        refine ⟨rv', 2, by omega, ⟨hgrid.1, hsg', fun _ => hrv'_ne0, ?_⟩, ?_⟩
        · rw [ite_eq_right (by decide), ite_eq_right (by decide), ite_eq_left rfl]; exact herr2
        · rw [← hds, hbody, hadd_eq]
  rw [adjustStep_eq_body]
  change ∃ rv' r', r' < r ∧ LoopRank rv' V_t 106 r' ∧ (if F64.le (ratio delta bs) d2 = true then _ else _) = _
  by_cases hle2 : F64.le (ratio delta bs) d2 = true
  · have ha0_le2 : (ratio delta bs).toRat ≤ 2 := by
      rw [le_of_finite ha0_f hd2_facts.1, hd2_facts.2.2, decide_eq_true_eq] at hle2; exact hle2
    have hE_le1 : E ≤ 1 + pw (-43) := by
      rw [hq_eq] at ha0_lo
      have h1 : (1 - 4 * pw (-52)) * (2 * E) ≤ 2 := Rat.le_trans ha0_lo ha0_le2
      have h2 : (1 : Rat) ≤ (1 - 4 * pw (-52)) * (1 + pw (-43)) := by
        have h42 : 4 * pw (-52) * 2 ≤ pw (-43) := by
          have ha : (4 : Rat) * pw (-52) * 2 = pw 3 * pw (-52) := by
            rw [rl3_mul4_2, show pw 3 = 8 by decide +kernel]
          rw [ha, ← pw_add]; exact pw_le (by decide)
        have h43_le1 : pw (-43) ≤ 1 := by rw [← pw_zero]; exact pw_le (by decide)
        have hd_nn : 0 ≤ 4 * pw (-52) := Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos (-52)))
        have hdc : 4 * pw (-52) * pw (-43) ≤ 4 * pw (-52) := by
          have := Rat.mul_le_mul_of_nonneg_left h43_le1 hd_nn; rwa [Rat.mul_one] at this
        exact rl3_one_le_prod h42 hdc
      have hd_pos : 0 < 1 - 4 * pw (-52) := by
        have h4_lt : 4 * pw (-52) < 1 := by
          have : (4 : Rat) = pw 2 := by decide +kernel
          rw [this, ← pw_add, ← pw_zero]; exact pw_lt (by decide)
        exact rl3_one_sub_pos h4_lt
      exact rl3_e_le_of_mul hd_pos h1 h2
    have hstep_z1 : ∀ (aadj aadj1 : F64), aadj.isFinite = true → aadj.sign = false →
        pw (-1) ≤ aadj.toRat → aadj.toRat ≤ 1 →
        ∃ (rv' : F64) (r' : Nat), r' < r ∧ LoopRank rv' V_t 106 r' ∧
          adjustBody rv 106 nd bcnd dsign aadj aadj1 = .cont rv' bcnd := by
      intro aadj aadj1 haf has ha_lo ha1
      have hsub := sub_floor_exact haf has ha_lo (rat_lt_of_le_of_lt ha1 (by decide +kernel))
      dsimp only at hsub
      obtain ⟨hL_nn, _, hL_le, _, _, _, _⟩ := hsub
      have hL_le1 : aadj.truncInt ≤ 1 := by
        apply Classical.byContradiction; intro hgt
        have h2 : (2 : Rat) ≤ (aadj.truncInt : Rat) := by exact_mod_cast (by omega : (2 : Int) ≤ aadj.truncInt)
        have h3 : (2 : Rat) ≤ 1 := Rat.le_trans (Rat.le_trans h2 hL_le) ha1
        exact Rat.not_lt.2 h3 (by decide)
      have hz_eq1 : (if aadj.truncInt.toNat ≤ 0 then 1 else aadj.truncInt.toNat) = 1 := by
        have h01 : aadj.truncInt = 0 ∨ aadj.truncInt = 1 := by omega
        rcases h01 with h | h <;> rw [h] <;> decide
      exact hbody_step aadj aadj1 haf has (Rat.le_trans ha1 (by decide))
        ⟨by rw [hz_eq1]; omega, Or.inl ⟨hz_eq1, hE_le1⟩⟩
    by_cases hds : dsign = true
    · obtain ⟨rv', r', hlt, hr', hres⟩ := hstep_z1 d1 d1 hd1_facts.1 hd1_facts.2.1
        (by rw [hd1_facts.2.2.1]; decide +kernel) (by rw [hd1_facts.2.2.1]; exact Rat.le_refl)
      refine ⟨rv', r', hlt, hr', ?_⟩
      rw [ite_eq_left hle2, ite_eq_left hds]; exact hres
    · by_cases hnz : (word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0) = true
      · obtain ⟨rv', r', hlt, hr', hres⟩ := hstep_z1 d1 dm1 hd1_facts.1 hd1_facts.2.1
          (by rw [hd1_facts.2.2.1]; decide +kernel) (by rw [hd1_facts.2.2.1]; exact Rat.le_refl)
        refine ⟨rv', r', hlt, hr', ?_⟩
        rw [ite_eq_left hle2, ite_eq_right hds, ite_eq_left hnz, ite_eq_right (by rw [hnot_u1]; decide)]
        exact hres
      · by_cases hlt1 : F64.lt (ratio delta bs) d1 = true
        · obtain ⟨rv', r', hlt, hr', hres⟩ := hstep_z1 dHalf dHalf.neg hhalf_f.1 hhalf_f.2.1
            (by rw [hhalf_f.2.2]; exact Rat.le_refl) (by rw [hhalf_f.2.2]; decide +kernel)
          refine ⟨rv', r', hlt, hr', ?_⟩
          rw [ite_eq_left hle2, ite_eq_right hds, ite_eq_right hnz]
          change adjustBody rv 106 nd bcnd dsign (if F64.lt (ratio delta bs) d1 = true then dHalf else _)
            (if F64.lt (ratio delta bs) d1 = true then dHalf else _).neg = _
          rw [ite_eq_left hlt1]; exact hres
        · have hge1 : (1 : Rat) ≤ (ratio delta bs).toRat := by
            rw [lt_of_finite ha0_f hd1_facts.1, hd1_facts.2.2.1, decide_eq_true_eq] at hlt1
            exact Rat.not_lt.1 hlt1
          have ha0_be : 1023 ≤ (ratio delta bs).bexp := by
            apply Classical.byContradiction; intro hlt
            exact Rat.not_le.2 (toRat_lt_of_bexp_le (b := 1022) ha0_f ha0_s (by omega)) (by
              rwa [show ((1022 : Nat) : Int) - 1022 = 0 by decide, pw_zero])
          have ha_ex := mul_pow2_exact ha0_f hhalf_f.1 hhalf_f.2.1 hhalf_f.2.2
            (by unfold F64.lsbExp; omega) (by have := bexp_lt_2047 ha0_f; omega) (by omega)
          have ha_ge_half : pw (-1) ≤ (F64.mul (ratio delta bs) dHalf).toRat := by
            rw [ha_ex.2.2]
            have := Rat.mul_le_mul_of_nonneg_right hge1 (Rat.le_of_lt (pw_pos (-1)))
            rwa [Rat.one_mul] at this
          have ha_le1 : (F64.mul (ratio delta bs) dHalf).toRat ≤ 1 := by
            rw [ha_ex.2.2]
            have := Rat.mul_le_mul_of_nonneg_right ha0_le2 (Rat.le_of_lt (pw_pos (-1)))
            rwa [show (2 : Rat) * pw (-1) = 1 by decide +kernel] at this
          obtain ⟨rv', r', hlt, hr', hres⟩ := hstep_z1 (F64.mul (ratio delta bs) dHalf)
            (F64.mul (ratio delta bs) dHalf).neg ha_ex.1 (by rw [ha_ex.2.1]; exact ha0_s) ha_ge_half ha_le1
          refine ⟨rv', r', hlt, hr', ?_⟩
          rw [ite_eq_left hle2, ite_eq_right hds, ite_eq_right hnz]
          change adjustBody rv 106 nd bcnd dsign (if F64.lt (ratio delta bs) d1 = true then dHalf else _)
            (if F64.lt (ratio delta bs) d1 = true then dHalf else _).neg = _
          rw [ite_eq_right hlt1]; exact hres
  · have hgt2 : (2 : Rat) < (ratio delta bs).toRat := by
      rw [le_of_finite ha0_f hd2_facts.1, hd2_facts.2.2, decide_eq_true_eq] at hle2
      exact Rat.not_le.1 hle2
    have ha0_be : 1024 ≤ (ratio delta bs).bexp := by
      apply Classical.byContradiction; intro hlt
      exact Rat.not_le.2 (toRat_lt_of_bexp_le (b := 1023) ha0_f ha0_s (by omega)) (by
        rw [show ((1023 : Nat) : Int) - 1022 = 1 by decide, pw_one]; exact Rat.le_of_lt hgt2)
    have ha_ex := mul_pow2_exact ha0_f hhalf_f.1 hhalf_f.2.1 hhalf_f.2.2
      (by unfold F64.lsbExp; omega) (by have := bexp_lt_2047 ha0_f; omega) (by omega)
    let aadj := F64.mul (ratio delta bs) dHalf
    have ha_f : aadj.isFinite = true := ha_ex.1
    have ha_s : aadj.sign = false := by dsimp only [aadj]; rw [ha_ex.2.1]; exact ha0_s
    have ha_gt1 : (1 : Rat) < aadj.toRat := by
      dsimp only [aadj]; rw [ha_ex.2.2]
      have := Rat.mul_lt_mul_of_pos_right hgt2 (pw_pos (-1))
      rwa [show (2 : Rat) * pw (-1) = 1 by decide +kernel] at this
    have ha_err : E - pw (-43) ≤ aadj.toRat ∧ aadj.toRat ≤ E + pw (-43) := by
      rw [hq_eq] at ha0_lo ha0_hi
      have hlo : (1 - 4 * pw (-52)) * E ≤ aadj.toRat := by
        dsimp only [aadj]; rw [ha_ex.2.2]
        have h1 := Rat.mul_le_mul_of_nonneg_right ha0_lo (Rat.le_of_lt (pw_pos (-1)))
        rwa [rl3_mul2_half (by decide +kernel)] at h1
      have hhi : aadj.toRat ≤ (1 + 4 * pw (-52)) * E := by
        dsimp only [aadj]; rw [ha_ex.2.2]
        have h1 := Rat.mul_le_mul_of_nonneg_right ha0_hi (Rat.le_of_lt (pw_pos (-1)))
        rwa [rl3_mul2_half (by decide +kernel)] at h1
      have hd : 4 * pw (-52) * E ≤ pw (-43) :=
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hE_le65 (Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos (-52))))) h465
      exact rl3_err_band hlo hhi hd
    have ha_le66 : aadj.toRat ≤ 66 :=
      Rat.le_trans ha_err.2 (rl3_le66 hE_le65 (by rw [← pw_zero]; exact pw_le (by decide)))
    have hsub := sub_floor_exact ha_f ha_s (Rat.le_trans (by decide +kernel) (Rat.le_of_lt ha_gt1))
      (rat_lt_of_le_of_lt ha_le66 (by decide +kernel))
    dsimp only at hsub
    obtain ⟨hL_nn, _, hL_le, hL_hi, _, _, _⟩ := hsub
    have hL_ge1 : 1 ≤ aadj.truncInt := by
      apply Classical.byContradiction; intro hlt
      have hL0 : aadj.truncInt = 0 := by omega
      rw [hL0, show ((0 : Int) : Rat) = 0 from rfl, Rat.zero_add] at hL_hi
      exact Rat.not_lt.2 (Rat.le_of_lt ha_gt1) hL_hi
    have hL_le66 : aadj.truncInt ≤ 66 := by
      apply Classical.byContradiction; intro hgt
      have h1 : (67 : Rat) ≤ (aadj.truncInt : Rat) := by exact_mod_cast (by omega : (67 : Int) ≤ aadj.truncInt)
      exact Rat.not_lt.2 (Rat.le_trans (Rat.le_trans h1 hL_le) ha_le66) (by decide)
    have htn_ge1 : 1 ≤ aadj.truncInt.toNat := by omega
    have hz_eq : (if aadj.truncInt.toNat ≤ 0 then 1 else aadj.truncInt.toNat) = aadj.truncInt.toNat :=
      ite_eq_right (by omega)
    have hz_cast : ((aadj.truncInt.toNat : Nat) : Rat) = (aadj.truncInt : Rat) := by
      rw [← Rat.intCast_natCast, Int.toNat_of_nonneg hL_nn]
    obtain ⟨rv', r', hlt, hr', hres⟩ := hbody_step aadj (if dsign then aadj else aadj.neg) ha_f ha_s ha_le66
      ⟨by rw [hz_eq]; omega, Or.inr ⟨by rw [hz_eq, hz_cast]; exact rl3_floor_lo ha_err.1 hL_hi,
        by rw [hz_eq, hz_cast]; exact Rat.le_trans hL_le ha_err.2⟩⟩
    refine ⟨rv', r', hlt, hr', ?_⟩
    rw [ite_eq_right hle2]; exact hres

end PyLean.Binary64
