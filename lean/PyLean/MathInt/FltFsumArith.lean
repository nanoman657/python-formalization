import PyLean.MathInt.FltRemainder
import PyLean.MathInt.FltIsclose
import PyLean.MathInt.FltFsumPaths

/-!
# IEEE-754 grid, rounding-neighbor, and Dekker `FastTwoSum` lemmas for `math.fsum`

Provides the exactness and rounding-boundary facts needed by `MathInt/FltFsum.lean` to prove
`FsumCorrectlyRounded`:
* `IsMult q e`: `q` is an integer multiple of `2^e`.
* `isMult_ofRat`: rounding preserves every coarse grid `2^e`.
* `ulpDir`, `stepDir`, `no_float_between`, `ofRat_eq_of_lt_half`, `ofRat_eq_adj_of_gt_half`,
  `ofRat_err_bound`: exact rounding-neighbor geometry (including the subnormal and `DBL_MAX` corners).
* `fastTwoSum_exact`: Dekker's `FastTwoSum` is exact whenever `|b| ≤ |a|` and `fl(a + b)` is finite.
-/

namespace PyLean.MathInt

open PyLean PyLean.Binary64 PyLean.Binary64.F64

/-! ## Basic rational / absolute-value helpers -/

theorem abs_triangle (a b : Rat) : Rat.abs (a + b) ≤ Rat.abs a + Rat.abs b := by
  rw [abs_eq_ite (a + b), abs_eq_ite a, abs_eq_ite b]
  split <;> split <;> split <;> grind

theorem abs_rev_triangle (a b : Rat) : Rat.abs a - Rat.abs b ≤ Rat.abs (a + b) := by
  rw [abs_eq_ite (a + b), abs_eq_ite a, abs_eq_ite b]
  split <;> split <;> split <;> grind

theorem abs_le_iff_rat {a b : Rat} : Rat.abs a ≤ b ↔ -b ≤ a ∧ a ≤ b := by
  rw [abs_eq_ite]
  split <;> constructor <;> intro h <;> grind

theorem abs_lt_iff_rat {a b : Rat} : Rat.abs a < b ↔ -b < a ∧ a < b := by
  rw [abs_eq_ite]
  split <;> constructor <;> intro h <;> grind

theorem overflowLimit_lt_pow1024 : overflowLimit < pw 1024 := by
  unfold overflowLimit
  have : pw 1024 = ((2 ^ 54 : Nat) : Rat) * pw 970 := by
    rw [← pw_natCast, ← pw_add]; congr 1
  rw [this]
  exact Rat.mul_lt_mul_of_pos_right
    (by decide : ((2 ^ 54 - 1 : Nat) : Rat) < ((2 ^ 54 : Nat) : Rat)) (pw_pos 970)

theorem pw53_eq (e : Int) :
    ((2 ^ 53 : Nat) : Rat) * pw e = ((2 ^ 52 : Nat) : Rat) * pw (e + 1) := by
  rw [pw_succ, ← Rat.mul_assoc]; congr 1
  exact_mod_cast (by decide : (2 ^ 53 : Nat) = 2 ^ 52 * 2)

theorem pw_lt_pw_iff {a b : Int} : pw a < pw b ↔ a < b := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hle
    exact absurd (pw_le (by omega : b ≤ a)) (Rat.not_le.2 h)
  · exact pw_lt

theorem pw_le_pw_iff {a b : Int} : pw a ≤ pw b ↔ a ≤ b := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hlt
    exact absurd (pw_lt (by omega : b < a)) (Rat.not_lt.2 h)
  · exact pw_le

theorem abs_toRat_eq {x : F64} (hx : x.isFinite = true) :
    Rat.abs x.toRat = (x.mant : Rat) * pw x.lsbExp := by
  have hm0 : 0 ≤ (x.mant : Rat) * pw x.lsbExp :=
    Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
  rw [toRat_of_finite hx]
  split
  · rw [abs_neg, abs_of_nonneg hm0]
  · rw [abs_of_nonneg hm0]

theorem abs_toRat_lt_pw53 {x : F64} (hx : x.isFinite = true) :
    Rat.abs x.toRat < ((2 ^ 53 : Nat) : Rat) * pw x.lsbExp := by
  rw [abs_toRat_eq hx]
  exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt x)) (pw_pos _)

theorem abs_toRat_ge_pw52 {x : F64} (hx : x.isFinite = true) (he : -1074 < x.lsbExp) :
    ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp ≤ Rat.abs x.toRat := by
  rw [abs_toRat_eq hx]
  have hm : 2 ^ 52 ≤ x.mant := by rcases mant_canon x with h | h; exact h; omega
  exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _))

theorem lsbExp_le_of_abs_le {a b : F64} (ha : a.isFinite = true) (hb : b.isFinite = true)
    (h : Rat.abs b.toRat ≤ Rat.abs a.toRat) : b.lsbExp ≤ a.lsbExp := by
  apply Classical.byContradiction
  intro hlt
  have hab : a.lsbExp + 1 ≤ b.lsbExp := by omega
  have hbmin : -1074 < b.lsbExp := by have := lsbExp_ge a; omega
  have h1 := abs_toRat_lt_pw53 ha
  have h2 := abs_toRat_ge_pw52 hb hbmin
  have h3 : ((2 ^ 52 : Nat) : Rat) * pw (a.lsbExp + 1) ≤ ((2 ^ 52 : Nat) : Rat) * pw b.lsbExp :=
    Rat.mul_le_mul_of_nonneg_left (pw_le hab) Rat.natCast_nonneg
  rw [pw53_eq a.lsbExp] at h1
  grind

/-! ## Grid multiples (`IsMult`) -/

/-- `q` is an integer multiple of `2^e`. -/
def IsMult (q : Rat) (e : Int) : Prop :=
  ∃ k : Int, q = (k : Rat) * pw e

theorem isMult_zero (e : Int) : IsMult 0 e := ⟨0, by simp⟩

theorem isMult_neg {q : Rat} {e : Int} (h : IsMult q e) : IsMult (-q) e := by
  obtain ⟨k, rfl⟩ := h
  exact ⟨-k, by rw [Rat.intCast_neg, Rat.neg_mul]⟩

theorem isMult_add {q1 q2 : Rat} {e : Int} (h1 : IsMult q1 e) (h2 : IsMult q2 e) :
    IsMult (q1 + q2) e := by
  obtain ⟨k1, rfl⟩ := h1
  obtain ⟨k2, rfl⟩ := h2
  exact ⟨k1 + k2, by rw [Rat.intCast_add, Rat.add_mul]⟩

theorem isMult_sub {q1 q2 : Rat} {e : Int} (h1 : IsMult q1 e) (h2 : IsMult q2 e) :
    IsMult (q1 - q2) e := by
  obtain ⟨k1, rfl⟩ := h1
  obtain ⟨k2, rfl⟩ := h2
  exact ⟨k1 - k2, by rw [Rat.intCast_sub]; grind⟩

