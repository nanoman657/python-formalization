import PyLean.PyGrammar.Peg.LexPosClosed
import PyLean.PyGrammar.Peg.Interp

/-!
Token-stream position invariants for `parseStr {} src .file`.

Combines `LexPosBase`, `LexPosScan`, and `LexPosClosed` to prove:
- `tokenizerGet_spec`: from a `Clean` state (`TokBoundary ∧ (done = E_OK ∨ done = E_EOF)`) with
  `NoCR s.src`, every non-error emission either transitions to `Poisoned` (never emitting `ENDMARKER`)
  or stays `Clean`, advances `(lineno, colOffset)` monotonically, and yields `LocValid` (and `posLt`
  when `isStrictWidth`) on every non-whitespace token.
- `TokStreamInv`: preserved by `fillToken`, `ensureToken`, `raiseError*`, and all parser state
  updates. Whenever `parseStr {} src .file = .ok t`, `p.tok.err = none` and `ENDMARKER` was matched,
  ruling out both error and `Poisoned` branches and yielding `Clean p.tok ∧ ToksOk p.tokens p.tok`.
-/

namespace PyLean.PyGrammar.Peg

open Lexer

set_option linter.unusedSimpArgs false

/-- Input byte array contains no raw carriage return (`13`). -/
def NoCR (src : Array Nat) : Prop :=
  ∀ i, src.getD i 0 ≠ 13

private theorem translateNewlines_go_no13 :
    ∀ (s : List Nat) (skip : Bool) (c : Nat) (acc : List Nat),
      (∀ x ∈ acc, x ≠ 13) →
      ∀ x ∈ (translateNewlines.go false s skip c acc).1, x ≠ 13
  | [], _, _, _, hacc => hacc
  | c0 :: rest, skip, c, acc, hacc => by
    unfold translateNewlines.go
    by_cases h1 : (skip && c0 == 10) = true
    · simp only [h1, ↓reduceIte]
      cases rest with
      | nil => exact hacc
      | cons c1 rest' =>
        by_cases h2 : (!false && c1 == 13) = true
        · simp only [h2, ↓reduceIte]
          exact translateNewlines_go_no13 rest' true 10 (10 :: acc) fun x hx => by
            simp only [List.mem_cons] at hx
            rcases hx with rfl | hx
            · decide
            · exact hacc x hx
        · simp only [h2, Bool.false_eq_true, ↓reduceIte]
          have hc1 : c1 ≠ 13 := fun h => by subst h; simp at h2
          exact translateNewlines_go_no13 rest' false c1 (c1 :: acc) fun x hx => by
            simp only [List.mem_cons] at hx
            rcases hx with rfl | hx
            · exact hc1
            · exact hacc x hx
    · simp only [h1, Bool.false_eq_true, ↓reduceIte]
      by_cases h2 : (!false && c0 == 13) = true
      · simp only [h2, ↓reduceIte]
        exact translateNewlines_go_no13 rest true 10 (10 :: acc) fun x hx => by
          simp only [List.mem_cons] at hx
          rcases hx with rfl | hx
          · decide
          · exact hacc x hx
      · simp only [h2, Bool.false_eq_true, ↓reduceIte]
        have hc0 : c0 ≠ 13 := fun h => by subst h; simp at h2
        exact translateNewlines_go_no13 rest false c0 (c0 :: acc) fun x hx => by
          simp only [List.mem_cons] at hx
          rcases hx with rfl | hx
          · exact hc0
          · exact hacc x hx

theorem translateNewlines_noCR (src : List Nat) :
    NoCR (translateNewlines src true false).toArray := by
  intro i
  unfold translateNewlines
  have hgo := translateNewlines_go_no13 (src.takeWhile (· != 0)) false 0 [] (fun _ h => by cases h)
  generalize hr : translateNewlines.go false (src.takeWhile (· != 0)) false 0 [] = r at hgo ⊢
  obtain ⟨acc, c⟩ := r
  dsimp only at hgo ⊢
  let l : List Nat := (if (true && c != 10 && c != 0) = true then 10 :: acc else acc).reverse
  have hall : ∀ x ∈ l, x ≠ 13 := by
    intro x hx
    dsimp only [l] at hx
    rw [List.mem_reverse] at hx
    split at hx
    · simp only [List.mem_cons] at hx
      rcases hx with rfl | hx
      · decide
      · exact hgo x hx
    · exact hgo x hx
  change l.toArray.getD i 0 ≠ 13
  simp only [Array.getD]
  split
  · rename_i hlt
    exact hall _ (by simpa using List.getElem_mem (l := l) (n := i) (by simpa using hlt))
  · decide

theorem nextcS_src (s : TokState) : (nextcS s).2.src = s.src := by
  have hu : (underflow s).2.src = s.src := by
    unfold underflow; dsimp only; repeat (first | rfl | split)
  unfold nextcS; split
  · unfold nextcFast; split <;> rfl
  · split
    · rfl
    · generalize hru : underflow s = ru at hu ⊢
      obtain ⟨rc, s1⟩ := ru; dsimp only at hu ⊢
      split
      · exact hu
      · split
        · unfold syntaxErrorRange; dsimp only; split <;> exact hu
        · unfold nextcFast; split <;> exact hu

theorem backupState_src (c : Int) (s : TokState) : (backupState c s).src = s.src := by
  unfold backupState; split <;> rfl

theorem setMode_src (f : Mode → Mode) (s : TokState) : (s.setMode f).src = s.src := by
  unfold TokState.setMode; cases s.modes <;> rfl

theorem nextcS_ne_13 {s : TokState} (hcr : NoCR s.src) :
    (nextcS s).1 ≠ 13 ∧ NoCR (nextcS s).2.src := by
  have hsrc : NoCR (nextcS s).2.src := by rw [nextcS_src]; exact hcr
  refine ⟨?_, hsrc⟩
  have hu : (underflow s).2.src = s.src := by
    unfold underflow; dsimp only; repeat (first | rfl | split)
  unfold nextcS; split
  · unfold nextcFast TokState.at; split <;> (dsimp only; first | decide | exact fun h => by have := hcr s.cur; omega)
  · split
    · dsimp only; decide
    · generalize hru : underflow s = ru at hu ⊢
      obtain ⟨rc, s1⟩ := ru; dsimp only at hu ⊢
      split
      · dsimp only; decide
      · split
        · dsimp only; decide
        · unfold nextcFast TokState.at; split <;> (dsimp only; first | decide | exact fun h => by have := hcr s1.cur; rw [← hu] at this; omega)

private theorem TokInv.col_nn {s : TokState} (h : TokInv s) (hd : s.done = E_OK) (hl : 1 ≤ s.lineno) :
    0 ≤ s.colOffset := by
  obtain ⟨_, _, hls, _, _, hinit⟩ := h.ok hd
  rcases hinit with ⟨h0, _, _, _, _⟩ | ⟨_, hc⟩
  · omega
  · omega

private theorem TokInv.setMode {s : TokState} (h : TokInv s) (f : Mode → Mode) :
    TokInv (s.setMode f) := by
  refine ⟨by rw [setMode_src]; exact h.endsNL, h.noExtra, h.noTypeComments, h.noReadline,
    h.noPrompt, h.linenoNN, fun hd => ?_⟩
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h.ok hd
  exact ⟨h1, by rw [setMode_src]; exact h2, h3, h4, by rw [setMode_src]; exact h5, h6⟩

