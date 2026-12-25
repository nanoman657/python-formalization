import PyLean.PyGrammar.Peg.LexPosScan

/-!
Parametric `done` / `decodingErred` closure for `Lexer/Get.lean`:
proves in a single sweep over `Lexer/Get.lean` both:
1. `NoDecode` (`s.decodingErred = false ∧ s.done ≠ E_DECODE`) is unconditionally preserved by
   `tokenizerGet`, so `fillToken` on `ERRORTOKEN` always runs `tokenizerError` (setting `err`).
2. `Poisoned` (`s.done ≠ E_OK ∧ s.done ≠ E_EOF ∧ s.done ≠ E_INTERACT_STOP`) is irreversible across
   `tokenizerGet` on every non-`ERRORTOKEN` emission, and never emits `ENDMARKER`.
-/

namespace PyLean.PyGrammar.Peg

open Lexer

set_option linter.unusedSimpArgs false

/-- Parametric closure predicate on `(s.done, s.decodingErred)`. -/
structure DoneClosed (P : Nat → Bool → Array Nat → Bool → Prop) (eofOk noEnd : Bool) : Prop where
  colOverflow : ∀ d b src e, P d b src e → P E_COLUMNOVERFLOW b src e
  err : ∀ d b src e, P d b src e → P E_ERROR b src true
  setErr : ∀ d b src e, P d b src e → P d b src true
  eofs : ∀ d b src e, P d b src e → P E_EOFS b src e
  eols : ∀ d b src e, P d b src e → P E_EOLS b src e
  linecont : ∀ d b src e, P d b src e → P E_LINECONT b src e
  toodeep : ∀ d b src e, P d b src e → P E_TOODEEP b src e
  dedent : ∀ d b src e, P d b src e → P E_DEDENT b src e
  tabspace : ∀ d b src e, P d b src e → P E_TABSPACE b src e
  eof_if_ok : ∀ b src e, P E_OK b src e → P E_EOF b src e
  eof_any : eofOk = true → ∀ d b src e, P d b src e → P E_EOF b src e
  ne_end_states : noEnd = true → ∀ d b src e, P d b src e → d ≠ E_EOF ∧ d ≠ E_INTERACT_STOP

def NoDecode (d : Nat) (b : Bool) : Prop := b = false ∧ d ≠ E_DECODE

def Poisoned (s : TokState) : Prop :=
  s.done ≠ E_OK ∧ s.done ≠ E_EOF ∧ s.done ≠ E_INTERACT_STOP

def NoDecode4 (d : Nat) (b : Bool) (_ : Array Nat) (_ : Bool) : Prop := NoDecode d b

def PoisonedD (d : Nat) (_ : Bool) (_ : Array Nat) (_ : Bool) : Prop :=
  d ≠ E_OK ∧ d ≠ E_EOF ∧ d ≠ E_INTERACT_STOP

theorem doneClosed_noDecode : DoneClosed NoDecode4 true false where
  colOverflow := fun _ _ _ _ h => ⟨h.1, by decide⟩
  err := fun _ _ _ _ h => ⟨h.1, by decide⟩
  setErr := fun _ _ _ _ h => h
  eofs := fun _ _ _ _ h => ⟨h.1, by decide⟩
  eols := fun _ _ _ _ h => ⟨h.1, by decide⟩
  linecont := fun _ _ _ _ h => ⟨h.1, by decide⟩
  toodeep := fun _ _ _ _ h => ⟨h.1, by decide⟩
  dedent := fun _ _ _ _ h => ⟨h.1, by decide⟩
  tabspace := fun _ _ _ _ h => ⟨h.1, by decide⟩
  eof_if_ok := fun _ _ _ h => ⟨h.1, by decide⟩
  eof_any := fun _ _ _ _ _ h => ⟨h.1, by decide⟩
  ne_end_states := fun h => by cases h

theorem doneClosed_poisoned : DoneClosed PoisonedD false true where
  colOverflow := fun _ _ _ _ _ => ⟨by decide, by decide, by decide⟩
  err := fun _ _ _ _ _ => ⟨by decide, by decide, by decide⟩
  setErr := fun _ _ _ _ h => h
  eofs := fun _ _ _ _ _ => ⟨by decide, by decide, by decide⟩
  eols := fun _ _ _ _ _ => ⟨by decide, by decide, by decide⟩
  linecont := fun _ _ _ _ _ => ⟨by decide, by decide, by decide⟩
  toodeep := fun _ _ _ _ _ => ⟨by decide, by decide, by decide⟩
  dedent := fun _ _ _ _ _ => ⟨by decide, by decide, by decide⟩
  tabspace := fun _ _ _ _ _ => ⟨by decide, by decide, by decide⟩
  eof_if_ok := fun _ _ _ h => absurd rfl h.1
  eof_any := fun h => by cases h
  ne_end_states := fun _ _ _ _ _ h => ⟨h.2.1, h.2.2⟩

theorem doneClosed_src (src0 : Array Nat) : DoneClosed (fun _ _ src _ => src = src0) true false where
  colOverflow := fun _ _ _ _ h => h
  err := fun _ _ _ _ h => h
  setErr := fun _ _ _ _ h => h
  eofs := fun _ _ _ _ h => h
  eols := fun _ _ _ _ h => h
  linecont := fun _ _ _ _ h => h
  toodeep := fun _ _ _ _ h => h
  dedent := fun _ _ _ _ h => h
  tabspace := fun _ _ _ _ h => h
  eof_if_ok := fun _ _ _ h => h
  eof_any := fun _ _ _ _ _ h => h
  ne_end_states := fun h => by cases h

theorem doneClosed_err : DoneClosed (fun _ _ _ e => e = true) true false where
  colOverflow := fun _ _ _ _ h => h
  err := fun _ _ _ _ _ => rfl
  setErr := fun _ _ _ _ _ => rfl
  eofs := fun _ _ _ _ h => h
  eols := fun _ _ _ _ h => h
  linecont := fun _ _ _ _ h => h
  toodeep := fun _ _ _ _ h => h
  dedent := fun _ _ _ _ h => h
  tabspace := fun _ _ _ _ h => h
  eof_if_ok := fun _ _ _ h => h
  eof_any := fun _ _ _ _ _ h => h
  ne_end_states := fun h => by cases h