theorem isMult_mono {q : Rat} {e e' : Int} (h : IsMult q e) (hle : e' ≤ e) : IsMult q e' := by
  obtain ⟨k, rfl⟩ := h
  have hp : pw e = ((2 ^ (e - e').toNat : Nat) : Rat) * pw e' := by
    rw [← pw_natCast, ← pw_add]; congr 1; omega
  refine ⟨k * ((2 ^ (e - e').toNat : Nat) : Int), ?_⟩
  rw [hp, Rat.intCast_mul, Rat.intCast_natCast, Rat.mul_assoc]

theorem isMult_toRat {x : F64} (hx : x.isFinite = true) : IsMult x.toRat x.lsbExp := by
  rw [toRat_of_finite hx]
  split
  · exact ⟨-(x.mant : Int), by rw [Rat.intCast_neg, Rat.intCast_natCast, Rat.neg_mul]⟩
  · exact ⟨(x.mant : Int), by rw [Rat.intCast_natCast]⟩

theorem isMult_toRat_tiny {x : F64} (hx : x.isFinite = true) : IsMult x.toRat (-1074) :=
  isMult_mono (isMult_toRat hx) (lsbExp_ge x)

theorem isMult_even_toRat {x : F64} (hx : x.isFinite = true) (he : x.mant % 2 = 0) :
    IsMult x.toRat (x.lsbExp + 1) := by
  have hm : x.mant = 2 * (x.mant / 2) := by omega
  rw [toRat_of_finite hx, hm, Rat.natCast_mul]
  split
  · refine ⟨-((x.mant / 2 : Nat) : Int), ?_⟩
    rw [Rat.intCast_neg, Rat.intCast_natCast, pw_succ]; grind
  · refine ⟨((x.mant / 2 : Nat) : Int), ?_⟩
    rw [Rat.intCast_natCast, pw_succ]; grind

theorem isMult_abs_ge {q : Rat} {e : Int} (h : IsMult q e) (hne : q ≠ 0) :
    pw e ≤ Rat.abs q := by
  obtain ⟨k, rfl⟩ := h
  have hk : k ≠ 0 := by intro hk0; subst hk0; simp at hne
  have ha : Rat.abs ((k : Rat) * pw e) = (k.natAbs : Rat) * pw e := by
    rw [abs_mul_pos _ (pw_pos e), abs_intCast]
  rw [ha]
  have h1 : (1 : Rat) ≤ (k.natAbs : Rat) := by
    have : (1 : Nat) ≤ k.natAbs := Nat.pos_of_ne_zero (Int.natAbs_ne_zero.2 hk)
    exact_mod_cast this
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos e))
  rwa [Rat.one_mul] at h2

theorem isMult_abs_le_sub {q : Rat} {e k : Int} (h : IsMult q e) (hne : q ≠ 0)
    (hlt : Rat.abs q < pw k) : Rat.abs q ≤ pw k - pw e := by
  have hge := isMult_abs_ge h hne
  have hek : e < k := pw_lt_pw_iff.1 (by grind)
  obtain ⟨z, rfl⟩ := h
  have hpk : pw k = ((2 ^ (k - e).toNat : Nat) : Rat) * pw e := by
    rw [← pw_natCast, ← pw_add]; congr 1; omega
  have ha : Rat.abs ((z : Rat) * pw e) = (z.natAbs : Rat) * pw e := by
    rw [abs_mul_pos _ (pw_pos e), abs_intCast]
  rw [ha] at hlt ⊢
  rw [hpk] at hlt ⊢
  have hzn : z.natAbs < 2 ^ (k - e).toNat :=
    Rat.natCast_lt_natCast.1 (Rat.lt_of_mul_lt_mul_right hlt (Rat.le_of_lt (pw_pos e)))
  have hler : ((z.natAbs + 1 : Nat) : Rat) ≤ ((2 ^ (k - e).toNat : Nat) : Rat) :=
    Rat.natCast_le_natCast.2 (by omega)
  rw [Rat.natCast_add] at hler
  have hm := Rat.mul_le_mul_of_nonneg_right hler (Rat.le_of_lt (pw_pos e))
  rw [Rat.add_mul, (by decide : ((1 : Nat) : Rat) = 1), Rat.one_mul] at hm
  have hsub : ((z.natAbs : Nat) : Rat) * pw e ≤ ((2 ^ (k - e).toNat : Nat) : Rat) * pw e - pw e := by grind
  exact hsub

theorem rep_of_isMult {q : Rat} {e : Int} (hm : IsMult q e) (he : -1074 ≤ e)
    (hlt : Rat.abs q < ((2 ^ 53 : Nat) : Rat) * pw e) : Rep binary64 q := by
  obtain ⟨k, rfl⟩ := hm
  have ha : Rat.abs ((k : Rat) * pw e) = (k.natAbs : Rat) * pw e := by
    rw [abs_mul_pos _ (pw_pos e), abs_intCast]
  rw [ha] at hlt
  have hk : k.natAbs < 2 ^ 53 :=
    Rat.natCast_lt_natCast.1 (Rat.lt_of_mul_lt_mul_right hlt (Rat.le_of_lt (pw_pos e)))
  have hrep := rep_of_grid hk he
  by_cases hneg : k < 0
  · have keq : (k : Rat) = -((k.natAbs : Nat) : Rat) := by
      have hk' : k = -(k.natAbs : Int) := by omega
      have hcast := congrArg (fun z : Int => (z : Rat)) hk'
      simpa [Rat.intCast_neg, Rat.intCast_natCast] using hcast
    rw [keq, Rat.neg_mul]
    exact rep_neg hrep
  · have keq : (k : Rat) = ((k.natAbs : Nat) : Rat) := by
      have hk' : k = (k.natAbs : Int) := by omega
      have hcast := congrArg (fun z : Int => (z : Rat)) hk'
      simpa [Rat.intCast_natCast] using hcast
    rw [keq]
    exact hrep

private theorem abs_q_lt_pw53_of_ofRat {q : Rat} (hf : (ofRat q).isFinite = true) :
    Rat.abs q < ((2 ^ 53 : Nat) : Rat) * pw (ofRat q).lsbExp := by
  have hlt_lim : Rat.abs q < overflowLimit := (ofRat_isFinite q).1 hf
  by_cases htop : (ofRat q).lsbExp = 971
  · rw [htop]
    have : overflowLimit < ((2 ^ 53 : Nat) : Rat) * pw 971 := by
      unfold overflowLimit
      rw [pw53_eq 971]
      have h1 : pw (971 + 1) = ((2 ^ 2 : Nat) : Rat) * pw 970 := by
        rw [← pw_natCast, ← pw_add]; congr 1
      rw [h1, ← Rat.mul_assoc]
      exact Rat.mul_lt_mul_of_pos_right
        (by exact_mod_cast (by decide : (2 ^ 54 - 1 : Nat) < 2 ^ 52 * 2 ^ 2) : ((2 ^ 54 - 1 : Nat) : Rat) < ((2 ^ 52 : Nat) : Rat) * ((2 ^ 2 : Nat) : Rat))
        (pw_pos 970)
    grind
  · have hle970 : (ofRat q).lsbExp ≤ 970 := by have := lsbExp_le _ hf; omega
    have hr := lsbExp_ge (ofRat q)
    have hpow_rep : Rep binary64 (((2 ^ 52 : Nat) : Rat) * pw ((ofRat q).lsbExp + 1)) :=
      rep_of_grid (by decide) (by omega)
    have hnear_p := ofRat_nearest_rep q hf hpow_rep
    have hnear_n := ofRat_nearest_rep q hf (rep_neg hpow_rep)
    have habs_r := abs_toRat_lt_pw53 hf
    rw [pw53_eq] at habs_r ⊢
    generalize ((2 ^ 52 : Nat) : Rat) * pw ((ofRat q).lsbExp + 1) = P at hnear_p hnear_n habs_r ⊢
    rw [abs_lt_iff_rat] at habs_r ⊢
    constructor
    · apply Classical.byContradiction
      intro hle
      have h1 : Rat.abs (q - -P) < Rat.abs (q - (ofRat q).toRat) := by
        rw [abs_eq_ite (q - -P), abs_eq_ite (q - (ofRat q).toRat)]
        split <;> split <;> grind
      grind
    · apply Classical.byContradiction
      intro hge
      have h1 : Rat.abs (q - P) < Rat.abs (q - (ofRat q).toRat) := by
        rw [abs_eq_ite (q - P), abs_eq_ite (q - (ofRat q).toRat)]
        split <;> split <;> grind
      grind

theorem isMult_ofRat {q : Rat} {e : Int} (hm : IsMult q e) (hf : (ofRat q).isFinite = true) :
    IsMult (ofRat q).toRat e := by
  rcases Int.le_total e (ofRat q).lsbExp with hle | hlt
  · exact isMult_mono (isMult_toRat hf) hle
  · have hr := lsbExp_ge (ofRat q)
    have hqlt := abs_q_lt_pw53_of_ofRat hf
    have hqlt_e : Rat.abs q < ((2 ^ 53 : Nat) : Rat) * pw e := by
      have h1 : pw (ofRat q).lsbExp ≤ pw e := pw_le hlt
      have h2 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.natCast_nonneg (a := 2 ^ 53))
      grind
    rw [ofRat_exact (rep_of_isMult hm (by omega) hqlt_e) ((ofRat_isFinite q).1 hf)]
    exact hm

/-! ## Rounding neighbors, gap-freeness, and half-ULP error bounds -/

/-- Sign multiplier: `-1` for negative (`true`), `+1` for nonnegative (`false`). -/
def sgn (neg : Bool) : Rat := if neg then -1 else 1

/-- Exponent of the spacing to the adjacent float in the given direction (`sameSign = true`
moves away from zero; `sameSign = false` moves toward zero). -/
def ulpDir (x : F64) (sameSign : Bool) : Int :=
  if sameSign then x.lsbExp
  else if x.mant = 2 ^ 52 ∧ -1074 < x.lsbExp then x.lsbExp - 1
  else x.lsbExp

/-- Signed step from `x` to its adjacent float in the direction indicated by `sameSign`. -/
def stepDir (x : F64) (sameSign : Bool) : Rat :=
  (if sameSign then sgn x.sign else -sgn x.sign) * pw (ulpDir x sameSign)

theorem abs_stepDir (x : F64) (sameSign : Bool) :
    Rat.abs (stepDir x sameSign) = pw (ulpDir x sameSign) := by
  unfold stepDir sgn
  rw [abs_mul_pos _ (pw_pos _)]
  have h1 : Rat.abs (1 : Rat) = 1 := abs_of_nonneg (by decide)
  cases sameSign <;> cases x.sign <;> simp [abs_neg, h1]

theorem ulpDir_ge (x : F64) (sameSign : Bool) : -1074 ≤ ulpDir x sameSign := by
  unfold ulpDir
  have := lsbExp_ge x
  split
  · exact this
  · split <;> omega

theorem ulpDir_le (x : F64) (hx : x.isFinite = true) (sameSign : Bool) : ulpDir x sameSign ≤ 971 := by
  unfold ulpDir
  have := lsbExp_le x hx
  split
  · exact this
  · split <;> omega

theorem ulpDir_le_lsbExp (x : F64) (sameSign : Bool) : ulpDir x sameSign ≤ x.lsbExp := by
  unfold ulpDir
  split
  · omega
  · split <;> omega

private theorem toRat_eq_sgn {x : F64} (hx : x.isFinite = true) :
    x.toRat = sgn x.sign * ((x.mant : Rat) * pw x.lsbExp) := by
  rw [toRat_of_finite hx]
  unfold sgn
  cases x.sign <;> simp <;> grind

private theorem rep_sgn_grid (neg : Bool) {N : Nat} {e : Int} (hN : N < 2 ^ 53) (he : -1074 ≤ e) :
    Rep binary64 (sgn neg * ((N : Rat) * pw e)) := by
  unfold sgn
  cases neg
  · simpa using rep_of_grid hN he
  · simp only [ite_true]
    rw [show (-1 : Rat) * ((N : Rat) * pw e) = -((N : Rat) * pw e) by grind]
    exact rep_neg (rep_of_grid hN he)

theorem adj_away_rep {x : F64} (hx : x.isFinite = true)
    (hmax : ¬ (x.mant = 2 ^ 53 - 1 ∧ x.lsbExp = 971)) :
    Rep binary64 (x.toRat + stepDir x true) ∧ Rat.abs (x.toRat + stepDir x true) < overflowLimit := by
  have hm := mant_lt x
  have he := lsbExp_ge x
  have hle := lsbExp_le x hx
  have hval : x.toRat + stepDir x true = sgn x.sign * (((x.mant + 1 : Nat) : Rat) * pw x.lsbExp) := by
    rw [toRat_eq_sgn hx]
    unfold stepDir ulpDir
    simp only [ite_true, Rat.natCast_add, (by decide : ((1 : Nat) : Rat) = 1)]
    grind
  rw [hval]
  have habs : Rat.abs (sgn x.sign * (((x.mant + 1 : Nat) : Rat) * pw x.lsbExp)) =
      ((x.mant + 1 : Nat) : Rat) * pw x.lsbExp := by
    unfold sgn
    have hp : 0 ≤ ((x.mant + 1 : Nat) : Rat) * pw x.lsbExp :=
      Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
    cases x.sign <;> simp only [ite_true, ite_false, Bool.false_eq_true]
    · rw [Rat.one_mul, abs_of_nonneg hp]
    · rw [show (-1 : Rat) * _ = -(((x.mant + 1 : Nat) : Rat) * pw x.lsbExp) by grind, abs_neg, abs_of_nonneg hp]
  by_cases hfull : x.mant + 1 = 2 ^ 53
  · have hlt971 : x.lsbExp < 971 := by omega
    have heq : ((x.mant + 1 : Nat) : Rat) * pw x.lsbExp = ((2 ^ 52 : Nat) : Rat) * pw (x.lsbExp + 1) := by
      rw [hfull, pw53_eq]
    refine ⟨?_, ?_⟩
    · rw [heq]; exact rep_sgn_grid x.sign (by decide) (by omega)
    · rw [habs, heq]
      have h1 : pw (x.lsbExp + 1) ≤ pw 971 := pw_le (by omega)
      have h2 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.natCast_nonneg (a := 2 ^ 52))
      have h3 : ((2 ^ 52 : Nat) : Rat) * pw 971 < overflowLimit := by
        unfold overflowLimit
        have h4 : pw 971 = 2 * pw 970 := pw_succ 970
        rw [h4, ← Rat.mul_assoc]
        exact Rat.mul_lt_mul_of_pos_right
          (by exact_mod_cast (by decide : (2 ^ 52 : Nat) * 2 < 2 ^ 54 - 1) : ((2 ^ 52 : Nat) : Rat) * 2 < ((2 ^ 54 - 1 : Nat) : Rat)) (pw_pos 970)
      grind
  · refine ⟨rep_sgn_grid x.sign (by omega) he, ?_⟩
    rw [habs]
    have h1 : ((x.mant + 1 : Nat) : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) :=
      Rat.natCast_le_natCast.2 (by omega)
    have h2 : pw x.lsbExp ≤ pw 971 := pw_le hle
    have h3 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos x.lsbExp))
    have h4 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.natCast_nonneg (a := 2 ^ 53 - 1))
    have h5 : ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 < overflowLimit := by
      unfold overflowLimit
      have h6 : pw 971 = 2 * pw 970 := pw_succ 970
      rw [h6, ← Rat.mul_assoc]
      exact Rat.mul_lt_mul_of_pos_right
        (by exact_mod_cast (by decide : (2 ^ 53 - 1 : Nat) * 2 < 2 ^ 54 - 1) : ((2 ^ 53 - 1 : Nat) : Rat) * 2 < ((2 ^ 54 - 1 : Nat) : Rat)) (pw_pos 970)
    grind

