import PyLean.Binary64.DtoaCore
import PyLean.Binary64.Props4

/-!
Proof of `EFormatDigitCount` (`pystrtod-e-format-digit-count`):
for every finite `x : F64` and `p : Nat` with `(p : Int) ≤ precisionMax`,
`'%.{p}e' % x` has exactly `p + 1` mantissa digits.
-/

namespace PyLean.Binary64

open F64 Bigint

/-! ## 1. Digit-buffer helpers (`bumpUp`, `stripTrailingZeros`) -/

private theorem isDigit_of_lt10 {q : Nat} (hq : q < 10) : isDigit (48 + q) = true := by
  unfold isDigit; simp only [Bool.and_eq_true, decide_eq_true_eq]; omega

private theorem isDigit_49 : isDigit 49 = true := by decide

private theorem isDigit_inc {d : Nat} (hd : isDigit d = true) (h57 : d ≠ 57) :
    isDigit (d + 1) = true := by
  unfold isDigit at hd ⊢; simp only [Bool.and_eq_true, decide_eq_true_eq] at hd ⊢; omega

theorem bumpUp_spec : ∀ (s : List Nat) (k : Int),
    (∀ d ∈ s, isDigit d = true) →
    1 ≤ (bumpUp s k).1.length ∧ (bumpUp s k).1.length ≤ max 1 s.length ∧
      ∀ d ∈ (bumpUp s k).1, isDigit d = true
  | [], k, _ => by
    simp only [bumpUp, List.length_cons, List.length_nil, Nat.le_refl, true_and]
    exact ⟨by decide, fun d hd => by simp at hd; subst hd; exact isDigit_49⟩
  | d :: ds, k, hdig => by
    have hd_ok : isDigit d = true := hdig d (by simp)
    have hds_ok : ∀ e ∈ ds, isDigit e = true := fun e he => hdig e (by simp [he])
    unfold bumpUp
    by_cases h57 : d = 57
    · simp only [h57, beq_self_eq_true, ↓reduceIte]
      cases ds with
      | nil =>
        simp only [List.length_cons, List.length_nil, Nat.max_self, Nat.le_refl, true_and]
        exact fun e he => by simp at he; subst he; exact isDigit_49
      | cons d2 ds2 =>
        have ih := bumpUp_spec (d2 :: ds2) k hds_ok
        simp only [List.length_cons] at ih ⊢
        exact ⟨ih.1, by omega, ih.2.2⟩
    · have hne : (d == 57) = false := by simp [h57]
      simp only [hne, Bool.false_eq_true, ↓reduceIte, List.length_cons]
      refine ⟨by omega, by omega, fun e he => ?_⟩
      simp only [List.mem_cons] at he
      rcases he with rfl | he'
      · exact isDigit_inc hd_ok h57
      · exact hds_ok e he'

theorem stripTrailingZeros_spec (s : List Nat)
    (hne : ∃ d ∈ s, d ≠ 48) (hdig : ∀ d ∈ s, isDigit d = true) :
    1 ≤ (stripTrailingZeros s).length ∧ (stripTrailingZeros s).length ≤ s.length ∧
      ∀ d ∈ stripTrailingZeros s, isDigit d = true := by
  unfold stripTrailingZeros
  induction s with
  | nil => rcases hne with ⟨_, h, _⟩; cases h
  | cons d ds ih =>
    simp only [List.dropWhile_cons]
    by_cases h48 : d = 48
    · simp only [h48, beq_self_eq_true, ↓reduceIte]
      have hne' : ∃ e ∈ ds, e ≠ 48 := by
        rcases hne with ⟨e, he, hn⟩
        simp only [List.mem_cons] at he
        rcases he with rfl | he'
        · exact absurd h48 hn
        · exact ⟨e, he', hn⟩
      have hd' : ∀ e ∈ ds, isDigit e = true := fun e he => hdig e (by simp [he])
      have r := ih hne' hd'
      simp only [List.length_cons]
      exact ⟨r.1, by omega, r.2.2⟩
    · simp only [show (d == 48) = false by simp [h48], Bool.false_eq_true, ↓reduceIte,
        List.length_cons]
      exact ⟨by omega, Nat.le_refl _, hdig⟩

/-! ## 2. Exact float bounds for `quickDigits` and `smallIntDigits` -/

private theorem le_one_sub_pw53_of_lt1 {u : F64}
    (hf : u.isFinite = true) (hlo : 0 ≤ u.toRat) (hhi : u.toRat < 1) :
    u.toRat ≤ 1 - pw (-53) := by
  by_cases hz : u.toRat = 0
  · rw [hz]
    have : pw (-53) ≤ 1 := by decide +kernel
    grind
  · have hs : u.sign = false := by
      cases hc : u.sign
      · rfl
      · exfalso
        rw [toRat_of_finite hf, hc, ite_eq_left rfl] at hlo hz
        have hnn : 0 ≤ (u.mant : Rat) * pw u.lsbExp :=
          Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
        grind
    by_cases hle12 : u.toRat ≤ pw (-1)
    · have : pw (-1) ≤ 1 - pw (-53) := by decide +kernel
      grind
    · have h12 : pw (-1) < u.toRat := by grind
      have hu_lsb : -53 ≤ u.lsbExp := by
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at h12
        have hm_lt : (u.mant : Rat) < pw 53 := by
          rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
          exact Rat.natCast_lt_natCast.2 (mant_lt _)
        have : pw (-1) < pw (53 + u.lsbExp) := by
          rw [pw_add]; exact rat_lt_of_lt_of_le h12 (Rat.le_of_lt (Rat.mul_lt_mul_of_pos_right hm_lt (pw_pos _)))
        refine Classical.byContradiction fun h => ?_
        have := pw_le (a := 53 + u.lsbExp) (b := -1) (by omega); grind
      obtain ⟨M, hM⟩ := grid_multiple (M := u.mant) hu_lsb
      have h1eq : (1 : Rat) = ((2 ^ 53 : Nat) : Rat) * pw (-53) := by
        rw [← pw_natCast, ← pw_add]; exact pw_zero.symm
      have hu_eq : u.toRat = (M : Rat) * pw (-53) := by
        rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hM]
      have hMlt : M < 2 ^ 53 := by
        rw [hu_eq, h1eq] at hhi
        exact Rat.natCast_lt_natCast.1 (rat_lt_of_mul_lt_mul_right' hhi (pw_pos _))
      have hMle : (M : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := by exact_mod_cast (by omega : M ≤ 2 ^ 53 - 1)
      have h2 : ((2 ^ 53 - 1 : Nat) : Rat) * pw (-53) = 1 - pw (-53) := by
        have : ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 53 : Nat) : Rat) := by
          exact_mod_cast (by decide : 2 ^ 53 - 1 + 1 = 2 ^ 53)
        grind
      have := Rat.mul_le_mul_of_nonneg_right hMle (Rat.le_of_lt (pw_pos (-53)))
      grind

private theorem ofRat_mul10_lt10 {q : Rat} (hlo : 0 ≤ q) (hhi : q ≤ 10 * (1 - pw (-53))) :
    (ofRat q).isFinite = true ∧ 0 ≤ (ofRat q).toRat ∧ (ofRat q).toRat < 10 := by
  have hlim : Rat.abs q < overflowLimit := by
    rw [abs_of_nonneg hlo]
    have hp4 := pw_le_overflowLimit (e := 4) (by decide)
    have h10p : (10 : Rat) ≤ pw 4 := by decide +kernel
    have := pw_pos (-53); grind
  have hfin : (ofRat q).isFinite = true := (ofRat_isFinite q).2 hlim
  have hge0 : 0 ≤ (ofRat q).toRat :=
    ofRat_ge_of_rep' ⟨0, 0, by decide, by decide, Or.inl (by simp)⟩ hlo hfin
  have h9_rep : Rep binary64 (10 - pw (-49)) := by
    refine ⟨10 * 2 ^ 49 - 1, -49, by decide, by decide, Or.inl ?_⟩
    have hsub : ((10 * 2 ^ 49 - 1 : Nat) : Rat) = ((10 * 2 ^ 49 : Nat) : Rat) - 1 := by
      have : ((10 * 2 ^ 49 - 1 : Nat) : Rat) + 1 = ((10 * 2 ^ 49 : Nat) : Rat) := by
        exact_mod_cast (by decide : 10 * 2 ^ 49 - 1 + 1 = 10 * 2 ^ 49)
      grind
    rw [hsub, Rat.natCast_mul, ← pw_natCast 49]
    have : pw 49 * pw (-49) = 1 := by rw [← pw_add]; exact pw_zero
    grind
  have hq_lt_mid : q < 10 - pw (-50) := by
    have : pw (-50) < 10 * pw (-53) := by decide +kernel
    grind
  have hlt10 : (ofRat q).toRat < 10 := by
    refine Classical.byContradiction fun hc => ?_
    have hge10 : 10 ≤ (ofRat q).toRat := by grind
    have hnear := ofRat_nearest_rep q hfin h9_rep
    have ha1 : Rat.abs (q - (ofRat q).toRat) = (ofRat q).toRat - q := by
      rw [abs_of_nonpos (by grind)]; grind
    have ha2 : Rat.abs (q - (10 - pw (-49))) ≤ 10 - pw (-50) - (10 - pw (-49)) ∨
        Rat.abs (q - (10 - pw (-49))) = (10 - pw (-49)) - q := by
      rw [abs_eq_ite]; split
      · right; grind
      · left; grind
    have h2 : pw (-49) = 2 * pw (-50) := by rw [show (-49 : Int) = (-50) + 1 by omega, pw_succ]
    rcases ha2 with hl | hr
    · rw [ha1] at hnear; grind
    · rw [ha1, hr] at hnear; grind
  exact ⟨hfin, hge0, hlt10⟩

private theorem mul10_lt10_of_lt1 {u1 : F64}
    (hf : u1.isFinite = true) (hlo : 0 ≤ u1.toRat) (hhi : u1.toRat < 1) :
    (F64.mul u1 (F64.ofInt 10)).isFinite = true ∧
      0 ≤ (F64.mul u1 (F64.ofInt 10)).toRat ∧
      (F64.mul u1 (F64.ofInt 10)).toRat < 10 := by
  obtain ⟨h10f, h10r⟩ := ofInt_small (n := 10) (by decide)
  rw [mul_of_finite hf h10f, h10r, show ((10 : Int) : Rat) = 10 by decide +kernel]
  have hle1 : u1.toRat ≤ 1 - pw (-53) := le_one_sub_pw53_of_lt1 hf hlo hhi
  by_cases hz : u1.toRat * (10 : Rat) = 0
  · rw [ite_eq_left hz, zero_toRat]
    exact ⟨zero_isFinite _, Rat.le_refl, by decide⟩
  · rw [ite_eq_right hz]
    exact ofRat_mul10_lt10 (Rat.mul_nonneg hlo (by decide)) (by grind)

private theorem truncInt_bounds_0_9 {u : F64}
    (hf : u.isFinite = true) (hlo : 0 ≤ u.toRat) (hhi : u.toRat < 10) :
    0 ≤ u.truncInt ∧ u.truncInt ≤ 9 ∧
      (u.truncInt : Rat) ≤ u.toRat ∧ u.toRat < (u.truncInt : Rat) + 1 := by
  have htr : u.truncInt = u.floorInt := truncInt_eq_floor_of_nonneg hf hlo
  rw [htr]
  have hfl : (u.floorInt : Rat) ≤ u.toRat ∧ u.toRat < (u.floorInt : Rat) + 1 :=
    ⟨Rat.floor_le u.toRat, rat_lt_floor_add_one u.toRat⟩
  have h0 : (0 : Int) ≤ u.floorInt := by
    refine Classical.byContradiction fun hc => ?_
    have : (u.floorInt : Rat) + 1 ≤ 0 := by exact_mod_cast (by omega : u.floorInt + 1 ≤ 0)
    grind
  have h9 : u.floorInt ≤ 9 := by
    refine Classical.byContradiction fun hc => ?_
    have : ((10 : Int) : Rat) ≤ (u.floorInt : Rat) := Rat.intCast_le_intCast.2 (by omega)
    rw [show ((10 : Int) : Rat) = 10 by decide +kernel] at this
    grind
  exact ⟨h0, h9, hfl.1, hfl.2⟩

