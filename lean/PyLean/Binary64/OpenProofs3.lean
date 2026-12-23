import PyLean.Binary64.Props4
import PyLean.Binary64.OpenProofs2
import PyLean.Binary64.OpenProofs

/-!
Wave P3a proof for `PyLean.Binary64`:
- `dtoaFixedKeepsIntegerPart_proven : DtoaFixedKeepsIntegerPart`
-/

namespace PyLean.Binary64

open F64

/-! ## Dyadic monotonicity bounds for `ofRat` -/

private theorem ofRat_ge_of_rep {q lo : Rat} (hrep : Rep binary64 lo)
    (h : lo ≤ q) (hq : (ofRat q).isFinite = true) :
    lo ≤ (ofRat q).toRat := by
  refine Classical.byContradiction fun hlt => ?_
  have h1 : (ofRat q).toRat < lo := by grind
  have hnear := ofRat_nearest_rep q hq hrep
  have ha1 : Rat.abs (q - lo) = q - lo := by rw [abs_of_nonneg (by grind)]
  have ha2 : Rat.abs (q - (ofRat q).toRat) = q - (ofRat q).toRat := by
    rw [abs_of_nonneg (by grind)]
  rw [ha1, ha2] at hnear
  grind

private theorem ofRat_le_of_rep {q hi : Rat} (hrep : Rep binary64 hi)
    (h : q ≤ hi) (hq : (ofRat q).isFinite = true) :
    (ofRat q).toRat ≤ hi := by
  refine Classical.byContradiction fun hgt => ?_
  have h1 : hi < (ofRat q).toRat := by grind
  have hnear := ofRat_nearest_rep q hq hrep
  have ha1 : Rat.abs (q - hi) = hi - q := by rw [abs_of_nonpos (by grind)]; grind
  have ha2 : Rat.abs (q - (ofRat q).toRat) = (ofRat q).toRat - q := by
    rw [abs_of_nonpos (by grind)]; grind
  rw [ha1, ha2] at hnear
  grind

private theorem ofRat_bounds_dyadic {q lo hi : Rat}
    (hrlo : Rep binary64 lo) (hlo_lim : Rat.abs lo < overflowLimit)
    (hrhi : Rep binary64 hi) (hhi_lim : Rat.abs hi < overflowLimit)
    (h1 : lo ≤ q) (h2 : q ≤ hi) :
    (ofRat q).isFinite = true ∧ lo ≤ (ofRat q).toRat ∧ (ofRat q).toRat ≤ hi := by
  have hq_lim : Rat.abs q < overflowLimit := by
    rw [abs_eq_ite]
    split
    · rw [abs_of_nonpos (by grind)] at hlo_lim; grind
    · rw [abs_of_nonneg (by grind)] at hhi_lim; grind
  have hfin : (ofRat q).isFinite = true := (ofRat_isFinite q).2 hq_lim
  exact ⟨hfin, ofRat_ge_of_rep hrlo h1 hfin, ofRat_le_of_rep hrhi h2 hfin⟩

private theorem rep_dyadic_pos (m : Nat) (e : Int) (hm : m < 2 ^ 53) (he : -1074 ≤ e) :
    Rep binary64 ((m : Rat) * pw e) :=
  ⟨m, e, hm, by simpa [Fmt.etiny, binary64] using he, Or.inl rfl⟩

private theorem rep_dyadic_neg (m : Nat) (e : Int) (hm : m < 2 ^ 53) (he : -1074 ≤ e) :
    Rep binary64 (-((m : Rat) * pw e)) :=
  ⟨m, e, hm, by simpa [Fmt.etiny, binary64] using he, Or.inr rfl⟩

private theorem pw_le_overflow (e : Int) (he : e ≤ 970) : pw e < overflowLimit := by
  have a : pw e ≤ pw 970 := pw_le he
  have b : pw 970 < overflowLimit := by
    unfold overflowLimit
    have h1 : (1 : Rat) < ((2 ^ 54 - 1 : Nat) : Rat) := by
      have : ((1 : Nat) : Rat) < ((2 ^ 54 - 1 : Nat) : Rat) := Rat.natCast_lt_natCast.2 (by decide)
      simpa using this
    have := Rat.mul_lt_mul_of_pos_right h1 (pw_pos 970)
    rwa [Rat.one_mul] at this
  grind

private theorem abs_dyadic_lt_limit (m : Nat) (e : Int) (hm : m < 2 ^ 53)
    (he : e ≤ 900) : Rat.abs ((m : Rat) * pw e) < overflowLimit := by
  have hm0 : (0 : Rat) ≤ (m : Rat) := Rat.natCast_nonneg
  rw [abs_of_nonneg (Rat.mul_nonneg hm0 (Rat.le_of_lt (pw_pos e)))]
  have hmp : (m : Rat) ≤ pw 53 := by
    change (m : Rat) ≤ pw ((53 : Nat) : Int)
    rw [pw_natCast 53]; exact Rat.natCast_le_natCast.2 (by omega)
  have h1 : (m : Rat) * pw e ≤ pw (53 + e) := by
    rw [pw_add 53 e]
    exact Rat.mul_le_mul_of_nonneg_right hmp (Rat.le_of_lt (pw_pos e))
  have h2 := pw_le_overflow (53 + e) (by omega)
  grind

private theorem abs_neg_dyadic_lt_limit (m : Nat) (e : Int) (hm : m < 2 ^ 53)
    (he : e ≤ 900) : Rat.abs (-((m : Rat) * pw e)) < overflowLimit := by
  rw [abs_neg]; exact abs_dyadic_lt_limit m e hm he

/-! ## Bounds on `F64.add`, `F64.sub`, `F64.mul` -/

private theorem add_bounds_dyadic {x y : F64} {lo hi : Rat}
    (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hrlo : Rep binary64 lo) (hlo_lim : Rat.abs lo < overflowLimit)
    (hrhi : Rep binary64 hi) (hhi_lim : Rat.abs hi < overflowLimit)
    (h1 : lo ≤ x.toRat + y.toRat) (h2 : x.toRat + y.toRat ≤ hi) :
    (F64.add x y).isFinite = true ∧ lo ≤ (F64.add x y).toRat ∧ (F64.add x y).toRat ≤ hi := by
  rw [add_of_finite hx hy]
  split
  · rename_i hz
    exact ⟨zero_isFinite _, by rw [zero_toRat]; grind, by rw [zero_toRat]; grind⟩
  · exact ofRat_bounds_dyadic hrlo hlo_lim hrhi hhi_lim h1 h2

