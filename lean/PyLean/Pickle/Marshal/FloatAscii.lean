import PyLean.Pickle.Marshal.Pieces

/-!
# `w_float_str`: the formatter's output is ASCII, given dtoa's digit invariant

`w_float_str` (Python/marshal.c:371-380) writes `PyOS_double_to_string(v, 'g', 17, 0, NULL)` as a
short pstring. `WriterFloats` needs every character of that text below 256. Every character
the formatter adds itself is ASCII (sign, `.`, `e`, `0`, the exponent digits, `inf`, `nan`); the
digits come from `_Py_dg_dtoa`. That each of those is a digit character is dtoa's own
correctness: the quotient digit of `quorem`, `trunc(u)` in the quick path, are below 10 only
because of the algorithm's invariants on its arguments. That fact is stated as `DtoaDigitsAscii`
and left open.
-/

namespace PyLean.Pickle.Marshal
open PyLean
open PyLean.Binary64 (F64)


theorem asc_digitChar_lt (n : Nat) : (Nat.digitChar n).toNat < 128 := by
  by_cases h : n < 16
  · have : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9 ∨ n = 10 ∨ n = 11 ∨ n = 12 ∨ n = 13 ∨ n = 14 ∨ n = 15 := by omega
    rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> decide
  · have e : Nat.digitChar n = '*' := by
      simp only [Nat.digitChar]
      simp only [if_neg (show n ≠ 0 by omega), if_neg (show n ≠ 1 by omega), if_neg (show n ≠ 2 by omega), if_neg (show n ≠ 3 by omega), if_neg (show n ≠ 4 by omega), if_neg (show n ≠ 5 by omega), if_neg (show n ≠ 6 by omega), if_neg (show n ≠ 7 by omega), if_neg (show n ≠ 8 by omega), if_neg (show n ≠ 9 by omega), if_neg (show n ≠ 10 by omega), if_neg (show n ≠ 11 by omega), if_neg (show n ≠ 12 by omega), if_neg (show n ≠ 13 by omega), if_neg (show n ≠ 14 by omega), if_neg (show n ≠ 15 by omega)]
    rw [e]; decide

theorem asc_toDigitsCore_lt : ∀ (fuel n : Nat) (ds : List Char), (∀ c ∈ ds, c.toNat < 128) →
    ∀ c ∈ Nat.toDigitsCore 10 fuel n ds, c.toNat < 128 := by
  intro fuel
  induction fuel with
  | zero => intro n ds h c hc; simpa [Nat.toDigitsCore] using h c hc
  | succ f ih =>
    intro n ds h c hc
    simp only [Nat.toDigitsCore] at hc
    by_cases hq : n / 10 = 0
    · simp only [hq, ite_true, List.mem_cons] at hc
      rcases hc with rfl | hc
      · exact asc_digitChar_lt _
      · exact h c hc
    · simp only [hq, ite_false] at hc
      exact ih _ _ (fun c' hc' => by
        simp only [List.mem_cons] at hc'
        rcases hc' with rfl | hc'
        · exact asc_digitChar_lt _
        · exact h c' hc') c hc

theorem asc_toString_lt (n : Nat) : ∀ c ∈ (toString n).toList.map Char.toNat, c < 128 := by
  intro c hc
  simp only [List.mem_map] at hc
  obtain ⟨ch, hch, rfl⟩ := hc
  have h2 : (toString n).toList = Nat.toDigits 10 n := by simp [toString, Nat.repr]
  rw [h2] at hch
  exact asc_toDigitsCore_lt (n+1) n [] (by simp) ch hch

theorem asc_fmtExp_lt (e : Int) : ∀ c ∈ Binary64.fmtExp e, c < 128 := by
  have hd := asc_toString_lt e.natAbs
  unfold Binary64.fmtExp
  intro c hc
  simp only [List.mem_cons] at hc
  rcases hc with rfl | hc
  · split <;> decide
  · split at hc
    · simp only [List.mem_cons] at hc
      rcases hc with rfl | hc
      · decide
      · exact hd c hc
    · exact hd c hc

/-- Every digit character `_Py_dg_dtoa` gives for 17 significant digits (mode 2) is ASCII. Open:
it needs dtoa's digit invariants (each quotient digit is below 10). -/
def DtoaDigitsAscii : Prop :=
  ∀ (x : F64) (out : Binary64.DtoaOut), Binary64._Py_dg_dtoa x 2 17 = some out →
    ∀ c ∈ out.digits, c < 128

def PieceOk : Binary64.Piece → Prop
  | .chars c => ∀ x ∈ c, x < 128
  | .zeros _ => True

theorem render_lt (ps : List Binary64.Piece) (h : ∀ p ∈ ps, PieceOk p) :
    ∀ c ∈ Binary64.render ps, c < 128 := by
  induction ps with
  | nil => simp [Binary64.render]
  | cons p ps ih =>
    intro c hc
    simp only [Binary64.render, List.map_cons, List.flatten_cons, List.mem_append] at hc
    rcases hc with hc | hc
    · have := h p (by simp)
      cases p with
      | chars cs => exact this c hc
      | zeros n => simp [Binary64.Piece.render, List.mem_replicate] at hc; omega
    · exact ih (fun q hq => h q (by simp [hq])) c (by simpa [Binary64.render] using hc)

