import PyLean.Binary64.DtoaCore
import PyLean.Binary64.OpenProps

/-!
Shared digit-value algebra, rounding-interval uniqueness, Bigint subtraction
normality, and `smallIntDigits` single-step exactness for `DtoaShortestProof`
and `DtoaFixedProof`.
-/

namespace PyLean.Binary64

open F64 Bigint

/-! ## 1. Digit-buffer value algebra -/

def revDigitsNat (s : List Nat) : Nat :=
  s.reverse.foldl (fun acc d => 10 * acc + (d - 48)) 0

theorem revDigitsNat_nil : revDigitsNat [] = 0 := rfl

theorem revDigitsNat_cons (d : Nat) (s : List Nat) :
    revDigitsNat (d :: s) = 10 * revDigitsNat s + (d - 48) := by
  unfold revDigitsNat
  rw [List.reverse_cons, List.foldl_append]
  rfl

theorem digitsValue_eq_mul_pow10Q (out : DtoaOut) :
    digitsValue out =
      ((out.digits.foldl (fun acc d => 10 * acc + (d - 48)) 0 : Nat) : Rat) *
        pow10Q (out.decpt - out.digits.length) := by
  unfold digitsValue
  dsimp only
  by_cases he : 0 ≤ out.decpt - (out.digits.length : Int)
  · simp only [he, ↓reduceIte]
    have hcast : ((out.decpt - (out.digits.length : Int)).toNat : Int) = out.decpt - (out.digits.length : Int) := by omega
    have htmp : pow10Q (((out.decpt - (out.digits.length : Int)).toNat : Int)) =
        ((10 ^ (out.decpt - (out.digits.length : Int)).toNat : Nat) : Rat) :=
      pow10Q_natCast _
    rw [hcast] at htmp
    rw [htmp, Rat.natCast_mul]
  · simp only [he, ↓reduceIte]
    have hcast : -((-(out.decpt - (out.digits.length : Int))).toNat : Int) = out.decpt - (out.digits.length : Int) := by omega
    have htmp : pow10Q (-((-(out.decpt - (out.digits.length : Int))).toNat : Int)) =
        (((10 ^ (-(out.decpt - (out.digits.length : Int))).toNat : Nat) : Rat))⁻¹ :=
      pow10Q_neg_natCast _
    rw [hcast] at htmp
    rw [htmp, Rat.mkRat_eq_div, Rat.div_def, Rat.intCast_natCast]

theorem digitsValue_finish (s : List Nat) (k : Int) (sign : Bool) :
    digitsValue { digits := s.reverse, decpt := k + 1, sign := sign } =
      (revDigitsNat s : Rat) * pow10Q (k + 1 - s.length) := by
  rw [digitsValue_eq_mul_pow10Q, List.length_reverse]
  rfl

theorem digitsValue_stripTrailingZeros (s : List Nat) (k : Int) :
    (revDigitsNat (stripTrailingZeros s) : Rat) *
        pow10Q (k + 1 - (stripTrailingZeros s).length) =
      (revDigitsNat s : Rat) * pow10Q (k + 1 - s.length) := by
  unfold stripTrailingZeros
  induction s with
  | nil => rfl
  | cons d ds ih =>
    simp only [List.dropWhile_cons]
    by_cases h48 : d = 48
    · simp only [h48, beq_self_eq_true, ↓reduceIte]
      rw [ih, revDigitsNat_cons, show 48 - 48 = 0 by decide, Nat.add_zero, Rat.natCast_mul,
        List.length_cons, show k + 1 - (ds.length : Int) = (k + 1 - ((ds.length + 1 : Nat) : Int)) + 1 by omega,
        pow10Q_succ, show ((10 : Nat) : Rat) = 10 from rfl]
      grind
    · simp only [show (d == 48) = false by simp [h48], Bool.false_eq_true, ↓reduceIte]

theorem digitsValue_bumpUp : ∀ (s : List Nat) (k : Int),
    s ≠ [] → (∀ d ∈ s, isDigit d = true) →
    (revDigitsNat (bumpUp s k).1 : Rat) * pow10Q ((bumpUp s k).2 + 1 - (bumpUp s k).1.length) =
      ((revDigitsNat s + 1 : Nat) : Rat) * pow10Q (k + 1 - s.length)
  | [], _, hne, _ => absurd rfl hne
  | [d], k, _, hdig => by
    have hd : isDigit d = true := hdig d (by simp)
    unfold isDigit at hd
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    unfold bumpUp
    by_cases h57 : d = 57
    · simp only [h57, beq_self_eq_true, ↓reduceIte, List.length_cons, List.length_nil]
      rw [revDigitsNat_cons, revDigitsNat_cons, revDigitsNat_nil]
      simp only [Nat.mul_zero, Nat.zero_add, show 49 - 48 = 1 by decide, show 57 - 48 = 9 by decide]
      rw [show (k + 1 + 1 - ((0 + 1 : Nat) : Int)) = (k + 1 - ((0 + 1 : Nat) : Int)) + 1 by omega,
        pow10Q_succ, show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul,
        show ((9 + 1 : Nat) : Rat) = 10 from rfl]
    · simp only [show (d == 57) = false by simp [h57], Bool.false_eq_true, ↓reduceIte,
        List.length_cons, List.length_nil]
      rw [revDigitsNat_cons, revDigitsNat_cons, revDigitsNat_nil]
      simp only [Nat.mul_zero, Nat.zero_add, show d + 1 - 48 = d - 48 + 1 by omega]
  | d :: d2 :: ds, k, _, hdig => by
    have hd : isDigit d = true := hdig d (by simp)
    unfold isDigit at hd
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    have hrest : ∀ e ∈ d2 :: ds, isDigit e = true := fun e he => hdig e (by simp [he])
    unfold bumpUp
    by_cases h57 : d = 57
    · simp only [h57, beq_self_eq_true, ↓reduceIte]
      have ih := digitsValue_bumpUp (d2 :: ds) k (by simp) hrest
      have hmul : (revDigitsNat (bumpUp (d2 :: ds) k).1 : Rat) *
            pow10Q ((bumpUp (d2 :: ds) k).2 + 1 - (bumpUp (d2 :: ds) k).1.length) =
          ((revDigitsNat (d2 :: ds) + 1 : Nat) : Rat) *
            (10 * pow10Q (k + 1 - (d :: d2 :: ds).length)) := by
        rw [ih, show k + 1 - ((d2 :: ds).length : Int) =
            (k + 1 - ((d :: d2 :: ds).length : Int)) + 1 by simp; omega, pow10Q_succ]
      have hrev : revDigitsNat (57 :: d2 :: ds) = 10 * revDigitsNat (d2 :: ds) + 9 := by
        rw [revDigitsNat_cons]
      rw [hmul, hrev,
        show 10 * revDigitsNat (d2 :: ds) + 9 + 1 = (revDigitsNat (d2 :: ds) + 1) * 10 by omega,
        Rat.natCast_mul, show ((10 : Nat) : Rat) = 10 from rfl]
      simp only [h57, List.length_cons]; grind
    · simp only [show (d == 57) = false by simp [h57], Bool.false_eq_true, ↓reduceIte,
        List.length_cons]
      rw [revDigitsNat_cons (d + 1) (d2 :: ds), revDigitsNat_cons d (d2 :: ds),
        show 10 * revDigitsNat (d2 :: ds) + (d + 1 - 48) =
          10 * revDigitsNat (d2 :: ds) + (d - 48) + 1 by omega]

