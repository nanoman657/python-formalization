import PyLean.Binary64.StrtodBig

/-!
Wave O5c (part 4a): bit/word helpers (`word0`/`word1`/`bndry_zero_iff`/`bndry_top_add_sulp`),
`sub_sulp_spec`, `sub_half_sulp_spec`, `dropDown_spec`, and `strtodStep` delta & `i1 ≤ 0`
exactness lemmas for `StrtodCorrectlyRounded`.
-/

namespace PyLean.Binary64

open F64

/-! ## Loop preconditions and bit/word lemmas -/

def LoopPre (V_t : Rat) (scale : Nat) : Prop :=
  0 < V_t ∧
  (scale = 0 → pw (-850) ≤ V_t) ∧
  (scale = 106 → V_t * pw 106 < pw (-590))

def SubGuard (rv : F64) (V_t : Rat) (scale : Nat) : Prop :=
  scale = 106 →
    (V_t * pw 106 < pw (-916) → rv.toRat ≤ pw (-916)) ∧
    (V_t * pw 106 < pw (-916) - pw (-969) → rv.bexp ≤ 106)

def StepDone (scale nd : Nat) (V : Rat) : Step → Prop
  | .brk rv' bcnd' =>
    if nd < bcnd' then
      ScaledValid rv' scale ∧ (scale = 106 → rv'.bexp < 1000) ∧
      rv'.toRat * pw (-(scale : Int)) ≤ V ∧
      V < (rv'.toRat + (sulp rv' scale).toRat) * pw (-(scale : Int)) +
          (sulp rv' scale).toRat * pw (-(scale : Int)) * pw (-1)
    else
      unscale rv' scale = ofRat V
  | .exit .undfl => ofRat V = d0
  | .exit .ovfl => overflowLimit ≤ V
  | _ => False

theorem stepDone_brk_eq {scale nd : Nat} {V : Rat} {rv' : F64} :
    StepDone scale nd V (.brk rv' nd) ↔ unscale rv' scale = ofRat V := by
  dsimp only [StepDone]; rw [ite_eq_right (by omega)]

theorem stepDone_brk_lt {scale nd bcnd : Nat} {V : Rat} {rv' : F64} (hlt : nd < bcnd) :
    StepDone scale nd V (.brk rv' bcnd) ↔
      ScaledValid rv' scale ∧ (scale = 106 → rv'.bexp < 1000) ∧
      rv'.toRat * pw (-(scale : Int)) ≤ V ∧
      V < (rv'.toRat + (sulp rv' scale).toRat) * pw (-(scale : Int)) +
          (sulp rv' scale).toRat * pw (-(scale : Int)) * pw (-1) := by
  dsimp only [StepDone]; rw [ite_eq_left hlt]

private theorem bexp_lt_2047 {x : F64} (hf : x.isFinite = true) : x.bexp < 2047 := by
  have hne := (isFinite_eq x).1 hf; unfold F64.bexp at hne ⊢; omega

private theorem f64_eq_of_bits {a b : F64} (h : a.bits = b.bits) : a = b := by
  cases a; cases b; cases h; rfl

private theorem pw_inj {a b : Int} (h : pw a = pw b) : a = b := by
  apply Classical.byContradiction; intro hne
  rcases Int.lt_or_gt_of_ne hne with hlt | hgt
  · exact Rat.ne_of_lt (pw_lt hlt) h
  · exact Rat.ne_of_gt (pw_lt hgt) h

private theorem f64_eq_of_toRat {a b : F64} (hfa : a.isFinite = true) (hfb : b.isFinite = true)
    (_hsa : a.sign = false) (_hsb : b.sign = false) (hnza : a.isZero = false) (_hnzb : b.isZero = false)
    (htr : a.toRat = b.toRat) : a = b :=
  toRat_inj hfa hfb hnza htr

private theorem ofRat_toRat_of_finite {a : F64} (hf : a.isFinite = true) (hs : a.sign = false)
    (hnz : a.isZero = false) : ofRat a.toRat = a := by
  have htr_eq : a.toRat = (a.mant : Rat) * pw a.lsbExp := by
    rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
  have hnn : 0 ≤ a.toRat := by
    rw [htr_eq]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
  have hne : a.toRat ≠ 0 := fun h => by rw [(isZero_iff_toRat hf).2 h] at hnz; cases hnz
  have hpos : 0 < a.toRat := Rat.lt_of_le_of_ne hnn hne.symm
  have hbe_lt : a.bexp < 2047 := bexp_lt_2047 hf
  have hlt_ov : a.toRat < overflowLimit := by
    have hm_le : (a.mant : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) :=
      Rat.natCast_le_natCast.2 (Nat.le_sub_one_of_lt (mant_lt a))
    have hl_le : pw a.lsbExp ≤ pw 971 := pw_le (by unfold F64.lsbExp; omega)
    have hle1 : a.toRat ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
      rw [htr_eq]
      exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hm_le (Rat.le_of_lt (pw_pos _)))
        (Rat.mul_le_mul_of_nonneg_left hl_le (by decide +kernel))
    unfold overflowLimit
    rw [show (971 : Int) = 1 + 970 by decide, pw_add, pw_one, ← Rat.mul_assoc] at hle1
    exact rat_lt_of_le_of_lt hle1
      (Rat.mul_lt_mul_of_pos_right (by decide +kernel) (pw_pos 970))
  have habs_lt : Rat.abs a.toRat < overflowLimit := by rwa [abs_of_nonneg hnn]
  have hof_f : (ofRat a.toRat).isFinite = true := (ofRat_isFinite a.toRat).2 habs_lt
  have hof_tr : (ofRat a.toRat).toRat = a.toRat := ofRat_exact (toRat_rep hf) habs_lt
  exact toRat_inj hof_f hf (by
    cases hc : (ofRat a.toRat).isZero
    · rfl
    · have := (isZero_iff_toRat hof_f).1 hc; rw [hof_tr] at this; exact absurd this (Rat.ne_of_gt hpos)) hof_tr

private theorem sub_of_finite {x y : F64} (hx : x.isFinite = true) (hy : y.isFinite = true) :
    F64.sub x y = if x.toRat - y.toRat = 0 then F64.zero (x.sign && !y.sign) else ofRat (x.toRat - y.toRat) := by
  unfold F64.sub
  have hy_f : y.neg.isFinite = true := by rw [neg_isFinite]; exact hy
  rw [add_of_finite hx hy_f, toRat_neg, (neg_fields y).1]
  have h : x.toRat + -y.toRat = x.toRat - y.toRat := by grind
  rw [h]

private theorem rat_add_self (a : Rat) : a + a = 2 * a := by grind
private theorem rat_sub_le_of_le {a b c : Rat} (h : a - b ≤ c) : a - c ≤ b := by grind
private theorem rat_lt_sub_of_lt {a b c : Rat} (h : c < a - b) : b < a - c := by grind
private theorem rat_sub_lt_of_le_pos {a b c : Rat} (h : a ≤ c) (hb : 0 < b) : a - b < c := by grind
private theorem rat_sub_two_add {a b c : Rat} (h : a < b - c) : a < (b - (c + c)) + c := by grind
private theorem rat_two_sub_one (a : Rat) : 2 * a - a = a := by grind
private theorem rat_sub_add_cancel (a b : Rat) : a - b + b = a := by grind

private theorem bits_decomp_of_sign_false {x : F64} (hs : x.sign = false) :
    x.bits = x.bexp * 2 ^ 52 + x.frac := by
  have hlt : x.bits < 2 ^ 63 := by
    unfold F64.sign at hs; simp only [decide_eq_false_iff_not, Nat.not_le] at hs; exact hs
  have hdiv : x.bits / 2 ^ 52 < 2048 :=
    Nat.div_lt_of_lt_mul (by rwa [show 2 ^ 52 * 2048 = 2 ^ 63 by decide])
  unfold F64.bexp F64.frac
  rw [Nat.mod_eq_of_lt hdiv, Nat.mul_comm, Nat.div_add_mod]

private theorem testBit_false_of_lt {n k : Nat} (h : n < 2 ^ k) : n.testBit k = false := by
  unfold Nat.testBit; rw [Nat.shiftRight_eq_div_pow, Nat.div_eq_of_lt h]; rfl

theorem word0_eq_of_sign_false {rv : F64} (hs : rv.sign = false) :
    word0 rv = rv.bexp * 2 ^ 20 + rv.frac / 2 ^ 32 := by
  have hlt := rv.isLt
  have hbits : rv.bits < 2 ^ 63 := by
    unfold F64.sign at hs; simp only [decide_eq_false_iff_not, Nat.not_le] at hs; exact hs
  have hdecomp : rv.bits = rv.bexp * 2 ^ 52 + rv.frac := by
    unfold F64.bexp F64.frac
    have hdiv : rv.bits / 2 ^ 52 < 2048 := by omega
    rw [Nat.mod_eq_of_lt hdiv, Nat.mul_comm, Nat.div_add_mod]
  unfold word0
  rw [hdecomp, show 2 ^ 52 = 2 ^ 20 * 2 ^ 32 by decide, ← Nat.mul_assoc,
    Nat.mul_comm (rv.bexp * 2 ^ 20), Nat.mul_add_div (by decide : 0 < 2 ^ 32)]

theorem word1_eq_frac_mod (rv : F64) : word1 rv = rv.frac % 2 ^ 32 := by
  unfold word1 F64.frac
  have h52 : 2 ^ 52 = 2 ^ 32 * 2 ^ 20 := by decide
  rw [h52, Nat.mod_mul_right_mod]

theorem word0_exp_mask_eq {rv : F64} (hs : rv.sign = false) :
    word0 rv &&& Exp_mask = rv.bexp * Exp_msk1 := by
  rw [word0_eq_of_sign_false hs]
  have hfl : rv.frac / 2 ^ 32 < 2 ^ 20 := by unfold F64.frac; omega
  have hbe : rv.bexp < 2 ^ 11 := by unfold F64.bexp; omega
  have h1 : rv.bexp * 2 ^ 20 + rv.frac / 2 ^ 32 = 2 ^ 20 * rv.bexp + rv.frac / 2 ^ 32 := by omega
  rw [h1, Nat.two_pow_add_eq_or_of_lt hfl]
  have hEm : Exp_mask = 2 ^ 20 * (2 ^ 11 - 1) := by decide
  have hEk : Exp_msk1 = 2 ^ 20 := by decide
  rw [hEm, hEk]
  apply Nat.eq_of_testBit_eq; intro i
  simp only [Nat.testBit_and, Nat.testBit_or, Nat.mul_comm (2 ^ 20)]
  rw [show rv.bexp * 2 ^ 20 = rv.bexp <<< 20 by simp [Nat.shiftLeft_eq],
    show (2 ^ 11 - 1) * 2 ^ 20 = (2 ^ 11 - 1) <<< 20 by simp [Nat.shiftLeft_eq]]
  simp only [Nat.testBit_shiftLeft]
  by_cases hi : i < 20
  · simp [Nat.not_le.2 hi]
  · have hge : 20 ≤ i := by omega
    have hf0 : (rv.frac / 2 ^ 32).testBit i = false :=
      testBit_false_of_lt (Nat.lt_of_lt_of_le hfl (Nat.pow_le_pow_right (by decide) hge))
    by_cases hi31 : i < 31
    · have h11 : (2 ^ 11 - 1).testBit (i - 20) = true := by
        rw [Nat.testBit_two_pow_sub_one]; simp [show i - 20 < 11 by omega]
      simp [hge, hf0, h11]
    · have hb0 : rv.bexp.testBit (i - 20) = false :=
        testBit_false_of_lt (Nat.lt_of_lt_of_le hbe (Nat.pow_le_pow_right (by decide) (by omega)))
      simp [hge, hf0, hb0]

theorem word0_exp_div_eq {rv : F64} (hs : rv.sign = false) :
    (word0 rv &&& Exp_mask) / 2 ^ Exp_shift = rv.bexp := by
  rw [word0_exp_mask_eq hs, show Exp_msk1 = 2 ^ Exp_shift by decide, Nat.mul_div_cancel _ (by decide)]

theorem word0_bndry_mask_eq {rv : F64} (hs : rv.sign = false) :
    word0 rv &&& Bndry_mask = rv.frac / 2 ^ 32 := by
  rw [word0_eq_of_sign_false hs]
  have hfl : rv.frac / 2 ^ 32 < 2 ^ 20 := by unfold F64.frac; omega
  have h1 : rv.bexp * 2 ^ 20 + rv.frac / 2 ^ 32 = 2 ^ 20 * rv.bexp + rv.frac / 2 ^ 32 := by omega
  rw [h1, Nat.two_pow_add_eq_or_of_lt hfl]
  have hBm : Bndry_mask = 2 ^ 20 - 1 := by decide
  rw [hBm, Nat.and_two_pow_sub_one_eq_mod, ← Nat.two_pow_add_eq_or_of_lt hfl,
    Nat.mul_add_mod, Nat.mod_eq_of_lt hfl]

theorem bndry_zero_iff {rv : F64} (hs : rv.sign = false) :
    (word1 rv = 0 ∧ (word0 rv &&& Bndry_mask) = 0) ↔ rv.frac = 0 := by
  rw [word1_eq_frac_mod, word0_bndry_mask_eq hs]; omega

theorem bndry_zero_bool_iff {rv : F64} (hs : rv.sign = false) :
    ((word1 rv == 0 && (word0 rv &&& Bndry_mask) == 0) = true) ↔ rv.frac = 0 := by
  simp only [Bool.and_eq_true, beq_iff_eq]; exact bndry_zero_iff hs

theorem bndry_nonzero_bool_iff {rv : F64} (hs : rv.sign = false) :
    ((word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0) = true) ↔ rv.frac ≠ 0 := by
  simp only [Bool.or_eq_true, bne_iff_ne]
  have h := bndry_zero_iff hs
  constructor
  · intro h1 hf; rcases h1 with h1 | h1
    · exact h1 (h.2 hf).1
    · exact h1 (h.2 hf).2
  · intro hne
    by_cases h1 : word1 rv = 0
    · right; intro h2; exact hne (h.1 ⟨h1, h2⟩)
    · left; exact h1

theorem sulp_pos_of_scaled {rv : F64} {scale : Nat} (hv : ScaledValid rv scale) :
    0 < (sulp rv scale).toRat := by
  have hsulp := sulp_toRat_of_scaled hv
  have hp : 0 < (sulp rv scale).toRat * pw (-(scale : Int)) := by
    rw [hsulp.2.2]; split
    · exact pw_pos _
    · split
      · exact pw_pos _
      · split <;> exact pw_pos _
  have hm := Rat.mul_pos hp (pw_pos (scale : Int))
  rwa [Rat.mul_assoc, ← pw_add, Int.add_left_neg, pw_zero, Rat.mul_one] at hm

theorem rv_lt_pow53_sulp {rv : F64} {scale : Nat} (hv : ScaledValid rv scale) :
    rv.toRat < pw 53 * (sulp rv scale).toRat := by
  have hsulp := sulp_toRat_of_scaled hv
  rcases hv.2.2 with ⟨rfl, hbe1⟩ | ⟨rfl, rfl | ⟨hblo, hbhi, _⟩⟩
  · have hsu : (sulp rv 0).toRat = pw rv.lsbExp := by
      have h := hsulp.2.2; simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero,
        pw_zero, Rat.mul_one, ↓reduceIte] at h; exact h
    rw [hsu, toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide),
      show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
    exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt rv)) (pw_pos _)
  · rw [d0_facts.2.2.2.2.2.2.2]
    exact Rat.mul_pos (pw_pos 53) (sulp_pos_of_scaled hv)
  · have hne : rv ≠ d0 := by
      intro hc; have := congrArg F64.bexp hc; rw [d0_facts.2.2.1] at this; omega
    have hsu_ge : pw rv.lsbExp ≤ (sulp rv 106).toRat := by
      have h := hsulp.2.2
      simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne] at h
      have h2 := congrArg (· * pw 106) h
      simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
        pw_zero, Rat.mul_one] at h2
      rw [h2]; split
      · rw [← pw_add]; apply pw_le; unfold F64.lsbExp; omega
      · rw [← pw_add, show rv.lsbExp - 106 + 106 = rv.lsbExp by omega]; exact Rat.le_refl
    have hlt : rv.toRat < pw 53 * pw rv.lsbExp := by
      rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide),
        show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
      exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt rv)) (pw_pos _)
    exact rat_lt_of_lt_of_le hlt (Rat.mul_le_mul_of_nonneg_left hsu_ge (Rat.le_of_lt (pw_pos 53)))

theorem scaledValid_bexp_bound {rv : F64} {scale : Nat} {V_t : Rat}
    (hv : ScaledValid rv scale) (hlp : LoopPre V_t scale)
    (herr : Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ 65 * (sulp rv scale).toRat) :
    (scale = 0 → 160 ≤ rv.bexp) ∧ (scale = 106 → rv.bexp ≤ 500) := by
  have hsulp := sulp_toRat_of_scaled hv
  constructor
  · intro hsc0
    subst hsc0
    have hVt := hlp.2.1 rfl
    have hsu_eq : (sulp rv 0).toRat = pw rv.lsbExp := by
      have h := hsulp.2.2; simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero, pw_zero,
        Rat.mul_one, ↓reduceIte] at h; exact h
    rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, hsu_eq] at herr
    have hrv_ge : V_t - 65 * pw rv.lsbExp ≤ rv.toRat := by
      have h1 : V_t - rv.toRat ≤ Rat.abs (rv.toRat - V_t) := by
        rw [abs_eq_ite]; split <;> grind
      have h2 := Rat.le_trans h1 herr; grind
    apply Classical.byContradiction; intro hlt
    have hbe : rv.bexp < 160 := Nat.not_le.1 hlt
    have hrv_lt : rv.toRat < pw (-863) := by
      rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
      have hm : (rv.mant : Rat) < pw 53 := by
        rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
        exact Rat.natCast_lt_natCast.2 (mant_lt rv)
      have hl : rv.lsbExp ≤ -916 := by unfold F64.lsbExp; omega
      exact rat_lt_of_lt_of_le (Rat.mul_lt_mul_of_pos_right hm (pw_pos _))
        (by rw [← pw_add]; exact pw_le (by omega))
    have hsu_lt : 65 * pw rv.lsbExp ≤ pw (-900) := by
      have hl : rv.lsbExp ≤ -916 := by unfold F64.lsbExp; omega
      have h65 : (65 : Rat) ≤ pw 7 := by decide +kernel
      calc (65 : Rat) * pw rv.lsbExp ≤ pw 7 * pw (-916) :=
            Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h65 (Rat.le_of_lt (pw_pos _)))
              (Rat.mul_le_mul_of_nonneg_left (pw_le hl) (Rat.le_of_lt (pw_pos 7)))
        _ = pw (-909) := by rw [← pw_add]; rfl
        _ ≤ pw (-900) := pw_le (by decide)
    have hlo : pw (-850) - pw (-900) ≤ rv.toRat := by
      have h1 : pw (-850) - pw (-900) ≤ V_t - 65 * pw rv.lsbExp := by grind
      exact Rat.le_trans h1 hrv_ge
    have hgap : pw (-863) < pw (-850) - pw (-900) := by
      have h1 : pw (-863) + pw (-900) < pw (-850) := by
        have ha : pw (-863) ≤ pw (-852) := pw_le (by decide)
        have hb : pw (-900) ≤ pw (-852) := pw_le (by decide)
        have hc : pw (-852) + pw (-852) = pw (-851) := by
          rw [rat_add_self, show (-851 : Int) = 1 + -852 by decide, pw_add, pw_one]
        have hc_le : pw (-863) + pw (-900) ≤ pw (-851) := by rw [← hc]; exact rat_add_le_add ha hb
        exact rat_lt_of_le_of_lt hc_le (pw_lt (by decide))
      grind
    exact Rat.not_lt.2 hlo (rat_lt_trans hrv_lt hgap)
  · intro hsc106
    subst hsc106
    have hVt := hlp.2.2 rfl
    apply Classical.byContradiction; intro hgt
    have hbe : 500 < rv.bexp := Nat.not_le.1 hgt
    have hne0 : rv ≠ d0 := by
      intro hc; have := congrArg F64.bexp hc; rw [d0_facts.2.2.1] at this; omega
    have hsu_eq : (sulp rv 106).toRat = pw rv.lsbExp := by
      have h := hsulp.2.2
      simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne0,
        show ¬ rv.bexp < 107 by omega] at h
      have h2 := congrArg (· * pw 106) h
      simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
        pw_zero, Rat.mul_one, show rv.lsbExp - 106 + 106 = rv.lsbExp by omega] at h2
      exact h2
    rw [hsu_eq] at herr
    have hrv_le : rv.toRat ≤ V_t * pw 106 + 65 * pw rv.lsbExp := by
      have h1 : rv.toRat - V_t * pw 106 ≤ Rat.abs (rv.toRat - V_t * pw 106) := by
        rw [abs_eq_ite]; split <;> grind
      have h2 := Rat.le_trans h1 herr; grind
    have hrv_ge : pw (rv.lsbExp + 52) ≤ rv.toRat := by
      rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide), pw_add,
        show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
      have hm : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
      exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _))
    have hsu_le : 65 * pw rv.lsbExp ≤ pw (rv.lsbExp + 51) := by
      have h65 : (65 : Rat) ≤ pw 51 := by decide +kernel
      rw [pw_add, Rat.mul_comm (pw rv.lsbExp)]
      exact Rat.mul_le_mul_of_nonneg_right h65 (Rat.le_of_lt (pw_pos _))
    have hdiff_ge : pw (rv.lsbExp + 51) ≤ V_t * pw 106 := by
      have h2 : pw (rv.lsbExp + 51) + pw (rv.lsbExp + 51) = pw (rv.lsbExp + 52) := by
        rw [rat_add_self, show rv.lsbExp + 52 = 1 + (rv.lsbExp + 51) by omega, pw_add 1, pw_one]
      grind
    have hge590 : pw (-590) ≤ pw (rv.lsbExp + 51) := by
      apply pw_le; unfold F64.lsbExp; omega
    exact Rat.not_lt.2 (Rat.le_trans hge590 hdiff_ge) hVt

/-! ## `bndry_top_add_sulp`, `sub_sulp_spec`, `sub_half_sulp_spec`, `dropDown_spec` -/

private theorem mkWords_exp_only {e : Nat} (he1 : 1 ≤ e) (he2 : e ≤ 2046) :
    let d := mkWords (e * Exp_msk1) 0
    d.isFinite = true ∧ d.sign = false ∧ d.bexp = e ∧ d.frac = 0 ∧
    d.mant = 2 ^ 52 ∧ d.toRat = pw ((e : Int) - 1023) := by
  have hEk : Exp_msk1 = 2 ^ 20 := by decide
  have hbits : (mkWords (e * Exp_msk1) 0).bits = e * 2 ^ 52 := by
    unfold mkWords; rw [hEk, Nat.add_zero, bits_ofBits_of_lt (by omega)]
    rw [Nat.mul_assoc, show 2 ^ 20 * 2 ^ 32 = 2 ^ 52 by decide]
  have hb : (mkWords (e * Exp_msk1) 0).bexp = e := by
    show (mkWords (e * Exp_msk1) 0).bits / 2 ^ 52 % 2048 = e; rw [hbits]; omega
  have hfr : (mkWords (e * Exp_msk1) 0).frac = 0 := by
    show (mkWords (e * Exp_msk1) 0).bits % 2 ^ 52 = 0; rw [hbits]; omega
  have hs : (mkWords (e * Exp_msk1) 0).sign = false := by
    show decide (2 ^ 63 ≤ (mkWords (e * Exp_msk1) 0).bits) = false; rw [hbits]; simp; omega
  have hf : (mkWords (e * Exp_msk1) 0).isFinite = true := by rw [isFinite_eq, hb]; omega
  have hm : (mkWords (e * Exp_msk1) 0).mant = 2 ^ 52 := by
    unfold F64.mant; rw [ite_eq_right (by omega), hfr, Nat.add_zero]
  have htr : (mkWords (e * Exp_msk1) 0).toRat = pw ((e : Int) - 1023) := by
    rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hm]
    unfold F64.lsbExp
    rw [← pw_natCast 52, ← pw_add]
    congr 1; omega
  exact ⟨hf, hs, hb, hfr, hm, htr⟩

