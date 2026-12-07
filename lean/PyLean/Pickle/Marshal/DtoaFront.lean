import PyLean.Pickle.Marshal.DtoaGlue
import PyLean.Binary64.DtoaProps

/-!
# The bits of `dFront` on a normal number

`dU dd` is `|dd|`, and for a normal `u` the front end of `_Py_dg_dtoa` (dtoa.c:2300-2320) returns
the mantissa in `[1, 2)` (exponent field 1023, same fraction) and `i1 = bexp - 1023`.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64

theorem dU_eq (dd : F64) : dU dd = dd.abs := by
  unfold dU
  have h := sign_word dd
  by_cases hs : dd.sign = true
  · have h1 : (word0 dd &&& Sign_bit != 0) = true := by rw [h]; exact hs
    rw [if_pos h1]
    have := clear_sign dd
    rw [if_pos hs] at this
    exact this
  · have h1 : ¬ ((word0 dd &&& Sign_bit != 0) = true) := by rw [h]; exact hs
    rw [if_neg h1]
    have hs' : dd.sign = false := by simpa using hs
    unfold F64.abs
    simp [hs']

theorem front_normal (u : F64) (hs : u.sign = false) (h0 : u.bexp ≠ 0) (be : Int) (bbits : Nat) :
    ∃ d2' : F64, dFront u be bbits = (d2', (u.bexp : Int) - 1023, false) ∧ d2'.sign = false ∧
      d2'.bexp = 1023 ∧ d2'.frac = u.frac := by
  obtain ⟨h1, h2, h3⟩ := word_parts u
  have hb := F64.bexp_lt u
  have hf := F64.frac_lt u
  simp only [hs, Bool.false_eq_true, ↓reduceIte] at h1
  have hi0 : (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20) = u.bexp := by
    have e : Exp_mask / 2 ^ 20 = 2 ^ 11 - 1 := by decide
    rw [e, Nat.and_two_pow_sub_one_eq_mod]
    omega
  have hfw := frac_word u
  have hor : (word0 u &&& Frac_mask) ||| Exp_1 = 1023 * 2 ^ 20 + u.frac / 2 ^ 32 := by
    have e1 : Exp_1 = 1023 <<< 20 := by decide
    rw [hfw, Nat.or_comm, e1]
    have := Nat.shiftLeft_add_eq_or_of_lt (i := 20) (b := u.frac / 2 ^ 32) (by omega) 1023
    rw [← this, Nat.shiftLeft_eq]
  refine ⟨mkWords (1023 * 2 ^ 20 + u.frac / 2 ^ 32) (word1 u), ?_, ?_, ?_, ?_⟩
  · unfold dFront
    simp only [hi0, hor]
    have : (u.bexp != 0) = true := by simpa using h0
    rw [if_pos this]
    simp [Bias]
  · unfold mkWords F64.ofBits F64.sign
    simp only [decide_eq_false_iff_not, Nat.not_le]
    omega
  · unfold mkWords F64.ofBits F64.bexp
    dsimp only
    omega
  · unfold mkWords F64.ofBits F64.frac at *
    dsimp only
    omega

theorem toRat_fields (x : F64) (hs : x.sign = false) (hf : x.isFinite = true) :
    x.toRat = (x.mant : Rat) * pw x.lsbExp := by
  unfold F64.toRat
  simp [hf, hs, dyadic_eq]

theorem pw52 (e : Int) : pw (52 + e) = 2 ^ 52 * pw e := by
  rw [pw_add]
  have : pw (52 : Int) = ((2 ^ 52 : Nat) : Rat) := pw_natCast 52
  rw [this]; push_cast; rfl

theorem norm_bounds (x : F64) (hs : x.sign = false) (hf : x.isFinite = true) (h0 : x.bexp ≠ 0) :
    pw ((x.bexp : Int) - 1023) ≤ x.toRat ∧ x.toRat < pw ((x.bexp : Int) - 1022) := by
  have hm : x.mant = 2 ^ 52 + x.frac := by unfold F64.mant; simp [h0]
  have hl : x.lsbExp = (x.bexp : Int) - 1075 := by
    unfold F64.lsbExp
    have : 1 ≤ x.bexp := Nat.pos_of_ne_zero h0
    rw [Nat.max_eq_left this]
  have hfl := F64.frac_lt x
  rw [toRat_fields x hs hf, hm, hl]
  have e1 : pw ((x.bexp : Int) - 1023) = 2 ^ 52 * pw ((x.bexp : Int) - 1075) := by
    rw [← pw52]; congr 1; omega
  have e2 : pw ((x.bexp : Int) - 1022) = 2 ^ 53 * pw ((x.bexp : Int) - 1075) := by
    have : pw (1 + ((x.bexp : Int) - 1023)) = 2 * pw ((x.bexp : Int) - 1023) := by
      rw [pw_add, pw_one]
    rw [show (x.bexp : Int) - 1022 = 1 + ((x.bexp : Int) - 1023) by omega, this, e1]
    grind
  have hp := pw_pos ((x.bexp : Int) - 1075)
  have hfq : (x.frac : Rat) < 2 ^ 52 := by exact_mod_cast hfl
  have hfq0 : (0 : Rat) ≤ x.frac := by exact_mod_cast Nat.zero_le _
  push_cast
  rw [e1, e2]
  constructor
  · have := Rat.mul_le_mul_of_nonneg_right (show (2 : Rat) ^ 52 ≤ 2 ^ 52 + x.frac by grind) (Rat.le_of_lt hp)
    exact this
  · have := Rat.mul_lt_mul_of_pos_right (show (2 : Rat) ^ 52 + x.frac < 2 ^ 53 by grind) hp
    exact this

theorem denorm_bound (x : F64) (hs : x.sign = false) (hf : x.isFinite = true) (h0 : x.bexp = 0) :
    x.toRat < pw (-1022) := by
  have hm : x.mant = x.frac := by unfold F64.mant; simp [h0]
  have hl : x.lsbExp = -1074 := by unfold F64.lsbExp; rw [h0]; decide
  have hfl := F64.frac_lt x
  rw [toRat_fields x hs hf, hm, hl]
  have e1 : pw (-1022) = 2 ^ 52 * pw (-1074) := by
    rw [← pw52]; congr 1
  have hp := pw_pos (-1074)
  have hfq : (x.frac : Rat) < 2 ^ 52 := by exact_mod_cast hfl
  rw [e1]
  exact Rat.mul_lt_mul_of_pos_right hfq hp

end PyLean.Pickle.Marshal
