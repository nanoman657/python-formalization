import PyLean.LongObj.IntNew
import PyLean.LongObj.ComplexDbl

/-!
Rounding and conversion lemmas supporting `PyLean.LongObj.LongFloat`:
- `roundQ_exact_frexp`: `Dbl.roundQ neg (4 * m * 2 ^ e) (2 ^ 55)` is exact when
  `2 ^ 52 ≤ m < 2 ^ 53` and `31 ≤ e ≤ 1024`.
- `val_modify_head_round4`: `halfEvenCorrection` rounds to nearest multiple of 4, ties to even.
- `roundQ_of_frexp_spec`: for `N ≥ 2 ^ 30`, the `frexpMag` rounding path matches
  `Dbl.roundQ neg N 1` (and overflows iff that is infinite).
- `frexp_val_eq`: the digit-level `frexpMag` produces the `round4` value.
- `fromDouble_mag_eq`: exactness of `fromDouble` on integral finite `Dbl`s.
-/

namespace PyLean.LongObj.FloatProofs

open PyLean PyLean.MathInt PyLean.LongObj Cplx

/-! ## Fast power-of-2 facts (never reduce `2 ^ 52`..`2 ^ 55` via `decide`) -/

private theorem two_pow_52_lt_53 : (2 : Nat) ^ 52 < 2 ^ 53 :=
  Nat.pow_lt_pow_right (by decide) (by decide)

private theorem two_pow_54_lt_55 : (2 : Nat) ^ 54 < 2 ^ 55 :=
  Nat.pow_lt_pow_right (by decide) (by decide)

private theorem four_mul_pow52 : 4 * 2 ^ 52 = 2 ^ 54 := by
  rw [show (4 : Nat) = 2 ^ 2 by rfl, ← Nat.pow_add]

private theorem four_mul_pow53 : 4 * 2 ^ 53 = 2 ^ 55 := by
  rw [show (4 : Nat) = 2 ^ 2 by rfl, ← Nat.pow_add]

private theorem two_pow_52_pos : 0 < (2 : Nat) ^ 52 := Nat.two_pow_pos 52
private theorem two_pow_53_pos : 0 < (2 : Nat) ^ 53 := Nat.two_pow_pos 53
private theorem two_pow_54_pos : 0 < (2 : Nat) ^ 54 := Nat.two_pow_pos 54
private theorem two_pow_55_pos : 0 < (2 : Nat) ^ 55 := Nat.two_pow_pos 55

/-! ## `Nat.log2` and `bitLength` helpers -/

private theorem log2_eq_of_bounds {n k : Nat} (h1 : 2 ^ k ≤ n) (h2 : n < 2 ^ (k + 1)) :
    Nat.log2 n = k := by
  have hn : 1 ≤ n := Nat.le_trans (Nat.two_pow_pos k) h1
  have hbl : bitLength n = Nat.log2 n + 1 := by
    simp [bitLength, show n ≠ 0 by omega]
  have hlt1 : k < bitLength n := (two_pow_le_iff_lt_bitLength n k hn).1 h1
  have hle2 : bitLength n ≤ k + 1 := bitLength_le_of_lt' h2
  omega

private theorem log2_mul_two_pow {n k : Nat} (hn : 1 ≤ n) :
    Nat.log2 (n * 2 ^ k) = Nat.log2 n + k := by
  have hbl : bitLength n = Nat.log2 n + 1 := by
    simp [bitLength, show n ≠ 0 by omega]
  obtain ⟨h1, h2⟩ := bitLength_bounds n hn
  rw [hbl] at h1 h2
  have hlo : 2 ^ (Nat.log2 n + k) ≤ n * 2 ^ k := by
    rw [Nat.pow_add]
    exact Nat.mul_le_mul_right _ h1
  have hhi : n * 2 ^ k < 2 ^ (Nat.log2 n + k + 1) := by
    have : Nat.log2 n + k + 1 = (Nat.log2 n + 1) + k := by omega
    rw [this, Nat.pow_add]
    exact Nat.mul_lt_mul_of_pos_right h2 (Nat.two_pow_pos k)
  exact log2_eq_of_bounds hlo hhi

private theorem log2_two_pow (k : Nat) : Nat.log2 (2 ^ k) = k := by
  apply log2_eq_of_bounds (Nat.le_refl _)
  exact Nat.pow_lt_pow_right (by decide) (Nat.lt_succ_self k)

private theorem log2_of_pos {n : Nat} (hn : 1 ≤ n) :
    bitLength n = Nat.log2 n + 1 := by
  simp [bitLength, show n ≠ 0 by omega]

/-! ## `Dbl.isInf` helper -/

private theorem isInf_infOf (neg : Bool) : Dbl.isInf (Dbl.infOf neg) = true := by
  cases neg <;> decide

/-! ## Abstract step lemmas for `Dbl.roundQ` -/

private theorem roundQ_step (neg : Bool) (num den : Nat) (hnum : num ≠ 0)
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
  unfold Dbl.roundQ
  simp only [beq_iff_eq, hnum, ite_false]
  generalize hx : max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074) = x at *
  subst he₀
  generalize hq : (if x ≥ 0 then (num, den <<< x.toNat) else (num <<< (-x).toNat, den)).1 /
                  (if x ≥ 0 then (num, den <<< x.toNat) else (num <<< (-x).toNat, den)).2 = q at *
  subst hq₀
  generalize he : (if q ≥ 2 ^ 53 then x + 1 else x) = e at *
  subst he₁
  rfl

