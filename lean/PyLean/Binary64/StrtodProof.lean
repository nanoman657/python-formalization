import PyLean.Binary64.StrtodAdjust4

/-!
Complete proof of `StrtodCorrectlyRounded` (`strtod-correctly-rounded`).
Wires `StrtodScale`, `StrtodScaleDown`, `StrtodBig`, `StrtodLoop`,
`StrtodAdjust`, `StrtodAdjust2`, `StrtodAdjust3`, and `StrtodAdjust4`
into `strtodLoop_spec` and `strtodCorrectlyRounded_proven`.
-/

namespace PyLean.Binary64

open PyLean.Binary64 F64

/-! ## Isolated linear `Rat` helpers (no large `pw` in context) -/

private theorem rlp_le_mul_of_le {a b c d : Rat} (h1 : a ≤ b * d) (h2 : b ≤ c) (hd : 0 ≤ d) : a ≤ c * d :=
  Rat.le_trans h1 (Rat.mul_le_mul_of_nonneg_right h2 hd)

private theorem rlp_abs_bm_lt_ov {bm v h u : Rat}
    (h1 : bm + h * u - 64 * u ≤ v) (h2 : v < bm + h * u) (hu : 0 < u) (hh0 : 0 ≤ h) (hh : h ≤ 1) :
    Rat.abs (bm - v) ≤ 65 * u := by
  have hhu0 : 0 ≤ h * u := Rat.mul_nonneg hh0 (Rat.le_of_lt hu)
  have hhu : h * u ≤ u := by have := Rat.mul_le_mul_of_nonneg_right hh (Rat.le_of_lt hu); rwa [Rat.one_mul] at this
  unfold Rat.abs; split <;> grind

private theorem rlp_not_le_of_add64 {r v u m : Rat}
    (hr : r ≤ m * u) (h64 : Rat.abs (r - v) ≤ 64 * u) (hv : (2 * m + 1) * u ≤ v)
    (hm : 64 < m) (hu : 0 < u) : False := by
  have h1 : r + 64 * u < (2 * m + 1) * u := by
    have hlt : m + 64 < 2 * m + 1 := by grind
    have h2 := Rat.mul_lt_mul_of_pos_right hlt hu
    have h3 : r + 64 * u ≤ (m + 64) * u := by rw [Rat.add_mul]; grind
    exact rat_lt_of_le_of_lt h3 h2
  unfold Rat.abs at h64; split at h64 <;> grind

private theorem rlp_sub_le_of_abs {r v c : Rat} (h : Rat.abs (r - v) ≤ c) : v - r ≤ c := by
  unfold Rat.abs at h; split at h <;> grind

private theorem rlp_le_of_sub_pos {a b : Rat} (h : 0 < a - b) : b ≤ a := by grind

private theorem rlp_ub_of_sub_lt {v vt c : Rat} (h : v - vt < c * vt) : v ≤ (1 + c) * vt := by
  rw [Rat.add_mul, Rat.one_mul]; grind

private theorem rlp_le_one_add_mul {vt c : Rat} (hvt : 0 ≤ vt) (hc : 0 ≤ c) : vt ≤ (1 + c) * vt := by
  rw [Rat.add_mul, Rat.one_mul]
  have := Rat.mul_nonneg hc hvt
  grind

private theorem rlp_abs_le_of_rel {r v d : Rat}
    (hlo : (1 - d) * v ≤ r) (hhi : r ≤ (1 + d) * v) : Rat.abs (r - v) ≤ d * v := by
  rw [rat_sub_mul, Rat.one_mul] at hlo
  rw [Rat.add_mul, Rat.one_mul] at hhi
  unfold Rat.abs; split <;> grind

private theorem rlp_pow10_le_mul {a b c : Rat} (h1 : a ≤ b) (hc : 0 ≤ c) : a * c ≤ b * c :=
  Rat.mul_le_mul_of_nonneg_right h1 hc

private theorem rlp_lt_add_one {a : Rat} : a < a + 1 := by grind

private theorem rlp_le_trans_sub_pos {a b c : Rat} (h1 : a ≤ b) (h2 : 0 < c - b) : a ≤ c := by grind

/-! ## `InitClose` to `LoopRank` (normal) and overflow setup -/

theorem initClose_to_loopRank {rv : F64} {V_t : Rat} {scale : Nat}
    (hic : InitClose rv V_t scale) (hsg : SubGuard rv V_t scale) (hVt_lt_ov : V_t < overflowLimit) :
    LoopRank rv V_t scale 3 := by
  obtain ⟨hv, hne0, hclose⟩ := hic
  refine ⟨hv, hsg, fun _ => hne0, ?_⟩
  rw [ite_eq_right (by decide), ite_eq_right (by decide), ite_eq_right (by decide)]
  rcases hclose with h64 | ⟨rfl, rfl, hge⟩
  · exact rlp_le_mul_of_le h64 (by decide) (Rat.le_of_lt (sulp_pos_of_scaled hv))
  · rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one]
    have hsu : (sulp (mkWords Big0 Big1) 0).toRat = pw 971 := by
      rw [sulp_toRat_of_normal bigMax_ext.1 bigMax_ext.2.1 (by rw [bigMax_ext.2.2.1]; decide) (Or.inl rfl)]
      unfold F64.lsbExp; rw [bigMax_ext.2.2.1]; exact congrArg pw (by decide)
    rw [hsu]
    rw [overflowLimit_eq_bigMax_add] at hge hVt_lt_ov
    exact rlp_abs_bm_lt_ov hge hVt_lt_ov (pw_pos 971) (Rat.le_of_lt (pw_pos (-1))) (by decide +kernel)

