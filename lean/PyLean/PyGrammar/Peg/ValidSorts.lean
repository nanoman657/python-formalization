import PyLean.PyGrammar.Check.Validate
import PyLean.PyGrammar.Peg.LexPosInv
import PyLean.PyGrammar.Peg.Frame

/-!
Core validity sorts, span-bounded locations, and fuel-free soundness of `ValidAst` into
`Check.validate` for `pygrammar-peg-parser-output-validates`.
-/

namespace PyLean.PyGrammar.Peg

open Lexer Check

/-! ### Token stream goodness & span-bounded locations -/

/-- The token-array-only portion of `ToksOk`, which is backward-hereditary under `TokGrows`. -/
def GoodTokens (p : PS) : Prop :=
  (∀ i < p.tokens.size, isNonWs (p.tokenAt i).type = true →
    let t := p.tokenAt i
    LocValid (tokLoc t) ∧
    (isStrictWidth t.type = true → posLt t.lineno t.colOffset t.endLineno t.endColOffset)) ∧
  (∀ i j, i < j → j < p.tokens.size →
    isNonWs (p.tokenAt i).type = true → isNonWs (p.tokenAt j).type = true →
    posLe (p.tokenAt i).endLineno (p.tokenAt i).endColOffset
          (p.tokenAt j).lineno (p.tokenAt j).colOffset)

theorem toksOk_to_goodTokens {p : PS} (h : ToksOk p.tokens p.tok) : GoodTokens p :=
  ⟨fun i hi hnw =>
    let h1 := h.1 i hi hnw
    ⟨h1.1, h1.2.2⟩,
   fun i j hij hj hni hnj => h.2.1 i j hij hj hni hnj⟩

theorem GoodTokens.of_tokGrows {p q : PS} (hg : TokGrows p q) (hq : GoodTokens q) :
    GoodTokens p := by
  refine ⟨fun i hi hnw => ?_, fun i j hij hj hni hnj => ?_⟩
  · have hiq : i < q.tokens.size := Nat.lt_of_lt_of_le hi hg.le
    have hsame : q.tokenAt i = p.tokenAt i := hg.same i hi
    have h1 := hq.1 i hiq (by rw [hsame]; exact hnw)
    rw [hsame] at h1
    exact h1
  · have hiq : i < q.tokens.size := Nat.lt_of_lt_of_le (Nat.lt_trans hij hj) hg.le
    have hjq : j < q.tokens.size := Nat.lt_of_lt_of_le hj hg.le
    have hsi : q.tokenAt i = p.tokenAt i := hg.same i (Nat.lt_trans hij hj)
    have hsj : q.tokenAt j = p.tokenAt j := hg.same j hj
    have h2 := hq.2 i j hij hjq (by rw [hsi]; exact hni) (by rw [hsj]; exact hnj)
    rw [hsi, hsj] at h2
    exact h2

theorem TokStreamInv.goodTokens_of_endmarker {p : PS} (hinv : TokStreamInv p)
    (hnoerr : p.tok.err = none)
    (hend : ∃ i < p.tokens.size, (p.tokenAt i).type = TokKind.ENDMARKER.num) :
    GoodTokens p :=
  toksOk_to_goodTokens (tokStreamInv_clean_of_endmarker hinv hnoerr hend).2

