import PyLean.Decimal.Pow10Refute
import PyLean.Decimal.CContext
import PyLean.Decimal.DivisionProps

/-!
Kernel-verified refutation of `decimal-floordiv-twins-in-range` (`FloordivTwinsAgreeInRange`).
Abstracts `P`, `q`, `r`, `X`, `Y` as universally quantified `Nat`s so the Lean kernel
never reduces `10 ^ 355861594` or `10 ^ 355861603`.
-/

namespace PyLean.Decimal

open PyLean

private def pow10RangeCtx : Ctx :=
  { prec := 355861594, emin := -999999, emax := 355861594, traps := [] }

private theorem nd_le_of_lt_pow10 {q p : Nat} (hq_ne0 : q ≠ 0) (hlt : q < 10 ^ p) :
    numDigits q ≤ p :=
  Classical.byContradiction fun hgt => by
    have hge1 : p ≤ numDigits q - 1 := by omega
    have hge : 10 ^ (numDigits q - 1) ≤ q := pow_numDigits_le hq_ne0
    have hp : 10 ^ p ≤ 10 ^ (numDigits q - 1) := Nat.pow_le_pow_right (by decide) hge1
    exact Nat.not_lt.mpr (Nat.le_trans hp hge) hlt

private theorem fix_ok_in_range (c : Ctx) (q : Nat)
    (hq_ne0 : q ≠ 0) (hclamp : c.clamp = false)
    (h1 : ¬ ((numDigits q : Int) + 0 - c.prec > c.emax - c.prec + 1))
    (h2 : ¬ ((numDigits q : Int) + 0 - c.prec < c.emin - c.prec + 1))
    (h3 : ¬ ((0 : Int) < (numDigits q : Int) + 0 - c.prec)) :
    (fix c (.fin false q 0)).run [] = .ok (.fin false q 0, []) := by
  unfold fix Ctx.etiny Ctx.etop
  simp only [hq_ne0, hclamp, ↓reduceIte, h1, h2, decide_false, Bool.false_eq_true]
  rw [ite_eq_right h3]
  rfl

private theorem mpdDivmodFin_noTraps (c : Ctx) (sa : Bool) (ca : Nat) (ea : Int) (sb : Bool) (cb : Nat) (eb : Int) :
    mpdDivmodFin (noTraps c) sa ca ea sb cb eb = mpdDivmodFin c sa ca ea sb cb eb := rfl

private theorem floordiv_contradiction (c : Ctx) (P q r : Nat) (ca cb : Nat) (ea eb : Int)
    (hprec : c.prec = (P : Int)) (hemin : c.emin = -999999)
    (hemax : c.emax = (P : Int)) (hclamp : c.clamp = false) (htraps : c.traps = [])
    (hP_lo : 1 ≤ P) (hP_hi : P ≤ 999999999)
    (hca_ne : ca ≠ 0) (hcb_ne : cb ≠ 0)
    (hcb_nd : numDigits cb ≤ P)
    (hea_lo : -999999 ≤ ea) (hea_hi : ea ≤ (P : Int))
    (heb_lo : -999999 ≤ eb) (heb_hi : eb ≤ (P : Int))
    (hq_pos : 0 < q) (hq_lt : q < 10 ^ P)
    (hmpd_in : mpdDivmodFin c false ca ea false cb eb =
      some (.fin false q 0, .fin false r eb))
    (hfloorD :
      (floordivD c (.fin false ca ea) (.fin false cb eb)).run [] =
        .ok (.nan false false 0, [.invalidOperation]))
    (h : FloordivTwinsAgreeInRange) : False := by
  have hq_ne0 : q ≠ 0 := Nat.ne_of_gt hq_pos
  have hq_nd_pos : 1 ≤ numDigits q := numDigits_pos q
  have hq_nd_le : numDigits q ≤ P := nd_le_of_lt_pow10 hq_ne0 hq_lt
  have hfloorC := h c false ca ea false cb eb
    [] [.invalidOperation] (.nan false false 0)
    (by omega) (by omega) (by omega) hcb_ne hfloorD
  have h1 : ¬ ((numDigits q : Int) + 0 - c.prec > c.emax - c.prec + 1) := by omega
  have h2 : ¬ ((numDigits q : Int) + 0 - c.prec < c.emin - c.prec + 1) := by omega
  have h3 : ¬ ((0 : Int) < (numDigits q : Int) + 0 - c.prec) := by omega
  have hfix_nt : (fix (noTraps c) (.fin false q 0)).run [] = .ok (.fin false q 0, []) :=
    fix_ok_in_range (noTraps c) q hq_ne0 (by simpa [noTraps] using hclamp)
      (by simpa [noTraps] using h1) (by simpa [noTraps] using h2) (by simpa [noTraps] using h3)
  have hm_nt : mpdDivmodFin (noTraps c) false ca ea false cb eb =
      some (.fin false q 0, .fin false r eb) :=
    (mpdDivmodFin_noTraps c false ca ea false cb eb).trans hmpd_in
  have hbody : (mpdDivint (noTraps c) (.fin false ca ea) (.fin false cb eb)).run [] =
      .ok (.fin false q 0, []) := by
    unfold mpdDivint
    have hsp1 : isSpecial (.fin false ca ea) = false := rfl
    have hsp2 : isSpecial (.fin false cb eb) = false := rfl
    have hz : isZero (.fin false cb eb) = false :=
      isZero_fin false cb eb hcb_ne
    simp only [hsp1, hsp2, hz, Bool.false_or, Bool.false_eq_true, ↓reduceIte, hm_nt]
    exact hfix_nt
  have hmpdC :
      (floordivC c (.fin false ca ea) (.fin false cb eb)).run [] =
        .ok (.fin false q 0, []) := by
    unfold floordivC cOp
    rw [hbody, htraps]
    simp only [bind, Except.bind, List.foldl_nil, List.contains_nil, Bool.and_false]
    have hnone : signalMap.find? (fun _ => false) = none :=
      List.find?_eq_none.mpr (by intro _ _; simp)
    rw [hnone]
    rfl
  rw [hmpdC] at hfloorC
  cases hfloorC

