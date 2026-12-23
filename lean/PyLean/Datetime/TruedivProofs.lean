import PyLean.Datetime.FloatProps
import PyLean.LongObj.LongFloatOpenProofs
import PyLean.LongObj.ComplexAnnexGProofs

/-!
Proof of `TimedeltaTruedivDelta` (`datetime-timedelta-truediv-delta`).
-/

namespace PyLean.Datetime

open PyLean PyLean.MathInt PyLean.LongObj PyLean.LongObj.Cplx

private theorem bitLength_eq_log2_succ {n : Nat} (hn : n ≠ 0) : bitLength n = Nat.log2 n + 1 := by
  obtain ⟨h1, h2⟩ := log2_bounds hn
  obtain ⟨b1, b2⟩ := bitLength_bounds n (by omega)
  have ha : Nat.log2 n + 1 ≤ bitLength n := by
    by_cases h : Nat.log2 n + 1 ≤ bitLength n; · exact h
    · exfalso; have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show bitLength n ≤ Nat.log2 n by omega); omega
  have hb : bitLength n ≤ Nat.log2 n + 1 := by
    by_cases h : bitLength n ≤ Nat.log2 n + 1; · exact h
    · exfalso; have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show Nat.log2 n + 1 ≤ bitLength n - 1 by omega); omega
  omega

private theorem log2_eq_of_bitLength {n : Nat} (hn : n ≠ 0) :
    (bitLength n : Int) - 1 = Nat.log2 n := by rw [bitLength_eq_log2_succ hn]; omega

private theorem tb_lt {a i : Nat} (h : a < 2 ^ i) : a.testBit i = false := by
  rw [Nat.testBit_eq_decide_div_mod_eq, Nat.div_eq_of_lt h]; decide

private theorem tb_mod16 (x i : Nat) (hi : i < 4) : x.testBit i = (x % 16).testBit i := by
  rcases show i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 by omega with rfl | rfl | rfl | rfl <;>
    simp only [Nat.testBit_eq_decide_div_mod_eq, decide_eq_decide] <;> omega

private theorem and_mod16 (x m : Nat) (hm : m < 16) : x &&& m = (x % 16) &&& m := by
  apply Nat.eq_of_testBit_eq; intro i; rw [Nat.testBit_and, Nat.testBit_and]
  by_cases hi : i < 4
  · rw [tb_mod16 x i hi]
  · simp [tb_lt (show m < 2 ^ i by
      have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show 4 ≤ i by omega); omega)]

private theorem and_add_2p30 (x y m : Nat) (hm : m < 16) : (x + 2 ^ 30 * y) &&& m = x &&& m := by
  rw [and_mod16 _ m hm, and_mod16 x m hm,
    show (2 : Nat) ^ 30 = 16 * 2 ^ 26 by decide, Nat.mul_assoc, Nat.add_mul_mod_self_left]

private theorem or1_mod16 (x : Nat) : (x ||| 1) % 16 = (x % 16) ||| 1 := by
  apply Nat.eq_of_testBit_eq; intro i
  by_cases hi : i < 4
  · rw [← tb_mod16 (x ||| 1) i hi, Nat.testBit_or, Nat.testBit_or, tb_mod16 x i hi]
  · have hlt : (x % 16) ||| 1 < 16 := by
      have : ∀ (r : Fin 16), r.1 ||| 1 < 16 := by decide
      exact this ⟨x % 16, Nat.mod_lt x (by decide)⟩
    have hpow : 16 ≤ 2 ^ i := by
      have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show 4 ≤ i by omega); omega
    rw [tb_lt (Nat.lt_of_lt_of_le (Nat.mod_lt _ (by decide)) hpow),
        tb_lt (Nat.lt_of_lt_of_le hlt hpow)]

private theorem rl2_step : ∀ (r : Fin 16) (inx : Bool),
    let x := if inx then r.1 ||| 1 else r.1
    (if x &&& 2 ≠ 0 ∧ x &&& 5 ≠ 0 then (x + 2) - (x + 2) % 4 else x - x % 4) =
    4 * (if (r.1 % 4 > 2 || (r.1 % 4 == 2 && (inx || (r.1 / 4) % 2 == 1))) then r.1 / 4 + 1 else r.1 / 4) := by
  decide

private theorem rl3_step : ∀ (r : Fin 16) (inx : Bool),
    let x := if inx then r.1 ||| 1 else r.1
    (if x &&& 4 ≠ 0 ∧ x &&& 11 ≠ 0 then (x + 4) - (x + 4) % 8 else x - x % 8) =
    8 * (if (r.1 % 8 > 4 || (r.1 % 8 == 4 && (inx || (r.1 / 8) % 2 == 1))) then r.1 / 8 + 1 else r.1 / 8) := by
  decide

private theorem roundLow_cons (d : Nat) (t : List Nat) (extra : Nat)
    (he : extra = 2 ∨ extra = 3) (inexact : Bool) :
    val (roundLow (d ||| (if inexact then 1 else 0)) extra :: t) =
      roundLow (if inexact then val (d :: t) ||| 1 else val (d :: t)) extra := by
  have hd_eq : val ((if inexact then d ||| 1 else d) :: t) =
      if inexact then val (d :: t) ||| 1 else val (d :: t) := FloatProofs.or_sticky_head d t inexact
  rw [show d ||| (if inexact then 1 else 0) = if inexact then d ||| 1 else d by cases inexact <;> simp, ← hd_eq]
  simp only [val_cons]
  have hadd : ∀ x : Nat, roundLow (x + 2 ^ 30 * val t) extra = roundLow x extra + 2 ^ 30 * val t := fun x => by
    dsimp only [roundLow]
    rcases he with rfl | rfl
    · have hmod : (x + 2 ^ 30 * val t) % 4 = x % 4 := by
        rw [show (2 : Nat) ^ 30 = 4 * 2 ^ 28 by decide, Nat.mul_assoc, Nat.add_mul_mod_self_left]
      simp only [show (1 : Nat) <<< (2 - 1) = 2 by decide, show 3 * 2 - 1 = 5 by decide, show 2 * 2 = 4 by decide, and_add_2p30 x (val t) 2 (by decide), and_add_2p30 x (val t) 5 (by decide), hmod]
      split <;> omega
    · have hmod : (x + 2 ^ 30 * val t) % 8 = x % 8 := by
        rw [show (2 : Nat) ^ 30 = 8 * 2 ^ 27 by decide, Nat.mul_assoc, Nat.add_mul_mod_self_left]
      simp only [show (1 : Nat) <<< (3 - 1) = 4 by decide, show 3 * 4 - 1 = 11 by decide, show 2 * 4 = 8 by decide, and_add_2p30 x (val t) 4 (by decide), and_add_2p30 x (val t) 11 (by decide), hmod]
      split <;> omega
  exact (hadd _).symm

