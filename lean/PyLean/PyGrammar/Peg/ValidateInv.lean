import PyLean.PyGrammar.Peg.ValidateCheck

set_option maxHeartbeats 4000000

/-!
State-preservation invariant (`runInv_all`), backward `TokGrows` transfer lemmas, `EnvSpans`
incremental builders, and token-reader validity lemmas for `ValidateProof.lean`.
-/

namespace PyLean.PyGrammar.Peg

open Lexer Check

private theorem id_pure {α : Type} (a : α) : (pure a : Id α) = a := rfl
private theorem id_bind {α β : Type} (a : Id α) (f : α → Id β) : (a >>= f : Id β) = f a := rfl

/-! ### Part 1: `TokStreamInv` updates, `MemoBounds`, and `RunInv` -/

theorem tokStreamInv_setMark {p : PS} (h : TokStreamInv p) {m : Nat} (hm : m ≤ p.tokens.size) :
    TokStreamInv { p with mark := m } :=
  ⟨h.1, hm, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

theorem tokStreamInv_with_level {p : PS} (h : TokStreamInv p) (lvl : Nat) :
    TokStreamInv { p with level := lvl } := h

theorem tokStreamInv_with_cir {p : PS} (h : TokStreamInv p) (b : Bool) :
    TokStreamInv { p with callInvalidRules := b } := h

theorem tokStreamInv_with_memo {p : PS} (h : TokStreamInv p)
    {mm : Array (List (Nat × Ast × Nat))} (hsz : mm.size = p.memo.size) :
    TokStreamInv { p with memo := mm } :=
  ⟨h.1.trans hsz.symm, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

/-- Every memo entry's saved mark lies within `p.fill`. -/
def MemoBounds (p : PS) : Prop :=
  ∀ i entry, entry ∈ p.memo.getD i [] → entry.2.2 ≤ p.fill

theorem memoBounds_of_step {p q : PS} (hs : Step p q) (hb : MemoBounds p) : MemoBounds q := by
  intro i entry hmem
  rw [hs.memo i] at hmem
  exact Nat.le_trans (hb i entry hmem) hs.grows.toks.le

theorem memoBounds_insert {p : PS} (hb : MemoBounds p) (hm : p.mark ≤ p.fill)
    (mark ty : Nat) (v : Ast) :
    MemoBounds (insertMemo mark ty v p).2 := by
  intro i entry hx
  have hx' : entry ∈ (p.memo.modify mark fun l => (ty, v, p.mark) :: l).getD i [] := hx
  rcases mem_modify _ _ _ _ _ hx' with h1 | ⟨_, h2⟩
  · exact hb i entry h1
  · rcases List.mem_cons.mp h2 with rfl | h3
    · exact hm
    · exact hb mark entry h3

theorem memoBounds_update {p : PS} (hb : MemoBounds p) (hm : p.mark ≤ p.fill)
    (mark ty : Nat) (v : Ast) :
    MemoBounds (updateMemo mark ty v p).2 := by
  intro i entry hx
  have hx' : entry ∈ (p.memo.modify mark fun l =>
      if l.any (fun m => m.1 == ty) then
        l.map fun m => if m.1 == ty then (ty, v, p.mark) else m
      else (ty, v, p.mark) :: l).getD i [] := hx
  rcases mem_modify _ _ _ _ _ hx' with h1 | ⟨_, h2⟩
  · exact hb i entry h1
  · split at h2
    · obtain ⟨y, hy, hxy⟩ := List.mem_map.mp h2
      split at hxy
      · subst hxy; exact hm
      · subst hxy; exact hb mark y hy
    · rcases List.mem_cons.mp h2 with rfl | h3
      · exact hm
      · exact hb mark entry h3

/-- Global parser state invariant preserved across the entire parse of `.file` with `cfg.nfkc = []`. -/
structure RunState (p : PS) : Prop where
  inv : TokStreamInv p
  mb : MemoBounds p
  cir : p.callInvalidRules = false
  nfkc : p.cfg.nfkc = []

/-- Preservation of `RunState` and error monotonicity between two parser states. -/
structure RunInv (p q : PS) : Prop where
  state : RunState p → RunState q
  errMono : RunState p → p.tok.err.isSome = true → q.tok.err.isSome = true

theorem RunInv.refl (p : PS) : RunInv p p := ⟨id, fun _ h => h⟩

theorem RunInv.trans {p q r : PS} (a : RunInv p q) (b : RunInv q r) : RunInv p r :=
  ⟨fun h => b.state (a.state h), fun h herr => b.errMono (a.state h) (a.errMono h herr)⟩

theorem RunInv.ofStepInv {p q : PS} (hs : Step p q) (hi : InvStep p q) : RunInv p q :=
  ⟨fun h => ⟨hi.inv h.inv, memoBounds_of_step hs h.mb, hi.cir.trans h.cir, hi.nfkc.trans h.nfkc⟩,
   fun h herr => hi.errMono h.inv herr⟩

theorem RunInv.setMark {p q : PS} (h : RunInv p q) (m : Nat)
    (hm : RunState p → m ≤ q.fill) : RunInv p { q with mark := m } :=
  ⟨fun hr => let hq := h.state hr; ⟨tokStreamInv_setMark hq.inv (hm hr), hq.mb, hq.cir, hq.nfkc⟩,
   h.errMono⟩

theorem err_none_of_runInv {p q : PS} (hr : RunState p) (hi : RunInv p q)
    (hq : q.tok.err = none) : p.tok.err = none := by
  cases hp : p.tok.err with
  | none => rfl
  | some e =>
    have h1 := hi.errMono hr (by simp [hp])
    rw [hq] at h1; cases h1

theorem invFrame_stackOverflow : InvFrame stackOverflow := by
  unfold stackOverflow; inv_frame

private theorem invFrame_mod_level (f : Nat → Nat) :
    InvFrame (modify (fun p : PS => { p with level := f p.level }) : PM Unit) :=
  InvFrame.modify_ _ (fun _ h => tokStreamInv_with_level h _) (fun _ => rfl) (fun _ _ h => h) (fun _ => rfl)

theorem invFrame_addLevel : InvFrame addLevel := by
  unfold addLevel
  refine InvFrame.bind InvFrame.get fun p0 =>
    InvFrame.bind (invFrame_mod_level (· + 1)) fun _ => ?_
  by_cases h : (p0.level == MAXSTACK) = true
  · simp only [h, ↓reduceIte]; exact invFrame_stackOverflow
  · simp only [h, Bool.false_eq_true, ↓reduceIte]; exact InvFrame.pure ()

theorem invFrame_retLevel (v : Ast) : InvFrame (retLevel v) := by
  unfold retLevel subLevel
  exact InvFrame.bind (invFrame_mod_level (· - 1)) fun _ => InvFrame.pure v

theorem invFrame_outOfFuel : InvFrame outOfFuel := by
  unfold outOfFuel; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_evalA _ _ _)

theorem invFrame_altResult (a : Alt) (g : Bool) (env : Array Ast) (st : Int × Int) :
    InvFrame (altResult a g env st) := by
  unfold altResult
  inv_frame

theorem invFrame_startLocation (m : Nat) : InvFrame (startLocation m) := by
  intro p; unfold startLocation; dsimp only
  split <;> exact invFrame_ensureToken p

theorem invFrame_newIdentifier (bs : List Nat) : InvFrame (newIdentifier bs) := by
  unfold newIdentifier; inv_frame

theorem invFrame_nameFromToken (x : Ast) : InvFrame (nameFromToken x) := by
  intro p; unfold nameFromToken; dsimp only
  split
  · rename_i t
    have h := invFrame_newIdentifier t.bytes p
    split
    · exact h.trans ⟨fun hi => tokStreamInv_with_ei hi true, rfl, fun _ h => h, rfl⟩
    · exact h
  · exact InvStep.refl p