/-- Postcondition for a thrown `Ret` under `DoneClosed P eofOk noEnd`. -/
def ClosedErr (P : Nat → Bool → Array Nat → Bool → Prop) (eofOk noEnd : Bool) (r : Ret) (s' : TokState) : Prop :=
  (eofOk = false ∧ (r.fuelOut = true ∨ r.type = TokKind.ERRORTOKEN.num)) ∨
  (P s'.done s'.decodingErred s'.src s'.err.isSome ∧
    (noEnd = true → r.fuelOut = false → r.type ≠ TokKind.ERRORTOKEN.num → r.type ≠ TokKind.ENDMARKER.num))

/-- Postcondition for any `M α` action under `DoneClosed P eofOk noEnd`. -/
def ClosedRes (P : Nat → Bool → Array Nat → Bool → Prop) (eofOk noEnd : Bool) {α : Type} :
    EStateM.Result Ret TokState α → Prop
  | .ok _ s' => P s'.done s'.decodingErred s'.src s'.err.isSome
  | .error r s' => ClosedErr P eofOk noEnd r s'

section ClosedSweep

variable {P : Nat → Bool → Array Nat → Bool → Prop} {eofOk noEnd : Bool}

private theorem eb_pure {α β : Type} (a : α) (f : α → M β) (s : TokState) :
    EStateM.bind (EStateM.pure a) f s = f a s := rfl

private theorem eb_get {β : Type} (f : TokState → M β) (s : TokState) :
    EStateM.bind EStateM.get f s = f s s := rfl

private theorem eb_mod {β : Type} (g : TokState → TokState) (f : Unit → M β) (s : TokState) :
    EStateM.bind (EStateM.modifyGet (fun s => (PUnit.unit, g s))) f s = f () (g s) := rfl

private theorem eb_throw {α β : Type} (r : Ret) (f : α → M β) (s : TokState) :
    EStateM.bind (EStateM.throw r) f s = .error r s := rfl

private theorem eb_assoc {α β γ : Type} (m : M α) (f : α → M β) (g : β → M γ) (s : TokState) :
    EStateM.bind (EStateM.bind m f) g s = EStateM.bind m (fun a => EStateM.bind (f a) g) s := by
  unfold EStateM.bind; cases m s <;> rfl

local macro "cl_simp" : tactic => `(tactic|
  simp only [bind, pure, get, getThe, MonadStateOf.get, modify, modifyGet,
    MonadStateOf.modifyGet, MonadState.modifyGet, throw, throwThe, MonadExceptOf.throw,
    errTok, emit0, emit, eb_pure, eb_get, eb_mod, eb_throw, eb_assoc])

private theorem setMode_done (s : TokState) (f : Mode → Mode) :
    (s.setMode f).done = s.done := by
  unfold TokState.setMode; cases s.modes <;> rfl

private theorem setMode_dec (s : TokState) (f : Mode → Mode) :
    (s.setMode f).decodingErred = s.decodingErred := by
  unfold TokState.setMode; cases s.modes <;> rfl

private theorem setMode_src' (s : TokState) (f : Mode → Mode) :
    (s.setMode f).src = s.src := by
  unfold TokState.setMode; cases s.modes <;> rfl

private theorem setMode_err' (s : TokState) (f : Mode → Mode) :
    (s.setMode f).err = s.err := by
  unfold TokState.setMode; cases s.modes <;> rfl

private theorem setMode_p {s : TokState} (f : Mode → Mode) (hs : P s.done s.decodingErred s.src s.err.isSome) :
    P (s.setMode f).done (s.setMode f).decodingErred (s.setMode f).src (s.setMode f).err.isSome := by
  rw [setMode_done, setMode_dec, setMode_src', setMode_err']; exact hs

private theorem cl_pure {α : Type} (a : α) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (EStateM.pure a s) := hs

private theorem cl_mod (g : TokState → TokState) {s : TokState}
    (hg : P (g s).done (g s).decodingErred (g s).src (g s).err.isSome) :
    ClosedRes P eofOk noEnd (EStateM.modifyGet (fun s => (PUnit.unit, g s)) s) := hg

private theorem cl_fuelOut {α : Type} {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((fuelOut : M α) s) :=
  Or.inr ⟨hs, fun _ hf => by cases hf⟩

private theorem cl_err {α : Type} {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((EStateM.Result.error { type := TokKind.ERRORTOKEN.num } s) : EStateM.Result Ret TokState α) :=
  Or.inr ⟨hs, fun _ _ hne => absurd rfl hne⟩

private theorem cl_throw_err {α : Type} {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((EStateM.throw { type := TokKind.ERRORTOKEN.num } : M α) s) :=
  Or.inr ⟨hs, fun _ _ hne => absurd rfl hne⟩

private theorem cl_res_err {α : Type} {r : Ret} {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome)
    (hne : noEnd = true → r.fuelOut = false → r.type ≠ TokKind.ERRORTOKEN.num → r.type ≠ TokKind.ENDMARKER.num) :
    ClosedRes P eofOk noEnd ((EStateM.Result.error r s) : EStateM.Result Ret TokState α) :=
  Or.inr ⟨hs, hne⟩

private theorem cl_throw {α : Type} {r : Ret} {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome)
    (hne : noEnd = true → r.fuelOut = false → r.type ≠ TokKind.ERRORTOKEN.num → r.type ≠ TokKind.ENDMARKER.num) :
    ClosedRes P eofOk noEnd ((EStateM.throw r : M α) s) :=
  Or.inr ⟨hs, hne⟩

private theorem cl_bind {α β : Type} {m : M α} {f : α → M β} {s : TokState}
    (hm : ClosedRes P eofOk noEnd (m s))
    (hf : ∀ a s1, P s1.done s1.decodingErred s1.src s1.err.isSome → ClosedRes P eofOk noEnd (f a s1)) :
    ClosedRes P eofOk noEnd (EStateM.bind m f s) := by
  unfold EStateM.bind
  cases hr : m s with
  | error r s1 => rw [hr] at hm; exact hm
  | ok a s1 => rw [hr] at hm; exact hf a s1 hm

private theorem cl_bind_eq {α β : Type} {m : M α} {f : α → M β} {s : TokState}
    (hm : ClosedRes P eofOk noEnd (m s))
    (hf : ∀ a s1, m s = .ok a s1 → P s1.done s1.decodingErred s1.src s1.err.isSome → ClosedRes P eofOk noEnd (f a s1)) :
    ClosedRes P eofOk noEnd (EStateM.bind m f s) := by
  unfold EStateM.bind
  cases hr : m s with
  | error r s1 => rw [hr] at hm; exact hm
  | ok a s1 => rw [hr] at hm; exact hf a s1 hr hm

private theorem cl_ite {α : Type} {c : Prop} [Decidable c] {a b : M α} {s : TokState}
    (ha : c → ClosedRes P eofOk noEnd (a s))
    (hb : ¬ c → ClosedRes P eofOk noEnd (b s)) :
    ClosedRes P eofOk noEnd ((if c then a else b) s) := by
  by_cases hc : c
  · simp only [hc, ↓reduceIte]; exact ha hc
  · simp only [hc, ↓reduceIte]; exact hb hc

private theorem cl_backup (c : Int) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (backup c s) := by
  rw [backup_eq]; unfold backupState; split <;> exact hs

private theorem cl_forM_nat :
    ∀ (xs : List Nat) (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd ((xs.forM (fun x => backup (x : Int)) : M Unit) s)
  | [], _, hs => hs
  | x :: xs, s, hs => by
    unfold List.forM; cl_simp
    exact cl_bind (cl_backup (x : Int) hs) (fun _ s1 hs1 => cl_forM_nat xs s1 hs1)

theorem cl_forM_int :
    ∀ (xs : List Int) (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd ((xs.forM (fun x => backup x) : M Unit) s)
  | [], _, hs => hs
  | x :: xs, s, hs => by
    unfold List.forM; cl_simp
    exact cl_bind (cl_backup x hs) (fun _ s1 hs1 => cl_forM_int xs s1 hs1)

private theorem cl_setFtstringExpr (hC : DoneClosed P eofOk noEnd) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (setFtstringExpr s) := by
  unfold setFtstringExpr; cl_simp
  split; · exact cl_pure false hs
  cases firstBadUtf8 _ _ _
  · exact hs
  · exact hC.setErr _ _ _ _ hs

private theorem cl_setExprStart {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (setExprStart s) := by
  unfold setExprStart; cl_simp; exact setMode_p _ hs

private theorem cl_parserWarn (cls msg : String) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (parserWarn cls msg s) := by
  unfold parserWarn
  simp only [modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
  split <;> exact hs

private theorem cl_warnInvalidEscape (c : Nat) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (warnInvalidEscape c s) := cl_parserWarn _ _ hs

private theorem cl_popMode {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (popMode s) := hs

private theorem cl_popIndents (col : Nat) :
    ∀ f (s : TokState), P s.done s.decodingErred s.src s.err.isSome → ClosedRes P eofOk noEnd (popIndents col f s)
  | 0, _, hs => hs
  | f + 1, s, hs => by
    unfold popIndents; split
    · exact cl_popIndents col f _ hs
    · exact hs

private theorem cl_endNumber {α : Type} (c : Int) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((endNumber c : M α) s) := by
  unfold endNumber; cl_simp
  exact cl_bind (cl_backup c hs) fun _ s1 hs1 => by
    cl_simp; exact cl_throw hs1 (fun _ _ _ => by dsimp only; decide)

theorem mode_middle_ne_end (m : Mode) : m.middle ≠ TokKind.ENDMARKER.num := by
  unfold Mode.middle; split <;> decide

theorem mode_end_ne_end (m : Mode) : m.end_ ≠ TokKind.ENDMARKER.num := by
  unfold Mode.end_; split <;> decide

variable (hC : DoneClosed P eofOk noEnd)
include hC

private theorem syntaxErrorRange_closed (msg : String) (c1 c2 : Int) {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome) :
    P (syntaxErrorRange msg c1 c2 s).done (syntaxErrorRange msg c1 c2 s).decodingErred (syntaxErrorRange msg c1 c2 s).src (syntaxErrorRange msg c1 c2 s).err.isSome := by
  unfold syntaxErrorRange; dsimp only
  split
  · exact hs
  · exact hC.err _ _ _ _ hs

private theorem cl_syntaxerror (msg : String) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (syntaxerror msg s) := by
  unfold syntaxerror; cl_simp; exact syntaxErrorRange_closed hC msg (-1) (-1) hs

private theorem syntaxerror_ret (msg : String) (s : TokState) :
    ∃ s', syntaxerror msg s = .ok TokKind.ERRORTOKEN.num s' ∧
      (P s.done s.decodingErred s.src s.err.isSome → P s'.done s'.decodingErred s'.src s'.err.isSome) := by
  unfold syntaxerror
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet, pure, EStateM.pure]
  exact ⟨_, rfl, fun hs => syntaxErrorRange_closed hC msg (-1) (-1) hs⟩

private theorem syntaxerrorKnownRange_ret (c1 c2 : Int) (msg : String) (s : TokState) :
    ∃ s', syntaxerrorKnownRange c1 c2 msg s = .ok TokKind.ERRORTOKEN.num s' ∧
      (P s.done s.decodingErred s.src s.err.isSome → P s'.done s'.decodingErred s'.src s'.err.isSome) := by
  unfold syntaxerrorKnownRange
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet, pure, EStateM.pure]
  exact ⟨_, rfl, fun hs => syntaxErrorRange_closed hC msg c1 c2 hs⟩

private theorem cl_errMsg {α : Type} (msg : String) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((errMsg msg : M α) s) := by
  unfold errMsg; cl_simp
  obtain ⟨s', hse, hs'⟩ := syntaxerror_ret hC msg s
  exact cl_bind_eq (by rw [hse]; exact hs' hs) fun t s1 h => by
    rw [hse] at h; injection h with ht _; subst ht; exact cl_throw_err

private theorem cl_errMsg_bind {α β : Type} (msg : String) (f : α → M β) {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (EStateM.bind (errMsg msg) f s) := by
  unfold errMsg; cl_simp
  obtain ⟨s', hse, hs'⟩ := syntaxerror_ret hC msg s
  exact cl_bind_eq (by rw [hse]; exact hs' hs) fun t s1 h => by
    rw [hse] at h; injection h with ht _; subst ht; exact cl_err

private theorem indenterror_ret (s : TokState) :
    ∃ s', indenterror s = .ok TokKind.ERRORTOKEN.num s' ∧
      (P s.done s.decodingErred s.src s.err.isSome → P s'.done s'.decodingErred s'.src s'.err.isSome) := by
  unfold indenterror
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet, pure, EStateM.pure]
  exact ⟨_, rfl, fun hs => hC.tabspace _ _ _ _ hs⟩

private theorem cl_tabError {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (tabError s) := by
  unfold tabError; cl_simp
  obtain ⟨s', hse, hs'⟩ := indenterror_ret hC s
  exact cl_bind_eq (by rw [hse]; exact hs' hs) fun t s1 h => by
    rw [hse] at h; injection h with ht _; subst ht; exact cl_throw_err

private theorem nextcFast_closed {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    P (nextcFast s).2.done (nextcFast s).2.decodingErred (nextcFast s).2.src (nextcFast s).2.err.isSome := by
  unfold nextcFast; split
  · exact hC.colOverflow _ _ _ _ hs
  · exact hs

private theorem underflow_closed {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) (hok : s.done = E_OK) :
    P (underflow s).2.done (underflow s).2.decodingErred (underflow s).2.src (underflow s).2.err.isSome := by
  unfold underflow; dsimp only
  split
  · split
    · split
      · dsimp only; rw [hok] at hs; exact hC.eof_if_ok _ _ _ (by split <;> exact hs)
      · rw [hok] at hs; exact hC.eof_if_ok _ _ _ hs
    · dsimp only; split <;> exact hs
  · split <;> (dsimp only; split <;> exact hs)

private theorem nextcS_closed {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    P (nextcS s).2.done (nextcS s).2.decodingErred (nextcS s).2.src (nextcS s).2.err.isSome := by
  unfold nextcS
  by_cases hci : (s.cur != s.inp) = true
  · simp only [hci, ↓reduceIte]; exact nextcFast_closed hC hs
  · simp only [hci, Bool.false_eq_true, ↓reduceIte]
    by_cases hok : s.done = E_OK
    · simp only [hok, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
      have hu := underflow_closed hC hs hok
      generalize hr : underflow s = r at hu ⊢
      obtain ⟨rc, s1⟩ := r; dsimp only at hu ⊢
      split
      · exact hu
      · split
        · exact syntaxErrorRange_closed hC _ _ _ hu
        · exact nextcFast_closed hC hu
    · have hnd : (s.done != E_OK) = true := bne_iff_ne.mpr hok
      simp only [hnd, ↓reduceIte]; exact hs

private theorem cl_nextc {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (nextc s) := nextcS_closed hC hs

private theorem cl_lookahead_go :
    ∀ (rest consumed : List Nat) (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (lookahead.go rest consumed s)
  | [], consumed, s, hs => by
    unfold lookahead.go; cl_simp
    exact cl_bind (cl_nextc hC hs) fun c s1 hs1 =>
      cl_bind (cl_backup c hs1) fun _ s2 hs2 =>
        cl_bind (cl_forM_nat consumed s2 hs2) fun _ s3 hs3 => cl_pure _ hs3
  | t :: ts, consumed, s, hs => by
    unfold lookahead.go; cl_simp
    exact cl_bind (cl_nextc hC hs) fun c s1 hs1 =>
      cl_ite (fun _ => cl_lookahead_go ts (t :: consumed) s1 hs1) fun _ =>
        cl_bind (cl_backup c hs1) fun _ s2 hs2 =>
          cl_bind (cl_forM_nat consumed s2 hs2) fun _ s3 hs3 => cl_pure false hs3

private theorem cl_verifyEndOfNumber (c : Int) (kind : String) {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (verifyEndOfNumber c kind s) := by
  unfold verifyEndOfNumber; cl_simp
  apply cl_ite (fun _ => cl_pure true hs); intro _
  have hjp : ∀ (r : Bool) (s1 : TokState), P s1.done s1.decodingErred s1.src s1.err.isSome →
      ClosedRes P eofOk noEnd (((if r = true then
        EStateM.bind (backup c) fun _ => EStateM.bind (parserWarn "SyntaxWarning" s!"invalid {kind} literal") fun _ =>
          EStateM.bind nextc fun _ => EStateM.pure true
      else if (c < 128 && isIdChar c) = true then
        EStateM.bind (backup c) fun _ => EStateM.bind (syntaxerror s!"invalid {kind} literal") fun _ => EStateM.pure false
      else EStateM.pure true) : M Bool) s1) := fun r s1 hs1 => by
    apply cl_ite
    · intro _; exact cl_bind (cl_backup c hs1) fun _ s2 hs2 =>
        cl_bind (cl_parserWarn _ _ hs2) fun _ s3 hs3 =>
          cl_bind (cl_nextc hC hs3) fun _ s4 hs4 => cl_pure true hs4
    · intro _
      apply cl_ite
      · intro _; exact cl_bind (cl_backup c hs1) fun _ s2 hs2 =>
          cl_bind (cl_syntaxerror hC _ hs2) fun _ s3 hs3 => cl_pure false hs3
      · intro _; exact cl_pure true hs1
  apply cl_ite (fun _ => cl_bind (cl_lookahead_go hC _ [] s hs) fun r s1 hs1 => hjp r s1 hs1); intro _
  apply cl_ite (fun _ => cl_bind (cl_lookahead_go hC _ [] s hs) fun r s1 hs1 => hjp r s1 hs1); intro _
  apply cl_ite (fun _ => cl_bind (cl_lookahead_go hC _ [] s hs) fun r s1 hs1 => hjp r s1 hs1); intro _
  apply cl_ite (fun _ => cl_bind (cl_nextc hC hs) fun c2 s1 hs1 =>
    cl_bind (cl_backup c2 hs1) fun _ s2 hs2 => hjp _ s2 hs2); intro _
  apply cl_ite (fun _ => cl_bind (cl_lookahead_go hC _ [] s hs) fun r s1 hs1 => hjp r s1 hs1); intro _
  apply cl_ite (fun _ => cl_bind (cl_lookahead_go hC _ [] s hs) fun r s1 hs1 => hjp r s1 hs1); intro _
  exact hjp false s hs

private theorem cl_skipWhile (p : Int → Bool) :
    ∀ f (s : TokState), P s.done s.decodingErred s.src s.err.isSome → ClosedRes P eofOk noEnd (skipWhile p f s)
  | 0, _, hs => cl_fuelOut hs
  | f + 1, s, hs => by
    unfold skipWhile; cl_simp
    exact cl_bind (cl_nextc hC hs) fun c s1 hs1 =>
      cl_ite (fun _ => cl_skipWhile p f s1 hs1) (fun _ => cl_pure c hs1)

private theorem cl_decimalTail :
    ∀ f (s : TokState), P s.done s.decodingErred s.src s.err.isSome → ClosedRes P eofOk noEnd (decimalTail f s)
  | 0, _, hs => cl_fuelOut hs
  | f + 1, s, hs => by
    unfold decimalTail; cl_simp
    exact cl_bind (cl_skipWhile hC isDigit (f + 1) s hs) fun c s1 hs1 =>
      cl_ite (fun _ => cl_pure c hs1) fun _ =>
        cl_bind (cl_nextc hC hs1) fun c2 s2 hs2 =>
          cl_ite
            (fun _ => cl_bind (cl_backup c2 hs2) fun _ s3 hs3 =>
              cl_bind (cl_syntaxerror hC _ hs3) fun _ s4 hs4 => cl_pure 0 hs4)
            (fun _ => cl_decimalTail f s2 hs2)

private theorem cl_continuationLine_err {α : Type} {f : Int → M α} {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome)
    (hf : ∀ c s', c ≠ -1 → P s'.done s'.decodingErred s'.src s'.err.isSome → ClosedRes P eofOk noEnd (f c s')) :
    ClosedRes P eofOk noEnd (EStateM.bind continuationLine (fun c =>
      if (c == -1) = true then EStateM.Result.error { type := TokKind.ERRORTOKEN.num } else f c) s) := by
  have hstep : ∀ (c1 : Int) (s1 : TokState), P s1.done s1.decodingErred s1.src s1.err.isSome →
      ClosedRes P eofOk noEnd (EStateM.bind
        ((if (c1 != 10) = true then
            EStateM.bind (EStateM.modifyGet fun s => ((), { s with done := E_LINECONT })) fun _ => EStateM.pure (-1)
          else
            EStateM.bind nextc fun c =>
              if (c == EOF) = true then
                EStateM.bind (EStateM.modifyGet fun s => ((), { s with done := E_EOF, cur := s.inp })) fun _ => EStateM.pure (-1)
              else
                EStateM.bind (backup c) fun _ => EStateM.pure c) : M Int)
        (fun c => if (c == -1) = true then EStateM.Result.error { type := TokKind.ERRORTOKEN.num } else f c) s1) := by
    intro c1 s1 hs1
    by_cases h10 : (c1 != 10) = true
    · simp only [h10, ↓reduceIte, eb_assoc, eb_mod, eb_pure, beq_self_eq_true]
      exact cl_err (hC.linecont _ _ _ _ hs1)
    · simp only [h10, Bool.false_eq_true, ↓reduceIte, eb_assoc]
      refine cl_bind (cl_nextc hC hs1) fun c2 s2 hs2 => ?_
      by_cases heof : (c2 == EOF) = true
      · simp only [heof, ↓reduceIte, eb_assoc, eb_mod, eb_pure, beq_self_eq_true]
        cases he : eofOk
        · exact Or.inl ⟨rfl, Or.inr rfl⟩
        · exact Or.inr ⟨hC.eof_any he _ _ _ _ hs2, fun _ _ h => absurd rfl h⟩
      · simp only [heof, Bool.false_eq_true, ↓reduceIte, eb_assoc]
        refine cl_bind (cl_backup c2 hs2) fun _ s3 hs3 => ?_
        cl_simp
        apply cl_ite (fun _ => cl_err hs3) (fun hne => hf c2 s3 (by simpa using hne) hs3)
  unfold continuationLine; cl_simp
  refine cl_bind (cl_nextc hC hs) fun c1 s1 hs1 => ?_
  by_cases hcr : (c1 == 13) = true
  · simp only [hcr, ↓reduceIte, eb_assoc]
    exact cl_bind (cl_nextc hC hs1) fun c2 s2 hs2 => hstep c2 s2 hs2
  · simp only [hcr, Bool.false_eq_true, ↓reduceIte, eb_pure]
    exact hstep c1 s1 hs1

private theorem cl_prefixError (b r u f t : Bool) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (prefixError b r u f t s) := by
  unfold prefixError; dsimp only; cl_simp
  have herr : ∀ (msg : String), ClosedRes P eofOk noEnd
      (EStateM.bind (syntaxerrorKnownRange ((s.start.getD 0 : Int) + 1 - (s.lineStart : Int))
        ((s.cur : Int) - (s.lineStart : Int)) msg) (fun _ => EStateM.pure true) s) := fun msg => by
    obtain ⟨s2, hse, hs2⟩ := syntaxerrorKnownRange_ret hC _ _ msg s
    exact cl_bind_eq (by rw [hse]; exact hs2 hs) fun _ s3 _ hs3 => cl_pure true hs3
  repeat (apply cl_ite (fun _ => by cl_simp; exact herr _); intro _)
  exact cl_pure false hs

private theorem cl_imaginaryPart {α : Type} {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((imaginaryPart : M α) s) := by
  unfold imaginaryPart; cl_simp
  refine cl_bind (cl_nextc hC hs) fun c s1 hs1 =>
    cl_bind (cl_verifyEndOfNumber hC c "imaginary" hs1) fun b s2 hs2 => ?_
  apply cl_ite (fun _ => cl_err hs2) (fun _ => cl_endNumber c hs2)

private theorem cl_afterExponent {α : Type} (c : Int) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((afterExponent c : M α) s) := by
  unfold afterExponent; cl_simp
  apply cl_ite (fun _ => cl_imaginaryPart hC hs); intro _
  refine cl_bind (cl_verifyEndOfNumber hC c "decimal" hs) fun b s1 hs1 => ?_
  apply cl_ite (fun _ => cl_err hs1) (fun _ => cl_endNumber c hs1)

private theorem cl_exponentPart {α : Type} (fuel : Nat) (e : Int) {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((exponentPart fuel e : M α) s) := by
  unfold exponentPart; cl_simp
  refine cl_bind (cl_nextc hC hs) fun c s1 hs1 => ?_
  apply cl_ite
  · intro _; refine cl_bind (cl_nextc hC hs1) fun c1 s2 hs2 => ?_
    apply cl_ite
    · intro _; exact cl_bind (cl_backup c1 hs2) fun _ s3 hs3 => cl_errMsg_bind hC _ _ hs3
    · intro _; exact cl_bind (cl_decimalTail hC fuel s2 hs2) fun c2 s3 hs3 =>
        cl_ite (fun _ => cl_err hs3) (fun _ => cl_afterExponent hC c2 hs3)
  · intro _
    apply cl_ite
    · intro _
      refine cl_bind (cl_backup c hs1) fun _ s2 hs2 =>
        cl_bind (cl_verifyEndOfNumber hC e "decimal" hs2) fun b s3 hs3 => ?_
      apply cl_ite (fun _ => cl_err hs3) fun _ =>
        cl_bind (cl_backup e hs3) fun _ s4 hs4 => cl_res_err hs4 (fun _ _ _ => by dsimp only; decide)
    · intro _; exact cl_bind (cl_decimalTail hC fuel s1 hs1) fun c2 s3 hs3 =>
        cl_ite (fun _ => cl_err hs3) (fun _ => cl_afterExponent hC c2 hs3)

private theorem cl_fractionPart {α : Type} (fuel : Nat) (c : Int) {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((fractionPart fuel c : M α) s) := by
  unfold fractionPart; cl_simp
  apply cl_ite
  · intro _; exact cl_bind (cl_decimalTail hC fuel s hs) fun c1 s1 hs1 =>
      cl_ite (fun _ => cl_err hs1) fun _ => by
        cl_simp; exact cl_ite (fun _ => cl_exponentPart hC fuel c1 hs1) (fun _ => cl_afterExponent hC c1 hs1)
  · intro _; cl_simp
    exact cl_ite (fun _ => cl_exponentPart hC fuel c hs) (fun _ => cl_afterExponent hC c hs)

local macro "solve_radix_jp" hC:ident isD:ident fuel:ident ih:ident c1:ident s1:ident hs1:ident : tactic =>
  `(tactic| (
    apply cl_ite
    · intro _
      apply cl_ite
      · intro _; exact cl_errMsg_bind $hC _ _ $hs1
      · intro _; exact cl_bind (cl_backup $c1 $hs1) fun _ s2 hs2 => cl_errMsg_bind $hC _ _ hs2
    · intro _
      exact cl_bind (cl_skipWhile $hC $isD $fuel $s1 $hs1) fun c2 s2 hs2 =>
        cl_ite (fun _ => $ih c2 s2 hs2) (fun _ => cl_pure c2 hs2)))

private theorem cl_radixBody (fuel : Nat) (isD : Int → Bool) (kind : String) (rep : Bool) :
    ∀ f (c : Int) (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (radixDigits.radixBody fuel isD kind rep f c s)
  | 0, _, _, hs => cl_fuelOut hs
  | f + 1, c, s, hs => by
    unfold radixDigits.radixBody; cl_simp
    let ih := cl_radixBody fuel isD kind rep f
    apply cl_ite
    · intro _; refine cl_bind (cl_nextc hC hs) fun c1 s1 hs1 => ?_
      solve_radix_jp hC isD fuel ih c1 s1 hs1
    · intro _; cl_simp; solve_radix_jp hC isD fuel ih c s hs

private theorem cl_radixDigits (fuel : Nat) (isD : Int → Bool) (kind : String) (rep : Bool) :
    ∀ f (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (radixDigits fuel isD kind rep f s)
  | 0, _, hs => cl_fuelOut hs
  | f + 1, s, hs => by
    unfold radixDigits; cl_simp
    exact cl_bind (cl_nextc hC hs) fun c s1 hs1 => cl_radixBody hC fuel isD kind rep f c s1 hs1

private theorem cl_zeros :
    ∀ f (c : Int) (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (numberBranch.zeros f c s)
  | 0, _, _, hs => cl_fuelOut hs
  | f + 1, c, s, hs => by
    unfold numberBranch.zeros; cl_simp
    apply cl_ite
    · intro _; refine cl_bind (cl_nextc hC hs) fun c1 s1 hs1 => ?_
      apply cl_ite (fun _ => cl_bind (cl_backup c1 hs1) fun _ s2 hs2 => cl_errMsg_bind hC _ _ hs2)
      intro _
      apply cl_ite (fun _ => cl_pure c1 hs1)
      intro _; exact cl_bind (cl_nextc hC hs1) fun c2 s2 hs2 => cl_zeros f c2 s2 hs2
    · intro _
      apply cl_ite (fun _ => cl_pure c hs)
      intro _; exact cl_bind (cl_nextc hC hs) fun c2 s2 hs2 => cl_zeros f c2 s2 hs2

private theorem cl_numberBranch {α : Type} (c : Int) (fuel : Nat) {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((numberBranch c fuel : M α) s) := by
  unfold numberBranch; cl_simp
  apply cl_ite
  · intro _
    refine cl_bind (cl_nextc hC hs) fun c1 s1 hs1 => ?_
    apply cl_ite
    · intro _; exact cl_bind (cl_radixDigits hC fuel isXDigit "hexadecimal" false fuel s1 hs1) fun c2 s2 hs2 =>
        cl_bind (cl_verifyEndOfNumber hC c2 "hexadecimal" hs2) fun _ s3 hs3 =>
          cl_ite (fun _ => cl_err hs3) (fun _ => cl_endNumber c2 hs3)
    intro _
    apply cl_ite
    · intro _; exact cl_bind (cl_radixDigits hC fuel _ "octal" true fuel s1 hs1) fun c2 s2 hs2 =>
        cl_ite (fun _ => cl_errMsg_bind hC _ _ hs2) fun _ =>
          cl_bind (cl_verifyEndOfNumber hC c2 "octal" hs2) fun _ s3 hs3 =>
            cl_ite (fun _ => cl_err hs3) (fun _ => cl_endNumber c2 hs3)
    intro _
    apply cl_ite
    · intro _; exact cl_bind (cl_radixDigits hC fuel _ "binary" true fuel s1 hs1) fun c2 s2 hs2 =>
        cl_ite (fun _ => cl_errMsg_bind hC _ _ hs2) fun _ =>
          cl_bind (cl_verifyEndOfNumber hC c2 "binary" hs2) fun _ s3 hs3 =>
            cl_ite (fun _ => cl_err hs3) (fun _ => cl_endNumber c2 hs3)
    intro _
    refine cl_bind (cl_zeros hC fuel c1 s1 hs1) fun c2 s2 hs2 => ?_
    cl_simp
    have hcont : ∀ (c3 : Int) (s3 : TokState), P s3.done s3.decodingErred s3.src s3.err.isSome →
        ClosedRes P eofOk noEnd (((if (c3 == 46) = true then
          EStateM.bind nextc fun c4 => fractionPart fuel c4
        else if (c3 == 101 || c3 == 69) = true then exponentPart fuel c3
        else if (c3 == 106 || c3 == 74) = true then imaginaryPart
        else
          EStateM.bind EStateM.get fun s =>
            if (isDigit c2 && !s.extraTokens) = true then
              EStateM.bind (backup c3) fun _ =>
              EStateM.bind EStateM.get fun s =>
              EStateM.bind (syntaxerrorKnownRange ((s.start.getD 0 : Int) + 1 - (s.lineStart : Int))
                ((s2.cur : Int) - (s.lineStart : Int))
                ("leading zeros in decimal integer literals are not permitted; "
                  ++ "use an 0o prefix for octal integers")) fun t =>
              EStateM.bind (EStateM.throw { type := t } : M Unit) fun _ =>
              EStateM.bind (verifyEndOfNumber c3 "decimal") fun b =>
                if (!b) = true then EStateM.Result.error { type := TokKind.ERRORTOKEN.num } else endNumber c3
            else
              EStateM.bind (verifyEndOfNumber c3 "decimal") fun b =>
                if (!b) = true then EStateM.Result.error { type := TokKind.ERRORTOKEN.num } else endNumber c3) : M α) s3) := by
      intro c3 s3 hs3
      apply cl_ite (fun _ => cl_bind (cl_nextc hC hs3) fun c4 s4 hs4 => cl_fractionPart hC fuel c4 hs4); intro _
      apply cl_ite (fun _ => cl_exponentPart hC fuel c3 hs3); intro _
      apply cl_ite (fun _ => cl_imaginaryPart hC hs3); intro _
      cl_simp
      apply cl_ite
      · intro _
        refine cl_bind (cl_backup c3 hs3) fun _ s4 hs4 => ?_
        cl_simp
        obtain ⟨s5, hse, hs5⟩ := syntaxerrorKnownRange_ret hC _ _ _ s4
        exact cl_bind_eq (by rw [hse]; exact hs5 hs4) fun t s6 h hs6 => by
          rw [hse] at h; injection h with ht _; subst ht; exact cl_err hs6
      · intro _
        exact cl_bind (cl_verifyEndOfNumber hC c3 "decimal" hs3) fun _ s5 hs5 =>
          cl_ite (fun _ => cl_err hs5) (fun _ => cl_endNumber c3 hs5)
    apply cl_ite
    · intro _; exact cl_bind (cl_decimalTail hC fuel s2 hs2) fun c3 s3 hs3 =>
        cl_ite (fun _ => cl_err hs3) fun _ => by cl_simp; exact hcont c3 s3 hs3
    · intro _; cl_simp; exact hcont c2 s2 hs2
  · intro _
    refine cl_bind (cl_decimalTail hC fuel s hs) fun c1 s1 hs1 => ?_
    apply cl_ite (fun _ => cl_err hs1); intro _
    apply cl_ite (fun _ => cl_bind (cl_nextc hC hs1) fun c2 s2 hs2 => cl_fractionPart hC fuel c2 hs2); intro _
    apply cl_ite (fun _ => cl_exponentPart hC fuel c1 hs1) (fun _ => cl_afterExponent hC c1 hs1)

private theorem cl_stringBody (quote quoteSize : Int) :
    ∀ f eqs hasEsc (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (stringBody quote quoteSize f eqs hasEsc s)
  | 0, _, _, _, hs => cl_fuelOut hs
  | f + 1, eqs, hasEsc, s, hs => by
    unfold stringBody; cl_simp
    apply cl_ite (fun _ => cl_pure () hs); intro _
    refine cl_bind (cl_nextc hC hs) fun c s1 hs1 => ?_
    cl_simp
    apply cl_ite (fun _ => cl_err hs1); intro _
    apply cl_ite (fun _ => cl_pure () hs1); intro _
    apply cl_ite
    · intro _
      cl_simp
      have htail : ∀ st, P st.done st.decodingErred st.src st.err.isSome →
          ClosedRes P eofOk noEnd ((if (quoteSize == 3) = true then
              EStateM.bind (syntaxerror s!"unterminated triple-quoted string literal (detected at line {s1.lineno})") fun _ =>
                if (c != 10) = true then EStateM.bind (EStateM.modifyGet fun s => ((), { s with done := E_EOFS })) fun _ => EStateM.throw { type := TokKind.ERRORTOKEN.num }
                else EStateM.throw { type := TokKind.ERRORTOKEN.num }
            else
              let jp : Unit → M Unit := fun _ => if (c != 10) = true then EStateM.bind (EStateM.modifyGet fun s => ((), { s with done := E_EOLS })) fun _ => EStateM.throw { type := TokKind.ERRORTOKEN.num }
                else EStateM.throw { type := TokKind.ERRORTOKEN.num }
              if hasEsc = true then EStateM.bind (syntaxerror (s!"unterminated string literal (detected at line {s1.lineno}); " ++ "perhaps you escaped the end quote?")) fun _ => jp ()
              else EStateM.bind (syntaxerror s!"unterminated string literal (detected at line {s1.lineno})") fun _ => jp () : M Unit) st) := by
        intro st hst
        apply cl_ite
        · intro _; exact cl_bind (cl_syntaxerror hC _ hst) fun _ st1 hst1 =>
            cl_ite (fun _ => by cl_simp; exact cl_err (hC.eofs _ _ _ _ hst1)) (fun _ => cl_throw_err hst1)
        · intro _
          have hjp_e : ∀ st1, P st1.done st1.decodingErred st1.src st1.err.isSome →
              ClosedRes P eofOk noEnd ((if (c != 10) = true then EStateM.bind (EStateM.modifyGet fun s => ((), { s with done := E_EOLS })) fun _ => EStateM.throw { type := TokKind.ERRORTOKEN.num }
                else EStateM.throw { type := TokKind.ERRORTOKEN.num } : M Unit) st1) :=
            fun st1 hst1 => cl_ite (fun _ => by cl_simp; exact cl_err (hC.eols _ _ _ _ hst1)) (fun _ => cl_throw_err hst1)
          dsimp only
          exact cl_ite (fun _ => cl_bind (cl_syntaxerror hC _ hst) fun _ st1 hst1 => hjp_e st1 hst1)
            (fun _ => cl_bind (cl_syntaxerror hC _ hst) fun _ st1 hst1 => hjp_e st1 hst1)
      apply cl_ite
      · intro _
        apply cl_ite
        · intro _
          apply cl_ite
          · intro _; exact cl_errMsg_bind hC _ _ hs1
          · intro _; exact cl_errMsg_bind hC _ _ hs1
        · intro _; exact htail _ hs1
      · intro _; exact htail _ hs1
    intro _
    apply cl_ite (fun _ => cl_stringBody quote quoteSize f (eqs + 1) hasEsc s1 hs1); intro _
    apply cl_ite
    · intro _; exact cl_bind (cl_nextc hC hs1) fun c2 s2 hs2 =>
        cl_ite (fun _ => cl_bind (cl_nextc hC hs2) fun _ s3 hs3 => cl_stringBody quote quoteSize f 0 _ s3 hs3)
          (fun _ => cl_stringBody quote quoteSize f 0 _ s2 hs2)
    · intro _; exact cl_stringBody quote quoteSize f 0 hasEsc s1 hs1

private theorem cl_letterQuote {α : Type} (c : Int) (fuel : Nat) {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((letterQuote c fuel : M α) s) := by
  unfold letterQuote; cl_simp
  refine cl_bind (cl_nextc hC hs) fun c1 s1 hs1 => ?_
  apply cl_ite
  · intro _
    refine cl_bind (cl_nextc hC hs1) fun c2 s2 hs2 => ?_
    apply cl_ite
    · intro _; cl_simp
      apply cl_ite
      · intro _; exact cl_bind (cl_backup c2 hs2) fun _ s3 hs3 =>
          cl_bind (cl_stringBody hC c 3 fuel 0 false s3 hs3) fun _ s4 hs4 => by
            cl_simp; exact cl_throw hs4 (fun _ _ _ => by dsimp only; decide)
      · intro _; exact cl_bind (cl_stringBody hC c 3 fuel 0 false s2 hs2) fun _ s4 hs4 => by
          cl_simp; exact cl_throw hs4 (fun _ _ _ => by dsimp only; decide)
    · intro _; cl_simp
      apply cl_ite
      · intro _; exact cl_bind (cl_backup c2 hs2) fun _ s3 hs3 =>
          cl_bind (cl_stringBody hC c 1 fuel 1 false s3 hs3) fun _ s4 hs4 => by
            cl_simp; exact cl_throw hs4 (fun _ _ _ => by dsimp only; decide)
      · intro _; exact cl_bind (cl_stringBody hC c 1 fuel 1 false s2 hs2) fun _ s4 hs4 => by
          cl_simp; exact cl_throw hs4 (fun _ _ _ => by dsimp only; decide)
  · intro _; cl_simp
    apply cl_ite
    · intro _; exact cl_bind (cl_backup c1 hs1) fun _ s3 hs3 =>
        cl_bind (cl_stringBody hC c 1 fuel 0 false s3 hs3) fun _ s4 hs4 => by
          cl_simp; exact cl_throw hs4 (fun _ _ _ => by dsimp only; decide)
    · intro _; exact cl_bind (cl_stringBody hC c 1 fuel 0 false s1 hs1) fun _ s4 hs4 => by
        cl_simp; exact cl_throw hs4 (fun _ _ _ => by dsimp only; decide)

private theorem cl_pushMode (m : Mode) (t : Ret) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (pushMode m t s) := by
  unfold pushMode; split
  · unfold tooManyFStrings; cl_simp
    obtain ⟨s4, hse, hs4⟩ := syntaxerror_ret hC _ s
    exact cl_bind_eq (by rw [hse]; exact hs4 hs) fun t' s5 h hs5 => by
      rw [hse] at h; injection h with ht _; subst ht
      exact cl_throw hs5 (fun _ _ hne => absurd rfl hne)
  · exact hs

omit hC in
private theorem tstr_start_ne_end (b : Bool) :
    (if b = true then TokKind.TSTRING_START.num else TokKind.FSTRING_START.num) ≠ TokKind.ENDMARKER.num := by
  cases b <;> decide

private theorem cl_fStringQuote {α : Type} (c : Int) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((fStringQuote c : M α) s) := by
  unfold fStringQuote; cl_simp
  refine cl_bind (cl_nextc hC hs) fun aq s1 hs1 => ?_
  apply cl_ite
  · intro _
    refine cl_bind (cl_nextc hC hs1) fun aa s2 hs2 => ?_
    apply cl_ite
    · intro _; cl_simp
      apply cl_ite
      · intro _; exact cl_bind (cl_backup aq hs2) fun _ s3 hs3 => by
          cl_simp; exact cl_bind (cl_pushMode hC _ _ hs3) fun _ s4 hs4 =>
            cl_throw hs4 (fun _ _ _ => tstr_start_ne_end _)
      · intro _; cl_simp; exact cl_bind (cl_pushMode hC _ _ hs2) fun _ s4 hs4 =>
          cl_throw hs4 (fun _ _ _ => tstr_start_ne_end _)
    · intro _
      refine cl_bind (cl_backup aa hs2) fun _ s3 hs3 =>
        cl_bind (cl_backup aq hs3) fun _ s4 hs4 => ?_
      cl_simp
      apply cl_ite
      · intro _; exact cl_bind (cl_backup aq hs4) fun _ s5 hs5 => by
          cl_simp; exact cl_bind (cl_pushMode hC _ _ hs5) fun _ s6 hs6 =>
            cl_throw hs6 (fun _ _ _ => tstr_start_ne_end _)
      · intro _; cl_simp; exact cl_bind (cl_pushMode hC _ _ hs4) fun _ s6 hs6 =>
          cl_throw hs6 (fun _ _ _ => tstr_start_ne_end _)
  · intro _; cl_simp
    apply cl_ite
    · intro _; exact cl_bind (cl_backup aq hs1) fun _ s3 hs3 => by
        cl_simp; exact cl_bind (cl_pushMode hC _ _ hs3) fun _ s4 hs4 =>
          cl_throw hs4 (fun _ _ _ => tstr_start_ne_end _)
    · intro _; cl_simp; exact cl_bind (cl_pushMode hC _ _ hs1) fun _ s4 hs4 =>
        cl_throw hs4 (fun _ _ _ => tstr_start_ne_end _)

omit hC in
private theorem cl_punctFString (hC : DoneClosed P eofOk noEnd) (c : Int) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (punctFString c s) := by
  unfold punctFString; cl_simp
  apply cl_ite (fun _ => ?_) (fun _ => cl_pure () hs)
  have hjp : ∀ s1, P s1.done s1.decodingErred s1.src s1.err.isSome →
      ClosedRes P eofOk noEnd ((if (c == 58 && (s.mode.curlyDepth - (if (c != 123) = true then 1 else 0)) == s.mode.curlyExprStart) = true then
        EStateM.bind (EStateM.modifyGet fun s => ((), if s.insideFString then s.setMode fun m => { m with fstringMode := true, inFormatSpec := true } else s)) fun _ =>
        EStateM.bind EStateM.get fun s => EStateM.throw { type := oneChar c, pStart := some (s.start.getD 0), pEnd := some s.cur }
      else EStateM.pure ()) s1) := fun s1 hs1 =>
    cl_ite (fun _ => by
      cl_simp
      exact cl_throw (by split; exact setMode_p _ hs1; exact hs1) (fun _ _ _ => oneChar_ne_end c))
      (fun _ => cl_pure () hs1)
  apply cl_ite
  · intro _; exact cl_bind (cl_setFtstringExpr hC hs) fun b s1 hs1 =>
      cl_ite (fun _ => cl_err hs1) (fun _ => hjp s1 hs1)
  · intro _; exact hjp s hs

private theorem cl_punctTwo (c : Int) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (punctTwo c s) := by
  unfold punctTwo; cl_simp
  refine cl_bind (cl_nextc hC hs) fun c2 s1 hs1 => ?_
  cl_simp
  generalize ht2 : (if c == 60 && c2 == 62 && !s1.barryAsBdfl then TokKind.OP.num else twoChars c c2) = tok2
  have hne2 : tok2 ≠ TokKind.ENDMARKER.num := by rw [← ht2]; split; decide; exact twoChars_ne_end c c2
  apply cl_ite
  · intro _
    refine cl_bind (cl_nextc hC hs1) fun c3 s2 hs2 => ?_
    by_cases ht3 : (threeChars c c2 c3 != TokKind.OP.num) = true
    · simp only [ht3, ↓reduceIte, eb_pure, eb_get, eb_throw]
      exact cl_res_err hs2 (fun _ _ _ => threeChars_ne_end c c2 c3)
    · simp only [ht3, Bool.false_eq_true, ↓reduceIte, eb_assoc]
      exact cl_bind (cl_backup c3 hs2) fun _ s3 hs3 => by
        cl_simp; exact cl_res_err hs3 (fun _ _ _ => hne2)
  · intro _; exact cl_backup c2 hs1

local macro "solve_pb_tail" hC:ident hs:ident : tactic =>
  `(tactic| (
    apply cl_ite
    · intro _; (try cl_simp)
      have hs4 := setMode_p (fun m => { m with curlyDepth := m.curlyDepth - 1 }) $hs
      apply cl_ite (fun _ => cl_errMsg_bind $hC _ _ hs4)
      intro _
      apply cl_ite
      · intro _; exact cl_mod _ (by split <;> first | exact setMode_p _ hs4 | exact hs4)
      · intro _; exact cl_pure () hs4
    · intro _; exact cl_pure () $hs))

private theorem cl_punctBracket (c : Int) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (punctBracket c s) := by
  unfold punctBracket; cl_simp
  apply cl_ite
  · intro _; unfold openBracket; split
    · exact cl_errMsg hC _ hs
    · dsimp only; split; exact setMode_p _ hs; exact hs
  intro _
  apply cl_ite (fun _ => ?_) (fun _ => cl_pure () hs)
  apply cl_ite (fun _ => cl_errMsg_bind hC _ _ hs); intro _
  apply cl_ite (fun _ => cl_errMsg_bind hC _ _ hs); intro _
  apply cl_ite (fun _ => ?_) (fun _ => by solve_pb_tail hC hs)
  cl_simp
  have hs' : P ({ s with level := s.level - 1, parenstack := s.parenstack.drop 1 }).done
      ({ s with level := s.level - 1, parenstack := s.parenstack.drop 1 }).decodingErred
      ({ s with level := s.level - 1, parenstack := s.parenstack.drop 1 }).src
      ({ s with level := s.level - 1, parenstack := s.parenstack.drop 1 }).err.isSome := hs
  apply cl_ite (fun _ => ?_) (fun _ => by solve_pb_tail hC hs')
  apply cl_ite
  · intro _
    apply cl_ite (fun _ => cl_errMsg_bind hC _ _ hs'); intro _
    apply cl_ite
    · intro _; (try cl_simp); solve_pb_tail hC hs'
    · intro _; exact cl_ite (fun _ => cl_errMsg_bind hC _ _ hs') (fun _ => cl_errMsg_bind hC _ _ hs')
  · intro _
    apply cl_ite
    · intro _; (try cl_simp); solve_pb_tail hC hs'
    · intro _; exact cl_ite (fun _ => cl_errMsg_bind hC _ _ hs') (fun _ => cl_errMsg_bind hC _ _ hs')

private theorem cl_punctFinal {α : Type} (c : Int) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((punctFinal c : M α) s) := by
  unfold punctFinal; cl_simp
  apply cl_ite (fun _ => cl_errMsg_bind hC _ _ hs); intro _
  cl_simp
  apply cl_ite
  · intro _; cl_simp; exact cl_throw (setMode_p _ hs) (fun _ _ _ => oneChar_ne_end c)
  · intro _; cl_simp; exact cl_throw hs (fun _ _ _ => oneChar_ne_end c)

private theorem cl_punctuation {α : Type} (c : Int) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((punctuation c : M α) s) := by
  unfold punctuation; cl_simp
  exact cl_bind (cl_punctFString hC c hs) fun _ s1 hs1 =>
    cl_bind (cl_punctTwo hC c hs1) fun _ s2 hs2 =>
      cl_bind (cl_punctBracket hC c hs2) fun _ s3 hs3 => cl_punctFinal hC c hs3

theorem cl_fromFStringQuote (c : Int) (fuel : Nat) {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (fromFStringQuote c fuel s) := by
  unfold fromFStringQuote; cl_simp
  apply cl_ite (fun _ => cl_bind (cl_fStringQuote hC c hs) fun _ s1 hs1 =>
    cl_ite (fun _ => cl_bind (cl_letterQuote hC c fuel hs1) fun _ s2 hs2 =>
      cl_ite (fun _ => cl_continuationLine_err hC hs2 fun _ s3 _ hs3 => by cl_simp; exact cl_pure () hs3)
        (fun _ => cl_punctuation hC c hs2))
      (fun _ => cl_ite (fun _ => cl_continuationLine_err hC hs1 fun _ s2 _ hs2 => by cl_simp; exact cl_pure () hs2)
        (fun _ => cl_punctuation hC c hs1)))
  intro _
  apply cl_ite (fun _ => cl_bind (cl_letterQuote hC c fuel hs) fun _ s1 hs1 =>
    cl_ite (fun _ => cl_continuationLine_err hC hs1 fun _ s2 _ hs2 => by cl_simp; exact cl_pure () hs2)
      (fun _ => cl_punctuation hC c hs1))
  intro _
  apply cl_ite (fun _ => cl_continuationLine_err hC hs fun _ s1 _ hs1 => by cl_simp; exact cl_pure () hs1)
  intro _; exact cl_punctuation hC c hs

theorem cl_prefixLoop :
    ∀ f b r u ff t (c : Int) (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (prefixLoop f b r u ff t c s)
  | 0, _, _, _, _, _, _, _, hs => cl_fuelOut hs
  | f + 1, b, r, u, ff, t, c, s, hs => by
    unfold prefixLoop; cl_simp
    apply cl_ite (fun _ => cl_pure _ hs); intro _
    refine cl_bind (cl_nextc hC hs) fun c1 s1 hs1 => ?_
    apply cl_ite
    · intro _; refine cl_bind (cl_prefixError hC _ _ _ _ _ hs1) fun pe s2 hs2 => ?_
      apply cl_ite (fun _ => cl_err hs2) fun _ => cl_ite (fun _ => cl_pure _ hs2) (fun _ => cl_pure _ hs2)
    · intro _; exact cl_prefixLoop f _ _ _ _ _ c1 s1 hs1

private theorem cl_commentBranch_eat :
    ∀ f (c : Int) (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (commentBranch.eat f c s)
  | 0, _, _, hs => cl_fuelOut hs
  | f + 1, c, s, hs => by
    unfold commentBranch.eat; cl_simp
    exact cl_ite (fun _ => cl_bind (cl_nextc hC hs) fun c1 s1 hs1 => cl_commentBranch_eat f c1 s1 hs1)
      (fun _ => cl_pure c hs)

private theorem cl_commentBranch (fuel : Nat) (bl : Bool) (c : Int) {s : TokState}
    (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (commentBranch fuel bl c s) := by
  unfold commentBranch; cl_simp
  refine cl_bind (cl_commentBranch_eat hC fuel c s hs) fun c1 s1 hs1 => ?_
  cl_simp
  apply cl_ite
  · intro _
    cases commentBranch.go s1 _ _ _ with
    | none =>
      cl_simp
      apply cl_ite
      · intro _; exact cl_bind (cl_backup c1 hs1) fun _ s3 hs3 => by
          cl_simp; exact cl_throw hs3 (fun _ _ _ => by dsimp only; decide)
      · intro _; exact cl_pure c1 hs1
    | some p =>
      refine cl_bind (cl_backup c1 hs1) fun _ s2 hs2 => ?_
      cl_simp
      apply cl_ite
      · intro _
        apply cl_ite
        · intro _; exact cl_bind (cl_nextc hC hs2) fun _ s3 hs3 => by
            cl_simp; exact cl_res_err hs3 (fun _ _ _ => by dsimp only; decide)
        · intro _; cl_simp; exact cl_res_err hs2 (fun _ _ _ => by dsimp only; decide)
      · intro _; cl_simp; exact cl_res_err hs2 (fun _ _ _ => by dsimp only; decide)
  · intro _
    apply cl_ite
    · intro _; exact cl_bind (cl_backup c1 hs1) fun _ s3 hs3 => by
        cl_simp; exact cl_throw hs3 (fun _ _ _ => by dsimp only; decide)
    · intro _; exact cl_pure c1 hs1

private theorem cl_verifyIdentifier {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (verifyIdentifier s) := by
  unfold verifyIdentifier; cl_simp
  apply cl_ite (fun _ => cl_pure true hs); intro _
  apply cl_ite (fun _ => cl_pure false hs); intro _
  apply cl_ite (fun _ => ?_) (fun _ => cl_pure true hs)
  apply cl_ite
  · intro _; cl_simp
    exact cl_ite (fun _ => cl_bind (cl_syntaxerror hC _ hs) fun _ s2 hs2 => cl_pure false hs2)
      (fun _ => cl_bind (cl_syntaxerror hC _ hs) fun _ s2 hs2 => cl_pure false hs2)
  · intro _
    exact cl_ite (fun _ => cl_bind (cl_syntaxerror hC _ hs) fun _ s2 hs2 => cl_pure false hs2)
      (fun _ => cl_bind (cl_syntaxerror hC _ hs) fun _ s2 hs2 => cl_pure false hs2)

private theorem cl_idTail :
    ∀ f (c : Int) (n : Bool) (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (againPass.idTail f c n s)
  | 0, _, _, _, hs => cl_fuelOut hs
  | f + 1, c, n, s, hs => by
    unfold againPass.idTail; cl_simp
    exact cl_ite (fun _ => cl_bind (cl_nextc hC hs) fun c1 s1 hs1 => cl_idTail f c1 _ s1 hs1)
      (fun _ => cl_pure (c, n) hs)

local macro "eb_head" : tactic =>
  `(tactic| repeat (first | rw [eb_mod] | rw [eb_get] | rw [eb_throw] | rw [eb_pure]))

local macro "solve_again_dot_tail" hC:ident c4:ident hs4:ident : tactic =>
  `(tactic| (
    apply cl_ite
    · intro _; refine cl_bind (cl_nextc $hC $hs4) fun c5 s5 hs5 => ?_
      apply cl_ite
      · intro _; eb_head; exact cl_res_err hs5 (fun _ _ _ => by dsimp only; decide)
      · intro _; exact cl_bind (cl_backup c5 hs5) fun _ s6 hs6 =>
          cl_bind (cl_backup 46 hs6) fun _ s7 hs7 => by eb_head; exact cl_res_err hs7 (fun _ _ _ => by dsimp only; decide)
    · intro _; exact cl_bind (cl_backup $c4 $hs4) fun _ s5 hs5 => by eb_head; exact cl_res_err hs5 (fun _ _ _ => by dsimp only; decide)))

local macro "solve_again_c3" hC:ident fuel:ident c3:ident hs3:ident : tactic =>
  `(tactic| (
    apply cl_ite
    · intro _; eb_head
      apply cl_ite
      · intro _
        apply cl_ite
        · intro _; eb_head; exact cl_res_err $hs3 (fun _ _ _ => by dsimp only; decide)
        · intro _; exact cl_pure Jump.nextline $hs3
      · intro _
        apply cl_ite
        · intro _; eb_head; exact cl_res_err $hs3 (fun _ _ _ => by dsimp only; decide)
        · intro _; eb_head; exact cl_res_err $hs3 (fun _ _ _ => by dsimp only; decide)
    intro _
    apply cl_ite
    · intro _
      refine cl_bind (cl_nextc $hC $hs3) fun c4 s4 hs4 => ?_
      apply cl_ite
      · intro _; refine cl_bind (cl_fractionPart $hC $fuel c4 hs4) fun _ s5 hs5 => ?_
        solve_again_dot_tail $hC c4 hs5
      · intro _; solve_again_dot_tail $hC c4 hs4
    intro _
    apply cl_ite
    · intro _; exact cl_bind (cl_numberBranch $hC $c3 $fuel $hs3) fun _ s4 hs4 =>
        cl_bind (cl_fromFStringQuote $hC $c3 $fuel hs4) fun _ s5 hs5 => cl_pure Jump.again hs5
    · intro _; exact cl_bind (cl_fromFStringQuote $hC $c3 $fuel $hs3) fun _ s4 hs4 => cl_pure Jump.again hs4))

private theorem cl_eof_emit {α : Type} {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd ((EStateM.Result.error { type := if (s.done == E_EOF) = true then TokKind.ENDMARKER.num else TokKind.ERRORTOKEN.num } s) : EStateM.Result Ret TokState α) := by
  by_cases hde : (s.done == E_EOF) = true
  · simp only [hde, ↓reduceIte]
    exact cl_res_err hs (fun hne _ _ => absurd (beq_iff_eq.mp hde) (hC.ne_end_states hne _ _ _ _ hs).1)
  · simp only [hde, Bool.false_eq_true, ↓reduceIte]; exact cl_err hs

local macro "solve_again_after" hC:ident fuel:ident c2:ident s2:ident hs2:ident : tactic =>
  `(tactic| (
    apply cl_ite
    · intro his; eb_head
      exact cl_res_err $hs2 (fun hne _ _ => absurd (beq_iff_eq.mp his) (($hC).ne_end_states hne _ _ _ _ $hs2).2)
    intro _
    apply cl_ite
    · intro _
      apply cl_ite (fun _ => by eb_head; exact cl_err $hs2); intro _
      eb_head; exact cl_eof_emit $hC $hs2
    intro _
    apply cl_ite
    · intro _
      refine cl_bind (cl_prefixLoop $hC 8 false false false false false $c2 $s2 $hs2) fun p s3 hs3 => ?_
      cases p with
      | fQuote cq => exact cl_bind (cl_fromFStringQuote $hC cq $fuel hs3) fun _ s4 hs4 => cl_pure Jump.again hs4
      | lQuote cq =>
        refine cl_bind (cl_letterQuote $hC cq $fuel hs3) fun _ s4 hs4 => ?_
        apply cl_ite
        · intro _; refine cl_bind (cl_nextc $hC hs4) fun c3 s5 hs5 => ?_; solve_again_c3 $hC $fuel c3 hs5
        · intro _; eb_head; solve_again_c3 $hC $fuel $c2 hs4
      | ident ci =>
        refine cl_bind (cl_idTail $hC $fuel ci false s3 hs3) fun cn s4 hs4 =>
          cl_bind (cl_backup cn.1 hs4) fun _ s5 hs5 => ?_
        apply cl_ite
        · intro _; refine cl_bind (cl_verifyIdentifier $hC hs5) fun b s6 hs6 => ?_
          apply cl_ite (fun _ => cl_err hs6)
          intro _; eb_head; exact cl_res_err hs6 (fun _ _ _ => by dsimp only; decide)
        · intro _; eb_head; exact cl_res_err hs5 (fun _ _ _ => by dsimp only; decide)
    intro _
    apply cl_ite
    · intro _; refine cl_bind (cl_nextc $hC $hs2) fun c3 s3 hs3 => ?_; solve_again_c3 $hC $fuel c3 hs3
    · intro _; eb_head; solve_again_c3 $hC $fuel $c2 $hs2))

theorem cl_againPass (fuel : Nat) (bl : Bool) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (againPass fuel bl s) := by
  unfold againPass; cl_simp
  refine cl_bind (cl_skipWhile hC _ fuel _ hs) fun c1 s1 hs1 => ?_
  eb_head
  apply cl_ite
  · intro _; refine cl_bind (cl_commentBranch hC fuel bl c1 hs1) fun c2 s2 hs2 => ?_
    eb_head; solve_again_after hC fuel c2 s2 hs2
  · intro _
    eb_head
    let s1' : TokState := { s1 with start := some (s1.cur - if (s1.cur == 0) = true then 0 else 1), startingColOffset := s1.colOffset - 1 }
    have hs1' : P s1'.done s1'.decodingErred s1'.src s1'.err.isSome := hs1
    solve_again_after hC fuel c1 s1' hs1'

private theorem cl_indentStack (col altcol : Nat) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (indentStack col altcol s) := by
  unfold indentStack
  split
  · split; · exact cl_tabError hC hs
    · exact hs
  · split
    · unfold pushIndent; split
      · unfold tooDeep; cl_simp; exact cl_throw_err (hC.toodeep _ _ _ _ hs)
      · split; · exact cl_tabError hC hs
        · exact hs
    · unfold dedentTo; cl_simp
      refine cl_bind (cl_popIndents col (s.indent + 1) s hs) fun _ s1 hs1 => ?_
      cl_simp
      apply cl_ite (fun _ => by cl_simp; exact cl_err (hC.dedent _ _ _ _ hs1)) fun _ =>
        cl_ite (fun _ => cl_tabError hC hs1) (fun _ => cl_pure () hs1)

private theorem cl_indentation_scan :
    ∀ f col altcol contCol (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (indentation.scan f col altcol contCol s)
  | 0, _, _, _, _, hs => cl_fuelOut hs
  | f + 1, col, altcol, contCol, s, hs => by
    unfold indentation.scan; cl_simp
    exact cl_bind (cl_nextc hC hs) fun c s1 hs1 =>
      cl_ite (fun _ => cl_indentation_scan f _ _ _ s1 hs1) fun _ =>
        cl_ite (fun _ => by cl_simp; exact cl_indentation_scan f _ _ _ s1 hs1) fun _ =>
          cl_ite (fun _ => cl_indentation_scan f _ _ _ s1 hs1) fun _ =>
            cl_ite (fun _ => cl_continuationLine_err hC hs1 fun _ s2 _ hs2 => cl_indentation_scan f _ _ _ s2 hs2) fun _ => by
              cl_simp; exact cl_ite (fun _ => cl_throw_err hs1) (fun _ => cl_pure _ hs1)

theorem cl_indentation (fuel : Nat) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (indentation fuel s) := by
  unfold indentation; cl_simp
  refine cl_bind (cl_indentation_scan hC fuel 0 0 0 _ hs) fun res s1 hs1 =>
    cl_bind (cl_backup res.2.2.2 hs1) fun _ s2 hs2 => ?_
  cl_simp
  exact cl_ite (fun _ => cl_bind (cl_indentStack hC _ _ hs2) fun _ s3 hs3 => cl_pure _ hs3) (fun _ => cl_pure _ hs2)

local macro "solve_normal_after" hC:ident ih:ident bl:ident hs1:ident : tactic =>
  `(tactic| (
    cl_simp
    apply cl_ite
    · intro _
      apply cl_ite
      · intro _; cl_simp
        apply cl_ite (fun _ => by cl_simp; exact cl_res_err $hs1 (fun _ _ _ => by dsimp only; decide))
          (fun _ => by cl_simp; exact cl_res_err $hs1 (fun _ _ _ => by dsimp only; decide))
      · intro _; cl_simp
        apply cl_ite (fun _ => by cl_simp; exact cl_res_err $hs1 (fun _ _ _ => by dsimp only; decide))
          (fun _ => by cl_simp; exact cl_res_err $hs1 (fun _ _ _ => by dsimp only; decide))
    · intro _
      exact cl_bind (cl_nextc $hC $hs1) fun c s2 hs2 =>
        cl_bind (cl_backup c hs2) fun _ s3 hs3 => $ih (some $bl) s3 hs3))

theorem normalMode_closed (fuel : Nat) :
    ∀ f (st : Option Bool) (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (normalMode fuel f st s)
  | 0, _, _, hs => cl_fuelOut hs
  | f + 1, none, s, hs => by
    unfold normalMode; cl_simp
    let ih := normalMode_closed fuel f
    apply cl_ite
    · intro _; refine cl_bind (cl_indentation hC fuel hs) fun bl s1 hs1 => ?_; solve_normal_after hC ih bl hs1
    · intro _; let bl : Bool := false; solve_normal_after hC ih bl hs
  | f + 1, some bl, s, hs => by
    unfold normalMode; cl_simp
    exact cl_bind (cl_againPass hC fuel bl hs) fun j s1 hs1 => by
      cases j <;> exact normalMode_closed fuel f _ s1 hs1

theorem cl_fstringMiddle :
    ∀ f eqs ue (s : TokState), P s.done s.decodingErred s.src s.err.isSome →
      ClosedRes P eofOk noEnd (fstringMiddle f eqs ue s)
  | 0, _, _, _, hs => cl_fuelOut hs
  | f + 1, eqs, ue, s, hs => by
    unfold fstringMiddle; cl_simp
    apply cl_ite (fun _ => cl_pure () hs); intro _
    refine cl_bind (cl_nextc hC hs) fun c s1 hs1 => ?_
    cl_simp
    apply cl_ite (fun _ => cl_err hs1); intro _
    apply cl_ite
    · intro _
      apply cl_ite (fun _ => cl_err hs1); intro _
      apply cl_ite
      · intro _
        apply cl_ite (fun _ => cl_errMsg_bind hC _ _ hs1) fun _ =>
          cl_bind (cl_backup c hs1) fun _ s2 hs2 => by
            cl_simp; exact cl_res_err (setMode_p _ hs2) (fun _ _ _ => mode_middle_ne_end _)
      intro _
      cl_simp
      apply cl_ite
      · intro _; exact cl_bind (cl_syntaxerror hC _ hs1) fun _ s2 hs2 =>
          cl_ite (fun _ => by cl_simp; exact cl_err (hC.eofs _ _ _ _ hs2)) (fun _ => cl_throw_err hs2)
      · intro _; exact cl_errMsg hC _ hs1
    intro _
    apply cl_ite (fun _ => cl_fstringMiddle f (eqs + 1) ue s1 hs1); intro _
    apply cl_ite
    · intro _
      refine cl_bind (cl_nextc hC hs1) fun pk s2 hs2 => ?_
      apply cl_ite
      · intro _
        refine cl_bind (cl_backup pk hs2) fun _ s3 hs3 =>
          cl_bind (cl_setExprStart hs3) fun _ s4 hs4 =>
            cl_bind (cl_backup c hs4) fun _ s5 hs5 => ?_
        cl_simp
        have hs5' := setMode_p (fun m => { m with curlyExprStart := m.curlyExprStart + 1 }) hs5
        apply cl_ite (fun _ => cl_errMsg_bind hC _ _ hs5') fun _ => by
          cl_simp; exact cl_throw (setMode_p _ hs5') (fun _ _ _ => mode_middle_ne_end _)
      · intro _; cl_simp; exact cl_throw hs2 (fun _ _ _ => mode_middle_ne_end _)
    intro _
    apply cl_ite
    · intro _
      apply cl_ite (fun _ => by cl_simp; exact cl_res_err hs1 (fun _ _ _ => mode_middle_ne_end _)) fun _ =>
        cl_bind (cl_nextc hC hs1) fun pk s2 hs2 =>
          cl_ite (fun _ => by cl_simp; exact cl_throw hs2 (fun _ _ _ => mode_middle_ne_end _)) fun _ =>
            cl_bind (cl_backup pk hs2) fun _ s3 hs3 =>
              cl_bind (cl_backup c hs3) fun _ s4 hs4 => by
                cl_simp; exact cl_throw (setMode_p _ hs4) (fun _ _ _ => mode_middle_ne_end _)
    intro _
    apply cl_ite
    · intro _
      refine cl_bind (cl_nextc hC hs1) fun pk s2 hs2 => ?_
      have hpk : ∀ (pk2 : Int) (s3 : TokState), P s3.done s3.decodingErred s3.src s3.err.isSome →
          ClosedRes P eofOk noEnd (((if (pk2 == 123 || pk2 == 125) = true then
            if (!s.mode.raw) = true then
              EStateM.bind (warnInvalidEscape pk2.toNat) fun _ => EStateM.bind (backup pk2) fun _ => fstringMiddle f 0 ue
            else EStateM.bind (backup pk2) fun _ => fstringMiddle f 0 ue
          else if (!s.mode.raw && pk2 == 78) = true then
            EStateM.bind nextc fun pk3 =>
              if (pk3 == 123) = true then fstringMiddle f 0 true
              else EStateM.bind (backup pk3) fun _ => fstringMiddle f 0 ue
          else fstringMiddle f 0 ue) : M Unit) s3) := by
        intro pk2 s3 hs3
        apply cl_ite
        · intro _
          apply cl_ite
          · intro _; exact cl_bind (cl_warnInvalidEscape _ hs3) fun _ s4 hs4 =>
              cl_bind (cl_backup pk2 hs4) fun _ s5 hs5 => cl_fstringMiddle f 0 ue s5 hs5
          · intro _; exact cl_bind (cl_backup pk2 hs3) fun _ s4 hs4 => cl_fstringMiddle f 0 ue s4 hs4
        intro _
        apply cl_ite
        · intro _; exact cl_bind (cl_nextc hC hs3) fun pk3 s4 hs4 =>
            cl_ite (fun _ => cl_fstringMiddle f 0 true s4 hs4) fun _ =>
              cl_bind (cl_backup pk3 hs4) fun _ s5 hs5 => cl_fstringMiddle f 0 ue s5 hs5
        · intro _; exact cl_fstringMiddle f 0 ue s3 hs3
      apply cl_ite
      · intro _; exact cl_bind (cl_nextc hC hs2) fun pk2 s3 hs3 => hpk pk2 s3 hs3
      · intro _; cl_simp; exact hpk pk s2 hs2
    · intro _; exact cl_fstringMiddle f 0 ue s1 hs1

private theorem cl_atEnd (cur : Mode) :
    ∀ n (s : TokState), P s.done s.decodingErred s.src s.err.isSome → ClosedRes P eofOk noEnd (fstringMode.atEnd cur n s)
  | 0, _, hs => cl_pure true hs
  | n + 1, s, hs => by
    unfold fstringMode.atEnd; cl_simp
    exact cl_bind (cl_nextc hC hs) fun q s1 hs1 =>
      cl_ite (fun _ => cl_bind (cl_backup q hs1) fun _ s2 hs2 => cl_pure false hs2)
        (fun _ => cl_atEnd cur n s1 hs1)

local macro "solve_fs_after" hC:ident fuel:ident s2:ident hs2:ident : tactic =>
  `(tactic| (
    refine cl_bind (cl_atEnd $hC _ _ $s2 $hs2) fun b s3 hs3 => ?_
    apply cl_ite
    · intro _; cl_simp; exact cl_bind (cl_popMode hs3) fun _ s4 hs4 => cl_throw hs4 (fun _ _ _ => mode_end_ne_end _)
    · intro _; cl_simp
      exact cl_bind (cl_fstringMiddle $hC $fuel 0 false _ hs3) fun _ s4 hs4 =>
        cl_bind (cl_forM_int _ s4 hs4) fun _ s5 hs5 => by
          cl_simp; exact cl_throw hs5 (fun _ _ _ => mode_middle_ne_end _)))

local macro "solve_fs_bk" hC:ident fuel:ident sc:ident hs4:ident : tactic =>
  `(tactic| (
    refine cl_bind (cl_backup $sc $hs4) fun _ s5 hs5 => ?_
    apply cl_ite
    · intro _; cl_simp
      have hs5' := setMode_p (fun m => { m with curlyExprStart := m.curlyExprStart + 1 }) hs5
      apply cl_ite (fun _ => cl_errMsg_bind $hC _ _ hs5')
      intro _; cl_simp
      refine cl_bind (normalMode_closed $hC $fuel $fuel none _ (setMode_p _ hs5')) fun _ s6 hs6 => ?_
      solve_fs_after $hC $fuel s6 hs6
    · intro _; solve_fs_after $hC $fuel s5 hs5))

theorem fstringMode_closed (fuel : Nat) {s : TokState} (hs : P s.done s.decodingErred s.src s.err.isSome) :
    ClosedRes P eofOk noEnd (fstringMode fuel s) := by
  unfold fstringMode; cl_simp
  refine cl_bind (cl_nextc hC hs) fun sc s1 hs1 => ?_
  apply cl_ite
  · intro _
    refine cl_bind (cl_nextc hC hs1) fun pk1 s2 hs2 =>
      cl_bind (cl_backup pk1 hs2) fun _ s3 hs3 => ?_
    apply cl_ite
    · intro _; refine cl_bind (cl_setExprStart hs3) fun _ s4 hs4 => ?_; solve_fs_bk hC fuel sc hs4
    · intro _; solve_fs_bk hC fuel sc hs3
  · intro _; refine cl_bind (cl_backup sc hs1) fun _ s2 hs2 => ?_; solve_fs_after hC fuel s2 hs2

end ClosedSweep

theorem tokenizerGet_noDecode {s : TokState} (hd : NoDecode s.done s.decodingErred) :
    let r := tokenizerGet s
    NoDecode r.1.done r.1.decodingErred := by
  unfold tokenizerGet; dsimp only
  let s0 : TokState := { s with metadata := none }
  have hbody : ClosedRes NoDecode4 true false
      ((if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0) := by
    split
    · exact fstringMode_closed doneClosed_noDecode _ hd
    · exact normalMode_closed doneClosed_noDecode _ _ _ _ hd
  cases hb : (if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0 with
  | ok _ s1 =>
    rw [hb] at hbody; dsimp only [ClosedRes] at hbody
    simp only [↓reduceIte]
    exact ⟨hbody.1, by decide⟩
  | error r s1 =>
    rw [hb] at hbody; dsimp only [ClosedRes] at hbody
    rcases hbody with ⟨h, _⟩ | ⟨hs1, _⟩
    · cases h
    · by_cases hf : r.fuelOut = true
      · simp only [hf, ↓reduceIte]; exact ⟨hs1.1, by decide⟩
      · simp only [hf, Bool.false_eq_true, ↓reduceIte, hs1.1]
        exact ⟨rfl, hs1.2⟩

theorem tokenizerGet_poisoned {s : TokState} (hp : Poisoned s) :
    let r := tokenizerGet s
    r.2.1 = TokKind.ERRORTOKEN.num ∨ (Poisoned r.1 ∧ r.2.1 ≠ TokKind.ENDMARKER.num) := by
  unfold tokenizerGet; dsimp only
  let s0 : TokState := { s with metadata := none }
  have hbody : ClosedRes PoisonedD false true
      ((if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0) := by
    split
    · exact fstringMode_closed doneClosed_poisoned _ hp
    · exact normalMode_closed doneClosed_poisoned _ _ _ _ hp
  cases hb : (if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0 with
  | ok _ s1 => exact Or.inl rfl
  | error r s1 =>
    rw [hb] at hbody; dsimp only [ClosedRes] at hbody
    by_cases hf : r.fuelOut = true
    · simp only [hf, ↓reduceIte]; exact Or.inl trivial
    · simp only [hf, Bool.false_eq_true, ↓reduceIte]
      by_cases hde : s1.decodingErred = true
      · simp only [hde, ↓reduceIte]; exact Or.inl trivial
      · simp only [hde, Bool.false_eq_true, ↓reduceIte]
        rcases hbody with ⟨_, hf' | herr⟩ | ⟨hs1, hne⟩
        · exact absurd hf' hf
        · exact Or.inl herr
        · by_cases herr : r.type = TokKind.ERRORTOKEN.num
          · exact Or.inl herr
          · exact Or.inr ⟨hs1, hne rfl (Bool.eq_false_iff.mpr hf) herr⟩


theorem tokenizerGet_src (s : TokState) : (tokenizerGet s).1.src = s.src := by
  unfold tokenizerGet; dsimp only
  let s0 : TokState := { s with metadata := none }
  have hbody : ClosedRes (fun _ _ src _ => src = s.src) true false
      ((if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0) := by
    split
    · exact fstringMode_closed (doneClosed_src s.src) _ rfl
    · exact normalMode_closed (doneClosed_src s.src) _ _ _ _ rfl
  cases hb : (if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0 with
  | ok _ s1 => rw [hb] at hbody; exact hbody
  | error r s1 =>
    rw [hb] at hbody; dsimp only [ClosedRes] at hbody
    rcases hbody with ⟨h, _⟩ | ⟨hs1, _⟩
    · cases h
    · by_cases hf : r.fuelOut = true
      · simp only [hf, ↓reduceIte]; exact hs1
      · simp only [hf, Bool.false_eq_true, ↓reduceIte]
        by_cases hd : s1.decodingErred = true <;> simp only [hd, ↓reduceIte, Bool.false_eq_true] <;> exact hs1

theorem tokenizerGet_err_mono {s : TokState} (he : s.err.isSome = true) :
    (tokenizerGet s).1.err.isSome = true := by
  unfold tokenizerGet; dsimp only
  let s0 : TokState := { s with metadata := none }
  have hbody : ClosedRes (fun _ _ _ e => e = true) true false
      ((if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0) := by
    split
    · exact fstringMode_closed doneClosed_err _ he
    · exact normalMode_closed doneClosed_err _ _ _ _ he
  cases hb : (if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0 with
  | ok _ s1 => rfl
  | error r s1 =>
    rw [hb] at hbody; dsimp only [ClosedRes] at hbody
    rcases hbody with ⟨h, _⟩ | ⟨hs1, _⟩
    · cases h
    · by_cases hf : r.fuelOut = true
      · simp only [hf, ↓reduceIte]; rfl
      · simp only [hf, Bool.false_eq_true, ↓reduceIte]
        by_cases hd : s1.decodingErred = true <;> simp only [hd, ↓reduceIte, Bool.false_eq_true] <;> exact hs1

end PyLean.PyGrammar.Peg
