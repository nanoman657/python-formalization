import PyLean.Binary64.StrtodScaleDown
import PyLean.Binary64.DtoaDigits
import PyLean.Binary64.CompareProps

/-!
Wave O5c (part 3): `unscale`, `sd2b_scaled_spec`, `sulp` arithmetic (`add`/`sub`/`dropDown`),
`b2d`/`ratio` error bounds, and `bigcomp_spec` for `StrtodCorrectlyRounded`.
-/

namespace PyLean.Binary64

open F64

private theorem rat_mul_inv (a b : Rat) : (a * b)⁻¹ = a⁻¹ * b⁻¹ := by
  by_cases ha : a = 0
  · rw [ha, Rat.zero_mul, Rat.inv_zero, Rat.zero_mul]
  · by_cases hb : b = 0
    · rw [hb, Rat.mul_zero, Rat.inv_zero, Rat.mul_zero]
    · have hab : a * b ≠ 0 := by intro h; grind
      have h1 : (a * b) * (a⁻¹ * b⁻¹) = 1 := by
        calc (a * b) * (a⁻¹ * b⁻¹) = (a * a⁻¹) * (b * b⁻¹) := by grind
          _ = 1 * 1 := by rw [Rat.mul_inv_cancel _ ha, Rat.mul_inv_cancel _ hb]
          _ = 1 := Rat.one_mul 1
      have h2 := congrArg (fun x => (a * b)⁻¹ * x) h1
      rw [← Rat.mul_assoc, Rat.inv_mul_cancel _ hab, Rat.one_mul, Rat.mul_one] at h2
      exact h2.symm

private theorem rat_lt_or_eq_of_le {a b : Rat} (h : a ≤ b) : a < b ∨ a = b := by
  by_cases he : a = b
  · exact Or.inr he
  · left; exact Rat.lt_of_le_of_ne h he

/-! ## Top-level small constant facts (zero `decide +kernel` inside large proofs) -/

def unscale (rv : F64) (scale : Nat) : F64 :=
  if scale != 0 then F64.mul rv (mkWords (Exp_1 - 2 * P * Exp_msk1) 0) else rv

theorem scaleFactor_exact :
    let sf := mkWords (Exp_1 - 2 * P * Exp_msk1) 0
    sf.isFinite = true ∧ sf.sign = false ∧ sf.bexp = 917 ∧ sf.frac = 0 ∧ sf.toRat = pw (-106) := by
  have h1 : (mkWords (Exp_1 - 2 * P * Exp_msk1) 0).isFinite = true ∧
      (mkWords (Exp_1 - 2 * P * Exp_msk1) 0).sign = false ∧
      (mkWords (Exp_1 - 2 * P * Exp_msk1) 0).bexp = 917 ∧
      (mkWords (Exp_1 - 2 * P * Exp_msk1) 0).frac = 0 := by decide +kernel
  refine ⟨h1.1, h1.2.1, h1.2.2.1, h1.2.2.2, ?_⟩
  rw [toRat_of_finite h1.1, h1.2.1, ite_eq_right (by decide)]
  have hm : (mkWords (Exp_1 - 2 * P * Exp_msk1) 0).mant = 2 ^ 52 := by
    unfold F64.mant; rw [h1.2.2.1, h1.2.2.2]; decide
  have hl : (mkWords (Exp_1 - 2 * P * Exp_msk1) 0).lsbExp = -158 := by
    unfold F64.lsbExp; rw [h1.2.2.1]; decide
  rw [hm, hl, ← pw_natCast 52, ← pw_add, show ((52 : Nat) : Int) + -158 = -106 by decide]

theorem bigMax_facts :
    (mkWords Big0 Big1).isFinite = true ∧ (mkWords Big0 Big1).sign = false ∧
    (mkWords Big0 Big1).bexp = 2046 ∧ (mkWords Big0 Big1).frac = 2 ^ 52 - 1 ∧
    (mkWords Big0 Big1).mant = 2 ^ 53 - 1 ∧ (mkWords Big0 Big1).lsbExp = 971 ∧
    (mkWords Big0 Big1).isZero = false := by decide +kernel

theorem d0_facts :
    d0.isFinite = true ∧ d0.sign = false ∧ d0.bexp = 0 ∧ d0.frac = 0 ∧
    d0.mant = 0 ∧ d0.lsbExp = -1074 ∧ d0.isZero = true ∧ d0.toRat = 0 := by decide +kernel

theorem dHalf_facts :
    dHalf.isFinite = true ∧ dHalf.sign = false ∧ dHalf.toRat = pw (-1) := by
  have h1 : dHalf.isFinite = true ∧ dHalf.sign = false ∧ dHalf.bexp = 1022 ∧ dHalf.frac = 0 := by decide +kernel
  refine ⟨h1.1, h1.2.1, ?_⟩
  rw [toRat_of_finite h1.1, h1.2.1, ite_eq_right (by decide)]
  have hm : dHalf.mant = 2 ^ 52 := by unfold F64.mant; rw [h1.2.2.1, h1.2.2.2]; decide
  have hl : dHalf.lsbExp = -53 := by unfold F64.lsbExp; rw [h1.2.2.1]; decide
  rw [hm, hl, ← pw_natCast 52, ← pw_add, show ((52 : Nat) : Int) + -53 = -1 by decide]

theorem sulp_zero_106 : sulp d0 106 = mkWords ((P + 2) * Exp_msk1) 0 := by decide +kernel

theorem sulp_toRat_of_scaled {rv : F64} {scale : Nat} (hv : ScaledValid rv scale) :
    (sulp rv scale).isFinite = true ∧ (sulp rv scale).sign = false ∧
    (sulp rv scale).toRat * pw (-(scale : Int)) =
      if scale = 0 then pw rv.lsbExp
      else if rv = d0 then pw (-1074)
      else if rv.bexp < 107 then pw (-1074)
      else pw (rv.lsbExp - 106) := by
  rcases hv with ⟨hf, hs, ⟨rfl, hb⟩ | ⟨rfl, rfl | ⟨hblo, hbhi, _⟩⟩⟩
  · have hu := ulpSpec_proven rv hs (by omega) hf
    rw [hu.2, show ((0 : Nat) : Int) = 0 from rfl, show -(0 : Int) = 0 from rfl, pw_zero, Rat.mul_one]
    have hubits : (ulpD rv).bits = ((rv.bexp * 2 ^ 20 + 2 ^ 32 - 52 * 2 ^ 20) % 2 ^ 32) * 2 ^ 32 := by
      unfold ulpD mkWords
      rw [exp_word hs, show (P - 1) * Exp_msk1 = 52 * 2 ^ 20 from rfl,
        bits_ofBits_of_lt (by omega), Nat.add_zero]
    have hblt := bexp_lt rv; have hf' := (isFinite_eq rv).1 hf
    have huf : (ulpD rv).isFinite = true := by
      rw [isFinite_eq]; show ((ulpD rv).bits / 2 ^ 52) % 2048 ≠ 2047; rw [hubits]; omega
    have hus : (ulpD rv).sign = false := by
      unfold F64.sign; rw [hubits]; simp; omega
    exact ⟨huf, hus, by simpa using hu.1⟩
  · rw [sulp_zero_106, show P + 2 = 55 from rfl]
    have h55 := mkWords_55_facts
    refine ⟨h55.1, h55.2.1, ?_⟩
    rw [h55.2.2.2.2.2.2, ← pw_add, show (-968 : Int) + -((106 : Nat) : Int) = -1074 by decide]
    simp
  · by_cases h107 : rv.bexp < 107
    · have hsr := sulp_toRat_of_scale106_sub hs h107
      have hseq : sulp rv 106 = mkWords (55 * Exp_msk1) 0 := by
        unfold sulp; rw [exp_word hs]
        have hE : (rv.bexp * 2 ^ 20) / 2 ^ Exp_shift = rv.bexp := by
          unfold Exp_shift; exact Nat.mul_div_cancel _ (by decide)
        rw [hE]
        have hcond : ((106 != 0) && decide (rv.bexp < 2 * P + 1)) = true := by
          simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, decide_eq_true_eq]; unfold P; omega
        rw [ite_eq_left hcond]; rfl
      rw [hseq]
      have h55 := mkWords_55_facts
      have hne : rv ≠ d0 := by intro hc; rw [hc, d0_facts.2.2.1] at hblo; omega
      refine ⟨h55.1, h55.2.1, ?_⟩
      rw [h55.2.2.2.2.2.2, ← pw_add, show (-968 : Int) + -((106 : Nat) : Int) = -1074 by decide]
      simp [hne, h107]
    · have hsr := sulp_toRat_of_normal hf hs (by omega) (Or.inr ⟨rfl, by omega⟩)
      have hseq : sulp rv 106 = ulpD rv := by
        unfold sulp; rw [exp_word hs]
        have hE : (rv.bexp * 2 ^ 20) / 2 ^ Exp_shift = rv.bexp := by
          unfold Exp_shift; exact Nat.mul_div_cancel _ (by decide)
        rw [hE]
        have hcond : ((106 != 0) && decide (rv.bexp < 2 * P + 1)) = false := by
          simp only [Bool.and_eq_false_iff, bne_eq_false_iff_eq, decide_eq_false_iff_not]; right; unfold P; omega
        rw [ite_eq_right (by rw [hcond]; decide)]
      have hubits : (ulpD rv).bits = ((rv.bexp * 2 ^ 20 + 2 ^ 32 - 52 * 2 ^ 20) % 2 ^ 32) * 2 ^ 32 := by
        unfold ulpD mkWords
        rw [exp_word hs, show (P - 1) * Exp_msk1 = 52 * 2 ^ 20 from rfl,
          bits_ofBits_of_lt (by omega), Nat.add_zero]
      have huf : (ulpD rv).isFinite = true := by
        rw [isFinite_eq]; show ((ulpD rv).bits / 2 ^ 52) % 2048 ≠ 2047; rw [hubits]; omega
      have hus : (ulpD rv).sign = false := by
        unfold F64.sign; rw [hubits]; simp; omega
      have hne : rv ≠ d0 := by intro hc; rw [hc, d0_facts.2.2.1] at hblo; omega
      rw [hseq]
      refine ⟨huf, hus, ?_⟩
      rw [← hseq, hsr, ← pw_add]
      simp [hne, h107, Int.sub_eq_add_neg]

/-! ## Exact unscaling and `sd2b` specification -/

private theorem ofRat_eq_of_rep_pos {q : Rat} {m : Nat} {e : Int}
    (hm1 : 1 ≤ m) (hmlt : m < 2 ^ 53) (helo : -1074 ≤ e) (hehi : e ≤ 971)
    (hnorm : e = -1074 ∨ 2 ^ 52 ≤ m) (hq : q = (m : Rat) * pw e) :
    let u := ofRat q
    u.isFinite = true ∧ u.sign = false ∧ u.isZero = false ∧
    u.toRat = q ∧ u.mant = m ∧ u.lsbExp = e := by
  have hrep : Rep binary64 q := ⟨m, e, by change m < 2 ^ 53; omega, by change -1074 ≤ e; omega, Or.inl hq⟩
  have hq_pos : 0 < q := by rw [hq]; exact Rat.mul_pos (natCast_pos' hm1) (pw_pos e)
  have hq_lt_ov : q < overflowLimit := by
    rw [hq]
    have h1 : (m : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := Rat.natCast_le_natCast.2 (by omega)
    have h2 : pw e ≤ pw 971 := pw_le hehi
    have h3 : ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 < overflowLimit := by
      unfold overflowLimit
      rw [show (971 : Int) = 1 + 970 by decide, pw_add, pw_one, ← Rat.mul_assoc]
      exact Rat.mul_lt_mul_of_pos_right (by decide +kernel) (pw_pos 970)
    exact rat_lt_of_le_of_lt
      (Rat.le_trans (Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos e)))
        (Rat.mul_le_mul_of_nonneg_left h2 Rat.natCast_nonneg)) h3
  have habs_lt : Rat.abs q < overflowLimit := by rw [abs_of_nonneg (Rat.le_of_lt hq_pos)]; exact hq_lt_ov
  have hfin : (ofRat q).isFinite = true := (ofRat_isFinite q).2 habs_lt
  have htoRat : (ofRat q).toRat = q := ofRat_exact hrep habs_lt
  have hsgn : (ofRat q).sign = false := ofRat_nonneg_sign_false (Rat.le_of_lt hq_pos)
  have hnz : (ofRat q).isZero = false := by
    cases hc : (ofRat q).isZero
    · rfl
    · rw [toRat_of_isZero hc] at htoRat; exact absurd htoRat.symm (Rat.ne_of_gt hq_pos)
  have hcanon : (ofRat q).lsbExp = e ∧ (ofRat q).mant = m :=
    eq_lsbExp_mant_of_canon hfin hsgn hnz hmlt hnorm.symm helo (by rw [htoRat, hq])
  exact ⟨hfin, hsgn, hnz, htoRat, hcanon.2, hcanon.1⟩

