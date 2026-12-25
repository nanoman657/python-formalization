import PyLean.PyGrammar.Peg.ActionFrame

/-!
Span invariants (`LocSpanInv`, `OrderedSeqInv`, `EnvSpans`, `ExtraOk`, `DebugFmtItems`) and
soundness lemmas for all parser action helpers called in valid-pass rules of `GrammarData.lean`.
-/

namespace PyLean.PyGrammar.Peg

open Lexer Check

private theorem id_pure {α : Type} (a : α) : (pure a : Id α) = a := rfl
private theorem id_bind {α β : Type} (a : Id α) (f : α → Id β) : (a >>= f : Id β) = f a := rfl

/-! ### Part 1: Span invariants, `flatStrElems`, `foldLoop_ordered`, and `resizedLoop_valid` -/

/-- Elements yielded when flattening a `JoinedStr`/`TemplateStr` in `buildConcatenatedStr`. -/
def flatStrElems : Ast → List Ast
  | .node .JoinedStr (v :: _) _ => seqOf v
  | .node .TemplateStr (v :: _) _ => seqOf v
  | e => [e]

/-- Span invariant on the 6 AST shapes whose locations are read by downstream actions. -/
def LocSpanInv (p : PS) (lo hi : Nat) (v : Ast) : Prop :=
  (∀ t, v = .tok t → isNonWs t.type = true → LocInSpan p lo hi (tokLoc t)) ∧
  (∀ fs l, v = .node .Name fs l → LocInSpan p lo hi (locOf v)) ∧
  (∀ fs l, v = .node .Constant fs l → LocInSpan p lo hi (locOf v)) ∧
  (∀ vs rest l, v = .node .JoinedStr (vs :: rest) l → OrderedConsts p lo hi (seqOf vs)) ∧
  (∀ vs rest l, v = .node .TemplateStr (vs :: rest) l → OrderedConsts p lo hi (seqOf vs)) ∧
  (∀ e m, v = rec_ .PResultTokenWithMetadata [e, m] → LocInSpan p lo hi (locOf e))

theorem LocSpanInv.mono_span {p : PS} {lo lo' hi hi' : Nat} {v : Ast}
    (hlo : lo' ≤ lo) (hhi : hi ≤ hi') (h : LocSpanInv p lo hi v) :
    LocSpanInv p lo' hi' v :=
  ⟨fun t ht hnw => (h.1 t ht hnw).mono_span hlo hhi,
   fun fs l heq => (h.2.1 fs l heq).mono_span hlo hhi,
   fun fs l heq => (h.2.2.1 fs l heq).mono_span hlo hhi,
   fun vs rest l heq => (h.2.2.2.1 vs rest l heq).mono_span hlo hhi,
   fun vs rest l heq => (h.2.2.2.2.1 vs rest l heq).mono_span hlo hhi,
   fun e m heq => (h.2.2.2.2.2 e m heq).mono_span hlo hhi⟩

theorem LocSpanInv.mono_grows {p q : PS} {lo hi : Nat} {v : Ast}
    (hg : TokGrows p q) (h : LocSpanInv p lo hi v) :
    LocSpanInv q lo hi v :=
  ⟨fun t ht hnw => (h.1 t ht hnw).mono_grows hg,
   fun fs l heq => (h.2.1 fs l heq).mono_grows hg,
   fun fs l heq => (h.2.2.1 fs l heq).mono_grows hg,
   fun vs rest l heq => (h.2.2.2.1 vs rest l heq).mono_grows hg,
   fun vs rest l heq => (h.2.2.2.2.1 vs rest l heq).mono_grows hg,
   fun e m heq => (h.2.2.2.2.2 e m heq).mono_grows hg⟩

theorem LocSpanInv.of_other {p : PS} {lo hi : Nat} {v : Ast}
    (h1 : ∀ t, v ≠ .tok t)
    (h2 : ∀ fs l, v ≠ .node .Name fs l)
    (h3 : ∀ fs l, v ≠ .node .Constant fs l)
    (h4 : ∀ vs rest l, v ≠ .node .JoinedStr (vs :: rest) l)
    (h5 : ∀ vs rest l, v ≠ .node .TemplateStr (vs :: rest) l)
    (h6 : ∀ e m, v ≠ rec_ .PResultTokenWithMetadata [e, m]) :
    LocSpanInv p lo hi v :=
  ⟨fun t ht _ => absurd ht (h1 t),
   fun fs l heq => absurd heq (h2 fs l),
   fun fs l heq => absurd heq (h3 fs l),
   fun vs rest l heq => absurd heq (h4 vs rest l),
   fun vs rest l heq => absurd heq (h5 vs rest l),
   fun e m heq => absurd heq (h6 e m)⟩

theorem LocSpanInv.null (p : PS) (lo hi : Nat) : LocSpanInv p lo hi .null :=
  LocSpanInv.of_other (by simp) (by simp) (by simp) (by simp) (by simp) (by simp [rec_])

theorem LocSpanInv.of_int (p : PS) (lo hi : Nat) (n : Int) : LocSpanInv p lo hi (.int n) :=
  LocSpanInv.of_other (by simp) (by simp) (by simp) (by simp) (by simp) (by simp [rec_])

theorem LocSpanInv.of_str (p : PS) (lo hi : Nat) (s : List Nat) : LocSpanInv p lo hi (.str s) :=
  LocSpanInv.of_other (by simp) (by simp) (by simp) (by simp) (by simp) (by simp [rec_])

theorem LocSpanInv.of_ident (p : PS) (lo hi : Nat) (s : List Nat) : LocSpanInv p lo hi (.ident s) :=
  LocSpanInv.of_other (by simp) (by simp) (by simp) (by simp) (by simp) (by simp [rec_])

theorem LocSpanInv.of_const (p : PS) (lo hi : Nat) (c : PyConst) : LocSpanInv p lo hi (.const c) :=
  LocSpanInv.of_other (by simp) (by simp) (by simp) (by simp) (by simp) (by simp [rec_])

theorem LocSpanInv.of_seq (p : PS) (lo hi : Nat) (xs : List Ast) : LocSpanInv p lo hi (.seq xs) :=
  LocSpanInv.of_other (by simp) (by simp) (by simp) (by simp) (by simp) (by simp [rec_])

theorem LocSpanInv.of_node_other {p : PS} {lo hi : Nat} {c : Ctor} {fs : List Ast} {l : Option Loc}
    (hc1 : c ≠ .Name) (hc2 : c ≠ .Constant) (hc3 : c ≠ .JoinedStr)
    (hc4 : c ≠ .TemplateStr) (hc5 : c ≠ .PResultTokenWithMetadata) :
    LocSpanInv p lo hi (.node c fs l) :=
  LocSpanInv.of_other (by simp)
    (fun _ _ h => by cases h; exact hc1 rfl)
    (fun _ _ h => by cases h; exact hc2 rfl)
    (fun _ _ _ h => by cases h; exact hc3 rfl)
    (fun _ _ _ h => by cases h; exact hc4 rfl)
    (fun _ _ h => by unfold rec_ at h; cases h; exact hc5 rfl)

theorem LocSpanInv.of_name {p : PS} {lo hi : Nat} {fs : List Ast} {l : Loc}
    (hl : LocInSpan p lo hi l) : LocSpanInv p lo hi (.node .Name fs (some l)) :=
  ⟨by simp, fun _ _ h => by cases h; exact hl, by simp, by simp, by simp, by simp [rec_]⟩

theorem LocSpanInv.of_constant {p : PS} {lo hi : Nat} {fs : List Ast} {l : Loc}
    (hl : LocInSpan p lo hi l) : LocSpanInv p lo hi (.node .Constant fs (some l)) :=
  ⟨by simp, by simp, fun _ _ h => by cases h; exact hl, by simp, by simp, by simp [rec_]⟩

theorem LocSpanInv.of_joinedStr {p : PS} {lo hi : Nat} {vs : Ast} {l : Option Loc}
    (ho : OrderedConsts p lo hi (seqOf vs)) : LocSpanInv p lo hi (.node .JoinedStr [vs] l) :=
  ⟨by simp, by simp, by simp, fun _ _ _ h => by cases h; exact ho, by simp, by simp [rec_]⟩

theorem LocSpanInv.of_templateStr {p : PS} {lo hi : Nat} {vs : Ast} {l : Option Loc}
    (ho : OrderedConsts p lo hi (seqOf vs)) : LocSpanInv p lo hi (.node .TemplateStr [vs] l) :=
  ⟨by simp, by simp, by simp, by simp, fun _ _ _ h => by cases h; exact ho, by simp [rec_]⟩

theorem LocSpanInv.of_resTokMeta {p : PS} {lo hi : Nat} {e m : Ast}
    (he : LocInSpan p lo hi (locOf e)) :
    LocSpanInv p lo hi (rec_ .PResultTokenWithMetadata [e, m]) :=
  ⟨by simp [rec_], by simp [rec_], by simp [rec_], by simp [rec_], by simp [rec_],
   fun _ _ h => by unfold rec_ at h; injection h with _ hfs; injection hfs with he' _; subst he'; exact he⟩

theorem LocSpanInv.of_pat {p : PS} {lo hi : Nat} {starOk : Bool} {v : Ast}
    (hp : ValidAst (.pat starOk) v) : LocSpanInv p lo hi v := by
  cases hp <;> exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)

theorem LocSpanInv.flatStrElems_ordered {p : PS} {lo hi : Nat} {v : Ast}
    (h : LocSpanInv p lo hi v) : OrderedConsts p lo hi (flatStrElems v) := by
  cases v with
  | node c fs l =>
    cases c with
    | JoinedStr =>
      cases fs with
      | nil =>
        refine OrderedConsts.singleton (fun hc => ?_); simp [isConstant] at hc
      | cons vs rest =>
        simpa [flatStrElems] using h.2.2.2.1 vs rest l rfl
    | TemplateStr =>
      cases fs with
      | nil =>
        refine OrderedConsts.singleton (fun hc => ?_); simp [isConstant] at hc
      | cons vs rest =>
        simpa [flatStrElems] using h.2.2.2.2.1 vs rest l rfl
    | Constant =>
      simpa [flatStrElems] using OrderedConsts.singleton (fun _ => h.2.2.1 fs l rfl)
    | _ =>
      refine OrderedConsts.singleton (fun hc => ?_)
      simp [flatStrElems, isConstant] at hc
  | _ =>
    refine OrderedConsts.singleton (fun hc => ?_)
    simp [flatStrElems, isConstant] at hc

/-- Ordered-constants invariant attached to `loop0`/`loop1` sequence results. -/
def OrderedSeqInv (p : PS) (lo hi : Nat) (v : Ast) : Prop :=
  ∀ xs, v = .seq xs → OrderedConsts p lo hi (xs.flatMap flatStrElems)

theorem OrderedSeqInv.mono_span {p : PS} {lo lo' hi hi' : Nat} {v : Ast}
    (hlo : lo' ≤ lo) (hhi : hi ≤ hi') (h : OrderedSeqInv p lo hi v) :
    OrderedSeqInv p lo' hi' v :=
  fun xs hxs => (h xs hxs).mono_span hlo hhi

theorem OrderedSeqInv.mono_grows {p q : PS} {lo hi : Nat} {v : Ast}
    (hg : TokGrows p q) (h : OrderedSeqInv p lo hi v) :
    OrderedSeqInv q lo hi v :=
  fun xs hxs => (h xs hxs).mono_grows hg

/-- Span, sort, and ordering invariants on an alternative's bound environment `env`. -/
def EnvSpans (p : PS) (lo hi : Nat) (env : Array Ast) (sorts : List PegSort) (ords : List Bool) : Prop :=
  ∃ spans : Array (Nat × Nat),
    ∃ _hsz : spans.size = env.size,
    sorts.length = env.size ∧
    (∀ i (h : i < spans.size), lo ≤ spans[i].1 ∧ spans[i].1 ≤ spans[i].2 ∧ spans[i].2 ≤ hi) ∧
    (∀ i j (hi' : i < spans.size) (hj' : j < spans.size), i < j → spans[i].2 ≤ spans[j].1) ∧
    (∀ i (h : i < env.size), ValSat (sorts.getD i (.opt .bot)) env[i]) ∧
    (∀ i (h : i < env.size), LocSpanInv p (spans[i]'(by omega)).1 (spans[i]'(by omega)).2 env[i]) ∧
    (∀ i (h : i < env.size), ords.getD i false = true →
      OrderedSeqInv p (spans[i]'(by omega)).1 (spans[i]'(by omega)).2 env[i])

theorem EnvSpans.mono_grows {p q : PS} {lo hi : Nat} {env : Array Ast}
    {sorts : List PegSort} {ords : List Bool} (hg : TokGrows p q)
    (h : EnvSpans p lo hi env sorts ords) : EnvSpans q lo hi env sorts ords := by
  obtain ⟨spans, hlen, hslen, hb, ho, hv, hloc, hord⟩ := h
  exact ⟨spans, hlen, hslen, hb, ho, hv,
    fun i hi' => (hloc i hi').mono_grows hg,
    fun i hi' ho' => (hord i hi' ho').mono_grows hg⟩