private theorem sub_bounds_dyadic {x y : F64} {lo hi : Rat}
    (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hrlo : Rep binary64 lo) (hlo_lim : Rat.abs lo < overflowLimit)
    (hrhi : Rep binary64 hi) (hhi_lim : Rat.abs hi < overflowLimit)
    (h1 : lo ≤ x.toRat - y.toRat) (h2 : x.toRat - y.toRat ≤ hi) :
    (F64.sub x y).isFinite = true ∧ lo ≤ (F64.sub x y).toRat ∧ (F64.sub x y).toRat ≤ hi := by
  unfold F64.sub
  have hy' : y.neg.isFinite = true := by rw [neg_isFinite]; exact hy
  apply add_bounds_dyadic hx hy' hrlo hlo_lim hrhi hhi_lim
  · rw [toRat_neg]; grind
  · rw [toRat_neg]; grind

private theorem mul_bounds_dyadic {x y : F64} {lo hi : Rat}
    (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hrlo : Rep binary64 lo) (hlo_lim : Rat.abs lo < overflowLimit)
    (hrhi : Rep binary64 hi) (hhi_lim : Rat.abs hi < overflowLimit)
    (h1 : lo ≤ x.toRat * y.toRat) (h2 : x.toRat * y.toRat ≤ hi) :
    (F64.mul x y).isFinite = true ∧ lo ≤ (F64.mul x y).toRat ∧ (F64.mul x y).toRat ≤ hi := by
  rw [mul_of_finite hx hy]
  split
  · rename_i hz
    exact ⟨zero_isFinite _, by rw [zero_toRat]; grind, by rw [zero_toRat]; grind⟩
  · exact ofRat_bounds_dyadic hrlo hlo_lim hrhi hhi_lim h1 h2

/-! ## `k`-monotonicity of `_Py_dg_dtoa` digit loops -/

private theorem bumpUp_ge (s : List Nat) (k : Int) : k ≤ (bumpUp s k).2 := by
  induction s with
  | nil => simp [bumpUp]; omega
  | cons d ds ih =>
    unfold bumpUp
    split
    · cases ds with
      | nil => simp; omega
      | cons d' ds' => exact ih
    · simp

private theorem quickDigits_ge (eps : F64) (fuel : Nat) (ilim0 : Int) (i : Nat) (u : F64)
    (s : List Nat) (k : Int) (r : List Nat × Int) (h : quickDigits eps fuel ilim0 i u s k = some r) :
    k ≤ r.2 := by
  induction fuel generalizing ilim0 i u s with
  | zero => simp [quickDigits] at h
  | succ fuel ih =>
    unfold quickDigits at h
    dsimp only at h
    by_cases heq : ((i : Int) == (if (F64.sub u (F64.ofInt u.truncInt)).isZero then (i : Int) else ilim0)) = true
    · rw [ite_eq_left heq] at h
      by_cases hgt : F64.gt (F64.sub u (F64.ofInt u.truncInt)) (F64.add dHalf eps) = true
      · rw [ite_eq_left hgt] at h; cases h; exact bumpUp_ge _ _
      · rw [ite_eq_right hgt] at h
        by_cases hlt : F64.lt (F64.sub u (F64.ofInt u.truncInt)) (F64.sub dHalf eps) = true
        · rw [ite_eq_left hlt] at h; cases h; omega
        · rw [ite_eq_right hlt] at h; cases h
    · rw [ite_eq_right heq] at h
      exact ih _ _ _ _ h

private theorem smallIntDigits_ge (ds : F64) (ilim : Int) (fuel i : Nat) (u : F64)
    (s : List Nat) (k : Int) : k ≤ (smallIntDigits ds ilim fuel i u s k).2 := by
  induction fuel generalizing i u s with
  | zero => simp [smallIntDigits]
  | succ fuel ih =>
    simp only [smallIntDigits]
    split
    · omega
    · split
      · split
        · exact bumpUp_ge _ _
        · omega
      · exact ih _ _ _

private theorem fixedDigits_ge (S : Bigint) (ilim : Int) (fuel i : Nat) (b : Bigint)
    (s : List Nat) (k : Int) (r : List Nat × Int) (h : fixedDigits S ilim fuel i b s k = some r) :
    k ≤ r.2 := by
  induction fuel generalizing i b s with
  | zero => simp [fixedDigits] at h
  | succ fuel ih =>
    unfold fixedDigits at h
    dsimp only at h
    split at h
    · injection h with h; subst h; omega
    · split at h
      · split at h
        · injection h with h; subst h; exact bumpUp_ge _ _
        · injection h with h; subst h; omega
      · exact ih _ _ _ h

/-! ## `dtoa-fixed-keeps-integer-part` -/

private theorem bexp_ge_1023_of_ge_one {u : F64} (hf : u.isFinite = true) (hs : u.sign = false)
    (h1 : 1 ≤ u.toRat) : 1023 ≤ u.bexp := by
  refine Classical.byContradiction fun hlt => ?_
  have hbe : u.bexp ≤ 1022 := by omega
  have hle : u.lsbExp ≤ -53 := by unfold F64.lsbExp; omega
  have hm : (u.mant : Rat) < pw ((53 : Nat) : Int) := by
    have hmlt : u.mant < 2 ^ 53 := by
      unfold F64.mant; have := frac_lt u; split <;> omega
    rw [pw_natCast 53]; exact Rat.natCast_lt_natCast.2 hmlt
  rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at h1
  have hb1 : (u.mant : Rat) * pw u.lsbExp ≤ (u.mant : Rat) * pw (-53) :=
    Rat.mul_le_mul_of_nonneg_left (pw_le hle) Rat.natCast_nonneg
  have hb2 : (u.mant : Rat) * pw (-53) < 1 := by
    calc (u.mant : Rat) * pw (-53)
        < pw ((53 : Nat) : Int) * pw (-53) := Rat.mul_lt_mul_of_pos_right hm (pw_pos (-53))
      _ = pw (((53 : Nat) : Int) + (-53)) := (pw_add 53 (-53)).symm
      _ = pw 0 := by congr 1
      _ = 1 := pw_zero
  have hbd : (u.mant : Rat) * pw u.lsbExp < 1 := by grind
  grind