private theorem mkWords_bndry_all_ones {e : Nat} (he1 : 1 ≤ e) (he2 : e ≤ 2046) :
    let d := mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff
    d.isFinite = true ∧ d.sign = false ∧ d.bexp = e ∧ d.frac = 2 ^ 52 - 1 ∧
    d.mant = 2 ^ 53 - 1 ∧ d.toRat = ((2 ^ 53 - 1 : Nat) : Rat) * pw ((e : Int) - 1075) := by
  have hEk : Exp_msk1 = 2 ^ 20 := by decide
  have hBm : Bndry_mask = 2 ^ 20 - 1 := by decide
  have hor : (e * Exp_msk1) ||| Bndry_mask = e * 2 ^ 20 + (2 ^ 20 - 1) := by
    rw [hEk, hBm, Nat.mul_comm e, ← Nat.two_pow_add_eq_or_of_lt (by decide : 2 ^ 20 - 1 < 2 ^ 20)]
  have hbits : (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).bits = e * 2 ^ 52 + (2 ^ 52 - 1) := by
    unfold mkWords; rw [hor]
    have hlt : (e * 2 ^ 20 + (2 ^ 20 - 1)) * 2 ^ 32 + 0xffffffff < 2 ^ 64 := by omega
    rw [bits_ofBits_of_lt hlt]; omega
  have hb : (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).bexp = e := by
    show (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).bits / 2 ^ 52 % 2048 = e
    rw [hbits]; omega
  have hfr : (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).frac = 2 ^ 52 - 1 := by
    show (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).bits % 2 ^ 52 = 2 ^ 52 - 1
    rw [hbits]; omega
  have hs : (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).sign = false := by
    show decide (2 ^ 63 ≤ (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).bits) = false
    rw [hbits]; simp; omega
  have hf : (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).isFinite = true := by
    rw [isFinite_eq, hb]; omega
  have hm : (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).mant = 2 ^ 53 - 1 := by
    unfold F64.mant; rw [ite_eq_right (by omega), hfr]
  have htr : (mkWords ((e * Exp_msk1) ||| Bndry_mask) 0xffffffff).toRat =
      ((2 ^ 53 - 1 : Nat) : Rat) * pw ((e : Int) - 1075) := by
    rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hm]
    unfold F64.lsbExp; rw [hb, show max e 1 = e by omega]
  exact ⟨hf, hs, hb, hfr, hm, htr⟩

private theorem ofBits_sub_exact {rv : F64} {step : Nat}
    (hf : rv.isFinite = true) (hs : rv.sign = false) (hbe1 : 1 ≤ rv.bexp)
    (hst : 1 ≤ step) (hle : step ≤ rv.frac) :
    let r := F64.ofBits (rv.bits - step)
    r.isFinite = true ∧ r.sign = false ∧ r.bexp = rv.bexp ∧ r.frac = rv.frac - step ∧
    r.mant = rv.mant - step ∧ r.lsbExp = rv.lsbExp ∧
    r.toRat = rv.toRat - (step : Rat) * pw rv.lsbExp := by
  have hlt := rv.isLt
  have hbits_lt : rv.bits < 2 ^ 63 := by
    unfold F64.sign at hs; simp only [decide_eq_false_iff_not, Nat.not_le] at hs; exact hs
  have hdecomp : rv.bits = rv.bexp * 2 ^ 52 + rv.frac := by
    unfold F64.bexp F64.frac
    have hdiv : rv.bits / 2 ^ 52 < 2048 := by omega
    rw [Nat.mod_eq_of_lt hdiv, Nat.mul_comm, Nat.div_add_mod]
  have hr_bits : (F64.ofBits (rv.bits - step)).bits = rv.bexp * 2 ^ 52 + (rv.frac - step) := by
    rw [bits_ofBits_of_lt (by omega)]; omega
  have hbe_lt : rv.bexp < 2047 := bexp_lt_2047 hf
  have hfr_lt : rv.frac < 2 ^ 52 := by unfold F64.frac; omega
  have hrb : (F64.ofBits (rv.bits - step)).bexp = rv.bexp := by
    show (F64.ofBits (rv.bits - step)).bits / 2 ^ 52 % 2048 = rv.bexp; rw [hr_bits]; omega
  have hrfr : (F64.ofBits (rv.bits - step)).frac = rv.frac - step := by
    show (F64.ofBits (rv.bits - step)).bits % 2 ^ 52 = rv.frac - step; rw [hr_bits]; omega
  have hrs : (F64.ofBits (rv.bits - step)).sign = false := by
    show decide (2 ^ 63 ≤ (F64.ofBits (rv.bits - step)).bits) = false; rw [hr_bits]; simp; omega
  have hrf : (F64.ofBits (rv.bits - step)).isFinite = true := by
    rw [isFinite_eq, hrb]; omega
  have hrm : (F64.ofBits (rv.bits - step)).mant = rv.mant - step := by
    unfold F64.mant; rw [ite_eq_right (by omega), ite_eq_right (by omega), hrfr]; omega
  have hrl : (F64.ofBits (rv.bits - step)).lsbExp = rv.lsbExp := by
    unfold F64.lsbExp; rw [hrb]
  have htr : (F64.ofBits (rv.bits - step)).toRat = rv.toRat - (step : Rat) * pw rv.lsbExp := by
    rw [toRat_of_finite hrf, toRat_of_finite hf, hrs, hs, ite_eq_right (by decide),
      ite_eq_right (by decide), hrm, hrl]
    have hm_ge : step ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
    have hsub : ((rv.mant - step : Nat) : Rat) = (rv.mant : Rat) - (step : Rat) := by
      have h1 : (rv.mant - step) + step = rv.mant := Nat.sub_add_cancel hm_ge
      have h2 := congrArg (fun n : Nat => (n : Rat)) h1
      rw [Rat.natCast_add] at h2; grind
    rw [hsub, rat_sub_mul]
  exact ⟨hrf, hrs, hrb, hrfr, hrm, hrl, htr⟩

private theorem bigMax_add_sulp_not_finite :
    (F64.add (mkWords Big0 Big1) (sulp (mkWords Big0 Big1) 0)).isFinite = false := by
  have hbm := bigMax_facts
  have hv_bm : ScaledValid (mkWords Big0 Big1) 0 :=
    ⟨hbm.1, hbm.2.1, Or.inl ⟨rfl, by rw [hbm.2.2.1]; decide⟩⟩
  have hsu := sulp_toRat_of_scaled hv_bm
  have hsu_v : (sulp (mkWords Big0 Big1) 0).toRat = pw 971 := by
    have h := hsu.2.2
    simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero, pw_zero, Rat.mul_one, ↓reduceIte] at h
    rw [h, hbm.2.2.2.2.2.1]
  have hsum : (mkWords Big0 Big1).toRat + (sulp (mkWords Big0 Big1) 0).toRat = pw 1024 := by
    rw [toRat_of_finite hbm.1, hbm.2.1, ite_eq_right (by decide), hbm.2.2.2.2.1, hbm.2.2.2.2.2.1, hsu_v]
    have hc : ((2 ^ 53 - 1 : Nat) : Rat) + 1 = ((2 ^ 53 : Nat) : Rat) := by decide +kernel
    conv => lhs; rhs; rw [← Rat.one_mul (pw 971)]
    rw [← Rat.add_mul, hc, ← pw_natCast 53, ← pw_add]; exact congrArg pw (by decide)
  rw [add_of_finite hbm.1 hsu.1, hsum, ite_eq_right (Rat.ne_of_gt (pw_pos 1024))]
  have hge : overflowLimit ≤ pw 1024 := by
    unfold overflowLimit
    rw [show (1024 : Int) = ((54 : Nat) : Int) + 970 by decide, pw_add, pw_natCast]
    exact Rat.mul_le_mul_of_nonneg_right (by decide +kernel) (Rat.le_of_lt (pw_pos 970))
  rw [ofRat_inf_of_ge hge]; exact inf_isFinite false