theorem invFrame_numberFromToken (x : Ast) : InvFrame (numberFromToken x) := by
  intro p; unfold numberFromToken
  split
  · rename_i t
    split
    · exact InvStep.trans ⟨fun hi => tokStreamInv_with_ei hi true, rfl, fun _ h => h, rfl⟩
        (invFrame_raiseError0 _ _ _)
    · split
      · exact InvStep.refl p
      · exact InvStep.trans ⟨fun hi => tokStreamInv_with_ei hi true, rfl, fun _ h => h, rfl⟩
          (invFrame_raiseErrorKnownLocation _ _ _ _ _ _ _)
  · exact InvStep.refl p

theorem ensureToken_true_lt {p : PS} (hm : p.mark ≤ p.fill) (h : (ensureToken p).1 = true) :
    (ensureToken p).2.mark < (ensureToken p).2.fill := by
  rw [ensureToken_eq] at h ⊢
  by_cases heq : p.mark == p.fill
  · simp only [heq, ↓reduceIte] at h ⊢
    by_cases hlt : (fillToken p).1 < 0
    · simp only [hlt, ↓reduceIte] at h; cases h
    · simp only [hlt, ↓reduceIte]
      have hfs := frame_fillToken p
      have hpush := pushToken_fields p
      have hle : p.fill + 1 ≤ (fillToken p).2.fill := by
        rw [fillToken_step]; dsimp only
        have hp : (pushToken p).1.fill = p.fill + 1 := hpush.2.1
        split
        · split
          · have h1 := (frame_raiseDecodeError (pushToken p).1).grows.toks.le
            simp only [PS.fill] at hp h1 ⊢; omega
          · have h1 := (frame_tokenizerError (pushToken p).1).grows.toks.le
            simp only [PS.fill] at hp h1 ⊢; omega
        · simp only [PS.fill] at hp ⊢; omega
      rw [hfs.mark]
      have heq' : p.mark = p.fill := by simpa using heq
      omega
  · simp only [heq, Bool.false_eq_true, ↓reduceIte]
    have hne : p.mark ≠ p.fill := by simpa using heq
    omega

theorem runInv_expectToken (ty : Nat) (p : PS) : RunInv p (expectToken ty p).2 := by
  rw [expectToken_eq]
  have he := RunInv.ofStepInv (frame_ensureToken p) (invFrame_ensureToken p)
  cases h1 : (ensureToken p).1 with
  | false => simp only [Bool.false_eq_true, ↓reduceIte]; exact he
  | true =>
    simp only [↓reduceIte]
    unfold takeToken; dsimp only
    split
    · exact he
    · exact he.setMark _ fun hr => by
        have hlt := ensureToken_true_lt hr.inv.2.1 h1
        omega

theorem expectToken_nfkc (ty : Nat) (p : PS) : (expectToken ty p).2.cfg.nfkc = p.cfg.nfkc := by
  rw [expectToken_eq]
  have h1 := (invFrame_ensureToken p).nfkc
  cases (ensureToken p).1 with
  | false => exact h1
  | true =>
    dsimp only [↓reduceIte, takeToken]
    by_cases hty : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).type != ty) = true
    · simp only [hty, ↓reduceIte]; exact h1
    · simp only [hty, Bool.false_eq_true, ↓reduceIte]; exact h1

theorem nameToken_eq (p : PS) :
    nameToken p = nameFromToken (expectToken TokKind.NAME.num p).1 (expectToken TokKind.NAME.num p).2 := by
  unfold nameToken; simp only [bind, StateT.bind]; cases expectToken TokKind.NAME.num p; rfl

theorem numberToken_eq (p : PS) :
    numberToken p = numberFromToken (expectToken TokKind.NUMBER.num p).1 (expectToken TokKind.NUMBER.num p).2 := by
  unfold numberToken; simp only [bind, StateT.bind]; cases expectToken TokKind.NUMBER.num p; rfl

theorem runInv_nameToken (p : PS) : RunInv p (nameToken p).2 := by
  rw [nameToken_eq]
  exact (runInv_expectToken TokKind.NAME.num p).trans
    (RunInv.ofStepInv (frame_nameFromToken _ _) (invFrame_nameFromToken _ _))

theorem runInv_numberToken (p : PS) : RunInv p (numberToken p).2 := by
  rw [numberToken_eq]
  exact (runInv_expectToken TokKind.NUMBER.num p).trans
    (RunInv.ofStepInv (frame_numberFromToken _ _) (invFrame_numberFromToken _ _))

theorem runInv_softKeywordToken (p : PS) : RunInv p (softKeywordToken p).2 := by
  unfold softKeywordToken; dsimp only
  have he := runInv_expectToken TokKind.NAME.num p
  split
  · split
    · exact he.trans (RunInv.ofStepInv (frame_nameFromToken _ _) (invFrame_nameFromToken _ _))
    · exact he
  · exact he

theorem runInv_expectSoftKeyword (kw : List Nat) (p : PS) :
    RunInv p (expectSoftKeyword kw p).2 := by
  unfold expectSoftKeyword; dsimp only
  have he := RunInv.ofStepInv (frame_ensureToken p) (invFrame_ensureToken p)
  split
  · exact he
  · split
    · exact he
    · split
      · exact he
      · exact he.trans (runInv_nameToken _)

theorem runInv_forcedToken (ty : Nat) (s : String) (p : PS) :
    RunInv p (forcedToken ty s p).2 := by
  unfold forcedToken; dsimp only
  split
  · exact RunInv.refl p
  · have he := RunInv.ofStepInv (frame_ensureToken p) (invFrame_ensureToken p)
    cases h1 : (ensureToken p).1 with
    | false => simp only [Bool.not_false, ↓reduceIte]; exact he
    | true =>
      simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
      split
      · exact he.trans (RunInv.ofStepInv (frame_raiseRange _ _ _ _ _) (invFrame_raiseRange _ _ _ _ _))
      · exact he.setMark _ fun hr => by
          have hlt := ensureToken_true_lt hr.inv.2.1 h1
          omega

theorem runInv_forcedResult (res : Ast) (s : String) (p : PS) :
    RunInv p (forcedResult res s p).2 := by
  unfold forcedResult
  split
  · exact RunInv.refl p
  · cases res with
    | null => exact RunInv.ofStepInv (frame_raiseError _ _ _ p) (invFrame_raiseError _ _ _ p)
    | _ => exact RunInv.refl p

theorem runInv_isMemoized (ty : Nat) (p : PS) : RunInv p (isMemoized ty p).2 := by
  rw [isMemoized_eq]
  have he := RunInv.ofStepInv (frame_ensureToken p) (invFrame_ensureToken p)
  split
  · unfold memoLookup
    cases hf : ((ensureToken p).2.memo.getD (ensureToken p).2.mark []).find? (fun m => m.1 == ty) with
    | none => exact he
    | some entry =>
      have hmem := List.mem_of_find?_eq_some hf
      exact he.setMark entry.2.2 fun hr => (he.state hr).mb _ entry hmem
  · exact he

theorem runInv_ruleStart (r : Rule) (p : PS) : RunInv p (ruleStart r p).2 := by
  unfold ruleStart
  split
  · have h := RunInv.ofStepInv (frame_startLocation p.mark p) (invFrame_startLocation p.mark p)
    dsimp only; split <;> exact h
  · exact RunInv.refl p

