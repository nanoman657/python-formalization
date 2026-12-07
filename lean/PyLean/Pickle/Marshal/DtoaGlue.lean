import PyLean.Pickle.Marshal.DtoaLimbs
import PyLean.Pickle.Marshal.FloatAscii

/-!
# `DtoaDigitsAscii` from the small-integer path

`_Py_dg_dtoa dd 2 17` restated as a chain of small named pieces (no `have` chain), proven equal to it
by `rfl`, so that its cases can be split.
-/

namespace PyLean.Pickle.Marshal
open PyLean PyLean.Binary64

def dU (dd : F64) : F64 :=
  if word0 dd &&& Sign_bit != 0 then setWord0 dd (word0 dd - Sign_bit) else dd

def dFront (u : F64) (be : Int) (bbits : Nat) : F64 × Int × Bool :=
  let i0 : Nat := (word0 u / 2 ^ 20) &&& (Exp_mask / 2 ^ 20)
  if i0 != 0 then
    (mkWords ((word0 u &&& Frac_mask) ||| Exp_1) (word1 u), (i0 : Int) - Bias, false)
  else
    let i : Int := bbits + be + ((Bias : Int) + (P - 1) - 1)
    let x : Nat :=
      if 32 < i then shl32 (word0 u) (64 - i).toNat ||| (word1 u / 2 ^ (i - 32).toNat)
      else shl32 (word1 u) (32 - i).toNat
    let d := F64.ofInt x
    (setWord0 d (word0 d + 2 ^ 32 - 31 * Exp_msk1), i - ((Bias : Int) + (P - 1) - 1 + 1), true)

