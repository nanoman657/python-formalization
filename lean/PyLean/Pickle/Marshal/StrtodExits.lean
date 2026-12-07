import PyLean.Binary64.StrtodProps
import PyLean.Binary64.OpenProps

/-!
# Two exits of `_Py_dg_strtod` agree with `ofRat`

`StrtodCorrectlyRounded` is open. This file settles the two regimes that need no correction
loop: the decimal is so large that `scaleUp` throws `ovfl` (dtoa.c:1634-1635), and so small that
`scaleDown` throws `undfl` (dtoa.c:1668-1669). In both the model returns a constant, and the
exact value rounds to that constant:

* `strtodAbs_ovfl_correct`: `336 ≤ p.e + p.nd` (first significant digit nonzero).
* `strtodAbs_undfl_correct`: `p.e + p.nd ≤ -512` (digits below 10, first nonzero).

The hypotheses on the digits (`hz`, `hd`) are what `strtodParse` guarantees; they are not yet
derived from it here. The window `-512 < p.e + p.nd < 336`, which holds every ordinary input,
still needs the correction loop, `bigcomp` and the borderline overflow check, and is not proven.
-/

namespace PyLean.Binary64
open F64

/-- A positive rational at or past the overflow limit rounds to `+inf`. -/
theorem ofRat_huge {q : Rat} (h0 : 0 < q) (h : overflowLimit ≤ q) : ofRat q = inf false := by
  have hq : q ≠ 0 := Rat.ne_of_gt h0
  have hnl : ¬ q < 0 := Rat.not_lt.2 (Rat.le_of_lt h0)
  rcases ofRat_cases hq with ⟨_, hinf⟩ | ⟨m, e, hdec, _⟩
  · simpa [hnl] using hinf
  · exfalso
    have hi := (ofRat_isInf q).2 (by rw [abs_eq_ite]; simpa [hnl] using h)
    rw [isInf_false_of_finite hdec.finite] at hi
    cases hi

/-- A positive rational below half the least subnormal rounds to `+0`. -/
theorem ofRat_tiny {q : Rat} (h0 : 0 < q) (h : 2 * q < pw (-1074)) : ofRat q = zero false := by
  have hq : q ≠ 0 := Rat.ne_of_gt h0
  have hnl : ¬ q < 0 := Rat.not_lt.2 (Rat.le_of_lt h0)
  have hsm : q < overflowLimit := by
    have h1 : pw (-1074) ≤ pw 970 := pw_le (by omega)
    have h2 : (1 : Rat) ≤ ((2 ^ 54 - 1 : Nat) : Rat) := by
      have : (1 : Nat) ≤ 2 ^ 54 - 1 := by decide
      exact_mod_cast this
    have h3 := overflowLimit_pos
    have h4 : pw 970 ≤ overflowLimit := by
      unfold overflowLimit
      have := pw_pos 970
      grind
    grind
  have hfin : (ofRat q).isFinite = true := (ofRat_isFinite q).2 (by rw [abs_eq_ite]; simpa [hnl] using hsm)
  rcases ofRat_cases hq with ⟨hge, _⟩ | ⟨m, e, hdec, _⟩
  · exfalso
    simp only [hnl, ↓reduceIte] at hge
    grind
  · have hsign : (ofRat q).sign = false := by simpa [hnl] using hdec.sign
    have hz : (ofRat q).isZero = true := by
      refine Classical.byContradiction fun hnz => ?_
      have hnz' : (ofRat q).isZero = false := by simpa using hnz
      have hm := mant_pos_of_not_zero hnz'
      have hl := lsbExp_ge (ofRat q)
      have hv : pw (-1074) ≤ (ofRat q).toRat := by
        rw [toRat_of_finite hfin, hsign]
        simp only [Bool.false_eq_true, ↓reduceIte]
        have h1 : pw (-1074) ≤ pw (ofRat q).lsbExp := pw_le hl
        have h2 : (1 : Rat) ≤ ((ofRat q).mant : Rat) := by exact_mod_cast hm
        have h3 := pw_pos (ofRat q).lsbExp
        have h4 := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt h3)
        rw [Rat.one_mul] at h4
        exact Rat.le_trans h1 h4
      have hn := ofRat_nearest q hfin (y := zero false) (zero_isFinite false)
      rw [zero_toRat] at hn
      generalize pw (-1074) = W at *
      generalize (ofRat q).toRat = T at *
      have hlt : q - T < 0 := by grind
      have e0 : q - 0 = q := by grind
      rw [e0] at hn
      rw [abs_eq_ite] at hn
      simp only [hlt, ↓reduceIte] at hn
      have hqa : Rat.abs q = q := by rw [abs_eq_ite]; simp [hnl]
      rw [hqa] at hn
      grind
    have e1 := (isZero_eq _).1 hz
    have e2 := (isZero_eq _).1 (zero_isZero false)
    exact eq_of_fields (by rw [hsign, zero_sign]) (by rw [e1.1, e2.1]) (by rw [e1.2, e2.2])