private theorem sub_ofInt_in_01 {u : F64} {L : Int}
    (hf : u.isFinite = true) (hL0 : 0 ≤ L) (hL9 : L ≤ 9)
    (hlo : (L : Rat) ≤ u.toRat) (hhi : u.toRat < (L : Rat) + 1) :
    (F64.sub u (F64.ofInt L)).isFinite = true ∧
      0 ≤ (F64.sub u (F64.ofInt L)).toRat ∧ (F64.sub u (F64.ofInt L)).toRat < 1 := by
  obtain ⟨hLf, hLr⟩ := ofInt_small (n := L) (by omega)
  unfold F64.sub
  rw [add_of_finite hf (by rw [neg_isFinite]; exact hLf), toRat_neg, hLr]
  by_cases hz : u.toRat + -(L : Rat) = 0
  · rw [ite_eq_left hz, zero_toRat]
    exact ⟨zero_isFinite _, Rat.le_refl, by decide⟩
  · rw [ite_eq_right hz]
    have hdiff_lo : 0 ≤ u.toRat + -(L : Rat) := by grind
    have hdiff_hi : u.toRat + -(L : Rat) < 1 := by grind
    have hlim : Rat.abs (u.toRat + -(L : Rat)) < overflowLimit := by
      rw [abs_of_nonneg hdiff_lo]
      have hp4 := pw_le_overflowLimit (e := 4) (by decide)
      have h1p : (1 : Rat) ≤ pw 4 := by decide +kernel
      grind
    have hfin : (ofRat (u.toRat + -(L : Rat))).isFinite = true := (ofRat_isFinite _).2 hlim
    have hge0 : 0 ≤ (ofRat (u.toRat + -(L : Rat))).toRat :=
      ofRat_ge_of_rep' ⟨0, 0, by decide, by decide, Or.inl (by simp)⟩ hdiff_lo hfin
    have hlt1 : (ofRat (u.toRat + -(L : Rat))).toRat < 1 := by
      by_cases hL0' : L = 0
      · subst hL0'
        simp only [Rat.intCast_zero, Rat.neg_zero, Rat.add_zero, Rat.zero_add] at hdiff_lo hhi ⊢
        have hlim_u : Rat.abs u.toRat < overflowLimit := by
          rw [abs_of_nonneg hdiff_lo]
          have hp4 := pw_le_overflowLimit (e := 4) (by decide)
          have h1p : (1 : Rat) ≤ pw 4 := by decide +kernel
          grind
        rw [ofRat_exact (toRat_rep hf) hlim_u]
        exact hhi
      · have hs : u.sign = false := by
          cases hc : u.sign
          · rfl
          · exfalso
            rw [toRat_of_finite hf, hc, ite_eq_left rfl] at hlo
            have h1 : (1 : Rat) ≤ (L : Rat) := by
              have := Rat.intCast_le_intCast.2 (show (1 : Int) ≤ L by omega)
              rwa [show ((1 : Int) : Rat) = 1 from rfl] at this
            have hnn : 0 ≤ (u.mant : Rat) * pw u.lsbExp :=
              Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
            grind
        have hlsb : -52 ≤ u.lsbExp := by
          have h1 : (1 : Rat) ≤ u.toRat := by
            have : (1 : Rat) ≤ (L : Rat) := by
              have := Rat.intCast_le_intCast.2 (show (1 : Int) ≤ L by omega)
              rwa [show ((1 : Int) : Rat) = 1 from rfl] at this
            grind
          rw [toRat_of_finite hf, hs, ite_eq_right (by decide)] at h1
          have hm_lt : (u.mant : Rat) < pw 53 := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
            exact Rat.natCast_lt_natCast.2 (mant_lt _)
          have : pw 0 < pw (53 + u.lsbExp) := by
            rw [pw_zero, pw_add]; exact Classical.byContradiction fun hn => Rat.not_lt.2 (Rat.le_trans (Rat.not_lt.1 hn) h1) (Rat.mul_lt_mul_of_pos_right hm_lt (pw_pos _))
          refine Classical.byContradiction fun hc => ?_
          have := pw_le (a := 53 + u.lsbExp) (b := 0) (by omega); grind
        obtain ⟨M, hM⟩ := grid_multiple (M := u.mant) hlsb
        have hu_eq : u.toRat = (M : Rat) * pw (-52) := by
          rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hM]
        have hLeq : (L : Rat) = ((L.toNat * 2 ^ 52 : Nat) : Rat) * pw (-52) := by
          rw [Rat.natCast_mul, ← pw_natCast 52, Rat.mul_assoc, ← pw_add,
            show ((52 : Nat) : Int) + -52 = 0 by omega, pw_zero, Rat.mul_one,
            ← Rat.intCast_natCast, show (L.toNat : Int) = L by omega]
        have hsub_ge : L.toNat * 2 ^ 52 ≤ M := by
          rw [hu_eq, hLeq] at hlo
          exact Rat.natCast_le_natCast.1 (rat_le_of_mul_le_mul_right' hlo (pw_pos _))
        have hsub_lt : M - L.toNat * 2 ^ 52 < 2 ^ 52 := by
          have hhi' : (M : Rat) * pw (-52) < ((L.toNat * 2 ^ 52 + 2 ^ 52 : Nat) : Rat) * pw (-52) := by
            rw [Rat.natCast_add, ← pw_natCast 52, Rat.add_mul, ← pw_add]
            simpa [hu_eq, hLeq] using hhi
          have hlt' : M < L.toNat * 2 ^ 52 + 2 ^ 52 :=
            Rat.natCast_lt_natCast.1 (rat_lt_of_mul_lt_mul_right' hhi' (pw_pos _))
          omega
        have hrep : Rep binary64 (u.toRat + -(L : Rat)) := by
          refine ⟨M - L.toNat * 2 ^ 52, -52, Nat.lt_trans hsub_lt (by decide : 2 ^ 52 < 2 ^ 53),
            by decide, Or.inl ?_⟩
          have : ((M - L.toNat * 2 ^ 52 : Nat) : Rat) = (M : Rat) - ((L.toNat * 2 ^ 52 : Nat) : Rat) := by
            have : ((M - L.toNat * 2 ^ 52 : Nat) : Rat) + ((L.toNat * 2 ^ 52 : Nat) : Rat) = (M : Rat) := by
              exact_mod_cast Nat.sub_add_cancel hsub_ge
            grind
          rw [this, hu_eq, hLeq]; grind
        rw [ofRat_exact hrep hlim]; exact hdiff_hi
    exact ⟨hfin, hge0, hlt1⟩

/-! ## 3. Digit-count theorems for the three digit loops -/

theorem quickDigits_mode2_ok (eps : F64) : ∀ (fuel : Nat) (ilim : Int) (i : Nat)
    (u : F64) (s : List Nat) (k : Int) (s_out : List Nat) (k_out : Int),
    1 ≤ ilim → (i : Int) ≤ ilim → s.length + 1 = i →
    u.isFinite = true → 0 ≤ u.toRat → u.toRat < 10 →
    ((∃ d ∈ s, d ≠ 48) ∨ (s = [] ∧ 1 ≤ u.toRat)) →
    (∀ d ∈ s, isDigit d = true) →
    quickDigits eps fuel ilim i u s k = some (s_out, k_out) →
    1 ≤ s_out.length ∧ s_out.length ≤ ilim.toNat ∧ ∀ d ∈ s_out, isDigit d = true
  | 0, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, h => by cases h
  | fuel + 1, ilim0, i, u, s, k, s_out, k_out, hil, hile, hlen, huf, hlo, hhi, hnz, hdig, hcall => by
    unfold quickDigits at hcall
    obtain ⟨hL0, hL9, hLlo, hLhi⟩ := truncInt_bounds_0_9 huf hlo hhi
    have hLdig : isDigit (48 + u.truncInt.toNat) = true := isDigit_of_lt10 (by omega)
    let s' := (48 + u.truncInt.toNat) :: s
    have hs'_dig : ∀ d ∈ s', isDigit d = true := by
      intro d hd; simp only [s', List.mem_cons] at hd
      rcases hd with rfl | hd'
      · exact hLdig
      · exact hdig d hd'
    have hs'_nz : ∃ d ∈ s', d ≠ 48 := by
      rcases hnz with ⟨d, hd, hne⟩ | ⟨rfl, hge1⟩
      · exact ⟨d, by simp [s', hd], hne⟩
      · have hLge1 : 1 ≤ u.truncInt := by
          refine Classical.byContradiction fun hc => ?_
          have : (u.truncInt : Rat) + 1 ≤ 1 := by exact_mod_cast (by omega : u.truncInt + 1 ≤ 1)
          grind
        exact ⟨48 + u.truncInt.toNat, by simp [s'], by omega⟩
    have hs'_len : s'.length = i := by simp [s', hlen]
    have hs'_pos : s' ≠ [] := by simp [s']
    obtain ⟨hu1f, hu1lo, hu1hi⟩ := sub_ofInt_in_01 huf hL0 hL9 hLlo hLhi
    let u1 := F64.sub u (F64.ofInt u.truncInt)
    let ilim := if u1.isZero then (i : Int) else ilim0
    change (if (i : Int) == ilim then
        if F64.gt u1 (F64.add dHalf eps) then some (bumpUp s' k)
        else if F64.lt u1 (F64.sub dHalf eps) then some (stripTrailingZeros s', k)
        else none
      else quickDigits eps fuel ilim (i + 1) (F64.mul u1 (F64.ofInt 10)) s' k) = some (s_out, k_out) at hcall
    by_cases hdone : (i : Int) = ilim
    · simp only [show ((i : Int) == ilim) = true by simp [hdone], ↓reduceIte] at hcall
      by_cases hgt : F64.gt u1 (F64.add dHalf eps) = true
      · simp only [hgt, ↓reduceIte] at hcall
        injection hcall with heq
        have h1 : s_out = (bumpUp s' k).1 := (congrArg Prod.fst heq).symm
        rw [h1]
        have hb := bumpUp_spec s' k hs'_dig
        have : max 1 s'.length = i := by omega
        exact ⟨hb.1, by omega, hb.2.2⟩
      · simp only [Bool.eq_false_iff.2 hgt, Bool.false_eq_true, ↓reduceIte] at hcall
        by_cases hlt : F64.lt u1 (F64.sub dHalf eps) = true
        · simp only [hlt, ↓reduceIte] at hcall
          injection hcall with heq
          have h1 : s_out = stripTrailingZeros s' := (congrArg Prod.fst heq).symm
          rw [h1]
          have hst := stripTrailingZeros_spec s' hs'_nz hs'_dig
          exact ⟨hst.1, by omega, hst.2.2⟩
        · simp only [Bool.eq_false_iff.2 hlt, Bool.false_eq_true, ↓reduceIte] at hcall
          cases hcall
    · simp only [show ((i : Int) == ilim) = false by simp [hdone], Bool.false_eq_true, ↓reduceIte] at hcall
      have hne_z : u1.isZero = false := by
        cases hc : u1.isZero
        · rfl
        · exfalso; apply hdone; dsimp [ilim]; simp [hc]
      have hilt : (i : Int) < ilim0 := by
        dsimp [ilim] at hdone; simp only [hne_z, Bool.false_eq_true, ↓reduceIte] at hdone; omega
      have hilim_eq : ilim = ilim0 := by dsimp [ilim]; simp [hne_z]
      rw [hilim_eq] at hcall
      obtain ⟨h10f, h10lo, h10hi⟩ := mul10_lt10_of_lt1 hu1f hu1lo hu1hi
      exact quickDigits_mode2_ok eps fuel ilim0 (i + 1) (F64.mul u1 (F64.ofInt 10)) s' k s_out k_out
        hil (by omega) (by omega) h10f h10lo h10hi (Or.inl hs'_nz) hs'_dig hcall

theorem smallIntDigits_mode2_ok (k : Nat) (hk : k ≤ 14) :
    ∀ (fuel : Nat) (ilim : Int) (i : Nat) (u : F64) (m t : Nat) (s : List Nat) (k0 : Int),
    1 ≤ ilim → (i : Int) ≤ ilim → s.length + 1 = i →
    u.isFinite = true → u.toRat = (m : Rat) → m < 10 * 10 ^ k →
    10 ^ k ∣ 10 ^ t * m → t < fuel →
    ((∃ d ∈ s, d ≠ 48) ∨ (s = [] ∧ 10 ^ k ≤ m)) →
    (∀ d ∈ s, isDigit d = true) →
    1 ≤ (smallIntDigits (tens k) ilim fuel i u s k0).1.length ∧
      (smallIntDigits (tens k) ilim fuel i u s k0).1.length ≤ ilim.toNat ∧
      ∀ d ∈ (smallIntDigits (tens k) ilim fuel i u s k0).1, isDigit d = true
  | 0, _, _, _, _, _, _, _, _, _, _, _, _, _, _, htf, _, _ => by omega
  | fuel + 1, ilim, i, u, m, t, s, k0, hil, hile, hlen, huf, hur, hmlt, hdvd, htf, hnz, hdig => by
    unfold smallIntDigits
    obtain ⟨hten_f, htr⟩ := tens_exact k (by omega)
    have htp : 0 < 10 ^ k := Nat.pow_pos (by decide)
    have htz : (tens k).isZero = false := by
      cases hc : (tens k).isZero
      · rfl
      · exfalso; rw [toRat_of_isZero hc] at htr
        have := natCast_pos' htp; grind
    have hdiv_r : u.toRat / (tens k).toRat = (m : Rat) / ((10 ^ k : Nat) : Rat) := by
      rw [hur, htr]
    let q := m / 10 ^ k
    let r := m % 10 ^ k
    have hdm : 10 ^ k * q + r = m := Nat.div_add_mod m (10 ^ k)
    have hrm : r < 10 ^ k := Nat.mod_lt m htp
    have hq_lt : q < 10 := Nat.div_lt_of_lt_mul (by rwa [Nat.mul_comm])
    have hq_lo : (q : Rat) ≤ (m : Rat) / ((10 ^ k : Nat) : Rat) := by
      rw [rat_le_div_iff (natCast_pos' htp)]
      exact_mod_cast (by have := Nat.mul_comm q (10 ^ k); omega : q * 10 ^ k ≤ m)
    have hq_hi : (m : Rat) / ((10 ^ k : Nat) : Rat) ≤ ((q + 1 : Nat) : Rat) - mkRat 1 (10 ^ 14) := by
      have h1 : (m : Rat) / ((10 ^ k : Nat) : Rat) ≤ ((q + 1 : Nat) : Rat) - (((10 ^ k : Nat) : Rat))⁻¹ := by
        rw [rat_div_le_iff (natCast_pos' htp)]
        have : (((q + 1 : Nat) : Rat) - (((10 ^ k : Nat) : Rat))⁻¹) * ((10 ^ k : Nat) : Rat) =
            (((q + 1) * 10 ^ k : Nat) : Rat) - 1 := by
          rw [Rat.natCast_mul, Rat.sub_eq_add_neg, Rat.add_mul, Rat.neg_mul, Rat.inv_mul_cancel _ (Rat.ne_of_gt (natCast_pos' htp)), ← Rat.sub_eq_add_neg]
        rw [this]
        have : m + 1 ≤ (q + 1) * 10 ^ k := by rw [Nat.add_mul, Nat.one_mul]; have := Nat.mul_comm q (10 ^ k); omega
        have : (m : Rat) + 1 ≤ (((q + 1) * 10 ^ k : Nat) : Rat) := by exact_mod_cast this
        grind
      have hinv_le : mkRat 1 (10 ^ 14) ≤ (((10 ^ k : Nat) : Rat))⁻¹ := by
        rw [Rat.mkRat_eq_div, Rat.div_def, show ((1 : Int) : Rat) = 1 from rfl, Rat.one_mul]
        exact rat_inv_le_of_le (natCast_pos' htp) (by exact_mod_cast Nat.pow_le_pow_right (by decide) hk)
      grind
    have hdiv_trunc : (F64.div u (tens k)).truncInt = (q : Int) := by
      rw [div_of_finite huf hten_f htz, hdiv_r]
      by_cases hm0 : m = 0
      · have hqz : q = 0 := by dsimp [q]; rw [hm0]; simp
        rw [hm0, show ((0 : Nat) : Rat) = 0 from rfl, Rat.div_def, Rat.zero_mul, ite_eq_left rfl, hqz,
          truncInt_eq_floor_of_nonneg (zero_isFinite _) (by rw [zero_toRat]; exact Rat.le_refl)]
        unfold F64.floorInt; rw [zero_toRat]; decide +kernel
      · have hmp : 0 < (m : Rat) / ((10 ^ k : Nat) : Rat) :=
          rat_div_pos (natCast_pos' (Nat.pos_of_ne_zero hm0)) (natCast_pos' htp)
        rw [ite_eq_right (Rat.ne_of_gt hmp)]
        have hlim : Rat.abs ((m : Rat) / ((10 ^ k : Nat) : Rat)) < overflowLimit := by
          rw [abs_of_nonneg (Rat.le_of_lt hmp)]
          have hp4 := pw_le_overflowLimit (e := 4) (by decide)
          have h10p : (10 : Rat) ≤ pw 4 := by decide +kernel
          have : (m : Rat) / ((10 ^ k : Nat) : Rat) < 10 := by
            rw [Rat.div_lt_iff (natCast_pos' htp)]; exact_mod_cast hmlt
          grind
        have hfin_d : (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).isFinite = true := (ofRat_isFinite _).2 hlim
        have hq_rep : Rep binary64 (q : Rat) :=
          ⟨q, 0, Nat.lt_trans hq_lt (by decide : 10 < 2 ^ binary64.p), by decide, Or.inl (by simp)⟩
        have hge_q : (q : Rat) ≤ (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat :=
          ofRat_ge_of_rep' hq_rep hq_lo hfin_d
        have hlt_q1 : (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat < (q : Rat) + 1 := by
          have herr : Rat.abs ((ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat - (m : Rat) / ((10 ^ k : Nat) : Rat)) ≤
              10 * pw (-53) := by
            by_cases hn : pw (-1022) ≤ (m : Rat) / ((10 ^ k : Nat) : Rat)
            · have ha := (ofRat_err_rel (by rwa [abs_of_nonneg (Rat.le_of_lt hmp)]) hlim).2
              rw [abs_of_nonneg (Rat.le_of_lt hmp)] at ha
              have hlt10 : (m : Rat) / ((10 ^ k : Nat) : Rat) < 10 := by
                rw [Rat.div_lt_iff (natCast_pos' htp)]; exact_mod_cast hmlt
              have := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hlt10) (Rat.le_of_lt (pw_pos (-53)))
              grind
            · have ha := (ofRat_err_subnormal (Rat.le_of_lt hmp) (by grind)).2
              have : pw (-1075) ≤ 10 * pw (-53) := by decide +kernel
              grind
          have hgap_c : 10 * pw (-53) < mkRat 1 (10 ^ 14) := by decide +kernel
          rw [abs_eq_ite] at herr; split at herr <;> grind
        have htr_e : (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).truncInt =
            (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt :=
          truncInt_eq_floor_of_nonneg hfin_d (Rat.le_trans (Rat.natCast_nonneg (a := q)) hge_q)
        rw [htr_e]
        have hfl : ((ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt : Rat) ≤
              (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat ∧
            (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat <
              ((ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt : Rat) + 1 :=
          ⟨Rat.floor_le (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat,
           rat_lt_floor_add_one (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).toRat⟩
        have h1 : (q : Int) ≤ (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt := by
          refine Classical.byContradiction fun hc => ?_
          have := Rat.intCast_le_intCast.2 (show (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt + 1 ≤ (q : Int) by omega)
          rw [Rat.intCast_add, Rat.intCast_natCast, show ((1 : Int) : Rat) = 1 from rfl] at this; grind
        have h2 : (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt ≤ (q : Int) := by
          refine Classical.byContradiction fun hc => ?_
          have := Rat.intCast_le_intCast.2 (show (q : Int) + 1 ≤ (ofRat ((m : Rat) / ((10 ^ k : Nat) : Rat))).floorInt by omega)
          rw [Rat.intCast_add, Rat.intCast_natCast, show ((1 : Int) : Rat) = 1 from rfl] at this; grind
        omega
    have hLdig : isDigit (48 + q) = true := isDigit_of_lt10 hq_lt
    let s' := (48 + q) :: s
    have hs'_dig : ∀ d ∈ s', isDigit d = true := by
      intro d hd; simp only [s', List.mem_cons] at hd
      rcases hd with rfl | hd'
      · exact hLdig
      · exact hdig d hd'
    have hs'_nz : ∃ d ∈ s', d ≠ 48 := by
      rcases hnz with ⟨d, hd, hne⟩ | ⟨rfl, hge⟩
      · exact ⟨d, by simp [s', hd], hne⟩
      · have : 1 ≤ q := Nat.div_pos hge htp
        exact ⟨48 + q, by simp [s'], by omega⟩
    have hs'_len : s'.length = i := by simp [s', hlen]
    have hs'_pos : s' ≠ [] := by simp [s']
    have hq_nat : ((q : Int).toNat) = q := Int.toNat_natCast q
    -- Compute u1 exactly: u1 = r
    have hu1_spec : (F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))).isFinite = true ∧
        (F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))).toRat = (r : Rat) := by
      obtain ⟨hqf, hqr⟩ := ofInt_small (n := (q : Int)) (by omega)
      rw [Rat.intCast_natCast] at hqr
      have hqt_eq : (F64.mul (F64.ofInt (q : Int)) (tens k)).isFinite = true ∧
          (F64.mul (F64.ofInt (q : Int)) (tens k)).toRat = ((q * 10 ^ k : Nat) : Rat) := by
        rw [mul_of_finite hqf hten_f, hqr, htr]
        by_cases hqz : (q : Rat) * ((10 ^ k : Nat) : Rat) = 0
        · rw [ite_eq_left hqz, zero_toRat]
          exact ⟨zero_isFinite _, by rw [Rat.natCast_mul]; exact hqz.symm⟩
        · rw [ite_eq_right hqz]
          have hlt53 : q * 10 ^ k < 2 ^ 53 := by
            have : q * 10 ^ k < 10 * 10 ^ 14 := by
              have h1 : 10 ^ k ≤ 10 ^ 14 := Nat.pow_le_pow_right (by decide) hk
              have h2 : q * 10 ^ k ≤ 9 * 10 ^ k := Nat.mul_le_mul_right _ (by omega)
              omega
            exact Nat.lt_trans this (by decide : 10 * 10 ^ 14 < 2 ^ 53)
          have hrep : Rep binary64 ((q * 10 ^ k : Nat) : Rat) :=
            ⟨q * 10 ^ k, 0, hlt53, by decide, Or.inl (by simp)⟩
          have hlim : Rat.abs ((q * 10 ^ k : Nat) : Rat) < overflowLimit := by
            rw [abs_of_nonneg Rat.natCast_nonneg]
            have : ((q * 10 ^ k : Nat) : Rat) ≤ pw 53 := by
              rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact_mod_cast Nat.le_of_lt hlt53
            have hp53 := pw_le_overflowLimit (e := 53) (by decide)
            grind
          rw [← Rat.natCast_mul]
          exact ⟨(ofRat_isFinite _).2 hlim, ofRat_exact hrep hlim⟩
      unfold F64.sub
      rw [add_of_finite huf (by rw [neg_isFinite]; exact hqt_eq.1), toRat_neg, hqt_eq.2, hur]
      have hdiff : (m : Rat) + -((q * 10 ^ k : Nat) : Rat) = (r : Rat) := by
        have : r + q * 10 ^ k = m := by have := Nat.mul_comm q (10 ^ k); omega
        have : (r : Rat) + ((q * 10 ^ k : Nat) : Rat) = (m : Rat) := by exact_mod_cast this
        grind
      rw [hdiff]
      by_cases hrz : (r : Rat) = 0
      · rw [ite_eq_left hrz, zero_toRat]; exact ⟨zero_isFinite _, hrz.symm⟩
      · rw [ite_eq_right hrz]
        have hrlt53 : r < 2 ^ 53 := by
          have : 10 ^ k ≤ 10 ^ 14 := Nat.pow_le_pow_right (by decide) hk
          exact Nat.lt_trans hrm (Nat.lt_of_le_of_lt this (by decide : 10 ^ 14 < 2 ^ 53))
        have hrep : Rep binary64 (r : Rat) :=
          ⟨r, 0, hrlt53, by decide, Or.inl (by simp)⟩
        have hlim : Rat.abs (r : Rat) < overflowLimit := by
          rw [abs_of_nonneg Rat.natCast_nonneg]
          have : (r : Rat) ≤ pw 53 := by
            rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact_mod_cast Nat.le_of_lt hrlt53
          have hp53 := pw_le_overflowLimit (e := 53) (by decide)
          grind
        exact ⟨(ofRat_isFinite _).2 hlim, ofRat_exact hrep hlim⟩
    simp only [hdiv_trunc, hq_nat]
    by_cases hrz : r = 0
    · have hu1z : (F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))).isZero = true :=
        (isZero_iff_toRat hu1_spec.1).2 (by rw [hu1_spec.2, hrz]; rfl)
      simp only [hu1z, ↓reduceIte, List.length_cons]
      exact ⟨by omega, by omega, hs'_dig⟩
    · have hu1nz : (F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))).isZero = false := by
        cases hc : (F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))).isZero
        · rfl
        · exfalso; rw [toRat_of_isZero hc] at hu1_spec
          have := natCast_pos' (Nat.pos_of_ne_zero hrz); grind
      simp only [hu1nz, Bool.false_eq_true, ↓reduceIte]
      by_cases hdone : (i : Int) = ilim
      · simp only [show ((i : Int) == ilim) = true by simp [hdone], ↓reduceIte]
        split
        · have hb := bumpUp_spec s' k0 hs'_dig
          have hmx : max 1 s'.length = i := by omega
          change 1 ≤ (bumpUp s' k0).1.length ∧ (bumpUp s' k0).1.length ≤ ilim.toNat ∧
            ∀ d ∈ (bumpUp s' k0).1, isDigit d = true
          exact ⟨hb.1, by omega, hb.2.2⟩
        · have hst := stripTrailingZeros_spec s' hs'_nz hs'_dig
          change 1 ≤ (stripTrailingZeros s').length ∧ (stripTrailingZeros s').length ≤ ilim.toNat ∧
            ∀ d ∈ stripTrailingZeros s', isDigit d = true
          exact ⟨hst.1, by omega, hst.2.2⟩
      · simp only [show ((i : Int) == ilim) = false by simp [hdone], Bool.false_eq_true, ↓reduceIte]
        have hm'_eq : (F64.mul (F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))) (F64.ofInt 10)).isFinite = true ∧
            (F64.mul (F64.sub u (F64.mul (F64.ofInt (q : Int)) (tens k))) (F64.ofInt 10)).toRat = ((r * 10 : Nat) : Rat) := by
          obtain ⟨h10f, h10r⟩ := ofInt_small (n := 10) (by decide)
          rw [mul_of_finite hu1_spec.1 h10f, hu1_spec.2, h10r, show ((10 : Int) : Rat) = 10 by decide +kernel]
          have hne : (r : Rat) * (10 : Rat) ≠ 0 := Rat.ne_of_gt (Rat.mul_pos (natCast_pos' (Nat.pos_of_ne_zero hrz)) (by decide))
          rw [ite_eq_right hne, show (10 : Rat) = ((10 : Nat) : Rat) from rfl, ← Rat.natCast_mul]
          have hlt53 : r * 10 < 2 ^ 53 := by
            have : 10 ^ k ≤ 10 ^ 14 := Nat.pow_le_pow_right (by decide) hk
            exact Nat.lt_of_lt_of_le (by omega : r * 10 < 10 ^ 14 * 10) (by decide : 10 ^ 14 * 10 ≤ 2 ^ 53)
          have hrep : Rep binary64 ((r * 10 : Nat) : Rat) :=
            ⟨r * 10, 0, hlt53, by decide, Or.inl (by simp)⟩
          have hlim : Rat.abs ((r * 10 : Nat) : Rat) < overflowLimit := by
            rw [abs_of_nonneg Rat.natCast_nonneg]
            have : ((r * 10 : Nat) : Rat) ≤ pw 53 := by
              rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact_mod_cast Nat.le_of_lt hlt53
            have hp53 := pw_le_overflowLimit (e := 53) (by decide)
            grind
          exact ⟨(ofRat_isFinite _).2 hlim, ofRat_exact hrep hlim⟩
        have ht_pos : 0 < t := by
          refine Classical.byContradiction fun hc => ?_
          have ht0 : t = 0 := by omega
          subst ht0
          simp only [Nat.pow_zero, Nat.one_mul] at hdvd
          have h1 : 10 ^ k ∣ r := by
            have : m - q * 10 ^ k = r := by rw [Nat.mul_comm q]; omega
            rw [← this]; exact Nat.dvd_sub hdvd ⟨q, by rw [Nat.mul_comm]⟩
          exact hrz (Nat.eq_zero_of_dvd_of_lt h1 hrm)
        have hdvd' : 10 ^ k ∣ 10 ^ (t - 1) * (r * 10) := by
          have hpow : 10 ^ t = 10 ^ (t - 1) * 10 := by
            have := Nat.pow_succ 10 (t - 1)
            rw [Nat.succ_eq_add_one, Nat.sub_add_cancel ht_pos] at this
            exact this
          have heq : 10 ^ t * m = 10 ^ t * (q * 10 ^ k) + 10 ^ (t - 1) * (r * 10) := by
            have : m = 10 ^ k * q + r := hdm.symm
            rw [this, Nat.mul_add]; congr 1
            · rw [Nat.mul_comm q]
            · rw [hpow, Nat.mul_assoc, Nat.mul_comm 10 r]
          have hd1 : 10 ^ k ∣ 10 ^ t * (q * 10 ^ k) :=
            ⟨10 ^ t * q, by rw [Nat.mul_comm (10 ^ k) (10 ^ t * q), Nat.mul_assoc]⟩
          have : 10 ^ t * m - 10 ^ t * (q * 10 ^ k) = 10 ^ (t - 1) * (r * 10) := by omega
          rw [← this]; exact Nat.dvd_sub hdvd hd1
        exact smallIntDigits_mode2_ok k hk fuel ilim (i + 1) _ (r * 10) (t - 1) s' k0
          hil (by omega) (by omega) hm'_eq.1 hm'_eq.2 (by omega) hdvd' (by omega) (Or.inl hs'_nz) hs'_dig

private theorem bigint_isZero_of_val_zero {b : Bigint} (hb : Normal b) (hz : b.val = 0) :
    b.isZero = true := by
  have hw1 : b.wds = 1 := by
    have hpos : 0 < b.wds := List.length_pos_iff.2 hb.ne
    rcases hb.top with h1 | htop
    · exact h1
    · exfalso
      have hge := (limbsVal_lt_top_succ b.x hb.limbs hb.ne).2
      change b.top * 2 ^ (32 * (b.x.length - 1)) ≤ b.val at hge
      have hmul : 0 < b.top * 2 ^ (32 * (b.x.length - 1)) := Nat.mul_pos (Nat.pos_of_ne_zero htop) (Nat.two_pow_pos _)
      omega
  cases hx : b.x with
  | nil => exact absurd hx hb.ne
  | cons d ds =>
    have hds : ds = [] := by
      have : (d :: ds).length = 1 := by simpa [Bigint.wds, hx] using hw1
      cases ds with | nil => rfl | cons _ _ => simp at this
    subst hds
    have hd0 : d = 0 := by
      unfold Bigint.val at hz; rw [hx] at hz; simpa [limbsVal] using hz
    subst hd0
    simp [Bigint.isZero, Bigint.x0, Bigint.wds, hx]

theorem fixedDigits_mode2_ok (S : Bigint) (hSn : Normal S)
    (hSlo : 2 ^ 27 ≤ S.top) (hShi : S.top < 2 ^ 28) :
    ∀ (fuel : Nat) (ilim : Int) (i : Nat) (b : Bigint) (t : Nat) (s : List Nat) (k : Int),
    1 ≤ ilim → (i : Int) ≤ ilim → s.length + 1 = i →
    Normal b → b.val < 10 * S.val → S.val ∣ 10 ^ t * b.val → t < fuel →
    ((∃ d ∈ s, d ≠ 48) ∨ (s = [] ∧ S.val ≤ b.val)) →
    (∀ d ∈ s, isDigit d = true) →
    ∃ r, fixedDigits S ilim fuel i b s k = some r ∧
      1 ≤ r.1.length ∧ r.1.length ≤ ilim.toNat ∧ ∀ d ∈ r.1, isDigit d = true
  | 0, _, _, _, _, _, _, _, _, _, _, _, _, htf, _, _ => by omega
  | fuel + 1, ilim, i, b, t, s, k, hil, hile, hlen, hbn, hblt, hdvd, htf, hnz, hdig => by
    unfold fixedDigits
    obtain ⟨hval_eq, hrem_lt, hq_lt, hrem_n⟩ := quorem_normal hbn hSn hblt hSlo hShi
    let q := (quorem b S).1
    let b1 := (quorem b S).2
    have hqdig : isDigit (q + 48) = true := by rw [Nat.add_comm]; exact isDigit_of_lt10 hq_lt
    let s' := (q + 48) :: s
    have hs'_dig : ∀ d ∈ s', isDigit d = true := by
      intro d hd; simp only [s', List.mem_cons] at hd
      rcases hd with rfl | hd'
      · exact hqdig
      · exact hdig d hd'
    have hS_pos : 0 < S.val := by
      have hge := (limbsVal_lt_top_succ S.x hSn.limbs hSn.ne).2
      change S.top * 2 ^ (32 * (S.x.length - 1)) ≤ S.val at hge
      have := Nat.mul_pos (by omega : 0 < S.top) (Nat.two_pow_pos (32 * (S.x.length - 1)))
      omega
    have hs'_nz : ∃ d ∈ s', d ≠ 48 := by
      rcases hnz with ⟨d, hd, hne⟩ | ⟨rfl, hge⟩
      · exact ⟨d, by simp [s', hd], hne⟩
      · have hq1 : 1 ≤ q := by
          refine Classical.byContradiction fun hc => ?_
          have hq0 : q = 0 := by omega
          dsimp only [q] at hq0
          rw [hq0, Nat.zero_mul, Nat.zero_add] at hval_eq
          omega
        exact ⟨q + 48, by simp [s'], by omega⟩
    have hs'_len : s'.length = i := by simp [s', hlen]
    have hs'_pos : s' ≠ [] := by simp [s']
    by_cases hb1z : b1.val = 0
    · have hz_b : b1.isZero = true := bigint_isZero_of_val_zero hrem_n hb1z
      refine ⟨(s', k), ?_, ?_, ?_, hs'_dig⟩
      · simp [hz_b, s', b1, q]
      · change 1 ≤ s'.length; omega
      · change s'.length ≤ ilim.toNat; omega
    · have hnz_b : b1.isZero = false := by
        cases hc : b1.isZero
        · rfl
        · exfalso
          simp only [Bigint.isZero, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
          cases hx : b1.x with
          | nil => exact hrem_n.ne hx
          | cons d ds =>
            have hds : ds = [] := by
              have : (d :: ds).length ≤ 1 := by simpa [Bigint.wds, hx] using hc.2
              cases ds with | nil => rfl | cons _ _ => simp at this
            subst hds
            have hd0 : d = 0 := by simpa [Bigint.x0, hx] using hc.1
            subst hd0
            exact hb1z (by unfold Bigint.val; rw [hx]; simp [limbsVal])
      have hnz_b' : (quorem b S).2.isZero = false := hnz_b
      by_cases hdone : ilim ≤ (i : Int)
      · simp only [hnz_b', Bool.false_eq_true, ↓reduceIte, hdone]
        split
        · have hb := bumpUp_spec s' k hs'_dig
          have hmx : max 1 s'.length = i := by omega
          exact ⟨bumpUp s' k, rfl, hb.1, by omega, hb.2.2⟩
        · have hst := stripTrailingZeros_spec s' hs'_nz hs'_dig
          exact ⟨(stripTrailingZeros s', k), rfl, hst.1, by change (stripTrailingZeros s').length ≤ ilim.toNat; omega, hst.2.2⟩
      · have ht_pos : 0 < t := by
          refine Classical.byContradiction fun hc => ?_
          have ht0 : t = 0 := by omega
          subst ht0
          simp only [Nat.pow_zero, Nat.one_mul] at hdvd
          have h1 : S.val ∣ b1.val := by
            have : b.val - q * S.val = b1.val := by dsimp only [q, b1]; omega
            rw [← this]; exact Nat.dvd_sub hdvd ⟨q, by rw [Nat.mul_comm]⟩
          exact hb1z (Nat.eq_zero_of_dvd_of_lt h1 hrem_lt)
        have hnext_n : Normal (multadd b1 10 0) :=
          multadd_normal hrem_n (m := 10) (a := 0) (by decide) (by decide) (by decide)
        have hnext_v : (multadd b1 10 0).val = b1.val * 10 := by
          rw [multadd_val, Nat.add_zero]
        have hdvd' : S.val ∣ 10 ^ (t - 1) * (multadd b1 10 0).val := by
          rw [hnext_v]
          have h1 : 10 ^ t * b.val = 10 ^ t * (q * S.val) + 10 ^ (t - 1) * (b1.val * 10) := by
            have hpow : 10 ^ t = 10 ^ (t - 1) * 10 := by
              have := Nat.pow_succ 10 (t - 1)
              rw [Nat.succ_eq_add_one, Nat.sub_add_cancel ht_pos] at this
              exact this
            rw [hval_eq, Nat.mul_add]
            congr 1
            rw [hpow, Nat.mul_assoc, Nat.mul_comm 10 b1.val]
          have hd1 : S.val ∣ 10 ^ t * (q * S.val) :=
            ⟨10 ^ t * q, by rw [Nat.mul_comm S.val (10 ^ t * q), Nat.mul_assoc]⟩
          have hsub : 10 ^ t * b.val - 10 ^ t * (q * S.val) = 10 ^ (t - 1) * (b1.val * 10) := by omega
          rw [← hsub]; exact Nat.dvd_sub hdvd hd1
        have hnext_lt : (multadd b1 10 0).val < 10 * S.val := by
          rw [hnext_v, Nat.mul_comm 10 S.val]
          exact Nat.mul_lt_mul_of_pos_right hrem_lt (by decide)
        have hcall := fixedDigits_mode2_ok S hSn hSlo hShi fuel ilim (i + 1) (multadd b1 10 0) (t - 1) s' k
          hil (by omega) (by omega) hnext_n hnext_lt hdvd' (by omega) (Or.inl hs'_nz) hs'_dig
        simpa [hnz_b', hdone, s', b1, q] using hcall

/-! ## 4. Combining all 4 `_Py_dg_dtoa` mode-2 paths -/

private theorem nat_and_pow_eq_zero_of_lt {a k : Nat} (h : a < 2 ^ k) : a &&& 2 ^ k = 0 := by
  apply Nat.eq_of_testBit_eq
  intro i
  simp only [Nat.testBit_and, Nat.testBit_two_pow, Nat.zero_testBit]
  by_cases hi : k = i
  · subst hi; simp [Nat.testBit_lt_two_pow h]
  · simp [hi]

private theorem exp_mask_extract (be hi : Nat) (hbe : be < 2048) (hhi : hi < 2 ^ 20) :
    ((be * 2 ^ 20 + hi) &&& (2047 * 2 ^ 20)) / 2 ^ 20 = be := by
  have heq : (be * 2 ^ 20 + hi) &&& (2047 * 2 ^ 20) = be * 2 ^ 20 := by
    apply Nat.eq_of_testBit_eq
    intro i
    simp only [Nat.testBit_and, show be * 2 ^ 20 + hi = hi + be * 2 ^ 20 by omega]
    by_cases hlt : i < 20
    · have h2 : (2047 * 2 ^ 20).testBit i = false := by
        rw [show 2047 * 2 ^ 20 = 2047 <<< 20 from by rw [Nat.shiftLeft_eq], Nat.testBit_shiftLeft]
        simp [show ¬ 20 ≤ i by omega]
      have h3 : (be * 2 ^ 20).testBit i = false := by
        rw [show be * 2 ^ 20 = be <<< 20 from by rw [Nat.shiftLeft_eq], Nat.testBit_shiftLeft]
        simp [show ¬ 20 ≤ i by omega]
      rw [h2, h3, Bool.and_false]
    · have hge : 20 ≤ i := by omega
      have h1 : (hi + be * 2 ^ 20).testBit i = be.testBit (i - 20) := by
        rw [show hi + be * 2 ^ 20 = (be <<< 20) ||| hi from by
              rw [Nat.shiftLeft_eq, Nat.add_comm hi (be * 2 ^ 20), Nat.mul_comm be (2 ^ 20), Nat.two_pow_add_eq_or_of_lt hhi, Nat.mul_comm (2 ^ 20) be],
            Nat.testBit_or, Nat.testBit_shiftLeft, Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hhi (Nat.pow_le_pow_right (by decide) hge))]
        simp [hge]
      have h2 : (2047 * 2 ^ 20).testBit i = (2047 : Nat).testBit (i - 20) := by
        rw [show 2047 * 2 ^ 20 = 2047 <<< 20 from by rw [Nat.shiftLeft_eq], Nat.testBit_shiftLeft]
        simp [hge]
      have h3 : (be * 2 ^ 20).testBit i = be.testBit (i - 20) := by
        rw [show be * 2 ^ 20 = be <<< 20 from by rw [Nat.shiftLeft_eq], Nat.testBit_shiftLeft]
        simp [hge]
      rw [h1, h2, h3]
      by_cases h11 : i - 20 < 11
      · have : (2047 : Nat).testBit (i - 20) = true := by
          rw [show (2047 : Nat) = 2 ^ 11 - 1 by decide, Nat.testBit_two_pow_sub_one]; simp [h11]
        rw [this, Bool.and_true]
      · have hzero : be.testBit (i - 20) = false :=
          Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le (show be < 2 ^ 11 from hbe) (Nat.pow_le_pow_right (by decide : 0 < 2) (show 11 ≤ i - 20 by omega)))
        rw [hzero, Bool.false_and]
  rw [heq, Nat.mul_div_cancel _ (by decide)]

private theorem dtoa_mode2_big_ok {u : F64} {sign : Bool} {n : Nat}
    {b0 : Bigint} {be : Int} {bbits : Nat} {i1 : Int} {denorm : Bool} {k : Int} {kc : Bool}
    (huf : u.isFinite = true) (hus : u.sign = false) (hnz : u.isZero = false) (hn : 1 ≤ n)
    (hd2b : d2b u = (b0, be, bbits))
    (hb0_n : Normal b0) (hb0_nz : b0.val ≠ 0)
    (hbe_lo : -1074 ≤ be) (hbe_hi : be ≤ 1023)
    (hb_val : (b0.val : Rat) * pw be = u.toRat)
    (hi1_eq : i1 = (bbits : Int) + be - 1)
    (hk_lo : -324 ≤ k) (hk_hi : k ≤ 308)
    (hu_lo : pow10Q k * (1 / 4) ≤ u.toRat) (hu_hi : u.toRat < pow10Q (k + 1))
    (hkc_f : kc = false → -1 ≤ k ∧ k ≤ 22 ∧ pow10Q k ≤ u.toRat)
    (hk_be_nn : 0 ≤ be → 0 ≤ k)
    (hsi_kc : 0 ≤ be → k ≤ 14 → kc = false) :
    ∃ (out : DtoaOut),
      (if 0 ≤ be && k ≤ Int_max then
        let ds' := tens k.toNat
        if (n : Int) < 0 && (n : Int) ≤ 0 then
          if (n : Int) < 0 || F64.le u (F64.mul (F64.ofInt 5) ds') then
            some { digits := ([] : List Nat).reverse, decpt := -1 - (n : Int) + 1, sign := sign }
          else some { digits := ([49] : List Nat).reverse, decpt := k + 1 + 1, sign := sign }
        else
          let r := smallIntDigits ds' (n : Int) 40 1 u [] k
          some { digits := r.1.reverse, decpt := r.2 + 1, sign := sign }
      else
        let j : Int := (bbits : Int) - i1 - 1
        let (b2a, s2a) : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
        let (b2, s2, b5, s5) : Int × Int × Nat × Nat :=
          if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)
        match dtoaBig u 2 b0 be bbits denorm kc b2 s2 b5 s5 k (n : Int) (n : Int) (n : Int) with
        | none => none
        | some r => some { digits := r.1.reverse, decpt := r.2 + 1, sign := sign }) = some out ∧
      1 ≤ out.digits.length ∧ out.digits.length ≤ n ∧ ∀ d ∈ out.digits, isDigit d = true := by
  have hfinish : ∀ (r : List Nat × Int), (1 ≤ r.1.length ∧ r.1.length ≤ n ∧ ∀ d ∈ r.1, isDigit d = true) →
      ∃ (out : DtoaOut), some { digits := r.1.reverse, decpt := r.2 + 1, sign := sign } = some out ∧
        1 ≤ out.digits.length ∧ out.digits.length ≤ n ∧ ∀ d ∈ out.digits, isDigit d = true := by
    intro r hr
    exact ⟨_, rfl, by simpa using hr.1, by simpa using hr.2.1, fun d hd => hr.2.2 d (List.mem_reverse.1 hd)⟩
  by_cases hsi : (0 ≤ be && k ≤ Int_max) = true
  · have hneg_false : ((n : Int) < 0 && (n : Int) ≤ 0) = false := by
      simp [show ¬ ((n : Int) < 0) by omega]
    simp only [hsi, ↓reduceIte, hneg_false, Bool.false_eq_true]
    have hsi' : 0 ≤ be ∧ k ≤ 14 := by
      unfold Int_max at hsi; simp only [Bool.and_eq_true, decide_eq_true_eq] at hsi; exact hsi
    have hk_nn : 0 ≤ k := hk_be_nn hsi'.1
    have hkc_false : kc = false := hsi_kc hsi'.1 hsi'.2
    have hge_k : pow10Q k ≤ u.toRat := (hkc_f hkc_false).2.2
    let m := b0.val * 2 ^ be.toNat
    have hu_nat : u.toRat = (m : Rat) := by
      rw [← hb_val, Rat.natCast_mul, ← pw_natCast, show (be.toNat : Int) = be by omega]
    have hm_lo : 10 ^ k.toNat ≤ m := by
      have hk_eq : (k.toNat : Int) = k := by omega
      have htmp : pow10Q (k.toNat : Int) ≤ u.toRat := by rwa [hk_eq]
      rw [pow10Q_natCast, hu_nat] at htmp
      exact Rat.natCast_le_natCast.1 htmp
    have hm_hi : m < 10 * 10 ^ k.toNat := by
      have hk_eq : ((k.toNat + 1 : Nat) : Int) = k + 1 := by omega
      have htmp : u.toRat < pow10Q ((k.toNat + 1 : Nat) : Int) := by rwa [hk_eq]
      rw [pow10Q_natCast, Nat.pow_succ, Nat.mul_comm, hu_nat] at htmp
      exact Rat.natCast_lt_natCast.1 htmp
    have hok := smallIntDigits_mode2_ok k.toNat (by omega) 40 (n : Int) 1 u m k.toNat [] k
      (by omega) (by omega) rfl huf hu_nat hm_hi (Nat.dvd_mul_right _ _) (by omega) (Or.inr ⟨rfl, hm_lo⟩) (by simp)
    exact hfinish (smallIntDigits (tens k.toNat) (n : Int) 40 1 u [] k) ⟨hok.1, by simpa using hok.2.1, hok.2.2⟩
  · simp only [hsi, Bool.false_eq_true, ↓reduceIte]
    let j : Int := (bbits : Int) - i1 - 1
    let b2a : Int := if 0 ≤ j then 0 else -j
    let s2a : Int := if 0 ≤ j then j else 0
    let b20 : Int := if 0 ≤ k then b2a else b2a - k
    let s20 : Int := if 0 ≤ k then s2a + k else s2a
    let b5 : Nat := if 0 ≤ k then 0 else (-k).toNat
    let s5 : Nat := if 0 ≤ k then k.toNat else 0
    have hb20_nn : 0 ≤ b20 := by dsimp [b20, b2a]; split <;> split <;> omega
    have hs20_nn : 0 ≤ s20 := by dsimp [s20, s2a]; split <;> split <;> omega
    have hb5_hi : b5 ≤ 324 := by dsimp [b5]; split <;> omega
    have hs5_hi : s5 ≤ 308 := by dsimp [s5]; split <;> omega
    have hpow_eq : (b0.val : Rat) * pw b20 * ((5 ^ b5 : Nat) : Rat) /
        (pw s20 * ((5 ^ s5 : Nat) : Rat)) = u.toRat / pow10Q k := by
      have hj_eq : j = -be := by dsimp [j]; rw [hi1_eq]; omega
      have hbs_diff : b2a - s2a = be := by dsimp [b2a, s2a]; split <;> omega
      have h5cast : ∀ m : Nat, (5 : Rat) ^ m = ((5 ^ m : Nat) : Rat) := by
        intro m; induction m with
        | zero => simp
        | succ m ih => rw [Nat.pow_succ, Rat.pow_succ, ih, Rat.natCast_mul]; rfl
      rw [← hb_val, pow10Q_mul_pw k]
      by_cases hkn : 0 ≤ k
      · simp only [b20, s20, b5, s5, hkn, ↓reduceIte, Nat.pow_zero]
        have hk_eq : (k.toNat : Int) = k := by omega
        have h1 : pw b2a / pw (s2a + k) = pw be / pw k := by
          rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add]
          exact congrArg pw (by omega)
        have h5z : (5 : Rat) ^ k = ((5 ^ k.toNat : Nat) : Rat) := by
          have htmp : (5 : Rat) ^ (k.toNat : Int) = ((5 ^ k.toNat : Nat) : Rat) := by
            rw [Rat.zpow_natCast, h5cast]
          rwa [hk_eq] at htmp
        have h5ne : ((5 ^ k.toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        rw [h5z, show ((1 : Nat) : Rat) = 1 from rfl, Rat.mul_one]
        simp only [Rat.div_def] at h1 ⊢
        have hi1 : (pw (s2a + k) * ((5 ^ k.toNat : Nat) : Rat))⁻¹ =
            (pw (s2a + k))⁻¹ * ((5 ^ k.toNat : Nat) : Rat)⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pw_ne (s2a + k); grind)
        have hi2 : (((5 ^ k.toNat : Nat) : Rat) * pw k)⁻¹ =
            ((5 ^ k.toNat : Nat) : Rat)⁻¹ * (pw k)⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pw_ne k; grind)
        rw [hi1, hi2]; grind
      · simp only [b20, s20, b5, s5, hkn, ↓reduceIte, Nat.pow_zero]
        have hk_eq : k = -((-k).toNat : Int) := by omega
        have h1 : pw (b2a - k) / pw s2a = pw be / pw k := by
          rw [Rat.div_def, Rat.div_def, ← pw_neg, ← pw_neg, ← pw_add, ← pw_add]
          exact congrArg pw (by omega)
        have h5z : (5 : Rat) ^ k = (((5 ^ (-k).toNat : Nat) : Rat))⁻¹ := by
          have htmp : (5 : Rat) ^ (-((-k).toNat : Int)) = (((5 ^ (-k).toNat : Nat) : Rat))⁻¹ := by
            rw [Rat.zpow_neg, Rat.zpow_natCast, h5cast]
          rwa [← hk_eq] at htmp
        have h5ne : ((5 ^ (-k).toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by decide)))
        rw [h5z, show ((1 : Nat) : Rat) = 1 from rfl, Rat.mul_one]
        simp only [Rat.div_def] at h1 ⊢
        have hi2 : (((5 ^ (-k).toNat : Nat) : Rat)⁻¹ * pw k)⁻¹ =
            ((5 ^ (-k).toNat : Nat) : Rat) * (pw k)⁻¹ :=
          Rat.inv_eq_of_mul_eq_one (by have := pw_ne k; grind)
        rw [hi2]; grind
    have hsetup := dtoaBig_fixed_setup 2 (Or.inl rfl) huf hus hnz hd2b hb0_n hb0_nz
      hbe_lo hbe_hi hb_val hpow_eq hk_lo hk_hi hb5_hi hs5_hi hb20_nn hs20_nn hu_lo hu_hi
      (fun h => (hkc_f h).2.2) (denorm := denorm) (ilim0 := (n : Int)) (ilim1 := (n : Int)) (ndigits := (n : Int))
    dsimp only at hsetup
    simp only [show ((2 : Nat) == 0) = false by decide, Bool.false_eq_true, ↓reduceIte] at hsetup
    obtain ⟨hb3n, hS1n, _, _, hS1lo, hS1hi, hge_S1, hlt_10, _, t, ht_le, hdvd⟩ := hsetup
    let p2 : Int × Int × Int :=
      if (decide (0 < b20) && decide (0 < s20)) = true then
        let i := min b20 s20; (b20 - i, b20 - i, s20 - i)
      else (b20, b20, s20)
    let p3 : Bigint × Bigint := if 0 < b5 then (pow5mult b0 b5, i2b 1) else (b0, i2b 1)
    let S0 : Bigint := if 0 < s5 then pow5mult (i2b 1) s5 else i2b 1
    let ii : Nat := dshift S0 p2.2.2
    let b2 : Bigint := if 0 < p2.1 + ii then lshift p3.1 (p2.1 + ii).toNat else p3.1
    let S1 : Bigint := if 0 < p2.2.2 + ii then lshift S0 (p2.2.2 + ii).toNat else S0
    let p4 : Bigint × Bigint × Int × Int :=
      if (kc && decide (cmp b2 S1 < 0)) = true then (multadd b2 10 0, p3.2, k - 1, (n : Int))
      else (b2, p3.2, k, (n : Int))
    have hp4_ilim : p4.2.2.2 = (n : Int) := by dsimp [p4]; split <;> rfl
    have hdb_eq : dtoaBig u 2 b0 be bbits denorm kc b20 s20 b5 s5 k (n : Int) (n : Int) (n : Int) =
        fixedDigits S1 p4.2.2.2 1300 1 p4.1 [] p4.2.2.1 := by
      unfold dtoaBig
      simp only [show ((2 : Nat) == 0) = false by decide, Bool.false_eq_true, ↓reduceIte,
        show ((2 : Nat) == 3) = false by decide, Bool.and_false]
      rfl
    have hp_b2 : (if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)).1 = b20 := by
      dsimp only [b20]; split <;> rfl
    have hp_s2 : (if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)).2.1 = s20 := by
      dsimp only [s20]; split <;> rfl
    have hp_b5 : (if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)).2.2.1 = b5 := by
      dsimp only [b5]; split <;> rfl
    have hp_s5 : (if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)).2.2.2 = s5 := by
      dsimp only [s5]; split <;> rfl
    have hba1 : (if 0 ≤ j then ((0 : Int), j) else (-j, 0)).1 = b2a := by dsimp only [b2a]; split <;> rfl
    have hba2 : (if 0 ≤ j then ((0 : Int), j) else (-j, 0)).2 = s2a := by dsimp only [s2a]; split <;> rfl
    simp only [show (bbits : Int) - i1 - 1 = j from rfl, hba1, hba2, hp_b2, hp_s2, hp_b5, hp_s5]
    rw [hdb_eq, hp4_ilim]
    obtain ⟨r, hr, hrl1, hrl2, hrd⟩ := fixedDigits_mode2_ok S1 hS1n hS1lo hS1hi 1300 (n : Int) 1 p4.1 t [] p4.2.2.1
      (by omega) (by omega) rfl hb3n hlt_10 hdvd (by omega) (Or.inr ⟨rfl, hge_S1⟩) (by simp)
    rw [hr]; exact hfinish r ⟨hrl1, by simpa using hrl2, hrd⟩

private theorem dtoa_mode2_quick_ok {u : F64} {n : Nat} {k k1 : Int} {kc : Bool} {r : List Nat × Int}
    (huf : u.isFinite = true) (hus : u.sign = false) (hnz : u.isZero = false) (hn : 1 ≤ n)
    (hk_lo : -324 ≤ k) (hk_hi : k ≤ 308)
    (hu_lo : pow10Q k * (1 / 4) ≤ u.toRat) (hu_hi : u.toRat < pow10Q (k + 1))
    (hkc_f : kc = false → -1 ≤ k ∧ k ≤ 22 ∧ pow10Q k ≤ u.toRat)
    (hk_eq : k = k1 → u.toRat < pow10Q (k + 1) * (1 - mkRat 1 (10 ^ 9)))
    (hk_m1 : k = k1 - 1 → kc = false ∧ -1 ≤ k ∧ k ≤ 21 ∧ u.toRat ≤ pow10Q (k + 1) * (1 - pw (-53)))
    (hk_cases : k = k1 ∨ k = k1 - 1)
    (hq : dtoaQuick u k (n : Int) (n : Int) (n : Int) kc = some r) :
    1 ≤ r.1.length ∧ r.1.length ≤ n ∧ ∀ d ∈ r.1, isDigit d = true := by
  have hqs := quickScale_spec huf hus hnz hk_lo hk_hi hu_lo hu_hi hkc_f hk_eq hk_m1 hk_cases
  unfold dtoaQuick at hq
  generalize hqs_e : quickScale u k = qs at hqs hq
  obtain ⟨hu1f, _, _, _, _, hu1_lt10, hu1_ge1, hu1_ge15⟩ := hqs
  by_cases hadj : (kc && F64.lt qs.1 d1 && decide (0 < (n : Int))) = true
  · simp only [hadj, ↓reduceIte, show ¬ (n : Int) ≤ 0 by omega] at hq
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hadj
    have hu1_lt1 : qs.1.toRat < 1 := by
      have hlt_d1 := hadj.1.2
      rw [lt_of_finite hu1f (by decide +kernel : d1.isFinite = true),
        (by decide +kernel : d1.toRat = 1), decide_eq_true_eq] at hlt_d1
      exact hlt_d1
    have hu1_ge : (1 / 5 : Rat) ≤ qs.1.toRat := hu1_ge15 hadj.1.1
    obtain ⟨h10f, h10r⟩ := ofInt_small (n := 10) (by decide)
    have hmul_ok : (F64.mul qs.1 (F64.ofInt 10)).isFinite = true ∧
        1 ≤ (F64.mul qs.1 (F64.ofInt 10)).toRat ∧
        (F64.mul qs.1 (F64.ofInt 10)).toRat < 10 := by
      obtain ⟨mf, _, mlt⟩ := mul10_lt10_of_lt1 hu1f (by grind) hu1_lt1
      have hge1 : 1 ≤ (F64.mul qs.1 (F64.ofInt 10)).toRat := by
        rw [mul_of_finite hu1f h10f, h10r, show ((10 : Int) : Rat) = 10 by decide +kernel, ite_eq_right (by grind)]
        have hlim : Rat.abs (qs.1.toRat * 10) < overflowLimit := by
          rw [abs_of_nonneg (by grind)]
          have hp4 := pw_le_overflowLimit (e := 4) (by decide)
          have h10p : (10 : Rat) ≤ pw 4 := by decide +kernel
          grind
        exact ofRat_ge_of_rep' ⟨1, 0, by decide, by decide, Or.inl (by simp)⟩
          (by grind) ((ofRat_isFinite _).2 hlim)
      exact ⟨mf, hge1, mlt⟩
    simp only [show ((n : Int) == 0) = false by simp [show n ≠ 0 by omega], Bool.false_eq_true, ↓reduceIte] at hq
    have hres := quickDigits_mode2_ok _ (n + 1) (n : Int) 1 _ [] (k - 1) r.1 r.2
      (by omega) (by omega) rfl hmul_ok.1 (by grind) hmul_ok.2.2 (Or.inr ⟨rfl, hmul_ok.2.1⟩) (by simp) hq
    exact ⟨hres.1, by simpa using hres.2.1, hres.2.2⟩
  · simp only [Bool.eq_false_iff.2 hadj, Bool.false_eq_true, ↓reduceIte,
      show ((n : Int) == 0) = false by simp [show n ≠ 0 by omega]] at hq
    have hge1 : 1 ≤ qs.1.toRat := by
      by_cases hkf : kc = false
      · exact hu1_ge1 hkf
      · have hkt : kc = true := by cases h : kc with | false => exact absurd h hkf | true => rfl
        have hnl : F64.lt qs.1 d1 = false := by
          cases hc : F64.lt qs.1 d1
          · rfl
          · exfalso; apply hadj; rw [hkt, hc, decide_eq_true (show (0 : Int) < n by omega)]; rfl
        rw [lt_of_finite hu1f (by decide +kernel : d1.isFinite = true),
          (by decide +kernel : d1.toRat = 1)] at hnl
        exact Rat.not_lt.1 (of_decide_eq_false hnl)
    have hres := quickDigits_mode2_ok _ (n + 1) (n : Int) 1 qs.1 [] k r.1 r.2
      (by omega) (by omega) rfl hu1f (by grind) hu1_lt10 (Or.inr ⟨rfl, hge1⟩) (by simp) hq
    exact ⟨hres.1, by simpa using hres.2.1, hres.2.2⟩

private theorem dtoa_mode2_dispatch {u : F64} {sign : Bool} {n : Nat} {k : Int} {kc : Bool}
    (bigVal : Int → Option DtoaOut) (hn : 1 ≤ n)
    (hbig : ∃ (out : DtoaOut), bigVal (n : Int) = some out ∧
      1 ≤ out.digits.length ∧ out.digits.length ≤ n ∧ ∀ d ∈ out.digits, isDigit d = true)
    (hquick : ∀ (r : List Nat × Int), dtoaQuick u k (n : Int) (n : Int) (n : Int) kc = some r →
      1 ≤ r.1.length ∧ r.1.length ≤ n ∧ ∀ d ∈ r.1, isDigit d = true) :
    let n' : Int := if (n : Int) ≤ 0 then 1 else (n : Int)
    ∃ (out : DtoaOut),
      (if 0 ≤ n' && n' ≤ Quick_max then
        match dtoaQuick u k n' n' n' kc with
        | some r => some { digits := r.1.reverse, decpt := r.2 + 1, sign := sign }
        | none => bigVal n'
      else bigVal n') = some out ∧
      1 ≤ out.digits.length ∧ out.digits.length ≤ n ∧ ∀ d ∈ out.digits, isDigit d = true := by
  have hn_pos : ¬ (n : Int) ≤ 0 := by omega
  have hn'_eq : (if (n : Int) ≤ 0 then (1 : Int) else (n : Int)) = (n : Int) := ite_eq_right hn_pos
  dsimp only
  rw [hn'_eq]
  by_cases hq_cond : (0 ≤ (n : Int) && (n : Int) ≤ Quick_max) = true
  · rw [ite_eq_left hq_cond]
    cases hq : dtoaQuick u k (n : Int) (n : Int) (n : Int) kc with
    | none => exact hbig
    | some r =>
      have hr := hquick r hq
      exact ⟨{ digits := r.1.reverse, decpt := r.2 + 1, sign := sign }, rfl,
        by simpa using hr.1, by simpa using hr.2.1, fun d hd => hr.2.2 d (List.mem_reverse.1 hd)⟩
  · rw [ite_eq_right hq_cond]
    exact hbig

theorem dtoa_mode2_ok (x : F64) (n : Nat) (hx : x.isFinite = true) (hn : 1 ≤ n) :
    ∃ out, _Py_dg_dtoa x 2 n = some out ∧
      1 ≤ out.digits.length ∧ out.digits.length ≤ n ∧ ∀ d ∈ out.digits, isDigit d = true := by
  unfold _Py_dg_dtoa
  let sign := word0 x &&& Sign_bit != 0
  let u := if sign then setWord0 x (word0 x - Sign_bit) else x
  have hu_spec : u.isFinite = true ∧ u.sign = false ∧ u.isZero = x.isZero := by
    have hsb : Sign_bit = 2 ^ 31 := by decide
    obtain ⟨hw0, hw1, hfh⟩ := word_parts x
    by_cases hs : x.sign = true
    · simp only [hs, ↓reduceIte] at hw0
      have hsign : sign = true := by
        dsimp [sign]; rw [hw0, hsb]; simp only [bne_iff_ne, ne_eq]
        have hlo : x.bexp * 2 ^ 20 + x.frac / 2 ^ 32 < 2 ^ 31 := by
          have := bexp_lt x; omega
        have : (2 ^ 31 + x.bexp * 2 ^ 20 + x.frac / 2 ^ 32) &&& 2 ^ 31 = 2 ^ 31 := by
          have hor := Nat.two_pow_add_eq_or_of_lt (i := 31) hlo 1
          rw [Nat.mul_one] at hor
          rw [show 2 ^ 31 + x.bexp * 2 ^ 20 + x.frac / 2 ^ 32 = 2 ^ 31 + (x.bexp * 2 ^ 20 + x.frac / 2 ^ 32) by omega,
            hor, Nat.and_or_distrib_right, Nat.and_self, nat_and_pow_eq_zero_of_lt hlo, Nat.or_zero]
        omega
      have hu_bits : u.bits = x.bexp * 2 ^ 52 + x.frac := by
        dsimp [u]; rw [ite_eq_left hsign]; unfold setWord0 mkWords
        have hmod32 : (word0 x - Sign_bit) % 2 ^ 32 = word0 x - Sign_bit :=
          Nat.mod_eq_of_lt (by rw [hw0, hsb]; have := bexp_lt x; omega)
        rw [hmod32]
        have hlt64 : ((word0 x - Sign_bit) * 2 ^ 32 + word1 x) < 2 ^ 64 := by
          rw [hw0, hw1, hsb]; have := bexp_lt x; have := frac_lt x; omega
        rw [bits_ofBits_of_lt hlt64, hw0, hw1, hsb]
        have := bexp_lt x; have := frac_lt x; omega
      have hbe : u.bexp = x.bexp := by
        unfold F64.bexp; rw [hu_bits]
        rw [Nat.mul_comm x.bexp (2 ^ 52), Nat.mul_add_div (by decide : 0 < 2 ^ 52),
          Nat.div_eq_of_lt (frac_lt x), Nat.add_zero, Nat.mod_eq_of_lt (bexp_lt x)]; rfl
      have hfr : u.frac = x.frac := by
        unfold F64.frac; rw [hu_bits]
        rw [Nat.mul_comm x.bexp (2 ^ 52), Nat.mul_add_mod, Nat.mod_eq_of_lt (frac_lt x)]; rfl
      have hus : u.sign = false := by
        unfold F64.sign; rw [hu_bits]
        have hlt63 : x.bexp * 2 ^ 52 + x.frac < 2 ^ 63 := by
          have hb : x.bexp * 2 ^ 52 ≤ 2047 * 2 ^ 52 := Nat.mul_le_mul_right _ (Nat.le_pred_of_lt (bexp_lt x))
          have hf' := frac_lt x
          exact Nat.lt_of_lt_of_le (Nat.add_lt_add_of_le_of_lt hb hf') (by decide)
        exact decide_eq_false (Nat.not_le.2 hlt63)
      exact ⟨by rw [isFinite_eq, hbe]; exact (isFinite_eq x).1 hx, hus, by unfold F64.isZero; rw [hbe, hfr]⟩
    · have hsf : x.sign = false := Bool.eq_false_iff.2 hs
      simp only [hsf, Bool.false_eq_true, ↓reduceIte, Nat.zero_add] at hw0
      have hsign : sign = false := by
        dsimp [sign]; rw [hw0, hsb]; simp only [bne_eq_false_iff_eq]
        have hlo : x.bexp * 2 ^ 20 + x.frac / 2 ^ 32 < 2 ^ 31 := by have := bexp_lt x; omega
        exact nat_and_pow_eq_zero_of_lt hlo
      have hu_eq : u = x := by dsimp [u]; rw [ite_eq_right (by simp [hsign])]
      rw [hu_eq]; exact ⟨hx, hsf, rfl⟩
  have hnot_inf : ((word0 u &&& Exp_mask) == Exp_mask) = false := by
    have hfin_be := (isFinite_eq u).1 hu_spec.1
    obtain ⟨hw0, _, hfh⟩ := word_parts u
    simp only [hu_spec.2.1, Bool.false_eq_true, ↓reduceIte, Nat.zero_add] at hw0
    have he : (word0 u &&& Exp_mask) / 2 ^ 20 = u.bexp := by
      rw [hw0, show Exp_mask = 2047 * 2 ^ 20 by decide]
      exact exp_mask_extract u.bexp (u.frac / 2 ^ 32) (bexp_lt u) (by have := frac_lt u; omega)
    simp only [beq_eq_false_iff_ne, ne_eq]
    intro hc; rw [hc] at he; exact hfin_be (by simpa [Exp_mask] using he.symm)
  have hstep1 : ∀ (c : Bool) {α : Type} (t e : α), c = false → (if c = true then t else e) = e :=
    fun _ _ _ _ h => by simp [h]
  change ∃ out, (if (word0 u &&& Exp_mask == Exp_mask) = true then _ else if u.isZero = true then _ else _) = some out ∧ _
  rw [hstep1 _ _ _ hnot_inf]
  by_cases hzu : u.isZero = true
  · rw [ite_eq_left hzu]
    exact ⟨{ digits := [48], decpt := 1, sign }, rfl, by simp, by simpa using hn, fun d hd => by simp at hd; subst hd; decide⟩
  · have hnz : u.isZero = false := Bool.eq_false_iff.2 hzu
    rw [hstep1 _ _ _ hnz]
    have hd2b_n := d2b_normal hu_spec.1 hu_spec.2.1 hnz
    have hd2b_s := d2bSpec_proven u hu_spec.1 hu_spec.2.1 hnz
    have hk_spec := dtoa_k_spec hu_spec.1 hu_spec.2.1 hnz
    dsimp only at hd2b_n hd2b_s
    generalize hd2b : d2b u = b_res at hd2b_n hd2b_s hk_spec ⊢
    obtain ⟨b0, be, bbits⟩ := b_res
    dsimp only at hd2b_n hd2b_s
    obtain ⟨hb0_n, hb0_nz, hbe_lo, hbe_hi, _, _⟩ := hd2b_n
    obtain ⟨hb_val, _, _, _⟩ := hd2b_s
    let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
    let d_res : F64 × Int × Bool :=
      if i0 != 0 then
        (mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u), (i0 : Int) - Bias, false)
      else
        let i : Int := bbits + be + ((Bias : Int) + (P - 1) - 1)
        let x' : Nat :=
          if 32 < i then shl32 (word0 u) (64 - i).toNat ||| (word1 u / 2 ^ (i - 32).toNat)
          else shl32 (word1 u) (32 - i).toNat
        let d := F64.ofInt x'
        (setWord0 d (word0 d + 2 ^ 32 - 31 * Exp_msk1), i - ((Bias : Int) + (P - 1) - 1 + 1), true)
    let ds := F64.add
      (F64.add (F64.mul (F64.sub d_res.1 (F64.ofBits 0x3ff8000000000000))
          (F64.ofRat (mkRat 289529654602168 (10 ^ 15))))
        (F64.ofRat (mkRat 1760912590558 (10 ^ 13))))
      (F64.mul (F64.ofInt d_res.2.1) (F64.ofRat (mkRat 301029995663981 (10 ^ 15))))
    let k0 := ds.truncInt
    let k1 := if F64.lt ds d0 && F64.ne ds (F64.ofInt k0) then k0 - 1 else k0
    let k_res : Int × Bool :=
      if 0 ≤ k1 && k1 ≤ Ten_pmax then
        (if F64.lt u (tens k1.toNat) then k1 - 1 else k1, false)
      else (k1, true)
    change (-324 : Int) ≤ k_res.1 ∧ k_res.1 ≤ 308 ∧
      pow10Q (k_res.1 - 1) ≤ u.toRat ∧ u.toRat < pow10Q (k_res.1 + 1) ∧
      pow10Q k_res.1 * (1 / 4) ≤ u.toRat ∧
      (k_res.2 = false → -1 ≤ k_res.1 ∧ k_res.1 ≤ 22 ∧ pow10Q k_res.1 ≤ u.toRat) ∧
      (k_res.1 = k1 → u.toRat < pow10Q (k_res.1 + 1) * (1 - mkRat 1 (10 ^ 9))) ∧
      (k_res.1 = k1 - 1 → k_res.2 = false ∧ -1 ≤ k_res.1 ∧ k_res.1 ≤ 21 ∧ u.toRat ≤ pow10Q (k_res.1 + 1) * (1 - pw (-53))) ∧
      (0 ≤ be → 0 ≤ k_res.1) at hk_spec
    obtain ⟨hk_lo, hk_hi, _, hu_hi, hu_lo, hkc_f, hk_eq, hk_m1, hk_be_nn⟩ := hk_spec
    have hk_cases : k_res.1 = k1 ∨ k_res.1 = k1 - 1 := by
      dsimp only [k_res]
      split
      · split <;> first | exact Or.inr rfl | exact Or.inl rfl
      · exact Or.inl rfl
    have hd2_eq := dtoa_d2_i1_spec hu_spec.1 hu_spec.2.1 hnz
    dsimp only at hd2_eq; rw [hd2b] at hd2_eq
    have hi1_eq : d_res.2.1 = (bbits : Int) + be - 1 := hd2_eq.2.2.2.2.2.2.1
    have hsi_kc : 0 ≤ be → k_res.1 ≤ 14 → k_res.2 = false := by
      intro hbe_nn hk14
      have hk_nn : 0 ≤ k_res.1 := hk_be_nn hbe_nn
      dsimp only [k_res] at hk14 hk_nn ⊢
      by_cases h : (0 ≤ k1 && k1 ≤ Ten_pmax) = true
      · rw [ite_eq_left h]
      · rw [ite_eq_right h] at hk14 hk_nn
        exfalso
        apply h
        unfold Ten_pmax
        simp only [Bool.and_eq_true, decide_eq_true_eq]
        exact ⟨hk_nn, Int.le_trans hk14 (by decide)⟩
    let bigVal (m : Int) : Option DtoaOut :=
      if 0 ≤ be && k_res.1 ≤ Int_max then
        let ds' := tens k_res.1.toNat
        if m < 0 && m ≤ 0 then
          if m < 0 || F64.le u (F64.mul (F64.ofInt 5) ds') then
            some { digits := ([] : List Nat).reverse, decpt := -1 - m + 1, sign := sign }
          else some { digits := ([49] : List Nat).reverse, decpt := k_res.1 + 1 + 1, sign := sign }
        else
          let r := smallIntDigits ds' m 40 1 u [] k_res.1
          some { digits := r.1.reverse, decpt := r.2 + 1, sign := sign }
      else
        let j : Int := (bbits : Int) - d_res.2.1 - 1
        let (b2a, s2a) : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
        let (b2, s2, b5, s5) : Int × Int × Nat × Nat :=
          if 0 ≤ k_res.1 then (b2a, s2a + k_res.1, 0, k_res.1.toNat) else (b2a - k_res.1, s2a, (-k_res.1).toNat, 0)
        match dtoaBig u 2 b0 be bbits d_res.2.2 k_res.2 b2 s2 b5 s5 k_res.1 m m m with
        | none => none
        | some r => some { digits := r.1.reverse, decpt := r.2 + 1, sign := sign }
    have hbig := dtoa_mode2_big_ok (sign := sign) (denorm := d_res.2.2) hu_spec.1 hu_spec.2.1 hnz hn hd2b hb0_n hb0_nz
      hbe_lo hbe_hi hb_val hi1_eq hk_lo hk_hi hu_lo hu_hi hkc_f hk_be_nn hsi_kc
    exact dtoa_mode2_dispatch bigVal hn hbig (fun r hq =>
      dtoa_mode2_quick_ok hu_spec.1 hu_spec.2.1 hnz hn hk_lo hk_hi hu_lo hu_hi hkc_f hk_eq hk_m1 hk_cases hq)

/-! ## 5. `mantissaDigits` accounting and `eFormatDigitCount_proven` -/

private theorem takeWhile_ne_e : ∀ (c : List Nat),
    (∀ ch ∈ c, (ch != 101 && ch != 69) = true) →
    c.takeWhile (fun ch => ch != 101 && ch != 69) = c
  | [], _ => rfl
  | x :: xs, hall => by
    simp only [List.takeWhile_cons, hall x (by simp), ↓reduceIte]
    exact congrArg (x :: ·) (takeWhile_ne_e xs (fun ch hch => hall ch (by simp [hch])))

private theorem mantissaDigits_append (a b : List Piece)
    (hno : ∀ p ∈ a, ∀ c, p = .chars c → ∀ ch ∈ c, ch ≠ 101 ∧ ch ≠ 69) :
    mantissaDigits (a ++ b) = mantissaDigits a + mantissaDigits b := by
  induction a with
  | nil => simp [mantissaDigits]
  | cons p ps ih =>
    have hps : ∀ q ∈ ps, ∀ c, q = .chars c → ∀ ch ∈ c, ch ≠ 101 ∧ ch ≠ 69 :=
      fun q hq => hno q (by simp [hq])
    cases p with
    | zeros n =>
      simp only [List.cons_append, mantissaDigits, ih hps]; omega
    | chars c =>
      have hall : ∀ ch ∈ c, (ch != 101 && ch != 69) = true := by
        intro ch hch
        obtain ⟨h1, h2⟩ := hno (.chars c) (by simp) c rfl ch hch
        simp [h1, h2]
      have htw : c.takeWhile (fun ch => ch != 101 && ch != 69) = c := takeWhile_ne_e c hall
      simp only [List.cons_append, mantissaDigits, htw, beq_self_eq_true, ↓reduceIte, ih hps]
      omega

private theorem dropLast_append_getLast' {α : Type} :
    ∀ (l : List α) (h : l ≠ []), l.dropLast ++ [l.getLast h] = l
  | [], h => absurd rfl h
  | [_], _ => rfl
  | a :: b :: t, _ => by
    simp only [List.dropLast_cons_cons, List.getLast_cons (by simp : b :: t ≠ []), List.cons_append]
    exact congrArg (a :: ·) (dropLast_append_getLast' (b :: t) (by simp))

private theorem mem_of_mem_dropLast' {α : Type} :
    ∀ {l : List α} {x : α}, x ∈ l.dropLast → x ∈ l
  | [], _, h => by cases h
  | [_], _, h => by cases h
  | a :: b :: t, x, h => by
    simp only [List.dropLast_cons_cons, List.mem_cons] at h ⊢
    rcases h with rfl | h'
    · exact Or.inl rfl
    · exact Or.inr (List.mem_cons.1 (mem_of_mem_dropLast' h'))

private theorem mantissaDigits_dropDot (ps : List Piece)
    (hno : ∀ p ∈ ps, ∀ c, p = .chars c → ∀ ch ∈ c, ch ≠ 101 ∧ ch ≠ 69) :
    mantissaDigits (format_float_short.dropDot ps) = mantissaDigits ps := by
  have hrev_eq : ∀ l : List Piece,
      (∀ p ∈ l, ∀ c, p = .chars c → ∀ ch ∈ c, ch ≠ 101 ∧ ch ≠ 69) →
      mantissaDigits (format_float_short.dropDot.go l).reverse = mantissaDigits l.reverse := by
    intro l
    induction l with
    | nil => intro _; rfl
    | cons p rest ih =>
      intro hn
      have hrest : ∀ q ∈ rest, ∀ c, q = .chars c → ∀ ch ∈ c, ch ≠ 101 ∧ ch ≠ 69 :=
        fun q hq => hn q (by simp [hq])
      cases p with
      | zeros n =>
        cases n with
        | zero =>
          simp only [format_float_short.dropDot.go]
          rw [ih hrest, List.reverse_cons,
            mantissaDigits_append rest.reverse [.zeros 0] (fun q hq => hrest q (List.mem_reverse.1 hq))]
          simp [mantissaDigits]
        | succ m => rfl
      | chars c =>
        cases c with
        | nil =>
          simp only [format_float_short.dropDot.go]
          rw [ih hrest, List.reverse_cons,
            mantissaDigits_append rest.reverse [.chars []] (fun q hq => hrest q (List.mem_reverse.1 hq))]
          simp [mantissaDigits]
        | cons x xs =>
          simp only [format_float_short.dropDot.go]
          by_cases hlast : (x :: xs).getLast? = some 46
          · simp only [hlast, beq_self_eq_true, ↓reduceIte]
            rw [List.reverse_cons, List.reverse_cons,
              mantissaDigits_append rest.reverse [.chars (x :: xs).dropLast]
                (fun q hq => hrest q (List.mem_reverse.1 hq)),
              mantissaDigits_append rest.reverse [.chars (x :: xs)]
                (fun q hq => hrest q (List.mem_reverse.1 hq))]
            have hdrop : (x :: xs).dropLast ++ [46] = x :: xs := by
              have hne : (x :: xs) ≠ [] := by simp
              have hgl : (x :: xs).getLast hne = 46 := by
                rw [List.getLast?_eq_some_getLast hne] at hlast; exact Option.some.inj hlast
              rw [← hgl]; exact dropLast_append_getLast' (x :: xs) hne
            have hno_c : ∀ ch ∈ x :: xs, ch ≠ 101 ∧ ch ≠ 69 := hn (.chars (x :: xs)) (by simp) (x :: xs) rfl
            have hno_d : ∀ ch ∈ (x :: xs).dropLast, ch ≠ 101 ∧ ch ≠ 69 := fun ch hch =>
              hno_c ch (mem_of_mem_dropLast' hch)
            have htw : ∀ l' : List Nat, (∀ ch ∈ l', ch ≠ 101 ∧ ch ≠ 69) →
                l'.takeWhile (fun ch => ch != 101 && ch != 69) = l' := by
              intro l'; induction l' with
              | nil => intro _; rfl
              | cons y ys ihy =>
                intro h
                have ⟨h1, h2⟩ := h y (by simp)
                have hcond : (y != 101 && y != 69) = true := by simp [h1, h2]
                simp only [List.takeWhile_cons, hcond, ↓reduceIte]
                exact congrArg (y :: ·) (ihy (fun ch hch => h ch (by simp [hch])))
            simp only [mantissaDigits, htw _ hno_d, htw _ hno_c, beq_self_eq_true, ↓reduceIte]
            rw [← hdrop, List.filter_append]
            have hf46 : [46].filter isDigit = [] := by decide
            simp [hf46]
          · simp only [show ((x :: xs).getLast? == some 46) = false by simp [hlast], Bool.false_eq_true, ↓reduceIte]
  unfold format_float_short.dropDot
  simpa using hrev_eq ps.reverse (fun p hp => hno p (List.mem_reverse.1 hp))

theorem eFormatDigitCount_proven : EFormatDigitCount := by
  intro x p hx hp
  have hw : wrap32 ((p + 1 : Nat) : Int) = ((p + 1 : Nat) : Int) := by
    simp only [precisionMax] at hp; simp only [wrap32]; omega
  obtain ⟨out, hdtoa, hlen1, hlen2, hdig⟩ := dtoa_mode2_ok x (p + 1) hx (by omega)
  have hcode : ((101 : Nat) == 69) = false := by decide
  have hcode2 : ((101 : Nat) == 101) = true := by decide
  have hp_cast : ((p : Int) + 1) = ((p + 1 : Nat) : Int) := by omega
  have hd0_dig : isDigit (out.digits.headD 0) = true := by
    cases hd : out.digits with
    | nil => simp [hd] at hlen1
    | cons d ds => exact hdig d (by simp [hd])
  have hnot_special : ((out.digits.length : Int) != 0 && !isDigit (out.digits.headD 0)) = false := by
    simp only [hd0_dig, Bool.not_true, Bool.and_false]
  have hvend : (if (1 : Int) < ((p + 1 : Nat) : Int) then ((p + 1 : Nat) : Int) else 1) = ((p + 1 : Nat) : Int) := by
    split <;> omega
  simp only [PyOS_double_to_string, hcode, Bool.false_eq_true, ↓reduceIte, hcode2,
    hp_cast, hw, format_float_short, hdtoa, hnot_special,
    Bool.false_and, Bool.and_false, Bool.not_true,
    show (1 : Int) ≤ 0 ↔ False by decide,
    show (1 : Int) ≤ (out.digits.length : Int) by omega, decide_true,
    show ¬ ((out.digits.length : Int) < 1) by omega,
    show (0 : Int) - 0 = 0 by decide,
    show (1 : Int).toNat = 1 by decide, hvend]
  let signP : List Piece := if out.sign then [.chars [45]] else []
  let body : List Piece := signP ++ [.zeros 0] ++
    [.chars (out.digits.take 1), .chars [46], .chars (out.digits.drop 1)] ++
    [.zeros (((p + 1 : Nat) : Int) - (out.digits.length : Int)).toNat]
  have hno_dig : ∀ ch ∈ out.digits, ch ≠ 101 ∧ ch ≠ 69 := by
    intro ch hch
    have hd := hdig ch hch
    unfold isDigit at hd; simp only [Bool.and_eq_true, decide_eq_true_eq] at hd
    exact ⟨by omega, by omega⟩
  have hno_body : ∀ q ∈ body, ∀ c, q = .chars c → ∀ ch ∈ c, ch ≠ 101 ∧ ch ≠ 69 := by
    intro q hq c hc ch hch
    subst hc
    simp only [body, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hq
    rcases hq with (((hs | hz) | h1 | hdot | h2) | hz2)
    · dsimp [signP] at hs; split at hs <;> simp at hs
      subst hs; simp at hch; subst hch; decide
    · cases hz
    · cases h1; exact hno_dig ch (List.mem_of_mem_take hch)
    · cases hdot; simp at hch; subst hch; decide
    · cases h2; exact hno_dig ch (List.mem_of_mem_drop hch)
    · cases hz2
  have hmant_body : mantissaDigits body = p + 1 := by
    dsimp [body]
    simp only [List.append_assoc]
    rw [mantissaDigits_append signP _ (fun q hq => hno_body q (by simp [body, hq]))]
    have hsign_m : mantissaDigits signP = 0 := by
      dsimp [signP]; split <;> decide
    rw [hsign_m, Nat.zero_add]
    have hdig_tw : ∀ l : List Nat, (∀ d ∈ l, isDigit d = true) →
        (l.takeWhile (fun ch => ch != 101 && ch != 69)) = l ∧ l.filter isDigit = l := by
      intro l; induction l with
      | nil => intro _; exact ⟨rfl, rfl⟩
      | cons d ds ih =>
        intro hl
        have hd := hl d (by simp)
        have hnot : (d != 101 && d != 69) = true := by
          unfold isDigit at hd; simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, decide_eq_true_eq] at hd ⊢; exact ⟨by omega, by omega⟩
        obtain ⟨htw, hfl⟩ := ih (fun e he => hl e (by simp [he]))
        exact ⟨by simp [hnot, htw], by simp [hd, hfl]⟩
    obtain ⟨ht1, hf1⟩ := hdig_tw (out.digits.take 1) (fun d hd => hdig d (List.mem_of_mem_take hd))
    obtain ⟨ht2, hf2⟩ := hdig_tw (out.digits.drop 1) (fun d hd => hdig d (List.mem_of_mem_drop hd))
    simp only [mantissaDigits, List.cons_append, List.nil_append,
      ht1, hf1, ht2, hf2, beq_self_eq_true, ↓reduceIte,
      show ([46] : List Nat).takeWhile (fun ch => ch != 101 && ch != 69) = [46] by decide,
      show ([46] : List Nat).filter isDigit = [] by decide,
      List.length_nil, Nat.zero_add, Nat.add_zero]
    have hsplit : (out.digits.take 1).length + (out.digits.drop 1).length = out.digits.length := by
      rw [← List.length_append, List.take_append_drop]
    omega
  dsimp only [Option.map]
  change some (mantissaDigits (format_float_short.dropDot body ++ [.chars (101 :: fmtExp (out.decpt - 1))])) = some (p + 1)
  rw [mantissaDigits_append (format_float_short.dropDot body) _ (by
    intro q hq c hc ch hch
    -- dropDot only removes empty pieces or a trailing 46, so chars stay bounded
    have hsub : ∀ l : List Piece, (∀ r ∈ l, ∀ c', r = .chars c' → ∀ ch' ∈ c', ch' ≠ 101 ∧ ch' ≠ 69) →
        ∀ r ∈ (format_float_short.dropDot.go l).reverse, ∀ c', r = .chars c' → ∀ ch' ∈ c', ch' ≠ 101 ∧ ch' ≠ 69 := by
      intro l; induction l with
      | nil => intro _ _ h; cases h
      | cons hd tl ih =>
        intro hl r hr c' hc' ch' hch'
        have htl : ∀ r ∈ tl, ∀ c', r = .chars c' → ∀ ch' ∈ c', ch' ≠ 101 ∧ ch' ≠ 69 :=
          fun r hr' => hl r (by simp [hr'])
        cases hd with
        | zeros n =>
          cases n with
          | zero => exact ih htl r hr c' hc' ch' hch'
          | succ m =>
            simp only [format_float_short.dropDot.go, List.reverse_cons, List.mem_append,
              List.mem_cons, List.not_mem_nil, or_false] at hr
            rcases hr with hr' | hr'
            · exact hl r (by simp [List.mem_reverse.1 hr']) c' hc' ch' hch'
            · subst hr'; cases hc'
        | chars cs =>
          cases cs with
          | nil => exact ih htl r hr c' hc' ch' hch'
          | cons y ys =>
            simp only [format_float_short.dropDot.go] at hr
            by_cases hlast : (y :: ys).getLast? = some 46
            · simp only [hlast, beq_self_eq_true, ↓reduceIte, List.reverse_cons, List.mem_append,
                List.mem_cons, List.not_mem_nil, or_false] at hr
              rcases hr with hr' | hr'
              · exact htl r (List.mem_reverse.1 hr') c' hc' ch' hch'
              · subst hr'; cases hc'
                exact hl (.chars (y :: ys)) (by simp) (y :: ys) rfl ch' (mem_of_mem_dropLast' hch')
            · simp only [show ((y :: ys).getLast? == some 46) = false by simp [hlast], Bool.false_eq_true,
                ↓reduceIte, List.reverse_cons, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hr
              rcases hr with hr' | hr'
              · exact htl r (List.mem_reverse.1 hr') c' hc' ch' hch'
              · subst hr'; cases hc'
                exact hl (.chars (y :: ys)) (by simp) (y :: ys) rfl ch' hch'
    exact hsub body.reverse (fun r hr => hno_body r (List.mem_reverse.1 hr)) q hq c hc ch hch)]
  rw [mantissaDigits_dropDot body hno_body, hmant_body]
  have hexp0 : mantissaDigits [.chars (101 :: fmtExp (out.decpt - 1))] = 0 := by
    simp [mantissaDigits]
  rw [hexp0, Nat.add_zero]

end PyLean.Binary64
