import PyLean.CoreLibs.CalStat.StatSqrt
import PyLean.CoreLibs.CalStat.StatFlt

/-!
Proofs for `.open` entries in `StatEntries.lean`:
- `floatSqrtCorrectlyRounded_proven` (`calstat-statistics-float-sqrt-rounded`)
-/

namespace PyLean.CoreLibs.CalStat

open PyLean
open PyLean.Binary64 (pw pw_pos pw_ne pw_natCast pw_neg pw_add pw_sub pw_le pw_lt
  Rep binary64 roundExp divPow2 roundInt floorLog2Q floorLog2Q_spec divPow2_spec
  roundExp_spec grid_multiple finer_small natAbs_div_den abs_of_nonneg)

private theorem rat_div_one (q : Rat) : q / 1 = q := by
  rw [Rat.div_def, show (1 : Rat)⁻¹ = 1 by
    calc (1 : Rat)⁻¹ = 1 * (1 : Rat)⁻¹ := (Rat.one_mul _).symm
      _ = 1 := Rat.mul_inv_cancel 1 (by decide)]
  exact Rat.mul_one q

private theorem rat_div_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a / b := by
  rw [Rat.div_def]
  by_cases h : b = 0
  · subst h; rw [Rat.inv_zero, Rat.mul_zero]; exact Rat.le_refl
  · have hbp : 0 < b := by grind
    have hinv : 0 < b⁻¹ := Rat.inv_pos.mpr hbp
    exact Rat.mul_nonneg ha (Rat.le_of_lt hinv)

private theorem rat_lt_of_le_of_lt {a b c : Rat} (h1 : a ≤ b) (h2 : b < c) : a < c := by
  grind

private theorem rat_lt_of_lt_of_le {a b c : Rat} (h1 : a < b) (h2 : b ≤ c) : a < c := by
  grind

private theorem rat_lt_trans {a b c : Rat} (h1 : a < b) (h2 : b < c) : a < c := by
  grind

private theorem rat_lt_of_not_le {a b : Rat} (h : ¬ a ≤ b) : b < a := by
  grind

private theorem rat_eq_div_iff {a b c : Rat} (hc : c ≠ 0) : a = b / c ↔ a * c = b := by
  constructor
  · intro h; rw [h, Rat.div_mul_cancel hc]
  · intro h; rw [← h, Rat.mul_div_cancel hc]

private theorem rat_div_lt_div_of_pos_right {a b c : Rat} (h : a < b) (hc : 0 < c) :
    a / c < b / c := by
  rw [Rat.div_def, Rat.div_def]
  exact (Rat.mul_lt_mul_right (Rat.inv_pos.mpr hc)).mpr h

private theorem sq_le_sq_of_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : a ≤ b) : a * a ≤ b * b :=
  Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hb ha)
    (Rat.mul_le_mul_of_nonneg_left hb (Rat.le_trans ha hb))

private theorem sq_lt_sq_of_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : a < b) : a * a < b * b := by
  have h1 : a * a ≤ b * a := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt hb) ha
  have h2 : b * a < b * b := (Rat.mul_lt_mul_left (rat_lt_of_le_of_lt ha hb)).mpr hb
  exact rat_lt_of_le_of_lt h1 h2