theorem bndry_top_add_sulp {rv : F64} {scale : Nat}
    (hv : ScaledValid rv scale) (hne : rv ≠ d0) (h106_hi : scale = 106 → rv.bexp < 1000)
    (hb0 : (word0 rv &&& Bndry_mask) = Bndry_mask) (hb1 : word1 rv = word1Top rv scale) :
    mkWords ((word0 rv &&& Exp_mask) + Exp_msk1) 0 = F64.add rv (sulp rv scale) ∧
    (unscale rv scale).mant % 2 = 1 := by
  have hsulp := sulp_toRat_of_scaled hv
  have hadd := add_sulp_spec hv h106_hi
  have hu := unscale_spec hv
  have hw0e : word0 rv &&& Exp_mask = rv.bexp * Exp_msk1 := word0_exp_mask_eq hv.2.1
  have hfr_hi : rv.frac / 2 ^ 32 = 2 ^ 20 - 1 := by
    rw [← word0_bndry_mask_eq hv.2.1, hb0]; decide
  have hfr_lo : rv.frac % 2 ^ 32 = word1Top rv scale := by rw [← word1_eq_frac_mod, hb1]
  have hbe_lt : rv.bexp < 2047 := bexp_lt_2047 hv.1
  have hbe1 : 1 ≤ rv.bexp := by
    rcases hv.2.2 with ⟨_, h⟩ | ⟨_, h | ⟨h, _, _⟩⟩
    · omega
    · exact absurd h hne
    · omega
  have hadd_eq : mkWords ((word0 rv &&& Exp_mask) + Exp_msk1) 0 = F64.add rv (sulp rv scale) := by
    rcases hadd with ⟨rfl, rfl, hinf⟩ | ⟨hv', hne', hr_val, _, _⟩
    · rw [hinf, hw0e]
      have hbe_max : (mkWords Big0 Big1).bexp = 2046 := bigMax_facts.2.2.1
      rw [hbe_max]; decide +kernel
    · have hbe_lt2046 : rv.bexp < 2046 := by
        rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h | ⟨_, _, _⟩⟩
        · by_cases h2046 : rv.bexp = 2046
          · exfalso
            have hwt : word1Top rv 0 = 0xffffffff := by unfold word1Top; simp
            rw [hwt] at hfr_lo
            have hfr_eq : rv.frac = 2 ^ 52 - 1 := by omega
            have hrv_max : rv = mkWords Big0 Big1 := by
              apply f64_eq_of_bits
              rw [bits_decomp_of_sign_false hv.2.1, h2046, hfr_eq]; decide +kernel
            rw [hrv_max] at hv'
            exact Bool.noConfusion (bigMax_add_sulp_not_finite.symm.trans hv'.1)
          · omega
        · exact absurd h hne
        · have := h106_hi rfl; omega
      have hmk := mkWords_exp_only (e := rv.bexp + 1) (by omega) (by omega)
      have hsum_eq : (rv.bexp + 1) * Exp_msk1 = (word0 rv &&& Exp_mask) + Exp_msk1 := by
        rw [hw0e, Nat.add_mul, Nat.one_mul]
      rw [← hsum_eq]
      have hnz : (F64.add rv (sulp rv scale)).isZero = false := by
        cases hc : (F64.add rv (sulp rv scale)).isZero
        · rfl
        · exact absurd (by rw [eq_zero_of_isZero hc, hv'.2.1]; rfl) hne'
      have hmk_nz : (mkWords ((rv.bexp + 1) * Exp_msk1) 0).isZero = false := by
        cases hc : (mkWords ((rv.bexp + 1) * Exp_msk1) 0).isZero
        · rfl
        · have h0 := congrArg F64.bexp (eq_zero_of_isZero hc)
          rw [hmk.2.2.1, show (F64.zero (mkWords ((rv.bexp + 1) * Exp_msk1) 0).sign).bexp = 0 by
            cases (mkWords ((rv.bexp + 1) * Exp_msk1) 0).sign <;> decide +kernel] at h0
          omega
      apply f64_eq_of_toRat hmk.1 hv'.1 hmk.2.1 hv'.2.1 hmk_nz hnz
      rw [hmk.2.2.2.2.2, hr_val]
      have hrv_tr : rv.toRat = (rv.mant : Rat) * pw ((rv.bexp : Int) - 1075) := by
        rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
        unfold F64.lsbExp; rw [show max rv.bexp 1 = rv.bexp by omega]
      have hmant_eq : rv.mant = 2 ^ 52 + rv.frac := by
        unfold F64.mant; rw [ite_eq_right (by omega)]
      have hpw_top : pw (((rv.bexp + 1 : Nat) : Int) - 1023) = ((2 ^ 53 : Nat) : Rat) * pw ((rv.bexp : Int) - 1075) := by
        rw [← pw_natCast 53, ← pw_add]; congr 1; omega
      rw [hpw_top, hrv_tr, hmant_eq]
      rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h | ⟨hblo, hbhi, hdvd⟩⟩
      · have hwt : word1Top rv 0 = 0xffffffff := by unfold word1Top; simp
        rw [hwt] at hfr_lo
        have hfr_v : rv.frac = 2 ^ 52 - 1 := by omega
        have hsu_v : (sulp rv 0).toRat = pw ((rv.bexp : Int) - 1075) := by
          have h := hsulp.2.2
          simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero, pw_zero, Rat.mul_one, ↓reduceIte] at h
          rw [h]; unfold F64.lsbExp; rw [show max rv.bexp 1 = rv.bexp by omega]
        rw [hfr_v, hsu_v]
        have hc : ((2 ^ 52 + (2 ^ 52 - 1) : Nat) : Rat) + 1 = ((2 ^ 53 : Nat) : Rat) := by decide +kernel
        conv => rhs; rhs; rw [← Rat.one_mul (pw ((rv.bexp : Int) - 1075))]
        rw [← Rat.add_mul, hc]
      · exact absurd h hne
      · by_cases h107 : 107 ≤ rv.bexp
        · have hwt : word1Top rv 106 = 0xffffffff := by
            unfold word1Top; rw [hw0e]
            have hnd : ¬ (rv.bexp * Exp_msk1 ≤ 2 * P * Exp_msk1) := by
              rw [show Exp_msk1 = 2 ^ 20 by decide, show P = 53 by rfl]; omega
            simp [hnd]
          rw [hwt] at hfr_lo
          have hfr_v : rv.frac = 2 ^ 52 - 1 := by omega
          have hsu_v : (sulp rv 106).toRat = pw ((rv.bexp : Int) - 1075) := by
            have h := hsulp.2.2
            simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne,
              show ¬ rv.bexp < 107 by omega] at h
            have h2 := congrArg (· * pw 106) h
            simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
              pw_zero, Rat.mul_one, show rv.lsbExp - 106 + 106 = rv.lsbExp by omega] at h2
            rw [h2]; unfold F64.lsbExp; rw [show max rv.bexp 1 = rv.bexp by omega]
          rw [hfr_v, hsu_v]
          have hc : ((2 ^ 52 + (2 ^ 52 - 1) : Nat) : Rat) + 1 = ((2 ^ 53 : Nat) : Rat) := by decide +kernel
          conv => rhs; rhs; rw [← Rat.one_mul (pw ((rv.bexp : Int) - 1075))]
          rw [← Rat.add_mul, hc]
        · have hlt107 : rv.bexp < 107 := by omega
          have hdvd' : 2 ^ (107 - rv.bexp) ∣ rv.mant := hdvd hlt107
          have hsu_v : (sulp rv 106).toRat = ((2 ^ (107 - rv.bexp) : Nat) : Rat) * pw ((rv.bexp : Int) - 1075) := by
            have h := hsulp.2.2
            simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, hlt107, ↓reduceIte] at h
            have h2 := congrArg (· * pw 106) h
            simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
              pw_zero, Rat.mul_one] at h2
            rw [h2, ← pw_natCast (107 - rv.bexp), ← pw_add]; congr 1; omega
          have hwt : word1Top rv 106 = (0xffffffff * 2 ^ (107 - rv.bexp)) % 2 ^ 32 := by
            unfold word1Top; rw [hw0e]
            have hle : rv.bexp * Exp_msk1 ≤ 2 * P * Exp_msk1 := by
              rw [show Exp_msk1 = 2 ^ 20 by decide, show P = 53 by rfl]; omega
            have hdiv : rv.bexp * Exp_msk1 / 2 ^ Exp_shift = rv.bexp := by
              rw [show Exp_msk1 = 2 ^ Exp_shift by decide, Nat.mul_div_cancel _ (by decide)]
            simp only [show (106 != 0) = true by decide, hle, decide_true, Bool.and_self, ↓reduceIte,
              hdiv, show 2 * P + 1 = 107 by decide]
            rw [show (0xffffffff : Nat) = 2 ^ 32 - 1 by decide, Nat.and_comm,
              Nat.and_two_pow_sub_one_eq_mod, Nat.mod_mod]
          rw [hwt] at hfr_lo
          have hstep_le32 : 107 - rv.bexp ≤ 32 := by
            apply Classical.byContradiction; intro hgt32
            have hge33 : 33 ≤ 107 - rv.bexp := by omega
            have h0 : (0xffffffff * 2 ^ (107 - rv.bexp)) % 2 ^ 32 = 0 := by
              rw [show 107 - rv.bexp = (107 - rv.bexp - 32) + 32 by omega, Nat.pow_add, ← Nat.mul_assoc,
                Nat.mul_mod_left]
            rw [h0] at hfr_lo
            have hfr_v : rv.frac = (2 ^ 20 - 1) * 2 ^ 32 := by omega
            rw [hmant_eq, hfr_v] at hdvd'
            have hpow33 : 2 ^ 33 ∣ 2 ^ (107 - rv.bexp) := Nat.pow_dvd_pow 2 hge33
            have hdiv33 : 2 ^ 33 ∣ (2 ^ 52 + (2 ^ 20 - 1) * 2 ^ 32) := Nat.dvd_trans hpow33 hdvd'
            have hcalc : (2 ^ 52 + (2 ^ 20 - 1) * 2 ^ 32) % 2 ^ 33 ≠ 0 := by decide
            exact hcalc (Nat.mod_eq_zero_of_dvd hdiv33)
          have hmod_val : (0xffffffff * 2 ^ (107 - rv.bexp)) % 2 ^ 32 = 2 ^ 32 - 2 ^ (107 - rv.bexp) := by
            by_cases h32 : 107 - rv.bexp = 32
            · rw [h32]
            · have h1 : 0xffffffff * 2 ^ (107 - rv.bexp) =
                  (2 ^ (107 - rv.bexp) - 1) * 2 ^ 32 + (2 ^ 32 - 2 ^ (107 - rv.bexp)) := by
                have hle2 : 2 ^ (107 - rv.bexp) ≤ 2 ^ 32 := Nat.pow_le_pow_right (by decide) hstep_le32
                have hp1 : 1 ≤ 2 ^ (107 - rv.bexp) := Nat.one_le_two_pow
                have h32eq : (0xffffffff : Nat) + 1 = 2 ^ 32 := by decide
                have hsub1 : (2 ^ (107 - rv.bexp) - 1) * 2 ^ 32 + 2 ^ 32 = 2 ^ (107 - rv.bexp) * 2 ^ 32 := by
                  rw [Nat.sub_mul, Nat.one_mul, Nat.sub_add_cancel (Nat.le_mul_of_pos_left _ hp1)]
                have hsub2 : 0xffffffff * 2 ^ (107 - rv.bexp) + 2 ^ (107 - rv.bexp) = 2 ^ 32 * 2 ^ (107 - rv.bexp) := by
                  conv => lhs; rhs; rw [← Nat.one_mul (2 ^ (107 - rv.bexp))]
                  rw [← Nat.add_mul, h32eq]
                rw [Nat.mul_comm (2 ^ 32)] at hsub2
                omega
              rw [h1, Nat.mul_add_mod_self_right, Nat.mod_eq_of_lt (by
                have : 1 ≤ 2 ^ (107 - rv.bexp) := Nat.one_le_two_pow; omega)]
          rw [hmod_val] at hfr_lo
          have hfr_v : rv.frac = 2 ^ 52 - 2 ^ (107 - rv.bexp) := by
            have : 2 ^ (107 - rv.bexp) ≤ 2 ^ 32 := Nat.pow_le_pow_right (by decide) hstep_le32
            omega
          rw [hfr_v, hsu_v, ← Rat.add_mul, ← Rat.natCast_add]
          congr 1; congr 1
          have : 2 ^ (107 - rv.bexp) ≤ 2 ^ 52 := Nat.pow_le_pow_right (by decide) (by omega)
          omega
  -- Show `(unscale rv scale).mant % 2 = 1`: `unscale (rv + sulp)` is a power of 2 ≥ 2 * (sulp * 2^-scale), so even!
  have hodd : (unscale rv scale).mant % 2 = 1 := by
    rcases hadd with ⟨rfl, rfl, _⟩ | ⟨hv', hne', _, _, hu'_par⟩
    · change (mkWords Big0 Big1).mant % 2 = 1; rw [bigMax_facts.2.2.2.2.1]
    · have hbe_lt2046 : rv.bexp < 2046 := by
        rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h | ⟨_, _, _⟩⟩
        · by_cases h2046 : rv.bexp = 2046
          · exfalso
            have hwt : word1Top rv 0 = 0xffffffff := by unfold word1Top; simp
            rw [hwt] at hfr_lo
            have hrv_max : rv = mkWords Big0 Big1 := by
              apply f64_eq_of_bits
              rw [bits_decomp_of_sign_false hv.2.1, h2046, show rv.frac = 2 ^ 52 - 1 by omega]; decide +kernel
            rw [hrv_max] at hv'
            exact Bool.noConfusion (bigMax_add_sulp_not_finite.symm.trans hv'.1)
          · omega
        · exact absurd h hne
        · have := h106_hi rfl; omega
      have hmk := mkWords_exp_only (e := rv.bexp + 1) (by omega) (by omega)
      have hsum_eq : (rv.bexp + 1) * Exp_msk1 = (word0 rv &&& Exp_mask) + Exp_msk1 := by
        rw [hw0e, Nat.add_mul, Nat.one_mul]
      have hadd_mk : F64.add rv (sulp rv scale) = mkWords ((rv.bexp + 1) * Exp_msk1) 0 := by
        rw [hsum_eq, hadd_eq]
      have hu' := unscale_spec hv'
      have hu'_even : (unscale (F64.add rv (sulp rv scale)) scale).mant % 2 = 0 := by
        have htr : (unscale (F64.add rv (sulp rv scale)) scale).toRat =
            pw (((rv.bexp + 1 : Nat) : Int) - 1023 - (scale : Int)) := by
          rw [hu'.2.2.1, hadd_mk, hmk.2.2.2.2.2, ← pw_add]; congr 1
        have htr2 : (unscale (F64.add rv (sulp rv scale)) scale).toRat =
            ((unscale (F64.add rv (sulp rv scale)) scale).mant : Rat) *
            pw (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by
          rw [toRat_of_finite hu'.1, hu'.2.1, ite_eq_right (by decide)]
        have hpow_ge : 1 ≤ (((rv.bexp + 1 : Nat) : Int) - 1023 - (scale : Int)) -
            (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by
          have hl : (unscale (F64.add rv (sulp rv scale)) scale).lsbExp ≤
              (((rv.bexp + 1 : Nat) : Int) - 1023 - (scale : Int)) - 1 := by
            have h1 := hu'.2.2.2.2.1 hne'
            have hsu' := (sulp_toRat_of_scaled hv').2.2
            rw [hadd_mk] at hsu'
            have h2 : pw (unscale (F64.add rv (sulp rv scale)) scale).lsbExp =
                pw (if scale = 0 then ((rv.bexp + 1 : Nat) : Int) - 1075
                    else if rv.bexp + 1 < 107 then -1074
                    else ((rv.bexp + 1 : Nat) : Int) - 1075 - 106) := by
              rw [h1, hadd_mk, hsu']
              rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨_, _, _⟩⟩
              · simp only [↓reduceIte]; unfold F64.lsbExp; rw [hmk.2.2.1, show max (rv.bexp + 1) 1 = rv.bexp + 1 by omega]
              · exact absurd h0 hne
              · simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte,
                  show mkWords ((rv.bexp + 1) * Exp_msk1) 0 ≠ d0 by rw [← hadd_mk]; exact hne', hmk.2.2.1]
                split
                · rfl
                · unfold F64.lsbExp; rw [hmk.2.2.1, show max (rv.bexp + 1) 1 = rv.bexp + 1 by omega]
            have h3 := pw_inj h2
            rw [h3]
            rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨hblo, _, _⟩⟩
            · simp only [↓reduceIte]; omega
            · exact absurd h0 hne
            · simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte]; split <;> omega
          omega
        let k := ((((rv.bexp + 1 : Nat) : Int) - 1023 - (scale : Int)) -
            (unscale (F64.add rv (sulp rv scale)) scale).lsbExp).toNat
        have hk_ge : 1 ≤ k := by omega
        have hm_eq : (unscale (F64.add rv (sulp rv scale)) scale).mant = 2 ^ k := by
          have h1 : ((unscale (F64.add rv (sulp rv scale)) scale).mant : Rat) *
              pw (unscale (F64.add rv (sulp rv scale)) scale).lsbExp =
              ((2 ^ k : Nat) : Rat) * pw (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by
            rw [← htr2, htr, ← pw_natCast k, ← pw_add]; congr 1; omega
          have h2 := congrArg (· * pw (-(unscale (F64.add rv (sulp rv scale)) scale).lsbExp)) h1
          simp only [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h2
          exact Rat.natCast_inj.1 h2
        rw [hm_eq]; rw [show k = (k - 1) + 1 by omega, Nat.pow_succ]; omega
      omega
  exact ⟨hadd_eq, hodd⟩

theorem sub_sulp_spec {rv : F64} {scale : Nat}
    (hv : ScaledValid rv scale) (hne : rv ≠ d0) (hfr : rv.frac ≠ 0) :
    let r := F64.sub rv (sulp rv scale)
    ScaledValid r scale ∧ r ≠ d0 ∧ r.isZero = false ∧ r.bexp = rv.bexp ∧
    r.toRat = rv.toRat - (sulp rv scale).toRat ∧
    (unscale r scale).toRat = (unscale rv scale).toRat - (sulp rv scale).toRat * pw (-(scale : Int)) ∧
    (unscale r scale).mant % 2 = 1 - (unscale rv scale).mant % 2 := by
  have hsulp := sulp_toRat_of_scaled hv
  have hu := unscale_spec hv
  have hbe1 : 1 ≤ rv.bexp := by
    rcases hv.2.2 with ⟨_, h⟩ | ⟨_, h | ⟨h, _, _⟩⟩
    · omega
    · exact absurd h hne
    · omega
  let step : Nat := if scale = 0 ∨ 107 ≤ rv.bexp then 1 else 2 ^ (107 - rv.bexp)
  have hstep_pos : 1 ≤ step := by
    dsimp only [step]; split
    · decide
    · exact Nat.one_le_two_pow
  have hstep_dvd_fr : step ∣ rv.frac := by
    dsimp only [step]; split
    · exact Nat.one_dvd _
    · rename_i hnot
      rcases hv.2.2 with ⟨hsc0, _⟩ | ⟨hsc106, h0 | ⟨hblo, hbhi, hdvd⟩⟩
      · exact absurd (Or.inl hsc0) hnot
      · exact absurd h0 hne
      · have hlt107 : rv.bexp < 107 := by omega
        have hm := hdvd hlt107
        have hmeq : rv.mant = 2 ^ 52 + rv.frac := by unfold F64.mant; rw [ite_eq_right (by omega)]
        rw [hmeq] at hm
        have h52 : 2 ^ (107 - rv.bexp) ∣ 2 ^ 52 := Nat.pow_dvd_pow 2 (by omega)
        exact (Nat.dvd_add_right h52).1 hm
  have hstep_le : step ≤ rv.frac := Nat.le_of_dvd (Nat.pos_of_ne_zero hfr) hstep_dvd_fr
  have hsu_eq : (sulp rv scale).toRat = (step : Rat) * pw rv.lsbExp := by
    dsimp only [step]
    rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨hblo, hbhi, _⟩⟩
    · simp only [true_or, ↓reduceIte, show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul]
      have h := hsulp.2.2
      simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero, pw_zero, Rat.mul_one, ↓reduceIte] at h
      exact h
    · exact absurd h0 hne
    · by_cases h107 : 107 ≤ rv.bexp
      · simp only [h107, or_true, ↓reduceIte, show ((1 : Nat) : Rat) = 1 from rfl, Rat.one_mul]
        have h := hsulp.2.2
        simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, show ¬ rv.bexp < 107 by omega] at h
        have h2 := congrArg (· * pw 106) h
        simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
          pw_zero, Rat.mul_one, show rv.lsbExp - 106 + 106 = rv.lsbExp by omega] at h2
        exact h2
      · simp only [show ¬ ((106 : Nat) = 0 ∨ 107 ≤ rv.bexp) by omega, ↓reduceIte]
        have h := hsulp.2.2
        simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, show rv.bexp < 107 by omega, ↓reduceIte] at h
        have h2 := congrArg (· * pw 106) h
        simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
          pw_zero, Rat.mul_one] at h2
        rw [h2, ← pw_natCast (107 - rv.bexp), ← pw_add]; unfold F64.lsbExp; congr 1; omega
  have hob := ofBits_sub_exact hv.1 hv.2.1 hbe1 hstep_pos hstep_le
  let r0 := F64.ofBits (rv.bits - step)
  have hr0_nz : r0.isZero = false := by
    cases hc : r0.isZero
    · rfl
    · have h0 := congrArg F64.bexp (eq_zero_of_isZero hc)
      rw [hob.2.2.1, show (F64.zero r0.sign).bexp = 0 by cases r0.sign <;> decide +kernel] at h0
      omega
  have hr0_ne : r0 ≠ d0 := by
    intro hc; have := congrArg F64.bexp hc; rw [hob.2.2.1, d0_facts.2.2.1] at this; omega
  have hr_eq : F64.sub rv (sulp rv scale) = r0 := by
    have hsub := sub_of_finite hv.1 hsulp.1
    rw [hsub]
    have htr_pos : 0 < rv.toRat - (sulp rv scale).toRat := by
      rw [hsu_eq, ← hob.2.2.2.2.2.2]
      rw [toRat_of_finite hob.1, hob.2.1, ite_eq_right (by decide)]
      have hmp : 0 < r0.mant := by unfold F64.mant; rw [hob.2.2.1, ite_eq_right (by omega)]; omega
      exact Rat.mul_pos (Rat.natCast_pos.2 hmp) (pw_pos _)
    have hnotz : ¬ (rv.toRat - (sulp rv scale).toRat = 0) := Rat.ne_of_gt htr_pos
    simp only [hnotz, ↓reduceIte]
    rw [hsu_eq, ← hob.2.2.2.2.2.2]
    exact ofRat_toRat_of_finite hob.1 hob.2.1 hr0_nz
  have hrv' : ScaledValid r0 scale := by
    refine ⟨hob.1, hob.2.1, ?_⟩
    rcases hv.2.2 with ⟨rfl, h⟩ | ⟨rfl, h0 | ⟨hblo, hbhi, hdvd⟩⟩
    · exact Or.inl ⟨rfl, by rw [hob.2.2.1]; exact h⟩
    · exact absurd h0 hne
    · refine Or.inr ⟨rfl, Or.inr ⟨by rw [hob.2.2.1]; exact hblo, by rw [hob.2.2.1]; exact hbhi, ?_⟩⟩
      intro hlt107
      rw [hob.2.2.1] at hlt107
      have hd1 := hdvd hlt107
      have hst_eq : step = 2 ^ (107 - rv.bexp) := by
        dsimp only [step]; rw [ite_eq_right (by omega)]
      rw [hob.2.2.2.2.1, hob.2.2.1, hst_eq]
      exact Nat.dvd_sub hd1 (Nat.dvd_refl _)
  have hu' := unscale_spec hrv'
  have hpar : (unscale r0 scale).mant % 2 = 1 - (unscale rv scale).mant % 2 := by
    have hsu_u : (unscale rv scale).toRat - (unscale r0 scale).toRat =
        (sulp rv scale).toRat * pw (-(scale : Int)) := by
      rw [hu.2.2.1, hu'.2.2.1, hob.2.2.2.2.2.2, hsu_eq, rat_sub_mul]; grind
    have hle_eq : (unscale r0 scale).lsbExp = (unscale rv scale).lsbExp := by
      have h1 := hu.2.2.2.2.1 hne
      have h2 := hu'.2.2.2.2.1 hr0_ne
      have h3 : (sulp r0 scale).toRat * pw (-(scale : Int)) = (sulp rv scale).toRat * pw (-(scale : Int)) := by
        rw [(sulp_toRat_of_scaled hrv').2.2, hsulp.2.2, hob.2.2.1, hob.2.2.2.2.2.1]
        simp only [hr0_ne, hne, ↓reduceIte]
      have h4 : pw (unscale r0 scale).lsbExp = pw (unscale rv scale).lsbExp := by rw [h2, h3, ← h1]
      apply Classical.byContradiction; intro hne_e
      rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
      · exact Rat.ne_of_lt (pw_lt hlt) h4
      · exact Rat.ne_of_gt (pw_lt hgt) h4
    have hm_diff : ((unscale rv scale).mant : Rat) * pw (unscale rv scale).lsbExp -
        ((unscale r0 scale).mant : Rat) * pw (unscale rv scale).lsbExp =
        pw (unscale rv scale).lsbExp := by
      have htr1 : (unscale rv scale).toRat = ((unscale rv scale).mant : Rat) * pw (unscale rv scale).lsbExp := by
        rw [toRat_of_finite hu.1, hu.2.1, ite_eq_right (by decide)]
      have htr2 : (unscale r0 scale).toRat = ((unscale r0 scale).mant : Rat) * pw (unscale rv scale).lsbExp := by
        rw [← hle_eq, toRat_of_finite hu'.1, hu'.2.1, ite_eq_right (by decide)]
      rw [← htr2, ← htr1, hsu_u, ← hu.2.2.2.2.1 hne]
    have hm_sub : ((unscale rv scale).mant : Rat) - ((unscale r0 scale).mant : Rat) = 1 := by
      have h1 := congrArg (· * pw (-(unscale rv scale).lsbExp)) hm_diff
      rw [rat_sub_mul] at h1
      simp only [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h1
      exact h1
    have hm_eq : (unscale r0 scale).mant + 1 = (unscale rv scale).mant := by
      have h1 : (((unscale r0 scale).mant + 1 : Nat) : Rat) = ((unscale rv scale).mant : Rat) := by
        rw [Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl]; grind
      exact Rat.natCast_inj.1 h1
    omega
  rw [hr_eq]
  refine ⟨hrv', hr0_ne, hr0_nz, hob.2.2.1, by rw [hob.2.2.2.2.2.2, hsu_eq], ?_, hpar⟩
  rw [hu'.2.2.1, hu.2.2.1, hob.2.2.2.2.2.2, hsu_eq, rat_sub_mul]

theorem sub_half_sulp_spec {rv : F64} {scale : Nat}
    (hv : ScaledValid rv scale) (hbe0 : scale = 0 → 109 ≤ rv.bexp)
    (hfr : rv.frac = 0) (hj : 2 ≤ (rv.bexp : Int) - (scale : Int)) :
    let r := F64.sub rv (F64.mul dHalf (sulp rv scale))
    ScaledValid r scale ∧ r ≠ d0 ∧ r.bexp = rv.bexp - 1 ∧ r.frac = 2 ^ 52 - 1 ∧
    r.toRat = rv.toRat - pw (-1) * (sulp rv scale).toRat ∧
    (sulp r scale).toRat = pw (-1) * (sulp rv scale).toRat ∧
    r.toRat + (sulp r scale).toRat = rv.toRat := by
  have hsulp := sulp_toRat_of_scaled hv
  have hbe_lo : 2 ≤ rv.bexp := by omega
  have hbe_lt : rv.bexp < 2047 := bexp_lt_2047 hv.1
  have hne0 : rv ≠ d0 := by
    intro hc; have := congrArg F64.bexp hc; rw [d0_facts.2.2.1] at this; omega
  have hsu_eq : (sulp rv scale).toRat = pw ((rv.bexp : Int) - 1075) := by
    rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨_, _, _⟩⟩
    · have h := hsulp.2.2
      simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero, pw_zero, Rat.mul_one, ↓reduceIte] at h
      rw [h]; unfold F64.lsbExp; rw [show max rv.bexp 1 = rv.bexp by omega]
    · exact absurd h0 hne0
    · have h := hsulp.2.2
      simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne0, show ¬ rv.bexp < 107 by omega] at h
      have h2 := congrArg (· * pw 106) h
      simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
        pw_zero, Rat.mul_one, show rv.lsbExp - 106 + 106 = rv.lsbExp by omega] at h2
      rw [h2]; unfold F64.lsbExp; rw [show max rv.bexp 1 = rv.bexp by omega]
  have hrv_tr : rv.toRat = pw ((rv.bexp : Int) - 1023) := by
    rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
    have hm : rv.mant = 2 ^ 52 := by unfold F64.mant; rw [ite_eq_right (by omega), hfr, Nat.add_zero]
    rw [hm, ← pw_natCast 52, ← pw_add]; unfold F64.lsbExp; congr 1; omega
  have hhalf_mul : (F64.mul dHalf (sulp rv scale)).isFinite = true ∧
      (F64.mul dHalf (sulp rv scale)).toRat = pw ((rv.bexp : Int) - 1076) := by
    have hmul := mul_of_finite dHalf_facts.1 hsulp.1
    rw [hmul, dHalf_facts.2.2, hsu_eq,
      ← pw_add, show (-1 : Int) + ((rv.bexp : Int) - 1075) = (rv.bexp : Int) - 1076 by omega]
    have hnz : pw ((rv.bexp : Int) - 1076) ≠ 0 := Rat.ne_of_gt (pw_pos _)
    simp only [hnz, ↓reduceIte]
    have hrep : ∃ f : F64, f.isFinite = true ∧ f.sign = false ∧ f.isZero = false ∧
        f.toRat = pw ((rv.bexp : Int) - 1076) := by
      by_cases hnorm : 54 ≤ rv.bexp
      · have hmk := mkWords_exp_only (e := rv.bexp - 53) (by omega) (by omega)
        refine ⟨mkWords ((rv.bexp - 53) * Exp_msk1) 0, hmk.1, hmk.2.1, ?_, ?_⟩
        · cases hc : (mkWords ((rv.bexp - 53) * Exp_msk1) 0).isZero
          · rfl
          · have h0 := congrArg F64.bexp (eq_zero_of_isZero hc)
            rw [hmk.2.2.1, show (F64.zero _).bexp = 0 by cases (mkWords ((rv.bexp - 53) * Exp_msk1) 0).sign <;> decide +kernel] at h0
            omega
        · rw [hmk.2.2.2.2.2]; congr 1; omega
      · let k := rv.bexp - 2
        let f := F64.ofBits (2 ^ k)
        have hlt : 2 ^ k < 2 ^ 52 := Nat.pow_lt_pow_right (by decide) (by omega)
        have hlt63 : 2 ^ k < 2 ^ 63 := Nat.lt_trans hlt (by decide)
        have hlt64 : 2 ^ k < 2 ^ 64 := Nat.lt_trans hlt63 (by decide)
        have hfb : f.bits = 2 ^ k := bits_ofBits_of_lt hlt64
        have hfbe : f.bexp = 0 := by show f.bits / 2 ^ 52 % 2048 = 0; rw [hfb, Nat.div_eq_of_lt hlt]
        have hffr : f.frac = 2 ^ k := by show f.bits % 2 ^ 52 = 2 ^ k; rw [hfb, Nat.mod_eq_of_lt hlt]
        have hfs : f.sign = false := by
          show decide (2 ^ 63 ≤ f.bits) = false; rw [hfb, decide_eq_false_iff_not]; exact Nat.not_le.2 hlt63
        have hff : f.isFinite = true := by rw [isFinite_eq, hfbe]; decide
        have hfnz : f.isZero = false := by
          unfold F64.isZero; rw [hfbe, hffr]; simp [Nat.ne_of_gt (Nat.two_pow_pos k)]
        refine ⟨f, hff, hfs, hfnz, ?_⟩
        rw [toRat_of_finite hff, hfs, ite_eq_right (by decide)]
        have hm : f.mant = 2 ^ k := by unfold F64.mant; rw [hfbe]; simp [hffr]
        have hl : f.lsbExp = -1074 := by unfold F64.lsbExp; rw [hfbe]; rfl
        rw [hm, hl, ← pw_natCast k, ← pw_add]; congr 1; omega
    obtain ⟨f, hff, hfs, hfnz, hftr⟩ := hrep
    have heq : ofRat (pw ((rv.bexp : Int) - 1076)) = f := by
      rw [← hftr]; exact ofRat_toRat_of_finite hff hfs hfnz
    rw [heq]; exact ⟨hff, hftr⟩
  have hmk := mkWords_bndry_all_ones (e := rv.bexp - 1) (by omega) (by omega)
  let r0 := mkWords (((rv.bexp - 1) * Exp_msk1) ||| Bndry_mask) 0xffffffff
  have hr0_nz : r0.isZero = false := by
    cases hc : r0.isZero
    · rfl
    · have h0 := congrArg F64.bexp (eq_zero_of_isZero hc)
      rw [hmk.2.2.1, show (F64.zero r0.sign).bexp = 0 by cases r0.sign <;> decide +kernel] at h0
      omega
  have hr0_ne : r0 ≠ d0 := by
    intro hc; have := congrArg F64.bexp hc; rw [hmk.2.2.1, d0_facts.2.2.1] at this; omega
  have hr0_diff : rv.toRat - pw ((rv.bexp : Int) - 1076) = r0.toRat := by
    rw [hrv_tr, hmk.2.2.2.2.2]
    have h1 : pw ((rv.bexp : Int) - 1023) = ((2 ^ 53 : Nat) : Rat) * pw ((rv.bexp : Int) - 1076) := by
      rw [← pw_natCast 53, ← pw_add]; congr 1; omega
    have h2 : (((rv.bexp - 1 : Nat) : Int) - 1075) = (rv.bexp : Int) - 1076 := by omega
    rw [h1, h2]
    have hc : ((2 ^ 53 : Nat) : Rat) - 1 = ((2 ^ 53 - 1 : Nat) : Rat) := by decide +kernel
    conv => lhs; rhs; rw [← Rat.one_mul (pw ((rv.bexp : Int) - 1076))]
    rw [← rat_sub_mul, hc]
  have hr_eq : F64.sub rv (F64.mul dHalf (sulp rv scale)) = r0 := by
    rw [sub_of_finite hv.1 hhalf_mul.1, hhalf_mul.2, hr0_diff]
    have htr_pos : 0 < r0.toRat := by
      rw [hmk.2.2.2.2.2]; exact Rat.mul_pos (by decide +kernel) (pw_pos _)
    simp only [Rat.ne_of_gt htr_pos, ↓reduceIte]
    exact ofRat_toRat_of_finite hmk.1 hmk.2.1 hr0_nz
  have hrv' : ScaledValid r0 scale := by
    refine ⟨hmk.1, hmk.2.1, ?_⟩
    rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨_, hbhi, _⟩⟩
    · exact Or.inl ⟨rfl, by rw [hmk.2.2.1]; have := hbe0 rfl; omega⟩
    · exact absurd h0 hne0
    · refine Or.inr ⟨rfl, Or.inr ⟨by rw [hmk.2.2.1]; omega, by rw [hmk.2.2.1]; omega, fun h => by
        rw [hmk.2.2.1] at h; omega⟩⟩
  have hsu_r : (sulp r0 scale).toRat = pw (-1) * (sulp rv scale).toRat := by
    have hsr := (sulp_toRat_of_scaled hrv').2.2
    rw [hsu_eq, ← pw_add, show (-1 : Int) + ((rv.bexp : Int) - 1075) = (rv.bexp : Int) - 1076 by omega]
    rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨_, _, _⟩⟩
    · simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero, pw_zero, Rat.mul_one, ↓reduceIte] at hsr
      rw [hsr]; unfold F64.lsbExp; rw [hmk.2.2.1]; congr 1; omega
    · exact absurd h0 hne0
    · simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hr0_ne,
        show ¬ r0.bexp < 107 by rw [hmk.2.2.1]; omega] at hsr
      have h2 := congrArg (· * pw 106) hsr
      simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
        pw_zero, Rat.mul_one, show r0.lsbExp - 106 + 106 = r0.lsbExp by omega] at h2
      rw [h2]; unfold F64.lsbExp; rw [hmk.2.2.1]; congr 1; omega
  have hhalf_eq : pw (-1) * (sulp rv scale).toRat = pw ((rv.bexp : Int) - 1076) := by
    rw [hsu_eq, ← pw_add]; congr 1; omega
  rw [hr_eq]
  refine ⟨hrv', hr0_ne, hmk.2.2.1, hmk.2.2.2.1, ?_, hsu_r, ?_⟩
  · rw [hhalf_eq, ← hr0_diff]
  · rw [hsu_r, hhalf_eq, ← hr0_diff]; exact rat_sub_add_cancel _ _

private theorem pow2_even_of_ge1 {n : Nat} (h : 1 ≤ n) : 2 ^ n % 2 = 0 := by
  rw [show n = (n - 1) + 1 by omega, Nat.pow_succ]; omega

