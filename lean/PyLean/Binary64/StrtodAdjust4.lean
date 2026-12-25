import PyLean.Binary64.StrtodAdjust3

namespace PyLean.Binary64

open PyLean.Binary64 F64

/-! ## Isolated linear `Rat` helpers for `StrtodAdjust4` -/

private theorem rl4_abs_eq_pos {a b : Rat} (h : a < b) : Rat.abs (a - b) = b - a := by
  rw [abs_of_nonpos (by grind)]; grind
private theorem rl4_abs_eq_neg {a b : Rat} (h : b ≤ a) : Rat.abs (a - b) = a - b := by
  rw [abs_of_nonneg (by grind)]
private theorem rl4_abs_sub_comm {a b : Rat} : Rat.abs (a - b) = Rat.abs (b - a) := by
  unfold Rat.abs; split <;> split <;> grind
private theorem rl4_abs_triangle {a b c d e : Rat}
    (h1 : Rat.abs (a - b) ≤ d) (h2 : Rat.abs (b - c) ≤ e) : Rat.abs (a - c) ≤ d + e := by
  unfold Rat.abs at *; split at h1 <;> split at h2 <;> split <;> grind
private theorem rl4_abs_mul_pos {a p : Rat} (hp : 0 < p) : Rat.abs (a * p) = Rat.abs a * p := by
  unfold Rat.abs
  by_cases ha : 0 ≤ a
  · have h1 : 0 ≤ a * p := Rat.mul_nonneg ha (Rat.le_of_lt hp)
    rw [ite_eq_left h1, ite_eq_left ha]
  · have hlt : a < 0 := Rat.not_le.1 ha
    have h1 : ¬(0 ≤ a * p) := Rat.not_le.2 (by
      have hneg : 0 < -a := by grind
      have hpos : 0 < (-a) * p := Rat.mul_pos hneg hp
      have : (-a) * p = -(a * p) := by grind
      grind)
    rw [ite_eq_right h1, ite_eq_right ha]; grind
private theorem rl4_mid_closer {x a b c : Rat}
    (h1 : a < c) (h2 : c < b) (heq : Rat.abs (x - a) = Rat.abs (x - b)) :
    Rat.abs (x - c) < Rat.abs (x - a) := by
  unfold Rat.abs at *; split at heq <;> split at heq <;> split <;> grind
private theorem rl4_sub_le_abs {a b : Rat} : a - b ≤ Rat.abs (a - b) := by
  unfold Rat.abs; split <;> grind
private theorem rl4_ge_of_double_sub {a b c d : Rat} (h1 : c + c = d) (h2 : d ≤ a) (h3 : a - b ≤ c) : c ≤ b := by grind
private theorem rl4_mul4_65 {x : Rat} : 4 * x * 65 = 260 * x := by grind
private theorem rl4_mul4_2 {x : Rat} : 4 * x * 2 = 8 * x := by grind
private theorem rl4_one_le_prod {d c : Rat} (h1 : d * 2 ≤ c) (h2 : d * c ≤ d) : 1 ≤ (1 - d) * (1 + c) := by grind
private theorem rl4_one_sub_pos {d : Rat} (h : d < 1) : 0 < 1 - d := by grind
private theorem rl4_e_le_of_mul {a e b : Rat} (ha : 0 < a) (h1 : a * (2 * e) ≤ 2) (h2 : 1 ≤ a * b) : e ≤ b := by
  have h3 : a * e ≤ 1 := by
    have hmul : 2 * (a * e) = a * (2 * e) := by grind
    have hle2 : 2 * (a * e) ≤ 2 := by rw [hmul]; exact h1
    grind
  have h4 : a * e ≤ a * b := Rat.le_trans h3 h2
  have h5 := Rat.mul_le_mul_of_nonneg_left h4 (Rat.le_of_lt (rat_inv_pos ha))
  rwa [← Rat.mul_assoc, ← Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt ha), Rat.one_mul, Rat.one_mul] at h5
private theorem rl4_mul2_half {a e h : Rat} (hh : 2 * h = 1) : a * (2 * e) * h = a * e := by grind
private theorem rl4_err_band {a e d x : Rat} (hlo : (1 - d) * e ≤ a) (hhi : a ≤ (1 + d) * e) (hd : d * e ≤ x) :
    e - x ≤ a ∧ a ≤ e + x := by grind
private theorem rl4_le66 {e c : Rat} (h1 : e ≤ 65) (h2 : c ≤ 1) : e + c ≤ 66 := by grind
private theorem rl4_lt_add_of_lt_sub {p q r : Rat} (h1 : p < q - r) (h2 : 0 < r) : p < q + r := by grind
private theorem rl4_sub_lt_of_add_lt {p q r : Rat} (h1 : p + q < r) (h2 : 0 < q) : p - q < r := by grind
private theorem rl4_add_neg_mul {a b c : Rat} : a + -b * c = a - b * c := by grind
private theorem rl4_x_lo {m a u : Rat} (hm : ((2 ^ 52 : Nat) : Rat) ≤ m) (ha : a ≤ 66) (hu : 0 < u) :
    ((2 ^ 51 : Nat) : Rat) * u < m * u - a * u := by
  have h1 : ((2 ^ 51 : Nat) : Rat) < ((2 ^ 52 : Nat) : Rat) - 66 := by decide +kernel
  have h2 : ((2 ^ 51 : Nat) : Rat) < m - a := by grind
  have h3 := Rat.mul_lt_mul_of_pos_right h2 hu
  rwa [rat_sub_mul] at h3
private theorem rl4_x_hi_mid {m a u : Rat} (hm : m ≤ ((2 ^ 53 - 1 : Nat) : Rat)) (ha : a ≤ 66) (hu : 0 < u) :
    m * u + a * u < ((2 ^ 52 + 100 : Nat) : Rat) * (2 * u) := by
  have h1 : ((2 ^ 53 - 1 : Nat) : Rat) + 66 < ((2 ^ 52 + 100 : Nat) : Rat) * 2 := by decide +kernel
  have h2 : m + a < ((2 ^ 52 + 100 : Nat) : Rat) * 2 := by grind
  have h3 := Rat.mul_lt_mul_of_pos_right h2 hu
  rwa [Rat.add_mul, Rat.mul_assoc] at h3
private theorem rl4_x_hi_2045 {m a u : Rat} (hm : m ≤ ((2 ^ 53 - 1 : Nat) : Rat)) (ha : a ≤ 66) (hu : 0 < u) :
    m * u + a * u < ((2 ^ 53 - 1 : Nat) : Rat) * (2 * u) := by
  have h1 : ((2 ^ 53 - 1 : Nat) : Rat) + 66 < ((2 ^ 53 - 1 : Nat) : Rat) * 2 := by decide +kernel
  have h2 : m + a < ((2 ^ 53 - 1 : Nat) : Rat) * 2 := by grind
  have h3 := Rat.mul_lt_mul_of_pos_right h2 hu
  rwa [Rat.add_mul, Rat.mul_assoc] at h3
private theorem rl4_le_add_pos {a b : Rat} (h : 0 < b) : a < a + b := by grind
private theorem rl4_ge_of_round_up {x a b h u : Rat} (hb : a ≤ b) (h5 : h * u + h * u = u) (hu : 0 < u)
    (hnear : Rat.abs (x - b) ≤ Rat.abs (x - (a - u))) : a - h * u ≤ x := by
  unfold Rat.abs at hnear; split at hnear <;> split at hnear <;> grind
private theorem rl4_lt_of_round_dn {x a b h u : Rat} (hb : b ≤ a - u) (h5 : h * u + h * u = u) (hu : 0 < u)
    (hnear : Rat.abs (x - b) ≤ Rat.abs (x - a)) : x ≤ a - h * u := by
  unfold Rat.abs at hnear; split at hnear <;> split at hnear <;> grind
private theorem rl4_clamp_err {v bm h c u : Rat}
    (h1 : bm + h * u ≤ v + c * u) (h2 : v < bm + h * u) (hc : 0 < c) (hu : 0 < u) (hch : c < h) :
    Rat.abs (bm - v) ≤ h * u := by
  have hcu : 0 < c * u := Rat.mul_pos hc hu
  have hchu : c * u < h * u := Rat.mul_lt_mul_of_pos_right hch hu
  unfold Rat.abs; split <;> grind
private theorem rl4_step1_add_err {r v u h c : Rat}
    (hgt : h * u < v - r) (hle : v - r ≤ (1 + c) * u)
    (h5 : h * u + h * u = u) (hc : c ≤ h) (hu : 0 ≤ u) :
    Rat.abs ((r + u) - v) ≤ h * u := by
  have hcu : c * u ≤ h * u := Rat.mul_le_mul_of_nonneg_right hc hu
  have hle' : v - r ≤ u + c * u := by rwa [Rat.add_mul, Rat.one_mul] at hle
  unfold Rat.abs; split <;> grind
private theorem rl4_step1_sub_err {r v u h c : Rat}
    (hgt : h * u < r - v) (hle : r - v ≤ (1 + c) * u)
    (h5 : h * u + h * u = u) (hc : c ≤ h) (hu : 0 ≤ u) :
    Rat.abs ((r - u) - v) ≤ h * u := by
  have hcu : c * u ≤ h * u := Rat.mul_le_mul_of_nonneg_right hc hu
  have hle' : r - v ≤ u + c * u := by rwa [Rat.add_mul, Rat.one_mul] at hle
  unfold Rat.abs; split <;> grind
private theorem rl4_bndry_lt1_err {r v u h c : Rat}
    (hgt : h * u < r - v) (hle : r - v ≤ (h + c) * u) (hch : c ≤ h * h) (hu : 0 ≤ u) :
    Rat.abs ((r - h * u) - v) ≤ h * (h * u) := by
  have hcu : c * u ≤ h * (h * u) := by
    have := Rat.mul_le_mul_of_nonneg_right hch hu
    rwa [Rat.mul_assoc] at this
  have hle' : r - v ≤ h * u + c * u := by rwa [Rat.add_mul] at hle
  unfold Rat.abs; split <;> grind
private theorem rl4_abs_x_v_pos {r v a u e c : Rat}
    (he : v - r = e * u) (hlo : e - c ≤ a) (hhi : a ≤ e + c) (hu : 0 ≤ u) :
    Rat.abs ((r + a * u) - v) ≤ c * u := by
  have h1 : (r + a * u) - v = (a - e) * u := by grind
  rw [h1]; unfold Rat.abs; split
  · exact Rat.mul_le_mul_of_nonneg_right (by grind) hu
  · have : -((a - e) * u) = (e - a) * u := by grind
    rw [this]; exact Rat.mul_le_mul_of_nonneg_right (by grind) hu
private theorem rl4_abs_x_v_neg {r v a u e c : Rat}
    (he : r - v = e * u) (hlo : e - c ≤ a) (hhi : a ≤ e + c) (hu : 0 ≤ u) :
    Rat.abs ((r - a * u) - v) ≤ c * u := by
  have h1 : (r - a * u) - v = (e - a) * u := by grind
  rw [h1]; unfold Rat.abs; split
  · exact Rat.mul_le_mul_of_nonneg_right (by grind) hu
  · have : -((e - a) * u) = (a - e) * u := by grind
    rw [this]; exact Rat.mul_le_mul_of_nonneg_right (by grind) hu
private theorem rl4_abs_au_err {a e u c : Rat}
    (hlo : e - c ≤ a) (hhi : a ≤ e + c) (hu : 0 ≤ u) :
    Rat.abs (a * u - e * u) ≤ c * u := by
  have h1 : a * u - e * u = (a - e) * u := by grind
  rw [h1]; unfold Rat.abs; split
  · exact Rat.mul_le_mul_of_nonneg_right (by grind) hu
  · have : -((a - e) * u) = (e - a) * u := by grind
    rw [this]; exact Rat.mul_le_mul_of_nonneg_right (by grind) hu
private theorem rl4_half_add_small {h c u : Rat} (h1 : h + c ≤ mkRat 9 10) (hu : 0 ≤ u) :
    h * u + c * u ≤ mkRat 9 10 * u := by
  rw [← Rat.add_mul]; exact Rat.mul_le_mul_of_nonneg_right h1 hu
private theorem rl4_quarter_add_small {q c h u : Rat} (h1 : q + c ≤ h) (hu : 0 ≤ u) :
    q * u + c * u ≤ h * u := by
  rw [← Rat.add_mul]; exact Rat.mul_le_mul_of_nonneg_right h1 hu
private theorem rl4_pow2_gt_v {r x v q c : Rat}
    (hv_le : v ≤ r) (hxv : Rat.abs (x - v) ≤ c) (hq : 0 ≤ q)
    (hrx : x ≤ r → r - x ≤ q) : Rat.abs (r - v) ≤ q + c := by
  by_cases hxr : x ≤ r
  · have h1 := hrx hxr
    unfold Rat.abs at hxv ⊢; split at hxv <;> split <;> grind
  · unfold Rat.abs at hxv ⊢; split at hxv <;> split <;> grind
private theorem rl4_a0_lt2_of_r1 {a0 e d : Rat}
    (hhi : a0 ≤ (1 + d) * (2 * e)) (he0 : 0 ≤ e) (he : e ≤ mkRat 9 10) (hd : d ≤ mkRat 1 100) : a0 ≤ 2 := by
  have h2e : 2 * e ≤ 2 * mkRat 9 10 := by grind
  have h1d : 1 + d ≤ 1 + mkRat 1 100 := by grind
  have hnn1 : 0 ≤ 1 + mkRat 1 100 := by decide +kernel
  have hnn2 : 0 ≤ 2 * e := by grind
  have hprod : (1 + d) * (2 * e) ≤ (1 + mkRat 1 100) * (2 * mkRat 9 10) :=
    Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1d hnn2) (Rat.mul_le_mul_of_nonneg_left h2e hnn1)
  have h2 : (1 + mkRat 1 100) * (2 * mkRat 9 10) ≤ 2 := by decide +kernel
  exact Rat.le_trans (Rat.le_trans hhi hprod) h2
private theorem rl4_e_lt_half_add {e d c : Rat}
    (h1 : (1 - d) * (2 * e) ≤ 1) (h2 : 1 ≤ (1 - d) * (1 + 2 * c)) (hd : 0 < 1 - d) :
    e ≤ mkRat 1 2 + c := by
  have h3 : (1 - d) * e ≤ mkRat 1 2 := by
    have hm : 2 * ((1 - d) * e) = (1 - d) * (2 * e) := by grind
    have hle : 2 * ((1 - d) * e) ≤ 1 := by rw [hm]; exact h1
    have hhalf : (2 : Rat) * mkRat 1 2 = 1 := by decide +kernel
    grind
  have h4 : (1 - d) * e ≤ (1 - d) * (mkRat 1 2 + c) := by
    have hhalf : (2 : Rat) * mkRat 1 2 = 1 := by decide +kernel
    have hmul : (1 - d) * (mkRat 1 2 + c) = mkRat 1 2 * ((1 - d) * (1 + 2 * c)) := by grind
    rw [hmul]
    have h5 := Rat.mul_le_mul_of_nonneg_left h2 (by decide +kernel : (0 : Rat) ≤ mkRat 1 2)
    rw [Rat.mul_one] at h5
    exact Rat.le_trans h3 h5
  have h5 := Rat.mul_le_mul_of_nonneg_left h4 (Rat.le_of_lt (rat_inv_pos hd))
  rwa [← Rat.mul_assoc, ← Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hd), Rat.one_mul, Rat.one_mul] at h5
private theorem rl4_near_ge_pow2 {x r a u h : Rat}
    (h1 : r ≤ a - u) (h2 : a - h * u < x) (h5 : h * u + h * u = u) (hu : 0 < u)
    (hnear : Rat.abs (x - r) ≤ Rat.abs (x - a)) : False := by
  unfold Rat.abs at hnear; split at hnear <;> split at hnear <;> grind
private theorem rl4_ge_of_abs_le {x v c : Rat} (h : Rat.abs (x - v) ≤ c) : v - c ≤ x := by
  unfold Rat.abs at h; split at h <;> grind
private theorem rl4_le_of_abs_le {x v c : Rat} (h : Rat.abs (x - v) ≤ c) : x ≤ v + c := by
  unfold Rat.abs at h; split at h <;> grind