private theorem or_mul_two_pow (b : Nat) : ∀ (k a : Nat), a < 2 ^ k →
    a ||| (b * 2 ^ k) = b * 2 ^ k + a := by
  intro k a ha
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_or]
  have hmul : b * 2 ^ k = b <<< k := (Nat.shiftLeft_eq b k).symm
  rw [hmul, Nat.testBit_shiftLeft, ← hmul]
  by_cases hi : i < k
  · have hge : ¬ k ≤ i := by omega
    simp only [decide_eq_false hge, Bool.false_and, Bool.or_false]
    have hsum : b * 2 ^ k + a = a + 2 ^ k * b := by rw [Nat.add_comm, Nat.mul_comm]
    rw [hsum, Nat.testBit_eq_decide_div_mod_eq, Nat.testBit_eq_decide_div_mod_eq]
    have hd : 2 ^ i ∣ 2 ^ k := Nat.pow_dvd_pow 2 (by omega)
    obtain ⟨q, hq⟩ := hd
    have hdiv : (a + 2 ^ k * b) / 2 ^ i = a / 2 ^ i + q * b := by
      rw [hq, Nat.mul_assoc, Nat.add_mul_div_left _ _ (Nat.two_pow_pos i)]
    have hqeven : 2 ∣ q := by
      have : 2 ^ (i + 1) ∣ 2 ^ k := Nat.pow_dvd_pow 2 (by omega)
      obtain ⟨r, hr⟩ := this
      refine ⟨r, ?_⟩
      have h2 : 2 ^ i * q = 2 ^ i * (2 * r) := by
        rw [← hq, hr, Nat.pow_succ, Nat.mul_assoc]
      exact Nat.eq_of_mul_eq_mul_left (Nat.two_pow_pos i) h2
    obtain ⟨r, hr⟩ := hqeven
    rw [hdiv, hr, Nat.mul_assoc, Nat.add_mul_mod_self_left]
  · have hle : k ≤ i := by omega
    have hlt_a : a < 2 ^ i := Nat.lt_of_lt_of_le ha (Nat.pow_le_pow_right (by decide) hle)
    rw [Nat.testBit_lt_two_pow hlt_a]
    simp only [Bool.false_or, decide_eq_true hle, Bool.true_and]
    rw [Nat.testBit_eq_decide_div_mod_eq, Nat.testBit_eq_decide_div_mod_eq]
    have hp : 2 ^ i = 2 ^ k * 2 ^ (i - k) := by rw [← Nat.pow_add]; congr 1; omega
    have hdiv : (b * 2 ^ k + a) / 2 ^ i = b / 2 ^ (i - k) := by
      rw [hp, ← Nat.div_div_eq_div_mul, Nat.mul_comm b (2 ^ k),
        Nat.mul_add_div (Nat.two_pow_pos k), Nat.div_eq_of_lt ha, Nat.add_zero]
    rw [hdiv]

private theorem d2_bounds {u : F64} :
    let d2 := mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u)
    d2.isFinite = true ∧ d2.sign = false ∧ 1 ≤ d2.toRat ∧ d2.toRat < 2 := by
  intro d2
  obtain ⟨_, hw1, hfh⟩ := word_parts u
  have hf_eq : (word0 u &&& Frac_mask) = u.frac / 2 ^ 32 := frac_word u
  have hbits : d2.bits = 1023 * 2 ^ 52 + u.frac := by
    change (F64.ofBits (((word0 u &&& Frac_mask) ||| Exp_1) * 2 ^ 32 + word1 u)).bits = _
    rw [bits_ofBits, hf_eq, hw1]
    have hE1 : Exp_1 = 1023 * 2 ^ 20 := by decide
    rw [hE1, or_mul_two_pow 1023 20 (u.frac / 2 ^ 32) hfh]
    have hufr := frac_lt u
    omega
  have hufr := frac_lt u
  have hd2_s : d2.sign = false := by
    unfold F64.sign; rw [hbits]
    have hlt : ¬ 2 ^ 63 ≤ 1023 * 2 ^ 52 + u.frac := by omega
    simp [hlt]
  have hd2_be : d2.bexp = 1023 := by
    unfold F64.bexp; rw [hbits]
    rw [Nat.mul_comm 1023 (2 ^ 52), Nat.mul_add_div (Nat.two_pow_pos 52),
      Nat.div_eq_of_lt hufr, Nat.add_zero]
  have hd2_fr : d2.frac = u.frac := by
    unfold F64.frac; rw [hbits]
    rw [Nat.mul_comm 1023 (2 ^ 52), Nat.mul_add_mod, Nat.mod_eq_of_lt hufr]
    rfl
  have hd2_fin : d2.isFinite = true := by unfold F64.isFinite; rw [hd2_be]; decide
  have hd2_m : d2.mant = 2 ^ 52 + u.frac := by unfold F64.mant; rw [hd2_be, hd2_fr]; simp
  have hd2_e : d2.lsbExp = -52 := by unfold F64.lsbExp; rw [hd2_be]; decide
  refine ⟨hd2_fin, hd2_s, ?_, ?_⟩
  · rw [toRat_of_finite hd2_fin, hd2_s, ite_eq_right (by decide), hd2_m, hd2_e]
    have hlo : pw ((52 : Nat) : Int) ≤ ((2 ^ 52 + u.frac : Nat) : Rat) := by
      rw [pw_natCast 52]; exact Rat.natCast_le_natCast.2 (by omega)
    calc (1 : Rat) = pw 0 := pw_zero.symm
      _ = pw ((52 : Nat) : Int) * pw (-52) := by rw [← pw_add]; congr 1
      _ ≤ ((2 ^ 52 + u.frac : Nat) : Rat) * pw (-52) :=
          Rat.mul_le_mul_of_nonneg_right hlo (Rat.le_of_lt (pw_pos (-52)))
  · rw [toRat_of_finite hd2_fin, hd2_s, ite_eq_right (by decide), hd2_m, hd2_e]
    have hhi : ((2 ^ 52 + u.frac : Nat) : Rat) < pw ((53 : Nat) : Int) := by
      rw [pw_natCast 53]; exact Rat.natCast_lt_natCast.2 (by omega)
    calc ((2 ^ 52 + u.frac : Nat) : Rat) * pw (-52)
        < pw ((53 : Nat) : Int) * pw (-52) := Rat.mul_lt_mul_of_pos_right hhi (pw_pos (-52))
      _ = pw (((53 : Nat) : Int) + (-52)) := (pw_add 53 (-52)).symm
      _ = pw 1 := by congr 1
      _ = 2 := pw_one