theorem dropDot_go_ok : ∀ qs : List Binary64.Piece, (∀ p ∈ qs, PieceOk p) →
    ∀ p ∈ Binary64.format_float_short.dropDot.go qs, PieceOk p := by
  intro qs
  induction qs with
  | nil => intro _ p hp; rw [Binary64.format_float_short.dropDot.go.eq_1] at hp; simp at hp
  | cons q rest ih =>
    intro h p hp
    have hr : ∀ p ∈ rest, PieceOk p := fun p hp => h p (by simp [hp])
    by_cases hz : q = .zeros 0
    · subst hz
      rw [Binary64.format_float_short.dropDot.go.eq_2] at hp
      exact ih hr p hp
    by_cases he : q = .chars []
    · subst he
      rw [Binary64.format_float_short.dropDot.go.eq_3] at hp
      exact ih hr p hp
    cases q with
    | zeros n =>
      rw [Binary64.format_float_short.dropDot.go.eq_5 _ _ hz he (fun c hc => by cases hc)] at hp
      simp only [List.mem_cons] at hp
      rcases hp with rfl | hp
      · trivial
      · exact hr p hp
    | chars c =>
      have hq := h (.chars c) (by simp)
      rw [Binary64.format_float_short.dropDot.go.eq_4 c rest (fun h => he (by rw [h]))] at hp
      split at hp
      · simp only [List.mem_cons] at hp
        rcases hp with rfl | hp
        · intro x hx; exact hq x ((List.dropLast_sublist c).subset hx)
        · exact hr p hp
      · simp only [List.mem_cons] at hp
        rcases hp with rfl | hp
        · exact hq
        · exact hr p hp

theorem dropDot_ok (ps : List Binary64.Piece) (h : ∀ p ∈ ps, PieceOk p) :
    ∀ p ∈ Binary64.format_float_short.dropDot ps, PieceOk p := by
  unfold Binary64.format_float_short.dropDot
  intro p hp
  rw [List.mem_reverse] at hp
  exact dropDot_go_ok _ (fun q hq => h q (List.mem_reverse.mp hq)) p hp

theorem ok_append {a b : List Binary64.Piece} (ha : ∀ p ∈ a, PieceOk p) (hb : ∀ p ∈ b, PieceOk p) :
    ∀ p ∈ a ++ b, PieceOk p := by
  intro p hp; rcases List.mem_append.mp hp with h | h
  · exact ha p h
  · exact hb p h

theorem ok_ite {c : Prop} [Decidable c] {a b : List Binary64.Piece} (ha : ∀ p ∈ a, PieceOk p)
    (hb : ∀ p ∈ b, PieceOk p) : ∀ p ∈ (if c then a else b), PieceOk p := by
  split <;> assumption

theorem ok_zeros (n : Nat) : PieceOk (.zeros n) := trivial

theorem ok_chars {cs : List Nat} (h : ∀ x ∈ cs, x < 128) : PieceOk (.chars cs) := h

theorem ok_nil : ∀ p ∈ ([] : List Binary64.Piece), PieceOk p := by simp

theorem ok_cons {q : Binary64.Piece} {l : List Binary64.Piece} (hq : PieceOk q)
    (hl : ∀ p ∈ l, PieceOk p) : ∀ p ∈ q :: l, PieceOk p := by
  intro p hp; rcases List.mem_cons.mp hp with rfl | h
  · exact hq
  · exact hl p h

theorem ok_dropDot' {l : List Binary64.Piece} (h : ∀ p ∈ l, PieceOk p) :
    ∀ p ∈ Binary64.format_float_short.dropDot l, PieceOk p := dropDot_ok l h