private theorem prefixLoop_src (f : Nat) (b r u ff t : Bool) (c : Int) {s s' : TokState} {p : Prefix}
    (h : prefixLoop f b r u ff t c s = .ok p s') : s'.src = s.src := by
  have hcl := cl_prefixLoop (doneClosed_src s.src) f b r u ff t c s rfl
  rw [h] at hcl; exact hcl

private theorem fromFStringQuote_ok_src (c : Int) (fuel : Nat) {s s' : TokState}
    (hok : fromFStringQuote c fuel s = .ok () s') : s'.src = s.src := by
  have hcl := cl_fromFStringQuote (doneClosed_src s.src) c fuel (s := s) rfl
  rw [hok] at hcl; exact hcl

private theorem indentation_src (fuel : Nat) {s s' : TokState} {bl : Bool}
    (h : indentation fuel s = .ok bl s') : s'.src = s.src := by
  have hcl := cl_indentation (doneClosed_src s.src) fuel (s := s) rfl
  rw [h] at hcl; exact hcl

private theorem commentBranch_eat_no13 :
    ∀ f (c : Int) (s : TokState), NoCR s.src → c ≠ 13 →
      match commentBranch.eat f c s with
      | .error _ _ => True
      | .ok c' s' => c' ≠ 13 ∧ NoCR s'.src
  | 0, _, _, _, _ => trivial
  | f + 1, c, s, hcr, hc13 => by
    unfold commentBranch.eat
    by_cases hc : (c != EOF && c != 10 && c != 13) = true
    · simp only [hc, ↓reduceIte, bind, EStateM.bind, nextc]
      have hn := nextcS_ne_13 hcr
      generalize hr : nextcS s = res at hn ⊢
      obtain ⟨c1, s1⟩ := res; dsimp only at hn ⊢
      exact commentBranch_eat_no13 f c1 s1 hn.2 hn.1
    · simp only [hc, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]; exact ⟨hc13, hcr⟩

private theorem commentBranch_no13 (fuel : Nat) (bl : Bool) (c : Int) {s : TokState}
    (hinv : TokInv s) (hcr : NoCR s.src) (hc13 : c ≠ 13) :
    match commentBranch fuel bl c s with
    | .error _ _ => True
    | .ok c' s' => c' ≠ 13 ∧ NoCR s'.src := by
  have he := commentBranch_eat_no13 fuel c s hcr hc13
  have hs := commentBranch_eat_spec_flags fuel c s
  unfold commentBranch; simp only [bind, EStateM.bind]
  cases hr : commentBranch.eat fuel c s with
  | error _ _ => trivial
  | ok c1 s1 =>
    rw [hr] at he hs
    simp only [get, getThe, MonadStateOf.get, EStateM.get, hs.1 ▸ hinv.noTypeComments,
      hs.2 ▸ hinv.noExtra, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
    exact he
where
  commentBranch_eat_spec_flags : ∀ f (c : Int) (s : TokState),
      match commentBranch.eat f c s with
      | .error _ _ => True
      | .ok _ s' => s'.typeComments = s.typeComments ∧ s'.extraTokens = s.extraTokens
    | 0, _, _ => trivial
    | f + 1, c, s => by
      unfold commentBranch.eat
      by_cases hc : (c != EOF && c != 10 && c != 13) = true
      · simp only [hc, ↓reduceIte, bind, EStateM.bind, nextc]
        have hu : (underflow s).2.typeComments = s.typeComments ∧ (underflow s).2.extraTokens = s.extraTokens := by
          unfold underflow; dsimp only; repeat (first | exact ⟨rfl, rfl⟩ | split)
        have h1 : (nextcS s).2.typeComments = s.typeComments ∧ (nextcS s).2.extraTokens = s.extraTokens := by
          unfold nextcS; split
          · unfold nextcFast; split <;> exact ⟨rfl, rfl⟩
          · split
            · exact ⟨rfl, rfl⟩
            · generalize hru : underflow s = ru at hu ⊢
              obtain ⟨rc, s1⟩ := ru; dsimp only at hu ⊢
              split
              · exact hu
              · split
                · unfold syntaxErrorRange; dsimp only; split <;> exact hu
                · unfold nextcFast; split <;> exact hu
        generalize hr : nextcS s = res at h1 ⊢
        obtain ⟨c1, s1⟩ := res; dsimp only at h1 ⊢
        have hrec := commentBranch_eat_spec_flags f c1 s1
        cases he : commentBranch.eat f c1 s1 with
        | error _ _ => trivial
        | ok c' s' => rw [he] at hrec; exact ⟨hrec.1.trans h1.1, hrec.2.trans h1.2⟩
      · simp only [hc, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]; exact ⟨trivial, trivial⟩

/-- Clean tokenizer boundary state (either `E_OK` or `E_EOF`). -/
def Clean (s : TokState) : Prop :=
  TokBoundary s ∧ (s.done = E_OK ∨ s.done = E_EOF)

/-- Emission postcondition allowing irreversible `Poisoned` transition (never emitting `ENDMARKER`). -/
def EmitOkP (s0 : TokState) (r : Ret) (s' : TokState) : Prop :=
  r.fuelOut = false → r.type ≠ TokKind.ERRORTOKEN.num → s'.decodingErred = false →
    (Poisoned s' ∧ r.type ≠ TokKind.ENDMARKER.num) ∨
    (Clean s' ∧
      posLe s0.lineno s0.colOffset s'.lineno s'.colOffset ∧
      r.typeCols = none ∧
      (r.type = TokKind.ENDMARKER.num → s'.done = E_EOF) ∧
      (isNonWs r.type = true →
        let lt := tokenSetup s' r
        LocValid (lexTokLoc lt) ∧
        posLe s0.lineno s0.colOffset lt.lineno lt.colOffset ∧
        lt.endLineno = s'.lineno ∧ lt.endColOffset = s'.colOffset ∧
        (isStrictWidth r.type = true →
          posLt lt.lineno lt.colOffset lt.endLineno lt.endColOffset)))

theorem EmitOk.toEmitOkP {s0 : TokState} {r : Ret} {s' : TokState} (h : EmitOk s0 r s') :
    EmitOkP s0 r s' := by
  intro hf ht hd
  obtain ⟨hb, hle, htc, hend, hnw⟩ := h hf ht hd
  by_cases hok : s'.done = E_OK ∨ s'.done = E_EOF
  · exact Or.inr ⟨⟨hb, hok⟩, hle, htc, hend, hnw⟩
  · have h1 : s'.done ≠ E_OK := fun h => hok (Or.inl h)
    have h2 : s'.done ≠ E_EOF := fun h => hok (Or.inr h)
    have hp : Poisoned s' := ⟨h1, h2, hb.2.2.1.1⟩
    have hne : r.type ≠ TokKind.ENDMARKER.num := fun he => h2 (hend he)
    exact Or.inl ⟨hp, hne⟩

theorem EmitOkP.mono {s0 s1 : TokState} {r : Ret} {s' : TokState}
    (hle : posLe s0.lineno s0.colOffset s1.lineno s1.colOffset)
    (h : EmitOkP s1 r s') : EmitOkP s0 r s' := by
  intro hf ht hd
  rcases h hf ht hd with hp | ⟨hc, hle', htc, hend, hnw⟩
  · exact Or.inl hp
  · refine Or.inr ⟨hc, posLe_trans hle hle', htc, hend, fun hnw' => ?_⟩
    obtain ⟨hlv, hpos, hel, hec, hsw⟩ := hnw hnw'
    exact ⟨hlv, posLe_trans hle hpos, hel, hec, hsw⟩

theorem emitOkP_errOnly (s0 : TokState) {r : Ret} (s' : TokState) (h : ErrOnly r) :
    EmitOkP s0 r s' :=
  (emitOk_errOnly s0 s' h).toEmitOkP

theorem closedErr_poisoned_toEmitOkP (s0 : TokState) {r : Ret} {s' : TokState}
    (h : ClosedErr PoisonedD false true r s') : EmitOkP s0 r s' := by
  intro hf ht _
  rcases h with ⟨_, hf' | ht'⟩ | ⟨hp, hne⟩
  · rw [hf] at hf'; cases hf'
  · exact absurd ht' ht
  · exact Or.inl ⟨hp, hne rfl hf ht⟩

private theorem isStringLit_middle (m : Mode) : isStringLit m.middle = true := by
  unfold Mode.middle isStringLit; split <;> decide

private theorem isStringLit_end (m : Mode) : isStringLit m.end_ = false := by
  unfold Mode.end_ isStringLit; split <;> decide

private theorem isStrictWidth_middle (m : Mode) : isStrictWidth m.middle = false := by
  unfold Mode.middle isStrictWidth; split <;> decide

private theorem verifyIdentifier_true_eq {s s' : TokState}
    (h : verifyIdentifier s = .ok true s') : s' = s := by
  unfold verifyIdentifier at h
  simp only [bind, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get,
    pure, EStateM.pure, syntaxerror, modify, modifyGet, MonadStateOf.modifyGet,
    EStateM.modifyGet, MonadState.modifyGet] at h
  repeat (first
    | (split at h)
    | (injection h with ht hs; first | exact hs.symm | cases ht))

private theorem verifyIdentifier_no_err {s : TokState} {r : Ret} {s' : TokState}
    (h : verifyIdentifier s = .error r s') : False := by
  unfold verifyIdentifier at h
  simp only [bind, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get,
    pure, EStateM.pure, syntaxerror, modify, modifyGet, MonadStateOf.modifyGet,
    EStateM.modifyGet, MonadState.modifyGet] at h
  repeat (first | (split at h) | cases h)

private theorem isIdStart_imp_isIdChar {c : Int} (h : isIdStart c = true) : isIdChar c = true := by
  unfold isIdStart at h; unfold isIdChar isDigit
  simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢; omega

private theorem prefixError_ok (b r u f t : Bool) (s : TokState) :
    ∃ res s', prefixError b r u f t s = .ok res s' ∧ (res = false → s' = s) := by
  unfold prefixError
  simp only [bind, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get,
    syntaxerrorKnownRange, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet, pure, EStateM.pure]
  repeat (split; · exact ⟨true, _, rfl, fun h => by cases h⟩)
  exact ⟨false, s, rfl, fun _ => rfl⟩

private theorem prefixLoop_ge2 :
    ∀ f (b r u ff t : Bool) {s0 s_st s : TokState} {stBase k : Nat} {c : Int},
      k ≥ 1 → (k = 1 → isIdChar c = true) → NumStep s0 s_st stBase k c s →
      match prefixLoop f b r u ff t c s with
      | .error ret _ => ErrOnly ret
      | .ok (.fQuote c') s' => TokScan s0 s_st stBase 1 s' ∧ s'.cur < s'.inp ∧ (c' = 34 ∨ c' = 39)
      | .ok (.lQuote c') s' => TokScan s0 s_st stBase 1 s' ∧ s'.cur < s'.inp ∧ (c' = 34 ∨ c' = 39)
      | .ok (.ident c') s' => ∃ k', k' ≥ 1 ∧ (k' = 1 → isIdChar c' = true) ∧ NumStep s0 s_st stBase k' c' s'
  | 0, _, _, _, _, _, _, _, _, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, b, r, u, ff, t, s0, s_st, s, stBase, k, c, hk, hk1, hns => by
    unfold prefixLoop
    simp only [bind, EStateM.bind]
    generalize hstep :
      (if !b && (c == 98 || c == 66) then (true, r, u, ff, t, true)
       else if !u && (c == 117 || c == 85) then (b, r, true, ff, t, true)
       else if !r && (c == 114 || c == 82) then (b, true, u, ff, t, true)
       else if !ff && (c == 102 || c == 70) then (b, r, u, true, t, true)
       else if !t && (c == 116 || c == 84) then (b, r, u, ff, true, true)
       else (b, r, u, ff, t, false)) = step
    obtain ⟨b', r', u', ff', t', go⟩ := step
    dsimp only
    by_cases hgo : (!go) = true
    · simp only [hgo, ↓reduceIte, pure, EStateM.pure]
      exact ⟨k, hk, hk1, hns⟩
    · have hgo_t : go = true := by simpa using hgo
      have hc_pfx : c ≠ EOF ∧ c ≠ 10 := by
        constructor <;> (intro hc; subst hc; simp [EOF] at hstep; rw [hstep.2.2.2.2.2] at hgo_t; cases hgo_t)
      simp only [hgo, Bool.false_eq_true, ↓reduceIte, EStateM.bind, nextc]
      rcases hns with ⟨_, hts, _, h10⟩ | ⟨_, hce, _⟩
      · have hns1 := hts.nextc_numStep hk (h10 hc_pfx.2)
        generalize hr1 : nextcS s = res1 at hns1 ⊢
        obtain ⟨c1, s1⟩ := res1
        dsimp only at hns1 ⊢
        by_cases hq : (c1 == 34 || c1 == 39) = true
        · simp only [hq, ↓reduceIte]
          have hq' : c1 = 34 ∨ c1 = 39 := by simpa using hq
          obtain ⟨perr, s2, hpe, hpe_f⟩ := prefixError_ok b' r' u' ff' t' s1
          rw [estatem_bind_ok hpe]
          cases perr with
          | true =>
            simp only [↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe,
              MonadExceptOf.throw, EStateM.throw]
            exact Or.inr rfl
          | false =>
            simp only [Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
            rw [hpe_f rfl]
            rcases hns1 with ⟨_, hts1, _, h10_1⟩ | ⟨_, hce1, _⟩
            · have hne10 : c1 ≠ 10 := by rcases hq' with rfl | rfl <;> decide
              by_cases hft : (ff' || t') = true
              · simp only [hft, ↓reduceIte]; exact ⟨hts1.weaken (by omega), h10_1 hne10, hq'⟩
              · simp only [hft, Bool.false_eq_true, ↓reduceIte]; exact ⟨hts1.weaken (by omega), h10_1 hne10, hq'⟩
            · exfalso; rcases hq' with h1 | h1 <;> rw [hce1] at h1 <;> revert h1 <;> decide
        · simp only [hq, Bool.false_eq_true, ↓reduceIte]
          exact prefixLoop_ge2 f b' r' u' ff' t' (by omega) (fun h => by omega) hns1
      · exact absurd hce hc_pfx.1

private theorem idTail_spec (s0 s_st : TokState) (stBase : Nat) :
    ∀ f (c : Int) (n : Bool) (s : TokState) (k : Nat), k ≥ 1 → (k = 1 → isIdChar c = true) →
      NumStep s0 s_st stBase k c s →
      match againPass.idTail f c n s with
      | .error r _ => ErrOnly r
      | .ok (c', _) s' =>
        let sb := backupState c' s'
        EmitReadyAt s0 1 sb ∧ sb.mode.fstringMode = false
  | 0, _, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, c, n, s, k, hk, hk1, hns => by
    unfold againPass.idTail
    by_cases hid : isIdChar c = true
    · simp only [hid, ↓reduceIte, bind, EStateM.bind, nextc]
      have hcne : c ≠ EOF := by
        intro h; subst h; revert hid; decide
      have hne10 : c ≠ 10 := by
        intro h; subst h; revert hid; decide
      rcases hns with ⟨_, hscan, _, h10⟩ | ⟨_, he, _⟩
      · have hn := hscan.nextc_numStep hk (h10 hne10)
        generalize hr : nextcS s = res at hn ⊢
        obtain ⟨c1, s1⟩ := res; dsimp only at hn ⊢
        exact idTail_spec s0 s_st stBase f c1 (n || 128 ≤ c) s1 (k + 1) (by omega) (fun h => by omega) hn
      · exact absurd he hcne
    · simp only [hid, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
      have hk2 : k ≥ 2 := by
        by_cases h1 : k = 1
        · exact absurd (hk1 h1) hid
        · omega
      rcases hns with ⟨_, hscan, hne, _⟩ | ⟨_, he, hrdy⟩
      · have hbk := (hscan.weaken (k1 := 2) hk2).step_backup c hne
        have hmd : (backupState c s).modes = s.modes := by unfold backupState; split <;> rfl
        exact ⟨hbk.1.toReady, by rw [TokState.mode, hmd, hscan.sl.modesEq]; exact hscan.notFstr⟩
      · subst he
        have hbk : backupState EOF s = s := by unfold backupState; simp [EOF]
        rw [hbk]
        exact ⟨hrdy, hrdy.notFstr⟩

private theorem nextcS_lt_inp_of_ne10 {s s1 : TokState} {c : Int}
    (hinv : TokInv s1) (hr : nextcS s = (c, s1)) (hd1 : s1.done = E_OK) (hcne : c ≠ EOF) (hne10 : c ≠ 10) :
    s1.cur < s1.inp := by
  obtain ⟨hcurLe, _, hlsLe, _, hinpNl, hinit⟩ := hinv.ok hd1
  have hbyte : (s1.src.getD (s1.cur - 1) 0 : Int) = c ∧ 0 < s1.cur := by
    unfold nextcS at hr; split at hr
    · unfold nextcFast at hr; split at hr
      · injection hr with _ hs1; rw [← hs1] at hd1; simp [E_COLUMNOVERFLOW, E_OK] at hd1
      · injection hr with hc1 hs1; rw [← hs1, ← hc1]; dsimp only
        exact ⟨by unfold TokState.at; simp, by omega⟩
    · split at hr
      · injection hr with hc1 _; exact absurd hc1.symm hcne
      · generalize hru : underflow s = ru at hr
        obtain ⟨rc, su⟩ := ru; dsimp only at hr
        split at hr
        · injection hr with hc1 _; exact absurd hc1.symm hcne
        · split at hr
          · injection hr with hc1 _; exact absurd hc1.symm hcne
          · unfold nextcFast at hr; split at hr
            · injection hr with _ hs1; rw [← hs1] at hd1; simp [E_COLUMNOVERFLOW, E_OK] at hd1
            · injection hr with hc1 hs1; rw [← hs1, ← hc1]; dsimp only
              exact ⟨by unfold TokState.at; simp, by omega⟩
  by_cases hlt : s1.cur < s1.inp
  · exact hlt
  · have heq : s1.cur = s1.inp := by omega
    have hinp := hinpNl (by omega)
    rw [heq, hinp] at hbyte
    exact absurd hbyte.1.symm hne10

private theorem nextcS_eof_of_ne_ok {s s1 : TokState} {c : Int}
    (hinv : TokInv s) (hds : DoneSafe s) (hcl : s.done = E_OK ∨ s.done = E_EOF)
    (hr : nextcS s = (c, s1)) (hne : s1.done ≠ E_OK) : c = EOF := by
  unfold nextcS at hr
  split at hr
  · rename_i hci
    have hsd : s.done = E_OK := by
      rcases hcl with h | h
      · exact h
      · have hce := hds.2 h; rw [hce] at hci; simp at hci
    unfold nextcFast at hr; split at hr
    · injection hr with hc _; exact hc.symm
    · injection hr with _ hs1; rw [← hs1] at hne; exact absurd hsd hne
  · split at hr
    · injection hr with hc _; exact hc.symm
    · rename_i hci hnok
      have hce : s.cur = s.inp := by
        by_cases h : s.cur = s.inp; · exact h
        exact False.elim (hci (bne_iff_ne.mpr h))
      have hsd : s.done = E_OK := by
        by_cases h : s.done = E_OK; · exact h
        exact False.elim (hnok (bne_iff_ne.mpr h))
      have hu := underflow_spec hinv hsd hce
      generalize hru : underflow s = ru at hu hr
      obtain ⟨rc, su⟩ := ru; dsimp only at hu hr
      split at hr
      · injection hr with hc _; exact hc.symm
      · split at hr
        · injection hr with hc _; exact hc.symm
        · rename_i hrc _
          unfold nextcFast at hr; split at hr
          · injection hr with hc _; exact hc.symm
          · injection hr with _ hs1; rw [← hs1] at hne
            rcases hu with ⟨rfl, _⟩ | ⟨rfl, _, hdu, _⟩
            · simp at hrc
            · exact absurd hdu hne

private theorem skipWhile_ws_spec (s0 : TokState) :
    ∀ f (s : TokState), TokInv s → ModesInv s → DoneSafe s → NoCR s.src →
      (s.done = E_OK ∨ s.done = E_EOF) →
      s.mode.fstringMode = false → posLe s0.lineno s0.colOffset s.lineno s.colOffset →
      match skipWhile (fun c => c == 32 || c == 9 || c == 12) f s with
      | .error r _ => ErrOnly r
      | .ok c s' =>
        TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ NoCR s'.src ∧ s'.mode.fstringMode = false ∧
        posLe s0.lineno s0.colOffset s'.lineno s'.colOffset ∧
        (c = EOF ∨
          (s'.done = E_OK ∧ c ≠ EOF ∧ c ≠ 13 ∧
            1 ≤ s'.lineno ∧ s'.lineStart < s'.cur ∧ 1 ≤ s'.colOffset ∧
            posLe s0.lineno s0.colOffset s'.lineno (s'.colOffset - 1) ∧
            (c ≠ 10 → s'.cur < s'.inp)))
  | 0, _, _, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, s, hinv, hmod, hds, hcr, hcl, hnf, hpos => by
    unfold skipWhile; simp only [bind, EStateM.bind, nextc]
    have hn := nextcS_spec hinv
    have hnd := nextcS_doneSafe hinv hds
    have hnc := nextcS_ne_13 hcr
    generalize hr : nextcS s = res at hn hnd hnc ⊢
    obtain ⟨c, s1⟩ := res; dsimp only at hn hnd hnc ⊢
    have hmod1 : ModesInv s1 := hmod.of_eq hn.2.2.2.1 hn.2.2.2.2.1
    have hnf1 : s1.mode.fstringMode = false := by rw [TokState.mode, hn.2.2.2.1]; exact hnf
    have hpos1 : posLe s0.lineno s0.colOffset s1.lineno s1.colOffset := posLe_trans hpos hn.2.1
    by_cases hws : (c == 32 || c == 9 || c == 12) = true
    · simp only [hws, ↓reduceIte]
      have hd1 : s1.done = E_OK := by
        by_cases h : s1.done = E_OK; · exact h
        have heof := nextcS_eof_of_ne_ok hinv hds hcl hr h
        rw [heof] at hws; exfalso; revert hws; decide
      exact skipWhile_ws_spec s0 f s1 hn.1 hmod1 hnd.1 hnc.2 (Or.inl hd1) hnf1 hpos1
    · simp only [hws, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
      refine ⟨hn.1, hmod1, hnd.1, hnc.2, hnf1, hpos1, ?_⟩
      by_cases hd1 : s1.done = E_OK
      · obtain ⟨hne_eof, hln1, hls1, hplt, _, _⟩ := hn.2.2.2.2.2.2.2.2.2 hd1
        obtain ⟨_, _, _, _, _, hinit1⟩ := hn.1.ok hd1
        have hcol1 : 1 ≤ s1.colOffset := by
          rcases hinit1 with ⟨h0, _, _, _, _⟩ | ⟨_, hco⟩
          · omega
          · omega
        have hpos1m : posLe s0.lineno s0.colOffset s1.lineno (s1.colOffset - 1) := by
          rcases hplt with hlt_ln | ⟨heq_ln, hlt_col⟩
          · exact posLe_trans hpos (Or.inl hlt_ln)
          · exact posLe_trans hpos (Or.inr ⟨heq_ln, by omega⟩)
        exact Or.inr ⟨hd1, hne_eof, hnc.1, hln1, hls1, hcol1, hpos1m,
          fun h10 => nextcS_lt_inp_of_ne10 hn.1 hr hd1 hne_eof h10⟩
      · exact Or.inl (nextcS_eof_of_ne_ok hinv hds hcl hr hd1)

private theorem againPass_spec (fuel : Nat) (bl : Bool) {s : TokState}
    (hinv : TokInv s) (hmod : ModesInv s) (hds : DoneSafe s) (hcr : NoCR s.src)
    (hnf : s.mode.fstringMode = false) :
    match againPass fuel bl s with
    | .error r s' => EmitOkP s r s'
    | .ok _ s' =>
      Poisoned s' ∨
      (TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ NoCR s'.src ∧ s'.mode.fstringMode = false ∧
        posLe s.lineno s.colOffset s'.lineno s'.colOffset) := by
  by_cases hp0 : Poisoned s
  · have hcl := cl_againPass doneClosed_poisoned fuel bl hp0
    cases ha : againPass fuel bl s with
    | ok j s' => rw [ha] at hcl; exact Or.inl hcl
    | error r s' => rw [ha] at hcl; exact closedErr_poisoned_toEmitOkP s hcl
  unfold againPass
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet]
  let s0 : TokState := { s with start := none }
  have hi0 : TokInv s0 := ⟨hinv.endsNL, hinv.noExtra, hinv.noTypeComments, hinv.noReadline,
    hinv.noPrompt, hinv.linenoNN, hinv.ok⟩
  have hcl0 : s0.done = E_OK ∨ s0.done = E_EOF := by
    by_cases h1 : s.done = E_OK; · exact Or.inl h1
    by_cases h2 : s.done = E_EOF; · exact Or.inr h2
    exact False.elim (hp0 ⟨h1, h2, hds.1⟩)
  have hsw := skipWhile_ws_spec s fuel s0 hi0 hmod hds hcr hcl0 hnf (posLe_refl _ _)
  cases h1 : skipWhile (fun c => c == 32 || c == 9 || c == 12) fuel s0 with
  | error r s' => rw [h1] at hsw; exact emitOkP_errOnly s s' hsw
  | ok c1 s1 =>
    rw [h1] at hsw
    obtain ⟨hi1, hm1, hds1, hcr1, hnf1, hpos1, hc1⟩ := hsw
    let s1' : TokState := { s1 with
      start := some (s1.cur - if (s1.cur == 0) = true then 0 else 1)
      startingColOffset := s1.colOffset - 1 }
    have hi1' : TokInv s1' := ⟨hi1.endsNL, hi1.noExtra, hi1.noTypeComments, hi1.noReadline,
      hi1.noPrompt, hi1.linenoNN, hi1.ok⟩
    by_cases hhash : (c1 == 35) = true
    · simp only [hhash, ↓reduceIte, EStateM.bind]
      have hcb := commentBranch_spec fuel bl c1 hi1' hm1 hds1
      have hcb13 := commentBranch_no13 fuel bl c1 hi1' hcr1 (by intro h; rw [h] at hhash; simp at hhash)
      cases h2 : commentBranch fuel bl c1 s1' with
      | error r s' => rw [h2] at hcb; exact emitOkP_errOnly s s' hcb
      | ok c2 s2 =>
        rw [h2] at hcb hcb13
        obtain ⟨hi2, hm2, hds2, hmd2, hmi2, hle2, hc2⟩ := hcb
        have hnf2 : s2.mode.fstringMode = false := by rw [TokState.mode, hmd2]; exact hnf1
        have hpos2 : posLe s.lineno s.colOffset s2.lineno s2.colOffset := posLe_trans hpos1 hle2
        have hnotis2 : (s2.done == E_INTERACT_STOP) = false := beq_false_of_ne hds2.1
        simp only [get, getThe, MonadStateOf.get, EStateM.get, hnotis2, Bool.false_eq_true, ↓reduceIte]
        rcases hc2 with rfl | rfl | rfl
        · simp only [beq_self_eq_true, ↓reduceIte]
          by_cases hlv : (s2.level != 0) = true
          · simp only [hlv, ↓reduceIte, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
            exact emitOkP_errOnly s s2 (Or.inr rfl)
          · simp only [hlv, Bool.false_eq_true, ↓reduceIte, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
            by_cases heof : (s2.done == E_EOF) = true
            · simp only [heof, ↓reduceIte]
              intro _ _ _
              have hde : s2.done = E_EOF := beq_iff_eq.mp heof
              exact Or.inr ⟨⟨⟨hi2, hm2, hds2, fun hf => absurd hf (by rw [hnf2]; decide)⟩, Or.inr hde⟩,
                hpos2, rfl, fun _ => hde, fun hnw => by simp [isNonWs] at hnw⟩
            · simp only [heof, Bool.false_eq_true, ↓reduceIte]
              exact emitOkP_errOnly s s2 (Or.inr rfl)
        · have hne_eof : (10 == EOF) = false := by decide
          have hnid : isIdStart 10 = false := by decide
          have hne13 : ((10 : Int) == 13) = false := by decide
          simp only [hne_eof, hnid, hne13, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure,
            EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
            MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get,
            beq_self_eq_true]
          by_cases hbl : (bl || decide (s2.level > 0)) = true
          · simp only [hbl, ↓reduceIte]
            have hx : ¬ (s2.extraTokens = true) := by rw [hi2.noExtra]; decide
            rw [if_neg hx]
            simp only [pure, EStateM.pure, EStateM.bind]
            exact Or.inr ⟨⟨hi2.endsNL, hi2.noExtra, hi2.noTypeComments, hi2.noReadline, hi2.noPrompt,
              hi2.linenoNN, hi2.ok⟩, hm2, hds2, hcb13.2, hnf2, hpos2⟩
          · simp only [hbl, Bool.false_eq_true, ↓reduceIte]
            have hx : ¬ ((s2.commentNewline && s2.extraTokens) = true) := by rw [hi2.noExtra]; simp
            rw [if_neg hx]
            simp only [pure, EStateM.pure, EStateM.bind, emit, throw, throwThe,
              MonadExceptOf.throw, EStateM.throw]
            have hok : EmitOk s { type := TokKind.NEWLINE.num, pStart := some (s2.start.getD 0), pEnd := some (s2.cur - 1) }
                { s2 with atbol := true, contLine := false } := by
              intro _ _ _
              have hnf2' : ({ s2 with atbol := true, contLine := false } : TokState).mode.fstringMode = false := hnf2
              exact ⟨⟨⟨hi2.endsNL, hi2.noExtra, hi2.noTypeComments, hi2.noReadline, hi2.noPrompt,
                hi2.linenoNN, hi2.ok⟩, hm2, hds2, fun hf => absurd hf (by rw [hnf2']; decide)⟩,
                hpos2, rfl, fun h => by dsimp only at h; exact absurd h (by decide),
                fun hnw => by dsimp only at hnw; exact absurd hnw (by decide)⟩
            exact hok.toEmitOkP
        · exact absurd rfl hcb13.1
    · simp only [hhash, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
        get, getThe, MonadStateOf.get, EStateM.get]
      have hnotis : (s1.done == E_INTERACT_STOP) = false := beq_false_of_ne hds1.1
      simp only [hnotis, Bool.false_eq_true, ↓reduceIte]
      rcases hc1 with rfl | ⟨hd1, hne_eof, hne13, hln1, hls1, hcol1, hpos1m, hlt1_imp⟩
      · simp only [beq_self_eq_true, ↓reduceIte]
        by_cases hlv : (s1.level != 0) = true
        · simp only [hlv, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact emitOkP_errOnly s s1' (Or.inr rfl)
        · simp only [hlv, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
            emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          by_cases heof : (s1.done == E_EOF) = true
          · simp only [heof, ↓reduceIte]
            intro _ _ _
            have hde : s1'.done = E_EOF := beq_iff_eq.mp heof
            exact Or.inr ⟨⟨⟨hi1', hm1, hds1, fun hf => by change s1.mode.fstringMode = true at hf; rw [hnf1] at hf; cases hf⟩, Or.inr hde⟩,
              hpos1, rfl, fun _ => hde, fun hnw => absurd hnw (by decide)⟩
          · simp only [heof, Bool.false_eq_true, ↓reduceIte]
            exact emitOkP_errOnly s s1' (Or.inr rfl)
      · have hceof : (c1 == EOF) = false := beq_false_of_ne hne_eof
        simp only [hceof, Bool.false_eq_true, ↓reduceIte]
        have hok1 := hi1.ok hd1
        have hscan : TokScan s s1' (s1.cur - 1) 1 s1' := by
          have hsl : SameLine s1' (s1.cur - 1 + 1) s1' :=
            ⟨hi1', hd1, hln1, rfl, rfl, rfl, rfl, rfl, rfl, rfl, by dsimp only [s1']; omega, by dsimp only [s1']; omega⟩
          have hstCol : s1'.startingColOffset = ((s1.cur - 1 : Nat) : Int) - (s1'.lineStart : Int) := by
            dsimp only [s1']
            rcases hok1.2.2.2.2.2 with ⟨_, _, _, _, hcm1⟩ | ⟨_, hco⟩
            · omega
            · omega
          exact ⟨hsl, hm1, by dsimp only [s1']; omega, hnf1, hstCol, hpos1m⟩
        by_cases hid : isIdStart c1 = true
        · simp only [hid, ↓reduceIte]
          have hns0 : NumStep s s1' (s1.cur - 1) 1 c1 s1' := Or.inl ⟨hd1, hscan, hne_eof, hlt1_imp⟩
          have hpl := prefixLoop_ge2 8 false false false false false (by omega) (fun _ => isIdStart_imp_isIdChar hid) hns0
          cases hp : prefixLoop 8 false false false false false c1 s1' with
          | error r s' =>
            rw [hp] at hpl
            dsimp only [s1'] at hp
            rw [estatem_bind_err hp]; exact emitOkP_errOnly s s' hpl
          | ok p s3 =>
            rw [hp] at hpl
            have hcr3 : NoCR s3.src := by rw [prefixLoop_src _ _ _ _ _ _ _ hp]; exact hcr1
            dsimp only [s1'] at hp
            rw [estatem_bind_ok hp]
            cases p with
            | fQuote cq =>
              dsimp only
              have hfq := fromFStringQuote_spec cq fuel hpl.1 hpl.2.1
              cases hf : fromFStringQuote cq fuel s3 with
              | error r s' => rw [hf] at hfq; rw [estatem_bind_err hf]; exact hfq.toEmitOkP
              | ok _ s' =>
                rw [hf] at hfq; rw [estatem_bind_ok hf]
                simp only [pure, EStateM.pure]
                obtain ⟨hi', hm', hds', hnf', hpos'⟩ := hfq
                have hcr' : NoCR s'.src := by rw [fromFStringQuote_ok_src cq fuel hf]; exact hcr3
                exact Or.inr ⟨hi', hm', hds', hcr', hnf', hpos'⟩
            | lQuote cq =>
              dsimp only
              have hlq := letterQuote_spec (α := Unit) cq fuel hpl.1 hpl.2.1 hpl.2.2
              cases hl : letterQuote cq fuel s3 with
              | error r s' => rw [hl] at hlq; rw [estatem_bind_err hl]; exact hlq.toEmitOkP
              | ok _ s' => rw [hl] at hlq; exact False.elim hlq
            | ident ci =>
              dsimp only
              obtain ⟨k', hk', hk1', hns3⟩ := hpl
              have hit := idTail_spec s s1' (s1.cur - 1) fuel ci false s3 k' hk' hk1' hns3
              cases ht : againPass.idTail fuel ci false s3 with
              | error r s' => rw [ht] at hit; rw [estatem_bind_err ht]; exact emitOkP_errOnly s s' hit
              | ok cn s4 =>
                rw [ht] at hit; rw [estatem_bind_ok ht]
                simp only [EStateM.bind, backup_eq]
                obtain ⟨hrdy, hnf4⟩ := hit
                by_cases hna : cn.2 = true
                · simp only [hna, ↓reduceIte]
                  cases hv : verifyIdentifier (backupState cn.1 s4) with
                  | error r s' => exact False.elim (verifyIdentifier_no_err hv)
                  | ok b s5 =>
                    rw [estatem_bind_ok hv]
                    by_cases hb : (!b) = true
                    · simp only [hb, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                      exact emitOkP_errOnly s s5 (Or.inr rfl)
                    · simp only [hb, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
                        emit, get, getThe, MonadStateOf.get, EStateM.get, throw, throwThe,
                        MonadExceptOf.throw, EStateM.throw]
                      have hbt : b = true := by cases b <;> simp at hb ⊢
                      subst hbt
                      have hs5 := verifyIdentifier_true_eq hv
                      subst hs5
                      exact (hrdy.emitOk (by decide) (by decide)).toEmitOkP
                · simp only [hna, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
                    emit, get, getThe, MonadStateOf.get, EStateM.get, throw, throwThe,
                    MonadExceptOf.throw, EStateM.throw]
                  exact (hrdy.emitOk (by decide) (by decide)).toEmitOkP
        · simp only [hid, Bool.false_eq_true, ↓reduceIte]
          have hc13 : (c1 == 13) = false := beq_false_of_ne hne13
          simp only [hc13, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
          by_cases hnl : (c1 == 10) = true
          · simp only [hnl, ↓reduceIte, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
              MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get]
            by_cases hbl : (bl || decide (s1.level > 0)) = true
            · simp only [hbl, ↓reduceIte]
              have hx : ¬ (s1.extraTokens = true) := by rw [hi1.noExtra]; decide
              rw [if_neg hx]
              simp only [pure, EStateM.pure, EStateM.bind]
              exact Or.inr ⟨⟨hi1'.endsNL, hi1'.noExtra, hi1'.noTypeComments, hi1'.noReadline, hi1'.noPrompt,
                hi1'.linenoNN, hi1'.ok⟩, hm1, hds1, hcr1, hnf1, hpos1⟩
            · simp only [hbl, Bool.false_eq_true, ↓reduceIte]
              have hx : ¬ ((s1.commentNewline && s1.extraTokens) = true) := by rw [hi1.noExtra]; simp
              rw [if_neg hx]
              simp only [pure, EStateM.pure, EStateM.bind, emit, throw, throwThe,
                MonadExceptOf.throw, EStateM.throw]
              have hok : EmitOk s { type := TokKind.NEWLINE.num, pStart := some (s1'.start.getD 0), pEnd := some (s1'.cur - 1) }
                  { s1' with atbol := true, contLine := false } := by
                intro _ _ _
                exact ⟨⟨⟨hi1'.endsNL, hi1'.noExtra, hi1'.noTypeComments, hi1'.noReadline, hi1'.noPrompt,
                  hi1'.linenoNN, hi1'.ok⟩, hm1, hds1, fun hf => by change s1.mode.fstringMode = true at hf; rw [hnf1] at hf; cases hf⟩,
                  hpos1, rfl, fun h => by dsimp only at h; exact absurd h (by decide),
                  fun hnw => by dsimp only at hnw; exact absurd hnw (by decide)⟩
              exact hok.toEmitOkP
          · simp only [hnl, Bool.false_eq_true, ↓reduceIte]
            have hlt1 : s1'.cur < s1'.inp := hlt1_imp (fun h => hnl (beq_iff_eq.mpr h))
            by_cases hdot : (c1 == 46) = true
            · simp only [hdot, ↓reduceIte, EStateM.bind, nextc]
              have hn4 := hscan.nextc_numStep (by omega) hlt1
              have hnc4_eq : nextcS { s1 with start := some (s1.cur - if (s1.cur == 0) = true then 0 else 1), startingColOffset := s1.colOffset - 1 } = nextcS s1' := rfl
              rw [hnc4_eq]
              generalize hr4 : nextcS s1' = res4 at hn4 ⊢
              obtain ⟨c4, s4⟩ := res4; dsimp only at hn4 ⊢
              by_cases hd4 : isDigit c4 = true
              · simp only [hd4, ↓reduceIte]
                have hfp := fractionPart_spec (α := Unit) fuel hn4
                cases hf : fractionPart fuel c4 s4 with
                | error r s' => rw [hf] at hfp; rw [estatem_bind_err hf]; exact hfp.toEmitOkP
                | ok _ s' => rw [hf] at hfp; exact False.elim hfp
              · simp only [hd4, Bool.false_eq_true, ↓reduceIte]
                by_cases hdot2 : (c4 == 46) = true
                · simp only [hdot2, ↓reduceIte, EStateM.bind, nextc]
                  have hc4ne : c4 ≠ EOF := fun h => by rw [h] at hdot2; simp [EOF] at hdot2
                  rcases hn4 with ⟨_, hscan4, _, h10_4⟩ | ⟨_, he, _⟩
                  · have hn5 := hscan4.nextc_numStep (by omega) (h10_4 (fun h => by rw [h] at hdot2; simp at hdot2))
                    generalize hr5 : nextcS s4 = res5 at hn5 ⊢
                    obtain ⟨c5, s5⟩ := res5; dsimp only at hn5 ⊢
                    by_cases hdot3 : (c5 == 46) = true
                    · simp only [hdot3, ↓reduceIte, EStateM.bind, emit, get, getThe, MonadStateOf.get, EStateM.get,
                        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                      have hc5ne : c5 ≠ EOF := fun h => by rw [h] at hdot3; simp [EOF] at hdot3
                      rcases hn5 with ⟨_, hscan5, _, _⟩ | ⟨_, he5, _⟩
                      · exact ((hscan5.weaken (k1 := 1) (by omega)).toReady.emitOk (by decide) (by decide)).toEmitOkP
                      · exact absurd he5 hc5ne
                    · simp only [hdot3, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq, emit, get, getThe,
                        MonadStateOf.get, EStateM.get, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                      rcases hn5 with ⟨_, hscan5, hne5, _⟩ | ⟨_, he5, hrdy5⟩
                      · have hscan5b := hscan5.step_backup c5 hne5
                        have hscan6 := hscan5b.1.step_backup (ch! '.') (by decide)
                        exact (hscan6.1.toReady.emitOk (by decide) (by decide)).toEmitOkP
                      · subst he5
                        have hb : backupState EOF s5 = s5 := by unfold backupState; simp [EOF]
                        rw [hb]
                        have hp5 : Poisoned (backupState (ch! '.') s5) := by
                          have hdone : (backupState (ch! '.') s5).done = s5.done := by unfold backupState; split <;> rfl
                          have hne_eof5 : s5.done ≠ E_EOF := by
                            have hst := hscan4.step_nextc (h10_4 (fun h => by rw [h] at hdot2; simp at hdot2))
                            rw [hr5] at hst; dsimp only at hst
                            have h5 := hst.2.1 (by assumption)
                            rw [h5.2.2]; dsimp only; decide
                          have hne_is5 : s5.done ≠ E_INTERACT_STOP := hrdy5.doneSafe.1
                          exact ⟨by rw [hdone]; assumption, by rw [hdone]; exact hne_eof5, by rw [hdone]; exact hne_is5⟩
                        intro _ _ _; exact Or.inl ⟨hp5, by dsimp only; decide⟩
                  · exact absurd he hc4ne
                · simp only [hdot2, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq, emit, get, getThe,
                    MonadStateOf.get, EStateM.get, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                  rcases hn4 with ⟨_, hscan4, hne4, _⟩ | ⟨_, he4, hrdy4⟩
                  · have hscan4b := hscan4.step_backup c4 hne4
                    exact (hscan4b.1.toReady.emitOk (by decide) (by decide)).toEmitOkP
                  · subst he4
                    have hb : backupState EOF s4 = s4 := by unfold backupState; simp [EOF]
                    rw [hb]
                    exact (hrdy4.emitOk (by decide) (by decide)).toEmitOkP
            · simp only [hdot, Bool.false_eq_true, ↓reduceIte]
              by_cases hdig : isDigit c1 = true
              · simp only [hdig, ↓reduceIte]
                have hnb := numberBranch_spec (α := Unit) c1 fuel hscan hlt1
                cases hnr : numberBranch c1 fuel s1' with
                | error r s' => rw [hnr] at hnb; dsimp only [s1'] at hnr; rw [estatem_bind_err hnr]; exact hnb.toEmitOkP
                | ok _ s' => rw [hnr] at hnb; exact False.elim hnb
              · simp only [hdig, Bool.false_eq_true, ↓reduceIte]
                have hfq := fromFStringQuote_spec c1 fuel hscan hlt1
                cases hf : fromFStringQuote c1 fuel s1' with
                | error r s' => rw [hf] at hfq; dsimp only [s1'] at hf; rw [estatem_bind_err hf]; exact hfq.toEmitOkP
                | ok _ s' =>
                  rw [hf] at hfq
                  have hcr' : NoCR s'.src := by rw [fromFStringQuote_ok_src c1 fuel hf]; exact hcr1
                  dsimp only [s1'] at hf; rw [estatem_bind_ok hf]
                  simp only [pure, EStateM.pure]
                  obtain ⟨hi', hm', hds', hnf', hpos'⟩ := hfq
                  exact Or.inr ⟨hi', hm', hds', hcr', hnf', hpos'⟩

private theorem normalMode_spec (fuel : Nat) :
    ∀ f (st : Option Bool) (s : TokState),
      TokInv s → ModesInv s → DoneSafe s → NoCR s.src → s.mode.fstringMode = false →
      match normalMode fuel f st s with
      | .error r s' => EmitOkP s r s'
      | .ok _ s' => Poisoned s'
  | 0, _, _, _, _, _, _, _ => emitOkP_errOnly _ _ (Or.inl rfl)
  | f + 1, none, s, hinv, hmod, hds, hcr, hnf => by
    unfold normalMode
    simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
      MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get]
    let s0 : TokState := { s with start := none, startingColOffset := -1 }
    have hi0 : TokInv s0 := ⟨hinv.endsNL, hinv.noExtra, hinv.noTypeComments, hinv.noReadline,
      hinv.noPrompt, hinv.linenoNN, hinv.ok⟩
    have hcont : ∀ (bl : Bool) (s1 : TokState),
        TokInv s1 → ModesInv s1 → DoneSafe s1 → NoCR s1.src → s1.mode.fstringMode = false →
        posLe s.lineno s.colOffset s1.lineno s1.colOffset →
        match (((
          EStateM.bind (EStateM.modifyGet fun s => ((), { s with start := some s.cur, startingColOffset := s.colOffset })) fun _ =>
          EStateM.bind EStateM.get fun s =>
          let tail : M Unit := EStateM.bind nextc fun c => EStateM.bind (backup c) fun _ => normalMode fuel f (some bl)
          if (s.pendin != 0) = true then
            if s.pendin < 0 then
              EStateM.bind (EStateM.modifyGet fun s => ((), { s with pendin := s.pendin + 1 })) fun _ =>
              if s.extraTokens = true then
                EStateM.bind (emit TokKind.DEDENT.num s.cur s.cur : M Unit) fun _ =>
                EStateM.bind (emit0 TokKind.DEDENT.num : M Unit) fun _ => tail
              else EStateM.bind (emit0 TokKind.DEDENT.num : M Unit) fun _ => tail
            else
              EStateM.bind (EStateM.modifyGet fun s => ((), { s with pendin := s.pendin - 1 })) fun _ =>
              if s.extraTokens = true then
                EStateM.bind (emit TokKind.INDENT.num s.buf s.cur : M Unit) fun _ =>
                EStateM.bind (emit0 TokKind.INDENT.num : M Unit) fun _ => tail
              else EStateM.bind (emit0 TokKind.INDENT.num : M Unit) fun _ => tail
          else tail) : M Unit) s1) with
        | .error r s' => EmitOkP s r s'
        | .ok _ s' => Poisoned s' := by
      intro bl s1 hi1 hm1 hds1 hcr1 hnf1 hpos1
      simp only [EStateM.bind, EStateM.modifyGet, EStateM.get]
      let s2 : TokState := { s1 with start := some s1.cur, startingColOffset := s1.colOffset }
      have hi2 : TokInv s2 := ⟨hi1.endsNL, hi1.noExtra, hi1.noTypeComments, hi1.noReadline,
        hi1.noPrompt, hi1.linenoNN, hi1.ok⟩
      by_cases hp : (s1.pendin != 0) = true
      · simp only [hp, ↓reduceIte]
        by_cases hlt : s1.pendin < 0
        · simp only [hlt, ↓reduceIte, EStateM.bind, EStateM.modifyGet]
          have hx : ¬ (s1.extraTokens = true) := by rw [hi1.noExtra]; decide
          rw [if_neg hx]
          simp only [pure, EStateM.pure, EStateM.bind, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          have hok : EmitOk s { type := TokKind.DEDENT.num } { s2 with pendin := s2.pendin + 1 } := by
            intro _ _ _
            have hnf2' : ({ s2 with pendin := s2.pendin + 1 } : TokState).mode.fstringMode = false := hnf1
            exact ⟨⟨⟨hi2.endsNL, hi2.noExtra, hi2.noTypeComments, hi2.noReadline, hi2.noPrompt, hi2.linenoNN, hi2.ok⟩,
              hm1, hds1, fun hf => absurd hf (by rw [hnf2']; decide)⟩,
              hpos1, rfl, fun h => by dsimp only at h; exact absurd h (by decide), fun hnw => absurd hnw (by decide)⟩
          exact hok.toEmitOkP
        · simp only [hlt, ↓reduceIte, EStateM.bind, EStateM.modifyGet]
          have hx : ¬ (s1.extraTokens = true) := by rw [hi1.noExtra]; decide
          rw [if_neg hx]
          simp only [pure, EStateM.pure, EStateM.bind, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          have hok : EmitOk s { type := TokKind.INDENT.num } { s2 with pendin := s2.pendin - 1 } := by
            intro _ _ _
            have hnf2' : ({ s2 with pendin := s2.pendin - 1 } : TokState).mode.fstringMode = false := hnf1
            exact ⟨⟨⟨hi2.endsNL, hi2.noExtra, hi2.noTypeComments, hi2.noReadline, hi2.noPrompt, hi2.linenoNN, hi2.ok⟩,
              hm1, hds1, fun hf => absurd hf (by rw [hnf2']; decide)⟩,
              hpos1, rfl, fun h => by dsimp only at h; exact absurd h (by decide), fun hnw => absurd hnw (by decide)⟩
          exact hok.toEmitOkP
      · simp only [hp, Bool.false_eq_true, ↓reduceIte]
        have hnb := nextc_backup_posLe hi2
        have hnbd := nextc_backup_doneSafe hi2 hds1
        have hsrc : (backupState (nextcS s2).1 (nextcS s2).2).src = s2.src :=
          (backupState_src _ _).trans (nextcS_src s2)
        have hmd_nb : (backupState (nextcS s2).1 (nextcS s2).2).modes = s2.modes := hnb.2.2.1
        have hrec := normalMode_spec fuel f (some bl) (backupState (nextcS s2).1 (nextcS s2).2)
          hnb.1 (hm1.of_eq hmd_nb hnb.2.2.2.1) hnbd (by rw [hsrc]; exact hcr1)
          (by rw [TokState.mode, hmd_nb]; exact hnf1)
        change match (EStateM.bind nextc fun c => EStateM.bind (backup c) fun _ => normalMode fuel f (some bl)) s2 with
          | .error r s' => EmitOkP s r s' | .ok _ s' => Poisoned s'
        simp only [EStateM.bind, nextc, backup_eq]
        cases hn : normalMode fuel f (some bl) (backupState (nextcS s2).1 (nextcS s2).2) with
        | ok _ s' => rw [hn] at hrec; exact hrec
        | error r s' => rw [hn] at hrec; exact hrec.mono (posLe_trans hpos1 hnb.2.1)
    by_cases hat : s.atbol = true
    · rw [if_pos hat]
      have hind := indentation_spec fuel hi0 hmod hds
      cases hi : indentation fuel s0 with
      | error r s' =>
        rw [hi] at hind; dsimp only [s0] at hi
        simp only [EStateM.bind, hi]; exact emitOkP_errOnly s s' hind
      | ok bl s1 =>
        rw [hi] at hind
        have hcr1 : NoCR s1.src := by rw [indentation_src fuel hi]; exact hcr
        dsimp only [s0] at hi
        obtain ⟨hi1, hm1, hds1, hmd1, _, hpos1⟩ := hind
        have hnf1 : s1.mode.fstringMode = false := by rw [TokState.mode, hmd1]; exact hnf
        have hc := hcont bl s1 hi1 hm1 hds1 hcr1 hnf1 hpos1
        simpa [EStateM.bind, hi, pure, EStateM.pure, modify, modifyGet, MonadStateOf.modifyGet,
          MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
    · rw [if_neg hat]
      simp only [pure, EStateM.pure, EStateM.bind]
      have hc := hcont false s0 hi0 hmod hds hcr hnf (posLe_refl _ _)
      simpa [EStateM.bind, pure, EStateM.pure, modify, modifyGet, MonadStateOf.modifyGet,
        MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
  | f + 1, some bl, s, hinv, hmod, hds, hcr, hnf => by
    unfold normalMode; simp only [bind, EStateM.bind]
    have ha := againPass_spec fuel bl hinv hmod hds hcr hnf
    cases hr : againPass fuel bl s with
    | error r s' => rw [hr] at ha; exact ha
    | ok j s1 =>
      rw [hr] at ha
      rcases ha with hp1 | ⟨hi1, hm1, hds1, hcr1, hnf1, hpos1⟩
      · cases j with
        | nextline =>
          dsimp only
          have hcl := normalMode_closed doneClosed_poisoned fuel f none s1 hp1
          cases hn : normalMode fuel f none s1 with
          | ok _ s' => rw [hn] at hcl; exact hcl
          | error r s' => rw [hn] at hcl; exact closedErr_poisoned_toEmitOkP s hcl
        | again =>
          dsimp only
          have hcl := normalMode_closed doneClosed_poisoned fuel f (some bl) s1 hp1
          cases hn : normalMode fuel f (some bl) s1 with
          | ok _ s' => rw [hn] at hcl; exact hcl
          | error r s' => rw [hn] at hcl; exact closedErr_poisoned_toEmitOkP s hcl
      · cases j with
        | nextline =>
          dsimp only
          have hrec := normalMode_spec fuel f none s1 hi1 hm1 hds1 hcr1 hnf1
          cases hn : normalMode fuel f none s1 with
          | ok _ s' => rw [hn] at hrec; exact hrec
          | error r s' => rw [hn] at hrec; exact hrec.mono hpos1
        | again =>
          dsimp only
          have hrec := normalMode_spec fuel f (some bl) s1 hi1 hm1 hds1 hcr1 hnf1
          cases hn : normalMode fuel f (some bl) s1 with
          | ok _ s' => rw [hn] at hrec; exact hrec
          | error r s' => rw [hn] at hrec; exact hrec.mono hpos1

/-! ### F-string / T-string mode invariant -/

/-- Scan state inside `fstringMiddle` / `fstringMode`. -/
structure FstrScan (s0 : TokState) (eqs : Nat) (s : TokState) : Prop where
  inv : TokInv s
  modes : ModesInv s
  ds : DoneSafe s
  noCR : NoCR s.src
  fstr : s.mode.fstringMode = true
  modeEq : s.mode.quote = s0.mode.quote ∧ s.mode.quoteSize = s0.mode.quoteSize ∧
           s.mode.tstring = s0.mode.tstring
  startEq : s.start = some s0.cur
  flEq : s.firstLineno = s0.lineno
  scEq : s.startingColOffset = s0.colOffset
  s0Lineno : 1 ≤ s0.lineno
  s0Col : 0 ≤ s0.colOffset
  s0Pos : posLe s0.lineno s0.colOffset s.lineno s.colOffset
  eqsOk : eqs > 0 → s.done = E_OK
  eqsBound : s.done = E_OK →
    s.lineStart + eqs ≤ s.cur ∧
    (s.lineno = s0.lineno → s0.colOffset + (eqs : Int) ≤ s.colOffset) ∧
    (eqs > 0 → s.cur < s.inp)

private theorem fstr_emit_middle {s0 s : TokState} {a b : Nat}
    (hinv : TokInv s) (hmod : ModesInv s) (hds : DoneSafe s)
    (hfl : s.firstLineno = s0.lineno) (hsc : s.startingColOffset = s0.colOffset)
    (hl0 : 1 ≤ s0.lineno) (hc0 : 0 ≤ s0.colOffset)
    (hpos : posLe s0.lineno s0.colOffset s.lineno s.colOffset)
    (hfb : s.mode.fstringMode = true → s.done = E_OK → s.cur < s.inp ∧ 1 ≤ s.lineno)
    (m : Mode) :
    EmitOkP s0 { type := m.middle, pStart := some a, pEnd := some b } s := by
  have hok : EmitOk s0 { type := m.middle, pStart := some a, pEnd := some b } s := by
    intro _ _ _
    refine ⟨⟨hinv, hmod, hds, hfb⟩, hpos, rfl, fun h => absurd h (mode_middle_ne_end m), fun _ => ?_⟩
    dsimp only [tokenSetup, lexTokLoc, LocValid]
    rw [isStringLit_middle]; simp only [↓reduceIte]
    rw [hfl, hsc]
    exact ⟨⟨by omega, hc0, hpos⟩, posLe_refl _ _, trivial, trivial,
      fun hsw => absurd hsw (by rw [isStrictWidth_middle]; decide)⟩
  exact hok.toEmitOkP

private theorem fstr_step_nextc_sameLine {s : TokState} (hinv : TokInv s) (hds : DoneSafe s)
    (hcr : NoCR s.src) (hd : s.done = E_OK) (hlt : s.cur < s.inp) :
    let (c, s1) := nextcS s
    TokInv s1 ∧ DoneSafe s1 ∧ NoCR s1.src ∧
    s1.modes = s.modes ∧ s1.modeIndex = s.modeIndex ∧
    s1.start = s.start ∧ s1.firstLineno = s.firstLineno ∧ s1.startingColOffset = s.startingColOffset ∧
    (s1.done = E_OK → c ≠ EOF) ∧ c ≠ 13 ∧
    s1.lineno = s.lineno ∧ s1.lineStart = s.lineStart ∧ s1.inp = s.inp ∧ s1.src = s.src ∧
    (s1.done = E_OK → s1.cur = s.cur + 1) ∧ (s1.done = E_OK → s1.colOffset = s.colOffset + 1) ∧
    (s1.done = E_OK ∨ s1.done = E_COLUMNOVERFLOW) ∧
    (s1.done = E_OK → c ≠ 10 → s1.cur < s1.inp) := by
  have hci : (s.cur != s.inp) = true := bne_iff_ne.mpr (by omega)
  obtain ⟨hcurLe, hinpLe, hlsLe, hcolLe, hinpNl, hinit⟩ := hinv.ok hd
  unfold nextcS
  simp only [hci, ↓reduceIte]
  unfold nextcFast
  have hne13 : (s.src.getD s.cur 0 : Int) ≠ 13 := fun h => by have := hcr s.cur; omega
  have hne10_imp : (s.src.getD s.cur 0 : Int) ≠ 10 → s.cur + 1 < s.inp := by
    intro h10
    have hinp := hinpNl (by omega)
    by_cases hlt1 : s.cur + 1 < s.inp
    · exact hlt1
    · have heq : s.cur = s.inp - 1 := by omega
      rw [heq, hinp] at h10; exact absurd rfl h10
  split
  · rename_i hov
    have hinv1 : TokInv { s with done := E_COLUMNOVERFLOW } :=
      ⟨hinv.endsNL, hinv.noExtra, hinv.noTypeComments, hinv.noReadline, hinv.noPrompt,
        hinv.linenoNN, fun h => by simp [E_COLUMNOVERFLOW, E_OK] at h⟩
    have hds1 : DoneSafe { s with done := E_COLUMNOVERFLOW } :=
      ⟨by dsimp only; decide, fun h => by simp [E_COLUMNOVERFLOW, E_EOF] at h⟩
    exact ⟨hinv1, hds1, hcr, rfl, rfl, rfl, rfl, rfl,
      fun h => by simp [E_COLUMNOVERFLOW, E_OK] at h, by dsimp only; decide,
      rfl, rfl, rfl, rfl,
      fun h => by simp [E_COLUMNOVERFLOW, E_OK] at h,
      fun h => by simp [E_COLUMNOVERFLOW, E_OK] at h,
      Or.inr rfl, fun h => by simp [E_COLUMNOVERFLOW, E_OK] at h⟩
  · rename_i hnov
    have hinv1 : TokInv { s with cur := s.cur + 1, colOffset := s.colOffset + 1 } := by
      refine ⟨hinv.endsNL, hinv.noExtra, hinv.noTypeComments, hinv.noReadline, hinv.noPrompt,
        hinv.linenoNN, fun _ => ?_⟩
      dsimp only
      rcases hinit with ⟨_, _, hi, _, _⟩ | ⟨hl, hc⟩
      · omega
      · exact ⟨by omega, hinpLe, by omega, by omega, hinpNl, Or.inr ⟨hl, by omega⟩⟩
    have hds1 : DoneSafe { s with cur := s.cur + 1, colOffset := s.colOffset + 1 } :=
      ⟨by rw [hd]; decide, fun h => by rw [hd] at h; simp [E_OK, E_EOF] at h⟩
    exact ⟨hinv1, hds1, hcr, rfl, rfl, rfl, rfl, rfl,
      fun _ => by unfold EOF TokState.at; omega, hne13, rfl, rfl, rfl, rfl,
      fun _ => rfl, fun _ => rfl, Or.inl hd, fun _ => hne10_imp⟩

private theorem fstr_backup_sameLine {s : TokState} {c : Int}
    (hinv : TokInv s) (hds : DoneSafe s) (hd : s.done = E_OK) (hne : c ≠ EOF)
    (hls : s.lineStart < s.cur) :
    let sb := backupState c s
    TokInv sb ∧ DoneSafe sb ∧ sb.done = E_OK ∧ sb.src = s.src ∧
    sb.modes = s.modes ∧ sb.modeIndex = s.modeIndex ∧
    sb.start = s.start ∧ sb.firstLineno = s.firstLineno ∧ sb.startingColOffset = s.startingColOffset ∧
    sb.lineno = s.lineno ∧ sb.lineStart = s.lineStart ∧ sb.inp = s.inp ∧
    sb.cur = s.cur - 1 ∧ sb.colOffset = s.colOffset - 1 ∧ sb.cur < sb.inp := by
  obtain ⟨hcurLe, hinpLe, hlsLe, hcolLe, hinpNl, hinit⟩ := hinv.ok hd
  have hcne : (c != EOF) = true := bne_iff_ne.mpr hne
  have hpos : s.cur > 0 := by omega
  have hbk_eq : backupState c s = { s with cur := s.cur - 1, colOffset := s.colOffset - 1 } := by
    unfold backupState; simp only [hcne, Bool.true_and, hpos, ↓reduceIte]
  dsimp only; rw [hbk_eq]
  refine ⟨?_, ⟨by dsimp only; rw [hd]; decide, fun h => by dsimp only at h; rw [hd] at h; simp [E_OK, E_EOF] at h⟩,
    hd, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, by dsimp only; omega⟩
  refine ⟨hinv.endsNL, hinv.noExtra, hinv.noTypeComments, hinv.noReadline, hinv.noPrompt,
    hinv.linenoNN, fun _ => ?_⟩
  dsimp only
  rcases hinit with ⟨_, _, hi, _, _⟩ | ⟨hl, hc⟩
  · omega
  · exact ⟨by omega, hinpLe, by omega, by omega, hinpNl, Or.inr ⟨hl, by omega⟩⟩

private theorem forM_backup_quotes {s0 : TokState} :
    ∀ (n : Nat) (q : Int) (s : TokState), q ≠ EOF →
      TokInv s → ModesInv s → DoneSafe s → s.done = E_OK →
      s.lineStart + n ≤ s.cur → s.cur < s.inp → 1 ≤ s.lineno →
      s.firstLineno = s0.lineno → s.startingColOffset = s0.colOffset →
      (s.lineno = s0.lineno → s0.colOffset + (n : Int) ≤ s.colOffset) →
      posLe s0.lineno s0.colOffset s.lineno s.colOffset →
      ∃ s', ((List.replicate n q).forM fun x => backup x) s = .ok () s' ∧
        TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.done = E_OK ∧
        s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
        s'.firstLineno = s0.lineno ∧ s'.startingColOffset = s0.colOffset ∧
        s'.cur < s'.inp ∧ 1 ≤ s'.lineno ∧
        posLe s0.lineno s0.colOffset s'.lineno s'.colOffset
  | 0, _, s, _, hinv, hmod, hds, hd, _, hlt, hln, hfl, hsc, _, hpos =>
    ⟨s, rfl, hinv, hmod, hds, hd, rfl, rfl, hfl, hsc, hlt, hln, hpos⟩
  | n + 1, q, s, hne, hinv, hmod, hds, hd, hls, hlt, hln, hfl, hsc, hcol, hpos => by
    simp only [List.replicate, List.forM, bind, EStateM.bind, backup_eq]
    have hbk := fstr_backup_sameLine hinv hds hd hne (by omega)
    have hpos' : posLe s0.lineno s0.colOffset (backupState q s).lineno (backupState q s).colOffset := by
      rw [hbk.2.2.2.2.2.2.2.2.2.1, hbk.2.2.2.2.2.2.2.2.2.2.2.2.2.1]
      rcases hpos with h | ⟨heq, _⟩
      · exact Or.inl h
      · have hc := hcol heq.symm; exact Or.inr ⟨heq, by omega⟩
    obtain ⟨s', hfm, hi', hm', hds', hd', hmd', hmi', hfl', hsc', hlt', hln', hpos''⟩ :=
      forM_backup_quotes n q (backupState q s) hne hbk.1 (hmod.of_eq hbk.2.2.2.2.1 hbk.2.2.2.2.2.1)
        hbk.2.1 hbk.2.2.1 (by omega) hbk.2.2.2.2.2.2.2.2.2.2.2.2.2.2 (by rw [hbk.2.2.2.2.2.2.2.2.2.1]; exact hln)
        (by rw [hbk.2.2.2.2.2.2.2.1]; exact hfl) (by rw [hbk.2.2.2.2.2.2.2.2.1]; exact hsc)
        (fun heq => by
          rw [hbk.2.2.2.2.2.2.2.2.2.1] at heq
          rw [hbk.2.2.2.2.2.2.2.2.2.2.2.2.2.1]
          have := hcol heq; omega) hpos'
    exact ⟨s', hfm, hi', hm', hds', hd', hmd'.trans hbk.2.2.2.2.1, hmi'.trans hbk.2.2.2.2.2.1,
      hfl', hsc', hlt', hln', hpos''⟩

private theorem fstringMiddle_spec (s0 : TokState) :
    ∀ f eqs ue (s : TokState), FstrScan s0 eqs s →
      match fstringMiddle f eqs ue s with
      | .error r s' => EmitOkP s0 r s'
      | .ok () s' => Poisoned s' ∨ FstrScan s0 s0.mode.quoteSize s'
  | 0, _, _, _, _ => emitOkP_errOnly s0 _ (Or.inl rfl)
  | f + 1, eqs, ue, s, hfs => by
    by_cases hp0 : Poisoned s
    · have hcl := cl_fstringMiddle doneClosed_poisoned (f + 1) eqs ue s hp0
      cases hm : fstringMiddle (f + 1) eqs ue s with
      | ok _ s' => rw [hm] at hcl; exact Or.inl hcl
      | error r s' => rw [hm] at hcl; exact closedErr_poisoned_toEmitOkP s0 hcl
    unfold fstringMiddle
    simp only [bind, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get]
    by_cases heq : (eqs == s.mode.quoteSize) = true
    · simp only [heq, ↓reduceIte, pure, EStateM.pure]
      have hqs : eqs = s0.mode.quoteSize := (beq_iff_eq.mp heq).trans hfs.modeEq.2.1
      subst hqs; exact Or.inr hfs
    · simp only [heq, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, nextc]
      have hd_cases : s.done = E_OK ∨ s.done = E_EOF := by
        by_cases h1 : s.done = E_OK; · exact Or.inl h1
        by_cases h2 : s.done = E_EOF; · exact Or.inr h2
        exact False.elim (hp0 ⟨h1, h2, hfs.ds.1⟩)
      rcases hd_cases with hd_ok | hd_eof
      · -- s.done = E_OK
        have hn := nextcS_spec hfs.inv
        have hnd := nextcS_doneSafe hfs.inv hfs.ds
        have hnc := nextcS_ne_13 hfs.noCR
        have hsr := nextcS_src s
        have hfl_n : (nextcS s).2.firstLineno = s.firstLineno ∧ (nextcS s).2.startingColOffset = s.startingColOffset ∧
            (nextcS s).2.start = s.start := by
          unfold nextcS; split
          · unfold nextcFast; split <;> exact ⟨rfl, rfl, rfl⟩
          · split
            · exact ⟨rfl, rfl, rfl⟩
            · have hu : (underflow s).2.firstLineno = s.firstLineno ∧ (underflow s).2.startingColOffset = s.startingColOffset ∧
                  (underflow s).2.start = s.start := by
                unfold underflow; dsimp only; repeat (first | exact ⟨rfl, rfl, rfl⟩ | split)
              generalize hru : underflow s = ru at hu ⊢
              obtain ⟨rc, s1⟩ := ru; dsimp only at hu ⊢
              split
              · exact hu
              · split
                · unfold syntaxErrorRange; dsimp only; split <;> exact hu
                · unfold nextcFast; split <;> exact hu
        generalize hr : nextcS s = res at hn hnd hnc hsr hfl_n ⊢
        obtain ⟨c, s1⟩ := res; dsimp only at hn hnd hnc hsr hfl_n ⊢
        have hmod1 : ModesInv s1 := hfs.modes.of_eq hn.2.2.2.1 hn.2.2.2.2.1
        have hfstr1 : s1.mode.fstringMode = true := by rw [TokState.mode, hn.2.2.2.1]; exact hfs.fstr
        have hmeq1 : s1.mode.quote = s0.mode.quote ∧ s1.mode.quoteSize = s0.mode.quoteSize ∧
            s1.mode.tstring = s0.mode.tstring := by rw [TokState.mode, hn.2.2.2.1]; exact hfs.modeEq
        have hpos1 : posLe s0.lineno s0.colOffset s1.lineno s1.colOffset := posLe_trans hfs.s0Pos hn.2.1
        simp only [EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get]
        by_cases herr1 : (s1.done == E_ERROR || s1.done == E_DECODE) = true
        · simp only [herr1, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact emitOkP_errOnly s0 s1 (Or.inr rfl)
        · simp only [herr1, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
          by_cases hterm : (c == EOF || (s.mode.quoteSize == 1 && c == 10)) = true
          · simp only [hterm, ↓reduceIte]
            by_cases hde : s1.decodingErred = true
            · simp only [hde, ↓reduceIte, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
              exact emitOkP_errOnly s0 s1 (Or.inr rfl)
            · simp only [hde, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
              by_cases hif : (s.mode.inFormatSpec && s.mode.insideExpr && c == 10) = true
              · simp only [hif, ↓reduceIte]
                have hq1 : (s.mode.quoteSize == 1) = true := by
                  have hc10 : c = 10 := beq_iff_eq.mp (Bool.and_eq_true_iff.mp hif).2
                  rw [hc10] at hterm; simpa [EOF] using hterm
                simp only [hq1, ↓reduceIte, EStateM.bind, errMsg, syntaxerror, emit0, modify, modifyGet,
                  MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                  throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                exact emitOkP_errOnly s0 _ (Or.inr rfl)
              · simp only [hif, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
                  modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
                by_cases hq3 : (s.mode.quoteSize == 3) = true
                · simp only [hq3, ↓reduceIte, syntaxerror, emit0, errTok, pure, EStateM.pure, EStateM.bind,
                    modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                    throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                  by_cases hne10 : (c != 10) = true <;>
                    simp only [hne10, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
                      EStateM.modifyGet, EStateM.throw] <;>
                    exact emitOkP_errOnly s0 _ (Or.inr rfl)
                · simp only [hq3, Bool.false_eq_true, ↓reduceIte, errMsg, syntaxerror, emit0, EStateM.bind,
                    modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                    throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                  exact emitOkP_errOnly s0 _ (Or.inr rfl)
          · simp only [hterm, Bool.false_eq_true, ↓reduceIte]
            have hcne : c ≠ EOF := fun h => by rw [h] at hterm; simp at hterm
            have hd1 : s1.done = E_OK := by
              by_cases h : s1.done = E_OK
              · exact h
              · exact absurd (nextcS_eof_of_ne_ok hfs.inv hfs.ds (Or.inl hd_ok) hr h) hcne
            obtain ⟨_, hln1, hls1, hplt1, hsame1, hlt1_imp⟩ := hn.2.2.2.2.2.2.2.2.2 hd1
            have hok1 := hn.1.ok hd1
            have hcur_lt_of_ne10 : c ≠ 10 → s1.cur < s1.inp := fun hne10 => hlt1_imp hne10
            -- Helper: FstrScan with eqs = 0 at s1
            have hfs1_0 : FstrScan s0 0 s1 :=
              ⟨hn.1, hmod1, hnd.1, hnc.2, hfstr1, hmeq1, hfl_n.2.2.trans hfs.startEq,
               hfl_n.1.trans hfs.flEq, hfl_n.2.1.trans hfs.scEq, hfs.s0Lineno, hfs.s0Col, hpos1,
               fun h0 => by omega,
               fun hd' => ⟨by have := (hn.1.ok hd').2.2.1; omega,
                 fun heq => by
                   rcases hpos1 with h | ⟨_, hle⟩
                   · omega
                   · omega,
                 fun h0 => by omega⟩⟩
            by_cases hq : (c == (s.mode.quote : Int)) = true
            · simp only [hq, ↓reduceIte]
              have hq10 : c ≠ 10 := by
                have hqne := (hfs.modes.head_fstr hfs.fstr).2.2
                have hce := beq_iff_eq.mp hq
                omega
              have hlt_q : s1.cur < s1.inp := hcur_lt_of_ne10 hq10
              have hfs1_q : FstrScan s0 (eqs + 1) s1 := by
                refine ⟨hn.1, hmod1, hnd.1, hnc.2, hfstr1, hmeq1, hfl_n.2.2.trans hfs.startEq,
                  hfl_n.1.trans hfs.flEq, hfl_n.2.1.trans hfs.scEq, hfs.s0Lineno, hfs.s0Col, hpos1,
                  fun _ => hd1, fun _ => ?_⟩
                obtain ⟨hls0, hcol0, hlt0⟩ := hfs.eqsBound hd_ok
                by_cases hlt_in : s.cur < s.inp
                · obtain ⟨hln_eq, hls_eq, _, hcur_eq, hcol_eq⟩ := hsame1 hlt_in
                  refine ⟨by omega, fun heq => by have := hcol0 (by omega); omega, fun _ => hlt_q⟩
                · have heqs0 : eqs = 0 := by
                    by_cases hpos_e : eqs = 0; · exact hpos_e
                    exact False.elim (hlt_in (hlt0 (by omega)))
                  subst heqs0
                  refine ⟨by omega, fun heq => ?_, fun _ => hlt_q⟩
                  rcases hplt1 with hlt_ln | ⟨hln_eq, hlt_c⟩
                  · rcases hfs.s0Pos with h | ⟨_, _⟩ <;> omega
                  · rcases hfs.s0Pos with h | ⟨_, _⟩ <;> omega
              exact fstringMiddle_spec s0 f (eqs + 1) ue s1 hfs1_q
            · simp only [hq, Bool.false_eq_true, ↓reduceIte]
              by_cases hlb : (c == 123) = true
              · -- c == '{'
                simp only [hlb, ↓reduceIte, EStateM.bind, nextc]
                have hlt1_lb : s1.cur < s1.inp := hcur_lt_of_ne10 (fun h => by rw [h] at hlb; simp at hlb)
                have hn2 := fstr_step_nextc_sameLine hn.1 hnd.1 hnc.2 hd1 hlt1_lb
                generalize hr2 : nextcS s1 = res2 at hn2 ⊢
                obtain ⟨pk, s2⟩ := res2; dsimp only at hn2 ⊢
                obtain ⟨hi2, hds2, hcr2, hmd2, hmi2, hst2, hfl2, hsc2, hpk_ne, _, hln2, hls2, hinp2, _, hcur2, hcol2, hd2, hlt2_imp⟩ := hn2
                have hm2 : ModesInv s2 := hmod1.of_eq hmd2 hmi2
                rcases hd2 with hd2_ok | hd2_ov
                · have hpk_ne' := hpk_ne hd2_ok
                  have hcur2' := hcur2 hd2_ok
                  have hcol2' := hcol2 hd2_ok
                  have hpos2 : posLe s0.lineno s0.colOffset s2.lineno s2.colOffset :=
                    posLe_trans hpos1 (Or.inr ⟨hln2.symm, by omega⟩)
                  by_cases hpk : (pk != 123 || (s.mode.inFormatSpec && s.mode.insideExpr)) = true
                  · simp only [hpk, ↓reduceIte, EStateM.bind, backup_eq, setExprStart, modify, modifyGet,
                      MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
                    have hbk1 := fstr_backup_sameLine hi2 hds2 hd2_ok hpk_ne' (by omega)
                    obtain ⟨hb1_inv, hb1_ds, hb1_ok, hb1_src, hb1_md, hb1_mi, hb1_st, hb1_fl, hb1_sc,
                            hb1_ln, hb1_ls, hb1_inp, hb1_cur, hb1_col, hb1_lt⟩ := hbk1
                    let s3 := (backupState pk s2).setMode fun m => { m with lastExprStart := some (backupState pk s2).cur }
                    have hi3 : TokInv s3 := hb1_inv.setMode _
                    have hbk2 := fstr_backup_sameLine (c := c) hi3 hb1_ds hb1_ok (by intro h; rw [h] at hlb; simp [EOF] at hlb) (by
                      change (backupState pk s2).lineStart < (backupState pk s2).cur; omega)
                    obtain ⟨hb2_inv, hb2_ds, hb2_ok, hb2_src, hb2_md, hb2_mi, hb2_st, hb2_fl, hb2_sc,
                            hb2_ln, hb2_ls, hb2_inp, hb2_cur, hb2_col, hb2_lt⟩ := hbk2
                    let sb := backupState c s3
                    have hmod_b : ModesInv sb := by
                      have hm3 : ModesInv s3 := (hm2.of_eq hb1_md hb1_mi).setMode _ rfl rfl (fun hi0 => by
                        have hmi_eq : (backupState pk s2).modeIndex = s1.modeIndex := hb1_mi.trans hmi2
                        have := (hfs.modes.head_fstr hfs.fstr).1
                        have hmi1 : s1.modeIndex = s.modeIndex := hn.2.2.2.2.1
                        omega)
                      exact hm3.of_eq hb2_md hb2_mi
                    have hmod_b1 : ModesInv (sb.setMode fun m => { m with curlyExprStart := m.curlyExprStart + 1 }) :=
                      hmod_b.setMode _ rfl rfl (fun hi0 => by
                        have : sb.modeIndex = s.modeIndex := by
                          have h1 : sb.modeIndex = s3.modeIndex := hb2_mi
                          have h2 : s3.modeIndex = (backupState pk s2).modeIndex := rfl
                          have h3 : (backupState pk s2).modeIndex = s2.modeIndex := hb1_mi
                          have hmi1 : s1.modeIndex = s.modeIndex := hn.2.2.2.2.1
                          omega
                        have := (hfs.modes.head_fstr hfs.fstr).1; omega)
                    by_cases hnest : s.mode.curlyExprStart + 1 ≥ MAX_EXPR_NESTING
                    · simp only [hnest, ↓reduceIte, EStateM.bind, errMsg, syntaxerror, emit0, modify, modifyGet,
                        MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                      exact emitOkP_errOnly s0 _ (Or.inr rfl)
                    · simp only [hnest, ↓reduceIte, EStateM.bind, pure, EStateM.pure, emit, get, getThe,
                        MonadStateOf.get, EStateM.get, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                      let sb1 := sb.setMode fun m => { m with curlyExprStart := m.curlyExprStart + 1 }
                      let sf := sb1.setMode fun m => { m with fstringMode := false, inFormatSpec := false }
                      have hinv_f : TokInv sf := (hb2_inv.setMode _).setMode _
                      have hmod_f : ModesInv sf := hmod_b1.setMode _ rfl rfl (fun _ => rfl)
                      have hpos_b : posLe s0.lineno s0.colOffset sf.lineno sf.colOffset := by
                        have hln_f : sf.lineno = s1.lineno := by
                          change sb.lineno = s1.lineno
                          rw [hb2_ln]; change (backupState pk s2).lineno = s1.lineno
                          rw [hb1_ln, hln2]
                        have hcol_f : sf.colOffset = s1.colOffset - 1 := by
                          change sb.colOffset = s1.colOffset - 1
                          rw [hb2_col]; change (backupState pk s2).colOffset - 1 = s1.colOffset - 1
                          rw [hb1_col, hcol2']; omega
                        rw [hln_f, hcol_f]
                        rcases hplt1 with hlt_ln | ⟨hln_eq, hlt_c⟩
                        · exact posLe_trans hfs.s0Pos (Or.inl hlt_ln)
                        · exact posLe_trans hfs.s0Pos (Or.inr ⟨hln_eq, by omega⟩)
                      have hnf_f : sf.mode.fstringMode = false := by
                        have hlen : sb1.modes.length > 0 := by
                          have h := hmod_b1.1
                          change sb1.modes.length = sb1.modeIndex + 1 at h
                          omega
                        show (sb1.setMode fun m => { m with fstringMode := false, inFormatSpec := false }).mode.fstringMode = false
                        unfold TokState.setMode TokState.mode
                        cases hm : sb1.modes with
                        | nil => rw [hm] at hlen; simp at hlen
                        | cons a rest => rfl
                      exact fstr_emit_middle hinv_f hmod_f hb2_ds
                        (by change sb.firstLineno = s0.lineno; rw [hb2_fl]; change (backupState pk s2).firstLineno = s0.lineno; rw [hb1_fl, hfl2, hfl_n.1, hfs.flEq])
                        (by change sb.startingColOffset = s0.colOffset; rw [hb2_sc]; change (backupState pk s2).startingColOffset = s0.colOffset; rw [hb1_sc, hsc2, hfl_n.2.1, hfs.scEq])
                        hfs.s0Lineno hfs.s0Col hpos_b (fun hf => absurd hf (by rw [hnf_f]; decide)) s.mode
                  · simp only [hpk, Bool.false_eq_true, ↓reduceIte, EStateM.bind, emit, get, getThe,
                      MonadStateOf.get, EStateM.get, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                    have hpk123 : pk = 123 := by
                      by_cases hne : pk = 123; · exact hne
                      exact False.elim (hpk (by simp [hne]))
                    have hlt2 : s2.cur < s2.inp := hlt2_imp hd2_ok (by omega)
                    exact fstr_emit_middle hi2 hm2 hds2 (hfl2.trans (hfl_n.1.trans hfs.flEq))
                      (hsc2.trans (hfl_n.2.1.trans hfs.scEq)) hfs.s0Lineno hfs.s0Col hpos2
                      (fun _ _ => ⟨hlt2, by omega⟩) s.mode
                · -- s2.done = E_COLUMNOVERFLOW -> Poisoned!
                  have hp2 : Poisoned s2 := ⟨by rw [hd2_ov]; decide, by rw [hd2_ov]; decide, by rw [hd2_ov]; decide⟩
                  by_cases hpk : (pk != 123 || (s.mode.inFormatSpec && s.mode.insideExpr)) = true
                  · simp only [hpk, ↓reduceIte, EStateM.bind, backup_eq, setExprStart, modify, modifyGet,
                      MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
                    let s3 := (backupState pk s2).setMode fun m => { m with lastExprStart := some (backupState pk s2).cur }
                    have hp3 : Poisoned s3 := by
                      have h1 : (backupState pk s2).done = s2.done := by unfold backupState; split <;> rfl
                      have h2 : s3.done = (backupState pk s2).done := by
                        unfold s3 TokState.setMode; cases (backupState pk s2).modes <;> rfl
                      exact ⟨by rw [h2, h1]; exact hp2.1, by rw [h2, h1]; exact hp2.2.1, by rw [h2, h1]; exact hp2.2.2⟩
                    have hp4 : Poisoned (backupState c s3) := by
                      have h1 : (backupState c s3).done = s3.done := by unfold backupState; split <;> rfl
                      exact ⟨by rw [h1]; exact hp3.1, by rw [h1]; exact hp3.2.1, by rw [h1]; exact hp3.2.2⟩
                    by_cases hnest : s.mode.curlyExprStart + 1 ≥ MAX_EXPR_NESTING
                    · simp only [hnest, ↓reduceIte, EStateM.bind, errMsg, syntaxerror, emit0, modify, modifyGet,
                        MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, throw, throwThe,
                        MonadExceptOf.throw, EStateM.throw]
                      exact emitOkP_errOnly s0 _ (Or.inr rfl)
                    · simp only [hnest, ↓reduceIte, EStateM.bind, pure, EStateM.pure, emit, get, getThe,
                        MonadStateOf.get, EStateM.get, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                      intro _ _ _
                      have hp5 : Poisoned (((backupState c s3).setMode fun m => { m with curlyExprStart := m.curlyExprStart + 1 }).setMode fun m => { m with fstringMode := false, inFormatSpec := false }) := by
                        have hdone : ∀ (t : TokState) (g : Mode → Mode), (t.setMode g).done = t.done := by
                          intro t g; unfold TokState.setMode; cases t.modes <;> rfl
                        exact ⟨by rw [hdone, hdone]; exact hp4.1, by rw [hdone, hdone]; exact hp4.2.1, by rw [hdone, hdone]; exact hp4.2.2⟩
                      exact Or.inl ⟨hp5, mode_middle_ne_end _⟩
                  · simp only [hpk, Bool.false_eq_true, ↓reduceIte, EStateM.bind, emit, get, getThe,
                      MonadStateOf.get, EStateM.get, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                    intro _ _ _; exact Or.inl ⟨hp2, mode_middle_ne_end _⟩
              · simp only [hlb, Bool.false_eq_true, ↓reduceIte]
                by_cases hrb : (c == 125) = true
                · -- c == '}'
                  simp only [hrb, ↓reduceIte]
                  have hlt1_rb : s1.cur < s1.inp := hcur_lt_of_ne10 (fun h => by rw [h] at hrb; simp at hrb)
                  by_cases hue : ue = true
                  · simp only [hue, ↓reduceIte, EStateM.bind, emit, get, getThe, MonadStateOf.get, EStateM.get,
                      throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                    exact fstr_emit_middle hn.1 hmod1 hnd.1 (hfl_n.1.trans hfs.flEq)
                      (hfl_n.2.1.trans hfs.scEq) hfs.s0Lineno hfs.s0Col hpos1
                      (fun _ _ => ⟨hlt1_rb, hln1⟩) s.mode
                  · simp only [hue, Bool.false_eq_true, ↓reduceIte, EStateM.bind, nextc]
                    have hn2 := fstr_step_nextc_sameLine hn.1 hnd.1 hnc.2 hd1 hlt1_rb
                    generalize hr2 : nextcS s1 = res2 at hn2 ⊢
                    obtain ⟨pk, s2⟩ := res2; dsimp only at hn2 ⊢
                    obtain ⟨hi2, hds2, hcr2, hmd2, hmi2, hst2, hfl2, hsc2, hpk_ne, _, hln2, hls2, hinp2, _, hcur2, hcol2, hd2, hlt2_imp⟩ := hn2
                    have hm2 : ModesInv s2 := hmod1.of_eq hmd2 hmi2
                    rcases hd2 with hd2_ok | hd2_ov
                    · have hpk_ne' := hpk_ne hd2_ok
                      have hcur2' := hcur2 hd2_ok
                      have hcol2' := hcol2 hd2_ok
                      have hpos2 : posLe s0.lineno s0.colOffset s2.lineno s2.colOffset :=
                        posLe_trans hpos1 (Or.inr ⟨hln2.symm, by omega⟩)
                      by_cases hpk : (pk == 125 && !(s.mode.inFormatSpec && s.mode.insideExpr) && s.mode.curlyDepth == 0) = true
                      · simp only [hpk, ↓reduceIte, EStateM.bind, emit, get, getThe, MonadStateOf.get, EStateM.get,
                          throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                        have hpk125 : pk = 125 := beq_iff_eq.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp hpk).1).1
                        have hlt2 : s2.cur < s2.inp := hlt2_imp hd2_ok (by omega)
                        exact fstr_emit_middle hi2 hm2 hds2 (hfl2.trans (hfl_n.1.trans hfs.flEq))
                          (hsc2.trans (hfl_n.2.1.trans hfs.scEq)) hfs.s0Lineno hfs.s0Col hpos2
                          (fun _ _ => ⟨hlt2, by omega⟩) s.mode
                      · simp only [hpk, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq, modify, modifyGet,
                          MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                          emit, get, getThe, MonadStateOf.get, EStateM.get, throw, throwThe,
                          MonadExceptOf.throw, EStateM.throw]
                        have hbk1 := fstr_backup_sameLine hi2 hds2 hd2_ok hpk_ne' (by omega)
                        obtain ⟨hb1_inv, hb1_ds, hb1_ok, hb1_src, hb1_md, hb1_mi, hb1_st, hb1_fl, hb1_sc,
                                hb1_ln, hb1_ls, hb1_inp, hb1_cur, hb1_col, hb1_lt⟩ := hbk1
                        have hbk2 := fstr_backup_sameLine (c := c) hb1_inv hb1_ds hb1_ok
                          (by intro h; rw [h] at hrb; simp [EOF] at hrb) (by omega)
                        obtain ⟨hb2_inv, hb2_ds, hb2_ok, hb2_src, hb2_md, hb2_mi, hb2_st, hb2_fl, hb2_sc,
                                hb2_ln, hb2_ls, hb2_inp, hb2_cur, hb2_col, hb2_lt⟩ := hbk2
                        let sb := backupState c (backupState pk s2)
                        let sf := sb.setMode fun m => { m with fstringMode := false, inFormatSpec := false }
                        have hinv_f : TokInv sf := hb2_inv.setMode _
                        have hmod_b : ModesInv sb := (hm2.of_eq hb1_md hb1_mi).of_eq hb2_md hb2_mi
                        have hmod_f : ModesInv sf := hmod_b.setMode _ rfl rfl (fun _ => rfl)
                        have hpos_f : posLe s0.lineno s0.colOffset sf.lineno sf.colOffset := by
                          have hln_f : sf.lineno = s1.lineno := by
                            change sb.lineno = s1.lineno
                            rw [hb2_ln, hb1_ln, hln2]
                          have hcol_f : sf.colOffset = s1.colOffset - 1 := by
                            change sb.colOffset = s1.colOffset - 1
                            rw [hb2_col, hb1_col, hcol2']; omega
                          rw [hln_f, hcol_f]
                          rcases hplt1 with hlt_ln | ⟨hln_eq, hlt_c⟩
                          · exact posLe_trans hfs.s0Pos (Or.inl hlt_ln)
                          · exact posLe_trans hfs.s0Pos (Or.inr ⟨hln_eq, by omega⟩)
                        have hnf_f : sf.mode.fstringMode = false := by
                          have hlen : sb.modes.length > 0 := by have := hmod_b.1; omega
                          show (sb.setMode fun m => { m with fstringMode := false, inFormatSpec := false }).mode.fstringMode = false
                          unfold TokState.setMode TokState.mode
                          cases hm : sb.modes with
                          | nil => rw [hm] at hlen; simp at hlen
                          | cons a rest => rfl
                        exact fstr_emit_middle hinv_f hmod_f hb2_ds
                          (by change sb.firstLineno = s0.lineno; rw [hb2_fl, hb1_fl, hfl2, hfl_n.1, hfs.flEq])
                          (by change sb.startingColOffset = s0.colOffset; rw [hb2_sc, hb1_sc, hsc2, hfl_n.2.1, hfs.scEq])
                          hfs.s0Lineno hfs.s0Col hpos_f (fun hf => absurd hf (by rw [hnf_f]; decide)) s.mode
                    · have hp2 : Poisoned s2 := ⟨by rw [hd2_ov]; decide, by rw [hd2_ov]; decide, by rw [hd2_ov]; decide⟩
                      by_cases hpk : (pk == 125 && !(s.mode.inFormatSpec && s.mode.insideExpr) && s.mode.curlyDepth == 0) = true
                      · simp only [hpk, ↓reduceIte, EStateM.bind, emit, get, getThe, MonadStateOf.get, EStateM.get,
                          throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                        intro _ _ _; exact Or.inl ⟨hp2, mode_middle_ne_end _⟩
                      · simp only [hpk, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq, modify, modifyGet,
                          MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, emit, get, getThe,
                          MonadStateOf.get, EStateM.get, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                        intro _ _ _
                        have hp3 : Poisoned ((backupState c (backupState pk s2)).setMode fun m => { m with fstringMode := false, inFormatSpec := false }) := by
                          have h1 : (backupState pk s2).done = s2.done := by unfold backupState; split <;> rfl
                          have h2 : (backupState c (backupState pk s2)).done = (backupState pk s2).done := by unfold backupState; split <;> rfl
                          have h3 : ((backupState c (backupState pk s2)).setMode fun m => { m with fstringMode := false, inFormatSpec := false }).done = (backupState c (backupState pk s2)).done := by
                            unfold TokState.setMode; cases (backupState c (backupState pk s2)).modes <;> rfl
                          exact ⟨by rw [h3, h2, h1]; exact hp2.1, by rw [h3, h2, h1]; exact hp2.2.1, by rw [h3, h2, h1]; exact hp2.2.2⟩
                        exact Or.inl ⟨hp3, mode_middle_ne_end _⟩
                · simp only [hrb, Bool.false_eq_true, ↓reduceIte]
                  by_cases hbs : (c == 92) = true
                  · -- c == '\\'
                    simp only [hbs, ↓reduceIte, EStateM.bind, nextc]
                    have hlt1_bs : s1.cur < s1.inp := hcur_lt_of_ne10 (fun h => by rw [h] at hbs; simp at hbs)
                    have hn2 := fstr_step_nextc_sameLine hn.1 hnd.1 hnc.2 hd1 hlt1_bs
                    generalize hr2 : nextcS s1 = res2 at hn2 ⊢
                    obtain ⟨pk, s2⟩ := res2; dsimp only at hn2 ⊢
                    obtain ⟨hi2, hds2, hcr2, hmd2, hmi2, hst2, hfl2, hsc2, hpk_ne, hpk_13, hln2, hls2, hinp2, _, hcur2, hcol2, hd2, hlt2_imp⟩ := hn2
                    have hpk13 : (pk == 13) = false := beq_false_of_ne hpk_13
                    simp only [hpk13, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
                    have hm2 : ModesInv s2 := hmod1.of_eq hmd2 hmi2
                    have hmk0 : ∀ (t : TokState), TokInv t → ModesInv t → DoneSafe t → NoCR t.src →
                        t.modes = s1.modes → t.modeIndex = s1.modeIndex →
                        t.start = some s0.cur → t.firstLineno = s0.lineno → t.startingColOffset = s0.colOffset →
                        posLe s0.lineno s0.colOffset t.lineno t.colOffset → FstrScan s0 0 t := by
                      intro t hit hmt hdst hcrt hmdt hmit hstt hflt hsct hpost
                      exact ⟨hit, hmt, hdst, hcrt, by rw [TokState.mode, hmdt]; exact hfstr1,
                        by rw [TokState.mode, hmdt]; exact hmeq1, hstt, hflt, hsct, hfs.s0Lineno, hfs.s0Col, hpost,
                        fun h0 => by omega,
                        fun hd' => ⟨by have := (hit.ok hd').2.2.1; omega,
                          fun heq => by rcases hpost with h | ⟨_, hle⟩ <;> omega,
                          fun h0 => by omega⟩⟩
                    rcases hd2 with hd2_ok | hd2_ov
                    · have hpk_ne' := hpk_ne hd2_ok
                      have hcur2' := hcur2 hd2_ok
                      have hcol2' := hcol2 hd2_ok
                      have hpos2 : posLe s0.lineno s0.colOffset s2.lineno s2.colOffset :=
                        posLe_trans hpos1 (Or.inr ⟨hln2.symm, by omega⟩)
                      by_cases hbr : (pk == 123 || pk == 125) = true
                      · simp only [hbr, ↓reduceIte]
                        have hwarn : ∀ (t : TokState), TokInv t → ModesInv t → DoneSafe t → NoCR t.src →
                            t.done = E_OK → t.modes = s1.modes → t.modeIndex = s1.modeIndex →
                            t.start = some s0.cur → t.firstLineno = s0.lineno → t.startingColOffset = s0.colOffset →
                            t.lineStart < t.cur → posLe s0.lineno s0.colOffset t.lineno (t.colOffset - 1) →
                            match (EStateM.bind (backup pk) fun _ => fstringMiddle f 0 ue) t with
                            | .error r s' => EmitOkP s0 r s'
                            | .ok () s' => Poisoned s' ∨ FstrScan s0 s0.mode.quoteSize s' := by
                          intro t hit hmt hdst hcrt hdt hmdt hmit hstt hflt hsct hlst hpostm
                          simp only [EStateM.bind, backup_eq]
                          have hbk := fstr_backup_sameLine hit hdst hdt hpk_ne' hlst
                          obtain ⟨hb_inv, hb_ds, _, hb_src, hb_md, hb_mi, hb_st, hb_fl, hb_sc,
                                  hb_ln, _, _, _, hb_col, _⟩ := hbk
                          exact fstringMiddle_spec s0 f 0 ue (backupState pk t)
                            (hmk0 _ hb_inv (hmt.of_eq hb_md hb_mi) hb_ds (by rw [hb_src]; exact hcrt)
                              (hb_md.trans hmdt) (hb_mi.trans hmit)
                              (hb_st.trans hstt) (hb_fl.trans hflt) (hb_sc.trans hsct)
                              (by rw [hb_ln, hb_col]; exact hpostm))
                        have hpos2m : posLe s0.lineno s0.colOffset s2.lineno (s2.colOffset - 1) := by
                          rw [hln2, hcol2']; simpa using hpos1
                        by_cases hraw : (!s.mode.raw) = true
                        · simp only [hraw, ↓reduceIte, EStateM.bind, warnInvalidEscape, parserWarn, modify, modifyGet,
                            MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
                          by_cases hrw : s2.reportWarnings = true
                          · simp only [hrw, ↓reduceIte]
                            exact hwarn _ ⟨hi2.endsNL, hi2.noExtra, hi2.noTypeComments, hi2.noReadline, hi2.noPrompt, hi2.linenoNN, hi2.ok⟩
                              hm2 hds2 hcr2 hd2_ok hmd2 hmi2 (hst2.trans (hfl_n.2.2.trans hfs.startEq))
                              (hfl2.trans (hfl_n.1.trans hfs.flEq)) (hsc2.trans (hfl_n.2.1.trans hfs.scEq))
                              (by dsimp only; omega) hpos2m
                          · simp only [hrw, Bool.false_eq_true, ↓reduceIte]
                            exact hwarn _ hi2 hm2 hds2 hcr2 hd2_ok hmd2 hmi2 (hst2.trans (hfl_n.2.2.trans hfs.startEq))
                              (hfl2.trans (hfl_n.1.trans hfs.flEq)) (hsc2.trans (hfl_n.2.1.trans hfs.scEq))
                              (by omega) hpos2m
                        · simp only [hraw, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
                          exact hwarn _ hi2 hm2 hds2 hcr2 hd2_ok hmd2 hmi2 (hst2.trans (hfl_n.2.2.trans hfs.startEq))
                            (hfl2.trans (hfl_n.1.trans hfs.flEq)) (hsc2.trans (hfl_n.2.1.trans hfs.scEq))
                            (by omega) hpos2m
                      · simp only [hbr, Bool.false_eq_true, ↓reduceIte]
                        by_cases hN : (!s.mode.raw && pk == 78) = true
                        · simp only [hN, ↓reduceIte, EStateM.bind, nextc]
                          have hpk78 : pk = 78 := beq_iff_eq.mp (Bool.and_eq_true_iff.mp hN).2
                          have hlt2_N : s2.cur < s2.inp := hlt2_imp hd2_ok (by omega)
                          have hn3 := fstr_step_nextc_sameLine hi2 hds2 hcr2 hd2_ok hlt2_N
                          generalize hr3 : nextcS s2 = res3 at hn3 ⊢
                          obtain ⟨pk3, s3⟩ := res3; dsimp only at hn3 ⊢
                          obtain ⟨hi3, hds3, hcr3, hmd3, hmi3, hst3, hfl3, hsc3, hpk3_ne, _, hln3, hls3, hinp3, _, hcur3, hcol3, hd3, _⟩ := hn3
                          have hm3 : ModesInv s3 := hm2.of_eq hmd3 hmi3
                          rcases hd3 with hd3_ok | hd3_ov
                          · have hpk3_ne' := hpk3_ne hd3_ok
                            have hcur3' := hcur3 hd3_ok
                            have hcol3' := hcol3 hd3_ok
                            have hpos3 : posLe s0.lineno s0.colOffset s3.lineno s3.colOffset :=
                              posLe_trans hpos2 (Or.inr ⟨hln3.symm, by omega⟩)
                            by_cases hlb3 : (pk3 == 123) = true
                            · simp only [hlb3, ↓reduceIte]
                              exact fstringMiddle_spec s0 f 0 true s3
                                (hmk0 _ hi3 hm3 hds3 hcr3 (hmd3.trans hmd2) (hmi3.trans hmi2)
                                  (hst3.trans (hst2.trans (hfl_n.2.2.trans hfs.startEq)))
                                  (hfl3.trans (hfl2.trans (hfl_n.1.trans hfs.flEq)))
                                  (hsc3.trans (hsc2.trans (hfl_n.2.1.trans hfs.scEq))) hpos3)
                            · simp only [hlb3, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq]
                              have hbk3 := fstr_backup_sameLine hi3 hds3 hd3_ok hpk3_ne' (by omega)
                              obtain ⟨hb3_inv, hb3_ds, _, hb3_src, hb3_md, hb3_mi, hb3_st, hb3_fl, hb3_sc,
                                      hb3_ln, _, _, _, hb3_col, _⟩ := hbk3
                              exact fstringMiddle_spec s0 f 0 ue (backupState pk3 s3)
                                (hmk0 _ hb3_inv (hm3.of_eq hb3_md hb3_mi) hb3_ds
                                  (by rw [hb3_src]; exact hcr3)
                                  (hb3_md.trans (hmd3.trans hmd2)) (hb3_mi.trans (hmi3.trans hmi2))
                                  (hb3_st.trans (hst3.trans (hst2.trans (hfl_n.2.2.trans hfs.startEq))))
                                  (hb3_fl.trans (hfl3.trans (hfl2.trans (hfl_n.1.trans hfs.flEq))))
                                  (hb3_sc.trans (hsc3.trans (hsc2.trans (hfl_n.2.1.trans hfs.scEq))))
                                  (by rw [hb3_ln, hb3_col, hln3, hcol3']; simpa using hpos2))
                          · have hp3 : Poisoned s3 := ⟨by rw [hd3_ov]; decide, by rw [hd3_ov]; decide, by rw [hd3_ov]; decide⟩
                            by_cases hlb3 : (pk3 == 123) = true
                            · simp only [hlb3, ↓reduceIte]
                              have hcl := cl_fstringMiddle doneClosed_poisoned f 0 true s3 hp3
                              cases hm : fstringMiddle f 0 true s3 with
                              | ok _ s' => rw [hm] at hcl; exact Or.inl hcl
                              | error r s' => rw [hm] at hcl; exact closedErr_poisoned_toEmitOkP s0 hcl
                            · simp only [hlb3, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq]
                              have hp3b : Poisoned (backupState pk3 s3) := by
                                have h1 : (backupState pk3 s3).done = s3.done := by unfold backupState; split <;> rfl
                                exact ⟨by rw [h1]; exact hp3.1, by rw [h1]; exact hp3.2.1, by rw [h1]; exact hp3.2.2⟩
                              have hcl := cl_fstringMiddle doneClosed_poisoned f 0 ue (backupState pk3 s3) hp3b
                              cases hm : fstringMiddle f 0 ue (backupState pk3 s3) with
                              | ok _ s' => rw [hm] at hcl; exact Or.inl hcl
                              | error r s' => rw [hm] at hcl; exact closedErr_poisoned_toEmitOkP s0 hcl
                        · simp only [hN, Bool.false_eq_true, ↓reduceIte]
                          exact fstringMiddle_spec s0 f 0 ue s2
                            (hmk0 _ hi2 hm2 hds2 hcr2 hmd2 hmi2
                              (hst2.trans (hfl_n.2.2.trans hfs.startEq))
                              (hfl2.trans (hfl_n.1.trans hfs.flEq))
                              (hsc2.trans (hfl_n.2.1.trans hfs.scEq)) hpos2)
                    · -- s2 is Poisoned (E_COLUMNOVERFLOW)
                      have hp2 : Poisoned s2 := ⟨by rw [hd2_ov]; decide, by rw [hd2_ov]; decide, by rw [hd2_ov]; decide⟩
                      have hcl_run : ∀ (t : TokState) (u : Bool), Poisoned t →
                          match fstringMiddle f 0 u t with
                          | .error r s' => EmitOkP s0 r s'
                          | .ok () s' => Poisoned s' ∨ FstrScan s0 s0.mode.quoteSize s' := by
                        intro t u hpt
                        have hcl := cl_fstringMiddle doneClosed_poisoned f 0 u t hpt
                        cases hm : fstringMiddle f 0 u t with
                        | ok _ s' => rw [hm] at hcl; exact Or.inl hcl
                        | error r s' => rw [hm] at hcl; exact closedErr_poisoned_toEmitOkP s0 hcl
                      have hp_bk : ∀ (x : Int) (t : TokState), Poisoned t → Poisoned (backupState x t) := by
                        intro x t hpt
                        have h1 : (backupState x t).done = t.done := by unfold backupState; split <;> rfl
                        exact ⟨by rw [h1]; exact hpt.1, by rw [h1]; exact hpt.2.1, by rw [h1]; exact hpt.2.2⟩
                      by_cases hbr : (pk == 123 || pk == 125) = true
                      · simp only [hbr, ↓reduceIte]
                        by_cases hraw : (!s.mode.raw) = true
                        · simp only [hraw, ↓reduceIte, EStateM.bind, warnInvalidEscape, parserWarn, modify, modifyGet,
                            MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, backup_eq]
                          by_cases hrw : s2.reportWarnings = true
                          · simp only [hrw, ↓reduceIte]; exact hcl_run _ ue (hp_bk pk _ hp2)
                          · simp only [hrw, Bool.false_eq_true, ↓reduceIte]; exact hcl_run _ ue (hp_bk pk _ hp2)
                        · simp only [hraw, Bool.false_eq_true, ↓reduceIte, EStateM.bind, pure, EStateM.pure, backup_eq]
                          exact hcl_run _ ue (hp_bk pk s2 hp2)
                      · simp only [hbr, Bool.false_eq_true, ↓reduceIte]
                        by_cases hN : (!s.mode.raw && pk == 78) = true
                        · simp only [hN, ↓reduceIte, EStateM.bind, nextc]
                          have hdone3 : Poisoned (nextcS s2).2 := by
                            have hd_n : (nextcS s2).2.done = s2.done ∨ (nextcS s2).2.done = E_COLUMNOVERFLOW := by
                              unfold nextcS; split
                              · unfold nextcFast; split; exact Or.inr rfl; exact Or.inl rfl
                              · have hne : (s2.done != E_OK) = true := bne_iff_ne.mpr hp2.1
                                simp only [hne, ↓reduceIte]; exact Or.inl trivial
                            rcases hd_n with he | he
                            · exact ⟨by rw [he]; exact hp2.1, by rw [he]; exact hp2.2.1, by rw [he]; exact hp2.2.2⟩
                            · exact ⟨by rw [he]; decide, by rw [he]; decide, by rw [he]; decide⟩
                          generalize hr3 : nextcS s2 = res3 at hdone3 ⊢
                          obtain ⟨pk3, s3⟩ := res3; dsimp only at hdone3 ⊢
                          by_cases hlb3 : (pk3 == 123) = true
                          · simp only [hlb3, ↓reduceIte]; exact hcl_run s3 true hdone3
                          · simp only [hlb3, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq]
                            exact hcl_run _ ue (hp_bk pk3 s3 hdone3)
                        · simp only [hN, Bool.false_eq_true, ↓reduceIte]; exact hcl_run s2 ue hp2
                  · simp only [hbs, Bool.false_eq_true, ↓reduceIte]
                    exact fstringMiddle_spec s0 f 0 ue s1 hfs1_0
      · -- s.done = E_EOF -> nextc returns EOF -> c == EOF -> errTok / syntaxerror -> ErrOnly
        have hce : s.cur = s.inp := hfs.ds.2 hd_eof
        have hnc_eof : nextcS s = (EOF, s) := by
          unfold nextcS
          have h1 : (s.cur != s.inp) = false := by rw [hce]; simp
          have h2 : (s.done != E_OK) = true := by rw [hd_eof]; decide
          simp [h1, h2]
        simp only [EStateM.bind, nextc, hnc_eof, get, getThe, MonadStateOf.get, EStateM.get]
        have hne_err : (s.done == E_ERROR || s.done == E_DECODE) = false := by rw [hd_eof]; decide
        simp only [hne_err, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
          beq_self_eq_true, Bool.true_or]
        by_cases hde : s.decodingErred = true
        · simp only [hde, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact emitOkP_errOnly s0 s (Or.inr rfl)
        · have hne10 : (EOF == 10) = false := by decide
          simp only [hde, hne10, Bool.and_false, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure,
            EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
          by_cases hq3 : (s.mode.quoteSize == 3) = true
          · simp only [hq3, ↓reduceIte, syntaxerror, emit0, errTok, pure, EStateM.pure, EStateM.bind,
              modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
              throw, throwThe, MonadExceptOf.throw, EStateM.throw]
            have hne10' : (EOF != 10) = true := by decide
            simp only [hne10', ↓reduceIte, EStateM.bind, EStateM.modifyGet, EStateM.throw]
            exact emitOkP_errOnly s0 _ (Or.inr rfl)
          · simp only [hq3, Bool.false_eq_true, ↓reduceIte, errMsg, syntaxerror, emit0, EStateM.bind,
              modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
              throw, throwThe, MonadExceptOf.throw, EStateM.throw]
            exact emitOkP_errOnly s0 _ (Or.inr rfl)

private theorem atEnd_spec (s0 : TokState) (cur : Mode) (hq10 : cur.quote ≠ 10) :
    ∀ (n : Nat) (s : TokState),
      TokInv s → ModesInv s → DoneSafe s → NoCR s.src → s.done = E_OK →
      s.cur < s.inp → 1 ≤ s.lineno →
      s.modes = s0.modes → s.modeIndex = s0.modeIndex →
      s.start = some s0.cur → s.firstLineno = s0.lineno → s.startingColOffset = s0.colOffset →
      s.lineno = s0.lineno → s0.colOffset ≤ s.colOffset →
      match fstringMode.atEnd cur n s with
      | .error r _ => ErrOnly r
      | .ok true s' =>
        Poisoned s' ∨
        (TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ NoCR s'.src ∧ s'.done = E_OK ∧
          s'.modes = s0.modes ∧ s'.modeIndex = s0.modeIndex ∧
          s'.firstLineno = s0.lineno ∧ s'.startingColOffset = s0.colOffset ∧
          s'.lineno = s0.lineno ∧ s'.colOffset = s.colOffset + (n : Int))
      | .ok false s' =>
        Poisoned s' ∨
        (TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ NoCR s'.src ∧ s'.done = E_OK ∧
          s'.cur < s'.inp ∧ 1 ≤ s'.lineno ∧
          s'.modes = s0.modes ∧ s'.modeIndex = s0.modeIndex ∧
          s'.start = some s0.cur ∧ s'.firstLineno = s0.lineno ∧ s'.startingColOffset = s0.colOffset ∧
          s'.lineno = s0.lineno ∧ s0.colOffset ≤ s'.colOffset)
  | 0, s, hinv, hmod, hds, hcr, hd, _, _, hmd, hmi, _, hfl, hsc, hln, _ =>
    Or.inr ⟨hinv, hmod, hds, hcr, hd, hmd, hmi, hfl, hsc, hln, by omega⟩
  | n + 1, s, hinv, hmod, hds, hcr, hd, hlt, hln, hmd, hmi, hst, hfl, hsc, hln0, hcol0 => by
    unfold fstringMode.atEnd; simp only [bind, EStateM.bind, nextc]
    have hn := fstr_step_nextc_sameLine hinv hds hcr hd hlt
    generalize hr : nextcS s = res at hn ⊢
    obtain ⟨q, s1⟩ := res; dsimp only at hn ⊢
    obtain ⟨hi1, hds1, hcr1, hmd1, hmi1, hst1, hfl1, hsc1, hq_ne, _, hln1, hls1, hinp1, _, hcur1, hcol1, hd1, hlt1_imp⟩ := hn
    have hm1 : ModesInv s1 := hmod.of_eq hmd1 hmi1
    rcases hd1 with hd1_ok | hd1_ov
    · have hq_ne' := hq_ne hd1_ok
      have hcur1' := hcur1 hd1_ok
      have hcol1' := hcol1 hd1_ok
      by_cases hne : (q != (cur.quote : Int)) = true
      · simp only [hne, ↓reduceIte, EStateM.bind, backup_eq, pure, EStateM.pure]
        have hok := hinv.ok hd
        have hbk := fstr_backup_sameLine hi1 hds1 hd1_ok hq_ne' (by omega)
        exact Or.inr ⟨hbk.1, hm1.of_eq hbk.2.2.2.2.1 hbk.2.2.2.2.2.1, hbk.2.1,
          by rw [hbk.2.2.2.1]; exact hcr1, hbk.2.2.1, hbk.2.2.2.2.2.2.2.2.2.2.2.2.2.2,
          by rw [hbk.2.2.2.2.2.2.2.2.2.1, hln1]; exact hln,
          hbk.2.2.2.2.1.trans (hmd1.trans hmd), hbk.2.2.2.2.2.1.trans (hmi1.trans hmi),
          hbk.2.2.2.2.2.2.1.trans (hst1.trans hst), hbk.2.2.2.2.2.2.2.1.trans (hfl1.trans hfl),
          hbk.2.2.2.2.2.2.2.2.1.trans (hsc1.trans hsc),
          by rw [hbk.2.2.2.2.2.2.2.2.2.1, hln1]; exact hln0,
          by rw [hbk.2.2.2.2.2.2.2.2.2.2.2.2.2.1, hcol1']; omega⟩
      · simp only [hne, Bool.false_eq_true, ↓reduceIte]
        have hqeq : q = (cur.quote : Int) := by
          by_cases h : q = (cur.quote : Int); · exact h
          exact False.elim (hne (bne_iff_ne.mpr h))
        have hlt1 : s1.cur < s1.inp := hlt1_imp hd1_ok (by omega)
        have hrec := atEnd_spec s0 cur hq10 n s1 hi1 hm1 hds1 hcr1 hd1_ok hlt1 (by omega)
          (hmd1.trans hmd) (hmi1.trans hmi) (hst1.trans hst) (hfl1.trans hfl) (hsc1.trans hsc)
          (by omega) (by omega)
        cases ha : fstringMode.atEnd cur n s1 with
        | error r s' => rw [ha] at hrec; exact hrec
        | ok b s' =>
          rw [ha] at hrec
          cases b
          · exact hrec
          · rcases hrec with hp' | ⟨hi', hm', hds', hcr', hd', hmd', hmi', hfl', hsc', hln', hcol'⟩
            · exact Or.inl hp'
            · exact Or.inr ⟨hi', hm', hds', hcr', hd', hmd', hmi', hfl', hsc', hln', by omega⟩
    · have hp1 : Poisoned s1 := ⟨by rw [hd1_ov]; decide, by rw [hd1_ov]; decide, by rw [hd1_ov]; decide⟩
      by_cases hne : (q != (cur.quote : Int)) = true
      · simp only [hne, ↓reduceIte, EStateM.bind, backup_eq, pure, EStateM.pure]
        have h1 : (backupState q s1).done = s1.done := by unfold backupState; split <;> rfl
        exact Or.inl ⟨by rw [h1]; exact hp1.1, by rw [h1]; exact hp1.2.1, by rw [h1]; exact hp1.2.2⟩
      · simp only [hne, Bool.false_eq_true, ↓reduceIte]
        have hcl : ∀ m (t : TokState), Poisoned t →
            match fstringMode.atEnd cur m t with
            | .error r _ => ErrOnly r
            | .ok _ t' => Poisoned t' := by
          intro m; induction m with
          | zero => intro t hpt; exact hpt
          | succ m ih =>
            intro t hpt; unfold fstringMode.atEnd; simp only [bind, EStateM.bind, nextc]
            have hpt1 : Poisoned (nextcS t).2 := by
              unfold nextcS; split
              · unfold nextcFast; split
                · exact ⟨by dsimp only; decide, by dsimp only; decide, by dsimp only; decide⟩
                · exact hpt
              · have hne : (t.done != E_OK) = true := bne_iff_ne.mpr hpt.1
                simp only [hne, ↓reduceIte]; exact hpt
            generalize hrt : nextcS t = rt at hpt1 ⊢
            obtain ⟨qt, t1⟩ := rt; dsimp only at hpt1 ⊢
            by_cases hne2 : (qt != (cur.quote : Int)) = true
            · simp only [hne2, ↓reduceIte, EStateM.bind, backup_eq, pure, EStateM.pure]
              have h1 : (backupState qt t1).done = t1.done := by unfold backupState; split <;> rfl
              exact ⟨by rw [h1]; exact hpt1.1, by rw [h1]; exact hpt1.2.1, by rw [h1]; exact hpt1.2.2⟩
            · simp only [hne2, Bool.false_eq_true, ↓reduceIte]; exact ih t1 hpt1
        have hres := hcl n s1 hp1
        cases ha : fstringMode.atEnd cur n s1 with
        | error r s' => rw [ha] at hres; exact hres
        | ok b s' => rw [ha] at hres; cases b <;> exact Or.inl hres

private theorem fstringMode_spec (fuel : Nat) {s : TokState}
    (hc : Clean s) (hcr : NoCR s.src) (hfstr : s.mode.fstringMode = true) :
    match fstringMode fuel s with
    | .error r s' => EmitOkP s r s'
    | .ok _ s' => Poisoned s' := by
  obtain ⟨⟨hinv, hmod, hds, hfb⟩, hd_cases⟩ := hc
  obtain ⟨hmi_pos, hqs_pos, hq_ne10⟩ := hmod.head_fstr hfstr
  rcases hd_cases with hd_ok | hd_eof
  · -- s.done = E_OK -> s.cur < s.inp ∧ 1 ≤ s.lineno
    obtain ⟨hlt0, hln0⟩ := hfb hfstr hd_ok
    have hcol0 : 0 ≤ s.colOffset := hinv.col_nn hd_ok hln0
    let s0 : TokState := { s with start := some s.cur, firstLineno := s.lineno, startingColOffset := s.colOffset }
    have hi0 : TokInv s0 := ⟨hinv.endsNL, hinv.noExtra, hinv.noTypeComments, hinv.noReadline,
      hinv.noPrompt, hinv.linenoNN, hinv.ok⟩
    -- Continuation starting at `atEnd`:
    have hafter : ∀ (t : TokState),
        (Poisoned t) ∨
        (TokInv t ∧ ModesInv t ∧ DoneSafe t ∧ NoCR t.src ∧ t.done = E_OK ∧
          t.cur < t.inp ∧ 1 ≤ t.lineno ∧
          t.modes = s.modes ∧ t.modeIndex = s.modeIndex ∧
          t.start = some s.cur ∧ t.firstLineno = s.lineno ∧ t.startingColOffset = s.colOffset ∧
          t.lineno = s.lineno ∧ s.colOffset ≤ t.colOffset) →
        match (((
          EStateM.bind (fstringMode.atEnd s.mode s.mode.quoteSize) fun b =>
          let tail : M Unit :=
            EStateM.bind (EStateM.modifyGet fun s => ((), { s with multiLineStart := s.lineStart })) fun _ =>
            EStateM.bind (fstringMiddle fuel 0 false) fun _ =>
            EStateM.bind ((List.replicate s.mode.quoteSize (s.mode.quote : Int)).forM fun q => backup q) fun _ =>
            EStateM.bind EStateM.get fun s1 =>
            emit s.mode.middle (s1.start.getD 0) s1.cur
          if b = true then
            EStateM.bind EStateM.get fun s1 =>
            EStateM.bind popMode fun _ =>
            EStateM.bind (emit s.mode.end_ (s1.start.getD 0) s1.cur : M Unit) fun _ => tail
          else tail) : M Unit) t) with
        | .error r s' => EmitOkP s r s'
        | .ok _ s' => Poisoned s' := by
      intro t ht
      rcases ht with hpt | ⟨hit, hmt, hdst, hcrt, hdt, hltt, hlnt, hmdt, hmit, hstt, hflt, hsct, hlnt0, hcolt0⟩
      · -- Poisoned t -> closed!
        have hcl_at : ∀ m (x : TokState), Poisoned x →
            ClosedRes PoisonedD false true (fstringMode.atEnd s.mode m x) := by
          intro m; induction m with
          | zero => intro x hpx; exact hpx
          | succ m ih =>
            intro x hpx; unfold fstringMode.atEnd; simp only [bind, EStateM.bind, nextc]
            have hpx1 : Poisoned (nextcS x).2 := by
              unfold nextcS; split
              · unfold nextcFast; split; exact ⟨by dsimp only; decide, by dsimp only; decide, by dsimp only; decide⟩; exact hpx
              · have hne : (x.done != E_OK) = true := bne_iff_ne.mpr hpx.1
                simp only [hne, ↓reduceIte]; exact hpx
            generalize hrx : nextcS x = rx at hpx1 ⊢
            obtain ⟨qx, x1⟩ := rx; dsimp only at hpx1 ⊢
            split
            · simp only [EStateM.bind, backup_eq, pure, EStateM.pure]
              have h1 : (backupState qx x1).done = x1.done := by unfold backupState; split <;> rfl
              exact ⟨by rw [h1]; exact hpx1.1, by rw [h1]; exact hpx1.2.1, by rw [h1]; exact hpx1.2.2⟩
            · exact ih x1 hpx1
        have h1 := hcl_at s.mode.quoteSize t hpt
        unfold EStateM.bind
        cases hat : fstringMode.atEnd s.mode s.mode.quoteSize t with
        | error r s' => rw [hat] at h1; exact closedErr_poisoned_toEmitOkP s h1
        | ok b s1 =>
          rw [hat] at h1
          simp only [EStateM.bind]
          cases b
          · simp only [Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, EStateM.modifyGet]
            have h2 := cl_fstringMiddle doneClosed_poisoned fuel 0 false { s1 with multiLineStart := s1.lineStart } h1
            cases hfm : fstringMiddle fuel 0 false { s1 with multiLineStart := s1.lineStart } with
            | error r s' => rw [hfm] at h2; exact closedErr_poisoned_toEmitOkP s h2
            | ok _ s2 =>
              rw [hfm] at h2; dsimp only
              have h3 := cl_forM_int (P := PoisonedD) (eofOk := false) (noEnd := true)
                (List.replicate s.mode.quoteSize (s.mode.quote : Int)) s2 h2
              cases hbk : ((List.replicate s.mode.quoteSize (s.mode.quote : Int)).forM fun q => backup q) s2 with
              | error r s' => rw [hbk] at h3; exact closedErr_poisoned_toEmitOkP s h3
              | ok _ s3 =>
                rw [hbk] at h3
                simp only [EStateM.get, emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                intro _ _ _; exact Or.inl ⟨h3, mode_middle_ne_end _⟩
          · simp only [↓reduceIte, EStateM.bind, EStateM.get, popMode, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
            intro _ _ _; exact Or.inl ⟨h1, mode_end_ne_end _⟩
      · -- Clean t with t.done = E_OK!
        have ha := atEnd_spec s s.mode hq_ne10 s.mode.quoteSize t hit hmt hdst hcrt hdt hltt hlnt
          hmdt hmit hstt hflt hsct hlnt0 hcolt0
        unfold EStateM.bind
        cases hat : fstringMode.atEnd s.mode s.mode.quoteSize t with
        | error r s' => rw [hat] at ha; exact emitOkP_errOnly s s' ha
        | ok b s1 =>
          rw [hat] at ha
          simp only [EStateM.bind]
          cases b
          · simp only [Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, EStateM.modifyGet]
            rcases ha with hp1 | ⟨hi1, hm1, hds1, hcr1, hd1, hlt1, hln1, hmd1, hmi1, hst1, hfl1, hsc1, hln10, hcol10⟩
            · have h2 := cl_fstringMiddle doneClosed_poisoned fuel 0 false { s1 with multiLineStart := s1.lineStart } hp1
              cases hfm : fstringMiddle fuel 0 false { s1 with multiLineStart := s1.lineStart } with
              | error r s' => rw [hfm] at h2; exact closedErr_poisoned_toEmitOkP s h2
              | ok _ s2 =>
                rw [hfm] at h2; dsimp only
                have h3 := cl_forM_int (P := PoisonedD) (eofOk := false) (noEnd := true)
                  (List.replicate s.mode.quoteSize (s.mode.quote : Int)) s2 h2
                cases hbk : ((List.replicate s.mode.quoteSize (s.mode.quote : Int)).forM fun q => backup q) s2 with
                | error r s' => rw [hbk] at h3; exact closedErr_poisoned_toEmitOkP s h3
                | ok _ s3 =>
                  rw [hbk] at h3
                  simp only [EStateM.get, emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                  intro _ _ _; exact Or.inl ⟨h3, mode_middle_ne_end _⟩
            · let s1m : TokState := { s1 with multiLineStart := s1.lineStart }
              have hfs1 : FstrScan s 0 s1m :=
                ⟨⟨hi1.endsNL, hi1.noExtra, hi1.noTypeComments, hi1.noReadline, hi1.noPrompt, hi1.linenoNN, hi1.ok⟩,
                 hm1, hds1, hcr1, by rw [TokState.mode, hmd1]; exact hfstr,
                 by rw [TokState.mode, hmd1]; exact ⟨rfl, rfl, rfl⟩,
                 hst1, hfl1, hsc1, hln0, hcol0, Or.inr ⟨hln10.symm, hcol10⟩,
                 fun h0 => by omega,
                  fun _ => ⟨by dsimp only [s1m]; have := (hi1.ok hd1).2.2.1; omega, fun _ => by dsimp only [s1m]; omega, fun h0 => by omega⟩⟩
              have hfm_s := fstringMiddle_spec s fuel 0 false s1m hfs1
              cases hfm : fstringMiddle fuel 0 false s1m with
              | error r s' => rw [hfm] at hfm_s; exact hfm_s
              | ok _ s2 =>
                rw [hfm] at hfm_s; dsimp only
                rcases hfm_s with hp2 | hfs2
                · have h3 := cl_forM_int (P := PoisonedD) (eofOk := false) (noEnd := true)
                    (List.replicate s.mode.quoteSize (s.mode.quote : Int)) s2 hp2
                  cases hbk : ((List.replicate s.mode.quoteSize (s.mode.quote : Int)).forM fun q => backup q) s2 with
                  | error r s' => rw [hbk] at h3; exact closedErr_poisoned_toEmitOkP s h3
                  | ok _ s3 =>
                    rw [hbk] at h3
                    simp only [EStateM.get, emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                    intro _ _ _; exact Or.inl ⟨h3, mode_middle_ne_end _⟩
                · have hd2_ok : s2.done = E_OK := hfs2.eqsOk hqs_pos
                  obtain ⟨hls2, hcol2, hlt2⟩ := hfs2.eqsBound hd2_ok
                  have hln2 : 1 ≤ s2.lineno := by
                    rcases (hfs2.inv.ok hd2_ok).2.2.2.2.2 with ⟨_, _, hi, _, _⟩ | ⟨hl, _⟩
                    · have := hlt2 hqs_pos; omega
                    · exact hl
                  obtain ⟨s3, hbk, hi3, hm3, hds3, hd3, _, _, hfl3, hsc3, hlt3, hln3, hpos3⟩ :=
                    forM_backup_quotes s.mode.quoteSize (s.mode.quote : Int) s2 (by unfold EOF; omega)
                      hfs2.inv hfs2.modes hfs2.ds hd2_ok hls2 (hlt2 hqs_pos) hln2
                      hfs2.flEq hfs2.scEq hcol2 hfs2.s0Pos
                  rw [hbk]
                  simp only [EStateM.get, emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                  exact fstr_emit_middle hi3 hm3 hds3 hfl3 hsc3 hln0 hcol0 hpos3
                    (fun _ _ => ⟨hlt3, hln3⟩) s.mode
          · -- atEnd returned true -> popMode + emit cur.end_
            simp only [↓reduceIte, EStateM.bind, EStateM.get, popMode, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
            rcases ha with hp1 | ⟨hi1, hm1, hds1, hcr1, hd1, hmd1, hmi1, hfl1, hsc1, hln1, hcol1⟩
            · intro _ _ _; exact Or.inl ⟨hp1, mode_end_ne_end _⟩
            · obtain ⟨hm_pop, hnf_pop⟩ := hm1.popMode (by omega)
              have hinv_pop : TokInv { s1 with modes := s1.modes.drop 1, modeIndex := s1.modeIndex - 1 } :=
                ⟨hi1.endsNL, hi1.noExtra, hi1.noTypeComments, hi1.noReadline, hi1.noPrompt, hi1.linenoNN, hi1.ok⟩
              have hok : EmitOk s { type := s.mode.end_, pStart := some (s1.start.getD 0), pEnd := some s1.cur }
                  { s1 with modes := s1.modes.drop 1, modeIndex := s1.modeIndex - 1 } := by
                intro _ _ _
                refine ⟨⟨hinv_pop, hm_pop, hds1, fun hf => absurd hf (by rw [hnf_pop]; decide)⟩,
                  Or.inr ⟨hln1.symm, by dsimp only; omega⟩, rfl, fun h => absurd h (mode_end_ne_end _), fun _ => ?_⟩
                dsimp only [tokenSetup, lexTokLoc, LocValid]
                rw [isStringLit_end]; simp only [↓reduceIte]
                rw [hln1, hsc1]
                exact ⟨⟨by omega, hcol0, Or.inr ⟨rfl, by omega⟩⟩, posLe_refl _ _,
                  trivial, trivial, fun _ => Or.inr ⟨rfl, by omega⟩⟩
              exact hok.toEmitOkP
    -- Main body of fstringMode:
    have hmd0 : ({ s with start := some s.cur, firstLineno := s.lineno, startingColOffset := s.colOffset } : TokState).mode = s.mode := rfl
    unfold fstringMode
    simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
      MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get, nextc, hmd0]
    have hn1 := fstr_step_nextc_sameLine hi0 hds hcr hd_ok hlt0
    generalize hr1 : nextcS s0 = res1 at hn1 ⊢
    obtain ⟨sc, s1⟩ := res1; dsimp only at hn1 ⊢
    obtain ⟨hi1, hds1, hcr1, hmd1, hmi1, hst1, hfl1, hsc1, hsc_ne, _, hln1, hls1, hinp1, _, hcur1, hcol1, hd1, hlt1_imp⟩ := hn1
    have hm1 : ModesInv s1 := hmod.of_eq hmd1 hmi1
    have hok0 := hinv.ok hd_ok
    have hls0 : s.lineStart ≤ s.cur := hok0.2.2.1
    dsimp only [s0] at hls1 hln1 hmd1 hmi1 hst1 hfl1 hsc1 hcur1 hcol1
    rcases hd1 with hd1_ok | hd1_ov
    · have hsc_ne' := hsc_ne hd1_ok
      have hcur1' := hcur1 hd1_ok
      have hcol1' := hcol1 hd1_ok
      by_cases hlb : (sc == 123) = true
      · simp only [hlb, ↓reduceIte, EStateM.bind, nextc]
        have hlt1 : s1.cur < s1.inp := hlt1_imp hd1_ok (fun h => by rw [h] at hlb; simp at hlb)
        have hn2 := fstr_step_nextc_sameLine hi1 hds1 hcr1 hd1_ok hlt1
        generalize hr2 : nextcS s1 = res2 at hn2 ⊢
        obtain ⟨pk1, s2⟩ := res2; dsimp only at hn2 ⊢
        obtain ⟨hi2, hds2, hcr2, hmd2, hmi2, hst2, hfl2, hsc2, hpk1_ne, _, hln2, hls2, hinp2, _, hcur2, hcol2, hd2, _⟩ := hn2
        have hm2 : ModesInv s2 := hm1.of_eq hmd2 hmi2
        simp only [EStateM.bind, backup_eq]
        rcases hd2 with hd2_ok | hd2_ov
        · have hpk1_ne' := hpk1_ne hd2_ok
          have hcur2' := hcur2 hd2_ok
          have hcol2' := hcol2 hd2_ok
          have hbk1 := fstr_backup_sameLine hi2 hds2 hd2_ok hpk1_ne' (by omega)
          obtain ⟨hb1_inv, hb1_ds, hb1_ok, hb1_src, hb1_md, hb1_mi, hb1_st, hb1_fl, hb1_sc,
                  hb1_ln, hb1_ls, hb1_inp, hb1_cur, hb1_col, hb1_lt⟩ := hbk1
          by_cases hne123 : (pk1 != 123) = true
          · simp only [hne123, ↓reduceIte, setExprStart, modify, modifyGet, MonadStateOf.modifyGet,
              EStateM.modifyGet, MonadState.modifyGet, backup_eq]
            let s3 := (backupState pk1 s2).setMode fun m => { m with lastExprStart := some (backupState pk1 s2).cur }
            have hi3 : TokInv s3 := hb1_inv.setMode _
            have hbk2 := fstr_backup_sameLine hi3 hb1_ds hb1_ok hsc_ne' (by
              change (backupState pk1 s2).lineStart < (backupState pk1 s2).cur; omega)
            obtain ⟨hb2_inv, hb2_ds, hb2_ok, hb2_src, hb2_md, hb2_mi, hb2_st, hb2_fl, hb2_sc,
                    hb2_ln, hb2_ls, hb2_inp, hb2_cur, hb2_col, hb2_lt⟩ := hbk2
            by_cases hnest : s.mode.curlyExprStart + 1 ≥ MAX_EXPR_NESTING
            · simp only [hnest, ↓reduceIte, EStateM.bind, errMsg, syntaxerror, emit0, modify, modifyGet,
                MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                throw, throwThe, MonadExceptOf.throw, EStateM.throw]
              exact emitOkP_errOnly s _ (Or.inr rfl)
            · simp only [hnest, ↓reduceIte, pure, EStateM.pure, EStateM.bind, backup_eq, modify, modifyGet,
                MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
              let sb := backupState sc s3
              let sf := (sb.setMode fun m => { m with curlyExprStart := m.curlyExprStart + 1 }).setMode
                fun m => { m with fstringMode := false }
              have hinv_f : TokInv sf := (hb2_inv.setMode _).setMode _
              have hmod_b : ModesInv sb := by
                have hm3 : ModesInv s3 := (hm2.of_eq hb1_md hb1_mi).setMode _ rfl rfl (fun hi0 => by
                  have : (backupState pk1 s2).modeIndex = s.modeIndex := hb1_mi.trans (hmi2.trans hmi1)
                  omega)
                exact hm3.of_eq hb2_md hb2_mi
              have hmod_b1 : ModesInv (sb.setMode fun m => { m with curlyExprStart := m.curlyExprStart + 1 }) :=
                hmod_b.setMode _ rfl rfl (fun hi0 => by
                  have : sb.modeIndex = s.modeIndex := hb2_mi.trans (hb1_mi.trans (hmi2.trans hmi1))
                  omega)
              have hmod_f : ModesInv sf := hmod_b1.setMode _ rfl rfl (fun _ => rfl)
              have hnf_f : sf.mode.fstringMode = false := by
                unfold sf TokState.mode TokState.setMode
                have hlen := hmod_b.1
                cases hm : sb.modes with
                | nil => rw [hm] at hlen; simp at hlen
                | cons a rest => rfl
              have hcr_f : NoCR sf.src := by
                rw [setMode_src, setMode_src, hb2_src, setMode_src, hb1_src]; exact hcr2
              have hpos_f : posLe s.lineno s.colOffset sf.lineno sf.colOffset := by
                have hln_f : sf.lineno = s.lineno := by
                  change sb.lineno = s.lineno
                  rw [hb2_ln]; change (backupState pk1 s2).lineno = s.lineno
                  rw [hb1_ln, hln2, hln1]
                have hcol_f : sf.colOffset = s.colOffset := by
                  change sb.colOffset = s.colOffset
                  rw [hb2_col]; change (backupState pk1 s2).colOffset - 1 = s.colOffset
                  rw [hb1_col, hcol2', hcol1']; omega
                rw [hln_f, hcol_f]; exact posLe_refl _ _
              have hnm := normalMode_spec fuel fuel none sf hinv_f hmod_f hb2_ds hcr_f hnf_f
              cases hn : normalMode fuel fuel none sf with
              | error r s' => rw [hn] at hnm; exact hnm.mono hpos_f
              | ok _ s' =>
                rw [hn] at hnm
                have hc := hafter s' (Or.inl hnm)
                simpa [bind, pure, EStateM.pure, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
                  MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
          · -- pk1 == '{' -> backup sc -> hafter!
            simp only [hne123, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, backup_eq]
            have hbk2 := fstr_backup_sameLine hb1_inv hb1_ds hb1_ok hsc_ne' (by omega)
            obtain ⟨hb2_inv, hb2_ds, hb2_ok, hb2_src, hb2_md, hb2_mi, hb2_st, hb2_fl, hb2_sc,
                    hb2_ln, hb2_ls, hb2_inp, hb2_cur, hb2_col, hb2_lt⟩ := hbk2
            have hc := hafter (backupState sc (backupState pk1 s2)) (Or.inr
              ⟨hb2_inv, (hm2.of_eq hb1_md hb1_mi).of_eq hb2_md hb2_mi,
               hb2_ds, by rw [hb2_src, hb1_src]; exact hcr2, hb2_ok,
               hb2_lt, by rw [hb2_ln, hb1_ln, hln2, hln1]; exact hln0,
               hb2_md.trans (hb1_md.trans (hmd2.trans hmd1)),
               hb2_mi.trans (hb1_mi.trans (hmi2.trans hmi1)),
               hb2_st.trans (hb1_st.trans (hst2.trans hst1)),
               hb2_fl.trans (hb1_fl.trans (hfl2.trans hfl1)),
               hb2_sc.trans (hb1_sc.trans (hsc2.trans hsc1)),
               by rw [hb2_ln, hb1_ln, hln2, hln1],
               by rw [hb2_col, hb1_col, hcol2', hcol1']; omega⟩)
            simpa [bind, pure, EStateM.pure, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
              MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
        · -- s2.done = E_COLUMNOVERFLOW -> Poisoned!
          have hp2 : Poisoned s2 := ⟨by rw [hd2_ov]; decide, by rw [hd2_ov]; decide, by rw [hd2_ov]; decide⟩
          have hp_bk : ∀ (x : Int) (t : TokState), Poisoned t → Poisoned (backupState x t) := by
            intro x t hpt
            have h1 : (backupState x t).done = t.done := by unfold backupState; split <;> rfl
            exact ⟨by rw [h1]; exact hpt.1, by rw [h1]; exact hpt.2.1, by rw [h1]; exact hpt.2.2⟩
          have hp_sm : ∀ (g : Mode → Mode) (t : TokState), Poisoned t → Poisoned (t.setMode g) := by
            intro g t hpt
            have h1 : (t.setMode g).done = t.done := by unfold TokState.setMode; cases t.modes <;> rfl
            exact ⟨by rw [h1]; exact hpt.1, by rw [h1]; exact hpt.2.1, by rw [h1]; exact hpt.2.2⟩
          by_cases hne123 : (pk1 != 123) = true
          · simp only [hne123, ↓reduceIte, EStateM.bind, setExprStart, modify, modifyGet, MonadStateOf.modifyGet,
              EStateM.modifyGet, MonadState.modifyGet, backup_eq]
            have hp3 := hp_bk sc _ (hp_sm (fun m => { m with lastExprStart := some (backupState pk1 s2).cur }) _ (hp_bk pk1 s2 hp2))
            by_cases hnest : s.mode.curlyExprStart + 1 ≥ MAX_EXPR_NESTING
            · simp only [hnest, ↓reduceIte, EStateM.bind, errMsg, syntaxerror, emit0, modify, modifyGet,
                MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                throw, throwThe, MonadExceptOf.throw, EStateM.throw]
              exact emitOkP_errOnly s _ (Or.inr rfl)
            · simp only [hnest, ↓reduceIte, pure, EStateM.pure, EStateM.bind, backup_eq, modify, modifyGet,
                MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
              have hcl := normalMode_closed doneClosed_poisoned fuel fuel none _
                (hp_sm (fun m => { m with fstringMode := false }) _
                  (hp_sm (fun m => { m with curlyExprStart := m.curlyExprStart + 1 }) _ hp3))
              cases hn : normalMode fuel fuel none _ with
              | error r s' => rw [hn] at hcl; exact closedErr_poisoned_toEmitOkP s hcl
              | ok _ s' =>
                rw [hn] at hcl
                have hc := hafter s' (Or.inl hcl)
                simpa [bind, pure, EStateM.pure, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
                  MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
          · simp only [hne123, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, backup_eq]
            have hc := hafter _ (Or.inl (hp_bk sc _ (hp_bk pk1 s2 hp2)))
            simpa [bind, pure, EStateM.pure, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
              MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
      · -- sc ≠ '{' -> backup sc -> hafter!
        simp only [hlb, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq]
        have hbk1 := fstr_backup_sameLine hi1 hds1 hd1_ok hsc_ne' (by omega)
        obtain ⟨hb1_inv, hb1_ds, hb1_ok, hb1_src, hb1_md, hb1_mi, hb1_st, hb1_fl, hb1_sc,
                hb1_ln, hb1_ls, hb1_inp, hb1_cur, hb1_col, hb1_lt⟩ := hbk1
        have hc := hafter (backupState sc s1) (Or.inr
          ⟨hb1_inv, hm1.of_eq hb1_md hb1_mi, hb1_ds,
           by rw [hb1_src]; exact hcr1, hb1_ok,
           hb1_lt, by rw [hb1_ln, hln1]; exact hln0,
           hb1_md.trans hmd1, hb1_mi.trans hmi1,
           hb1_st.trans hst1, hb1_fl.trans hfl1,
           hb1_sc.trans hsc1,
           by rw [hb1_ln, hln1],
           by rw [hb1_col, hcol1']; omega⟩)
        simpa [bind, pure, EStateM.pure, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
          MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
    · -- s1.done = E_COLUMNOVERFLOW -> Poisoned!
      have hp1 : Poisoned s1 := ⟨by rw [hd1_ov]; decide, by rw [hd1_ov]; decide, by rw [hd1_ov]; decide⟩
      have hp_bk : ∀ (x : Int) (t : TokState), Poisoned t → Poisoned (backupState x t) := by
        intro x t hpt
        have h1 : (backupState x t).done = t.done := by unfold backupState; split <;> rfl
        exact ⟨by rw [h1]; exact hpt.1, by rw [h1]; exact hpt.2.1, by rw [h1]; exact hpt.2.2⟩
      have hp_sm : ∀ (g : Mode → Mode) (t : TokState), Poisoned t → Poisoned (t.setMode g) := by
        intro g t hpt
        have h1 : (t.setMode g).done = t.done := by unfold TokState.setMode; cases t.modes <;> rfl
        exact ⟨by rw [h1]; exact hpt.1, by rw [h1]; exact hpt.2.1, by rw [h1]; exact hpt.2.2⟩
      by_cases hlb : (sc == 123) = true
      · simp only [hlb, ↓reduceIte, EStateM.bind, nextc, backup_eq]
        have hp2 : Poisoned (nextcS s1).2 := by
          unfold nextcS; split
          · unfold nextcFast; split; exact ⟨by dsimp only; decide, by dsimp only; decide, by dsimp only; decide⟩; exact hp1
          · have hne : (s1.done != E_OK) = true := bne_iff_ne.mpr hp1.1
            simp only [hne, ↓reduceIte]; exact hp1
        generalize hr2 : nextcS s1 = res2 at hp2 ⊢
        obtain ⟨pk1, s2⟩ := res2; dsimp only at hp2 ⊢
        by_cases hne123 : (pk1 != 123) = true
        · simp only [hne123, ↓reduceIte, EStateM.bind, setExprStart, modify, modifyGet, MonadStateOf.modifyGet,
            EStateM.modifyGet, MonadState.modifyGet, backup_eq]
          have hp3 := hp_bk sc _ (hp_sm (fun m => { m with lastExprStart := some (backupState pk1 s2).cur }) _ (hp_bk pk1 s2 hp2))
          by_cases hnest : s.mode.curlyExprStart + 1 ≥ MAX_EXPR_NESTING
          · simp only [hnest, ↓reduceIte, EStateM.bind, errMsg, syntaxerror, emit0, modify, modifyGet,
              MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
              throw, throwThe, MonadExceptOf.throw, EStateM.throw]
            exact emitOkP_errOnly s _ (Or.inr rfl)
          · simp only [hnest, ↓reduceIte, pure, EStateM.pure, EStateM.bind, backup_eq, modify, modifyGet,
              MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
            have hcl := normalMode_closed doneClosed_poisoned fuel fuel none _
              (hp_sm (fun m => { m with fstringMode := false }) _
                (hp_sm (fun m => { m with curlyExprStart := m.curlyExprStart + 1 }) _ hp3))
            cases hn : normalMode fuel fuel none _ with
            | error r s' => rw [hn] at hcl; exact closedErr_poisoned_toEmitOkP s hcl
            | ok _ s' =>
              rw [hn] at hcl
              have hc := hafter s' (Or.inl hcl)
              simpa [bind, pure, EStateM.pure, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
                MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
        · simp only [hne123, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, backup_eq]
          have hc := hafter _ (Or.inl (hp_bk sc _ (hp_bk pk1 s2 hp2)))
          simpa [bind, pure, EStateM.pure, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
            MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
      · simp only [hlb, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq]
        have hc := hafter _ (Or.inl (hp_bk sc s1 hp1))
        simpa [bind, pure, EStateM.pure, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
          MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
  · -- s.done = E_EOF -> nextc returns EOF -> atEnd returns false -> fstringMiddle emits ERRORTOKEN
    have hce : s.cur = s.inp := hds.2 hd_eof
    let s0 : TokState := { s with start := some s.cur, firstLineno := s.lineno, startingColOffset := s.colOffset }
    have hmd0 : ({ s with start := some s.cur, firstLineno := s.lineno, startingColOffset := s.colOffset } : TokState).mode = s.mode := rfl
    have hnc_eof : nextcS s0 = (EOF, s0) := by
      unfold nextcS
      have h1 : (s0.cur != s0.inp) = false := by change (s.cur != s.inp) = false; rw [hce]; simp
      have h2 : (s0.done != E_OK) = true := by change (s.done != E_OK) = true; rw [hd_eof]; decide
      simp [h1, h2]
    have hbk_eof : backupState EOF s0 = s0 := by unfold backupState; simp [EOF]
    obtain ⟨k, hk⟩ : ∃ k, s.mode.quoteSize = k + 1 := ⟨s.mode.quoteSize - 1, by omega⟩
    have hat_eof : fstringMode.atEnd s.mode s.mode.quoteSize s0 = .ok false s0 := by
      rw [hk]; unfold fstringMode.atEnd
      have hne : (EOF != (s.mode.quote : Int)) = true := bne_iff_ne.mpr (by unfold EOF; omega)
      simp only [bind, EStateM.bind, nextc, hnc_eof, hne, ↓reduceIte, backup_eq, hbk_eof, pure, EStateM.pure]
    dsimp only [s0] at hnc_eof hbk_eof hat_eof
    unfold fstringMode
    simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
      MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get, nextc, hmd0, hnc_eof,
      show (EOF == 123) = false by decide, Bool.false_eq_true, ↓reduceIte, backup_eq, hbk_eof,
      hat_eof, pure, EStateM.pure]
    let s0m : TokState := { s0 with multiLineStart := s0.lineStart }
    have hmd0m : s0m.mode = s.mode := rfl
    have hnc_eof2 : nextcS s0m = (EOF, s0m) := by
      unfold nextcS
      have h1 : (s0m.cur != s0m.inp) = false := by change (s.cur != s.inp) = false; rw [hce]; simp
      have h2 : (s0m.done != E_OK) = true := by change (s.done != E_OK) = true; rw [hd_eof]; decide
      simp [h1, h2]
    dsimp only [s0m, s0] at hmd0m hnc_eof2
    cases fuel with
    | zero => exact emitOkP_errOnly s _ (Or.inl rfl)
    | succ f =>
      unfold fstringMiddle
      simp only [bind, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get, hmd0m]
      have h0q : (0 == s.mode.quoteSize) = false := by rw [hk]; simp
      simp only [h0q, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, nextc, hnc_eof2]
      have hne_err : (s.done == E_ERROR || s.done == E_DECODE) = false := by rw [hd_eof]; decide
      simp only [hne_err, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
        get, getThe, MonadStateOf.get, EStateM.get, beq_self_eq_true, Bool.true_or]
      by_cases hde : s.decodingErred = true
      · simp only [hde, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        exact emitOkP_errOnly s _ (Or.inr rfl)
      · have hne10 : (EOF == 10) = false := by decide
        simp only [hde, hne10, Bool.and_false, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure,
          EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
        by_cases hq3 : (s.mode.quoteSize == 3) = true
        · simp only [hq3, ↓reduceIte, syntaxerror, emit0, errTok, pure, EStateM.pure, EStateM.bind,
            modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
            throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          have hne10' : (EOF != 10) = true := by decide
          simp only [hne10', ↓reduceIte, EStateM.bind, EStateM.modifyGet, EStateM.throw]
          exact emitOkP_errOnly s _ (Or.inr rfl)
        · simp only [hq3, Bool.false_eq_true, ↓reduceIte, errMsg, syntaxerror, emit0, EStateM.bind,
            modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
            throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact emitOkP_errOnly s _ (Or.inr rfl)

/-! ### `tokenizerGet` and parser token-stream invariant -/

theorem tokenizerGet_noCR {s : TokState} (hcr : NoCR s.src) :
    NoCR (tokenizerGet s).1.src := by
  rw [tokenizerGet_src]; exact hcr

private theorem nextcS_at_eof {s : TokState} (hd : s.done = E_EOF) (hce : s.cur = s.inp) :
    nextcS s = (EOF, s) := by
  unfold nextcS
  have h1 : (s.cur != s.inp) = false := by rw [hce]; simp
  have h2 : (s.done != E_OK) = true := by rw [hd]; decide
  simp [h1, h2]

private theorem backupState_eof (s : TokState) : backupState EOF s = s := by
  unfold backupState; simp [EOF]

private theorem skipWhile_ws_eof :
    ∀ f (s : TokState), s.done = E_EOF → s.cur = s.inp →
      match skipWhile (fun c => c == ch! ' ' || c == ch! '\t' || c == 12) f s with
      | .ok c s' => c = EOF ∧ s' = s
      | .error r _ => r.fuelOut = true
  | 0, _, _, _ => rfl
  | f + 1, s, hd, hce => by
    unfold skipWhile
    simp only [bind, EStateM.bind, nextc, nextcS_at_eof hd hce, pure, EStateM.pure]
    have hcond : (EOF == ch! ' ' || EOF == ch! '\t' || EOF == 12) = false := by decide
    simp only [hcond, Bool.false_eq_true, ↓reduceIte]
    exact ⟨rfl, rfl⟩

private theorem popIndents_eof (col : Nat) :
    ∀ f (s : TokState), s.done = E_EOF → s.cur = s.inp →
      match popIndents col f s with
      | .ok _ s' => s'.done = E_EOF ∧ s'.cur = s'.inp
      | .error _ _ => False
  | 0, s, hd, hce => ⟨hd, hce⟩
  | f + 1, s, hd, hce => by
    unfold popIndents
    by_cases h : (s.indent > 0 && col < s.indstack.headD 0) = true
    · simp only [h, ↓reduceIte]; exact popIndents_eof col f _ hd hce
    · simp only [h, Bool.false_eq_true, ↓reduceIte]; exact ⟨hd, hce⟩

private theorem indentStack_eof (col altcol : Nat) {s : TokState}
    (hd : s.done = E_EOF) (hce : s.cur = s.inp) :
    match indentStack col altcol s with
    | .ok _ s' => s'.done = E_EOF ∧ s'.cur = s'.inp
    | .error r _ => r.fuelOut = true ∨ r.type = TokKind.ERRORTOKEN.num := by
  unfold indentStack
  by_cases h1 : (col == s.indstack.headD 0) = true
  · simp only [h1, ↓reduceIte]
    by_cases h2 : (altcol != s.altindstack.headD 0) = true
    · simp only [h2, ↓reduceIte, tabError, indenterror, emit0, bind, EStateM.bind, modify, modifyGet,
        MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, pure, EStateM.pure,
        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      exact Or.inr trivial
    · simp only [h2, Bool.false_eq_true, ↓reduceIte]; exact ⟨hd, hce⟩
  · simp only [h1, Bool.false_eq_true, ↓reduceIte]
    by_cases h2 : col > s.indstack.headD 0
    · simp only [h2, ↓reduceIte, pushIndent]
      by_cases h3 : s.indent + 1 ≥ MAXINDENT
      · simp only [h3, ↓reduceIte, tooDeep, errTok, emit0, bind, EStateM.bind, modify, modifyGet,
          MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
          throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        exact Or.inr trivial
      · simp only [h3, ↓reduceIte]
        by_cases h4 : altcol ≤ s.altindstack.headD 0
        · simp only [h4, ↓reduceIte, tabError, indenterror, emit0, bind, EStateM.bind, modify, modifyGet,
            MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, pure, EStateM.pure,
            throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact Or.inr trivial
        · simp only [h4, ↓reduceIte]; exact ⟨hd, hce⟩
    · simp only [h2, ↓reduceIte, dedentTo, bind, EStateM.bind]
      have hpop := popIndents_eof col (s.indent + 1) s hd hce
      cases hp : popIndents col (s.indent + 1) s with
      | error r s1 => rw [hp] at hpop; exact False.elim hpop
      | ok _ s1 =>
        rw [hp] at hpop; dsimp only
        simp only [get, getThe, MonadStateOf.get, EStateM.get]
        by_cases h3 : (col != s1.indstack.headD 0) = true
        · simp only [h3, ↓reduceIte, bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
            EStateM.modifyGet, MonadState.modifyGet, errTok, emit0, throw, throwThe,
            MonadExceptOf.throw, EStateM.throw]
          exact Or.inr trivial
        · simp only [h3, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
          by_cases h4 : (altcol != s1.altindstack.headD 0) = true
          · simp only [h4, ↓reduceIte, tabError, indenterror, emit0, bind, EStateM.bind, modify, modifyGet,
              MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, pure, EStateM.pure,
              throw, throwThe, MonadExceptOf.throw, EStateM.throw]
            exact Or.inr trivial
          · simp only [h4, Bool.false_eq_true, ↓reduceIte]; exact hpop

private theorem indentation_eof (fuel : Nat) {s : TokState}
    (hd : s.done = E_EOF) (hce : s.cur = s.inp) :
    match indentation fuel s with
    | .ok _ s' => s'.done = E_EOF ∧ s'.cur = s'.inp
    | .error r _ => r.fuelOut = true ∨ r.type = TokKind.ERRORTOKEN.num := by
  unfold indentation
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get, pure, EStateM.pure]
  let s1 : TokState := { s with atbol := false }
  have hd1 : s1.done = E_EOF := hd
  have hce1 : s1.cur = s1.inp := hce
  have hnc1 : nextcS s1 = (EOF, s1) := nextcS_at_eof hd1 hce1
  dsimp only [s1] at hnc1
  cases fuel with
  | zero => exact Or.inl rfl
  | succ f =>
    unfold indentation.scan
    simp only [bind, EStateM.bind, nextc, hnc1, get, getThe, MonadStateOf.get,
      EStateM.get, pure, EStateM.pure]
    have hsp : (EOF == ch! ' ') = false := by decide
    have htb : (EOF == ch! '\t') = false := by decide
    have hff : (EOF == 12) = false := by decide
    have hbs : (EOF == ch! '\\') = false := by decide
    simp only [hsp, htb, hff, hbs, Bool.false_eq_true, ↓reduceIte, beq_self_eq_true, Bool.true_and,
      EStateM.bind, EStateM.get]
    by_cases herr : s.err.isSome = true
    · simp only [herr, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      exact Or.inr trivial
    · simp only [herr, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, backup_eq, backupState_eof]
      have hne : (EOF == ch! '#' || EOF == ch! '\n' || EOF == ch! '\r') = false := by decide
      simp only [hne, Bool.false_eq_true, ↓reduceIte, Bool.not_false, Bool.true_and]
      by_cases hlv : (s.level == 0) = true
      · simp only [hlv, ↓reduceIte, bne_self_eq_false, Bool.false_eq_true]
        have his := indentStack_eof 0 0 (s := s1) hd1 hce1
        cases hi : indentStack 0 0 s1 with
        | error r s2 =>
          rw [hi] at his; dsimp only [s1] at hi
          simp only [EStateM.bind, hi]; exact his
        | ok _ s2 =>
          rw [hi] at his; dsimp only [s1] at hi
          simp only [EStateM.bind, hi, EStateM.pure]; exact his
      · simp only [hlv, Bool.false_eq_true, ↓reduceIte]; exact ⟨hd1, hce1⟩

private theorem againPass_eof (fuel : Nat) (bl : Bool) {s : TokState}
    (hd : s.done = E_EOF) (hce : s.cur = s.inp) :
    match againPass fuel bl s with
    | .ok _ _ => False
    | .error r s' => r.fuelOut = true ∨ r.type = TokKind.ERRORTOKEN.num ∨ s'.done = E_EOF := by
  unfold againPass
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get, pure, EStateM.pure]
  let s1 : TokState := { s with start := none }
  have hsw := skipWhile_ws_eof fuel s1 hd hce
  cases h : skipWhile (fun c => c == ch! ' ' || c == ch! '\t' || c == 12) fuel s1 with
  | error r s2 => rw [h] at hsw; exact Or.inl hsw
  | ok c s2 =>
    rw [h] at hsw; obtain ⟨rfl, rfl⟩ := hsw
    dsimp only [s1] at *
    have hhash : (EOF == ch! '#') = false := by decide
    have histop : (s.done == E_INTERACT_STOP) = false := by rw [hd]; decide
    simp only [hhash, histop, Bool.false_eq_true, ↓reduceIte, beq_self_eq_true, pure, EStateM.pure,
      EStateM.bind, EStateM.modifyGet, EStateM.get, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
    by_cases hlv : (s.level != 0) = true
    · simp only [hlv, ↓reduceIte]; exact Or.inr (Or.inl rfl)
    · simp only [hlv, Bool.false_eq_true, ↓reduceIte]; exact Or.inr (Or.inr hd)

private theorem normalMode_eof (fuel : Nat) :
    ∀ f (st : Option Bool) (s : TokState), s.done = E_EOF → s.cur = s.inp →
      match normalMode fuel f st s with
      | .ok _ _ => False
      | .error r s' => r.fuelOut = true ∨ r.type = TokKind.ERRORTOKEN.num ∨ s'.done = E_EOF
  | 0, _, _, _, _ => Or.inl rfl
  | f + 1, none, s, hd, hce => by
    unfold normalMode
    simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
      MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get, pure, EStateM.pure]
    let s0 : TokState := { s with start := none, startingColOffset := -1 }
    have hcont : ∀ (bl : Bool) (s1 : TokState), s1.done = E_EOF → s1.cur = s1.inp →
        match (((
          EStateM.bind (EStateM.modifyGet fun s => ((), { s with start := some s.cur, startingColOffset := s.colOffset })) fun _ =>
          EStateM.bind EStateM.get fun s =>
          let tail : M Unit := EStateM.bind nextc fun c => EStateM.bind (backup c) fun _ => normalMode fuel f (some bl)
          if (s.pendin != 0) = true then
            if s.pendin < 0 then
              EStateM.bind (EStateM.modifyGet fun s => ((), { s with pendin := s.pendin + 1 })) fun _ =>
              if s.extraTokens = true then
                EStateM.bind (emit TokKind.DEDENT.num s.cur s.cur : M Unit) fun _ =>
                EStateM.bind (emit0 TokKind.DEDENT.num : M Unit) fun _ => tail
              else EStateM.bind (emit0 TokKind.DEDENT.num : M Unit) fun _ => tail
            else
              EStateM.bind (EStateM.modifyGet fun s => ((), { s with pendin := s.pendin - 1 })) fun _ =>
              if s.extraTokens = true then
                EStateM.bind (emit TokKind.INDENT.num s.buf s.cur : M Unit) fun _ =>
                EStateM.bind (emit0 TokKind.INDENT.num : M Unit) fun _ => tail
              else EStateM.bind (emit0 TokKind.INDENT.num : M Unit) fun _ => tail
          else tail) : M Unit) s1) with
        | .ok _ _ => False
        | .error r s' => r.fuelOut = true ∨ r.type = TokKind.ERRORTOKEN.num ∨ s'.done = E_EOF := by
      intro bl s1 hd1 hce1
      simp only [EStateM.bind, EStateM.modifyGet, EStateM.get]
      by_cases hp : (s1.pendin != 0) = true
      · simp only [hp, ↓reduceIte]
        by_cases hlt : s1.pendin < 0
        · simp only [hlt, ↓reduceIte]
          by_cases hex : s1.extraTokens = true <;>
            simp only [hex, ↓reduceIte, Bool.false_eq_true, emit, emit0, pure, EStateM.pure,
              EStateM.bind, throw, throwThe, MonadExceptOf.throw, EStateM.throw] <;>
            exact Or.inr (Or.inr hd1)
        · simp only [hlt, ↓reduceIte]
          by_cases hex : s1.extraTokens = true <;>
            simp only [hex, ↓reduceIte, Bool.false_eq_true, emit, emit0, pure, EStateM.pure,
              EStateM.bind, throw, throwThe, MonadExceptOf.throw, EStateM.throw] <;>
            exact Or.inr (Or.inr hd1)
      · simp only [hp, Bool.false_eq_true, ↓reduceIte]
        let s2 : TokState := { s1 with start := some s1.cur, startingColOffset := s1.colOffset }
        have hnc2 : nextcS s2 = (EOF, s2) := nextcS_at_eof hd1 hce1
        dsimp only [s2] at hnc2
        simp only [EStateM.bind, nextc, hnc2, backup_eq, backupState_eof]
        exact normalMode_eof fuel f (some bl) s2 hd1 hce1
    by_cases hat : s.atbol = true
    · rw [if_pos hat]
      have hind := indentation_eof fuel (s := s0) hd hce
      cases h : indentation fuel s0 with
      | error r s1 =>
        rw [h] at hind; dsimp only [s0] at h
        simp only [EStateM.bind, h]
        rcases hind with hf | he
        · exact Or.inl hf
        · exact Or.inr (Or.inl he)
      | ok bl s1 =>
        rw [h] at hind; dsimp only [s0] at h
        have hc := hcont bl s1 hind.1 hind.2
        simpa [EStateM.bind, h, pure, EStateM.pure, modify, modifyGet, MonadStateOf.modifyGet,
          MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
    · rw [if_neg hat]
      simp only [pure, EStateM.pure, EStateM.bind]
      have hc := hcont false s0 hd hce
      simpa [EStateM.bind, pure, EStateM.pure, modify, modifyGet, MonadStateOf.modifyGet,
        MonadState.modifyGet, get, getThe, MonadStateOf.get] using hc
  | f + 1, some bl, s, hd, hce => by
    unfold normalMode
    simp only [bind, EStateM.bind]
    have hap := againPass_eof fuel bl hd hce
    cases h : againPass fuel bl s with
    | error r s' => rw [h] at hap; exact hap
    | ok _ _ => rw [h] at hap; exact False.elim hap

private theorem fstringMode_eof_err (fuel : Nat) {s : TokState}
    (hd : s.done = E_EOF) (hce : s.cur = s.inp) (hqs : 0 < s.mode.quoteSize) :
    match fstringMode fuel s with
    | .ok _ _ => False
    | .error r _ => r.fuelOut = true ∨ r.type = TokKind.ERRORTOKEN.num := by
  let s0 : TokState := { s with start := some s.cur, firstLineno := s.lineno, startingColOffset := s.colOffset }
  have hmd0 : ({ s with start := some s.cur, firstLineno := s.lineno, startingColOffset := s.colOffset } : TokState).mode = s.mode := rfl
  have hnc_eof : nextcS s0 = (EOF, s0) := nextcS_at_eof hd hce
  have hbk_eof : backupState EOF s0 = s0 := backupState_eof s0
  obtain ⟨k, hk⟩ : ∃ k, s.mode.quoteSize = k + 1 := ⟨s.mode.quoteSize - 1, by omega⟩
  have hat_eof : fstringMode.atEnd s.mode s.mode.quoteSize s0 = .ok false s0 := by
    rw [hk]; unfold fstringMode.atEnd
    have hne : (EOF != (s.mode.quote : Int)) = true := bne_iff_ne.mpr (by unfold EOF; omega)
    simp only [bind, EStateM.bind, nextc, hnc_eof, hne, ↓reduceIte, backup_eq, hbk_eof, pure, EStateM.pure]
  dsimp only [s0] at hnc_eof hbk_eof hat_eof
  unfold fstringMode
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get, pure, EStateM.pure,
    nextc, hmd0, hnc_eof, show (EOF == 123) = false by decide, Bool.false_eq_true, ↓reduceIte,
    backup_eq, hbk_eof, hat_eof]
  let s0m : TokState := { s0 with multiLineStart := s0.lineStart }
  have hmd0m : s0m.mode = s.mode := rfl
  have hnc_eof2 : nextcS s0m = (EOF, s0m) := nextcS_at_eof hd hce
  dsimp only [s0m, s0] at hmd0m hnc_eof2
  cases fuel with
  | zero => exact Or.inl rfl
  | succ f =>
    unfold fstringMiddle
    simp only [bind, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get, hmd0m]
    have h0q : (0 == s.mode.quoteSize) = false := by rw [hk]; simp
    simp only [h0q, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, nextc, hnc_eof2]
    have hne_err : (s.done == E_ERROR || s.done == E_DECODE) = false := by rw [hd]; decide
    simp only [hne_err, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
      get, getThe, MonadStateOf.get, EStateM.get, beq_self_eq_true, Bool.true_or]
    by_cases hde : s.decodingErred = true
    · simp only [hde, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      exact Or.inr trivial
    · have hne10 : (EOF == 10) = false := by decide
      simp only [hde, hne10, Bool.and_false, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure,
        EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
      by_cases hq3 : (s.mode.quoteSize == 3) = true
      · simp only [hq3, ↓reduceIte, syntaxerror, emit0, errTok, pure, EStateM.pure, EStateM.bind,
          modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
          throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        have hne10' : (EOF != 10) = true := by decide
        simp only [hne10', ↓reduceIte, EStateM.bind, EStateM.modifyGet, EStateM.throw]
        exact Or.inr rfl
      · simp only [hq3, Bool.false_eq_true, ↓reduceIte, errMsg, syntaxerror, emit0, EStateM.bind,
          modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
          throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        exact Or.inr rfl

theorem tokenizerGet_eof_stay {s : TokState} (hc : Clean s) (hd : s.done = E_EOF) :
    let (s', ty, _) := tokenizerGet s
    ty = TokKind.ERRORTOKEN.num ∨ s'.done = E_EOF := by
  have hce : s.cur = s.inp := hc.1.2.2.1.2 hd
  unfold tokenizerGet; dsimp only
  let s0 : TokState := { s with metadata := none }
  have hbody :
      match (if s0.mode.fstringMode then fstringMode (s0.src.size + 16)
             else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0 with
      | .ok _ _ => False
      | .error r s' => r.fuelOut = true ∨ r.type = TokKind.ERRORTOKEN.num ∨ s'.done = E_EOF := by
    by_cases hfm : s0.mode.fstringMode = true
    · simp only [hfm, ↓reduceIte]
      have hqs := (hc.1.2.1.head_fstr hfm).2.1
      have hf := fstringMode_eof_err (s0.src.size + 16) (s := s0) hd hce hqs
      cases h : fstringMode (s0.src.size + 16) s0 with
      | ok _ _ => rw [h] at hf; exact hf
      | error r s' =>
        rw [h] at hf
        rcases hf with h1 | h2
        · exact Or.inl h1
        · exact Or.inr (Or.inl h2)
    · simp only [hfm, Bool.false_eq_true, ↓reduceIte]
      exact normalMode_eof (s0.src.size + 16) (s0.src.size + 16) none s0 hd hce
  cases hb : (if s0.mode.fstringMode then fstringMode (s0.src.size + 16)
              else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0 with
  | ok _ _ => rw [hb] at hbody; exact False.elim hbody
  | error r s1 =>
    rw [hb] at hbody
    by_cases hf : r.fuelOut = true
    · simp only [hf, ↓reduceIte]; exact Or.inl trivial
    · simp only [hf, Bool.false_eq_true, ↓reduceIte]
      by_cases hde : s1.decodingErred = true
      · simp only [hde, ↓reduceIte]; exact Or.inl trivial
      · simp only [hde, Bool.false_eq_true, ↓reduceIte]
        rcases hbody with hf' | herr | heof
        · exact absurd hf' hf
        · exact Or.inl herr
        · exact Or.inr heof

theorem tokenizerGet_spec {s : TokState} (hc : Clean s) (hcr : NoCR s.src) (hnd : NoDecode s.done s.decodingErred) :
    let (s', ty, lt) := tokenizerGet s
    ty = TokKind.ERRORTOKEN.num ∨
    (Poisoned s' ∧ ty ≠ TokKind.ENDMARKER.num) ∨
    (Clean s' ∧
      posLe s.lineno s.colOffset s'.lineno s'.colOffset ∧
      (ty = TokKind.ENDMARKER.num → s'.done = E_EOF) ∧
      (isNonWs ty = true →
        LocValid (lexTokLoc lt) ∧
        posLe s.lineno s.colOffset lt.lineno lt.colOffset ∧
        lt.endLineno = s'.lineno ∧ lt.endColOffset = s'.colOffset ∧
        (isStrictWidth ty = true →
          posLt lt.lineno lt.colOffset lt.endLineno lt.endColOffset))) := by
  have hnd_out := tokenizerGet_noDecode hnd
  unfold tokenizerGet at hnd_out ⊢
  dsimp only at hnd_out ⊢
  let s0 : TokState := { s with metadata := none }
  have hc0 : Clean s0 := by
    obtain ⟨⟨hinv, hmod, hds, hfb⟩, hok⟩ := hc
    exact ⟨⟨⟨hinv.endsNL, hinv.noExtra, hinv.noTypeComments, hinv.noReadline, hinv.noPrompt,
      hinv.linenoNN, hinv.ok⟩, hmod, hds, hfb⟩, hok⟩
  have hbody : match (if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0 with
      | .error r s' => EmitOkP s0 r s'
      | .ok _ s' => Poisoned s' := by
    by_cases hfm : s0.mode.fstringMode = true
    · simp only [hfm, ↓reduceIte]
      exact fstringMode_spec (s0.src.size + 16) hc0 hcr hfm
    · simp only [hfm, Bool.false_eq_true, ↓reduceIte]
      have hnf : s0.mode.fstringMode = false := by cases h : s0.mode.fstringMode <;> simp_all
      exact normalMode_spec (s0.src.size + 16) (s0.src.size + 16) none s0 hc0.1.1 hc0.1.2.1 hc0.1.2.2.1 hcr hnf
  cases hb : (if s0.mode.fstringMode then fstringMode (s0.src.size + 16) else normalMode (s0.src.size + 16) (s0.src.size + 16) none) s0 with
  | ok _ s1 =>
    simp only [↓reduceIte]
    exact Or.inl trivial
  | error r s1 =>
    rw [hb] at hbody hnd_out
    by_cases hfo : r.fuelOut = true
    · simp only [hfo, ↓reduceIte]; exact Or.inl trivial
    · simp only [hfo, Bool.false_eq_true, ↓reduceIte] at hnd_out ⊢
      by_cases hde : s1.decodingErred = true
      · simp only [hde, ↓reduceIte]; exact Or.inl trivial
      · simp only [hde, Bool.false_eq_true, ↓reduceIte]
        by_cases herr : r.type = TokKind.ERRORTOKEN.num
        · exact Or.inl herr
        · have hfo' : r.fuelOut = false := by cases h : r.fuelOut <;> simp_all
          have hde' : s1.decodingErred = false := by cases h : s1.decodingErred <;> simp_all
          rcases hbody hfo' herr hde' with hp | ⟨hc1, hle, _, hend, hnw⟩
          · exact Or.inr (Or.inl hp)
          · exact Or.inr (Or.inr ⟨hc1, hle, hend, hnw⟩)

theorem keywordOrName_isNonWs (bs : List Nat) : isNonWs (keywordOrName bs) = true := by
  unfold keywordOrName
  cases h : keywords.find? (fun k => k.1 == bs) with
  | none => decide
  | some p =>
    have hmem := List.mem_of_find?_eq_some h
    have hall : ∀ x ∈ keywords, isNonWs x.2 = true := by decide
    exact hall p hmem

theorem keywordOrName_isStrictWidth (bs : List Nat) : isStrictWidth (keywordOrName bs) = true := by
  unfold keywordOrName
  cases h : keywords.find? (fun k => k.1 == bs) with
  | none => decide
  | some p =>
    have hmem := List.mem_of_find?_eq_some h
    have hall : ∀ x ∈ keywords, isStrictWidth x.2 = true := by decide
    exact hall p hmem

theorem keywordOrName_ne_end (bs : List Nat) : keywordOrName bs ≠ TokKind.ENDMARKER.num := by
  have h := keywordOrName_isNonWs bs
  intro he; rw [he] at h; revert h; decide

/-- Position invariant over the accumulated token array `toks` up to tokenizer state `s`. -/
def ToksOk (toks : Array Token) (s : TokState) : Prop :=
  (∀ i < toks.size, isNonWs (toks.getD i default).type = true →
    let t := toks.getD i default
    LocValid (tokLoc t) ∧
    posLe t.endLineno t.endColOffset s.lineno s.colOffset ∧
    (isStrictWidth t.type = true → posLt t.lineno t.colOffset t.endLineno t.endColOffset)) ∧
  (∀ i j, i < j → j < toks.size →
    isNonWs (toks.getD i default).type = true →
    isNonWs (toks.getD j default).type = true →
    posLe (toks.getD i default).endLineno (toks.getD i default).endColOffset
          (toks.getD j default).lineno (toks.getD j default).colOffset) ∧
  (∀ i < toks.size, (toks.getD i default).type = TokKind.ENDMARKER.num → s.done = E_EOF)

/-- Global parser token-stream invariant preserved across the entire parse of `.file`. -/
def TokStreamInv (p : PS) : Prop :=
  p.tokens.size = p.memo.size ∧
  p.mark ≤ p.tokens.size ∧
  p.startRule = .file ∧
  NoCR p.tok.src ∧
  NoDecode p.tok.done p.tok.decodingErred ∧
  (p.tok.err.isSome ∨
   (Clean p.tok ∧ ToksOk p.tokens p.tok) ∨
   (Poisoned p.tok ∧ ∀ i < p.tokens.size, (p.tokenAt i).type ≠ TokKind.ENDMARKER.num))

theorem fromUtf8_tokStreamInv (cfg : Cfg) (src : List Nat) :
    TokStreamInv { tok := fromUtf8 src true false, startRule := .file, cfg } := by
  dsimp only [TokStreamInv, fromUtf8, NoDecode, Clean, TokBoundary, ModesInv, DoneSafe, TokState.mode]
  refine ⟨rfl, Nat.le_refl 0, rfl, translateNewlines_noCR src, ⟨rfl, by decide⟩, Or.inr (Or.inl ⟨?_, ?_⟩)⟩
  · refine ⟨⟨⟨translateNewlines_endsNL src, rfl, rfl, rfl, rfl, Int.le_refl 0,
      fun _ => ⟨Nat.le_refl 0, Nat.zero_le _, Nat.le_refl 0, by change (-1 : Int) ≤ 2147483647; decide,
        fun h => by change 0 > 0 at h; omega, Or.inl ⟨rfl, rfl, rfl, rfl, rfl⟩⟩⟩,
      ⟨by decide, fun _ h => by simp at h, fun _ h => by simp at h, fun _ => rfl⟩,
      ⟨by decide, fun h => by revert h; decide⟩,
      fun hf => by revert hf; decide⟩, Or.inl rfl⟩
  · exact ⟨fun i hi => by simp at hi, fun i j _ hj => by simp at hj, fun i hi => by simp at hi⟩

theorem tokStreamInv_clean_of_endmarker {p : PS} (hinv : TokStreamInv p)
    (hnoerr : p.tok.err = none)
    (hend : ∃ i < p.tokens.size, (p.tokenAt i).type = TokKind.ENDMARKER.num) :
    Clean p.tok ∧ ToksOk p.tokens p.tok := by
  rcases hinv.2.2.2.2.2 with herr | hcl | ⟨_, hne⟩
  · rw [hnoerr] at herr; simp at herr
  · exact hcl
  · obtain ⟨i, hi, heq⟩ := hend
    exact absurd heq (hne i hi)

theorem lastNonWhitespaceToken_spec {p : PS} {i : Nat}
    (hlt : i < p.mark) (hnw : isNonWs (p.tokenAt i).type = true) :
    ∃ j, i ≤ j ∧ j < p.mark ∧ lastNonWhitespaceToken p = p.tokenAt j ∧
      isNonWs (p.tokenAt j).type = true := by
  unfold lastNonWhitespaceToken
  suffices ∀ m (acc : Token), i < m →
      ∃ j, i ≤ j ∧ j < m ∧ lastNonWhitespaceToken.go p m acc = p.tokenAt j ∧
        isNonWs (p.tokenAt j).type = true from
    this p.mark default hlt
  intro m
  induction m with
  | zero => intro _ h; omega
  | succ m ih =>
    intro acc hlt'
    unfold lastNonWhitespaceToken.go
    dsimp only
    by_cases h : isNonWs (p.tokenAt m).type = true
    · have hcond : ((p.tokenAt m).type != TokKind.ENDMARKER.num &&
          ((p.tokenAt m).type < TokKind.NEWLINE.num || (p.tokenAt m).type > TokKind.DEDENT.num)) = true := h
      simp only [hcond, ↓reduceIte]
      exact ⟨m, by omega, Nat.lt_succ_self m, rfl, h⟩
    · have hcond : ((p.tokenAt m).type != TokKind.ENDMARKER.num &&
          ((p.tokenAt m).type < TokKind.NEWLINE.num || (p.tokenAt m).type > TokKind.DEDENT.num)) = false := by
        unfold isNonWs at h; cases h' : ((p.tokenAt m).type != TokKind.ENDMARKER.num &&
          ((p.tokenAt m).type < TokKind.NEWLINE.num || (p.tokenAt m).type > TokKind.DEDENT.num)) with
        | false => rfl
        | true => exact absurd h' h
      simp only [hcond, Bool.false_eq_true, ↓reduceIte]
      have him : i < m := by
        by_cases hltm : i < m
        · exact hltm
        · have heq : i = m := by omega
          subst heq
          exact absurd hnw h
      obtain ⟨j, hij, hjm, heq, hjnw⟩ := ih (p.tokenAt m) him
      exact ⟨j, hij, by omega, heq, hjnw⟩

private theorem array_getD_push_lt {α : Type} [Inhabited α] (a : Array α) (x : α) {i : Nat} (h : i < a.size) :
    (a.push x).getD i default = a.getD i default := by
  simp [Array.getD, h, Nat.lt_succ_of_lt h, Array.getElem_push_lt]

private theorem array_getD_push_eq {α : Type} [Inhabited α] (a : Array α) (x : α) :
    (a.push x).getD a.size default = x := by
  simp [Array.getD, Array.getElem_push_eq]

private theorem toksOk_push {toks : Array Token} {s s' : TokState} {t : Token}
    (h : ToksOk toks s) (hle : posLe s.lineno s.colOffset s'.lineno s'.colOffset)
    (heof_stay : s.done = E_EOF → s'.done = E_EOF)
    (ht_end : t.type = TokKind.ENDMARKER.num → s'.done = E_EOF)
    (ht : isNonWs t.type = true →
      LocValid (tokLoc t) ∧
      posLe s.lineno s.colOffset t.lineno t.colOffset ∧
      t.endLineno = s'.lineno ∧ t.endColOffset = s'.colOffset ∧
      (isStrictWidth t.type = true → posLt t.lineno t.colOffset t.endLineno t.endColOffset)) :
    ToksOk (toks.push t) s' := by
  refine ⟨?_, ?_, ?_⟩
  · intro i hi hnw
    simp only [Array.size_push] at hi
    by_cases hlt : i < toks.size
    · rw [array_getD_push_lt toks t hlt] at hnw ⊢
      obtain ⟨h1, h2, h3⟩ := h.1 i hlt hnw
      exact ⟨h1, posLe_trans h2 hle, h3⟩
    · have heq : i = toks.size := by omega
      subst heq
      rw [array_getD_push_eq] at hnw ⊢
      obtain ⟨h1, _, hel, hec, h3⟩ := ht hnw
      exact ⟨h1, by rw [hel, hec]; exact posLe_refl _ _, h3⟩
  · intro i j hij hj hnwi hnwj
    simp only [Array.size_push] at hj
    by_cases hjlt : j < toks.size
    · have hilt : i < toks.size := by omega
      rw [array_getD_push_lt toks t hilt] at hnwi ⊢
      rw [array_getD_push_lt toks t hjlt] at hnwj ⊢
      exact h.2.1 i j hij hjlt hnwi hnwj
    · have hjeq : j = toks.size := by omega
      subst hjeq
      have hilt : i < toks.size := by omega
      rw [array_getD_push_lt toks t hilt] at hnwi ⊢
      rw [array_getD_push_eq] at hnwj ⊢
      obtain ⟨_, h2i, _⟩ := h.1 i hilt hnwi
      obtain ⟨_, h2j, _, _, _⟩ := ht hnwj
      exact posLe_trans h2i h2j
  · intro i hi hend
    simp only [Array.size_push] at hi
    by_cases hlt : i < toks.size
    · rw [array_getD_push_lt toks t hlt] at hend
      exact heof_stay (h.2.2 i hlt hend)
    · have heq : i = toks.size := by omega
      subst heq
      rw [array_getD_push_eq] at hend
      exact ht_end hend

private theorem raiseKnownLocation_facts (cls : String) (l c el ec : Int) (msg : String) (p : PS) :
    let p' := (raiseKnownLocation cls l c el ec msg p).2
    p'.tok.err.isSome = true ∧
    p'.tokens = p.tokens ∧
    p'.memo = p.memo ∧
    p'.mark = p.mark ∧
    p'.startRule = p.startRule ∧
    p'.callInvalidRules = p.callInvalidRules ∧
    p'.tok.src = p.tok.src ∧
    p'.tok.done = p.tok.done ∧
    p'.tok.decodingErred = p.tok.decodingErred := by
  unfold raiseKnownLocation
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get, pure, StateT.pure,
    set, StateT.set, setErr, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet]
  split
  · rename_i h; exact ⟨(Bool.and_eq_true_iff.mp h).2, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem raiseError0_facts (cls msg : String) (p : PS) :
    let p' := (raiseError0 cls msg p).2
    p'.tok.err.isSome = true ∧
    p'.tokens = p.tokens ∧
    p'.memo = p.memo ∧
    p'.mark = p.mark ∧
    p'.startRule = p.startRule ∧
    p'.callInvalidRules = p.callInvalidRules ∧
    p'.tok.src = p.tok.src ∧
    p'.tok.done = p.tok.done ∧
    p'.tok.decodingErred = p.tok.decodingErred := by
  unfold raiseError0
  simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get, pure, StateT.pure]
  split
  · rename_i h; exact ⟨(Bool.and_eq_true_iff.mp h).2, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · split
    · exact raiseKnownLocation_facts _ _ _ _ _ _ _
    · unfold raiseAtToken
      simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get]
      exact raiseKnownLocation_facts _ _ _ _ _ _ _

private theorem pm_bind_eq {α β : Type} (m : PM α) (f : α → PM β) (p : PS) :
    (m >>= f) p = f (m p).1 (m p).2 := rfl

private theorem pm_pure_eq {α : Type} (a : α) (p : PS) :
    (pure a : PM α) p = (a, p) := rfl

private theorem pm_stateT_bind {α β : Type} (m : PM α) (f : α → PM β) (p : PS) :
    StateT.bind m f p = f (m p).1 (m p).2 := rfl

private theorem pm_stateT_pure {α : Type} (a : α) (p : PS) :
    (StateT.pure a : PM α) p = (a, p) := rfl

private theorem id_pure {α : Type} (a : α) : (pure a : Id α) = a := rfl

private theorem id_bind {α β : Type} (a : Id α) (f : α → Id β) : (a >>= f : Id β) = f a := rfl

private theorem if_pm_spec {P : PS → Prop} (c : Prop) [Decidable c] {a b : PM Unit} {p : PS}
    (ha : P (a p).2) (hb : P (b p).2) :
    P ((if c then a else b) p).2 := by
  split
  · exact ha
  · exact hb

private def ErrStateRel (p p' : PS) : Prop :=
  p'.tok.err.isSome = true ∧
  p'.tokens = p.tokens ∧
  p'.memo = p.memo ∧
  p'.mark = p.mark ∧
  p'.startRule = p.startRule ∧
  p'.callInvalidRules = p.callInvalidRules ∧
  p'.tok.src = p.tok.src ∧
  p'.tok.done = p.tok.done ∧
  p'.tok.decodingErred = p.tok.decodingErred

private theorem tokenizerErrorSwitch_err (s : TokState) (p : PS) :
    ErrStateRel p (tokenizerErrorSwitch s p).2 := by
  have hrl : ∀ cls msg (col : Int),
      ErrStateRel p (raiseErrorKnownLocation cls s.lineno (if col ≥ 0 then col else 0) s.lineno (-1) msg p).2 :=
    fun cls msg col => raiseKnownLocation_facts cls s.lineno _ s.lineno _ msg p
  have hru : ErrStateRel p (raiseUnclosed p).2 := by
    unfold raiseUnclosed raiseErrorKnownLocation
    simp only [pm_bind_eq, bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get, id_bind, id_pure]
    exact raiseKnownLocation_facts _ _ _ _ _ _ p
  have hse : ∀ (e : PyError), ErrStateRel p (setErr e p).2 := fun e => by
    unfold setErr
    simp only [modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_pure]
    exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  unfold tokenizerErrorSwitch
  repeat (first
    | exact hrl _ _ _
    | exact raiseError0_facts _ _ p
    | exact hru
    | exact hse _
    | refine if_pm_spec _ ?_ ?_)

private theorem tokenizerError_err (p : PS) :
    ErrStateRel p (tokenizerError p).2 := by
  unfold tokenizerError
  simp only [pm_bind_eq, pm_pure_eq, bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get,
    pure, StateT.pure, modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_bind, id_pure]
  split
  · rename_i h; exact ⟨h, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · exact tokenizerErrorSwitch_err p.tok { p with errorIndicator := true }

private theorem getTokSkippingIgnores_err_mono :
    ∀ f (s : TokState) (ig : List (Int × List Nat)),
      s.err.isSome = true → (getTokSkippingIgnores f s ig).1.err.isSome = true
  | 0, s, ig, he => by
    unfold getTokSkippingIgnores; dsimp only
    exact tokenizerGet_err_mono he
  | f + 1, s, ig, he => by
    unfold getTokSkippingIgnores; dsimp only
    have he1 := tokenizerGet_err_mono he
    generalize hr : tokenizerGet s = res at he1 ⊢
    obtain ⟨s1, ty1, lt1⟩ := res; dsimp only at he1 ⊢
    split
    · exact getTokSkippingIgnores_err_mono f s1 _ he1
    · exact he1

private theorem getTokSkippingIgnores_spec :
    ∀ f (s : TokState) (ig : List (Int × List Nat)),
      NoCR s.src → NoDecode s.done s.decodingErred →
      let (s', ty, lt, _) := getTokSkippingIgnores f s ig
      NoCR s'.src ∧ NoDecode s'.done s'.decodingErred ∧
      (Clean s →
        (s.done = E_EOF → ty = TokKind.ERRORTOKEN.num ∨ s'.done = E_EOF) ∧
        (ty = TokKind.ERRORTOKEN.num ∨
        (Poisoned s' ∧ ty ≠ TokKind.ENDMARKER.num) ∨
        (Clean s' ∧
          posLe s.lineno s.colOffset s'.lineno s'.colOffset ∧
          (ty = TokKind.ENDMARKER.num → s'.done = E_EOF) ∧
          (isNonWs ty = true →
            LocValid (lexTokLoc lt) ∧
            posLe s.lineno s.colOffset lt.lineno lt.colOffset ∧
            lt.endLineno = s'.lineno ∧ lt.endColOffset = s'.colOffset ∧
            (isStrictWidth ty = true →
              posLt lt.lineno lt.colOffset lt.endLineno lt.endColOffset))))) ∧
      (Poisoned s → ty = TokKind.ERRORTOKEN.num ∨ (Poisoned s' ∧ ty ≠ TokKind.ENDMARKER.num))
  | 0, s, ig, hcr, hnd => by
    unfold getTokSkippingIgnores; dsimp only
    have hcr' := tokenizerGet_noCR hcr
    have hnd' := tokenizerGet_noDecode hnd
    have hp := fun (h : Poisoned s) => tokenizerGet_poisoned h
    have hc := fun (h : Clean s) => tokenizerGet_spec h hcr hnd
    have heof := fun (h : Clean s) (hd : s.done = E_EOF) => tokenizerGet_eof_stay h hd
    generalize hr : tokenizerGet s = res at hcr' hnd' hp hc heof ⊢
    obtain ⟨s', ty, lt⟩ := res; dsimp only at hcr' hnd' hp hc heof ⊢
    exact ⟨hcr', hnd', fun h => ⟨heof h, hc h⟩, hp⟩
  | f + 1, s, ig, hcr, hnd => by
    unfold getTokSkippingIgnores; dsimp only
    have hcr1 := tokenizerGet_noCR hcr
    have hnd1 := tokenizerGet_noDecode hnd
    have hp1 := fun (h : Poisoned s) => tokenizerGet_poisoned h
    have hc1 := fun (h : Clean s) => tokenizerGet_spec h hcr hnd
    have heof1 := fun (h : Clean s) (hd : s.done = E_EOF) => tokenizerGet_eof_stay h hd
    generalize hr : tokenizerGet s = res at hcr1 hnd1 hp1 hc1 heof1 ⊢
    obtain ⟨s1, ty1, lt1⟩ := res; dsimp only at hcr1 hnd1 hp1 hc1 heof1 ⊢
    by_cases hti : (ty1 == TokKind.TYPE_IGNORE.num) = true
    · simp only [hti, ↓reduceIte]
      have hrec := getTokSkippingIgnores_spec f s1 (ig ++ [(s1.lineno, (tokBytes s1 lt1).take (lt1.endColOffset - lt1.colOffset).toNat)]) hcr1 hnd1
      generalize hr2 : getTokSkippingIgnores f s1 (ig ++ [(s1.lineno, (tokBytes s1 lt1).take (lt1.endColOffset - lt1.colOffset).toNat)]) = res2 at hrec ⊢
      obtain ⟨s', ty', lt', ig'⟩ := res2; dsimp only at hrec ⊢
      have hne_err : ty1 ≠ TokKind.ERRORTOKEN.num := by
        have h1 := beq_iff_eq.mp hti; rw [h1]; decide
      refine ⟨hrec.1, hrec.2.1, fun hc => ⟨fun hd => ?_, ?_⟩, fun hp => ?_⟩
      · rcases heof1 hc hd with herr | hd1
        · exact absurd herr hne_err
        · rcases hc1 hc with herr | ⟨hp_s1, _⟩ | ⟨hc_s1, _⟩
          · exact absurd herr hne_err
          · exact absurd hd1 hp_s1.2.1
          · exact (hrec.2.2.1 hc_s1).1 hd1
      · rcases hc1 hc with herr | ⟨hp_s1, _⟩ | ⟨hc_s1, hle1, _, _⟩
        · exact absurd herr hne_err
        · rcases hrec.2.2.2 hp_s1 with herr' | hp'
          · exact Or.inl herr'
          · exact Or.inr (Or.inl hp')
        · rcases (hrec.2.2.1 hc_s1).2 with herr' | hp' | ⟨hc', hle2, hend, hnw⟩
          · exact Or.inl herr'
          · exact Or.inr (Or.inl hp')
          · refine Or.inr (Or.inr ⟨hc', posLe_trans hle1 hle2, hend, fun hnw' => ?_⟩)
            obtain ⟨hlv, hpos, hel, hec, hsw⟩ := hnw hnw'
            exact ⟨hlv, posLe_trans hle1 hpos, hel, hec, hsw⟩
      · rcases hp1 hp with herr | ⟨hp_s1, _⟩
        · exact absurd herr hne_err
        · exact hrec.2.2.2 hp_s1
    · simp only [hti, Bool.false_eq_true, ↓reduceIte]
      exact ⟨hcr1, hnd1, fun h => ⟨heof1 h, hc1 h⟩, hp1⟩

theorem fillToken_preserves {p : PS} (hinv : TokStreamInv p) :
    let (rc, p') := fillToken p
    TokStreamInv p' ∧
    p.tokens.size + 1 = p'.tokens.size ∧
    p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules ∧
    (∀ i < p.tokens.size, p'.tokenAt i = p.tokenAt i) ∧
    (p.tok.err.isSome → p'.tok.err.isSome) ∧
    (rc < 0 → p'.tok.err.isSome = true) := by
  obtain ⟨hsz, hmk, hsr, hcr, hnd, hdisj⟩ := hinv
  have hft_step : fillToken p =
      let r := pushToken p
      if r.2 == TokKind.ERRORTOKEN.num then
        (if r.1.tok.done == E_DECODE then raiseDecodeError else tokenizerError) r.1
      else (0, r.1) := by
    unfold fillToken
    simp only [bind, StateT.bind, get, getThe, MonadStateOf.get, StateT.get, set, StateT.set,
      pure, StateT.pure, id_bind, id_pure]
    split
    · split <;> rfl
    · rfl
  rw [hft_step]
  unfold pushToken
  dsimp only
  have hgt := getTokSkippingIgnores_spec (p.tok.src.size + 2) p.tok p.typeIgnores hcr hnd
  have herr_mono : p.tok.err.isSome = true →
      (getTokSkippingIgnores (p.tok.src.size + 2) p.tok p.typeIgnores).1.err.isSome = true :=
    getTokSkippingIgnores_err_mono (p.tok.src.size + 2) p.tok p.typeIgnores
  generalize hr : getTokSkippingIgnores (p.tok.src.size + 2) p.tok p.typeIgnores = res at hgt herr_mono ⊢
  obtain ⟨s1, ty, lt, ig⟩ := res; dsimp only at hgt herr_mono ⊢
  have hnsingle : (p.startRule == StartRule.single && ty == TokKind.ENDMARKER.num && p.parsingStarted) = false := by
    rw [hsr]; simp
  simp only [hnsingle, Bool.false_eq_true, ↓reduceIte]
  let tok : Token :=
    { type := if ty == TokKind.NAME.num then keywordOrName (tokBytes s1 lt) else ty,
      bytes := tokBytes s1 lt, metadata := lt.metadata, level := lt.level,
      lineno := lt.lineno, colOffset := lt.colOffset,
      endLineno := lt.endLineno, endColOffset := lt.endColOffset }
  let p1 : PS := { p with tok := s1, typeIgnores := ig, parsingStarted := true, tokens := p.tokens.push tok, memo := p.memo.push [] }
  have hpref : ∀ i < p.tokens.size, p1.tokenAt i = p.tokenAt i := fun i hi => by
    unfold PS.tokenAt; exact array_getD_push_lt p.tokens tok hi
  have hsz1 : p1.tokens.size = p1.memo.size := by simp [p1, hsz]
  have hmk1 : p1.mark ≤ p1.tokens.size := by simp [p1]; omega
  by_cases herr : (ty == TokKind.ERRORTOKEN.num) = true
  · rw [if_pos herr]
    have hnd1 : (s1.done == E_DECODE) = false := beq_false_of_ne hgt.2.1.2
    rw [if_neg (by rw [hnd1]; decide)]
    have hte := tokenizerError_err p1
    dsimp only [p1, tok] at hte hsz1 hmk1 hpref ⊢
    generalize hte_eq : tokenizerError _ = tres at hte ⊢
    obtain ⟨rc, p'⟩ := tres
    dsimp only at hte ⊢
    obtain ⟨hte_err, hte_toks, hte_memo, hte_mk, hte_sr, hte_cir, hte_src, hte_done, hte_dec⟩ := hte
    refine ⟨⟨by rw [hte_toks, hte_memo]; exact hsz1,
      by rw [hte_mk, hte_toks]; exact hmk1,
      by rw [hte_sr]; exact hsr,
      by rw [hte_src]; exact hgt.1,
      ⟨by rw [hte_dec]; exact hgt.2.1.1, by rw [hte_done]; exact hgt.2.1.2⟩,
      Or.inl hte_err⟩,
      by rw [hte_toks]; simp,
      hte_mk,
      hte_cir,
      fun i hi => by unfold PS.tokenAt; rw [hte_toks]; exact hpref i hi,
      fun _ => hte_err,
      fun _ => hte_err⟩
  · rw [if_neg herr]
    have hty_ne : ty ≠ TokKind.ERRORTOKEN.num := fun h => by rw [h] at herr; simp at herr
    refine ⟨⟨hsz1, hmk1, hsr, hgt.1, hgt.2.1, ?_⟩, by simp [p1], rfl, rfl, hpref, herr_mono, fun h => by omega⟩
    rcases hdisj with herr_p | ⟨hc_p, htoks_p⟩ | ⟨hp_p, hne_p⟩
    · exact Or.inl (herr_mono herr_p)
    · obtain ⟨heof_p, hgt_c⟩ := hgt.2.2.1 hc_p
      rcases hgt_c with hbad | ⟨hp1, hne1⟩ | ⟨hc1, hle1, hend1, hnw1⟩
      · exact absurd hbad hty_ne
      · refine Or.inr (Or.inr ⟨hp1, fun i hi => ?_⟩)
        simp only [p1, Array.size_push] at hi
        by_cases hlt : i < p.tokens.size
        · rw [hpref i hlt]
          intro hend_i
          have hd_eof : p.tok.done = E_EOF := htoks_p.2.2 i hlt hend_i
          rcases heof_p hd_eof with hbad | hd1
          · exact absurd hbad hty_ne
          · exact hp1.2.1 hd1
        · have heq : i = p.tokens.size := by omega
          subst heq
          unfold PS.tokenAt; rw [array_getD_push_eq]
          dsimp only [tok]
          split
          · exact keywordOrName_ne_end _
          · exact hne1
      · refine Or.inr (Or.inl ⟨hc1, toksOk_push htoks_p hle1 ?_ ?_ ?_⟩)
        · intro hd_eof
          rcases heof_p hd_eof with hbad | hd1
          · exact absurd hbad hty_ne
          · exact hd1
        · intro hend_tok
          dsimp only [tok] at hend_tok
          split at hend_tok
          · exact absurd hend_tok (keywordOrName_ne_end _)
          · exact hend1 hend_tok
        · intro hnw_tok
          have hnw_ty : isNonWs ty = true := by
            dsimp only [tok] at hnw_tok
            split at hnw_tok
            · rename_i hnm; rw [beq_iff_eq.mp hnm]; decide
            · exact hnw_tok
          obtain ⟨hlv, hpos, hel, hec, hsw⟩ := hnw1 hnw_ty
          refine ⟨hlv, hpos, hel, hec, fun hsw_tok => hsw ?_⟩
          dsimp only [tok] at hsw_tok
          split at hsw_tok
          · rename_i hnm; rw [beq_iff_eq.mp hnm]; decide
          · exact hsw_tok
    · rcases hgt.2.2.2 hp_p with hbad | ⟨hp1, hne1⟩
      · exact absurd hbad hty_ne
      · refine Or.inr (Or.inr ⟨hp1, fun i hi => ?_⟩)
        simp only [p1, Array.size_push] at hi
        by_cases hlt : i < p.tokens.size
        · rw [hpref i hlt]; exact hne_p i hlt
        · have heq : i = p.tokens.size := by omega
          subst heq
          unfold PS.tokenAt; rw [array_getD_push_eq]
          dsimp only [tok]
          split
          · exact keywordOrName_ne_end _
          · exact hne1

/-! ### Parser state-updater `TokStreamInv` preservation lemmas -/

theorem tokStreamInv_of_err {p q : PS} (hinv : TokStreamInv p)
    (hsz : q.tokens.size = q.memo.size) (hmk : q.mark ≤ q.tokens.size)
    (hsr : q.startRule = .file) (hsrc : q.tok.src = p.tok.src)
    (hdone : q.tok.done = p.tok.done) (hdec : q.tok.decodingErred = p.tok.decodingErred)
    (herr : q.tok.err.isSome = true) :
    TokStreamInv q :=
  ⟨hsz, hmk, hsr, by rw [hsrc]; exact hinv.2.2.2.1,
   ⟨by rw [hdec]; exact hinv.2.2.2.2.1.1, by rw [hdone]; exact hinv.2.2.2.2.1.2⟩,
   Or.inl herr⟩

theorem tokStreamInv_setErr {p : PS} (hinv : TokStreamInv p) (e : PyError) :
    TokStreamInv (setErr e p).2 ∧ (setErr e p).2.tok.err.isSome = true :=
  ⟨tokStreamInv_of_err hinv hinv.1 hinv.2.1 hinv.2.2.1 rfl rfl rfl rfl, rfl⟩

theorem tokStreamInv_raiseKnownLocation {p : PS} (hinv : TokStreamInv p)
    (cls : String) (l c el ec : Int) (msg : String) :
    let p' := (raiseKnownLocation cls l c el ec msg p).2
    TokStreamInv p' ∧ p'.tok.err.isSome = true ∧
    p'.tokens = p.tokens ∧ p'.memo = p.memo ∧ p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules := by
  have hf := raiseKnownLocation_facts cls l c el ec msg p
  refine ⟨tokStreamInv_of_err hinv ?_ ?_ ?_ hf.2.2.2.2.2.2.1 hf.2.2.2.2.2.2.2.1 hf.2.2.2.2.2.2.2.2 hf.1,
    hf.1, hf.2.1, hf.2.2.1, hf.2.2.2.1, hf.2.2.2.2.2.1⟩
  · rw [hf.2.1, hf.2.2.1]; exact hinv.1
  · rw [hf.2.2.2.1, hf.2.1]; exact hinv.2.1
  · rw [hf.2.2.2.2.1]; exact hinv.2.2.1

theorem tokStreamInv_raiseErrorKnownLocation {p : PS} (hinv : TokStreamInv p)
    (cls : String) (l c el ec : Int) (msg : String) :
    let p' := (raiseErrorKnownLocation cls l c el ec msg p).2
    TokStreamInv p' ∧ p'.tok.err.isSome = true ∧
    p'.tokens = p.tokens ∧ p'.memo = p.memo ∧ p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules :=
  tokStreamInv_raiseKnownLocation hinv cls l _ el _ msg

theorem tokStreamInv_raiseError0 {p : PS} (hinv : TokStreamInv p) (cls msg : String) :
    let p' := (raiseError0 cls msg p).2
    TokStreamInv p' ∧ p'.tok.err.isSome = true ∧
    p'.tokens = p.tokens ∧ p'.memo = p.memo ∧ p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules := by
  have hf := raiseError0_facts cls msg p
  refine ⟨tokStreamInv_of_err hinv ?_ ?_ ?_ hf.2.2.2.2.2.2.1 hf.2.2.2.2.2.2.2.1 hf.2.2.2.2.2.2.2.2 hf.1,
    hf.1, hf.2.1, hf.2.2.1, hf.2.2.2.1, hf.2.2.2.2.2.1⟩
  · rw [hf.2.1, hf.2.2.1]; exact hinv.1
  · rw [hf.2.2.2.1, hf.2.1]; exact hinv.2.1
  · rw [hf.2.2.2.2.1]; exact hinv.2.2.1

theorem tokStreamInv_stackOverflow {p : PS} (hinv : TokStreamInv p) :
    let p' := (stackOverflow p).2
    TokStreamInv p' ∧ p'.tok.err.isSome = true ∧
    p'.tokens = p.tokens ∧ p'.memo = p.memo ∧ p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules :=
  ⟨tokStreamInv_of_err hinv hinv.1 hinv.2.1 hinv.2.2.1 rfl rfl rfl rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem tokStreamInv_raiseDecodeBody {p : PS} (hinv : TokStreamInv p)
    (loc : Option Loc) (eo : Option PyError) :
    let p' := (raiseDecodeBody loc eo p).2
    TokStreamInv p' ∧
    (p.tok.err.isSome → p'.tok.err.isSome) ∧
    p'.tokens = p.tokens ∧ p'.memo = p.memo ∧ p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules := by
  cases eo with
  | none =>
    exact ⟨hinv, id, rfl, rfl, rfl, rfl⟩
  | some e =>
    unfold raiseDecodeBody
    dsimp only
    cases hdt : decodeErrType e.cls with
    | none =>
      simp only [hdt, pure, StateT.pure, id_pure]
      exact ⟨hinv, id, trivial, trivial, trivial, trivial⟩
    | some t =>
      simp only [hdt, pm_bind_eq, pm_pure_eq, pm_stateT_bind, pm_stateT_pure, bind, StateT.bind,
        modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_bind, id_pure]
      let p0 : PS := { p with tok := { p.tok with err := none } }
      cases loc with
      | none =>
        have hf := raiseError0_facts "SyntaxError" s!"({t}) {e.msg}" p0
        dsimp only [p0] at hf
        refine ⟨tokStreamInv_of_err hinv ?_ ?_ ?_ hf.2.2.2.2.2.2.1 hf.2.2.2.2.2.2.2.1 hf.2.2.2.2.2.2.2.2 hf.1,
          fun _ => hf.1, hf.2.1, hf.2.2.1, hf.2.2.2.1, hf.2.2.2.2.2.1⟩
        · rw [hf.2.1, hf.2.2.1]; exact hinv.1
        · rw [hf.2.2.2.1, hf.2.1]; exact hinv.2.1
        · rw [hf.2.2.2.2.1]; exact hinv.2.2.1
      | some l =>
        dsimp only; unfold raiseErrorKnownLocation
        have hf := raiseKnownLocation_facts "SyntaxError" l.lineno
          (if l.colOffset == -5 then -5 else l.colOffset + 1) l.endLineno
          (if l.endColOffset == -5 then -5 else l.endColOffset + 1) s!"({t}) {e.msg}" p0
        dsimp only [p0] at hf
        refine ⟨tokStreamInv_of_err hinv ?_ ?_ ?_ hf.2.2.2.2.2.2.1 hf.2.2.2.2.2.2.2.1 hf.2.2.2.2.2.2.2.2 hf.1,
          fun _ => hf.1, hf.2.1, hf.2.2.1, hf.2.2.2.1, hf.2.2.2.2.2.1⟩
        · rw [hf.2.1, hf.2.2.1]; exact hinv.1
        · rw [hf.2.2.2.1, hf.2.1]; exact hinv.2.1
        · rw [hf.2.2.2.2.1]; exact hinv.2.2.1

theorem tokStreamInv_raiseDecodeError {p : PS} (hinv : TokStreamInv p) :
    let p' := (raiseDecodeError p).2
    TokStreamInv p' ∧ (p.tok.err.isSome → p'.tok.err.isSome) ∧
    p'.tokens = p.tokens ∧ p'.memo = p.memo ∧ p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules := by
  unfold raiseDecodeError
  simp only [pm_bind_eq, pm_pure_eq, pm_stateT_bind, pm_stateT_pure, bind, StateT.bind,
    get, getThe, MonadStateOf.get, StateT.get, pure, StateT.pure, id_bind, id_pure]
  exact tokStreamInv_raiseDecodeBody hinv none p.tok.err

theorem tokStreamInv_raiseDecodeKnown {p : PS} (hinv : TokStreamInv p) (l : Loc) :
    let p' := (raiseDecodeKnown l p).2
    TokStreamInv p' ∧ (p.tok.err.isSome → p'.tok.err.isSome) ∧
    p'.tokens = p.tokens ∧ p'.memo = p.memo ∧ p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules := by
  unfold raiseDecodeKnown
  simp only [pm_bind_eq, pm_pure_eq, pm_stateT_bind, pm_stateT_pure, bind, StateT.bind,
    get, getThe, MonadStateOf.get, StateT.get, pure, StateT.pure, id_bind, id_pure]
  exact tokStreamInv_raiseDecodeBody hinv (some l) p.tok.err

theorem tokStreamInv_raiseAtToken {p : PS} (hinv : TokStreamInv p)
    (cls : String) (t : Token) (msg : String) :
    let p' := (raiseAtToken cls t msg p).2
    TokStreamInv p' ∧ p'.tok.err.isSome = true ∧
    p'.tokens = p.tokens ∧ p'.memo = p.memo ∧ p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules := by
  unfold raiseAtToken
  simp only [pm_bind_eq, pm_pure_eq, pm_stateT_bind, pm_stateT_pure, bind, StateT.bind,
    get, getThe, MonadStateOf.get, StateT.get, id_bind, id_pure]
  exact tokStreamInv_raiseKnownLocation hinv cls _ _ _ _ msg

theorem tokStreamInv_raiseError {p : PS} (hinv : TokStreamInv p)
    (cls : String) (useMark : Bool) (msg : String) :
    let p' := (raiseError cls useMark msg p).2
    TokStreamInv p' ∧ p'.tok.err.isSome = true ∧
    p.tokens.size ≤ p'.tokens.size ∧
    (∀ i < p.tokens.size, p'.tokenAt i = p.tokenAt i) ∧
    p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules := by
  unfold raiseError
  simp only [pm_bind_eq, pm_pure_eq, pm_stateT_bind, pm_stateT_pure, bind, StateT.bind,
    get, getThe, MonadStateOf.get, StateT.get, pure, StateT.pure,
    modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_bind, id_pure]
  by_cases h1 : (p.errorIndicator && p.errOccurred) = true
  · simp only [h1, ↓reduceIte, pm_stateT_pure, id_pure]
    exact ⟨hinv, (Bool.and_eq_true_iff.mp h1).2, Nat.le_refl _, fun _ _ => trivial, trivial, trivial⟩
  · simp only [h1, Bool.false_eq_true, ↓reduceIte]
    by_cases h2 : (p.fill == 0) = true
    · simp only [h2, ↓reduceIte, pm_stateT_bind, pm_stateT_pure, id_bind, id_pure]
      have h := tokStreamInv_raiseKnownLocation hinv cls 0 0 0 (-1) msg
      exact ⟨h.1, h.2.1, by rw [h.2.2.1]; exact Nat.le_refl _, fun i _ => by unfold PS.tokenAt; rw [h.2.2.1], h.2.2.2.2.1, h.2.2.2.2.2⟩
    · simp only [h2, Bool.false_eq_true, ↓reduceIte]
      by_cases h3 : (useMark && p.mark == p.fill) = true
      · simp only [h3, ↓reduceIte, pm_stateT_bind, pm_stateT_pure, id_bind, id_pure]
        have hft := fillToken_preserves hinv
        generalize hr : fillToken p = res at hft ⊢
        obtain ⟨rc, p1⟩ := res; dsimp only at hft ⊢
        obtain ⟨hft_inv, hft_sz, hft_mk, hft_cir, hft_pref, _, hft_neg⟩ := hft
        by_cases hneg : rc < 0
        · simp only [hneg, ↓reduceIte, pm_stateT_bind, pm_stateT_pure, StateT.modifyGet, id_bind, id_pure]
          have he1 := hft_neg hneg
          exact ⟨tokStreamInv_of_err hft_inv hft_inv.1 hft_inv.2.1 hft_inv.2.2.1 rfl rfl rfl he1,
            he1, by omega, hft_pref, hft_mk, hft_cir⟩
        · simp only [hneg, ↓reduceIte, pm_stateT_bind, pm_stateT_pure, StateT.get, id_bind, id_pure]
          have h := tokStreamInv_raiseAtToken hft_inv cls (p1.knownErrToken.getD (p1.tokenAt (if useMark = true then p1.mark else p1.fill - 1))) msg
          exact ⟨h.1, h.2.1, by rw [h.2.2.1]; omega,
            fun i hi => by unfold PS.tokenAt at h ⊢; rw [h.2.2.1]; exact hft_pref i hi,
            by rw [h.2.2.2.2.1, hft_mk], by rw [h.2.2.2.2.2, hft_cir]⟩
      · simp only [h3, Bool.false_eq_true, ↓reduceIte, pm_stateT_bind, pm_stateT_pure, StateT.get, id_bind, id_pure]
        have h := tokStreamInv_raiseAtToken hinv cls (p.knownErrToken.getD (p.tokenAt (if useMark = true then p.mark else p.fill - 1))) msg
        exact ⟨h.1, h.2.1, by rw [h.2.2.1]; exact Nat.le_refl _,
          fun i _ => by unfold PS.tokenAt at h ⊢; rw [h.2.2.1], h.2.2.2.2.1, h.2.2.2.2.2⟩

theorem ensureToken_preserves {p : PS} (hinv : TokStreamInv p) :
    let (ok, p') := ensureToken p
    TokStreamInv p' ∧
    p.tokens.size ≤ p'.tokens.size ∧
    p'.mark = p.mark ∧
    p'.callInvalidRules = p.callInvalidRules ∧
    (∀ i < p.tokens.size, p'.tokenAt i = p.tokenAt i) ∧
    (p.tok.err.isSome → p'.tok.err.isSome) ∧
    (ok = true → p'.mark < p'.tokens.size) ∧
    (ok = false → p'.tok.err.isSome = true) := by
  unfold ensureToken
  simp only [pm_bind_eq, pm_pure_eq, pm_stateT_bind, pm_stateT_pure, bind, StateT.bind,
    get, getThe, MonadStateOf.get, StateT.get, pure, StateT.pure, id_bind, id_pure, PS.fill]
  by_cases h : (p.mark == p.tokens.size) = true
  · simp only [h, ↓reduceIte]
    have hft := fillToken_preserves hinv
    generalize hr : fillToken p = res at hft ⊢
    obtain ⟨rc, p1⟩ := res; dsimp only at hft ⊢
    obtain ⟨hft_inv, hft_sz, hft_mk, hft_cir, hft_pref, hft_em, hft_neg⟩ := hft
    by_cases hneg : rc < 0
    · simp only [hneg, ↓reduceIte]
      have he1 := hft_neg hneg
      exact ⟨tokStreamInv_of_err hft_inv hft_inv.1 hft_inv.2.1 hft_inv.2.2.1 rfl rfl rfl he1,
        by omega, hft_mk, hft_cir, hft_pref, fun _ => he1,
        (fun hc => by cases hc), fun _ => he1⟩
    · simp only [hneg, ↓reduceIte]
      have hmk_eq : p.mark = p.tokens.size := beq_iff_eq.mp h
      exact ⟨hft_inv, by omega, hft_mk, hft_cir, hft_pref, hft_em,
        (fun _ => by omega), (fun hc => by cases hc)⟩
  · simp only [h, Bool.false_eq_true, ↓reduceIte]
    have hne : p.mark ≠ p.tokens.size := fun heq => h (beq_iff_eq.mpr heq)
    have hlt : p.mark < p.tokens.size := Nat.lt_of_le_of_ne hinv.2.1 hne
    exact ⟨hinv, Nat.le_refl _, trivial, trivial, (fun _ _ => trivial), id, (fun _ => hlt), (fun hc => by cases hc)⟩

theorem tokStreamInv_with_mark {p : PS} (hinv : TokStreamInv p) {m : Nat} (hm : m ≤ p.tokens.size) :
    TokStreamInv { p with mark := m } :=
  ⟨hinv.1, hm, hinv.2.2.1, hinv.2.2.2.1, hinv.2.2.2.2.1, hinv.2.2.2.2.2⟩

theorem tokStreamInv_with_barry {p : PS} (hinv : TokStreamInv p) (b : Bool) :
    TokStreamInv { p with tok := { p.tok with barryAsBdfl := b } } := by
  obtain ⟨hsz, hmk, hsr, hcr, hnd, hdisj⟩ := hinv
  refine ⟨hsz, hmk, hsr, hcr, hnd, ?_⟩
  rcases hdisj with herr | ⟨⟨⟨h1, h2, h3, h4⟩, hd⟩, htoks⟩ | hp
  · exact Or.inl herr
  · exact Or.inr (Or.inl ⟨⟨⟨⟨h1.endsNL, h1.noExtra, h1.noTypeComments, h1.noReadline,
      h1.noPrompt, h1.linenoNN, h1.ok⟩, h2, h3, h4⟩, hd⟩, htoks⟩)
  · exact Or.inr (Or.inr hp)

theorem tokStreamInv_insertMemo {p : PS} (hinv : TokStreamInv p) (mark ty : Nat) (node : Ast) :
    TokStreamInv (insertMemo mark ty node p).2 := by
  unfold insertMemo
  simp only [modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_pure]
  exact ⟨by rw [Array.size_modify]; exact hinv.1, hinv.2.1, hinv.2.2.1, hinv.2.2.2.1,
    hinv.2.2.2.2.1, hinv.2.2.2.2.2⟩

theorem tokStreamInv_updateMemo {p : PS} (hinv : TokStreamInv p) (mark ty : Nat) (node : Ast) :
    TokStreamInv (updateMemo mark ty node p).2 := by
  unfold updateMemo
  simp only [modify, modifyGet, MonadStateOf.modifyGet, StateT.modifyGet, id_pure]
  exact ⟨by rw [Array.size_modify]; exact hinv.1, hinv.2.1, hinv.2.2.1, hinv.2.2.2.1,
    hinv.2.2.2.2.1, hinv.2.2.2.2.2⟩

end PyLean.PyGrammar.Peg


