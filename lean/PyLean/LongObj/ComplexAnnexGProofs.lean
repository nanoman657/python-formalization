import PyLean.LongObj.ComplexFindings

/-!
Proofs of `CProdAnnexG` (`complex-prod-annex-g`) and `RcQuotMatchesCQuotFinite`
(`complex-rc-quot-finite`) over exact binary64 `Dbl`.
-/
namespace PyLean.LongObj.Cplx
open CDouble
private theorem p52 : (2 : Nat) ^ 52 = 4503599627370496 := by decide
private theorem p53 : (2 : Nat) ^ 53 = 9007199254740992 := by decide
private theorem p54 : (2 : Nat) ^ 54 = 18014398509481984 := by decide
private theorem p63 : (2 : Nat) ^ 63 = 9223372036854775808 := by decide
private theorem p64 : (2 : Nat) ^ 64 = 18446744073709551616 := by decide
private theorem dbl_expo_lt (x : Dbl) : x.expo < 2048 := by
  unfold Dbl.expo Dbl.expMask; exact Nat.lt_of_le_of_lt Nat.and_le_right (by decide)
private theorem dbl_frac_lt (x : Dbl) : x.frac < 2 ^ 52 := by
  unfold Dbl.frac Dbl.fracMask; exact Nat.lt_of_le_of_lt Nat.and_le_right (by decide)
private theorem dbl_bits_decomp (x : Dbl) (hv : x.Valid) :
    x.bits = (if x.sign then Dbl.signBit else 0) + (x.expo <<< 52) + x.frac := by
  have hv' : x.bits < 2 ^ 64 := hv
  have he : x.expo = (x.bits / 2 ^ 52) % 2048 := by
    unfold Dbl.expo Dbl.expMask
    rw [Nat.shiftRight_eq_div_pow, show (0x7ff : Nat) = 2 ^ 11 - 1 by decide, Nat.and_two_pow_sub_one_eq_mod]
  have hf : x.frac = x.bits % 2 ^ 52 := by
    unfold Dbl.frac Dbl.fracMask; exact Nat.and_two_pow_sub_one_eq_mod ..
  rw [he, hf, Nat.shiftLeft_eq]; unfold Dbl.sign; rw [show Dbl.signBit = 2 ^ 63 from rfl]
  have h52 := p52; have h63 := p63; have h64 := p64
  by_cases hs : x.bits ≥ 2 ^ 63 <;> simp [hs] <;> omega
private theorem dbl_ofSign_props (neg : Bool) (m : Nat) (hm : m < 2 ^ 63) :
    (Dbl.ofSign neg m).Valid ∧ (Dbl.ofSign neg m).sign = neg ∧
    (Dbl.ofSign neg m).expo = (m / 2 ^ 52) % 2048 ∧ (Dbl.ofSign neg m).frac = m % 2 ^ 52 := by
  have h52 := p52; have h63 := p63; have h64 := p64
  unfold Dbl.ofSign Dbl.Valid Dbl.sign Dbl.expo Dbl.frac Dbl.signBit Dbl.expMask Dbl.fracMask
  rw [Nat.shiftRight_eq_div_pow, show (0x7ff : Nat) = 2 ^ 11 - 1 by decide,
    Nat.and_two_pow_sub_one_eq_mod, Nat.and_two_pow_sub_one_eq_mod]
  cases neg <;> simp only [Bool.false_eq_true, ite_false, ite_true]
  · exact ⟨by omega, decide_eq_false (by omega), trivial, trivial⟩
  · refine ⟨by omega, decide_eq_true (by omega), ?_, ?_⟩
    · rw [show (2 : Nat) ^ 63 = 2048 * 2 ^ 52 by decide, Nat.add_mul_div_right _ _ (by decide), show (2 : Nat) ^ 11 = 2048 by decide, Nat.add_mod_right]
    · rw [show (2 : Nat) ^ 63 = 2048 * 2 ^ 52 by decide, Nat.add_mul_mod_self_right]
private theorem dbl_ofSign_mag (neg : Bool) (m : Nat) (hm : m < 2047 * 2 ^ 52) :
    (Dbl.ofSign neg m).Valid ∧ (Dbl.ofSign neg m).isNaN = false ∧
    (Dbl.ofSign neg m).isInf = false ∧ (Dbl.ofSign neg m).sign = neg ∧
    ((Dbl.ofSign neg m).mag = 0 ↔ m = 0) := by
  have h52 := p52; obtain ⟨hv, hs, he, hf⟩ := dbl_ofSign_props neg m (by omega)
  have hexp : (Dbl.ofSign neg m).expo = m / 2 ^ 52 := by rw [he]; omega
  refine ⟨hv, by unfold Dbl.isNaN Dbl.expMask; simp [hexp, show m / 2 ^ 52 ≠ 0x7ff by omega],
    by unfold Dbl.isInf Dbl.expMask; simp [hexp, show m / 2 ^ 52 ≠ 0x7ff by omega], hs, ?_⟩
  unfold Dbl.mag; rw [hexp, hf]
  by_cases h0 : m / 2 ^ 52 = 0
  · simp [h0]; omega
  · simp only [h0, beq_iff_eq, ite_false, Nat.shiftLeft_eq]
    exact ⟨fun h => absurd h (Nat.ne_of_gt (Nat.mul_pos (by omega) (Nat.two_pow_pos _))),
           fun h => by subst h; simp at h0⟩
private theorem dbl_neg_props (x : Dbl) (hv : x.Valid) :
    (Dbl.neg x).Valid ∧ (Dbl.neg x).sign = !x.sign ∧ (Dbl.neg x).expo = x.expo ∧
    (Dbl.neg x).frac = x.frac ∧ (Dbl.neg x).isNaN = x.isNaN ∧ (Dbl.neg x).isInf = x.isInf ∧
    (Dbl.neg x).mag = x.mag ∧ (Dbl.neg x).sval = -x.sval := by
  have hv' : x.bits < 2 ^ 64 := hv
  have h52 := p52; have h63 := p63; have h64 := p64
  have h1 : (Dbl.neg x).Valid := by
    unfold Dbl.neg Dbl.Valid Dbl.sign Dbl.signBit; by_cases hs : x.bits ≥ 2 ^ 63 <;> simp [hs] <;> omega
  have h2 : (Dbl.neg x).sign = !x.sign := by
    unfold Dbl.neg Dbl.sign Dbl.signBit; by_cases hs : x.bits ≥ 2 ^ 63 <;> simp [hs] <;> omega
  have h3 : (Dbl.neg x).expo = x.expo := by
    unfold Dbl.neg Dbl.expo Dbl.expMask Dbl.sign Dbl.signBit
    rw [Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow, show (0x7ff : Nat) = 2 ^ 11 - 1 by decide,
      Nat.and_two_pow_sub_one_eq_mod, Nat.and_two_pow_sub_one_eq_mod]
    by_cases hs : x.bits ≥ 2 ^ 63 <;> simp [hs] <;> omega
  have h4 : (Dbl.neg x).frac = x.frac := by
    unfold Dbl.neg Dbl.frac Dbl.fracMask Dbl.sign Dbl.signBit
    rw [Nat.and_two_pow_sub_one_eq_mod, Nat.and_two_pow_sub_one_eq_mod]
    by_cases hs : x.bits ≥ 2 ^ 63 <;> simp [hs] <;> omega
  exact ⟨h1, h2, h3, h4, by unfold Dbl.isNaN; rw [h3, h4], by unfold Dbl.isInf; rw [h3, h4],
    by unfold Dbl.mag; rw [h3, h4], by unfold Dbl.sval; rw [h2, show (Dbl.neg x).mag = x.mag by unfold Dbl.mag; rw [h3, h4]]; cases x.sign <;> simp⟩
private theorem dbl_neg_ofSign (neg : Bool) (m : Nat) (hm : m < 2 ^ 63) :
    Dbl.neg (Dbl.ofSign neg m) = Dbl.ofSign (!neg) m := by
  have h63 := p63; unfold Dbl.neg Dbl.ofSign Dbl.sign Dbl.signBit
  cases neg <;> simp only [Bool.false_eq_true, Bool.not_false, Bool.not_true, ite_false, ite_true]
  · apply congrArg Dbl.mk; simp only [decide_eq_false (show ¬ m ≥ 2 ^ 63 by omega), Bool.false_eq_true, ite_false]
  · apply congrArg Dbl.mk; simp only [decide_eq_true (show m + 2 ^ 63 ≥ 2 ^ 63 by omega), ite_true]; omega
private theorem dbl_neg_infOf (neg : Bool) : Dbl.neg (Dbl.infOf neg) = Dbl.infOf (!neg) := by
  cases neg <;> decide
private theorem dbl_isfinite_iff (x : Dbl) :
    isfinite x = true ↔ x.isNaN = false ∧ x.isInf = false := by
  change (!x.isNaN && !x.isInf) = true ↔ _; cases x.isNaN <;> cases x.isInf <;> simp
private theorem dbl_neg_isfinite (x : Dbl) (hv : x.Valid) (hf : isfinite x = true) :
    isfinite (Dbl.neg x) = true := by
  have h := dbl_neg_props x hv; have ⟨hn, hi⟩ := (dbl_isfinite_iff x).1 hf
  exact (dbl_isfinite_iff _).2 ⟨h.2.2.2.2.1.trans hn, h.2.2.2.2.2.1.trans hi⟩
private theorem sub_fin_eq (x y : Dbl) (hx : isfinite x = true) (hy : isfinite y = true) :
    x -. y = x +. Dbl.neg y := by
  change Dbl.sub x y = _; unfold Dbl.sub
  simp [((dbl_isfinite_iff x).1 hx).1, ((dbl_isfinite_iff y).1 hy).1]; rfl
private theorem dbl_not_nan_of_inf (x : Dbl) (hi : x.isInf = true) : x.isNaN = false := by
  unfold Dbl.isInf at hi; unfold Dbl.isNaN
  have ⟨he, hf⟩ : x.expo = Dbl.expMask ∧ x.frac = 0 := by simpa using hi
  simp [he, hf]
private theorem dbl_expo_lt_of_finite (x : Dbl) (hf : isfinite x = true) : x.expo < 2047 := by
  have ⟨hn, hi⟩ := (dbl_isfinite_iff x).1 hf; have hlt := dbl_expo_lt x
  match Nat.lt_or_ge x.expo 2047 with
  | .inl h => exact h
  | .inr h =>
    have he : x.expo = Dbl.expMask := by unfold Dbl.expMask; omega
    by_cases hfr : x.frac = 0 <;> simp [Dbl.isInf, Dbl.isNaN, he, hfr] at hi hn
private theorem dbl_sval_zero_iff (x : Dbl) : x.sval = 0 ↔ x.mag = 0 := by
  unfold Dbl.sval; cases x.sign <;> simp
theorem dbl_zeroOf_props (b : Bool) : (Dbl.zeroOf b).Valid ∧ (Dbl.zeroOf b).isNaN = false ∧
    (Dbl.zeroOf b).isInf = false ∧ (Dbl.zeroOf b).sign = b ∧ (Dbl.zeroOf b).mag = 0 ∧
    (Dbl.zeroOf b).sval = 0 := by
  cases b <;> exact ⟨by unfold Dbl.Valid; decide, by decide, by decide, by decide, by decide, by decide⟩
private theorem dbl_infOf_props (b : Bool) : (Dbl.infOf b).Valid ∧ (Dbl.infOf b).isNaN = false ∧
    (Dbl.infOf b).isInf = true ∧ (Dbl.infOf b).sign = b := by
  cases b <;> exact ⟨by unfold Dbl.Valid; decide, by decide, by decide, by decide⟩
private theorem dbl_one_props : (one : Dbl).Valid ∧ (one : Dbl).isNaN = false ∧
    (one : Dbl).isInf = false ∧ (one : Dbl).sign = false ∧ (one : Dbl).mag = 2 ^ 1074 ∧
    (one : Dbl).sval = 2 ^ 1074 := by
  rw [show (one : Dbl) = ⟨1023 <<< 52⟩ by decide]
  have hmag : (⟨1023 <<< 52⟩ : Dbl).mag = 2 ^ 1074 := by
    unfold Dbl.mag Dbl.expo Dbl.frac Dbl.expMask Dbl.fracMask
    rw [show ((1023 <<< 52) >>> 52) &&& 0x7ff = 1023 by decide,
      show (1023 <<< 52) &&& (2 ^ 52 - 1) = 0 by decide,
      show (1023 == 0) = false by decide]
    simp only [Bool.false_eq_true, ite_false, Nat.shiftLeft_eq, Nat.zero_add]
    rw [← Nat.pow_add]
  have hsg : (⟨1023 <<< 52⟩ : Dbl).sign = false := by decide
  exact ⟨by unfold Dbl.Valid; decide, by decide, by decide, hsg, hmag,
    by unfold Dbl.sval; rw [hsg]; simp only [Bool.false_eq_true, ite_false, hmag]; exact Int.natCast_pow 2 1074⟩
private theorem dbl_copysign_one_or_zero (c : Bool) (y : Dbl) :
    copysign (if c then one else zero) y =
      if c then (if y.sign then Dbl.neg one else one) else Dbl.zeroOf y.sign := by
  cases c with
  | true =>
    simp only [ite_true]; change Dbl.copysign one y = _; unfold Dbl.copysign
    rw [dbl_one_props.2.2.2.1]; cases y.sign <;> simp
  | false =>
    simp only [Bool.false_eq_true, ite_false]
    change Dbl.copysign (Dbl.zeroOf false) y = _; unfold Dbl.copysign
    rw [(dbl_zeroOf_props false).2.2.2.1]; cases y.sign with
    | false => rfl
    | true => simp [Dbl.zeroOf, Dbl.ofSign, Dbl.neg, Dbl.sign, Dbl.signBit]
