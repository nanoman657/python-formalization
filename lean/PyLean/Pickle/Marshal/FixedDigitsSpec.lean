import PyLean.Pickle.Marshal.FixedDigitsBig
import PyLean.Pickle.Marshal.FixedDigitsVal

/-!
# `fixedDigits` rounds to `ilim` digits (dtoa.c:2756-2787)

The non-`leftright` digit loop of `_Py_dg_dtoa` (mode 2, bigint path) and its final round-off.
For a numerator `B0` and divisor `S` with `0 < B0 / S < 10` (the first `quorem` digit is at most 9),
the loop returns digits whose value is within half a unit in the `ilim`-th place of
`B0 / S * 10^k`, ties going to the even digit. The loop invariant is
`B0 * 10^len(s) = 10 * dval(s) * S + b`.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64 PyLean.Binary64.Bigint

theorem p10_addNat (e : Int) (m : Nat) : p10 (e + m) = p10 e * pw10 m := by
  induction m with
  | zero => show p10 (e + 0) = p10 e * 1; simp
  | succ m ih =>
    have h : e + ((m + 1 : Nat) : Int) = (e + m) + 1 := by omega
    rw [h, p10_succ, ih]
    show _ = p10 e * (10 * pw10 m)
    grind

theorem natCast_pw10 (m : Nat) : ((10 ^ m : Nat) : Rat) = pw10 m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    show ((10 ^ m * 10 : Nat) : Rat) = 10 * pw10 m
    have e : ((10 ^ m * 10 : Nat) : Rat) = ((10 ^ m : Nat) : Rat) * 10 := by exact_mod_cast rfl
    rw [e, ih]; grind

theorem strip_mem (s : List Nat) (d : Nat) (h : d ∈ stripTrailingZeros s) : d ∈ s := by
  induction s with
  | nil => simpa [stripTrailingZeros] using h
  | cons a t ih =>
    by_cases ha : a = 48
    · subst ha
      have e : stripTrailingZeros (48 :: t) = stripTrailingZeros t := by
        simp [stripTrailingZeros, List.dropWhile]
      rw [e] at h
      exact List.mem_cons_of_mem _ (ih h)
    · have hb : (a == 48) = false := by simp [ha]
      have e : stripTrailingZeros (a :: t) = a :: t := by
        simp [stripTrailingZeros, List.dropWhile, hb]
      rw [e] at h
      exact h

theorem rat_le_cancel (a c Sq : Rat) (hS : 0 < Sq) (h : a * Sq ≤ c * Sq) : a ≤ c := by
  refine Classical.byContradiction fun hc => ?_
  have hc' : c < a := Rat.not_le.1 hc
  have := Rat.mul_lt_mul_of_pos_right hc' hS
  have := Rat.not_le.2 this
  exact this h

theorem acc_zero (U Dq Sq V X : Rat) (hSq : 0 < Sq) (hV : V = Dq * U)
    (hX : X * Sq = U * (Dq * Sq + 0)) : V - X = 0 := by
  have : (V - X) * Sq = 0 * Sq := by grind
  have h1 := rat_le_cancel (V - X) 0 Sq hSq (by grind)
  have h2 := rat_le_cancel 0 (V - X) Sq hSq (by grind)
  grind

theorem acc_up (U Dq bq Sq V X : Rat) (hU : 0 ≤ U) (hSq : 0 < Sq) (hb0 : 0 ≤ bq) (hb : bq < Sq)
    (hh : Sq ≤ 2 * bq) (hV : V = (Dq + 1) * U) (hX : X * Sq = U * (Dq * Sq + bq)) :
    -U ≤ 2 * (V - X) ∧ 2 * (V - X) ≤ U := by
  have key : (V - X) * Sq = U * (Sq - bq) := by grind
  have A : 0 ≤ U * (Sq - bq) := Rat.mul_nonneg hU (by grind)
  have B : 0 ≤ U * (2 * bq - Sq) := Rat.mul_nonneg hU (by grind)
  have C : 0 ≤ U * Sq := Rat.mul_nonneg hU (by grind)
  constructor
  · apply rat_le_cancel _ _ Sq hSq; grind
  · apply rat_le_cancel _ _ Sq hSq; grind

