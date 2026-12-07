import PyLean.Pickle.Marshal.DtoaEst
import PyLean.Pickle.Marshal.DtoaFront

/-!
# The starting bound of the small-integer digit loop

If `u` lies in `[2^i1, 2^(i1+1))` and `k` is what `dK` computes from a mantissa in `[1, 2]`, then
`k <= 14` forces `u <= 20 * 10^k`. The estimate is monotone in the mantissa (`ds_mono`), so it is
bounded below by its value at mantissa 1, which is tabulated by the kernel for `4 <= i1 <= 1023`.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64 F64

theorem dsTable : ∀ n : Fin 1020,
    let i1 : Int := (n.val : Int) + 4
    let T : Int := (dsOf (F64.ofBits 0x3ff0000000000000) i1).truncInt
    0 ≤ T ∧ (T : Rat) ≤ (dsOf (F64.ofBits 0x3ff0000000000000) i1).toRat ∧
      (i1 ≤ 52 → 2 ^ (i1.toNat + 1) ≤ 20 * 10 ^ T.toNat) ∧ (53 ≤ i1 → 15 ≤ T) := by
  decide +kernel

theorem one_facts : (F64.ofBits 0x3ff0000000000000).isFinite = true ∧
    (F64.ofBits 0x3ff0000000000000).toRat = 1 := by decide +kernel

theorem d0_toRat : d0.toRat = 0 := by unfold d0; exact zero_toRat false

theorem d0_finite : d0.isFinite = true := by unfold d0; exact zero_isFinite false

theorem pw_nat (n : Nat) : pw (n : Int) = ((2 ^ n : Nat) : Rat) := pw_natCast n

theorem pow10_pos (n : Nat) : (1 : Int) ≤ 10 ^ n := by
  have : 0 < (10 : Nat) ^ n := Nat.pow_pos (by decide)
  exact_mod_cast this

theorem tens_lt (u : F64) (huf : u.isFinite = true) (n : Nat) (hn : n ≤ 15)
    (h : F64.lt u (tens n) = true) : u.toRat < (((10 ^ n : Int)) : Rat) := by
  have hIv : IV (tens n) (10 ^ n) := IV_ofInt _ (by
    have e : ((10 ^ n : Int)).natAbs = 10 ^ n := by simp [Int.natAbs_pow]
    have : (10 : Nat) ^ n ≤ 10 ^ 15 := Nat.pow_le_pow_right (by decide) hn
    rw [e]; omega)
  rw [lt_of_finite huf hIv.1] at h
  have h' := of_decide_eq_true h
  rw [hIv.2.1] at h'
  exact h'

theorem le_20 (u : F64) (m : Int) (n : Nat) (h : u.toRat < (m : Rat)) (hm : m ≤ 20 * 10 ^ n) :
    u.toRat ≤ ((20 * 10 ^ n : Int) : Rat) := by
  have : (m : Rat) ≤ ((20 * 10 ^ n : Int) : Rat) := by exact_mod_cast hm
  have h2 : u.toRat < ((20 * 10 ^ n : Int) : Rat) := by grind
  exact Rat.le_of_lt h2

