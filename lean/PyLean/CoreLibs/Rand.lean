import PyLean.Registry
import PyLean.CoreLibs.Rand.Diff
import PyLean.CoreLibs.Rand.MtProps
import PyLean.CoreLibs.Rand.ExactProps
import PyLean.CoreLibs.Rand.CountsProps
import PyLean.CoreLibs.Rand.SeedProps
import PyLean.CoreLibs.Rand.DistProps
import PyLean.CoreLibs.Rand.SystemProps
import PyLean.CoreLibs.Rand.OpenProps
import PyLean.CoreLibs.Rand.DistFormula
import PyLean.CoreLibs.Rand.SystemF64
import PyLean.CoreLibs.Rand.ExactStream
import PyLean.CoreLibs.Rand.SeedExact
import PyLean.CoreLibs.Rand.DistSupport

/-! Registry for the `Rand` area of CoreLibs: Lib/random.py, Modules/_randommodule.c, CPython 3.15.2. -/

namespace PyLean.CoreLibs.Rand

open PyLean.Registry

section OpenProofs

open PyLean PyLean.Binary64 PyLean.Binary64.F64 PyLean.MathInt

private theorem r_lt_trans {a b c : Rat} (h1 : a < b) (h2 : b < c) : a < c := by grind
private theorem r_lt_of_le_of_lt {a b c : Rat} (h1 : a ≤ b) (h2 : b < c) : a < c := by grind
private theorem r_lt_of_lt_of_le {a b c : Rat} (h1 : a < b) (h2 : b ≤ c) : a < c := by grind
private theorem r_natCast_nonneg (n : Nat) : 0 ≤ (n : Rat) := by grind

private theorem f64_zero_eq [RandLibm] : (0.0 : F64) = F64.zero false := by
  change F64R.ofDecimal 0 true 1 = F64.zero false; decide +kernel

private theorem f64_one_eq [RandLibm] : (1.0 : F64) = F64.one := by
  change F64R.ofDecimal 10 true 1 = F64.one; decide +kernel

/-- Predecessor rational value for a positive finite binary64 strictly above `2 ^ -1022`. -/
private def predVal (x : F64) : Rat :=
  if 2 ^ 52 < x.mant then ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp
  else ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1)

private theorem predVal_rep {x : F64} (hx : x.isFinite = true) (hxgt : pw (-1022) < x.toRat) :
    Rep binary64 (predVal x) := by
  have hmlt := mant_lt x
  have hge := lsbExp_ge x
  have hcanon := mant_canon x
  unfold predVal
  split
  · rename_i hm
    refine ⟨x.mant - 1, x.lsbExp, ?_, hge, Or.inl rfl⟩
    exact Nat.sub_lt_of_lt hmlt
  · rename_i hm
    have hmant : x.mant = 2 ^ 52 := by
      rcases hcanon with h | h
      · omega
      · exfalso
        have htr : x.toRat ≤ (x.mant : Rat) * pw (-1074) := by
          rw [toRat_of_finite hx, h]
          split
          · have := mantVal_nonneg x; rw [h] at this; grind
          · exact Rat.le_refl
        have hle : (x.mant : Rat) * pw (-1074) ≤ ((2 ^ 52 : Nat) : Rat) * pw (-1074) :=
          Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
        have h52 : ((2 ^ 52 : Nat) : Rat) * pw (-1074) = pw (-1022) := by
          rw [← pw_natCast, ← pw_add]; congr 1
        grind
    have hgt : -1074 < x.lsbExp := by
      rcases Int.le_iff_lt_or_eq.1 hge with h | h
      · exact h
      · exfalso
        have htr : x.toRat ≤ (x.mant : Rat) * pw (-1074) := by
          rw [toRat_of_finite hx, ← h]
          split
          · have := mantVal_nonneg x; rw [← h] at this; grind
          · exact Rat.le_refl
        have h52 : ((2 ^ 52 : Nat) : Rat) * pw (-1074) = pw (-1022) := by
          rw [← pw_natCast, ← pw_add]; congr 1
        rw [hmant, h52] at htr; grind
    refine ⟨2 ^ 53 - 1, x.lsbExp - 1, ?_, by change -1074 ≤ x.lsbExp - 1; omega, Or.inl rfl⟩
    decide

private theorem pos_sign_false {x : F64} (hx : x.isFinite = true) (hpos : 0 < x.toRat) :
    x.sign = false := by
  cases hs : x.sign
  · rfl
  · exfalso
    have hz : x.isZero = false := by
      cases h : x.isZero
      · rfl
      · rw [toRat_of_isZero h] at hpos; exact absurd hpos (by decide)
    have hneg : x.toRat < 0 := by rw [toRat_neg_iff_sign hx hz]; exact hs
    grind

private theorem toRat_eq_mant_pw {x : F64} (hx : x.isFinite = true) (hpos : 0 < x.toRat) :
    x.toRat = (x.mant : Rat) * pw x.lsbExp := by
  rw [toRat_of_finite hx, pos_sign_false hx hpos]; simp

private theorem predVal_lt {x : F64} (hx : x.isFinite = true) (hxgt : pw (-1022) < x.toRat) :
    predVal x < x.toRat := by
  have hpos : 0 < x.toRat := r_lt_trans (pw_pos (-1022)) hxgt
  have htx := toRat_eq_mant_pw hx hpos
  have hcanon := mant_canon x
  unfold predVal
  rw [htx]
  split
  · rename_i hm
    have hlt : ((x.mant - 1 : Nat) : Rat) < (x.mant : Rat) := Rat.natCast_lt_natCast.2 (by omega)
    exact Rat.mul_lt_mul_of_pos_right hlt (pw_pos _)
  · rename_i hm
    have hmant : x.mant = 2 ^ 52 := by
      rcases hcanon with h | h
      · omega
      · exfalso
        have hle : (x.mant : Rat) * pw (-1074) ≤ ((2 ^ 52 : Nat) : Rat) * pw (-1074) :=
          Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
        have h52 : ((2 ^ 52 : Nat) : Rat) * pw (-1074) = pw (-1022) := by
          rw [← pw_natCast, ← pw_add]; congr 1
        rw [htx, h] at hxgt; grind
    have h53 : (x.mant : Rat) * pw x.lsbExp = ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) := by
      rw [hmant, show x.lsbExp = (x.lsbExp - 1) + 1 by omega, pw_succ]
      have : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by decide +kernel
      grind
    rw [h53]
    exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (by decide)) (pw_pos _)

private theorem predVal_nonneg (x : F64) : 0 ≤ predVal x := by
  unfold predVal
  split <;> exact Rat.mul_nonneg (r_natCast_nonneg _) (Rat.le_of_lt (pw_pos _))

private theorem mul_le_mul_right_cancel {a b c : Rat} (hc : 0 < c) (h : a * c ≤ b * c) : a ≤ b := by
  apply Classical.byContradiction
  intro hlt
  have : b * c < a * c := Rat.mul_lt_mul_of_pos_right (Rat.not_le.1 hlt) hc
  grind

private theorem mul_lt_mul_right_cancel {a b c : Rat} (hc : 0 < c) (h : a * c < b * c) : a < b := by
  apply Classical.byContradiction
  intro hle
  have : b * c ≤ a * c := Rat.mul_le_mul_of_nonneg_right (Rat.not_lt.1 hle) (Rat.le_of_lt hc)
  grind

private theorem no_gap_predVal {x y : F64} (hx : x.isFinite = true) (hxgt : pw (-1022) < x.toRat)
    (hy : y.isFinite = true) (hlt : predVal x < y.toRat) : x.toRat ≤ y.toRat := by
  have hpos : 0 < x.toRat := r_lt_trans (pw_pos (-1022)) hxgt
  have htx := toRat_eq_mant_pw hx hpos
  have hypos : 0 < y.toRat := r_lt_of_le_of_lt (predVal_nonneg x) hlt
  have hty := toRat_eq_mant_pw hy hypos
  have hcanon := mant_canon x
  rw [hty] at hlt
  rw [htx, hty]
  unfold predVal at hlt
  split at hlt
  · rename_i hm
    by_cases he : x.lsbExp ≤ y.lsbExp
    · obtain ⟨k, hk⟩ : ∃ k : Nat, y.lsbExp = x.lsbExp + k := ⟨(y.lsbExp - x.lsbExp).toNat, by omega⟩
      have hty' : (y.mant : Rat) * pw y.lsbExp = ((y.mant * 2 ^ k : Nat) : Rat) * pw x.lsbExp := by
        rw [hk, pw_add, pw_natCast, Rat.natCast_mul]; grind
      rw [hty'] at hlt ⊢
      have hnat : x.mant - 1 < y.mant * 2 ^ k :=
        Rat.natCast_lt_natCast.1 (mul_lt_mul_right_cancel (pw_pos x.lsbExp) hlt)
      exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
    · exfalso
      have hylt : y.lsbExp ≤ x.lsbExp - 1 := by omega
      have h1 : (y.mant : Rat) * pw y.lsbExp < ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) := by
        have s1 : (y.mant : Rat) * pw y.lsbExp ≤ (y.mant : Rat) * pw (x.lsbExp - 1) :=
          Rat.mul_le_mul_of_nonneg_left (pw_le hylt) (r_natCast_nonneg _)
        have s2 : (y.mant : Rat) * pw (x.lsbExp - 1) < ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) :=
          Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt y)) (pw_pos _)
        exact r_lt_of_le_of_lt s1 s2
      have h2 : ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) = ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp := by
        rw [show x.lsbExp = (x.lsbExp - 1) + 1 by omega, pw_succ]
        have : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by decide +kernel
        grind
      have h3 : ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp ≤ ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp :=
        Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
      grind
  · rename_i hm
    have hmant : x.mant = 2 ^ 52 := by
      rcases hcanon with h | h
      · omega
      · exfalso
        have hle : (x.mant : Rat) * pw (-1074) ≤ ((2 ^ 52 : Nat) : Rat) * pw (-1074) :=
          Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
        have h52 : ((2 ^ 52 : Nat) : Rat) * pw (-1074) = pw (-1022) := by
          rw [← pw_natCast, ← pw_add]; congr 1
        rw [htx, h] at hxgt; grind
    have h53 : (x.mant : Rat) * pw x.lsbExp = ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) := by
      rw [hmant, show x.lsbExp = (x.lsbExp - 1) + 1 by omega, pw_succ]
      have : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by decide +kernel
      grind
    rw [h53]
    by_cases he : x.lsbExp - 1 ≤ y.lsbExp
    · obtain ⟨k, hk⟩ : ∃ k : Nat, y.lsbExp = (x.lsbExp - 1) + k := ⟨(y.lsbExp - (x.lsbExp - 1)).toNat, by omega⟩
      have hty' : (y.mant : Rat) * pw y.lsbExp = ((y.mant * 2 ^ k : Nat) : Rat) * pw (x.lsbExp - 1) := by
        rw [hk, pw_add, pw_natCast, Rat.natCast_mul]; grind
      rw [hty'] at hlt ⊢
      have hnat : 2 ^ 53 - 1 < y.mant * 2 ^ k :=
        Rat.natCast_lt_natCast.1 (mul_lt_mul_right_cancel (pw_pos (x.lsbExp - 1)) hlt)
      exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
    · exfalso
      have hylt : y.lsbExp ≤ x.lsbExp - 2 := by omega
      have h1 : (y.mant : Rat) * pw y.lsbExp < ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 2) := by
        have s1 : (y.mant : Rat) * pw y.lsbExp ≤ (y.mant : Rat) * pw (x.lsbExp - 2) :=
          Rat.mul_le_mul_of_nonneg_left (pw_le hylt) (r_natCast_nonneg _)
        have s2 : (y.mant : Rat) * pw (x.lsbExp - 2) < ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 2) :=
          Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt y)) (pw_pos _)
        exact r_lt_of_le_of_lt s1 s2
      have h2 : ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 2) = ((2 ^ 52 : Nat) : Rat) * pw (x.lsbExp - 1) := by
        rw [show x.lsbExp - 1 = (x.lsbExp - 2) + 1 by omega, pw_succ]
        have : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by decide +kernel
        grind
      have h3 : ((2 ^ 52 : Nat) : Rat) * pw (x.lsbExp - 1) ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1) :=
        Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by decide)) (Rat.le_of_lt (pw_pos _))
      grind