private theorem rep_of_ofRat_eq_fin {y : Rat} (hy : 0 < y) (h : Flt.ofRat y = .fin y) :
    Rep binary64 y := by
  have hy0 : y ≠ 0 := Rat.ne_of_gt hy
  have hny : ¬ (y < 0) := Rat.not_lt.mpr (Rat.le_of_lt hy)
  obtain ⟨hn, hd, _⟩ := natAbs_div_den hy0
  unfold Flt.ofRat at h
  rw [ite_eq_right hy0] at h
  dsimp only at h
  generalize hRM : Flt.roundMag y.num.natAbs y.den = RM at h
  obtain ⟨m, e⟩ := RM
  simp only at h
  split at h
  · cases h
  · split at h
    · cases h
    · have hy_val : (m : Rat) * Flt.pow2 e = y := by
        have := Flt.fin.inj h
        rw [ite_eq_right (by simp [hny])] at this
        exact this
      have hrm := roundMag_eq y.num.natAbs y.den
      rw [hRM] at hrm
      have heq : e = roundExp binary64 y.num.natAbs y.den := (congrArg Prod.snd hrm)
      have hmeq : m = roundInt (divPow2 y.num.natAbs y.den (roundExp binary64 y.num.natAbs y.den)).1
          (divPow2 y.num.natAbs y.den (roundExp binary64 y.num.natAbs y.den)).2.1
          (divPow2 y.num.natAbs y.den (roundExp binary64 y.num.natAbs y.den)).2.2 := (congrArg Prod.fst hrm)
      let e0 := roundExp binary64 y.num.natAbs y.den
      let dv := divPow2 y.num.natAbs y.den e0
      let q' := roundInt dv.1 dv.2.1 dv.2.2
      have hq1 : dv.1 < 2 ^ 53 := by
        obtain ⟨h1, _, _⟩ := roundExp_spec binary64 (by decide) hn hd
        obtain ⟨hD, _, hQ⟩ := divPow2_spec (n := y.num.natAbs) hd e0
        have hlt : (dv.1 : Rat) < ((2 ^ 53 : Nat) : Rat) := by
          have hep := pw_pos e0
          have h1' : (y.num.natAbs : Rat) / (y.den : Rat) / pw e0 < ((2 ^ 53 : Nat) : Rat) := by
            rw [Rat.div_lt_iff hep, ← pw_natCast, ← pw_add, Int.add_comm]; exact h1
          have hfrac : (0 : Rat) ≤ (dv.2.1 : Rat) / (dv.2.2 : Rat) :=
            rat_div_nonneg Rat.natCast_nonneg (Rat.le_of_lt (Rat.natCast_pos.mpr hD))
          grind
        exact Rat.natCast_lt_natCast.mp hlt
      have hq'le : q' ≤ dv.1 + 1 := by
        rcases PyLean.Binary64.roundInt_cases dv.1 dv.2.1 dv.2.2 with ⟨_, e'⟩ | ⟨_, _, e'⟩ | ⟨_, _, e'⟩ | ⟨_, _, e'⟩ <;>
          simp [q', e'] <;> omega
      have he_ge : binary64.etiny ≤ e0 := (roundExp_spec binary64 (by decide) hn hd).2.2
      have hy_val' : (q' : Rat) * pw e0 = y := by
        rw [← hy_val, heq, hmeq, pow2_eq]
      by_cases htop : q' < 2 ^ 53
      · exact ⟨q', e0, htop, he_ge, Or.inl hy_val'.symm⟩
      · have hqeq : q' = 2 ^ 53 := by omega
        refine ⟨2 ^ 52, e0 + 1, by decide, by omega, Or.inl ?_⟩
        rw [← hy_val', hqeq]
        have h1 : pw (e0 + 1) = 2 * pw e0 := PyLean.Binary64.pw_succ e0
        have h2 : ((2 ^ 53 : Nat) : Rat) = ((2 ^ 52 : Nat) : Rat) * 2 := by
          rw [show (2 : Rat) = ((2 : Nat) : Rat) from rfl, ← Rat.natCast_mul]
        rw [h1, h2]
        grind

private theorem bitLength_bounds {a : Nat} (ha : 0 < a) :
    1 ≤ bitLength a ∧ 2 ^ (bitLength a - 1) ≤ a ∧ a < 2 ^ bitLength a := by
  have h1 : 1 ≤ bitLength a := by
    refine Classical.byContradiction fun hc => ?_
    have h0 : bitLength a = 0 := by omega
    have := (MathInt.two_pow_le_iff_lt_bitLength a 0 ha).mp (by simp; omega)
    omega
  have h2 : 2 ^ (bitLength a - 1) ≤ a :=
    (MathInt.two_pow_le_iff_lt_bitLength a (bitLength a - 1) ha).mpr (by omega)
  have h3 : a < 2 ^ bitLength a := by
    refine Classical.byContradiction fun hc => ?_
    have := (MathInt.two_pow_le_iff_lt_bitLength a (bitLength a) ha).mp (by omega)
    omega
  exact ⟨h1, h2, h3⟩

private theorem bitLength_mul_two_pow {a k : Nat} (ha : 0 < a) :
    bitLength (a * 2 ^ k) = bitLength a + k := by
  have hpos : 0 < a * 2 ^ k := Nat.mul_pos ha (Nat.two_pow_pos k)
  obtain ⟨_, h2, h3⟩ := bitLength_bounds ha
  obtain ⟨_, _, _⟩ := bitLength_bounds hpos
  have hlo : 2 ^ (bitLength a - 1 + k) ≤ a * 2 ^ k := by
    rw [Nat.pow_add]; exact Nat.mul_le_mul_right _ h2
  have hhi : a * 2 ^ k < 2 ^ (bitLength a + k) := by
    rw [Nat.pow_add]; exact Nat.mul_lt_mul_of_pos_right h3 (Nat.two_pow_pos k)
  have hge : bitLength a + k ≤ bitLength (a * 2 ^ k) := by
    have := (MathInt.two_pow_le_iff_lt_bitLength (a * 2 ^ k) (bitLength a - 1 + k) hpos).mp hlo
    omega
  have hle : bitLength (a * 2 ^ k) ≤ bitLength a + k := by
    refine Classical.byContradiction fun hc => ?_
    have := (MathInt.two_pow_le_iff_lt_bitLength (a * 2 ^ k) (bitLength a + k) hpos).mpr (by omega)
    omega
  omega

private theorem floorLog2Q_eq_of_bounds {n d : Nat} {k : Int} (hn : 0 < n) (hd : 0 < d)
    (hlo : pw k ≤ (n : Rat) / (d : Rat)) (hhi : (n : Rat) / (d : Rat) < pw (k + 1)) :
    floorLog2Q n d = k := by
  obtain ⟨h1, h2⟩ := floorLog2Q_spec hn hd
  refine Classical.byContradiction fun hne => ?_
  rcases Int.lt_or_gt_of_ne hne with hlt | hgt
  · have : pw (floorLog2Q n d + 1) ≤ pw k := pw_le (by omega)
    exact absurd (rat_lt_of_lt_of_le h2 this) (Rat.not_lt.mpr hlo)
  · have : pw (k + 1) ≤ pw (floorLog2Q n d) := pw_le (by omega)
    exact absurd (rat_lt_of_lt_of_le hhi this) (Rat.not_lt.mpr h1)

private theorem floorLog2Q_mul_pw {r : Nat} {q : Int} (hr : 0 < r) :
    floorLog2Q ((r : Rat) * pw q).num.natAbs ((r : Rat) * pw q).den = floorLog2Q r 1 + q := by
  let x : Rat := (r : Rat) * pw q
  have hxp : 0 < x := Rat.mul_pos (Rat.natCast_pos.mpr hr) (pw_pos q)
  obtain ⟨hn, hd, hx⟩ := natAbs_div_den (Rat.ne_of_gt hxp)
  have hxr : (x.num.natAbs : Rat) / (x.den : Rat) = (r : Rat) * pw q := by
    rw [hx, ite_eq_right (Rat.not_lt.mpr (Rat.le_of_lt hxp))]
  obtain ⟨hlo, hhi⟩ := floorLog2Q_spec hr (by decide : 0 < 1)
  have h1 : (r : Rat) / ((1 : Nat) : Rat) = (r : Rat) := rat_div_one (r : Rat)
  rw [h1] at hlo hhi
  apply floorLog2Q_eq_of_bounds hn hd
  · rw [hxr, pw_add]
    exact Rat.mul_le_mul_of_nonneg_right hlo (Rat.le_of_lt (pw_pos q))
  · rw [hxr, show floorLog2Q r 1 + q + 1 = (floorLog2Q r 1 + 1) + q by omega, pw_add]
    exact (Rat.mul_lt_mul_right (pw_pos q)).mpr hhi

private theorem roundInt_of_rat_bounds {q1 r1 D1 : Nat} {q0 : Nat}
    (hD1 : 0 < D1) (hr1 : r1 < D1) :
    ((q0 : Rat) ≤ (q1 : Rat) + (r1 : Rat) / (D1 : Rat) ∧
      (q1 : Rat) + (r1 : Rat) / (D1 : Rat) < (q0 : Rat) + mkRat 1 2 → roundInt q1 r1 D1 = q0) ∧
    ((q0 : Rat) + mkRat 1 2 < (q1 : Rat) + (r1 : Rat) / (D1 : Rat) ∧
      (q1 : Rat) + (r1 : Rat) / (D1 : Rat) < (q0 : Rat) + 1 → roundInt q1 r1 D1 = q0 + 1) := by
  have hD1p : (0 : Rat) < (D1 : Rat) := Rat.natCast_pos.mpr hD1
  have hf0 : (0 : Rat) ≤ (r1 : Rat) / (D1 : Rat) :=
    rat_div_nonneg Rat.natCast_nonneg (Rat.le_of_lt hD1p)
  have hf1 : (r1 : Rat) / (D1 : Rat) < 1 := by
    rw [Rat.div_lt_iff hD1p, Rat.one_mul]; exact Rat.natCast_lt_natCast.mpr hr1
  have hhalf : mkRat 1 2 = (1 : Rat) / 2 := by rw [Rat.mkRat_eq_div]; rfl
  have hhalf_lt1 : mkRat 1 2 < 1 := by decide
  have hhalf_pos : (0 : Rat) < mkRat 1 2 := by decide
  constructor
  · rintro ⟨hlo, hhi⟩
    have hq_eq : q1 = q0 := by
      have h1 : (q0 : Rat) < ((q1 + 1 : Nat) : Rat) := by push_cast; grind
      have h2 : (q1 : Rat) < ((q0 + 1 : Nat) : Rat) := by
        push_cast
        have : (q1 : Rat) < (q0 : Rat) + mkRat 1 2 := by grind
        exact rat_lt_trans this (by grind)
      have h1' := Rat.natCast_lt_natCast.mp h1
      have h2' := Rat.natCast_lt_natCast.mp h2
      omega
    subst hq_eq
    have hlt : 2 * r1 < D1 := by
      have : (r1 : Rat) / (D1 : Rat) < (1 : Rat) / 2 := by rw [← hhalf]; grind
      have : ((2 * r1 : Nat) : Rat) < (D1 : Rat) := by
        rw [Rat.div_lt_iff hD1p] at this
        push_cast; grind
      exact Rat.natCast_lt_natCast.mp this
    unfold roundInt
    have h1 : ¬ (D1 < 2 * r1) := by omega
    have h2 : ¬ (2 * r1 = D1) := by omega
    simp [h1, h2]
  · rintro ⟨hlo, hhi⟩
    have hq_eq : q1 = q0 := by
      have h1 : (q0 : Rat) < ((q1 + 1 : Nat) : Rat) := by
        push_cast
        have : (q0 : Rat) < (q1 : Rat) + (r1 : Rat) / (D1 : Rat) := rat_lt_trans (by grind) hlo
        grind
      have h2 : (q1 : Rat) < ((q0 + 1 : Nat) : Rat) := by push_cast; grind
      have h1' := Rat.natCast_lt_natCast.mp h1
      have h2' := Rat.natCast_lt_natCast.mp h2
      omega
    subst hq_eq
    have hgt : D1 < 2 * r1 := by
      have : (1 : Rat) / 2 < (r1 : Rat) / (D1 : Rat) := by rw [← hhalf]; grind
      have : (D1 : Rat) < ((2 * r1 : Nat) : Rat) := by
        rw [Rat.lt_div_iff hD1p] at this
        push_cast; grind
      exact Rat.natCast_lt_natCast.mp this
    unfold roundInt
    simp [hgt]

private theorem or_one_bounds (a : Nat) :
    a ≤ a ||| 1 ∧ a ||| 1 ≤ a + 1 ∧ (a ||| 1) % 2 = 1 := by
  have hmod : a ||| 1 = if a % 2 = 1 then a else a + 1 := by
    by_cases hpar : a % 2 = 1
    · simp only [hpar, ite_true]
      apply Nat.eq_of_testBit_eq; intro i
      rw [Nat.testBit_or]
      cases i with
      | zero => simp [Nat.testBit_zero, hpar]
      | succ i => simp [Nat.testBit_succ]
    · simp only [hpar, ite_false]
      have hev : a % 2 = 0 := by omega
      apply Nat.eq_of_testBit_eq; intro i
      rw [Nat.testBit_or]
      cases i with
      | zero => simp [Nat.testBit_zero]; omega
      | succ i =>
        have hdiv : (a + 1) / 2 = a / 2 := by omega
        simp [Nat.testBit_succ, hdiv]
  rw [hmod]
  split <;> omega

private theorem floatSqrt_core {n m N M a r : Nat} {q : Int} {v y : Rat}
    (hm : 0 < m) (hN : 0 < N) (hM : 0 < M)
    (hscale : (N : Rat) / (M : Rat) * (pw q * pw q) = (n : Rat) / (m : Rat))
    (hbl_lo : 109 ≤ bitLength N - bitLength M)
    (hbl_hi : bitLength N - bitLength M ≤ 110)
    (ha_lo : a * a * M ≤ N) (ha_hi : N < (a + 1) * (a + 1) * M)
    (hr_def : r = if a * a * M ≠ N then a ||| 1 else a)
    (hv_eq : Flt.ofRat ((r : Rat) * pw q) = .fin v)
    (hy : 0 < y)
    (hy_rep : Rep binary64 y) :
    (v < y → (n : Rat) ≤ ((v + y) / 2) * ((v + y) / 2) * (m : Rat)) ∧
    (y < v → ((v + y) / 2) * ((v + y) / 2) * (m : Rat) ≤ (n : Rat)) := by
  have hMp : (0 : Rat) < (M : Rat) := Rat.natCast_pos.mpr hM
  have hmp : (0 : Rat) < (m : Rat) := Rat.natCast_pos.mpr hm
  obtain ⟨_, hNlo, hNhi⟩ := bitLength_bounds hN
  obtain ⟨_, hMlo, hMhi⟩ := bitLength_bounds hM
  have ha_ge : 2 ^ 54 ≤ a := by
    have hpow : 2 ^ 108 * M < N := by
      have h1 : 2 ^ 108 * M < 2 ^ 108 * 2 ^ bitLength M :=
        Nat.mul_lt_mul_of_pos_left hMhi (Nat.two_pow_pos 108)
      have h2 : 2 ^ 108 * 2 ^ bitLength M ≤ 2 ^ (bitLength N - 1) := by
        rw [← Nat.pow_add]
        exact Nat.pow_le_pow_right (by decide) (by omega)
      omega
    refine Classical.byContradiction fun hc => ?_
    have : a + 1 ≤ 2 ^ 54 := by omega
    have hsq : (a + 1) * (a + 1) ≤ 2 ^ 108 := by
      calc (a + 1) * (a + 1) ≤ 2 ^ 54 * 2 ^ 54 := Nat.mul_le_mul this this
        _ = 2 ^ 108 := by decide
    have := Nat.mul_le_mul_right M hsq
    omega
  have ha_lt : a + 1 < 2 ^ 56 := by
    have hpow : N < 2 ^ 111 * M := by
      have h1 : 2 ^ bitLength N ≤ 2 ^ 111 * 2 ^ (bitLength M - 1) := by
        rw [← Nat.pow_add]
        exact Nat.pow_le_pow_right (by decide) (by omega)
      have h2 : 2 ^ 111 * 2 ^ (bitLength M - 1) ≤ 2 ^ 111 * M :=
        Nat.mul_le_mul_left _ hMlo
      omega
    refine Classical.byContradiction fun hc => ?_
    have : 2 ^ 56 - 1 ≤ a := by omega
    have hsq : 2 ^ 111 ≤ (2 ^ 56 - 1) * (2 ^ 56 - 1) := by decide
    have hsq' : 2 ^ 111 ≤ a * a := Nat.le_trans hsq (Nat.mul_le_mul this this)
    have := Nat.mul_le_mul_right M hsq'
    omega
  have h_or := or_one_bounds a
  have hr_ge : 2 ^ 54 ≤ r := by rw [hr_def]; split <;> omega
  have hr_lt : r < 2 ^ 56 := by rw [hr_def]; split <;> omega
  have hr_pos : 0 < r := by omega
  have hpwq_pos : 0 < pw q := pw_pos q
  have hscale_m : (N : Rat) / (M : Rat) * (pw q * pw q) * (m : Rat) = (n : Rat) := by
    rw [hscale, Rat.div_mul_cancel (Rat.ne_of_gt hmp)]
  by_cases hexact : a * a * M = N
  · have hra : r = a := by simp [hr_def, hexact]
    subst hra
    let s : Rat := (r : Rat) * pw q
    have hsp : 0 < s := Rat.mul_pos (Rat.natCast_pos.mpr hr_pos) hpwq_pos
    have hs0 : s ≠ 0 := Rat.ne_of_gt hsp
    have hs_sq : s * s * (m : Rat) = (n : Rat) := by
      have heq : (r : Rat) * (r : Rat) = (N : Rat) / (M : Rat) := by
        rw [rat_eq_div_iff (Rat.ne_of_gt hMp)]
        exact_mod_cast hexact
      calc s * s * (m : Rat) = (r : Rat) * (r : Rat) * (pw q * pw q) * (m : Rat) := by grind
        _ = (N : Rat) / (M : Rat) * (pw q * pw q) * (m : Rat) := by rw [heq]
        _ = (n : Rat) := hscale_m
    have hnear : Rat.abs (s - v) ≤ Rat.abs (s - y) := by
      have hn' := roundMag_nearest hs0 hy_rep
      have habs : (if s < 0 then -s else s) = s := by
        rw [ite_eq_right (Rat.not_lt.mpr (Rat.le_of_lt hsp))]
      rw [habs] at hn'
      have hvv : ((Flt.roundMag s.num.natAbs s.den).1 : Rat) *
          Flt.pow2 (Flt.roundMag s.num.natAbs s.den).2 = v := by
        unfold Flt.ofRat at hv_eq
        rw [ite_eq_right hs0] at hv_eq
        dsimp only at hv_eq
        generalize Flt.roundMag s.num.natAbs s.den = RM at hv_eq ⊢
        obtain ⟨m', e'⟩ := RM
        simp only at hv_eq ⊢
        split at hv_eq
        · cases hv_eq
        · split at hv_eq
          · cases hv_eq
          · have := Flt.fin.inj hv_eq
            rw [ite_eq_right (by simpa [s] using Rat.not_lt.mpr (Rat.le_of_lt hsp))] at this
            exact this
      rwa [hvv] at hn'
    have hmid_sq : ∀ {u : Rat}, 0 ≤ u → (u * u * (m : Rat) ≤ (n : Rat) ↔ u ≤ s) ∧
        ((n : Rat) ≤ u * u * (m : Rat) ↔ s ≤ u) := by
      intro u hu
      rw [← hs_sq]
      constructor
      · constructor
        · intro h
          have h1 : u * u ≤ s * s := Rat.le_of_mul_le_mul_right h hmp
          refine Classical.byContradiction fun hc => ?_
          exact absurd (sq_lt_sq_of_nonneg (Rat.le_of_lt hsp) (rat_lt_of_not_le hc)) (Rat.not_lt.mpr h1)
        · intro h; exact Rat.mul_le_mul_of_nonneg_right (sq_le_sq_of_nonneg hu h) (Rat.le_of_lt hmp)
      · constructor
        · intro h
          have h1 : s * s ≤ u * u := Rat.le_of_mul_le_mul_right h hmp
          refine Classical.byContradiction fun hc => ?_
          exact absurd (sq_lt_sq_of_nonneg hu (rat_lt_of_not_le hc)) (Rat.not_lt.mpr h1)
        · intro h; exact Rat.mul_le_mul_of_nonneg_right (sq_le_sq_of_nonneg (Rat.le_of_lt hsp) h) (Rat.le_of_lt hmp)
    have hvp : 0 < v := by
      unfold Flt.ofRat at hv_eq
      rw [ite_eq_right hs0] at hv_eq
      dsimp only at hv_eq
      generalize Flt.roundMag s.num.natAbs s.den = RM at hv_eq
      obtain ⟨m', e'⟩ := RM
      simp only at hv_eq
      split at hv_eq
      · cases hv_eq
      · split at hv_eq
        · cases hv_eq
        · rename_i hm' _
          have hve := Flt.fin.inj hv_eq
          rw [ite_eq_right (by simpa [s] using Rat.not_lt.mpr (Rat.le_of_lt hsp))] at hve
          rw [← hve]
          have hpw : (0 : Rat) < Flt.pow2 e' := by rw [pow2_eq]; exact pw_pos e'
          exact Rat.mul_pos (Rat.natCast_pos.mpr (by omega)) hpw
    constructor
    · intro hlt
      apply (hmid_sq (by grind)).2.mpr
      unfold Rat.abs at hnear
      split at hnear <;> split at hnear <;> grind
    · intro hlt
      apply (hmid_sq (by grind)).1.mpr
      unfold Rat.abs at hnear
      split at hnear <;> split at hnear <;> grind
  · -- Inexact case: round-to-odd prevents double rounding
    have hr_eq : r = a ||| 1 := by simp [hr_def, hexact]
    have ha_lt_N : a * a * M < N := Nat.lt_of_le_of_ne ha_lo hexact
    have hr_lo : a ≤ r := by rw [hr_eq]; exact h_or.1
    have hr_hi : r ≤ a + 1 := by rw [hr_eq]; exact h_or.2.1
    have hr_odd : r % 2 = 1 := by rw [hr_eq]; exact h_or.2.2
    have h_a_par : (a % 2 = 1 ∧ r = a) ∨ (a % 2 = 0 ∧ r = a + 1) := by omega
    let k : Int := floorLog2Q r 1
    have hk_bounds : k = 54 ∨ k = 55 := by
      obtain ⟨h1, h2⟩ := floorLog2Q_spec hr_pos (by decide : 0 < 1)
      have hdiv : (r : Rat) / ((1 : Nat) : Rat) = (r : Rat) := rat_div_one (r : Rat)
      rw [hdiv] at h1 h2
      have hge54 : 54 ≤ k := by
        refine Classical.byContradiction fun hc => ?_
        have hle : pw (k + 1) ≤ pw (54 : Int) := pw_le (by omega)
        rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast] at hle
        have h54 : ((2 ^ 54 : Nat) : Rat) ≤ (r : Rat) := Rat.natCast_le_natCast.mpr hr_ge
        exact absurd (rat_lt_of_lt_of_le h2 hle) (Rat.not_lt.mpr h54)
      have hle55 : k ≤ 55 := by
        refine Classical.byContradiction fun hc => ?_
        have hle : pw (56 : Int) ≤ pw k := pw_le (by omega)
        rw [show (56 : Int) = ((56 : Nat) : Int) from rfl, pw_natCast] at hle
        have h56 : (r : Rat) < ((2 ^ 56 : Nat) : Rat) := Rat.natCast_lt_natCast.mpr hr_lt
        exact absurd (Rat.le_trans hle h1) (Rat.not_le.mpr h56)
      omega
    let x : Rat := (r : Rat) * pw q
    have hxp : 0 < x := Rat.mul_pos (Rat.natCast_pos.mpr hr_pos) hpwq_pos
    have hx0 : x ≠ 0 := Rat.ne_of_gt hxp
    obtain ⟨_, hxd, hxeq⟩ := natAbs_div_den hx0
    have hxr : (x.num.natAbs : Rat) / (x.den : Rat) = (r : Rat) * pw q := by
      rw [hxeq, ite_eq_right (Rat.not_lt.mpr (Rat.le_of_lt hxp))]
    have hflx : floorLog2Q x.num.natAbs x.den = k + q := floorLog2Q_mul_pw hr_pos
    let e : Int := max (k + q - 52) (-1074)
    have he_eq : roundExp binary64 x.num.natAbs x.den = e := by
      unfold roundExp
      rw [hflx]
      have hp : ((binary64.p - 1 : Nat) : Int) = 52 := by decide
      have ht : binary64.etiny = -1074 := by decide
      rw [hp, ht]
    let d : Int := e - q
    have hd_ge2 : 2 ≤ d := by omega
    let dN : Nat := d.toNat
    have hdN_eq : (dN : Int) = d := by omega
    have hdN_ge2 : 2 ≤ dN := by omega
    let D : Nat := 2 ^ dN
    let hD : Nat := 2 ^ (dN - 1)
    have hD_eq : D = 2 * hD := by
      calc D = 2 ^ ((dN - 1) + 1) := by show 2 ^ dN = _; congr 1; omega
        _ = 2 ^ (dN - 1) * 2 := Nat.pow_succ 2 (dN - 1)
        _ = 2 * hD := by rw [Nat.mul_comm]
    have hhD_even : hD % 2 = 0 := by
      have : hD = 2 * 2 ^ (dN - 2) := by
        calc hD = 2 ^ ((dN - 2) + 1) := by show 2 ^ (dN - 1) = _; congr 1; omega
          _ = 2 ^ (dN - 2) * 2 := Nat.pow_succ 2 (dN - 2)
          _ = 2 * 2 ^ (dN - 2) := Nat.mul_comm _ _
      omega
    have hD_pos : 0 < D := Nat.two_pow_pos dN
    have hpwe : pw e = (D : Rat) * pw q := by
      have : pw e = pw d * pw q := by rw [← pw_add]; congr 1; omega
      rw [this, ← hdN_eq, pw_natCast]
    have hx_div_e : (x.num.natAbs : Rat) / (x.den : Rat) / pw e = (r : Rat) / (D : Rat) := by
      rw [hxr, hpwe]
      have hDp : (D : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr hD_pos)
      have hqp : pw q ≠ 0 := pw_ne q
      grind
    let q0 : Nat := r / D
    let rem : Nat := r % D
    have hr_decomp : r = q0 * D + rem := by
      rw [Nat.mul_comm q0 D]; exact (Nat.div_add_mod r D).symm
    have hrem_lt : rem < D := Nat.mod_lt r hD_pos
    have hrem_odd : rem % 2 = 1 := by
      have : r = 2 * (q0 * hD) + rem := by rw [hr_decomp, hD_eq, Nat.mul_left_comm]
      omega
    have hrem_ne_hD : rem ≠ hD := by omega
    have hv_round : v = (roundInt (divPow2 x.num.natAbs x.den e).1
        (divPow2 x.num.natAbs x.den e).2.1 (divPow2 x.num.natAbs x.den e).2.2 : Rat) * pw e := by
      unfold Flt.ofRat at hv_eq
      rw [ite_eq_right hx0] at hv_eq
      dsimp only at hv_eq
      rw [roundMag_eq, he_eq] at hv_eq
      simp only at hv_eq
      split at hv_eq
      · cases hv_eq
      · split at hv_eq
        · cases hv_eq
        · have hve := Flt.fin.inj hv_eq
          rw [ite_eq_right (by simpa [x] using Rat.not_lt.mpr (Rat.le_of_lt hxp))] at hve
          rw [← hve, pow2_eq]
    obtain ⟨hD1, hr1, hQ1⟩ := divPow2_spec (n := x.num.natAbs) hxd e
    rw [hx_div_e] at hQ1
    have hq0_ratio : (r : Rat) / (D : Rat) = (q0 : Rat) + (rem : Rat) / (D : Rat) := by
      have hDp : (D : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr hD_pos)
      have h1 : (r : Rat) = (q0 : Rat) * (D : Rat) + (rem : Rat) := by exact_mod_cast hr_decomp
      rw [h1]
      grind
    rw [hq0_ratio] at hQ1
    have h_finer : ∀ {My : Nat} {Ey : Int}, My < 2 ^ 53 → -1074 ≤ Ey → Ey < e →
        (My : Rat) * pw Ey ≤ (q0 : Rat) * pw e := by
      intro My Ey hMy hEy hlt
      have he_gt : -1074 < e := by omega
      have he_norm : e = k + q - 52 := by omega
      have h1 : (My : Rat) * pw Ey ≤ pw (e + 52) := by
        have := finer_small (f := binary64) (by decide) hMy hlt
        have hp52 : ((binary64.p - 1 : Nat) : Int) = 52 := by decide
        rwa [hp52] at this
      have h2 : pw (e + 52) = ((2 ^ 52 : Nat) : Rat) * pw e := by
        rw [Int.add_comm e 52, pw_add, show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]
      have hq0_ge : 2 ^ 52 ≤ q0 := by
        have hlo_r : pw k ≤ (r : Rat) := by
          have := (floorLog2Q_spec hr_pos (by decide : 0 < 1)).1
          have h1d : (r : Rat) / ((1 : Nat) : Rat) = (r : Rat) := rat_div_one (r : Rat)
          rwa [h1d] at this
        have hpow_k : pw k = ((2 ^ 52 * D : Nat) : Rat) := by
          have hk_eq : k = ((52 + dN : Nat) : Int) := by omega
          rw [hk_eq, pw_natCast]
          have : 2 ^ (52 + dN) = 2 ^ 52 * D := Nat.pow_add 2 52 dN
          rw [this]
        rw [hpow_k] at hlo_r
        have hnat : 2 ^ 52 * D ≤ r := Rat.natCast_le_natCast.mp hlo_r
        exact (Nat.le_div_iff_mul_le hD_pos).mpr hnat
      have h3 : ((2 ^ 52 : Nat) : Rat) * pw e ≤ (q0 : Rat) * pw e :=
        Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr hq0_ge) (Rat.le_of_lt (pw_pos e))
      exact Rat.le_trans h1 (by rwa [h2])
    have hhalf_eq : mkRat 1 2 = (hD : Rat) / (D : Rat) := by
      rw [Rat.mkRat_eq_div]
      have hDp : (D : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr hD_pos)
      have hD_r : (D : Rat) = 2 * (hD : Rat) := by exact_mod_cast hD_eq
      rw [hD_r]
      grind
    rcases Nat.lt_or_gt_of_ne hrem_ne_hD with hrem_lt_hD | hrem_gt_hD
    · -- Subcase 2a: rem < hD
      have hround_eq : roundInt (divPow2 x.num.natAbs x.den e).1
          (divPow2 x.num.natAbs x.den e).2.1 (divPow2 x.num.natAbs x.den e).2.2 = q0 := by
        apply (roundInt_of_rat_bounds hD1 hr1).1
        rw [hQ1, hhalf_eq]
        constructor
        · have : (0 : Rat) ≤ (rem : Rat) / (D : Rat) :=
            rat_div_nonneg Rat.natCast_nonneg (Rat.le_of_lt (Rat.natCast_pos.mpr hD_pos))
          grind
        · have : (rem : Rat) / (D : Rat) < (hD : Rat) / (D : Rat) :=
            rat_div_lt_div_of_pos_right (Rat.natCast_lt_natCast.mpr hrem_lt_hD) (Rat.natCast_pos.mpr hD_pos)
          grind
      have hv_val : v = (q0 : Rat) * pw e := by rw [hv_round, hround_eq]
      have ha_ge_q0D : q0 * D ≤ a := by rcases h_a_par with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> omega
      have ha1_le : a + 1 ≤ q0 * D + hD := by rcases h_a_par with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> omega
      have hN_gt : (q0 * D) * (q0 * D) * M < N :=
        Nat.lt_of_le_of_lt (Nat.mul_le_mul_right M (Nat.mul_le_mul ha_ge_q0D ha_ge_q0D)) ha_lt_N
      have hN_lt : N < (q0 * D + hD) * (q0 * D + hD) * M :=
        Nat.lt_of_lt_of_le ha_hi (Nat.mul_le_mul_right M (Nat.mul_le_mul ha1_le ha1_le))
      have hv_lt_n : v * v * (m : Rat) < (n : Rat) := by
        rw [← hscale_m]
        have h1 : (q0 : Rat) * (D : Rat) * ((q0 : Rat) * (D : Rat)) < (N : Rat) / (M : Rat) := by
          rw [Rat.lt_div_iff (Rat.natCast_pos.mpr hM)]
          exact_mod_cast hN_gt
        have h2 := (Rat.mul_lt_mul_right hmp).mpr ((Rat.mul_lt_mul_right (Rat.mul_pos hpwq_pos hpwq_pos)).mpr h1)
        have heqv : v * v = (q0 : Rat) * (D : Rat) * ((q0 : Rat) * (D : Rat)) * (pw q * pw q) := by
          rw [hv_val, hpwe]; grind
        rw [heqv]; exact h2
      have hn_lt_mid : (n : Rat) < (v + pw e / 2) * (v + pw e / 2) * (m : Rat) := by
        rw [← hscale_m]
        have h1 : (N : Rat) / (M : Rat) <
            ((q0 : Rat) * (D : Rat) + (hD : Rat)) * ((q0 : Rat) * (D : Rat) + (hD : Rat)) := by
          rw [Rat.div_lt_iff (Rat.natCast_pos.mpr hM)]
          exact_mod_cast hN_lt
        have h2 := (Rat.mul_lt_mul_right hmp).mpr ((Rat.mul_lt_mul_right (Rat.mul_pos hpwq_pos hpwq_pos)).mpr h1)
        have hhalfD : pw e / 2 = (hD : Rat) * pw q := by
          rw [hpwe, show (D : Rat) = 2 * (hD : Rat) by exact_mod_cast hD_eq]; grind
        have heqm : (v + pw e / 2) * (v + pw e / 2) =
            ((q0 : Rat) * (D : Rat) + (hD : Rat)) * ((q0 : Rat) * (D : Rat) + (hD : Rat)) * (pw q * pw q) := by
          rw [hv_val, hhalfD, hpwe]; grind
        rw [heqm]; exact h2
      constructor
      · intro hvy
        have hstep : v + pw e ≤ y := by
          obtain ⟨My, Ey, hMy, hEy, hyy⟩ := hy_rep
          have hEy' : -1074 ≤ Ey := by simpa [binary64, PyLean.Binary64.Fmt.etiny] using hEy
          have hy_pos_eq : y = (My : Rat) * pw Ey := by
            rcases hyy with rfl | hneg
            · rfl
            · have : (0 : Rat) ≤ (My : Rat) * pw Ey :=
                Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos Ey))
              grind
          by_cases hle : e ≤ Ey
          · obtain ⟨t, ht⟩ := grid_multiple (M := My) hle
            rw [hy_pos_eq, ht, hv_val] at hvy ⊢
            have hlt_nat : q0 < t := Rat.natCast_lt_natCast.mp (Rat.lt_of_mul_lt_mul_right hvy (Rat.le_of_lt (pw_pos e)))
            have hle_t : ((q0 + 1 : Nat) : Rat) ≤ (t : Rat) := Rat.natCast_le_natCast.mpr (by omega)
            rw [show (q0 : Rat) * pw e + pw e = ((q0 + 1 : Nat) : Rat) * pw e by push_cast; grind]
            exact Rat.mul_le_mul_of_nonneg_right hle_t (Rat.le_of_lt (pw_pos e))
          · have := h_finer hMy hEy' (by omega)
            rw [← hy_pos_eq, ← hv_val] at this
            exact absurd hvy (Rat.not_lt.mpr this)
        have hmid_le : v + pw e / 2 ≤ (v + y) / 2 := by grind
        have hpos_m : 0 ≤ v + pw e / 2 := by
          have : 0 ≤ v := by rw [hv_val]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos e))
          have : 0 < pw e := pw_pos e
          grind
        exact Rat.le_trans (Rat.le_of_lt hn_lt_mid)
          (Rat.mul_le_mul_of_nonneg_right (sq_le_sq_of_nonneg hpos_m hmid_le) (Rat.le_of_lt hmp))
      · intro hyv
        have hmid_le : (v + y) / 2 ≤ v := by grind
        have hpos_m : 0 ≤ (v + y) / 2 := by
          have : 0 ≤ v := by rw [hv_val]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos e))
          grind
        exact Rat.le_trans
          (Rat.mul_le_mul_of_nonneg_right (sq_le_sq_of_nonneg hpos_m hmid_le) (Rat.le_of_lt hmp))
          (Rat.le_of_lt hv_lt_n)
    · -- Subcase 2b: hD < rem < D
      have hround_eq : roundInt (divPow2 x.num.natAbs x.den e).1
          (divPow2 x.num.natAbs x.den e).2.1 (divPow2 x.num.natAbs x.den e).2.2 = q0 + 1 := by
        apply (roundInt_of_rat_bounds hD1 hr1).2
        rw [hQ1, hhalf_eq]
        constructor
        · have : (hD : Rat) / (D : Rat) < (rem : Rat) / (D : Rat) :=
            rat_div_lt_div_of_pos_right (Rat.natCast_lt_natCast.mpr hrem_gt_hD) (Rat.natCast_pos.mpr hD_pos)
          grind
        · have : (rem : Rat) / (D : Rat) < 1 := by
            rw [Rat.div_lt_iff (Rat.natCast_pos.mpr hD_pos), Rat.one_mul]
            exact Rat.natCast_lt_natCast.mpr hrem_lt
          grind
      have hv_val : v = ((q0 + 1 : Nat) : Rat) * pw e := by rw [hv_round, hround_eq]
      have ha_ge_mid : q0 * D + hD ≤ a := by rcases h_a_par with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> omega
      have ha1_le_hi : a + 1 ≤ (q0 + 1) * D := by
        rw [Nat.add_mul, Nat.one_mul]
        rcases h_a_par with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> omega
      have hN_gt : (q0 * D + hD) * (q0 * D + hD) * M < N :=
        Nat.lt_of_le_of_lt (Nat.mul_le_mul_right M (Nat.mul_le_mul ha_ge_mid ha_ge_mid)) ha_lt_N
      have hN_lt : N < ((q0 + 1) * D) * ((q0 + 1) * D) * M :=
        Nat.lt_of_lt_of_le ha_hi (Nat.mul_le_mul_right M (Nat.mul_le_mul ha1_le_hi ha1_le_hi))
      have hmid_lt_n : (v - pw e / 2) * (v - pw e / 2) * (m : Rat) < (n : Rat) := by
        rw [← hscale_m]
        have h1 : ((q0 : Rat) * (D : Rat) + (hD : Rat)) * ((q0 : Rat) * (D : Rat) + (hD : Rat)) <
            (N : Rat) / (M : Rat) := by
          rw [Rat.lt_div_iff (Rat.natCast_pos.mpr hM)]
          exact_mod_cast hN_gt
        have h2 := (Rat.mul_lt_mul_right hmp).mpr ((Rat.mul_lt_mul_right (Rat.mul_pos hpwq_pos hpwq_pos)).mpr h1)
        have hhalfD : pw e / 2 = (hD : Rat) * pw q := by
          rw [hpwe, show (D : Rat) = 2 * (hD : Rat) by exact_mod_cast hD_eq]; grind
        have heqm : (v - pw e / 2) * (v - pw e / 2) =
            ((q0 : Rat) * (D : Rat) + (hD : Rat)) * ((q0 : Rat) * (D : Rat) + (hD : Rat)) * (pw q * pw q) := by
          rw [hv_val, hhalfD, hpwe]; push_cast; grind
        rw [heqm]; exact h2
      have hn_lt_v : (n : Rat) < v * v * (m : Rat) := by
        rw [← hscale_m]
        have h1 : (N : Rat) / (M : Rat) <
            ((q0 + 1 : Nat) : Rat) * (D : Rat) * (((q0 + 1 : Nat) : Rat) * (D : Rat)) := by
          rw [Rat.div_lt_iff (Rat.natCast_pos.mpr hM)]
          exact_mod_cast hN_lt
        have h2 := (Rat.mul_lt_mul_right hmp).mpr ((Rat.mul_lt_mul_right (Rat.mul_pos hpwq_pos hpwq_pos)).mpr h1)
        have heqv : v * v =
            ((q0 + 1 : Nat) : Rat) * (D : Rat) * (((q0 + 1 : Nat) : Rat) * (D : Rat)) * (pw q * pw q) := by
          rw [hv_val, hpwe]; grind
        rw [heqv]; exact h2
      constructor
      · intro hvy
        have hmid_le : v ≤ (v + y) / 2 := by grind
        have hv0 : 0 ≤ v := by rw [hv_val]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos e))
        exact Rat.le_trans (Rat.le_of_lt hn_lt_v)
          (Rat.mul_le_mul_of_nonneg_right (sq_le_sq_of_nonneg hv0 hmid_le) (Rat.le_of_lt hmp))
      · intro hyv
        have hstep : y ≤ v - pw e := by
          obtain ⟨My, Ey, hMy, hEy, hyy⟩ := hy_rep
          have hEy' : -1074 ≤ Ey := by simpa [binary64, PyLean.Binary64.Fmt.etiny] using hEy
          have hy_pos_eq : y = (My : Rat) * pw Ey := by
            rcases hyy with rfl | hneg
            · rfl
            · have : (0 : Rat) ≤ (My : Rat) * pw Ey :=
                Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos Ey))
              grind
          have hv_sub : v - pw e = (q0 : Rat) * pw e := by rw [hv_val]; push_cast; grind
          rw [hv_sub]
          by_cases hle : e ≤ Ey
          · obtain ⟨t, ht⟩ := grid_multiple (M := My) hle
            rw [hy_pos_eq, ht] at hyv ⊢
            rw [hv_val] at hyv
            have hlt_nat : t < q0 + 1 :=
              Rat.natCast_lt_natCast.mp (Rat.lt_of_mul_lt_mul_right hyv (Rat.le_of_lt (pw_pos e)))
            exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr (by omega)) (Rat.le_of_lt (pw_pos e))
          · rw [hy_pos_eq]
            exact h_finer hMy hEy' (by omega)
        have hmid_le : (v + y) / 2 ≤ v - pw e / 2 := by grind
        have hpos_m : 0 ≤ (v + y) / 2 := by
          have : 0 ≤ v := by rw [hv_val]; exact Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos e))
          grind
        exact Rat.le_trans
          (Rat.mul_le_mul_of_nonneg_right (sq_le_sq_of_nonneg hpos_m hmid_le) (Rat.le_of_lt hmp))
          (Rat.le_of_lt hmid_lt_n)

