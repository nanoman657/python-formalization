import PyLean.UnicodeObj.CodecUtf7EncThm

/-!
Proofs for the remaining open entries in `CodecReg.lean`:
- `Utf8StrictIffWellFormed`
- `SurrogateEscapeRoundTrip`
- `Utf7RoundTrip`
-/

namespace PyLean.UnicodeObj

open PyLean

/-! ## 1. `Utf8StrictIffWellFormed` -/

private theorem decodeHandlerCall_strict_err (enc : String) (code : EncCode) (input : Bytes)
    (start stop : Nat) (reason : String) :
    decodeHandlerCall .strict enc code input start stop reason =
      .error (decodeError enc input start stop reason) := rfl

private theorem isCont_iff (b : Nat) : isCont b = true ↔ 0x80 ≤ b ∧ b ≤ 0xBF := by
  simp only [isCont, Bool.and_eq_true, decide_eq_true_eq]
  omega

private theorem utf8DecodeLoop_strict_iff (input : Bytes) :
    ∀ (fuel pos : Nat) (rest : List Nat) (out : Str), rest.length < fuel →
      ((∃ r, utf8DecodeLoop input .strict false fuel pos rest out = .ok r) ↔
        utf8Wf fuel rest = true) := by
  intro fuel
  induction fuel with
  | zero => intro _ _ _ hf; omega
  | succ fuel ih =>
    intro pos rest out hf
    cases rest with
    | nil => simp [utf8DecodeLoop, utf8Wf]
    | cons a t =>
      simp only [List.length_cons] at hf
      by_cases h1 : a < 0x80
      · have hstep : utf8Step (a :: t) = .char a 1 := by simp [utf8Step, h1]
        simp only [utf8DecodeLoop, hstep, List.drop_succ_cons, List.drop_zero, utf8Wf, ite_eq_left h1]
        exact ih (pos + 1) t (out ++ [a]) (by omega)
      · by_cases h2 : a < 0xC2
        · have hstep : utf8Step (a :: t) = .err 1 := by
            simp only [utf8Step, ite_eq_right h1, ite_eq_left (show a < 0xE0 by omega), ite_eq_left h2]
          have hwf : utf8Wf (fuel + 1) (a :: t) = false := by
            cases t with
            | nil => simp [utf8Wf, h1]
            | cons b t2 =>
              have hC : ¬ (0xC2 ≤ a ∧ a ≤ 0xDF ∧ isCont b = true) := by omega
              simp only [utf8Wf, ite_eq_right h1, ite_eq_right hC]
              cases t2 with
              | nil => rfl
              | cons c t3 =>
                have hE : (((a == 0xE0) && decide (0xA0 ≤ b) && decide (b ≤ 0xBF) ||
                    decide (0xE1 ≤ a) && decide (a ≤ 0xEC) && isCont b ||
                    (a == 0xED) && decide (0x80 ≤ b) && decide (b ≤ 0x9F) ||
                    decide (0xEE ≤ a) && decide (a ≤ 0xEF) && isCont b) && isCont c) = false := by
                  have e0 : (a == 0xE0) = false := by simp; omega
                  have ed : (a == 0xED) = false := by simp; omega
                  have e1 : decide (0xE1 ≤ a) = false := by simp; omega
                  have ee : decide (0xEE ≤ a) = false := by simp; omega
                  simp [e0, ed, e1, ee]
                simp only [hE, Bool.false_eq_true, ite_false]
                cases t3 with
                | nil => rfl
                | cons d t4 =>
                  have hF : (((a == 0xF0) && decide (0x90 ≤ b) && decide (b ≤ 0xBF) ||
                      decide (0xF1 ≤ a) && decide (a ≤ 0xF3) && isCont b ||
                      (a == 0xF4) && decide (0x80 ≤ b) && decide (b ≤ 0x8F)) &&
                      isCont c && isCont d) = false := by
                    have f0 : (a == 0xF0) = false := by simp; omega
                    have f4 : (a == 0xF4) = false := by simp; omega
                    have f1 : decide (0xF1 ≤ a) = false := by simp; omega
                    simp [f0, f4, f1]
                  simp [hF]
          simp [utf8DecodeLoop, hstep, decodeHandlerCall, hwf]
        · by_cases h3 : a < 0xE0
          · cases t with
            | nil =>
              have hstep : utf8Step [a] = .stop := by
                simp only [utf8Step, ite_eq_right h1, ite_eq_left h3, ite_eq_right h2]
              simp [utf8DecodeLoop, hstep, decodeHandlerCall, utf8Wf, h1]
            | cons b t2 =>
              by_cases hb : isCont b = true
              · have hstep : utf8Step (a :: b :: t2) =
                    .char (a * 64 + b - (0xC0 * 64 + 0x80)) 2 := by
                  simp only [utf8Step, ite_eq_right h1, ite_eq_left h3, ite_eq_right h2, step2, hb,
                    Bool.not_true, Bool.false_eq_true, ite_false]
                have hC : 0xC2 ≤ a ∧ a ≤ 0xDF ∧ isCont b = true := ⟨by omega, by omega, hb⟩
                simp only [utf8DecodeLoop, hstep, List.drop_succ_cons, List.drop_zero,
                  utf8Wf, ite_eq_right h1, ite_eq_left hC]
                exact ih (pos + 2) t2 _ (by simp only [List.length_cons] at hf; omega)
              · have hbf : isCont b = false := Bool.eq_false_iff.mpr hb
                have hstep : utf8Step (a :: b :: t2) = .err 2 := by
                  simp only [utf8Step, ite_eq_right h1, ite_eq_left h3, ite_eq_right h2, step2, hbf,
                    Bool.not_false, ite_true]
                have hwf : utf8Wf (fuel + 1) (a :: b :: t2) = false := by
                  have hC : ¬ (0xC2 ≤ a ∧ a ≤ 0xDF ∧ isCont b = true) := by simp [hbf]
                  simp only [utf8Wf, ite_eq_right h1, ite_eq_right hC]
                  cases t2 with
                  | nil => rfl
                  | cons c t3 =>
                    have hE : (((a == 0xE0) && decide (0xA0 ≤ b) && decide (b ≤ 0xBF) ||
                        decide (0xE1 ≤ a) && decide (a ≤ 0xEC) && isCont b ||
                        (a == 0xED) && decide (0x80 ≤ b) && decide (b ≤ 0x9F) ||
                        decide (0xEE ≤ a) && decide (a ≤ 0xEF) && isCont b) && isCont c) = false := by
                      have e0 : (a == 0xE0) = false := by simp; omega
                      have ed : (a == 0xED) = false := by simp; omega
                      have e1 : decide (0xE1 ≤ a) = false := by simp; omega
                      have ee : decide (0xEE ≤ a) = false := by simp; omega
                      simp [e0, ed, e1, ee]
                    simp only [hE, Bool.false_eq_true, ite_false]
                    cases t3 with
                    | nil => rfl
                    | cons d t4 =>
                      have hF : (((a == 0xF0) && decide (0x90 ≤ b) && decide (b ≤ 0xBF) ||
                          decide (0xF1 ≤ a) && decide (a ≤ 0xF3) && isCont b ||
                          (a == 0xF4) && decide (0x80 ≤ b) && decide (b ≤ 0x8F)) &&
                          isCont c && isCont d) = false := by
                        have f0 : (a == 0xF0) = false := by simp; omega
                        have f4 : (a == 0xF4) = false := by simp; omega
                        have f1 : decide (0xF1 ≤ a) = false := by simp; omega
                        simp [f0, f4, f1]
                      simp [hF]
                simp [utf8DecodeLoop, hstep, decodeHandlerCall, hwf]
          · by_cases h4 : a < 0xF0
            · have hC : ∀ b, ¬ (0xC2 ≤ a ∧ a ≤ 0xDF ∧ isCont b = true) := fun _ => by omega
              cases t with
              | nil =>
                have hstep : utf8Step [a] = .stop := by
                  simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4]
                simp [utf8DecodeLoop, hstep, decodeHandlerCall, utf8Wf, h1]
              | cons b t2 =>
                cases t2 with
                | nil =>
                  have hwf : utf8Wf (fuel + 1) [a, b] = false := by
                    simp [utf8Wf, h1, hC b]
                  have hdec : ¬ ∃ r, utf8DecodeLoop input .strict false (fuel + 1) pos [a, b] out = .ok r := by
                    simp only [utf8DecodeLoop, utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4]
                    by_cases hbad : (!isCont b || (if b < 0xA0 then a == 0xE0 else a == 0xED)) = true
                    · simp [hbad, decodeHandlerCall]
                    · simp [hbad, decodeHandlerCall]
                  simp [hwf, hdec]
                | cons c t3 =>
                  have hcond_eq :
                      (((a == 0xE0) && decide (0xA0 ≤ b) && decide (b ≤ 0xBF) ||
                        decide (0xE1 ≤ a) && decide (a ≤ 0xEC) && isCont b ||
                        (a == 0xED) && decide (0x80 ≤ b) && decide (b ≤ 0x9F) ||
                        decide (0xEE ≤ a) && decide (a ≤ 0xEF) && isCont b) && isCont c) = true ↔
                      (isCont b = true ∧ ¬(a = 0xE0 ∧ b < 0xA0) ∧ ¬(a = 0xED ∧ b ≥ 0xA0) ∧
                        isCont c = true) := by
                    simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq,
                      isCont_iff]
                    omega
                  by_cases hg : isCont b = true ∧ ¬(a = 0xE0 ∧ b < 0xA0) ∧
                      ¬(a = 0xED ∧ b ≥ 0xA0) ∧ isCont c = true
                  · obtain ⟨hb, hE0, hED, hc⟩ := hg
                    have hstep : utf8Step (a :: b :: c :: t3) =
                        .char (a * 4096 + b * 64 + c - (0xE0 * 4096 + 0x80 * 64 + 0x80)) 3 := by
                      simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4, step3, hb, hc,
                        Bool.not_true, Bool.false_eq_true, ite_false]
                      rw [ite_eq_right (by simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq]; exact hE0)]
                      rw [ite_eq_right (by simp only [Bool.and_eq_true, bne_iff_ne, beq_iff_eq, decide_eq_true_eq]; intro ⟨⟨_, h1⟩, h2⟩; exact hED ⟨h1, h2⟩)]
                    have hwf_cond := hcond_eq.mpr ⟨hb, hE0, hED, hc⟩
                    simp only [utf8DecodeLoop, hstep, List.drop_succ_cons, List.drop_zero,
                      utf8Wf, ite_eq_right h1, ite_eq_right (hC b), ite_eq_left hwf_cond]
                    exact ih (pos + 3) t3 _ (by simp only [List.length_cons] at hf; omega)
                  · have hwf_cond :
                        (((a == 0xE0) && decide (0xA0 ≤ b) && decide (b ≤ 0xBF) ||
                          decide (0xE1 ≤ a) && decide (a ≤ 0xEC) && isCont b ||
                          (a == 0xED) && decide (0x80 ≤ b) && decide (b ≤ 0x9F) ||
                          decide (0xEE ≤ a) && decide (a ≤ 0xEF) && isCont b) && isCont c) = false :=
                      Bool.eq_false_iff.mpr (mt hcond_eq.mp hg)
                    have hwf : utf8Wf (fuel + 1) (a :: b :: c :: t3) = false := by
                      simp only [utf8Wf, ite_eq_right h1, ite_eq_right (hC b), hwf_cond, Bool.false_eq_true, ite_false]
                      cases t3 with
                      | nil => rfl
                      | cons d t4 =>
                        have hF : (((a == 0xF0) && decide (0x90 ≤ b) && decide (b ≤ 0xBF) ||
                            decide (0xF1 ≤ a) && decide (a ≤ 0xF3) && isCont b ||
                            (a == 0xF4) && decide (0x80 ≤ b) && decide (b ≤ 0x8F)) &&
                            isCont c && isCont d) = false := by
                          have f0 : (a == 0xF0) = false := by simp; omega
                          have f4 : (a == 0xF4) = false := by simp; omega
                          have f1 : decide (0xF1 ≤ a) = false := by simp; omega
                          simp [f0, f4, f1]
                        simp [hF]
                    have hnotchar : ∀ ch n, step3 a b c ≠ .char ch n := by
                      intro ch n hch
                      unfold step3 at hch
                      by_cases hb : isCont b = true
                      · by_cases hE0 : (a == 0xE0 && decide (b < 0xA0)) = true
                        · simp [hb, hE0] at hch
                        · by_cases hED : (a != 0xE0 && a == 0xED && decide (b ≥ 0xA0)) = true
                          · simp [hb, hE0, hED] at hch
                          · by_cases hc : isCont c = true
                            · apply hg
                              simp only [Bool.and_eq_true, beq_iff_eq, bne_iff_ne, decide_eq_true_eq] at hE0 hED
                              refine ⟨hb, hE0, ?_, hc⟩
                              intro ⟨ha, hb'⟩
                              exact hED ⟨⟨by omega, ha⟩, hb'⟩
                            · simp [hb, hE0, hED, Bool.eq_false_iff.mpr hc] at hch
                      · simp [Bool.eq_false_iff.mpr hb] at hch
                    have hdec : ¬ ∃ r, utf8DecodeLoop input .strict false (fuel + 1) pos
                        (a :: b :: c :: t3) out = .ok r := by
                      simp only [utf8DecodeLoop, utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4]
                      cases hs : step3 a b c with
                      | char ch n => exact absurd hs (hnotchar ch n)
                      | stop => simp [decodeHandlerCall]
                      | err code =>
                        cases code with
                        | zero => simp [decodeHandlerCall]
                        | succ k =>
                          cases k <;> simp [decodeHandlerCall]
                    simp [hwf, hdec]
            · by_cases h5 : a < 0xF5
              · have hC : ∀ b, ¬ (0xC2 ≤ a ∧ a ≤ 0xDF ∧ isCont b = true) := fun _ => by omega
                have hE : ∀ b c,
                    (((a == 0xE0) && decide (0xA0 ≤ b) && decide (b ≤ 0xBF) ||
                      decide (0xE1 ≤ a) && decide (a ≤ 0xEC) && isCont b ||
                      (a == 0xED) && decide (0x80 ≤ b) && decide (b ≤ 0x9F) ||
                      decide (0xEE ≤ a) && decide (a ≤ 0xEF) && isCont b) && isCont c) = false := by
                  intro b c
                  have e0 : (a == 0xE0) = false := by simp; omega
                  have ed : (a == 0xED) = false := by simp; omega
                  have ec : decide (a ≤ 0xEC) = false := by simp; omega
                  have ef : decide (a ≤ 0xEF) = false := by simp; omega
                  simp [e0, ed, ec, ef]
                cases t with
                | nil =>
                  have hstep : utf8Step [a] = .stop := by
                    simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5]
                  simp [utf8DecodeLoop, hstep, decodeHandlerCall, utf8Wf, h1]
                | cons b t2 =>
                  cases t2 with
                  | nil =>
                    have hwf : utf8Wf (fuel + 1) [a, b] = false := by simp [utf8Wf, h1, hC b]
                    have hdec : ¬ ∃ r, utf8DecodeLoop input .strict false (fuel + 1) pos [a, b] out = .ok r := by
                      simp only [utf8DecodeLoop, utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5]
                      by_cases hbad : (!isCont b || (if b < 0x90 then a == 0xF0 else a == 0xF4)) = true
                      · simp [hbad, decodeHandlerCall]
                      · simp [hbad, decodeHandlerCall]
                    simp [hwf, hdec]
                  | cons c t3 =>
                    cases t3 with
                    | nil =>
                      have hwf : utf8Wf (fuel + 1) [a, b, c] = false := by
                        simp [utf8Wf, h1, hC b, hE b c]
                      have hdec : ¬ ∃ r, utf8DecodeLoop input .strict false (fuel + 1) pos [a, b, c] out = .ok r := by
                        simp only [utf8DecodeLoop, utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5]
                        by_cases hbad : (!isCont b || (if b < 0x90 then a == 0xF0 else a == 0xF4)) = true
                        · simp [hbad, decodeHandlerCall]
                        · by_cases hc : isCont c = true <;> simp [hbad, hc, decodeHandlerCall]
                      simp [hwf, hdec]
                    | cons d t4 =>
                      have hcond_eq :
                          (((a == 0xF0) && decide (0x90 ≤ b) && decide (b ≤ 0xBF) ||
                            decide (0xF1 ≤ a) && decide (a ≤ 0xF3) && isCont b ||
                            (a == 0xF4) && decide (0x80 ≤ b) && decide (b ≤ 0x8F)) &&
                            isCont c && isCont d) = true ↔
                          (isCont b = true ∧ ¬(a = 0xF0 ∧ b < 0x90) ∧ ¬(a = 0xF4 ∧ b ≥ 0x90) ∧
                            isCont c = true ∧ isCont d = true) := by
                        simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq,
                          isCont_iff]
                        omega
                      by_cases hg : isCont b = true ∧ ¬(a = 0xF0 ∧ b < 0x90) ∧
                          ¬(a = 0xF4 ∧ b ≥ 0x90) ∧ isCont c = true ∧ isCont d = true
                      · obtain ⟨hb, hF0, hF4, hc, hd⟩ := hg
                        have hstep : utf8Step (a :: b :: c :: d :: t4) =
                            .char (a * 262144 + b * 4096 + c * 64 + d -
                              (0xF0 * 262144 + 0x80 * 4096 + 0x80 * 64 + 0x80)) 4 := by
                          simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5, step4,
                            hb, hc, hd, Bool.not_true, Bool.false_eq_true, ite_false]
                          rw [ite_eq_right (by simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq]; exact hF0)]
                          rw [ite_eq_right (by simp only [Bool.and_eq_true, bne_iff_ne, beq_iff_eq, decide_eq_true_eq]; intro ⟨⟨_, h1⟩, h2⟩; exact hF4 ⟨h1, h2⟩)]
                        have hwf_cond := hcond_eq.mpr ⟨hb, hF0, hF4, hc, hd⟩
                        simp only [utf8DecodeLoop, hstep, List.drop_succ_cons, List.drop_zero,
                          utf8Wf, ite_eq_right h1, ite_eq_right (hC b), hE b c, Bool.false_eq_true, ite_false, ite_eq_left hwf_cond]
                        exact ih (pos + 4) t4 _ (by simp only [List.length_cons] at hf; omega)
                      · have hwf_cond :
                            (((a == 0xF0) && decide (0x90 ≤ b) && decide (b ≤ 0xBF) ||
                              decide (0xF1 ≤ a) && decide (a ≤ 0xF3) && isCont b ||
                              (a == 0xF4) && decide (0x80 ≤ b) && decide (b ≤ 0x8F)) &&
                              isCont c && isCont d) = false :=
                          Bool.eq_false_iff.mpr (mt hcond_eq.mp hg)
                        have hwf : utf8Wf (fuel + 1) (a :: b :: c :: d :: t4) = false := by
                          simp [utf8Wf, h1, hC b, hE b c, hwf_cond]
                        have hnotchar : ∀ ch n, step4 a b c d ≠ .char ch n := by
                          intro ch n hch
                          unfold step4 at hch
                          by_cases hb : isCont b = true
                          · by_cases hF0 : (a == 0xF0 && decide (b < 0x90)) = true
                            · simp [hb, hF0] at hch
                            · by_cases hF4 : (a != 0xF0 && a == 0xF4 && decide (b ≥ 0x90)) = true
                              · simp [hb, hF0, hF4] at hch
                              · by_cases hc : isCont c = true
                                · by_cases hd : isCont d = true
                                  · apply hg
                                    simp only [Bool.and_eq_true, beq_iff_eq, bne_iff_ne, decide_eq_true_eq] at hF0 hF4
                                    refine ⟨hb, hF0, ?_, hc, hd⟩
                                    intro ⟨ha, hb'⟩
                                    exact hF4 ⟨⟨by omega, ha⟩, hb'⟩
                                  · simp [hb, hF0, hF4, hc, Bool.eq_false_iff.mpr hd] at hch
                                · simp [hb, hF0, hF4, Bool.eq_false_iff.mpr hc] at hch
                          · simp [Bool.eq_false_iff.mpr hb] at hch
                        have hdec : ¬ ∃ r, utf8DecodeLoop input .strict false (fuel + 1) pos
                            (a :: b :: c :: d :: t4) out = .ok r := by
                          simp only [utf8DecodeLoop, utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5]
                          cases hs : step4 a b c d with
                          | char ch n => exact absurd hs (hnotchar ch n)
                          | stop => simp [decodeHandlerCall]
                          | err code =>
                            cases code with
                            | zero => simp [decodeHandlerCall]
                            | succ k => cases k <;> simp [decodeHandlerCall]
                        simp [hwf, hdec]
              · have hstep : utf8Step (a :: t) = .err 1 := by
                  simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_right h5]
                have hwf : utf8Wf (fuel + 1) (a :: t) = false := by
                  cases t with
                  | nil => simp [utf8Wf, h1]
                  | cons b t2 =>
                    have hC : ¬ (0xC2 ≤ a ∧ a ≤ 0xDF ∧ isCont b = true) := by omega
                    simp only [utf8Wf, ite_eq_right h1, ite_eq_right hC]
                    cases t2 with
                    | nil => rfl
                    | cons c t3 =>
                      have hE : (((a == 0xE0) && decide (0xA0 ≤ b) && decide (b ≤ 0xBF) ||
                          decide (0xE1 ≤ a) && decide (a ≤ 0xEC) && isCont b ||
                          (a == 0xED) && decide (0x80 ≤ b) && decide (b ≤ 0x9F) ||
                          decide (0xEE ≤ a) && decide (a ≤ 0xEF) && isCont b) && isCont c) = false := by
                        have e0 : (a == 0xE0) = false := by simp; omega
                        have ed : (a == 0xED) = false := by simp; omega
                        have ec : decide (a ≤ 0xEC) = false := by simp; omega
                        have ef : decide (a ≤ 0xEF) = false := by simp; omega
                        simp [e0, ed, ec, ef]
                      simp only [hE, Bool.false_eq_true, ite_false]
                      cases t3 with
                      | nil => rfl
                      | cons d t4 =>
                        have hF : (((a == 0xF0) && decide (0x90 ≤ b) && decide (b ≤ 0xBF) ||
                            decide (0xF1 ≤ a) && decide (a ≤ 0xF3) && isCont b ||
                            (a == 0xF4) && decide (0x80 ≤ b) && decide (b ≤ 0x8F)) &&
                            isCont c && isCont d) = false := by
                          have f0 : (a == 0xF0) = false := by simp; omega
                          have f4 : (a == 0xF4) = false := by simp; omega
                          have f3 : decide (a ≤ 0xF3) = false := by simp; omega
                          simp [f0, f4, f3]
                        simp [hF]
                simp [utf8DecodeLoop, hstep, decodeHandlerCall, hwf]

