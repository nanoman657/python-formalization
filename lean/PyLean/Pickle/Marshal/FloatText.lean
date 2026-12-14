import PyLean.Pickle.Marshal.Pieces
import PyLean.Pickle.Marshal.FloatRound
import PyLean.Binary64.OpenProps

/-!
# `marshal` floats: the `w_float_str` / `r_float_str` round trip

`MarshalFloatStrRoundtrip` (Pieces.lean) says that the version-1 float code `f`, a one-byte
length and the 17-digit text (marshal.c:371-380, 1127-1143), reads back as the same float.
This file reduces it to two open facts about the float text, and proves the rest:

* `StrtodCorrectlyRounded` (Binary64/OpenProps.lean, row `strtod-correctly-rounded`): `_Py_dg_strtod`
  rounds the decimal value it reads to the nearest double.
* `FormatTextAccurate17` (below): `PyOS_double_to_string(x, 'g', 17)` writes a finite `x` as text that
  `strtodParse` reads in full, with the sign of `x`, whose decimal value is within
  `|x| / (2 * 10^16)` of `|x|`, in at most 255 ASCII bytes.

The bound is the 17-digit rounding error: the 17th digit is a unit `10^e` with `0.5 * 10^e`
the largest error, and the value's leading 17 digits are at least `10^16 * 10^e`. A finite
check over the decades `10^k` (the only places the bound is tight) found no binary64 violating
it.
-/

namespace PyLean.Pickle.Marshal.FloatText

open PyLean.Pickle.Marshal
open PyLean.Pickle.Marshal.FloatRound
open PyLean.Binary64 PyLean.Binary64.F64

/-- Open: the 17-digit text that `w_float_str` writes. For every finite `x`,
`PyOS_double_to_string(x, 'g', 17, 0)` (mode 2 of `_Py_dg_dtoa`, correctly rounded to 17
significant digits, dtoa.c) succeeds; its text is 1 to 255 ASCII bytes; `strtodParse` reads
all of it, sign included, to a parse `p` whose unsigned decimal value is within
`|x| / (2 * 10^16)` of `|x|`. Here `parsedValue` is the unsigned value of the digits, so the
sign enters only through `p.sign`. -/
def FormatTextAccurate17 : Prop :=
  ∀ x : Binary64.F64, x.isFinite = true →
    ∃ (ps : List Binary64.Piece) (kk : Binary64.DtsType),
      Binary64.PyOS_double_to_string x 103 17 {} = some (ps, kk) ∧
      0 < (Binary64.render ps).length ∧ (Binary64.render ps).length < 256 ∧
      (∀ c ∈ Binary64.render ps, c < 128) ∧
      ∃ p : Binary64.Parsed,
        Binary64.strtodParse (Binary64.render ps ++ [0]) 0 = some p ∧
        p.se = (Binary64.render ps).length ∧ p.sign = x.sign ∧
        Rat.abs (Binary64.parsedValue (Binary64.render ps ++ [0]) p - Rat.abs x.toRat)
          ≤ Rat.abs x.toRat * (1 / (2 * 10 ^ 16))

/-! ## Small facts about `F64` -/

theorem zero_neg_eq : (F64.zero false).neg = F64.zero true := by
  decide +kernel

theorem zero_ite (b : Bool) :
    (if b then (F64.zero false).neg else F64.zero false) = F64.zero b := by
  cases b
  · simp
  · simp [zero_neg_eq]

theorem abs_isFinite' {x : F64} (h : x.isFinite = true) : x.abs.isFinite = true := by
  unfold F64.abs
  split
  · rw [neg_isFinite]; exact h
  · exact h

theorem abs_nonneg' (q : Rat) : 0 ≤ Rat.abs q := by
  rw [abs_eq_ite]
  split <;> grind