theorem dropDown_spec {rv : F64} {scale nd : Nat} {V_t : Rat}
    (hv : ScaledValid rv scale) (hlp : LoopPre V_t scale)
    (hbe_lo : scale = 0 → 109 ≤ rv.bexp)
    (hfr : rv.frac = 0) (hne : rv ≠ d0)
    (hV_le : V_t * pw (scale : Int) ≤ rv.toRat)
    (hdiff_le : rv.toRat - V_t * pw (scale : Int) ≤ pw (-1) * (sulp rv scale).toRat)
    (hdiff_gt : pw (-2) * (sulp rv scale).toRat < rv.toRat - V_t * pw (scale : Int))
    (hnot_sub_lt : scale = 106 → rv.bexp ≤ 107 →
      rv.toRat - V_t * pw (scale : Int) = pw (-1) * (sulp rv scale).toRat) :
    StepDone scale nd V_t (dropDown rv scale nd nd) := by
  have hu := unscale_spec hv
  have hsulp := sulp_toRat_of_scaled hv
  have hw0e := word0_exp_mask_eq hv.2.1
  have hV_nn : 0 ≤ V_t := Rat.le_of_lt hlp.1
  unfold dropDown
  rw [hw0e]
  have hEk : Exp_msk1 = 2 ^ 20 := by decide
  have hP : P = 53 := rfl
  by_cases hsub : (scale != 0 && decide (rv.bexp * Exp_msk1 ≤ (2 * P + 1) * Exp_msk1)) = true
  · simp only [hsub, ↓reduceIte]
    have hsc106 : scale = 106 := by
      rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, _⟩
      · simp at hsub
      · rfl
    subst hsc106
    have hbe_le107 : rv.bexp ≤ 107 := by
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hsub
      rw [hP, hEk] at hsub; omega
    have hbe_ge55 : 55 ≤ rv.bexp := by
      rcases hv.2.2 with ⟨h, _⟩ | ⟨_, h0 | ⟨hlo, _, _⟩⟩
      · omega
      · exact absurd h0 hne
      · exact hlo
    have hsu_eq : (sulp rv 106).toRat = pw (-968) := by
      have h := hsulp.2.2
      simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne] at h
      have h2 : (sulp rv 106).toRat * pw (-((106 : Nat) : Int)) = pw (-1074) := by
        rw [h]; by_cases h107 : rv.bexp < 107
        · simp [h107]
        · simp [h107]; unfold F64.lsbExp; congr 1; omega
      have h3 := congrArg (· * pw 106) h2
      simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
        pw_zero, Rat.mul_one, show (-1074 : Int) + 106 = -968 by decide] at h3
      exact h3
    have hdiff_eq := hnot_sub_lt rfl hbe_le107
    have hrv_tr : rv.toRat = pw ((rv.bexp : Int) - 1023) := by
      rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
      have hm : rv.mant = 2 ^ 52 := by unfold F64.mant; rw [ite_eq_right (by omega), hfr, Nat.add_zero]
      rw [hm, ← pw_natCast 52, ← pw_add]; unfold F64.lsbExp; congr 1; omega
    have hV_eq : V_t = (unscale rv 106).toRat - pw (-1075) := by
      have h1 : V_t * pw 106 = rv.toRat - pw (-969) := by
        rw [hsu_eq, ← pw_add, show (-1 : Int) + -968 = -969 by decide] at hdiff_eq
        exact (by grind : ∀ {a b c : Rat}, a - b = c → b = a - c) hdiff_eq
      have h2 := congrArg (· * pw (-((106 : Nat) : Int))) h1
      rw [Rat.mul_assoc, ← pw_add, show (106 : Int) + -((106 : Nat) : Int) = 0 by decide,
        pw_zero, Rat.mul_one, rat_sub_mul, ← hu.2.2.1, ← pw_add,
        show (-969 : Int) + -((106 : Nat) : Int) = -1075 by decide] at h2
      exact h2
    by_cases hgt55 : (P + 2) * Exp_msk1 < rv.bexp * Exp_msk1
    · rw [ite_eq_left hgt55, stepDone_brk_eq]
      have hbe_ge56 : 56 ≤ rv.bexp := by rw [hP, hEk] at hgt55; omega
      have hu_nz : (unscale rv 106).isZero = false := by
        cases hc : (unscale rv 106).isZero
        · rfl
        · exact absurd (hu.2.2.2.1.2 hc) hne
      have hu_lsb : (unscale rv 106).lsbExp = -1074 := by
        have h1 := hu.2.2.2.2.1 hne
        rw [hsu_eq, ← pw_add, show (-968 : Int) + -((106 : Nat) : Int) = -1074 by decide] at h1
        exact pw_inj h1
      have hu_mant : (unscale rv 106).mant = 2 ^ (rv.bexp - 55) := by
        have htr_u : (unscale rv 106).toRat = ((unscale rv 106).mant : Rat) * pw (unscale rv 106).lsbExp := by
          rw [toRat_of_finite hu.1, hu.2.1, ite_eq_right (by decide)]
        have h1 : ((unscale rv 106).mant : Rat) * pw (-1074) = ((2 ^ (rv.bexp - 55) : Nat) : Rat) * pw (-1074) := by
          rw [← hu_lsb, ← htr_u, hu.2.2.1, hrv_tr, ← pw_add, ← pw_natCast (rv.bexp - 55), ← pw_add]
          congr 1; omega
        have h2 := congrArg (· * pw 1074) h1
        simp only [Rat.mul_assoc, ← pw_add, show (-1074 : Int) + 1074 = 0 by decide, pw_zero, Rat.mul_one] at h2
        exact Rat.natCast_inj.1 h2
      have hdlo : dtoaHalfLo (unscale rv 106) = pw (-1075) := by
        unfold dtoaHalfLo
        have hnot2 : ¬ (2 ≤ (unscale rv 106).bexp ∧ (unscale rv 106).frac = 0) := by
          intro h; have hl := hu_lsb; unfold F64.lsbExp at hl; omega
        rw [ite_eq_right hnot2, hu_lsb]; exact congrArg pw (by decide)
      symm; apply ofRat_eq_of_in_interval hu.1 hu.2.1 hu_nz
      right; exact ⟨by rw [hu_mant]; exact pow2_even_of_ge1 (by omega), Or.inl (by rw [hdlo, hV_eq])⟩
    · rw [ite_eq_right hgt55, ite_eq_right (by omega : ¬ nd < nd)]; dsimp only [StepDone]
      have hbe55 : rv.bexp = 55 := by rw [hP, hEk] at hgt55; omega
      have hu_tr : (unscale rv 106).toRat = pw (-1074) := by
        rw [hu.2.2.1, hrv_tr, hbe55, ← pw_add]; exact congrArg pw (by decide)
      have hV_val : V_t = pw (-1075) := by
        rw [hV_eq, hu_tr, show (-1074 : Int) = 1 + -1075 by decide, pw_add, pw_one]
        exact rat_two_sub_one _
      exact ofRat_zero_of_le hV_nn (by rw [hV_val]; exact Rat.le_refl)
  · simp only [hsub, Bool.false_eq_true, ↓reduceIte]; rw [stepDone_brk_eq]
    have hj : 2 ≤ (rv.bexp : Int) - (scale : Int) := by
      rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨_, _, _⟩⟩
      · have := hbe_lo rfl; omega
      · exact absurd h0 hne
      · simp only [Bool.and_eq_true, show (106 != 0) = true by decide, Bool.true_and,
          decide_eq_true_eq] at hsub
        rw [hP, hEk] at hsub; omega
    have hL' : (rv.bexp * Exp_msk1 + 2 ^ 32 - Exp_msk1) % 2 ^ 32 = (rv.bexp - 1) * Exp_msk1 := by
      have hbe_lt : rv.bexp < 2047 := bexp_lt_2047 hv.1
      have h1 : rv.bexp * Exp_msk1 + 2 ^ 32 - Exp_msk1 = (rv.bexp - 1) * Exp_msk1 + 2 ^ 32 := by
        rw [Nat.sub_mul, Nat.one_mul, hEk]; omega
      rw [h1, Nat.add_mod_right, Nat.mod_eq_of_lt (by rw [hEk]; omega)]
    rw [hL']
    have hsh := sub_half_sulp_spec hv hbe_lo hfr hj
    have hmk := mkWords_bndry_all_ones (e := rv.bexp - 1) (by omega) (by have := bexp_lt_2047 hv.1; omega)
    let r0 := mkWords (((rv.bexp - 1) * Exp_msk1) ||| Bndry_mask) 0xffffffff
    have hr0_eq : r0 = F64.sub rv (F64.mul dHalf (sulp rv scale)) := by
      apply f64_eq_of_bits
      rw [bits_decomp_of_sign_false hmk.2.1, bits_decomp_of_sign_false hsh.1.2.1,
        hmk.2.2.1, hmk.2.2.2.1, hsh.2.2.1, hsh.2.2.2.1]
    change unscale r0 scale = ofRat V_t
    rw [hr0_eq]
    have hu' := unscale_spec hsh.1
    have hu'_nz : (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).isZero = false := by
      cases hc : (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).isZero
      · rfl
      · exact absurd (hu'.2.2.2.1.2 hc) hsh.2.1
    have hsu_u' : pw (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).lsbExp =
        pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
      rw [hu'.2.2.2.2.1 hsh.2.1, hsh.2.2.2.2.2.1]
    have hdlo_eq : dtoaHalfLo (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale) =
        pw (-2) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
      have hfr' : (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).frac ≠ 0 := by
        intro hf0
        have h1 : (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).toRat =
            pw ((unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).lsbExp + 52) := by
          rw [toRat_of_finite hu'.1, hu'.2.1, ite_eq_right (by decide)]
          have hbe' : 1 ≤ (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).bexp := by
            by_cases hb0 : (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).bexp = 0
            · exfalso
              have hval0 : (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).mant = 0 := by
                unfold F64.mant; rw [hb0]; simp [hf0]
              have htr0 : (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).toRat = 0 := by
                rw [toRat_of_finite hu'.1, hu'.2.1, ite_eq_right (by decide), hval0]; simp
              rw [hu'.2.2.1, ← hr0_eq, hmk.2.2.2.2.2] at htr0
              exact Rat.ne_of_gt (Rat.mul_pos (Rat.mul_pos (by decide +kernel) (pw_pos _)) (pw_pos _)) htr0
            · omega
          have hm' : (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).mant = 2 ^ 52 := by
            unfold F64.mant; rw [ite_eq_right (by omega), hf0, Nat.add_zero]
          rw [hm', ← pw_natCast 52, ← pw_add, Int.add_comm]; rfl
        conv at h1 => lhs; rw [hu'.2.2.1, ← hr0_eq, hmk.2.2.2.2.2]
        have h2 : ((2 ^ 53 - 1 : Nat) : Rat) * pw (((rv.bexp - 1 : Nat) : Int) - 1075) * pw (-(scale : Int)) =
            ((2 ^ 52 : Nat) : Rat) * (pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int))) := by
          rw [← hsu_u', show ((2 ^ 52 : Nat) : Rat) = pw 52 from (pw_natCast 52).symm, ← pw_add, Int.add_comm]
          exact h1
        have h3 : (sulp rv scale).toRat = pw ((rv.bexp : Int) - 1075) := by
          rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨_, _, _⟩⟩
          · have h := hsulp.2.2; simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero,
              pw_zero, Rat.mul_one, ↓reduceIte] at h
            rw [h]; unfold F64.lsbExp; rw [show max rv.bexp 1 = rv.bexp by omega]
          · exact absurd h0 hne
          · have h := hsulp.2.2; simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne,
              show ¬ rv.bexp < 107 by omega] at h
            have h' := congrArg (· * pw 106) h
            simp only [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide,
              pw_zero, Rat.mul_one, show rv.lsbExp - 106 + 106 = rv.lsbExp by omega] at h'
            rw [h']; unfold F64.lsbExp; rw [show max rv.bexp 1 = rv.bexp by omega]
        rw [h3, ← pw_add] at h2
        have heq_e : (((rv.bexp - 1 : Nat) : Int) - 1075) = -1 + ((rv.bexp : Int) - 1075) := by omega
        rw [heq_e] at h2
        have h4 := congrArg (· * pw (scale : Int) * pw (-(-1 + ((rv.bexp : Int) - 1075)))) h2
        have hne_c : ((2 ^ 53 - 1 : Nat) : Rat) ≠ ((2 ^ 52 : Nat) : Rat) := by decide +kernel
        apply hne_c
        have hsimp : ∀ a : Rat, a * pw (-1 + ((rv.bexp : Int) - 1075)) * pw (-(scale : Int)) *
            pw (scale : Int) * pw (-(-1 + ((rv.bexp : Int) - 1075))) = a := by
          intro a
          rw [Rat.mul_assoc _ (pw (-(scale : Int))), ← pw_add, Int.add_left_neg, pw_zero, Rat.mul_one,
            Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one]
        rw [hsimp, ← Rat.mul_assoc ((2 ^ 52 : Nat) : Rat), hsimp] at h4
        exact h4
      unfold dtoaHalfLo
      rw [ite_eq_right (fun h => hfr' h.2), Int.sub_eq_add_neg, Int.add_comm,
        pw_add, hsu_u', ← Rat.mul_assoc, ← Rat.mul_assoc, ← pw_add]
      rfl
    have hdhi_eq : dtoaHalfHi (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale) =
        pw (-2) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
      unfold dtoaHalfHi
      rw [Int.sub_eq_add_neg, Int.add_comm,
        pw_add, hsu_u', ← Rat.mul_assoc, ← Rat.mul_assoc, ← pw_add]
      rfl
    have hV_ge_r0 : (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).toRat ≤ V_t := by
      rw [hu'.2.2.1, hsh.2.2.2.2.1]
      have h1 : rv.toRat - pw (-1) * (sulp rv scale).toRat ≤ V_t * pw (scale : Int) :=
        rat_sub_le_of_le hdiff_le
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (-(scale : Int))))
      rwa [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h2
    have hV_lt_hi : V_t < (unscale (F64.sub rv (F64.mul dHalf (sulp rv scale))) scale).toRat +
        pw (-2) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
      rw [hu'.2.2.1, hsh.2.2.2.2.1, rat_sub_mul]
      have hhalf2 : pw (-1) = pw (-2) + pw (-2) := by
        rw [rat_add_self, show (-1 : Int) = 1 + -2 by decide, pw_add, pw_one]
      have h1 : V_t * pw (scale : Int) < rv.toRat - pw (-2) * (sulp rv scale).toRat :=
        rat_lt_sub_of_lt hdiff_gt
      have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos (-(scale : Int)))
      rw [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, rat_sub_mul] at h2
      rw [hhalf2, Rat.add_mul, Rat.add_mul]
      exact rat_sub_two_add h2
    symm; apply ofRat_eq_of_in_interval hu'.1 hu'.2.1 hu'_nz
    left
    rw [hdlo_eq, hdhi_eq]
    have hpos : 0 < pw (-2) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
      rw [Rat.mul_assoc]; exact Rat.mul_pos (pw_pos _) (Rat.mul_pos (sulp_pos_of_scaled hv) (pw_pos _))
    exact ⟨rat_sub_lt_of_le_pos hV_ge_r0 hpos, hV_lt_hi⟩

/-! ## `Bigint` normality helpers for `strtodStep` -/

theorem lshift_normal_any {b : Bigint} {k : Nat} (hb : Normal b) : Normal (lshift b k) := by
  by_cases hz : b.val = 0
  · have hisz : b.isZero = true := by
      unfold Bigint.isZero Bigint.wds Bigint.x0
      cases hbx : b.x with
      | nil => exact absurd hbx hb.ne
      | cons d ds =>
        cases ds with
        | nil =>
          have hd0 : d = 0 := by unfold Bigint.val at hz; rw [hbx] at hz; simp [Bigint.limbsVal] at hz; exact hz
          simp [hd0]
        | cons d2 ds2 =>
          exfalso
          have hgt := top_lower hb (by unfold Bigint.wds; rw [hbx]; simp)
          unfold Bigint.val at hgt hz; unfold Bigint.wds at hgt; rw [hbx] at hgt hz; simp at hgt
          have := Nat.two_pow_pos (32 * (ds2.length + 1)); omega
    unfold lshift; simp [hisz, hb]
  · exact lshift_normal hb hz

private theorem mult_normal_any {a b : Bigint} (ha : Normal a) (hb : Normal b) : Normal (mult a b) := by
  by_cases haz : a.val = 0
  · have hza : a.isZero = true := by
      unfold Bigint.isZero Bigint.wds Bigint.x0
      cases hax : a.x with
      | nil => exact absurd hax ha.ne
      | cons d ds =>
        cases ds with
        | nil =>
          have hd0 : d = 0 := by unfold Bigint.val at haz; rw [hax] at haz; simp [Bigint.limbsVal] at haz; exact haz
          simp [hd0]
        | cons _ ds2 =>
          exfalso
          have hgt := top_lower ha (by unfold Bigint.wds; rw [hax]; simp)
          unfold Bigint.val at hgt haz; unfold Bigint.wds at hgt; rw [hax] at hgt haz; simp at hgt
          have := Nat.two_pow_pos (32 * (ds2.length + 1)); omega
    unfold mult; simp [hza]; exact normal_i2b (by decide)
  · by_cases hbz : b.val = 0
    · have hzb : b.isZero = true := by
        unfold Bigint.isZero Bigint.wds Bigint.x0
        cases hbx : b.x with
        | nil => exact absurd hbx hb.ne
        | cons d ds =>
          cases ds with
          | nil =>
            have hd0 : d = 0 := by unfold Bigint.val at hbz; rw [hbx] at hbz; simp [Bigint.limbsVal] at hbz; exact hbz
            simp [hd0]
          | cons _ ds2 =>
            exfalso
            have hgt := top_lower hb (by unfold Bigint.wds; rw [hbx]; simp)
            unfold Bigint.val at hgt hbz; unfold Bigint.wds at hgt; rw [hbx] at hgt hbz; simp at hgt
            have := Nat.two_pow_pos (32 * (ds2.length + 1)); omega
      unfold mult; simp [hzb]; exact normal_i2b (by decide)
    · exact mult_normal ha hb haz hbz

private theorem diffLoop_limbs32 : ∀ (a b : List Nat) (br : Nat), Limbs32 (diffLoop a b br)
  | [], _, _ => fun _ h => by simp [diffLoop] at h
  | a :: as, [], br => fun d hd => by
    simp only [diffLoop, List.mem_cons] at hd
    rcases hd with rfl | hd
    · exact Nat.mod_lt _ (by decide)
    · exact diffLoop_limbs32 as [] _ d hd
  | a :: as, b :: bs, br => fun d hd => by
    simp only [diffLoop, List.mem_cons] at hd
    rcases hd with rfl | hd
    · exact Nat.mod_lt _ (by decide)
    · exact diffLoop_limbs32 as bs _ d hd

theorem diff_normal_abs {a b : Bigint} (ha : Normal a) (hb : Normal b) :
    Normal { diff a b with sign := false } := by
  have hd := diffValue_proven a b ha hb
  unfold diff
  by_cases h0 : (cmp a b == 0) = true
  · simp only [h0, ↓reduceIte]; exact normal_i2b (by decide)
  · simp only [h0, Bool.false_eq_true, ↓reduceIte]
    have hne : a.val ≠ b.val := fun he => by
      have hc := (cmpSpec_proven a b ha hb).2.1.2 he
      rw [hc] at h0; simp at h0
    have hval_ne : (diff a b).val ≠ 0 := by have := hd.1; omega
    split
    · rename_i hlt
      have hv_eq : Bigint.limbsVal (diffLoop b.x a.x 0) = (diff a b).val := by
        unfold diff Bigint.val; simp only [h0, Bool.false_eq_true, ↓reduceIte, hlt, trimHigh_val]
      exact trimHigh_normal (diffLoop_limbs32 b.x a.x 0) (hv_eq ▸ hval_ne)
    · rename_i hge
      have hv_eq : Bigint.limbsVal (diffLoop a.x b.x 0) = (diff a b).val := by
        unfold diff Bigint.val; simp only [h0, Bool.false_eq_true, ↓reduceIte, hge, trimHigh_val]
      exact trimHigh_normal (diffLoop_limbs32 a.x b.x 0) (hv_eq ▸ hval_ne)

theorem bigint_zero_iff_x0_wds {b : Bigint} (hb : Normal b) :
    (b.x0 = 0 ∧ b.wds ≤ 1) ↔ b.val = 0 := by
  constructor
  · intro ⟨hx0, hw⟩
    cases hbx : b.x with
    | nil => exact absurd hbx hb.ne
    | cons d ds =>
      cases ds with
      | nil =>
        have hd0 : d = 0 := by unfold Bigint.x0 at hx0; rw [hbx] at hx0; exact hx0
        unfold Bigint.val; rw [hbx, hd0]; simp [Bigint.limbsVal]
      | cons _ _ => unfold Bigint.wds at hw; rw [hbx] at hw; simp at hw
  · intro hv0
    cases hbx : b.x with
    | nil => exact absurd hbx hb.ne
    | cons d ds =>
      cases ds with
      | nil =>
        have hd0 : d = 0 := by unfold Bigint.val at hv0; rw [hbx] at hv0; simp [Bigint.limbsVal] at hv0; exact hv0
        exact ⟨by unfold Bigint.x0; rw [hbx]; exact hd0, by unfold Bigint.wds; rw [hbx]; simp⟩
      | cons _ ds2 =>
        exfalso
        have hgt := top_lower hb (by unfold Bigint.wds; rw [hbx]; simp)
        unfold Bigint.val at hgt hv0; unfold Bigint.wds at hgt; rw [hbx] at hgt hv0; simp at hgt
        have := Nat.two_pow_pos (32 * (ds2.length + 1)); omega

/-! ## `strtodStep` delta exactness and `i1 ≤ 0` branch -/

private theorem rat_div_cmp_iff {a b c d : Rat} (hb : 0 < b) (hd : 0 < d) (heq : a / b = 2 * c / d) :
    (a < b ↔ c < pw (-1) * d) ∧ (a = b ↔ c = pw (-1) * d) ∧ (b < a ↔ pw (-1) * d < c) := by
  have h1 : a * d = 2 * c * b := by
    have h2 := congrArg (· * (b * d)) heq
    have hbn : b ≠ 0 := Rat.ne_of_gt hb
    have hdn : d ≠ 0 := Rat.ne_of_gt hd
    rw [Rat.div_def, Rat.div_def] at h2
    have hl : a * b⁻¹ * (b * d) = a * d := by
      rw [← Rat.mul_assoc, Rat.mul_assoc a b⁻¹ b, Rat.inv_mul_cancel _ hbn, Rat.mul_one]
    have hr : 2 * c * d⁻¹ * (b * d) = 2 * c * b := by
      rw [Rat.mul_comm b d, ← Rat.mul_assoc, Rat.mul_assoc (2 * c) d⁻¹ d, Rat.inv_mul_cancel _ hdn, Rat.mul_one]
    rw [hl, hr] at h2; exact h2
  have hhalf : pw (-1) * 2 = 1 := by decide +kernel
  have h2half : (2 : Rat) * (pw (-1) * d) = d := by
    rw [← Rat.mul_assoc, Rat.mul_comm (2 : Rat), hhalf, Rat.one_mul]
  have hcancel_b : b * d * b⁻¹ = d := by
    rw [Rat.mul_comm b d, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one]
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hlt
      have hm := Rat.mul_lt_mul_of_pos_right hlt hd
      rw [h1] at hm
      have hm2 := Rat.mul_lt_mul_of_pos_right hm (Rat.inv_pos.2 hb)
      rw [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one, hcancel_b] at hm2
      have hm3 := Rat.mul_lt_mul_of_pos_left hm2 (pw_pos (-1))
      rwa [← Rat.mul_assoc, hhalf, Rat.one_mul] at hm3
    · intro hlt
      have hm := Rat.mul_lt_mul_of_pos_left hlt (by decide : (0 : Rat) < 2)
      rw [h2half] at hm
      have hm2 := Rat.mul_lt_mul_of_pos_right hm hb
      rw [← h1, Rat.mul_comm d b] at hm2
      have hm3 := Rat.mul_lt_mul_of_pos_right hm2 (Rat.inv_pos.2 hd)
      rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hd), Rat.mul_one,
        Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hd), Rat.mul_one] at hm3
  · constructor
    · intro he
      rw [he] at h1
      have h2 := congrArg (· * (pw (-1) * b⁻¹)) h1
      have hbn : b ≠ 0 := Rat.ne_of_gt hb
      grind
    · intro he
      rw [he, h2half] at h1
      have h2 := congrArg (· * d⁻¹) h1
      have hdn : d ≠ 0 := Rat.ne_of_gt hd
      grind
  · constructor
    · intro hgt
      have hm := Rat.mul_lt_mul_of_pos_right hgt hd
      rw [h1] at hm
      have hm2 := Rat.mul_lt_mul_of_pos_right hm (Rat.inv_pos.2 hb)
      rw [hcancel_b, Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hb), Rat.mul_one] at hm2
      have hm3 := Rat.mul_lt_mul_of_pos_left hm2 (pw_pos (-1))
      rwa [← Rat.mul_assoc, hhalf, Rat.one_mul] at hm3
    · intro hgt
      have hm := Rat.mul_lt_mul_of_pos_left hgt (by decide : (0 : Rat) < 2)
      rw [h2half] at hm
      have hm2 := Rat.mul_lt_mul_of_pos_right hm hb
      rw [← h1, Rat.mul_comm d b] at hm2
      have hm3 := Rat.mul_lt_mul_of_pos_right hm2 (Rat.inv_pos.2 hd)
      rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hd), Rat.mul_one,
        Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt hd), Rat.mul_one] at hm3

