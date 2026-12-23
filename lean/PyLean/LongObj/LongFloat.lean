import PyLean.Registry
import PyLean.LongObj.IntNew
import PyLean.LongObj.ComplexDbl
import PyLean.LongObj.LongFloatOpenProofs

/-!
The `int` functions that produce or consume a `double`: `_PyLong_Frexp`, `PyLong_AsDouble`,
`long_float`, `PyLong_FromDouble`, `long_true_divide`.

These are integer algorithms up to their last step, so they are mirrored with the digit
kernels and finish on the exact `Cplx.Dbl`. Every double they build is exactly
representable, so `roundQ` there is a conversion and not a rounding step. They are
differentially tested. Correct rounding is stated here and left open, because `Dbl` has no
rounding theory; `lean/PyLean/Binary64/` is where that proof belongs.
-/

namespace PyLean.LongObj

open PyLean PyLean.MathInt PyLean.Registry Cplx

/-- `half_even_correction`, longobject.c:3480. -/
def halfEvenCorrection (i : Nat) : Int := ([0, -1, -2, 1, 0, -1, 2, 1] : List Int).getD i 0

/-- `DBL_MANT_DIG + 2`. -/
def frexpBits : Nat := 55

/-- `_PyLong_Frexp(a, &e)`, longobject.c:3468-3561, for a non-zero magnitude: the rounded
`x_digits` value, a multiple of 4 with `dx = x / 2**55`, and the exponent. The significand
`0.5 <= dx < 1` comes back as `x`, with the correction at :3553-3557 applied. -/
def frexpMag (ds : List Nat) : Nat × Nat :=
  let aBits := numBits ⟨false, ds⟩
  let xs : List Nat :=
    if aBits ≤ frexpBits then
      let sd := (frexpBits - aBits) / 30
      let sb := (frexpBits - aBits) % 30
      let (r, rem) := vLshiftGo sb ds 0
      List.replicate sd 0 ++ r ++ [rem]
    else
      let sd := (aBits - frexpBits) / 30
      let sb := (aBits - frexpBits) % 30
      let (z, rem) := vRshiftGo sb (ds.drop sd)
      let sticky := rem ≠ 0 ∨ stickyOf (ds.take sd) 0 ≠ 0
      match z with
      | d :: t => (if sticky then d ||| 1 else d) :: t
      | [] => []
  let rounded : List Nat :=
    match xs with
    | d :: t => (((d : Int) + halfEvenCorrection (d &&& 7)).toNat) :: t
    | [] => []
  let x := val rounded
  if x = 2 ^ 55 then (2 ^ 54, aBits + 1) else (x, aBits)

/-- `PyLong_AsDouble(v)`, longobject.c:3567-3596, for an exact int. -/
def asDouble (v : Long) : Py Dbl :=
  if v.isCompact = true then .ok (Dbl.roundQ (v.neg && !v.ds.isEmpty) (val v.ds) 1)
  else
    let (x, e) := frexpMag v.ds
    if e > 1024 then .error (.overflowError "int too large to convert to float")
    else .ok (Dbl.roundQ v.neg (x * 2 ^ e) (2 ^ 55))

/-- `long_float(v)`, longobject.c:5954-5961. -/
def longFloat (v : Long) : Py Dbl := asDouble v

/-- `PyLong_FromDouble(dval)`, longobject.c:469-521. Below `LONG_MAX + 1` the C cast
truncates; above it the digit loop at :511-516 copies every bit of the significand, which
for those values is the integer itself. -/
def fromDouble (d : Dbl) : Py Int :=
  let small := !d.isNaN && !d.isInf && d.mag < 2 ^ (63 + 1074)
  if small then .ok (if d.sign then -((d.mag >>> 1074 : Nat) : Int) else (d.mag >>> 1074 : Nat))
  else if d.isInf then .error (.overflowError "cannot convert float infinity to integer")
  else if d.isNaN then .error (.valueError "cannot convert float NaN to integer")
  else .ok (if d.sign then -((d.mag >>> 1074 : Nat) : Int) else (d.mag >>> 1074 : Nat))

