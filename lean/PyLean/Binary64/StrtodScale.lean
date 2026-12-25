import PyLean.Binary64.DtoaArith
import PyLean.Binary64.DtoaScale
import PyLean.Binary64.StrtodProps
import PyLean.Binary64.DtoaProps
import PyLean.Binary64.OpenProofs2

/-!
Wave O5c (part 1): Parser invariants, decimal folding, `stripZeros`, `firstDigits`,
`trunc18`, full Clinger fast path, `tinytens_rel`, `scaleUp_spec`, and `scaleDown_spec`
for `StrtodCorrectlyRounded`.
-/

namespace PyLean.Binary64

open F64

/-! ## Scanner and parser invariants -/

theorem scan_bounds {s : List Nat} {p : Nat → Bool} (hp0 : p 0 = false) :
    ∀ (fuel i : Nat), s.length - i < fuel →
      let q := scan s p fuel i
      i ≤ q ∧ (∀ j, i ≤ j → j < q → p (at_ s j) = true) ∧ p (at_ s q) = false := by
  intro fuel
  induction fuel with
  | zero => intro i h; omega
  | succ f ih =>
    intro i h
    unfold scan
    by_cases hpi : p (at_ s i) = true
    · simp only [hpi, ↓reduceIte]
      have hlen : i < s.length := by
        apply Classical.byContradiction
        intro hge
        have : at_ s i = 0 := by
          unfold at_; simp [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega : s.length ≤ i)]
        rw [this, hp0] at hpi; cases hpi
      obtain ⟨h1, h2, h3⟩ := ih (i + 1) (by omega)
      refine ⟨by omega, ?_, h3⟩
      intro j hj1 hj2
      by_cases hj : j = i
      · rwa [hj]
      · exact h2 j (by omega) hj2
    · have hpf : p (at_ s i) = false := by cases hc : p (at_ s i) <;> simp_all
      simp only [hpf, Bool.false_eq_true, ↓reduceIte]
      exact ⟨Nat.le_refl _, fun j h1 h2 => by omega, trivial⟩

theorem scanFrom_bounds {s : List Nat} {p : Nat → Bool} (hp0 : p 0 = false) (i : Nat) :
    let q := scanFrom s p i
    i ≤ q ∧ (∀ j, i ≤ j → j < q → p (at_ s j) = true) ∧ p (at_ s q) = false :=
  scan_bounds hp0 (s.length + 1) i (by omega)

theorem ofRat_nonneg_sign_false {q : Rat} (hq : 0 ≤ q) : (ofRat q).sign = false := by
  by_cases h0 : q = 0
  · subst h0; decide +kernel
  · rcases ofRat_cases h0 with ⟨_, hi⟩ | ⟨_, _, hd, _, _⟩
    · rw [hi]; simp [decide_eq_false (Rat.not_lt.2 hq), F64.inf, F64.sign, bits_ofBits]
    · rw [hd.sign]; exact decide_eq_false (Rat.not_lt.2 hq)

theorem ofRat_inf_of_ge {q : Rat} (hq : overflowLimit ≤ q) : ofRat q = F64.inf false := by
  have hovp : (0 : Rat) < overflowLimit := by
    unfold overflowLimit; exact Rat.mul_pos (by decide) (pw_pos 970)
  have hqp : 0 < q := rat_lt_of_lt_of_le hovp hq
  have hne : q ≠ 0 := Rat.ne_of_gt hqp
  obtain ⟨hn, hd, hv⟩ := natAbs_div_den hne
  rw [ofRat_of_ne hne, decide_eq_false (Rat.not_lt.2 (Rat.le_of_lt hqp))]
  have hge : overflowLimit ≤ (q.num.natAbs : Rat) / (q.den : Rat) := by
    rw [hv, ite_eq_right (Rat.not_lt.2 (Rat.le_of_lt hqp))]; exact hq
  rw [(roundPos_none_iff hn hd).2 hge, encode_none]

theorem pow10_pow_le {a b k : Nat} (h : 10 ^ a ≤ 2 ^ b) : 10 ^ (a * k) ≤ 2 ^ (b * k) := by
  rw [Nat.pow_mul, Nat.pow_mul]; exact Nat.pow_le_pow_left h k

theorem pow2_pow_le {a b k : Nat} (h : 2 ^ a ≤ 10 ^ b) : 2 ^ (a * k) ≤ 10 ^ (b * k) := by
  rw [Nat.pow_mul, Nat.pow_mul]; exact Nat.pow_le_pow_left h k

theorem pow10_16_le_pow2_54 : 10 ^ 16 ≤ 2 ^ 54 := by decide
theorem pow2_53_le_pow10_16 : 2 ^ 53 ≤ 10 ^ 16 := by decide

theorem pow10_128_le_pow2_1022 : 10 ^ 128 ≤ 2 ^ 1022 :=
  Nat.le_trans (pow10_pow_le (k := 8) pow10_16_le_pow2_54) (Nat.pow_le_pow_right (by decide) (by decide))

theorem pow10_256_le_pow2_1075 : 10 ^ 256 ≤ 2 ^ 53 * 2 ^ 1022 := by
  rw [← Nat.pow_add]
  exact Nat.le_trans (pow10_pow_le (k := 16) pow10_16_le_pow2_54) (Nat.pow_le_pow_right (by decide) (by decide))

theorem rat_lt_trans {a b c : Rat} (h1 : a < b) (h2 : b < c) : a < c := by grind

theorem rat_lt_of_le_of_lt {a b c : Rat} (h1 : a ≤ b) (h2 : b < c) : a < c := by grind

theorem rat_inv_lt_of_lt {a b : Rat} (ha : 0 < a) (hab : a < b) : b⁻¹ < a⁻¹ := by
  have hb : 0 < b := rat_lt_trans ha hab
  have h1 := Rat.mul_lt_mul_of_pos_right hab (rat_inv_pos ha)
  rw [Rat.mul_inv_cancel a (Rat.ne_of_gt ha)] at h1
  have h2 := Rat.mul_lt_mul_of_pos_left h1 (rat_inv_pos hb)
  rw [← Rat.mul_assoc, Rat.inv_mul_cancel b (Rat.ne_of_gt hb), Rat.one_mul, Rat.mul_one] at h2
  exact h2

theorem rat_add_le_add {a b c d : Rat} (h1 : a ≤ b) (h2 : c ≤ d) : a + c ≤ b + d := by grind
theorem rat_add_nonneg {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a + b := by grind
theorem rat_sub_mul (a b c : Rat) : (a - b) * c = a * c - b * c := by grind
theorem rat_neg_nonneg {a : Rat} (h : a ≤ 0) : 0 ≤ -a := by grind
theorem rat_neg_nonpos {a : Rat} (h : 0 ≤ a) : -a ≤ 0 := by grind

theorem pw_neg53_le_inv20 : pw (-53) ≤ mkRat 1 1048576 := by
  have h := pw_le (show (-53 : Int) ≤ -20 by decide)
  rwa [show pw (-20) = mkRat 1 1048576 by decide +kernel] at h

theorem pw_neg53_le_half : pw (-53) ≤ 1 / 2 := by
  rw [show (1 / 2 : Rat) = pw (-1) by decide +kernel]
  exact pw_le (by decide)

theorem half_le_one_sub_pw53 {c : Rat} (hc : c ≤ 40) : 1 / 2 ≤ 1 - c * pw (-53) := by
  have hp : pw (-53) ≤ pw (-10) := pw_le (by decide)
  have h10 : pw (-10) = mkRat 1 1024 := by decide +kernel
  have h1 : c * pw (-53) ≤ 40 * pw (-53) := Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt (pw_pos (-53)))
  have h2 : 40 * pw (-53) ≤ 40 * mkRat 1 1024 := h10 ▸ Rat.mul_le_mul_of_nonneg_left hp (by decide)
  have h3 : (40 * mkRat 1 1024 : Rat) ≤ 1 / 2 := by decide +kernel
  have h4 := Rat.le_trans h1 (Rat.le_trans h2 h3)
  have h5 : (1 : Rat) - 1 / 2 = 1 / 2 := by decide +kernel
  rw [← h5, Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]
  exact rat_add_le_add Rat.le_refl (Rat.neg_le_neg h4)

theorem one_add_pw53_le_two {c : Rat} (hc : c ≤ 40) : 1 + c * pw (-53) ≤ 2 := by
  have hp : pw (-53) ≤ pw (-10) := pw_le (by decide)
  have h10 : pw (-10) = mkRat 1 1024 := by decide +kernel
  have h1 : c * pw (-53) ≤ 40 * mkRat 1 1024 :=
    Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt (pw_pos (-53))))
      (h10 ▸ Rat.mul_le_mul_of_nonneg_left hp (by decide))
  have h2 : (40 * mkRat 1 1024 : Rat) ≤ 1 := by decide +kernel
  have h3 := rat_add_le_add (Rat.le_refl (a := (1 : Rat))) (Rat.le_trans h1 h2)
  exact Rat.le_trans h3 (by decide +kernel)

theorem one_sub_pw53_mono {a b : Rat} (h : a ≤ b) : 1 - b * pw (-53) ≤ 1 - a * pw (-53) := by
  rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]
  exact rat_add_le_add Rat.le_refl (Rat.neg_le_neg (Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (pw_pos (-53)))))

theorem one_add_pw53_mono {a b : Rat} (h : a ≤ b) : 1 + a * pw (-53) ≤ 1 + b * pw (-53) :=
  rat_add_le_add Rat.le_refl (Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt (pw_pos (-53))))

theorem one_sub_mul_one_add_le_one (u : Rat) : (1 - u) * (1 + u) ≤ 1 := by
  have he : (1 - u) * (1 + u) = 1 - u * u := by grind
  rw [he, Rat.sub_eq_add_neg]
  have hsq : 0 ≤ u * u := by
    by_cases h : 0 ≤ u
    · exact Rat.mul_nonneg h h
    · have hn : 0 ≤ -u := rat_neg_nonneg (Rat.le_of_lt (Rat.not_le.1 h))
      have : (-u) * (-u) = u * u := by grind
      rw [← this]; exact Rat.mul_nonneg hn hn
  have := rat_add_le_add (Rat.le_refl (a := (1 : Rat))) (rat_neg_nonpos hsq)
  rwa [Rat.add_zero] at this


