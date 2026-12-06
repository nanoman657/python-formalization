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

end PyLean.Pickle.Marshal