theorem adj_toward_rep {x : F64} (hx : x.isFinite = true) (hz : x.isZero = false) :
    Rep binary64 (x.toRat + stepDir x false) ∧ Rat.abs (x.toRat + stepDir x false) < overflowLimit := by
  have hm := mant_pos_of_not_zero hz
  have hm_lt := mant_lt x
  have he := lsbExp_ge x
  by_cases hpow : x.mant = 2 ^ 52 ∧ -1074 < x.lsbExp
  · have hp : pw x.lsbExp = 2 * pw (x.lsbExp - 1) := by
      have hs := pw_succ (x.lsbExp - 1)
      have heq : x.lsbExp - 1 + 1 = x.lsbExp := by omega
      rwa [heq] at hs
    have hval : x.toRat + stepDir x false =
        sgn x.sign * (((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1)) := by
      rw [toRat_eq_sgn hx]
      unfold stepDir ulpDir
      simp only [Bool.false_eq_true, ite_false, hpow, and_self, ite_true]
      rw [hp]
      have hc : ((2 ^ 52 : Nat) : Rat) * 2 - 1 = ((2 ^ 53 - 1 : Nat) : Rat) := by
        have h : ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 52 : Nat) : Rat) * 2 := by exact_mod_cast (by decide : (2 ^ 53 - 1 : Nat) + 1 = 2 ^ 52 * 2)
        grind
      calc sgn x.sign * (((2 ^ 52 : Nat) : Rat) * (2 * pw (x.lsbExp - 1))) + -sgn x.sign * pw (x.lsbExp - 1)
          = sgn x.sign * ((((2 ^ 52 : Nat) : Rat) * 2 - 1) * pw (x.lsbExp - 1)) := by grind
        _ = sgn x.sign * (((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1)) := by rw [hc]
    rw [hval]
    have habs : Rat.abs (sgn x.sign * (((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1))) < overflowLimit := by
      have hp0 : 0 ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1) :=
        Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
      have ha : Rat.abs (sgn x.sign * (((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1))) =
          ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1) := by
        unfold sgn; cases x.sign <;> simp only [ite_true, ite_false, Bool.false_eq_true]
        · rw [Rat.one_mul, abs_of_nonneg hp0]
        · rw [show (-1 : Rat) * _ = -(((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1)) by grind, abs_neg, abs_of_nonneg hp0]
      rw [ha]
      have h1 : pw (x.lsbExp - 1) ≤ pw 970 := pw_le (by have := lsbExp_le x hx; omega)
      have h2 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.natCast_nonneg (a := 2 ^ 53 - 1))
      have h3 : ((2 ^ 53 - 1 : Nat) : Rat) * pw 970 < overflowLimit := by
        unfold overflowLimit
        exact Rat.mul_lt_mul_of_pos_right
          (by decide : ((2 ^ 53 - 1 : Nat) : Rat) < ((2 ^ 54 - 1 : Nat) : Rat)) (pw_pos 970)
      grind
    exact ⟨rep_sgn_grid x.sign (by decide) (by omega), habs⟩
  · have hval : x.toRat + stepDir x false =
        sgn x.sign * (((x.mant - 1 : Nat) : Rat) * pw x.lsbExp) := by
      rw [toRat_eq_sgn hx]
      unfold stepDir ulpDir
      simp only [Bool.false_eq_true, ite_false, hpow]
      have hsub : ((x.mant - 1 : Nat) : Rat) = (x.mant : Rat) - 1 := by
        have := Nat.sub_add_cancel (by omega : 1 ≤ x.mant)
        have : ((x.mant - 1 : Nat) : Rat) + 1 = (x.mant : Rat) := by exact_mod_cast this
        grind
      rw [hsub]; grind
    rw [hval]
    have habs : Rat.abs (sgn x.sign * (((x.mant - 1 : Nat) : Rat) * pw x.lsbExp)) ≤ Rat.abs x.toRat := by
      have hp0 : 0 ≤ ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp :=
        Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
      have ha : Rat.abs (sgn x.sign * (((x.mant - 1 : Nat) : Rat) * pw x.lsbExp)) =
          ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp := by
        unfold sgn; cases x.sign <;> simp only [ite_true, ite_false, Bool.false_eq_true]
        · rw [Rat.one_mul, abs_of_nonneg hp0]
        · rw [show (-1 : Rat) * _ = -(((x.mant - 1 : Nat) : Rat) * pw x.lsbExp) by grind, abs_neg, abs_of_nonneg hp0]
      rw [ha, abs_toRat_eq hx]
      exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
    exact ⟨rep_sgn_grid x.sign (by omega) he, by have := abs_toRat_lt hx; grind⟩

private theorem not_between_mult {a q : Rat} {e : Int} (ha : IsMult a e) (hq : IsMult q e) :
    ¬ (a < q ∧ q < a + pw e) := by
  intro ⟨h1, h2⟩
  obtain ⟨k, rfl⟩ := ha
  obtain ⟨j, rfl⟩ := hq
  have h2' : (j : Rat) * pw e < ((k + 1 : Int) : Rat) * pw e := by
    rw [Rat.intCast_add, Rat.intCast_one, Rat.add_mul, Rat.one_mul]; exact h2
  have hk1 : k < j := Rat.intCast_lt_intCast.1 (Rat.lt_of_mul_lt_mul_right h1 (Rat.le_of_lt (pw_pos e)))
  have hk2 : j < k + 1 := Rat.intCast_lt_intCast.1 (Rat.lt_of_mul_lt_mul_right h2' (Rat.le_of_lt (pw_pos e)))
  omega

private theorem lsbExp_ge_of_abs_gt_pw52 {z : F64} {e : Int} (hz : z.isFinite = true)
    (h : ((2 ^ 52 : Nat) : Rat) * pw e < Rat.abs z.toRat) : e ≤ z.lsbExp := by
  apply Classical.byContradiction
  intro hlt
  have h1 := abs_toRat_lt_pw53 hz
  rw [pw53_eq] at h1
  have h2 : pw (z.lsbExp + 1) ≤ pw e := pw_le (by omega)
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.natCast_nonneg (a := 2 ^ 52))
  grind

theorem no_float_between {x z : F64} (hx : x.isFinite = true) (hzx : x.isZero = false)
    (hz : z.isFinite = true) (sameSign : Bool) :
    ¬ ((x.toRat < z.toRat ∧ z.toRat < x.toRat + stepDir x sameSign) ∨
       (x.toRat + stepDir x sameSign < z.toRat ∧ z.toRat < x.toRat)) := by
  intro hbtw
  have hmx_mult : IsMult x.toRat (ulpDir x sameSign) :=
    isMult_mono (isMult_toRat hx) (ulpDir_le_lsbExp x sameSign)
  have hstep_mult : IsMult (x.toRat + stepDir x sameSign) (ulpDir x sameSign) := by
    unfold stepDir sgn
    cases sameSign <;> cases x.sign <;>
      simp only [ite_true, ite_false, Bool.false_eq_true, Rat.neg_mul, Rat.one_mul]
    · exact isMult_add hmx_mult ⟨-1, by simp; grind⟩
    · exact isMult_add hmx_mult ⟨1, by simp⟩
    · exact isMult_add hmx_mult ⟨1, by simp⟩
    · exact isMult_add hmx_mult ⟨-1, by simp; grind⟩
  have hzm_ge : ulpDir x sameSign ≤ z.lsbExp := by
    cases sameSign
    · have hm := mant_pos_of_not_zero hzx
      have hge_x : Rat.abs (x.toRat + stepDir x false) < Rat.abs z.toRat := by
        have hax := abs_toRat_eq hx
        have hneg : x.sign = true → x.toRat < 0 ∧ stepDir x false = pw (ulpDir x false) := by
          intro hs; refine ⟨by rw [toRat_neg_iff_sign hx hzx]; exact hs, ?_⟩; unfold stepDir sgn; simp [hs]
        have hpos : x.sign = false → 0 < x.toRat ∧ stepDir x false = -pw (ulpDir x false) := by
          intro hs
          have hne0 : x.toRat ≠ 0 := by intro h0; rw [(isZero_iff_toRat hx).2 h0] at hzx; cases hzx
          have hge0 : 0 ≤ x.toRat := by rw [toRat_of_finite hx, hs]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
          refine ⟨by grind, ?_⟩; unfold stepDir sgn; simp [hs]; grind
        have hu_le : pw (ulpDir x false) ≤ Rat.abs x.toRat := by
          rw [hax]
          have h1 : pw (ulpDir x false) ≤ pw x.lsbExp := pw_le (ulpDir_le_lsbExp x false)
          have h2 : (1 : Rat) ≤ (x.mant : Rat) := by exact_mod_cast hm
          have h3 := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt (pw_pos x.lsbExp))
          rw [Rat.one_mul] at h3; grind
        cases hs : x.sign
        · obtain ⟨hp, hsd⟩ := hpos hs
          rw [hsd] at hbtw ⊢
          have := pw_pos (ulpDir x false)
          rw [abs_of_nonneg (Rat.le_of_lt hp)] at hu_le
          rcases hbtw with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · grind
          · rw [abs_of_nonneg (by grind : 0 ≤ x.toRat + -pw (ulpDir x false)), abs_of_nonneg (by grind : 0 ≤ z.toRat)]; grind
        · obtain ⟨hn, hsd⟩ := hneg hs
          rw [hsd] at hbtw ⊢
          have := pw_pos (ulpDir x false)
          rw [abs_of_nonpos (Rat.le_of_lt hn)] at hu_le
          rcases hbtw with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · rw [abs_of_nonpos (by grind : x.toRat + pw (ulpDir x false) ≤ 0), abs_of_nonpos (by grind : z.toRat ≤ 0)]; grind
          · grind
      by_cases hpow : x.mant = 2 ^ 52 ∧ -1074 < x.lsbExp
      · have hu : ulpDir x false = x.lsbExp - 1 := by unfold ulpDir; simp [hpow]
        rw [hu]
        apply lsbExp_ge_of_abs_gt_pw52 hz
        have hstep_abs : Rat.abs (x.toRat + stepDir x false) = ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1) := by
          have hp : pw x.lsbExp = 2 * pw (x.lsbExp - 1) := by
            have hs := pw_succ (x.lsbExp - 1); rwa [show x.lsbExp - 1 + 1 = x.lsbExp by omega] at hs
          rw [toRat_eq_sgn hx]; unfold stepDir; rw [hu]
          simp only [Bool.false_eq_true, ite_false]
          have hc : ((2 ^ 52 : Nat) : Rat) * 2 - 1 = ((2 ^ 53 - 1 : Nat) : Rat) := by
            have h : ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 52 : Nat) : Rat) * 2 := by exact_mod_cast (by decide : (2 ^ 53 - 1 : Nat) + 1 = 2 ^ 52 * 2)
            grind
          rw [hpow.1, hp]
          have heq : sgn x.sign * (((2 ^ 52 : Nat) : Rat) * (2 * pw (x.lsbExp - 1))) + -sgn x.sign * pw (x.lsbExp - 1) =
              sgn x.sign * (((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1)) := by
            rw [← hc]; grind
          rw [heq]; unfold sgn
          have hp0 : 0 ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1) :=
            Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
          cases x.sign <;> simp only [ite_true, ite_false, Bool.false_eq_true]
          · rw [Rat.one_mul, abs_of_nonneg hp0]
          · rw [show (-1 : Rat) * _ = -(((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1)) by grind, abs_neg, abs_of_nonneg hp0]
        have hle : ((2 ^ 52 : Nat) : Rat) * pw (x.lsbExp - 1) ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw (x.lsbExp - 1) :=
          Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by decide)) (Rat.le_of_lt (pw_pos _))
        grind
      · have hu : ulpDir x false = x.lsbExp := by unfold ulpDir; simp [hpow]
        rw [hu]
        by_cases hmin : x.lsbExp = -1074
        · rw [hmin]; exact lsbExp_ge z
        · have hm52 : 2 ^ 52 + 1 ≤ x.mant := by
            have := mant_canon x; have := lsbExp_ge x; omega
          apply lsbExp_ge_of_abs_gt_pw52 hz
          have hstep_abs : Rat.abs (x.toRat + stepDir x false) = ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp := by
            rw [toRat_eq_sgn hx]; unfold stepDir; rw [hu]
            simp only [Bool.false_eq_true, ite_false]
            have hsub : ((x.mant - 1 : Nat) : Rat) = (x.mant : Rat) - 1 := by
              have : ((x.mant - 1 : Nat) : Rat) + 1 = (x.mant : Rat) := by
                exact_mod_cast Nat.sub_add_cancel (by omega : 1 ≤ x.mant)
              grind
            have heq : sgn x.sign * ((x.mant : Rat) * pw x.lsbExp) + -sgn x.sign * pw x.lsbExp =
                sgn x.sign * (((x.mant - 1 : Nat) : Rat) * pw x.lsbExp) := by rw [hsub]; grind
            rw [heq]; unfold sgn
            have hp0 : 0 ≤ ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp :=
              Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
            cases x.sign <;> simp only [ite_true, ite_false, Bool.false_eq_true]
            · rw [Rat.one_mul, abs_of_nonneg hp0]
            · rw [show (-1 : Rat) * _ = -(((x.mant - 1 : Nat) : Rat) * pw x.lsbExp) by grind, abs_neg, abs_of_nonneg hp0]
          have hle : ((2 ^ 52 : Nat) : Rat) * pw x.lsbExp ≤ ((x.mant - 1 : Nat) : Rat) * pw x.lsbExp :=             Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pw_pos _))
          grind
    · have hu : ulpDir x true = x.lsbExp := rfl
      rw [hu]
      by_cases hmin : x.lsbExp = -1074
      · rw [hmin]; exact lsbExp_ge z
      · apply lsbExp_ge_of_abs_gt_pw52 hz
        have habs : Rat.abs x.toRat < Rat.abs z.toRat := by
          cases hs : x.sign
          · have hge0 : 0 ≤ x.toRat := by
              rw [toRat_of_finite hx, hs]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
            have hsd : stepDir x true = pw x.lsbExp := by unfold stepDir sgn; simp [hs, hu]
            rw [hsd] at hbtw; have := pw_pos x.lsbExp
            rcases hbtw with ⟨h1, _⟩ | ⟨h1, h2⟩
            · rw [abs_of_nonneg hge0, abs_of_nonneg (by grind)]; exact h1
            · grind
          · have hlt0 : x.toRat < 0 := by rw [toRat_neg_iff_sign hx hzx]; exact hs
            have hsd : stepDir x true = -pw x.lsbExp := by unfold stepDir sgn; simp [hs, hu]; grind
            rw [hsd] at hbtw; have := pw_pos x.lsbExp
            rcases hbtw with ⟨h1, h2⟩ | ⟨_, h2⟩
            · grind
            · rw [abs_of_nonpos (Rat.le_of_lt hlt0), abs_of_nonpos (by grind)]; grind
        have hm52 := abs_toRat_ge_pw52 hx (by have := lsbExp_ge x; omega)
        grind
  have hzm_mult : IsMult z.toRat (ulpDir x sameSign) := isMult_mono (isMult_toRat hz) hzm_ge
  rcases hbtw with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · have hsd_pos : 0 < stepDir x sameSign := by grind
    have hsd : stepDir x sameSign = pw (ulpDir x sameSign) := by
      have := abs_stepDir x sameSign; rwa [abs_of_nonneg (Rat.le_of_lt hsd_pos)] at this
    rw [hsd] at h2
    exact not_between_mult hmx_mult hzm_mult ⟨h1, h2⟩
  · have hsd_neg : stepDir x sameSign < 0 := by grind
    have hsd : stepDir x sameSign = -pw (ulpDir x sameSign) := by
      have := abs_stepDir x sameSign; rw [abs_of_nonpos (Rat.le_of_lt hsd_neg)] at this; grind
    have hb : (x.toRat + stepDir x sameSign) + pw (ulpDir x sameSign) = x.toRat := by rw [hsd]; grind
    exact not_between_mult hstep_mult hzm_mult ⟨h1, by rwa [hb]⟩