theorem foldl_range_succ' {α : Type} (f : α → Nat → α) (init : α) (n : Nat) :
    (List.range (n + 1)).foldl f init =
      (List.range n).foldl (fun a i => f a (i + 1)) (f init 0) := by
  have hmap : ∀ (m s : Nat), List.range' (s + 1) m = (List.range' s m).map (· + 1) := by
    intro m; induction m with
    | zero => intro s; rfl
    | succ m ih => intro s; simp only [List.range'_succ, List.map_cons, ih (s + 1)]
  have : List.range (n + 1) = 0 :: (List.range n).map (· + 1) := by
    rw [List.range_eq_range', List.range'_succ, List.range_eq_range', hmap n 0]
  rw [this, List.foldl_cons, List.foldl_map]

theorem foldl_range_succ_const {α : Type} (f : α → α) (init : α) (n : Nat) :
    (List.range (n + 1)).foldl (fun a _ => f a) init =
      (List.range n).foldl (fun a _ => f a) (f init) :=
  foldl_range_succ' (fun a _ => f a) init n

theorem isZero_zero : ((0 : Nat) == 48) = false := by decide
theorem isDigit_zero : isDigit 0 = false := by decide

theorem sigDig_le_nine {c : Nat} (h : isDigit c = true) : c - 48 ≤ 9 := by
  simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at h; omega

theorem sigDig_pos_of_ne48 {c : Nat} (hd : isDigit c = true) (hne : c ≠ 48) : 1 ≤ c - 48 := by
  simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at hd; omega

private def mkParsedTail (s : List Nat) (sign : Bool)
    (p3 s0 : Nat) (lz : Bool) (ndigits fraclen : Nat) : Option Parsed :=
  if ndigits == 0 && !lz then none
  else if MAX_DIGITS < ndigits || MAX_DIGITS < fraclen then none
  else
    let nd := ndigits
    let nd0 : Int := (ndigits : Int) - fraclen
    let c := at_ s p3
    let (e0, se) : Int × Nat :=
      if c == 101 || c == 69 then
        let s00' := p3
        let c1 := at_ s (p3 + 1)
        let (esign, q0) : Bool × Nat :=
          if c1 == 45 then (true, p3 + 2) else if c1 == 43 then (false, p3 + 2) else (false, p3 + 1)
        let q1 := scanFrom s (· == 48) q0
        let lz' : Bool := q1 != q0
        let q2 := scanFrom s isDigit q1
        let abs_exp := expDigits s q1 q2
        let e1 : Int := if 9 < q2 - q1 || MAX_ABS_EXP < abs_exp then MAX_ABS_EXP else abs_exp
        let e2 := if esign then -e1 else e1
        (e2, if q2 == q1 && !lz' then s00' else q2)
      else (0, p3)
    let e1 := e0 - ((nd : Int) - nd0)
    let nd0' : Int := if nd0 ≤ 0 then nd else nd0
    some { sign, s0, nd, nd0 := nd0', e := e1, se }

private theorem mkParsedTail_spec {s : List Nat} {sign : Bool}
    {p3 s0 : Nat} {lz : Bool} {ndigits fraclen : Nat} {p : Parsed}
    (h : mkParsedTail s sign p3 s0 lz ndigits fraclen = some p) :
    p.s0 = s0 ∧ p.nd = ndigits ∧ p.nd ≤ MAX_DIGITS ∧
    p.nd0 = (if (ndigits : Int) - fraclen ≤ 0 then (ndigits : Int) else (ndigits : Int) - fraclen) := by
  unfold mkParsedTail at h
  split at h
  · cases h
  · split at h
    · cases h
    · rename_i _ hmax
      have hnd_le : ndigits ≤ MAX_DIGITS := by
        simp only [Bool.or_eq_true, decide_eq_true_eq, not_or] at hmax; omega
      have hinj := Option.some.inj h
      refine ⟨?_, ?_, ?_, ?_⟩
      · exact (congrArg Parsed.s0 hinj).symm
      · exact (congrArg Parsed.nd hinj).symm
      · rw [← congrArg Parsed.nd hinj]; exact hnd_le
      · exact (congrArg Parsed.nd0 hinj).symm

private theorem strtodParse_eq_tail (s : List Nat) (start : Nat) :
    strtodParse s start =
      let c0 := at_ s start
      let (sign, p0) : Bool × Nat :=
        if c0 == 45 then (true, start + 1) else if c0 == 43 then (false, start + 1) else (false, start)
      let isZ : Nat → Bool := (· == 48)
      let p1 := scanFrom s isZ p0
      let lz0 : Bool := p1 != p0
      let s0a := p1
      let p2 := scanFrom s isDigit p1
      let ndigits0 := p2 - p1
      let (p3, s0, lz, ndigits, fraclen) : Nat × Nat × Bool × Nat × Nat :=
        if at_ s p2 == 46 then
          let q0 := p2 + 1
          let (q1, s0b, lz1, fl0) : Nat × Nat × Bool × Nat :=
            if ndigits0 == 0 then
              let t := scanFrom s isZ q0
              (t, t, lz0 || t != q0, t - q0)
            else (q0, s0a, lz0, 0)
          let q2 := scanFrom s isDigit q1
          (q2, s0b, lz1, ndigits0 + (q2 - q1), fl0 + (q2 - q1))
        else (p2, s0a, lz0, ndigits0, 0)
      mkParsedTail s sign p3 s0 lz ndigits fraclen := rfl

theorem strtodParse_spec {s : List Nat} {start : Nat} {p : Parsed}
    (h : strtodParse s start = some p) :
    p.nd ≤ MAX_DIGITS ∧
    (∀ i < p.nd, isDigit (sigChar s p.s0 p.nd0 i) = true) ∧
    (0 < p.nd → sigChar s p.s0 p.nd0 0 ≠ 48) := by
  rw [strtodParse_eq_tail] at h
  dsimp only at h
  rcases hsp : (if at_ s start == 45 then (true, start + 1)
    else if at_ s start == 43 then (false, start + 1) else (false, start)) with ⟨sign, p0⟩
  rw [hsp] at h
  dsimp only at h
  have hp1 := scanFrom_bounds (s := s) (p := (· == 48)) isZero_zero p0
  generalize hp1_eq : scanFrom s (· == 48) p0 = p1 at h hp1
  have hp2 := scanFrom_bounds (s := s) (p := isDigit) isDigit_zero p1
  generalize hp2_eq : scanFrom s isDigit p1 = p2 at h hp2
  have hp1_ne : at_ s p1 ≠ 48 := by simpa using hp1.2.2
  have hp2_dig : ∀ j, p1 ≤ j → j < p2 → isDigit (at_ s j) = true := hp2.2.1
  have hp2_ge : p1 ≤ p2 := hp2.1
  by_cases hdot : (at_ s p2 == 46) = true
  · simp only [hdot, ↓reduceIte] at h
    by_cases hnd0 : (p2 - p1 == 0) = true
    · simp only [hnd0, ↓reduceIte] at h
      have hnd0_eq : p2 - p1 = 0 := by simpa using hnd0
      let q0 := p2 + 1
      have ht := scanFrom_bounds (s := s) (p := (· == 48)) isZero_zero q0
      generalize ht_eq : scanFrom s (· == 48) q0 = t at h ht
      have hq2 := scanFrom_bounds (s := s) (p := isDigit) isDigit_zero t
      generalize hq2_eq : scanFrom s isDigit t = q2 at h hq2
      have ht_ne : at_ s t ≠ 48 := by simpa using ht.2.2
      have hq2_dig : ∀ j, t ≤ j → j < q2 → isDigit (at_ s j) = true := hq2.2.1
      have ht_ge : q0 ≤ t := ht.1
      have hq2_ge : t ≤ q2 := hq2.1
      obtain ⟨hps0, hpnd, hpnd_le, hpnd0⟩ := mkParsedTail_spec h
      have hnd_eq : p.nd = q2 - t := by omega
      have hnd0_val : p.nd0 = ((q2 - t : Nat) : Int) := by
        rw [hpnd0]; split <;> omega
      refine ⟨hpnd_le, ?_, ?_⟩
      · intro i hi
        unfold sigChar; rw [hps0, hnd0_val]
        have hlt : (i : Int) < ((q2 - t : Nat) : Int) := by omega
        simp only [hlt, ↓reduceIte]
        exact hq2_dig (t + i) (by omega) (by omega)
      · intro hpos
        unfold sigChar; rw [hps0, hnd0_val]
        have hlt : ((0 : Nat) : Int) < ((q2 - t : Nat) : Int) := by omega
        simp only [hlt, ↓reduceIte, Nat.add_zero]
        exact ht_ne
    · have hnd0f : (p2 - p1 == 0) = false := Bool.eq_false_iff.2 hnd0
      simp only [hnd0f, Bool.false_eq_true, ↓reduceIte] at h
      have hnd0_pos : 0 < p2 - p1 := by simp only [beq_eq_false_iff_ne] at hnd0f; omega
      let q0 := p2 + 1
      have hq2 := scanFrom_bounds (s := s) (p := isDigit) isDigit_zero q0
      generalize hq2_eq : scanFrom s isDigit q0 = q2 at h hq2
      have hq2_dig : ∀ j, q0 ≤ j → j < q2 → isDigit (at_ s j) = true := hq2.2.1
      have hq2_ge : q0 ≤ q2 := hq2.1
      obtain ⟨hps0, hpnd, hpnd_le, hpnd0⟩ := mkParsedTail_spec h
      have hnd0_val : p.nd0 = ((p2 - p1 : Nat) : Int) := by
        rw [hpnd0]; split <;> omega
      refine ⟨hpnd_le, ?_, ?_⟩
      · intro i hi
        unfold sigChar; rw [hps0, hnd0_val]
        by_cases hlt : i < p2 - p1
        · have hlt' : (i : Int) < ((p2 - p1 : Nat) : Int) := by omega
          simp only [hlt', ↓reduceIte]
          exact hp2_dig (p1 + i) (by omega) (by omega)
        · have hlt' : ¬ (i : Int) < ((p2 - p1 : Nat) : Int) := by omega
          simp only [hlt', ↓reduceIte]
          exact hq2_dig (p1 + (i + 1)) (by omega) (by omega)
      · intro _
        unfold sigChar; rw [hps0, hnd0_val]
        have hlt' : ((0 : Nat) : Int) < ((p2 - p1 : Nat) : Int) := by omega
        simp only [hlt', ↓reduceIte, Nat.add_zero]
        exact hp1_ne
  · have hdot' : (at_ s p2 == 46) = false := Bool.eq_false_iff.2 hdot
    simp only [hdot', Bool.false_eq_true, ↓reduceIte] at h
    obtain ⟨hps0, hpnd, hpnd_le, hpnd0⟩ := mkParsedTail_spec h
    have hnd0_val : p.nd0 = ((p2 - p1 : Nat) : Int) := by
      rw [hpnd0]; split <;> omega
    refine ⟨hpnd_le, ?_, ?_⟩
    · intro i hi
      unfold sigChar; rw [hps0, hnd0_val]
      have hlt : (i : Int) < ((p2 - p1 : Nat) : Int) := by omega
      simp only [hlt, ↓reduceIte]
      exact hp2_dig (p1 + i) (by omega) (by omega)
    · intro hpos
      unfold sigChar; rw [hps0, hnd0_val]
      have hlt : ((0 : Nat) : Int) < ((p2 - p1 : Nat) : Int) := by omega
      simp only [hlt, ↓reduceIte, Nat.add_zero]
      exact hp1_ne

/-! ## Decimal folding, `stripZeros`, `firstDigits`, `trunc18` -/

def decFold (dig : Nat → Nat) (n : Nat) : Nat :=
  (List.range n).foldl (fun acc i => 10 * acc + dig i) 0

theorem decFold_zero (dig : Nat → Nat) : decFold dig 0 = 0 := rfl

theorem decFold_succ (dig : Nat → Nat) (n : Nat) :
    decFold dig (n + 1) = 10 * decFold dig n + dig n := by
  unfold decFold
  rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil]

theorem decFold_congr {d1 d2 : Nat → Nat} {n : Nat} (h : ∀ i < n, d1 i = d2 i) :
    decFold d1 n = decFold d2 n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [decFold_succ, decFold_succ, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem decFold_split (dig : Nat → Nat) (a b : Nat) :
    decFold dig (a + b) = decFold dig a * 10 ^ b + decFold (fun i => dig (a + i)) b := by
  induction b with
  | zero => simp [decFold_zero]
  | succ b ih =>
    rw [Nat.add_succ, decFold_succ, ih, decFold_succ, Nat.pow_succ]
    have hmul : 10 * (decFold dig a * 10 ^ b) = decFold dig a * (10 ^ b * 10) := by
      rw [Nat.mul_comm 10, Nat.mul_assoc]
    rw [Nat.mul_add, hmul]
    omega

theorem decFold_lt {dig : Nat → Nat} {n : Nat} (h : ∀ i < n, dig i ≤ 9) :
    decFold dig n < 10 ^ n := by
  induction n with
  | zero => simp [decFold_zero]
  | succ n ih =>
    rw [decFold_succ, Nat.pow_succ]
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h n (by omega)
    omega

theorem decFold_ge_pow10 {dig : Nat → Nat} {n : Nat} (hn : 0 < n) (h0 : 1 ≤ dig 0) :
    10 ^ (n - 1) ≤ decFold dig n := by
  cases n with
  | zero => omega
  | succ k =>
    simp only [Nat.add_sub_cancel]
    have h1 := decFold_split dig 1 k
    rw [show 1 + k = k + 1 by omega] at h1
    rw [h1, decFold_succ, decFold_zero]
    have : 1 * 10 ^ k ≤ (10 * 0 + dig 0) * 10 ^ k := Nat.mul_le_mul_right _ (by omega)
    omega

theorem decFold_zero_suffix {dig : Nat → Nat} {a b : Nat}
    (h : ∀ i < b, dig (a + i) = 0) :
    decFold dig (a + b) = decFold dig a * 10 ^ b := by
  rw [decFold_split]
  have hz : decFold (fun i => dig (a + i)) b = 0 := by
    have := decFold_congr (d1 := fun i => dig (a + i)) (d2 := fun _ => 0) h
    rw [this]
    clear this h
    induction b with
    | zero => rfl
    | succ b ih => rw [decFold_succ, ih]
  rw [hz, Nat.add_zero]

theorem decAppend_eq_decFold (dig : Nat → Nat) : ∀ (n i v : Nat),
    decAppend dig n i v = v * 10 ^ n + decFold (fun j => dig (i + j)) n := by
  intro n
  induction n with
  | zero => intro i v; simp [decAppend, decFold_zero]
  | succ n ih =>
    intro i v
    rw [decAppend, ih]
    have hsplit : decFold (fun j => dig (i + j)) (1 + n) =
        dig i * 10 ^ n + decFold (fun j => dig (i + 1 + j)) n := by
      rw [decFold_split]
      have h1 : decFold (fun j => dig (i + j)) 1 = dig i := by simp [decFold_succ, decFold_zero]
      have h2 : decFold (fun j => dig (i + (1 + j))) n = decFold (fun j => dig (i + 1 + j)) n :=
        decFold_congr fun j _ => by congr 1; omega
      rw [h1, h2]
    rw [show n + 1 = 1 + n by omega, hsplit, Nat.pow_add, Nat.pow_one]
    have hmul : (v * 10 + dig i) * 10 ^ n = v * (10 * 10 ^ n) + dig i * 10 ^ n := by
      rw [Nat.add_mul, Nat.mul_assoc]
    rw [hmul]; omega

theorem stripZeros_spec (s : List Nat) (s0 : Nat) (nd0 : Int) :
    ∀ (n : Nat), 0 < n → sigChar s s0 nd0 0 ≠ 48 →
      let i0 := stripZeros s s0 nd0 n
      1 ≤ i0 ∧ i0 ≤ n ∧ sigChar s s0 nd0 (i0 - 1) ≠ 48 ∧
        (∀ j, i0 ≤ j → j < n → sigChar s s0 nd0 j = 48) := by
  intro n
  induction n with
  | zero => intro h; omega
  | succ k ih =>
    intro _ h0
    unfold stripZeros
    by_cases hk : (sigChar s s0 nd0 k != 48) = true
    · simp only [hk, ↓reduceIte]
      have hk' : sigChar s s0 nd0 k ≠ 48 := by simpa using hk
      exact ⟨by omega, Nat.le_refl _, by simpa using hk', fun j h1 h2 => by omega⟩
    · have hkf : (sigChar s s0 nd0 k != 48) = false := by
        cases hc : (sigChar s s0 nd0 k != 48) <;> simp_all
      have hk_eq : sigChar s s0 nd0 k = 48 := by simpa using hkf
      simp only [hkf, Bool.false_eq_true, ↓reduceIte]
      cases k with
      | zero => exact absurd hk_eq h0
      | succ m =>
        obtain ⟨a1, a2, a3, a4⟩ := ih (by omega) h0
        refine ⟨a1, by omega, a3, ?_⟩
        intro j h1 h2
        by_cases hjm : j = m + 1
        · rwa [hjm]
        · exact a4 j h1 (by omega)

theorem sigChar_trunc_eq {s : List Nat} {s0 : Nat} {nd0 : Int} {ndT i : Nat}
    (hi : i < ndT) :
    sigChar s s0 (if (ndT : Int) < nd0 then ndT else nd0) i = sigChar s s0 nd0 i := by
  unfold sigChar
  split
  · have h1 : (i : Int) < ndT := by omega
    have h2 : (i : Int) < nd0 := by omega
    simp [h1, h2]
  · rfl

theorem sigDig_trunc_eq {s : List Nat} {s0 : Nat} {nd0 : Int} {ndT i : Nat}
    (hi : i < ndT) :
    sigDig s s0 (if (ndT : Int) < nd0 then ndT else nd0) i = sigDig s s0 nd0 i := by
  unfold sigDig; rw [sigChar_trunc_eq hi]

theorem parsedValue_eq_pow10Q (s : List Nat) (p : Parsed) :
    parsedValue s p = (decFold (sigDig s p.s0 p.nd0) p.nd : Rat) * pow10Q p.e := by
  unfold parsedValue decFold
  by_cases he : 0 ≤ p.e
  · simp only [he, ↓reduceIte]
    generalize hk : p.e.toNat = k
    have heq : p.e = (k : Int) := by omega
    rw [heq, pow10Q_natCast, Rat.natCast_mul]
  · simp only [he, ↓reduceIte]
    generalize hk : (-p.e).toNat = k
    have heq : p.e = -(k : Int) := by omega
    rw [heq, pow10Q_neg_natCast, Rat.mkRat_eq_div, Rat.intCast_natCast, Rat.div_def]

theorem stripZeros_value_eq {s : List Nat} {p : Parsed} (hpos : 0 < p.nd)
    (h0 : sigChar s p.s0 p.nd0 0 ≠ 48) :
    let i0 := stripZeros s p.s0 p.nd0 p.nd
    let e := p.e + ((p.nd : Int) - i0)
    let nd0' : Int := if (i0 : Int) < p.nd0 then i0 else p.nd0
    (decFold (sigDig s p.s0 nd0') i0 : Rat) * pow10Q e = parsedValue s p := by
  intro i0 e nd0'
  obtain ⟨_, hle, _, hzs⟩ := stripZeros_spec s p.s0 p.nd0 p.nd hpos h0
  have hcongr : decFold (sigDig s p.s0 nd0') i0 = decFold (sigDig s p.s0 p.nd0) i0 :=
    decFold_congr fun i hi => sigDig_trunc_eq hi
  have hsuf : decFold (sigDig s p.s0 p.nd0) p.nd =
      decFold (sigDig s p.s0 p.nd0) i0 * 10 ^ (p.nd - i0) := by
    have hsplit := decFold_zero_suffix (dig := sigDig s p.s0 p.nd0) (a := i0) (b := p.nd - i0)
      (fun i hi => by
        unfold sigDig; rw [hzs (i0 + i) (by omega) (by omega)])
    rwa [show i0 + (p.nd - i0) = p.nd by omega] at hsplit
  rw [parsedValue_eq_pow10Q, hcongr, hsuf, Rat.natCast_mul, ← pow10Q_natCast,
    Rat.mul_assoc, ← pow10Q_add]
  congr 2; omega

theorem firstDigits_eq (dig : Nat → Nat) (nd : Nat) :
    firstDigits dig nd =
      (decFold dig (min nd 9),
       if 9 < min nd 16 then decFold (fun i => dig (9 + i)) (min nd 16 - 9) else 0) := by
  unfold firstDigits
  have hgo : ∀ (n : Nat),
      (List.range n).foldl (fun (st : Nat × Nat) i =>
        if i < 9 then (10 * st.1 + dig i, st.2) else (st.1, 10 * st.2 + dig i)) (0, 0) =
      (decFold dig (min n 9), if 9 < n then decFold (fun i => dig (9 + i)) (n - 9) else 0) := by
    intro n
    induction n with
    | zero => simp [decFold_zero]
    | succ n ih =>
      rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil, ih]
      by_cases hn : n < 9
      · simp only [hn, ↓reduceIte, show min (n + 1) 9 = n + 1 by omega,
          show min n 9 = n by omega, show ¬ 9 < n by omega, show ¬ 9 < n + 1 by omega,
          decFold_succ]
      · by_cases hn9 : n = 9
        · subst hn9
          simp [decFold_succ, decFold_zero]
        · have hgt : 9 < n := by omega
          have hgt1 : 9 < n + 1 := by omega
          simp only [hn, ↓reduceIte, show min (n + 1) 9 = 9 by omega,
            show min n 9 = 9 by omega, hgt, hgt1,
            show n + 1 - 9 = (n - 9) + 1 by omega, decFold_succ,
            show 9 + (n - 9) = n by omega]
  have h := hgo (min nd 16)
  simp only [show min (min nd 16) 9 = min nd 9 by omega] at h
  exact h

theorem firstDigits_rv1_exact {dig : Nat → Nat} {nd : Nat}
    (hdig : ∀ i < nd, dig i ≤ 9) (hnd : nd ≤ 15) :
    let (y, z) := firstDigits dig nd
    let k := min nd 16
    let rv1 := if 9 < k then F64.add (F64.mul (tens (k - 9)) (ofInt y)) (ofInt z) else ofInt y
    rv1 = ofInt (decFold dig nd) ∧ rv1.isFinite = true ∧ rv1.sign = false ∧
      rv1.toRat = (decFold dig nd : Rat) := by
  rw [firstDigits_eq]
  have hk : min nd 16 = nd := by omega
  dsimp only
  rw [hk]
  have hy_lt : decFold dig (min nd 9) < 10 ^ 9 := by
    have := decFold_lt (dig := dig) (n := min nd 9) (fun i hi => hdig i (by omega))
    exact Nat.lt_of_lt_of_le this (Nat.pow_le_pow_right (by omega) (by omega))
  have hy_small : (decFold dig (min nd 9) : Int).natAbs < 2 ^ 53 := by omega
  obtain ⟨hyf, hyr⟩ := ofInt_small hy_small
  rw [Rat.intCast_natCast] at hyr
  have hys : (ofInt (decFold dig (min nd 9))).sign = false := by
    unfold F64.ofInt; exact ofRat_nonneg_sign_false (Rat.natCast_nonneg)
  by_cases h9 : 9 < nd
  · simp only [h9, ↓reduceIte, show min nd 9 = 9 by omega] at hyf hyr hys hy_lt ⊢
    have hrem_lt : nd - 9 ≤ 6 := by omega
    have hz_lt : decFold (fun i => dig (9 + i)) (nd - 9) < 10 ^ (nd - 9) :=
      decFold_lt fun i hi => hdig (9 + i) (by omega)
    have hz_le : decFold (fun i => dig (9 + i)) (nd - 9) < 10 ^ 6 :=
      Nat.lt_of_lt_of_le hz_lt (Nat.pow_le_pow_right (by omega) hrem_lt)
    have hz_small : (decFold (fun i => dig (9 + i)) (nd - 9) : Int).natAbs < 2 ^ 53 := by omega
    obtain ⟨hzf, hzr⟩ := ofInt_small hz_small
    rw [Rat.intCast_natCast] at hzr
    obtain ⟨htf, htr⟩ := tens_exact (nd - 9) (by omega)
    have hprod_lt : decFold dig 9 * 10 ^ (nd - 9) < 2 ^ 53 := by
      have : decFold dig 9 * 10 ^ (nd - 9) < 10 ^ 9 * 10 ^ 6 := by
        calc decFold dig 9 * 10 ^ (nd - 9)
            < 10 ^ 9 * 10 ^ (nd - 9) := Nat.mul_lt_mul_of_pos_right hy_lt (Nat.pow_pos (by decide : 0 < 10))
          _ ≤ 10 ^ 9 * 10 ^ 6 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide : 1 ≤ 10) hrem_lt)
      omega
    have hsum_eq : decFold dig 9 * 10 ^ (nd - 9) + decFold (fun i => dig (9 + i)) (nd - 9) =
        decFold dig nd := by
      have := decFold_split dig 9 (nd - 9)
      rw [show 9 + (nd - 9) = nd by omega] at this; exact this.symm
    have hsum_lt : decFold dig nd < 2 ^ 53 := by
      have := decFold_lt hdig
      have : 10 ^ nd ≤ 10 ^ 15 := Nat.pow_le_pow_right (by omega) hnd
      omega
    have hm_exact : F64.mul (tens (nd - 9)) (ofInt ((decFold dig 9 : Nat) : Int)) =
        ofInt ((decFold dig 9 * 10 ^ (nd - 9) : Nat) : Int) := by
      rw [mul_of_finite htf hyf, htr, hyr,
        show ((10 ^ (nd - 9) : Nat) : Rat) * (decFold dig 9 : Rat) =
          ((decFold dig 9 * 10 ^ (nd - 9) : Nat) : Rat) by rw [Rat.natCast_mul, Rat.mul_comm]]
      by_cases h0 : decFold dig 9 * 10 ^ (nd - 9) = 0
      · simp only [h0, show ((0 : Nat) : Rat) = 0 from rfl, ↓reduceIte]
        have hs0 : (tens (nd - 9)).sign = false := tens_sign_false _ (by omega)
        rw [hs0, hys]; decide +kernel
      · have hne : ((decFold dig 9 * 10 ^ (nd - 9) : Nat) : Rat) ≠ 0 :=
          Rat.ne_of_gt (natCast_pos' (by omega))
        rw [ite_eq_right hne]; rfl
    obtain ⟨hmf, hmr⟩ := ofInt_small (n := ((decFold dig 9 * 10 ^ (nd - 9) : Nat) : Int)) (by omega)
    rw [Rat.intCast_natCast] at hmr
    have hadd_eq : F64.add (ofInt ((decFold dig 9 * 10 ^ (nd - 9) : Nat) : Int))
        (ofInt ((decFold (fun i => dig (9 + i)) (nd - 9) : Nat) : Int)) =
        ofInt ((decFold dig nd : Nat) : Int) := by
      rw [add_of_finite hmf hzf, hmr, hzr,
        show ((decFold dig 9 * 10 ^ (nd - 9) : Nat) : Rat) + (decFold (fun i => dig (9 + i)) (nd - 9) : Rat) =
          (decFold dig nd : Rat) by rw [← Rat.natCast_add, hsum_eq]]
      by_cases h0 : decFold dig nd = 0
      · simp only [h0, show ((0 : Nat) : Rat) = 0 from rfl, ↓reduceIte]
        have hss : (ofInt ((decFold dig 9 * 10 ^ (nd - 9) : Nat) : Int)).sign = false :=
          ofRat_nonneg_sign_false Rat.natCast_nonneg
        rw [hss, Bool.false_and]; decide +kernel
      · have hne : (decFold dig nd : Rat) ≠ 0 := Rat.ne_of_gt (natCast_pos' (by omega))
        rw [ite_eq_right hne]; rfl
    rw [hm_exact, hadd_eq]
    obtain ⟨hf', hr'⟩ := ofInt_small (n := ((decFold dig nd : Nat) : Int)) (by omega)
    rw [Rat.intCast_natCast] at hr'
    exact ⟨rfl, hf', ofRat_nonneg_sign_false Rat.natCast_nonneg, hr'⟩
  · simp only [h9, ↓reduceIte, show min nd 9 = nd by omega] at hyf hyr hys ⊢
    exact ⟨trivial, hyf, hys, hyr⟩

theorem firstDigits_rv1_spec {dig : Nat → Nat} {nd : Nat}
    (hdig : ∀ i < nd, dig i ≤ 9) (hpos : 1 ≤ nd) (h0 : 1 ≤ dig 0) :
    let (y, z) := firstDigits dig nd
    let k := min nd 16
    let rv1 := if 9 < k then F64.add (F64.mul (tens (k - 9)) (ofInt y)) (ofInt z) else ofInt y
    rv1.isFinite = true ∧ rv1.sign = false ∧
      (1 - 12 * pw (-53)) * (decFold dig k : Rat) ≤ rv1.toRat ∧
      rv1.toRat ≤ (1 + 12 * pw (-53)) * (decFold dig k : Rat) := by
  by_cases h15 : nd ≤ 15
  · have hex := firstDigits_rv1_exact hdig h15
    dsimp only at hex ⊢
    rw [show min nd 16 = nd by omega] at hex ⊢
    obtain ⟨_, hf, hs, hr⟩ := hex
    rw [hr]
    have hnn : (0 : Rat) ≤ (decFold dig nd : Rat) := Rat.natCast_nonneg
    have hpm : 0 ≤ 12 * pw (-53) := Rat.mul_nonneg (by decide) (Rat.le_of_lt (pw_pos _))
    exact ⟨hf, hs, by grind, by grind⟩
  · rw [firstDigits_eq]
    have hk : min nd 16 = 16 := by omega
    dsimp only
    rw [hk]
    simp only [show (9 : Nat) < 16 by decide, ↓reduceIte, show min nd 9 = 9 by omega,
      show (16 : Nat) - 9 = 7 by decide]
    have hy_lt : decFold dig 9 < 10 ^ 9 := decFold_lt fun i hi => hdig i (by omega)
    have hz_lt : decFold (fun i => dig (9 + i)) 7 < 10 ^ 7 :=
      decFold_lt fun i hi => hdig (9 + i) (by omega)
    have h16_eq : decFold dig 9 * 10 ^ 7 + decFold (fun i => dig (9 + i)) 7 = decFold dig 16 := by
      have := decFold_split dig 9 7
      rw [show 9 + 7 = 16 by decide] at this; exact this.symm
    have h16_lo : 10 ^ 15 ≤ decFold dig 16 := decFold_ge_pow10 (n := 16) (by decide) h0
    have h16_hi : decFold dig 16 < 10 ^ 16 := decFold_lt fun i hi => hdig i (by omega)
    have hy_lo : 10 ^ 8 ≤ decFold dig 9 := decFold_ge_pow10 (n := 9) (by decide) h0
    obtain ⟨hyf, hyr⟩ := ofInt_small (n := (decFold dig 9 : Nat)) (by omega)
    rw [Rat.intCast_natCast] at hyr
    obtain ⟨hzf, hzr⟩ := ofInt_small (n := (decFold (fun i => dig (9 + i)) 7 : Nat)) (by omega)
    rw [Rat.intCast_natCast] at hzr
    obtain ⟨htf, htr⟩ := tens_exact 7 (by decide)
    have hprod_lt : decFold dig 9 * 10 ^ 7 < 10 ^ 16 := by
      calc decFold dig 9 * 10 ^ 7 < 10 ^ 9 * 10 ^ 7 :=
            Nat.mul_lt_mul_of_pos_right hy_lt (Nat.pow_pos (by decide : 0 < 10))
        _ = 10 ^ 16 := by decide
    have hprod_pos : 0 < decFold dig 9 * 10 ^ 7 := Nat.mul_pos (by omega) (by decide)
    let P : Rat := ((decFold dig 9 * 10 ^ 7 : Nat) : Rat)
    let Z : Rat := (decFold (fun i => dig (9 + i)) 7 : Rat)
    let D : Rat := (decFold dig 16 : Rat)
    have hPD : P + Z = D := by dsimp only [P, Z, D]; exact_mod_cast h16_eq
    have hZ_nn : 0 ≤ Z := Rat.natCast_nonneg
    have hP_pos : 0 < P := natCast_pos' hprod_pos
    have hD_nn : 0 ≤ D := Rat.natCast_nonneg
    have hm_eq : F64.mul (tens 7) (ofInt ((decFold dig 9 : Nat) : Int)) = ofRat P := by
      rw [mul_of_finite htf hyf, htr, hyr,
        show ((10 ^ 7 : Nat) : Rat) * (decFold dig 9 : Rat) = P by
          dsimp only [P]; rw [Rat.natCast_mul, Rat.mul_comm],
        ite_eq_right (Rat.ne_of_gt hP_pos)]
    have hP_lo : pw (-1022) ≤ P := by
      have h1 : pw (-1022) ≤ 1 := by rw [← pw_zero]; exact pw_le (by decide)
      have h2 : (1 : Rat) ≤ P := by dsimp only [P]; exact_mod_cast (by omega : 1 ≤ decFold dig 9 * 10 ^ 7)
      exact Rat.le_trans h1 h2
    have hP_hi : P < overflowLimit := by
      have h1 : P ≤ pw 54 := by
        dsimp only [P]; rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]
        exact_mod_cast (by omega : decFold dig 9 * 10 ^ 7 ≤ 2 ^ 54)
      exact rat_lt_of_le_of_lt h1 (pw_le_overflowLimit (e := 54) (by decide))
    obtain ⟨hmf, _, hml, hmh⟩ := ofRat_rel_pos hP_lo hP_hi
    have hp53_nn : 0 ≤ pw (-53) := Rat.le_of_lt (pw_pos (-53))
    have h1m_le1 : 1 - pw (-53) ≤ 1 := by
      have h := one_sub_pw53_mono (a := 0) (b := 1) (by decide)
      rwa [Rat.one_mul, Rat.zero_mul, show (1 : Rat) - 0 = 1 by decide +kernel] at h
    have h1_le1p : 1 ≤ 1 + pw (-53) := by
      have h := one_add_pw53_mono (a := 0) (b := 1) (by decide)
      rwa [Rat.one_mul, Rat.zero_mul, Rat.add_zero] at h
    have h1m_half : (1 / 2 : Rat) ≤ 1 - pw (-53) := by
      have h := half_le_one_sub_pw53 (c := 1) (by decide)
      rwa [Rat.one_mul] at h
    have h1m_nn : (0 : Rat) ≤ 1 - pw (-53) := Rat.le_trans (by decide +kernel) h1m_half
    have h1p_le2 : 1 + pw (-53) ≤ 2 := by
      have h := one_add_pw53_le_two (c := 1) (by decide)
      rwa [Rat.one_mul] at h
    have h1p_nn : (0 : Rat) ≤ 1 + pw (-53) := Rat.le_trans (by decide : (0 : Rat) ≤ 1) h1_le1p
    have hsum_lo : (1 - pw (-53)) * D ≤ (ofRat P).toRat + Z := by
      rw [← hPD, Rat.mul_add]
      have hz1 : (1 - pw (-53)) * Z ≤ 1 * Z := Rat.mul_le_mul_of_nonneg_right h1m_le1 hZ_nn
      rw [Rat.one_mul] at hz1
      exact rat_add_le_add hml hz1
    have hsum_hi : (ofRat P).toRat + Z ≤ (1 + pw (-53)) * D := by
      rw [← hPD, Rat.mul_add]
      have hz1 : 1 * Z ≤ (1 + pw (-53)) * Z := Rat.mul_le_mul_of_nonneg_right h1_le1p hZ_nn
      rw [Rat.one_mul] at hz1
      exact rat_add_le_add hmh hz1
    have hD_ge1 : (1 : Rat) ≤ D := by dsimp only [D]; exact_mod_cast (by omega : 1 ≤ decFold dig 16)
    have hsum_ge_lo : pw (-1022) ≤ (ofRat P).toRat + Z := by
      have h1 : pw (-1022) ≤ 1 - pw (-53) := by
        have ha : pw (-1022) ≤ 1 / 2 := by rw [show (1 / 2 : Rat) = pw (-1) by decide +kernel]; exact pw_le (by decide)
        exact Rat.le_trans ha h1m_half
      have h2 := Rat.mul_le_mul_of_nonneg_left hD_ge1 h1m_nn
      rw [Rat.mul_one] at h2
      exact Rat.le_trans h1 (Rat.le_trans h2 hsum_lo)
    have hsum_lt_hi : (ofRat P).toRat + Z < overflowLimit := by
      have hD_le : D ≤ pw 54 := by
        dsimp only [D]; rw [show (54 : Int) = ((54 : Nat) : Int) from rfl, pw_natCast]
        exact_mod_cast (by omega : decFold dig 16 ≤ 2 ^ 54)
      have h1 := Rat.mul_le_mul_of_nonneg_right h1p_le2 hD_nn
      have h2 := Rat.mul_le_mul_of_nonneg_left hD_le (by decide : (0 : Rat) ≤ 2)
      have h3 : 2 * pw 54 = pw 55 := by rw [show (55 : Int) = 1 + 54 by decide, pw_add, pw_one]
      exact rat_lt_of_le_of_lt (Rat.le_trans hsum_hi (Rat.le_trans h1 (h3 ▸ h2))) (pw_le_overflowLimit (e := 55) (by decide))
    have hsum_pos : 0 < (ofRat P).toRat + Z := rat_lt_of_lt_of_le (pw_pos (-1022)) hsum_ge_lo
    rw [hm_eq, add_of_finite hmf hzf, hzr, ite_eq_right (Rat.ne_of_gt hsum_pos)]
    obtain ⟨hf, hs, hrl, hrh⟩ := ofRat_rel_pos hsum_ge_lo hsum_lt_hi
    refine ⟨hf, hs, ?_, ?_⟩
    · have h1 := Rat.mul_le_mul_of_nonneg_left hsum_lo h1m_nn
      rw [← Rat.mul_assoc] at h1
      have hsq : 1 - 12 * pw (-53) ≤ (1 - pw (-53)) * (1 - pw (-53)) := by
        have h24 : 1 - 12 * pw (-53) ≤ 1 - 2 * pw (-53) := one_sub_pw53_mono (by decide)
        have h2eq : ∀ u : Rat, (1 - u) * (1 - u) = 1 - 2 * u + u * u := fun u => by grind
        rw [h2eq]
        have hadd := rat_add_le_add (Rat.le_refl (a := 1 - 2 * pw (-53))) (Rat.mul_nonneg hp53_nn hp53_nn)
        rw [Rat.add_zero] at hadd
        exact Rat.le_trans h24 hadd
      exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hsq hD_nn) (Rat.le_trans h1 hrl)
    · have h1 := Rat.mul_le_mul_of_nonneg_left hsum_hi h1p_nn
      rw [← Rat.mul_assoc] at h1
      have hsq : (1 + pw (-53)) * (1 + pw (-53)) ≤ 1 + 12 * pw (-53) := by
        have h2eq : ∀ u : Rat, (1 + u) * (1 + u) = 1 + 2 * u + u * u := fun u => by grind
        rw [h2eq]
        have hle1 : pw (-53) * pw (-53) ≤ pw (-53) := by
          have := Rat.mul_le_mul_of_nonneg_right (Rat.le_trans pw_neg53_le_half (by decide +kernel : (1 / 2 : Rat) ≤ 1)) hp53_nn
          rwa [Rat.one_mul] at this
        have hsum3 : 1 + 2 * pw (-53) + pw (-53) * pw (-53) ≤ 1 + 3 * pw (-53) := by
          have h := rat_add_le_add (Rat.le_refl (a := 1 + 2 * pw (-53))) hle1
          rw [Rat.add_assoc 1 (2 * pw (-53)) (pw (-53)), show 2 * pw (-53) + pw (-53) = 3 * pw (-53) by
            rw [show (3 : Rat) = 2 + 1 by decide +kernel, Rat.add_mul, Rat.one_mul]] at h
          exact h
        exact Rat.le_trans hsum3 (one_add_pw53_mono (by decide))
      exact Rat.le_trans hrh (Rat.le_trans h1 (Rat.mul_le_mul_of_nonneg_right hsq hD_nn))

theorem s2b_normal_and_val {dig : Nat → Nat} {nd : Nat}
    (hdig : ∀ i < nd, dig i ≤ 9) (hpos : 1 ≤ nd) (h0 : 1 ≤ dig 0) :
    let y := decFold dig (min nd 9)
    let b := s2b dig nd y
    Normal b ∧ b.val = decFold dig nd ∧ 0 < b.val := by
  intro y b
  have hy_lt : y < 10 ^ 9 := by
    have := decFold_lt (dig := dig) (n := min nd 9) (fun i hi => hdig i (by omega))
    exact Nat.lt_of_lt_of_le this (Nat.pow_le_pow_right (by omega) (by omega))
  have hy_pos : 0 < y := by
    have := decFold_ge_pow10 (dig := dig) (n := min nd 9) (by omega) h0
    have := Nat.pow_pos (by omega : 0 < 10) (n := min nd 9 - 1)
    omega
  have hval : b.val = decFold dig nd := by
    have hs := s2bValue_proven.1 dig nd y (by omega)
    dsimp only [b]; rw [hs]
    by_cases h9 : nd ≤ 9
    · simp only [h9, ↓reduceIte, y, show min nd 9 = nd by omega]
    · simp only [h9, ↓reduceIte, decAppend_eq_decFold]
      have hsp := decFold_split dig 9 (nd - 9)
      rw [show 9 + (nd - 9) = nd by omega] at hsp
      have hy9 : y = decFold dig 9 := by simp [y, show min nd 9 = 9 by omega]
      rw [hy9, ← hsp]
  have hloop_n : ∀ (n i : Nat) (acc : Bigint), Normal acc → (∀ j < n, dig (i + j) ≤ 9) →
      Normal (s2bLoop dig n i acc) := by
    intro n
    induction n with
    | zero => intro i acc hacc _; exact hacc
    | succ n ih =>
      intro i acc hacc hd
      unfold s2bLoop
      exact ih (i + 1) _ (multadd_normal hacc (by decide) (by decide) (by
        have h0' := hd 0 (by omega); simp only [Nat.add_zero] at h0'; omega)) (fun j hj => by
          have := hd (j + 1) (by omega); rwa [show i + (j + 1) = i + 1 + j by omega] at this)
  have hnorm : Normal b := by
    dsimp only [b]; unfold s2b
    have h0n : Normal { x := [y] } := normal_i2b (by omega)
    split
    · exact h0n
    · exact hloop_n (nd - 9) 9 _ h0n (fun j hj => hdig (9 + j) (by omega))
  exact ⟨hnorm, hval, by rw [hval]; have := decFold_ge_pow10 hpos h0; have := Nat.pow_pos (by decide : 0 < 10) (n := nd - 1); omega⟩

theorem trunc18_spec {s : List Nat} {s0 : Nat} {nd0 : Int} {nd : Nat} {e : Int}
    (hdig : ∀ i < nd, isDigit (sigChar s s0 nd0 i) = true)
    (h0 : sigChar s s0 nd0 0 ≠ 48)
    (hlast : sigChar s s0 nd0 (nd - 1) ≠ 48)
    (hgt : STRTOD_DIGLIM < nd) :
    let it := stripZeros s s0 nd0 18
    let ndT := it
    let nd0T : Int := if (ndT : Int) < nd0 then ndT else nd0
    let eT := e + ((nd : Int) - it)
    let dig := sigDig s s0 nd0
    let digT := sigDig s s0 nd0T
    let V := (decFold dig nd : Rat) * pow10Q e
    let V_t := (decFold digT ndT : Rat) * pow10Q eT
    1 ≤ ndT ∧ ndT ≤ 18 ∧ ndT < nd ∧
    (∀ i < ndT, digT i ≤ 9) ∧ 1 ≤ digT 0 ∧ digT (ndT - 1) ≠ 0 ∧
    0 < V - V_t ∧ V - V_t < pw (-56) * V_t ∧
    (decFold dig (min nd 16) : Rat) * pow10Q (e + ((nd : Int) - min nd 16)) ≤ V_t ∧
    V_t < ((decFold dig (min nd 16) + 1 : Nat) : Rat) * pow10Q (e + ((nd : Int) - min nd 16)) := by
  intro it ndT nd0T eT dig digT V V_t
  have hgt40 : 40 < nd := hgt
  obtain ⟨h1, hle18, hlastT, hzs⟩ := stripZeros_spec s s0 nd0 18 (by decide) h0
  have hlt_nd : ndT < nd := by omega
  have hdig_le : ∀ i < nd, dig i ≤ 9 := fun i hi => sigDig_le_nine (hdig i hi)
  have hdigT_le : ∀ i < ndT, digT i ≤ 9 := fun i hi => by
    show sigDig s s0 nd0T i ≤ 9
    rw [sigDig_trunc_eq hi]; exact hdig_le i (by omega)
  have hdig0_pos : 1 ≤ dig 0 := sigDig_pos_of_ne48 (hdig 0 (by omega)) h0
  have hdigT0_pos : 1 ≤ digT 0 := by
    show 1 ≤ sigDig s s0 nd0T 0
    rw [sigDig_trunc_eq (by omega)]; exact hdig0_pos
  have hdigT_last : digT (ndT - 1) ≠ 0 := by
    show sigDig s s0 nd0T (ndT - 1) ≠ 0
    rw [sigDig_trunc_eq (by omega)]
    have hpos_last : 1 ≤ sigDig s s0 nd0 (ndT - 1) := sigDig_pos_of_ne48 (hdig (ndT - 1) (by omega)) hlastT
    omega
  have hcongrT : decFold digT ndT = decFold dig ndT :=
    decFold_congr fun i hi => sigDig_trunc_eq hi
  have h18_eq : decFold dig 18 = decFold dig ndT * 10 ^ (18 - ndT) := by
    have hsp := decFold_zero_suffix (dig := dig) (a := ndT) (b := 18 - ndT)
      (fun i hi => by unfold dig sigDig; rw [hzs (ndT + i) (by omega) (by omega)])
    rwa [show ndT + (18 - ndT) = 18 by omega] at hsp
  have hVt_eq : V_t = (decFold dig 18 : Rat) * pow10Q (e + ((nd : Int) - 18)) := by
    show (decFold digT ndT : Rat) * pow10Q eT = _
    rw [hcongrT, h18_eq, Rat.natCast_mul, ← pow10Q_natCast, Rat.mul_assoc, ← pow10Q_add]
    congr 2; omega
  have hsplit_nd : decFold dig nd = decFold dig 18 * 10 ^ (nd - 18) +
      decFold (fun i => dig (18 + i)) (nd - 18) := by
    have hsp := decFold_split dig 18 (nd - 18)
    rwa [show 18 + (nd - 18) = nd by omega] at hsp
  have htail_pos : 0 < decFold (fun i => dig (18 + i)) (nd - 18) := by
    have hlast_pos : 1 ≤ dig (nd - 1) := sigDig_pos_of_ne48 (hdig (nd - 1) (by omega)) hlast
    have hsp2 := decFold_split (fun i => dig (18 + i)) (nd - 1 - 18) 1
    rw [show nd - 1 - 18 + 1 = nd - 18 by omega, decFold_succ, decFold_zero] at hsp2
    have hd_eq : dig (18 + (nd - 1 - 18 + 0)) = dig (nd - 1) := by congr 1; omega
    rw [hd_eq] at hsp2; omega
  have htail_lt : decFold (fun i => dig (18 + i)) (nd - 18) < 10 ^ (nd - 18) :=
    decFold_lt fun i hi => hdig_le (18 + i) (by omega)
  have hdiff_eq : V - V_t = (decFold (fun i => dig (18 + i)) (nd - 18) : Rat) * pow10Q e := by
    show (decFold dig nd : Rat) * pow10Q e - V_t = _
    rw [hVt_eq, show e + ((nd : Int) - 18) = e + ((nd - 18 : Nat) : Int) by omega,
      pow10Q_add, pow10Q_natCast, hsplit_nd, Rat.natCast_add, Rat.natCast_mul]
    grind
  have hdiff_pos : 0 < V - V_t := by
    rw [hdiff_eq]; exact Rat.mul_pos (natCast_pos' htail_pos) (pow10Q_pos e)
  have hdiff_lt : V - V_t < pow10Q (e + ((nd : Int) - 18)) := by
    rw [hdiff_eq, show e + ((nd : Int) - 18) = e + ((nd - 18 : Nat) : Int) by omega,
      pow10Q_add, pow10Q_natCast]
    have h1' : (decFold (fun i => dig (18 + i)) (nd - 18) : Rat) < ((10 ^ (nd - 18) : Nat) : Rat) :=
      Rat.natCast_lt_natCast.2 htail_lt
    have := Rat.mul_lt_mul_of_pos_right h1' (pow10Q_pos e)
    grind
  have hVt_lo : pow10Q (e + ((nd : Int) - 1)) ≤ V_t := by
    rw [hVt_eq]
    have h18_lo : 10 ^ 17 ≤ decFold dig 18 := decFold_ge_pow10 (n := 18) (by decide) hdig0_pos
    calc pow10Q (e + ((nd : Int) - 1))
        = pow10Q ((17 : Nat) : Int) * pow10Q (e + ((nd : Int) - 18)) := by rw [← pow10Q_add]; congr 1; omega
      _ = ((10 ^ 17 : Nat) : Rat) * pow10Q (e + ((nd : Int) - 18)) := by rw [pow10Q_natCast]
      _ ≤ (decFold dig 18 : Rat) * pow10Q (e + ((nd : Int) - 18)) :=
          Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 h18_lo) (Rat.le_of_lt (pow10Q_pos _))
  have hdiff_rel : V - V_t < pw (-56) * V_t := by
    have hpow : pow10Q (-17) < pw (-56) := by
      rw [show (-17 : Int) = -((17 : Nat) : Int) from rfl, pow10Q_neg_natCast,
        show (-56 : Int) = -((56 : Nat) : Int) from rfl, pw_neg, pw_natCast]
      exact rat_inv_lt_of_lt (natCast_pos' (Nat.two_pow_pos 56)) (Rat.natCast_lt_natCast.2 (by decide))
    have h1 := Rat.mul_lt_mul_of_pos_right hpow (pow10Q_pos (e + ((nd : Int) - 1)))
    have h2 := Rat.mul_le_mul_of_nonneg_left hVt_lo (Rat.le_of_lt (pw_pos (-56)))
    have h3 : pow10Q (e + ((nd : Int) - 18)) = pow10Q (-17) * pow10Q (e + ((nd : Int) - 1)) := by
      rw [← pow10Q_add]; congr 1; omega
    rw [h3] at hdiff_lt
    exact rat_lt_of_lt_of_le (rat_lt_trans hdiff_lt h1) h2
  have hmin16 : min nd 16 = 16 := by omega
  have h18_16 := decFold_split dig 16 2
  rw [show 16 + 2 = 18 by decide] at h18_16
  have h2_lt : decFold (fun i => dig (16 + i)) 2 < 100 :=
    decFold_lt fun i hi => hdig_le (16 + i) (by omega)
  have hVt_lo16 : (decFold dig 16 : Rat) * pow10Q (e + ((nd : Int) - 16)) ≤ V_t := by
    rw [hVt_eq, show e + ((nd : Int) - 16) = ((2 : Nat) : Int) + (e + ((nd : Int) - 18)) by omega,
      pow10Q_add ((2 : Nat) : Int), pow10Q_natCast 2, h18_16, Rat.natCast_add, Rat.natCast_mul]
    have := Rat.mul_nonneg (Rat.natCast_nonneg (a := decFold (fun i => dig (16 + i)) 2))
      (Rat.le_of_lt (pow10Q_pos (e + ((nd : Int) - 18))))
    grind
  have hVt_hi16 : V_t < ((decFold dig 16 + 1 : Nat) : Rat) * pow10Q (e + ((nd : Int) - 16)) := by
    rw [hVt_eq, show e + ((nd : Int) - 16) = ((2 : Nat) : Int) + (e + ((nd : Int) - 18)) by omega,
      pow10Q_add ((2 : Nat) : Int), pow10Q_natCast 2, h18_16]
    have hlt_n : decFold dig 16 * 10 ^ 2 + decFold (fun i => dig (16 + i)) 2 <
        (decFold dig 16 + 1) * 10 ^ 2 := by
      have : 10 ^ 2 = 100 := by decide
      rw [this]; omega
    have hlt_r := Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 hlt_n)
      (pow10Q_pos (e + ((nd : Int) - 18)))
    rw [Rat.natCast_mul] at hlt_r
    grind
  refine ⟨h1, hle18, hlt_nd, hdigT_le, hdigT0_pos, hdigT_last, hdiff_pos, hdiff_rel, ?_, ?_⟩
  · change (decFold dig (min nd 16) : Rat) * pow10Q (e + ((nd : Int) - min nd 16)) ≤ V_t
    rw [hmin16]; exact hVt_lo16
  · change V_t < ((decFold dig (min nd 16) + 1 : Nat) : Rat) * pow10Q (e + ((nd : Int) - min nd 16))
    rw [hmin16]; exact hVt_hi16

/-! ## Full Clinger fast path -/

theorem strtodFast_spec {rv : F64} {n nd : Nat} {e : Int} {r : F64}
    (hdig : 0 < n) (hn_lt : n < 10 ^ nd) (hnd : nd ≤ 15)
    (hrv : rv = ofInt n)
    (hfast : strtodFast rv nd e = some r) :
    r = ofRat ((n : Rat) * pow10Q e) := by
  have hn15 : n < 10 ^ 15 := Nat.lt_of_lt_of_le hn_lt (Nat.pow_le_pow_right (by decide) hnd)
  by_cases he : -22 ≤ e ∧ e ≤ 22
  · obtain ⟨hp, hm⟩ := strtodFastPathExact_proven n nd e.natAbs hdig hn15 hnd (by omega)
    rw [hrv] at hfast
    by_cases hnn : 0 ≤ e
    · have heq : e = (e.natAbs : Int) := by omega
      rw [heq] at hfast ⊢
      rw [hp] at hfast
      simp only [Option.some.injEq] at hfast
      rw [← hfast, pow10Q_natCast]
    · have hpos : 0 < e.natAbs := by omega
      have heq : e = -(e.natAbs : Int) := by omega
      rw [heq] at hfast ⊢
      rw [hm hpos] at hfast
      simp only [Option.some.injEq] at hfast
      rw [← hfast, pow10Q_neg_natCast, Rat.div_def]
  · unfold strtodFast at hfast
    simp only [show nd ≤ 15 from hnd, ↓reduceIte] at hfast
    by_cases hz : (e == 0) = true
    · have : e = 0 := by simpa using hz
      omega
    · simp only [hz, Bool.false_eq_true, ↓reduceIte] at hfast
      by_cases hp : 0 < e
      · have hgt22 : ¬ e ≤ 22 := by omega
        simp only [hp, ↓reduceIte, hgt22] at hfast
        by_cases hle : e ≤ 22 + ((15 - nd : Nat) : Int)
        · simp only [hle, ↓reduceIte, Option.some.injEq] at hfast
          let i := 15 - nd
          have h1 : n * 10 ^ i < 10 ^ 15 := by
            calc n * 10 ^ i < 10 ^ nd * 10 ^ i :=
                  Nat.mul_lt_mul_of_pos_right hn_lt (Nat.pow_pos (by decide))
              _ = 10 ^ (nd + i) := (Nat.pow_add 10 nd i).symm
              _ = 10 ^ 15 := by congr 1; omega
          obtain ⟨hf1, hr1⟩ := ofInt_small (n := (n : Int)) (by omega)
          obtain ⟨hf2, hr2⟩ := ofInt_small (n := ((n * 10 ^ i : Nat) : Int)) (by omega)
          obtain ⟨hti_f, hti_r⟩ := tens_exact i (by omega)
          have hne1 : (n : Rat) * ((10 ^ i : Nat) : Rat) ≠ 0 :=
            Rat.ne_of_gt (Rat.mul_pos (natCast_pos' hdig) (natCast_pos' (Nat.pow_pos (by decide))))
          have hm1 : F64.mul (ofInt n) (tens i) = ofInt ((n * 10 ^ i : Nat) : Int) := by
            rw [mul_of_finite hf1 hti_f, hr1, hti_r, Rat.intCast_natCast, ite_eq_right hne1]
            show ofRat ((n : Rat) * ((10 ^ i : Nat) : Rat)) = ofRat ((n * 10 ^ i : Nat) : Rat)
            rw [Rat.natCast_mul]
          obtain ⟨hte_f, hte_r⟩ := tens_exact (e - i).toNat (by omega)
          have hne2 : ((n * 10 ^ i : Nat) : Rat) * ((10 ^ (e - i).toNat : Nat) : Rat) ≠ 0 :=
            Rat.ne_of_gt (Rat.mul_pos (natCast_pos' (Nat.mul_pos hdig (Nat.pow_pos (by decide))))
              (natCast_pos' (Nat.pow_pos (by decide))))
          change (rv.mul (tens i)).mul (tens (e - i).toNat) = r at hfast
          rw [← hfast, hrv, hm1, mul_of_finite hf2 hte_f, hr2, hte_r, Rat.intCast_natCast,
            ite_eq_right hne2, Rat.natCast_mul, Rat.mul_assoc, ← pow10Q_natCast i,
            ← pow10Q_natCast (e - i).toNat, ← pow10Q_add]
          congr 3; omega
        · simp [hle] at hfast
      · have hlt22 : ¬ (-22 : Int) ≤ e := by omega
        simp [hp, hlt22] at hfast

/-! ## `tinytens_rel`, `ScaledValid`, `InitClose` -/

theorem tinytens_rel : ∀ j : Nat, j < 5 →
    (tinytens j).isFinite = true ∧ (tinytens j).sign = false ∧
      let T := if j < 4 then pow10Q (-((16 * 2 ^ j : Nat) : Int)) else pw 106 * pow10Q (-256)
      (1 - pw (-53)) * T ≤ (tinytens j).toRat ∧ (tinytens j).toRat ≤ (1 + pw (-53)) * T := by
  have helper_lt4 : ∀ e : Nat, 1 ≤ e → e ≤ 128 →
      (ofRat (mkRat 1 (10 ^ e))).isFinite = true ∧
      (ofRat (mkRat 1 (10 ^ e))).sign = false ∧
      (1 - pw (-53)) * pow10Q (-(e : Int)) ≤ (ofRat (mkRat 1 (10 ^ e))).toRat ∧
      (ofRat (mkRat 1 (10 ^ e))).toRat ≤ (1 + pw (-53)) * pow10Q (-(e : Int)) := by
    intro e _ he
    have hpow_le : 10 ^ e ≤ 10 ^ 128 := Nat.pow_le_pow_right (by decide) he
    have hpow_pos : 0 < 10 ^ e := Nat.pow_pos (by decide)
    have hq_eq : mkRat 1 (10 ^ e) = pow10Q (-(e : Int)) := by
      rw [Rat.mkRat_eq_div, pow10Q_neg_natCast, Rat.div_def]
      show (1 : Rat) * ((10 ^ e : Nat) : Rat)⁻¹ = _; rw [Rat.one_mul]
    rw [hq_eq]
    have hlo : pw (-1022) ≤ pow10Q (-(e : Int)) := by
      rw [show (-1022 : Int) = -((1022 : Nat) : Int) from rfl, pw_neg, pw_natCast, pow10Q_neg_natCast]
      have hnat : 10 ^ e ≤ 2 ^ 1022 := Nat.le_trans hpow_le pow10_128_le_pow2_1022
      exact rat_inv_le_of_le (natCast_pos' hpow_pos) (Rat.natCast_le_natCast.2 hnat)
    have hhi : pow10Q (-(e : Int)) < overflowLimit := by
      have h1 : pow10Q (-(e : Int)) ≤ 1 := by rw [← pow10Q_zero]; exact pow10Q_le (by omega)
      have h2 := pw_le_overflowLimit (e := 0) (by decide)
      rw [pw_zero] at h2; grind
    exact ofRat_rel_pos hlo hhi
  intro j hj
  match j, hj with
  | 0, _ => simpa [tinytens] using helper_lt4 16 (by decide) (by decide)
  | 1, _ => simpa [tinytens] using helper_lt4 32 (by decide) (by decide)
  | 2, _ => simpa [tinytens] using helper_lt4 64 (by decide) (by decide)
  | 3, _ => simpa [tinytens] using helper_lt4 128 (by decide) (by decide)
  | 4, _ =>
    simp only [tinytens, show ¬ (4 : Nat) < 4 by decide, ↓reduceIte]
    have h53_eq : F64.ofInt (2 ^ 53) = F64.ofRat (pw 53) := by
      unfold F64.ofInt; rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; rfl
    have h53_rep : Rep binary64 (pw 53) := by
      refine ⟨2 ^ 52, 1, by decide, by decide, Or.inl ?_⟩
      rw [← pw_natCast 52, ← pw_add]; rfl
    have h53_lt : Rat.abs (pw 53) < overflowLimit := by
      rw [abs_of_nonneg (Rat.le_of_lt (pw_pos 53))]
      exact pw_le_overflowLimit (by decide)
    have h53_fin : (F64.ofInt (2 ^ 53)).isFinite = true := by
      rw [h53_eq]; exact (ofRat_isFinite _).2 h53_lt
    have h53_val : (F64.ofInt (2 ^ 53)).toRat = pw 53 := by
      rw [h53_eq]; exact ofRat_exact h53_rep h53_lt
    have hq_eq : mkRat (2 ^ 53) (10 ^ 256) = pw 53 * pow10Q (-256) := by
      rw [Rat.mkRat_eq_div, show (-256 : Int) = -((256 : Nat) : Int) from rfl,
        pow10Q_neg_natCast, Rat.div_def, show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
      rfl
    have hlo : pw (-1022) ≤ pw 53 * pow10Q (-256) := by
      rw [show (-1022 : Int) = -((1022 : Nat) : Int) from rfl, pw_neg, pw_natCast,
        show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast,
        show (-256 : Int) = -((256 : Nat) : Int) from rfl, pow10Q_neg_natCast]
      have h10pos : (0 : Rat) < ((10 ^ 256 : Nat) : Rat) := natCast_pos' (Nat.pow_pos (by decide))
      have h2pos : (0 : Rat) < ((2 ^ 1022 : Nat) : Rat) := natCast_pos' (Nat.two_pow_pos 1022)
      have hcast : ((10 ^ 256 : Nat) : Rat) ≤ ((2 ^ 53 : Nat) : Rat) * ((2 ^ 1022 : Nat) : Rat) := by
        exact_mod_cast pow10_256_le_pow2_1075
      have h1 := Rat.mul_le_mul_of_nonneg_right hcast (Rat.le_of_lt (rat_inv_pos h10pos))
      rw [Rat.mul_inv_cancel _ (Rat.ne_of_gt h10pos)] at h1
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (rat_inv_pos h2pos))
      rw [Rat.one_mul] at h2
      have heq : ((2 ^ 53 : Nat) : Rat) * ((2 ^ 1022 : Nat) : Rat) *
          ((10 ^ 256 : Nat) : Rat)⁻¹ * ((2 ^ 1022 : Nat) : Rat)⁻¹ =
          ((2 ^ 53 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat)⁻¹ := by
        have hne2 := Rat.ne_of_gt h2pos
        calc ((2 ^ 53 : Nat) : Rat) * ((2 ^ 1022 : Nat) : Rat) *
              ((10 ^ 256 : Nat) : Rat)⁻¹ * ((2 ^ 1022 : Nat) : Rat)⁻¹
            = ((2 ^ 53 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat)⁻¹ *
              (((2 ^ 1022 : Nat) : Rat) * ((2 ^ 1022 : Nat) : Rat)⁻¹) := by
                rw [Rat.mul_assoc, Rat.mul_assoc, Rat.mul_comm ((2 ^ 1022 : Nat) : Rat),
                  ← Rat.mul_assoc, ← Rat.mul_assoc]; simp [Rat.mul_assoc, Rat.mul_comm]
          _ = ((2 ^ 53 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat)⁻¹ := by
                rw [Rat.mul_inv_cancel _ hne2, Rat.mul_one]
      rwa [heq] at h2
    have hhi : pw 53 * pow10Q (-256) < overflowLimit := by
      have h1 : pw 53 * pow10Q (-256) ≤ pw 53 * 1 :=
        Rat.mul_le_mul_of_nonneg_left (by rw [← pow10Q_zero]; exact pow10Q_le (by decide))
          (Rat.le_of_lt (pw_pos 53))
      have h2 := pw_le_overflowLimit (e := 53) (by decide)
      rw [Rat.mul_one] at h1
      exact rat_lt_of_le_of_lt h1 h2
    have hm_rel0 := ofRat_rel_pos hlo hhi
    have hm_eq : ofRat (pw 53 * pow10Q (-256)) = ofRat (mkRat (2 ^ 53) (10 ^ 256)) :=
      congrArg ofRat hq_eq.symm
    rw [hm_eq] at hm_rel0
    generalize hm_def : ofRat (mkRat (2 ^ 53) (10 ^ 256)) = m at hm_rel0 ⊢
    clear hm_def hm_eq hq_eq
    have hm_pos : 0 < m.toRat := by
      have h1 := hm_rel0.2.2.1
      have hle : pw (-53) ≤ 1 / 2 := pw_neg53_le_half
      have hsub : (0 : Rat) < 1 - pw (-53) := by grind
      have h2 := Rat.mul_pos hsub (Rat.mul_pos (pw_pos 53) (pow10Q_pos (-256)))
      exact rat_lt_of_lt_of_le h2 h1
    have hm_hi : m.toRat < 1 := by
      have h1 := hm_rel0.2.2.2
      have h2 : pw 53 * pow10Q (-256) < 1 / 2 := by
        rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast,
          show (-256 : Int) = -((256 : Nat) : Int) from rfl, pow10Q_neg_natCast]
        have h10p : (0 : Rat) < ((10 ^ 256 : Nat) : Rat) := natCast_pos' (Nat.pow_pos (by decide))
        have hnat : 2 * 2 ^ 53 < 10 ^ 256 := by
          have : 2 * 2 ^ 53 < 10 ^ 17 := by decide
          exact Nat.lt_of_lt_of_le this (Nat.pow_le_pow_right (by decide) (by decide))
        have hlt : (2 : Rat) * ((2 ^ 53 : Nat) : Rat) < ((10 ^ 256 : Nat) : Rat) := by
          exact_mod_cast hnat
        have hmul := Rat.mul_lt_mul_of_pos_right hlt (rat_inv_pos h10p)
        rw [Rat.mul_inv_cancel _ (Rat.ne_of_gt h10p)] at hmul
        have hmul2 := Rat.mul_lt_mul_of_pos_left hmul (by decide +kernel : (0 : Rat) < 1 / 2)
        have hl : (1 / 2 : Rat) * (2 * ((2 ^ 53 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat)⁻¹) =
            ((2 ^ 53 : Nat) : Rat) * ((10 ^ 256 : Nat) : Rat)⁻¹ := by
          rw [← Rat.mul_assoc, ← Rat.mul_assoc, show (1 / 2 : Rat) * 2 = 1 by decide +kernel, Rat.one_mul]
        rw [hl, Rat.mul_one] at hmul2
        exact hmul2
      have h3 : (1 + pw (-53)) * (pw 53 * pow10Q (-256)) < 1 := by
        have hle : 1 + pw (-53) ≤ 2 := by
          have : pw (-53) ≤ 1 := by rw [← pw_zero]; exact pw_le (by decide)
          grind
        have ha := Rat.mul_le_mul_of_nonneg_right hle (Rat.le_of_lt (Rat.mul_pos (pw_pos 53) (pow10Q_pos (-256))))
        have hb := Rat.mul_lt_mul_of_pos_left h2 (by decide : (0 : Rat) < 2)
        rw [show (2 : Rat) * (1 / 2) = 1 by decide +kernel] at hb
        exact rat_lt_of_le_of_lt ha hb
      exact rat_lt_of_le_of_lt h1 h3
    have hm_lsb_le : m.lsbExp ≤ -53 := by
      apply Classical.byContradiction; intro hgt
      have hbe : 1023 ≤ m.bexp := by unfold F64.lsbExp at hgt; omega
      have hmge : 2 ^ 52 ≤ m.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
      have h1 : pw 52 * pw (-52) ≤ m.toRat := by
        rw [toRat_of_finite hm_rel0.1, hm_rel0.2.1, ite_eq_right (by decide)]
        calc pw 52 * pw (-52)
            ≤ (m.mant : Rat) * pw (-52) := Rat.mul_le_mul_of_nonneg_right
                (by rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hmge)
                (Rat.le_of_lt (pw_pos _))
          _ ≤ (m.mant : Rat) * pw m.lsbExp := Rat.mul_le_mul_of_nonneg_left
                (pw_le (by unfold F64.lsbExp; omega)) Rat.natCast_nonneg
      rw [← pw_add, show (52 : Int) + -52 = 0 by decide, pw_zero] at h1; grind
    have hq : pw 53 * m.toRat = (m.mant : Rat) * pw (m.lsbExp + 53) := by
      rw [toRat_of_finite hm_rel0.1, hm_rel0.2.1, ite_eq_right (by decide), Rat.mul_comm,
        Rat.mul_assoc, ← pw_add]
    have hrep : Rep binary64 (pw 53 * m.toRat) := by
      rw [hq]; refine ⟨m.mant, m.lsbExp + 53, mant_lt m, ?_, Or.inl rfl⟩
      unfold F64.lsbExp Fmt.etiny binary64; dsimp only; omega
    have hlim : Rat.abs (pw 53 * m.toRat) < overflowLimit := by
      rw [abs_of_nonneg (Rat.mul_nonneg (Rat.le_of_lt (pw_pos 53)) (Rat.le_of_lt hm_pos)), hq]
      have h1 : (m.mant : Rat) ≤ pw 53 := by
        rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
        exact Rat.natCast_le_natCast.2 (Nat.le_of_lt (mant_lt m))
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos (m.lsbExp + 53)))
      rw [← pw_add] at h2
      have h3 := pw_le (show 53 + (m.lsbExp + 53) ≤ 970 by omega)
      have h4 := pw_le_overflowLimit (e := 970) (by decide)
      exact rat_lt_of_le_of_lt (Rat.le_trans h2 h3) h4
    have hne : pw 53 * m.toRat ≠ 0 := Rat.ne_of_gt (Rat.mul_pos (pw_pos 53) hm_pos)
    rw [mul_of_finite h53_fin hm_rel0.1, h53_val, ite_eq_right hne]
    refine ⟨(ofRat_isFinite _).2 hlim,
      ofRat_nonneg_sign_false (Rat.mul_nonneg (Rat.le_of_lt (pw_pos 53)) (Rat.le_of_lt hm_pos)), ?_, ?_⟩
    · rw [ofRat_exact hrep hlim]
      have h1 := Rat.mul_le_mul_of_nonneg_left hm_rel0.2.2.1 (Rat.le_of_lt (pw_pos 53))
      have he : pw 53 * ((1 - pw (-53)) * (pw 53 * pow10Q (-256))) =
          (1 - pw (-53)) * (pw 106 * pow10Q (-256)) := by
        have : pw 53 * pw 53 = pw 106 := by rw [← pw_add]; rfl
        grind
      rwa [he] at h1
    · rw [ofRat_exact hrep hlim]
      have h1 := Rat.mul_le_mul_of_nonneg_left hm_rel0.2.2.2 (Rat.le_of_lt (pw_pos 53))
      have he : pw 53 * ((1 + pw (-53)) * (pw 53 * pow10Q (-256))) =
          (1 + pw (-53)) * (pw 106 * pow10Q (-256)) := by
        have : pw 53 * pw 53 = pw 106 := by rw [← pw_add]; rfl
        grind
      rwa [he] at h1

/-- Normal-range invariant on the working float `rv` with scale `0` or `106`. -/
def ScaledValid (rv : F64) (scale : Nat) : Prop :=
  rv.isFinite = true ∧ rv.sign = false ∧
    ((scale = 0 ∧ 108 ≤ rv.bexp) ∨
     (scale = 106 ∧ (rv = d0 ∨ (55 ≤ rv.bexp ∧ rv.bexp ≤ 1000 ∧
       (rv.bexp < 107 → 2 ^ (107 - rv.bexp) ∣ rv.mant)))))

/-- Initial closeness condition produced by `scaleUp` / `scaleDown` / unscaled path. -/
def InitClose (rv : F64) (V_t : Rat) (scale : Nat) : Prop :=
  ScaledValid rv scale ∧ rv ≠ d0 ∧
    (Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ 64 * (sulp rv scale).toRat ∨
     (scale = 0 ∧ rv = mkWords Big0 Big1 ∧ overflowLimit - 64 * pw 971 ≤ V_t))

theorem setWord0_shift_exp {x : F64} {d : Int}
    (hf : x.isFinite = true) (hs : x.sign = false) (hb1 : 1 ≤ x.bexp)
    (hlo : 1 ≤ (x.bexp : Int) + d) (hhi : (x.bexp : Int) + d ≤ 2046) :
    let y := setWord0 x ((word0 x + (if 0 ≤ d then d.toNat * Exp_msk1 else 2 ^ 32 - (-d).toNat * Exp_msk1)) % 2 ^ 32)
    y.isFinite = true ∧ y.sign = false ∧ y.bexp = ((x.bexp : Int) + d).toNat ∧
      y.frac = x.frac ∧ y.toRat = x.toRat * pw d := by
  intro y
  have hbe_lt := bexp_lt x
  obtain ⟨hw0, hw1, hfh⟩ := word_parts x
  simp only [hs, Bool.false_eq_true, ↓reduceIte, Nat.zero_add] at hw0
  have hEx : Exp_msk1 = 2 ^ 20 := rfl
  have hlt1 : word1 x < 2 ^ 32 := by rw [hw1]; exact Nat.mod_lt _ (by decide)
  have hw0_new : word0 y = ((x.bexp : Int) + d).toNat * 2 ^ 20 + x.frac / 2 ^ 32 := by
    rw [show word0 y = y.bits / 2 ^ 32 from rfl]
    dsimp only [y, setWord0, mkWords]
    rw [bits_ofBits_of_lt (by
      have : (word0 x + (if 0 ≤ d then d.toNat * Exp_msk1 else 2 ^ 32 - (-d).toNat * Exp_msk1)) % 2 ^ 32 % 2 ^ 32 < 2 ^ 32 :=
        Nat.mod_lt _ (by decide)
      omega)]
    have hdiv : ∀ a b : Nat, b < 2 ^ 32 → (a * 2 ^ 32 + b) / 2 ^ 32 = a := fun a b hb => by omega
    rw [hdiv _ _ hlt1, Nat.mod_mod, hw0, hEx]
    split <;> omega
  have hw1_new : word1 y = word1 x := by
    rw [show word1 y = y.bits % 2 ^ 32 from rfl]
    dsimp only [y, setWord0, mkWords]
    rw [bits_ofBits]; omega
  have hy_bits : y.bits = ((x.bexp : Int) + d).toNat * 2 ^ 52 + x.frac := by
    have := x.isLt
    change y.bits / 2 ^ 32 = _ at hw0_new
    rw [hw1] at hw1_new
    change y.bits % 2 ^ 32 = x.frac % 2 ^ 32 at hw1_new
    have h2 : x.frac = x.frac % 2 ^ 32 + 2 ^ 32 * (x.frac / 2 ^ 32) := by omega
    omega
  have hys : y.sign = false := by
    unfold F64.sign; rw [hy_bits]; simp; have := frac_lt x; omega
  have hyb : y.bexp = ((x.bexp : Int) + d).toNat := by
    show (y.bits / 2 ^ 52) % 2048 = _; rw [hy_bits]; have := frac_lt x; omega
  have hyfr : y.frac = x.frac := by
    show y.bits % 2 ^ 52 = _; rw [hy_bits]; have := frac_lt x; omega
  have hyf : y.isFinite = true := by rw [isFinite_eq, hyb]; omega
  have hyt : y.toRat = x.toRat * pw d := by
    rw [toRat_of_finite hyf, toRat_of_finite hf, hys, hs,
      ite_eq_right (by decide), ite_eq_right (by decide)]
    have hym : y.mant = x.mant := by
      unfold F64.mant; rw [hyb, hyfr, ite_eq_right (by omega), ite_eq_right (by omega)]
    have hyl : y.lsbExp = x.lsbExp + d := by
      unfold F64.lsbExp; rw [hyb]; omega
    rw [hym, hyl, pw_add, Rat.mul_assoc]
  exact ⟨hyf, hys, hyb, hyfr, hyt⟩

theorem setWord0_sub53 {x : F64} (hf : x.isFinite = true) (hs : x.sign = false)
    (hb : 54 ≤ x.bexp) :
    let y := setWord0 x (word0 x + 2 ^ 32 - P * Exp_msk1)
    y.isFinite = true ∧ y.sign = false ∧ y.bexp = x.bexp - 53 ∧
      y.frac = x.frac ∧ y.toRat = x.toRat * pw (-53) := by
  have h := setWord0_shift_exp (d := -53) hf hs (by omega) (by omega) (by have := bexp_lt x; omega)
  have heq : setWord0 x (word0 x + 2 ^ 32 - P * Exp_msk1) =
      setWord0 x ((word0 x + (if (0 : Int) ≤ -53 then (-53 : Int).toNat * Exp_msk1
        else 2 ^ 32 - (-(-53 : Int)).toNat * Exp_msk1)) % 2 ^ 32) := by
    unfold setWord0 mkWords
    apply congrArg F64.ofBits
    apply congrArg (fun a => a * 2 ^ 32 + word1 x)
    have h1 : ¬ ((0 : Int) ≤ -53) := by decide
    have h2 : (-(-53 : Int)).toNat = 53 := by decide
    have h3 : P = 53 := rfl
    simp only [h1, ↓reduceIte, h2, h3, Nat.mod_mod]
    rw [show (53 : Nat) * Exp_msk1 = 55574528 by decide, show (2 : Nat) ^ 32 = 4294967296 by decide]
    omega
  dsimp only at h ⊢
  rw [heq, show ((x.bexp : Int) + -53).toNat = x.bexp - 53 by omega] at *
  exact h

theorem setWord0_add53 {x : F64} (hf : x.isFinite = true) (hs : x.sign = false)
    (hb1 : 1 ≤ x.bexp) (hb2 : x.bexp ≤ 1993) :
    let y := setWord0 x (word0 x + P * Exp_msk1)
    y.isFinite = true ∧ y.sign = false ∧ y.bexp = x.bexp + 53 ∧
      y.frac = x.frac ∧ y.toRat = x.toRat * pw 53 := by
  have h := setWord0_shift_exp (d := 53) hf hs hb1 (by omega) (by omega)
  have heq : setWord0 x (word0 x + P * Exp_msk1) =
      setWord0 x ((word0 x + (if (0 : Int) ≤ 53 then (53 : Int).toNat * Exp_msk1
        else 2 ^ 32 - (-(53 : Int)).toNat * Exp_msk1)) % 2 ^ 32) := by
    apply congrArg (setWord0 x)
    have h1 : ((0 : Int) ≤ 53) := by decide
    have h2 : (53 : Int).toNat = 53 := rfl
    have h3 : P = 53 := rfl
    simp only [h1, ↓reduceIte, h2, h3]
    obtain ⟨hw0, _, hfh⟩ := word_parts x
    simp only [hs, Bool.false_eq_true, ↓reduceIte, Nat.zero_add] at hw0
    have h4 : Exp_msk1 = 2 ^ 20 := rfl
    have h5 : word0 x + 53 * Exp_msk1 < 2 ^ 32 := by rw [hw0, h4]; omega
    exact (Nat.mod_eq_of_lt h5).symm
  dsimp only at h ⊢
  rw [heq, show ((x.bexp : Int) + 53).toNat = x.bexp + 53 by omega] at *
  exact h

theorem sulp_toRat_of_normal {rv : F64} {scale : Nat}
    (hf : rv.isFinite = true) (hs : rv.sign = false) (hb : 53 ≤ rv.bexp)
    (h107 : scale = 0 ∨ (scale = 106 ∧ 107 ≤ rv.bexp)) :
    (sulp rv scale).toRat = pw rv.lsbExp := by
  obtain ⟨hu1, _⟩ := ulpSpec_proven rv hs hb hf
  unfold sulp
  rcases h107 with rfl | ⟨rfl, hb107⟩
  · simp [hu1]
  · have hE : (word0 rv &&& Exp_mask) / 2 ^ Exp_shift = rv.bexp := by
      rw [exp_word hs]; unfold Exp_shift; omega
    have hnot : ¬ (word0 rv &&& Exp_mask) / 2 ^ Exp_shift < 2 * P + 1 := by
      rw [hE]; unfold P; omega
    simp [hnot, hu1]

theorem rel_err_to_sulp {rv : F64} {V_t c : Rat} {scale : Nat}
    (hf : rv.isFinite = true) (hs : rv.sign = false) (hb : 53 ≤ rv.bexp)
    (h107 : scale = 0 ∨ (scale = 106 ∧ 107 ≤ rv.bexp))
    (hc0 : 0 ≤ c) (hc : c ≤ 30)
    (hXp : 0 < V_t * pw (scale : Int))
    (hlo : (1 - c * pw (-53)) * (V_t * pw (scale : Int)) ≤ rv.toRat)
    (hhi : rv.toRat ≤ (1 + c * pw (-53)) * (V_t * pw (scale : Int))) :
    Rat.abs (rv.toRat - V_t * pw (scale : Int)) ≤ 64 * (sulp rv scale).toRat := by
  rw [sulp_toRat_of_normal hf hs hb h107]
  let X := V_t * pw (scale : Int)
  have h1 : Rat.abs (rv.toRat - X) ≤ c * pw (-53) * X := by
    rw [abs_eq_ite]; split <;> grind
  have hrv_lt : rv.toRat < pw (rv.lsbExp + 53) := by
    rw [toRat_of_finite hf, hs, ite_eq_right (by decide)]
    rw [pw_add, show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw rv.lsbExp)]
    exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt rv)) (pw_pos _)
  have hhalf : 1 / 2 ≤ 1 - c * pw (-53) := half_le_one_sub_pw53 (Rat.le_trans hc (by decide))
  have hX_le : X ≤ 2 * rv.toRat := by
    have := Rat.mul_le_mul_of_nonneg_right hhalf (Rat.le_of_lt hXp); grind
  have hX_lt : X ≤ 2 * pw (rv.lsbExp + 53) := by grind
  calc Rat.abs (rv.toRat - X)
      ≤ c * pw (-53) * X := h1
    _ ≤ 30 * pw (-53) * (2 * pw (rv.lsbExp + 53)) := by
        have h2 := Rat.mul_le_mul_of_nonneg_right
          (Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt (pw_pos (-53)))) (Rat.le_of_lt hXp)
        have h3 := Rat.mul_le_mul_of_nonneg_left hX_lt
          (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 30) (Rat.le_of_lt (pw_pos (-53))))
        exact Rat.le_trans h2 h3
    _ = 60 * pw rv.lsbExp := by
        have : pw (-53) * pw (rv.lsbExp + 53) = pw rv.lsbExp := by rw [← pw_add]; congr 1; omega
        grind
    _ ≤ 64 * pw rv.lsbExp := by have := pw_pos rv.lsbExp; grind

theorem bexp_bounds_of_toRat {x : F64} {lo hi : Int}
    (hf : x.isFinite = true) (hs : x.sign = false)
    (h1 : pw lo ≤ x.toRat) (h2 : x.toRat < pw hi)
    (hlo : -1022 ≤ lo) :
    (lo + 1023).toNat ≤ x.bexp ∧ x.bexp < (hi + 1023).toNat := by
  have hx_eq := toRat_of_finite hf
  rw [hs, ite_eq_right (by decide)] at hx_eq
  have hbl : (lo + 1023).toNat ≤ x.bexp := by
    apply Classical.byContradiction; intro hlt
    by_cases hb0 : x.bexp = 0
    · have hm : x.mant < 2 ^ 52 := by unfold F64.mant; rw [hb0]; simp; exact frac_lt x
      have hl : x.lsbExp = -1074 := by unfold F64.lsbExp; rw [hb0]; rfl
      rw [hl] at hx_eq
      have hlt1 : (x.mant : Rat) < pw 52 := by
        rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_lt_natCast.2 hm
      have hlt2 := Rat.mul_lt_mul_of_pos_right hlt1 (pw_pos (-1074))
      rw [← pw_add, show (52 : Int) + -1074 = -1022 by decide] at hlt2
      have := pw_le hlo; grind
    · have hlt1 : (x.mant : Rat) < pw 53 := by
        rw [show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_lt_natCast.2 (mant_lt x)
      have hlt2 := Rat.mul_lt_mul_of_pos_right hlt1 (pw_pos x.lsbExp)
      rw [← pw_add] at hlt2
      have := pw_le (show 53 + x.lsbExp ≤ lo by unfold F64.lsbExp; omega); grind
  have hbh : x.bexp < (hi + 1023).toNat := by
    apply Classical.byContradiction; intro hge
    have hbe_pos : x.bexp ≠ 0 := by omega
    have hm : 2 ^ 52 ≤ x.mant := by unfold F64.mant; rw [ite_eq_right hbe_pos]; omega
    have hle1 : pw 52 ≤ (x.mant : Rat) := by
      rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm
    have hle2 := Rat.mul_le_mul_of_nonneg_right hle1 (Rat.le_of_lt (pw_pos x.lsbExp))
    rw [← pw_add] at hle2
    have := pw_le (show hi ≤ 52 + x.lsbExp by unfold F64.lsbExp; omega); grind
  exact ⟨hbl, hbh⟩

private theorem pow10Q_le_pw_nat {a b : Nat} (h : 10 ^ a ≤ 2 ^ b) :
    pow10Q (a : Int) ≤ pw (b : Int) := by
  rw [pow10Q_natCast, pw_natCast]; exact Rat.natCast_le_natCast.2 h

private theorem pw_le_pow10Q_nat {a b : Nat} (h : 2 ^ a ≤ 10 ^ b) :
    pw (a : Int) ≤ pow10Q (b : Int) := by
  rw [pow10Q_natCast, pw_natCast]; exact Rat.natCast_le_natCast.2 h

private theorem half_le_one_sub {c : Rat} (hc : c ≤ 40) : 1 / 2 ≤ 1 - c * pw (-53) :=
  half_le_one_sub_pw53 hc

private theorem one_add_le_two {c : Rat} (hc : c ≤ 40) : 1 + c * pw (-53) ≤ 2 :=
  one_add_pw53_le_two hc

private theorem mul_ten_rel_step {rv : F64} {X Y c d : Rat}
    (hxf : rv.isFinite = true) (hxs : rv.sign = false)
    (hXp : 0 < X) (hYp : 0 < Y) (hc0 : 0 ≤ c) (hd0 : 0 ≤ d) (hcd : c + d ≤ 40)
    (hxl : (1 - c * pw (-53)) * X ≤ rv.toRat) (hxh : rv.toRat ≤ (1 + c * pw (-53)) * X)
    {y : F64} (hyf : y.isFinite = true) (hys : y.sign = false)
    (hyl : (1 - d * pw (-53)) * Y ≤ y.toRat) (hyh : y.toRat ≤ (1 + d * pw (-53)) * Y)
    (hlo : pw (-1022) ≤ 1 / 4 * (X * Y)) (hhi : 4 * (X * Y) < overflowLimit) :
    (F64.mul rv y).isFinite = true ∧ (F64.mul rv y).sign = false ∧
      (1 - (c + d + 17 / 16) * pw (-53)) * (X * Y) ≤ (F64.mul rv y).toRat ∧
      (F64.mul rv y).toRat ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X * Y) := by
  have hc1 := half_le_one_sub (show c ≤ 40 by grind)
  have hd1 := half_le_one_sub (show d ≤ 40 by grind)
  have hc2 := one_add_le_two (show c ≤ 40 by grind)
  have hd2 := one_add_le_two (show d ≤ 40 by grind)
  have hXYp : 0 < X * Y := Rat.mul_pos hXp hYp
  apply mul_rel_units hxf hxs hyf hys hXp hYp hc0 hd0 (by grind) hxl hxh hyl hyh
  · have : (1 / 4 : Rat) ≤ (1 - c * pw (-53)) * (1 - d * pw (-53)) := by
      have := Rat.mul_le_mul_of_nonneg_right hc1 (show 0 ≤ 1 - d * pw (-53) by grind); grind
    have := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt hXYp); grind
  · have : (1 + c * pw (-53)) * (1 + d * pw (-53)) ≤ 4 := by
      have := Rat.mul_le_mul_of_nonneg_right hc2 (show 0 ≤ 1 + d * pw (-53) by
        have := Rat.mul_nonneg hd0 (Rat.le_of_lt (pw_pos (-53))); grind)
      have := Rat.mul_le_mul_of_nonneg_left hd2 (by decide : (0 : Rat) ≤ 2); grind
    have := Rat.mul_le_mul_of_nonneg_right this (Rat.le_of_lt hXYp); grind

private theorem rel_mul_lo_coef {c d u : Rat} (hc0 : 0 ≤ c) (hd0 : 0 ≤ d) (hu0 : 0 ≤ u) (hu1 : u ≤ 1) :
    1 - (c + d + 17 / 16) * u ≤ (1 - u) * ((1 - c * u) * (1 - d * u)) := by
  have hsub : (1 - u) * ((1 - c * u) * (1 - d * u)) =
      1 - (c + d + 1) * u + (c + d) * u * u + c * d * u * u * (1 - u) := by grind
  rw [hsub]
  have h1 : 0 ≤ (c + d) * u * u := Rat.mul_nonneg (Rat.mul_nonneg (by grind) hu0) hu0
  have h2 : 0 ≤ c * d * u * u * (1 - u) :=
    Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hc0 hd0) hu0) hu0) (by grind)
  grind

private theorem rel_mul_hi_coef {c d u : Rat} (hc0 : 0 ≤ c) (hd0 : 0 ≤ d) (hcd : c + d ≤ 40)
    (hu0 : 0 ≤ u) (hu : u ≤ mkRat 1 1048576) :
    (1 + u) * ((1 + c * u) * (1 + d * u)) ≤ 1 + (c + d + 17 / 16) * u := by
  have hadd : (1 + u) * ((1 + c * u) * (1 + d * u)) =
      1 + (c + d + 1) * u + ((c + d) * u + c * d * u + c * d * u * u) * u := by grind
  rw [hadd]
  have hu1 : u ≤ 1 := Rat.le_trans hu (by decide +kernel)
  have hcdm : c * d ≤ 1600 := by
    have ha := Rat.mul_le_mul_of_nonneg_right (show c ≤ 40 by grind) hd0
    have hb := Rat.mul_le_mul_of_nonneg_left (show d ≤ 40 by grind) (by decide : (0 : Rat) ≤ 40)
    exact Rat.le_trans ha (Rat.le_trans hb (by decide +kernel))
  have h1 : (c + d) * u ≤ 40 * mkRat 1 1048576 :=
    Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hcd hu0) (Rat.mul_le_mul_of_nonneg_left hu (by decide))
  have h2 : c * d * u ≤ 1600 * mkRat 1 1048576 :=
    Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hcdm hu0) (Rat.mul_le_mul_of_nonneg_left hu (by decide))
  have h3 : c * d * u * u ≤ c * d * u := by
    have := Rat.mul_le_mul_of_nonneg_left hu1 (Rat.mul_nonneg (Rat.mul_nonneg hc0 hd0) hu0)
    rwa [Rat.mul_one] at this
  have hsum : (c + d) * u + c * d * u + c * d * u * u ≤ 3240 * mkRat 1 1048576 := by
    have ha := rat_add_le_add (rat_add_le_add h1 h2) (Rat.le_trans h3 h2)
    rwa [show (40 * mkRat 1 1048576 + 1600 * mkRat 1 1048576 + 1600 * mkRat 1 1048576 : Rat) =
      3240 * mkRat 1 1048576 by decide +kernel] at ha
  have hcst : (3240 * mkRat 1 1048576 : Rat) ≤ 1 / 16 := by decide +kernel
  have hmul := Rat.mul_le_mul_of_nonneg_right (Rat.le_trans hsum hcst) hu0
  have heq : 1 + (c + d + 1) * u + (1 / 16) * u = 1 + (c + d + 17 / 16) * u := by grind
  exact Rat.le_trans (rat_add_le_add Rat.le_refl hmul) (heq ▸ Rat.le_refl)

private theorem mul_pos_rel_or_ovfl {x y : F64} {X Y c d : Rat}
    (hxf : x.isFinite = true) (_hxs : x.sign = false)
    (hyf : y.isFinite = true) (_hys : y.sign = false)
    (hXp : 0 < X) (hYp : 0 < Y) (hc0 : 0 ≤ c) (hd0 : 0 ≤ d) (hcd : c + d ≤ 40)
    (hxl : (1 - c * pw (-53)) * X ≤ x.toRat) (hxh : x.toRat ≤ (1 + c * pw (-53)) * X)
    (hyl : (1 - d * pw (-53)) * Y ≤ y.toRat) (hyh : y.toRat ≤ (1 + d * pw (-53)) * Y)
    (hlo : pw (-1022) ≤ 1 / 4 * (X * Y)) :
    ((F64.mul x y).isFinite = true ∧ (F64.mul x y).sign = false ∧
      (1 - (c + d + 17 / 16) * pw (-53)) * (X * Y) ≤ (F64.mul x y).toRat ∧
      (F64.mul x y).toRat ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X * Y)) ∨
    (F64.mul x y = F64.inf false ∧ overflowLimit ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X * Y)) := by
  have hp := pw_pos (-53)
  have hp_nn : 0 ≤ pw (-53) := Rat.le_of_lt hp
  have hc_le40 : c ≤ 40 := by grind
  have hd_le40 : d ≤ 40 := by grind
  have hc1 : 1 / 2 ≤ 1 - c * pw (-53) := half_le_one_sub_pw53 hc_le40
  have hd1 : 1 / 2 ≤ 1 - d * pw (-53) := half_le_one_sub_pw53 hd_le40
  have hc1_nn : 0 ≤ 1 - c * pw (-53) := Rat.le_trans (by decide +kernel) hc1
  have hd1_nn : 0 ≤ 1 - d * pw (-53) := Rat.le_trans (by decide +kernel) hd1
  have hd2_nn : 0 ≤ 1 + d * pw (-53) := rat_add_nonneg (by decide) (Rat.mul_nonneg hd0 hp_nn)
  have hx_nn : 0 ≤ x.toRat := Rat.le_trans (Rat.mul_nonneg hc1_nn (Rat.le_of_lt hXp)) hxl
  have hXYp : 0 < X * Y := Rat.mul_pos hXp hYp
  have hprod_lo : (1 - c * pw (-53)) * (1 - d * pw (-53)) * (X * Y) ≤ x.toRat * y.toRat := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hxl (Rat.mul_nonneg hd1_nn (Rat.le_of_lt hYp))
    have h2 := Rat.mul_le_mul_of_nonneg_left hyl hx_nn
    have he : ∀ a b e f : Rat, a * b * (e * f) = (a * e) * (b * f) := fun a b e f => by grind
    rw [he]
    exact Rat.le_trans h1 h2
  have hprod_hi : x.toRat * y.toRat ≤ (1 + c * pw (-53)) * (1 + d * pw (-53)) * (X * Y) := by
    have h1 := Rat.mul_le_mul_of_nonneg_left hyh hx_nn
    have h2 := Rat.mul_le_mul_of_nonneg_right hxh (Rat.mul_nonneg hd2_nn (Rat.le_of_lt hYp))
    have he : ∀ a b e f : Rat, (a * e) * (b * f) = a * b * (e * f) := fun a b e f => by grind
    rw [← he]
    exact Rat.le_trans h1 h2
  have h1p : (1 + pw (-53)) * ((1 + c * pw (-53)) * (1 + d * pw (-53))) ≤
      1 + (c + d + 17 / 16) * pw (-53) :=
    rel_mul_hi_coef hc0 hd0 hcd hp_nn pw_neg53_le_inv20
  have hcoef_hi : (1 + c * pw (-53)) * (1 + d * pw (-53)) ≤ 1 + (c + d + 17 / 16) * pw (-53) := by
    have h1le : (1 : Rat) ≤ 1 + pw (-53) := by
      have h := rat_add_le_add (Rat.le_refl (a := (1 : Rat))) hp_nn; rwa [Rat.add_zero] at h
    have hnn : 0 ≤ (1 + c * pw (-53)) * (1 + d * pw (-53)) :=
      Rat.mul_nonneg (rat_add_nonneg (by decide) (Rat.mul_nonneg hc0 hp_nn)) hd2_nn
    have hm := Rat.mul_le_mul_of_nonneg_right h1le hnn
    rw [Rat.one_mul] at hm
    exact Rat.le_trans hm h1p
  have hprod_hi' : x.toRat * y.toRat ≤ (1 + (c + d + 17 / 16) * pw (-53)) * (X * Y) :=
    Rat.le_trans hprod_hi (Rat.mul_le_mul_of_nonneg_right hcoef_hi (Rat.le_of_lt hXYp))
  have hq_lo : pw (-1022) ≤ x.toRat * y.toRat := by
    have hq4 : (1 / 4 : Rat) ≤ (1 - c * pw (-53)) * (1 - d * pw (-53)) := by
      have ha := Rat.mul_le_mul_of_nonneg_right hc1 hd1_nn
      have hb := Rat.mul_le_mul_of_nonneg_left hd1 (by decide +kernel : (0 : Rat) ≤ 1 / 2)
      rw [show (1 / 2 : Rat) * (1 / 2) = 1 / 4 by decide +kernel] at hb
      exact Rat.le_trans hb ha
    exact Rat.le_trans hlo (Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hq4 (Rat.le_of_lt hXYp)) hprod_lo)
  have hq_pos : 0 < x.toRat * y.toRat := rat_lt_of_lt_of_le (pw_pos (-1022)) hq_lo
  by_cases hq_hi : x.toRat * y.toRat < overflowLimit
  · left
    rw [mul_of_finite hxf hyf, ite_eq_right (Rat.ne_of_gt hq_pos)]
    obtain ⟨hf', hs', hrl, hrh⟩ := ofRat_rel_pos hq_lo hq_hi
    have h1m : 1 - (c + d + 17 / 16) * pw (-53) ≤
        (1 - pw (-53)) * ((1 - c * pw (-53)) * (1 - d * pw (-53))) :=
      rel_mul_lo_coef hc0 hd0 hp_nn (Rat.le_trans pw_neg53_le_half (by decide +kernel))
    have h1pw : 0 ≤ 1 - pw (-53) := by
      have h := half_le_one_sub_pw53 (c := 1) (by decide); rw [Rat.one_mul] at h
      exact Rat.le_trans (by decide +kernel) h
    have h1pw_p : 0 ≤ 1 + pw (-53) := rat_add_nonneg (by decide) hp_nn
    refine ⟨hf', hs', ?_, ?_⟩
    · have ha := Rat.mul_le_mul_of_nonneg_right h1m (Rat.le_of_lt hXYp)
      rw [Rat.mul_assoc] at ha
      exact Rat.le_trans ha (Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hprod_lo h1pw) hrl)
    · have ha := Rat.mul_le_mul_of_nonneg_right h1p (Rat.le_of_lt hXYp)
      rw [Rat.mul_assoc] at ha
      exact Rat.le_trans hrh (Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hprod_hi h1pw_p) ha)
  · right
    rw [mul_of_finite hxf hyf, ite_eq_right (Rat.ne_of_gt hq_pos)]
    exact ⟨ofRat_inf_of_ge (Rat.not_lt.1 hq_hi), Rat.le_trans (Rat.not_lt.1 hq_hi) hprod_hi'⟩

