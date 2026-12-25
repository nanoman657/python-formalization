import UserModels.QSForm

/-! The `FormParser` urlencoded properties, for the original and patched code. -/

namespace UserModels.QS

open UserModels

theorem strict_amp_nil (fs : Bool) (t : Bytes) :
    strictOK fs (AMP :: t) = (!fs && strictOK true t) := by
  have h := segments_amp [] t (by simp)
  simp only [List.nil_append] at h
  obtain ⟨a, b, hab⟩ : ∃ a b, segments t = a :: b := by
    cases hs : segments t with
    | nil => exact absurd hs (segments_ne_nil t)
    | cons a b => exact ⟨a, b, rfl⟩
  cases fs <;> simp [strictOK, pieces, h, hab]

theorem strict_piece (fs : Bool) (h t : Bytes) (hh : AMP ∉ h) (he : h ≠ []) :
    strictOK fs (h ++ AMP :: t) = (decide (EQ ∈ h) && strictOK true t) := by
  have hs := segments_amp h t hh
  obtain ⟨a, b, hab⟩ : ∃ a b, segments t = a :: b := by
    cases hs : segments t with
    | nil => exact absurd hs (segments_ne_nil t)
    | cons a b => exact ⟨a, b, rfl⟩
  cases fs <;> simp [strictOK, pieces, hs, hab, he, Bool.and_assoc]

theorem someEmpty (v : Bytes) : (if v = [] then some [] else some v) = some v := by
  split <;> simp [*]

theorem run_strict (lim : Limits) (s : Bytes) :
    ∀ (fs : Bool) (f : F), Clean f →
      run true true lim { st := .before, fs := fs, hv := false } f s =
        if strictOK fs s && fits lim f.count (pieces s) then some (f.out ++ (pieces s).map fieldOf)
        else none := by
  induction hn : s.length using Nat.strongRecOn generalizing s with
  | ind n ih =>
    subst hn
    intro fs f hf
    have fieldEq : ∀ p : Bytes,
        (if EQ ∈ p then (if val p = [] then some [] else some (val p)) else none) = (fieldOf p).2 := by
      intro p
      unfold fieldOf
      by_cases he : EQ ∈ p
      · by_cases hv : val p = [] <;> simp [he, hv]
      · simp [he]
    rcases splitAmp s with hs | ⟨h, t, rfl, hh⟩
    · by_cases he : s = []
      · subst he
        obtain ⟨-, -⟩ := hf
        cases fs <;> simp [run, steps, finalize, handleAll, pieces, segments, fits, strictOK]
      · have hp : pieces s = [s] := by simp [pieces, segments_noAmp s hs, he]
        have hok : strictOK fs s = decide (EQ ∈ s) := by
          cases fs <;> simp [strictOK, hp, segments_noAmp s hs]
        have hst := steps_field true fs false s he hs (fun _ => trivial)
        rw [hok, hp]
        by_cases hq : EQ ∈ s
        · have hfin : finalize true true (after s) = some [.stop (after s).hv] := by
            unfold finalize after; simp [hq]
          simp only [run, hst, hfin]
          rw [handle_field true lim s f hf []]
          simp only [if_true, fieldEq, someEmpty, fits_cons, hq, decide_true, Bool.true_and]
          cases (over lim.fields (f.count + 1) || over lim.size ((key s).length + (val s).length)) <;>
            simp [handleAll, fits, fieldOf, hq]
        · have hfin : finalize true true (after s) = none := by
            unfold finalize after; simp [hq]
          simp [run, hst, hfin, hq]
    · have hlen : t.length < (h ++ AMP :: t).length := by simp; omega
      have IH := ih t.length hlen t rfl true
      by_cases he : h = []
      · subst he
        have hp : pieces ([] ++ AMP :: t) = pieces t := by
          have := segments_amp [] t (by simp)
          simp only [List.nil_append] at this ⊢
          simp [pieces, this]
        rw [hp]
        simp only [List.nil_append, strict_amp_nil]
        cases fs
        · have : run true true lim { st := .before, fs := false, hv := false } f (AMP :: t)
              = run true true lim { st := .before, fs := true, hv := false } f t := by
            simp [run, steps, step, emit_nil]
          rw [this, IH f hf]
          simp
        · simp [run, steps, step]
      · have hp : pieces (h ++ AMP :: t) = h :: pieces t := by
          simp [pieces, segments_amp h t hh, he]
        have hst := steps_field true fs false h he hh (fun _ => trivial)
        rw [strict_piece fs h t hh he, hp]
        by_cases hq : EQ ∈ h
        · have hb : step true (after h) AMP
              = some ([.stop (after h).hv], { st := .before, fs := true, hv := true }) := by
            unfold after; simp [hq, step]
          have hrun : run true true lim { st := .before, fs := fs, hv := false } f (h ++ AMP :: t)
              = if over lim.fields (f.count + 1) || over lim.size ((key h).length + (val h).length)
                then none
                else run true true lim { st := .before, fs := true, hv := false }
                  { count := f.count + 1, size := (key h).length + (val h).length, name := [],
                    field := none, out := f.out ++ [fieldOf h] } t := by
            conv => lhs; unfold run
            rw [steps_append, hst]
            simp only [steps, hb]
            rw [run_hv true true lim false true t true]
            unfold run
            cases hr : steps true { st := .before, fs := true, hv := true } t with
            | none => simp [emit]
            | some r =>
              obtain ⟨es, p'⟩ := r
              simp only [emit, Option.map_some]
              cases hfin : finalize true true p' with
              | none => simp
              | some es' =>
                simp only [List.append_assoc, List.nil_append, List.cons_append]
                rw [handle_field true lim h f hf]
                simp only [if_true, fieldEq, someEmpty, hq]
                split <;> simp [fieldOf, hq]
          rw [hrun, fits_cons]
          cases h1 : (over lim.fields (f.count + 1) || over lim.size ((key h).length + (val h).length))
          · simp only [Bool.false_eq_true, if_false, Bool.not_false, Bool.true_and, hq, decide_true]
            rw [IH _ ⟨rfl, rfl⟩]
            simp [fieldOf]
          · simp
        · have hb : step true (after h) AMP = none := by
            unfold after; simp [hq, step, stepName, show AMP ≠ EQ by decide]
          simp [run, steps_append, hst, steps, hb, hq, emit]