theorem utf8StrictIffWellFormed_proven : Utf8StrictIffWellFormed := by
  intro b _
  have h := utf8DecodeLoop_strict_iff b (b.length + 1) 0 b [] (by omega)
  rw [← h]
  unfold utf8Decode
  cases utf8DecodeLoop b .strict false (b.length + 1) 0 b [] with
  | error e => simp [bind, Except.bind]
  | ok r => simp [bind, Except.bind]

/-! ## 2. `SurrogateEscapeRoundTrip` -/

private def seDecodeChar (c : Nat) : List Nat :=
  if isSurrogate c then [c - 0xDC00] else utf8EncodeChar c

private theorem surrogateRun_spec :
    ∀ (s : List Nat),
      let (run, after) := surrogateRun s
      run ++ after = s ∧ (∀ x ∈ run, isSurrogate x = true) ∧
      (∀ c cs, s = c :: cs → isSurrogate c = true → 1 ≤ run.length) := by
  intro s
  induction s with
  | nil => simp [surrogateRun]
  | cons c cs ih =>
    by_cases hc : isSurrogate c = true
    · obtain ⟨h1, h2, _⟩ := ih
      simp only [surrogateRun, ite_eq_left hc]
      cases hsr : surrogateRun cs with
      | mk a b =>
        simp only [hsr] at h1 h2
        refine ⟨by simpa using h1, ?_, ?_⟩
        · intro x hx
          simp only [List.mem_cons] at hx
          rcases hx with rfl | hx
          · exact hc
          · exact h2 x hx
        · intro _ _ _ _; simp
    · have hcf : isSurrogate c = false := Bool.eq_false_iff.mpr hc
      simp [surrogateRun, hcf]