private theorem rl4_sub_gt_sub {a b c d : Rat} (h1 : c ≤ a) (h2 : b < d) : c - d < a - b := by grind
private theorem rl4_mul2_le_of_le {c u u' : Rat} (h1 : u ≤ 2 * u') (hc : 0 ≤ c) : c * u ≤ (2 * c) * u' := by
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 hc
  have h3 : c * (2 * u') = (2 * c) * u' := by grind
  rwa [h3] at h2
private theorem rl4_sub_lt_of_ge {a b c : Rat} (h : c ≤ b) : a - b ≤ a - c := by grind
private theorem rl4_add_lt_of_le {m a b c : Rat} (h1 : m ≤ b) (h2 : a ≤ 66) (h3 : b + 66 < c) : m + a < c := by grind
private theorem rl4_sub_double_add {a b c : Rat} (h : c + c = b) : a - b + c = a - c := by grind
private theorem rl4_sub_lt_self {a b : Rat} (h : 0 < b) : a - b < a := by grind
private theorem rl4_abs_sub_sub_self {a b : Rat} (h : 0 < b) : Rat.abs (a - b - a) = b := by
  unfold Rat.abs; split <;> grind
private theorem rl4_ge_sub_of_abs_le {a b c h : Rat} (h1 : h + h = b) (h2 : Rat.abs ((a - h) - c) ≤ h) : a - b ≤ c := by
  unfold Rat.abs at h2; split at h2 <;> grind
private theorem rl4_abs_tie_eq {a b h : Rat} (h1 : h + h = b) :
    Rat.abs ((a - h) - (a - b)) = Rat.abs ((a - h) - a) := by
  unfold Rat.abs; split <;> split <;> grind
private theorem rl4_ne_sub_pos {a b : Rat} (h : 0 < b) : a ≠ a - b := fun heq => by grind
private theorem rl4_not_double_sub_lt {a b c : Rat} (h1 : a = 2 * b) (h2 : c < b) : ¬(a - c < b) := by grind
private theorem rl4_not_gt_and_lt {a b c : Rat} (h1 : b < c - a) (h2 : c < a + b) : False := by grind
private theorem rl4_sub_lt_of_lt_sub_le {a b c x : Rat} (h1 : a - b ≤ x) (h2 : b < c) : a - c < x := by grind
private theorem rl4_sub_nonpos {a b : Rat} (h : a ≤ b) : a - b ≤ 0 := by grind
private theorem rl4_mul2_le_2mul {a b : Rat} (h : a ≤ b) : a * 2 ≤ 2 * b := by grind
private theorem rl4_sub_half_u {a u h : Rat} (h5 : h * u + h * u = u) : a * u - h * u = (2 * a - 1) * (h * u) := by grind
private theorem rl4_sub_u_half {a u h : Rat} (h5 : h * u + h * u = u) : a * u - u = (2 * a - 2) * (h * u) := by grind
private theorem rl4_add_le_of_le_right {a b c d : Rat} (h1 : b ≤ c) (h2 : a + c ≤ d) : a + b ≤ d := by grind
private theorem rl4_sub_le_of_le_sub {a b c x : Rat} (h1 : a ≤ b) (h2 : b - c ≤ x) : a - c ≤ x := by grind
private theorem rl4_quarter_plus_le {q c h : Rat} (h1 : c ≤ q) (h2 : q + q = h) : q + c ≤ h := by grind
private theorem rl4_add_self {a : Rat} : a + a = 2 * a := by grind
private theorem rl4_lt_or_gt {a b : Rat} (h : a ≠ b) : a < b ∨ b < a := by grind
private theorem rl4_sum53_neg {a b c d : Rat} : a * d + -b * (c * d) = (a - b * c) * d := by grind
private theorem rl4_sum53_pos {a b c d : Rat} : a * d + b * (c * d) = (a + b * c) * d := by grind

/-! ## `ofRat_scale_pw53`: exact scaling equivalence for `rv.bexp = 2046` -/

theorem ofRat_scale_pw53 {x : Rat} {rv2 : F64}
    (h2 : rv2 = ofRat (x * pw (-53))) (hf2 : rv2.isFinite = true) (hs2 : rv2.sign = false)
    (hb_lo : 1992 ≤ rv2.bexp) (hb_hi : rv2.bexp ≤ 1993)
    (hx_pos : 0 < x) (hx_ov : x < overflowLimit) :
    setWord0 rv2 (word0 rv2 + P * Exp_msk1) = ofRat x := by
  have hsh := setWord0_add53 hf2 hs2 (by omega) hb_hi
  dsimp only at hsh
  obtain ⟨rv', hrv'_def⟩ : ∃ z, z = setWord0 rv2 (word0 rv2 + P * Exp_msk1) := ⟨_, rfl⟩
  rw [← hrv'_def] at hsh ⊢
  have hrv'_m : rv'.mant = rv2.mant := by
    unfold F64.mant; rw [hsh.2.2.1, hsh.2.2.2.1, ite_eq_right (by omega), ite_eq_right (by omega)]
  obtain ⟨y, hy_def⟩ : ∃ z, z = ofRat x := ⟨_, rfl⟩
  rw [← hy_def]
  have hy_f : y.isFinite = true := by rw [hy_def]; exact (ofRat_isFinite x).2 (by rw [abs_of_nonneg (Rat.le_of_lt hx_pos)]; exact hx_ov)
  have hy_s : y.sign = false := by rw [hy_def]; exact ofRat_nonneg_sign_false (Rat.le_of_lt hx_pos)
  have hrv2_ge : pw 969 ≤ rv2.toRat := by
    have h := toRat_ge_of_bexp_ge hf2 hs2 (by omega) hb_lo
    rwa [show ((1992 : Nat) : Int) - 1023 = 969 by decide] at h
  have hx53_ge : pw 968 ≤ x * pw (-53) := by
    have hx53_ov : x * pw (-53) < overflowLimit := by
      have h1 := Rat.mul_lt_mul_of_pos_right hx_ov (pw_pos (-53))
      have h2' : overflowLimit * pw (-53) < overflowLimit := by
        have hlt1 : pw (-53) < 1 := by rw [← pw_zero]; exact pw_lt (by decide)
        have h3 := Rat.mul_lt_mul_of_pos_left hlt1 overflowLimit_pos
        rwa [Rat.mul_one] at h3
      exact rat_lt_trans h1 h2'
    have hne := (ofRat_near_err h2 hf2 hs2 (by omega) hx53_ov).1
    have hlsb_le : rv2.lsbExp ≤ 918 := by unfold F64.lsbExp; omega
    have hu_le : pw (-1) * pw rv2.lsbExp ≤ pw 968 := by rw [← pw_add]; exact pw_le (by omega)
    have h69 : pw 968 + pw 968 = pw 969 := by
      rw [rl4_add_self, ← pw_one, ← pw_add]; exact congrArg pw (by decide)
    exact rl4_ge_of_double_sub h69 hrv2_ge (Rat.le_trans (Rat.le_trans rl4_sub_le_abs hne) hu_le)
  have hx_ge : pw 1021 ≤ x := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hx53_ge (Rat.le_of_lt (pw_pos 53))
    rwa [Rat.mul_assoc, ← pw_add, ← pw_add, show (968 : Int) + 53 = 1021 by decide,
      show (-53 : Int) + 53 = 0 by decide, pw_zero, Rat.mul_one] at h1
  have hy_ge : pw 1021 ≤ y.toRat := by
    have hrep : Rep binary64 (pw 1021) :=
      ⟨2 ^ 52, 969, by decide, by decide, Or.inl (by
        rw [show ((2 ^ 52 : Nat) : Rat) = pw 52 by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast],
          ← pw_add]; exact congrArg pw (by decide))⟩
    rw [hy_def]; exact ofRat_ge_of_rep' hrep hx_ge (by rw [← hy_def]; exact hy_f)
  have hy_be : 2044 ≤ y.bexp := by
    apply Classical.byContradiction; intro hlt
    have h1 := toRat_lt_of_bexp_le (b := 2043) hy_f hy_s (by omega)
    rw [show ((2043 : Nat) : Int) - 1022 = 1021 by decide] at h1
    exact Rat.not_le.2 h1 hy_ge
  have hy1 := setWord0_sub53 hy_f hy_s (by omega)
  dsimp only at hy1
  obtain ⟨y1, hy1_def⟩ : ∃ z, z = setWord0 y (word0 y + 2 ^ 32 - P * Exp_msk1) := ⟨_, rfl⟩
  rw [← hy1_def] at hy1
  have hnear1 : Rat.abs (x * pw (-53) - rv2.toRat) ≤ Rat.abs (x * pw (-53) - y1.toRat) := by
    have h := ofRat_nearest (x * pw (-53)) (by rw [← h2]; exact hf2) hy1.1
    rwa [← h2] at h
  have hnear1' : Rat.abs (x - rv'.toRat) ≤ Rat.abs (x - y.toRat) := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hnear1 (Rat.le_of_lt (pw_pos 53))
    rw [← rl4_abs_mul_pos (pw_pos 53), ← rl4_abs_mul_pos (pw_pos 53),
      rat_sub_mul, rat_sub_mul, Rat.mul_assoc, ← pw_add, show (-53 : Int) + 53 = 0 by decide,
      pw_zero, Rat.mul_one, hy1.2.2.2.2, Rat.mul_assoc, ← pw_add, show (-53 : Int) + 53 = 0 by decide,
      pw_zero, Rat.mul_one] at h1
    rwa [hsh.2.2.2.2]
  have hnear2 : Rat.abs (x - y.toRat) ≤ Rat.abs (x - rv'.toRat) := by
    rw [hy_def]; exact ofRat_nearest x (by rw [← hy_def]; exact hy_f) hsh.1
  have heq_dist : Rat.abs (x - y.toRat) = Rat.abs (x - rv'.toRat) := Rat.le_antisymm hnear2 hnear1'
  have hval_eq : rv'.toRat = y.toRat := by
    apply Classical.byContradiction; intro hne
    have hy_ev : y.mant % 2 = 0 := by
      rw [hy_def]; exact ofRat_tie x (by rw [← hy_def]; exact hy_f) hsh.1 (by rwa [← hy_def]) (by rwa [← hy_def])
    have hrv2_ev : rv2.mant % 2 = 0 := by
      have heq53 : Rat.abs (x * pw (-53) - rv2.toRat) = Rat.abs (x * pw (-53) - y1.toRat) := by
        have h1 := congrArg (fun q => q * pw (-53)) heq_dist.symm
        rw [← rl4_abs_mul_pos (pw_pos (-53)), ← rl4_abs_mul_pos (pw_pos (-53)),
          rat_sub_mul, rat_sub_mul, hsh.2.2.2.2, Rat.mul_assoc, ← pw_add,
          show (53 : Int) + -53 = 0 by decide, pw_zero, Rat.mul_one, ← hy1.2.2.2.2] at h1
        exact h1
      have hne53 : y1.toRat ≠ rv2.toRat := by
        intro heq; apply hne
        rw [hsh.2.2.2.2, ← heq, hy1.2.2.2.2, Rat.mul_assoc, ← pw_add,
          show (-53 : Int) + 53 = 0 by decide, pw_zero, Rat.mul_one]
      have h := ofRat_tie (x * pw (-53)) (by rw [← h2]; exact hf2) hy1.1 (by rwa [← h2]) (by rwa [← h2])
      rwa [← h2] at h
    have hrv'_ev : rv'.mant % 2 = 0 := by rw [hrv'_m]; exact hrv2_ev
    have hbetween : ∀ (a b : F64), a.isFinite = true → b.isFinite = true → a.sign = false → b.sign = false →
        2 ≤ a.bexp → 2 ≤ b.bexp → a.mant % 2 = 0 → b.mant % 2 = 0 → a.toRat < b.toRat →
        ∃ c : Rat, Rep binary64 c ∧ a.toRat < c ∧ c < b.toRat := by
      intro a b haf hbf has hbs hab hbb haev hbev hlt
      have hal : a.lsbExp ≤ 971 := by have := bexp_lt_2047 haf; unfold F64.lsbExp; omega
      have ha_val : a.toRat = (a.mant : Rat) * pw a.lsbExp := by rw [toRat_of_finite haf, has, ite_eq_right (by decide)]
      have hb_val : b.toRat = (b.mant : Rat) * pw b.lsbExp := by rw [toRat_of_finite hbf, hbs, ite_eq_right (by decide)]
      have ham_lt := mant_lt a
      have ham_le : a.mant ≤ 2 ^ 53 - 2 := by omega
      have hrep : Rep binary64 (((a.mant + 1 : Nat) : Rat) * pw a.lsbExp) :=
        ⟨a.mant + 1, a.lsbExp, show a.mant + 1 < 2 ^ 53 by omega, by show (-1074 : Int) ≤ a.lsbExp; unfold F64.lsbExp; omega, Or.inl rfl⟩
      refine ⟨((a.mant + 1 : Nat) : Rat) * pw a.lsbExp, hrep, ?_, ?_⟩
      · rw [ha_val]; exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (by omega)) (pw_pos _)
      · by_cases hbe_eq : a.bexp = b.bexp
        · have hlsb_eq : a.lsbExp = b.lsbExp := by unfold F64.lsbExp; rw [hbe_eq]
          rw [hb_val, ← hlsb_eq]
          have hmlt : a.mant < b.mant := by
            rw [ha_val, hb_val, ← hlsb_eq] at hlt
            have h1 := Rat.mul_lt_mul_of_pos_right hlt (rat_inv_pos (pw_pos a.lsbExp))
            rw [Rat.mul_assoc, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos a.lsbExp)),
              Rat.mul_one, Rat.mul_one] at h1
            exact Rat.natCast_lt_natCast.1 h1
          exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (by omega)) (pw_pos _)
        · have hbe_lt : a.bexp < b.bexp := by
            apply Classical.byContradiction; intro hge
            have h1 := toRat_lt_of_bexp_le (b := b.bexp) hbf hbs (Nat.le_refl _)
            have h2 := toRat_ge_of_bexp_ge haf has (by omega) (show b.bexp + 1 ≤ a.bexp by omega)
            rw [show ((b.bexp + 1 : Nat) : Int) - 1023 = (b.bexp : Int) - 1022 by omega] at h2
            exact Rat.not_lt.2 (Rat.le_trans (Rat.le_of_lt h1) h2) hlt
          have h1 : ((a.mant + 1 : Nat) : Rat) * pw a.lsbExp < pw ((a.bexp : Int) - 1022) := by
            have h53 : pw ((a.bexp : Int) - 1022) = ((2 ^ 53 : Nat) : Rat) * pw a.lsbExp := by
              rw [← pw_natCast, ← pw_add]; exact congrArg pw (by unfold F64.lsbExp; omega)
            rw [h53]; exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (by omega)) (pw_pos _)
          have h2 : pw ((a.bexp : Int) - 1022) ≤ b.toRat := by
            have h := toRat_ge_of_bexp_ge hbf hbs (by omega) (show a.bexp + 1 ≤ b.bexp by omega)
            rwa [show ((a.bexp + 1 : Nat) : Int) - 1023 = (a.bexp : Int) - 1022 by omega] at h
          exact rat_lt_of_lt_of_le' h1 h2
    rcases rl4_lt_or_gt hne with hlt | hgt
    · obtain ⟨c, hrep, h1, h2⟩ := hbetween rv' y hsh.1 hy_f hsh.2.1 hy_s (by omega) (by omega) hrv'_ev hy_ev hlt
      have hmid := rl4_mid_closer h1 h2 heq_dist.symm
      rw [← heq_dist] at hmid
      exact Rat.not_le.2 hmid (by rw [hy_def]; exact ofRat_nearest_rep x (by rw [← hy_def]; exact hy_f) hrep)
    · obtain ⟨c, hrep, h1, h2⟩ := hbetween y rv' hy_f hsh.1 hy_s hsh.2.1 (by omega) (by omega) hy_ev hrv'_ev hgt
      have hmid := rl4_mid_closer h1 h2 heq_dist
      exact Rat.not_le.2 hmid (by rw [hy_def]; exact ofRat_nearest_rep x (by rw [← hy_def]; exact hy_f) hrep)
  apply toRat_inj hsh.1 hy_f
  · unfold F64.isZero; rw [Bool.and_eq_false_iff, beq_eq_false_iff_ne]; left; rw [hsh.2.2.1]; omega
  · exact hval_eq

/-! ## `adjustBody_normal_eval`: unified evaluator for `rv.bexp = 2046` and `rv.bexp ≠ 2046` -/