theorem fold_hi (f : Nat → Nat) : ∀ n, (∀ i < n, f i < 10) →
    (List.range n).foldl (fun acc i => 10 * acc + f i) 0 < 10 ^ n
  | 0, _ => by simp
  | n+1, h => by
    have ih := fold_hi f n (fun i hi => h i (by omega))
    have hn := h n (by omega)
    rw [List.range_succ, List.foldl_append]
    simp only [List.foldl_cons, List.foldl_nil]
    rw [Nat.pow_succ]; omega

theorem fold_lo (f : Nat → Nat) (h0 : 1 ≤ f 0) : ∀ n, 1 ≤ n →
    10 ^ (n - 1) ≤ (List.range n).foldl (fun acc i => 10 * acc + f i) 0
  | 0, h => by omega
  | 1, _ => by simpa [List.range_succ] using h0
  | n+2, _ => by
    have ih := fold_lo f h0 (n + 1) (by omega)
    rw [List.range_succ (n := n + 1), List.foldl_append]
    simp only [List.foldl_cons, List.foldl_nil]
    have : 10 ^ (n + 2 - 1) = 10 * 10 ^ (n + 1 - 1) := by
      rw [show n + 2 - 1 = (n + 1 - 1) + 1 by omega, Nat.pow_succ]; omega
    omega

theorem scaleUp_ovfl (rv : F64) (e1 : Nat) (h : 320 ≤ e1) : scaleUp rv e1 = .error .ovfl := by
  have hm : e1 &&& 15 = e1 % 16 := by simpa using Nat.and_two_pow_sub_one_eq_mod e1 4
  have h1 : (e1 - (e1 &&& 15) == 0) = false := by simp; omega
  have h2 : 308 < e1 - (e1 &&& 15) := by omega
  simp [scaleUp, h1, h2]
  first | done | rfl

theorem scaleDown_undfl (rv : F64) (e0 : Nat) (h : 512 ≤ e0) : scaleDown rv e0 = .error .undfl := by
  have h1 : (e0 / 16 == 0) = false := by simp; omega
  have h2 : 32 ≤ e0 / 16 := by omega
  simp [scaleDown, h1, h2]
  first | done | rfl

theorem strtodFast_none_of (rv : F64) (nd : Nat) (e : Int) (h : 15 < nd ∨ 37 < e ∨ e < -22) :
    strtodFast rv nd e = none := by
  unfold strtodFast
  by_cases hnd : nd ≤ 15
  · have h0 : ¬ (e == 0) = true := by simp; omega
    rcases h with h | h | h
    · omega
    · have h1 : ¬ e ≤ 22 + ((15 - nd : Nat) : Int) := by omega
      have h3 : 0 < e := by omega
      have h4 : ¬ e ≤ 22 := by omega
      simp [hnd, h0, h3, h4, h1]
    · have h2 : ¬ -22 ≤ e := by omega
      have h3 : ¬ 0 < e := by omega
      simp [hnd, h0, h3, h2]
  · simp [hnd]