private theorem predVal_lt_of_ofRat {x : F64} {q : Rat} (hx : x.isFinite = true)
    (hxgt : pw (-1022) < x.toRat) (hof : ofRat q = x) : predVal x < q := by
  have hplt := predVal_lt hx hxgt
  by_cases hq : x.toRat ≤ q
  · exact r_lt_of_lt_of_le hplt hq
  · have hqlt : q < x.toRat := Rat.not_le.1 hq
    apply Classical.byContradiction
    intro hle
    have hqle : q ≤ predVal x := Rat.not_lt.1 hle
    have hfin : (ofRat q).isFinite = true := by rwa [hof]
    have hnear := ofRat_nearest_rep q hfin (predVal_rep hx hxgt)
    rw [hof] at hnear
    rw [abs_of_nonpos (a := q - x.toRat) (by grind),
        abs_of_nonpos (a := q - predVal x) (by grind)] at hnear
    grind

private theorem lt_one_le_prev_one {r : F64} (hr : r.isFinite = true) (hr1 : r.toRat < 1) :
    r.toRat ≤ 1 - pw (-53) := by
  have h1f : F64.one.isFinite = true := by decide +kernel
  have h1gt : pw (-1022) < F64.one.toRat := by
    rw [show F64.one.toRat = 1 by decide +kernel, ← pw_zero]
    exact pw_lt (by omega)
  have hpred : predVal F64.one = 1 - pw (-53) := by
    have hm : F64.one.mant = 2 ^ 52 := by decide +kernel
    have he : F64.one.lsbExp = -52 := by decide +kernel
    unfold predVal
    rw [hm, he, ite_eq_right (by decide)]
    have h1 : ((2 ^ 53 - 1 : Nat) : Rat) = ((2 ^ 53 : Nat) : Rat) - 1 := by decide +kernel
    have h2 : ((2 ^ 53 : Nat) : Rat) * pw (-53) = 1 := by
      rw [← pw_natCast, ← pw_add]; simp
    rw [h1, show (-52 : Int) - 1 = -53 by omega]
    grind
  rw [← hpred]
  apply Classical.byContradiction
  intro hlt
  have := no_gap_predVal h1f h1gt hr (Rat.not_le.1 hlt)
  rw [show F64.one.toRat = 1 by decide +kernel] at this
  grind

private theorem mul_comm_f64 {a b : F64} (ha : a.isFinite = true) (hb : b.isFinite = true) :
    F64.mul a b = F64.mul b a := by
  rw [F64Order.mul_eq ha hb, F64Order.mul_eq hb ha]
  unfold F64Order.rnd
  have hsign : (a.sign != b.sign) = (b.sign != a.sign) := by cases a.sign <;> cases b.sign <;> rfl
  rw [Rat.mul_comm, hsign]

private theorem mul_unit_le_pred {x r : F64}
    (hx : x.isFinite = true) (hxgt : pw (-1022) < x.toRat)
    (hr : r.isFinite = true) (hr0 : 0 ≤ r.toRat) (hr1 : r.toRat < 1) :
    (F64.mul r x).isFinite = true ∧
    0 ≤ (F64.mul r x).toRat ∧
    (F64.mul r x).toRat ≤ predVal x := by
  have hpos : 0 < x.toRat := r_lt_trans (pw_pos (-1022)) hxgt
  have htx := toRat_eq_mant_pw hx hpos
  have hcanon := mant_canon x
  have hrprev := lt_one_le_prev_one hr hr1
  rw [mul_comm_f64 hr hx]
  obtain ⟨hf', h0', _⟩ := F64Order.mul_unit hx hr (Rat.le_of_lt hpos) hr0 (Rat.le_of_lt hr1)
  refine ⟨hf', h0', ?_⟩
  rw [F64Order.mul_eq hx hr] at hf' ⊢
  unfold F64Order.rnd at hf' ⊢
  by_cases hq0 : x.toRat * r.toRat = 0
  · simp only [hq0, ite_true]
    rw [zero_toRat]; exact predVal_nonneg x
  · simp only [hq0, ite_false] at hf' ⊢
    let q := x.toRat * r.toRat
    have hqle : q ≤ x.toRat * (1 - pw (-53)) :=
      Rat.mul_le_mul_of_nonneg_left hrprev (Rat.le_of_lt hpos)
    by_cases hm : 2 ^ 52 < x.mant
    · have hp : predVal x = ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp := by simp [predVal, hm]
      have hmid : x.toRat * (1 - pw (-53)) < (predVal x + x.toRat) / 2 := by
        rw [hp, htx]
        have hsub : (x.mant : Rat) * pw x.lsbExp * (1 - pw (-53)) =
            (x.mant : Rat) * pw x.lsbExp - (x.mant : Rat) * pw (x.lsbExp - 53) := by
          have : pw x.lsbExp * pw (-53) = pw (x.lsbExp - 53) := by rw [← pw_add]; congr 1
          grind
        have hhalf : (((x.mant - 1 : Nat) : Rat) * pw x.lsbExp + (x.mant : Rat) * pw x.lsbExp) / 2 =
            (x.mant : Rat) * pw x.lsbExp - ((2 ^ 52 : Nat) : Rat) * pw (x.lsbExp - 53) := by
          have h52 : ((2 ^ 52 : Nat) : Rat) * pw (x.lsbExp - 53) = pw x.lsbExp / 2 := by
            rw [← pw_natCast, ← pw_add, show ((52 : Nat) : Int) + (x.lsbExp - 53) = x.lsbExp - 1 by omega]
            rw [show x.lsbExp = (x.lsbExp - 1) + 1 by omega, pw_succ]
            grind
          have hm1 : ((x.mant - 1 : Nat) : Rat) = (x.mant : Rat) - 1 := by
            have : (x.mant - 1) + 1 = x.mant := by omega
            have : ((x.mant - 1 : Nat) : Rat) + 1 = (x.mant : Rat) := by exact_mod_cast this
            grind
          rw [h52, hm1]; grind
        rw [hsub, hhalf]
        have hgt : ((2 ^ 52 : Nat) : Rat) * pw (x.lsbExp - 53) < (x.mant : Rat) * pw (x.lsbExp - 53) :=
          Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hm) (pw_pos _)
        grind
      have hqmid : q < (predVal x + x.toRat) / 2 := r_lt_of_le_of_lt hqle hmid
      have hplt := predVal_lt hx hxgt
      apply Classical.byContradiction
      intro hnotle
      have hgt := no_gap_predVal hx hxgt hf' (Rat.not_le.1 hnotle)
      have hnear := ofRat_nearest_rep q hf' (predVal_rep hx hxgt)
      rw [abs_of_nonpos (a := q - (ofRat q).toRat) (by grind)] at hnear
      rw [abs_eq_ite (q - predVal x)] at hnear
      split at hnear <;> grind
    · have hmant : x.mant = 2 ^ 52 := by
        rcases hcanon with h | h
        · omega
        · exfalso
          have hle : (x.mant : Rat) * pw (-1074) ≤ ((2 ^ 52 : Nat) : Rat) * pw (-1074) :=
            Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
          have h52 : ((2 ^ 52 : Nat) : Rat) * pw (-1074) = pw (-1022) := by
            rw [← pw_natCast, ← pw_add]; congr 1
          rw [htx, h] at hxgt; grind
      have hp : predVal x = ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1) := by simp [predVal, hm]
      have heq : x.toRat * (1 - pw (-53)) = predVal x := by
        rw [hp, htx, hmant]
        have h1 : ((2 ^ 53 - 1 : Nat) : Rat) = ((2 ^ 53 : Nat) : Rat) - 1 := by decide +kernel
        have h2 : ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp = ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) := by
          rw [show x.lsbExp = (x.lsbExp - 1) + 1 by omega, pw_succ]
          have : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by decide +kernel
          grind
        have h3 : ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp * pw (-53) = pw (x.lsbExp - 1) := by
          rw [← pw_natCast, Rat.mul_assoc, ← pw_add, ← pw_add]; congr 1; omega
        rw [h1]; grind
      have hqpred : q ≤ predVal x := by rwa [← heq]
      have hprep := predVal_rep hx hxgt
      have hplim : Rat.abs (predVal x) < overflowLimit := by
        rw [abs_of_nonneg (predVal_nonneg x)]
        have hxlim := abs_toRat_lt hx
        rw [abs_of_nonneg (Rat.le_of_lt hpos)] at hxlim
        exact r_lt_trans (predVal_lt hx hxgt) hxlim
      have hpf : (ofRat (predVal x)).isFinite = true := (ofRat_isFinite _).2 hplim
      have hpeq : (ofRat (predVal x)).toRat = predVal x := by
        have hnear := ofRat_nearest_rep (predVal x) hpf hprep
        rw [Rat.sub_self, abs_of_nonneg (a := 0) (by decide)] at hnear
        have := abs_le_zero hnear
        grind
      have hmono := ofRat_mono hqpred hf' hpf
      rwa [hpeq] at hmono

