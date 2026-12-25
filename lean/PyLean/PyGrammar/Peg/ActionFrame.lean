import PyLean.PyGrammar.Peg.ValidSorts
import PyLean.PyGrammar.Peg.Facts

/-!
Preservation of `TokStreamInv`, `callInvalidRules`, `tok.err.isSome`, and `cfg.nfkc` across all
parser actions and helpers (extending `Peg/Frame.lean`), plus small leaf lemmas for `parseNumber`,
`utf8Decode`, and error-raising helpers.
-/

namespace PyLean.PyGrammar.Peg

open Lexer

private theorem id_pure {α : Type} (a : α) : (pure a : Id α) = a := rfl
private theorem id_bind {α β : Type} (a : Id α) (f : α → Id β) : (a >>= f : Id β) = f a := rfl

/-- Extra state-preservation facts across action steps, complementing `Frame.lean`'s `Step`. -/
structure InvStep (p q : PS) : Prop where
  inv : TokStreamInv p → TokStreamInv q
  cir : q.callInvalidRules = p.callInvalidRules
  errMono : TokStreamInv p → p.tok.err.isSome = true → q.tok.err.isSome = true
  nfkc : q.cfg.nfkc = p.cfg.nfkc

theorem InvStep.refl (p : PS) : InvStep p p :=
  ⟨id, rfl, fun _ h => h, rfl⟩

theorem InvStep.trans {p q r : PS} (a : InvStep p q) (b : InvStep q r) : InvStep p r :=
  ⟨fun h => b.inv (a.inv h), b.cir.trans a.cir, fun hi h => b.errMono (a.inv hi) (a.errMono hi h),
   b.nfkc.trans a.nfkc⟩

/-- `f` preserves `InvStep` from every state. -/
def InvFrame {α : Type} (f : PM α) : Prop := ∀ p, InvStep p (f p).2

theorem InvFrame.pure {α : Type} (a : α) : InvFrame (pure a : PM α) := fun p => InvStep.refl p

theorem InvFrame.get : InvFrame (get : PM PS) := fun p => InvStep.refl p

theorem InvFrame.bind {α β : Type} {m : PM α} {k : α → PM β} (hm : InvFrame m)
    (hk : ∀ a, InvFrame (k a)) : InvFrame (m >>= k) :=
  fun p => (hm p).trans (hk (m p).1 (m p).2)

theorem InvFrame.modify_ (f : PS → PS)
    (h1 : ∀ p, TokStreamInv p → TokStreamInv (f p))
    (h2 : ∀ p, (f p).callInvalidRules = p.callInvalidRules)
    (h3 : ∀ p, TokStreamInv p → p.tok.err.isSome = true → (f p).tok.err.isSome = true)
    (h4 : ∀ p, (f p).cfg.nfkc = p.cfg.nfkc) : InvFrame (modify f) :=
  fun p => ⟨h1 p, h2 p, h3 p, h4 p⟩

theorem tokStreamInv_with_warnings {p : PS} (h : TokStreamInv p)
    (w : List (String × String × Int)) :
    TokStreamInv { p with tok := { p.tok with warnings := w } } := by
  obtain ⟨h1, h2, h3, h4, h5, hdisj⟩ := h
  refine ⟨h1, h2, h3, h4, h5, ?_⟩
  rcases hdisj with herr | ⟨⟨⟨hc, h2', h3', h4'⟩, hd⟩, htoks⟩ | hp
  · exact Or.inl herr
  · exact Or.inr (Or.inl ⟨⟨⟨⟨hc.endsNL, hc.noExtra, hc.noTypeComments, hc.noReadline,
      hc.noPrompt, hc.linenoNN, hc.ok⟩, h2', h3', h4'⟩, hd⟩, htoks⟩)
  · exact Or.inr (Or.inr hp)

theorem tokStreamInv_with_ei {p : PS} (h : TokStreamInv p) (b : Bool) :
    TokStreamInv { p with errorIndicator := b } := h

theorem tokStreamInv_with_lastStmt {p : PS} (h : TokStreamInv p) (ls : Int × Int) :
    TokStreamInv { p with lastStmt := ls } := h

theorem tokStreamInv_with_barry_flag {p : PS} (h : TokStreamInv p) (b : Bool) :
    TokStreamInv { p with flagBarry := b, tok := { p.tok with barryAsBdfl := b } } := by
  have hb := tokStreamInv_with_barry h b
  exact hb

theorem invFrame_setErr (e : PyError) : InvFrame (setErr e) := by
  intro p
  unfold setErr
  simp only [modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_pure]
  exact ⟨fun h => tokStreamInv_of_err h h.1 h.2.1 h.2.2.1 rfl rfl rfl rfl,
    rfl, fun _ _ => rfl, rfl⟩

theorem setErr_sets_err (e : PyError) (p : PS) : (setErr e p).2.tok.err.isSome = true := rfl

theorem invFrame_raiseKnownLocation (cls msg : String) (a b c d : Int) :
    InvFrame (raiseKnownLocation cls a b c d msg) := by
  intro p
  unfold raiseKnownLocation
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get, set, StateT.set,
    pure, StateT.pure, id_bind, id_pure]
  by_cases h : (p.errorIndicator && p.errOccurred) = true
  · simp only [h, ↓reduceIte]; exact InvStep.refl p
  · simp only [h, Bool.false_eq_true, ↓reduceIte]
    unfold setErr
    simp only [modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_pure]
    exact ⟨fun hi => tokStreamInv_of_err hi hi.1 hi.2.1 hi.2.2.1 rfl rfl rfl rfl,
      rfl, fun _ _ => rfl, rfl⟩