/-! ## Properties -/

/-- Non-strict urlencoded parsing: however the body is split into writes, the
fields are the non-empty "&"-pieces, split at the first "=", with "name=" giving
an empty value and "name" giving `None`; `FormParser` raises exactly when
`MAX_FIELDS` or `MAX_FIELD_SIZE` is exceeded. -/
def FieldsSpec (fixed : Bool) : Prop :=
  ∀ (lim : Limits) (chunks : List Bytes),
    formFields fixed false lim chunks =
      if fits lim 0 (pieces chunks.flatten) then some ((pieces chunks.flatten).map fieldOf) else none

/-- Strict parsing accepts exactly the bodies with a "=" in every field and no
"&&", and gives them the same fields. -/
def StrictSpec (fixed : Bool) : Prop :=
  ∀ (lim : Limits) (chunks : List Bytes),
    formFields fixed true lim chunks =
      if strictOK false chunks.flatten && fits lim 0 (pieces chunks.flatten) then
        some ((pieces chunks.flatten).map fieldOf)
      else none

def QSFieldsOriginal : Prop := FieldsSpec false
def QSFieldsFixed : Prop := FieldsSpec true
def QSStrictOriginal : Prop := StrictSpec false
def QSStrictFixed : Prop := StrictSpec true

theorem qsFieldsFixed_proven : QSFieldsFixed := by
  intro lim chunks
  rw [formFields_eq_run, run_lenient lim _ false {} ⟨rfl, rfl⟩]
  simp

theorem qsStrictFixed_proven : QSStrictFixed := by
  intro lim chunks
  rw [formFields_eq_run, run_strict lim _ false {} ⟨rfl, rfl⟩]
  simp

/-- `b"a="` gives `None` instead of `b""`. -/
theorem qsFieldsOriginal_refuted : ¬ QSFieldsOriginal := by
  intro h
  have := h {} [[97, 61]]
  revert this; decide

/-- A strict parser accepts `b"a"`. -/
theorem qsStrictOriginal_refuted : ¬ QSStrictOriginal := by
  intro h
  have := h {} [[97]]
  revert this; decide

end UserModels.QS
