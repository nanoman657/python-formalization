import PyLean.Pickle.Marshal.QuoremProof

/-!
# Bigint facts for the mode-2 digit loop `fixedDigits` (dtoa.c:2756-2787)

The loop calls `quorem`, `lshift b1 1`, `cmp` and `multadd b1 10 0` on a remainder `b1 < S`.
This file proves the facts the loop invariant needs about those calls: the result stays `Normal`,
`2 * b1` and `10 * b1` have the values the C code computes, and `10 * b1` still fits in
`S->wds` limbs. It touches no registry row.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64 PyLean.Binary64.Bigint

/-- A `Normal` Bigint that is not zero has a nonzero top limb. -/
theorem normal_nz_topNz (b : Bigint) (hN : Normal b) (hz : b.isZero = false) : TopNz b.x := by
  refine ⟨hN.ne, ?_⟩
  rcases hN.top with h1 | h1
  · cases hx : b.x with
    | nil => exact absurd hx hN.ne
    | cons d ds =>
      have : ds = [] := by
        apply List.length_eq_zero_iff.1
        have : b.wds = 1 := h1
        simp only [Bigint.wds, hx, List.length_cons] at this
        omega
      subst this
      unfold Bigint.isZero Bigint.x0 Bigint.wds at hz
      simp only [hx] at hz
      simp at hz ⊢
      omega
  · exact h1

/-- The top limb of `lshiftLoop 1` is nonzero when the top limb of the input is. -/
theorem topNz_lshiftLoop1 (x : List Nat) (hx : TopNz x) (hl : Limbs32 x) :
    TopNz (lshiftLoop 1 x 0) := by
  refine ⟨lshiftLoop_ne_nil 1 x 0 hx.1, ?_⟩
  have hlast := lshiftLoop_last (k := 1) (by decide) (by decide) x 0 hx.1 hl (by decide)
  have h0 := hx.2
  by_cases hlt : x.getLastD 0 * 2 ^ 1 < 2 ^ 32
  · obtain ⟨z', hz', e⟩ := hlast.1 hlt
    rw [e]
    have : 0 < x.getLastD 0 := Nat.pos_of_ne_zero h0
    omega
  · have hge : 2 ^ 32 ≤ x.getLastD 0 * 2 ^ 1 := by omega
    rw [hlast.2 hge]
    simp only [Nat.pow_one] at hge
    show ¬ (x.getLastD 0 / 2 ^ (32 - 1) = 0)
    have : 2 ^ (32 - 1) = 2147483648 := by decide
    rw [this]
    simp only [Nat.reducePow] at hge
    omega

theorem normal_lshift1 (b : Bigint) (hN : Normal b) (hz : b.isZero = false) :
    Normal (lshift b 1) ∧ (lshift b 1).val = b.val * 2 := by
  have hT := normal_nz_topNz b hN hz
  have hv := lshiftValue_proven b 1 hN.limbs
  refine ⟨?_, by simpa using hv⟩
  have hs : lshift b 1 = { x := lshiftLoop 1 b.x 0 } := by
    simp [lshift, hz]
  have hT2 := topNz_lshiftLoop1 b.x hT hN.limbs
  have hl := limbs32_lshift b 1 hN.limbs
  rw [hs] at hl ⊢
  exact ⟨hl, hT2.1, Or.inr hT2.2⟩

/-- `10 * S.val` fits in `S.wds` limbs when `S` is `Normal` with top limb below `2^28`. -/
theorem ten_S_lt (S : Bigint) (hSN : Normal S) (ht2 : S.top < 2 ^ 28) :
    10 * S.val < 2 ^ (32 * S.wds) := by
  obtain ⟨L, t, hSx, htop, hL, ht32, hSval, hLlt⟩ := split_top S.x hSN.ne hSN.limbs
  have hn : S.wds = L.length + 1 := by
    have : S.x.length = L.length + 1 := by rw [hSx]; simp
    exact this
  have htS : S.top = t := htop
  have hV : S.val = limbsVal S.x := rfl
  have e : 2 ^ (32 * (L.length + 1)) = 2 ^ 32 * 2 ^ (32 * L.length) := by
    rw [Nat.mul_add, Nat.pow_add]; simp [Nat.mul_comm]
  rw [hn, e]
  have ht : t < 2 ^ 28 := by omega
  have h1 : 2 ^ (32 * L.length) * t + 2 ^ (32 * L.length) ≤ 2 ^ (32 * L.length) * 2 ^ 28 := by
    have : 2 ^ (32 * L.length) * (t + 1) ≤ 2 ^ (32 * L.length) * 2 ^ 28 :=
      Nat.mul_le_mul_left _ (by omega)
    grind
  have h2 : 10 * 2 ^ 28 < 2 ^ 32 := by decide
  have h3 : 10 * (2 ^ (32 * L.length) * 2 ^ 28) ≤ 2 ^ (32 * L.length) * (10 * 2 ^ 28) := by grind
  have h4 : 2 ^ (32 * L.length) * (10 * 2 ^ 28) ≤ 2 ^ (32 * L.length) * 2 ^ 32 :=
    Nat.mul_le_mul_left _ (by omega)
  have h5 : 0 < 2 ^ (32 * L.length) := Nat.two_pow_pos _
  have h6 : 2 ^ (32 * L.length) * (10 * 2 ^ 28) < 2 ^ (32 * L.length) * 2 ^ 32 :=
    Nat.mul_lt_mul_of_pos_left h2 h5
  grind

/-- A `Normal` Bigint whose value is below `2^(32 n)` has at most `n` limbs. -/
theorem normal_wds_le (b : Bigint) (hN : Normal b) (n : Nat) (hn : 1 ≤ n)
    (hv : b.val < 2 ^ (32 * n)) : b.wds ≤ n := by
  by_cases h1 : 1 < b.wds
  · have h := top_lower hN h1
    have : 32 * (b.wds - 1) < 32 * n := by
      apply Classical.byContradiction
      intro hc
      have := Nat.pow_le_pow_right (show 0 < 2 by decide) (show 32 * n ≤ 32 * (b.wds - 1) by omega)
      omega
    omega
  · omega

/-- `10 * b1` for a nonzero `Normal` remainder `b1 < S`: still `Normal` and within `S.wds` limbs. -/
theorem normal_multadd10 (S b : Bigint) (hSN : Normal S) (ht2 : S.top < 2 ^ 28) (hN : Normal b)
    (hz : b.isZero = false) (hlt : b.val < S.val) :
    Normal (multadd b 10 0) ∧ (multadd b 10 0).val = 10 * b.val ∧
      (multadd b 10 0).wds ≤ S.wds := by
  have hT := normal_nz_topNz b hN hz
  have hv : (multadd b 10 0).val = b.val * 10 + 0 := multadd_val b 10 0
  have hT2 := topNz_multaddLoop 10 (by decide) b.x 0 hT
  have hl := limbs32_multadd b 10 (by decide) hN.limbs
  have hNm : Normal (multadd b 10 0) := ⟨hl, hT2.1, Or.inr hT2.2⟩
  refine ⟨hNm, by omega, ?_⟩
  have hS := ten_S_lt S hSN ht2
  have hn1 : 1 ≤ S.wds := by
    have := hSN.ne
    cases hx : S.x with
    | nil => exact absurd hx this
    | cons d ds => simp [Bigint.wds, hx]
  exact normal_wds_le _ hNm S.wds hn1 (by omega)

end PyLean.Pickle.Marshal