theorem strtodAbs_ovfl (s : List Nat) (p : Parsed) (hnd : p.nd ≠ 0)
    (hbig : 336 ≤ p.e + (p.nd : Int)) : strtodAbs s p = some (F64.inf false, true) := by
  unfold strtodAbs
  have hn0 : (p.nd == 0) = false := by simpa using hnd
  simp only [hn0, Bool.false_eq_true, ↓reduceIte]
  generalize stripZeros s p.s0 p.nd0 p.nd = i0
  have hc : 15 < i0 ∨ 37 < p.e + ((p.nd : Int) - i0) ∨ p.e + ((p.nd : Int) - i0) < -22 := by omega
  rw [strtodFast_none_of _ i0 (p.e + ((p.nd : Int) - i0)) hc]
  have hpos : 0 < p.e + ((p.nd : Int) - i0) + ((i0 : Int) - ((min i0 16 : Nat) : Int)) := by omega
  have hge : 320 ≤ (p.e + ((p.nd : Int) - i0) + ((i0 : Int) - ((min i0 16 : Nat) : Int))).toNat := by omega
  simp only [hpos, ↓reduceIte, scaleUp_ovfl _ _ hge]
  first | done | rfl

theorem strtodAbs_undfl (s : List Nat) (p : Parsed) (hnd : p.nd ≠ 0)
    (hsmall : p.e + (p.nd : Int) ≤ -512) : strtodAbs s p = some (d0, false) := by
  unfold strtodAbs
  have hn0 : (p.nd == 0) = false := by simpa using hnd
  simp only [hn0, Bool.false_eq_true, ↓reduceIte]
  generalize stripZeros s p.s0 p.nd0 p.nd = i0
  have hc : 15 < i0 ∨ 37 < p.e + ((p.nd : Int) - i0) ∨ p.e + ((p.nd : Int) - i0) < -22 := by omega
  rw [strtodFast_none_of _ i0 (p.e + ((p.nd : Int) - i0)) hc]
  have hpos : ¬ 0 < p.e + ((p.nd : Int) - i0) + ((i0 : Int) - ((min i0 16 : Nat) : Int)) := by omega
  have hneg : p.e + ((p.nd : Int) - i0) + ((i0 : Int) - ((min i0 16 : Nat) : Int)) < 0 := by omega
  have hge : 512 ≤ (-(p.e + ((p.nd : Int) - i0) + ((i0 : Int) - ((min i0 16 : Nat) : Int)))).toNat := by omega
  simp only [hpos, hneg, ↓reduceIte, scaleDown_undfl _ _ hge]
  first | done | rfl

theorem rat_tiny_of (A D : Nat) (hD : 0 < D) (h : A * 2 ^ 1074 < D) :
    (A : Rat) / (D : Rat) < pw (-1074) := by
  have hDp : (0 : Rat) < (D : Rat) := by exact_mod_cast hD
  have hT : (0 : Rat) < ((2 ^ 1074 : Nat) : Rat) := by exact_mod_cast Nat.two_pow_pos 1074
  have hw : pw (-1074) = (((2 ^ 1074 : Nat)) : Rat)⁻¹ := by
    have h1 := pw_neg 1074
    have e : pw 1074 = ((2 ^ 1074 : Nat) : Rat) := by simpa using pw_natCast 1074
    rw [e] at h1
    exact h1
  have h' : (A : Rat) * ((2 ^ 1074 : Nat) : Rat) < (D : Rat) := by exact_mod_cast h
  rw [hw, Rat.div_lt_iff hDp]
  have hi : ((2 ^ 1074 : Nat) : Rat)⁻¹ * ((2 ^ 1074 : Nat) : Rat) = 1 := Rat.inv_mul_cancel _ (Rat.ne_of_gt hT)
  have hiT : (0 : Rat) < ((2 ^ 1074 : Nat) : Rat)⁻¹ := Rat.inv_pos.2 hT
  have := Rat.mul_lt_mul_of_pos_left h' hiT
  generalize ((2 ^ 1074 : Nat) : Rat)⁻¹ = c at *
  generalize ((2 ^ 1074 : Nat) : Rat) = T at *
  have e : c * ((A : Rat) * T) = A := by
    rw [← Rat.mul_assoc, Rat.mul_comm c (A : Rat), Rat.mul_assoc, hi, Rat.mul_one]
  rw [e] at this
  exact this

theorem rat_huge_of (K L N : Nat) (h : L * K < N) (hK : 0 < K) :
    ((L : Nat) : Rat) < (N : Rat) / (K : Rat) := by
  have hKp : (0 : Rat) < (K : Rat) := by exact_mod_cast hK
  rw [Rat.lt_div_iff hKp]
  exact_mod_cast h