private theorem le_zero_bounds {r : F64} (h : F64.le (F64.zero false) r = true) :
    r.isNaN = false ∧ (r.isFinite = true → 0 ≤ r.toRat) := by
  have h0f := zero_isFinite false
  constructor
  · cases hn : r.isNaN
    · rfl
    · simp [F64.le, F64.lt, F64.eq, hn] at h
  · intro hrf
    rw [le_of_finite h0f hrf, zero_toRat] at h
    exact of_decide_eq_true h

private theorem lt_one_bounds {r : F64} (h : F64.lt r F64.one = true) :
    r.isNaN = false ∧ (r.isFinite = true → r.toRat < 1) := by
  have h1f : F64.one.isFinite = true := by decide +kernel
  constructor
  · cases hn : r.isNaN
    · rfl
    · simp [F64.lt, hn] at h
  · intro hrf
    rw [lt_of_finite hrf h1f, show F64.one.toRat = 1 by decide +kernel] at h
    exact of_decide_eq_true h

private theorem unit_bounds {r : F64} (h0 : F64.le (F64.zero false) r = true)
    (h1 : F64.lt r F64.one = true) :
    r.isFinite = true ∧ 0 ≤ r.toRat ∧ r.toRat < 1 := by
  have h0n := (le_zero_bounds h0).1
  rcases classify r with hf | hi | hn
  · exact ⟨hf, (le_zero_bounds h0).2 hf, (lt_one_bounds h1).2 hf⟩
  · exfalso
    have h0f := zero_isFinite false
    have h0n' := isNaN_false_of_finite h0f
    have h0i' := isInf_false_of_finite h0f
    have h1n : F64.one.isNaN = false := by decide +kernel
    have h1i : F64.one.isInf = false := by decide +kernel
    cases hs : r.sign
    · simp [F64.lt, h0n, h1n, hi, h1i, hs] at h1
    · simp [F64.le, F64.lt, F64.eq, h0n', h0n, h0i', hi, hs] at h0
  · rw [h0n] at hn; cases hn

private theorem ofIntOpt_pos_facts {n : Nat} {x : F64} (hn : 0 < n)
    (hx : F64R.ofIntOpt (n : Int) = some x) :
    x = F64.ofRat (n : Rat) ∧ x.isFinite = true ∧ 1 ≤ x.toRat ∧ pw (-1022) < x.toRat := by
  unfold F64R.ofIntOpt F64.ofInt at hx
  by_cases hi : (F64.ofRat ((n : Int) : Rat)).isInf = true
  · simp [hi] at hx
  · simp only [hi, Bool.false_eq_true, ite_false, Option.some.injEq] at hx
    have hcast : ((n : Int) : Rat) = (n : Rat) := by norm_cast
    rw [hcast] at hx
    subst hx
    have hfin : (F64.ofRat (n : Rat)).isFinite = true := by
      rcases classify (F64.ofRat (n : Rat)) with h | h | h
      · exact h
      · rw [hcast] at hi; exact absurd h hi
      · rw [ofRat_isNaN] at h; cases h
    have hge1 : 1 ≤ (F64.ofRat (n : Rat)).toRat :=
      ofRat_ge_one (Rat.natCast_le_natCast.2 hn) hfin
    have hgt : pw (-1022) < (F64.ofRat (n : Rat)).toRat :=
      r_lt_of_lt_of_le (by rw [← pw_zero]; exact pw_lt (by omega)) hge1
    exact ⟨rfl, hfin, hge1, hgt⟩

private theorem randbelow_bound {n : Nat} {r x : F64} {v : Int}
    (hn : 0 < n) (h0 : F64.le (F64.zero false) r = true) (h1 : F64.lt r F64.one = true)
    (hx : F64R.ofIntOpt (n : Int) = some x) (hv : (r.mul x).floorInt = v)
    (_hf : (r.mul x).isFinite = true) : 0 ≤ v ∧ v < n := by
  obtain ⟨hxr, hxf, _, hxgt⟩ := ofIntOpt_pos_facts hn hx
  obtain ⟨hrf, hr0, hr1⟩ := unit_bounds h0 h1
  obtain ⟨_, hp0, hple⟩ := mul_unit_le_pred hxf hxgt hrf hr0 hr1
  have hplt := predVal_lt_of_ofRat hxf hxgt hxr.symm
  have hlt : (r.mul x).toRat < (n : Rat) := r_lt_of_le_of_lt hple hplt
  rw [← hv, F64.floorInt]
  constructor
  ·
    exact Rat.le_floor_iff.mpr hp0
  · have hfl : ((r.mul x).toRat.floor : Rat) ≤ (r.mul x).toRat := Rat.floor_le _
    have hcast : ((r.mul x).toRat.floor : Rat) < ((n : Int) : Rat) :=
      r_lt_of_le_of_lt hfl (by rwa [show ((n : Int) : Rat) = (n : Rat) by norm_cast])
    exact Rat.intCast_lt_intCast.1 hcast

private theorem f64_le_of_finite_rat {a b : F64} (ha : a.isFinite = true) (hb : b.isFinite = true)
    (h : a.toRat ≤ b.toRat) : F64.le a b = true := by
  rw [le_of_finite ha hb]
  exact decide_eq_true h

theorem randbelowWithoutHuge_proven : RandbelowWithoutHuge := by
  intro n _ r x v hn h0 h1 hx hv
  have h0' : F64.le (F64.zero false) r = true := by simpa [Flt.le, f64_zero_eq] using h0
  have h1' : F64.lt r F64.one = true := by simpa [Flt.lt, f64_one_eq] using h1
  have hpos : 0 < n := by omega
  change PyLean.CoreLibs.Rand.Flt.mathFloor (F64.mul r x) = .ok v at hv
  unfold PyLean.CoreLibs.Rand.Flt.mathFloor at hv
  by_cases hnan : (F64.mul r x).isNaN = true
  · simp [Flt.isNan, hnan] at hv
  · by_cases hinf : (F64.mul r x).isInf = true
    · simp [Flt.isNan, Flt.isInf, hnan, hinf] at hv
    · simp only [Flt.isNan, Flt.isInf, Flt.floorInt, hnan, hinf, Bool.false_eq_true, ite_false,
        Except.ok.injEq] at hv
      have hfin : (F64.mul r x).isFinite = true := by
        rcases classify (F64.mul r x) with h | h | h
        · exact h
        · exact absurd h hinf
        · exact absurd h hnan
      exact randbelow_bound hpos h0' h1' hx hv hfin

theorem choicesIndexInRange_proven : ChoicesIndexInRange := by
  intro n _ r x v hn h0 h1 hx hv
  have h0' : F64.le (F64.zero false) r = true := by simpa [Flt.le, f64_zero_eq] using h0
  have h1' : F64.lt r F64.one = true := by simpa [Flt.lt, f64_one_eq] using h1
  have hxplus : F64.add x (F64.zero false) = x := by
    obtain ⟨_, hxf, hge1, _⟩ := ofIntOpt_pos_facts hn hx
    have h0f := zero_isFinite false
    have hxz : x.isZero = false := by
      cases hz : x.isZero
      · rfl
      · rw [toRat_of_isZero hz] at hge1; exact absurd hge1 (by decide)
    rw [F64Order.add_eq hxf h0f, zero_toRat, Rat.add_zero]
    unfold F64Order.rnd
    rw [ite_eq_right (by grind)]
    exact ofRat_toRat hxf hxz
  change PyLean.CoreLibs.Rand.Flt.mathFloor (F64.mul r (F64.add x (0.0 : F64))) = .ok v at hv
  rw [f64_zero_eq, hxplus] at hv
  unfold PyLean.CoreLibs.Rand.Flt.mathFloor at hv
  by_cases hnan : (F64.mul r x).isNaN = true
  · simp [Flt.isNan, hnan] at hv
  · by_cases hinf : (F64.mul r x).isInf = true
    · simp [Flt.isNan, Flt.isInf, hnan, hinf] at hv
    · simp only [Flt.isNan, Flt.isInf, Flt.floorInt, hnan, hinf, Bool.false_eq_true, ite_false,
        Except.ok.injEq] at hv
      have hfin : (F64.mul r x).isFinite = true := by
        rcases classify (F64.mul r x) with h | h | h
        · exact h
        · exact absurd h hinf
        · exact absurd h hnan
      exact randbelow_bound hn h0' h1' hx hv hfin

private theorem finite_of_le_sub_finite {a b : F64} (hle : F64.le a b = true)
    (hd : (F64.sub b a).isFinite = true) :
    a.isFinite = true ∧ b.isFinite = true ∧ a.toRat ≤ b.toRat := by
  have han : a.isNaN = false := by
    cases h : a.isNaN
    · rfl
    · simp [F64.le, F64.lt, F64.eq, h] at hle
  have hbn : b.isNaN = false := by
    cases h : b.isNaN
    · rfl
    · simp [F64.le, F64.lt, F64.eq, h] at hle
  have haf : a.isFinite = true := by
    rcases classify a with h | h | h
    · exact h
    · exfalso
      rcases classify b with hb | hb | hb
      · simp [F64.sub, F64.add, han, hbn, isInf_false_of_finite hb, h, neg_isInf, neg_isNaN] at hd
        rw [neg_isFinite, not_finite_of_inf h] at hd; cases hd
      · simp [F64.sub, F64.add, han, hbn, hb, h, neg_isInf, neg_isNaN] at hd
        split at hd
        · rw [not_finite_of_inf hb] at hd; cases hd
        · exact absurd hd (by decide +kernel)
      · rw [hbn] at hb; cases hb
    · rw [han] at h; cases h
  have hbf : b.isFinite = true := by
    rcases classify b with h | h | h
    · exact h
    · exfalso
      simp [F64.sub, F64.add, han, hbn, isInf_false_of_finite haf, h, neg_isInf, neg_isNaN,
        not_finite_of_inf] at hd
    · rw [hbn] at h; cases h
  rw [le_of_finite haf hbf] at hle
  exact ⟨haf, hbf, of_decide_eq_true hle⟩

