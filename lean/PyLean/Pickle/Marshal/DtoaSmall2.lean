import PyLean.Pickle.Marshal.DtoaSmall

/-!
# The small-integer digit loop without integrality

`small_digits` needs the running value to be an exact integer. Here the invariant is only
`|u| <= 20 * 10^j`: rounding is monotone and `20`, `L + 2`, `2 * 10^j`, `20 * 10^j` are all
representable, so every step stays inside the bracket and every digit `48 + L` stays below 128.
-/

namespace PyLean.Binary64
open F64

theorem ofRat_bracket (r : Rat) (c : Int) (hc : c.natAbs < 2 ^ 53) (h1 : -(c : Rat) ≤ r)
    (h2 : r ≤ (c : Rat)) :
    (ofRat r).isFinite = true ∧ -(c : Rat) ≤ (ofRat r).toRat ∧ (ofRat r).toRat ≤ (c : Rat) := by
  have ha := abs_lt_overflow c hc
  have hn : (-c).natAbs < 2 ^ 53 := by omega
  have ha' := abs_lt_overflow (-c) hn
  have hfin : (ofRat r).isFinite = true := by
    refine (ofRat_isFinite _).2 ?_
    rw [abs_eq_ite] at ha ⊢
    split <;> split at ha <;> grind
  refine ⟨hfin, ?_, ofRat_le_rep _ _ (rep_int c hc) ha h2 hfin⟩
  have := rep_le_ofRat r ((-c : Int) : Rat) (rep_int (-c) hn) ha' (by push_cast; exact h1) hfin
  push_cast at this
  exact this