theorem overflowLimit_nat : overflowLimit = (((2 ^ 54 - 1) * 2 ^ 970 : Nat) : Rat) := by
  unfold overflowLimit
  have e : pw 970 = ((2 ^ 970 : Nat) : Rat) := by simpa using pw_natCast 970
  rw [e]
  exact_mod_cast rfl

theorem lim_lt_pow : (2 ^ 54 - 1) * 2 ^ 970 < 10 ^ 335 := by decide +kernel

theorem parsedValue_huge (s : List Nat) (p : Parsed) (hnd : 0 < p.nd)
    (hz : 1 ≤ sigDig s p.s0 p.nd0 0) (hbig : 336 ≤ p.e + (p.nd : Int)) :
    overflowLimit ≤ parsedValue s p := by
  have hN := fold_lo (fun i => sigDig s p.s0 p.nd0 i) hz p.nd hnd
  unfold parsedValue
  generalize (List.range p.nd).foldl (fun acc i => 10 * acc + sigDig s p.s0 p.nd0 i) 0 = N at *
  rw [overflowLimit_nat]
  by_cases he : 0 ≤ p.e
  · simp only [he, ↓reduceIte]
    apply Rat.le_of_lt
    have h1 : 10 ^ 335 ≤ 10 ^ (p.nd - 1) * 10 ^ p.e.toNat := by
      rw [← Nat.pow_add]; exact Nat.pow_le_pow_right (by omega) (by omega)
    have h2 : 10 ^ (p.nd - 1) * 10 ^ p.e.toNat ≤ N * 10 ^ p.e.toNat := Nat.mul_le_mul_right _ hN
    have : (2 ^ 54 - 1) * 2 ^ 970 < N * 10 ^ p.e.toNat := Nat.lt_of_lt_of_le lim_lt_pow (Nat.le_trans h1 h2)
    exact_mod_cast this
  · simp only [he, ↓reduceIte]
    rw [Rat.mkRat_eq_div]
    apply Rat.le_of_lt
    have hK : 0 < 10 ^ (-p.e).toNat := Nat.pow_pos (by omega)
    have := rat_huge_of (10 ^ (-p.e).toNat) ((2 ^ 54 - 1) * 2 ^ 970) N ?_ hK
    · exact_mod_cast this
    · have h1 : 10 ^ (p.nd - 1) = 10 ^ (-p.e).toNat * 10 ^ (p.nd - 1 - (-p.e).toNat) := by
        rw [← Nat.pow_add]; congr 1; omega
      have h2 : 10 ^ 335 ≤ 10 ^ (p.nd - 1 - (-p.e).toNat) := Nat.pow_le_pow_right (by omega) (by omega)
      have h3 : (2 ^ 54 - 1) * 2 ^ 970 * 10 ^ (-p.e).toNat < 10 ^ 335 * 10 ^ (-p.e).toNat :=
        Nat.mul_lt_mul_of_pos_right lim_lt_pow hK
      have h4 : 10 ^ 335 * 10 ^ (-p.e).toNat ≤ 10 ^ (p.nd - 1 - (-p.e).toNat) * 10 ^ (-p.e).toNat :=
        Nat.mul_le_mul_right _ h2
      rw [Nat.mul_comm (10 ^ (p.nd - 1 - (-p.e).toNat))] at h4
      rw [h1] at hN
      exact Nat.lt_of_lt_of_le h3 (Nat.le_trans h4 hN)

theorem two_two74_lt : 2 * 2 ^ 1074 ≤ 10 ^ 512 := by decide +kernel