private theorem sub_exact_of_le_min_normal {a b : F64} (ha : a.isFinite = true)
    (hb : b.isFinite = true) (h0 : 0 ≤ b.toRat - a.toRat) (hle : b.toRat - a.toRat ≤ pw (-1022)) :
    (F64.sub b a).toRat = b.toRat - a.toRat := by
  have hna : a.neg.isFinite = true := by rw [neg_isFinite]; exact ha
  unfold F64.sub
  rw [F64Order.add_eq hb hna, toRat_neg]
  have hsub : b.toRat + -a.toRat = b.toRat - a.toRat := by grind
  rw [hsub]
  unfold F64Order.rnd
  by_cases hz : b.toRat - a.toRat = 0
  · simp [hz, zero_toRat]
  · simp only [hz, ite_false]
    have hpos : 0 < b.toRat - a.toRat := Rat.lt_of_le_of_ne h0 (Ne.symm hz)
    obtain ⟨Za, hZa⟩ := toRat_grid a ha
    obtain ⟨Zb, hZb⟩ := toRat_grid b hb
    have hgrid : b.toRat - a.toRat = ((Zb - Za : Int) : Rat) * pw (-1074) := by
      rw [hZa, hZb, Rat.intCast_sub]; grind
    have hZpos : 0 < Zb - Za := by
      have hp : 0 < ((Zb - Za : Int) : Rat) * pw (-1074) := by rwa [← hgrid]
      have hz' : 0 < ((Zb - Za : Int) : Rat) := by
        apply Classical.byContradiction
        intro hnot
        have : ((Zb - Za : Int) : Rat) * pw (-1074) ≤ 0 := by
          have := Rat.mul_le_mul_of_nonneg_right (Rat.not_lt.1 hnot) (Rat.le_of_lt (pw_pos (-1074)))
          simpa using this
        grind
      exact Rat.intCast_lt_intCast.1 hz'
    have hZle : Zb - Za ≤ 2 ^ 52 := by
      have h52 : pw (-1022) = ((2 ^ 52 : Int) : Rat) * pw (-1074) := by
        rw [show ((2 ^ 52 : Int) : Rat) = ((2 ^ 52 : Nat) : Rat) by decide +kernel,
            ← pw_natCast, ← pw_add]; congr 1
      have hmul : ((Zb - Za : Int) : Rat) * pw (-1074) ≤ ((2 ^ 52 : Int) : Rat) * pw (-1074) := by
        rw [← hgrid, ← h52]; exact hle
      exact Rat.intCast_le_intCast.1 (mul_le_mul_right_cancel (pw_pos (-1074)) hmul)
    have hrep : Rep binary64 (b.toRat - a.toRat) := by
      by_cases heq : Zb - Za = 2 ^ 52
      · refine ⟨2 ^ 51, -1073, by decide, by decide, Or.inl ?_⟩
        rw [hgrid, heq]
        have : ((2 ^ 52 : Int) : Rat) = 2 * ((2 ^ 51 : Nat) : Rat) := by decide +kernel
        rw [this, show (-1073 : Int) = -1074 + 1 by omega, pw_succ]; grind
      · have hlt53 : (Zb - Za).toNat < 2 ^ binary64.p := by
          have : Zb - Za < 2 ^ 52 := by omega
          change (Zb - Za).toNat < 2 ^ 53
          omega
        refine ⟨(Zb - Za).toNat, -1074, hlt53, by decide, Or.inl ?_⟩
        rw [hgrid]; congr 1; exact_mod_cast (Int.toNat_of_nonneg (Int.le_of_lt hZpos)).symm
    have hlim : Rat.abs (b.toRat - a.toRat) < overflowLimit := by
      rw [abs_of_nonneg h0]
      have h1 : pw (-1022) < (1 : Rat) := by rw [← pw_zero]; exact pw_lt (by omega)
      have h2 : (1 : Rat) < ((2 ^ 53 : Nat) : Rat) := by decide
      exact r_lt_of_le_of_lt hle (r_lt_trans h1 (r_lt_trans h2 pw_natAbs_le_limit))
    have hf : (ofRat (b.toRat - a.toRat)).isFinite = true := (ofRat_isFinite _).2 hlim
    have hnear := ofRat_nearest_rep (b.toRat - a.toRat) hf hrep
    rw [Rat.sub_self, abs_of_nonneg (a := 0) (by decide)] at hnear
    have := abs_le_zero hnear
    grind