theorem locValid_validatePositions {l : Loc} (h : LocValid l) :
    validatePositions (some l) = ok1 := by
  obtain ⟨hl, hc, hle⟩ := h
  unfold validatePositions
  unfold posLe at hle
  have h1 : ¬(l.lineno > l.endLineno) := by omega
  have h2' : ((l.lineno < 0 && l.endLineno != l.lineno) ||
              (l.colOffset < 0 && l.colOffset != l.endColOffset)) = false := by
    have ha : decide (l.lineno < 0) = false := by simp; omega
    have hb : decide (l.colOffset < 0) = false := by simp; omega
    simp [ha, hb]
  have h3 : (l.lineno == l.endLineno && decide (l.colOffset > l.endColOffset)) = false := by
    by_cases heq : l.lineno = l.endLineno
    · have hle' : l.colOffset ≤ l.endColOffset := by omega
      have hgt : decide (l.colOffset > l.endColOffset) = false := by simp; omega
      simp [heq, hgt]
    · have hne : (l.lineno == l.endLineno) = false := beq_false_of_ne heq
      simp [hne]
  simp only [h1, ↓reduceIte, h2', Bool.false_eq_true, h3]

/-- A valid location bounded inside the non-whitespace tokens of `[lo, hi)`. -/
def LocInSpan (p : PS) (lo hi : Nat) (l : Loc) : Prop :=
  LocValid l ∧
  ∃ i j, lo ≤ i ∧ i ≤ j ∧ j < hi ∧ j < p.tokens.size ∧
    isNonWs (p.tokenAt i).type = true ∧ isNonWs (p.tokenAt j).type = true ∧
    posLe (p.tokenAt i).lineno (p.tokenAt i).colOffset l.lineno l.colOffset ∧
    posLe l.endLineno l.endColOffset (p.tokenAt j).endLineno (p.tokenAt j).endColOffset

theorem LocInSpan.mono_span {p : PS} {lo lo' hi hi' : Nat} {l : Loc}
    (hlo : lo' ≤ lo) (hhi : hi ≤ hi') (h : LocInSpan p lo hi l) :
    LocInSpan p lo' hi' l := by
  obtain ⟨hv, i, j, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  exact ⟨hv, i, j, Nat.le_trans hlo h1, h2, Nat.lt_of_lt_of_le h3 hhi, h4, h5, h6, h7, h8⟩

theorem LocInSpan.mono_grows {p q : PS} {lo hi : Nat} {l : Loc}
    (hg : TokGrows p q) (h : LocInSpan p lo hi l) :
    LocInSpan q lo hi l := by
  obtain ⟨hv, i, j, h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  have hi_lt : i < p.fill := Nat.lt_of_le_of_lt h2 h4
  have hj_lt : j < p.fill := h4
  have hsi : q.tokenAt i = p.tokenAt i := hg.same i hi_lt
  have hsj : q.tokenAt j = p.tokenAt j := hg.same j hj_lt
  refine ⟨hv, i, j, h1, h2, h3, Nat.lt_of_lt_of_le h4 hg.le, ?_, ?_, ?_, ?_⟩
  · rw [hsi]; exact h5
  · rw [hsj]; exact h6
  · rw [hsi]; exact h7
  · rw [hsj]; exact h8

theorem LocInSpan.of_tok {p : PS} (hg : GoodTokens p) {lo hi idx : Nat}
    (hlo : lo ≤ idx) (hhi : idx < hi) (hlt : idx < p.tokens.size)
    (hnw : isNonWs (p.tokenAt idx).type = true) :
    LocInSpan p lo hi (tokLoc (p.tokenAt idx)) :=
  ⟨(hg.1 idx hlt hnw).1, idx, idx, hlo, Nat.le_refl _, hhi, hlt, hnw, hnw,
    posLe_refl _ _, posLe_refl _ _⟩

theorem LocInSpan.merge {p : PS} (hg : GoodTokens p) {lo1 hi1 lo2 hi2 : Nat} {l1 l2 : Loc}
    (h1 : LocInSpan p lo1 hi1 l1) (h2 : LocInSpan p lo2 hi2 l2) (hord : hi1 ≤ lo2) :
    LocInSpan p lo1 hi2 ⟨l1.lineno, l1.colOffset, l2.endLineno, l2.endColOffset⟩ := by
  obtain ⟨hv1, i1, j1, h1a, h1b, h1c, h1d, h1e, h1f, h1g, h1h⟩ := h1
  obtain ⟨hv2, i2, j2, h2a, h2b, h2c, h2d, h2e, h2f, h2g, h2h⟩ := h2
  have hj1_lt_i2 : j1 < i2 := by omega
  have hmid : posLe (p.tokenAt j1).endLineno (p.tokenAt j1).endColOffset
      (p.tokenAt i2).lineno (p.tokenAt i2).colOffset :=
    hg.2 j1 i2 hj1_lt_i2 (Nat.lt_of_le_of_lt h2b h2d) h1f h2e
  have hspan : posLe l1.lineno l1.colOffset l2.endLineno l2.endColOffset :=
    posLe_trans hv1.2.2 (posLe_trans h1h (posLe_trans hmid (posLe_trans h2g hv2.2.2)))
  exact ⟨⟨hv1.1, hv1.2.1, hspan⟩, i1, j2, h1a, by omega, h2c, h2d, h1e, h2f, h1g, h2h⟩

theorem LocInSpan.of_extra {p : PS} (hg : GoodTokens p) {lo : Nat}
    (hlt : lo < p.mark) (hmk : p.mark ≤ p.tokens.size)
    (hnw : isNonWs (p.tokenAt lo).type = true) :
    let t0 := p.tokenAt lo
    let t1 := lastNonWhitespaceToken p
    LocInSpan p lo p.mark ⟨t0.lineno, t0.colOffset, t1.endLineno, t1.endColOffset⟩ := by
  dsimp only
  obtain ⟨j, hlo_j, hj_mk, hlast, hnw_j⟩ := lastNonWhitespaceToken_spec hlt hnw
  rw [hlast]
  have hlo_sz : lo < p.tokens.size := Nat.lt_of_lt_of_le hlt hmk
  have hj_sz : j < p.tokens.size := Nat.lt_of_lt_of_le hj_mk hmk
  have hv0 := (hg.1 lo hlo_sz hnw).1
  have hvj := (hg.1 j hj_sz hnw_j).1
  have hspan : posLe (p.tokenAt lo).lineno (p.tokenAt lo).colOffset
      (p.tokenAt j).endLineno (p.tokenAt j).endColOffset := by
    by_cases heq : lo = j
    · subst heq; exact hv0.2.2
    · have hlt' : lo < j := Nat.lt_of_le_of_ne hlo_j heq
      exact posLe_trans hv0.2.2 (posLe_trans (hg.2 lo j hlt' hj_sz hnw hnw_j) hvj.2.2)
  exact ⟨⟨hv0.1, hv0.2.1, hspan⟩, lo, j, Nat.le_refl _, hlo_j, hj_mk, hj_sz, hnw, hnw_j,
    posLe_refl _ _, posLe_refl _ _⟩

/-- Two strict-width tokens in order imply `posLe (l, c+1) (t.endLine, t.endCol - 1)` when `t`
is at or after the second token. Helper for debug f-string/t-string text locations. -/
theorem two_strict_gap {l1 c1 el1 ec1 l2 c2 el2 ec2 l3 c3 : Int}
    (hs1 : posLt l1 c1 el1 ec1)
    (h12 : posLe el1 ec1 l2 c2)
    (hs2 : posLt l2 c2 el2 ec2)
    (h23 : posLe el2 ec2 l3 c3) :
    l1 < l3 ∨ (l1 = l3 ∧ c1 + 2 ≤ c3) := by
  unfold posLt posLe at *
  omega

/-- Debug `text` and outer `JoinedStr` locations in `formattedValue` / `interpolation`. -/
theorem debug_locs_valid {p : PS} (hg : GoodTokens p) {lo hi i1 i2 : Nat}
    (hlo : lo ≤ i1) (h12 : i1 < i2) (hi2 : i2 < hi) (hhi : hi ≤ p.tokens.size)
    (hs1 : isStrictWidth (p.tokenAt i1).type = true)
    (hs2 : isStrictWidth (p.tokenAt i2).type = true) :
    let t1 := p.tokenAt i1
    let l := t1.lineno
    let c := t1.colOffset
    (∀ {j : Nat}, i2 < j → j < hi → isNonWs (p.tokenAt j).type = true →
      let t3 := p.tokenAt j
      LocInSpan p lo hi ⟨l, c + 1, t3.endLineno, t3.endColOffset - 1⟩ ∧
      LocValid ⟨l, c, t3.endLineno, t3.endColOffset⟩) ∧
    (∀ {lo3 hi3 : Nat} {lf : Loc}, i2 < lo3 → hi3 ≤ hi → LocInSpan p lo3 hi3 lf →
      LocInSpan p lo hi ⟨l, c + 1, lf.lineno, lf.colOffset⟩ ∧
      LocValid ⟨l, c, lf.lineno, lf.colOffset + 1⟩) ∧
    (∀ {lo3 hi3 : Nat} {lc : Loc}, i2 < lo3 → hi3 ≤ hi → LocInSpan p lo3 hi3 lc →
      LocInSpan p lo hi ⟨l, c + 1, lc.lineno, lc.colOffset - 1⟩ ∧
      LocValid ⟨l, c, lc.lineno, lc.colOffset⟩) := by
  dsimp only
  have hnw1 : isNonWs (p.tokenAt i1).type = true := by
    unfold isStrictWidth at hs1; simp only [Bool.and_eq_true] at hs1; exact hs1.1.1
  have hnw2 : isNonWs (p.tokenAt i2).type = true := by
    unfold isStrictWidth at hs2; simp only [Bool.and_eq_true] at hs2; exact hs2.1.1
  have hi1_sz : i1 < p.tokens.size := by omega
  have hi2_sz : i2 < p.tokens.size := by omega
  obtain ⟨hv1, hlt1⟩ := hg.1 i1 hi1_sz hnw1
  have hlt1 := hlt1 hs1
  obtain ⟨hv2, hlt2⟩ := hg.1 i2 hi2_sz hnw2
  have hlt2 := hlt2 hs2
  have hm12 := hg.2 i1 i2 h12 hi2_sz hnw1 hnw2
  dsimp only [LocValid, tokLoc] at hv1 hv2
  refine ⟨?_, ?_, ?_⟩
  · intro j h2j hjhi hnw3
    have hj_sz : j < p.tokens.size := by omega
    have hv3 := (hg.1 j hj_sz hnw3).1
    dsimp only [LocValid, tokLoc] at hv3
    have hm23 := hg.2 i2 j h2j hj_sz hnw2 hnw3
    have hgap := two_strict_gap hlt1 hm12 hlt2 (posLe_trans hm23 hv3.2.2)
    have hpos_txt : posLe (p.tokenAt i1).lineno ((p.tokenAt i1).colOffset + 1)
        (p.tokenAt j).endLineno ((p.tokenAt j).endColOffset - 1) := by
      unfold posLe; omega
    have hpos_out : posLe (p.tokenAt i1).lineno (p.tokenAt i1).colOffset
        (p.tokenAt j).endLineno (p.tokenAt j).endColOffset := by
      unfold posLe; omega
    refine ⟨⟨⟨hv1.1, by dsimp only; omega, hpos_txt⟩, i1, j, hlo, by omega, hjhi, hj_sz, hnw1, hnw3,
      by dsimp only [posLe]; omega, by dsimp only [posLe]; omega⟩,
      ⟨hv1.1, hv1.2.1, hpos_out⟩⟩
  · intro lo3 hi3 lf h2lo hhi3 hlf
    obtain ⟨hvf, i3, j3, h3a, h3b, h3c, h3d, h3e, h3f, h3g, h3h⟩ := hlf
    have hm23 := hg.2 i2 i3 (by omega) (by omega) hnw2 h3e
    have hgap := two_strict_gap hlt1 hm12 hlt2 (posLe_trans hm23 h3g)
    have hpos_txt : posLe (p.tokenAt i1).lineno ((p.tokenAt i1).colOffset + 1)
        lf.lineno lf.colOffset := by unfold posLe; omega
    have hpos_out : posLe (p.tokenAt i1).lineno (p.tokenAt i1).colOffset
        lf.lineno (lf.colOffset + 1) := by unfold posLe; omega
    refine ⟨⟨⟨hv1.1, by dsimp only; omega, hpos_txt⟩, i1, j3, hlo, by omega, by omega, h3d, hnw1, h3f,
      by dsimp only [posLe]; omega, posLe_trans hvf.2.2 h3h⟩,
      ⟨hv1.1, hv1.2.1, hpos_out⟩⟩
  · intro lo3 hi3 lc h2lo hhi3 hlc
    obtain ⟨hvc, i3, j3, h3a, h3b, h3c, h3d, h3e, h3f, h3g, h3h⟩ := hlc
    have hm23 := hg.2 i2 i3 (by omega) (by omega) hnw2 h3e
    have hgap := two_strict_gap hlt1 hm12 hlt2 (posLe_trans hm23 h3g)
    have hpos_txt : posLe (p.tokenAt i1).lineno ((p.tokenAt i1).colOffset + 1)
        lc.lineno (lc.colOffset - 1) := by unfold posLe; omega
    have hpos_out : posLe (p.tokenAt i1).lineno (p.tokenAt i1).colOffset
        lc.lineno lc.colOffset := by unfold posLe; omega
    have hle_end : posLe lc.lineno (lc.colOffset - 1)
        (p.tokenAt j3).endLineno (p.tokenAt j3).endColOffset :=
      posLe_trans (by unfold posLe; omega) (posLe_trans hvc.2.2 h3h)
    refine ⟨⟨⟨hv1.1, by dsimp only; omega, hpos_txt⟩, i1, j3, hlo, by omega, by omega, h3d, hnw1, h3f,
      by dsimp only [posLe]; omega, hle_end⟩,
      ⟨hv1.1, hv1.2.1, hpos_out⟩⟩

/-! ### Ordered constant spans for string/f-string/t-string folding -/

/-- Constant elements of `xs` are span-bounded in `[lo, hi)` and pairwise mergeable in order. -/
def OrderedConsts (p : PS) (lo hi : Nat) (xs : List Ast) : Prop :=
  (∀ x ∈ xs, isConstant x = true → LocInSpan p lo hi (locOf x)) ∧
  (∀ i j, i < j → (hi' : i < xs.length) → (hj' : j < xs.length) →
    isConstant xs[i] = true → isConstant xs[j] = true →
    LocInSpan p lo hi ⟨(locOf xs[i]).lineno, (locOf xs[i]).colOffset,
                       (locOf xs[j]).endLineno, (locOf xs[j]).endColOffset⟩)

theorem OrderedConsts.nil (p : PS) (lo hi : Nat) : OrderedConsts p lo hi [] := by
  refine ⟨(fun _ h => nomatch h), fun _ _ _ hi' => ?_⟩
  simp at hi'

theorem OrderedConsts.singleton {p : PS} {lo hi : Nat} {x : Ast}
    (hx : isConstant x = true → LocInSpan p lo hi (locOf x)) :
    OrderedConsts p lo hi [x] := by
  refine ⟨fun y hy hc => ?_, fun i j hij hi' hj' => ?_⟩
  · simp at hy; subst hy; exact hx hc
  · simp at hi' hj'; omega

theorem OrderedConsts.of_debug_pair {p : PS} {lo hi : Nat} {text fv : Ast}
    (ht : LocInSpan p lo hi (locOf text)) (hfv : isConstant fv = false) :
    OrderedConsts p lo hi [text, fv] := by
  refine ⟨fun y hy hc => ?_, fun i j hij hi' hj' hci hcj => ?_⟩
  · simp at hy
    rcases hy with rfl | rfl
    · exact ht
    · rw [hfv] at hc; cases hc
  · simp at hi' hj'
    have hj1 : j = 1 := by omega
    subst hj1
    simp [hfv] at hcj

theorem OrderedConsts.mono_span {p : PS} {lo lo' hi hi' : Nat} {xs : List Ast}
    (hlo : lo' ≤ lo) (hhi : hi ≤ hi') (h : OrderedConsts p lo hi xs) :
    OrderedConsts p lo' hi' xs :=
  ⟨fun x hx hc => (h.1 x hx hc).mono_span hlo hhi,
   fun i j hij hi' hj' hci hcj => (h.2 i j hij hi' hj' hci hcj).mono_span hlo hhi⟩

theorem OrderedConsts.mono_grows {p q : PS} {lo hi : Nat} {xs : List Ast}
    (hg : TokGrows p q) (h : OrderedConsts p lo hi xs) :
    OrderedConsts q lo hi xs :=
  ⟨fun x hx hc => (h.1 x hx hc).mono_grows hg,
   fun i j hij hi' hj' hci hcj => (h.2 i j hij hi' hj' hci hcj).mono_grows hg⟩

theorem OrderedConsts.append_ordered {p : PS} (hg : GoodTokens p) {lo1 hi1 lo2 hi2 : Nat}
    {xs ys : List Ast} (h1 : OrderedConsts p lo1 hi1 xs) (h2 : OrderedConsts p lo2 hi2 ys)
    (h12 : lo1 ≤ hi1) (hord : hi1 ≤ lo2) (h23 : lo2 ≤ hi2) :
    OrderedConsts p lo1 hi2 (xs ++ ys) := by
  refine ⟨fun x hx hc => ?_, fun i j hij hi' hj' hci hcj => ?_⟩
  · rcases List.mem_append.mp hx with hm | hm
    · exact (h1.1 x hm hc).mono_span (Nat.le_refl _) (by omega)
    · exact (h2.1 x hm hc).mono_span (by omega) (Nat.le_refl _)
  · simp only [List.length_append] at hi' hj'
    by_cases hi_xs : i < xs.length <;> by_cases hj_xs : j < xs.length
    · rw [List.getElem_append_left hi_xs] at hci ⊢
      rw [List.getElem_append_left hj_xs] at hcj ⊢
      exact (h1.2 i j hij hi_xs hj_xs hci hcj).mono_span (Nat.le_refl _) (by omega)
    · rw [List.getElem_append_left hi_xs] at hci ⊢
      have hj_ge : xs.length ≤ j := Nat.le_of_not_lt hj_xs
      rw [List.getElem_append_right hj_ge] at hcj ⊢
      have hli := h1.1 xs[i] (List.getElem_mem hi_xs) hci
      have hlj := h2.1 ys[j - xs.length] (List.getElem_mem (by omega)) hcj
      exact hli.merge hg hlj hord
    · omega
    · have hi_ge : xs.length ≤ i := Nat.le_of_not_lt hi_xs
      have hj_ge : xs.length ≤ j := Nat.le_of_not_lt hj_xs
      rw [List.getElem_append_right hi_ge] at hci ⊢
      rw [List.getElem_append_right hj_ge] at hcj ⊢
      exact (h2.2 (i - xs.length) (j - xs.length) (by omega) (by omega) (by omega) hci hcj).mono_span
        (by omega) (Nat.le_refl _)

theorem OrderedConsts.tail {p : PS} {lo hi : Nat} {x : Ast} {xs : List Ast}
    (h : OrderedConsts p lo hi (x :: xs)) : OrderedConsts p lo hi xs := by
  refine ⟨fun y hy hc => h.1 y (List.mem_cons_of_mem x hy) hc,
          fun i j hij hi' hj' hci hcj => ?_⟩
  exact h.2 (i + 1) (j + 1) (by omega) (by simp; omega) (by simp; omega) hci hcj

theorem OrderedConsts.drop {p : PS} {lo hi : Nat} {xs : List Ast} (n : Nat)
    (h : OrderedConsts p lo hi xs) : OrderedConsts p lo hi (xs.drop n) := by
  induction n generalizing xs with
  | zero => simpa using h
  | succ n ih =>
    cases xs with
    | nil => exact OrderedConsts.nil p lo hi
    | cons x xs => exact ih h.tail

theorem OrderedConsts.filter {p : PS} {lo hi : Nat} (pred : Ast → Bool) {xs : List Ast}
    (h : OrderedConsts p lo hi xs) : OrderedConsts p lo hi (xs.filter pred) := by
  induction xs with
  | nil => exact OrderedConsts.nil p lo hi
  | cons x xs ih =>
    simp only [List.filter_cons]
    have htl := ih h.tail
    cases pred x
    · exact htl
    · refine ⟨fun y hy hc => ?_, fun i j hij hi' hj' hci hcj => ?_⟩
      · rcases List.mem_cons.mp hy with rfl | hm
        · exact h.1 y (List.mem_cons_self ..) hc
        · exact htl.1 y hm hc
      · cases i with
        | zero =>
          cases j with
          | zero => omega
          | succ j' =>
            simp only [List.getElem_cons_zero, List.getElem_cons_succ] at hci hcj ⊢
            have hmem : (xs.filter pred)[j']'(by simp at hj'; omega) ∈ xs :=
              (List.mem_filter.mp (List.getElem_mem _)).1
            obtain ⟨k, hk, heq⟩ := List.getElem_of_mem hmem
            have h2 := h.2 0 (k + 1) (by omega) (by simp) (by simp; omega) hci (by simpa [heq] using hcj)
            simpa [heq] using h2
        | succ i' =>
          cases j with
          | zero => omega
          | succ j' =>
            exact htl.2 i' j' (by omega) (by simp at hi'; omega) (by simp at hj'; omega) hci hcj

theorem foldConsts_valid_spec (xs : List Ast) (acc : List Nat) (last : Ast) :
    let (s, last', tail) := foldConsts xs acc last
    (last' = last ∨ ∃ (k : Nat) (hk : k < xs.length), xs[k] = last' ∧ isConstant last' = true) ∧
    ∃ d, tail = xs.drop d := by
  induction xs generalizing acc last with
  | nil =>
    exact ⟨Or.inl rfl, 0, rfl⟩
  | cons x xs ih =>
    unfold foldConsts
    by_cases hc : isConstant x = true
    · simp only [hc, ↓reduceIte]
      have hrec := ih (acc ++ constStr x) x
      generalize hfc : foldConsts xs (acc ++ constStr x) x = res at hrec ⊢
      obtain ⟨s, last', tail⟩ := res; dsimp only at hrec ⊢
      refine ⟨?_, ?_⟩
      · rcases hrec.1 with rfl | ⟨k, hk, heq, hc'⟩
        · exact Or.inr ⟨0, by simp, rfl, hc⟩
        · exact Or.inr ⟨k + 1, by simp; omega, by simpa using heq, hc'⟩
      · obtain ⟨d, hd⟩ := hrec.2
        exact ⟨d + 1, by simpa using hd⟩
    · simp only [hc, Bool.false_eq_true, ↓reduceIte]
      exact ⟨Or.inl trivial, 0, rfl⟩

/-! ### Core AST validity inductive & `PegSort` lattice -/

/-- Valid Python identifier: not `None`, `True`, or `False`. -/
def ValidIdent (a : Ast) : Prop :=
  ∃ cs, a = .ident cs ∧
    cs ≠ [78, 111, 110, 101] ∧ cs ≠ [84, 114, 117, 101] ∧ cs ≠ [70, 97, 108, 115, 101]

theorem validIdent_validateName {a : Ast} (h : ValidIdent a) : validateName a = ok1 := by
  obtain ⟨cs, rfl, h1, h2, h3⟩ := h
  unfold validateName
  split <;> simp_all

/-- Valid pattern capture identifier: valid identifier and not `"_"`. -/
def ValidCaptureId (a : Ast) : Prop :=
  ValidIdent a ∧ a ≠ .ident [95]

theorem validCaptureId_validateCapture {a : Ast} (h : ValidCaptureId a) :
    validateCapture a = ok1 := by
  obtain ⟨hi, hne⟩ := h
  unfold validateCapture
  split
  · exact absurd rfl hne
  · exact validIdent_validateName hi

/-- Valid `Name` expression in context `ctx`. -/
def ValidName (ctx : Ctor) (a : Ast) : Prop :=
  ∃ id l, a = .node .Name [id, .node ctx [] none] (some l) ∧ LocValid l ∧ ValidIdent id

/-- Valid capture `Name` (`Store`, `id ≠ "_"`). -/
def ValidCaptureName (a : Ast) : Prop :=
  ∃ id l, a = .node .Name [id, .node .Store [] none] (some l) ∧ LocValid l ∧ ValidCaptureId id

/-- Real numeric literal (`Constant` int or float with `LocValid`). -/
def ValidRealNum (a : Ast) : Prop :=
  ∃ v k l, a = .node .Constant [.const v, k] (some l) ∧ LocValid l ∧
    ((∃ n, v = .int n) ∨ (∃ b, v = .float b))

/-- Imaginary numeric literal (`Constant` complex with `LocValid`). -/
def ValidImagNum (a : Ast) : Prop :=
  ∃ r i k l, a = .node .Constant [.const (.complex r i), k] (some l) ∧ LocValid l

/-- Numeric literal (`int`, `float`, or `complex`). -/
def ValidNumConst (a : Ast) : Prop :=
  ValidRealNum a ∨ ValidImagNum a

/-- Real numeric literal or unary plus/minus thereof. -/
def ValidSignedReal (a : Ast) : Prop :=
  ValidRealNum a ∨
  ∃ op e l, a = .node .UnaryOp [.node op [] none, e] (some l) ∧ LocValid l ∧
    (op = .UAdd ∨ op = .USub) ∧ ValidRealNum e

/-- Numeric literal or unary plus/minus thereof. -/
def ValidSignedNum (a : Ast) : Prop :=
  ValidNumConst a ∨
  ∃ op e l, a = .node .UnaryOp [.node op [] none, e] (some l) ∧ LocValid l ∧
    (op = .UAdd ∨ op = .USub) ∧ ValidNumConst e

/-- `Name` or chain of `Attribute` rooted at `Name` (accepted by `classRoot`). -/
def IsNameOrAttr : Ast → Prop
  | .node .Name _ _ => True
  | .node .Attribute (v :: _) _ => IsNameOrAttr v
  | _ => False

/-- Non-recursive syntactic shape accepted by `validateMatchValue` (once `validateExpr` passes). -/
def IsMatchValShape (a : Ast) : Prop :=
  ValidSignedNum a ∨
  (∃ left op right l, a = .node .BinOp [left, .node op [] none, right] (some l) ∧
    (op = .Add ∨ op = .Sub) ∧ ValidSignedReal left ∧ ValidImagNum right) ∨
  (∃ v k l, a = .node .Constant [.const v, k] (some l) ∧
    ((∃ s, v = .str s) ∨ (∃ b, v = .bytes b))) ∨
  (∃ fs l, a = .node .Attribute fs l) ∨
  (∃ fs l, a = .node .JoinedStr fs l) ∨
  (∃ fs l, a = .node .TemplateStr fs l)

/-- Syntactic shape for `MatchMapping` keys (either `MatchValue` or `None`/`True`/`False` const). -/
def IsMapKeyShape (a : Ast) : Prop :=
  IsMatchValShape a ∨
  (∃ v k l, a = .node .Constant [.const v, k] (some l) ∧
    (v = .none ∨ v = .true_ ∨ v = .false_))

/-- Kind tag for our unified fuel-free AST validity inductive. -/
inductive AstKind where
  | stmt
  | expr (ctx : Ctor)
  | pat (starOk : Bool)
  | args | arg | keyword | comp | withItem | case_ | handler | typeParam | alias_
  deriving DecidableEq

/-- Fuel-free inductive characterization of valid Python AST nodes matching `Check.validate`. -/
inductive ValidAst : AstKind → Ast → Prop where
  -- Statements
  | funcDef {c name ar body decs ret tc tps l} :
      (c = .FunctionDef ∨ c = .AsyncFunctionDef) → LocValid l →
      ValidIdent name → ValidAst .args ar →
      body ≠ [] → (∀ s ∈ body, ValidAst .stmt s) →
      (∀ d ∈ decs, ValidAst (.expr .Load) d) →
      (ret ≠ .null → ValidAst (.expr .Load) ret) →
      (∀ tp ∈ tps, ValidAst .typeParam tp) →
      ValidAst .stmt (.node c [name, ar, .seq body, .seq decs, ret, tc, .seq tps] (some l))
  | classDef {name bases kws body decs tps l} :
      LocValid l → ValidIdent name →
      (∀ b ∈ bases, ValidAst (.expr .Load) b) →
      (∀ k ∈ kws, ValidAst .keyword k) →
      body ≠ [] → (∀ s ∈ body, ValidAst .stmt s) →
      (∀ d ∈ decs, ValidAst (.expr .Load) d) →
      (∀ tp ∈ tps, ValidAst .typeParam tp) →
      ValidAst .stmt (.node .ClassDef [name, .seq bases, .seq kws, .seq body, .seq decs, .seq tps] (some l))
  | retStmt {v l} :
      LocValid l → (v ≠ .null → ValidAst (.expr .Load) v) →
      ValidAst .stmt (.node .Return [v] (some l))
  | delStmt {ts l} :
      LocValid l → ts ≠ [] → (∀ t ∈ ts, ValidAst (.expr .Del) t) →
      ValidAst .stmt (.node .Delete [.seq ts] (some l))
  | assignStmt {ts v tc l} :
      LocValid l → ts ≠ [] → (∀ t ∈ ts, ValidAst (.expr .Store) t) →
      ValidAst (.expr .Load) v →
      ValidAst .stmt (.node .Assign [.seq ts, v, tc] (some l))
  | augAssignStmt {t op v l} :
      LocValid l → ValidAst (.expr .Store) t → ValidAst (.expr .Load) v →
      ValidAst .stmt (.node .AugAssign [t, op, v] (some l))
  | annAssignStmt {t ann v simple l} :
      LocValid l → (simple = .int 0 ∨ ValidName .Store t) →
      ValidAst (.expr .Store) t → ValidAst (.expr .Load) ann →
      (v ≠ .null → ValidAst (.expr .Load) v) →
      ValidAst .stmt (.node .AnnAssign [t, ann, v, simple] (some l))
  | typeAliasStmt {name tps v l} :
      LocValid l → ValidName .Store name →
      (∀ tp ∈ tps, ValidAst .typeParam tp) → ValidAst (.expr .Load) v →
      ValidAst .stmt (.node .TypeAlias [name, .seq tps, v] (some l))
  | forStmt {c t it body orelse tc l} :
      (c = .For ∨ c = .AsyncFor) → LocValid l →
      ValidAst (.expr .Store) t → ValidAst (.expr .Load) it →
      body ≠ [] → (∀ s ∈ body, ValidAst .stmt s) →
      (∀ s ∈ orelse, ValidAst .stmt s) →
      ValidAst .stmt (.node c [t, it, .seq body, .seq orelse, tc] (some l))
  | whileIfStmt {c t body orelse l} :
      (c = .While ∨ c = .If) → LocValid l →
      ValidAst (.expr .Load) t →
      body ≠ [] → (∀ s ∈ body, ValidAst .stmt s) →
      (∀ s ∈ orelse, ValidAst .stmt s) →
      ValidAst .stmt (.node c [t, .seq body, .seq orelse] (some l))
  | withStmt {c items body tc l} :
      (c = .With ∨ c = .AsyncWith) → LocValid l →
      items ≠ [] → (∀ it ∈ items, ValidAst .withItem it) →
      body ≠ [] → (∀ s ∈ body, ValidAst .stmt s) →
      ValidAst .stmt (.node c [.seq items, .seq body, tc] (some l))
  | matchStmt {subj cases l} :
      LocValid l → ValidAst (.expr .Load) subj →
      cases ≠ [] → (∀ cs ∈ cases, ValidAst .case_ cs) →
      ValidAst .stmt (.node .Match [subj, .seq cases] (some l))
  | raiseStmt {exc cause l} :
      LocValid l → (exc = .null → cause = .null) →
      (exc ≠ .null → ValidAst (.expr .Load) exc) →
      (cause ≠ .null → ValidAst (.expr .Load) cause) →
      ValidAst .stmt (.node .Raise [exc, cause] (some l))
  | tryStmt {c body handlers orelse finalbody l} :
      (c = .Try ∨ c = .TryStar) → LocValid l →
      body ≠ [] → (∀ s ∈ body, ValidAst .stmt s) →
      (∀ h ∈ handlers, ValidAst .handler h) →
      (∀ s ∈ orelse, ValidAst .stmt s) →
      (∀ s ∈ finalbody, ValidAst .stmt s) →
      (handlers ≠ [] ∨ (finalbody ≠ [] ∧ orelse = [])) →
      ValidAst .stmt (.node c [.seq body, .seq handlers, .seq orelse, .seq finalbody] (some l))
  | assertStmt {t m l} :
      LocValid l → ValidAst (.expr .Load) t → (m ≠ .null → ValidAst (.expr .Load) m) →
      ValidAst .stmt (.node .Assert [t, m] (some l))
  | importStmt {names isLazy l} :
      LocValid l → names ≠ [] → (∀ a ∈ names, ValidAst .alias_ a) →
      ValidAst .stmt (.node .Import [.seq names, isLazy] (some l))
  | importFromStmt {mod names lvl isLazy l} :
      LocValid l → 0 ≤ lvl → names ≠ [] → (∀ a ∈ names, ValidAst .alias_ a) →
      ValidAst .stmt (.node .ImportFrom [mod, .seq names, .int lvl, isLazy] (some l))
  | globalNonlocalStmt {c names l} :
      (c = .Global ∨ c = .Nonlocal) → LocValid l → names ≠ [] →
      ValidAst .stmt (.node c [.seq names] (some l))
  | exprStmt {v l} :
      LocValid l → ValidAst (.expr .Load) v →
      ValidAst .stmt (.node .Expr [v] (some l))
  | trivialStmt {c l} :
      (c = .Pass ∨ c = .Break ∨ c = .Continue) → LocValid l →
      ValidAst .stmt (.node c [] (some l))
  -- Expressions
  | boolOp {op vs l} :
      LocValid l → 2 ≤ vs.length → (∀ v ∈ vs, ValidAst (.expr .Load) v) →
      ValidAst (.expr .Load) (.node .BoolOp [op, .seq vs] (some l))
  | binOp {le op ri l} :
      LocValid l → ValidAst (.expr .Load) le → ValidAst (.expr .Load) ri →
      ValidAst (.expr .Load) (.node .BinOp [le, op, ri] (some l))
  | unaryOp {op e l} :
      LocValid l → ValidAst (.expr .Load) e →
      ValidAst (.expr .Load) (.node .UnaryOp [op, e] (some l))
  | lambdaExpr {ar body l} :
      LocValid l → ValidAst .args ar → ValidAst (.expr .Load) body →
      ValidAst (.expr .Load) (.node .Lambda [ar, body] (some l))
  | ifExp {t b o l} :
      LocValid l → ValidAst (.expr .Load) t → ValidAst (.expr .Load) b → ValidAst (.expr .Load) o →
      ValidAst (.expr .Load) (.node .IfExp [t, b, o] (some l))
  | dictExpr {ks vs l} :
      LocValid l → ks.length = vs.length →
      (∀ k ∈ ks, k ≠ .null → ValidAst (.expr .Load) k) →
      (∀ v ∈ vs, ValidAst (.expr .Load) v) →
      ValidAst (.expr .Load) (.node .Dict [.seq ks, .seq vs] (some l))
  | setExpr {elts l} :
      LocValid l → (∀ e ∈ elts, ValidAst (.expr .Load) e) →
      ValidAst (.expr .Load) (.node .Set [.seq elts] (some l))
  | compExpr {c elt gens l} :
      (c = .ListComp ∨ c = .SetComp ∨ c = .GeneratorExp) → LocValid l →
      ValidAst (.expr .Load) elt → gens ≠ [] → (∀ g ∈ gens, ValidAst .comp g) →
      ValidAst (.expr .Load) (.node c [elt, .seq gens] (some l))
  | dictCompExpr {k v gens l} :
      LocValid l → ValidAst (.expr .Load) k → (v ≠ .null → ValidAst (.expr .Load) v) →
      gens ≠ [] → (∀ g ∈ gens, ValidAst .comp g) →
      ValidAst (.expr .Load) (.node .DictComp [k, v, .seq gens] (some l))
  | yieldExpr {v l} :
      LocValid l → (v ≠ .null → ValidAst (.expr .Load) v) →
      ValidAst (.expr .Load) (.node .Yield [v] (some l))
  | yieldFromAwait {c v l} :
      (c = .YieldFrom ∨ c = .Await) → LocValid l → ValidAst (.expr .Load) v →
      ValidAst (.expr .Load) (.node c [v] (some l))
  | compareExpr {left ops comps l} :
      LocValid l → ValidAst (.expr .Load) left →
      comps ≠ [] → comps.length = ops.length →
      (∀ c ∈ comps, ValidAst (.expr .Load) c) →
      ValidAst (.expr .Load) (.node .Compare [left, .seq ops, .seq comps] (some l))
  | callExpr {fn args kws l} :
      LocValid l → ValidAst (.expr .Load) fn →
      (∀ a ∈ args, ValidAst (.expr .Load) a) →
      (∀ k ∈ kws, ValidAst .keyword k) →
      ValidAst (.expr .Load) (.node .Call [fn, .seq args, .seq kws] (some l))
  | constantExpr {val kind l} :
      LocValid l → ValidAst (.expr .Load) (.node .Constant [val, kind] (some l))
  | joinedTemplateStr {c vs l} :
      (c = .JoinedStr ∨ c = .TemplateStr) → LocValid l →
      (∀ v ∈ vs, ValidAst (.expr .Load) v) →
      ValidAst (.expr .Load) (.node c [.seq vs] (some l))
  | formattedValueExpr {v conv spec l} :
      LocValid l → ValidAst (.expr .Load) v → (spec ≠ .null → ValidAst (.expr .Load) spec) →
      ValidAst (.expr .Load) (.node .FormattedValue [v, conv, spec] (some l))
  | interpolationExpr {v str conv spec l} :
      LocValid l → ValidAst (.expr .Load) v → (spec ≠ .null → ValidAst (.expr .Load) spec) →
      ValidAst (.expr .Load) (.node .Interpolation [v, str, conv, spec] (some l))
  | sliceExpr {a b s l} :
      LocValid l → (a ≠ .null → ValidAst (.expr .Load) a) →
      (b ≠ .null → ValidAst (.expr .Load) b) → (s ≠ .null → ValidAst (.expr .Load) s) →
      ValidAst (.expr .Load) (.node .Slice [a, b, s] (some l))
  | namedExpr {target val l} :
      LocValid l → ValidName .Store target → ValidAst (.expr .Load) val →
      ValidAst (.expr .Load) (.node .NamedExpr [target, val] (some l))
  | attributeExpr {ctx v attr l} :
      LocValid l → ValidAst (.expr .Load) v →
      ValidAst (.expr ctx) (.node .Attribute [v, attr, .node ctx [] none] (some l))
  | subscriptExpr {ctx v s l} :
      LocValid l → ValidAst (.expr .Load) v → ValidAst (.expr .Load) s →
      ValidAst (.expr ctx) (.node .Subscript [v, s, .node ctx [] none] (some l))
  | starredExpr {ctx v l} :
      LocValid l → ValidAst (.expr ctx) v →
      ValidAst (.expr ctx) (.node .Starred [v, .node ctx [] none] (some l))
  | listTupleExpr {c ctx elts l} :
      (c = .List ∨ c = .Tuple) → LocValid l →
      (∀ e ∈ elts, ValidAst (.expr ctx) e) →
      ValidAst (.expr ctx) (.node c [.seq elts, .node ctx [] none] (some l))
  | nameExpr {ctx id l} :
      LocValid l → ValidIdent id →
      ValidAst (.expr ctx) (.node .Name [id, .node ctx [] none] (some l))
  -- Patterns
  | matchValuePat {starOk v l} :
      LocValid l → ValidAst (.expr .Load) v → IsMatchValShape v →
      ValidAst (.pat starOk) (.node .MatchValue [v] (some l))
  | matchSingletonPat {starOk v l} :
      LocValid l → (v = .none ∨ v = .true_ ∨ v = .false_) →
      ValidAst (.pat starOk) (.node .MatchSingleton [.const v] (some l))
  | matchSequencePat {starOk ps l} :
      LocValid l → (∀ p ∈ ps, ValidAst (.pat true) p) →
      ValidAst (.pat starOk) (.node .MatchSequence [.seq ps] (some l))
  | matchMappingPat {starOk ks ps rest l} :
      LocValid l → ks.length = ps.length →
      (rest = .null ∨ ValidCaptureId rest) →
      (∀ k ∈ ks, ValidAst (.expr .Load) k) →
      (∀ k ∈ ks, IsMapKeyShape k) →
      (∀ p ∈ ps, ValidAst (.pat false) p) →
      ValidAst (.pat starOk) (.node .MatchMapping [.seq ks, .seq ps, rest] (some l))
  | matchClassPat {starOk cls ps kwdAttrs kwdPs l} :
      LocValid l → kwdAttrs.length = kwdPs.length →
      ValidAst (.expr .Load) cls → IsNameOrAttr cls →
      (∀ n ∈ kwdAttrs, ValidIdent n) →
      (∀ p ∈ ps, ValidAst (.pat false) p) →
      (∀ p ∈ kwdPs, ValidAst (.pat false) p) →
      ValidAst (.pat starOk) (.node .MatchClass [cls, .seq ps, .seq kwdAttrs, .seq kwdPs] (some l))
  | matchStarPat {name l} :
      LocValid l → (name = .null ∨ ValidCaptureId name) →
      ValidAst (.pat true) (.node .MatchStar [name] (some l))
  | matchAsPat {starOk pat name l} :
      LocValid l →
      (pat ≠ .null → ValidAst (.pat false) pat) →
      (pat ≠ .null → ValidCaptureId name) →
      (name ≠ .null → ValidCaptureId name) →
      ValidAst (.pat starOk) (.node .MatchAs [pat, name] (some l))
  | matchOrPat {starOk ps l} :
      LocValid l → 2 ≤ ps.length → (∀ p ∈ ps, ValidAst (.pat false) p) →
      ValidAst (.pat starOk) (.node .MatchOr [.seq ps] (some l))
  -- Sub-nodes
  | argsNode {posonly args vararg kwonly kwDefaults kwarg defaults} :
      (∀ a ∈ posonly, ValidAst .arg a) →
      (∀ a ∈ args, ValidAst .arg a) →
      (vararg ≠ .null → ValidAst .arg vararg) →
      (∀ a ∈ kwonly, ValidAst .arg a) →
      (kwarg ≠ .null → ValidAst .arg kwarg) →
      defaults.length ≤ posonly.length + args.length →
      kwDefaults.length = kwonly.length →
      (∀ d ∈ defaults, ValidAst (.expr .Load) d) →
      (∀ d ∈ kwDefaults, d ≠ .null → ValidAst (.expr .Load) d) →
      ValidAst .args (.node .arguments_
        [.seq posonly, .seq args, vararg, .seq kwonly, .seq kwDefaults, kwarg, .seq defaults] none)
  | argNode {name ann tc l} :
      LocValid l → (ann ≠ .null → ValidAst (.expr .Load) ann) →
      ValidAst .arg (.node .arg_ [name, ann, tc] (some l))
  | keywordNode {arg val l} :
      ValidAst (.expr .Load) val →
      ValidAst .keyword (.node .keyword_ [arg, val] l)
  | compNode {target iter ifs isAsync} :
      ValidAst (.expr .Store) target → ValidAst (.expr .Load) iter →
      (∀ e ∈ ifs, ValidAst (.expr .Load) e) →
      ValidAst .comp (.node .comprehension_ [target, iter, .seq ifs, isAsync] none)
  | withItemNode {ctxExpr vars} :
      ValidAst (.expr .Load) ctxExpr → (vars ≠ .null → ValidAst (.expr .Store) vars) →
      ValidAst .withItem (.node .withitem_ [ctxExpr, vars] none)
  | caseNode {pat guard body} :
      ValidAst (.pat false) pat → (guard ≠ .null → ValidAst (.expr .Load) guard) →
      body ≠ [] → (∀ s ∈ body, ValidAst .stmt s) →
      ValidAst .case_ (.node .match_case_ [pat, guard, .seq body] none)
  | handlerNode {ty name body l} :
      LocValid l → (ty ≠ .null → ValidAst (.expr .Load) ty) →
      (name = .null ∨ ValidIdent name) →
      body ≠ [] → (∀ s ∈ body, ValidAst .stmt s) →
      ValidAst .handler (.node .ExceptHandler [ty, name, .seq body] (some l))
  | typeVarNode {name bound dflt l} :
      LocValid l → ValidIdent name →
      (bound ≠ .null → ValidAst (.expr .Load) bound) →
      (dflt ≠ .null → ValidAst (.expr .Load) dflt) →
      ValidAst .typeParam (.node .TypeVar [name, bound, dflt] (some l))
  | paramSpecTupleNode {c name dflt l} :
      (c = .ParamSpec ∨ c = .TypeVarTuple) → LocValid l → ValidIdent name →
      (dflt ≠ .null → ValidAst (.expr .Load) dflt) →
      ValidAst .typeParam (.node c [name, dflt] (some l))
  | aliasNode {name asname l} :
      ValidIdent name → (asname = .null ∨ ValidIdent asname) →
      ValidAst .alias_ (.node .alias_ [name, asname] l)

theorem ValidAst.nonNull {k : AstKind} {x : Ast} (h : ValidAst k x) : x ≠ .null := by
  cases h <;> simp

theorem ValidAst.isNull_false {k : AstKind} {x : Ast} (h : ValidAst k x) : isNull x = false := by
  cases h <;> rfl

theorem ValidAst.pat_mono {p : Ast} (h : ValidAst (.pat false) p) : ValidAst (.pat true) p := by
  cases h with
  | matchValuePat hl hv hs => exact .matchValuePat hl hv hs
  | matchSingletonPat hl hv => exact .matchSingletonPat hl hv
  | matchSequencePat hl hps => exact .matchSequencePat hl hps
  | matchMappingPat hl hlen hrest hks hsh hps => exact .matchMappingPat hl hlen hrest hks hsh hps
  | matchClassPat hl hlen hcls hroot hka hps hkp => exact .matchClassPat hl hlen hcls hroot hka hps hkp
  | matchAsPat hl hp hpn hn => exact .matchAsPat hl hp hpn hn
  | matchOrPat hl hlen hps => exact .matchOrPat hl hlen hps

theorem list_map_id_of_mem {α : Type} {f : α → α} {xs : List α} (h : ∀ x ∈ xs, f x = x) :
    xs.map f = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, h x (List.mem_cons_self ..),
      ih (fun y hy => h y (List.mem_cons_of_mem _ hy))]

theorem ValidAst.setExprContext_id {ctx : Ctor} {e : Ast}
    (hctx : ctx = .Store ∨ ctx = .Del) (h : ValidAst (.expr ctx) e) (f : Nat) :
    setExprContext (.node ctx [] none) f e = e := by
  have hne : ctx ≠ .Load := by rcases hctx with rfl | rfl <;> decide
  generalize hk : AstKind.expr ctx = k at h
  induction h generalizing f with
  | attributeExpr hl hv =>
    cases hk; cases f with | zero => rfl | succ f => rfl
  | subscriptExpr hl hv hs =>
    cases hk; cases f with | zero => rfl | succ f => rfl
  | starredExpr hl hv ih =>
    cases hk
    cases f with
    | zero => rfl
    | succ f => simp only [setExprContext, ih f rfl]
  | listTupleExpr hc hl helts ih =>
    cases hk
    cases f with
    | zero => rfl
    | succ f =>
      rcases hc with rfl | rfl <;>
      · simp only [setExprContext, seqOf]
        congr 1; congr 1; congr 1
        exact list_map_id_of_mem (fun e he => ih e he f rfl)
  | nameExpr hl hid =>
    cases hk; cases f with | zero => rfl | succ f => rfl
  | _ => cases hk; try exact absurd rfl hne

/-! ### `astSize` arithmetic & soundness of `ValidAst` into `Check.validate` -/

theorem astSize_pos (x : Ast) : 1 ≤ astSize x := by
  cases x <;> simp [astSize]

theorem sizeList_cons (x : Ast) (xs : List Ast) :
    astSize.sizeList (x :: xs) = astSize x + astSize.sizeList xs := rfl

theorem sizeList_nil : astSize.sizeList [] = 0 := rfl

theorem astSize_node (c : Ctor) (fs : List Ast) (l : Option Loc) :
    astSize (.node c fs l) = 1 + astSize.sizeList fs := rfl

theorem astSize_seq (xs : List Ast) : astSize (.seq xs) = 1 + astSize.sizeList xs := rfl

theorem validRealNum_ensureLiteralNumber {e : Ast} (h : ValidRealNum e) :
    ensureLiteralNumber e true false = true ∧ ensureLiteralNumber e true true = true := by
  obtain ⟨v, k, l, rfl, _, ⟨n, rfl⟩ | ⟨b, rfl⟩⟩ := h <;> exact ⟨rfl, rfl⟩

theorem validImagNum_ensureLiteralNumber {e : Ast} (h : ValidImagNum e) :
    ensureLiteralNumber e false true = true ∧ ensureLiteralNumber e true true = true := by
  obtain ⟨r, i, k, l, rfl, _⟩ := h; exact ⟨rfl, rfl⟩

theorem validSignedReal_ensure {e : Ast} (h : ValidSignedReal e) :
    (match e with
     | .node .Constant _ _ => ensureLiteralNumber e true false
     | .node .UnaryOp _ _ => ensureLiteralSigned e true false
     | _ => false) = true := by
  rcases h with hr | ⟨op, inner, l, rfl, _, hop, hr⟩
  · obtain ⟨v, k, l, rfl, _, hv⟩ := hr
    exact (validRealNum_ensureLiteralNumber ⟨v, k, l, rfl, ‹_›, hv⟩).1
  · obtain ⟨v, k, li, rfl, hvi, hv⟩ := hr
    rcases hop with rfl | rfl <;>
    · simp only [ensureLiteralSigned, Bool.true_and]
      exact (validRealNum_ensureLiteralNumber ⟨v, k, li, rfl, hvi, hv⟩).1

theorem validSignedNum_ensure {e : Ast} (h : ValidSignedNum e) :
    (match e with
     | .node .Constant (.const v :: _) _ =>
       match v with
       | .int _ | .float _ | .bytes _ | .complex _ _ | .str _ => true
       | _ => false
     | .node .UnaryOp _ _ => ensureLiteralSigned e true true
     | _ => false) = true := by
  rcases h with (⟨v, k, l, rfl, _, ⟨n, rfl⟩ | ⟨b, rfl⟩⟩ | ⟨r, i, k, l, rfl, _⟩) |
    ⟨op, inner, l, rfl, _, hop, hnum⟩
  · rfl
  · rfl
  · rfl
  · rcases hnum with (⟨v, k, li, rfl, hvi, hv⟩ | ⟨r, i, k, li, rfl, hvi⟩)
    · rcases hop with rfl | rfl <;>
      · simp only [ensureLiteralSigned, Bool.true_and]
        exact (validRealNum_ensureLiteralNumber ⟨v, k, li, rfl, hvi, hv⟩).2
    · rcases hop with rfl | rfl <;> rfl

theorem list_len_ne_zero {α : Type} {xs : List α} (h : xs ≠ []) : xs.length ≠ 0 := by
  cases xs with
  | nil => exact absurd rfl h
  | cons _ _ => simp

theorem isNameOrAttr_classRoot {e : Ast} (h : IsNameOrAttr e) :
    ∀ f, astSize e ≤ f → classRoot f e = ok1 := by
  intro f
  induction f generalizing e with
  | zero => intro hf; have := astSize_pos e; omega
  | succ f ih =>
    intro hf
    cases e with
    | node c fs l =>
      cases c with
      | Name => rfl
      | Attribute =>
        cases fs with
        | nil => cases h
        | cons v rest =>
          dsimp only [IsNameOrAttr] at h
          simp only [classRoot]
          have hsz : astSize v ≤ f := by
            simp only [astSize_node, sizeList_cons] at hf; omega
          exact ih h hsz
      | _ => cases h
    | _ => cases h

theorem validateAliases_ok {xs : List Ast} (h : ∀ a ∈ xs, ValidAst .alias_ a) :
    validateAliases xs = ok1 := by
  induction xs with
  | nil => rfl
  | cons a rest ih =>
    have ha := h a (List.mem_cons_self ..)
    cases ha with
    | aliasNode hn has =>
      unfold validateAliases
      rw [validIdent_validateName hn]
      simp only [V.and, ok1]
      rcases has with rfl | has'
      · simp only [isNull, ↓reduceIte, V.and, ok1]
        exact ih (fun b hb => h b (List.mem_cons_of_mem _ hb))
      · obtain ⟨cs, rfl, h1, h2, h3⟩ := has'
        simp only [isNull, Bool.false_eq_true, ↓reduceIte]
        rw [validIdent_validateName ⟨cs, rfl, h1, h2, h3⟩]
        exact ih (fun b hb => h b (List.mem_cons_of_mem _ hb))

theorem foldl_validateName_ok {xs : List Ast} (h : ∀ n ∈ xs, ValidIdent n) :
    xs.foldl (fun acc n => acc.and fun _ => validateName n) ok1 = ok1 := by
  induction xs with
  | nil => rfl
  | cons n rest ih =>
    simp only [List.foldl_cons, V.and, ok1, validIdent_validateName (h n (List.mem_cons_self ..))]
    exact ih (fun m hm => h m (List.mem_cons_of_mem _ hm))

/-- List validation helper for `validateStmts`. -/
theorem validateStmts_of_all {xs : List Ast}
    (ih : ∀ x ∈ xs, ∀ f, 6 * astSize x ≤ f → validateStmt f x = ok1)
    (hne : ∀ x ∈ xs, isNull x = false) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validateStmts f xs = ok1 := by
  induction xs with
  | nil =>
    intro f hf
    cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      have hx_pos := astSize_pos x
      unfold validateStmts; dsimp only
      rw [hne x (List.mem_cons_self ..)]
      simp only [Bool.false_eq_true, ↓reduceIte]
      rw [ih x (List.mem_cons_self ..) f (by omega)]
      exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy))
        (fun y hy => hne y (List.mem_cons_of_mem _ hy)) f (by omega)

/-- List validation helper for `validateExprs`. -/
theorem validateExprs_of_all {xs : List Ast} {ctx : Ctor} {nullOk : Bool}
    (ih : ∀ x ∈ xs, (x = .null ∧ nullOk = true) ∨
      (isNull x = false ∧ ∀ f, 6 * astSize x ≤ f → validateExpr f x ctx = ok1)) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validateExprs f xs ctx nullOk = ok1 := by
  induction xs with
  | nil =>
    intro f hf
    cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      have hx_pos := astSize_pos x
      unfold validateExprs; dsimp only
      rcases ih x (List.mem_cons_self ..) with ⟨rfl, rfl⟩ | ⟨hnn, hx⟩
      · simp only [isNull, ↓reduceIte]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)
      · rw [hnn]; simp only [Bool.false_eq_true, ↓reduceIte]
        rw [hx f (by omega)]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)

/-- List validation helper for `validatePatterns`. -/
theorem validatePatterns_of_all {xs : List Ast} {starOk : Bool}
    (ih : ∀ x ∈ xs, ∀ f, 6 * astSize x ≤ f → validatePattern f x starOk = ok1) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validatePatterns f xs starOk = ok1 := by
  induction xs with
  | nil =>
    intro f hf; cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      have hx_pos := astSize_pos x
      unfold validatePatterns; dsimp only
      rw [ih x (List.mem_cons_self ..) f (by omega)]
      exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)

/-- List validation helper for `validateMappingKeys`. -/
theorem validateMappingKeys_of_all {xs : List Ast}
    (ih : ∀ x ∈ xs, isNull x = false ∧ IsMapKeyShape x ∧
      ∀ f, 6 * astSize x ≤ f → validateExpr f x .Load = ok1) :
    ∀ f, 6 * astSize.sizeList xs + 2 ≤ f → validateMappingKeys f xs = ok1 := by
  induction xs with
  | nil =>
    intro f hf; cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      have hx_pos := astSize_pos x
      obtain ⟨hnn, hsh, hve⟩ := ih x (List.mem_cons_self ..)
      have hrest := ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)
      have hmv : validateMatchValue f x = ok1 →
          validateMappingKeys (f + 1) (x :: rest) = ok1 := by
        intro hm
        unfold validateMappingKeys
        cases x with
        | null => cases hnn
        | node c fs l =>
          dsimp only
          split <;> try exact hrest
          rw [hm]; exact hrest
        | _ => dsimp only; rw [hm]; exact hrest
      rcases hsh with hmv_sh | ⟨v, k, l, rfl, hv⟩
      · apply hmv
        cases f with
        | zero => omega
        | succ f' =>
          unfold validateMatchValue; dsimp only
          rw [hve f' (by omega)]
          simp only [V.and, ok1]
          rcases hmv_sh with hsn | ⟨le, op, ri, l, rfl, hop, hlr, hri⟩ |
            ⟨v, k, l, rfl, ⟨s, rfl⟩ | ⟨b, rfl⟩⟩ | ⟨fs, l, rfl⟩ | ⟨fs, l, rfl⟩ | ⟨fs, l, rfl⟩
          · have hok := validSignedNum_ensure hsn
            rcases hsn with (⟨v, k, l, rfl, _, ⟨n, rfl⟩ | ⟨b, rfl⟩⟩ | ⟨r, i, k, l, rfl, _⟩) |
              ⟨op, inner, l, rfl, _, _, _⟩ <;> simp_all [ok1]
          · have hcmp : ensureLiteralComplex (.node .BinOp [le, .node op [] none, ri] (some l)) = true := by
              obtain ⟨r, i, kr, lr, rfl, _⟩ := hri
              rcases hlr with ⟨v, kl, ll, rfl, _, ⟨n, rfl⟩ | ⟨b, rfl⟩⟩ |
                ⟨op2, inner, ll, rfl, _, hop2, ⟨v, kl, li, rfl, _, ⟨n, rfl⟩ | ⟨b, rfl⟩⟩⟩ <;>
                rcases hop with rfl | rfl <;>
                first | rfl | (rcases hop2 with rfl | rfl <;> rfl)
            simp only [hcmp, ↓reduceIte, ok1]
          · rfl
          · rfl
          · rfl
          · rfl
          · rfl
      · unfold validateMappingKeys; dsimp only
        rcases hv with rfl | rfl | rfl <;> exact hrest

/-- List helpers for `validateArgs`, `validateKeywords`, `validateComps`, `validateWithItems`,
`validateCases`, `validateHandlers`, `validateTypeParams`. -/
theorem validateArgs_of_all {xs : List Ast}
    (ih : ∀ x ∈ xs, ∃ n ann tc l, x = .node .arg_ [n, ann, tc] (some l) ∧ LocValid l ∧
      (ann = .null ∨ (isNull ann = false ∧ ∀ f, 6 * astSize ann ≤ f → validateExpr f ann .Load = ok1))) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validateArgs f xs = ok1 := by
  induction xs with
  | nil => intro f hf; cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      obtain ⟨n, ann, tc, l, rfl, hl, hann⟩ := ih x (List.mem_cons_self ..)
      have hx_pos := astSize_pos (.node .arg_ [n, ann, tc] (some l))
      unfold validateArgs; dsimp only
      rw [locValid_validatePositions hl]; simp only [V.and, ok1]
      rcases hann with rfl | ⟨hnn, hve⟩
      · simp only [isNull, ↓reduceIte]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)
      · rw [hnn]; simp only [Bool.false_eq_true, ↓reduceIte]
        have hsz : astSize ann ≤ astSize (.node .arg_ [n, ann, tc] (some l)) := by
          simp only [astSize_node, sizeList_cons]; omega
        rw [hve f (by omega)]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)