theorem raiseKnownLocation_sets_err (cls msg : String) (a b c d : Int) (p : PS) :
    (raiseKnownLocation cls a b c d msg p).2.tok.err.isSome = true := by
  unfold raiseKnownLocation
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get, set, StateT.set,
    pure, StateT.pure, id_bind, id_pure]
  by_cases h : (p.errorIndicator && p.errOccurred) = true
  · simp only [h, ↓reduceIte]
    simp only [Bool.and_eq_true, PS.errOccurred] at h
    exact h.2
  · simp only [h, Bool.false_eq_true, ↓reduceIte]
    rfl

theorem invFrame_raiseErrorKnownLocation (cls msg : String) (a b c d : Int) :
    InvFrame (raiseErrorKnownLocation cls a b c d msg) :=
  invFrame_raiseKnownLocation cls msg _ _ _ _

theorem raiseErrorKnownLocation_sets_err (cls msg : String) (a b c d : Int) (p : PS) :
    (raiseErrorKnownLocation cls a b c d msg p).2.tok.err.isSome = true :=
  raiseKnownLocation_sets_err cls msg _ _ _ _ p

theorem invFrame_raiseRange (cls : String) (a b : Ast) (msg : String) :
    InvFrame (raiseRange cls a b msg) :=
  invFrame_raiseErrorKnownLocation cls msg _ _ _ _

theorem raiseRange_sets_err (cls : String) (a b : Ast) (msg : String) (p : PS) :
    (raiseRange cls a b msg p).2.tok.err.isSome = true :=
  raiseErrorKnownLocation_sets_err cls msg _ _ _ _ p

theorem invFrame_raiseAtToken (cls : String) (t : Token) (msg : String) :
    InvFrame (raiseAtToken cls t msg) := by
  unfold raiseAtToken
  exact InvFrame.bind InvFrame.get fun _ => invFrame_raiseKnownLocation cls msg _ _ _ _

theorem raiseAtToken_sets_err (cls : String) (t : Token) (msg : String) (p : PS) :
    (raiseAtToken cls t msg p).2.tok.err.isSome = true := by
  unfold raiseAtToken
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get, id_bind]
  exact raiseKnownLocation_sets_err cls msg _ _ _ _ p

theorem invFrame_raiseError0 (cls msg : String) : InvFrame (raiseError0 cls msg) := by
  intro p
  unfold raiseError0
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure, id_bind, id_pure]
  split
  · exact InvStep.refl p
  · split
    · exact invFrame_raiseKnownLocation cls msg 0 0 0 (-1) p
    · exact invFrame_raiseAtToken cls _ msg p

theorem raiseError0_sets_err (cls msg : String) (p : PS) :
    (raiseError0 cls msg p).2.tok.err.isSome = true := by
  unfold raiseError0
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure, id_bind, id_pure]
  by_cases h1 : (p.errorIndicator && p.errOccurred) = true
  · simp only [h1, ↓reduceIte]
    simp only [Bool.and_eq_true, PS.errOccurred] at h1
    exact h1.2
  · simp only [h1, Bool.false_eq_true, ↓reduceIte]
    split
    · exact raiseKnownLocation_sets_err cls msg 0 0 0 (-1) p
    · exact raiseAtToken_sets_err cls _ msg p

