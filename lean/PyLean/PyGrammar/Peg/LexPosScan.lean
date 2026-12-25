import PyLean.PyGrammar.Peg.LexPosBase

/-!
Token-position invariants for `Lexer/Get.lean` (part 2):
`nextc_backup_posLe`, `decimalTail`, `radixDigits`, `numberBranch`, `stringBody`,
`letterQuote`, `fStringQuote`, `punctuation`, `fromFStringQuote`, `prefixLoop`,
`commentBranch`, and `indentation`.
-/

namespace PyLean.PyGrammar.Peg

open Lexer

private theorem ne_eok_col : E_COLUMNOVERFLOW ≠ E_OK := by decide

/-! ### Helper lemmas for `exactLookup`, `nextc`+`backup`, and `TokScan` -/

theorem exactLookup_notStr (cs : List Nat) : isStringLit (exactLookup cs) = false := by
  unfold exactLookup
  have hall : ∀ p ∈ exactTable, isStringLit p.2.num = false := by decide
  cases hf : exactTable.find? (fun p => p.1 == cs) with
  | none => decide
  | some p => exact hall p (List.mem_of_find?_eq_some hf)

theorem oneChar_notStr (c : Int) : isStringLit (oneChar c) = false := exactLookup_notStr _

theorem twoChars_notStr (a b : Int) : isStringLit (twoChars a b) = false := by
  unfold twoChars; split
  · decide
  · exact exactLookup_notStr _

theorem threeChars_notStr (a b c : Int) : isStringLit (threeChars a b c) = false := by
  unfold threeChars; split
  · decide
  · exact exactLookup_notStr _

theorem exactLookup_ne_end (cs : List Nat) : exactLookup cs ≠ TokKind.ENDMARKER.num := by
  have hall : ∀ p ∈ exactTable, p.2.num ≠ TokKind.ENDMARKER.num := by decide
  unfold exactLookup
  cases h : exactTable.find? (fun p => p.1 == cs) with
  | none => decide
  | some p => exact hall p (List.mem_of_find?_eq_some h)

theorem oneChar_ne_end (c : Int) : oneChar c ≠ TokKind.ENDMARKER.num := exactLookup_ne_end _

theorem twoChars_ne_end (a b : Int) : twoChars a b ≠ TokKind.ENDMARKER.num := by
  unfold twoChars; split
  · decide
  · exact exactLookup_ne_end _

theorem threeChars_ne_end (a b c : Int) : threeChars a b c ≠ TokKind.ENDMARKER.num := by
  unfold threeChars; split
  · decide
  · exact exactLookup_ne_end _

theorem twoChars_ne_op_ne_eof {a b : Int} (h : twoChars a b ≠ TokKind.OP.num) : b ≠ EOF := by
  intro hb; subst hb; unfold twoChars EOF at h; simp at h

theorem threeChars_ne_op_ne_eof {a b c : Int} (h : threeChars a b c ≠ TokKind.OP.num) : c ≠ EOF := by
  intro hc; subst hc; unfold threeChars EOF at h; simp at h

private theorem find?_eq_some_spec {α : Type} (p : α → Bool) :
    ∀ (l : List α) (a : α), l.find? p = some a → a ∈ l ∧ p a = true
  | [], _, h => by simp at h
  | x :: xs, a, h => by
    simp only [List.find?] at h
    cases hx : p x with
    | true =>
      rw [hx] at h; injection h with hxa; subst hxa
      exact ⟨List.mem_cons_self, hx⟩
    | false =>
      rw [hx] at h
      obtain ⟨hmem, hpa⟩ := find?_eq_some_spec p xs a h
      exact ⟨List.mem_cons_of_mem _ hmem, hpa⟩

theorem twoChars_ne_op_ne_10 {a b : Int} (h : twoChars a b ≠ TokKind.OP.num) : b ≠ 10 := by
  intro hb; subst hb
  have hall : ∀ p ∈ exactTable, p.1.getD 1 0 ≠ 10 := by decide
  unfold twoChars exactLookup at h
  have hnn : ¬ ((10 : Int) < 0) := by omega
  have h10 : Int.toNat 10 = 10 := rfl
  simp only [hnn, ↓reduceIte, h10] at h
  cases hf : exactTable.find? (fun p => p.1 == [a.toNat, 10]) with
  | none => rw [hf] at h; exact h rfl
  | some p =>
    obtain ⟨hp1, hp2⟩ := find?_eq_some_spec _ exactTable p hf
    have hp3 : p.1 = [a.toNat, 10] := by simpa using hp2
    exact hall p hp1 (by rw [hp3]; rfl)