/-! ## `scaleUp_spec` -/

private def scaleUpLoop (fuel e j : Nat) (rv : F64) : Nat × Nat × F64 :=
  (List.range fuel).foldl (fun (st : Nat × Nat × F64) _ =>
    let (e, j, rv) := st
    if 1 < e then (e / 2, j + 1, if e &&& 1 != 0 then F64.mul rv (bigtens j) else rv)
    else st) (e, j, rv)

private theorem scaleUp_go_spec (e0 : Nat) (he0 : e0 ≤ 19) (X0 : Rat)
    (hX0lo : 1 ≤ X0) (hX0hi : X0 ≤ ((10 ^ 31 : Nat) : Rat)) :
    ∀ (fuel e j : Nat) (rv : F64) (c : Rat),
      1 ≤ e → e < 2 ^ fuel → e * 2 ^ j ≤ e0 → e0 < (e + 1) * 2 ^ j → j ≤ 4 →
      rv.isFinite = true → rv.sign = false →
      0 ≤ c → c + 3 * ((4 - j : Nat) : Rat) ≤ 30 →
      (let X := X0 * pow10Q ((16 * (e0 - e * 2 ^ j) : Nat) : Int)
       (1 - c * pw (-53)) * X ≤ rv.toRat ∧ rv.toRat ≤ (1 + c * pw (-53)) * X) →
      let res := scaleUpLoop fuel e j rv
      res.1 = 1 ∧ res.2.1 ≤ 4 ∧ 2 ^ res.2.1 ≤ e0 ∧ e0 < 2 * 2 ^ res.2.1 ∧
      res.2.2.isFinite = true ∧ res.2.2.sign = false ∧
      (let X' := X0 * pow10Q ((16 * (e0 - 2 ^ res.2.1) : Nat) : Int)
       let c' := c + 3 * ((4 - j : Nat) : Rat)
       (1 - c' * pw (-53)) * X' ≤ res.2.2.toRat ∧ res.2.2.toRat ≤ (1 + c' * pw (-53)) * X') := by
  have hX0p : 0 < X0 := rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX0lo
  have hX0nn : 0 ≤ X0 := Rat.le_of_lt hX0p
  have h303_ov : 4 * pow10Q 303 < overflowLimit := by
    have h2' : pow10Q 303 ≤ pw 1010 := pow10Q_le_pw_nat (pow10_pow_le (k := 101) (by decide : 10 ^ 3 ≤ 2 ^ 10))
    have h3' : 4 * pw 1010 = pw 1012 := by
      rw [show (1012 : Int) = 2 + 1010 by decide, pw_add, show pw 2 = 4 by decide +kernel]
    have h4' := pw_lt (show (1012 : Int) < 1023 by decide)
    have h6' : pw 1023 < overflowLimit := by
      unfold overflowLimit
      have : pw 1023 = ((2 ^ 53 : Nat) : Rat) * pw 970 := by rw [← pw_natCast 53, ← pw_add]; rfl
      rw [this]
      exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (by decide : 2 ^ 53 < 2 ^ 54 - 1)) (pw_pos 970)
    have hmul := Rat.mul_le_mul_of_nonneg_left h2' (by decide : (0 : Rat) ≤ 4)
    rw [h3'] at hmul
    exact rat_lt_of_le_of_lt hmul (rat_lt_trans h4' h6')
  have h1022_quarter : pw (-1022) ≤ 1 / 4 := by
    have h := pw_le (show (-1022 : Int) ≤ -2 by decide)
    have h' : pw (-2) = 1 / 4 := by decide +kernel
    rwa [h'] at h
  intro fuel
  induction fuel with
  | zero => intro e _ _ _ he hlt; omega
  | succ f ih =>
    intro e j rv c he hlt hlo hhi hj4 hrvf hrvs hc0 hcmax hrel
    dsimp only at hrel ⊢
    have hstep_eq : scaleUpLoop (f + 1) e j rv =
        if 1 < e then scaleUpLoop f (e / 2) (j + 1) (if e &&& 1 != 0 then F64.mul rv (bigtens j) else rv)
        else scaleUpLoop f e j rv := by
      unfold scaleUpLoop
      rw [foldl_range_succ_const]
      by_cases h : 1 < e <;> simp [h]
    rw [hstep_eq]
    by_cases h1 : 1 < e
    · simp only [h1, ↓reduceIte]
      have hj_lt : j < 4 := by
        have h2j : 2 * 2 ^ j ≤ 19 := by
          have := Nat.mul_le_mul_right (2 ^ j) (show 2 ≤ e by omega); omega
        apply Classical.byContradiction; intro hge
        have : 2 ^ 4 ≤ 2 ^ j := Nat.pow_le_pow_right (by decide) (by omega); omega
      have he_div_pos : 1 ≤ e / 2 := by omega
      have he_div_lt : e / 2 < 2 ^ f := by rw [Nat.pow_succ] at hlt; omega
      have hlo' : e / 2 * 2 ^ (j + 1) ≤ e0 := by
        rw [Nat.pow_succ]
        calc e / 2 * (2 ^ j * 2) = (e / 2 * 2) * 2 ^ j := by
              rw [Nat.mul_comm (2 ^ j) 2, ← Nat.mul_assoc]
          _ ≤ e * 2 ^ j := Nat.mul_le_mul_right _ (Nat.div_mul_le_self e 2)
          _ ≤ e0 := hlo
      have hhi' : e0 < (e / 2 + 1) * 2 ^ (j + 1) := by
        rw [Nat.pow_succ]
        calc e0 < (e + 1) * 2 ^ j := hhi
          _ ≤ ((e / 2 + 1) * 2) * 2 ^ j := Nat.mul_le_mul_right _ (by omega)
          _ = (e / 2 + 1) * (2 ^ j * 2) := by rw [Nat.mul_assoc, Nat.mul_comm 2 (2 ^ j)]
      have h4j : (4 - j : Nat) = (4 - (j + 1) : Nat) + 1 := by omega
      have h4j_r : ((4 - j : Nat) : Rat) = ((4 - (j + 1) : Nat) : Rat) + 1 := by exact_mod_cast h4j
      by_cases hodd : (e &&& 1 != 0) = true
      · simp only [hodd, ↓reduceIte]
        have he_odd : e = 2 * (e / 2) + 1 := by
          have hbit : e &&& 1 = e % 2 := by simpa using Nat.and_two_pow_sub_one_eq_mod e 1
          simp only [bne_iff_ne, ne_eq, hbit] at hodd; omega
        have hacc_eq : 16 * (e0 - e / 2 * 2 ^ (j + 1)) = 16 * (e0 - e * 2 ^ j) + 16 * 2 ^ j := by
          have : e * 2 ^ j = e / 2 * 2 ^ (j + 1) + 2 ^ j := by
            rw [Nat.pow_succ]
            calc e * 2 ^ j = (2 * (e / 2) + 1) * 2 ^ j := by rw [← he_odd]
              _ = e / 2 * (2 ^ j * 2) + 2 ^ j := by
                  rw [Nat.add_mul, Nat.one_mul, Nat.mul_comm 2 (e / 2), Nat.mul_assoc, Nat.mul_comm 2 (2 ^ j)]
          omega
        have hacc_le : 16 * (e0 - e / 2 * 2 ^ (j + 1)) ≤ 272 := by
          have h2le : 2 ≤ e / 2 * 2 ^ (j + 1) := by
            have h2j : 1 ≤ 2 ^ j := Nat.one_le_two_pow
            rw [Nat.pow_succ]
            have := Nat.mul_le_mul_right (2 ^ j * 2) he_div_pos
            omega
          omega
        obtain ⟨hbf, hbs, hbl, hbh⟩ := bigtens_rel j (by omega)
        have hbl' : (1 - 1 * pw (-53)) * pow10Q ((16 * 2 ^ j : Nat) : Int) ≤ (bigtens j).toRat := by
          rw [pow10Q_natCast]; split at hbl
          · have hnn : (0 : Rat) ≤ ((10 ^ (16 * 2 ^ j) : Nat) : Rat) := Rat.natCast_nonneg
            exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right (one_sub_pw53_mono (by decide)) hnn) hbl
          · exact hbl
        have hbh' : (bigtens j).toRat ≤ (1 + 1 * pw (-53)) * pow10Q ((16 * 2 ^ j : Nat) : Int) := by
          rw [pow10Q_natCast]; split at hbh
          · have hnn : (0 : Rat) ≤ ((10 ^ (16 * 2 ^ j) : Nat) : Rat) := Rat.natCast_nonneg
            exact Rat.le_trans hbh (Rat.mul_le_mul_of_nonneg_right (one_add_pw53_mono (by decide)) hnn)
          · exact hbh
        let X := X0 * pow10Q ((16 * (e0 - e * 2 ^ j) : Nat) : Int)
        let Y := pow10Q ((16 * 2 ^ j : Nat) : Int)
        have hXY : X * Y = X0 * pow10Q ((16 * (e0 - e / 2 * 2 ^ (j + 1)) : Nat) : Int) := by
          dsimp only [X, Y]; rw [Rat.mul_assoc, ← pow10Q_add, ← Int.natCast_add, ← hacc_eq]
        have hXY_ge1 : 1 ≤ X * Y := by
          rw [hXY]
          have h1' := Rat.mul_le_mul_of_nonneg_left (show (1 : Rat) ≤ pow10Q ((16 * (e0 - e / 2 * 2 ^ (j + 1)) : Nat) : Int) by
            rw [← pow10Q_zero]; exact pow10Q_le (by omega)) hX0nn
          rw [Rat.mul_one] at h1'
          exact Rat.le_trans hX0lo h1'
        have hXY_lo : pw (-1022) ≤ 1 / 4 * (X * Y) := by
          have h1' := Rat.mul_le_mul_of_nonneg_left hXY_ge1 (by decide +kernel : (0 : Rat) ≤ 1 / 4)
          rw [Rat.mul_one] at h1'
          exact Rat.le_trans h1022_quarter h1'
        have hXY_hi : 4 * (X * Y) < overflowLimit := by
          rw [hXY]
          have h1' : X0 * pow10Q ((16 * (e0 - e / 2 * 2 ^ (j + 1)) : Nat) : Int) ≤ pow10Q 303 := by
            have ha := Rat.mul_le_mul_of_nonneg_right hX0hi
              (Rat.le_of_lt (pow10Q_pos ((16 * (e0 - e / 2 * 2 ^ (j + 1)) : Nat) : Int)))
            have hb := Rat.mul_le_mul_of_nonneg_left
              (pow10Q_le (show ((16 * (e0 - e / 2 * 2 ^ (j + 1)) : Nat) : Int) ≤ 272 by omega))
              (Rat.natCast_nonneg : (0 : Rat) ≤ ((10 ^ 31 : Nat) : Rat))
            have hc : ((10 ^ 31 : Nat) : Rat) * pow10Q 272 = pow10Q 303 := by
              rw [← pow10Q_natCast 31, ← pow10Q_add]; rfl
            exact Rat.le_trans ha (hc ▸ hb)
          exact rat_lt_of_le_of_lt (Rat.mul_le_mul_of_nonneg_left h1' (by decide : (0 : Rat) ≤ 4)) h303_ov
        have hc_le : c + 1 ≤ 40 := by
          have h3nn : (0 : Rat) ≤ 3 * ((4 - j : Nat) : Rat) := Rat.mul_nonneg (by decide) Rat.natCast_nonneg
          have hc30 : c ≤ 30 := Rat.le_trans (by have h := rat_add_le_add (Rat.le_refl (a := c)) h3nn; rwa [Rat.add_zero] at h) hcmax
          exact Rat.le_trans (rat_add_le_add hc30 (Rat.le_refl (a := (1 : Rat)))) (by decide +kernel)
        obtain ⟨hmf, hms, hml, hmh⟩ := mul_ten_rel_step (c := c) (d := 1) hrvf hrvs
          (Rat.mul_pos hX0p (pow10Q_pos _)) (pow10Q_pos _) hc0 (by decide) hc_le
          hrel.1 hrel.2 hbf hbs hbl' hbh' hXY_lo hXY_hi
        rw [hXY] at hml hmh
        have hP : 0 ≤ X0 * pow10Q ((16 * (e0 - e / 2 * 2 ^ (j + 1)) : Nat) : Int) :=
          Rat.mul_nonneg hX0nn (Rat.le_of_lt (pow10Q_pos _))
        have h17le3 : c + 1 + 17 / 16 ≤ c + 3 := by
          rw [Rat.add_assoc]; exact rat_add_le_add Rat.le_refl (by decide +kernel)
        have hcl' : 1 - (c + 3) * pw (-53) ≤ 1 - (c + 1 + 17 / 16) * pw (-53) := one_sub_pw53_mono h17le3
        have hch' : 1 + (c + 1 + 17 / 16) * pw (-53) ≤ 1 + (c + 3) * pw (-53) := one_add_pw53_mono h17le3
        have heq : (c + 3) + 3 * ((4 - (j + 1) : Nat) : Rat) = c + 3 * ((4 - j : Nat) : Rat) := by
          rw [h4j_r, Rat.mul_add, Rat.mul_one, Rat.add_assoc, Rat.add_comm 3]
        have hc3_nn : 0 ≤ c + 3 := rat_add_nonneg hc0 (by decide)
        have hstep := ih (e / 2) (j + 1) (F64.mul rv (bigtens j)) (c + 3)
          he_div_pos he_div_lt hlo' hhi' (by omega) hmf hms hc3_nn (heq.symm ▸ hcmax)
          ⟨Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hcl' hP) hml,
           Rat.le_trans hmh (Rat.mul_le_mul_of_nonneg_right hch' hP)⟩
        exact ⟨hstep.1, hstep.2.1, hstep.2.2.1, hstep.2.2.2.1, hstep.2.2.2.2.1, hstep.2.2.2.2.2.1,
          by simpa only [heq] using hstep.2.2.2.2.2.2.1,
          by simpa only [heq] using hstep.2.2.2.2.2.2.2⟩
      · have hoddf : (e &&& 1 != 0) = false := Bool.eq_false_iff.2 hodd
        simp only [hoddf, Bool.false_eq_true, ↓reduceIte]
        have he_ev : e = 2 * (e / 2) := by
          have hbit : e &&& 1 = e % 2 := by simp [Nat.and_two_pow_sub_one_eq_mod e 1]
          simp only [bne_eq_false_iff_eq, hbit] at hoddf; omega
        have hacc_eq : e / 2 * 2 ^ (j + 1) = e * 2 ^ j := by
          rw [Nat.pow_succ]
          calc e / 2 * (2 ^ j * 2) = (2 * (e / 2)) * 2 ^ j := by
                rw [Nat.mul_comm (2 ^ j) 2, ← Nat.mul_assoc, Nat.mul_comm (e / 2) 2]
            _ = e * 2 ^ j := by rw [← he_ev]
        have hc_mono : c + 3 * ((4 - (j + 1) : Nat) : Rat) ≤ c + 3 * ((4 - j : Nat) : Rat) := by
          have hle : ((4 - (j + 1) : Nat) : Rat) ≤ ((4 - j : Nat) : Rat) := Rat.natCast_le_natCast.2 (by omega)
          exact rat_add_le_add Rat.le_refl (Rat.mul_le_mul_of_nonneg_left hle (by decide))
        have hstep := ih (e / 2) (j + 1) rv c he_div_pos he_div_lt hlo' hhi' (by omega) hrvf hrvs hc0
          (Rat.le_trans hc_mono hcmax) (by simpa only [hacc_eq] using hrel)
        have hXp : ∀ k : Int, 0 ≤ X0 * pow10Q k := fun k =>
          Rat.mul_nonneg hX0nn (Rat.le_of_lt (pow10Q_pos k))
        have hc1 : 1 - (c + 3 * ((4 - j : Nat) : Rat)) * pw (-53) ≤
            1 - (c + 3 * ((4 - (j + 1) : Nat) : Rat)) * pw (-53) := one_sub_pw53_mono hc_mono
        have hc2 : 1 + (c + 3 * ((4 - (j + 1) : Nat) : Rat)) * pw (-53) ≤
            1 + (c + 3 * ((4 - j : Nat) : Rat)) * pw (-53) := one_add_pw53_mono hc_mono
        exact ⟨hstep.1, hstep.2.1, hstep.2.2.1, hstep.2.2.2.1, hstep.2.2.2.2.1, hstep.2.2.2.2.2.1,
          Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc1 (hXp _)) hstep.2.2.2.2.2.2.1,
          Rat.le_trans hstep.2.2.2.2.2.2.2 (Rat.mul_le_mul_of_nonneg_right hc2 (hXp _))⟩
    · simp only [h1, ↓reduceIte]
      have he1 : e = 1 := by omega
      subst he1
      have hfix : ∀ (m : Nat), scaleUpLoop m 1 j rv = (1, j, rv) := by
        intro m; induction m with
        | zero => rfl
        | succ m ihm => unfold scaleUpLoop at ihm ⊢; rw [foldl_range_succ_const]; exact ihm
      rw [hfix]
      simp only [Nat.one_mul, show (1 + 1) * 2 ^ j = 2 * 2 ^ j by rfl] at hlo hhi hrel
      have hcle : c ≤ c + 3 * ((4 - j : Nat) : Rat) := by
        have h := rat_add_le_add (Rat.le_refl (a := c)) (Rat.mul_nonneg (by decide : (0 : Rat) ≤ 3) (Rat.natCast_nonneg : (0 : Rat) ≤ ((4 - j : Nat) : Rat)))
        rwa [Rat.add_zero] at h
      have hXp : 0 ≤ X0 * pow10Q ((16 * (e0 - 2 ^ j) : Nat) : Int) :=
        Rat.mul_nonneg hX0nn (Rat.le_of_lt (pow10Q_pos _))
      have hc1 : 1 - (c + 3 * ((4 - j : Nat) : Rat)) * pw (-53) ≤ 1 - c * pw (-53) := one_sub_pw53_mono hcle
      have hc2 : 1 + c * pw (-53) ≤ 1 + (c + 3 * ((4 - j : Nat) : Rat)) * pw (-53) := one_add_pw53_mono hcle
      exact ⟨rfl, hj4, hlo, hhi, hrvf, hrvs,
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc1 hXp) hrel.1,
        Rat.le_trans hrel.2 (Rat.mul_le_mul_of_nonneg_right hc2 hXp)⟩

private theorem pw_1024_le_pow10Q_320 : pw 1024 ≤ pow10Q 320 := by
  have h := pw_le_pow10Q_nat (a := 16 * 64) (b := 5 * 64)
    (pow2_pow_le (k := 64) (by decide : 2 ^ 16 ≤ 10 ^ 5))
  exact h

private def scaleUpFinishAux (rv4 : F64) : Except StrtodExit F64 :=
  let z := word0 rv4 &&& Exp_mask
  if Exp_msk1 * (1024 + Bias - P) < z then .error .ovfl
  else if Exp_msk1 * (1024 + Bias - 1 - P) < z then .ok (mkWords Big0 Big1)
  else .ok (setWord0 rv4 (word0 rv4 + P * Exp_msk1))

private def scaleUpFinish (j : Nat) (rv2 : F64) : Except StrtodExit F64 :=
  scaleUpFinishAux (F64.mul (setWord0 rv2 (word0 rv2 + 2 ^ 32 - P * Exp_msk1)) (bigtens j))

private def ScaleUpPost (V_t : Rat) : Except StrtodExit F64 → Prop
  | .ok rv => InitClose rv V_t 0
  | .error .ovfl => overflowLimit ≤ V_t
  | .error _ => False

private theorem scaleUp_eq_ok0 (rv0 : F64) (e1 : Nat) (h0 : (e1 - (e1 &&& 15) == 0) = true) :
    scaleUp rv0 e1 = .ok (if (e1 &&& 15) != 0 then F64.mul rv0 (tens (e1 &&& 15)) else rv0) := by
  unfold scaleUp
  simp only [h0, ↓reduceIte]
  rfl

private theorem scaleUp_eq_ovfl (rv0 : F64) (e1 : Nat)
    (h0 : (e1 - (e1 &&& 15) == 0) = false) (h308 : 308 < e1 - (e1 &&& 15)) :
    scaleUp rv0 e1 = .error .ovfl := by
  unfold scaleUp
  simp only [h0, Bool.false_eq_true, ↓reduceIte, h308]
  rfl

private def scaleUpFromRes : Nat × Nat × F64 → Except StrtodExit F64
  | (_, j, rv2) => scaleUpFinish j rv2

private theorem scaleUp_eq_finish (rv0 : F64) (e1 : Nat)
    (h0 : (e1 - (e1 &&& 15) == 0) = false) (h308 : ¬ 308 < e1 - (e1 &&& 15)) :
    scaleUp rv0 e1 =
      scaleUpFromRes (scaleUpLoop 8 ((e1 - (e1 &&& 15)) / 16) 0
        (if (e1 &&& 15) != 0 then F64.mul rv0 (tens (e1 &&& 15)) else rv0)) := by
  unfold scaleUp scaleUpLoop scaleUpFromRes scaleUpFinish scaleUpFinishAux
  simp only [h0, Bool.false_eq_true, ↓reduceIte, h308]
  generalize List.foldl
    (fun (st : Nat × Nat × F64) _ =>
      if 1 < st.1 then (st.1 / 2, st.2.1 + 1, if (st.1 &&& 1 != 0) = true then st.2.2.mul (bigtens st.2.1) else st.2.2)
      else st)
    ((e1 - (e1 &&& 15)) / 16, 0, if (e1 &&& 15 != 0) = true then rv0.mul (tens (e1 &&& 15)) else rv0)
    (List.range 8) = res
  rcases res with ⟨r1, j, rv2⟩
  split
  · rfl
  · split <;> rfl

private theorem scaleUpFinish_core {rv4 : F64} {V_t : Rat} (hV_ge1 : 1 ≤ V_t)
    (hrv4_or : (rv4.isFinite = true ∧ rv4.sign = false ∧
      (1 - (26 + 1 + 17 / 16) * pw (-53)) * (V_t * pw (-53)) ≤ rv4.toRat ∧
      rv4.toRat ≤ (1 + (26 + 1 + 17 / 16) * pw (-53)) * (V_t * pw (-53))) ∨
      (rv4 = F64.inf false ∧ overflowLimit ≤ (1 + (26 + 1 + 17 / 16) * pw (-53)) * (V_t * pw (-53)))) :
    ScaleUpPost V_t (scaleUpFinishAux rv4) := by
  unfold scaleUpFinishAux
  dsimp only
  have hbw_ov : overflowLimit ≤ pw 1024 := by
    unfold overflowLimit
    have h1 : pw 1024 = ((2 ^ 54 : Nat) : Rat) * pw 970 := by rw [← pw_natCast 54, ← pw_add]; rfl
    rw [h1]
    exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by decide : 2 ^ 54 - 1 ≤ 2 ^ 54))
      (Rat.le_of_lt (pw_pos 970))
  have hV_pos : 0 < V_t := rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hV_ge1
  have hE1 : Exp_msk1 * (1024 + Bias - P) = 1994 * 2 ^ 20 := by decide
  have hE2 : Exp_msk1 * (1024 + Bias - 1 - P) = 1993 * 2 ^ 20 := by decide
  have hhalf29 := half_le_one_sub (show (26 + 1 + 17 / 16 : Rat) ≤ 40 by decide +kernel)
  have htwo29 := one_add_le_two (show (26 + 1 + 17 / 16 : Rat) ≤ 40 by decide +kernel)
  rcases hrv4_or with ⟨h4f, h4s, h4l, h4h⟩ | ⟨h4inf, h4ov⟩
  · have hEz : word0 rv4 &&& Exp_mask = rv4.bexp * 2 ^ 20 := exp_word h4s
    rw [hE1, hE2, hEz]
    by_cases hc1 : 1994 * 2 ^ 20 < rv4.bexp * 2 ^ 20
    · rw [ite_eq_left hc1]
      dsimp only [ScaleUpPost]
      have hb_ge : 1995 ≤ rv4.bexp := by omega
      have h4_ge : pw 972 ≤ rv4.toRat := by
        rw [toRat_of_finite h4f, h4s, ite_eq_right (by decide)]
        have hm : 2 ^ 52 ≤ rv4.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
        have hm_q : pw 52 ≤ (rv4.mant : Rat) := by
          rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm
        calc pw 972 = pw 52 * pw 920 := by rw [← pw_add]; rfl
          _ ≤ (rv4.mant : Rat) * pw rv4.lsbExp := by
              have ha := Rat.mul_le_mul_of_nonneg_right hm_q (Rat.le_of_lt (pw_pos 920))
              have hb := Rat.mul_le_mul_of_nonneg_left (pw_le (show 920 ≤ rv4.lsbExp by unfold F64.lsbExp; omega))
                (Rat.natCast_nonneg (a := rv4.mant))
              exact Rat.le_trans ha hb
      have hVt_ge : pw 1024 ≤ V_t := by
        have h1 : pw 972 ≤ 2 * (V_t * pw (-53)) :=
          Rat.le_trans h4_ge (Rat.le_trans h4h
            (Rat.mul_le_mul_of_nonneg_right htwo29 (Rat.mul_nonneg (Rat.le_of_lt hV_pos) (Rat.le_of_lt (pw_pos (-53))))))
        have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (pw_pos 53))
        have e1 : pw 972 * pw 53 = pw 1025 := by rw [← pw_add]; rfl
        have e2 : 2 * (V_t * pw (-53)) * pw 53 = 2 * V_t := by
          rw [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (-53 : Int) + 53 = 0 by decide, pw_zero, Rat.mul_one]
        rw [e1, e2, show (1025 : Int) = 1 + 1024 by decide, pw_add, pw_one] at h2
        have h3 := Rat.mul_le_mul_of_nonneg_left h2 (by decide +kernel : (0 : Rat) ≤ 1 / 2)
        rw [← Rat.mul_assoc, ← Rat.mul_assoc, show (1 / 2 : Rat) * 2 = 1 by decide +kernel, Rat.one_mul, Rat.one_mul] at h3
        exact h3
      exact Rat.le_trans hbw_ov hVt_ge
    · rw [ite_eq_right hc1]
      by_cases hc2 : 1993 * 2 ^ 20 < rv4.bexp * 2 ^ 20
      · rw [ite_eq_left hc2]
        dsimp only [ScaleUpPost]
        have hmax_v : (mkWords Big0 Big1).isFinite = true ∧ (mkWords Big0 Big1).sign = false ∧
            (mkWords Big0 Big1).bexp = 2046 := by decide +kernel
        have hmax_ne : mkWords Big0 Big1 ≠ d0 := by decide +kernel
        have hb_eq : rv4.bexp = 1994 := by omega
        have h4_ge : pw 971 ≤ rv4.toRat := by
          rw [toRat_of_finite h4f, h4s, ite_eq_right (by decide)]
          have hm : 2 ^ 52 ≤ rv4.mant := by unfold F64.mant; rw [ite_eq_right (by omega)]; omega
          have hm_q : pw 52 ≤ (rv4.mant : Rat) := by
            rw [show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]; exact Rat.natCast_le_natCast.2 hm
          calc pw 971 = pw 52 * pw 919 := by rw [← pw_add]; rfl
            _ ≤ (rv4.mant : Rat) * pw rv4.lsbExp := by
                have ha := Rat.mul_le_mul_of_nonneg_right hm_q (Rat.le_of_lt (pw_pos 919))
                have hb := Rat.mul_le_mul_of_nonneg_left (pw_le (show 919 ≤ rv4.lsbExp by unfold F64.lsbExp; omega))
                  (Rat.natCast_nonneg (a := rv4.mant))
                exact Rat.le_trans ha hb
        have hVt_ge : overflowLimit - 64 * pw 971 ≤ V_t := by
          have h1 := Rat.mul_le_mul_of_nonneg_right (Rat.le_trans h4_ge h4h) (Rat.le_of_lt (pw_pos 53))
          have e1 : pw 971 * pw 53 = pw 1024 := by rw [← pw_add]; rfl
          have e2 : (1 + (26 + 1 + 17 / 16) * pw (-53)) * (V_t * pw (-53)) * pw 53 =
              (1 + (26 + 1 + 17 / 16) * pw (-53)) * V_t := by
            rw [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (-53 : Int) + 53 = 0 by decide, pw_zero, Rat.mul_one]
          rw [e1, e2] at h1
          have h2 : (1 - (26 + 1 + 17 / 16) * pw (-53)) * (1 + (26 + 1 + 17 / 16) * pw (-53)) ≤ 1 :=
            one_sub_mul_one_add_le_one _
          have h1m_nn : (0 : Rat) ≤ 1 - (26 + 1 + 17 / 16) * pw (-53) :=
            Rat.le_trans (by decide +kernel : (0 : Rat) ≤ 1 / 2) hhalf29
          have h3 := Rat.mul_le_mul_of_nonneg_left h1 h1m_nn
          rw [← Rat.mul_assoc] at h3
          have h4 := Rat.mul_le_mul_of_nonneg_right h2 (Rat.le_of_lt hV_pos)
          rw [Rat.one_mul] at h4
          have h34 : (1 - (26 + 1 + 17 / 16) * pw (-53)) * pw 1024 ≤ V_t := Rat.le_trans h3 h4
          rw [rat_sub_mul, Rat.one_mul] at h34
          have h5 : (26 + 1 + 17 / 16 : Rat) * pw (-53) * pw 1024 = (26 + 1 + 17 / 16) * pw 971 := by
            rw [Rat.mul_assoc, ← pw_add, show (-53 : Int) + 1024 = 971 by decide]
          rw [h5] at h34
          have h6 : (26 + 1 + 17 / 16 : Rat) * pw 971 ≤ 64 * pw 971 :=
            Rat.mul_le_mul_of_nonneg_right (by decide +kernel) (Rat.le_of_lt (pw_pos 971))
          have h7 : overflowLimit - 64 * pw 971 ≤ pw 1024 - (26 + 1 + 17 / 16) * pw 971 := by
            rw [Rat.sub_eq_add_neg, Rat.sub_eq_add_neg]
            exact rat_add_le_add hbw_ov (Rat.neg_le_neg h6)
          exact Rat.le_trans h7 h34
        exact ⟨⟨hmax_v.1, hmax_v.2.1, Or.inl ⟨rfl, by omega⟩⟩, hmax_ne, Or.inr ⟨rfl, rfl, hVt_ge⟩⟩
      · rw [ite_eq_right hc2]
        dsimp only [ScaleUpPost]
        have hb_hi : rv4.bexp ≤ 1993 := by omega
        have h4_lo : pw (-54) ≤ rv4.toRat := by
          have h2 := Rat.mul_le_mul_of_nonneg_right hhalf29
            (Rat.mul_nonneg (Rat.le_of_lt hV_pos) (Rat.le_of_lt (pw_pos (-53))))
          rw [show (-54 : Int) = -1 + -53 by decide, pw_add, show pw (-1) = 1 / 2 by decide +kernel]
          have h3 := Rat.mul_le_mul_of_nonneg_right hV_ge1 (Rat.le_of_lt (pw_pos (-53)))
          rw [Rat.one_mul] at h3
          have h4 := Rat.mul_le_mul_of_nonneg_left h3 (by decide +kernel : (0 : Rat) ≤ 1 / 2)
          exact Rat.le_trans h4 (Rat.le_trans h2 h4l)
        have h4_hi : rv4.toRat < pw 1000 := by
          have h1 : pw (rv4.lsbExp + 53) ≤ pw 971 := pw_le (by unfold F64.lsbExp; omega)
          have h2 : rv4.toRat < pw (rv4.lsbExp + 53) := by
            rw [toRat_of_finite h4f, h4s, ite_eq_right (by decide), pw_add,
              show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast, Rat.mul_comm (pw rv4.lsbExp)]
            exact Rat.mul_lt_mul_of_pos_right (Rat.natCast_lt_natCast.2 (mant_lt rv4)) (pw_pos _)
          have h3 := pw_lt (show (971 : Int) < 1000 by decide)
          exact rat_lt_trans (rat_lt_of_lt_of_le h2 h1) h3
        have hbe4 := bexp_bounds_of_toRat h4f h4s h4_lo h4_hi (by decide)
        obtain ⟨h5f, h5s, h5b, _, h5t⟩ := setWord0_add53 h4f h4s (by omega) hb_hi
        have hne0 : setWord0 rv4 (word0 rv4 + P * Exp_msk1) ≠ d0 := by
          intro hc; have := congrArg F64.bexp hc; rw [h5b, show d0.bexp = 0 by decide +kernel] at this; omega
        refine ⟨⟨h5f, h5s, Or.inl ⟨rfl, by omega⟩⟩, hne0, Or.inl ?_⟩
        have hmul_l := Rat.mul_le_mul_of_nonneg_right h4l (Rat.le_of_lt (pw_pos 53))
        have hmul_h := Rat.mul_le_mul_of_nonneg_right h4h (Rat.le_of_lt (pw_pos 53))
        have ec : V_t * pw (-53) * pw 53 = V_t := by
          rw [Rat.mul_assoc, ← pw_add, show (-53 : Int) + 53 = 0 by decide, pw_zero, Rat.mul_one]
        rw [Rat.mul_assoc, ec] at hmul_l hmul_h
        exact rel_err_to_sulp (c := 26 + 1 + 17 / 16) h5f h5s (by omega) (Or.inl rfl)
          (by decide +kernel) (by decide +kernel)
          (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one]; exact hV_pos)
          (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, h5t]; exact hmul_l)
          (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, h5t]; exact hmul_h)
  · rw [h4inf]
    have hinf_z : word0 (F64.inf false) &&& Exp_mask = Exp_mask := by decide +kernel
    have hlt_ov : 1994 * 2 ^ 20 < Exp_mask := by decide
    rw [hE1, hinf_z, ite_eq_left hlt_ov]
    dsimp only [ScaleUpPost]
    have h1 := Rat.mul_le_mul_of_nonneg_right htwo29 (Rat.mul_nonneg (Rat.le_of_lt hV_pos) (Rat.le_of_lt (pw_pos (-53))))
    have h2 := Rat.mul_le_mul_of_nonneg_right (Rat.le_trans h4ov h1) (Rat.le_of_lt (pw_pos 53))
    have ec : 2 * (V_t * pw (-53)) * pw 53 = 2 * V_t := by
      rw [Rat.mul_assoc, Rat.mul_assoc, ← pw_add, show (-53 : Int) + 53 = 0 by decide, pw_zero, Rat.mul_one]
    rw [ec] at h2
    have hov_lo : pw 1023 ≤ overflowLimit := by
      unfold overflowLimit
      have h1' : pw 1023 = ((2 ^ 53 : Nat) : Rat) * pw 970 := by rw [← pw_natCast 53, ← pw_add]; rfl
      rw [h1']
      exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by decide : 2 ^ 53 ≤ 2 ^ 54 - 1))
        (Rat.le_of_lt (pw_pos 970))
    have h2le : (2 : Rat) ≤ pw 53 := by rw [← pw_one]; exact pw_le (by decide)
    have hov_nn : 0 ≤ overflowLimit := Rat.le_of_lt (rat_lt_of_lt_of_le (pw_pos 1023) hov_lo)
    have h3 := Rat.mul_le_mul_of_nonneg_left h2le hov_nn
    rw [Rat.mul_comm overflowLimit 2] at h3
    have h4 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans h3 h2) (by decide +kernel : (0 : Rat) ≤ 1 / 2)
    rw [← Rat.mul_assoc, ← Rat.mul_assoc, show (1 / 2 : Rat) * 2 = 1 by decide +kernel, Rat.one_mul, Rat.one_mul] at h4
    exact h4