private theorem raiseKnownLocation_keeps_all (cls msg : String) (a b c d : Int) (p : PS) :
    let q := (raiseKnownLocation cls a b c d msg p).2
    q.mark = p.mark ∧ q.tokens = p.tokens ∧ q.memo = p.memo ∧ q.startRule = p.startRule ∧
    q.tok.src = p.tok.src ∧ q.tok.done = p.tok.done ∧ q.tok.decodingErred = p.tok.decodingErred := by
  unfold raiseKnownLocation setErr
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get, set, StateT.set,
    modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, pure, StateT.pure,
    id_bind, id_pure]
  split <;> exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem raiseError0_keeps_all (cls msg : String) (p : PS) :
    let q := (raiseError0 cls msg p).2
    q.mark = p.mark ∧ q.tokens = p.tokens ∧ q.memo = p.memo ∧ q.startRule = p.startRule ∧
    q.tok.src = p.tok.src ∧ q.tok.done = p.tok.done ∧ q.tok.decodingErred = p.tok.decodingErred := by
  unfold raiseError0 raiseAtToken
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure, id_bind, id_pure]
  split
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · split
    · exact raiseKnownLocation_keeps_all ..
    · exact raiseKnownLocation_keeps_all ..

theorem invFrame_raiseDecodeBody (l : Option Loc) (e : Option PyError) :
    InvFrame (raiseDecodeBody l e) := by
  cases e with
  | none => exact InvFrame.pure _
  | some err =>
    intro p
    unfold raiseDecodeBody; dsimp only
    cases hdt : decodeErrType err.cls with
    | none => exact InvStep.refl p
    | some t =>
      simp only [bind, StateT.bind, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet,
        pure, id_pure]
      cases l with
      | some loc =>
        dsimp only
        let p0 : PS := { p with tok := { p.tok with err := none } }
        have hr := raiseErrorKnownLocation_sets_err "SyntaxError" s!"({t}) {err.msg}"
          loc.lineno loc.colOffset loc.endLineno loc.endColOffset p0
        have hcir := (invFrame_raiseErrorKnownLocation "SyntaxError" s!"({t}) {err.msg}"
          loc.lineno loc.colOffset loc.endLineno loc.endColOffset p0).cir
        have hnfkc := (invFrame_raiseErrorKnownLocation "SyntaxError" s!"({t}) {err.msg}"
          loc.lineno loc.colOffset loc.endLineno loc.endColOffset p0).nfkc
        have hkeep := raiseKnownLocation_keeps_all "SyntaxError" s!"({t}) {err.msg}"
          loc.lineno (if loc.colOffset == -5 then -5 else loc.colOffset + 1)
          loc.endLineno (if loc.endColOffset == -5 then -5 else loc.endColOffset + 1) p0
        exact ⟨fun hi => tokStreamInv_of_err hi (by unfold raiseErrorKnownLocation; rw [hkeep.2.1, hkeep.2.2.1]; exact hi.1)
          (by unfold raiseErrorKnownLocation; rw [hkeep.1, hkeep.2.1]; exact hi.2.1) (hkeep.2.2.2.1.trans hi.2.2.1) hkeep.2.2.2.2.1
          hkeep.2.2.2.2.2.1 hkeep.2.2.2.2.2.2 hr,
          hcir, fun _ _ => hr, hnfkc⟩
      | none =>
        dsimp only
        let p0 : PS := { p with tok := { p.tok with err := none } }
        have hr := raiseError0_sets_err "SyntaxError" s!"({t}) {err.msg}" p0
        have hcir := (invFrame_raiseError0 "SyntaxError" s!"({t}) {err.msg}" p0).cir
        have hnfkc := (invFrame_raiseError0 "SyntaxError" s!"({t}) {err.msg}" p0).nfkc
        have hkeep := raiseError0_keeps_all "SyntaxError" s!"({t}) {err.msg}" p0
        exact ⟨fun hi => tokStreamInv_of_err hi (by rw [hkeep.2.1, hkeep.2.2.1]; exact hi.1)
          (by rw [hkeep.1, hkeep.2.1]; exact hi.2.1) (hkeep.2.2.2.1.trans hi.2.2.1) hkeep.2.2.2.2.1
          hkeep.2.2.2.2.2.1 hkeep.2.2.2.2.2.2 hr,
          hcir, fun _ _ => hr, hnfkc⟩