theorem div_ofRat {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hy0 : y.isZero = false) (hf : (ofRat (x.toRat / y.toRat)).isFinite = true) :
    (F64.div x y).isFinite = true ∧ (F64.div x y).toRat = (ofRat (x.toRat / y.toRat)).toRat := by
  refine ⟨?_, toRat_div_of_finite x y hx hy hy0⟩
  unfold F64.div
  simp only [isNaN_false_of_finite hx, isNaN_false_of_finite hy, isInf_false_of_finite hx,
    isInf_false_of_finite hy, hy0, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  split
  · exact zero_isFinite _
  · exact hf

theorem mul_ofRat {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hf : (ofRat (x.toRat * y.toRat)).isFinite = true) :
    (F64.mul x y).isFinite = true ∧ (F64.mul x y).toRat = (ofRat (x.toRat * y.toRat)).toRat := by
  refine ⟨?_, toRat_mul_of_finite x y hx hy⟩
  unfold F64.mul
  simp only [isNaN_false_of_finite hx, isNaN_false_of_finite hy, isInf_false_of_finite hx,
    isInf_false_of_finite hy, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  split
  · exact zero_isFinite _
  · exact hf

theorem sub_ofRat {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hf : (ofRat (x.toRat - y.toRat)).isFinite = true) :
    (F64.sub x y).isFinite = true ∧ (F64.sub x y).toRat = (ofRat (x.toRat - y.toRat)).toRat := by
  have hyn : y.neg.isFinite = true := by rw [neg_isFinite]; exact hy
  have hq : x.toRat + y.neg.toRat = x.toRat - y.toRat := by
    rw [toRat_neg, Rat.sub_eq_add_neg]
  refine ⟨?_, ?_⟩
  · unfold F64.sub F64.add
    simp only [isNaN_false_of_finite hx, isNaN_false_of_finite hyn, isInf_false_of_finite hx,
      isInf_false_of_finite hyn, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
    split
    · exact zero_isFinite _
    · rw [hq]; exact hf
  · unfold F64.sub
    rw [toRat_add_of_finite x y.neg hx hyn, hq]

theorem small_digits2 (j : Nat) (hj : j ≤ 14) (ilim : Int) :
    ∀ (fuel i : Nat) (u : F64) (s : List Nat) (k : Int), u.isFinite = true →
      -(((20 * (10 ^ j : Int) : Int)) : Rat) ≤ u.toRat →
      u.toRat ≤ (((20 * (10 ^ j : Int) : Int)) : Rat) → (∀ d ∈ s, d < 100) →
      ∀ d ∈ (smallIntDigits (tens j) ilim fuel i u s k).1, d < 128 := by
  have hb : (0 : Int) < 10 ^ j := by
    have : 0 < (10 : Nat) ^ j := Nat.pow_pos (by decide)
    exact_mod_cast this
  have hb14 : (10 ^ j : Int) ≤ 10 ^ 14 := by
    have : (10 : Nat) ^ j ≤ 10 ^ 14 := Nat.pow_le_pow_right (by decide) hj
    exact_mod_cast this
  have hds : IV (tens j) (10 ^ j) :=
    IV_ofInt _ (by
      have : ((10 ^ j : Int)).natAbs = 10 ^ j := by simp [Int.natAbs_pow]
      have h1 : (10 : Nat) ^ j ≤ 10 ^ 14 := Nat.pow_le_pow_right (by decide) hj
      rw [this]; omega)
  generalize hB : (10 ^ j : Int) = b at hb hb14 hds
  have hbq : (0 : Rat) < (b : Rat) := by exact_mod_cast hb
  intro fuel
  induction fuel with
  | zero =>
    intro i u s k hu hl hh hs d hd
    unfold smallIntDigits at hd
    have := hs d hd; omega
  | succ f ih =>
    intro i u s k hu hl hh hs d hd
    have hy0 : (tens j).isZero = false := by
      cases hz : (tens j).isZero
      · rfl
      · exfalso
        have := toRat_of_isZero hz
        rw [hds.2.1] at this
        have : b = 0 := by exact_mod_cast this
        omega
    rw [smallIntDigits] at hd
    dsimp only at hd
    -- the quotient
    have hr1 : -(20 : Rat) ≤ u.toRat / (tens j).toRat := by
      rw [hds.2.1]; refine rat_le_div _ _ _ hbq ?_; push_cast at hl; grind
    have hr2 : u.toRat / (tens j).toRat ≤ 20 := by
      rw [hds.2.1]; refine rat_div_le _ _ _ hbq ?_; push_cast at hh; grind
    obtain ⟨hf1, hq1, hq2⟩ := ofRat_bracket (u.toRat / (tens j).toRat) 20 (by decide)
      (by exact_mod_cast hr1) (by exact_mod_cast hr2)
    obtain ⟨hqf, hqv⟩ := div_ofRat hu hds.1 hy0 hf1
    have hqb := trunc_bracket (F64.div u (tens j)) (-20) 20 (by rw [hqv]; exact_mod_cast hq1)
      (by rw [hqv]; exact_mod_cast hq2)
    generalize hL : (F64.div u (tens j)).truncInt = L at hd hqb
    obtain ⟨hL1, hL2⟩ := hqb
    -- L - 2 < u / b < L + 2
    have hlt : u.toRat / (tens j).toRat < ((L + 2 : Int) : Rat) := by
      refine Classical.byContradiction fun hc => ?_
      have hc' := Rat.not_lt.mp hc
      have h3 := rep_le_ofRat _ ((L + 2 : Int) : Rat) (rep_int _ (by omega))
        (abs_lt_overflow _ (by omega)) hc' hf1
      have := (trunc_bracket (F64.div u (tens j)) (L + 2) 20 (by rw [hqv]; exact h3)
        (by rw [hqv]; exact_mod_cast hq2))
      omega
    have hgt : ((L - 2 : Int) : Rat) < u.toRat / (tens j).toRat := by
      refine Classical.byContradiction fun hc => ?_
      have hc' := Rat.not_lt.mp hc
      have h3 := ofRat_le_rep _ ((L - 2 : Int) : Rat) (rep_int _ (by omega))
        (abs_lt_overflow _ (by omega)) hc' hf1
      have := (trunc_bracket (F64.div u (tens j)) (-20) (L - 2) (by rw [hqv]; exact_mod_cast hq1)
        (by rw [hqv]; exact h3))
      omega
    -- L * b and the difference
    have m4 : L * b ≤ 20 * b := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    have m5 : (-20) * b ≤ L * b := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    have hLb : (L * b).natAbs < 2 ^ 53 := by omega
    have hIL : IV (F64.ofInt L) L := IV_ofInt L (by omega)
    have hIm : IV (F64.mul (F64.ofInt L) (tens j)) (L * b) := IV_mul hIL hds hLb
    have hur : u.toRat / (tens j).toRat * (b : Rat) = u.toRat := by
      rw [hds.2.1]; exact Rat.div_mul_cancel (Rat.ne_of_gt hbq)
    have hw1 := Rat.mul_lt_mul_of_pos_right hlt hbq
    have hw2 := Rat.mul_lt_mul_of_pos_right hgt hbq
    rw [hur] at hw1 hw2
    push_cast at hw1 hw2
    have hmv := hIm.2.1
    push_cast at hmv
    have hb2 : (2 * b).natAbs < 2 ^ 53 := by omega
    obtain ⟨hf2, hu1l, hu1h⟩ := ofRat_bracket (u.toRat - (F64.mul (F64.ofInt L) (tens j)).toRat)
      (2 * b) hb2 (by rw [hmv]; push_cast; grind) (by rw [hmv]; push_cast; grind)
    obtain ⟨hu1f, hu1v⟩ := sub_ofRat hu hIm.1 hf2
    generalize hu1 : F64.sub u (F64.mul (F64.ofInt L) (tens j)) = u1 at hd hu1f hu1v
    have hbl : -(((2 * b : Int)) : Rat) ≤ u1.toRat := by rw [hu1v]; exact hu1l
    have hbh : u1.toRat ≤ (((2 * b : Int)) : Rat) := by rw [hu1v]; exact hu1h
    have hs' : ∀ x ∈ (48 + L.toNat) :: s, x < 100 := by
      intro x hx
      rcases List.mem_cons.mp hx with h | h
      · omega
      · exact hs x h
    split at hd
    · rcases List.mem_cons.mp hd with h | h
      · omega
      · have := hs d h; omega
    · split at hd
      · split at hd
        · have := bumpUp_lt 100 (by omega) _ _ hs' d hd; omega
        · have := hs' d (mem_of_mem_dropWhile' _ _ d (by simpa using hd)); omega
      · have hI10 : IV (F64.ofInt 10) 10 := IV_ofInt 10 (by omega)
        have h20 : (20 * b).natAbs < 2 ^ 53 := by omega
        have h10 := hI10.2.1
        have hmr : u1.toRat * (F64.ofInt 10).toRat = u1.toRat * 10 := by rw [h10]; simp
        obtain ⟨hf3, hv1, hv2⟩ := ofRat_bracket (u1.toRat * (F64.ofInt 10).toRat) (20 * b) h20
          (by rw [hmr]; push_cast at hbl ⊢; grind) (by rw [hmr]; push_cast at hbh ⊢; grind)
        obtain ⟨hmf, hmv⟩ := mul_ofRat hu1f hI10.1 hf3
        refine ih (i + 1) _ _ k hmf ?_ ?_ hs' d hd
        · rw [hmv]; exact hv1
        · rw [hmv]; exact hv2

end PyLean.Binary64