private theorem dbl_absLt_props (x : Dbl) (hv : x.Valid) :
    (absLt x).Valid ∧ (absLt x).isNaN = x.isNaN ∧ (absLt x).isInf = x.isInf ∧
    (absLt x).mag = x.mag := by
  unfold absLt; have hnx := dbl_neg_props x hv
  by_cases hlt : (x <. zero) = true
  · simp only [hlt, ite_true]; exact ⟨hnx.1, hnx.2.2.2.2.1, hnx.2.2.2.2.2.1, hnx.2.2.2.2.2.2.1⟩
  · simp only [Bool.eq_false_iff.2 hlt, Bool.false_eq_true, ite_false]; exact ⟨hv, trivial, trivial, trivial⟩
private theorem dbl_absLt_inf_sign (x : Dbl) (hv : x.Valid) (hxi : x.isInf = true) :
    (absLt x).sign = false := by
  have hxn := dbl_not_nan_of_inf x hxi; have hnx := dbl_neg_props x hv; have hz := dbl_zeroOf_props false
  unfold absLt
  have hblt : (x <. zero) = x.sign := by
    change Dbl.blt x (Dbl.zeroOf false) = x.sign; unfold Dbl.blt
    simp only [hxn, hxi, hz.2.1, hz.2.2.1, Bool.false_or, Bool.false_eq_true, ite_false, ite_true]
    cases x.sign <;> simp [hz.2.2.2.1]
  rw [hblt]; cases hs : x.sign
  · exact hs
  · change (Dbl.neg x).sign = false; rw [hnx.2.1, hs]; rfl
private theorem dbl_absLt_sval (x : Dbl) (hv : x.Valid) (hf : isfinite x = true) :
    (absLt x).sval = (x.mag : Int) := by
  have ⟨hn, hi⟩ := (dbl_isfinite_iff x).1 hf; have hnx := dbl_neg_props x hv
  have hz := dbl_zeroOf_props false
  unfold absLt
  by_cases hlt : (x <. zero) = true
  · simp only [hlt, ite_true]
    change Dbl.blt x (Dbl.zeroOf false) = true at hlt; unfold Dbl.blt at hlt
    simp only [hn, hi, hz.2.1, hz.2.2.1, hz.2.2.2.2.2, Bool.false_or, Bool.false_eq_true, ite_false, decide_eq_true_eq] at hlt
    change (Dbl.neg x).sval = (x.mag : Int); rw [hnx.2.2.2.2.2.2.2]
    unfold Dbl.sval at hlt ⊢; cases hs : x.sign <;> simp [hs] at hlt ⊢ <;> omega
  · simp only [Bool.eq_false_iff.2 hlt, Bool.false_eq_true, ite_false]
    have hlt' : Dbl.blt x (Dbl.zeroOf false) = false := Bool.eq_false_iff.2 hlt; unfold Dbl.blt at hlt'
    simp only [hn, hi, hz.2.1, hz.2.2.1, hz.2.2.2.2.2, Bool.false_or, Bool.false_eq_true, ite_false, decide_eq_false_iff_not] at hlt'
    unfold Dbl.sval at hlt' ⊢; cases hs : x.sign <;> simp [hs] at hlt' ⊢ <;> omega
private theorem dbl_beq_zero_iff (x : Dbl) (hf : isfinite x = true) :
    (x ==. zero) = true ↔ x.mag = 0 := by
  have ⟨hn, hi⟩ := (dbl_isfinite_iff x).1 hf; have hz := dbl_zeroOf_props false
  change Dbl.beq' x (Dbl.zeroOf false) = true ↔ _; unfold Dbl.beq'
  simp [hn, hi, hz.2.1, hz.2.2.1, hz.2.2.2.2.2, dbl_sval_zero_iff]
theorem log2_bounds {n : Nat} (hn : n ≠ 0) :
    2 ^ Nat.log2 n ≤ n ∧ n < 2 ^ (Nat.log2 n + 1) :=
  ⟨Nat.log2_self_le hn, (Nat.log2_lt hn).1 (Nat.lt_succ_self _)⟩
theorem log2_eq_of {n k : Nat} (h1 : 2 ^ k ≤ n) (h2 : n < 2 ^ (k + 1)) :
    Nat.log2 n = k := by
  have hn : n ≠ 0 := by have := Nat.two_pow_pos k; omega
  have ha := (Nat.le_log2 hn).2 h1; have hb := (Nat.log2_lt hn).2 h2; omega
theorem log2_two_pow (k : Nat) : Nat.log2 (2 ^ k) = k :=
  log2_eq_of (Nat.le_refl _) (Nat.pow_lt_pow_right (by decide) (Nat.lt_succ_self k))
theorem log2_mul_two_pow {n k : Nat} (hn : n ≠ 0) :
    Nat.log2 (n * 2 ^ k) = Nat.log2 n + k := by
  obtain ⟨h1, h2⟩ := log2_bounds hn
  exact log2_eq_of (by rw [Nat.pow_add]; exact Nat.mul_le_mul_right _ h1)
    (by rw [show Nat.log2 n + k + 1 = (Nat.log2 n + 1) + k by omega, Nat.pow_add]
        exact Nat.mul_lt_mul_of_pos_right h2 (Nat.two_pow_pos k))
private theorem e0_exp_lo (ln ld : Nat) (e₀ : Int)
    (he₀ : e₀ = max ((ln : Int) - (ld : Int) - 53) (-1074)) (hgt : e₀ > -1074) :
    (e₀ ≥ 0 → ld + 1 + e₀.toNat + 52 ≤ ln) ∧ (¬ e₀ ≥ 0 → ld + 1 + 52 ≤ ln + (-e₀).toNat) := by
  rw [he₀] at hgt ⊢; simp only [Int.max_def] at hgt ⊢
  by_cases h : (ln : Int) - ld - 53 ≤ -1074 <;> simp only [h, ite_true, ite_false] at hgt ⊢ <;>
    exact ⟨fun _ => by omega, fun _ => by omega⟩