theorem EnvSpans.var_valSat {p : PS} {lo hi : Nat} {env : Array Ast}
    {sorts : List PegSort} {ords : List Bool} (h : EnvSpans p lo hi env sorts ords) (i : Nat) :
    ValSat (sorts.getD i (.opt .bot)) (env.getD i .null) := by
  obtain ⟨_, _, hslen, _, _, hv, _, _⟩ := h
  by_cases hi' : i < env.size
  · simp only [Array.getD, hi', ↓reduceDIte]
    exact hv i hi'
  · simp only [Array.getD, hi', ↓reduceDIte]
    have hge : sorts.length ≤ i := by omega
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none hge]
    exact Or.inl rfl

theorem EnvSpans.var_locInv {p : PS} {lo hi : Nat} {env : Array Ast}
    {sorts : List PegSort} {ords : List Bool} (h : EnvSpans p lo hi env sorts ords) (i : Nat) :
    LocSpanInv p lo hi (env.getD i .null) := by
  obtain ⟨spans, hlen, _, hb, _, _, hloc, _⟩ := h
  by_cases hi' : i < env.size
  · simp only [Array.getD, hi', ↓reduceDIte]
    have hbi := hb i (by omega)
    exact (hloc i hi').mono_span hbi.1 hbi.2.2
  · simp only [Array.getD, hi', ↓reduceDIte]
    exact LocSpanInv.null p lo hi

theorem EnvSpans.var_ordInv {p : PS} {lo hi : Nat} {env : Array Ast}
    {sorts : List PegSort} {ords : List Bool} (h : EnvSpans p lo hi env sorts ords) {i : Nat}
    (ho : ords.getD i false = true) :
    OrderedSeqInv p lo hi (env.getD i .null) := by
  obtain ⟨spans, hlen, _, hb, _, _, _, hord⟩ := h
  by_cases hi' : i < env.size
  · simp only [Array.getD, hi', ↓reduceDIte]
    have hbi := hb i (by omega)
    exact (hord i hi' ho).mono_span hbi.1 hbi.2.2
  · simp only [Array.getD, hi', ↓reduceDIte]
    intro xs hxs; cases hxs

theorem EnvSpans.var_pair_spans {p : PS} {lo hi : Nat} {env : Array Ast}
    {sorts : List PegSort} {ords : List Bool} (h : EnvSpans p lo hi env sorts ords)
    {i j : Nat} (hij : i < j) (hj : j < env.size) :
    ∃ lo1 hi1 lo2 hi2, lo ≤ lo1 ∧ hi1 ≤ lo2 ∧ hi2 ≤ hi ∧
      LocSpanInv p lo1 hi1 (env.getD i .null) ∧
      LocSpanInv p lo2 hi2 (env.getD j .null) := by
  obtain ⟨spans, hlen, _, hb, ho, _, hloc, _⟩ := h
  have hi' : i < env.size := by omega
  have hsi : i < spans.size := by omega
  have hsj : j < spans.size := by omega
  refine ⟨spans[i].1, spans[i].2, spans[j].1, spans[j].2,
    (hb i hsi).1, ho i j hsi hsj hij, (hb j hsj).2.2, ?_, ?_⟩
  · simp only [Array.getD, hi', ↓reduceDIte]; exact hloc i hi'
  · simp only [Array.getD, hj, ↓reduceDIte]; exact hloc j hj

/-- When `extraOk = true`, the alternative's `Extra` location lies in `LocInSpan p lo hi`. -/
def ExtraOk (p : PS) (lo hi : Nat) (ex : Extra) (extraOk : Bool) : Prop :=
  extraOk = true → LocInSpan p lo hi ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩

theorem ExtraOk.mono_grows {p q : PS} {lo hi : Nat} {ex : Extra} {ok : Bool}
    (hg : TokGrows p q) (h : ExtraOk p lo hi ex ok) : ExtraOk q lo hi ex ok :=
  fun hok => (h hok).mono_grows hg

/-- Span witnesses specific to the 3 f-string/t-string replacement-field rules (`r161`, `r166`, `r169`). -/
def DebugFmtItems (p : PS) (lo hi : Nat) (ex : Extra) (env : Array Ast) : Prop :=
  hi ≤ p.tokens.size ∧
  (env.getD 2 .null ≠ .null →
    ∃ i1 i2 j, lo ≤ i1 ∧ i1 < i2 ∧ i2 < j ∧ j < hi ∧
      ex.startLine = (p.tokenAt i1).lineno ∧
      ex.startCol = (p.tokenAt i1).colOffset ∧
      ex.endLine = (p.tokenAt j).endLineno ∧
      ex.endCol = (p.tokenAt j).endColOffset ∧
      isStrictWidth (p.tokenAt i1).type = true ∧
      isStrictWidth (p.tokenAt i2).type = true ∧
      isNonWs (p.tokenAt j).type = true ∧
      env.getD 5 .null = .tok (p.tokenAt j) ∧
      (∀ e m, env.getD 3 .null = rec_ .PResultTokenWithMetadata [e, m] →
        ∃ lo3 hi3, i2 < lo3 ∧ hi3 ≤ hi ∧ LocInSpan p lo3 hi3 (locOf e)) ∧
      (∀ e m, env.getD 4 .null = rec_ .PResultTokenWithMetadata [e, m] →
        ∃ lo4 hi4, i2 < lo4 ∧ hi4 ≤ hi ∧ LocInSpan p lo4 hi4 (locOf e)))

theorem DebugFmtItems.mono_grows {p q : PS} {lo hi : Nat} {ex : Extra} {env : Array Ast}
    (hg : TokGrows p q) (h : DebugFmtItems p lo hi ex env) : DebugFmtItems q lo hi ex env := by
  have hfill : p.fill = p.tokens.size := rfl
  refine ⟨Nat.le_trans h.1 hg.le, fun hne => ?_⟩
  obtain ⟨i1, i2, j, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ := h.2 hne
  have hs1 : q.tokenAt i1 = p.tokenAt i1 := hg.same i1 (by have := h.1; omega)
  have hs2 : q.tokenAt i2 = p.tokenAt i2 := hg.same i2 (by have := h.1; omega)
  have hsj : q.tokenAt j = p.tokenAt j := hg.same j (by have := h.1; omega)
  refine ⟨i1, i2, j, h1, h2, h3, h4, by rw [hs1]; exact h5, by rw [hs1]; exact h6,
    by rw [hsj]; exact h7, by rw [hsj]; exact h8, by rw [hs1]; exact h9,
    by rw [hs2]; exact h10, by rw [hsj]; exact h11, by rw [hsj]; exact h12,
    fun e m hm => let ⟨lo3, hi3, a, b, c⟩ := h13 e m hm; ⟨lo3, hi3, a, b, c.mono_grows hg⟩,
    fun e m hm => let ⟨lo4, hi4, a, b, c⟩ := h14 e m hm; ⟨lo4, hi4, a, b, c.mono_grows hg⟩⟩

/-! ### `foldConsts` / `foldLoop` order preservation & `resizedLoop` soundness -/

private theorem foldConsts_ordered_info (xs : List Ast) (acc : List Nat) (last : Ast) :
    let (_, last', tail) := foldConsts xs acc last
    ∃ d, d ≤ xs.length ∧ tail = xs.drop d ∧
      ((d = 0 ∧ last' = last) ∨
       (∃ (h : d - 1 < xs.length), d ≥ 1 ∧ xs[d - 1] = last' ∧ isConstant last' = true)) := by
  induction xs generalizing acc last with
  | nil =>
    exact ⟨0, Nat.le_refl _, rfl, Or.inl ⟨rfl, rfl⟩⟩
  | cons x xs ih =>
    unfold foldConsts
    by_cases hc : isConstant x = true
    · simp only [hc, ↓reduceIte]
      have hrec := ih (acc ++ constStr x) x
      generalize hfc : foldConsts xs (acc ++ constStr x) x = res at hrec ⊢
      obtain ⟨s, last', tail⟩ := res; dsimp only at hrec ⊢
      obtain ⟨d, hdle, htail, hcase⟩ := hrec
      refine ⟨d + 1, by simp; omega, by simpa using htail, Or.inr ?_⟩
      rcases hcase with ⟨rfl, rfl⟩ | ⟨hk, hge, heq, hcl⟩
      · exact ⟨by simp, by omega, rfl, hc⟩
      · refine ⟨by simp; omega, by omega, ?_, hcl⟩
        have : (d + 1) - 1 = (d - 1) + 1 := by omega
        simpa [this] using heq
    · simp only [hc, Bool.false_eq_true, ↓reduceIte]
      exact ⟨0, Nat.zero_le (x :: xs).length, rfl, Or.inl (by simp)⟩

theorem foldLoop_ordered_full {p : PS} {lo hi : Nat} :
    ∀ (f : Nat) (xs : List Ast),
      OrderedConsts p lo hi xs →
      OrderedConsts p lo hi (foldLoop f xs) ∧
      (∀ y ∈ foldLoop f xs, isConstant y = true →
        ∃ (a b : Nat) (ha : a < xs.length) (hb : b < xs.length),
          a ≤ b ∧ isConstant xs[a] = true ∧ isConstant xs[b] = true ∧
          (locOf y).lineno = (locOf xs[a]).lineno ∧
          (locOf y).colOffset = (locOf xs[a]).colOffset ∧
          (locOf y).endLineno = (locOf xs[b]).endLineno ∧
          (locOf y).endColOffset = (locOf xs[b]).endColOffset) := by
  intro f
  induction f with
  | zero =>
    intro xs _; exact ⟨OrderedConsts.nil p lo hi, fun _ h => nomatch h⟩
  | succ f ih =>
    intro xs hord
    cases xs with
    | nil => exact ⟨OrderedConsts.nil p lo hi, fun _ h => nomatch h⟩
    | cons e rest =>
      unfold foldLoop
      by_cases hcn : (isConstant e && nextIsConstant rest) = true
      · simp only [hcn, ↓reduceIte]
        have hce : isConstant e = true := (Bool.and_eq_true_iff.mp hcn).1
        have hfc := foldConsts_ordered_info rest (constStr e) e
        generalize hfr : foldConsts rest (constStr e) e = res at hfc ⊢
        obtain ⟨s, last, tail⟩ := res; dsimp only at hfc ⊢
        obtain ⟨d, hdle, htail, hcase⟩ := hfc
        have htail_ord : OrderedConsts p lo hi tail := by rw [htail]; exact hord.tail.drop d
        have hrec := ih tail htail_ord
        have hlift : ∀ y ∈ foldLoop f tail, isConstant y = true →
            ∃ (a b : Nat) (ha : a < (e :: rest).length) (hb : b < (e :: rest).length),
              a ≤ b ∧ d + 1 ≤ a ∧ isConstant (e :: rest)[a] = true ∧ isConstant (e :: rest)[b] = true ∧
              (locOf y).lineno = (locOf (e :: rest)[a]).lineno ∧
              (locOf y).colOffset = (locOf (e :: rest)[a]).colOffset ∧
              (locOf y).endLineno = (locOf (e :: rest)[b]).endLineno ∧
              (locOf y).endColOffset = (locOf (e :: rest)[b]).endColOffset := by
          intro y hy hcy
          obtain ⟨a, b, ha, hb, hab, hca, hcb, h1, h2, h3, h4⟩ := hrec.2 y hy hcy
          subst htail
          have ha' : d + a < rest.length := by simp at ha; omega
          have hb' : d + b < rest.length := by simp at hb; omega
          exact ⟨d + a + 1, d + b + 1, by simp; omega, by simp; omega, by omega, by omega,
            by simpa [List.getElem_drop] using hca, by simpa [List.getElem_drop] using hcb,
            by simpa [List.getElem_drop] using h1, by simpa [List.getElem_drop] using h2,
            by simpa [List.getElem_drop] using h3, by simpa [List.getElem_drop] using h4⟩
        have hc_span : LocInSpan p lo hi ⟨(locOf e).lineno, (locOf e).colOffset,
            (locOf last).endLineno, (locOf last).endColOffset⟩ ∧
            ∃ (b : Nat) (hb : b < (e :: rest).length),
              isConstant (e :: rest)[b] = true ∧
              (locOf last).endLineno = (locOf (e :: rest)[b]).endLineno ∧
              (locOf last).endColOffset = (locOf (e :: rest)[b]).endColOffset := by
          rcases hcase with ⟨_, hle⟩ | ⟨hk, hge, heq, hcl⟩
          · rw [hle]; exact ⟨hord.1 e (List.mem_cons_self ..) hce, 0, by simp, hce, rfl, rfl⟩
          · have h2 := hord.2 0 (d - 1 + 1) (by omega) (by simp) (by simp; omega)
              hce (by simpa [heq] using hcl)
            exact ⟨by simpa [heq] using h2, d - 1 + 1, by simp; omega,
              by simpa [heq] using hcl, by simp [heq], by simp [heq]⟩
        split
        · refine ⟨hrec.1, fun y hy hcy => ?_⟩
          obtain ⟨a, b, ha, hb, hab, _, hca, hcb, h1, h2, h3, h4⟩ := hlift y hy hcy
          exact ⟨a, b, ha, hb, hab, hca, hcb, h1, h2, h3, h4⟩
        · have hloc_c : locOf (mkAt .Constant [.const (.str s), constKind e]
              ⟨(locOf e).lineno, (locOf e).colOffset, (locOf last).endLineno, (locOf last).endColOffset⟩) =
              ⟨(locOf e).lineno, (locOf e).colOffset, (locOf last).endLineno, (locOf last).endColOffset⟩ := rfl
          refine ⟨⟨fun y hy hcy => ?_, fun i j hij hi' hj' hci hcj => ?_⟩, fun y hy hcy => ?_⟩
          · rcases List.mem_cons.mp hy with rfl | hy'
            · exact hc_span.1
            · exact hrec.1.1 y hy' hcy
          · cases i with
            | zero =>
              cases j with
              | zero => omega
              | succ j' =>
                simp only [List.getElem_cons_zero, List.getElem_cons_succ] at hci hcj ⊢
                have hjlt : j' < (foldLoop f tail).length := by simp at hj'; omega
                have hmem : (foldLoop f tail)[j']'hjlt ∈ foldLoop f tail := List.getElem_mem hjlt
                obtain ⟨a, b, ha, hb, hab, hda, hca, hcb, _, _, h3, h4⟩ := hlift _ hmem hcj
                have h0b : 0 < b := by omega
                have hmerge := hord.2 0 b h0b (by simp) hb hce hcb
                rw [hloc_c, h3, h4]; exact hmerge
            | succ i' =>
              cases j with
              | zero => omega
              | succ j' =>
                exact hrec.1.2 i' j' (by omega) (by simp at hi'; omega) (by simp at hj'; omega) hci hcj
          · rcases List.mem_cons.mp hy with rfl | hy'
            · obtain ⟨b, hb, hcb, h3, h4⟩ := hc_span.2
              exact ⟨0, b, by simp, hb, Nat.zero_le _, hce, hcb, rfl, rfl, h3, h4⟩
            · obtain ⟨a, b, ha, hb, hab, _, hca, hcb, h1, h2, h3, h4⟩ := hlift y hy' hcy
              exact ⟨a, b, ha, hb, hab, hca, hcb, h1, h2, h3, h4⟩
      · simp only [hcn, Bool.false_eq_true, ↓reduceIte]
        have hrec := ih rest hord.tail
        split
        · refine ⟨hrec.1, fun y hy hcy => ?_⟩
          obtain ⟨a, b, ha, hb, hab, hca, hcb, h1, h2, h3, h4⟩ := hrec.2 y hy hcy
          exact ⟨a + 1, b + 1, by simp; omega, by simp; omega, by omega, hca, hcb, h1, h2, h3, h4⟩
        · refine ⟨⟨fun y hy hcy => ?_, fun i j hij hi' hj' hci hcj => ?_⟩, fun y hy hcy => ?_⟩
          · rcases List.mem_cons.mp hy with rfl | hy'
            · exact hord.1 y (List.mem_cons_self ..) hcy
            · exact hrec.1.1 y hy' hcy
          · cases i with
            | zero =>
              cases j with
              | zero => omega
              | succ j' =>
                simp only [List.getElem_cons_zero, List.getElem_cons_succ] at hci hcj ⊢
                have hjlt : j' < (foldLoop f rest).length := by simp at hj'; omega
                obtain ⟨a, b, ha, hb, hab, hca, hcb, _, _, h3, h4⟩ := hrec.2 _ (List.getElem_mem hjlt) hcj
                have hmerge := hord.2 0 (b + 1) (by omega) (by simp) (by simp; omega) hci hcb
                simpa [h3, h4] using hmerge
            | succ i' =>
              cases j with
              | zero => omega
              | succ j' =>
                exact hrec.1.2 i' j' (by omega) (by simp at hi'; omega) (by simp at hj'; omega) hci hcj
          · rcases List.mem_cons.mp hy with rfl | hy'
            · exact ⟨0, 0, by simp, by simp, Nat.le_refl _, hcy, hcy, rfl, rfl, rfl, rfl⟩
            · obtain ⟨a, b, ha, hb, hab, hca, hcb, h1, h2, h3, h4⟩ := hrec.2 y hy' hcy
              exact ⟨a + 1, b + 1, by simp; omega, by simp; omega, by omega, hca, hcb, h1, h2, h3, h4⟩

theorem foldLoop_ordered {p : PS} {lo hi : Nat} {f : Nat} {xs : List Ast}
    (hord : OrderedConsts p lo hi xs) : OrderedConsts p lo hi (foldLoop f xs) :=
  (foldLoop_ordered_full f xs hord).1

/-! ### Error-setting facts for `decodeString` / `parseString` / `decodeFstringPart` -/

private theorem bind_pure_sets_err {α β : Type} {m : PM α} {x : β} {p q : PS} {v : β}
    (h : StateT.bind m (fun _ => StateT.pure x) p = (v, q))
    (herr : (m p).2.tok.err.isSome = true) : q.tok.err.isSome = true := by
  simp only [StateT.bind, StateT.pure, id_bind, id_pure] at h
  cases hr : m p with
  | mk a s =>
    rw [hr] at h herr; dsimp only at h herr
    injection h with _ hq; subst hq; exact herr

private theorem bind_pure_err {α β : Type} {m : PM α} {x : β} {p q : PS} {v : β}
    (h : StateT.bind m (fun _ => StateT.pure x) p = (v, q))
    (herr : (m p).2.tok.err.isSome = true) (hnoerr : q.tok.err = none) : False := by
  have h1 := bind_pure_sets_err h herr
  rw [hnoerr] at h1; cases h1

theorem decodeUnicodeWithEscapes_none_sets_err {s : List Nat} {t : Option Token} {p q : PS}
    (h : decodeUnicodeWithEscapes s t p = (none, q)) : q.tok.err.isSome = true := by
  unfold decodeUnicodeWithEscapes at h
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, id_bind] at h
  generalize hd : decodeUnicodeEscape p.cfg.ucn _ _ 0 [] none = res at h
  cases res with
  | error e =>
    dsimp only at h
    exact bind_pure_sets_err h (setErr_sets_err e p)
  | ok r =>
    rcases r with ⟨v, inv⟩
    dsimp only at h
    cases inv with
    | none => cases h
    | some ptr =>
      cases t with
      | none => cases h
      | some tok =>
        simp only [StateT.bind, StateT.pure, id_bind, id_pure] at h
        cases hw : warnInvalidEscapeSeq _ ptr tok p with
        | mk _ _ => rw [hw] at h; cases h

theorem decodeString_none_sets_err {raw : Bool} {s : List Nat} {t : Option Token} {p q : PS}
    (h : decodeString raw s t p = (none, q)) : q.tok.err.isSome = true := by
  unfold decodeString at h
  cases raw
  · simp only [Bool.false_eq_true, ↓reduceIte] at h
    exact decodeUnicodeWithEscapes_none_sets_err h
  · simp only [↓reduceIte, pure, StateT.pure] at h; cases h

theorem parseString_fail_sets_err {t : Token} {p q : PS}
    (h : parseString t p = (.fail, q)) : q.tok.err.isSome = true := by
  unfold parseString at h
  dsimp only at h
  simp only [bind, pure] at h
  split at h
  · split at h
    · exact bind_pure_sets_err h (raiseErrorKnownLocation_sets_err _ _ _ _ _ _ p)
    · split at h
      · simp only [StateT.pure, id_pure] at h; cases h
      · generalize hd : decodeBytesEscape (stringParts t.bytes).1.toArray ((stringParts t.bytes).1.toArray.size + 1) 0 [] none = res at h
        cases res with
        | error e =>
          dsimp only at h
          exact bind_pure_sets_err h (setErr_sets_err e p)
        | ok r =>
          rcases r with ⟨v, inv⟩
          dsimp only at h
          cases inv with
          | none => cases h
          | some ptr =>
            simp only [StateT.bind, StateT.pure, id_bind, id_pure] at h
            cases hw : warnInvalidEscapeSeq _ ptr t p with
            | mk _ _ => rw [hw] at h; cases h
  · simp only [StateT.bind, id_bind, id_pure] at h
    generalize hds : decodeString _ _ (some t) p = r at h
    obtain ⟨v, q1⟩ := r; dsimp only at h
    cases v with
    | some _ => cases h
    | none =>
      injection h with _ hq; subst hq
      exact decodeString_none_sets_err hds

private theorem raiseDecodeKnown_preserves_err {l : Loc} {q1 : PS}
    (herr : q1.tok.err.isSome = true) : (raiseDecodeKnown l q1).2.tok.err.isSome = true := by
  unfold raiseDecodeKnown raiseDecodeBody
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    modify, modifyGet, MonadStateOf.modifyGet,
    pure, StateT.pure, id_bind, id_pure]
  cases he1 : q1.tok.err with
  | none => rw [he1] at herr; cases herr
  | some e =>
    dsimp only
    cases decodeErrType e.cls with
    | none => exact herr
    | some _ => exact raiseErrorKnownLocation_sets_err _ _ _ _ _ _ _

private theorem raiseDecodeError_preserves_err {q1 : PS}
    (herr : q1.tok.err.isSome = true) : (raiseDecodeError q1).2.tok.err.isSome = true := by
  unfold raiseDecodeError raiseDecodeBody
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    modify, modifyGet, MonadStateOf.modifyGet,
    pure, StateT.pure, id_bind, id_pure]
  cases he1 : q1.tok.err with
  | none => rw [he1] at herr; cases herr
  | some e =>
    dsimp only
    cases decodeErrType e.cls with
    | none => exact herr
    | some _ => exact raiseError0_sets_err _ _ _

theorem decodeFstringPart_spec {isRaw : Bool} {c tok : Ast} {p q : PS} {v : Ast}
    (h : decodeFstringPart isRaw c tok p = (v, q)) (hnoerr : q.tok.err = none) :
    ∃ s, v = mkAt .Constant [.const (.str s), .null] (locOf c) := by
  unfold decodeFstringPart at h
  simp only [bind, StateT.bind, pure, id_bind] at h
  generalize hds : decodeString _ _ _ p = r at h
  obtain ⟨res, q1⟩ := r; dsimp only at h
  cases res with
  | none =>
    have herr1 := decodeString_none_sets_err hds
    exact False.elim (bind_pure_err h (raiseDecodeKnown_preserves_err (l := locOf c) herr1) hnoerr)
  | some s =>
    simp only [StateT.pure, id_pure] at h
    injection h with hv _; exact ⟨s, hv.symm⟩

private theorem getElem_cons_pos {α : Type} {a : α} {xs : List α} {m : Nat} (hm : 0 < m)
    (h : m < (a :: xs).length) :
    (a :: xs)[m] = xs[m - 1]'(by simp at h; omega) := by
  cases m with | zero => omega | succ m' => rfl

private theorem orderedConsts_replace_mid {p : PS} {lo hi : Nat} {pre suf : List Ast} {x y : Ast}
    (h : OrderedConsts p lo hi (pre ++ x :: suf))
    (hx : isConstant x = true) (hy : isConstant y = true) (hloc : locOf y = locOf x) :
    OrderedConsts p lo hi (pre ++ y :: suf) := by
  refine ⟨fun z hz hcz => ?_, fun i j hij hi' hj' hci hcj => ?_⟩
  · rcases List.mem_append.mp hz with hm | hm
    · exact h.1 z (List.mem_append_left _ hm) hcz
    · rcases List.mem_cons.mp hm with rfl | hm'
      · rw [hloc]; exact h.1 x (List.mem_append_right _ (List.mem_cons_self ..)) hx
      · exact h.1 z (List.mem_append_right _ (List.mem_cons_of_mem _ hm')) hcz
  · have hlen_eq : (pre ++ y :: suf).length = (pre ++ x :: suf).length := by simp
    have hi0 : i < (pre ++ x :: suf).length := by omega
    have hj0 : j < (pre ++ x :: suf).length := by omega
    have get_eq : ∀ k (hk1 : k < (pre ++ y :: suf).length) (hk2 : k < (pre ++ x :: suf).length),
        isConstant (pre ++ y :: suf)[k] = isConstant (pre ++ x :: suf)[k] ∧
        locOf (pre ++ y :: suf)[k] = locOf (pre ++ x :: suf)[k] := by
      intro k hk1 hk2
      by_cases hkl : k < pre.length
      · simp [List.getElem_append_left hkl]
      · by_cases hke : k = pre.length
        · subst hke; simp [List.getElem_append_right (Nat.le_refl _), hx, hy, hloc]
        · have h1 : (pre ++ y :: suf)[k] = suf[k - pre.length - 1]'(by simp at hk1; omega) := by
            rw [List.getElem_append_right (by omega), getElem_cons_pos (by omega)]
          have h2 : (pre ++ x :: suf)[k] = suf[k - pre.length - 1]'(by simp at hk2; omega) := by
            rw [List.getElem_append_right (by omega), getElem_cons_pos (by omega)]
          rw [h1, h2]; exact ⟨rfl, rfl⟩
    obtain ⟨h1a, h1b⟩ := get_eq i hi' hi0
    obtain ⟨h2a, h2b⟩ := get_eq j hj' hj0
    rw [h1b, h2b]
    exact h.2 i j hij hi0 hj0 (h1a ▸ hci) (h2a ▸ hcj)

private theorem sublist_flatMap {α β : Type} {xs ys : List α} (f : α → List β) (h : List.Sublist xs ys) :
    List.Sublist (xs.flatMap f) (ys.flatMap f) := by
  induction h with
  | slnil => exact .slnil
  | cons a _ ih => exact List.Sublist.trans ih (List.sublist_append_right (f a) _)
  | cons_cons a _ ih => exact List.Sublist.append_left ih (f a)

theorem OrderedConsts.of_sublist {p : PS} {lo hi : Nat} {xs ys : List Ast}
    (hsub : List.Sublist xs ys) (h : OrderedConsts p lo hi ys) : OrderedConsts p lo hi xs := by
  induction hsub with
  | slnil => exact OrderedConsts.nil p lo hi
  | cons a _ ih => exact ih h.tail
  | cons_cons a hsub' ih =>
    have htl := ih h.tail
    refine ⟨fun x hx hc => ?_, fun i j hij hi' hj' hci hcj => ?_⟩
    · rcases List.mem_cons.mp hx with rfl | hx'
      · exact h.1 x (List.mem_cons_self ..) hc
      · exact htl.1 x hx' hc
    · cases i with
      | zero =>
        cases j with
        | zero => omega
        | succ j' =>
          simp only [List.getElem_cons_zero, List.getElem_cons_succ] at hci hcj ⊢
          have hjlt := Nat.lt_of_succ_lt_succ hj'
          have hmem := hsub'.subset (List.getElem_mem hjlt)
          obtain ⟨k, hk, heq⟩ := List.getElem_of_mem hmem
          have h2 := h.2 0 (k + 1) (by omega) (by simp) (by simp; omega) hci (by simpa [heq] using hcj)
          simpa [heq] using h2
      | succ i' =>
        cases j with
        | zero => omega
        | succ j' =>
          exact htl.2 i' j' (by omega) (by simp at hi'; omega) (by simp at hj'; omega) hci hcj

private theorem orderedConsts_drop_mid {p : PS} {lo hi : Nat} {pre suf : List Ast} {x : Ast}
    (h : OrderedConsts p lo hi (pre ++ x :: suf)) :
    OrderedConsts p lo hi (pre ++ suf) :=
  OrderedConsts.of_sublist (List.Sublist.append_left (List.sublist_cons_self x suf) pre) h

private theorem orderedConsts_insert_nonconst {p : PS} {lo hi : Nat} {pre suf : List Ast} {x : Ast}
    (h : OrderedConsts p lo hi (pre ++ suf)) (hnc : isConstant x = false) :
    OrderedConsts p lo hi (pre ++ x :: suf) := by
  refine ⟨fun z hz hcz => ?_, fun i j hij hi' hj' hci hcj => ?_⟩
  · rcases List.mem_append.mp hz with hm | hm
    · exact h.1 z (List.mem_append_left _ hm) hcz
    · rcases List.mem_cons.mp hm with rfl | hm'
      · rw [hnc] at hcz; cases hcz
      · exact h.1 z (List.mem_append_right _ hm') hcz
  · have hne_len : ∀ k (hk : k < (pre ++ x :: suf).length), isConstant (pre ++ x :: suf)[k] = true → k ≠ pre.length := by
      intro k hk hck heq; subst heq
      rw [List.getElem_append_right (Nat.le_refl _)] at hck
      simp [hnc] at hck
    have hni := hne_len i hi' hci
    have hnj := hne_len j hj' hcj
    let idx (k : Nat) : Nat := if k < pre.length then k else k - 1
    have hidx_lt : ∀ k, k < (pre ++ x :: suf).length → k ≠ pre.length → idx k < (pre ++ suf).length := by
      intro k hk hne; simp only [idx, List.length_append, List.length_cons] at hk ⊢; split <;> omega
    have hidx_eq : ∀ k (hk : k < (pre ++ x :: suf).length) (hne : k ≠ pre.length),
        (pre ++ suf)[idx k]'(hidx_lt k hk hne) = (pre ++ x :: suf)[k]'hk := by
      intro k hk hne
      by_cases hkl : k < pre.length
      · simp [idx, hkl, List.getElem_append_left hkl]
      · simp only [idx, hkl, ↓reduceIte]
        rw [List.getElem_append_right (by omega), List.getElem_append_right (by omega), getElem_cons_pos (by omega)]
        congr 1; omega
    have hij' : idx i < idx j := by simp only [idx]; split <;> split <;> omega
    have h2 := h.2 (idx i) (idx j) hij' (hidx_lt i hi' hni) (hidx_lt j hj' hnj)
      (by rw [hidx_eq i hi' hni]; exact hci) (by rw [hidx_eq j hj' hnj]; exact hcj)
    simpa [hidx_eq i hi' hni, hidx_eq j hj' hnj] using h2

private theorem normFields_cons_one (name : String) (b : FieldBase)
    (fs : List (String × FieldBase × FieldQuant)) (a : Ast) (as : List Ast) :
    normFields ((name, b, .one) :: fs) (a :: as) = a :: normFields fs as := by
  cases a <;> rfl

private theorem normFields_cons_opt (name : String) (b : FieldBase)
    (fs : List (String × FieldBase × FieldQuant)) (a : Ast) (as : List Ast) :
    normFields ((name, b, .opt) :: fs) (a :: as) = a :: normFields fs as := by
  cases a <;> rfl

private theorem mkAt_const (v k : Ast) (l : Loc) :
    mkAt .Constant [v, k] l = .node .Constant [v, k] (some l) := by
  have hc : Ctor.fields .Constant = [fld "value" .constant .one, fld "kind" .string .opt] := rfl
  unfold mkAt mkAst; rw [hc]
  dsimp only [fld, locArgs, List.length, List.cons_append, List.nil_append, List.drop]
  rw [normFields_cons_one, normFields_cons_opt]; rfl

theorem resizedLoop_valid {isRaw tstr : Bool} {b : Ast} {lo hi : Nat} :
    ∀ (xs acc : List Ast) {p q : PS} {ys : List Ast},
      resizedLoop isRaw tstr b xs acc p = (some ys, q) →
      q.tok.err = none →
      (∀ x ∈ xs, ValidAst (.expr .Load) x) →
      (∀ x ∈ acc, ValidAst (.expr .Load) x) →
      OrderedConsts p lo hi (acc.reverse ++ xs.flatMap flatStrElems) →
      (∀ y ∈ ys, ValidAst (.expr .Load) y) ∧ OrderedConsts q lo hi ys := by
  intro xs
  induction xs with
  | nil =>
    intro acc p q ys h hnoerr _ hacc hord
    unfold resizedLoop at h
    simp only [pure, StateT.pure] at h
    injection h with h1 h2; injection h1 with hys; subst hys h2
    refine ⟨fun y hy => hacc y (List.mem_reverse.mp hy), ?_⟩
    simpa using hord
  | cons item rest ih =>
    intro acc p q ys h hnoerr hxs hacc hord
    have hitem : ValidAst (.expr .Load) item := hxs item (List.mem_cons_self ..)
    have hrest : ∀ x ∈ rest, ValidAst (.expr .Load) x := fun x hx => hxs x (List.mem_cons_of_mem _ hx)
    unfold resizedLoop at h
    simp only [bind, pure] at h
    cases item with
    | node c fs l =>
      cases c with
      | JoinedStr =>
        cases fs with
        | nil => cases hitem
        | cons values vrest =>
          dsimp only at h
          cases hseq : seqOf values with
          | nil =>
            rw [hseq] at h; dsimp only at h
            exact False.elim (bind_pure_err h (setErr_sets_err _ p) hnoerr)
          | cons first r1 =>
            cases r1 with
            | nil =>
              rw [hseq] at h; dsimp only at h
              exact False.elim (bind_pure_err h (setErr_sets_err _ p) hnoerr)
            | cons second r2 =>
              cases r2 with
              | nil =>
                rw [hseq] at h; dsimp only at h
                cases hitem with
                | joinedTemplateStr _ _ hvs =>
                  simp only [seqOf] at hseq; subst hseq
                  have hf1 : ValidAst (.expr .Load) first := hvs first (by simp)
                  have hf2 : ValidAst (.expr .Load) second := hvs second (by simp)
                  have hacc' : ∀ x ∈ second :: first :: acc, ValidAst (.expr .Load) x := by
                    intro x hx
                    rcases List.mem_cons.mp hx with rfl | hx'
                    · exact hf2
                    · rcases List.mem_cons.mp hx' with rfl | hx''
                      · exact hf1
                      · exact hacc x hx''
                  have hord' : OrderedConsts p lo hi ((second :: first :: acc).reverse ++ rest.flatMap flatStrElems) := by
                    simpa [flatStrElems, seqOf, List.append_assoc] using hord
                  exact ih (second :: first :: acc) h hnoerr hrest hacc' hord'
                | compExpr hc _ _ => rcases hc with h' | h' | h' <;> cases h'
                | yieldFromAwait hc _ _ => rcases hc with h' | h' <;> cases h'
                | listTupleExpr hc _ _ => rcases hc with h' | h' <;> cases h'
              | cons _ _ =>
                rw [hseq] at h; dsimp only at h
                exact False.elim (bind_pure_err h (setErr_sets_err _ p) hnoerr)
      | Constant =>
        simp only [StateT.bind, id_bind] at h
        generalize hdp : decodeFstringPart isRaw (.node .Constant fs l) b p = res at h
        obtain ⟨it, p1⟩ := res; dsimp only at h
        have hg1 : TokGrows p p1 := by
          have hs := frame_decodeFstringPart isRaw (.node .Constant fs l) b p
          rw [hdp] at hs; exact hs.grows.toks
        cases it with
        | null => cases h
        | _ =>
          have hlit : ∃ s, (decodeFstringPart isRaw (.node .Constant fs l) b p).1 =
              mkAt .Constant [.const (.str s), .null] (locOf (.node .Constant fs l)) := by
            unfold decodeFstringPart
            simp only [bind, StateT.bind, pure]
            generalize hds : decodeString _ _ _ p = r1
            obtain ⟨rs, q1⟩ := r1; dsimp only
            cases rs with
            | none =>
              have hnull : (decodeFstringPart isRaw (.node .Constant fs l) b p).1 = .null := by
                unfold decodeFstringPart
                simp only [bind, StateT.bind, pure, StateT.pure, hds]
                rfl
              rw [hdp] at hnull; cases hnull
            | some s => exact ⟨s, rfl⟩
          rw [hdp] at hlit; dsimp only at hlit
          obtain ⟨s, hit_eq⟩ := hlit
          have hord1 : OrderedConsts p1 lo hi (acc.reverse ++ .node .Constant fs l :: rest.flatMap flatStrElems) := by
            simpa [flatStrElems] using hord.mono_grows hg1
          have hloc_item : LocValid (locOf (.node .Constant fs l)) := by
            have := hord1.1 (.node .Constant fs l) (List.mem_append_right _ (List.mem_cons_self ..)) rfl
            exact this.1
          have hval_it : ValidAst (.expr .Load) (.node .Constant [.const (.str s), .null] (some (locOf (.node .Constant fs l)))) :=
            .constantExpr hloc_item
          rw [hit_eq, mkAt_const] at h; dsimp only at h
          by_cases hemp : isEmptyStrConst (.node .Constant [.const (.str s), .null] (some (locOf (.node .Constant fs l)))) = true
          · simp only [hemp, ↓reduceIte] at h
            exact ih acc h hnoerr hrest hacc (orderedConsts_drop_mid hord1)
          · simp only [hemp, Bool.false_eq_true, ↓reduceIte] at h
            have hacc' : ∀ x ∈ Ast.node .Constant [.const (.str s), .null] (some (locOf (.node .Constant fs l))) :: acc,
                ValidAst (.expr .Load) x := by
              intro x hx
              rcases List.mem_cons.mp hx with rfl | hx'
              · exact hval_it
              · exact hacc x hx'
            have hord2 := orderedConsts_replace_mid hord1
              (y := Ast.node .Constant [.const (.str s), .null] (some (locOf (.node .Constant fs l))))
              rfl rfl rfl
            have hord' : OrderedConsts p1 lo hi
                ((Ast.node .Constant [.const (.str s), .null] (some (locOf (.node .Constant fs l))) :: acc).reverse ++
                 rest.flatMap flatStrElems) := by
              simpa [List.append_assoc] using hord2
            exact ih _ h hnoerr hrest hacc' hord'
      | _ =>
        dsimp only at h
        refine ih _ h hnoerr hrest (fun x hx => ?_) ?_
        · rcases List.mem_cons.mp hx with rfl | hx'
          · exact hitem
          · exact hacc x hx'
        · have hord_drop : OrderedConsts p lo hi (acc.reverse ++ rest.flatMap flatStrElems) :=
            OrderedConsts.of_sublist
              (List.Sublist.append_left (List.sublist_append_right _ _) acc.reverse)
              (by simpa [List.flatMap_cons] using hord)
          simpa [List.append_assoc] using orderedConsts_insert_nonconst hord_drop rfl
    | _ =>
      cases hitem

theorem getResizedExprs_valid {a raw b : Ast} {tstr : Bool} {p q : PS} {ys : List Ast} {lo hi : Nat}
    (h : getResizedExprs a raw b tstr p = (some ys, q)) (hnoerr : q.tok.err = none)
    (hraw : ∀ x ∈ seqOf raw, ValidAst (.expr .Load) x)
    (hord : OrderedConsts p lo hi ((seqOf raw).flatMap flatStrElems)) :
    (∀ y ∈ ys, ValidAst (.expr .Load) y) ∧ OrderedConsts q lo hi ys :=
  resizedLoop_valid (seqOf raw) [] h hnoerr hraw (fun _ hx => by cases hx) (by simpa using hord)

/-! ### Part 2: Pure & monadic helper soundness lemmas -/

theorem countDots_nonneg (dots : Ast) : 0 ≤ countDots dots := by
  unfold countDots
  have aux : ∀ (xs : List Ast) (acc : Int), 0 ≤ acc → 0 ≤ xs.foldl (fun a t => a + dotWeight t) acc := by
    intro xs
    induction xs with
    | nil => intro acc ha; exact ha
    | cons x xs ih =>
      intro acc ha
      apply ih
      unfold dotWeight
      cases x <;> dsimp only
      all_goals try omega
  exact aux (seqOf dots) 0 (Int.le_refl 0)

theorem validIdent_not_kw_of_dot (a b : List Nat) :
    ValidIdent (.ident (a ++ [46] ++ b)) := by
  refine ⟨a ++ [46] ++ b, rfl, ?_, ?_, ?_⟩ <;> intro h
  · have : 46 ∈ [78, 111, 110, 101] := h ▸ (by simp)
    simp at this
  · have : 46 ∈ [84, 114, 117, 101] := h ▸ (by simp)
    simp at this
  · have : 46 ∈ [70, 97, 108, 115, 101] := h ▸ (by simp)
    simp at this

theorem joinNamesWithDot_valid {p : PS} (hg : GoodTokens p) {lo1 hi1 lo2 hi2 : Nat} {a0 a1 : Ast}
    (hord : hi1 ≤ lo2)
    (h0 : ValidName .Load a0) (h1 : ValidName .Load a1)
    (hs0 : LocSpanInv p lo1 hi1 a0) (hs1 : LocSpanInv p lo2 hi2 a1) :
    let id (e : Ast) := match fieldOf e "id" with | .ident s => s | _ => []
    let la := locOf a0; let lb := locOf a1
    let res := mkAt .Name [.ident (id a0 ++ [46] ++ id a1), rec_ .Load []]
      ⟨la.lineno, la.colOffset, lb.endLineno, lb.endColOffset⟩
    ValidName .Load res ∧ LocSpanInv p lo1 hi2 res := by
  obtain ⟨id0, l0, rfl, _, _⟩ := h0
  obtain ⟨id1, l1, rfl, _, _⟩ := h1
  have hl0 : LocInSpan p lo1 hi1 l0 := hs0.2.1 _ (some l0) rfl
  have hl1 : LocInSpan p lo2 hi2 l1 := hs1.2.1 _ (some l1) rfl
  have hm := hl0.merge hg hl1 hord
  refine ⟨⟨_, _, rfl, hm.1, validIdent_not_kw_of_dot _ _⟩, LocSpanInv.of_name hm⟩

theorem setExprContext_nameLoad_store {a : Ast} (h : ValidName .Load a) :
    ValidName .Store (setExprContext (.node .Store [] none) 100000 a) := by
  obtain ⟨id, l, rfl, hl, hid⟩ := h
  exact ⟨id, l, rfl, hl, hid⟩

theorem setExprContext_nameLoad_del {a : Ast} (h : ValidName .Load a) :
    ValidAst (.expr .Del) (setExprContext (.node .Del [] none) 100000 a) := by
  obtain ⟨id, l, rfl, hl, hid⟩ := h
  exact .nameExpr hl hid

theorem setExprContext_captureName {a : Ast} (h : ValidCaptureName a) :
    ValidCaptureName (setExprContext (.node .Store [] none) 100000 a) := by
  obtain ⟨id, l, rfl, hl, hid⟩ := h
  exact ⟨id, l, rfl, hl, hid⟩

theorem setExprContext_locSpanInv {p : PS} {lo hi : Nat} {ctx a : Ast} {f : Nat}
    (h : LocSpanInv p lo hi a) :
    LocSpanInv p lo hi (setExprContext ctx f a) := by
  cases f with
  | zero => exact h
  | succ f =>
    unfold setExprContext
    cases a with
    | node c fs l =>
      cases c with
      | Name =>
        cases fs with
        | cons id r1 =>
          cases r1 with
          | cons _ r2 =>
            cases r2 with
            | nil =>
              have hl := h.2.1 _ l rfl
              cases l with
              | none =>
                exact ⟨by simp, fun _ _ heq => by cases heq; exact hl, by simp, by simp, by simp, by simp [rec_]⟩
              | some loc => exact LocSpanInv.of_name hl
            | cons _ _ => exact h
          | nil => exact h
        | nil => exact h
      | Tuple =>
        cases fs with
        | cons elts r1 =>
          cases r1 with
          | cons _ r2 =>
            cases r2 with
            | nil => exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
            | cons _ _ => exact h
          | nil => exact h
        | nil => exact h
      | List =>
        cases fs with
        | cons elts r1 =>
          cases r1 with
          | cons _ r2 =>
            cases r2 with
            | nil => exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
            | cons _ _ => exact h
          | nil => exact h
        | nil => exact h
      | Subscript =>
        cases fs with
        | cons v r1 =>
          cases r1 with
          | cons s r2 =>
            cases r2 with
            | cons _ r3 =>
              cases r3 with
              | nil => exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
              | cons _ _ => exact h
            | nil => exact h
          | nil => exact h
        | nil => exact h
      | Attribute =>
        cases fs with
        | cons v r1 =>
          cases r1 with
          | cons a r2 =>
            cases r2 with
            | cons _ r3 =>
              cases r3 with
              | nil => exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
              | cons _ _ => exact h
            | nil => exact h
          | nil => exact h
        | nil => exact h
      | Starred =>
        cases fs with
        | cons v r1 =>
          cases r1 with
          | cons _ r2 =>
            cases r2 with
            | nil => exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
            | cons _ _ => exact h
          | nil => exact h
        | nil => exact h
      | _ => exact h
    | _ => exact h

theorem addTypeComment_valid {a tc : Ast} (h : ValidAst .arg a) :
    ValidAst .arg (addTypeComment a tc) := by
  cases h with
  | argNode hl hann =>
    unfold addTypeComment
    cases tc <;> exact .argNode hl hann

theorem makeArguments_valid {a b c d e : Ast}
    (hdisj : isNullA a = true ∨ isNullA b = true)
    (ha : ValSat (.opt (.seq .arg)) a)
    (hb : ValSat (.opt .slashWith) b)
    (hc : ValSat (.opt (.seq .arg)) c)
    (hd : ValSat (.opt (.seq .ndPairReq)) d)
    (he : ValSat (.opt .starEtc) e) :
    ValidAst .args (makeArguments a b c d e) := by
  have hfit := makeArgumentsDefaultsFit_proven a b c d hdisj
  have hpo : ∃ xs, posonlyOf a b = .seq xs ∧ ∀ x ∈ xs, ValidAst .arg x := by
    unfold posonlyOf
    rcases ha with rfl | ⟨xs, rfl, hxs⟩
    · simp only [isNullA, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      rcases hb with rfl | ⟨pn, ps, rfl, hpn, hps⟩
      · exact ⟨[], rfl, (fun _ h => by cases h)⟩
      · simp only [isNullA, rec_, Bool.not_false, ↓reduceIte, joinSeq, getNames, recField, List.getD]
        refine ⟨seqOf pn ++ (seqOf ps).map (fun p => recField p 0), rfl, fun x hx => ?_⟩
        rcases List.mem_append.mp hx with hm | hm
        · rcases hpn with rfl | ⟨pns, rfl, hpns⟩
          · cases hm
          · exact hpns x hm
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hm
          rcases hps with rfl | ⟨pss, rfl, hpss⟩
          · cases hy
          · obtain ⟨arg, _, rfl, harg, _⟩ := hpss y hy; exact harg
    · exact ⟨xs, rfl, hxs⟩
  have hpa : ∃ xs, posargsOf c d = .seq xs ∧ ∀ x ∈ xs, ValidAst .arg x := by
    unfold posargsOf
    rcases hd with rfl | ⟨ds, rfl, hds⟩
    · simp only [isNullA, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      rcases hc with rfl | ⟨cs, rfl, hcs⟩
      · exact ⟨[], rfl, (fun _ h => by cases h)⟩
      · exact ⟨cs, rfl, hcs⟩
    · simp only [isNullA, Bool.not_false, ↓reduceIte]
      rcases hc with rfl | ⟨cs, rfl, hcs⟩
      · refine ⟨ds.map (fun p => recField p 0), rfl, fun x hx => ?_⟩
        obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
        obtain ⟨arg, _, rfl, harg, _⟩ := hds y hy; exact harg
      · refine ⟨cs ++ ds.map (fun p => recField p 0), rfl, fun x hx => ?_⟩
        rcases List.mem_append.mp hx with hm | hm
        · exact hcs x hm
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hm
          obtain ⟨arg, _, rfl, harg, _⟩ := hds y hy; exact harg
  have hpd : ∃ xs, posdefaultsOf b d = .seq xs ∧ ∀ x ∈ xs, ValidAst (.expr .Load) x := by
    unfold posdefaultsOf
    rcases hb with rfl | ⟨pn, ps, rfl, _, hps⟩ <;> rcases hd with rfl | ⟨ds, rfl, hds⟩
    · exact ⟨[], rfl, (fun _ h => by cases h)⟩
    · refine ⟨ds.map (fun p => recField p 1), rfl, fun x hx => ?_⟩
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
      obtain ⟨_, dv, rfl, _, hdv⟩ := hds y hy; exact hdv
    · refine ⟨(seqOf ps).map (fun p => recField p 1), rfl, fun x hx => ?_⟩
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
      rcases hps with rfl | ⟨pss, rfl, hpss⟩
      · cases hy
      · obtain ⟨_, dv, rfl, _, hdv⟩ := hpss y hy; exact hdv
    · refine ⟨(seqOf ps).map (fun p => recField p 1) ++ ds.map (fun p => recField p 1), rfl, fun x hx => ?_⟩
      rcases List.mem_append.mp hx with hm | hm
      · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hm
        rcases hps with rfl | ⟨pss, rfl, hpss⟩
        · cases hy
        · obtain ⟨_, dv, rfl, _, hdv⟩ := hpss y hy; exact hdv
      · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hm
        obtain ⟨_, dv, rfl, _, hdv⟩ := hds y hy; exact hdv
  have hse : (recField e 0 ≠ .null → ValidAst .arg (recField e 0)) ∧
      (recField e 2 ≠ .null → ValidAst .arg (recField e 2)) ∧
      ∃ ko kd, getNames (recField e 1) = .seq ko ∧ getDefaults (recField e 1) = .seq kd ∧
        ko.length = kd.length ∧
        (∀ x ∈ ko, ValidAst .arg x) ∧
        (∀ x ∈ kd, x ≠ .null → ValidAst (.expr .Load) x) := by
    rcases he with rfl | ⟨v, kw, k, rfl, hv, hkw, hk⟩
    · exact ⟨fun h => absurd rfl h, fun h => absurd rfl h, [], [], rfl, rfl, rfl,
        (fun _ h => by cases h), (fun _ h => by cases h)⟩
    · refine ⟨(fun hne => by rcases hv with rfl | h' <;> first | exact absurd rfl hne | exact h'),
        (fun hne => by rcases hk with rfl | h' <;> first | exact absurd rfl hne | exact h'), ?_⟩
      rcases hkw with rfl | ⟨kws, rfl, hkws⟩
      · exact ⟨[], [], rfl, rfl, rfl, (fun _ h => by cases h), (fun _ h => by cases h)⟩
      · refine ⟨kws.map (fun p => recField p 0), kws.map (fun p => recField p 1),
          rfl, rfl, by simp, fun x hx => ?_, fun x hx hne => ?_⟩
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
          obtain ⟨arg, _, rfl, harg, _⟩ := hkws y hy; exact harg
        · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
          obtain ⟨_, dv, rfl, _, hdv⟩ := hkws y hy
          rcases hdv with rfl | hdv'
          · exact absurd rfl hne
          · exact hdv'
  obtain ⟨po, hpo_eq, hpo_v⟩ := hpo
  obtain ⟨pa, hpa_eq, hpa_v⟩ := hpa
  obtain ⟨pd, hpd_eq, hpd_v⟩ := hpd
  obtain ⟨hva, hka, ko, kd, hko_eq, hkd_eq, hkl, hko_v, hkd_v⟩ := hse
  unfold makeArguments; dsimp only
  rw [hpo_eq, hpa_eq, hko_eq, hkd_eq, hpd_eq, mkAst_arguments]
  rw [hpo_eq, hpa_eq, hpd_eq] at hfit
  exact .argsNode hpo_v hpa_v hva hko_v hka hfit hkl.symm hpd_v hkd_v

theorem functionDefDecorators_valid {decs fd : Ast}
    (hdecs : ValSat (.seq .exprLoad) decs) (hfd : ValSat .funcDef fd) :
    ValidAst .stmt (match fd with | .node c [n, ar, b, _, r, tc, tp] l => .node c [n, ar, b, decs, r, tc, tp] l | x => x) := by
  obtain ⟨ds, rfl, hds⟩ := hdecs
  obtain ⟨hval, c, n, ar, b, d, r, tc, tp, l, hc, rfl⟩ := hfd
  cases hval with
  | funcDef hc' hl hn ha hne hb _ hr htps =>
    exact .funcDef hc' hl hn ha hne hb hds hr htps

theorem classDefDecorators_valid {decs cd : Ast}
    (hdecs : ValSat (.seq .exprLoad) decs) (hcd : ValSat .classDef cd) :
    ValidAst .stmt (match cd with | .node c [n, ba, kw, b, _, tp] l => .node c [n, ba, kw, b, decs, tp] l | x => x) := by
  obtain ⟨ds, rfl, hds⟩ := hdecs
  obtain ⟨hval, n, ba, kw, b, d, tp, l, rfl⟩ := hcd
  cases hval with
  | classDef hl hn hba hkw hne hb _ htps =>
    exact .classDef hl hn hba hkw hne hb hds htps

theorem collectCallSeqs_valid {a b : Ast} {l c el ec : Int}
    (ha : ValSat (.opt (.seq .exprLoad)) a) (hb : ValSat (.opt (.seq .kwOrStarred)) b) :
    ValSat .callArgs (collectCallSeqs a b l c el ec) := by
  unfold collectCallSeqs
  rcases hb with rfl | ⟨bs, rfl, hbs⟩
  · rcases ha with rfl | ⟨as, rfl, has⟩
    · exact ⟨[], [], ⟨l, c, el, ec⟩, rfl, (fun _ h => by cases h), (fun _ h => by cases h)⟩
    · exact ⟨as, [], ⟨l, c, el, ec⟩, rfl, has, (fun _ h => by cases h)⟩
  · refine ⟨seqOf a ++ ((bs.filter (fun k => !match recField k 1 with | .int 0 => false | _ => true)).map (recField · 0)),
      ((bs.filter (fun k => match recField k 1 with | .int 0 => false | _ => true)).map (recField · 0)),
      ⟨l, c, el, ec⟩, rfl, fun x hx => ?_, fun k hk => ?_⟩
    · rcases List.mem_append.mp hx with hm | hm
      · rcases ha with rfl | ⟨as, rfl, has⟩
        · cases hm
        · exact has x hm
      · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hm
        have ⟨hy_mem, hy_p⟩ := List.mem_filter.mp hy
        rcases hbs y hy_mem with ⟨e, rfl, he⟩ | ⟨kw, rfl, _⟩
        · exact he
        · simp [recField, rec_] at hy_p
    · obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hk
      have ⟨hy_mem, hy_p⟩ := List.mem_filter.mp hy
      rcases hbs y hy_mem with ⟨e, rfl, _⟩ | ⟨kw, rfl, hkw⟩
      · simp [recField, rec_] at hy_p
      · exact hkw

theorem seqExtractStarred_valid {a : Ast} (ha : ValSat (.opt (.seq .kwOrStarred)) a) :
    let xs := (seqOf a).filter (fun k => !isKeywordRec k)
    ValSat (.opt (.seq .exprLoad)) (if xs.isEmpty then .null else .seq (xs.map (recField · 0))) := by
  dsimp only
  split
  · exact Or.inl rfl
  · refine Or.inr ⟨_, rfl, fun x hx => ?_⟩
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
    have ⟨hy_mem, hy_p⟩ := List.mem_filter.mp hy
    rcases ha with rfl | ⟨as, rfl, has⟩
    · cases hy_mem
    · rcases has y hy_mem with ⟨e, rfl, he⟩ | ⟨kw, rfl, _⟩
      · exact he
      · simp [isKeywordRec, recField, rec_] at hy_p

theorem seqDeleteStarred_valid {a : Ast} (ha : ValSat (.opt (.seq .kwOrStarred)) a) :
    let xs := (seqOf a).filter isKeywordRec
    ValSat (.opt (.seq .keyword)) (if xs.isEmpty then .null else .seq (xs.map (recField · 0))) := by
  dsimp only
  split
  · exact Or.inl rfl
  · refine Or.inr ⟨_, rfl, fun x hx => ?_⟩
    obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
    have ⟨hy_mem, hy_p⟩ := List.mem_filter.mp hy
    rcases ha with rfl | ⟨as, rfl, has⟩
    · cases hy_mem
    · rcases has y hy_mem with ⟨e, rfl, _⟩ | ⟨kw, rfl, hkw⟩
      · simp [isKeywordRec, recField, rec_] at hy_p
      · exact hkw

theorem checkedFromImport_valid {dots mod names lazy : Ast} {l c el ec : Int} {p q : PS} {v : Ast}
    (h : checkedFromImport dots mod names lazy l c el ec p = (v, q))
    (hnoerr : q.tok.err = none)
    (hl : LocValid ⟨l, c, el, ec⟩)
    (hnames : ValSat (.neSeq .alias_) names) :
    ValidAst .stmt v ∧ LocSpanInv q 0 0 v := by
  unfold checkedFromImport at h
  simp only [bind, pure] at h
  obtain ⟨ns, rfl, hne, hns⟩ := hnames
  split at h
  · split at h
    · exact False.elim (bind_pure_err h (raiseRange_sets_err _ _ _ _ p) hnoerr)
    · split at h
      · simp only [StateT.bind, StateT.pure, modify, modifyGet, MonadStateOf.modifyGet,
          StateT.modifyGet, id_bind, id_pure] at h
        injection h with hv _; subst hv
        exact ⟨.importFromStmt hl (countDots_nonneg dots) hne hns,
          LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
      · simp only [StateT.pure, id_pure] at h
        injection h with hv _; subst hv
        exact ⟨.importFromStmt hl (countDots_nonneg dots) hne hns,
          LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
  · split at h
    · simp only [StateT.bind, id_bind, id_pure] at h
      generalize hw : warnRelativeImportOfLazy dots mod p = rw1 at h
      obtain ⟨rc, q1⟩ := rw1; dsimp only at h
      split at h
      · have herr1 : q1.tok.err.isSome = true := by
          unfold warnRelativeImportOfLazy at hw
          simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
            pure, id_bind] at hw
          split at hw
          · simp only [StateT.pure, id_pure] at hw
            injection hw with hrc _; subst hrc; omega
          · cases hlast : (seqOf dots).getLast? with
            | none =>
              rw [hlast] at hw; simp only [StateT.pure, id_pure] at hw
              injection hw with hrc _; subst hrc; omega
            | some d =>
              rw [hlast] at hw
              cases d with
              | tok dt =>
                dsimp only at hw
                split at hw
                · simp only [StateT.pure, id_pure] at hw
                  injection hw with hrc _; subst hrc; omega
                · unfold emitSyntaxWarning at hw
                  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
                    modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
                    pure, id_bind] at hw
                  split at hw
                  · exact bind_pure_sets_err hw (setErr_sets_err _ p)
                  · injection hw with hrc _; subst hrc; omega
              | _ =>
                simp only [StateT.pure, id_pure] at hw
                injection hw with hrc _; subst hrc; omega
        injection h with _ hq; subst hq; rw [hnoerr] at herr1; cases herr1
      · injection h with hv _; subst hv
        exact ⟨.importFromStmt hl (countDots_nonneg dots) hne hns,
          LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
    · simp only [StateT.pure, id_pure] at h
      injection h with hv _; subst hv
      exact ⟨.importFromStmt hl (countDots_nonneg dots) hne hns,
        LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩

theorem ensureReal_valid {e : Ast} {p q : PS} {v : Ast} {lo hi : Nat}
    (h : ensureReal e p = (v, q)) (hnoerr : q.tok.err = none)
    (he : ValSat .numConst e) (hsp : LocSpanInv p lo hi e) :
    ValSat .realNum v ∧ LocSpanInv q lo hi v := by
  unfold ensureReal at h
  simp only [bind, pure] at h
  split at h
  · exact False.elim (bind_pure_err h (raiseErrorKnownLocation_sets_err _ _ _ _ _ _ p) hnoerr)
  · rename_i hok
    simp only [StateT.pure, id_pure] at h
    injection h with hv hq; subst hv hq
    rcases he with hr | ⟨r, i, k, l, rfl, _⟩
    · exact ⟨hr, hsp⟩
    · simp [isConstant, isComplexConst] at hok

theorem ensureImaginary_valid {e : Ast} {p q : PS} {v : Ast} {lo hi : Nat}
    (h : ensureImaginary e p = (v, q)) (hnoerr : q.tok.err = none)
    (he : ValSat .numConst e) (hsp : LocSpanInv p lo hi e) :
    ValSat .imagNum v ∧ LocSpanInv q lo hi v := by
  unfold ensureImaginary at h
  simp only [bind, pure] at h
  split at h
  · exact False.elim (bind_pure_err h (raiseErrorKnownLocation_sets_err _ _ _ _ _ _ p) hnoerr)
  · rename_i hok
    simp only [StateT.pure, id_pure] at h
    injection h with hv hq; subst hv hq
    rcases he with ⟨val, k, l, rfl, _, hval⟩ | hi'
    · rcases hval with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> simp [isConstant, isComplexConst] at hok
    · exact ⟨hi', hsp⟩

theorem checkFstringConversion_valid {a0 a1 : Ast} {p q : PS} {v : Ast} {lo hi : Nat}
    (h : checkFstringConversion a0 a1 p = (v, q)) (hnoerr : q.tok.err = none)
    (h1 : ValSat .nameLoad a1) (hsp1 : LocSpanInv p lo hi a1) :
    ValSat .resTokMeta v ∧ LocSpanInv q lo hi v := by
  obtain ⟨id, l, rfl, hl, hid⟩ := h1
  obtain ⟨s, rfl, hs1, hs2, hs3⟩ := hid
  have hfid : fieldOf (.node .Name [.ident s, .node .Load [] none] (some l)) "id" = .ident s := rfl
  unfold checkFstringConversion at h
  rw [hfid] at h
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure] at h
  split at h
  · exact False.elim (bind_pure_err h (raiseRange_sets_err _ _ _ _ p) hnoerr)
  · split at h
    · exact False.elim (bind_pure_err h (raiseErrorKnownLocation_sets_err _ _ _ _ _ _ p) hnoerr)
    · simp only [StateT.pure, id_pure] at h
      injection h with hv hq; subst hv hq
      have hli : LocInSpan p lo hi l := hsp1.2.1 _ (some l) rfl
      exact ⟨⟨_, _, rfl, .nameExpr hl ⟨s, rfl, hs1, hs2, hs3⟩⟩, LocSpanInv.of_resTokMeta hli⟩

theorem constantFromToken_valid {p : PS} {lo hi : Nat} {a0 : Ast}
    (h0 : ValSat .nwTok a0) (hsp : LocSpanInv p lo hi a0) :
    let res := match a0 with
      | .tok t => mkAt .Constant [.const (.str (utf8Decode t.bytes)), .null] (tokLoc t)
      | _ => .null
    ValSat .matchValExpr res ∧ LocSpanInv p lo hi res := by
  obtain ⟨t, rfl, hnw, hlv⟩ := h0
  have hli : LocInSpan p lo hi (tokLoc t) := hsp.1 t rfl hnw
  exact ⟨⟨.constantExpr hlv, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inl ⟨_, rfl⟩⟩))⟩,
    LocSpanInv.of_constant hli⟩

theorem decodedConstantFromToken_valid {p q : PS} {lo hi : Nat} {a0 v : Ast}
    (h : (match a0 with
      | .tok t => do
        let p' : PS ← get
        let raw := p'.tok.insideFString && p'.tok.mode.raw
        match ← decodeString raw t.bytes (some t) with
        | none => return (.null : Ast)
        | some s => return mkAt .Constant [.const (.str s), .null] (tokLoc t)
      | _ => return (.null : Ast)) p = (v, q))
    (hnoerr : q.tok.err = none)
    (h0 : ValSat .nwTok a0) (hsp : LocSpanInv p lo hi a0) :
    ValSat .matchValExpr v ∧ LocSpanInv q lo hi v := by
  obtain ⟨t, rfl, hnw, hlv⟩ := h0
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure, id_bind, id_pure] at h
  generalize hds : decodeString (p.tok.insideFString && p.tok.mode.raw) t.bytes (some t) p = r at h
  obtain ⟨rs, q1⟩ := r; dsimp only at h
  have hg1 : TokGrows p q1 := by
    have hs := frame_decodeString (p.tok.insideFString && p.tok.mode.raw) t.bytes (some t) p
    rw [hds] at hs; exact hs.grows.toks
  cases rs with
  | none =>
    injection h with _ hq; subst hq
    have herr := decodeString_none_sets_err hds
    rw [hnoerr] at herr; cases herr
  | some s =>
    injection h with hv hq; subst hv hq
    have hli : LocInSpan q1 lo hi (tokLoc t) := (hsp.1 t rfl hnw).mono_grows hg1
    exact ⟨⟨.constantExpr hlv, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inl ⟨_, rfl⟩⟩))⟩,
      LocSpanInv.of_constant hli⟩

theorem constantFromString_valid {p q : PS} {lo hi : Nat} {a0 v : Ast}
    (h : (match a0 with
      | .tok t => do
        match ← parseString t with
        | .fail =>
          let _ ← raiseDecodeError
          return (.null : Ast)
        | v =>
          let c : PyConst := match v with | .str s => .str s | .bytes s => .bytes s | .fail => .none
          let kind : Ast := if t.bytes.head? == some 117 then .str [117] else .null
          return mkAt .Constant [.const c, kind] (tokLoc t)
      | _ => return (.null : Ast)) p = (v, q))
    (hnoerr : q.tok.err = none)
    (h0 : ValSat .nwTok a0) (hsp : LocSpanInv p lo hi a0) :
    ValSat .matchValExpr v ∧ LocSpanInv q lo hi v := by
  obtain ⟨t, rfl, hnw, hlv⟩ := h0
  simp only [bind, StateT.bind, pure, id_bind] at h
  generalize hps : parseString t p = r at h
  obtain ⟨sv, q1⟩ := r; dsimp only at h
  have hg1 : TokGrows p q1 := by
    have hs := frame_parseString t p; rw [hps] at hs; exact hs.grows.toks
  cases sv with
  | fail =>
    have herr1 := parseString_fail_sets_err hps
    exact False.elim (bind_pure_err h (raiseDecodeError_preserves_err herr1) hnoerr)
  | str s =>
    simp only [StateT.pure, id_pure] at h
    injection h with hv hq; subst hv hq
    have hli : LocInSpan q1 lo hi (tokLoc t) := (hsp.1 t rfl hnw).mono_grows hg1
    exact ⟨⟨.constantExpr hlv, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inl ⟨_, rfl⟩⟩))⟩,
      LocSpanInv.of_constant hli⟩
  | bytes bs =>
    simp only [StateT.pure, id_pure] at h
    injection h with hv hq; subst hv hq
    have hli : LocInSpan q1 lo hi (tokLoc t) := (hsp.1 t rfl hnw).mono_grows hg1
    exact ⟨⟨.constantExpr hlv, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inr ⟨_, rfl⟩⟩))⟩,
      LocSpanInv.of_constant hli⟩

theorem buildConcatenatedStr_valid {p : PS} {lo hi : Nat} {strings : Ast}
    (hval : ∀ x ∈ seqOf strings, ValidAst (.expr .Load) x)
    (hord : OrderedConsts p lo hi ((seqOf strings).flatMap flatStrElems)) :
    (∀ y ∈ buildConcatenatedStr strings, ValidAst (.expr .Load) y) ∧
    OrderedConsts p lo hi (buildConcatenatedStr strings) := by
  have hbuild_eq : buildConcatenatedStr strings =
      foldLoop (((seqOf strings).flatMap flatStrElems).length + 1) ((seqOf strings).flatMap flatStrElems) := by
    unfold buildConcatenatedStr; dsimp only
    have hfe : ∀ f : Ast → List Ast, (∀ e, f e = flatStrElems e) →
        foldLoop (((seqOf strings).flatMap f).length + 1) ((seqOf strings).flatMap f) =
        foldLoop (((seqOf strings).flatMap flatStrElems).length + 1) ((seqOf strings).flatMap flatStrElems) := by
      intro f hf; have : f = flatStrElems := funext hf; rw [this]
    apply hfe; intro e; cases e with
    | node c fs l => cases c <;> (try rfl); all_goals cases fs <;> rfl
    | _ => rfl
  rw [hbuild_eq]
  have hflat_val : ∀ x ∈ (seqOf strings).flatMap flatStrElems, ValidAst (.expr .Load) x := by
    intro x hx
    obtain ⟨e, he, hxe⟩ := List.mem_flatMap.mp hx
    have hve := hval e he
    cases e with
    | node c fs l =>
      cases c with
      | JoinedStr =>
        cases hve with
        | joinedTemplateStr _ _ hvs => simpa [flatStrElems, seqOf] using hvs x (by simpa [flatStrElems, seqOf] using hxe)
        | compExpr hc _ _ => rcases hc with h' | h' | h' <;> cases h'
        | yieldFromAwait hc _ _ => rcases hc with h' | h' <;> cases h'
        | listTupleExpr hc _ _ => rcases hc with h' | h' <;> cases h'
      | TemplateStr =>
        cases hve with
        | joinedTemplateStr _ _ hvs => simpa [flatStrElems, seqOf] using hvs x (by simpa [flatStrElems, seqOf] using hxe)
        | compExpr hc _ _ => rcases hc with h' | h' | h' <;> cases h'
        | yieldFromAwait hc _ _ => rcases hc with h' | h' <;> cases h'
        | listTupleExpr hc _ _ => rcases hc with h' | h' <;> cases h'
      | _ =>
        simp only [flatStrElems, List.mem_singleton] at hxe; subst hxe; exact hve
    | _ => cases hve
  exact ⟨foldLoop_valid _ _ hflat_val hord, foldLoop_ordered hord⟩

private theorem not_isMatchValShape_name {fs l} : ¬ IsMatchValShape (.node .Name fs l) := by
  rintro (h | ⟨_, _, _, _, h, _⟩ | ⟨_, _, _, h, _⟩ | ⟨_, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, h⟩)
  · rcases h with (⟨_, _, _, h, _⟩ | ⟨_, _, _, _, h, _⟩) | ⟨_, _, _, h, _⟩ <;> cases h
  all_goals cases h

theorem concatenateStrings_valid {p q : PS} {lo hi : Nat} {strings v : Ast} {l c el ec : Int}
    (h : concatenateStrings strings l c el ec p = (v, q))
    (hnoerr : q.tok.err = none)
    (hl : LocInSpan p lo hi ⟨l, c, el, ec⟩)
    (hne : seqOf strings ≠ [])
    (hval : ∀ x ∈ seqOf strings, ValidAst (.expr .Load) x ∧ IsMatchValShape x)
    (hord : OrderedConsts p lo hi ((seqOf strings).flatMap flatStrElems)) :
    ValSat .matchValExpr v ∧ LocSpanInv q lo hi v := by
  unfold concatenateStrings at h
  simp only [bind, pure] at h
  split at h
  · exact False.elim (bind_pure_err h (raiseError0_sets_err _ _ p) hnoerr)
  · split at h
    · cases hxs : seqOf strings with
      | nil => exact absurd hxs hne
      | cons first rest =>
        cases rest with
        | nil =>
          rw [hxs] at h; simp only [StateT.pure, id_pure] at h
          injection h with hv hq; subst hv hq
          have hfm : first ∈ seqOf strings := by rw [hxs]; exact List.mem_cons_self ..
          have hfv := hval first hfm
          refine ⟨hfv, ?_⟩
          have hord1 : OrderedConsts p lo hi (flatStrElems first) := by
            simpa [hxs] using hord
          cases hfv.1 with
          | constantExpr _ =>
            exact LocSpanInv.of_constant (hord1.1 _ (List.mem_cons_self ..) rfl)
          | joinedTemplateStr hc _ _ =>
            rcases hc with rfl | rfl
            · exact LocSpanInv.of_joinedStr (by simpa [flatStrElems, seqOf] using hord1)
            · exact LocSpanInv.of_templateStr (by simpa [flatStrElems, seqOf] using hord1)
          | nameExpr _ _ =>
            exact False.elim (not_isMatchValShape_name hfv.2)
          | compExpr hc _ _ =>
            rcases hc with rfl | rfl | rfl <;>
              exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
          | yieldFromAwait hc _ _ =>
            rcases hc with rfl | rfl <;>
              exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
          | listTupleExpr hc _ _ =>
            rcases hc with rfl | rfl <;>
              exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
          | _ =>
            exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
        | cons _ _ =>
          rw [hxs] at h; dsimp only at h
          split at h
          · simp only [StateT.pure, id_pure] at h
            injection h with hv hq; subst hv hq
            exact ⟨⟨.constantExpr hl.1, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inr ⟨_, rfl⟩⟩))⟩,
              LocSpanInv.of_constant hl⟩
          · simp only [StateT.pure, id_pure] at h
            injection h with hv hq; subst hv hq
            exact ⟨⟨.constantExpr hl.1, Or.inr (Or.inr (Or.inl ⟨_, _, _, rfl, Or.inl ⟨_, rfl⟩⟩))⟩,
              LocSpanInv.of_constant hl⟩
    · simp only [StateT.pure, id_pure] at h
      injection h with hv hq; subst hv hq
      obtain ⟨hbv, hbo⟩ := buildConcatenatedStr_valid (fun x hx => (hval x hx).1) hord
      exact ⟨⟨.joinedTemplateStr (Or.inl rfl) hl.1 hbv, Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨_, _, rfl⟩))))⟩,
        LocSpanInv.of_joinedStr hbo⟩