private theorem ds_bounds (d2 : F64) (i1 : Nat)
    (hd2f : d2.isFinite = true) (hd2lo : 1 ≤ d2.toRat) (hd2hi : d2.toRat < 2)
    (hi1 : i1 ≤ 1023) :
    let ds := F64.add
      (F64.add (F64.mul (F64.sub d2 (F64.ofBits 0x3ff8000000000000))
          (F64.ofRat (mkRat 289529654602168 (10 ^ 15))))
        (F64.ofRat (mkRat 1760912590558 (10 ^ 13))))
      (F64.mul (F64.ofInt i1) (F64.ofRat (mkRat 301029995663981 (10 ^ 15))))
    ds.isFinite = true ∧ (1 / 64 : Rat) ≤ ds.toRat ∧ ds.toRat < 330 := by
  intro ds
  have hc15f : (F64.ofBits 0x3ff8000000000000).isFinite = true := by decide +kernel
  have hc15r : (F64.ofBits 0x3ff8000000000000).toRat = 3 / 2 := by decide +kernel
  have e_m1 : (1 : Rat) * pw (-1) = 1 / 2 := by decide +kernel
  have e_m2 : (1 : Rat) * pw (-2) = 1 / 4 := by decide +kernel
  have e_5m4 : (5 : Rat) * pw (-4) = 5 / 16 := by decide +kernel
  have e_5m5 : (5 : Rat) * pw (-5) = 5 / 32 := by decide +kernel
  have e_11m6 : (11 : Rat) * pw (-6) = 11 / 64 := by decide +kernel
  have e_3m4 : (3 : Rat) * pw (-4) = 3 / 16 := by decide +kernel
  have e_1m6 : (1 : Rat) * pw (-6) = 1 / 64 := by decide +kernel
  have e_11m5 : (11 : Rat) * pw (-5) = 11 / 32 := by decide +kernel
  have e_0 : (0 : Rat) * pw 0 = 0 := by decide +kernel
  have e_320 : (320 : Rat) * pw 0 = 320 := by decide +kernel
  have e_329 : (329 : Rat) * pw 0 = 329 := by decide +kernel
  have hsub := sub_bounds_dyadic hd2f hc15f
    (lo := -(1 * pw (-1))) (hi := 1 * pw (-1))
    (by simpa using rep_dyadic_neg 1 (-1) (by decide) (by decide))
    (by simpa using abs_neg_dyadic_lt_limit 1 (-1) (by decide) (by decide))
    (by simpa using rep_dyadic_pos 1 (-1) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 1 (-1) (by decide) (by decide))
    (by rw [hc15r, e_m1]; grind)
    (by rw [hc15r, e_m1]; grind)
  rw [e_m1] at hsub
  have hclog := ofRat_bounds_dyadic (q := mkRat 289529654602168 (10 ^ 15))
    (lo := 1 * pw (-2)) (hi := 5 * pw (-4))
    (by simpa using rep_dyadic_pos 1 (-2) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 1 (-2) (by decide) (by decide))
    (by simpa using rep_dyadic_pos 5 (-4) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 5 (-4) (by decide) (by decide))
    (by decide +kernel) (by decide +kernel)
  rw [e_m2, e_5m4] at hclog
  have hmul1_lo : -(5 / 32 : Rat) ≤
      (F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat *
      (F64.ofRat (mkRat 289529654602168 (10 ^ 15))).toRat := by
    have hcl_nn : (0 : Rat) ≤ (F64.ofRat (mkRat 289529654602168 (10 ^ 15))).toRat := by grind
    calc -(5 / 32 : Rat) = -(1 / 2) * (5 / 16) := by decide +kernel
      _ ≤ -(1 / 2) * (F64.ofRat (mkRat 289529654602168 (10 ^ 15))).toRat := by
          have := Rat.mul_le_mul_of_nonneg_left hclog.2.2 (show (0 : Rat) ≤ 1 / 2 by decide +kernel)
          grind
      _ ≤ _ := Rat.mul_le_mul_of_nonneg_right hsub.2.1 hcl_nn
  have hmul1_hi :
      (F64.sub d2 (F64.ofBits 0x3ff8000000000000)).toRat *
      (F64.ofRat (mkRat 289529654602168 (10 ^ 15))).toRat ≤ (5 / 32 : Rat) := by
    have hcl_nn : (0 : Rat) ≤ (F64.ofRat (mkRat 289529654602168 (10 ^ 15))).toRat := by grind
    calc _ ≤ (1 / 2) * (F64.ofRat (mkRat 289529654602168 (10 ^ 15))).toRat :=
          Rat.mul_le_mul_of_nonneg_right hsub.2.2 hcl_nn
      _ ≤ (1 / 2) * (5 / 16) :=
          Rat.mul_le_mul_of_nonneg_left hclog.2.2 (by decide +kernel)
      _ = 5 / 32 := by decide +kernel
  have hmul1 := mul_bounds_dyadic hsub.1 hclog.1
    (lo := -(5 * pw (-5))) (hi := 5 * pw (-5))
    (by simpa using rep_dyadic_neg 5 (-5) (by decide) (by decide))
    (by simpa using abs_neg_dyadic_lt_limit 5 (-5) (by decide) (by decide))
    (by simpa using rep_dyadic_pos 5 (-5) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 5 (-5) (by decide) (by decide))
    (by rw [e_5m5]; exact hmul1_lo)
    (by rw [e_5m5]; exact hmul1_hi)
  rw [e_5m5] at hmul1
  have hc0 := ofRat_bounds_dyadic (q := mkRat 1760912590558 (10 ^ 13))
    (lo := 11 * pw (-6)) (hi := 3 * pw (-4))
    (by simpa using rep_dyadic_pos 11 (-6) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 11 (-6) (by decide) (by decide))
    (by simpa using rep_dyadic_pos 3 (-4) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 3 (-4) (by decide) (by decide))
    (by decide +kernel) (by decide +kernel)
  rw [e_11m6, e_3m4] at hc0
  have hadd1 := add_bounds_dyadic hmul1.1 hc0.1
    (lo := 1 * pw (-6)) (hi := 11 * pw (-5))
    (by simpa using rep_dyadic_pos 1 (-6) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 1 (-6) (by decide) (by decide))
    (by simpa using rep_dyadic_pos 11 (-5) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 11 (-5) (by decide) (by decide))
    (by rw [e_1m6]; grind)
    (by rw [e_11m5]; grind)
  rw [e_1m6, e_11m5] at hadd1
  obtain ⟨hi1f, hi1r⟩ := ofInt_small (n := (i1 : Int)) (by omega)
  have hclog2 := ofRat_bounds_dyadic (q := mkRat 301029995663981 (10 ^ 15))
    (lo := 0 * pw 0) (hi := 5 * pw (-4))
    (by simpa using rep_dyadic_pos 0 0 (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 0 0 (by decide) (by decide))
    (by simpa using rep_dyadic_pos 5 (-4) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 5 (-4) (by decide) (by decide))
    (by decide +kernel) (by decide +kernel)
  rw [e_0, e_5m4] at hclog2
  have hmul2 := mul_bounds_dyadic hi1f hclog2.1
    (lo := 0 * pw 0) (hi := 320 * pw 0)
    (by simpa using rep_dyadic_pos 0 0 (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 0 0 (by decide) (by decide))
    (by simpa using rep_dyadic_pos 320 0 (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 320 0 (by decide) (by decide))
    (by rw [hi1r, e_0]; exact Rat.mul_nonneg Rat.natCast_nonneg hclog2.2.1)
    (by
      rw [hi1r, e_320]
      have hi1q : (i1 : Rat) ≤ 1023 := Rat.natCast_le_natCast.2 hi1
      calc (i1 : Rat) * _ ≤ (i1 : Rat) * (5 / 16) :=
            Rat.mul_le_mul_of_nonneg_left hclog2.2.2 Rat.natCast_nonneg
        _ ≤ 1023 * (5 / 16) := Rat.mul_le_mul_of_nonneg_right hi1q (by decide +kernel)
        _ ≤ 320 := by decide +kernel)
  rw [e_0, e_320] at hmul2
  have hds := add_bounds_dyadic hadd1.1 hmul2.1
    (lo := 1 * pw (-6)) (hi := 329 * pw 0)
    (by simpa using rep_dyadic_pos 1 (-6) (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 1 (-6) (by decide) (by decide))
    (by simpa using rep_dyadic_pos 329 0 (by decide) (by decide))
    (by simpa using abs_dyadic_lt_limit 329 0 (by decide) (by decide))
    (by rw [e_1m6]; grind)
    (by rw [e_329]; grind)
  rw [e_1m6, e_329] at hds
  exact ⟨hds.1, hds.2.1, by grind⟩

private theorem dtoaQuick_ge (u : F64) (k ilim ilim1 ndigits : Int) (kc : Bool)
    (hklo : 0 ≤ k) (hkc : kc = true → 1 ≤ k) (hilim : 0 < ilim) (hilim1 : kc = true → 0 < ilim1)
    (r : List Nat × Int) (hq : dtoaQuick u k ilim ilim1 ndigits kc = some r) : 0 ≤ r.2 := by
  unfold dtoaQuick at hq
  dsimp only at hq
  by_cases hc : (kc && F64.lt (quickScale u k).1 d1 && decide (0 < ilim)) = true
  · have hkc' : kc = true := ((Bool.and_eq_true _ _).mp ((Bool.and_eq_true _ _).mp hc).1).1
    have hk1 : 1 ≤ k := hkc hkc'
    have hi1 : 0 < ilim1 := hilim1 hkc'
    simp only [hc, ite_true, show ¬ ilim1 ≤ 0 by omega, ite_false,
      show (ilim1 == 0) = false by simp only [beq_eq_false_iff_ne, ne_eq]; omega] at hq
    exact Int.le_trans (by omega) (quickDigits_ge _ _ _ 1 _ [] _ r hq)
  · simp only [hc, Bool.false_eq_true, ite_false] at hq
    split at hq
    · rename_i hiz
      have : ilim = 0 := by simpa using hiz
      omega
    · exact Int.le_trans hklo (quickDigits_ge _ _ _ 1 _ [] _ r hq)

private theorem dtoaBig_mode3_aux (b2 S1 mhi1 : Bigint) (kc : Bool)
    (k ilim ilim1 ndigits : Int)
    (hklo : 0 ≤ k) (hkc : kc = true → 1 ≤ k) (hilim : 0 < ilim) (hilim1 : kc = true → 0 < ilim1)
    (r : List Nat × Int)
    (hr : (let p : Bigint × Bigint × Int × Int :=
             if kc && decide (cmp b2 S1 < 0) then (multadd b2 10 0, mhi1, k - 1, ilim1)
             else (b2, mhi1, k, ilim)
           match (if decide (p.2.2.2 ≤ 0) = true then
                    if p.2.2.2 < 0 then some (some ([], -1 - ndigits))
                    else if cmp p.1 (multadd S1 5 0) ≤ 0 then some (some ([], -1 - ndigits))
                    else some (some ([49], p.2.2.1 + 1))
                  else none) with
           | some r' => r'
           | none => fixedDigits S1 p.2.2.2 1300 1 p.1 [] p.2.2.1) = some r) : 0 ≤ r.2 := by
  by_cases hc : (kc && decide (cmp b2 S1 < 0)) = true
  · have hkc' := ((Bool.and_eq_true _ _).mp hc).1
    have h1 := hkc hkc'
    have h2 := hilim1 hkc'
    simp only [hc, ite_true] at hr
    rw [ite_eq_right (by simp only [decide_eq_true_eq]; omega)] at hr
    exact Int.le_trans (by omega) (fixedDigits_ge _ _ 1300 1 _ [] _ r hr)
  · simp only [hc, Bool.false_eq_true, ite_false] at hr
    rw [ite_eq_right (by simp only [decide_eq_true_eq]; omega)] at hr
    exact Int.le_trans hklo (fixedDigits_ge _ _ 1300 1 _ [] _ r hr)

private theorem dtoaBig_mode3_ge (u : F64) (b0 : Bigint) (be : Int) (bbits : Nat)
    (denorm kc : Bool) (b20 s20 : Int) (b5 s5 : Nat) (k ilim ilim1 ndigits : Int)
    (hklo : 0 ≤ k) (hkc : kc = true → 1 ≤ k) (hilim : 0 < ilim) (hilim1 : kc = true → 0 < ilim1)
    (r : List Nat × Int)
    (hr : dtoaBig u 3 b0 be bbits denorm kc b20 s20 b5 s5 k ilim ilim1 ndigits = some r) :
    0 ≤ r.2 := by
  unfold dtoaBig at hr
  simp only [show (3 == 0) = false by decide, show (3 == 3) = true by decide,
    Bool.false_eq_true, ite_false, Bool.and_true] at hr
  exact dtoaBig_mode3_aux _ _ _ kc k ilim ilim1 ndigits hklo hkc hilim hilim1 r hr

private theorem option_all_decpt_of_ge {r : Option DtoaOut}
    (h : ∀ o, r = some o → 1 ≤ o.decpt) : (r.map (·.decpt)).all (1 ≤ ·) = true := by
  cases r with
  | none => rfl
  | some o => simp; exact h o rfl

private theorem dtoa_mode3_body_ge (u : F64) (sign : Bool) (b : Bigint) (be : Int) (bbits : Nat)
    (denorm kc : Bool) (b2 s2 : Int) (b5 s5 : Nat) (k ndigits : Int)
    (hklo : 0 ≤ k) (hkc : kc = true → 1 ≤ k) (hilim : 0 < clampNdigits ndigits + k + 1)
    (hilim1 : kc = true → 0 < clampNdigits ndigits + k) :
    let ilim := clampNdigits ndigits + k + 1
    let ilim1 := clampNdigits ndigits + k
    let nd := clampNdigits ndigits
    let finish (r : List Nat × Int) : Option DtoaOut := some { digits := r.1.reverse, decpt := r.2 + 1, sign }
    let bigPath (u' : F64) : Option DtoaOut :=
      if 0 ≤ be && k ≤ Int_max then
        let ds' := tens k.toNat
        if nd < 0 && ilim ≤ 0 then
          if ilim < 0 || F64.le u' (F64.mul (F64.ofInt 5) ds') then finish ([], -1 - nd)
          else finish ([49], k + 1)
        else finish (smallIntDigits ds' ilim 40 1 u' [] k)
      else match dtoaBig u' 3 b be bbits denorm kc b2 s2 b5 s5 k ilim ilim1 nd with
        | none => none
        | some r => finish r
    ((if 0 ≤ ilim && ilim ≤ Quick_max then
        match dtoaQuick u k ilim ilim1 nd kc with
        | some r => finish r
        | none => bigPath u
      else bigPath u).map (·.decpt)).all (1 ≤ ·) = true := by
  intro ilim ilim1 nd finish bigPath
  have hbp : ∀ o, bigPath u = some o → 1 ≤ o.decpt := by
    intro o ho
    dsimp only [bigPath] at ho
    split at ho
    · have hnd_false : (decide (nd < 0) && decide (ilim ≤ 0)) = false := by
        simp only [show ¬ ilim ≤ 0 by omega, decide_false, Bool.and_false]
      simp only [hnd_false, Bool.false_eq_true, ite_false] at ho
      injection ho with ho; subst ho
      have := smallIntDigits_ge (tens k.toNat) ilim 40 1 u [] k
      dsimp only; omega
    · split at ho
      · cases ho
      · rename_i r hr
        injection ho with ho; subst ho
        have := dtoaBig_mode3_ge u b be bbits denorm kc b2 s2 b5 s5 k ilim ilim1 nd
          hklo hkc hilim hilim1 r hr
        dsimp only; omega
  apply option_all_decpt_of_ge
  intro o ho
  split at ho
  · cases hq : dtoaQuick u k ilim ilim1 nd kc with
    | none => rw [hq] at ho; exact hbp o ho
    | some r =>
      rw [hq] at ho; injection ho with ho; subst ho
      have := dtoaQuick_ge u k ilim ilim1 nd kc hklo hkc hilim hilim1 r hq
      dsimp only; omega
  · exact hbp o ho

private theorem if_bool_false {α : Type} {b : Bool} {t e : α} (h : b = false) :
    (if b = true then t else e) = e := by subst h; rfl

private theorem if_bool_true {α : Type} {b : Bool} {t e : α} (h : b = true) :
    (if b = true then t else e) = t := by subst h; rfl

private def dtoaMode3Tail (u : F64) (sign : Bool) (b : Bigint) (be : Int) (bbits : Nat)
    (i1 : Int) (denorm : Bool) (ndigits : Int) (ds : F64) : Option DtoaOut :=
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
  let (ilim, ilim1, nd) : Int × Int × Int :=
    if (3 == 2) = true then
      let n := if ndigits ≤ 0 then 1 else ndigits
      (n, n, n)
    else if (3 == 3) = true then mode3Limits ndigits k
    else (-1, -1, 0)
  let finish (r : List Nat × Int) : Option DtoaOut :=
    some { digits := r.1.reverse, decpt := r.2 + 1, sign }
  let bigPath (u' : F64) : Option DtoaOut :=
    if 0 ≤ be && k ≤ Int_max then
      let ds' := tens k.toNat
      if nd < 0 && ilim ≤ 0 then
        if ilim < 0 || F64.le u' (F64.mul (F64.ofInt 5) ds') then finish ([], -1 - nd)
        else finish ([49], k + 1)
      else finish (smallIntDigits ds' ilim 40 1 u' [] k)
    else
      match dtoaBig u' 3 b be bbits denorm k_check b2 s2 b5 s5 k ilim ilim1 nd with
      | none => none
      | some r => finish r
  if 0 ≤ ilim && ilim ≤ Quick_max then
    match dtoaQuick u k ilim ilim1 nd k_check with
    | some r => finish r
    | none => bigPath u
  else bigPath u

private def dtoaNormalStep (u : F64) (sign : Bool) (ndigits : Int)
    (b : Bigint) (be : Int) (bbits : Nat) (p : F64 × Int × Bool) : Option DtoaOut :=
  let (d2', i1, denorm) := p
  let ds := F64.add
    (F64.add (F64.mul (F64.sub d2' (F64.ofBits 0x3ff8000000000000))
        (F64.ofRat (mkRat 289529654602168 (10 ^ 15))))
      (F64.ofRat (mkRat 1760912590558 (10 ^ 13))))
    (F64.mul (F64.ofInt i1) (F64.ofRat (mkRat 301029995663981 (10 ^ 15))))
  dtoaMode3Tail u sign b be bbits i1 denorm ndigits ds

private theorem dtoa_normal_eq (x : F64) (ndigits : Int)
    (hni : ((word0 x.abs &&& Exp_mask) == Exp_mask) = false)
    (huz : x.abs.isZero = false)
    (hi0 : (((word0 x.abs / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)) != 0) = true) :
    let u := x.abs
    let (b, be, bbits) := d2b u
    let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
    let d2 := mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u)
    _Py_dg_dtoa x 3 ndigits =
      dtoaNormalStep u x.sign ndigits b be bbits (d2, (i0 : Int) - Bias, false) := by
  intro u
  have hstep : ∀ (t : Bigint × Int × Nat),
      (let (b, be, bbits) := t
       let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
       let p : F64 × Int × Bool :=
         if i0 != 0 then
           (mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u), (i0 : Int) - Bias, false)
         else
           let i : Int := bbits + be + ((Bias : Int) + (P - 1) - 1)
           let x' : Nat :=
             if 32 < i then shl32 (word0 u) (64 - i).toNat ||| (word1 u / 2 ^ (i - 32).toNat)
             else shl32 (word1 u) (32 - i).toNat
           let d := F64.ofInt x'
           (setWord0 d (word0 d + 2 ^ 32 - 31 * Exp_msk1),
            i - ((Bias : Int) + (P - 1) - 1 + 1), true)
       dtoaNormalStep u x.sign ndigits b be bbits p) =
      (let (b, be, bbits) := t
       let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
       let d2 := mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u)
       dtoaNormalStep u x.sign ndigits b be bbits (d2, (i0 : Int) - Bias, false)) := by
    rintro ⟨b, be, bbits⟩
    dsimp only
    rw [if_bool_true hi0]
  unfold _Py_dg_dtoa
  rw [sign_word]
  simp only [clear_sign]
  rw [if_bool_false hni, if_bool_false huz]
  exact hstep (d2b u)

private theorem dtoaMode3Tail_ge (u : F64) (sign : Bool) (b : Bigint) (be : Int) (bbits : Nat)
    (i1 ndigits : Int) (ds : F64)
    (huf : u.isFinite = true) (hu1 : 1 ≤ u.toRat)
    (hnd0 : 0 ≤ ndigits) (hnd1 : ndigits ≤ 2147483647)
    (hdsf : ds.isFinite = true) (hdslo : (1 / 64 : Rat) ≤ ds.toRat) (hdshi : ds.toRat < 330) :
    ((dtoaMode3Tail u sign b be bbits i1 false ndigits ds).map DtoaOut.decpt).all (1 ≤ ·) = true := by
  unfold dtoaMode3Tail
  dsimp only
  simp only [show (3 == 2) = false by decide, show (3 == 3) = true by decide,
    Bool.false_eq_true, ite_false, ite_true]
  have hds_nlt : F64.lt ds d0 = false := by
    rw [lt_of_finite hdsf d0_isFinite, d0_toRat]; simp; grind
  have hds_s : ds.sign = false := by
    cases hst : ds.sign
    · rfl
    · exfalso
      cases hdz : ds.isZero
      · have := lt_d0_of_neg hdsf hst hdz; rw [hds_nlt] at this; cases this
      · have := toRat_of_isZero hdz; grind
  have hk0_bounds : 0 ≤ ds.truncInt ∧ ds.truncInt < 330 := by
    have ht : ds.truncInt = ds.floorInt := by unfold F64.truncInt; rw [hds_s]; simp
    rw [ht]
    change 0 ≤ ds.toRat.floor ∧ ds.toRat.floor < 330
    have hfl := Rat.floor_le ds.toRat
    have hfu := Rat.lt_floor_add_one ds.toRat
    constructor
    · by_cases h0 : 0 ≤ ds.toRat.floor
      · exact h0
      · exfalso
        have hle : ds.toRat.floor + 1 ≤ 0 := by omega
        have hq : (ds.toRat.floor + 1 : Rat) ≤ (0 : Rat) := by
          rw [show (ds.toRat.floor + 1 : Rat) = ((ds.toRat.floor + 1 : Int) : Rat) by
            rw [Rat.intCast_add]; rfl]
          exact Rat.intCast_le_intCast.2 hle
        have : ds.toRat < 0 := by grind
        grind
    · by_cases h3 : ds.toRat.floor < 330
      · exact h3
      · exfalso
        have hle : (330 : Int) ≤ ds.toRat.floor := by omega
        have hq : (330 : Rat) ≤ (ds.toRat.floor : Rat) := Rat.intCast_le_intCast.2 hle
        have : (330 : Rat) ≤ ds.toRat := Rat.le_trans hq hfl
        grind
  have hds_cond : (F64.lt ds d0 && F64.ne ds (F64.ofInt ds.truncInt)) = false := by
    rw [hds_nlt]; rfl
  rw [if_bool_false hds_cond]
  generalize hk1_eq : ds.truncInt = k1 at hk0_bounds ⊢
  have hk_pair : let (k, kc) := if 0 ≤ k1 && k1 ≤ Ten_pmax then
      (if F64.lt u (tens k1.toNat) then k1 - 1 else k1, false) else (k1, true)
    0 ≤ k ∧ k < 330 ∧ (kc = true → 1 ≤ k) := by
    by_cases hten : k1 ≤ Ten_pmax
    · have hcond : (0 ≤ k1 && k1 ≤ Ten_pmax) = true := by simp [hk0_bounds.1, hten]
      rw [if_bool_true hcond]
      by_cases hk0 : k1 = 0
      · subst hk0
        have ht0 : tens 0 = F64.one := by unfold tens; decide +kernel
        have hnlt1 : F64.lt u (tens 0) = false := by
          rw [ht0, lt_of_finite huf (by decide +kernel : F64.one.isFinite = true),
            (by decide +kernel : F64.one.toRat = 1)]
          simp; grind
        simp [hnlt1]
      · refine ⟨?_, ?_, by simp⟩
        · split <;> omega
        · split <;> omega
    · have hcond : (0 ≤ k1 && k1 ≤ Ten_pmax) = false := by simp [hten]
      rw [if_bool_false hcond]
      unfold Ten_pmax at hten
      exact ⟨hk0_bounds.1, hk0_bounds.2, fun _ => by omega⟩
  generalize hK : (if 0 ≤ k1 && k1 ≤ Ten_pmax then
      (if F64.lt u (tens k1.toNat) then k1 - 1 else k1, false) else (k1, true)) = kp at hk_pair ⊢
  obtain ⟨k, kc⟩ := kp
  obtain ⟨hklo, hkhi, hkc⟩ := hk_pair
  have hm3 := mode3NoWrap_proven ndigits k (by omega) (by omega) (by omega) hkhi
  rw [hm3.1]
  have hilim_pos : 0 < clampNdigits ndigits + k + 1 := by
    have := hm3.2 hnd0 hklo; rw [hm3.1] at this; exact this
  have hcl_nn : 0 ≤ clampNdigits ndigits := by
    unfold clampNdigits precisionMax
    split
    · omega
    · split <;> omega
  exact dtoa_mode3_body_ge u sign b be bbits false kc _ _ _ _ k ndigits hklo hkc hilim_pos
    (fun h => by have := hkc h; omega)

theorem dtoaFixedKeepsIntegerPart_proven : DtoaFixedKeepsIntegerPart := by
  intro x ndigits hx hge1 hnd0 hnd1
  let u := x.abs
  obtain ⟨hus, hube, hufr⟩ := abs_fields x
  have huf : u.isFinite = true := by unfold F64.isFinite at hx ⊢; rw [hube]; exact hx
  have hur : u.toRat = Rat.abs x.toRat := by
    change x.abs.toRat = Rat.abs x.toRat
    unfold F64.abs
    cases hs : x.sign
    · rw [ite_eq_right (by decide), abs_of_nonneg]
      rw [toRat_of_finite hx, hs, ite_eq_right (by decide)]
      exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
    · rw [ite_eq_left rfl, toRat_neg, abs_of_nonpos]
      rw [toRat_of_finite hx, hs, ite_eq_left rfl]
      have := Rat.mul_nonneg (Rat.natCast_nonneg : (0 : Rat) ≤ x.mant) (Rat.le_of_lt (pw_pos x.lsbExp))
      grind
  have hu1 : 1 ≤ u.toRat := by rw [hur]; exact hge1
  have huz : u.isZero = false := by
    cases hz : u.isZero
    · rfl
    · have h0 := toRat_of_isZero hz; rw [h0] at hu1; grind
  have hbe_lo : 1023 ≤ u.bexp := bexp_ge_1023_of_ge_one huf hus hu1
  have hbe_hi : u.bexp ≤ 2046 := by
    simp only [F64.isFinite, bne_iff_ne, ne_eq] at huf
    have := bexp_lt u; omega
  have hi0_eq : (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20) = u.bexp := by
    obtain ⟨hw0, _, hfh⟩ := word_parts u
    rw [hus, ite_eq_right (by decide), Nat.zero_add] at hw0
    have hdiv : word0 u / 2 ^ 20 = u.bexp := by omega
    have hm : Exp_mask / 2 ^ 20 = 2 ^ 11 - 1 := by decide
    rw [hdiv, hm, Nat.and_two_pow_sub_one_eq_mod]
    have := bexp_lt u; exact Nat.mod_eq_of_lt this
  have hi0_ne : (u.bexp != 0) = true := by simp only [bne_iff_ne, ne_eq]; omega
  have hi0_cond : (((word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)) != 0) = true := by
    rw [hi0_eq]; exact hi0_ne
  have hni : ((word0 u &&& Exp_mask) == Exp_mask) = false := by
    rw [exp_word hus]
    have : Exp_mask = 2047 * 2 ^ 20 := by decide
    rw [this]; simp only [beq_eq_false_iff_ne, ne_eq]
    intro h
    have h2047 := Nat.eq_of_mul_eq_mul_right (by decide : 0 < 2 ^ 20) h
    rw [h2047] at hbe_hi
    exact absurd hbe_hi (by decide)
  have heq := dtoa_normal_eq x ndigits hni huz hi0_cond
  change ((_Py_dg_dtoa x 3 ndigits).map DtoaOut.decpt).all (1 ≤ ·) = true
  rw [heq]
  have hd2 := d2_bounds (u := u)
  let i1 : Nat := u.bexp - 1023
  have hi1_eq : (((word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20) : Nat) : Int) - (Bias : Int) = (i1 : Int) := by
    rw [hi0_eq]; unfold Bias; omega
  have hi1_le : i1 ≤ 1023 := by omega
  let d2 := mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u)
  have hds0 := ds_bounds d2 i1 hd2.1 hd2.2.2.1 hd2.2.2.2 hi1_le
  have hfin : ∀ (t : Bigint × Int × Nat),
      ((let (b, be, bbits) := t
        let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
        dtoaNormalStep u x.sign ndigits b be bbits (d2, (i0 : Int) - Bias, false)).map DtoaOut.decpt).all (1 ≤ ·) = true := by
    rintro ⟨b, be, bbits⟩
    dsimp only [dtoaNormalStep]
    rw [hi1_eq]
    exact dtoaMode3Tail_ge u x.sign b be bbits (i1 : Int) ndigits _ huf hu1 hnd0 hnd1 hds0.1 hds0.2.1 hds0.2.2
  exact hfin (d2b u)

end PyLean.Binary64
