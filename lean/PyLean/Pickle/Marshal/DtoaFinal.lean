import PyLean.Pickle.Marshal.DtoaStart
import PyLean.Pickle.Marshal.DtoaBound

/-!
# `w_float_str` is ASCII, unconditionally

`SmallStart`: on the small-integer path `|dd|` is finite, nonnegative and at most `20 * 10^k`.
A denormal is below `2^-1022`; a normal number has `u` in `[2^i1, 2^(i1+1))`, a mantissa
`d2'` in `[1, 2)`, and `start_bound` turns `k <= 14` into the bound.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64 F64

theorem toRat_nonneg_of_sign (x : F64) (hs : x.sign = false) (hf : x.isFinite = true) :
    0 ≤ x.toRat := by
  rw [toRat_fields x hs hf]
  have hp := pw_pos x.lsbExp
  have : (0 : Rat) ≤ (x.mant : Rat) := by exact_mod_cast Nat.zero_le _
  have := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt hp)
  grind

theorem smallStart_proven : SmallStart := by
  intro dd hp
  have hu := dU_eq dd
  have hs : (dU dd).sign = false := by rw [hu]; exact (abs_fields dd).1
  have hsp : ¬ (((word0 (dU dd) &&& Exp_mask) == Exp_mask) = true) := by simpa using hp.1
  have hfin : (dU dd).isFinite = true := by
    rw [isFinite_eq]
    intro h
    apply hsp
    rw [exp_word hs, h]
    decide
  refine ⟨hfin, toRat_nonneg_of_sign _ hs hfin, ?_⟩
  have hbe := hp.2.2.1
  have hk14 := hp.2.2.2
  rcases hd : d2b (dU dd) with ⟨b, be, bbits⟩
  by_cases h0 : (dU dd).bexp = 0
  · have hden := denorm_bound _ hs hfin h0
    have h1 : pw (-1022) ≤ pw (4 : Int) := pw_le (by omega)
    rw [show pw (4 : Int) = ((2 ^ 4 : Nat) : Rat) from pw_nat 4] at h1
    have h3 : (dU dd).toRat < ((16 : Int) : Rat) := by
      have e : ((2 ^ 4 : Nat) : Rat) = ((16 : Int) : Rat) := by decide
      rw [e] at h1; grind
    exact le_20 _ 16 _ h3 (by have := pow10_pos (dBeK dd).2.toNat; omega)
  · obtain ⟨d2', hfr, hs2, hb2, hf2⟩ := front_normal (dU dd) hs h0 be bbits
    have hnb := norm_bounds (dU dd) hs hfin h0
    have hdf : d2'.isFinite = true := by rw [isFinite_eq]; omega
    have hd0 : d2'.bexp ≠ 0 := by omega
    have hdb := norm_bounds d2' hs2 hdf hd0
    rw [show (d2'.bexp : Int) - 1023 = 0 by omega, show (d2'.bexp : Int) - 1022 = 1 by omega,
      pw_zero, pw_one] at hdb
    have hb47 : (dU dd).bexp ≠ 2047 := (isFinite_eq _).1 hfin
    have hb48 := F64.bexp_lt (dU dd)
    rcases hk : dK (dU dd) d2' ((dU dd).bexp - 1023) with ⟨k, kc⟩
    have hbk : dBeK dd = (be, k) := by
      unfold dBeK
      rw [hd]
      dsimp only
      rw [hfr]
      dsimp only
      rw [hk]
    have hk14' : k ≤ 14 := by
      have := hk14
      rw [hbk] at this
      simpa [Int_max] using this
    rw [hbk]
    dsimp only
    have hhi : (dU dd).toRat < pw (((dU dd).bexp : Int) - 1023 + 1) := by
      rw [show ((dU dd).bexp : Int) - 1023 + 1 = ((dU dd).bexp : Int) - 1022 by omega]
      exact hnb.2
    exact start_bound (dU dd) d2' ((dU dd).bexp - 1023) hfin hnb.1 hhi hdf hdb.1
      (Rat.le_of_lt hdb.2) (by omega) (by omega) k kc hk hk14'

theorem smallIntPathAscii_proven : SmallIntPathAscii := smallIntPathAscii_of smallStart_proven

theorem writerFloatStr_proven : WriterFloatStr := writerFloatStr_of_small smallIntPathAscii_proven

theorem dtoaDigitsAscii_proven : DtoaDigitsAscii := dtoaDigitsAscii_of smallIntPathAscii_proven

end PyLean.Pickle.Marshal
