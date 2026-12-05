import PyLean.Binary64.Lemmas

/-!
Spacing of binary64 values, and rounding a rational that is close to a float back to it.

`sep`: two distinct finite floats are at least `|x| * 2^-53` apart (as rationals).
`ofRat_eq_of_close`: a rational within `|x| / (2 * 10^16)` of a finite nonzero `x` rounds to
`x`. Since `1 / (2 * 10^16) < 2^-54`, this is what a 17-significant-digit decimal of `x` needs.

The proofs compare binades: the value of a finite `x` is `mant * 2^(kx x - 1075)` with
`kx x = max bexp 1`, and `mant < 2^53`, with `mant >= 2^52` for a normal number.
-/

namespace PyLean.Pickle.Marshal.FloatRound

open PyLean.Binary64 PyLean.Binary64.F64

/-- The binade index `max bexp 1`: a finite `x` has value `mant * 2^(kx x - 1075)`. -/
def kx (x : F64) : Nat := max x.bexp 1

theorem lsbExp_eq (x : F64) : x.lsbExp = (kx x : Int) - 1075 := by
  simp [lsbExp, kx]

theorem toRat_pos_form {x : F64} (hx : x.isFinite = true) (hs : x.sign = false) :
    x.toRat = (x.mant : Rat) * pw ((kx x : Int) - 1075) := by
  simp [toRat_of_finite hx, hs, lsbExp_eq]

theorem sign_false_of_pos {x : F64} (hx : x.isFinite = true) (h : 0 < x.toRat) :
    x.sign = false := by
  cases hs : x.sign with
  | false => rfl
  | true =>
    exfalso
    rw [toRat_of_finite hx] at h
    simp only [hs, ↓reduceIte] at h
    have hn : (0 : Rat) ≤ (x.mant : Rat) * pw x.lsbExp :=
      Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
    grind

/-- The upper bound of a positive finite value: `x < 2^(kx x - 1022)`. -/
theorem toRat_lt_pow {x : F64} (hx : x.isFinite = true) (hs : x.sign = false) :
    x.toRat < pw ((kx x : Int) - 1022) := by
  rw [toRat_pos_form hx hs]
  have hm : (x.mant : Rat) < ((2 ^ 53 : Nat) : Rat) := by exact_mod_cast mant_lt x
  have hp : 0 < pw ((kx x : Int) - 1075) := pw_pos _
  have h53 : ((2 ^ 53 : Nat) : Rat) * pw ((kx x : Int) - 1075) = pw ((kx x : Int) - 1022) := by
    rw [← pw_natCast 53, ← pw_add]
    congr 1
    omega
  rw [← h53]
  exact Rat.mul_lt_mul_of_pos_right hm hp

/-- The lower bound of a normal positive finite value: `2^(kx x - 1023) ≤ x`. -/
theorem pow_le_toRat {x : F64} (hx : x.isFinite = true) (hs : x.sign = false)
    (hb : x.bexp ≠ 0) : pw ((kx x : Int) - 1023) ≤ x.toRat := by
  rw [toRat_pos_form hx hs]
  have hm : ((2 ^ 52 : Nat) : Rat) ≤ (x.mant : Rat) := by
    have h52 : 2 ^ 52 ≤ x.mant := by
      unfold mant
      rw [if_neg hb]
      omega
    exact_mod_cast h52
  have hp : 0 < pw ((kx x : Int) - 1075) := pw_pos _
  have h52 : ((2 ^ 52 : Nat) : Rat) * pw ((kx x : Int) - 1075) = pw ((kx x : Int) - 1023) := by
    rw [← pw_natCast 52, ← pw_add]
    congr 1
    omega
  rw [← h52]
  exact Rat.mul_le_mul_of_nonneg_right hm (Rat.le_of_lt hp)

/-- Two multiples of `2^L` with `c * 2^L < a * 2^L` differ by at least `2^L`. -/
theorem mult_gap (a c : Nat) (L : Int) (h : (c : Rat) * pw L < (a : Rat) * pw L) :
    pw L ≤ (a : Rat) * pw L - (c : Rat) * pw L := by
  have hp : 0 < pw L := pw_pos L
  have hca : c < a := by
    refine Classical.byContradiction fun hc => ?_
    have hac : (a : Rat) ≤ (c : Rat) := by exact_mod_cast Nat.le_of_not_gt hc
    have : (a : Rat) * pw L ≤ (c : Rat) * pw L :=
      Rat.mul_le_mul_of_nonneg_right hac (Rat.le_of_lt hp)
    exact absurd h (Rat.not_lt.2 this)
  have hc1 : (c : Rat) + 1 ≤ (a : Rat) := by exact_mod_cast hca
  have h1 : ((c : Rat) + 1) * pw L ≤ (a : Rat) * pw L :=
    Rat.mul_le_mul_of_nonneg_right hc1 (Rat.le_of_lt hp)
  have h2 : ((c : Rat) + 1) * pw L = (c : Rat) * pw L + pw L := by
    rw [Rat.add_mul, Rat.one_mul]
  grind

