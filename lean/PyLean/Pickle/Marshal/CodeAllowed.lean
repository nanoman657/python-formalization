import PyLean.Pickle.Marshal.Entry

/-!
# `allow_code`: where the two reads of one input part

`PyMarshal_ReadObjectFromString` is `marshal.loads` with `rf.allow_code = 1` (marshal.c:1913), so it
never gives `ValueError: unmarshalling code objects is disallowed`, which only `TYPE_CODE` with
`allow_code = 0` raises (:1590). This file states it for **every input**, not for the byte `c`
alone: the run of the reader with `allow_code = 0` on any input is either exactly the run with
`allow_code = 1`, or it ends in that error. Before the first `TYPE_CODE` byte the two runs are the
same computation (`cfg.allowCode` is read in one place), and the first one the `false` run meets
ends it.
-/

namespace PyLean.Pickle.Marshal
open PyLean

/-- `ValueError: unmarshalling code objects is disallowed`. -/
abbrev disallowedExc : PyExc := .valueError "unmarshalling code objects is disallowed"

/-- From every state, the run of `m₁` is the run of `m₂` or the disallowed error. -/
def Alt {α : Type} (m₁ m₂ : RM α) : Prop :=
  ∀ s, m₁.run s = m₂.run s ∨ m₁.run s = .error disallowedExc

theorem Alt.refl {α : Type} (m : RM α) : Alt m m := fun _ => Or.inl rfl

theorem Alt.bnd {α β : Type} {m₁ m₂ : RM α} {f₁ f₂ : α → RM β} (hm : Alt m₁ m₂)
    (hf : ∀ a, Alt (f₁ a) (f₂ a)) : Alt (m₁ >>= f₁) (m₂ >>= f₂) := by
  intro s
  rw [StateT.run_bind, StateT.run_bind]
  rcases hm s with h | h
  · rw [h]
    cases hr : m₂.run s with
    | error e => left; rfl
    | ok p => exact hf p.1 p.2
  · rw [h]; right; rfl

theorem Alt.ite {α : Type} {c : Prop} [Decidable c] {a₁ a₂ b₁ b₂ : RM α} (ha : Alt a₁ a₂)
    (hb : Alt b₁ b₂) : Alt (if c then a₁ else b₁) (if c then a₂ else b₂) := by
  by_cases hc : c <;> simp only [hc, ite_true, ite_false] <;> assumption

theorem Alt.dite {α : Type} {c : Prop} [Decidable c] {a₁ a₂ : c → RM α} {b₁ b₂ : ¬ c → RM α}
    (ha : ∀ h, Alt (a₁ h) (a₂ h)) (hb : ∀ h, Alt (b₁ h) (b₂ h)) :
    Alt (if h : c then a₁ h else b₁ h) (if h : c then a₂ h else b₂ h) := by
  by_cases hc : c
  · simp only [hc, dite_true]; exact ha hc
  · simp only [hc, dite_false]; exact hb hc

theorem Alt.mp {α β : Type} {m₁ m₂ : RM α} (f : α → β) (hm : Alt m₁ m₂) : Alt (f <$> m₁) (f <$> m₂) := by
  have e : ∀ m : RM α, (f <$> m) = (m >>= fun a => pure (f a)) := fun m => by funext s; rfl
  rw [e, e]
  exact Alt.bnd hm fun a => Alt.refl _

/-- The first thing the `false` run does at `TYPE_CODE` is raise. -/
theorem Alt.guardL {α : Type} {c : Prop} [Decidable c] (hc : c) {k : PUnit → RM α} {m₂ : RM α}
    {b : RM α} : Alt (if c then ((throw disallowedExc : RM PUnit) >>= k) else b) m₂ := by
  intro s
  right
  simp only [hc, ite_true]
  rfl

