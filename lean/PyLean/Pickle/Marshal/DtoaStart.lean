import PyLean.Pickle.Marshal.DtoaGlue
import PyLean.Pickle.Marshal.DtoaSmall2

/-!
# `SmallIntPathAscii` from the starting bound of the small-integer digit loop

`SmallStart` is the one numeric fact left: on the small-integer path the (absolute) value `u` is an
integer `n` with `0 <= n <= 20 * 10^k`, where `k` is the decimal-exponent estimate of dtoa.c:2400.
`small_digits` (DtoaSmall.lean) shows the digit loop keeps every digit below 128 from there.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64

/-- On the small-integer path, `|dd|` is finite, nonnegative and at most `20 * 10^k`, for the `k` that
`_Py_dg_dtoa` computed (dtoa.c:2400-2440). Proven in DtoaFinal.lean. -/
def SmallStart : Prop :=
  ∀ dd : F64, smallPath dd → (dU dd).isFinite = true ∧ 0 ≤ (dU dd).toRat ∧
    (dU dd).toRat ≤ (((20 * (10 : Int) ^ (dBeK dd).2.toNat : Int)) : Rat)

theorem smallIntPathAscii_of (hS : SmallStart) : SmallIntPathAscii := by
  intro dd out hp h
  have h0 := h
  rw [dFull_eq] at h
  unfold dFull at h
  have hsp : ¬ (((word0 (dU dd) &&& Exp_mask) == Exp_mask) = true) := by simpa using hp.1
  rw [if_neg hsp] at h
  have hz : ¬ ((dU dd).isZero = true) := by simpa using hp.2.1
  rw [if_neg hz] at h
  rcases hd : d2b (dU dd) with ⟨b, be, bbits⟩
  rcases hf : dFront (dU dd) be bbits with ⟨d2', i1, denorm⟩
  rcases hk : dK (dU dd) d2' i1 with ⟨k, kc⟩
  rw [hd] at h
  dsimp only at h
  rw [hf] at h
  dsimp only at h
  rw [hk] at h
  dsimp only at h
  rcases hsplit : dSplit bbits i1 k with ⟨b2, s2, b5, s5⟩
  rw [hsplit] at h
  dsimp only at h
  have hbk : dBeK dd = (be, k) := by simp [dBeK, hd, hf, hk]
  have hbe := hp.2.2.1
  have hkk := hp.2.2.2
  rw [hbk] at hbe hkk
  dsimp only at hbe hkk
  obtain ⟨hfin, hnn, hle⟩ := hS dd hp
  rw [hbk] at hle
  dsimp only at hle
  unfold dTail at h
  rw [if_neg (by decide)] at h
  dsimp only at h
  have hbr' : (0 ≤ be && k ≤ Int_max) = true := by simp only [Bool.and_eq_true, decide_eq_true_eq]; exact ⟨hbe, hkk⟩
  rw [if_pos hbr'] at h
  rw [if_neg (by decide)] at h
  have h' := Option.some.inj h
  rw [← h']
  intro c hc
  have hc' : c ∈ (smallIntDigits (tens k.toNat) 17 40 1 (dU dd) [] k).1.reverse := hc
  rw [List.mem_reverse] at hc'
  have hj : k.toNat ≤ 14 := by simp [Int_max] at hkk; omega
  have hpos : (0 : Int) < 10 ^ k.toNat := by
    have : 0 < (10 : Nat) ^ k.toNat := Nat.pow_pos (by decide)
    exact_mod_cast this
  have hq0 : (0 : Rat) ≤ (((20 * 10 ^ k.toNat : Int)) : Rat) := by
    have : (0 : Int) ≤ 20 * 10 ^ k.toNat := by omega
    exact_mod_cast this
  exact small_digits2 k.toNat hj 17 40 1 (dU dd) [] k hfin
    (by grind) hle (by simp) c hc'

theorem writerFloatStr_of_start (hS : SmallStart) : WriterFloatStr :=
  writerFloatStr_of_small (smallIntPathAscii_of hS)

end PyLean.Pickle.Marshal