private theorem findIdx_none_of_all {α : Type} (p : α → Bool) (l : List α)
    (h : ∀ x ∈ l, p x = false) : l.findIdx? p = none := by
  exact List.findIdx?_eq_none_iff.mpr (by intro x hx; simp [h x hx])

private theorem utf8EncodeLoop_surrogateescape (input : Str) :
    ∀ (fuel pos : Nat) (s out : List Nat),
      (∀ c ∈ s, isSurrogate c = false ∨ (0xDC80 ≤ c ∧ c ≤ 0xDCFF)) →
      s.length < fuel →
      utf8EncodeLoop input .surrogateescape fuel pos s out =
        .ok (out ++ s.flatMap seDecodeChar) := by
  intro fuel
  induction fuel with
  | zero => intro _ _ _ _ hf; omega
  | succ fuel ih =>
    intro pos s out hs hf
    cases s with
    | nil => simp [utf8EncodeLoop]
    | cons c cs =>
      simp only [List.length_cons] at hf
      by_cases hc : isSurrogate c = false
      · simp only [utf8EncodeLoop, hc, Bool.not_false, ite_true]
        rw [ih (pos + 1) cs (out ++ utf8EncodeChar c)
          (fun x hx => hs x (List.mem_cons_of_mem _ hx)) (by omega)]
        simp [seDecodeChar, hc, List.append_assoc]
      · have hct : isSurrogate c = true := by
          cases hb : isSurrogate c
          · exact absurd hb hc
          · rfl
        have hspec := surrogateRun_spec (c :: cs)
        cases hsr : surrogateRun (c :: cs) with
        | mk run after =>
          simp only [hsr] at hspec
          obtain ⟨happend, hrun_sur, hrun_pos⟩ := hspec
          have hpos : 1 ≤ run.length := hrun_pos c cs rfl hct
          have hlen : run.length + after.length = cs.length + 1 := by
            have := congrArg List.length happend
            simpa using this
          have hrun_mem : ∀ x ∈ run, x ∈ c :: cs := by
            intro x hx; rw [← happend]; exact List.mem_append_left after hx
          have hafter_mem : ∀ x ∈ after, x ∈ c :: cs := by
            intro x hx; rw [← happend]; exact List.mem_append_right run hx
          have hrun_esc : ∀ x ∈ run, 0xDC80 ≤ x ∧ x ≤ 0xDCFF := by
            intro x hx
            rcases hs x (hrun_mem x hx) with hns | hesc
            · rw [hrun_sur x hx] at hns; cases hns
            · exact hesc
          have hfind : run.findIdx? (fun x => !(decide (0xDC80 ≤ x) && decide (x ≤ 0xDCFF))) = none := by
            apply findIdx_none_of_all
            intro x hx
            obtain ⟨hl, hr⟩ := hrun_esc x hx
            simp [hl, hr]
          simp only [utf8EncodeLoop, hct, Bool.not_true, Bool.false_eq_true, ite_false, hsr, hfind]
          rw [ih (pos + run.length) after (out ++ run.map (· - 0xDC00))
            (fun x hx => hs x (hafter_mem x hx)) (by omega)]
          have hfm : run.flatMap seDecodeChar = run.map (· - 0xDC00) := by
            have aux : ∀ l : List Nat, (∀ x ∈ l, isSurrogate x = true) →
                l.flatMap seDecodeChar = l.map (· - 0xDC00) := by
              intro l hl
              induction l with
              | nil => rfl
              | cons r rs ihr =>
                simp [seDecodeChar, hl r List.mem_cons_self,
                  ihr (fun x hx => hl x (List.mem_cons_of_mem _ hx))]
            exact aux run hrun_sur
          have heq : (c :: cs).flatMap seDecodeChar = run.flatMap seDecodeChar ++ after.flatMap seDecodeChar := by
            rw [← happend, List.flatMap_append]
          rw [heq, hfm, List.append_assoc]