theorem concatenateTstrings_valid {p : PS} {lo hi : Nat} {strings : Ast} {l c el ec : Int}
    (hl : LocInSpan p lo hi ⟨l, c, el, ec⟩)
    (hval : ∀ x ∈ seqOf strings, ValidAst (.expr .Load) x)
    (hord : OrderedConsts p lo hi ((seqOf strings).flatMap flatStrElems)) :
    let res := mkAt .TemplateStr [.seq (buildConcatenatedStr strings)] ⟨l, c, el, ec⟩
    ValSat .matchValExpr res ∧ LocSpanInv p lo hi res := by
  obtain ⟨hbv, hbo⟩ := buildConcatenatedStr_valid hval hord
  exact ⟨⟨.joinedTemplateStr (Or.inr rfl) hl.1 hbv, Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨_, _, rfl⟩))))⟩,
    LocSpanInv.of_templateStr hbo⟩

theorem setupFullFormatSpec_valid {p q : PS} {lo hi : Nat} {colon spec v : Ast} {l c el ec : Int}
    (h : setupFullFormatSpec colon spec l c el ec p = (v, q))
    (hnoerr : q.tok.err = none)
    (hl : LocInSpan p lo hi ⟨l, c, el, ec⟩)
    (hspec : ValSat (.opt (.seq .exprLoad)) spec)
    (hord : OrderedSeqInv p lo hi spec) :
    v ≠ .null → ValSat .resTokMeta v ∧ LocSpanInv q lo hi v := by
  intro hnn
  unfold setupFullFormatSpec at h
  simp only [bind, pure] at h
  rcases hspec with rfl | ⟨xs, rfl, hxs⟩
  · simp only [StateT.pure, id_pure] at h
    injection h with hv _; exact absurd hv.symm hnn
  · dsimp only [seqOf] at h
    have hkept_val : ∀ x ∈ xs.filter (fun e => !isEmptyStrConst e), ValidAst (.expr .Load) x := fun x hx =>
      hxs x (List.mem_filter.mp hx).1
    have hkept_ord : OrderedConsts p lo hi ((xs.filter (fun e => !isEmptyStrConst e)).flatMap flatStrElems) :=
      OrderedConsts.of_sublist (sublist_flatMap flatStrElems List.filter_sublist) (hord xs rfl)
    have hconcat : ∀ (kept : List Ast) (res : Ast) (q1 : PS),
        (∀ x ∈ kept, ValidAst (.expr .Load) x) →
        OrderedConsts p lo hi (kept.flatMap flatStrElems) →
        (kept = [] → False) →
        (∀ a, kept = [a] → isConstant a = false) →
        concatenateStrings (.seq kept) l c el ec p = (res, q1) →
        q1.tok.err = none →
        ValidAst (.expr .Load) res ∧ locOf res = ⟨l, c, el, ec⟩ := by
      intro kept res q1 hkv hko hne hnc hcs hnoerr1
      unfold concatenateStrings at hcs
      simp only [bind, pure] at hcs
      split at hcs
      · exact False.elim (bind_pure_err hcs (raiseError0_sets_err _ _ p) hnoerr1)
      · split at hcs
        · rename_i hnf
          cases kept with
          | nil => exact False.elim (hne rfl)
          | cons first rest =>
            cases rest with
            | nil =>
              have hcf := hnc first rfl
              simp only [seqOf, List.any_cons, List.any_nil, Bool.or_false, hcf, Bool.not_false,
                Bool.not_true] at hnf
              cases hnf
            | cons second rest2 =>
              dsimp only [seqOf] at hcs
              cases hb : (first :: second :: rest2).any isBytesConst
              · simp only [hb, Bool.false_eq_true, ↓reduceIte, StateT.pure, id_pure] at hcs
                injection hcs with hres' _; subst hres'
                exact ⟨.constantExpr hl.1, rfl⟩
              · simp only [hb, ↓reduceIte, StateT.pure, id_pure] at hcs
                injection hcs with hres' _; subst hres'
                exact ⟨.constantExpr hl.1, rfl⟩
        · simp only [StateT.pure, id_pure] at hcs
          injection hcs with hres' _; subst hres'
          obtain ⟨hbv, _⟩ := buildConcatenatedStr_valid (strings := .seq kept) hkv hko
          exact ⟨.joinedTemplateStr (Or.inl rfl) hl.1 hbv, rfl⟩
    cases hk : xs.filter (fun e => !isEmptyStrConst e) with
    | nil =>
      rw [hk] at hkept_val
      simp only [hk, ↓reduceIte, StateT.bind, StateT.pure, id_bind, id_pure] at h
      injection h with hv hq; subst hv hq
      exact ⟨⟨_, _, rfl, .joinedTemplateStr (Or.inl rfl) hl.1 hkept_val⟩, LocSpanInv.of_resTokMeta hl⟩
    | cons first rest =>
      cases rest with
      | nil =>
        rw [hk] at hkept_val hkept_ord
        cases hcf : isConstant first with
        | true =>
          simp only [hk, hcf, ↓reduceIte, StateT.bind, StateT.pure, id_bind, id_pure] at h
          injection h with hv hq; subst hv hq
          exact ⟨⟨_, _, rfl, .joinedTemplateStr (Or.inl rfl) hl.1 hkept_val⟩, LocSpanInv.of_resTokMeta hl⟩
        | false =>
          simp only [hk, hcf, Bool.false_eq_true, ↓reduceIte, StateT.bind, id_bind] at h
          generalize hcs : concatenateStrings (.seq [first]) l c el ec p = r1 at h
          obtain ⟨res, q1⟩ := r1; dsimp only at h
          have hg1 : TokGrows p q1 := by
            have hs := frame_concatenateStrings (.seq [first]) l c el ec p; rw [hcs] at hs; exact hs.grows.toks
          cases res with
          | null => injection h with hv _; exact absurd hv.symm hnn
          | _ =>
            injection h with hv hq; subst hv hq
            have hres := hconcat [first] _ q1 hkept_val hkept_ord (by simp) (fun _ ha => by cases ha; exact hcf) hcs hnoerr
            exact ⟨⟨_, _, rfl, hres.1⟩, LocSpanInv.of_resTokMeta (by rw [hres.2]; exact hl.mono_grows hg1)⟩
      | cons second rest2 =>
        rw [hk] at hkept_val hkept_ord
        simp only [hk, Bool.false_eq_true, ↓reduceIte, StateT.bind, id_bind] at h
        generalize hcs : concatenateStrings (.seq (first :: second :: rest2)) l c el ec p = r1 at h
        obtain ⟨res, q1⟩ := r1; dsimp only at h
        have hg1 : TokGrows p q1 := by
          have hs := frame_concatenateStrings (.seq (first :: second :: rest2)) l c el ec p; rw [hcs] at hs; exact hs.grows.toks
        cases res with
        | null => injection h with hv _; exact absurd hv.symm hnn
        | _ =>
          injection h with hv hq; subst hv hq
          have hres := hconcat (first :: second :: rest2) _ q1 hkept_val hkept_ord (by simp) (fun _ ha => by cases ha) hcs hnoerr
          exact ⟨⟨_, _, rfl, hres.1⟩, LocSpanInv.of_resTokMeta (by rw [hres.2]; exact hl.mono_grows hg1)⟩