theorem strtodStep_delta_spec {bd0 : Bigint} {e : Int} {scale : Nat} {rv : F64} {V_t : Rat}
    (hv : ScaledValid rv scale) (hbd0_n : Normal bd0) (hbd0_pos : 0 < bd0.val)
    (he_lo : -1023 ≤ e) (he_hi : e ≤ 1023)
    (hVt_eq : V_t = (bd0.val : Rat) * pow10Q e) :
    let (bb0, bbe) := sd2b rv scale
    let (bb2a, bb5, bd2a, bd5) : Int × Nat × Int × Nat :=
      if 0 ≤ e then (0, 0, e, e.toNat) else (-e, (-e).toNat, 0, 0)
    let (bb2b, bd2b) : Int × Int := if 0 ≤ bbe then (bb2a + bbe, bd2a) else (bb2a, bd2a - bbe)
    let bs2a := bb2b
    let bb2c := bb2b + 1
    let bd2c := bd2b + 1
    let i0 := min (min bb2c bd2c) bs2a
    let (bb2, bd2, bs2) : Int × Int × Int :=
      if 0 < i0 then (bb2c - i0, bd2c - i0, bs2a - i0) else (bb2c, bd2c, bs2a)
    let bs1 := if 0 < bb5 then pow5mult (i2b 1) bb5 else i2b 1
    let bb1 := if 0 < bb5 then mult bs1 bb0 else bb0
    let bb := if 0 < bb2 then lshift bb1 bb2.toNat else bb1
    let bd1 := if 0 < bd5 then pow5mult bd0 bd5 else bd0
    let bd := if 0 < bd2 then lshift bd1 bd2.toNat else bd1
    let bs := if 0 < bs2 then lshift bs1 bs2.toNat else bs1
    let delta0 := diff bb bd
    let dsign := delta0.sign
    let delta : Bigint := { delta0 with sign := false }
    let i1 := cmp delta bs
    Normal bs ∧ Normal delta ∧ 0 < bs.val ∧
    (delta.val : Rat) / (bs.val : Rat) =
      2 * Rat.abs (rv.toRat - V_t * pw (scale : Int)) / (sulp rv scale).toRat ∧
    (dsign = true ↔ rv.toRat < V_t * pw (scale : Int)) ∧
    (i1 < 0 ↔ Rat.abs (rv.toRat - V_t * pw (scale : Int)) < pw (-1) * (sulp rv scale).toRat) ∧
    (i1 = 0 ↔ Rat.abs (rv.toRat - V_t * pw (scale : Int)) = pw (-1) * (sulp rv scale).toRat) ∧
    (0 < i1 ↔ pw (-1) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int))) ∧
    (delta.val = 0 ↔ rv.toRat = V_t * pw (scale : Int)) ∧
    (delta.x0 = 0 ∧ delta.wds ≤ 1 ↔ delta.val = 0) ∧
    (0 < cmp (lshift delta 1) bs ↔ pw (-2) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int))) := by
  have hsd := sd2b_scaled_spec hv
  generalize hsd_eq : sd2b rv scale = sd_res at hsd ⊢
  obtain ⟨bb0, bbe⟩ := sd_res
  dsimp only at hsd ⊢
  obtain ⟨hbb0_n, hbb0_m, hbb0_e, hbb0_odd, hbb0_val, hp_eq⟩ := hsd
  let bb2a : Int := if 0 ≤ e then 0 else -e
  let bb5 : Nat := if 0 ≤ e then 0 else (-e).toNat
  let bd2a : Int := if 0 ≤ e then e else 0
  let bd5 : Nat := if 0 ≤ e then e.toNat else 0
  let bb2b : Int := if 0 ≤ bbe then bb2a + bbe else bb2a
  let bd2b : Int := if 0 ≤ bbe then bd2a else bd2a - bbe
  let bs2a : Int := bb2b
  let bb2c : Int := bb2b + 1
  let bd2c : Int := bd2b + 1
  let i0 : Int := min (min bb2c bd2c) bs2a
  let bb2 : Int := if 0 < i0 then bb2c - i0 else bb2c
  let bd2 : Int := if 0 < i0 then bd2c - i0 else bd2c
  let bs2 : Int := if 0 < i0 then bs2a - i0 else bs2a
  have hpair_e : (if 0 ≤ e then ((0 : Int), (0 : Nat), e, e.toNat) else (-e, (-e).toNat, 0, 0)) =
      (bb2a, bb5, bd2a, bd5) := by
    dsimp only [bb2a, bb5, bd2a, bd5]; split <;> rfl
  have hpair_b : (if 0 ≤ bbe then (bb2a + bbe, bd2a) else (bb2a, bd2a - bbe)) = (bb2b, bd2b) := by
    dsimp only [bb2b, bd2b]; split <;> rfl
  have hpair_i : (if 0 < i0 then (bb2c - i0, bd2c - i0, bs2a - i0) else (bb2c, bd2c, bs2a)) =
      (bb2, bd2, bs2) := by
    dsimp only [bb2, bd2, bs2]; split <;> rfl
  rw [hpair_e]; dsimp only
  rw [hpair_b]; dsimp only
  rw [show (if 0 < min (min (bb2b + 1) (bd2b + 1)) bb2b then
      (bb2b + 1 - min (min (bb2b + 1) (bd2b + 1)) bb2b,
       bd2b + 1 - min (min (bb2b + 1) (bd2b + 1)) bb2b,
       bb2b - min (min (bb2b + 1) (bd2b + 1)) bb2b)
      else (bb2b + 1, bd2b + 1, bb2b)) = (bb2, bd2, bs2) from hpair_i]
  dsimp only
  have hbb2_nn : 0 ≤ bb2 := by dsimp only [bb2, bb2c, i0, bb2b, bb2a, bd2b, bd2a, bs2a]; omega
  have hbd2_nn : 0 ≤ bd2 := by dsimp only [bd2, bd2c, i0, bb2b, bb2a, bd2b, bd2a, bs2a]; omega
  have hbs2_nn : 0 ≤ bs2 := by dsimp only [bs2, bs2a, i0, bb2b, bb2a, bd2b, bd2a]; omega
  have hbb5_lt : bb5 < 1024 := by dsimp only [bb5]; split <;> omega
  have hbd5_lt : bd5 < 1024 := by dsimp only [bd5]; split <;> omega
  have h1_n : Normal (i2b 1) := normal_i2b (by decide)
  have h1_v : (i2b 1).val = 1 := by decide +kernel
  let bs1 := if 0 < bb5 then pow5mult (i2b 1) bb5 else i2b 1
  let bb1 := if 0 < bb5 then mult bs1 bb0 else bb0
  let bb := if 0 < bb2 then lshift bb1 bb2.toNat else bb1
  let bd1 := if 0 < bd5 then pow5mult bd0 bd5 else bd0
  let bd := if 0 < bd2 then lshift bd1 bd2.toNat else bd1
  let bs := if 0 < bs2 then lshift bs1 bs2.toNat else bs1
  have hbs1_n : Normal bs1 := by
    dsimp only [bs1]; split
    · exact pow5mult_normal h1_n (by rw [h1_v]; decide)
    · exact h1_n
  have hbs1_v : bs1.val = 5 ^ bb5 := by
    dsimp only [bs1]; split
    · rw [pow5multValue_proven _ _ hbb5_lt, h1_v, Nat.one_mul]
    · rename_i h; have : bb5 = 0 := by omega
      rw [this, Nat.pow_zero, h1_v]
  have hbs1_pos : 0 < bs1.val := by rw [hbs1_v]; exact Nat.pow_pos (by decide)
  have hbb1_n : Normal bb1 := by
    dsimp only [bb1]; split
    · exact mult_normal_any hbs1_n hbb0_n
    · exact hbb0_n
  have hbb1_v : bb1.val = 5 ^ bb5 * bb0.val := by
    dsimp only [bb1]; split
    · rw [multValue_proven, hbs1_v]
    · rename_i h; have : bb5 = 0 := by omega
      rw [this, Nat.pow_zero, Nat.one_mul]
  have hbb_n : Normal bb := by
    dsimp only [bb]; split
    · exact lshift_normal_any hbb1_n
    · exact hbb1_n
  have hbb_v : bb.val = 5 ^ bb5 * bb0.val * 2 ^ bb2.toNat := by
    dsimp only [bb]; split
    · rw [lshiftValue_proven _ _ hbb1_n.limbs, hbb1_v]
    · rename_i h; have : bb2.toNat = 0 := by omega
      rw [this, Nat.pow_zero, Nat.mul_one, hbb1_v]
  have hbd1_n : Normal bd1 := by
    dsimp only [bd1]; split
    · exact pow5mult_normal hbd0_n (Nat.ne_of_gt hbd0_pos)
    · exact hbd0_n
  have hbd1_v : bd1.val = bd0.val * 5 ^ bd5 := by
    dsimp only [bd1]; split
    · rw [pow5multValue_proven _ _ hbd5_lt]
    · rename_i h; have : bd5 = 0 := by omega
      rw [this, Nat.pow_zero, Nat.mul_one]
  have hbd_n : Normal bd := by
    dsimp only [bd]; split
    · exact lshift_normal_any hbd1_n
    · exact hbd1_n
  have hbd_v : bd.val = bd0.val * 5 ^ bd5 * 2 ^ bd2.toNat := by
    dsimp only [bd]; split
    · rw [lshiftValue_proven _ _ hbd1_n.limbs, hbd1_v]
    · rename_i h; have : bd2.toNat = 0 := by omega
      rw [this, Nat.pow_zero, Nat.mul_one, hbd1_v]
  have hbs_n : Normal bs := by
    dsimp only [bs]; split
    · exact lshift_normal_any hbs1_n
    · exact hbs1_n
  have hbs_v : bs.val = 5 ^ bb5 * 2 ^ bs2.toNat := by
    dsimp only [bs]; split
    · rw [lshiftValue_proven _ _ hbs1_n.limbs, hbs1_v]
    · rename_i h; have : bs2.toNat = 0 := by omega
      rw [this, Nat.pow_zero, Nat.mul_one, hbs1_v]
  have hbs_pos : 0 < bs.val := by rw [hbs_v]; exact Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.two_pow_pos _)
  have hdelta_n : Normal { diff bb bd with sign := false } := diff_normal_abs hbb_n hbd_n
  have hdiff := diffValue_proven bb bd hbb_n hbd_n
  -- Express `bb.val / bs.val` and `bd.val / bs.val`
  have hbb_bs : (bb.val : Rat) / (bs.val : Rat) = 2 * rv.toRat / (sulp rv scale).toRat := by
    have hbb2_eq : bb2.toNat = bs2.toNat + 1 := by
      dsimp only [bb2, bs2, bb2c, bs2a, i0, bb2b, bb2a, bd2b, bd2a]; omega
    have h1 : bb.val = 2 * bb0.val * bs.val := by
      rw [hbb_v, hbs_v, hbb2_eq, Nat.pow_succ]; grind
    have hbs_ne : (bs.val : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.2 hbs_pos)
    rw [h1, Rat.natCast_mul, Rat.natCast_mul, Rat.div_def, Rat.mul_assoc,
      Rat.mul_inv_cancel _ hbs_ne, Rat.mul_one, show ((2 : Nat) : Rat) = 2 from rfl]
    have hrv_eq : rv.toRat = (bb0.val : Rat) * (sulp rv scale).toRat := by
      have h2 := congrArg (· * pw (scale : Int)) hbb0_val
      rw [Rat.mul_assoc, hp_eq, Rat.mul_assoc, ← pw_add, Int.add_left_neg, pw_zero, Rat.mul_one,
        Rat.mul_assoc, ← pw_add, Int.add_left_neg, pw_zero, Rat.mul_one] at h2
      exact h2.symm
    have hsu_ne : (sulp rv scale).toRat ≠ 0 := Rat.ne_of_gt (sulp_pos_of_scaled hv)
    rw [hrv_eq, Rat.div_def, Rat.mul_assoc, Rat.mul_assoc, Rat.mul_inv_cancel _ hsu_ne, Rat.mul_one]
  have hbd_bs : (bd.val : Rat) / (bs.val : Rat) = 2 * (V_t * pw (scale : Int)) / (sulp rv scale).toRat := by
    have hexp_diff : (bd2.toNat : Int) - (bs2.toNat : Int) = e - bbe + 1 := by
      have h1 : (bd2.toNat : Int) = bd2 := Int.toNat_of_nonneg hbd2_nn
      have h2 : (bs2.toNat : Int) = bs2 := Int.toNat_of_nonneg hbs2_nn
      rw [h1, h2]
      dsimp only [bd2, bs2, bd2c, bs2a, i0, bb2b, bd2b, bb2a, bd2a]
      split <;> split <;> split <;> omega
    have h5_ratio : ((5 ^ bd5 : Nat) : Rat) / ((5 ^ bb5 : Nat) : Rat) * pw ((bd2.toNat : Int) - (bs2.toNat : Int)) =
        2 * pow10Q e * pw (-bbe) := by
      have h5_e : ((5 ^ bd5 : Nat) : Rat) / ((5 ^ bb5 : Nat) : Rat) * pw e = pow10Q e := by
        dsimp only [bd5, bb5]
        by_cases he : 0 ≤ e
        · simp only [he, ↓reduceIte, Nat.pow_zero, show ((1 : Nat) : Rat) = 1 from rfl,
            Rat.div_def, show (1 : Rat)⁻¹ = 1 by decide +kernel, Rat.mul_one]
          have hn : (e.toNat : Int) = e := Int.toNat_of_nonneg he
          have hp10 : pow10Q e = ((10 ^ e.toNat : Nat) : Rat) := by
            conv => lhs; rw [← hn]
            exact pow10Q_natCast e.toNat
          have hpw : pw e = ((2 ^ e.toNat : Nat) : Rat) := by
            conv => lhs; rw [← hn]
            exact pw_natCast e.toNat
          rw [hp10, hpw, ← Rat.natCast_mul, ← Nat.mul_pow]
        · simp only [he, ↓reduceIte, Nat.pow_zero, show ((1 : Nat) : Rat) = 1 from rfl,
            Rat.div_def, Rat.one_mul]
          have hn : (-((-e).toNat : Int)) = e := by omega
          have h10 : ((10 ^ (-e).toNat : Nat) : Rat) = ((5 ^ (-e).toNat : Nat) : Rat) * ((2 ^ (-e).toNat : Nat) : Rat) := by
            rw [← Rat.natCast_mul, ← Nat.mul_pow]
          have hinv : (((5 ^ (-e).toNat : Nat) : Rat) * ((2 ^ (-e).toNat : Nat) : Rat))⁻¹ =
              ((5 ^ (-e).toNat : Nat) : Rat)⁻¹ * ((2 ^ (-e).toNat : Nat) : Rat)⁻¹ := by
            have ha : ((5 ^ (-e).toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.2 (Nat.pow_pos (by decide)))
            have hb : ((2 ^ (-e).toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.2 (Nat.two_pow_pos _))
            have h1 : (((5 ^ (-e).toNat : Nat) : Rat) * ((2 ^ (-e).toNat : Nat) : Rat)) *
                (((5 ^ (-e).toNat : Nat) : Rat)⁻¹ * ((2 ^ (-e).toNat : Nat) : Rat)⁻¹) = 1 := by
              calc _ = (((5 ^ (-e).toNat : Nat) : Rat) * ((5 ^ (-e).toNat : Nat) : Rat)⁻¹) *
                    (((2 ^ (-e).toNat : Nat) : Rat) * ((2 ^ (-e).toNat : Nat) : Rat)⁻¹) := by grind
                _ = 1 * 1 := by rw [Rat.mul_inv_cancel _ ha, Rat.mul_inv_cancel _ hb]
                _ = 1 := Rat.one_mul 1
            have hab : ((5 ^ (-e).toNat : Nat) : Rat) * ((2 ^ (-e).toNat : Nat) : Rat) ≠ 0 := by intro h; grind
            have h2 := congrArg (fun x => (((5 ^ (-e).toNat : Nat) : Rat) * ((2 ^ (-e).toNat : Nat) : Rat))⁻¹ * x) h1
            rw [← Rat.mul_assoc, Rat.inv_mul_cancel _ hab, Rat.one_mul, Rat.mul_one] at h2
            exact h2.symm
          have hpw : pw e = ((2 ^ (-e).toNat : Nat) : Rat)⁻¹ := by
            conv => lhs; rw [← hn]
            rw [← pw_natCast (-e).toNat]
            have h1 := Rat.mul_inv_cancel (pw ((-e).toNat : Int)) (Rat.ne_of_gt (pw_pos _))
            have h2 : pw (-((-e).toNat : Int)) * pw ((-e).toNat : Int) = 1 := by rw [← pw_add, Int.add_left_neg, pw_zero]
            have h3 := congrArg (· * (pw ((-e).toNat : Int))⁻¹) h2
            rwa [Rat.mul_assoc, h1, Rat.mul_one, Rat.one_mul] at h3
          have hp10 : pow10Q e = ((10 ^ (-e).toNat : Nat) : Rat)⁻¹ := by
            conv => lhs; rw [← hn]
            exact pow10Q_neg_natCast (-e).toNat
          rw [hp10, h10, hinv, hpw]
      rw [hexp_diff, show e - bbe + 1 = 1 + (e + -bbe) by omega, pw_add, pw_one, pw_add]
      calc ((5 ^ bd5 : Nat) : Rat) / ((5 ^ bb5 : Nat) : Rat) * (2 * (pw e * pw (-bbe)))
          = 2 * (((5 ^ bd5 : Nat) : Rat) / ((5 ^ bb5 : Nat) : Rat) * pw e) * pw (-bbe) := by grind
        _ = 2 * pow10Q e * pw (-bbe) := by rw [h5_e]
    have hsu_inv : pw (-bbe) = pw (scale : Int) / (sulp rv scale).toRat := by
      have h1 : pw bbe * pw (scale : Int) = (sulp rv scale).toRat := by
        rw [hp_eq, Rat.mul_assoc, ← pw_add, Int.add_left_neg, pw_zero, Rat.mul_one]
      have hsu_ne : (sulp rv scale).toRat ≠ 0 := Rat.ne_of_gt (sulp_pos_of_scaled hv)
      have h2 := congrArg (· * (pw (-bbe) * (sulp rv scale).toRat⁻¹)) h1
      have h3 : pw bbe * pw (scale : Int) * (pw (-bbe) * (sulp rv scale).toRat⁻¹) =
          pw (scale : Int) * (sulp rv scale).toRat⁻¹ := by
        calc _ = (pw bbe * pw (-bbe)) * (pw (scale : Int) * (sulp rv scale).toRat⁻¹) := by grind
          _ = 1 * _ := by rw [← pw_add, Int.add_right_neg, pw_zero]
          _ = _ := Rat.one_mul _
      have h4 : (sulp rv scale).toRat * (pw (-bbe) * (sulp rv scale).toRat⁻¹) = pw (-bbe) := by
        calc _ = ((sulp rv scale).toRat * (sulp rv scale).toRat⁻¹) * pw (-bbe) := by grind
          _ = 1 * pw (-bbe) := by rw [Rat.mul_inv_cancel _ hsu_ne]
          _ = pw (-bbe) := Rat.one_mul _
      rw [h3, h4] at h2; rw [Rat.div_def]; exact h2.symm
    have hbd_rat : (bd.val : Rat) / (bs.val : Rat) =
        (bd0.val : Rat) * (((5 ^ bd5 : Nat) : Rat) / ((5 ^ bb5 : Nat) : Rat) * pw ((bd2.toNat : Int) - (bs2.toNat : Int))) := by
      rw [hbd_v, hbs_v]
      simp only [Rat.natCast_mul]
      rw [← pw_natCast bd2.toNat, ← pw_natCast bs2.toNat]
      have h5n : ((5 ^ bb5 : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.2 (Nat.pow_pos (by decide)))
      have h2n : pw (bs2.toNat : Int) ≠ 0 := Rat.ne_of_gt (pw_pos _)
      have hinv2 : (pw (bs2.toNat : Int))⁻¹ = pw (-(bs2.toNat : Int)) := by
        have h1 : pw (-(bs2.toNat : Int)) * pw (bs2.toNat : Int) = 1 := by
          rw [← pw_add, Int.add_left_neg, pw_zero]
        have h2 := congrArg (· * (pw (bs2.toNat : Int))⁻¹) h1
        rw [Rat.mul_assoc, Rat.mul_inv_cancel _ h2n, Rat.mul_one, Rat.one_mul] at h2
        exact h2.symm
      have hinv_p : (((5 ^ bb5 : Nat) : Rat) * pw (bs2.toNat : Int))⁻¹ =
          ((5 ^ bb5 : Nat) : Rat)⁻¹ * pw (-(bs2.toNat : Int)) := by
        have h1 : (((5 ^ bb5 : Nat) : Rat) * pw (bs2.toNat : Int)) *
            (((5 ^ bb5 : Nat) : Rat)⁻¹ * pw (-(bs2.toNat : Int))) = 1 := by
          calc _ = (((5 ^ bb5 : Nat) : Rat) * ((5 ^ bb5 : Nat) : Rat)⁻¹) *
                (pw (bs2.toNat : Int) * pw (-(bs2.toNat : Int))) := by grind
            _ = 1 * 1 := by rw [Rat.mul_inv_cancel _ h5n, ← pw_add, Int.add_right_neg, pw_zero]
            _ = 1 := Rat.one_mul 1
        have hp_ne : ((5 ^ bb5 : Nat) : Rat) * pw (bs2.toNat : Int) ≠ 0 := by intro h; grind
        have h2 := congrArg (fun x => (((5 ^ bb5 : Nat) : Rat) * pw (bs2.toNat : Int))⁻¹ * x) h1
        rw [← Rat.mul_assoc, Rat.inv_mul_cancel _ hp_ne, Rat.one_mul, Rat.mul_one] at h2
        exact h2.symm
      rw [Rat.div_def, Rat.div_def, hinv_p, show (bd2.toNat : Int) - (bs2.toNat : Int) =
          (bd2.toNat : Int) + -(bs2.toNat : Int) by omega, pw_add]
      grind
    rw [hbd_rat, h5_ratio, hsu_inv, hVt_eq, Rat.div_def, Rat.div_def]; grind
  have hdelta_ratio : (({ diff bb bd with sign := false } : Bigint).val : Rat) / (bs.val : Rat) =
      2 * Rat.abs (rv.toRat - V_t * pw (scale : Int)) / (sulp rv scale).toRat := by
    have hdv : ({ diff bb bd with sign := false } : Bigint).val = (diff bb bd).val := rfl
    rw [hdv]
    have hsu_p : 0 < (sulp rv scale).toRat := sulp_pos_of_scaled hv
    have hbs_p : (0 : Rat) < (bs.val : Rat) := Rat.natCast_pos.2 hbs_pos
    have hsub_val : ((diff bb bd).val : Rat) = Rat.abs ((bb.val : Rat) - (bd.val : Rat)) := by
      have h1 := hdiff.1
      by_cases hle : bb.val ≤ bd.val
      · have hmin : min bb.val bd.val = bb.val := Nat.min_eq_left hle
        have hmax : max bb.val bd.val = bd.val := Nat.max_eq_right hle
        rw [hmin, hmax] at h1
        have h2 : ((diff bb bd).val : Rat) + (bb.val : Rat) = (bd.val : Rat) := by
          rw [← Rat.natCast_add, h1]
        have hle_r : (bb.val : Rat) ≤ (bd.val : Rat) := Rat.natCast_le_natCast.2 hle
        rw [abs_eq_ite]; split <;> grind
      · have hgt : bd.val ≤ bb.val := by omega
        have hmin : min bb.val bd.val = bd.val := Nat.min_eq_right hgt
        have hmax : max bb.val bd.val = bb.val := Nat.max_eq_left hgt
        rw [hmin, hmax] at h1
        have h2 : ((diff bb bd).val : Rat) + (bd.val : Rat) = (bb.val : Rat) := by
          rw [← Rat.natCast_add, h1]
        have hge_r : (bd.val : Rat) ≤ (bb.val : Rat) := Rat.natCast_le_natCast.2 hgt
        rw [abs_eq_ite]; split <;> grind
    rw [hsub_val]
    have habs_div : Rat.abs ((bb.val : Rat) - (bd.val : Rat)) / (bs.val : Rat) =
        Rat.abs ((bb.val : Rat) / (bs.val : Rat) - (bd.val : Rat) / (bs.val : Rat)) := by
      have h1 : ((bb.val : Rat) - (bd.val : Rat)) / (bs.val : Rat) =
          (bb.val : Rat) / (bs.val : Rat) - (bd.val : Rat) / (bs.val : Rat) := by
        rw [Rat.div_def, Rat.div_def, Rat.div_def, rat_sub_mul]
      rw [← h1, Rat.div_def, Rat.div_def]
      have hinv_p : 0 < (bs.val : Rat)⁻¹ := Rat.inv_pos.2 hbs_p
      rw [abs_eq_ite, abs_eq_ite]; split
      · rename_i hn
        have hn' : ((bb.val : Rat) - (bd.val : Rat)) * (bs.val : Rat)⁻¹ < 0 := by
          have := Rat.mul_lt_mul_of_pos_right hn hinv_p; rwa [Rat.zero_mul] at this
        rw [ite_eq_left hn', Rat.neg_mul]
      · rename_i hnn
        have hnn' : ¬ (((bb.val : Rat) - (bd.val : Rat)) * (bs.val : Rat)⁻¹ < 0) := by
          have := Rat.mul_le_mul_of_nonneg_right (Rat.not_lt.1 hnn) (Rat.le_of_lt hinv_p)
          rw [Rat.zero_mul] at this; exact Rat.not_lt.2 this
        rw [ite_eq_right hnn']
    rw [habs_div, hbb_bs, hbd_bs]
    have hcomb : 2 * rv.toRat / (sulp rv scale).toRat - 2 * (V_t * pw (scale : Int)) / (sulp rv scale).toRat =
        2 * (rv.toRat - V_t * pw (scale : Int)) * (sulp rv scale).toRat⁻¹ := by
      rw [Rat.div_def, Rat.div_def]; grind
    rw [hcomb, Rat.div_def]
    have h2s : 0 < 2 * (sulp rv scale).toRat⁻¹ := Rat.mul_pos (by decide) (Rat.inv_pos.2 hsu_p)
    rw [abs_eq_ite, abs_eq_ite]; split
    · rename_i hn
      have hn' : rv.toRat - V_t * pw (scale : Int) < 0 := by
        apply Classical.byContradiction; intro hge
        have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.not_lt.1 hge) (Rat.le_of_lt h2s)
        rw [Rat.zero_mul] at h1
        exact Rat.not_le.2 hn (by grind)
      rw [ite_eq_left hn']; grind
    · rename_i hnn
      have hnn' : ¬ (rv.toRat - V_t * pw (scale : Int) < 0) := by
        intro hlt
        have h1 := Rat.mul_lt_mul_of_pos_right hlt h2s
        rw [Rat.zero_mul] at h1
        exact hnn (by grind)
      rw [ite_eq_right hnn']
  have hdsign_iff : (diff bb bd).sign = true ↔ rv.toRat < V_t * pw (scale : Int) := by
    rw [hdiff.2]
    have hbs_p : (0 : Rat) < (bs.val : Rat) := Rat.natCast_pos.2 hbs_pos
    have hsu_p : 0 < (sulp rv scale).toRat := sulp_pos_of_scaled hv
    constructor
    · intro hlt
      have h1 : (bb.val : Rat) / (bs.val : Rat) < (bd.val : Rat) / (bs.val : Rat) := by
        rw [Rat.div_def, Rat.div_def]
        exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlt) (Rat.inv_pos.2 hbs_p)
      rw [hbb_bs, hbd_bs, Rat.div_def, Rat.div_def] at h1
      have h2 := Rat.mul_lt_mul_of_pos_right h1 hsu_p
      rw [Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hsu_p), Rat.mul_one,
        Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hsu_p), Rat.mul_one] at h2
      grind
    · intro hlt
      have h1 : (bb.val : Rat) / (bs.val : Rat) < (bd.val : Rat) / (bs.val : Rat) := by
        rw [hbb_bs, hbd_bs, Rat.div_def, Rat.div_def]
        exact Rat.mul_lt_mul_of_pos_right (by grind) (Rat.inv_pos.2 hsu_p)
      have h2 := Rat.mul_lt_mul_of_pos_right h1 hbs_p
      rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hbs_p), Rat.mul_one,
        Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (Rat.ne_of_gt hbs_p), Rat.mul_one] at h2
      exact Rat.natCast_lt_natCast.1 h2
  have hcmp := cmpSpec_proven { diff bb bd with sign := false } bs hdelta_n hbs_n
  have hrcmp := rat_div_cmp_iff (Rat.natCast_pos.2 hbs_pos) (sulp_pos_of_scaled hv) hdelta_ratio
  have hi_lt : cmp { diff bb bd with sign := false } bs < 0 ↔
      Rat.abs (rv.toRat - V_t * pw (scale : Int)) < pw (-1) * (sulp rv scale).toRat := by
    rw [hcmp.1, ← Rat.natCast_lt_natCast, hrcmp.1]
  have hi_eq : cmp { diff bb bd with sign := false } bs = 0 ↔
      Rat.abs (rv.toRat - V_t * pw (scale : Int)) = pw (-1) * (sulp rv scale).toRat := by
    rw [hcmp.2.1, ← Rat.natCast_inj, hrcmp.2.1]
  have hi_gt : 0 < cmp { diff bb bd with sign := false } bs ↔
      pw (-1) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int)) := by
    rw [hcmp.2.2, ← Rat.natCast_lt_natCast, hrcmp.2.2]
  have hdz_iff : ({ diff bb bd with sign := false } : Bigint).val = 0 ↔ rv.toRat = V_t * pw (scale : Int) := by
    constructor
    · intro hz
      have h1 := hdelta_ratio
      rw [hz, show ((0 : Nat) : Rat) = 0 from rfl, Rat.div_def, Rat.zero_mul] at h1
      have h2 := congrArg (· * (sulp rv scale).toRat) h1
      rw [Rat.zero_mul, Rat.div_def, Rat.mul_assoc,
        Rat.inv_mul_cancel _ (Rat.ne_of_gt (sulp_pos_of_scaled hv)), Rat.mul_one] at h2
      have habs0 : Rat.abs (rv.toRat - V_t * pw (scale : Int)) = 0 := by grind
      rw [abs_eq_ite] at habs0; split at habs0 <;> grind
    · intro heq
      have h1 := hdelta_ratio
      rw [heq, Rat.sub_self, show Rat.abs 0 = 0 by decide, Rat.mul_zero, Rat.div_def, Rat.div_def, Rat.zero_mul] at h1
      have h2 := congrArg (· * (bs.val : Rat)) h1
      rw [Rat.zero_mul, Rat.mul_assoc,
        Rat.inv_mul_cancel _ (Rat.ne_of_gt (Rat.natCast_pos.2 hbs_pos)), Rat.mul_one] at h2
      exact Rat.natCast_inj.1 h2
  have hlsh_gt : 0 < cmp (lshift { diff bb bd with sign := false } 1) bs ↔
      pw (-2) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int)) := by
    have hln := lshift_normal_any (k := 1) hdelta_n
    have hlv : (lshift { diff bb bd with sign := false } 1).val =
        ({ diff bb bd with sign := false } : Bigint).val * 2 := by
      rw [lshiftValue_proven _ _ hdelta_n.limbs]
    have hcm := (cmpSpec_proven _ _ hln hbs_n).2.2
    rw [hcm, hlv, ← Rat.natCast_lt_natCast, Rat.natCast_mul]
    have hratio2 : (({ diff bb bd with sign := false } : Bigint).val : Rat) * ((2 : Nat) : Rat) / (bs.val : Rat) =
        2 * Rat.abs (rv.toRat - V_t * pw (scale : Int)) / (pw (-1) * (sulp rv scale).toRat) := by
      have h2e : ((2 : Nat) : Rat) = (pw (-1))⁻¹ := by decide +kernel
      rw [Rat.div_def, Rat.mul_comm _ ((2 : Nat) : Rat), Rat.mul_assoc, ← Rat.div_def, hdelta_ratio]
      rw [Rat.div_def, Rat.div_def, h2e]
      have hsu_ne : (sulp rv scale).toRat ≠ 0 := Rat.ne_of_gt (sulp_pos_of_scaled hv)
      have hp_ne : pw (-1) ≠ 0 := Rat.ne_of_gt (pw_pos (-1))
      have hinv : (pw (-1) * (sulp rv scale).toRat)⁻¹ = (pw (-1))⁻¹ * (sulp rv scale).toRat⁻¹ := by
        have h1 : (pw (-1) * (sulp rv scale).toRat) * ((pw (-1))⁻¹ * (sulp rv scale).toRat⁻¹) = 1 := by
          calc _ = (pw (-1) * (pw (-1))⁻¹) * ((sulp rv scale).toRat * (sulp rv scale).toRat⁻¹) := by grind
            _ = 1 * 1 := by rw [Rat.mul_inv_cancel _ hp_ne, Rat.mul_inv_cancel _ hsu_ne]
            _ = 1 := Rat.one_mul 1
        have hp2 : pw (-1) * (sulp rv scale).toRat ≠ 0 := by intro h; grind
        have h2 := congrArg (fun x => (pw (-1) * (sulp rv scale).toRat)⁻¹ * x) h1
        rw [← Rat.mul_assoc, Rat.inv_mul_cancel _ hp2, Rat.one_mul, Rat.mul_one] at h2
        exact h2.symm
      rw [hinv]; grind
    have hrc2 := rat_div_cmp_iff (Rat.natCast_pos.2 hbs_pos) (Rat.mul_pos (pw_pos (-1)) (sulp_pos_of_scaled hv)) hratio2
    rw [hrc2.2.2, ← Rat.mul_assoc, ← pw_add]; rfl
  exact ⟨hbs_n, hdelta_n, hbs_pos, hdelta_ratio, hdsign_iff, hi_lt, hi_eq, hi_gt,
    hdz_iff, bigint_zero_iff_x0_wds hdelta_n, hlsh_gt⟩

