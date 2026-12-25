import UserModels.Dotenv.Parser

/-!
`parse_stream` loses no text, and the fuel of the model is never what stops it.
-/

namespace Dotenv.Parser

/-- A matcher splits its input. -/
def Splits (s : Str) (m : M) : Prop := m.chunk ++ m.rest = s

theorem splits_empty (s : Str) : Splits s ⟨[], s⟩ := rfl

theorem splits_star (p : Nat → Bool) (s : Str) : Splits s (starM p s) :=
  List.takeWhile_append_dropWhile

theorem splits_newline {s : Str} {m : M} (h : matchNewline s = some m) : Splits s m := by
  unfold matchNewline at h
  split at h <;> first | (cases h; rfl) | exact absurd h (by simp)

theorem splits_export (s : Str) : Splits s (reExport s) := by
  unfold reExport
  split
  · next hp =>
    obtain ⟨t, rfl⟩ := List.isPrefixOf_iff_prefix.mp hp
    have hd : (exportWord ++ t).drop 6 = t := List.drop_left' rfl
    simp only [hd]
    split
    · exact splits_empty _
    · unfold Splits
      simp [List.takeWhile_append_dropWhile]
  · exact splits_empty _

theorem splits_singleKey {s : Str} {m : M} {k : Str} (h : reSingleKey s = some (m, k)) :
    Splits s m := by
  unfold reSingleKey at h
  split at h
  · next r =>
    split at h
    · next r' hr =>
      dsimp only at h
      split at h
      · exact absurd h (by simp)
      · cases h
        unfold Splits
        have := List.takeWhile_append_dropWhile (p := fun c => c != 39) (l := r)
        rw [hr] at this
        simpa using this
    · exact absurd h (by simp)
  · exact absurd h (by simp)

theorem splits_unquotedKey {s : Str} {m : M} {k : Str} (h : reUnquotedKey s = some (m, k)) :
    Splits s m ∧ m.chunk ≠ [] := by
  unfold reUnquotedKey at h
  dsimp only at h
  split at h
  · exact absurd h (by simp)
  · next hk =>
    cases h
    exact ⟨List.takeWhile_append_dropWhile, by simpa using hk⟩

theorem splits_equal {s : Str} {m : M} (h : reEqual s = some m) : Splits s m := by
  unfold reEqual at h
  split at h
  · cases h
    unfold Splits
    simp [List.takeWhile_append_dropWhile]
  · exact absurd h (by simp)

theorem quotedBody_splits (q : Nat) : ∀ (s b t : Str),
    quotedBody q s = some (b, t) → s = b ++ q :: t := by
  intro s
  induction s using quotedBody.induct (q := q) with
  | case1 => intro b t h; simp [quotedBody] at h
  | case2 c hc =>
    intro b t h
    simp only [quotedBody, hc, if_true] at h
    cases h
    simp at hc ⊢
    exact hc
  | case3 c hc => intro b t h; simp [quotedBody, hc] at h
  | case4 c d r hc =>
    intro b t h
    simp only [quotedBody, hc, if_true] at h
    cases h
    simp at hc ⊢
    exact hc
  | case5 c d r hc h92 ih =>
    intro b t h
    simp only [quotedBody, hc, h92, Bool.false_eq_true, if_false, if_true, Option.map_eq_some_iff] at h
    obtain ⟨⟨b', t'⟩, h1, h2⟩ := h
    cases h2
    simp [ih _ _ h1]
  | case6 c d r hc h92 ih =>
    intro b t h
    simp only [quotedBody, hc, h92, Bool.false_eq_true, if_false, Option.map_eq_some_iff] at h
    obtain ⟨⟨b', t'⟩, h1, h2⟩ := h
    cases h2
    simp [ih _ _ h1]

theorem splits_quotedValue {q : Nat} {s : Str} {m : M} {g : Str}
    (h : reQuotedValue q s = some (m, g)) : Splits s m := by
  unfold reQuotedValue at h
  split at h
  · next c r =>
    split at h
    · next hc =>
      simp only [Option.map_eq_some_iff] at h
      obtain ⟨⟨b, t⟩, h1, h2⟩ := h
      cases h2
      have := quotedBody_splits q _ _ _ h1
      simp at hc
      unfold Splits
      simp [hc, this]
    · exact absurd h (by simp)
  · exact absurd h (by simp)

theorem splits_comment (s : Str) : Splits s (reComment s) := by
  unfold reComment
  split
  · next r hr =>
    unfold Splits
    have h1 := List.takeWhile_append_dropWhile (p := isHSpace) (l := s)
    rw [hr] at h1
    simpa [List.takeWhile_append_dropWhile] using h1
  · exact splits_empty _

