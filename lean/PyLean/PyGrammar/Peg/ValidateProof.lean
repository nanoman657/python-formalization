import PyLean.PyGrammar.Peg.ValidateInv
import PyLean.PyGrammar.Peg.Props

set_option maxHeartbeats 4000000
set_option maxRecDepth 2048
set_option linter.constructorNameAsVariable false

/-!
Main mutual validity induction (`valid_all`) and top-level proof of `ParserOutputValidates`
(`pygrammar-peg-parser-output-validates`).
-/

namespace PyLean.PyGrammar.Peg

open Lexer Check

private theorem id_pure {α : Type} (a : α) : (pure a : Id α) = a := rfl
private theorem id_bind {α β : Type} (a : Id α) (f : α → Id β) : (a >>= f : Id β) = f a := rfl

/-! ### Part 1: `ValidResult`, `MemoValid`, `ValidState`, `StartOk`, `LoopAccValid` -/

/-- What a reachable rule `id` returning `v` over `[lo, hi)` guarantees at the final state `q_end`. -/
def ValidResult (q_end : PS) (id lo hi : Nat) (v : Ast) : Prop :=
  v = .null ∨
    (lo ≤ hi ∧ hi ≤ q_end.fill ∧
     ValSat (ruleSort id) v ∧
     LocSpanInv q_end lo hi v ∧
     (isLoopRule id = true → OrderedSeqInv q_end lo hi v))

/-- Every memo entry for a reachable rule records a `ValidResult` at `q_end`. -/
def MemoValid (q_end p : PS) : Prop :=
  ∀ i id node m, (1000 + id, node, m) ∈ p.memo.getD i [] →
    isReachable id = true → ValidResult q_end id i m node

theorem memoValid_of_step {q_end p q : PS} (hs : Step p q) (hm : MemoValid q_end p) :
    MemoValid q_end q := by
  intro i id node m hmem hr
  rw [hs.memo i] at hmem
  exact hm i id node m hmem hr

theorem memoValid_insert {q_end p : PS} {mark id : Nat} {v : Ast}
    (hm : MemoValid q_end p)
    (hv : isReachable id = true → ValidResult q_end id mark p.mark v) :
    MemoValid q_end (insertMemo mark (1000 + id) v p).2 := by
  intro i id' node m hx hr
  have hx' : (1000 + id', node, m) ∈ (p.memo.modify mark fun l => (1000 + id, v, p.mark) :: l).getD i [] := hx
  rcases mem_modify _ _ _ _ _ hx' with h1 | ⟨h1, h2⟩
  · exact hm i id' node m h1 hr
  · rcases List.mem_cons.mp h2 with h3 | h3
    · simp only [Prod.mk.injEq] at h3
      obtain ⟨h4, h5, h6⟩ := h3
      subst h1 h5 h6
      have hid : id' = id := by omega
      subst hid
      exact hv hr
    · rw [h1]; exact hm mark id' node m h3 hr

theorem memoValid_update {q_end p : PS} {mark id : Nat} {v : Ast}
    (hm : MemoValid q_end p)
    (hv : isReachable id = true → ValidResult q_end id mark p.mark v) :
    MemoValid q_end (updateMemo mark (1000 + id) v p).2 := by
  intro i id' node m hx hr
  have hx' : (1000 + id', node, m) ∈ (p.memo.modify mark fun l =>
      if l.any (fun m => m.1 == 1000 + id) then
        l.map fun m => if m.1 == 1000 + id then (1000 + id, v, p.mark) else m
      else (1000 + id, v, p.mark) :: l).getD i [] := hx
  have hnew : (1000 + id', node, m) = (1000 + id, v, p.mark) → ValidResult q_end id' mark m node := by
    intro e
    simp only [Prod.mk.injEq] at e
    obtain ⟨h4, h5, h6⟩ := e
    subst h5 h6
    have hid : id' = id := by omega
    subst hid
    exact hv hr
  rcases mem_modify _ _ _ _ _ hx' with h1 | ⟨h1, h2⟩
  · exact hm i id' node m h1 hr
  · rw [h1]
    split at h2
    · obtain ⟨y, hy, hxy⟩ := List.mem_map.mp h2
      split at hxy
      · exact hnew hxy.symm
      · rw [hxy] at hy; exact hm mark id' node m hy hr
    · rcases List.mem_cons.mp h2 with h3 | h3
      · exact hnew h3
      · exact hm mark id' node m h3 hr

/-- Combined validity state carried into every mutual induction step. -/
structure ValidState (q_end p : PS) : Prop where
  run : RunState p
  inv : Inv q_end.tokenAt p
  mv : MemoValid q_end p

theorem ValidState.ofStepInv {q_end p q : PS} (hs : Step p q) (hi : InvStep p q)
    (h : ValidState q_end p) : ValidState q_end q :=
  ⟨(RunInv.ofStepInv hs hi).state h.run, Inv.ofStep hs h.inv, memoValid_of_step hs h.mv⟩

theorem ValidState.setMark {q_end p : PS} (h : ValidState q_end p) {m : Nat} (hm : m ≤ p.fill) :
    ValidState q_end { p with mark := m } :=
  ⟨⟨tokStreamInv_setMark h.run.inv hm, h.run.mb, h.run.cir, h.run.nfkc⟩,
   ⟨hm, h.inv.memo⟩, h.mv⟩

/-- Start location recorded by `ruleStart` when `r.extra = true`. -/
def StartOk (q_end : PS) (r : Rule) (lo : Nat) (st : Int × Int) : Prop :=
  r.extra = true → lo < q_end.fill ∧ st = ((q_end.tokenAt lo).lineno, (q_end.tokenAt lo).colOffset)

/-- Accumulator invariant for `runLoop` (elements stored in reverse order). -/
def LoopAccValid (q_end : PS) (e : PegSort) (lo hi : Nat) (acc : List Ast) : Prop :=
  (∀ x ∈ acc, ValSat e x) ∧ OrderedConsts q_end lo hi (acc.reverse.flatMap flatStrElems)

theorem Agree.of_tokGrows {p q_end : PS} (hg : TokGrows p q_end) : Agree q_end.tokenAt p :=
  fun i hi => (hg.same i hi).symm

/-! ### Part 2: `altResult`, `r82`, `DebugFmtItems`, and `ExtraOk` helpers -/

theorem altResult_some_action {a : Alt} {act : AE} {g : Bool} {env : Array Ast} {st : Int × Int}
    {p q : PS} {v : Ast}
    (hact : a.action = some act)
    (halt : altResult a g env st p = (some v, q)) :
    let ex : Extra :=
      if a.extra then
        let t := lastNonWhitespaceToken p
        { startLine := st.1, startCol := st.2, endLine := t.endLineno, endCol := t.endColOffset }
      else {}
    evalA env ex act p = (v, q) := by
  unfold altResult at halt
  rw [hact] at halt
  dsimp only at halt ⊢
  by_cases hex : a.extra = true
  · simp only [hex, ↓reduceIte, bind, StateT.bind, id_bind, get, getThe, MonadStateOf.get, StateT.get,
      modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, pure, StateT.pure, id_pure] at halt ⊢
    let ex1 : Extra := ⟨st.1, st.2, (lastNonWhitespaceToken p).endLineno, (lastNonWhitespaceToken p).endColOffset⟩
    generalize hev : evalA env ex1 act p = r at halt ⊢
    obtain ⟨rv, rs⟩ := r; dsimp only at halt
    by_cases hbad : ((!nonNull rv || rs.errorIndicator) && rs.errOccurred) = true
    · simp only [hbad, ↓reduceIte] at halt; cases halt
    · simp only [hbad, Bool.false_eq_true, ↓reduceIte] at halt
      injection halt with h1 h2; injection h1 with h1'; subst h1' h2; rfl
  · simp only [hex, Bool.false_eq_true, ↓reduceIte, bind, StateT.bind, id_bind, get, getThe, MonadStateOf.get,
      StateT.get, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, pure, StateT.pure, id_pure] at halt ⊢
    let ex0 : Extra := {}
    generalize hev : evalA env ex0 act p = r at halt ⊢
    obtain ⟨rv, rs⟩ := r; dsimp only at halt
    by_cases hbad : ((!nonNull rv || rs.errorIndicator) && rs.errOccurred) = true
    · simp only [hbad, ↓reduceIte] at halt; cases halt
    · simp only [hbad, Bool.false_eq_true, ↓reduceIte] at halt
      injection halt with h1 h2; injection h1 with h1'; subst h1' h2; rfl

theorem altResult_none_action {a : Alt} {g : Bool} {env : Array Ast} {st : Int × Int}
    {p q : PS} {v : Ast}
    (hact : a.action = none)
    (halt : altResult a g env st p = (some v, q)) :
    q = p ∧
    v = if a.nvars > 1 then
          if g then .seq (env.getD 0 .null :: seqOf (env.getD 1 .null))
          else rec_ .PDummy []
        else env.getD 0 .null := by
  unfold altResult at halt
  rw [hact] at halt
  dsimp only at halt
  split at halt
  · split at halt
    · injection halt with h1 h2; injection h1 with h1'; subst h1' h2
      rename_i hgt hg; simp [hgt, hg]
    · injection halt with h1 h2; injection h1 with h1'; subst h1' h2
      rename_i hgt hg; simp [hgt, hg]
  · injection halt with h1 h2; injection h1 with h1'; subst h1' h2
    rename_i hgt; simp [hgt]

private theorem isR82Alt_spec {a : Alt} (h : isR82Alt a = true) :
    a.extra = false ∧
    a.items = [.look false (.softKw [95]), .call .name, .look false (.rule 320)] ∧
    a.action = some (.call .set_expr_context [.var 0, .ctor .Store]) := by
  cases a with
  | mk items action nvars gather extra =>
    unfold isR82Alt at h
    simp only [Bool.and_eq_true, Bool.not_eq_true'] at h
    obtain ⟨h1, h2⟩ := h
    split at h2
    · exact ⟨h1, rfl, rfl⟩
    · cases h2

private theorem isDebugFmtAlt_spec {r : Rule} {a : Alt} (h : isDebugFmtAlt r a = true) :
    r.extra = true ∧ a.extra = true ∧
    ∃ r4, a.items = [.call (.tok 25), .call (.rule 12), .opt (.tok 22), .opt (.rule 162), .opt (.rule r4), .call (.tok 26)] := by
  cases a with
  | mk items action nvars gather extra =>
    unfold isDebugFmtAlt at h
    simp only [Bool.and_eq_true] at h
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    split at h3
    · exact ⟨h1, h2, _, rfl⟩
    · cases h3

theorem r82_alt_valid {q_end p q_items q_act : PS} {f : Nat} {a : Alt} {g : Bool}
    {env : Array Ast} {cut : Bool} {st : Int × Int} {v : Ast}
    (hgood : GoodTokens q_end)
    (hr82 : isR82Alt a = true)
    (hrun : runItems f a.items #[] false p = ((some env, cut), q_items))
    (hrp : RunState p)
    (halt : altResult a g env st q_items = (some v, q_act))
    (hg_act : TokGrows q_act q_end)
    (hei_act : q_act.errorIndicator = false) :
    p.mark ≤ q_act.mark ∧ q_act.mark ≤ q_end.fill ∧
    ValSat .captureName v ∧ LocSpanInv q_end p.mark q_act.mark v := by
  obtain ⟨hnoex, hit, hact⟩ := isR82Alt_spec hr82
  rw [hit] at hrun
  have hs_alt := frame_altResult a g env st q_items
  rw [halt] at hs_alt; dsimp only at hs_alt
  have hg_it : TokGrows q_items q_end := hs_alt.grows.toks.trans hg_act
  have hei_it : q_items.errorIndicator = false := hs_alt.grows.err_false hei_act
  cases f with
  | zero => simp only [runItems] at hrun; cases hrun
  | succ f1 =>
    simp only [runItems] at hrun
    cases f1 with
    | zero =>
      simp only [runCall, outOfFuel, nonNull, runItems] at hrun
      cases hrun
    | succ f2 =>
      simp only [runCall] at hrun
      generalize hsk : expectSoftKeyword [95] p = rsk at hrun
      obtain ⟨vsk, ssk⟩ := rsk; dsimp only at hrun
      by_cases hcond0 : (nonNull vsk == false) = true
      · simp only [hcond0, ↓reduceIte] at hrun
        have hvsk_null : vsk = .null := by
          cases vsk <;> simp [nonNull] at hcond0 ⊢
        let p1 : PS := { ssk with mark := p.mark }
        have hssk_eq : ssk = (expectSoftKeyword [95] p).2 := by rw [hsk]
        have hri_sk : RunInv p ssk := by rw [hssk_eq]; exact runInv_expectSoftKeyword [95] p
        have hg_sk : Grows p ssk := by
          rw [hssk_eq]; exact (spec_softKw q_end.tokenAt [95] p).grows
        have hri1 : RunInv p p1 :=
          hri_sk.setMark p.mark fun hst => Nat.le_trans hst.inv.2.1 hg_sk.toks.le
        have hrp1 : RunState p1 := hri1.state hrp
        change runItems (f2 + 1) [.call .name, .look false (.rule 320)] #[] false p1 = ((some env, cut), q_items) at hrun
        simp only [runItems] at hrun
        cases f2 with
        | zero =>
          simp only [runCall, outOfFuel, nonNull, runItems] at hrun
          cases hrun
        | succ f3 =>
          simp only [runCall] at hrun
          generalize hnm : nameToken p1 = rnm at hrun
          obtain ⟨vnm, snm⟩ := rnm; dsimp only at hrun
          by_cases hnn : nonNull vnm = true
          · simp only [hnn, ↓reduceIte] at hrun
            have hvn_ne : vnm ≠ .null := by intro h; rw [h] at hnn; cases hnn
            have hsound3 := (sound_all (f3 + 1)).2.1 q_end.tokenAt
              [.look false (.rule 320)] (#[].push vnm) false snm
            rw [hrun] at hsound3; dsimp only at hsound3
            have hg_nm : TokGrows snm q_end := hsound3.grows.toks.trans hg_it
            have hei_nm : snm.errorIndicator = false := hsound3.grows.err_false hei_it
            have h34 : env = (#[].push vnm) ∧ q_items.mark = snm.mark := by
              simp only [runItems] at hrun
              split at hrun
              · cases f3 with
                | zero => simp only [runItems] at hrun; cases hrun
                | succ f4 =>
                  simp only [runItems] at hrun
                  injection hrun with h1 h2
                  injection h1 with h1' _; injection h1' with hev
                  subst h2; exact ⟨hev.symm, rfl⟩
              · cases hrun
            obtain ⟨henv_eq, hmk_eq⟩ := h34
            have hnt := nameToken_valid hgood hrp1.inv.2.1 hrp1.nfkc
              (by rw [hnm]; exact hg_nm) (by rw [hnm]; exact hei_nm)
            rw [hnm] at hnt; dsimp only at hnt
            rcases hnt with ⟨hbad, _⟩ | ⟨hsnm_mk, hlt_end, hty_nm, hvnm_eq, hsat_nm, hloc_nm⟩
            · exact absurd hbad hvn_ne
            have hsnm_eq : snm = (nameToken p1).2 := by rw [hnm]
            have hg_nm_step : Grows p1 snm := by
              rw [hsnm_eq]; exact (spec_name q_end.tokenAt p1).grows
            have hei_p1 : p1.errorIndicator = false := hg_nm_step.err_false hei_nm
            have hei_ssk : ssk.errorIndicator = false := hei_p1
            have hg_ssk_p1 : TokGrows ssk p1 := ⟨Nat.le_refl _, fun _ _ => rfl⟩
            have hg_ssk_end : TokGrows ssk q_end :=
              hg_ssk_p1.trans (hg_nm_step.toks.trans hg_nm)
            have hbytes_ne : (q_end.tokenAt p.mark).bytes ≠ [95] := by
              intro hbytes
              unfold expectSoftKeyword at hsk; dsimp only at hsk
              have hs_en := frame_ensureToken p
              cases he_en : (ensureToken p).1 with
              | false =>
                simp only [he_en, Bool.not_false, ↓reduceIte] at hsk
                injection hsk with _ hssk_eq2
                have hei_bad := ensureToken_ei p he_en
                rw [hssk_eq2] at hei_bad; rw [hei_bad] at hei_ssk; cases hei_ssk
              | true =>
                simp only [he_en, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hsk
                have hlt_en := ensureToken_true_lt hrp.inv.2.1 he_en
                have hmk_en := hs_en.mark
                have hsame_en : (ensureToken p).2.tokenAt (ensureToken p).2.mark = q_end.tokenAt p.mark := by
                  have hg_en_ssk : TokGrows (ensureToken p).2 ssk := by
                    by_cases h1 : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).type != TokKind.NAME.num) = true
                    · simp only [h1, ↓reduceIte] at hsk; injection hsk with _ h2; subst h2; exact TokGrows.refl _
                    · simp only [h1, Bool.false_eq_true, ↓reduceIte] at hsk
                      by_cases h2 : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).bytes != [95]) = true
                      · simp only [h2, ↓reduceIte] at hsk; injection hsk with _ h3; subst h3; exact TokGrows.refl _
                      · simp only [h2, Bool.false_eq_true, ↓reduceIte] at hsk
                        have hssk2 : ssk = (nameToken (ensureToken p).2).2 := by rw [hsk]
                        rw [hssk2]; exact (spec_name q_end.tokenAt _).grows.toks
                  have h1 := (hg_en_ssk.trans hg_ssk_end).same p.mark (by rw [← hmk_en]; exact hlt_en)
                  rw [hmk_en]; exact h1.symm
                have ht_ty : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).type != TokKind.NAME.num) = false := by
                  rw [hsame_en, hty_nm]; decide
                have ht_by : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).bytes != [95]) = false := by
                  rw [hsame_en, hbytes]; decide
                simp only [ht_ty, ht_by, Bool.false_eq_true, ↓reduceIte] at hsk
                rw [nameToken_eq] at hsk
                have htok_eq : expectToken TokKind.NAME.num (ensureToken p).2 =
                    (.tok ((ensureToken p).2.tokenAt (ensureToken p).2.mark),
                     { (ensureToken p).2 with mark := (ensureToken p).2.mark + 1 }) := by
                  rw [expectToken_eq]
                  have hen2 : ensureToken (ensureToken p).2 = (true, (ensureToken p).2) := by
                    rw [ensureToken_eq]
                    have hne : ((ensureToken p).2.mark == (ensureToken p).2.fill) = false := by
                      simp only [beq_eq_false_iff_ne]; exact Nat.ne_of_lt hlt_en
                    simp only [hne, Bool.false_eq_true, ↓reduceIte]
                  rw [hen2]; dsimp only [↓reduceIte, takeToken]
                  simp only [ht_ty, Bool.false_eq_true, ↓reduceIte]
                rw [htok_eq] at hsk; dsimp only at hsk
                have hei_bad := nameFromToken_ei _ _ (by rw [hsk]; exact hvsk_null)
                rw [hsk] at hei_bad; rw [hei_bad] at hei_ssk; cases hei_ssk
            have hdec_ne : utf8Decode (q_end.tokenAt p.mark).bytes ≠ [95] :=
              fun h => hbytes_ne (utf8Decode_eq_underscore h)
            have heval := altResult_some_action hact halt
            simp only [hnoex, Bool.false_eq_true, ↓reduceIte] at heval
            simp only [evalA, evalA.evalList, bind, StateT.bind, pure, StateT.pure,
              callHelper, henv_eq, Array.getD, Array.size_push, Array.size_empty,
              Nat.zero_lt_one, ↓reduceDIte, Array.getElem_push_eq,
              List.getD, List.getElem?_cons_zero, List.getElem?_cons_succ,
              Option.getD_some, hvnm_eq] at heval
            injection heval with hv_eq hq_eq
            subst hv_eq hq_eq
            have hmark_act : q_items.mark = p.mark + 1 := by
              rw [hmk_eq, hsnm_mk]
            have hnw : isNonWs (q_end.tokenAt p.mark).type = true := by
              rw [hty_nm]; decide
            have hloc : LocInSpan q_end p.mark q_items.mark (tokLoc (q_end.tokenAt p.mark)) :=
              LocInSpan.of_tok hgood (Nat.le_refl _) (by rw [hmark_act]; omega) hlt_end hnw
            obtain ⟨_, _, hv_n_eq, _, hvid⟩ := hsat_nm
            rw [hvnm_eq] at hv_n_eq
            injection hv_n_eq with _ hfs_eq
            injection hfs_eq with hid_eq _
            refine ⟨by omega, by omega, ?_, ?_⟩
            · exact ⟨.ident (utf8Decode (q_end.tokenAt p.mark).bytes),
                tokLoc (q_end.tokenAt p.mark), rfl, hloc.1,
                by rw [hid_eq]; exact hvid, fun h => hdec_ne (by injection h)⟩
            · exact LocSpanInv.of_name hloc
          · simp only [hnn, Bool.false_eq_true, ↓reduceIte] at hrun; cases hrun
      · simp only [hcond0, Bool.false_eq_true, ↓reduceIte] at hrun; cases hrun

