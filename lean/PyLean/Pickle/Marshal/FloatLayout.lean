import PyLean.Pickle.Marshal.FloatText

/-!
# The layout of `PyOS_double_to_string(x, 'g', 17)` and how `_Py_dg_strtod` parses it

This file proves the layout half of `marshal-format-text-accurate17`: given the digits
`_Py_dg_dtoa` returns, `format_float_short` (pystrtod.c:984-1234) writes them in one of five
shapes, and `strtodParse` (dtoa.c:1404-1522) reads each of them back as the number the digits
spell. The digits themselves (mode 2 correctness of `_Py_dg_dtoa`) are not here.
-/

namespace PyLean.Pickle.Marshal.FloatLayout

open PyLean PyLean.Binary64

/-! ## Reading positions of an appended list -/

theorem at_append_right (P Y : List Nat) (j : Nat) : at_ (P ++ Y) (P.length + j) = at_ Y j := by
  unfold at_; simp [List.getD_eq_getElem?_getD, List.getElem?_append_right]

theorem at_append_left (P Y : List Nat) (j : Nat) (h : j < P.length) :
    at_ (P ++ Y) j = at_ P j := by
  unfold at_; simp [List.getD_eq_getElem?_getD, List.getElem?_append_left h]

theorem at_of_ge (s : List Nat) (i : Nat) (h : s.length ≤ i) : at_ s i = 0 := by
  unfold at_
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none h]
  rfl

/-! ## `scan`: runs, fuel and shifts -/

