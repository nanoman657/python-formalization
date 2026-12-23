import PyLean.Datetime.OpenProps

/-!
Kernel-verified refutations of false-as-written open statements in `PyLean.Datetime`.
The registered `Prop` definitions in `OpenProps.lean` are unchanged; each witness exhibits
a missing precondition (`z1.oid = z2.oid → z1 = z2`, `obj.TzOk`).
-/

namespace PyLean.Datetime.OpenRefutations

open PyLean PyLean.Datetime

private def utcEnv : TzEnv where
  utcoffset i _ :=
    if i = 0 then .ok (.delta ⟨0, 0, 0⟩) else .ok (.delta ⟨0, 3600, 0⟩)
  dst _ _ := .ok .none
  tzname _ _ := .ok .none
  repr _ := "tz"

private theorem utcEnv_valid : utcEnv.Valid := by
  refine ⟨?_, ?_⟩
  · intro i a d h
    dsimp [utcEnv] at h
    split at h <;> cases h <;> decide
  · intro i a d h
    dsimp [utcEnv] at h
    cases h

/-- `DatetimeEqHash` omits the object-identity precondition `z1.oid = z2.oid → z1 = z2`:
two custom `Tz` values sharing `oid = 1` with different offsets compare equal by `sameTz`
yet hash through their distinct `utcoffset` implementations. -/
theorem datetimeEqHash_refuted : ¬ DatetimeEqHash := by
  intro h
  let z1 : Tz := ⟨1, .custom 0⟩
  let z2 : Tz := ⟨1, .custom 1⟩
  let a : DT := ⟨2020, 1, 1, 12, 0, 0, 0, 0, some z1⟩
  let b : DT := ⟨2020, 1, 1, 12, 0, 0, 0, 0, some z2⟩
  have ha : a.Valid := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, Or.inl rfl, trivial⟩
    · decide
    all_goals (dsimp [a]; omega)
  have hb : b.Valid := by
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, Or.inl rfl, trivial⟩
    · decide
    all_goals (dsimp [b]; omega)
  have heq : dtRichC utcEnv .eq a b = .ok true := by decide +kernel
  have hhash := h utcEnv a b utcEnv_valid ha hb heq
  have hne : dtHashKeyC utcEnv a ≠ dtHashKeyC utcEnv b := by decide +kernel
  exact hne hhash

/-- `StrftimeTwinsNoBareColon` omits `obj.TzOk`: a `timezone` with `oid = 0` and non-zero
offset `+01:00` is treated as `timezone.utc` in C (`makeSomezreplacementC`) while Python
calls `obj.utcoffset()` and emits `+01:00`. -/
theorem strftimeTwinsNoBareColon_refuted : ¬ StrftimeTwinsNoBareColon := by
  intro h
  let tz : Tz := ⟨0, .timezone ⟨0, 3600, 0⟩ none⟩
  let dt : DT := ⟨2020, 1, 1, 12, 0, 0, 0, 0, some tz⟩
  have hres := h utcEnv (.dt dt) ['%', 'Z'] [2020, 1, 1, 12, 0, 0, 2, 1, -1] 2020 false
    utcEnv_valid (by simp [NoBareColon]) (Or.inl rfl)
  have hpy : wrapStrftimePy utcEnv (.dt dt) ['%', 'Z']
      [2020, 1, 1, 12, 0, 0, 2, 1, -1] 2020 false = .ok "UTC+01:00".toList := by
    decide +kernel
  have hc : wrapStrftimeC utcEnv (.dt dt) ['%', 'Z']
      [2020, 1, 1, 12, 0, 0, 2, 1, -1] 2020 false = .ok "UTC".toList := by
    decide +kernel
  rw [hpy, hc] at hres
  simp [SameOutcome] at hres

end PyLean.Datetime.OpenRefutations