theorem lastNonWhitespaceToken_of_nonWs {p : PS} {m : Nat}
    (hm : p.mark = m + 1) (hnw : isNonWs (p.tokenAt m).type = true) :
    lastNonWhitespaceToken p = p.tokenAt m := by
  unfold lastNonWhitespaceToken
  rw [hm]
  unfold lastNonWhitespaceToken.go
  unfold isNonWs at hnw
  simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, decide_eq_true_eq] at hnw
  have hc : ((p.tokenAt m).type != TokKind.ENDMARKER.num &&
      (decide ((p.tokenAt m).type < TokKind.NEWLINE.num) ||
       decide ((p.tokenAt m).type > TokKind.DEDENT.num))) = true := by
    simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne, decide_eq_true_eq]
    refine ⟨hnw.1, ?_⟩
    rcases hnw.2 with h | h
    · left; omega
    · right; omega
  simp only [hc, ↓reduceIte]

/-! ### Part 3: Mutual validity predicates & `evalAlt_valid` -/

def VCall (q_end : PS) (f : Nat) : Prop :=
  ∀ c p, callReachable c = true → ValidState q_end p →
    TokGrows (runCall f c p).2 q_end → (runCall f c p).2.errorIndicator = false → (runCall f c p).2.tok.err = none →
    MemoValid q_end (runCall f c p).2 ∧
    ((runCall f c p).1 = .null ∨
      (p.mark ≤ (runCall f c p).2.mark ∧ ValSat (callSort c).1 (runCall f c p).1 ∧
       LocSpanInv q_end p.mark (runCall f c p).2.mark (runCall f c p).1 ∧
       ((callSort c).2 = true → OrderedSeqInv q_end p.mark (runCall f c p).2.mark (runCall f c p).1)))

def VItems (q_end : PS) (f : Nat) : Prop :=
  ∀ items env cut p lo sorts ords,
    itemsReachable items = true → ValidState q_end p →
    lo ≤ p.mark → ords.length = env.size →
    EnvSpans q_end lo p.mark env sorts ords →
    TokGrows (runItems f items env cut p).2 q_end →
    (runItems f items env cut p).2.errorIndicator = false →
    (runItems f items env cut p).2.tok.err = none →
    MemoValid q_end (runItems f items env cut p).2 ∧
    ∀ env', (runItems f items env cut p).1.1 = some env' →
      p.mark ≤ (runItems f items env cut p).2.mark ∧
      EnvSpans q_end lo (runItems f items env cut p).2.mark env'
        (sorts ++ (itemsEnv items).1) (ords ++ (itemsEnv items).2.1)

def VAlts (q_end : PS) (f : Nat) : Prop :=
  ∀ id alts mark st p,
    isReachable id = true →
    ((ruleOf id).kind = .normal ∨ (ruleOf id).kind = .gather) →
    p.mark = mark →
    (∀ a ∈ alts, a ∈ (ruleOf id).alts) →
    StartOk q_end (ruleOf id) mark st →
    ValidState q_end p →
    TokGrows (runAlts f alts ((ruleOf id).kind == .gather) mark st p).2 q_end →
    (runAlts f alts ((ruleOf id).kind == .gather) mark st p).2.errorIndicator = false →
    (runAlts f alts ((ruleOf id).kind == .gather) mark st p).2.tok.err = none →
    MemoValid q_end (runAlts f alts ((ruleOf id).kind == .gather) mark st p).2 ∧
    ∀ v, (runAlts f alts ((ruleOf id).kind == .gather) mark st p).1 = some v →
      ValidResult q_end id mark (runAlts f alts ((ruleOf id).kind == .gather) mark st p).2.mark v

def VLoop (q_end : PS) (f : Nat) : Prop :=
  ∀ id lo mark st acc p e,
    isReachable id = true →
    (((ruleOf id).kind = .loop0 ∧ ruleSort id = .seq e) ∨
     ((ruleOf id).kind = .loop1 ∧ ruleSort id = .neSeq e)) →
    p.mark = mark → lo ≤ mark →
    StartOk q_end (ruleOf id) mark st →
    LoopAccValid q_end e lo mark acc →
    ValidState q_end p →
    TokGrows (runLoop f ((ruleOf id).alts.headD default) mark st acc p).2 q_end →
    (runLoop f ((ruleOf id).alts.headD default) mark st acc p).2.errorIndicator = false →
    (runLoop f ((ruleOf id).alts.headD default) mark st acc p).2.tok.err = none →
    MemoValid q_end (runLoop f ((ruleOf id).alts.headD default) mark st acc p).2 ∧
    ((runLoop f ((ruleOf id).alts.headD default) mark st acc p).1.2.2.2 = true →
      mark ≤ (runLoop f ((ruleOf id).alts.headD default) mark st acc p).1.2.1 ∧
      (runLoop f ((ruleOf id).alts.headD default) mark st acc p).1.2.1 ≤
        (runLoop f ((ruleOf id).alts.headD default) mark st acc p).2.fill ∧
      LoopAccValid q_end e lo
        (runLoop f ((ruleOf id).alts.headD default) mark st acc p).1.2.1
        (runLoop f ((ruleOf id).alts.headD default) mark st acc p).1.1)

def VBody (q_end : PS) (f : Nat) : Prop :=
  ∀ id p, isReachable id = true → ValidState q_end p →
    TokGrows (ruleBody f id (ruleOf id) p).2 q_end →
    (ruleBody f id (ruleOf id) p).2.errorIndicator = false →
    (ruleBody f id (ruleOf id) p).2.tok.err = none →
    MemoValid q_end (ruleBody f id (ruleOf id) p).2 ∧
    ValidResult q_end id p.mark (ruleBody f id (ruleOf id) p).2.mark (ruleBody f id (ruleOf id) p).1

def VGrow (q_end : PS) (f : Nat) : Prop :=
  ∀ id mark resmark res p,
    isReachable id = true → p.mark = resmark → mark ≤ p.fill →
    RuleEnd q_end.tokenAt id mark resmark res →
    ValidResult q_end id mark resmark res →
    ValidState q_end p →
    TokGrows (growSeed f id (ruleOf id) mark resmark res p).2 q_end →
    (growSeed f id (ruleOf id) mark resmark res p).2.errorIndicator = false →
    (growSeed f id (ruleOf id) mark resmark res p).2.tok.err = none →
    MemoValid q_end (growSeed f id (ruleOf id) mark resmark res p).2 ∧
    ValidResult q_end id mark
      (growSeed f id (ruleOf id) mark resmark res p).2.mark
      (growSeed f id (ruleOf id) mark resmark res p).1

def VRule (q_end : PS) (f : Nat) : Prop :=
  ∀ id p, isReachable id = true → ValidState q_end p →
    TokGrows (callRule f id p).2 q_end →
    (callRule f id p).2.errorIndicator = false →
    (callRule f id p).2.tok.err = none →
    MemoValid q_end (callRule f id p).2 ∧
    ValidResult q_end id p.mark (callRule f id p).2.mark (callRule f id p).1