theorem initClose_ovfl_setup {rv : F64} {V_t : Rat} {scale : Nat}
    (hic : InitClose rv V_t scale) (hlp : LoopPre V_t scale) (hVt_ov : overflowLimit ≤ V_t) :
    scale = 0 ∧ rv.bexp = 2046 ∧ (rv ≠ mkWords Big0 Big1 → V_t - rv.toRat ≤ 65 * pw 971) := by
  obtain ⟨hv, _, hclose⟩ := hic
  have hsc0 : scale = 0 := by
    rcases hv.2.2 with ⟨h, _⟩ | ⟨h, _⟩
    · exact h
    · exfalso
      have h1 := hlp.2.2 h
      have hlt : V_t * pw 106 < overflowLimit * pw 106 := by
        have hlt1 : pw (-590) < overflowLimit * pw 106 := by
          have h1' : pw (-590) < pw 1023 * pw 106 := by rw [← pw_add]; exact pw_lt (by decide)
          have hov : pw 1023 ≤ overflowLimit := by
            unfold overflowLimit
            have h2 : pw 53 ≤ ((2 ^ 54 - 1 : Nat) : Rat) := by
              rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
            have h3 := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt (pw_pos 970))
            rwa [← pw_add, show (53 : Int) + 970 = 1023 by decide] at h3
          exact rat_lt_of_lt_of_le h1' (Rat.mul_le_mul_of_nonneg_right hov (Rat.le_of_lt (pw_pos 106)))
        exact rat_lt_trans h1 hlt1
      exact Rat.not_le.2 hlt (Rat.mul_le_mul_of_nonneg_right hVt_ov (Rat.le_of_lt (pw_pos 106)))
  subst hsc0
  rcases hclose with h64 | ⟨_, rfl, _⟩
  · rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at h64
    have hbe108 : 108 ≤ rv.bexp := by rcases hv.2.2 with ⟨_, h⟩ | ⟨h, _⟩; exact h; omega
    have hsu : (sulp rv 0).toRat = pw rv.lsbExp :=
      sulp_toRat_of_normal hv.1 hv.2.1 (by omega) (Or.inl rfl)
    rw [hsu] at h64
    have hbe2046 : rv.bexp = 2046 := by
      have hlt2047 := bexp_lt_2047 hv.1
      apply Classical.byContradiction; intro hne
      have hle2045 : rv.bexp ≤ 2045 := by omega
      have hlsb_le : rv.lsbExp ≤ 970 := by unfold F64.lsbExp; omega
      have hrv_le : rv.toRat ≤ ((2 ^ 53 - 1 : Nat) : Rat) * pw 970 := by
        rw [toRat_of_finite hv.1, hv.2.1, ite_eq_right (by decide)]
        have hm := Nat.le_sub_one_of_lt (mant_lt rv)
        have hnn : (0 : Rat) ≤ ((2 ^ 53 - 1 : Nat) : Rat) := Rat.natCast_le_natCast.2 (Nat.zero_le _)
        exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hm) (Rat.le_of_lt (pw_pos _)))
          (Rat.mul_le_mul_of_nonneg_left (pw_le hlsb_le) hnn)
      have h64' : Rat.abs (rv.toRat - V_t) ≤ 64 * pw 970 :=
        Rat.le_trans h64 (Rat.mul_le_mul_of_nonneg_left (pw_le hlsb_le) (by decide))
      have hov_eq : overflowLimit = (2 * ((2 ^ 53 - 1 : Nat) : Rat) + 1) * pw 970 := by
        unfold overflowLimit
        exact congrArg (· * pw 970) (by decide +kernel)
      rw [hov_eq] at hVt_ov
      exact rlp_not_le_of_add64 hrv_le h64' hVt_ov (by decide +kernel) (pw_pos 970)
    have hlsb971 : rv.lsbExp = 971 := by unfold F64.lsbExp; rw [hbe2046]; decide
    rw [hlsb971] at h64
    exact ⟨rfl, hbe2046, fun _ => Rat.le_trans (rlp_sub_le_of_abs h64) (Rat.mul_le_mul_of_nonneg_right (by decide) (Rat.le_of_lt (pw_pos 971)))⟩
  · exact ⟨rfl, bigMax_ext.2.2.1, fun h => absurd rfl h⟩

/-! ## Loop induction: normal and overflow branches -/

theorem strtodLoop_normal_spec {bd0 : Bigint} {e : Int} {nd scale : Nat} {V V_t : Rat}
    (hlp : LoopPre V_t scale) (hVt_lt_ov : V_t < overflowLimit)
    (hbd0_n : Normal bd0) (hbd0_pos : 0 < bd0.val)
    (he_lo : -1023 ≤ e) (he_hi : e ≤ 1023)
    (hVt_eq : V_t = (bd0.val : Rat) * pow10Q e) :
    ∀ (fuel : Nat) (bcnd : Nat) (rv : F64) (r : Nat),
      r + 1 ≤ fuel → LoopRank rv V_t scale r →
      ((bcnd = nd ∧ V = V_t) ∨ (nd < bcnd ∧ 0 < V - V_t ∧ V - V_t < pw (-56) * V_t)) →
      StepDone scale nd V (strtodLoop bd0 e nd scale fuel bcnd rv) ∧
      (∀ rv' b', strtodLoop bd0 e nd scale fuel bcnd rv = .brk rv' b' → b' = bcnd ∨ b' = nd) := by
  intro fuel
  induction fuel with
  | zero => intro _ _ _ h; omega
  | succ fuel ih =>
    intro bcnd rv r hfuel hrank hmode
    have hbe_bnds := bexp_bounds_of_loopPre hrank.1 hlp (loopRank_err_le65 hrank)
    unfold strtodLoop
    have hbc_step := strtodStep_bcnd_eq bd0 e nd scale bcnd rv
    by_cases hle : Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ pw (-1) * (sulp rv scale).toRat
    · have hdone := strtodStep_le_zero_spec hrank.1 hlp hbe_bnds.2 hbe_bnds.1
        hbd0_n hbd0_pos he_lo he_hi hVt_eq hmode hle
      cases hst : strtodStep bd0 e nd scale bcnd rv with
      | cont rv' bcnd' => rw [hst] at hdone; exact False.elim hdone
      | brk rv' b' =>
        rw [hst] at hdone hbc_step
        refine ⟨hdone, fun _ _ heq => ?_⟩
        cases heq; exact hbc_step
      | exit ex =>
        rw [hst] at hdone
        exact ⟨hdone, fun _ _ heq => by cases heq⟩
    · have hgt : pw (-1) * (sulp rv scale).toRat < Rat.abs (rv.toRat - V_t * pw (scale : Int)) := Rat.not_le.1 hle
      obtain ⟨dsign, delta, bs, hbs_n, hdelta_n, hbs_pos, hratio, hdsign, hstep_eq⟩ :=
        strtodStep_gt_zero_spec hrank.1 hbd0_n hbd0_pos he_lo he_hi hVt_eq hgt
      have hadj := adjustStep_normal_spec hlp hVt_lt_ov hmode hrank hgt hbs_n hdelta_n hbs_pos hratio hdsign
      rw [hstep_eq] at hbc_step ⊢
      rcases hadj with hdone | ⟨rv', r', hr_lt, hrank', hcont⟩
      · cases hst : adjustStep rv scale nd bcnd dsign delta bs with
        | cont rv' bcnd' => rw [hst] at hdone; exact False.elim hdone
        | brk rv' b' =>
          rw [hst] at hdone hbc_step
          refine ⟨hdone, fun _ _ heq => ?_⟩
          cases heq; exact hbc_step
        | exit ex =>
          rw [hst] at hdone
          exact ⟨hdone, fun _ _ heq => by cases heq⟩
      · rw [hcont]; dsimp only
        exact ih bcnd rv' r' (by omega) hrank' hmode