theorem validateKeywords_of_all {xs : List Ast}
    (ih : ∀ x ∈ xs, ∃ a v l, x = .node .keyword_ [a, v] l ∧
      ∀ f, 6 * astSize v ≤ f → validateExpr f v .Load = ok1) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validateKeywords f xs = ok1 := by
  induction xs with
  | nil => intro f hf; cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      obtain ⟨a, v, l, rfl, hve⟩ := ih x (List.mem_cons_self ..)
      have hx_pos := astSize_pos (.node .keyword_ [a, v] l)
      have hsz : astSize v ≤ astSize (.node .keyword_ [a, v] l) := by
        simp only [astSize_node, sizeList_cons]; omega
      unfold validateKeywords; dsimp only
      rw [hve f (by omega)]
      exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)

theorem validateComps_of_all {xs : List Ast}
    (ih : ∀ x ∈ xs, ∃ t it ifs ia, x = .node .comprehension_ [t, it, .seq ifs, ia] none ∧
      (∀ f, 6 * astSize t ≤ f → validateExpr f t .Store = ok1) ∧
      (∀ f, 6 * astSize it ≤ f → validateExpr f it .Load = ok1) ∧
      (∀ e ∈ ifs, isNull e = false ∧ ∀ f, 6 * astSize e ≤ f → validateExpr f e .Load = ok1)) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validateComps f xs = ok1 := by
  induction xs with
  | nil => intro f hf; cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      obtain ⟨t, it, ifs, ia, rfl, ht, hit, hifs⟩ := ih x (List.mem_cons_self ..)
      have hx_pos := astSize_pos (.node .comprehension_ [t, it, .seq ifs, ia] none)
      have hsz_t : astSize t ≤ astSize (.node .comprehension_ [t, it, .seq ifs, ia] none) := by
        simp only [astSize_node, sizeList_cons]; omega
      have hsz_it : astSize it ≤ astSize (.node .comprehension_ [t, it, .seq ifs, ia] none) := by
        simp only [astSize_node, sizeList_cons]; omega
      have hsz_ifs : 6 * astSize.sizeList ifs + 1 ≤ f := by
        simp only [astSize_node, astSize_seq, sizeList_cons] at hf; omega
      unfold validateComps; dsimp only
      rw [ht f (by omega), hit f (by omega)]
      simp only [V.and, ok1, seqL]
      rw [validateExprs_of_all (fun e he => Or.inr (hifs e he)) f hsz_ifs]
      exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)