theorem abs_abs' (q : Rat) : Rat.abs (Rat.abs q) = Rat.abs q := by
  rw [abs_eq_ite (Rat.abs q), if_neg (Rat.not_lt.2 (abs_nonneg' q))]

theorem abs_toRat' {x : F64} (h : x.isFinite = true) :
    x.abs.toRat = Rat.abs x.toRat := by
  unfold F64.abs
  split
  · rename_i hs
    have hnn : (0 : Rat) ≤ (x.mant : Rat) * pw x.lsbExp :=
      Rat.mul_nonneg Rat.natCast_nonneg (Rat.le_of_lt (pw_pos _))
    have h0 : x.toRat ≤ 0 := by
      rw [toRat_of_finite h, if_pos hs]
      grind
    rw [toRat_neg, abs_eq_ite]
    split <;> grind
  · rename_i hs
    have h0 : 0 ≤ x.toRat := by
      rw [toRat_of_finite h, if_neg (by simpa using hs)]
      have hn : (0 : Rat) ≤ (x.mant : Rat) := Rat.natCast_nonneg
      exact Rat.mul_nonneg hn (Rat.le_of_lt (pw_pos _))
    rw [abs_eq_ite, if_neg (Rat.not_lt.2 h0)]

/-! ## The text as a `PyOS_string_to_double` input -/

theorem at_append_len (t : List Nat) : Binary64.at_ (t ++ [0]) t.length = 0 := by
  unfold Binary64.at_
  simp

/-- `PyOS_string_to_double(t, NULL, NULL)` on the text `t` followed by its `NUL` (the buffer
`r_float_str` builds): when `strtodParse` reads all of `t` (`p.se = t.length`), the result is
the value `_Py_dg_strtod` gives, with no overflow check (`overflow_exception` is `NULL`).
Uses `StrtodCorrectlyRounded` for the value. -/
theorem stringToDouble_text (hS : Binary64.StrtodCorrectlyRounded) {t : List Nat}
    {p : Binary64.Parsed} (ht0 : 0 < t.length)
    (hp : Binary64.strtodParse (t ++ [0]) 0 = some p) (hse : p.se = t.length) :
    Binary64.PyOS_string_to_double (t ++ [0]) 0 false none =
      some (.ok (if p.sign then (F64.ofRat (Binary64.parsedValue (t ++ [0]) p)).neg
        else F64.ofRat (Binary64.parsedValue (t ++ [0]) p)), t.length) := by
  have hcv := hS (t ++ [0]) 0 p hp
  obtain ⟨r, b, hab⟩ : ∃ r b, Binary64.strtodAbs (t ++ [0]) p = some (r, b) := by
    cases h : Binary64.strtodAbs (t ++ [0]) p with
    | none => rw [h] at hcv; simp at hcv
    | some rb => exact ⟨rb.1, rb.2, rfl⟩
  have hr : r = F64.ofRat (Binary64.parsedValue (t ++ [0]) p) := by
    rw [hab] at hcv
    simpa using hcv
  have hds : Binary64._Py_dg_strtod (t ++ [0]) 0 =
      some ((if p.sign then r.neg else r), p.se, b) := by
    unfold Binary64._Py_dg_strtod
    rw [hp]
    simp [Binary64.strtodValue, hab]
  have hne : t.length ≠ 0 := by omega
  unfold Binary64.PyOS_string_to_double Binary64._PyOS_ascii_strtod
  rw [hds]
  simp [hse, hne, at_append_len, hr]

/-! ## The value -/

/-- The close-value step: a finite `x` and a decimal value `pv` within the 17-digit bound of
`|x|` give back `x` once the sign is applied. Zero is handled apart, as its decimal value is
`0`. -/
theorem value_of_close {x : F64} (hx : x.isFinite = true) {b : Bool} (hb : b = x.sign)
    {pv : Rat} (hd : Rat.abs (pv - Rat.abs x.toRat) ≤ Rat.abs x.toRat * (1 / (2 * 10 ^ 16))) :
    (if b then (F64.ofRat pv).neg else F64.ofRat pv) = x := by
  subst hb
  by_cases hz : x.isZero = true
  · have hx0 : x = F64.zero x.sign := by
      obtain ⟨hb0, hf0⟩ := (isZero_eq x).1 hz
      obtain ⟨hb1, hf1⟩ := (isZero_eq (F64.zero x.sign)).1 (zero_isZero _)
      exact eq_of_fields (zero_sign _).symm (hb0.trans hb1.symm) (hf0.trans hf1.symm)
    have ht : x.toRat = 0 := toRat_of_isZero hz
    have hab0 : Rat.abs (0 : Rat) = 0 := by
      rw [abs_eq_ite]
      split <;> grind
    have hpv : pv = 0 := by
      rw [ht, hab0] at hd
      have h1 : pv - 0 = 0 := abs_le_zero (by grind)
      grind
    rw [hpv, ofRat_zero, zero_ite]
    exact hx0.symm
  · have hz' : x.isZero = false := by simpa using hz
    have hne : x.toRat ≠ 0 := by
      intro h0
      have hxz := toRat_inj hx (zero_isFinite false) hz' (h0.trans (zero_toRat false).symm)
      subst hxz
      simp [zero_isZero] at hz'
    have hxa := abs_isFinite' hx
    have hta := abs_toRat' hx
    have hne' : x.abs.toRat ≠ 0 := by
      rw [hta]
      intro h0
      apply hne
      have : Rat.abs x.toRat ≤ 0 := by grind
      exact abs_le_zero this
    have hd' : Rat.abs (pv - x.abs.toRat) ≤ Rat.abs x.abs.toRat * (1 / (2 * 10 ^ 16)) := by
      rw [hta, abs_abs']; exact hd
    have hA := ofRat_eq_of_close hxa hne' hd'
    rw [hA]
    cases hs : x.sign
    · simp [F64.abs, hs]
    · simp [F64.abs, hs, neg_neg]

/-! ## Writing a version-1 float -/

theorem wRef_v1 (cfg : WCfg) (h : Heap) (a : Nat) :
    (wRef cfg h false 1 (.ref a)).run
      { table := if (1 : Int) ≥ 3 then some [] else none } =
      .ok (some 0, { table := if (1 : Int) ≥ 3 then some [] else none }) := by
  have hv : ¬ ((1 : Int) ≥ 3) := by decide
  simp only [hv, ite_false]
  unfold wRef
  rfl

theorem wComplexObject_float (cfg : WCfg) (h : Heap) (a : Nat) (x : F64)
    (hx : h.get a = .float x) (version : Int) (hv : ¬ version > 1) (allowCode : Bool)
    (fuel d c : Nat) (sh : Bool) (L : List Nat) (hw : Writes (wFloatStr x) L) :
    Writes (wComplexObject cfg h version allowCode (fuel + 1) d c sh (.ref a) 0) (102 :: L) := by
  rw [wComplexObject]
  simp only [hx]
  rw [if_neg hv]
  have := (wByte_writes (102 + 0)).seq hw
  exact this.congr (by simp)

/-- `marshal.dumps` of a float object at version 1: `TYPE_FLOAT`, then `w_float_str`
(marshal.c:500-776 with `version <= 1`). -/
theorem dumps_float (cfg : WCfg) (h : Heap) (a : Nat) (x : F64)
    (hx : h.get a = .float x) (ps : List Binary64.Piece) (kk : Binary64.DtsType)
    (hp : Binary64.PyOS_double_to_string x 103 17 {} = some (ps, kk))
    (hb : ∀ c ∈ Binary64.render ps, c < 256) (hst : 1 ≤ cfg.stack) :
    dumpsCore cfg h (.ref a) 1 false =
      .ok (102 :: ((Binary64.render ps).length % 256 :: Binary64.render ps)) := by
  have hc : ¬ (0 + 1 > cfg.stack) := by omega
  have hd : ¬ (0 + 1 > maxDepth) := by simp [maxDepth]
  have hw := wComplexObject_float cfg h a x hx 1 (by decide) false
    (3 * cfg.stack + 4) (0 + 1) (0 + 1) false _ (wFloatStr_writes x ps kk hp hb)
  unfold dumpsCore dumpsFuel
  rw [show 3 * cfg.stack + 6 = (3 * cfg.stack + 4) + 1 + 1 by omega]
  rw [wObject]
  simp only [StateT.run_bind, hc, hd, ite_false]
  rw [wRef_v1]
  simp only [bind, Except.bind]
  have hw' := hw { table := if (1 : Int) ≥ 3 then some [] else none }
  rw [hw']
  simp

/-! ## Reading a version-1 float -/

theorem rObject_float (cfg : Cfg) (fuel depth : Nat) (hd : depth + 1 ≤ maxDepth) (x : F64)
    (b : List Nat) (p : Nat) (hb : b.length < 256)
    (hp : Binary64.PyOS_string_to_double (b ++ [0]) 0 false none = some (.ok x, p))
    (s : RSt) (rest : List Nat) (hs : s.data.drop s.pos = 102 :: ((b.length :: b) ++ rest)) :
    (rObject cfg (fuel + 1) depth).run s = .ok (some (.ref s.heap.length),
      { s with pos := s.pos + (102 :: (b.length :: b)).length,
               heap := s.heap ++ [Obj.float x] }) := by
  have hdep : ¬ (depth + 1 > maxDepth) := by omega
  have hrd := rFloatStr_reads b x p hb hp
  rw [rObject]
  simp only [StateT.run_bind]
  rw [rCode_run s _ _ hs (by omega)]
  simp only [hdep, ite_false]
  simp only [bind, Except.bind, Nat.reduceAdd, Nat.reduceMod]
  have hs' := drop_succ_of s _ _ hs
  have := Reads.run_bind hrd
    (fun y => StateT.bind (alloc (Obj.float y)) fun v => some <$> rRefIf (decide (102 ≥ 128)) v)
    { s with pos := s.pos + 1 } rest hs'
  erw [this, alloc_ref_run]
  simp [Nat.add_assoc]
  try omega

theorem loads_float (cfg : Cfg) (x : F64) (b : List Nat) (hb : b.length < 256) (p : Nat)
    (hp : Binary64.PyOS_string_to_double (b ++ [0]) 0 false none = some (.ok x, p)) :
    loadsCore cfg (102 :: (b.length :: b)) = .ok (.ref 0, [Obj.float x]) := by
  have hL : loadsFuel (102 :: (b.length :: b)) = (4 * (102 :: (b.length :: b)).length + 7) + 1 := by
    unfold loadsFuel
    omega
  have := rObject_float cfg (4 * (102 :: (b.length :: b)).length + 7) 0 (by simp [maxDepth])
    x b p hb hp { data := 102 :: (b.length :: b) } [] (by simp)
  unfold loadsCore readObjectCore
  rw [hL]
  simp only [StateT.run_bind]
  rw [this]
  rfl

/-! ## The round trip -/

/-- `MarshalFloatStrRoundtrip` (Pieces.lean), reduced to `StrtodCorrectlyRounded` and
`FormatTextAccurate17`. Both are open, so this is a conditional result. -/
theorem marshalFloatStrRoundtrip_of (hS : Binary64.StrtodCorrectlyRounded)
    (hF : FormatTextAccurate17) : MarshalFloatStrRoundtrip := by
  intro wcfg cfg x hx hst
  obtain ⟨ps, kk, hp, hl0, hlt, hascii, p, hparse, hse, hsign, hbound⟩ := hF x hx
  have hb : ∀ c ∈ Binary64.render ps, c < 256 := fun c hc => by
    have := hascii c hc
    omega
  have hd := dumps_float wcfg [Obj.float x] 0 x (by simp [Heap.get]) ps kk hp hb hst
  rw [Nat.mod_eq_of_lt hlt] at hd
  refine ⟨_, hd, ?_⟩
  have hpsd := stringToDouble_text hS hl0 hparse hse
  rw [value_of_close hx hsign hbound] at hpsd
  exact loads_float cfg x (Binary64.render ps) hlt _ hpsd

end PyLean.Pickle.Marshal.FloatText