def dK (u d2' : F64) (i1 : Int) : Int × Bool :=
  let ds := F64.add
    (F64.add (F64.mul (F64.sub d2' (F64.ofBits 0x3ff8000000000000))
        (F64.ofRat (mkRat 289529654602168 (10 ^ 15))))
      (F64.ofRat (mkRat 1760912590558 (10 ^ 13))))
    (F64.mul (F64.ofInt i1) (F64.ofRat (mkRat 301029995663981 (10 ^ 15))))
  let k0 := ds.truncInt
  let k1 := if F64.lt ds d0 && F64.ne ds (F64.ofInt k0) then k0 - 1 else k0
  if 0 ≤ k1 && k1 ≤ Ten_pmax then
    (if F64.lt u (tens k1.toNat) then k1 - 1 else k1, false)
  else (k1, true)

def dSplit (bbits : Nat) (i1 k : Int) : Int × Int × Nat × Nat :=
  let j : Int := (bbits : Int) - i1 - 1
  let (b2a, s2a) : Int × Int := if 0 ≤ j then (0, j) else (-j, 0)
  if 0 ≤ k then (b2a, s2a + k, 0, k.toNat) else (b2a - k, s2a, (-k).toNat, 0)

theorem dSplit_s2_nonneg (bbits : Nat) (i1 k : Int) : 0 ≤ (dSplit bbits i1 k).2.1 := by
  unfold dSplit
  dsimp only
  split <;> split <;> simp <;> omega

def dTail (sign : Bool) (u : F64) (b : Bigint) (be : Int) (bbits : Nat) (denorm : Bool) (k : Int)
    (kc : Bool) (b2 s2 : Int) (b5 s5 : Nat) : Option DtoaOut :=
  let finish (r : List Nat × Int) : Option DtoaOut :=
    some { digits := r.1.reverse, decpt := r.2 + 1, sign }
  let bigPath (u' : F64) : Option DtoaOut :=
    if 0 ≤ be && k ≤ Int_max then
      let ds' := tens k.toNat
      if (17 : Int) < 0 && (17 : Int) ≤ 0 then
        if (17 : Int) < 0 || F64.le u' (F64.mul (F64.ofInt 5) ds') then
          finish ([], -1 - 17)
        else finish ([49], k + 1)
      else finish (smallIntDigits ds' 17 40 1 u' [] k)
    else
      match dtoaBig u' 2 b be bbits denorm kc b2 s2 b5 s5 k 17 17 17 with
      | none => none
      | some r => finish r
  if 0 ≤ (17 : Int) && (17 : Int) ≤ Quick_max then
    match dtoaQuick u k 17 17 17 kc with
    | some r => finish r
    | none => bigPath u
  else bigPath u

def dFull (dd : F64) : Option DtoaOut :=
  if (word0 (dU dd) &&& Exp_mask) == Exp_mask then
    some { digits := if word1 (dU dd) == 0 && (word0 (dU dd) &&& 0xfffff) == 0
                      then [73, 110, 102, 105, 110, 105, 116, 121] else [78, 97, 78]
           decpt := 9999, sign := word0 dd &&& Sign_bit != 0 }
  else if (dU dd).isZero then some { digits := [48], decpt := 1, sign := word0 dd &&& Sign_bit != 0 }
  else
    match d2b (dU dd) with
    | (b, be, bbits) =>
      match dFront (dU dd) be bbits with
      | (d2', i1, denorm) =>
        match dK (dU dd) d2' i1 with
        | (k, kc) =>
          match dSplit bbits i1 k with
          | (b2, s2, b5, s5) =>
            dTail (word0 dd &&& Sign_bit != 0) (dU dd) b be bbits denorm k kc b2 s2 b5 s5

theorem dFull_eq (dd : F64) : _Py_dg_dtoa dd 2 17 = dFull dd := rfl

def dBeK (dd : F64) : Int × Int :=
  match d2b (dU dd) with
  | (_, be, bbits) =>
    match dFront (dU dd) be bbits with
    | (d2', i1, _) =>
      match dK (dU dd) d2' i1 with
      | (k, _) => (be, k)

/-- The small-integer path (dtoa.c:2501) is taken: `dd` is finite and nonzero, `be >= 0` and
`k <= Int_max`. -/
def smallPath (dd : F64) : Prop :=
  (word0 (dU dd) &&& Exp_mask) ≠ Exp_mask ∧ (dU dd).isZero = false ∧
    0 ≤ (dBeK dd).1 ∧ (dBeK dd).2 ≤ Int_max

/-- **Open: the small-integer path of `_Py_dg_dtoa dd 2 17` gives ASCII digits.** -/
def SmallIntPathAscii : Prop :=
  ∀ (dd : F64) (out : DtoaOut), smallPath dd → _Py_dg_dtoa dd 2 17 = some out →
    ∀ c ∈ out.digits, c < 128

theorem asc_inf_nan (b : Bool) :
    ∀ c ∈ (if b = true then [73, 110, 102, 105, 110, 105, 116, 121] else [78, 97, 78]), c < 128 := by
  cases b <;> decide

theorem dtoaDigitsAscii_of (hS : SmallIntPathAscii) : DtoaDigitsAscii := by
  intro dd out h
  have h0 := h
  rw [dFull_eq] at h
  unfold dFull at h
  by_cases hsp : ((word0 (dU dd) &&& Exp_mask) == Exp_mask) = true
  · rw [if_pos hsp] at h
    obtain rfl := Option.some.inj h
    exact asc_inf_nan _
  rw [if_neg hsp] at h
  by_cases hz : (dU dd).isZero = true
  · rw [if_pos hz] at h
    obtain rfl := Option.some.inj h
    intro c hc
    have hc' : c ∈ ([48] : List Nat) := hc
    have : c = 48 := List.mem_singleton.mp hc'
    omega
  rw [if_neg hz] at h
  rcases hd : d2b (dU dd) with ⟨b, be, bbits⟩
  rcases hf : dFront (dU dd) be bbits with ⟨d2', i1, denorm⟩
  rcases hk : dK (dU dd) d2' i1 with ⟨k, kc⟩
  rw [hd] at h
  dsimp only at h
  rw [hf] at h
  dsimp only at h
  rw [hk] at h
  dsimp only at h
  rcases hsplit : dSplit bbits i1 k with ⟨b2, s2, b5, s5⟩
  rw [hsplit] at h
  dsimp only at h
  have hs2 : 0 ≤ s2 := by
    have := dSplit_s2_nonneg bbits i1 k
    rw [hsplit] at this; exact this
  have hbk : dBeK dd = (be, k) := by simp [dBeK, hd, hf, hk]
  by_cases hbr : 0 ≤ be ∧ k ≤ Int_max
  · refine hS dd out ⟨?_, ?_, ?_, ?_⟩ h0
    · simpa using hsp
    · simpa using hz
    · rw [hbk]; exact hbr.1
    · rw [hbk]; exact hbr.2
  · unfold dTail at h
    rw [if_neg (by decide)] at h
    dsimp only at h
    have hbr' : ¬ ((0 ≤ be && k ≤ Int_max) = true) := by simpa using hbr
    rw [if_neg hbr'] at h
    cases hr : dtoaBig (dU dd) 2 b be bbits denorm kc b2 s2 b5 s5 k 17 17 17 with
    | none => rw [hr] at h; simp at h
    | some r =>
      rw [hr] at h
      have h' := Option.some.inj h
      rw [← h']
      intro c hc
      have hc' : c ∈ r.1.reverse := hc
      rw [List.mem_reverse] at hc'
      have hb0 : Limbs32 b.x := by
        have := limbs32_d2b (dU dd); rw [hd] at this; exact this
      have := dtoaBig_digits_lt (dU dd) 2 b be bbits denorm kc b2 s2 b5 s5 k 17 17 17
        (by decide) (by decide) hb0 hs2 r hr c hc'
      omega

theorem writerFloatStr_of_small (hS : SmallIntPathAscii) : WriterFloatStr :=
  writerFloatStr_of_digits (dtoaDigitsAscii_of hS)

end PyLean.Pickle.Marshal