theorem validateWithItems_of_all {xs : List Ast}
    (ih : ∀ x ∈ xs, ∃ ce vs, x = .node .withitem_ [ce, vs] none ∧
      (∀ f, 6 * astSize ce ≤ f → validateExpr f ce .Load = ok1) ∧
      (vs = .null ∨ (isNull vs = false ∧ ∀ f, 6 * astSize vs ≤ f → validateExpr f vs .Store = ok1))) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validateWithItems f xs = ok1 := by
  induction xs with
  | nil => intro f hf; cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      obtain ⟨ce, vs, rfl, hce, hvs⟩ := ih x (List.mem_cons_self ..)
      have hx_pos := astSize_pos (.node .withitem_ [ce, vs] none)
      have hsz_ce : astSize ce ≤ astSize (.node .withitem_ [ce, vs] none) := by
        simp only [astSize_node, sizeList_cons]; omega
      unfold validateWithItems; dsimp only
      rw [hce f (by omega)]; simp only [V.and, ok1]
      rcases hvs with rfl | ⟨hnn, hv⟩
      · simp only [isNull, ↓reduceIte]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)
      · rw [hnn]; simp only [Bool.false_eq_true, ↓reduceIte]
        have hsz_vs : astSize vs ≤ astSize (.node .withitem_ [ce, vs] none) := by
          simp only [astSize_node, sizeList_cons]; omega
        rw [hv f (by omega)]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)

