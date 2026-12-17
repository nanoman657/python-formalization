import PyLean.CoreLibs.Getopt.Statements

/-!
Proofs of `LongResolves` (`long_has_args`, Lib/getopt.py:177-202) and `LongValues` (`do_longs`,
Lib/getopt.py:155-172), over the model in `Model.lean`.
-/

namespace PyLean.CoreLibs.Getopt

/-- Removing the last `|q|` characters of a string that ends with `q` and putting `q` back gives the
string (`unique_match[:-2]` and `unique_match[:-1]` at Lib/getopt.py:198, 201). -/
theorem chopEnd_append {s q : Str} (h : endsWith s q = true) : chopEnd s q.length ++ q = s := by
  unfold endsWith at h
  obtain ⟨t, ht⟩ := List.isPrefixOf_iff_prefix.mp h
  have hs : s = t.reverse ++ q := by
    rw [← List.reverse_reverse s, ← ht, List.reverse_append, List.reverse_reverse]
  subst hs
  unfold chopEnd
  have hl : (t.reverse ++ q).length - q.length = t.reverse.length := by simp
  rw [hl, List.take_left' rfl]

theorem longResolves_proven : LongResolves := by
  refine ⟨fun opt lo h n hr => ?_, fun opt lo h n hr hn1 hn2 hn3 => ?_⟩
  · -- the resolved name is an entry of `lo`, with the suffix that `has_arg` says
    unfold longHasArgs at hr
    generalize hf : lo.filter (fun o => startsWith o opt) = poss at hr
    have hmem : ∀ x ∈ poss, x ∈ lo := fun x hx => by
      have : x ∈ lo.filter (fun o => startsWith o opt) := hf ▸ hx
      exact (List.mem_filter.mp this).1
    cases poss with
    | nil => cases hr
    | cons p ps =>
      dsimp only at hr
      split at hr
      · rename_i c1
        cases hr
        exact Or.inl ⟨rfl, hmem _ (List.contains_iff_mem.mp c1)⟩
      · split at hr
        · rename_i c2
          cases hr
          exact Or.inr (Or.inl ⟨rfl, hmem _ (List.contains_iff_mem.mp c2)⟩)
        · split at hr
          · rename_i c3
            cases hr
            exact Or.inr (Or.inr ⟨rfl, hmem _ (List.contains_iff_mem.mp c3)⟩)
          · split at hr
            · cases hr
            · rename_i hps
              have hps' : ps = [] := by simpa using hps
              subst hps'
              have hp : p ∈ lo := hmem p (by simp)
              split at hr
              · rename_i hq
                cases hr
                have e : chopEnd p 2 ++ cs "=?" = p := chopEnd_append hq
                refine Or.inr (Or.inr ⟨rfl, ?_⟩)
                rw [e]
                exact hp
              · rename_i hq
                split at hr
                · rename_i he
                  cases hr
                  have e : chopEnd p 1 ++ cs "=" = p := chopEnd_append he
                  refine Or.inr (Or.inl ⟨rfl, ?_⟩)
                  rw [e]
                  exact hp
                · cases hr
                  exact Or.inl ⟨rfl, hp⟩
  · -- uniqueness: with no exact, `=`, or `=?` entry, the prefix has exactly one possibility
    unfold longHasArgs at hr
    generalize hf : lo.filter (fun o => startsWith o opt) = poss at hr ⊢
    have hmem : ∀ x ∈ poss, x ∈ lo := fun x hx => by
      have : x ∈ lo.filter (fun o => startsWith o opt) := hf ▸ hx
      exact (List.mem_filter.mp this).1
    cases poss with
    | nil => cases hr
    | cons p ps =>
      dsimp only at hr
      split at hr
      · rename_i c1
        exact absurd (hmem _ (List.contains_iff_mem.mp c1)) hn1
      · split at hr
        · rename_i c2
          exact absurd (hmem _ (List.contains_iff_mem.mp c2)) hn2
        · split at hr
          · rename_i c3
            exact absurd (hmem _ (List.contains_iff_mem.mp c3)) hn3
          · split at hr
            · cases hr
            · rename_i hps
              have hps' : ps = [] := by simpa using hps
              subst hps'
              rfl

/-- `do_longs` (Lib/getopt.py:155-172), one clause per case: a required value is the text after `=`, or
else the next argument (consumed even when it starts with `-`), or else the error; an optional value
is `''` when there is no `=`; an option with no value rejects `=`. -/
theorem longValues_proven : LongValues := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro opts opt lo a rest n hsp hl
    simp [doLongs, hsp, hl, HasArg.truthy]
  · intro opts opt opt0 v lo args n hsp hl
    simp [doLongs, hsp, hl, HasArg.truthy]
  · intro opts opt lo args n hsp hl
    simp [doLongs, hsp, hl, HasArg.truthy]
  · intro opts opt opt0 v lo args n hsp hl
    simp [doLongs, hsp, hl, HasArg.truthy]
  · intro opts opt lo n hsp hl
    simp [doLongs, hsp, hl, HasArg.truthy]

end PyLean.CoreLibs.Getopt
