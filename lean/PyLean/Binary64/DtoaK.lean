import PyLean.Binary64.DtoaD2b
import PyLean.Binary64.DtoaKCheck

/-!
Exact bounds on `ds`, `k1`, `k`, and `k_check` in `_Py_dg_dtoa` for every
positive finite nonzero `F64` (normal and subnormal), backed by the standalone
kernel-checked certificate in `DtoaKCheck.lean`.
-/

namespace PyLean.Binary64

open F64 Bigint

/-- Exact rational linear approximation of `log10(d2 * 2^i1)` used by `_Py_dg_dtoa`. -/
def dsLin (d2 : Rat) (i1 : Int) : Rat :=
  (d2 - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
    mkRat 1760912590558 (10 ^ 13) +
    (i1 : Rat) * mkRat 301029995663981 (10 ^ 15)

private theorem rat_inv_lt_of_lt {a b : Rat} (ha : 0 < a) (h : a < b) : b⁻¹ < a⁻¹ := by
  have hb : 0 < b := rat_lt_of_lt_of_le ha (Rat.le_of_lt h)
  have h1 : a⁻¹ * a < a⁻¹ * b := Rat.mul_lt_mul_of_pos_left h (rat_inv_pos ha)
  rw [Rat.inv_mul_cancel a (Rat.ne_of_gt ha)] at h1
  have h2 : (1 : Rat) * b⁻¹ < (a⁻¹ * b) * b⁻¹ :=
    Rat.mul_lt_mul_of_pos_right h1 (rat_inv_pos hb)
  rw [Rat.one_mul, Rat.mul_assoc, Rat.mul_inv_cancel b (Rat.ne_of_gt hb), Rat.mul_one] at h2
  exact h2

private theorem rat_add_le_add' {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d) : a + c ≤ b + d :=
  Rat.le_trans (Rat.add_le_add_right.2 h1) (Rat.add_le_add_left.2 h2)

private theorem rat_sub_telescope (x a b p q : Rat) :
    x - (a + b) + ((a - p) + (b - q)) = x - (p + q) := by
  rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.sub_eq_add_neg,
    Rat.neg_add, Rat.neg_add]
  rw [Rat.add_assoc x]
  congr 1
  rw [Rat.add_comm (a + -p) (b + -q), Rat.add_assoc (-a) (-b),
    ← Rat.add_assoc (-b) (b + -q), ← Rat.add_assoc (-b) b (-q),
    Rat.neg_add_cancel, Rat.zero_add, Rat.add_comm (-q) (a + -p),
    ← Rat.add_assoc (-a) (a + -p) (-q), ← Rat.add_assoc (-a) a (-p),
    Rat.neg_add_cancel, Rat.zero_add]

theorem rat_lt_floor_add_one (q : Rat) : q < (q.floor : Rat) + 1 := by
  have h := Rat.lt_floor_add_one q
  rwa [Rat.intCast_add, show ((1 : Int) : Rat) = 1 by decide +kernel] at h

theorem truncInt_eq_ceil_of_lt_zero {x : F64} (hf : x.isFinite = true) (hneg : x.toRat < 0) :
    x.truncInt = x.ceilInt := by
  unfold F64.truncInt
  cases hs : x.sign
  · exfalso
    rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at hneg
    have hnn := Rat.mul_nonneg (Rat.natCast_nonneg (a := x.mant)) (Rat.le_of_lt (pw_pos x.lsbExp))
    exact Rat.not_lt.2 hnn hneg
  · rfl

theorem truncInt_eq_floor_of_nonneg {x : F64} (hf : x.isFinite = true) (hnn : 0 ≤ x.toRat) :
    x.truncInt = x.floorInt := by
  unfold F64.truncInt
  cases hs : x.sign
  · rfl
  · have hnp : x.toRat ≤ 0 := by
      rw [toRat_of_finite hf, hs, ite_eq_left rfl]
      have h := Rat.neg_le_neg (Rat.mul_nonneg (Rat.natCast_nonneg (a := x.mant)) (Rat.le_of_lt (pw_pos x.lsbExp)))
      rwa [Rat.neg_zero] at h
    have hz : x.toRat = 0 := Rat.le_antisymm hnp hnn
    change x.ceilInt = x.floorInt
    unfold F64.ceilInt F64.floorInt
    rw [hz]; decide +kernel