theorem roundQ_step (neg : Bool) (num den : Nat) (hnum : num ≠ 0)
    (e₀ e₁ : Int) (q₀ : Nat)
    (he₀ : max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074) = e₀)
    (hq₀ : (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
           (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2 = q₀)
    (he₁ : (if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀) = e₁) :
    Dbl.roundQ neg num den =
      let p := if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)
      let q := p.1 / p.2
      let r := p.1 % p.2
      let up := 2 * r > p.2 || (2 * r == p.2 && q % 2 == 1)
      let q' := if up then q + 1 else q
      let (q', e') : Nat × Int := if q' == 2 ^ 53 then (2 ^ 52, e₁ + 1) else (q', e₁)
      if e' > 971 then Dbl.infOf neg
      else if q' < 2 ^ 52 then Dbl.ofSign neg q'
      else Dbl.ofSign neg ((((e' + 1075).toNat) <<< 52) + (q' - 2 ^ 52)) := by
  unfold Dbl.roundQ; simp only [beq_iff_eq, hnum, ite_false]
  generalize hx : max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074) = x at he₀ ⊢
  subst he₀
  generalize hq : (if x ≥ 0 then (num, den <<< x.toNat) else (num <<< (-x).toNat, den)).1 /
      (if x ≥ 0 then (num, den <<< x.toNat) else (num <<< (-x).toNat, den)).2 = q at hq₀ ⊢
  subst hq₀
  generalize he : (if q ≥ 2 ^ 53 then x + 1 else x) = e at he₁ ⊢
  subst he₁; rfl
theorem roundQ_mul_two_pow (neg : Bool) (num den k : Nat) (hden : 0 < den) :
    Dbl.roundQ neg (num * 2 ^ k) (den * 2 ^ k) = Dbl.roundQ neg num den := by
  by_cases h0 : num = 0
  · subst h0; simp [Dbl.roundQ]
  · have hpk : 0 < 2 ^ k := Nat.two_pow_pos k
    have hsc : ∀ e : Int,
        (if e ≥ 0 then (num * 2 ^ k, (den * 2 ^ k) <<< e.toNat)
         else ((num * 2 ^ k) <<< (-e).toNat, den * 2 ^ k)).1 =
        (if e ≥ 0 then (num, den <<< e.toNat) else (num <<< (-e).toNat, den)).1 * 2 ^ k ∧
        (if e ≥ 0 then (num * 2 ^ k, (den * 2 ^ k) <<< e.toNat)
         else ((num * 2 ^ k) <<< (-e).toNat, den * 2 ^ k)).2 =
        (if e ≥ 0 then (num, den <<< e.toNat) else (num <<< (-e).toNat, den)).2 * 2 ^ k := fun e => by
      by_cases hs : e ≥ 0 <;> simp only [hs, ite_true, ite_false, Nat.shiftLeft_eq]
      · exact ⟨trivial, by rw [Nat.mul_assoc, Nat.mul_comm (2 ^ k), ← Nat.mul_assoc]⟩
      · exact ⟨by rw [Nat.mul_assoc, Nat.mul_comm (2 ^ k), ← Nat.mul_assoc], trivial⟩
    let e₀ : Int := max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074)
    have hlog : (Nat.log2 (num * 2 ^ k) : Int) - (Nat.log2 (den * 2 ^ k) : Int) =
        (Nat.log2 num : Int) - (Nat.log2 den : Int) := by
      rw [log2_mul_two_pow h0, log2_mul_two_pow (Nat.ne_of_gt hden)]; omega
    have hq0 : (if e₀ ≥ 0 then (num * 2 ^ k, (den * 2 ^ k) <<< e₀.toNat) else ((num * 2 ^ k) <<< (-e₀).toNat, den * 2 ^ k)).1 /
        (if e₀ ≥ 0 then (num * 2 ^ k, (den * 2 ^ k) <<< e₀.toNat) else ((num * 2 ^ k) <<< (-e₀).toNat, den * 2 ^ k)).2 =
        (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
        (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2 := by
      rw [(hsc e₀).1, (hsc e₀).2, Nat.mul_div_mul_right _ _ hpk]
    let q₀ := (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
              (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2
    let e₁ : Int := if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀
    have hn0' : num * 2 ^ k ≠ 0 := fun h => (Nat.mul_eq_zero.1 h).elim h0 (Nat.ne_of_gt hpk)
    rw [roundQ_step neg _ _ hn0' e₀ e₁ q₀ (by rw [hlog]) hq0 rfl,
        roundQ_step neg num den h0 e₀ e₁ q₀ rfl rfl rfl]; dsimp only
    let p := if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)
    have h1 : (2 * ((p.1 % p.2) * 2 ^ k) > p.2 * 2 ^ k) ↔ (2 * (p.1 % p.2) > p.2) := by
      rw [← Nat.mul_assoc]; exact Nat.mul_lt_mul_right hpk
    have h2 : (2 * ((p.1 % p.2) * 2 ^ k) == p.2 * 2 ^ k) = (2 * (p.1 % p.2) == p.2) := by
      rw [← Nat.mul_assoc]; exact Bool.eq_iff_iff.2 (by simp [Nat.mul_right_cancel_iff hpk])
    have hp1 := (hsc e₁).1; have hp2 := (hsc e₁).2
    change (if e₁ ≥ 0 then (num * 2 ^ k, (den * 2 ^ k) <<< e₁.toNat) else ((num * 2 ^ k) <<< (-e₁).toNat, den * 2 ^ k)).1 = p.1 * 2 ^ k at hp1
    change (if e₁ ≥ 0 then (num * 2 ^ k, (den * 2 ^ k) <<< e₁.toNat) else ((num * 2 ^ k) <<< (-e₁).toNat, den * 2 ^ k)).2 = p.2 * 2 ^ k at hp2
    rw [hp1, hp2, Nat.mul_div_mul_right _ _ hpk, Nat.mul_mod_mul_right]
    simp only [h1, h2, gt_iff_lt]; rfl
private theorem roundQ_q0_bound (num den : Nat) (hnum : num ≠ 0) (hden : 0 < den) :
    let e₀ : Int := max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074)
    let p := if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)
    p.1 / p.2 < 2 ^ 54 ∧ (e₀ > -1074 → 2 ^ 52 ≤ p.1 / p.2) := by
  obtain ⟨hn1, hn2⟩ := log2_bounds hnum; obtain ⟨hd1, hd2⟩ := log2_bounds (Nat.ne_of_gt hden)
  let e₀ : Int := max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074)
  dsimp only
  refine ⟨?_, fun hgt => ?_⟩
  · by_cases hs : e₀ ≥ 0
    · change (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
        (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2 < 2 ^ 54
      simp only [hs, ite_true, Nat.shiftLeft_eq]
      have hbd : Nat.log2 num + 1 ≤ Nat.log2 den + e₀.toNat + 54 := by dsimp only [e₀] at hs ⊢; omega
      refine Nat.div_lt_of_lt_mul (calc num < 2 ^ (Nat.log2 num + 1) := hn2
        _ ≤ 2 ^ (Nat.log2 den + e₀.toNat + 54) := Nat.pow_le_pow_right (by decide) hbd
        _ = (2 ^ Nat.log2 den * 2 ^ e₀.toNat) * 2 ^ 54 := by rw [Nat.pow_add, Nat.pow_add]
        _ ≤ (den * 2 ^ e₀.toNat) * 2 ^ 54 := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hd1))
    · change (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
        (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2 < 2 ^ 54
      simp only [hs, ite_false, Nat.shiftLeft_eq]
      have hbd : Nat.log2 num + 1 + (-e₀).toNat ≤ Nat.log2 den + 54 := by dsimp only [e₀] at hs ⊢; omega
      refine Nat.div_lt_of_lt_mul (calc num * 2 ^ (-e₀).toNat
          < 2 ^ (Nat.log2 num + 1) * 2 ^ (-e₀).toNat := Nat.mul_lt_mul_of_pos_right hn2 (Nat.two_pow_pos (-e₀).toNat)
        _ = 2 ^ (Nat.log2 num + 1 + (-e₀).toNat) := (Nat.pow_add ..).symm
        _ ≤ 2 ^ (Nat.log2 den + 54) := Nat.pow_le_pow_right (by decide) hbd
        _ = 2 ^ Nat.log2 den * 2 ^ 54 := Nat.pow_add ..
        _ ≤ den * 2 ^ 54 := Nat.mul_le_mul_right _ hd1)
  · have hlo := e0_exp_lo (Nat.log2 num) (Nat.log2 den) e₀ rfl hgt
    by_cases hs : e₀ ≥ 0
    · change 2 ^ 52 ≤ (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
        (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2
      simp only [hs, ite_true, Nat.shiftLeft_eq]
      refine (Nat.le_div_iff_mul_le (Nat.mul_pos hden (Nat.two_pow_pos _))).2 (Nat.le_of_lt (calc
        2 ^ 52 * (den * 2 ^ e₀.toNat) < 2 ^ 52 * (2 ^ (Nat.log2 den + 1) * 2 ^ e₀.toNat) :=
          Nat.mul_lt_mul_of_pos_left (Nat.mul_lt_mul_of_pos_right hd2 (Nat.two_pow_pos _)) (Nat.two_pow_pos _)
        _ = 2 ^ (Nat.log2 den + 1 + e₀.toNat + 52) := by rw [← Nat.pow_add, ← Nat.pow_add]; exact congrArg (2 ^ ·) (by omega)
        _ ≤ 2 ^ Nat.log2 num := Nat.pow_le_pow_right (by decide) (hlo.1 hs)
        _ ≤ num := hn1))
    · change 2 ^ 52 ≤ (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
        (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2
      simp only [hs, ite_false, Nat.shiftLeft_eq]
      refine (Nat.le_div_iff_mul_le hden).2 (Nat.le_of_lt (calc
        2 ^ 52 * den < 2 ^ 52 * 2 ^ (Nat.log2 den + 1) := Nat.mul_lt_mul_of_pos_left hd2 (Nat.two_pow_pos _)
        _ = 2 ^ (Nat.log2 den + 1 + 52) := by rw [← Nat.pow_add]; exact congrArg (2 ^ ·) (by omega)
        _ ≤ 2 ^ (Nat.log2 num + (-e₀).toNat) := Nat.pow_le_pow_right (by decide) (hlo.2 hs)
        _ = 2 ^ Nat.log2 num * 2 ^ (-e₀).toNat := Nat.pow_add ..
        _ ≤ num * 2 ^ (-e₀).toNat := Nat.mul_le_mul_right _ hn1))
private theorem scaled_succ_div (num den : Nat) (e : Int) :
    (if e + 1 ≥ 0 then (num, den <<< (e + 1).toNat) else (num <<< (-(e + 1)).toNat, den)).1 /
    (if e + 1 ≥ 0 then (num, den <<< (e + 1).toNat) else (num <<< (-(e + 1)).toNat, den)).2 =
    ((if e ≥ 0 then (num, den <<< e.toNat) else (num <<< (-e).toNat, den)).1 /
     (if e ≥ 0 then (num, den <<< e.toNat) else (num <<< (-e).toNat, den)).2) / 2 := by
  by_cases h1 : e ≥ 0
  · simp only [h1, show e + 1 ≥ 0 by omega, ite_true, Nat.shiftLeft_eq]
    rw [show (e + 1).toNat = e.toNat + 1 by omega, Nat.pow_succ, ← Nat.mul_assoc, Nat.div_div_eq_div_mul]
  · by_cases h2 : e + 1 ≥ 0
    · rw [show e = -1 by omega]; simp only [show (-1 : Int) + 1 ≥ 0 by omega,
        show ¬ ((-1 : Int) ≥ 0) by omega, ite_true, ite_false, Nat.shiftLeft_eq]
      show num / (den * 1) = (num * 2) / den / 2
      rw [Nat.mul_one, Nat.div_div_eq_div_mul, Nat.mul_comm den 2, ← Nat.mul_div_mul_left num den (by decide : 0 < 2), Nat.mul_comm 2 num]
    · simp only [h1, h2, ite_false, Nat.shiftLeft_eq]
      rw [show (-e).toNat = (-(e + 1)).toNat + 1 by omega, Nat.pow_succ, ← Nat.mul_assoc,
        Nat.div_div_eq_div_mul, Nat.mul_div_mul_right _ _ (by decide : 0 < 2)]
private theorem roundQ_q1_lt (num den : Nat) (hnum : num ≠ 0) (hden : 0 < den) :
    let e₀ : Int := max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074)
    let q₀ := (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
              (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2
    let e₁ : Int := if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀
    ((-1074 ≤ e₁) ∧
     ((if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)).1 /
      (if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)).2 < 2 ^ 53)) := by
  have h53 := p53; have h54 := p54
  have ⟨hq0, _⟩ := roundQ_q0_bound num den hnum hden
  let e₀ : Int := max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074)
  let q₀ := (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
            (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2
  let e₁ : Int := if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀
  change -1074 ≤ e₁ ∧ (if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)).1 /
    (if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)).2 < 2 ^ 53
  refine ⟨by dsimp only [e₁, e₀]; split <;> simp only [Int.max_def] <;> split <;> omega, ?_⟩
  by_cases hb : q₀ ≥ 2 ^ 53
  · simp only [e₁, hb, ite_true]; rw [scaled_succ_div]; have hq0' : q₀ < 2 ^ 54 := hq0; change q₀ / 2 < 2 ^ 53; omega
  · simp only [e₁, hb, ite_false]; exact Nat.lt_of_not_ge hb
private abbrev rmk (neg : Bool) (qf : Nat) (ef : Int) : Dbl :=
  if ef > 971 then Dbl.infOf neg else if qf < 2 ^ 52 then Dbl.ofSign neg qf
  else Dbl.ofSign neg ((((ef + 1075).toNat) <<< 52) + (qf - 2 ^ 52))
private theorem roundQ_tail {P : Nat → Int → Prop} (q : Nat) (e₁ : Int) (up : Bool)
    (hq : q < 2 ^ 53) (h1 : P (2 ^ 52) (e₁ + 1)) (h2 : ∀ qf, q ≤ qf → qf < 2 ^ 53 → P qf e₁) :
    let q' := if up then q + 1 else q
    let pe : Nat × Int := if q' == 2 ^ 53 then (2 ^ 52, e₁ + 1) else (q', e₁)
    P pe.1 pe.2 := by
  have h53 := p53; dsimp only
  by_cases hc : ((if up then q + 1 else q) == 2 ^ 53) = true
  · simp only [hc, ite_true]; exact h1
  · simp only [hc, ite_false]
    have hne : (if up then q + 1 else q) ≠ 2 ^ 53 := fun he => hc (beq_iff_eq.2 he)
    exact h2 _ (by cases up <;> simp <;> omega) (by cases up <;> simp at hne ⊢ <;> omega)
private theorem roundQ_exact_div (neg : Bool) (num den : Nat) (hnum : num ≠ 0)
    (e₀ e₁ : Int) (q₀ q : Nat)
    (he₀ : max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074) = e₀)
    (hq₀ : (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
           (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2 = q₀)
    (he₁ : (if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀) = e₁)
    (hd : 0 < (if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)).2)
    (hq : (if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)).1 /
          (if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)).2 = q)
    (hr : (if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)).1 %
          (if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)).2 = 0)
    (hqlt : q < 2 ^ 53) (hehi : e₁ ≤ 971) :
    Dbl.roundQ neg num den =
      if q < 2 ^ 52 then Dbl.ofSign neg q
      else Dbl.ofSign neg ((((e₁ + 1075).toNat) <<< 52) + (q - 2 ^ 52)) := by
  rw [roundQ_step neg num den hnum e₀ e₁ q₀ he₀ hq₀ he₁]; dsimp only
  rw [hq, hr, Nat.mul_zero]
  simp only [gt_iff_lt, Nat.not_lt_zero, show (0 == _) = false from beq_false_of_ne (Nat.ne_of_lt hd),
    Bool.false_and, Bool.or_false, show decide False = false by decide, Bool.false_eq_true, ite_false]
  rw [show (q == 2 ^ 53) = false from beq_false_of_ne (Nat.ne_of_lt hqlt)]
  simp only [Bool.false_eq_true, ite_false]; rw [ite_eq_right (by omega)]