/-- Post-Bigint continuation of `strtodStep` (definitionally identical to `strtodStep`'s body). -/
def strtodStepCont (rv : F64) (scale nd bcnd : Nat) (odd : Bool) (delta0 bs : Bigint) : Step :=
  let dsign := delta0.sign
  let delta : Bigint := { delta0 with sign := false }
  let i1 := cmp delta bs
  let early : Step ⊕ (Int × Nat) :=
    if nd < bcnd && i1 ≤ 0 then
      if dsign then .inl (.brk rv bcnd)
      else if word1 rv == 0 && (word0 rv &&& Bndry_mask) == 0 then
        let j := (word0 rv &&& Exp_mask) / 2 ^ Exp_shift
        if 2 ≤ (j : Int) - scale then
          .inl (.brk (F64.sub rv (F64.mul dHalf (sulp rv scale))) bcnd)
        else .inr (-1, nd)
      else .inr (-1, nd)
    else .inr (i1, bcnd)
  match early with
  | .inl st => st
  | .inr (i, bcnd) =>
    if i < 0 then
      if dsign || word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0
          || decide ((word0 rv &&& Exp_mask) ≤ (2 * P + 1) * Exp_msk1) then .brk rv bcnd
      else if delta.x0 == 0 && delta.wds ≤ 1 then .brk rv bcnd
      else
        let delta' := lshift delta 1
        if 0 < cmp delta' bs then dropDown rv scale nd bcnd else .brk rv bcnd
    else if i == 0 then
      let afterBoundary : Step :=
        if !odd then .brk rv bcnd
        else if dsign then .brk (F64.add rv (sulp rv scale)) bcnd
        else
          let r := F64.sub rv (sulp rv scale)
          if r.isZero then
            if nd < bcnd then .brk r bcnd else .exit .undfl
          else .brk r bcnd
      if dsign then
        if (word0 rv &&& Bndry_mask) == Bndry_mask && word1 rv == word1Top rv scale then
          .brk (mkWords ((word0 rv &&& Exp_mask) + Exp_msk1) 0) bcnd
        else afterBoundary
      else if (word0 rv &&& Bndry_mask) == 0 && word1 rv == 0 then
        dropDown rv scale nd bcnd
      else afterBoundary
    else adjustStep rv scale nd bcnd dsign delta bs

private theorem rat_nn_of_pos_diff {a b : Rat} (ha : 0 < a) (hb : 0 < b - a) : 0 ≤ b := by grind
private theorem rat_sub_le_abs_l {a b : Rat} : b - a ≤ Rat.abs (a - b) := by rw [abs_eq_ite]; split <;> grind
private theorem rat_sub_le_abs_r {a b : Rat} : a - b ≤ Rat.abs (a - b) := by rw [abs_eq_ite]; split <;> grind
private theorem rat_le_add_of_sub_le {a b c : Rat} (h : b - a ≤ c) : b ≤ a + c := by grind
private theorem rat_lt_add_of_sub_lt {a b c : Rat} (h : b - a < c) : b < a + c := by grind
private theorem rat_sub_lt_of_lt_sub {a b c : Rat} (h : a - b < c) : a - c < b := by grind
private theorem rat_sub_le_of_le_sub {a b c : Rat} (h : a - b ≤ c) : a - c ≤ b := by grind
private theorem rat_sub_lt_of_pos_lt {a b c : Rat} (h1 : 0 < c) (h2 : a < b) : a - c < b := by grind
private theorem rat_lt_add_of_le_pos {a b c : Rat} (h1 : a ≤ b) (h2 : 0 < c) : a < b + c := by grind
private theorem rat_sub_nonneg_of_le {a b : Rat} (h : b ≤ a) : 0 ≤ a - b := by grind
private theorem rat_sub_neg_of_lt {a b : Rat} (h : a < b) : a - b < 0 := by grind
private theorem rat_eq_add_of_neg_sub_eq {a b c : Rat} (h : -(a - b) = c) : b = a + c := by grind
private theorem rat_eq_sub_of_sub_eq {a b c : Rat} (h : a - b = c) : b = a - c := by grind
private theorem rat_lt_add_of_pos {a b : Rat} (h : 0 < b) : a < a + b := by grind
private theorem rat_eq_of_add_one_eq {a b c : Rat} (h1 : a + 1 = c) (h2 : b + 1 = c) : a = b := by grind
private theorem rat_sub_le_of_ge {a b c d : Rat} (h1 : a - b ≤ c) (h2 : b ≤ d) : a - d ≤ c := by grind
private theorem rat_add_two_sub_le {a b c : Rat} (h : b ≤ c) : a + 2 * b - c ≤ a + b := by grind
private theorem rat_add_lt_add_two_add {a b c : Rat} (h1 : 0 < b) (h2 : 0 < c) : a + b < a + 2 * b + c := by grind
private theorem rat_sub_eq_add_sub_two {a b : Rat} : a - b = a - 2 * b + b := by grind
private theorem rat_lt_of_diff_pos {a b c : Rat} (h1 : a < b) (h2 : 0 < c - b) : a < c := by grind
private theorem rat_lt_of_le_diff_pos {a b c : Rat} (h1 : a ≤ b) (h2 : 0 < c - b) : a < c := by grind
private theorem rat_trunc_sum_lt {V V_t rv s p1 p2 sc : Rat}
    (h1 : V_t * sc ≤ rv + p1 * s) (h2 : (V - V_t) * sc < p2 * s) (h3 : p1 * s + p2 * s < s) :
    V * sc < rv + s := by grind
private theorem rat_trunc_hi_lt {V V_t rv p2 sc : Rat}
    (h1 : V_t * sc ≤ rv) (h2 : (V - V_t) * sc < p2) : V * sc < rv + p2 := by grind
private theorem rat_trunc_hi_lt2 {V V_t rv p1 p2 sc : Rat}
    (h1 : V_t * sc ≤ rv) (h2 : (V - V_t) * sc < p2) (h3 : p2 < p1) : V * sc < rv + p1 := by grind
private theorem rat_lt_add_pos_r {a b c d e : Rat} (h1 : a < (b + c) * d) (h2 : 0 < c * d * e) :
    a < (b + c) * d + c * d * e := by grind
private theorem rat_mul_swap4 {a b c : Rat} : a * a * b * c = a * b * c * a := by grind

private theorem strtodStepCont_le_zero_spec {nd scale bcnd : Nat} {rv : F64} {V V_t : Rat}
    {odd : Bool} {delta0 bs : Bigint}
    (hv : ScaledValid rv scale) (hlp : LoopPre V_t scale)
    (h106_hi : scale = 106 → rv.bexp < 1000)
    (hbe_lo : scale = 0 → 160 ≤ rv.bexp)
    (hodd_eq : odd = ((unscale rv scale).mant % 2 == 1))
    (hdsign : delta0.sign = true ↔ rv.toRat < V_t * pw (scale : Int))
    (hi_lt : cmp { delta0 with sign := false } bs < 0 ↔
        Rat.abs (rv.toRat - V_t * pw (scale : Int)) < pw (-1) * (sulp rv scale).toRat)
    (hi_eq : cmp { delta0 with sign := false } bs = 0 ↔
        Rat.abs (rv.toRat - V_t * pw (scale : Int)) = pw (-1) * (sulp rv scale).toRat)
    (hi_gt : 0 < cmp { delta0 with sign := false } bs ↔
        pw (-1) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int)))
    (hdz : ({ delta0 with sign := false } : Bigint).val = 0 ↔ rv.toRat = V_t * pw (scale : Int))
    (hdz_x0 : (({ delta0 with sign := false } : Bigint).x0 = 0 ∧ ({ delta0 with sign := false } : Bigint).wds ≤ 1) ↔
        ({ delta0 with sign := false } : Bigint).val = 0)
    (hlsh_gt : 0 < cmp (lshift { delta0 with sign := false } 1) bs ↔
        pw (-2) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int)))
    (hmode : (bcnd = nd ∧ V = V_t) ∨ (nd < bcnd ∧ 0 < V - V_t ∧ V - V_t < pw (-56) * V_t))
    (hle : Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ pw (-1) * (sulp rv scale).toRat) :
    StepDone scale nd V (strtodStepCont rv scale nd bcnd odd delta0 bs) := by
  have hu := unscale_spec hv
  have hsulp := sulp_toRat_of_scaled hv
  have hsu_p := sulp_pos_of_scaled hv
  have hV_nn : 0 ≤ V := by
    rcases hmode with ⟨_, rfl⟩ | ⟨_, hpos, _⟩
    · exact Rat.le_of_lt hlp.1
    · exact rat_nn_of_pos_diff hlp.1 hpos
  unfold strtodStepCont
  dsimp only
  let dsign := delta0.sign
  let delta : Bigint := { delta0 with sign := false }
  let i1 := cmp delta bs
  have hi1_le : i1 ≤ 0 := by
    apply Int.not_lt.1; intro hgt; exact Rat.not_le.2 (hi_gt.1 hgt) hle
  -- Bound `pw (-56) * V_t * pw scale < pw (-2) * (sulp rv scale).toRat`
  have htrunc_eps : pw (-56) * (V_t * pw (scale : Int)) < pw (-2) * (sulp rv scale).toRat := by
    have hVt_le : V_t * pw (scale : Int) < pw 54 * (sulp rv scale).toRat := by
      have h1 : V_t * pw (scale : Int) ≤ rv.toRat + pw (-1) * (sulp rv scale).toRat :=
        rat_le_add_of_sub_le (Rat.le_trans rat_sub_le_abs_l hle)
      have h2 := rv_lt_pow53_sulp hv
      have h3 : pw 53 * (sulp rv scale).toRat + pw (-1) * (sulp rv scale).toRat ≤ pw 54 * (sulp rv scale).toRat := by
        rw [← Rat.add_mul]
        apply Rat.mul_le_mul_of_nonneg_right _ (Rat.le_of_lt hsu_p)
        decide +kernel
      exact rat_lt_of_lt_of_le (rat_lt_of_le_of_lt h1 (Rat.add_lt_add_right.2 h2)) h3
    have hm := Rat.mul_lt_mul_of_pos_left hVt_le (pw_pos (-56))
    rw [← Rat.mul_assoc (pw (-56)) (pw 54), ← pw_add, show (-56 : Int) + 54 = -2 by decide] at hm
    exact hm
  -- Helper: when `rv ≠ d0` and `¬ (rv.frac = 0 ∧ 2 ≤ rv.bexp - scale)`, `dtoaHalfLo (unscale rv scale) = pw (-1) * (sulp rv scale).toRat * pw (-scale)`.
  have hdlo_full : ∀ (hne : rv ≠ d0), ¬ (rv.frac = 0 ∧ 2 ≤ (rv.bexp : Int) - (scale : Int)) →
      dtoaHalfLo (unscale rv scale) = pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
    intro hne hnot
    have hu_lsb := hu.2.2.2.2.1 hne
    unfold dtoaHalfLo
    have hnot_u : ¬ (2 ≤ (unscale rv scale).bexp ∧ (unscale rv scale).frac = 0) := by
      intro ⟨hbe2, hfr0⟩
      apply hnot
      have hu_be_eq : (unscale rv scale).bexp = rv.bexp - scale := by
        have h1 : pw (unscale rv scale).lsbExp = (sulp rv scale).toRat * pw (-(scale : Int)) := hu_lsb
        rw [hsulp.2.2] at h1
        rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨_, _, _⟩⟩
        · simp only [↓reduceIte] at h1
          have hle_e : (unscale rv 0).lsbExp = rv.lsbExp := pw_inj h1
          unfold F64.lsbExp at hle_e; omega
        · exact absurd h0 hne
        · simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne] at h1
          by_cases h107 : rv.bexp < 107
          · simp only [h107, ↓reduceIte] at h1
            have hle_e : (unscale rv 106).lsbExp = -1074 := pw_inj h1
            unfold F64.lsbExp at hle_e; omega
          · simp only [h107, ↓reduceIte] at h1
            have hle_e : (unscale rv 106).lsbExp = rv.lsbExp - 106 := pw_inj h1
            unfold F64.lsbExp at hle_e; omega
      have hrv_fr : rv.frac = 0 := by
        have h1 : (unscale rv scale).mant = 2 ^ 52 := by
          unfold F64.mant; rw [ite_eq_right (by omega), hfr0, Nat.add_zero]
        have h2 : (unscale rv scale).toRat = pw ((rv.bexp : Int) - (scale : Int) - 1023) := by
          rw [toRat_of_finite hu.1, hu.2.1, ite_eq_right (by decide), h1, ← pw_natCast 52, ← pw_add]
          unfold F64.lsbExp; rw [hu_be_eq]; congr 1; omega
        have h3 : rv.toRat = pw ((rv.bexp : Int) - 1023) := by
          have ha := congrArg (· * pw (scale : Int)) hu.2.2.1
          rw [h2, Rat.mul_assoc rv.toRat, ← pw_add (-(scale : Int)), Int.add_left_neg, pw_zero,
            Rat.mul_one, ← pw_add] at ha
          rw [← ha]; congr 1; omega
        have htr_rv : rv.toRat = (rv.mant : Rat) * pw rv.lsbExp := by
          rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
        have h4 : (rv.mant : Rat) * pw rv.lsbExp = ((2 ^ 52 : Nat) : Rat) * pw rv.lsbExp := by
          rw [← htr_rv, h3, ← pw_natCast 52, ← pw_add]; unfold F64.lsbExp; congr 1; omega
        have h5 := congrArg (· * pw (-rv.lsbExp)) h4
        simp only [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h5
        have h6 : rv.mant = 2 ^ 52 := Rat.natCast_inj.1 h5
        unfold F64.mant at h6; rw [ite_eq_right (by omega)] at h6; omega
      exact ⟨hrv_fr, by omega⟩
    rw [ite_eq_right hnot_u, show (unscale rv scale).lsbExp - 1 = -1 + (unscale rv scale).lsbExp by omega,
      pw_add, hu_lsb, Rat.mul_assoc]
  -- Split by `hmode`: truncated vs exact
  rcases hmode with ⟨hbcnd_eq, hV_eq⟩ | ⟨hnd_lt, hV_gt, hV_diff⟩
  · -- Exact mode: `bcnd = nd`, `V = V_t`
    rw [hbcnd_eq, hV_eq]
    simp only [show ¬ (nd < nd) by omega, decide_false, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
    rcases Int.lt_or_eq_of_le hi1_le with hi_neg | hi_zero
    · -- `i1 < 0`: `|rv - V_t * 2^scale| < 0.5 * sulp`
      have hi_neg' : cmp { delta0 with sign := false } bs < 0 := hi_neg
      simp only [hi_neg', ↓reduceIte]
      have hlt_half := hi_lt.1 hi_neg
      by_cases hcond : (delta0.sign || word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0 ||
          decide ((word0 rv &&& Exp_mask) ≤ (2 * P + 1) * Exp_msk1)) = true
      · simp only [hcond, ↓reduceIte]; rw [stepDone_brk_eq]
        by_cases hrv0 : rv = d0
        · rw [hu.2.2.2.2.2 hrv0]; symm
          have hsc106 : scale = 106 := by
            rcases hv.2.2 with ⟨rfl, h⟩ | ⟨rfl, _⟩
            · rw [hrv0, d0_facts.2.2.1] at h; omega
            · rfl
          subst hsc106
          have hsu_d0 : (sulp d0 106).toRat = pw (-968) := by
            rw [sulp_zero_106]; exact mkWords_55_facts.2.2.2.2.2.2
          rw [hrv0, d0_facts.2.2.2.2.2.2.2, hsu_d0, show ((106 : Nat) : Int) = 106 from rfl,
            Rat.sub_eq_add_neg, Rat.zero_add, abs_neg,
            abs_of_nonneg (Rat.mul_nonneg (Rat.le_of_lt hlp.1) (Rat.le_of_lt (pw_pos 106))),
            ← pw_add, show (-1 : Int) + -968 = -969 by decide] at hlt_half
          have hVt_le : V_t ≤ pw (-1075) := by
            have h1 := Rat.mul_lt_mul_of_pos_right hlt_half (pw_pos (-106))
            rw [Rat.mul_assoc, ← pw_add, show (106 : Int) + -106 = 0 by decide, pw_zero, Rat.mul_one,
              ← pw_add, show (-969 : Int) + -106 = -1075 by decide] at h1
            exact Rat.le_of_lt h1
          exact ofRat_zero_of_le (Rat.le_of_lt hlp.1) hVt_le
        · have hu_nz : (unscale rv scale).isZero = false := by
            cases hc : (unscale rv scale).isZero
            · rfl
            · exact absurd (hu.2.2.2.1.2 hc) hrv0
          have hu_hi : dtoaHalfHi (unscale rv scale) = pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
            unfold dtoaHalfHi
            rw [show (unscale rv scale).lsbExp - 1 = -1 + (unscale rv scale).lsbExp by omega,
              pw_add, hu.2.2.2.2.1 hrv0, Rat.mul_assoc]
          have hVt_lt_hi : V_t < (unscale rv scale).toRat + dtoaHalfHi (unscale rv scale) := by
            rw [hu.2.2.1, hu_hi]
            have h1 : V_t * pw (scale : Int) < rv.toRat + pw (-1) * (sulp rv scale).toRat :=
              rat_lt_add_of_sub_lt (rat_lt_of_le_of_lt rat_sub_le_abs_l hlt_half)
            have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos (-(scale : Int)))
            rwa [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, Rat.add_mul] at h2
          symm; apply ofRat_eq_of_in_interval hu.1 hu.2.1 hu_nz
          left; refine ⟨?_, hVt_lt_hi⟩
          by_cases hds : delta0.sign = true
          · have hlt_rv := hdsign.1 hds
            have hdlo_p : 0 < dtoaHalfLo (unscale rv scale) := by unfold dtoaHalfLo; split <;> exact pw_pos _
            have hge : (unscale rv scale).toRat < V_t := by
              rw [hu.2.2.1]
              have h1 := Rat.mul_lt_mul_of_pos_right hlt_rv (pw_pos (-(scale : Int)))
              rwa [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h1
            exact rat_sub_lt_of_pos_lt hdlo_p hge
          · have hnot : ¬ (rv.frac = 0 ∧ 2 ≤ (rv.bexp : Int) - (scale : Int)) := by
              intro ⟨hfr0, hj2⟩
              simp only [Bool.or_eq_true, decide_eq_true_eq] at hcond
              have hbn := (bndry_zero_iff hv.2.1).2 hfr0
              rcases hcond with ((h1 | h2) | h3) | h4
              · exact absurd h1 hds
              · simp [hbn.1] at h2
              · simp [hbn.2] at h3
              · rw [word0_exp_mask_eq hv.2.1] at h4
                have hEk : Exp_msk1 = 2 ^ 20 := by decide
                have hP : P = 53 := rfl
                rw [hEk, hP] at h4
                have hbe107 : rv.bexp ≤ 107 := by omega
                rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, _⟩
                · have := hbe_lo rfl; omega
                · omega
            rw [hdlo_full hrv0 hnot, hu.2.2.1]
            have h1 : rv.toRat - pw (-1) * (sulp rv scale).toRat < V_t * pw (scale : Int) :=
              rat_sub_lt_of_lt_sub (rat_lt_of_le_of_lt rat_sub_le_abs_r hlt_half)
            have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos (-(scale : Int)))
            rwa [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, rat_sub_mul] at h2
      · -- `¬ hcond`: `dsign = false`, `rv.frac = 0`, `rv.bexp > 107`
        simp only [hcond, Bool.false_eq_true, ↓reduceIte]
        have hcond_f : (delta0.sign || word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0 ||
            decide ((word0 rv &&& Exp_mask) ≤ (2 * P + 1) * Exp_msk1)) = false := Bool.eq_false_iff.2 hcond
        simp only [Bool.or_eq_false_iff, bne_eq_false_iff_eq, decide_eq_false_iff_not] at hcond_f
        have hds_f : delta0.sign = false := hcond_f.1.1.1
        have hfr0 : rv.frac = 0 := (bndry_zero_iff hv.2.1).1 ⟨hcond_f.1.1.2, hcond_f.1.2⟩
        have hbe_gt107 : 107 < rv.bexp := by
          have h4 := hcond_f.2; rw [word0_exp_mask_eq hv.2.1] at h4
          have hEk : Exp_msk1 = 2 ^ 20 := by decide
          have hP : P = 53 := rfl
          rw [hEk, hP] at h4
          omega
        have hne0 : rv ≠ d0 := by
          intro hc; have := congrArg F64.bexp hc; rw [d0_facts.2.2.1] at this; omega
        have hV_le : V_t * pw (scale : Int) ≤ rv.toRat := by
          apply Rat.not_lt.1; intro hlt; exact Bool.noConfusion (hds_f.symm.trans (hdsign.2 hlt))
        by_cases hdel0 : (({ delta0 with sign := false } : Bigint).x0 == 0 &&
            decide (({ delta0 with sign := false } : Bigint).wds ≤ 1)) = true
        · simp only [hdel0, ↓reduceIte]; rw [stepDone_brk_eq]
          simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hdel0
          have heq := hdz.1 (hdz_x0.1 hdel0)
          have hu_nz : (unscale rv scale).isZero = false := by
            cases hc : (unscale rv scale).isZero
            · rfl
            · exact absurd (hu.2.2.2.1.2 hc) hne0
          have hu_eq : (unscale rv scale).toRat = V_t := by
            rw [hu.2.2.1, heq, Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one]
          rw [← hu_eq]; exact (ofRat_toRat_of_finite hu.1 hu.2.1 hu_nz).symm
        · simp only [hdel0, Bool.false_eq_true, ↓reduceIte]
          by_cases hgtq : 0 < cmp (lshift { delta0 with sign := false } 1) bs
          · simp only [hgtq, ↓reduceIte]
            have hdiff_gt : pw (-2) * (sulp rv scale).toRat < rv.toRat - V_t * pw (scale : Int) := by
              have h := hlsh_gt.1 hgtq
              rwa [abs_of_nonneg (rat_sub_nonneg_of_le hV_le)] at h
            have hdiff_le : rv.toRat - V_t * pw (scale : Int) ≤ pw (-1) * (sulp rv scale).toRat := by
              have h := Rat.le_of_lt hlt_half; rwa [abs_of_nonneg (rat_sub_nonneg_of_le hV_le)] at h
            exact dropDown_spec hv hlp (fun h => by have := hbe_lo h; omega) hfr0 hne0 hV_le hdiff_le hdiff_gt
              (fun _ h => by omega)
          · simp only [hgtq, ↓reduceIte]; rw [stepDone_brk_eq]
            have hdiff_le : rv.toRat - V_t * pw (scale : Int) ≤ pw (-2) * (sulp rv scale).toRat := by
              have h := Rat.not_lt.1 (fun hc => hgtq (hlsh_gt.2 hc))
              rwa [abs_of_nonneg (rat_sub_nonneg_of_le hV_le)] at h
            have hu_nz : (unscale rv scale).isZero = false := by
              cases hc : (unscale rv scale).isZero
              · rfl
              · exact absurd (hu.2.2.2.1.2 hc) hne0
            have hu_even_and_dlo : (unscale rv scale).mant % 2 = 0 ∧
                pw (-2) * (sulp rv scale).toRat * pw (-(scale : Int)) ≤ dtoaHalfLo (unscale rv scale) := by
              have h1 : pw (-2) * (sulp rv scale).toRat * pw (-(scale : Int)) = pw ((unscale rv scale).lsbExp - 2) := by
                rw [Rat.mul_assoc, ← hu.2.2.2.2.1 hne0, ← pw_add]; congr 1; omega
              have h2 : pw ((unscale rv scale).lsbExp - 2) ≤ dtoaHalfLo (unscale rv scale) := by
                unfold dtoaHalfLo; split
                · exact Rat.le_refl
                · exact pw_le (by omega)
              have hu_mant : (unscale rv scale).mant = 2 ^ 52 := by
                have hrv_tr : rv.toRat = pw ((rv.bexp : Int) - 1023) := by
                  rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
                  have hm : rv.mant = 2 ^ 52 := by unfold F64.mant; rw [ite_eq_right (by omega), hfr0, Nat.add_zero]
                  rw [hm, ← pw_natCast 52, ← pw_add]; unfold F64.lsbExp; congr 1; omega
                have hl_u : (unscale rv scale).lsbExp = (rv.bexp : Int) - (scale : Int) - 1075 := by
                  have ha := hu.2.2.2.2.1 hne0; rw [hsulp.2.2] at ha
                  rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, h0 | ⟨_, _, _⟩⟩
                  · simp only [↓reduceIte] at ha
                    have : (unscale rv 0).lsbExp = rv.lsbExp := by
                      apply Classical.byContradiction; intro hne_e
                      rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
                      · exact Rat.ne_of_lt (pw_lt hlt) ha
                      · exact Rat.ne_of_gt (pw_lt hgt) ha
                    rw [this]; unfold F64.lsbExp; omega
                  · exact absurd h0 hne0
                  · simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne0,
                      show ¬ rv.bexp < 107 by omega] at ha
                    have : (unscale rv 106).lsbExp = rv.lsbExp - 106 := by
                      apply Classical.byContradiction; intro hne_e
                      rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
                      · exact Rat.ne_of_lt (pw_lt hlt) ha
                      · exact Rat.ne_of_gt (pw_lt hgt) ha
                    rw [this]; unfold F64.lsbExp; omega
                have htr_u : (unscale rv scale).toRat = ((unscale rv scale).mant : Rat) * pw (unscale rv scale).lsbExp := by
                  rw [toRat_of_finite hu.1, hu.2.1, ite_eq_right (by decide)]
                have htr : ((unscale rv scale).mant : Rat) * pw (unscale rv scale).lsbExp =
                    ((2 ^ 52 : Nat) : Rat) * pw (unscale rv scale).lsbExp := by
                  rw [← htr_u, hu.2.2.1, hrv_tr, ← pw_add, ← pw_natCast 52, ← pw_add, hl_u]
                  congr 1; omega
                have htr' := congrArg (· * pw (-(unscale rv scale).lsbExp)) htr
                simp only [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at htr'
                exact Rat.natCast_inj.1 htr'
              exact ⟨by rw [hu_mant], h1 ▸ h2⟩
            have hVt_le_u : V_t ≤ (unscale rv scale).toRat := by
              rw [hu.2.2.1]
              have h1 := Rat.mul_le_mul_of_nonneg_right hV_le (Rat.le_of_lt (pw_pos (-(scale : Int))))
              rwa [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h1
            have hVt_ge_lo : (unscale rv scale).toRat - dtoaHalfLo (unscale rv scale) ≤ V_t := by
              have h1 : rv.toRat - pw (-2) * (sulp rv scale).toRat ≤ V_t * pw (scale : Int) :=
                rat_sub_le_of_le_sub hdiff_le
              have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (-(scale : Int))))
              rw [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, rat_sub_mul, ← hu.2.2.1] at h2
              exact rat_sub_le_of_ge h2 hu_even_and_dlo.2
            have hhi_p : 0 < dtoaHalfHi (unscale rv scale) := pw_pos _
            symm; apply ofRat_eq_of_in_interval hu.1 hu.2.1 hu_nz
            by_cases hlt_lo : (unscale rv scale).toRat - dtoaHalfLo (unscale rv scale) < V_t
            · left; exact ⟨hlt_lo, rat_lt_add_of_le_pos hVt_le_u hhi_p⟩
            · right; exact ⟨hu_even_and_dlo.1, Or.inl (Rat.le_antisymm (Rat.not_lt.1 hlt_lo) hVt_ge_lo)⟩
    · -- `i1 = 0`: `|rv - V_t * 2^scale| = 0.5 * sulp`
      have hi_zero' : cmp { delta0 with sign := false } bs = 0 := hi_zero
      simp only [hi_zero', show ¬ ((0 : Int) < 0) by decide, beq_self_eq_true, ↓reduceIte]
      have heq_half := hi_eq.1 hi_zero
      by_cases hds : delta0.sign = true
      · simp only [hds, ↓reduceIte]
        have hlt_rv := hdsign.1 hds
        have hVt_eq_mid : V_t * pw (scale : Int) = rv.toRat + pw (-1) * (sulp rv scale).toRat := by
          rw [abs_eq_ite, ite_eq_left (rat_sub_neg_of_lt hlt_rv)] at heq_half
          exact rat_eq_add_of_neg_sub_eq heq_half
        have hVt_u_mid : V_t = (unscale rv scale).toRat + pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
          have h1 := congrArg (· * pw (-(scale : Int))) hVt_eq_mid
          rwa [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, Rat.add_mul, ← hu.2.2.1] at h1
        -- Helper for `odd` rounding UP to `F64.add rv (sulp rv scale)`:
        have hround_up : (unscale rv scale).mant % 2 = 1 →
            unscale (F64.add rv (sulp rv scale)) scale = ofRat V_t := by
          intro hodd
          have hadd := add_sulp_spec hv h106_hi
          rcases hadd with ⟨rfl, rfl, hinf⟩ | ⟨hv', hne', hr_val, hu'_val, hu'_par⟩
          · rw [hinf]; change F64.inf false = ofRat V_t
            symm; apply ofRat_inf_of_ge
            have hbm := bigMax_facts
            have hsu0 : (sulp (mkWords Big0 Big1) 0).toRat = pw 971 := by
              have h := hsulp.2.2; simp only [show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero,
                pw_zero, Rat.mul_one, ↓reduceIte] at h
              rw [h, hbm.2.2.2.2.2.1]
            have hmid : (unscale (mkWords Big0 Big1) 0).toRat + pw (-1) * (sulp (mkWords Big0 Big1) 0).toRat * pw (-((0 : Nat) : Int)) = overflowLimit := by
              change (mkWords Big0 Big1).toRat + _ = _
              rw [hsu0, show ((0 : Nat) : Int) = 0 from rfl, Int.neg_zero, pw_zero, Rat.mul_one,
                ← pw_add, show (-1 : Int) + 971 = 970 by decide,
                toRat_of_finite hbm.1, hbm.2.1, ite_eq_right (by decide), hbm.2.2.2.2.1, hbm.2.2.2.2.2.1]
              unfold overflowLimit
              rw [show (971 : Int) = 1 + 970 by decide, pw_add, pw_one, ← Rat.mul_assoc]
              have hc : ((2 ^ 53 - 1 : Nat) : Rat) * 2 + 1 = ((2 ^ 54 - 1 : Nat) : Rat) := by decide +kernel
              conv => lhs; rhs; rw [← Rat.one_mul (pw 970)]
              rw [← Rat.add_mul, hc]
            rw [hVt_u_mid, hmid]; exact Rat.le_refl
          · have hu' := unscale_spec hv'
            have hu'_nz : (unscale (F64.add rv (sulp rv scale)) scale).isZero = false := by
              cases hc : (unscale (F64.add rv (sulp rv scale)) scale).isZero
              · rfl
              · exact absurd (hu'.2.2.2.1.2 hc) hne'
            have hsu_ge : (sulp rv scale).toRat * pw (-(scale : Int)) ≤ pw (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by
              rw [hu'.2.2.2.2.1 hne', (sulp_toRat_of_scaled hv').2.2, hsulp.2.2]
              rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, rfl | ⟨_, _, _⟩⟩
              · simp only [↓reduceIte]; apply pw_le
                have hgt : rv.toRat < (F64.add rv (sulp rv 0)).toRat := by rw [hr_val]; exact rat_lt_add_of_pos hsu_p
                apply Classical.byContradiction; intro hgt_e
                have hlt_e : (F64.add rv (sulp rv 0)).lsbExp < rv.lsbExp := Int.not_le.1 hgt_e
                have h1' : (F64.add rv (sulp rv 0)).toRat < pw ((F64.add rv (sulp rv 0)).lsbExp + 53) := by
                  rw [toRat_of_finite hv'.1, hv'.2.1, ite_eq_right (by decide), pw_add,
                    show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
                  exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt _)) (pw_pos _)
                have h2' : pw (rv.lsbExp + 52) ≤ rv.toRat := by
                  rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide), pw_add,
                    show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
                  have hm : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
                  exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _))
                exact Rat.not_le.2 (rat_lt_of_lt_of_le h1' (pw_le (by omega))) (Rat.le_trans h2' (Rat.le_of_lt hgt))
              · exfalso
                rw [hu.2.2.2.2.2 rfl, show d0.mant = 0 by decide +kernel] at hodd; omega
              · have hne0 : rv ≠ d0 := by
                  intro hc; have := congrArg F64.bexp hc; rw [d0_facts.2.2.1] at this; omega
                simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne', hne0]
                split
                · split
                  · exact Rat.le_refl
                  · apply pw_le; rcases hv'.2.2 with ⟨h, _⟩ | ⟨_, h0 | ⟨hlo', _, _⟩⟩
                    · omega
                    · exact absurd h0 hne'
                    · unfold F64.lsbExp; omega
                · split
                  · exfalso
                    have hge_old : pw (-916) ≤ rv.toRat := by
                      rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
                      have hm : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
                      calc pw (-916) = pw 52 * pw (-968) := by rw [← pw_add]; exact congrArg pw (by decide)
                        _ ≤ (rv.mant : Rat) * pw rv.lsbExp := Rat.le_trans
                            (Rat.mul_le_mul_of_nonneg_right (by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _)))
                            (Rat.mul_le_mul_of_nonneg_left (pw_le (by unfold F64.lsbExp; omega)) Rat.natCast_nonneg)
                    have hgt : rv.toRat < (F64.add rv (sulp rv 106)).toRat := by rw [hr_val]; exact rat_lt_add_of_pos hsu_p
                    have hlt2 : (F64.add rv (sulp rv 106)).toRat < pw (-916) := by
                      rw [toRat_of_finite hv'.1, hv'.2.1, ite_eq_right (by decide)]
                      have hm : ((F64.add rv (sulp rv 106)).mant : Rat) < pw 53 := by
                        rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
                        exact Rat.natCast_lt_natCast.2 (mant_lt _)
                      have hl : (F64.add rv (sulp rv 106)).lsbExp ≤ -969 := by unfold F64.lsbExp; omega
                      exact rat_lt_of_lt_of_le (Rat.mul_lt_mul_of_pos_right hm (pw_pos _)) (by rw [← pw_add]; exact pw_le (by omega))
                    exact Rat.not_le.2 (rat_lt_trans hgt hlt2) hge_old
                  · apply pw_le
                    have hgt : rv.toRat < (F64.add rv (sulp rv 106)).toRat := by rw [hr_val]; exact rat_lt_add_of_pos hsu_p
                    have hle_e : rv.lsbExp ≤ (F64.add rv (sulp rv 106)).lsbExp := by
                      apply Classical.byContradiction; intro hgt_e
                      have hlt_e : (F64.add rv (sulp rv 106)).lsbExp < rv.lsbExp := Int.not_le.1 hgt_e
                      have h1' : (F64.add rv (sulp rv 106)).toRat < pw ((F64.add rv (sulp rv 106)).lsbExp + 53) := by
                        rw [toRat_of_finite hv'.1, hv'.2.1, ite_eq_right (by decide), pw_add,
                          show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
                        exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt _)) (pw_pos _)
                      have h2' : pw (rv.lsbExp + 52) ≤ rv.toRat := by
                        rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide), pw_add,
                          show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
                        have hm : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
                        exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _))
                      exact Rat.not_le.2 (rat_lt_of_lt_of_le h1' (pw_le (by omega))) (Rat.le_trans h2' (Rat.le_of_lt hgt))
                    omega
            have hdlo_le : pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) ≤
                dtoaHalfLo (unscale (F64.add rv (sulp rv scale)) scale) := by
              have hne0 : rv ≠ d0 := by
                intro hc; rw [hu.2.2.2.2.2 hc, show d0.mant = 0 by decide +kernel] at hodd; omega
              have hu_lsb := hu.2.2.2.2.1 hne0
              have hp_le : (unscale rv scale).lsbExp ≤ (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by
                apply Classical.byContradiction; intro hgt
                exact Rat.not_lt.2 (hu_lsb ▸ hsu_ge) (pw_lt (Int.not_le.1 hgt))
              have hl_eq : pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) = pw ((unscale rv scale).lsbExp - 1) := by
                rw [Rat.mul_assoc, ← hu_lsb, ← pw_add]; congr 1; omega
              rw [hl_eq]; unfold dtoaHalfLo; split
              · rename_i hpow2
                have hgt_e : (unscale rv scale).lsbExp < (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by
                  have hmant_u' : (unscale (F64.add rv (sulp rv scale)) scale).mant = 2 ^ 52 := by
                    unfold F64.mant; rw [ite_eq_right (by have := hpow2.1; omega), hpow2.2, Nat.add_zero]
                  have h1 : (unscale rv scale).toRat + pw (unscale rv scale).lsbExp =
                      pw ((unscale (F64.add rv (sulp rv scale)) scale).lsbExp + 52) := by
                    rw [hu_lsb, ← hu'_val, toRat_of_finite hu'.1, hu'.2.1, ite_eq_right (by decide), hmant_u',
                      pw_add, show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
                  apply Classical.byContradiction; intro hle_e
                  have heq_e : (unscale rv scale).lsbExp = (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by omega
                  have h2 : (unscale rv scale).mant = 2 ^ 52 - 1 := by
                    have h3 : (unscale rv scale).toRat = ((unscale rv scale).mant : Rat) * pw (unscale rv scale).lsbExp := by
                      rw [toRat_of_finite hu.1, hu.2.1, ite_eq_right (by decide)]
                    rw [h3, ← heq_e, pw_add, show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast,
                      Rat.mul_comm (pw _)] at h1
                    have h4 : ((2 ^ 52 - 1 : Nat) : Rat) + 1 = ((2 ^ 52 : Nat) : Rat) := by decide +kernel
                    have h6 := congrArg (· * pw (-(unscale rv scale).lsbExp)) h1
                    rw [Rat.add_mul, Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one,
                      Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h6
                    exact Rat.natCast_inj.1 (rat_eq_of_add_one_eq h6 h4)
                  have h3 : (unscale rv scale).bexp = 0 := by
                    have h4 : (unscale rv scale).mant < 2 ^ 52 := by omega
                    unfold F64.mant at h4; split at h4 <;> omega
                  have h4 : (unscale rv scale).lsbExp = -1074 := by unfold F64.lsbExp; rw [h3]; rfl
                  have h5 : (unscale (F64.add rv (sulp rv scale)) scale).lsbExp = -1074 := by omega
                  have h6 := hpow2.1; unfold F64.lsbExp at h5; omega
                exact pw_le (by omega)
              · exact pw_le (by omega)
            have hhalf2 : (sulp rv scale).toRat * pw (-(scale : Int)) =
                2 * (pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int))) := by
              rw [← Rat.mul_assoc, ← Rat.mul_assoc, show (2 : Rat) * pw (-1) = 1 by decide +kernel, Rat.one_mul]
            have hlo_le_V : (unscale (F64.add rv (sulp rv scale)) scale).toRat -
                dtoaHalfLo (unscale (F64.add rv (sulp rv scale)) scale) ≤ V_t := by
              rw [hu'_val, hVt_u_mid, hhalf2]; exact rat_add_two_sub_le hdlo_le
            have hV_lt_hi : V_t < (unscale (F64.add rv (sulp rv scale)) scale).toRat +
                dtoaHalfHi (unscale (F64.add rv (sulp rv scale)) scale) := by
              have hhi_p : 0 < dtoaHalfHi (unscale (F64.add rv (sulp rv scale)) scale) := pw_pos _
              have hp_p : 0 < pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
                rw [Rat.mul_assoc]; exact Rat.mul_pos (pw_pos _) (Rat.mul_pos hsu_p (pw_pos _))
              rw [hu'_val, hVt_u_mid, hhalf2]; exact rat_add_lt_add_two_add hp_p hhi_p
            symm; apply ofRat_eq_of_in_interval hu'.1 hu'.2.1 hu'_nz
            by_cases hlt_s : (unscale (F64.add rv (sulp rv scale)) scale).toRat -
                dtoaHalfLo (unscale (F64.add rv (sulp rv scale)) scale) < V_t
            · left; exact ⟨hlt_s, hV_lt_hi⟩
            · right; exact ⟨by rw [hu'_par, hodd], Or.inl (Rat.le_antisymm (Rat.not_lt.1 hlt_s) hlo_le_V)⟩
        by_cases htop : ((word0 rv &&& Bndry_mask) == Bndry_mask && word1 rv == word1Top rv scale) = true
        · simp only [htop, ↓reduceIte]; rw [stepDone_brk_eq]
          simp only [Bool.and_eq_true, beq_iff_eq] at htop
          have hne0 : rv ≠ d0 := by
            intro hc; rw [hc] at htop
            have : (word0 d0 &&& Bndry_mask) ≠ Bndry_mask := by decide +kernel
            exact this htop.1
          obtain ⟨hadd_eq, hodd⟩ := bndry_top_add_sulp hv hne0 h106_hi htop.1 htop.2
          rw [hadd_eq]; exact hround_up hodd
        · simp only [htop, Bool.false_eq_true, ↓reduceIte]
          by_cases hodd : odd = true
          · simp only [hodd, Bool.not_true, Bool.false_eq_true, ↓reduceIte]; rw [stepDone_brk_eq]
            rw [hodd_eq, beq_iff_eq] at hodd
            exact hround_up hodd
          · simp only [hodd, Bool.not_false, ↓reduceIte]; rw [stepDone_brk_eq]
            have hev : (unscale rv scale).mant % 2 = 0 := by
              have h1 := Bool.eq_false_iff.2 hodd
              rw [hodd_eq, beq_eq_false_iff_ne] at h1; omega
            by_cases hrv0 : rv = d0
            · rw [hu.2.2.2.2.2 hrv0]; symm
              have hsc106 : scale = 106 := by
                rcases hv.2.2 with ⟨rfl, h⟩ | ⟨rfl, _⟩
                · rw [hrv0, d0_facts.2.2.1] at h; omega
                · rfl
              subst hsc106
              have hsu_d0 : (sulp d0 106).toRat = pw (-968) := by
                rw [sulp_zero_106]; exact mkWords_55_facts.2.2.2.2.2.2
              rw [hu.2.2.2.2.2 hrv0, hrv0, d0_facts.2.2.2.2.2.2.2, Rat.zero_add, hsu_d0,
                Rat.mul_assoc, ← pw_add, ← pw_add] at hVt_u_mid
              exact ofRat_zero_of_le (Rat.le_of_lt hlp.1) (by rw [hVt_u_mid]; exact Rat.le_refl)
            · have hu_nz : (unscale rv scale).isZero = false := by
                cases hc : (unscale rv scale).isZero
                · rfl
                · exact absurd (hu.2.2.2.1.2 hc) hrv0
              have hu_hi : dtoaHalfHi (unscale rv scale) = pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
                unfold dtoaHalfHi
                rw [show (unscale rv scale).lsbExp - 1 = -1 + (unscale rv scale).lsbExp by omega,
                  pw_add, hu.2.2.2.2.1 hrv0, Rat.mul_assoc]
              symm; apply ofRat_eq_of_in_interval hu.1 hu.2.1 hu_nz
              right; exact ⟨hev, Or.inr (by rw [hu_hi, hVt_u_mid])⟩
      · -- `dsign = false`: `V_t * 2^scale = rv - 0.5 * sulp`
        simp only [hds, Bool.false_eq_true, ↓reduceIte]
        have hV_le : V_t * pw (scale : Int) ≤ rv.toRat := by
          apply Rat.not_lt.1; intro hlt; exact hds (hdsign.2 hlt)
        have hdiff_eq : rv.toRat - V_t * pw (scale : Int) = pw (-1) * (sulp rv scale).toRat := by
          rwa [abs_of_nonneg (rat_sub_nonneg_of_le hV_le)] at heq_half
        have hne0 : rv ≠ d0 := by
          intro hc; rw [hc, d0_facts.2.2.2.2.2.2.2] at hV_le
          exact Rat.not_le.2 (Rat.mul_pos hlp.1 (pw_pos (scale : Int))) hV_le
        by_cases hfr0 : ((word0 rv &&& Bndry_mask) == 0 && word1 rv == 0) = true
        · simp only [hfr0, ↓reduceIte]
          simp only [Bool.and_eq_true, beq_iff_eq] at hfr0
          have hfr : rv.frac = 0 := (bndry_zero_iff hv.2.1).1 ⟨hfr0.2, hfr0.1⟩
          have hdiff_gt : pw (-2) * (sulp rv scale).toRat < rv.toRat - V_t * pw (scale : Int) := by
            rw [hdiff_eq]; exact Rat.mul_lt_mul_of_pos_right (pw_lt (by decide)) hsu_p
          exact dropDown_spec hv hlp (fun h => by have := hbe_lo h; omega) hfr hne0 hV_le
            (hdiff_eq ▸ Rat.le_refl) hdiff_gt (fun _ _ => hdiff_eq)
        · simp only [hfr0, Bool.false_eq_true, ↓reduceIte]
          have hfr_ne : rv.frac ≠ 0 := by
            intro hf0; have hb := (bndry_zero_iff hv.2.1).2 hf0
            apply hfr0; simp [hb.1, hb.2]
          have hVt_u_mid : V_t = (unscale rv scale).toRat - pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
            have h1 : V_t * pw (scale : Int) = rv.toRat - pw (-1) * (sulp rv scale).toRat :=
              rat_eq_sub_of_sub_eq hdiff_eq
            have h2 := congrArg (· * pw (-(scale : Int))) h1
            rwa [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, rat_sub_mul, ← hu.2.2.1] at h2
          by_cases hodd : odd = true
          · simp only [hodd, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
            rw [hodd_eq, beq_iff_eq] at hodd
            have hsub := sub_sulp_spec hv hne0 hfr_ne
            obtain ⟨hv', hne', hnz', hbe', hr_val, hu'_val, hu'_par⟩ := hsub
            simp only [hnz', Bool.false_eq_true, ↓reduceIte]; rw [stepDone_brk_eq]
            have hu' := unscale_spec hv'
            have hu'_nz : (unscale (F64.sub rv (sulp rv scale)) scale).isZero = false := by
              cases hc : (unscale (F64.sub rv (sulp rv scale)) scale).isZero
              · rfl
              · exact absurd (hu'.2.2.2.1.2 hc) hne'
            have hu'_hi : dtoaHalfHi (unscale (F64.sub rv (sulp rv scale)) scale) =
                pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
              unfold dtoaHalfHi
              have hsu_same : (sulp (F64.sub rv (sulp rv scale)) scale).toRat * pw (-(scale : Int)) =
                  (sulp rv scale).toRat * pw (-(scale : Int)) := by
                rw [(sulp_toRat_of_scaled hv').2.2, hsulp.2.2, hbe']
                simp only [hne', hne0, ↓reduceIte]
                unfold F64.lsbExp; rw [hbe']
              rw [Int.sub_eq_add_neg, Int.add_comm,
                pw_add, hu'.2.2.2.2.1 hne', hsu_same, Rat.mul_assoc]
            have hhalf2 : (sulp rv scale).toRat * pw (-(scale : Int)) =
                2 * (pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int))) := by
              rw [← Rat.mul_assoc, ← Rat.mul_assoc, show (2 : Rat) * pw (-1) = 1 by decide +kernel, Rat.one_mul]
            have hVt_eq_hi : V_t = (unscale (F64.sub rv (sulp rv scale)) scale).toRat +
                dtoaHalfHi (unscale (F64.sub rv (sulp rv scale)) scale) := by
              rw [hu'_val, hu'_hi, hVt_u_mid, hhalf2]; exact rat_sub_eq_add_sub_two
            symm; apply ofRat_eq_of_in_interval hu'.1 hu'.2.1 hu'_nz
            right; exact ⟨by rw [hu'_par, hodd], Or.inr hVt_eq_hi⟩
          · simp only [hodd, Bool.not_false, ↓reduceIte]; rw [stepDone_brk_eq]
            have hev : (unscale rv scale).mant % 2 = 0 := by
              have h1 := Bool.eq_false_iff.2 hodd
              rw [hodd_eq, beq_eq_false_iff_ne] at h1; omega
            have hu_nz : (unscale rv scale).isZero = false := by
              cases hc : (unscale rv scale).isZero
              · rfl
              · exact absurd (hu.2.2.2.1.2 hc) hne0
            have hdlo := hdlo_full hne0 (fun h => hfr_ne h.1)
            symm; apply ofRat_eq_of_in_interval hu.1 hu.2.1 hu_nz
            right; exact ⟨hev, Or.inl (by rw [hdlo, hVt_u_mid])⟩
  · -- Truncated mode: `nd < bcnd`, `0 < V - V_t < 2^-56 * V_t`
    have hi1_le' : cmp { delta0 with sign := false } bs ≤ 0 := hi1_le
    simp only [hnd_lt, hi1_le', decide_true, Bool.and_self, ↓reduceIte]
    by_cases hds : delta0.sign = true
    · -- `dsign = true`: returns `.brk rv bcnd` with `nd < bcnd` -> `bigcomp`!
      simp only [hds, ↓reduceIte]; rw [stepDone_brk_lt hnd_lt]
      have hlt_rv := hdsign.1 hds
      refine ⟨hv, h106_hi, ?_, ?_⟩
      · have h1 : rv.toRat * pw (-(scale : Int)) < V_t := by
          have h2 := Rat.mul_lt_mul_of_pos_right hlt_rv (pw_pos (-(scale : Int)))
          rwa [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h2
        exact Rat.le_of_lt (rat_lt_of_diff_pos h1 hV_gt)
      · have hVt_le : V_t * pw (scale : Int) ≤ rv.toRat + pw (-1) * (sulp rv scale).toRat :=
          rat_le_add_of_sub_le (Rat.le_trans rat_sub_le_abs_l hle)
        have hV_diff_sc : (V - V_t) * pw (scale : Int) < pw (-2) * (sulp rv scale).toRat := by
          have h1 := Rat.mul_lt_mul_of_pos_right hV_diff (pw_pos (scale : Int))
          rw [Rat.mul_assoc] at h1
          exact rat_lt_trans h1 htrunc_eps
        have hsum : V * pw (scale : Int) < rv.toRat + (sulp rv scale).toRat := by
          have h1 : pw (-1) + pw (-2) < 1 := by decide +kernel
          have h2 := Rat.mul_lt_mul_of_pos_right h1 hsu_p
          rw [Rat.add_mul, Rat.one_mul] at h2
          exact rat_trunc_sum_lt hVt_le hV_diff_sc h2
        have h3 := Rat.mul_lt_mul_of_pos_right hsum (pw_pos (-(scale : Int)))
        rw [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h3
        have hp : 0 < (sulp rv scale).toRat * pw (-(scale : Int)) * pw (-1) :=
          Rat.mul_pos (Rat.mul_pos hsu_p (pw_pos _)) (pw_pos _)
        exact rat_lt_add_pos_r h3 hp
    · -- `dsign = false`: `V_t * 2^scale ≤ rv`
      simp only [hds, Bool.false_eq_true, ↓reduceIte]
      have hV_le : V_t * pw (scale : Int) ≤ rv.toRat := by
        apply Rat.not_lt.1; intro hlt; exact hds (hdsign.2 hlt)
      have hne0 : rv ≠ d0 := by
        intro hc; rw [hc, d0_facts.2.2.2.2.2.2.2] at hV_le
        exact Rat.not_le.2 (Rat.mul_pos hlp.1 (pw_pos (scale : Int))) hV_le
      have hdiff_le : rv.toRat - V_t * pw (scale : Int) ≤ pw (-1) * (sulp rv scale).toRat := by
        rwa [abs_of_nonneg (rat_sub_nonneg_of_le hV_le)] at hle
      by_cases hpow2 : (word1 rv == 0 && (word0 rv &&& Bndry_mask) == 0) = true ∧
          2 ≤ (((word0 rv &&& Exp_mask) / 2 ^ Exp_shift : Nat) : Int) - (scale : Int)
      · -- Power of 2 with `2 ≤ rv.bexp - scale`: returns `.brk (rv - 0.5 * sulp) bcnd` -> `bigcomp`!
        have hfr0 : rv.frac = 0 := (bndry_zero_bool_iff hv.2.1).1 hpow2.1
        have hj2 : 2 ≤ (rv.bexp : Int) - (scale : Int) := by
          have := hpow2.2; rwa [word0_exp_div_eq hv.2.1] at this
        simp only [hpow2.1, word0_exp_div_eq hv.2.1, hj2, ↓reduceIte]; rw [stepDone_brk_lt hnd_lt]
        have hsh := sub_half_sulp_spec hv (fun h => by have := hbe_lo h; omega) hfr0 hj2
        refine ⟨hsh.1, fun h106 => by have := h106_hi h106; rw [hsh.2.2.1]; omega, ?_, ?_⟩
        · have h1 : (F64.sub rv (F64.mul dHalf (sulp rv scale))).toRat ≤ V_t * pw (scale : Int) := by
            rw [hsh.2.2.2.2.1]; exact rat_sub_le_of_le_sub hdiff_le
          have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (-(scale : Int))))
          rw [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h2
          exact Rat.le_of_lt (rat_lt_of_le_diff_pos h2 hV_gt)
        · rw [hsh.2.2.2.2.2.2, hsh.2.2.2.2.2.1]
          have hV_diff_sc : (V - V_t) * pw (scale : Int) < pw (-2) * (sulp rv scale).toRat := by
            have h1 := Rat.mul_lt_mul_of_pos_right hV_diff (pw_pos (scale : Int))
            rw [Rat.mul_assoc] at h1
            exact rat_lt_trans h1 htrunc_eps
          have hsum : V * pw (scale : Int) < rv.toRat + pw (-2) * (sulp rv scale).toRat :=
            rat_trunc_hi_lt hV_le hV_diff_sc
          have h2 := Rat.mul_lt_mul_of_pos_right hsum (pw_pos (-(scale : Int)))
          rw [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, Rat.add_mul] at h2
          have h3 : pw (-2) * (sulp rv scale).toRat * pw (-(scale : Int)) =
              pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) * pw (-1) := by
            rw [show (-2 : Int) = -1 + -1 by decide, pw_add]; exact rat_mul_swap4
          rwa [h3] at h2
      · -- Not `(rv.frac = 0 ∧ 2 ≤ rv.bexp - scale)`: sets `i := -1, bcnd := nd` and returns `.brk rv nd`!
        have hnot_p2 : ¬ (rv.frac = 0 ∧ 2 ≤ (rv.bexp : Int) - (scale : Int)) := by
          intro ⟨hf0, hj2⟩
          exact hpow2 ⟨(bndry_zero_bool_iff hv.2.1).2 hf0, by rwa [word0_exp_div_eq hv.2.1]⟩
        have hbranch : (if (word1 rv == 0 && (word0 rv &&& Bndry_mask) == 0) = true then
            if 2 ≤ (((word0 rv &&& Exp_mask) / 2 ^ Exp_shift : Nat) : Int) - (scale : Int) then
              Sum.inl (Step.brk (F64.sub rv (F64.mul dHalf (sulp rv scale))) bcnd)
            else Sum.inr (-1, nd)
          else Sum.inr (-1, nd)) = Sum.inr (-1, nd) := by
          by_cases h1 : (word1 rv == 0 && (word0 rv &&& Bndry_mask) == 0) = true
          · have h2 : ¬ (2 ≤ (((word0 rv &&& Exp_mask) / 2 ^ Exp_shift : Nat) : Int) - (scale : Int)) :=
              fun hj => hpow2 ⟨h1, hj⟩
            rw [ite_eq_left h1, ite_eq_right h2]
          · rw [ite_eq_right h1]
        rw [hbranch]
        dsimp only
        have hcond : (false || word1 rv != 0 || (word0 rv &&& Bndry_mask) != 0 ||
            decide ((word0 rv &&& Exp_mask) ≤ (2 * P + 1) * Exp_msk1)) = true := by
          by_cases hfr0 : rv.frac = 0
          · have hjlt : (rv.bexp : Int) - (scale : Int) < 2 := Int.not_le.1 (fun hj => hnot_p2 ⟨hfr0, hj⟩)
            have hle107 : rv.bexp ≤ 107 := by
              rcases hv.2.2 with ⟨rfl, _⟩ | ⟨rfl, _⟩
              · have := hbe_lo rfl; omega
              · omega
            simp only [Bool.or_eq_true, decide_eq_true_eq]
            right; rw [word0_exp_mask_eq hv.2.1]
            rw [show Exp_msk1 = 2 ^ 20 by decide, show P = 53 by rfl]; omega
          · have hbn := (bndry_nonzero_bool_iff hv.2.1).2 hfr0
            simp only [Bool.or_eq_true] at hbn ⊢
            rcases hbn with h1 | h2
            · left; left; right; exact h1
            · left; right; exact h2
        simp only [show (-1 : Int) < 0 by decide, hcond, ↓reduceIte]; rw [stepDone_brk_eq]
        have hu_nz : (unscale rv scale).isZero = false := by
          cases hc : (unscale rv scale).isZero
          · rfl
          · exact absurd (hu.2.2.2.1.2 hc) hne0
        have hdlo := hdlo_full hne0 hnot_p2
        have hdhi : dtoaHalfHi (unscale rv scale) = pw (-1) * (sulp rv scale).toRat * pw (-(scale : Int)) := by
          unfold dtoaHalfHi
          rw [show (unscale rv scale).lsbExp - 1 = -1 + (unscale rv scale).lsbExp by omega,
            pw_add, hu.2.2.2.2.1 hne0, Rat.mul_assoc]
        symm; apply ofRat_eq_of_in_interval hu.1 hu.2.1 hu_nz
        left
        rw [hdlo, hdhi, hu.2.2.1]
        constructor
        · have h1 : rv.toRat - pw (-1) * (sulp rv scale).toRat ≤ V_t * pw (scale : Int) :=
            rat_sub_le_of_le_sub hdiff_le
          have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (-(scale : Int))))
          rw [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, rat_sub_mul] at h2
          exact rat_lt_of_le_diff_pos h2 hV_gt
        · have hV_diff_sc : (V - V_t) * pw (scale : Int) < pw (-2) * (sulp rv scale).toRat := by
            have h1 := Rat.mul_lt_mul_of_pos_right hV_diff (pw_pos (scale : Int))
            rw [Rat.mul_assoc] at h1
            exact rat_lt_trans h1 htrunc_eps
          have h1 : V * pw (scale : Int) < rv.toRat + pw (-1) * (sulp rv scale).toRat := by
            have hq : pw (-2) * (sulp rv scale).toRat < pw (-1) * (sulp rv scale).toRat :=
              Rat.mul_lt_mul_of_pos_right (pw_lt (by decide)) hsu_p
            exact rat_trunc_hi_lt2 hV_le hV_diff_sc hq
          have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos (-(scale : Int)))
          rwa [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one, Rat.add_mul] at h2

theorem strtodStep_le_zero_spec {bd0 : Bigint} {e : Int} {nd scale bcnd : Nat} {rv : F64} {V V_t : Rat}
    (hv : ScaledValid rv scale) (hlp : LoopPre V_t scale)
    (h106_hi : scale = 106 → rv.bexp < 1000)
    (hbe_lo : scale = 0 → 160 ≤ rv.bexp)
    (hbd0_n : Normal bd0) (hbd0_pos : 0 < bd0.val)
    (he_lo : -1023 ≤ e) (he_hi : e ≤ 1023)
    (hVt_eq : V_t = (bd0.val : Rat) * pow10Q e)
    (hmode : (bcnd = nd ∧ V = V_t) ∨ (nd < bcnd ∧ 0 < V - V_t ∧ V - V_t < pw (-56) * V_t))
    (hle : Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ pw (-1) * (sulp rv scale).toRat) :
    StepDone scale nd V (strtodStep bd0 e nd scale bcnd rv) := by
  have hd := strtodStep_delta_spec hv hbd0_n hbd0_pos he_lo he_hi hVt_eq
  have hsd := sd2b_scaled_spec hv
  obtain ⟨_, _, _, _, hdsign, hi_lt, hi_eq, hi_gt, hdz, hdz_x0, hlsh_gt⟩ := hd
  exact strtodStepCont_le_zero_spec hv hlp h106_hi hbe_lo
    (by rw [hsd.2.2.2.1]) hdsign hi_lt hi_eq hi_gt hdz hdz_x0 hlsh_gt hmode hle

theorem strtodStepCont_gt_zero_eq {rv : F64} {scale nd bcnd : Nat} {odd : Bool} {delta0 bs : Bigint}
    (hgt : 0 < cmp { delta0 with sign := false } bs) :
    strtodStepCont rv scale nd bcnd odd delta0 bs =
      adjustStep rv scale nd bcnd delta0.sign { delta0 with sign := false } bs := by
  unfold strtodStepCont
  dsimp only
  have hle_f : ¬ (cmp { delta0 with sign := false } bs ≤ 0) := Int.not_le.2 hgt
  have hlt_f : ¬ (cmp { delta0 with sign := false } bs < 0) := by omega
  have hne0 : (cmp { delta0 with sign := false } bs == 0) = false := by
    rw [beq_eq_false_iff_ne]; omega
  simp only [hle_f, decide_false, Bool.and_false, Bool.false_eq_true, ↓reduceIte, hlt_f, hne0]

theorem strtodStep_gt_zero_spec {bd0 : Bigint} {e : Int} {nd scale bcnd : Nat} {rv : F64} {V_t : Rat}
    (hv : ScaledValid rv scale)
    (hbd0_n : Normal bd0) (hbd0_pos : 0 < bd0.val)
    (he_lo : -1023 ≤ e) (he_hi : e ≤ 1023)
    (hVt_eq : V_t = (bd0.val : Rat) * pow10Q e)
    (hgt : pw (-1) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int))) :
    ∃ (dsign : Bool) (delta bs : Bigint),
      Normal bs ∧ Normal delta ∧ 0 < bs.val ∧
      (delta.val : Rat) / (bs.val : Rat) = 2 * Rat.abs (rv.toRat - V_t * pw (scale : Int)) / (sulp rv scale).toRat ∧
      (dsign = true ↔ rv.toRat < V_t * pw (scale : Int)) ∧
      strtodStep bd0 e nd scale bcnd rv = adjustStep rv scale nd bcnd dsign delta bs := by
  have hd := strtodStep_delta_spec hv hbd0_n hbd0_pos he_lo he_hi hVt_eq
  obtain ⟨hbs_n, hdelta_n, hbs_pos, hratio, hdsign, _, _, hi_gt, _, _, _⟩ := hd
  refine ⟨_, _, _, hbs_n, hdelta_n, hbs_pos, hratio, hdsign, ?_⟩
  exact strtodStepCont_gt_zero_eq (hi_gt.2 hgt)

end PyLean.Binary64
