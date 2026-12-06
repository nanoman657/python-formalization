import PyLean.Pickle.Marshal.DtoaMono
import PyLean.Binary64.Props2

/-!
# Exact integer arithmetic on doubles, for the small-integer digit loop

`IV x n`: `x` is finite and equals the integer `n`, which is below `2 ^ 53` in absolute value, so
every operation whose exact result is again such an integer is exact (`ofRat_exact`, `rep_int`).
-/

namespace PyLean.Binary64
open F64

def IV (x : F64) (n : Int) : Prop :=
  x.isFinite = true ∧ x.toRat = (n : Rat) ∧ n.natAbs < 2 ^ 53

theorem abs_lt_overflow (n : Int) (h : n.natAbs < 2 ^ 53) : Rat.abs (n : Rat) < overflowLimit := by
  have h1 := pw_natAbs_le_limit
  have h2 : Rat.abs (n : Rat) = ((n.natAbs : Nat) : Rat) := by
    rw [abs_eq_ite]
    split
    · rename_i hn
      have hn' : n < 0 := by exact_mod_cast hn
      have : ((n.natAbs : Nat) : Int) = -n := by omega
      have h3 := congrArg (fun z : Int => (z : Rat)) this
      simp [Rat.intCast_natCast] at h3
      rw [h3]
    · rename_i hn
      have hn' : 0 ≤ n := by
        refine Classical.byContradiction fun hc => hn ?_
        exact_mod_cast (show n < 0 by omega)
      have : ((n.natAbs : Nat) : Int) = n := by omega
      have h3 := congrArg (fun z : Int => (z : Rat)) this
      simp [Rat.intCast_natCast] at h3
      rw [h3]
  have h4 : ((n.natAbs : Nat) : Rat) < ((2 ^ 53 : Nat) : Rat) := by exact_mod_cast h
  rw [h2]
  grind

theorem IV_ofInt (n : Int) (h : n.natAbs < 2 ^ 53) : IV (F64.ofInt n) n := by
  have hl := abs_lt_overflow n h
  refine ⟨(ofRat_isFinite _).2 hl, ?_, h⟩
  unfold F64.ofInt
  exact ofRat_exact (rep_int n h) hl

theorem IV_mul {x y : F64} {a b : Int} (hx : IV x a) (hy : IV y b) (h : (a * b).natAbs < 2 ^ 53) :
    IV (F64.mul x y) (a * b) := by
  have hl := abs_lt_overflow (a * b) h
  have hq : x.toRat * y.toRat = ((a * b : Int) : Rat) := by
    rw [hx.2.1, hy.2.1]; simp
  refine ⟨?_, ?_, h⟩
  · unfold F64.mul
    simp only [isNaN_false_of_finite hx.1, isNaN_false_of_finite hy.1, isInf_false_of_finite hx.1,
      isInf_false_of_finite hy.1, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
    split
    · exact zero_isFinite _
    · rw [hq] at *; exact (ofRat_isFinite _).2 hl
  · rw [toRat_mul_of_finite x y hx.1 hy.1, hq]
    exact ofRat_exact (rep_int _ h) hl

theorem IV_sub {x y : F64} {a b : Int} (hx : IV x a) (hy : IV y b) (h : (a - b).natAbs < 2 ^ 53) :
    IV (F64.sub x y) (a - b) := by
  have hl := abs_lt_overflow (a - b) h
  have hyn : y.neg.isFinite = true := by rw [neg_isFinite]; exact hy.1
  have hq : x.toRat + y.neg.toRat = ((a - b : Int) : Rat) := by
    rw [hx.2.1, toRat_neg, hy.2.1]; simp [Rat.sub_eq_add_neg]
  refine ⟨?_, ?_, h⟩
  · unfold F64.sub F64.add
    simp only [isNaN_false_of_finite hx.1, isNaN_false_of_finite hyn, isInf_false_of_finite hx.1,
      isInf_false_of_finite hyn, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
    split
    · exact zero_isFinite _
    · rw [hq]; exact (ofRat_isFinite _).2 hl
  · unfold F64.sub
    rw [toRat_add_of_finite x y.neg hx.1 hyn, hq]
    exact ofRat_exact (rep_int _ h) hl

theorem rat_le_div (F a b : Rat) (hb : 0 < b) (h : F * b ≤ a) : F ≤ a / b := by
  have h1 : a / b * b = a := Rat.div_mul_cancel (Rat.ne_of_gt hb)
  refine Classical.byContradiction fun hc => ?_
  have h2 : a / b < F := Rat.not_le.mp hc
  have h3 := Rat.mul_lt_mul_of_pos_right h2 hb
  grind

theorem rat_div_le (C a b : Rat) (hb : 0 < b) (h : a ≤ C * b) : a / b ≤ C := by
  have h1 : a / b * b = a := Rat.div_mul_cancel (Rat.ne_of_gt hb)
  refine Classical.byContradiction fun hc => ?_
  have h2 : C < a / b := Rat.not_le.mp hc
  have h3 := Rat.mul_lt_mul_of_pos_right h2 hb
  grind

/-- Truncation of a value between two integers stays between them. -/
theorem trunc_bracket (p : F64) (F C : Int) (hF : (F : Rat) ≤ p.toRat) (hC : p.toRat ≤ (C : Rat)) :
    F ≤ p.truncInt ∧ p.truncInt ≤ C := by
  unfold F64.truncInt
  split
  · unfold F64.ceilInt
    refine ⟨?_, Rat.ceil_le_iff.2 hC⟩
    have h1 : (F : Rat) ≤ ((p.toRat.ceil : Int) : Rat) := by
      have := @Rat.le_ceil p.toRat
      grind
    exact_mod_cast h1
  · unfold F64.floorInt
    refine ⟨Rat.le_floor_iff.2 hF, ?_⟩
    have h1 : ((p.toRat.floor : Int) : Rat) ≤ (C : Rat) := by
      have := Rat.floor_le p.toRat
      grind
    exact_mod_cast h1

end PyLean.Binary64