theorem strtodLoop_ovfl_spec {bd0 : Bigint} {e : Int} {nd : Nat} {V V_t : Rat}
    (hVt_ov : overflowLimit ≤ V_t) (hVt_hi : V_t < pw 1200)
    (hbd0_n : Normal bd0) (hbd0_pos : 0 < bd0.val)
    (he_lo : -1023 ≤ e) (he_hi : e ≤ 1023)
    (hVt_eq : V_t = (bd0.val : Rat) * pow10Q e)
    {fuel bcnd : Nat} {rv : F64}
    (hfuel : 2 ≤ fuel) (hf : rv.isFinite = true) (hs : rv.sign = false) (hbe : rv.bexp = 2046)
    (hE_le : rv ≠ mkWords Big0 Big1 → V_t - rv.toRat ≤ 65 * pw 971)
    (hmode : (bcnd = nd ∧ V = V_t) ∨ (nd < bcnd ∧ 0 < V - V_t ∧ V - V_t < pw (-56) * V_t)) :
    StepDone 0 nd V (strtodLoop bd0 e nd 0 fuel bcnd rv) ∧
    (∀ rv' b', strtodLoop bd0 e nd 0 fuel bcnd rv = .brk rv' b' → b' = bcnd ∨ b' = nd) := by
  have hV_ov : overflowLimit ≤ V := by
    rcases hmode with ⟨_, rfl⟩ | ⟨_, hpos, _⟩
    · exact hVt_ov
    · exact rlp_le_trans_sub_pos hVt_ov hpos
  have hlp : LoopPre V_t 0 := by
    refine ⟨rat_lt_of_lt_of_le overflowLimit_pos hVt_ov, fun _ => ?_, fun h => by omega⟩
    have h1 : pw (-850) ≤ pw 1023 := pw_le (by decide)
    have h2 : pw 1023 ≤ overflowLimit := by
      unfold overflowLimit
      have h3 : pw 53 ≤ ((2 ^ 54 - 1 : Nat) : Rat) := by
        rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
      have h4 := Rat.mul_le_mul_of_nonneg_right h3 (Rat.le_of_lt (pw_pos 970))
      rwa [← pw_add, show (53 : Int) + 970 = 1023 by decide] at h4
    exact Rat.le_trans (Rat.le_trans h1 h2) hVt_ov
  have hone_step : ∀ (x : F64), x.isFinite = true → x.sign = false → x.bexp = 2046 →
      (x ≠ mkWords Big0 Big1 → V_t - x.toRat ≤ 65 * pw 971) →
      (StepDone 0 nd V (strtodStep bd0 e nd 0 bcnd x) ∧
        (∀ rv' b', strtodStep bd0 e nd 0 bcnd x = .brk rv' b' → b' = bcnd ∨ b' = nd)) ∨
      (x ≠ mkWords Big0 Big1 ∧ strtodStep bd0 e nd 0 bcnd x = .cont (mkWords Big0 Big1) bcnd) := by
    intro x hxf hxs hxbe hxE
    have hxv : ScaledValid x 0 := ⟨hxf, hxs, Or.inl ⟨rfl, by omega⟩⟩
    have hbc_step := strtodStep_bcnd_eq bd0 e nd 0 bcnd x
    by_cases hle : Rat.abs (x.toRat - V_t * pw ((0 : Nat) : Int)) ≤ pw (-1) * (sulp x 0).toRat
    · left
      have hdone := strtodStep_le_zero_spec hxv hlp (fun h => by omega) (fun _ => by omega)
        hbd0_n hbd0_pos he_lo he_hi hVt_eq hmode hle
      exact ⟨hdone, fun rv' b' heq => by rw [heq] at hbc_step; exact hbc_step⟩
    · have hgt : pw (-1) * (sulp x 0).toRat < Rat.abs (x.toRat - V_t * pw ((0 : Nat) : Int)) := Rat.not_le.1 hle
      obtain ⟨dsign, delta, bs, hbs_n, hdelta_n, hbs_pos, hratio, hdsign, hstep_eq⟩ :=
        strtodStep_gt_zero_spec hxv hbd0_n hbd0_pos he_lo he_hi hVt_eq hgt
      rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one] at hgt hratio hdsign
      have hov := adjustStep_ovfl_spec (nd := nd) (bcnd := bcnd) hxf hxs hxbe hVt_ov hVt_hi hxE hgt hbs_n hdelta_n hbs_pos hratio hdsign
      by_cases hbm : x = mkWords Big0 Big1
      · left
        rw [ite_eq_left hbm] at hov
        rw [hstep_eq, hov]
        exact ⟨hV_ov, fun _ _ heq => by cases heq⟩
      · right
        rw [ite_eq_right hbm] at hov
        exact ⟨hbm, by rw [hstep_eq, hov]⟩
  obtain ⟨f1, rfl⟩ : ∃ f1, fuel = f1 + 1 := ⟨fuel - 1, by omega⟩
  obtain ⟨f2, rfl⟩ : ∃ f2, f1 = f2 + 1 := ⟨f1 - 1, by omega⟩
  unfold strtodLoop
  rcases hone_step rv hf hs hbe hE_le with ⟨hdone, hbc⟩ | ⟨_, hcont⟩
  · cases hst : strtodStep bd0 e nd 0 bcnd rv with
    | cont rv' bcnd' => rw [hst] at hdone; exact False.elim hdone
    | brk rv' b' => rw [hst] at hdone; exact ⟨hdone, fun _ _ heq => by cases heq; exact hbc _ _ hst⟩
    | exit ex => rw [hst] at hdone; exact ⟨hdone, fun _ _ heq => by cases heq⟩
  · rw [hcont]; dsimp only
    unfold strtodLoop
    rcases hone_step (mkWords Big0 Big1) bigMax_ext.1 bigMax_ext.2.1 bigMax_ext.2.2.1 (fun h => absurd rfl h) with
      ⟨hdone, hbc⟩ | ⟨hne, _⟩
    · cases hst : strtodStep bd0 e nd 0 bcnd (mkWords Big0 Big1) with
      | cont rv' bcnd' => rw [hst] at hdone; exact False.elim hdone
      | brk rv' b' => rw [hst] at hdone; exact ⟨hdone, fun _ _ heq => by cases heq; exact hbc _ _ hst⟩
      | exit ex => rw [hst] at hdone; exact ⟨hdone, fun _ _ heq => by cases heq⟩
    · exact absurd rfl hne

/-! ## Helper for `e1 = 0` initial state -/