theorem acc_down (U Dq bq Sq V X : Rat) (hU : 0 ≤ U) (hSq : 0 < Sq) (hb0 : 0 ≤ bq) (hb : bq < Sq)
    (hh : 2 * bq ≤ Sq) (hV : V = Dq * U) (hX : X * Sq = U * (Dq * Sq + bq)) :
    -U ≤ 2 * (V - X) ∧ 2 * (V - X) ≤ U := by
  have key : (V - X) * Sq = -(U * bq) := by grind
  have A : 0 ≤ U * bq := Rat.mul_nonneg hU hb0
  have B : 0 ≤ U * (Sq - 2 * bq) := Rat.mul_nonneg hU (by grind)
  have C : 0 ≤ U * Sq := Rat.mul_nonneg hU (by grind)
  constructor
  · apply rat_le_cancel _ _ Sq hSq; grind
  · apply rat_le_cancel _ _ Sq hSq; grind

theorem S_pos (S : Bigint) (hSN : Normal S) (ht1 : 2 ^ 27 ≤ S.top) : 0 < S.val := by
  obtain ⟨L, t, hSx, htop, hL, ht32, hSval, hLlt⟩ := split_top S.x hSN.ne hSN.limbs
  have htS : S.top = t := htop
  have : 0 < 2 ^ (32 * L.length) * t := Nat.mul_pos (Nat.two_pow_pos _) (by omega)
  have hV : S.val = limbsVal S.x := rfl
  omega

/-- The unit-exchange identity: with `m` digits already produced, `U = 10^(k-m)`. -/
theorem X_eq (Bq Sq : Rat) (k : Int) (m : Nat) :
    Bq / Sq * p10 k * Sq = Bq / Sq * Sq * (p10 (k - m) * pw10 m) := by
  have h : p10 k = p10 (k - m) * pw10 m := by
    have := p10_addNat (k - m) m
    have e : k - (m : Int) + (m : Int) = k := by omega
    rw [e] at this; exact this
  rw [h]; grind