/-- The binade index is monotone on positive finite values: `y < x` gives `kx y ≤ kx x`. -/
theorem kx_le_of_lt {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hx0 : 0 < x.toRat) (hy0 : 0 < y.toRat) (h : y.toRat < x.toRat) : kx y ≤ kx x := by
  refine Classical.byContradiction fun hc => ?_
  have hyb : y.bexp ≠ 0 := by
    unfold kx at hc
    omega
  have hsx := sign_false_of_pos hx hx0
  have hsy := sign_false_of_pos hy hy0
  have h1 := pow_le_toRat hy hsy hyb
  have h2 := toRat_lt_pow hx hsx
  have h3 : pw ((kx x : Int) - 1022) ≤ pw ((kx y : Int) - 1023) := pw_le (by omega)
  have h4 : x.toRat < y.toRat := by grind
  grind

/-- The scale factor `2^-53` relative to `2^(kx x - 1022)`. -/
theorem scale_53 (k : Int) : pw (k - 1022) * pw (-53) = pw (k - 1075) := by
  rw [← pw_add]
  congr 1
  omega

/-- Positive finite `y < x`: the gap is at least `x * 2^-53`. -/
theorem gap_lower {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hx0 : 0 < x.toRat) (hy0 : 0 < y.toRat) (h : y.toRat < x.toRat) :
    x.toRat * pw (-53) ≤ x.toRat - y.toRat := by
  have hsx := sign_false_of_pos hx hx0
  have hsy := sign_false_of_pos hy hy0
  have hk := kx_le_of_lt hx hy hx0 hy0 h
  have hxlt : x.toRat * pw (-53) < pw ((kx x : Int) - 1075) := by
    rw [← scale_53]
    exact Rat.mul_lt_mul_of_pos_right (toRat_lt_pow hx hsx) (pw_pos _)
  rcases Nat.lt_or_eq_of_le hk with hlt | heq
  · -- `kx y < kx x`: x is normal
    have hnb : x.bexp ≠ 0 := by
      unfold kx at hlt
      omega
    rcases Nat.lt_or_ge (kx y + 1) (kx x) with h2 | h1
    · -- `kx y + 2 ≤ kx x`: y is below half of x
      have h5 := toRat_lt_pow hy hsy
      have h6 : pw ((kx y : Int) - 1022) ≤ pw ((kx x : Int) - 1024) := pw_le (by omega)
      have hyu : y.toRat < pw ((kx x : Int) - 1024) := by grind
      have hu2 : pw ((kx x : Int) - 1024) * 2 = pw ((kx x : Int) - 1023) := by
        rw [show (kx x : Int) - 1023 = ((kx x : Int) - 1024) + 1 by omega, pw_succ]
        exact Rat.mul_comm _ _
      have hMx := pow_le_toRat hx hsx hnb
      have hQ : (2 : Rat) * pw (-1) = 1 := by
        have h := pw_succ (-1)
        rw [show ((-1 : Int) + 1) = 0 from rfl, pw_zero] at h
        grind
      have hs53 : pw (-53) ≤ pw (-1) := pw_le (by omega)
      have hXnn : (0 : Rat) ≤ x.toRat := Rat.le_of_lt hx0
      have hXP : x.toRat * pw (-53) ≤ x.toRat * pw (-1) :=
        Rat.mul_le_mul_of_nonneg_left hs53 hXnn
      have hXQ : x.toRat * pw (-1) * 2 = x.toRat := by
        rw [Rat.mul_assoc, Rat.mul_comm (pw (-1)) 2, hQ, Rat.mul_one]
      grind
    · -- `kx y + 1 = kx x`: the same spacing as x just below its binade
      have hkx : kx x = kx y + 1 := by omega
      have hMy : y.toRat < pw ((kx x : Int) - 1023) := by
        have h5 := toRat_lt_pow hy hsy
        have hE : pw ((kx y : Int) - 1022) = pw ((kx x : Int) - 1023) := by
          congr 1
          omega
        rw [← hE]
        exact h5
      have hMx := pow_le_toRat hx hsx hnb
      have hEqd : pw ((kx x : Int) - 1023) = x.toRat ∨ pw ((kx x : Int) - 1023) < x.toRat := by
        rcases Rat.le_iff_lt_or_eq.1 hMx with h | h
        · exact Or.inr h
        · exact Or.inl h
      rcases hEqd with hEq | hGt
      · -- `x = 2^(kx x - 1023)`
        have ey := toRat_pos_form hy hsy
        have hL : pw ((kx y : Int) - 1075) = pw ((kx x : Int) - 1076) := by
          congr 1
          omega
        have hM53 : ((2 ^ 53 : Nat) : Rat) * pw ((kx x : Int) - 1076)
            = pw ((kx x : Int) - 1023) := by
          rw [← pw_natCast 53, ← pw_add]
          congr 1
          omega
        have hyform : y.toRat = (y.mant : Rat) * pw ((kx x : Int) - 1076) := by
          rw [ey, hL]
        have hlt' : (y.mant : Rat) * pw ((kx x : Int) - 1076)
            < ((2 ^ 53 : Nat) : Rat) * pw ((kx x : Int) - 1076) := by
          rw [← hyform, hM53, hEq]
          exact h
        have hg := mult_gap (2 ^ 53) y.mant ((kx x : Int) - 1076) hlt'
        have hxP : x.toRat * pw (-53) = pw ((kx x : Int) - 1076) := by
          rw [← hEq, ← pw_add]
          congr 1
          omega
        have hd : x.toRat - y.toRat
            = ((2 ^ 53 : Nat) : Rat) * pw ((kx x : Int) - 1076)
              - (y.mant : Rat) * pw ((kx x : Int) - 1076) := by
          rw [hM53, hEq, hyform]
        rw [hxP, hd]
        exact hg
      · -- `2^(kx x - 1023) < x`: x has mantissa above 2^52
        have ex := toRat_pos_form hx hsx
        have hM52 : ((2 ^ 52 : Nat) : Rat) * pw ((kx x : Int) - 1075)
            = pw ((kx x : Int) - 1023) := by
          rw [← pw_natCast 52, ← pw_add]
          congr 1
          omega
        have hmx : ((2 ^ 52 : Nat) : Rat) * pw ((kx x : Int) - 1075)
            < (x.mant : Rat) * pw ((kx x : Int) - 1075) := by
          rw [← ex, hM52]
          exact hGt
        have hg := mult_gap x.mant (2 ^ 52) ((kx x : Int) - 1075) hmx
        have hxM : x.toRat - pw ((kx x : Int) - 1023)
            = (x.mant : Rat) * pw ((kx x : Int) - 1075)
              - ((2 ^ 52 : Nat) : Rat) * pw ((kx x : Int) - 1075) := by
          rw [hM52, ← ex]
        have hsub : x.toRat - pw ((kx x : Int) - 1023) ≤ x.toRat - y.toRat := by
          grind
        exact Rat.le_trans (Rat.le_of_lt hxlt) (Rat.le_trans hg (by rw [← hxM]; exact hsub))
  · -- `kx y = kx x`: same grid
    have ex := toRat_pos_form hx hsx
    have ey := toRat_pos_form hy hsy
    rw [heq] at ey
    have hmul : (y.mant : Rat) * pw ((kx x : Int) - 1075)
        < (x.mant : Rat) * pw ((kx x : Int) - 1075) := by
      rw [← ex, ← ey]
      exact h
    have hg := mult_gap x.mant y.mant ((kx x : Int) - 1075) hmul
    rw [← ex, ← ey] at hg
    exact Rat.le_trans (Rat.le_of_lt hxlt) hg