private theorem utf8Step_se_char (rest : List Nat) (ch n : Nat) (h : utf8Step rest = .char ch n) :
    1 ≤ n ∧ n ≤ rest.length ∧ isSurrogate ch = false ∧ utf8EncodeChar ch = rest.take n := by
  cases rest with
  | nil => simp [utf8Step] at h
  | cons a t =>
    by_cases h1 : a < 0x80
    · simp only [utf8Step, ite_eq_left h1, U8.char.injEq] at h
      obtain ⟨rfl, rfl⟩ := h
      refine ⟨by omega, by simp, by simp [isSurrogate]; omega, by simp [utf8EncodeChar, h1]⟩
    · by_cases h2 : a < 0xC2
      · simp [utf8Step, h1, h2, show a < 0xE0 by omega] at h
      · by_cases h3 : a < 0xE0
        · cases t with
          | nil => simp [utf8Step, h1, h2, h3] at h
          | cons b t2 =>
            simp only [utf8Step, ite_eq_right h1, ite_eq_left h3, ite_eq_right h2, step2] at h
            by_cases hb : isCont b = true
            · obtain ⟨hb1, hb2⟩ := (isCont_iff b).mp hb
              simp only [hb, Bool.not_true, Bool.false_eq_true, ite_false, U8.char.injEq] at h
              obtain ⟨rfl, rfl⟩ := h
              refine ⟨by omega, by simp, by simp [isSurrogate]; omega, ?_⟩
              unfold utf8EncodeChar
              rw [ite_eq_right (by omega), ite_eq_left (by omega)]
              have ha' : 0xC0 + (a * 64 + b - (0xC0 * 64 + 0x80)) / 64 = a := by omega
              have hb' : 0x80 + (a * 64 + b - (0xC0 * 64 + 0x80)) % 64 = b := by omega
              simp [ha', hb']
            · simp [Bool.eq_false_iff.mpr hb] at h
        · by_cases h4 : a < 0xF0
          · cases t with
            | nil => simp [utf8Step, h1, h3, h4] at h
            | cons b t2 =>
              cases t2 with
              | nil =>
                simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4] at h
                by_cases hbad : (!isCont b || (if b < 0xA0 then a == 0xE0 else a == 0xED)) = true <;>
                  simp [hbad] at h
              | cons c t3 =>
                simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4, step3] at h
                by_cases hb : isCont b = true
                · obtain ⟨hb1, hb2⟩ := (isCont_iff b).mp hb
                  by_cases hE0 : (a == 0xE0 && decide (b < 0xA0)) = true
                  · simp [hb, hE0] at h
                  · by_cases hED : (a != 0xE0 && a == 0xED && decide (b ≥ 0xA0)) = true
                    · simp [hb, hE0, hED] at h
                    · by_cases hc : isCont c = true
                      · obtain ⟨hc1, hc2⟩ := (isCont_iff c).mp hc
                        simp only [hb, hE0, hED, hc, Bool.not_true, Bool.false_eq_true,
                          ite_false, U8.char.injEq] at h
                        obtain ⟨rfl, rfl⟩ := h
                        simp only [Bool.and_eq_true, beq_iff_eq, bne_iff_ne, decide_eq_true_eq] at hE0 hED
                        have hnotE0 : ¬(a = 0xE0 ∧ b < 0xA0) := hE0
                        have hnotED : ¬(a = 0xED ∧ b ≥ 0xA0) := fun ⟨ha, hb'⟩ => hED ⟨⟨by omega, ha⟩, hb'⟩
                        refine ⟨by omega, by simp, by simp [isSurrogate]; omega, ?_⟩
                        unfold utf8EncodeChar
                        rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left (by omega)]
                        have ha' : 0xE0 + (a * 4096 + b * 64 + c - (0xE0 * 4096 + 0x80 * 64 + 0x80)) / 4096 = a := by omega
                        have hb' : 0x80 + (a * 4096 + b * 64 + c - (0xE0 * 4096 + 0x80 * 64 + 0x80)) / 64 % 64 = b := by omega
                        have hc' : 0x80 + (a * 4096 + b * 64 + c - (0xE0 * 4096 + 0x80 * 64 + 0x80)) % 64 = c := by omega
                        simp [ha', hb', hc']
                      · simp [hb, hE0, hED, Bool.eq_false_iff.mpr hc] at h
                · simp [Bool.eq_false_iff.mpr hb] at h
          · by_cases h5 : a < 0xF5
            · cases t with
              | nil => simp [utf8Step, h1, h3, h4, h5] at h
              | cons b t2 =>
                cases t2 with
                | nil =>
                  simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5] at h
                  by_cases hbad : (!isCont b || (if b < 0x90 then a == 0xF0 else a == 0xF4)) = true <;>
                    simp [hbad] at h
                | cons c t3 =>
                  cases t3 with
                  | nil =>
                    simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5] at h
                    by_cases hbad : (!isCont b || (if b < 0x90 then a == 0xF0 else a == 0xF4)) = true
                    · simp [hbad] at h
                    · by_cases hc : isCont c = true <;> simp [hbad, hc] at h
                  | cons d t4 =>
                    simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5, step4] at h
                    by_cases hb : isCont b = true
                    · obtain ⟨hb1, hb2⟩ := (isCont_iff b).mp hb
                      by_cases hF0 : (a == 0xF0 && decide (b < 0x90)) = true
                      · simp [hb, hF0] at h
                      · by_cases hF4 : (a != 0xF0 && a == 0xF4 && decide (b ≥ 0x90)) = true
                        · simp [hb, hF0, hF4] at h
                        · by_cases hc : isCont c = true
                          · obtain ⟨hc1, hc2⟩ := (isCont_iff c).mp hc
                            by_cases hd : isCont d = true
                            · obtain ⟨hd1, hd2⟩ := (isCont_iff d).mp hd
                              simp only [hb, hF0, hF4, hc, hd, Bool.not_true, Bool.false_eq_true,
                                ite_false, U8.char.injEq] at h
                              obtain ⟨rfl, rfl⟩ := h
                              simp only [Bool.and_eq_true, beq_iff_eq, bne_iff_ne, decide_eq_true_eq] at hF0 hF4
                              have hnotF0 : ¬(a = 0xF0 ∧ b < 0x90) := hF0
                              have hnotF4 : ¬(a = 0xF4 ∧ b ≥ 0x90) := fun ⟨ha, hb'⟩ => hF4 ⟨⟨by omega, ha⟩, hb'⟩
                              refine ⟨by omega, by simp, by simp [isSurrogate]; omega, ?_⟩
                              unfold utf8EncodeChar
                              rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]
                              have ha' : 0xF0 + (a * 262144 + b * 4096 + c * 64 + d - (0xF0 * 262144 + 0x80 * 4096 + 0x80 * 64 + 0x80)) / 262144 = a := by omega
                              have hb' : 0x80 + (a * 262144 + b * 4096 + c * 64 + d - (0xF0 * 262144 + 0x80 * 4096 + 0x80 * 64 + 0x80)) / 4096 % 64 = b := by omega
                              have hc' : 0x80 + (a * 262144 + b * 4096 + c * 64 + d - (0xF0 * 262144 + 0x80 * 4096 + 0x80 * 64 + 0x80)) / 64 % 64 = c := by omega
                              have hd' : 0x80 + (a * 262144 + b * 4096 + c * 64 + d - (0xF0 * 262144 + 0x80 * 4096 + 0x80 * 64 + 0x80)) % 64 = d := by omega
                              simp [ha', hb', hc', hd']
                            · simp [hb, hF0, hF4, hc, Bool.eq_false_iff.mpr hd] at h
                          · simp [hb, hF0, hF4, Bool.eq_false_iff.mpr hc] at h
                    · simp [Bool.eq_false_iff.mpr hb] at h
            · simp [utf8Step, h1, h3, h4, h5] at h

private theorem utf8Step_se_stop (rest : List Nat) (h : utf8Step rest = .stop) :
    ∀ x ∈ rest, 0x80 ≤ x := by
  cases rest with
  | nil => simp
  | cons a t =>
    by_cases h1 : a < 0x80
    · simp [utf8Step, h1] at h
    · by_cases h2 : a < 0xC2
      · simp [utf8Step, h1, h2, show a < 0xE0 by omega] at h
      · by_cases h3 : a < 0xE0
        · cases t with
          | nil => intro x hx; simp at hx; subst hx; omega
          | cons b t2 =>
            simp only [utf8Step, ite_eq_right h1, ite_eq_left h3, ite_eq_right h2, step2] at h
            by_cases hb : isCont b = true <;> simp [hb] at h
        · by_cases h4 : a < 0xF0
          · cases t with
            | nil => intro x hx; simp at hx; subst hx; omega
            | cons b t2 =>
              cases t2 with
              | nil =>
                simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4] at h
                by_cases hbad : (!isCont b || (if b < 0xA0 then a == 0xE0 else a == 0xED)) = true
                · simp [hbad] at h
                · have hbf := Bool.eq_false_iff.mpr hbad
                  have hb : isCont b = true := by cases h' : isCont b <;> simp_all
                  have hb1 := ((isCont_iff b).mp hb).1
                  intro x hx; simp at hx; rcases hx with rfl | rfl <;> omega
              | cons c t3 =>
                simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4, step3] at h
                by_cases hb : isCont b = true
                · by_cases hE0 : (a == 0xE0 && decide (b < 0xA0)) = true
                  · simp [hb, hE0] at h
                  · by_cases hED : (a != 0xE0 && a == 0xED && decide (b ≥ 0xA0)) = true
                    · simp [hb, hE0, hED] at h
                    · by_cases hc : isCont c = true <;> simp [hb, hE0, hED, hc] at h
                · simp [Bool.eq_false_iff.mpr hb] at h
          · by_cases h5 : a < 0xF5
            · cases t with
              | nil => intro x hx; simp at hx; subst hx; omega
              | cons b t2 =>
                cases t2 with
                | nil =>
                  simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5] at h
                  by_cases hbad : (!isCont b || (if b < 0x90 then a == 0xF0 else a == 0xF4)) = true
                  · simp [hbad] at h
                  · have hbf := Bool.eq_false_iff.mpr hbad
                    have hb : isCont b = true := by cases h' : isCont b <;> simp_all
                    have hb1 := ((isCont_iff b).mp hb).1
                    intro x hx; simp at hx; rcases hx with rfl | rfl <;> omega
                | cons c t3 =>
                  cases t3 with
                  | nil =>
                    simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5] at h
                    by_cases hbad : (!isCont b || (if b < 0x90 then a == 0xF0 else a == 0xF4)) = true
                    · simp [hbad] at h
                    · have hbf := Bool.eq_false_iff.mpr hbad
                      have hb : isCont b = true := by cases h' : isCont b <;> simp_all
                      have hb1 := ((isCont_iff b).mp hb).1
                      by_cases hc : isCont c = true
                      · have hc1 := ((isCont_iff c).mp hc).1
                        intro x hx; simp at hx; rcases hx with rfl | rfl | rfl <;> omega
                      · simp [hbad, Bool.eq_false_iff.mpr hc] at h
                  | cons d t4 =>
                    simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5, step4] at h
                    by_cases hb : isCont b = true
                    · by_cases hF0 : (a == 0xF0 && decide (b < 0x90)) = true
                      · simp [hb, hF0] at h
                      · by_cases hF4 : (a != 0xF0 && a == 0xF4 && decide (b ≥ 0x90)) = true
                        · simp [hb, hF0, hF4] at h
                        · by_cases hc : isCont c = true
                          · by_cases hd : isCont d = true <;> simp [hb, hF0, hF4, hc, hd] at h
                          · simp [hb, hF0, hF4, Bool.eq_false_iff.mpr hc] at h
                    · simp [Bool.eq_false_iff.mpr hb] at h
            · simp [utf8Step, h1, h3, h4, h5] at h