/-! ## 2. Exact IEEE-754 rounding interval for `ofRat` -/

/-- Distance to the upper halfway point from positive finite `x`. -/
def dtoaHalfHi (x : F64) : Rat := pw (x.lsbExp - 1)

/-- Distance to the lower halfway point from positive finite `x`. -/
def dtoaHalfLo (x : F64) : Rat :=
  if 2 ≤ x.bexp ∧ x.frac = 0 then pw (x.lsbExp - 2) else pw (x.lsbExp - 1)

private theorem toRat_pos_of_nonneg_nonzero {x : F64}
    (hx : x.isFinite = true) (hs : x.sign = false) (hz : x.isZero = false) :
    0 < x.toRat ∧ x.toRat = (x.mant : Rat) * pw x.lsbExp := by
  have heq : x.toRat = (x.mant : Rat) * pw x.lsbExp := by
    rw [toRat_of_finite hx, hs, ite_eq_right (by decide)]
  exact ⟨by rw [heq]; exact Rat.mul_pos (natCast_pos' (mant_pos_of_not_zero hz)) (pw_pos _), heq⟩

private theorem lsbExp_of_bexp_eq_zero {x : F64} (h : x.bexp = 0) : x.lsbExp = -1074 := by
  unfold F64.lsbExp; simp [h]

private theorem lsbExp_of_bexp_ne_zero {x : F64} (h : x.bexp ≠ 0) :
    x.lsbExp = (x.bexp : Int) - 1075 := by
  unfold F64.lsbExp; rw [Nat.max_eq_left (by omega)]

private theorem mant_of_bexp_eq_zero {x : F64} (h : x.bexp = 0) : x.mant = x.frac := by
  unfold F64.mant; simp [h]

private theorem mant_of_bexp_ne_zero {x : F64} (h : x.bexp ≠ 0) : x.mant = 2 ^ 52 + x.frac := by
  unfold F64.mant; simp [h]

theorem eq_lsbExp_mant_of_canon {y : F64} {m : Nat} {e : Int}
    (hy : y.isFinite = true) (hs : y.sign = false) (hz : y.isZero = false)
    (hm_lt : m < 2 ^ 53) (hcanon : 2 ^ 52 ≤ m ∨ e = -1074) (he_ge : -1074 ≤ e)
    (hval : y.toRat = (m : Rat) * pw e) :
    y.lsbExp = e ∧ y.mant = m := by
  have hye := (toRat_pos_of_nonneg_nonzero hy hs hz).2
  rw [hye] at hval
  have he : y.lsbExp = e := by
    have cy := mant_canon y
    have ly := lsbExp_ge y
    have my := mant_lt y
    by_cases hlt : y.lsbExp < e
    · exfalso
      have h2 : 2 ^ 52 ≤ m := by rcases hcanon with h | h <;> omega
      exact canon_no_lt my h2 hval hlt
    · by_cases hgt : e < y.lsbExp
      · exfalso
        have h2 : 2 ^ 52 ≤ y.mant := by rcases cy with h | h <;> omega
        exact canon_no_lt hm_lt h2 hval.symm hgt
      · omega
  refine ⟨he, ?_⟩
  rw [he] at hval
  have hne := pw_ne e
  have hmul : (y.mant : Rat) * pw e * (pw e)⁻¹ = (m : Rat) * pw e * (pw e)⁻¹ := by rw [hval]
  rw [Rat.mul_assoc, Rat.mul_assoc, pw_mul_inv, Rat.mul_one, Rat.mul_one] at hmul
  exact Rat.natCast_inj.1 hmul

private theorem two_mul_pw_pred (e : Int) : 2 * pw (e - 1) = pw e := by
  have := pw_succ (e - 1)
  rw [Int.sub_add_cancel] at this
  exact this.symm

private theorem dtoa_next_ge {x y : F64}
    (hx : x.isFinite = true) (hs : x.sign = false) (hy : y.isFinite = true)
    (hlt : x.toRat < y.toRat) :
    x.toRat + pw x.lsbExp ≤ y.toRat := by
  have hx_eq : x.toRat = (x.mant : Rat) * pw x.lsbExp := by
    rw [toRat_of_finite hx, hs, ite_eq_right (by decide)]
  have hys : y.sign = false := by
    cases hc : y.sign
    · rfl
    · exfalso
      rw [toRat_of_finite hy, hc, ite_eq_left rfl] at hlt
      have hnn1 : 0 ≤ (x.mant : Rat) * pw x.lsbExp :=
        Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
      have hnn2 : 0 ≤ (y.mant : Rat) * pw y.lsbExp :=
        Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
      grind
  have hy_eq : y.toRat = (y.mant : Rat) * pw y.lsbExp := by
    rw [toRat_of_finite hy, hys, ite_eq_right (by decide)]
  by_cases hle : x.lsbExp ≤ y.lsbExp
  · obtain ⟨M, hM⟩ := grid_multiple (M := y.mant) hle
    rw [hx_eq, hy_eq, hM] at hlt ⊢
    have hmlt : x.mant < M :=
      Rat.natCast_lt_natCast.1 (rat_lt_of_mul_lt_mul_right' hlt (pw_pos _))
    have hmle : ((x.mant + 1 : Nat) : Rat) ≤ (M : Rat) := by
      exact_mod_cast (by omega : x.mant + 1 ≤ M)
    have hstep := Rat.mul_le_mul_of_nonneg_right hmle (Rat.le_of_lt (pw_pos x.lsbExp))
    rw [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul] at hstep
    exact hstep
  · exfalso
    have hge_y := lsbExp_ge y
    have hxm : 2 ^ 52 ≤ x.mant := by
      rcases mant_canon x with h | h
      · exact h
      · omega
    have hylt : y.lsbExp ≤ x.lsbExp - 1 := by omega
    have hy_ub : y.toRat < (2 ^ 53 : Nat) * pw (x.lsbExp - 1) := by
      rw [hy_eq]
      have hm : (y.mant : Rat) < ((2 ^ 53 : Nat) : Rat) :=
        Rat.natCast_lt_natCast.2 (mant_lt y)
      have hp : pw y.lsbExp ≤ pw (x.lsbExp - 1) := pw_le hylt
      exact rat_lt_of_lt_of_le (Rat.mul_lt_mul_of_pos_right hm (pw_pos y.lsbExp))
        (Rat.mul_le_mul_of_nonneg_left hp Rat.natCast_nonneg)
    have hpow : ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) = ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp := by
      rw [← pw_natCast 53, ← pw_natCast 52, ← pw_add, ← pw_add]
      exact congrArg pw (by omega)
    have hx_lb : ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp ≤ x.toRat := by
      rw [hx_eq]
      exact Rat.mul_le_mul_of_nonneg_right (by exact_mod_cast hxm) (Rat.le_of_lt (pw_pos _))
    rw [hpow] at hy_ub
    grind

private theorem dtoa_prev_le' {x y : F64}
    (hx : x.isFinite = true) (hs : x.sign = false) (hz : x.isZero = false)
    (hy : y.isFinite = true) (hlt : y.toRat < x.toRat) :
    y.toRat ≤ x.toRat - 2 * dtoaHalfLo x := by
  have ⟨hx_pos, hx_eq⟩ := toRat_pos_of_nonneg_nonzero hx hs hz
  by_cases hy0 : y.toRat ≤ 0
  · have hstep : 2 * dtoaHalfLo x ≤ x.toRat := by
      unfold dtoaHalfLo
      have hxm : 1 ≤ x.mant := mant_pos_of_not_zero hz
      split
      · rw [show 2 * pw (x.lsbExp - 2) = pw (x.lsbExp - 1) by
              rw [show x.lsbExp - 1 = (x.lsbExp - 2) + 1 by omega, pw_succ]]
        have hle1 : pw (x.lsbExp - 1) ≤ pw x.lsbExp := pw_le (by omega)
        have hle2 : pw x.lsbExp ≤ (x.mant : Rat) * pw x.lsbExp := by
          have := Rat.mul_le_mul_of_nonneg_right (show (1 : Rat) ≤ (x.mant : Rat) by exact_mod_cast hxm)
            (Rat.le_of_lt (pw_pos x.lsbExp))
          rwa [Rat.one_mul] at this
        rw [hx_eq]; grind
      · rw [two_mul_pw_pred x.lsbExp]
        have hle2 : pw x.lsbExp ≤ (x.mant : Rat) * pw x.lsbExp := by
          have := Rat.mul_le_mul_of_nonneg_right (show (1 : Rat) ≤ (x.mant : Rat) by exact_mod_cast hxm)
            (Rat.le_of_lt (pw_pos x.lsbExp))
          rwa [Rat.one_mul] at this
        rw [hx_eq]; exact hle2
    grind
  · have hy_pos : 0 < y.toRat := by grind
    have hys : y.sign = false := by
      cases hc : y.sign
      · rfl
      · exfalso
        rw [toRat_of_finite hy, hc, ite_eq_left rfl] at hy_pos
        have hnn : 0 ≤ (y.mant : Rat) * pw y.lsbExp :=
          Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
        grind
    have hy_eq : y.toRat = (y.mant : Rat) * pw y.lsbExp := by
      rw [toRat_of_finite hy, hys, ite_eq_right (by decide)]
    unfold dtoaHalfLo
    by_cases hpow2 : 2 ≤ x.bexp ∧ x.frac = 0
    · simp only [hpow2, and_self, ↓reduceIte]
      have h2 : 2 * pw (x.lsbExp - 2) = pw (x.lsbExp - 1) := by
        rw [show x.lsbExp - 1 = (x.lsbExp - 2) + 1 by omega, pw_succ]
      rw [h2]
      have hxm : x.mant = 2 ^ 52 := by rw [mant_of_bexp_ne_zero (by omega), hpow2.2, Nat.add_zero]
      have hxe_eq : x.toRat = ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) := by
        rw [hx_eq, hxm, ← pw_natCast 52, ← pw_natCast 53, ← pw_add, ← pw_add]
        exact congrArg pw (by omega)
      by_cases hye : x.lsbExp - 1 ≤ y.lsbExp
      · obtain ⟨M, hM⟩ := grid_multiple (M := y.mant) hye
        rw [hy_eq, hM, hxe_eq] at hlt ⊢
        have hMlt : M < 2 ^ 53 :=
          Rat.natCast_lt_natCast.1 (rat_lt_of_mul_lt_mul_right' hlt (pw_pos _))
        have hMle : (M : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := by exact_mod_cast (by omega : M ≤ 2 ^ 53 - 1)
        have hsub : ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1) =
            ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) - pw (x.lsbExp - 1) := by
          have : ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 53 : Nat) : Rat) := by
            exact_mod_cast (by decide : 2 ^ 53 - 1 + 1 = 2 ^ 53)
          grind
        have := Rat.mul_le_mul_of_nonneg_right hMle (Rat.le_of_lt (pw_pos (x.lsbExp - 1)))
        grind
      · have hyl : y.lsbExp ≤ x.lsbExp - 2 := by omega
        have hy_ub : y.toRat < ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 2) := by
          rw [hy_eq]
          exact rat_lt_of_lt_of_le (Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt y)) (pw_pos _))
            (Rat.mul_le_mul_of_nonneg_left (pw_le hyl) Rat.natCast_nonneg)
        have hmid : ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 2) =
            ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) - ((2 ^ 52 : Nat) : Rat) * pw (x.lsbExp - 1) := by
          have h52 : pw (x.lsbExp - 1) = 2 * pw (x.lsbExp - 2) := by
            rw [show x.lsbExp - 1 = (x.lsbExp - 2) + 1 by omega, pw_succ]
          have hc : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by
            exact_mod_cast (by decide : 2 ^ 53 = 2 * 2 ^ 52)
          grind
        have h1_le : pw (x.lsbExp - 1) ≤ ((2 ^ 52 : Nat) : Rat) * pw (x.lsbExp - 1) := by
          have := Rat.mul_le_mul_of_nonneg_right
            (show (1 : Rat) ≤ ((2 ^ 52 : Nat) : Rat) by exact_mod_cast (by decide : 1 ≤ 2 ^ 52))
            (Rat.le_of_lt (pw_pos (x.lsbExp - 1)))
          rwa [Rat.one_mul] at this
        rw [hxe_eq]; grind
    · simp only [hpow2, ↓reduceIte]
      have h2 : 2 * pw (x.lsbExp - 1) = pw x.lsbExp := two_mul_pw_pred x.lsbExp
      rw [h2]
      by_cases hye : x.lsbExp ≤ y.lsbExp
      · obtain ⟨M, hM⟩ := grid_multiple (M := y.mant) hye
        rw [hy_eq, hM, hx_eq] at hlt ⊢
        have hMlt : M < x.mant :=
          Rat.natCast_lt_natCast.1 (rat_lt_of_mul_lt_mul_right' hlt (pw_pos _))
        have hxm : 1 ≤ x.mant := mant_pos_of_not_zero hz
        have hMle : (M : Rat) ≤ ((x.mant - 1 : Nat) : Rat) := by exact_mod_cast (by omega : M ≤ x.mant - 1)
        have hsub : ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp =
            (x.mant : Rat) * pw x.lsbExp - pw x.lsbExp := by
          have : ((x.mant - 1 : Nat) : Rat) + 1 = (x.mant : Rat) := by
            exact_mod_cast (by omega : x.mant - 1 + 1 = x.mant)
          grind
        have := Rat.mul_le_mul_of_nonneg_right hMle (Rat.le_of_lt (pw_pos x.lsbExp))
        grind
      · have hge_y := lsbExp_ge y
        have hbe2 : 2 ≤ x.bexp := by
          by_cases h0 : x.bexp = 0
          · rw [lsbExp_of_bexp_eq_zero h0] at hye; omega
          · by_cases h1 : x.bexp = 1
            · rw [lsbExp_of_bexp_ne_zero h0, h1] at hye; omega
            · omega
        have hfr_ne : x.frac ≠ 0 := fun hc => hpow2 ⟨hbe2, hc⟩
        have hxm : 2 ^ 52 + 1 ≤ x.mant := by rw [mant_of_bexp_ne_zero (by omega)]; omega
        have hyl : y.lsbExp ≤ x.lsbExp - 1 := by omega
        have hy_ub : y.toRat < ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) := by
          rw [hy_eq]
          exact rat_lt_of_lt_of_le (Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt y)) (pw_pos _))
            (Rat.mul_le_mul_of_nonneg_left (pw_le hyl) Rat.natCast_nonneg)
        have hpow : ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) = ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp := by
          rw [← pw_natCast 53, ← pw_natCast 52, ← pw_add, ← pw_add]; exact congrArg pw (by omega)
        have hx_le : ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp ≤ x.toRat - pw x.lsbExp := by
          have := Rat.mul_le_mul_of_nonneg_right
            (show ((2 ^ 52 + 1 : Nat) : Rat) ≤ (x.mant : Rat) by exact_mod_cast hxm)
            (Rat.le_of_lt (pw_pos x.lsbExp))
          rw [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul] at this
          rw [hx_eq]; grind
        rw [hpow] at hy_ub; grind