theorem formatG17_ascii (hd : DtoaDigitsAscii) (x : F64) (ps : List Binary64.Piece) (k)
    (hp : Binary64.PyOS_double_to_string x 103 17 {} = some (ps, k)) :
    ∀ c ∈ Binary64.render ps, c < 128 := by
  unfold Binary64.PyOS_double_to_string at hp
  simp at hp
  unfold Binary64.format_float_short at hp
  cases ho : Binary64._Py_dg_dtoa x 2 17 with
  | none => simp [ho] at hp
  | some out =>
    simp only [ho] at hp
    have hdig := hd x out ho
    simp only [Bool.false_eq_true, ite_false, Bool.false_and, Bool.not_false, Bool.and_true] at hp
    by_cases hsp : ((out.digits.length : Int) != 0 && !Binary64.isDigit (out.digits.headD 0)) = true
    · rw [if_pos hsp] at hp
      by_cases hi : (out.digits.headD 0 == 73 || out.digits.headD 0 == 105) = true
      · rw [if_pos hi] at hp
        obtain ⟨rfl, -⟩ := Prod.mk.inj (Option.some.inj hp)
        apply render_lt
        intro p hp'
        simp only [List.mem_singleton] at hp'
        subst hp'
        intro c hc
        simp only [List.mem_append] at hc
        split at hc <;> simp at hc <;> omega
      · rw [if_neg hi] at hp
        obtain ⟨rfl, -⟩ := Prod.mk.inj (Option.some.inj hp)
        apply render_lt
        intro p hp'
        simp only [List.mem_singleton] at hp'
        subst hp'
        intro c hc
        simp only [List.mem_append] at hc
        split at hc <;> simp at hc <;> omega
    · rw [if_neg hsp] at hp
      simp only [show (103 == 101) = false from rfl, show (103 == 102) = false from rfl,
        show (103 == 103) = true from rfl, Bool.false_eq_true, ite_false, ite_true] at hp
      generalize (if (decide (out.decpt ≤ -4) || decide (17 < out.decpt)) = true then
        (out.decpt - 1, 1) else (0, out.decpt)) = P at hp
      obtain ⟨rfl, -⟩ := Prod.mk.inj (Option.some.inj hp)
      apply render_lt
      repeat' (first
        | with_reducible refine ok_append ?_ ?_
        | with_reducible refine ok_ite ?_ ?_
        | with_reducible refine ok_nil
        | with_reducible refine ok_dropDot' ?_
        | with_reducible refine ok_cons ?_ ?_
        | with_reducible refine ok_zeros _
        | with_reducible refine ok_chars ?_)
      all_goals (first
        | (intro x hx; exact hdig x hx)
        | (intro x hx; exact hdig x (List.mem_of_mem_take hx))
        | (intro x hx; exact hdig x (List.mem_of_mem_drop hx))
        | (intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
           rcases hx with rfl | hx
           · decide
           · exact asc_fmtExp_lt _ x hx)
        | (intro x hx; simp only [List.mem_cons, List.not_mem_nil, or_false] at hx; omega))

/-- **`w_float_str` writes the length of the text modulo 256, then an ASCII text.** For every
float and every writer state, with `PyOS_double_to_string(x, 'g', 17)` giving the text `t`: the
output is extended by `len t % 256` and the bytes of `t`, every one below 128; when the formatter
gives no text (the dtoa model's fuel ran out), `modelFuel`. This is the statement with no hypothesis on the characters;
`writerFloatStr_of_digits` proves it from `DtoaDigitsAscii`, which is open (dtoa's digit
invariants), so the entry stays open. -/
def WriterFloatStr : Prop :=
  ∀ (x : F64) (s : WSt),
    match Binary64.PyOS_double_to_string x 103 17 {} with
    | some (ps, _) =>
      (wFloatStr x).run s =
        .ok ((), { s with out := s.out ++ ((Binary64.render ps).length % 256 :: Binary64.render ps) }) ∧
      (∀ c ∈ Binary64.render ps, c < 128)
    | none => (wFloatStr x).run s = .error (.py .modelFuel)

theorem writerFloatStr_of_digits (hd : DtoaDigitsAscii) : WriterFloatStr := by
  intro x s
  cases hp : Binary64.PyOS_double_to_string x 103 17 {} with
  | none => exact wFloatStr_fuel x hp s
  | some r =>
    obtain ⟨ps, k⟩ := r
    have hb := formatG17_ascii hd x ps k hp
    exact ⟨wFloatStr_writes x ps k hp (fun c hc => by have := hb c hc; omega) s, hb⟩

theorem wString_writes_mod (b : List Nat) : Writes (wString b) (b.map (· % 256)) := by
  intro s; simp [wString]; rfl

/-- **`w_float_str` writes the length of its text modulo 256, then the text one byte per character
(`char` stores, so each character modulo 256), with no hypothesis on the characters.** For every
float and writer state: the output grows by `len t % 256` and `t` reduced byte by byte, where `t` is
the 17-digit `'g'` text; when the formatter gives no text (the dtoa model's fuel ran out),
`modelFuel`.
This is the byte-level statement of `w_float_str` (C writes `char`s). It does not say the text is
ASCII: that is `WriterFloatStr`, which is open. The two agree exactly when every character of `t` is
below 256, which `DtoaDigitsAscii` gives. -/
def WriterFloatStrBytes : Prop :=
  ∀ (x : F64) (s : WSt),
    match Binary64.PyOS_double_to_string x 103 17 {} with
    | some (ps, _) =>
      (wFloatStr x).run s =
        .ok ((), { s with out := s.out ++
          ((Binary64.render ps).length % 256 :: (Binary64.render ps).map (· % 256)) })
    | none => (wFloatStr x).run s = .error (.py .modelFuel)

theorem writerFloatStrBytes_proven : WriterFloatStrBytes := by
  intro x s
  cases hp : Binary64.PyOS_double_to_string x 103 17 {} with
  | none => exact wFloatStr_fuel x hp s
  | some r =>
    obtain ⟨ps, k⟩ := r
    unfold wFloatStr floatStr
    rw [hp]
    have := (wByte_writes ((Binary64.render ps).length % 256)).seq (wString_writes_mod (Binary64.render ps))
    simp only [wShortPString, pure_bind]
    rw [this s]
    simp [Nat.mod_mod]

end PyLean.Pickle.Marshal