theorem ofRat_eq_of_lt_half {x : F64} {δ : Rat} {sameSign : Bool}
    (hx : x.isFinite = true) (hzx : x.isZero = false)
    (hdir : (0 < stepDir x sameSign ∧ 0 < δ) ∨ (stepDir x sameSign < 0 ∧ δ < 0))
    (hlt : Rat.abs δ < pw (ulpDir x sameSign - 1))
    (hlim : Rat.abs (x.toRat + δ) < overflowLimit) :
    ofRat (x.toRat + δ) = x := by
  have hr : (ofRat (x.toRat + δ)).isFinite = true := (ofRat_isFinite _).2 hlim
  have hnear := ofRat_nearest (x.toRat + δ) hr hx
  have h2pw : pw (ulpDir x sameSign) = 2 * pw (ulpDir x sameSign - 1) := by
    have hs := pw_succ (ulpDir x sameSign - 1)
    rwa [show ulpDir x sameSign - 1 + 1 = ulpDir x sameSign by omega] at hs
  have hdist_x : (x.toRat + δ) - x.toRat = δ := by grind
  rw [hdist_x] at hnear
  have hno := no_float_between hx hzx hr sameSign
  have hval : (ofRat (x.toRat + δ)).toRat = x.toRat := by
    have habs_sd := abs_stepDir x sameSign
    rcases hdir with ⟨hsd_pos, hδ_pos⟩ | ⟨hsd_neg, hδ_neg⟩
    · have hsd : stepDir x sameSign = pw (ulpDir x sameSign) := by
        rwa [abs_of_nonneg (Rat.le_of_lt hsd_pos)] at habs_sd
      rw [abs_of_nonneg (Rat.le_of_lt hδ_pos)] at hlt hnear
      rw [abs_eq_ite] at hnear
      have heq_r : (ofRat (x.toRat + δ)).toRat = x.toRat := by
        split at hnear
        · by_cases hgt : x.toRat < (ofRat (x.toRat + δ)).toRat
          · exact absurd (Or.inl ⟨hgt, by grind⟩) hno
          · grind
        · by_cases hgt : x.toRat < (ofRat (x.toRat + δ)).toRat
          · exact absurd (Or.inl ⟨hgt, by grind⟩) hno
          · grind
      exact heq_r
    · have hsd : stepDir x sameSign = -pw (ulpDir x sameSign) := by
        have := abs_of_nonpos (Rat.le_of_lt hsd_neg); rw [this] at habs_sd; grind
      rw [abs_of_nonpos (Rat.le_of_lt hδ_neg)] at hlt hnear
      rw [abs_eq_ite] at hnear
      split at hnear
      · by_cases hlt_r : (ofRat (x.toRat + δ)).toRat < x.toRat
        · exact absurd (Or.inr ⟨by grind, hlt_r⟩) hno
        · grind
      · by_cases hlt_r : (ofRat (x.toRat + δ)).toRat < x.toRat
        · exact absurd (Or.inr ⟨by grind, hlt_r⟩) hno
        · grind
  exact (toRat_inj hx hr hzx hval.symm).symm