theorem validateCases_of_all {xs : List Ast}
    (ih : ∀ x ∈ xs, ∃ pat g body, x = .node .match_case_ [pat, g, .seq body] none ∧
      (∀ f, 6 * astSize pat ≤ f → validatePattern f pat false = ok1) ∧
      (g = .null ∨ (isNull g = false ∧ ∀ f, 6 * astSize g ≤ f → validateExpr f g .Load = ok1)) ∧
      body ≠ [] ∧ (∀ s ∈ body, isNull s = false ∧ ∀ f, 6 * astSize s ≤ f → validateStmt f s = ok1)) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validateCases f xs = ok1 := by
  induction xs with
  | nil => intro f hf; cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      obtain ⟨pat, g, body, rfl, hpat, hg, hne, hbody⟩ := ih x (List.mem_cons_self ..)
      have hx_pos := astSize_pos (.node .match_case_ [pat, g, .seq body] none)
      have hsz_p : astSize pat ≤ astSize (.node .match_case_ [pat, g, .seq body] none) := by
        simp only [astSize_node, sizeList_cons]; omega
      have hvb : validateBody f (.seq body) "match_case" = ok1 := by
        cases f with
        | zero => simp only [astSize_node, astSize_seq, sizeList_cons] at hf; omega
        | succ f' =>
          unfold validateBody validateNonemptySeq
          have hlen : seqLen (.seq body) ≠ 0 := by
            simp only [seqLen, seqL]; exact list_len_ne_zero hne
          simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
          exact validateStmts_of_all (fun s hs => (hbody s hs).2) (fun s hs => (hbody s hs).1) f' (by
            simp only [astSize_node, astSize_seq, sizeList_cons] at hf; omega)
      unfold validateCases; dsimp only
      rw [hpat f (by omega)]; simp only [V.and, ok1]
      rcases hg with rfl | ⟨hnn, hv⟩
      · simp only [isNull, ↓reduceIte, hvb]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)
      · rw [hnn]; simp only [Bool.false_eq_true, ↓reduceIte]
        have hsz_g : astSize g ≤ astSize (.node .match_case_ [pat, g, .seq body] none) := by
          simp only [astSize_node, sizeList_cons]; omega
        rw [hv f (by omega)]; simp only [hvb]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)

theorem validateHandlers_of_all {xs : List Ast} {isTry : Bool}
    (ih : ∀ x ∈ xs, ∃ ty n body l, x = .node .ExceptHandler [ty, n, .seq body] (some l) ∧
      LocValid l ∧
      (ty = .null ∨ (isNull ty = false ∧ ∀ f, 6 * astSize ty ≤ f → validateExpr f ty .Load = ok1)) ∧
      (n = .null ∨ ValidIdent n) ∧
      body ≠ [] ∧ (∀ s ∈ body, isNull s = false ∧ ∀ f, 6 * astSize s ≤ f → validateStmt f s = ok1)) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validateHandlers f xs isTry = ok1 := by
  induction xs with
  | nil => intro f hf; cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      obtain ⟨ty, n, body, l, rfl, hl, hty, hn, hne, hbody⟩ := ih x (List.mem_cons_self ..)
      have hx_pos := astSize_pos (.node .ExceptHandler [ty, n, .seq body] (some l))
      have hvb : validateBody f (.seq body) "ExceptHandler" = ok1 := by
        cases f with
        | zero => simp only [astSize_node, astSize_seq, sizeList_cons] at hf; omega
        | succ f' =>
          unfold validateBody validateNonemptySeq
          have hlen : seqLen (.seq body) ≠ 0 := by
            simp only [seqLen, seqL]; exact list_len_ne_zero hne
          simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
          exact validateStmts_of_all (fun s hs => (hbody s hs).2) (fun s hs => (hbody s hs).1) f' (by
            simp only [astSize_node, astSize_seq, sizeList_cons] at hf; omega)
      have hpos : (if isTry = true then validatePositions (some l) else ok1) = ok1 := by
        cases isTry <;> simp [locValid_validatePositions hl]
      have hname : (if (isTry && !isNull n) = true then validateName n else ok1) = ok1 := by
        rcases hn with rfl | hn'
        · simp [isNull]
        · cases isTry <;> simp [validIdent_validateName hn']
      unfold validateHandlers; dsimp only
      rw [hpos, hname, hvb]
      rcases hty with rfl | ⟨hnn, hv⟩
      · simp only [isNull, ↓reduceIte, V.and, ok1]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)
      · rw [hnn]; simp only [Bool.false_eq_true, ↓reduceIte]
        have hsz_ty : astSize ty ≤ astSize (.node .ExceptHandler [ty, n, .seq body] (some l)) := by
          simp only [astSize_node, sizeList_cons]; omega
        rw [hv f (by omega)]; simp only [V.and, ok1]
        exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)

theorem validateTypeParams_of_all {xs : List Ast}
    (ih : ∀ x ∈ xs, isNull x = false ∧ ∀ f, 6 * astSize x ≤ f → validateTypeParam f x = ok1) :
    ∀ f, 6 * astSize.sizeList xs + 1 ≤ f → validateTypeParams f xs = ok1 := by
  induction xs with
  | nil => intro f hf; cases f with | zero => omega | succ f => rfl
  | cons x rest ihL =>
    intro f hf
    cases f with
    | zero => omega
    | succ f =>
      simp only [sizeList_cons] at hf
      have hx_pos := astSize_pos x
      unfold validateTypeParams; dsimp only
      rw [(ih x (List.mem_cons_self ..)).1]
      simp only [Bool.false_eq_true, ↓reduceIte]
      rw [(ih x (List.mem_cons_self ..)).2 f (by omega)]
      exact ihL (fun y hy => ih y (List.mem_cons_of_mem _ hy)) f (by omega)

/-- Predicate dispatched by `AstKind` for our main soundness induction. -/
def ValidKindOk : AstKind → Ast → Prop
  | .stmt, x => ∀ f, 6 * astSize x ≤ f → validateStmt f x = ok1
  | .expr ctx, x => ∀ f, 6 * astSize x ≤ f → validateExpr f x ctx = ok1
  | .pat starOk, x => ∀ f, 6 * astSize x ≤ f → validatePattern f x starOk = ok1
  | .args, x => ∀ f, 6 * astSize x ≤ f → validateArguments f x = ok1
  | .arg, x => ∃ n ann tc l, x = .node .arg_ [n, ann, tc] (some l) ∧ LocValid l ∧
      (ann = .null ∨ (isNull ann = false ∧ ∀ f, 6 * astSize ann ≤ f → validateExpr f ann .Load = ok1))
  | .keyword, x => ∃ a v l, x = .node .keyword_ [a, v] l ∧
      ∀ f, 6 * astSize v ≤ f → validateExpr f v .Load = ok1
  | .comp, x => ∃ t it ifs ia, x = .node .comprehension_ [t, it, .seq ifs, ia] none ∧
      (∀ f, 6 * astSize t ≤ f → validateExpr f t .Store = ok1) ∧
      (∀ f, 6 * astSize it ≤ f → validateExpr f it .Load = ok1) ∧
      (∀ e ∈ ifs, isNull e = false ∧ ∀ f, 6 * astSize e ≤ f → validateExpr f e .Load = ok1)
  | .withItem, x => ∃ ce vs, x = .node .withitem_ [ce, vs] none ∧
      (∀ f, 6 * astSize ce ≤ f → validateExpr f ce .Load = ok1) ∧
      (vs = .null ∨ (isNull vs = false ∧ ∀ f, 6 * astSize vs ≤ f → validateExpr f vs .Store = ok1))
  | .case_, x => ∃ pat g body, x = .node .match_case_ [pat, g, .seq body] none ∧
      (∀ f, 6 * astSize pat ≤ f → validatePattern f pat false = ok1) ∧
      (g = .null ∨ (isNull g = false ∧ ∀ f, 6 * astSize g ≤ f → validateExpr f g .Load = ok1)) ∧
      body ≠ [] ∧ (∀ s ∈ body, isNull s = false ∧ ∀ f, 6 * astSize s ≤ f → validateStmt f s = ok1)
  | .handler, x => ∃ ty n body l, x = .node .ExceptHandler [ty, n, .seq body] (some l) ∧
      LocValid l ∧
      (ty = .null ∨ (isNull ty = false ∧ ∀ f, 6 * astSize ty ≤ f → validateExpr f ty .Load = ok1)) ∧
      (n = .null ∨ ValidIdent n) ∧
      body ≠ [] ∧ (∀ s ∈ body, isNull s = false ∧ ∀ f, 6 * astSize s ≤ f → validateStmt f s = ok1)
  | .typeParam, x => ∀ f, 6 * astSize x ≤ f → validateTypeParam f x = ok1
  | .alias_, x => ValidAst .alias_ x

theorem annAssign_simple_ok (t simple : Ast) :
    (simple = .int 0 ∨ ValidName .Store t) →
    (!(match t with | .node .Name _ _ => true | _ => false) &&
      (match simple with | .int 0 => false | _ => true)) = false := by
  intro h; rcases h with rfl | ⟨id, lt, rfl, _, _⟩ <;> simp