theorem uniformInRange_proven : UniformInRange := by
  intro _ a b r hle hd h0 h1
  have h0' : F64.le (F64.zero false) r = true := by simpa [Flt.le, f64_zero_eq] using h0
  have h1' : F64.lt r F64.one = true := by simpa [Flt.lt, f64_one_eq] using h1
  have hle' : F64.le a b = true := by simpa [Flt.le] using hle
  have hd' : (F64.sub b a).isFinite = true := by
    have hsub_eq : b - a = F64.sub b a := by rfl
    rw [hsub_eq] at hd
    simp only [Flt.isFinite, Bool.not_eq_true', Bool.or_eq_false_iff] at hd
    rcases classify (F64.sub b a) with h | h | h
    · exact h
    · exact absurd h (by simpa [Flt.isInf] using hd.2)
    · exact absurd h (by simpa [Flt.isNan] using hd.1)
  obtain ⟨ha, hb, hab⟩ := finite_of_le_sub_finite hle' hd'
  obtain ⟨hrf, hr0, hr1⟩ := unit_bounds h0' h1'
  have hd0 := F64Order.sub_nonneg ha hb hab hd'
  obtain ⟨hm, hm0, hmle⟩ := F64Order.mul_unit hd' hrf hd0 hr0 (Rat.le_of_lt hr1)
  have hlo : F64.le a (F64.add a (F64.mul (F64.sub b a) r)) = true := F64Order.le_add ha hm hm0
  refine ⟨hlo, ?_⟩
  have hpm : (F64.mul (F64.sub b a) r).toRat ≤ b.toRat - a.toRat := by
    by_cases hdle : (F64.sub b a).toRat ≤ b.toRat - a.toRat
    · exact Rat.le_trans hmle hdle
    · have hgt : b.toRat - a.toRat < (F64.sub b a).toRat := Rat.not_le.1 hdle
      have hmin : pw (-1022) < b.toRat - a.toRat := by
        apply Classical.byContradiction
        intro hnot
        have heq := sub_exact_of_le_min_normal ha hb (by grind) (Rat.not_lt.1 hnot)
        grind
      have hdgt : pw (-1022) < (F64.sub b a).toRat := r_lt_trans hmin hgt
      have hne : b.toRat - a.toRat ≠ 0 := by
        intro h0; rw [h0] at hmin; exact absurd hmin (Rat.not_lt.2 (Rat.le_of_lt (pw_pos (-1022))))
      have hdeq : ofRat (b.toRat - a.toRat) = F64.sub b a := by
        have hna : a.neg.isFinite = true := by rw [neg_isFinite]; exact ha
        unfold F64.sub
        rw [F64Order.add_eq hb hna, toRat_neg]
        unfold F64Order.rnd
        have hsub : b.toRat + -a.toRat = b.toRat - a.toRat := by grind
        rw [hsub, ite_eq_right hne]
      obtain ⟨_, _, hpred⟩ := mul_unit_le_pred hd' hdgt hrf hr0 hr1
      have hplt := predVal_lt_of_ofRat hd' hdgt hdeq
      rw [mul_comm_f64 hd' hrf]
      exact Rat.le_of_lt (r_lt_of_le_of_lt hpred hplt)
  have hsumle : a.toRat + (F64.mul (F64.sub b a) r).toRat ≤ b.toRat := by grind
  have hsumge : a.toRat ≤ a.toRat + (F64.mul (F64.sub b a) r).toRat := by grind
  have hsumlim : Rat.abs (a.toRat + (F64.mul (F64.sub b a) r).toRat) < overflowLimit := by
    have hla := abs_toRat_lt ha
    have hlb := abs_toRat_lt hb
    rw [abs_eq_ite] at hla hlb ⊢
    split at hla <;> split at hlb <;> split <;> grind
  have haddf : (F64.add a (F64.mul (F64.sub b a) r)).isFinite = true := by
    rw [F64Order.add_eq ha hm]; exact F64Order.rnd_isFinite hsumlim
  have hadd_le : (F64.add a (F64.mul (F64.sub b a) r)).toRat ≤ b.toRat := by
    rw [F64Order.add_eq ha hm] at haddf ⊢
    exact F64Order.rnd_le hb hsumle haddf
  change F64.le (F64.add a (F64.mul (F64.sub b a) r)) b = true
  exact f64_le_of_finite_rat haddf hb hadd_le

end OpenProofs

def entries : List Entry := [
  /- The C core -/
  { id := "rand-genrand-in-bounds", pyFile := "Modules/_randommodule.c"
    pyFns := ["genrand_uint32"]
    statement := "From any valid state genrand_uint32 reads a slot below N after its refill test, keeps N words, and leaves 1 <= index <= N."
    source := "invariant: no out-of-bounds read", status := .proven
    prop := ``GenrandInBounds, thm := some ``genrandInBounds_proven },
  { id := "rand-genrand-twist-recurrence", pyFile := "Modules/_randommodule.c"
    pyFns := ["genrand_uint32"]
    statement := "The in-place refill loops compute the MT19937 recurrence on all N words, including the slots that read already-updated words."
    source := "Matsumoto and Nishimura's definition, as cited at _randommodule.c:3-5", status := .proven
    prop := ``TwistRecurrence, thm := some ``twistRecurrence_proven },
  { id := "rand-random-exact-rational", pyFile := "Modules/_randommodule.c"
    pyFns := ["_random_Random_random_impl"]
    statement := "random() is the exact rational (a*67108864+b)/2**53 from two consecutive words, with numerator below 2**53, in [0, 1)."
    source := "_randommodule.c:168-175; random() docstring", status := .proven
    prop := ``RandomIsExactRational, thm := some ``randomIsExactRational_proven },
  { id := "rand-init-genrand-recurrence", pyFile := "Modules/_randommodule.c"
    pyFns := ["init_genrand"]
    statement := "init_genrand writes mt[0] = s and mt[i] = 1812433253 * (mt[i-1] ^ (mt[i-1] >> 30)) + i for every i, and sets index = N."
    source := "_randommodule.c:195-214", status := .proven
    prop := ``InitGenrandRecurrence, thm := some ``initGenrandRecurrence_proven },
  { id := "rand-init-by-array-complete", pyFile := "Modules/_randommodule.c"
    pyFns := ["init_by_array"]
    statement := "init_by_array's result depends on the key alone, is valid with index = N, and has mt[0] = 0x80000000, so seeding never reaches the all-zero state."
    source := "_randommodule.c:243 comment", status := .proven
    prop := ``InitByArrayComplete, thm := some ``initByArrayComplete_proven },
  { id := "rand-seed-key-words", pyFile := "Modules/_randommodule.c"
    pyFns := ["random_seed"]
    statement := "Splitting a non-negative int into 32-bit words loses nothing: the key reads back as the int, has at least one word, and different ints give different keys."
    source := "Lib/random.py:137 'all bits are used'", status := .proven
    prop := ``SeedKeyWords, thm := some ``seedKeyWords_proven },
  { id := "rand-seed-arg-kinds", pyFile := "Modules/_randommodule.c"
    pyFns := ["random_seed"]
    statement := "random_seed uses abs(n) for an int and for an int subclass (without its __abs__), (size_t)hash(x) for anything else, and an unhashable object raises TypeError."
    source := "_randommodule.c:316-333", status := .proven
    prop := ``SeedArgKinds, thm := some ``seedArgKinds_proven },
  { id := "rand-seed-none", pyFile := "Modules/_randommodule.c"
    pyFns := ["random_seed", "random_seed_urandom", "random_seed_time_pid"]
    statement := "seed(None) uses the OS key when there is one, else the time-and-pid key, and either way gives a valid state; NULL behaves as None."
    source := "_randommodule.c:303-314", status := .proven
    prop := ``SeedNone, thm := some ``seedNone_proven },
  { id := "rand-seed-time-words", pyFile := "Modules/_randommodule.c"
    pyFns := ["random_seed_time_pid"]
    statement := "The two key words made from a PyTime_t, read back as an unsigned integer, equal the time modulo 2**64, for negative times too."
    source := "invariant: no bits of the clock are lost", status := .proven
    prop := ``TimeWordsExact, thm := some ``timeWordsExact_proven },
  { id := "rand-seed-independent-of-state", pyFile := "Modules/_randommodule.c"
    pyFns := ["random_seed", "_random_Random_seed_impl", "random_init_impl"]
    statement := "seed(x) on any instance and _random.Random(x) give the same state or the same exception: no old state survives."
    source := "bpo-42008, test_bug_42008", status := .proven
    prop := ``SeedIndependentOfState, thm := some ``seedIndependentOfState_proven },
  { id := "rand-new-instance-produces-randomness", pyFile := "Modules/_randommodule.c"
    pyFns := ["random_init_impl", "genrand_uint32"]
    statement := "However an instance is created, its stream contains a non-zero word."
    source := "Lib/random.py:103-115 (subclassing Random); behaviour before 3.11", status := .refuted
    prop := ``NewInstanceProducesRandomness, thm := some ``newInstanceProducesRandomness_refuted
    bug := some "corelibs-random-unseeded-subclass"
    notes := "tp_new does not seed since bpo-44260, so a subclass __init__ that skips super().__init__() stays on the all-zero fixed point: random() is 0.0 forever." },
  { id := "rand-c-state-round-trip", pyFile := "Modules/_randommodule.c"
    pyFns := ["_random_Random_getstate_impl", "_random_Random_setstate_impl"]
    statement := "getstate gives N+1 values in [0, 2**32), and setstate restores exactly the state it was read from, at any point of the stream."
    source := "getstate/setstate docstrings", status := .proven
    prop := ``CStateRoundTrip, thm := some ``cStateRoundTrip_proven },
  { id := "rand-c-setstate-validates", pyFile := "Modules/_randommodule.c"
    pyFns := ["_random_Random_setstate_impl"]
    statement := "Anything setstate accepts is a valid state with 0 <= index <= N whose words are the elements truncated to uint32_t; a non-tuple or a wrong size raises."
    source := "bpo-29960, _randommodule.c:463-487", status := .proven
    prop := ``CSetstateValidates, thm := some ``cSetstateValidates_proven
    notes := "Elements up to 2**64 - 1 are accepted and truncated: this describes the behaviour, it is not reported." },
  { id := "rand-getrandbits-bound", pyFile := "Modules/_randommodule.c"
    pyFns := ["_random_Random_getrandbits_impl"]
    statement := "getrandbits(k) < 2**k on all three paths, for every allocator."
    source := "getrandbits docstring: 'an int with k random bits'", status := .proven
    prop := ``GetrandbitsBound, thm := some ``getrandbitsBound_proven },
  { id := "rand-getrandbits-words", pyFile := "Modules/_randommodule.c"
    pyFns := ["_random_Random_getrandbits_impl"]
    statement := "For 0 < k < 2**64: the size check at :521 cannot fire, the k <= 32 fast path equals the word loop, a failed malloc raises MemoryError before any draw, and otherwise exactly (k-1)//32+1 words are used."
    source := "invariant: fast path agrees with slow path", status := .proven
    prop := ``GetrandbitsWords, thm := some ``getrandbitsWords_proven },
  { id := "rand-getrandbits-recursive", pyFile := "Modules/_randommodule.c"
    pyFns := ["_random_Random_getrandbits_impl"]
    statement := "getrandbits(k) for k > 32 is getrandbits(32) + 2**32 * getrandbits(k - 32) on the following state, and getrandbits(32*w) is the next w words, least significant first."
    source := "_randommodule.c:532-533", status := .proven
    prop := ``GetrandbitsRecursive, thm := some ``getrandbitsRecursive_proven },
  { id := "rand-getrandbits-arg-errors", pyFile := "Modules/_randommodule.c"
    pyFns := ["_random_Random_getrandbits_impl"]
    statement := "getrandbits raises ValueError for k < 0, OverflowError for k >= 2**64 and TypeError for a non-index, before any draw; a bool counts as 0 or 1 and k = 0 draws nothing."
    source := "Doc/library/random.rst getrandbits", status := .proven
    prop := ``GetrandbitsArgErrors, thm := some ``getrandbitsArgErrors_proven },
  { id := "rand-random-valid-generator", pyFile := "Lib/random.py"
    pyFns := ["_random_Random_random_impl", "_random_Random_getrandbits_impl"]
    statement := "Random meets the getrandbits contract for every allocator and random() advances the stream by exactly two words."
    source := "Lib/random.py:277-282", status := .proven
    prop := ``MtGenValid, thm := some ``mtGenValid_proven },

  /- `seed`, state and pickling -/
  { id := "rand-init-matches-seed", pyFile := "Lib/random.py"
    pyFns := ["Random.__init__", "Random.seed"]
    statement := "Random(x) gives the same object, or the same exception, as seed(x) on any existing instance."
    source := "Random.__init__ docstring", status := .proven
    prop := ``InitMatchesSeed, thm := some ``initMatchesSeed_proven },
  { id := "rand-seed-str-bytes-agree", pyFile := "Lib/random.py"
    pyFns := ["Random.seed"]
    statement := "Under version 2 a str seeds like its UTF-8 bytes, and bytes like the equal bytearray."
    source := "invariant: str vs bytes", status := .proven
    prop := ``SeedStrBytesAgree, thm := some ``seedStrBytesAgree_proven },
  { id := "rand-seed-v2-all-bits", pyFile := "Lib/random.py"
    pyFns := ["Random.seed"]
    statement := "The int built from a version 2 seed holds the seed in its upper bits and the 512-bit SHA-512 digest below them."
    source := "Lib/random.py:139 'all of the bits are used'", status := .proven
    prop := ``SeedV2AllBits, thm := some ``seedV2AllBits_proven },
  { id := "rand-seed-v1-hash", pyFile := "Lib/random.py"
    pyFns := ["Random.seed"]
    statement := "The version 1 hash is a non-negative 64-bit int, so the x == -1 branch is dead, and str and latin-1 bytes agree."
    source := "Lib/random.py:146-152", status := .proven
    prop := ``SeedV1Hash, thm := some ``seedV1Hash_proven },
  { id := "rand-seed-unsupported-type", pyFile := "Lib/random.py"
    pyFns := ["Random.seed"]
    statement := "Any other seed type raises the documented TypeError for every version, and changes nothing."
    source := "Random.seed docstring; Lib/random.py:169-171", status := .proven
    prop := ``SeedUnsupportedType, thm := some ``seedUnsupportedType_proven },
  { id := "rand-seed-all-or-nothing", pyFile := "Lib/random.py"
    pyFns := ["Random.seed"]
    statement := "seed clears gauss_next when it succeeds and changes nothing when it raises."
    source := "test_seed_when_randomness_source_not_found area; Lib/random.py:173-174", status := .proven
    prop := ``SeedAllOrNothing, thm := some ``seedAllOrNothing_proven },
  { id := "rand-state-round-trip", pyFile := "Lib/random.py"
    pyFns := ["Random.getstate", "Random.setstate"]
    statement := "setstate(getstate()) restores the object exactly from any object, at any point of the stream, including gauss_next."
    source := "Random.getstate docstring", status := .proven
    prop := ``StateRoundTrip, thm := some ``stateRoundTrip_proven },
  { id := "rand-setstate-keeps-core", pyFile := "Lib/random.py"
    pyFns := ["Random.setstate"]
    statement := "A setstate that raises leaves the generator state unchanged."
    source := "bpo-29960", status := .proven
    prop := ``SetstateFailureKeepsCore, thm := some ``setstateFailureKeepsCore_proven },
  { id := "rand-setstate-atomic", pyFile := "Lib/random.py"
    pyFns := ["Random.setstate"]
    statement := "A setstate that raises leaves the whole object unchanged, gauss_next included."
    source := "bpo-29960 (the C part was made atomic for this reason)", status := .refuted
    prop := ``SetstateAtomic, thm := some ``setstateAtomic_refuted
    bug := some "corelibs-random-setstate-gauss-next"
    notes := "Lib/random.py:184 assigns self.gauss_next while unpacking, before the C call validates the state." },
  { id := "rand-setstate-versions", pyFile := "Lib/random.py"
    pyFns := ["Random.setstate", "Random.__setstate__"]
    statement := "A version 2 state equals the version 3 state reduced modulo 2**32; another version raises ValueError naming it; a wrong length fails to unpack; __setstate__ is setstate."
    source := "Lib/random.py:186-200", status := .proven
    prop := ``SetstateVersions, thm := some ``setstateVersions_proven },
  { id := "rand-pickle-round-trip", pyFile := "Lib/random.py"
    pyFns := ["Random.__reduce__", "Random.__getstate__", "Random.__setstate__"]
    statement := "Unpickling what __reduce__ gives restores the object exactly, whatever entropy the fresh instance read."
    source := "pickle support, Lib/random.py:208-220", status := .proven
    prop := ``PickleRoundTrip, thm := some ``pickleRoundTrip_proven },

  /- Integers and sequences -/
  { id := "rand-randbelow-in-range", pyFile := "Lib/random.py"
    pyFns := ["Random._randbelow_with_getrandbits"]
    statement := "For every n > 0 and generator, _randbelow_with_getrandbits(n) returns a value in [0, n), and each draw is below 2*n."
    source := "docstring, Lib/random.py:246", status := .proven
    prop := ``RandbelowInRange, thm := some ``randbelowInRange_proven,
    notes := "Termination of the loop depends on the generator and is not claimed." },
  { id := "rand-randbelow-without-in-range", pyFile := "Lib/random.py"
    pyFns := ["Random._randbelow_without_getrandbits"]
    statement := "For 0 < n < 2**53, _randbelow_without_getrandbits(n) returns a value in [0, n)."
    source := "docstring, Lib/random.py:255", status := .proven
    prop := ``RandbelowWithoutInRange, thm := some ``randbelowWithoutInRange_proven },
  { id := "rand-randbytes-spec", pyFile := "Lib/random.py"
    pyFns := ["Random.randbytes"]
    statement := "randbytes(n) gives n bytes, which are getrandbits(8*n) little-endian from the same draw; to_bytes cannot overflow."
    source := "docstring; Doc/library/random.rst randbytes", status := .proven
    prop := ``RandbytesSpec, thm := some ``randbytesSpec_proven },
  { id := "rand-randrange-is-range-choice", pyFile := "Lib/random.py"
    pyFns := ["Random.randrange"]
    statement := "With L = len(range(a, b, c)): if L > 0, randrange(a, b, c) is one _randbelow(L) and range(a, b, c)[that]; if L = 0 it raises ValueError without a draw."
    source := "docstring, Lib/random.py:297", status := .proven
    prop := ``RandrangeIsRangeChoice, thm := some ``randrangeIsRangeChoice_proven },
  { id := "rand-randrange-bounds", pyFile := "Lib/random.py"
    pyFns := ["Random.randrange"]
    statement := "randrange(a) is in [0, a), and randrange(a, b, c) is a + k*c for a k >= 0 strictly before b in the direction of c, with c != 0."
    source := "docstring", status := .proven
    prop := ``RandrangeBounds, thm := some ``randrangeBounds_proven },
  { id := "rand-randrange-arg-errors", pyFile := "Lib/random.py"
    pyFns := ["Random.randrange"]
    statement := "A non-integer start, a step without stop, and randrange(a) with a <= 0 raise the source's exceptions before any draw."
    source := "Lib/random.py:304-312", status := .proven
    prop := ``RandrangeArgErrors, thm := some ``randrangeArgErrors_proven },
  { id := "rand-randint-spec", pyFile := "Lib/random.py"
    pyFns := ["Random.randint"]
    statement := "randint(a, b) equals randrange(a, b+1) for a <= b and lies in [a, b]; for b < a it raises ValueError without a draw."
    source := "Doc/library/random.rst randint", status := .proven
    prop := ``RandintSpec, thm := some ``randintSpec_proven },
  { id := "rand-choice-spec", pyFile := "Lib/random.py"
    pyFns := ["Random.choice"]
    statement := "choice on an empty sequence raises IndexError before any draw; otherwise the result is seq[j] for j in range, an element for a list."
    source := "docstring", status := .proven
    prop := ``ChoiceSpec, thm := some ``choiceSpec_proven },
  { id := "rand-shuffle-permutation", pyFile := "Lib/random.py"
    pyFns := ["Random.shuffle"]
    statement := "shuffle permutes the list; if _randbelow meets its contract and does not raise, shuffle cannot raise."
    source := "docstring", status := .proven
    prop := ``ShuffleSpec, thm := some ``shuffleSpec_proven },
  { id := "rand-shuffle-immutable", pyFile := "Lib/random.py"
    pyFns := ["Random.shuffle"]
    statement := "An immutable sequence of at least two items raises TypeError after one draw; a shorter one is left alone."
    source := "Lib/random.py:360-363", status := .proven
    prop := ``ShuffleImmutable, thm := some ``shuffleImmutable_proven },
  { id := "rand-sample-distinct-positions", pyFile := "Lib/random.py"
    pyFns := ["Random.sample"]
    statement := "sample(p, k) on a list returns k items from k distinct positions of p, in the pool branch and in the set branch."
    source := "docstring, Lib/random.py:366-376", status := .proven
    prop := ``SampleDistinctPositions, thm := some ``sampleDistinctPositions_proven },
  { id := "rand-sample-arg-errors", pyFile := "Lib/random.py"
    pyFns := ["Random.sample"]
    statement := "A non-sequence, k outside [0, n] and a wrong number of counts raise the source's exceptions before any draw."
    source := "Lib/random.py:418-436", status := .proven
    prop := ``SampleArgErrors, thm := some ``sampleArgErrors_proven },
  { id := "rand-sample-counts-equivalent", pyFile := "Lib/random.py"
    pyFns := ["Random.sample"]
    statement := "For non-negative counts, sample(p, k, counts=c) equals sample(expanded, k) with the same draws, value or exception."
    source := "docstring, Lib/random.py:378-385", status := .proven
    prop := ``SampleCountsEquivalent, thm := some ``sampleCountsEquivalent_proven },
  { id := "rand-sample-rejects-negative-counts", pyFile := "Lib/random.py"
    pyFns := ["Random.sample"]
    statement := "sample raises ValueError when a count is negative."
    source := "the message 'Counts must be non-negative', Lib/random.py:430", status := .refuted
    prop := ``SampleRejectsNegativeCounts, thm := some ``sampleRejectsNegativeCounts_refuted
    bug := some "corelibs-random-sample-negative-counts"
    notes := "Only the total is checked." },

  { id := "rand-choices-spec", pyFile := "Lib/random.py"
    pyFns := ["Random.choices"]
    statement := "choices returns k items (none for k <= 0), each population[j] for some j, using exactly k calls of random(), weighted or not; both weights and cum_weights, or a wrong number of them, raise before any draw."
    source := "docstring, Lib/random.py:461-465; Lib/random.py:483-486", status := .proven
    prop := ``ChoicesSpec, thm := some ``choicesSpec_proven },

  /- Distributions -/
  { id := "rand-one-draw", pyFile := "Lib/random.py"
    pyFns := ["Random.uniform", "Random.triangular", "Random.expovariate", "Random.paretovariate", "Random.weibullvariate"]
    statement := "uniform, triangular, expovariate, paretovariate and weibullvariate use exactly one random() on every path that returns."
    source := "Lib/random.py:277-282", status := .proven
    prop := ``OneDraw, thm := some ``oneDraw_proven },
  { id := "rand-gauss-draws", pyFile := "Lib/random.py"
    pyFns := ["Random.gauss"]
    statement := "gauss draws twice and stores a value when gauss_next is empty, and otherwise draws nothing and empties it."
    source := "Lib/random.py:584-593", status := .proven
    prop := ``GaussDraws, thm := some ``gaussDraws_proven },
  { id := "rand-rejection-draws", pyFile := "Lib/random.py"
    pyFns := ["Random.normalvariate", "Random.lognormvariate", "Random.vonmisesvariate", "Random.gammavariate", "Random.betavariate"]
    statement := "The rejection samplers use a whole number of random() calls of the shape the source fixes for each branch."
    source := "Lib/random.py:277-282", status := .proven
    prop := ``RejectionDraws, thm := some ``rejectionDraws_proven },
  { id := "rand-gamma-checks-first", pyFile := "Lib/random.py"
    pyFns := ["Random.gammavariate"]
    statement := "gammavariate with alpha <= 0 or beta <= 0 raises ValueError before any draw."
    source := "Doc/library/random.rst gammavariate", status := .proven
    prop := ``GammaChecksFirst, thm := some ``gammaChecksFirst_proven },
  { id := "rand-gamma-exits", pyFile := "Lib/random.py"
    pyFns := ["Random.gammavariate"]
    statement := "Over binary64, with any C library where exp(NaN) is NaN, every gammavariate call raises or leaves its loop for some sequence of draws."
    source := "invariant: no hang", status := .refuted
    prop := ``GammaExitsForSomeDraws, thm := some ``gammaExitsForSomeDraws_refuted
    bug := some "corelibs-random-nan-parameters"
    notes := "alpha = nan passes alpha <= 0.0 and no draw leaves the loop." },
  { id := "rand-vonmises-exits", pyFile := "Lib/random.py"
    pyFns := ["Random.vonmisesvariate"]
    statement := "Over binary64, with any C library where exp(NaN) is NaN, every vonmisesvariate call raises or leaves its loop for some sequence of draws."
    source := "invariant: no hang; python/cpython#61343", status := .refuted
    prop := ``VonmisesExitsForSomeDraws, thm := some ``vonmisesExitsForSomeDraws_refuted
    bug := some "corelibs-random-nan-parameters" },
  { id := "rand-binomial-edges", pyFile := "Lib/random.py"
    pyFns := ["Random.binomialvariate"]
    statement := "binomialvariate raises for n < 0, returns 0 and n without a draw for p == 0.0 and p == 1.0, draws once for n == 1, and uses a whole number of draws otherwise."
    source := "docstring, Lib/random.py:811-825", status := .proven
    prop := ``BinomialEdges, thm := some ``binomialEdges_proven },
  { id := "rand-binomial-rejects-nan", pyFile := "Lib/random.py"
    pyFns := ["Random.binomialvariate"]
    statement := "Over binary64, a NaN p raises the ValueError for p outside [0, 1]."
    source := "Lib/random.py:819", status := .refuted
    prop := ``BinomialRejectsNaN, thm := some ``binomialRejectsNaN_refuted
    bug := some "corelibs-random-nan-parameters"
    notes := "AssertionError for n != 1, the value 0 for n == 1." },

  /- `SystemRandom`, subclasses, the command line -/
  { id := "rand-sysrandom-getrandbits", pyFile := "Lib/random.py"
    pyFns := ["SystemRandom.getrandbits"]
    statement := "SystemRandom.getrandbits(k) < 2**k and k < 0 raises ValueError, so SystemRandom is a valid core generator."
    source := "docstring, Lib/random.py:911", status := .proven
    prop := ``SysGetrandbitsBound, thm := some ``sysGetrandbitsBound_proven },
  { id := "rand-init-subclass-pick", pyFile := "Lib/random.py"
    pyFns := ["Random.__init_subclass__"]
    statement := "The first class in the MRO defining one of _randbelow, getrandbits, random decides, in that order within a class; an MRO containing Random always gets an answer."
    source := "docstring, Lib/random.py:226-231", status := .proven
    prop := ``InitSubclassPick, thm := some ``initSubclassPick_proven },
  { id := "rand-main-positional-matches-option", pyFile := "Lib/random.py"
    pyFns := ["main"]
    statement := "python -m random N behaves as python -m random --integer N for every integer N."
    source := "help text, Lib/random.py:1041 'integer: same as `--integer`'", status := .refuted
    prop := ``MainPositionalMatchesOption, thm := some ``mainPositionalMatchesOption_refuted
    bug := some "corelibs-random-cli-positional-int-fallback"
    notes := "N < 1: the except ValueError meant for int(val) also catches randint's, and float(val) runs on the int." },
  { id := "rand-main-positional-positive", pyFile := "Lib/random.py"
    pyFns := ["main"]
    statement := "For N >= 1 the positional form and --integer are the same call, with a result in [1, N]."
    source := "help text, narrowed as the refuted entry shows", status := .proven
    prop := ``MainPositionalPositive, thm := some ``mainPositionalPositive_proven },
  { id := "rand-main-choices", pyFile := "Lib/random.py"
    pyFns := ["main"]
    statement := "--choice picks from its list, and with no argument main returns the help text."
    source := "Doc/library/random.rst, command-line usage", status := .proven
    prop := ``MainChoices, thm := some ``mainChoices_proven },

  /- Exact results, over binary64 where floats are involved (DistFormula, ExactStream, SeedExact, SystemF64) -/
  { id := "rand-seed-reaches", pyFile := "Lib/random.py"
    pyFns := ["Random.seed"]
    statement := "seed(a, version) hands super().seed exactly: None, the int, an int subclass, a hashed float, the v1 string hash for str/bytes with version 1, int.from_bytes(b + sha512(b).digest()) for str (UTF-8)/bytes/bytearray with version 2, the hashed str/bytes or the unhashable bytearray for other versions, TypeError for other types; then the C state and gauss_next = None, or nothing changed on an exception."
    source := "Random.seed docstring; Lib/random.py:146-174", status := .proven
    prop := ``SeedReaches, thm := some ``seedReaches_proven },
  { id := "rand-dunder-state-round-trip", pyFile := "Lib/random.py"
    pyFns := ["Random.__getstate__", "Random.__setstate__"]
    statement := "__getstate__ is getstate, and __setstate__(__getstate__()) restores the object exactly, gauss_next included, whatever the target held."
    source := "Lib/random.py:213-217", status := .proven
    prop := ``DunderStateRoundTrip, thm := some ``dunderStateRoundTrip_proven },
  { id := "rand-randbelow-with-exact", pyFile := "Lib/random.py"
    pyFns := ["Random._randbelow_with_getrandbits"]
    statement := "_randbelow_with_getrandbits(n) returns the first value below n among the calls getrandbits(n.bit_length()), after exactly the calls up to it, and propagates the first exception."
    source := "Lib/random.py:245-252", status := .proven
    prop := ``RandbelowWithExact, thm := some ``randbelowWithExact_proven },
  { id := "rand-randbelow-without-exact", pyFile := "Lib/random.py"
    pyFns := ["Random._randbelow_without_getrandbits"]
    statement := "Over binary64: for 0 < n < 2**53 the result is floor(u * 2**53) % n for the first random() value u below (2**53 - 2**53 % n) / 2**53; for n >= 2**53 it first issues the UserWarning (raising it before any draw under an error filter), then floor(u * float(n)) after one draw."
    source := "Lib/random.py:254-272", status := .proven
    prop := ``RandbelowWithoutExact, thm := some ``randbelowWithoutExact_proven },
  { id := "rand-choice-exact", pyFile := "Lib/random.py"
    pyFns := ["Random.choice"]
    statement := "choice(seq) is seq[_randbelow(len(seq))]: IndexError before any draw when empty, else exactly one _randbelow(len(seq)) and that item, with every exception propagated."
    source := "Lib/random.py:347-354", status := .proven
    prop := ``ChoiceExact, thm := some ``choiceExact_proven },
  { id := "rand-shuffle-exact", pyFile := "Lib/random.py"
    pyFns := ["Random.shuffle"]
    statement := "shuffle performs exactly the Fisher-Yates steps: for i from len(x)-1 down to 1, one _randbelow(i+1) = j and the swap of x[i] and x[j]."
    source := "Lib/random.py:356-363", status := .proven
    prop := ``ShuffleExact, thm := some ``shuffleExact_proven },
  { id := "rand-sample-exact", pyFile := "Lib/random.py"
    pyFns := ["Random.sample"]
    statement := "sample picks the pool branch when n <= setsize; a pool step calls _randbelow(n - i), takes pool[j] and moves pool[n-i-1] to slot j; a set step redraws _randbelow(n) until the index is new and takes population[j]."
    source := "Lib/random.py:438-458", status := .proven
    prop := ``SampleExact, thm := some ``sampleExact_proven },
  { id := "rand-choices-exact", pyFile := "Lib/random.py"
    pyFns := ["Random.choices"]
    statement := "Over binary64: each unweighted item is population[floor(random() * (float(n) + 0.0))], each weighted item population[bisect(cum_weights, random() * total, 0, n - 1)], one draw per item; weights are accumulated, and total = cum_weights[-1] + 0.0 must be > 0 and finite."
    source := "Lib/random.py:466-495", status := .proven
    prop := ``ChoicesExact, thm := some ``choicesExact_proven },
  { id := "rand-uniform-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.uniform"]
    statement := "Over binary64, uniform(a, b) is a + (b - a) * random() after one draw, and for finite a <= b with b - a finite and random() in [0, 1) it is >= a."
    source := "docstring, Lib/random.py:501-509", status := .proven
    prop := ``UniformF64, thm := some ``uniformF64_proven },
  { id := "rand-triangular-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.triangular"]
    statement := "Over binary64, triangular after one draw u: c = 0.5 or (mode - low) / (high - low), low when high - low == 0, then the swap for u > c and low + (high - low) * sqrt(u * c)."
    source := "Lib/random.py:524-534", status := .proven
    prop := ``TriangularF64, thm := some ``triangularF64_proven },
  { id := "rand-normal-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.normalvariate", "Random.lognormvariate"]
    statement := "Over binary64, each round of normalvariate draws u1, r2, takes z = NV_MAGICCONST * (u1 - 0.5) / (1 - r2) and accepts when z*z/4 <= -log(1 - r2); the result is mu + z * sigma, and lognormvariate is exp of it on the same draws."
    source := "Lib/random.py:548-555, :603", status := .proven
    prop := ``NormalvariateF64, thm := some ``normalvariateF64_proven },
  { id := "rand-gauss-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.gauss"]
    statement := "Over binary64, gauss with an empty cache draws u1, u2, returns mu + cos(u1*TWOPI) * sqrt(-2 log(1 - u2)) * sigma and caches sin(u1*TWOPI) * sqrt(-2 log(1 - u2)); with a cached z it returns mu + z * sigma without a draw and empties the cache."
    source := "Lib/random.py:584-593", status := .proven
    prop := ``GaussF64, thm := some ``gaussF64_proven },
  { id := "rand-expovariate-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.expovariate"]
    statement := "Over binary64, expovariate(lambd) is -log(1.0 - random()) / lambd after one draw, ZeroDivisionError for a zero lambd."
    source := "Lib/random.py:623", status := .proven
    prop := ``ExpovariateF64, thm := some ``expovariateF64_proven },
  { id := "rand-expovariate-nonneg", pyFile := "Lib/random.py"
    pyFns := ["Random.expovariate"]
    statement := "Over binary64, for lambd > 0 and random() in [0, 1), expovariate raises nothing and returns a value >= 0, given a C log that is finite and <= 0 on (0, 1]."
    source := "docstring, Lib/random.py:610-612", status := .proven
    prop := ``ExpovariateNonneg, thm := some ``expovariateNonneg_proven },
  { id := "rand-vonmises-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.vonmisesvariate"]
    statement := "Over binary64, vonmisesvariate is TWOPI * random() for kappa <= 1e-6; otherwise each round draws u1, u2 and accepts z = cos(pi*u1) by u2 < 1 - d*d or u2 <= (1 - d) * exp(d), d = z / (r + z), and the result is (mu +- acos((q + z) / (1 + q*z))) % TWOPI by a third draw."
    source := "Lib/random.py:642-665", status := .proven
    prop := ``VonmisesF64, thm := some ``vonmisesF64_proven },
  { id := "rand-gamma-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.gammavariate"]
    statement := "Over binary64, gammavariate raises before any draw for alpha <= 0 or beta <= 0, is -log(1 - random()) * beta for alpha == 1, and beta times Cheng's loop (alpha > 1, ainv = sqrt(2 alpha - 1)) or the GS loop (alpha < 1)."
    source := "Lib/random.py:687-734", status := .proven
    prop := ``GammaF64, thm := some ``gammaF64_proven },
  { id := "rand-gamma-loops-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.gammavariate"]
    statement := "Over binary64, one round of Cheng's loop and of the GS loop: the draws, the candidate x and the acceptance tests of Lib/random.py:701-711 and :720-733."
    source := "Lib/random.py:701-733", status := .proven
    prop := ``GammaLoopsF64, thm := some ``gammaLoopsF64_proven },
  { id := "rand-beta-pareto-weibull-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.betavariate", "Random.paretovariate", "Random.weibullvariate"]
    statement := "Over binary64, betavariate is y / (y + gammavariate(beta, 1)) with y = gammavariate(alpha, 1), or 0.0 for y == 0; paretovariate is (1 - random()) ** (-1 / alpha); weibullvariate is alpha * (-log(1 - random())) ** (1 / beta)."
    source := "Lib/random.py:763-784", status := .proven
    prop := ``BetaParetoWeibullF64, thm := some ``betaParetoWeibullF64_proven },
  { id := "rand-binomial-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.binomialvariate"]
    statement := "Over binary64, for n >= 0 and 0 < p < 1: random() < p for n == 1, n - binomialvariate(n, 1 - p) for p > 0.5, the BG loop with c = log2(1 - p) for n*p < 10, else the BTRS loop with spq, b, a, c, vr as in the source."
    source := "Lib/random.py:824-857", status := .proven
    prop := ``BinomialF64, thm := some ``binomialF64_proven },
  { id := "rand-binomial-loops-f64", pyFile := "Lib/random.py"
    pyFns := ["Random.binomialvariate"]
    statement := "Over binary64, one round of the BG loop (retry on ValueError, return x once y > n) and of the BTRS loop (retry on ZeroDivisionError or k outside [0, n], quick accept, the cached setup and the lgamma test)."
    source := "Lib/random.py:840-890", status := .proven
    prop := ``BinomialLoopsF64, thm := some ``binomialLoopsF64_proven },
  { id := "rand-lognorm-nonneg", pyFile := "Lib/random.py"
    pyFns := ["Random.lognormvariate"]
    statement := "Over binary64, with a C exp that is never NaN or negative on a non-NaN argument: when normalvariate gives a non-NaN x, lognormvariate gives exp(x) >= 0 on the same draws, or OverflowError('math range error')."
    source := "docstring, Lib/random.py:596-603", status := .proven
    prop := ``LognormNonneg, thm := some ``lognormNonneg_proven },
  { id := "rand-pareto-ge-one", pyFile := "Lib/random.py"
    pyFns := ["Random.paretovariate"]
    statement := "Over binary64, with a C pow that is +inf or >= 1 for 0 < x < 1, y < 0: for every alpha > 0 (inf included) and random() in [0, 1), paretovariate returns a value >= 1.0 or raises the OverflowError of **, after one draw."
    source := "Pareto distribution support [1, inf), Lib/random.py:768-773", status := .proven
    prop := ``ParetoGeOne, thm := some ``paretoGeOne_proven },
  { id := "rand-weibull-nonneg", pyFile := "Lib/random.py"
    pyFns := ["Random.weibullvariate"]
    statement := "Over binary64, with a C log <= 0 on (0, 1] and a C pow >= +0 for positive arguments: for finite alpha > 0, beta > 0 (inf included) and random() in [0, 1), weibullvariate returns a value >= 0.0 or raises the OverflowError of **, after one draw."
    source := "Weibull distribution support [0, inf), Lib/random.py:775-784", status := .proven
    prop := ``WeibullNonneg, thm := some ``weibullNonneg_proven },
  { id := "rand-beta-exits", pyFile := "Lib/random.py"
    pyFns := ["Random.betavariate"]
    statement := "Over binary64, with any C library where exp(NaN) is NaN, every betavariate call raises or returns for some sequence of draws."
    source := "invariant: no hang", status := .refuted
    prop := ``BetaExitsForSomeDraws, thm := some ``betaExitsForSomeDraws_refuted
    bug := some "corelibs-random-nan-parameters"
    notes := "alpha = nan hangs in the first gammavariate; beta = nan in the second (betavariate_nan_beta_f64)." },
  { id := "rand-sysrandom-random-exact", pyFile := "Lib/random.py"
    pyFns := ["SystemRandom.random"]
    statement := "SystemRandom.random() reads exactly os.urandom(7) and returns the exact (int.from_bytes(b) >> 3) / 2**53, with numerator below 2**53; an os.urandom failure propagates."
    source := "docstring, Lib/random.py:906-908", status := .proven
    prop := ``SysRandomExact, thm := some ``sysRandomExact_proven },
  { id := "rand-sysrandom-getrandbits-exact", pyFile := "Lib/random.py"
    pyFns := ["SystemRandom.getrandbits"]
    statement := "SystemRandom.getrandbits(k): negative int or float k raises ValueError before any read; int k >= 0 reads (k+7)//8 bytes and returns int.from_bytes(b) >> (numbytes*8 - k) < 2**k; a float k >= 0 or NaN raises TypeError."
    source := "docstring, Lib/random.py:910-916", status := .proven
    prop := ``SysGetrandbitsExact, thm := some ``sysGetrandbitsExact_proven },
  { id := "rand-sysrandom-randbytes-exact", pyFile := "Lib/random.py"
    pyFns := ["SystemRandom.randbytes"]
    statement := "SystemRandom.randbytes(n) is os.urandom(n): the bytes it returns for 0 <= n <= sys.maxsize, ValueError for negative n, OverflowError past Py_ssize_t, TypeError for a non-integer."
    source := "comment, Lib/random.py:920-921", status := .proven
    prop := ``SysRandbytesExact, thm := some ``sysRandbytesExact_proven },
  { id := "rand-init-subclass-chains", pyFile := "Lib/random.py"
    pyFns := ["Random.__init_subclass__"]
    statement := "Random.__init_subclass__ passes control and the class keywords on: class creation runs the same later hooks, and the same TypeError for stray keywords, as without it."
    source := "Doc/reference/datamodel.rst, Customizing class creation", status := .refuted
    prop := ``InitSubclassChains, thm := some ``initSubclassChains_refuted
    bug := some "corelibs-random-init-subclass-super"
    notes := "No super().__init_subclass__(**kwargs): a mixin hook after Random never runs, and class keywords are swallowed." },
  { id := "rand-init-subclass-stops", pyFile := "Lib/random.py"
    pyFns := ["Random.__init_subclass__"]
    statement := "The hooks before Random's in the MRO run, Random's assigns _randbelow by the MRO loop, and nothing after it runs, whatever the keywords."
    source := "Lib/random.py:225-243", status := .proven
    prop := ``InitSubclassStops, thm := some ``initSubclassStops_proven },
  { id := "rand-main-test", pyFile := "Lib/random.py"
    pyFns := ["main"]
    statement := "main --test N raises StatisticsError for N < 2: before any draw for N <= 0, after one random() for N = 1; for N >= 2 it runs the rest of _test and returns ''."
    source := "Lib/random.py:1060-1062, :971-988", status := .proven
    prop := ``MainTest, thm := some ``mainTest_proven },

  /- Float values still open, over binary64 -/
  { id := "rand-randbelow-without-huge", pyFile := "Lib/random.py"
    pyFns := ["Random._randbelow_without_getrandbits"]
    statement := "For n >= 2**53, floor(random() * n) is below n."
    source := "docstring, Lib/random.py:255", status := .proven
    prop := ``RandbelowWithoutHuge, thm := some ``randbelowWithoutHuge_proven
    notes := "Needs a bound on the rounding of random() * float(n) near n." },
  { id := "rand-choices-index-in-range", pyFile := "Lib/random.py"
    pyFns := ["Random.choices"]
    statement := "choices on a non-empty population never raises IndexError: floor(random() * n) < n and the bisect result is at most n - 1."
    source := "Doc/library/random.rst choices", status := .proven
    prop := ``ChoicesIndexInRange, thm := some ``choicesIndexInRange_proven
    notes := "Needs a bound on the rounding of random() * n near n. The exact part is rand-choices-exact." },
  { id := "rand-uniform-range", pyFile := "Lib/random.py"
    pyFns := ["Random.uniform"]
    statement := "uniform(a, b) lies between a and b, up to rounding, for finite a and b whose difference does not overflow."
    source := "docstring, Lib/random.py:501", status := .proven
    prop := ``UniformInRange, thm := some ``uniformInRange_proven
    notes := "The lower half is proven in rand-uniform-f64; the upper half needs fl(a + fl(fl(b - a) * u)) <= b. python/cpython#134668 records the overflow case as not worth changing." },
  { id := "rand-binomial-range", pyFile := "Lib/random.py"
    pyFns := ["Random.binomialvariate"]
    statement := "binomialvariate(n, p) lies in [0, n] for valid arguments."
    source := "docstring, Lib/random.py:797-799", status := .refuted
    prop := ``BinomialInRange, thm := some ``binomialInRange_refuted
    bug := some "rand-binomial-unconstrained-libm"
    notes := "Refuted by badBinomLibm/badBinomGen (binomialInRange_refuted in Rand/OpenProps.lean): unconstrained ∀ [RandLibm] lets log2 return values producing binomialvariate = 3 > n = 2." }
]

end PyLean.CoreLibs.Rand