/-- `MANT_DIG_DIGITS` and `MANT_DIG_BITS`, longobject.c:4603-4604. -/
def mantDigDigits : Nat := 53 / 30
def mantDigBits : Nat := 53 % 30

/-- `a_is_small`, longobject.c:4722-4724. -/
def isSmallForDouble (ds : List Nat) : Bool :=
  decide (ds.length ≤ mantDigDigits) ||
    (decide (ds.length = mantDigDigits + 1) && decide (ds.getD mantDigDigits 0 >>> mantDigBits = 0))

def divOverflow : PyExc := .overflowError "integer division result too large for a float"

/-- Rounding by modifying the low digit, longobject.c:4832-4836. -/
def roundLow (low extra : Nat) : Nat :=
  let mask := 1 <<< (extra - 1)
  let low := if low &&& mask ≠ 0 ∧ low &&& (3 * mask - 1) ≠ 0 then low + mask else low
  low - low % (2 * mask)

/-- `x //= b` with the inexact flag, longobject.c:4806-4822. -/
def xDivB (x bs : List Nat) (inexact : Bool) : Py (List Nat × Bool) :=
  if bs.length = 1 then
    let (q, rem) := inplaceDivrem1 (bs.getD 0 0) x
    .ok (normalize q, inexact || rem != 0)
  else
    match xDivrem x bs with
    | .ok (q, rem) => .ok (q, inexact || !rem.isEmpty)
    | .error e => .error e

/-- Steps 2 to 5 of `long_true_divide`, longobject.c:4760-4848. -/
def trueDivideSlow (as bs : List Nat) (negate : Bool) (shift : Int) : Py Dbl :=
  let start : Py (List Nat × Bool) :=
    if shift ≤ 0 then
      let n := (-shift).toNat
      let sd := n / 30
      if (as.length : Int) ≥ ssizeMax - 1 - sd then
        .error (.overflowError "intermediate overflow during division")
      else
        match longAlloc (as.length + sd + 1) with
        | .error e => .error e
        | .ok _ =>
          let (r, rem) := vLshiftGo (n % 30) as 0
          .ok (List.replicate sd 0 ++ r ++ [rem], false)
    else
      let n := shift.toNat
      let sd := n / 30
      let (z, rem) := vRshiftGo (n % 30) (as.drop sd)
      .ok (z, rem ≠ 0 ∨ stickyOf (as.take sd) 0 ≠ 0)
  match start with
  | .error e => .error e
  | .ok (x, inexact) =>
    match xDivB (normalize x) bs inexact with
    | .error e => .error e
    | .ok (x, inexact) =>
      let xBits := numBits ⟨false, x⟩
      let extra := (max (xBits : Int) (-1021 - shift) - 53).toNat
      let x' := match x with
        | d :: t => roundLow (d ||| (if inexact then 1 else 0)) extra :: t
        | [] => []
      let dx := val x'
      let top := shift + xBits
      if top ≥ 1024 ∧ (top > 1024 ∨ dx = 2 ^ xBits) then .error divOverflow
      else if shift ≥ 0 then .ok (Dbl.roundQ negate (dx * 2 ^ shift.toNat) 1)
      else .ok (Dbl.roundQ negate dx (2 ^ (-shift).toNat))

/-- `long_true_divide(v, w)`, longobject.c:4607-4861. -/
def trueDivide (a b : Long) : Py Dbl :=
  let negate := a.neg != b.neg
  if b.ds.length = 0 then .error (.zeroDivisionError "division by zero")
  else if a.ds.length = 0 then .ok (Dbl.zeroOf negate)
  else if isSmallForDouble a.ds ∧ isSmallForDouble b.ds then
    .ok (Dbl.roundQ negate (val a.ds) (val b.ds))
  else
    let diff0 : Int := (a.ds.length : Int) - b.ds.length
    if diff0 > ssizeMax / 30 - 1 then .error divOverflow
    else if diff0 < 1 - ssizeMax / 30 then .ok (Dbl.zeroOf negate)
    else
      let diff : Int := diff0 * 30 + bitLength (a.ds.getD (a.ds.length - 1) 0)
        - bitLength (b.ds.getD (b.ds.length - 1) 0)
      if diff > 1024 then .error divOverflow
      else if diff < -1021 - 53 - 1 then .ok (Dbl.zeroOf negate)
      else trueDivideSlow a.ds b.ds negate (max diff (-1021) - 53 - 2)