set_option linter.unusedSimpArgs false in
private theorem utf8Step_se_err (rest : List Nat) (code : Nat) (h : utf8Step rest = .err code) :
    let n := if code = 1 then 1 else code - 1
    1 ≤ n ∧ n ≤ rest.length ∧ ∀ x ∈ rest.take n, 0x80 ≤ x := by
  cases rest with
  | nil => simp [utf8Step] at h
  | cons a t =>
    by_cases h1 : a < 0x80
    · simp [utf8Step, h1] at h
    · by_cases h2 : a < 0xC2
      · simp only [utf8Step, ite_eq_right h1, ite_eq_left (show a < 0xE0 by omega), ite_eq_left h2,
          U8.err.injEq] at h
        subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]
        refine ⟨by omega, by simp, ?_⟩
        intro x hx; simp at hx; subst hx; omega
      · by_cases h3 : a < 0xE0
        · cases t with
          | nil => simp [utf8Step, h1, h2, h3] at h
          | cons b t2 =>
            simp only [utf8Step, ite_eq_right h1, ite_eq_left h3, ite_eq_right h2, step2] at h
            by_cases hb : isCont b = true
            · simp [hb] at h
            · simp only [Bool.eq_false_iff.mpr hb, Bool.not_false, ite_true, U8.err.injEq] at h
              subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]
              refine ⟨by omega, by simp, ?_⟩
              intro x hx; simp at hx; subst hx; omega
        · by_cases h4 : a < 0xF0
          · cases t with
            | nil => simp [utf8Step, h1, h3, h4] at h
            | cons b t2 =>
              cases t2 with
              | nil =>
                simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4] at h
                by_cases hbad : (!isCont b || (if b < 0xA0 then a == 0xE0 else a == 0xED)) = true
                · simp only [hbad, ite_true, U8.err.injEq] at h
                  subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]
                  refine ⟨by omega, by simp, ?_⟩
                  intro x hx; simp at hx; subst hx; omega
                · simp [Bool.eq_false_iff.mpr hbad] at h
              | cons c t3 =>
                simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_left h4, step3] at h
                by_cases hb : isCont b = true
                · have hb1 := ((isCont_iff b).mp hb).1
                  by_cases hE0 : (a == 0xE0 && decide (b < 0xA0)) = true
                  · simp only [hb, hE0, Bool.not_true, Bool.false_eq_true, ite_false, ite_true, U8.err.injEq] at h
                    subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]; exact ⟨by omega, by simp, by intro x hx; simp at hx; subst hx; omega⟩
                  · by_cases hED : (a != 0xE0 && a == 0xED && decide (b ≥ 0xA0)) = true
                    · simp only [hb, hE0, hED, Bool.not_true, Bool.false_eq_true, ite_false, ite_true, U8.err.injEq] at h
                      subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]; exact ⟨by omega, by simp, by intro x hx; simp at hx; subst hx; omega⟩
                    · by_cases hc : isCont c = true
                      · simp [hb, hE0, hED, hc] at h
                      · simp only [hb, hE0, hED, Bool.eq_false_iff.mpr hc, Bool.not_true,
                          Bool.false_eq_true, ite_false, Bool.not_false, ite_true, U8.err.injEq] at h
                        subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]
                        refine ⟨by omega, by simp, ?_⟩
                        intro x hx; simp at hx; rcases hx with rfl | rfl <;> omega
                · simp only [Bool.eq_false_iff.mpr hb, Bool.not_false, ite_true, U8.err.injEq] at h
                  subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]; exact ⟨by omega, by simp, by intro x hx; simp at hx; subst hx; omega⟩
          · by_cases h5 : a < 0xF5
            · cases t with
              | nil => simp [utf8Step, h1, h3, h4, h5] at h
              | cons b t2 =>
                cases t2 with
                | nil =>
                  simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5] at h
                  by_cases hbad : (!isCont b || (if b < 0x90 then a == 0xF0 else a == 0xF4)) = true
                  · simp only [hbad, ite_true, U8.err.injEq] at h
                    subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]; exact ⟨by omega, by simp, by intro x hx; simp at hx; subst hx; omega⟩
                  · simp [Bool.eq_false_iff.mpr hbad] at h
                | cons c t3 =>
                  cases t3 with
                  | nil =>
                    simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5] at h
                    by_cases hbad : (!isCont b || (if b < 0x90 then a == 0xF0 else a == 0xF4)) = true
                    · simp only [hbad, ite_true, U8.err.injEq] at h
                      subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]; exact ⟨by omega, by simp, by intro x hx; simp at hx; subst hx; omega⟩
                    · have hbf := Bool.eq_false_iff.mpr hbad
                      have hb : isCont b = true := by cases h' : isCont b <;> simp_all
                      have hb1 := ((isCont_iff b).mp hb).1
                      by_cases hc : isCont c = true
                      · simp [hbf, hc] at h
                      · simp only [hbf, Bool.eq_false_iff.mpr hc, Bool.not_false, ite_true,
                          Bool.false_eq_true, ite_false, U8.err.injEq] at h
                        subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]
                        refine ⟨by omega, by simp, ?_⟩
                        intro x hx; simp at hx; rcases hx with rfl | rfl <;> omega
                  | cons d t4 =>
                    simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_left h5, step4] at h
                    by_cases hb : isCont b = true
                    · have hb1 := ((isCont_iff b).mp hb).1
                      by_cases hF0 : (a == 0xF0 && decide (b < 0x90)) = true
                      · simp only [hb, hF0, Bool.not_true, Bool.false_eq_true, ite_false, ite_true, U8.err.injEq] at h
                        subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]; exact ⟨by omega, by simp, by intro x hx; simp at hx; subst hx; omega⟩
                      · by_cases hF4 : (a != 0xF0 && a == 0xF4 && decide (b ≥ 0x90)) = true
                        · simp only [hb, hF0, hF4, Bool.not_true, Bool.false_eq_true, ite_false, ite_true, U8.err.injEq] at h
                          subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]; exact ⟨by omega, by simp, by intro x hx; simp at hx; subst hx; omega⟩
                        · by_cases hc : isCont c = true
                          · have hc1 := ((isCont_iff c).mp hc).1
                            by_cases hd : isCont d = true
                            · simp [hb, hF0, hF4, hc, hd] at h
                            · simp only [hb, hF0, hF4, hc, Bool.eq_false_iff.mpr hd, Bool.not_true,
                                Bool.false_eq_true, ite_false, Bool.not_false, ite_true, U8.err.injEq] at h
                              subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]
                              refine ⟨by omega, by simp, ?_⟩
                              intro x hx; simp at hx; rcases hx with rfl | rfl | rfl <;> omega
                          · simp only [hb, hF0, hF4, Bool.eq_false_iff.mpr hc, Bool.not_true,
                              Bool.false_eq_true, ite_false, Bool.not_false, ite_true, U8.err.injEq] at h
                            subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]
                            refine ⟨by omega, by simp, ?_⟩
                            intro x hx; simp at hx; rcases hx with rfl | rfl <;> omega
                    · simp only [Bool.eq_false_iff.mpr hb, Bool.not_false, ite_true, U8.err.injEq] at h
                      subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]; exact ⟨by omega, by simp, by intro x hx; simp at hx; subst hx; omega⟩
            · simp only [utf8Step, ite_eq_right h1, ite_eq_right h3, ite_eq_right h4, ite_eq_right h5,
                U8.err.injEq] at h
              subst h; dsimp only; simp only [show (1 : Nat) = 1 from rfl, ite_true, ite_false, show ¬(2 = 1) by decide, show ¬(3 = 1) by decide, show ¬(4 = 1) by decide]; exact ⟨by omega, by simp, by intro x hx; simp at hx; subst hx; omega⟩

private theorem escape_flatMap_seDecodeChar :
    ∀ l : List Nat, (∀ x ∈ l, 0x80 ≤ x ∧ x < 256) →
      (l.map (· + 0xDC00)).flatMap seDecodeChar = l
  | [], _ => rfl
  | x :: xs, hl => by
    obtain ⟨h1, h2⟩ := hl x List.mem_cons_self
    have hs : isSurrogate (x + 0xDC00) = true := by
      simp only [isSurrogate, Bool.and_eq_true, decide_eq_true_eq]; omega
    simp only [List.map_cons, List.flatMap_cons, seDecodeChar, hs, ite_true,
      List.singleton_append, show x + 0xDC00 - 0xDC00 = x by omega]
    exact congrArg (x :: ·) (escape_flatMap_seDecodeChar xs (fun y hy => hl y (List.mem_cons_of_mem _ hy)))

