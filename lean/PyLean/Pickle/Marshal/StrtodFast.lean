import PyLean.Pickle.Marshal.StrtodExits

/-!
# The Clinger fast path of `_Py_dg_strtod` is correctly rounded (a slice of `StrtodCorrectlyRounded`)

`strtodAbs_fast_correct`: for a parse `strtodParse` produced, if the digits left after
`stripZeros` number at most 15 and the adjusted exponent `e` lies in `[-22, 22 + (15 - nd)]`,
then `strtodAbs s p` is `ofRat (parsedValue s p)`, the value `StrtodCorrectlyRounded` asks for.
The proof follows the source: `firstDigits` recovers the digit integer exactly (`fd_inv`,
`rv1_val`), `strtodFast` multiplies or divides by exact powers of ten (`fast_value`), and the
parsed value is that integer times a power of ten (`fast_main`).

This is one slice of the middle window only. The scale-up/scale-down paths, the correction
loop, `bigcomp`, the borderline overflow and the denormals are not covered, so
`StrtodCorrectlyRounded` stays open.
-/

namespace PyLean.Binary64
open F64

def dfold (dig : Nat → Nat) (n : Nat) : Nat :=
  (List.range n).foldl (fun acc i => 10 * acc + dig i) 0

theorem dfold_succ (dig : Nat → Nat) (n : Nat) :
    dfold dig (n + 1) = 10 * dfold dig n + dig n := by
  simp [dfold, List.range_succ, List.foldl_append]

theorem dfold_lt (dig : Nat → Nat) : ∀ n, (∀ i < n, dig i < 10) → dfold dig n < 10 ^ n
  | 0, _ => by simp [dfold]
  | n + 1, h => by
    rw [dfold_succ, Nat.pow_succ]
    have := dfold_lt dig n (fun i hi => h i (by omega))
    have := h n (by omega)
    omega

theorem dfold_pos (dig : Nat → Nat) (h0 : 1 ≤ dig 0) : ∀ n, 1 ≤ n → 1 ≤ dfold dig n
  | 0, h => by omega
  | 1, _ => by rw [dfold_succ]; simp [dfold]; omega
  | n + 2, _ => by
    have := dfold_pos dig h0 (n + 1) (by omega)
    rw [dfold_succ]; omega