private theorem roundQ_tail (neg : Bool) (num den : Nat) (hnum : num ≠ 0)
    (e₀ e₁ : Int) (q₀ n d : Nat)
    (he₀ : max ((Nat.log2 num : Int) - (Nat.log2 den : Int) - 53) (-1074) = e₀)
    (hq₀ : (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).1 /
           (if e₀ ≥ 0 then (num, den <<< e₀.toNat) else (num <<< (-e₀).toNat, den)).2 = q₀)
    (he₁ : (if q₀ ≥ 2 ^ 53 then e₀ + 1 else e₀) = e₁)
    (hnd : (if e₁ ≥ 0 then (num, den <<< e₁.toNat) else (num <<< (-e₁).toNat, den)) = (n, d)) :
    Dbl.roundQ neg num den =
      let q := n / d
      let r := n % d
      let up := 2 * r > d || (2 * r == d && q % 2 == 1)
      let q' := if up then q + 1 else q
      let (q', e') : Nat × Int := if q' == 2 ^ 53 then (2 ^ 52, e₁ + 1) else (q', e₁)
      if e' > 971 then Dbl.infOf neg
      else if q' < 2 ^ 52 then Dbl.ofSign neg q'
      else Dbl.ofSign neg ((((e' + 1075).toNat) <<< 52) + (q' - 2 ^ 52)) := by
  rw [roundQ_step neg num den hnum e₀ e₁ q₀ he₀ hq₀ he₁]
  dsimp only []
  rw [hnd]

private theorem roundQ_exact_frexp (neg : Bool) (m e : Nat)
    (hm1 : 2 ^ 52 ≤ m) (hm2 : m < 2 ^ 53) (he1 : 31 ≤ e) (he2 : e ≤ 1024) :
    Dbl.roundQ neg (4 * m * 2 ^ e) (2 ^ 55) =
      Dbl.ofSign neg (((e + 1022) <<< 52) + (m - 2 ^ 52)) := by
  have hm_pos : 1 ≤ m := by omega
  have hnum_eq : 4 * m * 2 ^ e = m * 2 ^ (e + 2) := by rw [Nat.pow_add]; grind
  have hnum_ne : m * 2 ^ (e + 2) ≠ 0 :=
    Nat.mul_ne_zero (by omega) (Nat.ne_of_gt (Nat.two_pow_pos _))
  have hlog_m : Nat.log2 m = 52 := log2_eq_of_bounds hm1 hm2
  have hlog_num : Nat.log2 (m * 2 ^ (e + 2)) = e + 54 := by
    rw [log2_mul_two_pow hm_pos, hlog_m]; omega
  have hlog_den : Nat.log2 (2 ^ 55) = 55 := log2_two_pow 55
  rw [hnum_eq]
  have he₀ : max ((Nat.log2 (m * 2 ^ (e + 2)) : Int) - (Nat.log2 (2 ^ 55) : Int) - 53) (-1074) =
      (e : Int) - 54 := by rw [hlog_num, hlog_den]; omega
  have hq₀ :
      (if (e : Int) - 54 ≥ 0 then (m * 2 ^ (e + 2), 2 ^ 55 <<< ((e : Int) - 54).toNat)
       else ((m * 2 ^ (e + 2)) <<< (-((e : Int) - 54)).toNat, 2 ^ 55)).1 /
      (if (e : Int) - 54 ≥ 0 then (m * 2 ^ (e + 2), 2 ^ 55 <<< ((e : Int) - 54).toNat)
       else ((m * 2 ^ (e + 2)) <<< (-((e : Int) - 54)).toNat, 2 ^ 55)).2 = 2 * m := by
    by_cases h54 : 54 ≤ e
    · have hge : (e : Int) - 54 ≥ 0 := by omega
      rw [ite_eq_left hge]
      dsimp only []
      rw [Nat.shiftLeft_eq, ← Nat.pow_add,
        show ((e : Int) - 54).toNat = e - 54 by omega,
        show e + 2 = (e + 1) + 1 by omega, show 55 + (e - 54) = e + 1 by omega, Nat.pow_succ,
        show m * (2 ^ (e + 1) * 2) = 2 * m * 2 ^ (e + 1) by grind]
      exact Nat.mul_div_cancel _ (Nat.two_pow_pos _)
    · have hnge : ¬((e : Int) - 54 ≥ 0) := by omega
      rw [ite_eq_right hnge]
      dsimp only []
      rw [Nat.shiftLeft_eq, Nat.mul_assoc, ← Nat.pow_add,
        show (-((e : Int) - 54)).toNat = 54 - e by omega,
        show e + 2 + (54 - e) = 55 + 1 by omega, Nat.pow_succ,
        show m * (2 ^ 55 * 2) = 2 * m * 2 ^ 55 by grind]
      exact Nat.mul_div_cancel _ (Nat.two_pow_pos _)
  have he₁ : (if 2 * m ≥ 2 ^ 53 then (e : Int) - 54 + 1 else (e : Int) - 54) = (e : Int) - 53 := by
    have h2m : 2 * m ≥ 2 ^ 53 := by omega
    rw [ite_eq_left h2m]; omega
  obtain ⟨k, hnd, hk⟩ : ∃ k, (if (e : Int) - 53 ≥ 0 then
        (m * 2 ^ (e + 2), 2 ^ 55 <<< ((e : Int) - 53).toNat)
      else ((m * 2 ^ (e + 2)) <<< (-((e : Int) - 53)).toNat, 2 ^ 55)) = (m * 2 ^ k, 2 ^ k) ∧
      0 < 2 ^ k := by
    by_cases h53 : 53 ≤ e
    · refine ⟨e + 2, ?_, Nat.two_pow_pos _⟩
      rw [ite_eq_left (show (e : Int) - 53 ≥ 0 by omega), Nat.shiftLeft_eq, ← Nat.pow_add,
        show ((e : Int) - 53).toNat = e - 53 by omega, show 55 + (e - 53) = e + 2 by omega]
    · refine ⟨55, ?_, Nat.two_pow_pos _⟩
      rw [ite_eq_right (show ¬((e : Int) - 53 ≥ 0) by omega), Nat.shiftLeft_eq, Nat.mul_assoc,
        ← Nat.pow_add, show (-((e : Int) - 53)).toNat = 53 - e by omega,
        show e + 2 + (53 - e) = 55 by omega]
  rw [roundQ_tail neg (m * 2 ^ (e + 2)) (2 ^ 55) hnum_ne ((e : Int) - 54) ((e : Int) - 53) (2 * m)
    (m * 2 ^ k) (2 ^ k) he₀ hq₀ he₁ hnd]
  dsimp only []
  rw [Nat.mul_div_cancel _ hk, Nat.mul_mod_left]
  rw [Nat.mul_zero, beq_eq_false_iff_ne.2 (show (0 : Nat) ≠ 2 ^ k by omega)]
  simp only [show ¬(0 > 2 ^ k) by omega, decide_false, Bool.false_and, Bool.false_or,
    Bool.false_eq_true, ite_false, beq_iff_eq, show ¬(m = 2 ^ 53) by omega,
    show ¬((e : Int) - 53 > 971) by omega, show ¬(m < 2 ^ 52) by omega]
  rw [show ((e : Int) - 53 + 1075).toNat = e + 1022 by omega]

/-! ## `round4` and `halfEvenCorrection` -/

/-- Rounding a natural number to the nearest multiple of 4, ties to even (multiple of 8). -/
def round4 (k : Nat) : Nat :=
  let q := k / 4
  let r := k % 4
  let up := r > 2 || (r == 2 && q % 2 == 1)
  4 * (if up then q + 1 else q)

def halfEvenCorr (i : Nat) : Int := ([0, -1, -2, 1, 0, -1, 2, 1] : List Int).getD i 0

private theorem nat_or_one (n : Nat) : n ||| 1 = if n % 2 = 0 then n + 1 else n := by
  by_cases h2 : n % 2 = 0
  · simp only [h2, ite_true]
    have heq : n = (n / 2) * 2 := by omega
    rw [heq]
    have := shl_or (n / 2) 1 1 (by decide)
    rw [Nat.shiftLeft_eq] at this
    simpa [Nat.mul_comm] using this
  · have h1 : n % 2 = 1 := by omega
    simp only [h1, show ¬(1 = 0) by decide, ite_false]
    have heq : n = (n / 2) * 2 + 1 := by omega
    have hso : (n / 2) * 2 ||| 1 = (n / 2) * 2 + 1 := by
      have := shl_or (n / 2) 1 1 (by decide)
      rwa [Nat.shiftLeft_eq] at this
    rw [heq, ← hso, Nat.or_assoc, Nat.or_self]

theorem corr_spec (k : Nat) :
    ((k : Int) + halfEvenCorr (k &&& 7)).toNat = round4 k := by
  have hmod : k &&& 7 = k % 8 := Nat.and_two_pow_sub_one_eq_mod k 3
  rw [hmod]
  unfold round4 halfEvenCorr
  dsimp only []
  have hq : k / 4 = 2 * (k / 8) + (k % 8) / 4 := by omega
  have hr : k % 4 = (k % 8) % 4 := by omega
  have h : k % 8 = 0 ∨ k % 8 = 1 ∨ k % 8 = 2 ∨ k % 8 = 3 ∨
           k % 8 = 4 ∨ k % 8 = 5 ∨ k % 8 = 6 ∨ k % 8 = 7 := by omega
  rcases h with h|h|h|h|h|h|h|h <;> simp [hq, hr, h] <;> omega

theorem val_modify_head_round4 (d : Nat) (t : List Nat) :
    val ((((d : Int) + halfEvenCorr (d &&& 7)).toNat) :: t) =
      round4 (val (d :: t)) := by
  rw [val_cons, val_cons, corr_spec]
  unfold round4
  dsimp only []
  have hq : (d + 2 ^ 30 * val t) / 4 = d / 4 + 2 ^ 28 * val t := by
    rw [show (2 : Nat) ^ 30 = 4 * 2 ^ 28 by decide, Nat.mul_assoc,
      Nat.add_mul_div_left _ _ (by decide)]
  have hr : (d + 2 ^ 30 * val t) % 4 = d % 4 := by
    rw [show (2 : Nat) ^ 30 = 4 * 2 ^ 28 by decide, Nat.mul_assoc,
      Nat.add_mul_mod_self_left]
  have hq2 : (d / 4 + 2 ^ 28 * val t) % 2 = (d / 4) % 2 := by
    rw [show (2 : Nat) ^ 28 = 2 * 2 ^ 27 by decide, Nat.mul_assoc,
      Nat.add_mul_mod_self_left]
  rw [hq, hr, hq2]
  cases (decide (d % 4 > 2) || (d % 4 == 2 && (d / 4) % 2 == 1)) <;> simp <;> omega

theorem round4_or_sticky (Q remTotal s : Nat) (hrem : remTotal < 2 ^ s) :
    let q := Q / 4
    let r := (Q % 4) * 2 ^ s + remTotal
    let up := 2 * r > 2 ^ (s + 2) || (2 * r == 2 ^ (s + 2) && q % 2 == 1)
    round4 (if remTotal ≠ 0 then Q ||| 1 else Q) = 4 * (if up then q + 1 else q) := by
  have hpow : 2 ^ (s + 2) = 4 * 2 ^ s := by rw [Nat.pow_add]; grind
  have hpos : 0 < 2 ^ s := Nat.two_pow_pos s
  dsimp only []
  rw [hpow]
  have hQ : Q % 4 = 0 ∨ Q % 4 = 1 ∨ Q % 4 = 2 ∨ Q % 4 = 3 := by omega
  by_cases hr0 : remTotal = 0
  · simp only [hr0, ne_eq, not_true_eq_false, ite_false, Nat.add_zero]
    unfold round4
    dsimp only []
    rcases hQ with h|h|h|h
    · simp [h, show ¬(0 = 4 * 2 ^ s) by omega]
    · simp [h, show ¬(4 * 2 ^ s < 2 * 2 ^ s) by omega, show ¬(2 * 2 ^ s = 4 * 2 ^ s) by omega]
    · simp [h, show 2 * (2 * 2 ^ s) = 4 * 2 ^ s by omega]
    · simp [h, show 4 * 2 ^ s < 2 * (3 * 2 ^ s) by omega]
  · have hrpos : 1 ≤ remTotal := by omega
    simp only [hr0, ne_eq, not_false_eq_true, ite_true, nat_or_one]
    unfold round4
    dsimp only []
    rcases hQ with h|h|h|h
    · have h2 : Q % 2 = 0 := by omega
      simp only [h2, ite_true, h, Nat.zero_mul, Nat.zero_add,
        show (Q + 1) / 4 = Q / 4 by omega, show (Q + 1) % 4 = 1 by omega]
      simp [show ¬(4 * 2 ^ s < 2 * remTotal) by omega, show ¬(2 * remTotal = 4 * 2 ^ s) by omega]
    · have h2 : Q % 2 ≠ 0 := by omega
      simp only [h2, ite_false, h, Nat.one_mul]
      simp [show ¬(4 * 2 ^ s < 2 * (2 ^ s + remTotal)) by omega,
        show ¬(2 * (2 ^ s + remTotal) = 4 * 2 ^ s) by omega]
    · have h2 : Q % 2 = 0 := by omega
      simp only [h2, ite_true, h,
        show (Q + 1) / 4 = Q / 4 by omega, show (Q + 1) % 4 = 3 by omega]
      simp [show 4 * 2 ^ s < 2 * (2 * 2 ^ s + remTotal) by omega]
    · have h2 : Q % 2 ≠ 0 := by omega
      simp only [h2, ite_false, h]
      simp [show 4 * 2 ^ s < 2 * (3 * 2 ^ s + remTotal) by omega]

theorem round4_mul_two (N : Nat) :
    let q := N / 2
    let r := N % 2
    let up := 2 * r > 2 || (2 * r == 2 && q % 2 == 1)
    round4 (2 * N) = 4 * (if up then q + 1 else q) := by
  dsimp only []
  unfold round4
  dsimp only []
  have h : N % 4 = 0 ∨ N % 4 = 1 ∨ N % 4 = 2 ∨ N % 4 = 3 := by omega
  rcases h with h|h|h|h <;> simp [show (2 * N) / 4 = N / 2 by omega,
    show (2 * N) % 4 = 2 * (N % 2) by omega] <;> omega

theorem round4_mul_four (N : Nat) :
    round4 (4 * N) = 4 * N := by
  unfold round4
  simp

theorem round4_bounds {k : Nat} (h1 : 2 ^ 54 ≤ k) (h2 : k < 2 ^ 55) :
    2 ^ 54 ≤ round4 k ∧ round4 k ≤ 2 ^ 55 ∧ round4 k % 4 = 0 := by
  unfold round4
  dsimp only []
  refine ⟨?_, ?_, by omega⟩
  · by_cases h : (decide (k % 4 > 2) || (k % 4 == 2 && (k / 4) % 2 == 1)) = true <;>
      simp [h] <;> omega
  · by_cases h : (decide (k % 4 > 2) || (k % 4 == 2 && (k / 4) % 2 == 1)) = true <;>
      simp [h] <;> omega

/-! ## List `val` helpers for `take`/`drop`/`replicate`/`append` -/

theorem val_append (a b : List Nat) :
    val (a ++ b) = val a + 2 ^ (30 * a.length) * val b := by
  induction a with
  | nil => simp [val_nil]
  | cons x xs ih =>
    simp only [List.cons_append, val_cons, ih, List.length_cons]
    have e : 2 ^ (30 * (xs.length + 1)) = 2 ^ 30 * 2 ^ (30 * xs.length) := by
      rw [show 30 * (xs.length + 1) = 30 + 30 * xs.length by omega, Nat.pow_add]
    rw [e]; grind

theorem val_replicate_zero (n : Nat) : val (List.replicate n 0) = 0 := by
  induction n with
  | zero => simp [val_nil]
  | succ k ih => simp [List.replicate_succ, val_cons, ih]

theorem val_lt_pow {l : List Nat} (hl : IsDigits l) : val l < 2 ^ (30 * l.length) := by
  induction l with
  | nil => simp [val_nil]
  | cons x xs ih =>
    have ⟨hx, hxs⟩ := isDigits_cons.1 hl
    have h1 := ih hxs
    rw [val_cons, List.length_cons, show 30 * (xs.length + 1) = 30 + 30 * xs.length by omega, Nat.pow_add]
    have hm : 2 ^ 30 * (val xs + 1) ≤ 2 ^ 30 * 2 ^ (30 * xs.length) :=
      Nat.mul_le_mul_left _ h1
    have : 2 ^ 30 * (val xs + 1) = 2 ^ 30 + 2 ^ 30 * val xs := by grind
    omega

theorem val_take_drop (ds : List Nat) (sd : Nat) (hds : IsDigits ds) :
    val ds = val (ds.take sd) + 2 ^ (30 * sd) * val (ds.drop sd) ∧
      val (ds.take sd) < 2 ^ (30 * sd) := by
  have heq : ds = ds.take sd ++ ds.drop sd := (List.take_append_drop sd ds).symm
  have hdt : IsDigits (ds.take sd) := fun d hd => hds d (List.mem_of_mem_take hd)
  by_cases hle : sd ≤ ds.length
  · have hlen : (ds.take sd).length = sd := List.length_take_of_le hle
    refine ⟨?_, ?_⟩
    · calc val ds = val (ds.take sd ++ ds.drop sd) := congrArg val heq
        _ = val (ds.take sd) + 2 ^ (30 * (ds.take sd).length) * val (ds.drop sd) := val_append _ _
        _ = val (ds.take sd) + 2 ^ (30 * sd) * val (ds.drop sd) := by rw [hlen]
    · have := val_lt_pow hdt
      rwa [hlen] at this
  · have hdrop : ds.drop sd = [] := List.drop_eq_nil_of_le (by omega)
    have htake : ds.take sd = ds := List.take_of_length_le (by omega)
    refine ⟨by simp [hdrop, htake, val_nil], ?_⟩
    have := val_lt_pow hds
    have hpow : 2 ^ (30 * ds.length) ≤ 2 ^ (30 * sd) :=
      Nat.pow_le_pow_right (by decide) (by omega)
    rw [htake]; exact Nat.lt_of_lt_of_le this hpow

theorem or_sticky_head (d : Nat) (t : List Nat) (sticky : Bool) :
    val ((if sticky then d ||| 1 else d) :: t) =
      if sticky then val (d :: t) ||| 1 else val (d :: t) := by
  cases sticky
  · simp
  · simp only [ite_true, val_cons, nat_or_one]
    have hpar : (d + 2 ^ 30 * val t) % 2 = d % 2 := by
      rw [show (2 : Nat) ^ 30 = 2 * 2 ^ 29 by decide, Nat.mul_assoc,
        Nat.add_mul_mod_self_left]
    rw [hpar]
    by_cases h2 : d % 2 = 0 <;> simp [h2] <;> omega

/-! ## Helper for finishing `roundQ` after computing `q' = if up then q + 1 else q` -/

private theorem frexp_match_round (neg : Bool) (e q' : Nat)
    (he1 : 31 ≤ e) (hq'_lo : 2 ^ 52 ≤ q') (hq'_hi : q' ≤ 2 ^ 53) :
    let (x, e') := if 4 * q' = 2 ^ 55 then (2 ^ 54, e + 1) else (4 * q', e)
    let rhs :=
      let (q'', ei) : Nat × Int :=
        if q' == 2 ^ 53 then (2 ^ 52, (e : Int) - 53 + 1) else (q', (e : Int) - 53)
      if ei > 971 then Dbl.infOf neg
      else if q'' < 2 ^ 52 then Dbl.ofSign neg q''
      else Dbl.ofSign neg ((((ei + 1075).toNat) <<< 52) + (q'' - 2 ^ 52))
    (e' > 1024 → Dbl.isInf rhs = true) ∧
    (e' ≤ 1024 → Dbl.roundQ neg (x * 2 ^ e') (2 ^ 55) = rhs) := by
  by_cases htop : q' = 2 ^ 53
  · rw [htop, four_mul_pow53]
    dsimp only []
    simp only [ite_true, beq_self_eq_true]
    refine ⟨fun h => ?_, fun h => ?_⟩
    · rw [ite_eq_left (show (e : Int) - 53 + 1 > 971 by omega), isInf_infOf]
    · rw [ite_eq_right (show ¬((e : Int) - 53 + 1 > 971) by omega),
          ite_eq_right (show ¬((2 : Nat) ^ 52 < 2 ^ 52) by omega)]
      rw [← four_mul_pow52, roundQ_exact_frexp neg (2 ^ 52) (e + 1)
        (Nat.le_refl _) two_pow_52_lt_53 (by omega) h]
      rw [show ((e : Int) - 53 + 1 + 1075).toNat = e + 1 + 1022 by omega]
  · have hlt : q' < 2 ^ 53 := by omega
    have hne4 : ¬(4 * q' = 2 ^ 55) := by rw [← four_mul_pow53]; omega
    have hneb : (q' == 2 ^ 53) = false := beq_eq_false_iff_ne.2 htop
    dsimp only []
    rw [ite_eq_right hne4, hneb]
    simp only [Bool.false_eq_true, ite_false]
    refine ⟨fun h => ?_, fun h => ?_⟩
    · rw [ite_eq_left (show (e : Int) - 53 > 971 by omega), isInf_infOf]
    · rw [ite_eq_right (show ¬((e : Int) - 53 > 971) by omega),
          ite_eq_right (show ¬(q' < 2 ^ 52) by omega)]
      rw [roundQ_exact_frexp neg q' e hq'_lo hlt he1 h]
      rw [show ((e : Int) - 53 + 1075).toNat = e + 1022 by omega]

/-! ## Main theorem for `roundQ` when `N ≥ 2^30` -/

theorem roundQ_of_frexp_spec (neg : Bool) (N : Nat) (hN : 2 ^ 30 ≤ N) :
    let aBits := bitLength N
    let (x0, e) :=
      if aBits ≤ 55 then (round4 (N * 2 ^ (55 - aBits)), aBits)
      else
        let s := aBits - 55
        let Q := N / 2 ^ s
        let rem := N % 2 ^ s
        (round4 (if rem ≠ 0 then Q ||| 1 else Q), aBits)
    let (x, e') := if x0 = 2 ^ 55 then (2 ^ 54, e + 1) else (x0, e)
    (e' > 1024 → Dbl.isInf (Dbl.roundQ neg N 1) = true) ∧
    (e' ≤ 1024 → Dbl.roundQ neg (x * 2 ^ e') (2 ^ 55) = Dbl.roundQ neg N 1) := by
  have hN_pos : 1 ≤ N := by omega
  have hN_ne : N ≠ 0 := by omega
  have hbl : bitLength N = Nat.log2 N + 1 := log2_of_pos hN_pos
  obtain ⟨hlo, hhi⟩ := bitLength_bounds N hN_pos
  have haBits31 : 31 ≤ bitLength N := by
    have := (two_pow_le_iff_lt_bitLength N 30 hN_pos).1 hN
    omega
  generalize haBits : bitLength N = aBits at *
  have hlogN : Nat.log2 N = aBits - 1 := by omega
  have hlog1 : Nat.log2 1 = 0 := by decide
  have he0_eq : max ((Nat.log2 N : Int) - (Nat.log2 1 : Int) - 53) (-1074) = (aBits : Int) - 54 := by
    rw [hlogN, hlog1]; omega
  have hq0_ge :
      (if (aBits : Int) - 54 ≥ 0 then (N, 1 <<< ((aBits : Int) - 54).toNat)
       else (N <<< (-((aBits : Int) - 54)).toNat, 1)).1 /
      (if (aBits : Int) - 54 ≥ 0 then (N, 1 <<< ((aBits : Int) - 54).toNat)
       else (N <<< (-((aBits : Int) - 54)).toNat, 1)).2 ≥ 2 ^ 53 := by
    by_cases h54 : 54 ≤ aBits
    · have hge : (aBits : Int) - 54 ≥ 0 := by omega
      rw [ite_eq_left hge]
      dsimp only []
      rw [Nat.shiftLeft_eq, Nat.one_mul, show ((aBits : Int) - 54).toNat = aBits - 54 by omega]
      refine (Nat.le_div_iff_mul_le (Nat.two_pow_pos _)).2 ?_
      rw [← Nat.pow_add, show 53 + (aBits - 54) = aBits - 1 by omega]
      exact hlo
    · have hnge : ¬((aBits : Int) - 54 ≥ 0) := by omega
      rw [ite_eq_right hnge]
      dsimp only []
      rw [Nat.shiftLeft_eq, Nat.div_one, show (-((aBits : Int) - 54)).toNat = 54 - aBits by omega]
      have : 2 ^ 53 = 2 ^ (aBits - 1) * 2 ^ (54 - aBits) := by
        rw [← Nat.pow_add]; congr 1; omega
      rw [this]; exact Nat.mul_le_mul_right _ hlo
  generalize hq0_def :
      (if (aBits : Int) - 54 ≥ 0 then (N, 1 <<< ((aBits : Int) - 54).toNat)
       else (N <<< (-((aBits : Int) - 54)).toNat, 1)).1 /
      (if (aBits : Int) - 54 ≥ 0 then (N, 1 <<< ((aBits : Int) - 54).toNat)
       else (N <<< (-((aBits : Int) - 54)).toNat, 1)).2 = q0 at hq0_ge
  have he1_eq : (if q0 ≥ 2 ^ 53 then (aBits : Int) - 54 + 1 else (aBits : Int) - 54) =
      (aBits : Int) - 53 := by rw [ite_eq_left hq0_ge]; omega
  by_cases h55 : aBits ≤ 55
  · -- Subcase A: 31 ≤ aBits ≤ 55
    simp only [h55, ite_true]
    have hshift_lo : 2 ^ 54 ≤ N * 2 ^ (55 - aBits) := by
      have : 2 ^ 54 = 2 ^ (aBits - 1) * 2 ^ (55 - aBits) := by
        rw [← Nat.pow_add]; congr 1; omega
      rw [this]; exact Nat.mul_le_mul_right _ hlo
    have hshift_hi : N * 2 ^ (55 - aBits) < 2 ^ 55 := by
      have : 2 ^ 55 = 2 ^ aBits * 2 ^ (55 - aBits) := by
        rw [← Nat.pow_add]; congr 1; omega
      rw [this]; exact Nat.mul_lt_mul_of_pos_right hhi (Nat.two_pow_pos _)
    by_cases h53 : aBits ≤ 53
    · have hnd : (if (aBits : Int) - 53 ≥ 0 then (N, 1 <<< ((aBits : Int) - 53).toNat)
          else (N <<< (-((aBits : Int) - 53)).toNat, 1)) = (N * 2 ^ (53 - aBits), 1) := by
        by_cases hlt : aBits < 53
        · rw [ite_eq_right (show ¬((aBits : Int) - 53 ≥ 0) by omega), Nat.shiftLeft_eq,
            show (-((aBits : Int) - 53)).toNat = 53 - aBits by omega]
        · have heq : aBits = 53 := by omega
          subst heq
          simp
      rw [roundQ_tail neg N 1 hN_ne ((aBits : Int) - 54) ((aBits : Int) - 53) q0
        (N * 2 ^ (53 - aBits)) 1 he0_eq hq0_def he1_eq hnd]
      dsimp only []
      simp only [Nat.div_one, Nat.mod_one, Nat.mul_zero, show ¬(0 > 1) by decide,
        show ((0 : Nat) == 1) = false by decide, decide_false, Bool.false_and, Bool.false_or,
        Bool.false_eq_true, ite_false]
      have hq_lo : 2 ^ 52 ≤ N * 2 ^ (53 - aBits) := by
        have : 2 ^ 52 = 2 ^ (aBits - 1) * 2 ^ (53 - aBits) := by
          rw [← Nat.pow_add]; congr 1; omega
        rw [this]; exact Nat.mul_le_mul_right _ hlo
      have hq_hi : N * 2 ^ (53 - aBits) < 2 ^ 53 := by
        have : 2 ^ 53 = 2 ^ aBits * 2 ^ (53 - aBits) := by
          rw [← Nat.pow_add]; congr 1; omega
        rw [this]; exact Nat.mul_lt_mul_of_pos_right hhi (Nat.two_pow_pos _)
      have hr4 : round4 (N * 2 ^ (55 - aBits)) = 4 * (N * 2 ^ (53 - aBits)) := by
        have : N * 2 ^ (55 - aBits) = 4 * (N * 2 ^ (53 - aBits)) := by
          have : 55 - aBits = (53 - aBits) + 2 := by omega
          rw [this, Nat.pow_add]; grind
        rw [this, round4_mul_four]
      rw [hr4]
      exact frexp_match_round neg aBits (N * 2 ^ (53 - aBits)) haBits31 hq_lo (Nat.le_of_lt hq_hi)
    · by_cases h54 : aBits = 54
      · subst h54
        have hnd : (if (54 : Int) - 53 ≥ 0 then (N, 1 <<< ((54 : Int) - 53).toNat)
            else (N <<< (-((54 : Int) - 53)).toNat, 1)) = (N, 2) := by
          rw [ite_eq_left (by decide), show ((54 : Int) - 53).toNat = 1 by decide]; rfl
        rw [roundQ_tail neg N 1 hN_ne ((54 : Int) - 54) ((54 : Int) - 53) q0 N 2
          he0_eq hq0_def he1_eq hnd]
        dsimp only []
        have hr4 : round4 (N * 2 ^ (55 - 54)) =
            4 * (if (2 * (N % 2) > 2 || (2 * (N % 2) == 2 && (N / 2) % 2 == 1))
                 then N / 2 + 1 else N / 2) := by
          rw [show N * 2 ^ (55 - 54) = 2 * N by grind]
          exact round4_mul_two N
        rw [hr4]
        generalize hqp : (if (2 * (N % 2) > 2 || (2 * (N % 2) == 2 && (N / 2) % 2 == 1))
            then N / 2 + 1 else N / 2) = q'
        have hbounds := round4_bounds hshift_lo hshift_hi
        rw [hr4, hqp] at hbounds
        have hq'_lo : 2 ^ 52 ≤ q' := by
          have := hbounds.1; rw [← four_mul_pow52] at this; omega
        have hq'_hi : q' ≤ 2 ^ 53 := by
          have := hbounds.2.1; rw [← four_mul_pow53] at this; omega
        exact frexp_match_round neg 54 q' (by decide) hq'_lo hq'_hi
      · -- aBits = 55
        have h55_eq : aBits = 55 := by omega
        subst h55_eq
        have hnd : (if (55 : Int) - 53 ≥ 0 then (N, 1 <<< ((55 : Int) - 53).toNat)
            else (N <<< (-((55 : Int) - 53)).toNat, 1)) = (N, 4) := by
          rw [ite_eq_left (by decide), show ((55 : Int) - 53).toNat = 2 by decide]; rfl
        rw [roundQ_tail neg N 1 hN_ne ((55 : Int) - 54) ((55 : Int) - 53) q0 N 4
          he0_eq hq0_def he1_eq hnd]
        dsimp only []
        have hr4 : round4 (N * 2 ^ (55 - 55)) =
            4 * (if (2 * (N % 4) > 4 || (2 * (N % 4) == 4 && (N / 4) % 2 == 1))
                 then N / 4 + 1 else N / 4) := by
          simp only [Nat.sub_self, Nat.pow_zero, Nat.mul_one]
          have := round4_or_sticky N 0 0 (by decide)
          simpa [Nat.pow_zero, Nat.mul_one, Nat.add_zero] using this
        rw [hr4]
        generalize hqp : (if (2 * (N % 4) > 4 || (2 * (N % 4) == 4 && (N / 4) % 2 == 1))
            then N / 4 + 1 else N / 4) = q'
        have hbounds := round4_bounds hshift_lo hshift_hi
        rw [hr4, hqp] at hbounds
        have hq'_lo : 2 ^ 52 ≤ q' := by
          have := hbounds.1; rw [← four_mul_pow52] at this; omega
        have hq'_hi : q' ≤ 2 ^ 53 := by
          have := hbounds.2.1; rw [← four_mul_pow53] at this; omega
        exact frexp_match_round neg 55 q' (by decide) hq'_lo hq'_hi
  · -- Subcase B: aBits ≥ 56
    simp only [h55, ite_false]
    let s := aBits - 55
    have hnd : (if (aBits : Int) - 53 ≥ 0 then (N, 1 <<< ((aBits : Int) - 53).toNat)
        else (N <<< (-((aBits : Int) - 53)).toNat, 1)) = (N, 2 ^ (s + 2)) := by
      rw [ite_eq_left (by omega), Nat.shiftLeft_eq, Nat.one_mul,
        show ((aBits : Int) - 53).toNat = s + 2 by omega]
    rw [roundQ_tail neg N 1 hN_ne ((aBits : Int) - 54) ((aBits : Int) - 53) q0 N (2 ^ (s + 2))
      he0_eq hq0_def he1_eq hnd]
    dsimp only []
    have hdiv_eq : N / 2 ^ (s + 2) = (N / 2 ^ s) / 4 := by
      rw [Nat.pow_add, Nat.div_div_eq_div_mul]
    have hmod_eq : N % 2 ^ (s + 2) = ((N / 2 ^ s) % 4) * 2 ^ s + N % 2 ^ s := by
      have h1 : N = (N / 2 ^ s) * 2 ^ s + N % 2 ^ s := by
        rw [Nat.mul_comm]; exact (Nat.div_add_mod N (2 ^ s)).symm
      have h2 : N / 2 ^ s = ((N / 2 ^ s) / 4) * 4 + (N / 2 ^ s) % 4 := by
        rw [Nat.mul_comm]; exact (Nat.div_add_mod (N / 2 ^ s) 4).symm
      have h3 : N = 2 ^ (s + 2) * ((N / 2 ^ s) / 4) + (((N / 2 ^ s) % 4) * 2 ^ s + N % 2 ^ s) := by
        rw [Nat.pow_add]
        have hstep : N = ((N / 2 ^ s) / 4 * 4 + (N / 2 ^ s) % 4) * 2 ^ s + N % 2 ^ s := by
          rw [← h2]; exact h1
        rw [hstep]; grind
      have h4 : ((N / 2 ^ s) % 4) * 2 ^ s + N % 2 ^ s < 2 ^ (s + 2) := by
        have hm1 : N % 2 ^ s < 2 ^ s := Nat.mod_lt _ (Nat.two_pow_pos s)
        have hm2 : (N / 2 ^ s) % 4 < 4 := Nat.mod_lt _ (by decide)
        rw [Nat.pow_add]
        have : (((N / 2 ^ s) % 4) + 1) * 2 ^ s ≤ 4 * 2 ^ s := Nat.mul_le_mul_right _ hm2
        have : (((N / 2 ^ s) % 4) + 1) * 2 ^ s = ((N / 2 ^ s) % 4) * 2 ^ s + 2 ^ s := by grind
        omega
      calc N % 2 ^ (s + 2)
          = (2 ^ (s + 2) * ((N / 2 ^ s) / 4) + (((N / 2 ^ s) % 4) * 2 ^ s + N % 2 ^ s)) % 2 ^ (s + 2) :=
            congrArg (· % _) h3
        _ = (((N / 2 ^ s) % 4) * 2 ^ s + N % 2 ^ s) % 2 ^ (s + 2) := Nat.mul_add_mod _ _ _
        _ = ((N / 2 ^ s) % 4) * 2 ^ s + N % 2 ^ s := Nat.mod_eq_of_lt h4
    rw [hdiv_eq, hmod_eq]
    have hr4 : round4 (if N % 2 ^ s ≠ 0 then (N / 2 ^ s) ||| 1 else N / 2 ^ s) =
        4 * (if (2 * ((N / 2 ^ s) % 4 * 2 ^ s + N % 2 ^ s) > 2 ^ (s + 2) ||
                 (2 * ((N / 2 ^ s) % 4 * 2 ^ s + N % 2 ^ s) == 2 ^ (s + 2) &&
                  ((N / 2 ^ s) / 4) % 2 == 1))
             then (N / 2 ^ s) / 4 + 1 else (N / 2 ^ s) / 4) :=
      round4_or_sticky (N / 2 ^ s) (N % 2 ^ s) s (Nat.mod_lt _ (Nat.two_pow_pos s))
    rw [hr4]
    generalize hqp : (if (2 * ((N / 2 ^ s) % 4 * 2 ^ s + N % 2 ^ s) > 2 ^ (s + 2) ||
                 (2 * ((N / 2 ^ s) % 4 * 2 ^ s + N % 2 ^ s) == 2 ^ (s + 2) &&
                  ((N / 2 ^ s) / 4) % 2 == 1))
             then (N / 2 ^ s) / 4 + 1 else (N / 2 ^ s) / 4) = q'
    have hq_lo : 2 ^ 52 ≤ (N / 2 ^ s) / 4 := by
      rw [← hdiv_eq]
      refine (Nat.le_div_iff_mul_le (Nat.two_pow_pos _)).2 ?_
      rw [← Nat.pow_add, show 52 + (s + 2) = aBits - 1 by omega]
      exact hlo
    have hq_hi : (N / 2 ^ s) / 4 < 2 ^ 53 := by
      rw [← hdiv_eq]
      refine Nat.div_lt_of_lt_mul ?_
      rw [← Nat.pow_add, show s + 2 + 53 = aBits by omega]
      exact hhi
    have hq'_lo : 2 ^ 52 ≤ q' := by rw [← hqp]; split <;> omega
    have hq'_hi : q' ≤ 2 ^ 53 := by rw [← hqp]; split <;> omega
    exact frexp_match_round neg aBits q' haBits31 hq'_lo hq'_hi

/-! ## `frexp` digit-level computation equals the pure `round4` expression -/

theorem frexp_val_eq (ds : List Nat) (hds : IsDigits ds) (hN : 2 ^ 30 ≤ val ds)
    (aBits : Nat) (haBits : aBits = bitLength (val ds)) :
    let xs : List Nat :=
      if aBits ≤ 55 then
        let sd := (55 - aBits) / 30
        let sb := (55 - aBits) % 30
        let (r, rem) := vLshiftGo sb ds 0
        List.replicate sd 0 ++ r ++ [rem]
      else
        let sd := (aBits - 55) / 30
        let sb := (aBits - 55) % 30
        let (z, rem) := vRshiftGo sb (ds.drop sd)
        let sticky := rem ≠ 0 ∨ stickyOf (ds.take sd) 0 ≠ 0
        match z with
        | d :: t => (if sticky then d ||| 1 else d) :: t
        | [] => []
    let rounded : List Nat :=
      match xs with
      | d :: t => (((d : Int) + halfEvenCorr (d &&& 7)).toNat) :: t
      | [] => []
    val rounded =
      if aBits ≤ 55 then round4 (val ds * 2 ^ (55 - aBits))
      else
        let s := aBits - 55
        let Q := val ds / 2 ^ s
        let rem := val ds % 2 ^ s
        round4 (if rem ≠ 0 then Q ||| 1 else Q) := by
  have hN_pos : 1 ≤ val ds := by omega
  have ha31 : 31 ≤ aBits := by
    rw [haBits]
    have := (two_pow_le_iff_lt_bitLength (val ds) 30 hN_pos).1 hN
    omega
  obtain ⟨hlo, _⟩ := bitLength_bounds (val ds) hN_pos
  rw [← haBits] at hlo
  by_cases h55 : aBits ≤ 55
  · simp only [h55, ite_true]
    have hsd : (55 - aBits) / 30 = 0 := by omega
    have hsb : (55 - aBits) % 30 = 55 - aBits := by omega
    have hsb_lt : 55 - aBits < 30 := by omega
    rw [hsd, hsb]
    obtain ⟨_, hrlen, _, hval⟩ := vLshiftGo_spec hsb_lt ds 0 hds (Nat.two_pow_pos _)
    generalize hv : vLshiftGo (55 - aBits) ds 0 = p at *
    obtain ⟨r, rem⟩ := p
    simp only [List.replicate_zero, List.nil_append, Nat.add_zero] at hrlen hval ⊢
    cases r with
    | nil =>
      simp only [List.nil_append]
      rw [val_modify_head_round4 rem []]
      have hlen0 : ds.length = 0 := hrlen.symm
      rw [hlen0, Nat.mul_zero, Nat.pow_zero, Nat.one_mul, val_nil, Nat.zero_add] at hval
      simp only [val_cons, val_nil, Nat.mul_zero, Nat.add_zero]
      exact congrArg round4 hval
    | cons d t =>
      simp only [List.cons_append]
      rw [val_modify_head_round4 d (t ++ [rem])]
      congr 1
      rw [← List.cons_append, val_append, hrlen]
      simp only [val_cons, val_nil, Nat.mul_zero, Nat.add_zero]
      exact hval
  · simp only [h55, ite_false]
    let s := aBits - 55
    let sd := s / 30
    let sb := s % 30
    have hsb_lt : sb < 30 := Nat.mod_lt _ (by decide)
    have hs_eq : 30 * sd + sb = s := by omega
    have hdrop_d : IsDigits (ds.drop sd) := fun d hd => hds d (List.mem_of_mem_drop hd)
    obtain ⟨_, _, hrem_lt, hval⟩ := vRshiftGo_spec hsb_lt (ds.drop sd) hdrop_d
    obtain ⟨hsplit, htake_lt⟩ := val_take_drop ds sd hds
    generalize hv : vRshiftGo sb (ds.drop sd) = p at *
    obtain ⟨z, rem⟩ := p
    simp only at hrem_lt hval ⊢
    have hds_eq : val ds = val z * 2 ^ s + (rem * 2 ^ (30 * sd) + val (ds.take sd)) := by
      rw [hsplit, ← hval, ← hs_eq, Nat.pow_add]; grind
    have hrem_tot_lt : rem * 2 ^ (30 * sd) + val (ds.take sd) < 2 ^ s := by
      rw [← hs_eq, Nat.pow_add]
      have hm : (rem + 1) * 2 ^ (30 * sd) ≤ 2 ^ sb * 2 ^ (30 * sd) :=
        Nat.mul_le_mul_right _ hrem_lt
      have : (rem + 1) * 2 ^ (30 * sd) = rem * 2 ^ (30 * sd) + 2 ^ (30 * sd) := by grind
      rw [Nat.mul_comm (2 ^ (30 * sd)) (2 ^ sb)]
      omega
    have hdm := (Nat.div_mod_unique (Nat.two_pow_pos s) (a := val ds)
      (c := rem * 2 ^ (30 * sd) + val (ds.take sd)) (d := val z)).2
      ⟨by rw [hds_eq]; grind, hrem_tot_lt⟩
    have hQ : val z = val ds / 2 ^ s := hdm.1.symm
    have hR : val ds % 2 ^ s = rem * 2 ^ (30 * sd) + val (ds.take sd) := hdm.2
    have hst_iff : (rem ≠ 0 ∨ stickyOf (ds.take sd) 0 ≠ 0) ↔ val ds % 2 ^ s ≠ 0 := by
      rw [hR]
      have hsk := stickyOf_zero_iff (ds.take sd)
      constructor
      · rintro (hr | hs)
        · have : 1 ≤ rem := by omega
          have : 2 ^ (30 * sd) ≤ rem * 2 ^ (30 * sd) := Nat.le_mul_of_pos_left _ this
          have := Nat.two_pow_pos (30 * sd)
          omega
        · have : val (ds.take sd) ≠ 0 := fun h => hs (hsk.2 h)
          omega
      · intro hne
        by_cases hr : rem = 0
        · right; intro hs
          have h0 : val (ds.take sd) = 0 := hsk.1 hs
          simp [hr, h0] at hne
        · exact Or.inl hr
    have hz_ne : z ≠ [] := by
      intro hnil
      rw [hnil, val_nil] at hQ
      have : 2 ^ 54 ≤ val ds / 2 ^ s := by
        refine (Nat.le_div_iff_mul_le (Nat.two_pow_pos _)).2 ?_
        rw [← Nat.pow_add, show 54 + s = aBits - 1 by omega]
        exact hlo
      have := two_pow_54_pos
      omega
    cases z with
    | nil => exact absurd rfl hz_ne
    | cons d t =>
      simp only
      rw [val_modify_head_round4]
      by_cases hm : val ds % 2 ^ s = 0
      · have hns : ¬(rem ≠ 0 ∨ stickyOf (ds.take sd) 0 ≠ 0) := fun h => hst_iff.1 h hm
        have hm' : ¬(val ds % 2 ^ (aBits - 55) ≠ 0) := fun h => h hm
        rw [ite_eq_right hns, ite_eq_right hm']
        exact congrArg round4 hQ
      · have hs : rem ≠ 0 ∨ stickyOf (ds.take sd) 0 ≠ 0 := hst_iff.2 hm
        have hm' : val ds % 2 ^ (aBits - 55) ≠ 0 := hm
        rw [ite_eq_left hs, ite_eq_left hm']
        have := or_sticky_head d t true
        simp only [ite_true] at this
        rw [this, hQ]

/-! ## `fromDouble` helper -/

theorem fromDouble_mag_eq (d : Dbl) (h : d.mag % 2 ^ 1074 = 0) :
    let n : Int := if d.sign then -((d.mag >>> 1074 : Nat) : Int) else (d.mag >>> 1074 : Nat)
    d.mag = n.natAbs * 2 ^ 1074 := by
  dsimp only []
  have hnat : (if d.sign then -((d.mag >>> 1074 : Nat) : Int) else (d.mag >>> 1074 : Nat)).natAbs =
      d.mag >>> 1074 := by
    cases d.sign <;> simp only [ite_true, Bool.false_eq_true, ite_false,
      Int.natAbs_neg, Int.natAbs_natCast]
  rw [hnat, Nat.shiftRight_eq_div_pow]
  have := Nat.div_add_mod d.mag (2 ^ 1074)
  rw [h, Nat.add_zero, Nat.mul_comm] at this
  exact this.symm

end PyLean.LongObj.FloatProofs