private theorem utf8DecodeLoop_surrogateescape_err (input : Bytes) (fuel pos : Nat)
    (a : Nat) (t : List Nat) (out : Str) (n : Nat)
    (hv : Bytes.Valid (a :: t)) (hf : (a :: t).length < fuel + 1)
    (hp : pos + (a :: t).length = input.length)
    (hn1 : 1 ≤ n) (hn2 : n ≤ (a :: t).length)
    (hge : ∀ x ∈ (a :: t).take n, 0x80 ≤ x)
    (hstep_eq : utf8DecodeLoop input .surrogateescape false (fuel + 1) pos (a :: t) out =
      utf8DecodeLoop input .surrogateescape false fuel (pos + n) ((a :: t).drop n)
        (out ++ ((a :: t).take n).map (· + 0xDC00)))
    (ih : ∀ pos rest out, Bytes.Valid rest → rest.length < fuel → pos + rest.length = input.length →
      ∃ w, utf8DecodeLoop input .surrogateescape false fuel pos rest out =
        .ok (out ++ w, input.length) ∧
        (∀ c ∈ w, isSurrogate c = false ∨ (0xDC80 ≤ c ∧ c ≤ 0xDCFF)) ∧
        w.flatMap seDecodeChar = rest) :
    ∃ w, utf8DecodeLoop input .surrogateescape false (fuel + 1) pos (a :: t) out =
      .ok (out ++ w, input.length) ∧
      (∀ c ∈ w, isSurrogate c = false ∨ (0xDC80 ≤ c ∧ c ≤ 0xDCFF)) ∧
      w.flatMap seDecodeChar = a :: t := by
  have hdrop_v : Bytes.Valid ((a :: t).drop n) := fun x hx => hv x (List.mem_of_mem_drop hx)
  have hdrop_len : ((a :: t).drop n).length = (a :: t).length - n := List.length_drop
  obtain ⟨w, hw, hok, hfm⟩ := ih (pos + n) ((a :: t).drop n)
    (out ++ ((a :: t).take n).map (· + 0xDC00)) hdrop_v (by omega) (by omega)
  refine ⟨((a :: t).take n).map (· + 0xDC00) ++ w, by rw [hstep_eq, hw, List.append_assoc], ?_, ?_⟩
  · intro c hc
    rw [List.mem_append] at hc
    rcases hc with hc | hc
    · right
      rcases List.mem_map.mp hc with ⟨x, hx, rfl⟩
      have := hge x hx; have := hv x (List.mem_of_mem_take hx); omega
    · exact hok c hc
  · rw [List.flatMap_append,
      escape_flatMap_seDecodeChar _ (fun x hx => ⟨hge x hx, hv x (List.mem_of_mem_take hx)⟩),
      hfm, List.take_append_drop]

private theorem utf8DecodeLoop_surrogateescape (input : Bytes) :
    ∀ (fuel pos : Nat) (rest : List Nat) (out : Str),
      Bytes.Valid rest → rest.length < fuel → pos + rest.length = input.length →
      ∃ w, utf8DecodeLoop input .surrogateescape false fuel pos rest out =
        .ok (out ++ w, input.length) ∧
        (∀ c ∈ w, isSurrogate c = false ∨ (0xDC80 ≤ c ∧ c ≤ 0xDCFF)) ∧
        w.flatMap seDecodeChar = rest := by
  intro fuel
  induction fuel with
  | zero => intro _ _ _ _ hf _; omega
  | succ fuel ih =>
    intro pos rest out hv hf hp
    cases rest with
    | nil =>
      simp only [List.length_nil, Nat.add_zero] at hp
      exact ⟨[], by simp only [utf8DecodeLoop, hp, List.append_nil], by simp, by simp⟩
    | cons a t =>
      cases hs : utf8Step (a :: t) with
      | char ch n =>
        obtain ⟨hn1, hn2, hns, henc⟩ := utf8Step_se_char (a :: t) ch n hs
        have hdrop_v : Bytes.Valid ((a :: t).drop n) := fun x hx => hv x (List.mem_of_mem_drop hx)
        have hdrop_len : ((a :: t).drop n).length = (a :: t).length - n := List.length_drop
        obtain ⟨w, hw, hok, hfm⟩ := ih (pos + n) ((a :: t).drop n) (out ++ [ch]) hdrop_v (by omega) (by omega)
        refine ⟨ch :: w, ?_, ?_, ?_⟩
        · simp only [utf8DecodeLoop, hs, hw, List.append_assoc, List.singleton_append]
        · intro c hc
          simp only [List.mem_cons] at hc
          rcases hc with h | hc
          · rw [h]; exact Or.inl hns
          · exact hok c hc
        · simp only [List.flatMap_cons, seDecodeChar, hns, Bool.false_eq_true, ite_false, henc, hfm,
            List.take_append_drop]
      | stop =>
        have hge := utf8Step_se_stop (a :: t) hs
        have hlen_eq : input.length - pos = (a :: t).length := by omega
        exact utf8DecodeLoop_surrogateescape_err input fuel pos a t out (a :: t).length hv hf hp
          (by simp) (Nat.le_refl _) (by simpa using hge)
          (by simp only [utf8DecodeLoop, hs, Bool.false_eq_true, ite_false, hlen_eq,
              show pos + (a :: t).length = input.length from hp]) ih
      | err code =>
        obtain ⟨hn1, hn2, hge⟩ := utf8Step_se_err (a :: t) code hs
        cases code with
        | zero => simp at hn1
        | succ k =>
          cases k with
          | zero =>
            exact utf8DecodeLoop_surrogateescape_err input fuel pos a t out 1 hv hf hp
              (by omega) (by simp) (by simpa using hge)
              (by simp only [utf8DecodeLoop, hs, Nat.add_sub_cancel_left]) ih
          | succ m =>
            exact utf8DecodeLoop_surrogateescape_err input fuel pos a t out (m + 1) hv hf hp
              (by omega) (by simpa using hn2) (by simpa using hge)
              (by simp only [utf8DecodeLoop, hs, Bool.and_false, Bool.false_and, Bool.false_eq_true, ite_false,
                  show pos + (m + 2) - 1 = pos + (m + 1) by omega,
                  show pos + (m + 1) - pos = m + 1 by omega]) ih

theorem surrogateEscapeRoundTrip_proven : SurrogateEscapeRoundTrip := by
  intro b hb
  obtain ⟨w, hw, hok, hfm⟩ := utf8DecodeLoop_surrogateescape b (b.length + 1) 0 b [] hb (by omega) (by omega)
  refine ⟨w, ?_, ?_⟩
  · simp only [utf8Decode, hw, List.nil_append, bind, Except.bind]
  · unfold utf8Encode
    have he := utf8EncodeLoop_surrogateescape w (w.length + 1) 0 w [] hok (by omega)
    simpa [hfm] using he

/-! ## 3. `Utf7RoundTrip` -/

private theorem b64Char_isB64 {v : Nat} (hv : v < 64) : isB64 (b64Char v) = true := by
  have : ∀ v < 64, isB64 (b64Char v) = true := by decide
  exact this v hv

private theorem b64Val_b64Char {v : Nat} (hv : v < 64) : b64Val (b64Char v) = v := by
  have : ∀ v < 64, b64Val (b64Char v) = v := by decide
  exact this v hv

private def b64Digits (W n : Nat) : Bytes :=
  (List.range n).map fun i => b64Char (W / 2 ^ (6 * (n - 1 - i)) % 64)

private theorem b64Digits_succ (W n : Nat) :
    b64Digits W (n + 1) = b64Digits (W / 64) n ++ [b64Char (W % 64)] := by
  unfold b64Digits
  rw [List.range_succ, List.map_append, List.map_singleton]
  congr 1
  · apply List.map_congr_left
    intro i hi
    rw [List.mem_range] at hi
    have e : 6 * (n - i) = 6 + 6 * (n - 1 - i) := by omega
    rw [show n + 1 - 1 - i = n - i by omega, e, Nat.pow_add, ← Nat.div_div_eq_div_mul]
  · simp

