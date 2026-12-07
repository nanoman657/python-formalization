import PyLean.Pickle.Marshal.RatioProof
import PyLean.Binary64.Lemmas
import PyLean.Binary64.BigintProps2
import PyLean.Binary64.Props

/-!
The 2.5-ulp bound for `ratio` (dtoa.c:1084-1103), part 1: two facts about `ofRat` of a positive
rational that stay inside the exact binary64 model.
-/

namespace PyLean.Pickle.Marshal

open PyLean.Binary64 PyLean.Binary64.F64 PyLean.Binary64.Bigint

theorem abs_cases' {a : Rat} : (0 ≤ a ∧ Rat.abs a = a) ∨ (a < 0 ∧ Rat.abs a = -a) := by
  by_cases h : 0 ≤ a
  · exact Or.inl ⟨h, abs_of_nonneg h⟩
  · exact Or.inr ⟨by grind, abs_of_nonpos (by grind)⟩

/-- The successor on the grid `2^l` is a number of the format (the mantissa may carry into `2^53`). -/
theorem rep_succ (M : Nat) (l : Int) (hM : M < 2 ^ 53) (hl : -1074 ≤ l) :
    Rep binary64 ((M : Rat) * pw l + pw l) := by
  by_cases h : M + 1 < 2 ^ 53
  · refine ⟨M + 1, l, ?_, ?_, Or.inl ?_⟩
    · simpa [binary64] using h
    · simpa [Fmt.etiny, binary64] using hl
    · rw [Rat.natCast_add]; grind
  · have hM1 : M + 1 = 2 ^ 53 := by omega
    refine ⟨2 ^ 52, l + 1, ?_, ?_, Or.inl ?_⟩
    · simp [binary64]
    · simp [Fmt.etiny, binary64]; omega
    · have h1 : ((M + 1 : Nat) : Rat) = ((2 ^ 53 : Nat) : Rat) := by rw [hM1]
      have h2 : ((2 ^ 53 : Nat) : Rat) = 2 * ((2 ^ 52 : Nat) : Rat) := by
        rw [show (2 ^ 53 : Nat) = 2 * 2 ^ 52 by decide, Rat.natCast_mul]; rfl
      rw [Rat.natCast_add] at h1
      rw [pw_succ]
      grind

/-- The predecessor on the grid `2^l` is a number of the format. -/
theorem rep_pred (M : Nat) (l : Int) (hM : M < 2 ^ 53) (hl : -1074 ≤ l) (h1 : 1 ≤ M) :
    Rep binary64 ((M : Rat) * pw l - pw l) := by
  obtain ⟨N, rfl⟩ : ∃ N, M = N + 1 := ⟨M - 1, by omega⟩
  refine ⟨N, l, ?_, ?_, Or.inl ?_⟩
  · simp [binary64]; omega
  · simpa [Fmt.etiny, binary64] using hl
  · rw [Rat.natCast_add]; grind

/-- Half an ulp: for positive `Q` whose rounding is finite, `|Q - ofRat Q| ≤ 2^lsbExp / 2`. -/
theorem ofRat_half_ulp (Q : Rat) (hQ : 0 < Q) (hfin : (ofRat Q).isFinite = true) :
    2 * Rat.abs (Q - (ofRat Q).toRat) ≤ pw (ofRat Q).lsbExp := by
  have hq : Q ≠ 0 := by grind
  have hsign : (ofRat Q).sign = false := by
    rcases ofRat_cases hq with ⟨_, hinf⟩ | ⟨m, e, hdec, _, _⟩
    · exfalso
      rw [hinf] at hfin
      have : decide (Q < 0) = false := by simp; grind
      rw [this] at hfin
      revert hfin; decide +kernel
    · have := hdec.sign
      rw [this]
      simp; grind
  have hr := toRat_of_finite hfin
  rw [hsign] at hr
  simp only [Bool.false_eq_true, ↓reduceIte] at hr
  have hM := mant_lt (ofRat Q)
  have hl := lsbExp_ge (ofRat Q)
  have hn : ∀ y : Rat, Rep binary64 y →
      Rat.abs (Q - (ofRat Q).toRat) ≤ Rat.abs (Q - y) := fun y hy => ofRat_nearest_rep Q hfin hy
  generalize (ofRat Q).mant = M at *
  generalize (ofRat Q).lsbExp = l at *
  generalize (ofRat Q).toRat = r at *
  by_cases hle : r ≤ Q
  · have h1 := hn _ (rep_succ M l hM hl)
    have hg := pw_pos l
    rcases abs_cases' (a := Q - r) with ⟨a1, a2⟩ | ⟨a1, a2⟩ <;>
    rcases abs_cases' (a := Q - ((M : Rat) * pw l + pw l)) with ⟨b1, b2⟩ | ⟨b1, b2⟩ <;>
    grind
  · have hM1 : 1 ≤ M := by
      by_cases h0 : M = 0
      · subst h0; exfalso; simp at hr; grind
      · omega
    have h1 := hn _ (rep_pred M l hM hl hM1)
    have hg := pw_pos l
    rcases abs_cases' (a := Q - r) with ⟨a1, a2⟩ | ⟨a1, a2⟩ <;>
    rcases abs_cases' (a := Q - ((M : Rat) * pw l - pw l)) with ⟨b1, b2⟩ | ⟨b1, b2⟩ <;>
    grind