/-! ## Open statements

Each states the documented rounding. They need a theory of `Dbl.roundQ`: that it returns the
nearest double, and that it is exact on the values these functions build. -/

/-- "Rounds to the nearest double, using the round-half-to-even rule in the case of a tie",
longobject.c:3563-3564, with `OverflowError` exactly when that rounds to infinity. -/
def AsDoubleRounds : Prop :=
  ∀ a : Int, match asDouble (.ofInt a) with
    | .ok d => d = Dbl.roundQ (decide (a < 0)) a.natAbs 1
    | .error _ => Dbl.isInf (Dbl.roundQ (decide (a < 0)) a.natAbs 1) = true

/-- "PyLong/PyLong -> float, with correctly rounded result", longobject.c:4601. -/
def TrueDivideRounds : Prop :=
  ∀ a b : Int, b ≠ 0 → match trueDivide (.ofInt a) (.ofInt b) with
    | .ok d => d = Dbl.roundQ (decide (a < 0) != decide (b < 0)) a.natAbs b.natAbs
    | .error _ => Dbl.isInf
        (Dbl.roundQ (decide (a < 0) != decide (b < 0)) a.natAbs b.natAbs) = true

/-- `int(x)` truncates toward zero, and `float(int(x)) == x` for integral `x`. -/
def FromDoubleRoundTrip : Prop :=
  ∀ d : Dbl, d.bits < 2 ^ 64 → d.isNaN = false → d.isInf = false →
    d.mag % 2 ^ 1074 = 0 → ∃ n, fromDouble d = .ok n ∧ d.mag = n.natAbs * 2 ^ 1074