set_option maxHeartbeats 1600000 in
theorem validAst_sound {k : AstKind} {x : Ast} (h : ValidAst k x) : ValidKindOk k x := by
  induction h with
  | @funcDef c name ar body decs ret tc tps l hc hl hname har hne hbody hdecs hret htps ih_ar ih_b ih_d ih_r ih_tp =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    unfold validateStmt; dsimp only
    rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    have hvb : ∀ owner, validateBody f (.seq body) owner = ok1 := fun owner => by
      cases f with | zero => omega | succ f' =>
      unfold validateBody validateNonemptySeq
      have hlen : seqLen (.seq body) ≠ 0 := by
        simp only [seqLen, seqL]; exact list_len_ne_zero hne
      simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
      exact validateStmts_of_all ih_b (fun s hs => (hbody s hs).isNull_false) f' (by omega)
    rcases hc with rfl | rfl <;>
    · simp only [hvb, V.and, ok1, validIdent_validateName hname, seqL]
      rw [validateTypeParams_of_all (fun tp htp => ⟨(htps tp htp).isNull_false, ih_tp tp htp⟩) f (by omega)]
      rw [ih_ar f (by omega)]
      rw [validateExprs_of_all (fun d hd => Or.inr ⟨(hdecs d hd).isNull_false, ih_d d hd⟩) f (by omega)]
      simp only [V.and, ok1]
      by_cases hrn : ret = Ast.null
      · rw [hrn]; rfl
      · rw [(hret hrn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
        exact ih_r hrn f (by omega)
  | @classDef name bases kws body decs tps l hl hname hbases hkws hne hbody hdecs htps ih_ba ih_kw ih_b ih_d ih_tp =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    unfold validateStmt; dsimp only
    rw [locValid_validatePositions hl]; simp only [V.and, ok1, seqL]
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    have hvb : validateBody f (.seq body) "ClassDef" = ok1 := by
      cases f with | zero => omega | succ f' =>
      unfold validateBody validateNonemptySeq
      have hlen : seqLen (.seq body) ≠ 0 := by
        simp only [seqLen, seqL]; exact list_len_ne_zero hne
      simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
      exact validateStmts_of_all ih_b (fun s hs => (hbody s hs).isNull_false) f' (by omega)
    rw [hvb, validIdent_validateName hname]; simp only [V.and, ok1]
    rw [validateTypeParams_of_all (fun tp htp => ⟨(htps tp htp).isNull_false, ih_tp tp htp⟩) f (by omega)]
    rw [validateExprs_of_all (fun b hb => Or.inr ⟨(hbases b hb).isNull_false, ih_ba b hb⟩) f (by omega)]
    rw [validateKeywords_of_all ih_kw f (by omega)]
    exact validateExprs_of_all (fun d hd => Or.inr ⟨(hdecs d hd).isNull_false, ih_d d hd⟩) f (by omega)
  | @retStmt v l hl hv ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    by_cases hvn : v = Ast.null
    · rw [hvn]; rfl
    · rw [(hv hvn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
      exact ih_v hvn f (by omega)
  | @delStmt ts l hl hne hts ih_t =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    cases f with | zero => omega | succ f' =>
    unfold validateAssignlist validateNonemptySeq
    have hlen : seqLen (.seq ts) ≠ 0 := by
      simp only [seqLen, seqL]; exact list_len_ne_zero hne
    simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
    exact validateExprs_of_all (fun t ht => Or.inr ⟨(hts t ht).isNull_false, ih_t t ht⟩) f' (by omega)
  | @assignStmt ts v tc l hl hne hts hv ih_t ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    have hva : validateAssignlist f (.seq ts) .Store = ok1 := by
      cases f with | zero => omega | succ f' =>
      unfold validateAssignlist validateNonemptySeq
      have hlen : seqLen (.seq ts) ≠ 0 := by
        simp only [seqLen, seqL]; exact list_len_ne_zero hne
      simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
      exact validateExprs_of_all (fun t ht => Or.inr ⟨(hts t ht).isNull_false, ih_t t ht⟩) f' (by omega)
    rw [hva]; exact ih_v f (by omega)
  | augAssignStmt hl ht hv ih_t ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    rw [ih_t f (by omega)]; exact ih_v f (by omega)
  | @annAssignStmt t ann v simple l hl hsimp ht hann hv ih_t ih_ann ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    rcases hsimp with rfl | ⟨id, lt, rfl, _, _⟩
    · simp only [Bool.and_false, Bool.false_eq_true, ↓reduceIte]
      rw [ih_t f (by omega)]; simp only [V.and, ok1]
      by_cases hvn : v = Ast.null
      · rw [hvn]; simp only [isNull, ↓reduceIte]; exact ih_ann f (by omega)
      · rw [(hv hvn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
        rw [ih_v hvn f (by omega)]; exact ih_ann f (by omega)
    · simp only [Bool.not_true, Bool.false_and, Bool.false_eq_true, ↓reduceIte]
      rw [ih_t f (by omega)]; simp only [V.and, ok1]
      by_cases hvn : v = Ast.null
      · rw [hvn]; simp only [isNull, ↓reduceIte]; exact ih_ann f (by omega)
      · rw [(hv hvn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
        rw [ih_v hvn f (by omega)]; exact ih_ann f (by omega)
  | typeAliasStmt hl hname htps hv ih_tp ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    obtain ⟨id, lt, rfl, hlt, hid⟩ := hname
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, seqL]
    have hvn : validateExpr f (.node .Name [id, .node .Store [] none] (some lt)) .Store = ok1 := by
      cases f with | zero => omega | succ f' =>
      unfold validateExpr; dsimp only; rw [locValid_validatePositions hlt]; simp only [V.and, ok1, exprCtx,
        validIdent_validateName hid, ctxOfAst, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      cases f' with | zero => simp [astSize_node] at hf; omega | succ _ => rfl
    rw [hvn]; simp only [V.and, ok1]
    rw [validateTypeParams_of_all (fun tp htp => ⟨(htps tp htp).isNull_false, ih_tp tp htp⟩) f (by omega)]
    exact ih_v f (by omega)
  | @forStmt c t it body orelse tc l hc hl ht hit hne hbody hore ih_t ih_it ih_b ih_o =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    have hvb : ∀ owner, validateBody f (.seq body) owner = ok1 := fun owner => by
      cases f with | zero => omega | succ f' =>
      unfold validateBody validateNonemptySeq
      have hlen : seqLen (.seq body) ≠ 0 := by
        simp only [seqLen, seqL]; exact list_len_ne_zero hne
      simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
      exact validateStmts_of_all ih_b (fun s hs => (hbody s hs).isNull_false) f' (by omega)
    rcases hc with rfl | rfl <;>
    · dsimp only
      rw [ih_t f (by omega), ih_it f (by omega)]; simp only [V.and, ok1, hvb, seqL]
      exact validateStmts_of_all ih_o (fun s hs => (hore s hs).isNull_false) f (by omega)
  | @whileIfStmt c t body orelse l hc hl ht hne hbody hore ih_t ih_b ih_o =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    have hvb : ∀ owner, validateBody f (.seq body) owner = ok1 := fun owner => by
      cases f with | zero => omega | succ f' =>
      unfold validateBody validateNonemptySeq
      have hlen : seqLen (.seq body) ≠ 0 := by
        simp only [seqLen, seqL]; exact list_len_ne_zero hne
      simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
      exact validateStmts_of_all ih_b (fun s hs => (hbody s hs).isNull_false) f' (by omega)
    rcases hc with rfl | rfl <;>
    · dsimp only
      rw [ih_t f (by omega)]; simp only [V.and, ok1, hvb, seqL]
      exact validateStmts_of_all ih_o (fun s hs => (hore s hs).isNull_false) f (by omega)
  | @withStmt c items body tc l hc hl hne_i hit hne_b hbody ih_i ih_b =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    have hlen_i : seqLen (.seq items) ≠ 0 := by
      simp only [seqLen, seqL]; exact list_len_ne_zero hne_i
    have hvb : ∀ owner, validateBody f (.seq body) owner = ok1 := fun owner => by
      cases f with | zero => omega | succ f' =>
      unfold validateBody validateNonemptySeq
      have hlen : seqLen (.seq body) ≠ 0 := by
        simp only [seqLen, seqL]; exact list_len_ne_zero hne_b
      simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
      exact validateStmts_of_all ih_b (fun s hs => (hbody s hs).isNull_false) f' (by omega)
    rcases hc with rfl | rfl <;>
    · dsimp only
      unfold validateNonemptySeq
      simp only [bne_iff_ne, ne_eq, hlen_i, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
      rw [validateWithItems_of_all ih_i f (by omega)]
      exact hvb _
  | @matchStmt subj cases l hl hsubj hne hcases ih_s ih_c =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    rw [ih_s f (by omega)]; simp only [V.and, ok1]
    unfold validateNonemptySeq
    have hlen : seqLen (.seq cases) ≠ 0 := by
      simp only [seqLen, seqL]; exact list_len_ne_zero hne
    simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
    exact validateCases_of_all ih_c f (by omega)
  | @raiseStmt exc cause l hl hnc he hc ih_e ih_c =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    by_cases hen : exc = Ast.null
    · rw [hen, hnc hen]; rfl
    · rw [(he hen).isNull_false]; simp only [Bool.not_false, ↓reduceIte]
      rw [ih_e hen f (by omega)]; simp only [V.and, ok1]
      by_cases hcn : cause = Ast.null
      · rw [hcn]; rfl
      · rw [(hc hcn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
        exact ih_c hcn f (by omega)
  | @tryStmt c body handlers orelse finalbody l hc hl hne hbody hhand hore hfin hcond ih_b ih_h ih_o ih_f =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    cases f with | zero => omega | succ f' =>
    have hvb : ∀ owner, validateBody f' (.seq body) owner = ok1 := fun owner => by
      cases f' with | zero => omega | succ f'' =>
      unfold validateBody validateNonemptySeq
      have hlen : seqLen (.seq body) ≠ 0 := by
        simp only [seqLen, seqL]; exact list_len_ne_zero hne
      simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
      exact validateStmts_of_all ih_b (fun s hs => (hbody s hs).isNull_false) f'' (by omega)
    have hc1 : (seqLen (.seq handlers) == 0 && seqLen (.seq finalbody) == 0) = false := by
      simp only [seqLen, seqL]
      rcases hcond with h1 | ⟨h2, _⟩
      · have := list_len_ne_zero h1; simp [beq_false_of_ne this]
      · have := list_len_ne_zero h2; simp [beq_false_of_ne this]
    have hc2 : (seqLen (.seq handlers) == 0 && seqLen (.seq orelse) != 0) = false := by
      simp only [seqLen, seqL]
      rcases hcond with h1 | ⟨_, h3⟩
      · have := list_len_ne_zero h1; simp [beq_false_of_ne this]
      · subst h3; simp
    rcases hc with rfl | rfl <;>
    · dsimp only; unfold validateTry
      rw [hvb]; simp only [V.and, ok1, hc1, hc2, Bool.false_eq_true, ↓reduceIte, seqL]
      rw [validateHandlers_of_all ih_h f' (by omega)]
      rw [validateStmts_of_all ih_f (fun s hs => (hfin s hs).isNull_false) f' (by omega)]
      exact validateStmts_of_all ih_o (fun s hs => (hore s hs).isNull_false) f' (by omega)
  | @assertStmt t m l hl ht hm ih_t ih_m =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    rw [ih_t f (by omega)]; simp only [V.and, ok1]
    by_cases hmn : m = Ast.null
    · rw [hmn]; rfl
    · rw [(hm hmn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
      exact ih_m hmn f (by omega)
  | @importStmt names isLazy l hl hne hal _ =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    unfold validateImportNames validateNonemptySeq
    have hlen : seqLen (.seq names) ≠ 0 := by
      simp only [seqLen, seqL]; exact list_len_ne_zero hne
    simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
    exact validateAliases_ok hal
  | @importFromStmt mod names lvl isLazy l hl hlvl hne hal _ =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    have hneg : decide (lvl < (0 : Int)) = false := by simp; omega
    simp only [hneg, Bool.false_eq_true, ↓reduceIte]
    unfold validateImportNames validateNonemptySeq
    have hlen : seqLen (.seq names) ≠ 0 := by
      simp only [seqLen, seqL]; exact list_len_ne_zero hne
    simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, V.and, ok1, seqL]
    exact validateAliases_ok hal
  | @globalNonlocalStmt c names l hc hl hne =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    have hlen : seqLen (.seq names) ≠ 0 := by
      simp only [seqLen, seqL]; exact list_len_ne_zero hne
    rcases hc with rfl | rfl <;>
    · dsimp only; unfold validateNonemptySeq
      simp only [bne_iff_ne, ne_eq, hlen, not_false_eq_true, ↓reduceIte, ok1]
  | exprStmt hl hv ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    exact ih_v f (by omega)
  | trivialStmt hc hl =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    unfold validateStmt; dsimp only; rw [locValid_validatePositions hl]
    rcases hc with rfl | rfl | rfl <;> rfl
  -- Expressions
  | @boolOp op vs l hl hlen hvs ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, astSize_seq, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only
    have hlt : ¬(seqLen (.seq vs) < 2) := by simp only [seqLen, seqL]; omega
    simp only [hlt, ↓reduceIte, seqL]
    exact validateExprs_of_all (fun v hv => Or.inr ⟨(hvs v hv).isNull_false, ih_v v hv⟩) f' (by omega)
  | binOp hl hle hri ih_l ih_r =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only
    rw [ih_l f' (by omega)]; exact ih_r f' (by omega)
  | unaryOp hl he ih_e =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only; exact ih_e f' (by omega)
  | lambdaExpr hl har hb ih_a ih_b =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only
    rw [ih_a f' (by omega)]; exact ih_b f' (by omega)
  | ifExp hl ht hb ho ih_t ih_b ih_o =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only
    rw [ih_t f' (by omega), ih_b f' (by omega)]; exact ih_o f' (by omega)
  | @dictExpr ks vs l hl hlen hks hvs ih_k ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, astSize_seq, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only
    have hne : (seqLen (.seq ks) != seqLen (.seq vs)) = false := by simp [seqLen, seqL, hlen]
    simp only [hne, Bool.false_eq_true, ↓reduceIte, seqL]
    rw [validateExprs_of_all (fun k hk => by
      by_cases hkn : k = .null
      · exact Or.inl ⟨hkn, rfl⟩
      · exact Or.inr ⟨(hks k hk hkn).isNull_false, ih_k k hk hkn⟩) f' (by omega)]
    exact validateExprs_of_all (fun v hv => Or.inr ⟨(hvs v hv).isNull_false, ih_v v hv⟩) f' (by omega)
  | setExpr hl helts ih_e =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, astSize_seq, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only; simp only [seqL]
    exact validateExprs_of_all (fun e he => Or.inr ⟨(helts e he).isNull_false, ih_e e he⟩) f' (by omega)
  | @compExpr c elt gens l hc hl helt hne hgens ih_e ih_g =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, astSize_seq, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    have hvc : validateComprehension f' (.seq gens) = ok1 := by
      cases f' with | zero => omega | succ f'' =>
      unfold validateComprehension
      have hlen : (seqLen (.seq gens) == 0) = false :=
        beq_false_of_ne (by simp only [seqLen, seqL]; exact list_len_ne_zero hne)
      simp only [hlen, Bool.false_eq_true, ↓reduceIte, seqL]
      exact validateComps_of_all ih_g f'' (by omega)
    rcases hc with rfl | rfl | rfl <;>
    · unfold validateExprBody; dsimp only; rw [hvc]; exact ih_e f' (by omega)
  | @dictCompExpr k v gens l hl hk hv hne hgens ih_k ih_v ih_g =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, astSize_seq, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    have hvc : validateComprehension f' (.seq gens) = ok1 := by
      cases f' with | zero => omega | succ f'' =>
      unfold validateComprehension
      have hlen : (seqLen (.seq gens) == 0) = false :=
        beq_false_of_ne (by simp only [seqLen, seqL]; exact list_len_ne_zero hne)
      simp only [hlen, Bool.false_eq_true, ↓reduceIte, seqL]
      exact validateComps_of_all ih_g f'' (by omega)
    unfold validateExprBody; dsimp only; rw [hvc, ih_k f' (by omega)]; simp only [V.and, ok1]
    by_cases hvn : v = Ast.null
    · rw [hvn]; rfl
    · rw [(hv hvn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
      exact ih_v hvn f' (by omega)
  | @yieldExpr v l hl hv ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only
    by_cases hvn : v = Ast.null
    · rw [hvn]; rfl
    · rw [(hv hvn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
      exact ih_v hvn f' (by omega)
  | yieldFromAwait hc hl hv ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    rcases hc with rfl | rfl <;> (unfold validateExprBody; dsimp only; exact ih_v f' (by omega))
  | @compareExpr left ops comps l hl hleft hne hlen hcomps ih_l ih_c =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, astSize_seq, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only
    have h1 : (seqLen (.seq comps) == 0) = false :=
      beq_false_of_ne (by simp only [seqLen, seqL]; exact list_len_ne_zero hne)
    have h2 : (seqLen (.seq comps) != seqLen (.seq ops)) = false := by simp [seqLen, seqL, hlen]
    simp only [h1, h2, Bool.false_eq_true, ↓reduceIte, seqL]
    rw [validateExprs_of_all (fun c hc => Or.inr ⟨(hcomps c hc).isNull_false, ih_c c hc⟩) f' (by omega)]
    exact ih_l f' (by omega)
  | callExpr hl hfn hargs hkws ih_f ih_a ih_k =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, astSize_seq, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only; simp only [seqL]
    rw [ih_f f' (by omega)]
    rw [validateExprs_of_all (fun a ha => Or.inr ⟨(hargs a ha).isNull_false, ih_a a ha⟩) f' (by omega)]
    exact validateKeywords_of_all ih_k f' (by omega)
  | constantExpr hl =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node] at hf; omega | succ _ =>
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; rfl
  | joinedTemplateStr hc hl hvs ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, astSize_seq, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    rcases hc with rfl | rfl <;>
    · unfold validateExprBody; dsimp only; simp only [seqL]
      exact validateExprs_of_all (fun v hv => Or.inr ⟨(hvs v hv).isNull_false, ih_v v hv⟩) f' (by omega)
  | @formattedValueExpr v conv spec l hl hv hsp ih_v ih_s =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only; rw [ih_v f' (by omega)]; simp only [V.and, ok1]
    by_cases hsn : spec = Ast.null
    · rw [hsn]; rfl
    · rw [(hsp hsn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
      exact ih_s hsn f' (by omega)
  | @interpolationExpr v str conv spec l hl hv hsp ih_v ih_s =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only; rw [ih_v f' (by omega)]; simp only [V.and, ok1]
    by_cases hsn : spec = Ast.null
    · rw [hsn]; rfl
    · rw [(hsp hsn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
      exact ih_s hsn f' (by omega)
  | @sliceExpr a b s l hl ha hb hs ih_a ih_b ih_s =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only
    have h1 : (if isNull a then ok1 else validateExpr f' a .Load) = ok1 := by
      by_cases han : a = Ast.null
      · rw [han]; rfl
      · rw [(ha han).isNull_false]; exact ih_a han f' (by omega)
    have h2 : (if isNull b then ok1 else validateExpr f' b .Load) = ok1 := by
      by_cases hbn : b = Ast.null
      · rw [hbn]; rfl
      · rw [(hb hbn).isNull_false]; exact ih_b hbn f' (by omega)
    have h3 : (if isNull s then ok1 else validateExpr f' s .Load) = ok1 := by
      by_cases hsn : s = Ast.null
      · rw [hsn]; rfl
      · rw [(hs hsn).isNull_false]; exact ih_s hsn f' (by omega)
    rw [h1, h2, h3]; rfl
  | namedExpr hl hname hv ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    obtain ⟨id, lt, rfl, _, _⟩ := hname
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, exprCtx]
    unfold validateExprBody; dsimp only; exact ih_v f' (by omega)
  | attributeExpr hl hv ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]
    simp only [V.and, ok1, exprCtx, ctxOfAst, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
    unfold validateExprBody; dsimp only; exact ih_v f' (by omega)
  | subscriptExpr hl hv hs ih_v ih_s =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]
    simp only [V.and, ok1, exprCtx, ctxOfAst, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
    unfold validateExprBody; dsimp only; rw [ih_s f' (by omega)]; exact ih_v f' (by omega)
  | starredExpr hl hv ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]
    simp only [V.and, ok1, exprCtx, ctxOfAst, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
    unfold validateExprBody; dsimp only; exact ih_v f' (by omega)
  | listTupleExpr hc hl helts ih_e =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, astSize_seq, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]
    rcases hc with rfl | rfl <;>
    · simp only [V.and, ok1, exprCtx, ctxOfAst, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      unfold validateExprBody; dsimp only; simp only [seqL]
      exact validateExprs_of_all (fun e he => Or.inr ⟨(helts e he).isNull_false, ih_e e he⟩) f' (by omega)
  | nameExpr hl hid =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node] at hf; omega | succ _ =>
    unfold validateExpr; dsimp only; rw [locValid_validatePositions hl]
    simp only [V.and, ok1, exprCtx, validIdent_validateName hid, ctxOfAst, bne_self_eq_false,
      Bool.false_eq_true, ↓reduceIte]
    rfl
  -- Patterns
  | matchValuePat hl hv hsh ih_v =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    cases f with | zero => simp [astSize_node, sizeList_cons] at hf; omega | succ f' =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validatePattern; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    unfold validateMatchValue; dsimp only; rw [ih_v f' (by omega)]; simp only [V.and, ok1]
    rcases hsh with hsn | ⟨le, op, ri, l, rfl, hop, hlr, hri⟩ |
      ⟨v, k, l, rfl, ⟨s, rfl⟩ | ⟨b, rfl⟩⟩ | ⟨fs, l, rfl⟩ | ⟨fs, l, rfl⟩ | ⟨fs, l, rfl⟩
    · have hok := validSignedNum_ensure hsn
      rcases hsn with (⟨v, k, l, rfl, _, ⟨n, rfl⟩ | ⟨b, rfl⟩⟩ | ⟨r, i, k, l, rfl, _⟩) |
        ⟨op, inner, l, rfl, _, _, _⟩ <;> simp_all
    · have hcmp : ensureLiteralComplex (.node .BinOp [le, .node op [] none, ri] (some l)) = true := by
        obtain ⟨r, i, kr, lr, rfl, _⟩ := hri
        rcases hlr with ⟨v, kl, ll, rfl, _, ⟨n, rfl⟩ | ⟨b, rfl⟩⟩ |
          ⟨op2, inner, ll, rfl, _, hop2, ⟨v, kl, li, rfl, _, ⟨n, rfl⟩ | ⟨b, rfl⟩⟩⟩ <;>
          rcases hop with rfl | rfl <;>
          first | rfl | (rcases hop2 with rfl | rfl <;> rfl)
      simp only [hcmp, ↓reduceIte, ok1]
    · rfl
    · rfl
    · rfl
    · rfl
    · rfl
  | matchSingletonPat hl hv =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    unfold validatePattern; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    rcases hv with rfl | rfl | rfl <;> rfl
  | matchSequencePat hl hps ih_p =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validatePattern; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, seqL]
    exact validatePatterns_of_all ih_p f (by omega)
  | @matchMappingPat starOk ks ps rest l hl hlen hrest hks hsh hps ih_k ih_p =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validatePattern; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    have hne : (seqLen (.seq ks) != seqLen (.seq ps)) = false := by simp [seqLen, seqL, hlen]
    simp only [hne, Bool.false_eq_true, ↓reduceIte, seqL]
    have hrr : (if isNull rest then Except.ok () else validateCapture rest) = ok1 := by
      rcases hrest with rfl | hcap
      · rfl
      · obtain ⟨⟨cs, rfl, h1, h2, h3⟩, hne'⟩ := hcap
        simp only [isNull, Bool.false_eq_true, ↓reduceIte]
        exact validCaptureId_validateCapture ⟨⟨cs, rfl, h1, h2, h3⟩, hne'⟩
    rw [hrr]; simp only [V.and, ok1]
    rw [validateMappingKeys_of_all (fun k hk =>
      ⟨(hks k hk).isNull_false, hsh k hk, ih_k k hk⟩) f (by omega)]
    exact validatePatterns_of_all ih_p f (by omega)
  | @matchClassPat starOk cls ps kwdAttrs kwdPs l hl hlen hcls hroot hka hps hkp ih_c ih_p ih_kp =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validatePattern; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    have hne : (seqLen (.seq kwdAttrs) != seqLen (.seq kwdPs)) = false := by simp [seqLen, seqL, hlen]
    simp only [hne, Bool.false_eq_true, ↓reduceIte, seqL]
    rw [ih_c f (by omega), isNameOrAttr_classRoot hroot f (by omega)]
    have hfold := foldl_validateName_ok hka
    simp only [V.and, ok1] at hfold
    rw [hfold]; simp only [V.and, ok1]
    rw [validatePatterns_of_all ih_p f (by omega)]
    exact validatePatterns_of_all ih_kp f (by omega)
  | matchStarPat hl hname =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    unfold validatePattern; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1, Bool.not_true,
      Bool.false_eq_true, ↓reduceIte]
    rcases hname with rfl | hcap
    · rfl
    · obtain ⟨⟨cs, rfl, h1, h2, h3⟩, hne'⟩ := hcap
      simp only [isNull, Bool.false_eq_true, ↓reduceIte]
      exact validCaptureId_validateCapture ⟨⟨cs, rfl, h1, h2, h3⟩, hne'⟩
  | @matchAsPat starOk pat name l hl hp hpn hn ih_p =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validatePattern; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    by_cases hpatn : pat = Ast.null
    · rw [hpatn]
      by_cases hnn : name = Ast.null
      · rw [hnn]; rfl
      · obtain ⟨⟨cs, rfl, h1, h2, h3⟩, hne'⟩ := hn hnn
        simp only [isNull, Bool.false_eq_true, ↓reduceIte]
        rw [validCaptureId_validateCapture ⟨⟨cs, rfl, h1, h2, h3⟩, hne'⟩]; rfl
    · obtain ⟨⟨cs, rfl, h1, h2, h3⟩, hne'⟩ := hpn hpatn
      simp only [isNull, Bool.false_eq_true, ↓reduceIte]
      rw [validCaptureId_validateCapture ⟨⟨cs, rfl, h1, h2, h3⟩, hne'⟩]
      simp only [ok1]
      exact ih_p hpatn f (by omega)
  | @matchOrPat starOk ps l hl hlen hps ih_p =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validatePattern; dsimp only; rw [locValid_validatePositions hl]; simp only [V.and, ok1]
    have hlt : ¬(seqLen (.seq ps) < 2) := by simp only [seqLen, seqL]; omega
    simp only [hlt, ↓reduceIte, seqL]
    exact validatePatterns_of_all ih_p f (by omega)
  -- Sub-nodes
  | @argsNode posonly args vararg kwonly kwDefaults kwarg defaults hpo ha hva hko hka hdl hkl hd hkd ih_po ih_a ih_va ih_ko ih_ka ih_d ih_kd =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil] at hf
    unfold validateArguments; dsimp only; simp only [seqL]
    rw [validateArgs_of_all ih_po f (by omega), validateArgs_of_all ih_a f (by omega)]
    have hova : validateOptArgAnnotation f vararg = ok1 := by
      cases f with | zero => omega | succ f' =>
      by_cases hvn : vararg = Ast.null
      · rw [hvn]; rfl
      · obtain ⟨n, ann, tc, l, hveq, _, hann⟩ := ih_va hvn
        rw [hveq] at hf ⊢
        unfold validateOptArgAnnotation; dsimp only
        rcases hann with rfl | ⟨hnn, hve⟩
        · rfl
        · rw [hnn]; simp only [Bool.false_eq_true, ↓reduceIte]
          exact hve f' (by simp only [astSize_node, sizeList_cons] at hf; omega)
    have hoka : validateOptArgAnnotation f kwarg = ok1 := by
      cases f with | zero => omega | succ f' =>
      by_cases hkn : kwarg = Ast.null
      · rw [hkn]; rfl
      · obtain ⟨n, ann, tc, l, hkeq, _, hann⟩ := ih_ka hkn
        rw [hkeq] at hf ⊢
        unfold validateOptArgAnnotation; dsimp only
        rcases hann with rfl | ⟨hnn, hve⟩
        · rfl
        · rw [hnn]; simp only [Bool.false_eq_true, ↓reduceIte]
          exact hve f' (by simp only [astSize_node, sizeList_cons] at hf; omega)
    rw [hova, validateArgs_of_all ih_ko f (by omega), hoka]; simp only [V.and, ok1]
    have hc1 : ¬(seqLen (.seq defaults) > seqLen (.seq posonly) + seqLen (.seq args)) := by
      simp only [seqLen, seqL]; omega
    have hc2 : (seqLen (.seq kwDefaults) != seqLen (.seq kwonly)) = false := by simp [seqLen, seqL, hkl]
    simp only [hc1, hc2, Bool.false_eq_true, ↓reduceIte, seqL]
    rw [validateExprs_of_all (fun d hdm => Or.inr ⟨(hd d hdm).isNull_false, ih_d d hdm⟩) f (by omega)]
    exact validateExprs_of_all (fun d hdm => by
      by_cases hdn : d = .null
      · exact Or.inl ⟨hdn, rfl⟩
      · exact Or.inr ⟨(hkd d hdm hdn).isNull_false, ih_kd d hdm hdn⟩) f (by omega)
  | @argNode name ann tc l hl hann ih_a =>
    refine ⟨_, _, _, _, rfl, hl, ?_⟩
    by_cases han : ann = Ast.null
    · exact Or.inl han
    · exact Or.inr ⟨(hann han).isNull_false, ih_a han⟩
  | keywordNode hv ih_v => exact ⟨_, _, _, rfl, ih_v⟩
  | compNode ht hit hifs ih_t ih_it ih_i =>
    exact ⟨_, _, _, _, rfl, ih_t, ih_it, fun e he => ⟨(hifs e he).isNull_false, ih_i e he⟩⟩
  | @withItemNode ctxExpr vars hce hvs ih_c ih_v =>
    refine ⟨_, _, rfl, ih_c, ?_⟩
    by_cases hvn : vars = Ast.null
    · exact Or.inl hvn
    · exact Or.inr ⟨(hvs hvn).isNull_false, ih_v hvn⟩
  | @caseNode pat guard body hpat hg hne hbody ih_p ih_g ih_b =>
    refine ⟨_, _, _, rfl, ih_p, ?_, hne, fun s hs => ⟨(hbody s hs).isNull_false, ih_b s hs⟩⟩
    by_cases hgn : guard = Ast.null
    · exact Or.inl hgn
    · exact Or.inr ⟨(hg hgn).isNull_false, ih_g hgn⟩
  | @handlerNode ty name body l hl hty hn hne hbody ih_t ih_b =>
    refine ⟨_, _, _, _, rfl, hl, ?_, hn, hne, fun s hs => ⟨(hbody s hs).isNull_false, ih_b s hs⟩⟩
    by_cases htn : ty = Ast.null
    · exact Or.inl htn
    · exact Or.inr ⟨(hty htn).isNull_false, ih_t htn⟩
  | @typeVarNode name bound dflt l hl hname hb hd ih_b ih_d =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateTypeParam; dsimp only; rw [locValid_validatePositions hl, validIdent_validateName hname]
    simp only [V.and, ok1]
    have h1 : (if isNull bound then Except.ok () else validateExpr f bound .Load) = ok1 := by
      by_cases hbn : bound = Ast.null
      · rw [hbn]; rfl
      · rw [(hb hbn).isNull_false]; exact ih_b hbn f (by omega)
    have h2 : (if isNull dflt then Except.ok () else validateExpr f dflt .Load) = ok1 := by
      by_cases hdn : dflt = Ast.null
      · rw [hdn]; rfl
      · rw [(hd hdn).isNull_false]; exact ih_d hdn f (by omega)
    rw [h1, h2]; rfl
  | @paramSpecTupleNode c name dflt l hc hl hname hd ih_d =>
    intro f hf
    cases f with | zero => simp [astSize_node] at hf; omega | succ f =>
    simp only [astSize_node, sizeList_cons, sizeList_nil] at hf
    unfold validateTypeParam; dsimp only; rw [locValid_validatePositions hl]
    rcases hc with rfl | rfl <;>
    · simp only [V.and, ok1, validIdent_validateName hname]
      by_cases hdn : dflt = Ast.null
      · rw [hdn]; rfl
      · rw [(hd hdn).isNull_false]; simp only [Bool.false_eq_true, ↓reduceIte]
        exact ih_d hdn f (by omega)
  | aliasNode hn ha => exact .aliasNode hn ha

/-- Valid module (`Module [body, ti] none`). -/
def ValidModule (m : Ast) : Prop :=
  ∃ body ti, m = .node .Module [.seq body, ti] none ∧ ∀ s ∈ body, ValidAst .stmt s

theorem validModule_validate {m : Ast} (h : ValidModule m) :
    (Check.validate m).toBool = true := by
  obtain ⟨body, ti, rfl, hbody⟩ := h
  unfold Check.validate
  simp only [seqL]
  have hok : validateStmts (8 * astSize (.node .Module [.seq body, ti] none) + 64) body = ok1 :=
    validateStmts_of_all
      (fun s hs => validAst_sound (hbody s hs))
      (fun s hs => (hbody s hs).isNull_false)
      _ (by simp only [astSize_node, astSize_seq, sizeList_cons, sizeList_nil]; omega)
  rw [hok]; rfl

/-! ### `PegSort` lattice, decidable `subSort`, and `ValSat` -/

/-- Exact sort lattice matching our verified fixed-point checker over `GrammarData.lean`. -/
inductive PegSort where
  | bot | any | nwTok | mod | stmt | funcDef | classDef
  | exprLoad | exprStore | exprDel
  | nameLoad | nameStore | captureName | captureName_id | ident
  | realNum | imagNum | numConst | signedReal | signedNum
  | attrExpr | nameOrAttr | matchValExpr | mapKeyExpr
  | patFalse | patTrue
  | args | arg | ndPairReq | ndPairOpt | slashWith | starEtc
  | keyword | kwOrStarred | callArgs
  | comp | withItem | case_ | handler | alias_ | typeParam
  | cmpopPair | kvPairNN | kvPair | kpPairMap | kpPairKw | resTokMeta
  | seq (s : PegSort)
  | neSeq (s : PegSort)
  | opt (s : PegSort)
  deriving DecidableEq, Repr, Inhabited

/-- Idempotent option sort constructor. -/
def mkOpt : PegSort → PegSort
  | .opt s => .opt s
  | s => .opt s

/-- Decidable atomic subsort table on `PegSort`. -/
def subSortAtom : PegSort → PegSort → Bool
  | .funcDef, .stmt | .classDef, .stmt => true
  | .nameLoad, .nameOrAttr | .nameLoad, .exprLoad => true
  | .attrExpr, .nameOrAttr | .attrExpr, .matchValExpr
  | .attrExpr, .mapKeyExpr | .attrExpr, .exprLoad => true
  | .nameOrAttr, .exprLoad => true
  | .nameStore, .exprStore => true
  | .captureName, .nameStore | .captureName, .exprStore => true
  | .captureName_id, .ident => true
  | .realNum, .numConst | .realNum, .signedReal | .realNum, .signedNum
  | .realNum, .matchValExpr | .realNum, .mapKeyExpr | .realNum, .exprLoad => true
  | .imagNum, .numConst | .imagNum, .signedNum
  | .imagNum, .matchValExpr | .imagNum, .mapKeyExpr | .imagNum, .exprLoad => true
  | .numConst, .signedNum | .numConst, .matchValExpr
  | .numConst, .mapKeyExpr | .numConst, .exprLoad => true
  | .signedReal, .signedNum | .signedReal, .matchValExpr
  | .signedReal, .mapKeyExpr | .signedReal, .exprLoad => true
  | .signedNum, .matchValExpr | .signedNum, .mapKeyExpr | .signedNum, .exprLoad => true
  | .matchValExpr, .mapKeyExpr | .matchValExpr, .exprLoad => true
  | .mapKeyExpr, .exprLoad => true
  | .patFalse, .patTrue => true
  | .ndPairReq, .ndPairOpt => true
  | .kvPairNN, .kvPair => true
  | a, b => a == b

/-- Decidable subsort relation on `PegSort`. -/
def subSort : PegSort → PegSort → Bool
  | .bot, _ => true
  | _, .any => true
  | .seq a, .seq b => subSort a b
  | .neSeq a, .neSeq b => subSort a b
  | .neSeq a, .seq b => subSort a b
  | .opt a, .opt b => subSort a b
  | a, .opt b => subSort a b
  | a, b => subSortAtom a b

def ValidNdPairReq (x : Ast) : Prop :=
  ∃ a d, x = rec_ .PNameDefaultPair [a, d] ∧ ValidAst .arg a ∧ ValidAst (.expr .Load) d

def ValidNdPairOpt (x : Ast) : Prop :=
  ∃ a d, x = rec_ .PNameDefaultPair [a, d] ∧ ValidAst .arg a ∧ (d = .null ∨ ValidAst (.expr .Load) d)

/-- Semantics of `PegSort` (pure, fuel-free, independent of parser state). -/
def ValSat : PegSort → Ast → Prop
  | .bot, _ => False
  | .any, _ => True
  | .nwTok, x => ∃ t, x = .tok t ∧ isNonWs t.type = true ∧ LocValid (tokLoc t)
  | .mod, x => ValidModule x
  | .stmt, x => ValidAst .stmt x
  | .funcDef, x => ValidAst .stmt x ∧
      ∃ c n ar b d r tc tp l, (c = .FunctionDef ∨ c = .AsyncFunctionDef) ∧
        x = .node c [n, ar, b, d, r, tc, tp] (some l)
  | .classDef, x => ValidAst .stmt x ∧
      ∃ n ba kw b d tp l, x = .node .ClassDef [n, ba, kw, b, d, tp] (some l)
  | .exprLoad, x => ValidAst (.expr .Load) x
  | .exprStore, x => ValidAst (.expr .Store) x
  | .exprDel, x => ValidAst (.expr .Del) x
  | .nameLoad, x => ValidName .Load x
  | .nameStore, x => ValidName .Store x
  | .captureName, x => ValidCaptureName x
  | .captureName_id, x => ValidCaptureId x
  | .ident, x => ValidIdent x
  | .realNum, x => ValidRealNum x
  | .imagNum, x => ValidImagNum x
  | .numConst, x => ValidNumConst x
  | .signedReal, x => ValidSignedReal x
  | .signedNum, x => ValidSignedNum x
  | .attrExpr, x => ValidAst (.expr .Load) x ∧ IsNameOrAttr x ∧ ∃ fs l, x = .node .Attribute fs l
  | .nameOrAttr, x => ValidAst (.expr .Load) x ∧ IsNameOrAttr x
  | .matchValExpr, x => ValidAst (.expr .Load) x ∧ IsMatchValShape x
  | .mapKeyExpr, x => ValidAst (.expr .Load) x ∧ IsMapKeyShape x
  | .patFalse, x => ValidAst (.pat false) x
  | .patTrue, x => ValidAst (.pat true) x
  | .args, x => ValidAst .args x
  | .arg, x => ValidAst .arg x
  | .ndPairReq, x => ValidNdPairReq x
  | .ndPairOpt, x => ValidNdPairOpt x
  | .slashWith, x => ∃ pn ps, x = rec_ .PSlashWithDefault [pn, ps] ∧
      (pn = .null ∨ ∃ xs, pn = .seq xs ∧ ∀ a ∈ xs, ValidAst .arg a) ∧
      (ps = .null ∨ ∃ ys, ps = .seq ys ∧ ∀ p ∈ ys, ValidNdPairReq p)
  | .starEtc, x => ∃ v kw k, x = rec_ .PStarEtc [v, kw, k] ∧
      (v = .null ∨ ValidAst .arg v) ∧
      (kw = .null ∨ ∃ ys, kw = .seq ys ∧ ∀ p ∈ ys, ValidNdPairOpt p) ∧
      (k = .null ∨ ValidAst .arg k)
  | .keyword, x => ValidAst .keyword x
  | .kwOrStarred, x =>
      (∃ e, x = rec_ .PKeywordOrStarred [e, .int 0] ∧ ValidAst (.expr .Load) e) ∨
      (∃ k, x = rec_ .PKeywordOrStarred [k, .int 1] ∧ ValidAst .keyword k)
  | .callArgs, x => ∃ args kws l, x = .node .Call [rec_ .PDummy [], .seq args, .seq kws] (some l) ∧
      (∀ a ∈ args, ValidAst (.expr .Load) a) ∧ (∀ k ∈ kws, ValidAst .keyword k)
  | .comp, x => ValidAst .comp x
  | .withItem, x => ValidAst .withItem x
  | .case_, x => ValidAst .case_ x
  | .handler, x => ValidAst .handler x
  | .alias_, x => ValidAst .alias_ x
  | .typeParam, x => ValidAst .typeParam x
  | .cmpopPair, x => ∃ op e, x = rec_ .PCmpopExprPair [op, e] ∧ ValidAst (.expr .Load) e
  | .kvPairNN, x => ∃ k v, x = rec_ .PKeyValuePair [k, v] ∧ ValidAst (.expr .Load) k ∧ ValidAst (.expr .Load) v
  | .kvPair, x => ∃ k v, x = rec_ .PKeyValuePair [k, v] ∧ (k = .null ∨ ValidAst (.expr .Load) k) ∧ ValidAst (.expr .Load) v
  | .kpPairMap, x => ∃ k p, x = rec_ .PKeyPatternPair [k, p] ∧ ValidAst (.expr .Load) k ∧ IsMapKeyShape k ∧ ValidAst (.pat false) p
  | .kpPairKw, x => ∃ k p, x = rec_ .PKeyPatternPair [k, p] ∧ ValidName .Load k ∧ ValidAst (.pat false) p
  | .resTokMeta, x => ∃ e m, x = rec_ .PResultTokenWithMetadata [e, m] ∧ ValidAst (.expr .Load) e
  | .seq s, x => ∃ xs, x = .seq xs ∧ ∀ y ∈ xs, ValSat s y
  | .neSeq s, x => ∃ xs, x = .seq xs ∧ xs ≠ [] ∧ ∀ y ∈ xs, ValSat s y
  | .opt s, x => x = .null ∨ ValSat s x

theorem validRealNum_expr {x : Ast} (h : ValidRealNum x) : ValidAst (.expr .Load) x := by
  obtain ⟨v, k, l, rfl, hl, _⟩ := h; exact .constantExpr hl

theorem validImagNum_expr {x : Ast} (h : ValidImagNum x) : ValidAst (.expr .Load) x := by
  obtain ⟨r, i, k, l, rfl, hl⟩ := h; exact .constantExpr hl

theorem validNumConst_expr {x : Ast} (h : ValidNumConst x) : ValidAst (.expr .Load) x := by
  rcases h with h | h
  · exact validRealNum_expr h
  · exact validImagNum_expr h

theorem validSignedReal_expr {x : Ast} (h : ValidSignedReal x) : ValidAst (.expr .Load) x := by
  rcases h with h | ⟨op, e, l, rfl, hl, _, he⟩
  · exact validRealNum_expr h
  · exact .unaryOp hl (validRealNum_expr he)

theorem validSignedNum_expr {x : Ast} (h : ValidSignedNum x) : ValidAst (.expr .Load) x := by
  rcases h with h | ⟨op, e, l, rfl, hl, _, he⟩
  · exact validNumConst_expr h
  · exact .unaryOp hl (validNumConst_expr he)

theorem validSignedReal_signedNum {x : Ast} (h : ValidSignedReal x) : ValidSignedNum x := by
  rcases h with h | ⟨op, e, l, rfl, hl, hop, he⟩
  · exact Or.inl (Or.inl h)
  · exact Or.inr ⟨op, e, l, rfl, hl, hop, Or.inl he⟩

theorem subSortAtom_sound {a b : PegSort} (h : subSortAtom a b = true) {x : Ast}
    (hx : ValSat a x) : ValSat b x := by
  by_cases heq : a = b
  · subst heq; exact hx
  · cases a <;> cases b <;>
      first | exact absurd rfl heq | (simp [subSortAtom] at h; try (subst h; exact hx)) | skip
    · exact hx.1
    · exact hx.1
    · obtain ⟨id, l, rfl, hl, hid⟩ := hx; exact .nameExpr hl hid
    · obtain ⟨id, l, rfl, hl, hid⟩ := hx; exact ⟨.nameExpr hl hid, trivial⟩
    · obtain ⟨id, l, rfl, hl, hid⟩ := hx; exact .nameExpr hl hid
    · obtain ⟨id, l, rfl, hl, hid⟩ := hx; exact .nameExpr hl hid.1
    · obtain ⟨id, l, rfl, hl, hid⟩ := hx; exact ⟨id, l, rfl, hl, hid.1⟩
    · exact hx.1
    · exact validRealNum_expr hx
    · exact Or.inl hx
    · exact Or.inl hx
    · exact Or.inl (Or.inl hx)
    · exact ⟨validRealNum_expr hx, Or.inl (Or.inl (Or.inl hx))⟩
    · exact ⟨validRealNum_expr hx, Or.inl (Or.inl (Or.inl (Or.inl hx)))⟩
    · exact validImagNum_expr hx
    · exact Or.inr hx
    · exact Or.inl (Or.inr hx)
    · exact ⟨validImagNum_expr hx, Or.inl (Or.inl (Or.inr hx))⟩
    · exact ⟨validImagNum_expr hx, Or.inl (Or.inl (Or.inl (Or.inr hx)))⟩
    · exact validNumConst_expr hx
    · exact Or.inl hx
    · exact ⟨validNumConst_expr hx, Or.inl (Or.inl hx)⟩
    · exact ⟨validNumConst_expr hx, Or.inl (Or.inl (Or.inl hx))⟩
    · exact validSignedReal_expr hx
    · exact validSignedReal_signedNum hx
    · exact ⟨validSignedReal_expr hx, Or.inl (validSignedReal_signedNum hx)⟩
    · exact ⟨validSignedReal_expr hx, Or.inl (Or.inl (validSignedReal_signedNum hx))⟩
    · exact validSignedNum_expr hx
    · exact ⟨validSignedNum_expr hx, Or.inl hx⟩
    · exact ⟨validSignedNum_expr hx, Or.inl (Or.inl hx)⟩
    · exact hx.1
    · exact ⟨hx.1, hx.2.1⟩
    · exact ⟨hx.1, Or.inr (Or.inr (Or.inr (Or.inl hx.2.2)))⟩
    · exact ⟨hx.1, Or.inl (Or.inr (Or.inr (Or.inr (Or.inl hx.2.2))))⟩
    · exact hx.1
    · exact hx.1
    · exact ⟨hx.1, Or.inl hx.2⟩
    · exact hx.1
    · exact hx.pat_mono
    · obtain ⟨a, d, rfl, ha, hd⟩ := hx; exact ⟨a, d, rfl, ha, Or.inr hd⟩
    · obtain ⟨k, v, rfl, hk, hv⟩ := hx; exact ⟨k, v, rfl, Or.inr hk, hv⟩

theorem subSort_sound : ∀ {a b : PegSort}, subSort a b = true → ∀ {x : Ast}, ValSat a x → ValSat b x := by
  intro a b
  induction b generalizing a with
  | any => intro _ _ _; trivial
  | opt sb ihb =>
    intro h x hx
    cases a with
    | bot => exact False.elim hx
    | opt sa =>
      dsimp only [subSort] at h
      rcases hx with rfl | hx'
      · exact Or.inl rfl
      · exact Or.inr (ihb h hx')
    | _ =>
      dsimp only [subSort] at h
      exact Or.inr (ihb h hx)
  | seq sb ihb =>
    intro h x hx
    cases a with
    | bot => exact False.elim hx
    | seq sa =>
      dsimp only [subSort] at h
      obtain ⟨xs, rfl, hxs⟩ := hx
      exact ⟨xs, rfl, fun y hy => ihb h (hxs y hy)⟩
    | neSeq sa =>
      dsimp only [subSort] at h
      obtain ⟨xs, rfl, _, hxs⟩ := hx
      exact ⟨xs, rfl, fun y hy => ihb h (hxs y hy)⟩
    | _ =>
      dsimp only [subSort] at h
      exact subSortAtom_sound h hx
  | neSeq sb ihb =>
    intro h x hx
    cases a with
    | bot => exact False.elim hx
    | neSeq sa =>
      dsimp only [subSort] at h
      obtain ⟨xs, rfl, hne, hxs⟩ := hx
      exact ⟨xs, rfl, hne, fun y hy => ihb h (hxs y hy)⟩
    | _ =>
      dsimp only [subSort] at h
      exact subSortAtom_sound h hx
  | _ =>
    intro h x hx
    cases a with
    | bot => exact False.elim hx
    | _ =>
      dsimp only [subSort] at h
      exact subSortAtom_sound h hx

theorem foldLoop_valid {p : PS} {lo hi : Nat} :
    ∀ (f : Nat) (xs : List Ast),
      (∀ x ∈ xs, ValidAst (.expr .Load) x) →
      OrderedConsts p lo hi xs →
      ∀ y ∈ foldLoop f xs, ValidAst (.expr .Load) y := by
  intro f
  induction f with
  | zero => intro _ _ _ _ hy; cases hy
  | succ f ih =>
    intro xs hval hord y hy
    cases xs with
    | nil => cases hy
    | cons e rest =>
      unfold foldLoop at hy
      by_cases hcn : (isConstant e && nextIsConstant rest) = true
      · simp only [hcn, ↓reduceIte] at hy
        simp only [Bool.and_eq_true] at hcn
        have hfc := foldConsts_valid_spec rest (constStr e) e
        generalize hfr : foldConsts rest (constStr e) e = res at hfc hy
        obtain ⟨s, last, tail⟩ := res; dsimp only at hfc hy
        obtain ⟨hlast, d, htail⟩ := hfc
        have htail_val : ∀ z ∈ tail, ValidAst (.expr .Load) z := by
          rw [htail]; intro z hz
          exact hval z (List.mem_cons_of_mem _ (List.mem_of_mem_drop hz))
        have htail_ord : OrderedConsts p lo hi tail := by
          rw [htail]; exact hord.tail.drop d
        have hmerge_loc : LocValid ⟨(locOf e).lineno, (locOf e).colOffset,
            (locOf last).endLineno, (locOf last).endColOffset⟩ := by
          rcases hlast with hle | ⟨k, hk, hkeq, hck⟩
          · rw [hle]
            exact (hord.1 e (List.mem_cons_self ..) hcn.1).1
          · have hl := hord.2 0 (k + 1) (by omega) (by simp) (by simp; omega)
              hcn.1 (by simpa [hkeq] using hck)
            simpa [hkeq] using hl.1
        split at hy
        · exact ih tail htail_val htail_ord y hy
        · rcases List.mem_cons.mp hy with rfl | hy'
          · exact .constantExpr hmerge_loc
          · exact ih tail htail_val htail_ord y hy'
      · simp only [hcn, Bool.false_eq_true, ↓reduceIte] at hy
        have hrest_val : ∀ z ∈ rest, ValidAst (.expr .Load) z :=
          fun z hz => hval z (List.mem_cons_of_mem _ hz)
        split at hy
        · exact ih rest hrest_val hord.tail y hy
        · rcases List.mem_cons.mp hy with rfl | hy'
          · exact hval y (List.mem_cons_self ..)
          · exact ih rest hrest_val hord.tail y hy'

end PyLean.PyGrammar.Peg