/-- Running `nextc` then `backup c` always preserves `TokInv`, `ModesInv`, and `posLe`. -/
theorem nextc_backup_posLe {s : TokState} (h : TokInv s) :
    let (c, s1) := nextcS s
    let s2 := backupState c s1
    TokInv s2 ∧ posLe s.lineno s.colOffset s2.lineno s2.colOffset ∧
    s2.modes = s.modes ∧ s2.modeIndex = s.modeIndex ∧
    s2.firstLineno = s.firstLineno ∧ s2.startingColOffset = s.startingColOffset ∧
    (s2.done = E_OK → s.done = E_OK ∧ s2.cur < s2.inp ∧ 1 ≤ s2.lineno) := by
  have hn := nextcS_spec h
  generalize hns : nextcS s = r at hn ⊢
  obtain ⟨c, s1⟩ := r
  dsimp only at hn ⊢
  obtain ⟨hinv1, hle1, _, hmd1, hmi1, hfl1, hsc1, hd1, _, hok1⟩ := hn
  have hb := backupState_spec hinv1 c (fun _ hok => (hok1 hok).2.2.1)
  obtain ⟨hinv2, hd2, hln2, _, _, hmd2, hmi2, hfl2, hsc2, heof2, hne2⟩ := hb
  refine ⟨hinv2, ?_, by rw [hmd2, hmd1], by rw [hmi2, hmi1], by rw [hfl2, hfl1], by rw [hsc2, hsc1],
    fun hok2 => ?_⟩
  · by_cases hc : c = EOF
    · rw [heof2 hc]; exact hle1
    · by_cases hok1' : s1.done = E_OK
      · obtain ⟨_, _, _, _, hsame, _⟩ := hok1 hok1'
        by_cases hlt : s.cur < s.inp
        · obtain ⟨hln1, _, _, _, hcol1⟩ := hsame hlt
          have hcol2 := (hne2 hc).2.1
          exact Or.inr ⟨by rw [hln2, hln1], by omega⟩
        · have hsok : s.done = E_OK := hd1 hok1'
          have hci : s.cur = s.inp := by have := (h.ok hsok).1; omega
          have hlt_ln : s.lineno < s1.lineno := by
            unfold nextcS at hns
            have hne_ci : (s.cur != s.inp) = false := by simp [hci]
            have hne_ok : (s.done != E_OK) = false := by simp [hsok]
            simp only [hne_ci, hne_ok, Bool.false_eq_true, ↓reduceIte] at hns
            have hu := underflow_spec h hsok hci
            generalize hur : underflow s = ur at hu hns
            obtain ⟨rc, su⟩ := ur
            dsimp only at hu hns
            rcases hu with ⟨rfl, rfl⟩ | ⟨rfl, hinvu, hdu, _, _, _, hlnu, _, _, _, _, _, _⟩
            · simp only [Bool.not_false, ↓reduceIte, Prod.mk.injEq] at hns
              exact absurd hns.1.symm hc
            · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hns
              split at hns
              · simp only [Prod.mk.injEq] at hns; exact absurd hns.1.symm hc
              · unfold nextcFast at hns
                split at hns
                · simp only [Prod.mk.injEq] at hns; exact absurd hns.1.symm hc
                · simp only [Prod.mk.injEq] at hns
                  rw [← hns.2]; dsimp only; omega
          exact Or.inl (by rw [hln2]; exact hlt_ln)
      · unfold nextcS at hns
        by_cases hci : (s.cur != s.inp) = true
        · simp only [hci, ↓reduceIte] at hns
          unfold nextcFast at hns
          split at hns
          · simp only [Prod.mk.injEq] at hns; exact absurd hns.1.symm hc
          · simp only [Prod.mk.injEq] at hns
            have hcol2 := (hne2 hc).2.1
            have hln1 : s1.lineno = s.lineno := by rw [← hns.2]
            have hcol1 : s1.colOffset = s.colOffset + 1 := by rw [← hns.2]
            exact Or.inr ⟨by rw [hln2, hln1], by omega⟩
        · simp only [hci, Bool.false_eq_true, ↓reduceIte] at hns
          by_cases hsok : s.done = E_OK
          · have hce : s.cur = s.inp := by
              by_cases hne : s.cur = s.inp; exact hne
              exact absurd (bne_iff_ne.mpr hne) hci
            simp only [hsok, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte] at hns
            have hu := underflow_spec h hsok hce
            generalize hur : underflow s = ur at hu hns
            obtain ⟨rc, su⟩ := ur
            dsimp only at hu hns
            rcases hu with ⟨rfl, rfl⟩ | ⟨rfl, _, hdu, _, _, _, _, _, _, _, _, _, _⟩
            · simp only [Bool.not_false, ↓reduceIte, Prod.mk.injEq] at hns
              exact absurd hns.1.symm hc
            · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hns
              split at hns
              · simp only [Prod.mk.injEq] at hns; exact absurd hns.1.symm hc
              · unfold nextcFast at hns
                split at hns
                · simp only [Prod.mk.injEq] at hns; exact absurd hns.1.symm hc
                · simp only [Prod.mk.injEq] at hns
                  exfalso; exact hok1' (by rw [← hns.2]; exact hdu)
          · have hnd : (s.done != E_OK) = true := bne_iff_ne.mpr hsok
            simp only [hnd, ↓reduceIte, Prod.mk.injEq] at hns
            exact absurd hns.1.symm hc
  · have hok1' : s1.done = E_OK := by rw [← hd2]; exact hok2
    have hc : c ≠ EOF := (hok1 hok1').1
    obtain ⟨hlt2, h12⟩ := (hne2 hc).2.2 hok1'
    exact ⟨hd1 hok1', hlt2, h12⟩

theorem nextc_backup_doneSafe {s : TokState} (h : TokInv s) (hd : DoneSafe s) :
    let (c, s1) := nextcS s
    DoneSafe (backupState c s1) := by
  have hds := nextcS_doneSafe h hd
  generalize hr : nextcS s = res at hds ⊢
  obtain ⟨c, s1⟩ := res
  dsimp only at hds ⊢
  unfold backupState
  by_cases hc : c = EOF
  · subst hc; simp [hds.1]
  · have hne : (c != EOF) = true := bne_iff_ne.mpr hc
    simp only [hne, ↓reduceIte]
    exact ⟨hds.1.1, fun he => absurd he (hds.2 hc)⟩

/-- `s` is ready to emit a same-line non-string token with `colOffset ≥ startingColOffset + gap`. -/
structure EmitReadyAt (s0 : TokState) (gap : Int) (s : TokState) : Prop where
  inv : TokInv s
  modes : ModesInv s
  doneNoEof : s.done ≠ E_EOF ∧ s.done ≠ E_INTERACT_STOP
  notFstr : s.mode.fstringMode = false
  linePos : 1 ≤ s.lineno
  stColNN : 0 ≤ s.startingColOffset
  posGe0 : posLe s0.lineno s0.colOffset s.lineno s.startingColOffset
  spanGe : s.startingColOffset + gap ≤ s.colOffset

theorem EmitReadyAt.doneSafe {s0 s : TokState} {g : Int} (h : EmitReadyAt s0 g s) : DoneSafe s :=
  ⟨h.doneNoEof.2, fun he => absurd he h.doneNoEof.1⟩

theorem EmitReadyAt.weaken {s0 s : TokState} {g1 g2 : Int} (hle : g1 ≤ g2)
    (h : EmitReadyAt s0 g2 s) : EmitReadyAt s0 g1 s :=
  ⟨h.inv, h.modes, h.doneNoEof, h.notFstr, h.linePos, h.stColNN, h.posGe0, by have := h.spanGe; omega⟩

theorem EmitReadyAt.emitOk {s0 s : TokState} (h : EmitReadyAt s0 1 s) {ty a b : Nat}
    (hns : isStringLit ty = false) (hneEnd : ty ≠ TokKind.ENDMARKER.num) :
    EmitOk s0 { type := ty, pStart := some a, pEnd := some b } s :=
  emitOk_sameLine ⟨h.inv, h.modes, h.doneSafe, fun hf => by simp [h.notFstr] at hf⟩
    h.posGe0 h.linePos h.stColNN (by have := h.spanGe; omega) hns hneEnd

/-- Mid-token invariant on a single line for non-fstring-mode scanning. -/
structure TokScan (s0 s_st : TokState) (stBase step : Nat) (s : TokState) : Prop where
  sl : SameLine s_st (stBase + step) s
  modes : ModesInv s_st
  baseGeLs : s_st.lineStart ≤ stBase
  notFstr : s_st.mode.fstringMode = false
  stColEq : s_st.startingColOffset = (stBase : Int) - (s_st.lineStart : Int)
  posGe0 : posLe s0.lineno s0.colOffset s_st.lineno s_st.startingColOffset

theorem TokScan.modes_inv {s0 s_st s : TokState} {stBase k : Nat}
    (h : TokScan s0 s_st stBase k s) : ModesInv s :=
  h.modes.of_eq h.sl.modesEq h.sl.modeIdxEq

theorem TokScan.weaken {s0 s_st s : TokState} {stBase k1 k2 : Nat}
    (h : TokScan s0 s_st stBase k2 s) (hle : k1 ≤ k2) : TokScan s0 s_st stBase k1 s :=
  ⟨h.sl.weaken (by omega) (by have := h.baseGeLs; omega), h.modes, h.baseGeLs, h.notFstr, h.stColEq, h.posGe0⟩

theorem TokScan.toReady {s0 s_st s : TokState} {stBase k : Nat}
    (h : TokScan s0 s_st stBase k s) : EmitReadyAt s0 (k : Int) s := by
  have hcol := h.sl.col_eq
  have hcur := h.sl.curGe
  have hsc := h.sl.scEq
  have hls := h.sl.lsEq
  have hln := h.sl.linenoEq
  have hbg := h.baseGeLs
  have hst := h.stColEq
  refine ⟨h.sl.inv, h.modes_inv, ⟨by rw [h.sl.doneOk]; decide, by rw [h.sl.doneOk]; decide⟩,
    by rw [h.sl.mode_eq]; exact h.notFstr, h.sl.linePos, by omega,
    by rw [hln, hsc]; exact h.posGe0, by omega⟩

theorem TokScan.step_nextc {s0 s_st s : TokState} {stBase k : Nat}
    (h : TokScan s0 s_st stBase k s) (hlt : s.cur < s.inp) :
    let (c, s') := nextcS s
    TokInv s' ∧
    (s'.done ≠ E_OK → c = EOF ∧ EmitReadyAt s0 (k : Int) s' ∧ s' = { s with done := E_COLUMNOVERFLOW }) ∧
    (s'.done = E_OK →
      TokScan s0 s_st stBase (k + 1) s' ∧ c ≠ EOF ∧ (c ≠ 10 → s'.cur < s'.inp)) := by
  have hci : (s.cur != s.inp) = true := bne_iff_ne.mpr (by omega)
  have hnf := nextcFast_spec h.sl.inv h.sl.doneOk hlt
  have heq : nextcS s = nextcFast s := by unfold nextcS; simp [hci]
  rw [heq]
  generalize hnf_eq : nextcFast s = r at hnf ⊢
  obtain ⟨c, s'⟩ := r
  dsimp only at hnf ⊢
  rcases hnf with ⟨rfl, rfl⟩ | ⟨hne, _, hinv', hd', _, hmd', hmi', hln', hls', hinp', hcur', _, h1', _, hfl', hsc', h10'⟩
  · refine ⟨h.sl.inv.with_done_ne ne_eok_col, fun _ => ⟨rfl, ?_, rfl⟩,
      fun hok => absurd hok ne_eok_col⟩
    have hr := h.toReady
    exact ⟨h.sl.inv.with_done_ne ne_eok_col, hr.modes.of_eq rfl rfl,
      ⟨by dsimp only; decide, fun he => absurd he (by dsimp only; decide)⟩,
      hr.notFstr, hr.linePos, hr.stColNN, hr.posGe0, hr.spanGe⟩
  · refine ⟨hinv', fun hne_ok => absurd hd' hne_ok, fun _ => ⟨?_, hne, h10'⟩⟩
    refine ⟨⟨hinv', hd', h1', by rw [hln', h.sl.linenoEq], by rw [hls', h.sl.lsEq],
      by rw [hinp', h.sl.inpEq], by rw [hmd', h.sl.modesEq], by rw [hmi', h.sl.modeIdxEq],
      by rw [hfl', h.sl.flEq], by rw [hsc', h.sl.scEq],
      by have := h.sl.curGe; omega, by have := h.baseGeLs; omega⟩,
      h.modes, h.baseGeLs, h.notFstr, h.stColEq, h.posGe0⟩

theorem TokScan.step_backup {s0 s_st s : TokState} {stBase k : Nat}
    (h : TokScan s0 s_st stBase (k + 1) s) (c : Int) (hc : c ≠ EOF) :
    TokScan s0 s_st stBase k (backupState c s) ∧ (backupState c s).cur < (backupState c s).inp := by
  have hbg : s_st.lineStart ≤ stBase + k := by have := h.baseGeLs; omega
  obtain ⟨hsl', hlt', _⟩ := h.sl.step_backup hbg c hc
  exact ⟨⟨hsl', h.modes, h.baseGeLs, h.notFstr, h.stColEq, h.posGe0⟩, hlt'⟩

/-! ### Numbers (`endNumber`, `decimalTail`, `radixDigits`, `exponentPart`, `fractionPart`, `numberBranch`) -/

/-- Either `done = E_OK` with `TokScan` at `stBase + k`, or `done ≠ E_OK` with `c = EOF` and `EmitReadyAt s0 1`. -/
def NumStep (s0 s_st : TokState) (stBase k : Nat) (c : Int) (s : TokState) : Prop :=
  (s.done = E_OK ∧ TokScan s0 s_st stBase k s ∧ c ≠ EOF ∧ (c ≠ 10 → s.cur < s.inp)) ∨
  (s.done ≠ E_OK ∧ c = EOF ∧ EmitReadyAt s0 1 s)

theorem NumStep.weaken {s0 s_st s : TokState} {stBase k1 k2 : Nat} {c : Int}
    (hle : k1 ≤ k2) (h : NumStep s0 s_st stBase k2 c s) : NumStep s0 s_st stBase k1 c s := by
  rcases h with ⟨hd, hts, hc, h10⟩ | h
  · exact Or.inl ⟨hd, hts.weaken hle, hc, h10⟩
  · exact Or.inr h

theorem TokScan.nextc_numStep {s0 s_st s : TokState} {stBase k : Nat} (hk : k ≥ 1)
    (h : TokScan s0 s_st stBase k s) (hlt : s.cur < s.inp) :
    let (c, s') := nextcS s
    NumStep s0 s_st stBase (k + 1) c s' := by
  have hst := h.step_nextc hlt
  generalize hns : nextcS s = r at hst ⊢
  obtain ⟨c, s'⟩ := r
  dsimp only at hst ⊢
  by_cases hd : s'.done = E_OK
  · obtain ⟨hts', hne, h10⟩ := hst.2.2 hd
    exact Or.inl ⟨hd, hts', hne, h10⟩
  · obtain ⟨hce, hr, _⟩ := hst.2.1 hd
    exact Or.inr ⟨hd, hce, hr.weaken (by omega)⟩

theorem TokScan.skipWhile_numStep (p : Int → Bool) (hp10 : p 10 = false) (hpEof : p EOF = false) :
    ∀ f {s0 s_st s : TokState} {stBase k : Nat}, k ≥ 1 →
      TokScan s0 s_st stBase k s → s.cur < s.inp →
      match skipWhile p f s with
      | .error r _ => ErrOnly r
      | .ok c s' => NumStep s0 s_st stBase (k + 1) c s'
  | 0, _, _, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, s0, s_st, s, stBase, k, hk, hts, hlt => by
    unfold skipWhile
    simp only [bind, EStateM.bind, nextc]
    have hns := hts.nextc_numStep hk hlt
    generalize hr : nextcS s = res at hns ⊢
    obtain ⟨c, s1⟩ := res
    dsimp only at hns ⊢
    by_cases hp : p c = true
    · simp only [hp, ↓reduceIte]
      rcases hns with ⟨_, hts1, _, h10⟩ | ⟨_, rfl, _⟩
      · have hne10 : c ≠ 10 := fun h => by subst h; simp [hp10] at hp
        have hrec := skipWhile_numStep p hp10 hpEof f (by omega : k + 1 ≥ 1) hts1 (h10 hne10)
        cases hsw : skipWhile p f s1 with
        | error r s' => rw [hsw] at hrec; exact hrec
        | ok c' s' => rw [hsw] at hrec; exact hrec.weaken (Nat.le_succ _)
      · simp [hpEof] at hp
    · simp only [hp, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
      exact hns

theorem endNumber_spec {α : Type} {s0 s_st s : TokState} {stBase : Nat} {c : Int}
    (h : NumStep s0 s_st stBase 2 c s) :
    match (endNumber c : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  unfold endNumber emit
  simp only [bind, EStateM.bind, backup_eq, get, getThe, MonadStateOf.get, EStateM.get,
    throw, throwThe, MonadExceptOf.throw, EStateM.throw]
  rcases h with ⟨_, hts, hc, _⟩ | ⟨_, rfl, hr⟩
  · obtain ⟨hts1, _⟩ := hts.step_backup c hc
    exact hts1.toReady.emitOk (by decide) (by decide)
  · simp only [backupState, bne_self_eq_false, Bool.false_eq_true, ↓reduceIte]
    exact hr.emitOk (by decide) (by decide)

theorem verifyEnd_endNumber_spec {α : Type} (kind : String) {s0 s_st s : TokState} {stBase : Nat} {c : Int}
    (h : NumStep s0 s_st stBase 2 c s) :
    match (do
        if !(← verifyEndOfNumber c kind) then (errTok : M Unit)
        (endNumber c : M α)) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  simp only [bind, EStateM.bind]
  rcases h with ⟨_, hts, hc, h10⟩ | ⟨hd, rfl, hr⟩
  · have hbg : s_st.lineStart ≤ stBase + 1 := by have := hts.baseGeLs; omega
    obtain ⟨b, s1, hrun, hinv1, hok1⟩ := verifyEndOfNumber_spec c kind hts.sl hbg hc h10
    rw [hrun]
    cases b with
    | false =>
      simp only [Bool.not_false, ↓reduceIte, errTok, emit0, throw, throwThe, MonadExceptOf.throw]
      exact emitOk_errOnly s0 s1 (Or.inr rfl)
    | true =>
      simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
        endNumber, emit, backup_eq, get, getThe, MonadStateOf.get, EStateM.get,
        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      obtain ⟨hdone1, hln1, hsc1, hmd1, hmi1, hcol1, hsl1_fn⟩ := hok1 rfl
      by_cases hd1 : s1.done = E_OK
      · have hts1 : TokScan s0 s_st stBase 2 s1 :=
          ⟨hsl1_fn hd1, hts.modes, hts.baseGeLs, hts.notFstr, hts.stColEq, hts.posGe0⟩
        obtain ⟨hts2, _⟩ := hts1.step_backup c hc
        exact hts2.toReady.emitOk (by decide) (by decide)
      · have hb := backupState_spec hinv1 c (fun _ hok => absurd hok hd1)
        have hcol_b : (backupState c s1).colOffset = s1.colOffset - 1 := (hb.2.2.2.2.2.2.2.2.2.2 hc).2.1
        have hcol_done : s1.done = E_COLUMNOVERFLOW := hdone1.resolve_left hd1
        have hr0 := hts.toReady
        have hr2 : EmitReadyAt s0 1 (backupState c s1) := by
          refine ⟨hb.1, hts.modes.of_eq (by rw [hb.2.2.2.2.2.1, hmd1, hts.sl.modesEq])
            (by rw [hb.2.2.2.2.2.2.1, hmi1, hts.sl.modeIdxEq]),
            ⟨by rw [hb.2.1, hcol_done]; decide, by rw [hb.2.1, hcol_done]; decide⟩, ?_,
            by rw [hb.2.2.1, hln1]; exact hr0.linePos,
            by rw [hb.2.2.2.2.2.2.2.2.1, hsc1]; exact hr0.stColNN,
            by rw [hb.2.2.1, hln1, hb.2.2.2.2.2.2.2.2.1, hsc1]; exact hr0.posGe0,
            by rw [hcol_b, hb.2.2.2.2.2.2.2.2.1, hsc1]; have := hr0.spanGe; omega⟩
          unfold TokState.mode; rw [hb.2.2.2.2.2.1, hmd1]; exact hr0.notFstr
        exact hr2.emitOk (by decide) (by decide)
  · have hrun : verifyEndOfNumber EOF kind s = .ok true s := by
      unfold verifyEndOfNumber
      simp only [bind, EStateM.bind, pure, EStateM.pure, get, getThe, MonadStateOf.get, EStateM.get,
        hr.inv.noExtra, Bool.false_eq_true, ↓reduceIte]
      have h1 : (EOF == 97) = false := by decide
      have h2 : (EOF == 101) = false := by decide
      have h3 : (EOF == 102) = false := by decide
      have h4 : (EOF == 105) = false := by decide
      have h5 : (EOF == 111) = false := by decide
      have h6 : (EOF == 110) = false := by decide
      have h7 : isIdChar EOF = false := by decide
      simp [h1, h2, h3, h4, h5, h6, h7, pure, EStateM.pure, bind, EStateM.bind]
    rw [hrun]
    simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
    exact endNumber_spec (α := α) (s_st := s_st) (stBase := stBase) (Or.inr ⟨hd, rfl, hr⟩)

private theorem bind_always_err {α β : Type} {s0 : TokState} {m : M α} {k : α → M β} {s : TokState}
    (h : match m s with | .ok _ _ => False | .error r s' => EmitOk s0 r s') :
    match EStateM.bind m k s with | .ok _ _ => False | .error r s' => EmitOk s0 r s' := by
  simp only [EStateM.bind]
  cases hm : m s with
  | ok a s1 => rw [hm] at h; exact False.elim h
  | error r s1 => rw [hm] at h; exact h

private theorem bind_err_only {α β : Type} {P : β → TokState → Prop}
    {m : M α} {k : α → M β} {s : TokState}
    (hm : match m s with
      | .error r _ => ErrOnly r
      | .ok a s' => match k a s' with | .error r _ => ErrOnly r | .ok b s'' => P b s'') :
    match EStateM.bind m k s with | .error r _ => ErrOnly r | .ok b s'' => P b s'' := by
  simp only [EStateM.bind]
  cases h : m s <;> rw [h] at hm <;> exact hm

theorem imaginaryPart_spec {α : Type} {s0 s_st s : TokState} {stBase : Nat}
    (hts : TokScan s0 s_st stBase 1 s) (hlt : s.cur < s.inp) :
    match (imaginaryPart : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  unfold imaginaryPart
  simp only [bind, EStateM.bind, nextc]
  have hns := hts.nextc_numStep (by omega) hlt
  generalize hr : nextcS s = res at hns ⊢
  obtain ⟨c, s1⟩ := res
  dsimp only at hns ⊢
  exact verifyEnd_endNumber_spec "imaginary" hns

theorem afterExponent_spec {α : Type} {s0 s_st s : TokState} {stBase : Nat} {c : Int}
    (h : NumStep s0 s_st stBase 2 c s) :
    match (afterExponent c : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  unfold afterExponent
  by_cases hj : (c == 106 || c == 74) = true
  · simp only [hj, ↓reduceIte]
    rcases h with ⟨_, hts, _, h10⟩ | ⟨_, rfl, _⟩
    · have hne10 : c ≠ 10 := by
        simp only [Bool.or_eq_true, beq_iff_eq] at hj; rcases hj with rfl | rfl <;> decide
      exact imaginaryPart_spec (hts.weaken (by omega)) (h10 hne10)
    · exfalso; revert hj; decide
  · simp only [hj, Bool.false_eq_true, ↓reduceIte]
    exact verifyEnd_endNumber_spec "decimal" h

theorem decimalTail_spec :
    ∀ f {s0 s_st s : TokState} {stBase k : Nat}, k ≥ 1 →
      TokScan s0 s_st stBase k s → s.cur < s.inp →
      match decimalTail f s with
      | .error r _ => ErrOnly r
      | .ok c s' => c = 0 ∨ NumStep s0 s_st stBase (k + 1) c s'
  | 0, _, _, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, s0, s_st, s, stBase, k, hk, hts, hlt => by
    unfold decimalTail
    simp only [bind, EStateM.bind]
    have hsw := hts.skipWhile_numStep isDigit (by decide) (by decide) (f + 1) hk hlt
    cases hr : skipWhile isDigit (f + 1) s with
    | error r s1 => rw [hr] at hsw; exact hsw
    | ok c s1 =>
      rw [hr] at hsw
      by_cases hu : (c != 95) = true
      · simp only [hu, ↓reduceIte, pure, EStateM.pure]; exact Or.inr hsw
      · simp only [hu, Bool.false_eq_true, ↓reduceIte, EStateM.bind, nextc]
        have hc95 : c = 95 := by simpa using hu
        rcases hsw with ⟨_, hts1, _, h10⟩ | ⟨_, hce, _⟩
        · have hne10 : c ≠ 10 := by omega
          have hns2 := hts1.nextc_numStep (by omega) (h10 hne10)
          generalize hr2 : nextcS s1 = res at hns2 ⊢
          obtain ⟨c2, s2⟩ := res
          dsimp only at hns2 ⊢
          by_cases hd : (!isDigit c2) = true
          · simp only [hd, ↓reduceIte, backup_eq, syntaxerror, modify, modifyGet,
              MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, pure, EStateM.pure]
            exact Or.inl rfl
          · simp only [hd, Bool.false_eq_true, ↓reduceIte]
            have hdig : isDigit c2 = true := by simpa using hd
            rcases hns2 with ⟨_, hts2, _, h10_2⟩ | ⟨_, rfl, _⟩
            · have hne10_2 : c2 ≠ 10 := fun h => by subst h; revert hdig; decide
              have hrec := decimalTail_spec f (by omega : k + 2 ≥ 1) hts2 (h10_2 hne10_2)
              cases hdt : decimalTail f s2 with
              | error r s3 => rw [hdt] at hrec; exact hrec
              | ok c3 s3 =>
                rw [hdt] at hrec
                rcases hrec with rfl | hns3
                · exact Or.inl rfl
                · exact Or.inr (hns3.weaken (by omega))
            · exfalso; revert hdig; decide
        · exfalso; rw [hce] at hc95; revert hc95; decide

private theorem verifyEnd_colOverflow_e {s : TokState} (hinv : TokInv s)
    (hcol : s.colOffset.toNat ≥ 2147483647) {e : Int} (he : e = 101 ∨ e = 69) :
    ∃ s', verifyEndOfNumber e "decimal" { s with done := E_COLUMNOVERFLOW } = .ok false s' := by
  have hnext : nextcS { s with done := E_COLUMNOVERFLOW, extraTokens := false } =
      (EOF, { s with done := E_COLUMNOVERFLOW, extraTokens := false }) := by
    unfold nextcS
    by_cases hci : (s.cur != s.inp) = true
    · simp only [hci, ↓reduceIte, nextcFast, hcol]
    · simp only [hci, Bool.false_eq_true, ↓reduceIte]
      have hne : (E_COLUMNOVERFLOW != E_OK) = true := by decide
      simp [hne]
  unfold verifyEndOfNumber
  simp only [bind, EStateM.bind, pure, EStateM.pure, get, getThe, MonadStateOf.get, EStateM.get,
    hinv.noExtra, Bool.false_eq_true, ↓reduceIte]
  rcases he with rfl | rfl
  · have h1 : ((101 : Int) == 97) = false := by decide
    have h2 : ((101 : Int) == 101) = true := by decide
    have h3 : (EOF == (108 : Int)) = false := by decide
    have h4 : (decide ((101 : Int) < 128) && isIdChar 101) = true := by decide
    simp only [h1, h2, Bool.false_eq_true, ↓reduceIte, lookahead, lookahead.go, bind, EStateM.bind, nextc]
    rw [hnext]
    simp only [h3, Bool.false_eq_true, ↓reduceIte, backup_eq, backupState, bne_self_eq_false,
      List.forM, h4, syntaxerror, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
      MonadState.modifyGet, pure, EStateM.pure]
    exact ⟨_, rfl⟩
  · have h1 : ((69 : Int) == 97) = false := by decide
    have h2 : ((69 : Int) == 101) = false := by decide
    have h3 : ((69 : Int) == 102) = false := by decide
    have h4 : ((69 : Int) == 105) = false := by decide
    have h5 : ((69 : Int) == 111) = false := by decide
    have h6 : ((69 : Int) == 110) = false := by decide
    have h7 : (decide ((69 : Int) < 128) && isIdChar 69) = true := by decide
    simp only [h1, h2, h3, h4, h5, h6, h7, Bool.false_eq_true, ↓reduceIte, backup_eq,
      syntaxerror, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
    exact ⟨_, rfl⟩

theorem exponentPart_spec {α : Type} (fuel : Nat) {s0 s_st s : TokState} {stBase : Nat} {e : Int}
    (hts : TokScan s0 s_st stBase 2 s) (hlt : s.cur < s.inp) (he : e = 101 ∨ e = 69) :
    match (exponentPart fuel e : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  unfold exponentPart
  simp only [bind, EStateM.bind, nextc]
  have hst1 := hts.step_nextc hlt
  have hnf_raw : nextcS s = nextcFast s := by
    unfold nextcS; simp [bne_iff_ne.mpr (by omega : s.cur ≠ s.inp)]
  have hnf1 := nextcFast_spec hts.sl.inv hts.sl.doneOk hlt
  rw [← hnf_raw] at hnf1
  generalize hr1 : nextcS s = res1 at hst1 hnf1 ⊢
  obtain ⟨c1, s1⟩ := res1
  dsimp only at hst1 hnf1 ⊢
  by_cases hpm : (c1 == 43 || c1 == 45) = true
  · simp only [hpm, ↓reduceIte, EStateM.bind, nextc]
    have hne10 : c1 ≠ 10 := by
      simp only [Bool.or_eq_true, beq_iff_eq] at hpm; rcases hpm with rfl | rfl <;> decide
    have hne_eof : c1 ≠ EOF := by
      simp only [Bool.or_eq_true, beq_iff_eq] at hpm; rcases hpm with rfl | rfl <;> decide
    have hd1 : s1.done = E_OK := by
      by_cases h : s1.done = E_OK; exact h
      exact absurd (hst1.2.1 h).1 hne_eof
    obtain ⟨hts1, _, h10_1⟩ := hst1.2.2 hd1
    have hst2 := hts1.step_nextc (h10_1 hne10)
    generalize hr2 : nextcS s1 = res2 at hst2 ⊢
    obtain ⟨c2, s2⟩ := res2
    dsimp only at hst2 ⊢
    by_cases hnd2 : (!isDigit c2) = true
    · simp only [hnd2, ↓reduceIte, EStateM.bind, backup_eq, errMsg, syntaxerror, emit0,
        modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      exact emitOk_errOnly s0 _ (Or.inr rfl)
    · simp only [hnd2, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
      have hdig2 : isDigit c2 = true := by simpa using hnd2
      have hne_eof2 : c2 ≠ EOF := fun h => by subst h; revert hdig2; decide
      have hne10_2 : c2 ≠ 10 := fun h => by subst h; revert hdig2; decide
      have hd2 : s2.done = E_OK := by
        by_cases h : s2.done = E_OK; exact h
        exact absurd (hst2.2.1 h).1 hne_eof2
      obtain ⟨hts2, _, h10_2⟩ := hst2.2.2 hd2
      have hdt := decimalTail_spec fuel (by omega : 4 ≥ 1) hts2 (h10_2 hne10_2)
      cases hr3 : decimalTail fuel s2 with
      | error r s3 => rw [hr3] at hdt; exact emitOk_errOnly s0 s3 hdt
      | ok c3 s3 =>
        rw [hr3] at hdt
        by_cases h0 : (c3 == 0) = true
        · simp only [h0, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact emitOk_errOnly s0 s3 (Or.inr rfl)
        · simp only [h0, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind]
          rcases hdt with rfl | hns3
          · exfalso; revert h0; decide
          · exact afterExponent_spec (hns3.weaken (by omega))
  · simp only [hpm, Bool.false_eq_true, ↓reduceIte]
    by_cases hnd1 : (!isDigit c1) = true
    · simp only [hnd1, ↓reduceIte, EStateM.bind, backup_eq]
      by_cases hd1 : s1.done = E_OK
      · obtain ⟨hts1, hne1, _⟩ := hst1.2.2 hd1
        obtain ⟨hts2, hlt2⟩ := hts1.step_backup c1 hne1
        have he_eof : e ≠ EOF := by rcases he with rfl | rfl <;> decide
        have he_10 : e ≠ 10 := by rcases he with rfl | rfl <;> decide
        have hve := verifyEnd_endNumber_spec (α := Unit) "decimal" (Or.inl ⟨hts2.sl.doneOk, hts2, he_eof, fun _ => hlt2⟩)
        cases hvn : verifyEndOfNumber e "decimal" (backupState c1 s1) with
        | error r s2 =>
          simp only [bind, EStateM.bind, hvn] at hve ⊢
          exact hve
        | ok b s2 =>
          cases b <;>
            simp only [bind, EStateM.bind, pure, EStateM.pure, hvn,
              Bool.not_false, Bool.not_true, Bool.false_eq_true, ↓reduceIte,
              errTok, emit0, endNumber, emit, backup_eq, get, getThe,
              MonadStateOf.get, EStateM.get, throw, throwThe, MonadExceptOf.throw,
              EStateM.throw] at hve ⊢ <;>
            exact hve
      · obtain ⟨rfl, _, rfl⟩ := hst1.2.1 hd1
        have hcol_ge : s.colOffset.toNat ≥ 2147483647 := by
          unfold nextcFast at hnf_raw
          rw [hnf_raw] at hr1
          split at hr1
          · assumption
          · simp only [Prod.mk.injEq] at hr1
            exfalso; exact hd1 (by rw [← hr1.2]; exact hts.sl.doneOk)
        have hbe : backupState EOF { s with done := E_COLUMNOVERFLOW } = { s with done := E_COLUMNOVERFLOW } := by
          simp [backupState]
        rw [hbe]
        obtain ⟨s', hv⟩ := verifyEnd_colOverflow_e hts.sl.inv hcol_ge he
        rw [hv]
        simp only [Bool.not_false, ↓reduceIte, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        exact emitOk_errOnly s0 s' (Or.inr rfl)
    · simp only [hnd1, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
      have hdig1 : isDigit c1 = true := by simpa using hnd1
      have hne_eof1 : c1 ≠ EOF := fun h => by subst h; revert hdig1; decide
      have hne10_1 : c1 ≠ 10 := fun h => by subst h; revert hdig1; decide
      have hd1 : s1.done = E_OK := by
        by_cases h : s1.done = E_OK; exact h
        exact absurd (hst1.2.1 h).1 hne_eof1
      obtain ⟨hts1, _, h10_1⟩ := hst1.2.2 hd1
      have hdt := decimalTail_spec fuel (by omega : 3 ≥ 1) hts1 (h10_1 hne10_1)
      cases hr3 : decimalTail fuel s1 with
      | error r s3 => rw [hr3] at hdt; exact emitOk_errOnly s0 s3 hdt
      | ok c3 s3 =>
        rw [hr3] at hdt
        by_cases h0 : (c3 == 0) = true
        · simp only [h0, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact emitOk_errOnly s0 s3 (Or.inr rfl)
        · simp only [h0, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind]
          rcases hdt with rfl | hns3
          · exfalso; revert h0; decide
          · exact afterExponent_spec (hns3.weaken (by omega))

theorem fractionPart_spec {α : Type} (fuel : Nat) {s0 s_st s : TokState} {stBase : Nat} {c : Int}
    (h : NumStep s0 s_st stBase 2 c s) :
    match (fractionPart fuel c : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  unfold fractionPart
  simp only [bind, EStateM.bind]
  have hstep : ∀ {c' : Int} {s' : TokState}, NumStep s0 s_st stBase 2 c' s' →
      match ((if c' == 101 || c' == 69 then exponentPart fuel c' else afterExponent c') : M α) s' with
      | .ok _ _ => False
      | .error r s'' => EmitOk s0 r s'' := by
    intro c' s' h'
    by_cases he : (c' == 101 || c' == 69) = true
    · simp only [he, ↓reduceIte]
      have he' : c' = 101 ∨ c' = 69 := by simpa using he
      rcases h' with ⟨_, hts', _, h10'⟩ | ⟨_, rfl, _⟩
      · exact exponentPart_spec fuel hts' (h10' (by rcases he' with rfl | rfl <;> decide)) he'
      · exfalso; rcases he' with h1 | h1 <;> revert h1 <;> decide
    · simp only [he, Bool.false_eq_true, ↓reduceIte]
      exact afterExponent_spec h'
  by_cases hd : isDigit c = true
  · simp only [hd, ↓reduceIte]
    rcases h with ⟨_, hts, _, h10⟩ | ⟨_, rfl, _⟩
    · have hne10 : c ≠ 10 := fun h => by subst h; revert hd; decide
      have hdt := decimalTail_spec fuel (by omega : 2 ≥ 1) hts (h10 hne10)
      cases hr : decimalTail fuel s with
      | error r s1 => rw [hr] at hdt; rw [estatem_bind_err hr]; exact emitOk_errOnly s0 s1 hdt
      | ok c1 s1 =>
        rw [hr] at hdt; rw [estatem_bind_ok hr]
        by_cases h0 : (c1 == 0) = true
        · simp only [h0, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact emitOk_errOnly s0 s1 (Or.inr rfl)
        · simp only [h0, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
          rcases hdt with rfl | hns1
          · exfalso; revert h0; decide
          · exact hstep (hns1.weaken (by omega))
    · exfalso; revert hd; decide
  · simp only [hd, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
    exact hstep h

private theorem radixBody_spec (fuel : Nat) (isD : Int → Bool) (h10 : isD 10 = false) (hEof : isD EOF = false)
    (kind : String) (reportDigit : Bool) :
    ∀ f {s0 s_st s : TokState} {stBase k : Nat} {c : Int}, k ≥ 1 →
      NumStep s0 s_st stBase (k + 1) c s →
      match radixDigits.radixBody fuel isD kind reportDigit f c s with
      | .error r _ => ErrOnly r
      | .ok c' s' => NumStep s0 s_st stBase (k + 1) c' s'
  | 0, _, _, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, s0, s_st, s, stBase, k, c, hk, hns => by
    unfold radixDigits.radixBody
    simp only [bind, EStateM.bind]
    have hstep2 : ∀ {c1 : Int} {s1 : TokState}, NumStep s0 s_st stBase (k + 1) c1 s1 →
        match ((do
          if !isD c1 then
            if reportDigit && isDigit c1 then
              errMsg s!"invalid digit '{chStr c1.toNat}' in {kind} literal"
            else do
              backup c1
              errMsg s!"invalid {kind} literal"
          let c2 ← skipWhile isD fuel
          if c2 == 95 then radixDigits.radixBody fuel isD kind reportDigit f c2 else return c2) : M Int) s1 with
        | .error r _ => ErrOnly r
        | .ok c' s' => NumStep s0 s_st stBase (k + 1) c' s' := by
      intro c1 s1 hns1
      simp only [bind, EStateM.bind]
      by_cases hnd : (!isD c1) = true
      · simp only [hnd, ↓reduceIte]
        by_cases hrep : (reportDigit && isDigit c1) = true
        · simp only [hrep, ↓reduceIte, EStateM.bind, errMsg, syntaxerror, emit0, modify, modifyGet,
            MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
            throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact Or.inr rfl
        · simp only [hrep, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq, errMsg, syntaxerror, emit0,
            modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
            throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact Or.inr rfl
      · simp only [hnd, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
        have hd1 : isD c1 = true := by simpa using hnd
        rcases hns1 with ⟨_, hts1, _, h10_1⟩ | ⟨_, rfl, _⟩
        · have hne10 : c1 ≠ 10 := fun h => by subst h; simp [h10] at hd1
          have hsw := hts1.skipWhile_numStep isD h10 hEof fuel (by omega) (h10_1 hne10)
          cases hr : skipWhile isD fuel s1 with
          | error r s2 => rw [hr] at hsw; exact hsw
          | ok c2 s2 =>
            rw [hr] at hsw
            by_cases hu : (c2 == 95) = true
            · simp only [hu, ↓reduceIte]
              exact radixBody_spec fuel isD h10 hEof kind reportDigit f hk (hsw.weaken (Nat.le_succ _))
            · simp only [hu, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
              exact hsw.weaken (Nat.le_succ _)
        · exfalso; simp [hEof] at hd1
    by_cases hu : (c == 95) = true
    · simp only [hu, ↓reduceIte, EStateM.bind, nextc]
      have hc95 : c = 95 := by simpa using hu
      rcases hns with ⟨_, hts, _, h10_0⟩ | ⟨_, hce, _⟩
      · have hns1 := hts.nextc_numStep (by omega) (h10_0 (by omega))
        generalize hr1 : nextcS s = res at hns1 ⊢
        obtain ⟨c1, s1⟩ := res
        dsimp only at hns1 ⊢
        exact hstep2 (hns1.weaken (Nat.le_succ _))
      · exfalso; rw [hce] at hc95; revert hc95; decide
    · simp only [hu, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
      exact hstep2 hns

theorem radixDigits_spec (fuel : Nat) (isD : Int → Bool) (h10 : isD 10 = false) (hEof : isD EOF = false)
    (kind : String) (reportDigit : Bool) :
    ∀ f {s0 s_st s : TokState} {stBase k : Nat}, k ≥ 1 →
      TokScan s0 s_st stBase k s → s.cur < s.inp →
      match radixDigits fuel isD kind reportDigit f s with
      | .error r _ => ErrOnly r
      | .ok c s' => NumStep s0 s_st stBase (k + 1) c s'
  | 0, _, _, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, s0, s_st, s, stBase, k, hk, hts, hlt => by
    unfold radixDigits
    simp only [bind, EStateM.bind, nextc]
    have hns := hts.nextc_numStep hk hlt
    generalize hr : nextcS s = res at hns ⊢
    obtain ⟨c, s1⟩ := res
    dsimp only at hns ⊢
    exact radixBody_spec fuel isD h10 hEof kind reportDigit f hk hns

private theorem numberBranch_zeros_spec :
    ∀ f {s0 s_st s : TokState} {stBase : Nat} {c : Int},
      NumStep s0 s_st stBase 2 c s →
      match numberBranch.zeros f c s with
      | .error r _ => ErrOnly r
      | .ok c' s' => NumStep s0 s_st stBase 2 c' s'
  | 0, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, s0, s_st, s, stBase, c, hns => by
    unfold numberBranch.zeros
    simp only [bind, EStateM.bind]
    have hstep : ∀ {c1 : Int} {s1 : TokState}, NumStep s0 s_st stBase 2 c1 s1 →
        match ((do
          if c1 != 48 then return c1
          let c2 ← nextc
          numberBranch.zeros f c2) : M Int) s1 with
        | .error r _ => ErrOnly r
        | .ok c' s' => NumStep s0 s_st stBase 2 c' s' := by
      intro c1 s1 hns1
      simp only [bind, EStateM.bind]
      by_cases hne0 : (c1 != 48) = true
      · simp only [hne0, ↓reduceIte, pure, EStateM.pure]; exact hns1
      · simp only [hne0, Bool.false_eq_true, ↓reduceIte, EStateM.bind, nextc]
        have hc48 : c1 = 48 := by simpa using hne0
        rcases hns1 with ⟨_, hts1, _, h10_1⟩ | ⟨_, hce, _⟩
        · have hns2 := hts1.nextc_numStep (by omega) (h10_1 (by omega))
          generalize hr2 : nextcS s1 = res at hns2 ⊢
          obtain ⟨c2, s2⟩ := res
          dsimp only at hns2 ⊢
          exact numberBranch_zeros_spec f (hns2.weaken (Nat.le_succ _))
        · exfalso; rw [hce] at hc48; revert hc48; decide
    by_cases hu : (c == 95) = true
    · simp only [hu, ↓reduceIte, EStateM.bind, nextc]
      have hc95 : c = 95 := by simpa using hu
      rcases hns with ⟨_, hts, _, h10⟩ | ⟨_, hce, _⟩
      · have hns1 := hts.nextc_numStep (by omega) (h10 (by omega))
        generalize hr1 : nextcS s = res at hns1 ⊢
        obtain ⟨c1, s1⟩ := res
        dsimp only at hns1 ⊢
        by_cases hnd : (!isDigit c1) = true
        · simp only [hnd, ↓reduceIte, EStateM.bind, backup_eq, errMsg, syntaxerror, emit0,
            modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
            throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact Or.inr rfl
        · simp only [hnd, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
          exact hstep (hns1.weaken (Nat.le_succ _))
      · exfalso; rw [hce] at hc95; revert hc95; decide
    · simp only [hu, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
      exact hstep hns

theorem numberBranch_spec {α : Type} (c : Int) (fuel : Nat) {s0 s_st s : TokState} {stBase : Nat}
    (hts : TokScan s0 s_st stBase 1 s) (hlt : s.cur < s.inp) :
    match (numberBranch c fuel : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  unfold numberBranch
  by_cases h0 : (c == 48) = true
  · simp only [h0, ↓reduceIte, bind, EStateM.bind, nextc]
    have hns1 := hts.nextc_numStep (by omega) hlt
    generalize hr1 : nextcS s = res1 at hns1 ⊢
    obtain ⟨c1, s1⟩ := res1
    dsimp only at hns1 ⊢
    by_cases hx : (c1 == 120 || c1 == 88) = true
    · simp only [hx, ↓reduceIte]
      rcases hns1 with ⟨_, hts1, _, h10⟩ | ⟨_, rfl, _⟩
      · have hne10 : c1 ≠ 10 := by
          simp only [Bool.or_eq_true, beq_iff_eq] at hx; rcases hx with rfl | rfl <;> decide
        have hrd := radixDigits_spec fuel isXDigit (by decide) (by decide) "hexadecimal" false fuel (by omega) hts1 (h10 hne10)
        cases hr2 : radixDigits fuel isXDigit "hexadecimal" false fuel s1 with
        | error r s2 => rw [hr2] at hrd; rw [estatem_bind_err hr2]; exact emitOk_errOnly s0 s2 hrd
        | ok c2 s2 => rw [hr2] at hrd; rw [estatem_bind_ok hr2]; exact verifyEnd_endNumber_spec "hexadecimal" (hrd.weaken (Nat.le_succ _))
      · exfalso; revert hx; decide
    · simp only [hx, Bool.false_eq_true, ↓reduceIte]
      by_cases ho : (c1 == 111 || c1 == 79) = true
      · simp only [ho, ↓reduceIte]
        rcases hns1 with ⟨_, hts1, _, h10⟩ | ⟨_, rfl, _⟩
        · have hne10 : c1 ≠ 10 := by
            simp only [Bool.or_eq_true, beq_iff_eq] at ho; rcases ho with rfl | rfl <;> decide
          have hrd := radixDigits_spec fuel (fun c => 48 ≤ c && c < 56) (by decide) (by decide) "octal" true fuel (by omega) hts1 (h10 hne10)
          cases hr2 : radixDigits fuel (fun c => 48 ≤ c && c < 56) "octal" true fuel s1 with
          | error r s2 => rw [hr2] at hrd; rw [estatem_bind_err hr2]; exact emitOk_errOnly s0 s2 hrd
          | ok c2 s2 =>
            rw [hr2] at hrd; rw [estatem_bind_ok hr2]
            by_cases hdig : isDigit c2 = true
            · simp only [hdig, ↓reduceIte, EStateM.bind, errMsg, syntaxerror, emit0, modify, modifyGet,
                MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                throw, throwThe, MonadExceptOf.throw, EStateM.throw]
              exact emitOk_errOnly s0 _ (Or.inr rfl)
            · simp only [hdig, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
              exact verifyEnd_endNumber_spec "octal" (hrd.weaken (Nat.le_succ _))
        · exfalso; revert ho; decide
      · simp only [ho, Bool.false_eq_true, ↓reduceIte]
        by_cases hb : (c1 == 98 || c1 == 66) = true
        · simp only [hb, ↓reduceIte]
          rcases hns1 with ⟨_, hts1, _, h10⟩ | ⟨_, rfl, _⟩
          · have hne10 : c1 ≠ 10 := by
              simp only [Bool.or_eq_true, beq_iff_eq] at hb; rcases hb with rfl | rfl <;> decide
            have hrd := radixDigits_spec fuel (fun c => c == 48 || c == 49) (by decide) (by decide) "binary" true fuel (by omega) hts1 (h10 hne10)
            cases hr2 : radixDigits fuel (fun c => c == 48 || c == 49) "binary" true fuel s1 with
            | error r s2 => rw [hr2] at hrd; rw [estatem_bind_err hr2]; exact emitOk_errOnly s0 s2 hrd
            | ok c2 s2 =>
              rw [hr2] at hrd; rw [estatem_bind_ok hr2]
              by_cases hdig : isDigit c2 = true
              · simp only [hdig, ↓reduceIte, EStateM.bind, errMsg, syntaxerror, emit0, modify, modifyGet,
                  MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                  throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                exact emitOk_errOnly s0 _ (Or.inr rfl)
              · simp only [hdig, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
                exact verifyEnd_endNumber_spec "binary" (hrd.weaken (Nat.le_succ _))
          · exfalso; revert hb; decide
        · simp only [hb, Bool.false_eq_true, ↓reduceIte]
          have hz := numberBranch_zeros_spec fuel hns1
          cases hrz : numberBranch.zeros fuel c1 s1 with
          | error r s2 => rw [hrz] at hz; rw [estatem_bind_err hrz]; exact emitOk_errOnly s0 s2 hz
          | ok c2 s2 =>
            rw [hrz] at hz; rw [estatem_bind_ok hrz]
            simp only [get, getThe, MonadStateOf.get, EStateM.get, EStateM.bind]
            have htail : ∀ {c3 : Int} {s3 : TokState} (nz : Bool), NumStep s0 s_st stBase 2 c3 s3 →
                match ((do
                  if c3 == 46 then do
                    let c4 ← nextc
                    fractionPart fuel c4
                  else if c3 == 101 || c3 == 69 then exponentPart fuel c3
                  else if c3 == 106 || c3 == 74 then imaginaryPart
                  else do
                    if nz && !(← get).extraTokens then do
                      backup c3
                      let s ← get
                      let t ← syntaxerrorKnownRange ((s.start.getD 0 : Int) + 1 - (s.lineStart : Int))
                        ((s2.cur : Int) - (s.lineStart : Int))
                        ("leading zeros in decimal integer literals are not permitted; "
                          ++ "use an 0o prefix for octal integers")
                      emit0 t
                    if !(← verifyEndOfNumber c3 "decimal") then errTok
                    endNumber c3) : M α) s3 with
                | .ok _ _ => False
                | .error r s' => EmitOk s0 r s' := by
              intro c3 s3 nz hns3
              simp only [bind, EStateM.bind]
              by_cases hdot : (c3 == 46) = true
              · simp only [hdot, ↓reduceIte, EStateM.bind, nextc]
                have hc46 : c3 = 46 := by simpa using hdot
                rcases hns3 with ⟨_, hts3, _, h10_3⟩ | ⟨_, hce, _⟩
                · have hns4 := hts3.nextc_numStep (by omega) (h10_3 (by omega))
                  generalize hr4 : nextcS s3 = res4 at hns4 ⊢
                  obtain ⟨c4, s4⟩ := res4
                  dsimp only at hns4 ⊢
                  exact fractionPart_spec fuel (hns4.weaken (Nat.le_succ _))
                · exfalso; rw [hce] at hc46; revert hc46; decide
              · simp only [hdot, Bool.false_eq_true, ↓reduceIte]
                by_cases he : (c3 == 101 || c3 == 69) = true
                · simp only [he, ↓reduceIte]
                  have he' : c3 = 101 ∨ c3 = 69 := by simpa using he
                  rcases hns3 with ⟨_, hts3, _, h10_3⟩ | ⟨_, rfl, _⟩
                  · exact exponentPart_spec fuel hts3 (h10_3 (by rcases he' with rfl | rfl <;> decide)) he'
                  · exfalso; rcases he' with h1 | h1 <;> revert h1 <;> decide
                · simp only [he, Bool.false_eq_true, ↓reduceIte]
                  by_cases hj : (c3 == 106 || c3 == 74) = true
                  · simp only [hj, ↓reduceIte]
                    rcases hns3 with ⟨_, hts3, _, h10_3⟩ | ⟨_, rfl, _⟩
                    · have hne10 : c3 ≠ 10 := by
                        simp only [Bool.or_eq_true, beq_iff_eq] at hj; rcases hj with rfl | rfl <;> decide
                      exact imaginaryPart_spec (hts3.weaken (by omega)) (h10_3 hne10)
                    · exfalso; revert hj; decide
                  · simp only [hj, Bool.false_eq_true, ↓reduceIte, get, getThe, MonadStateOf.get, EStateM.get, EStateM.bind]
                    by_cases hnz : (nz && !s3.extraTokens) = true
                    · simp only [hnz, ↓reduceIte, EStateM.bind, backup_eq, syntaxerrorKnownRange, emit0,
                        modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
                        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                      exact emitOk_errOnly s0 _ (Or.inr rfl)
                    · simp only [hnz, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
                      exact verifyEnd_endNumber_spec "decimal" hns3
            by_cases hdig2 : isDigit c2 = true
            · simp only [hdig2, ↓reduceIte]
              rcases hz with ⟨_, hts2, _, h10_2⟩ | ⟨_, rfl, _⟩
              · have hne10 : c2 ≠ 10 := fun h => by subst h; revert hdig2; decide
                have hdt := decimalTail_spec fuel (by omega : 2 ≥ 1) hts2 (h10_2 hne10)
                cases hrdt : decimalTail fuel s2 with
                | error r s3 => rw [hrdt] at hdt; rw [estatem_bind_err hrdt]; exact emitOk_errOnly s0 s3 hdt
                | ok c3 s3 =>
                  rw [hrdt] at hdt; rw [estatem_bind_ok hrdt]
                  by_cases hc0 : (c3 == 0) = true
                  · simp only [hc0, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
                    exact emitOk_errOnly s0 s3 (Or.inr rfl)
                  · simp only [hc0, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
                    rcases hdt with rfl | hns3
                    · exfalso; revert hc0; decide
                    · exact htail true (hns3.weaken (Nat.le_succ _))
              · exfalso; revert hdig2; decide
            · simp only [hdig2, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
              exact htail false hz
  · simp only [h0, Bool.false_eq_true, ↓reduceIte, bind, EStateM.bind]
    have hdt := decimalTail_spec fuel (by omega : 1 ≥ 1) hts hlt
    cases hr1 : decimalTail fuel s with
    | error r s1 => rw [hr1] at hdt; exact emitOk_errOnly s0 s1 hdt
    | ok c1 s1 =>
      rw [hr1] at hdt
      by_cases hc0 : (c1 == 0) = true
      · simp only [hc0, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        exact emitOk_errOnly s0 s1 (Or.inr rfl)
      · simp only [hc0, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind]
        rcases hdt with rfl | hns1
        · exfalso; revert hc0; decide
        · by_cases hdot : (c1 == 46) = true
          · simp only [hdot, ↓reduceIte, EStateM.bind, nextc]
            have hc46 : c1 = 46 := by simpa using hdot
            rcases hns1 with ⟨_, hts1, _, h10_1⟩ | ⟨_, hce, _⟩
            · have hns2 := hts1.nextc_numStep (by omega) (h10_1 (by omega))
              generalize hr2 : nextcS s1 = res2 at hns2 ⊢
              obtain ⟨c2, s2⟩ := res2
              dsimp only at hns2 ⊢
              exact fractionPart_spec fuel (hns2.weaken (Nat.le_succ _))
            · exfalso; rw [hce] at hc46; revert hc46; decide
          · simp only [hdot, Bool.false_eq_true, ↓reduceIte]
            by_cases he : (c1 == 101 || c1 == 69) = true
            · simp only [he, ↓reduceIte]
              have he' : c1 = 101 ∨ c1 = 69 := by simpa using he
              rcases hns1 with ⟨_, hts1, _, h10_1⟩ | ⟨_, rfl, _⟩
              · exact exponentPart_spec fuel hts1 (h10_1 (by rcases he' with rfl | rfl <;> decide)) he'
              · exfalso; rcases he' with h1 | h1 <;> revert h1 <;> decide
            · simp only [he, Bool.false_eq_true, ↓reduceIte]
              exact afterExponent_spec hns1

/-! ### Strings (`stringBody`, `letterQuote`, `fStringQuote`) -/

theorem stringBody_spec (quote quoteSize : Int) :
    ∀ f endQuoteSize hasEscaped (s : TokState),
      TokInv s → ModesInv s → DoneSafe s →
      match stringBody quote quoteSize f endQuoteSize hasEscaped s with
      | .error r _ => ErrOnly r
      | .ok () s' =>
        TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
        s'.firstLineno = s.firstLineno ∧ s'.startingColOffset = s.startingColOffset ∧
        posLe s.lineno s.colOffset s'.lineno s'.colOffset
  | 0, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, endQuoteSize, hasEscaped, s, hinv, hmod, hds => by
    unfold stringBody
    by_cases heq : (endQuoteSize == quoteSize) = true
    · simp only [heq, ↓reduceIte, pure, EStateM.pure]
      exact ⟨hinv, hmod, hds, trivial, trivial, trivial, trivial, posLe_refl _ _⟩
    · simp only [heq, Bool.false_eq_true, ↓reduceIte, bind, EStateM.bind, nextc, get, getThe,
        MonadStateOf.get, EStateM.get]
      have hn1 := nextcS_spec hinv
      have hds1 := nextcS_doneSafe hinv hds
      generalize hr1 : nextcS s = res1 at hn1 hds1 ⊢
      obtain ⟨c, s1⟩ := res1
      dsimp only at hn1 hds1 ⊢
      obtain ⟨hinv1, hle1, _, hmd1, hmi1, hfl1, hsc1, _, _, _⟩ := hn1
      obtain ⟨hds1, _⟩ := hds1
      have hmod1 : ModesInv s1 := hmod.of_eq hmd1 hmi1
      by_cases herr : (s1.done == E_ERROR) = true
      · simp only [herr, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        exact Or.inr rfl
      · simp only [herr, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
        by_cases hdec : (s1.done == E_DECODE) = true
        · simp only [hdec, ↓reduceIte]
          exact ⟨hinv1, hmod1, hds1, hmd1, hmi1, hfl1, hsc1, hle1⟩
        · simp only [hdec, Bool.false_eq_true, ↓reduceIte]
          by_cases hterm : (c == EOF || (quoteSize == 1 && c == 10)) = true
          · simp only [hterm, ↓reduceIte, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
              EStateM.modifyGet, MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get]
            let s2 : TokState := { s1 with cur := s1.start.getD 0 + 1, lineStart := s1.multiLineStart, lineno := s1.firstLineno }
            by_cases hinf : s2.insideFString = true
            · have hinf' := hinf; dsimp only [s2] at hinf'
              simp only [hinf', ↓reduceIte]
              by_cases hmq : ((s2.mode.quote : Int) == quote && (s2.mode.quoteSize : Int) == quoteSize) = true
              · have hmq' := hmq; dsimp only [s2] at hmq'
                simp only [hmq', ↓reduceIte]
                cases hln : ((s1.parenstack.getD (s2.mode.curlyDepth - s2.mode.curlyExprStart - 1).toNat (0, 0, 0)).2.1 != s1.firstLineno) <;>
                  simp [hln, s2, errMsg, syntaxerror, emit0, modify, modifyGet, MonadStateOf.modifyGet,
                    EStateM.modifyGet, MonadState.modifyGet, throw, throwThe, MonadExceptOf.throw,
                    EStateM.throw, bind, EStateM.bind, pure, EStateM.pure, ErrOnly]
              · have hmq' := hmq; dsimp only [s2] at hmq'
                simp only [hmq', Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
                by_cases hq3 : (quoteSize == 3) = true
                · simp only [hq3, ↓reduceIte, syntaxerror, modify, modifyGet, MonadStateOf.modifyGet,
                    EStateM.modifyGet, MonadState.modifyGet, EStateM.bind, pure, EStateM.pure]
                  cases hc10 : (c != 10) <;>
                    simp [hc10, errTok, emit0, EStateM.modifyGet, throw, throwThe, MonadExceptOf.throw, EStateM.throw,
                      bind, EStateM.bind, pure, EStateM.pure, ErrOnly]
                · simp only [hq3, Bool.false_eq_true, ↓reduceIte]
                  cases hesc : hasEscaped <;>
                    simp only [hesc, Bool.false_eq_true, ↓reduceIte, syntaxerror, modify, modifyGet,
                      MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, EStateM.bind, pure, EStateM.pure] <;>
                    (cases hc10 : (c != 10) <;>
                      simp [hc10, errTok, emit0, EStateM.modifyGet, throw, throwThe, MonadExceptOf.throw, EStateM.throw,
                        bind, EStateM.bind, pure, EStateM.pure, ErrOnly])
            · have hinf' := hinf; dsimp only [s2] at hinf'
              simp only [hinf', Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
              by_cases hq3 : (quoteSize == 3) = true
              · simp only [hq3, ↓reduceIte, syntaxerror, modify, modifyGet, MonadStateOf.modifyGet,
                  EStateM.modifyGet, MonadState.modifyGet, EStateM.bind, pure, EStateM.pure]
                cases hc10 : (c != 10) <;>
                  simp [hc10, errTok, emit0, EStateM.modifyGet, throw, throwThe, MonadExceptOf.throw, EStateM.throw,
                    bind, EStateM.bind, pure, EStateM.pure, ErrOnly]
              · simp only [hq3, Bool.false_eq_true, ↓reduceIte]
                cases hesc : hasEscaped <;>
                  simp only [hesc, Bool.false_eq_true, ↓reduceIte, syntaxerror, modify, modifyGet,
                    MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet, EStateM.bind, pure, EStateM.pure] <;>
                  (cases hc10 : (c != 10) <;>
                    simp [hc10, errTok, emit0, EStateM.modifyGet, throw, throwThe, MonadExceptOf.throw, EStateM.throw,
                      bind, EStateM.bind, pure, EStateM.pure, ErrOnly])
          · simp only [hterm, Bool.false_eq_true, ↓reduceIte]
            by_cases hq : (c == quote) = true
            · simp only [hq, ↓reduceIte]
              have hrec := stringBody_spec quote quoteSize f (endQuoteSize + 1) hasEscaped s1 hinv1 hmod1 hds1
              cases hsb : stringBody quote quoteSize f (endQuoteSize + 1) hasEscaped s1 with
              | error r s' => rw [hsb] at hrec; exact hrec
              | ok _ s' =>
                rw [hsb] at hrec
                obtain ⟨hi', hm', hds', hmd', hmi', hfl', hsc', hle'⟩ := hrec
                exact ⟨hi', hm', hds', by rw [hmd', hmd1], by rw [hmi', hmi1],
                  by rw [hfl', hfl1], by rw [hsc', hsc1], posLe_trans hle1 hle'⟩
            · simp only [hq, Bool.false_eq_true, ↓reduceIte]
              by_cases hbs : (c == 92) = true
              · simp only [hbs, ↓reduceIte, EStateM.bind, nextc]
                have hn2 := nextcS_spec hinv1
                have hds2 := nextcS_doneSafe hinv1 hds1
                generalize hr2 : nextcS s1 = res2 at hn2 hds2 ⊢
                obtain ⟨c2, s2⟩ := res2
                dsimp only at hn2 hds2 ⊢
                obtain ⟨hinv2, hle2, _, hmd2, hmi2, hfl2, hsc2, _, _, _⟩ := hn2
                obtain ⟨hds2, _⟩ := hds2
                have hmod2 : ModesInv s2 := hmod1.of_eq hmd2 hmi2
                by_cases hcr : (c2 == 13) = true
                · simp only [hcr, ↓reduceIte, EStateM.bind, nextc]
                  have hn3 := nextcS_spec hinv2
                  have hds3 := nextcS_doneSafe hinv2 hds2
                  generalize hr3 : nextcS s2 = res3 at hn3 hds3 ⊢
                  obtain ⟨_, s3⟩ := res3
                  dsimp only at hn3 hds3 ⊢
                  obtain ⟨hinv3, hle3, _, hmd3, hmi3, hfl3, hsc3, _, _, _⟩ := hn3
                  obtain ⟨hds3, _⟩ := hds3
                  have hmod3 : ModesInv s3 := hmod2.of_eq hmd3 hmi3
                  have hrec := stringBody_spec quote quoteSize f 0 (hasEscaped || c2 == quote) s3 hinv3 hmod3 hds3
                  cases hsb : stringBody quote quoteSize f 0 (hasEscaped || c2 == quote) s3 with
                  | error r s' => rw [hsb] at hrec; exact hrec
                  | ok _ s' =>
                    rw [hsb] at hrec
                    obtain ⟨hi', hm', hds', hmd', hmi', hfl', hsc', hle'⟩ := hrec
                    exact ⟨hi', hm', hds', by rw [hmd', hmd3, hmd2, hmd1], by rw [hmi', hmi3, hmi2, hmi1],
                      by rw [hfl', hfl3, hfl2, hfl1], by rw [hsc', hsc3, hsc2, hsc1],
                      posLe_trans (posLe_trans hle1 (posLe_trans hle2 hle3)) hle'⟩
                · simp only [hcr, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
                  have hrec := stringBody_spec quote quoteSize f 0 (hasEscaped || c2 == quote) s2 hinv2 hmod2 hds2
                  cases hsb : stringBody quote quoteSize f 0 (hasEscaped || c2 == quote) s2 with
                  | error r s' => rw [hsb] at hrec; exact hrec
                  | ok _ s' =>
                    rw [hsb] at hrec
                    obtain ⟨hi', hm', hds', hmd', hmi', hfl', hsc', hle'⟩ := hrec
                    exact ⟨hi', hm', hds', by rw [hmd', hmd2, hmd1], by rw [hmi', hmi2, hmi1],
                      by rw [hfl', hfl2, hfl1], by rw [hsc', hsc2, hsc1],
                      posLe_trans (posLe_trans hle1 hle2) hle'⟩
              · simp only [hbs, Bool.false_eq_true, ↓reduceIte]
                have hrec := stringBody_spec quote quoteSize f 0 hasEscaped s1 hinv1 hmod1 hds1
                cases hsb : stringBody quote quoteSize f 0 hasEscaped s1 with
                | error r s' => rw [hsb] at hrec; exact hrec
                | ok _ s' =>
                  rw [hsb] at hrec
                  obtain ⟨hi', hm', hds', hmd', hmi', hfl', hsc', hle'⟩ := hrec
                  exact ⟨hi', hm', hds', by rw [hmd', hmd1], by rw [hmi', hmi1],
                    by rw [hfl', hfl1], by rw [hsc', hsc1], posLe_trans hle1 hle'⟩

theorem letterQuote_spec {α : Type} (c : Int) (fuel : Nat) {s0 s_st s : TokState} {stBase : Nat}
    (hts : TokScan s0 s_st stBase 1 s) (hlt : s.cur < s.inp) (hq : c = 34 ∨ c = 39) :
    match (letterQuote c fuel : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  have hc_eof : c ≠ EOF := by rcases hq with rfl | rfl <;> decide
  have hc_10 : c ≠ 10 := by rcases hq with rfl | rfl <;> decide
  unfold letterQuote
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet, nextc]
  let s1 := { s with firstLineno := s.lineno, multiLineStart := s.lineStart }
  have hts1 : TokScan s0 { s_st with firstLineno := s.lineno } stBase 1 s1 := by
    refine ⟨⟨⟨hts.sl.inv.endsNL, hts.sl.inv.noExtra, hts.sl.inv.noTypeComments, hts.sl.inv.noReadline,
      hts.sl.inv.noPrompt, hts.sl.inv.linenoNN, hts.sl.inv.ok⟩, hts.sl.doneOk, hts.sl.linePos,
      hts.sl.linenoEq, hts.sl.lsEq, hts.sl.inpEq, hts.sl.modesEq, hts.sl.modeIdxEq, rfl,
      hts.sl.scEq, hts.sl.curGe, hts.sl.baseGeLs⟩, hts.modes.of_eq rfl rfl, hts.baseGeLs,
      hts.notFstr, hts.stColEq, hts.posGe0⟩
  have hfinish : ∀ (qs eqs : Int) (s_mid : TokState),
      EmitReadyAt s0 1 s_mid → s_mid.firstLineno = s_mid.lineno →
      match (EStateM.bind (stringBody c qs fuel eqs false) (fun _ =>
        EStateM.bind EStateM.get fun s => emit TokKind.STRING.num (s.start.getD 0) s.cur) s_mid : EStateM.Result Ret TokState α) with
      | .ok _ _ => False
      | .error r s' => EmitOk s0 r s' := by
    intro qs eqs s_mid hr hfl
    simp only [EStateM.bind, EStateM.get, emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
    have hsb := stringBody_spec c qs fuel eqs false s_mid hr.inv hr.modes hr.doneSafe
    cases hrun : stringBody c qs fuel eqs false s_mid with
    | error r s' => rw [hrun] at hsb; exact emitOk_errOnly s0 s' hsb
    | ok _ s' =>
      rw [hrun] at hsb
      obtain ⟨hi', hm', hds', hmd', _, hfl', hsc', hle'⟩ := hsb
      have hnotF : s'.mode.fstringMode = false := by unfold TokState.mode; rw [hmd']; exact hr.notFstr
      have hlt_mid : posLt s_mid.firstLineno s_mid.startingColOffset s_mid.lineno s_mid.colOffset :=
        Or.inr ⟨hfl, by have := hr.spanGe; omega⟩
      have hlt' : posLt s'.firstLineno s'.startingColOffset s'.lineno s'.colOffset := by
        rw [hfl', hsc']; exact posLt_le_trans hlt_mid hle'
      exact emitOk_str ⟨hi', hm', hds', fun hf => by simp [hnotF] at hf⟩
        (by rw [hfl', hsc', hfl]; exact hr.posGe0)
        (by rw [hfl', hfl]; exact hr.linePos)
        (by rw [hsc']; exact hr.stColNN)
        (posLt_imp_le hlt') (fun _ => hlt') (by decide)
  have hst2 := hts1.step_nextc hlt
  generalize hr2 : nextcS s1 = res2 at hst2 ⊢
  obtain ⟨c2, s2⟩ := res2
  dsimp only at hst2 ⊢
  by_cases hq2 : (c2 == c) = true
  · simp only [hq2, ↓reduceIte, EStateM.bind, nextc]
    have hc2 : c2 = c := by simpa using hq2
    have hd2 : s2.done = E_OK := by
      by_cases h : s2.done = E_OK; exact h
      exact absurd (hst2.2.1 h).1 (by rw [hc2]; exact hc_eof)
    obtain ⟨hts2, _, h10_2⟩ := hst2.2.2 hd2
    have hst3 := hts2.step_nextc (h10_2 (by rw [hc2]; exact hc_10))
    generalize hr3 : nextcS s2 = res3 at hst3 ⊢
    obtain ⟨c3, s3⟩ := res3
    dsimp only at hst3 ⊢
    by_cases hq3 : (c3 == c) = true
    · have hne3 : (c3 != c) = false := by simp [bne, hq3]
      simp only [hq3, ↓reduceIte, pure, EStateM.pure, EStateM.bind, hne3, Bool.false_eq_true,
        get, getThe, MonadStateOf.get]
      have hc3 : c3 = c := by simpa using hq3
      have hd3 : s3.done = E_OK := by
        by_cases h : s3.done = E_OK; exact h
        exact absurd (hst3.2.1 h).1 (by rw [hc3]; exact hc_eof)
      obtain ⟨hts3, _, _⟩ := hst3.2.2 hd3
      exact hfinish 3 0 s3 (hts3.toReady.weaken (by omega))
        (by rw [hts3.sl.flEq, hts3.sl.linenoEq, hts.sl.linenoEq])
    · have hne3 : (c3 != c) = true := by simpa [bne] using hq3
      simp only [hq3, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, hne3, backup_eq,
        get, getThe, MonadStateOf.get]
      by_cases hd3 : s3.done = E_OK
      · obtain ⟨hts3, hne_eof3, _⟩ := hst3.2.2 hd3
        obtain ⟨hts4, _⟩ := hts3.step_backup c3 hne_eof3
        exact hfinish 1 1 (backupState c3 s3) (hts4.toReady.weaken (by omega))
          (by rw [hts4.sl.flEq, hts4.sl.linenoEq, hts.sl.linenoEq])
      · obtain ⟨rfl, hr3', rfl⟩ := hst3.2.1 hd3
        have hbe : backupState EOF { s2 with done := E_COLUMNOVERFLOW } = { s2 with done := E_COLUMNOVERFLOW } := by
          simp [backupState]
        rw [hbe]
        exact hfinish 1 1 { s2 with done := E_COLUMNOVERFLOW } (hr3'.weaken (by omega))
          (by dsimp only; rw [hts2.sl.flEq, hts2.sl.linenoEq, hts.sl.linenoEq])
  · have hne2 : (c2 != c) = true := by simpa [bne] using hq2
    simp only [hq2, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, hne2, backup_eq,
      get, getThe, MonadStateOf.get]
    by_cases hd2 : s2.done = E_OK
    · obtain ⟨hts2, hne_eof2, _⟩ := hst2.2.2 hd2
      obtain ⟨hts3, _⟩ := hts2.step_backup c2 hne_eof2
      exact hfinish 1 0 (backupState c2 s2) (hts3.toReady.weaken (by omega))
        (by rw [hts3.sl.flEq, hts3.sl.linenoEq, hts.sl.linenoEq])
    · obtain ⟨rfl, hr2', rfl⟩ := hst2.2.1 hd2
      have hbe : backupState EOF { s1 with done := E_COLUMNOVERFLOW } = { s1 with done := E_COLUMNOVERFLOW } := by
        simp [backupState]
      rw [hbe]
      exact hfinish 1 0 { s1 with done := E_COLUMNOVERFLOW } (hr2'.weaken (by omega)) rfl

theorem fStringQuote_spec {α : Type} (c : Int) {s0 s_st s : TokState} {stBase : Nat}
    (hts : TokScan s0 s_st stBase 1 s) (hlt : s.cur < s.inp) (hq : c = 34 ∨ c = 39) :
    match (fStringQuote c : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  have hc_eof : c ≠ EOF := by rcases hq with rfl | rfl <;> decide
  have hc_10 : c ≠ 10 := by rcases hq with rfl | rfl <;> decide
  have hcn10 : c.toNat ≠ 10 := by rcases hq with rfl | rfl <;> decide
  unfold fStringQuote
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet, nextc]
  let s1 := { s with firstLineno := s.lineno, multiLineStart := s.lineStart }
  have hts1 : TokScan s0 { s_st with firstLineno := s.lineno } stBase 1 s1 := by
    refine ⟨⟨⟨hts.sl.inv.endsNL, hts.sl.inv.noExtra, hts.sl.inv.noTypeComments, hts.sl.inv.noReadline,
      hts.sl.inv.noPrompt, hts.sl.inv.linenoNN, hts.sl.inv.ok⟩, hts.sl.doneOk, hts.sl.linePos,
      hts.sl.linenoEq, hts.sl.lsEq, hts.sl.inpEq, hts.sl.modesEq, hts.sl.modeIdxEq, rfl,
      hts.sl.scEq, hts.sl.curGe, hts.sl.baseGeLs⟩, hts.modes.of_eq rfl rfl, hts.baseGeLs,
      hts.notFstr, hts.stColEq, hts.posGe0⟩
  have hpush : ∀ (qs : Nat) (s_mid : TokState),
      1 ≤ qs → EmitReadyAt s0 1 s_mid →
      (s_mid.done = E_OK → s_mid.cur < s_mid.inp) →
      match (EStateM.bind EStateM.get (fun s =>
        let st := s.start.getD 0
        let t : Ret := { type := TokKind.ERRORTOKEN.num, pStart := st, pEnd := s.cur }
        let first := s.at st
        let second := toLower (s.at (st + 1))
        let (raw, tstr) :=
          if first == 84 || first == 116 then (second == 114, true)
          else if first == 70 || first == 102 then (second == 114, false)
          else (true, second == 116)
        let m : Mode :=
          { fstringMode := true, quote := c.toNat, quoteSize := qs, start := st,
            multiLineStart := s.lineStart, firstLine := s.lineno, lastExprStart := none,
            inFormatSpec := false, inDebug := false,
            raw, tstring := tstr, curlyDepth := 0, curlyExprStart := -1 }
        EStateM.bind (pushMode m t) fun _ =>
          throw { t with type := if tstr then TokKind.TSTRING_START.num else TokKind.FSTRING_START.num }) s_mid : EStateM.Result Ret TokState α) with
      | .ok _ _ => False
      | .error r s' => EmitOk s0 r s' := by
    intro qs s_mid hqs hr hcur_ok
    simp only [EStateM.bind, EStateM.get]
    rcases hf : (if s_mid.at (s_mid.start.getD 0) == 84 || s_mid.at (s_mid.start.getD 0) == 116 then
      (toLower (s_mid.at (s_mid.start.getD 0 + 1)) == 114, true)
      else if s_mid.at (s_mid.start.getD 0) == 70 || s_mid.at (s_mid.start.getD 0) == 102 then
        (toLower (s_mid.at (s_mid.start.getD 0 + 1)) == 114, false)
      else (true, toLower (s_mid.at (s_mid.start.getD 0 + 1)) == 116)) with ⟨raw, tstr⟩
    dsimp only
    let m : Mode :=
      { fstringMode := true, quote := c.toNat, quoteSize := qs, start := s_mid.start.getD 0,
        multiLineStart := s_mid.lineStart, firstLine := s_mid.lineno, lastExprStart := none,
        inFormatSpec := false, inDebug := false,
        raw, tstring := tstr, curlyDepth := 0, curlyExprStart := -1 }
    unfold pushMode
    by_cases hmax : s_mid.modeIndex + 1 ≥ MAXFSTRINGLEVEL
    · simp only [hmax, ↓reduceIte, tooManyFStrings, bind, EStateM.bind, syntaxerror, modify, modifyGet,
        MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      exact emitOk_errOnly s0 _ (Or.inr rfl)
    · simp only [hmax, ↓reduceIte, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      have hinv' : TokInv { s_mid with modes := m :: s_mid.modes, modeIndex := s_mid.modeIndex + 1 } :=
        ⟨hr.inv.endsNL, hr.inv.noExtra, hr.inv.noTypeComments, hr.inv.noReadline, hr.inv.noPrompt,
         hr.inv.linenoNN, hr.inv.ok⟩
      have hmod' : ModesInv { s_mid with modes := m :: s_mid.modes, modeIndex := s_mid.modeIndex + 1 } :=
        hr.modes.pushMode hr.notFstr m hqs hcn10
      have hb' : TokBoundary { s_mid with modes := m :: s_mid.modes, modeIndex := s_mid.modeIndex + 1 } :=
        ⟨hinv', hmod', hr.doneSafe, fun _ hok => ⟨hcur_ok hok, hr.linePos⟩⟩
      have hns : isStringLit (if tstr = true then TokKind.TSTRING_START.num else TokKind.FSTRING_START.num) = false := by
        cases tstr <;> decide
      have hneEnd : (if tstr = true then TokKind.TSTRING_START.num else TokKind.FSTRING_START.num) ≠ TokKind.ENDMARKER.num := by
        cases tstr <;> decide
      exact emitOk_sameLine hb' hr.posGe0 hr.linePos hr.stColNN (by dsimp only; have := hr.spanGe; omega) hns hneEnd
  have hst2 := hts1.step_nextc hlt
  generalize hr2 : nextcS s1 = res2 at hst2 ⊢
  obtain ⟨c2, s2⟩ := res2
  dsimp only at hst2 ⊢
  by_cases hq2 : (c2 == c) = true
  · have hne2 : (c2 != c) = false := by simp [bne, hq2]
    simp only [hq2, ↓reduceIte, EStateM.bind, nextc]
    have hc2 : c2 = c := by simpa using hq2
    have hd2 : s2.done = E_OK := by
      by_cases h : s2.done = E_OK; exact h
      exact absurd (hst2.2.1 h).1 (by rw [hc2]; exact hc_eof)
    obtain ⟨hts2, _, h10_2⟩ := hst2.2.2 hd2
    have hst3 := hts2.step_nextc (h10_2 (by rw [hc2]; exact hc_10))
    generalize hr3 : nextcS s2 = res3 at hst3 ⊢
    obtain ⟨c3, s3⟩ := res3
    dsimp only at hst3 ⊢
    by_cases hq3 : (c3 == c) = true
    · simp only [hq3, ↓reduceIte, pure, EStateM.pure, EStateM.bind, hne2, Bool.false_eq_true,
        get, getThe, MonadStateOf.get]
      have hc3 : c3 = c := by simpa using hq3
      have hd3 : s3.done = E_OK := by
        by_cases h : s3.done = E_OK; exact h
        exact absurd (hst3.2.1 h).1 (by rw [hc3]; exact hc_eof)
      obtain ⟨hts3, _, h10_3⟩ := hst3.2.2 hd3
      exact hpush 3 s3 (by omega) (hts3.toReady.weaken (by omega)) (fun _ => h10_3 (by rw [hc3]; exact hc_10))
    · simp only [hq3, Bool.false_eq_true, ↓reduceIte, backup_eq, pure, EStateM.pure, EStateM.bind, hne2,
        get, getThe, MonadStateOf.get]
      by_cases hd3 : s3.done = E_OK
      · obtain ⟨hts3, hne_eof3, _⟩ := hst3.2.2 hd3
        obtain ⟨hts4, _⟩ := hts3.step_backup c3 hne_eof3
        obtain ⟨hts5, hlt5⟩ := hts4.step_backup c2 (by rw [hc2]; exact hc_eof)
        exact hpush 1 _ (by omega) hts5.toReady (fun _ => hlt5)
      · obtain ⟨rfl, hr3', rfl⟩ := hst3.2.1 hd3
        have hbe : backupState EOF { s2 with done := E_COLUMNOVERFLOW } = { s2 with done := E_COLUMNOVERFLOW } := by
          simp [backupState]
        rw [hbe]
        have hb := backupState_spec hr3'.inv c2 (fun _ hok => absurd hok ne_eok_col)
        have hcol_b : (backupState c2 { s2 with done := E_COLUMNOVERFLOW }).colOffset = s2.colOffset - 1 :=
          (hb.2.2.2.2.2.2.2.2.2.2 (by rw [hc2]; exact hc_eof)).2.1
        have hr4 : EmitReadyAt s0 1 (backupState c2 { s2 with done := E_COLUMNOVERFLOW }) := by
          refine ⟨hb.1, hr3'.modes.of_eq hb.2.2.2.2.2.1 hb.2.2.2.2.2.2.1,
            ⟨by rw [hb.2.1]; dsimp only; decide, fun he => absurd (hb.2.1.symm.trans he) (by dsimp only; decide)⟩, ?_,
            by rw [hb.2.2.1]; exact hr3'.linePos,
            by rw [hb.2.2.2.2.2.2.2.2.1]; exact hr3'.stColNN,
            by rw [hb.2.2.1, hb.2.2.2.2.2.2.2.2.1]; exact hr3'.posGe0,
            by rw [hcol_b, hb.2.2.2.2.2.2.2.2.1]; have := hr3'.spanGe; omega⟩
          unfold TokState.mode; rw [hb.2.2.2.2.2.1]; exact hr3'.notFstr
        exact hpush 1 _ (by omega) hr4 (fun hok => by rw [hb.2.1] at hok; exact absurd hok ne_eok_col)
  · have hne2 : (c2 != c) = true := by simpa [bne] using hq2
    simp only [hq2, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind, hne2, backup_eq,
      get, getThe, MonadStateOf.get]
    by_cases hd2 : s2.done = E_OK
    · obtain ⟨hts2, hne_eof2, _⟩ := hst2.2.2 hd2
      obtain ⟨hts3, hlt3⟩ := hts2.step_backup c2 hne_eof2
      exact hpush 1 _ (by omega) hts3.toReady (fun _ => hlt3)
    · obtain ⟨rfl, hr2', rfl⟩ := hst2.2.1 hd2
      have hbe : backupState EOF { s1 with done := E_COLUMNOVERFLOW } = { s1 with done := E_COLUMNOVERFLOW } := by
        simp [backupState]
      rw [hbe]
      exact hpush 1 _ (by omega) hr2' (fun hok => absurd hok ne_eok_col)

/-! ### Punctuation, line continuation, prefixes, comments, indentation -/

private theorem errMsg_eq {α : Type} (msg : String) (s : TokState) :
    (errMsg msg : M α) s = .error { type := TokKind.ERRORTOKEN.num } (syntaxErrorRange msg (-1) (-1) s) := by
  rfl

private theorem setFtstringExpr_spec (s : TokState) :
    ∃ b s', setFtstringExpr s = .ok b s' ∧
      s'.src = s.src ∧ s'.cur = s.cur ∧ s'.inp = s.inp ∧ s'.done = s.done ∧
      s'.lineno = s.lineno ∧ s'.lineStart = s.lineStart ∧ s'.colOffset = s.colOffset ∧
      s'.firstLineno = s.firstLineno ∧ s'.startingColOffset = s.startingColOffset ∧
      s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
      s'.extraTokens = s.extraTokens ∧ s'.typeComments = s.typeComments ∧
      s'.readline = s.readline ∧ s'.prompt = s.prompt := by
  unfold setFtstringExpr
  simp only [bind, EStateM.bind, pure, EStateM.pure, get, getThe, MonadStateOf.get, EStateM.get,
    modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
  split
  · exact ⟨false, s, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · generalize hfb : firstBadUtf8 _ _ 0 = res
    cases res with
    | none => exact ⟨false, _, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
    | some _ => exact ⟨true, _, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem TokScan.of_meta_eq {s0 s_st s s' : TokState} {stBase k : Nat}
    (h : TokScan s0 s_st stBase k s)
    (hsrc : s'.src = s.src) (hcur : s'.cur = s.cur) (hinp : s'.inp = s.inp)
    (hdone : s'.done = s.done) (hln : s'.lineno = s.lineno) (hls : s'.lineStart = s.lineStart)
    (hcol : s'.colOffset = s.colOffset) (hfl : s'.firstLineno = s.firstLineno)
    (hsc : s'.startingColOffset = s.startingColOffset) (hmd : s'.modes = s.modes)
    (hmi : s'.modeIndex = s.modeIndex) (hex : s'.extraTokens = s.extraTokens)
    (htc : s'.typeComments = s.typeComments) (hrl : s'.readline = s.readline)
    (hpr : s'.prompt = s.prompt) :
    TokScan s0 s_st stBase k s' := by
  have hinv' : TokInv s' :=
    ⟨by rw [hsrc]; exact h.sl.inv.endsNL, by rw [hex]; exact h.sl.inv.noExtra,
     by rw [htc]; exact h.sl.inv.noTypeComments, by rw [hrl]; exact h.sl.inv.noReadline,
     by rw [hpr]; exact h.sl.inv.noPrompt, by rw [hln]; exact h.sl.inv.linenoNN,
     fun hok => by
       rw [hcur, hinp, hsrc, hls, hcol, hln]
       exact h.sl.inv.ok (by rw [← hdone]; exact hok)⟩
  exact ⟨⟨hinv', by rw [hdone]; exact h.sl.doneOk, by rw [hln]; exact h.sl.linePos,
    by rw [hln]; exact h.sl.linenoEq, by rw [hls]; exact h.sl.lsEq,
    by rw [hinp]; exact h.sl.inpEq, by rw [hmd]; exact h.sl.modesEq,
    by rw [hmi]; exact h.sl.modeIdxEq, by rw [hfl]; exact h.sl.flEq,
    by rw [hsc]; exact h.sl.scEq, by rw [hcur]; exact h.sl.curGe, h.sl.baseGeLs⟩,
    h.modes, h.baseGeLs, h.notFstr, h.stColEq, h.posGe0⟩

theorem punctFString_spec (c : Int) {s0 s_st s : TokState} {stBase : Nat}
    (hts : TokScan s0 s_st stBase 1 s) (hlt : s.cur < s.inp) :
    match punctFString c s with
    | .error r s' => EmitOk s0 r s'
    | .ok () s' => TokScan s0 s_st stBase 1 s' ∧ s'.cur < s'.inp := by
  unfold punctFString
  simp only [bind, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get]
  by_cases hcond : ((c == 58 || c == 125 || c == 33 || c == 123) && s.insideFString && s.mode.insideExpr) = true
  · simp only [hcond, ↓reduceIte]
    have htail : ∀ s1, TokScan s0 s_st stBase 1 s1 → s1.cur < s1.inp →
        match ((if (c == 58 && s.mode.curlyDepth - (if c != 123 then 1 else 0) == s.mode.curlyExprStart) = true then
            EStateM.bind (modify fun s =>
              if s.insideFString then s.setMode fun m => { m with fstringMode := true, inFormatSpec := true }
              else s) fun _ =>
            EStateM.bind get fun s =>
            emit (oneChar c) (s.start.getD 0) s.cur
          else EStateM.pure ()) s1) with
        | .error r s' => EmitOk s0 r s'
        | .ok () s' => TokScan s0 s_st stBase 1 s' ∧ s'.cur < s'.inp := by
      intro s1 hts1 hlt1
      by_cases hcol_c : (c == 58 && s.mode.curlyDepth - (if c != 123 then 1 else 0) == s.mode.curlyExprStart) = true
      · simp only [hcol_c, ↓reduceIte, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
          EStateM.modifyGet, MonadState.modifyGet, get, getThe, MonadStateOf.get, EStateM.get,
          emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        let s2 := if s1.insideFString then s1.setMode fun m => { m with fstringMode := true, inFormatSpec := true } else s1
        have hinv2 : TokInv s2 := by
          dsimp only [s2]; split
          · unfold TokState.setMode; cases s1.modes <;>
              exact ⟨hts1.sl.inv.endsNL, hts1.sl.inv.noExtra, hts1.sl.inv.noTypeComments,
                hts1.sl.inv.noReadline, hts1.sl.inv.noPrompt, hts1.sl.inv.linenoNN, hts1.sl.inv.ok⟩
          · exact hts1.sl.inv
        have hmod2 : ModesInv s2 := by
          dsimp only [s2]; split
          · rename_i hinf
            have hmi : s1.modeIndex ≠ 0 := by
              unfold TokState.insideFString at hinf; simp at hinf; omega
            exact hts1.modes_inv.setMode _ rfl rfl (fun h0 => absurd h0 hmi)
          · exact hts1.modes_inv
        have hcur2 : s2.cur < s2.inp := by
          dsimp only [s2]; split
          · unfold TokState.setMode; cases s1.modes <;> exact hlt1
          · exact hlt1
        have hln2 : s2.lineno = s1.lineno := by
          dsimp only [s2]; split
          · unfold TokState.setMode; cases s1.modes <;> rfl
          · rfl
        have hsc2 : s2.startingColOffset = s1.startingColOffset := by
          dsimp only [s2]; split
          · unfold TokState.setMode; cases s1.modes <;> rfl
          · rfl
        have hcol2 : s2.colOffset = s1.colOffset := by
          dsimp only [s2]; split
          · unfold TokState.setMode; cases s1.modes <;> rfl
          · rfl
        have hr1 := hts1.toReady
        have hds2 : DoneSafe s2 := by
          dsimp only [s2]; split
          · unfold TokState.setMode; cases s1.modes <;> exact hr1.doneSafe
          · exact hr1.doneSafe
        exact emitOk_sameLine (s0 := s0) ⟨hinv2, hmod2, hds2, fun _ _ => ⟨hcur2, by rw [hln2]; exact hr1.linePos⟩⟩
          (by rw [hln2, hsc2]; exact hr1.posGe0) (by rw [hln2]; exact hr1.linePos)
          (by rw [hsc2]; exact hr1.stColNN) (by rw [hsc2, hcol2]; have := hr1.spanGe; omega)
          (oneChar_notStr c) (oneChar_ne_end c)
      · simp only [hcol_c, Bool.false_eq_true, ↓reduceIte, EStateM.pure]
        exact ⟨hts1, hlt1⟩
    by_cases hcv : ((s.mode.curlyDepth - (if c != 123 then 1 else 0) == 0 ||
        (s.mode.curlyDepth - (if c != 123 then 1 else 0) == 1 && (s.mode.inDebug || s.mode.inFormatSpec))) && c != 123) = true
    · simp only [hcv, ↓reduceIte]
      obtain ⟨b, s1, hrun, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩ := setFtstringExpr_spec s
      rw [estatem_bind_ok hrun]
      cases b with
      | true =>
        simp only [↓reduceIte, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw, EStateM.bind]
        exact emitOk_errOnly s0 s1 (Or.inr rfl)
      | false =>
        simp only [Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
        exact htail s1 (hts.of_meta_eq h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14 h15) (by rw [h2, h3]; exact hlt)
    · simp only [hcv, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
      exact htail s hts hlt
  · simp only [hcond, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
    exact ⟨hts, hlt⟩

theorem punctTwo_spec (c : Int) {s0 s_st s : TokState} {stBase : Nat}
    (hts : TokScan s0 s_st stBase 1 s) (hlt : s.cur < s.inp) :
    match punctTwo c s with
    | .error r s' => EmitOk s0 r s'
    | .ok () s' => EmitReadyAt s0 1 s' ∧ (s'.done = E_OK → s'.cur < s'.inp) := by
  unfold punctTwo
  simp only [bind, EStateM.bind, nextc, get, getThe, MonadStateOf.get, EStateM.get]
  have hst1 := hts.step_nextc hlt
  generalize hr1 : nextcS s = res1 at hst1 ⊢
  obtain ⟨c2, s1⟩ := res1
  dsimp only at hst1 ⊢
  generalize htok2_def : (if (c == 60 && c2 == 62 && !s1.barryAsBdfl) = true then TokKind.OP.num else twoChars c c2) = tok2
  by_cases ht2 : (tok2 != TokKind.OP.num) = true
  · simp only [ht2, ↓reduceIte, EStateM.bind, nextc]
    have htok2_ne : tok2 ≠ TokKind.OP.num := by simpa using ht2
    have ht2_eq : tok2 = twoChars c c2 := by
      rw [← htok2_def] at htok2_ne ⊢
      by_cases hbar : (c == 60 && c2 == 62 && !s1.barryAsBdfl) = true
      · simp [hbar] at htok2_ne
      · simp [hbar]
    have hne_eof : c2 ≠ EOF := twoChars_ne_op_ne_eof (by rw [← ht2_eq]; exact htok2_ne)
    have hne_10 : c2 ≠ 10 := twoChars_ne_op_ne_10 (by rw [← ht2_eq]; exact htok2_ne)
    have hd1 : s1.done = E_OK := by
      by_cases h : s1.done = E_OK; exact h
      exact absurd (hst1.2.1 h).1 hne_eof
    obtain ⟨hts1, _, h10_1⟩ := hst1.2.2 hd1
    have hst2 := hts1.step_nextc (h10_1 hne_10)
    generalize hr2 : nextcS s1 = res2 at hst2 ⊢
    obtain ⟨c3, s2⟩ := res2
    dsimp only at hst2 ⊢
    by_cases ht3 : (threeChars c c2 c3 != TokKind.OP.num) = true
    · simp only [ht3, ↓reduceIte, pure, EStateM.pure, EStateM.bind, EStateM.get, emit,
        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      have hne_eof3 : c3 ≠ EOF := threeChars_ne_op_ne_eof (by simpa using ht3)
      have hd2 : s2.done = E_OK := by
        by_cases h : s2.done = E_OK; exact h
        exact absurd (hst2.2.1 h).1 hne_eof3
      obtain ⟨hts2, _, _⟩ := hst2.2.2 hd2
      exact (hts2.toReady.weaken (by omega)).emitOk (threeChars_notStr c c2 c3) (threeChars_ne_end c c2 c3)
    · simp only [ht3, Bool.false_eq_true, ↓reduceIte, backup_eq, pure, EStateM.pure, EStateM.bind,
        EStateM.get, emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      have hns2 : isStringLit tok2 = false := by rw [ht2_eq]; exact twoChars_notStr c c2
      have hne2 : tok2 ≠ TokKind.ENDMARKER.num := by rw [ht2_eq]; exact twoChars_ne_end c c2
      by_cases hd2 : s2.done = E_OK
      · obtain ⟨hts2, hne_eof3, _⟩ := hst2.2.2 hd2
        obtain ⟨hts3, _⟩ := hts2.step_backup c3 hne_eof3
        exact (hts3.toReady.weaken (by omega)).emitOk hns2 hne2
      · obtain ⟨rfl, hr2', rfl⟩ := hst2.2.1 hd2
        have hbe : backupState EOF { s1 with done := E_COLUMNOVERFLOW } = { s1 with done := E_COLUMNOVERFLOW } := by
          simp [backupState]
        rw [hbe]
        exact (hr2'.weaken (by omega)).emitOk hns2 hne2
  · simp only [ht2, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind, backup_eq]
    by_cases hd1 : s1.done = E_OK
    · obtain ⟨hts1, hne_eof2, _⟩ := hst1.2.2 hd1
      obtain ⟨hts2, hlt2⟩ := hts1.step_backup c2 hne_eof2
      exact ⟨hts2.toReady, fun _ => hlt2⟩
    · obtain ⟨rfl, hr1', rfl⟩ := hst1.2.1 hd1
      have hbe : backupState EOF { s with done := E_COLUMNOVERFLOW } = { s with done := E_COLUMNOVERFLOW } := by
        simp [backupState]
      rw [hbe]
      exact ⟨hr1', fun hok => absurd hok ne_eok_col⟩

theorem punctBracket_spec (c : Int) {s0 s : TokState}
    (hr : EmitReadyAt s0 1 s) (hcur : s.done = E_OK → s.cur < s.inp) :
    match punctBracket c s with
    | .error r _ => ErrOnly r
    | .ok () s' =>
      TokBoundary s' ∧
      s'.lineno = s.lineno ∧ s'.startingColOffset = s.startingColOffset ∧ s'.colOffset = s.colOffset ∧
      (s'.done = E_OK → s'.cur < s'.inp) := by
  have hkeep : ∀ s1 : TokState,
      s1.src = s.src → s1.cur = s.cur → s1.inp = s.inp → s1.done = s.done →
      s1.lineno = s.lineno → s1.lineStart = s.lineStart → s1.colOffset = s.colOffset →
      s1.startingColOffset = s.startingColOffset →
      s1.extraTokens = s.extraTokens → s1.typeComments = s.typeComments →
      s1.readline = s.readline → s1.prompt = s.prompt →
      TokInv s1 := by
    intro s1 h1 h2 h3 h4 h5 h6 h7 _ h9 h10 h11 h12
    exact ⟨by rw [h1]; exact hr.inv.endsNL, by rw [h9]; exact hr.inv.noExtra,
      by rw [h10]; exact hr.inv.noTypeComments, by rw [h11]; exact hr.inv.noReadline,
      by rw [h12]; exact hr.inv.noPrompt, by rw [h5]; exact hr.inv.linenoNN,
      fun hok => by rw [h2, h3, h1, h6, h7, h5]; exact hr.inv.ok (by rw [← h4]; exact hok)⟩
  unfold punctBracket
  simp only [bind, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get]
  by_cases hop : (c == 40 || c == 91 || c == 123) = true
  · simp only [hop, ↓reduceIte, openBracket]
    by_cases hlev : s.level ≥ MAXLEVEL
    · simp only [hlev, ↓reduceIte, tooManyParens, errMsg_eq]; exact Or.inr rfl
    · simp only [hlev, ↓reduceIte]
      let s1 := { s with parenstack := (c.toNat, s.lineno, (s.start.getD 0 : Int) - (s.lineStart : Int)) :: s.parenstack, level := s.level + 1 }
      by_cases hinf : s1.insideFString = true
      · have hinf' := hinf; dsimp only [s1] at hinf'
        simp only [hinf', ↓reduceIte]
        have hmod1 : ModesInv s1 := hr.modes.of_eq rfl rfl
        have hmod2 : ModesInv (s1.setMode fun m => { m with curlyDepth := m.curlyDepth + 1 }) :=
          hmod1.setMode _ rfl rfl (fun _ => by unfold TokState.mode; dsimp only [s1]; exact hr.notFstr)
        have hnf2 : (s1.setMode fun m => { m with curlyDepth := m.curlyDepth + 1 }).mode.fstringMode = false := by
          unfold TokState.setMode TokState.mode; dsimp only [s1]
          have hnf := hr.notFstr; unfold TokState.mode at hnf
          cases hms : s.modes with
          | nil => rfl
          | cons a rest => rw [hms] at hnf; exact hnf
        have hinv2 : TokInv (s1.setMode fun m => { m with curlyDepth := m.curlyDepth + 1 }) := by
          unfold TokState.setMode; cases s1.modes <;> exact hkeep _ rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl
        have hds2 : DoneSafe (s1.setMode fun m => { m with curlyDepth := m.curlyDepth + 1 }) := by
          unfold TokState.setMode; cases s1.modes <;> exact hr.doneSafe
        refine ⟨⟨hinv2, hmod2, hds2, (fun hf => by change (s1.setMode fun m => { m with curlyDepth := m.curlyDepth + 1 }).mode.fstringMode = true at hf; rw [hnf2] at hf; cases hf)⟩, ?_, ?_, ?_, ?_⟩
        · unfold TokState.setMode; cases s1.modes <;> rfl
        · unfold TokState.setMode; cases s1.modes <;> rfl
        · unfold TokState.setMode; cases s1.modes <;> rfl
        · unfold TokState.setMode; cases s1.modes <;> exact hcur
      · have hinf' := hinf; dsimp only [s1] at hinf'
        simp only [hinf', Bool.false_eq_true, ↓reduceIte]
        refine ⟨⟨hkeep _ rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl,
          hr.modes.of_eq rfl rfl, hr.doneSafe, (fun hf => by
            have hnf := hr.notFstr; change s.mode.fstringMode = true at hf; rw [hnf] at hf; cases hf)⟩,
          trivial, trivial, trivial, hcur⟩
  · simp only [hop, Bool.false_eq_true, ↓reduceIte]
    by_cases hcl : (c == 41 || c == 93 || c == 125) = true
    · simp only [hcl, ↓reduceIte]
      have htail : ∀ s1 : TokState,
          TokInv s1 → ModesInv s1 → DoneSafe s1 → s1.mode.fstringMode = false →
          s1.lineno = s.lineno → s1.startingColOffset = s.startingColOffset →
          s1.colOffset = s.colOffset → (s1.done = E_OK → s1.cur < s1.inp) →
          match ((if s.insideFString = true then
              EStateM.bind (EStateM.modifyGet fun s =>
                (PUnit.unit, s.setMode fun m => { m with curlyDepth := m.curlyDepth - 1 })) fun _ =>
              EStateM.bind EStateM.get fun s' =>
              if s'.mode.curlyDepth < 0 then
                EStateM.bind (errMsg s!"{s'.mode.prefixStr}-string: unmatched '{chStr c.toNat}'" : M Unit) fun _ =>
                if (c == 125 && s'.mode.curlyDepth == s'.mode.curlyExprStart) = true then
                  EStateM.modifyGet fun s =>
                    (PUnit.unit, if s.insideFString then
                      s.setMode fun m =>
                        { m with curlyExprStart := m.curlyExprStart - 1, fstringMode := true,
                                 inFormatSpec := false, inDebug := false }
                    else s)
                else EStateM.pure ()
              else
                if (c == 125 && s'.mode.curlyDepth == s'.mode.curlyExprStart) = true then
                  EStateM.modifyGet fun s =>
                    (PUnit.unit, if s.insideFString then
                      s.setMode fun m =>
                        { m with curlyExprStart := m.curlyExprStart - 1, fstringMode := true,
                                 inFormatSpec := false, inDebug := false }
                    else s)
                else EStateM.pure ()
            else EStateM.pure ()) s1 : EStateM.Result Ret TokState Unit) with
          | .error r _ => ErrOnly r
          | .ok () s' =>
            TokBoundary s' ∧
            s'.lineno = s.lineno ∧ s'.startingColOffset = s.startingColOffset ∧ s'.colOffset = s.colOffset ∧
            (s'.done = E_OK → s'.cur < s'.inp) := by
        intro s1 hinv1 hmod1 hds1 hnf1 hln1 hsc1 hcol1 hcur1
        by_cases hinf : s.insideFString = true
        · simp only [hinf, ↓reduceIte, EStateM.bind, EStateM.modifyGet, EStateM.get]
          let s2 := s1.setMode fun m => { m with curlyDepth := m.curlyDepth - 1 }
          have hinv2 : TokInv s2 := by
            dsimp only [s2]; unfold TokState.setMode; cases s1.modes <;>
              exact ⟨hinv1.endsNL, hinv1.noExtra, hinv1.noTypeComments, hinv1.noReadline,
                hinv1.noPrompt, hinv1.linenoNN, hinv1.ok⟩
          have hmod2 : ModesInv s2 := hmod1.setMode _ rfl rfl (fun _ => hnf1)
          have hds2 : DoneSafe s2 := by dsimp only [s2]; unfold TokState.setMode; cases s1.modes <;> exact hds1
          have hnf2 : s2.mode.fstringMode = false := by
            dsimp only [s2]; unfold TokState.setMode TokState.mode
            cases hms : s1.modes with
            | nil => rfl
            | cons a rest => unfold TokState.mode at hnf1; rw [hms] at hnf1; exact hnf1
          have hln2 : s2.lineno = s.lineno := by dsimp only [s2]; unfold TokState.setMode; cases s1.modes <;> exact hln1
          have hsc2 : s2.startingColOffset = s.startingColOffset := by dsimp only [s2]; unfold TokState.setMode; cases s1.modes <;> exact hsc1
          have hcol2 : s2.colOffset = s.colOffset := by dsimp only [s2]; unfold TokState.setMode; cases s1.modes <;> exact hcol1
          have hcur2 : s2.done = E_OK → s2.cur < s2.inp := by dsimp only [s2]; unfold TokState.setMode; cases s1.modes <;> exact hcur1
          by_cases hneg : s2.mode.curlyDepth < 0
          · have hneg' := hneg; dsimp only [s2] at hneg'
            simp only [hneg', ↓reduceIte, errMsg_eq]; exact Or.inr rfl
          · have hneg' := hneg; dsimp only [s2] at hneg'
            simp only [hneg', ↓reduceIte]
            by_cases hcl2 : (c == 125 && s2.mode.curlyDepth == s2.mode.curlyExprStart) = true
            · have hcl2' := hcl2; dsimp only [s2] at hcl2'
              simp only [hcl2', ↓reduceIte]
              let s3 := if s2.insideFString then s2.setMode fun m =>
                { m with curlyExprStart := m.curlyExprStart - 1, fstringMode := true, inFormatSpec := false, inDebug := false } else s2
              have hinv3 : TokInv s3 := by
                dsimp only [s3]; split
                · unfold TokState.setMode; cases s2.modes <;>
                    exact ⟨hinv2.endsNL, hinv2.noExtra, hinv2.noTypeComments, hinv2.noReadline,
                      hinv2.noPrompt, hinv2.linenoNN, hinv2.ok⟩
                · exact hinv2
              have hmod3 : ModesInv s3 := by
                dsimp only [s3]; split
                · rename_i hinf2
                  have hmi2 : s2.modeIndex ≠ 0 := by unfold TokState.insideFString at hinf2; simp at hinf2; omega
                  exact hmod2.setMode _ rfl rfl (fun h0 => absurd h0 hmi2)
                · exact hmod2
              have hds3 : DoneSafe s3 := by
                dsimp only [s3]; split; (unfold TokState.setMode; cases s2.modes <;> exact hds2); exact hds2
              have hln3 : s3.lineno = s.lineno := by dsimp only [s3]; split; (unfold TokState.setMode; cases s2.modes <;> exact hln2); exact hln2
              have hsc3 : s3.startingColOffset = s.startingColOffset := by dsimp only [s3]; split; (unfold TokState.setMode; cases s2.modes <;> exact hsc2); exact hsc2
              have hcol3 : s3.colOffset = s.colOffset := by dsimp only [s3]; split; (unfold TokState.setMode; cases s2.modes <;> exact hcol2); exact hcol2
              have hcur3 : s3.done = E_OK → s3.cur < s3.inp := by dsimp only [s3]; split; (unfold TokState.setMode; cases s2.modes <;> exact hcur2); exact hcur2
              exact ⟨⟨hinv3, hmod3, hds3, fun _ hok => ⟨hcur3 hok, by rw [hln3]; exact hr.linePos⟩⟩, hln3, hsc3, hcol3, hcur3⟩
            · have hcl2' := hcl2; dsimp only [s2] at hcl2'
              simp only [hcl2', Bool.false_eq_true, ↓reduceIte, EStateM.pure]
              exact ⟨⟨hinv2, hmod2, hds2, (fun hf => by change s2.mode.fstringMode = true at hf; rw [hnf2] at hf; cases hf)⟩, hln2, hsc2, hcol2, hcur2⟩
        · simp only [hinf, Bool.false_eq_true, ↓reduceIte, EStateM.pure]
          exact ⟨⟨hinv1, hmod1, hds1, (fun hf => by rw [hnf1] at hf; cases hf)⟩, hln1, hsc1, hcol1, hcur1⟩
      by_cases h1 : (s.insideFString && s.mode.curlyDepth == 0 && c == 125) = true
      · simp only [h1, ↓reduceIte, EStateM.bind, errMsg_eq]; exact Or.inr rfl
      · simp only [h1, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
        by_cases h2 : (!s.extraTokens && s.level == 0) = true
        · simp only [h2, ↓reduceIte, EStateM.bind, errMsg_eq]; exact Or.inr rfl
        · simp only [h2, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind]
          by_cases h3 : s.level > 0
          · simp only [h3, ↓reduceIte]
            rcases hp : s.parenstack.headD (0, 0, 0) with ⟨opening, openLine, openCol⟩
            dsimp only
            simp only [EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
              MonadState.modifyGet]
            by_cases h4 : (!((opening == 40 && c == 41) || (opening == 91 && c == 93) || (opening == 123 && c == 125))) = true
            · simp only [h4, ↓reduceIte]
              by_cases h5 : (s.insideFString && opening == 123) = true
              · simp only [h5, ↓reduceIte]
                by_cases h6 : (s.mode.curlyDepth - 1 == s.mode.curlyExprStart) = true
                · simp only [h6, ↓reduceIte, EStateM.bind, errMsg_eq]; exact Or.inr rfl
                · simp only [h6, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind, hr.inv.noExtra]
                  by_cases h7 : (openLine != s.lineno) = true
                  · simp only [h7, ↓reduceIte, EStateM.bind, errMsg_eq]; exact Or.inr rfl
                  · simp only [h7, Bool.false_eq_true, ↓reduceIte, EStateM.bind, errMsg_eq]; exact Or.inr rfl
              · simp only [h5, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind, hr.inv.noExtra]
                by_cases h7 : (openLine != s.lineno) = true
                · simp only [h7, ↓reduceIte, EStateM.bind, errMsg_eq]; exact Or.inr rfl
                · simp only [h7, Bool.false_eq_true, ↓reduceIte, EStateM.bind, errMsg_eq]; exact Or.inr rfl
            · simp only [h4, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind]
              exact htail _ (hkeep _ rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl)
                (hr.modes.of_eq rfl rfl) hr.doneSafe hr.notFstr rfl rfl rfl hcur
          · simp only [h3, ↓reduceIte, EStateM.pure, EStateM.bind, modify, modifyGet,
              MonadStateOf.modifyGet, MonadState.modifyGet]
            exact htail s hr.inv hr.modes hr.doneSafe hr.notFstr rfl rfl rfl hcur
    · simp only [hcl, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
      exact ⟨⟨hr.inv, hr.modes, hr.doneSafe, fun hf => by simp [hr.notFstr] at hf⟩, trivial, trivial, trivial, hcur⟩

theorem punctFinal_spec {α : Type} (c : Int) {s0 s : TokState}
    (hb : TokBoundary s) (hln : 1 ≤ s.lineno) (hsc : 0 ≤ s.startingColOffset)
    (hpos : posLe s0.lineno s0.colOffset s.lineno s.startingColOffset)
    (hspan : s.startingColOffset < s.colOffset) :
    match (punctFinal c : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  unfold punctFinal
  simp only [bind, EStateM.bind]
  by_cases hpr : (!isPrintable c.toNat) = true
  · simp only [hpr, ↓reduceIte, EStateM.bind, errMsg_eq]
    exact emitOk_errOnly s0 _ (Or.inr rfl)
  · simp only [hpr, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind,
      get, getThe, MonadStateOf.get, EStateM.get]
    by_cases hdbg : (c == 61 && s.mode.insideExprAtTop) = true
    · simp only [hdbg, ↓reduceIte, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
        MonadState.modifyGet, EStateM.bind, emit, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      let s1 := s.setMode fun m => { m with inDebug := true }
      have hinv1 : TokInv s1 := by
        dsimp only [s1]; unfold TokState.setMode; cases s.modes <;>
          exact ⟨hb.1.endsNL, hb.1.noExtra, hb.1.noTypeComments, hb.1.noReadline,
            hb.1.noPrompt, hb.1.linenoNN, hb.1.ok⟩
      have hmod1 : ModesInv s1 := hb.2.1.setMode _ rfl rfl (fun h0 => hb.2.1.2.2.2 h0)
      have hds1 : DoneSafe s1 := by
        dsimp only [s1]; unfold TokState.setMode; cases s.modes <;> exact hb.2.2.1
      have hf1 : s1.mode.fstringMode = true → s1.done = E_OK → s1.cur < s1.inp ∧ 1 ≤ s1.lineno := by
        dsimp only [s1]; unfold TokState.setMode TokState.mode
        cases hms : s.modes with
        | nil => intro hf; simp at hf
        | cons a rest =>
          intro hf hok
          have hfs : s.mode.fstringMode = true := by unfold TokState.mode; rw [hms]; exact hf
          exact hb.2.2.2 hfs hok
      have hln1 : s1.lineno = s.lineno := by dsimp only [s1]; unfold TokState.setMode; cases s.modes <;> rfl
      have hsc1 : s1.startingColOffset = s.startingColOffset := by dsimp only [s1]; unfold TokState.setMode; cases s.modes <;> rfl
      have hcol1 : s1.colOffset = s.colOffset := by dsimp only [s1]; unfold TokState.setMode; cases s.modes <;> rfl
      exact emitOk_sameLine ⟨hinv1, hmod1, hds1, hf1⟩ (by rw [hln1, hsc1]; exact hpos)
        (by rw [hln1]; exact hln) (by rw [hsc1]; exact hsc) (by rw [hsc1, hcol1]; exact hspan)
        (oneChar_notStr c) (oneChar_ne_end c)
    · simp only [hdbg, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind, emit,
        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      exact emitOk_sameLine hb hpos hln hsc hspan (oneChar_notStr c) (oneChar_ne_end c)

theorem punctuation_spec {α : Type} (c : Int) {s0 s_st s : TokState} {stBase : Nat}
    (hts : TokScan s0 s_st stBase 1 s) (hlt : s.cur < s.inp) :
    match (punctuation c : M α) s with
    | .ok _ _ => False
    | .error r s' => EmitOk s0 r s' := by
  unfold punctuation
  simp only [bind, EStateM.bind]
  have h1 := punctFString_spec c hts hlt
  cases hr1 : punctFString c s with
  | error r s1 => rw [hr1] at h1; exact h1
  | ok _ s1 =>
    rw [hr1] at h1; dsimp only
    have h2 := punctTwo_spec c h1.1 h1.2
    cases hr2 : punctTwo c s1 with
    | error r s2 => rw [hr2] at h2; exact h2
    | ok _ s2 =>
      rw [hr2] at h2; dsimp only
      have h3 := punctBracket_spec c h2.1 h2.2
      cases hr3 : punctBracket c s2 with
      | error r s3 => rw [hr3] at h3; exact emitOk_errOnly s0 s3 h3
      | ok _ s3 =>
        rw [hr3] at h3; dsimp only
        obtain ⟨hb3, hln3, hsc3, hcol3, _⟩ := h3
        exact punctFinal_spec c hb3
          (by rw [hln3]; exact h2.1.linePos) (by rw [hsc3]; exact h2.1.stColNN)
          (by rw [hln3, hsc3]; exact h2.1.posGe0) (by rw [hsc3, hcol3]; have := h2.1.spanGe; omega)

theorem continuationLine_spec {s : TokState} (hinv : TokInv s) (hmod : ModesInv s) (hds : DoneSafe s) :
    ∃ c s', continuationLine s = .ok c s' ∧
      (c ≠ -1 →
        TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
        posLe s.lineno s.colOffset s'.lineno s'.colOffset) := by
  unfold continuationLine
  simp only [bind, EStateM.bind, nextc]
  have hn1 := nextcS_spec hinv
  have hds1 := nextcS_doneSafe hinv hds
  generalize hr1 : nextcS s = res1 at hn1 hds1 ⊢
  obtain ⟨c1, s1⟩ := res1
  dsimp only at hn1 hds1 ⊢
  have hstep : ∀ (c2 : Int) (s2 : TokState),
      TokInv s2 → ModesInv s2 → DoneSafe s2 → s2.modes = s.modes → s2.modeIndex = s.modeIndex →
      posLe s.lineno s.colOffset s2.lineno s2.colOffset →
      ∃ c s',
        ((if (c2 != 10) = true then
            EStateM.bind (modify fun s => { s with done := E_LINECONT }) fun _ => pure (-1)
          else
            EStateM.bind nextc fun c3 =>
              if (c3 == EOF) = true then
                EStateM.bind (modify fun s => { s with done := E_EOF, cur := s.inp }) fun _ => pure (-1)
              else
                EStateM.bind (backup c3) fun _ => pure c3) s2) = .ok c s' ∧
        (c ≠ -1 →
          TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
          posLe s.lineno s.colOffset s'.lineno s'.colOffset) := by
    intro c2 s2 hi2 hm2 hds2 hmd2 hmi2 hle2
    by_cases hnl : (c2 != 10) = true
    · simp only [hnl, ↓reduceIte, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
        EStateM.modifyGet, MonadState.modifyGet, pure, EStateM.pure]
      exact ⟨-1, _, rfl, fun h => absurd rfl h⟩
    · simp only [hnl, Bool.false_eq_true, ↓reduceIte, EStateM.bind, nextc]
      have hnb := nextc_backup_posLe hi2
      have hnbd := nextc_backup_doneSafe hi2 hds2
      generalize hr3 : nextcS s2 = res3 at hnb hnbd ⊢
      obtain ⟨c3, s3⟩ := res3
      dsimp only at hnb hnbd ⊢
      by_cases heof : (c3 == EOF) = true
      · simp only [heof, ↓reduceIte, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet,
          EStateM.modifyGet, MonadState.modifyGet, pure, EStateM.pure]
        exact ⟨-1, _, rfl, fun h => absurd rfl h⟩
      · simp only [heof, Bool.false_eq_true, ↓reduceIte, EStateM.bind, backup_eq, pure, EStateM.pure]
        refine ⟨c3, backupState c3 s3, rfl, fun _ =>
          ⟨hnb.1, hm2.of_eq hnb.2.2.1 hnb.2.2.2.1, hnbd, by rw [hnb.2.2.1, hmd2],
           by rw [hnb.2.2.2.1, hmi2], posLe_trans hle2 hnb.2.1⟩⟩
  by_cases hcr : (c1 == 13) = true
  · simp only [hcr, ↓reduceIte, EStateM.bind, nextc]
    have hn2 := nextcS_spec hn1.1
    have hds2 := nextcS_doneSafe hn1.1 hds1.1
    generalize hr2 : nextcS s1 = res2 at hn2 hds2 ⊢
    obtain ⟨c2, s2⟩ := res2
    dsimp only at hn2 hds2 ⊢
    exact hstep c2 s2 hn2.1 (hmod.of_eq (by rw [hn2.2.2.2.1, hn1.2.2.2.1]) (by rw [hn2.2.2.2.2.1, hn1.2.2.2.2.1]))
      hds2.1 (by rw [hn2.2.2.2.1, hn1.2.2.2.1]) (by rw [hn2.2.2.2.2.1, hn1.2.2.2.2.1])
      (posLe_trans hn1.2.1 hn2.2.1)
  · simp only [hcr, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
    exact hstep c1 s1 hn1.1 (hmod.of_eq hn1.2.2.2.1 hn1.2.2.2.2.1) hds1.1 hn1.2.2.2.1 hn1.2.2.2.2.1 hn1.2.1

theorem fromFStringQuote_spec (c : Int) (fuel : Nat) {s0 s_st s : TokState} {stBase : Nat}
    (hts : TokScan s0 s_st stBase 1 s) (hlt : s.cur < s.inp) :
    match fromFStringQuote c fuel s with
    | .error r s' => EmitOk s0 r s'
    | .ok () s' =>
      TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.mode.fstringMode = false ∧
      posLe s0.lineno s0.colOffset s'.lineno s'.colOffset := by
  unfold fromFStringQuote
  simp only [bind, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get]
  by_cases hfq : ((toLower (s.at (s.start.getD 0)) == 102 || toLower (s.at (s.start.getD 0)) == 114 ||
      toLower (s.at (s.start.getD 0)) == 116) && (c == 39 || c == 34)) = true
  · simp only [hfq, ↓reduceIte]
    have hq : c = 34 ∨ c = 39 := by
      have := (Bool.and_eq_true_iff.mp hfq).2
      simp only [Bool.or_eq_true, beq_iff_eq] at this
      exact this.symm
    have hf := fStringQuote_spec (α := Unit) c hts hlt hq
    cases hr : (fStringQuote c : M Unit) s with
    | ok _ _ => rw [hr] at hf; exact False.elim hf
    | error r s' => rw [hr] at hf; rw [estatem_bind_err hr]; exact hf
  · simp only [hfq, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
    by_cases hlq : (c == 39 || c == 34) = true
    · simp only [hlq, ↓reduceIte]
      have hq : c = 34 ∨ c = 39 := by
        simp only [Bool.or_eq_true, beq_iff_eq] at hlq; exact hlq.symm
      have hl := letterQuote_spec (α := Unit) c fuel hts hlt hq
      cases hr : (letterQuote c fuel : M Unit) s with
      | ok _ _ => rw [hr] at hl; exact False.elim hl
      | error r s' => rw [hr] at hl; rw [estatem_bind_err hr]; exact hl
    · simp only [hlq, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind]
      by_cases hbs : (c == 92) = true
      · simp only [hbs, ↓reduceIte]
        obtain ⟨c1, s1, hcl, hok1⟩ := continuationLine_spec hts.sl.inv hts.modes_inv hts.toReady.doneSafe
        rw [estatem_bind_ok hcl]
        by_cases hm1 : (c1 == -1) = true
        · simp only [hm1, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe,
            MonadExceptOf.throw, EStateM.throw]
          exact emitOk_errOnly s0 s1 (Or.inr rfl)
        · simp only [hm1, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind, modify, modifyGet,
            MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
          have hne : c1 ≠ -1 := by simpa using hm1
          obtain ⟨hi1, hm1', hds1', hmd1, _, hle1⟩ := hok1 hne
          have hr0 := hts.toReady
          refine ⟨⟨hi1.endsNL, hi1.noExtra, hi1.noTypeComments, hi1.noReadline, hi1.noPrompt,
            hi1.linenoNN, hi1.ok⟩, hm1'.of_eq rfl rfl, hds1', ?_,
            posLe_trans (posLe_trans hr0.posGe0 (Or.inr ⟨rfl, by have := hr0.spanGe; omega⟩)) hle1⟩
          unfold TokState.mode; dsimp only; rw [hmd1]; exact hr0.notFstr
      · simp only [hbs, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind]
        have hp := punctuation_spec (α := Unit) c hts hlt
        cases hr : (punctuation c : M Unit) s with
        | ok _ _ => rw [hr] at hp; exact False.elim hp
        | error r s' => rw [hr] at hp; exact hp

private theorem prefixError_spec (b r u f t : Bool) (s : TokState) :
    ∃ res s', prefixError b r u f t s = .ok res s' ∧ (res = false → s' = s) := by
  unfold prefixError
  simp only [bind, EStateM.bind, pure, EStateM.pure, get, getThe, MonadStateOf.get, EStateM.get,
    syntaxerrorKnownRange, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet]
  split; exact ⟨true, _, rfl, fun h => Bool.noConfusion h⟩
  split; exact ⟨true, _, rfl, fun h => Bool.noConfusion h⟩
  split; exact ⟨true, _, rfl, fun h => Bool.noConfusion h⟩
  split; exact ⟨true, _, rfl, fun h => Bool.noConfusion h⟩
  split; exact ⟨true, _, rfl, fun h => Bool.noConfusion h⟩
  split; exact ⟨true, _, rfl, fun h => Bool.noConfusion h⟩
  split; exact ⟨true, _, rfl, fun h => Bool.noConfusion h⟩
  exact ⟨false, s, rfl, fun _ => rfl⟩

theorem prefixLoop_spec :
    ∀ f (b r u ff t : Bool) {s0 s_st s : TokState} {stBase : Nat} {c : Int},
      NumStep s0 s_st stBase 1 c s →
      match prefixLoop f b r u ff t c s with
      | .error ret _ => ErrOnly ret
      | .ok (.fQuote c') s' => TokScan s0 s_st stBase 1 s' ∧ s'.cur < s'.inp ∧ (c' = 34 ∨ c' = 39)
      | .ok (.lQuote c') s' => TokScan s0 s_st stBase 1 s' ∧ s'.cur < s'.inp ∧ (c' = 34 ∨ c' = 39)
      | .ok (.ident c') s' => NumStep s0 s_st stBase 1 c' s'
  | 0, _, _, _, _, _, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, b, r, u, ff, t, s0, s_st, s, stBase, c, hns => by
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
      exact hns
    · have hgo_t : go = true := by simpa using hgo
      have hc_pfx : c ≠ EOF ∧ c ≠ 10 := by
        constructor <;> (intro hc; subst hc; simp [EOF] at hstep; rw [hstep.2.2.2.2.2] at hgo_t; cases hgo_t)
      simp only [hgo, Bool.false_eq_true, ↓reduceIte, EStateM.bind, nextc]
      rcases hns with ⟨_, hts, _, h10⟩ | ⟨_, hce, _⟩
      · have hns1 := hts.nextc_numStep (by omega) (h10 hc_pfx.2)
        generalize hr1 : nextcS s = res1 at hns1 ⊢
        obtain ⟨c1, s1⟩ := res1
        dsimp only at hns1 ⊢
        by_cases hq : (c1 == 34 || c1 == 39) = true
        · simp only [hq, ↓reduceIte]
          have hq' : c1 = 34 ∨ c1 = 39 := by simpa using hq
          obtain ⟨perr, s2, hpe, hpe_f⟩ := prefixError_spec b' r' u' ff' t' s1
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
          exact prefixLoop_spec f b' r' u' ff' t' (hns1.weaken (Nat.le_succ _))
      · exact absurd hce hc_pfx.1

private theorem commentBranch_eat_spec :
    ∀ f (c : Int) (s : TokState), TokInv s → ModesInv s → DoneSafe s →
      match commentBranch.eat f c s with
      | .error r _ => ErrOnly r
      | .ok c' s' =>
        TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
        posLe s.lineno s.colOffset s'.lineno s'.colOffset ∧
        (c' = EOF ∨ c' = 10 ∨ c' = 13)
  | 0, _, _, _, _, _ => Or.inl rfl
  | f + 1, c, s, hinv, hmod, hds => by
    unfold commentBranch.eat
    by_cases hc : (c != EOF && c != 10 && c != 13) = true
    · simp only [hc, ↓reduceIte, bind, EStateM.bind, nextc]
      have hn := nextcS_spec hinv
      have hds1 := nextcS_doneSafe hinv hds
      generalize hr : nextcS s = res at hn hds1 ⊢
      obtain ⟨c1, s1⟩ := res
      dsimp only at hn hds1 ⊢
      have hmod1 : ModesInv s1 := hmod.of_eq hn.2.2.2.1 hn.2.2.2.2.1
      have hrec := commentBranch_eat_spec f c1 s1 hn.1 hmod1 hds1.1
      cases he : commentBranch.eat f c1 s1 with
      | error r s' => rw [he] at hrec; exact hrec
      | ok c' s' =>
        rw [he] at hrec
        obtain ⟨hi', hm', hds', hmd', hmi', hle', hc'⟩ := hrec
        exact ⟨hi', hm', hds', by rw [hmd', hn.2.2.2.1], by rw [hmi', hn.2.2.2.2.1], posLe_trans hn.2.1 hle', hc'⟩
    · simp only [hc, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
      refine ⟨hinv, hmod, hds, trivial, trivial, posLe_refl _ _, ?_⟩
      by_cases h1 : c = EOF; · exact Or.inl h1
      by_cases h2 : c = 10; · exact Or.inr (Or.inl h2)
      by_cases h3 : c = 13; · exact Or.inr (Or.inr h3)
      exfalso; apply hc; simp [h1, h2, h3]

theorem commentBranch_spec (fuel : Nat) (blankline : Bool) (c : Int) {s : TokState}
    (hinv : TokInv s) (hmod : ModesInv s) (hds : DoneSafe s) :
    match commentBranch fuel blankline c s with
    | .error r _ => ErrOnly r
    | .ok c' s' =>
      TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
      posLe s.lineno s.colOffset s'.lineno s'.colOffset ∧
      (c' = EOF ∨ c' = 10 ∨ c' = 13) := by
  unfold commentBranch
  simp only [bind, EStateM.bind]
  have he := commentBranch_eat_spec fuel c s hinv hmod hds
  cases hr : commentBranch.eat fuel c s with
  | error r s1 => rw [hr] at he; exact he
  | ok c1 s1 =>
    rw [hr] at he
    obtain ⟨hi1, hm1, hds1, hmd1, hmi1, hle1, hc1⟩ := he
    simp only [get, getThe, MonadStateOf.get, EStateM.get, hi1.noTypeComments, hi1.noExtra,
      Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
    exact ⟨hi1, hm1, hds1, hmd1, hmi1, hle1, hc1⟩

private theorem popIndents_spec (col : Nat) :
    ∀ f (s : TokState),
      ∃ s', popIndents col f s = .ok () s' ∧
        s'.src = s.src ∧ s'.cur = s.cur ∧ s'.inp = s.inp ∧ s'.done = s.done ∧
        s'.lineno = s.lineno ∧ s'.lineStart = s.lineStart ∧ s'.colOffset = s.colOffset ∧
        s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
        s'.extraTokens = s.extraTokens ∧ s'.typeComments = s.typeComments ∧
        s'.readline = s.readline ∧ s'.prompt = s.prompt
  | 0, s => ⟨s, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  | f + 1, s => by
    unfold popIndents
    split
    · exact popIndents_spec col f _
    · exact ⟨s, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

private theorem indentStack_spec (col altcol : Nat) {s : TokState} (hinv : TokInv s) (hmod : ModesInv s) (hds : DoneSafe s) :
    match indentStack col altcol s with
    | .error r _ => ErrOnly r
    | .ok () s' =>
      TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
      s'.lineno = s.lineno ∧ s'.colOffset = s.colOffset := by
  have hmk : ∀ s' : TokState,
      s'.src = s.src → s'.cur = s.cur → s'.inp = s.inp → s'.done = s.done →
      s'.lineno = s.lineno → s'.lineStart = s.lineStart → s'.colOffset = s.colOffset →
      s'.modes = s.modes → s'.modeIndex = s.modeIndex →
      s'.extraTokens = s.extraTokens → s'.typeComments = s.typeComments →
      s'.readline = s.readline → s'.prompt = s.prompt →
      TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
      s'.lineno = s.lineno ∧ s'.colOffset = s.colOffset := by
    intro s' h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13
    exact ⟨⟨by rw [h1]; exact hinv.endsNL, by rw [h10]; exact hinv.noExtra,
      by rw [h11]; exact hinv.noTypeComments, by rw [h12]; exact hinv.noReadline,
      by rw [h13]; exact hinv.noPrompt, by rw [h5]; exact hinv.linenoNN,
      fun hok => by rw [h2, h3, h1, h6, h7, h5]; exact hinv.ok (by rw [← h4]; exact hok)⟩,
      hmod.of_eq h8 h9, ⟨by rw [h4]; exact hds.1, fun he => by rw [h2, h3]; exact hds.2 (by rw [← h4]; exact he)⟩,
      h8, h9, h5, h7⟩
  unfold indentStack
  by_cases h1 : (col == s.indstack.headD 0) = true
  · simp only [h1, ↓reduceIte]
    by_cases h2 : (altcol != s.altindstack.headD 0) = true
    · simp only [h2, ↓reduceIte, tabError, indenterror, emit0, bind, EStateM.bind, modify, modifyGet,
        MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
        throw, throwThe, MonadExceptOf.throw, EStateM.throw]
      exact Or.inr rfl
    · simp only [h2, Bool.false_eq_true, ↓reduceIte]
      exact ⟨hinv, hmod, hds, trivial, trivial, trivial, trivial⟩
  · simp only [h1, Bool.false_eq_true, ↓reduceIte]
    by_cases h2 : col > s.indstack.headD 0
    · simp only [h2, ↓reduceIte, pushIndent]
      by_cases h3 : s.indent + 1 ≥ MAXINDENT
      · simp only [h3, ↓reduceIte, tooDeep, errTok, emit0, bind, EStateM.bind, modify, modifyGet,
          MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
          throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        exact Or.inr rfl
      · simp only [h3, ↓reduceIte]
        by_cases h4 : altcol ≤ s.altindstack.headD 0
        · simp only [h4, ↓reduceIte, tabError, indenterror, emit0, bind, EStateM.bind, modify, modifyGet,
            MonadStateOf.modifyGet, EStateM.modifyGet, MonadState.modifyGet,
            throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact Or.inr rfl
        · simp only [h4, ↓reduceIte]
          let s1 : TokState := { s with
            pendin := s.pendin + 1
            indent := s.indent + 1
            indstack := col :: s.indstack
            altindstack := altcol :: s.altindstack }
          have hm := hmk s1 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl
          exact ⟨hm.1, hm.2.1, hm.2.2.1, trivial, trivial, trivial, trivial⟩
    · simp only [h2, ↓reduceIte, dedentTo, bind, EStateM.bind]
      obtain ⟨s1, hp, h1', h2', h3', h4', h5', h6', h7', h8', h9', h10', h11', h12', h13'⟩ := popIndents_spec col (s.indent + 1) s
      rw [hp]
      simp only [get, getThe, MonadStateOf.get, EStateM.get]
      by_cases h3 : (col != s1.indstack.headD 0) = true
      · simp only [h3, ↓reduceIte, EStateM.bind, errTok, emit0, modify, modifyGet, MonadStateOf.modifyGet,
          EStateM.modifyGet, MonadState.modifyGet, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
        exact Or.inr rfl
      · simp only [h3, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
        by_cases h4 : (altcol != s1.altindstack.headD 0) = true
        · simp only [h4, ↓reduceIte, tabError, indenterror, emit0, modify, modifyGet, MonadStateOf.modifyGet,
            EStateM.modifyGet, MonadState.modifyGet, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
          exact Or.inr rfl
        · simp only [h4, Bool.false_eq_true, ↓reduceIte, EStateM.pure]
          exact hmk s1 h1' h2' h3' h4' h5' h6' h7' h8' h9' h10' h11' h12' h13'

private theorem indentation_scan_spec :
    ∀ f col altcol contCol (s : TokState), TokInv s → ModesInv s → DoneSafe s →
      match indentation.scan f col altcol contCol s with
      | .error r _ => ErrOnly r
      | .ok (_, _, _, c) s' =>
        let sb := backupState c s'
        TokInv sb ∧ ModesInv sb ∧ DoneSafe sb ∧ sb.modes = s.modes ∧ sb.modeIndex = s.modeIndex ∧
        posLe s.lineno s.colOffset sb.lineno sb.colOffset
  | 0, _, _, _, _, _, _, _ => Or.inl rfl
  | f + 1, col, altcol, contCol, s, hinv, hmod, hds => by
    unfold indentation.scan
    simp only [bind, EStateM.bind, nextc]
    have hn := nextcS_spec hinv
    have hnb := nextc_backup_posLe hinv
    have hds1 := nextcS_doneSafe hinv hds
    have hnbd := nextc_backup_doneSafe hinv hds
    generalize hr : nextcS s = res at hn hnb hds1 hnbd ⊢
    obtain ⟨c, s1⟩ := res
    dsimp only at hn hnb hds1 hnbd ⊢
    have hmod1 : ModesInv s1 := hmod.of_eq hn.2.2.2.1 hn.2.2.2.2.1
    by_cases hsp : (c == 32) = true
    · simp only [hsp, ↓reduceIte]
      have hrec := indentation_scan_spec f (col + 1) (altcol + 1) contCol s1 hn.1 hmod1 hds1.1
      cases hsc : indentation.scan f (col + 1) (altcol + 1) contCol s1 with
      | error r s' => rw [hsc] at hrec; exact hrec
      | ok res' s' =>
        rw [hsc] at hrec
        obtain ⟨hi', hm', hds', hmd', hmi', hle'⟩ := hrec
        exact ⟨hi', hm', hds', by rw [hmd', hn.2.2.2.1], by rw [hmi', hn.2.2.2.2.1], posLe_trans hn.2.1 hle'⟩
    · simp only [hsp, Bool.false_eq_true, ↓reduceIte]
      by_cases htb : (c == 9) = true
      · simp only [htb, ↓reduceIte, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get]
        have hrec := indentation_scan_spec f ((col / s1.tabsize + 1) * s1.tabsize) (altcol + 1) contCol s1 hn.1 hmod1 hds1.1
        cases hsc : indentation.scan f ((col / s1.tabsize + 1) * s1.tabsize) (altcol + 1) contCol s1 with
        | error r s' => rw [hsc] at hrec; exact hrec
        | ok res' s' =>
          rw [hsc] at hrec
          obtain ⟨hi', hm', hds', hmd', hmi', hle'⟩ := hrec
          exact ⟨hi', hm', hds', by rw [hmd', hn.2.2.2.1], by rw [hmi', hn.2.2.2.2.1], posLe_trans hn.2.1 hle'⟩
      · simp only [htb, Bool.false_eq_true, ↓reduceIte]
        by_cases hff : (c == 12) = true
        · simp only [hff, ↓reduceIte]
          have hrec := indentation_scan_spec f 0 0 contCol s1 hn.1 hmod1 hds1.1
          cases hsc : indentation.scan f 0 0 contCol s1 with
          | error r s' => rw [hsc] at hrec; exact hrec
          | ok res' s' =>
            rw [hsc] at hrec
            obtain ⟨hi', hm', hds', hmd', hmi', hle'⟩ := hrec
            exact ⟨hi', hm', hds', by rw [hmd', hn.2.2.2.1], by rw [hmi', hn.2.2.2.2.1], posLe_trans hn.2.1 hle'⟩
        · simp only [hff, Bool.false_eq_true, ↓reduceIte]
          by_cases hbs : (c == 92) = true
          · simp only [hbs, ↓reduceIte]
            obtain ⟨c2, s2, hcl, hok2⟩ := continuationLine_spec hn.1 hmod1 hds1.1
            rw [estatem_bind_ok hcl]
            by_cases hm1 : (c2 == -1) = true
            · simp only [hm1, ↓reduceIte, EStateM.bind, errTok, emit0, throw, throwThe,
                MonadExceptOf.throw, EStateM.throw]
              exact Or.inr rfl
            · simp only [hm1, Bool.false_eq_true, ↓reduceIte, EStateM.pure, EStateM.bind]
              obtain ⟨hi2, hm2, hds2, hmd2, hmi2, hle2⟩ := hok2 (by simpa using hm1)
              have hrec := indentation_scan_spec f col altcol (if contCol != 0 then contCol else col) s2 hi2 hm2 hds2
              cases hsc : indentation.scan f col altcol (if contCol != 0 then contCol else col) s2 with
              | error r s' => rw [hsc] at hrec; exact hrec
              | ok res' s' =>
                rw [hsc] at hrec
                obtain ⟨hi', hm', hds', hmd', hmi', hle'⟩ := hrec
                exact ⟨hi', hm', hds', by rw [hmd', hmd2, hn.2.2.2.1], by rw [hmi', hmi2, hn.2.2.2.2.1],
                  posLe_trans (posLe_trans hn.2.1 hle2) hle'⟩
          · simp only [hbs, Bool.false_eq_true, ↓reduceIte, EStateM.bind, get, getThe, MonadStateOf.get, EStateM.get]
            by_cases herr : (c == EOF && s1.err.isSome) = true
            · simp only [herr, ↓reduceIte, errTok, emit0, throw, throwThe, MonadExceptOf.throw, EStateM.throw]
              exact Or.inr rfl
            · simp only [herr, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure]
              exact ⟨hnb.1, hmod.of_eq hnb.2.2.1 hnb.2.2.2.1, hnbd, hnb.2.2.1, hnb.2.2.2.1, hnb.2.1⟩

theorem indentation_spec (fuel : Nat) {s : TokState} (hinv : TokInv s) (hmod : ModesInv s) (hds : DoneSafe s) :
    match indentation fuel s with
    | .error r _ => ErrOnly r
    | .ok _ s' =>
      TokInv s' ∧ ModesInv s' ∧ DoneSafe s' ∧ s'.modes = s.modes ∧ s'.modeIndex = s.modeIndex ∧
      posLe s.lineno s.colOffset s'.lineno s'.colOffset := by
  unfold indentation
  simp only [bind, EStateM.bind, modify, modifyGet, MonadStateOf.modifyGet, EStateM.modifyGet,
    MonadState.modifyGet]
  let s1 := { s with atbol := false }
  have hi1 : TokInv s1 := ⟨hinv.endsNL, hinv.noExtra, hinv.noTypeComments, hinv.noReadline,
    hinv.noPrompt, hinv.linenoNN, hinv.ok⟩
  have hm1 : ModesInv s1 := hmod.of_eq rfl rfl
  have hsc := indentation_scan_spec fuel 0 0 0 s1 hi1 hm1 hds
  cases hr : indentation.scan fuel 0 0 0 s1 with
  | error r s' => rw [hr] at hsc; exact hsc
  | ok res s2 =>
    rw [hr] at hsc
    obtain ⟨col, altcol, contCol, c⟩ := res
    dsimp only at hsc ⊢
    simp only [backup_eq, get, getThe, MonadStateOf.get, EStateM.get]
    obtain ⟨hib, hmb, hdsb, hmdb, hmib, hleb⟩ := hsc
    generalize hbl : (if c == 35 || c == 10 || c == 13 then
      if col == 0 && c == 10 && (backupState c s2).prompt then (false, col, altcol)
      else if (backupState c s2).prompt && (backupState c s2).lineno == 1 then (false, 0, 0)
      else (true, col, altcol)
      else (false, col, altcol)) = blRes
    obtain ⟨blankline, col', altcol'⟩ := blRes
    dsimp only
    by_cases hcond : (!blankline && (backupState c s2).level == 0) = true
    · simp only [hcond, ↓reduceIte]
      have his := indentStack_spec (if contCol != 0 then contCol else col')
        (if contCol != 0 then contCol else altcol') hib hmb hdsb
      cases hri : indentStack (if contCol != 0 then contCol else col')
          (if contCol != 0 then contCol else altcol') (backupState c s2) with
      | error r s' => rw [hri] at his; rw [estatem_bind_err hri]; exact his
      | ok _ s3 =>
        rw [hri] at his; rw [estatem_bind_ok hri]
        simp only [pure, EStateM.pure]
        obtain ⟨hi3, hm3, hds3, hmd3, hmi3, hln3, hcol3⟩ := his
        exact ⟨hi3, hm3, hds3, by rw [hmd3, hmdb], by rw [hmi3, hmib], by rw [hln3, hcol3]; exact hleb⟩
    · simp only [hcond, Bool.false_eq_true, ↓reduceIte, pure, EStateM.pure, EStateM.bind]
      exact ⟨hib, hmb, hdsb, hmdb, hmib, hleb⟩

end PyLean.PyGrammar.Peg