theorem asDoubleRounds_proven : AsDoubleRounds := by
  intro a
  unfold asDouble
  have hval : val (Long.ofInt a).ds = a.natAbs := val_digitsOf a.natAbs
  have hds : IsDigits (Long.ofInt a).ds := digitsOf_digits a.natAbs
  have hneg : (Long.ofInt a).neg = decide (a < 0) := rfl
  have hcomp : (Long.ofInt a).isCompact = decide (a.natAbs < 2 ^ 30) := Long.isCompact_ofInt a
  by_cases hc : a.natAbs < 2 ^ 30
  · have hct : (Long.ofInt a).isCompact = true := by rw [hcomp]; exact decide_eq_true hc
    simp only [hct, ite_true, hval]
    have hsign : ((Long.ofInt a).neg && !(Long.ofInt a).ds.isEmpty) = decide (a < 0) := by
      rw [hneg]
      by_cases ha : a < 0
      · have hne : (Long.ofInt a).ds ≠ [] := by
          intro hnil
          rw [hnil, val_nil] at hval
          omega
        simp [ha, hne]
      · simp [ha]
    rw [hsign]
  · have hcf : (Long.ofInt a).isCompact = false := by rw [hcomp]; exact decide_eq_false hc
    have hN : 2 ^ 30 ≤ val (Long.ofInt a).ds := by omega
    simp only [hcf, Bool.false_eq_true, ite_false, hneg]
    have hbits : numBits ⟨false, (Long.ofInt a).ds⟩ = bitLength a.natAbs := by
      have := numBits_spec a
      simpa [numBits, Long.ofInt] using this
    have hfeq := FloatProofs.frexp_val_eq (Long.ofInt a).ds hds hN (bitLength a.natAbs) (by rw [hval])
    have hrq := FloatProofs.roundQ_of_frexp_spec (decide (a < 0)) a.natAbs (by omega)
    let x0 :=
      if bitLength a.natAbs ≤ 55 then
        FloatProofs.round4 (a.natAbs * 2 ^ (55 - bitLength a.natAbs))
      else
        FloatProofs.round4
          (if a.natAbs % 2 ^ (bitLength a.natAbs - 55) ≠ 0 then
             a.natAbs / 2 ^ (bitLength a.natAbs - 55) ||| 1
           else a.natAbs / 2 ^ (bitLength a.natAbs - 55))
    have hfx :
        frexpMag (Long.ofInt a).ds =
          if x0 = 2 ^ 55 then (2 ^ 54, bitLength a.natAbs + 1) else (x0, bitLength a.natAbs) := by
      unfold frexpMag frexpBits
      simp only [hbits, show halfEvenCorrection = FloatProofs.halfEvenCorr from rfl]
      dsimp only [FloatProofs.frexp_val_eq] at hfeq
      have hx :
          val (match
              (if bitLength a.natAbs ≤ 55 then
                 let sd := (55 - bitLength a.natAbs) / 30
                 let sb := (55 - bitLength a.natAbs) % 30
                 let p := vLshiftGo sb (Long.ofInt a).ds 0
                 List.replicate sd 0 ++ p.1 ++ [p.2]
               else
                 let sd := (bitLength a.natAbs - 55) / 30
                 let sb := (bitLength a.natAbs - 55) % 30
                 let p := vRshiftGo sb ((Long.ofInt a).ds.drop sd)
                 let sticky := p.2 ≠ 0 ∨ stickyOf ((Long.ofInt a).ds.take sd) 0 ≠ 0
                 match p.1 with
                 | d :: t => (if sticky then d ||| 1 else d) :: t
                 | [] => []) with
              | d :: t => (((d : Int) + FloatProofs.halfEvenCorr (d &&& 7)).toNat) :: t
              | [] => []) = x0 := by
        rw [hval] at hfeq
        exact hfeq
      rw [hx]
    have hrq' :
        ((if x0 = 2 ^ 55 then (2 ^ 54, bitLength a.natAbs + 1) else (x0, bitLength a.natAbs)).2 > 1024 →
          Dbl.isInf (Dbl.roundQ (decide (a < 0)) a.natAbs 1) = true) ∧
        ((if x0 = 2 ^ 55 then (2 ^ 54, bitLength a.natAbs + 1) else (x0, bitLength a.natAbs)).2 ≤ 1024 →
          Dbl.roundQ (decide (a < 0))
            ((if x0 = 2 ^ 55 then (2 ^ 54, bitLength a.natAbs + 1) else (x0, bitLength a.natAbs)).1 *
              2 ^ (if x0 = 2 ^ 55 then (2 ^ 54, bitLength a.natAbs + 1) else (x0, bitLength a.natAbs)).2)
            (2 ^ 55) = Dbl.roundQ (decide (a < 0)) a.natAbs 1) := by
      by_cases h55 : bitLength a.natAbs ≤ 55
      · simpa [x0, h55] using hrq
      · simpa [x0, h55] using hrq
    rw [hfx]
    by_cases hgt :
        (if x0 = 2 ^ 55 then (2 ^ 54, bitLength a.natAbs + 1) else (x0, bitLength a.natAbs)).2 > 1024
    · rw [ite_eq_left hgt]
      exact hrq'.1 hgt
    · rw [ite_eq_right hgt]
      exact hrq'.2 (Nat.le_of_not_gt hgt)

theorem fromDoubleRoundTrip_proven : FromDoubleRoundTrip := by
  intro d _ hnan hinf hmod
  refine ⟨if d.sign then -((d.mag >>> 1074 : Nat) : Int) else (d.mag >>> 1074 : Nat), ?_, ?_⟩
  · unfold fromDouble
    simp only [hnan, hinf, Bool.not_false, Bool.true_and, Bool.false_eq_true, ite_false]
    split <;> rfl
  · exact FloatProofs.fromDouble_mag_eq d hmod