private theorem runValue_b64Digits :
    ∀ (n W : Nat), W < 2 ^ (6 * n) → runValue (b64Digits W n) = W := by
  intro n
  induction n with
  | zero =>
    intro W hW
    simp [b64Digits, runValue]
    omega
  | succ n ih =>
    intro W hW
    rw [b64Digits_succ, runValue_snoc]
    have hW' : W / 64 < 2 ^ (6 * n) := by
      have : 2 ^ (6 * (n + 1)) = 2 ^ (6 * n) * 64 := by
        rw [show 6 * (n + 1) = 6 * n + 6 by omega, Nat.pow_add]
      rw [this] at hW
      omega
    rw [ih (W / 64) hW', b64Val_b64Char (Nat.mod_lt W (by decide))]
    omega

private theorem unitsValue_lt_rev :
    ∀ (r : List Nat), (∀ u ∈ r, u < 65536) → unitsValue r.reverse < 2 ^ (16 * r.length) := by
  intro r
  induction r with
  | nil => intro _; simp [unitsValue]
  | cons u us ih =>
    intro h
    rw [List.reverse_cons, unitsValue_snoc, List.length_cons]
    have h1 := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    have h2 := h u List.mem_cons_self
    rw [show 16 * (us.length + 1) = 16 * us.length + 16 by omega, Nat.pow_add,
      show (2 : Nat) ^ 16 = 65536 from rfl]
    omega

private theorem unitsValue_lt (us : List Nat) (h : ∀ u ∈ us, u < 65536) :
    unitsValue us < 2 ^ (16 * us.length) := by
  have := unitsValue_lt_rev us.reverse (fun x hx => h x (List.mem_reverse.mp hx))
  simpa using this

private theorem unitsValue_extract_rev :
    ∀ (r : List Nat) (k : Nat), (∀ u ∈ r, u < 65536) → k < r.length →
      unitsValue r.reverse / 2 ^ (16 * (r.length - 1 - k)) % 65536 = r.reverse.getD k 0 := by
  intro r
  induction r with
  | nil => intro _ _ hk; simp at hk
  | cons u us ih =>
    intro k h hk
    rw [List.length_cons] at hk ⊢
    rw [List.reverse_cons, unitsValue_snoc]
    by_cases hlast : k = us.length
    · subst hlast
      have hu := h u List.mem_cons_self
      simp [List.getD_eq_getElem?_getD, List.getElem?_append_right (by simp : us.reverse.length ≤ us.length), hu]
    · have hk' : k < us.length := by omega
      have hu := h u List.mem_cons_self
      have e : 16 * (us.length + 1 - 1 - k) = 16 + 16 * (us.length - 1 - k) := by omega
      rw [e, Nat.pow_add, ← Nat.div_div_eq_div_mul,
        show (2 : Nat) ^ 16 = 65536 from rfl,
        show (unitsValue us.reverse * 65536 + u) / 65536 = unitsValue us.reverse by omega,
        ih k (fun x hx => h x (List.mem_cons_of_mem _ hx)) hk']
      simp [List.getD_eq_getElem?_getD, List.getElem?_append_left (by simp [hk'] : k < us.reverse.length)]

private theorem unitsValue_extract (us : List Nat) (k : Nat) (h : ∀ u ∈ us, u < 65536)
    (hk : k < us.length) :
    unitsValue us / 2 ^ (16 * (us.length - 1 - k)) % 65536 = us.getD k 0 := by
  have := unitsValue_extract_rev us.reverse k (fun x hx => h x (List.mem_reverse.mp hx))
    (by simpa using hk)
  simpa using this

private theorem specUnits_lt {c : Nat} (hc : c ≤ maxUnicode) : ∀ u ∈ specUnits c, u < 65536 := by
  have hm : maxUnicode = 0x10FFFF := rfl
  rw [hm] at hc
  unfold specUnits
  by_cases h : c < 0x10000
  · rw [ite_eq_left h]
    intro u hu
    simp only [List.mem_singleton] at hu
    omega
  · rw [ite_eq_right h]
    intro u hu
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hu
    rcases hu with h1 | h1 <;> rw [h1] <;> omega

private theorem encRun_props (run : Str) (hv : ∀ c ∈ run, c ≤ maxUnicode) (hne : run ≠ []) :
    let us := run.flatMap specUnits
    let er := encRun run
    er ≠ [] ∧ (∀ c ∈ er, isB64 c = true) ∧
    runUnits er = us ∧ runLeft er < 6 ∧ runPadOk er = true := by
  intro us er
  have hus_lt : ∀ u ∈ us, u < 65536 := by
    intro u hu
    rcases List.mem_flatMap.mp hu with ⟨c, hc, hu⟩
    exact specUnits_lt (hv c hc) u hu
  have hus_ne : us ≠ [] := by
    cases run with
    | nil => exact absurd rfl hne
    | cons c cs =>
      simp only [us, List.flatMap_cons]
      intro h
      have := (List.append_eq_nil_iff.mp h).1
      unfold specUnits at this
      split at this <;> simp at this
  let m := us.length
  let n := (16 * m + 5) / 6
  let pad := 6 * n - 16 * m
  let W := unitsValue us * 2 ^ pad
  have hm_pos : 1 ≤ m := List.length_pos_iff.mpr hus_ne
  have hn_bounds : 16 * m ≤ 6 * n ∧ 6 * n < 16 * m + 6 := by omega
  have hpad_lt : pad < 6 := by omega
  have her_eq : er = b64Digits W n := rfl
  have her_len : er.length = n := by simp [her_eq, b64Digits]
  have hW_lt : W < 2 ^ (6 * n) := by
    have h1 := unitsValue_lt us hus_lt
    have e : 2 ^ (6 * n) = 2 ^ (16 * m) * 2 ^ pad := by
      rw [← Nat.pow_add]; congr 1; omega
    rw [e]
    exact Nat.mul_lt_mul_of_pos_right h1 (Nat.two_pow_pos pad)
  have hrv : runValue er = W := by rw [her_eq]; exact runValue_b64Digits n W hW_lt
  have hleft : runLeft er = pad := by
    unfold runLeft; rw [her_len]; omega
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro h; have := congrArg List.length h; rw [her_len] at this; simp at this; omega
  · intro c hc
    rw [her_eq, b64Digits] at hc
    rcases List.mem_map.mp hc with ⟨i, _, rfl⟩
    exact b64Char_isB64 (Nat.mod_lt _ (by decide))
  · unfold runUnits
    rw [her_len, hrv]
    have hdiv : 6 * n / 16 = m := by omega
    rw [hdiv]
    apply List.ext_getElem
    · simp [m]
    · intro k hk1 hk2
      simp only [List.getElem_map, List.getElem_range]
      have e : 6 * n - 16 * (k + 1) = pad + 16 * (m - 1 - k) := by omega
      rw [e, Nat.pow_add, ← Nat.div_div_eq_div_mul, Nat.mul_div_cancel _ (Nat.two_pow_pos pad)]
      rw [unitsValue_extract us k hus_lt (by omega)]
      simp [List.getD_eq_getElem?_getD, hk2]
  · rw [hleft]; exact hpad_lt
  · unfold runPadOk
    rw [hleft, hrv]
    have hmod : W % 2 ^ pad = 0 := by simp [W]
    simp [hpad_lt, hmod]

private theorem pairUp_specUnits :
    ∀ (s : Str), (∀ c ∈ s, c ≤ maxUnicode ∧ isSurrogate c = false) →
      pairUp (s.flatMap specUnits) = (s, none) := by
  intro s
  induction s with
  | nil => intro _; rfl
  | cons c cs ih =>
    intro hs
    obtain ⟨hc_max, hc_ns⟩ := hs c List.mem_cons_self
    have hm : maxUnicode = 0x10FFFF := rfl
    have hcs := ih (fun x hx => hs x (List.mem_cons_of_mem _ hx))
    have hns : ¬ (0xD800 ≤ c ∧ c ≤ 0xDFFF) := by
      simp only [isSurrogate, Bool.and_eq_false_iff, decide_eq_false_iff_not] at hc_ns
      omega
    simp only [List.flatMap_cons, specUnits]
    by_cases hbmp : c < 0x10000
    · rw [ite_eq_left hbmp, List.singleton_append]
      have hnh : specHigh c = false := by simp [specHigh]; omega
      cases hfl : cs.flatMap specUnits with
      | nil =>
        rw [hfl] at hcs
        simp only [pairUp] at hcs
        have : cs = [] := (Prod.mk.inj hcs).1.symm
        subst this
        simp [pairUp, hnh]
      | cons v t =>
        rw [hfl] at hcs
        simp [pairUp, hnh, hcs]
    · rw [ite_eq_right hbmp, List.cons_append, List.singleton_append]
      have hh : specHigh (0xD800 + (c - 0x10000) / 0x400) = true := by simp [specHigh]; omega
      have hl : specLow (0xDC00 + (c - 0x10000) % 0x400) = true := by simp [specLow]; omega
      have hj : specJoin (0xD800 + (c - 0x10000) / 0x400) (0xDC00 + (c - 0x10000) % 0x400) = c := by
        unfold specJoin; omega
      simp [pairUp, hh, hl, hj, hcs]

private theorem u7EncSpec_head_dir {c : Nat} {t : Str} (hd : specDirect c = true)
    (hne43 : c ≠ 43) : u7EncSpec (c :: t) = c :: u7EncSpec t := by
  rw [u7EncSpec]
  simp [hne43, hd]

private theorem u7EncSpec_head_plus {t : Str} :
    u7EncSpec (43 :: t) = 43 :: 45 :: u7EncSpec t := by
  rw [u7EncSpec]
  simp

private theorem takeWhile_append_of_all {α : Type} (p : α → Bool) (l1 l2 : List α)
    (h1 : ∀ x ∈ l1, p x = true) (h2 : ∀ d, l2.head? = some d → p d = false) :
    (l1 ++ l2).takeWhile p = l1 ∧ (l1 ++ l2).dropWhile p = l2 := by
  induction l1 with
  | nil =>
    cases l2 with
    | nil => simp
    | cons d ds =>
      have hd := h2 d rfl
      simp [List.takeWhile, List.dropWhile, hd]
  | cons x xs ih =>
    have hx := h1 x List.mem_cons_self
    obtain ⟨ht, hd⟩ := ih (fun y hy => h1 y (List.mem_cons_of_mem _ hy))
    simp [List.takeWhile, List.dropWhile, hx, ht, hd]

private theorem u7Spec_u7EncSpec :
    ∀ (n pos : Nat) (s : Str), s.length ≤ n →
      (∀ c ∈ s, c ≤ maxUnicode ∧ isSurrogate c = false) →
      u7Spec true pos (u7EncSpec s) = .done s (pos + (u7EncSpec s).length) := by
  intro n
  induction n with
  | zero =>
    intro pos s hn _
    cases s with
    | nil => simp [u7EncSpec, u7Spec]
    | cons _ _ => simp at hn
  | succ n ih =>
    intro pos s hn hs
    cases s with
    | nil => simp [u7EncSpec, u7Spec]
    | cons c t =>
      simp only [List.length_cons] at hn
      by_cases h43 : c = 43
      · subst h43
        rw [u7EncSpec_head_plus]
        rw [u7Spec]
        simp only [ite_true, List.head?_cons, Option.some.injEq, List.drop_succ_cons, List.drop_zero]
        rw [ih (pos + 2) t (by omega) (fun x hx => hs x (List.mem_cons_of_mem _ hx))]
        simp only [U7Res.prepend, List.singleton_append, List.length_cons]
        congr 1; omega
      · by_cases hdir : specDirect c = true
        · have hle : c ≤ 127 := by have := specDirect_lt hdir; omega
          rw [u7EncSpec_head_dir hdir h43]
          rw [u7Spec]
          simp only [ite_eq_right h43, ite_eq_left hle]
          rw [ih (pos + 1) t (by omega) (fun x hx => hs x (List.mem_cons_of_mem _ hx))]
          simp only [U7Res.prepend, List.singleton_append, List.length_cons]
          congr 1; omega
        · have hdirf : specDirect c = false := Bool.eq_false_iff.mpr hdir
          let run := (c :: t).takeWhile (fun x => !specDirect x)
          let rest := (c :: t).dropWhile (fun x => !specDirect x)
          have hsplit : run ++ rest = c :: t := List.takeWhile_append_dropWhile
          have hrun_ne : run ≠ [] := by simp [run, List.takeWhile, hdirf]
          have hrun_pos : 1 ≤ run.length := List.length_pos_iff.mpr hrun_ne
          have hrest_len : rest.length ≤ n := by
            have := congrArg List.length hsplit
            simp only [List.length_append, List.length_cons] at this
            omega
          have hrun_s : ∀ x ∈ run, x ≤ maxUnicode ∧ isSurrogate x = false := by
            intro x hx; apply hs x; rw [← hsplit]; exact List.mem_append_left _ hx
          have hrest_s : ∀ x ∈ rest, x ≤ maxUnicode ∧ isSurrogate x = false := by
            intro x hx; apply hs x; rw [← hsplit]; exact List.mem_append_right _ hx
          obtain ⟨her_ne, her_b64, her_units, her_left, her_pad⟩ :=
            encRun_props run (fun x hx => (hrun_s x hx).1) hrun_ne
          have hpair : pairUp (runUnits (encRun run)) = (run, none) := by
            rw [her_units]; exact pairUp_specUnits run hrun_s
          have hisB64_43 : isB64 43 = true := by decide
          have hisB64_45 : isB64 45 = false := by decide
          have htail_head : ∀ d0, (dashAfter rest ++ u7EncSpec rest).head? = some d0 → isB64 d0 = false := by
            intro d0 hd0
            cases hrt : rest with
            | nil =>
              simp only [hrt, dashAfter, List.head?_nil, u7EncSpec, List.append_nil,
                List.head?_cons, Option.some.injEq] at hd0
              subst hd0; exact hisB64_45
            | cons d ds =>
              have hd_dir : specDirect d = true := by
                have := dropWhile_head (p := fun x => !specDirect x) (l := c :: t) hrt
                simp at this; exact this
              by_cases hb : (isB64 d || d == 45) = true
              · simp only [hrt, dashAfter, List.head?_cons, hb, ite_true, List.singleton_append,
                  Option.some.injEq] at hd0
                subst hd0; exact hisB64_45
              · have hbf : (isB64 d || d == 45) = false := Bool.eq_false_iff.mpr hb
                simp only [Bool.or_eq_false_iff, beq_eq_false_iff_ne] at hbf
                have hd43 : d ≠ 43 := fun h => by rw [h] at hbf; exact absurd (hbf.1.symm.trans hisB64_43) Bool.false_ne_true
                have hd45 : (d == 45) = false := beq_eq_false_iff_ne.mpr hbf.2
                simp only [hrt, dashAfter, List.head?_cons, hbf.1, hd45, Bool.false_or,
                  Bool.false_eq_true, ite_false, List.nil_append, u7EncSpec_head_dir hd_dir hd43,
                  List.head?_cons, Option.some.injEq] at hd0
                subst hd0; exact hbf.1
          obtain ⟨htw, hdw⟩ := takeWhile_append_of_all isB64 (encRun run) (dashAfter rest ++ u7EncSpec rest)
            her_b64 htail_head
          have her_head_ne45 : (encRun run ++ (dashAfter rest ++ u7EncSpec rest)).head? ≠ some 45 := by
            cases her : encRun run with
            | nil => exact absurd her her_ne
            | cons b bs =>
              simp only [List.cons_append, List.head?_cons, ne_eq, Option.some.injEq]
              intro hb; subst hb
              have := her_b64 45 (by simp [her])
              rw [hisB64_45] at this; cases this
          have her_head_b64 : (encRun run ++ (dashAfter rest ++ u7EncSpec rest)).head?.map isB64 ≠ some false := by
            cases her : encRun run with
            | nil => exact absurd her her_ne
            | cons b bs =>
              simp [her_b64 b (by simp [her])]
          have henc_eq : u7EncSpec (c :: t) = 43 :: (encRun run ++ (dashAfter rest ++ u7EncSpec rest)) := by
            rw [u7EncSpec]
            simp [h43, hdirf, run, rest, List.append_assoc]
          rw [henc_eq, u7Spec]
          simp only [ite_true, ite_eq_right her_head_ne45, ite_eq_right her_head_b64]
          simp only [htw]
          have hno6 : ¬ (6 ≤ runLeft (encRun run)) := by omega
          cases hrt : rest with
          | nil =>
            rw [hrt] at hdw
            have henil : u7EncSpec [] = [] := by simp [u7EncSpec]
            simp only [dashAfter, List.head?_nil, henil, List.append_nil] at hdw ⊢
            split
            · rename_i hnil; simp only [henil, List.append_nil] at hnil; rw [hdw] at hnil; cases hnil
            · rename_i t0 rest' hcons
              simp only [henil, List.append_nil] at hcons
              rw [hdw] at hcons
              obtain ⟨rfl, rfl⟩ := List.cons.inj hcons
              simp only [ite_eq_right hno6, her_pad, Bool.not_true, Bool.false_eq_true, ite_false,
                ite_true, runText, hpair, List.append_nil]
              rw [u7Spec]
              simp only [U7Res.prepend, List.append_nil]
              rw [hrt, List.append_nil] at hsplit
              rw [hsplit]
              simp only [List.length_cons, List.length_append, List.length_nil]
              congr 1
          | cons d ds =>
            have hd_dir : specDirect d = true := by
              have := dropWhile_head (p := fun x => !specDirect x) (l := c :: t) hrt
              simp at this; exact this
            by_cases hb : (isB64 d || d == 45) = true
            · rw [hrt] at hdw
              simp only [dashAfter, List.head?_cons, hb, ite_true, List.singleton_append] at hdw ⊢
              split
              · rename_i hnil
                simp only [hb, ite_true, List.singleton_append] at hnil
                rw [hdw] at hnil; cases hnil
              · rename_i t0 rest' hcons
                simp only [hb, ite_true, List.singleton_append] at hcons
                rw [hdw] at hcons
                obtain ⟨rfl, rfl⟩ := List.cons.inj hcons
                simp only [ite_eq_right hno6, her_pad, Bool.not_true, Bool.false_eq_true, ite_false,
                  ite_true, runText, hpair, List.append_nil]
                rw [ih (pos + (encRun run).length + 2) (d :: ds) (by rw [hrt] at hrest_len; exact hrest_len)
                  (by rw [hrt] at hrest_s; exact hrest_s)]
                simp only [U7Res.prepend]
                rw [← hrt, hsplit]
                simp only [List.length_cons, List.length_append, List.length_singleton]
                congr 1; omega
            · have hbf : (isB64 d || d == 45) = false := Bool.eq_false_iff.mpr hb
              simp only [Bool.or_eq_false_iff, beq_eq_false_iff_ne] at hbf
              have hd43 : d ≠ 43 := fun h => by rw [h] at hbf; exact absurd (hbf.1.symm.trans hisB64_43) Bool.false_ne_true
              have hd45 : (d == 45) = false := beq_eq_false_iff_ne.mpr hbf.2
              have hrest_enc := u7EncSpec_head_dir (t := ds) hd_dir hd43
              rw [hrt] at hdw
              simp only [dashAfter, List.head?_cons, hbf.1, hd45, Bool.false_or,
                Bool.false_eq_true, ite_false, List.nil_append, hrest_enc] at hdw ⊢
              split
              · rename_i hnil
                simp only [hbf.1, hd45, Bool.false_or, Bool.false_eq_true, ite_false,
                  List.nil_append, hrest_enc] at hnil
                rw [hdw] at hnil; cases hnil
              · rename_i t0 rest' hcons
                simp only [hbf.1, hd45, Bool.false_or, Bool.false_eq_true, ite_false,
                  List.nil_append, hrest_enc] at hcons
                rw [hdw] at hcons
                obtain ⟨rfl, rfl⟩ := List.cons.inj hcons
                simp only [ite_eq_right hno6, her_pad, Bool.not_true, Bool.false_eq_true, ite_false,
                  ite_eq_right hbf.2, runText, hpair, List.append_nil]
                rw [← hrest_enc]
                rw [ih (pos + (encRun run).length + 1) (d :: ds) (by rw [hrt] at hrest_len; exact hrest_len)
                  (by rw [hrt] at hrest_s; exact hrest_s)]
                simp only [U7Res.prepend]
                rw [← hrt, hsplit]
                simp only [List.length_cons, List.length_append, List.length_nil]
                congr 1; omega

theorem utf7RoundTrip_proven : Utf7RoundTrip := by
  intro s hv hns
  have henc : utf7Encode s = u7EncSpec s := utf7Encode_spec s hv
  rw [henc]
  let b := u7EncSpec s
  have hdec : utf7Decode b .strict true = utf7DecodeX b (.std .strict) true (3 * b.length + 3) := by
    unfold utf7Decode utf7DecodeX
    split
    · rfl
    · rw [utf7LoopX_std]
      cases utf7Loop b .strict false (3 * b.length + 3) 0 b {} [] with
      | error e => rfl
      | ok r => rfl
  rw [hdec, utf7DecodeStrict_proven b true (3 * b.length + 3) (by omega)]
  have hs : ∀ c ∈ s, c ≤ maxUnicode ∧ isSurrogate c = false := fun c hc => ⟨hv c hc, hns c hc⟩
  have hspec := u7Spec_u7EncSpec s.length 0 s (Nat.le_refl _) hs
  rw [show u7Spec true 0 b = .done s b.length by simpa [b] using hspec]

end PyLean.UnicodeObj