theorem fixedDigits_spec (S : Bigint) (hSN : Normal S) (ht1 : 2 ^ 27 ≤ S.top) (ht2 : S.top < 2 ^ 28)
    (ilim : Int) (hil : 1 ≤ ilim) (B0 : Nat) :
    ∀ (fuel i : Nat) (b : Bigint) (s : List Nat) (k : Int) (r : List Nat × Int),
      i = s.length + 1 → DigitsOK s → Normal b → b.wds ≤ S.wds → b.val < 10 * S.val →
      B0 * 10 ^ s.length = 10 * dval s * S.val + b.val →
      (i : Int) ≤ ilim → ilim - i < fuel →
      fixedDigits S ilim fuel i b s k = some r →
      DigitsOK r.1 ∧
        (-p10 (k + 1 - ilim) ≤ 2 * (val10 r.1 r.2 - (B0 : Rat) / (S.val : Rat) * p10 k) ∧
         2 * (val10 r.1 r.2 - (B0 : Rat) / (S.val : Rat) * p10 k) ≤ p10 (k + 1 - ilim)) := by
  have hSpos := S_pos S hSN ht1
  have hSq : (0 : Rat) < (S.val : Rat) := by exact_mod_cast hSpos
  intro fuel
  induction fuel with
  | zero =>
    intro i b s k r _ _ _ _ _ _ _ hf h
    omega
  | succ f ih =>
    intro i b s k r hi hs hbN hbw hblt hinv hile hfuel h
    have hQ := quoremSpecLimbs_proven b S hbN.limbs hSN.limbs hbw ht1 ht2 hblt
    unfold fixedDigits at h
    generalize hqb : quorem b S = qb at hQ h
    obtain ⟨q, b1⟩ := qb
    simp only at hQ h
    obtain ⟨⟨hbq, hb1S⟩, hb1N, hb1w⟩ := hQ
    have hq9 : q < 10 := by
      have h1 : q * S.val < 10 * S.val := by omega
      exact Nat.lt_of_mul_lt_mul_right h1
    have hdig : DigitsOK ((q + 48) :: s) := by
      intro d hd
      simp at hd
      rcases hd with hd | hd
      · omega
      · exact hs d hd
    -- the invariant after this step
    have hlen : ((q + 48) :: s).length = s.length + 1 := by simp
    have hdv : dval ((q + 48) :: s) = q + 10 * dval s := by simp [dval]
    have hinv' : B0 * 10 ^ s.length = dval ((q + 48) :: s) * S.val + b1.val := by
      rw [hdv]
      have : 10 * dval s * S.val + b.val = (q + 10 * dval s) * S.val + b1.val := by
        rw [hbq] at hinv
        have e : (q + 10 * dval s) * S.val = q * S.val + 10 * dval s * S.val := by grind
        omega
      omega
    -- the real-number identity for the digits produced so far
    have hXS : ((B0 : Rat) / (S.val : Rat) * p10 k) * (S.val : Rat) =
        p10 (k - (s.length : Int)) * (((dval ((q + 48) :: s) : Nat) : Rat) * (S.val : Rat) +
          (b1.val : Rat)) := by
      have h1 := X_eq (B0 : Rat) (S.val : Rat) k s.length
      have h2 : (B0 : Rat) * pw10 s.length =
          ((dval ((q + 48) :: s) : Nat) : Rat) * (S.val : Rat) + (b1.val : Rat) := by
        rw [← natCast_pw10]
        exact_mod_cast hinv'
      have h3 : (B0 : Rat) / (S.val : Rat) * (S.val : Rat) = (B0 : Rat) := by
        have : (S.val : Rat) ≠ 0 := by grind
        grind
      rw [h1, h3, ← h2]
      grind
    have hU : 0 < p10 (k - (s.length : Int)) := p10_pos _
    have hb1q0 : (0 : Rat) ≤ (b1.val : Rat) := by exact_mod_cast Nat.zero_le _
    have hb1qS : (b1.val : Rat) < (S.val : Rat) := by exact_mod_cast hb1S
    -- the value of the produced digits
    have hval : val10 ((q + 48) :: s) k = (dval ((q + 48) :: s) : Rat) * p10 (k - (s.length : Int)) := by
      unfold val10
      rw [hlen]
      have : k + 1 - ((s.length + 1 : Nat) : Int) = k - (s.length : Int) := by omega
      rw [this]
    by_cases hz : b1.isZero = true
    · -- exact
      simp only [hz, ite_true] at h
      have hb1v : b1.val = 0 := isZero_val hz
      cases h
      refine ⟨hdig, ?_⟩
      have hX : ((B0 : Rat) / (S.val : Rat) * p10 k) * (S.val : Rat) =
          p10 (k - (s.length : Int)) * (((dval ((q + 48) :: s) : Nat) : Rat) * (S.val : Rat) + 0) := by
        rw [hXS, hb1v]; try simp
      have := acc_zero (p10 (k - (s.length : Int))) (dval ((q + 48) :: s) : Rat) (S.val : Rat)
        (val10 ((q + 48) :: s) k) ((B0 : Rat) / (S.val : Rat) * p10 k) hSq hval hX
      have hp := p10_pos (k + 1 - ilim)
      grind
    · have hz' : b1.isZero = false := by simpa using hz
      simp only [hz, ite_false, Bool.false_eq_true] at h
      by_cases hl : ilim ≤ (i : Int)
      · -- last digit: round
        simp only [hl, ite_true] at h
        have hilim : ilim = (s.length : Int) + 1 := by omega
        have hkU : k + 1 - ilim = k - (s.length : Int) := by omega
        rw [hkU]
        obtain ⟨hN2, hv2⟩ := normal_lshift1 b1 (hb1N hbN) hz'
        have hcmp := cmpSpec_proven (lshift b1 1) S hN2 hSN
        generalize hj : cmp (lshift b1 1) S = j at h hcmp
        have hjpos : 0 < j ↔ S.val < b1.val * 2 := by rw [hcmp.2.2, hv2]
        have hjz : j = 0 ↔ S.val = b1.val * 2 := by
          rw [hcmp.2.1, hv2]; exact ⟨fun h => h.symm, fun h => h.symm⟩
        by_cases hc : (decide (0 < j) || (j == 0 && (q + 48) % 2 == 1)) = true
        · simp only [hc, ite_true] at h
          cases h
          have hh : S.val ≤ 2 * b1.val := by
            simp only [Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true, beq_iff_eq] at hc
            rcases hc with hc | ⟨hc, _⟩
            · have := hjpos.1 hc; omega
            · have := hjz.1 hc; omega
          have hhq : (S.val : Rat) ≤ 2 * (b1.val : Rat) := by exact_mod_cast hh
          obtain ⟨c1, c2, c3⟩ := bump_val ((q + 48) :: s) k hdig (by simp)
          refine ⟨c1, ?_⟩
          rw [c3, hval]
          have hl2 : k + 1 - (((q + 48) :: s).length : Int) = k - (s.length : Int) := by
            rw [hlen]; omega
          rw [hl2]
          have := acc_up (p10 (k - (s.length : Int))) (dval ((q + 48) :: s) : Nat) (b1.val : Rat)
            (S.val : Rat) ((dval ((q + 48) :: s) : Rat) * p10 (k - (s.length : Int)) +
              p10 (k - (s.length : Int)))
            ((B0 : Rat) / (S.val : Rat) * p10 k) (Rat.le_of_lt hU) hSq hb1q0 hb1qS hhq
            (by grind) hXS
          exact this
        · simp only [hc, Bool.false_eq_true, ite_false] at h
          cases h
          have hj0 : ¬ 0 < j := fun hh => hc (by simp [hh])
          have hh : 2 * b1.val ≤ S.val := by
            have : ¬ S.val < b1.val * 2 := fun hh => hj0 (hjpos.2 hh)
            omega
          have hhq : 2 * (b1.val : Rat) ≤ (S.val : Rat) := by exact_mod_cast hh
          refine ⟨?_, ?_⟩
          · intro d hd
            exact hdig d (strip_mem _ _ hd)
          · rw [strip_val, hval]
            exact acc_down (p10 (k - (s.length : Int))) _ (b1.val : Rat) (S.val : Rat) _ _
              (Rat.le_of_lt hU) hSq hb1q0 hb1qS hhq rfl hXS
      · -- recurse
        simp only [hl, ite_false, Bool.false_eq_true] at h
        obtain ⟨hNm, hvm, hwm⟩ := normal_multadd10 S b1 hSN ht2 (hb1N hbN) hz' hb1S
        refine ih (i + 1) (multadd b1 10 0) ((q + 48) :: s) k r (by rw [hlen]; omega) hdig hNm hwm
          (by omega) ?_ (by omega) (by omega) h
        calc B0 * 10 ^ ((q + 48) :: s).length = B0 * (10 ^ s.length * 10) := by
              rw [hlen, Nat.pow_succ]
          _ = (B0 * 10 ^ s.length) * 10 := by rw [Nat.mul_assoc]
          _ = 10 * dval ((q + 48) :: s) * S.val + (multadd b1 10 0).val := by
              rw [hinv', hvm]; grind

end PyLean.Pickle.Marshal