private theorem roundQ_self (n : Nat) (hn : n ≠ 0) :
    Dbl.roundQ false n n = Dbl.roundQ false 1 1 := by
  have hpos : 0 < n := Nat.pos_of_ne_zero hn
  unfold Dbl.roundQ
  simp only [show (n == 0) = false by simp [hn], show ((1 : Nat) == 0) = false by decide,
    Bool.false_eq_true, ↓reduceIte, Int.sub_self, show max ((0 : Int) - 53) (-1074) = -53 by decide,
    show ¬ ((-53 : Int) ≥ 0) by decide, show (-(-53 : Int)).toNat = 53 by decide]
  have hshift : ∀ k, (n <<< k) / n = 2 ^ k ∧ (n <<< k) % n = 0 := by
    intro k
    rw [Nat.shiftLeft_eq]
    exact ⟨Nat.mul_div_right (2 ^ k) hpos, Nat.mul_mod_right n (2 ^ k)⟩
  have ⟨hd53, _⟩ := hshift 53
  have h1d53 : (1 <<< 53) / 1 = 2 ^ 53 := by decide
  rw [hd53, h1d53]
  simp only [ge_iff_le, Nat.le_refl, ↓reduceIte, show ((-53 : Int) + 1) = -52 by decide,
    show ¬ ((-52 : Int) ≥ 0) by decide, show (-(-52 : Int)).toNat = 52 by decide]
  have ⟨hd52, hm52⟩ := hshift 52
  have h1d52 : (1 <<< 52) / 1 = 2 ^ 52 := by decide
  have h1m52 : (1 <<< 52) % 1 = 0 := by decide
  rw [hd52, hm52, h1d52, h1m52]
  have hupL : (decide (2 * 0 > n) || (2 * 0 == n && 2 ^ 52 % 2 == 1)) = false := by simp [hn]
  have hupR : (decide (2 * 0 > 1) || (2 * 0 == 1 && 2 ^ 52 % 2 == 1)) = false := by decide
  simp only [hupL, hupR]

private theorem trueDivideRounds_aux (M : Nat) (hM : M = maxLongDigits)
    (h : TrueDivideRounds) : False := by
  let V : Nat := 2 ^ (30 * M)
  let ds : List Nat := List.replicate M 0 ++ [1]
  have hM2 : M > 2 := by rw [hM]; decide
  have hdig : IsDigits ds := by
    intro d hd
    dsimp [ds] at hd
    simp only [List.mem_append, List.mem_replicate, List.mem_singleton] at hd
    rcases hd with ⟨_, rfl⟩ | rfl <;> decide
  have hnorm : Normal ds := by
    intro _; simp [ds]
  have hval : val ds = V := by
    have hrep : ∀ k, val (List.replicate k 0 ++ [1]) = 2 ^ (30 * k) := by
      intro k
      induction k with
      | zero => simp [val, digitsValue]
      | succ k ih =>
        rw [List.replicate_succ, List.cons_append]
        change 0 + 2 ^ 30 * val (List.replicate k 0 ++ [1]) = 2 ^ (30 * (k + 1))
        rw [ih, show 30 * (k + 1) = 30 * k + 30 by omega, Nat.pow_add, Nat.zero_add, Nat.mul_comm]
    exact hrep M
  have hof : digitsOf V = ds := by
    rw [← hval]
    exact digitsOf_unique hdig hnorm
  have hlen : ds.length = M + 1 := by simp [ds]
  have hnot_small : isSmallForDouble ds = false := by
    unfold isSmallForDouble mantDigDigits
    rw [hlen]
    simp [show ¬ (M + 1 ≤ 53 / 30) by omega, show ¬ (M + 1 = 53 / 30 + 1) by omega]
  have hlast : ds.getD (ds.length - 1) 0 = 1 := by
    rw [hlen]; simp [ds]
  have hVpos : 0 < V := Nat.pow_pos (by decide)
  have hres := h (V : Int) (V : Int) (by omega)
  have htd : trueDivide (.ofInt (V : Int)) (.ofInt (V : Int)) =
      .error (.overflowError "too many digits in integer") := by
    unfold trueDivide
    have hds_eq : (Long.ofInt (V : Int)).ds = ds := by
      show digitsOf ((V : Int).natAbs) = ds
      rw [Int.natAbs_natCast, hof]
    have hneg_eq : (Long.ofInt (V : Int)).neg = false := by
      show decide ((V : Int) < 0) = false; simp
    have hbl1 : bitLength 1 = 1 := by decide
    have hbne : (false != false) = false := rfl
    simp only [hds_eq, hneg_eq, hbne, hlen, hnot_small, Bool.false_and,
      Bool.false_eq_true, and_self, show ¬ (M + 1 = 0) by omega, ↓reduceIte,
      Int.sub_self, hlast, hbl1,
      show ¬ ((0 : Int) > (ssizeMax : Int) / 30 - 1) by decide,
      show ¬ ((0 : Int) < 1 - (ssizeMax : Int) / 30) by decide,
      Int.zero_mul, Int.zero_add,
      show ¬ ((0 : Int) > 1024) by decide,
      show ¬ ((0 : Int) < -1021 - 53 - 1) by decide]
    unfold trueDivideSlow
    have hsh : max (0 : Int) (-1021) - 53 - 2 = -55 := by decide
    rw [hsh]
    simp only [show (-55 : Int) ≤ 0 by decide, ↓reduceIte,
      show (- (-55 : Int)).toNat = 55 by decide,
      show 55 / 30 = 1 by decide, hlen]
    have hssize_chk : ¬ ((((M + 1 : Nat) : Int) ≥ (ssizeMax : Int) - 1 - ((1 : Nat) : Int))) := by
      have hs : ssizeMax = 2 ^ 63 - 1 := rfl
      have hm : maxLongDigits = (2 ^ 63 - 2) / 30 := rfl
      omega
    rw [ite_eq_right hssize_chk]
    unfold longAlloc
    rw [ite_eq_left (by omega)]
  have hround : Dbl.roundQ (decide ((V : Int) < 0) != decide ((V : Int) < 0))
      (V : Int).natAbs (V : Int).natAbs = Dbl.roundQ false V V := by
    simp
  have hnotinf : Dbl.isInf (Dbl.roundQ false V V) = false := by
    rw [roundQ_self V (Nat.ne_of_gt hVpos)]
    decide +kernel
  rw [htd, hround, hnotinf] at hres
  cases hres