theorem splits_endOfLine {s : Str} {m : M} (h : reEndOfLine s = some m) : Splits s m := by
  unfold reEndOfLine at h
  dsimp only at h
  have h1 := List.takeWhile_append_dropWhile (p := isHSpace) (l := s)
  split at h
  · next m' hm =>
    cases h
    have h2 := splits_newline hm
    unfold Splits at h2 ⊢
    simp [h2, h1]
  · split at h
    · next he =>
      cases h
      simp at he
      unfold Splits
      rw [he] at h1
      simpa using h1
    · exact absurd h (by simp)

theorem splits_restOfLine (s : Str) : Splits s (reRestOfLine s) := by
  unfold reRestOfLine
  dsimp only
  have h1 := List.takeWhile_append_dropWhile (p := fun c => !isNl c) (l := s)
  split
  · next m hm =>
    have h2 := splits_newline hm
    unfold Splits at h2 ⊢
    simp [h2, h1]
  · exact h1

theorem restOfLine_ne {s : Str} (h : s ≠ []) : (reRestOfLine s).chunk ≠ [] := by
  cases s with
  | nil => exact absurd rfl h
  | cons c r =>
    by_cases hc : isNl c = true
    · have : ∃ m, matchNewline (c :: r) = some m ∧ m.chunk ≠ [] := by
        simp [isNl] at hc
        rcases hc with rfl | rfl
        · exact ⟨_, rfl, by simp⟩
        · cases r with
          | nil => exact ⟨_, rfl, by simp⟩
          | cons d r' =>
            by_cases hd : d = 10
            · subst hd; exact ⟨_, rfl, by simp⟩
            · refine ⟨⟨[13], d :: r'⟩, ?_, by simp⟩
              unfold matchNewline
              split <;> simp_all
      obtain ⟨m, hm, hne⟩ := this
      have hnl : isNl c = true := hc
      unfold reRestOfLine
      simp [hnl, hm, hne]
    · unfold reRestOfLine
      simp only [Bool.not_eq_true] at hc
      simp only [List.takeWhile_cons, List.dropWhile_cons, hc, Bool.not_false, if_true]
      split <;> simp

theorem splits_parseValue {s v : Str} {m : M} (h : parseValue s = some (v, m)) : Splits s m := by
  unfold parseValue at h
  split at h
  · cases h; rfl
  · next c r =>
    split at h
    · simp only [Option.map_eq_some_iff] at h
      obtain ⟨⟨m', g⟩, h1, h2⟩ := h
      cases h2
      exact splits_quotedValue h1
    · split at h
      · simp only [Option.map_eq_some_iff] at h
        obtain ⟨⟨m', g⟩, h1, h2⟩ := h
        cases h2
        exact splits_quotedValue h1
      · split at h
        · cases h; rfl
        · unfold parseUnquotedValue at h
          cases h
          exact splits_star _ _

theorem splits_parseKey {s : Str} {key : Option Str} {m : M} (h : parseKey s = some (key, m)) :
    Splits s m ∧ (s.head? ≠ some 35 → m.chunk ≠ []) := by
  unfold parseKey at h
  split at h
  · next hh =>
    cases h
    exact ⟨rfl, fun hn => absurd (by simpa using hh) hn⟩
  · split at h
    · simp only [Option.map_eq_some_iff] at h
      obtain ⟨⟨m', g⟩, h1, h2⟩ := h
      cases h2
      refine ⟨splits_singleKey h1, fun _ => ?_⟩
      unfold reSingleKey at h1
      split at h1
      · split at h1
        · dsimp only at h1
          split at h1
          · exact absurd h1 (by simp)
          · cases h1; simp
        · exact absurd h1 (by simp)
      · exact absurd h1 (by simp)
    · simp only [Option.map_eq_some_iff] at h
      obtain ⟨⟨m', g⟩, h1, h2⟩ := h
      cases h2
      exact ⟨(splits_unquotedKey h1).1, fun _ => (splits_unquotedKey h1).2⟩

theorem countNewlines_noCR : ∀ (s : Str), 13 ∉ s → countNewlines s = s.count 10 := by
  intro s
  induction s with
  | nil => intro _; rfl
  | cons c r ih =>
    intro h
    simp only [List.mem_cons, not_or] at h
    have hc : c ≠ 13 := fun e => h.1 e.symm
    by_cases h10 : c = 10
    · subst h10; simp [countNewlines, ih h.2]
    · have : countNewlines (c :: r) = countNewlines r := by
        conv => lhs; unfold countNewlines
        split <;> simp_all
      rw [this, ih h.2, List.count_cons]
      simp [h10]

/-- The invariant of `parse_binding`: the text read plus the text left is the input,
and (without `\r`) the line counter is the start line plus the newlines read. -/
def Inv (input : Str) (l0 : Nat) (st : St) (acc : Str) : Prop :=
  acc ++ st.rest = input ∧ (13 ∉ input → st.line = l0 + acc.count 10)