theorem scan_run (s : List Nat) (p : Nat → Bool) :
    ∀ (n i fuel : Nat), (∀ j, j < n → p (at_ s (i + j)) = true) → p (at_ s (i + n)) = false →
      n < fuel → scan s p fuel i = i + n := by
  intro n
  induction n with
  | zero =>
    intro i fuel _ h hf
    cases fuel with
    | zero => omega
    | succ f =>
      have h' : p (at_ s i) = false := by simpa using h
      simp [scan, h']
  | succ n ih =>
    intro i fuel h1 h2 hf
    cases fuel with
    | zero => omega
    | succ f =>
      have h0 : p (at_ s i) = true := by simpa using h1 0 (by omega)
      simp only [scan, h0, ite_true]
      rw [ih (i + 1) f (fun j hj => by
        have := h1 (j + 1) (by omega)
        rwa [show i + (j + 1) = i + 1 + j by omega] at this)
        (by rwa [show i + 1 + n = i + (n + 1) by omega]) (by omega)]
      omega

theorem scanFrom_run (s : List Nat) (p : Nat → Bool) (hp0 : p 0 = false) (n i : Nat)
    (h1 : ∀ j, j < n → p (at_ s (i + j)) = true) (h2 : p (at_ s (i + n)) = false) :
    scanFrom s p i = i + n := by
  unfold scanFrom
  apply scan_run s p n i _ h1 h2
  refine Classical.byContradiction fun hc => ?_
  have hj := h1 s.length (by omega)
  rw [at_of_ge s (i + s.length) (by omega), hp0] at hj
  cases hj

theorem scan_stable (s : List Nat) (p : Nat → Bool) (hp0 : p 0 = false) :
    ∀ (f i : Nat), s.length < i + f → scan s p f i = scan s p (f + 1) i := by
  intro f
  induction f with
  | zero =>
    intro i hi
    have : at_ s i = 0 := at_of_ge s i (by omega)
    simp [scan, this, hp0]
  | succ f ih =>
    intro i hi
    simp only [scan]
    split
    · exact ih (i + 1) (by omega)
    · rfl

theorem scan_fuel_ge (s : List Nat) (p : Nat → Bool) (hp0 : p 0 = false) :
    ∀ (k f i : Nat), s.length < i + f → scan s p f i = scan s p (f + k) i := by
  intro k
  induction k with
  | zero => intros; rfl
  | succ k ih =>
    intro f i hi
    rw [ih f i hi]
    exact scan_stable s p hp0 (f + k) i (by omega)

theorem scan_shift (P Y : List Nat) (p : Nat → Bool) :
    ∀ (f i : Nat), scan (P ++ Y) p f (P.length + i) = P.length + scan Y p f i := by
  intro f
  induction f with
  | zero => intro i; rfl
  | succ f ih =>
    intro i
    simp only [scan, at_append_right]
    split
    · rw [show P.length + i + 1 = P.length + (i + 1) by omega]
      exact ih (i + 1)
    · rfl

theorem scanFrom_shift (P Y : List Nat) (p : Nat → Bool) (hp0 : p 0 = false) (i : Nat) :
    scanFrom (P ++ Y) p (P.length + i) = P.length + scanFrom Y p i := by
  unfold scanFrom
  rw [scan_shift]
  congr 1
  rw [scan_fuel_ge Y p hp0 P.length (Y.length + 1) i (by omega)]
  congr 1
  simp; omega

theorem expDigits_shift (P Y : List Nat) (a b : Nat) :
    expDigits (P ++ Y) (P.length + a) (P.length + b) = expDigits Y a b := by
  unfold expDigits
  rw [show P.length + b - (P.length + a) = b - a by omega]
  congr 1
  funext acc k
  rw [show P.length + a + k = P.length + (a + k) by omega, at_append_right]


/-! ## `strtodParse` on the three shapes of text -/

/-- After the sign of the exponent: the digits from `q0` (dtoa.c:1486-1500). -/
def expTail (s : List Nat) (p3 q0 : Nat) (esign : Bool) : Int × Nat :=
  let q1 := scanFrom s (· == 48) q0
  let lz' : Bool := q1 != q0
  let q2 := scanFrom s isDigit q1
  let abs_exp := expDigits s q1 q2
  let e1 : Int := if 9 < q2 - q1 || MAX_ABS_EXP < abs_exp then MAX_ABS_EXP else abs_exp
  let e2 := if esign then -e1 else e1
  (e2, if q2 == q1 && !lz' then p3 else q2)

/-- The exponent part of `strtodParse` (dtoa.c:1480-1500), from the end `p3` of the mantissa:
the exponent and `*se`. -/
def expAt (s : List Nat) (p3 : Nat) : Int × Nat :=
  let c := at_ s p3
  if c == 101 || c == 69 then
    let c1 := at_ s (p3 + 1)
    let (esign, q0) : Bool × Nat :=
      if c1 == 45 then (true, p3 + 2) else if c1 == 43 then (false, p3 + 2) else (false, p3 + 1)
    expTail s p3 q0 esign
  else (0, p3)

def strtodParse' (s : List Nat) (s00 : Nat) : Option Parsed := do
  let c0 := at_ s s00
  let (sign, p0) : Bool × Nat :=
    if c0 == 45 then (true, s00 + 1) else if c0 == 43 then (false, s00 + 1) else (false, s00)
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
  if ndigits == 0 && !lz then none
  else if MAX_DIGITS < ndigits || MAX_DIGITS < fraclen then none
  else
    let nd := ndigits
    let nd0 : Int := (ndigits : Int) - fraclen
    let (e0, se) := expAt s p3
    let e1 := e0 - ((nd : Int) - nd0)
    let nd0' : Int := if nd0 ≤ 0 then nd else nd0
    some { sign, s0, nd, nd0 := nd0', e := e1, se }

theorem strtodParse_eq (s : List Nat) (s00 : Nat) : strtodParse s s00 = strtodParse' s s00 := by
  rfl


theorem parse_F2 (s : List Nat) (b : Bool) (ℓ na nb : Nat)
    (hsign : (at_ s 0 = 45 ∧ ℓ = 1 ∧ b = true) ∨
      (at_ s 0 ≠ 45 ∧ at_ s 0 ≠ 43 ∧ ℓ = 0 ∧ b = false))
    (hz : (at_ s ℓ == 48) = false) (hna : 1 ≤ na)
    (hrun : scanFrom s isDigit ℓ = ℓ + na) (hdot : at_ s (ℓ + na) = 46)
    (hB : scanFrom s isDigit (ℓ + na + 1) = ℓ + na + 1 + nb)
    (hsmall : na + nb < MAX_DIGITS) :
    strtodParse s 0 = some
      { sign := b, s0 := ℓ, nd := na + nb, nd0 := (na : Int),
        e := (expAt s (ℓ + na + 1 + nb)).1 - nb, se := (expAt s (ℓ + na + 1 + nb)).2 } := by
  rw [strtodParse_eq]
  unfold strtodParse'
  have hz' : scanFrom s (· == 48) ℓ = ℓ := by
    unfold scanFrom; cases h : s.length + 1 with
    | zero => omega
    | succ f => simp [scan, hz]
  have hMD : MAX_DIGITS = 1000000000 := rfl
  have hna0 : ¬ na = 0 := by omega
  rcases hsign with ⟨h0, rfl, rfl⟩ | ⟨h0, h1, rfl, rfl⟩
  · simp [h0, hz', hrun, hdot, hB, hna0] <;> omega
  · simp only [Nat.zero_add] at hrun hdot hB
    simp [h0, h1, hz', hrun, hdot, hB, hna0] <;> omega


theorem parse_F1 (s : List Nat) (b : Bool) (ℓ na : Nat)
    (hsign : (at_ s 0 = 45 ∧ ℓ = 1 ∧ b = true) ∨
      (at_ s 0 ≠ 45 ∧ at_ s 0 ≠ 43 ∧ ℓ = 0 ∧ b = false))
    (hz : (at_ s ℓ == 48) = false) (hna : 1 ≤ na)
    (hrun : scanFrom s isDigit ℓ = ℓ + na) (hdot : (at_ s (ℓ + na) == 46) = false)
    (hsmall : na < MAX_DIGITS) :
    strtodParse s 0 = some
      { sign := b, s0 := ℓ, nd := na, nd0 := (na : Int),
        e := (expAt s (ℓ + na)).1, se := (expAt s (ℓ + na)).2 } := by
  rw [strtodParse_eq]
  unfold strtodParse'
  have hz' : scanFrom s (· == 48) ℓ = ℓ := by
    unfold scanFrom; cases h : s.length + 1 with
    | zero => omega
    | succ f => simp [scan, hz]
  have hMD : MAX_DIGITS = 1000000000 := rfl
  have hna0 : ¬ na = 0 := by omega
  rcases hsign with ⟨h0, rfl, rfl⟩ | ⟨h0, h1, rfl, rfl⟩
  · simp [h0, hz', hrun, hdot, hna0] <;> omega
  · simp only [Nat.zero_add] at hrun hdot
    simp [h0, h1, hz', hrun, hdot, hna0] <;> omega

theorem parse_F3 (s : List Nat) (b : Bool) (ℓ m nd : Nat)
    (hsign : (at_ s 0 = 45 ∧ ℓ = 1 ∧ b = true) ∨
      (at_ s 0 ≠ 45 ∧ at_ s 0 ≠ 43 ∧ ℓ = 0 ∧ b = false))
    (hp1 : scanFrom s (· == 48) ℓ = ℓ + 1) (hdot : at_ s (ℓ + 1) = 46)
    (hp2 : scanFrom s isDigit (ℓ + 1) = ℓ + 1)
    (ht : scanFrom s (· == 48) (ℓ + 1 + 1) = ℓ + 1 + 1 + m) (hnd : 1 ≤ nd)
    (hq : scanFrom s isDigit (ℓ + 1 + 1 + m) = ℓ + 1 + 1 + m + nd)
    (hsmall : m + nd < MAX_DIGITS) :
    strtodParse s 0 = some
      { sign := b, s0 := ℓ + 1 + 1 + m, nd := nd, nd0 := (nd : Int),
        e := (expAt s (ℓ + 1 + 1 + m + nd)).1 - ((nd : Int) + m),
        se := (expAt s (ℓ + 1 + 1 + m + nd)).2 } := by
  rw [strtodParse_eq]
  unfold strtodParse'
  have hMD : MAX_DIGITS = 1000000000 := rfl
  have hnd0 : ¬ nd = 0 := by omega
  rcases hsign with ⟨h0, rfl, rfl⟩ | ⟨h0, h1, rfl, rfl⟩
  · simp [h0, hp1, hdot, hp2, ht, hq, hnd0] <;> omega
  · simp only [Nat.zero_add] at hp1 hdot hp2 ht hq
    simp [h0, h1, hp1, hdot, hp2, ht, hq, hnd0] <;> omega


theorem expTail_shift (P Y : List Nat) (p3 q0 : Nat) (esign : Bool) :
    expTail (P ++ Y) (P.length + p3) (P.length + q0) esign =
      ((expTail Y p3 q0 esign).1, P.length + (expTail Y p3 q0 esign).2) := by
  have hz : ((· == 48) : Nat → Bool) 0 = false := by decide
  have hd : isDigit 0 = false := by decide
  unfold expTail
  dsimp only
  simp only [scanFrom_shift P Y (fun x => x == 48) (by decide), scanFrom_shift P Y isDigit hd,
    expDigits_shift]
  generalize scanFrom Y (fun x => x == 48) q0 = x1
  generalize scanFrom Y isDigit x1 = x2
  generalize expDigits Y x1 x2 = x3
  simp only [Nat.add_sub_add_left]
  split <;> split <;> simp_all <;> split <;> rfl

/-- The exponent part of a text that is appended to a prefix is read as that of the tail alone. -/
theorem expAt_shift (P Y : List Nat) (a : Nat) :
    expAt (P ++ Y) (P.length + a) = ((expAt Y a).1, P.length + (expAt Y a).2) := by
  have h0 : at_ (P ++ Y) (P.length + a) = at_ Y a := at_append_right P Y a
  have h1 : at_ (P ++ Y) (P.length + a + 1) = at_ Y (a + 1) := by
    rw [show P.length + a + 1 = P.length + (a + 1) by omega, at_append_right]
  unfold expAt
  simp only [h0, h1]
  split
  · split
    · rw [show P.length + a + 2 = P.length + (a + 2) by omega, expTail_shift]
    · split
      · rw [show P.length + a + 2 = P.length + (a + 2) by omega, expTail_shift]
      · rw [show P.length + a + 1 = P.length + (a + 1) by omega, expTail_shift]
  · rfl

/-! ## The exponent tail -/

set_option maxRecDepth 100000 in
/-- The tail `e` `+`/`-` and at least two digits, that `format_float_short` writes after the
mantissa, is read back as its exponent, for every exponent a double can have (and more). -/
theorem expAt_fmt : ∀ E : Fin 801,
    expAt ((101 :: fmtExp ((E.val : Int) - 400)) ++ [0]) 0 =
      (((E.val : Int) - 400), 1 + (fmtExp ((E.val : Int) - 400)).length) := by
  decide +kernel

theorem expAt_nil : expAt [0] 0 = (0, 0) := by decide

/-! ## Values -/

/-- `n * 10 ^ e`, as `parsedValue` and `digitsValue` build it. -/
def dvalue (n : Nat) (e : Int) : Rat :=
  if 0 ≤ e then ((n * 10 ^ e.toNat : Nat) : Rat) else mkRat n (10 ^ (-e).toNat)

/-- The number the ASCII digits spell, leading digit first. -/
def natOf (L : List Nat) : Nat := L.foldl (fun acc d => 10 * acc + (d - 48)) 0

theorem digitsValue_eq (out : DtoaOut) :
    Binary64.digitsValue out = dvalue (natOf out.digits) (out.decpt - out.digits.length) := rfl

theorem fold_range_take (g : Nat → Nat) (L : List Nat)
    (hL : ∀ i, i < L.length → g i = L.getD i 0 - 48) :
    ∀ n, n ≤ L.length →
      (List.range n).foldl (fun acc i => 10 * acc + g i) 0 = natOf (L.take n) := by
  intro n
  induction n with
  | zero => intro _; rfl
  | succ n ih =>
    intro hn
    rw [List.range_succ, List.foldl_append, ih (by omega)]
    have : L.take (n + 1) = L.take n ++ [L.getD n 0] := by
      rw [List.take_add_one]
      simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (show n < L.length by omega)]
    rw [this]
    unfold natOf
    rw [List.foldl_append]
    simp [hL n (by omega)]

theorem parsedValue_eq (s : List Nat) (p : Parsed) (L : List Nat) (hnd : p.nd = L.length)
    (hg : ∀ i, i < L.length → sigDig s p.s0 p.nd0 i = L.getD i 0 - 48) :
    parsedValue s p = dvalue (natOf L) p.e := by
  unfold parsedValue dvalue
  have := fold_range_take (sigDig s p.s0 p.nd0) L hg L.length (Nat.le_refl _)
  rw [List.take_length] at this
  rw [hnd, this]

theorem natOf_append_zeros (L : List Nat) (k : Nat) :
    natOf (L ++ List.replicate k 48) = natOf L * 10 ^ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.replicate_succ', ← List.append_assoc]
    unfold natOf at ih ⊢
    rw [List.foldl_append, ih]
    simp [Nat.pow_succ]
    grind

theorem dvalue_shift (n : Nat) (k : Nat) : dvalue (n * 10 ^ k) 0 = dvalue n (k : Int) := by
  unfold dvalue
  simp

theorem dvalue_congr {n n' : Nat} {e e' : Int} (h : n = n') (h' : e = e') :
    dvalue n e = dvalue n' e' := by subst h; subst h'; rfl

/-! ## The shapes of text, as lists -/

/-- The sign prefix: `-` for a negative number, nothing otherwise (no `+`: `Py_DTSF_SIGN` is off). -/
def sgnP (b : Bool) : List Nat := if b then [45] else []

theorem at_mid (P B Y : List Nat) (j : Nat) (h : j < B.length) :
    at_ (P ++ (B ++ Y)) (P.length + j) = B.getD j 0 := by
  rw [at_append_right, at_append_left B Y j h]
  rfl

theorem at_end (P B Y : List Nat) : at_ (P ++ (B ++ Y)) (P.length + B.length) = Y.headD 0 := by
  rw [at_append_right]
  have h := at_append_right B Y 0
  rw [Nat.add_zero] at h
  rw [h]
  cases Y <;> simp [at_]

theorem run_at (s P B Y : List Nat) (hs : s = P ++ (B ++ Y)) (p : Nat → Bool) (hp0 : p 0 = false)
    (hB : ∀ c ∈ B, p c = true) (hY : p (Y.headD 0) = false) (i : Nat) (hi : i = P.length) :
    scanFrom s p i = i + B.length := by
  subst hs; subst hi
  apply scanFrom_run _ p hp0
  · intro j hj
    rw [at_mid _ _ _ _ hj]
    apply hB
    simp [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hj]
  · rw [at_end]; exact hY

theorem sign_cases (b : Bool) (T : List Nat) (hT : isDigit (T.headD 0) = true) :
    (at_ (sgnP b ++ T) 0 = 45 ∧ (sgnP b).length = 1 ∧ b = true) ∨
    (at_ (sgnP b ++ T) 0 ≠ 45 ∧ at_ (sgnP b ++ T) 0 ≠ 43 ∧ (sgnP b).length = 0 ∧ b = false) := by
  cases b
  · right
    have : at_ T 0 = T.headD 0 := by cases T <;> simp [at_]
    simp only [sgnP, Bool.false_eq_true, ite_false, List.nil_append, List.length_nil, and_true,
      this]
    simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at hT
    omega
  · left
    simp [sgnP, at_]

theorem digit_ne_48 (a : Nat) (h : a ≠ 48) (hd : isDigit a = true) : (a == 48) = false := by
  simp [h]

theorem getD_cat_left (A B : List Nat) (i : Nat) (h : i < A.length) :
    (A ++ B).getD i 0 = A.getD i 0 := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_append_left h]

theorem getD_cat_right (A B : List Nat) (i : Nat) (h : A.length ≤ i) :
    (A ++ B).getD i 0 = B.getD (i - A.length) 0 := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_append_right h]

/-- Shape `A.B` (leading digit of `A` not zero), then the tail `Y`. -/
theorem parse_AdotB (b : Bool) (A B Y : List Nat) (hA : A ≠ []) (hA0 : A.headD 0 ≠ 48)
    (hAd : ∀ c ∈ A, isDigit c = true) (hBd : ∀ c ∈ B, isDigit c = true)
    (hY : isDigit (Y.headD 0) = false) (hlen : A.length + B.length < MAX_DIGITS) :
    ∃ p, strtodParse (sgnP b ++ (A ++ (46 :: (B ++ Y)))) 0 = some p ∧ p.sign = b ∧
      p.se = (sgnP b).length + A.length + 1 + B.length + (expAt Y 0).2 ∧
      parsedValue (sgnP b ++ (A ++ (46 :: (B ++ Y)))) p =
        dvalue (natOf (A ++ B)) ((expAt Y 0).1 - B.length) := by
  obtain ⟨a0, A', rfl⟩ : ∃ a0 A', A = a0 :: A' := by
    cases A with
    | nil => exact absurd rfl hA
    | cons a t => exact ⟨a, t, rfl⟩
  have hdig0 : isDigit a0 = true := hAd a0 (by simp)
  have hsign := sign_cases b ((a0 :: A') ++ (46 :: (B ++ Y))) (by simpa using hdig0)
  have hrun : scanFrom (sgnP b ++ ((a0 :: A') ++ (46 :: (B ++ Y)))) isDigit (sgnP b).length =
      (sgnP b).length + (a0 :: A').length :=
    run_at _ (sgnP b) (a0 :: A') (46 :: (B ++ Y)) rfl isDigit (by decide) hAd
      (by simp [isDigit]) _ rfl
  have hdot : at_ (sgnP b ++ ((a0 :: A') ++ (46 :: (B ++ Y)))) ((sgnP b).length + (a0 :: A').length)
      = 46 := by
    have := at_end (sgnP b) (a0 :: A') (46 :: (B ++ Y))
    simpa using this
  have hB : scanFrom (sgnP b ++ ((a0 :: A') ++ (46 :: (B ++ Y)))) isDigit
      ((sgnP b).length + (a0 :: A').length + 1) =
      (sgnP b).length + (a0 :: A').length + 1 + B.length :=
    run_at _ (sgnP b ++ ((a0 :: A') ++ [46])) B Y (by simp) isDigit (by decide) hBd hY _
      (by simp only [List.length_append, List.length_cons, List.length_nil]; omega)
  have hz : (at_ (sgnP b ++ ((a0 :: A') ++ (46 :: (B ++ Y)))) (sgnP b).length == 48) = false := by
    have := at_mid (sgnP b) (a0 :: A') (46 :: (B ++ Y)) 0 (by simp)
    rw [Nat.add_zero] at this
    rw [this]
    simpa using hA0
  have hp := parse_F2 _ b (sgnP b).length (a0 :: A').length B.length hsign hz (by simp) hrun hdot hB
    (by omega)
  have hsh : expAt (sgnP b ++ ((a0 :: A') ++ (46 :: (B ++ Y))))
      ((sgnP b).length + (a0 :: A').length + 1 + B.length) =
      ((expAt Y 0).1, (sgnP b).length + (a0 :: A').length + 1 + B.length + (expAt Y 0).2) := by
    have h0 := expAt_shift (sgnP b ++ ((a0 :: A') ++ (46 :: B))) Y 0
    rw [Nat.add_zero] at h0
    have hs : sgnP b ++ ((a0 :: A') ++ (46 :: (B ++ Y))) =
        (sgnP b ++ ((a0 :: A') ++ (46 :: B))) ++ Y := by simp
    have hpl : (sgnP b).length + (a0 :: A').length + 1 + B.length =
        (sgnP b ++ ((a0 :: A') ++ (46 :: B))).length := by
      simp only [List.length_append, List.length_cons]; omega
    rw [hs, hpl, h0]
  rw [hsh] at hp
  have hnd : ((a0 :: A') ++ B).length = (a0 :: A').length + B.length := List.length_append
  have hg : ∀ i, i < ((a0 :: A') ++ B).length →
      sigDig (sgnP b ++ ((a0 :: A') ++ (46 :: (B ++ Y)))) (sgnP b).length
        (((a0 :: A').length : Nat) : Int) i = ((a0 :: A') ++ B).getD i 0 - 48 := by
    intro i hi
    have hi' : i < (a0 :: A').length + B.length := by rw [← hnd]; exact hi
    simp only [sigDig, sigChar]
    by_cases hia : i < (a0 :: A').length
    · have hia' : ((i : Nat) : Int) < (((a0 :: A').length : Nat) : Int) := by omega
      simp only [hia', ite_true]
      have := at_mid (sgnP b) (a0 :: A') (46 :: (B ++ Y)) i hia
      rw [this, getD_cat_left _ _ _ hia]
    · have hia' : ¬ (((i : Nat) : Int) < (((a0 :: A').length : Nat) : Int)) := by omega
      simp only [hia', ite_false]
      have hia2 : (a0 :: A').length ≤ i := by omega
      have hle := at_mid (sgnP b ++ ((a0 :: A') ++ [46])) B Y (i - (a0 :: A').length) (by omega)
      have e1 : (sgnP b ++ ((a0 :: A') ++ [46])).length + (i - (a0 :: A').length) =
          (sgnP b).length + (i + 1) := by
        simp only [List.length_append, List.length_cons, List.length_nil] at hia2 ⊢; omega
      rw [e1] at hle
      have e2 : sgnP b ++ ((a0 :: A') ++ [46]) ++ (B ++ Y) =
          sgnP b ++ ((a0 :: A') ++ (46 :: (B ++ Y))) := by
        simp only [List.append_assoc, List.cons_append, List.nil_append]
      rw [e2] at hle
      rw [hle, getD_cat_right _ _ _ hia2]
  refine ⟨_, hp, rfl, ?_, ?_⟩
  · simp only [List.length_append, List.length_cons] <;> omega
  · rw [parsedValue_eq _ _ ((a0 :: A') ++ B) ?hn ?hg']
    case hn => exact hnd.symm
    case hg' => exact hg

/-- Shape `A` with no point (leading digit of `A` not zero), then the tail `Y`. -/
theorem parse_Int (b : Bool) (A Y : List Nat) (hA : A ≠ []) (hA0 : A.headD 0 ≠ 48)
    (hAd : ∀ c ∈ A, isDigit c = true) (hY : isDigit (Y.headD 0) = false)
    (hY46 : (Y.headD 0 == 46) = false) (hlen : A.length < MAX_DIGITS) :
    ∃ p, strtodParse (sgnP b ++ (A ++ Y)) 0 = some p ∧ p.sign = b ∧
      p.se = (sgnP b).length + A.length + (expAt Y 0).2 ∧
      parsedValue (sgnP b ++ (A ++ Y)) p = dvalue (natOf A) (expAt Y 0).1 := by
  obtain ⟨a0, A', rfl⟩ : ∃ a0 A', A = a0 :: A' := by
    cases A with
    | nil => exact absurd rfl hA
    | cons a t => exact ⟨a, t, rfl⟩
  have hdig0 : isDigit a0 = true := hAd a0 (by simp)
  have hsign := sign_cases b ((a0 :: A') ++ Y) (by simpa using hdig0)
  have hrun : scanFrom (sgnP b ++ ((a0 :: A') ++ Y)) isDigit (sgnP b).length =
      (sgnP b).length + (a0 :: A').length :=
    run_at _ (sgnP b) (a0 :: A') Y rfl isDigit (by decide) hAd hY _ rfl
  have hdot : (at_ (sgnP b ++ ((a0 :: A') ++ Y)) ((sgnP b).length + (a0 :: A').length) == 46)
      = false := by
    rw [at_end]; exact hY46
  have hz : (at_ (sgnP b ++ ((a0 :: A') ++ Y)) (sgnP b).length == 48) = false := by
    have := at_mid (sgnP b) (a0 :: A') Y 0 (by simp)
    rw [Nat.add_zero] at this
    rw [this]
    simpa using hA0
  have hp := parse_F1 _ b (sgnP b).length (a0 :: A').length hsign hz (by simp) hrun hdot hlen
  have hsh : expAt (sgnP b ++ ((a0 :: A') ++ Y)) ((sgnP b).length + (a0 :: A').length) =
      ((expAt Y 0).1, (sgnP b).length + (a0 :: A').length + (expAt Y 0).2) := by
    have h0 := expAt_shift (sgnP b ++ (a0 :: A')) Y 0
    rw [Nat.add_zero] at h0
    have hs : sgnP b ++ ((a0 :: A') ++ Y) = (sgnP b ++ (a0 :: A')) ++ Y := by simp
    have hpl : (sgnP b).length + (a0 :: A').length = (sgnP b ++ (a0 :: A')).length := by
      simp only [List.length_append]
    rw [hs, hpl, h0]
  rw [hsh] at hp
  have hg : ∀ i, i < (a0 :: A').length →
      sigDig (sgnP b ++ ((a0 :: A') ++ Y)) (sgnP b).length (((a0 :: A').length : Nat) : Int) i =
        (a0 :: A').getD i 0 - 48 := by
    intro i hi
    simp only [sigDig, sigChar]
    have hia' : ((i : Nat) : Int) < (((a0 :: A').length : Nat) : Int) := by omega
    simp only [hia', ite_true]
    rw [at_mid (sgnP b) (a0 :: A') Y i hi]
  refine ⟨_, hp, rfl, ?_, ?_⟩
  · simp only
  · rw [parsedValue_eq _ _ (a0 :: A') ?hn ?hg']
    case hn => rfl
    case hg' => exact hg

/-- Shape `0.00D` (leading digit of `D` not zero), then the tail `Y`. -/
theorem parse_ZeroDot (b : Bool) (m : Nat) (D Y : List Nat) (hD : D ≠ []) (hD0 : D.headD 0 ≠ 48)
    (hDd : ∀ c ∈ D, isDigit c = true) (hY : isDigit (Y.headD 0) = false)
    (hlen : m + D.length < MAX_DIGITS) :
    ∃ p, strtodParse (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y))))) 0 = some p ∧
      p.sign = b ∧
      p.se = (sgnP b).length + 1 + 1 + m + D.length + (expAt Y 0).2 ∧
      parsedValue (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y))))) p =
        dvalue (natOf D) ((expAt Y 0).1 - ((D.length : Int) + m)) := by
  have hsign := sign_cases b ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y)))) (by simp [isDigit])
  have e0 : sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y)))) =
      sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y)))) := rfl
  have hp1 : scanFrom (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y))))) (· == 48)
      (sgnP b).length = (sgnP b).length + 1 :=
    run_at _ (sgnP b) [48] (46 :: (List.replicate m 48 ++ (D ++ Y))) rfl _ (by decide)
      (by simp) (by simp) _ rfl
  have hdot : at_ (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y)))))
      ((sgnP b).length + 1) = 46 := by
    have := at_end (sgnP b) [48] (46 :: (List.replicate m 48 ++ (D ++ Y)))
    simpa using this
  have hp2 : scanFrom (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y))))) isDigit
      ((sgnP b).length + 1) = (sgnP b).length + 1 :=
    run_at (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y))))) (sgnP b ++ [48]) [] (46 :: (List.replicate m 48 ++ (D ++ Y))) (by simp) isDigit
      (by decide) (by simp) (by simp [isDigit]) ((sgnP b).length + 1) (by simp)
  have ht : scanFrom (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y))))) (· == 48)
      ((sgnP b).length + 1 + 1) = (sgnP b).length + 1 + 1 + m := by
    have h := run_at (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y))))) (sgnP b ++ ([48] ++ [46])) (List.replicate m 48) (D ++ Y) (by simp)
      (fun x => x == 48) (by decide)
      (by intro c hc; simp [List.mem_replicate] at hc; simp [hc])
      (by
        cases D with
        | nil => exact absurd rfl hD
        | cons d t => simpa using hD0)
      ((sgnP b).length + 1 + 1) (by simp)
    rwa [List.length_replicate] at h
  have hq : scanFrom (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y))))) isDigit
      ((sgnP b).length + 1 + 1 + m) = (sgnP b).length + 1 + 1 + m + D.length :=
    run_at (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y))))) (sgnP b ++ ([48] ++ ([46] ++ List.replicate m 48))) D Y (by simp) isDigit
      (by decide) hDd hY ((sgnP b).length + 1 + 1 + m) (by simp; omega)
  have hnd1 : 1 ≤ D.length := by
    cases D with
    | nil => exact absurd rfl hD
    | cons d t => simp
  have hp := parse_F3 _ b (sgnP b).length m D.length hsign hp1 hdot hp2 ht hnd1 hq hlen
  have hsh : expAt (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y)))))
      ((sgnP b).length + 1 + 1 + m + D.length) =
      ((expAt Y 0).1, (sgnP b).length + 1 + 1 + m + D.length + (expAt Y 0).2) := by
    have h0 := expAt_shift (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ D)))) Y 0
    rw [Nat.add_zero] at h0
    have hs : sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y)))) =
        (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ D)))) ++ Y := by simp
    have hpl : (sgnP b).length + 1 + 1 + m + D.length =
        (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ D)))).length := by
      simp only [List.length_append, List.length_cons, List.length_replicate, List.length_nil]
      omega
    rw [hs, hpl, h0]
  rw [hsh] at hp
  have hg : ∀ i, i < D.length →
      sigDig (sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y)))))
        ((sgnP b).length + 1 + 1 + m) ((D.length : Nat) : Int) i = D.getD i 0 - 48 := by
    intro i hi
    simp only [sigDig, sigChar]
    have hia' : ((i : Nat) : Int) < ((D.length : Nat) : Int) := by omega
    simp only [hia', ite_true]
    have := at_mid (sgnP b ++ ([48] ++ ([46] ++ List.replicate m 48))) D Y i hi
    have e1 : sgnP b ++ ([48] ++ ([46] ++ List.replicate m 48)) ++ (D ++ Y) =
        sgnP b ++ ([48] ++ (46 :: (List.replicate m 48 ++ (D ++ Y)))) := by simp
    rw [e1] at this
    have e2 : (sgnP b ++ ([48] ++ ([46] ++ List.replicate m 48))).length =
        (sgnP b).length + 1 + 1 + m := by simp; omega
    rw [e2] at this
    rw [this]
  refine ⟨_, hp, rfl, ?_, ?_⟩
  · simp only
  · rw [parsedValue_eq _ _ D ?hn ?hg']
    case hn => rfl
    case hg' => exact hg

/-! ## `format_float_short` for `'g'`, precision 17 -/

def dd (R : List Nat) : List Nat := if (R.getLast? == some 46) = true then R.dropLast else R

theorem render_append (a b : List Piece) : render (a ++ b) = render a ++ render b := by
  simp [render]

theorem render_rev_cons (p : Piece) (l : List Piece) :
    render (p :: l).reverse = render l.reverse ++ p.render := by
  simp [render]

theorem dd_append_ne {X c : List Nat} (hc : c ≠ []) :
    dd (X ++ c) = X ++ dd c := by
  unfold dd
  cases hy : c.getLast? with
  | none => exact absurd (List.getLast?_eq_none_iff.1 hy) hc
  | some y =>
    have h1 : (X ++ c).getLast? = some y := by simp [List.getLast?_append, hy]
    by_cases hx : y = 46
    · subst hx
      simp [h1, List.dropLast_append_of_ne_nil hc]
    · have : (some y == some 46) = false := by simpa using hx
      simp [h1, this]

theorem go_render (l : List Piece) :
    render (format_float_short.dropDot.go l).reverse = dd (render l.reverse) := by
  induction l with
  | nil => rfl
  | cons p rest ih =>
    cases p with
    | zeros n =>
      cases n with
      | zero =>
        simp only [format_float_short.dropDot.go]
        rw [ih, render_rev_cons]
        simp [Piece.render]
      | succ n =>
        simp only [format_float_short.dropDot.go]
        rw [render_rev_cons]
        have : dd (List.replicate (n + 1) 48) = List.replicate (n + 1) 48 := by
          simp [dd, List.getLast?_replicate]
        have hne : List.replicate (n + 1) 48 ≠ [] := by simp
        simp only [Piece.render]
        rw [dd_append_ne hne, this]
    | chars c =>
      cases hc : c with
      | nil =>
        simp only [format_float_short.dropDot.go]
        rw [ih, render_rev_cons]
        simp [Piece.render]
      | cons a t =>
        have hne : a :: t ≠ [] := by simp
        simp only [format_float_short.dropDot.go]
        rw [render_rev_cons]
        simp only [Piece.render]
        rw [dd_append_ne hne]
        split <;> simp_all [render, dd, Piece.render]

theorem render_dropDot (B : List Piece) :
    render (format_float_short.dropDot B) = dd (render B) := by
  simp only [format_float_short.dropDot]
  rw [go_render]
  simp

theorem dd_noDot (R : List Nat) (h : ∀ x ∈ R, x ≠ 46) : dd R = R := by
  unfold dd
  cases hl : R.getLast? with
  | none => simp
  | some y =>
    have := h y (List.mem_of_getLast? hl)
    simp [this]

theorem dd_dot (X : List Nat) : dd (X ++ [46]) = X := by
  unfold dd
  simp

theorem dd_digits (X L : List Nat) (hL : L ≠ []) (h : ∀ x ∈ L, x ≠ 46) : dd (X ++ L) = X ++ L := by
  rw [dd_append_ne hL, dd_noDot L h]

theorem isDigit_ne_46 (x : Nat) (h : isDigit x = true) : x ≠ 46 := by
  simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

theorem fmt_exp (d : F64) (out : DtoaOut) (h : _Py_dg_dtoa d 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ x ∈ D', isDigit x = true) (hex : out.decpt ≤ -4 ∨ 17 < out.decpt) :
    ∃ ps, format_float_short d 103 2 17 {} false = some (ps, .finite) ∧
      render ps = sgnP out.sign ++ (c :: ((if D' = [] then [] else 46 :: D') ++
        (101 :: fmtExp (out.decpt - 1)))) := by
  rw [format_float_short, h]
  simp only [hD']
  simp [hex, hc]
  rw [render_append, render_dropDot]
  have hsg : ∀ b : Bool, (List.map Piece.render (if b = true then [Piece.chars [45]] else [])).flatten =
      sgnP b := by intro b; cases b <;> simp [sgnP, Piece.render]
  cases D' with
  | nil =>
    simp only [List.length_nil]
    simp [render, Piece.render, hsg]
    rw [show sgnP out.sign ++ [c, 46] = (sgnP out.sign ++ [c]) ++ [46] by simp, dd_dot]
    simp
  | cons e t =>
    have h1 : ¬ ((t.length : Int) + 1 + 1 < 1) := by omega
    have h2 : (1 : Int) ≤ t.length + 1 + 1 := by omega
    have h3 : (1 : Int) < t.length + 1 + 1 := by omega
    simp [render, Piece.render, hsg, h1, h2, h3]
    rw [show sgnP out.sign ++ c :: 46 :: e :: t = (sgnP out.sign ++ [c, 46]) ++ (e :: t) by simp,
      dd_digits _ _ (by simp) (fun x hx => isDigit_ne_46 x (hDd x hx))]
    simp

theorem hsg (b : Bool) : (List.map Piece.render (if b = true then [Piece.chars [45]] else [])).flatten =
    sgnP b := by cases b <;> simp [sgnP, Piece.render]

theorem fmt_a (d : F64) (out : DtoaOut) (h : _Py_dg_dtoa d 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ x ∈ D', isDigit x = true)
    (hex : ¬ (out.decpt ≤ -4 ∨ 17 < out.decpt)) (h0 : out.decpt ≤ 0) :
    ∃ ps, format_float_short d 103 2 17 {} false = some (ps, .finite) ∧
      render ps = sgnP out.sign ++ ([48] ++ (46 :: (List.replicate (-out.decpt).toNat 48 ++
        (c :: D')))) := by
  rw [format_float_short, h]
  simp only [hD']
  have h1 : ¬ (out.decpt ≤ -4 ∨ 17 < out.decpt) := hex
  have n1 : ¬ (0 < out.decpt ∧ out.decpt ≤ (D'.length : Int) + 1) := by omega
  have n2 : ¬ ((D'.length : Int) + 1 < out.decpt) := by omega
  have n3 : out.decpt < (D'.length : Int) + 1 := by omega
  have e1 : (out.decpt - (out.decpt - 1)).toNat = 1 := by omega
  simp [h1, h0, hc, n1, n2, n3, e1]
  rw [render_dropDot]
  simp [render, Piece.render, hsg]
  rw [show sgnP out.sign ++ 48 :: 46 :: (List.replicate (-out.decpt).toNat 48 ++ c :: D') =
    (sgnP out.sign ++ (48 :: 46 :: List.replicate (-out.decpt).toNat 48)) ++ (c :: D') by simp,
    dd_digits _ _ (by simp) (fun x hx => by
      simp at hx; rcases hx with rfl | hx
      · exact isDigit_ne_46 _ hc
      · exact isDigit_ne_46 _ (hDd x hx))]


theorem fmt_b (d : F64) (out : DtoaOut) (h : _Py_dg_dtoa d 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ x ∈ D', isDigit x = true)
    (hex : ¬ (out.decpt ≤ -4 ∨ 17 < out.decpt)) (h0 : 0 < out.decpt)
    (h1 : out.decpt < (D'.length : Int) + 1) :
    ∃ ps, format_float_short d 103 2 17 {} false = some (ps, .finite) ∧
      render ps = sgnP out.sign ++ ((c :: D').take out.decpt.toNat ++
        (46 :: (c :: D').drop out.decpt.toNat)) := by
  rw [format_float_short, h]
  simp only [hD']
  have n0 : ¬ (out.decpt ≤ 0) := by omega
  have n1 : (0 < out.decpt ∧ out.decpt ≤ (D'.length : Int) + 1) := by omega
  have n2 : ¬ ((D'.length : Int) + 1 < out.decpt) := by omega
  have n3 : out.decpt < (D'.length : Int) + 1 := h1
  simp [hex, n0, n1, n2, n3, hc]
  rw [render_dropDot]
  simp [render, Piece.render, hsg]
  have hne : (c :: D').drop out.decpt.toNat ≠ [] := by
    intro hh
    have := congrArg List.length hh
    simp at this; omega
  rw [show sgnP out.sign ++ ((c :: D').take out.decpt.toNat ++ 46 :: (c :: D').drop out.decpt.toNat) =
    (sgnP out.sign ++ ((c :: D').take out.decpt.toNat ++ [46])) ++ (c :: D').drop out.decpt.toNat by simp,
    dd_digits _ _ hne (fun x hx => by
      have := List.mem_of_mem_drop hx
      simp at this; rcases this with rfl | hx
      · exact isDigit_ne_46 _ hc
      · exact isDigit_ne_46 _ (hDd x hx))]


theorem fmt_c (d : F64) (out : DtoaOut) (h : _Py_dg_dtoa d 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ x ∈ D', isDigit x = true)
    (hex : ¬ (out.decpt ≤ -4 ∨ 17 < out.decpt))
    (h1 : out.decpt = (D'.length : Int) + 1) :
    ∃ ps, format_float_short d 103 2 17 {} false = some (ps, .finite) ∧
      render ps = sgnP out.sign ++ (c :: D') := by
  rw [format_float_short, h]
  simp only [hD']
  have n0 : ¬ (out.decpt ≤ 0) := by omega
  have n1 : (0 < out.decpt ∧ out.decpt ≤ (D'.length : Int) + 1) := by omega
  have n2 : ¬ ((D'.length : Int) + 1 < out.decpt) := by omega
  have n3 : ¬ (out.decpt < (D'.length : Int) + 1) := by omega
  have e2 : out.decpt.toNat = D'.length + 1 := by omega
  have e3 : (out.decpt - ((D'.length : Int) + 1)).toNat = 0 := by omega
  simp [hex, n0, n1, n2, n3, hc, e2, e3]
  rw [render_dropDot]
  simp [render, Piece.render, hsg]
  rw [show sgnP out.sign ++ c :: (D' ++ [46]) = (sgnP out.sign ++ c :: D') ++ [46] by simp, dd_dot]

theorem fmt_d (d : F64) (out : DtoaOut) (h : _Py_dg_dtoa d 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ x ∈ D', isDigit x = true)
    (hex : ¬ (out.decpt ≤ -4 ∨ 17 < out.decpt))
    (h1 : (D'.length : Int) + 1 < out.decpt) :
    ∃ ps, format_float_short d 103 2 17 {} false = some (ps, .finite) ∧
      render ps = sgnP out.sign ++ ((c :: D') ++ List.replicate (out.decpt - ((D'.length : Int) + 1)).toNat 48) := by
  rw [format_float_short, h]
  simp only [hD']
  have n0 : ¬ (out.decpt ≤ 0) := by omega
  have n1 : ¬ (0 < out.decpt ∧ out.decpt ≤ (D'.length : Int) + 1) := by omega
  have n3 : ¬ (out.decpt < (D'.length : Int) + 1) := by omega
  simp [hex, n0, n1, h1, n3, hc]
  rw [render_dropDot]
  simp [render, Piece.render, hsg]
  rw [show sgnP out.sign ++ c :: (D' ++ (List.replicate (out.decpt - (↑D'.length + 1)).toNat 48 ++ [46])) =
    (sgnP out.sign ++ c :: (D' ++ List.replicate (out.decpt - (↑D'.length + 1)).toNat 48)) ++ [46] by simp, dd_dot]


end PyLean.Pickle.Marshal.FloatLayout