set_option maxRecDepth 8192 in
theorem start_bound (u d2' : F64) (i1 : Int) (huf : u.isFinite = true)
    (hlo : pw i1 ≤ u.toRat) (hhi : u.toRat < pw (i1 + 1))
    (hdf : d2'.isFinite = true) (hd1 : 1 ≤ d2'.toRat) (hd2 : d2'.toRat ≤ 2)
    (hi1 : -1023 ≤ i1) (hi2 : i1 ≤ 1023) (k : Int) (kc : Bool) (hk : dK u d2' i1 = (k, kc))
    (hk14 : k ≤ 14) : u.toRat ≤ ((20 * 10 ^ k.toNat : Int) : Rat) := by
  have hp := pow10_pos k.toNat
  by_cases hsm : i1 ≤ 3
  · have h1 : pw (i1 + 1) ≤ pw (4 : Int) := pw_le (by omega)
    have h2 : pw (4 : Int) = ((2 ^ 4 : Nat) : Rat) := pw_nat 4
    rw [h2] at h1
    have h3 : u.toRat < ((16 : Int) : Rat) := by
      have : u.toRat < ((2 ^ 4 : Nat) : Rat) := by grind
      have e : ((2 ^ 4 : Nat) : Rat) = ((16 : Int) : Rat) := by decide
      rw [e] at this; exact this
    exact le_20 u 16 _ h3 (by omega)
  · have hi4 : 4 ≤ i1 := by omega
    have ht := dsTable ⟨(i1 - 4).toNat, by omega⟩
    dsimp only at ht
    have e : (((i1 - 4).toNat : Nat) : Int) + 4 = i1 := by omega
    rw [e] at ht
    obtain ⟨hT0, hTd, hT1, hT2⟩ := ht
    obtain ⟨hof, hov⟩ := one_facts
    obtain ⟨hmono, hdsf, hds1025⟩ := ds_mono d2' (F64.ofBits 0x3ff0000000000000) hdf hof hd1 hd2 hov i1 hi1 hi2
    generalize hTg : (dsOf (F64.ofBits 0x3ff0000000000000) i1).truncInt = T at hT0 hTd hT1 hT2
    have hTds : (T : Rat) ≤ (dsOf d2' i1).toRat := Rat.le_trans hTd hmono
    have hk0 := trunc_bracket (dsOf d2' i1) T 1025 hTds hds1025
    generalize hk0g : (dsOf d2' i1).truncInt = k0 at hk0
    have hlt0 : F64.lt (dsOf d2' i1) d0 = false := by
      rw [lt_of_finite hdsf d0_finite, d0_toRat]
      have : (0 : Rat) ≤ (T : Rat) := by exact_mod_cast hT0
      exact decide_eq_false (fun h => Rat.not_le.mpr h (Rat.le_trans this hTds))
    rw [dK_ds] at hk
    dsimp only at hk
    rw [hk0g, hlt0] at hk
    simp only [Bool.false_and, Bool.false_eq_true, ↓reduceIte] at hk
    split at hk
    · rename_i hr
      split at hk
      · rename_i hu
        obtain ⟨hk1, -⟩ := Prod.mk.inj hk
        have hlt := tens_lt u huf k0.toNat (by omega) hu
        by_cases hi52 : i1 ≤ 52
        · have hkn : k.toNat + 1 = k0.toNat ∨ (k0 = 0 ∧ k.toNat = 0) := by omega
          refine le_20 u _ _ hlt ?_
          rcases hkn with h | ⟨h0, h1⟩
          · rw [← h, Int.pow_succ]; omega
          · rw [h0, h1]; simp
        · exfalso
          have h15 := hT2 (by omega)
          have hk15 : k0.toNat = 15 := by omega
          rw [hk15] at hlt
          have h53 : pw (53 : Int) ≤ pw i1 := pw_le (by omega)
          rw [show pw (53 : Int) = ((2 ^ 53 : Nat) : Rat) from pw_nat 53] at h53
          have hnum : ((10 ^ 15 : Int) : Rat) < ((2 ^ 53 : Nat) : Rat) := by decide
          grind
      · obtain ⟨hk1, -⟩ := Prod.mk.inj hk
        by_cases hi52 : i1 ≤ 52
        · have h1 := hT1 hi52
          have hu2 : u.toRat < ((2 ^ (i1.toNat + 1) : Nat) : Rat) := by
            have e : (i1 + 1 : Int) = ((i1.toNat + 1 : Nat) : Int) := by omega
            rw [e, pw_nat] at hhi; exact hhi
          have hmN : 10 ^ T.toNat ≤ 10 ^ k.toNat :=
            Nat.pow_le_pow_right (show 0 < 10 by decide) (show T.toNat ≤ k.toNat by omega)
          have hN : 2 ^ (i1.toNat + 1) ≤ 20 * 10 ^ k.toNat := by omega
          refine le_20 u ((2 ^ (i1.toNat + 1) : Nat) : Int) k.toNat (by exact_mod_cast hu2) ?_
          exact_mod_cast hN
        · have := hT2 (by omega); omega
    · rename_i hr
      obtain ⟨hk1, -⟩ := Prod.mk.inj hk
      exact absurd (by simp only [Bool.and_eq_true, decide_eq_true_eq]; unfold Ten_pmax; omega) hr

end PyLean.Pickle.Marshal