theorem adjustBody_normal_eval {rv : F64} {scale nd bcnd : Nat} {dsign : Bool} {aadj aadj1 : F64}
    (hv : ScaledValid rv scale) (hnorm : scale = 0 ∨ 107 ≤ rv.bexp)
    (hbe_lo : scale = 0 → 160 ≤ rv.bexp) (hbe_hi : scale = 106 → rv.bexp < 1000)
    (haf : aadj.isFinite = true) (has : aadj.sign = false)
    (ha_lo : pw (-1) ≤ aadj.toRat) (ha_le66 : aadj.toRat ≤ 66)
    (ha1_eq : aadj1 = if dsign then aadj else aadj.neg)
    (hnot_bm : dsign = true → rv ≠ mkWords Big0 Big1) :
    let u := pw rv.lsbExp
    let x := if dsign then rv.toRat + aadj.toRat * u else rv.toRat - aadj.toRat * u
    (0 < x ∧ pw ((rv.bexp : Int) - 1024) < x) ∧
    ((rv.bexp = 2046 ∧ scale = 0 ∧ dsign = true ∧ overflowLimit ≤ x ∧
        adjustBody rv scale nd bcnd dsign aadj aadj1 = .cont (mkWords Big0 Big1) bcnd) ∨
     (x < overflowLimit ∧
      let rv' := ofRat x
      rv'.isFinite = true ∧ rv'.sign = false ∧
      rv.bexp - 1 ≤ rv'.bexp ∧ rv'.bexp ≤ rv.bexp + 1 ∧
      adjustBody rv scale nd bcnd dsign aadj aadj1 =
        strtodFinishUp scale nd bcnd dsign rv' (word0 rv &&& Exp_mask) aadj)) := by
  intro u x
  have hbe107 : 107 ≤ rv.bexp := by
    rcases hnorm with rfl | h
    · have := hbe_lo rfl; omega
    · exact h
  have hbe_lt := bexp_lt_2047 hv.1
  have hu_pos : 0 < u := pw_pos rv.lsbExp
  have ha_pos : 0 < aadj.toRat := rat_lt_of_lt_of_le (pw_pos (-1)) ha_lo
  have hrv_val : rv.toRat = (rv.mant : Rat) * u := by
    rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
  have hm_lo : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
  have hm_hi : rv.mant ≤ 2 ^ 53 - 1 := Nat.le_sub_one_of_lt (mant_lt rv)
  have hx_gt : pw ((rv.bexp : Int) - 1024) < x := by
    have h51 : pw ((rv.bexp : Int) - 1024) = ((2 ^ 51 : Nat) : Rat) * u := by
      rw [← pw_natCast, ← pw_add]; exact congrArg pw (by unfold F64.lsbExp; omega)
    rw [h51]; dsimp only [x]
    cases dsign
    · simp only [Bool.false_eq_true, ↓reduceIte]
      rw [hrv_val]; exact rl4_x_lo (Rat.natCast_le_natCast.2 hm_lo) ha_le66 hu_pos
    · simp only [↓reduceIte]
      rw [hrv_val]
      exact rl4_lt_add_of_lt_sub (rl4_x_lo (Rat.natCast_le_natCast.2 hm_lo) ha_le66 hu_pos) (Rat.mul_pos ha_pos hu_pos)
  have hx_pos : 0 < x := rat_lt_trans (pw_pos _) hx_gt
  have ha_be : 1022 ≤ aadj.bexp ∧ aadj.bexp ≤ 1029 := by
    constructor
    · apply Classical.byContradiction; intro hlt
      have h1 := toRat_lt_of_bexp_le (b := 1021) haf has (by omega)
      rw [show ((1021 : Nat) : Int) - 1022 = -1 by decide] at h1
      exact Rat.not_le.2 h1 ha_lo
    · apply Classical.byContradiction; intro hgt
      have h1 := toRat_ge_of_bexp_ge haf has (by omega) (show 1030 ≤ aadj.bexp by omega)
      rw [show ((1030 : Nat) : Int) - 1023 = 7 by decide] at h1
      exact Rat.not_le.2 (rat_lt_of_le_of_lt ha_le66 (by decide +kernel)) h1
  have ha1_facts : aadj1.isFinite = true ∧ aadj1.bexp = aadj.bexp ∧
      aadj1.toRat = (if dsign then aadj.toRat else -aadj.toRat) := by
    rw [ha1_eq]; cases dsign
    · simp only [Bool.false_eq_true, ↓reduceIte]
      exact ⟨by rw [neg_isFinite]; exact haf, (neg_fields aadj).2.1, toRat_neg aadj⟩
    · rw [ite_eq_left rfl, ite_eq_left rfl]; exact ⟨haf, rfl, rfl⟩
  have hbe_bounds_of_x : x < overflowLimit →
      let rv' := ofRat x
      rv'.isFinite = true ∧ rv'.sign = false ∧ rv.bexp - 1 ≤ rv'.bexp ∧ rv'.bexp ≤ rv.bexp + 1 := by
    intro hx_ov rv'
    have hf' : rv'.isFinite = true := (ofRat_isFinite x).2 (by rw [abs_of_nonneg (Rat.le_of_lt hx_pos)]; exact hx_ov)
    have hs' : rv'.sign = false := ofRat_nonneg_sign_false (Rat.le_of_lt hx_pos)
    have hlo' : rv.bexp - 1 ≤ rv'.bexp := by
      apply Classical.byContradiction; intro hlt
      have hrep : Rep binary64 (pw ((rv.bexp : Int) - 1024)) :=
        ⟨2 ^ 52, (rv.bexp : Int) - 1076, by decide, by show (-1074 : Int) ≤ (rv.bexp : Int) - 1076; omega,
          Or.inl (by rw [← pw_natCast, ← pw_add]; exact congrArg pw (by omega))⟩
      have hge := ofRat_ge_of_rep' hrep (Rat.le_of_lt hx_gt) hf'
      have hlt' := toRat_lt_of_bexp_le (b := rv.bexp - 2) hf' hs' (by omega)
      rw [show ((rv.bexp - 2 : Nat) : Int) - 1022 = (rv.bexp : Int) - 1024 by omega] at hlt'
      exact Rat.not_le.2 hlt' hge
    have hhi' : rv'.bexp ≤ rv.bexp + 1 := by
      by_cases h2046 : rv.bexp = 2046
      · have := bexp_lt_2047 hf'; omega
      · apply Classical.byContradiction; intro hgt
        have h2u : pw (rv.lsbExp + 1) = 2 * u := by
          rw [← pw_one, ← pw_add]; exact congrArg pw (by omega)
        have hx_lt_mid : x < ((2 ^ 52 + 100 : Nat) : Rat) * pw (rv.lsbExp + 1) := by
          rw [h2u]; dsimp only [x]
          cases dsign
          · simp only [Bool.false_eq_true, ↓reduceIte]; rw [hrv_val]
            exact rl4_sub_lt_of_add_lt (rl4_x_hi_mid (Rat.natCast_le_natCast.2 hm_hi) ha_le66 hu_pos) (Rat.mul_pos ha_pos hu_pos)
          · simp only [↓reduceIte]; rw [hrv_val]
            exact rl4_x_hi_mid (Rat.natCast_le_natCast.2 hm_hi) ha_le66 hu_pos
        have hrep : Rep binary64 (((2 ^ 52 + 100 : Nat) : Rat) * pw (rv.lsbExp + 1)) :=
          ⟨2 ^ 52 + 100, rv.lsbExp + 1, by decide, by show (-1074 : Int) ≤ rv.lsbExp + 1; unfold F64.lsbExp; omega, Or.inl rfl⟩
        have hle := ofRat_le_of_rep' hrep (Rat.le_of_lt hx_lt_mid) hf'
        have hge := toRat_ge_of_bexp_ge hf' hs' (by omega) (show rv.bexp + 2 ≤ rv'.bexp by omega)
        rw [show ((rv.bexp + 2 : Nat) : Int) - 1023 = (rv.bexp : Int) - 1021 by omega] at hge
        have hmid_lt : ((2 ^ 52 + 100 : Nat) : Rat) * pw (rv.lsbExp + 1) < pw ((rv.bexp : Int) - 1021) := by
          have h53 : pw ((rv.bexp : Int) - 1021) = ((2 ^ 53 : Nat) : Rat) * pw (rv.lsbExp + 1) := by
            rw [← pw_natCast, ← pw_add]; exact congrArg pw (by unfold F64.lsbExp; omega)
          rw [h53]; exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (by decide)) (pw_pos _)
        exact Rat.not_lt.2 (Rat.le_trans hge hle) hmid_lt
    exact ⟨hf', hs', hlo', hhi'⟩
  refine ⟨⟨hx_pos, hx_gt⟩, ?_⟩
  by_cases h2046 : rv.bexp = 2046
  · -- `rv.bexp = 2046`, so `scale = 0`, `u = pw 971`, use `adjustBody_y2046`!
    have hsc0 : scale = 0 := by
      rcases hv.2.2 with ⟨h, _⟩ | ⟨h, _⟩
      · exact h
      · have := hbe_hi h; omega
    have hy_eq : (word0 rv &&& Exp_mask) = Exp_msk1 * (1024 + Bias - 1) := by
      rw [word0_exp_mask_eq hv.2.1, h2046]; decide
    have hrv1 := setWord0_sub53 hv.1 hv.2.1 (by omega)
    dsimp only at hrv1
    obtain ⟨rv1, hrv1_def⟩ : ∃ z, z = setWord0 rv (word0 rv + 2 ^ 32 - P * Exp_msk1) := ⟨_, rfl⟩
    rw [← hrv1_def] at hrv1
    have hrv1_be : rv1.bexp = 1993 := by rw [hrv1.2.2.1, h2046]
    have hulp1 := ulpD_spec_of_normal hrv1.1 hrv1.2.1 (by omega)
    have hulp1_val : (ulpD rv1).toRat = pw 918 := by
      rw [hulp1.2.2]; unfold F64.lsbExp; rw [hrv1_be]; exact congrArg pw (by decide)
    have hadj1 := mul_pow2_exact ha1_facts.1 hulp1.1 hulp1.2.1 hulp1_val
      (by unfold F64.lsbExp; rw [ha1_facts.2.1]; omega)
      (by rw [ha1_facts.2.1]; omega)
      (by rw [ha1_facts.2.1]; omega)
    obtain ⟨rv2, hrv2_def⟩ : ∃ z, z = F64.add rv1 (F64.mul aadj1 (ulpD rv1)) := ⟨_, rfl⟩
    have hlsb971 : rv.lsbExp = 971 := by unfold F64.lsbExp; rw [h2046]; decide
    have hsum53 : rv1.toRat + (F64.mul aadj1 (ulpD rv1)).toRat = x * pw (-53) := by
      dsimp only [x, u]
      rw [hrv1.2.2.2.2, hadj1.2.2, ha1_facts.2.2, hlsb971]
      have h918 : pw 918 = pw 971 * pw (-53) := by rw [← pw_add]; exact congrArg pw (by decide)
      cases dsign
      · simp only [Bool.false_eq_true, ↓reduceIte]
        rw [h918]; exact rl4_sum53_neg
      · simp only [↓reduceIte]
        rw [h918]; exact rl4_sum53_pos
    have hx53_pos : 0 < x * pw (-53) := Rat.mul_pos hx_pos (pw_pos (-53))
    have hrv2_eq : rv2 = ofRat (x * pw (-53)) := by
      rw [hrv2_def, add_of_finite hrv1.1 hadj1.1, hsum53, ite_eq_right (Rat.ne_of_gt hx53_pos)]
    have hx53_lt_ov : x * pw (-53) < overflowLimit := by
      have hx_lt1025 : x < pw 1025 := by
        have h1025 : pw 1025 = ((2 ^ 54 : Nat) : Rat) * u := by
          rw [← pw_natCast, ← pw_add]; exact congrArg pw (by rw [hlsb971]; decide)
        rw [h1025]; dsimp only [x]
        have h2' : ((2 ^ 53 - 1 : Nat) : Rat) + 66 < ((2 ^ 54 : Nat) : Rat) := by decide +kernel
        have hm' : (rv.mant : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := Rat.natCast_le_natCast.2 hm_hi
        have h3 : (rv.mant : Rat) + aadj.toRat < ((2 ^ 54 : Nat) : Rat) :=
          rl4_add_lt_of_le hm' ha_le66 h2'
        have h4 := Rat.mul_lt_mul_of_pos_right h3 hu_pos
        rw [Rat.add_mul, ← hrv_val] at h4
        cases dsign
        · simp only [Bool.false_eq_true, ↓reduceIte]
          exact rl4_sub_lt_of_add_lt h4 (Rat.mul_pos ha_pos hu_pos)
        · simp only [↓reduceIte]; exact h4
      have h972 : x * pw (-53) < pw 972 := by
        have h := Rat.mul_lt_mul_of_pos_right hx_lt1025 (pw_pos (-53))
        rwa [← pw_add, show (1025 : Int) + -53 = 972 by decide] at h
      have hlt_ov : pw 972 < overflowLimit := by
        rw [overflowLimit_eq_bigMax_add, bigMax_ext.2.2.2.2.1]
        have hlt : (2 : Rat) < ((2 ^ 53 - 1 : Nat) : Rat) := by decide +kernel
        have h2 := Rat.mul_lt_mul_of_pos_right hlt (pw_pos 971)
        rw [← pw_one, ← pw_add, show (1 : Int) + 971 = 972 by decide] at h2
        exact rat_lt_trans h2 (rl4_le_add_pos (Rat.mul_pos (pw_pos (-1)) (pw_pos 971)))
      exact rat_lt_trans h972 hlt_ov
    have hrv2_f : rv2.isFinite = true := by
      rw [hrv2_eq]; exact (ofRat_isFinite _).2 (by rw [abs_of_nonneg (Rat.le_of_lt hx53_pos)]; exact hx53_lt_ov)
    have hrv2_s : rv2.sign = false := by rw [hrv2_eq]; exact ofRat_nonneg_sign_false (Rat.le_of_lt hx53_pos)
    have hbody_2046 := adjustBody_y2046 rv scale nd bcnd dsign aadj aadj1 hy_eq
    dsimp only at hbody_2046
    rw [← hrv1_def, ← hrv2_def] at hbody_2046
    by_cases hov : Exp_msk1 * (1024 + Bias - P) ≤ (word0 rv2 &&& Exp_mask)
    · -- Overflow clamp branch!
      have hrv2_be : 1994 ≤ rv2.bexp := by
        rw [word0_exp_mask_eq hrv2_s, show Exp_msk1 = 2 ^ 20 by decide, show Bias = 1023 by rfl, show P = 53 by rfl] at hov; omega
      have hrv2_ge : pw 971 ≤ rv2.toRat := by
        have h := toRat_ge_of_bexp_ge hrv2_f hrv2_s (by omega) hrv2_be
        rwa [show ((1994 : Nat) : Int) - 1023 = 971 by decide] at h
      have hbm53_val : (pw 971 - pw 918 : Rat) = ((2 ^ 53 - 1 : Nat) : Rat) * pw 918 := by
        have h3 : ((2 ^ 53 - 1 : Nat) : Rat) = pw 53 - 1 := by
          rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
        rw [h3, rat_sub_mul, Rat.one_mul, ← pw_add, show (53 : Int) + 918 = 971 by decide]
      have hbm53_rep : Rep binary64 (pw 971 - pw 918) := ⟨2 ^ 53 - 1, 918, by decide, by decide, Or.inl hbm53_val⟩
      have hnear := ofRat_nearest_rep (x * pw (-53)) (by rw [← hrv2_eq]; exact hrv2_f) hbm53_rep
      rw [← hrv2_eq] at hnear
      have hhalf918 : pw (-1) * pw 918 + pw (-1) * pw 918 = pw 918 := by
        rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
      have hx53_ge_ov : pw 971 - pw (-1) * pw 918 ≤ x * pw (-53) :=
        rl4_ge_of_round_up hrv2_ge hhalf918 (pw_pos 918) hnear
      have hx_ge_ov : overflowLimit ≤ x := by
        have h1 := Rat.mul_le_mul_of_nonneg_right hx53_ge_ov (Rat.le_of_lt (pw_pos 53))
        rw [rat_sub_mul, Rat.mul_assoc x, ← pw_add (-53) 53, show (-53 : Int) + 53 = 0 by decide, pw_zero, Rat.mul_one,
          Rat.mul_assoc (pw (-1)), ← pw_add 918 53, show (918 : Int) + 53 = 971 by decide,
          ← pw_add 971 53, show (971 : Int) + 53 = 1024 by decide] at h1
        have hov_eq : overflowLimit = pw 1024 - pw (-1) * pw 971 := by
          rw [overflowLimit_eq_bigMax_add, bigMax_ext.2.2.2.2.1]
          have h3 : ((2 ^ 53 - 1 : Nat) : Rat) = pw 53 - 1 := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
          rw [h3, rat_sub_mul, Rat.one_mul, ← pw_add, show (53 : Int) + 971 = 1024 by decide]
          have h5 : pw (-1) * pw 971 + pw (-1) * pw 971 = pw 971 := by
            rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
          exact rl4_sub_double_add h5
        rwa [← hov_eq] at h1
      have hds_true : dsign = true := by
        cases hds : dsign
        · exfalso
          have hx_le : x < overflowLimit := by
            dsimp only [x]; rw [hds]; simp only [Bool.false_eq_true, ↓reduceIte]
            have hrv_le_bm : rv.toRat ≤ (mkWords Big0 Big1).toRat := by
              rw [hrv_val]; dsimp only [u]; rw [hlsb971, bigMax_ext.2.2.2.2.1]
              exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm_hi) (Rat.le_of_lt (pw_pos 971))
            have hbm_lt : (mkWords Big0 Big1).toRat < overflowLimit := by
              rw [overflowLimit_eq_bigMax_add]; exact rl4_le_add_pos (Rat.mul_pos (pw_pos (-1)) (pw_pos 971))
            have hsub : rv.toRat - aadj.toRat * u < rv.toRat := rl4_sub_lt_self (Rat.mul_pos ha_pos hu_pos)
            exact rat_lt_trans (rat_lt_of_lt_of_le hsub hrv_le_bm) hbm_lt
          exact Rat.not_le.2 hx_le hx_ge_ov
        · rfl
      have hnot_bm_cond : (word0 rv == Big0 && word1 rv == Big1) = false := by
        rw [Bool.and_eq_false_iff, beq_eq_false_iff_ne, beq_eq_false_iff_ne]
        apply Classical.byContradiction; intro hboth
        have h1 : word0 rv = Big0 ∧ word1 rv = Big1 :=
          ⟨Classical.byContradiction (fun h => hboth (Or.inl h)), Classical.byContradiction (fun h => hboth (Or.inr h))⟩
        apply hnot_bm hds_true; apply F64.ext
        have h3 : rv.bits = word0 rv * 2 ^ 32 + word1 rv := by unfold word0 word1; omega
        have h4 : (mkWords Big0 Big1).bits = Big0 * 2 ^ 32 + Big1 := by decide +kernel
        rw [h3, h4, h1.1, h1.2]
      left; refine ⟨h2046, hsc0, hds_true, hx_ge_ov, ?_⟩
      rw [hbody_2046, ite_eq_left hov, ite_eq_right (by rw [hnot_bm_cond]; decide)]
    · -- `rv2.bexp ≤ 1993`: `setWord0 rv2 (+53) = ofRat x`!
      have hrv2_be_hi : rv2.bexp ≤ 1993 := by
        apply Classical.byContradiction; intro hgt; apply hov
        rw [word0_exp_mask_eq hrv2_s, show Exp_msk1 = 2 ^ 20 by decide, show Bias = 1023 by rfl, show P = 53 by rfl]; omega
      have hrv2_be_lo : 1992 ≤ rv2.bexp := by
        have hx53_gt : pw 969 < x * pw (-53) := by
          have h1 := Rat.mul_lt_mul_of_pos_right hx_gt (pw_pos (-53))
          rwa [← pw_add, show ((rv.bexp : Int) - 1024) + -53 = 969 by omega] at h1
        have hrep : Rep binary64 (pw 969) :=
          ⟨2 ^ 52, 917, by decide, by decide, Or.inl (by
            rw [show ((2 ^ 52 : Nat) : Rat) = pw 52 by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast],
              ← pw_add]; exact congrArg pw (by decide))⟩
        have hge : pw 969 ≤ rv2.toRat := by rw [hrv2_eq]; exact ofRat_ge_of_rep' hrep (Rat.le_of_lt hx53_gt) (by rw [← hrv2_eq]; exact hrv2_f)
        apply Classical.byContradiction; intro hlt
        have hlt' := toRat_lt_of_bexp_le (b := 1991) hrv2_f hrv2_s (by omega)
        rw [show ((1991 : Nat) : Int) - 1022 = 969 by decide] at hlt'
        exact Rat.not_le.2 hlt' hge
      -- Since `rv2.bexp ≤ 1993`, `x < overflowLimit` (strictly! Because `overflowLimit * pw (-53)` is a tie to even = `pw 971`, which has `bexp = 1994`)!
      have hx_lt_ov : x < overflowLimit := by
        apply Classical.byContradiction; intro hge_ov
        have hx_ge_ov : overflowLimit ≤ x := Rat.not_lt.1 hge_ov
        have hx53_ge_ov : pw 971 - pw (-1) * pw 918 ≤ x * pw (-53) := by
          have h1 := Rat.mul_le_mul_of_nonneg_right hx_ge_ov (Rat.le_of_lt (pw_pos (-53)))
          rw [overflowLimit_eq_bigMax_add, bigMax_ext.2.2.2.2.1, Rat.add_mul,
            Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (971 : Int) + -53 = 918 by decide] at h1
          have h2 : ((2 ^ 53 - 1 : Nat) : Rat) * pw 918 + pw (-1) * pw 918 = pw 971 - pw (-1) * pw 918 := by
            have h3 : ((2 ^ 53 - 1 : Nat) : Rat) = pw 53 - 1 := by
              rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
            rw [h3, rat_sub_mul, Rat.one_mul, ← pw_add, show (53 : Int) + 918 = 971 by decide]
            have h5 : pw (-1) * pw 918 + pw (-1) * pw 918 = pw 918 := by
              rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
            exact rl4_sub_double_add h5
          rwa [h2] at h1
        have hrep971 : Rep binary64 (pw 971) := ⟨1, 971, by decide, by decide, Or.inl (by rw [show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul])⟩
        have hnear := ofRat_nearest_rep (x * pw (-53)) (by rw [← hrv2_eq]; exact hrv2_f) hrep971
        rw [← hrv2_eq] at hnear
        have hbm53_val : (pw 971 - pw 918 : Rat) = ((2 ^ 53 - 1 : Nat) : Rat) * pw 918 := by
          have h3 : ((2 ^ 53 - 1 : Nat) : Rat) = pw 53 - 1 := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
          rw [h3, rat_sub_mul, Rat.one_mul, ← pw_add, show (53 : Int) + 918 = 971 by decide]
        have hrv2_le : rv2.toRat ≤ pw 971 - pw 918 := by
          rw [toRat_of_finite hrv2_f, hrv2_s, ite_eq_right (by decide), hbm53_val]
          have hm : rv2.mant ≤ 2 ^ 53 - 1 := Nat.le_sub_one_of_lt (mant_lt rv2)
          have hl : rv2.lsbExp ≤ 918 := by unfold F64.lsbExp; omega
          have hnn : (0 : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := Rat.natCast_le_natCast.2 (Nat.zero_le _)
          exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _)))
            (Rat.mul_le_mul_of_nonneg_left (pw_le hl) hnn)
        have hhalf918 : pw (-1) * pw 918 + pw (-1) * pw 918 = pw 918 := by
          rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
        have hx53_le_ov : x * pw (-53) ≤ pw 971 - pw (-1) * pw 918 :=
          rl4_lt_of_round_dn hrv2_le hhalf918 (pw_pos 918) hnear
        have hx53_eq_ov : x * pw (-53) = pw 971 - pw (-1) * pw 918 := Rat.le_antisymm hx53_le_ov hx53_ge_ov
        -- Exact tie! Then `rv2.toRat` must equal `pw 971 - pw 918` (odd mantissa `2^53 - 1`), contradicting `ofRat_tie`!
        have hrv2_eq_bm53 : rv2.toRat = pw 971 - pw 918 := by
          apply Rat.le_antisymm hrv2_le
          rw [hx53_eq_ov] at hnear
          have hdist : Rat.abs ((pw 971 - pw (-1) * pw 918) - pw 971) = pw (-1) * pw 918 :=
            rl4_abs_sub_sub_self (Rat.mul_pos (pw_pos (-1)) (pw_pos 918))
          rw [hdist] at hnear
          exact rl4_ge_sub_of_abs_le hhalf918 hnear
        have hf971 : (ofRat (pw 971)).isFinite = true := (ofRat_isFinite _).2 (by
          rw [abs_of_nonneg (Rat.le_of_lt (pw_pos 971))]
          rw [overflowLimit_eq_bigMax_add, bigMax_ext.2.2.2.2.1]
          have h1 : (1 : Rat) < ((2 ^ 53 - 1 : Nat) : Rat) := by decide +kernel
          have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos 971)
          rw [Rat.one_mul] at h2
          exact rat_lt_trans h2 (rl4_le_add_pos (Rat.mul_pos (pw_pos (-1)) (pw_pos 971))))
        have hv971 : (ofRat (pw 971)).toRat = pw 971 := ofRat_exact hrep971 ((ofRat_isFinite _).1 hf971)
        have htie := ofRat_tie (x * pw (-53)) (by rw [← hrv2_eq]; exact hrv2_f) hf971
          (by rw [← hrv2_eq, hx53_eq_ov, hrv2_eq_bm53, hv971]; exact rl4_abs_tie_eq hhalf918)
          (by rw [← hrv2_eq, hv971, hrv2_eq_bm53]; exact rl4_ne_sub_pos (pw_pos 918))
        rw [← hrv2_eq] at htie
        -- Yet `rv2.toRat = (2^53 - 1) * pw 918` forces `rv2.bexp = 1993` and `rv2.mant = 2^53 - 1` (odd)!
        have hrv2_be93 : rv2.bexp = 1993 := by
          apply Classical.byContradiction; intro hne
          have hlt := toRat_lt_of_bexp_le (b := 1992) hrv2_f hrv2_s (by omega)
          rw [show ((1992 : Nat) : Int) - 1022 = 970 by decide, hrv2_eq_bm53] at hlt
          have h971 : pw 971 = 2 * pw 970 := by rw [← pw_one, ← pw_add]; exact congrArg pw (by decide)
          have h918 : pw 918 < pw 970 := pw_lt (by decide)
          exact rl4_not_double_sub_lt h971 h918 hlt
        have hrv2_m : rv2.mant = 2 ^ 53 - 1 := by
          have hv := toRat_of_finite hrv2_f
          rw [hrv2_eq_bm53, hbm53_val, hrv2_s, ite_eq_right (by decide)] at hv
          have hl : rv2.lsbExp = 918 := by unfold F64.lsbExp; rw [hrv2_be93]; decide
          rw [hl] at hv
          have h1 := congrArg (fun q => q * (pw 918)⁻¹) hv
          rw [Rat.mul_assoc, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt (pw_pos 918)),
            Rat.mul_one, Rat.mul_one] at h1
          exact (Rat.natCast_inj.1 h1).symm
        rw [hrv2_m] at htie; revert htie; decide
      have hsc_eq := ofRat_scale_pw53 hrv2_eq hrv2_f hrv2_s hrv2_be_lo hrv2_be_hi hx_pos hx_lt_ov
      have hb := hbe_bounds_of_x hx_lt_ov
      dsimp only at hb
      right; refine ⟨hx_lt_ov, hb.1, hb.2.1, hb.2.2.1, hb.2.2.2, ?_⟩
      rw [hbody_2046, ite_eq_right hov]
      exact congrArg (fun z => strtodFinishUp scale nd bcnd dsign z (word0 rv &&& Exp_mask) aadj) hsc_eq
  · -- `rv.bexp ≠ 2046`: `rv.bexp ≤ 2045`, `x < overflowLimit` ALWAYS, use `adjustBody_normal_ne2046`!
    have hbe_le2045 : rv.bexp ≤ 2045 := by omega
    have hx_lt_ov : x < overflowLimit := by
      have h2u : 2 * u ≤ pw 971 := by
        rw [← pw_one, ← pw_add]; exact pw_le (by unfold F64.lsbExp; omega)
      have h1 : x < ((2 ^ 53 - 1 : Nat) : Rat) * (2 * u) := by
        dsimp only [x]
        cases dsign
        · simp only [Bool.false_eq_true, ↓reduceIte]; rw [hrv_val]
          exact rl4_sub_lt_of_add_lt (rl4_x_hi_2045 (Rat.natCast_le_natCast.2 hm_hi) ha_le66 hu_pos) (Rat.mul_pos ha_pos hu_pos)
        · simp only [↓reduceIte]; rw [hrv_val]
          exact rl4_x_hi_2045 (Rat.natCast_le_natCast.2 hm_hi) ha_le66 hu_pos
      have h2 : ((2 ^ 53 - 1 : Nat) : Rat) * (2 * u) ≤ (mkWords Big0 Big1).toRat := by
        rw [bigMax_ext.2.2.2.2.1]
        exact Rat.mul_le_mul_of_nonneg_left h2u (Rat.natCast_le_natCast.2 (Nat.zero_le _))
      have h3 : (mkWords Big0 Big1).toRat < overflowLimit := by
        rw [overflowLimit_eq_bigMax_add]; exact rl4_le_add_pos (Rat.mul_pos (pw_pos (-1)) (pw_pos 971))
      exact rat_lt_trans (rat_lt_of_lt_of_le h1 h2) h3
    have hulp := ulpD_spec_of_normal hv.1 hv.2.1 (by omega)
    have hadj := mul_pow2_exact ha1_facts.1 hulp.1 hulp.2.1 hulp.2.2
      (by unfold F64.lsbExp; rw [ha1_facts.2.1]; omega)
      (by unfold F64.lsbExp; rw [ha1_facts.2.1]; omega)
      (by rw [ha1_facts.2.1]; omega)
    have hadd_eq : F64.add rv (F64.mul aadj1 (ulpD rv)) = ofRat x := by
      rw [add_of_finite hv.1 hadj.1, hadj.2.2, ha1_facts.2.2]
      have hsum : rv.toRat + (if dsign then aadj.toRat else -aadj.toRat) * pw rv.lsbExp = x := by
        dsimp only [x, u]; cases dsign
        · simp only [Bool.false_eq_true, ↓reduceIte]; exact rl4_add_neg_mul
        · simp only [↓reduceIte]
      rw [hsum, ite_eq_right (Rat.ne_of_gt hx_pos)]
    have hb := hbe_bounds_of_x hx_lt_ov
    dsimp only at hb
    right; refine ⟨hx_lt_ov, hb.1, hb.2.1, hb.2.2.1, hb.2.2.2, ?_⟩
    rw [adjustBody_normal_ne2046 hv.2.1 h2046 hnorm]
    exact congrArg (fun z => strtodFinishUp scale nd bcnd dsign z (word0 rv &&& Exp_mask) aadj) hadd_eq