/-- If `2^j ≤ Q` then the grid of `ofRat Q` is at least `2^(j - 52)` (for `j ≥ -1022`). -/
theorem ofRat_lsb_ge (Q : Rat) (j : Int) (hj : -1022 ≤ j) (hQ : pw j ≤ Q)
    (hfin : (ofRat Q).isFinite = true) : j - 52 ≤ (ofRat Q).lsbExp := by
  have hq : Q ≠ 0 := by have := pw_pos j; grind
  have hsign : (ofRat Q).sign = false := by
    rcases ofRat_cases hq with ⟨_, hinf⟩ | ⟨m, e, hdec, _, _⟩
    · exfalso
      rw [hinf] at hfin
      have : decide (Q < 0) = false := by simp; have := pw_pos j; grind
      rw [this] at hfin
      revert hfin; decide +kernel
    · have := hdec.sign
      rw [this]
      simp; have := pw_pos j; grind
  have hr := toRat_of_finite hfin
  rw [hsign] at hr
  simp only [Bool.false_eq_true, ↓reduceIte] at hr
  have hM := mant_lt (ofRat Q)
  have hrep : Rep binary64 (pw j) := by
    refine ⟨2 ^ 52, j - 52, by simp [binary64], by simp [Fmt.etiny, binary64]; omega, Or.inl ?_⟩
    have := pw_add (j - 52) 52
    rw [show j - 52 + 52 = j by omega] at this
    rw [this, show (52 : Int) = ((52 : Nat) : Int) from rfl, pw_natCast]
    grind
  have hn := ofRat_nearest_rep Q hfin hrep
  generalize (ofRat Q).mant = M at *
  generalize (ofRat Q).lsbExp = l at *
  generalize (ofRat Q).toRat = r at *
  have hrj : pw j ≤ r := by
    rcases abs_cases' (a := Q - r) with ⟨a1, a2⟩ | ⟨a1, a2⟩ <;>
    rcases abs_cases' (a := Q - pw j) with ⟨b1, b2⟩ | ⟨b1, b2⟩ <;> grind
  by_cases h : j - 52 ≤ l
  · exact h
  · exfalso
    have h1 : pw l ≤ pw (j - 53) := pw_le (by omega)
    have h2 : (M : Rat) < ((2 ^ 53 : Nat) : Rat) := Rat.natCast_lt_natCast.2 hM
    have h3 : pw j = ((2 ^ 53 : Nat) : Rat) * pw (j - 53) := by
      have := pw_add (j - 53) 53
      rw [show j - 53 + 53 = j by omega] at this
      rw [this, show (53 : Int) = ((53 : Nat) : Int) from rfl, pw_natCast]
      grind
    have h4 : (M : Rat) * pw l ≤ (M : Rat) * pw (j - 53) :=
      Rat.mul_le_mul_of_nonneg_left h1 Rat.natCast_nonneg
    have h5 : (M : Rat) * pw (j - 53) < ((2 ^ 53 : Nat) : Rat) * pw (j - 53) :=
      Rat.mul_lt_mul_of_pos_right h2 (pw_pos _)
    grind

end PyLean.Pickle.Marshal