theorem ofRat_eq_adj_of_gt_half {x : F64} {δ : Rat} {sameSign : Bool}
    (hx : x.isFinite = true) (hzx : x.isZero = false)
    (hdir : (0 < stepDir x sameSign ∧ 0 < δ) ∨ (stepDir x sameSign < 0 ∧ δ < 0))
    (hgt : pw (ulpDir x sameSign - 1) < Rat.abs δ)
    (hlt : Rat.abs δ < pw (ulpDir x sameSign))
    (hadj : Rep binary64 (x.toRat + stepDir x sameSign) ∧ Rat.abs (x.toRat + stepDir x sameSign) < overflowLimit)
    (hne0 : x.toRat + stepDir x sameSign ≠ 0) :
    ofRat (x.toRat + δ) = ofRat (x.toRat + stepDir x sameSign) := by
  have ha_fin : (ofRat (x.toRat + stepDir x sameSign)).isFinite = true := (ofRat_isFinite _).2 hadj.2
  have ha_val : (ofRat (x.toRat + stepDir x sameSign)).toRat = x.toRat + stepDir x sameSign :=
    ofRat_exact hadj.1 hadj.2
  have ha_nz : (ofRat (x.toRat + stepDir x sameSign)).isZero = false := by
    cases hz : (ofRat (x.toRat + stepDir x sameSign)).isZero
    · rfl
    · exfalso; exact hne0 (by rw [← ha_val]; exact toRat_of_isZero hz)
  have habs_sd := abs_stepDir x sameSign
  have hlim : Rat.abs (x.toRat + δ) < overflowLimit := by
    have hax := abs_toRat_lt hx
    have ha := hadj.2
    rw [abs_lt_iff_rat] at hax ha ⊢
    rcases hdir with ⟨hsd_pos, hδ_pos⟩ | ⟨hsd_neg, hδ_neg⟩
    · have hsd : stepDir x sameSign = pw (ulpDir x sameSign) := by
        rwa [abs_of_nonneg (Rat.le_of_lt hsd_pos)] at habs_sd
      rw [abs_of_nonneg (Rat.le_of_lt hδ_pos)] at hlt
      grind
    · have hsd : stepDir x sameSign = -pw (ulpDir x sameSign) := by
        have := abs_of_nonpos (Rat.le_of_lt hsd_neg); rw [this] at habs_sd; grind
      rw [abs_of_nonpos (Rat.le_of_lt hδ_neg)] at hlt
      grind
  have hr : (ofRat (x.toRat + δ)).isFinite = true := (ofRat_isFinite _).2 hlim
  have hnear := ofRat_nearest (x.toRat + δ) hr ha_fin
  rw [ha_val] at hnear
  have h2pw : pw (ulpDir x sameSign) = 2 * pw (ulpDir x sameSign - 1) := by
    have hs := pw_succ (ulpDir x sameSign - 1)
    rwa [show ulpDir x sameSign - 1 + 1 = ulpDir x sameSign by omega] at hs
  have hno := no_float_between hx hzx hr sameSign
  have hval : (ofRat (x.toRat + δ)).toRat = x.toRat + stepDir x sameSign := by
    rcases hdir with ⟨hsd_pos, hδ_pos⟩ | ⟨hsd_neg, hδ_neg⟩
    · have hsd : stepDir x sameSign = pw (ulpDir x sameSign) := by
        rwa [abs_of_nonneg (Rat.le_of_lt hsd_pos)] at habs_sd
      rw [abs_of_nonneg (Rat.le_of_lt hδ_pos)] at hgt hlt
      have hda : Rat.abs ((x.toRat + δ) - (x.toRat + stepDir x sameSign)) = pw (ulpDir x sameSign) - δ := by
        rw [abs_of_nonpos (by grind)]; grind
      have hnearp : (x.toRat + δ) - (ofRat (x.toRat + δ)).toRat ≤ pw (ulpDir x sameSign) - δ ∧
          -(pw (ulpDir x sameSign) - δ) ≤ (x.toRat + δ) - (ofRat (x.toRat + δ)).toRat := by
        rw [← hda]; exact ⟨by have := abs_le_iff_rat.1 hnear; exact this.2, by have := abs_le_iff_rat.1 hnear; exact this.1⟩
      have hnear' := hnearp; clear hnearp
      by_cases hlt_r : (ofRat (x.toRat + δ)).toRat < x.toRat + stepDir x sameSign
      · by_cases hgt_x : x.toRat < (ofRat (x.toRat + δ)).toRat
        · exact absurd (Or.inl ⟨hgt_x, hlt_r⟩) hno
        · grind
      · grind
    · have hsd : stepDir x sameSign = -pw (ulpDir x sameSign) := by
        have := abs_of_nonpos (Rat.le_of_lt hsd_neg); rw [this] at habs_sd; grind
      rw [abs_of_nonpos (Rat.le_of_lt hδ_neg)] at hgt hlt
      have hda : Rat.abs ((x.toRat + δ) - (x.toRat + stepDir x sameSign)) = pw (ulpDir x sameSign) + δ := by
        rw [abs_of_nonneg (by grind)]; grind
      rw [hda] at hnear
      have hnear' := abs_le_iff_rat.1 hnear
      by_cases hgt_r : x.toRat + stepDir x sameSign < (ofRat (x.toRat + δ)).toRat
      · by_cases hlt_x : (ofRat (x.toRat + δ)).toRat < x.toRat
        · exact absurd (Or.inr ⟨hgt_r, hlt_x⟩) hno
        · grind
      · grind
  exact (toRat_inj ha_fin hr ha_nz (by rw [ha_val, hval])).symm

theorem stepDir_dir_of_sameSign {hi : F64} {δ : Rat} (hhi : hi.isFinite = true)
    (hz : hi.isZero = false) (hδ : δ ≠ 0) :
    let sameSign := decide ((hi.toRat < 0) = (δ < 0))
    (0 < stepDir hi sameSign ∧ 0 < δ) ∨ (stepDir hi sameSign < 0 ∧ δ < 0) := by
  have hs := toRat_neg_iff_sign hhi hz
  have hp := pw_pos (ulpDir hi (decide ((hi.toRat < 0) = (δ < 0))))
  dsimp only
  by_cases hneg : δ < 0
  · right
    cases hsn : hi.sign
    · have hnn : ¬ hi.toRat < 0 := by rw [hs, hsn]; decide
      refine ⟨?_, hneg⟩; unfold stepDir sgn; simp [hneg, hnn, hsn]; grind
    · have hlt : hi.toRat < 0 := by rw [hs, hsn]
      refine ⟨?_, hneg⟩; unfold stepDir sgn; simp [hneg, hlt, hsn]; grind
  · left
    have hpos : 0 < δ := by grind
    cases hsn : hi.sign
    · have hnn : ¬ hi.toRat < 0 := by rw [hs, hsn]; decide
      refine ⟨?_, hpos⟩; unfold stepDir sgn; simp [hneg, hnn, hsn]; grind
    · have hlt : hi.toRat < 0 := by rw [hs, hsn]
      refine ⟨?_, hpos⟩; unfold stepDir sgn; simp [hneg, hlt, hsn]; grind

theorem ofRat_err_bound {hi : F64} {δ : Rat} (hhi : hi.isFinite = true) (hz : hi.isZero = false)
    (hδ : δ ≠ 0) (heq : hi = ofRat (hi.toRat + δ)) :
    let sameSign := decide ((hi.toRat < 0) = (δ < 0))
    Rat.abs δ ≤ pw (ulpDir hi sameSign - 1) ∧
    (hi.mant = 2 ^ 53 - 1 ∧ hi.lsbExp = 971 ∧ sameSign = true →
      Rat.abs δ < pw (ulpDir hi sameSign - 1)) ∧
    (hi.mant % 2 = 1 → Rat.abs δ < pw (ulpDir hi sameSign - 1)) := by
  let sameSign := decide ((hi.toRat < 0) = (δ < 0))
  have hdir : (0 < stepDir hi sameSign ∧ 0 < δ) ∨ (stepDir hi sameSign < 0 ∧ δ < 0) :=
    stepDir_dir_of_sameSign hhi hz hδ
  have h2pw : pw (ulpDir hi sameSign) = 2 * pw (ulpDir hi sameSign - 1) := by
    have hs := pw_succ (ulpDir hi sameSign - 1)
    rwa [show ulpDir hi sameSign - 1 + 1 = ulpDir hi sameSign by omega] at hs
  have hpos_pw := pw_pos (ulpDir hi sameSign - 1)
  have habs_sd := abs_stepDir hi sameSign
  by_cases hcorner : hi.mant = 2 ^ 53 - 1 ∧ hi.lsbExp = 971 ∧ sameSign = true
  · have hlt_lim : Rat.abs (hi.toRat + δ) < overflowLimit :=
      (ofRat_isFinite _).1 (by rw [← heq]; exact hhi)
    have hu : ulpDir hi sameSign = 971 := by unfold ulpDir; simp [hcorner.2.2, hcorner.2.1]
    have hhi_abs : Rat.abs hi.toRat = ((2 ^ 54 - 2 : Nat) : Rat) * pw 970 := by
      rw [abs_toRat_eq hhi, hcorner.1, hcorner.2.1, show pw 971 = 2 * pw 970 from pw_succ 970, ← Rat.mul_assoc]
      congr 1; exact_mod_cast (by decide : (2 ^ 53 - 1 : Nat) * 2 = 2 ^ 54 - 2)
    have hsum_abs : Rat.abs (hi.toRat + δ) = Rat.abs hi.toRat + Rat.abs δ := by
      have hss : (hi.toRat < 0) = (δ < 0) := of_decide_eq_true hcorner.2.2
      rw [abs_eq_ite (hi.toRat + δ), abs_eq_ite hi.toRat, abs_eq_ite δ]
      split <;> split <;> split <;> grind
    have hlt_970 : Rat.abs δ < pw 970 := by
      rw [hsum_abs, hhi_abs] at hlt_lim
      unfold overflowLimit at hlt_lim
      have hc : ((2 ^ 54 - 1 : Nat) : Rat) - ((2 ^ 54 - 2 : Nat) : Rat) = 1 := by
        have hnat : (2 ^ 54 - 2 : Nat) + 1 = 2 ^ 54 - 1 := by decide
        have hrat : ((2 ^ 54 - 2 : Nat) : Rat) + 1 = ((2 ^ 54 - 1 : Nat) : Rat) := by exact_mod_cast hnat
        grind
      have : ((2 ^ 54 - 2 : Nat) : Rat) * pw 970 + pw 970 = ((2 ^ 54 - 1 : Nat) : Rat) * pw 970 := by
        calc ((2 ^ 54 - 2 : Nat) : Rat) * pw 970 + pw 970
            = (((2 ^ 54 - 2 : Nat) : Rat) + 1) * pw 970 := by grind
          _ = ((2 ^ 54 - 1 : Nat) : Rat) * pw 970 := by rw [← hc]; grind
      grind
    dsimp only
    rw [show ulpDir hi (decide ((hi.toRat < 0) = (δ < 0))) = 971 from hu]
    exact ⟨Rat.le_of_lt hlt_970, fun _ => hlt_970, fun _ => hlt_970⟩
  · have hadj : Rep binary64 (hi.toRat + stepDir hi sameSign) ∧
        Rat.abs (hi.toRat + stepDir hi sameSign) < overflowLimit := by
      cases hs : sameSign
      · exact adj_toward_rep hhi hz
      · apply adj_away_rep hhi
        intro ⟨hm, he⟩; exact hcorner ⟨hm, he, hs⟩
    have ha_fin : (ofRat (hi.toRat + stepDir hi sameSign)).isFinite = true :=
      (ofRat_isFinite _).2 hadj.2
    have ha_val : (ofRat (hi.toRat + stepDir hi sameSign)).toRat = hi.toRat + stepDir hi sameSign :=
      ofRat_exact hadj.1 hadj.2
    have hnear := ofRat_nearest (hi.toRat + δ) (by rw [← heq]; exact hhi) ha_fin
    rw [← heq, ha_val] at hnear
    have hle : Rat.abs δ ≤ pw (ulpDir hi sameSign - 1) := by
      rcases hdir with ⟨hsd_pos, hδ_pos⟩ | ⟨hsd_neg, hδ_neg⟩
      · have hsd : stepDir hi sameSign = pw (ulpDir hi sameSign) := by
          rwa [abs_of_nonneg (Rat.le_of_lt hsd_pos)] at habs_sd
        rw [abs_of_nonneg (Rat.le_of_lt hδ_pos)]
        have e1 : (hi.toRat + δ) - hi.toRat = δ := by grind
        have e2 : (hi.toRat + δ) - (hi.toRat + stepDir hi sameSign) = δ - pw (ulpDir hi sameSign) := by
          rw [hsd]; grind
        rw [e1, e2, abs_of_nonneg (Rat.le_of_lt hδ_pos), abs_eq_ite] at hnear
        split at hnear <;> grind
      · have hsd : stepDir hi sameSign = -pw (ulpDir hi sameSign) := by
          have := abs_of_nonpos (Rat.le_of_lt hsd_neg); rw [this] at habs_sd; grind
        rw [abs_of_nonpos (Rat.le_of_lt hδ_neg)]
        have e1 : (hi.toRat + δ) - hi.toRat = δ := by grind
        have e2 : (hi.toRat + δ) - (hi.toRat + stepDir hi sameSign) = δ + pw (ulpDir hi sameSign) := by
          rw [hsd]; grind
        rw [e1, e2, abs_of_nonpos (Rat.le_of_lt hδ_neg), abs_eq_ite] at hnear
        split at hnear <;> grind
    refine ⟨hle, fun hc => absurd hc hcorner, fun hodd => ?_⟩
    apply Classical.byContradiction
    intro hnl
    have heq_half : Rat.abs δ = pw (ulpDir hi sameSign - 1) := by grind
    have htie_eq : Rat.abs ((hi.toRat + δ) - (ofRat (hi.toRat + δ)).toRat) =
        Rat.abs ((hi.toRat + δ) - (ofRat (hi.toRat + stepDir hi sameSign)).toRat) := by
      rw [← heq, ha_val]
      rcases hdir with ⟨hsd_pos, hδ_pos⟩ | ⟨hsd_neg, hδ_neg⟩
      · have hsd : stepDir hi sameSign = pw (ulpDir hi sameSign) := by
          rwa [abs_of_nonneg (Rat.le_of_lt hsd_pos)] at habs_sd
        rw [abs_of_nonneg (Rat.le_of_lt hδ_pos)] at heq_half
        rw [show (hi.toRat + δ) - hi.toRat = δ by grind,
            show (hi.toRat + δ) - (hi.toRat + stepDir hi sameSign) = δ - pw (ulpDir hi sameSign) by rw [hsd]; grind,
            abs_of_nonneg (Rat.le_of_lt hδ_pos), abs_of_nonpos (by grind)]
        grind
      · have hsd : stepDir hi sameSign = -pw (ulpDir hi sameSign) := by
          have := abs_of_nonpos (Rat.le_of_lt hsd_neg); rw [this] at habs_sd; grind
        rw [abs_of_nonpos (Rat.le_of_lt hδ_neg)] at heq_half
        rw [show (hi.toRat + δ) - hi.toRat = δ by grind,
            show (hi.toRat + δ) - (hi.toRat + stepDir hi sameSign) = δ + pw (ulpDir hi sameSign) by rw [hsd]; grind,
            abs_of_nonpos (Rat.le_of_lt hδ_neg), abs_of_nonneg (by grind)]
        grind
    have hne : (ofRat (hi.toRat + stepDir hi sameSign)).toRat ≠ (ofRat (hi.toRat + δ)).toRat := by
      rw [← heq, ha_val]
      have hsd_ne : stepDir hi sameSign ≠ 0 := by
        rcases hdir with ⟨h, _⟩ | ⟨h, _⟩ <;> grind
      grind
    have heven := ofRat_tie (hi.toRat + δ) (by rw [← heq]; exact hhi) ha_fin htie_eq hne
    rw [← heq] at heven
    omega