/-- If `q` lies strictly inside the rounding interval of positive finite `x`, or hits
an endpoint when `x`'s significand is even, then `ofRat q = x`. -/
theorem ofRat_eq_of_in_interval {x : F64} {q : Rat}
    (hx : x.isFinite = true) (hs : x.sign = false) (hz : x.isZero = false)
    (hin : (x.toRat - dtoaHalfLo x < q ∧ q < x.toRat + dtoaHalfHi x) ∨
      (x.mant % 2 = 0 ∧ (q = x.toRat - dtoaHalfLo x ∨ q = x.toRat + dtoaHalfHi x))) :
    ofRat q = x := by
  have ⟨hx_pos, hx_eq⟩ := toRat_pos_of_nonneg_nonzero hx hs hz
  have hxm1 : 1 ≤ x.mant := mant_pos_of_not_zero hz
  have hlo_le : dtoaHalfLo x ≤ pw (x.lsbExp - 1) := by
    unfold dtoaHalfLo; split
    · exact pw_le (by omega)
    · exact Rat.le_refl
  have hlo_pos : 0 < dtoaHalfLo x := by unfold dtoaHalfLo; split <;> exact pw_pos _
  have hhi_pos : 0 < dtoaHalfHi x := pw_pos _
  have h2half : 2 * pw (x.lsbExp - 1) = pw x.lsbExp := two_mul_pw_pred x.lsbExp
  have hq_pos : 0 < q := by
    have hxl : pw x.lsbExp ≤ x.toRat := by
      rw [hx_eq]
      have := Rat.mul_le_mul_of_nonneg_right (show (1 : Rat) ≤ (x.mant : Rat) by exact_mod_cast hxm1)
        (Rat.le_of_lt (pw_pos x.lsbExp))
      rwa [Rat.one_mul] at this
    have hp := pw_pos (x.lsbExp - 1)
    unfold dtoaHalfHi at hin
    rcases hin with ⟨hl, _⟩ | ⟨_, rfl | rfl⟩ <;> grind
  have hq_lt_ov : q < overflowLimit := by
    have hhi_eq : dtoaHalfHi x = pw (x.lsbExp - 1) := rfl
    have he_le : x.lsbExp ≤ 971 := lsbExp_le x hx
    have hm_lt : x.mant < 2 ^ 53 := mant_lt x
    have hov_eq : overflowLimit = 18014398509481983 * pw 970 := by unfold overflowLimit; rfl
    by_cases hmax : x.lsbExp = 971 ∧ x.mant = 2 ^ 53 - 1
    · have hodd : x.mant % 2 = 1 := by rw [hmax.2]
      have hq_lt : q < x.toRat + dtoaHalfHi x := by
        rcases hin with ⟨_, hr⟩ | ⟨hev, _⟩
        · exact hr
        · omega
      have hsum : x.toRat + dtoaHalfHi x = overflowLimit := by
        rw [hx_eq, hmax.1, hmax.2, hhi_eq, hmax.1, hov_eq,
          show (971 : Int) = 970 + 1 by omega, pw_succ, show (970 + 1 - 1 : Int) = 970 by omega]
        have hc : ((2 ^ 53 - 1 : Nat) : Rat) * 2 + 1 = 18014398509481983 := by decide +kernel
        grind
      rw [hsum] at hq_lt; exact hq_lt
    · have hsum_lt : x.toRat + dtoaHalfHi x < overflowLimit := by
        rw [hx_eq, hhi_eq, hov_eq]
        by_cases he971 : x.lsbExp = 971
        · have hm_le : x.mant ≤ 2 ^ 53 - 2 := by omega
          have hm_r : (x.mant : Rat) ≤ ((2 ^ 53 - 2 : Nat) : Rat) := by exact_mod_cast hm_le
          have := Rat.mul_le_mul_of_nonneg_right hm_r (Rat.le_of_lt (pw_pos 971))
          rw [he971, show (971 : Int) = 970 + 1 by omega, pw_succ,
            show (970 + 1 - 1 : Int) = 970 by omega] at *
          have hp := pw_pos 970
          have hc : ((2 ^ 53 - 2 : Nat) : Rat) * 2 + 1 < 18014398509481983 := by decide +kernel
          grind
        · have he970 : x.lsbExp ≤ 970 := by omega
          have h1 : (x.mant : Rat) * pw x.lsbExp ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 970 := by
            have a1 := Rat.mul_le_mul_of_nonneg_right
              (show (x.mant : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) by exact_mod_cast (by omega : x.mant ≤ 2 ^ 53 - 1))
              (Rat.le_of_lt (pw_pos x.lsbExp))
            have a2 := Rat.mul_le_mul_of_nonneg_left (pw_le he970) (Rat.natCast_nonneg (a := 2 ^ 53 - 1))
            exact Rat.le_trans a1 a2
          have h2 : pw (x.lsbExp - 1) ≤ pw 970 := pw_le (by omega)
          have hp := pw_pos 970
          have hc : ((2 ^ 53 - 1 : Nat) : Rat) + 1 < 18014398509481983 := by decide +kernel
          grind
      rcases hin with ⟨_, hr⟩ | ⟨_, rfl | rfl⟩ <;> grind
  have hf : (ofRat q).isFinite = true := (ofRat_isFinite q).2 (by rwa [abs_of_nonneg (Rat.le_of_lt hq_pos)])
  let y := ofRat q
  have hy_eq : y.toRat = x.toRat := by
    refine Classical.byContradiction fun hne => ?_
    have hnear : Rat.abs (q - y.toRat) ≤ Rat.abs (q - x.toRat) := ofRat_nearest q hf hx
    have htri : y.toRat < x.toRat ∨ x.toRat < y.toRat := by grind
    rcases htri with hlt | hgt
    · have hgap := dtoa_prev_le' hx hs hz hf hlt
      have ha_x : Rat.abs (q - x.toRat) =
          if q < x.toRat then x.toRat - q else q - x.toRat := by
        rw [abs_eq_ite]; split <;> grind
      rcases hin with ⟨hl, hr⟩ | ⟨hev, hq_eq | hq_eq⟩
      · have hy_lt : y.toRat < q := by grind
        rw [abs_of_nonneg (by grind : 0 ≤ q - y.toRat)] at hnear
        rw [ha_x] at hnear; split at hnear <;> grind
      · have hy_eq_prev : y.toRat = x.toRat - 2 * dtoaHalfLo x := by
          have ha1 : Rat.abs (q - x.toRat) = dtoaHalfLo x := by
            rw [hq_eq, show x.toRat - dtoaHalfLo x - x.toRat = -dtoaHalfLo x by grind,
              abs_neg, abs_of_nonneg (Rat.le_of_lt hlo_pos)]
          have hy_lt_q : y.toRat < q := by grind
          rw [ha1, abs_of_nonneg (by grind : 0 ≤ q - y.toRat)] at hnear
          grind
        have htie_eq : Rat.abs (q - y.toRat) = Rat.abs (q - x.toRat) := by
          rw [hq_eq, hy_eq_prev,
            show x.toRat - dtoaHalfLo x - (x.toRat - 2 * dtoaHalfLo x) = dtoaHalfLo x by grind,
            show x.toRat - dtoaHalfLo x - x.toRat = -dtoaHalfLo x by grind, abs_neg]
        have hy_even : y.mant % 2 = 0 := ofRat_tie q hf hx htie_eq (by grind)
        have hxm2 : 2 ≤ x.mant := by omega
        have hy_pos : 0 < y.toRat := by
          rw [hy_eq_prev]
          unfold dtoaHalfLo; split
          · rw [show 2 * pw (x.lsbExp - 2) = pw (x.lsbExp - 1) by
                  rw [show x.lsbExp - 1 = (x.lsbExp - 2) + 1 by omega, pw_succ]]
            have hle1 : pw (x.lsbExp - 1) < pw x.lsbExp := pw_lt (by omega)
            have hle2 : pw x.lsbExp ≤ (x.mant : Rat) * pw x.lsbExp := by
              have := Rat.mul_le_mul_of_nonneg_right (show (1 : Rat) ≤ (x.mant : Rat) by exact_mod_cast hxm1)
                (Rat.le_of_lt (pw_pos x.lsbExp))
              rwa [Rat.one_mul] at this
            rw [hx_eq]; grind
          · rw [h2half, hx_eq]
            have := Rat.mul_le_mul_of_nonneg_right (show (2 : Rat) ≤ (x.mant : Rat) by exact_mod_cast hxm2)
              (Rat.le_of_lt (pw_pos x.lsbExp))
            have hp := pw_pos x.lsbExp
            grind
        have hys : y.sign = false := by
          cases hc : y.sign
          · rfl
          · exfalso; rw [toRat_of_finite hf, hc, ite_eq_left rfl] at hy_pos
            have := Rat.mul_nonneg (Rat.natCast_nonneg (a := y.mant)) (Rat.le_of_lt (pw_pos y.lsbExp)); grind
        have hyz : y.isZero = false := by
          cases hc : y.isZero
          · rfl
          · exfalso; rw [toRat_of_isZero hc] at hy_pos; grind
        unfold dtoaHalfLo at hy_eq_prev
        by_cases hpow2 : 2 ≤ x.bexp ∧ x.frac = 0
        · simp only [hpow2, and_self, ↓reduceIte] at hy_eq_prev
          have hxm : x.mant = 2 ^ 52 := by rw [mant_of_bexp_ne_zero (by omega), hpow2.2, Nat.add_zero]
          have hxe : x.lsbExp = (x.bexp : Int) - 1075 := lsbExp_of_bexp_ne_zero (by omega)
          have hval : y.toRat = ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1) := by
            rw [hy_eq_prev, hx_eq, hxm,
              show 2 * pw (x.lsbExp - 2) = pw (x.lsbExp - 1) by
                rw [show x.lsbExp - 1 = (x.lsbExp - 2) + 1 by omega, pw_succ]]
            have h1 : ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp = ((2 ^ 53 : Nat) : Rat) * pw (x.lsbExp - 1) := by
              rw [← pw_natCast 52, ← pw_natCast 53, ← pw_add, ← pw_add]; exact congrArg pw (by omega)
            have h2 : ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 53 : Nat) : Rat) := by
              exact_mod_cast (by decide : 2 ^ 53 - 1 + 1 = 2 ^ 53)
            grind
          have hym := (eq_lsbExp_mant_of_canon hf hys hyz (by decide : 2 ^ 53 - 1 < 2 ^ 53)
            (Or.inl (by decide : 2 ^ 52 ≤ 2 ^ 53 - 1)) (by omega) hval).2
          rw [hym] at hy_even; simp at hy_even
        · simp only [hpow2, ↓reduceIte] at hy_eq_prev
          have hval : y.toRat = ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp := by
            rw [hy_eq_prev, hx_eq, h2half]
            have hsub : ((x.mant - 1 : Nat) : Rat) + 1 = (x.mant : Rat) := by
              exact_mod_cast (by omega : x.mant - 1 + 1 = x.mant)
            grind
          have hcanon : 2 ^ 52 ≤ x.mant - 1 ∨ x.lsbExp = -1074 := by
            by_cases h0 : x.bexp = 0
            · exact Or.inr (lsbExp_of_bexp_eq_zero h0)
            · by_cases h1 : x.bexp = 1
              · exact Or.inr (by rw [lsbExp_of_bexp_ne_zero h0, h1]; omega)
              · have hfr : x.frac ≠ 0 := fun hc => hpow2 ⟨by omega, hc⟩
                have := mant_of_bexp_ne_zero h0
                exact Or.inl (by omega)
          have hym := (eq_lsbExp_mant_of_canon hf hys hyz (by have := mant_lt x; omega)
            hcanon (lsbExp_ge x) hval).2
          rw [hym] at hy_even; omega
      · rw [hq_eq, show x.toRat + dtoaHalfHi x - x.toRat = dtoaHalfHi x by grind,
          abs_of_nonneg (Rat.le_of_lt hhi_pos)] at hnear
        have : dtoaHalfHi x < x.toRat + dtoaHalfHi x - y.toRat := by grind
        rw [abs_of_nonneg (by grind : 0 ≤ x.toRat + dtoaHalfHi x - y.toRat)] at hnear
        grind
    · have hgap := dtoa_next_ge hx hs hf hgt
      have hhi_eq : dtoaHalfHi x = pw (x.lsbExp - 1) := rfl
      rcases hin with ⟨hl, hr⟩ | ⟨hev, hq_eq | hq_eq⟩
      · have ha1 : Rat.abs (q - y.toRat) = y.toRat - q := by
          rw [abs_of_nonpos (by grind)]; grind
        have ha2 : Rat.abs (q - x.toRat) =
            if q < x.toRat then x.toRat - q else q - x.toRat := by
          rw [abs_eq_ite]; split <;> grind
        rw [ha1, ha2] at hnear; split at hnear <;> grind
      · rw [hq_eq, show x.toRat - dtoaHalfLo x - x.toRat = -dtoaHalfLo x by grind,
          abs_neg, abs_of_nonneg (Rat.le_of_lt hlo_pos),
          abs_of_nonpos (by grind : x.toRat - dtoaHalfLo x - y.toRat ≤ 0)] at hnear
        grind
      · have hy_eq_next : y.toRat = x.toRat + pw x.lsbExp := by
          rw [hq_eq, hhi_eq, show x.toRat + pw (x.lsbExp - 1) - x.toRat = pw (x.lsbExp - 1) by grind,
            abs_of_nonneg (Rat.le_of_lt (pw_pos _)),
            abs_of_nonpos (by grind : x.toRat + pw (x.lsbExp - 1) - y.toRat ≤ 0)] at hnear
          grind
        have htie_eq : Rat.abs (q - y.toRat) = Rat.abs (q - x.toRat) := by
          rw [hq_eq, hy_eq_next, hhi_eq,
            show x.toRat + pw (x.lsbExp - 1) - (x.toRat + pw x.lsbExp) = -pw (x.lsbExp - 1) by grind,
            show x.toRat + pw (x.lsbExp - 1) - x.toRat = pw (x.lsbExp - 1) by grind, abs_neg]
        have hy_even : y.mant % 2 = 0 := ofRat_tie q hf hx htie_eq (by grind)
        have hy_pos : 0 < y.toRat := by rw [hy_eq_next]; have := pw_pos x.lsbExp; grind
        have hys : y.sign = false := by
          cases hc : y.sign
          · rfl
          · exfalso; rw [toRat_of_finite hf, hc, ite_eq_left rfl] at hy_pos
            have := Rat.mul_nonneg (Rat.natCast_nonneg (a := y.mant)) (Rat.le_of_lt (pw_pos y.lsbExp)); grind
        have hyz : y.isZero = false := by
          cases hc : y.isZero
          · rfl
          · exfalso; rw [toRat_of_isZero hc] at hy_pos; grind
        have hval : y.toRat = ((x.mant + 1 : Nat) : Rat) * pw x.lsbExp := by
          rw [hy_eq_next, hx_eq, Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul]
        have hcanon : 2 ^ 52 ≤ x.mant + 1 ∨ x.lsbExp = -1074 := by
          rcases mant_canon x with h | h
          · exact Or.inl (by omega)
          · exact Or.inr h
        have hym := (eq_lsbExp_mant_of_canon hf hys hyz (by have := mant_lt x; omega)
          hcanon (lsbExp_ge x) hval).2
        rw [hym] at hy_even; omega
  have hyz : y.isZero = false := by
    cases hc : y.isZero
    · rfl
    · exfalso; rw [toRat_of_isZero hc] at hy_eq; grind
  exact toRat_inj hf hx hyz hy_eq