set_option hygiene false in
/-- Walks the two sides of an `Alt` goal together. -/
macro "nf_a" : tactic => `(tactic| repeat' (first
  | with_reducible exact Alt.refl _
  | with_reducible exact Alt.guardL (by simp)
  | with_reducible refine Alt.ite ?_ ?_
  | with_reducible refine Alt.dite (fun _ => ?_) (fun _ => ?_)
  | with_reducible refine Alt.bnd ?_ (fun _ => ?_)
  | with_reducible refine Alt.mp _ ?_
  | with_reducible exact ih1 _
  | with_reducible exact ih2 _ _ _
  | with_reducible exact ih3 _ _ _ _ _
  | with_reducible exact ih4 _ _
  | with_reducible exact ih5 _ _ _
  | with_reducible exact ih6 _
  | (split <;> (try subst_vars) <;> (try dsimp only))
  | dsimp only))

/-- The reader with `allow_code = 0` and with `allow_code = 1`. -/
abbrev cfgF (cfg : Cfg) : Cfg := { cfg with allowCode := false }
abbrev cfgT (cfg : Cfg) : Cfg := { cfg with allowCode := true }

theorem reader_alt (cfg : Cfg) : ∀ N : Nat,
    (∀ d, Alt (rObject (cfgF cfg) N d) (rObject (cfgT cfg) N d)) ∧
    (∀ d f n, Alt (readTuple (cfgF cfg) N d f n) (readTuple (cfgT cfg) N d f n)) ∧
    (∀ d a w i k, Alt (fillSlots (cfgF cfg) N d a w i k) (fillSlots (cfgT cfg) N d a w i k)) ∧
    (∀ d a, Alt (dictLoop (cfgF cfg) N d a) (dictLoop (cfgT cfg) N d a)) ∧
    (∀ d a k, Alt (setLoop (cfgF cfg) N d a k) (setLoop (cfgT cfg) N d a k)) ∧
    (∀ d, Alt (codeField (cfgF cfg) N d) (codeField (cfgT cfg) N d)) := by
  intro N
  induction N with
  | zero =>
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro d; unfold rObject; exact Alt.refl _
    · intro d f n; unfold readTuple; exact Alt.refl _
    · intro d a w i k; unfold fillSlots; exact Alt.refl _
    · intro d a; unfold dictLoop; exact Alt.refl _
    · intro d a k; unfold setLoop; exact Alt.refl _
    · intro d; unfold codeField; exact Alt.refl _
  | succ n ih =>
    obtain ⟨ih1, ih2, ih3, ih4, ih5, ih6⟩ := ih
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro d
      unfold rObject
      refine Alt.bnd (Alt.refl _) (fun code => ?_)
      generalize code % 128 = ty
      nf_a
    · intro d f n'
      unfold readTuple
      nf_a
    · intro d a w i k
      cases k with
      | zero => unfold fillSlots; exact Alt.refl _
      | succ k => unfold fillSlots; nf_a
    · intro d a
      unfold dictLoop
      nf_a
    · intro d a k
      cases k with
      | zero => unfold setLoop; exact Alt.refl _
      | succ k => unfold setLoop; nf_a
    · intro d
      unfold codeField
      nf_a

/-- **`allow_code` changes nothing but the `TYPE_CODE` error.** For every reader configuration and every
input, `marshal.loads(data, allow_code=False)` either gives exactly what
`PyMarshal_ReadObjectFromString` (`allow_code=True`) gives, or ends in `ValueError: unmarshalling code
objects is disallowed`. -/
def CodeAllowedOnly : Prop :=
  ∀ (cfg : Cfg) (data : List Nat),
    loads { cfg with allowCode := false } data = pyMarshalReadObjectFromString cfg data ∨
    loads { cfg with allowCode := false } data = .error disallowedExc

theorem codeAllowedOnly_proven : CodeAllowedOnly := by
  intro cfg data
  have hb : Alt (readObjectCore (cfgF cfg) (loadsFuel data)) (readObjectCore (cfgT cfg) (loadsFuel data)) := by
    unfold readObjectCore
    refine Alt.bnd (fun s => ?_) (fun _ => Alt.refl _)
    exact (reader_alt cfg (loadsFuel data)).1 0 s
  rw [show pyMarshalReadObjectFromString cfg data = loads (cfgT cfg) data from rfl,
    show loads { cfg with allowCode := false } data = loads (cfgF cfg) data from rfl, loads_eq, loads_eq]
  show (match cfg.audit (.loads data) with | .error e => (Except.error e : Py (Val × Heap)) | .ok () => loadsCore (cfgF cfg) data) =
      (match cfg.audit (.loads data) with | .error e => (Except.error e : Py (Val × Heap)) | .ok () => loadsCore (cfgT cfg) data) ∨
    (match cfg.audit (.loads data) with | .error e => (Except.error e : Py (Val × Heap)) | .ok () => loadsCore (cfgF cfg) data) =
      .error disallowedExc
  cases cfg.audit (.loads data) with
  | error e => left; rfl
  | ok u =>
    unfold loadsCore
    rcases hb { data } with h | h
    · left; rw [h]
    · right; rw [h]

end PyLean.Pickle.Marshal