theorem ds_approx (d2 : F64) (i1 : Int)
    (hd2f : d2.isFinite = true) (hd2lo : 1 ≤ d2.toRat) (hd2hi : d2.toRat < 2)
    (hi1_lo : -1074 ≤ i1) (hi1_hi : i1 ≤ 1023) :
    let ds := F64.add
      (F64.add (F64.mul (F64.sub d2 (F64.ofBits 0x3ff8000000000000))
          (F64.ofRat (mkRat 289529654602168 (10 ^ 15))))
        (F64.ofRat (mkRat 1760912590558 (10 ^ 13))))
      (F64.mul (F64.ofInt i1) (F64.ofRat (mkRat 301029995663981 (10 ^ 15))))
    ds.isFinite = true ∧ Rat.abs (ds.toRat - dsLin d2.toRat i1) < mkRat 1 (10 ^ 10) := by
  intro ds
  let c1Q := mkRat 289529654602168 (10 ^ 15)
  let c2Q := mkRat 1760912590558 (10 ^ 13)
  let c3Q := mkRat 301029995663981 (10 ^ 15)
  have hc15f : (F64.ofBits 0x3ff8000000000000).isFinite = true := by decide +kernel
  have hc15r : (F64.ofBits 0x3ff8000000000000).toRat = 3 / 2 := by decide +kernel
  have hsub_bd0 : Rat.abs (d2.toRat + -(3 / 2)) ≤ pw 9 := by
    have : (1 / 2 : Rat) ≤ pw 9 := by decide +kernel
    rw [abs_eq_ite]; split <;> grind
  have hsub_fin : (F64.sub d2 (F64.ofBits 0x3ff8000000000000)).isFinite = true := by
    unfold F64.sub; rw [add_of_finite hd2f (by rw [neg_isFinite]; exact hc15f)]
    by_cases hz : d2.toRat + (F64.ofBits 0x3ff8000000000000).neg.toRat = 0
    · rw [ite_eq_left hz]; exact zero_isFinite _
    · rw [ite_eq_right hz, toRat_neg, hc15r]; exact ofRat_isFinite_le_512 hsub_bd0
  have hsub_err : Rat.abs ((F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat - (d2.toRat - 3 / 2)) ≤ pw (-44) := by
    unfold F64.sub; rw [add_of_finite hd2f (by rw [neg_isFinite]; exact hc15f)]
    by_cases hz : d2.toRat + (F64.ofBits 0x3ff8000000000000).neg.toRat = 0
    · rw [ite_eq_left hz]; rw [toRat_neg, hc15r] at hz
      rw [zero_toRat, show d2.toRat - 3 / 2 = d2.toRat + -(3 / 2) by grind, hz]
      simp only [Rat.sub_self, abs_of_nonneg (Rat.le_refl : (0 : Rat) ≤ 0)]
      exact Rat.le_of_lt (pw_pos (-44))
    · rw [ite_eq_right hz, toRat_neg, hc15r, show d2.toRat - 3 / 2 = d2.toRat + -(3 / 2) by grind]
      exact (ofRat_err_le_512 hsub_bd0).2
  have hc1 := ofRat_err_le_512 (q := c1Q) (by decide +kernel)
  have hc2 := ofRat_err_le_512 (q := c2Q) (by decide +kernel)
  have hc3 := ofRat_err_le_512 (q := c3Q) (by decide +kernel)
  have hc1_abs : Rat.abs ((F64.ofRat c1Q).toRat - c1Q) ≤ pw (-44) := hc1.2
  have hc2_abs : Rat.abs ((F64.ofRat c2Q).toRat - c2Q) ≤ pw (-44) := hc2.2
  have hc3_abs : Rat.abs ((F64.ofRat c3Q).toRat - c3Q) ≤ pw (-44) := hc3.2
  have h1_c1 : (0 : Rat) ≤ c1Q ∧ c1Q ≤ 1 := by decide +kernel
  have h1_c2 : (0 : Rat) ≤ c2Q ∧ c2Q ≤ 1 := by decide +kernel
  have h1_c3 : (0 : Rat) ≤ c3Q ∧ c3Q ≤ 1 := by decide +kernel
  have hd_half : Rat.abs (d2.toRat - 3 / 2) ≤ 1 / 2 := by rw [abs_eq_ite]; split <;> grind
  have hd_c1_bd : Rat.abs ((d2.toRat - 3 / 2) * c1Q) ≤ 1 := by
    rw [abs_mul, abs_of_nonneg h1_c1.1]
    have := Rat.mul_le_mul_of_nonneg_right hd_half h1_c1.1
    have := Rat.mul_le_mul_of_nonneg_left h1_c1.2 (by decide +kernel : (0 : Rat) ≤ 1 / 2)
    grind
  have hm1_p : (F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat * (F64.ofRat c1Q).toRat =
      ((F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat - (d2.toRat - 3 / 2)) * (F64.ofRat c1Q).toRat +
      (d2.toRat - 3 / 2) * ((F64.ofRat c1Q).toRat - c1Q) +
      (d2.toRat - 3 / 2) * c1Q := by grind
  have hm1_err : Rat.abs ((F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat * (F64.ofRat c1Q).toRat -
      (d2.toRat - 3 / 2) * c1Q) ≤ 3 * pw (-44) := by
    rw [hm1_p, show _ - (d2.toRat - 3 / 2) * c1Q =
      ((F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat - (d2.toRat - 3 / 2)) * (F64.ofRat c1Q).toRat +
      (d2.toRat - 3 / 2) * ((F64.ofRat c1Q).toRat - c1Q) by grind]
    have hc1f_abs : Rat.abs (F64.ofRat c1Q).toRat ≤ 2 := by
      have htri := abs_triangle ((F64.ofRat c1Q).toRat - c1Q) c1Q
      have h44 : pw (-44) ≤ 1 := by decide +kernel
      have hsum : (F64.ofRat c1Q).toRat - c1Q + c1Q = (F64.ofRat c1Q).toRat := by
        rw [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.neg_add_cancel, Rat.add_zero]
      rw [hsum, abs_of_nonneg h1_c1.1] at htri
      have hadd := rat_add_le_add' (Rat.le_trans hc1_abs h44) h1_c1.2
      rw [show (1 : Rat) + 1 = 2 by decide +kernel] at hadd
      exact Rat.le_trans htri hadd
    have e1 : Rat.abs (((F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat - (d2.toRat - 3 / 2)) * (F64.ofRat c1Q).toRat) ≤ 2 * pw (-44) := by
      rw [abs_mul]
      have h1 := Rat.mul_le_mul_of_nonneg_right hsub_err (abs_nonneg (F64.ofRat c1Q).toRat)
      have h2 := Rat.mul_le_mul_of_nonneg_left hc1f_abs (Rat.le_of_lt (pw_pos (-44)))
      rw [Rat.mul_comm (pw (-44)) 2] at h2
      exact Rat.le_trans h1 h2
    have e2 : Rat.abs ((d2.toRat - 3 / 2) * ((F64.ofRat c1Q).toRat - c1Q)) ≤ pw (-44) := by
      rw [abs_mul]
      have hd : Rat.abs (d2.toRat - 3 / 2) ≤ 1 := Rat.le_trans hd_half (by decide +kernel)
      have h1 := Rat.mul_le_mul_of_nonneg_right hd (abs_nonneg ((F64.ofRat c1Q).toRat - c1Q))
      rw [Rat.one_mul] at h1
      exact Rat.le_trans h1 hc1_abs
    have htri := abs_triangle
      (((F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat - (d2.toRat - 3 / 2)) * (F64.ofRat c1Q).toRat)
      ((d2.toRat - 3 / 2) * ((F64.ofRat c1Q).toRat - c1Q))
    have hadd := rat_add_le_add' e1 e2
    have h3 : 2 * pw (-44) + pw (-44) = 3 * pw (-44) := by
      have := Rat.add_mul (2 : Rat) 1 (pw (-44))
      rw [Rat.one_mul, show (2 : Rat) + 1 = 3 by decide +kernel] at this
      exact this.symm
    rw [h3] at hadd
    exact Rat.le_trans htri hadd
  let t1 := F64.mul (F64.sub d2 (F64.ofBits 0x3ff8000000000000)) (F64.ofRat c1Q)
  have ht1_bd : Rat.abs ((F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat * (F64.ofRat c1Q).toRat) ≤ pw 9 := by
    have := abs_triangle ((F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat * (F64.ofRat c1Q).toRat - (d2.toRat - 3 / 2) * c1Q) ((d2.toRat - 3 / 2) * c1Q)
    have h44 : 3 * pw (-44) ≤ 1 := by decide +kernel
    have hp9 : (2 : Rat) ≤ pw 9 := by decide +kernel
    grind
  have ht1_f : t1.isFinite = true := by
    change (F64.mul _ _).isFinite = true; rw [mul_of_finite hsub_fin hc1.1]
    by_cases hz : (F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat * (F64.ofRat c1Q).toRat = 0
    · rw [ite_eq_left hz]; exact zero_isFinite _
    · rw [ite_eq_right hz]; exact ofRat_isFinite_le_512 ht1_bd
  have ht1_e : Rat.abs (t1.toRat - (d2.toRat - 3 / 2) * c1Q) ≤ 4 * pw (-44) := by
    have hrnd : Rat.abs (t1.toRat - (F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat * (F64.ofRat c1Q).toRat) ≤ pw (-44) := by
      change Rat.abs ((F64.mul _ _).toRat - _) ≤ _; rw [mul_of_finite hsub_fin hc1.1]
      by_cases hz : (F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat * (F64.ofRat c1Q).toRat = 0
      · rw [ite_eq_left hz, zero_toRat, hz, Rat.sub_self, abs_of_nonneg (Rat.le_refl : (0 : Rat) ≤ 0)]
        exact Rat.le_of_lt (pw_pos (-44))
      · rw [ite_eq_right hz]; exact (ofRat_err_le_512 ht1_bd).2
    have := abs_triangle (t1.toRat - (F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat * (F64.ofRat c1Q).toRat)
      ((F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat * (F64.ofRat c1Q).toRat - (d2.toRat - 3 / 2) * c1Q)
    grind
  let t2 := F64.add t1 (F64.ofRat c2Q)
  have ht2_bd : Rat.abs (t1.toRat + (F64.ofRat c2Q).toRat) ≤ pw 9 := by
    have ha2 := abs_triangle (t1.toRat - (d2.toRat - 3 / 2) * c1Q) ((d2.toRat - 3 / 2) * c1Q)
    have hs1 : t1.toRat - (d2.toRat - 3 / 2) * c1Q + (d2.toRat - 3 / 2) * c1Q = t1.toRat := by
      rw [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.neg_add_cancel, Rat.add_zero]
    rw [hs1] at ha2
    have ha3 := abs_triangle ((F64.ofRat c2Q).toRat - c2Q) c2Q
    have hs2 : (F64.ofRat c2Q).toRat - c2Q + c2Q = (F64.ofRat c2Q).toRat := by
      rw [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.neg_add_cancel, Rat.add_zero]
    rw [hs2, abs_of_nonneg h1_c2.1] at ha3
    have ha4 := abs_triangle t1.toRat (F64.ofRat c2Q).toRat
    have h44 : 4 * pw (-44) ≤ 1 := by decide +kernel
    have h44' : pw (-44) ≤ 1 := by decide +kernel
    have hp9 : (4 : Rat) ≤ pw 9 := by decide +kernel
    have ht1_a : Rat.abs t1.toRat ≤ 2 := by
      have h := rat_add_le_add' (Rat.le_trans ht1_e h44) hd_c1_bd
      rw [show (1 : Rat) + 1 = 2 by decide +kernel] at h
      exact Rat.le_trans ha2 h
    have hc2_a : Rat.abs (F64.ofRat c2Q).toRat ≤ 2 := by
      have h := rat_add_le_add' (Rat.le_trans hc2_abs h44') h1_c2.2
      rw [show (1 : Rat) + 1 = 2 by decide +kernel] at h
      exact Rat.le_trans ha3 h
    have ht12 := rat_add_le_add' ht1_a hc2_a
    rw [show (2 : Rat) + 2 = 4 by decide +kernel] at ht12
    exact Rat.le_trans ha4 (Rat.le_trans ht12 hp9)
  have ht2_f : t2.isFinite = true := by
    change (F64.add _ _).isFinite = true; rw [add_of_finite ht1_f hc2.1]
    by_cases hz : t1.toRat + (F64.ofRat c2Q).toRat = 0
    · rw [ite_eq_left hz]; exact zero_isFinite _
    · rw [ite_eq_right hz]; exact ofRat_isFinite_le_512 ht2_bd
  have ht2_e : Rat.abs (t2.toRat - ((d2.toRat - 3 / 2) * c1Q + c2Q)) ≤ 6 * pw (-44) := by
    have hrnd : Rat.abs (t2.toRat - (t1.toRat + (F64.ofRat c2Q).toRat)) ≤ pw (-44) := by
      change Rat.abs ((F64.add _ _).toRat - _) ≤ _; rw [add_of_finite ht1_f hc2.1]
      by_cases hz : t1.toRat + (F64.ofRat c2Q).toRat = 0
      · rw [ite_eq_left hz, zero_toRat, hz, Rat.sub_self, abs_of_nonneg (Rat.le_refl : (0 : Rat) ≤ 0)]
        exact Rat.le_of_lt (pw_pos (-44))
      · rw [ite_eq_right hz]; exact (ofRat_err_le_512 ht2_bd).2
    have htr1 := abs_triangle (t2.toRat - (t1.toRat + (F64.ofRat c2Q).toRat))
      ((t1.toRat - (d2.toRat - 3 / 2) * c1Q) + ((F64.ofRat c2Q).toRat - c2Q))
    have htr2 := abs_triangle (t1.toRat - (d2.toRat - 3 / 2) * c1Q) ((F64.ofRat c2Q).toRat - c2Q)
    rw [rat_sub_telescope] at htr1
    have hadd1 := rat_add_le_add' ht1_e hc2_abs
    have h41 : 4 * pw (-44) + pw (-44) = 5 * pw (-44) := by
      have := Rat.add_mul (4 : Rat) 1 (pw (-44))
      rw [Rat.one_mul, show (4 : Rat) + 1 = 5 by decide +kernel] at this; exact this.symm
    rw [h41] at hadd1
    have hadd2 := rat_add_le_add' hrnd (Rat.le_trans htr2 hadd1)
    have h15 : pw (-44) + 5 * pw (-44) = 6 * pw (-44) := by
      have := Rat.add_mul (1 : Rat) 5 (pw (-44))
      rw [Rat.one_mul, show (1 : Rat) + 5 = 6 by decide +kernel] at this; exact this.symm
    rw [h15] at hadd2
    exact Rat.le_trans htr1 hadd2
  obtain ⟨hi1f, hi1r⟩ := ofInt_small (n := i1) (by omega)
  let t3 := F64.mul (F64.ofInt i1) (F64.ofRat c3Q)
  have hi1_abs : Rat.abs (i1 : Rat) ≤ 1074 := by
    rw [abs_intCast]; exact_mod_cast (by omega : i1.natAbs ≤ 1074)
  have hc3_lt : c3Q ≤ 1 / 3 := by decide +kernel
  have h3c : Rat.abs ((i1 : Rat) * c3Q) ≤ 358 := by
    rw [abs_mul, abs_of_nonneg h1_c3.1]
    have h1 := Rat.mul_le_mul_of_nonneg_right hi1_abs h1_c3.1
    have h2 := Rat.mul_le_mul_of_nonneg_left hc3_lt (by decide +kernel : (0 : Rat) ≤ 1074)
    have h3 : (1074 : Rat) * (1 / 3) = 358 := by decide +kernel
    exact Rat.le_trans h1 (Rat.le_trans h2 (h3 ▸ Rat.le_refl))
  have ht3_pre : Rat.abs ((i1 : Rat) * (F64.ofRat c3Q).toRat - (i1 : Rat) * c3Q) ≤ 1074 * pw (-44) := by
    rw [show (i1 : Rat) * (F64.ofRat c3Q).toRat - (i1 : Rat) * c3Q =
      (i1 : Rat) * ((F64.ofRat c3Q).toRat - c3Q) by grind, abs_mul]
    calc Rat.abs (i1 : Rat) * Rat.abs ((F64.ofRat c3Q).toRat - c3Q)
        ≤ 1074 * Rat.abs ((F64.ofRat c3Q).toRat - c3Q) := Rat.mul_le_mul_of_nonneg_right hi1_abs (abs_nonneg _)
      _ ≤ 1074 * pw (-44) := Rat.mul_le_mul_of_nonneg_left hc3_abs (by decide)
  have ht3_bd : Rat.abs ((i1 : Rat) * (F64.ofRat c3Q).toRat) ≤ pw 9 := by
    have h2 := abs_triangle ((i1 : Rat) * (F64.ofRat c3Q).toRat - (i1 : Rat) * c3Q) ((i1 : Rat) * c3Q)
    have h44 : 1074 * pw (-44) ≤ 1 := by decide +kernel
    have hp9 : (359 : Rat) ≤ pw 9 := by decide +kernel
    grind
  have ht3_f : t3.isFinite = true := by
    change (F64.mul _ _).isFinite = true; rw [mul_of_finite hi1f hc3.1, hi1r]
    by_cases hz : (i1 : Rat) * (F64.ofRat c3Q).toRat = 0
    · rw [ite_eq_left hz]; exact zero_isFinite _
    · rw [ite_eq_right hz]; exact ofRat_isFinite_le_512 ht3_bd
  have ht3_e : Rat.abs (t3.toRat - (i1 : Rat) * c3Q) ≤ 1075 * pw (-44) := by
    have hrnd : Rat.abs (t3.toRat - (i1 : Rat) * (F64.ofRat c3Q).toRat) ≤ pw (-44) := by
      change Rat.abs ((F64.mul _ _).toRat - _) ≤ _; rw [mul_of_finite hi1f hc3.1, hi1r]
      by_cases hz : (i1 : Rat) * (F64.ofRat c3Q).toRat = 0
      · rw [ite_eq_left hz, zero_toRat, hz, Rat.sub_self, abs_of_nonneg (Rat.le_refl : (0 : Rat) ≤ 0)]
        exact Rat.le_of_lt (pw_pos (-44))
      · rw [ite_eq_right hz]; exact (ofRat_err_le_512 ht3_bd).2
    have := abs_triangle (t3.toRat - (i1 : Rat) * (F64.ofRat c3Q).toRat)
      ((i1 : Rat) * (F64.ofRat c3Q).toRat - (i1 : Rat) * c3Q)
    grind
  have hds_bd : Rat.abs (t2.toRat + t3.toRat) ≤ pw 9 := by
    have h2c : Rat.abs ((d2.toRat - 3 / 2) * c1Q + c2Q) ≤ 2 := by
      have := abs_triangle ((d2.toRat - 3 / 2) * c1Q) c2Q
      rw [abs_of_nonneg h1_c2.1] at this; grind
    have ha := abs_triangle (t2.toRat - ((d2.toRat - 3 / 2) * c1Q + c2Q)) ((d2.toRat - 3 / 2) * c1Q + c2Q)
    have hb := abs_triangle (t3.toRat - (i1 : Rat) * c3Q) ((i1 : Rat) * c3Q)
    have hc := abs_triangle t2.toRat t3.toRat
    have h44 : 1081 * pw (-44) ≤ 1 := by decide +kernel
    have hp9 : (361 : Rat) ≤ pw 9 := by decide +kernel
    grind
  change (F64.add t2 t3).isFinite = true ∧
    Rat.abs ((F64.add t2 t3).toRat - (((d2.toRat - 3 / 2) * c1Q + c2Q) + (i1 : Rat) * c3Q)) < mkRat 1 (10 ^ 10)
  have hds_f : (F64.add t2 t3).isFinite = true := by
    rw [add_of_finite ht2_f ht3_f]
    by_cases hz : t2.toRat + t3.toRat = 0
    · rw [ite_eq_left hz]; exact zero_isFinite _
    · rw [ite_eq_right hz]; exact ofRat_isFinite_le_512 hds_bd
  have hds_e : Rat.abs ((F64.add t2 t3).toRat - (t2.toRat + t3.toRat)) ≤ pw (-44) := by
    rw [add_of_finite ht2_f ht3_f]
    by_cases hz : t2.toRat + t3.toRat = 0
    · rw [ite_eq_left hz, zero_toRat, hz, Rat.sub_self, abs_of_nonneg (Rat.le_refl : (0 : Rat) ≤ 0)]
      exact Rat.le_of_lt (pw_pos (-44))
    · rw [ite_eq_right hz]; exact (ofRat_err_le_512 hds_bd).2
  refine ⟨hds_f, ?_⟩
  have htr1 := abs_triangle ((F64.add t2 t3).toRat - (t2.toRat + t3.toRat))
    ((t2.toRat - ((d2.toRat - 3 / 2) * c1Q + c2Q)) + (t3.toRat - (i1 : Rat) * c3Q))
  have htr2 := abs_triangle (t2.toRat - ((d2.toRat - 3 / 2) * c1Q + c2Q)) (t3.toRat - (i1 : Rat) * c3Q)
  have hfinal : 1082 * pw (-44) < mkRat 1 (10 ^ 10) := by decide +kernel
  grind

/-! ### Kernel-checked `log10(2)` and `k ∈ [-324, 309]` lower-bound tables -/

theorem pow2_485_lt : 2 ^ 485 < 10 ^ 146 := by decide +kernel
theorem pow10_643_lt : 10 ^ 643 < 2 ^ 2136 := by decide +kernel

private theorem rat_pow_le_nat {x y : Rat} (hx : 0 ≤ x) (hxy : x ≤ y) : ∀ n : Nat, x ^ n ≤ y ^ n
  | 0 => by simp
  | n + 1 => by
    have ih := rat_pow_le_nat hx hxy n
    have hxn : 0 ≤ x ^ n := by
      clear ih
      induction n with
      | zero => simp; decide +kernel
      | succ k ihk => rw [Rat.pow_succ]; exact Rat.mul_nonneg ihk hx
    rw [Rat.pow_succ, Rat.pow_succ]
    calc x ^ n * x ≤ y ^ n * x := Rat.mul_le_mul_of_nonneg_right ih hx
      _ ≤ y ^ n * y := Rat.mul_le_mul_of_nonneg_left hxy (Rat.le_trans hxn ih)

private theorem pw_mul_nat (a : Int) : ∀ n : Nat, pw (a * (n : Int)) = (pw a) ^ n
  | 0 => by simp
  | n + 1 => by
    rw [show a * ((n + 1 : Nat) : Int) = a * (n : Int) + a by rw [Int.natCast_add, Int.natCast_one, Int.mul_add, Int.mul_one], pw_add, pw_mul_nat a n, Rat.pow_succ]

private theorem pow10Q_mul_nat (a : Int) : ∀ n : Nat, pow10Q (a * (n : Int)) = (pow10Q a) ^ n
  | 0 => by simp [pow10Q_zero]
  | n + 1 => by
    rw [show a * ((n + 1 : Nat) : Int) = a * (n : Int) + a by rw [Int.natCast_add, Int.natCast_one, Int.mul_add, Int.mul_one], pow10Q_add, pow10Q_mul_nat a n, Rat.pow_succ]

theorem pow10_le_pw_log {a b : Int} (h : pow10Q b ≤ pw a) :
    (b : Rat) ≤ (a : Rat) * (if 0 ≤ a then mkRat 146 485 else mkRat 643 2136) := by
  by_cases ha : 0 ≤ a <;> by_cases hb : 0 ≤ b
  · simp only [ha, ↓reduceIte]
    have hmn : 10 ^ b.toNat ≤ 2 ^ a.toNat := by
      have : ((10 ^ b.toNat : Nat) : Rat) ≤ ((2 ^ a.toNat : Nat) : Rat) := by
        rw [← pow10Q_natCast, ← pw_natCast,
          show (b.toNat : Int) = b by omega, show (a.toNat : Int) = a by omega]; exact h
      exact Rat.natCast_le_natCast.1 this
    have hpow : (10 ^ b.toNat) ^ 146 ≤ (2 ^ a.toNat) ^ 146 := Nat.pow_le_pow_left hmn 146
    rw [← Nat.pow_mul, ← Nat.pow_mul] at hpow
    have h3 : 2 ^ (485 * b.toNat) ≤ 10 ^ (b.toNat * 146) := by
      rw [Nat.mul_comm b.toNat 146, Nat.pow_mul, Nat.pow_mul]
      exact Nat.pow_le_pow_left (Nat.le_of_lt pow2_485_lt) b.toNat
    have h4 : 485 * b.toNat ≤ a.toNat * 146 := by
      refine Classical.byContradiction fun hc => ?_
      have := Nat.pow_lt_pow_right (by decide : 1 < 2) (show a.toNat * 146 < 485 * b.toNat by omega)
      omega
    have h4i : (b : Rat) * 485 ≤ (a : Rat) * 146 := by
      have hi : ((b * 485 : Int) : Rat) ≤ ((a * 146 : Int) : Rat) := Rat.intCast_le_intCast.2 (by omega)
      rw [Rat.intCast_mul, Rat.intCast_mul, show ((485 : Int) : Rat) = 485 by decide +kernel,
        show ((146 : Int) : Rat) = 146 by decide +kernel] at hi
      exact hi
    have hmk : mkRat 146 485 = (146 : Rat) / 485 := Rat.mkRat_eq_div 146 485
    rw [hmk]
    apply rat_le_of_mul_le_mul_right' _ (by decide : (0 : Rat) < 485)
    have : (a : Rat) * (146 / 485) * 485 = (a : Rat) * 146 := by grind
    rw [this]; exact h4i
  · simp only [ha, ↓reduceIte]
    have hb0 : (b : Rat) ≤ 0 := Rat.intCast_nonpos.2 (by omega)
    have ha0 : 0 ≤ (a : Rat) := Rat.intCast_nonneg.2 ha
    have hmk : (0 : Rat) ≤ mkRat 146 485 := by decide +kernel
    have := Rat.mul_nonneg ha0 hmk; grind
  · exfalso
    have hlt1 : pw a < 1 := by rw [← pw_zero]; exact pw_lt (by omega)
    have hge1 : (1 : Rat) ≤ pow10Q b := by rw [← pow10Q_zero]; exact pow10Q_le hb
    exact Rat.not_lt.2 (Rat.le_trans hge1 h) hlt1
  · by_cases h0 : a = 0
    · subst h0
      have hb0 : b ≤ 0 := by
        refine Classical.byContradiction fun hc => ?_
        have := pow10Q_le (a := 1) (b := b) (by omega)
        rw [pow10Q_one, pw_zero] at *; grind
      simp [Rat.intCast_nonpos.2 hb0]
    · have han : ¬ (0 : Int) ≤ a := by omega
      simp only [han, ↓reduceIte]
      have h1 : (pw a)⁻¹ ≤ (pow10Q b)⁻¹ := rat_inv_le_of_le (pow10Q_pos b) h
      rw [← pw_neg, ← pow10Q_neg] at h1
      have hmn : 2 ^ (-a).toNat ≤ 10 ^ (-b).toNat := by
        have : ((2 ^ (-a).toNat : Nat) : Rat) ≤ ((10 ^ (-b).toNat : Nat) : Rat) := by
          rw [← pw_natCast, ← pow10Q_natCast,
            show ((-a).toNat : Int) = -a by omega, show ((-b).toNat : Int) = -b by omega]; exact h1
        exact Rat.natCast_le_natCast.1 this
      have hpow : (2 ^ (-a).toNat) ^ 643 ≤ (10 ^ (-b).toNat) ^ 643 := Nat.pow_le_pow_left hmn 643
      rw [← Nat.pow_mul, ← Nat.pow_mul] at hpow
      have h3 : 10 ^ ((-b).toNat * 643) ≤ 2 ^ (2136 * (-b).toNat) := by
        rw [Nat.mul_comm (-b).toNat 643, Nat.pow_mul, Nat.pow_mul]
        exact Nat.pow_le_pow_left (Nat.le_of_lt pow10_643_lt) (-b).toNat
      have h4 : (-a).toNat * 643 ≤ 2136 * (-b).toNat := by
        refine Classical.byContradiction fun hc => ?_
        have := Nat.pow_lt_pow_right (by decide : 1 < 2) (show 2136 * (-b).toNat < (-a).toNat * 643 by omega)
        omega
      have h4i : (b : Rat) * 2136 ≤ (a : Rat) * 643 := by
        have hi : ((b * 2136 : Int) : Rat) ≤ ((a * 643 : Int) : Rat) := Rat.intCast_le_intCast.2 (by omega)
        rw [Rat.intCast_mul, Rat.intCast_mul, show ((2136 : Int) : Rat) = 2136 by decide +kernel,
          show ((643 : Int) : Rat) = 643 by decide +kernel] at hi
        exact hi
      have hmk : mkRat 643 2136 = (643 : Rat) / 2136 := Rat.mkRat_eq_div 643 2136
      rw [hmk]
      apply rat_le_of_mul_le_mul_right' _ (by decide : (0 : Rat) < 2136)
      have : (a : Rat) * (643 / 2136) * 2136 = (a : Rat) * 643 := by grind
      rw [this]; exact h4i

theorem pw_le_pow10_log {a b : Int} (h : pw a ≤ pow10Q b) :
    (a : Rat) * (if 0 ≤ a then mkRat 643 2136 else mkRat 146 485) ≤ (b : Rat) := by
  by_cases ha : 0 ≤ a <;> by_cases hb : 0 ≤ b
  · simp only [ha, ↓reduceIte]
    have hmn : 2 ^ a.toNat ≤ 10 ^ b.toNat := by
      have : ((2 ^ a.toNat : Nat) : Rat) ≤ ((10 ^ b.toNat : Nat) : Rat) := by
        rw [← pw_natCast, ← pow10Q_natCast,
          show (a.toNat : Int) = a by omega, show (b.toNat : Int) = b by omega]; exact h
      exact Rat.natCast_le_natCast.1 this
    have hpow : (2 ^ a.toNat) ^ 643 ≤ (10 ^ b.toNat) ^ 643 := Nat.pow_le_pow_left hmn 643
    rw [← Nat.pow_mul, ← Nat.pow_mul] at hpow
    have h3 : 10 ^ (b.toNat * 643) ≤ 2 ^ (2136 * b.toNat) := by
      rw [Nat.mul_comm b.toNat 643, Nat.pow_mul, Nat.pow_mul]
      exact Nat.pow_le_pow_left (Nat.le_of_lt pow10_643_lt) b.toNat
    have h4 : a.toNat * 643 ≤ 2136 * b.toNat := by
      refine Classical.byContradiction fun hc => ?_
      have := Nat.pow_lt_pow_right (by decide : 1 < 2) (show 2136 * b.toNat < a.toNat * 643 by omega)
      omega
    have h4i : (a : Rat) * 643 ≤ (b : Rat) * 2136 := by
      have hi : ((a * 643 : Int) : Rat) ≤ ((b * 2136 : Int) : Rat) := Rat.intCast_le_intCast.2 (by omega)
      rw [Rat.intCast_mul, Rat.intCast_mul, show ((643 : Int) : Rat) = 643 by decide +kernel,
        show ((2136 : Int) : Rat) = 2136 by decide +kernel] at hi
      exact hi
    have hmk : mkRat 643 2136 = (643 : Rat) / 2136 := Rat.mkRat_eq_div 643 2136
    rw [hmk]
    apply rat_le_of_mul_le_mul_right' _ (by decide : (0 : Rat) < 2136)
    have : (a : Rat) * (643 / 2136) * 2136 = (a : Rat) * 643 := by grind
    rw [this]; exact h4i
  · exfalso
    have hlt1 : pow10Q b < 1 := by rw [← pow10Q_zero]; exact pow10Q_lt (by omega)
    have hge1 : (1 : Rat) ≤ pw a := by rw [← pw_zero]; exact pw_le ha
    exact Rat.not_lt.2 (Rat.le_trans hge1 h) hlt1
  · by_cases h0 : a = 0
    · subst h0; simp; exact Rat.intCast_nonneg.2 hb
    · have han : ¬ (0 : Int) ≤ a := by omega
      simp only [han, ↓reduceIte]
      have ha0 : (a : Rat) ≤ 0 := Rat.intCast_nonpos.2 (by omega)
      have hb0 : 0 ≤ (b : Rat) := Rat.intCast_nonneg.2 hb
      have hmk : (0 : Rat) ≤ mkRat 146 485 := by decide +kernel
      have := Rat.mul_le_mul_of_nonneg_right ha0 hmk; rw [Rat.zero_mul] at this
      grind
  · by_cases h0 : a = 0
    · subst h0
      have hb0 : 0 ≤ b := by
        refine Classical.byContradiction fun hc => ?_
        have := pow10Q_lt (a := b) (b := 0) (by omega)
        rw [pow10Q_zero, pw_zero] at *; grind
      simp [Rat.intCast_nonneg.2 hb0]
    · have han : ¬ (0 : Int) ≤ a := by omega
      simp only [han, ↓reduceIte]
      have h1 : (pow10Q b)⁻¹ ≤ (pw a)⁻¹ := rat_inv_le_of_le (pw_pos a) h
      rw [← pw_neg, ← pow10Q_neg] at h1
      have hmn : 10 ^ (-b).toNat ≤ 2 ^ (-a).toNat := by
        have : ((10 ^ (-b).toNat : Nat) : Rat) ≤ ((2 ^ (-a).toNat : Nat) : Rat) := by
          rw [← pow10Q_natCast, ← pw_natCast,
            show ((-b).toNat : Int) = -b by omega, show ((-a).toNat : Int) = -a by omega]; exact h1
        exact Rat.natCast_le_natCast.1 this
      have hpow : (10 ^ (-b).toNat) ^ 146 ≤ (2 ^ (-a).toNat) ^ 146 := Nat.pow_le_pow_left hmn 146
      rw [← Nat.pow_mul, ← Nat.pow_mul] at hpow
      have h3 : 2 ^ (485 * (-b).toNat) ≤ 10 ^ ((-b).toNat * 146) := by
        rw [Nat.mul_comm (-b).toNat 146, Nat.pow_mul, Nat.pow_mul]
        exact Nat.pow_le_pow_left (Nat.le_of_lt pow2_485_lt) (-b).toNat
      have h4 : 485 * (-b).toNat ≤ (-a).toNat * 146 := by
        refine Classical.byContradiction fun hc => ?_
        have := Nat.pow_lt_pow_right (by decide : 1 < 2) (show (-a).toNat * 146 < 485 * (-b).toNat by omega)
        omega
      have h4i : (a : Rat) * 146 ≤ (b : Rat) * 485 := by
        have hi : ((a * 146 : Int) : Rat) ≤ ((b * 485 : Int) : Rat) := Rat.intCast_le_intCast.2 (by omega)
        rw [Rat.intCast_mul, Rat.intCast_mul, show ((146 : Int) : Rat) = 146 by decide +kernel,
          show ((485 : Int) : Rat) = 485 by decide +kernel] at hi
        exact hi
      have hmk : mkRat 146 485 = (146 : Rat) / 485 := Rat.mkRat_eq_div 146 485
      rw [hmk]
      apply rat_le_of_mul_le_mul_right' _ (by decide : (0 : Rat) < 485)
      have : (a : Rat) * (146 / 485) * 485 = (a : Rat) * 146 := by grind
      rw [this]; exact h4i

/-- From `checkAllK_ok`, for every `k ∈ [-324, 309]`, the exact binary exponent `i_k` with
`2^i_k ≤ 10^k < 2^(i_k + 1)` and `m_k = ⌊(10^k / 2^i_k) * 2^31⌋` satisfy
`dsLin (m_k * 2^(-31)) i_k ≥ k + 5 * 10^(-9)`. -/
theorem checkOneK_sound (k : Int) (hlo : -324 ≤ k) (hhi : k ≤ 309) :
    ∃ (ik : Int) (mk : Nat),
      pw ik ≤ pow10Q k ∧ pow10Q k < pw (ik + 1) ∧
      (mk : Rat) * pw (-31) ≤ pow10Q k / pw ik ∧
      pow10Q k / pw ik < ((mk : Rat) + 1) * pw (-31) ∧
      (k : Rat) + mkRat 5 (10 ^ 9) ≤ dsLin ((mk : Rat) * pw (-31)) ik := by
  have hck := checkAllK_get (k + 324).toNat (by omega)
  have hk_eq : -324 + ((k + 324).toNat : Int) = k := by omega
  rw [hk_eq] at hck
  have hds_from_int : ∀ (ik : Int) (mk : Nat),
      2 ^ 31 * 5 * 10 ^ 6 ≤
        ((mk : Int) - 3 * 2 ^ 30) * 289529654602168 +
          2 ^ 31 * (176091259055800 + ik * 301029995663981 - k * 10 ^ 15) →
      (k : Rat) + mkRat 5 (10 ^ 9) ≤ dsLin ((mk : Rat) * pw (-31)) ik := by
    intro ik mk hI
    have hR : ((2 ^ 31 * 5 * 10 ^ 6 : Int) : Rat) ≤
        ((((mk : Int) - 3 * 2 ^ 30) * 289529654602168 +
          2 ^ 31 * (176091259055800 + ik * 301029995663981 - k * 10 ^ 15) : Int) : Rat) :=
      Rat.intCast_le_intCast.2 hI
    push_cast at hR
    unfold dsLin
    have hmk1 : mkRat 289529654602168 (10 ^ 15) = (289529654602168 : Rat) / ((10 ^ 15 : Nat) : Rat) :=
      Rat.mkRat_eq_div _ _
    have hmk2 : mkRat 1760912590558 (10 ^ 13) = (176091259055800 : Rat) / ((10 ^ 15 : Nat) : Rat) := by decide +kernel
    have hmk3 : mkRat 301029995663981 (10 ^ 15) = (301029995663981 : Rat) / ((10 ^ 15 : Nat) : Rat) :=
      Rat.mkRat_eq_div _ _
    have hmk5 : mkRat 5 (10 ^ 9) = (5 * 10 ^ 6 : Rat) / ((10 ^ 15 : Nat) : Rat) := by decide +kernel
    have hpw31 : pw (-31) = ((2 ^ 31 : Nat) : Rat)⁻¹ := by rw [pw_neg, show (31 : Int) = ((31 : Nat) : Int) from rfl, pw_natCast]
    rw [hmk1, hmk2, hmk3, hmk5, hpw31]
    have hden_pos : (0 : Rat) < ((2 ^ 31 : Nat) : Rat) * ((10 ^ 15 : Nat) : Rat) :=
      Rat.mul_pos (natCast_pos' (by decide)) (natCast_pos' (by decide))
    apply rat_le_of_mul_le_mul_right' _ hden_pos
    have h2 : ((2 ^ 31 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (by decide))
    have h10 : ((10 ^ 15 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (by decide))
    have hc : (3 : Rat) * ((2 ^ 30 : Nat) : Rat) = (3 / 2 : Rat) * ((2 ^ 31 : Nat) : Rat) := by decide +kernel
    have hL : ((k : Rat) + (5 * 10 ^ 6 : Rat) / ((10 ^ 15 : Nat) : Rat)) *
        (((2 ^ 31 : Nat) : Rat) * ((10 ^ 15 : Nat) : Rat)) =
        ((2 ^ 31 : Nat) : Rat) * (5 * 10 ^ 6 : Rat) + ((2 ^ 31 : Nat) : Rat) * (k : Rat) * ((10 ^ 15 : Nat) : Rat) := by
      simp only [Rat.div_def]; grind
    have hRg : ((mk : Rat) * ((2 ^ 31 : Nat) : Rat)⁻¹ - 3 / 2) *
          ((289529654602168 : Rat) / ((10 ^ 15 : Nat) : Rat)) +
          (176091259055800 : Rat) / ((10 ^ 15 : Nat) : Rat) +
          (ik : Rat) * ((301029995663981 : Rat) / ((10 ^ 15 : Nat) : Rat)) =
        (((mk : Rat) - 3 * ((2 ^ 30 : Nat) : Rat)) * 289529654602168 +
          ((2 ^ 31 : Nat) : Rat) * (176091259055800 + (ik : Rat) * 301029995663981)) /
          (((2 ^ 31 : Nat) : Rat) * ((10 ^ 15 : Nat) : Rat)) := by
      have hi : (((2 ^ 31 : Nat) : Rat) * ((10 ^ 15 : Nat) : Rat))⁻¹ =
          ((2 ^ 31 : Nat) : Rat)⁻¹ * ((10 ^ 15 : Nat) : Rat)⁻¹ :=
        Rat.inv_eq_of_mul_eq_one (by grind)
      simp only [Rat.div_def]; rw [hi]; grind
    rw [hL, hRg, Rat.div_mul_cancel (Rat.ne_of_gt hden_pos)]
    have : ((2 ^ 31 : Nat) : Rat) = (2 : Rat) ^ 31 := by decide +kernel
    have : ((2 ^ 30 : Nat) : Rat) = (2 : Rat) ^ 30 := by decide +kernel
    have : ((10 ^ 15 : Nat) : Rat) = (10 : Rat) ^ 15 := by decide +kernel
    grind
  unfold checkOneK at hck
  by_cases h0 : 0 ≤ k
  · simp only [h0, ↓reduceIte, decide_eq_true_eq] at hck
    let n : Nat := k.toNat
    let p5 : Nat := 5 ^ n
    let b : Nat := p5.log2
    let ik : Int := (n : Int) + (b : Int)
    let mk : Nat := (p5 * 2 ^ 31) / 2 ^ b
    have hp5_pos : 0 < p5 := Nat.pow_pos (by decide)
    have hblo : 2 ^ b ≤ p5 := Nat.log2_self_le (by omega)
    have hbhi : p5 < 2 ^ (b + 1) := Nat.lt_log2_self
    have hk_n : pow10Q k = (p5 : Rat) * pw (n : Int) := by
      rw [show k = (n : Int) by omega, pow10Q_natCast, pw_natCast, ← Rat.natCast_mul]
      have : 10 ^ n = 5 ^ n * 2 ^ n := by rw [← Nat.mul_pow]
      rw [this]
    have hp_lo : pw ik ≤ pow10Q k := by
      rw [hk_n, show ik = (b : Int) + (n : Int) by omega, pw_add, pw_natCast]
      exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hblo) (Rat.le_of_lt (pw_pos _))
    have hp_hi : pow10Q k < pw (ik + 1) := by
      rw [hk_n, show ik + 1 = ((b + 1 : Nat) : Int) + (n : Int) by omega, pw_add, pw_natCast (b + 1)]
      exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hbhi) (pw_pos _)
    have hq_eq : pow10Q k / pw ik = (p5 : Rat) / ((2 ^ b : Nat) : Rat) := by
      rw [hk_n, show ik = (b : Int) + (n : Int) by omega, pw_add, pw_natCast b, pw_natCast n, Rat.div_def]
      have h2bn : ((2 ^ b : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.two_pow_pos b))
      have h2nn : ((2 ^ n : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.two_pow_pos n))
      have hinv : (((2 ^ b : Nat) : Rat) * ((2 ^ n : Nat) : Rat))⁻¹ = ((2 ^ b : Nat) : Rat)⁻¹ * ((2 ^ n : Nat) : Rat)⁻¹ :=
        Rat.inv_eq_of_mul_eq_one (by
          calc ((2 ^ b : Nat) : Rat) * ((2 ^ n : Nat) : Rat) * (((2 ^ b : Nat) : Rat)⁻¹ * ((2 ^ n : Nat) : Rat)⁻¹)
              = ((2 ^ b : Nat) : Rat) * (((2 ^ n : Nat) : Rat) * (((2 ^ n : Nat) : Rat)⁻¹ * ((2 ^ b : Nat) : Rat)⁻¹)) := by
                rw [Rat.mul_assoc, Rat.mul_comm (((2 ^ b : Nat) : Rat)⁻¹)]
            _ = ((2 ^ b : Nat) : Rat) * ((((2 ^ n : Nat) : Rat) * ((2 ^ n : Nat) : Rat)⁻¹) * ((2 ^ b : Nat) : Rat)⁻¹) := by
                rw [← Rat.mul_assoc ((2 ^ n : Nat) : Rat)]
            _ = 1 := by rw [Rat.mul_inv_cancel _ h2nn, Rat.one_mul, Rat.mul_inv_cancel _ h2bn])
      rw [hinv, Rat.mul_assoc, Rat.mul_comm ((2 ^ b : Nat) : Rat)⁻¹, ← Rat.mul_assoc ((2 ^ n : Nat) : Rat),
        Rat.mul_inv_cancel _ h2nn, Rat.one_mul, ← Rat.div_def]
    have hdm := Nat.div_add_mod (p5 * 2 ^ 31) (2 ^ b)
    have hrm := Nat.mod_lt (p5 * 2 ^ 31) (Nat.two_pow_pos b)
    have hmk_lo : mk * 2 ^ b ≤ p5 * 2 ^ 31 := Nat.div_mul_le_self (p5 * 2 ^ 31) (2 ^ b)
    have hmk_hi : p5 * 2 ^ 31 < (mk + 1) * 2 ^ b := by
      have hc : (mk + 1) * 2 ^ b = 2 ^ b * mk + 2 ^ b := by rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm]
      change p5 * 2 ^ 31 < (mk + 1) * 2 ^ b; rw [hc]
      have hdm' : p5 * 2 ^ 31 = 2 ^ b * mk + (p5 * 2 ^ 31) % 2 ^ b := hdm.symm
      rw [hdm']; exact Nat.add_lt_add_left hrm _
    have hpw31 : pw (-31) = ((2 ^ 31 : Nat) : Rat)⁻¹ := by rw [pw_neg, show (31 : Int) = ((31 : Nat) : Int) from rfl, pw_natCast]
    refine ⟨ik, mk, hp_lo, hp_hi, ?_, ?_, hds_from_int ik mk hck⟩
    · rw [hq_eq, hpw31]
      have h1 : (mk : Rat) * ((2 ^ b : Nat) : Rat) ≤ (p5 : Rat) * ((2 ^ 31 : Nat) : Rat) := by exact_mod_cast hmk_lo
      have h2b : (0 : Rat) < ((2 ^ b : Nat) : Rat) := natCast_pos' (Nat.two_pow_pos b)
      have h231 : (0 : Rat) < ((2 ^ 31 : Nat) : Rat) := natCast_pos' (by decide)
      apply rat_le_of_mul_le_mul_right' _ (Rat.mul_pos h2b h231)
      have hL : (mk : Rat) * ((2 ^ 31 : Nat) : Rat)⁻¹ * (((2 ^ b : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat)) = (mk : Rat) * ((2 ^ b : Nat) : Rat) := by
        rw [Rat.mul_assoc, Rat.mul_comm ((2 ^ b : Nat) : Rat), ← Rat.mul_assoc ((2 ^ 31 : Nat) : Rat)⁻¹,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt h231), Rat.one_mul]
      have hR : (p5 : Rat) / ((2 ^ b : Nat) : Rat) * (((2 ^ b : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat)) = (p5 : Rat) * ((2 ^ 31 : Nat) : Rat) := by
        rw [Rat.div_def, Rat.mul_assoc, ← Rat.mul_assoc ((2 ^ b : Nat) : Rat)⁻¹,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt h2b), Rat.one_mul]
      rw [hL, hR]; exact h1
    · rw [hq_eq, hpw31]
      have h1 : (p5 : Rat) * ((2 ^ 31 : Nat) : Rat) < ((mk : Rat) + 1) * ((2 ^ b : Nat) : Rat) := by exact_mod_cast hmk_hi
      have h2b : (0 : Rat) < ((2 ^ b : Nat) : Rat) := natCast_pos' (Nat.two_pow_pos b)
      have h231 : (0 : Rat) < ((2 ^ 31 : Nat) : Rat) := natCast_pos' (by decide)
      apply rat_lt_of_mul_lt_mul_right' _ (Rat.mul_pos h2b h231)
      have hL : (p5 : Rat) / ((2 ^ b : Nat) : Rat) * (((2 ^ b : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat)) = (p5 : Rat) * ((2 ^ 31 : Nat) : Rat) := by
        rw [Rat.div_def, Rat.mul_assoc, ← Rat.mul_assoc ((2 ^ b : Nat) : Rat)⁻¹,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt h2b), Rat.one_mul]
      have hR : ((mk : Rat) + 1) * ((2 ^ 31 : Nat) : Rat)⁻¹ * (((2 ^ b : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat)) = ((mk : Rat) + 1) * ((2 ^ b : Nat) : Rat) := by
        rw [Rat.mul_assoc, Rat.mul_comm ((2 ^ b : Nat) : Rat), ← Rat.mul_assoc ((2 ^ 31 : Nat) : Rat)⁻¹,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt h231), Rat.one_mul]
      rw [hL, hR]; exact h1
  · simp only [h0, ↓reduceIte, decide_eq_true_eq] at hck
    let n : Nat := (-k).toNat
    let p5 : Nat := 5 ^ n
    let b : Nat := p5.log2 + 1
    let ik : Int := -((n + b : Nat) : Int)
    let mk : Nat := 2 ^ (b + 31) / p5
    have hp5_pos : 0 < p5 := Nat.pow_pos (by decide)
    have hblo : 2 ^ (b - 1) ≤ p5 := Nat.log2_self_le (by omega)
    have hbhi : p5 < 2 ^ b := Nat.lt_log2_self
    have hk_n : pow10Q k = ((p5 : Rat) * ((2 ^ n : Nat) : Rat))⁻¹ := by
      rw [show k = -(n : Int) by omega, pow10Q_neg_natCast, ← Rat.natCast_mul]
      have : 10 ^ n = 5 ^ n * 2 ^ n := by rw [← Nat.mul_pow]
      rw [this]
    have hp_lo : pw ik ≤ pow10Q k := by
      rw [hk_n, show ik = -((n + b : Nat) : Int) from rfl, pw_neg, pw_natCast]
      have h1 : p5 * 2 ^ n ≤ 2 ^ (n + b) := by
        rw [Nat.pow_add, Nat.mul_comm (2 ^ n)]; exact Nat.mul_le_mul_right _ (Nat.le_of_lt hbhi)
      have h2 : (p5 : Rat) * ((2 ^ n : Nat) : Rat) ≤ ((2 ^ (n + b) : Nat) : Rat) := by exact_mod_cast h1
      have hlp : (0 : Rat) < (p5 : Rat) * ((2 ^ n : Nat) : Rat) :=
        Rat.mul_pos (natCast_pos' hp5_pos) (natCast_pos' (Nat.two_pow_pos n))
      exact rat_inv_le_of_le hlp h2
    have hp_hi : pow10Q k < pw (ik + 1) := by
      have h1 : 2 ^ (n + b - 1) ≤ p5 * 2 ^ n := by
        have : n + b - 1 = (b - 1) + n := by omega
        rw [this, Nat.pow_add]; exact Nat.mul_le_mul_right _ hblo
      have hneq : (2 : Nat) ^ (n + b - 1) ≠ p5 * 2 ^ n := by
        intro hc
        have hdvd5 : 5 ∣ p5 := by
          have heq : 5 ^ n = 5 * 5 ^ (n - 1) := by
            conv => lhs; rw [show n = n - 1 + 1 by omega, Nat.pow_succ, Nat.mul_comm]
          exact ⟨5 ^ (n - 1), heq⟩
        have hdvd2 : 5 ∣ 2 ^ (n + b - 1) := by rw [hc]; exact Nat.dvd_mul_right_of_dvd hdvd5 _
        have hcop : Nat.Coprime 5 (2 ^ (n + b - 1)) := Nat.Coprime.pow_right _ (by decide)
        have : 5 ∣ 1 := hcop.dvd_of_dvd_mul_left (by simpa using hdvd2)
        omega
      have hlt_n : 2 ^ (n + b - 1) < p5 * 2 ^ n := by omega
      rw [hk_n, show ik + 1 = -((n + b - 1 : Nat) : Int) by omega, pw_neg, pw_natCast]
      have h2 : ((2 ^ (n + b - 1) : Nat) : Rat) < (p5 : Rat) * ((2 ^ n : Nat) : Rat) := by exact_mod_cast hlt_n
      exact rat_inv_lt_of_lt (natCast_pos' (Nat.two_pow_pos _)) h2
    have hq_eq : pow10Q k / pw ik = ((2 ^ b : Nat) : Rat) / (p5 : Rat) := by
      rw [hk_n, show ik = -((n + b : Nat) : Int) from rfl, Rat.div_def, ← pw_neg, Int.neg_neg,
        pw_natCast, Nat.pow_add, Rat.natCast_mul]
      have hp5n : (p5 : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' hp5_pos)
      have h2nn : ((2 ^ n : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.two_pow_pos n))
      have hinv : ((p5 : Rat) * ((2 ^ n : Nat) : Rat))⁻¹ = (p5 : Rat)⁻¹ * ((2 ^ n : Nat) : Rat)⁻¹ :=
        Rat.inv_eq_of_mul_eq_one (by grind)
      rw [hinv]; grind
    have hdm := Nat.div_add_mod (2 ^ (b + 31)) p5
    have hrm := Nat.mod_lt (2 ^ (b + 31)) hp5_pos
    have hmk_lo : mk * p5 ≤ 2 ^ b * 2 ^ 31 :=
      Nat.le_trans (Nat.div_mul_le_self (2 ^ (b + 31)) p5) (Nat.le_of_eq (Nat.pow_add 2 b 31))
    have hmk_hi : 2 ^ b * 2 ^ 31 < (mk + 1) * p5 := by
      have hc : (mk + 1) * p5 = p5 * mk + p5 := by rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm]
      rw [← Nat.pow_add 2 b 31, hc]
      have hdm' : 2 ^ (b + 31) = p5 * mk + 2 ^ (b + 31) % p5 := hdm.symm
      rw [hdm']; exact Nat.add_lt_add_left hrm _
    have hpw31 : pw (-31) = ((2 ^ 31 : Nat) : Rat)⁻¹ := by rw [pw_neg, show (31 : Int) = ((31 : Nat) : Int) from rfl, pw_natCast]
    refine ⟨ik, mk, hp_lo, hp_hi, ?_, ?_, hds_from_int ik mk hck⟩
    · rw [hq_eq, hpw31]
      have h1 : (mk : Rat) * (p5 : Rat) ≤ ((2 ^ b : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat) := by exact_mod_cast hmk_lo
      have hp5r : (0 : Rat) < (p5 : Rat) := natCast_pos' hp5_pos
      have h231 : (0 : Rat) < ((2 ^ 31 : Nat) : Rat) := natCast_pos' (by decide)
      apply rat_le_of_mul_le_mul_right' _ (Rat.mul_pos hp5r h231)
      have hL : (mk : Rat) * ((2 ^ 31 : Nat) : Rat)⁻¹ * ((p5 : Rat) * ((2 ^ 31 : Nat) : Rat)) = (mk : Rat) * (p5 : Rat) := by
        rw [Rat.mul_assoc, Rat.mul_comm (p5 : Rat), ← Rat.mul_assoc ((2 ^ 31 : Nat) : Rat)⁻¹,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt h231), Rat.one_mul]
      have hR : ((2 ^ b : Nat) : Rat) / (p5 : Rat) * ((p5 : Rat) * ((2 ^ 31 : Nat) : Rat)) = ((2 ^ b : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat) := by
        rw [Rat.div_def, Rat.mul_assoc, ← Rat.mul_assoc (p5 : Rat)⁻¹,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt hp5r), Rat.one_mul]
      rw [hL, hR]; exact h1
    · rw [hq_eq, hpw31]
      have h1 : ((2 ^ b : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat) < ((mk : Rat) + 1) * (p5 : Rat) := by exact_mod_cast hmk_hi
      have hp5r : (0 : Rat) < (p5 : Rat) := natCast_pos' hp5_pos
      have h231 : (0 : Rat) < ((2 ^ 31 : Nat) : Rat) := natCast_pos' (by decide)
      apply rat_lt_of_mul_lt_mul_right' _ (Rat.mul_pos hp5r h231)
      have hL : ((2 ^ b : Nat) : Rat) / (p5 : Rat) * ((p5 : Rat) * ((2 ^ 31 : Nat) : Rat)) = ((2 ^ b : Nat) : Rat) * ((2 ^ 31 : Nat) : Rat) := by
        rw [Rat.div_def, Rat.mul_assoc, ← Rat.mul_assoc (p5 : Rat)⁻¹,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt hp5r), Rat.one_mul]
      have hR : ((mk : Rat) + 1) * ((2 ^ 31 : Nat) : Rat)⁻¹ * ((p5 : Rat) * ((2 ^ 31 : Nat) : Rat)) = ((mk : Rat) + 1) * (p5 : Rat) := by
        rw [Rat.mul_assoc, Rat.mul_comm (p5 : Rat), ← Rat.mul_assoc ((2 ^ 31 : Nat) : Rat)⁻¹,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt h231), Rat.one_mul]
      rw [hL, hR]; exact h1

private theorem rat_lt_of_le_of_lt' {a b c : Rat} (h1 : a ≤ b) (h2 : b < c) : a < c :=
  Classical.byContradiction fun h => Rat.not_lt.2 (Rat.le_trans (Rat.not_lt.1 h) h1) h2

private theorem rat_lt_trans' {a b c : Rat} (h1 : a < b) (h2 : b < c) : a < c :=
  rat_lt_of_le_of_lt' (Rat.le_of_lt h1) h2

private theorem rat_add_lt_add_left' {a b c : Rat} (h : a < b) : c + a < c + b :=
  Classical.byContradiction fun hn => Rat.not_lt.2 (Rat.add_le_add_left.1 (Rat.not_lt.1 hn)) h

private theorem rat_add_lt_add_right' {a b c : Rat} (h : a < b) : a + c < b + c :=
  Classical.byContradiction fun hn => Rat.not_lt.2 (Rat.add_le_add_right.1 (Rat.not_lt.1 hn)) h

private theorem rat_sub_le_sub_right' {a b c : Rat} (h : a ≤ b) : a - c ≤ b - c := by
  rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]
  exact Rat.add_le_add_right.2 h

private theorem rat_sub_le_sub_left' {a b c : Rat} (h : b ≤ c) : a - c ≤ a - b := by
  rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]
  exact Rat.add_le_add_left.2 (Rat.neg_le_neg h)

private theorem rat_sub_lt_of_lt_add' {a b c : Rat} (h : a - b < c) : a < b + c := by
  have h1 := rat_add_lt_add_left' (c := b) h
  rw [Rat.sub_eq_add_neg, ← Rat.add_assoc, Rat.add_comm b a, Rat.add_assoc, Rat.add_neg_cancel,
    Rat.add_zero] at h1
  exact h1

private theorem rat_sub_lt_of_neg_sub_lt' {a b c : Rat} (h : -(a - b) < c) : b - c < a := by
  have h1 : b - a < c := by
    have heq : -(a - b) = b - a := by
      rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.neg_add, Rat.neg_neg, Rat.add_comm]
    rwa [heq] at h
  have h2 := rat_sub_lt_of_lt_add' h1
  have h3 := rat_add_lt_add_right' (c := -c) h2
  rw [Rat.add_assoc, Rat.add_comm c (-c), Rat.neg_add_cancel, Rat.add_zero] at h3
  rw [Rat.sub_eq_add_neg]
  exact h3

private theorem rat_sub_add_cancel' (a b : Rat) : a - b + b = a := by
  rw [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.neg_add_cancel, Rat.add_zero]

private theorem rat_add_sub_cancel' (a b : Rat) : a + b - b = a := by
  rw [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.add_neg_cancel, Rat.add_zero]

private theorem rat_le_of_sub_le' {a b c : Rat} (h : a - b ≤ c) : a ≤ b + c := by
  have h1 := Rat.add_le_add_left (c := b).2 h
  rw [Rat.sub_eq_add_neg, ← Rat.add_assoc, Rat.add_comm b a, Rat.add_assoc, Rat.add_neg_cancel,
    Rat.add_zero] at h1
  exact h1

private theorem rat_add4_perm (a b c d : Rat) : a + b + c + d = c + (a + b + d) := by
  rw [Rat.add_assoc (a + b) c d, Rat.add_comm c d, ← Rat.add_assoc (a + b) d c,
    Rat.add_comm (a + b + d) c]

private theorem rat_reL (a b c d : Rat) : a + b + c + d = a + c + (d + b) := by
  rw [Rat.add_assoc a b c, Rat.add_comm b c, ← Rat.add_assoc a c b,
    Rat.add_assoc (a + c) b d, Rat.add_comm b d]

private theorem rat_reR (a c x e : Rat) : a + (c + x) + e = a + c + (e + x) := by
  rw [← Rat.add_assoc a c x, Rat.add_assoc (a + c) x e, Rat.add_comm x e]

private theorem rat_sub_add_cancel_right (a b c : Rat) : a - b + (c + b) = a + c := by
  rw [Rat.sub_eq_add_neg, Rat.add_assoc a (-b), Rat.add_comm (-b) (c + b),
    Rat.add_assoc c b (-b), Rat.add_neg_cancel, Rat.add_zero]

private theorem rat_ceil_sub_one_lt (x : Rat) (n : Int) (h : -x < (n : Rat) + 1) :
    -(n : Rat) - 1 < x := by
  have h1 := rat_add_lt_add_left' (c := x - (n : Rat) - 1) h
  have hL : x - (n : Rat) - 1 + -x = -(n : Rat) - 1 := by
    rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.add_assoc x, Rat.add_assoc x,
      Rat.add_comm (-(n : Rat) + -1) (-x), ← Rat.add_assoc x (-x),
      Rat.add_neg_cancel, Rat.zero_add, ← Rat.sub_eq_add_neg]
  have hR : x - (n : Rat) - 1 + ((n : Rat) + 1) = x := by
    rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.add_assoc x (-(n : Rat)) (-1),
      Rat.add_assoc x (-(n : Rat) + -1) ((n : Rat) + 1),
      Rat.add_assoc (-(n : Rat)) (-1) ((n : Rat) + 1),
      Rat.add_comm (-1) ((n : Rat) + 1), Rat.add_assoc (n : Rat) 1 (-1),
      Rat.add_neg_cancel, Rat.add_zero, Rat.neg_add_cancel, Rat.add_zero]
  rwa [hL, hR] at h1

private theorem rat_sub_le_of_le_add' {a b c : Rat} (h : a ≤ b + c) : a - b ≤ c := by
  have h1 := Rat.add_le_add_left (c := -b).2 h
  rw [← Rat.add_assoc, Rat.neg_add_cancel, Rat.zero_add] at h1
  rw [Rat.sub_eq_add_neg, Rat.add_comm a (-b)]
  exact h1

private theorem rat_le_sub_of_add_le' {a b c : Rat} (h : a + b ≤ c) : a ≤ c - b := by
  have h1 := Rat.add_le_add_right (c := -b).2 h
  rw [Rat.add_assoc, Rat.add_neg_cancel, Rat.add_zero, ← Rat.sub_eq_add_neg] at h1
  exact h1

private theorem rat_lt_of_not_le' {a b : Rat} (h : ¬ b ≤ a) : a < b :=
  Classical.byContradiction fun hlt => h (Rat.not_lt.1 hlt)

private theorem rat_le_of_sub_nonneg' {a b : Rat} (h : 0 ≤ a - b) : b ≤ a := by
  have h1 := Rat.add_le_add_right (c := b).2 h
  rw [Rat.zero_add, rat_sub_add_cancel'] at h1
  exact h1

private theorem rat_lt_of_sub_neg' {a b : Rat} (h : a - b < 0) : a < b := by
  have h1 := rat_add_lt_add_right' (c := b) h
  rw [rat_sub_add_cancel', Rat.zero_add] at h1
  exact h1

private theorem rat_pow_mul' (x y : Rat) (n : Nat) : (x * y) ^ n = x ^ n * y ^ n := by
  induction n with
  | zero => simp
  | succ m ihm =>
    rw [Rat.pow_succ, Rat.pow_succ, Rat.pow_succ, ihm]
    rw [Rat.mul_assoc (x ^ m), ← Rat.mul_assoc (y ^ m) x y, Rat.mul_comm (y ^ m) x,
      Rat.mul_assoc x (y ^ m) y, ← Rat.mul_assoc (x ^ m) x (y ^ m * y)]

private theorem rat_add_neg_cancel_left' (a b : Rat) : -a + (a + b) = b := by
  rw [← Rat.add_assoc, Rat.neg_add_cancel, Rat.zero_add]

private theorem ds_abs_lt_core (d2r : Rat) (i1 : Int) (dsr : Rat)
    (hd2lo : 1 ≤ d2r) (hd2hi : d2r < 2)
    (hi1_lo : -1074 ≤ i1) (hi1_hi : i1 ≤ 1023)
    (hds_err : Rat.abs (dsr - dsLin d2r i1) < mkRat 1 (10 ^ 10)) :
    (dsLin d2r i1 - mkRat 1 (10 ^ 10) < dsr ∧ dsr < dsLin d2r i1 + mkRat 1 (10 ^ 10)) ∧
      Rat.abs dsr < 400 ∧
      (0 ≤ i1 → 0 ≤ dsr) := by
  have hc1_nn : (0 : Rat) ≤ mkRat 289529654602168 (10 ^ 15) := by decide +kernel
  have hc3_nn : (0 : Rat) ≤ mkRat 301029995663981 (10 ^ 15) := by decide +kernel
  have heps_pos : (0 : Rat) < mkRat 1 (10 ^ 10) := by decide +kernel
  have hds_err_bounds : dsLin d2r i1 - mkRat 1 (10 ^ 10) < dsr ∧
      dsr < dsLin d2r i1 + mkRat 1 (10 ^ 10) := by
    rw [abs_eq_ite] at hds_err
    split at hds_err
    · rename_i hlt0
      have hhi : dsr < dsLin d2r i1 := rat_lt_of_sub_neg' hlt0
      have hhi' : dsLin d2r i1 < dsLin d2r i1 + mkRat 1 (10 ^ 10) := by
        simpa [Rat.add_zero] using rat_add_lt_add_left' (c := dsLin d2r i1) heps_pos
      exact ⟨rat_sub_lt_of_neg_sub_lt' hds_err, rat_lt_trans' hhi hhi'⟩
    · rename_i hnn
      have hlo : dsLin d2r i1 ≤ dsr := rat_le_of_sub_nonneg' (Rat.not_lt.1 hnn)
      have hlo' : dsLin d2r i1 - mkRat 1 (10 ^ 10) < dsLin d2r i1 := by
        rw [Rat.sub_eq_add_neg]
        have hlt : -mkRat 1 (10 ^ 10) < 0 := by
          have := rat_add_lt_add_right' (c := -mkRat 1 (10 ^ 10)) heps_pos
          rwa [Rat.zero_add, Rat.add_neg_cancel] at this
        simpa [Rat.add_zero] using rat_add_lt_add_left' (c := dsLin d2r i1) hlt
      exact ⟨rat_lt_of_lt_of_le hlo' hlo, rat_sub_lt_of_lt_add' hds_err⟩
  have hd_lo : -(1 / 2 : Rat) ≤ d2r - 3 / 2 := by
    have h := rat_sub_le_sub_right' (c := (3 / 2 : Rat)) hd2lo
    have hc : (-(1 / 2 : Rat)) = 1 - 3 / 2 := by decide +kernel
    rwa [← hc] at h
  have hd_hi : d2r - 3 / 2 ≤ 1 / 2 := by
    have h := rat_sub_le_sub_right' (c := (3 / 2 : Rat)) (Rat.le_of_lt hd2hi)
    have hc : (1 / 2 : Rat) = 2 - 3 / 2 := by decide +kernel
    rwa [← hc] at h
  have hl_lo : -325 ≤ dsLin d2r i1 := by
    unfold dsLin
    have a1 := Rat.mul_le_mul_of_nonneg_right hd_lo hc1_nn
    have a2 := Rat.mul_le_mul_of_nonneg_right (Rat.intCast_le_intCast.2 hi1_lo) hc3_nn
    have hc : -325 ≤ (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) +
        mkRat 1760912590558 (10 ^ 13) +
        (-1074 : Rat) * mkRat 301029995663981 (10 ^ 15) := by decide +kernel
    exact Rat.le_trans hc (rat_add_le_add' (Rat.add_le_add_right.2 a1) a2)
  have hl_hi : dsLin d2r i1 ≤ 325 := by
    unfold dsLin
    have a1 := Rat.mul_le_mul_of_nonneg_right hd_hi hc1_nn
    have a2 := Rat.mul_le_mul_of_nonneg_right (Rat.intCast_le_intCast.2 hi1_hi) hc3_nn
    have hc : (1 / 2 : Rat) * mkRat 289529654602168 (10 ^ 15) +
        mkRat 1760912590558 (10 ^ 13) +
        (1023 : Rat) * mkRat 301029995663981 (10 ^ 15) ≤ 325 := by decide +kernel
    exact Rat.le_trans (rat_add_le_add' (Rat.add_le_add_right.2 a1) a2) hc
  have hds_abs_lt : Rat.abs dsr < 400 := by
    have hlo_c : (-400 : Rat) ≤ -325 - mkRat 1 (10 ^ 10) := by decide +kernel
    have hhi_c : (325 : Rat) + mkRat 1 (10 ^ 10) ≤ 400 := by decide +kernel
    have hds_lo : -400 < dsr :=
      rat_lt_of_le_of_lt' (Rat.le_trans hlo_c (rat_sub_le_sub_right' hl_lo)) hds_err_bounds.1
    have hds_hi : dsr < 400 :=
      rat_lt_of_lt_of_le hds_err_bounds.2 (Rat.le_trans (Rat.add_le_add_right.2 hl_hi) hhi_c)
    rw [abs_eq_ite]
    split
    · have h := rat_add_lt_add_left' (c := 400 - dsr) hds_lo
      have hL : 400 - dsr + -400 = -dsr := by
        rw [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.add_comm (-dsr) (-400), ← Rat.add_assoc,
          Rat.add_neg_cancel, Rat.zero_add]
      have hR : 400 - dsr + dsr = 400 := rat_sub_add_cancel' 400 dsr
      rwa [hL, hR] at h
    · exact hds_hi
  have hds_nn : 0 ≤ i1 → 0 ≤ dsr := by
    intro hi1_nn
    unfold dsLin at hds_err_bounds
    have a1 := Rat.mul_le_mul_of_nonneg_right hd_lo hc1_nn
    have a2 : (0 : Rat) ≤ (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) :=
      Rat.mul_nonneg (Rat.intCast_nonneg.2 hi1_nn) hc3_nn
    have hc : mkRat 1 (10 ^ 10) ≤ (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) +
        mkRat 1760912590558 (10 ^ 13) := by decide +kernel
    have hsum : mkRat 1 (10 ^ 10) ≤ (d2r - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
        mkRat 1760912590558 (10 ^ 13) + (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) := by
      have h1 := Rat.le_trans hc (Rat.add_le_add_right.2 a1)
      have h2 := Rat.add_le_add_left (c := (d2r - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
          mkRat 1760912590558 (10 ^ 13)).2 a2
      rw [Rat.add_zero] at h2
      exact Rat.le_trans h1 h2
    have hsub : 0 ≤ ((d2r - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
        mkRat 1760912590558 (10 ^ 13) + (i1 : Rat) * mkRat 301029995663981 (10 ^ 15)) -
        mkRat 1 (10 ^ 10) := by
      have h := rat_sub_le_sub_right' (c := mkRat 1 (10 ^ 10)) hsum
      rwa [Rat.sub_self] at h
    exact Rat.le_trans hsub (Rat.le_of_lt hds_err_bounds.1)
  exact ⟨hds_err_bounds, hds_abs_lt, hds_nn⟩

private theorem ds_k1_core (d2r : Rat) (i1 : Int) (dsr ur : Rat) (k1 : Int)
    (hd2lo : 1 ≤ d2r) (hd2hi : d2r < 2)
    (hi1_lo : -1074 ≤ i1) (hi1_hi : i1 ≤ 1023)
    (hu_lo : pw i1 ≤ ur) (hu_hi : ur < pw (i1 + 1))
    (hd2_le : d2r ≤ ur / pw i1) (hd2_gap : ur / pw i1 < d2r + pw (-31))
    (hds_err_bounds : dsLin d2r i1 - mkRat 1 (10 ^ 10) < dsr ∧
      dsr < dsLin d2r i1 + mkRat 1 (10 ^ 10))
    (hk1_bounds : (k1 : Rat) ≤ dsr ∧ dsr < (k1 : Rat) + 1) :
    (pow10Q (-324) ≤ ur ∧ ur < pow10Q 309) ∧
      (-324 ≤ k1) ∧ (k1 ≤ 308) ∧
      (pow10Q k1 * (1 / 4) ≤ ur) ∧
      (ur < pow10Q (k1 + 1) * (1 - mkRat 1 (10 ^ 9))) := by
  have hc1_v : (0 : Rat) ≤ mkRat 289529654602168 (10 ^ 15) := by decide +kernel
  have hc3_pos : (0 : Rat) ≤ mkRat 301029995663981 (10 ^ 15) := by decide +kernel
  have hd_lo : -(1 / 2 : Rat) ≤ d2r - 3 / 2 := by
    have h := rat_sub_le_sub_right' (c := (3 / 2 : Rat)) hd2lo
    have hc : (-(1 / 2 : Rat)) = 1 - 3 / 2 := by decide +kernel
    rwa [← hc] at h
  have hd_hi : d2r - 3 / 2 ≤ 1 / 2 := by
    have h := rat_sub_le_sub_right' (c := (3 / 2 : Rat)) (Rat.le_of_lt hd2hi)
    have hc : (1 / 2 : Rat) = 2 - 3 / 2 := by decide +kernel
    rwa [← hc] at h
  have hu_range : pow10Q (-324) ≤ ur ∧ ur < pow10Q 309 := by
    have h1 : pow10Q (-324) ≤ pw (-1074) := by decide +kernel
    have h2 : pw 1024 < pow10Q 309 := by decide +kernel
    have hp1 : pw (-1074) ≤ pw i1 := pw_le hi1_lo
    have hp2 : pw (i1 + 1) ≤ pw 1024 := pw_le (by omega)
    exact ⟨Rat.le_trans (Rat.le_trans h1 hp1) hu_lo,
           rat_lt_of_lt_of_le hu_hi (Rat.le_trans hp2 (Rat.le_of_lt h2))⟩
  have hk1_lo : -324 ≤ k1 := by
    refine Classical.byContradiction fun hc => ?_
    have hk_le : (k1 : Rat) + 1 ≤ (-324 : Rat) := by
      have h := Rat.intCast_le_intCast.2 (show k1 + 1 ≤ -324 by omega)
      simpa [Rat.intCast_add] using h
    have hds_lt : dsr < -324 := rat_lt_of_lt_of_le hk1_bounds.2 hk_le
    have hl_ge : -323 - mkRat 5 (10) ≤ dsLin d2r i1 := by
      unfold dsLin
      have a1 := Rat.mul_le_mul_of_nonneg_right hd_lo hc1_v
      have a2 := Rat.mul_le_mul_of_nonneg_right (Rat.intCast_le_intCast.2 hi1_lo) hc3_pos
      have hc' : -323 - mkRat 5 (10) ≤ (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) +
          mkRat 1760912590558 (10 ^ 13) + (-1074 : Rat) * mkRat 301029995663981 (10 ^ 15) := by
        decide +kernel
      exact Rat.le_trans hc' (rat_add_le_add' (Rat.add_le_add_right.2 a1) a2)
    have hlow_c : (-324 : Rat) ≤ (-323 - mkRat 5 (10)) - mkRat 1 (10 ^ 10) := by decide +kernel
    have hds_ge : -324 ≤ dsr :=
      Rat.le_trans (Rat.le_trans hlow_c (rat_sub_le_sub_right' hl_ge)) (Rat.le_of_lt hds_err_bounds.1)
    exact Rat.not_lt.2 hds_ge hds_lt
  have hk1_hi : k1 ≤ 308 := by
    refine Classical.byContradiction fun hc => ?_
    have hk_ge : (309 : Rat) ≤ (k1 : Rat) := by
      simpa [show ((309 : Int) : Rat) = 309 by decide +kernel] using
        Rat.intCast_le_intCast.2 (show (309 : Int) ≤ k1 by omega)
    have hds_ge : (309 : Rat) ≤ dsr := Rat.le_trans hk_ge hk1_bounds.1
    have hl_le : dsLin d2r i1 ≤ 308 + mkRat 4 (10) := by
      unfold dsLin
      have a1 := Rat.mul_le_mul_of_nonneg_right hd_hi hc1_v
      have a2 := Rat.mul_le_mul_of_nonneg_right (Rat.intCast_le_intCast.2 hi1_hi) hc3_pos
      have hc' : (1 / 2 : Rat) * mkRat 289529654602168 (10 ^ 15) +
          mkRat 1760912590558 (10 ^ 13) + (1023 : Rat) * mkRat 301029995663981 (10 ^ 15) ≤
          308 + mkRat 4 (10) := by decide +kernel
      exact Rat.le_trans (rat_add_le_add' (Rat.add_le_add_right.2 a1) a2) hc'
    have hup_c : 308 + mkRat 4 (10) + mkRat 1 (10 ^ 10) ≤ (309 : Rat) := by decide +kernel
    have hds_lt : dsr < 309 :=
      rat_lt_of_lt_of_le hds_err_bounds.2 (Rat.le_trans (Rat.add_le_add_right.2 hl_le) hup_c)
    exact Rat.not_lt.2 hds_ge hds_lt
  have hi1_slope_err : ∀ (s : Rat), (s = mkRat 146 485 ∨ s = mkRat 643 2136) →
      (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) ≤ (i1 : Rat) * s + mkRat 2 (10 ^ 3) := by
    intro s hs'
    have hgap : Rat.abs (s - mkRat 301029995663981 (10 ^ 15)) ≤ mkRat 1 (10 ^ 6) := by
      rcases hs' with rfl | rfl <;> decide +kernel
    have hi_abs : Rat.abs (i1 : Rat) ≤ 1074 := by
      rw [abs_intCast]; exact_mod_cast (by omega : i1.natAbs ≤ 1074)
    have htot : Rat.abs ((i1 : Rat) * (s - mkRat 301029995663981 (10 ^ 15))) ≤ mkRat 2 (10 ^ 3) := by
      rw [abs_mul]
      calc _ ≤ 1074 * Rat.abs (s - mkRat 301029995663981 (10 ^ 15)) :=
            Rat.mul_le_mul_of_nonneg_right hi_abs (abs_nonneg _)
        _ ≤ 1074 * mkRat 1 (10 ^ 6) := Rat.mul_le_mul_of_nonneg_left hgap (by decide)
        _ ≤ mkRat 2 (10 ^ 3) := by decide +kernel
    have hdiff : (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) - (i1 : Rat) * s ≤ mkRat 2 (10 ^ 3) := by
      have hmul_sub : (i1 : Rat) * (s - mkRat 301029995663981 (10 ^ 15)) =
          (i1 : Rat) * s - (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) := by
        rw [Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_neg, ← Rat.sub_eq_add_neg]
      rw [abs_eq_ite] at htot
      split at htot
      · rw [hmul_sub, Rat.sub_eq_add_neg, Rat.neg_add, Rat.neg_neg, Rat.add_comm,
          ← Rat.sub_eq_add_neg] at htot
        exact htot
      · rename_i hnn
        have h0 : 0 ≤ mkRat 2 (10 ^ 3) := by decide +kernel
        have hle0 : (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) - (i1 : Rat) * s ≤ 0 := by
          rw [hmul_sub] at hnn
          have := rat_sub_le_sub_right' (c := (i1 : Rat) * s)
            (rat_le_of_sub_nonneg' (Rat.not_lt.1 hnn))
          rwa [Rat.sub_self] at this
        exact Rat.le_trans hle0 h0
    exact rat_le_of_sub_le' hdiff
  have hk1_u_lo : pow10Q k1 * (1 / 4) ≤ ur := by
    refine Classical.byContradiction fun hc => ?_
    have hur_lt : ur < pow10Q k1 * (1 / 4) := rat_lt_of_not_le' hc
    have hlt : pw (i1 + 2) ≤ pow10Q k1 := by
      have hpw4 : pw (i1 + 2) = pw i1 * 4 := by
        rw [show i1 + 2 = i1 + 1 + 1 by omega, pw_succ, pw_succ, ← Rat.mul_assoc,
          Rat.mul_comm (2 * 2) (pw i1), show (2 : Rat) * 2 = 4 by decide +kernel]
      have h1 : pw i1 * 4 ≤ pow10Q k1 * (1 / 4) * 4 :=
        Rat.mul_le_mul_of_nonneg_right (Rat.le_trans hu_lo (Rat.le_of_lt hur_lt)) (by decide +kernel)
      have h2 : pow10Q k1 * (1 / 4) * 4 = pow10Q k1 := by
        rw [Rat.mul_assoc, show (1 / 4 : Rat) * 4 = 1 by decide +kernel, Rat.mul_one]
      rw [hpw4]; rwa [h2] at h1
    have hlog := pw_le_pow10_log hlt
    have hstep : (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 59 (10 ^ 2) ≤ (k1 : Rat) := by
      have hs_lo : mkRat 6 (10) ≤ (2 : Rat) * (if 0 ≤ i1 + 2 then mkRat 643 2136 else mkRat 146 485) := by
        split <;> decide +kernel
      have h1 := hi1_slope_err (if 0 ≤ i1 then mkRat 643 2136 else mkRat 146 485) (by split <;> simp)
      have hgap : (i1 : Rat) * (if 0 ≤ i1 then mkRat 643 2136 else mkRat 146 485) ≤
          (i1 : Rat) * (if 0 ≤ i1 + 2 then mkRat 643 2136 else mkRat 146 485) + mkRat 2 (10 ^ 3) := by
        by_cases h0 : i1 = -2 ∨ i1 = -1
        · rcases h0 with h | h <;> rw [h] <;> decide +kernel
        · have heq_b : (0 ≤ i1 + 2) ↔ (0 ≤ i1) := by omega
          simp only [heq_b]
          have h0' : (0 : Rat) ≤ mkRat 2 (10 ^ 3) := by decide +kernel
          simpa [Rat.add_zero] using Rat.add_le_add_left (c := (i1 : Rat) * (if 0 ≤ i1 then mkRat 643 2136 else mkRat 146 485)).2 h0'
      have h2 : (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) ≤
          (i1 : Rat) * (if 0 ≤ i1 + 2 then mkRat 643 2136 else mkRat 146 485) + mkRat 4 (10 ^ 3) := by
        have hstep1 := Rat.le_trans h1 (Rat.add_le_add_right.2 hgap)
        rwa [Rat.add_assoc, show mkRat 2 (10 ^ 3) + mkRat 2 (10 ^ 3) = mkRat 4 (10 ^ 3) by decide +kernel] at hstep1
      have hcast : ((i1 + 2 : Int) : Rat) = (i1 : Rat) + 2 := by rw [Rat.intCast_add]; rfl
      rw [hcast, Rat.add_mul] at hlog
      have h3 := Rat.le_trans (rat_add_le_add' h2 hs_lo) (by
        have hsw : ((i1 : Rat) * (if 0 ≤ i1 + 2 then mkRat 643 2136 else mkRat 146 485) + mkRat 4 (10 ^ 3)) +
            2 * (if 0 ≤ i1 + 2 then mkRat 643 2136 else mkRat 146 485) =
            ((i1 : Rat) * (if 0 ≤ i1 + 2 then mkRat 643 2136 else mkRat 146 485) +
            2 * (if 0 ≤ i1 + 2 then mkRat 643 2136 else mkRat 146 485)) + mkRat 4 (10 ^ 3) := by
          rw [Rat.add_assoc, Rat.add_comm (mkRat 4 (10 ^ 3)), ← Rat.add_assoc]
        have h4 := Rat.add_le_add_right (c := mkRat 4 (10 ^ 3)).2 hlog
        rwa [← hsw] at h4)
      have h5 : (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 59 (10 ^ 2) + mkRat 4 (10 ^ 3) ≤
          (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 6 (10) := by
        rw [Rat.add_assoc]
        exact Rat.add_le_add_left.2 (by decide +kernel)
      have h6 := Rat.le_trans h5 h3
      have h7 := rat_sub_le_sub_right' (c := mkRat 4 (10 ^ 3)) h6
      rwa [rat_add_sub_cancel', rat_add_sub_cancel'] at h7
    have hds_lt_k1 : dsr < (k1 : Rat) := by
      have a1 := Rat.mul_le_mul_of_nonneg_right hd_hi hc1_v
      have hlin_le : dsLin d2r i1 + mkRat 1 (10 ^ 10) < (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 59 (10 ^ 2) := by
        unfold dsLin
        have hre : (d2r - 3 / 2) * mkRat 289529654602168 (10 ^ 15) + mkRat 1760912590558 (10 ^ 13) +
            (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 1 (10 ^ 10) =
            (i1 : Rat) * mkRat 301029995663981 (10 ^ 15) +
            ((d2r - 3 / 2) * mkRat 289529654602168 (10 ^ 15) + mkRat 1760912590558 (10 ^ 13) + mkRat 1 (10 ^ 10)) :=
          rat_add4_perm _ _ _ _
        rw [hre]
        have hc' : (1 / 2 : Rat) * mkRat 289529654602168 (10 ^ 15) + mkRat 1760912590558 (10 ^ 13) +
            mkRat 1 (10 ^ 10) < mkRat 59 (10 ^ 2) := by decide +kernel
        have hsum_lt := rat_lt_of_le_of_lt' (Rat.add_le_add_right.2 (Rat.add_le_add_right.2 a1)) hc'
        exact rat_add_lt_add_left' hsum_lt
      exact rat_lt_of_lt_of_le (rat_lt_trans' hds_err_bounds.2 hlin_le) hstep
    exact Rat.not_lt.2 hk1_bounds.1 hds_lt_k1
  have hk1_u_hi : ur < pow10Q (k1 + 1) * (1 - mkRat 1 (10 ^ 9)) := by
    refine Classical.byContradiction fun hc => ?_
    have huge : pow10Q (k1 + 1) * (1 - mkRat 1 (10 ^ 9)) ≤ ur := by
      exact Rat.not_lt.1 hc
    obtain ⟨ik, mk, hpk_lo, hpk_hi, hmk_lo, _, hck_ds⟩ :=
      checkOneK_sound (k1 + 1) (by omega) (by omega)
    have hck_ds' : ((k1 : Rat) + 1) + mkRat 5 (10 ^ 9) ≤
        ((mk : Rat) * pw (-31) - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
          mkRat 1760912590558 (10 ^ 13) +
          (ik : Rat) * mkRat 301029995663981 (10 ^ 15) := by
      unfold dsLin at hck_ds
      rwa [Rat.intCast_add] at hck_ds
    have hge_lin : (k1 : Rat) + 1 + mkRat 1 (10 ^ 10) ≤ dsLin d2r i1 := by
      by_cases hgt : ik < i1
      · have hi_ge : (ik : Rat) + 1 ≤ (i1 : Rat) := by
          have h := Rat.intCast_le_intCast.2 (show ik + 1 ≤ i1 by omega)
          rwa [Rat.intCast_add] at h
        have hmk_lt2 : (mk : Rat) * pw (-31) < 2 := by
          have hq_lt2 : pow10Q (k1 + 1) / pw ik < 2 := by
            rw [Rat.div_lt_iff (pw_pos ik)]; simpa [pw_succ] using hpk_hi
          exact rat_lt_of_le_of_lt' hmk_lo hq_lt2
        have hmk_d : (mk : Rat) * pw (-31) - 3 / 2 ≤ 1 / 2 := by
          have h := rat_sub_le_sub_right' (c := (3 / 2 : Rat)) (Rat.le_of_lt hmk_lt2)
          rwa [show (2 : Rat) - 3 / 2 = 1 / 2 by decide +kernel] at h
        have a1 := Rat.mul_le_mul_of_nonneg_right hd_lo hc1_v
        have a2 := Rat.mul_le_mul_of_nonneg_right hmk_d hc1_v
        have a3 := Rat.mul_le_mul_of_nonneg_right hi_ge hc3_pos
        have hdelta : (1 / 2 : Rat) * mkRat 289529654602168 (10 ^ 15) +
            (ik : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 1 (10 ^ 10) ≤
            (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) +
            ((ik : Rat) + 1) * mkRat 301029995663981 (10 ^ 15) + mkRat 5 (10 ^ 9) := by
          rw [Rat.add_mul, Rat.one_mul]
          have hdiff : mkRat 1 (10 ^ 10) + mkRat 289529654602168 (10 ^ 15) ≤
              mkRat 5 (10 ^ 9) + mkRat 301029995663981 (10 ^ 15) := by decide +kernel
          have hhalf : (1 / 2 : Rat) * mkRat 289529654602168 (10 ^ 15) =
              (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) + mkRat 289529654602168 (10 ^ 15) := by
            decide +kernel
          have hreL : (1 / 2 : Rat) * mkRat 289529654602168 (10 ^ 15) +
              (ik : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 1 (10 ^ 10) =
              (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) +
              (ik : Rat) * mkRat 301029995663981 (10 ^ 15) +
              (mkRat 1 (10 ^ 10) + mkRat 289529654602168 (10 ^ 15)) := by
            rw [hhalf]; exact rat_reL _ _ _ _
          have hreR : (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) +
              ((ik : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 301029995663981 (10 ^ 15)) +
              mkRat 5 (10 ^ 9) =
              (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) +
              (ik : Rat) * mkRat 301029995663981 (10 ^ 15) +
              (mkRat 5 (10 ^ 9) + mkRat 301029995663981 (10 ^ 15)) :=
            rat_reR _ _ _ _
          rw [hreL, hreR]
          exact Rat.add_le_add_left.2 hdiff
        have hsum1 : ((k1 : Rat) + 1) + mkRat 5 (10 ^ 9) + mkRat 1 (10 ^ 10) ≤
            (1 / 2 : Rat) * mkRat 289529654602168 (10 ^ 15) +
            mkRat 1760912590558 (10 ^ 13) +
            (ik : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 1 (10 ^ 10) :=
          Rat.add_le_add_right.2 (Rat.le_trans hck_ds' (Rat.add_le_add_right.2 (Rat.add_le_add_right.2 a2)))
        have hsum2 : (1 / 2 : Rat) * mkRat 289529654602168 (10 ^ 15) +
            mkRat 1760912590558 (10 ^ 13) +
            (ik : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 1 (10 ^ 10) ≤
            (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) +
            mkRat 1760912590558 (10 ^ 13) +
            ((ik : Rat) + 1) * mkRat 301029995663981 (10 ^ 15) + mkRat 5 (10 ^ 9) := by
          have hsw1 : ∀ p q r s : Rat, p + q + r + s = (p + r + s) + q := by
            intro p q r s
            rw [Rat.add_assoc (p + q) r s, Rat.add_assoc p q (r + s),
              Rat.add_comm q (r + s), ← Rat.add_assoc p (r + s) q, ← Rat.add_assoc p r s]
          rw [hsw1 ((1 / 2 : Rat) * mkRat 289529654602168 (10 ^ 15)),
              hsw1 ((-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15))]
          exact Rat.add_le_add_right.2 hdelta
        have hsum3 : (-(1 / 2 : Rat)) * mkRat 289529654602168 (10 ^ 15) +
            mkRat 1760912590558 (10 ^ 13) +
            ((ik : Rat) + 1) * mkRat 301029995663981 (10 ^ 15) + mkRat 5 (10 ^ 9) ≤
            dsLin d2r i1 + mkRat 5 (10 ^ 9) := by
          unfold dsLin
          exact Rat.add_le_add_right.2 (rat_add_le_add' (Rat.add_le_add_right.2 a1) a3)
        have hfin := Rat.le_trans (Rat.le_trans hsum1 hsum2) hsum3
        have hswL : ((k1 : Rat) + 1) + mkRat 5 (10 ^ 9) + mkRat 1 (10 ^ 10) =
            ((k1 : Rat) + 1 + mkRat 1 (10 ^ 10)) + mkRat 5 (10 ^ 9) := by
          rw [Rat.add_assoc, Rat.add_comm (mkRat 5 (10 ^ 9)), ← Rat.add_assoc]
        rw [hswL] at hfin
        have hcancel := rat_sub_le_sub_right' (c := mkRat 5 (10 ^ 9)) hfin
        rwa [rat_add_sub_cancel', rat_add_sub_cancel'] at hcancel
      · by_cases heq : i1 = ik
        · rw [heq] at hd2_le hd2_gap
          have hq_ge : pow10Q (k1 + 1) / pw ik * (1 - mkRat 1 (10 ^ 9)) ≤ ur / pw ik := by
            rw [Rat.div_def, Rat.div_def, Rat.mul_assoc, Rat.mul_comm (pw ik)⁻¹, ← Rat.mul_assoc]
            exact Rat.mul_le_mul_of_nonneg_right huge (Rat.le_of_lt (rat_inv_pos (pw_pos ik)))
          have hq_lt2 : pow10Q (k1 + 1) / pw ik < 2 := by
            rw [Rat.div_lt_iff (pw_pos ik)]; simpa [pw_succ] using hpk_hi
          have hd2_ge : (mk : Rat) * pw (-31) - mkRat 3 (10 ^ 9) ≤ d2r := by
            have h1 : (mk : Rat) * pw (-31) * (1 - mkRat 1 (10 ^ 9)) ≤ ur / pw ik :=
              Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hmk_lo (by decide +kernel)) hq_ge
            have h2 : (mk : Rat) * pw (-31) ≤ 2 := Rat.le_trans hmk_lo (Rat.le_of_lt hq_lt2)
            have h3 : (mk : Rat) * pw (-31) * mkRat 1 (10 ^ 9) ≤ mkRat 2 (10 ^ 9) := by
              have h := Rat.mul_le_mul_of_nonneg_right h2 (by decide +kernel : (0 : Rat) ≤ mkRat 1 (10 ^ 9))
              rwa [show (2 : Rat) * mkRat 1 (10 ^ 9) = mkRat 2 (10 ^ 9) by decide +kernel] at h
            have h4 : (mk : Rat) * pw (-31) - mkRat 2 (10 ^ 9) ≤ ur / pw ik := by
              have hexp : (mk : Rat) * pw (-31) * (1 - mkRat 1 (10 ^ 9)) =
                  (mk : Rat) * pw (-31) - (mk : Rat) * pw (-31) * mkRat 1 (10 ^ 9) := by
                rw [Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_neg, Rat.mul_one, ← Rat.sub_eq_add_neg]
              rw [hexp] at h1
              exact Rat.le_trans (rat_sub_le_sub_left' h3) h1
            have h31 : pw (-31) ≤ mkRat 1 (10 ^ 9) := by decide +kernel
            have h5 : (mk : Rat) * pw (-31) - mkRat 2 (10 ^ 9) ≤ d2r + mkRat 1 (10 ^ 9) :=
              Rat.le_trans h4 (Rat.le_trans (Rat.le_of_lt hd2_gap) (Rat.add_le_add_left.2 h31))
            have h6 := rat_sub_le_sub_right' (c := mkRat 1 (10 ^ 9)) h5
            rw [rat_add_sub_cancel', Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.add_assoc,
              show -mkRat 2 (10 ^ 9) + -mkRat 1 (10 ^ 9) = -mkRat 3 (10 ^ 9) by decide +kernel,
              ← Rat.sub_eq_add_neg] at h6
            exact h6
          have hd2_shift : (mk : Rat) * pw (-31) - 3 / 2 - mkRat 3 (10 ^ 9) ≤ d2r - 3 / 2 := by
            have h := rat_sub_le_sub_right' (c := (3 / 2 : Rat)) hd2_ge
            have hre : (mk : Rat) * pw (-31) - mkRat 3 (10 ^ 9) - 3 / 2 =
                (mk : Rat) * pw (-31) - 3 / 2 - mkRat 3 (10 ^ 9) := by
              rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.sub_eq_add_neg,
                Rat.add_assoc, Rat.add_comm (-mkRat 3 (10 ^ 9)), ← Rat.add_assoc]
            rwa [hre] at h
          have a1 := Rat.mul_le_mul_of_nonneg_right hd2_shift hc1_v
          rw [Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul, ← Rat.sub_eq_add_neg] at a1
          have hc' : mkRat 1 (10 ^ 10) + mkRat 3 (10 ^ 9) * mkRat 289529654602168 (10 ^ 15) ≤
              mkRat 5 (10 ^ 9) := by decide +kernel
          unfold dsLin; rw [heq]
          have h1 := Rat.add_le_add_right (c := mkRat 1 (10 ^ 10)).2 hck_ds'
          have h2 : ((mk : Rat) * pw (-31) - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
              mkRat 1760912590558 (10 ^ 13) + (ik : Rat) * mkRat 301029995663981 (10 ^ 15) +
              mkRat 1 (10 ^ 10) ≤
              (d2r - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
              mkRat 1760912590558 (10 ^ 13) + (ik : Rat) * mkRat 301029995663981 (10 ^ 15) +
              mkRat 5 (10 ^ 9) := by
            have hle_m : ((mk : Rat) * pw (-31) - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
                mkRat 1 (10 ^ 10) ≤
                (d2r - 3 / 2) * mkRat 289529654602168 (10 ^ 15) + mkRat 5 (10 ^ 9) := by
              have hres := Rat.add_le_add_right (c := mkRat 3 (10 ^ 9) * mkRat 289529654602168 (10 ^ 15)).2 a1
              rw [rat_sub_add_cancel'] at hres
              have hres2 := Rat.add_le_add_right (c := mkRat 1 (10 ^ 10)).2 hres
              rw [Rat.add_assoc ((d2r - 3 / 2) * _)] at hres2
              exact Rat.le_trans hres2 (Rat.add_le_add_left.2 (by rwa [Rat.add_comm] at hc'))
            have hsw3 : ∀ p q r s : Rat, p + q + r + s = (p + s) + (q + r) := by
              intro p q r s
              rw [Rat.add_assoc p q r, Rat.add_assoc p (q + r) s, Rat.add_comm (q + r) s,
                ← Rat.add_assoc]
            rw [hsw3, hsw3]
            exact Rat.add_le_add_right.2 hle_m
          have hfin := Rat.le_trans h1 h2
          have hswL : ((k1 : Rat) + 1) + mkRat 5 (10 ^ 9) + mkRat 1 (10 ^ 10) =
              ((k1 : Rat) + 1 + mkRat 1 (10 ^ 10)) + mkRat 5 (10 ^ 9) := by
            rw [Rat.add_assoc, Rat.add_comm (mkRat 5 (10 ^ 9)), ← Rat.add_assoc]
          rw [hswL] at hfin
          have hcancel := rat_sub_le_sub_right' (c := mkRat 5 (10 ^ 9)) hfin
          rwa [rat_add_sub_cancel', rat_add_sub_cancel'] at hcancel
        · have hi_eq : i1 = ik - 1 := by
            refine Classical.byContradiction fun hne => ?_
            have hpw_le : pw (i1 + 1) ≤ pw (ik - 1) := pw_le (by omega)
            have hhalf : pw (ik - 1) = (1 / 2) * pw ik := by
              have hpw : pw ik = 2 * pw (ik - 1) := by
                have := pw_succ (ik - 1); rwa [show ik - 1 + 1 = ik by omega] at this
              rw [hpw, ← Rat.mul_assoc, show (1 / 2 : Rat) * 2 = 1 by decide +kernel, Rat.one_mul]
            have hlo_ik : (1 / 2) * pw ik ≤ pow10Q (k1 + 1) * (1 - mkRat 1 (10 ^ 9)) := by
              have h12 : (1 / 2 : Rat) ≤ 1 - mkRat 1 (10 ^ 9) := by decide +kernel
              have ha := Rat.mul_le_mul_of_nonneg_right h12 (Rat.le_of_lt (pw_pos ik))
              rw [Rat.mul_comm (1 - mkRat 1 (10 ^ 9)) (pw ik)] at ha
              exact Rat.le_trans ha (Rat.mul_le_mul_of_nonneg_right hpk_lo (by decide +kernel))
            have hcontra : pw (i1 + 1) ≤ ur :=
              Rat.le_trans hpw_le (by rw [hhalf]; exact Rat.le_trans hlo_ik huge)
            exact Rat.not_lt.2 hcontra hu_hi
          have hu_div_ge : 2 * (1 - mkRat 1 (10 ^ 9)) ≤ ur / pw i1 := by
            rw [rat_le_div_iff (pw_pos _)]
            have h2p : 2 * pw i1 = pw ik := by
              rw [hi_eq]; have := pw_succ (ik - 1)
              rw [show ik - 1 + 1 = ik by omega] at this; exact this.symm
            calc 2 * (1 - mkRat 1 (10 ^ 9)) * pw i1
                = (2 * pw i1) * (1 - mkRat 1 (10 ^ 9)) := by
                  rw [Rat.mul_assoc, Rat.mul_comm (1 - mkRat 1 (10 ^ 9)), ← Rat.mul_assoc]
              _ = pw ik * (1 - mkRat 1 (10 ^ 9)) := by rw [h2p]
              _ ≤ pow10Q (k1 + 1) * (1 - mkRat 1 (10 ^ 9)) :=
                  Rat.mul_le_mul_of_nonneg_right hpk_lo (by decide +kernel)
              _ ≤ ur := huge
          have hd2_ge2 : 2 - mkRat 3 (10 ^ 9) ≤ d2r := by
            have h31 : pw (-31) ≤ mkRat 1 (10 ^ 9) := by decide +kernel
            have hstep : 2 * (1 - mkRat 1 (10 ^ 9)) ≤ d2r + mkRat 1 (10 ^ 9) :=
              Rat.le_trans hu_div_ge (Rat.le_trans (Rat.le_of_lt hd2_gap) (Rat.add_le_add_left.2 h31))
            have hsub := rat_sub_le_sub_right' (c := mkRat 1 (10 ^ 9)) hstep
            rw [rat_add_sub_cancel'] at hsub
            rwa [show 2 * (1 - mkRat 1 (10 ^ 9)) - mkRat 1 (10 ^ 9) = 2 - mkRat 3 (10 ^ 9) by decide +kernel] at hsub
          have hpk_near : pow10Q (k1 + 1) < (1 + mkRat 2 (10 ^ 9)) * pw ik := by
            have hlt_ik : ur < pw ik := by
              rw [hi_eq, show ik - 1 + 1 = ik by omega] at hu_hi; exact hu_hi
            have h1 : pow10Q (k1 + 1) * (1 - mkRat 1 (10 ^ 9)) < pw ik :=
              rat_lt_of_le_of_lt' huge hlt_ik
            have h2 : (1 : Rat) ≤ (1 - mkRat 1 (10 ^ 9)) * (1 + mkRat 2 (10 ^ 9)) := by decide +kernel
            have h3 := Rat.mul_lt_mul_of_pos_right h1 (by decide +kernel : (0 : Rat) < 1 + mkRat 2 (10 ^ 9))
            have h4 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.le_of_lt (pow10Q_pos (k1 + 1)))
            rw [Rat.mul_one, ← Rat.mul_assoc] at h4
            rw [Rat.mul_comm (pw ik)] at h3
            exact rat_lt_of_le_of_lt' h4 h3
          have h100 : pow10Q ((k1 + 1) * 100) ≤ pw (ik * 100 + 1) := by
            rw [show (k1 + 1) * 100 = (k1 + 1) * ((100 : Nat) : Int) from rfl, pow10Q_mul_nat (k1 + 1) 100]
            have hpow1 := rat_pow_le_nat (Rat.le_of_lt (pow10Q_pos (k1 + 1))) (Rat.le_of_lt hpk_near) 100
            rw [rat_pow_mul', ← pw_mul_nat ik 100] at hpow1
            have h2lt : (1 + mkRat 2 (10 ^ 9)) ^ 100 ≤ (2 : Rat) := by
              have hind : ∀ n : Nat, n ≤ 100 →
                  (1 + mkRat 2 (10 ^ 9)) ^ n ≤ 1 + (n : Rat) * mkRat 4 (10 ^ 9) := by
                intro n; induction n with
                | zero => intro _; simp [Rat.add_zero]
                | succ m ihm =>
                  intro hm
                  rw [Rat.pow_succ]
                  have hnr : (m : Rat) ≤ 100 := by exact_mod_cast (by omega : m ≤ 100)
                  have hprod_le : (m : Rat) * mkRat 4 (10 ^ 9) * mkRat 2 (10 ^ 9) ≤ mkRat 2 (10 ^ 9) := by
                    have h1 := Rat.mul_le_mul_of_nonneg_right
                      (Rat.mul_le_mul_of_nonneg_right hnr (by decide +kernel : (0 : Rat) ≤ mkRat 4 (10 ^ 9)))
                      (by decide +kernel : (0 : Rat) ≤ mkRat 2 (10 ^ 9))
                    exact Rat.le_trans h1 (by decide +kernel)
                  have hmul_le := Rat.mul_le_mul_of_nonneg_right (ihm (by omega))
                    (by decide +kernel : (0 : Rat) ≤ 1 + mkRat 2 (10 ^ 9))
                  have hexp : (1 + (m : Rat) * mkRat 4 (10 ^ 9)) * (1 + mkRat 2 (10 ^ 9)) =
                      1 + (m : Rat) * mkRat 4 (10 ^ 9) +
                        (mkRat 2 (10 ^ 9) + (m : Rat) * mkRat 4 (10 ^ 9) * mkRat 2 (10 ^ 9)) := by
                    rw [Rat.mul_add, Rat.mul_one, Rat.add_mul, Rat.one_mul, Rat.add_assoc]
                  have hrhs : 1 + ((m + 1 : Nat) : Rat) * mkRat 4 (10 ^ 9) =
                      1 + (m : Rat) * mkRat 4 (10 ^ 9) +
                        (mkRat 2 (10 ^ 9) + mkRat 2 (10 ^ 9)) := by
                    rw [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul,
                      ← Rat.add_assoc,
                      show mkRat 2 (10 ^ 9) + mkRat 2 (10 ^ 9) = mkRat 4 (10 ^ 9) by decide +kernel]
                  rw [hexp] at hmul_le
                  rw [hrhs]
                  exact Rat.le_trans hmul_le (Rat.add_le_add_left.2 (Rat.add_le_add_left.2 hprod_le))
              exact Rat.le_trans (hind 100 (Nat.le_refl _)) (by decide +kernel)
            have hfin : (1 + mkRat 2 (10 ^ 9)) ^ 100 * pw (ik * 100) ≤ 2 * pw (ik * 100) :=
              Rat.mul_le_mul_of_nonneg_right h2lt (Rat.le_of_lt (pw_pos _))
            rw [show 2 * pw (ik * 100) = pw (ik * 100 + 1) by rw [pw_succ]] at hfin
            exact Rat.le_trans hpow1 hfin
          have hlog := pow10_le_pw_log h100
          have hik_abs : Rat.abs (ik : Rat) ≤ 1075 := by
            rw [abs_intCast]; exact_mod_cast (by omega : ik.natAbs ≤ 1075)
          have hik_lb : (k1 : Rat) + 1 - mkRat 1 (10 ^ 2) ≤ (ik : Rat) * mkRat 301029995663981 (10 ^ 15) := by
            let s := if 0 ≤ ik * 100 + 1 then mkRat 146 485 else mkRat 643 2136
            have hs_gap : Rat.abs (s - mkRat 301029995663981 (10 ^ 15)) ≤ mkRat 1 (10 ^ 6) := by
              dsimp only [s]; split <;> decide +kernel
            have hmul_ub : (ik : Rat) * s - (ik : Rat) * mkRat 301029995663981 (10 ^ 15) ≤ mkRat 2 (10 ^ 3) := by
              have htot : Rat.abs ((ik : Rat) * (s - mkRat 301029995663981 (10 ^ 15))) ≤ mkRat 2 (10 ^ 3) := by
                rw [abs_mul]
                have h1 := Rat.mul_le_mul_of_nonneg_right hik_abs (abs_nonneg (s - mkRat 301029995663981 (10 ^ 15)))
                have h2 := Rat.mul_le_mul_of_nonneg_left hs_gap (by decide : (0 : Rat) ≤ 1075)
                exact Rat.le_trans (Rat.le_trans h1 h2) (by decide +kernel)
              have hmul_sub : (ik : Rat) * (s - mkRat 301029995663981 (10 ^ 15)) =
                  (ik : Rat) * s - (ik : Rat) * mkRat 301029995663981 (10 ^ 15) := by
                rw [Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_neg, ← Rat.sub_eq_add_neg]
              rw [abs_eq_ite] at htot
              split at htot
              · rename_i hneg
                have h0 : 0 ≤ mkRat 2 (10 ^ 3) := by decide +kernel
                have hle0 := Rat.le_of_lt hneg
                rw [hmul_sub] at hle0
                exact Rat.le_trans hle0 h0
              · rwa [hmul_sub] at htot
            have hlog_c : ((k1 : Rat) + 1) * 100 ≤ ((ik : Rat) * 100 + 1) * s := by
              simpa only [s, Rat.intCast_mul, Rat.intCast_add,
                show ((1 : Int) : Rat) = 1 by decide +kernel,
                show ((100 : Int) : Rat) = 100 by decide +kernel] using hlog
            have hlog' : (k1 : Rat) + 1 ≤ (ik : Rat) * s + mkRat 1 (100) * s := by
              apply rat_le_of_mul_le_mul_right' _ (by decide : (0 : Rat) < 100)
              have hR : ((ik : Rat) * s + mkRat 1 (100) * s) * 100 = ((ik : Rat) * 100 + 1) * s := by
                rw [Rat.add_mul, Rat.add_mul, Rat.one_mul]
                congr 1
                · rw [Rat.mul_assoc, Rat.mul_comm s 100, ← Rat.mul_assoc]
                · rw [Rat.mul_assoc, Rat.mul_comm s 100, ← Rat.mul_assoc,
                    show mkRat 1 100 * 100 = 1 by decide +kernel, Rat.one_mul]
              rwa [hR]
            have h100s : mkRat 1 (100) * s ≤ mkRat 4 (10 ^ 3) := by
              dsimp only [s]; split <;> decide +kernel
            have hchain : (k1 : Rat) + 1 ≤
                (ik : Rat) * mkRat 301029995663981 (10 ^ 15) + mkRat 6 (10 ^ 3) := by
              have h1 := Rat.le_trans hlog' (rat_add_le_add' (rat_le_of_sub_le' hmul_ub) h100s)
              rwa [Rat.add_assoc, show mkRat 2 (10 ^ 3) + mkRat 4 (10 ^ 3) = mkRat 6 (10 ^ 3) by decide +kernel] at h1
            have h6_le : mkRat 6 (10 ^ 3) ≤ mkRat 1 (10 ^ 2) := by decide +kernel
            have hchain' := Rat.le_trans hchain (Rat.add_le_add_left.2 h6_le)
            exact rat_sub_le_of_le_add' (by rwa [Rat.add_comm ((ik : Rat) * mkRat 301029995663981 (10 ^ 15))] at hchain')
          unfold dsLin; rw [hi_eq]
          have hd2_shift : 2 - mkRat 3 (10 ^ 9) - 3 / 2 ≤ d2r - 3 / 2 :=
            rat_sub_le_sub_right' hd2_ge2
          have a1 := Rat.mul_le_mul_of_nonneg_right hd2_shift hc1_v
          have hc' : mkRat 1 (10 ^ 10) + mkRat 1 (10 ^ 2) + mkRat 301029995663981 (10 ^ 15) ≤
              (2 - mkRat 3 (10 ^ 9) - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
              mkRat 1760912590558 (10 ^ 13) := by decide +kernel
          have hik_eq : ((ik - 1 : Int) : Rat) * mkRat 301029995663981 (10 ^ 15) =
              (ik : Rat) * mkRat 301029995663981 (10 ^ 15) - mkRat 301029995663981 (10 ^ 15) := by
            rw [show ik - 1 = ik + (-1) by omega, Rat.intCast_add, Rat.add_mul,
              show ((-1 : Int) : Rat) = -1 from rfl, Rat.neg_mul, Rat.one_mul, ← Rat.sub_eq_add_neg]
          rw [hik_eq]
          have h1 : (k1 : Rat) + 1 + mkRat 1 (10 ^ 10) ≤
              (ik : Rat) * mkRat 301029995663981 (10 ^ 15) + (mkRat 1 (10 ^ 10) + mkRat 1 (10 ^ 2)) := by
            have hre : (k1 : Rat) + 1 - mkRat 1 (10 ^ 2) + mkRat 1 (10 ^ 10) =
                (k1 : Rat) + 1 + mkRat 1 (10 ^ 10) - mkRat 1 (10 ^ 2) := by
              rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.add_assoc, Rat.add_comm (-_), ← Rat.add_assoc]
            have hsub := rat_le_of_sub_le' (by
              rw [← hre]; exact Rat.add_le_add_right (c := mkRat 1 (10 ^ 10)).2 hik_lb)
            rw [Rat.add_comm (mkRat 1 (10 ^ 2)), Rat.add_assoc] at hsub
            rw [← Rat.add_assoc (k1 : Rat), Rat.add_assoc ((ik : Rat) * _)] at hsub
            exact hsub
          have h2 : (ik : Rat) * mkRat 301029995663981 (10 ^ 15) + (mkRat 1 (10 ^ 10) + mkRat 1 (10 ^ 2)) ≤
              ((2 - mkRat 3 (10 ^ 9) - 3 / 2) * mkRat 289529654602168 (10 ^ 15) +
                mkRat 1760912590558 (10 ^ 13)) +
              ((ik : Rat) * mkRat 301029995663981 (10 ^ 15) - mkRat 301029995663981 (10 ^ 15)) := by
            have hstep := Rat.add_le_add_left (c := (ik : Rat) * mkRat 301029995663981 (10 ^ 15) - mkRat 301029995663981 (10 ^ 15)).2 hc'
            rw [Rat.add_comm _ ((2 - _ - _) * _ + _), rat_sub_add_cancel_right] at hstep
            exact hstep
          exact Rat.le_trans (Rat.le_trans h1 h2) (Rat.add_le_add_right.2 (Rat.add_le_add_right.2 a1))
    have hds_ge : (k1 : Rat) + 1 ≤ dsr := by
      have h1 := rat_sub_le_sub_right' (c := mkRat 1 (10 ^ 10)) hge_lin
      rw [rat_add_sub_cancel'] at h1
      exact Rat.le_trans h1 (Rat.le_of_lt hds_err_bounds.1)
    exact Rat.not_lt.2 hds_ge hk1_bounds.2
  exact ⟨hu_range, hk1_lo, hk1_hi, hk1_u_lo, hk1_u_hi⟩

/-- Exact bounds on `k1`, `k`, and `k_check` in `_Py_dg_dtoa` for every positive finite nonzero `u`. -/
theorem dtoa_k_spec {u : F64} (hf : u.isFinite = true) (hs : u.sign = false)
    (hz : u.isZero = false) :
    let (_, be, bbits) := d2b u
    let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
    let (d2', i1, _) : F64 × Int × Bool :=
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
    (-324 : Int) ≤ k ∧ k ≤ 308 ∧
      pow10Q (k - 1) ≤ u.toRat ∧ u.toRat < pow10Q (k + 1) ∧
      pow10Q k * (1 / 4) ≤ u.toRat ∧
      (k_check = false → -1 ≤ k ∧ k ≤ 22 ∧ pow10Q k ≤ u.toRat) ∧
      (k = k1 → u.toRat < pow10Q (k + 1) * (1 - mkRat 1 (10 ^ 9))) ∧
      (k = k1 - 1 → k_check = false ∧ -1 ≤ k ∧ k ≤ 21 ∧ u.toRat ≤ pow10Q (k + 1) * (1 - pw (-53))) ∧
      (0 ≤ be → 0 ≤ k) := by
  have hd2 := dtoa_d2_i1_spec hf hs hz
  dsimp only at hd2
  generalize hd2b : d2b u = b_res at hd2 ⊢
  obtain ⟨b0, be, bbits⟩ := b_res
  let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
  let d_res : F64 × Int × Bool :=
    if i0 != 0 then
      (mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u), (i0 : Int) - Bias, false)
    else
      let i : Int := bbits + be + ((Bias : Int) + (P - 1) - 1)
      let x : Nat :=
        if 32 < i then shl32 (word0 u) (64 - i).toNat ||| (word1 u / 2 ^ (i - 32).toNat)
        else shl32 (word1 u) (32 - i).toNat
      let d := F64.ofInt x
      (setWord0 d (word0 d + 2 ^ 32 - 31 * Exp_msk1), i - ((Bias : Int) + (P - 1) - 1 + 1), true)
  obtain ⟨hd2f, _, hd2lo, hd2hi, hi1_lo, hi1_hi, _, hu_lo, hu_hi, hd2_le, hd2_gap⟩ := hd2
  let ds := F64.add
    (F64.add (F64.mul (F64.sub d_res.1 (F64.ofBits 0x3ff8000000000000))
        (F64.ofRat (mkRat 289529654602168 (10 ^ 15))))
      (F64.ofRat (mkRat 1760912590558 (10 ^ 13))))
    (F64.mul (F64.ofInt d_res.2.1) (F64.ofRat (mkRat 301029995663981 (10 ^ 15))))
  let k0 := ds.truncInt
  let k1 := if F64.lt ds d0 && F64.ne ds (F64.ofInt k0) then k0 - 1 else k0
  let k_res : Int × Bool :=
    if 0 ≤ k1 && k1 ≤ Ten_pmax then
      (if F64.lt u (tens k1.toNat) then k1 - 1 else k1, false)
    else (k1, true)
  change (-324 : Int) ≤ k_res.1 ∧ k_res.1 ≤ 308 ∧
      pow10Q (k_res.1 - 1) ≤ u.toRat ∧ u.toRat < pow10Q (k_res.1 + 1) ∧
      pow10Q k_res.1 * (1 / 4) ≤ u.toRat ∧
      (k_res.2 = false → -1 ≤ k_res.1 ∧ k_res.1 ≤ 22 ∧ pow10Q k_res.1 ≤ u.toRat) ∧
      (k_res.1 = k1 → u.toRat < pow10Q (k_res.1 + 1) * (1 - mkRat 1 (10 ^ 9))) ∧
      (k_res.1 = k1 - 1 → k_res.2 = false ∧ -1 ≤ k_res.1 ∧ k_res.1 ≤ 21 ∧ u.toRat ≤ pow10Q (k_res.1 + 1) * (1 - pw (-53))) ∧
      (0 ≤ be → 0 ≤ k_res.1)
  obtain ⟨hdsf, hds_err⟩ := ds_approx d_res.1 d_res.2.1 hd2f hd2lo hd2hi hi1_lo hi1_hi
  obtain ⟨hds_err_bounds, hds_abs_lt, hds_nn_fn⟩ :=
    ds_abs_lt_core d_res.1.toRat d_res.2.1 ds.toRat hd2lo hd2hi hi1_lo hi1_hi hds_err
  have hk1_bounds : (k1 : Rat) ≤ ds.toRat ∧ ds.toRat < (k1 : Rat) + 1 := by
    by_cases hneg : ds.toRat < 0
    · have hlt : F64.lt ds d0 = true := by
        rw [lt_of_finite hdsf d0_isFinite, d0_toRat, decide_eq_true_eq]; exact hneg
      have hfl : (ds.floorInt : Rat) ≤ ds.toRat ∧ ds.toRat < (ds.floorInt : Rat) + 1 :=
        ⟨Rat.floor_le ds.toRat, rat_lt_floor_add_one ds.toRat⟩
      have hce : (ds.ceilInt : Rat) - 1 < ds.toRat ∧ ds.toRat ≤ (ds.ceilInt : Rat) := by
        have he : ds.ceilInt = -((-ds.toRat).floor) := Rat.ceil_eq_neg_floor_neg _
        constructor
        · rw [he, Rat.intCast_neg]
          exact rat_ceil_sub_one_lt ds.toRat (-ds.toRat).floor (rat_lt_floor_add_one (-ds.toRat))
        · have h := Rat.floor_le (-ds.toRat)
          rw [he, Rat.intCast_neg]
          have h1 := Rat.neg_le_neg h
          rwa [Rat.neg_neg] at h1
      have htr : k0 = ds.ceilInt := truncInt_eq_ceil_of_lt_zero hdsf hneg
      have hk0_abs : k0.natAbs < 2 ^ 53 := by
        rw [abs_eq_ite] at hds_abs_lt
        have h1 : -400 < ds.toRat := by
          split at hds_abs_lt
          · have h := rat_add_lt_add_left' (c := ds.toRat - 400) hds_abs_lt
            have hL : ds.toRat - 400 + -ds.toRat = -400 := by
              rw [Rat.sub_eq_add_neg, Rat.add_assoc, Rat.add_comm (-400), ← Rat.add_assoc,
                Rat.add_neg_cancel, Rat.zero_add]
            have hR : ds.toRat - 400 + 400 = ds.toRat := rat_sub_add_cancel' ds.toRat 400
            rwa [hL, hR] at h
          · rename_i hnn; exact rat_lt_of_lt_of_le (by decide : (-400 : Rat) < 0) (Rat.not_lt.1 hnn)
        have h2 : (k0 : Rat) < 1 := by
          rw [htr]
          have h := rat_add_lt_add_right' (c := 1) (rat_lt_trans' hce.1 hneg)
          rw [rat_sub_add_cancel', Rat.zero_add] at h
          exact h
        have h3 : (-400 : Rat) < (k0 : Rat) := by
          rw [htr]; exact rat_lt_of_lt_of_le h1 hce.2
        have h4 : (-400 : Int) < k0 := Rat.intCast_lt_intCast.1 h3
        have h5 : k0 < (1 : Int) := Rat.intCast_lt_intCast.1 h2
        omega
      have ⟨hf0, hr0⟩ := ofInt_small hk0_abs
      by_cases hint : ds.toRat = (k0 : Rat)
      · have hne : F64.ne ds (F64.ofInt k0) = false := by
          unfold F64.ne; rw [eq_of_finite hdsf hf0, hr0, decide_eq_true hint]; rfl
        have hk1e : k1 = k0 := by dsimp only [k1]; rw [hlt, hne]; rfl
        rw [hk1e, hint]
        refine ⟨Rat.le_refl, ?_⟩
        simpa [Rat.add_zero] using rat_add_lt_add_left' (c := (k0 : Rat)) (by decide : (0 : Rat) < 1)
      · have hne : F64.ne ds (F64.ofInt k0) = true := by
          unfold F64.ne; rw [eq_of_finite hdsf hf0, hr0, decide_eq_false hint]; rfl
        have hk1e : k1 = k0 - 1 := by dsimp only [k1]; rw [hlt, hne]; rfl
        rw [hk1e, htr]
        have hcf : ds.ceilInt - 1 = ds.floorInt := by
          have h1 : ds.floorInt < ds.ceilInt := by
            refine Classical.byContradiction fun hc => ?_
            have hle := Rat.intCast_le_intCast.2 (show ds.ceilInt ≤ ds.floorInt by omega)
            have heq_f : ds.toRat = (ds.ceilInt : Rat) :=
              Rat.le_antisymm hce.2 (Rat.le_trans hle hfl.1)
            rw [htr] at hint; exact hint heq_f
          have h2 : ds.ceilInt ≤ ds.floorInt + 1 := by
            refine Classical.byContradiction fun hc => ?_
            have hle := Rat.intCast_le_intCast.2 (show ds.floorInt + 2 ≤ ds.ceilInt by omega)
            rw [Rat.intCast_add] at hle
            have hsub := rat_sub_le_sub_right' (c := 1) hle
            have hL : ((ds.floorInt : Rat) + ((2 : Int) : Rat)) - 1 = (ds.floorInt : Rat) + 1 := by
              rw [Rat.sub_eq_add_neg, Rat.add_assoc, show ((2 : Int) : Rat) + -1 = 1 by decide +kernel]
            rw [hL] at hsub
            exact Rat.not_lt.2 (Rat.le_of_lt (rat_lt_of_le_of_lt' hsub hce.1)) hfl.2
          omega
        rw [hcf]; exact hfl
    · have hlt : F64.lt ds d0 = false := by
        rw [lt_of_finite hdsf d0_isFinite, d0_toRat]; exact decide_eq_false hneg
      have hk1e : k1 = k0 := by dsimp only [k1]; rw [hlt]; rfl
      have htr : k0 = ds.floorInt := truncInt_eq_floor_of_nonneg hdsf (Rat.not_lt.1 hneg)
      rw [hk1e, htr]; exact ⟨Rat.floor_le ds.toRat, rat_lt_floor_add_one ds.toRat⟩
  obtain ⟨hu_range, hk1_lo, hk1_hi, hk1_u_lo, hk1_u_hi⟩ :=
    ds_k1_core d_res.1.toRat d_res.2.1 ds.toRat u.toRat k1 hd2lo hd2hi hi1_lo hi1_hi
      hu_lo hu_hi hd2_le hd2_gap hds_err_bounds hk1_bounds
  have h10_exact : ∀ n : Nat, n ≤ 22 → (tens n).isFinite = true ∧ (tens n).toRat = pow10Q (n : Int) := by
    intro n hn; obtain ⟨f, r⟩ := tens_exact n (by omega); exact ⟨f, by rw [r, pow10Q_natCast]⟩
  have hgap_10 : ∀ n : Nat, 1 ≤ n → n ≤ 22 →
      u.toRat < pow10Q (n : Int) → u.toRat ≤ pow10Q (n : Int) * (1 - pw (-53)) := by
    intro n hn1 hn2 hlt
    let p := 10 ^ n
    have hp_pos : 0 < p := Nat.pow_pos (by decide)
    have hbl : pw (p.log2 : Int) ≤ (p : Rat) := by
      rw [pw_natCast]; exact Rat.natCast_le_natCast.2 (Nat.log2_self_le (by omega))
    have hbh : (p : Rat) < pw ((p.log2 : Int) + 1) := by
      rw [show (p.log2 : Int) + 1 = ((p.log2 + 1 : Nat) : Int) by omega, pw_natCast]
      exact Rat.natCast_lt_natCast.2 Nat.lt_log2_self
    have hp_eq : pow10Q (n : Int) = (p : Rat) := pow10Q_natCast n
    rw [hp_eq] at hlt ⊢
    by_cases hsmall : u.toRat ≤ pw (p.log2 : Int)
    · have hge_gap : ∀ m : Fin 23, 1 ≤ m.1 →
          pw ((10 ^ m.1).log2 : Int) ≤ ((10 ^ m.1 : Nat) : Rat) * (1 - pw (-53)) := by decide +kernel
      exact Rat.le_trans hsmall (hge_gap ⟨n, by omega⟩ hn1)
    · have hgt_l : pw (p.log2 : Int) < u.toRat := rat_lt_of_not_le' hsmall
      obtain ⟨htf, htr⟩ := tens_exact n (by omega)
      have hts : (tens n).sign = false := by
        cases hc : (tens n).sign
        · rfl
        · exfalso
          have hnn := Rat.mul_nonneg (Rat.natCast_nonneg (a := (tens n).mant)) (Rat.le_of_lt (pw_pos (tens n).lsbExp))
          have hnp : (tens n).toRat ≤ 0 := by
            rw [toRat_of_finite htf, hc, ite_eq_left rfl]
            have := Rat.neg_le_neg hnn; rwa [Rat.neg_zero] at this
          exact Rat.not_lt.2 (htr ▸ hnp) (natCast_pos' hp_pos)
      have hp_lsb : (p.log2 : Int) - 52 ≤ (tens n).lsbExp := by
        have hlo' : pw (p.log2 : Int) ≤ (tens n).toRat := by rw [htr]; exact hbl
        rw [toRat_of_finite htf, hts, ite_eq_right (by decide)] at hlo'
        have hm_lt : ((tens n).mant : Rat) < pw 53 := by
          rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
          exact Rat.natCast_lt_natCast.2 (mant_lt _)
        have hpw_lt : pw (p.log2 : Int) < pw (53 + (tens n).lsbExp) := by
          rw [pw_add]
          exact rat_lt_of_le_of_lt' hlo' (Rat.mul_lt_mul_of_pos_right hm_lt (pw_pos _))
        refine Classical.byContradiction fun hc => ?_
        exact Rat.not_lt.2 (pw_le (a := 53 + (tens n).lsbExp) (b := (p.log2 : Int)) (by omega)) hpw_lt
      have hu_lsb : (p.log2 : Int) - 52 ≤ u.lsbExp := by
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at hgt_l
        have hm_lt : (u.mant : Rat) < pw 53 := by
          rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
          exact Rat.natCast_lt_natCast.2 (mant_lt _)
        have hpw_lt : pw (p.log2 : Int) < pw (53 + u.lsbExp) := by
          rw [pw_add]; exact rat_lt_of_lt_of_le hgt_l (Rat.le_of_lt (Rat.mul_lt_mul_of_pos_right hm_lt (pw_pos _)))
        refine Classical.byContradiction fun hc => ?_
        exact Rat.not_lt.2 (pw_le (a := 53 + u.lsbExp) (b := (p.log2 : Int)) (by omega)) hpw_lt
      obtain ⟨M, hM⟩ := grid_multiple (M := u.mant) hu_lsb
      obtain ⟨N, hN⟩ := grid_multiple (M := (tens n).mant) hp_lsb
      have hu_eq : u.toRat = (M : Rat) * pw ((p.log2 : Int) - 52) := by
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hM]
      have hp_eq' : (p : Rat) = (N : Rat) * pw ((p.log2 : Int) - 52) := by
        rw [← htr, toRat_of_finite htf, hts, ite_eq_right (by decide), hN]
      have hMN : M < N := by
        rw [hu_eq, hp_eq'] at hlt
        exact Rat.natCast_lt_natCast.1 (rat_lt_of_mul_lt_mul_right' hlt (pw_pos _))
      have hdiff : u.toRat + pw ((p.log2 : Int) - 52) ≤ (p : Rat) := by
        rw [hu_eq, hp_eq']
        have hmn : (M : Rat) + 1 ≤ (N : Rat) := by exact_mod_cast hMN
        have hmul := Rat.mul_le_mul_of_nonneg_right hmn (Rat.le_of_lt (pw_pos ((p.log2 : Int) - 52)))
        rwa [Rat.add_mul, Rat.one_mul] at hmul
      have hgap_p : (p : Rat) * pw (-53) ≤ pw ((p.log2 : Int) - 52) := by
        calc (p : Rat) * pw (-53) ≤ pw ((p.log2 : Int) + 1) * pw (-53) :=
              Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hbh) (Rat.le_of_lt (pw_pos (-53)))
          _ = pw ((p.log2 : Int) - 52) := by rw [← pw_add]; congr 1; omega
      have h1 := Rat.le_trans (Rat.add_le_add_left.2 hgap_p) hdiff
      have h2 := rat_le_sub_of_add_le' h1
      have hR : (p : Rat) - (p : Rat) * pw (-53) = (p : Rat) * (1 - pw (-53)) := by
        rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg, Rat.mul_add, Rat.mul_neg, Rat.mul_one]
      rwa [hR] at h2
  have hk1_u_hi_plain : u.toRat < pow10Q (k1 + 1) :=
    rat_lt_of_lt_of_le hk1_u_hi (by
      have h1 := Rat.mul_le_mul_of_nonneg_left (show 1 - mkRat 1 (10 ^ 9) ≤ 1 by decide +kernel)
        (Rat.le_of_lt (pow10Q_pos (k1 + 1)))
      rwa [Rat.mul_one] at h1)
  have h10_sub_le : ∀ z : Int, pow10Q (z - 1) ≤ pow10Q z * (1 / 4) := by
    intro z
    have h2 : pow10Q z = 10 * pow10Q (z - 1) := by have := pow10Q_succ (z - 1); rwa [show z - 1 + 1 = z by omega] at this
    rw [h2, Rat.mul_comm 10, Rat.mul_assoc]
    have h1 := Rat.mul_le_mul_of_nonneg_left (by decide +kernel : (1 : Rat) ≤ 10 * (1 / 4))
      (Rat.le_of_lt (pow10Q_pos (z - 1)))
    rwa [Rat.mul_one] at h1
  by_cases hfast : (0 ≤ k1 && k1 ≤ Ten_pmax) = true
  · have hstep_f : (if (0 ≤ k1 && k1 ≤ Ten_pmax) = true then
        (if F64.lt u (tens k1.toNat) = true then k1 - 1 else k1, false)
      else (k1, true)) = (if F64.lt u (tens k1.toNat) = true then k1 - 1 else k1, false) :=
      ite_eq_left hfast
    have hk1_r : 0 ≤ k1 ∧ k1 ≤ 22 := by
      unfold Ten_pmax at hfast; simp only [Bool.and_eq_true, decide_eq_true_eq] at hfast; exact hfast
    obtain ⟨htf, htr⟩ := h10_exact k1.toNat (by omega)
    rw [show (k1.toNat : Int) = k1 by omega] at htr
    by_cases hlt_t : F64.lt u (tens k1.toNat) = true
    · have hkk_eq : k_res = (k1 - 1, false) := by dsimp only [k_res]; rw [hstep_f, ite_eq_left hlt_t]
      rw [hkk_eq]; dsimp -zeta only
      have hult : u.toRat < pow10Q k1 := by
        rw [lt_of_finite hf htf, htr, decide_eq_true_eq] at hlt_t; exact hlt_t
      have hgap : u.toRat ≤ pow10Q k1 * (1 - pw (-53)) := by
        by_cases hz0 : k1 = 0
        · rw [hz0, pow10Q_zero] at hult ⊢; rw [Rat.one_mul]
          refine Classical.byContradiction fun hc => ?_
          have hgt : 1 - pw (-53) < u.toRat := rat_lt_of_not_le' hc
          have hu_lsb : -53 ≤ u.lsbExp := by
            have hp1 : pw (-1) < 1 - pw (-53) := by decide +kernel
            have h12 : pw (-1) < u.toRat := rat_lt_trans' hp1 hgt
            rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at h12
            have hm_lt : (u.mant : Rat) < pw 53 := by
              rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
              exact Rat.natCast_lt_natCast.2 (mant_lt _)
            have hpw_lt : pw (-1) < pw (53 + u.lsbExp) := by
              rw [pw_add]; exact rat_lt_of_lt_of_le h12 (Rat.le_of_lt (Rat.mul_lt_mul_of_pos_right hm_lt (pw_pos _)))
            refine Classical.byContradiction fun h => ?_
            exact Rat.not_lt.2 (pw_le (a := 53 + u.lsbExp) (b := -1) (by omega)) hpw_lt
          obtain ⟨M, hM⟩ := grid_multiple (M := u.mant) hu_lsb
          have h1eq : (1 : Rat) = ((2 ^ 53 : Nat) : Rat) * pw (-53) := by
            rw [← pw_natCast 53, ← pw_add, show ((53 : Nat) : Int) + -53 = 0 by decide, pw_zero]
          have hu_eq : u.toRat = (M : Rat) * pw (-53) := by
            rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hM]
          have hMlt : M < 2 ^ 53 := by
            rw [hu_eq, h1eq] at hult
            exact Rat.natCast_lt_natCast.1 (rat_lt_of_mul_lt_mul_right' hult (pw_pos _))
          have hMle : (M : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := by exact_mod_cast (by omega : M ≤ 2 ^ 53 - 1)
          have h2 : ((2 ^ 53 - 1 : Nat) : Rat) * pw (-53) = 1 - pw (-53) := by
            have hadd1 : ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 53 : Nat) : Rat) := by
              exact_mod_cast (by decide : 2 ^ 53 - 1 + 1 = 2 ^ 53)
            have hmul := congrArg (· * pw (-53)) hadd1
            rw [Rat.add_mul, Rat.one_mul, ← h1eq] at hmul
            rw [← hmul, rat_add_sub_cancel']
          exact hc (by
            rw [hu_eq, ← h2]
            exact Rat.mul_le_mul_of_nonneg_right hMle (Rat.le_of_lt (pw_pos (-53))))
        · have hgp := hgap_10 k1.toNat (by omega) (by omega) (by rwa [show (k1.toNat : Int) = k1 by omega])
          rwa [show (k1.toNat : Int) = k1 by omega] at hgp
      have hp10_div : pow10Q (k1 - 1) ≤ u.toRat :=
        Rat.le_trans (h10_sub_le k1) hk1_u_lo
      have h14_sub : pow10Q (k1 - 1) * (1 / 4) ≤ pow10Q (k1 - 1) := by
        have h := Rat.mul_le_mul_of_nonneg_left (by decide +kernel : (1 / 4 : Rat) ≤ 1)
          (Rat.le_of_lt (pow10Q_pos (k1 - 1)))
        rwa [Rat.mul_one] at h
      refine ⟨by omega, by omega, ?_, ?_, Rat.le_trans h14_sub hp10_div, ?_, fun h => by omega, ?_, ?_⟩
      · exact Rat.le_trans (pow10Q_le (by omega)) hp10_div
      · rwa [show k1 - 1 + 1 = k1 by omega]
      · intro _; exact ⟨by omega, by omega, hp10_div⟩
      · intro _; exact ⟨rfl, by omega, by omega, by rwa [show k1 - 1 + 1 = k1 by omega]⟩
      · intro hbe
        have h1 : (1 : Rat) ≤ u.toRat := by
          obtain ⟨hval, _, hblo, _⟩ := d2bSpec_proven u hf hs hz
          rw [hd2b] at hval hblo
          rw [← hval]
          have hbv : (1 : Rat) ≤ (b0.val : Rat) := by
            exact_mod_cast (Nat.le_trans Nat.one_le_two_pow hblo)
          have hpw : (1 : Rat) ≤ pw be := by rw [← pw_zero]; exact pw_le hbe
          have hmul := Rat.mul_le_mul_of_nonneg_right hbv (Rat.le_of_lt (pw_pos be))
          rw [Rat.one_mul] at hmul
          exact Rat.le_trans hpw hmul
        have hpos_k1 : 1 ≤ k1 := by
          refine Classical.byContradiction fun hc => ?_
          have hk0 : k1 = 0 := by omega
          rw [hk0, pow10Q_zero] at hult
          exact Rat.not_lt.2 h1 hult
        omega
    · have hf' : F64.lt u (tens k1.toNat) = false := Bool.eq_false_iff.2 hlt_t
      have hge : pow10Q k1 ≤ u.toRat := by
        rw [lt_of_finite hf htf, htr] at hf'
        exact Rat.not_lt.1 (of_decide_eq_false hf')
      have hkk_eq : k_res = (k1, false) := by dsimp only [k_res]; rw [hstep_f, ite_eq_right hlt_t]
      rw [hkk_eq]; dsimp -zeta only
      have h14 : pow10Q k1 * (1 / 4) ≤ pow10Q k1 := by
        have h := Rat.mul_le_mul_of_nonneg_left (by decide +kernel : (1 / 4 : Rat) ≤ 1)
          (Rat.le_of_lt (pow10Q_pos k1))
        rwa [Rat.mul_one] at h
      refine ⟨by omega, by omega, Rat.le_trans (pow10Q_le (by omega)) hge, hk1_u_hi_plain,
        Rat.le_trans h14 hge, fun _ => ⟨by omega, hk1_r.2, hge⟩,
        fun _ => hk1_u_hi, fun h => by omega, fun _ => hk1_r.1⟩
  · have hkk_eq : k_res = (k1, true) := by dsimp only [k_res]; exact ite_eq_right hfast
    rw [hkk_eq]; dsimp -zeta only
    refine ⟨hk1_lo, hk1_hi, Rat.le_trans (h10_sub_le k1) hk1_u_lo, hk1_u_hi_plain,
      hk1_u_lo, (fun hc => by cases hc),
      fun _ => hk1_u_hi, fun h => by omega, fun hbe => ?_⟩
    have h1 : (1 : Rat) ≤ u.toRat := by
      obtain ⟨hval, _, hblo, _⟩ := d2bSpec_proven u hf hs hz
      rw [hd2b] at hval hblo
      rw [← hval]
      have hbv : (1 : Rat) ≤ (b0.val : Rat) := by
        exact_mod_cast (Nat.le_trans Nat.one_le_two_pow hblo)
      have hpw : (1 : Rat) ≤ pw be := by rw [← pw_zero]; exact pw_le hbe
      have hmul := Rat.mul_le_mul_of_nonneg_right hbv (Rat.le_of_lt (pw_pos be))
      rw [Rat.one_mul] at hmul
      exact Rat.le_trans hpw hmul
    have hi1_nn : 0 ≤ d_res.2.1 := by
      refine Classical.byContradiction fun hc => ?_
      have hpw := pw_le (a := d_res.2.1 + 1) (b := 0) (by omega)
      rw [pw_zero] at hpw
      exact Rat.not_lt.2 (Rat.le_trans hpw h1) hu_hi
    have hds_nn : 0 ≤ ds.toRat := hds_nn_fn hi1_nn
    refine Classical.byContradiction fun hc => ?_
    have hk_le : (k1 : Rat) + 1 ≤ 0 := by
      have h := Rat.intCast_le_intCast.2 (show k1 + 1 ≤ 0 by omega)
      simpa [Rat.intCast_add, show ((1 : Int) : Rat) = 1 by decide +kernel,
        show ((0 : Int) : Rat) = 0 by decide +kernel] using h
    exact Rat.not_lt.2 (Rat.le_trans hk_le hds_nn) hk1_bounds.2

end PyLean.Binary64