/-- `TrueDivideRounds` is refuted at `a = b = 2 ^ (30 * maxLongDigits)`:
`longAlloc` raises `OverflowError("too many digits in integer")` inside `trueDivideSlow`
whereas `Dbl.roundQ false a a = 1.0` is finite (`isInf = false`). -/
theorem trueDivideRounds_refuted : ¬ TrueDivideRounds :=
  fun h => trueDivideRounds_aux maxLongDigits rfl h

def entriesFloat : List Entry := [
  { id := "longobj-as-double-rounds", pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_AsDouble", "_PyLong_Frexp", "long_float"]
    statement := "float(a) is a rounded to the nearest double, ties to even, and raises OverflowError exactly when that rounds to infinity."
    source := "comment at longobject.c:3563-3564", status := .proven
    prop := ``AsDoubleRounds, thm := some ``asDoubleRounds_proven
    notes := "Proven via Dbl.roundQ and halfEvenCorrection rounding theory in LongFloatOpenProofs.lean." },
  { id := "longobj-true-divide-rounds", pyFile := "Objects/longobject.c", pyFns := ["long_true_divide"]
    statement := "a / b is the correctly rounded quotient, and raises OverflowError exactly when that rounds to infinity."
    source := "comment at longobject.c:4601", status := .refuted
    prop := ``TrueDivideRounds, thm := some ``trueDivideRounds_refuted
    bug := some "longobj-truediv-max-digits-overflow"
    notes := "Refuted at a = b = 2^(30*maxLongDigits) (trueDivideRounds_refuted): longAlloc raises OverflowError('too many digits in integer') whereas Dbl.roundQ false a a = 1.0 is finite." },
  { id := "longobj-from-double", pyFile := "Objects/longobject.c", pyFns := ["PyLong_FromDouble"]
    statement := "int(x) of an integral double x is that integer."
    source := "invariant: round trip", status := .proven
    prop := ``FromDoubleRoundTrip, thm := some ``fromDoubleRoundTrip_proven
    notes := "Proven directly from fromDouble's significand model and LongFloatOpenProofs.fromDouble_mag_eq." }
]

end PyLean.LongObj