private theorem scaleUpFinish_spec {j : Nat} {rv2 : F64} {X2 V_t : Rat}
    (hj4 : j ≤ 4) (hrv2f : rv2.isFinite = true) (hrv2s : rv2.sign = false)
    (hbe2_lo : 1022 ≤ rv2.bexp) (hbe2_hi : rv2.bexp ≤ 2022)
    (hX2_lo : 1 ≤ X2) (hV_ge1 : 1 ≤ V_t)
    (hXY_eq : X2 * pw (-53) * pow10Q ((16 * 2 ^ j : Nat) : Int) = V_t * pw (-53))
    (hrv2l : (1 - 26 * pw (-53)) * X2 ≤ rv2.toRat)
    (hrv2h : rv2.toRat ≤ (1 + 26 * pw (-53)) * X2) :
    ScaleUpPost V_t (scaleUpFinish j rv2) := by
  obtain ⟨hrv3f, hrv3s, _, _, hrv3t⟩ := setWord0_sub53 hrv2f hrv2s (by omega)
  obtain ⟨hbf, hbs, hbl, hbh⟩ := bigtens_rel j (by omega)
  have hbl' : (1 - 1 * pw (-53)) * pow10Q ((16 * 2 ^ j : Nat) : Int) ≤ (bigtens j).toRat := by
    rw [pow10Q_natCast]; split at hbl
    · have hnn : (0 : Rat) ≤ ((10 ^ (16 * 2 ^ j) : Nat) : Rat) := Rat.natCast_nonneg
      have hc1 : 1 - 1 * pw (-53) ≤ 1 - 0 * pw (-53) := one_sub_pw53_mono (by decide)
      exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc1 hnn) hbl
    · exact hbl
  have hbh' : (bigtens j).toRat ≤ (1 + 1 * pw (-53)) * pow10Q ((16 * 2 ^ j : Nat) : Int) := by
    rw [pow10Q_natCast]; split at hbh
    · have hnn : (0 : Rat) ≤ ((10 ^ (16 * 2 ^ j) : Nat) : Rat) := Rat.natCast_nonneg
      have hc2 : 1 + 0 * pw (-53) ≤ 1 + 1 * pw (-53) := one_add_pw53_mono (by decide)
      exact Rat.le_trans hbh (Rat.mul_le_mul_of_nonneg_right hc2 hnn)
    · exact hbh
  have hXY_lo : pw (-1022) ≤ 1 / 4 * (X2 * pw (-53) * pow10Q ((16 * 2 ^ j : Nat) : Int)) := by
    rw [hXY_eq]
    have h2 : pw (-1022) ≤ 1 / 4 * pw (-53) := by
      rw [show (1 / 4 : Rat) = pw (-2) by decide +kernel, ← pw_add]; exact pw_le (by decide)
    have h3 := Rat.mul_le_mul_of_nonneg_right hV_ge1 (Rat.le_of_lt (pw_pos (-53)))
    rw [Rat.one_mul] at h3
    have h4 := Rat.mul_le_mul_of_nonneg_left h3 (by decide +kernel : (0 : Rat) ≤ 1 / 4)
    exact Rat.le_trans h2 h4
  have hrv4_or := mul_pos_rel_or_ovfl (c := 26) (d := 1) hrv3f hrv3s hbf hbs
    (Rat.mul_pos (rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX2_lo) (pw_pos (-53)))
    (pow10Q_pos _) (by decide) (by decide) (by decide +kernel)
    (by rw [hrv3t]; have h := Rat.mul_le_mul_of_nonneg_right hrv2l (Rat.le_of_lt (pw_pos (-53))); rwa [Rat.mul_assoc] at h)
    (by rw [hrv3t]; have h := Rat.mul_le_mul_of_nonneg_right hrv2h (Rat.le_of_lt (pw_pos (-53))); rwa [Rat.mul_assoc] at h)
    hbl' hbh' hXY_lo
  rw [hXY_eq] at hrv4_or
  exact scaleUpFinish_core hV_ge1 hrv4_or