/-! ## Dekker `FastTwoSum` exactness -/

private theorem add_exact_of_sterbenz_opp {a b : F64}
    (ha : a.isFinite = true) (hb : b.isFinite = true)
    (hopp : a.sign ≠ b.sign)
    (hle : Rat.abs b.toRat ≤ Rat.abs a.toRat)
    (hle2 : Rat.abs a.toRat ≤ 2 * Rat.abs b.toRat) :
    Rep binary64 (a.toRat + b.toRat) := by
  have hst := sterbenz (a := a.abs) (b := b.abs)
    (by rw [abs_isFinite]; exact ha) (by rw [abs_isFinite]; exact hb)
    (abs_fields a).1 (abs_fields b).1
    (by rw [abs_toRat, abs_toRat]; exact hle)
    (by rw [abs_toRat, abs_toRat]; exact hle2)
  rw [abs_toRat, abs_toRat] at hst
  cases hsa : a.sign <;> cases hsb : b.sign
  · exact absurd (by rw [hsa, hsb]) hopp
  · have ha0 : 0 ≤ a.toRat := by
      rw [toRat_of_finite ha, hsa]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
    have hb0 : b.toRat ≤ 0 := by
      rw [toRat_of_finite hb, hsb]
      have := Rat.mul_nonneg (Rat.natCast_nonneg (a := b.mant)) (Rat.le_of_lt (pw_pos b.lsbExp)); grind
    rwa [abs_of_nonneg ha0, abs_of_nonpos hb0, show a.toRat - -b.toRat = a.toRat + b.toRat by grind] at hst
  · have ha0 : a.toRat ≤ 0 := by
      rw [toRat_of_finite ha, hsa]
      have := Rat.mul_nonneg (Rat.natCast_nonneg (a := a.mant)) (Rat.le_of_lt (pw_pos a.lsbExp)); grind
    have hb0 : 0 ≤ b.toRat := by
      rw [toRat_of_finite hb, hsb]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
    rw [abs_of_nonpos ha0, abs_of_nonneg hb0] at hst
    have hn := rep_neg hst
    rwa [show -(-a.toRat - b.toRat) = a.toRat + b.toRat by grind] at hn
  · exact absurd (by rw [hsa, hsb]) hopp

private theorem abs_ofRat_le_of_rep {q r : Rat} (hrep : Rep binary64 r) (hr : 0 ≤ r)
    (hrlim : r < overflowLimit) (hq : Rat.abs q ≤ r) (hf : (ofRat q).isFinite = true) :
    Rat.abs (ofRat q).toRat ≤ r := by
  have hrf : (ofRat r).isFinite = true := (ofRat_isFinite r).2 (by rwa [abs_of_nonneg hr])
  have hrv : (ofRat r).toRat = r := ofRat_exact hrep (by rwa [abs_of_nonneg hr])
  have hnf : (ofRat (-r)).isFinite = true := (ofRat_isFinite (-r)).2 (by rw [abs_neg, abs_of_nonneg hr]; exact hrlim)
  have hnv : (ofRat (-r)).toRat = -r := ofRat_exact (rep_neg hrep) (by rw [abs_neg, abs_of_nonneg hr]; exact hrlim)
  rw [abs_le_iff_rat] at hq ⊢
  have h1 := ofRat_mono hq.1 hnf hf
  have h2 := ofRat_mono hq.2 hf hrf
  exact ⟨by rwa [hnv] at h1, by rwa [hrv] at h2⟩

private theorem abs_ofRat_ge_of_rep {q r : Rat} (hrep : Rep binary64 r) (hr : 0 ≤ r)
    (hrlim : r < overflowLimit) (hq : r ≤ Rat.abs q) (hf : (ofRat q).isFinite = true) :
    r ≤ Rat.abs (ofRat q).toRat := by
  have hrf : (ofRat r).isFinite = true := (ofRat_isFinite r).2 (by rwa [abs_of_nonneg hr])
  have hrv : (ofRat r).toRat = r := ofRat_exact hrep (by rwa [abs_of_nonneg hr])
  have hnf : (ofRat (-r)).isFinite = true := (ofRat_isFinite (-r)).2 (by rw [abs_neg, abs_of_nonneg hr]; exact hrlim)
  have hnv : (ofRat (-r)).toRat = -r := ofRat_exact (rep_neg hrep) (by rw [abs_neg, abs_of_nonneg hr]; exact hrlim)
  by_cases hq0 : 0 ≤ q
  · rw [abs_of_nonneg hq0] at hq
    have h1 := ofRat_mono hq hrf hf
    rw [hrv] at h1
    rw [abs_of_nonneg (by grind)]; exact h1
  · have hqle : q ≤ -r := by rw [abs_of_nonpos (by grind)] at hq; grind
    have h1 := ofRat_mono hqle hf hnf
    rw [hnv] at h1
    rw [abs_of_nonpos (by grind)]; grind

