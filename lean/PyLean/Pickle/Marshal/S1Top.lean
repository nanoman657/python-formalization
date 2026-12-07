import PyLean.Pickle.Marshal.DtoaLimbs

/-!
# Both bounds on the top limb of the divisor `S` in `_Py_dg_dtoa`

`DtoaLimbs.S1_top` gives `2^26 ≤ S.top`. `fixedDigits_spec` needs `2^27 ≤ S.top < 2^28`, so that
`10 * S` still fits in `S->wds` limbs (dtoa.c:2447-2452, the `dshift` normalisation to 4 leading
zero bits). This file proves the upper bound by the same case split as `lshift_top_ge`.
-/

namespace PyLean.Binary64
open Bigint

theorem top_shift_arith_lt (t h k' : Nat) (ht : 0 < t) (ht32 : t < 2 ^ 32) (hh : h < 32)
    (hk0 : 0 < k') (hk1 : k' < 32)
    (hs1 : 2 ^ 31 ≤ t * 2 ^ h) (hs2 : t * 2 ^ h < 2 ^ 32) (hm : (k' + 4 + 32 - h) % 32 = 0)
    (hhk : h ≤ k' + 4 + 32) :
    (∀ z, z < 2 ^ k' → t * 2 ^ k' < 2 ^ 32 → t * 2 ^ k' + z < 2 ^ 28) ∧
      (2 ^ 32 ≤ t * 2 ^ k' → t / 2 ^ (32 - k') < 2 ^ 28) := by
  have hcases : k' + 4 = h ∨ k' = h + 28 := by omega
  rcases hcases with e | e
  · have e2 : 2 ^ h = 2 ^ k' * 16 := by
      rw [← e, Nat.pow_add]
    refine ⟨fun z hz _ => ?_, fun hge => ?_⟩
    · -- t < 2^(32-h), so (t+1) * 2^k' ≤ 2^(32-h) * 2^k' = 2^28
      have e3 : 2 ^ 32 = 2 ^ h * 2 ^ (32 - h) := by rw [← Nat.pow_add]; congr 1; omega
      have htl : t < 2 ^ (32 - h) := by
        apply Nat.lt_of_mul_lt_mul_right (a := 2 ^ h)
        rw [e3] at hs2; rw [Nat.mul_comm (2 ^ (32 - h))]; exact hs2
      have e4 : 2 ^ (32 - h) * 2 ^ k' = 2 ^ 28 := by
        rw [← Nat.pow_add]; congr 1; omega
      have : (t + 1) * 2 ^ k' ≤ 2 ^ (32 - h) * 2 ^ k' := Nat.mul_le_mul_right _ htl
      rw [e4] at this
      have : (t + 1) * 2 ^ k' = t * 2 ^ k' + 2 ^ k' := by rw [Nat.add_mul]; simp
      omega
    · rw [e2, ← Nat.mul_assoc] at hs2; omega
  · have e2 : 2 ^ k' = 2 ^ h * 2 ^ 28 := by rw [e, Nat.pow_add]
    have hle : h ≤ 3 := by omega
    refine ⟨fun z hz hlt => ?_, fun _ => ?_⟩
    · exfalso
      rw [e2, ← Nat.mul_assoc] at hlt
      have : 2 ^ 31 * 2 ^ 28 ≤ t * 2 ^ h * 2 ^ 28 := Nat.mul_le_mul_right _ hs1
      have h3 : 2 ^ 32 ≤ 2 ^ 31 * 2 ^ 28 := by decide
      omega
    · have e3 : 32 - k' = 4 - h := by omega
      rw [e3]
      rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _)]
      have e4 : 2 ^ 28 * 2 ^ (4 - h) * 2 ^ h = 2 ^ 32 := by
        rw [Nat.mul_assoc, Nat.mul_comm (2 ^ (4 - h)), ← Nat.pow_add, ← Nat.pow_add]
        congr 1; omega
      apply Nat.lt_of_mul_lt_mul_right (a := 2 ^ h)
      rw [e4]; exact hs2

theorem lshift_top_lt (b : Bigint) (k : Nat) (hb : Limbs32 b.x) (hn : TopNz b.x)
    (hk : ((k : Int) + 4 - (hi0bits b.top : Int)) % 32 = 0) : (lshift b k).top < 2 ^ 28 := by
  have ht0 : b.top ≠ 0 := hn.2
  have ht32 := limbs32_top_lt b hb
  obtain ⟨hh, hs1, hs2⟩ := hi0bitsSpec_proven.2 b.top (Nat.pos_of_ne_zero ht0) ht32
  have hnz : b.isZero = false := by
    cases hz : b.isZero
    · rfl
    · exfalso
      have := isZero_val hz
      unfold Bigint.isZero at hz
      simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hz
      obtain ⟨h0, h1⟩ := hz
      unfold Bigint.top at ht0
      unfold Bigint.wds at h1
      unfold Bigint.x0 at h0
      cases hx : b.x with
      | nil => exact hn.1 hx
      | cons a as =>
        cases as with
        | nil => simp [hx] at h0 ht0; exact ht0 h0
        | cons c cs => simp [hx] at h1
  have hbase : ∀ (e : hi0bits b.top = 4), b.top < 2 ^ 28 := by
    intro e
    rw [e] at hs2
    omega
  unfold lshift
  by_cases hz : (k == 0 || b.isZero) = true
  · simp only [hz, ↓reduceIte]
    have : k = 0 := by simpa [hnz] using hz
    subst this
    exact hbase (by omega)
  · simp only [hz, ↓reduceIte]
    by_cases hk' : (k % 32 != 0) = true
    · simp only [hk', ↓reduceIte]
      have hk32 : 0 < k % 32 := by simp at hk'; omega
      have hne : lshiftLoop (k % 32) b.x 0 ≠ [] := lshiftLoop_ne_nil _ _ _ hn.1
      have htop : (List.replicate (k / 32) 0 ++ lshiftLoop (k % 32) b.x 0).getLastD 0 =
          (lshiftLoop (k % 32) b.x 0).getLastD 0 := getLastD_append_ne _ _ hne
      show (List.replicate (k / 32) 0 ++ lshiftLoop (k % 32) b.x 0).getLastD 0 < 2 ^ 28
      rw [htop]
      have hm : ((k % 32) + 4 + 32 - hi0bits b.top) % 32 = 0 := by omega
      have arith := top_shift_arith_lt b.top (hi0bits b.top) (k % 32) (Nat.pos_of_ne_zero ht0) ht32 hh
        hk32 (Nat.mod_lt _ (by decide)) hs1 hs2 hm (by omega)
      have hl := lshiftLoop_last hk32 (Nat.mod_lt _ (by decide)) b.x 0 hn.1 hb (Nat.two_pow_pos _)
      have hbt : b.x.getLastD 0 = b.top := rfl
      rw [hbt] at hl
      by_cases hlt : b.top * 2 ^ (k % 32) < 2 ^ 32
      · obtain ⟨z', hz', e⟩ := hl.1 hlt
        have := arith.1 z' hz' hlt
        omega
      · have := hl.2 (by omega)
        have := arith.2 (by omega)
        omega
    · simp only [hk', ↓reduceIte]
      have h0 : k % 32 = 0 := by simpa using hk'
      show (List.replicate (k / 32) 0 ++ b.x).getLastD 0 < 2 ^ 28
      rw [getLastD_append_ne _ _ hn.1]
      exact hbase (by omega)

theorem S1_top_bounds (s5 : Nat) (s23 : Int) (h : 0 ≤ s23) :
    let S0 := if 0 < s5 then pow5mult (i2b 1) s5 else i2b 1
    let i := dshift S0 s23
    let s24 := s23 + i
    2 ^ 27 ≤ (if 0 < s24 then lshift S0 s24.toNat else S0).top ∧
      (if 0 < s24 then lshift S0 s24.toNat else S0).top < 2 ^ 28 := by
  intro S0 i s24
  obtain ⟨hn, _, hl⟩ := topNz_S0 s5
  have hd := dshiftSpec_proven S0 s23
  have hmax : max s23 0 = s23 := by omega
  rw [hmax] at hd
  have hmod : (((s24.toNat : Nat) : Int) + 4 - (hi0bits S0.top : Int)) % 32 = 0 := by
    have : ((s24.toNat : Nat) : Int) = s24 := by
      have : 0 ≤ s24 := by simp only [s24, i]; have := Nat.zero_le (dshift S0 s23); omega
      omega
    rw [this]; simp only [s24, i]; omega
  by_cases hp : 0 < s24
  · simp only [hp, ↓reduceIte]
    exact ⟨lshift_top_ge S0 s24.toNat hl hn hmod, lshift_top_lt S0 s24.toNat hl hn hmod⟩
  · simp only [hp, ↓reduceIte]
    have hm0 : (((0 : Nat) : Int) + 4 - (hi0bits S0.top : Int)) % 32 = 0 := by
      have h0 : s24 = 0 := by simp only [s24, i]; have := Nat.zero_le (dshift S0 s23); omega
      rw [h0] at hmod; simpa using hmod
    have e : lshift S0 0 = S0 := by unfold lshift; simp
    have h1 := lshift_top_ge S0 0 hl hn hm0
    have h2 := lshift_top_lt S0 0 hl hn hm0
    rw [e] at h1 h2
    exact ⟨h1, h2⟩

end PyLean.Binary64