theorem floatSqrtCorrectlyRounded_proven : FloatSqrtCorrectlyRounded := by
  intro n m v y hn hm _hv hy hfs hyf
  have hy_rep : Rep binary64 y := rep_of_ofRat_eq_fin hy hyf
  let q : Int := (bitLen n - bitLen m - sqrtBitWidth) / 2
  have hq_bounds : 2 * q ≤ bitLen n - bitLen m - 109 ∧ bitLen n - bitLen m - 109 ≤ 2 * q + 1 := by
    have : sqrtBitWidth = 109 := rfl
    omega
  have hn_pos : 0 < n.natAbs := by omega
  have hm_pos : 0 < m.natAbs := by omega
  have hn_cast : (n.natAbs : Int) = n := by omega
  have hm_cast : (m.natAbs : Int) = m := by omega
  by_cases hq : q ≥ 0
  · let qN : Nat := q.toNat
    have hqN : (qN : Int) = q := by omega
    have h2qN : (2 * q).toNat = 2 * qN := by omega
    let M : Nat := m.natAbs * 2 ^ (2 * qN)
    have hM_pos : 0 < M := Nat.mul_pos hm_pos (Nat.two_pow_pos (2 * qN))
    have hM_cast : (M : Int) = m * 2 ^ (2 * q).toNat := by
      simp only [M, h2qN]; push_cast; rw [hm_cast]
    obtain ⟨a, ha_ok, ha_lo0, ha_hi0⟩ := MathInt.isqrtFloorSqrt_proven (n.natAbs / M)
    have hdiv_eq : n / (m * 2 ^ (2 * q).toNat) = ((n.natAbs / M : Nat) : Int) := by
      rw [← hM_cast, ← hn_cast]; exact (Int.natCast_ediv n.natAbs M).symm
    have hblM : bitLength M = bitLength m.natAbs + 2 * qN := bitLength_mul_two_pow hm_pos
    have hbl_lo : 109 ≤ bitLength n.natAbs - bitLength M := by unfold bitLen at hq_bounds; omega
    have hbl_hi : bitLength n.natAbs - bitLength M ≤ 110 := by unfold bitLen at hq_bounds; omega
    have ha_lo : a * a * M ≤ n.natAbs := by
      calc a * a * M ≤ (n.natAbs / M) * M := Nat.mul_le_mul_right M ha_lo0
        _ ≤ n.natAbs := Nat.div_mul_le_self n.natAbs M
    have ha_hi : n.natAbs < (a + 1) * (a + 1) * M := by
      have : n.natAbs < (n.natAbs / M + 1) * M := by
        have hdm := Nat.div_add_mod n.natAbs M
        have hml := Nat.mod_lt n.natAbs hM_pos
        rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (n.natAbs / M) M]; omega
      exact Nat.lt_of_lt_of_le this (Nat.mul_le_mul_right M ha_hi0)
    let r : Nat := if a * a * M ≠ n.natAbs then a ||| 1 else a
    have hr_eq : integerSqrtOfFracRto n (m * 2 ^ (2 * q).toNat) = .ok (r : Int) := by
      unfold integerSqrtOfFracRto isqrtInt
      rw [hdiv_eq, ha_ok]
      simp only [Functor.map, Except.map, bind, Except.bind, pure, Except.pure, r]
      have hcond : ((a : Int) * (a : Int) * (m * 2 ^ (2 * q).toNat) ≠ n) ↔ (a * a * M ≠ n.natAbs) := by
        rw [← hM_cast, ← hn_cast]; exact_mod_cast Iff.rfl
      by_cases hc : a * a * M ≠ n.natAbs
      · simp [hcond.mpr hc, hc]
      · simp [hc, show ¬ ((a : Int) * (a : Int) * (m * 2 ^ (2 * q).toNat) ≠ n) from fun h => hc (hcond.mp h)]
    have hfs' : intTrueDiv ((r : Int) * 2 ^ qN) 1 = .ok (.fin v) := by
      unfold floatSqrtOfFrac at hfs
      change (if q ≥ 0 then do
          let r ← integerSqrtOfFracRto n (m * 2 ^ (2 * q).toNat)
          intTrueDiv (r * 2 ^ q.toNat) 1
        else _) = .ok (.fin v) at hfs
      rw [ite_eq_left hq, hr_eq] at hfs
      simpa [bind, Except.bind, qN] using hfs
    have hrat_eq : (((r : Int) * 2 ^ qN : Int) : Rat) / ((1 : Int) : Rat) = (r : Rat) * pw q := by
      rw [← hqN, pw_natCast]; push_cast; exact rat_div_one _
    have hv_eq : Flt.ofRat ((r : Rat) * pw q) = .fin v := by
      unfold intTrueDiv at hfs'
      rw [ite_eq_right (by decide : (1 : Int) ≠ 0)] at hfs'
      dsimp only at hfs'
      split at hfs'
      · cases hfs'
      · rw [hrat_eq] at hfs'
        split at hfs'
        · cases hfs'
        · exact Except.ok.inj hfs'
    have hscale : (n.natAbs : Rat) / (M : Rat) * (pw q * pw q) = (n.natAbs : Rat) / (m.natAbs : Rat) := by
      have hpq : pw q = ((2 ^ qN : Nat) : Rat) := by rw [← hqN, pw_natCast]
      have hMr : (M : Rat) = (m.natAbs : Rat) * (((2 ^ qN : Nat) : Rat) * ((2 ^ qN : Nat) : Rat)) := by
        simp only [M]; push_cast
        have := congrArg (fun t : Nat => (t : Rat)) (show 2 ^ (2 * qN) = 2 ^ qN * 2 ^ qN by
          rw [show 2 * qN = qN + qN by omega, Nat.pow_add])
        push_cast at this; rw [this]
      rw [hMr, hpq]
      have hm0 : (m.natAbs : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr hm_pos)
      have hp0 : ((2 ^ qN : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos qN))
      grind
    have hres := floatSqrt_core hm_pos hn_pos hM_pos hscale hbl_lo hbl_hi ha_lo ha_hi rfl hv_eq hy hy_rep
    rwa [show ((n.natAbs : Nat) : Rat) = (n : Rat) by exact_mod_cast hn_cast,
         show ((m.natAbs : Nat) : Rat) = (m : Rat) by exact_mod_cast hm_cast] at hres
  · let pN : Nat := (-q).toNat
    have hpN : (pN : Int) = -q := by omega
    have h2pN : (-2 * q).toNat = 2 * pN := by omega
    let N : Nat := n.natAbs * 2 ^ (2 * pN)
    have hN_pos : 0 < N := Nat.mul_pos hn_pos (Nat.two_pow_pos (2 * pN))
    have hN_cast : (N : Int) = n * 2 ^ (-2 * q).toNat := by
      simp only [N, h2pN]; push_cast; rw [hn_cast]
    obtain ⟨a, ha_ok, ha_lo0, ha_hi0⟩ := MathInt.isqrtFloorSqrt_proven (N / m.natAbs)
    have hdiv_eq : (n * 2 ^ (-2 * q).toNat) / m = ((N / m.natAbs : Nat) : Int) := by
      rw [← hN_cast, ← hm_cast]; exact (Int.natCast_ediv N m.natAbs).symm
    have hblN : bitLength N = bitLength n.natAbs + 2 * pN := bitLength_mul_two_pow hn_pos
    have hbl_lo : 109 ≤ bitLength N - bitLength m.natAbs := by unfold bitLen at hq_bounds; omega
    have hbl_hi : bitLength N - bitLength m.natAbs ≤ 110 := by unfold bitLen at hq_bounds; omega
    have ha_lo : a * a * m.natAbs ≤ N := by
      calc a * a * m.natAbs ≤ (N / m.natAbs) * m.natAbs := Nat.mul_le_mul_right m.natAbs ha_lo0
        _ ≤ N := Nat.div_mul_le_self N m.natAbs
    have ha_hi : N < (a + 1) * (a + 1) * m.natAbs := by
      have : N < (N / m.natAbs + 1) * m.natAbs := by
        have hdm := Nat.div_add_mod N m.natAbs
        have hml := Nat.mod_lt N hm_pos
        rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm (N / m.natAbs) m.natAbs]; omega
      exact Nat.lt_of_lt_of_le this (Nat.mul_le_mul_right m.natAbs ha_hi0)
    let r : Nat := if a * a * m.natAbs ≠ N then a ||| 1 else a
    have hr_eq : integerSqrtOfFracRto (n * 2 ^ (-2 * q).toNat) m = .ok (r : Int) := by
      unfold integerSqrtOfFracRto isqrtInt
      rw [hdiv_eq, ha_ok]
      simp only [Functor.map, Except.map, bind, Except.bind, pure, Except.pure, r]
      have hcond : ((a : Int) * (a : Int) * m ≠ n * 2 ^ (-2 * q).toNat) ↔ (a * a * m.natAbs ≠ N) := by
        rw [← hN_cast, ← hm_cast]; exact_mod_cast Iff.rfl
      by_cases hc : a * a * m.natAbs ≠ N
      · simp [hcond.mpr hc, hc]
      · simp [hc, show ¬ ((a : Int) * (a : Int) * m ≠ n * 2 ^ (-2 * q).toNat) from fun h => hc (hcond.mp h)]
    have hfs' : intTrueDiv (r : Int) (2 ^ pN) = .ok (.fin v) := by
      unfold floatSqrtOfFrac at hfs
      change (if q ≥ 0 then _ else do
          let r ← integerSqrtOfFracRto (n * 2 ^ (-2 * q).toNat) m
          intTrueDiv r (2 ^ (-q).toNat)) = .ok (.fin v) at hfs
      rw [ite_eq_right hq, hr_eq] at hfs
      simpa [bind, Except.bind, pN] using hfs
    have hrat_eq : ((r : Int) : Rat) / ((2 ^ pN : Int) : Rat) = (r : Rat) * pw q := by
      have hpq : pw q = (((2 ^ pN : Nat) : Rat))⁻¹ := by
        rw [show q = -((pN : Nat) : Int) by omega, pw_neg, pw_natCast]
      rw [hpq, Rat.div_def]; push_cast; rfl
    have hPne : ((2 : Int) ^ pN) ≠ 0 := Int.pow_ne_zero (by decide)
    have hv_eq : Flt.ofRat ((r : Rat) * pw q) = .fin v := by
      unfold intTrueDiv at hfs'
      rw [ite_eq_right hPne] at hfs'
      dsimp only at hfs'
      split at hfs'
      · cases hfs'
      · rw [hrat_eq] at hfs'
        split at hfs'
        · cases hfs'
        · exact Except.ok.inj hfs'
    have hscale : (N : Rat) / (m.natAbs : Rat) * (pw q * pw q) = (n.natAbs : Rat) / (m.natAbs : Rat) := by
      have hpq : pw q = (((2 ^ pN : Nat) : Rat))⁻¹ := by
        rw [show q = -((pN : Nat) : Int) by omega, pw_neg, pw_natCast]
      have hNr : (N : Rat) = (n.natAbs : Rat) * (((2 ^ pN : Nat) : Rat) * ((2 ^ pN : Nat) : Rat)) := by
        simp only [N]; push_cast
        have := congrArg (fun t : Nat => (t : Rat)) (show 2 ^ (2 * pN) = 2 ^ pN * 2 ^ pN by
          rw [show 2 * pN = pN + pN by omega, Nat.pow_add])
        push_cast at this; rw [this]
      rw [hNr, hpq]
      have hm0 : (m.natAbs : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr hm_pos)
      have hp0 : ((2 ^ pN : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (Rat.natCast_pos.mpr (Nat.two_pow_pos pN))
      grind
    have hres := floatSqrt_core hm_pos hN_pos hm_pos hscale hbl_lo hbl_hi ha_lo ha_hi rfl hv_eq hy hy_rep
    rwa [show ((n.natAbs : Nat) : Rat) = (n : Rat) by exact_mod_cast hn_cast,
         show ((m.natAbs : Nat) : Rat) = (m : Rat) by exact_mod_cast hm_cast] at hres

end PyLean.CoreLibs.CalStat