theorem parsedValue_tiny (s : List Nat) (p : Parsed) (hnd : 0 < p.nd)
    (hd : ∀ i < p.nd, sigDig s p.s0 p.nd0 i < 10)
    (hz : 1 ≤ sigDig s p.s0 p.nd0 0) (hsmall : p.e + (p.nd : Int) ≤ -512) :
    0 < parsedValue s p ∧ 2 * parsedValue s p < pw (-1074) := by
  have hlo := fold_lo (fun i => sigDig s p.s0 p.nd0 i) hz p.nd hnd
  have hhi := fold_hi (fun i => sigDig s p.s0 p.nd0 i) p.nd hd
  unfold parsedValue
  generalize (List.range p.nd).foldl (fun acc i => 10 * acc + sigDig s p.s0 p.nd0 i) 0 = N at *
  have he : ¬ 0 ≤ p.e := by omega
  simp only [he, ↓reduceIte]
  rw [Rat.mkRat_eq_div]
  have hK : 0 < 10 ^ (-p.e).toNat := Nat.pow_pos (by omega)
  have hKp : (0 : Rat) < ((10 ^ (-p.e).toNat : Nat) : Rat) := by exact_mod_cast hK
  have hNpos : 0 < N := Nat.lt_of_lt_of_le (Nat.pow_pos (by omega)) hlo
  constructor
  · rw [Rat.lt_div_iff hKp, Rat.zero_mul]
    exact_mod_cast hNpos
  · have e2 : 2 * (((N : Int) : Rat) / ((10 ^ (-p.e).toNat : Nat) : Rat))
        = ((2 * N : Nat) : Rat) / ((10 ^ (-p.e).toNat : Nat) : Rat) := by
      rw [Rat.div_def, Rat.div_def, ← Rat.mul_assoc]
      push_cast
      rfl
    rw [e2]
    apply rat_tiny_of _ _ hK
    have h1 : 2 * N * 2 ^ 1074 = N * (2 * 2 ^ 1074) := by rw [Nat.mul_comm 2 N, Nat.mul_assoc]
    have hcpos : 0 < 2 * 2 ^ 1074 := Nat.mul_pos (by decide) (Nat.two_pow_pos _)
    have h2 : N * (2 * 2 ^ 1074) < 10 ^ p.nd * (2 * 2 ^ 1074) := Nat.mul_lt_mul_of_pos_right hhi hcpos
    have h3 : 10 ^ p.nd * (2 * 2 ^ 1074) ≤ 10 ^ p.nd * 10 ^ 512 := Nat.mul_le_mul_left _ two_two74_lt
    have h4 : 10 ^ p.nd * 10 ^ 512 ≤ 10 ^ (-p.e).toNat := by
      rw [← Nat.pow_add]; exact Nat.pow_le_pow_right (by omega) (by omega)
    rw [h1]
    exact Nat.lt_of_lt_of_le h2 (Nat.le_trans h3 h4)

/-- The overflow exit: a parse with `p.e + p.nd ≥ 336` makes `scaleUp` throw `ovfl`
(dtoa.c:1634-1635), and the exact value is past the overflow limit, so `ofRat` rounds to `+inf`.
`hz` is the invariant that the first significant digit is nonzero. -/
theorem strtodAbs_ovfl_correct (s : List Nat) (p : Parsed) (hnd : 0 < p.nd)
    (hz : 1 ≤ sigDig s p.s0 p.nd0 0) (hbig : 336 ≤ p.e + (p.nd : Int)) :
    (strtodAbs s p).map Prod.fst = some (ofRat (parsedValue s p)) := by
  have hv := parsedValue_huge s p hnd hz hbig
  have hpos : 0 < parsedValue s p := (by have := overflowLimit_pos; grind)
  rw [strtodAbs_ovfl s p (by omega) hbig, ofRat_huge hpos hv]
  rfl

/-- The underflow exit: `p.e + p.nd ≤ -512` makes `scaleDown` throw `undfl` (dtoa.c:1668-1669),
and the exact value is below half the least subnormal, so `ofRat` rounds to `+0`. -/
theorem strtodAbs_undfl_correct (s : List Nat) (p : Parsed) (hnd : 0 < p.nd)
    (hd : ∀ i < p.nd, sigDig s p.s0 p.nd0 i < 10)
    (hz : 1 ≤ sigDig s p.s0 p.nd0 0) (hsmall : p.e + (p.nd : Int) ≤ -512) :
    (strtodAbs s p).map Prod.fst = some (ofRat (parsedValue s p)) := by
  obtain ⟨hpos, hlt⟩ := parsedValue_tiny s p hnd hd hz hsmall
  rw [strtodAbs_undfl s p (by omega) hsmall, ofRat_tiny hpos hlt]
  rfl

end PyLean.Binary64