private theorem scaleUpFromRes_post {V_t : Rat} {res : Nat × Nat × F64}
    (h : ∀ r1 j rv2, res = (r1, j, rv2) → ScaleUpPost V_t (scaleUpFinish j rv2)) :
    ScaleUpPost V_t (scaleUpFromRes res) := by
  rcases res with ⟨r1, j, rv2⟩
  exact h r1 j rv2 rfl

theorem scaleUp_spec {rv0 : F64} {e1 : Nat} {V_t : Rat}
    (hpos : 0 < e1)
    (hf : rv0.isFinite = true) (hs : rv0.sign = false)
    (hVlo : pow10Q (e1 : Int) ≤ V_t)
    (hVhi : V_t ≤ ((10 ^ 16 : Nat) : Rat) * pow10Q (e1 : Int))
    (hrv_l : (1 - 12 * pw (-53)) * (V_t / pow10Q (e1 : Int)) ≤ rv0.toRat)
    (hrv_h : rv0.toRat ≤ (1 + 12 * pw (-53)) * (V_t / pow10Q (e1 : Int))) :
    match scaleUp rv0 e1 with
    | .ok rv => InitClose rv V_t 0 ∧ e1 ≤ 319
    | .error .ovfl => overflowLimit ≤ V_t
    | .error _ => False := by
  let X0 := V_t / pow10Q (e1 : Int)
  have hX0lo : 1 ≤ X0 := by
    dsimp only [X0]
    rw [show (1 : Rat) = pow10Q (e1 : Int) / pow10Q (e1 : Int) by
      rw [Rat.div_def, Rat.mul_inv_cancel _ (pow10Q_ne _)], Rat.div_def, Rat.div_def]
    exact Rat.mul_le_mul_of_nonneg_right hVlo (Rat.le_of_lt (rat_inv_pos (pow10Q_pos (e1 : Int))))
  have hX0hi : X0 ≤ ((10 ^ 16 : Nat) : Rat) := by
    dsimp only [X0]
    rw [Rat.div_def]
    have hmul := Rat.mul_le_mul_of_nonneg_right hVhi (Rat.le_of_lt (rat_inv_pos (pow10Q_pos (e1 : Int))))
    rwa [Rat.mul_assoc, Rat.mul_inv_cancel (pow10Q (e1 : Int)) (pow10Q_ne (e1 : Int)), Rat.mul_one] at hmul
  have hX0p : 0 < X0 := rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX0lo
  have hX0nn : 0 ≤ X0 := Rat.le_of_lt hX0p
  let i := e1 &&& 15
  have hi_eq : i = e1 % 16 := by simpa [i] using Nat.and_two_pow_sub_one_eq_mod e1 4
  have hi_lt : i < 16 := by omega
  let e2 := e1 - i
  have hX1_lo : 1 ≤ X0 * pow10Q (i : Int) := by
    have h1 := Rat.mul_le_mul_of_nonneg_left (show (1 : Rat) ≤ pow10Q (i : Int) by
      rw [← pow10Q_zero]; exact pow10Q_le (by omega)) hX0nn
    rw [Rat.mul_one] at h1
    exact Rat.le_trans hX0lo h1
  have hX1_hi : X0 * pow10Q (i : Int) ≤ ((10 ^ 31 : Nat) : Rat) := by
    have ha := Rat.mul_le_mul_of_nonneg_right hX0hi (Rat.le_of_lt (pow10Q_pos (i : Int)))
    have hb := Rat.mul_le_mul_of_nonneg_left (pow10Q_le (show (i : Int) ≤ 15 by omega))
      (Rat.natCast_nonneg : (0 : Rat) ≤ ((10 ^ 16 : Nat) : Rat))
    have hc : ((10 ^ 16 : Nat) : Rat) * pow10Q 15 = ((10 ^ 31 : Nat) : Rat) := by
      rw [show (15 : Int) = ((15 : Nat) : Int) from rfl, pow10Q_natCast, ← Rat.natCast_mul, ← Nat.pow_add]
    exact Rat.le_trans ha (hc ▸ hb)
  have hstep1 : (if i != 0 then F64.mul rv0 (tens i) else rv0).isFinite = true ∧
      (if i != 0 then F64.mul rv0 (tens i) else rv0).sign = false ∧
      (1 - 14 * pw (-53)) * (X0 * pow10Q (i : Int)) ≤ (if i != 0 then F64.mul rv0 (tens i) else rv0).toRat ∧
      (if i != 0 then F64.mul rv0 (tens i) else rv0).toRat ≤ (1 + 14 * pw (-53)) * (X0 * pow10Q (i : Int)) := by
    by_cases hi0 : (i != 0) = true
    · simp only [hi0, ↓reduceIte]
      obtain ⟨htf, htr⟩ := tens_exact i (by omega)
      have hts := tens_sign_false i (by omega)
      have hlo : pw (-1022) ≤ 1 / 4 * (X0 * pow10Q (i : Int)) := by
        have h1 : 1 / 4 ≤ 1 / 4 * (X0 * pow10Q (i : Int)) := by
          have := Rat.mul_le_mul_of_nonneg_left hX1_lo (by decide +kernel : (0 : Rat) ≤ 1 / 4)
          rwa [Rat.mul_one] at this
        have h2 : pw (-1022) ≤ 1 / 4 := by
          have h := pw_le (show (-1022 : Int) ≤ -2 by decide)
          have h' : pw (-2) = 1 / 4 := by decide +kernel
          rwa [h'] at h
        exact Rat.le_trans h2 h1
      have hhi : 4 * (X0 * pow10Q (i : Int)) < overflowLimit := by
        have h2 : ((10 ^ 31 : Nat) : Rat) ≤ pw 103 := by
          rw [← pow10Q_natCast 31]; exact pow10Q_le_pw_nat (by decide)
        have h3 : 4 * pw 103 = pw 105 := by
          rw [show (105 : Int) = 2 + 103 by decide, pw_add, show pw 2 = 4 by decide +kernel]
        have h4 := pw_le_overflowLimit (e := 105) (by decide)
        have h5 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans hX1_hi h2) (by decide : (0 : Rat) ≤ 4)
        rw [h3] at h5
        exact rat_lt_of_le_of_lt h5 h4
      obtain ⟨hmf, hms, hml, hmh⟩ := mul_ten_rel_step (c := 12) (d := 0) hf hs hX0p (pow10Q_pos (i : Int))
        (by decide) (by decide) (by decide +kernel) hrv_l hrv_h htf hts
        (by rw [htr, pow10Q_natCast, Rat.zero_mul, show (1 : Rat) - 0 = 1 by decide +kernel, Rat.one_mul]; exact Rat.le_refl)
        (by rw [htr, pow10Q_natCast, Rat.zero_mul, Rat.add_zero, Rat.one_mul]; exact Rat.le_refl)
        hlo hhi
      have hP : 0 ≤ X0 * pow10Q (i : Int) := Rat.mul_nonneg hX0nn (Rat.le_of_lt (pow10Q_pos (i : Int)))
      have hc1 : 1 - 14 * pw (-53) ≤ 1 - (12 + 0 + 17 / 16) * pw (-53) := one_sub_pw53_mono (by decide +kernel)
      have hc2 : 1 + (12 + 0 + 17 / 16) * pw (-53) ≤ 1 + 14 * pw (-53) := one_add_pw53_mono (by decide +kernel)
      exact ⟨hmf, hms,
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc1 hP) hml,
        Rat.le_trans hmh (Rat.mul_le_mul_of_nonneg_right hc2 hP)⟩
    · have hiz : i = 0 := by cases hc : (i != 0) <;> simp_all
      rw [ite_eq_right hi0, hiz, show ((0 : Nat) : Int) = 0 from rfl, pow10Q_zero, Rat.mul_one]
      have hc1 : 1 - 14 * pw (-53) ≤ 1 - 12 * pw (-53) := one_sub_pw53_mono (by decide)
      have hc2 : 1 + 12 * pw (-53) ≤ 1 + 14 * pw (-53) := one_add_pw53_mono (by decide)
      exact ⟨hf, hs,
        Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc1 hX0nn) hrv_l,
        Rat.le_trans hrv_h (Rat.mul_le_mul_of_nonneg_right hc2 hX0nn)⟩
  let rv1 := if i != 0 then F64.mul rv0 (tens i) else rv0
  change rv1.isFinite = true ∧ rv1.sign = false ∧
    (1 - 14 * pw (-53)) * (X0 * pow10Q (i : Int)) ≤ rv1.toRat ∧
    rv1.toRat ≤ (1 + 14 * pw (-53)) * (X0 * pow10Q (i : Int)) at hstep1
  have hbw_ov : overflowLimit ≤ pw 1024 := by
    unfold overflowLimit
    have h1 : pw 1024 = ((2 ^ 54 : Nat) : Rat) * pw 970 := by rw [← pw_natCast 54, ← pw_add]; rfl
    rw [h1]
    exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.2 (by decide : 2 ^ 54 - 1 ≤ 2 ^ 54))
      (Rat.le_of_lt (pw_pos 970))
  by_cases he2z : (e2 == 0) = true
  · rw [scaleUp_eq_ok0 rv0 e1 he2z]
    change InitClose rv1 V_t 0 ∧ e1 ≤ 319
    have he2_eq : e2 = 0 := by simpa using he2z
    have hV_eq : V_t = X0 * pow10Q (i : Int) := by
      have : e1 = i := by omega
      dsimp only [X0]; rw [← this, Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one]
    have hrv1_lo : 1 / 2 ≤ rv1.toRat := by
      have h1 := half_le_one_sub (show (14 : Rat) ≤ 40 by decide)
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX1_lo))
      have h3 := Rat.mul_le_mul_of_nonneg_left hX1_lo (by decide +kernel : (0 : Rat) ≤ 1 / 2)
      rw [Rat.mul_one] at h3
      exact Rat.le_trans h3 (Rat.le_trans h2 hstep1.2.2.1)
    have hrv1_hi : rv1.toRat < pw 110 := by
      have h2 : ((10 ^ 31 : Nat) : Rat) ≤ pw 103 := by rw [← pow10Q_natCast]; exact pow10Q_le_pw_nat (by decide)
      have h3 := one_add_le_two (show (14 : Rat) ≤ 40 by decide)
      have h4 := pw_lt (show (104 : Int) < 110 by decide)
      rw [show (104 : Int) = 1 + 103 by decide, pw_add, pw_one] at h4
      have h5 := Rat.mul_le_mul_of_nonneg_right h3 (Rat.le_of_lt (rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX1_lo))
      have h6 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans hX1_hi h2) (by decide : (0 : Rat) ≤ 2)
      exact rat_lt_of_le_of_lt (Rat.le_trans hstep1.2.2.2 (Rat.le_trans h5 h6)) h4
    have hbe := bexp_bounds_of_toRat hstep1.1 hstep1.2.1
      (show pw (-1) ≤ rv1.toRat by rw [show pw (-1) = 1 / 2 by decide +kernel]; exact hrv1_lo)
      hrv1_hi (by decide)
    have hne0 : rv1 ≠ d0 := by
      intro hc; rw [hc, show d0.toRat = 0 by decide +kernel] at hrv1_lo
      exact Rat.not_le.2 (by decide +kernel : (0 : Rat) < 1 / 2) hrv1_lo
    refine ⟨⟨⟨hstep1.1, hstep1.2.1, Or.inl ⟨rfl, by omega⟩⟩, hne0, Or.inl ?_⟩, by omega⟩
    exact rel_err_to_sulp (c := 14) hstep1.1 hstep1.2.1 (by omega) (Or.inl rfl)
      (by decide) (by decide)
      (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, hV_eq]; exact rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX1_lo)
      (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, hV_eq]; exact hstep1.2.2.1)
      (by rw [show ((0 : Nat) : Int) = 0 from rfl, pw_zero, Rat.mul_one, hV_eq]; exact hstep1.2.2.2)
  · have he2zf : (e2 == 0) = false := Bool.eq_false_iff.2 he2z
    have he2_ne : e2 ≠ 0 := by cases hc : (e2 == 0) <;> simp_all
    by_cases h308 : 308 < e2
    · rw [scaleUp_eq_ovfl rv0 e1 he2zf h308]
      have h1 : pow10Q 320 ≤ V_t := Rat.le_trans (pow10Q_le (by omega)) hVlo
      exact Rat.le_trans hbw_ov (Rat.le_trans pw_1024_le_pow10Q_320 h1)
    · rw [scaleUp_eq_finish rv0 e1 he2zf h308]
      have he2_div_pos : 1 ≤ e2 / 16 := by omega
      have he2_div_le : e2 / 16 ≤ 19 := by omega
      have he1_eq : e1 = i + 16 * (e2 / 16) := by omega
      have he1_le : e1 ≤ 319 := by omega
      have hgo := scaleUp_go_spec (e2 / 16) he2_div_le (X0 * pow10Q (i : Int)) hX1_lo hX1_hi
        8 (e2 / 16) 0 rv1 14 he2_div_pos (by omega) (by simp) (by simp) (by decide)
        hstep1.1 hstep1.2.1 (by decide) (by decide +kernel)
        (by have h0 : 16 * (e2 / 16 - e2 / 16 * 2 ^ 0) = 0 := by omega
            rw [h0, show ((0 : Nat) : Int) = 0 from rfl, pow10Q_zero, Rat.mul_one]
            exact ⟨hstep1.2.2.1, hstep1.2.2.2⟩)
      suffices hpost : ScaleUpPost V_t (scaleUpFromRes (scaleUpLoop 8 ((e1 - (e1 &&& 15)) / 16) 0
          (if (e1 &&& 15) != 0 then F64.mul rv0 (tens (e1 &&& 15)) else rv0))) by
        generalize scaleUpFromRes (scaleUpLoop 8 ((e1 - (e1 &&& 15)) / 16) 0
          (if (e1 &&& 15) != 0 then F64.mul rv0 (tens (e1 &&& 15)) else rv0)) = x at hpost ⊢
        cases x with
        | ok rv => exact ⟨hpost, he1_le⟩
        | error e => cases e <;> exact hpost
      apply scaleUpFromRes_post
      intro r1 j rv2 hres
      have hres' : scaleUpLoop 8 (e2 / 16) 0 rv1 = (r1, j, rv2) := hres
      rw [hres'] at hgo
      dsimp only at hgo
      obtain ⟨_, hj4, h2j_lo, h2j_hi, hrv2f, hrv2s, hrv2l, hrv2h⟩ := hgo
      let X2 := X0 * pow10Q (i : Int) * pow10Q ((16 * (e2 / 16 - 2 ^ j) : Nat) : Int)
      have hX2_lo : 1 ≤ X2 := by
        have h1 := Rat.mul_le_mul_of_nonneg_left (show (1 : Rat) ≤ pow10Q ((16 * (e2 / 16 - 2 ^ j) : Nat) : Int) by
          rw [← pow10Q_zero]; exact pow10Q_le (by omega)) (Rat.le_of_lt (rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX1_lo))
        rw [Rat.mul_one] at h1
        exact Rat.le_trans hX1_lo h1
      have hc26 : (14 + 3 * ((4 - 0 : Nat) : Rat)) = 26 := by decide +kernel
      rw [hc26] at hrv2l hrv2h
      have hrv2_lo : pw (-1) ≤ rv2.toRat := by
        have h1 := half_le_one_sub (show (26 : Rat) ≤ 40 by decide)
        have h2 := Rat.mul_le_mul_of_nonneg_right h1 (Rat.le_of_lt (rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX2_lo))
        have h3 := Rat.mul_le_mul_of_nonneg_left hX2_lo (by decide +kernel : (0 : Rat) ≤ 1 / 2)
        rw [Rat.mul_one] at h3
        rw [show pw (-1) = 1 / 2 by decide +kernel]
        exact Rat.le_trans h3 (Rat.le_trans h2 hrv2l)
      have hrv2_hi : rv2.toRat < pw 1000 := by
        have hacc : e2 / 16 - 2 ^ j ≤ 15 := by omega
        have hX2h : X2 ≤ pow10Q 271 := by
          dsimp only [X2]
          have ha := Rat.mul_le_mul_of_nonneg_right hX1_hi
            (Rat.le_of_lt (pow10Q_pos ((16 * (e2 / 16 - 2 ^ j) : Nat) : Int)))
          have hb := Rat.mul_le_mul_of_nonneg_left
            (pow10Q_le (show ((16 * (e2 / 16 - 2 ^ j) : Nat) : Int) ≤ 240 by omega))
            (Rat.natCast_nonneg : (0 : Rat) ≤ ((10 ^ 31 : Nat) : Rat))
          have hc : ((10 ^ 31 : Nat) : Rat) * pow10Q 240 = pow10Q 271 := by
            rw [← pow10Q_natCast 31, ← pow10Q_add]; rfl
          exact Rat.le_trans ha (hc ▸ hb)
        have h2 : pow10Q 271 ≤ pw 910 := pow10Q_le_pw_nat (Nat.le_trans
          (Nat.pow_le_pow_right (by decide) (by decide : 271 ≤ 273))
          (pow10_pow_le (k := 91) (by decide : 10 ^ 3 ≤ 2 ^ 10)))
        have h3 := one_add_le_two (show (26 : Rat) ≤ 40 by decide)
        have h4 := pw_lt (show (911 : Int) < 1000 by decide)
        rw [show (911 : Int) = 1 + 910 by decide, pw_add, pw_one] at h4
        have h5 := Rat.mul_le_mul_of_nonneg_right h3 (Rat.le_of_lt (rat_lt_of_lt_of_le (by decide : (0 : Rat) < 1) hX2_lo))
        have h6 := Rat.mul_le_mul_of_nonneg_left (Rat.le_trans hX2h h2) (by decide : (0 : Rat) ≤ 2)
        exact rat_lt_of_le_of_lt (Rat.le_trans hrv2h (Rat.le_trans h5 h6)) h4
      have hbe2 := bexp_bounds_of_toRat hrv2f hrv2s hrv2_lo hrv2_hi (by decide)
      have hV_ge1 : (1 : Rat) ≤ V_t := Rat.le_trans (by rw [← pow10Q_zero]; exact pow10Q_le (by omega)) hVlo
      have hXY_eq : X2 * pw (-53) * pow10Q ((16 * 2 ^ j : Nat) : Int) = V_t * pw (-53) := by
        dsimp only [X2]
        have h1 : X0 * pow10Q (i : Int) * pow10Q ((16 * (e2 / 16 - 2 ^ j) : Nat) : Int) *
            pow10Q ((16 * 2 ^ j : Nat) : Int) = V_t := by
          dsimp only [X0]; rw [Rat.mul_assoc, Rat.mul_assoc, ← pow10Q_add, ← pow10Q_add,
            show (i : Int) + (((16 * (e2 / 16 - 2 ^ j) : Nat) : Int) + ((16 * 2 ^ j : Nat) : Int)) = (e1 : Int) by omega,
            Rat.div_def, Rat.mul_assoc, Rat.inv_mul_cancel _ (pow10Q_ne _), Rat.mul_one]
        calc X0 * pow10Q (i : Int) * pow10Q ((16 * (e2 / 16 - 2 ^ j) : Nat) : Int) * pw (-53) *
              pow10Q ((16 * 2 ^ j : Nat) : Int)
            = X0 * pow10Q (i : Int) * pow10Q ((16 * (e2 / 16 - 2 ^ j) : Nat) : Int) *
              pow10Q ((16 * 2 ^ j : Nat) : Int) * pw (-53) := by
                rw [Rat.mul_assoc, Rat.mul_comm (pw (-53)), ← Rat.mul_assoc]
          _ = V_t * pw (-53) := by rw [h1]
      exact scaleUpFinish_spec hj4 hrv2f hrv2s hbe2.1 (by have := hbe2.2; omega) hX2_lo hV_ge1 hXY_eq hrv2l hrv2h

end PyLean.Binary64