theorem runInv_rulePrologue (id : Nat) (r : Rule) (p : PS) :
    RunInv p (rulePrologue id r p).2 := by
  rw [prologue_eq]
  have h1 := RunInv.ofStepInv (frame_addLevel p) (invFrame_addLevel p)
  split
  · exact h1
  · have h2 : RunInv (addLevel p).2
        (if r.memo then isMemoized (1000 + id) (addLevel p).2 else (none, (addLevel p).2)).2 := by
      split
      · exact runInv_isMemoized (1000 + id) _
      · exact RunInv.refl _
    split
    · exact h1.trans h2
    · exact (h1.trans h2).trans (runInv_ruleStart r _)

theorem runInv_insertMemo (mark ty : Nat) (v : Ast) (p : PS) :
    RunInv p (insertMemo mark ty v p).2 :=
  ⟨fun hr => ⟨tokStreamInv_with_memo hr.inv (by simp [insertMemo]),
      memoBounds_insert hr.mb hr.inv.2.1 mark ty v, hr.cir, hr.nfkc⟩,
   fun _ herr => herr⟩

theorem runInv_updateMemo (mark ty : Nat) (v : Ast) (p : PS) :
    RunInv p (updateMemo mark ty v p).2 :=
  ⟨fun hr => ⟨tokStreamInv_with_memo hr.inv (by simp [updateMemo]),
      memoBounds_update hr.mb hr.inv.2.1 mark ty v, hr.cir, hr.nfkc⟩,
   fun _ herr => herr⟩

theorem runInv_loopFinish (r : Rule) (res : List Ast × Nat × Bool × Bool) (p : PS)
    (hm : RunState p → res.2.1 ≤ p.fill) : RunInv p (loopFinish r res p).2 := by
  unfold loopFinish; dsimp only
  split
  · exact RunInv.ofStepInv (frame_retLevel .null p) (invFrame_retLevel .null p)
  · have hmk : RunInv p { p with mark := res.2.1 } := (RunInv.refl p).setMark res.2.1 hm
    split
    · exact hmk.trans (RunInv.ofStepInv (frame_retLevel .null _) (invFrame_retLevel .null _))
    · split
      · exact hmk.trans (RunInv.ofStepInv (frame_retLevel .null _) (invFrame_retLevel .null _))
      · exact hmk.trans (RunInv.ofStepInv (frame_retLevel _ _) (invFrame_retLevel _ _))

def RICall (f : Nat) : Prop := ∀ c p, RunInv p (runCall f c p).2
def RIItems (f : Nat) : Prop := ∀ items env cut p, RunInv p (runItems f items env cut p).2
def RIAlts (f : Nat) : Prop :=
  ∀ alts g mark st p, (RunState p → mark ≤ p.fill) → RunInv p (runAlts f alts g mark st p).2
def RILoop (f : Nat) : Prop :=
  ∀ a mark st acc p, (RunState p → mark ≤ p.fill) →
    RunInv p (runLoop f a mark st acc p).2 ∧
    (RunState p → (runLoop f a mark st acc p).1.2.1 ≤ (runLoop f a mark st acc p).2.fill)
def RIBody (f : Nat) : Prop := ∀ id p, RunInv p (ruleBody f id (ruleOf id) p).2
def RIGrow (f : Nat) : Prop :=
  ∀ id mark resmark res p, (RunState p → mark ≤ p.fill) → (RunState p → resmark ≤ p.fill) →
    RunInv p (growSeed f id (ruleOf id) mark resmark res p).2
def RIRule (f : Nat) : Prop := ∀ id p, RunInv p (callRule f id p).2