/-! ## `adjust_normal_spec`: non-sub106 adjustment step (`scale = 0 ∨ 107 ≤ rv.bexp`) -/

theorem adjust_normal_spec {rv : F64} {scale nd bcnd r : Nat} {dsign : Bool} {delta bs : Bigint} {V V_t : Rat}
    (hlp : LoopPre V_t scale) (hVt_lt_ov : V_t < overflowLimit)
    (hmode : (bcnd = nd ∧ V = V_t) ∨ (nd < bcnd ∧ 0 < V - V_t ∧ V - V_t < pw (-56) * V_t))
    (hrank : LoopRank rv V_t scale r) (hnorm : scale = 0 ∨ 107 ≤ rv.bexp)
    (hgt : pw (-1) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int)))
    (hbs_n : Normal bs) (hdelta_n : Normal delta) (hbs_pos : 0 < bs.val)
    (hratio : (delta.val : Rat) / (bs.val : Rat) = 2 * Rat.abs (rv.toRat - V_t * pw (scale : Int)) / (sulp rv scale).toRat)
    (hdsign : dsign = true ↔ rv.toRat < V_t * pw (scale : Int)) :
    StepDone scale nd V (adjustStep rv scale nd bcnd dsign delta bs) ∨
    ∃ (rv' : F64) (r' : Nat), r' < r ∧ LoopRank rv' V_t scale r' ∧
      adjustStep rv scale nd bcnd dsign delta bs = .cont rv' bcnd := by
  have hr1 : 1 ≤ r := loopRank_ge1_of_gt hrank hgt
  have hv : ScaledValid rv scale := hrank.1
  have hE_le65_raw := loopRank_err_le65 hrank
  have hbe_bnds := bexp_bounds_of_loopPre hv hlp hE_le65_raw
  have hbe107 : 107 ≤ rv.bexp := by
    rcases hnorm with rfl | h
    · have := hbe_bnds.1 rfl; omega
    · exact h
  have hbe_lt := bexp_lt_2047 hv.1
  have hsc_cases : scale = 0 ∨ scale = 106 := by rcases hv.2.2 with ⟨h, _⟩ | ⟨h, _⟩; exact Or.inl h; exact Or.inr h
  have hsu : (sulp rv scale).toRat = pw rv.lsbExp :=
    sulp_toRat_of_normal hv.1 hv.2.1 (by omega) (by rcases hsc_cases with rfl | rfl; exact Or.inl rfl; rcases hnorm with h | h; omega; exact Or.inr ⟨rfl, h⟩)
  -- Key consequence of `SubGuard`: if `scale = 106`, then `pw (-916) ≤ V_t * pw 106`!
  have h106_ge916 : scale = 106 → pw (-916) ≤ V_t * pw 106 := by
    intro hsc; subst hsc
    exact sub106_or_ge_pw916 hv hrank.2.1 hbe107 (by rwa [show ((106 : Nat) : Int) = 106 from rfl] at hgt)
  -- Hence `SubGuard rv' V_t scale` is ALWAYS vacuous for ANY `rv'`!
  have hsg_any : ∀ rv' : F64, SubGuard rv' V_t scale := by
    intro rv' hsc
    have hge := h106_ge916 hsc
    refine ⟨fun hlt => absurd hlt (Rat.not_lt.2 hge), fun hlt => ?_⟩
    exfalso; apply Rat.not_lt.2 hge
    exact rat_lt_trans hlt (rl4_sub_lt_self (pw_pos (-969)))
  let u := pw rv.lsbExp
  let VtS := V_t * pw (scale : Int)
  let E := Rat.abs (rv.toRat - VtS) / u
  have hu_pos : 0 < u := pw_pos rv.lsbExp
  have hrv_val : rv.toRat = (rv.mant : Rat) * u := by
    rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
  rw [hsu] at hE_le65_raw hgt hratio
  have hE_gt_half : pw (-1) < E := by
    dsimp only [E, VtS, u]; rw [Rat.div_def]
    have h1 := Rat.mul_lt_mul_of_pos_right hgt (rat_inv_pos hu_pos)
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hu_pos), Rat.mul_one] at h1
  have hE_le65 : E ≤ 65 := by
    dsimp only [E, VtS, u]; rw [Rat.div_def]
    have h1 := Rat.mul_le_mul_of_nonneg_right hE_le65_raw (Rat.le_of_lt (rat_inv_pos hu_pos))
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hu_pos), Rat.mul_one] at h1
  have hE_pos : 0 < E := rat_lt_trans (pw_pos (-1)) hE_gt_half
  have hq_eq : (delta.val : Rat) / (bs.val : Rat) = 2 * E := by
    dsimp only [E, VtS, u]; rw [hratio, Rat.div_def, Rat.div_def, Rat.mul_assoc]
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
    (rat_lt_of_le_of_lt hq_le130 (rat_lt_trans (by decide +kernel : (130 : Rat) < pw 8) (pw_lt (by decide))))
  have hrr := ratio_rel_err hdelta_n hbs_n hanz (Nat.ne_of_gt hbs_pos) hwds.1 hwds.2
  dsimp only at hrr
  obtain ⟨ha0_f, ha0_s, ha0_lo, ha0_hi⟩ := hrr
  have hd2_facts : d2.isFinite = true ∧ d2.sign = false ∧ d2.toRat = 2 := by decide +kernel
  have hd1_facts : d1.isFinite = true ∧ d1.sign = false ∧ d1.toRat = 1 ∧ d1.bexp = 1023 := by decide +kernel
  have hhalf_f : dHalf.isFinite = true ∧ dHalf.sign = false ∧ dHalf.toRat = pw (-1) :=
    ⟨dHalf_facts.1, dHalf_facts.2.1, dHalf_facts.2.2⟩
  have hdm1_eq : dm1 = d1.neg := by decide +kernel
  have h465 : 4 * pw (-52) * 65 ≤ pw (-43) := by
    rw [rl4_mul4_65]
    have h2 := Rat.mul_le_mul_of_nonneg_right (show (260 : Rat) ≤ pw 9 by decide +kernel) (Rat.le_of_lt (pw_pos (-52)))
    rwa [← pw_add, show (9 : Int) + -52 = -43 by decide] at h2
  -- When `dsign = true`, `rv ≠ BigMax` (since `V_t < overflowLimit` and `0.5 * u < V_t - rv`)!
  have hnot_bm : dsign = true → rv ≠ mkWords Big0 Big1 := by
    intro hds hbm
    have hlt := hdsign.1 hds
    rcases hsc_cases with rfl | rfl
    · have hbe2046 : rv.bexp = 2046 := by rw [hbm]; exact bigMax_ext.2.2.1
      have hlsb971 : rv.lsbExp = 971 := by unfold F64.lsbExp; rw [hbe2046]; decide
      rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at hlt hgt
      rw [rl4_abs_eq_pos hlt, hlsb971, hbm] at hgt
      rw [overflowLimit_eq_bigMax_add] at hVt_lt_ov
      exact rl4_not_gt_and_lt hgt hVt_lt_ov
    · have := hbe_bnds.2 rfl; rw [hbm, bigMax_ext.2.2.1] at this; omega
  -- Helper: `rv'` with `rv'.isFinite`, `rv'.sign = false`, `rv.bexp - 1 ≤ rv'.bexp ≤ rv.bexp + 1`,
  -- and `(scale = 106 → 107 ≤ rv'.bexp)` satisfies `ScaledValid rv' scale`, `rv' ≠ d0`, and `(sulp rv' scale).toRat = pw rv'.lsbExp`!
  have hmk_sv : ∀ rv' : F64, rv'.isFinite = true → rv'.sign = false →
      rv.bexp - 1 ≤ rv'.bexp → rv'.bexp ≤ rv.bexp + 1 → (scale = 106 → 107 ≤ rv'.bexp) →
      ScaledValid rv' scale ∧ rv' ≠ d0 ∧ (sulp rv' scale).toRat = pw rv'.lsbExp := by
    intro rv' hf' hs' hlo' hhi' h107'
    have hbe'_ge107 : 107 ≤ rv'.bexp := by
      rcases hsc_cases with rfl | rfl
      · have := hbe_bnds.1 rfl; omega
      · exact h107' rfl
    have hsv' : ScaledValid rv' scale := by
      refine ⟨hf', hs', ?_⟩
      rcases hsc_cases with rfl | rfl
      · left; have := hbe_bnds.1 rfl; exact ⟨rfl, by omega⟩
      · right; have := hbe_bnds.2 rfl; exact ⟨rfl, Or.inr ⟨by omega, by omega, fun h => by omega⟩⟩
    have hne0' : rv' ≠ d0 := by
      intro h0; have : rv'.bexp = 0 := by rw [h0]; decide
      omega
    have hsu' : (sulp rv' scale).toRat = pw rv'.lsbExp :=
      sulp_toRat_of_normal hf' hs' (by omega) (by rcases hsc_cases with rfl | rfl; exact Or.inl rfl; exact Or.inr ⟨rfl, h107' rfl⟩)
    exact ⟨hsv', hne0', hsu'⟩
  -- Helper: if `scale = 106` and `rv' = ofRat x` with `pw (-916) - pw (-43) * u ≤ x`, then `107 ≤ rv'.bexp`!
  have h107_of_x_near : ∀ (x : Rat), scale = 106 → (ofRat x).isFinite = true → (ofRat x).sign = false →
      rv.bexp - 1 ≤ (ofRat x).bexp →
      (rv.bexp = 107 → pw (-916) - pw (-43) * u ≤ x) → 107 ≤ (ofRat x).bexp := by
    intro x hsc hf' hs' hlo' h107x
    by_cases hb107 : rv.bexp = 107
    · apply Classical.byContradiction; intro hlt
      have hbe106 : (ofRat x).bexp ≤ 106 := by omega
      have hle_pred : (ofRat x).toRat ≤ pw (-916) - pw (-969) := by
        have hlsb_le : (ofRat x).lsbExp ≤ -969 := by unfold F64.lsbExp; omega
        have hm := Nat.le_sub_one_of_lt (mant_lt (ofRat x))
        rw [toRat_of_finite hf', hs', ite_eq_right (by decide)]
        have hnn : (0 : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := Rat.natCast_le_natCast.2 (Nat.zero_le _)
        have h1 := Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _)))
          (Rat.mul_le_mul_of_nonneg_left (pw_le hlsb_le) hnn)
        have h2 : ((2 ^ 53 - 1 : Nat) : Rat) * pw (-969) = pw (-916) - pw (-969) := by
          have h3 : ((2 ^ 53 - 1 : Nat) : Rat) = pw 53 - 1 := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
          rw [h3, rat_sub_mul, Rat.one_mul, ← pw_add, show (53 : Int) + -969 = -916 by decide]
        rwa [h2] at h1
      have hrep916 : Rep binary64 (pw (-916)) :=
        ⟨2 ^ 52, -968, by decide, by decide, Or.inl (by
          rw [show ((2 ^ 52 : Nat) : Rat) = pw 52 by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast],
            ← pw_add]; exact congrArg pw (by decide))⟩
      have hnear := ofRat_nearest_rep x hf' hrep916
      have hu_eq : u = pw (-968) := by dsimp only [u]; unfold F64.lsbExp; rw [hb107]; exact congrArg pw (by decide)
      have hx_ge := h107x hb107
      rw [hu_eq, ← pw_add, show (-43 : Int) + -968 = -1011 by decide] at hx_ge
      have hlt_gap : pw (-1011) < pw (-1) * pw (-969) := by
        rw [← pw_add]; exact pw_lt (by decide)
      have hx_gt_mid : pw (-916) - pw (-1) * pw (-969) < x :=
        rl4_sub_lt_of_lt_sub_le hx_ge hlt_gap
      have hhalf969 : pw (-1) * pw (-969) + pw (-1) * pw (-969) = pw (-969) := by
        rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
      exact rl4_near_ge_pow2 hle_pred hx_gt_mid hhalf969 (pw_pos (-969)) hnear
    · omega
  -- Helper to combine `finishUp_spec` and `.cont` rank proof for any `strtodFinishUp` result!
  have hfinish_or_cont : ∀ (aadj : F64) (rv' : F64) (r' : Nat),
      rv'.isFinite = true → rv'.sign = false →
      aadj.isFinite = true → aadj.sign = false →
      pw (-1) ≤ aadj.toRat → aadj.toRat < 130 →
      r' < r → LoopRank rv' V_t scale r' →
      (scale = 0 → rv'.bexp = rv.bexp →
        (aadj = d1 ∧ rv'.toRat = (if dsign then rv.toRat + u else rv.toRat - u) ∧
          pw (-1) * u < Rat.abs (rv.toRat - V_t) ∧
          Rat.abs (rv.toRat - V_t) ≤ (1 + pw (-48)) * u) ∨
        (rv' = ofRat (if dsign then rv.toRat + aadj.toRat * u else rv.toRat - aadj.toRat * u) ∧
          Rat.abs (aadj.toRat * u - Rat.abs (rv.toRat - V_t)) ≤ pw (-40) * u)) →
      StepDone scale nd V (strtodFinishUp scale nd bcnd dsign rv' (word0 rv &&& Exp_mask) aadj) ∨
      ∃ (rv'' : F64) (r'' : Nat), r'' < r ∧ LoopRank rv'' V_t scale r'' ∧
        strtodFinishUp scale nd bcnd dsign rv' (word0 rv &&& Exp_mask) aadj = .cont rv'' bcnd := by
    intro aadj rv' r' hf' hs' haf has ha_lo ha_hi hr' hrank' hcore
    rcases strtodFinishUp_cases scale nd bcnd dsign rv' (word0 rv &&& Exp_mask) aadj with hbrk | hcont
    · left; rw [hbrk]
      exact finishUp_spec hv hbe_bnds.1 rfl hmode hdsign hf' hs' haf has ha_lo ha_hi hcore rv' bcnd hbrk
    · right; exact ⟨rv', r', hr', hrank', hcont⟩
  have hword0_nz : word0 rv ≠ 0 := by
    have h1 := word0_exp_mask_eq hv.2.1
    have h2 : word0 rv &&& Exp_mask ≤ word0 rv := Nat.and_le_left
    rw [h1, show Exp_msk1 = 2 ^ 20 by decide] at h2; omega
  have hnot_u1 : (word1 rv == 1 && word0 rv == 0) = false := by
    rw [Bool.and_eq_false_iff]; right; exact beq_eq_false_iff_ne.2 hword0_nz
  -- Helper: `(word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0) = false ↔ rv.frac = 0`!
  have hbndry_iff : (word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0) = false ↔ rv.frac = 0 := by
    obtain ⟨hw0, hw1, hfh⟩ := word_parts rv
    rw [hv.2.1, ite_eq_right (by decide), Nat.zero_add] at hw0
    have hbm : word0 rv &&& Bndry_mask = rv.frac / 2 ^ 32 := by
      have hmask : Bndry_mask = 2 ^ 20 - 1 := by decide
      rw [hw0, hmask, show rv.bexp * 2 ^ 20 + rv.frac / 2 ^ 32 = rv.frac / 2 ^ 32 + 2 ^ 20 * rv.bexp by omega]
      rw [Nat.and_two_pow_sub_one_eq_mod, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hfh]
    rw [Bool.or_eq_false_iff, bne_eq_false_iff_eq, bne_eq_false_iff_eq, hw1, hbm]
    constructor <;> intro h <;> omega
  -- Now dispatch `adjustStep_eq_body` across Branches A, B, C, D!
  rw [adjustStep_eq_body]; dsimp only
  by_cases hle2 : F64.le (ratio delta bs) d2 = true
  · have ha0_le2 : (ratio delta bs).toRat ≤ 2 := by
      rw [le_of_finite ha0_f hd2_facts.1, hd2_facts.2.2, decide_eq_true_eq] at hle2; exact hle2
    have hE_le48 : E ≤ 1 + pw (-48) := by
      rw [hq_eq] at ha0_lo
      have h1 : (1 - 4 * pw (-52)) * (2 * E) ≤ 2 := Rat.le_trans ha0_lo ha0_le2
      have h2 : (1 : Rat) ≤ (1 - 4 * pw (-52)) * (1 + pw (-48)) := by
        have h42 : 4 * pw (-52) * 2 ≤ pw (-48) := by
          rw [rl4_mul4_2, show (8 : Rat) = pw 3 by decide +kernel, ← pw_add]; exact pw_le (by decide)
        have h48_le1 : pw (-48) ≤ 1 := by rw [← pw_zero]; exact pw_le (by decide)
        have hd_nn : 0 ≤ 4 * pw (-52) := Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos (-52)))
        have hdc : 4 * pw (-52) * pw (-48) ≤ 4 * pw (-52) := by
          have := Rat.mul_le_mul_of_nonneg_left h48_le1 hd_nn; rwa [Rat.mul_one] at this
        exact rl4_one_le_prod h42 hdc
      have hd_pos : 0 < 1 - 4 * pw (-52) := by
        have h4_lt : 4 * pw (-52) < 1 := by
          rw [show (4 : Rat) = pw 2 by decide +kernel, ← pw_add, ← pw_zero]; exact pw_lt (by decide)
        exact rl4_one_sub_pos h4_lt
      exact rl4_e_le_of_mul hd_pos h1 h2
    have hE_le48_u : Rat.abs (rv.toRat - VtS) ≤ (1 + pw (-48)) * u := by
      have h1 := Rat.mul_le_mul_of_nonneg_right hE_le48 (Rat.le_of_lt hu_pos)
      dsimp only [E] at h1
      rwa [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hu_pos), Rat.mul_one] at h1
    have hhalf_u : pw (-1) * u + pw (-1) * u = u := by
      rw [← Rat.add_mul, show pw (-1) + pw (-1) = 1 by decide +kernel, Rat.one_mul]
    by_cases hds : dsign = true
    · -- **Branch A**: `aadj0 ≤ 2`, `dsign = true`, `aadj = d1`, `aadj1 = d1` → `r' = 0`!
      rw [ite_eq_left hle2, ite_eq_left hds]
      have hrv_lt_Vt : rv.toRat < VtS := hdsign.1 hds
      have hrep_up : Rep binary64 (rv.toRat + u) := by
        by_cases htop : rv.mant = 2 ^ 53 - 1
        · have hlt2046 : rv.bexp < 2046 := by
            apply Classical.byContradiction; intro hge
            have h2046 : rv.bexp = 2046 := by omega
            apply hnot_bm hds; apply toRat_inj hv.1 bigMax_ext.1
            · unfold F64.isZero; rw [Bool.and_eq_false_iff, beq_eq_false_iff_ne]; left; omega
            · rw [hrv_val, htop, bigMax_ext.2.2.2.2.1]; dsimp only [u]; unfold F64.lsbExp; rw [h2046]
              exact congrArg (fun z => _ * pw z) (by decide)
          refine ⟨2 ^ 52, rv.lsbExp + 1, by decide, by show (-1074 : Int) ≤ rv.lsbExp + 1; unfold F64.lsbExp; omega, Or.inl ?_⟩
          rw [hrv_val, htop, show ((2 ^ 53 - 1 : Nat) : Rat) * u + u = (((2 ^ 53 - 1 : Nat) : Rat) + 1) * u by rw [Rat.add_mul, Rat.one_mul]]
          rw [show ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 52 : Nat) : Rat) * 2 by decide +kernel,
            Rat.mul_assoc, ← pw_one, ← pw_add]; exact congrArg (fun z => _ * pw z) (by omega)
        · have hmlt : rv.mant + 1 < 2 ^ 53 := by have := mant_lt rv; omega
          refine ⟨rv.mant + 1, rv.lsbExp, hmlt, by show (-1074 : Int) ≤ rv.lsbExp; unfold F64.lsbExp; omega, Or.inl ?_⟩
          rw [hrv_val, Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul]
      have hx_lt_ov : rv.toRat + d1.toRat * u < overflowLimit := by
        rw [hd1_facts.2.2.1, Rat.one_mul]
        -- Since `rv.toRat + u ≤ BigMax < overflowLimit`:
        have hle_bm : rv.toRat + u ≤ (mkWords Big0 Big1).toRat := by
          by_cases h2046 : rv.bexp = 2046
          · have hltm : rv.mant < 2 ^ 53 - 1 := by
              apply Classical.byContradiction; intro hge
              have htop : rv.mant = 2 ^ 53 - 1 := by have := mant_lt rv; omega
              apply hnot_bm hds; apply toRat_inj hv.1 bigMax_ext.1
              · unfold F64.isZero; rw [Bool.and_eq_false_iff, beq_eq_false_iff_ne]; left; omega
              · rw [hrv_val, htop, bigMax_ext.2.2.2.2.1]; dsimp only [u]; unfold F64.lsbExp; rw [h2046]
                exact congrArg (fun z => _ * pw z) (by decide)
            have hlsb971 : rv.lsbExp = 971 := by unfold F64.lsbExp; rw [h2046]; decide
            rw [hrv_val, bigMax_ext.2.2.2.2.1]; dsimp only [u]; rw [hlsb971]
            rw [show (rv.mant : Rat) * pw 971 + pw 971 = ((rv.mant + 1 : Nat) : Rat) * pw 971 by
              rw [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul]]
            exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos 971))
          · have h2u : 2 * u ≤ pw 971 := by rw [← pw_one, ← pw_add]; exact pw_le (by unfold F64.lsbExp; omega)
            have h1 := rl4_x_hi_2045 (Rat.natCast_le_natCast.2 (Nat.le_sub_one_of_lt (mant_lt rv))) (by decide : (1 : Rat) ≤ 66) hu_pos
            rw [Rat.one_mul, ← hrv_val] at h1
            have h2 : ((2 ^ 53 - 1 : Nat) : Rat) * (2 * u) ≤ (mkWords Big0 Big1).toRat := by
              rw [bigMax_ext.2.2.2.2.1]; exact Rat.mul_le_mul_of_nonneg_left h2u (Rat.natCast_le_natCast.2 (Nat.zero_le _))
            exact Rat.le_of_lt (rat_lt_of_lt_of_le h1 h2)
        exact rat_lt_of_le_of_lt hle_bm (by rw [overflowLimit_eq_bigMax_add]; exact rl4_le_add_pos (Rat.mul_pos (pw_pos (-1)) (pw_pos 971)))
      have hev := adjustBody_normal_eval (nd := nd) (bcnd := bcnd) (dsign := dsign) (aadj := d1) (aadj1 := d1)
        hv hnorm hbe_bnds.1 hbe_bnds.2 hd1_facts.1 hd1_facts.2.1
        (by rw [hd1_facts.2.2.1]; decide +kernel) (by rw [hd1_facts.2.2.1]; decide)
        (by rw [ite_eq_left hds]) hnot_bm
      dsimp only at hev
      rw [ite_eq_left hds] at hev
      rcases hev.2 with ⟨_, _, _, hov, _⟩ | ⟨hx_ov, hf', hs', hlo', hhi', hbody⟩
      · exact absurd hx_lt_ov (Rat.not_lt.2 hov)
      · obtain ⟨rv', hrv'_def⟩ : ∃ z, z = ofRat (rv.toRat + d1.toRat * u) := ⟨_, rfl⟩
        rw [← hrv'_def] at hf' hs' hlo' hhi' hbody
        have hrv'_val : rv'.toRat = rv.toRat + u := by
          rw [hrv'_def, hd1_facts.2.2.1, Rat.one_mul]
          exact ofRat_exact hrep_up (by rw [abs_of_nonneg (Rat.le_of_lt (by simpa [hd1_facts.2.2.1, Rat.one_mul] using hev.1.1))]; simpa [hd1_facts.2.2.1, Rat.one_mul] using hx_ov)
        have hbe'_ge : rv.bexp ≤ rv'.bexp := by
          apply Classical.byContradiction; intro hlt
          have h1 := toRat_lt_of_bexp_le (b := rv.bexp - 1) hf' hs' (by omega)
          have h2 := toRat_ge_of_bexp_ge hv.1 hv.2.1 (by omega) (Nat.le_refl rv.bexp)
          rw [show ((rv.bexp - 1 : Nat) : Int) - 1022 = (rv.bexp : Int) - 1023 by omega, hrv'_val] at h1
          have h3 := rat_lt_of_le_of_lt h2 (rl4_le_add_pos hu_pos)
          exact Rat.not_lt.2 (Rat.le_of_lt h1) h3
        obtain ⟨hsv', _, hsu'⟩ := hmk_sv rv' hf' hs' hlo' hhi' (fun _ => by omega)
        have hu_le_u' : u ≤ (sulp rv' scale).toRat := by rw [hsu']; exact pw_le (by unfold F64.lsbExp; omega)
        have herr0 : Rat.abs (rv'.toRat - VtS) ≤ pw (-1) * (sulp rv' scale).toRat := by
          rw [hrv'_val]
          rw [rl4_abs_eq_pos hrv_lt_Vt] at hgt hE_le48_u
          have h1 := rl4_step1_add_err hgt hE_le48_u hhalf_u (pw_le (by decide)) (Rat.le_of_lt hu_pos)
          exact Rat.le_trans h1 (Rat.mul_le_mul_of_nonneg_left hu_le_u' (Rat.le_of_lt (pw_pos (-1))))
        have hrank0 : LoopRank rv' V_t scale 0 := ⟨hsv', hsg_any rv', fun h => by omega, by rw [ite_eq_left rfl]; exact herr0⟩
        rw [hbody]
        exact hfinish_or_cont d1 rv' 0 hf' hs' hd1_facts.1 hd1_facts.2.1
          (by rw [hd1_facts.2.2.1]; decide +kernel) (by rw [hd1_facts.2.2.1]; decide)
          (by omega) hrank0 (fun hsc0 _ => Or.inl ⟨rfl, by rw [ite_eq_left hds]; exact hrv'_val,
            by rwa [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at hgt,
            by dsimp only [VtS] at hE_le48_u; rwa [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at hE_le48_u⟩)
    · -- `dsign = false`: `VtS ≤ rv.toRat` (in fact `VtS < rv.toRat` since `0.5 * u < |rv - VtS|`)!
      have hds_f : dsign = false := by cases h : dsign; rfl; exact absurd h hds
      have hVt_le_rv : VtS ≤ rv.toRat := Rat.not_lt.1 (fun h => by rw [hdsign.2 h] at hds_f; cases hds_f)
      rw [rl4_abs_eq_neg hVt_le_rv] at hgt hE_le48_u
      by_cases hnz : (word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0) = true
      · -- **Branch B**: `aadj0 ≤ 2`, `dsign = false`, `rv.frac ≠ 0`, `aadj = d1`, `aadj1 = dm1` → `r' = 0`!
        rw [ite_eq_left hle2, ite_eq_right hds, ite_eq_left hnz, ite_eq_right (by rw [hnot_u1]; decide)]
        have hfr_nz : rv.frac ≠ 0 := fun h0 => by rw [hbndry_iff.2 h0] at hnz; cases hnz
        have hm_ge : 2 ^ 52 + 1 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
        have hrep_dn : Rep binary64 (rv.toRat - u) := by
          refine ⟨rv.mant - 1, rv.lsbExp, Nat.lt_of_le_of_lt (Nat.sub_le _ _) (mant_lt rv),
            by show (-1074 : Int) ≤ rv.lsbExp; unfold F64.lsbExp; omega, Or.inl ?_⟩
          rw [hrv_val, rat_natCast_sub (by omega), show ((1 : Nat) : Rat) = 1 from rfl, rat_sub_mul, Rat.one_mul]
        have hev := adjustBody_normal_eval (nd := nd) (bcnd := bcnd) (dsign := dsign) (aadj := d1) (aadj1 := dm1)
          hv hnorm hbe_bnds.1 hbe_bnds.2 hd1_facts.1 hd1_facts.2.1
          (by rw [hd1_facts.2.2.1]; decide +kernel) (by rw [hd1_facts.2.2.1]; decide)
          (by rw [ite_eq_right hds]; exact hdm1_eq) hnot_bm
        dsimp only at hev
        rw [ite_eq_right hds] at hev
        rcases hev.2 with ⟨_, _, htr, _, _⟩ | ⟨hx_ov, hf', hs', hlo', hhi', hbody⟩
        · rw [hds_f] at htr; cases htr
        · obtain ⟨rv', hrv'_def⟩ : ∃ z, z = ofRat (rv.toRat - d1.toRat * u) := ⟨_, rfl⟩
          rw [← hrv'_def] at hf' hs' hlo' hhi' hbody
          have hrv'_val : rv'.toRat = rv.toRat - u := by
            rw [hrv'_def, hd1_facts.2.2.1, Rat.one_mul]
            exact ofRat_exact hrep_dn (by rw [abs_of_nonneg (Rat.le_of_lt (by simpa [hd1_facts.2.2.1, Rat.one_mul] using hev.1.1))]; simpa [hd1_facts.2.2.1, Rat.one_mul] using hx_ov)
          have hbe'_eq : rv'.bexp = rv.bexp := by
            have hge_pow : pw ((rv.bexp : Int) - 1023) ≤ rv'.toRat := by
              rw [hrv'_val, hrv_val, show (rv.mant : Rat) * u - u = ((rv.mant - 1 : Nat) : Rat) * u by
                rw [rat_natCast_sub (by omega), show ((1 : Nat) : Rat) = 1 from rfl, rat_sub_mul, Rat.one_mul]]
              have h52 : pw ((rv.bexp : Int) - 1023) = ((2 ^ 52 : Nat) : Rat) * u := by
                rw [← pw_natCast, ← pw_add]; exact congrArg pw (by unfold F64.lsbExp; omega)
              rw [h52]; exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt hu_pos)
            have hlt_hi : rv'.toRat < pw ((rv.bexp : Int) - 1022) := by
              rw [hrv'_val]
              have h1 := toRat_lt_of_bexp_le (b := rv.bexp) hv.1 hv.2.1 (Nat.le_refl _)
              exact rat_lt_trans (rl4_sub_lt_self hu_pos) h1
            have h1 : rv.bexp ≤ rv'.bexp := by
              apply Classical.byContradiction; intro hlt
              have h := toRat_lt_of_bexp_le (b := rv.bexp - 1) hf' hs' (by omega)
              rw [show ((rv.bexp - 1 : Nat) : Int) - 1022 = (rv.bexp : Int) - 1023 by omega] at h
              exact Rat.not_le.2 h hge_pow
            have h2 : rv'.bexp ≤ rv.bexp := by
              apply Classical.byContradiction; intro hgt
              have h := toRat_ge_of_bexp_ge hf' hs' (by omega) (show rv.bexp + 1 ≤ rv'.bexp by omega)
              rw [show ((rv.bexp + 1 : Nat) : Int) - 1023 = (rv.bexp : Int) - 1022 by omega] at h
              exact Rat.not_le.2 hlt_hi h
            omega
          obtain ⟨hsv', _, hsu'⟩ := hmk_sv rv' hf' hs' hlo' hhi' (fun _ => by omega)
          have hsu'_eq : (sulp rv' scale).toRat = u := by rw [hsu']; dsimp only [u]; unfold F64.lsbExp; rw [hbe'_eq]
          have herr0 : Rat.abs (rv'.toRat - VtS) ≤ pw (-1) * (sulp rv' scale).toRat := by
            rw [hrv'_val, hsu'_eq]
            exact rl4_step1_sub_err hgt hE_le48_u hhalf_u (pw_le (by decide)) (Rat.le_of_lt hu_pos)
          have hrank0 : LoopRank rv' V_t scale 0 := ⟨hsv', hsg_any rv', fun h => by omega, by rw [ite_eq_left rfl]; exact herr0⟩
          rw [hbody]
          exact hfinish_or_cont d1 rv' 0 hf' hs' hd1_facts.1 hd1_facts.2.1
            (by rw [hd1_facts.2.2.1]; decide +kernel) (by rw [hd1_facts.2.2.1]; decide)
            (by omega) hrank0 (fun hsc0 _ => Or.inl ⟨rfl, by rw [ite_eq_right hds]; exact hrv'_val,
              by dsimp only [VtS] at hVt_le_rv hgt
                 rw [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at hVt_le_rv hgt
                 rwa [rl4_abs_eq_neg hVt_le_rv],
              by dsimp only [VtS] at hVt_le_rv hE_le48_u
                 rw [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at hVt_le_rv hE_le48_u
                 rwa [rl4_abs_eq_neg hVt_le_rv]⟩)
      · -- **Branch C**: `aadj0 ≤ 2`, `dsign = false`, `rv.frac = 0`!
        -- First note `r ≥ 2` (impossible for `r = 1`!) AND `rv.bexp ≥ 108` if `scale = 106`!
        have hnz_f : (word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0) = false := by
          cases h : (word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0); rfl; exact absurd h hnz
        have hfr0 : rv.frac = 0 := hbndry_iff.1 hnz_f
        have hr_ge2 : 2 ≤ r := by
          apply Classical.byContradiction; intro hlt2
          have hr_eq1 : r = 1 := by omega
          have h := hrank.2.2.2
          rw [ite_eq_right (by omega), ite_eq_left hr_eq1] at h
          rcases h.2 with ⟨hsc106, hbe_le⟩ | hlt | hfr_ne
          · rcases hnorm with h0 | h107 <;> omega
          · exact Rat.not_le.2 hlt hVt_le_rv
          · exact hfr_ne hfr0
        have hm52 : rv.mant = 2 ^ 52 := by unfold F64.mant; rw [ite_eq_right (by omega), hfr0, Nat.add_zero]
        have hrv_pow2 : rv.toRat = pw ((rv.bexp : Int) - 1023) := by
          rw [hrv_val, hm52, show ((2 ^ 52 : Nat) : Rat) = pw 52 by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast],
            ← pw_add]; exact congrArg pw (by unfold F64.lsbExp; omega)
        have h106_ge108 : scale = 106 → 108 ≤ rv.bexp := by
          intro hsc; have hge916 := h106_ge916 hsc
          apply Classical.byContradiction; intro hlt
          have hb107 : rv.bexp = 107 := by omega
          dsimp only [VtS] at hgt
          rw [hrv_pow2, hb107, show ((107 : Nat) : Int) - 1023 = -916 by decide] at hgt
          rw [hsc, show ((106 : Nat) : Int) = 106 from rfl] at hgt
          have h1 : pw (-916) - V_t * pw 106 ≤ 0 := rl4_sub_nonpos hge916
          exact Rat.not_lt.2 h1 (rat_lt_trans (Rat.mul_pos (pw_pos (-1)) hu_pos) hgt)
        rw [ite_eq_left hle2, ite_eq_right hds, ite_eq_right hnz]
        change StepDone scale nd V (adjustBody rv scale nd bcnd dsign
            (if F64.lt (ratio delta bs) d1 = true then dHalf else F64.mul (ratio delta bs) dHalf)
            (if F64.lt (ratio delta bs) d1 = true then dHalf else F64.mul (ratio delta bs) dHalf).neg) ∨
          ∃ rv' r', r' < r ∧ LoopRank rv' V_t scale r' ∧
            adjustBody rv scale nd bcnd dsign
              (if F64.lt (ratio delta bs) d1 = true then dHalf else F64.mul (ratio delta bs) dHalf)
              (if F64.lt (ratio delta bs) d1 = true then dHalf else F64.mul (ratio delta bs) dHalf).neg = .cont rv' bcnd
        by_cases hlt1 : F64.lt (ratio delta bs) d1 = true
        · -- Subbranch C1: `aadj0 < 1`, `a = dHalf` → `rv' = rv - 0.5 * u` (exact!), lands in `r' = 0`!
          rw [ite_eq_left hlt1]
          have ha0_lt1 : (ratio delta bs).toRat < 1 := by
            rw [lt_of_finite ha0_f hd1_facts.1, hd1_facts.2.2.1, decide_eq_true_eq] at hlt1; exact hlt1
          have hE_le_half : E ≤ pw (-1) + pw (-48) := by
            rw [hq_eq] at ha0_lo
            have h1 : (1 - 4 * pw (-52)) * (2 * E) ≤ 1 := Rat.le_trans ha0_lo (Rat.le_of_lt ha0_lt1)
            have h2 : (1 : Rat) ≤ (1 - 4 * pw (-52)) * (1 + 2 * pw (-48)) := by
              have h42 : 4 * pw (-52) * 2 ≤ 2 * pw (-48) := by
                have h4 : 4 * pw (-52) ≤ pw (-48) := by
                  rw [show (4 : Rat) = pw 2 by decide +kernel, ← pw_add]; exact pw_le (by decide)
                exact rl4_mul2_le_2mul h4
              have h48_le1 : 2 * pw (-48) ≤ 1 := by
                rw [← pw_one, ← pw_add, ← pw_zero]; exact pw_le (by decide)
              have hd_nn : 0 ≤ 4 * pw (-52) := Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos (-52)))
              have hdc : 4 * pw (-52) * (2 * pw (-48)) ≤ 4 * pw (-52) := by
                have := Rat.mul_le_mul_of_nonneg_left h48_le1 hd_nn; rwa [Rat.mul_one] at this
              exact rl4_one_le_prod h42 hdc
            have hd_pos : 0 < 1 - 4 * pw (-52) := by
              have h4_lt : 4 * pw (-52) < 1 := by
                rw [show (4 : Rat) = pw 2 by decide +kernel, ← pw_add, ← pw_zero]; exact pw_lt (by decide)
              exact rl4_one_sub_pos h4_lt
            have h3 := rl4_e_lt_half_add h1 h2 hd_pos
            rwa [show mkRat 1 2 = pw (-1) by decide +kernel] at h3
          have hE_le_half_u : rv.toRat - VtS ≤ (pw (-1) + pw (-48)) * u := by
            have h1 := Rat.mul_le_mul_of_nonneg_right hE_le_half (Rat.le_of_lt hu_pos)
            dsimp only [E] at h1
            rwa [rl4_abs_eq_neg hVt_le_rv, Rat.div_def, Rat.mul_assoc,
              Rat.inv_mul_cancel _ (Rat.ne_of_gt hu_pos), Rat.mul_one] at h1
          have hpred_val : rv.toRat - pw (-1) * u = ((2 ^ 53 - 1 : Nat) : Rat) * pw (rv.lsbExp - 1) := by
            rw [hrv_val, hm52]
            have h1 : ((2 ^ 53 - 1 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) - 1 := by decide +kernel
            have h2 : pw (rv.lsbExp - 1) = pw (-1) * u := by rw [← pw_add]; exact congrArg pw (by omega)
            rw [h1, h2]
            exact rl4_sub_half_u hhalf_u
          have hrep_pred : Rep binary64 (rv.toRat - pw (-1) * u) :=
            ⟨2 ^ 53 - 1, rv.lsbExp - 1, by decide, by show (-1074 : Int) ≤ rv.lsbExp - 1; unfold F64.lsbExp; omega, Or.inl hpred_val⟩
          have hev := adjustBody_normal_eval (nd := nd) (bcnd := bcnd) (dsign := dsign) (aadj := dHalf) (aadj1 := dHalf.neg)
            hv hnorm hbe_bnds.1 hbe_bnds.2 hhalf_f.1 hhalf_f.2.1
            (by rw [hhalf_f.2.2]; exact Rat.le_refl) (by rw [hhalf_f.2.2]; decide +kernel)
            (by rw [ite_eq_right hds]) hnot_bm
          dsimp only at hev
          rw [ite_eq_right hds] at hev
          rcases hev.2 with ⟨_, _, htr, _, _⟩ | ⟨hx_ov, hf', hs', hlo', hhi', hbody⟩
          · rw [hds_f] at htr; cases htr
          · obtain ⟨rv', hrv'_def⟩ : ∃ z, z = ofRat (rv.toRat - dHalf.toRat * u) := ⟨_, rfl⟩
            rw [← hrv'_def] at hf' hs' hlo' hhi' hbody
            have hrv'_val : rv'.toRat = rv.toRat - pw (-1) * u := by
              rw [hrv'_def, hhalf_f.2.2]
              exact ofRat_exact hrep_pred (by rw [abs_of_nonneg (Rat.le_of_lt (by simpa [hhalf_f.2.2] using hev.1.1))]; simpa [hhalf_f.2.2] using hx_ov)
            have hbe'_eq : rv'.bexp = rv.bexp - 1 := by
              have hlt_pow : rv'.toRat < pw ((rv.bexp : Int) - 1023) := by
                rw [hrv'_val, hrv_pow2]; exact rl4_sub_lt_self (Rat.mul_pos (pw_pos (-1)) hu_pos)
              have hle' : rv'.bexp ≤ rv.bexp - 1 := by
                apply Classical.byContradiction; intro hgt
                have h := toRat_ge_of_bexp_ge hf' hs' (by omega) (show rv.bexp ≤ rv'.bexp by omega)
                exact Rat.not_le.2 hlt_pow h
              omega
            obtain ⟨hsv', _, hsu'⟩ := hmk_sv rv' hf' hs' hlo' hhi' (fun hsc => by have := h106_ge108 hsc; omega)
            have hsu'_eq : (sulp rv' scale).toRat = pw (-1) * u := by
              rw [hsu']; dsimp only [u]; unfold F64.lsbExp; rw [hbe'_eq, ← pw_add]; exact congrArg pw (by omega)
            have herr0 : Rat.abs (rv'.toRat - VtS) ≤ pw (-1) * (sulp rv' scale).toRat := by
              rw [hrv'_val, hsu'_eq]
              exact rl4_bndry_lt1_err hgt hE_le_half_u (by rw [← pw_add]; exact pw_le (by decide)) (Rat.le_of_lt hu_pos)
            have hrank0 : LoopRank rv' V_t scale 0 := ⟨hsv', hsg_any rv', fun h => by omega, by rw [ite_eq_left rfl]; exact herr0⟩
            rw [hbody]
            exact hfinish_or_cont dHalf rv' 0 hf' hs' hhalf_f.1 hhalf_f.2.1
              (by rw [hhalf_f.2.2]; exact Rat.le_refl) (by rw [hhalf_f.2.2]; decide +kernel)
              (by omega) hrank0 (fun _ hbe_eq => by omega)
        · -- Subbranch C2: `1 ≤ aadj0 ≤ 2`, `a = aadj0 * dHalf ∈ [0.5, 1]` → `rv'.bexp = rv.bexp - 1`, `rv'.frac ≠ 0`, lands in `r' = 1 < 2 ≤ r`!
          rw [ite_eq_right hlt1]
          have hge1 : (1 : Rat) ≤ (ratio delta bs).toRat := by
            rw [lt_of_finite ha0_f hd1_facts.1, hd1_facts.2.2.1, decide_eq_true_eq] at hlt1
            exact Rat.not_lt.1 hlt1
          have ha0_be : 1023 ≤ (ratio delta bs).bexp := by
            apply Classical.byContradiction; intro hlt
            exact Rat.not_le.2 (toRat_lt_of_bexp_le (b := 1022) ha0_f ha0_s (by omega)) (by
              rwa [show ((1022 : Nat) : Int) - 1022 = 0 by decide, pw_zero])
          have ha_ex := mul_pow2_exact ha0_f hhalf_f.1 hhalf_f.2.1 hhalf_f.2.2
            (by unfold F64.lsbExp; omega) (by have := bexp_lt_2047 ha0_f; omega) (by omega)
          obtain ⟨a, ha_def⟩ : ∃ z, z = F64.mul (ratio delta bs) dHalf := ⟨_, rfl⟩
          rw [← ha_def] at ha_ex ⊢
          have ha_f : a.isFinite = true := ha_ex.1
          have ha_s : a.sign = false := by rw [ha_ex.2.1]; exact ha0_s
          have ha_lo : pw (-1) ≤ a.toRat := by
            rw [ha_ex.2.2]
            have := Rat.mul_le_mul_of_nonneg_right hge1 (Rat.le_of_lt (pw_pos (-1)))
            rwa [Rat.one_mul] at this
          have ha_le1 : a.toRat ≤ 1 := by
            rw [ha_ex.2.2]
            have := Rat.mul_le_mul_of_nonneg_right ha0_le2 (Rat.le_of_lt (pw_pos (-1)))
            rwa [show (2 : Rat) * pw (-1) = 1 by decide +kernel] at this
          have ha_err : E - pw (-43) ≤ a.toRat ∧ a.toRat ≤ E + pw (-43) := by
            rw [hq_eq] at ha0_lo ha0_hi
            have hlo : (1 - 4 * pw (-52)) * E ≤ a.toRat := by
              rw [ha_ex.2.2]
              have h1 := Rat.mul_le_mul_of_nonneg_right ha0_lo (Rat.le_of_lt (pw_pos (-1)))
              rwa [rl4_mul2_half (by decide +kernel)] at h1
            have hhi : a.toRat ≤ (1 + 4 * pw (-52)) * E := by
              rw [ha_ex.2.2]
              have h1 := Rat.mul_le_mul_of_nonneg_right ha0_hi (Rat.le_of_lt (pw_pos (-1)))
              rwa [rl4_mul2_half (by decide +kernel)] at h1
            have hd : 4 * pw (-52) * E ≤ pw (-43) :=
              Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hE_le65 (Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos (-52))))) h465
            exact rl4_err_band hlo hhi hd
          have hev := adjustBody_normal_eval (nd := nd) (bcnd := bcnd) (dsign := dsign) (aadj := a) (aadj1 := a.neg)
            hv hnorm hbe_bnds.1 hbe_bnds.2 ha_f ha_s ha_lo (Rat.le_trans ha_le1 (by decide))
            (by rw [ite_eq_right hds]) hnot_bm
          dsimp only at hev
          rw [ite_eq_right hds] at hev
          rcases hev.2 with ⟨_, _, htr, _, _⟩ | ⟨hx_ov, hf', hs', hlo', hhi', hbody⟩
          · rw [hds_f] at htr; cases htr
          · let x := rv.toRat - a.toRat * u
            obtain ⟨rv', hrv'_def⟩ : ∃ z, z = ofRat x := ⟨_, rfl⟩
            rw [← hrv'_def] at hf' hs' hlo' hhi' hbody
            -- Since `x ≤ rv.toRat - pw (-1) * u` (which is representable and `< pw (b - 1023)`), `rv'.bexp = rv.bexp - 1`!
            have hpred_val : rv.toRat - pw (-1) * u = ((2 ^ 53 - 1 : Nat) : Rat) * pw (rv.lsbExp - 1) := by
              rw [hrv_val, hm52]
              have h1 : ((2 ^ 53 - 1 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) - 1 := by decide +kernel
              have h2 : pw (rv.lsbExp - 1) = pw (-1) * u := by rw [← pw_add]; exact congrArg pw (by omega)
              rw [h1, h2]
              exact rl4_sub_half_u hhalf_u
            have hrep_pred : Rep binary64 (rv.toRat - pw (-1) * u) :=
              ⟨2 ^ 53 - 1, rv.lsbExp - 1, by decide, by show (-1074 : Int) ≤ rv.lsbExp - 1; unfold F64.lsbExp; omega, Or.inl hpred_val⟩
            have hx_le_pred : x ≤ rv.toRat - pw (-1) * u :=
              rl4_sub_lt_of_ge (Rat.mul_le_mul_of_nonneg_right ha_lo (Rat.le_of_lt hu_pos))
            have hrv'_le_pred : rv'.toRat ≤ rv.toRat - pw (-1) * u := by
              rw [hrv'_def]; exact ofRat_le_of_rep' hrep_pred hx_le_pred (by rw [← hrv'_def]; exact hf')
            have hbe'_eq : rv'.bexp = rv.bexp - 1 := by
              have hlt_pow : rv'.toRat < pw ((rv.bexp : Int) - 1023) := by
                have h1 : rv.toRat - pw (-1) * u < rv.toRat := rl4_sub_lt_self (Rat.mul_pos (pw_pos (-1)) hu_pos)
                rw [← hrv_pow2]; exact rat_lt_of_le_of_lt hrv'_le_pred h1
              have hle' : rv'.bexp ≤ rv.bexp - 1 := by
                apply Classical.byContradiction; intro hgt
                have h := toRat_ge_of_bexp_ge hf' hs' (by omega) (show rv.bexp ≤ rv'.bexp by omega)
                exact Rat.not_le.2 hlt_pow h
              omega
            obtain ⟨hsv', hne0', hsu'⟩ := hmk_sv rv' hf' hs' hlo' hhi' (fun hsc => by have := h106_ge108 hsc; omega)
            have hsu'_eq : (sulp rv' scale).toRat = pw (-1) * u := by
              rw [hsu']; dsimp only [u]; unfold F64.lsbExp; rw [hbe'_eq, ← pw_add]; exact congrArg pw (by omega)
            -- Also `rv'.frac ≠ 0` since `x ≥ rv.toRat - u = (2^53 - 2) * pw (lsbExp - 1) > pw (b - 1024)`!
            have hfr'_nz : rv'.frac ≠ 0 := by
              intro hfr0'
              have hm52' : rv'.mant = 2 ^ 52 := by unfold F64.mant; rw [ite_eq_right (by omega), hfr0', Nat.add_zero]
              have hrv'_pow : rv'.toRat = pw ((rv.bexp : Int) - 1024) := by
                rw [toRat_of_finite hf', hs', ite_eq_right (by decide), hm52',
                  show ((2 ^ 52 : Nat) : Rat) = pw 52 by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast],
                  ← pw_add]; exact congrArg pw (by unfold F64.lsbExp; omega)
              have hrep_lo : Rep binary64 (rv.toRat - u) :=
                ⟨2 ^ 53 - 2, rv.lsbExp - 1, by decide, by show (-1074 : Int) ≤ rv.lsbExp - 1; unfold F64.lsbExp; omega, Or.inl (by
                  rw [hrv_val, hm52]
                  have h1 : ((2 ^ 53 - 2 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) - 2 := by decide +kernel
                  have h2 : pw (rv.lsbExp - 1) = pw (-1) * u := by rw [← pw_add]; exact congrArg pw (by omega)
                  rw [h1, h2]
                  exact rl4_sub_u_half hhalf_u)⟩
              have hx_ge_lo : rv.toRat - u ≤ x :=
                rl4_sub_lt_of_ge (by have := Rat.mul_le_mul_of_nonneg_right ha_le1 (Rat.le_of_lt hu_pos); rwa [Rat.one_mul] at this)
              have hge_lo : rv.toRat - u ≤ rv'.toRat := by
                rw [hrv'_def]; exact ofRat_ge_of_rep' hrep_lo hx_ge_lo (by rw [← hrv'_def]; exact hf')
              rw [hrv'_pow] at hge_lo
              have h51 : pw ((rv.bexp : Int) - 1024) = ((2 ^ 51 : Nat) : Rat) * u := by
                rw [← pw_natCast, ← pw_add]; exact congrArg pw (by unfold F64.lsbExp; omega)
              rw [h51, hrv_val, hm52] at hge_lo
              have hlt : ((2 ^ 51 : Nat) : Rat) * u < ((2 ^ 52 : Nat) : Rat) * u - u := by
                have := rl4_x_lo (Rat.le_refl) (by decide : (1 : Rat) ≤ 66) hu_pos; rwa [Rat.one_mul] at this
              exact Rat.not_lt.2 hge_lo hlt
            -- Rounding error `|rv' - x| ≤ 0.5 * u'` and `|x - VtS| ≤ pw (-43) * u = 2 * pw (-43) * u'`!
            have hnear := (ofRat_near_err hrv'_def hf' hs' (by omega) hx_ov).1
            rw [← hsu'] at hnear
            have hE_eq : rv.toRat - VtS = E * u := by
              dsimp only [E]; rw [rl4_abs_eq_neg hVt_le_rv, Rat.div_def, Rat.mul_assoc,
                Rat.inv_mul_cancel _ (Rat.ne_of_gt hu_pos), Rat.mul_one]
            have hxv : Rat.abs (x - VtS) ≤ pw (-43) * u := rl4_abs_x_v_neg hE_eq ha_err.1 ha_err.2 (Rat.le_of_lt hu_pos)
            have hu_eq_2u' : u = 2 * (sulp rv' scale).toRat := by
              rw [hsu'_eq, ← Rat.mul_assoc, show (2 : Rat) * pw (-1) = 1 by decide +kernel, Rat.one_mul]
            have hxv' : Rat.abs (x - VtS) ≤ (2 * pw (-43)) * (sulp rv' scale).toRat :=
              Rat.le_trans hxv (rl4_mul2_le_of_le (hu_eq_2u' ▸ Rat.le_refl) (Rat.le_of_lt (pw_pos (-43))))
            have herr1 : Rat.abs (rv'.toRat - VtS) ≤ mkRat 9 10 * (sulp rv' scale).toRat := by
              have htri := rl4_abs_triangle hnear hxv'
              have hsmall : pw (-1) + 2 * pw (-43) ≤ mkRat 9 10 := by
                have h43 : 2 * pw (-43) ≤ pw (-4) := by rw [← pw_one, ← pw_add]; exact pw_le (by decide)
                have hsum : pw (-1) + pw (-4) ≤ mkRat 9 10 := by decide +kernel
                exact rl4_add_le_of_le_right h43 hsum
              exact Rat.le_trans htri (rl4_half_add_small hsmall (by rw [hsu']; exact Rat.le_of_lt (pw_pos _)))
            have hrank1 : LoopRank rv' V_t scale 1 :=
              ⟨hsv', hsg_any rv', fun _ => hne0', by rw [ite_eq_right (by decide), ite_eq_left rfl]; exact ⟨herr1, Or.inr (Or.inr hfr'_nz)⟩⟩
            rw [hbody]
            exact hfinish_or_cont a rv' 1 hf' hs' ha_f ha_s ha_lo (rat_lt_of_le_of_lt ha_le1 (by decide))
              (by omega) hrank1 (fun _ hbe_eq => by omega)
  · -- **Branch D**: `aadj0 > 2`, `aadj = aadj0 * dHalf ∈ (1, 66)`!
    -- First note `r ≥ 2` (impossible for `r = 1` because `E ≤ 0.9 ⇒ aadj0 ≤ 2`)!
    have hgt2 : (2 : Rat) < (ratio delta bs).toRat := by
      rw [le_of_finite ha0_f hd2_facts.1, hd2_facts.2.2, decide_eq_true_eq] at hle2
      exact Rat.not_le.1 hle2
    have hr_ge2 : 2 ≤ r := by
      apply Classical.byContradiction; intro hlt2
      have hr_eq1 : r = 1 := by omega
      have h := hrank.2.2.2
      rw [ite_eq_right (by omega), ite_eq_left hr_eq1, hsu] at h
      have hE_le9 : E ≤ mkRat 9 10 := by
        dsimp only [E]; rw [Rat.div_def]
        have h1 := Rat.mul_le_mul_of_nonneg_right h.1 (Rat.le_of_lt (rat_inv_pos hu_pos))
        rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hu_pos), Rat.mul_one] at h1
      rw [hq_eq] at ha0_hi
      have hd_le : 4 * pw (-52) ≤ mkRat 1 100 := by
        have h1 : 4 * pw (-52) ≤ pw (-7) := by rw [show (4 : Rat) = pw 2 by decide +kernel, ← pw_add]; exact pw_le (by decide)
        exact Rat.le_trans h1 (by decide +kernel)
      exact Rat.not_lt.2 (rl4_a0_lt2_of_r1 ha0_hi (Rat.le_of_lt hE_pos) hE_le9 hd_le) hgt2
    have ha0_be : 1024 ≤ (ratio delta bs).bexp := by
      apply Classical.byContradiction; intro hlt
      exact Rat.not_le.2 (toRat_lt_of_bexp_le (b := 1023) ha0_f ha0_s (by omega)) (by
        rw [show ((1023 : Nat) : Int) - 1022 = 1 by decide, pw_one]; exact Rat.le_of_lt hgt2)
    have ha_ex := mul_pow2_exact ha0_f hhalf_f.1 hhalf_f.2.1 hhalf_f.2.2
      (by unfold F64.lsbExp; omega) (by have := bexp_lt_2047 ha0_f; omega) (by omega)
    obtain ⟨aadj, haadj_def⟩ : ∃ z, z = F64.mul (ratio delta bs) dHalf := ⟨_, rfl⟩
    rw [← haadj_def] at ha_ex ⊢
    have ha_f : aadj.isFinite = true := ha_ex.1
    have ha_s : aadj.sign = false := by rw [ha_ex.2.1]; exact ha0_s
    have ha_gt1 : (1 : Rat) < aadj.toRat := by
      rw [ha_ex.2.2]
      have := Rat.mul_lt_mul_of_pos_right hgt2 (pw_pos (-1))
      rwa [show (2 : Rat) * pw (-1) = 1 by decide +kernel] at this
    have ha_err : E - pw (-43) ≤ aadj.toRat ∧ aadj.toRat ≤ E + pw (-43) := by
      rw [hq_eq] at ha0_lo ha0_hi
      have hlo : (1 - 4 * pw (-52)) * E ≤ aadj.toRat := by
        rw [ha_ex.2.2]
        have h1 := Rat.mul_le_mul_of_nonneg_right ha0_lo (Rat.le_of_lt (pw_pos (-1)))
        rwa [rl4_mul2_half (by decide +kernel)] at h1
      have hhi : aadj.toRat ≤ (1 + 4 * pw (-52)) * E := by
        rw [ha_ex.2.2]
        have h1 := Rat.mul_le_mul_of_nonneg_right ha0_hi (Rat.le_of_lt (pw_pos (-1)))
        rwa [rl4_mul2_half (by decide +kernel)] at h1
      have hd : 4 * pw (-52) * E ≤ pw (-43) :=
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hE_le65 (Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos (-52))))) h465
      exact rl4_err_band hlo hhi hd
    have ha_le66 : aadj.toRat ≤ 66 :=
      Rat.le_trans ha_err.2 (rl4_le66 hE_le65 (by rw [← pw_zero]; exact pw_le (by decide)))
    rw [ite_eq_right hle2]
    let x := if dsign then rv.toRat + aadj.toRat * u else rv.toRat - aadj.toRat * u
    have hxv : Rat.abs (x - VtS) ≤ pw (-43) * u := by
      dsimp only [x]
      cases hds : dsign
      · simp only [Bool.false_eq_true, ↓reduceIte]
        have hVt_le_rv : VtS ≤ rv.toRat := Rat.not_lt.1 (fun h => by rw [hdsign.2 h] at hds; cases hds)
        have hE_eq : rv.toRat - VtS = E * u := by
          dsimp only [E]; rw [rl4_abs_eq_neg hVt_le_rv, Rat.div_def, Rat.mul_assoc,
            Rat.inv_mul_cancel _ (Rat.ne_of_gt hu_pos), Rat.mul_one]
        exact rl4_abs_x_v_neg hE_eq ha_err.1 ha_err.2 (Rat.le_of_lt hu_pos)
      · simp only [↓reduceIte]
        have hrv_lt_Vt : rv.toRat < VtS := hdsign.1 hds
        have hE_eq : VtS - rv.toRat = E * u := by
          dsimp only [E]; rw [rl4_abs_eq_pos hrv_lt_Vt, Rat.div_def, Rat.mul_assoc,
            Rat.inv_mul_cancel _ (Rat.ne_of_gt hu_pos), Rat.mul_one]
        exact rl4_abs_x_v_pos hE_eq ha_err.1 ha_err.2 (Rat.le_of_lt hu_pos)
    have hev := adjustBody_normal_eval (nd := nd) (bcnd := bcnd) (dsign := dsign)
      (aadj := aadj) (aadj1 := if dsign then aadj else aadj.neg)
      hv hnorm hbe_bnds.1 hbe_bnds.2 ha_f ha_s
      (Rat.le_trans (by decide +kernel) (Rat.le_of_lt ha_gt1)) ha_le66 rfl hnot_bm
    dsimp only at hev
    rcases hev.2 with ⟨h2046, hsc0, _, hov, hbody⟩ | ⟨hx_ov, hf', hs', hlo', hhi', hbody⟩
    · -- Overflow clamp to `BigMax`: lands directly in `r' = 0 < 2 ≤ r`!
      right
      have hlsb971 : rv.lsbExp = 971 := by unfold F64.lsbExp; rw [h2046]; decide
      have hu971 : u = pw 971 := by dsimp only [u]; rw [hlsb971]
      have hVtS_eq : VtS = V_t := by dsimp only [VtS]; rw [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one]
      have hx_le : x ≤ V_t + pw (-43) * pw 971 := by
        rw [hVtS_eq, hu971] at hxv; exact rl4_le_of_abs_le hxv
      have hbm_sv : ScaledValid (mkWords Big0 Big1) scale := by
        rw [hsc0]; exact ⟨bigMax_ext.1, bigMax_ext.2.1, Or.inl ⟨rfl, by rw [bigMax_ext.2.2.1]; decide⟩⟩
      have hbm_su : (sulp (mkWords Big0 Big1) scale).toRat = pw 971 := by
        rw [hsc0, sulp_toRat_of_normal bigMax_ext.1 bigMax_ext.2.1 (by rw [bigMax_ext.2.2.1]; decide) (Or.inl rfl)]
        unfold F64.lsbExp; rw [bigMax_ext.2.2.1]; exact congrArg pw (by decide)
      have herr0 : Rat.abs ((mkWords Big0 Big1).toRat - VtS) ≤ pw (-1) * (sulp (mkWords Big0 Big1) scale).toRat := by
        rw [hVtS_eq, hbm_su]
        rw [overflowLimit_eq_bigMax_add] at hov hVt_lt_ov
        exact rl4_clamp_err (Rat.le_trans hov hx_le) hVt_lt_ov (pw_pos (-43)) (pw_pos 971) (pw_lt (by decide))
      refine ⟨mkWords Big0 Big1, 0, by omega, ⟨hbm_sv, hsg_any _, fun h => by omega, ?_⟩, hbody⟩
      rw [ite_eq_left rfl]; exact herr0
    · -- Normal `rv' = ofRat x`!
      obtain ⟨rv', hrv'_def⟩ : ∃ z, z = ofRat x := ⟨_, rfl⟩
      rw [← hrv'_def] at hf' hs' hlo' hhi' hbody
      have h107' : scale = 106 → 107 ≤ rv'.bexp := fun hsc => by
        rw [hrv'_def]
        exact h107_of_x_near x hsc (by rw [← hrv'_def]; exact hf') (by rw [← hrv'_def]; exact hs')
          (by rw [← hrv'_def]; exact hlo') (fun _ => by
          have hge916 := h106_ge916 hsc
          have hx_ge := rl4_ge_of_abs_le hxv
          dsimp only [VtS] at hx_ge
          rw [hsc, show ((106 : Nat) : Int) = 106 from rfl] at hx_ge
          exact rl4_sub_le_of_le_sub hge916 hx_ge)
      obtain ⟨hsv', hne0', hsu'⟩ := hmk_sv rv' hf' hs' hlo' hhi' h107'
      have hu_le_2u' : u ≤ 2 * (sulp rv' scale).toRat := by
        rw [hsu']; dsimp only [u]; rw [← pw_one, ← pw_add]
        exact pw_le (by unfold F64.lsbExp; omega)
      have hxv' : Rat.abs (x - VtS) ≤ (2 * pw (-43)) * (sulp rv' scale).toRat :=
        Rat.le_trans hxv (rl4_mul2_le_of_le hu_le_2u' (Rat.le_of_lt (pw_pos (-43))))
      have hne := ofRat_near_err hrv'_def hf' hs' (by omega) hx_ov
      rw [← hsu'] at hne
      have hcore_D : scale = 0 → rv'.bexp = rv.bexp →
          (aadj = d1 ∧ rv'.toRat = (if dsign then rv.toRat + u else rv.toRat - u) ∧
            pw (-1) * u < Rat.abs (rv.toRat - V_t) ∧ Rat.abs (rv.toRat - V_t) ≤ (1 + pw (-48)) * u) ∨
          (rv' = ofRat (if dsign then rv.toRat + aadj.toRat * u else rv.toRat - aadj.toRat * u) ∧
            Rat.abs (aadj.toRat * u - Rat.abs (rv.toRat - V_t)) ≤ pw (-40) * u) := by
        intro hsc0 _; right; refine ⟨hrv'_def, ?_⟩
        have hE_u : Rat.abs (rv.toRat - V_t) = E * u := by
          dsimp only [E, VtS]; rw [hsc0, show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one,
            Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hu_pos), Rat.mul_one]
        rw [hE_u]
        exact Rat.le_trans (rl4_abs_au_err ha_err.1 ha_err.2 (Rat.le_of_lt hu_pos))
          (Rat.mul_le_mul_of_nonneg_right (pw_le (by decide)) (Rat.le_of_lt hu_pos))
      -- Split on `rv'.frac = 0 ∧ VtS ≤ rv'.toRat` (lands in `r' = 0` via quarter-ULP Super-Lemma!) vs `r' = 1`!
      by_cases hpow2_case : rv'.frac = 0 ∧ VtS ≤ rv'.toRat
      · have herr0 : Rat.abs (rv'.toRat - VtS) ≤ pw (-1) * (sulp rv' scale).toRat := by
          have h1 := rl4_pow2_gt_v hpow2_case.2 hxv'
            (Rat.mul_nonneg (Rat.le_of_lt (pw_pos (-2))) (by rw [hsu']; exact Rat.le_of_lt (pw_pos _)))
            (hne.2 hpow2_case.1)
          have hsmall : pw (-2) + 2 * pw (-43) ≤ pw (-1) := by
            have h43 : 2 * pw (-43) ≤ pw (-2) := by rw [← pw_one, ← pw_add]; exact pw_le (by decide)
            have hq : pw (-2) + pw (-2) = pw (-1) := by decide +kernel
            exact rl4_quarter_plus_le h43 hq
          exact Rat.le_trans h1 (rl4_quarter_add_small hsmall (by rw [hsu']; exact Rat.le_of_lt (pw_pos _)))
        have hrank0 : LoopRank rv' V_t scale 0 := ⟨hsv', hsg_any rv', fun h => by omega, by rw [ite_eq_left rfl]; exact herr0⟩
        rw [hbody]
        exact hfinish_or_cont aadj rv' 0 hf' hs' ha_f ha_s
          (Rat.le_trans (by decide +kernel) (Rat.le_of_lt ha_gt1)) (rat_lt_of_le_of_lt ha_le66 (by decide))
          (by omega) hrank0 hcore_D
      · have hdisj : rv'.toRat < VtS ∨ rv'.frac ≠ 0 := by
          by_cases hfr : rv'.frac = 0
          · left; exact Rat.not_le.1 (fun hle => hpow2_case ⟨hfr, hle⟩)
          · right; exact hfr
        have herr1 : Rat.abs (rv'.toRat - VtS) ≤ mkRat 9 10 * (sulp rv' scale).toRat := by
          have htri := rl4_abs_triangle hne.1 hxv'
          have hsmall : pw (-1) + 2 * pw (-43) ≤ mkRat 9 10 := by
            have h43 : 2 * pw (-43) ≤ pw (-4) := by rw [← pw_one, ← pw_add]; exact pw_le (by decide)
            have hsum : pw (-1) + pw (-4) ≤ mkRat 9 10 := by decide +kernel
            exact rl4_add_le_of_le_right h43 hsum
          exact Rat.le_trans htri (rl4_half_add_small hsmall (by rw [hsu']; exact Rat.le_of_lt (pw_pos _)))
        have hrank1 : LoopRank rv' V_t scale 1 :=
          ⟨hsv', hsg_any rv', fun _ => hne0', by rw [ite_eq_right (by decide), ite_eq_left rfl]; exact ⟨herr1, Or.inr hdisj⟩⟩
        rw [hbody]
        exact hfinish_or_cont aadj rv' 1 hf' hs' ha_f ha_s
          (Rat.le_trans (by decide +kernel) (Rat.le_of_lt ha_gt1)) (rat_lt_of_le_of_lt ha_le66 (by decide))
          (by omega) hrank1 hcore_D

/-! ## `adjustStep_normal_spec`: complete non-overflow adjustment step -/

theorem adjustStep_normal_spec {rv : F64} {scale nd bcnd r : Nat} {dsign : Bool} {delta bs : Bigint} {V V_t : Rat}
    (hlp : LoopPre V_t scale) (hVt_lt_ov : V_t < overflowLimit)
    (hmode : (bcnd = nd ∧ V = V_t) ∨ (nd < bcnd ∧ 0 < V - V_t ∧ V - V_t < pw (-56) * V_t))
    (hrank : LoopRank rv V_t scale r)
    (hgt : pw (-1) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int)))
    (hbs_n : Normal bs) (hdelta_n : Normal delta) (hbs_pos : 0 < bs.val)
    (hratio : (delta.val : Rat) / (bs.val : Rat) = 2 * Rat.abs (rv.toRat - V_t * pw (scale : Int)) / (sulp rv scale).toRat)
    (hdsign : dsign = true ↔ rv.toRat < V_t * pw (scale : Int)) :
    StepDone scale nd V (adjustStep rv scale nd bcnd dsign delta bs) ∨
    ∃ (rv' : F64) (r' : Nat), r' < r ∧ LoopRank rv' V_t scale r' ∧
      adjustStep rv scale nd bcnd dsign delta bs = .cont rv' bcnd := by
  by_cases hsub : scale = 106 ∧ rv.bexp ≤ 106
  · rcases hsub with ⟨rfl, hbe_le⟩
    exact Or.inr (adjust_sub106_spec hlp hrank hbe_le hgt hbs_n hdelta_n hbs_pos hratio hdsign)
  · have hnorm : scale = 0 ∨ 107 ≤ rv.bexp := by
      rcases hrank.1.2.2 with ⟨h, _⟩ | ⟨h, _⟩
      · left; exact h
      · right; omega
    exact adjust_normal_spec hlp hVt_lt_ov hmode hrank hnorm hgt hbs_n hdelta_n hbs_pos hratio hdsign

end PyLean.Binary64