theorem invFrame_raiseDecodeError : InvFrame raiseDecodeError := by
  unfold raiseDecodeError
  exact InvFrame.bind InvFrame.get fun p =>
    InvFrame.bind (invFrame_raiseDecodeBody none p.tok.err) fun _ => InvFrame.pure _

theorem invFrame_raiseDecodeKnown (l : Loc) : InvFrame (raiseDecodeKnown l) := by
  unfold raiseDecodeKnown
  exact InvFrame.bind InvFrame.get fun p =>
    InvFrame.bind (invFrame_raiseDecodeBody (some l) p.tok.err) fun _ => InvFrame.pure _

/-- Leaves for `inv_frame` tactic (mirroring `Frame.lean`). -/
syntax "inv_leaf" : tactic

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact InvFrame.pure _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact InvFrame.get)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible assumption)
macro_rules
  | `(tactic| inv_leaf) =>
    `(tactic| (with_reducible refine InvFrame.modify_ _ ?_ ?_ ?_ ?_) <;> intros <;>
      first | rfl | assumption | exact tokStreamInv_with_ei ‹_› _ | exact tokStreamInv_with_warnings ‹_› _
            | exact tokStreamInv_with_lastStmt ‹_› _ | exact tokStreamInv_with_barry_flag ‹_› _)