/-! ## 3. Bigint subtraction normality and zero test -/

private theorem diffLoop_limbs : ∀ (a b : List Nat) (br : Nat), Limbs32 (diffLoop a b br)
  | [], _, _ => fun _ h => by cases h
  | a :: as, [], br => by
    intro d hd
    simp only [diffLoop, List.mem_cons] at hd
    rcases hd with rfl | hd'
    · exact Nat.mod_lt _ (by decide)
    · exact diffLoop_limbs as [] _ d hd'
  | a :: as, b :: bs, br => by
    intro d hd
    simp only [diffLoop, List.mem_cons] at hd
    rcases hd with rfl | hd'
    · exact Nat.mod_lt _ (by decide)
    · exact diffLoop_limbs as bs _ d hd'

theorem diff_normal {a b : Bigint} (ha : Normal a) (hb : Normal b) : Normal (diff a b) := by
  obtain ⟨c1, c2, c3⟩ := cmpSpec_proven a b ha hb
  unfold diff
  by_cases h0 : cmp a b = 0
  · simp only [h0, beq_self_eq_true, ↓reduceIte]
    exact ⟨fun d hd => by simp at hd; subst hd; decide, by simp, Or.inl rfl⟩
  · have h0' : (cmp a b == 0) = false := by simpa using h0
    simp only [h0', Bool.false_eq_true, ↓reduceIte]
    by_cases hlt : cmp a b < 0
    · simp only [hlt, ↓reduceIte]
      have hab : a.val < b.val := c1.1 hlt
      have hl : Limbs32 (diffLoop b.x a.x 0) := diffLoop_limbs b.x a.x 0
      have hv := diffLoop_val b.x a.x 0 hb.limbs ha.limbs (by decide) (by change a.val + 0 ≤ b.val; omega)
      have hnz : limbsVal (diffLoop b.x a.x 0) ≠ 0 := by change limbsVal (diffLoop b.x a.x 0) + a.val + 0 = b.val at hv; omega
      have ht := trimHigh_normal hl hnz; exact ⟨ht.limbs, ht.ne, ht.top⟩
    · simp only [hlt, ↓reduceIte]
      have hne : a.val ≠ b.val := fun he => h0 (c2.2 he)
      have hba : b.val < a.val := by omega
      have hl : Limbs32 (diffLoop a.x b.x 0) := diffLoop_limbs a.x b.x 0
      have hv := diffLoop_val a.x b.x 0 ha.limbs hb.limbs (by decide) (by change b.val + 0 ≤ a.val; omega)
      have hnz : limbsVal (diffLoop a.x b.x 0) ≠ 0 := by change limbsVal (diffLoop a.x b.x 0) + b.val + 0 = a.val at hv; omega
      have ht := trimHigh_normal hl hnz; exact ⟨ht.limbs, ht.ne, ht.top⟩

theorem bigint_isZero_iff_val_zero {b : Bigint} (hb : Normal b) : b.isZero = true ↔ b.val = 0 := by
  constructor
  · intro hc
    simp only [Bigint.isZero, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
    cases hx : b.x with
    | nil => exact absurd hx hb.ne
    | cons d ds =>
      have hds : ds = [] := by
        have : (d :: ds).length ≤ 1 := by simpa [Bigint.wds, hx] using hc.2
        cases ds with | nil => rfl | cons _ _ => simp at this
      subst hds
      have hd0 : d = 0 := by simpa [Bigint.x0, hx] using hc.1
      subst hd0
      unfold Bigint.val; rw [hx]; simp [limbsVal]
  · intro hz
    have hw1 : b.wds = 1 := by
      have hpos : 0 < b.wds := List.length_pos_iff.2 hb.ne
      rcases hb.top with h1 | htop
      · exact h1
      · exfalso
        have hge := (limbsVal_lt_top_succ b.x hb.limbs hb.ne).2
        change b.top * 2 ^ (32 * (b.x.length - 1)) ≤ b.val at hge
        have hmul : 0 < b.top * 2 ^ (32 * (b.x.length - 1)) :=
          Nat.mul_pos (Nat.pos_of_ne_zero htop) (Nat.two_pow_pos _)
        omega
    cases hx : b.x with
    | nil => exact absurd hx hb.ne
    | cons d ds =>
      have hds : ds = [] := by
        have : (d :: ds).length = 1 := by simpa [Bigint.wds, hx] using hw1
        cases ds with | nil => rfl | cons _ _ => simp at this
      subst hds
      have hd0 : d = 0 := by
        unfold Bigint.val at hz; rw [hx] at hz; simpa [limbsVal] using hz
      subst hd0
      simp [Bigint.isZero, Bigint.x0, Bigint.wds, hx]

/-! ## 4. Single-step exactness of `smallIntDigits` -/

theorem smallIntDigits_step {k : Nat} (hk : k ≤ 14) {u : F64} {m : Nat}
    (huf : u.isFinite = true) (hur : u.toRat = (m : Rat)) (hmlt : m < 10 * 10 ^ k) :
    let q := m / 10 ^ k
    let r := m % 10 ^ k
    let u1 := F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))
    q < 10 ∧ r < 10 ^ k ∧
      (F64.div u (tens k)).truncInt = (q : Int) ∧
      u1.isFinite = true ∧ u1.toRat = (r : Rat) ∧
      (u1.isZero = true ↔ r = 0) ∧
      (r ≠ 0 → (F64.mul u1 (F64.ofInt 10)).isFinite = true ∧
        (F64.mul u1 (F64.ofInt 10)).toRat = ((r * 10 : Nat) : Rat)) := by
  dsimp only
  let q := m / 10 ^ k
  let r := m % 10 ^ k
  obtain ⟨hten_f, htr⟩ := tens_exact k (by omega)
  have htp : 0 < 10 ^ k := Nat.pow_pos (by decide)
  have htz : (tens k).isZero = false := by
    cases hc : (tens k).isZero
    · rfl
    · exfalso; rw [toRat_of_isZero hc] at htr
      have := natCast_pos' htp; grind
  have hdm : 10 ^ k * q + r = m := Nat.div_add_mod m (10 ^ k)
  have hrm : r < 10 ^ k := Nat.mod_lt m htp
  have hq_lt : q < 10 := Nat.div_lt_of_lt_mul (by rwa [Nat.mul_comm])
  have hq_lo : (q : Rat) ≤ (m : Rat) / ((10 ^ k : Nat) : Rat) := by
    rw [rat_le_div_iff (natCast_pos' htp)]
    exact_mod_cast (by have := Nat.mul_comm q (10 ^ k); omega : q * 10 ^ k ≤ m)
  have hq_hi : (m : Rat) / ((10 ^ k : Nat) : Rat) ≤ ((q + 1 : Nat) : Rat) - mkRat 1 (10 ^ 14) := by
    have h1 : (m : Rat) / ((10 ^ k : Nat) : Rat) ≤ ((q + 1 : Nat) : Rat) - (((10 ^ k : Nat) : Rat))⁻¹ := by
      rw [rat_div_le_iff (natCast_pos' htp)]
      have : (((q + 1 : Nat) : Rat) - (((10 ^ k : Nat) : Rat))⁻¹) * ((10 ^ k : Nat) : Rat) =
          (((q + 1) * 10 ^ k : Nat) : Rat) - 1 := by
        rw [Rat.natCast_mul, Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul,
          Rat.inv_mul_cancel _ (Rat.ne_of_gt (natCast_pos' htp)), ← Rat.sub_eq_add_neg]
      rw [this]
      have : m + 1 ≤ (q + 1) * 10 ^ k := by
        rw [Nat.add_mul, Nat.one_mul]; have := Nat.mul_comm q (10 ^ k); omega
      have : (m : Rat) + 1 ≤ (((q + 1) * 10 ^ k : Nat) : Rat) := by exact_mod_cast this
      grind
    have hinv_le : mkRat 1 (10 ^ 14) ≤ (((10 ^ k : Nat) : Rat))⁻¹ := by
      rw [Rat.mkRat_eq_div, Rat.div_def, show ((1 : Int) : Rat) = 1 from rfl, Rat.one_mul]
      exact rat_inv_le_of_le (natCast_pos' htp) (by exact_mod_cast Nat.pow_le_pow_right (by decide) hk)
    grind
  have hdiv_trunc : (F64.div u (tens k)).truncInt = (q : Int) := by
    rw [div_of_finite huf hten_f htz, hur, htr]
    by_cases hm0 : m = 0
    · have hqz : q = 0 := by dsimp [q]; rw [hm0]; simp
      rw [hm0, show ((0 : Nat) : Rat) = 0 from rfl, Rat.div_def, Rat.zero_mul, ite_eq_left rfl, hqz,
        truncInt_eq_floor_of_nonneg (zero_isFinite _) (by rw [zero_toRat]; exact Rat.le_refl)]
      unfold F64.floorInt; rw [zero_toRat]; decide +kernel
    · have hmp : 0 < (m : Rat) / ((10 ^ k : Nat) : Rat) :=
        rat_div_pos (natCast_pos' (Nat.pos_of_ne_zero hm0)) (natCast_pos' htp)
      rw [ite_eq_right (Rat.ne_of_gt hmp)]
      have hlim : Rat.abs ((m : Rat) / ((10 ^ k : Nat) : Rat)) < overflowLimit := by
        rw [abs_of_nonneg (Rat.le_of_lt hmp)]
        have hp4 := pw_le_overflowLimit (e := 4) (by decide)
        have h10p : (10 : Rat) ≤ pw 4 := by decide +kernel
        have : (m : Rat) / ((10 ^ k : Nat) : Rat) < 10 := by
          rw [Rat.div_lt_iff (natCast_pos' htp)]; exact_mod_cast hmlt
        grind
      have hfin_d : (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).isFinite = true := (ofRat_isFinite _).2 hlim
      have hq_rep : Rep binary64 (q : Rat) :=
        ⟨q, 0, Nat.lt_trans hq_lt (by decide : 10 < 2 ^ binary64.p), by decide, Or.inl (by simp)⟩
      have hge_q : (q : Rat) ≤ (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat :=
        ofRat_ge_of_rep' hq_rep hq_lo hfin_d
      have hlt_q1 : (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat < (q : Rat) + 1 := by
        have herr : Rat.abs ((ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat - (m : Rat) / ((10 ^ k : Nat) : Rat)) ≤
            10 * pw (-53) := by
          by_cases hn : pw (-1022) ≤ (m : Rat) / ((10 ^ k : Nat) : Rat)
          · have ha := (ofRat_err_rel (by rwa [abs_of_nonneg (Rat.le_of_lt hmp)]) hlim).2
            rw [abs_of_nonneg (Rat.le_of_lt hmp)] at ha
            have hlt10 : (m : Rat) / ((10 ^ k : Nat) : Rat) < 10 := by
              rw [Rat.div_lt_iff (natCast_pos' htp)]; exact_mod_cast hmlt
            have := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hlt10) (Rat.le_of_lt (pw_pos (-53)))
            grind
          · have ha := (ofRat_err_subnormal (Rat.le_of_lt hmp) (by grind)).2
            have : pw (-1075) ≤ 10 * pw (-53) := by decide +kernel
            grind
        have hgap_c : 10 * pw (-53) < mkRat 1 (10 ^ 14) := by decide +kernel
        rw [abs_eq_ite] at herr; split at herr <;> grind
      have htr_e : (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).truncInt =
          (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt :=
        truncInt_eq_floor_of_nonneg hfin_d (Rat.le_trans (Rat.natCast_nonneg (a := q)) hge_q)
      rw [htr_e]
      have hfl : ((ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt : Rat) ≤
            (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat ∧
          (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat <
            ((ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt : Rat) + 1 :=
        ⟨Rat.floor_le (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat,
         rat_lt_floor_add_one (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat⟩
      have h1 : (q : Int) ≤ (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt := by
        refine Classical.byContradiction fun hc => ?_
        have := Rat.intCast_le_intCast.2
          (show (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt + 1 ≤ (q : Int) by omega)
        rw [Rat.intCast_add, Rat.intCast_natCast, show ((1 : Int) : Rat) = 1 from rfl] at this; grind
      have h2 : (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt ≤ (q : Int) := by
        refine Classical.byContradiction fun hc => ?_
        have := Rat.intCast_le_intCast.2
          (show (q : Int) + 1 ≤ (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt by omega)
        rw [Rat.intCast_add, Rat.intCast_natCast, show ((1 : Int) : Rat) = 1 from rfl] at this; grind
      omega
  have hu1_spec : (F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))).isFinite = true ∧
      (F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))).toRat = (r : Rat) := by
    obtain ⟨hqf, hqr⟩ := ofInt_small (n := (q : Int)) (by show (q : Int).natAbs < 2 ^ 53; rw [Int.natAbs_natCast]; omega)
    rw [Rat.intCast_natCast] at hqr
    have hqt_eq : (F64.mul (F64.ofInt (q : Int)) (tens k)).isFinite = true ∧
        (F64.mul (F64.ofInt (q : Int)) (tens k)).toRat = ((q * 10 ^ k : Nat) : Rat) := by
      rw [mul_of_finite hqf hten_f, hqr, htr]
      by_cases hqz : (q : Rat) * ((10 ^ k : Nat) : Rat) = 0
      · rw [ite_eq_left hqz, zero_toRat]
        exact ⟨zero_isFinite _, by rw [Rat.natCast_mul]; exact hqz.symm⟩
      · rw [ite_eq_right hqz]
        have hlt53 : q * 10 ^ k < 2 ^ 53 := by
          have h1 : 10 ^ k ≤ 10 ^ 14 := Nat.pow_le_pow_right (by decide) hk
          have h2 : q * 10 ^ k ≤ 9 * 10 ^ k := Nat.mul_le_mul_right _ (by omega)
          exact Nat.lt_trans (by omega : q * 10 ^ k < 10 * 10 ^ 14) (by decide : 10 * 10 ^ 14 < 2 ^ 53)
        have hrep : Rep binary64 ((q * 10 ^ k : Nat) : Rat) :=
          ⟨q * 10 ^ k, 0, hlt53, by decide, Or.inl (by simp)⟩
        have hlim : Rat.abs ((q * 10 ^ k : Nat) : Rat) < overflowLimit := by
          rw [abs_of_nonneg Rat.natCast_nonneg]
          have : ((q * 10 ^ k : Nat) : Rat) ≤ pw 53 := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact_mod_cast Nat.le_of_lt hlt53
          have hp53 := pw_le_overflowLimit (e := 53) (by decide)
          grind
        rw [← Rat.natCast_mul]
        exact ⟨(ofRat_isFinite _).2 hlim, ofRat_exact hrep hlim⟩
    unfold F64.sub
    rw [add_of_finite huf (by rw [neg_isFinite]; exact hqt_eq.1), toRat_neg, hqt_eq.2, hur]
    have hdiff : (m : Rat) + -((q * 10 ^ k : Nat) : Rat) = (r : Rat) := by
      have : r + q * 10 ^ k = m := by have := Nat.mul_comm q (10 ^ k); omega
      have : (r : Rat) + ((q * 10 ^ k : Nat) : Rat) = (m : Rat) := by exact_mod_cast this
      grind
    rw [hdiff]
    by_cases hrz : (r : Rat) = 0
    · rw [ite_eq_left hrz, zero_toRat]; exact ⟨zero_isFinite _, hrz.symm⟩
    · rw [ite_eq_right hrz]
      have hrlt53 : r < 2 ^ 53 := by
        have : 10 ^ k ≤ 10 ^ 14 := Nat.pow_le_pow_right (by decide) hk
        exact Nat.lt_trans hrm (Nat.lt_of_le_of_lt this (by decide : 10 ^ 14 < 2 ^ 53))
      have hrep : Rep binary64 (r : Rat) :=
        ⟨r, 0, hrlt53, by decide, Or.inl (by simp)⟩
      have hlim : Rat.abs (r : Rat) < overflowLimit := by
        rw [abs_of_nonneg Rat.natCast_nonneg]
        have : (r : Rat) ≤ pw 53 := by
          rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact_mod_cast Nat.le_of_lt hrlt53
        have hp53 := pw_le_overflowLimit (e := 53) (by decide)
        grind
      exact ⟨(ofRat_isFinite _).2 hlim, ofRat_exact hrep hlim⟩
  refine ⟨hq_lt, hrm, hdiv_trunc, hu1_spec.1, hu1_spec.2, ?_, ?_⟩
  · rw [isZero_iff_toRat hu1_spec.1, hu1_spec.2]
    exact ⟨fun h => Rat.natCast_inj.1 h, fun h => by rw [show r = 0 from h]; rfl⟩
  · intro hrz
    obtain ⟨h10f, h10r⟩ := ofInt_small (n := 10) (by decide)
    rw [mul_of_finite hu1_spec.1 h10f, hu1_spec.2, h10r, show ((10 : Int) : Rat) = 10 by decide +kernel]
    have hne : (r : Rat) * 10 ≠ 0 :=
      Rat.ne_of_gt (Rat.mul_pos (natCast_pos' (Nat.pos_of_ne_zero hrz)) (by decide))
    rw [ite_eq_right hne, show (10 : Rat) = ((10 : Nat) : Rat) from rfl, ← Rat.natCast_mul]
    have hlt53 : r * 10 < 2 ^ 53 := by
      have : 10 ^ k ≤ 10 ^ 14 := Nat.pow_le_pow_right (by decide) hk
      exact Nat.lt_of_lt_of_le (by omega : r * 10 < 10 ^ 14 * 10) (by decide : 10 ^ 14 * 10 ≤ 2 ^ 53)
    have hrep : Rep binary64 ((r * 10 : Nat) : Rat) :=
      ⟨r * 10, 0, hlt53, by decide, Or.inl (by simp)⟩
    have hlim : Rat.abs ((r * 10 : Nat) : Rat) < overflowLimit := by
      rw [abs_of_nonneg Rat.natCast_nonneg]
      have : ((r * 10 : Nat) : Rat) ≤ pw 53 := by
        rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact_mod_cast Nat.le_of_lt hlt53
      have hp53 := pw_le_overflowLimit (e := 53) (by decide)
      grind
    exact ⟨(ofRat_isFinite _).2 hlim, ofRat_exact hrep hlim⟩

end PyLean.Binary64