theorem runInv_all (f : Nat) :
    RICall f ∧ RIItems f ∧ RIAlts f ∧ RILoop f ∧ RIBody f ∧ RIGrow f ∧ RIRule f := by
  induction f with
  | zero =>
    have hout : ∀ p, RunInv p (outOfFuel p).2 :=
      fun p => RunInv.ofStepInv (frame_outOfFuel p) (invFrame_outOfFuel p)
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro c p; simp only [runCall]; exact hout p
    · intro items env cut p; simp only [runItems]; exact hout p
    · intro alts g mark st p _; simp only [runAlts]; exact hout p
    · intro a mark st acc p hm; simp only [runLoop]
      exact ⟨hout p, fun hr => Nat.le_trans (hm hr) (frame_outOfFuel p).grows.toks.le⟩
    · intro id p; simp only [ruleBody]; exact hout p
    · intro id mark resmark res p _ _; simp only [growSeed]; exact hout p
    · intro id p; simp only [callRule]; exact hout p
  | succ f ih =>
    obtain ⟨hc, hi, ha, hl, hb, hg, hr⟩ := ih
    have hsound := sound_all f
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro c p
      cases c with
      | tok ty => simp only [runCall]; exact runInv_expectToken ty p
      | name => simp only [runCall]; exact runInv_nameToken p
      | number => simp only [runCall]; exact runInv_numberToken p
      | string => simp only [runCall]; exact runInv_expectToken TokKind.STRING.num p
      | softKeywordToken => simp only [runCall]; exact runInv_softKeywordToken p
      | softKw s => simp only [runCall]; exact runInv_expectSoftKeyword s p
      | forcedTok ty s => simp only [runCall]; exact runInv_forcedToken ty s p
      | forcedRule id s => simp only [runCall]; exact (hr id p).trans (runInv_forcedResult _ s _)
      | rule id => simp only [runCall]; exact hr id p
    · intro items env cut p
      cases items with
      | nil => simp only [runItems]; exact RunInv.refl p
      | cons it rest =>
        cases it with
        | call c =>
          simp only [runItems]
          have h1 := hc c p
          split
          · exact h1.trans (hi rest _ _ _)
          · exact h1
        | opt c =>
          simp only [runItems]
          have h1 := hc c p
          split
          · exact h1
          · exact h1.trans (hi rest _ _ _)
        | look pos c =>
          simp only [runItems]
          have h1 := hc c p
          have hle := (hsound.1 (fun _ => default) c p).grows.toks.le
          have h1' := h1.setMark p.mark fun hst => Nat.le_trans hst.inv.2.1 hle
          split
          · exact h1'.trans (hi rest _ _ _)
          · exact h1'
        | cut => simp only [runItems]; exact hi rest _ _ p
    · intro alts g mark st p hm
      cases alts with
      | nil => simp only [runAlts]; exact RunInv.refl p
      | cons a rest =>
        simp only [runAlts]
        split
        · exact ha rest g mark st p hm
        · split
          · exact RunInv.refl p
          · have h1 := hi a.items #[] false p
            have hle := (hsound.2.1 (fun _ => default) a.items #[] false p).grows.toks.le
            split
            · exact h1.trans (RunInv.ofStepInv (frame_altResult a g _ st _) (invFrame_altResult a g _ st _))
            · have h1' := h1.setMark mark fun hst => Nat.le_trans (hm hst) hle
              split
              · exact h1'
              · exact h1'.trans (ha rest g mark st _ fun hst => hst.inv.2.1)
    · intro a mark st acc p hm
      simp only [runLoop]
      have h1 := hi a.items #[] false p
      have hle := (hsound.2.1 (fun _ => default) a.items #[] false p).grows.toks.le
      split
      · rename_i env _
        have hs := frame_altResult a false env st (runItems f a.items #[] false p).2
        have h2 := h1.trans (RunInv.ofStepInv hs (invFrame_altResult a false env st _))
        split
        · rename_i v _
          let q2 := (altResult a false env st (runItems f a.items #[] false p).2).2
          have hrec := hl a q2.mark st (v :: acc) q2 fun hst => hst.inv.2.1
          exact ⟨h2.trans hrec.1, fun hst => hrec.2 (h2.state hst)⟩
        · exact ⟨h2, fun hst => Nat.le_trans (hm hst) (Nat.le_trans hle hs.grows.toks.le)⟩
      · exact ⟨h1, fun hst => Nat.le_trans (hm hst) hle⟩
    · intro id p
      simp only [ruleBody]
      have hp := runInv_rulePrologue id (ruleOf id) p
      have hin := prologue_inr id (ruleOf id) p
      generalize rulePrologue id (ruleOf id) p = E at hp hin ⊢
      obtain ⟨ev, s⟩ := E; dsimp only at hp hin ⊢
      cases ev with
      | inl v => exact hp.trans (RunInv.ofStepInv (frame_retLevel v s) (invFrame_retLevel v s))
      | inr x =>
        obtain ⟨hx1, hs_step⟩ := hin x rfl
        have hmx : RunState s → x.1 ≤ s.fill := fun hst => by
          have := hst.inv.2.1; rw [hs_step.mark, ← hx1] at this; exact this
        cases hk : (ruleOf id).kind with
        | normal | gather =>
          dsimp only
          have h2 := hp.trans (ha (ruleOf id).alts ((ruleOf id).kind == .gather) x.1 x.2 s hmx)
          rw [hk] at h2
          generalize runAlts f (ruleOf id).alts _ x.1 x.2 s = A at h2 ⊢
          obtain ⟨av, ast⟩ := A; dsimp only at h2 ⊢
          cases av with
          | none => exact h2.trans (RunInv.ofStepInv (frame_retLevel .null ast) (invFrame_retLevel .null ast))
          | some v =>
            have h3 : RunInv p (if (ruleOf id).memo then (insertMemo x.1 (1000 + id) v ast).2 else ast) := by
              split
              · exact h2.trans (runInv_insertMemo x.1 (1000 + id) v ast)
              · exact h2
            exact h3.trans (RunInv.ofStepInv (frame_retLevel v _) (invFrame_retLevel v _))
        | loop0 | loop1 =>
          dsimp only
          split
          · exact hp.trans (RunInv.ofStepInv (frame_retLevel .null s) (invFrame_retLevel .null s))
          · have h2 := hl ((ruleOf id).alts.headD default) x.1 x.2 [] s hmx
            refine ⟨fun hst => ?_, fun hst herr => ?_⟩
            · have hs1 := hp.state hst
              exact (runInv_loopFinish (ruleOf id) _ _ (fun _ => h2.2 hs1)).state (h2.1.state hs1)
            · have hs1 := hp.state hst
              exact (runInv_loopFinish (ruleOf id) _ _ (fun _ => h2.2 hs1)).errMono
                (h2.1.state hs1) (h2.1.errMono hs1 (hp.errMono hst herr))
    · intro id mark resmark res p hmk hrmk
      simp only [growSeed]
      let q0 := { (updateMemo mark (1000 + id) res p).2 with mark := mark }
      have h1 : RunInv p q0 := (runInv_updateMemo mark (1000 + id) res p).setMark mark hmk
      have h2 := h1.trans (hb id q0)
      have hle : p.fill ≤ (ruleBody f id (ruleOf id) q0).2.fill :=
        (hsound.2.2.2.2.1 (fun _ => default) id q0).grows.toks.le
      split
      · exact h2.trans (RunInv.ofStepInv (frame_retLevel .null _) (invFrame_retLevel .null _))
      · split
        · have h3 := h2.setMark resmark fun hst => Nat.le_trans (hrmk hst) hle
          exact h3.trans (RunInv.ofStepInv (frame_retLevel res _) (invFrame_retLevel res _))
        · let b := ruleBody f id (ruleOf id) q0
          refine ⟨fun hst => ?_, fun hst herr => ?_⟩
          · have hrec := hg id mark b.2.mark b.1 b.2 (fun _ => Nat.le_trans (hmk hst) hle) (fun hst' => hst'.inv.2.1)
            exact hrec.state (h2.state hst)
          · have hrec := hg id mark b.2.mark b.1 b.2 (fun _ => Nat.le_trans (hmk hst) hle) (fun hst' => hst'.inv.2.1)
            exact hrec.errMono (h2.state hst) (h2.errMono hst herr)
    · intro id p
      simp only [callRule]
      split
      · have h1 := (RunInv.ofStepInv (frame_addLevel p) (invFrame_addLevel p)).trans
            (runInv_isMemoized (1000 + id) (addLevel p).2)
        split
        · exact h1.trans (RunInv.ofStepInv (frame_retLevel _ _) (invFrame_retLevel _ _))
        · exact h1.trans (hg id _ _ .null _ (fun hst => hst.inv.2.1) (fun hst => hst.inv.2.1))
      · split
        · have h0 : RunInv p { p with callInvalidRules := false } :=
            ⟨fun hr => ⟨tokStreamInv_with_cir hr.inv false, hr.mb, rfl, hr.nfkc⟩, fun _ h => h⟩
          have h1 := h0.trans (hb id { p with callInvalidRules := false })
          exact ⟨fun hr => let hq := h1.state hr
            ⟨tokStreamInv_with_cir hq.inv p.callInvalidRules, hq.mb, hr.cir, hq.nfkc⟩, h1.errMono⟩
        · exact hb id p

/-! ### Part 2: Backward `TokGrows` transfer, `EnvSpans` builders, and `itemsEnv` equations -/

theorem LocInSpan.of_tokGrows_back {p q : PS} (hg : TokGrows p q) {lo hi : Nat}
    (hhi : hi ≤ p.fill) {l : Loc} (h : LocInSpan q lo hi l) : LocInSpan p lo hi l := by
  obtain ⟨hv, i, j, h1, h2, h3, _, h5, h6, h7, h8⟩ := h
  have hj : j < p.fill := Nat.lt_of_lt_of_le h3 hhi
  have hi' : i < p.fill := Nat.lt_of_le_of_lt h2 hj
  have hsi : q.tokenAt i = p.tokenAt i := hg.same i hi'
  have hsj : q.tokenAt j = p.tokenAt j := hg.same j hj
  rw [hsi] at h5 h7
  rw [hsj] at h6 h8
  exact ⟨hv, i, j, h1, h2, h3, hj, h5, h6, h7, h8⟩

theorem OrderedConsts.of_tokGrows_back {p q : PS} (hg : TokGrows p q) {lo hi : Nat}
    (hhi : hi ≤ p.fill) {xs : List Ast} (h : OrderedConsts q lo hi xs) :
    OrderedConsts p lo hi xs :=
  ⟨fun x hx hc => (h.1 x hx hc).of_tokGrows_back hg hhi,
   fun i j hij hi' hj' hci hcj => (h.2 i j hij hi' hj' hci hcj).of_tokGrows_back hg hhi⟩

theorem LocSpanInv.of_tokGrows_back {p q : PS} (hg : TokGrows p q) {lo hi : Nat}
    (hhi : hi ≤ p.fill) {v : Ast} (h : LocSpanInv q lo hi v) : LocSpanInv p lo hi v :=
  ⟨fun t ht hnw => (h.1 t ht hnw).of_tokGrows_back hg hhi,
   fun fs l heq => (h.2.1 fs l heq).of_tokGrows_back hg hhi,
   fun fs l heq => (h.2.2.1 fs l heq).of_tokGrows_back hg hhi,
   fun vs rest l heq => (h.2.2.2.1 vs rest l heq).of_tokGrows_back hg hhi,
   fun vs rest l heq => (h.2.2.2.2.1 vs rest l heq).of_tokGrows_back hg hhi,
   fun e m heq => (h.2.2.2.2.2 e m heq).of_tokGrows_back hg hhi⟩

theorem OrderedSeqInv.of_tokGrows_back {p q : PS} (hg : TokGrows p q) {lo hi : Nat}
    (hhi : hi ≤ p.fill) {v : Ast} (h : OrderedSeqInv q lo hi v) : OrderedSeqInv p lo hi v :=
  fun xs hxs => (h xs hxs).of_tokGrows_back hg hhi

theorem EnvSpans.of_tokGrows_back {p q : PS} (hg : TokGrows p q) {lo hi : Nat}
    (hhi : hi ≤ p.fill) {env : Array Ast} {sorts : List PegSort} {ords : List Bool}
    (h : EnvSpans q lo hi env sorts ords) : EnvSpans p lo hi env sorts ords := by
  obtain ⟨spans, hlen, hslen, hb, ho, hv, hloc, hord⟩ := h
  refine ⟨spans, hlen, hslen, hb, ho, hv, fun i hi' => ?_, fun i hi' ho' => ?_⟩
  · have hbi := hb i (by omega)
    exact (hloc i hi').of_tokGrows_back hg (Nat.le_trans hbi.2.2 hhi)
  · have hbi := hb i (by omega)
    exact (hord i hi' ho').of_tokGrows_back hg (Nat.le_trans hbi.2.2 hhi)

theorem EnvSpans.empty (p : PS) (lo : Nat) : EnvSpans p lo lo #[] [] [] :=
  ⟨#[], rfl, rfl, fun _ h => by simp at h, fun _ _ h => by simp at h,
   fun _ h => by simp at h, fun _ h => by simp at h, fun _ h => by simp at h⟩

theorem EnvSpans.widen_hi {p : PS} {lo hi hi' : Nat} {env : Array Ast}
    {sorts : List PegSort} {ords : List Bool} (hle : hi ≤ hi')
    (h : EnvSpans p lo hi env sorts ords) : EnvSpans p lo hi' env sorts ords := by
  obtain ⟨spans, hlen, hslen, hb, ho, hv, hloc, hord⟩ := h
  exact ⟨spans, hlen, hslen,
    fun i hi'' => let b := hb i hi''; ⟨b.1, b.2.1, Nat.le_trans b.2.2 hle⟩,
    ho, hv, hloc, hord⟩

theorem EnvSpans.push {p : PS} {lo hi hi' : Nat} {env : Array Ast}
    {sorts : List PegSort} {ords : List Bool} {v : Ast} {s : PegSort} {o : Bool}
    (hlo : lo ≤ hi) (hle : hi ≤ hi')
    (h : EnvSpans p lo hi env sorts ords)
    (horlen : ords.length = env.size)
    (hv : ValSat s v)
    (hl : LocSpanInv p hi hi' v)
    (ho : o = true → OrderedSeqInv p hi hi' v) :
    EnvSpans p lo hi' (env.push v) (sorts ++ [s]) (ords ++ [o]) := by
  obtain ⟨spans, hlen, hslen, hb, hord_sp, hvs, hlocs, hords⟩ := h
  refine ⟨spans.push (hi, hi'), by simp [hlen], by simp [hslen], ?_, ?_, ?_, ?_, ?_⟩
  · intro i hi''
    simp only [Array.size_push] at hi''
    by_cases hlt : i < spans.size
    · rw [Array.getElem_push_lt hlt]
      have b := hb i hlt
      exact ⟨b.1, b.2.1, Nat.le_trans b.2.2 hle⟩
    · have heq : i = spans.size := by omega
      subst heq; rw [Array.getElem_push_eq]
      exact ⟨hlo, hle, Nat.le_refl _⟩
  · intro i j hi'' hj'' hij
    simp only [Array.size_push] at hi'' hj''
    have hlt_i : i < spans.size := by omega
    rw [Array.getElem_push_lt hlt_i]
    by_cases hlt_j : j < spans.size
    · rw [Array.getElem_push_lt hlt_j]; exact hord_sp i j hlt_i hlt_j hij
    · have heq : j = spans.size := by omega
      subst heq; rw [Array.getElem_push_eq]
      exact (hb i hlt_i).2.2
  · intro i hi''
    simp only [Array.size_push] at hi''
    by_cases hlt : i < env.size
    · rw [Array.getElem_push_lt hlt]
      have hget : (sorts ++ [s]).getD i (.opt .bot) = sorts.getD i (.opt .bot) := by
        simp [List.getD_eq_getElem?_getD, List.getElem?_append_left (by omega : i < sorts.length)]
      rw [hget]; exact hvs i hlt
    · have heq : i = env.size := by omega
      subst heq; rw [Array.getElem_push_eq]
      have hget : (sorts ++ [s]).getD env.size (.opt .bot) = s := by
        simp [List.getD_eq_getElem?_getD, List.getElem?_append_right (by omega : sorts.length ≤ env.size), hslen]
      rw [hget]; exact hv
  · intro i hi''
    simp only [Array.size_push] at hi''
    by_cases hlt : i < env.size
    · rw [Array.getElem_push_lt hlt, Array.getElem_push_lt (by omega)]
      exact hlocs i hlt
    · have heq : i = env.size := by omega
      subst heq; rw [Array.getElem_push_eq]
      have hsp : (spans.push (hi, hi'))[env.size]'(by simp [hlen]) = (hi, hi') := by
        simp only [← hlen, Array.getElem_push_eq]
      rw [hsp]; exact hl
  · intro i hi'' ho'
    simp only [Array.size_push] at hi''
    by_cases hlt : i < env.size
    · rw [Array.getElem_push_lt hlt, Array.getElem_push_lt (by omega)]
      have hget : (ords ++ [o]).getD i false = ords.getD i false := by
        simp [List.getD_eq_getElem?_getD, List.getElem?_append_left (by omega : i < ords.length)]
      rw [hget] at ho'
      exact hords i hlt ho'
    · have heq : i = env.size := by omega
      subst heq; rw [Array.getElem_push_eq]
      have hget : (ords ++ [o]).getD env.size false = o := by
        simp [List.getD_eq_getElem?_getD, List.getElem?_append_right (by omega : ords.length ≤ env.size), horlen]
      rw [hget] at ho'
      have hsp : (spans.push (hi, hi'))[env.size]'(by simp [hlen]) = (hi, hi') := by
        simp only [← hlen, Array.getElem_push_eq]
      rw [hsp]; exact ho ho'

theorem itemsEnvAux_append (items : List Item) :
    ∀ ss os hb,
      itemsEnvAux items ss os hb =
        (ss.reverse ++ (itemsEnv items).1, os.reverse ++ (itemsEnv items).2.1, hb || (itemsEnv items).2.2) := by
  induction items with
  | nil =>
    intro ss os hb
    simp [itemsEnv, itemsEnvAux]
  | cons it rest ih =>
    intro ss os hb
    cases it with
    | call c =>
      have h1 : itemsEnvAux (.call c :: rest) ss os hb =
          itemsEnvAux rest ((callSort c).1 :: ss) ((callSort c).2 :: os) (hb || ((callSort c).1 == .bot)) := rfl
      have h2 : itemsEnv (.call c :: rest) =
          itemsEnvAux rest [(callSort c).1] [(callSort c).2] ((callSort c).1 == .bot) := by
        simp [itemsEnv, itemsEnvAux]
      rw [h1, h2, ih ((callSort c).1 :: ss), ih [(callSort c).1]]
      simp [List.reverse_cons, List.append_assoc, Bool.or_assoc]
    | opt c =>
      have h1 : itemsEnvAux (.opt c :: rest) ss os hb =
          itemsEnvAux rest (mkOpt (callSort c).1 :: ss) ((callSort c).2 :: os) hb := rfl
      have h2 : itemsEnv (.opt c :: rest) =
          itemsEnvAux rest [mkOpt (callSort c).1] [(callSort c).2] false := rfl
      rw [h1, h2, ih (mkOpt (callSort c).1 :: ss), ih [mkOpt (callSort c).1]]
      simp [List.reverse_cons, List.append_assoc]
    | look pos c => exact ih ss os hb
    | cut =>
      have h1 : itemsEnvAux (.cut :: rest) ss os hb = itemsEnvAux rest (.any :: ss) (false :: os) hb := rfl
      have h2 : itemsEnv (.cut :: rest) = itemsEnvAux rest [.any] [false] false := rfl
      rw [h1, h2, ih (.any :: ss), ih [.any]]
      simp [List.reverse_cons, List.append_assoc]

theorem itemsEnv_nil : itemsEnv [] = ([], [], false) := rfl

theorem itemsEnv_call (c : Call) (rest : List Item) :
    itemsEnv (.call c :: rest) =
      ((callSort c).1 :: (itemsEnv rest).1, (callSort c).2 :: (itemsEnv rest).2.1,
       ((callSort c).1 == .bot) || (itemsEnv rest).2.2) := by
  have h : itemsEnv (.call c :: rest) =
      itemsEnvAux rest [(callSort c).1] [(callSort c).2] ((callSort c).1 == .bot) := by
    simp [itemsEnv, itemsEnvAux]
  rw [h, itemsEnvAux_append]; simp

theorem itemsEnv_opt (c : Call) (rest : List Item) :
    itemsEnv (.opt c :: rest) =
      (mkOpt (callSort c).1 :: (itemsEnv rest).1, (callSort c).2 :: (itemsEnv rest).2.1,
       (itemsEnv rest).2.2) := by
  have h : itemsEnv (.opt c :: rest) =
      itemsEnvAux rest [mkOpt (callSort c).1] [(callSort c).2] false := rfl
  rw [h, itemsEnvAux_append]; simp

theorem itemsEnv_look (pos : Bool) (c : Call) (rest : List Item) :
    itemsEnv (.look pos c :: rest) = itemsEnv rest := rfl

theorem itemsEnv_cut (rest : List Item) :
    itemsEnv (.cut :: rest) =
      (.any :: (itemsEnv rest).1, false :: (itemsEnv rest).2.1, (itemsEnv rest).2.2) := by
  have h : itemsEnv (.cut :: rest) = itemsEnvAux rest [.any] [false] false := rfl
  rw [h, itemsEnvAux_append]; simp

theorem itemsEnv_lengths (items : List Item) :
    (itemsEnv items).2.1.length = (itemsEnv items).1.length := by
  induction items with
  | nil => rfl
  | cons it rest ih =>
    cases it with
    | call c => rw [itemsEnv_call]; simp [ih]
    | opt c => rw [itemsEnv_opt]; simp [ih]
    | look pos c => rw [itemsEnv_look]; exact ih
    | cut => rw [itemsEnv_cut]; simp [ih]

theorem hasBot_mem_sorts (items : List Item) (h : (itemsEnv items).2.2 = true) :
    .bot ∈ (itemsEnv items).1 := by
  induction items with
  | nil => cases h
  | cons it rest ih =>
    cases it with
    | call c =>
      rw [itemsEnv_call] at h ⊢
      simp only [Bool.or_eq_true, beq_iff_eq] at h
      rcases h with h1 | h2
      · rw [h1]; exact List.mem_cons_self ..
      · exact List.mem_cons_of_mem _ (ih h2)
    | opt c =>
      rw [itemsEnv_opt] at h ⊢
      exact List.mem_cons_of_mem _ (ih h)
    | look pos c =>
      rw [itemsEnv_look] at h ⊢; exact ih h
    | cut =>
      rw [itemsEnv_cut] at h ⊢
      exact List.mem_cons_of_mem _ (ih h)

theorem false_of_hasBot {p : PS} {lo hi : Nat} {env : Array Ast} {items : List Item}
    (henv : EnvSpans p lo hi env (itemsEnv items).1 (itemsEnv items).2.1)
    (hb : (itemsEnv items).2.2 = true) : False := by
  have hmem := hasBot_mem_sorts items hb
  obtain ⟨i, hi', heq⟩ := List.getElem_of_mem hmem
  have hv := henv.var_valSat i
  have hget : (itemsEnv items).1.getD i (.opt .bot) = .bot := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi', Option.getD_some, heq]
  rw [hget] at hv
  exact hv

/-! ### Part 3: Token-reader validity & span lemmas -/

theorem valSat_mkOpt_null (s : PegSort) : ValSat (mkOpt s) .null := by
  cases s <;> exact Or.inl rfl

theorem valSat_mkOpt_some {s : PegSort} {v : Ast} (hv : ValSat s v) : ValSat (mkOpt s) v := by
  cases s with
  | opt s' => exact hv
  | _ => exact Or.inr hv

theorem expectToken_valid {q_end p : PS} (hgood : GoodTokens q_end) (ty : Nat)
    (hm : p.mark ≤ p.fill) (hg : TokGrows (expectToken ty p).2 q_end)
    (hei : (expectToken ty p).2.errorIndicator = false) :
    let r := expectToken ty p
    (r.1 = .null ∧ r.2.mark = p.mark) ∨
      (r.2.mark = p.mark + 1 ∧ p.mark < q_end.fill ∧
       r.1 = .tok (q_end.tokenAt p.mark) ∧ (q_end.tokenAt p.mark).type = ty ∧
       ValSat (if isNonWs ty then .nwTok else .any) r.1 ∧
       LocSpanInv q_end p.mark r.2.mark r.1) := by
  obtain ⟨_, _, ho⟩ := expectToken_step ty p
  rcases ho hei hm with ⟨h1, h2⟩ | ⟨t, h1, h2, h3, h4, h5⟩
  · exact Or.inl ⟨h1, h2⟩
  · right
    have hlt_end : p.mark < q_end.fill := Nat.lt_of_lt_of_le h3 hg.le
    have hsame : q_end.tokenAt p.mark = t := (hg.same p.mark h3).trans h4
    have hty : (q_end.tokenAt p.mark).type = ty := by rw [hsame]; exact h5
    refine ⟨h2, hlt_end, by rw [h1, hsame], hty, ?_, ?_⟩
    · by_cases hnw : isNonWs ty = true
      · simp only [hnw, ↓reduceIte]
        have hloc := (hgood.1 p.mark hlt_end (by rw [hty]; exact hnw)).1
        exact ⟨t, h1, by rw [h5]; exact hnw, by rw [← hsame]; exact hloc⟩
      · simp only [hnw, ↓reduceIte]; trivial
    · refine ⟨fun t' ht' hnw => ?_, by rw [h1]; simp, by rw [h1]; simp,
        by rw [h1]; simp, by rw [h1]; simp, by rw [h1]; simp [rec_]⟩
      rw [h1] at ht'; injection ht' with ht''; subst ht''
      rw [← hsame]
      exact LocInSpan.of_tok hgood (Nat.le_refl _) (by omega) hlt_end (by rw [hsame]; exact hnw)

theorem newIdentifier_valid {p : PS} {bs : List Nat} (hnfkc : p.cfg.nfkc = [])
    (hnn : (newIdentifier bs p).1 ≠ .null) :
    (newIdentifier bs p).1 = .ident (utf8Decode bs) ∧
    ValidIdent (newIdentifier bs p).1 := by
  unfold newIdentifier at hnn ⊢
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get, pure,
    hnfkc, List.find?, ite_self] at hnn ⊢
  cases h1 : ([78, 111, 110, 101] == utf8Decode bs) with
  | true => simp only [h1] at hnn; exact absurd rfl hnn
  | false =>
    simp only [h1] at hnn ⊢
    cases h2 : ([84, 114, 117, 101] == utf8Decode bs) with
    | true => simp only [h2] at hnn; exact absurd rfl hnn
    | false =>
      simp only [h2] at hnn ⊢
      cases h3 : ([70, 97, 108, 115, 101] == utf8Decode bs) with
      | true => simp only [h3] at hnn; exact absurd rfl hnn
      | false =>
        simp only [h3]
        refine ⟨rfl, utf8Decode bs, rfl, ?_, ?_, ?_⟩
        · intro heq; rw [heq] at h1; revert h1; decide
        · intro heq; rw [heq] at h2; revert h2; decide
        · intro heq; rw [heq] at h3; revert h3; decide

theorem nameFromToken_valid {q_end p : PS} (hgood : GoodTokens q_end) {idx : Nat}
    (hlt : idx < q_end.fill) (hty : (q_end.tokenAt idx).type = TokKind.NAME.num)
    (hnfkc : p.cfg.nfkc = []) (hei : (nameFromToken (.tok (q_end.tokenAt idx)) p).2.errorIndicator = false) :
    let r := nameFromToken (.tok (q_end.tokenAt idx)) p
    r.1 = .node .Name [.ident (utf8Decode (q_end.tokenAt idx).bytes), .node .Load [] none]
            (some (tokLoc (q_end.tokenAt idx))) ∧
    ValSat .nameLoad r.1 ∧
    LocSpanInv q_end idx (idx + 1) r.1 := by
  have hnn : (newIdentifier (q_end.tokenAt idx).bytes p).1 ≠ .null := by
    intro hnul
    have he : (nameFromToken (.tok (q_end.tokenAt idx)) p).1 = .null := by
      unfold nameFromToken; dsimp only; rw [hnul]
    have hei' := nameFromToken_ei (q_end.tokenAt idx) p he
    rw [hei'] at hei; cases hei
  obtain ⟨hid_eq, hvid⟩ := newIdentifier_valid hnfkc hnn
  have hnw : isNonWs (q_end.tokenAt idx).type = true := by rw [hty]; decide
  have hloc := LocInSpan.of_tok hgood (Nat.le_refl _) (Nat.lt_succ_self _) hlt hnw
  have hval : (nameFromToken (.tok (q_end.tokenAt idx)) p).1 =
      .node .Name [.ident (utf8Decode (q_end.tokenAt idx).bytes), .node .Load [] none]
        (some (tokLoc (q_end.tokenAt idx))) := by
    unfold nameFromToken; dsimp only; rw [hid_eq]
  refine ⟨hval, ?_, ?_⟩
  · rw [hval]
    exact ⟨.ident (utf8Decode (q_end.tokenAt idx).bytes), tokLoc (q_end.tokenAt idx),
      rfl, hloc.1, by rw [← hid_eq]; exact hvid⟩
  · rw [hval]
    exact LocSpanInv.of_name hloc

theorem numberFromToken_valid {q_end p : PS} (hgood : GoodTokens q_end) {idx : Nat}
    (hlt : idx < q_end.fill) (hty : (q_end.tokenAt idx).type = TokKind.NUMBER.num)
    (hei : (numberFromToken (.tok (q_end.tokenAt idx)) p).2.errorIndicator = false) :
    let r := numberFromToken (.tok (q_end.tokenAt idx)) p
    ValSat .numConst r.1 ∧ LocSpanInv q_end idx (idx + 1) r.1 := by
  have hnw : isNonWs (q_end.tokenAt idx).type = true := by rw [hty]; decide
  have hloc := LocInSpan.of_tok hgood (Nat.le_refl _) (Nat.lt_succ_self _) hlt hnw
  have hnn : (numberFromToken (.tok (q_end.tokenAt idx)) p).1 ≠ .null := by
    intro hnul
    have hei' := numberFromToken_ei (q_end.tokenAt idx) p hnul
    rw [hei'] at hei; cases hei
  unfold numberFromToken at hnn ⊢; dsimp only at hnn ⊢
  split at hnn
  · exact absurd rfl hnn
  · rename_i hfv
    simp only [hfv, Bool.false_eq_true, ↓reduceIte]
    cases hpn : parseNumber (q_end.tokenAt idx).bytes with
    | limit msg => simp only [hpn] at hnn; exact absurd rfl hnn
    | ok c =>
      exact ⟨parseNumber_numConst hpn hloc.1, LocSpanInv.of_constant hloc⟩

theorem nameToken_valid {q_end p : PS} (hgood : GoodTokens q_end)
    (hm : p.mark ≤ p.fill) (hnfkc : p.cfg.nfkc = [])
    (hg : TokGrows (nameToken p).2 q_end) (hei : (nameToken p).2.errorIndicator = false) :
    let r := nameToken p
    (r.1 = .null ∧ r.2.mark = p.mark) ∨
      (r.2.mark = p.mark + 1 ∧ p.mark < q_end.fill ∧
       (q_end.tokenAt p.mark).type = TokKind.NAME.num ∧
       r.1 = .node .Name [.ident (utf8Decode (q_end.tokenAt p.mark).bytes), .node .Load [] none]
               (some (tokLoc (q_end.tokenAt p.mark))) ∧
       ValSat .nameLoad r.1 ∧
       LocSpanInv q_end p.mark r.2.mark r.1) := by
  rw [nameToken_eq] at hg hei ⊢
  have hs := frame_nameFromToken (expectToken TokKind.NAME.num p).1 (expectToken TokKind.NAME.num p).2
  have hg1 : TokGrows (expectToken TokKind.NAME.num p).2 q_end := hs.grows.toks.trans hg
  have hei1 : (expectToken TokKind.NAME.num p).2.errorIndicator = false := hs.grows.err_false hei
  have hnfkc1 : (expectToken TokKind.NAME.num p).2.cfg.nfkc = [] :=
    (expectToken_nfkc TokKind.NAME.num p).trans hnfkc
  rcases expectToken_valid hgood TokKind.NAME.num hm hg1 hei1 with ⟨h1, h2⟩ | ⟨hmk, hlt, htok, hty, _, _⟩
  · left; rw [h1]; exact ⟨rfl, h2⟩
  · right
    rw [htok] at hs hei ⊢
    obtain ⟨hv, hsat, hloc⟩ := nameFromToken_valid hgood hlt hty hnfkc1 hei
    have hmk' : (nameFromToken (.tok (q_end.tokenAt p.mark)) (expectToken TokKind.NAME.num p).2).2.mark =
        p.mark + 1 := hs.mark.trans hmk
    exact ⟨hmk', hlt, hty, hv, hsat, by rw [hmk']; exact hloc⟩

theorem numberToken_valid {q_end p : PS} (hgood : GoodTokens q_end)
    (hm : p.mark ≤ p.fill) (hg : TokGrows (numberToken p).2 q_end)
    (hei : (numberToken p).2.errorIndicator = false) :
    let r := numberToken p
    (r.1 = .null ∧ r.2.mark = p.mark) ∨
      (r.2.mark = p.mark + 1 ∧ p.mark < q_end.fill ∧
       ValSat .numConst r.1 ∧ LocSpanInv q_end p.mark r.2.mark r.1) := by
  rw [numberToken_eq] at hg hei ⊢
  have hs := frame_numberFromToken (expectToken TokKind.NUMBER.num p).1 (expectToken TokKind.NUMBER.num p).2
  have hg1 := hs.grows.toks.trans hg
  have hei1 := hs.grows.err_false hei
  rcases expectToken_valid hgood TokKind.NUMBER.num hm hg1 hei1 with ⟨h1, h2⟩ | ⟨hmk, hlt, htok, hty, _, _⟩
  · left; rw [h1]; exact ⟨rfl, h2⟩
  · right
    rw [htok] at hs hei ⊢
    obtain ⟨hsat, hloc⟩ := numberFromToken_valid hgood hlt hty hei
    have hmk' := hs.mark.trans hmk
    exact ⟨hmk', hlt, hsat, by rw [hmk']; exact hloc⟩

theorem softKeywordToken_valid {q_end p : PS} (hgood : GoodTokens q_end)
    (hm : p.mark ≤ p.fill) (hnfkc : p.cfg.nfkc = [])
    (hg : TokGrows (softKeywordToken p).2 q_end) (hei : (softKeywordToken p).2.errorIndicator = false) :
    let r := softKeywordToken p
    r.1 = .null ∨
      (r.2.mark = p.mark + 1 ∧ ValSat .nameLoad r.1 ∧ LocSpanInv q_end p.mark r.2.mark r.1) := by
  unfold softKeywordToken at hg hei ⊢; dsimp only at hg hei ⊢
  have hnfkc1 : (expectToken TokKind.NAME.num p).2.cfg.nfkc = [] :=
    (expectToken_nfkc TokKind.NAME.num p).trans hnfkc
  generalize he : expectToken TokKind.NAME.num p = e at hg hei hnfkc1 ⊢
  obtain ⟨ev, es⟩ := e; dsimp only at hg hei hnfkc1 ⊢
  cases ev with
  | tok t =>
    dsimp only at hg hei ⊢
    by_cases hsk : softKeywords.contains t.bytes = true
    · simp only [hsk, ↓reduceIte] at hg hei ⊢
      have hs := frame_nameFromToken (.tok t) es
      have hg1 : TokGrows (expectToken TokKind.NAME.num p).2 q_end := by rw [he]; exact hs.grows.toks.trans hg
      have hei1 : (expectToken TokKind.NAME.num p).2.errorIndicator = false := by rw [he]; exact hs.grows.err_false hei
      rcases expectToken_valid hgood TokKind.NAME.num hm hg1 hei1 with ⟨h1, _⟩ | ⟨hmk, hlt, htok, hty, _, _⟩
      · rw [he] at h1; cases h1
      · rw [he] at hmk htok; dsimp only at hmk htok
        injection htok with hteq; subst hteq
        obtain ⟨_, hsat, hloc⟩ := nameFromToken_valid hgood hlt hty hnfkc1 hei
        have hmk' := hs.mark.trans hmk
        exact Or.inr ⟨hmk', hsat, by rw [hmk']; exact hloc⟩
    · simp only [hsk, Bool.false_eq_true, ↓reduceIte]; exact Or.inl trivial
  | _ => exact Or.inl rfl

theorem expectSoftKeyword_valid {q_end p : PS} (hgood : GoodTokens q_end) (kw : List Nat)
    (hm : p.mark ≤ p.fill) (hnfkc : p.cfg.nfkc = [])
    (hg : TokGrows (expectSoftKeyword kw p).2 q_end)
    (hei : (expectSoftKeyword kw p).2.errorIndicator = false) :
    let r := expectSoftKeyword kw p
    r.1 = .null ∨
      (r.2.mark = p.mark + 1 ∧ ValSat .nameLoad r.1 ∧ LocSpanInv q_end p.mark r.2.mark r.1) := by
  unfold expectSoftKeyword at hg hei ⊢; dsimp only at hg hei ⊢
  have hs := frame_ensureToken p
  have hnfkc1 : (ensureToken p).2.cfg.nfkc = [] := (invFrame_ensureToken p).nfkc.trans hnfkc
  by_cases h1 : (!(ensureToken p).1) = true
  · simp only [h1, ↓reduceIte]; exact Or.inl trivial
  · simp only [h1, Bool.false_eq_true, ↓reduceIte] at hg hei ⊢
    by_cases h2 : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).type != TokKind.NAME.num) = true
    · simp only [h2, ↓reduceIte]; exact Or.inl trivial
    · simp only [h2, Bool.false_eq_true, ↓reduceIte] at hg hei ⊢
      by_cases h3 : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).bytes != kw) = true
      · simp only [h3, ↓reduceIte]; exact Or.inl trivial
      · simp only [h3, Bool.false_eq_true, ↓reduceIte] at hg hei ⊢
        have hm1 : (ensureToken p).2.mark ≤ (ensureToken p).2.fill := by
          rw [hs.mark]; exact Nat.le_trans hm hs.grows.toks.le
        rcases nameToken_valid hgood hm1 hnfkc1 hg hei with ⟨ha, _⟩ | ⟨hmk, _, _, _, hsat, hloc⟩
        · exact Or.inl ha
        · rw [hs.mark] at hmk hloc
          exact Or.inr ⟨hmk, hsat, hloc⟩

theorem forcedToken_valid {q_end p : PS} (hgood : GoodTokens q_end) (ty : Nat) (s : String)
    (hm : p.mark ≤ p.fill) (hg : TokGrows (forcedToken ty s p).2 q_end)
    (hei : (forcedToken ty s p).2.errorIndicator = false) :
    let r := forcedToken ty s p
    r.1 = .null ∨
      (r.2.mark = p.mark + 1 ∧ p.mark < q_end.fill ∧
       r.1 = .tok (q_end.tokenAt p.mark) ∧ (q_end.tokenAt p.mark).type = ty ∧
       ValSat (if isNonWs ty then .nwTok else .any) r.1 ∧
       LocSpanInv q_end p.mark r.2.mark r.1) := by
  unfold forcedToken at hg hei ⊢; dsimp only at hg hei ⊢
  by_cases h0 : p.errorIndicator = true
  · simp only [h0, ↓reduceIte]; exact Or.inl trivial
  · simp only [h0, Bool.false_eq_true, ↓reduceIte] at hg hei ⊢
    have hs := frame_ensureToken p
    cases he1 : (ensureToken p).1 with
    | false => simp only [Bool.not_false, ↓reduceIte]; exact Or.inl trivial
    | true =>
      simp only [he1, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hg hei ⊢
      by_cases hne : (((ensureToken p).2.tokenAt (ensureToken p).2.mark).type != ty) = true
      · simp only [hne, ↓reduceIte]; exact Or.inl trivial
      · simp only [hne, Bool.false_eq_true, ↓reduceIte] at hg hei ⊢
        have hty : ((ensureToken p).2.tokenAt (ensureToken p).2.mark).type = ty := by
          simpa using hne
        have hlt1 := ensureToken_true_lt hm he1
        have hmk1 := hs.mark
        have hlt_end : p.mark < q_end.fill := Nat.lt_of_lt_of_le (by rw [← hmk1]; exact hlt1) hg.le
        have hsame : q_end.tokenAt p.mark = (ensureToken p).2.tokenAt (ensureToken p).2.mark := by
          have h1 := hg.same p.mark (by rw [← hmk1]; exact hlt1)
          change q_end.tokenAt p.mark = (ensureToken p).2.tokenAt p.mark at h1
          rw [hmk1]; exact h1
        have hty_end : (q_end.tokenAt p.mark).type = ty := by rw [hsame]; exact hty
        right
        refine ⟨by simp [hmk1], hlt_end, by rw [hsame], hty_end, ?_, ?_⟩
        · by_cases hnw : isNonWs ty = true
          · simp only [hnw, ↓reduceIte]
            have hloc := (hgood.1 p.mark hlt_end (by rw [hty_end]; exact hnw)).1
            exact ⟨_, rfl, by rw [hty]; exact hnw, by rw [← hsame]; exact hloc⟩
          · simp only [hnw]; trivial
        · refine ⟨fun t' ht' hnw => ?_, by simp, by simp, by simp, by simp, by simp [rec_]⟩
          injection ht' with ht''; subst ht''
          rw [← hsame]
          exact LocInSpan.of_tok hgood (Nat.le_refl _) (by simp [hmk1]) hlt_end (by rw [hsame]; exact hnw)

end PyLean.PyGrammar.Peg