private theorem e1_zero_init {dig : Nat → Nat} {nd : Nat} {rv1 : F64} {V_t : Rat}
    (hdig : ∀ i < nd, dig i ≤ 9) (h16 : 16 ≤ nd) (h0 : 1 ≤ dig 0)
    (hrv1_def : let (y, z) := firstDigits dig nd; let k := min nd 16;
      rv1 = if 9 < k then F64.add (F64.mul (tens (k - 9)) (ofInt y)) (ofInt z) else ofInt y)
    (hV_lo : (decFold dig (min nd 16) : Rat) * pow10Q 0 ≤ V_t)
    (hV_hi : V_t < ((decFold dig (min nd 16) + 1 : Nat) : Rat) * pow10Q 0)
    (hV_eq_le16 : nd ≤ 16 → V_t = (decFold dig (min nd 16) : Rat) * pow10Q 0) :
    InitClose rv1 V_t 0 ∧ LoopPre V_t 0 ∧ SubGuard rv1 V_t 0 ∧ V_t < overflowLimit := by
  have hrel := firstDigits_rv1_rel_Vt hdig (by omega) h0 hrv1_def hV_lo hV_hi hV_eq_le16
  rw [pow10Q_zero, Rat.div_def, show (1 : Rat)⁻¹ = 1 by decide +kernel, Rat.mul_one] at hrel
  rw [pow10Q_zero, Rat.mul_one] at hV_lo hV_hi
  have hk16 : min nd 16 = 16 := by omega
  have hnk_ge : 10 ^ 15 ≤ decFold dig (min nd 16) := by
    rw [hk16]; exact decFold_ge_pow10 (by decide : 0 < 16) h0
  have hnk_lt : decFold dig (min nd 16) < 10 ^ 16 := by
    rw [hk16]; exact decFold_lt (fun i hi => hdig i (by omega))
  have hVt_lo : ((10 ^ 15 : Nat) : Rat) ≤ V_t :=
    Rat.le_trans (Rat.natCast_le_natCast.2 hnk_ge) hV_lo
  have hVt_hi : V_t ≤ ((10 ^ 16 : Nat) : Rat) :=
    Rat.le_trans (Rat.le_of_lt hV_hi) (Rat.natCast_le_natCast.2 (Nat.succ_le_of_lt hnk_lt))
  have hVt_pos : 0 < V_t := rat_lt_of_lt_of_le (by decide +kernel) hVt_lo
  have hVt_ov : V_t < overflowLimit := by
    have h1 : ((10 ^ 16 : Nat) : Rat) < pw 54 := by
      rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
    exact rat_lt_trans (rat_lt_of_le_of_lt hVt_hi h1) (pw_le_overflowLimit (by decide))
  have hrv1_ge : pw 48 ≤ rv1.toRat := by
    have h1 : pw 48 ≤ (1 - 12 * pw (-53)) * ((10 ^ 15 : Nat) : Rat) := by
      have h12 : 12 * pw (-53) ≤ pw (-1) := by
        have : (12 : Rat) ≤ pw 52 := by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
        have h := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt (pw_pos (-53)))
        rwa [← pw_add, show (52 : Int) + -53 = -1 by decide] at h
      have hsub : pw (-1) ≤ 1 - 12 * pw (-53) := by
        have hhalf : (1 : Rat) - pw (-1) = pw (-1) := by decide +kernel
        rw [← hhalf]; exact rat_sub_le_sub_left h12
      have h2 : pw 48 ≤ pw (-1) * ((10 ^ 15 : Nat) : Rat) := by
        have h2' : pw 49 ≤ ((10 ^ 15 : Nat) : Rat) := by
          rw [show (49 : Int) = ((49 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
        have h3 := Rat.mul_le_mul_of_nonneg_left h2' (Rat.le_of_lt (pw_pos (-1)))
        rwa [← pw_add, show (-1 : Int) + 49 = 48 by decide] at h3
      exact Rat.le_trans h2 (Rat.mul_le_mul_of_nonneg_right hsub (by decide +kernel))
    have hnn : 0 ≤ 1 - 12 * pw (-53) := by
      have : 12 * pw (-53) ≤ 1 := by
        have h : (12 : Rat) ≤ pw 53 := by rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
        have h' := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (pw_pos (-53)))
        rwa [← pw_add, show (53 : Int) + -53 = 0 by decide, pw_zero] at h'
      exact rat_sub_nonneg this
    exact Rat.le_trans h1 (Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hVt_lo hnn) hrel.2.2.1)
  have hbe_ge : 1071 ≤ rv1.bexp := by
    apply Classical.byContradiction; intro hlt
    have h1 := toRat_lt_of_bexp_le (b := 1070) hrel.1 hrel.2.1 (by omega)
    rw [show ((1070 : Nat) : Int) - 1022 = 48 by decide] at h1
    exact Rat.not_le.2 h1 hrv1_ge
  have hsv : ScaledValid rv1 0 := ⟨hrel.1, hrel.2.1, Or.inl ⟨rfl, by omega⟩⟩
  have hne0 : rv1 ≠ d0 := by
    intro h0
    have : rv1.bexp = 0 := by rw [h0]; decide
    omega
  have hclose := rel_err_to_sulp hrel.1 hrel.2.1 (by omega) (Or.inl rfl) (c := 12) (by decide) (by decide)
    (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one]; exact hVt_pos)
    (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one]; exact hrel.2.2.1)
    (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one]; exact hrel.2.2.2)
  have hlp : LoopPre V_t 0 := ⟨hVt_pos, fun _ => Rat.le_trans (pw_le (by decide : (-850 : Int) ≤ 0)) (Rat.le_trans (by rw [pw_zero]; decide +kernel) hVt_lo), fun h => by omega⟩
  have hsg : SubGuard rv1 V_t 0 := fun h => by omega
  exact ⟨⟨hsv, hne0, Or.inl hclose⟩, hlp, hsg, hVt_ov⟩

/-! ## Main Theorem: `strtodCorrectlyRounded_proven` -/

private theorem pow10_335_lt_pw1200 : ((10 ^ 16 : Nat) : Rat) * pow10Q 319 < pw 1200 := by
  have h1 : (10 : Nat) ^ 335 ≤ (10 ^ 3) ^ 112 := by
    rw [← Nat.pow_mul]; exact Nat.pow_le_pow_right (by decide : 0 < 10) (by decide : 335 ≤ 3 * 112)
  have h2 : ((10 : Nat) ^ 3) ^ 112 ≤ (2 ^ 10) ^ 112 := Nat.pow_le_pow_left (by decide : 10 ^ 3 ≤ 2 ^ 10) 112
  have h3 : ((2 : Nat) ^ 10) ^ 112 < 2 ^ 1200 := by
    rw [← Nat.pow_mul]; exact Nat.pow_lt_pow_right (by decide : 1 < 2) (by decide : 10 * 112 < 1200)
  have hlt : (10 : Nat) ^ 335 < 2 ^ 1200 := Nat.lt_of_le_of_lt (Nat.le_trans h1 h2) h3
  rw [← pow10Q_natCast 16, ← pow10Q_add, show ((16 : Nat) : Int) + 319 = ((335 : Nat) : Int) by decide,
    pow10Q_natCast, show (1200 : Int) = ((1200 : Nat) : Int) from rfl, pw_natCast]
  exact Rat.natCast_lt_natCast.2 hlt