theorem inv_adv {input : Str} {l0 : Nat} {st : St} {acc : Str} {m : M}
    (h : Inv input l0 st acc) (hm : Splits st.rest m) :
    Inv input l0 (adv st acc m).1 (adv st acc m).2 := by
  unfold Inv Splits adv at *
  refine ⟨by simp [hm, h.1], fun hcr => ?_⟩
  have hc : 13 ∉ m.chunk := by
    intro habs
    apply hcr
    rw [← h.1, ← hm]
    simp [habs]
  dsimp only
  rw [countNewlines_noCR _ hc, h.2 hcr, List.count_append]
  omega

/-- What one binding must satisfy. -/
def Good (input : Str) (l0 : Nat) (r : Binding × St) : Prop :=
  r.1.original ++ r.2.rest = input ∧ (input ≠ [] → r.1.original ≠ []) ∧
    r.1.line = l0 ∧ (13 ∉ input → r.2.line = l0 + r.1.original.count 10)

theorem good_recover {input : Str} {mark : Nat} {st : St} {acc : Str}
    (h : Inv input mark st acc) : Good input mark (recover mark st acc) := by
  have h' := inv_adv h (splits_restOfLine st.rest)
  unfold recover
  dsimp only
  refine ⟨h'.1, fun hi => ?_, rfl, h'.2⟩
  simp only [adv]
  intro habs
  rw [List.append_eq_nil_iff] at habs
  obtain ⟨ha, hc⟩ := habs
  apply restOfLine_ne _ hc
  have h1 := h.1
  rw [ha] at h1
  simp at h1
  rw [h1]
  exact hi

theorem good_finish {input : Str} {mark : Nat} {st : St} {acc : Str} {k v : Option Str}
    (h : Inv input mark st acc) (hne : acc ≠ [] ∨ st.rest.head? = some 35) :
    Good input mark (finish mark st acc k v) := by
  unfold finish
  dsimp only
  have h1 := inv_adv h (splits_comment st.rest)
  split
  · exact good_recover h1
  · next m hm =>
    have h2 := inv_adv h1 (splits_endOfLine hm)
    refine ⟨h2.1, fun _ => ?_, rfl, h2.2⟩
    simp only [adv, ne_eq, List.append_eq_nil_iff, not_and]
    intro ha
    exfalso
    obtain ⟨ha, hc⟩ := ha
    rcases hne with hne | hne
    · exact hne ha
    · cases hr : st.rest with
      | nil => simp [hr] at hne
      | cons c r =>
        simp [hr] at hne
        subst hne
        rw [hr] at hc
        have : isHSpace 35 = false := by decide
        simp [reComment, this] at hc

theorem good_parseBinding (st0 : St) : Good st0.rest st0.line (parseBinding st0) := by
  have h0 : Inv st0.rest st0.line st0 [] := ⟨rfl, fun _ => by simp⟩
  have h1 := inv_adv h0 (splits_star isSpace st0.rest)
  unfold parseBinding
  dsimp only [reMultilineWs, reWs]
  generalize hst1 : adv st0 [] (starM isSpace st0.rest) = p1 at h1 ⊢
  obtain ⟨st1, a1⟩ := p1
  dsimp only at h1 ⊢
  split
  · next he =>
    refine ⟨h1.1, fun hi => ?_, rfl, h1.2⟩
    simp at he
    have h11 := h1.1
    rw [he, List.append_nil] at h11
    dsimp only
    rw [h11]; exact hi
  · have h2 := inv_adv h1 (splits_export st1.rest)
    generalize hst2 : adv st1 a1 (reExport st1.rest) = p2 at h2 ⊢
    obtain ⟨st2, a2⟩ := p2
    dsimp only at h2 ⊢
    split
    · exact good_recover h2
    · next key mk hk =>
      obtain ⟨hks, hkne⟩ := splits_parseKey hk
      have h3 := inv_adv h2 hks
      have hne3 : (adv st2 a2 mk).2 ≠ [] ∨ (adv st2 a2 mk).1.rest.head? = some 35 := by
        by_cases hh : st2.rest.head? = some 35
        · right
          have hm : mk = ⟨[], st2.rest⟩ := by
            unfold parseKey at hk
            simp [hh] at hk
            exact hk.2.symm
          subst hm
          simpa [adv] using hh
        · left
          simp only [adv, ne_eq, List.append_eq_nil_iff, not_and]
          exact fun _ => hkne hh
      generalize hst3 : adv st2 a2 mk = p3 at h3 hne3 ⊢
      obtain ⟨st3, a3⟩ := p3
      dsimp only at h3 hne3 ⊢
      have h4 := inv_adv h3 (splits_star isHSpace st3.rest)
      have hne4 : (adv st3 a3 (starM isHSpace st3.rest)).2 ≠ [] ∨
          (adv st3 a3 (starM isHSpace st3.rest)).1.rest.head? = some 35 := by
        rcases hne3 with hne3 | hne3
        · left
          simp only [adv, ne_eq, List.append_eq_nil_iff, not_and]
          exact fun h => absurd h hne3
        · right
          have : isHSpace 35 = false := by decide
          cases hr : st3.rest with
          | nil => simp [hr] at hne3
          | cons c r =>
            simp [hr] at hne3
            subst hne3
            simp [adv, starM, this]
      generalize hst4 : adv st3 a3 (starM isHSpace st3.rest) = p4 at h4 hne4 ⊢
      obtain ⟨st4, a4⟩ := p4
      dsimp only at h4 hne4 ⊢
      split
      · exact good_finish h4 hne4
      · next me he =>
        have h5 := inv_adv h4 (splits_equal he)
        have hne5 : (adv st4 a4 me).2 ≠ [] := by
          have : me.chunk ≠ [] := by
            unfold reEqual at he
            split at he
            · cases he; simp
            · exact absurd he (by simp)
          simp [adv, this]
        generalize hst5 : adv st4 a4 me = p5 at h5 hne5 ⊢
        obtain ⟨st5, a5⟩ := p5
        dsimp only at h5 hne5 ⊢
        split
        · exact good_finish h5 (Or.inl hne5)
        · split
          · exact good_recover h5
          · next v mv hv =>
            have h6 := inv_adv h5 (splits_parseValue hv)
            refine good_finish h6 (Or.inl ?_)
            simp only [adv, ne_eq, List.append_eq_nil_iff, not_and]
            exact fun h => absurd h hne5