theorem debugFmt_of_runItems {q_end p q : PS} {f : Nat} {r : Rule} {a : Alt}
    {env : Array Ast} {cut : Bool} {st : Int × Int}
    (hgood : GoodTokens q_end)
    (hdbg : isDebugFmtAlt r a = true)
    (hst : StartOk q_end r p.mark st)
    (hreach : itemsReachable a.items = true)
    (hvp : ValidState q_end p)
    (hrun : runItems f a.items #[] false p = ((some env, cut), q))
    (hvi : ∀ f' ≤ f, VItems q_end f')
    (hg_q : TokGrows q q_end) (hei_q : q.errorIndicator = false) (herr_q : q.tok.err = none) :
    DebugFmtItems q p.mark q.mark
      { startLine := st.1, startCol := st.2,
        endLine := (lastNonWhitespaceToken q).endLineno,
        endCol := (lastNonWhitespaceToken q).endColOffset } env := by
  obtain ⟨hrex, haex, r4, hit⟩ := isDebugFmtAlt_spec hdbg
  obtain ⟨hlt_start, hst_eq⟩ := hst hrex
  rw [hit] at hreach hrun
  have hq_le : q.mark ≤ q.tokens.size := by
    have hrq := ((runInv_all f).2.1
      [.call (.tok 25), .call (.rule 12), .opt (.tok 22), .opt (.rule 162), .opt (.rule r4), .call (.tok 26)]
      #[] false p).state hvp.run
    rw [hrun] at hrq; exact hrq.inv.2.1
  refine ⟨hq_le, fun hne2 => ?_⟩
  cases f with | zero => simp only [runItems] at hrun; cases hrun | succ f1 =>
  simp only [runItems] at hrun
  cases f1 with | zero => simp only [runCall, outOfFuel, nonNull, runItems] at hrun; cases hrun | succ f2 =>
  simp only [runCall] at hrun
  generalize ht0 : expectToken 25 p = r0 at hrun
  obtain ⟨v0, p1⟩ := r0; dsimp only at hrun
  by_cases hnn0 : nonNull v0 = true
  · simp only [hnn0, ↓reduceIte] at hrun
    have hp1_eq : p1 = (expectToken 25 p).2 := by rw [ht0]
    have hri0 : RunInv p p1 := by rw [hp1_eq]; exact runInv_expectToken 25 p
    have hsp0 : Spec q_end.tokenAt p p1 (TokEnd q_end.tokenAt 25 p.mark p1.mark v0) := by
      have h := spec_expect q_end.tokenAt 25 p
      rw [ht0] at h; exact h
    have hs_rem1 := (sound_all (f2 + 1)).2.1 q_end.tokenAt
      [.call (.rule 12), .opt (.tok 22), .opt (.rule 162), .opt (.rule r4), .call (.tok 26)]
      (#[].push v0) false p1
    rw [hrun] at hs_rem1; dsimp only at hs_rem1
    have hg1 : TokGrows p1 q_end := hs_rem1.grows.toks.trans hg_q
    have hei1 : p1.errorIndicator = false := hs_rem1.grows.err_false hei_q
    have htv0 := expectToken_valid hgood 25 hvp.run.inv.2.1 (by rw [ht0]; exact hg1) (by rw [ht0]; exact hei1)
    rw [ht0] at htv0; dsimp only at htv0
    rcases htv0 with ⟨hbad, _⟩ | ⟨hp1_mk, hp0_lt, _, hp0_ty, _, _⟩
    · rw [hbad] at hnn0; cases hnn0
    simp only [runItems] at hrun
    generalize hr1 : runCall f2 (.rule 12) p1 = res1 at hrun
    obtain ⟨v1, p2⟩ := res1; dsimp only at hrun
    by_cases hnn1 : nonNull v1 = true
    · simp only [hnn1, ↓reduceIte] at hrun
      have hs1 := (sound_all f2).1 q_end.tokenAt (.rule 12) p1
      rw [hr1] at hs1; dsimp only at hs1
      have hs_rem2 := (sound_all f2).2.1 q_end.tokenAt
        [.opt (.tok 22), .opt (.rule 162), .opt (.rule r4), .call (.tok 26)]
        ((#[].push v0).push v1) false p2
      rw [hrun] at hs_rem2; dsimp only at hs_rem2
      have hg2 : TokGrows p2 q_end := hs_rem2.grows.toks.trans hg_q
      have hei2 : p2.errorIndicator = false := hs_rem2.grows.err_false hei_q
      have hp2_eq : p2 = (runCall f2 (.rule 12) p1).2 := by rw [hr1]
      have hri1 : RunInv p1 p2 := by rw [hp2_eq]; exact (runInv_all f2).1 (.rule 12) p1
      have hrp1 : RunState p1 := hri0.state hvp.run
      have hrp2 : RunState p2 := hri1.state hrp1
      have hinv1 : Inv q_end.tokenAt p1 := (hsp0.post (Agree.of_tokGrows hg1) hei1 hvp.inv).1
      have ⟨hinv2, hce1⟩ := hs1.post (Agree.of_tokGrows hg2) hei2 hinv1
      have hp1_le_p2 : p1.mark ≤ p2.mark := (call_first (hce1.ok hnn1)).le
      cases f2 with | zero => simp only [runItems] at hrun; cases hrun | succ f3 =>
      simp only [runItems] at hrun
      cases f3 with | zero => simp only [runCall, outOfFuel_ei, ↓reduceIte] at hrun; cases hrun | succ f4 =>
      simp only [runCall] at hrun
      generalize ht2 : expectToken 22 p2 = res2 at hrun
      obtain ⟨v2, p3⟩ := res2; dsimp only at hrun
      by_cases hei_p3_bad : p3.errorIndicator = true
      · simp only [hei_p3_bad, ↓reduceIte] at hrun; cases hrun
      · simp only [hei_p3_bad, Bool.false_eq_true, ↓reduceIte] at hrun
        have hs_rem3 := (sound_all (f4 + 1)).2.1 q_end.tokenAt
          [.opt (.rule 162), .opt (.rule r4), .call (.tok 26)]
          (((#[].push v0).push v1).push v2) false p3
        rw [hrun] at hs_rem3; dsimp only at hs_rem3
        have hg3 : TokGrows p3 q_end := hs_rem3.grows.toks.trans hg_q
        have hei3 : p3.errorIndicator = false := hs_rem3.grows.err_false hei_q
        have hp3_eq : p3 = (expectToken 22 p2).2 := by rw [ht2]
        have hri2 : RunInv p2 p3 := by rw [hp3_eq]; exact runInv_expectToken 22 p2
        have hrp3 : RunState p3 := hri2.state hrp2
        have hsp2 : Spec q_end.tokenAt p2 p3 (TokEnd q_end.tokenAt 22 p2.mark p3.mark v2) := by
          have h := spec_expect q_end.tokenAt 22 p2
          rw [ht2] at h; exact h
        have hinv3 : Inv q_end.tokenAt p3 := (hsp2.post (Agree.of_tokGrows hg3) hei3 hinv2).1
        simp only [runItems] at hrun
        generalize hr3 : runCall f4 (.rule 162) p3 = res3 at hrun
        obtain ⟨v3, p4⟩ := res3; dsimp only at hrun
        by_cases hei4_bad : p4.errorIndicator = true
        · simp only [hei4_bad, ↓reduceIte] at hrun; cases hrun
        · simp only [hei4_bad, Bool.false_eq_true, ↓reduceIte] at hrun
          cases f4 with | zero => simp only [runItems] at hrun; cases hrun | succ f5 =>
          simp only [runItems] at hrun
          generalize hr4 : runCall f5 (.rule r4) p4 = res4 at hrun
          obtain ⟨v4, p5⟩ := res4; dsimp only at hrun
          by_cases hei5_bad : p5.errorIndicator = true
          · simp only [hei5_bad, ↓reduceIte] at hrun; cases hrun
          · simp only [hei5_bad, Bool.false_eq_true, ↓reduceIte] at hrun
            cases f5 with | zero => simp only [runItems] at hrun; cases hrun | succ f6 =>
            simp only [runItems] at hrun
            cases f6 with | zero => simp only [runCall, outOfFuel, nonNull, runItems] at hrun; cases hrun | succ f7 =>
            simp only [runCall] at hrun
            generalize ht5 : expectToken 26 p5 = res5 at hrun
            obtain ⟨v5, p6⟩ := res5; dsimp only at hrun
            by_cases hnn5 : nonNull v5 = true
            · simp only [hnn5, ↓reduceIte] at hrun
              simp only [runItems] at hrun
              injection hrun with h1 hq_eq
              injection h1 with h1' _; injection h1' with henv_eq
              subst hq_eq
              have henv_val : env = #[v0, v1, v2, v3, v4, v5] := henv_eq.symm
              have hv2_ne : v2 ≠ .null := by
                rw [henv_val] at hne2; simpa [Array.getD] using hne2
              have htv2 := expectToken_valid hgood 22 hrp2.inv.2.1 (by rw [ht2]; exact hg3) (by rw [ht2]; exact hei3)
              rw [ht2] at htv2; dsimp only at htv2
              rcases htv2 with ⟨hbad, _⟩ | ⟨hp3_mk, hp2_lt, _, hp2_ty, _, _⟩
              · exact absurd hbad hv2_ne
              have hs3 := (sound_all (f7 + 3)).1 q_end.tokenAt (.rule 162) p3
              rw [hr3] at hs3; dsimp only at hs3
              have hs4 := (sound_all (f7 + 2)).1 q_end.tokenAt (.rule r4) p4
              rw [hr4] at hs4; dsimp only at hs4
              have hsp5 : Spec q_end.tokenAt p5 p6 (TokEnd q_end.tokenAt 26 p5.mark p6.mark v5) := by
                have h := spec_expect q_end.tokenAt 26 p5
                rw [ht5] at h; exact h
              have hg5 : TokGrows p5 q_end := hsp5.grows.toks.trans hg_q
              have hg4 : TokGrows p4 q_end := hs4.grows.toks.trans hg5
              have hei5 : p5.errorIndicator = false := hsp5.grows.err_false hei_q
              have hei4 : p4.errorIndicator = false := hs4.grows.err_false hei5
              have ⟨hinv4, hce3⟩ := hs3.post (Agree.of_tokGrows hg4) hei4 hinv3
              have ⟨hinv5, hce4⟩ := hs4.post (Agree.of_tokGrows hg5) hei5 hinv4
              have hp3_le_p4 : p3.mark ≤ p4.mark := by
                cases hv3n : nonNull v3 with
                | true => exact (call_first (hce3.ok hv3n)).le
                | false =>
                  have hv3eq : v3 = .null := by cases v3 <;> simp [nonNull] at hv3n ⊢
                  rcases hce3.nul hv3eq with h | h | ⟨hbad, _, _⟩
                  · omega
                  · exact (call_first h).le
                  · cases hbad
              have hp4_le_p5 : p4.mark ≤ p5.mark := by
                cases hv4n : nonNull v4 with
                | true => exact (call_first (hce4.ok hv4n)).le
                | false =>
                  have hv4eq : v4 = .null := by cases v4 <;> simp [nonNull] at hv4n ⊢
                  rcases hce4.nul hv4eq with h | h | ⟨hbad, _, _⟩
                  · omega
                  · exact (call_first h).le
                  · cases hbad
              have hp4_eq : p4 = (runCall (f7 + 3) (.rule 162) p3).2 := by rw [hr3]
              have hp5_eq : p5 = (runCall (f7 + 2) (.rule r4) p4).2 := by rw [hr4]
              have hri3 : RunInv p3 p4 := by rw [hp4_eq]; exact (runInv_all (f7 + 3)).1 (.rule 162) p3
              have hri4 : RunInv p4 p5 := by rw [hp5_eq]; exact (runInv_all (f7 + 2)).1 (.rule r4) p4
              have hrp5 : RunState p5 := hri4.state (hri3.state hrp3)
              have htv5 := expectToken_valid hgood 26 hrp5.inv.2.1 (by rw [ht5]; exact hg_q) (by rw [ht5]; exact hei_q)
              rw [ht5] at htv5; dsimp only at htv5
              rcases htv5 with ⟨hbad, _⟩ | ⟨hp6_mk, hp5_lt, hv5_eq, hp5_ty, _, _⟩
              · rw [hbad] at hnn5; cases hnn5
              have hreach_pre : itemsReachable [.call (.tok 25), .call (.rule 12), .opt (.tok 22)] = true := by
                simp only [itemsReachable, callReachable, Bool.and_eq_true, Bool.true_and, Bool.and_true] at hreach ⊢
                exact hreach.1
              have hreach_suf : itemsReachable [.opt (.rule 162), .opt (.rule r4), .call (.tok 26)] = true := by
                simp only [itemsReachable, callReachable, Bool.and_eq_true, Bool.true_and, Bool.and_true] at hreach ⊢
                exact hreach.2
              have hrun_pre : runItems (f7 + 7) [.call (.tok 25), .call (.rule 12), .opt (.tok 22)] #[] false p =
                  ((some #[v0, v1, v2], false), p3) := by
                simp only [runItems, runCall, ht0, hnn0, ↓reduceIte, hr1, hnn1, ht2, hei_p3_bad, Bool.false_eq_true]
                rfl
              have hrun_suf : runItems (f7 + 4) [.opt (.rule 162), .opt (.rule r4), .call (.tok 26)] #[] false p3 =
                  ((some #[v3, v4, v5], false), p6) := by
                simp only [runItems, runCall, hr3, hei4_bad, Bool.false_eq_true, ↓reduceIte,
                  hr4, hei5_bad, ht5, hnn5]
                rfl
              have herr3 : p3.tok.err = none :=
                err_none_of_runInv hrp3 ((runInv_all (f7 + 4)).2.1
                  [.opt (.rule 162), .opt (.rule r4), .call (.tok 26)] #[] false p3)
                  (by rw [hrun_suf]; exact herr_q)
              have hmv3 : MemoValid q_end p3 := by
                have hpre := hvi (f7 + 7) (by omega)
                  [.call (.tok 25), .call (.rule 12), .opt (.tok 22)] #[] false p p.mark [] []
                  hreach_pre hvp (Nat.le_refl _) rfl (EnvSpans.empty q_end p.mark)
                rw [hrun_pre] at hpre; dsimp only at hpre
                exact (hpre hg3 hei3 herr3).1
              have hsuf := hvi (f7 + 4) (by omega)
                [.opt (.rule 162), .opt (.rule r4), .call (.tok 26)] #[] false p3 p3.mark [] []
                hreach_suf ⟨hrp3, hinv3, hmv3⟩ (Nat.le_refl _) rfl (EnvSpans.empty q_end p3.mark)
              rw [hrun_suf] at hsuf; dsimp only at hsuf
              have henv_suf : EnvSpans q_end p3.mark p6.mark #[v3, v4, v5]
                  (itemsEnv [.opt (.rule 162), .opt (.rule r4), .call (.tok 26)]).1
                  (itemsEnv [.opt (.rule 162), .opt (.rule r4), .call (.tok 26)]).2.1 := by
                simpa using ((hsuf hg_q hei_q herr_q).2 #[v3, v4, v5] rfl).2
              have hp6_le_fill : p6.mark ≤ p6.fill := hq_le
              have hsame0 : p6.tokenAt p.mark = q_end.tokenAt p.mark :=
                (hg_q.same p.mark (by omega)).symm
              have hsame2 : p6.tokenAt p2.mark = q_end.tokenAt p2.mark :=
                (hg_q.same p2.mark (by omega)).symm
              have hsame5 : p6.tokenAt p5.mark = q_end.tokenAt p5.mark :=
                (hg_q.same p5.mark (by omega)).symm
              have hnw5 : isNonWs (p6.tokenAt p5.mark).type = true := by
                rw [hsame5, hp5_ty]; decide
              have hlast := lastNonWhitespaceToken_of_nonWs hp6_mk hnw5
              refine ⟨p.mark, p2.mark, p5.mark, Nat.le_refl _, by omega, by omega, by omega,
                ?_, ?_, ?_, ?_, ?_, ?_, hnw5, ?_, ?_, ?_⟩
              · rw [hst_eq, hsame0]
              · rw [hst_eq, hsame0]
              · rw [hlast]
              · rw [hlast]
              · rw [hsame0, hp0_ty]; decide
              · rw [hsame2, hp2_ty]; decide
              · rw [henv_val, hsame5, hv5_eq]; rfl
              · intro e m hm3
                rw [henv_val] at hm3
                have hm3' : v3 = rec_ .PResultTokenWithMetadata [e, m] := by
                  simpa [Array.getD] using hm3
                obtain ⟨spans, hlen, _, hb, _, _, hlocs, _⟩ := henv_suf
                have hloc3 := (hlocs 0 (by simp)).2.2.2.2.2 e m hm3'
                have hsp0_lt : 0 < spans.size := by rw [hlen]; simp
                have hb0 := hb 0 hsp0_lt
                exact ⟨spans[0].1, spans[0].2, by omega, hb0.2.2,
                  hloc3.of_tokGrows_back hg_q (Nat.le_trans hb0.2.2 hq_le)⟩
              · intro e m hm4
                rw [henv_val] at hm4
                have hm4' : v4 = rec_ .PResultTokenWithMetadata [e, m] := by
                  simpa [Array.getD] using hm4
                obtain ⟨spans, hlen, _, hb, _, _, hlocs, _⟩ := henv_suf
                have hloc4 := (hlocs 1 (by simp)).2.2.2.2.2 e m hm4'
                have hsp1_lt : 1 < spans.size := by rw [hlen]; simp
                have hb1 := hb 1 hsp1_lt
                exact ⟨spans[1].1, spans[1].2, by omega, hb1.2.2,
                  hloc4.of_tokGrows_back hg_q (Nat.le_trans hb1.2.2 hq_le)⟩
            · simp only [hnn5, Bool.false_eq_true, ↓reduceIte] at hrun; cases hrun
    · simp only [hnn1, Bool.false_eq_true, ↓reduceIte] at hrun; cases hrun
  · simp only [hnn0, Bool.false_eq_true, ↓reduceIte] at hrun; cases hrun

theorem extraOk_of_altExtraOk {q_end q : PS} {r : Rule} {a : Alt} {lo : Nat} {st : Int × Int}
    (hgood : GoodTokens q_end)
    (hok : altExtraOk r a = true)
    (hst : StartOk q_end r lo st)
    (hitM : ItemsM q_end.tokenAt a.items lo q.mark)
    (hmk_le : q.mark ≤ q.fill)
    (hg_q : TokGrows q q_end) :
    LocInSpan q lo q.mark
      ⟨st.1, st.2, (lastNonWhitespaceToken q).endLineno, (lastNonWhitespaceToken q).endColOffset⟩ := by
  unfold altExtraOk at hok
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at hok
  obtain ⟨⟨⟨hrex, _⟩, hnnull⟩, hall_nw⟩ := hok
  obtain ⟨_, hst_eq⟩ := hst hrex
  rcases items_first hitM with ⟨hbad, _⟩ | ⟨hlo_lt, hmem⟩
  · rw [hnnull] at hbad; cases hbad
  · have hnw_end : isNonWs (q_end.tokenAt lo).type = true :=
      List.all_eq_true.mp hall_nw _ hmem
    have hlo_q : lo < q.fill := Nat.lt_of_lt_of_le hlo_lt hmk_le
    have hsame : q_end.tokenAt lo = q.tokenAt lo := hg_q.same lo hlo_q
    have hnw_q : isNonWs (q.tokenAt lo).type = true := by rw [← hsame]; exact hnw_end
    have hgood_q : GoodTokens q := hgood.of_tokGrows hg_q
    have hex := LocInSpan.of_extra hgood_q hlo_lt hmk_le hnw_q
    rw [hst_eq, hsame]
    exact hex

theorem evalAlt_valid {q_end p q_items q_act : PS} {f : Nat} {r : Rule} {a : Alt}
    {target : PegSort} {isGather cut : Bool} {lo : Nat} {st : Int × Int}
    {env : Array Ast} {v : Ast}
    (hgood : GoodTokens q_end)
    (hchk : checkAlt r target isGather a = true)
    (hng : a.guardInvalid = false)
    (hm_lo : p.mark = lo)
    (hst : StartOk q_end r lo st)
    (hrun : runItems f a.items #[] false p = ((some env, cut), q_items))
    (hitemsM : ItemsM q_end.tokenAt a.items lo q_items.mark)
    (hlo_le : lo ≤ q_items.mark)
    (henv : EnvSpans q_end lo q_items.mark env (itemsEnv a.items).1 (itemsEnv a.items).2.1)
    (hvp : ValidState q_end p)
    (hvi_q : ValidState q_end q_items)
    (halt : altResult a isGather env st q_items = (some v, q_act))
    (hg_act : TokGrows q_act q_end)
    (hei_act : q_act.errorIndicator = false)
    (herr_act : q_act.tok.err = none)
    (hvi : ∀ f' ≤ f, VItems q_end f') :
    lo ≤ q_act.mark ∧ q_act.mark ≤ q_end.fill ∧
    ValSat target v ∧ LocSpanInv q_end lo q_act.mark v := by
  unfold checkAlt at hchk
  simp only [hng, Bool.false_eq_true, ↓reduceIte] at hchk
  by_cases hreach : itemsReachable a.items = true
  · simp only [hreach, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hchk
    by_cases hr82 : isR82Alt a = true
    · simp only [hr82, ↓reduceIte] at hchk
      obtain ⟨h1, h2, h3, h4⟩ := r82_alt_valid hgood hr82 hrun hvp.run halt hg_act hei_act
      rw [hm_lo] at h1 h4
      exact ⟨h1, h2, subSort_sound hchk h3, h4⟩
    · simp only [hr82, Bool.false_eq_true, ↓reduceIte] at hchk
      by_cases hbot : (itemsEnv a.items).2.2 = true
      · exact False.elim (false_of_hasBot henv hbot)
      · simp only [hbot, Bool.false_eq_true, ↓reduceIte] at hchk
        have hs_alt := frame_altResult a isGather env st q_items
        rw [halt] at hs_alt; dsimp only at hs_alt
        have hmk_act : q_act.mark = q_items.mark := hs_alt.mark
        have hg_it : TokGrows q_items q_end := hs_alt.grows.toks.trans hg_act
        have hei_it : q_items.errorIndicator = false := hs_alt.grows.err_false hei_act
        have hmk_le : q_items.mark ≤ q_items.fill := hvi_q.run.inv.2.1
        have hact_le_end : q_act.mark ≤ q_end.fill := by
          rw [hmk_act]; exact Nat.le_trans hmk_le hg_it.le
        cases hact : a.action with
        | some act =>
          simp only [hact, Bool.and_eq_true] at hchk
          obtain ⟨hsub, hspan⟩ := hchk
          have heval := altResult_some_action hact halt
          dsimp only at heval
          let ex_act : Extra :=
            if a.extra then
              { startLine := st.1, startCol := st.2,
                endLine := (lastNonWhitespaceToken q_items).endLineno,
                endCol := (lastNonWhitespaceToken q_items).endColOffset }
            else {}
          have henv_it : EnvSpans q_items lo q_items.mark env (itemsEnv a.items).1 (itemsEnv a.items).2.1 :=
            henv.of_tokGrows_back hg_it hmk_le
          have hex_ok : ExtraOk q_items lo q_items.mark ex_act (altExtraOk r a) := by
            intro haok
            have haex : a.extra = true := by
              unfold altExtraOk at haok; simp only [Bool.and_eq_true] at haok; exact haok.1.1.2
            dsimp only [ex_act]; simp only [haex, ↓reduceIte]
            exact extraOk_of_altExtraOk hgood haok hst hitemsM hmk_le hg_it
          have hdbg_ok : isDebugFmtAlt r a = true → DebugFmtItems q_items lo q_items.mark ex_act env := by
            intro hd
            have haex : a.extra = true := by
              unfold isDebugFmtAlt at hd; simp only [Bool.and_eq_true] at hd; exact hd.1.2
            dsimp only [ex_act]; simp only [haex, ↓reduceIte]
            have herr_it : q_items.tok.err = none :=
              err_none_of_runInv hvi_q.run
                (RunInv.ofStepInv (frame_altResult a isGather env st q_items)
                  (invFrame_altResult a isGather env st q_items))
                (by rw [halt]; exact herr_act)
            rw [← hm_lo] at hst ⊢
            exact debugFmt_of_runItems hgood hd hst hreach hvp hrun hvi hg_it hei_it herr_it
          have hres := inferAE_sound act heval hvi_q.run.inv (hgood.of_tokGrows hg_act) herr_act
            henv_it hex_ok hdbg_ok
          refine ⟨by omega, hact_le_end, subSort_sound hsub hres.1, ?_⟩
          rw [hmk_act]
          exact (hres.2 hspan).mono_grows hg_act
        | none =>
          simp only [hact] at hchk
          obtain ⟨hq_eq, hv_eq⟩ := altResult_none_action hact halt
          subst hq_eq hv_eq
          refine ⟨hlo_le, hact_le_end, ?_, ?_⟩
          · by_cases hnv : a.nvars > 1
            · simp only [hnv, ↓reduceIte] at hchk ⊢
              by_cases hga : isGather = true
              · simp only [hga, ↓reduceIte] at hchk ⊢
                refine subSort_sound hchk ⟨env.getD 0 .null :: seqOf (env.getD 1 .null), rfl, by simp, fun y hy => ?_⟩
                rcases List.mem_cons.mp hy with rfl | hy'
                · exact joinTwo_sound_left (henv.var_valSat 0)
                · exact joinTwo_sound_right (valSat_elemOfSeq_seqOf (henv.var_valSat 1) y hy')
              · simp only [hga, Bool.false_eq_true, ↓reduceIte] at hchk ⊢
                exact subSort_sound hchk trivial
            · simp only [hnv, ↓reduceIte] at hchk ⊢
              exact subSort_sound hchk (henv.var_valSat 0)
          · by_cases hnv : a.nvars > 1
            · simp only [hnv, ↓reduceIte]
              by_cases hga : isGather = true
              · simp only [hga, ↓reduceIte]; exact LocSpanInv.of_seq ..
              · simp only [hga, Bool.false_eq_true, ↓reduceIte]
                exact LocSpanInv.of_node_other (by decide) (by decide) (by decide) (by decide) (by decide)
            · simp only [hnv, ↓reduceIte]
              exact henv.var_locInv 0
  · simp only [hreach, Bool.not_false, ↓reduceIte] at hchk; cases hchk

/-! ### Part 4: Mutual strong induction `valid_all` -/

private theorem strong_ind {P : Nat → Prop} (step : ∀ n, (∀ m < n, P m) → P n) : ∀ n, P n := by
  have aux : ∀ k n, n ≤ k → P n := by
    intro k
    induction k with
    | zero =>
      intro n hn
      have h0 : n = 0 := Nat.le_zero.mp hn
      subst h0
      exact step 0 (fun _ h => absurd h (Nat.not_lt_zero _))
    | succ k ih =>
      intro n hn
      exact step n (fun m hm => ih m (by omega))
  exact fun n => aux n n (Nat.le_refl n)

private theorem memoValid_expectToken {q_end : PS} (ty : Nat) {p : PS} (hmv : MemoValid q_end p) :
    MemoValid q_end (expectToken ty p).2 := by
  rw [expectToken_eq]
  have h0 := memoValid_of_step (frame_ensureToken p) hmv
  cases (ensureToken p).1 with
  | false => exact h0
  | true =>
    unfold takeToken; dsimp only
    by_cases hc : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).type != ty) = true
    · simp only [hc, ↓reduceIte]; exact h0
    · simp only [hc, Bool.false_eq_true, ↓reduceIte]; exact h0

private theorem forcedResult_nonNull {bv : Ast} {s : String} {bs : PS}
    (hei : bs.errorIndicator = false) (hnull : bv ≠ .null) :
    forcedResult bv s bs = (bv, bs) := by
  unfold forcedResult
  simp only [hei, Bool.false_eq_true, ↓reduceIte]

theorem valid_all (q_end : PS) (hgood : GoodTokens q_end) (f : Nat) :
    VCall q_end f ∧ VItems q_end f ∧ VAlts q_end f ∧ VLoop q_end f ∧
    VBody q_end f ∧ VGrow q_end f ∧ VRule q_end f :=
  strong_ind (P := fun f => VCall q_end f ∧ VItems q_end f ∧ VAlts q_end f ∧ VLoop q_end f ∧
    VBody q_end f ∧ VGrow q_end f ∧ VRule q_end f) (fun f ih => by
    cases f with
    | zero =>
      have hout : ∀ p, (outOfFuel p).2.errorIndicator = true := outOfFuel_ei
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · intro c p _ _ _ hei _; simp [runCall, hout] at hei
      · intro items env cut p _ _ _ _ _ _ _ _ _ hei _; simp [runItems, hout] at hei
      · intro id alts mark st p _ _ _ _ _ _ _ hei _; simp [runAlts, hout] at hei
      · intro id lo mark st acc p e _ _ _ _ _ _ _ _ hei _; simp [runLoop, hout] at hei
      · intro id p _ _ _ hei _; simp [ruleBody, hout] at hei
      · intro id mark resmark res p _ _ _ _ _ _ _ hei _; simp [growSeed, hout] at hei
      · intro id p _ _ _ hei _; simp [callRule, hout] at hei
    | succ f =>
      have ⟨hc, hi, ha, hl, hb, hg, hr⟩ := ih f (Nat.lt_succ_self f)
      have hvi_le : ∀ f' ≤ f, VItems q_end f' := fun f' hf' => (ih f' (Nat.lt_succ_of_le hf')).2.1
      have hsound := sound_all f
      have hrinv := runInv_all f
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · -- 1. VCall (f + 1)
        intro c p hcr hvp hgq hei herr
        cases c with
        | tok ty =>
          simp only [runCall, callSort] at hgq hei herr ⊢
          refine ⟨memoValid_expectToken ty hvp.mv, ?_⟩
          rcases expectToken_valid hgood ty hvp.run.inv.2.1 hgq hei with ⟨h1, _⟩ | ⟨hmk, _, _, _, hsat, hloc⟩
          · exact Or.inl h1
          · exact Or.inr ⟨by omega, hsat, hloc, fun h => by cases h⟩
        | name =>
          simp only [runCall, callSort] at hgq hei herr ⊢
          have hmv : MemoValid q_end (nameToken p).2 := by
            rw [nameToken_eq]
            exact memoValid_of_step (frame_nameFromToken _ _) (memoValid_expectToken TokKind.NAME.num hvp.mv)
          refine ⟨hmv, ?_⟩
          rcases nameToken_valid hgood hvp.run.inv.2.1 hvp.run.nfkc hgq hei with ⟨h1, _⟩ | ⟨hmk, _, _, _, hsat, hloc⟩
          · exact Or.inl h1
          · exact Or.inr ⟨by omega, hsat, hloc, fun h => by cases h⟩
        | number =>
          simp only [runCall, callSort] at hgq hei herr ⊢
          have hmv : MemoValid q_end (numberToken p).2 := by
            rw [numberToken_eq]
            exact memoValid_of_step (frame_numberFromToken _ _) (memoValid_expectToken TokKind.NUMBER.num hvp.mv)
          refine ⟨hmv, ?_⟩
          rcases numberToken_valid hgood hvp.run.inv.2.1 hgq hei with ⟨h1, _⟩ | ⟨hmk, _, hsat, hloc⟩
          · exact Or.inl h1
          · exact Or.inr ⟨by omega, hsat, hloc, fun h => by cases h⟩
        | string =>
          simp only [runCall, callSort] at hgq hei herr ⊢
          refine ⟨memoValid_expectToken TokKind.STRING.num hvp.mv, ?_⟩
          rcases expectToken_valid hgood TokKind.STRING.num hvp.run.inv.2.1 hgq hei with ⟨h1, _⟩ | ⟨hmk, _, _, _, hsat, hloc⟩
          · exact Or.inl h1
          · have hnw : isNonWs TokKind.STRING.num = true := by decide
            simp only [hnw, ↓reduceIte] at hsat
            exact Or.inr ⟨by omega, hsat, hloc, fun h => by cases h⟩
        | softKeywordToken =>
          simp only [runCall, callSort] at hgq hei herr ⊢
          have hmv : MemoValid q_end (softKeywordToken p).2 := by
            unfold softKeywordToken
            have h1 := memoValid_expectToken TokKind.NAME.num hvp.mv
            generalize he : expectToken TokKind.NAME.num p = r at h1 ⊢
            obtain ⟨rv, rs⟩ := r; dsimp only at h1 ⊢
            split
            · rename_i t
              by_cases hc : softKeywords.contains t.bytes = true
              · simp only [hc, ↓reduceIte]; exact memoValid_of_step (frame_nameFromToken _ _) h1
              · simp only [hc, Bool.false_eq_true, ↓reduceIte]; exact h1
            · exact h1
          refine ⟨hmv, ?_⟩
          rcases softKeywordToken_valid hgood hvp.run.inv.2.1 hvp.run.nfkc hgq hei with h1 | ⟨hmk, hsat, hloc⟩
          · exact Or.inl h1
          · exact Or.inr ⟨by omega, hsat, hloc, fun h => by cases h⟩
        | softKw kw =>
          simp only [runCall, callSort] at hgq hei herr ⊢
          have hmv : MemoValid q_end (expectSoftKeyword kw p).2 := by
            unfold expectSoftKeyword; dsimp only
            have h0 := memoValid_of_step (frame_ensureToken p) hvp.mv
            by_cases h1 : (!(ensureToken p).1) = true
            · simp only [h1, ↓reduceIte]; exact h0
            · simp only [h1, Bool.false_eq_true, ↓reduceIte]
              by_cases h2 : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).type != TokKind.NAME.num) = true
              · simp only [h2, ↓reduceIte]; exact h0
              · simp only [h2, Bool.false_eq_true, ↓reduceIte]
                by_cases h3 : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).bytes != kw) = true
                · simp only [h3, ↓reduceIte]; exact h0
                · simp only [h3, Bool.false_eq_true, ↓reduceIte]
                  rw [nameToken_eq]
                  exact memoValid_of_step (frame_nameFromToken _ _) (memoValid_expectToken TokKind.NAME.num h0)
          refine ⟨hmv, ?_⟩
          rcases expectSoftKeyword_valid hgood kw hvp.run.inv.2.1 hvp.run.nfkc hgq hei with h1 | ⟨hmk, hsat, hloc⟩
          · exact Or.inl h1
          · exact Or.inr ⟨by omega, hsat, hloc, fun h => by cases h⟩
        | forcedTok ty s =>
          simp only [runCall, callSort] at hgq hei herr ⊢
          have hmv : MemoValid q_end (forcedToken ty s p).2 := by
            unfold forcedToken; dsimp only
            by_cases h1 : p.errorIndicator = true
            · simp only [h1, ↓reduceIte]; exact hvp.mv
            · simp only [h1, Bool.false_eq_true, ↓reduceIte]
              have h0 := memoValid_of_step (frame_ensureToken p) hvp.mv
              by_cases h2 : (!(ensureToken p).1) = true
              · simp only [h2, ↓reduceIte]; exact h0
              · simp only [h2, Bool.false_eq_true, ↓reduceIte]
                by_cases h3 : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).type != ty) = true
                · simp only [h3, ↓reduceIte]
                  exact memoValid_of_step (frame_raiseRange _ _ _ _ _) h0
                · simp only [h3, Bool.false_eq_true, ↓reduceIte]; exact h0
          refine ⟨hmv, ?_⟩
          rcases forcedToken_valid hgood ty s hvp.run.inv.2.1 hgq hei with h1 | ⟨hmk, _, _, _, hsat, hloc⟩
          · exact Or.inl h1
          · exact Or.inr ⟨by omega, hsat, hloc, fun h => by cases h⟩
        | forcedRule id s =>
          simp only [runCall, callSort, callReachable] at hcr hgq hei herr ⊢
          generalize hcr_eq : callRule f id p = b at hgq hei herr ⊢
          obtain ⟨bv, bs⟩ := b; dsimp only at hgq hei herr ⊢
          by_cases hbei : bs.errorIndicator = true
          · unfold forcedResult at hei; simp only [hbei, ↓reduceIte] at hei; cases hei
          · have hbei_f : bs.errorIndicator = false := by cases h : bs.errorIndicator <;> simp_all
            by_cases hnull : bv = .null
            · subst hnull
              unfold forcedResult at hei
              simp only [hbei_f, Bool.false_eq_true, ↓reduceIte] at hei
              have hbad := raiseError_ei "SyntaxError" s!"expected ({s})" bs
              rw [hbad] at hei; cases hei
            · rw [forcedResult_nonNull hbei_f hnull] at hgq hei herr ⊢
              have ⟨hmv, hvr⟩ := hr id p hcr hvp (by rw [hcr_eq]; exact hgq) (by rw [hcr_eq]; exact hei) (by rw [hcr_eq]; exact herr)
              rw [hcr_eq] at hmv hvr; dsimp only at hmv hvr
              refine ⟨hmv, ?_⟩
              rcases hvr with hbad | ⟨hle, _, hsat, hloc, hord⟩
              · exact absurd hbad hnull
              · exact Or.inr ⟨hle, hsat, hloc, hord⟩
        | rule id =>
          simp only [runCall, callSort, callReachable] at hcr hgq hei herr ⊢
          have ⟨hmv, hvr⟩ := hr id p hcr hvp hgq hei herr
          refine ⟨hmv, ?_⟩
          rcases hvr with h1 | ⟨hle, _, hsat, hloc, hord⟩
          · exact Or.inl h1
          · exact Or.inr ⟨hle, hsat, hloc, hord⟩
      · -- 2. VItems (f + 1)
        intro items env cut p lo sorts ords hreach hvp hlo horlen henv hgq hei herr
        cases items with
        | nil =>
          simp only [runItems, itemsEnv_nil, List.append_nil] at hgq hei herr ⊢
          refine ⟨hvp.mv, fun env' he => ?_⟩
          injection he with h1; subst h1
          exact ⟨Nat.le_refl _, henv⟩
        | cons it rest =>
          cases it with
          | call c =>
            simp only [runItems, itemsReachable, Bool.and_eq_true, itemsEnv_call] at hreach hgq hei herr ⊢
            generalize hrc : runCall f c p = r1 at hgq hei herr ⊢
            obtain ⟨v1, p1⟩ := r1; dsimp only at hgq hei herr ⊢
            have hs1 := hsound.1 q_end.tokenAt c p; rw [hrc] at hs1; dsimp only at hs1
            have hp1_eq : p1 = (runCall f c p).2 := by rw [hrc]
            have hri1 : RunInv p p1 := by rw [hp1_eq]; exact hrinv.1 c p
            by_cases hnn : nonNull v1 = true
            · simp only [hnn, ↓reduceIte] at hgq hei herr ⊢
              have hs2 := hsound.2.1 q_end.tokenAt rest (env.push v1) cut p1
              have hri2 := hrinv.2.1 rest (env.push v1) cut p1
              have hg1 := hs2.grows.toks.trans hgq
              have hei1 := hs2.grows.err_false hei
              have hrp1 := hri1.state hvp.run
              have herr1 := err_none_of_runInv hrp1 hri2 herr
              have hinv1 := (hs1.post (Agree.of_tokGrows hg1) hei1 hvp.inv).1
              have ⟨hmv1, hvc1⟩ := hc c p hreach.1 hvp (by rw [hrc]; exact hg1) (by rw [hrc]; exact hei1) (by rw [hrc]; exact herr1)
              rw [hrc] at hmv1 hvc1; dsimp only at hmv1 hvc1
              rcases hvc1 with hbad | ⟨hle1, hsat1, hloc1, hord1⟩
              · rw [hbad] at hnn; cases hnn
              · have henv1 : EnvSpans q_end lo p1.mark (env.push v1) (sorts ++ [(callSort c).1]) (ords ++ [(callSort c).2]) :=
                  henv.push hlo hle1 horlen hsat1 hloc1 hord1
                have ⟨hmv2, hrest⟩ := hi rest (env.push v1) cut p1 lo (sorts ++ [(callSort c).1]) (ords ++ [(callSort c).2])
                  hreach.2 ⟨hrp1, hinv1, hmv1⟩ (Nat.le_trans hlo hle1) (by simp [horlen]) henv1 hgq hei herr
                refine ⟨hmv2, fun env' he => ?_⟩
                obtain ⟨hle2, henv2⟩ := hrest env' he
                simpa [List.append_assoc] using And.intro (Nat.le_trans hle1 hle2) henv2
            · simp only [hnn, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
              have ⟨hmv1, _⟩ := hc c p hreach.1 hvp (by rw [hrc]; exact hgq) (by rw [hrc]; exact hei) (by rw [hrc]; exact herr)
              rw [hrc] at hmv1
              exact ⟨hmv1, fun _ he => by cases he⟩
          | opt c =>
            simp only [runItems, itemsReachable, Bool.and_eq_true, itemsEnv_opt] at hreach hgq hei herr ⊢
            generalize hrc : runCall f c p = r1 at hgq hei herr ⊢
            obtain ⟨v1, p1⟩ := r1; dsimp only at hgq hei herr ⊢
            have hs1 := hsound.1 q_end.tokenAt c p; rw [hrc] at hs1; dsimp only at hs1
            have hp1_eq : p1 = (runCall f c p).2 := by rw [hrc]
            have hri1 : RunInv p p1 := by rw [hp1_eq]; exact hrinv.1 c p
            by_cases hei1_bad : p1.errorIndicator = true
            · simp only [hei1_bad, ↓reduceIte] at hei; cases hei
            · simp only [hei1_bad, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
              have hs2 := hsound.2.1 q_end.tokenAt rest (env.push v1) cut p1
              have hri2 := hrinv.2.1 rest (env.push v1) cut p1
              have hg1 := hs2.grows.toks.trans hgq
              have hei1 := hs2.grows.err_false hei
              have hrp1 := hri1.state hvp.run
              have herr1 := err_none_of_runInv hrp1 hri2 herr
              have ⟨hinv1, hce1⟩ := hs1.post (Agree.of_tokGrows hg1) hei1 hvp.inv
              have ⟨hmv1, hvc1⟩ := hc c p hreach.1 hvp (by rw [hrc]; exact hg1) (by rw [hrc]; exact hei1) (by rw [hrc]; exact herr1)
              rw [hrc] at hmv1 hvc1; dsimp only at hmv1 hvc1
              have hle1 : p.mark ≤ p1.mark := by
                rcases hvc1 with hnul | ⟨hle, _, _, _⟩
                · rcases hce1.nul hnul with h | h | ⟨_, _, h⟩
                  · omega
                  · exact (call_first h).le
                  · omega
                · exact hle
              have henv1 : EnvSpans q_end lo p1.mark (env.push v1)
                  (sorts ++ [mkOpt (callSort c).1]) (ords ++ [(callSort c).2]) := by
                rcases hvc1 with rfl | ⟨_, hsat1, hloc1, hord1⟩
                · exact henv.push hlo hle1 horlen (valSat_mkOpt_null _) (LocSpanInv.null ..)
                    (fun _ xs hxs => by cases hxs)
                · exact henv.push hlo hle1 horlen (valSat_mkOpt_some hsat1) hloc1 hord1
              have ⟨hmv2, hrest⟩ := hi rest (env.push v1) cut p1 lo
                (sorts ++ [mkOpt (callSort c).1]) (ords ++ [(callSort c).2])
                hreach.2 ⟨hrp1, hinv1, hmv1⟩ (Nat.le_trans hlo hle1) (by simp [horlen]) henv1 hgq hei herr
              refine ⟨hmv2, fun env' he => ?_⟩
              obtain ⟨hle2, henv2⟩ := hrest env' he
              simpa [List.append_assoc] using And.intro (Nat.le_trans hle1 hle2) henv2
          | look pos c =>
            simp only [runItems, itemsReachable, Bool.and_eq_true, itemsEnv_look] at hreach hgq hei herr ⊢
            generalize hrc : runCall f c p = r1 at hgq hei herr ⊢
            obtain ⟨v1, p1⟩ := r1; dsimp only at hgq hei herr ⊢
            have hs1 := hsound.1 q_end.tokenAt c p; rw [hrc] at hs1; dsimp only at hs1
            have hp1_eq : p1 = (runCall f c p).2 := by rw [hrc]
            have hri1 : RunInv p p1 := by rw [hp1_eq]; exact hrinv.1 c p
            let p1' := { p1 with mark := p.mark }
            have hg_p1 : TokGrows p1 p1' := ⟨Nat.le_refl _, fun _ _ => rfl⟩
            by_cases hcond : (nonNull v1 == pos) = true
            · simp only [hcond, ↓reduceIte] at hgq hei herr ⊢
              have hs2 := hsound.2.1 q_end.tokenAt rest env cut p1'
              have hri2 := hrinv.2.1 rest env cut p1'
              have hg1 : TokGrows p1 q_end := hg_p1.trans (hs2.grows.toks.trans hgq)
              have hei1 : p1.errorIndicator = false := hs2.grows.err_false hei
              have hrp1 := hri1.state hvp.run
              have hpm_le : p.mark ≤ p1.fill := Nat.le_trans hvp.run.inv.2.1 hs1.grows.toks.le
              have hrp1' : RunState p1' := ⟨tokStreamInv_setMark hrp1.inv hpm_le, hrp1.mb, hrp1.cir, hrp1.nfkc⟩
              have herr1 : p1.tok.err = none := err_none_of_runInv (p := p1') hrp1' hri2 herr
              have hinv1 := (hs1.post (Agree.of_tokGrows hg1) hei1 hvp.inv).1
              have ⟨hmv1, _⟩ := hc c p hreach.1 hvp (by rw [hrc]; exact hg1) (by rw [hrc]; exact hei1) (by rw [hrc]; exact herr1)
              rw [hrc] at hmv1
              have hvp1' : ValidState q_end p1' := ⟨hrp1', ⟨hpm_le, hinv1.memo⟩, hmv1⟩
              exact hi rest env cut p1' lo sorts ords hreach.2 hvp1' hlo horlen henv hgq hei herr
            · simp only [hcond, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
              have hg1 : TokGrows p1 q_end := hg_p1.trans hgq
              have ⟨hmv1, _⟩ := hc c p hreach.1 hvp (by rw [hrc]; exact hg1) (by rw [hrc]; exact hei) (by rw [hrc]; exact herr)
              rw [hrc] at hmv1
              exact ⟨hmv1, fun _ he => by cases he⟩
          | cut =>
            simp only [runItems, itemsReachable, itemsEnv_cut] at hreach hgq hei herr ⊢
            have henv1 : EnvSpans q_end lo p.mark (env.push (.int 1)) (sorts ++ [.any]) (ords ++ [false]) :=
              henv.push hlo (Nat.le_refl _) horlen trivial (LocSpanInv.of_int ..) (fun h => by cases h)
            have ⟨hmv2, hrest⟩ := hi rest (env.push (.int 1)) true p lo (sorts ++ [.any]) (ords ++ [false])
              hreach hvp hlo (by simp [horlen]) henv1 hgq hei herr
            refine ⟨hmv2, fun env' he => ?_⟩
            obtain ⟨hle2, henv2⟩ := hrest env' he
            simpa [List.append_assoc] using And.intro hle2 henv2
      · -- 3. VAlts (f + 1)
        intro id alts mark st p hreach hkind hpm halts hst hvp hgq hei herr
        cases alts with
        | nil =>
          simp only [runAlts] at hgq hei herr ⊢
          refine ⟨hvp.mv, fun v hv => ?_⟩
          injection hv with hv'; subst hv'; exact Or.inl rfl
        | cons a rest =>
          have hrest_sub : ∀ b ∈ rest, b ∈ (ruleOf id).alts :=
            fun b hb => halts b (List.mem_cons_of_mem _ hb)
          simp only [runAlts] at hgq hei herr ⊢
          by_cases hgi : (a.guardInvalid && !p.callInvalidRules) = true
          · simp only [hgi, ↓reduceIte] at hgq hei herr ⊢
            exact ha id rest mark st p hreach hkind hpm hrest_sub hst hvp hgq hei herr
          · simp only [hgi, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
            have ha_ng : a.guardInvalid = false := by
              rw [hvp.run.cir] at hgi
              cases h : a.guardInvalid <;> simp_all
            by_cases hpei : p.errorIndicator = true
            · simp only [hpei, ↓reduceIte] at hei; cases hei
            · simp only [hpei, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
              -- Check rule checkAlt
              have hcr := checkRule_ok hreach
              unfold checkRule at hcr
              simp only [hreach, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hcr
              have hchk_a : checkAlt (ruleOf id) (ruleSort id) ((ruleOf id).kind == .gather) a = true := by
                rcases hkind with hk | hk <;>
                · simp only [hk] at hcr ⊢
                  exact List.all_eq_true.mp hcr a (halts a (List.mem_cons_self ..))
              have ha_reach : itemsReachable a.items = true := by
                unfold checkAlt at hchk_a
                simp only [ha_ng, Bool.false_eq_true, ↓reduceIte] at hchk_a
                cases h : itemsReachable a.items <;> simp_all
              have hnotloop : isLoopRule id = false := by
                unfold isLoopRule; rcases hkind with hk | hk <;> simp [hk]
              generalize hri_eq : runItems f a.items #[] false p = r1 at hgq hei herr ⊢
              obtain ⟨⟨envOpt, cut1⟩, q1⟩ := r1; dsimp only at hgq hei herr ⊢
              have hs1 := hsound.2.1 q_end.tokenAt a.items #[] false p
              rw [hri_eq] at hs1; dsimp only at hs1
              have hq1_eq : q1 = (runItems f a.items #[] false p).2 := by rw [hri_eq]
              have hri1 : RunInv p q1 := by rw [hq1_eq]; exact hrinv.2.1 a.items #[] false p
              cases envOpt with
              | some env =>
                dsimp only at hgq hei herr ⊢
                have hs_alt := frame_altResult a ((ruleOf id).kind == .gather) env st q1
                have hri_alt := RunInv.ofStepInv hs_alt (invFrame_altResult a ((ruleOf id).kind == .gather) env st q1)
                have hg1 := hs_alt.grows.toks.trans hgq
                have hei1 := hs_alt.grows.err_false hei
                have hrq1 := hri1.state hvp.run
                have herr1 := err_none_of_runInv hrq1 hri_alt herr
                have ⟨hinv1, hitM_fn⟩ := hs1.post (Agree.of_tokGrows hg1) hei1 hvp.inv
                have hitM : ItemsM q_end.tokenAt a.items mark q1.mark := by
                  rw [← hpm]; exact hitM_fn env rfl
                have ⟨hmv1, henv_fn⟩ := hi a.items #[] false p mark [] [] ha_reach hvp
                  (by omega) rfl (by rw [← hpm]; exact EnvSpans.empty q_end p.mark)
                  (by rw [hri_eq]; exact hg1) (by rw [hri_eq]; exact hei1) (by rw [hri_eq]; exact herr1)
                rw [hri_eq] at hmv1 henv_fn; dsimp only at hmv1 henv_fn
                obtain ⟨hle1, henv1⟩ := henv_fn env rfl
                rw [hpm] at hle1
                have hmv2 := memoValid_of_step hs_alt hmv1
                refine ⟨hmv2, fun v hv => ?_⟩
                generalize halt_eq : altResult a ((ruleOf id).kind == .gather) env st q1 = ra at hv hgq hei herr hmv2 ⊢
                obtain ⟨av, qa⟩ := ra; dsimp only at hv hgq hei herr hmv2 ⊢
                rw [hv] at halt_eq
                obtain ⟨hle_a, hfin_a, hsat_a, hloc_a⟩ := evalAlt_valid hgood hchk_a ha_ng hpm hst
                  hri_eq hitM hle1 (by simpa only [List.nil_append] using henv1) hvp ⟨hrq1, hinv1, hmv1⟩ halt_eq
                  hgq hei herr hvi_le
                exact Or.inr ⟨hle_a, hfin_a, hsat_a, hloc_a, fun hl => by rw [hnotloop] at hl; cases hl⟩
              | none =>
                dsimp only at hgq hei herr ⊢
                let q1' := { q1 with mark := mark }
                have hg_q1 : TokGrows q1 q1' := ⟨Nat.le_refl _, fun _ _ => rfl⟩
                by_cases hcut : cut1 = true
                · simp only [hcut, ↓reduceIte] at hgq hei herr ⊢
                  have hg1 : TokGrows q1 q_end := hg_q1.trans hgq
                  have ⟨hmv1, _⟩ := hi a.items #[] false p mark [] [] ha_reach hvp
                    (by omega) rfl (by rw [← hpm]; exact EnvSpans.empty q_end p.mark)
                    (by rw [hri_eq]; exact hg1) (by rw [hri_eq]; exact hei) (by rw [hri_eq]; exact herr)
                  rw [hri_eq] at hmv1
                  exact ⟨hmv1, fun _ hv => by cases hv⟩
                · simp only [hcut, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
                  have hs2 := hsound.2.2.1 q_end.tokenAt id rest ((ruleOf id).kind == .gather) mark st q1'
                    rfl hkind hrest_sub
                  have hmk_le1 : mark ≤ q1.fill := by
                    rw [← hpm]; exact Nat.le_trans hvp.run.inv.2.1 hs1.grows.toks.le
                  have hri2 := hrinv.2.2.1 rest ((ruleOf id).kind == .gather) mark st q1' (fun _ => hmk_le1)
                  have hg1 : TokGrows q1 q_end := hg_q1.trans (hs2.grows.toks.trans hgq)
                  have hei1 : q1.errorIndicator = false := hs2.grows.err_false hei
                  have hrq1 := hri1.state hvp.run
                  have hrq1' : RunState q1' := ⟨tokStreamInv_setMark hrq1.inv hmk_le1, hrq1.mb, hrq1.cir, hrq1.nfkc⟩
                  have herr1 : q1.tok.err = none := err_none_of_runInv (p := q1') hrq1' hri2 herr
                  have hinv1 := (hs1.post (Agree.of_tokGrows hg1) hei1 hvp.inv).1
                  have ⟨hmv1, _⟩ := hi a.items #[] false p mark [] [] ha_reach hvp
                    (by omega) rfl (by rw [← hpm]; exact EnvSpans.empty q_end p.mark)
                    (by rw [hri_eq]; exact hg1) (by rw [hri_eq]; exact hei1) (by rw [hri_eq]; exact herr1)
                  rw [hri_eq] at hmv1
                  have hvq1' : ValidState q_end q1' := ⟨hrq1', ⟨hmk_le1, hinv1.memo⟩, hmv1⟩
                  exact ha id rest mark st q1' hreach hkind rfl hrest_sub hst hvq1' hgq hei herr
      · -- 4. VLoop (f + 1)
        intro id lo mark st acc p e hreach hkind hpm hlo hst hacc hvp hgq hei herr
        -- Extract loop check from checkRule_ok
        have hcr := checkRule_ok hreach
        unfold checkRule at hcr
        simp only [hreach, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hcr
        have hloop_info : (ruleOf id).extra = false ∧
            ((ruleOf id).alts.headD default).guardInvalid = false ∧
            ((ruleOf id).alts.headD default).extra = false ∧
            checkAlt (ruleOf id) e false ((ruleOf id).alts.headD default) = true := by
          rcases hkind with ⟨hk, hs⟩ | ⟨hk, hs⟩ <;>
          · simp only [hk, hs] at hcr
            cases hal : (ruleOf id).alts with
            | nil => simp [hal] at hcr
            | cons a0 _ =>
              simp only [hal, Bool.and_eq_true, Bool.not_eq_true'] at hcr
              exact ⟨hcr.1, hcr.2.1.1, hcr.2.1.2, hcr.2.2⟩
        obtain ⟨hrex, ha_ng, ha_ex, hchk_a⟩ := hloop_info
        have ha_reach : itemsReachable ((ruleOf id).alts.headD default).items = true := by
          unfold checkAlt at hchk_a
          simp only [ha_ng, Bool.false_eq_true, ↓reduceIte] at hchk_a
          cases h : itemsReachable ((ruleOf id).alts.headD default).items <;> simp_all
        let a := (ruleOf id).alts.headD default
        simp only [runLoop] at hgq hei herr ⊢
        generalize hri_eq : runItems f a.items #[] false p = r1 at hgq hei herr ⊢
        obtain ⟨⟨envOpt, cut1⟩, q1⟩ := r1; dsimp only at hgq hei herr ⊢
        have hs1 := hsound.2.1 q_end.tokenAt a.items #[] false p
        rw [hri_eq] at hs1; dsimp only at hs1
        have hq1_eq : q1 = (runItems f a.items #[] false p).2 := by rw [hri_eq]
        have hri1 : RunInv p q1 := by rw [hq1_eq]; exact hrinv.2.1 a.items #[] false p
        cases envOpt with
        | none =>
          dsimp only at hgq hei herr ⊢
          have ⟨hmv1, _⟩ := hi a.items #[] false p mark [] [] ha_reach hvp
            (by omega) rfl (by rw [← hpm]; exact EnvSpans.empty q_end p.mark)
            (by rw [hri_eq]; exact hgq) (by rw [hri_eq]; exact hei) (by rw [hri_eq]; exact herr)
          rw [hri_eq] at hmv1
          exact ⟨hmv1, fun _ => ⟨Nat.le_refl _, by rw [← hpm]; exact Nat.le_trans hvp.run.inv.2.1 hs1.grows.toks.le, hacc⟩⟩
        | some env =>
          dsimp only at hgq hei herr ⊢
          have hs_alt := frame_altResult a false env st q1
          have hri_alt := RunInv.ofStepInv hs_alt (invFrame_altResult a false env st q1)
          generalize halt_eq : altResult a false env st q1 = ra at hgq hei herr hs_alt hri_alt ⊢
          obtain ⟨vOpt, q2⟩ := ra; dsimp only at hgq hei herr hs_alt hri_alt ⊢
          cases vOpt with
          | none =>
            have hbad := altResult_none a false env st q1 (by rw [halt_eq])
            rw [halt_eq] at hbad; rw [hbad] at hei; cases hei
          | some v =>
            dsimp only at hgq hei herr ⊢
            have hs_rec := hsound.2.2.2.1 q_end.tokenAt a q2.mark st (v :: acc) q2 rfl
            have hri_rec := (hrinv.2.2.2.1 a q2.mark st (v :: acc) q2 (fun h => h.inv.2.1)).1
            have hg2 := hs_rec.grows.toks.trans hgq
            have hei2 := hs_rec.grows.err_false hei
            have hg1 := hs_alt.grows.toks.trans hg2
            have hei1 := hs_alt.grows.err_false hei2
            have hrq1 := hri1.state hvp.run
            have hrq2 := hri_alt.state hrq1
            have herr2 := err_none_of_runInv hrq2 hri_rec herr
            have herr1 := err_none_of_runInv hrq1 hri_alt herr2
            have ⟨hinv1, hitM_fn⟩ := hs1.post (Agree.of_tokGrows hg1) hei1 hvp.inv
            have hitM : ItemsM q_end.tokenAt a.items mark q1.mark := by
              rw [← hpm]; exact hitM_fn env rfl
            have ⟨hmv1, henv_fn⟩ := hi a.items #[] false p mark [] [] ha_reach hvp
              (by omega) rfl (by rw [← hpm]; exact EnvSpans.empty q_end p.mark)
              (by rw [hri_eq]; exact hg1) (by rw [hri_eq]; exact hei1) (by rw [hri_eq]; exact herr1)
            rw [hri_eq] at hmv1 henv_fn; dsimp only at hmv1 henv_fn
            obtain ⟨hle1, henv1⟩ := henv_fn env rfl
            rw [hpm] at hle1
            obtain ⟨hle2, _, hsat_v, hloc_v⟩ := evalAlt_valid hgood hchk_a ha_ng hpm hst
              hri_eq hitM hle1 (by simpa only [List.nil_append] using henv1) hvp ⟨hrq1, hinv1, hmv1⟩ halt_eq
              hg2 hei2 herr2 hvi_le
            have hacc' : LoopAccValid q_end e lo q2.mark (v :: acc) := by
              refine ⟨fun x hx => ?_, ?_⟩
              · rcases List.mem_cons.mp hx with rfl | hx'
                · exact hsat_v
                · exact hacc.1 x hx'
              · have hflat : ((v :: acc).reverse.flatMap flatStrElems) =
                    (acc.reverse.flatMap flatStrElems) ++ flatStrElems v := by
                  simp [List.reverse_cons, List.flatMap_append]
                rw [hflat]
                exact hacc.2.append_ordered hgood hloc_v.flatStrElems_ordered hlo (Nat.le_refl _) hle2
            have hst' : StartOk q_end (ruleOf id) q2.mark st := fun h => by rw [hrex] at h; cases h
            have hvp2 : ValidState q_end q2 := ⟨hrq2, Inv.ofStep hs_alt hinv1, memoValid_of_step hs_alt hmv1⟩
            have ⟨hmv3, hpost⟩ := hl id lo q2.mark st (v :: acc) q2 e hreach hkind rfl
              (Nat.le_trans hlo hle2) hst' hacc' hvp2 hgq hei herr
            refine ⟨hmv3, fun hok => ?_⟩
            obtain ⟨hle3, hfin3, hacc3⟩ := hpost hok
            exact ⟨Nat.le_trans hle2 hle3, hfin3, hacc3⟩
      · -- 5. VBody (f + 1)
        intro id p hreach hvp hgq hei herr
        simp only [ruleBody] at hgq hei herr ⊢
        have hprol_ri := runInv_rulePrologue id (ruleOf id) p
        have hprol_sp := prologue_spec q_end.tokenAt id p
        have hin := prologue_inr id (ruleOf id) p
        generalize hp_eq : rulePrologue id (ruleOf id) p = E at hprol_ri hprol_sp hin hgq hei herr ⊢
        obtain ⟨ev, s⟩ := E; dsimp only at hprol_ri hprol_sp hin hgq hei herr ⊢
        cases ev with
        | inl v =>
          -- Early return (error or memo hit!)
          have hs_ret := frame_retLevel v s
          have hg1 := hs_ret.grows.toks.trans hgq
          have hei1 := hs_ret.grows.err_false hei
          -- Analyze rulePrologue = (.inl v, s)
          rw [prologue_eq] at hp_eq
          have hs_add := frame_addLevel p
          by_cases h1 : (addLevel p).2.errorIndicator = true
          · simp only [h1, ↓reduceIte] at hp_eq
            injection hp_eq with _ hs_eq; rw [← hs_eq] at hei1; rw [h1] at hei1; cases hei1
          · simp only [h1, Bool.false_eq_true, ↓reduceIte] at hp_eq
            by_cases hmemo : (ruleOf id).memo = true
            · simp only [hmemo, ↓reduceIte] at hp_eq
              generalize him : isMemoized (1000 + id) (addLevel p).2 = M at hp_eq
              obtain ⟨mv, ms⟩ := M; dsimp only at hp_eq
              cases mv with
              | some v' =>
                injection hp_eq with hv' hs_eq; injection hv' with hv''; subst hv'' hs_eq
                -- Memo hit! Look inside isMemoized
                rw [isMemoized_eq] at him
                cases hen : (ensureToken (addLevel p).2).1 with
                | false =>
                  simp only [hen, Bool.false_eq_true, ↓reduceIte] at him
                  injection him with _ hms_eq
                  have hbad := ensureToken_ei _ hen
                  rw [hms_eq] at hbad; rw [hbad] at hei1; cases hei1
                | true =>
                  simp only [hen, ↓reduceIte] at him
                  unfold memoLookup at him
                  cases hf : ((ensureToken (addLevel p).2).2.memo.getD (ensureToken (addLevel p).2).2.mark []).find?
                      (fun m => m.1 == 1000 + id) with
                  | none => simp only [hf] at him; cases him
                  | some entry =>
                    obtain ⟨ety, enode, emk⟩ := entry
                    simp only [hf] at him
                    injection him with hv_eq hms_eq; injection hv_eq with hv_eq'
                    have hmem := List.mem_of_find?_eq_some hf
                    have hty_eq : ety = 1000 + id := by
                      have := List.find?_some hf; simpa using this
                    subst hv_eq' hty_eq
                    have hs_en := frame_ensureToken (addLevel p).2
                    have hmv_en := memoValid_of_step (hs_add.trans hs_en) hvp.mv
                    have hmk_en : (ensureToken (addLevel p).2).2.mark = p.mark := hs_en.mark.trans hs_add.mark
                    rw [hmk_en] at hmem
                    have hvr := hmv_en p.mark id enode emk hmem hreach
                    have hmv_s : MemoValid q_end ms := by rw [← hms_eq]; exact hmv_en
                    have hmk_s : ms.mark = emk := by rw [← hms_eq]
                    refine ⟨memoValid_of_step hs_ret hmv_s, ?_⟩
                    rw [hs_ret.mark, hmk_s]; exact hvr
              | none =>
                dsimp only at hp_eq
                have ⟨_, hbad_rs, _⟩ := ruleStart_step (ruleOf id) ms
                have hbad := hbad_rs v (by rw [hp_eq])
                rw [hp_eq] at hbad; rw [hbad] at hei1; cases hei1
            · simp only [hmemo, Bool.false_eq_true, ↓reduceIte] at hp_eq
              have ⟨_, hbad_rs, _⟩ := ruleStart_step (ruleOf id) (addLevel p).2
              have hbad := hbad_rs v (by rw [hp_eq])
              rw [hp_eq] at hbad; rw [hbad] at hei1; cases hei1
        | inr x =>
          obtain ⟨hx1, hs_step⟩ := hin x rfl
          have hinv_s : Inv q_end.tokenAt s := Inv.ofStep hs_step hvp.inv
          have hmv_s : MemoValid q_end s := memoValid_of_step hs_step hvp.mv
          have hrs : RunState s := hprol_ri.state hvp.run
          have hvs : ValidState q_end s := ⟨hrs, hinv_s, hmv_s⟩
          have hs_mark : s.mark = x.1 := by rw [hs_step.mark, hx1]
          -- Compute StartOk for x.2
          have hst_ok : ∀ (hg_s : TokGrows s q_end), StartOk q_end (ruleOf id) x.1 x.2 := by
            intro hg_s hrex
            rw [prologue_eq] at hp_eq
            have hs_add := frame_addLevel p
            split at hp_eq
            · cases hp_eq
            · split at hp_eq
              · cases hp_eq
              · rename_i hmn
                let p0 := (if (ruleOf id).memo then isMemoized (1000 + id) (addLevel p).2 else (none, (addLevel p).2)).2
                have hs_p0 : Step p p0 := by
                  refine hs_add.trans ?_
                  dsimp only [p0]
                  by_cases hm : (ruleOf id).memo = true
                  · simp only [hm, ↓reduceIte] at hmn ⊢; exact isMemoized_none hmn
                  · simp only [hm, Bool.false_eq_true, ↓reduceIte]; exact Step.refl _
                change ruleStart (ruleOf id) p0 = (.inr x, s) at hp_eq
                unfold ruleStart at hp_eq; simp only [hrex, ↓reduceIte] at hp_eq
                unfold startLocation at hp_eq; dsimp only at hp_eq
                cases hen : (ensureToken p0).1 with
                | false => simp only [hen, Bool.not_false, ↓reduceIte] at hp_eq; cases hp_eq
                | true =>
                  simp only [hen, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hp_eq
                  injection hp_eq with hx_eq hs_eq
                  injection hx_eq with hx_eq'
                  have hp0_le : p0.mark ≤ p0.fill := by
                    rw [hs_p0.mark]; exact Nat.le_trans hvp.run.inv.2.1 hs_p0.grows.toks.le
                  have hlt_en := ensureToken_true_lt hp0_le hen
                  have hs_en := frame_ensureToken p0
                  have hmk_en : (ensureToken p0).2.mark = x.1 := by
                    rw [hs_en.mark, hs_p0.mark, hx1]
                  have hlt_s : x.1 < s.fill := by rw [← hs_eq, ← hmk_en]; exact hlt_en
                  have hsame : q_end.tokenAt x.1 = (ensureToken p0).2.tokenAt p0.mark := by
                    have h1 := hg_s.same x.1 hlt_s
                    rw [← hs_eq] at h1
                    have h2 : p0.mark = x.1 := by rw [hs_p0.mark, hx1]
                    rw [h2]; exact h1
                  have hx2 : x.2 = (((ensureToken p0).2.tokenAt p0.mark).lineno,
                      ((ensureToken p0).2.tokenAt p0.mark).colOffset) := by
                    rw [← hx_eq']
                  exact ⟨Nat.lt_of_lt_of_le hlt_s hg_s.le, by rw [hx2, hsame]⟩
          cases hk : (ruleOf id).kind with
          | normal | gather =>
            simp only [hk] at hgq hei herr ⊢
            have hkind : (ruleOf id).kind = .normal ∨ (ruleOf id).kind = .gather := by
              first | exact Or.inl hk | exact Or.inr hk
            have hs_al := hsound.2.2.1 q_end.tokenAt id (ruleOf id).alts ((ruleOf id).kind == .gather) x.1 x.2 s
              hs_mark hkind (fun _ h => h)
            have hri_al := hrinv.2.2.1 (ruleOf id).alts ((ruleOf id).kind == .gather) x.1 x.2 s
              (fun h => by rw [← hs_mark]; exact h.inv.2.1)
            simp only [hk] at hs_al hri_al
            generalize ha_eq : runAlts f (ruleOf id).alts _ x.1 x.2 s = A at hs_al hri_al hgq hei herr ⊢
            obtain ⟨av, ast⟩ := A; dsimp only at hs_al hri_al hgq hei herr ⊢
            cases av with
            | none =>
              have hs_ret := frame_retLevel .null ast
              have hg_a := hs_ret.grows.toks.trans hgq
              have hei_a := hs_ret.grows.err_false hei
              have herr_a := err_none_of_runInv (hri_al.state hrs)
                (RunInv.ofStepInv hs_ret (invFrame_retLevel .null ast)) herr
              have ⟨hmv_a, _⟩ := ha id (ruleOf id).alts x.1 x.2 s hreach hkind hs_mark
                (fun _ h => h) (hst_ok (hs_al.grows.toks.trans hg_a)) hvs
                (by rw [hk, ha_eq]; exact hg_a) (by rw [hk, ha_eq]; exact hei_a) (by rw [hk, ha_eq]; exact herr_a)
              rw [hk, ha_eq] at hmv_a
              exact ⟨memoValid_of_step hs_ret hmv_a, Or.inl rfl⟩
            | some v =>
              let ast2 := if (ruleOf id).memo then (insertMemo x.1 (1000 + id) v ast).2 else ast
              have hs_ret := frame_retLevel v ast2
              have hg_ins : TokGrows ast ast2 := by
                dsimp only [ast2]; split
                · unfold insertMemo; exact ⟨Nat.le_refl _, fun _ _ => rfl⟩
                · exact TokGrows.refl _
              have hg_a := hg_ins.trans (hs_ret.grows.toks.trans hgq)
              have hei_a : ast.errorIndicator = false := by
                have h1 := hs_ret.grows.err_false hei
                dsimp only [ast2] at h1; split at h1 <;> exact h1
              have hri_ins : RunInv ast ast2 := by
                dsimp only [ast2]; split
                · exact runInv_insertMemo x.1 (1000 + id) v ast
                · exact RunInv.refl ast
              have herr_a := err_none_of_runInv (hri_al.state hrs)
                (hri_ins.trans (RunInv.ofStepInv hs_ret (invFrame_retLevel v ast2))) herr
              have ⟨hmv_a, hv_fn⟩ := ha id (ruleOf id).alts x.1 x.2 s hreach hkind hs_mark
                (fun _ h => h) (hst_ok (hs_al.grows.toks.trans hg_a)) hvs
                (by rw [hk, ha_eq]; exact hg_a) (by rw [hk, ha_eq]; exact hei_a) (by rw [hk, ha_eq]; exact herr_a)
              rw [hk, ha_eq] at hmv_a hv_fn; dsimp only at hmv_a hv_fn
              have hvr := hv_fn v rfl
              have hmv2 : MemoValid q_end ast2 := by
                dsimp only [ast2]; split
                · exact memoValid_insert hmv_a (fun _ => hvr)
                · exact hmv_a
              have hmk2 : ast2.mark = ast.mark := by dsimp only [ast2]; split <;> rfl
              refine ⟨memoValid_of_step hs_ret hmv2, ?_⟩
              rw [hs_ret.mark, hmk2, ← hx1]; exact hvr
          | loop0 | loop1 =>
            simp only [hk] at hgq hei herr ⊢
            by_cases hsei : s.errorIndicator = true
            · simp only [hsei, ↓reduceIte] at hei
              rw [retLevel_err, hsei] at hei; cases hei
            · simp only [hsei, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
              -- Extract element sort e from checkRule_ok
              have hcr := checkRule_ok hreach
              unfold checkRule at hcr
              simp only [hreach, Bool.not_true, Bool.false_eq_true, ↓reduceIte, hk] at hcr
              have hex_e : ∃ e, ((ruleOf id).kind = .loop0 ∧ ruleSort id = .seq e) ∨
                  ((ruleOf id).kind = .loop1 ∧ ruleSort id = .neSeq e) := by
                cases hs_eq : ruleSort id <;> simp [hs_eq] at hcr
                first | exact ⟨_, Or.inl ⟨hk, rfl⟩⟩ | exact ⟨_, Or.inr ⟨hk, rfl⟩⟩
              obtain ⟨e, he_kind⟩ := hex_e
              let a := (ruleOf id).alts.headD default
              have hri_l := hrinv.2.2.2.1 a x.1 x.2 [] s (fun h => by rw [← hs_mark]; exact h.inv.2.1)
              have hs_l := hsound.2.2.2.1 q_end.tokenAt a x.1 x.2 [] s hs_mark
              generalize hl_eq : runLoop f a x.1 x.2 [] s = L at hri_l hs_l hgq hei herr ⊢
              obtain ⟨lres, lst⟩ := L; dsimp only at hri_l hs_l hgq hei herr ⊢
              have hlf_sp := loopFinish_spec q_end.tokenAt id x.1
                (by first | exact Or.inl hk | exact Or.inr hk) lres lst
              have hg_l := hlf_sp.1.toks.trans hgq
              have hei_l := hlf_sp.1.err_false hei
              have hri_lf := runInv_loopFinish (ruleOf id) lres lst (fun _ => hri_l.2 hrs)
              have herr_l := err_none_of_runInv (hri_l.1.state hrs) hri_lf herr
              have ⟨hmv_l, hpost_l⟩ := hl id x.1 x.1 x.2 [] s e hreach he_kind hs_mark
                (Nat.le_refl _) (hst_ok (hs_l.grows.toks.trans hg_l))
                ⟨(fun _ h => nomatch h), OrderedConsts.nil q_end x.1 x.1⟩ hvs
                (by rw [hl_eq]; exact hg_l) (by rw [hl_eq]; exact hei_l) (by rw [hl_eq]; exact herr_l)
              rw [hl_eq] at hmv_l hpost_l; dsimp only at hmv_l hpost_l
              -- Unfold loopFinish
              unfold loopFinish at hgq hei herr ⊢; dsimp only at hgq hei herr ⊢
              by_cases hok : (!lres.2.2.2) = true
              · simp only [hok, ↓reduceIte]
                exact ⟨memoValid_of_step (frame_retLevel .null lst) hmv_l, Or.inl rfl⟩
              · simp only [hok, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
                have hok' : lres.2.2.2 = true := by simpa using hok
                obtain ⟨hle_l, hfin_l, hacc_l⟩ := hpost_l hok'
                by_cases hcut : lres.2.2.1 = true
                · simp only [hcut, ↓reduceIte]
                  exact ⟨memoValid_of_step (frame_retLevel .null _) hmv_l, Or.inl rfl⟩
                · simp only [hcut, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
                  by_cases hemp : ((ruleOf id).kind == .loop1 && (lres.1.isEmpty || lst.errorIndicator)) = true
                  · simp only [hemp, ↓reduceIte]
                    exact ⟨memoValid_of_step (frame_retLevel .null _) hmv_l, Or.inl rfl⟩
                  · simp only [hemp, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
                    refine ⟨memoValid_of_step (frame_retLevel _ _) hmv_l, Or.inr ?_⟩
                    rw [retLevel_val, (frame_retLevel _ _).mark, ← hx1]
                    refine ⟨hle_l, Nat.le_trans hfin_l hg_l.le, ?_, LocSpanInv.of_seq .., ?_⟩
                    · rcases he_kind with ⟨_, hs_e⟩ | ⟨hk1, hs_e⟩
                      · rw [hs_e]
                        exact ⟨lres.1.reverse, rfl, fun y hy => hacc_l.1 y (List.mem_reverse.mp hy)⟩
                      · rw [hs_e]
                        have hne : lres.1.reverse ≠ [] := by
                          intro hrev
                          have hnil : lres.1 = [] := by simpa using congrArg List.reverse hrev
                          simp [hk1, hnil] at hemp
                        exact ⟨lres.1.reverse, rfl, hne, fun y hy => hacc_l.1 y (List.mem_reverse.mp hy)⟩
                    · intro _ xs hxs
                      injection hxs with hxs'; subst hxs'
                      exact hacc_l.2
      · -- 6. VGrow (f + 1)
        intro id mark resmark res p hreach hpm hmk_le hre hvr hvp hgq hei herr
        let q0 := { (updateMemo mark (1000 + id) res p).2 with mark := mark }
        have hri0 : RunInv p q0 := (runInv_updateMemo mark (1000 + id) res p).setMark mark (fun _ => hmk_le)
        have hinv0 : Inv q_end.tokenAt q0 :=
          ⟨hmk_le, memoOK_update hvp.inv.memo hvp.inv.mark (by rw [hpm]; exact hre)⟩
        have hmv0 : MemoValid q_end q0 := memoValid_update hvp.mv (fun _ => by rw [hpm]; exact hvr)
        have hv0 : ValidState q_end q0 := ⟨hri0.state hvp.run, hinv0, hmv0⟩
        rw [growSeed_succ f id (ruleOf id) mark resmark res p q0 rfl] at hgq hei herr ⊢
        have hsb := hsound.2.2.2.2.1 q_end.tokenAt id q0
        have hrib := hrinv.2.2.2.2.1 id q0
        generalize hb_eq : ruleBody f id (ruleOf id) q0 = B at hsb hrib hgq hei herr ⊢
        obtain ⟨bv, bs⟩ := B; dsimp only at hsb hrib hgq hei herr ⊢
        by_cases hbei : bs.errorIndicator = true
        · simp only [hbei, ↓reduceIte] at hei; rw [retLevel_err, hbei] at hei; cases hei
        · simp only [hbei, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
          have hbei_f : bs.errorIndicator = false := by cases h : bs.errorIndicator <;> simp_all
          by_cases hstop : (!nonNull bv || decide (bs.mark ≤ resmark)) = true
          · simp only [hstop, ↓reduceIte] at hgq hei herr ⊢
            let bs' : PS := { bs with mark := resmark, errorIndicator := false }
            have hg_bs : TokGrows bs bs' := ⟨Nat.le_refl _, fun _ _ => rfl⟩
            have hs_ret := frame_retLevel res bs'
            have hg_b : TokGrows bs q_end := hg_bs.trans (hs_ret.grows.toks.trans hgq)
            have hres_le : resmark ≤ bs.fill := Nat.le_trans (by rw [← hpm]; exact hvp.run.inv.2.1) hsb.grows.toks.le
            have hrb := hrib.state hv0.run
            have hrbs' : RunState bs' := ⟨tokStreamInv_setMark hrb.inv hres_le, hrb.mb, hrb.cir, hrb.nfkc⟩
            have herr_b : bs.tok.err = none := err_none_of_runInv (p := bs') hrbs'
              (RunInv.ofStepInv hs_ret (invFrame_retLevel res bs')) herr
            have ⟨hmv_b, _⟩ := hb id q0 hreach hv0 (by rw [hb_eq]; exact hg_b) (by rw [hb_eq]; exact hbei_f) (by rw [hb_eq]; exact herr_b)
            rw [hb_eq] at hmv_b
            have hmv_b' : MemoValid q_end bs' := hmv_b
            refine ⟨memoValid_of_step hs_ret hmv_b', ?_⟩
            rw [retLevel_val, hs_ret.mark]; exact hvr
          · simp only [hstop, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
            have hmk_le_bs : mark ≤ bs.fill := Nat.le_trans hmk_le hsb.grows.toks.le
            have hs_rec := hsound.2.2.2.2.2.1 q_end.tokenAt id mark bs.mark bv bs rfl
            have hri_rec := hrinv.2.2.2.2.2.1 id mark bs.mark bv bs (fun _ => hmk_le_bs) (fun h => h.inv.2.1)
            have hg_b := hs_rec.1.toks.trans hgq
            have hei_b := hs_rec.1.err_false hei
            have hrb := hrib.state hv0.run
            have herr_b := err_none_of_runInv hrb hri_rec herr
            have ⟨hinv_b, hre_b⟩ := hsb.post (Agree.of_tokGrows hg_b) hei_b hinv0
            have ⟨hmv_b, hvr_b⟩ := hb id q0 hreach hv0 (by rw [hb_eq]; exact hg_b) (by rw [hb_eq]; exact hei_b) (by rw [hb_eq]; exact herr_b)
            rw [hb_eq] at hmv_b hvr_b; dsimp only at hmv_b hvr_b
            exact hg id mark bs.mark bv bs hreach rfl hmk_le_bs hre_b hvr_b ⟨hrb, hinv_b, hmv_b⟩ hgq hei herr
      · -- 7. VRule (f + 1)
        intro id p hreach hvp hgq hei herr
        simp only [callRule] at hgq hei herr ⊢
        by_cases hlr : ((ruleOf id).leftRec && (ruleOf id).leader) = true
        · simp only [hlr, ↓reduceIte] at hgq hei herr ⊢
          have hs_add := frame_addLevel p
          have hri_add := RunInv.ofStepInv hs_add (invFrame_addLevel p)
          have hri_m := runInv_isMemoized (1000 + id) (addLevel p).2
          have hsp_m := isMemoized_spec q_end.tokenAt id (addLevel p).2
          have hnone := @isMemoized_none (1000 + id) (addLevel p).2
          generalize hm_eq : isMemoized (1000 + id) (addLevel p).2 = M at hri_m hsp_m hnone hgq hei herr ⊢
          obtain ⟨mv, ms⟩ := M; dsimp only at hri_m hsp_m hnone hgq hei herr ⊢
          cases mv with
          | some v =>
            dsimp only at hgq hei herr ⊢
            have hs_ret := frame_retLevel v ms
            have hei1 := hs_ret.grows.err_false hei
            rw [isMemoized_eq] at hm_eq
            cases hen : (ensureToken (addLevel p).2).1 with
            | false =>
              simp only [hen, Bool.false_eq_true, ↓reduceIte] at hm_eq
              injection hm_eq with _ hms_eq
              have hbad := ensureToken_ei _ hen
              rw [hms_eq] at hbad; rw [hbad] at hei1; cases hei1
            | true =>
              simp only [hen, ↓reduceIte] at hm_eq
              unfold memoLookup at hm_eq
              cases hf : ((ensureToken (addLevel p).2).2.memo.getD (ensureToken (addLevel p).2).2.mark []).find?
                  (fun m => m.1 == 1000 + id) with
              | none => simp only [hf] at hm_eq; cases hm_eq
              | some entry =>
                obtain ⟨ety, enode, emk⟩ := entry
                simp only [hf] at hm_eq
                injection hm_eq with hv_eq hms_eq; injection hv_eq with hv_eq'
                have hmem := List.mem_of_find?_eq_some hf
                have hty_eq : ety = 1000 + id := by have := List.find?_some hf; simpa using this
                subst hv_eq' hty_eq
                have hs_en := frame_ensureToken (addLevel p).2
                have hmv_en := memoValid_of_step (hs_add.trans hs_en) hvp.mv
                have hmk_en : (ensureToken (addLevel p).2).2.mark = p.mark := hs_en.mark.trans hs_add.mark
                rw [hmk_en] at hmem
                have hvr := hmv_en p.mark id enode emk hmem hreach
                have hmv_s : MemoValid q_end ms := by rw [← hms_eq]; exact hmv_en
                have hmk_s : ms.mark = emk := by rw [← hms_eq]
                refine ⟨memoValid_of_step hs_ret hmv_s, ?_⟩
                rw [retLevel_val, hs_ret.mark, hmk_s]; exact hvr
          | none =>
            dsimp only at hgq hei herr ⊢
            have hs_none := hnone rfl
            have hs_tot := hs_add.trans hs_none
            have hvs_m : ValidState q_end ms :=
              ⟨(hri_add.trans hri_m).state hvp.run, Inv.ofStep hs_tot hvp.inv, memoValid_of_step hs_tot hvp.mv⟩
            have ⟨hmv_g, hvr_g⟩ := hg id ms.mark ms.mark .null ms hreach rfl hvs_m.run.inv.2.1
              (Or.inl ⟨rfl, rfl⟩) (Or.inl rfl) hvs_m hgq hei herr
            refine ⟨hmv_g, ?_⟩
            rw [← hs_tot.mark]
            exact hvr_g
        · simp only [hlr, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
          by_cases hwi : (ruleOf id).withoutInvalid = true
          · simp only [hwi, ↓reduceIte] at hgq hei herr ⊢
            let p0 : PS := { p with callInvalidRules := false }
            have hvp0 : ValidState q_end p0 :=
              ⟨⟨tokStreamInv_with_cir hvp.run.inv false, hvp.run.mb, rfl, hvp.run.nfkc⟩,
               ⟨hvp.inv.mark, hvp.inv.memo⟩, hvp.mv⟩
            let q_wi : PS := { (ruleBody f id (ruleOf id) p0).2 with callInvalidRules := p.callInvalidRules }
            have hg_wi : TokGrows (ruleBody f id (ruleOf id) p0).2 q_wi := ⟨Nat.le_refl _, fun _ _ => rfl⟩
            have hg_b : TokGrows (ruleBody f id (ruleOf id) p0).2 q_end := hg_wi.trans hgq
            exact hb id p0 hreach hvp0 hg_b hei herr
          · simp only [hwi, Bool.false_eq_true, ↓reduceIte] at hgq hei herr ⊢
            exact hb id p hreach hvp hgq hei herr) f

/-! ### Part 5: Top-level `r0` extraction & `parserOutputValidates_proven` -/

private theorem outOfFuel_val (p : PS) : (outOfFuel p).1 = .null := rfl

private theorem raiseDecodeError_fst (p : PS) : (raiseDecodeError p).1 = -1 := by
  simp only [raiseDecodeError, bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure]
  cases raiseDecodeBody none p.tok.err p; rfl

private theorem tokenizerError_fst (p : PS) : (tokenizerError p).1 = -1 := by
  simp only [tokenizerError, bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    modify, modifyGet, MonadStateOf.modifyGet, pure, StateT.pure]
  split <;> rfl

private theorem parseResult_ok_iff {p : PS} {r t : Ast} (h : parseResult p r = .ok t) :
    p.tok.err = none ∧ r ≠ .null ∧ r = t := by
  unfold parseResult at h
  cases herr : p.tok.err with
  | some e => rw [herr] at h; cases h
  | none =>
    rw [herr] at h
    dsimp only at h
    split at h
    · cases h
    · rename_i hne
      injection h with ht
      exact ⟨rfl, fun hc => hne hc, ht⟩

private theorem rulePrologue_r0 {p : PS} (hp_ei : p.errorIndicator = false) (hp_lvl : p.level = 0) :
    rulePrologue 0 r0 p = (.inr (p.mark, (0, 0)), { p with level := 1 }) := by
  unfold rulePrologue addLevel ruleStart
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, pure, StateT.pure,
    hp_lvl, r0, Bool.false_eq_true, ↓reduceIte]
  have hmax : ((0 : Nat) == MAXSTACK) = false := by decide
  simp only [hmax, Bool.false_eq_true, ↓reduceIte, hp_ei]
  rfl

theorem r0_ei_and_endmarker {fuel : Nat} {p q : PS} {t : Ast}
    (hcall : callRule fuel 0 p = (t, q))
    (hnn : t ≠ .null)
    (hp_ei : p.errorIndicator = false)
    (hp_lvl : p.level = 0)
    (hrp : RunState p) :
    q.errorIndicator = false ∧
    ∃ i < q.tokens.size, (q.tokenAt i).type = TokKind.ENDMARKER.num := by
  have hr0 : ruleOf 0 = r0 := rfl
  cases fuel with
  | zero =>
    simp only [callRule] at hcall
    have hv : t = .null := by
      have h1 := congrArg Prod.fst hcall; dsimp only at h1; rw [← h1]; exact outOfFuel_val p
    exact absurd hv hnn
  | succ f1 =>
    simp only [callRule, hr0, r0, Bool.false_and, Bool.false_eq_true, ↓reduceIte] at hcall
    cases f1 with
    | zero =>
      simp only [ruleBody] at hcall
      have hv : t = .null := by
        have h1 := congrArg Prod.fst hcall; dsimp only at h1; rw [← h1]; exact outOfFuel_val p
      exact absurd hv hnn
    | succ f2 =>
      simp only [ruleBody] at hcall
      have hpr := rulePrologue_r0 hp_ei hp_lvl
      change (match (rulePrologue 0 r0 p).1 with
        | .inl v => retLevel v (rulePrologue 0 r0 p).2
        | .inr x =>
          match (runAlts f2 r0.alts false x.1 x.2 (rulePrologue 0 r0 p).2).1 with
          | none => retLevel .null (runAlts f2 r0.alts false x.1 x.2 (rulePrologue 0 r0 p).2).2
          | some v => retLevel v (runAlts f2 r0.alts false x.1 x.2 (rulePrologue 0 r0 p).2).2) = (t, q) at hcall
      rw [hpr] at hcall; dsimp only at hcall
      cases f2 with
      | zero =>
        simp only [runAlts, retLevel, subLevel, bind, StateT.bind, modify, modifyGet,
          MonadStateOf.modifyGet, StateT.modifyGet, pure, StateT.pure] at hcall
        injection hcall with h1 _; exact absurd h1.symm hnn
      | succ f3 =>
        let p1 : PS := { p with level := 1 }
        have hp1_ei : p1.errorIndicator = false := hp_ei
        change (match (runAlts (f3 + 1) r0.alts false p.mark (0, 0) p1).1 with
          | none => retLevel .null (runAlts (f3 + 1) r0.alts false p.mark (0, 0) p1).2
          | some v => retLevel v (runAlts (f3 + 1) r0.alts false p.mark (0, 0) p1).2) = (t, q) at hcall
        simp only [r0, runAlts, Bool.false_and, Bool.false_eq_true, ↓reduceIte, hp1_ei] at hcall
        generalize hri : runItems f3 [.opt (.rule 4), .call (.tok 0)] #[] false p1 = R at hcall
        obtain ⟨⟨envOpt, cut1⟩, q1⟩ := R; dsimp only at hcall
        cases envOpt with
        | none =>
          dsimp only at hcall
          by_cases hcut : cut1 = true
          · simp only [hcut, ↓reduceIte, retLevel, subLevel, bind, StateT.bind, modify, modifyGet,
              MonadStateOf.modifyGet, StateT.modifyGet, pure, StateT.pure] at hcall
            injection hcall with h1 _; exact absurd h1.symm hnn
          · simp only [hcut, Bool.false_eq_true, ↓reduceIte] at hcall
            cases f3 with
            | zero =>
              simp only [runAlts, outOfFuel, retLevel, subLevel, bind, StateT.bind, modify, modifyGet,
                MonadStateOf.modifyGet, StateT.modifyGet, pure, StateT.pure] at hcall
              injection hcall with h1 _; exact absurd h1.symm hnn
            | succ f4 =>
              simp only [runAlts, retLevel, subLevel, bind, StateT.bind, modify, modifyGet,
                MonadStateOf.modifyGet, StateT.modifyGet, pure, StateT.pure] at hcall
              injection hcall with h1 _; exact absurd h1.symm hnn
        | some env =>
          dsimp only at hcall
          cases f3 with
          | zero => simp only [runItems] at hri; cases hri
          | succ f4 =>
            simp only [runItems] at hri
            generalize h4 : runCall f4 (.rule 4) p1 = R4 at hri
            obtain ⟨v4, q4⟩ := R4; dsimp only at hri
            by_cases hei4 : q4.errorIndicator = true
            · simp only [hei4, ↓reduceIte] at hri; cases hri
            · simp only [hei4, Bool.false_eq_true, ↓reduceIte] at hri
              have hei4_f : q4.errorIndicator = false := by cases h : q4.errorIndicator <;> simp_all
              cases f4 with
              | zero => simp only [runItems] at hri; cases hri
              | succ f5 =>
                simp only [runItems] at hri
                cases f5 with
                | zero => simp only [runCall, outOfFuel, nonNull, runItems] at hri; cases hri
                | succ f6 =>
                  simp only [runCall] at hri
                  generalize ht0 : expectToken 0 q4 = R0 at hri
                  obtain ⟨v0, q0⟩ := R0; dsimp only at hri
                  by_cases hnn0 : nonNull v0 = true
                  · simp only [hnn0, ↓reduceIte] at hri
                    simp only [runItems] at hri
                    injection hri with _ hq0_eq; subst hq0_eq
                    rw [expectToken_eq] at ht0
                    cases hen : (ensureToken q4).1 with
                    | false =>
                      simp only [hen, Bool.false_eq_true, ↓reduceIte] at ht0
                      injection ht0 with hv0_eq _; rw [← hv0_eq] at hnn0; cases hnn0
                    | true =>
                      simp only [hen, ↓reduceIte] at ht0
                      unfold takeToken at ht0; dsimp only at ht0
                      by_cases hne : (((ensureToken q4).2.tokenAt (ensureToken q4).2.mark).type != 0) = true
                      · simp only [hne, ↓reduceIte] at ht0
                        injection ht0 with hv0_eq _; rw [← hv0_eq] at hnn0; cases hnn0
                      · simp only [hne, Bool.false_eq_true, ↓reduceIte] at ht0
                        injection ht0 with _ hq0_def
                        have hty0 : ((ensureToken q4).2.tokenAt (ensureToken q4).2.mark).type = 0 := by simpa using hne
                        have hei_en : (ensureToken q4).2.errorIndicator = false := by
                          rw [ensureToken_eq] at hen ⊢
                          by_cases heq : q4.mark == q4.fill
                          · simp only [heq, ↓reduceIte] at hen ⊢
                            by_cases hlt : (fillToken q4).1 < 0
                            · simp only [hlt, ↓reduceIte] at hen; cases hen
                            · simp only [hlt, ↓reduceIte]
                              rw [fillToken_step] at hlt ⊢; dsimp only at hlt ⊢
                              by_cases herr_t : (pushToken q4).2 == TokKind.ERRORTOKEN.num
                              · simp only [herr_t, ↓reduceIte] at hlt
                                by_cases hdec : (pushToken q4).1.tok.done == E_DECODE
                                · simp only [hdec, ↓reduceIte] at hlt
                                  rw [raiseDecodeError_fst] at hlt; omega
                                · simp only [hdec, Bool.false_eq_true, ↓reduceIte] at hlt
                                  rw [tokenizerError_fst] at hlt; omega
                              · simp only [herr_t, Bool.false_eq_true, ↓reduceIte]
                                have hp_ei' : (pushToken q4).1.errorIndicator = q4.errorIndicator := by
                                  unfold pushToken; dsimp only
                                  generalize getTokSkippingIgnores (q4.tok.src.size + 2) q4.tok q4.typeIgnores = rr
                                  obtain ⟨s', ty', t', ig'⟩ := rr; dsimp only
                                  repeat' split
                                  all_goals rfl
                                exact hp_ei'.trans hei4_f
                          · simp only [heq, Bool.false_eq_true, ↓reduceIte]; exact hei4_f
                        have hq0_ei : q0.errorIndicator = false := by rw [← hq0_def]; exact hei_en
                        have hrp1 : RunState p1 := ⟨tokStreamInv_with_level hrp.inv 1, hrp.mb, hrp.cir, hrp.nfkc⟩
                        have hq4_eq : q4 = (runCall (f6 + 2) (.rule 4) p1).2 := by rw [h4]
                        have hri4 : RunInv p1 q4 := by rw [hq4_eq]; exact (runInv_all (f6 + 2)).1 (.rule 4) p1
                        have hq4_le : q4.mark ≤ q4.fill := (hri4.state hrp1).inv.2.1
                        have hlt_en : (ensureToken q4).2.mark < (ensureToken q4).2.fill :=
                          ensureToken_true_lt hq4_le hen
                        have hend_q0 : ∃ i < q0.tokens.size, (q0.tokenAt i).type = TokKind.ENDMARKER.num := by
                          rw [← hq0_def]
                          exact ⟨(ensureToken q4).2.mark, hlt_en, hty0⟩
                        unfold altResult at hcall
                        simp only [Bool.false_eq_true, ↓reduceIte, evalA, evalA.evalList, callHelper,
                          bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
                          modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
                          pure, StateT.pure, List.getD, List.getElem?_cons_zero, Option.getD_some,
                          mkAst, nonNull, hq0_ei, Bool.not_true, Bool.false_or, Bool.false_and,
                          retLevel, subLevel] at hcall
                        injection hcall with _ hq_eq
                        rw [← hq_eq]
                        exact ⟨rfl, hend_q0⟩
                  · simp only [hnn0, Bool.false_eq_true, ↓reduceIte] at hri; cases hri

/-- Every tree returned by `parseStr {} src .file` passes `Check.validate`. -/
theorem parserOutputValidates_proven : ParserOutputValidates := by
  intro src t hok
  unfold parseStr parseRun at hok
  dsimp only at hok
  let flags := computeParserFlags (0 ||| 0x800 ||| (if false then 0x1000 else 0))
  let tok := { fromUtf8 src (StartRule.file == StartRule.file) false with barryAsBdfl := flags &&& 0x0020 != 0 }
  let p0 := parserNew tok .file flags 15 {}
  let fuel := defaultFuel src.length
  generalize hrun : (runParser fuel).run p0 = R at hok
  obtain ⟨r_fin, q_fin⟩ := R; dsimp only at hok
  obtain ⟨herr, hr_nn, ht_eq⟩ := parseResult_ok_iff hok
  have ht_nn : t ≠ .null := by rw [← ht_eq]; exact hr_nn
  have htok0 : p0.tok = fromUtf8 src true false := by
    dsimp only [p0, parserNew, tok, flags, computeParserFlags, fromUtf8]; rfl
  have hrp0 : RunState p0 := by
    have hinv0 : TokStreamInv p0 := by
      have h := fromUtf8_tokStreamInv {} src
      unfold TokStreamInv at h ⊢
      rw [htok0]
      exact h
    exact ⟨hinv0, fun _ _ hx => by simp [p0, parserNew] at hx, rfl, rfl⟩
  unfold runParser StateT.run at hrun
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure, parseStart] at hrun
  have hsr0 : p0.startRule = .file := rfl
  simp only [hsr0] at hrun
  generalize hcall : callRule fuel rule_file p0 = C at hrun
  obtain ⟨res, q1⟩ := C; dsimp only at hrun
  have hrf : rule_file = 0 := rfl
  rw [hrf] at hcall
  have hq1_eq : q1 = (callRule fuel 0 p0).2 := by rw [hcall]
  have hri_c : RunInv p0 q1 := by rw [hq1_eq]; exact (runInv_all fuel).2.2.2.2.2.2 0 p0
  have hrq1 : RunState q1 := hri_c.state hrp0
  have hsr1 : q1.startRule = .file := hrq1.inv.2.2.1
  by_cases hc1 : (nonNull res && q1.errOccurred) = true
  · simp only [hc1, ↓reduceIte] at hrun
    injection hrun with hr_eq _
    rw [← ht_eq, ← hr_eq] at ht_nn; exact absurd rfl ht_nn
  · simp only [hc1, Bool.false_eq_true, ↓reduceIte] at hrun
    by_cases hc2 : (!nonNull res) = true
    · simp only [hc2, ↓reduceIte] at hrun
      split at hrun
      · simp only [bind, StateT.bind, set, StateT.set, pure, StateT.pure] at hrun
        injection hrun with hr_eq _; rw [← ht_eq, ← hr_eq] at ht_nn; exact absurd rfl ht_nn
      · split at hrun
        · injection hrun with hr_eq _; rw [← ht_eq, ← hr_eq] at ht_nn; exact absurd rfl ht_nn
        · simp only [bind, StateT.bind, pure, StateT.pure] at hrun
          injection hrun with hr_eq _; rw [← ht_eq, ← hr_eq] at ht_nn; exact absurd rfl ht_nn
    · simp only [hc2, Bool.false_eq_true, ↓reduceIte, hsr1] at hrun
      have hnsingle : (StartRule.file == StartRule.single) = false := rfl
      simp only [hnsingle, Bool.false_eq_true, ↓reduceIte] at hrun
      injection hrun with hres_eq hq1_eq'
      subst hq1_eq'
      have ht_res : res = t := hres_eq.trans ht_eq
      subst ht_res
      obtain ⟨hq1_ei, hend⟩ := r0_ei_and_endmarker hcall ht_nn rfl rfl hrp0
      have hgood : GoodTokens q1 := TokStreamInv.goodTokens_of_endmarker hrq1.inv herr hend
      have hvp0 : ValidState q1 p0 :=
        ⟨hrp0, ⟨hrp0.inv.2.1, fun i _ _ _ hx => by simp [p0, parserNew] at hx⟩,
         fun i _ _ _ hx => by simp [p0, parserNew] at hx⟩
      have ⟨_, hvr⟩ := (valid_all q1 hgood fuel).2.2.2.2.2.2 0 p0 isReachable_zero hvp0
        (by rw [hcall]; exact TokGrows.refl q1) (by rw [hcall]; exact hq1_ei) (by rw [hcall]; exact herr)
      rw [hcall] at hvr; dsimp only at hvr
      rcases hvr with hbad | ⟨_, _, hmod, _, _⟩
      · exact absurd hbad ht_nn
      · rw [ruleSort_zero] at hmod
        exact validModule_validate hmod

end PyLean.PyGrammar.Peg