private theorem mkAt_fv (e c s : Ast) (l : Loc) :
    mkAt .FormattedValue [e, c, s] l = .node .FormattedValue [e, c, s] (some l) := by
  have hc : Ctor.fields .FormattedValue =
      [fld "value" .expr_ .one, fld "conversion" .int .one, fld "format_spec" .expr_ .opt] := rfl
  unfold mkAt mkAst; rw [hc]
  dsimp only [fld, locArgs, List.length, List.cons_append, List.nil_append, List.drop]
  rw [normFields_cons_one, normFields_cons_one, normFields_cons_opt]; rfl

private theorem mkAt_interp (e es c s : Ast) (l : Loc) :
    mkAt .Interpolation [e, es, c, s] l = .node .Interpolation [e, es, c, s] (some l) := by
  have hc : Ctor.fields .Interpolation =
      [fld "value" .expr_ .one, fld "str" .constant .one, fld "conversion" .int .one, fld "format_spec" .expr_ .opt] := rfl
  unfold mkAt mkAst; rw [hc]
  dsimp only [fld, locArgs, List.length, List.cons_append, List.nil_append, List.drop]
  rw [normFields_cons_one, normFields_cons_one, normFields_cons_one, normFields_cons_opt]; rfl

private theorem debug_branches_valid {p : PS} (hg : GoodTokens p) {lo hi : Nat}
    {ex : Extra} {env : Array Ast} (hdbg : DebugFmtItems p lo hi ex env)
    (hdbg_nn : env.getD 2 .null ≠ .null)
    (hconv : ValSat (.opt .resTokMeta) (env.getD 3 .null))
    (hfmt : ValSat (.opt .resTokMeta) (env.getD 4 .null)) :
    let (dline, dcol, _) := debugInfo (env.getD 3 .null) (env.getD 4 .null) (env.getD 5 .null) ex.endLine ex.endCol
    LocInSpan p lo hi ⟨ex.startLine, ex.startCol + 1, dline, dcol - 1⟩ ∧
    LocValid ⟨ex.startLine, ex.startCol, dline, dcol⟩ := by
  obtain ⟨hhi_sz, hfn⟩ := hdbg
  obtain ⟨i1, i2, j, hlo1, h12, h2j, hjhi, hsl, hsc, hel, hec, hs1, hs2, hnwj, hcl, hc3, hc4⟩ := hfn hdbg_nn
  have hdl := debug_locs_valid hg hlo1 h12 (by omega) hhi_sz hs1 hs2
  rw [hsl, hsc, hel, hec]
  rcases hconv with hc_null | ⟨ec, mc, hc_eq, _⟩
  · rw [hc_null]
    rcases hfmt with hf_null | ⟨ef, mf, hf_eq, _⟩
    · rw [hf_null]; unfold debugInfo; dsimp only
      exact hdl.1 h2j hjhi hnwj
    · rw [hf_eq]; unfold debugInfo; dsimp only [recField, rec_, List.getD]
      obtain ⟨lo4, hi4, h2lo4, hhi4, hlf⟩ := hc4 ef mf hf_eq
      have hres := hdl.2.1 h2lo4 hhi4 hlf
      simpa using hres
  · rw [hc_eq]; unfold debugInfo; dsimp only [recField, rec_, List.getD]
    obtain ⟨lo3, hi3, h2lo3, hhi3, hlc⟩ := hc3 ec mc hc_eq
    exact hdl.2.2 h2lo3 hhi3 hlc

