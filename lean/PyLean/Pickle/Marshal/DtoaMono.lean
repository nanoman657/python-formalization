import PyLean.Binary64.Lemmas

/-!
# `ofRat` is monotone

A step towards `SmallIntPathAscii`: rounding to the nearest double never reverses the order of two
rationals. From the nearest-rounding property (`ofRat_nearest`) alone: if `q <= q'` but the rounding of
`q` were above that of `q'`, each of `q`, `q'` would sit at or beyond the midpoint of the two
roundings in opposite directions, so `q = q'`, and then the two roundings are equal.
-/

namespace PyLean.Binary64
open F64

theorem ofRat_toRat_mono (q q' : Rat) (h : q ≤ q') (hf : (ofRat q).isFinite = true)
    (hf' : (ofRat q').isFinite = true) : (ofRat q).toRat ≤ (ofRat q').toRat := by
  have n1 := ofRat_nearest q hf hf'
  have n2 := ofRat_nearest q' hf' hf
  rw [abs_eq_ite, abs_eq_ite] at n1 n2
  refine Classical.byContradiction fun hc => ?_
  have hq : q = q' := by
    split at n1 <;> split at n1 <;> split at n2 <;> split at n2 <;> grind
  subst hq
  exact hc (Rat.le_refl)

/-- Rounding stays at or below a representable upper bound. -/
theorem ofRat_le_rep (q y : Rat) (hy : Rep binary64 y) (hlt : Rat.abs y < overflowLimit) (h : q ≤ y)
    (hf : (ofRat q).isFinite = true) : (ofRat q).toRat ≤ y := by
  have hfy : (ofRat y).isFinite = true := (ofRat_isFinite y).2 hlt
  have := ofRat_toRat_mono q y h hf hfy
  rw [ofRat_exact hy hlt] at this
  exact this

/-- Rounding stays at or above a representable lower bound. -/
theorem rep_le_ofRat (q y : Rat) (hy : Rep binary64 y) (hlt : Rat.abs y < overflowLimit) (h : y ≤ q)
    (hf : (ofRat q).isFinite = true) : y ≤ (ofRat q).toRat := by
  have hfy : (ofRat y).isFinite = true := (ofRat_isFinite y).2 hlt
  have := ofRat_toRat_mono y q h hfy hf
  rw [ofRat_exact hy hlt] at this
  exact this

/-! ## The exact value of the finite arithmetic operations -/

theorem toRat_div_of_finite (x y : F64) (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hy0 : y.isZero = false) : (F64.div x y).toRat = (ofRat (x.toRat / y.toRat)).toRat := by
  unfold F64.div
  simp only [isNaN_false_of_finite hx, isNaN_false_of_finite hy, isInf_false_of_finite hx,
    isInf_false_of_finite hy, hy0, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  split
  · rename_i hq; rw [hq, zero_toRat, ofRat_zero, zero_toRat]
  · rfl

theorem toRat_mul_of_finite (x y : F64) (hx : x.isFinite = true) (hy : y.isFinite = true) :
    (F64.mul x y).toRat = (ofRat (x.toRat * y.toRat)).toRat := by
  unfold F64.mul
  simp only [isNaN_false_of_finite hx, isNaN_false_of_finite hy, isInf_false_of_finite hx,
    isInf_false_of_finite hy, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  split
  · rename_i hq; rw [hq, zero_toRat, ofRat_zero, zero_toRat]
  · rfl

theorem toRat_add_of_finite (x y : F64) (hx : x.isFinite = true) (hy : y.isFinite = true) :
    (F64.add x y).toRat = (ofRat (x.toRat + y.toRat)).toRat := by
  unfold F64.add
  simp only [isNaN_false_of_finite hx, isNaN_false_of_finite hy, isInf_false_of_finite hx,
    isInf_false_of_finite hy, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  split
  · rename_i hq; rw [hq, zero_toRat, ofRat_zero, zero_toRat]
  · rfl

/-- An integer below `2 ^ 53` in absolute value is a double. -/
theorem rep_int (n : Int) (h : n.natAbs < 2 ^ 53) : Rep binary64 (n : Rat) := by
  refine ⟨n.natAbs, 0, ?_, by decide, ?_⟩
  · exact h
  · have hp : pw 0 = (1 : Rat) := by simp [pw]
    rw [hp]
    by_cases hn : 0 ≤ n
    · left
      rw [Rat.mul_one]
      have : ((n.natAbs : Nat) : Int) = n := by omega
      exact_mod_cast this.symm
    · right
      rw [Rat.mul_one]
      have : ((n.natAbs : Nat) : Int) = -n := by omega
      have h2 : (n : Int) = -((n.natAbs : Nat) : Int) := by omega
      have h3 := congrArg (fun z : Int => (z : Rat)) h2
      simpa [Rat.intCast_natCast] using h3

end PyLean.Binary64
