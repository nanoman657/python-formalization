import PyLean.CoreLibs.CalStat.StatSqrt
namespace PyLean.CoreLibs.CalStat
open PyLean
local macro "dk" : tactic => `(tactic| decide +kernel)
private theorem isq {n r : Nat} (h1 : r * r ≤ n) (h2 : n < (r + 1) * (r + 1)) :
    MathInt.isqrt n = .ok r := by
  obtain ⟨s, hs, _, _⟩ := MathInt.isqrtFloorSqrt_proven n
  have : s ≤ r := Classical.byContradiction fun h => by
    have := Nat.mul_le_mul (show r + 1 ≤ s by omega) (show r + 1 ≤ s by omega)
    omega
  have : r ≤ s := Classical.byContradiction fun h => by
    have := Nat.mul_le_mul (show s + 1 ≤ r by omega) (show s + 1 ≤ r by omega)
    omega
  simpa [show s = r by omega] using hs
private theorem hsq : Flt.sqrt (.fin (mkRat 4534853664170329 (2 ^ 54))) =
    .fin (mkRat 2259599813691421 (2 ^ 52)) := by
  have hnn : ¬(mkRat 4534853664170329 (2 ^ 54) < 0) := by dk
  have hf : (let q := mkRat 4534853664170329 (2 ^ 54)
    let sc := q * Flt.pow2 (2 * (64 - Flt.floorLog2 q.num.natAbs q.den / 2))
    sc.num.natAbs / sc.den) = 342643855174344956677921158107962015744 := by dk
  have hi := isq (n := 342643855174344956677921158107962015744) (r := 18510641673760122697)
    (by dk) (by dk)
  simp only [Flt.sqrt, hnn, ite_false, Flt.sqrtRat]
  dsimp only at hf ⊢
  rw [hf, hi]
  dk
private abbrev wa : Flt := .fin (mkRat 4519199627382841 (2 ^ 53))
private abbrev wb : Flt := .fin (mkRat 7813961688777515 (2 ^ 79))
private theorem vn (x y cs f1 f2 res : Flt)
    (h1 : (let sc := Flt.ldexp1 0
      [x, y].foldl (fun (s : Flt × Flt × Flt) z =>
        let z := Flt.mul z sc; let pr := dlMul z z; let sm := dlFastSum s.1 pr.hi
        (sm.hi, Flt.add s.2.1 pr.lo, Flt.add s.2.2 sm.lo)) (Flt.one, Flt.pz, Flt.pz)) = (cs, f1, f2))
    (h2 : Flt.add (Flt.sub cs Flt.one) (Flt.add f1 f2) = .fin (mkRat 4534853664170329 (2 ^ 54)))
    (h3 : (let h0 := Flt.fin (mkRat 2259599813691421 (2 ^ 52))
      let pr := dlMul (Flt.neg h0) h0; let sm := dlFastSum cs pr.hi
      let t := Flt.add (Flt.sub sm.hi Flt.one) (Flt.add (Flt.add f1 pr.lo) (Flt.add f2 sm.lo))
      Flt.div (Flt.add h0 (Flt.div t (Flt.mul Flt.two h0))) (Flt.ldexp1 0)) = res) :
    vectorNormCore [x, y] 0 = res := by
  unfold vectorNormCore
  dsimp only at h1 h3 ⊢
  simp only [Int.neg_zero] at *
  rw [h1, h2, hsq, h3]
theorem hypotCommutes_refuted : ¬ HypotCommutes := by
  intro h
  have e : ∀ x y : Flt, Flt.abs x = x → Flt.abs y = y → Flt.lt Flt.pz x = true →
      (if Flt.lt x y then y else x) = wa → (x.isNan || y.isNan) = false →
      hypot x y = vectorNormCore [x, y] 0 := by
    intro x y hx hy hp hm hnan
    unfold hypot; dsimp only; simp only [hx, hy, hp, ite_true, hm, hnan]
    unfold vectorNorm wa
    simp only [Flt.isInf, Flt.toRat, Flt.eq, Flt.pz, List.length_cons, List.length_nil,
      show Flt.frexpExp (mkRat 4519199627382841 (2 ^ 53)) = 0 by dk,
      show ¬(mkRat 4519199627382841 (2 ^ 53) = 0) by dk,
      show ¬((0 : Int) < -1023) by decide, show ¬(2 ≤ 1) by decide,
      decide_false, Bool.false_or, Bool.false_eq_true, ite_false]
  have hab : hypot wa wb = .fin (mkRat 2259599813691421 (2 ^ 52)) := by
    rw [e wa wb (by dk) (by dk) (by dk) (by dk) (by dk)]
    exact vn wa wb (.fin (mkRat 5637313043413079 (2 ^ 52))) (.fin (mkRat 2853746641036679 (2 ^ 109)))
      (.fin (mkRat (-6731999441037225) (2 ^ 105))) _ (by dk) (by dk) (by dk)
  have hba : hypot wb wa = .fin (mkRat 4519199627382843 (2 ^ 53)) := by
    rw [e wb wa (by dk) (by dk) (by dk) (by dk) (by dk)]
    exact vn wb wa (.fin (mkRat 2818656521706539 (2 ^ 51))) (.fin (mkRat 2853746641036679 (2 ^ 109)))
      (.fin (mkRat 2275199813703767 (2 ^ 105))) _ (by dk) (by dk) (by dk)
  have eq := h wa wb rfl rfl
  rw [hab, hba] at eq
  exact absurd eq (by dk)
end PyLean.CoreLibs.CalStat