theorem formattedValue_valid {p : PS} (hg : GoodTokens p) {lo hi : Nat} {ex : Extra} {env : Array Ast}
    (hex : LocInSpan p lo hi ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩)
    (hdbg : DebugFmtItems p lo hi ex env)
    (he : ValSat .exprLoad (env.getD 1 .null))
    (hconv : ValSat (.opt .resTokMeta) (env.getD 3 .null))
    (hfmt : ValSat (.opt .resTokMeta) (env.getD 4 .null)) :
    let res := formattedValue (env.getD 1 .null) (env.getD 2 .null) (env.getD 3 .null)
      (env.getD 4 .null) (env.getD 5 .null) ex.startLine ex.startCol ex.endLine ex.endCol
    ValSat .exprLoad res ∧ LocSpanInv p lo hi res := by
  have hfmt_spec : recField (env.getD 4 .null) 0 ≠ .null →
      ValidAst (.expr .Load) (recField (env.getD 4 .null) 0) := by
    rcases hfmt with hnull | ⟨ef, mf, hfeq, hef⟩
    · rw [hnull]; intro h; exact absurd rfl h
    · rw [hfeq]; intro _; exact hef
  unfold formattedValue
  dsimp only
  cases h2 : env.getD 2 .null with
  | null =>
    dsimp only
    rw [mkAt_fv]
    exact ⟨.formattedValueExpr hex.1 he hfmt_spec,
      LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
  | _ =>
    dsimp only
    have hnn : env.getD 2 .null ≠ .null := by rw [h2]; simp
    have hdb := debug_branches_valid hg hdbg hnn hconv hfmt
    generalize hdi : debugInfo (env.getD 3 .null) (env.getD 4 .null) (env.getD 5 .null) ex.endLine ex.endCol = di at hdb ⊢
    obtain ⟨dline, dcol, mdata⟩ := di; dsimp only at hdb ⊢
    refine ⟨.joinedTemplateStr (Or.inl rfl) hdb.2 (fun y hy => ?_), LocSpanInv.of_joinedStr ?_⟩
    · rcases List.mem_cons.mp hy with rfl | hy'
      · rw [mkAt_const]; exact .constantExpr hdb.1.1
      · rcases List.mem_cons.mp hy' with rfl | hy''
        · rw [mkAt_fv]; exact .formattedValueExpr hex.1 he hfmt_spec
        · cases hy''
    · rw [mkAt_const, mkAt_fv]
      exact OrderedConsts.of_debug_pair hdb.1 rfl

