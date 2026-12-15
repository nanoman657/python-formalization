import PyLean.Pickle.Marshal.FloatLayout

/-!
# `marshal-format-text-accurate17`, reduced to the digits of `_Py_dg_dtoa`

`FormatTextAccurate17` (FloatText.lean) follows from one statement about the digits that mode 2 of
`_Py_dg_dtoa` returns for 17 digits (`Dtoa17Digits`): they are decimal digits, at most 17, the first
is not `0`, the decimal point position is in `[-330, 330]`, the sign is the sign of `x`, and their
value is within `|x| / (2 * 10^16)` of `|x|`. Everything after the digits is proven here:
`format_float_short`'s text in each of its five shapes (FloatLayout.lean), its length and
characters, and `strtodParse` reading it back as exactly the value of the digits.
-/

namespace PyLean.Pickle.Marshal.FloatLayout

open PyLean PyLean.Binary64 PyLean.Binary64.F64

/-- What the layout needs from mode 2 of `_Py_dg_dtoa`, for a finite nonzero `x` (open). -/
def Dtoa17Digits : Prop :=
  ∀ x : F64, x.isFinite = true → x.isZero = false →
    ∃ out : DtoaOut, _Py_dg_dtoa x 2 17 = some out ∧ out.sign = x.sign ∧
      (∀ c ∈ out.digits, isDigit c = true) ∧ out.digits ≠ [] ∧ out.digits.length ≤ 17 ∧
      out.digits.headD 0 ≠ 48 ∧ -330 ≤ out.decpt ∧ out.decpt ≤ 330 ∧
      Rat.abs (Binary64.digitsValue out - Rat.abs x.toRat) ≤ Rat.abs x.toRat * (1 / (2 * 10 ^ 16))

set_option maxRecDepth 100000 in
theorem fmtExp_props : ∀ E : Fin 801,
    (fmtExp ((E.val : Int) - 400)).length ≤ 4 ∧ ∀ c ∈ fmtExp ((E.val : Int) - 400), c < 128 := by
  decide +kernel

theorem fmtExp_props' (E : Int) (h1 : -400 ≤ E) (h2 : E ≤ 400) :
    (fmtExp E).length ≤ 4 ∧ ∀ c ∈ fmtExp E, c < 128 := by
  have := fmtExp_props ⟨(E + 400).toNat, by omega⟩
  have e : (((E + 400).toNat : Nat) : Int) - 400 = E := by omega
  simp only [Fin.val_mk] at this
  rw [e] at this
  exact this

theorem expAt_fmt' (E : Int) (h1 : -400 ≤ E) (h2 : E ≤ 400) :
    expAt ((101 :: fmtExp E) ++ [0]) 0 = (E, 1 + (fmtExp E).length) := by
  have := expAt_fmt ⟨(E + 400).toNat, by omega⟩
  have e : (((E + 400).toNat : Nat) : Int) - 400 = E := by omega
  simp only [Fin.val_mk] at this
  rw [e] at this
  exact this

theorem PyOS_eq (x : F64) :
    PyOS_double_to_string x 103 17 {} = format_float_short x 103 2 17 {} false := by
  simp [PyOS_double_to_string]