/-- Positive finite `x < y`: the gap is at least `x * 2^-53`. -/
theorem gap_upper {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hx0 : 0 < x.toRat) (hy0 : 0 < y.toRat) (h : x.toRat < y.toRat) :
    x.toRat * pw (-53) ≤ y.toRat - x.toRat := by
  have hsx := sign_false_of_pos hx hx0
  have hsy := sign_false_of_pos hy hy0
  have hk := kx_le_of_lt hy hx hy0 hx0 h
  have hxlt : x.toRat * pw (-53) < pw ((kx x : Int) - 1075) := by
    rw [← scale_53]
    exact Rat.mul_lt_mul_of_pos_right (toRat_lt_pow hx hsx) (pw_pos _)
  have ex := toRat_pos_form hx hsx
  rcases Nat.lt_or_eq_of_le hk with hlt | heq
  · -- `kx x < kx y`: y is a multiple of the grid of x
    have ey := toRat_pos_form hy hsy
    have hpw : pw ((kx y : Int) - 1075)
        = ((2 ^ (kx y - kx x) : Nat) : Rat) * pw ((kx x : Int) - 1075) := by
      rw [← pw_natCast (kx y - kx x), ← pw_add]
      congr 1
      omega
    have hy' : y.toRat = (((y.mant * 2 ^ (kx y - kx x)) : Nat) : Rat)
        * pw ((kx x : Int) - 1075) := by
      rw [ey, hpw]
      push_cast
      grind
    have hmul : (x.mant : Rat) * pw ((kx x : Int) - 1075)
        < (((y.mant * 2 ^ (kx y - kx x)) : Nat) : Rat) * pw ((kx x : Int) - 1075) := by
      rw [← ex, ← hy']
      exact h
    have hg := mult_gap (y.mant * 2 ^ (kx y - kx x)) x.mant ((kx x : Int) - 1075) hmul
    rw [← ex, ← hy'] at hg
    exact Rat.le_trans (Rat.le_of_lt hxlt) hg
  · -- `kx x = kx y`: same grid
    have ey := toRat_pos_form hy hsy
    rw [← heq] at ey
    have hmul : (x.mant : Rat) * pw ((kx x : Int) - 1075)
        < (y.mant : Rat) * pw ((kx x : Int) - 1075) := by
      rw [← ex, ← ey]
      exact h
    have hg := mult_gap y.mant x.mant ((kx x : Int) - 1075) hmul
    rw [← ex, ← ey] at hg
    exact Rat.le_trans (Rat.le_of_lt hxlt) hg

/-- Positive `x` against any finite `y ≠ x` (possibly nonpositive). -/
theorem sep_pos_x {x y : F64} (hx : x.isFinite = true) (hx0 : 0 < x.toRat)
    (hy : y.isFinite = true) (hne : x.toRat ≠ y.toRat) :
    x.toRat * pw (-53) ≤ Rat.abs (x.toRat - y.toRat) := by
  by_cases hyp : 0 < y.toRat
  · by_cases hlt : x.toRat < y.toRat
    · have g := gap_upper hx hy hx0 hyp hlt
      rw [abs_eq_ite, if_pos (by grind)]
      grind
    · have hyx : y.toRat < x.toRat :=
        Rat.lt_of_le_of_ne (Rat.not_lt.1 hlt) (fun h => hne h.symm)
      have g := gap_lower hx hy hx0 hyp hyx
      rw [abs_eq_ite, if_neg (by grind)]
      exact g
  · have hP1 : pw (-53) ≤ 1 := by
      have h := pw_le (show (-53 : Int) ≤ 0 by omega)
      rw [pw_zero] at h
      exact h
    have hm := Rat.mul_le_mul_of_nonneg_left hP1 (Rat.le_of_lt hx0)
    rw [abs_eq_ite, if_neg (by grind)]
    grind

/-- The spacing lemma: distinct finite floats are at least `|x| * 2^-53` apart. -/
theorem sep {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true)
    (hne : x.toRat ≠ y.toRat) :
    Rat.abs x.toRat * pw (-53) ≤ Rat.abs (x.toRat - y.toRat) := by
  by_cases hxp : 0 < x.toRat
  · rw [abs_eq_ite x.toRat, if_neg (by grind)]
    exact sep_pos_x hx hxp hy hne
  · by_cases hx0 : x.toRat = 0
    · rw [hx0, abs_eq_ite 0, if_neg (by grind)]
      have := abs_nonneg (0 - y.toRat)
      grind
    · have hxn : x.toRat < 0 :=
        Rat.lt_of_le_of_ne (Rat.not_lt.1 hxp) hx0
      have hnx : 0 < x.neg.toRat := by
        rw [toRat_neg]
        grind
      have hnf : x.neg.isFinite = true := by rw [neg_isFinite]; exact hx
      have hnyf : y.neg.isFinite = true := by rw [neg_isFinite]; exact hy
      have hne' : x.neg.toRat ≠ y.neg.toRat := by
        rw [toRat_neg, toRat_neg]
        intro h
        exact hne (by grind)
      have h := sep_pos_x hnf hnx hnyf hne'
      rw [toRat_neg, toRat_neg] at h
      have e : -x.toRat - -y.toRat = -(x.toRat - y.toRat) := by grind
      rw [e, abs_neg] at h
      rw [abs_eq_ite x.toRat, if_pos hxn]
      exact h

/-- Triangle inequality for `Rat.abs`. -/
theorem abs_add_le' (a b : Rat) : Rat.abs (a + b) ≤ Rat.abs a + Rat.abs b := by
  rw [abs_eq_ite (a + b), abs_eq_ite a, abs_eq_ite b]
  split <;> split <;> split <;> grind

/-- A rational within `|x| / (2 * 10^16)` of a finite nonzero `x` rounds to `x`. -/
theorem ofRat_eq_of_close {x : F64} (hx : x.isFinite = true) (hx0 : x.toRat ≠ 0) {d : Rat}
    (hd : Rat.abs (d - x.toRat) ≤ Rat.abs x.toRat * (1 / (2 * 10 ^ 16))) : ofRat d = x := by
  have e3 : Rat.abs (x.toRat - d) = Rat.abs (d - x.toRat) := by
    rw [← abs_neg]
    congr 1
    grind
  have hm0 : 0 ≤ (x.mant : Rat) * pw x.lsbExp :=
    Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
  have habs : Rat.abs x.toRat ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
    have hmant : (x.mant : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := by
      have hb := mant_lt x
      exact_mod_cast (by omega : x.mant ≤ 2 ^ 53 - 1)
    have hpw : pw x.lsbExp ≤ pw 971 := pw_le (lsbExp_le x hx)
    have h1 := Rat.mul_le_mul_of_nonneg_right hmant (Rat.le_of_lt (pw_pos x.lsbExp))
    have hnn : (0 : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := Rat.natCast_nonneg
    have h2 := Rat.mul_le_mul_of_nonneg_left hpw hnn
    by_cases hs : x.sign = true
    · rw [toRat_of_finite hx, if_pos hs, abs_neg, abs_eq_ite, if_neg (by grind)]
      grind
    · rw [toRat_of_finite hx, if_neg hs, abs_eq_ite, if_neg (by grind)]
      grind
  have h971 : pw 971 = 2 * pw 970 := pw_succ 970
  have hB : ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 = 18014398509481982 * pw 970 := by
    rw [h971]
    grind
  have hK : overflowLimit = 18014398509481983 * pw 970 := by
    unfold overflowLimit
    rw [show ((2 ^ 54 - 1 : Nat) : Rat) = 18014398509481983 by decide]
  have hc : (18014398509481982 : Rat) * (1 / (2 * 10 ^ 16)) < 1 := by grind
  have hP : 0 < pw 970 := pw_pos _
  have hdabs := abs_add_le' x.toRat (d - x.toRat)
  have e1 : x.toRat + (d - x.toRat) = d := by grind
  rw [e1] at hdabs
  have hfin : (ofRat d).isFinite = true := by
    rw [ofRat_isFinite, hK]
    grind
  have hnear := ofRat_nearest d hfin hx
  have htoRat : (ofRat d).toRat = x.toRat := by
    refine Classical.byContradiction fun hne => ?_
    have hs := sep hx hfin (fun h => hne h.symm)
    have htri := abs_add_le' (x.toRat - d) (d - (ofRat d).toRat)
    have e2 : x.toRat - d + (d - (ofRat d).toRat) = x.toRat - (ofRat d).toRat := by grind
    rw [e2] at htri
    have hP53 : (2 : Rat) * (1 / (2 * 10 ^ 16)) < pw (-53) := by
      rw [pw_neg]
      have h : pw 53 = 9007199254740992 := by
        have := pw_natCast 53
        exact_mod_cast (this.trans (by decide))
      rw [h]
      grind
    have hpos : 0 < Rat.abs x.toRat := by
      rw [abs_eq_ite]
      by_cases hxn : x.toRat < 0
      · rw [if_pos hxn]
        grind
      · rw [if_neg hxn]
        grind
    have hmul := Rat.mul_lt_mul_of_pos_left hP53 hpos
    grind
  have hz : (ofRat d).isZero = false := by
    cases h : (ofRat d).isZero with
    | false => rfl
    | true =>
      exfalso
      have := toRat_of_isZero h
      rw [htoRat] at this
      exact hx0 this
  exact toRat_inj hfin hx hz htoRat

end PyLean.Pickle.Marshal.FloatRound