theorem interpolation_valid {p : PS} (hg : GoodTokens p) {lo hi : Nat} {ex : Extra} {env : Array Ast}
    (hex : LocInSpan p lo hi ⟨ex.startLine, ex.startCol, ex.endLine, ex.endCol⟩)
    (hdbg : DebugFmtItems p lo hi ex env)
    (he : ValSat .exprLoad (env.getD 1 .null))
    (hconv : ValSat (.opt .resTokMeta) (env.getD 3 .null))
    (hfmt : ValSat (.opt .resTokMeta) (env.getD 4 .null)) :
    let res := interpolation (env.getD 1 .null) (env.getD 2 .null) (env.getD 3 .null)
      (env.getD 4 .null) (env.getD 5 .null) ex.startLine ex.startCol ex.endLine ex.endCol
    ValSat .exprLoad res ∧ LocSpanInv p lo hi res := by
  have hfmt_spec : recField (env.getD 4 .null) 0 ≠ .null →
      ValidAst (.expr .Load) (recField (env.getD 4 .null) 0) := by
    rcases hfmt with hnull | ⟨ef, mf, hfeq, hef⟩
    · rw [hnull]; intro h; exact absurd rfl h
    · rw [hfeq]; intro _; exact hef
  unfold interpolation
  dsimp only
  cases h2 : env.getD 2 .null with
  | null =>
    dsimp only
    rw [mkAt_interp]
    exact ⟨.interpolationExpr hex.1 he hfmt_spec,
      LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)⟩
  | _ =>
    dsimp only
    have hnn : env.getD 2 .null ≠ .null := by rw [h2]; simp
    have hdb := debug_branches_valid hg hdbg hnn hconv hfmt
    generalize hdi : debugInfo (env.getD 3 .null) (env.getD 4 .null) (env.getD 5 .null) ex.endLine ex.endCol = di at hdb ⊢
    obtain ⟨dline, dcol, mdata⟩ := di; dsimp only at hdb ⊢
    refine ⟨.joinedTemplateStr (Or.inl rfl) hdb.2 (fun y hy => ?_), LocSpanInv.of_joinedStr ?_⟩
    · rcases List.mem_cons.mp hy with rfl | hy'
      · rw [mkAt_const]; exact .constantExpr hdb.1.1
      · rcases List.mem_cons.mp hy' with rfl | hy''
        · rw [mkAt_interp]; exact .interpolationExpr hex.1 he hfmt_spec
        · cases hy''
    · rw [mkAt_const, mkAt_interp]
      exact OrderedConsts.of_debug_pair hdb.1 rfl

end PyLean.PyGrammar.Peg