private theorem roundLow_eq_round (extra : Nat) (he : extra = 2 ∨ extra = 3)
    (Q remTotal D : Nat) (hD : 0 < D) (hrem : remTotal < D) :
    let k := 2 ^ extra
    let q := Q / k
    let r := (Q % k) * D + remTotal
    let up := 2 * r > k * D || (2 * r == k * D && q % 2 == 1)
    roundLow (if remTotal ≠ 0 then Q ||| 1 else Q) extra = k * (if up then q + 1 else q) := by
  dsimp only
  let inx := decide (remTotal ≠ 0)
  have hxm : (if remTotal ≠ 0 then Q ||| 1 else Q) % 16 = if inx then (Q % 16) ||| 1 else Q % 16 := by
    by_cases hr : remTotal ≠ 0 <;> simp [inx, hr, or1_mod16]
  have hxf : (if remTotal ≠ 0 then Q ||| 1 else Q) = 16 * (Q / 16) + (if inx then (Q % 16) ||| 1 else Q % 16) := by
    have h1 : Q ||| 1 = if Q % 2 = 0 then Q + 1 else Q := by
      apply Nat.eq_of_testBit_eq; intro i
      cases i with
      | zero => by_cases h : Q % 2 = 0 <;> simp [Nat.testBit_or, Nat.testBit_zero, h] <;> omega
      | succ m =>
        have ht : Nat.testBit 1 (m + 1) = false := tb_lt (by
          have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show 1 ≤ m + 1 by omega); omega)
        rw [Nat.testBit_or, ht, Bool.or_false]
        by_cases h : Q % 2 = 0
        · simp only [h, ite_true, Nat.testBit_eq_decide_div_mod_eq]
          rw [Nat.pow_succ', ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul, show (Q + 1) / 2 = Q / 2 by omega]
        · simp only [h, ite_false]
    have h1r : (Q % 16) ||| 1 = if Q % 2 = 0 then Q % 16 + 1 else Q % 16 := by
      have : ∀ (r : Fin 16), r.1 ||| 1 = if r.1 % 2 = 0 then r.1 + 1 else r.1 := by decide
      simpa [show (Q % 16) % 2 = Q % 2 by omega] using this ⟨Q % 16, Nat.mod_lt _ (by decide)⟩
    have h16 := Nat.div_add_mod Q 16
    by_cases hr : remTotal ≠ 0
    · rw [ite_eq_left hr, show inx = true from decide_eq_true hr, ite_eq_left rfl, h1, h1r]
      by_cases h2 : Q % 2 = 0
      · rw [ite_eq_left h2, ite_eq_left h2]; omega
      · rw [ite_eq_right h2, ite_eq_right h2]; omega
    · rw [ite_eq_right hr, show inx = false from decide_eq_false hr, ite_eq_right (by decide)]; omega
  rcases he with rfl | rfl
  · have hm : (1 : Nat) <<< (2 - 1) = 2 := by decide
    have hcond : (2 * ((Q % 4) * D + remTotal) > 4 * D ||
        (2 * ((Q % 4) * D + remTotal) == 4 * D && (Q / 4) % 2 == 1)) =
        ((Q % 16) % 4 > 2 || ((Q % 16) % 4 == 2 && (inx || ((Q % 16) / 4) % 2 == 1))) := by
      have hm4 : (Q % 16) % 4 = Q % 4 := by omega
      have hp4 : ((Q % 16) / 4) % 2 = (Q / 4) % 2 := by omega
      rw [hm4, hp4]
      by_cases hlt : Q % 4 < 2
      · have : 2 * ((Q % 4) * D + remTotal) < 4 * D := by
          have := Nat.mul_le_mul_right D (show Q % 4 ≤ 1 by omega); omega
        simp [beq_eq_false_iff_ne.2 (show Q % 4 ≠ 2 by omega),
          beq_eq_false_iff_ne.2 (show 2 * ((Q % 4) * D + remTotal) ≠ 4 * D by omega),
          show ¬ (Q % 4 > 2) by omega, show ¬ (2 * ((Q % 4) * D + remTotal) > 4 * D) by omega]
      · by_cases heq : Q % 4 = 2
        · by_cases hr0 : remTotal = 0
          · simp [heq, hr0, inx, beq_iff_eq, show 2 * (2 * D) = 4 * D by omega]
          · simp [heq, hr0, inx, show 2 * (2 * D + remTotal) > 4 * D by omega]
        · have : 2 * ((Q % 4) * D + remTotal) > 4 * D := by
            have := Nat.mul_le_mul_right D (show 3 ≤ Q % 4 by omega); omega
          simp [show Q % 4 > 2 by omega, this]
    have hs := rl2_step ⟨Q % 16, Nat.mod_lt Q (by decide)⟩ inx
    dsimp only at hs
    dsimp only [roundLow]
    rw [hm, show 3 * 2 - 1 = 5 by decide, show 2 * 2 = 4 by decide, and_mod16 _ 2 (by decide), and_mod16 _ 5 (by decide), hxm, hcond]
    have hq4 : Q / 4 = 4 * (Q / 16) + (Q % 16) / 4 := by omega
    rw [hxf]
    have hsub : ∀ z : Nat, (16 * (Q / 16) + z) - (16 * (Q / 16) + z) % 4 = 16 * (Q / 16) + (z - z % 4) := by omega
    cases hinx : inx <;> simp only [hinx, ite_true, ite_false, Bool.false_eq_true] at hs ⊢ <;>
    · split at hs
      · rename_i hc; rw [ite_eq_left hc, Nat.add_assoc, hsub, hs, hq4]; split <;> omega
      · rename_i hc; rw [ite_eq_right hc, hsub, hs, hq4]; split <;> omega
  · have hm : (1 : Nat) <<< (3 - 1) = 4 := by decide
    have hcond : (2 * ((Q % 8) * D + remTotal) > 8 * D ||
        (2 * ((Q % 8) * D + remTotal) == 8 * D && (Q / 8) % 2 == 1)) =
        ((Q % 16) % 8 > 4 || ((Q % 16) % 8 == 4 && (inx || ((Q % 16) / 8) % 2 == 1))) := by
      have hm8 : (Q % 16) % 8 = Q % 8 := by omega
      have hp8 : ((Q % 16) / 8) % 2 = (Q / 8) % 2 := by omega
      rw [hm8, hp8]
      by_cases hlt : Q % 8 < 4
      · have : 2 * ((Q % 8) * D + remTotal) < 8 * D := by
          have := Nat.mul_le_mul_right D (show Q % 8 ≤ 3 by omega); omega
        simp [beq_eq_false_iff_ne.2 (show Q % 8 ≠ 4 by omega),
          beq_eq_false_iff_ne.2 (show 2 * ((Q % 8) * D + remTotal) ≠ 8 * D by omega),
          show ¬ (Q % 8 > 4) by omega, show ¬ (2 * ((Q % 8) * D + remTotal) > 8 * D) by omega]
      · by_cases heq : Q % 8 = 4
        · by_cases hr0 : remTotal = 0
          · simp [heq, hr0, inx, beq_iff_eq, show 2 * (4 * D) = 8 * D by omega]
          · simp [heq, hr0, inx, show 2 * (4 * D + remTotal) > 8 * D by omega]
        · have : 2 * ((Q % 8) * D + remTotal) > 8 * D := by
            have := Nat.mul_le_mul_right D (show 5 ≤ Q % 8 by omega); omega
          simp [show Q % 8 > 4 by omega, this]
    have hs := rl3_step ⟨Q % 16, Nat.mod_lt Q (by decide)⟩ inx
    dsimp only at hs
    dsimp only [roundLow]
    rw [hm, show 3 * 4 - 1 = 11 by decide, show 2 * 4 = 8 by decide, and_mod16 _ 4 (by decide), and_mod16 _ 11 (by decide), hxm, hcond]
    have hq8 : Q / 8 = 2 * (Q / 16) + (Q % 16) / 8 := by omega
    rw [hxf]
    have hsub : ∀ z : Nat, (16 * (Q / 16) + z) - (16 * (Q / 16) + z) % 8 = 16 * (Q / 16) + (z - z % 8) := by omega
    cases hinx : inx <;> simp only [hinx, ite_true, ite_false, Bool.false_eq_true] at hs ⊢ <;>
    · split at hs
      · rename_i hc; rw [ite_eq_left hc, Nat.add_assoc, hsub, hs, hq8]; split <;> omega
      · rename_i hc; rw [ite_eq_right hc, hsub, hs, hq8]; split <;> omega

private theorem roundQ_exact_dyadic (neg : Bool) (q' : Nat) (e : Int)
    (helo : -1073 ≤ e) (hehi : e ≤ 970) (hq1 : 2 ^ 52 ≤ q') (hq2 : q' ≤ 2 ^ 53) :
    Dbl.roundQ neg (if e ≥ 0 then q' * 2 ^ e.toNat else q') (if e ≥ 0 then 1 else 2 ^ (-e).toNat) =
      if q' = 2 ^ 53 then Dbl.ofSign neg ((((e + 1 + 1075).toNat) <<< 52))
      else Dbl.ofSign neg ((((e + 1075).toNat) <<< 52) + (q' - 2 ^ 52)) := by
  have hp52 : (2 : Nat) ^ 52 = 4503599627370496 := by decide
  have hp53 : (2 : Nat) ^ 53 = 9007199254740992 := by decide
  have hlogq : Nat.log2 q' = 52 ∨ (q' = 2 ^ 53 ∧ Nat.log2 q' = 53) := by
    by_cases he : q' = 2 ^ 53
    · exact Or.inr ⟨he, by rw [he, log2_two_pow]⟩
    · exact Or.inl (log2_eq_of hq1 (by omega))
  by_cases hneg : e ≥ 0
  · simp only [hneg, ite_true]
    have hlog := log2_mul_two_pow (n := q') (k := e.toNat) (by omega)
    have hq0 : q' * 2 ^ e.toNat ≠ 0 := Nat.mul_ne_zero (by omega) (Nat.ne_of_gt (Nat.two_pow_pos _))
    rcases hlogq with hlg | ⟨rfl, hlg⟩
    · have hqlt : q' < 2 ^ 53 := by have := (log2_bounds (by omega : q' ≠ 0)).2; rw [hlg] at this; exact this
      rw [roundQ_step neg (q' * 2 ^ e.toNat) 1 hq0 (e - 1) e (2 * q')
        (by rw [hlog, hlg, show Nat.log2 1 = 0 by decide]; omega)
        (by by_cases he1 : e - 1 ≥ 0
            · simp only [he1, ite_true, Nat.shiftLeft_eq, Nat.one_mul]
              rw [show q' * 2 ^ e.toNat = (2 * q') * 2 ^ (e - 1).toNat by rw [show e.toNat = (e - 1).toNat + 1 by omega, Nat.pow_succ]; ac_rfl,
                Nat.mul_div_cancel _ (Nat.two_pow_pos _)]
            · have : e = 0 := by omega
              subst this; simp [Nat.shiftLeft_eq, Nat.mul_comm])
        (by simp [show 2 * q' ≥ 2 ^ 53 by omega])]
      simp [hneg, Nat.shiftLeft_eq, Nat.mul_div_cancel _ (Nat.two_pow_pos _), Nat.mul_mod_left,
        Nat.not_lt_zero _, show ¬ (0 = 2 ^ e.toNat) from Nat.ne_of_lt (Nat.two_pow_pos _),
        show q' ≠ 2 ^ 53 by omega, show ¬ (e > 971) by omega, show ¬ (q' < 2 ^ 52) by omega]
    · rw [roundQ_step neg (2 ^ 53 * 2 ^ e.toNat) 1 hq0 e (e + 1) (2 ^ 53)
        (by rw [hlog, hlg, show Nat.log2 1 = 0 by decide]; omega)
        (by simp [hneg, Nat.shiftLeft_eq, Nat.mul_div_cancel _ (Nat.two_pow_pos _)])
        (by simp)]
      have hpow : 2 ^ 53 * 2 ^ e.toNat = 2 ^ 52 * 2 ^ (e.toNat + 1) := by
        rw [show (2 : Nat) ^ 53 = 2 ^ 52 * 2 by decide, Nat.pow_succ 2 e.toNat]; ac_rfl
      simp [show e + 1 ≥ 0 by omega, Nat.shiftLeft_eq, show (e + 1).toNat = e.toNat + 1 by omega,
        hpow, Nat.mul_div_cancel _ (Nat.two_pow_pos _), Nat.mul_mod_left,
        show ¬ (0 > 2 ^ (e.toNat + 1)) by omega, show ¬ (0 = 2 ^ (e.toNat + 1)) from Nat.ne_of_lt (Nat.two_pow_pos _),
        show ¬ (e + 1 > 971) by omega, hp52]
  · simp only [hneg, ite_false]
    have hlogd := log2_two_pow (-e).toNat
    rcases hlogq with hlg | ⟨rfl, hlg⟩
    · have hqlt : q' < 2 ^ 53 := by have := (log2_bounds (by omega : q' ≠ 0)).2; rw [hlg] at this; exact this
      have hne : ((-e).toNat : Int) = -e := by omega
      rw [roundQ_step neg q' (2 ^ (-e).toNat) (by omega) (e - 1) e (2 * q')
        (by rw [hlg, hlogd]; omega)
        (by simp only [show ¬ (e - 1 ≥ 0) by omega, ite_false, Nat.shiftLeft_eq]
            rw [show (-(e - 1)).toNat = (-e).toNat + 1 by omega, Nat.pow_succ,
              show q' * (2 ^ (-e).toNat * 2) = (2 * q') * 2 ^ (-e).toNat by ac_rfl,
              Nat.mul_div_cancel _ (Nat.two_pow_pos _)])
        (by simp [show 2 * q' ≥ 2 ^ 53 by omega])]
      simp [hneg, Nat.shiftLeft_eq, Nat.mul_div_cancel _ (Nat.two_pow_pos _), Nat.mul_mod_left,
        Nat.not_lt_zero _, show ¬ (0 = 2 ^ (-e).toNat) from Nat.ne_of_lt (Nat.two_pow_pos _),
        show q' ≠ 2 ^ 53 by omega, show ¬ (e > 971) by omega, show ¬ (q' < 2 ^ 52) by omega]
    · rw [roundQ_step neg (2 ^ 53) (2 ^ (-e).toNat) (by decide) e (e + 1) (2 ^ 53)
        (by rw [hlg, hlogd]; omega)
        (by simp [hneg, Nat.shiftLeft_eq, Nat.mul_div_cancel _ (Nat.two_pow_pos _)])
        (by simp)]
      by_cases he1 : e + 1 ≥ 0
      · have : e = -1 := by omega
        subst this; simp [Nat.shiftLeft_eq, show (2 : Nat) ^ 53 = 2 ^ 52 * 2 by decide]
      · simp [he1, Nat.shiftLeft_eq, show (-e).toNat = (-(e + 1)).toNat + 1 by omega,
          Nat.pow_succ, show (2 : Nat) ^ 53 = 2 ^ 52 * 2 by decide,
          show (2 ^ 52 * 2) * 2 ^ (-(e + 1)).toNat = 2 ^ 52 * (2 ^ (-(e + 1)).toNat * 2) by ac_rfl,
          Nat.mul_div_cancel _ (Nat.mul_pos (Nat.two_pow_pos _) (by decide : 0 < 2)), Nat.mul_mod_left,
          show ¬ (e + 1 > 971) by omega, show ¬ (2 ^ 52 < 2 ^ 52) by omega]

private theorem trueDivideSlow_start (as bs : List Nat) (negate : Bool) (shift : Int)
    (x : List Nat) (inexact : Bool)
    (h : ((if shift ≤ 0 then
            let n := (-shift).toNat; let sd := n / 30
            if (as.length : Int) ≥ ssizeMax - 1 - sd then .error (.overflowError "intermediate overflow during division")
            else match longAlloc (as.length + sd + 1) with
                 | .error e => .error e
                 | .ok _ => let (r, rem) := vLshiftGo (n % 30) as 0; .ok (List.replicate sd 0 ++ r ++ [rem], false)
          else
            let n := shift.toNat; let sd := n / 30
            let (z, rem) := vRshiftGo (n % 30) (as.drop sd)
            .ok (z, rem ≠ 0 ∨ stickyOf (as.take sd) 0 ≠ 0)) : Py (List Nat × Bool)) = .ok (x, inexact)) :
    trueDivideSlow as bs negate shift =
      match xDivB (normalize x) bs inexact with
      | .error e => .error e
      | .ok (x, inexact) =>
        let xBits := numBits ⟨false, x⟩
        let extra := (max (xBits : Int) (-1021 - shift) - 53).toNat
        let x' := match x with | d :: t => roundLow (d ||| (if inexact then 1 else 0)) extra :: t | [] => []
        let dx := val x'
        let top := shift + xBits
        if top ≥ 1024 ∧ (top > 1024 ∨ dx = 2 ^ xBits) then .error divOverflow
        else if shift ≥ 0 then .ok (Dbl.roundQ negate (dx * 2 ^ shift.toNat) 1)
        else .ok (Dbl.roundQ negate dx (2 ^ (-shift).toNat)) := by
  unfold trueDivideSlow
  exact congrArg (fun st : Py (List Nat × Bool) => (
    match st with
    | .error e => .error e
    | .ok (x, inexact) =>
      match xDivB (normalize x) bs inexact with
      | .error e => .error e
      | .ok (x, inexact) =>
        let xBits := numBits ⟨false, x⟩
        let extra := (max (xBits : Int) (-1021 - shift) - 53).toNat
        let x' := match x with | d :: t => roundLow (d ||| (if inexact then 1 else 0)) extra :: t | [] => []
        let dx := val x'
        let top := shift + xBits
        if top ≥ 1024 ∧ (top > 1024 ∨ dx = 2 ^ xBits) then .error divOverflow
        else if shift ≥ 0 then .ok (Dbl.roundQ negate (dx * 2 ^ shift.toNat) 1)
        else .ok (Dbl.roundQ negate dx (2 ^ (-shift).toNat)) : Py Dbl)) h

theorem timedeltaTruedivDelta_proven : TimedeltaTruedivDelta := by
  intro a b ha hb hbnz
  refine ⟨rfl, ?_⟩
  unfold Delta.truedivDeltaPy LongObj.trueDivide
  have hB_pos : 1 ≤ b.toUs.natAbs := by omega
  have hA_lt : a.toUs.natAbs < 2 ^ 67 := by
    have : 999999999 * 86400000000 + 86400 * 1000000 < 2 ^ 67 := by decide
    unfold Delta.Valid MAX_DELTA_DAYS at ha; unfold Delta.toUs; omega
  have hB_lt : b.toUs.natAbs < 2 ^ 67 := by
    have : 999999999 * 86400000000 + 86400 * 1000000 < 2 ^ 67 := by decide
    unfold Delta.Valid MAX_DELTA_DAYS at hb; unfold Delta.toUs; omega
  let A := a.toUs.natAbs; let B := b.toUs.natAbs
  let neg := decide (a.toUs < 0) != decide (b.toUs < 0)
  have hA_ds : (Long.ofInt a.toUs).ds = digitsOf A := rfl
  have hB_ds : (Long.ofInt b.toUs).ds = digitsOf B := rfl
  have hA_neg : (Long.ofInt a.toUs).neg = decide (a.toUs < 0) := rfl
  have hB_neg : (Long.ofInt b.toUs).neg = decide (b.toUs < 0) := rfl
  dsimp only; rw [hA_ds, hB_ds, hA_neg, hB_neg]
  have hBne : (digitsOf B).length ≠ 0 := by intro h; have := digitsOf_eq_nil.1 (List.eq_nil_of_length_eq_zero h); omega
  rw [ite_eq_right hBne]
  by_cases hA0 : A = 0
  · simp [A, hA0, digitsOf_zero, Dbl.roundQ]
  · have hAne : (digitsOf A).length ≠ 0 := by intro h; have := digitsOf_eq_nil.1 (List.eq_nil_of_length_eq_zero h); omega
    rw [ite_eq_right hAne]
    by_cases hsm : isSmallForDouble (digitsOf A) = true ∧ isSmallForDouble (digitsOf B) = true
    · rw [ite_eq_left hsm]; simp only [val_digitsOf]; rfl
    · rw [ite_eq_right hsm]
      have hlen_le3 : ∀ n, n < 2 ^ 67 → (digitsOf n).length ≤ 3 := fun n hn => by
        by_cases h : (digitsOf n).length ≤ 3; · exact h
        · exfalso; have h1 := normal_digitsOf n (by intro he; rw [he] at h; simp at h)
          have := val_digitsOf n
          have htop : (digitsOf n).getLast (by intro he; rw [he] at h; simp at h) ≠ 0 := h1
          have hge : 2 ^ (30 * ((digitsOf n).length - 1)) ≤ val (digitsOf n) := by
            have hne : digitsOf n ≠ [] := by intro he; rw [he] at h; simp at h
            have heq := (List.dropLast_concat_getLast hne).symm
            have hval : val (digitsOf n) = val (digitsOf n).dropLast + 2 ^ (30 * ((digitsOf n).length - 1)) * (digitsOf n).getLast hne := by
              conv => lhs; rw [heq, val_append, List.length_dropLast]
              simp only [val_cons, val_nil, Nat.mul_zero, Nat.add_zero]
            have : 1 ≤ (digitsOf n).getLast hne := by omega
            have := Nat.mul_le_mul_left (2 ^ (30 * ((digitsOf n).length - 1))) this; rw [Nat.mul_one] at this; omega
          have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show 90 ≤ 30 * ((digitsOf n).length - 1) by omega)
          have : (2 : Nat) ^ 67 < 2 ^ 90 := by decide
          omega
      have hAlen := hlen_le3 A hA_lt; have hBlen := hlen_le3 B hB_lt
      have hdiff0_ok : ¬ (((digitsOf A).length : Int) - (digitsOf B).length > ssizeMax / 30 - 1) ∧
          ¬ (((digitsOf A).length : Int) - (digitsOf B).length < 1 - ssizeMax / 30) := by
        unfold ssizeMax
        have h263 : (2 : Int) ^ 63 = 9223372036854775808 := by decide
        omega
      have htop_eq : ∀ n, n ≠ 0 →
          ((digitsOf n).length : Int) * 30 + bitLength ((digitsOf n).getD ((digitsOf n).length - 1) 0) - 30 =
          bitLength n := fun n hn => by
        have hne : digitsOf n ≠ [] := fun he => hn (digitsOf_eq_nil.1 he)
        have heq := (List.dropLast_concat_getLast hne).symm
        have hbl : numBits (Long.ofInt n) = bitLength n := by simpa using numBits_spec n
        simp only [Long.ofInt, decide_eq_false (show ¬ ((n : Int) < 0) by omega), Int.natAbs_natCast] at hbl
        rw [heq, numBits_list] at hbl; rw [heq] at *
        simp only [List.length_append, List.length_dropLast, List.length_singleton, List.getD_eq_getElem?_getD]
        have : (digitsOf n).length - 1 = (digitsOf n).dropLast.length := by simp
        rw [this]; simp [Option.getD_some] at *; omega
      have hdiff_eq : (((digitsOf A).length : Int) - (digitsOf B).length) * 30 +
          bitLength ((digitsOf A).getD ((digitsOf A).length - 1) 0) -
          bitLength ((digitsOf B).getD ((digitsOf B).length - 1) 0) =
          (Nat.log2 A : Int) - (Nat.log2 B : Int) := by
        have e1 := htop_eq A hA0; have e2 := htop_eq B (by omega)
        have l1 := log2_eq_of_bitLength hA0; have l2 := log2_eq_of_bitLength (by omega : B ≠ 0)
        omega
      have hlgA : Nat.log2 A ≤ 66 := by
        by_cases h : Nat.log2 A ≤ 66; · exact h
        · exfalso; have := Nat.log2_self_le hA0; have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show 67 ≤ Nat.log2 A by omega); omega
      have hlgB : Nat.log2 B ≤ 66 := by
        by_cases h : Nat.log2 B ≤ 66; · exact h
        · exfalso; have := Nat.log2_self_le (by omega : B ≠ 0); have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show 67 ≤ Nat.log2 B by omega); omega
      simp only [hdiff0_ok.1, hdiff0_ok.2, ite_false, hdiff_eq,
        show ¬ ((Nat.log2 A : Int) - (Nat.log2 B : Int) > 1024) by omega,
        show ¬ ((Nat.log2 A : Int) - (Nat.log2 B : Int) < -1021 - 53 - 1) by omega,
        show max ((Nat.log2 A : Int) - (Nat.log2 B : Int)) (-1021) = (Nat.log2 A : Int) - (Nat.log2 B : Int) by omega]
      let shift : Int := (Nat.log2 A : Int) - (Nat.log2 B : Int) - 53 - 2
      have hshift_b : -121 ≤ shift ∧ shift ≤ 11 := by omega
      have ⟨hA1, hA2⟩ := log2_bounds hA0; have ⟨hB1, hB2⟩ := log2_bounds (by omega : B ≠ 0)
      have hstart : ∃ x inexact, IsDigits x ∧
          (if shift ≤ 0 then
            let n := (-shift).toNat
            let sd := n / 30
            ((if ((digitsOf A).length : Int) ≥ ssizeMax - 1 - sd then .error (.overflowError "intermediate overflow during division")
              else match longAlloc ((digitsOf A).length + sd + 1) with
                   | .error e => .error e
                   | .ok _ =>
                     let (r, rem) := vLshiftGo (n % 30) (digitsOf A) 0
                     .ok (List.replicate sd 0 ++ r ++ [rem], false)) : Py (List Nat × Bool))
          else
            let n := shift.toNat; let sd := n / 30
            let (z, rem) := vRshiftGo (n % 30) ((digitsOf A).drop sd)
            .ok (z, rem ≠ 0 ∨ stickyOf ((digitsOf A).take sd) 0 ≠ 0)) = .ok (x, inexact) ∧
          x.length ≤ 8 ∧
          val x = (if shift ≤ 0 then A * 2 ^ (-shift).toNat else A / 2 ^ shift.toNat) ∧
          (inexact = decide (if shift ≤ 0 then False else A % 2 ^ shift.toNat ≠ 0)) := by
        by_cases hs0 : shift ≤ 0
        · simp only [hs0, ite_true]
          let n := (-shift).toNat; let sd := n / 30
          have hsd : sd ≤ 4 := by omega
          have hok1 : ¬ (((digitsOf A).length : Int) ≥ ssizeMax - 1 - sd) := by
            unfold ssizeMax
            have h263 : (2 : Int) ^ 63 = 9223372036854775808 := by decide
            omega
          have hok2 : longAlloc ((digitsOf A).length + sd + 1) = .ok () := by
            unfold longAlloc maxLongDigits
            have h263 : (2 : Nat) ^ 63 = 9223372036854775808 := by decide
            rw [ite_eq_right (by omega)]
          obtain ⟨hd1, hl1, hr1, hv1⟩ := vLshiftGo_spec (Nat.mod_lt n (by decide)) (digitsOf A) 0 (digitsOf_digits A) (Nat.two_pow_pos _)
          refine ⟨List.replicate sd 0 ++ (vLshiftGo (n % 30) (digitsOf A) 0).1 ++ [(vLshiftGo (n % 30) (digitsOf A) 0).2],
            false, ?_, by rw [ite_eq_right hok1, hok2], by simp [hl1]; omega, ?_, by simp⟩
          · exact isDigits_append.2 ⟨isDigits_append.2 ⟨isDigits_replicate_zero sd, hd1⟩, isDigits_cons.2 ⟨Nat.lt_trans hr1 (Nat.pow_lt_pow_right (by decide) (by omega)), isDigits_nil⟩⟩
          · rw [val_append, val_append, val_replicate_zero, List.length_append, List.length_replicate, val_cons, val_nil, Nat.mul_zero, Nat.add_zero, hl1, Nat.zero_add]
            have : val (vLshiftGo (n % 30) (digitsOf A) 0).1 + 2 ^ (30 * (digitsOf A).length) * (vLshiftGo (n % 30) (digitsOf A) 0).2 = A * 2 ^ (n % 30) := by
              simpa [val_digitsOf] using hv1
            rw [show 30 * (sd + (digitsOf A).length) = 30 * sd + 30 * (digitsOf A).length by omega,
              Nat.pow_add, Nat.mul_assoc,
              show 2 ^ (30 * sd) * val (vLshiftGo (n % 30) (digitsOf A) 0).1 +
                  2 ^ (30 * sd) * (2 ^ (30 * (digitsOf A).length) * (vLshiftGo (n % 30) (digitsOf A) 0).2) =
                2 ^ (30 * sd) * (val (vLshiftGo (n % 30) (digitsOf A) 0).1 +
                  2 ^ (30 * (digitsOf A).length) * (vLshiftGo (n % 30) (digitsOf A) 0).2) from (Nat.mul_add ..).symm,
              this, Nat.mul_comm (2 ^ (30 * sd)), Nat.mul_assoc, ← Nat.pow_add,
              show n % 30 + 30 * sd = n by omega]
        · simp only [hs0, ite_false]
          have hsd : shift.toNat / 30 = 0 := by omega
          have hsb : shift.toNat % 30 = shift.toNat := by omega
          obtain ⟨hd1, hl1, hr1, hv1⟩ := vRshiftGo_spec (by omega : shift.toNat < 30) (digitsOf A) (digitsOf_digits A)
          refine ⟨(vRshiftGo shift.toNat (digitsOf A)).1, decide ((vRshiftGo shift.toNat (digitsOf A)).2 ≠ 0), hd1,
            by simp [hsd, hsb, stickyOf], by simp [hl1]; omega,
            by rw [val_digitsOf] at hv1
               have h2 := Nat.mul_add_div (Nat.two_pow_pos shift.toNat) (val (vRshiftGo shift.toNat (digitsOf A)).1) (vRshiftGo shift.toNat (digitsOf A)).2
               rw [Nat.div_eq_of_lt hr1, Nat.add_zero, Nat.mul_comm, hv1] at h2; exact h2.symm,
            by rw [val_digitsOf] at hv1
               have h2 := Nat.mul_add_mod (2 ^ shift.toNat) (val (vRshiftGo shift.toNat (digitsOf A)).1) (vRshiftGo shift.toNat (digitsOf A)).2
               rw [Nat.mod_eq_of_lt hr1, Nat.mul_comm, hv1] at h2; rw [h2]⟩
      obtain ⟨x, inexact, hdx, hst_eq, hxlen, hxval, hinex⟩ := hstart
      rw [trueDivideSlow_start _ _ _ _ x inexact hst_eq]; dsimp only
      let X := if shift ≤ 0 then A * 2 ^ (-shift).toNat else A / 2 ^ shift.toNat
      let Q := X / B
      let rem1 := if shift ≤ 0 then 0 else A % 2 ^ shift.toNat
      let s := if shift ≤ 0 then 0 else shift.toNat
      let D := B * 2 ^ s
      let remTotal := (X % B) * 2 ^ s + rem1
      have hX_lo : 2 ^ 54 * B ≤ X := by
        by_cases hs0 : shift ≤ 0
        · simp only [X, hs0, ite_true]
          calc 2 ^ 54 * B ≤ 2 ^ 54 * 2 ^ (Nat.log2 B + 1) := Nat.mul_le_mul_left _ (Nat.le_of_lt hB2)
            _ = 2 ^ (Nat.log2 B + 55) := by rw [← Nat.pow_add]; congr 1; omega
            _ = 2 ^ Nat.log2 A * 2 ^ (-shift).toNat := by rw [← Nat.pow_add]; congr 1; omega
            _ ≤ A * 2 ^ (-shift).toNat := Nat.mul_le_mul_right _ hA1
        · simp only [X, hs0, ite_false]
          refine (Nat.le_div_iff_mul_le (Nat.two_pow_pos _)).2 ?_
          calc 2 ^ 54 * B * 2 ^ shift.toNat ≤ 2 ^ 54 * 2 ^ (Nat.log2 B + 1) * 2 ^ shift.toNat := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.le_of_lt hB2))
            _ = 2 ^ Nat.log2 A := by rw [← Nat.pow_add, ← Nat.pow_add]; congr 1; omega
            _ ≤ A := hA1
      have hX_hi : X < 2 ^ 56 * B := by
        by_cases hs0 : shift ≤ 0
        · simp only [X, hs0, ite_true]
          calc A * 2 ^ (-shift).toNat < 2 ^ (Nat.log2 A + 1) * 2 ^ (-shift).toNat := Nat.mul_lt_mul_of_pos_right hA2 (Nat.two_pow_pos _)
            _ = 2 ^ 56 * 2 ^ Nat.log2 B := by rw [← Nat.pow_add, ← Nat.pow_add]; congr 1; omega
            _ ≤ 2 ^ 56 * B := Nat.mul_le_mul_left _ hB1
        · simp only [X, hs0, ite_false]
          refine Nat.div_lt_of_lt_mul ?_
          calc A < 2 ^ (Nat.log2 A + 1) := hA2
            _ = 2 ^ shift.toNat * (2 ^ 56 * 2 ^ Nat.log2 B) := by rw [← Nat.pow_add, ← Nat.pow_add]; congr 1; omega
            _ ≤ 2 ^ shift.toNat * (2 ^ 56 * B) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hB1)
      have hQ_lo : 2 ^ 54 ≤ Q := (Nat.le_div_iff_mul_le (by omega : 0 < B)).2 hX_lo
      have hQ_hi : Q < 2 ^ 56 := Nat.div_lt_of_lt_mul (by rw [Nat.mul_comm]; exact hX_hi)
      have hxdiv : xDivB (normalize x) (digitsOf B) inexact = .ok (digitsOf Q, decide (remTotal ≠ 0)) := by
        have hn_val : val (normalize x) = X := by rw [val_normalize, hxval]
        have hn_dig : IsDigits (normalize x) := isDigits_normalize hdx
        have hrem_iff : (inexact || decide (X % B ≠ 0)) = decide (remTotal ≠ 0) := by
          rw [hinex]; by_cases hs0 : shift ≤ 0
          · simp [hs0, remTotal, rem1, s]
          · by_cases h1 : X % B = 0 <;> by_cases h2 : A % 2 ^ shift.toNat = 0 <;> simp [hs0, remTotal, rem1, s, h1, h2, Nat.mul_eq_zero, Nat.ne_of_gt (Nat.two_pow_pos shift.toNat)]
        unfold xDivB
        by_cases hb1 : (digitsOf B).length = 1
        · simp only [hb1, ite_true]
          have hB0_eq : (digitsOf B).getD 0 0 = B := by
            have := val_digitsOf B; cases h : digitsOf B with
            | nil => rw [h] at hb1; simp at hb1
            | cons d r => rw [h] at hb1 this; cases r with | nil => simpa [val_cons] using this | cons _ _ => simp at hb1
          have hB_lt30 : B < 2 ^ 30 := by
            rw [← hB0_eq]; cases h : digitsOf B with
            | nil => simp [h] at hb1
            | cons d r => have hd := digitsOf_digits B; rw [h] at hd; simpa using (isDigits_cons.1 hd).1
          obtain ⟨hdq, _, hr_lt, hv⟩ := inplaceDivrem1_spec (by omega : 0 < B) hB_lt30 (normalize x) hn_dig
          rw [hB0_eq]
          rw [hn_val] at hv
          have hq : normalize (inplaceDivrem1 B (normalize x)).1 = digitsOf Q := by
            rw [digitsOf_normalize hdq]; congr 1; simp only [Q]; rw [hv, Nat.mul_add_div (by omega : 0 < B), Nat.div_eq_of_lt hr_lt, Nat.add_zero]
          have hr : (inplaceDivrem1 B (normalize x)).2 = X % B := by
            rw [hv, Nat.mul_add_mod, Nat.mod_eq_of_lt hr_lt]
          have hbne : (X % B != 0) = decide (X % B ≠ 0) := by by_cases h : X % B = 0 <;> simp [h]
          rw [hq, hr, hbne, hrem_iff]
        · simp only [hb1, ite_false]
          have h2 : 2 ≤ (digitsOf B).length := by omega
          have hle : (digitsOf B).length ≤ (normalize x).length := by
            by_cases h : (digitsOf B).length ≤ (normalize x).length; · exact h
            · exfalso; have hlt := val_lt hn_dig
              have hge : 2 ^ (30 * ((digitsOf B).length - 1)) ≤ B := by
                have hne : digitsOf B ≠ [] := fun he => by rw [he] at h2; simp at h2
                have heq := (List.dropLast_concat_getLast hne).symm
                have := val_digitsOf B; rw [heq, val_append, List.length_dropLast] at this
                have htp := normal_digitsOf B hne; simp only [val_cons, val_nil, Nat.mul_zero, Nat.add_zero] at this
                have : 1 ≤ (digitsOf B).getLast hne := by omega
                have := Nat.mul_le_mul_left (2 ^ (30 * ((digitsOf B).length - 1))) this; omega
              have := Nat.pow_le_pow_right (by decide : 1 ≤ 2) (show 30 * (normalize x).length ≤ 30 * ((digitsOf B).length - 1) by omega)
              omega
          have hsz : (normalize x).length + 1 ≤ maxLongDigits := by
            have := length_normalize_le x; unfold maxLongDigits
            have h263 : (2 : Nat) ^ 63 = 9223372036854775808 := by decide
            omega
          rw [xDivrem_spec hn_dig (digitsOf_digits B) (normal_digitsOf B) h2 hle hsz, hn_val, val_digitsOf]
          have he : (!(digitsOf (X % B)).isEmpty) = decide (X % B ≠ 0) := by
            cases hd : digitsOf (X % B) with
            | nil => simp [digitsOf_eq_nil.1 hd]
            | cons _ _ =>
              have hne : X % B ≠ 0 := fun h0 => by rw [digitsOf_eq_nil.2 h0] at hd; cases hd
              simp [hne]
          dsimp only; rw [he, hrem_iff]
      rw [hxdiv]; dsimp only
      have hxBits : numBits ⟨false, digitsOf Q⟩ = bitLength Q := by
        simpa [Long.ofInt, decide_eq_false (show ¬ ((Q : Int) < 0) by omega)] using numBits_spec Q
      have hxb_cases : bitLength Q = 55 ∨ bitLength Q = 56 := by
        have l1 := log2_eq_of_bitLength (by omega : Q ≠ 0)
        by_cases h55 : Q < 2 ^ 55
        · have := log2_eq_of hQ_lo h55; left; omega
        · have := log2_eq_of (by omega : 2 ^ 55 ≤ Q) hQ_hi; right; omega
      let extra := bitLength Q - 53
      have hex_cases : extra = 2 ∨ extra = 3 := by omega
      have hrem_lt : remTotal < D := by
        by_cases hs0 : shift ≤ 0 <;> simp [hs0, remTotal, rem1, s, D]
        · exact Nat.mod_lt _ (by omega)
        · have h1 := Nat.mod_lt X (by omega : 0 < B)
          have h2 := Nat.mod_lt A (Nat.two_pow_pos shift.toNat)
          have := Nat.mul_le_mul_right (2 ^ shift.toNat) (show X % B + 1 ≤ B by omega); rw [Nat.add_mul, Nat.one_mul] at this; omega
      have hdx_eq : val (match digitsOf Q with
          | d :: t => roundLow (d ||| (if decide (remTotal ≠ 0) then 1 else 0)) extra :: t
          | [] => []) = roundLow (if remTotal ≠ 0 then Q ||| 1 else Q) extra := by
        cases hq : digitsOf Q with
        | nil => exfalso; have := digitsOf_eq_nil.1 hq; omega
        | cons d t =>
          rw [roundLow_cons d t extra hex_cases (decide (remTotal ≠ 0))]
          have : val (d :: t) = Q := by rw [← hq, val_digitsOf]
          rw [this]; simp
      have hround := roundLow_eq_round extra hex_cases Q remTotal D (Nat.mul_pos (by omega) (Nat.two_pow_pos s)) hrem_lt
      have he_eq : shift + (extra : Int) = (Nat.log2 A : Int) - (Nat.log2 B : Int) - 53 + (if Q / 4 ≥ 2 ^ 53 then 1 else 0) := by
        have hp53 : (2 : Nat) ^ 53 = 9007199254740992 := by decide
        have hp55 : (2 : Nat) ^ 55 = 36028797018963968 := by decide
        rcases hxb_cases with h55 | h56
        · have hql : Q < 2 ^ 55 := by have ⟨_, h2⟩ := bitLength_bounds Q (by omega); rw [h55] at h2; exact h2
          have hq4 : ¬ Q / 4 ≥ 2 ^ 53 := by omega
          simp only [hq4, ite_false, extra, h55, shift]; omega
        · have hqg : 2 ^ 55 ≤ Q := by have ⟨h1, _⟩ := bitLength_bounds Q (by omega); rw [h56] at h1; exact h1
          have hq4 : Q / 4 ≥ 2 ^ 53 := by omega
          simp only [hq4, ite_true, extra, h56, shift]; omega
      simp only [hxBits, show max (bitLength Q : Int) (-1021 - shift) - 53 = (extra : Int) by omega, Int.toNat_natCast, hdx_eq]
      rw [ite_eq_right (fun h => by omega), hround]
      let q' := if (2 * ((Q % 2 ^ extra) * D + remTotal) > 2 ^ extra * D ||
                    (2 * ((Q % 2 ^ extra) * D + remTotal) == 2 ^ extra * D && (Q / 2 ^ extra) % 2 == 1))
                then Q / 2 ^ extra + 1 else Q / 2 ^ extra
      have hq'_b : 2 ^ 52 ≤ q' ∧ q' ≤ 2 ^ 53 := by
        have ⟨h1, h2⟩ := bitLength_bounds Q (by omega); rcases hxb_cases with h | h <;> simp only [q', extra, h] at * <;> split <;> omega
      have hscale : (if shift ≥ 0 then Dbl.roundQ neg (2 ^ extra * q' * 2 ^ shift.toNat) 1
          else Dbl.roundQ neg (2 ^ extra * q') (2 ^ (-shift).toNat)) =
        Dbl.roundQ neg (if shift + extra ≥ 0 then q' * 2 ^ (shift + extra).toNat else q')
          (if shift + extra ≥ 0 then 1 else 2 ^ (-(shift + extra)).toNat) := by
        by_cases h1 : shift ≥ 0
        · simp only [h1, show shift + extra ≥ 0 by omega, ite_true]
          rw [show (shift + extra).toNat = extra + shift.toNat by omega, Nat.pow_add]; congr 1; ac_rfl
        · by_cases h2 : shift + extra ≥ 0
          · simp only [h1, h2, ite_false, ite_true]
            rw [show 2 ^ extra * q' = (q' * 2 ^ (shift + extra).toNat) * 2 ^ (-shift).toNat by
                  rw [Nat.mul_assoc, ← Nat.pow_add, show (shift + extra).toNat + (-shift).toNat = extra by omega]; ac_rfl]
            conv => lhs; arg 3; rw [← Nat.one_mul (2 ^ (-shift).toNat)]
            rw [roundQ_mul_two_pow neg _ 1 (-shift).toNat (by decide)]
          · simp only [h1, h2, ite_false]
            rw [show 2 ^ (-shift).toNat = 2 ^ (-(shift + extra)).toNat * 2 ^ extra by
              rw [← Nat.pow_add]; congr 1; omega, Nat.mul_comm (2 ^ extra) q',
              roundQ_mul_two_pow neg q' _ extra (Nat.two_pow_pos _)]
      rw [show (if shift ≥ 0 then Except.ok (Dbl.roundQ neg (2 ^ extra * q' * 2 ^ shift.toNat) 1)
          else Except.ok (Dbl.roundQ neg (2 ^ extra * q') (2 ^ (-shift).toNat))) =
        Except.ok (if shift ≥ 0 then Dbl.roundQ neg (2 ^ extra * q' * 2 ^ shift.toNat) 1
          else Dbl.roundQ neg (2 ^ extra * q') (2 ^ (-shift).toNat)) by split <;> rfl]
      congr 1
      rw [hscale, roundQ_exact_dyadic neg q' (shift + extra) (by omega) (by omega) hq'_b.1 hq'_b.2]
      -- Match Dbl.roundQ neg A B
      have hq0_eq : (if shift + 2 ≥ 0 then (A, B <<< (shift + 2).toNat)
          else (A <<< (-(shift + 2)).toNat, B)).1 /
        (if shift + 2 ≥ 0 then (A, B <<< (shift + 2).toNat)
          else (A <<< (-(shift + 2)).toNat, B)).2 = Q / 4 := by
        by_cases h1 : shift + 2 ≥ 0
        · simp only [h1, ite_true, Nat.shiftLeft_eq]
          by_cases hs0 : shift ≤ 0
          · have hsh : shift = -2 ∨ shift = -1 ∨ shift = 0 := by omega
            simp only [X, Q, hs0, ite_true]
            rcases hsh with hsh | hsh | hsh <;> rw [hsh]
            · simp only [show (-(-2 : Int)).toNat = 2 by decide, show ((-2 : Int) + 2).toNat = 0 by decide,
                Nat.pow_zero, Nat.mul_one, show (2 : Nat) ^ 2 = 4 by decide,
                Nat.div_div_eq_div_mul, Nat.mul_div_mul_right A B (by decide : 0 < 4)]
            · simp only [show (-(-1 : Int)).toNat = 1 by decide, show ((-1 : Int) + 2).toNat = 1 by decide,
                Nat.pow_one, Nat.div_div_eq_div_mul, show B * 4 = (B * 2) * 2 by omega,
                Nat.mul_div_mul_right A (B * 2) (by decide : 0 < 2)]
            · simp only [show (-(0 : Int)).toNat = 0 by decide, show ((0 : Int) + 2).toNat = 2 by decide,
                Nat.pow_zero, Nat.mul_one, show (2 : Nat) ^ 2 = 4 by decide, Nat.div_div_eq_div_mul]
          · rw [show (shift + 2).toNat = shift.toNat + 2 by omega, Nat.pow_add, ← Nat.mul_assoc,
              ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul]
            simp [X, Q, hs0, Nat.div_div_eq_div_mul, Nat.mul_comm B (2 ^ shift.toNat)]
        · simp only [h1, ite_false, Nat.shiftLeft_eq]
          simp only [X, Q, show shift ≤ 0 by omega, ite_true, show (-shift).toNat = (-(shift + 2)).toNat + 2 by omega,
            Nat.pow_add, ← Nat.mul_assoc, show (2 : Nat) ^ 2 = 4 by decide,
            Nat.div_div_eq_div_mul, Nat.mul_div_mul_right _ B (by decide : 0 < 4)]
      rw [roundQ_step neg A B hA0 (shift + 2) (shift + extra) (Q / 4) (by omega) hq0_eq (by rw [he_eq]; split <;> omega)]
      dsimp only
      let p := if shift + extra ≥ 0 then (A, B <<< (shift + extra).toNat) else (A <<< (-(shift + extra)).toNat, B)
      let k := 2 ^ extra
      let rL := (Q % k) * D + remTotal
      let dL := k * D
      have hXeq : X = (Q / k) * (k * B) + ((Q % k) * B + X % B) := by
        have h1 := Nat.div_add_mod X B
        have h2 := Nat.div_add_mod Q k
        calc X = B * Q + X % B := h1.symm
          _ = B * (k * (Q / k) + Q % k) + X % B := by conv => lhs; arg 1; arg 2; rw [← h2]
          _ = (Q / k) * (k * B) + ((Q % k) * B + X % B) := by
            rw [Nat.mul_add, Nat.add_assoc]
            congr 1
            · ac_rfl
            · rw [Nat.mul_comm B (Q % k)]
      have hscale_f : ∃ f : Nat, 0 < f ∧ p.2 * f = dL ∧ p.1 * f = (Q / k) * dL + rL := by
        by_cases hs0 : shift ≤ 0
        · have hX : X = A * 2 ^ (-shift).toNat := by simp [X, hs0]
          have hD : D = B := by simp [D, s, hs0]
          have hrL : rL = (Q % k) * B + X % B := by simp [rL, remTotal, rem1, s, hs0, hD]
          have hdL : dL = k * B := by simp [dL, hD]
          by_cases h1 : shift + extra ≥ 0
          · refine ⟨2 ^ (-shift).toNat, Nat.two_pow_pos _, ?_, ?_⟩
            · simp only [p, h1, ite_true, Nat.shiftLeft_eq, hdL, Nat.mul_assoc, ← Nat.pow_add,
                show (shift + extra).toNat + (-shift).toNat = extra by omega, k]; exact Nat.mul_comm B _
            · simp only [p, h1, ite_true, Nat.shiftLeft_eq, hrL, hdL, ← hX]; exact hXeq
          · refine ⟨k, Nat.two_pow_pos _, ?_, ?_⟩
            · simp only [p, h1, ite_false, hdL]; exact Nat.mul_comm B k
            · simp only [p, h1, ite_false, Nat.shiftLeft_eq, hrL, hdL]
              rw [show A * 2 ^ (-(shift + extra)).toNat * k = X by
                dsimp only [k]; rw [hX, Nat.mul_assoc, ← Nat.pow_add,
                  show (-(shift + extra)).toNat + extra = (-shift).toNat by omega]]
              exact hXeq
        · have h1 : shift + extra ≥ 0 := by omega
          have hX : X = A / 2 ^ shift.toNat := by simp [X, hs0]
          have hD : D = B * 2 ^ shift.toNat := by simp [D, s, hs0]
          have hA : A = X * 2 ^ shift.toNat + A % 2 ^ shift.toNat := by
            rw [hX, Nat.mul_comm]; exact (Nat.div_add_mod A (2 ^ shift.toNat)).symm
          refine ⟨1, by decide, ?_, ?_⟩
          · simp only [p, h1, ite_true, Nat.shiftLeft_eq, Nat.mul_one, dL, hD,
              show (shift + extra).toNat = shift.toNat + extra by omega, Nat.pow_add]
            rw [Nat.mul_comm k, Nat.mul_assoc, Nat.mul_comm (2 ^ shift.toNat) k]
          · simp only [p, h1, ite_true, Nat.shiftLeft_eq, Nat.mul_one, rL, remTotal, rem1, s, hs0, ite_false, dL, hD]
            conv => lhs; rw [hA, hXeq]
            simp only [Nat.add_mul, Nat.add_assoc]
            congr 1
            · ac_rfl
            · rw [Nat.mul_assoc]
      obtain ⟨f, hfpos, hdf, hnf⟩ := hscale_f
      have hrL_lt : rL < dL := by
        have h1 : Q % k < k := Nat.mod_lt Q (Nat.two_pow_pos extra)
        have := Nat.mul_le_mul_right D (show Q % k + 1 ≤ k by omega)
        rw [Nat.add_mul, Nat.one_mul] at this; omega
      have hdiv_eq : p.1 / p.2 = Q / k := by
        have hlt : rL / dL = 0 := Nat.div_eq_of_lt hrL_lt
        rw [← Nat.mul_div_mul_right p.1 p.2 hfpos, hnf, hdf,
          Nat.mul_comm (Q / k) dL, Nat.mul_add_div (Nat.mul_pos (Nat.two_pow_pos extra) (Nat.mul_pos (by omega) (Nat.two_pow_pos s))), hlt, Nat.add_zero]
      have hmod_eq : (p.1 % p.2) * f = rL := by
        rw [← Nat.mul_mod_mul_right f p.1 p.2, hnf, hdf, Nat.mul_comm (Q / k) dL, Nat.mul_add_mod, Nat.mod_eq_of_lt hrL_lt]
      have hup_lt : decide (2 * (p.1 % p.2) > p.2) = decide (2 * rL > dL) := by
        rw [decide_eq_decide, ← hdf, ← hmod_eq, ← Nat.mul_assoc]; exact (Nat.mul_lt_mul_right hfpos).symm
      have hup_eq : (2 * (p.1 % p.2) == p.2) = (2 * rL == dL) := by
        rw [← hdf, ← hmod_eq, ← Nat.mul_assoc]
        exact Bool.eq_iff_iff.2 (by simp [Nat.mul_right_cancel_iff hfpos])
      change _ = (let q := p.1 / p.2; let r := p.1 % p.2;
              let up := 2 * r > p.2 || (2 * r == p.2 && q % 2 == 1);
              let q1 := if up then q + 1 else q;
              let (q1, e1) : Nat × Int := if q1 == 2 ^ 53 then (2 ^ 52, shift + extra + 1) else (q1, shift + extra);
              if e1 > 971 then Dbl.infOf neg else if q1 < 2 ^ 52 then Dbl.ofSign neg q1
              else Dbl.ofSign neg ((((e1 + 1075).toNat) <<< 52) + (q1 - 2 ^ 52)))
      dsimp only; simp only [hdiv_eq, hup_lt, hup_eq]
      change _ = (let (q1, e1) : Nat × Int := if q' == 2 ^ 53 then (2 ^ 52, shift + extra + 1) else (q', shift + extra);
              if e1 > 971 then Dbl.infOf neg else if q1 < 2 ^ 52 then Dbl.ofSign neg q1
              else Dbl.ofSign neg ((((e1 + 1075).toNat) <<< 52) + (q1 - 2 ^ 52)))
      by_cases heq_q : q' = 2 ^ 53
      · simp only [heq_q, beq_self_eq_true, ite_true, show ¬ (shift + extra + 1 > 971) by omega,
          show ¬ ((2 : Nat) ^ 52 < 2 ^ 52) by decide, ite_false, Nat.sub_self, Nat.add_zero]
      · simp only [beq_eq_false_iff_ne.2 heq_q, Bool.false_eq_true, heq_q, ite_false,
          show ¬ (shift + extra > 971) by omega, show ¬ (q' < 2 ^ 52) by omega]

end PyLean.Datetime