theorem unscale_spec {rv : F64} {scale : Nat} (hv : ScaledValid rv scale) :
    let u := unscale rv scale
    u.isFinite = true ∧ u.sign = false ∧
    u.toRat = rv.toRat * pw (-(scale : Int)) ∧
    (rv = d0 ↔ u.isZero = true) ∧
    (rv ≠ d0 → pw u.lsbExp = (sulp rv scale).toRat * pw (-(scale : Int))) ∧
    (rv = d0 → u = d0) := by
  have hsulp := sulp_toRat_of_scaled hv
  rcases hv with ⟨hf, hs, ⟨rfl, hb⟩ | ⟨rfl, rfl | ⟨hblo, hbhi, hdvd⟩⟩⟩
  · unfold unscale
    simp only [bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
    have hne : rv ≠ d0 := by intro hc; rw [hc, d0_facts.2.2.1] at hb; omega
    have hnz : rv.isZero = false := by
      cases hc : rv.isZero
      · rfl
      · exfalso; exact hne (by rw [eq_zero_of_isZero hc, hs]; rfl)
    refine ⟨hf, hs, by rw [show ((0 : Nat) : Int) = 0 from rfl, show -(0 : Int) = 0 from rfl, pw_zero, Rat.mul_one],
      ⟨fun h => absurd h hne, fun h => by rw [hnz] at h; cases h⟩,
      fun _ => by simpa using hsulp.2.2.symm, fun h => absurd h hne⟩
  · unfold unscale
    simp only [show (106 != 0) = true by decide, ↓reduceIte]
    have hmul : F64.mul d0 (mkWords (Exp_1 - 2 * P * Exp_msk1) 0) = d0 := by decide +kernel
    rw [hmul]
    exact ⟨d0_facts.1, d0_facts.2.1, by rw [d0_facts.2.2.2.2.2.2.2, Rat.zero_mul],
      by simp [d0_facts.2.2.2.2.2.2.1], fun h => absurd rfl h, fun _ => rfl⟩
  · unfold unscale
    simp only [show (106 != 0) = true by decide, ↓reduceIte]
    have hsf := scaleFactor_exact
    have hne : rv ≠ d0 := by intro hc; rw [hc, d0_facts.2.2.1] at hblo; omega
    have hm52 : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
    have hmlt : rv.mant < 2 ^ 53 := mant_lt rv
    have hrv_val : rv.toRat = (rv.mant : Rat) * pw rv.lsbExp := by
      rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
    have hrv_pos : 0 < rv.toRat := by
      rw [hrv_val]; exact Rat.mul_pos (natCast_pos' (by omega)) (pw_pos _)
    have hq_pos : 0 < rv.toRat * pw (-106) := Rat.mul_pos hrv_pos (pw_pos (-106))
    have hmul_eq : F64.mul rv (mkWords (Exp_1 - 2 * P * Exp_msk1) 0) = ofRat (rv.toRat * pw (-106)) := by
      rw [mul_of_finite hf hsf.1, hsf.2.2.2.2, ite_eq_right (Rat.ne_of_gt hq_pos)]
    rw [hmul_eq]
    have hlsb : rv.lsbExp = (rv.bexp : Int) - 1075 := by unfold F64.lsbExp; omega
    by_cases h107 : rv.bexp < 107
    · obtain ⟨q, hq_m⟩ := hdvd h107
      have hq1 : 1 ≤ q := by
        apply Classical.byContradiction; intro h0
        have : q = 0 := by omega
        rw [this, Nat.mul_zero] at hq_m; omega
      have hqlt : q < 2 ^ 52 := by
        have h2p : 2 ≤ 2 ^ (107 - rv.bexp) := by
          have := Nat.pow_le_pow_right (by decide : 0 < 2) (show 1 ≤ 107 - rv.bexp by omega)
          simpa using this
        have : 2 * q ≤ 2 ^ (107 - rv.bexp) * q := Nat.mul_le_mul_right q h2p
        omega
      have hval_q : rv.toRat * pw (-106) = (q : Rat) * pw (-1074) := by
        have hp : ((2 ^ (107 - rv.bexp) : Nat) : Rat) * (pw rv.lsbExp * pw (-106)) = pw (-1074) := by
          rw [← pw_natCast (107 - rv.bexp), ← pw_add, ← pw_add]; congr 1; omega
        calc rv.toRat * pw (-106)
            = ((2 ^ (107 - rv.bexp) : Nat) : Rat) * (q : Rat) * pw rv.lsbExp * pw (-106) := by
                rw [hrv_val, hq_m, Rat.natCast_mul]
          _ = (q : Rat) * (((2 ^ (107 - rv.bexp) : Nat) : Rat) * (pw rv.lsbExp * pw (-106))) := by grind
          _ = (q : Rat) * pw (-1074) := by rw [hp]
      have hof := ofRat_eq_of_rep_pos (m := q) (e := -1074) hq1 (by omega) (by decide) (by decide) (Or.inl rfl) hval_q
      refine ⟨hof.1, hof.2.1, hof.2.2.2.1, ⟨fun h => absurd h hne, fun h => by rw [hof.2.2.1] at h; cases h⟩,
        fun _ => by rw [hof.2.2.2.2.2, hsulp.2.2]; simp [hne, h107], fun h => absurd h hne⟩
    · have hval_q : rv.toRat * pw (-106) = (rv.mant : Rat) * pw (rv.lsbExp - 106) := by
        rw [hrv_val, Rat.mul_assoc, ← pw_add, Int.sub_eq_add_neg]
      have hof := ofRat_eq_of_rep_pos (m := rv.mant) (e := rv.lsbExp - 106) (by omega) hmlt
        (by omega) (by omega) (Or.inr hm52) hval_q
      refine ⟨hof.1, hof.2.1, hof.2.2.2.1, ⟨fun h => absurd h hne, fun h => by rw [hof.2.2.1] at h; cases h⟩,
        fun _ => by rw [hof.2.2.2.2.2, hsulp.2.2]; simp [hne, h107], fun h => absurd h hne⟩

private theorem sd2b_d0_106 : sd2b d0 106 = ({ x := [0] }, -1074) := by decide +kernel

theorem sd2b_scaled_spec {rv : F64} {scale : Nat} (hv : ScaledValid rv scale) :
    let (b, bbe) := sd2b rv scale
    let u := unscale rv scale
    Normal b ∧ b.val = u.mant ∧ bbe = u.lsbExp ∧
    b.x0 % 2 = u.mant % 2 ∧
    (b.val : Rat) * pw bbe = rv.toRat * pw (-(scale : Int)) ∧
    pw bbe = (sulp rv scale).toRat * pw (-(scale : Int)) := by
  have hu := unscale_spec hv
  have hsulp := sulp_toRat_of_scaled hv
  have hval2 : ∀ a t : Nat, Bigint.val { x := if t == 0 then [a] else [a, t] } = a + 2 ^ 32 * t := by
    intro a t; by_cases ht : t = 0 <;> simp [ht, Bigint.val, Bigint.limbsVal]
  have hx02 : ∀ a t : Nat, Bigint.x0 { x := if t == 0 then [a] else [a, t] } = a := by
    intro a t; by_cases ht : t = 0 <;> simp [ht, Bigint.x0]
  have hnorm2 : ∀ a t : Nat, a < 2 ^ 32 → t < 2 ^ 32 → Normal { x := if t == 0 then [a] else [a, t] } := by
    intro a t ha ht
    by_cases ht0 : t = 0
    · simp only [ht0, beq_self_eq_true, ↓reduceIte]
      exact ⟨fun d hd => by simp at hd; rw [hd]; exact ha, by simp, Or.inl rfl⟩
    · simp only [ht0, beq_iff_eq, ↓reduceIte]
      exact ⟨fun d hd => by simp at hd; rcases hd with rfl | rfl <;> assumption, by simp, Or.inr (by simp [Bigint.top, ht0])⟩
  rcases hv with ⟨hf, hs, ⟨rfl, hb⟩ | ⟨rfl, rfl | ⟨hblo, hbhi, hdvd⟩⟩⟩
  · have hsd := sd2bSpec_proven rv hs hf
    have hu_eq : unscale rv 0 = rv := rfl
    have hE : (word0 rv &&& Exp_mask) / 2 ^ Exp_shift = rv.bexp := by
      rw [exp_word hs]; unfold Exp_shift; exact Nat.mul_div_cancel _ (by decide)
    obtain ⟨_, hw1, hfh⟩ := word_parts rv
    have hF := frac_word rv
    have hor : rv.frac / 2 ^ 32 ||| Exp_msk1 = rv.frac / 2 ^ 32 + 2 ^ 20 := by
      have := Nat.two_pow_add_eq_or_of_lt (i := 20) hfh 1
      rw [Nat.or_comm]; change 2 ^ 20 * 1 ||| rv.frac / 2 ^ 32 = _; rw [← this]; omega
    have hsd_eq : (sd2b rv 0).1 = { x := if (rv.frac / 2 ^ 32 + 2 ^ 20) == 0 then [rv.frac % 2 ^ 32] else [rv.frac % 2 ^ 32, rv.frac / 2 ^ 32 + 2 ^ 20] } := by
      unfold sd2b
      simp only [hE, hF, hw1, bne_self_eq_false, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
      have hlt : ¬ (Etiny - 1 + ((rv.bexp : Nat) : Int)) < Etiny := by unfold Etiny; omega
      simp only [hlt, ↓reduceIte, hor]
    have hlt0 : rv.frac % 2 ^ 32 < 2 ^ 32 := Nat.mod_lt _ (by decide)
    have hlt1 : rv.frac / 2 ^ 32 + 2 ^ 20 < 2 ^ 32 := by omega
    have hnorm : Normal (sd2b rv 0).1 := by rw [hsd_eq]; exact hnorm2 _ _ hlt0 hlt1
    have hx0 : (sd2b rv 0).1.x0 % 2 = rv.mant % 2 := by
      rw [hsd_eq, hx02]; unfold F64.mant; rw [ite_eq_right (by omega)]; omega
    have hne : rv ≠ d0 := by intro hc; rw [hc, d0_facts.2.2.1] at hb; omega
    dsimp only
    refine ⟨hnorm, hsd.1, hsd.2, hx0, ?_, ?_⟩
    · rw [hsd.1, hsd.2, show ((0 : Nat) : Int) = 0 from rfl, show -(0 : Int) = 0 from rfl, pw_zero, Rat.mul_one,
        toRat_of_finite hf, hs, ite_eq_right (by decide)]
    · have h1 := hu.2.2.2.2.1 hne; change pw rv.lsbExp = _ at h1; rw [hsd.2, h1]
  · have hu_eq : unscale d0 106 = d0 := hu.2.2.2.2.2 rfl
    rw [sd2b_d0_106, hu_eq]
    refine ⟨⟨fun d hd => by simp at hd; rw [hd]; decide, by simp, Or.inl rfl⟩,
      by simp [Bigint.val, Bigint.limbsVal, d0_facts.2.2.2.2.1],
      d0_facts.2.2.2.2.2.1.symm, by simp [Bigint.x0, d0_facts.2.2.2.2.1],
      by simp [Bigint.val, Bigint.limbsVal, d0_facts.2.2.2.2.2.2.2], ?_⟩
    rw [hsulp.2.2]; simp
  · have hne : rv ≠ d0 := by intro hc; rw [hc, d0_facts.2.2.1] at hblo; omega
    have hE : (word0 rv &&& Exp_mask) / 2 ^ Exp_shift = rv.bexp := by
      rw [exp_word hs]; unfold Exp_shift; exact Nat.mul_div_cancel _ (by decide)
    obtain ⟨_, hw1, hfh⟩ := word_parts rv
    have hF := frac_word rv
    have hor : rv.frac / 2 ^ 32 ||| Exp_msk1 = rv.frac / 2 ^ 32 + 2 ^ 20 := by
      have := Nat.two_pow_add_eq_or_of_lt (i := 20) hfh 1
      rw [Nat.or_comm]; change 2 ^ 20 * 1 ||| rv.frac / 2 ^ 32 = _; rw [← this]; omega
    have hmant : rv.mant = rv.frac % 2 ^ 32 + 2 ^ 32 * (rv.frac / 2 ^ 32 + 2 ^ 20) := by
      unfold F64.mant; rw [ite_eq_right (by omega)]; omega
    have hlsb : rv.lsbExp = (rv.bexp : Int) - 1075 := by unfold F64.lsbExp; omega
    have hlt0 : rv.frac % 2 ^ 32 < 2 ^ 32 := Nat.mod_lt _ (by decide)
    have hlt1 : rv.frac / 2 ^ 32 + 2 ^ 20 < 2 ^ 32 := by omega
    have hlt_et : ¬ (Etiny - 1 + ((rv.bexp : Nat) : Int)) < Etiny := by unfold Etiny; omega
    have hcond_sc : ((106 != 0) && (rv.frac % 2 ^ 32 != 0 || rv.frac / 2 ^ 32 + 2 ^ 20 != 0)) = true := by
      simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, ne_eq]
      exact ⟨by decide, Or.inr (by omega)⟩
    have hu_nz : (unscale rv 106).isZero = false := by
      cases hc : (unscale rv 106).isZero
      · rfl
      · exact absurd (hu.2.2.2.1.2 hc) hne
    have hu_val : ((unscale rv 106).mant : Rat) * pw (unscale rv 106).lsbExp = rv.toRat * pw (-((106 : Nat) : Int)) := by
      rw [← hu.2.2.1, toRat_of_finite hu.1, hu.2.1, ite_eq_right (by decide)]
    have hu_lsb : pw (unscale rv 106).lsbExp = (sulp rv 106).toRat * pw (-((106 : Nat) : Int)) := hu.2.2.2.2.1 hne
    by_cases h107 : rv.bexp < 107
    · have hbe_lt : Etiny - 1 + ((rv.bexp : Nat) : Int) - ((106 : Nat) : Int) < Etiny := by unfold Etiny; omega
      have hsc_eq : (Etiny - (Etiny - 1 + ((rv.bexp : Nat) : Int) - ((106 : Nat) : Int))).toNat = 107 - rv.bexp := by
        unfold Etiny; omega
      have hu_lsb_eq : (unscale rv 106).lsbExp = -1074 := by
        have h1 := hu_lsb
        rw [hsulp.2.2] at h1; simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, h107] at h1
        apply Classical.byContradiction; intro hne_e
        rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
        · exact Rat.ne_of_lt (pw_lt hlt) h1
        · exact Rat.ne_of_gt (pw_lt hgt) h1
      have hdiv_val : (unscale rv 106).mant = rv.mant / 2 ^ (107 - rv.bexp) := by
        obtain ⟨q, hq⟩ := hdvd h107
        have hq_eq : rv.mant / 2 ^ (107 - rv.bexp) = q := by
          rw [hq, Nat.mul_comm, Nat.mul_div_cancel _ (Nat.two_pow_pos _)]
        rw [hq_eq]
        have h2 : ((unscale rv 106).mant : Rat) * pw (-1074) = (q : Rat) * pw (-1074) := by
          have hp : ((2 ^ (107 - rv.bexp) : Nat) : Rat) * (pw rv.lsbExp * pw (-((106 : Nat) : Int))) = pw (-1074) := by
            rw [← pw_natCast (107 - rv.bexp), ← pw_add, ← pw_add]; congr 1; omega
          calc ((unscale rv 106).mant : Rat) * pw (-1074)
              = rv.toRat * pw (-((106 : Nat) : Int)) := by rw [← hu_lsb_eq, hu_val]
            _ = ((2 ^ (107 - rv.bexp) : Nat) : Rat) * (q : Rat) * pw rv.lsbExp * pw (-((106 : Nat) : Int)) := by
                  rw [toRat_of_finite hf, hs, ite_eq_right (by decide), hq, Rat.natCast_mul]
            _ = (q : Rat) * (((2 ^ (107 - rv.bexp) : Nat) : Rat) * (pw rv.lsbExp * pw (-((106 : Nat) : Int)))) := by grind
            _ = (q : Rat) * pw (-1074) := by rw [hp]
        have h3 := congrArg (· * pw 1074) h2
        simp only [Rat.mul_assoc, ← pw_add, show (-1074 : Int) + 1074 = 0 by decide, pw_zero, Rat.mul_one] at h3
        exact Rat.natCast_inj.1 h3
      by_cases h32 : 32 ≤ 107 - rv.bexp
      · have hdiv_step : rv.mant / 2 ^ (107 - rv.bexp) = (rv.frac / 2 ^ 32 + 2 ^ 20) / 2 ^ (107 - rv.bexp - 32) := by
          conv => lhs; rw [show 107 - rv.bexp = 32 + (107 - rv.bexp - 32) by omega]
          rw [Nat.pow_add, ← Nat.div_div_eq_div_mul, hmant]
          have : (rv.frac % 2 ^ 32 + 2 ^ 32 * (rv.frac / 2 ^ 32 + 2 ^ 20)) / 2 ^ 32 = rv.frac / 2 ^ 32 + 2 ^ 20 := by omega
          rw [this]
        have hsd_eq : sd2b rv 106 = ({ x := [(rv.frac / 2 ^ 32 + 2 ^ 20) / 2 ^ (107 - rv.bexp - 32)] }, -1074) := by
          unfold sd2b
          simp only [hE, hF, hw1, hlt_et, ↓reduceIte, hor, hcond_sc, hbe_lt, hsc_eq, h32]
          by_cases hk0 : (107 - rv.bexp - 32 != 0) = true
          · simp only [hk0, ↓reduceIte, shl32, Nat.zero_mul, Nat.zero_mod, Nat.or_zero, Nat.zero_div,
              beq_self_eq_true]; rfl
          · have hk0_f : (107 - rv.bexp - 32 != 0) = false := Bool.eq_false_iff.2 hk0
            have hkeq : 107 - rv.bexp - 32 = 0 := by simp at hk0_f; exact hk0_f
            simp only [hk0_f, Bool.false_eq_true, ↓reduceIte, beq_self_eq_true, hkeq, Nat.pow_zero, Nat.div_one]; rfl
        rw [hsd_eq]; dsimp only
        have ha_lt : (rv.frac / 2 ^ 32 + 2 ^ 20) / 2 ^ (107 - rv.bexp - 32) < 2 ^ 32 :=
          Nat.lt_of_le_of_lt (Nat.div_le_self _ _) hlt1
        refine ⟨⟨fun d hd => by simp at hd; rw [hd]; exact ha_lt, by simp, Or.inl rfl⟩,
          by simp [Bigint.val, Bigint.limbsVal, hdiv_val, hdiv_step],
          hu_lsb_eq.symm,
          by simp [Bigint.x0, hdiv_val, hdiv_step],
          ?_, ?_⟩
        · rw [show ({ x := [(rv.frac / 2 ^ 32 + 2 ^ 20) / 2 ^ (107 - rv.bexp - 32)] } : Bigint).val = (unscale rv 106).mant by
            simp [Bigint.val, Bigint.limbsVal, hdiv_val, hdiv_step], ← hu_lsb_eq]; exact hu_val
        · rw [← hu_lsb_eq]; exact hu_lsb
      · let k := 107 - rv.bexp
        let x0 := rv.frac % 2 ^ 32
        let x1 := rv.frac / 2 ^ 32 + 2 ^ 20
        have hk_pos : 1 ≤ k := by omega
        have hk_lt : k < 32 := by omega
        have hlo_lt : x0 / 2 ^ k < 2 ^ (32 - k) := by
          rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos k), ← Nat.pow_add, show 32 - k + k = 32 by omega]
          exact hlt0
        have hsh_eq : shl32 x1 (32 - k) = 2 ^ (32 - k) * (x1 % 2 ^ k) := by
          unfold shl32
          rw [Nat.mul_comm x1, show 2 ^ 32 = 2 ^ (32 - k) * 2 ^ k by rw [← Nat.pow_add]; congr 1; omega,
            Nat.mul_mod_mul_left]
        have hor' : (x0 / 2 ^ k) ||| shl32 x1 (32 - k) = x0 / 2 ^ k + 2 ^ (32 - k) * (x1 % 2 ^ k) := by
          rw [hsh_eq, Nat.or_comm, ← Nat.two_pow_add_eq_or_of_lt hlo_lt (x1 % 2 ^ k), Nat.add_comm]
        have hlt_a : x0 / 2 ^ k + 2 ^ (32 - k) * (x1 % 2 ^ k) < 2 ^ 32 := by
          have h1 : x1 % 2 ^ k ≤ 2 ^ k - 1 := Nat.le_sub_one_of_lt (Nat.mod_lt _ (Nat.two_pow_pos k))
          have h2 : 2 ^ (32 - k) * (x1 % 2 ^ k) + 2 ^ (32 - k) ≤ 2 ^ 32 := by
            have := Nat.mul_le_mul_left (2 ^ (32 - k)) (show x1 % 2 ^ k + 1 ≤ 2 ^ k by omega)
            rw [Nat.mul_add, Nat.mul_one, ← Nat.pow_add, show 32 - k + k = 32 by omega] at this; exact this
          omega
        have hlt_b : x1 / 2 ^ k < 2 ^ 32 := Nat.lt_of_le_of_lt (Nat.div_le_self _ _) hlt1
        have hcombine : (x0 / 2 ^ k + 2 ^ (32 - k) * (x1 % 2 ^ k)) + 2 ^ 32 * (x1 / 2 ^ k) = rv.mant / 2 ^ k := by
          have hpow : 2 ^ 32 = 2 ^ (32 - k) * 2 ^ k := by rw [← Nat.pow_add]; congr 1; omega
          have hdiv_eq : (x0 + 2 ^ 32 * x1) / 2 ^ k = x0 / 2 ^ k + 2 ^ (32 - k) * x1 := by
            rw [hpow, Nat.mul_assoc, Nat.mul_comm (2 ^ k) x1, ← Nat.mul_assoc,
              Nat.add_mul_div_right _ _ (Nat.two_pow_pos k)]
          rw [hmant, hdiv_eq]
          have hx1_split : x1 = 2 ^ k * (x1 / 2 ^ k) + x1 % 2 ^ k := (Nat.div_add_mod x1 (2 ^ k)).symm
          calc (x0 / 2 ^ k + 2 ^ (32 - k) * (x1 % 2 ^ k)) + 2 ^ 32 * (x1 / 2 ^ k)
              = x0 / 2 ^ k + (2 ^ (32 - k) * (x1 % 2 ^ k) + 2 ^ (32 - k) * (2 ^ k * (x1 / 2 ^ k))) := by
                  rw [hpow, Nat.mul_assoc, Nat.add_assoc]
            _ = x0 / 2 ^ k + 2 ^ (32 - k) * (2 ^ k * (x1 / 2 ^ k) + x1 % 2 ^ k) := by
                  rw [← Nat.mul_add, Nat.add_comm (x1 % 2 ^ k)]
            _ = x0 / 2 ^ k + 2 ^ (32 - k) * x1 := by rw [← hx1_split]
        have hsd_eq : sd2b rv 106 =
            ({ x := if (x1 / 2 ^ k == 0) = true then [x0 / 2 ^ k + 2 ^ (32 - k) * (x1 % 2 ^ k)]
                    else [x0 / 2 ^ k + 2 ^ (32 - k) * (x1 % 2 ^ k), x1 / 2 ^ k] }, -1074) := by
          unfold sd2b
          have hk_ne : (107 - rv.bexp != 0) = true := by simp; omega
          simp only [hE, hF, hw1, hlt_et, ↓reduceIte, hor, hcond_sc, hbe_lt, hsc_eq, h32, hk_ne]
          change (({ x := if (x1 / 2 ^ k == 0) = true then [x0 / 2 ^ k ||| shl32 x1 (32 - k)]
                          else [x0 / 2 ^ k ||| shl32 x1 (32 - k), x1 / 2 ^ k] } : Bigint), Etiny) = _
          rw [hor']; rfl
        rw [hsd_eq]; dsimp only
        refine ⟨hnorm2 _ _ hlt_a hlt_b,
          by rw [hval2, hcombine, hdiv_val],
          hu_lsb_eq.symm,
          by rw [hx02, hdiv_val, ← hcombine]; omega,
          ?_, ?_⟩
        · rw [hval2, hcombine, ← hdiv_val, ← hu_lsb_eq]; exact hu_val
        · rw [← hu_lsb_eq]; exact hu_lsb
    · have hbe_ge : ¬ Etiny - 1 + ((rv.bexp : Nat) : Int) - ((106 : Nat) : Int) < Etiny := by unfold Etiny; omega
      have hu_lsb_eq : (unscale rv 106).lsbExp = rv.lsbExp - 106 := by
        have h1 := hu_lsb
        rw [hsulp.2.2] at h1; simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, h107] at h1
        apply Classical.byContradiction; intro hne_e
        rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
        · exact Rat.ne_of_lt (pw_lt hlt) h1
        · exact Rat.ne_of_gt (pw_lt hgt) h1
      have hu_mant_eq : (unscale rv 106).mant = rv.mant := by
        have h2 : ((unscale rv 106).mant : Rat) * pw (rv.lsbExp - 106) = (rv.mant : Rat) * pw (rv.lsbExp - 106) := by
          conv => lhs; rw [← hu_lsb_eq]
          rw [hu_val, toRat_of_finite hf, hs, ite_eq_right (by decide),
            Rat.mul_assoc, ← pw_add, show rv.lsbExp + -((106 : Nat) : Int) = rv.lsbExp - 106 by omega]
        have h3 := congrArg (· * pw (-(rv.lsbExp - 106))) h2
        simp only [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h3
        exact Rat.natCast_inj.1 h3
      have he_eq : Etiny - 1 + ((rv.bexp : Nat) : Int) - ((106 : Nat) : Int) = rv.lsbExp - 106 := by
        unfold Etiny; omega
      have hsd_eq : sd2b rv 106 =
          ({ x := if (rv.frac / 2 ^ 32 + 2 ^ 20 == 0) = true then [rv.frac % 2 ^ 32]
                  else [rv.frac % 2 ^ 32, rv.frac / 2 ^ 32 + 2 ^ 20] }, rv.lsbExp - 106) := by
        unfold sd2b
        simp only [hE, hF, hw1, hlt_et, ↓reduceIte, hor, hcond_sc, hbe_ge]
        rw [he_eq]
      rw [hsd_eq]; dsimp only
      refine ⟨hnorm2 _ _ hlt0 hlt1,
        by rw [hval2, ← hmant, hu_mant_eq],
        hu_lsb_eq.symm,
        by rw [hx02, hu_mant_eq, hmant]; omega,
        ?_, ?_⟩
      · rw [hval2, ← hmant, ← hu_mant_eq, ← hu_lsb_eq]; exact hu_val
      · rw [← hu_lsb_eq]; exact hu_lsb

/-! ## Exact `sulp` addition, subtraction, `word1Top`, and `dropDown` -/

theorem add_sulp_spec {rv : F64} {scale : Nat} (hv : ScaledValid rv scale)
    (h106_hi : scale = 106 → rv.bexp < 1000) :
    let r := F64.add rv (sulp rv scale)
    (scale = 0 ∧ rv = mkWords Big0 Big1 ∧ r = F64.inf false) ∨
    (ScaledValid r scale ∧ r ≠ d0 ∧
      r.toRat = rv.toRat + (sulp rv scale).toRat ∧
      (unscale r scale).toRat = (unscale rv scale).toRat + (sulp rv scale).toRat * pw (-(scale : Int)) ∧
      (unscale r scale).mant % 2 = 1 - (unscale rv scale).mant % 2) := by
  have hu := unscale_spec hv
  have hsulp := sulp_toRat_of_scaled hv
  have hsd := sd2b_scaled_spec hv
  dsimp only at hsd
  rcases hv with ⟨hf, hs, ⟨rfl, hb⟩ | ⟨rfl, rfl | ⟨hblo, hbhi, hdvd⟩⟩⟩
  · have hsu : sulp rv 0 = ulpD rv := (ulpSpec_proven rv hs (by omega) hf).2
    have hsu_r : (sulp rv 0).toRat = pw rv.lsbExp := by
      have := hsulp.2.2; simpa using this
    have hrv_val : rv.toRat = (rv.mant : Rat) * pw rv.lsbExp := by
      rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
    have hsum_val : rv.toRat + (sulp rv 0).toRat = ((rv.mant + 1 : Nat) : Rat) * pw rv.lsbExp := by
      rw [hrv_val, hsu_r, Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul]
    have hsum_pos : 0 < rv.toRat + (sulp rv 0).toRat := by
      rw [hsum_val]; exact Rat.mul_pos (natCast_pos' (by omega)) (pw_pos _)
    have hadd_eq : F64.add rv (sulp rv 0) = ofRat (rv.toRat + (sulp rv 0).toRat) := by
      rw [add_of_finite hf hsulp.1, ite_eq_right (Rat.ne_of_gt hsum_pos)]
    have hm52 : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
    have hmlt : rv.mant < 2 ^ 53 := mant_lt rv
    have hbe_lt : rv.bexp < 2047 := by have := (isFinite_eq rv).1 hf; have := bexp_lt rv; omega
    have hlsb : rv.lsbExp = (rv.bexp : Int) - 1075 := by unfold F64.lsbExp; omega
    by_cases htop : rv.bexp = 2046 ∧ rv.mant = 2 ^ 53 - 1
    · left
      have hrv_max : rv = mkWords Big0 Big1 := by
        have hfr : rv.frac = 2 ^ 52 - 1 := by unfold F64.mant at htop; rw [ite_eq_right (by omega)] at htop; omega
        apply F64.ext
        have hbits : rv.bits = (if rv.sign then 2 ^ 63 else 0) + rv.bexp * 2 ^ 52 + rv.frac := by
          have := rv.isLt; simp only [F64.sign, F64.bexp, F64.frac, decide_eq_true_eq]; split <;> omega
        rw [hbits, hs, htop.1, hfr]; decide +kernel
      refine ⟨rfl, hrv_max, ?_⟩
      rw [hadd_eq]; apply ofRat_inf_of_ge
      rw [hsum_val, htop.2, show (2 ^ 53 - 1 + 1 : Nat) = 2 ^ 53 by decide, hlsb, htop.1]
      unfold overflowLimit
      rw [show ((2046 : Nat) : Int) - 1075 = 1 + 970 by decide, pw_add, pw_one, ← Rat.mul_assoc,
        show ((2 ^ 53 : Nat) : Rat) * 2 = ((2 ^ 54 : Nat) : Rat) by decide +kernel]
      exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by decide)) (Rat.le_of_lt (pw_pos 970))
    · right
      by_cases hcarry : rv.mant + 1 < 2 ^ 53
      · have hof := ofRat_eq_of_rep_pos (m := rv.mant + 1) (e := rv.lsbExp) (by omega) hcarry
          (by omega) (by omega) (Or.inr (by omega)) hsum_val
        rw [hadd_eq]
        have hbe_new : (ofRat (rv.toRat + (sulp rv 0).toRat)).bexp = rv.bexp := by
          have h1 := hof.2.2.2.2.2; unfold F64.lsbExp at h1; omega
        have hne : ofRat (rv.toRat + (sulp rv 0).toRat) ≠ d0 := by
          intro hc; have hz := hof.2.2.1; rw [hc, d0_facts.2.2.2.2.2.2.1] at hz; cases hz
        refine ⟨⟨hof.1, hof.2.1, Or.inl ⟨rfl, by omega⟩⟩, hne, hof.2.2.2.1, ?_, ?_⟩
        · change (ofRat _).toRat = rv.toRat + (sulp rv 0).toRat * pw 0
          rw [pw_zero, Rat.mul_one, hof.2.2.2.1]
        · change (ofRat _).mant % 2 = 1 - rv.mant % 2; rw [hof.2.2.2.2.1]; omega
      · have hm_eq : rv.mant = 2 ^ 53 - 1 := by omega
        have hb_lt2046 : rv.bexp < 2046 := by omega
        have hsum_val2 : rv.toRat + (sulp rv 0).toRat = ((2 ^ 52 : Nat) : Rat) * pw (rv.lsbExp + 1) := by
          rw [hsum_val, hm_eq, show (2 ^ 53 - 1 + 1 : Nat) = 2 ^ 52 * 2 by decide,
            Rat.natCast_mul, Rat.mul_assoc, show ((2 : Nat) : Rat) * pw rv.lsbExp = pw (rv.lsbExp + 1) by
              rw [show rv.lsbExp + 1 = 1 + rv.lsbExp by omega, pw_add, pw_one]; rfl]
        have hof := ofRat_eq_of_rep_pos (m := 2 ^ 52) (e := rv.lsbExp + 1) (by decide) (by decide)
          (by omega) (by omega) (Or.inr (by decide)) hsum_val2
        rw [hadd_eq]
        have hbe_new : (ofRat (rv.toRat + (sulp rv 0).toRat)).bexp = rv.bexp + 1 := by
          have h1 := hof.2.2.2.2.2; unfold F64.lsbExp at h1; omega
        have hne : ofRat (rv.toRat + (sulp rv 0).toRat) ≠ d0 := by
          intro hc; have hz := hof.2.2.1; rw [hc, d0_facts.2.2.2.2.2.2.1] at hz; cases hz
        refine ⟨⟨hof.1, hof.2.1, Or.inl ⟨rfl, by omega⟩⟩, hne, hof.2.2.2.1, ?_, ?_⟩
        · change (ofRat _).toRat = rv.toRat + (sulp rv 0).toRat * pw 0
          rw [pw_zero, Rat.mul_one, hof.2.2.2.1]
        · change (ofRat _).mant % 2 = 1 - rv.mant % 2; rw [hof.2.2.2.2.1, hm_eq]
  · right
    have hadd_eq : F64.add d0 (sulp d0 106) = mkWords (55 * Exp_msk1) 0 := by decide +kernel
    rw [hadd_eq]
    have h55 := mkWords_55_facts
    have hval : ScaledValid (mkWords (55 * Exp_msk1) 0) 106 :=
      ⟨h55.1, h55.2.1, Or.inr ⟨rfl, Or.inr ⟨by rw [h55.2.2.1]; decide, by rw [h55.2.2.1]; decide,
        fun _ => by rw [h55.2.2.1, h55.2.2.2.2.1]; exact Nat.dvd_refl _⟩⟩⟩
    have hu55 := unscale_spec hval
    have hsd55 := sd2b_scaled_spec hval
    dsimp only at hsd55
    have hsd55_c : (sd2b (mkWords (55 * Exp_msk1) 0) 106).1.val = 1 := by decide +kernel
    refine ⟨hval, h55.2.2.2.2.2.1, ?_, ?_, ?_⟩
    · rw [d0_facts.2.2.2.2.2.2.2, Rat.zero_add, sulp_zero_106]; rfl
    · rw [hu55.2.2.1, hu.2.2.2.2.2 rfl, d0_facts.2.2.2.2.2.2.2, Rat.zero_add, sulp_zero_106]; rfl
    · rw [← hsd55.2.1, hsd55_c, hu.2.2.2.2.2 rfl, d0_facts.2.2.2.2.1]
  · right
    have hne : rv ≠ d0 := by intro hc; rw [hc, d0_facts.2.2.1] at hblo; omega
    have hm52 : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
    have hmlt : rv.mant < 2 ^ 53 := mant_lt rv
    have hlsb : rv.lsbExp = (rv.bexp : Int) - 1075 := by unfold F64.lsbExp; omega
    have hrv_val : rv.toRat = (rv.mant : Rat) * pw rv.lsbExp := by
      rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
    have hsum_pos : 0 < rv.toRat + (sulp rv 106).toRat := by
      have h1 : 0 < rv.toRat := by rw [hrv_val]; exact Rat.mul_pos (natCast_pos' (by omega)) (pw_pos _)
      have h2 : 0 < (sulp rv 106).toRat := by
        have h3 := hsulp.2.2
        have h4 : 0 < (sulp rv 106).toRat * pw (-((106 : Nat) : Int)) := by
          rw [h3]; simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne]; split <;> exact pw_pos _
        have h5 := Rat.mul_pos h4 (pw_pos 106)
        rwa [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide, pw_zero, Rat.mul_one] at h5
      exact rat_lt_of_lt_of_le h1 (by have := rat_add_le_add (Rat.le_refl (a := rv.toRat)) (Rat.le_of_lt h2); rwa [Rat.add_zero] at this)
    have hadd_eq : F64.add rv (sulp rv 106) = ofRat (rv.toRat + (sulp rv 106).toRat) := by
      rw [add_of_finite hf hsulp.1, ite_eq_right (Rat.ne_of_gt hsum_pos)]
    by_cases h107 : rv.bexp < 107
    · have hsu_r : (sulp rv 106).toRat = pw (-968) := sulp_toRat_of_scale106_sub hs h107
      let k := 107 - rv.bexp
      obtain ⟨q, hq⟩ := hdvd h107
      have hsum_val : rv.toRat + (sulp rv 106).toRat = ((2 ^ k * (q + 1) : Nat) : Rat) * pw rv.lsbExp := by
        have heq : pw (-968) = ((2 ^ k : Nat) : Rat) * pw rv.lsbExp := by
          rw [← pw_natCast k, ← pw_add]; congr 1; omega
        rw [hrv_val, hsu_r, heq, hq, ← Rat.add_mul, ← Rat.natCast_add, Nat.mul_add, Nat.mul_one]
      have hprod_pos : 1 ≤ 2 ^ k * (q + 1) := Nat.mul_pos (Nat.two_pow_pos k) (by omega)
      have hprod_52 : 2 ^ 52 ≤ 2 ^ k * (q + 1) := by
        rw [Nat.mul_add, Nat.mul_one]; dsimp only [k]; rw [hq] at hm52; omega
      by_cases hcarry : 2 ^ k * (q + 1) < 2 ^ 53
      · have hof := ofRat_eq_of_rep_pos (m := 2 ^ k * (q + 1)) (e := rv.lsbExp)
          hprod_pos hcarry (by omega) (by omega) (Or.inr hprod_52) hsum_val
        have hbe_eq : (ofRat (rv.toRat + (sulp rv 106).toRat)).bexp = rv.bexp := by
          have h1 := hof.2.2.2.2.2; unfold F64.lsbExp at h1; omega
        have hval_r : ScaledValid (F64.add rv (sulp rv 106)) 106 := by
          rw [hadd_eq]
          refine ⟨hof.1, hof.2.1, Or.inr ⟨rfl, Or.inr ⟨by omega, by omega, fun _ => ?_⟩⟩⟩
          rw [hbe_eq, hof.2.2.2.2.1]; exact ⟨q + 1, rfl⟩
        have hur := unscale_spec hval_r
        have hsdr := sd2b_scaled_spec hval_r
        dsimp only at hsdr
        have hne_r : F64.add rv (sulp rv 106) ≠ d0 := by
          rw [hadd_eq]; intro hc; have hz := hof.2.2.1; rw [hc, d0_facts.2.2.2.2.2.2.1] at hz; cases hz
        have hu_m_new : (unscale (F64.add rv (sulp rv 106)) 106).mant = q + 1 := by
          have hlsb_new : (unscale (F64.add rv (sulp rv 106)) 106).lsbExp = -1074 := by
            have h2 := hsdr.2.2.2.2.2
            rw [hsdr.2.2.1, (sulp_toRat_of_scaled hval_r).2.2] at h2
            simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne_r, show (F64.add rv (sulp rv 106)).bexp < 107 by rw [hadd_eq, hbe_eq]; exact h107] at h2
            apply Classical.byContradiction; intro hne_e
            rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
            · exact Rat.ne_of_lt (pw_lt hlt) h2
            · exact Rat.ne_of_gt (pw_lt hgt) h2
          have h1 : ((unscale (F64.add rv (sulp rv 106)) 106).mant : Rat) * pw (-1074) = ((q + 1 : Nat) : Rat) * pw (-1074) := by
            have hp : ((2 ^ k : Nat) : Rat) * (pw rv.lsbExp * pw (-((106 : Nat) : Int))) = pw (-1074) := by
              rw [← pw_natCast k, ← pw_add, ← pw_add]; congr 1; omega
            calc ((unscale (F64.add rv (sulp rv 106)) 106).mant : Rat) * pw (-1074)
                = (F64.add rv (sulp rv 106)).toRat * pw (-((106 : Nat) : Int)) := by
                    rw [← hlsb_new, ← hsdr.2.1, ← hsdr.2.2.1]; exact hsdr.2.2.2.2.1
              _ = ((2 ^ k : Nat) : Rat) * ((q + 1 : Nat) : Rat) * pw rv.lsbExp * pw (-((106 : Nat) : Int)) := by
                    rw [hadd_eq, hof.2.2.2.1, hsum_val, Rat.natCast_mul]
              _ = ((q + 1 : Nat) : Rat) * (((2 ^ k : Nat) : Rat) * (pw rv.lsbExp * pw (-((106 : Nat) : Int)))) := by grind
              _ = ((q + 1 : Nat) : Rat) * pw (-1074) := by rw [hp]
          have h3 := congrArg (· * pw 1074) h1
          simp only [Rat.mul_assoc, ← pw_add, show (-1074 : Int) + 1074 = 0 by decide, pw_zero, Rat.mul_one] at h3
          exact Rat.natCast_inj.1 h3
        have hu_m_old : (unscale rv 106).mant = q := by
          have hlsb_old : (unscale rv 106).lsbExp = -1074 := by
            have h2 := hsd.2.2.2.2.2
            rw [hsd.2.2.1, hsulp.2.2] at h2; simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, h107] at h2
            apply Classical.byContradiction; intro hne_e
            rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
            · exact Rat.ne_of_lt (pw_lt hlt) h2
            · exact Rat.ne_of_gt (pw_lt hgt) h2
          have h1 : ((unscale rv 106).mant : Rat) * pw (-1074) = (q : Rat) * pw (-1074) := by
            have hp : ((2 ^ k : Nat) : Rat) * (pw rv.lsbExp * pw (-((106 : Nat) : Int))) = pw (-1074) := by
              rw [← pw_natCast k, ← pw_add, ← pw_add]; congr 1; omega
            calc ((unscale rv 106).mant : Rat) * pw (-1074)
                = rv.toRat * pw (-((106 : Nat) : Int)) := by
                    rw [← hlsb_old, ← hsd.2.1, ← hsd.2.2.1]; exact hsd.2.2.2.2.1
              _ = ((2 ^ k : Nat) : Rat) * (q : Rat) * pw rv.lsbExp * pw (-((106 : Nat) : Int)) := by
                    rw [hrv_val, hq, Rat.natCast_mul]
              _ = (q : Rat) * (((2 ^ k : Nat) : Rat) * (pw rv.lsbExp * pw (-((106 : Nat) : Int)))) := by grind
              _ = (q : Rat) * pw (-1074) := by rw [hp]
          have h3 := congrArg (· * pw 1074) h1
          simp only [Rat.mul_assoc, ← pw_add, show (-1074 : Int) + 1074 = 0 by decide, pw_zero, Rat.mul_one] at h3
          exact Rat.natCast_inj.1 h3
        refine ⟨hval_r, hne_r, by rw [hadd_eq]; exact hof.2.2.2.1, ?_, ?_⟩
        · rw [hur.2.2.1, hu.2.2.1, hadd_eq, hof.2.2.2.1, Rat.add_mul]
        · rw [hu_m_new, hu_m_old]; omega
      · have hq_eq : 2 ^ k * (q + 1) = 2 ^ 53 := by
          have h1 : 2 ^ k * q < 2 ^ 53 := hq ▸ hmlt
          have h2 : 2 ^ k ∣ 2 ^ 53 := Nat.pow_dvd_pow 2 (by omega)
          obtain ⟨t, ht⟩ := h2
          have : q < t := by rw [ht] at h1; exact Nat.lt_of_mul_lt_mul_left h1
          have : t ≤ q + 1 := by rw [ht] at hcarry; exact Nat.le_of_mul_le_mul_left (Nat.not_lt.1 hcarry) (Nat.two_pow_pos k)
          rw [ht]; congr 1; omega
        have hsum_val2 : rv.toRat + (sulp rv 106).toRat = ((2 ^ 52 : Nat) : Rat) * pw (rv.lsbExp + 1) := by
          rw [hsum_val, hq_eq, show (2 ^ 53 : Nat) = 2 ^ 52 * 2 by decide, Rat.natCast_mul, Rat.mul_assoc,
            show ((2 : Nat) : Rat) * pw rv.lsbExp = pw (rv.lsbExp + 1) by
              rw [show rv.lsbExp + 1 = 1 + rv.lsbExp by omega, pw_add, pw_one]; rfl]
        have hof := ofRat_eq_of_rep_pos (m := 2 ^ 52) (e := rv.lsbExp + 1) (by decide) (by decide)
          (by omega) (by omega) (Or.inr (by decide)) hsum_val2
        have hbe_eq : (ofRat (rv.toRat + (sulp rv 106).toRat)).bexp = rv.bexp + 1 := by
          have h1 := hof.2.2.2.2.2; unfold F64.lsbExp at h1; omega
        have hval_r : ScaledValid (F64.add rv (sulp rv 106)) 106 := by
          rw [hadd_eq]
          refine ⟨hof.1, hof.2.1, Or.inr ⟨rfl, Or.inr ⟨by omega, by omega, fun hlt => ?_⟩⟩⟩
          rw [hbe_eq, hof.2.2.2.2.1]; exact Nat.pow_dvd_pow 2 (by omega)
        have hur := unscale_spec hval_r
        have hsdr := sd2b_scaled_spec hval_r
        dsimp only at hsdr
        have hne_r : F64.add rv (sulp rv 106) ≠ d0 := by
          rw [hadd_eq]; intro hc; have hz := hof.2.2.1; rw [hc, d0_facts.2.2.2.2.2.2.1] at hz; cases hz
        have hq_odd : q % 2 = 1 := by
          have : 2 ^ (53 - k) = q + 1 := by
            have h1 : 2 ^ k * 2 ^ (53 - k) = 2 ^ k * (q + 1) := by
              rw [← Nat.pow_add, show k + (53 - k) = 53 by omega, hq_eq]
            exact Nat.eq_of_mul_eq_mul_left (Nat.two_pow_pos k) h1
          have h53k : 1 ≤ 53 - k := by omega
          have hev : 2 ∣ 2 ^ (53 - k) := by
            rw [show 53 - k = 1 + (53 - k - 1) by omega, Nat.pow_add]; exact ⟨2 ^ (53 - k - 1), by omega⟩
          omega
        have hu_m_old : (unscale rv 106).mant = q := by
          have hlsb_old : (unscale rv 106).lsbExp = -1074 := by
            have h2 := hsd.2.2.2.2.2
            rw [hsd.2.2.1, hsulp.2.2] at h2; simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, h107] at h2
            apply Classical.byContradiction; intro hne_e
            rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
            · exact Rat.ne_of_lt (pw_lt hlt) h2
            · exact Rat.ne_of_gt (pw_lt hgt) h2
          have h1 : ((unscale rv 106).mant : Rat) * pw (-1074) = (q : Rat) * pw (-1074) := by
            have hp : ((2 ^ k : Nat) : Rat) * (pw rv.lsbExp * pw (-((106 : Nat) : Int))) = pw (-1074) := by
              rw [← pw_natCast k, ← pw_add, ← pw_add]; congr 1; omega
            calc ((unscale rv 106).mant : Rat) * pw (-1074)
                = rv.toRat * pw (-((106 : Nat) : Int)) := by
                    rw [← hlsb_old, ← hsd.2.1, ← hsd.2.2.1]; exact hsd.2.2.2.2.1
              _ = ((2 ^ k : Nat) : Rat) * (q : Rat) * pw rv.lsbExp * pw (-((106 : Nat) : Int)) := by
                    rw [hrv_val, hq, Rat.natCast_mul]
              _ = (q : Rat) * (((2 ^ k : Nat) : Rat) * (pw rv.lsbExp * pw (-((106 : Nat) : Int)))) := by grind
              _ = (q : Rat) * pw (-1074) := by rw [hp]
          have h3 := congrArg (· * pw 1074) h1
          simp only [Rat.mul_assoc, ← pw_add, show (-1074 : Int) + 1074 = 0 by decide, pw_zero, Rat.mul_one] at h3
          exact Rat.natCast_inj.1 h3
        have hu_m_new_even : (unscale (F64.add rv (sulp rv 106)) 106).mant % 2 = 0 := by
          have h1 := hsdr.2.2.2.2.1
          rw [hsdr.2.1, hsdr.2.2.1] at h1
          by_cases h106 : rv.bexp = 106
          · have hlsb_n : (unscale (F64.add rv (sulp rv 106)) 106).lsbExp = -1074 := by
              have h2 := hsdr.2.2.2.2.2
              rw [hsdr.2.2.1, (sulp_toRat_of_scaled hval_r).2.2] at h2
              have hbe_107 : (F64.add rv (sulp rv 106)).bexp = 107 := by rw [hadd_eq, hbe_eq, h106]
              have hl_107 : (F64.add rv (sulp rv 106)).lsbExp = -968 := by unfold F64.lsbExp; rw [hbe_107]; decide
              simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne_r, show ¬ (F64.add rv (sulp rv 106)).bexp < 107 by omega, hl_107] at h2
              apply Classical.byContradiction; intro hne_e
              rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
              · exact Rat.ne_of_lt (pw_lt hlt) h2
              · exact Rat.ne_of_gt (pw_lt hgt) h2
            rw [hlsb_n, hadd_eq, hof.2.2.2.1, hsum_val2, Rat.mul_assoc, ← pw_add,
              show rv.lsbExp + 1 + -((106 : Nat) : Int) = -1074 by omega] at h1
            have h3 := congrArg (· * pw 1074) h1
            simp only [Rat.mul_assoc, ← pw_add, show (-1074 : Int) + 1074 = 0 by decide, pw_zero, Rat.mul_one] at h3
            have hm_n : (unscale (F64.add rv (sulp rv 106)) 106).mant = 2 ^ 52 := by
              rw [hadd_eq, hsum_val2]; exact Rat.natCast_inj.1 h3
            rw [hm_n]
          · have hlsb_n : (unscale (F64.add rv (sulp rv 106)) 106).lsbExp = -1074 := by
              have h2 := hsdr.2.2.2.2.2
              rw [hsdr.2.2.1, (sulp_toRat_of_scaled hval_r).2.2] at h2
              simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne_r, show (F64.add rv (sulp rv 106)).bexp < 107 by rw [hadd_eq, hbe_eq]; omega] at h2
              apply Classical.byContradiction; intro hne_e
              rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
              · exact Rat.ne_of_lt (pw_lt hlt) h2
              · exact Rat.ne_of_gt (pw_lt hgt) h2
            rw [hlsb_n, hadd_eq, hof.2.2.2.1, hsum_val2, Rat.mul_assoc, ← pw_add] at h1
            have h53_eq : ((2 ^ 52 : Nat) : Rat) * pw (rv.lsbExp + 1 + -((106 : Nat) : Int)) = ((2 ^ (53 - k) : Nat) : Rat) * pw (-1074) := by
              rw [← pw_natCast 52, ← pw_add, ← pw_natCast (53 - k), ← pw_add]; congr 1; omega
            rw [h53_eq] at h1
            have h3 := congrArg (· * pw 1074) h1
            simp only [Rat.mul_assoc, ← pw_add, show (-1074 : Int) + 1074 = 0 by decide, pw_zero, Rat.mul_one] at h3
            have hm_n : (unscale (F64.add rv (sulp rv 106)) 106).mant = 2 ^ (53 - k) := by
              rw [hadd_eq, hsum_val2]; exact Rat.natCast_inj.1 h3
            rw [hm_n, show 53 - k = 1 + (53 - k - 1) by omega, Nat.pow_add]; omega
        refine ⟨hval_r, hne_r, by rw [hadd_eq]; exact hof.2.2.2.1, ?_, ?_⟩
        · rw [hur.2.2.1, hu.2.2.1, hadd_eq, hof.2.2.2.1, Rat.add_mul]
        · rw [hu_m_new_even, hu_m_old, hq_odd]
    · have hsu_r : (sulp rv 106).toRat = pw rv.lsbExp := sulp_toRat_of_normal hf hs (by omega) (Or.inr ⟨rfl, by omega⟩)
      have hsum_val : rv.toRat + (sulp rv 106).toRat = ((rv.mant + 1 : Nat) : Rat) * pw rv.lsbExp := by
        rw [hrv_val, hsu_r, Rat.natCast_add, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul]
      have hu_m_old : (unscale rv 106).mant = rv.mant := by
        have h1 := hsd.2.2.2.2.1
        have hlsb_old : (unscale rv 106).lsbExp = rv.lsbExp - 106 := by
          have h2 := hsd.2.2.2.2.2
          rw [hsd.2.2.1, hsulp.2.2] at h2; simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne, h107] at h2
          apply Classical.byContradiction; intro hne_e
          rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
          · exact Rat.ne_of_lt (pw_lt hlt) h2
          · exact Rat.ne_of_gt (pw_lt hgt) h2
        rw [hsd.2.1, hsd.2.2.1, hlsb_old, hrv_val, Rat.mul_assoc, ← pw_add,
          show rv.lsbExp + -((106 : Nat) : Int) = rv.lsbExp - 106 by omega] at h1
        have h3 := congrArg (· * pw (-(rv.lsbExp - 106))) h1
        simp only [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h3
        exact Rat.natCast_inj.1 h3
      by_cases hcarry : rv.mant + 1 < 2 ^ 53
      · have hof := ofRat_eq_of_rep_pos (m := rv.mant + 1) (e := rv.lsbExp) (by omega) hcarry
          (by omega) (by omega) (Or.inr (by omega)) hsum_val
        have hbe_eq : (ofRat (rv.toRat + (sulp rv 106).toRat)).bexp = rv.bexp := by
          have h1 := hof.2.2.2.2.2; unfold F64.lsbExp at h1; omega
        have hval_r : ScaledValid (F64.add rv (sulp rv 106)) 106 := by
          rw [hadd_eq]
          exact ⟨hof.1, hof.2.1, Or.inr ⟨rfl, Or.inr ⟨by omega, by omega, fun hlt => by omega⟩⟩⟩
        have hur := unscale_spec hval_r
        have hsdr := sd2b_scaled_spec hval_r
        dsimp only at hsdr
        have hne_r : F64.add rv (sulp rv 106) ≠ d0 := by
          rw [hadd_eq]; intro hc; have hz := hof.2.2.1; rw [hc, d0_facts.2.2.2.2.2.2.1] at hz; cases hz
        have hu_m_new : (unscale (F64.add rv (sulp rv 106)) 106).mant = rv.mant + 1 := by
          have h1 := hsdr.2.2.2.2.1
          have hlsb_new : (unscale (F64.add rv (sulp rv 106)) 106).lsbExp = rv.lsbExp - 106 := by
            have h2 := hsdr.2.2.2.2.2
            rw [hsdr.2.2.1, (sulp_toRat_of_scaled hval_r).2.2] at h2
            simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne_r,
              show ¬ (F64.add rv (sulp rv 106)).bexp < 107 by rw [hadd_eq, hbe_eq]; omega,
              show (F64.add rv (sulp rv 106)).lsbExp = rv.lsbExp by rw [hadd_eq]; exact hof.2.2.2.2.2] at h2
            apply Classical.byContradiction; intro hne_e
            rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
            · exact Rat.ne_of_lt (pw_lt hlt) h2
            · exact Rat.ne_of_gt (pw_lt hgt) h2
          rw [hsdr.2.1, hsdr.2.2.1, hlsb_new, hadd_eq, hof.2.2.2.1, hsum_val, Rat.mul_assoc, ← pw_add,
            show rv.lsbExp + -((106 : Nat) : Int) = rv.lsbExp - 106 by omega] at h1
          have h3 := congrArg (· * pw (-(rv.lsbExp - 106))) h1
          simp only [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h3
          rw [hadd_eq, hsum_val]; exact Rat.natCast_inj.1 h3
        refine ⟨hval_r, hne_r, by rw [hadd_eq]; exact hof.2.2.2.1, ?_, ?_⟩
        · rw [hur.2.2.1, hu.2.2.1, hadd_eq, hof.2.2.2.1, Rat.add_mul]
        · rw [hu_m_new, hu_m_old]; omega
      · have hm_eq : rv.mant = 2 ^ 53 - 1 := by omega
        have hsum_val2 : rv.toRat + (sulp rv 106).toRat = ((2 ^ 52 : Nat) : Rat) * pw (rv.lsbExp + 1) := by
          rw [hsum_val, hm_eq, show (2 ^ 53 - 1 + 1 : Nat) = 2 ^ 52 * 2 by decide, Rat.natCast_mul, Rat.mul_assoc,
            show ((2 : Nat) : Rat) * pw rv.lsbExp = pw (rv.lsbExp + 1) by
              rw [show rv.lsbExp + 1 = 1 + rv.lsbExp by omega, pw_add, pw_one]; rfl]
        have hof := ofRat_eq_of_rep_pos (m := 2 ^ 52) (e := rv.lsbExp + 1) (by decide) (by decide)
          (by omega) (by omega) (Or.inr (by decide)) hsum_val2
        have hbe_eq : (ofRat (rv.toRat + (sulp rv 106).toRat)).bexp = rv.bexp + 1 := by
          have h1 := hof.2.2.2.2.2; unfold F64.lsbExp at h1; omega
        have hval_r : ScaledValid (F64.add rv (sulp rv 106)) 106 := by
          have hb_lt1000 := h106_hi rfl
          rw [hadd_eq]
          exact ⟨hof.1, hof.2.1, Or.inr ⟨rfl, Or.inr ⟨by omega, by omega, fun hlt => by omega⟩⟩⟩
        have hur := unscale_spec hval_r
        have hsdr := sd2b_scaled_spec hval_r
        dsimp only at hsdr
        have hne_r : F64.add rv (sulp rv 106) ≠ d0 := by
          rw [hadd_eq]; intro hc; have hz := hof.2.2.1; rw [hc, d0_facts.2.2.2.2.2.2.1] at hz; cases hz
        have hu_m_new : (unscale (F64.add rv (sulp rv 106)) 106).mant = 2 ^ 52 := by
          have h1 := hsdr.2.2.2.2.1
          have hlsb_new : (unscale (F64.add rv (sulp rv 106)) 106).lsbExp = rv.lsbExp + 1 - 106 := by
            have h2 := hsdr.2.2.2.2.2
            rw [hsdr.2.2.1, (sulp_toRat_of_scaled hval_r).2.2] at h2
            simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne_r,
              show ¬ (F64.add rv (sulp rv 106)).bexp < 107 by rw [hadd_eq, hbe_eq]; omega,
              show (F64.add rv (sulp rv 106)).lsbExp = rv.lsbExp + 1 by rw [hadd_eq]; exact hof.2.2.2.2.2] at h2
            apply Classical.byContradiction; intro hne_e
            rcases Int.lt_or_gt_of_ne hne_e with hlt | hgt
            · exact Rat.ne_of_lt (pw_lt hlt) h2
            · exact Rat.ne_of_gt (pw_lt hgt) h2
          rw [hsdr.2.1, hsdr.2.2.1, hlsb_new, hadd_eq, hof.2.2.2.1, hsum_val2, Rat.mul_assoc, ← pw_add,
            show rv.lsbExp + 1 + -((106 : Nat) : Int) = rv.lsbExp + 1 - 106 by omega] at h1
          have h3 := congrArg (· * pw (-(rv.lsbExp + 1 - 106))) h1
          simp only [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h3
          rw [hadd_eq, hsum_val2]; exact Rat.natCast_inj.1 h3
        refine ⟨hval_r, hne_r, by rw [hadd_eq]; exact hof.2.2.2.1, ?_, ?_⟩
        · rw [hur.2.2.1, hu.2.2.1, hadd_eq, hof.2.2.2.1, Rat.add_mul]
        · rw [hu_m_new, hu_m_old, hm_eq]

/-! ## `bigcompLoop_spec` and `bigcomp_spec` -/

theorem bigcompLoop_spec (dig : Nat → Nat) (nd : Nat) (d : Bigint)
    (hd : Normal d) (hdlo : 2 ^ 27 ≤ d.top) (hdhi : d.top < 2 ^ 28)
    (hdig : ∀ k < nd, dig k ≤ 9) (hlast : 0 < nd → 1 ≤ dig (nd - 1)) :
    ∀ (fuel i : Nat) (b : Bigint),
      i < nd → nd - i < fuel → Normal b → b.val < d.val →
      let dd := bigcompLoop dig nd d fuel i b
      let D := decFold (fun k => dig (i + k)) (nd - i)
      (0 < dd ↔ b.val * 10 ^ (nd - i) < D * d.val) ∧
      (dd = 0 ↔ b.val * 10 ^ (nd - i) = D * d.val) ∧
      (dd < 0 ↔ D * d.val < b.val * 10 ^ (nd - i)) := by
  have hd_pos : 0 < d.val := by
    have hge := (limbsVal_lt_top_succ d.x hd.limbs hd.ne).2
    have hm : 0 < d.top * 2 ^ (32 * (d.x.length - 1)) := Nat.mul_pos (by omega) (Nat.two_pow_pos _)
    change d.top * 2 ^ (32 * (d.x.length - 1)) ≤ d.val at hge; omega
  intro fuel
  induction fuel with
  | zero => intro i _ _ hlt; omega
  | succ f ih =>
    intro i b hi hfuel hb hblt
    unfold bigcompLoop
    dsimp only
    have hm_val : (multadd b 10 0).val = b.val * 10 := by rw [multadd_val]; omega
    have hm_n : Normal (multadd b 10 0) := multadd_normal hb (by decide) (by decide) (by decide)
    have hqr := quorem_normal hm_n hd (by rw [hm_val]; omega) hdlo hdhi
    generalize hq : quorem (multadd b 10 0) d = qr at hqr ⊢
    obtain ⟨q, b1⟩ := qr
    dsimp only at hqr ⊢
    obtain ⟨hq_eq, hb1_lt, hq_lt10, hb1_n⟩ := hqr
    rw [hm_val] at hq_eq
    have hD_split : decFold (fun k => dig (i + k)) (nd - i) =
        dig i * 10 ^ (nd - (i + 1)) + decFold (fun k => dig (i + 1 + k)) (nd - (i + 1)) := by
      have hsplit := decFold_split (fun k => dig (i + k)) 1 (nd - (i + 1))
      rw [show 1 + (nd - (i + 1)) = nd - i by omega] at hsplit
      rw [hsplit]
      have h1 : decFold (fun k => dig (i + k)) 1 = dig i := by
        rw [decFold_succ, decFold_zero]; simp
      have h2 : decFold (fun k => dig (i + (1 + k))) (nd - (i + 1)) =
          decFold (fun k => dig (i + 1 + k)) (nd - (i + 1)) :=
        decFold_congr fun k _ => by congr 1; omega
      rw [h1, h2]
    have hD_rem_lt : decFold (fun k => dig (i + 1 + k)) (nd - (i + 1)) < 10 ^ (nd - (i + 1)) :=
      decFold_lt fun k hk => hdig (i + 1 + k) (by omega)
    have h10_split : 10 ^ (nd - i) = 10 * 10 ^ (nd - (i + 1)) := by
      rw [show nd - i = 1 + (nd - (i + 1)) by omega, Nat.pow_add, Nat.pow_one]
    have hscale_b : b.val * 10 ^ (nd - i) =
        q * 10 ^ (nd - (i + 1)) * d.val + b1.val * 10 ^ (nd - (i + 1)) := by
      rw [h10_split, ← Nat.mul_assoc, hq_eq, Nat.add_mul]
      congr 1; rw [Nat.mul_assoc, Nat.mul_comm d.val, ← Nat.mul_assoc]
    have hscale_D : decFold (fun k => dig (i + k)) (nd - i) * d.val =
        dig i * 10 ^ (nd - (i + 1)) * d.val + decFold (fun k => dig (i + 1 + k)) (nd - (i + 1)) * d.val := by
      rw [hD_split, Nat.add_mul]
    have hrem_bound : b1.val * 10 ^ (nd - (i + 1)) < 10 ^ (nd - (i + 1)) * d.val := by
      rw [Nat.mul_comm (10 ^ _)]; exact Nat.mul_lt_mul_of_pos_right hb1_lt (Nat.pow_pos (by decide))
    have hDrem_bound : decFold (fun k => dig (i + 1 + k)) (nd - (i + 1)) * d.val < 10 ^ (nd - (i + 1)) * d.val :=
      Nat.mul_lt_mul_of_pos_right hD_rem_lt hd_pos
    by_cases hdd : ((dig i : Int) - (q : Int) != 0) = true
    · rw [ite_eq_left hdd]
      have hne : dig i ≠ q := by simp at hdd; omega
      rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
      · have h1 : decFold (fun k => dig (i + k)) (nd - i) * d.val < b.val * 10 ^ (nd - i) := by
          rw [hscale_b, hscale_D]
          have hstep : (dig i + 1) * (10 ^ (nd - (i + 1)) * d.val) ≤ q * (10 ^ (nd - (i + 1)) * d.val) :=
            Nat.mul_le_mul_right _ (by omega)
          rw [Nat.add_mul, Nat.one_mul, ← Nat.mul_assoc, ← Nat.mul_assoc] at hstep
          omega
        exact ⟨by omega, by omega, by omega⟩
      · have h1 : b.val * 10 ^ (nd - i) < decFold (fun k => dig (i + k)) (nd - i) * d.val := by
          rw [hscale_b, hscale_D]
          have hstep : (q + 1) * (10 ^ (nd - (i + 1)) * d.val) ≤ dig i * (10 ^ (nd - (i + 1)) * d.val) :=
            Nat.mul_le_mul_right _ (by omega)
          rw [Nat.add_mul, Nat.one_mul, ← Nat.mul_assoc, ← Nat.mul_assoc] at hstep
          omega
        exact ⟨by omega, by omega, by omega⟩
    · have hdd_f : ((dig i : Int) - (q : Int) != 0) = false := Bool.eq_false_iff.2 hdd
      have hdeq : dig i = q := by simp at hdd_f; omega
      rw [ite_eq_right hdd]
      by_cases hbz : b1.isZero = true
      · simp only [hbz, ↓reduceIte]
        have hb1_0 : b1.val = 0 := (bigint_isZero_iff_val_zero hb1_n).1 hbz
        by_cases hi' : i + 1 < nd
        · simp only [hi', ↓reduceIte]
          have hDrem_pos : 0 < decFold (fun k => dig (i + 1 + k)) (nd - (i + 1)) := by
            have hlast1 : 1 ≤ dig (nd - 1) := hlast (by omega)
            have hlast_eq : dig (i + 1 + (nd - (i + 1) - 1)) = dig (nd - 1) := by congr 1; omega
            have hstep : decFold (fun k => dig (i + 1 + k)) (nd - (i + 1)) =
                10 * decFold (fun k => dig (i + 1 + k)) (nd - (i + 1) - 1) + dig (nd - 1) := by
              have := decFold_succ (fun k => dig (i + 1 + k)) (nd - (i + 1) - 1)
              rw [show nd - (i + 1) - 1 + 1 = nd - (i + 1) by omega] at this
              rw [this, hlast_eq]
            omega
          have h1 : b.val * 10 ^ (nd - i) < decFold (fun k => dig (i + k)) (nd - i) * d.val := by
            rw [hscale_b, hscale_D, hdeq, hb1_0, Nat.zero_mul, Nat.add_zero]
            have : 0 < decFold (fun k => dig (i + 1 + k)) (nd - (i + 1)) * d.val := Nat.mul_pos hDrem_pos hd_pos
            omega
          exact ⟨by omega, by omega, by omega⟩
        · simp only [hi', ↓reduceIte]
          have hrem0 : nd - (i + 1) = 0 := by omega
          have h1 : b.val * 10 ^ (nd - i) = decFold (fun k => dig (i + k)) (nd - i) * d.val := by
            rw [hscale_b, hscale_D, hdeq, hb1_0, hrem0, decFold_zero]; simp
          exact ⟨by simp [h1], by simp [h1], by simp [h1]⟩
      · have hbz_f : b1.isZero = false := Bool.eq_false_iff.2 hbz
        have hb1_pos : 0 < b1.val := by
          have : b1.val ≠ 0 := fun h0 => hbz ((bigint_isZero_iff_val_zero hb1_n).2 h0); omega
        simp only [hbz_f, Bool.false_eq_true, ↓reduceIte]
        by_cases hi' : i + 1 < nd
        · simp only [hi', decide_true, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
          have hrec := ih (i + 1) b1 hi' (by omega) hb1_n hb1_lt
          rw [hscale_b, hscale_D, hdeq]
          exact ⟨⟨fun h => Nat.add_lt_add_left (hrec.1.1 h) _, fun h => hrec.1.2 (Nat.lt_of_add_lt_add_left h)⟩,
            ⟨fun h => by rw [hrec.2.1.1 h], fun h => hrec.2.1.2 (Nat.add_left_cancel h)⟩,
            ⟨fun h => Nat.add_lt_add_left (hrec.2.2.1 h) _, fun h => hrec.2.2.2 (Nat.lt_of_add_lt_add_left h)⟩⟩
        · simp only [hi', decide_false, Bool.not_false, ↓reduceIte]
          have hrem0 : nd - (i + 1) = 0 := by omega
          have h1 : decFold (fun k => dig (i + k)) (nd - i) * d.val < b.val * 10 ^ (nd - i) := by
            rw [hscale_b, hscale_D, hdeq, hrem0, decFold_zero]; simp; omega
          exact ⟨by omega, by omega, by omega⟩

private theorem or_one_of_lshift1 {b0 : Bigint} (hb0 : Normal b0) :
    let b1 := lshift b0 1
    let b2 : Bigint := { b1 with x := match b1.x with | [] => [1] | d :: ds => (d ||| 1) :: ds }
    Normal b2 ∧ b2.val = 2 * b0.val + 1 := by
  by_cases hz : b0.val = 0
  · have hbz : b0.isZero = true := (bigint_isZero_iff_val_zero hb0).2 hz
    have hb1 : lshift b0 1 = b0 := by unfold lshift; simp [hbz]
    have hx : b0.x = [0] := by
      cases h : b0.x with
      | nil => exact absurd h hb0.ne
      | cons d ds =>
        have hd0 : d = 0 := by unfold Bigint.val at hz; rw [h] at hz; simp [Bigint.limbsVal] at hz; omega
        have hds : ds = [] := by
          rcases hb0.top with h1 | htop
          · cases ds with | nil => rfl | cons _ _ => simp [Bigint.wds, h] at h1
          · exfalso
            have hge := (limbsVal_lt_top_succ b0.x hb0.limbs hb0.ne).2
            have hm : 0 < b0.top * 2 ^ (32 * (b0.x.length - 1)) := Nat.mul_pos (by omega) (Nat.two_pow_pos _)
            change b0.top * 2 ^ (32 * (b0.x.length - 1)) ≤ b0.val at hge; omega
        rw [hd0, hds]
    dsimp only
    rw [hb1, hx]
    refine ⟨⟨fun d hd => by simp at hd; rw [hd]; decide, by simp, Or.inl rfl⟩, ?_⟩
    simp [Bigint.val, Bigint.limbsVal, hx]
  · have hb1n : Normal (lshift b0 1) := lshift_normal hb0 hz
    have hb1v : (lshift b0 1).val = b0.val * 2 := by simpa using lshiftValue_proven b0 1 hb0.limbs
    dsimp only
    cases hx : (lshift b0 1).x with
    | nil => exact absurd hx hb1n.ne
    | cons d ds =>
      have hd_ev : d % 2 = 0 := by
        have hv : (lshift b0 1).val = d + 2 ^ 32 * Bigint.limbsVal ds := by unfold Bigint.val; rw [hx]; rfl
        omega
      have hd_lt : d < 2 ^ 32 := hb1n.limbs d (by simp [hx])
      have hor1 : d ||| 1 = d + 1 := by
        have := Nat.two_pow_add_eq_or_of_lt (i := 1) (show 1 < 2 ^ 1 by decide) (d / 2)
        rw [show d = 2 ^ 1 * (d / 2) by omega, ← this]
      have hnorm : Normal { (lshift b0 1) with x := (d ||| 1) :: ds } := by
        refine ⟨fun a ha => ?_, by simp, ?_⟩
        · simp only [List.mem_cons] at ha
          rcases ha with rfl | ha'
          · rw [hor1]; omega
          · exact hb1n.limbs a (by simp [hx, ha'])
        · cases ds with
          | nil => left; rfl
          | cons d' ds' =>
            right; have htop := hb1n.top
            rcases htop with h1 | hne
            · simp [Bigint.wds, hx] at h1
            · unfold Bigint.top at hne ⊢; simp [hx] at hne ⊢; exact hne
      have hval : ({ (lshift b0 1) with x := (d ||| 1) :: ds } : Bigint).val = 2 * b0.val + 1 := by
        unfold Bigint.val at hb1v ⊢; rw [hx] at hb1v; simp only [limbsVal_cons] at hb1v ⊢
        rw [hor1]; omega
      exact ⟨hnorm, hval⟩

private theorem rat_lt_add_of_pos {a b : Rat} (hb : 0 < b) : a < a + b := by grind
private theorem rat_sub_lt_of_pos {a b c : Rat} (h : a ≤ c) (hb : 0 < b) : a - b < c := by grind
private theorem rat_sub_half_le {a p h d : Rat} (h2 : 2 * h = p) (hd : h ≤ d) : a + p - d ≤ a + h := by grind
private theorem rat_eq_sub_of_add {a b c p : Rat} (h1 : a + p = c * p) (h2 : b + 1 = c) : a = b * p := by grind

private theorem bigcomp_round_finish {rv : F64} {scale : Nat} {V : Rat} {p20 dd : Int} {odd : Bool}
    (hv : ScaledValid rv scale) (h106_hi : scale = 106 → rv.bexp < 1000)
    (hV_nn : 0 ≤ V)
    (hV_lo : rv.toRat * pw (-(scale : Int)) ≤ V)
    (hV_hi : V < (rv.toRat + (sulp rv scale).toRat) * pw (-(scale : Int)) + pw (p20 - 1))
    (hp20_e : p20 = (unscale rv scale).lsbExp)
    (hodd_iff : odd = true ↔ (unscale rv scale).mant % 2 = 1)
    (hp20_eq : pw p20 = (sulp rv scale).toRat * pw (-(scale : Int)))
    (hdd_spec : (0 < dd ↔ rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) < V) ∧
      (dd = 0 ↔ rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) = V) ∧
      (dd < 0 ↔ V < rv.toRat * pw (-(scale : Int)) + pw (p20 - 1))) :
    unscale (bigcompRound rv scale dd odd) scale = ofRat V := by
  have hu := unscale_spec hv
  have hsulp := sulp_toRat_of_scaled hv
  have hadd := add_sulp_spec hv h106_hi
  unfold bigcompRound
  have hhi_eq : (rv.toRat + (sulp rv scale).toRat) * pw (-(scale : Int)) = (unscale rv scale).toRat + pw p20 := by
    rw [Rat.add_mul, hu.2.2.1, hp20_eq]
  have h2half : 2 * pw (p20 - 1) = pw p20 := by
    conv => rhs; rw [show p20 = 1 + (p20 - 1) by omega]
    rw [pw_add, pw_one]
  have hmid_val : rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) = (unscale rv scale).toRat + pw (p20 - 1) := by
    rw [hu.2.2.1]
  by_cases hup : (decide (0 < dd) || (dd == 0 && odd)) = true
  · rw [ite_eq_left hup]
    have hV_ge_mid : (unscale rv scale).toRat + pw (p20 - 1) < V ∨
        ((unscale rv scale).toRat + pw (p20 - 1) = V ∧ (unscale rv scale).mant % 2 = 1) := by
      simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hup
      rcases hup with hpos | ⟨h0, hodd⟩
      · left; rw [← hmid_val]; exact hdd_spec.1.1 hpos
      · right; exact ⟨by rw [← hmid_val]; exact hdd_spec.2.1.1 h0, hodd_iff.1 hodd⟩
    rcases hadd with ⟨hsc0, hrv_max, hinf⟩ | ⟨hv', hne', hr_val, hu'_val, hu'_par⟩
    · subst hsc0; subst hrv_max
      rw [hinf]
      have hu_inf : unscale (F64.inf false) 0 = F64.inf false := rfl
      rw [hu_inf]; symm; apply ofRat_inf_of_ge
      have hmax_mid : (unscale (mkWords Big0 Big1) 0).toRat + pw (p20 - 1) = overflowLimit := by
        have hbm := bigMax_facts
        have hu_r : (unscale (mkWords Big0 Big1) 0).toRat = ((2 ^ 53 - 1 : Nat) : Rat) * pw 971 := by
          change (mkWords Big0 Big1).toRat = _
          rw [toRat_of_finite hbm.1, hbm.2.1, ite_eq_right (by decide), hbm.2.2.2.2.1, hbm.2.2.2.2.2.1]
        have hp970 : p20 - 1 = 970 := by
          have : p20 = 971 := by rw [hp20_e]; exact hbm.2.2.2.2.2.1
          omega
        rw [hu_r, hp970]; unfold overflowLimit
        rw [show (971 : Int) = 1 + 970 by decide, pw_add, pw_one, ← Rat.mul_assoc]
        have hc : ((2 ^ 53 - 1 : Nat) : Rat) * 2 + 1 = ((2 ^ 54 - 1 : Nat) : Rat) := by decide +kernel
        conv => lhs; rhs; rw [← Rat.one_mul (pw 970)]
        rw [← Rat.add_mul, hc]
      rw [hmax_mid] at hV_ge_mid
      rcases hV_ge_mid with hlt | ⟨heq, _⟩
      · exact Rat.le_of_lt hlt
      · exact heq ▸ Rat.le_refl
    · have hu' := unscale_spec hv'
      have hu'_nz : (unscale (F64.add rv (sulp rv scale)) scale).isZero = false := by
        cases hc : (unscale (F64.add rv (sulp rv scale)) scale).isZero
        · rfl
        · exact absurd (hu'.2.2.2.1.2 hc) hne'
      have hu'_eq : (unscale (F64.add rv (sulp rv scale)) scale).toRat = (unscale rv scale).toRat + pw p20 := by
        rw [hu'_val, hp20_eq]
      have hp_le : p20 ≤ (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by
        have h1 := hu'.2.2.2.2.1 hne'
        have h2 : pw p20 ≤ pw (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by
          rw [h1, (sulp_toRat_of_scaled hv').2.2, hp20_eq, hsulp.2.2]
          rcases hv with ⟨hv1, hv2, ⟨rfl, hbe0⟩ | ⟨rfl, rfl | ⟨hblo, hbhi, _⟩⟩⟩
          · simp only [↓reduceIte]
            have hle_e : rv.lsbExp ≤ (F64.add rv (sulp rv 0)).lsbExp := by
              have hgt : rv.toRat < (F64.add rv (sulp rv 0)).toRat := by
                rw [hr_val]; have hsp : (sulp rv 0).toRat = pw rv.lsbExp := by simpa using hsulp.2.2
                rw [hsp]; exact rat_lt_add_of_pos (pw_pos rv.lsbExp)
              apply Classical.byContradiction; intro hgt_e
              have hlt_e : (F64.add rv (sulp rv 0)).lsbExp < rv.lsbExp := Int.not_le.1 hgt_e
              have h1' : (F64.add rv (sulp rv 0)).toRat < pw ((F64.add rv (sulp rv 0)).lsbExp + 53) := by
                rw [toRat_of_finite hv'.1, hv'.2.1, ite_eq_right (by decide), pw_add,
                  show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
                exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt _)) (pw_pos _)
              have h2' : pw (rv.lsbExp + 52) ≤ rv.toRat := by
                rw [toRat_of_finite hv1, hv2, ite_eq_right (by decide), pw_add,
                  show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
                have hm : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
                exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _))
              exact Rat.not_le.2 (rat_lt_of_lt_of_le h1' (pw_le (by omega))) (Rat.le_trans h2' (Rat.le_of_lt hgt))
            exact pw_le hle_e
          · simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne']
            split
            · exact Rat.le_refl
            · have : -1074 ≤ (F64.add d0 (sulp d0 106)).lsbExp - 106 := by
                rcases hv' with ⟨_, _, ⟨h0, _⟩ | ⟨_, h0 | ⟨hlo', _, _⟩⟩⟩
                · omega
                · exact absurd h0 hne'
                · unfold F64.lsbExp; omega
              exact pw_le this
          · simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne']
            have hne_old : rv ≠ d0 := by
              intro hc; have hbe_eq := congrArg F64.bexp hc; rw [d0_facts.2.2.1] at hbe_eq; omega
            simp only [hne_old, ↓reduceIte]
            split
            · split
              · exact Rat.le_refl
              · have : -1074 ≤ (F64.add rv (sulp rv 106)).lsbExp - 106 := by
                  rcases hv' with ⟨_, _, ⟨h0, _⟩ | ⟨_, h0 | ⟨hlo', _, _⟩⟩⟩
                  · omega
                  · exact absurd h0 hne'
                  · unfold F64.lsbExp; omega
                exact pw_le this
            · split
              · exfalso
                have hge_old : pw (-916) ≤ rv.toRat := by
                  rw [toRat_of_finite hv1, hv2, ite_eq_right (by decide)]
                  have hm : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
                  calc pw (-916) = pw 52 * pw (-968) := by rw [← pw_add, show (52 : Int) + -968 = -916 by decide]
                    _ ≤ (rv.mant : Rat) * pw rv.lsbExp := Rat.le_trans
                        (Rat.mul_le_mul_of_nonneg_right (by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _)))
                        (Rat.mul_le_mul_of_nonneg_left (pw_le (by unfold F64.lsbExp; omega)) Rat.natCast_nonneg)
                have hgt : rv.toRat < (F64.add rv (sulp rv 106)).toRat := by
                  rw [hr_val]; have hsu_p : 0 < (sulp rv 106).toRat := by
                    have h := hsulp.2.2; simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne_old] at h
                    have hp' : 0 < (sulp rv 106).toRat * pw (-((106 : Nat) : Int)) := by rw [h]; split <;> exact pw_pos _
                    have hm := Rat.mul_pos hp' (pw_pos 106)
                    rwa [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide, pw_zero, Rat.mul_one] at hm
                  exact rat_lt_add_of_pos hsu_p
                have hlt2 : (F64.add rv (sulp rv 106)).toRat < pw (-916) := by
                  rw [toRat_of_finite hv'.1, hv'.2.1, ite_eq_right (by decide)]
                  have hm : ((F64.add rv (sulp rv 106)).mant : Rat) < pw 53 := by
                    rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
                    exact Rat.natCast_lt_natCast.2 (mant_lt _)
                  have hl : (F64.add rv (sulp rv 106)).lsbExp ≤ -969 := by
                    unfold F64.lsbExp; omega
                  exact rat_lt_of_lt_of_le (Rat.mul_lt_mul_of_pos_right hm (pw_pos _)) (by rw [← pw_add]; exact pw_le (by omega))
                exact Rat.not_le.2 (rat_lt_trans hgt hlt2) hge_old
              · have hle_e : rv.lsbExp ≤ (F64.add rv (sulp rv 106)).lsbExp := by
                  have hgt : rv.toRat < (F64.add rv (sulp rv 106)).toRat := by
                    rw [hr_val]; have hsu_p : 0 < (sulp rv 106).toRat := by
                      have h := hsulp.2.2; simp only [show (106 : Nat) ≠ 0 by decide, ↓reduceIte, hne_old] at h
                      have hp' : 0 < (sulp rv 106).toRat * pw (-((106 : Nat) : Int)) := by rw [h]; split <;> exact pw_pos _
                      have hm := Rat.mul_pos hp' (pw_pos 106)
                      rwa [Rat.mul_assoc, ← pw_add, show -((106 : Nat) : Int) + 106 = 0 by decide, pw_zero, Rat.mul_one] at hm
                    exact rat_lt_add_of_pos hsu_p
                  apply Classical.byContradiction; intro hgt_e
                  have hlt_e : (F64.add rv (sulp rv 106)).lsbExp < rv.lsbExp := Int.not_le.1 hgt_e
                  have h1' : (F64.add rv (sulp rv 106)).toRat < pw ((F64.add rv (sulp rv 106)).lsbExp + 53) := by
                    rw [toRat_of_finite hv'.1, hv'.2.1, ite_eq_right (by decide), pw_add,
                      show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
                    exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt _)) (pw_pos _)
                  have h2' : pw (rv.lsbExp + 52) ≤ rv.toRat := by
                    rw [toRat_of_finite hv1, hv2, ite_eq_right (by decide), pw_add,
                      show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
                    have hm : 2 ^ 52 ≤ rv.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
                    exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _))
                  exact Rat.not_le.2 (rat_lt_of_lt_of_le h1' (pw_le (by omega))) (Rat.le_trans h2' (Rat.le_of_lt hgt))
                exact pw_le (by omega)
        apply Classical.byContradiction; intro hgt
        exact Rat.not_lt.2 h2 (pw_lt (Int.not_le.1 hgt))
      have hdlo_le : pw (p20 - 1) ≤ dtoaHalfLo (unscale (F64.add rv (sulp rv scale)) scale) := by
        unfold dtoaHalfLo; split
        · rename_i hpow2
          have hgt_e : p20 < (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by
            have hmant_u' : (unscale (F64.add rv (sulp rv scale)) scale).mant = 2 ^ 52 := by
              unfold F64.mant; rw [ite_eq_right (by have := hpow2.1; omega), hpow2.2, Nat.add_zero]
            have h1 : (unscale rv scale).toRat + pw p20 = pw ((unscale (F64.add rv (sulp rv scale)) scale).lsbExp + 52) := by
              rw [← hu'_eq, toRat_of_finite hu'.1, hu'.2.1, ite_eq_right (by decide), hmant_u',
                pw_add, show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw _)]
            have hlt_u : (unscale rv scale).toRat < pw ((unscale (F64.add rv (sulp rv scale)) scale).lsbExp + 52) := by
              rw [← h1]; exact rat_lt_add_of_pos (pw_pos p20)
            apply Classical.byContradiction; intro hle
            have heq_e : p20 = (unscale (F64.add rv (sulp rv scale)) scale).lsbExp := by omega
            have h2 : (unscale rv scale).mant = 2 ^ 52 - 1 := by
              have hval_u : ((unscale rv scale).mant : Rat) * pw p20 = ((2 ^ 52 - 1 : Nat) : Rat) * pw p20 := by
                have h3 : (unscale rv scale).toRat = ((unscale rv scale).mant : Rat) * pw p20 := by
                  rw [toRat_of_finite hu.1, hu.2.1, ite_eq_right (by decide), ← hp20_e]
                rw [h3] at h1
                rw [← heq_e, pw_add, show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw p20)] at h1
                have h4 : ((2 ^ 52 - 1 : Nat) : Rat) + 1 = ((2 ^ 52 : Nat) : Rat) := by decide +kernel
                exact rat_eq_sub_of_add h1 h4
              have h3 := congrArg (· * pw (-p20)) hval_u
              simp only [Rat.mul_assoc, ← pw_add, Int.add_right_neg, pw_zero, Rat.mul_one] at h3
              exact Rat.natCast_inj.1 h3
            have h3 : (unscale rv scale).bexp = 0 := by
              have h4 : (unscale rv scale).mant < 2 ^ 52 := by omega
              unfold F64.mant at h4; split at h4 <;> omega
            have h4 : p20 = -1074 := by rw [hp20_e]; unfold F64.lsbExp; rw [h3]; rfl
            have h5 : (unscale (F64.add rv (sulp rv scale)) scale).lsbExp = -1074 := by omega
            have h6 := hpow2.1; unfold F64.lsbExp at h5; omega
          exact pw_le (by omega)
        · exact pw_le (by omega)
      symm; apply ofRat_eq_of_in_interval hu'.1 hu'.2.1 hu'_nz
      have hV_lt_hi : V < (unscale (F64.add rv (sulp rv scale)) scale).toRat +
          dtoaHalfHi (unscale (F64.add rv (sulp rv scale)) scale) := by
        have h1 : V < (unscale (F64.add rv (sulp rv scale)) scale).toRat + pw (p20 - 1) := by
          rw [hu'_eq, ← hhi_eq]; exact hV_hi
        have h2 : pw (p20 - 1) ≤ dtoaHalfHi (unscale (F64.add rv (sulp rv scale)) scale) := by
          unfold dtoaHalfHi; exact pw_le (by omega)
        exact rat_lt_of_lt_of_le h1 (rat_add_le_add Rat.le_refl h2)
      have hlo_bound : (unscale (F64.add rv (sulp rv scale)) scale).toRat -
          dtoaHalfLo (unscale (F64.add rv (sulp rv scale)) scale) ≤
          (unscale rv scale).toRat + pw (p20 - 1) := by
        rw [hu'_eq]; exact rat_sub_half_le h2half hdlo_le
      rcases hV_ge_mid with hlt | ⟨heq, hodd⟩
      · left; exact ⟨rat_lt_of_le_of_lt hlo_bound hlt, hV_lt_hi⟩
      · by_cases hlt_s : (unscale (F64.add rv (sulp rv scale)) scale).toRat -
            dtoaHalfLo (unscale (F64.add rv (sulp rv scale)) scale) < V
        · left; exact ⟨hlt_s, hV_lt_hi⟩
        · right
          have heq_lo : V = (unscale (F64.add rv (sulp rv scale)) scale).toRat -
              dtoaHalfLo (unscale (F64.add rv (sulp rv scale)) scale) := by
            rw [heq] at hlo_bound; exact Rat.le_antisymm (Rat.not_lt.1 hlt_s) hlo_bound
          exact ⟨by rw [hu'_par, hodd], Or.inl heq_lo⟩
  · rw [ite_eq_right hup]
    have hV_le_mid : V < (unscale rv scale).toRat + pw (p20 - 1) ∨
        (V = (unscale rv scale).toRat + pw (p20 - 1) ∧ (unscale rv scale).mant % 2 = 0) := by
      have hup_f : (decide (0 < dd) || (dd == 0 && odd)) = false := Bool.eq_false_iff.2 hup
      simp only [Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at hup_f
      rcases Int.lt_or_eq_of_le (Int.not_lt.1 hup_f.1) with hneg | h0
      · left; rw [← hmid_val]; exact hdd_spec.2.2.1 hneg
      · right
        have hpar : (unscale rv scale).mant % 2 ≠ 1 := by
          rcases hup_f.2 with hne | hne
          · exact absurd h0 hne
          · intro h1; exact Bool.noConfusion (hne.symm.trans (hodd_iff.2 h1))
        exact ⟨by rw [← hmid_val]; exact (hdd_spec.2.1.1 h0).symm, by omega⟩
    by_cases hrv0 : rv = d0
    · rw [hu.2.2.2.2.2 hrv0]; symm
      have hp_eq : p20 = -1074 := by rw [hp20_e, hu.2.2.2.2.2 hrv0]; exact d0_facts.2.2.2.2.2.1
      have hV_le : V ≤ pw (-1075) := by
        rw [hu.2.2.2.2.2 hrv0, d0_facts.2.2.2.2.2.2.2, Rat.zero_add, hp_eq,
          show (-1074 - 1 : Int) = -1075 by decide] at hV_le_mid
        rcases hV_le_mid with hlt | ⟨heq, _⟩
        · exact Rat.le_of_lt hlt
        · exact heq ▸ Rat.le_refl
      exact ofRat_zero_of_le hV_nn hV_le
    · have hu_nz : (unscale rv scale).isZero = false := by
        cases hc : (unscale rv scale).isZero
        · rfl
        · exact absurd (hu.2.2.2.1.2 hc) hrv0
      symm; apply ofRat_eq_of_in_interval hu.1 hu.2.1 hu_nz
      have hdlo_pos : 0 < dtoaHalfLo (unscale rv scale) := by unfold dtoaHalfLo; split <;> exact pw_pos _
      have hdhi_eq : dtoaHalfHi (unscale rv scale) = pw (p20 - 1) := by unfold dtoaHalfHi; rw [hp20_e]
      have hV_ge_u : (unscale rv scale).toRat ≤ V := by rw [hu.2.2.1]; exact hV_lo
      rw [hdhi_eq]
      rcases hV_le_mid with hlt | ⟨heq, hev⟩
      · left; exact ⟨rat_sub_lt_of_pos hV_ge_u hdlo_pos, hlt⟩
      · right; exact ⟨hev, Or.inr heq⟩

theorem bigcomp_spec {rv : F64} {dig : Nat → Nat} {bc : BCinfo} {scale : Nat}
    (hv : ScaledValid rv scale) (h106_hi : scale = 106 → rv.bexp < 1000) (hbc_sc : bc.scale = scale)
    (hnd_pos : 1 ≤ bc.nd) (hdig : ∀ k < bc.nd, dig k ≤ 9) (hlast : 1 ≤ dig (bc.nd - 1))
    (hp5_lo : -1023 ≤ (bc.nd : Int) + bc.e0) (hp5_hi : (bc.nd : Int) + bc.e0 ≤ 1023)
    (hV_lo : rv.toRat * pw (-(scale : Int)) ≤ (decFold dig bc.nd : Rat) * pow10Q bc.e0)
    (hV_hi : (decFold dig bc.nd : Rat) * pow10Q bc.e0 <
      (rv.toRat + (sulp rv scale).toRat) * pw (-(scale : Int)) +
        (sulp rv scale).toRat * pw (-(scale : Int)) * pw (-1)) :
    unscale (bigcomp rv dig bc) scale = ofRat ((decFold dig bc.nd : Rat) * pow10Q bc.e0) := by
  let V := (decFold dig bc.nd : Rat) * pow10Q bc.e0
  have hu := unscale_spec hv
  have hsulp := sulp_toRat_of_scaled hv
  have hsd := sd2b_scaled_spec hv
  have hadd := add_sulp_spec hv h106_hi
  generalize hsd_eq : sd2b rv scale = sd_res at hsd
  obtain ⟨b0, p20⟩ := sd_res
  dsimp only at hsd
  obtain ⟨hb0_n, hb0_m, hb0_e, hb0_odd, hb0_val, hp20_eq⟩ := hsd
  have hor := or_one_of_lshift1 hb0_n
  let b1 := lshift b0 1
  let b2 : Bigint := { b1 with x := match b1.x with | [] => [1] | d :: ds => (d ||| 1) :: ds }
  dsimp only at hor
  obtain ⟨hb2_n, hb2_val⟩ := hor
  have hb2_nz : b2.val ≠ 0 := by rw [hb2_val]; omega
  let p5 : Int := (bc.nd : Int) + bc.e0
  let p2 : Int := p20 - 1 - p5
  have hd0_n : Normal (i2b 1) := normal_i2b (by decide)
  have hd0_v : (i2b 1).val = 1 := by decide +kernel
  let d1 : Bigint := if 0 < p5 then pow5mult (i2b 1) p5.toNat else i2b 1
  let b3 : Bigint := if 0 < p5 then b2 else if p5 < 0 then pow5mult b2 (-p5).toNat else b2
  have hd1_n : Normal d1 := by
    dsimp only [d1]; split
    · exact pow5mult_normal hd0_n (by rw [hd0_v]; decide)
    · exact hd0_n
  have hb3_n : Normal b3 := by
    dsimp only [b3]; split
    · exact hb2_n
    · split
      · exact pow5mult_normal hb2_n hb2_nz
      · exact hb2_n
  have hd1_val : (d1.val : Rat) = if 0 < p5 then ((5 ^ p5.toNat : Nat) : Rat) else 1 := by
    dsimp only [d1]; split
    · rw [pow5multValue_proven _ _ (by omega), hd0_v, Nat.one_mul]
    · rw [hd0_v]; rfl
  have hb3_val : (b3.val : Rat) = if p5 < 0 then (b2.val : Rat) * ((5 ^ (-p5).toNat : Nat) : Rat) else (b2.val : Rat) := by
    dsimp only [b3]; split
    · rw [ite_eq_right (by omega)]
    · split
      · rw [pow5multValue_proven _ _ (by omega), Rat.natCast_mul]
      · rfl
  have hd1_nz : d1.val ≠ 0 := by
    dsimp only [d1]; split
    · rw [pow5multValue_proven _ _ (by omega), hd0_v, Nat.one_mul]; exact Nat.ne_of_gt (Nat.pow_pos (by decide))
    · rw [hd0_v]; decide
  have hb3_nz : b3.val ≠ 0 := by
    dsimp only [b3]; split
    · exact hb2_nz
    · split
      · rw [pow5multValue_proven _ _ (by omega)]; exact Nat.ne_of_gt (Nat.mul_pos (Nat.pos_of_ne_zero hb2_nz) (Nat.pow_pos (by decide)))
      · exact hb2_nz
  let bb2 : Int := if 0 < p2 then p2 else 0
  let dd2 : Int := if 0 < p2 then 0 else -p2
  let sh := dshift d1 dd2
  let bb2' := bb2 + sh
  let dd2' := dd2 + sh
  let b4 := if 0 < bb2' then lshift b3 bb2'.toNat else b3
  let d2' := if 0 < dd2' then lshift d1 dd2'.toNat else d1
  have hb4_n : Normal b4 := by
    dsimp only [b4]; split
    · exact lshift_normal hb3_n hb3_nz
    · exact hb3_n
  have hd2_n : Normal d2' := by
    dsimp only [d2']; split
    · exact lshift_normal hd1_n hd1_nz
    · exact hd1_n
  have hd2_eq_ls : d2' = lshift d1 (dd2 + dshift d1 dd2).toNat := by
    dsimp only [d2', dd2', sh]
    by_cases hpos : 0 < dd2 + (dshift d1 dd2 : Int)
    · simp only [hpos, ↓reduceIte]
    · simp only [hpos, ↓reduceIte]
      have h0 : (dd2 + (dshift d1 dd2 : Int)).toNat = 0 := by omega
      rw [h0]; unfold lshift; simp
  have hd2_top : 2 ^ 27 ≤ d2'.top ∧ d2'.top < 2 ^ 28 := by
    rw [hd2_eq_ls]; exact dshift_top_bounds hd1_n hd1_nz (by dsimp only [dd2]; split <;> omega)
  have hmid_ratio : (b4.val : Rat) / (d2'.val : Rat) =
      (rv.toRat * pw (-(scale : Int)) + pw (p20 - 1)) / pow10Q p5 := by
    have hpow10 : pow10Q p5 = pw p5 * (if 0 < p5 then ((5 ^ p5.toNat : Nat) : Rat) else ((5 ^ (-p5).toNat : Nat) : Rat)⁻¹) := by
      by_cases hp : 0 < p5
      · rw [ite_eq_left hp]
        have hp_eq : p5 = (p5.toNat : Int) := by omega
        have hpw : pw p5 = ((2 ^ p5.toNat : Nat) : Rat) := by
          conv => lhs; rw [hp_eq]
          exact pw_natCast _
        have h10 : pow10Q p5 = ((10 ^ p5.toNat : Nat) : Rat) := by
          conv => lhs; rw [hp_eq]
          exact pow10Q_natCast _
        rw [h10, hpw, ← Rat.natCast_mul, ← Nat.mul_pow]
      · rw [ite_eq_right hp]
        have hp_eq : p5 = -((-p5).toNat : Int) := by omega
        have hpw : pw p5 = ((2 ^ (-p5).toNat : Nat) : Rat)⁻¹ := by
          conv => lhs; rw [hp_eq]
          rw [pw_neg, pw_natCast]
        have h10 : pow10Q p5 = ((10 ^ (-p5).toNat : Nat) : Rat)⁻¹ := by
          conv => lhs; rw [hp_eq]
          exact pow10Q_neg_natCast _
        rw [h10, hpw, ← rat_mul_inv, ← Rat.natCast_mul, ← Nat.mul_pow]
    have hbb2_nn : 0 ≤ bb2' := by
      have : 0 ≤ bb2 := by dsimp only [bb2]; split <;> omega
      dsimp only [bb2']; omega
    have hdd2_nn : 0 ≤ dd2' := by
      have : 0 ≤ dd2 := by dsimp only [dd2]; split <;> omega
      dsimp only [dd2']; omega
    have hb4_v : (b4.val : Rat) = (b3.val : Rat) * pw bb2' := by
      dsimp only [b4]; split
      · rw [lshiftValue_proven _ _ hb3_n.limbs, Rat.natCast_mul, ← pw_natCast, show (bb2'.toNat : Int) = bb2' by omega]
      · have h0 : bb2' = 0 := by omega
        rw [h0, pw_zero, Rat.mul_one]
    have hd2_v : (d2'.val : Rat) = (d1.val : Rat) * pw dd2' := by
      dsimp only [d2']; split
      · rw [lshiftValue_proven _ _ hd1_n.limbs, Rat.natCast_mul, ← pw_natCast, show (dd2'.toNat : Int) = dd2' by omega]
      · have h0 : dd2' = 0 := by omega
        rw [h0, pw_zero, Rat.mul_one]
    have hbb_dd : bb2' - dd2' = p2 := by dsimp only [bb2', dd2', bb2, dd2]; split <;> omega
    have hmid_num : (b2.val : Rat) * pw (p20 - 1) = rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) := by
      have h2p : (2 : Rat) * pw (p20 - 1) = pw p20 := by
        conv => rhs; rw [show p20 = 1 + (p20 - 1) by omega]
        rw [pw_add, pw_one]
      calc (b2.val : Rat) * pw (p20 - 1)
          = (2 * (b0.val : Rat) + 1) * pw (p20 - 1) := by
              rw [hb2_val, Rat.natCast_add, Rat.natCast_mul]; rfl
        _ = (b0.val : Rat) * (2 * pw (p20 - 1)) + pw (p20 - 1) := by grind
        _ = (b0.val : Rat) * pw p20 + pw (p20 - 1) := by rw [h2p]
        _ = rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) := by rw [hb0_val]
    have hd1_pos : (0 : Rat) < (d1.val : Rat) := natCast_pos' (Nat.pos_of_ne_zero hd1_nz)
    have hd2_pos : (0 : Rat) < (d2'.val : Rat) := by rw [hd2_v]; exact Rat.mul_pos hd1_pos (pw_pos _)
    have hinv1 : (1 : Rat)⁻¹ = 1 := by
      have h := Rat.mul_inv_cancel (1 : Rat) (by decide); rwa [Rat.one_mul] at h
    rw [hb4_v, hd2_v, hpow10, ← hmid_num, Rat.div_def, Rat.div_def, rat_mul_inv, rat_mul_inv]
    by_cases hp : 0 < p5
    · rw [ite_eq_left hp] at hd1_val ⊢
      rw [ite_eq_right (by omega : ¬ p5 < 0)] at hb3_val
      rw [hb3_val, hd1_val]
      have hp_eq : pw bb2' * (pw dd2')⁻¹ = pw (p20 - 1) * (pw p5)⁻¹ := by
        rw [← pw_neg, ← pw_neg, ← pw_add, ← pw_add]; exact congrArg pw (by omega)
      calc (b2.val : Rat) * pw bb2' * (((5 ^ p5.toNat : Nat) : Rat)⁻¹ * (pw dd2')⁻¹)
          = (b2.val : Rat) * (pw bb2' * (pw dd2')⁻¹) * ((5 ^ p5.toNat : Nat) : Rat)⁻¹ := by grind
        _ = (b2.val : Rat) * (pw (p20 - 1) * (pw p5)⁻¹) * ((5 ^ p5.toNat : Nat) : Rat)⁻¹ := by rw [hp_eq]
        _ = (b2.val : Rat) * pw (p20 - 1) * ((pw p5)⁻¹ * ((5 ^ p5.toNat : Nat) : Rat)⁻¹) := by grind
    · rw [ite_eq_right hp] at hd1_val ⊢
      have h5inv : (((5 ^ (-p5).toNat : Nat) : Rat)⁻¹)⁻¹ = ((5 ^ (-p5).toNat : Nat) : Rat) := Rat.inv_inv _
      rw [h5inv, hd1_val, hinv1, Rat.one_mul]
      have hp_eq : pw bb2' * (pw dd2')⁻¹ = pw (p20 - 1) * (pw p5)⁻¹ := by
        rw [← pw_neg, ← pw_neg, ← pw_add, ← pw_add]; exact congrArg pw (by omega)
      by_cases hn : p5 < 0
      · rw [ite_eq_left hn] at hb3_val; rw [hb3_val]
        calc (b2.val : Rat) * ((5 ^ (-p5).toNat : Nat) : Rat) * pw bb2' * (pw dd2')⁻¹
            = (b2.val : Rat) * (pw bb2' * (pw dd2')⁻¹) * ((5 ^ (-p5).toNat : Nat) : Rat) := by grind
          _ = (b2.val : Rat) * (pw (p20 - 1) * (pw p5)⁻¹) * ((5 ^ (-p5).toNat : Nat) : Rat) := by rw [hp_eq]
          _ = (b2.val : Rat) * pw (p20 - 1) * ((pw p5)⁻¹ * ((5 ^ (-p5).toNat : Nat) : Rat)) := by grind
      · have hp0 : p5 = 0 := by omega
        rw [ite_eq_right hn] at hb3_val; rw [hb3_val, hp0]
        simp only [show (-0 : Int).toNat = 0 by decide, Nat.pow_zero, show ((1 : Nat) : Rat) = 1 from rfl,
          Rat.mul_one, pw_zero, hinv1]
        rw [hp0, pw_zero, hinv1, Rat.mul_one] at hp_eq
        rw [Rat.mul_assoc, hp_eq]
  have hmid_def : rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) =
      (unscale rv scale).toRat + (sulp rv scale).toRat * pw (-(scale : Int)) * pw (-1) := by
    rw [hu.2.2.1, ← hp20_eq, ← pw_add, Int.sub_eq_add_neg]
  have hV_div : V / pow10Q p5 = (decFold dig bc.nd : Rat) / ((10 ^ bc.nd : Nat) : Rat) := by
    dsimp only [V, p5]
    rw [pow10Q_add, pow10Q_natCast, Rat.div_def, rat_mul_inv, Rat.mul_assoc,
      Rat.mul_comm (pow10Q bc.e0), Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one, ← Rat.div_def]
  have hdd_spec :
      let dd : Int := if 0 ≤ cmp b4 d2' then -1 else bigcompLoop dig bc.nd d2' (bc.nd + 2) 0 b4
      (0 < dd ↔ rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) < V) ∧
      (dd = 0 ↔ rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) = V) ∧
      (dd < 0 ↔ V < rv.toRat * pw (-(scale : Int)) + pw (p20 - 1)) := by
    have hd2_pos : (0 : Rat) < (d2'.val : Rat) := by
      have hge := (limbsVal_lt_top_succ d2'.x hd2_n.limbs hd2_n.ne).2
      have hm : 0 < d2'.top * 2 ^ (32 * (d2'.x.length - 1)) := Nat.mul_pos (by omega) (Nat.two_pow_pos _)
      change d2'.top * 2 ^ (32 * (d2'.x.length - 1)) ≤ d2'.val at hge
      exact natCast_pos' (by omega)
    have h10_pos : (0 : Rat) < ((10 ^ bc.nd : Nat) : Rat) := natCast_pos' (Nat.pow_pos (by decide))
    have hp10_pos : 0 < pow10Q p5 := pow10Q_pos p5
    by_cases hge : 0 ≤ cmp b4 d2'
    · simp only [hge, ↓reduceIte]
      have hge_v : d2'.val ≤ b4.val := by
        obtain ⟨c1, _, _⟩ := cmpSpec_proven b4 d2' hb4_n hd2_n
        apply Classical.byContradiction; intro hlt
        have := c1.2 (Nat.not_le.1 hlt); omega
      have h1 : (1 : Rat) ≤ (b4.val : Rat) / (d2'.val : Rat) := by
        rw [Rat.div_def, show (1 : Rat) = (d2'.val : Rat) * (d2'.val : Rat)⁻¹ by rw [Rat.mul_inv_cancel _ (Rat.ne_of_gt hd2_pos)]]
        exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hge_v) (Rat.le_of_lt (rat_inv_pos hd2_pos))
      have h2 : V / pow10Q p5 < 1 := by
        rw [hV_div, Rat.div_def, show (1 : Rat) = ((10 ^ bc.nd : Nat) : Rat) * ((10 ^ bc.nd : Nat) : Rat)⁻¹ by
          rw [Rat.mul_inv_cancel _ (Rat.ne_of_gt h10_pos)]]
        exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (decFold_lt hdig)) (rat_inv_pos h10_pos)
      have hlt : V < rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) := by
        have h3 := rat_lt_of_lt_of_le h2 h1
        rw [hmid_ratio, Rat.div_def, Rat.div_def] at h3
        have h4 := Rat.mul_lt_mul_of_pos_right h3 hp10_pos
        rwa [Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one,
          Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one] at h4
      exact ⟨⟨by omega, fun h => absurd (rat_lt_trans hlt h) Rat.lt_irrefl⟩,
        ⟨by omega, fun h => absurd h (Rat.ne_of_gt hlt)⟩,
        ⟨fun _ => hlt, fun _ => by decide⟩⟩
    · simp only [hge, ↓reduceIte]
      have hblt : b4.val < d2'.val := (cmpSpec_proven b4 d2' hb4_n hd2_n).1.1 (by omega)
      have hlp := bigcompLoop_spec dig bc.nd d2' hd2_n hd2_top.1 hd2_top.2 hdig (fun _ => hlast)
        (bc.nd + 2) 0 b4 (by omega) (by omega) hb4_n hblt
      have hD_eq : decFold (fun k => dig (0 + k)) (bc.nd - 0) = decFold dig bc.nd := by
        rw [Nat.sub_zero]; exact decFold_congr fun k _ => by simp
      rw [hD_eq, Nat.sub_zero] at hlp
      have hiff_lt : b4.val * 10 ^ bc.nd < decFold dig bc.nd * d2'.val ↔
          rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) < V := by
        rw [← Rat.natCast_lt_natCast, Rat.natCast_mul, Rat.natCast_mul]
        constructor
        · intro h
          have h1 := Rat.mul_lt_mul_of_pos_right h (Rat.mul_pos (rat_inv_pos hd2_pos) (rat_inv_pos h10_pos))
          have hl : (b4.val : Rat) * ((10 ^ bc.nd : Nat) : Rat) * ((d2'.val : Rat)⁻¹ * ((10 ^ bc.nd : Nat) : Rat)⁻¹) =
              (b4.val : Rat) / (d2'.val : Rat) := by
            rw [Rat.div_def]; have h10ne := Rat.ne_of_gt h10_pos; grind
          have hr : (decFold dig bc.nd : Rat) * (d2'.val : Rat) * ((d2'.val : Rat)⁻¹ * ((10 ^ bc.nd : Nat) : Rat)⁻¹) =
              (decFold dig bc.nd : Rat) / ((10 ^ bc.nd : Nat) : Rat) := by
            rw [Rat.div_def]; have hdne := Rat.ne_of_gt hd2_pos; grind
          rw [hl, hr, hmid_ratio, ← hV_div, Rat.div_def, Rat.div_def] at h1
          have h2 := Rat.mul_lt_mul_of_pos_right h1 hp10_pos
          rwa [Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one,
            Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one] at h2
        · intro h
          have h1 := Rat.mul_lt_mul_of_pos_right h (rat_inv_pos hp10_pos)
          rw [← Rat.div_def, ← Rat.div_def, ← hmid_ratio, hV_div, Rat.div_def, Rat.div_def] at h1
          have h2 := Rat.mul_lt_mul_of_pos_right h1 (Rat.mul_pos hd2_pos h10_pos)
          have hl : (b4.val : Rat) * (d2'.val : Rat)⁻¹ * ((d2'.val : Rat) * ((10 ^ bc.nd : Nat) : Rat)) =
              (b4.val : Rat) * ((10 ^ bc.nd : Nat) : Rat) := by have hdne := Rat.ne_of_gt hd2_pos; grind
          have hr : (decFold dig bc.nd : Rat) * ((10 ^ bc.nd : Nat) : Rat)⁻¹ * ((d2'.val : Rat) * ((10 ^ bc.nd : Nat) : Rat)) =
              (decFold dig bc.nd : Rat) * (d2'.val : Rat) := by have h10ne := Rat.ne_of_gt h10_pos; grind
          rwa [hl, hr] at h2
      have hiff_eq : b4.val * 10 ^ bc.nd = decFold dig bc.nd * d2'.val ↔
          rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) = V := by
        rw [← Rat.natCast_inj, Rat.natCast_mul, Rat.natCast_mul]
        constructor
        · intro h
          have h1 := congrArg (· * ((d2'.val : Rat)⁻¹ * ((10 ^ bc.nd : Nat) : Rat)⁻¹)) h
          have hl : (b4.val : Rat) * ((10 ^ bc.nd : Nat) : Rat) * ((d2'.val : Rat)⁻¹ * ((10 ^ bc.nd : Nat) : Rat)⁻¹) =
              (b4.val : Rat) / (d2'.val : Rat) := by rw [Rat.div_def]; have h10ne := Rat.ne_of_gt h10_pos; grind
          have hr : (decFold dig bc.nd : Rat) * (d2'.val : Rat) * ((d2'.val : Rat)⁻¹ * ((10 ^ bc.nd : Nat) : Rat)⁻¹) =
              (decFold dig bc.nd : Rat) / ((10 ^ bc.nd : Nat) : Rat) := by rw [Rat.div_def]; have hdne := Rat.ne_of_gt hd2_pos; grind
          rw [hl, hr, hmid_ratio, ← hV_div, Rat.div_def, Rat.div_def] at h1
          have h2 := congrArg (· * pow10Q p5) h1
          simpa [Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _)] using h2
        · intro h
          have h1 := congrArg (· * (pow10Q p5)⁻¹) h
          rw [← Rat.div_def, ← Rat.div_def, ← hmid_ratio, hV_div, Rat.div_def, Rat.div_def] at h1
          have h2 := congrArg (· * ((d2'.val : Rat) * ((10 ^ bc.nd : Nat) : Rat))) h1
          have hl : (b4.val : Rat) * (d2'.val : Rat)⁻¹ * ((d2'.val : Rat) * ((10 ^ bc.nd : Nat) : Rat)) =
              (b4.val : Rat) * ((10 ^ bc.nd : Nat) : Rat) := by have hdne := Rat.ne_of_gt hd2_pos; grind
          have hr : (decFold dig bc.nd : Rat) * ((10 ^ bc.nd : Nat) : Rat)⁻¹ * ((d2'.val : Rat) * ((10 ^ bc.nd : Nat) : Rat)) =
              (decFold dig bc.nd : Rat) * (d2'.val : Rat) := by have h10ne := Rat.ne_of_gt h10_pos; grind
          rwa [hl, hr] at h2
      have hiff_gt : decFold dig bc.nd * d2'.val < b4.val * 10 ^ bc.nd ↔
          V < rv.toRat * pw (-(scale : Int)) + pw (p20 - 1) := by
        constructor
        · intro h
          apply Classical.byContradiction; intro hle
          rcases rat_lt_or_eq_of_le (Rat.not_lt.1 hle) with hlt | heq
          · have := hiff_lt.2 hlt; omega
          · have := hiff_eq.2 heq; omega
        · intro h
          apply Classical.byContradiction; intro hle
          rcases Nat.lt_or_eq_of_le (Nat.not_lt.1 hle) with hlt | heq
          · exact Rat.lt_irrefl (rat_lt_trans h (hiff_lt.1 hlt))
          · exact Rat.ne_of_lt h (hiff_eq.1 heq).symm
      exact ⟨hlp.1.trans hiff_lt, hlp.2.1.trans hiff_eq, hlp.2.2.trans hiff_gt⟩
  -- Finish via `bigcompRound` and `ofRat_eq_of_in_interval` / `ofRat_zero_of_le` / `ofRat_inf_of_ge`.
  have hbc_eq : bigcomp rv dig bc = bigcompRound rv scale
      (if 0 ≤ cmp b4 d2' then -1 else bigcompLoop dig bc.nd d2' (bc.nd + 2) 0 b4)
      (b0.x0 % 2 == 1) := by
    unfold bigcomp
    rw [hbc_sc, hsd_eq]
    dsimp only [d1, b3, bb2, dd2, b4, d2', sh, bb2', dd2', p2, p5, b2, b1]
    by_cases hp5p : 0 < (bc.nd : Int) + bc.e0
    · simp only [hp5p, ↓reduceIte]
      by_cases hp2p : 0 < p20 - 1 - ((bc.nd : Int) + bc.e0) <;> (simp only [hp2p, ↓reduceIte]; rfl)
    · simp only [hp5p, ↓reduceIte]
      by_cases hp5n : (bc.nd : Int) + bc.e0 < 0
      · simp only [hp5n, ↓reduceIte]
        by_cases hp2p : 0 < p20 - 1 - ((bc.nd : Int) + bc.e0) <;> (simp only [hp2p, ↓reduceIte]; rfl)
      · simp only [hp5n, ↓reduceIte]
        by_cases hp2p : 0 < p20 - 1 - ((bc.nd : Int) + bc.e0) <;> (simp only [hp2p, ↓reduceIte]; rfl)
  rw [hbc_eq]
  have hV_hi' : V < (rv.toRat + (sulp rv scale).toRat) * pw (-(scale : Int)) + pw (p20 - 1) := by
    have hp : (sulp rv scale).toRat * pw (-(scale : Int)) * pw (-1) = pw (p20 - 1) := by
      rw [← hp20_eq, ← pw_add]; rfl
    rw [← hp]; exact hV_hi
  exact bigcomp_round_finish hv h106_hi
    (Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pow10Q_pos _)))
    hV_lo hV_hi' hb0_e (by simp [hb0_odd]) hp20_eq hdd_spec

/-! ## `b2d` and `ratio` bounds -/

private theorem rev_head_getD_val (x : List Nat) (hl : Limbs32 x) (hne : x ≠ []) :
    let rev := x.reverse
    let y := rev.headD 0
    let z := rev.getD 1 0
    let w := rev.getD 2 0
    (x.length = 1 → Bigint.limbsVal x = y ∧ z = 0 ∧ w = 0) ∧
    (x.length = 2 → Bigint.limbsVal x = z + 2 ^ 32 * y ∧ w = 0) ∧
    (3 ≤ x.length → ∃ lo, lo < 2 ^ (32 * (x.length - 3)) ∧
      Bigint.limbsVal x = lo + 2 ^ (32 * (x.length - 3)) * (w + 2 ^ 32 * z + 2 ^ 64 * y)) := by
  have hlt_all : ∀ l : List Nat, Limbs32 l → Bigint.limbsVal l < 2 ^ (32 * l.length) := by
    intro l; induction l with
    | nil => intro _; simp [Bigint.limbsVal]
    | cons a as ih =>
      intro hlim
      have ha : a < 2 ^ 32 := hlim a (by simp)
      have has : Bigint.limbsVal as < 2 ^ (32 * as.length) := ih (fun d hd => hlim d (by simp [hd]))
      simp only [limbsVal_cons, List.length_cons]
      have hpow : 2 ^ (32 * (as.length + 1)) = 2 ^ 32 * 2 ^ (32 * as.length) := by
        rw [Nat.mul_add, Nat.mul_one, Nat.pow_add, Nat.mul_comm]
      rw [hpow]; omega
  refine ⟨?_, ?_, ?_⟩
  · intro h1
    cases x with
    | nil => exact absurd rfl hne
    | cons a as =>
      cases as with
      | nil => simp [Bigint.limbsVal]
      | cons _ _ => simp at h1
  · intro h2
    cases x with
    | nil => exact absurd rfl hne
    | cons a as =>
      cases as with
      | nil => simp at h2
      | cons b bs =>
        cases bs with
        | nil => simp [Bigint.limbsVal]
        | cons _ _ => simp at h2
  · intro h3
    have hsplit : ∃ pre c b a, x = pre ++ [c, b, a] ∧ pre.length = x.length - 3 := by
      have hrev_len : 3 ≤ x.reverse.length := by simpa using h3
      match hr : x.reverse with
      | a :: b :: c :: rest =>
        have hx : x = rest.reverse ++ [c, b, a] := by
          have := congrArg List.reverse hr; simp at this; exact this
        refine ⟨rest.reverse, c, b, a, hx, ?_⟩
        have hlen := congrArg List.length hx
        simp only [List.length_append, List.length_reverse, List.length_cons, List.length_nil] at hlen
        simp only [List.length_reverse]; omega
      | [] | [_] | [_, _] => simp [hr] at hrev_len
    obtain ⟨pre, c, b, a, hx, hplen⟩ := hsplit
    have hrev : x.reverse = a :: b :: c :: pre.reverse := by rw [hx]; simp
    have hpre_lim : Limbs32 pre := fun d hd => hl d (by rw [hx]; simp [hd])
    refine ⟨Bigint.limbsVal pre, ?_, ?_⟩
    · rw [← hplen]; exact hlt_all pre hpre_lim
    · rw [hrev]; dsimp only [List.headD, List.getD]
      simp only [List.getElem?_cons_succ, List.getElem?_cons_zero, Option.getD_some]
      rw [hx, limbsVal_append, hplen, ← hx]
      simp only [limbsVal_cons, limbsVal_nil, Nat.mul_zero, Nat.add_zero]
      have h64 : 2 ^ 32 * 2 ^ 32 = 2 ^ 64 := by rw [← Nat.pow_add]
      rw [Nat.mul_add (2 ^ 32), ← Nat.mul_assoc (2 ^ 32) (2 ^ 32) a, h64, ← Nat.add_assoc]

private theorem nat_64_32_split (y z w : Nat) :
    y * 2 ^ 64 + z * 2 ^ 32 + w = w + (y * 2 ^ 32 + z) * 2 ^ 32 := by
  have h64 : 2 ^ 64 = 2 ^ 32 * 2 ^ 32 := by rw [← Nat.pow_add]
  rw [h64, ← Nat.mul_assoc, ← Nat.add_mul, Nat.add_comm]

private theorem nat_64_32_rev (y z w : Nat) :
    w + 2 ^ 32 * z + 2 ^ 64 * y = y * 2 ^ 64 + z * 2 ^ 32 + w := by
  rw [Nat.mul_comm (2 ^ 64) y, Nat.mul_comm (2 ^ 32) z]
  rw [Nat.add_comm (w + z * 2 ^ 32), Nat.add_comm w (z * 2 ^ 32), ← Nat.add_assoc]

private theorem nat_64_32_pair (y z : Nat) :
    y * 2 ^ 64 + z * 2 ^ 32 = (z + 2 ^ 32 * y) * 2 ^ 32 := by
  have h64 : 2 ^ 64 = 2 ^ 32 * 2 ^ 32 := by rw [← Nat.pow_add]
  rw [h64, ← Nat.mul_assoc, ← Nat.add_mul, Nat.add_comm, Nat.mul_comm y (2 ^ 32)]

private theorem nat_mul_split1 (y z a b c d : Nat) (h1 : d * a + b = y) (h2 : c * d = 2 ^ 32) :
    y * 2 ^ 32 + z = z + (a * 2 ^ 32 + c * b) * d := by
  rw [← h1, Nat.add_mul, Nat.add_mul, ← h2]
  have t1 : d * a * (c * d) = a * (c * d) * d := by
    rw [Nat.mul_assoc, Nat.mul_comm d (a * (c * d))]
  have t2 : b * (c * d) = c * b * d := by
    rw [← Nat.mul_assoc, Nat.mul_comm b c]
  rw [t1, t2, Nat.add_comm]

private theorem nat_mul_split2 (y z w a b c d : Nat) (h1 : d * a + b = z) (h2 : c * d = 2 ^ 32) :
    y * 2 ^ 64 + z * 2 ^ 32 + w = w + ((y * c + a) * 2 ^ 32 + c * b) * d := by
  have h64 : 2 ^ 64 = 2 ^ 32 * 2 ^ 32 := by rw [← Nat.pow_add]
  rw [h64, ← h1, Nat.add_mul, Nat.add_mul, Nat.add_mul, Nat.add_mul, ← h2]
  have t1 : y * (c * d * (c * d)) = y * c * (c * d) * d := by
    calc y * (c * d * (c * d))
        = y * (c * (d * (c * d))) := by rw [Nat.mul_assoc c d (c * d)]
      _ = y * (c * ((c * d) * d)) := by rw [Nat.mul_comm d (c * d)]
      _ = y * c * ((c * d) * d) := by rw [← Nat.mul_assoc y c]
      _ = y * c * (c * d) * d := by rw [← Nat.mul_assoc]
  have t2 : d * a * (c * d) = a * (c * d) * d := by
    rw [Nat.mul_assoc, Nat.mul_comm d (a * (c * d))]
  have t3 : b * (c * d) = c * b * d := by
    rw [← Nat.mul_assoc, Nat.mul_comm b c]
  rw [t1, t2, t3, Nat.add_comm _ w, Nat.add_assoc]

theorem b2d_normal_spec {a : Bigint} (ha : Normal a) (hnz : a.val ≠ 0) :
    let (d, e) := b2d a
    d.isFinite = true ∧ d.sign = false ∧ d.bexp = 1023 ∧ 1 ≤ e ∧ e ≤ 32 ∧
    d.toRat * pw ((32 * (a.wds - 1) + e - 1 : Nat) : Int) ≤ (a.val : Rat) ∧
    (a.val : Rat) < (d.toRat + pw (-52)) * pw ((32 * (a.wds - 1) + e - 1 : Nat) : Int) := by
  obtain ⟨htop_pos, htop_lt⟩ := limbsVal_pos_of_normal_top ha hnz
  obtain ⟨hk_lt, hk_lo, hk_hi⟩ := hi0bitsSpec_proven.2 a.top htop_pos htop_lt
  have hrev_hd : a.x.reverse.headD 0 = a.top := by
    unfold Bigint.top
    cases h : a.x.reverse with
    | nil =>
      have := congrArg List.length h; simp at this; exact absurd this ha.ne
    | cons y ys =>
      have hx : a.x = ys.reverse ++ [y] := by
        have := congrArg List.reverse h; simp at this; exact this
      rw [hx, List.getLastD_eq_getLast?]; simp
  have hrv := rev_head_getD_val a.x ha.limbs ha.ne
  let rev := a.x.reverse
  let y := rev.headD 0
  let z := rev.getD 1 0
  let w := rev.getD 2 0
  have hy_eq : y = a.top := hrev_hd
  let k := hi0bits y
  let e := 32 - k
  have hk_lt' : k < 32 := by dsimp only [k]; rw [hy_eq]; exact hk_lt
  have hk_lo' : 2 ^ 31 ≤ y * 2 ^ k := by dsimp only [k]; rw [hy_eq]; exact hk_lo
  have hk_hi' : y * 2 ^ k < 2 ^ 32 := by dsimp only [k]; rw [hy_eq]; exact hk_hi
  have hz_lt : z < 2 ^ 32 := by
    dsimp only [z]
    cases h : rev[1]? with
    | none => simp [List.getD_eq_getElem?_getD, h]
    | some v =>
      simp only [List.getD_eq_getElem?_getD, h, Option.getD_some]
      exact ha.limbs v (List.mem_reverse.1 (List.mem_of_getElem? h))
  have hw_lt : w < 2 ^ 32 := by
    dsimp only [w]
    cases h : rev[2]? with
    | none => simp [List.getD_eq_getElem?_getD, h]
    | some v =>
      simp only [List.getD_eq_getElem?_getD, h, Option.getD_some]
      exact ha.limbs v (List.mem_reverse.1 (List.mem_of_getElem? h))
  -- Common 53-bit top mantissa `M`: `M * 2^(S) ≤ a.val < (M + 1) * 2^(S)` where `M = d.mant`.
  have hmk_d : ∀ w0_frac w1 : Nat, w0_frac < 2 ^ 20 → w1 < 2 ^ 32 →
      let d := mkWords (Exp_1 ||| w0_frac) w1
      d.isFinite = true ∧ d.sign = false ∧ d.bexp = 1023 ∧
      d.mant = (2 ^ 20 + w0_frac) * 2 ^ 32 + w1 ∧
      d.toRat = ((d.mant : Rat) * pw (-52)) := by
    intro w0_frac w1 h0 h1
    have hor : Exp_1 ||| w0_frac = 1023 * 2 ^ 20 + w0_frac := by
      have := Nat.two_pow_add_eq_or_of_lt (i := 20) h0 1023
      change 1023 * 2 ^ 20 ||| w0_frac = _; rw [← this]
    have hbits : (mkWords (Exp_1 ||| w0_frac) w1).bits = 1023 * 2 ^ 52 + (w0_frac * 2 ^ 32 + w1) := by
      unfold mkWords; rw [hor, bits_ofBits_of_lt (by omega)]; omega
    have hb : (mkWords (Exp_1 ||| w0_frac) w1).bexp = 1023 := by
      show ((mkWords (Exp_1 ||| w0_frac) w1).bits / 2 ^ 52) % 2048 = 1023; rw [hbits]; omega
    have hfr : (mkWords (Exp_1 ||| w0_frac) w1).frac = w0_frac * 2 ^ 32 + w1 := by
      show (mkWords (Exp_1 ||| w0_frac) w1).bits % 2 ^ 52 = _; rw [hbits]; omega
    have hsgn : (mkWords (Exp_1 ||| w0_frac) w1).sign = false := by
      show decide (2 ^ 63 ≤ (mkWords (Exp_1 ||| w0_frac) w1).bits) = false; rw [hbits]; simp; omega
    have hfin : (mkWords (Exp_1 ||| w0_frac) w1).isFinite = true := by rw [isFinite_eq, hb]; decide
    have hm : (mkWords (Exp_1 ||| w0_frac) w1).mant = (2 ^ 20 + w0_frac) * 2 ^ 32 + w1 := by
      unfold F64.mant; rw [hb, hfr]; simp; omega
    have hl : (mkWords (Exp_1 ||| w0_frac) w1).lsbExp = -52 := by unfold F64.lsbExp; rw [hb]; decide
    refine ⟨hfin, hsgn, hb, hm, ?_⟩
    rw [toRat_of_finite hfin, hsgn, ite_eq_right (by decide), hl]
  -- Helper: convert `(M : Rat) * 2^(E - 52) ≤ a.val < (M + 1) * 2^(E - 52)` into the theorem conclusion.
  have hfinish : ∀ d : F64,
      d.isFinite = true → d.sign = false → d.bexp = 1023 → d.toRat = (d.mant : Rat) * pw (-52) →
      (d.mant : Rat) * pw ((32 * (a.wds - 1) + e - 1 : Nat) : Int) ≤ (a.val : Rat) * pw 52 →
      (a.val : Rat) * pw 52 < ((d.mant : Rat) + 1) * pw ((32 * (a.wds - 1) + e - 1 : Nat) : Int) →
      d.isFinite = true ∧ d.sign = false ∧ d.bexp = 1023 ∧ 1 ≤ e ∧ e ≤ 32 ∧
      d.toRat * pw ((32 * (a.wds - 1) + e - 1 : Nat) : Int) ≤ (a.val : Rat) ∧
      (a.val : Rat) < (d.toRat + pw (-52)) * pw ((32 * (a.wds - 1) + e - 1 : Nat) : Int) := by
    intro d hfin hsgn hb htr hlo hhi
    refine ⟨hfin, hsgn, hb, by omega, by omega, ?_, ?_⟩
    · have h1 := Rat.mul_le_mul_of_nonneg_right hlo (Rat.le_of_lt (pw_pos (-52)))
      conv at h1 => rhs; rw [Rat.mul_assoc, ← pw_add, show (52 : Int) + -52 = 0 by decide, pw_zero, Rat.mul_one]
      rwa [htr, Rat.mul_assoc, Rat.mul_comm (pw (-52)), ← Rat.mul_assoc]
    · have h1 := Rat.mul_lt_mul_of_pos_right hhi (pw_pos (-52))
      conv at h1 => lhs; rw [Rat.mul_assoc, ← pw_add, show (52 : Int) + -52 = 0 by decide, pw_zero, Rat.mul_one]
      rwa [htr, show (d.mant : Rat) * pw (-52) + pw (-52) = ((d.mant : Rat) + 1) * pw (-52) by
        rw [Rat.add_mul, Rat.one_mul], Rat.mul_assoc, Rat.mul_comm (pw (-52)), ← Rat.mul_assoc]
  -- Bound `a.val` in terms of `y, z, w`:
  -- Case split on `a.wds = 1`, `a.wds = 2`, `3 ≤ a.wds` unified as:
  -- `2^32 * (2^32 * y + z) + w` scaled by `2^(32*(wds-3))` (when `wds ≥ 3`), or exact when `wds ≤ 2`.
  have htop_approx : (a.val : Rat) * pw 52 =
      ((y * 2 ^ 64 + z * 2 ^ 32 + w : Nat) : Rat) * pw ((32 * (a.wds - 1) : Nat) : Int) * pw (-12) +
      (if 3 ≤ a.wds then ((a.val % 2 ^ (32 * (a.wds - 3)) : Nat) : Rat) * pw 52 else 0) ∧
      (if 3 ≤ a.wds then ((a.val % 2 ^ (32 * (a.wds - 3)) : Nat) : Rat) * pw 52 else 0) <
        pw ((32 * (a.wds - 1) : Nat) : Int) * pw (-12) := by
    have hlen_pos : 1 ≤ a.wds := List.length_pos_iff.2 ha.ne
    by_cases h1 : a.wds = 1
    · obtain ⟨hv1, hz0, hw0⟩ := hrv.1 h1
      dsimp only [y, z, w, rev] at hv1 hz0 hw0 ⊢
      have hn3 : ¬ 3 ≤ a.wds := by omega
      simp only [hn3, ↓reduceIte, Rat.add_zero]
      simp only [hz0, hw0, h1, Nat.sub_self, Nat.mul_zero, Nat.zero_mul, Nat.add_zero,
        show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, Rat.one_mul]
      refine ⟨?_, pw_pos (-12)⟩
      unfold Bigint.val
      rw [hv1, Rat.natCast_mul, Rat.mul_assoc, ← pw_natCast 64, ← pw_add, show ((64 : Nat) : Int) + -12 = 52 by decide]
    · by_cases h2 : a.wds = 2
      · obtain ⟨hv2, hw0⟩ := hrv.2.1 h2
        dsimp only [y, z, w, rev] at hv2 hw0 ⊢
        have hn3 : ¬ 3 ≤ a.wds := by omega
        simp only [hn3, ↓reduceIte, Rat.add_zero]
        rw [hw0, h2, Nat.add_zero]
        refine ⟨?_, Rat.mul_pos (pw_pos _) (pw_pos _)⟩
        unfold Bigint.val
        rw [hv2, nat_64_32_pair,
          Rat.mul_assoc, ← pw_add, show ((32 * (2 - 1) : Nat) : Int) + -12 = 20 by decide,
          Rat.natCast_mul, Rat.mul_assoc, ← pw_natCast 32, ← pw_add, show ((32 : Nat) : Int) + 20 = 52 by decide]
      · have h3 : 3 ≤ a.wds := by omega
        obtain ⟨lo, hlo_lt, hv3⟩ := hrv.2.2 h3
        simp only [h3, ↓reduceIte]
        have hmod : a.val % 2 ^ (32 * (a.wds - 3)) = lo := by
          unfold Bigint.val Bigint.wds at *
          rw [hv3, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hlo_lt]
        rw [hmod]
        have hexp : ((32 * (a.wds - 1) : Nat) : Int) + -12 = ((32 * (a.wds - 3) : Nat) : Int) + 52 := by omega
        refine ⟨?_, ?_⟩
        · unfold Bigint.val Bigint.wds at *
          rw [hv3, Rat.natCast_add, Rat.add_mul, Rat.natCast_mul, Rat.mul_assoc, Rat.mul_assoc,
            ← pw_add, hexp, pw_add, pw_natCast (32 * (a.x.length - 3)), nat_64_32_rev]
          rw [Rat.add_comm, Rat.mul_comm (((2 ^ (32 * (a.x.length - 3)) : Nat) : Rat)) _, Rat.mul_assoc, Rat.mul_comm (pw 52) _]
        · rw [← pw_add, hexp, pw_add, pw_natCast (32 * (a.wds - 3))]
          exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlo_lt) (pw_pos 52)
  let bigN := y * 2 ^ 64 + z * 2 ^ 32 + w
  have hbig_bound : ∀ M : Nat, M = bigN / 2 ^ (43 - k) →
      (M : Rat) * pw ((32 * (a.wds - 1) + e - 1 : Nat) : Int) ≤ (a.val : Rat) * pw 52 ∧
      (a.val : Rat) * pw 52 < ((M : Rat) + 1) * pw ((32 * (a.wds - 1) + e - 1 : Nat) : Int) := by
    intro M hM
    let R := if 3 ≤ a.wds then ((a.val % 2 ^ (32 * (a.wds - 3)) : Nat) : Rat) * pw 52 else 0
    have hR_nn : 0 ≤ R := by
      dsimp only [R]; split
      · exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos 52))
      · exact Rat.le_refl
    have hR_lt : R < pw ((32 * (a.wds - 1) : Nat) : Int) * pw (-12) := htop_approx.2
    have hshift : pw ((32 * (a.wds - 1) + e - 1 : Nat) : Int) =
        ((2 ^ (43 - k) : Nat) : Rat) * (pw ((32 * (a.wds - 1) : Nat) : Int) * pw (-12)) := by
      rw [← pw_natCast (43 - k), ← pw_add, ← pw_add]; congr 1; omega
    have hdiv_lo : M * 2 ^ (43 - k) ≤ bigN := by rw [hM, Nat.mul_comm]; exact Nat.mul_div_le bigN _
    have hdiv_hi : bigN + 1 ≤ (M + 1) * 2 ^ (43 - k) := by
      rw [hM, Nat.add_mul, Nat.one_mul, Nat.mul_comm (bigN / _)]
      have := Nat.div_add_mod bigN (2 ^ (43 - k))
      have := Nat.mod_lt bigN (Nat.two_pow_pos (43 - k))
      omega
    have hP_pos : 0 < pw ((32 * (a.wds - 1) : Nat) : Int) * pw (-12) := Rat.mul_pos (pw_pos _) (pw_pos _)
    rw [htop_approx.1, hshift]
    constructor
    · rw [← Rat.mul_assoc, ← Rat.natCast_mul]
      have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hdiv_lo) (Rat.le_of_lt hP_pos)
      have h2 := rat_add_le_add h1 hR_nn
      rw [Rat.add_zero] at h2
      dsimp only [R, bigN] at h2
      rwa [← Rat.mul_assoc (a := ((y * 2 ^ 64 + z * 2 ^ 32 + w : Nat) : Rat))] at h2
    · rw [← Rat.mul_assoc, show (1 : Rat) = ((1 : Nat) : Rat) from rfl, ← Rat.natCast_add, ← Rat.natCast_mul]
      have h1 : (bigN : Rat) * (pw ((32 * (a.wds - 1) : Nat) : Int) * pw (-12)) + R <
          ((bigN + 1 : Nat) : Rat) * (pw ((32 * (a.wds - 1) : Nat) : Int) * pw (-12)) := by
        rw [Rat.natCast_add bigN 1, show ((1 : Nat) : Rat) = 1 from rfl, Rat.add_mul, Rat.one_mul]
        exact Rat.add_lt_add_left.2 hR_lt
      dsimp only [R, bigN] at h1
      rw [← Rat.mul_assoc (a := ((y * 2 ^ 64 + z * 2 ^ 32 + w : Nat) : Rat))] at h1
      have h2 := Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hdiv_hi) (Rat.le_of_lt hP_pos)
      exact rat_lt_of_lt_of_le h1 h2
  -- Unfold `b2d` and match each of the 3 bit-packing branches to `bigN / 2^(43 - k)`.
  have hb2d_eq : b2d a =
      if k < Ebits then
        (mkWords (Exp_1 ||| (y / 2 ^ (Ebits - k))) (shl32 y ((32 - Ebits) + k) ||| (z / 2 ^ (Ebits - k))), e)
      else if (k - Ebits != 0) = true then
        (mkWords (Exp_1 ||| shl32 y (k - Ebits) ||| (z / 2 ^ (32 - (k - Ebits))))
          (shl32 z (k - Ebits) ||| (w / 2 ^ (32 - (k - Ebits)))), e)
      else (mkWords (Exp_1 ||| y) z, e) := rfl
  rw [hb2d_eq]
  have hEb : Ebits = 11 := rfl
  by_cases hk11 : k < Ebits
  · simp only [hk11, ↓reduceIte]
    have hshift_pos : 1 ≤ 11 - k := by omega
    have hy_div_lt : y / 2 ^ (11 - k) < 2 ^ 21 := by
      rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← Nat.pow_add]
      have h1 : y * 2 ^ k < 2 ^ 32 := hk_hi'
      have h2 : y < 2 ^ (32 - k) := by
        have hpow : 2 ^ (32 - k) * 2 ^ k = 2 ^ 32 := by rw [← Nat.pow_add]; congr 1; omega
        rw [← hpow] at h1
        exact Nat.lt_of_mul_lt_mul_right h1
      exact Nat.lt_of_lt_of_le h2 (Nat.pow_le_pow_right (by decide) (by omega))
    have hy_div_ge : 2 ^ 20 ≤ y / 2 ^ (11 - k) := by
      rw [Nat.le_div_iff_mul_le (Nat.two_pow_pos _)]
      have h1 : 2 ^ 31 ≤ y * 2 ^ k := hk_lo'
      have h2 : 2 ^ 20 * 2 ^ (11 - k) * 2 ^ k = 2 ^ 31 := by
        rw [Nat.mul_assoc, ← Nat.pow_add, ← Nat.pow_add]; congr 1; omega
      rw [← h2] at h1
      exact Nat.le_of_mul_le_mul_right h1 (Nat.two_pow_pos k)
    have hor0 : Exp_1 ||| (y / 2 ^ (11 - k)) = Exp_1 ||| (y / 2 ^ (11 - k) - 2 ^ 20) := by
      have h1 := Nat.two_pow_add_eq_or_of_lt (i := 20) (show y / 2 ^ (11 - k) - 2 ^ 20 < 2 ^ 20 by omega) 1
      rw [Nat.mul_one] at h1
      have h2 : y / 2 ^ (11 - k) = 2 ^ 20 ||| (y / 2 ^ (11 - k) - 2 ^ 20) := by rw [← h1]; omega
      conv => lhs; rw [h2]
      rw [← Nat.or_assoc, show Exp_1 ||| 2 ^ 20 = Exp_1 by decide]
    have hsh_y : shl32 y (21 + k) = 2 ^ (21 + k) * (y % 2 ^ (11 - k)) := by
      unfold shl32
      rw [Nat.mul_comm y, show 2 ^ 32 = 2 ^ (21 + k) * 2 ^ (11 - k) by rw [← Nat.pow_add]; congr 1; omega,
        Nat.mul_mod_mul_left]
    have hz_div_lt : z / 2 ^ (11 - k) < 2 ^ (21 + k) := by
      rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← Nat.pow_add, show 21 + k + (11 - k) = 32 by omega]
      exact hz_lt
    have hor1 : shl32 y (21 + k) ||| (z / 2 ^ (11 - k)) = 2 ^ (21 + k) * (y % 2 ^ (11 - k)) + z / 2 ^ (11 - k) := by
      rw [hsh_y, ← Nat.two_pow_add_eq_or_of_lt hz_div_lt]
    have hw1_lt : 2 ^ (21 + k) * (y % 2 ^ (11 - k)) + z / 2 ^ (11 - k) < 2 ^ 32 := by
      have h1 : y % 2 ^ (11 - k) + 1 ≤ 2 ^ (11 - k) := Nat.mod_lt _ (Nat.two_pow_pos _)
      have h2 := Nat.mul_le_mul_left (2 ^ (21 + k)) h1
      rw [Nat.mul_add, Nat.mul_one, ← Nat.pow_add, show 21 + k + (11 - k) = 32 by omega] at h2; omega
    have hmk := hmk_d (y / 2 ^ (11 - k) - 2 ^ 20) (2 ^ (21 + k) * (y % 2 ^ (11 - k)) + z / 2 ^ (11 - k))
      (by omega) hw1_lt
    rw [hEb, hor0, show 32 - 11 + k = 21 + k by omega, hor1]
    have hM_eq : (2 ^ 20 + (y / 2 ^ (11 - k) - 2 ^ 20)) * 2 ^ 32 +
        (2 ^ (21 + k) * (y % 2 ^ (11 - k)) + z / 2 ^ (11 - k)) = bigN / 2 ^ (43 - k) := by
      have hpow : 2 ^ (43 - k) = 2 ^ 32 * 2 ^ (11 - k) := by rw [← Nat.pow_add]; congr 1; omega
      have hdiv_big : bigN / 2 ^ (43 - k) = (y * 2 ^ 32 + z) / 2 ^ (11 - k) := by
        dsimp only [bigN]
        rw [hpow, ← Nat.div_div_eq_div_mul,
          nat_64_32_split y z w,
          Nat.add_mul_div_right _ _ (by decide), Nat.div_eq_of_lt hw_lt, Nat.zero_add]
      rw [hdiv_big, show 2 ^ 20 + (y / 2 ^ (11 - k) - 2 ^ 20) = y / 2 ^ (11 - k) by omega]
      have hy_sp : 2 ^ (11 - k) * (y / 2 ^ (11 - k)) + y % 2 ^ (11 - k) = y := Nat.div_add_mod y _
      have h32_sp : 2 ^ 32 = 2 ^ (21 + k) * 2 ^ (11 - k) := by rw [← Nat.pow_add]; congr 1; omega
      have h1 : y * 2 ^ 32 + z = z + (y / 2 ^ (11 - k) * 2 ^ 32 + 2 ^ (21 + k) * (y % 2 ^ (11 - k))) * 2 ^ (11 - k) :=
        nat_mul_split1 y z _ _ _ _ hy_sp h32_sp.symm
      rw [h1, Nat.add_mul_div_right _ _ (Nat.two_pow_pos _), Nat.add_comm (z / _), Nat.add_assoc]
    have hbb := hbig_bound (mkWords (Exp_1 ||| (y / 2 ^ (11 - k) - 2 ^ 20)) (2 ^ (21 + k) * (y % 2 ^ (11 - k)) + z / 2 ^ (11 - k))).mant
      (by rw [hmk.2.2.2.1]; exact hM_eq)
    exact hfinish _ hmk.1 hmk.2.1 hmk.2.2.1 hmk.2.2.2.2 hbb.1 hbb.2
  · simp only [hk11, ↓reduceIte]
    by_cases hk' : (k - Ebits != 0) = true
    · simp only [hk', ↓reduceIte]
      let k' := k - 11
      have hk'1 : 1 ≤ k' := by simp [hEb] at hk'; omega
      have hk'20 : k' ≤ 20 := by omega
      have hy_sh_ge : 2 ^ 20 ≤ y * 2 ^ k' := by
        have h1 : 2 ^ 31 ≤ y * 2 ^ k := hk_lo'
        rw [show k = k' + 11 by omega, Nat.pow_add, ← Nat.mul_assoc] at h1
        have h2 : 2 ^ 20 * 2 ^ 11 = 2 ^ 31 := by rw [← Nat.pow_add]
        rw [← h2] at h1
        exact Nat.le_of_mul_le_mul_right h1 (by decide)
      have hy_sh_lt : y * 2 ^ k' < 2 ^ 21 := by
        have h1 : y * 2 ^ k < 2 ^ 32 := hk_hi'
        rw [show k = k' + 11 by omega, Nat.pow_add, ← Nat.mul_assoc] at h1
        have h2 : 2 ^ 21 * 2 ^ 11 = 2 ^ 32 := by rw [← Nat.pow_add]
        rw [← h2] at h1
        exact Nat.lt_of_mul_lt_mul_right h1
      have hsh_y : shl32 y k' = y * 2 ^ k' := Nat.mod_eq_of_lt (by omega)
      have hz_div_lt : z / 2 ^ (32 - k') < 2 ^ k' := by
        rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← Nat.pow_add, show k' + (32 - k') = 32 by omega]
        exact hz_lt
      have hor_yz : y * 2 ^ k' ||| (z / 2 ^ (32 - k')) = y * 2 ^ k' + z / 2 ^ (32 - k') := by
        rw [Nat.mul_comm y, ← Nat.two_pow_add_eq_or_of_lt hz_div_lt]
      have hge20 : 2 ^ 20 ≤ y * 2 ^ k' + z / 2 ^ (32 - k') := Nat.le_trans hy_sh_ge (Nat.le_add_right _ _)
      have hlt20 : y * 2 ^ k' + z / 2 ^ (32 - k') - 2 ^ 20 < 2 ^ 20 := by
        have : (y + 1) * 2 ^ k' ≤ 2 ^ 21 := by
          obtain ⟨t, ht⟩ := Nat.pow_dvd_pow 2 (show k' ≤ 21 by omega)
          have hylt : y < t := by
            have h1 := hy_sh_lt
            rw [ht, Nat.mul_comm y] at h1
            exact Nat.lt_of_mul_lt_mul_left h1
          rw [ht, Nat.mul_comm (y + 1)]
          exact Nat.mul_le_mul_left (2 ^ k') (by omega)
        rw [Nat.add_mul, Nat.one_mul] at this; omega
      have hor0 : Exp_1 ||| shl32 y k' ||| (z / 2 ^ (32 - k')) =
          Exp_1 ||| (y * 2 ^ k' + z / 2 ^ (32 - k') - 2 ^ 20) := by
        rw [hsh_y, Nat.or_assoc, hor_yz]
        have h1 := Nat.two_pow_add_eq_or_of_lt (i := 20) hlt20 1
        rw [Nat.mul_one] at h1
        have h2 : y * 2 ^ k' + z / 2 ^ (32 - k') = 2 ^ 20 ||| (y * 2 ^ k' + z / 2 ^ (32 - k') - 2 ^ 20) := by
          rw [← h1]; omega
        conv => lhs; rw [h2]
        rw [← Nat.or_assoc, show Exp_1 ||| 2 ^ 20 = Exp_1 by decide]
      have hsh_z : shl32 z k' = 2 ^ k' * (z % 2 ^ (32 - k')) := by
        unfold shl32
        rw [Nat.mul_comm z, show 2 ^ 32 = 2 ^ k' * 2 ^ (32 - k') by rw [← Nat.pow_add]; congr 1; omega,
          Nat.mul_mod_mul_left]
      have hw_div_lt : w / 2 ^ (32 - k') < 2 ^ k' := by
        rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), ← Nat.pow_add, show k' + (32 - k') = 32 by omega]
        exact hw_lt
      have hor1 : shl32 z k' ||| (w / 2 ^ (32 - k')) = 2 ^ k' * (z % 2 ^ (32 - k')) + w / 2 ^ (32 - k') := by
        rw [hsh_z, ← Nat.two_pow_add_eq_or_of_lt hw_div_lt]
      have hw1_lt : 2 ^ k' * (z % 2 ^ (32 - k')) + w / 2 ^ (32 - k') < 2 ^ 32 := by
        have h1 : z % 2 ^ (32 - k') + 1 ≤ 2 ^ (32 - k') := Nat.mod_lt _ (Nat.two_pow_pos _)
        have h2 := Nat.mul_le_mul_left (2 ^ k') h1
        rw [Nat.mul_add, Nat.mul_one, ← Nat.pow_add, show k' + (32 - k') = 32 by omega] at h2; omega
      have hmk := hmk_d (y * 2 ^ k' + z / 2 ^ (32 - k') - 2 ^ 20)
        (2 ^ k' * (z % 2 ^ (32 - k')) + w / 2 ^ (32 - k')) hlt20 hw1_lt
      rw [hEb, hor0, hor1]
      have hM_eq : (2 ^ 20 + (y * 2 ^ k' + z / 2 ^ (32 - k') - 2 ^ 20)) * 2 ^ 32 +
          (2 ^ k' * (z % 2 ^ (32 - k')) + w / 2 ^ (32 - k')) = bigN / 2 ^ (43 - k) := by
        have h43 : 43 - k = 32 - k' := by omega
        rw [h43, show 2 ^ 20 + (y * 2 ^ k' + z / 2 ^ (32 - k') - 2 ^ 20) = y * 2 ^ k' + z / 2 ^ (32 - k') by omega]
        have hz_sp : 2 ^ (32 - k') * (z / 2 ^ (32 - k')) + z % 2 ^ (32 - k') = z := Nat.div_add_mod z _
        have h32_sp : 2 ^ 32 = 2 ^ k' * 2 ^ (32 - k') := by rw [← Nat.pow_add]; congr 1; omega
        have hbig_sp : bigN = w + ((y * 2 ^ k' + z / 2 ^ (32 - k')) * 2 ^ 32 + 2 ^ k' * (z % 2 ^ (32 - k'))) * 2 ^ (32 - k') :=
          nat_mul_split2 y z w _ _ _ _ hz_sp h32_sp.symm
        rw [hbig_sp, Nat.add_mul_div_right _ _ (Nat.two_pow_pos _), Nat.add_comm (w / _), Nat.add_assoc]
      have hbb := hbig_bound (mkWords (Exp_1 ||| (y * 2 ^ k' + z / 2 ^ (32 - k') - 2 ^ 20))
          (2 ^ k' * (z % 2 ^ (32 - k')) + w / 2 ^ (32 - k'))).mant
        (by rw [hmk.2.2.2.1]; exact hM_eq)
      exact hfinish _ hmk.1 hmk.2.1 hmk.2.2.1 hmk.2.2.2.2 hbb.1 hbb.2
    · simp only [hk', Bool.false_eq_true, ↓reduceIte]
      have hk_eq : k = 11 := by simp [hEb] at hk'; omega
      have hy_ge : 2 ^ 20 ≤ y := by
        have h1 := hk_lo'; rw [hk_eq] at h1
        have h2 : 2 ^ 20 * 2 ^ 11 = 2 ^ 31 := by rw [← Nat.pow_add]
        rw [← h2] at h1
        exact Nat.le_of_mul_le_mul_right h1 (by decide)
      have hy_lt : y < 2 ^ 21 := by
        have h1 := hk_hi'; rw [hk_eq] at h1
        have h2 : 2 ^ 21 * 2 ^ 11 = 2 ^ 32 := by rw [← Nat.pow_add]
        rw [← h2] at h1
        exact Nat.lt_of_mul_lt_mul_right h1
      have hor0 : Exp_1 ||| y = Exp_1 ||| (y - 2 ^ 20) := by
        have h1 := Nat.two_pow_add_eq_or_of_lt (i := 20) (show y - 2 ^ 20 < 2 ^ 20 by omega) 1
        rw [Nat.mul_one] at h1
        have h2 : y = 2 ^ 20 ||| (y - 2 ^ 20) := by rw [← h1]; omega
        conv => lhs; rw [h2]
        rw [← Nat.or_assoc, show Exp_1 ||| 2 ^ 20 = Exp_1 by decide]
      have hmk := hmk_d (y - 2 ^ 20) z (by omega) hz_lt
      rw [hor0]
      have hM_eq : (2 ^ 20 + (y - 2 ^ 20)) * 2 ^ 32 + z = bigN / 2 ^ (43 - k) := by
        rw [hk_eq, show 43 - 11 = 32 by decide, show 2 ^ 20 + (y - 2 ^ 20) = y by omega]
        dsimp only [bigN]
        rw [nat_64_32_split y z w,
          Nat.add_mul_div_right _ _ (by decide), Nat.div_eq_of_lt hw_lt, Nat.zero_add]
      have hbb := hbig_bound (mkWords (Exp_1 ||| (y - 2 ^ 20)) z).mant (by rw [hmk.2.2.2.1]; exact hM_eq)
      exact hfinish _ hmk.1 hmk.2.1 hmk.2.2.1 hmk.2.2.2.2 hbb.1 hbb.2

theorem ratio_rel_err {a b : Bigint} (ha : Normal a) (hb : Normal b)
    (hanz : a.val ≠ 0) (hbnz : b.val ≠ 0)
    (hdiff_lo : -900 ≤ 32 * ((a.wds : Int) - b.wds)) (hdiff_hi : 32 * ((a.wds : Int) - b.wds) ≤ 900) :
    let r := ratio a b
    r.isFinite = true ∧ r.sign = false ∧
    (1 - 4 * pw (-52)) * ((a.val : Rat) / (b.val : Rat)) ≤ r.toRat ∧
    r.toRat ≤ (1 + 4 * pw (-52)) * ((a.val : Rat) / (b.val : Rat)) := by
  have hba := b2d_normal_spec ha hanz
  have hbb := b2d_normal_spec hb hbnz
  unfold ratio
  generalize hda : b2d a = pa at hba ⊢
  generalize hdb : b2d b = pb at hbb ⊢
  obtain ⟨da, ka⟩ := pa
  obtain ⟨db, kb⟩ := pb
  dsimp only at hba hbb ⊢
  obtain ⟨hdaf, hdas, hdab, hka1, hka32, hda_lo, hda_hi⟩ := hba
  obtain ⟨hdbf, hdbs, hdbb, hkb1, hkb32, hdb_lo, hdb_hi⟩ := hbb
  let k : Int := (ka : Int) - kb + 32 * ((a.wds : Int) - b.wds)
  have hk_lo : -950 ≤ k := by omega
  have hk_hi : k ≤ 950 := by omega
  have hda_ge1 : 1 ≤ da.toRat := by
    rw [toRat_of_finite hdaf, hdas, ite_eq_right (by decide)]
    have hm : 2 ^ 52 ≤ da.mant := by unfold F64.mant; rw [hdab]; simp
    have hl : da.lsbExp = -52 := by unfold F64.lsbExp; rw [hdab]; decide
    rw [hl, show (1 : Rat) = ((2 ^ 52 : Nat) : Rat) * pw (-52) by
      rw [← pw_natCast 52, ← pw_add, show ((52 : Nat) : Int) + -52 = 0 by decide, pw_zero]]
    exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _))
  have hda_lt2 : da.toRat < 2 := by
    rw [toRat_of_finite hdaf, hdas, ite_eq_right (by decide)]
    have hm : da.mant < 2 ^ 53 := mant_lt da
    have hl : da.lsbExp = -52 := by unfold F64.lsbExp; rw [hdab]; decide
    rw [hl, show (2 : Rat) = ((2 ^ 53 : Nat) : Rat) * pw (-52) by
      rw [← pw_natCast 53, ← pw_add, show ((53 : Nat) : Int) + -52 = 1 by decide, pw_one]]
    exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hm) (pw_pos _)
  have hdb_ge1 : 1 ≤ db.toRat := by
    rw [toRat_of_finite hdbf, hdbs, ite_eq_right (by decide)]
    have hm : 2 ^ 52 ≤ db.mant := by unfold F64.mant; rw [hdbb]; simp
    have hl : db.lsbExp = -52 := by unfold F64.lsbExp; rw [hdbb]; decide
    rw [hl, show (1 : Rat) = ((2 ^ 52 : Nat) : Rat) * pw (-52) by
      rw [← pw_natCast 52, ← pw_add, show ((52 : Nat) : Int) + -52 = 0 by decide, pw_zero]]
    exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _))
  have hdb_lt2 : db.toRat < 2 := by
    rw [toRat_of_finite hdbf, hdbs, ite_eq_right (by decide)]
    have hm : db.mant < 2 ^ 53 := mant_lt db
    have hl : db.lsbExp = -52 := by unfold F64.lsbExp; rw [hdbb]; decide
    rw [hl, show (2 : Rat) = ((2 ^ 53 : Nat) : Rat) * pw (-52) by
      rw [← pw_natCast 53, ← pw_add, show ((53 : Nat) : Int) + -52 = 1 by decide, pw_one]]
    exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hm) (pw_pos _)
  -- Exact quotient of shifted floats is `da.toRat / db.toRat * pw k`.
  have hdiv_step : ∀ (num den : F64),
      num.isFinite = true → num.sign = false → den.isFinite = true → den.sign = false →
      num.toRat / den.toRat = da.toRat / db.toRat * pw k →
      (F64.div num den).isFinite = true ∧ (F64.div num den).sign = false ∧
      (1 - 4 * pw (-52)) * ((a.val : Rat) / (b.val : Rat)) ≤ (F64.div num den).toRat ∧
      (F64.div num den).toRat ≤ (1 + 4 * pw (-52)) * ((a.val : Rat) / (b.val : Rat)) := by
    intro num den hnf hns hdf hds hq_eq
    have hq_lo : pw (-1022) ≤ num.toRat / den.toRat := by
      rw [hq_eq]
      have h1 : pw (-1) ≤ da.toRat / db.toRat := by
        rw [Rat.div_def, show pw (-1) = 1 * (2 : Rat)⁻¹ by rw [Rat.one_mul, show (-1 : Int) = -((1 : Nat) : Int) from rfl, pw_neg, pw_natCast]; rfl]
        exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt (rat_inv_lt_of_lt (rat_lt_of_lt_of_le (by decide) hdb_ge1) hdb_lt2)) (by decide))
          (Rat.mul_le_mul_of_nonneg_right hda_ge1 (Rat.le_of_lt (rat_inv_pos (rat_lt_of_lt_of_le (by decide) hdb_ge1))))
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos k))
      rw [← pw_add] at h2
      exact Rat.le_trans (pw_le (by omega)) h2
    have hq_hi : num.toRat / den.toRat < overflowLimit := by
      rw [hq_eq]
      have h1 : da.toRat / db.toRat < 2 := by
        rw [Rat.div_def]
        have hdbi : (db.toRat)⁻¹ ≤ 1 := by
          rw [show (1 : Rat) = (1 : Rat)⁻¹ by decide +kernel]
          exact rat_inv_le_of_le (by decide) hdb_ge1
        have := Rat.mul_le_mul_of_nonneg_left hdbi (Rat.le_of_lt (rat_lt_of_lt_of_le (by decide) hda_ge1))
        rw [Rat.mul_one] at this; exact rat_lt_of_le_of_lt this hda_lt2
      have h2 := Rat.mul_lt_mul_of_pos_right h1 (pw_pos k)
      rw [← pw_one, ← pw_add] at h2
      exact rat_lt_trans h2 (rat_lt_of_le_of_lt (pw_le (by omega)) (pw_le_overflowLimit (e := 960) (by decide)))
    have hq_pos : 0 < num.toRat / den.toRat := rat_lt_of_lt_of_le (pw_pos (-1022)) hq_lo
    have hden_pos : 0 < den.toRat := by
      apply Classical.byContradiction; intro hle
      have hden0 : den.toRat = 0 := Rat.le_antisymm (Rat.not_lt.1 hle)
        (by rw [toRat_of_finite hdf, hds, ite_eq_right (by decide)]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _)))
      rw [hden0, Rat.div_def, Rat.inv_zero, Rat.mul_zero] at hq_pos; exact Rat.lt_irrefl hq_pos
    have hden_nz : den.isZero = false := by
      cases hc : den.isZero
      · rfl
      · rw [toRat_of_isZero hc] at hden_pos; exact False.elim (Rat.lt_irrefl hden_pos)
    rw [div_of_finite hnf hdf hden_nz, ite_eq_right (Rat.ne_of_gt hq_pos)]
    obtain ⟨hof, hos, hol, hoh⟩ := ofRat_rel_pos hq_lo hq_hi
    rw [hq_eq] at hol hoh
    -- Relate `da/db * pw k` to `a.val / b.val`:
    have ha_pos : (0 : Rat) < (a.val : Rat) := natCast_pos' (Nat.pos_of_ne_zero hanz)
    have hb_pos : (0 : Rat) < (b.val : Rat) := natCast_pos' (Nat.pos_of_ne_zero hbnz)
    have hea : 1 ≤ a.wds := List.length_pos_iff.2 ha.ne
    have heb : 1 ≤ b.wds := List.length_pos_iff.2 hb.ne
    have hpw_diff : pw ((32 * (a.wds - 1) + ka - 1 : Nat) : Int) * (pw ((32 * (b.wds - 1) + kb - 1 : Nat) : Int))⁻¹ = pw k := by
      rw [← pw_neg, ← pw_add]; congr 1; omega
    have hda_hi' : (a.val : Rat) ≤ (1 + pw (-52)) * (da.toRat * pw ((32 * (a.wds - 1) + ka - 1 : Nat) : Int)) := by
      have h1 : da.toRat + pw (-52) ≤ (1 + pw (-52)) * da.toRat := by
        rw [Rat.add_mul, Rat.one_mul]
        exact rat_add_le_add Rat.le_refl (by have := Rat.mul_le_mul_of_nonneg_left hda_ge1 (Rat.le_of_lt (pw_pos (-52))); rwa [Rat.mul_one] at this)
      exact Rat.le_trans (Rat.le_of_lt hda_hi) (by rw [← Rat.mul_assoc]; exact Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos _)))
    have hdb_hi' : (b.val : Rat) ≤ (1 + pw (-52)) * (db.toRat * pw ((32 * (b.wds - 1) + kb - 1 : Nat) : Int)) := by
      have h1 : db.toRat + pw (-52) ≤ (1 + pw (-52)) * db.toRat := by
        rw [Rat.add_mul, Rat.one_mul]
        exact rat_add_le_add Rat.le_refl (by have := Rat.mul_le_mul_of_nonneg_left hdb_ge1 (Rat.le_of_lt (pw_pos (-52))); rwa [Rat.mul_one] at this)
      exact Rat.le_trans (Rat.le_of_lt hdb_hi) (by rw [← Rat.mul_assoc]; exact Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos _)))
    have h1p52_pos : (0 : Rat) < 1 + pw (-52) := by
      have h1 : (1 : Rat) ≤ 1 + pw (-52) := by
        have := rat_add_le_add (Rat.le_refl (a := (1 : Rat))) (Rat.le_of_lt (pw_pos (-52))); rwa [Rat.add_zero] at this
      exact rat_lt_of_lt_of_le (by decide) h1
    have hq_lo_ab : (1 + pw (-52))⁻¹ * ((a.val : Rat) / (b.val : Rat)) ≤ da.toRat / db.toRat * pw k := by
      have hinv_b : (b.val : Rat)⁻¹ ≤ (db.toRat * pw ((32 * (b.wds - 1) + kb - 1 : Nat) : Int))⁻¹ :=
        rat_inv_le_of_le (Rat.mul_pos (rat_lt_of_lt_of_le (by decide) hdb_ge1) (pw_pos _)) hdb_lo
      have h1 : (a.val : Rat) * (b.val : Rat)⁻¹ ≤
          (1 + pw (-52)) * (da.toRat * pw ((32 * (a.wds - 1) + ka - 1 : Nat) : Int)) *
          (db.toRat * pw ((32 * (b.wds - 1) + kb - 1 : Nat) : Int))⁻¹ := by
        exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hda_hi' (Rat.le_of_lt (rat_inv_pos hb_pos)))
          (Rat.mul_le_mul_of_nonneg_left hinv_b (Rat.le_of_lt (Rat.mul_pos h1p52_pos (Rat.mul_pos (rat_lt_of_lt_of_le (by decide) hda_ge1) (pw_pos _)))))
      have h2 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt (rat_inv_pos h1p52_pos))
      have he : (1 + pw (-52))⁻¹ * ((1 + pw (-52)) * (da.toRat * pw ((32 * (a.wds - 1) + ka - 1 : Nat) : Int)) *
          (db.toRat * pw ((32 * (b.wds - 1) + kb - 1 : Nat) : Int))⁻¹) = da.toRat / db.toRat * pw k := by
        let ea : Int := ((32 * (a.wds - 1) + ka - 1 : Nat) : Int)
        let eb : Int := ((32 * (b.wds - 1) + kb - 1 : Nat) : Int)
        rw [rat_mul_inv, Rat.div_def, ← hpw_diff]
        have hne := Rat.ne_of_gt h1p52_pos
        calc (1 + pw (-52))⁻¹ * ((1 + pw (-52)) * (da.toRat * pw ea) * ((db.toRat)⁻¹ * (pw eb)⁻¹))
            = ((1 + pw (-52))⁻¹ * (1 + pw (-52))) * (da.toRat * (db.toRat)⁻¹ * (pw ea * (pw eb)⁻¹)) := by grind
          _ = da.toRat * (db.toRat)⁻¹ * (pw ea * (pw eb)⁻¹) := by rw [Rat.inv_mul_cancel _ hne, Rat.one_mul]
      rwa [← Rat.div_def, he] at h2
    have hq_hi_ab : da.toRat / db.toRat * pw k ≤ (1 + pw (-52)) * ((a.val : Rat) / (b.val : Rat)) := by
      have hinv_b : ((1 + pw (-52)) * (db.toRat * pw ((32 * (b.wds - 1) + kb - 1 : Nat) : Int)))⁻¹ ≤ (b.val : Rat)⁻¹ :=
        rat_inv_le_of_le hb_pos hdb_hi'
      have h1 : da.toRat * pw ((32 * (a.wds - 1) + ka - 1 : Nat) : Int) *
          ((1 + pw (-52)) * (db.toRat * pw ((32 * (b.wds - 1) + kb - 1 : Nat) : Int)))⁻¹ ≤ (a.val : Rat) * (b.val : Rat)⁻¹ :=
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hinv_b (Rat.le_of_lt (Rat.mul_pos (rat_lt_of_lt_of_le (by decide) hda_ge1) (pw_pos _))))
          (Rat.mul_le_mul_of_nonneg_right hda_lo (Rat.le_of_lt (rat_inv_pos hb_pos)))
      have h2 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt h1p52_pos)
      have he : (1 + pw (-52)) * (da.toRat * pw ((32 * (a.wds - 1) + ka - 1 : Nat) : Int) *
          ((1 + pw (-52)) * (db.toRat * pw ((32 * (b.wds - 1) + kb - 1 : Nat) : Int)))⁻¹) = da.toRat / db.toRat * pw k := by
        let ea : Int := ((32 * (a.wds - 1) + ka - 1 : Nat) : Int)
        let eb : Int := ((32 * (b.wds - 1) + kb - 1 : Nat) : Int)
        rw [rat_mul_inv, rat_mul_inv, Rat.div_def, ← hpw_diff]
        have hne := Rat.ne_of_gt h1p52_pos
        calc (1 + pw (-52)) * (da.toRat * pw ea * ((1 + pw (-52))⁻¹ * ((db.toRat)⁻¹ * (pw eb)⁻¹)))
            = ((1 + pw (-52)) * (1 + pw (-52))⁻¹) * (da.toRat * (db.toRat)⁻¹ * (pw ea * (pw eb)⁻¹)) := by grind
          _ = da.toRat * (db.toRat)⁻¹ * (pw ea * (pw eb)⁻¹) := by rw [Rat.mul_inv_cancel _ hne, Rat.one_mul]
      rwa [he, ← Rat.div_def] at h2
    have h53_le_52 : pw (-53) ≤ pw (-52) := pw_le (by decide)
    have hp52_le1 : pw (-52) ≤ 1 := by rw [← pw_zero]; exact pw_le (by decide)
    have hcoef_lo : 1 - 4 * pw (-52) ≤ (1 - pw (-53)) * (1 + pw (-52))⁻¹ := by
      have h1 : (1 - 4 * pw (-52)) * (1 + pw (-52)) ≤ 1 - pw (-53) := by
        have hp := Rat.le_of_lt (pw_pos (-52))
        have hsq : (0 : Rat) ≤ 4 * (pw (-52) * pw (-52)) := Rat.mul_nonneg (by decide) (Rat.mul_nonneg hp hp)
        grind
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (rat_inv_pos h1p52_pos))
      rwa [Rat.mul_assoc, Rat.mul_inv_cancel _ (Rat.ne_of_gt h1p52_pos), Rat.mul_one] at h2
    have hcoef_hi : (1 + pw (-53)) * (1 + pw (-52)) ≤ 1 + 4 * pw (-52) := by
      have hp := Rat.le_of_lt (pw_pos (-52))
      have hsq : pw (-52) * pw (-52) ≤ pw (-52) := by
        have := Rat.mul_le_mul_of_nonneg_left hp52_le1 hp; rwa [Rat.mul_one] at this
      grind
    have h1m53_nn : 0 ≤ 1 - pw (-53) := by
      have h := half_le_one_sub_pw53 (c := 1) (by decide); rw [Rat.one_mul] at h
      exact Rat.le_trans (by decide +kernel) h
    have h1p53_nn : 0 ≤ 1 + pw (-53) := rat_add_nonneg (by decide) (Rat.le_of_lt (pw_pos (-53)))
    have hab_pos : 0 < (a.val : Rat) / (b.val : Rat) := Rat.mul_pos ha_pos (rat_inv_pos hb_pos)
    rw [hq_eq] at hof hos ⊢
    refine ⟨hof, hos, ?_, ?_⟩
    · have ha' := Rat.mul_le_mul_of_nonneg_right hcoef_lo (Rat.le_of_lt hab_pos)
      rw [Rat.mul_assoc] at ha'
      exact Rat.le_trans ha' (Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hq_lo_ab h1m53_nn) hol)
    · have ha' := Rat.mul_le_mul_of_nonneg_right hcoef_hi (Rat.le_of_lt hab_pos)
      rw [Rat.mul_assoc] at ha'
      exact Rat.le_trans hoh (Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hq_hi_ab h1p53_nn) ha')
  have hrat_eq : (if 0 < (ka : Int) - kb + 32 * ((a.wds : Int) - b.wds) then
      F64.div (setWord0 da (word0 da + ((ka : Int) - kb + 32 * ((a.wds : Int) - b.wds)).toNat * Exp_msk1)) db
    else
      F64.div da (setWord0 db (word0 db + (-((ka : Int) - kb + 32 * ((a.wds : Int) - b.wds))).toNat * Exp_msk1))) =
    (if 0 < k then F64.div (setWord0 da (word0 da + k.toNat * Exp_msk1)) db
     else F64.div da (setWord0 db (word0 db + (-k).toNat * Exp_msk1))) := rfl
  rw [hrat_eq]
  by_cases hkpos : 0 < k
  · simp only [hkpos, ↓reduceIte]
    have hsh := setWord0_shift_exp (d := k) hdaf hdas (by omega) (by omega) (by omega)
    dsimp only at hsh
    have hw_mod : (word0 da + k.toNat * Exp_msk1) % 2 ^ 32 = word0 da + k.toNat * Exp_msk1 := by
      obtain ⟨hw0, _, hfh⟩ := word_parts da
      simp only [hdas, Bool.false_eq_true, ↓reduceIte, Nat.zero_add, hdab] at hw0
      have hE : Exp_msk1 = 2 ^ 20 := rfl
      apply Nat.mod_eq_of_lt; rw [hw0, hE]; omega
    have hsh_eq : (word0 da + if 0 ≤ k then k.toNat * Exp_msk1 else 2 ^ 32 - (-k).toNat * Exp_msk1) % 2 ^ 32 =
        word0 da + k.toNat * Exp_msk1 := by rw [ite_eq_left (by omega), hw_mod]
    rw [hsh_eq] at hsh
    exact hdiv_step _ db hsh.1 hsh.2.1 hdbf hdbs
      (by rw [hsh.2.2.2.2, Rat.div_def, Rat.mul_comm da.toRat, Rat.mul_assoc, Rat.mul_comm (pw k), ← Rat.div_def])
  · simp only [hkpos, ↓reduceIte]
    have hsh := setWord0_shift_exp (d := -k) hdbf hdbs (by omega) (by omega) (by omega)
    dsimp only at hsh
    have hw_mod : (word0 db + (-k).toNat * Exp_msk1) % 2 ^ 32 = word0 db + (-k).toNat * Exp_msk1 := by
      obtain ⟨hw0, _, hfh⟩ := word_parts db
      simp only [hdbs, Bool.false_eq_true, ↓reduceIte, Nat.zero_add, hdbb] at hw0
      have hE : Exp_msk1 = 2 ^ 20 := rfl
      apply Nat.mod_eq_of_lt; rw [hw0, hE]; omega
    have hsh_eq : (word0 db + if 0 ≤ -k then (-k).toNat * Exp_msk1 else 2 ^ 32 - (- -k).toNat * Exp_msk1) % 2 ^ 32 =
        word0 db + (-k).toNat * Exp_msk1 := by rw [ite_eq_left (by omega), hw_mod]
    rw [hsh_eq] at hsh
    exact hdiv_step da _ hdaf hdas hsh.1 hsh.2.1
      (by rw [hsh.2.2.2.2, Rat.div_def, rat_mul_inv, ← pw_neg, Int.neg_neg, ← Rat.mul_assoc, ← Rat.div_def])

end PyLean.Binary64
