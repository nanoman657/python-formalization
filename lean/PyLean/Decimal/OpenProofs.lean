import PyLean.Decimal.OpenProps
import PyLean.Decimal.FixExact
import PyLean.Decimal.DelegateExact2
import PyLean.Decimal.TupleProps
import PyLean.Decimal.ExactProps

namespace PyLean.Decimal

open PyLean

private theorem sigRun_ok_mem {c : Ctx} {ss fl fl' : List Signal} {v d : Dec}
    (h : sigRun c ss fl v = .ok (d, fl')) :
    d = v ∧ ∀ s : Signal, s ∈ fl' ↔ s ∈ fl ∨ s ∈ ss := by
  induction ss generalizing fl with
  | nil =>
    cases h
    exact ⟨rfl, fun s => by simp⟩
  | cons a as ih =>
    simp only [sigRun] at h
    split at h
    · cases h
    · obtain ⟨hd, hm⟩ := ih h
      refine ⟨hd, fun s => ?_⟩
      rw [hm s]
      simp only [addFlag]
      split
      · rename_i ha
        simp only [List.mem_cons]
        constructor
        · rintro (h1 | h2)
          · exact Or.inl h1
          · exact Or.inr (Or.inr h2)
        · rintro (h1 | rfl | h2)
          · exact Or.inl h1
          · exact Or.inl ha
          · exact Or.inr h2
      · simp only [List.mem_append, List.mem_cons, List.not_mem_nil, or_false]
        constructor
        · rintro ((h1 | rfl) | h2)
          · exact Or.inl h1
          · exact Or.inr (Or.inl rfl)
          · exact Or.inr (Or.inr h2)
        · rintro (h1 | rfl | h2)
          · exact Or.inl (Or.inl h1)
          · exact Or.inl (Or.inr rfl)
          · exact Or.inr h2

/-! ## `decimal-mul-overflow-correct` -/

theorem mulOverflowCorrect_proven : MulOverflowCorrect := by
  intro c sa ca ea sb cb eb fl fl' d hp hemin hemax ha hb P e neg r hover hmul
  have hP : P ≠ 0 := Nat.mul_ne_zero ha hb
  have hfix : (fix c (.fin neg P e)).run fl = .ok (d, fl') :=
    mul_fin c sa ca ea sb cb eb fl fl' d ha hb hmul
  rw [fixExact_fin c neg P e fl hp hP] at hfix
  unfold fixSpec at hfix
  dsimp only at hfix
  by_cases hov1 : e + (numDigits P : Int) - 1 > c.emax
  · rw [if_pos hov1] at hfix
    obtain ⟨hd, hmem⟩ := sigRun_ok_mem hfix
    refine ⟨hd, ?_, ?_, ?_⟩ <;> rw [hmem] <;> simp
  · rw [if_neg hov1] at hfix
    have hgt : c.prec < numDigits P := by
      rcases Nat.lt_or_ge c.prec (numDigits P) with h | h
      · exact h
      · exfalso
        have hr : r = (P, e) := by simp [r, roundPrec, h]
        rw [hr] at hover
        dsimp only at hover
        omega
    obtain ⟨hlo, hhi⟩ := prefix_bounds P c.prec hP hp hgt
    generalize hk : numDigits P - c.prec = k at *
    have hge := roundSpec_ge c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k)
    have hle := roundSpec_le c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k)
    have hr_eq : r = (if roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k) = 10 ^ c.prec
        then (10 ^ (c.prec - 1), e + k + 1)
        else (roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k), e + k)) := by
      simp [r, roundPrec, Nat.not_le.mpr hgt, hk]
    have hnd_r1 : numDigits r.1 = c.prec := by
      rw [hr_eq]
      split
      · exact numDigits_eq (Nat.le_refl _) (Nat.pow_lt_pow_right (by decide) (by omega)) hp
      · rename_i hne
        exact numDigits_eq (by omega) (by omega) hp
    rw [hnd_r1] at hover
    have hr2_gt : r.2 > c.emax - c.prec + 1 := by omega
    have hcarry : roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k) = 10 ^ c.prec := by
      by_cases h : roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k) = 10 ^ c.prec
      · exact h
      · rw [hr_eq, if_neg h] at hr2_gt
        dsimp only at hr2_gt
        omega
    have hek : (numDigits P : Int) + e - c.prec = e + k := by omega
    have hek_eq : e + k = c.emax - c.prec + 1 := by
      rw [hr_eq, if_pos hcarry] at hr2_gt
      dsimp only at hr2_gt
      omega
    have hnot_sub : ¬ ((numDigits P : Int) + e - c.prec < c.emin - c.prec + 1) := by omega
    have hemn_eq : max ((numDigits P : Int) + e - c.prec) (c.emin - c.prec + 1) = e + k := by omega
    have hlt_e : ¬ (max ((numDigits P : Int) + e - c.prec) (c.emin - c.prec + 1) ≤ e) := by omega
    rw [if_neg hlt_e] at hfix
    have hk_eq : (max ((numDigits P : Int) + e - c.prec) (c.emin - c.prec + 1) - e).toNat = k := by omega
    simp only [hk_eq] at hfix
    have hrem_ne : P % 10 ^ k ≠ 0 := by
      intro hz
      have := roundSpec_exact c.rounding neg (P / 10 ^ k) (10 ^ k)
      rw [hz] at hcarry
      omega
    have hq'_ne : roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k) ≠ P / 10 ^ k := by omega
    have hq'_nd : numDigits (roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k)) > c.prec := by
      rw [hcarry]
      have hge' := le_numDigits (x := 10 ^ c.prec) (j := c.prec) (Nat.le_refl _)
      omega
    by_cases hlim : maxStrDigits < numDigits (roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k))
    · rw [if_pos ⟨hq'_ne, hlim⟩] at hfix; cases hfix
    · rw [if_neg (fun hx => hlim hx.2)] at hfix
      have hsub_f : decide ((numDigits P : Int) + e - c.prec < c.emin - c.prec + 1) = false :=
        decide_eq_false hnot_sub
      have hov_t : decide ((if numDigits (roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k)) > c.prec
          then max ((numDigits P : Int) + e - c.prec) (c.emin - c.prec + 1) + 1
          else max ((numDigits P : Int) + e - c.prec) (c.emin - c.prec + 1)) > c.emax - c.prec + 1) = true := by
        rw [if_pos hq'_nd]
        exact decide_eq_true (by omega)
      simp only [hsub_f, hov_t, ↓reduceIte] at hfix
      obtain ⟨hd, hmem⟩ := sigRun_ok_mem hfix
      refine ⟨hd, ?_, ?_, ?_⟩ <;> rw [hmem] <;> simp [hrem_ne]

/-! ## `decimal-mul-subnormal-correct` -/

theorem mulSubnormalCorrect_proven : MulSubnormalCorrect := by
  intro c sa ca ea sb cb eb fl fl' d hp hemin hemax ha hb P e neg hsub he hmul
  have hP : P ≠ 0 := Nat.mul_ne_zero ha hb
  have hfix : (fix c (.fin neg P e)).run fl = .ok (d, fl') :=
    mul_fin c sa ca ea sb cb eb fl fl' d ha hb hmul
  rw [fixExact_fin c neg P e fl hp hP] at hfix
  unfold fixSpec at hfix
  dsimp only at hfix
  have hetiny : c.etiny = c.emin - c.prec + 1 := rfl
  have hnot_ov : ¬ (e + (numDigits P : Int) - 1 > c.emax) := by omega
  rw [if_neg hnot_ov] at hfix
  have hsub_d : decide ((numDigits P : Int) + e - c.prec < c.emin - c.prec + 1) = true :=
    decide_eq_true (by omega)
  have hemn_eq : max ((numDigits P : Int) + e - c.prec) (c.emin - c.prec + 1) = c.etiny := by omega
  have hnot_le : ¬ (max ((numDigits P : Int) + e - c.prec) (c.emin - c.prec + 1) ≤ e) := by omega
  rw [if_neg hnot_le] at hfix
  rw [hemn_eq] at hfix
  generalize hk : (c.etiny - e).toNat = k at *
  have hP_lt : P < 10 ^ (c.prec - 1) * 10 ^ k := by
    have h1 := lt_pow_numDigits P
    have h2 : numDigits P ≤ c.prec - 1 + k := by omega
    calc P < 10 ^ numDigits P := h1
      _ ≤ 10 ^ (c.prec - 1 + k) := Nat.pow_le_pow_right (by decide) h2
      _ = 10 ^ (c.prec - 1) * 10 ^ k := Nat.pow_add ..
  have hq_lt : P / 10 ^ k < 10 ^ (c.prec - 1) :=
    (Nat.div_lt_iff_lt_mul (Nat.pow_pos (by decide))).mpr hP_lt
  have hq'_le : roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k) ≤ 10 ^ (c.prec - 1) := by
    have := roundSpec_le c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k)
    omega
  have hq'_lt : roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k) < 10 ^ c.prec :=
    Nat.lt_of_le_of_lt hq'_le (Nat.pow_lt_pow_right (by decide) (by omega))
  have hq'_nd : ¬ (numDigits (roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k)) > c.prec) := by
    have := (numDigits_le_iff hp).mpr hq'_lt
    omega
  have hquant : quantSpec c.rounding neg P e c.etiny =
      roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k) := by
    simp only [quantSpec, show ¬ (e ≥ c.etiny) by omega, ↓reduceIte, hk]
  by_cases hlim : maxStrDigits < numDigits (roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k))
  · by_cases hne : roundSpec c.rounding neg (P / 10 ^ k) (P % 10 ^ k) (10 ^ k) ≠ P / 10 ^ k
    · rw [if_pos ⟨hne, hlim⟩] at hfix; cases hfix
    · rw [if_neg (fun hx => hne hx.1)] at hfix
      have hnot_ov2 : ¬ (c.etiny > c.emax - c.prec + 1) := by omega
      simp only [hsub_d, hq'_nd, hnot_ov2, decide_false, ↓reduceIte, Bool.false_eq_true] at hfix
      obtain ⟨hd, hmem⟩ := sigRun_ok_mem hfix
      rw [hquant]
      refine ⟨hd, ?_, ?_, ?_, ?_⟩
      · rw [hmem]; simp
      · rw [hmem]; simp
      · rw [hmem]; by_cases hr : P % 10 ^ k = 0 <;> simp [hr]
      · rw [hmem]; by_cases hr : P % 10 ^ k = 0 <;> simp [hr]
  · rw [if_neg (fun hx => hlim hx.2)] at hfix
    have hnot_ov2 : ¬ (c.etiny > c.emax - c.prec + 1) := by omega
    simp only [hsub_d, hq'_nd, hnot_ov2, decide_false, ↓reduceIte, Bool.false_eq_true] at hfix
    obtain ⟨hd, hmem⟩ := sigRun_ok_mem hfix
    rw [hquant]
    refine ⟨hd, ?_, ?_, ?_, ?_⟩
    · rw [hmem]; simp
    · rw [hmem]; simp
    · rw [hmem]; by_cases hr : P % 10 ^ k = 0 <;> simp [hr]
    · rw [hmem]; by_cases hr : P % 10 ^ k = 0 <;> simp [hr]

/-! ## `decimal-as-tuple-roundtrip` -/

private theorem toDigits_map_digs (n : Nat) :
    (Nat.toDigits 10 n).map (fun ch => PyVal.int (ch.toNat - 48)) =
      digs ((Nat.toDigits 10 n).map (fun ch => ch.toNat - 48)) := by
  simp only [digs, List.map_map]
  apply List.map_congr_left
  intro ch hch
  have hge := isDigit_iff'.mp (mem_toDigits_isDigit hch)
  simp only [Function.comp_apply]
  congr 1
  omega

private theorem toDigits_dig_le9 (n : Nat) :
    ∀ k ∈ (Nat.toDigits 10 n).map (fun ch => ch.toNat - 48), k ≤ 9 := by
  intro k hk
  simp only [List.mem_map] at hk
  obtain ⟨ch, hch, rfl⟩ := hk
  have := isDigit_iff'.mp (mem_toDigits_isDigit hch)
  omega

private theorem toDigits_roundtrip_digitsValue (n : Nat) :
    digitsValue (((Nat.toDigits 10 n).map (fun ch => ch.toNat - 48)).map (fun v => Char.ofNat (48 + v))) = n := by
  have h1 : ((Nat.toDigits 10 n).map (fun ch => ch.toNat - 48)).map (fun v => Char.ofNat (48 + v)) =
      Nat.toDigits 10 n := by
    rw [List.map_map]
    have h2 : (Nat.toDigits 10 n).map ((fun v => Char.ofNat (48 + v)) ∘ fun ch => ch.toNat - 48) =
        (Nat.toDigits 10 n).map id := by
      apply List.map_congr_left
      intro ch hch
      have hd := isDigit_iff'.mp (mem_toDigits_isDigit hch)
      simp only [Function.comp_apply, id_eq]
      have : 48 + (ch.toNat - 48) = ch.toNat := by omega
      rw [this, Char.ofNat_toNat]
    rw [h2, List.map_id]
  rw [h1]
  exact digitsValue_toDigits n

private theorem hsg_ok (n : Bool) :
    ¬ ((if n then (1 : Int) else 0) < -(2 ^ 63) ∨ (if n then (1 : Int) else 0) ≥ 2 ^ 63) ∧
      ¬ ((if n then (1 : Int) else 0) ≠ 0 ∧ (if n then (1 : Int) else 0) ≠ 1) := by
  have hp : (1 : Int) < 2 ^ 63 := by decide +kernel
  cases n <;> simp only [↓reduceIte, Bool.false_eq_true] <;> omega

private theorem cFromTuple_fin_ok (n : Bool) (c : Nat) (e : Int)
    (ks : List Nat) (hks : ∀ k ∈ ks, k ≤ 9)
    (hdigs : (Nat.toDigits 10 c).map (fun ch => PyVal.int (ch.toNat - 48)) = digs ks)
    (hval : digitsValue (ks.map (fun v => Char.ofNat (48 + v))) = c)
    (he : ¬ (e < mpdSsizeMin ∨ e > mpdSsizeMax))
    (hlim : InCLimits (.fin n c e)) :
    let t := asTuple (.fin n c e)
    cFromTuple t.1 (some t.2.1) t.2.2 = .ok (.fin n c e) := by
  have hm := mapM_digs ks hks
  have hsg := hsg_ok n
  dsimp only [asTuple, cFromTuple]
  rw [show (PyVal.int (if n then 1 else 0)).asInt? = some (if n then 1 else 0) from rfl]
  dsimp only
  rw [if_neg hsg.1, if_neg hsg.2]
  rw [show (PyVal.int e).asInt? = some e from rfl]
  dsimp only
  rw [if_neg he]
  rw [hdigs, hm]
  simp only [bind, Except.bind, pure, Except.pure]
  rw [hval]
  have hn : (decide ((if n then (1 : Int) else 0) = 1)) = n := by cases n <;> decide
  rw [hn]
  simp only [Option.getD_some]
  rw [if_pos hlim]

private theorem cFromTuple_nan_ok (n s : Bool) (p : Nat)
    (ks : List Nat) (hks : ∀ k ∈ ks, k ≤ 9)
    (hdigs : (Nat.toDigits 10 p).map (fun ch => PyVal.int (ch.toNat - 48)) = digs ks)
    (hval : digitsValue (ks.map (fun v => Char.ofNat (48 + v))) = p)
    (hp : p ≠ 0) (hlim : (numDigits p : Int) ≤ mpdMaxPrec) :
    let t := asTuple (.nan n s p)
    cFromTuple t.1 (some t.2.1) t.2.2 = .ok (.nan n s p) := by
  have hm := mapM_digs ks hks
  have hnp : ¬ (p ≠ 0 ∧ (numDigits p : Int) > mpdMaxPrec) := fun hx => by omega
  have hsg := hsg_ok n
  have hn : (decide ((if n then (1 : Int) else 0) = 1)) = n := by cases n <;> decide
  dsimp only [asTuple, cFromTuple]
  rw [if_neg hp]
  rw [show (PyVal.int (if n then 1 else 0)).asInt? = some (if n then 1 else 0) from rfl]
  dsimp only
  rw [if_neg hsg.1, if_neg hsg.2]
  cases s <;>
  · simp only [↓reduceIte, Bool.false_eq_true]
    rw [hdigs, hm]
    simp only [bind, Except.bind, pure, Except.pure]
    rw [hval, if_neg hnp, hn]
    rfl

theorem asTupleRoundTrip_proven : AsTupleRoundTrip := by
  intro d hlim
  cases d with
  | fin n c e =>
    simp only [InCLimits] at hlim
    have hnd := numDigits_pos c
    have he1 : ¬ (e < mpdSsizeMin ∨ e > mpdSsizeMax) := by
      simp only [mpdSsizeMin, mpdSsizeMax, mpdMaxEmax, mpdMinEtiny, mpdMinEmin, mpdMaxPrec] at *
      omega
    exact cFromTuple_fin_ok n c e _ (toDigits_dig_le9 c) (toDigits_map_digs c)
      (toDigits_roundtrip_digitsValue c) he1 hlim
  | inf n =>
    unfold cFromTuple asTuple
    cases n <;>
      simp [PyVal.asInt?, cDigit, bind, Except.bind, pure, Except.pure]
  | nan n s p =>
    simp only [InCLimits] at hlim
    by_cases hp : p = 0
    · subst hp
      unfold cFromTuple asTuple
      cases n <;> cases s <;>
        simp [PyVal.asInt?, digitsValue, bind, Except.bind, pure, Except.pure]
    · exact cFromTuple_nan_ok n s p _ (toDigits_dig_le9 p) (toDigits_map_digs p)
        (toDigits_roundtrip_digitsValue p) hp hlim

/-! ## `decimal-normalize-correct` -/

theorem normalizeCorrect_proven : NormalizeCorrect := by
  intro c a d fl fl' ha hn
  have hne := normalizeExact_proven c a fl ha
  dsimp only at hne
  cases hf : (fix c a).run fl with
  | error e =>
    rw [hf] at hne
    rw [hne] at hn
    cases hn
  | ok p =>
    obtain ⟨v, fl''⟩ := p
    rw [hf] at hne
    cases v with
    | fin neg co e =>
      by_cases hc : co = 0
      · subst hc
        have h1 := hne.1 rfl
        rw [h1] at hn
        cases hn
        refine ⟨.fin neg 0 e, rfl, by simp [cmpVal], ?_⟩
        intro neg' co' e' heq
        cases heq
        exact Or.inl ⟨rfl, rfl⟩
      · obtain ⟨k, hk1, hk2, hk3, _⟩ := hne.2 hc
        rw [hk1] at hn
        cases hn
        refine ⟨.fin neg co e, rfl, ?_, ?_⟩
        · have hc_div : co / 10 ^ k ≠ 0 := by
            intro hz
            obtain ⟨q, rfl⟩ := hk2
            rw [Nat.mul_div_cancel_left _ (Nat.pow_pos (by decide))] at hz
            subst hz; exact hc rfl
          have heq_mul : (co / 10 ^ k) * 10 ^ k = co := Nat.div_mul_cancel hk2
          have hnd : numDigits co = numDigits (co / 10 ^ k) + k := by
            have h1 := pow_numDigits_le hc_div
            have h2 := lt_pow_numDigits (co / 10 ^ k)
            have hpos := numDigits_pos (co / 10 ^ k)
            have hlo : 10 ^ (numDigits (co / 10 ^ k) + k - 1) ≤ co := by
              rw [show numDigits (co / 10 ^ k) + k - 1 = (numDigits (co / 10 ^ k) - 1) + k by omega,
                Nat.pow_add]
              calc 10 ^ (numDigits (co / 10 ^ k) - 1) * 10 ^ k
                  ≤ (co / 10 ^ k) * 10 ^ k := Nat.mul_le_mul_right _ h1
                _ = co := heq_mul
            have hhi : co < 10 ^ (numDigits (co / 10 ^ k) + k) := by
              rw [Nat.pow_add]
              calc co = (co / 10 ^ k) * 10 ^ k := heq_mul.symm
                _ < 10 ^ numDigits (co / 10 ^ k) * 10 ^ k :=
                  Nat.mul_lt_mul_of_pos_right h2 (Nat.pow_pos (by decide))
            exact numDigits_eq hlo hhi (by omega)
          unfold cmpVal
          simp only [hc_div, hc, ↓reduceIte]
          cases neg <;> simp only [Bool.false_eq_true, Bool.and_false, Bool.and_true, Bool.not_false,
            Bool.not_true, ↓reduceIte]
          all_goals
            have ha_eq : e + (k : Int) + (numDigits (co / 10 ^ k) : Int) - 1 = e + (numDigits co : Int) - 1 := by omega
            have hd1 : (e + (k : Int) - e).toNat = k := by omega
            have hd2 : (e - (e + (k : Int))).toNat = 0 := by omega
            simp only [ha_eq, hd1, hd2, Nat.pow_zero, Nat.mul_one, heq_mul, ↓reduceIte]
        · intro neg' co' e' heq
          cases heq
          have heq_mul : (co / 10 ^ k) * 10 ^ k = co := Nat.div_mul_cancel hk2
          rcases hk3 with hM | hndvd
          · exact Or.inr (Or.inr hM)
          · refine Or.inr (Or.inl ?_)
            intro hm
            apply hndvd
            rw [Nat.pow_succ, ← heq_mul, Nat.mul_comm (co / 10 ^ k) (10 ^ k)]
            exact Nat.mul_dvd_mul_left _ (Nat.dvd_of_mod_eq_zero hm)
    | inf neg =>
      rw [hne] at hn
      cases hn
      exact ⟨.inf neg, rfl, by simp [cmpVal], fun _ _ _ h => by cases h⟩
    | nan neg s p =>
      rw [hne] at hn
      cases hn
      exact ⟨.nan neg s p, rfl, by simp [cmpVal], fun _ _ _ h => by cases h⟩

/-! ## `decimal-from-float-exact` -/

open Binary64 F64 in
private theorem ratio_bounds_nonneg (x : F64) (hx : x.isFinite = true) (hns : x.sign = false) :
    ∃ (n k : Nat), float_as_integer_ratio x = .ok (n, 2 ^ k) ∧
      (n : Rat) / ((2 ^ k : Nat) : Rat) = x.toRat ∧
      n * 5 ^ k < 10 ^ maxStrDigits := by
  have hdef : float_as_integer_ratio x =
      (let t := F64.frexp x
       let u := ratioLoop 300 t.1 t.2
       match PyLong_FromDouble u.1 with
       | .error e => .error e
       | .ok numerator =>
         if 0 < u.2 then .ok (numerator * 2 ^ u.2.toNat, 1)
         else .ok (numerator, 2 ^ (-u.2).toNat)) := by
    simp [float_as_integer_ratio, isInf_false_of_finite hx, isNaN_false_of_finite hx]
    rfl
  rw [hdef]
  cases hz : x.isZero
  · have hM := mant_pos_of_not_zero hz
    obtain ⟨o, s, hodd, hMs⟩ := exists_odd_part x.mant hM
    have hMlt := mant_lt x
    have hb1 : x.mant < 2 ^ (Nat.log2 x.mant + 1) := Nat.lt_log2_self
    have hb53 : Nat.log2 x.mant + 1 ≤ 53 := by
      have := (Nat.log2_lt (by omega)).2 hMlt
      omega
    have hfr : F64.frexp x = (ofRat (mkRat x.mant (2 ^ (Nat.log2 x.mant + 1))),
        x.lsbExp + ((Nat.log2 x.mant + 1 : Nat) : Int)) := by
      simp [F64.frexp, hx, hz, hns]
    have hlsb : -1074 ≤ x.lsbExp ∧ x.lsbExp ≤ 971 := by
      have hbe : x.bexp < 2047 := by
        simp only [F64.isFinite, bne_iff_ne, ne_eq] at hx
        have : x.bexp < 2048 := Nat.mod_lt _ (by decide)
        omega
      simp only [F64.lsbExp]; omega
    generalize Nat.log2 x.mant + 1 = b at *
    have hop : 0 < o := by omega
    have hsle : 2 ^ s ≤ x.mant := by rw [hMs]; exact Nat.le_mul_of_pos_left _ hop
    have hole : o ≤ x.mant := by rw [hMs]; exact Nat.le_mul_of_pos_right _ (Nat.two_pow_pos s)
    have hsb : s < b := (Nat.pow_lt_pow_iff_right (a := 2) (by omega)).1 (by omega)
    have hoLT : o < 2 ^ 53 := by omega
    have hvv : mkRat x.mant (2 ^ b) = ((1 : Int) : Rat) * ((o : Rat) * pw (-((b - s : Nat) : Int))) := by
      have e : ((1 : Int) : Rat) = 1 := rfl
      rw [e, Rat.one_mul, Rat.mkRat_eq_div, Rat.intCast_natCast, hMs, Rat.natCast_mul, ← pw_natCast,
        ← pw_natCast, Rat.div_def, ← pw_neg, Rat.mul_assoc, ← pw_add]
      have e2 : ((s : Nat) : Int) + -((b : Nat) : Int) = -((b - s : Nat) : Int) := by omega
      rw [e2]
    obtain ⟨hrep, hlt⟩ := odd_rep 1 (Or.inl rfl) (j := b - s) hoLT (by omega)
    rw [hvv] at hfr
    have hf0 := (ofRat_isFinite _).2 hlt
    have hv0 := ofRat_exact hrep hlt
    obtain ⟨f', e1, e2, e3⟩ := ratioLoop_spec 1 (Or.inl rfl) hodd hoLT (b - s) 300 _
      (x.lsbExp + (b : Int)) (by omega) (by omega) hf0 hv0
    simp only [hfr, e1]
    rw [fromDouble_finite e2, truncInt_of_int e3]
    have hexp : x.lsbExp + (b : Int) - ((b - s : Nat) : Int) = x.lsbExp + s := by omega
    rw [hexp]
    have hxv : x.toRat = (o : Rat) * pw (x.lsbExp + s) := by
      rw [toRat_of_finite hx, hns]
      simp only [Bool.false_eq_true, ↓reduceIte]
      rw [hMs, Rat.natCast_mul, ← pw_natCast, Rat.mul_assoc, ← pw_add]
      have e : ((s : Nat) : Int) + x.lsbExp = x.lsbExp + s := by omega
      rw [e]
    generalize hE : x.lsbExp + (s : Int) = E at *
    by_cases hpos : 0 < E
    · simp only [hpos, ↓reduceIte, Int.one_mul]
      refine ⟨o * 2 ^ E.toNat, 0, ?_, ?_, ?_⟩
      · simp
      · have e5 : pw E = ((2 ^ E.toNat : Nat) : Rat) := by
          rw [← pw_natCast]
          have : ((E.toNat : Nat) : Int) = E := by omega
          rw [this]
        rw [hxv, e5, Nat.pow_zero, Rat.div_def]
        have : (((1 : Nat) : Rat))⁻¹ = 1 := Rat.inv_eq_of_mul_eq_one (by simp)
        rw [this, Rat.mul_one, Rat.natCast_mul]
      · have hE_le : E.toNat ≤ 1023 := by omega
        have h1 : o * 2 ^ E.toNat < 2 ^ 53 * 2 ^ 1023 :=
          Nat.lt_of_lt_of_le
            (Nat.mul_lt_mul_of_pos_right hoLT (Nat.two_pow_pos E.toNat))
            (Nat.mul_le_mul_left (2 ^ 53) (Nat.pow_le_pow_right (by decide : 0 < 2) hE_le))
        calc o * 2 ^ E.toNat * 5 ^ 0
            = o * 2 ^ E.toNat := by simp
          _ < 2 ^ 53 * 2 ^ 1023 := h1
          _ = 2 ^ 1076 := by rw [← Nat.pow_add]
          _ < 10 ^ maxStrDigits := by
              simp only [maxStrDigits]
              have h2 : 2 ^ 1076 < 10 ^ 1076 := Nat.pow_lt_pow_left (by decide) (by decide)
              have h10 : 10 ^ 1076 < 10 ^ 4300 := Nat.pow_lt_pow_right (by decide) (by decide)
              exact Nat.lt_trans h2 h10
    · simp only [hpos, ↓reduceIte, Int.one_mul]
      have hk_le : (-E).toNat ≤ 1074 := by omega
      have hk_eq : (((-E).toNat : Nat) : Int) = -E := by omega
      refine ⟨o, (-E).toNat, ?_, ?_, ?_⟩
      · simp
      · have e5 : pw E = (((2 ^ (-E).toNat : Nat) : Rat))⁻¹ := by
          rw [← pw_natCast, hk_eq, pw_neg, Rat.inv_inv]
        rw [hxv, e5, Rat.div_def]
      · have h1 : o * 5 ^ (-E).toNat < 2 ^ 53 * 5 ^ 1074 :=
          Nat.lt_of_lt_of_le
            (Nat.mul_lt_mul_of_pos_right hoLT (Nat.pow_pos (by decide : 0 < 5)))
            (Nat.mul_le_mul_left (2 ^ 53) (Nat.pow_le_pow_right (by decide : 0 < 5) hk_le))
        calc o * 5 ^ (-E).toNat
            < 2 ^ 53 * 5 ^ 1074 := h1
          _ < 10 ^ 4300 := by
              have h2 : 2 ^ 53 < 10 ^ 53 := Nat.pow_lt_pow_left (by decide) (by decide)
              have h5 : 5 ^ 1074 < 10 ^ 1074 := Nat.pow_lt_pow_left (by decide) (by decide)
              calc 2 ^ 53 * 5 ^ 1074 < 10 ^ 53 * 10 ^ 1074 :=
                    Nat.mul_lt_mul_of_lt_of_lt h2 h5
                _ = 10 ^ 1127 := by rw [← Nat.pow_add]
                _ < 10 ^ 4300 := Nat.pow_lt_pow_right (by decide) (by decide)
  · have hfr : F64.frexp x = (x, 0) := by simp [F64.frexp, hx, hz]
    have ht := toRat_of_isZero hz
    obtain ⟨h1, h2⟩ := floor_value hx
    have hne : F64.ne x (F64.floor x) = false := by
      unfold F64.ne
      rw [eq_of_finite hx h1, h2, zero_floorInt hz, ht]
      rfl
    have hl : ratioLoop 300 x 0 = (x, 0) := by
      show (if F64.ne x (F64.floor x) then _ else (x, 0)) = _
      simp [hne]
    simp only [hfr, hl]
    rw [fromDouble_finite hx, truncInt_of_int (t := 0) (by rw [ht]; rfl)]
    refine ⟨0, 0, by simp, ?_, ?_⟩
    · rw [ht]; simp [Rat.div_def]
    · simp only [Nat.zero_mul]; exact Nat.pow_pos (by decide)

open Binary64 F64 in
theorem fromFloatExact_proven : FromFloatExact := by
  intro f
  refine ⟨fun hf => ?_, fun hi => ?_, fun hn => ?_⟩
  · have hni : f.isInf = false := isInf_false_of_finite hf
    have hnn : f.isNaN = false := isNaN_false_of_finite hf
    have hsign : (!(F64.eq (F64.copysign F64.one f) F64.one)) = f.sign := by
      unfold F64.copysign
      have h1s : F64.one.sign = false := by decide +kernel
      rw [h1s]
      cases hs : f.sign
      · have h1 : F64.eq F64.one F64.one = true := by decide +kernel
        simp only [beq_self_eq_true, ↓reduceIte, h1, Bool.not_true]
      · have h1 : F64.eq F64.one.neg F64.one = false := by decide +kernel
        have hbf : (false == true) = false := rfl
        rw [hbf, if_neg (by decide), h1]; rfl
    have haf : (F64.abs f).isFinite = true := by
      unfold F64.abs
      cases hs : f.sign
      · exact hf
      · simp only [↓reduceIte]
        rw [neg_isFinite]; exact hf
    have has : (F64.abs f).sign = false := by
      unfold F64.abs
      cases hs : f.sign
      · exact hs
      · simp only [↓reduceIte]
        rw [(neg_fields f).1, hs]; rfl
    obtain ⟨n, k, hrat, hval, hbound⟩ := ratio_bounds_nonneg (F64.abs f) haf has
    have hbl : bitLen (2 ^ k) - 1 = k := by
      unfold bitLen
      rw [if_neg (Nat.ne_of_gt (Nat.two_pow_pos k)), Nat.log2_two_pow]
      omega
    have hsl : strLimit (n * 5 ^ k) = .ok () := by
      unfold strLimit
      have hle : numDigits (n * 5 ^ k) ≤ maxStrDigits :=
        (numDigits_le_iff (by decide)).mpr hbound
      rw [if_neg (by omega)]
    refine ⟨n * 5 ^ k, k, ?_, ?_⟩
    · unfold fromFloat
      dsimp only
      rw [hni, hnn]
      simp only [Bool.false_or, Bool.false_eq_true, ↓reduceIte, hsign, hrat,
        bind, Except.bind, pure, Except.pure]
      have htn : ((2 : Int) ^ k).toNat = 2 ^ k := by
        rw [show (2 : Int) = ((2 : Nat) : Int) from rfl, ← Int.natCast_pow, Int.toNat_natCast]
      rw [htn, Int.toNat_natCast, hbl, hsl]
    · rw [← hval]
      have h10 : ((10 ^ k : Nat) : Rat) = ((2 ^ k : Nat) : Rat) * ((5 ^ k : Nat) : Rat) := by
        rw [← Rat.natCast_mul, ← Nat.mul_pow]
      have h5ne : ((5 ^ k : Nat) : Rat) ≠ 0 := by
        intro hz
        exact (Nat.ne_of_gt (Nat.pow_pos (by decide : 0 < 5) : 0 < 5 ^ k)) (Rat.natCast_inj.mp hz)
      have h2ne : ((2 ^ k : Nat) : Rat) ≠ 0 := by
        intro hz
        exact (Nat.ne_of_gt (Nat.two_pow_pos k)) (Rat.natCast_inj.mp hz)
      have hmul_eq : (((n * 5 ^ k : Nat) : Rat) / ((10 ^ k : Nat) : Rat)) * ((10 ^ k : Nat) : Rat) =
          (((n : Rat) / ((2 ^ k : Nat) : Rat)) * ((10 ^ k : Nat) : Rat)) := by
        have h10ne : ((10 ^ k : Nat) : Rat) ≠ 0 := by
          intro hz
          exact (Nat.ne_of_gt (Nat.pow_pos (by decide : 0 < 10) : 0 < 10 ^ k)) (Rat.natCast_inj.mp hz)
        rw [Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ h10ne, Rat.mul_one]
        rw [Rat.div_def, h10, ← Rat.mul_assoc, Rat.mul_assoc (n : Rat), Rat.inv_mul_cancel _ h2ne,
          Rat.mul_one, Rat.natCast_mul]
      have h10ne : ((10 ^ k : Nat) : Rat) ≠ 0 := by
        intro hz
        exact (Nat.ne_of_gt (Nat.pow_pos (by decide : 0 < 10) : 0 < 10 ^ k)) (Rat.natCast_inj.mp hz)
      calc ((n * 5 ^ k : Nat) : Rat) / ((10 ^ k : Nat) : Rat)
          = (((n * 5 ^ k : Nat) : Rat) / ((10 ^ k : Nat) : Rat)) * (((10 ^ k : Nat) : Rat) * ((10 ^ k : Nat) : Rat)⁻¹) := by
              rw [Rat.mul_inv_cancel _ h10ne, Rat.mul_one]
        _ = ((((n * 5 ^ k : Nat) : Rat) / ((10 ^ k : Nat) : Rat)) * ((10 ^ k : Nat) : Rat)) * ((10 ^ k : Nat) : Rat)⁻¹ := by
              rw [Rat.mul_assoc]
        _ = (((n : Rat) / ((2 ^ k : Nat) : Rat)) * ((10 ^ k : Nat) : Rat)) * ((10 ^ k : Nat) : Rat)⁻¹ := by
              rw [hmul_eq]
        _ = ((n : Rat) / ((2 ^ k : Nat) : Rat)) * (((10 ^ k : Nat) : Rat) * ((10 ^ k : Nat) : Rat)⁻¹) := by
              rw [Rat.mul_assoc]
        _ = (n : Rat) / ((2 ^ k : Nat) : Rat) := by
              rw [Rat.mul_inv_cancel _ h10ne, Rat.mul_one]
  · have hnn : f.isNaN = false := by
      simp only [F64.isInf, Bool.and_eq_true, beq_iff_eq] at hi
      simp [F64.isNaN, hi.2]
    unfold fromFloat
    simp only [hi, hnn, Bool.true_or, ↓reduceIte, Bool.false_eq_true]
    cases f.sign <;> decide +kernel
  · have hni : f.isInf = false := not_inf_of_nan hn
    unfold fromFloat
    simp only [hni, hn, Bool.false_or, ↓reduceIte]
    decide +kernel

end PyLean.Decimal