private theorem mpd_at_pair (c : Ctx) (P ca cb X Y : Nat) (ea eb : Int)
    (hprec : c.prec = (P : Int)) (hca : ca ≠ 0)
    (hs : scaled ca ea cb eb = (X, Y))
    (hadj_eq : adjustedD ca ea - adjustedD cb eb = (P : Int))
    (hea_ge_eb : eb ≤ ea)
    (hlt : X / Y < 10 ^ P)
    (hpos : 0 < X / Y) :
    mpdDivmodFin c false ca ea false cb eb =
      some (.fin false (X / Y) 0, .fin false (X % Y) eb) := by
  have hnd_le : numDigits (X / Y) ≤ P := nd_le_of_lt_pow10 (Nat.ne_of_gt hpos) hlt
  have hnd_not_gt : ¬ ((numDigits (X / Y) : Int) > c.prec) := by omega
  have hnot_lt0 : ¬ ((P : Int) < 0) := by omega
  have hnot_gt_p : ¬ ((P : Int) > c.prec) := by omega
  have hmin : min ea eb = eb := by omega
  unfold mpdDivmodFin
  rw [hs]
  simp only [hadj_eq, hca, hnot_lt0, hnot_gt_p, hnd_not_gt, hmin,
    show (false != false) = false from rfl, ↓reduceIte]
  rw [ite_eq_right (by omega : ¬ (numDigits (X / Y) > c.prec))]

private theorem floordivD_of_divideD_nan (c : Ctx) (ca cb : Nat) (ea eb : Int)
    (hcb : cb ≠ 0)
    (hdivD : (divideD c (.fin false ca ea) (.fin false cb eb)).run [] =
      .ok ((.nan false false 0, .nan false false 0), [.invalidOperation])) :
    (floordivD c (.fin false ca ea) (.fin false cb eb)).run [] =
      .ok (.nan false false 0, [.invalidOperation]) := by
  unfold floordivD
  have hz : isZero (.fin false cb eb) = false := isZero_fin false cb eb hcb
  simp only [checkNans, isinfinity, decBool, hz,
    bind, StateT.bind, StateT.run, Except.bind, pure, StateT.pure, Except.pure,
    Bool.not_false, Bool.not_true, Bool.false_eq_true, ↓reduceIte, ne_eq, not_true_eq_false]
  unfold StateT.run at hdivD
  rw [hdivD]

theorem floordivTwinsAgreeInRange_refuted : ¬ FloordivTwinsAgreeInRange := by
  intro h
  have key : ∀ (c : Ctx) (P ca cb X Y : Nat) (ea eb : Int),
      c.prec = (P : Int) → c.emin = -999999 → c.emax = (P : Int) →
      c.clamp = false → c.traps = [] →
      1 ≤ P → P ≤ 999999999 →
      ca ≠ 0 → cb ≠ 0 →
      numDigits cb ≤ P →
      -999999 ≤ ea → ea ≤ (P : Int) →
      -999999 ≤ eb → eb ≤ (P : Int) →
      eb ≤ ea →
      scaled ca ea cb eb = (X, Y) →
      adjustedD ca ea - adjustedD cb eb = (P : Int) →
      0 < X / Y → X / Y < 10 ^ P →
      (divideD c (.fin false ca ea) (.fin false cb eb)).run [] =
        .ok ((.nan false false 0, .nan false false 0), [.invalidOperation]) →
      False := by
    intro c P ca cb X Y ea eb hprec hemin hemax hclamp htraps hP_lo hP_hi hca hcb hcb_nd
      hea_lo hea_hi heb_lo heb_hi hge hs hadj hpos hlt hdivD
    exact floordiv_contradiction c P (X / Y) (X % Y) ca cb ea eb
      hprec hemin hemax hclamp htraps hP_lo hP_hi hca hcb hcb_nd hea_lo hea_hi heb_lo heb_hi
      hpos hlt (mpd_at_pair c P ca cb X Y ea eb hprec hca hs hadj hge hlt hpos)
      (floordivD_of_divideD_nan c ca cb ea eb hcb hdivD) h
  have hdivD :
      (divideD pow10RangeCtx (.fin false 1 355861594) (.fin false 1000000001 (-9))).run [] =
        .ok ((.nan false false 0, .nan false false 0), [.invalidOperation]) :=
    divideD_misfire pow10RangeCtx false false 1 1000000001 355861594 (-9) _ _ false
      (by decide) (by decide) (by decide) (by decide) (by decide)
      pow10_scaled (pow10_hi_fires _ pow10_quot_bitLen) (by decide)
  have hpos : 0 < 10 ^ 355861603 / 1000000001 :=
    Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) pow10_quot_bounds.1
  exact key pow10RangeCtx 355861594 1 1000000001 (10 ^ 355861603) 1000000001 355861594 (-9)
    rfl rfl rfl rfl rfl (by decide) (by decide) (by decide) (by decide) (by decide)
    (by decide) (by decide) (by decide) (by decide) (by decide)
    pow10_scaled (by decide) hpos pow10_quot_bounds.2.2 hdivD

end PyLean.Decimal