theorem parseLoop_flat : ∀ (fuel : Nat) (st : St), st.rest.length < fuel →
    (parseLoop fuel st).flatMap (·.original) = st.rest := by
  intro fuel
  induction fuel with
  | zero => intro st h; omega
  | succ n ih =>
    intro st h
    unfold parseLoop
    split
    · next he => simp at he; simp [he]
    · next he =>
      simp at he
      obtain ⟨hsplit, hne, _⟩ := good_parseBinding st
      have hlen := congrArg List.length hsplit
      have hpos : 0 < (parseBinding st).1.original.length := List.length_pos_iff.mpr (hne he)
      simp only [List.length_append] at hlen
      dsimp only
      rw [List.flatMap_cons, ih _ (by omega)]
      exact hsplit

/-- Every character of the input (after the BOM) is in exactly one binding, in order. -/
theorem parseStream_flat (text : Str) :
    (parseStream text).flatMap (·.original) = removeBom text := by
  unfold parseStream
  exact parseLoop_flat _ _ (by simp)

/-- Line numbers: each binding's line is the start line plus the newlines before it. -/
theorem parseLoop_lines : ∀ (fuel : Nat) (st : St), st.rest.length < fuel → 13 ∉ st.rest →
    ∀ (pre : List Binding) (b : Binding) (post : List Binding),
      parseLoop fuel st = pre ++ b :: post →
      b.line = st.line + (pre.flatMap (·.original)).count 10 := by
  intro fuel
  induction fuel with
  | zero => intro st h; omega
  | succ n ih =>
    intro st h hcr pre b post heq
    unfold parseLoop at heq
    split at heq
    · exact absurd heq (by simp)
    · next he =>
      simp at he
      obtain ⟨hsplit, hne, hline, hnext⟩ := good_parseBinding st
      have hlen := congrArg List.length hsplit
      have hpos : 0 < (parseBinding st).1.original.length := List.length_pos_iff.mpr (hne he)
      simp only [List.length_append] at hlen
      dsimp only at heq
      cases pre with
      | nil =>
        simp at heq
        rw [← heq.1, hline]
        simp
      | cons p ps =>
        simp only [List.cons_append, List.cons.injEq] at heq
        have hcr' : 13 ∉ (parseBinding st).2.rest := fun habs =>
          hcr (by rw [← hsplit]; simp [habs])
        have := ih _ (by omega) hcr' ps b post heq.2
        rw [this, hnext hcr, ← heq.1, List.flatMap_cons, List.count_append]
        omega

theorem parseStream_lines (text : Str) (h : 13 ∉ text) (pre : List Binding) (b : Binding)
    (post : List Binding) (heq : parseStream text = pre ++ b :: post) :
    b.line = 1 + (pre.flatMap (·.original)).count 10 := by
  unfold parseStream at heq
  dsimp only at heq
  refine parseLoop_lines _ ⟨removeBom text, 1⟩ (by simp) ?_ pre b post heq
  intro habs
  apply h
  unfold removeBom at habs
  split at habs
  · exact List.mem_cons_of_mem _ habs
  · exact habs

end Dotenv.Parser