theorem strtodCorrectlyRounded_proven : StrtodCorrectlyRounded := by
  intro s start p hparse
  obtain ⟨hp_le, hp_dig, hp_nz⟩ := strtodParse_spec hparse
  unfold strtodAbs
  by_cases hnd0 : p.nd = 0
  · have hbeq : (p.nd == 0) = true := beq_iff_eq.2 hnd0
    rw [ite_eq_left hbeq]; dsimp only [Option.map]
    have hpv0 : parsedValue s p = 0 := by
      rw [parsedValue_eq_pow10Q, hnd0, decFold_zero, show ((0 : Nat) : Rat) = 0 from rfl, Rat.zero_mul]
    rw [hpv0, show ofRat 0 = d0 by decide +kernel]
  · have hbeq : (p.nd == 0) = false := beq_eq_false_iff_ne.2 hnd0
    rw [ite_eq_right (by rw [hbeq]; decide)]
    have hp_pos : 0 < p.nd := by omega
    have hp0_ne : sigChar s p.s0 p.nd0 0 ≠ 48 := hp_nz hp_pos
    obtain ⟨hsz_ge1, hsz_le, hsz_last, _⟩ := stripZeros_spec s p.s0 p.nd0 p.nd hp_pos hp0_ne
    have hV_eq := stripZeros_value_eq hp_pos hp0_ne
    dsimp only at hV_eq ⊢
    let nd := stripZeros s p.s0 p.nd0 p.nd
    let e := p.e + ((p.nd : Int) - nd)
    let nd0 : Int := if (nd : Int) < p.nd0 then nd else p.nd0
    let dig := sigDig s p.s0 nd0
    let V : Rat := (decFold dig nd : Rat) * pow10Q e
    have hV_parsed : V = parsedValue s p := hV_eq
    have hnd_ge1 : 1 ≤ nd := hsz_ge1
    have hnd_le : nd ≤ p.nd := hsz_le
    have hdig_char : ∀ i < nd, isDigit (sigChar s p.s0 nd0 i) = true := fun i hi => by
      rw [sigChar_trunc_eq hi]; exact hp_dig i (by omega)
    have hdig0_ne : sigChar s p.s0 nd0 0 ≠ 48 := by
      rw [sigChar_trunc_eq (by omega)]; exact hp0_ne
    have hdig_last_ne : sigChar s p.s0 nd0 (nd - 1) ≠ 48 := by
      rw [sigChar_trunc_eq (by omega)]; exact hsz_last
    have hdig_le : ∀ i < nd, dig i ≤ 9 := fun i hi => sigDig_le_nine (hdig_char i hi)
    have hdig0_ge1 : 1 ≤ dig 0 := sigDig_pos_of_ne48 (hdig_char 0 (by omega)) hdig0_ne
    have hdig_last_ge1 : 1 ≤ dig (nd - 1) := sigDig_pos_of_ne48 (hdig_char (nd - 1) (by omega)) hdig_last_ne
    let k := min nd 16
    let rv1 : F64 := if 9 < k then F64.add (F64.mul (tens (k - 9)) (ofInt (firstDigits dig nd).1))
        (ofInt (firstDigits dig nd).2) else ofInt (firstDigits dig nd).1
    have hrv1_eq : (let (y, z) := firstDigits dig nd; let k := min nd 16;
        if 9 < k then F64.add (F64.mul (tens (k - 9)) (ofInt y)) (ofInt z) else ofInt y) = rv1 := rfl
    -- Split on `strtodFast rv1 nd e`:
    cases hfast : strtodFast rv1 nd e with
    | some r =>
      dsimp only [Option.map]
      have hnd15 : nd ≤ 15 := by
        apply Classical.byContradiction; intro hgt
        unfold strtodFast at hfast; rw [ite_eq_right hgt] at hfast; cases hfast
      have hex := firstDigits_rv1_exact hdig_le hnd15
      dsimp only at hex
      have hn_pos : 0 < decFold dig nd := by
        have h1 := decFold_ge_pow10 hnd_ge1 hdig0_ge1
        have h2 := Nat.pow_pos (by decide : 0 < 10) (n := nd - 1)
        omega
      have hn_lt : decFold dig nd < 10 ^ nd := decFold_lt hdig_le
      have hr_eq := strtodFast_spec hn_pos hn_lt hnd15 hex.1 hfast
      rw [← hV_parsed, hr_eq]
    | none =>
      dsimp only
      let e1 : Int := e + ((nd : Int) - k)
      -- Establish the truncated representation `(ndT, nd0T, eT, yT, digT, V_t)` BEFORE matching `scaled`!
      let ndT : Nat := if STRTOD_DIGLIM < nd then stripZeros s p.s0 nd0 18 else nd
      let nd0T : Int := if STRTOD_DIGLIM < nd then (if (ndT : Int) < nd0 then ndT else nd0) else nd0
      let eT : Int := if STRTOD_DIGLIM < nd then e + ((nd : Int) - ndT) else e
      let yT : Nat := if STRTOD_DIGLIM < nd then
        (if ndT < 9 then (List.range ndT).foldl (fun acc i => 10 * acc + sigDig s p.s0 nd0T i) 0 else (firstDigits dig nd).1)
        else (firstDigits dig nd).1
      let digT := sigDig s p.s0 nd0T
      let V_t : Rat := (decFold digT ndT : Rat) * pow10Q eT
      -- Unified truncation properties for BOTH `nd ≤ 40` and `40 < nd`:
      have htrunc : 1 ≤ ndT ∧ ndT ≤ 40 ∧ (eT + (ndT : Int) = e + (nd : Int)) ∧
          (∀ i < ndT, digT i ≤ 9) ∧ 1 ≤ digT 0 ∧ yT = decFold digT (min ndT 9) ∧
          ((nd = ndT ∧ V = V_t) ∨ (ndT < nd ∧ 0 < V - V_t ∧ V - V_t < pw (-56) * V_t)) ∧
          (decFold dig (min nd 16) : Rat) * pow10Q e1 ≤ V_t ∧
          V_t < ((decFold dig (min nd 16) + 1 : Nat) : Rat) * pow10Q e1 ∧
          (nd ≤ 16 → V_t = (decFold dig (min nd 16) : Rat) * pow10Q e1) := by
        by_cases hgt40 : STRTOD_DIGLIM < nd
        · have ht := trunc18_spec hdig_char hdig0_ne hdig_last_ne hgt40 (e := e)
          dsimp only at ht
          have hndT_eq : ndT = stripZeros s p.s0 nd0 18 := ite_eq_left hgt40
          have hnd0T_eq : nd0T = if (ndT : Int) < nd0 then (ndT : Int) else nd0 := ite_eq_left hgt40
          have heT_eq : eT = e + ((nd : Int) - ndT) := ite_eq_left hgt40
          have hyT_eq : yT = decFold digT (min ndT 9) := by
            dsimp only [yT]; rw [ite_eq_left hgt40]
            by_cases hlt9 : ndT < 9
            · rw [ite_eq_left hlt9, show min ndT 9 = ndT by omega]; rfl
            · rw [ite_eq_right hlt9, show min ndT 9 = 9 by omega, firstDigits_eq dig nd,
                show min nd 9 = 9 by omega]; dsimp only
              exact decFold_congr fun i hi => by
                dsimp only [dig, digT]; rw [hnd0T_eq]
                exact (sigDig_trunc_eq (s := s) (s0 := p.s0) (nd0 := nd0) (ndT := ndT) (by omega)).symm
          have hVt_eq' : V_t = (decFold (sigDig s p.s0 (if ((stripZeros s p.s0 nd0 18 : Nat) : Int) < nd0 then stripZeros s p.s0 nd0 18 else nd0)) (stripZeros s p.s0 nd0 18) : Rat) * pow10Q (e + ((nd : Int) - stripZeros s p.s0 nd0 18)) := by
            dsimp only [V_t, digT]; rw [hnd0T_eq, heT_eq, hndT_eq]
          refine ⟨by omega, by omega, by omega,
            fun i hi => by dsimp only [digT]; rw [hnd0T_eq, hndT_eq]; exact ht.2.2.2.1 i (by omega),
            by dsimp only [digT]; rw [hnd0T_eq, hndT_eq]; exact ht.2.2.2.2.1,
            hyT_eq,
            Or.inr ⟨by omega, by rw [hVt_eq']; exact ht.2.2.2.2.2.2.1, by rw [hVt_eq']; exact ht.2.2.2.2.2.2.2.1⟩,
            by rw [hVt_eq']; exact ht.2.2.2.2.2.2.2.2.1,
            by rw [hVt_eq']; exact ht.2.2.2.2.2.2.2.2.2,
            fun h => by have : 40 < nd := hgt40; omega⟩
        · have hnd_le40 : nd ≤ 40 := by have : ¬(40 < nd) := hgt40; omega
          have hndT_eq : ndT = nd := ite_eq_right hgt40
          have hnd0T_eq : nd0T = nd0 := ite_eq_right hgt40
          have heT_eq : eT = e := ite_eq_right hgt40
          have hdigT_eq : digT = dig := by dsimp only [digT, dig]; rw [hnd0T_eq]
          have hVt_eq_V : V_t = V := by dsimp only [V_t, V]; rw [hdigT_eq, hndT_eq, heT_eq]
          have hyT_eq : yT = decFold digT (min ndT 9) := by
            dsimp only [yT]; rw [ite_eq_right hgt40, hdigT_eq, hndT_eq, firstDigits_eq dig nd]
          have hsplit : decFold dig nd = decFold dig k * 10 ^ (nd - k) +
              (List.range (nd - k)).foldl (fun acc i => 10 * acc + dig (k + i)) 0 := by
            have hsp := decFold_split dig k (nd - k)
            rwa [show k + (nd - k) = nd by omega] at hsp
          have htail_lt : (List.range (nd - k)).foldl (fun acc i => 10 * acc + dig (k + i)) 0 < 10 ^ (nd - k) :=
            decFold_lt (dig := fun i => dig (k + i)) (n := nd - k) (fun i hi => hdig_le (k + i) (by omega))
          have hV_lo' : (decFold dig k : Rat) * pow10Q e1 ≤ V := by
            dsimp only [V, e1]
            have hpow : pow10Q (e + ((nd : Int) - k)) = ((10 ^ (nd - k) : Nat) : Rat) * pow10Q e := by
              rw [← pow10Q_natCast, ← pow10Q_add]; congr 1; omega
            rw [hpow, ← Rat.mul_assoc, ← Rat.natCast_mul]
            exact rlp_pow10_le_mul (Rat.natCast_le_natCast.2 (by omega)) (Rat.le_of_lt (pow10Q_pos e))
          have hV_hi' : V < ((decFold dig k + 1 : Nat) : Rat) * pow10Q e1 := by
            dsimp only [V, e1]
            have hpow : pow10Q (e + ((nd : Int) - k)) = ((10 ^ (nd - k) : Nat) : Rat) * pow10Q e := by
              rw [← pow10Q_natCast, ← pow10Q_add]; congr 1; omega
            rw [hpow, ← Rat.mul_assoc, ← Rat.natCast_mul]
            have hlt_n : decFold dig nd < (decFold dig k + 1) * 10 ^ (nd - k) := by
              rw [Nat.add_mul, Nat.one_mul]; omega
            exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlt_n) (pow10Q_pos e)
          have hV_le16 : nd ≤ 16 → V = (decFold dig k : Rat) * pow10Q e1 := by
            intro hle16
            have hk_eq : k = nd := by omega
            have he1_eq : e1 = e := by dsimp only [e1]; omega
            dsimp only [V]; rw [hk_eq, he1_eq]
          refine ⟨by omega, by rw [hndT_eq]; exact hnd_le40, by omega, fun i hi => by rw [hdigT_eq]; exact hdig_le i (by omega),
            by rw [hdigT_eq]; exact hdig0_ge1, hyT_eq, Or.inl ⟨hndT_eq.symm, hVt_eq_V.symm⟩,
            by rw [hVt_eq_V]; exact hV_lo', by rw [hVt_eq_V]; exact hV_hi',
            fun h => by rw [hVt_eq_V]; exact hV_le16 h⟩
      obtain ⟨hndT_ge1, hndT_le40, heT_sum, hdigT_le, hdigT0_ge1, hyT_eq, hmode, hVt_lo_nk, hVt_hi_nk, hVt_eq_le16⟩ := htrunc
      have hnk_ge1 : 1 ≤ decFold dig k :=
        Nat.le_trans (Nat.one_le_pow _ _ (by decide)) (decFold_ge_pow10 (by omega) hdig0_ge1)
      have hnk_lt16 : decFold dig k < 10 ^ 16 :=
        Nat.lt_of_lt_of_le (decFold_lt (fun i hi => hdig_le i (by omega))) (Nat.pow_le_pow_right (by decide) (by omega))
      have hVt_lo_p10 : pow10Q e1 ≤ V_t := by
        have h1 : (1 : Rat) * pow10Q e1 ≤ (decFold dig k : Rat) * pow10Q e1 :=
          Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 hnk_ge1) (Rat.le_of_lt (pow10Q_pos e1))
        rw [Rat.one_mul] at h1; exact Rat.le_trans h1 hVt_lo_nk
      have hVt_hi_p10 : V_t ≤ ((10 ^ 16 : Nat) : Rat) * pow10Q e1 :=
        Rat.le_trans (Rat.le_of_lt hVt_hi_nk)
          (Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (Nat.succ_le_of_lt hnk_lt16)) (Rat.le_of_lt (pow10Q_pos e1)))
      have hVt_pos : 0 < V_t := rat_lt_of_lt_of_le (pow10Q_pos e1) hVt_lo_p10
      have hVt_le_V : V_t ≤ V := by
        rcases hmode with ⟨_, heq⟩ | ⟨_, hpos, _⟩
        · rw [heq]; exact Rat.le_refl
        · exact rlp_le_of_sub_pos hpos
      have hV_nn : 0 ≤ V := Rat.le_trans (Rat.le_of_lt hVt_pos) hVt_le_V
      have hV_ub : V ≤ (1 + pw (-56)) * V_t := by
        rcases hmode with ⟨_, heq⟩ | ⟨_, _, hlt⟩
        · rw [heq]; exact rlp_le_one_add_mul (Rat.le_of_lt hVt_pos) (Rat.le_of_lt (pw_pos (-56)))
        · exact rlp_ub_of_sub_lt hlt
      have hrel := firstDigits_rv1_rel_Vt hdig_le hnd_ge1 hdig0_ge1 (hrv1_eq.symm) hVt_lo_nk hVt_hi_nk hVt_eq_le16
      -- Extract the unified result of `scaled`:
      let scaled : Except StrtodExit (F64 × Nat) :=
        if 0 < e1 then do return (← scaleUp rv1 e1.toNat, 0)
        else if e1 < 0 then scaleDown rv1 (-e1).toNat
        else .ok (rv1, 0)
      have hscaled_spec : match scaled with
          | .error .ovfl => overflowLimit ≤ V
          | .error .undfl => ofRat V = d0
          | .error (.ret _) => False
          | .ok (rv2, scale) =>
              InitClose rv2 V_t scale ∧ LoopPre V_t scale ∧ SubGuard rv2 V_t scale ∧
              -1023 ≤ eT ∧ eT ≤ 1023 ∧ -1023 ≤ (nd : Int) + e ∧ (nd : Int) + e ≤ 1023 ∧
              (overflowLimit ≤ V_t → V_t < pw 1200) := by
        dsimp only [scaled]
        by_cases hpos1 : 0 < e1
        · rw [ite_eq_left hpos1]
          have he1_eq : (e1.toNat : Int) = e1 := by omega
          have hsu := scaleUp_spec (e1 := e1.toNat) (by omega) hrel.1 hrel.2.1
            (by rw [he1_eq]; exact hVt_lo_p10) (by rw [he1_eq]; exact hVt_hi_p10)
            (by rw [he1_eq]; exact hrel.2.2.1) (by rw [he1_eq]; exact hrel.2.2.2)
          cases hsc : scaleUp rv1 e1.toNat with
          | error ex =>
            rw [hsc] at hsu
            simp only [Except.bind, bind]
            cases ex with
            | ovfl => exact Rat.le_trans hsu hVt_le_V
            | undfl => exact False.elim hsu
            | ret r => exact False.elim hsu
          | ok rv2 =>
            rw [hsc] at hsu
            simp only [Except.bind, bind, pure, Except.pure]
            obtain ⟨hic, he1_le⟩ := hsu
            have hlp0 : LoopPre V_t 0 := by
              refine ⟨hVt_pos, fun _ => Rat.le_trans (pw_le (by decide : (-850 : Int) ≤ 0)) ?_, fun h => by omega⟩
              rw [pw_zero]; exact Rat.le_trans (by rw [← pow10Q_zero]; exact pow10Q_le (by omega)) hVt_lo_p10
            have hVt_lt1200 : V_t < pw 1200 := by
              have hle319 : pow10Q e1 ≤ pow10Q 319 := pow10Q_le (by omega)
              have h1 := Rat.le_trans hVt_hi_p10 (Rat.mul_le_mul_of_nonneg_left hle319 (Rat.natCast_le_natCast.2 (Nat.zero_le _)))
              exact rat_lt_of_le_of_lt h1 pow10_335_lt_pw1200
            exact ⟨hic, hlp0, fun h => by omega, by omega, by omega, by omega, by omega, fun _ => hVt_lt1200⟩
        · rw [ite_eq_right hpos1]
          by_cases hneg1 : e1 < 0
          · rw [ite_eq_left hneg1]
            have he0_eq : -((-e1).toNat : Int) = e1 := by omega
            have hsd_s := scaleDown_spec (e0 := (-e1).toNat) (by omega) hrel.1 hrel.2.1
              (by rw [he0_eq]; exact hVt_lo_p10) (by rw [he0_eq]; exact hVt_hi_p10)
              hV_ub hV_nn (by rw [he0_eq]; exact hrel.2.2.1) (by rw [he0_eq]; exact hrel.2.2.2)
            cases hsc : scaleDown rv1 (-e1).toNat with
            | error ex =>
              rw [hsc] at hsd_s
              cases ex with
              | ovfl => exact False.elim hsd_s
              | undfl => exact hsd_s
              | ret r => exact False.elim hsd_s
            | ok res =>
              obtain ⟨rv2, scale⟩ := res
              obtain ⟨hic, he0_le, hlp, hsg⟩ := scaleDown_loopPre_and_subGuard (e0 := (-e1).toNat)
                (by omega) hnd_ge1 hdig_le hdig0_ge1 hrv1_eq.symm
                (by rw [he0_eq]; exact hVt_lo_nk) (by rw [he0_eq]; exact hVt_hi_nk)
                (fun h => by rw [he0_eq]; exact hVt_eq_le16 h) hV_ub hV_nn hsc
              have hVt_lt_ov : V_t < overflowLimit := by
                have hle1 : pow10Q e1 ≤ 1 := by rw [← pow10Q_zero]; exact pow10Q_le (by omega)
                have h1 : V_t ≤ ((10 ^ 16 : Nat) : Rat) := by
                  have := Rat.le_trans hVt_hi_p10 (Rat.mul_le_mul_of_nonneg_left hle1 (Rat.natCast_le_natCast.2 (Nat.zero_le _)))
                  rwa [Rat.mul_one] at this
                have h2 : ((10 ^ 16 : Nat) : Rat) < pw 54 := by
                  rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]; decide +kernel
                exact rat_lt_trans (rat_lt_of_le_of_lt h1 h2) (pw_le_overflowLimit (by decide))
              exact ⟨hic, hlp, hsg, by omega, by omega, by omega, by omega, fun hov => absurd hVt_lt_ov (Rat.not_lt.2 hov)⟩
          · rw [ite_eq_right hneg1]
            have he1_0 : e1 = 0 := by omega
            have h16 : 16 ≤ nd := by
              apply Classical.byContradiction; intro hlt
              have hnd15 : nd ≤ 15 := by omega
              have he_0 : e = 0 := by dsimp only [e1, k] at he1_0; omega
              unfold strtodFast at hfast
              rw [ite_eq_left hnd15, ite_eq_left (beq_iff_eq.2 he_0)] at hfast
              cases hfast
            rw [he1_0] at hVt_lo_nk hVt_hi_nk hVt_eq_le16
            obtain ⟨hic, hlp, hsg, hVt_lt_ov⟩ := e1_zero_init hdig_le h16 hdig0_ge1 hrv1_eq.symm hVt_lo_nk hVt_hi_nk hVt_eq_le16
            exact ⟨hic, hlp, hsg, by omega, by omega, by omega, by omega, fun hov => absurd hVt_lt_ov (Rat.not_lt.2 hov)⟩
      -- Dispatch on `scaled`:
      have hsc_fold : (if 0 < e1 then do return (← scaleUp rv1 e1.toNat, 0)
          else if e1 < 0 then scaleDown rv1 (-e1).toNat
          else .ok (rv1, 0)) = scaled := rfl
      rw [hsc_fold]
      cases hsc_eq : scaled with
      | error ex =>
        rw [hsc_eq] at hscaled_spec
        cases ex with
        | ovfl =>
          dsimp only [Option.map]; rw [← hV_parsed, ofRat_inf_of_ge hscaled_spec]
        | undfl =>
          dsimp only [Option.map]; rw [← hV_parsed, hscaled_spec]
        | ret r => exact False.elim hscaled_spec
      | ok res =>
        obtain ⟨rv2, scale⟩ := res
        rw [hsc_eq] at hscaled_spec
        obtain ⟨hic, hlp, hsg, heT_lo, heT_hi, hp5_lo, hp5_hi, hVt_lt1200⟩ := hscaled_spec
        -- Connect the let-tuple `(ndT, nd0T, eT, yT)` inside `strtodAbs` to our bindings:
        have hbd0_s := s2b_normal_and_val hdigT_le hndT_ge1 hdigT0_ge1
        dsimp only at hbd0_s
        rw [← hyT_eq] at hbd0_s
        obtain ⟨hbd0_n, hbd0_val, hbd0_pos⟩ := hbd0_s
        have hVt_bd0 : V_t = ((s2b digT ndT yT).val : Rat) * pow10Q eT := by rw [hbd0_val]
        -- Run `strtodLoop_normal_spec` or `strtodLoop_ovfl_spec`:
        have hloop : StepDone scale ndT V (strtodLoop (s2b digT ndT yT) eT ndT scale 64 nd rv2) ∧
            (∀ rv3 b3, strtodLoop (s2b digT ndT yT) eT ndT scale 64 nd rv2 = .brk rv3 b3 → b3 = nd ∨ b3 = ndT) := by
          by_cases hlt_ov : V_t < overflowLimit
          · exact strtodLoop_normal_spec hlp hlt_ov hbd0_n hbd0_pos heT_lo heT_hi hVt_bd0
              64 nd rv2 3 (by decide) (initClose_to_loopRank hic hsg hlt_ov) hmode
          · have hov : overflowLimit ≤ V_t := Rat.not_lt.1 hlt_ov
            obtain ⟨rfl, hbe2046, hE_le⟩ := initClose_ovfl_setup hic hlp hov
            exact strtodLoop_ovfl_spec hov (hVt_lt1200 hov) hbd0_n hbd0_pos heT_lo heT_hi hVt_bd0
              (by decide) hic.1.1 hic.1.2.1 hbe2046 hE_le hmode
        -- Match the tuple inside `strtodAbs` with `(ndT, nd0T, eT, yT)`:
        have htuple : (if STRTOD_DIGLIM < nd then
              let it := stripZeros s p.s0 nd0 18
              let ndT' := it
              let nd0T' : Int := if (ndT' : Int) < nd0 then ndT' else nd0
              let eT' := e + ((nd : Int) - it)
              let yT' := if ndT' < 9 then (List.range ndT').foldl (fun acc i => 10 * acc + sigDig s p.s0 nd0T' i) 0 else (firstDigits dig nd).1
              (ndT', nd0T', eT', yT')
            else (nd, nd0, e, (firstDigits dig nd).1)) = (ndT, nd0T, eT, yT) := by
          by_cases h40 : STRTOD_DIGLIM < nd
          · simp only [h40, ↓reduceIte, ndT, nd0T, eT, yT]
          · simp only [h40, ↓reduceIte, ndT, nd0T, eT, yT]
        rw [htuple]; dsimp only
        cases hres : strtodLoop (s2b digT ndT yT) eT ndT scale 64 nd rv2 with
        | cont rv' b' => rw [hres] at hloop; exact False.elim hloop.1
        | exit ex =>
          rw [hres] at hloop
          cases ex with
          | ovfl => dsimp only [Option.map]; rw [← hV_parsed, ofRat_inf_of_ge hloop.1]
          | undfl => dsimp only [Option.map]; rw [← hV_parsed, hloop.1]
          | ret r => exact False.elim hloop.1
        | brk rv3 bcnd =>
          rw [hres] at hloop
          dsimp only [Option.map]
          have hbc_or := hloop.2 rv3 bcnd rfl
          by_cases hlt_bc : ndT < bcnd
          · rw [ite_eq_left hlt_bc]
            have hbc_eq : bcnd = nd := by omega
            have hsd := (stepDone_brk_lt hlt_bc).1 hloop.1
            have hbc_res := bigcomp_spec (bc := { e0 := e, nd := bcnd, nd0 := nd0.toNat, scale := scale })
              hsd.1 hsd.2.1 rfl (by dsimp only; rw [hbc_eq]; exact hnd_ge1)
              (fun k hk => hdig_le k (by dsimp only at hk; rw [← hbc_eq]; exact hk))
              (by dsimp only; rw [hbc_eq]; exact hdig_last_ge1)
              (by dsimp only; rw [hbc_eq]; exact hp5_lo) (by dsimp only; rw [hbc_eq]; exact hp5_hi)
              (by dsimp only; rw [hbc_eq]; exact hsd.2.2.1) (by dsimp only; rw [hbc_eq]; exact hsd.2.2.2)
            rw [hbc_eq] at hbc_res
            change some (unscale (bigcomp rv3 dig { e0 := e, nd := bcnd, nd0 := nd0.toNat, scale := scale }) scale) = some (ofRat (parsedValue s p))
            rw [← hV_parsed, hbc_eq, hbc_res]
          · rw [ite_eq_right hlt_bc]
            have hsd := hloop.1
            dsimp only [StepDone] at hsd
            rw [ite_eq_right hlt_bc] at hsd
            change some (unscale rv3 scale) = some (ofRat (parsedValue s p))
            rw [← hV_parsed, hsd]

end PyLean.Binary64