/-- Dekker's `FastTwoSum`: when `|b| ≤ |a|` and `hi = fl(a + b)` is finite,
`yr = fl(hi - a)` and `lo = fl(b - yr)` are finite and exact, with `hi + lo = a + b` and
`|lo| ≤ |b|`. -/
theorem fastTwoSum_exact {a b : F64} (ha : a.isFinite = true) (hb : b.isFinite = true)
    (hle : Rat.abs b.toRat ≤ Rat.abs a.toRat) (hhi : (F64.add a b).isFinite = true) :
    let hi := F64.add a b
    let yr := F64.sub hi a
    let lo := F64.sub b yr
    yr.isFinite = true ∧ lo.isFinite = true ∧
    yr.toRat = hi.toRat - a.toRat ∧
    hi.toRat + lo.toRat = a.toRat + b.toRat ∧
    Rat.abs lo.toRat ≤ Rat.abs b.toRat := by
  let hi := F64.add a b
  have hsum_add := add_of_finite ha hb
  change hi = _ at hsum_add
  by_cases hzb : b.isZero = true
  · have hb0 : b.toRat = 0 := toRat_of_isZero hzb
    have hhi_val : hi.toRat = a.toRat := by
      rw [hsum_add, hb0, Rat.add_zero]
      split
      · rename_i ha0; rw [zero_toRat, ha0]
      · exact ofRat_exact (toRat_rep ha) (abs_toRat_lt ha)
    have hyr := sub_exact hhi ha (by rw [hhi_val, Rat.sub_self]; exact rep_zero)
      (by rw [hhi_val, Rat.sub_self, abs_of_nonneg (by decide)]; exact overflowLimit_pos)
    have hlo := sub_exact hb hyr.1 (by rw [hb0, hyr.2, hhi_val, Rat.sub_self, Rat.sub_self]; exact rep_zero)
      (by rw [hb0, hyr.2, hhi_val, Rat.sub_self, Rat.sub_self, abs_of_nonneg (by decide)]; exact overflowLimit_pos)
    exact ⟨hyr.1, hlo.1, hyr.2, by rw [hlo.2, hyr.2, hb0, hhi_val]; grind,
           by rw [hlo.2, hyr.2, hb0, hhi_val, Rat.sub_self, Rat.sub_self, abs_of_nonneg (by decide)]; exact Rat.le_refl⟩
  · have hzb' : b.isZero = false := by cases h : b.isZero; rfl; exact absurd h hzb
    have hza : a.isZero = false := by
      cases hz : a.isZero
      · rfl
      · exfalso
        have h1 := toRat_of_isZero hz
        rw [h1, abs_of_nonneg (a := 0) (by decide)] at hle
        have := abs_le_zero hle
        exact absurd ((isZero_iff_toRat hb).2 this) hzb
    by_cases hsum0 : a.toRat + b.toRat = 0
    · have hhi0 : hi.toRat = 0 := by rw [hsum_add, if_pos hsum0, zero_toRat]
      have hyr := sub_exact hhi ha
        (by rw [hhi0, show 0 - a.toRat = -a.toRat by grind]; exact rep_neg (toRat_rep ha))
        (by rw [hhi0, show 0 - a.toRat = -a.toRat by grind, abs_neg]; exact abs_toRat_lt ha)
      have hlo := sub_exact hb hyr.1
        (by rw [hyr.2, hhi0, show b.toRat - (0 - a.toRat) = a.toRat + b.toRat by grind, hsum0]; exact rep_zero)
        (by rw [hyr.2, hhi0, show b.toRat - (0 - a.toRat) = a.toRat + b.toRat by grind, hsum0,
                abs_of_nonneg (by decide)]; exact overflowLimit_pos)
      exact ⟨hyr.1, hlo.1, hyr.2, by rw [hlo.2, hyr.2, hhi0, hsum0]; grind,
             by rw [hlo.2, hyr.2, hhi0, show b.toRat - (0 - a.toRat) = a.toRat + b.toRat by grind,
                    hsum0, abs_of_nonneg (by decide)]; exact abs_nonneg _⟩
    · have hhi_eq : hi = ofRat (a.toRat + b.toRat) := by rw [hsum_add, if_neg hsum0]
      have hhi_of : (ofRat (a.toRat + b.toRat)).isFinite = true := by rwa [← hhi_eq]
      have hhi_lim : Rat.abs (a.toRat + b.toRat) < overflowLimit := (ofRat_isFinite _).1 hhi_of
      have hhi_nz : hi.isZero = false := by
        obtain ⟨Za, hZa⟩ := toRat_grid a ha
        obtain ⟨Zb, hZb⟩ := toRat_grid b hb
        have hZne : Za + Zb ≠ 0 := by
          intro h0; apply hsum0
          rw [hZa, hZb, ← Rat.add_mul, ← Rat.intCast_add, h0]; simp
        rw [hhi_eq]
        exact ofRat_ne_zero_of_grid (by rw [hZa, hZb, ← Rat.add_mul, ← Rat.intCast_add]) hZne
      have hnear_a : Rat.abs ((a.toRat + b.toRat) - hi.toRat) ≤ Rat.abs b.toRat := by
        rw [hhi_eq]
        have := ofRat_nearest (a.toRat + b.toRat) hhi_of ha
        rwa [show (a.toRat + b.toRat) - a.toRat = b.toRat by grind] at this
      have habs_a_lt : Rat.abs a.toRat < overflowLimit := abs_toRat_lt ha
      have habs_b_lt : Rat.abs b.toRat < overflowLimit := abs_toRat_lt hb
      have habs_hi_lt : Rat.abs hi.toRat < overflowLimit := abs_toRat_lt hhi
      have hba_exp : b.lsbExp ≤ a.lsbExp := lsbExp_le_of_abs_le ha hb hle
      -- Step 1: `hi.toRat - a.toRat` is representable and < overflowLimit.
      have hstep1 : Rep binary64 (hi.toRat - a.toRat) ∧ Rat.abs (hi.toRat - a.toRat) < overflowLimit := by
        by_cases hsame : a.sign = b.sign
        · -- Same sign: `|a| ≤ |a + b| ≤ 2 * |a|`, so `|a| ≤ |hi| ≤ 2 * |a|` and `a.lsbExp ≤ hi.lsbExp`.
          have hhi_ge_a : Rat.abs a.toRat ≤ Rat.abs hi.toRat := by
            rw [hhi_eq]
            apply abs_ofRat_ge_of_rep (by rw [← abs_toRat]; exact toRat_rep (by rw [abs_isFinite]; exact ha))
              (abs_nonneg _) habs_a_lt _ hhi_of
            rw [toRat_of_finite ha, toRat_of_finite hb, hsame]
            cases b.sign <;> simp only [ite_true, ite_false, Bool.false_eq_true]
            · have ha0 := Rat.mul_nonneg (Rat.natCast_nonneg (a := a.mant)) (Rat.le_of_lt (pw_pos a.lsbExp))
              have hb0 := Rat.mul_nonneg (Rat.natCast_nonneg (a := b.mant)) (Rat.le_of_lt (pw_pos b.lsbExp))
              rw [abs_of_nonneg ha0, abs_of_nonneg (by grind)]; grind
            · have ha0 := Rat.mul_nonneg (Rat.natCast_nonneg (a := a.mant)) (Rat.le_of_lt (pw_pos a.lsbExp))
              have hb0 := Rat.mul_nonneg (Rat.natCast_nonneg (a := b.mant)) (Rat.le_of_lt (pw_pos b.lsbExp))
              rw [abs_of_nonpos (by grind), abs_of_nonpos (by grind)]; grind
          have hhi_sgn : (hi.toRat < 0) = (a.toRat < 0) := by
            have hs_ab : (a.toRat + b.toRat < 0) = (a.toRat < 0) := by
              cases hsa : a.sign
              · have hsb : b.sign = false := by rw [← hsame, hsa]
                have ha0 : 0 ≤ a.toRat := by rw [toRat_of_finite ha, hsa]; simp only [Bool.false_eq_true, ite_false]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
                have hb0 : 0 ≤ b.toRat := by rw [toRat_of_finite hb, hsb]; simp only [Bool.false_eq_true, ite_false]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
                simp [(by grind : ¬ a.toRat + b.toRat < 0), (by grind : ¬ a.toRat < 0)]
              · have hsb : b.sign = true := by rw [← hsame, hsa]
                have ha0 : a.toRat < 0 := by rw [toRat_neg_iff_sign ha hza]; exact hsa
                have hb0 : b.toRat < 0 := by rw [toRat_neg_iff_sign hb hzb']; exact hsb
                simp [(by grind : a.toRat + b.toRat < 0), ha0]
            rw [toRat_neg_iff_sign hhi hhi_nz, show hi.sign = (ofRat (a.toRat + b.toRat)).sign from congrArg F64.sign hhi_eq,
                ofRat_sign hsum0, decide_eq_true_iff]
            exact hs_ab
          have hhi_le_2a : Rat.abs hi.toRat ≤ 2 * Rat.abs a.toRat := by
            by_cases h2lim : 2 * Rat.abs a.toRat < overflowLimit
            · have h2a_rep : Rep binary64 (2 * Rat.abs a.toRat) := by
                have hmul : 2 * Rat.abs a.toRat = (a.mant : Rat) * pw (a.lsbExp + 1) := by
                  rw [abs_toRat_eq ha, pw_succ]; grind
                rw [hmul]
                have ha_lt971 : a.lsbExp + 1 ≤ 971 := by
                  apply Classical.byContradiction
                  intro hgt
                  have hge971 : a.lsbExp = 971 := by have := lsbExp_le a ha; omega
                  rw [abs_toRat_eq ha, hge971] at h2lim
                  have hm52 : 2 ^ 52 ≤ a.mant := by rcases mant_canon a with h | h; exact h; omega
                  have h1 : ((2 ^ 52 : Nat) : Rat) * pw 972 ≤ (a.mant : Rat) * pw 972 :=
                    Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm52) (Rat.le_of_lt (pw_pos 972))
                  have h2 : overflowLimit < ((2 ^ 52 : Nat) : Rat) * pw 972 := by
                    have := overflowLimit_lt_pow1024
                    have heq : pw 1024 = ((2 ^ 52 : Nat) : Rat) * pw 972 := by
                      rw [← pw_natCast, ← pw_add]; congr 1
                    rwa [heq] at this
                  have h2a : 2 * ((a.mant : Rat) * pw 971) = (a.mant : Rat) * pw 972 := by
                    rw [show pw 972 = 2 * pw 971 from pw_succ 971]; grind
                  grind
                exact rep_of_grid (mant_lt a) (by have := lsbExp_ge a; omega)
              rw [hhi_eq]
              exact abs_ofRat_le_of_rep h2a_rep (by have := abs_nonneg a.toRat; grind) h2lim
                (by have := abs_triangle a.toRat b.toRat; grind) hhi_of
            · grind
          have hdiff_le : Rat.abs (hi.toRat - a.toRat) ≤ Rat.abs a.toRat := by
            by_cases ha0 : a.toRat < 0
            · have hhi0 : hi.toRat < 0 := by rw [hhi_sgn]; exact ha0
              rw [abs_of_nonpos (Rat.le_of_lt ha0), abs_of_nonpos (Rat.le_of_lt hhi0)] at hhi_ge_a hhi_le_2a
              rw [abs_of_nonpos (Rat.le_of_lt ha0), abs_of_nonpos (by grind : hi.toRat - a.toRat ≤ 0)]; grind
            · have hhi0 : ¬ hi.toRat < 0 := by rw [hhi_sgn]; exact ha0
              rw [abs_of_nonneg (Rat.not_lt.1 ha0), abs_of_nonneg (Rat.not_lt.1 hhi0)] at hhi_ge_a hhi_le_2a
              rw [abs_of_nonneg (Rat.not_lt.1 ha0), abs_of_nonneg (by grind : 0 ≤ hi.toRat - a.toRat)]; grind
          have ha_le_hi : a.lsbExp ≤ hi.lsbExp := lsbExp_le_of_abs_le hhi ha hhi_ge_a
          have hmult : IsMult (hi.toRat - a.toRat) a.lsbExp :=
            isMult_sub (isMult_mono (isMult_toRat hhi) ha_le_hi) (isMult_toRat ha)
          exact ⟨rep_of_isMult hmult (lsbExp_ge a) (by have := abs_toRat_lt_pw53 ha; grind), by grind⟩
        · -- Opposite signs: `|hi| ≤ |a|` and `hi` has sign of `a` (since `|b| ≤ |a|`).
          have hhi_le_a : Rat.abs hi.toRat ≤ Rat.abs a.toRat := by
            rw [hhi_eq]
            apply abs_ofRat_le_of_rep (by rw [← abs_toRat]; exact toRat_rep (by rw [abs_isFinite]; exact ha))
              (abs_nonneg _) habs_a_lt _ hhi_of
            have h1 := toRat_neg_iff_sign ha hza
            have h2 := toRat_neg_iff_sign hb hzb'
            rw [abs_le_iff_rat]
            cases hsa : a.sign <;> cases hsb : b.sign
            · exact absurd (by rw [hsa, hsb]) hsame
            · have ha0 : 0 ≤ a.toRat := Rat.not_lt.1 (by rw [h1, hsa]; decide)
              have hb0 : b.toRat < 0 := by rw [h2, hsb]
              rw [abs_of_nonneg ha0, abs_of_nonpos (Rat.le_of_lt hb0)] at hle
              rw [abs_of_nonneg ha0]; exact ⟨by grind, by grind⟩
            · have ha0 : a.toRat < 0 := by rw [h1, hsa]
              have hb0 : 0 ≤ b.toRat := Rat.not_lt.1 (by rw [h2, hsb]; decide)
              rw [abs_of_nonpos (Rat.le_of_lt ha0), abs_of_nonneg hb0] at hle
              rw [abs_of_nonpos (Rat.le_of_lt ha0)]; exact ⟨by grind, by grind⟩
            · exact absurd (by rw [hsa, hsb]) hsame
          have hsum_sgn : (a.toRat + b.toRat < 0) = (a.toRat < 0) := by
            have h1 := toRat_neg_iff_sign ha hza
            have h2 := toRat_neg_iff_sign hb hzb'
            cases hsa : a.sign <;> cases hsb : b.sign
            · exact absurd (by rw [hsa, hsb]) hsame
            · have ha0 : ¬ a.toRat < 0 := by rw [h1, hsa]; decide
              have hb0 : b.toRat < 0 := by rw [h2, hsb]
              rw [abs_of_nonneg (Rat.not_lt.1 ha0), abs_of_nonpos (Rat.le_of_lt hb0)] at hle
              simp [ha0, (by grind : ¬ a.toRat + b.toRat < 0)]
            · have ha0 : a.toRat < 0 := by rw [h1, hsa]
              have hb0 : ¬ b.toRat < 0 := by rw [h2, hsb]; decide
              rw [abs_of_nonpos (Rat.le_of_lt ha0), abs_of_nonneg (Rat.not_lt.1 hb0)] at hle
              have hne : a.toRat + b.toRat ≠ 0 := hsum0
              simp [ha0, (by grind : a.toRat + b.toRat < 0)]
            · exact absurd (by rw [hsa, hsb]) hsame
          have hhi_sgn : (hi.toRat < 0) = (a.toRat < 0) := by
            rw [toRat_neg_iff_sign hhi hhi_nz, show hi.sign = (ofRat (a.toRat + b.toRat)).sign from congrArg F64.sign hhi_eq,
                ofRat_sign hsum0, decide_eq_true_iff]
            exact hsum_sgn
          have hdiff_le : Rat.abs (hi.toRat - a.toRat) ≤ Rat.abs a.toRat := by
            by_cases ha0 : a.toRat < 0
            · have hhi0 : hi.toRat < 0 := by rw [hhi_sgn]; exact ha0
              rw [abs_of_nonpos (Rat.le_of_lt ha0), abs_of_nonpos (Rat.le_of_lt hhi0)] at hhi_le_a
              rw [abs_of_nonpos (Rat.le_of_lt ha0), abs_of_nonneg (by grind : 0 ≤ hi.toRat - a.toRat)]; grind
            · have hhi0 : ¬ hi.toRat < 0 := by rw [hhi_sgn]; exact ha0
              rw [abs_of_nonneg (Rat.not_lt.1 ha0), abs_of_nonneg (Rat.not_lt.1 hhi0)] at hhi_le_a
              rw [abs_of_nonneg (Rat.not_lt.1 ha0), abs_of_nonpos (by grind : hi.toRat - a.toRat ≤ 0)]; grind
          refine ⟨?_, by grind⟩
          by_cases ha_le_hi : a.lsbExp ≤ hi.lsbExp
          · have hmult : IsMult (hi.toRat - a.toRat) a.lsbExp :=
              isMult_sub (isMult_mono (isMult_toRat hhi) ha_le_hi) (isMult_toRat ha)
            exact rep_of_isMult hmult (lsbExp_ge a) (by have := abs_toRat_lt_pw53 ha; grind)
          · have ha_gt : -1074 < a.lsbExp := by have := lsbExp_ge hi; omega
            by_cases hhalf : 2 * Rat.abs hi.toRat < Rat.abs a.toRat
            · have hhalf_rep : Rep binary64 (Rat.abs a.toRat / 2) := by
                have heq : Rat.abs a.toRat / 2 = (a.mant : Rat) * pw (a.lsbExp - 1) := by
                  rw [abs_toRat_eq ha, show pw a.lsbExp = 2 * pw (a.lsbExp - 1) by
                    have hs := pw_succ (a.lsbExp - 1); rwa [show a.lsbExp - 1 + 1 = a.lsbExp by omega] at hs]
                  grind
                rw [heq]; exact rep_of_grid (mant_lt a) (by omega)
              have hsum_lt_half : Rat.abs (a.toRat + b.toRat) < Rat.abs a.toRat / 2 := by
                apply Classical.byContradiction
                intro hge
                have hge' := abs_ofRat_ge_of_rep hhalf_rep (by have := abs_nonneg a.toRat; grind)
                  (by have := abs_nonneg a.toRat; grind) (by grind) hhi_of
                rw [← hhi_eq] at hge'; grind
              have h2b : Rat.abs a.toRat ≤ 2 * Rat.abs b.toRat := by
                have h1 := abs_rev_triangle a.toRat b.toRat; grind
              have hex := add_exact_of_sterbenz_opp ha hb hsame hle h2b
              have hhi_exact : hi.toRat = a.toRat + b.toRat := by
                rw [hhi_eq]; exact ofRat_exact hex hhi_lim
              rw [hhi_exact, show a.toRat + b.toRat - a.toRat = b.toRat by grind]
              exact toRat_rep hb
            · have hhi_eq_sub : hi.lsbExp = a.lsbExp - 1 := by
                have h1 := abs_toRat_lt_pw53 hhi
                have h2 := abs_toRat_ge_pw52 ha ha_gt
                rw [pw53_eq hi.lsbExp] at h1
                have h3 : pw (a.lsbExp - 1) = pw a.lsbExp / 2 := by
                  have hs := pw_succ (a.lsbExp - 1); rw [show a.lsbExp - 1 + 1 = a.lsbExp by omega] at hs; grind
                by_cases he : hi.lsbExp = a.lsbExp - 1
                · exact he
                · exfalso
                  have h6 := Rat.mul_le_mul_of_nonneg_right (show pw (hi.lsbExp + 1) ≤ pw a.lsbExp / 2 by
                    rw [← h3]; exact pw_le (by omega)) (Rat.natCast_nonneg (a := 2 ^ 52))
                  have h7 : ((2 ^ 52 : Nat) : Rat) * pw (hi.lsbExp + 1) ≤ ((2 ^ 52 : Nat) : Rat) * (pw a.lsbExp / 2) := by
                    grind
                  grind
              have hmult : IsMult (hi.toRat - a.toRat) hi.lsbExp :=
                isMult_sub (isMult_toRat hhi) (isMult_mono (isMult_toRat ha) (by omega))
              have hdiff_half : Rat.abs (hi.toRat - a.toRat) ≤ Rat.abs a.toRat / 2 := by
                by_cases ha0 : a.toRat < 0
                · have hhi0 : hi.toRat < 0 := by rw [hhi_sgn]; exact ha0
                  rw [abs_of_nonpos (Rat.le_of_lt ha0), abs_of_nonpos (Rat.le_of_lt hhi0)] at hhi_le_a hhalf
                  rw [abs_of_nonpos (Rat.le_of_lt ha0), abs_of_nonneg (by grind : 0 ≤ hi.toRat - a.toRat)]; grind
                · have hhi0 : ¬ hi.toRat < 0 := by rw [hhi_sgn]; exact ha0
                  rw [abs_of_nonneg (Rat.not_lt.1 ha0), abs_of_nonneg (Rat.not_lt.1 hhi0)] at hhi_le_a hhalf
                  rw [abs_of_nonneg (Rat.not_lt.1 ha0), abs_of_nonpos (by grind : hi.toRat - a.toRat ≤ 0)]; grind
              have hlt53 : Rat.abs (hi.toRat - a.toRat) < ((2 ^ 53 : Nat) : Rat) * pw hi.lsbExp := by
                have h1 := abs_toRat_lt_pw53 ha
                have h2 : ((2 ^ 53 : Nat) : Rat) * pw a.lsbExp / 2 = ((2 ^ 53 : Nat) : Rat) * pw hi.lsbExp := by
                  rw [hhi_eq_sub]
                  have hs := pw_succ (a.lsbExp - 1); rw [show a.lsbExp - 1 + 1 = a.lsbExp by omega] at hs
                  grind
                grind
              exact rep_of_isMult hmult (lsbExp_ge hi) hlt53
      let yr := F64.sub hi a
      have hyr : yr.isFinite = true ∧ yr.toRat = hi.toRat - a.toRat := sub_exact hhi ha hstep1.1 hstep1.2
      -- Step 2: `lo = b - yr = (a + b) - hi` is representable and ≤ `|b|`.
      have hlo_eq : b.toRat - yr.toRat = (a.toRat + b.toRat) - hi.toRat := by rw [hyr.2]; grind
      have hlo_rep : Rep binary64 (b.toRat - yr.toRat) := by
        rw [hlo_eq]
        rcases Int.le_total b.lsbExp hi.lsbExp with hb_le_hi | hhi_lt_b
        · have hmult : IsMult ((a.toRat + b.toRat) - hi.toRat) b.lsbExp :=
            isMult_sub (isMult_add (isMult_mono (isMult_toRat ha) hba_exp) (isMult_toRat hb))
              (isMult_mono (isMult_toRat hhi) hb_le_hi)
          exact rep_of_isMult hmult (lsbExp_ge b) (by have := abs_toRat_lt_pw53 hb; grind)
        · have hsum_mult : IsMult (a.toRat + b.toRat) b.lsbExp :=
            isMult_add (isMult_mono (isMult_toRat ha) hba_exp) (isMult_toRat hb)
          have hqlt : Rat.abs (a.toRat + b.toRat) < ((2 ^ 53 : Nat) : Rat) * pw hi.lsbExp := by
            rw [hhi_eq]; exact abs_q_lt_pw53_of_ofRat hhi_of
          have hqlt_b : Rat.abs (a.toRat + b.toRat) < ((2 ^ 53 : Nat) : Rat) * pw b.lsbExp := by
            have h1 := Rat.mul_le_mul_of_nonneg_left (pw_le (by omega : hi.lsbExp ≤ b.lsbExp))
              (Rat.natCast_nonneg (a := 2 ^ 53))
            grind
          have hhi_exact : hi.toRat = a.toRat + b.toRat := by
            rw [hhi_eq]; exact ofRat_exact (rep_of_isMult hsum_mult (lsbExp_ge b) hqlt_b) hhi_lim
          rw [hhi_exact, Rat.sub_self]; exact rep_zero
      have hlo := sub_exact hb hyr.1 hlo_rep (by rw [hlo_eq]; grind)
      exact ⟨hyr.1, hlo.1, hyr.2, by rw [hlo.2, hlo_eq]; grind, by rw [hlo.2, hlo_eq]; exact hnear_a⟩

end PyLean.MathInt