private theorem roundQ_props (neg : Bool) (num den : Nat) (hden : 0 < den) :
    (Dbl.roundQ neg num den).Valid ∧ (Dbl.roundQ neg num den).isNaN = false := by
  by_cases h0 : num = 0
  · subst h0; exact ⟨(dbl_zeroOf_props neg).1, (dbl_zeroOf_props neg).2.1⟩
  · have h52 := p52; have h53 := p53
    obtain ⟨he1_lo, hq_lt⟩ := roundQ_q1_lt num den h0 hden
    let e₀ : Int := max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074)
    let q₀ := (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
              (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2
    let e₁ : Int := if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀
    rw [roundQ_step neg num den h0 e₀ e₁ q₀ rfl rfl rfl]; dsimp only
    have hnorm : ∀ (qf : Nat) (ef : Int), -1074 ≤ ef → qf < 2 ^ 53 →
        (rmk neg qf ef).Valid ∧ (rmk neg qf ef).isNaN = false := fun qf ef hef hql => by
      unfold rmk; by_cases hi : ef > 971
      · simp only [hi, ite_true]; exact ⟨(dbl_infOf_props neg).1, (dbl_infOf_props neg).2.1⟩
      · simp only [hi, ite_false]; by_cases hs : qf < 2 ^ 52
        · simp only [hs, ite_true]; exact ⟨(dbl_ofSign_mag neg qf (by omega)).1, (dbl_ofSign_mag neg qf (by omega)).2.1⟩
        · simp only [hs, ite_false]; exact ⟨(dbl_ofSign_mag neg _ (by rw [Nat.shiftLeft_eq]; omega)).1, (dbl_ofSign_mag neg _ (by rw [Nat.shiftLeft_eq]; omega)).2.1⟩
    exact roundQ_tail (P := fun qf ef => (rmk neg qf ef).Valid ∧ (rmk neg qf ef).isNaN = false)
      _ e₁ _ hq_lt (hnorm (2 ^ 52) (e₁ + 1) (by omega) (by omega)) (fun qf _ hql => hnorm qf e₁ he1_lo hql)
private theorem mul_fin_valid_nan (x y : Dbl) (hfx : isfinite x = true) (hfy : isfinite y = true) :
    (x *. y).Valid ∧ (x *. y).isNaN = false := by
  have ⟨hxn, hxi⟩ := (dbl_isfinite_iff x).1 hfx; have ⟨hyn, hyi⟩ := (dbl_isfinite_iff y).1 hfy
  change (Dbl.mul x y).Valid ∧ (Dbl.mul x y).isNaN = false; unfold Dbl.mul
  simp only [hxn, hyn, hxi, hyi, Bool.or_self, Bool.false_eq_true, ite_false]
  exact roundQ_props _ _ _ (Nat.two_pow_pos 2148)
private theorem roundQ_neg (neg : Bool) (num den : Nat) (hden : 0 < den) :
    Dbl.neg (Dbl.roundQ neg num den) = Dbl.roundQ (!neg) num den := by
  by_cases h0 : num = 0
  · subst h0; simp only [Dbl.roundQ, beq_self_eq_true, ite_true, Dbl.zeroOf]; exact dbl_neg_ofSign neg 0 (by decide)
  · have h52 := p52; have h53 := p53; have h63 := p63
    obtain ⟨he1_lo, hq_lt⟩ := roundQ_q1_lt num den h0 hden
    let e₀ : Int := max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074)
    let q₀ := (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
              (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2
    let e₁ : Int := if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀
    rw [roundQ_step neg num den h0 e₀ e₁ q₀ rfl rfl rfl,
        roundQ_step (!neg) num den h0 e₀ e₁ q₀ rfl rfl rfl]; dsimp only
    have hnorm : ∀ (qf : Nat) (ef : Int), -1074 ≤ ef → qf < 2 ^ 53 →
        Dbl.neg (rmk neg qf ef) = rmk (!neg) qf ef := fun qf ef hef hql => by
      unfold rmk; by_cases hi : ef > 971
      · simp only [hi, ite_true, dbl_neg_infOf]
      · simp only [hi, ite_false]; by_cases hs : qf < 2 ^ 52
        · simp only [hs, ite_true]; exact dbl_neg_ofSign neg qf (by omega)
        · simp only [hs, ite_false]; exact dbl_neg_ofSign neg _ (by rw [Nat.shiftLeft_eq]; omega)
    exact roundQ_tail (P := fun qf ef => Dbl.neg (rmk neg qf ef) = rmk (!neg) qf ef)
      _ e₁ _ hq_lt (hnorm (2 ^ 52) (e₁ + 1) (by omega) (by omega)) (fun qf _ hql => hnorm qf e₁ he1_lo hql)
private theorem roundQ_le_one_not_inf (neg : Bool) (num den : Nat) (hden : 0 < den) (hle : num ≤ den) :
    (Dbl.roundQ neg num den).isInf = false := by
  by_cases h0 : num = 0
  · subst h0; exact (dbl_zeroOf_props neg).2.2.1
  · have h52 := p52; have h53 := p53
    have hlg : Nat.log2 num ≤ Nat.log2 den :=
      (Nat.le_log2 (Nat.ne_of_gt hden)).2 (Nat.le_trans (Nat.log2_self_le h0) hle)
    obtain ⟨he1_lo, hq_lt⟩ := roundQ_q1_lt num den h0 hden
    let e₀ : Int := max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074)
    let q₀ := (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
              (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2
    let e₁ : Int := if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀
    rw [roundQ_step neg num den h0 e₀ e₁ q₀ rfl rfl rfl]; dsimp only
    have he1 : e₁ ≤ -52 := by dsimp only [e₁, e₀]; split <;> omega
    have hfin : ∀ (qf : Nat) (ef : Int), -1074 ≤ ef → ef ≤ 971 → qf < 2 ^ 53 →
        (rmk neg qf ef).isInf = false := fun qf ef hlo hhi hql => by
      unfold rmk; simp only [show ¬ ef > 971 by omega, ite_false]; by_cases hs : qf < 2 ^ 52
      · simp only [hs, ite_true]; exact (dbl_ofSign_mag neg qf (by omega)).2.2.1
      · simp only [hs, ite_false]; exact (dbl_ofSign_mag neg _ (by rw [Nat.shiftLeft_eq]; omega)).2.2.1
    exact roundQ_tail (P := fun qf ef => (rmk neg qf ef).isInf = false)
      _ e₁ _ hq_lt (hfin (2 ^ 52) (e₁ + 1) (by omega) (by omega) (by omega)) (fun qf _ hql => hfin qf e₁ he1_lo (by omega) hql)
private theorem roundQ_exact_self (x : Dbl) (hv : x.Valid) (hf : isfinite x = true) (hm : x.mag ≠ 0) :
    Dbl.roundQ x.sign x.mag (2 ^ 1074) = x := by
  have he_lt := dbl_expo_lt_of_finite x hf; have hfr_lt := dbl_frac_lt x
  have hbits := dbl_bits_decomp x hv; have hlogd := log2_two_pow 1074
  have hpos := Nat.two_pow_pos 1074; have h52 := p52; have h53 := p53; have h63 := p63
  have hn1074 : ¬ ((-1074 : Int) ≥ 0) := by decide
  have ht1074 : (-(-1074 : Int)).toNat = 1074 := by decide
  have hmk : Dbl.ofSign x.sign ((x.expo <<< 52) + x.frac) = x := by
    apply congrArg Dbl.mk
    show (if x.sign then (x.expo <<< 52) + x.frac + Dbl.signBit else (x.expo <<< 52) + x.frac) = x.bits
    rw [hbits]; cases x.sign <;> simp only [Bool.false_eq_true, ite_true, ite_false] <;> omega
  by_cases hsub : x.expo = 0
  · have hmag : x.mag = x.frac := by unfold Dbl.mag; simp only [hsub, beq_self_eq_true, ite_true]
    have hlog : Nat.log2 x.mag ≤ 51 := by
      match Nat.lt_or_ge (Nat.log2 x.mag) 52 with
      | .inl h => omega
      | .inr h => have := Nat.log2_self_le hm; have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) h; omega
    rw [roundQ_exact_div x.sign x.mag (2 ^ 1074) hm (-1074) (-1074) x.mag x.mag (by rw [hlogd]; omega)
      (by simp only [hn1074, ite_false, ht1074, Nat.shiftLeft_eq, Nat.mul_div_cancel _ hpos])
      (by simp only [show ¬ x.mag ≥ 2 ^ 53 by omega, ite_false])
      (by simp only [hn1074, ite_false]; exact hpos)
      (by simp only [hn1074, ite_false, ht1074, Nat.shiftLeft_eq, Nat.mul_div_cancel _ hpos])
      (by simp only [hn1074, ite_false, ht1074, Nat.shiftLeft_eq, Nat.mul_mod_left])
      (by omega) (by decide)]
    rw [ite_eq_left (by omega), hmag]; simpa only [hsub, Nat.zero_shiftLeft, Nat.zero_add] using hmk
  · let m := x.frac + 2 ^ 52
    have hmb : 2 ^ 52 ≤ m ∧ m < 2 ^ 53 := by omega
    have hmag : x.mag = m * 2 ^ (x.expo - 1) := by
      unfold Dbl.mag; simp only [beq_false_of_ne hsub, Bool.false_eq_true, ite_false, Nat.shiftLeft_eq, m]
    have hlog : Nat.log2 x.mag = x.expo + 51 := by rw [hmag, log2_mul_two_pow (by omega), log2_eq_of hmb.1 hmb.2]; omega
    by_cases he1 : x.expo = 1
    · have hmeq : x.mag = m := by rw [hmag, he1, Nat.sub_self, Nat.pow_zero, Nat.mul_one]
      rw [roundQ_exact_div x.sign x.mag (2 ^ 1074) hm (-1074) (-1074) m m (by rw [hlogd, hlog]; omega)
        (by simp only [hn1074, ite_false, ht1074, hmeq, Nat.shiftLeft_eq, Nat.mul_div_cancel _ hpos])
        (by simp only [show ¬ m ≥ 2 ^ 53 by omega, ite_false])
        (by simp only [hn1074, ite_false]; exact hpos)
        (by simp only [hn1074, ite_false, ht1074, hmeq, Nat.shiftLeft_eq, Nat.mul_div_cancel _ hpos])
        (by simp only [hn1074, ite_false, ht1074, hmeq, Nat.shiftLeft_eq, Nat.mul_mod_left])
        (by omega) (by decide)]
      rw [ite_eq_right (by omega), show ((-1074 : Int) + 1075).toNat = 1 by decide,
        show m - 2 ^ 52 = x.frac by omega, ← he1]; exact hmk
    · let e₀ : Int := (x.expo : Int) - 1076; let e₁ : Int := (x.expo : Int) - 1075
      have hsc_m : (if e₁ ≥ 0 then (x.mag, 2 ^ 1074 <<< e₁.toNat) else (x.mag <<< (-e₁).toNat, 2 ^ 1074)).1 /
          (if e₁ ≥ 0 then (x.mag, 2 ^ 1074 <<< e₁.toNat) else (x.mag <<< (-e₁).toNat, 2 ^ 1074)).2 = m ∧
          (if e₁ ≥ 0 then (x.mag, 2 ^ 1074 <<< e₁.toNat) else (x.mag <<< (-e₁).toNat, 2 ^ 1074)).1 %
          (if e₁ ≥ 0 then (x.mag, 2 ^ 1074 <<< e₁.toNat) else (x.mag <<< (-e₁).toNat, 2 ^ 1074)).2 = 0 := by
        by_cases hs : e₁ ≥ 0 <;> simp only [hs, ite_true, ite_false, Nat.shiftLeft_eq, hmag]
        · rw [← Nat.pow_add, show 1074 + e₁.toNat = x.expo - 1 by omega, Nat.mul_div_cancel _ (Nat.two_pow_pos _), Nat.mul_mod_left]; exact ⟨rfl, rfl⟩
        · rw [Nat.mul_assoc, ← Nat.pow_add, show x.expo - 1 + (-e₁).toNat = 1074 by omega, Nat.mul_div_cancel _ hpos, Nat.mul_mod_left]; exact ⟨rfl, rfl⟩
      have hq0 : (if e₀ ≥ 0 then (x.mag, 2 ^ 1074 <<< e₀.toNat) else (x.mag <<< (-e₀).toNat, 2 ^ 1074)).1 /
          (if e₀ ≥ 0 then (x.mag, 2 ^ 1074 <<< e₀.toNat) else (x.mag <<< (-e₀).toNat, 2 ^ 1074)).2 = 2 * m := by
        by_cases hs : e₀ ≥ 0 <;> simp only [hs, ite_true, ite_false, Nat.shiftLeft_eq, hmag]
        · rw [← Nat.pow_add, show m * 2 ^ (x.expo - 1) = (2 * m) * 2 ^ (1074 + e₀.toNat) by
            rw [show x.expo - 1 = 1074 + e₀.toNat + 1 by omega, Nat.pow_succ]
            rw [Nat.mul_comm (2 ^ (1074 + e₀.toNat)) 2, ← Nat.mul_assoc, Nat.mul_comm m 2], Nat.mul_div_cancel _ (Nat.two_pow_pos _)]
        · rw [Nat.mul_assoc, ← Nat.pow_add, show x.expo - 1 + (-e₀).toNat = 1074 + 1 by omega,
            Nat.pow_succ, Nat.mul_comm (2 ^ 1074) 2, ← Nat.mul_assoc, Nat.mul_comm m 2, Nat.mul_div_cancel _ hpos]
      have hd_pos : 0 < (if e₁ ≥ 0 then (x.mag, 2 ^ 1074 <<< e₁.toNat) else (x.mag <<< (-e₁).toNat, 2 ^ 1074)).2 := by
        split <;> simp only [Nat.shiftLeft_eq]
        · exact Nat.mul_pos hpos (Nat.two_pow_pos _)
        · exact hpos
      rw [roundQ_exact_div x.sign x.mag (2 ^ 1074) hm e₀ e₁ (2 * m) m (by rw [hlogd, hlog]; omega) hq0
        (by simp only [show 2 * m ≥ 2 ^ 53 by omega, ite_true]; omega) hd_pos hsc_m.1 hsc_m.2 (by omega) (by omega)]
      rw [ite_eq_right (by omega), show (e₁ + 1075).toNat = x.expo by omega, show m - 2 ^ 52 = x.frac by omega]; exact hmk
private theorem roundQ_pos_nonzero (neg : Bool) (k : Nat) (hk : 1 ≤ k) :
    let r := Dbl.roundQ neg k (2 ^ 1074)
    r.isNaN = false ∧ (r.isInf = true ∨ r.mag ≠ 0) := by
  have hd := Nat.two_pow_pos 1074; have h52 := p52; have h53 := p53
  refine ⟨(roundQ_props neg k (2 ^ 1074) hd).2, ?_⟩
  have hlogd := log2_two_pow 1074
  obtain ⟨_, hge⟩ := roundQ_q0_bound k (2 ^ 1074) (by omega) hd
  obtain ⟨he1_lo, hq_lt⟩ := roundQ_q1_lt k (2 ^ 1074) (by omega) hd
  rw [hlogd] at hge he1_lo hq_lt
  let e₀ : Int := max ((Nat.log2 k : Int) - 1074 - 53) (-1074)
  let q₀ := (if e₀ ≥ 0 then (k, 2 ^ 1074 <<< e₀.toNat) else (k <<< (-e₀).toNat, 2 ^ 1074)).1 /
            (if e₀ ≥ 0 then (k, 2 ^ 1074 <<< e₀.toNat) else (k <<< (-e₀).toNat, 2 ^ 1074)).2
  let e₁ : Int := if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀
  rw [roundQ_step neg k (2 ^ 1074) (by omega) e₀ e₁ q₀ (by rw [hlogd]; rfl) rfl rfl]; dsimp only
  have hq1 : 1 ≤ (if e₁ ≥ 0 then (k, 2 ^ 1074 <<< e₁.toNat) else (k <<< (-e₁).toNat, 2 ^ 1074)).1 /
      (if e₁ ≥ 0 then (k, 2 ^ 1074 <<< e₁.toNat) else (k <<< (-e₁).toNat, 2 ^ 1074)).2 := by
    by_cases hb : q₀ ≥ 2 ^ 53
    · simp only [e₁, hb, ite_true]; rw [scaled_succ_div]; change 1 ≤ q₀ / 2; omega
    · simp only [e₁, hb, ite_false]; change 1 ≤ q₀
      by_cases hgt : e₀ > -1074
      · have hq0_ge : 2 ^ 52 ≤ q₀ := hge hgt; omega
      · have he : e₀ = -1074 := by
          simp only [e₀, Int.max_def] at hgt ⊢
          by_cases hm : (Nat.log2 k : Int) - 1074 - 53 ≤ -1074 <;> simp only [hm, ite_true, ite_false] at hgt ⊢ <;> omega
        dsimp only [q₀]; rw [he, ite_eq_right (by decide), show (-(-1074 : Int)).toNat = 1074 by decide,
          Nat.shiftLeft_eq, Nat.mul_div_cancel _ hd]; exact hk
  have hchk : ∀ (qf : Nat) (ef : Int), -1074 ≤ ef → 1 ≤ qf → qf < 2 ^ 53 →
      (rmk neg qf ef).isInf = true ∨ (rmk neg qf ef).mag ≠ 0 := fun qf ef hlo hq1' hq2' => by
    unfold rmk; by_cases hi : ef > 971
    · simp only [hi, ite_true]; exact Or.inl (dbl_infOf_props neg).2.2.1
    · simp only [hi, ite_false]; right; by_cases hs : qf < 2 ^ 52
      · simp only [hs, ite_true]; intro hm; have := (dbl_ofSign_mag neg qf (by omega)).2.2.2.2.1 hm; omega
      · simp only [hs, ite_false]; intro hm
        have := (dbl_ofSign_mag neg _ (by rw [Nat.shiftLeft_eq]; omega)).2.2.2.2.1 hm
        rw [Nat.shiftLeft_eq] at this; have := Nat.mul_pos (show 0 < (ef + 1075).toNat by omega) (Nat.two_pow_pos 52); omega
  exact roundQ_tail (P := fun qf ef => (rmk neg qf ef).isInf = true ∨ (rmk neg qf ef).mag ≠ 0)
    _ e₁ _ hq_lt (hchk (2 ^ 52) (e₁ + 1) (by omega) (by omega) (by omega))
    (fun qf hge' hql => hchk qf e₁ he1_lo (by omega) hql)
private theorem sameValue_refl (x : Dbl) (hn : x.isNaN = false) : sameValue x x = true := by
  unfold sameValue; change (x.isNaN && x.isNaN || Dbl.beq' x x) = true; unfold Dbl.beq'; simp [hn]
private theorem sameValue_nan (x y : Dbl) (hx : x.isNaN = true) (hy : y.isNaN = true) :
    sameValue x y = true := by
  unfold sameValue; change (x.isNaN && y.isNaN || _) = true; simp [hx, hy]
private theorem sameValue_both_zero (x y : Dbl)
    (hx : isfinite x = true ∧ x.mag = 0) (hy : isfinite y = true ∧ y.mag = 0) :
    sameValue x y = true := by
  have ⟨hnx, hix⟩ := (dbl_isfinite_iff x).1 hx.1; have ⟨hny, hiy⟩ := (dbl_isfinite_iff y).1 hy.1
  unfold sameValue; change (_ || Dbl.beq' x y) = true; unfold Dbl.beq'
  simp [hnx, hix, hny, hiy, (dbl_sval_zero_iff x).2 hx.2, (dbl_sval_zero_iff y).2 hy.2]
private theorem mul_comm_dbl (x y : Dbl) (hxn : x.isNaN = false) (hyn : y.isNaN = false) :
    x *. y = y *. x := by
  change Dbl.mul x y = Dbl.mul y x; unfold Dbl.mul; simp only [hxn, hyn, Bool.false_eq_true, ite_false]
  rw [show (x.sign != y.sign) = (y.sign != x.sign) by cases x.sign <;> cases y.sign <;> rfl,
      Bool.or_comm x.isInf y.isInf, Bool.or_comm (!x.isInf && x.mag == 0) (!y.isInf && y.mag == 0),
      Nat.mul_comm x.mag y.mag]
private theorem mul_pmOne_eq (x : Dbl) (b : Bool) (hv : x.Valid) (hf : isfinite x = true) :
    let u := if b then Dbl.neg one else one
    (x *. u).Valid ∧ isfinite (x *. u) = true ∧
    (x *. u).sval = (if b then -x.sval else x.sval) ∧ (x *. u).mag = x.mag := by
  have h1 := dbl_one_props; have hn1 := dbl_neg_props one h1.1; have ⟨hnx, hix⟩ := (dbl_isfinite_iff x).1 hf
  have hres : x *. (if b then Dbl.neg one else one) = Dbl.roundQ (x.sign != b) x.mag (2 ^ 1074) := by
    change Dbl.mul x _ = _; unfold Dbl.mul
    cases b <;> simp only [Bool.false_eq_true, ite_true, ite_false, hnx, hix, h1.2.1, h1.2.2.1, h1.2.2.2.1, h1.2.2.2.2.1,
      hn1.2.1, hn1.2.2.2.2.1, hn1.2.2.2.2.2.1, hn1.2.2.2.2.2.2.1, Bool.or_self, Bool.not_false] <;>
    (rw [show (2 : Nat) ^ 2148 = 2 ^ 1074 * 2 ^ 1074 by rw [← Nat.pow_add]]; exact roundQ_mul_two_pow _ _ _ 1074 (Nat.two_pow_pos 1074))
  dsimp only; rw [hres]
  by_cases hm : x.mag = 0
  · rw [hm]; have hz := dbl_zeroOf_props (x.sign != b)
    exact ⟨hz.1, (dbl_isfinite_iff _).2 ⟨hz.2.1, hz.2.2.1⟩,
      by rw [show Dbl.roundQ _ 0 _ = Dbl.zeroOf _ from rfl, hz.2.2.2.2.2, (dbl_sval_zero_iff x).2 hm]; cases b <;> simp, hz.2.2.2.2.1⟩
  · cases b with
    | false => simp only [Bool.bne_false, Bool.false_eq_true, ite_false]; rw [roundQ_exact_self x hv hf hm]; exact ⟨hv, hf, rfl, rfl⟩
    | true =>
      have hnx' := dbl_neg_props x hv
      have hsg : (Dbl.neg x).sign = (x.sign != true) := by rw [hnx'.2.1]; cases x.sign <;> rfl
      have hf' := (dbl_isfinite_iff _).2 ⟨by rw [hnx'.2.2.2.2.1]; exact hnx, by rw [hnx'.2.2.2.2.2.1]; exact hix⟩
      simp only [ite_true]; rw [← hsg, ← hnx'.2.2.2.2.2.2.1, roundQ_exact_self _ hnx'.1 hf' (by rw [hnx'.2.2.2.2.2.2.1]; exact hm)]
      exact ⟨hnx'.1, hf', hnx'.2.2.2.2.2.2.2, rfl⟩
private theorem pmOne_mul_eq (b : Bool) (x : Dbl) (hv : x.Valid) (hf : isfinite x = true) :
    let u := if b then Dbl.neg one else one
    (u *. x).Valid ∧ isfinite (u *. x) = true ∧
    (u *. x).sval = (if b then -x.sval else x.sval) ∧ (u *. x).mag = x.mag := by
  have hun : (if b then Dbl.neg one else one).isNaN = false := by
    cases b <;> simp [dbl_one_props.2.1, (dbl_neg_props one dbl_one_props.1).2.2.2.2.1]
  dsimp only; rw [mul_comm_dbl _ _ hun ((dbl_isfinite_iff x).1 hf).1]; exact mul_pmOne_eq x b hv hf
private theorem mul_pmZero_eq (x : Dbl) (b : Bool) (hf : isfinite x = true) :
    x *. Dbl.zeroOf b = Dbl.zeroOf (x.sign != b) := by
  have ⟨hnx, hix⟩ := (dbl_isfinite_iff x).1 hf; have hz := dbl_zeroOf_props b
  change Dbl.mul x (Dbl.zeroOf b) = _; unfold Dbl.mul
  simp [hnx, hix, hz.2.1, hz.2.2.1, hz.2.2.2.1, hz.2.2.2.2.1, Dbl.roundQ]
private theorem zero_mul_eq (b : Bool) (x : Dbl) (hf : isfinite x = true) :
    Dbl.zeroOf b *. x = Dbl.zeroOf (b != x.sign) := by
  rw [mul_comm_dbl _ _ (dbl_zeroOf_props b).2.1 ((dbl_isfinite_iff x).1 hf).1, mul_pmZero_eq x b hf]
  congr 1; cases b <;> cases x.sign <;> rfl
private theorem mul_neg_left (x y : Dbl) (hv : x.Valid) (hfx : isfinite x = true) (hfy : isfinite y = true) :
    (⊖x) *. y = ⊖(x *. y) := by
  have ⟨hxn, hxi⟩ := (dbl_isfinite_iff x).1 hfx; have ⟨hyn, hyi⟩ := (dbl_isfinite_iff y).1 hfy
  have hnx := dbl_neg_props x hv
  change Dbl.mul (Dbl.neg x) y = Dbl.neg (Dbl.mul x y); unfold Dbl.mul
  simp only [hnx.2.2.2.2.1, hnx.2.2.2.2.2.1, hnx.2.2.2.2.2.2.1, hnx.2.1, hxn, hyn, hxi, hyi, Bool.or_self, Bool.false_eq_true, ite_false]
  rw [show ((!x.sign) != y.sign) = !(x.sign != y.sign) by cases x.sign <;> cases y.sign <;> rfl]
  exact (roundQ_neg _ _ _ (Nat.two_pow_pos 2148)).symm
private theorem add_zero_cases (x : Dbl) (b : Bool) (hv : x.Valid) (hn : x.isNaN = false) :
    x +. Dbl.zeroOf b = x ∨
      (isfinite x = true ∧ x.mag = 0 ∧ isfinite (x +. Dbl.zeroOf b) = true ∧ (x +. Dbl.zeroOf b).mag = 0) := by
  have hz := dbl_zeroOf_props b
  change Dbl.add x (Dbl.zeroOf b) = x ∨ (isfinite x = true ∧ x.mag = 0 ∧ isfinite (Dbl.add x (Dbl.zeroOf b)) = true ∧ (Dbl.add x (Dbl.zeroOf b)).mag = 0)
  unfold Dbl.add
  simp only [hn, hz.2.1, hz.2.2.1, Bool.false_eq_true, ite_false, hz.2.2.2.2.2, Int.add_zero]
  by_cases hi : x.isInf = true
  · simp [hi]
  · have hif := Bool.eq_false_iff.2 hi
    simp only [hif, Bool.false_and, Bool.false_eq_true, ite_false]; by_cases hm : x.mag = 0
    · have hz' := dbl_zeroOf_props (x.sign && b)
      simp only [(dbl_sval_zero_iff x).2 hm, beq_self_eq_true, ite_true]
      rw [hz.2.2.2.1]; exact Or.inr ⟨(dbl_isfinite_iff x).2 ⟨hn, hif⟩, hm, (dbl_isfinite_iff _).2 ⟨hz'.2.1, hz'.2.2.1⟩, hz'.2.2.2.2.1⟩
    · simp only [beq_iff_eq, show x.sval ≠ 0 from fun h => hm ((dbl_sval_zero_iff x).1 h), ite_false]
      exact Or.inl (by rw [show decide (x.sval < 0) = x.sign by unfold Dbl.sval; cases x.sign <;> simp <;> omega,
        show x.sval.natAbs = x.mag by unfold Dbl.sval; cases x.sign <;> simp,
        roundQ_exact_self x hv ((dbl_isfinite_iff x).2 ⟨hn, hif⟩) hm])
private theorem zero_add_cases (b : Bool) (x : Dbl) (hv : x.Valid) (hn : x.isNaN = false) :
    Dbl.zeroOf b +. x = x ∨
      (isfinite x = true ∧ x.mag = 0 ∧ isfinite (Dbl.zeroOf b +. x) = true ∧ (Dbl.zeroOf b +. x).mag = 0) := by
  have hz := dbl_zeroOf_props b
  change Dbl.add (Dbl.zeroOf b) x = x ∨ (isfinite x = true ∧ x.mag = 0 ∧ isfinite (Dbl.add (Dbl.zeroOf b) x) = true ∧ (Dbl.add (Dbl.zeroOf b) x).mag = 0)
  unfold Dbl.add
  simp only [hz.2.1, hn, hz.2.2.1, Bool.false_eq_true, ite_false, hz.2.2.2.2.2, Int.zero_add]
  by_cases hi : x.isInf = true
  · simp [hi]
  · have hif := Bool.eq_false_iff.2 hi
    simp only [hif, Bool.false_eq_true, ite_false]; by_cases hm : x.mag = 0
    · have hz' := dbl_zeroOf_props (b && x.sign)
      simp only [(dbl_sval_zero_iff x).2 hm, beq_self_eq_true, ite_true]
      rw [hz.2.2.2.1]; exact Or.inr ⟨(dbl_isfinite_iff x).2 ⟨hn, hif⟩, hm, (dbl_isfinite_iff _).2 ⟨hz'.2.1, hz'.2.2.1⟩, hz'.2.2.2.2.1⟩
    · simp only [beq_iff_eq, show x.sval ≠ 0 from fun h => hm ((dbl_sval_zero_iff x).1 h), ite_false]
      exact Or.inl (by rw [show decide (x.sval < 0) = x.sign by unfold Dbl.sval; cases x.sign <;> simp <;> omega,
        show x.sval.natAbs = x.mag by unfold Dbl.sval; cases x.sign <;> simp,
        roundQ_exact_self x hv ((dbl_isfinite_iff x).2 ⟨hn, hif⟩) hm])
private theorem zero_sub_cases (b : Bool) (x : Dbl) (hv : x.Valid) (hn : x.isNaN = false) :
    Dbl.zeroOf b -. x = ⊖x ∨
      (isfinite x = true ∧ x.mag = 0 ∧ isfinite (Dbl.zeroOf b -. x) = true ∧ (Dbl.zeroOf b -. x).mag = 0) := by
  have hnx := dbl_neg_props x hv
  change Dbl.sub (Dbl.zeroOf b) x = Dbl.neg x ∨ (isfinite x = true ∧ x.mag = 0 ∧ isfinite (Dbl.sub (Dbl.zeroOf b) x) = true ∧ (Dbl.sub (Dbl.zeroOf b) x).mag = 0)
  unfold Dbl.sub
  simp only [(dbl_zeroOf_props b).2.1, hn, Bool.false_eq_true, ite_false]
  rcases zero_add_cases b (Dbl.neg x) hnx.1 (by rw [hnx.2.2.2.2.1]; exact hn) with heq | ⟨hf, hm, hf2, hm2⟩
  · exact Or.inl heq
  · rw [hnx.2.2.2.2.2.2.1] at hm
    exact Or.inr ⟨(dbl_isfinite_iff x).2 ⟨hn, by rw [← hnx.2.2.2.2.2.1]; exact ((dbl_isfinite_iff _).1 hf).2⟩, hm, hf2, hm2⟩
private theorem div_sv_left (x1 x2 d : Dbl)
    (h : x1 = x2 ∨ (isfinite x1 = true ∧ isfinite x2 = true ∧ x1.mag = 0 ∧ x2.mag = 0)) :
    sameValue (x1 /. d) (x2 /. d) = true ∧ (x1 /. d).isNaN = (x2 /. d).isNaN := by
  rcases h with rfl | ⟨hf1, hf2, hm1, hm2⟩
  · by_cases hn : (x1 /. d).isNaN = true
    · exact ⟨sameValue_nan _ _ hn hn, rfl⟩
    · exact ⟨sameValue_refl _ (Bool.eq_false_iff.2 hn), rfl⟩
  · have ⟨hn1, hi1⟩ := (dbl_isfinite_iff x1).1 hf1; have ⟨hn2, hi2⟩ := (dbl_isfinite_iff x2).1 hf2
    change sameValue (Dbl.div x1 d) (Dbl.div x2 d) = true ∧ (Dbl.div x1 d).isNaN = (Dbl.div x2 d).isNaN
    unfold Dbl.div; simp only [hn1, hn2, hi1, hi2, hm1, hm2, Bool.false_eq_true, ite_false]
    by_cases hd : d.isNaN = true
    · simp [hd, sameValue_nan d d hd hd]
    · simp only [Bool.eq_false_iff.2 hd, Bool.false_eq_true, ite_false]; by_cases hdi : d.isInf = true
      · simp [hdi, sameValue_both_zero _ _ ⟨(dbl_isfinite_iff _).2 ⟨(dbl_zeroOf_props _).2.1, (dbl_zeroOf_props _).2.2.1⟩, (dbl_zeroOf_props _).2.2.2.2.1⟩
          ⟨(dbl_isfinite_iff _).2 ⟨(dbl_zeroOf_props _).2.1, (dbl_zeroOf_props _).2.2.1⟩, (dbl_zeroOf_props _).2.2.2.2.1⟩, (dbl_zeroOf_props _).2.1]
      · simp only [Bool.eq_false_iff.2 hdi, Bool.false_eq_true, ite_false]; by_cases hdm : d.mag = 0
        · simp only [hdm, beq_self_eq_true, ite_true]; exact ⟨sameValue_nan _ _ (by decide) (by decide), trivial⟩
        · simp [hdm, Dbl.roundQ, sameValue_both_zero _ _ ⟨(dbl_isfinite_iff _).2 ⟨(dbl_zeroOf_props _).2.1, (dbl_zeroOf_props _).2.2.1⟩, (dbl_zeroOf_props _).2.2.2.2.1⟩
            ⟨(dbl_isfinite_iff _).2 ⟨(dbl_zeroOf_props _).2.1, (dbl_zeroOf_props _).2.2.1⟩, (dbl_zeroOf_props _).2.2.2.2.1⟩, (dbl_zeroOf_props _).2.1]
private theorem add_inf_or_nan (x y : Dbl)
    (h : x.isInf = true ∨ x.isNaN = true ∨ y.isInf = true ∨ y.isNaN = true) :
    (x +. y).isInf = true ∨ (x +. y).isNaN = true := by
  change (Dbl.add x y).isInf = true ∨ (Dbl.add x y).isNaN = true; unfold Dbl.add
  by_cases hxn : x.isNaN = true
  · exact Or.inr (by simp [hxn])
  · simp only [Bool.eq_false_iff.2 hxn, Bool.false_eq_true, ite_false]
    by_cases hyn : y.isNaN = true
    · exact Or.inr (by simp [hyn])
    · simp only [Bool.eq_false_iff.2 hyn, Bool.false_eq_true, ite_false]
      by_cases hxi : x.isInf = true
      · simp only [hxi, ite_true]; split
        · exact Or.inr (by decide)
        · exact Or.inl hxi
      · simp only [Bool.eq_false_iff.2 hxi, Bool.false_eq_true, ite_false]
        have hyi : y.isInf = true := by rcases h with h | h | h | h <;> simp_all
        exact Or.inl (by simp [hyi])
private theorem sub_inf_or_nan (x y : Dbl) (hy : y.Valid)
    (h : x.isInf = true ∨ x.isNaN = true ∨ y.isInf = true ∨ y.isNaN = true) :
    (x -. y).isInf = true ∨ (x -. y).isNaN = true := by
  have hny := dbl_neg_props y hy
  change (Dbl.sub x y).isInf = true ∨ (Dbl.sub x y).isNaN = true; unfold Dbl.sub
  by_cases hxn : x.isNaN = true
  · exact Or.inr (by simp [hxn])
  · simp only [Bool.eq_false_iff.2 hxn, Bool.false_eq_true, ite_false]
    by_cases hyn : y.isNaN = true
    · exact Or.inr (by simp [hyn])
    · simp only [Bool.eq_false_iff.2 hyn, Bool.false_eq_true, ite_false]
      exact add_inf_or_nan x (Dbl.neg y) (by rcases h with h | h | h | h <;> simp_all [hny.2.2.2.2.2.1])
private theorem inf_mul_fin_or_nan (x y : Dbl) (hxi : x.isInf = true) (hyf : isfinite y = true) :
    (x *. y).isInf = true ∨ (x *. y).isNaN = true := by
  have ⟨hyn, hyi⟩ := (dbl_isfinite_iff y).1 hyf; have hxn := dbl_not_nan_of_inf x hxi
  change (Dbl.mul x y).isInf = true ∨ (Dbl.mul x y).isNaN = true; unfold Dbl.mul
  simp only [hxn, hyn, hxi, hyi, Bool.true_or, Bool.not_true, Bool.false_and, Bool.false_or, Bool.false_eq_true, ite_true, ite_false]
  split
  · exact Or.inr (by decide)
  · exact Or.inl (dbl_infOf_props _).2.2.1
theorem cProdAnnexG_proven : CProdAnnexG := by
  intro z w hzr hzi hwr hwi hinf hfw1 hfw2 hnz
  have ⟨hwrn, hwri⟩ := (dbl_isfinite_iff w.real).1 hfw1
  have ⟨hwin, hwii⟩ := (dbl_isfinite_iff w.imag).1 hfw2
  have hmag_nz : w.real.mag ≠ 0 ∨ w.imag.mag ≠ 0 := by
    by_cases h1 : w.real.mag = 0
    · by_cases h2 : w.imag.mag = 0
      · exfalso; simp [(dbl_beq_zero_iff w.real hfw1).2 h1, (dbl_beq_zero_iff w.imag hfw2).2 h2] at hnz
      · exact Or.inr h2
    · exact Or.inl h1
  unfold c_prod; dsimp only
  by_cases hboth : ((z.real *. w.real -. z.imag *. w.imag).isNaN && (z.real *. w.imag +. z.imag *. w.real).isNaN) = true
  · have hb' : (isnan (z.real *. w.real -. z.imag *. w.imag) && isnan (z.real *. w.imag +. z.imag *. w.real)) = true := hboth
    have hwrn' : isnan w.real = false := hwrn; have hwin' : isnan w.imag = false := hwin
    have hwri' : isinf w.real = false := hwri; have hwii' : isinf w.imag = false := hwii
    simp only [hb', ite_true, prodBoxZ, hinf, hwrn', hwin', Bool.false_eq_true, ite_false,
      prodBoxW, hwri', hwii', Bool.or_self, prodOverflow, Bool.not_true, Bool.false_and,
      dbl_copysign_one_or_zero]
    have hfin_nz : ∀ x : Dbl, x.isNaN = false → (x.isInf = true ∨ x.mag ≠ 0) →
        isinf (inf *. x) = true := fun x hxn hx => by
      change (Dbl.mul Dbl.pinf x).isInf = true; unfold Dbl.mul
      simp only [show Dbl.pinf.isNaN = false by decide, hxn, show Dbl.pinf.isInf = true by decide,
        Bool.true_or, Bool.not_true, Bool.false_and, Bool.false_or, ite_true]
      rcases hx with hxi | hxm
      · simp [hxi, (dbl_infOf_props _).2.2.1]
      · simp [hxm, (dbl_infOf_props _).2.2.1]
    have hnz_add : ∀ x y : Dbl, y.Valid → isfinite x = true → isfinite y = true →
        x.sval + y.sval ≠ 0 → (x +. y).isNaN = false ∧ ((x +. y).isInf = true ∨ (x +. y).mag ≠ 0) :=
      fun x y hyv hx hyf hne => by
        have ⟨hnx, hix⟩ := (dbl_isfinite_iff x).1 hx; have ⟨hny, hiy⟩ := (dbl_isfinite_iff y).1 hyf
        change (Dbl.add x y).isNaN = false ∧ ((Dbl.add x y).isInf = true ∨ (Dbl.add x y).mag ≠ 0); unfold Dbl.add
        simp only [hnx, hny, hix, hiy, Bool.false_eq_true, ite_false, beq_iff_eq, hne]
        exact roundQ_pos_nonzero _ _ (Nat.succ_le_of_lt (Int.natAbs_pos.2 hne))
    have hs1 := pmOne_mul_eq z.real.sign w.real hwr hfw1; have hs2 := pmOne_mul_eq z.real.sign w.imag hwi hfw2
    have hs3 := pmOne_mul_eq z.imag.sign w.real hwr hfw1; have hs4 := pmOne_mul_eq z.imag.sign w.imag hwi hfw2
    have hzf : ∀ b, isfinite (Dbl.zeroOf b) = true := fun b =>
      (dbl_isfinite_iff _).2 ⟨(dbl_zeroOf_props b).2.1, (dbl_zeroOf_props b).2.2.1⟩
    change (isinf ((inf : Dbl) *. _) || isinf ((inf : Dbl) *. _)) = true
    by_cases hia : isinf z.real = true
    · by_cases hib : isinf z.imag = true
      · simp only [hia, hib, ite_true]
        let u1 := (if z.real.sign then Dbl.neg one else one) *. w.real
        let u2 := (if z.imag.sign then Dbl.neg one else one) *. w.imag
        let v1 := (if z.real.sign then Dbl.neg one else one) *. w.imag
        let v2 := (if z.imag.sign then Dbl.neg one else one) *. w.real
        have hdisj : u1.sval - u2.sval ≠ 0 ∨ v1.sval + v2.sval ≠ 0 := by
          by_cases h1 : u1.sval - u2.sval = 0
          · right; rw [hs1.2.2.1, hs4.2.2.1] at h1; rw [hs2.2.2.1, hs3.2.2.1]
            have h0 : w.real.sval ≠ 0 ∨ w.imag.sval ≠ 0 :=
              hmag_nz.imp (fun h hz => h ((dbl_sval_zero_iff _).1 hz)) (fun h hz => h ((dbl_sval_zero_iff _).1 hz))
            cases hsr : z.real.sign <;> cases hsi : z.imag.sign <;> simp only [hsr, hsi, Bool.false_eq_true, ite_true, ite_false] at h1 ⊢ <;> omega
          · exact Or.inl h1
        rcases hdisj with hne | hne
        · have hnu2 := dbl_neg_props u2 hs4.1
          have ⟨hnn, hok⟩ := hnz_add u1 (Dbl.neg u2) hnu2.1 hs1.2.1 (dbl_neg_isfinite u2 hs4.1 hs4.2.1)
            (by rw [hnu2.2.2.2.2.2.2.2]; omega)
          change (isinf (inf *. (u1 -. u2)) || isinf (inf *. (v1 +. v2))) = true
          rw [sub_fin_eq u1 u2 hs1.2.1 hs4.2.1, hfin_nz _ hnn hok]; rfl
        · have ⟨hnn, hok⟩ := hnz_add v1 v2 hs3.1 hs2.2.1 hs3.2.1 hne
          change (isinf (inf *. (u1 -. u2)) || isinf (inf *. (v1 +. v2))) = true
          rw [hfin_nz _ hnn hok, Bool.or_true]
      · simp only [hia, hib, Bool.false_eq_true, ite_true, ite_false, zero_mul_eq _ _ hfw1, zero_mul_eq _ _ hfw2]
        rcases hmag_nz with h1 | h2
        · have hnb := dbl_neg_props (Dbl.zeroOf (z.imag.sign != w.imag.sign)) (dbl_zeroOf_props _).1
          have ⟨hnn, hok⟩ := hnz_add _ _ hnb.1 hs1.2.1 (dbl_neg_isfinite _ (dbl_zeroOf_props _).1 (hzf _))
            (by rw [hnb.2.2.2.2.2.2.2, (dbl_zeroOf_props _).2.2.2.2.2]; intro h; exact h1 (by rw [← hs1.2.2.2]; exact (dbl_sval_zero_iff _).1 (by omega)))
          rw [sub_fin_eq _ _ hs1.2.1 (hzf _), hfin_nz _ hnn hok]; rfl
        · have ⟨hnn, hok⟩ := hnz_add _ _ (dbl_zeroOf_props (z.imag.sign != w.real.sign)).1 hs2.2.1 (hzf _)
            (by rw [(dbl_zeroOf_props _).2.2.2.2.2]; intro h; exact h2 (by rw [← hs2.2.2.2]; exact (dbl_sval_zero_iff _).1 (by omega)))
          rw [hfin_nz _ hnn hok, Bool.or_true]
    · have hib : isinf z.imag = true := by simpa [hia] using hinf
      simp only [hia, hib, Bool.false_eq_true, ite_true, ite_false, zero_mul_eq _ _ hfw1, zero_mul_eq _ _ hfw2]
      rcases hmag_nz with h1 | h2
      · have ⟨hnn, hok⟩ := hnz_add _ _ hs3.1 (hzf (z.real.sign != w.imag.sign)) hs3.2.1
          (by rw [(dbl_zeroOf_props _).2.2.2.2.2]; intro h; exact h1 (by rw [← hs3.2.2.2]; exact (dbl_sval_zero_iff _).1 (by omega)))
        rw [hfin_nz _ hnn hok, Bool.or_true]
      · have hns4 := dbl_neg_props _ hs4.1
        have ⟨hnn, hok⟩ := hnz_add _ _ hns4.1 (hzf (z.real.sign != w.real.sign)) (dbl_neg_isfinite _ hs4.1 hs4.2.1)
          (by rw [(dbl_zeroOf_props _).2.2.2.2.2, hns4.2.2.2.2.2.2.2]; intro h; exact h2 (by rw [← hs4.2.2.2]; exact (dbl_sval_zero_iff _).1 (by omega)))
        rw [sub_fin_eq _ _ (hzf _) hs4.2.1, hfin_nz _ hnn hok]; rfl
  · have hbf : (isnan (z.real *. w.real -. z.imag *. w.imag) && isnan (z.real *. w.imag +. z.imag *. w.real)) = false := Bool.eq_false_iff.2 hboth
    simp only [hbf, Bool.false_eq_true, ite_false]
    have hmv : ∀ x y : Dbl, x.Valid → y.Valid → (x *. y).Valid := fun x y hx hy => by
      change (Dbl.mul x y).Valid; unfold Dbl.mul
      split
      · exact hx
      · split
        · exact hy
        · split
          · split
            · unfold Dbl.Valid; decide
            · exact (dbl_infOf_props _).1
          · exact (roundQ_props _ _ _ (Nat.two_pow_pos 2148)).1
    have hpair : ((z.real *. w.real -. z.imag *. w.imag).isInf = true ∨ (z.real *. w.real -. z.imag *. w.imag).isNaN = true) ∧
        ((z.real *. w.imag +. z.imag *. w.real).isInf = true ∨ (z.real *. w.imag +. z.imag *. w.real).isNaN = true) := by
      by_cases hia : z.real.isInf = true
      · exact ⟨sub_inf_or_nan _ _ (hmv _ _ hzi hwi) (by rcases inf_mul_fin_or_nan z.real w.real hia hfw1 with h | h <;> simp [h]),
               add_inf_or_nan _ _ (by rcases inf_mul_fin_or_nan z.real w.imag hia hfw2 with h | h <;> simp [h])⟩
      · have hib : z.imag.isInf = true := by change (z.real.isInf || z.imag.isInf) = true at hinf; simpa [hia] using hinf
        exact ⟨sub_inf_or_nan _ _ (hmv _ _ hzi hwi) (by rcases inf_mul_fin_or_nan z.imag w.imag hib hfw2 with h | h <;> simp [h]),
               add_inf_or_nan _ _ (by rcases inf_mul_fin_or_nan z.imag w.real hib hfw1 with h | h <;> simp [h])⟩
    by_cases hn1 : (z.real *. w.real -. z.imag *. w.imag).isNaN = true
    · have hn2 : (z.real *. w.imag +. z.imag *. w.real).isNaN = false := by
        cases h : (z.real *. w.imag +. z.imag *. w.real).isNaN with
        | true => exfalso; exact hboth (by simp [hn1, h])
        | false => rfl
      change ((z.real *. w.real -. z.imag *. w.imag).isInf || (z.real *. w.imag +. z.imag *. w.real).isInf) = true
      rw [hpair.2.resolve_right (by rw [hn2]; decide), Bool.or_true]
    · change ((z.real *. w.real -. z.imag *. w.imag).isInf || (z.real *. w.imag +. z.imag *. w.real).isInf) = true
      rw [hpair.1.resolve_right hn1]; rfl
private theorem ratio_of_ge (x y : Dbl) (hx : x.Valid) (hy : y.Valid)
    (hge : ge (absLt y) (absLt x) = true) (hynz : (absLt y ==. zero) = false) :
    (x /. y).isNaN = true ∨ ((x /. y).Valid ∧ (x /. y).isNaN = false ∧ (x /. y).isInf = false) := by
  have ⟨_, harn, hari, _⟩ := dbl_absLt_props y hy; have ⟨_, hain, haii, _⟩ := dbl_absLt_props x hx
  change (Dbl.div x y).isNaN = true ∨ ((Dbl.div x y).Valid ∧ (Dbl.div x y).isNaN = false ∧ (Dbl.div x y).isInf = false)
  unfold Dbl.div
  by_cases hxn : x.isNaN = true
  · exact Or.inl (by simp [hxn])
  · have hxnf := Bool.eq_false_iff.2 hxn; simp only [hxnf, Bool.false_eq_true, ite_false]
    by_cases hyn : y.isNaN = true
    · exact Or.inl (by simp [hyn])
    · have hynf := Bool.eq_false_iff.2 hyn; simp only [hynf, Bool.false_eq_true, ite_false]
      by_cases hyi : y.isInf = true
      · by_cases hxi : x.isInf = true
        · exact Or.inl (by simp [hxi, hyi]; decide)
        · exact Or.inr (by simp [Bool.eq_false_iff.2 hxi, Bool.false_eq_true, hyi, (dbl_zeroOf_props _).1, (dbl_zeroOf_props _).2.1, (dbl_zeroOf_props _).2.2.1])
      · have hyif := Bool.eq_false_iff.2 hyi; have hyf := (dbl_isfinite_iff y).2 ⟨hynf, hyif⟩
        have hxi : x.isInf = false := by
          cases h : x.isInf with
          | false => rfl
          | true =>
            exfalso; unfold ge at hge
            change (Dbl.blt (absLt x) (absLt y) || Dbl.beq' (absLt y) (absLt x)) = true at hge
            unfold Dbl.blt Dbl.beq' at hge; simp [harn, hynf, hari, hyif, hain, hxnf, haii, h] at hge
            rcases hge with hsg | heq
            · rw [dbl_absLt_inf_sign x hx h] at hsg; cases hsg
            · have hEq : absLt y = absLt x := by cases hy' : absLt y; cases hx' : absLt x; simp [hy', hx'] at heq; subst heq; rfl
              have : (absLt y).isInf = (absLt x).isInf := by rw [hEq]
              rw [hari, hyif, haii, h] at this; cases this
        have hxf := (dbl_isfinite_iff x).2 ⟨hxnf, hxi⟩
        have hym : y.mag ≠ 0 := fun hm => by
          have hz := dbl_zeroOf_props false; have hf0 := (dbl_isfinite_iff _).2 ⟨harn.trans hynf, hari.trans hyif⟩
          have : (absLt y ==. zero) = true := (dbl_beq_zero_iff (absLt y) hf0).2 (by rw [(dbl_absLt_props y hy).2.2.2]; exact hm)
          rw [this] at hynz; cases hynz
        have hle : x.mag ≤ y.mag := by
          unfold ge at hge
          change (Dbl.blt (absLt x) (absLt y) || Dbl.beq' (absLt y) (absLt x)) = true at hge
          unfold Dbl.blt Dbl.beq' at hge
          simp [harn, hynf, hari, hyif, hain, hxnf, haii, hxi, dbl_absLt_sval y hy hyf, dbl_absLt_sval x hx hxf] at hge
          omega
        simp only [hxi, hyi, hym, beq_iff_eq, ite_false]
        exact Or.inr ⟨(roundQ_props _ _ _ (by omega)).1, (roundQ_props _ _ _ (by omega)).2,
          roundQ_le_one_not_inf _ _ _ (by omega) hle⟩
theorem rcQuotMatchesCQuotFinite_proven : RcQuotMatchesCQuotFinite := by
  intro a b ha hbr hbi hfa
  have ⟨han, hai⟩ := (dbl_isfinite_iff a).1 hfa; have hna := dbl_neg_props a ha
  have hnaf : isfinite (⊖a) = true := (dbl_isfinite_iff _).2 ⟨by change a.neg.isNaN = false; rw [hna.2.2.2.2.1]; exact han, by change a.neg.isInf = false; rw [hna.2.2.2.2.2.1]; exact hai⟩
  have hzt : ∀ w : Dbl, isfinite w = true → isfinite (zero *. w) = true ∧ (zero *. w).mag = 0 := fun w hw => by
    have : zero *. w = Dbl.zeroOf (false != w.sign) := zero_mul_eq false w hw
    rw [this]; exact ⟨(dbl_isfinite_iff _).2 ⟨(dbl_zeroOf_props _).2.1, (dbl_zeroOf_props _).2.2.1⟩, (dbl_zeroOf_props _).2.2.2.2.1⟩
  have hrec : (let x := copysign (if isinf b.real then one else zero) b.real
      let y := copysign (if isinf b.imag then one else zero) b.imag
      (sameValue (zero *. (a *. x)) (zero *. (a *. x +. zero *. y)) &&
       sameValue (zero *. ((⊖a) *. y)) (zero *. (zero *. x -. a *. y))) = true) := by
    dsimp only; rw [dbl_copysign_one_or_zero, dbl_copysign_one_or_zero]
    have ht1 : ∀ u (c sg : Bool), u.Valid → isfinite u = true →
        let t := u *. (if c then (if sg then Dbl.neg one else one) else Dbl.zeroOf sg)
        t.Valid ∧ isfinite t = true := fun u c sg huv huf => by
      cases c with
      | true => have := mul_pmOne_eq u sg huv huf; exact ⟨this.1, this.2.1⟩
      | false =>
        simp only [Bool.false_eq_true, ite_false]
        rw [mul_pmZero_eq u sg huf]; exact ⟨(dbl_zeroOf_props _).1, (dbl_isfinite_iff _).2 ⟨(dbl_zeroOf_props _).2.1, (dbl_zeroOf_props _).2.2.1⟩⟩
    have hzb : ∀ (c sg : Bool), ∃ bt, zero *. (if c then (if sg then Dbl.neg one else one) else Dbl.zeroOf sg) = Dbl.zeroOf bt := fun c sg => by
      cases c with
      | true => cases sg with
        | false => exact ⟨false, zero_mul_eq false one ((dbl_isfinite_iff _).2 ⟨dbl_one_props.2.1, dbl_one_props.2.2.1⟩)⟩
        | true =>
          have hne_f : isfinite (Dbl.neg one) = true := (dbl_isfinite_iff _).2 ⟨by rw [(dbl_neg_props one dbl_one_props.1).2.2.2.2.1]; exact dbl_one_props.2.1, by rw [(dbl_neg_props one dbl_one_props.1).2.2.2.2.2.1]; exact dbl_one_props.2.2.1⟩
          refine ⟨true, ?_⟩; change Dbl.zeroOf false *. Dbl.neg one = Dbl.zeroOf true
          rw [zero_mul_eq false (Dbl.neg one) hne_f, (dbl_neg_props one dbl_one_props.1).2.1, dbl_one_props.2.2.2.1]; rfl
      | false =>
        refine ⟨sg, ?_⟩; change Dbl.zeroOf false *. Dbl.zeroOf sg = Dbl.zeroOf sg
        rw [zero_mul_eq false (Dbl.zeroOf sg) ((dbl_isfinite_iff _).2 ⟨(dbl_zeroOf_props _).2.1, (dbl_zeroOf_props _).2.2.1⟩), (dbl_zeroOf_props _).2.2.2.1]; cases sg <;> rfl
    obtain ⟨bx, hbx⟩ := hzb (isinf b.real) b.real.sign; obtain ⟨by_, hby⟩ := hzb (isinf b.imag) b.imag.sign
    have ⟨hv1, hf1⟩ := ht1 a (isinf b.real) b.real.sign ha hfa
    have ⟨hv2, hf2⟩ := ht1 a (isinf b.imag) b.imag.sign ha hfa
    have ⟨_, hf3⟩ := ht1 (⊖a) (isinf b.imag) b.imag.sign hna.1 hnaf
    let t1 := a *. (if isinf b.real then (if b.real.sign then Dbl.neg one else one) else Dbl.zeroOf b.real.sign)
    have hfa1 : isfinite (t1 +. Dbl.zeroOf by_) = true := by
      rcases add_zero_cases t1 by_ hv1 ((dbl_isfinite_iff t1).1 hf1).1 with h | ⟨_, _, hf', _⟩
      · rw [h]; exact hf1
      · exact hf'
    let t2 := a *. (if isinf b.imag then (if b.imag.sign then Dbl.neg one else one) else Dbl.zeroOf b.imag.sign)
    have hfs2 : isfinite (Dbl.zeroOf bx -. t2) = true := by
      rcases zero_sub_cases bx t2 hv2 ((dbl_isfinite_iff t2).1 hf2).1 with h | ⟨_, _, hf', _⟩
      · rw [h]; exact dbl_neg_isfinite t2 hv2 hf2
      · exact hf'
    rw [hbx, hby, sameValue_both_zero _ _ (hzt _ hf1) (hzt _ hfa1), sameValue_both_zero _ _ (hzt _ hf3) (hzt _ hfs2)]; rfl
  have hfz : isfinite (zero : Dbl) = true := by decide
  let fixP (r c : Cx Dbl) : Bool :=
    let r' : Cx Dbl := if isnan r.real && isnan r.imag && isfinite a && (isinf (absLt b.real) || isinf (absLt b.imag)) then
      ⟨zero *. (a *. copysign (if isinf b.real then one else zero) b.real), zero *. ((⊖a) *. copysign (if isinf b.imag then one else zero) b.imag)⟩ else r
    let c' : Cx Dbl := if isnan c.real && isnan c.imag then
      if (isinf (absLt b.real) || isinf (absLt b.imag)) && isfinite a && isfinite (zero : Dbl) then
        ⟨zero *. (a *. copysign (if isinf b.real then one else zero) b.real +. zero *. copysign (if isinf b.imag then one else zero) b.imag),
         zero *. (zero *. copysign (if isinf b.real then one else zero) b.real -. a *. copysign (if isinf b.imag then one else zero) b.imag)⟩ else c else c
    sameValue r'.real c'.real && sameValue r'.imag c'.imag
  have hfin_pair : ∀ (u1 u2 v1 v2 d : Dbl),
      (u1 = u2 ∨ (isfinite u1 = true ∧ isfinite u2 = true ∧ u1.mag = 0 ∧ u2.mag = 0)) →
      (v1 = v2 ∨ (isfinite v1 = true ∧ isfinite v2 = true ∧ v1.mag = 0 ∧ v2.mag = 0)) →
      fixP ⟨u1 /. d, v1 /. d⟩ ⟨u2 /. d, v2 /. d⟩ = true :=
    fun u1 u2 v1 v2 d h1 h2 => by
      have sv1 := div_sv_left u1 u2 d h1; have sv2 := div_sv_left v1 v2 d h2
      dsimp only [fixP]; rw [show (isnan (u1 /. d) && isnan (v1 /. d)) = (isnan (u2 /. d) && isnan (v2 /. d)) by change ((u1 /. d).isNaN && (v1 /. d).isNaN) = ((u2 /. d).isNaN && (v2 /. d).isNaN); rw [sv1.2, sv2.2]]
      by_cases hn : (isnan (u2 /. d) && isnan (v2 /. d)) = true
      · simp only [hn, hfa, hfz, Bool.and_true, ite_true]
        by_cases hi : (isinf (absLt b.real) || isinf (absLt b.imag)) = true
        · simp only [hi, ite_true]; exact hrec
        · simp only [Bool.eq_false_iff.2 hi, Bool.false_eq_true, ite_false]; simp [sv1.1, sv2.1]
      · simp only [Bool.eq_false_iff.2 hn, Bool.false_and, Bool.false_eq_true, ite_false]; simp [sv1.1, sv2.1]
  have hnan_pair : ∀ (r1 r2 c1 c2 : Dbl), r1.isNaN = true → r2.isNaN = true → c1.isNaN = true → c2.isNaN = true →
      fixP ⟨r1, r2⟩ ⟨c1, c2⟩ = true :=
    fun r1 r2 c1 c2 h1 h2 h3 h4 => by
      have hr : (isnan r1 && isnan r2) = true := by change (r1.isNaN && r2.isNaN) = true; simp [h1, h2]
      have hc : (isnan c1 && isnan c2) = true := by change (c1.isNaN && c2.isNaN) = true; simp [h3, h4]
      dsimp only [fixP]; simp only [hr, hc, hfa, hfz, Bool.and_true, ite_true]
      by_cases hi : (isinf (absLt b.real) || isinf (absLt b.imag)) = true
      · simp only [hi, ite_true]; exact hrec
      · simp only [Bool.eq_false_iff.2 hi, Bool.false_eq_true, ite_false]; simp [sameValue_nan _ _ h1 h3, sameValue_nan _ _ h2 h4]
  have hmul_nan : ∀ x y : Dbl, y.isNaN = true → (x *. y).isNaN = true := fun x y hy => by
    change (Dbl.mul x y).isNaN = true; unfold Dbl.mul; cases hx : x.isNaN <;> simp [hx, hy]
  have hdiv_nan : ∀ x d : Dbl, d.isNaN = true → (x /. d).isNaN = true := fun x d hd => by
    change (Dbl.div x d).isNaN = true; unfold Dbl.div; cases hx : x.isNaN <;> simp [hx, hd]
  unfold rc_quot c_quot; dsimp only
  have hai' : isinf a = false := hai; have hzi' : isinf (zero : Dbl) = false := by decide
  have hzn' : isnan (zero : Dbl) = false := by decide
  simp only [hai', hzi', Bool.false_or, Bool.false_eq_true, Bool.false_and, ite_false]
  by_cases hg1 : ge (absLt b.real) (absLt b.imag) = true
  · simp only [hg1, ite_true]
    by_cases hz : (absLt b.real ==. zero) = true
    · simp only [hz, ite_true, hzn', Bool.false_and, Bool.false_eq_true, ite_false, beq_self_eq_true, Bool.and_true]
      decide
    · simp only [hz, Bool.false_eq_true, ite_false]
      let r := b.imag /. b.real; let d := b.real +. b.imag *. r
      rcases ratio_of_ge b.imag b.real hbi hbr hg1 (Bool.eq_false_iff.2 hz) with hrn | ⟨hrv, hrnf, hrif⟩
      · have hd_n : d.isNaN = true := by
          change (Dbl.add _ _).isNaN = true; unfold Dbl.add
          cases h1 : b.real.isNaN <;> simp [h1, hmul_nan b.imag r hrn]
        rw [beq_self_eq_true, Bool.and_true]
        exact hnan_pair _ _ _ _ (hdiv_nan _ _ hd_n) (hdiv_nan _ _ hd_n) (hdiv_nan _ _ hd_n) (hdiv_nan _ _ hd_n)
      · have hzr := zero_mul_eq false r ((dbl_isfinite_iff r).2 ⟨hrnf, hrif⟩)
        have h1 : a = a +. zero *. r ∨ (isfinite a = true ∧ isfinite (a +. zero *. r) = true ∧ a.mag = 0 ∧ (a +. zero *. r).mag = 0) := by
          rw [show (zero : Dbl) = Dbl.zeroOf false from rfl, hzr]
          rcases add_zero_cases a (false != r.sign) ha han with h | ⟨hf, hm, hf', hm'⟩
          · exact Or.inl h.symm
          · exact Or.inr ⟨hf, hf', hm, hm'⟩
        have h2 : (⊖a) *. r = zero -. a *. r ∨ (isfinite ((⊖a) *. r) = true ∧ isfinite (zero -. a *. r) = true ∧ ((⊖a) *. r).mag = 0 ∧ (zero -. a *. r).mag = 0) := by
          have ⟨har_v, har_n⟩ := mul_fin_valid_nan a r hfa ((dbl_isfinite_iff r).2 ⟨hrnf, hrif⟩)
          rw [mul_neg_left a r ha hfa ((dbl_isfinite_iff r).2 ⟨hrnf, hrif⟩)]
          rcases zero_sub_cases false (a *. r) har_v har_n with h | ⟨hf, hm, hf', hm'⟩
          · exact Or.inl h.symm
          · have hnx := dbl_neg_props (a *. r) har_v
            exact Or.inr ⟨dbl_neg_isfinite _ har_v hf, hf', by change (Dbl.neg _).mag = 0; rw [hnx.2.2.2.2.2.2.1]; exact hm, hm'⟩
        rw [beq_self_eq_true, Bool.and_true]
        exact hfin_pair a (a +. zero *. r) ((⊖a) *. r) (zero -. a *. r) d
          (h1.imp id fun ⟨a,b,c,d⟩ => ⟨a,b,c,d⟩) (h2.imp id fun ⟨a,b,c,d⟩ => ⟨a,b,c,d⟩)
  · simp only [hg1, Bool.false_eq_true, ite_false]
    by_cases hg2 : ge (absLt b.imag) (absLt b.real) = true
    · simp only [hg2, ite_true]
      have hbiz : (absLt b.imag ==. zero) = false := by
        cases hz : (absLt b.imag ==. zero) with
        | false => rfl
        | true =>
          exfalso; have ⟨_, hain, haii, _⟩ := dbl_absLt_props b.imag hbi
          have ⟨_, harn, hari, _⟩ := dbl_absLt_props b.real hbr
          have hz' := dbl_zeroOf_props false
          have ⟨hif, hm0⟩ : isfinite (absLt b.imag) = true ∧ (absLt b.imag).mag = 0 := by
            change Dbl.beq' (absLt b.imag) (Dbl.zeroOf false) = true at hz; unfold Dbl.beq' at hz
            cases h1 : (absLt b.imag).isNaN <;> cases h2 : (absLt b.imag).isInf <;>
              simp [h1, h2, hz'.2.1, hz'.2.2.1, hz'.2.2.2.2.2, dbl_sval_zero_iff] at hz ⊢
            · exact ⟨(dbl_isfinite_iff _).2 ⟨h1, h2⟩, hz⟩
            · have : (absLt b.imag).isInf = (Dbl.zeroOf false).isInf := congrArg Dbl.isInf (show absLt b.imag = Dbl.zeroOf false by cases hA : absLt b.imag; simp [hA] at hz; simp [hz])
              rw [h2, hz'.2.2.1] at this; cases this
          have hs0 : (absLt b.imag).sval = 0 := (dbl_sval_zero_iff _).2 hm0
          have ⟨ha_in, ha_ii⟩ := (dbl_isfinite_iff _).1 hif
          unfold ge at hg2; change (Dbl.blt (absLt b.real) (absLt b.imag) || Dbl.beq' (absLt b.imag) (absLt b.real)) = true at hg2
          unfold Dbl.blt Dbl.beq' at hg2
          have hbrn : (absLt b.real).isNaN = false := by cases h : (absLt b.real).isNaN <;> simp [h, ha_in, ha_ii] at hg2 ⊢
          have hbri : (absLt b.real).isInf = false := by
            cases h : (absLt b.real).isInf with
            | false => rfl
            | true =>
              simp [hbrn, h, ha_in, ha_ii] at hg2
              rcases hg2 with hsg | heq
              · rw [dbl_absLt_inf_sign b.real hbr (hari.symm.trans h)] at hsg; cases hsg
              · have := congrArg Dbl.isInf (show absLt b.imag = absLt b.real by cases hA : absLt b.imag; cases hB : absLt b.real; simp [hA, hB] at heq; exact congrArg Dbl.mk heq)
                rw [ha_ii, h] at this; cases this
          have hbrf := (dbl_isfinite_iff _).2 ⟨harn.symm.trans hbrn, hari.symm.trans hbri⟩
          have h1s := dbl_absLt_sval b.real hbr hbrf
          exact hg1 (by unfold ge; change (Dbl.blt (absLt b.imag) (absLt b.real) || Dbl.beq' (absLt b.real) (absLt b.imag)) = true
                        unfold Dbl.blt Dbl.beq'; simp [ha_in, ha_ii, hbrn, hbri, hs0, h1s]; omega)
      let r := b.real /. b.imag; let d := b.real *. r +. b.imag
      rcases ratio_of_ge b.real b.imag hbr hbi hg2 hbiz with hrn | ⟨hrv, hrnf, hrif⟩
      · have hd_n : d.isNaN = true := by
          change (Dbl.add _ _).isNaN = true; unfold Dbl.add; simp [hmul_nan b.real r hrn]
        rw [beq_self_eq_true, Bool.and_true]
        exact hnan_pair _ _ _ _ (hdiv_nan _ _ hd_n) (hdiv_nan _ _ hd_n) (hdiv_nan _ _ hd_n) (hdiv_nan _ _ hd_n)
      · have ⟨har_v, har_n⟩ := mul_fin_valid_nan a r hfa ((dbl_isfinite_iff r).2 ⟨hrnf, hrif⟩)
        have h1 : a *. r = a *. r +. zero ∨ (isfinite (a *. r) = true ∧ isfinite (a *. r +. zero) = true ∧ (a *. r).mag = 0 ∧ (a *. r +. zero).mag = 0) := by
          rcases add_zero_cases (a *. r) false har_v har_n with h | ⟨hf, hm, hf', hm'⟩
          · exact Or.inl h.symm
          · exact Or.inr ⟨hf, hf', hm, hm'⟩
        have h2 : ⊖a = zero *. r -. a ∨ (isfinite (⊖a) = true ∧ isfinite (zero *. r -. a) = true ∧ (⊖a).mag = 0 ∧ (zero *. r -. a).mag = 0) := by
          rw [show (zero : Dbl) = Dbl.zeroOf false from rfl, zero_mul_eq false r ((dbl_isfinite_iff r).2 ⟨hrnf, hrif⟩)]
          rcases zero_sub_cases (false != r.sign) a ha han with h | ⟨hf, hm, hf', hm'⟩
          · exact Or.inl h.symm
          · exact Or.inr ⟨dbl_neg_isfinite a ha hf, hf', by change (Dbl.neg a).mag = 0; rw [hna.2.2.2.2.2.2.1]; exact hm, hm'⟩
        rw [beq_self_eq_true, Bool.and_true]
        exact hfin_pair (a *. r) (a *. r +. zero) (⊖a) (zero *. r -. a) d
          (h1.imp id fun ⟨a,b,c,d⟩ => ⟨a,b,c,d⟩) (h2.imp id fun ⟨a,b,c,d⟩ => ⟨a,b,c,d⟩)
    · simp only [hg2, Bool.false_eq_true, ite_false]
      have hqn : (nan : Dbl).isNaN = true := by decide
      rw [beq_self_eq_true, Bool.and_true]
      exact hnan_pair nan nan nan nan hqn hqn hqn hqn
end PyLean.LongObj.Cplx