theorem digit_lt (x : Nat) (h : isDigit x = true) : x < 128 := by
  simp only [isDigit, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

theorem sgnP_len (b : Bool) : (sgnP b).length ≤ 1 := by cases b <;> simp [sgnP]

theorem sgnP_lt (b : Bool) : ∀ x ∈ sgnP b, x < 128 := by cases b <;> simp [sgnP]

/-- The conclusion for one shape of text. -/
def Goal (x : F64) (out : DtoaOut) : Prop :=
  ∃ ps, PyOS_double_to_string x 103 17 {} = some (ps, .finite) ∧
    ∃ T : List Nat, render ps = T ∧ 0 < T.length ∧ T.length < 256 ∧ (∀ c ∈ T, c < 128) ∧
      ∃ p, strtodParse (T ++ [0]) 0 = some p ∧ p.sign = out.sign ∧ p.se = T.length ∧
        parsedValue (T ++ [0]) p = Binary64.digitsValue out

theorem case_exp (x : F64) (out : DtoaOut) (h : _Py_dg_dtoa x 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ y ∈ D', isDigit y = true) (hlen : D'.length + 1 ≤ 17)
    (hc0 : c ≠ 48) (hlo : -330 ≤ out.decpt) (hhi : out.decpt ≤ 330)
    (hex : out.decpt ≤ -4 ∨ 17 < out.decpt) : Goal x out := by
  obtain ⟨ps, hps, hr⟩ := fmt_exp x out h c D' hD' hc hDd hex
  refine ⟨ps, by rw [PyOS_eq]; exact hps, ?_⟩
  have hE1 : -400 ≤ out.decpt - 1 := by omega
  have hE2 : out.decpt - 1 ≤ 400 := by omega
  obtain ⟨hf1, hf2⟩ := fmtExp_props' _ hE1 hE2
  have hY : isDigit (((101 :: fmtExp (out.decpt - 1)) ++ [0]).headD 0) = false := by simp [isDigit]
  have hex' := expAt_fmt' _ hE1 hE2
  by_cases hD0 : D' = []
  · subst hD0
    refine ⟨_, hr, by simp <;> omega, ?_, ?_, ?_⟩
    · simp only [ite_true, List.nil_append, List.length_append, List.length_cons]
      have := sgnP_len out.sign
      omega
    · intro y hy
      simp only [ite_true, List.nil_append, List.mem_append, List.mem_cons] at hy
      rcases hy with hy | rfl | rfl | hy
      · exact sgnP_lt _ y hy
      · exact digit_lt _ hc
      · decide
      · exact hf2 y hy
    · obtain ⟨p, hp1, hp2, hp3, hp4⟩ := parse_Int out.sign [c] ((101 :: fmtExp (out.decpt - 1)) ++ [0])
        (by simp) (by simpa using hc0) (by simpa using hc) hY (by simp) (by simp [MAX_DIGITS])
      have hT : sgnP out.sign ++ c :: ((if ([] : List Nat) = [] then [] else 46 :: []) ++
          101 :: fmtExp (out.decpt - 1)) ++ [0] =
          sgnP out.sign ++ ([c] ++ ((101 :: fmtExp (out.decpt - 1)) ++ [0])) := by simp
      rw [hT]
      refine ⟨p, hp1, ?_, ?_, ?_⟩
      · rw [hp2]
      · rw [hp3, hex']
        simp only [ite_true, List.nil_append, List.length_append, List.length_cons, List.length_nil]
        omega
      · rw [hp4, hex', digitsValue_eq, hD']
        apply dvalue_congr rfl
        simp
  · have hne : (if D' = [] then [] else 46 :: D') = 46 :: D' := by simp [hD0]
    rw [hne] at hr
    refine ⟨_, hr, by simp <;> omega, ?_, ?_, ?_⟩
    · simp only [List.length_append, List.length_cons]
      have := sgnP_len out.sign
      omega
    · intro y hy
      simp only [List.mem_append, List.mem_cons] at hy
      rcases hy with hy | rfl | (rfl | hy) | (rfl | hy)
      · exact sgnP_lt _ y hy
      · exact digit_lt _ hc
      · decide
      · exact digit_lt _ (hDd y hy)
      · decide
      · exact hf2 y hy
    · obtain ⟨p, hp1, hp2, hp3, hp4⟩ := parse_AdotB out.sign [c] D' ((101 :: fmtExp (out.decpt - 1)) ++ [0])
        (by simp) (by simpa using hc0) (by simpa using hc) hDd hY (by simp [MAX_DIGITS]; omega)
      have hT : sgnP out.sign ++ c :: (46 :: D' ++ 101 :: fmtExp (out.decpt - 1)) ++ [0] =
          sgnP out.sign ++ ([c] ++ (46 :: (D' ++ ((101 :: fmtExp (out.decpt - 1)) ++ [0])))) := by simp
      rw [hT]
      refine ⟨p, hp1, ?_, ?_, ?_⟩
      · rw [hp2]
      · rw [hp3, hex']
        simp only [List.length_append, List.length_cons, List.length_nil]
        omega
      · rw [hp4, hex', digitsValue_eq, hD']
        apply dvalue_congr
        · simp
        · simp only [List.length_cons, List.length_append, List.length_nil]
          push_cast
          omega


theorem expAt_nil' : expAt [0] 0 = (0, 0) := expAt_nil

theorem case_a (x : F64) (out : DtoaOut) (h : _Py_dg_dtoa x 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ y ∈ D', isDigit y = true) (hlen : D'.length + 1 ≤ 17)
    (hc0 : c ≠ 48) (hex : ¬ (out.decpt ≤ -4 ∨ 17 < out.decpt)) (h0 : out.decpt ≤ 0) :
    Goal x out := by
  obtain ⟨ps, hps, hr⟩ := fmt_a x out h c D' hD' hc hDd hex h0
  refine ⟨ps, by rw [PyOS_eq]; exact hps, ?_⟩
  have hm : (-out.decpt).toNat ≤ 3 := by omega
  have hall : ∀ y ∈ c :: D', isDigit y = true := by
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with rfl | hy
    · exact hc
    · exact hDd y hy
  refine ⟨_, hr, by simp only [List.length_append, List.length_cons, List.length_replicate, List.length_nil]; omega, ?_, ?_, ?_⟩
  · simp only [List.length_append, List.length_cons, List.length_replicate, List.length_nil]
    have := sgnP_len out.sign
    omega
  · intro y hy
    simp only [List.mem_append, List.mem_cons, List.mem_replicate, List.not_mem_nil, or_false] at hy
    rcases hy with hy | rfl | rfl | ⟨_, rfl⟩ | rfl | hy
    · exact sgnP_lt _ y hy
    · decide
    · decide
    · decide
    · exact digit_lt _ hc
    · exact digit_lt _ (hDd y hy)
  · obtain ⟨p, hp1, hp2, hp3, hp4⟩ := parse_ZeroDot out.sign (-out.decpt).toNat (c :: D') [0]
      (by simp) (by simpa using hc0) hall (by simp [isDigit]) (by simp [MAX_DIGITS]; omega)
    have hT : sgnP out.sign ++ ([48] ++ (46 :: (List.replicate (-out.decpt).toNat 48 ++ c :: D'))) ++ [0] =
        sgnP out.sign ++ ([48] ++ (46 :: (List.replicate (-out.decpt).toNat 48 ++ ((c :: D') ++ [0])))) := by
      simp
    rw [hT]
    refine ⟨p, hp1, hp2, ?_, ?_⟩
    · rw [hp3, expAt_nil']
      simp only [List.length_append, List.length_cons, List.length_replicate, List.length_nil]
      omega
    · rw [hp4, expAt_nil', digitsValue_eq, hD']
      apply dvalue_congr rfl
      simp only [List.length_cons]
      omega

theorem case_b (x : F64) (out : DtoaOut) (h : _Py_dg_dtoa x 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ y ∈ D', isDigit y = true) (hlen : D'.length + 1 ≤ 17)
    (hc0 : c ≠ 48) (hex : ¬ (out.decpt ≤ -4 ∨ 17 < out.decpt)) (h0 : 0 < out.decpt)
    (h1 : out.decpt < (D'.length : Int) + 1) : Goal x out := by
  obtain ⟨ps, hps, hr⟩ := fmt_b x out h c D' hD' hc hDd hex h0 h1
  refine ⟨ps, by rw [PyOS_eq]; exact hps, ?_⟩
  have hall : ∀ y ∈ c :: D', isDigit y = true := by
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with rfl | hy
    · exact hc
    · exact hDd y hy
  have hk1 : 1 ≤ out.decpt.toNat := by omega
  have hk2 : out.decpt.toNat < (c :: D').length := by simp; omega
  have hA : (c :: D').take out.decpt.toNat ≠ [] := by
    intro hh
    have := congrArg List.length hh
    simp at this; omega
  have hB : (c :: D').drop out.decpt.toNat ≠ [] := by
    intro hh
    have := congrArg List.length hh
    simp at this; omega
  refine ⟨_, hr, ?_, ?_, ?_, ?_⟩
  · simp
    omega
  · simp only [List.length_append, List.length_cons, List.length_take, List.length_drop]
    have := sgnP_len out.sign
    simp only [List.length_cons] at hk2 ⊢
    omega
  · intro y hy
    simp only [List.mem_append, List.mem_cons] at hy
    rcases hy with hy | hy | rfl | hy
    · exact sgnP_lt _ y hy
    · exact digit_lt _ (hall y (List.mem_of_mem_take hy))
    · decide
    · exact digit_lt _ (hall y (List.mem_of_mem_drop hy))
  · obtain ⟨p, hp1, hp2, hp3, hp4⟩ := parse_AdotB out.sign ((c :: D').take out.decpt.toNat)
      ((c :: D').drop out.decpt.toNat) [0] hA
      (by
        obtain ⟨k, hk⟩ : ∃ k, out.decpt.toNat = k + 1 := ⟨out.decpt.toNat - 1, by omega⟩
        rw [hk]
        simpa using hc0)
      (fun y hy => hall y (List.mem_of_mem_take hy))
      (fun y hy => hall y (List.mem_of_mem_drop hy)) (by simp [isDigit])
      (by simp [MAX_DIGITS]; omega)
    have hT : sgnP out.sign ++ ((c :: D').take out.decpt.toNat ++ 46 :: (c :: D').drop out.decpt.toNat) ++ [0] =
        sgnP out.sign ++ ((c :: D').take out.decpt.toNat ++ (46 :: ((c :: D').drop out.decpt.toNat ++ [0]))) := by
      simp
    rw [hT]
    refine ⟨p, hp1, hp2, ?_, ?_⟩
    · rw [hp3, expAt_nil']
      simp only [List.length_append, List.length_cons, List.length_take, List.length_drop]
      simp only [List.length_cons] at hk2
      omega
    · rw [hp4, expAt_nil', digitsValue_eq, hD', List.take_append_drop]
      apply dvalue_congr rfl
      simp only [List.length_drop, List.length_cons]
      simp only [List.length_cons] at hk2
      omega

theorem case_c (x : F64) (out : DtoaOut) (h : _Py_dg_dtoa x 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ y ∈ D', isDigit y = true) (hlen : D'.length + 1 ≤ 17)
    (hc0 : c ≠ 48) (hex : ¬ (out.decpt ≤ -4 ∨ 17 < out.decpt))
    (h1 : out.decpt = (D'.length : Int) + 1) : Goal x out := by
  obtain ⟨ps, hps, hr⟩ := fmt_c x out h c D' hD' hc hDd hex h1
  refine ⟨ps, by rw [PyOS_eq]; exact hps, ?_⟩
  have hall : ∀ y ∈ c :: D', isDigit y = true := by
    intro y hy
    simp only [List.mem_cons] at hy
    rcases hy with rfl | hy
    · exact hc
    · exact hDd y hy
  refine ⟨_, hr, by simp only [List.length_append, List.length_cons]; omega, ?_, ?_, ?_⟩
  · simp only [List.length_append, List.length_cons]
    have := sgnP_len out.sign
    omega
  · intro y hy
    simp only [List.mem_append] at hy
    rcases hy with hy | hy
    · exact sgnP_lt _ y hy
    · exact digit_lt _ (hall y hy)
  · obtain ⟨p, hp1, hp2, hp3, hp4⟩ := parse_Int out.sign (c :: D') [0] (by simp)
      (by simpa using hc0) hall (by simp [isDigit]) (by simp) (by simp [MAX_DIGITS]; omega)
    have hT : sgnP out.sign ++ c :: D' ++ [0] = sgnP out.sign ++ ((c :: D') ++ [0]) := by simp
    rw [hT]
    refine ⟨p, hp1, hp2, ?_, ?_⟩
    · rw [hp3, expAt_nil']
      simp
    · rw [hp4, expAt_nil', digitsValue_eq, hD']
      apply dvalue_congr rfl
      simp only [List.length_cons]
      omega

theorem case_d (x : F64) (out : DtoaOut) (h : _Py_dg_dtoa x 2 17 = some out)
    (c : Nat) (D' : List Nat) (hD' : out.digits = c :: D')
    (hc : isDigit c = true) (hDd : ∀ y ∈ D', isDigit y = true) (hlen : D'.length + 1 ≤ 17)
    (hc0 : c ≠ 48) (hex : ¬ (out.decpt ≤ -4 ∨ 17 < out.decpt))
    (h1 : (D'.length : Int) + 1 < out.decpt) : Goal x out := by
  obtain ⟨ps, hps, hr⟩ := fmt_d x out h c D' hD' hc hDd hex h1
  refine ⟨ps, by rw [PyOS_eq]; exact hps, ?_⟩
  have hall : ∀ y ∈ (c :: D') ++ List.replicate (out.decpt - ((D'.length : Int) + 1)).toNat 48,
      isDigit y = true := by
    intro y hy
    simp only [List.mem_append, List.mem_cons, List.mem_replicate] at hy
    rcases hy with (rfl | hy) | ⟨_, rfl⟩
    · exact hc
    · exact hDd y hy
    · decide
  have hk : (out.decpt - ((D'.length : Int) + 1)).toNat ≤ 16 := by omega
  refine ⟨_, hr, by simp only [List.length_append, List.length_cons, List.length_replicate]; omega, ?_, ?_, ?_⟩
  · simp only [List.length_append, List.length_cons, List.length_replicate]
    have := sgnP_len out.sign
    omega
  · intro y hy
    simp only [List.mem_append] at hy
    rcases hy with hy | hy | hy
    · exact sgnP_lt _ y hy
    · exact digit_lt _ (hall y (List.mem_append_left _ hy))
    · exact digit_lt _ (hall y (List.mem_append_right _ hy))
  · obtain ⟨p, hp1, hp2, hp3, hp4⟩ := parse_Int out.sign
      ((c :: D') ++ List.replicate (out.decpt - ((D'.length : Int) + 1)).toNat 48) [0] (by simp)
      (by simpa using hc0) hall (by simp [isDigit]) (by simp)
      (by simp [MAX_DIGITS]; omega)
    have hT : sgnP out.sign ++ ((c :: D') ++ List.replicate (out.decpt - ((D'.length : Int) + 1)).toNat 48) ++ [0] =
        sgnP out.sign ++ (((c :: D') ++ List.replicate (out.decpt - ((D'.length : Int) + 1)).toNat 48) ++ [0]) := by
      simp
    rw [hT]
    refine ⟨p, hp1, hp2, ?_, ?_⟩
    · rw [hp3, expAt_nil']
      simp
    · rw [hp4, expAt_nil', digitsValue_eq, hD']
      have e : natOf ((c :: D') ++ List.replicate (out.decpt - ((D'.length : Int) + 1)).toNat 48) =
          natOf (c :: D') * 10 ^ (out.decpt - ((D'.length : Int) + 1)).toNat := natOf_append_zeros _ _
      rw [e, dvalue_shift]
      apply dvalue_congr rfl
      simp only [List.length_cons]
      omega


theorem zero_text (b : Bool) :
    ∃ (ps : List Piece) (kk : DtsType), PyOS_double_to_string (F64.zero b) 103 17 {} = some (ps, kk) ∧
      0 < (render ps).length ∧ (render ps).length < 256 ∧ (∀ c ∈ render ps, c < 128) ∧
      ∃ p : Parsed, strtodParse (render ps ++ [0]) 0 = some p ∧ p.se = (render ps).length ∧
        p.sign = (F64.zero b).sign ∧
        Rat.abs (parsedValue (render ps ++ [0]) p - Rat.abs (F64.zero b).toRat) ≤
          Rat.abs (F64.zero b).toRat * (1 / (2 * 10 ^ 16)) := by
  cases b
  · refine ⟨[.zeros 0, .chars [48], .chars []], .finite, by decide +kernel, by decide +kernel,
      by decide +kernel, by decide +kernel,
      ⟨{ sign := false, s0 := 1, nd := 0, nd0 := 0, e := 0, se := 1 }, by decide +kernel,
        by decide +kernel, by decide +kernel, by decide +kernel⟩⟩
  · refine ⟨[.chars [45], .zeros 0, .chars [48], .chars []], .finite, by decide +kernel,
      by decide +kernel, by decide +kernel, by decide +kernel,
      ⟨{ sign := true, s0 := 2, nd := 0, nd0 := 0, e := 0, se := 2 }, by decide +kernel,
        by decide +kernel, by decide +kernel, by decide +kernel⟩⟩

/-- The layout half of `marshal-format-text-accurate17`: given the digits, the rest follows. -/
theorem formatTextAccurate17_of (hD : Dtoa17Digits) : PyLean.Pickle.Marshal.FloatText.FormatTextAccurate17 := by
  intro x hx
  by_cases hz : x.isZero = true
  · have hx0 : x = F64.zero x.sign := by
      obtain ⟨hb0, hf0⟩ := (isZero_eq x).1 hz
      obtain ⟨hb1, hf1⟩ := (isZero_eq (F64.zero x.sign)).1 (zero_isZero _)
      exact eq_of_fields (zero_sign _).symm (hb0.trans hb1.symm) (hf0.trans hf1.symm)
    rw [hx0]
    exact zero_text x.sign
  · have hz' : x.isZero = false := by simpa using hz
    obtain ⟨out, hout, hsg, hdig, hne, hlen, hh0, hlo, hhi, hbd⟩ := hD x hx hz'
    obtain ⟨c, D', hD'⟩ : ∃ c D', out.digits = c :: D' := by
      cases hh : out.digits with
      | nil => exact absurd hh hne
      | cons c t => exact ⟨c, t, rfl⟩
    have hc : isDigit c = true := hdig c (by rw [hD']; simp)
    have hDd : ∀ y ∈ D', isDigit y = true := fun y hy => hdig y (by rw [hD']; simp [hy])
    have hlen' : D'.length + 1 ≤ 17 := by rw [hD'] at hlen; simpa using hlen
    have hc0 : c ≠ 48 := by rw [hD'] at hh0; simpa using hh0
    have hG : Goal x out := by
      by_cases hex : out.decpt ≤ -4 ∨ 17 < out.decpt
      · exact case_exp x out hout c D' hD' hc hDd hlen' hc0 hlo hhi hex
      · by_cases h0 : out.decpt ≤ 0
        · exact case_a x out hout c D' hD' hc hDd hlen' hc0 hex h0
        · by_cases h1 : out.decpt < (D'.length : Int) + 1
          · exact case_b x out hout c D' hD' hc hDd hlen' hc0 hex (by omega) h1
          · by_cases h2 : out.decpt = (D'.length : Int) + 1
            · exact case_c x out hout c D' hD' hc hDd hlen' hc0 hex h2
            · exact case_d x out hout c D' hD' hc hDd hlen' hc0 hex (by omega)
    obtain ⟨ps, hps, T, hr, hl0, hl1, hasc, p, hp1, hp2, hp3, hp4⟩ := hG
    refine ⟨ps, .finite, hps, ?_⟩
    rw [hr]
    refine ⟨hl0, hl1, hasc, p, hp1, hp3, ?_, ?_⟩
    · rw [hp2, hsg]
    · rw [hp4]; exact hbd

/-- The version-1 float round trip from the two facts that stay open: `_Py_dg_strtod` rounds
correctly (`strtod-correctly-rounded`) and the digits of mode-2 dtoa (`Dtoa17Digits`). -/
theorem marshalFloatStrRoundtrip_of_digits (hS : Binary64.StrtodCorrectlyRounded)
    (hD : Dtoa17Digits) : MarshalFloatStrRoundtrip :=
  FloatText.marshalFloatStrRoundtrip_of hS (formatTextAccurate17_of hD)

end PyLean.Pickle.Marshal.FloatLayout