theorem dfold_tail (dig : Nat → Nat) (m : Nat) : ∀ d,
    (∀ i, m ≤ i → i < m + d → dig i = 0) → dfold dig (m + d) = dfold dig m * 10 ^ d
  | 0, _ => by simp
  | d + 1, h => by
    rw [← Nat.add_assoc, dfold_succ, dfold_tail dig m d (fun i h1 h2 => h i h1 (by omega)),
      h (m + d) (by omega) (by omega), Nat.pow_succ', Nat.mul_left_comm]
    omega

theorem dfold_congr {f g : Nat → Nat} : ∀ n, (∀ i < n, f i = g i) → dfold f n = dfold g n
  | 0, _ => rfl
  | n + 1, h => by
    rw [dfold_succ, dfold_succ, dfold_congr n (fun i hi => h i (by omega)), h n (by omega)]

theorem stripZeros_spec (s : List Nat) (s0 : Nat) (nd0 : Int) : ∀ n,
    stripZeros s s0 nd0 n ≤ n ∧
    (∀ i, stripZeros s s0 nd0 n ≤ i → i < n → sigChar s s0 nd0 i = 48) ∧
    (0 < stripZeros s s0 nd0 n → sigChar s s0 nd0 (stripZeros s s0 nd0 n - 1) ≠ 48)
  | 0 => by simp [stripZeros]
  | n + 1 => by
    have ih := stripZeros_spec s s0 nd0 n
    simp only [stripZeros]
    by_cases hc : sigChar s s0 nd0 n = 48
    · simp only [hc, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      refine ⟨by omega, fun i h1 h2 => ?_, ih.2.2⟩
      by_cases hi : i = n
      · subst hi; exact hc
      · exact ih.2.1 i h1 (by omega)
    · have : (sigChar s s0 nd0 n != 48) = true := by simpa using hc
      simp only [this, ↓reduceIte]
      refine ⟨Nat.le_refl _, fun i h1 h2 => by omega, fun _ => by simpa using hc⟩

/-- The pair `firstDigits` folds over. -/
def fdStep (dig : Nat → Nat) (st : Nat × Nat) (i : Nat) : Nat × Nat :=
  if i < 9 then (10 * st.1 + dig i, st.2) else (st.1, 10 * st.2 + dig i)

theorem fd_inv (dig : Nat → Nat) : ∀ m,
    (m ≤ 9 → (List.range m).foldl (fdStep dig) (0, 0) = (dfold dig m, 0)) ∧
    (9 ≤ m → dfold dig m = ((List.range m).foldl (fdStep dig) (0, 0)).1 * 10 ^ (m - 9) +
      ((List.range m).foldl (fdStep dig) (0, 0)).2) ∧
    (1 ≤ dig 0 → 1 ≤ m → 1 ≤ ((List.range m).foldl (fdStep dig) (0, 0)).1)
  | 0 => ⟨fun _ => by simp [dfold], fun h => by omega, fun _ h => by omega⟩
  | m + 1 => by
    have ih := fd_inv dig m
    have e : (List.range (m + 1)).foldl (fdStep dig) (0, 0) =
        fdStep dig ((List.range m).foldl (fdStep dig) (0, 0)) m := by
      simp [List.range_succ, List.foldl_append]
    rw [e]
    refine ⟨?_, ?_, ?_⟩
    · intro h
      rw [ih.1 (by omega)]
      simp [fdStep, dfold_succ, show m < 9 by omega]
    · intro h
      by_cases hm : m < 9
      · have h8 : m = 8 := by omega
        subst h8
        rw [ih.1 (by omega)]
        simp only [fdStep]
        rw [if_pos (by omega), dfold_succ]
        simp
      · have := ih.2.1 (by omega)
        simp only [fdStep, hm, ↓reduceIte]
        rw [dfold_succ, this, show m + 1 - 9 = (m - 9) + 1 by omega, Nat.pow_succ']
        simp only [Nat.mul_add, Nat.mul_left_comm]
        omega
    · intro h0 h1
      by_cases hm : m < 9
      · simp only [fdStep, hm, ↓reduceIte]
        by_cases hm0 : m = 0
        · subst hm0
          rw [ih.1 (by omega)]
          simp [dfold, h0]
        · have := ih.2.2 h0 (by omega)
          omega
      · simp only [fdStep, hm, ↓reduceIte]
        exact ih.2.2 h0 (by omega)

theorem mul_ofInt {a b : Nat} (ha : 1 ≤ a) (hb : 1 ≤ b) (h : a * b < 2 ^ 53) :
    F64.mul (F64.ofInt a) (F64.ofInt b) = F64.ofInt ((a * b : Nat) : Int) := by
  have ha' : (a : Int).natAbs < 2 ^ 53 := by
    have : a ≤ a * b := Nat.le_mul_of_pos_right a hb
    simp; omega
  have hb' : (b : Int).natAbs < 2 ^ 53 := by
    have : b ≤ a * b := Nat.le_mul_of_pos_left b ha
    simp; omega
  obtain ⟨fa, ta⟩ := ofInt_small ha'
  obtain ⟨fb, tb⟩ := ofInt_small hb'
  have hne : (F64.ofInt a).toRat * (F64.ofInt b).toRat ≠ 0 := by
    rw [ta, tb, ← Rat.intCast_mul]
    intro h0
    have h1 := Rat.intCast_eq_zero_iff.1 h0
    have h2 : ((a * b : Nat) : Int) = 0 := by push_cast; exact h1
    have := Nat.mul_pos ha hb
    omega
  rw [mul_of_finite fa fb, if_neg hne, ta, tb]
  unfold F64.ofInt
  congr 1
  push_cast
  rfl


theorem add_ofInt {A B : Nat} (hA : 1 ≤ A) (h : A + B < 2 ^ 53) :
    F64.add (F64.ofInt A) (F64.ofInt B) = F64.ofInt ((A + B : Nat) : Int) := by
  have ha' : (A : Int).natAbs < 2 ^ 53 := by simp; omega
  have hb' : (B : Int).natAbs < 2 ^ 53 := by simp; omega
  obtain ⟨fa, ta⟩ := ofInt_small ha'
  obtain ⟨fb, tb⟩ := ofInt_small hb'
  have hne : (F64.ofInt A).toRat + (F64.ofInt B).toRat ≠ 0 := by
    rw [ta, tb, ← Rat.intCast_add]
    intro h0
    have h1 := Rat.intCast_eq_zero_iff.1 h0
    omega
  rw [add_of_finite fa fb, if_neg hne, ta, tb]
  unfold F64.ofInt
  congr 1
  push_cast
  rfl

/-- The `rv` the fast path starts from is the exact integer, for at most 15 digits. -/
theorem rv1_val (dig : Nat → Nat) (nd : Nat) (hnd : nd ≤ 15) (hd : ∀ i < nd, dig i < 10)
    (h0 : 1 ≤ dig 0) (hn : 1 ≤ nd) :
    (if 9 < min nd 16 then
        F64.add (F64.mul (tens (min nd 16 - 9)) (F64.ofInt ((firstDigits dig nd).1 : Int)))
          (F64.ofInt ((firstDigits dig nd).2 : Int))
      else F64.ofInt ((firstDigits dig nd).1 : Int)) =
      F64.ofInt ((dfold dig nd : Nat) : Int) := by
  have hk : min nd 16 = nd := by omega
  have hf : firstDigits dig nd = (List.range nd).foldl (fdStep dig) (0, 0) := by
    unfold firstDigits
    rw [hk]; rfl
  have inv := fd_inv dig nd
  have hlt := dfold_lt dig nd hd
  have hlt15 : dfold dig nd < 10 ^ 15 := Nat.lt_of_lt_of_le hlt (Nat.pow_le_pow_right (by omega) hnd)
  have h53 : 10 ^ 15 < 2 ^ 53 := by decide
  rw [hf]
  generalize hP : (List.range nd).foldl (fdStep dig) (0, 0) = P at inv ⊢
  obtain ⟨y, z⟩ := P
  simp only [hk]
  by_cases h9 : 9 < nd
  · simp only [h9, ↓reduceIte]
    have e2 := inv.2.1 (by omega)
    have y1 := inv.2.2 h0 hn
    simp only at e2 y1
    obtain ⟨t1, t2⟩ := tens_exact (nd - 9) (by omega)
    have hprod : 10 ^ (nd - 9) * y < 2 ^ 53 := by
      have : 10 ^ (nd - 9) * y ≤ dfold dig nd := by
        rw [e2, Nat.mul_comm]; omega
      omega
    have hm : F64.mul (tens (nd - 9)) (F64.ofInt y) = F64.ofInt ((10 ^ (nd - 9) * y : Nat) : Int) := by
      have := mul_ofInt (a := 10 ^ (nd - 9)) (b := y) (Nat.one_le_pow _ _ (by omega)) y1 hprod
      unfold tens
      rw [← this]
      push_cast
      rfl
    have hsum : 10 ^ (nd - 9) * y + z = dfold dig nd := by
      rw [e2, Nat.mul_comm]
    have hpos : 1 ≤ 10 ^ (nd - 9) * y := Nat.mul_pos (Nat.pow_pos (by omega)) y1
    rw [hm, add_ofInt hpos (by omega), hsum]
  · simp only [h9, ↓reduceIte]
    have e1 := inv.1 (by omega)
    simp only [Prod.mk.injEq] at e1
    rw [e1.1]


theorem tens_ofInt (i : Nat) : tens i = F64.ofInt ((10 ^ i : Nat) : Int) := by
  unfold tens; push_cast; rfl

theorem ofInt_nat_val {N : Nat} (h : N < 2 ^ 53) :
    (F64.ofInt (N : Int)).isFinite = true ∧ (F64.ofInt (N : Int)).toRat = (N : Rat) := by
  have h' : (N : Int).natAbs < 2 ^ 53 := by simpa using h
  obtain ⟨a, b⟩ := ofInt_small h'
  exact ⟨a, by rw [b]; exact Rat.intCast_natCast N⟩

theorem fast_value (N nd : Nat) (e : Int) (hN : 1 ≤ N) (hNlt : N < 10 ^ nd) (hnd : nd ≤ 15)
    (h1 : -22 ≤ e) (h2 : e ≤ 22 + ((15 - nd : Nat) : Int)) :
    strtodFast (F64.ofInt (N : Int)) nd e =
      some (ofRat (if 0 ≤ e then ((N * 10 ^ e.toNat : Nat) : Rat) else mkRat N (10 ^ (-e).toNat))) := by
  have h15 : 10 ^ nd ≤ 10 ^ 15 := Nat.pow_le_pow_right (by omega) hnd
  have h53 : 10 ^ 15 < 2 ^ 53 := by decide
  have hNs : N < 2 ^ 53 := by omega
  obtain ⟨f1, f2⟩ := ofInt_nat_val hNs
  have hn0 : (N : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' hN)
  have hnd' : (nd ≤ 15) = True := by simp [hnd]
  unfold strtodFast
  simp only [hnd', ↓reduceIte]
  by_cases hz : e = 0
  · subst hz
    simp [F64.ofInt]
    rfl
  · have hz' : (e == 0) = false := by simpa using hz
    simp only [hz', Bool.false_eq_true, ↓reduceIte]
    by_cases hp : 0 < e
    · simp only [hp, ↓reduceIte]
      have he0 : 0 ≤ e := by omega
      simp only [he0, ↓reduceIte]
      by_cases hle : e ≤ 22
      · simp only [hle, ↓reduceIte]
        obtain ⟨t1, t2⟩ := tens_exact e.toNat (by omega)
        have hmul := ofRat_mul_nonzero f1 t1 (by
          rw [f2, t2]
          exact Rat.ne_of_gt (Rat.mul_pos (natCast_pos' hN) (natCast_pos' (Nat.pow_pos (by omega)))))
        rw [hmul, f2, t2]
        simp
      · simp only [hle, ↓reduceIte]
        have h3 : e ≤ 22 + ((15 - nd : Nat) : Int) := h2
        simp only [h3, ↓reduceIte]
        obtain ⟨t1, t2⟩ := tens_exact (15 - nd) (by omega)
        obtain ⟨u1, u2⟩ := tens_exact (e - ((15 - nd : Nat) : Int)).toNat (by omega)
        have hprod : N * 10 ^ (15 - nd) < 2 ^ 53 := by
          have hh : N * 10 ^ (15 - nd) < 10 ^ nd * 10 ^ (15 - nd) :=
            Nat.mul_lt_mul_of_pos_right hNlt (Nat.pow_pos (by omega))
          rw [← Nat.pow_add] at hh
          have hh2 : nd + (15 - nd) = 15 := by omega
          rw [hh2] at hh
          omega
        have hm1 : F64.mul (F64.ofInt (N : Int)) (tens (15 - nd)) = F64.ofInt ((N * 10 ^ (15 - nd) : Nat) : Int) := by
          have := mul_ofInt (a := N) (b := 10 ^ (15 - nd)) hN (Nat.one_le_pow _ _ (by omega)) hprod
          rw [tens_ofInt]; exact this
        obtain ⟨g1, g2⟩ := ofInt_nat_val (by omega : N * 10 ^ (15 - nd) < 2 ^ 53)
        have hmul := ofRat_mul_nonzero g1 u1 (by
          rw [g2, u2]
          exact Rat.ne_of_gt (Rat.mul_pos (natCast_pos' (Nat.mul_pos hN (Nat.pow_pos (by omega)))) (natCast_pos' (Nat.pow_pos (by omega)))))
        rw [hm1, hmul, g2, u2]
        have hnat : N * 10 ^ (15 - nd) * 10 ^ (e - ((15 - nd : Nat) : Int)).toNat = N * 10 ^ e.toNat := by
          rw [Nat.mul_assoc, ← Nat.pow_add]
          congr 2
          omega
        simp only [Option.some.injEq]
        congr 1
        rw [← Rat.natCast_mul, hnat]
    · simp only [hp, ↓reduceIte]
      have he0 : ¬ 0 ≤ e := by omega
      simp only [he0, ↓reduceIte]
      have hg : -22 ≤ e := h1
      simp only [hg, ↓reduceIte]
      obtain ⟨t1, t2⟩ := tens_exact (-e).toNat (by omega)
      have ht0 : ((10 ^ (-e).toNat : Nat) : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (Nat.pow_pos (by omega)))
      have tz : (tens (-e).toNat).isZero = false := by
        cases hc : (tens (-e).toNat).isZero
        · rfl
        · exfalso; rw [toRat_of_isZero hc] at t2; exact ht0 t2.symm
      rw [div_of_finite f1 t1 tz, f2, t2]
      have hq : (N : Rat) / ((10 ^ (-e).toNat : Nat) : Rat) ≠ 0 := by
        intro hc
        have := congrArg (· * ((10 ^ (-e).toNat : Nat) : Rat)) hc
        simp only [Rat.div_mul_cancel ht0, Rat.zero_mul] at this
        exact hn0 this
      simp only [hq, ↓reduceIte, Option.some.injEq]
      congr 1
      rw [Rat.mkRat_eq_div]
      rfl


theorem mk_shrink (A k j : Nat) :
    mkRat ((A * 10 ^ k : Nat) : Int) (10 ^ (k + j)) = mkRat (A : Int) (10 ^ j) := by
  have h := @Rat.mkRat_mul_right (A : Int) (10 ^ j) (10 ^ k) (Nat.pos_iff_ne_zero.1 (Nat.pow_pos (by omega)))
  rw [Nat.pow_add, Nat.mul_comm (10 ^ k)]
  rw [← h]
  push_cast
  rfl

theorem mk_grow (A m j : Nat) :
    mkRat ((A * 10 ^ (m + j) : Nat) : Int) (10 ^ m) = ((A * 10 ^ j : Nat) : Rat) := by
  have h := @Rat.mkRat_mul_right ((A * 10 ^ j : Nat) : Int) 1 (10 ^ m) (Nat.pos_iff_ne_zero.1 (Nat.pow_pos (by omega)))
  have e1 : A * 10 ^ (m + j) = A * 10 ^ j * 10 ^ m := by
    rw [Nat.pow_add, Nat.mul_assoc, Nat.mul_comm (10 ^ m)]
  rw [Nat.one_mul] at h
  rw [e1, Int.natCast_mul, h, Rat.mkRat_one]
  exact Rat.intCast_natCast _

theorem fast_main {s : List Nat} {st : Nat} {p : Parsed}
    (h : strtodParse s st = some p) (hnd : 0 < p.nd)
    (hi : stripZeros s p.s0 p.nd0 p.nd ≤ 15)
    (h1 : -22 ≤ p.e + ((p.nd : Int) - (stripZeros s p.s0 p.nd0 p.nd : Nat)))
    (h2 : p.e + ((p.nd : Int) - (stripZeros s p.s0 p.nd0 p.nd : Nat)) ≤
          22 + ((15 - stripZeros s p.s0 p.nd0 p.nd : Nat) : Int)) :
    strtodAbs s p = some (ofRat (parsedValue s p), false) := by
  have hdg := strtodParse_digits h
  have hdig : ∀ i < p.nd, sigDig s p.s0 p.nd0 i < 10 := by
    intro i hi
    have := hdg.1 i hi
    simp only [sigDig]; simp [isDigit] at this; omega
  have hd0 := hdg.2 hnd
  obtain ⟨hs1, hs2, hs3⟩ := stripZeros_spec s p.s0 p.nd0 p.nd
  unfold strtodAbs
  have hne : (p.nd == 0) = false := by simp; omega
  simp only [hne, Bool.false_eq_true, ↓reduceIte]
  generalize hi0 : stripZeros s p.s0 p.nd0 p.nd = i0 at *
  have hpos : 1 ≤ i0 := by
    refine Classical.byContradiction fun hc => ?_
    have h48 := hs2 0 (by omega) hnd
    simp only [sigDig] at hd0
    omega
  have hdig' : ∀ i < i0, sigDig s p.s0 (if (i0 : Int) < p.nd0 then (i0 : Int) else p.nd0) i
      = sigDig s p.s0 p.nd0 i := by
    intro i hi
    simp only [sigDig, sigChar]
    by_cases c : (i0 : Int) < p.nd0
    · have a : (i : Int) < i0 := by omega
      have b : (i : Int) < p.nd0 := by omega
      simp [c, a, b]
    · simp [c]
  have hd' : ∀ i < i0, sigDig s p.s0 (if (i0 : Int) < p.nd0 then (i0 : Int) else p.nd0) i < 10 := by
    intro i hi; rw [hdig' i hi]; exact hdig i (by omega)
  have h0' : 1 ≤ sigDig s p.s0 (if (i0 : Int) < p.nd0 then (i0 : Int) else p.nd0) 0 := by
    rw [hdig' 0 (by omega)]; exact hd0
  have hrv := rv1_val _ i0 hi hd' h0' hpos
  have hN : dfold (sigDig s p.s0 (if (i0 : Int) < p.nd0 then (i0 : Int) else p.nd0)) i0
      = dfold (sigDig s p.s0 p.nd0) i0 := dfold_congr i0 hdig'
  rw [hrv, hN]
  have hN1 : 1 ≤ dfold (sigDig s p.s0 p.nd0) i0 := dfold_pos _ hd0 i0 hpos
  have hNlt : dfold (sigDig s p.s0 p.nd0) i0 < 10 ^ i0 := dfold_lt _ _ (fun i hi => hdig i (by omega))
  rw [fast_value _ i0 _ hN1 hNlt hi h1 h2]
  simp only [Option.some.injEq, Prod.mk.injEq, and_true]
  have hz : ∀ i, i0 ≤ i → i < i0 + (p.nd - i0) → sigDig s p.s0 p.nd0 i = 0 := by
    intro i h1' h2'
    have := hs2 i h1' (by omega)
    simp only [sigDig]; omega
  have hdt := dfold_tail (sigDig s p.s0 p.nd0) i0 (p.nd - i0) hz
  have hnn : i0 + (p.nd - i0) = p.nd := by omega
  rw [hnn] at hdt
  have hfold : (List.range p.nd).foldl (fun acc i => 10 * acc + sigDig s p.s0 p.nd0 i) 0
      = dfold (sigDig s p.s0 p.nd0) i0 * 10 ^ (p.nd - i0) := hdt
  have hpv : parsedValue s p =
      if 0 ≤ p.e then ((dfold (sigDig s p.s0 p.nd0) i0 * 10 ^ (p.nd - i0) * 10 ^ p.e.toNat : Nat) : Rat)
      else mkRat ((dfold (sigDig s p.s0 p.nd0) i0 * 10 ^ (p.nd - i0) : Nat) : Int) (10 ^ (-p.e).toNat) := by
    unfold parsedValue
    simp only [hfold]
  rw [hpv]
  generalize dfold (sigDig s p.s0 p.nd0) i0 = N
  by_cases hp : 0 ≤ p.e
  · have he : 0 ≤ p.e + ((p.nd : Int) - i0) := by omega
    simp only [hp, he, ↓reduceIte]
    have : (p.e + ((p.nd : Int) - i0)).toNat = (p.nd - i0) + p.e.toNat := by omega
    rw [this, Nat.pow_add, Nat.mul_assoc]
  · by_cases he : 0 ≤ p.e + ((p.nd : Int) - i0)
    · simp only [hp, he, ↓reduceIte]
      have hk : p.nd - i0 = (-p.e).toNat + (p.e + ((p.nd : Int) - i0)).toNat := by omega
      rw [hk, mk_grow]
    · simp only [hp, he, ↓reduceIte]
      have hk : p.nd - i0 + (-(p.e + ((p.nd : Int) - i0))).toNat = (-p.e).toNat := by omega
      rw [← hk, mk_shrink]


/-- The Clinger fast path of `_Py_dg_strtod` is correctly rounded: when the digit string, after
the trailing zeros are stripped, has at most 15 significant digits and the adjusted decimal
exponent `e` is in `[-22, 22 + (15 - nd)]`, `strtodAbs` returns `ofRat (parsedValue s p)`. -/
theorem strtodAbs_fast_correct {s : List Nat} {st : Nat} {p : Parsed}
    (h : strtodParse s st = some p) (hnd : 0 < p.nd)
    (hi : stripZeros s p.s0 p.nd0 p.nd ≤ 15)
    (h1 : -22 ≤ p.e + ((p.nd : Int) - (stripZeros s p.s0 p.nd0 p.nd : Nat)))
    (h2 : p.e + ((p.nd : Int) - (stripZeros s p.s0 p.nd0 p.nd : Nat)) ≤
          22 + ((15 - stripZeros s p.s0 p.nd0 p.nd : Nat) : Int)) :
    (strtodAbs s p).map Prod.fst = some (ofRat (parsedValue s p)) := by
  rw [fast_main h hnd hi h1 h2]; rfl

/-- With no significant digits, `strtodAbs` returns `d0`, and `parsedValue` is `0`. -/
theorem strtodAbs_nd_zero_correct {s : List Nat} {p : Parsed} (h : p.nd = 0) :
    (strtodAbs s p).map Prod.fst = some (ofRat (parsedValue s p)) := by
  have hne : (p.nd == 0) = true := by simp [h]
  unfold strtodAbs
  simp only [hne, ↓reduceIte, Option.map_some]
  unfold parsedValue
  simp [h, d0, ofRat_zero]

end PyLean.Binary64