macro "inv_frame" : tactic => `(tactic| repeat' (first
  | inv_leaf
  | with_reducible refine InvFrame.bind ?_ (fun _ => ?_)
  | split
  | dsimp only))

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_setErr _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseKnownLocation _ _ _ _ _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseErrorKnownLocation _ _ _ _ _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseRange _ _ _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseAtToken _ _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseError0 _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseDecodeError)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseDecodeKnown _)

private theorem invFrame_raiseUnclosed : InvFrame raiseUnclosed := by
  unfold raiseUnclosed; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseUnclosed)

private theorem invFrame_tokenizerErrorSwitch (s : TokState) : InvFrame (tokenizerErrorSwitch s) := by
  unfold tokenizerErrorSwitch; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_tokenizerErrorSwitch _)

private theorem invFrame_tokenizerError : InvFrame tokenizerError := by
  unfold tokenizerError; inv_frame

private theorem pushToken_cfg_cir (p : PS) :
    (pushToken p).1.cfg.nfkc = p.cfg.nfkc ∧ (pushToken p).1.callInvalidRules = p.callInvalidRules := by
  unfold pushToken; dsimp only
  generalize getTokSkippingIgnores (p.tok.src.size + 2) p.tok p.typeIgnores = r
  obtain ⟨s, ty, t, ig⟩ := r; dsimp only
  repeat' split
  all_goals exact ⟨rfl, rfl⟩

theorem invFrame_fillToken : InvFrame fillToken := by
  intro p
  have hcc : (fillToken p).2.cfg.nfkc = p.cfg.nfkc ∧ (fillToken p).2.callInvalidRules = p.callInvalidRules := by
    rw [fillToken_step]; dsimp only
    have hp := pushToken_cfg_cir p
    split
    · split
      · exact ⟨(invFrame_raiseDecodeError _).nfkc.trans hp.1, (invFrame_raiseDecodeError _).cir.trans hp.2⟩
      · have ht := invFrame_tokenizerError (pushToken p).1
        exact ⟨ht.nfkc.trans hp.1, ht.cir.trans hp.2⟩
    · exact hp
  exact ⟨fun hi => (fillToken_preserves hi).1, hcc.2,
    fun hi herr => (fillToken_preserves hi).2.2.2.2.2.1 herr, hcc.1⟩

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_fillToken)

theorem invFrame_ensureToken : InvFrame ensureToken := by
  intro p
  rw [ensureToken_eq]
  split
  · split
    · have h := invFrame_fillToken p
      exact ⟨fun hi => tokStreamInv_with_ei (h.inv hi) true, h.cir, h.errMono, h.nfkc⟩
    · exact invFrame_fillToken p
  · exact InvStep.refl p

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_ensureToken)

theorem invFrame_raiseError (cls : String) (m : Bool) (msg : String) :
    InvFrame (raiseError cls m msg) := by
  unfold raiseError; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseError _ _ _)

theorem raiseError_sets_err {cls : String} {m : Bool} {msg : String} {p : PS}
    (hinv : TokStreamInv p) : (raiseError cls m msg p).2.tok.err.isSome = true :=
  (tokStreamInv_raiseError hinv cls m msg).2.1

theorem invFrame_warnInvalidEscapeSeq (buf : Array Nat) (ptr : Nat) (t : Token) :
    InvFrame (warnInvalidEscapeSeq buf ptr t) := by
  unfold warnInvalidEscapeSeq; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_warnInvalidEscapeSeq _ _ _)

theorem invFrame_decodeUnicodeWithEscapes (s : List Nat) (t : Option Token) :
    InvFrame (decodeUnicodeWithEscapes s t) := by
  unfold decodeUnicodeWithEscapes; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_decodeUnicodeWithEscapes _ _)

theorem invFrame_decodeString (raw : Bool) (s : List Nat) (t : Option Token) :
    InvFrame (decodeString raw s t) := by
  unfold decodeString; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_decodeString _ _ _)

theorem invFrame_parseString (t : Token) : InvFrame (parseString t) := by
  unfold parseString; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_parseString _)

theorem invFrame_decodeFstringPart (r : Bool) (c t : Ast) : InvFrame (decodeFstringPart r c t) := by
  unfold decodeFstringPart; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_decodeFstringPart _ _ _)

theorem invFrame_resizedLoop (r t : Bool) (b : Ast) (xs acc : List Ast) :
    InvFrame (resizedLoop r t b xs acc) := by
  induction xs generalizing acc with
  | nil => unfold resizedLoop; inv_frame
  | cons x xs ih => unfold resizedLoop; inv_frame; all_goals exact ih _

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_resizedLoop _ _ _ _ _)

theorem invFrame_getResizedExprs (a r b : Ast) (t : Bool) : InvFrame (getResizedExprs a r b t) := by
  unfold getResizedExprs; inv_frame

theorem invFrame_concatenateStrings (s : Ast) (a b c d : Int) :
    InvFrame (concatenateStrings s a b c d) := by
  unfold concatenateStrings; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_getResizedExprs _ _ _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_concatenateStrings _ _ _ _ _)

theorem invFrame_setupFullFormatSpec (c s : Ast) (a b e d : Int) :
    InvFrame (setupFullFormatSpec c s a b e d) := by
  unfold setupFullFormatSpec; inv_frame

theorem invFrame_ensureImaginary (e : Ast) : InvFrame (ensureImaginary e) := by
  unfold ensureImaginary; inv_frame

theorem invFrame_ensureReal (e : Ast) : InvFrame (ensureReal e) := by
  unfold ensureReal; inv_frame

theorem invFrame_checkBarry (t : Ast) : InvFrame (checkBarry t) := by
  unfold checkBarry; inv_frame

theorem invFrame_checkFstringConversion (a b : Ast) : InvFrame (checkFstringConversion a b) := by
  unfold checkFstringConversion; inv_frame

theorem invFrame_argumentsParsingError (e : Ast) : InvFrame (argumentsParsingError e) := by
  unfold argumentsParsingError; inv_frame

theorem invFrame_nonparenGenexp (a b : Ast) : InvFrame (nonparenGenexp a b) := by
  unfold nonparenGenexp; inv_frame

theorem invFrame_registerStmts (a : Ast) : InvFrame (registerStmts a) := by
  unfold registerStmts; inv_frame

theorem invFrame_raiseErrorForMissingComma (a b : Ast) :
    InvFrame (raiseErrorForMissingComma a b) := by
  unfold raiseErrorForMissingComma; inv_frame

theorem invFrame_emitSyntaxWarning (msg : String) (a b c d : Int) :
    InvFrame (emitSyntaxWarning msg a b c d) := by
  unfold emitSyntaxWarning; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_emitSyntaxWarning _ _ _ _ _)

theorem invFrame_warnRelativeImportOfLazy (d m : Ast) :
    InvFrame (warnRelativeImportOfLazy d m) := by
  unfold warnRelativeImportOfLazy; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_warnRelativeImportOfLazy _ _)

theorem invFrame_checkedFromImport (d m n z : Ast) (a b c e : Int) :
    InvFrame (checkedFromImport d m n z a b c e) := by
  unfold checkedFromImport; inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_setupFullFormatSpec _ _ _ _ _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_ensureImaginary _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_ensureReal _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_checkBarry _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_checkFstringConversion _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_argumentsParsingError _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_nonparenGenexp _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_registerStmts _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_raiseErrorForMissingComma _ _)
macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_checkedFromImport _ _ _ _ _ _ _ _)

set_option maxHeartbeats 4000000 in
theorem invFrame_callHelper (h : Helper) (args : List Ast) : InvFrame (callHelper h args) := by
  unfold callHelper
  cases h <;> inv_frame

macro_rules | `(tactic| inv_leaf) => `(tactic| with_reducible exact invFrame_callHelper _ _)

mutual
  theorem invFrame_evalA (env : Array Ast) (ex : Extra) : (e : AE) → InvFrame (evalA env ex e)
    | .var _ | .null | .extra0 | .extra1 | .extra2 | .extra3 | .tokState | .pyNone | .pyTrue
    | .pyFalse | .pyEllipsis | .int _ | .str _ | .ctor _ | .lastTok => by
      unfold evalA; inv_frame
    | .mk _ args => by
      have := invFrame_evalList env ex args; unfold evalA; inv_frame
    | .call _ args => by
      have := invFrame_evalList env ex args; unfold evalA; inv_frame
    | .check e => by
      have := invFrame_evalA env ex e; unfold evalA; inv_frame
    | .checkNull e => by
      have := invFrame_evalA env ex e; unfold evalA; inv_frame
    | .checkVersion v m n => by
      have := invFrame_evalA env ex v
      have := invFrame_evalA env ex m
      have := invFrame_evalA env ex n
      unfold evalA; inv_frame
    | .ite c a b => by
      have := invFrame_evalA env ex c
      have := invFrame_evalA env ex a
      have := invFrame_evalA env ex b
      unfold evalA; inv_frame
    | .and_ a b => by
      have := invFrame_evalA env ex a; have := invFrame_evalA env ex b; unfold evalA; inv_frame
    | .or_ a b => by
      have := invFrame_evalA env ex a; have := invFrame_evalA env ex b; unfold evalA; inv_frame
    | .eq a b => by
      have := invFrame_evalA env ex a; have := invFrame_evalA env ex b; unfold evalA; inv_frame
    | .not_ a => by
      have := invFrame_evalA env ex a; unfold evalA; inv_frame
    | .sub a b => by
      have := invFrame_evalA env ex a; have := invFrame_evalA env ex b; unfold evalA; inv_frame
    | .add a b => by
      have := invFrame_evalA env ex a; have := invFrame_evalA env ex b; unfold evalA; inv_frame
    | .field e _ => by
      have := invFrame_evalA env ex e; unfold evalA; inv_frame
    | .kind e => by
      have := invFrame_evalA env ex e; unfold evalA; inv_frame
    | .attr e _ => by
      have := invFrame_evalA env ex e; unfold evalA; inv_frame

  theorem invFrame_evalList (env : Array Ast) (ex : Extra) :
      (l : List AE) → InvFrame (evalA.evalList env ex l)
    | [] => by unfold evalA.evalList; inv_frame
    | a :: as => by
      have := invFrame_evalA env ex a
      have := invFrame_evalList env ex as
      unfold evalA.evalList; inv_frame
end

/-! ### Leaf facts: `parseNumber` and `utf8Decode` -/

theorem parseNumber_numConst {raw : List Nat} {c : PyConst} (h : parseNumber raw = .ok c)
    {l : Loc} (hl : LocValid l) :
    ValSat .numConst (.node .Constant [.const c, .null] (some l)) := by
  unfold parseNumber at h
  dsimp only at h
  repeat' split at h
  all_goals cases h
  all_goals first
    | exact Or.inl ⟨_, .null, l, rfl, hl, Or.inl ⟨_, rfl⟩⟩
    | exact Or.inr ⟨_, _, .null, l, rfl, hl⟩
    | exact Or.inl ⟨_, .null, l, rfl, hl, Or.inr ⟨_, rfl⟩⟩

private theorem or_shr_of_lt {x y k : Nat} (hy : y < 2 ^ k) :
    ((x <<< k) ||| y) >>> k = x := by
  rw [Nat.shiftRight_or_distrib, Nat.shiftLeft_shiftRight, Nat.shiftRight_eq_div_pow,
    Nat.div_eq_of_lt hy, Nat.or_zero]

private theorem and_mask_lt (x k : Nat) : x &&& (2 ^ k - 1) < 2 ^ k := by
  rw [Nat.and_two_pow_sub_one_eq_mod]
  exact Nat.mod_lt x (Nat.two_pow_pos k)

private theorem utf8_2_ne_95 {b c : Nat} (hb1 : 0xC2 ≤ b) (hb2 : b < 0xE0) :
    (((b &&& 0x1F) <<< 6) ||| (c &&& 0x3F)) ≠ 95 := by
  intro h
  have h1 := congrArg (· >>> 6) h
  have hlt : c &&& 0x3F < 2 ^ 6 := and_mask_lt c 6
  rw [or_shr_of_lt hlt] at h1
  have hbm : b &&& 0x1F = b % 32 := Nat.and_two_pow_sub_one_eq_mod b 5
  rw [hbm] at h1
  have : (95 : Nat) >>> 6 = 1 := rfl
  omega

private theorem utf8_3_ne_95 {b c d : Nat} (hb1 : 0xE0 ≤ b) (hb2 : b < 0xF0)
    (hc1 : (if b == 0xE0 then 0xA0 else 0x80) ≤ c) (hc2 : c ≤ (if b == 0xED then 0x9F else 0xBF)) :
    (((b &&& 0x0F) <<< 12) ||| ((c &&& 0x3F) <<< 6) ||| (d &&& 0x3F)) ≠ 95 := by
  intro h
  have h1 := congrArg (· >>> 6) h
  have hcomb : ((b &&& 0x0F) <<< 12) ||| ((c &&& 0x3F) <<< 6) =
      (((b &&& 0x0F) <<< 6) ||| (c &&& 0x3F)) <<< 6 := by
    rw [Nat.shiftLeft_or_distrib, ← Nat.shiftLeft_add]
  rw [hcomb, or_shr_of_lt (and_mask_lt d 6)] at h1
  have h95 : (95 : Nat) >>> 6 = 1 := rfl
  rw [h95] at h1
  by_cases hbe : b = 0xE0
  · subst hbe
    have hcm : c &&& 0x3F = c % 64 := Nat.and_two_pow_sub_one_eq_mod c 6
    simp at hc1 hc2
    have h0 : (0xE0 &&& 0x0F) <<< 6 = 0 := rfl
    rw [h0, Nat.zero_or, hcm] at h1
    omega
  · have h2 := congrArg (· >>> 6) h1
    rw [or_shr_of_lt (and_mask_lt c 6)] at h2
    have hbm : b &&& 0x0F = b % 16 := Nat.and_two_pow_sub_one_eq_mod b 4
    rw [hbm] at h2
    have : (1 : Nat) >>> 6 = 0 := rfl
    omega

private theorem utf8_4_ne_95 {b c d e : Nat} (hb1 : 0xF0 ≤ b) (hb2 : b < 0xF5)
    (hc1 : (if b == 0xF0 then 0x90 else 0x80) ≤ c) (hc2 : c ≤ (if b == 0xF4 then 0x8F else 0xBF)) :
    (((b &&& 0x07) <<< 18) ||| ((c &&& 0x3F) <<< 12) ||| ((d &&& 0x3F) <<< 6) ||| (e &&& 0x3F)) ≠ 95 := by
  intro h
  have h1 := congrArg (· >>> 6) h
  have hcomb1 : ((b &&& 0x07) <<< 18) ||| ((c &&& 0x3F) <<< 12) ||| ((d &&& 0x3F) <<< 6) =
      (((b &&& 0x07) <<< 12) ||| ((c &&& 0x3F) <<< 6) ||| (d &&& 0x3F)) <<< 6 := by
    rw [Nat.shiftLeft_or_distrib, Nat.shiftLeft_or_distrib, ← Nat.shiftLeft_add, ← Nat.shiftLeft_add]
  rw [hcomb1, or_shr_of_lt (and_mask_lt e 6)] at h1
  have h2 := congrArg (· >>> 6) h1
  have hcomb2 : ((b &&& 0x07) <<< 12) ||| ((c &&& 0x3F) <<< 6) =
      (((b &&& 0x07) <<< 6) ||| (c &&& 0x3F)) <<< 6 := by
    rw [Nat.shiftLeft_or_distrib, ← Nat.shiftLeft_add]
  rw [hcomb2, or_shr_of_lt (and_mask_lt d 6)] at h2
  have h95 : (95 : Nat) >>> 6 >>> 6 = 0 := rfl
  rw [h95] at h2
  by_cases hbf : b = 0xF0
  · subst hbf
    have hcm : c &&& 0x3F = c % 64 := Nat.and_two_pow_sub_one_eq_mod c 6
    simp at hc1 hc2
    have h0 : (0xF0 &&& 0x07) <<< 6 = 0 := rfl
    rw [h0, Nat.zero_or, hcm] at h2
    omega
  · have h3 := congrArg (· >>> 6) h2
    rw [or_shr_of_lt (and_mask_lt c 6)] at h3
    have hbm : b &&& 0x07 = b % 8 := Nat.and_two_pow_sub_one_eq_mod b 3
    rw [hbm] at h3
    have : (0 : Nat) >>> 6 = 0 := rfl
    omega

theorem decodeReplace_ne_nil (f b : Nat) (r : List Nat) :
    decodeReplace (f + 1) (b :: r) ≠ [] := by
  unfold decodeReplace
  dsimp only
  repeat' split
  all_goals simp

theorem decodeReplace_ne_95_of_ge_80 (f b : Nat) (rest : List Nat) (hge : ¬(b < 0x80)) :
    decodeReplace (f + 1) (b :: rest) ≠ [95] := by
  unfold decodeReplace
  simp only [hge, ↓reduceIte]
  split
  · rename_i hb
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hb
    cases rest with
    | nil => intro heq; injection heq with h1; omega
    | cons c r =>
      dsimp only; split
      · intro heq; injection heq with h1
        exact utf8_2_ne_95 hb.1 hb.2 h1
      · intro heq; injection heq with h1; omega
  · split
    · rename_i hb
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hb
      cases rest with
      | nil => intro heq; injection heq with h1; omega
      | cons c r =>
        dsimp only
        by_cases hc : (decide ((if b == 0xE0 then 0xA0 else 0x80) ≤ c) &&
            decide (c ≤ (if b == 0xED then 0x9F else 0xBF))) = true
        · simp only [hc, ↓reduceIte]
          simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
          cases r with
          | nil => intro heq; injection heq with h1; omega
          | cons d r' =>
            dsimp only; split
            · intro heq; injection heq with h1
              exact utf8_3_ne_95 hb.1 hb.2 hc.1 hc.2 h1
            · intro heq; injection heq with h1; omega
        · simp only [hc, Bool.false_eq_true, ↓reduceIte]
          intro heq; injection heq with h1; omega
    · split
      · rename_i hb
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hb
        cases rest with
        | nil => intro heq; injection heq with h1; omega
        | cons c r =>
          dsimp only
          by_cases hc : (decide ((if b == 0xF0 then 0x90 else 0x80) ≤ c) &&
              decide (c ≤ (if b == 0xF4 then 0x8F else 0xBF))) = true
          · simp only [hc, ↓reduceIte]
            simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
            cases r with
            | nil => intro heq; injection heq with h1; omega
            | cons d r' =>
              dsimp only; split
              · cases r' with
                | nil => intro heq; injection heq with h1; omega
                | cons e r'' =>
                  dsimp only; split
                  · intro heq; injection heq with h1
                    exact utf8_4_ne_95 hb.1 hb.2 hc.1 hc.2 h1
                  · intro heq; injection heq with h1; omega
              · intro heq; injection heq with h1; omega
          · simp only [hc, Bool.false_eq_true, ↓reduceIte]
            intro heq; injection heq with h1; omega
      · intro heq; injection heq with h1; omega

theorem utf8Decode_eq_underscore {bs : List Nat} (h : utf8Decode bs = [95]) : bs = [95] := by
  unfold utf8Decode at h
  cases bs with
  | nil => simp [decodeReplace] at h
  | cons b rest =>
    by_cases hlt : b < 0x80
    · unfold decodeReplace at h
      simp only [hlt, ↓reduceIte] at h
      injection h with hb hrest
      subst hb
      cases rest with
      | nil => rfl
      | cons b2 rest2 =>
        exact absurd hrest (decodeReplace_ne_nil (rest2.length + 1) b2 rest2)
    · exact absurd h (decodeReplace_ne_95_of_ge_80 _ b rest hlt)

end PyLean.PyGrammar.Peg
