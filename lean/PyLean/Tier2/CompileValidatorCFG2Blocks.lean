import PyLean.Tier2.CompileValidatorCFG2Sound2

/-!
PyLean.Tier2.CompileValidatorCFG2Blocks — Compositional block, terminator, stack-depth,
and full closed-CFG program soundness theorems over `PyLean.Bytecode.runLoop`.
-/

namespace PyLean.Tier2.CompileValidatorCFG2

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

private theorem sameFrameMeta2_refl (s : St) : SameFrameMeta2 s s :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

private theorem sameFrameMeta2_trans {s1 s2 s3 : St}
    (h1 : SameFrameMeta2 s1 s2) (h2 : SameFrameMeta2 s2 s3) : SameFrameMeta2 s1 s3 :=
  ⟨h2.1.trans h1.1, h2.2.1.trans h1.2.1, h2.2.2.1.trans h1.2.2.1,
   h2.2.2.2.1.trans h1.2.2.2.1, h2.2.2.2.2.trans h1.2.2.2.2⟩

/-- Inductive operational execution of a straight-line `List CfgOp2` sequence. -/
inductive CfgOps2Step (P : Program) (om : ObjModel) (c : Code) (n : Nat) :
    Nat → List CfgOp2 → St → St → Prop where
  | nil (pc : Nat) (s : St) : CfgOps2Step P om c n pc [] s s
  | cons (pc pc1 : Nat) (op : CfgOp2) (rest : List CfgOp2) (s s1 s2 : St) :
      pc1 = pc + op.stride →
      CfgOp2Step P om (n + rest.length) c pc op s s1 →
      CfgOps2Step P om c n pc1 rest s1 s2 →
      CfgOps2Step P om c n pc (op :: rest) s s2

/-- Compositional soundness for any straight-line sequence of validated `CfgOp2` ops. -/
theorem checkCfgOps2_sound (P : Program) (om : ObjModel) (n : Nat)
    (c : Code) (pc pc' : Nat) (ops : List CfgOp2) (s s' : St)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = pc)
    (hchk : checkCfgOps2 c pc ops = some pc')
    (hstep : CfgOps2Step P om c n pc ops s s') :
    s'.regs.next = pc' ∧ SameFrameMeta2 s s' ∧
      runLoop P om (n + ops.length) s = runLoop P om n s' := by
  induction hstep with
  | nil pc s =>
      simp only [checkCfgOps2, Option.some.injEq] at hchk
      subst hchk
      exact ⟨hnext, sameFrameMeta2_refl s, rfl⟩
  | cons pc pc1 op rest s s1 s2 hpc1 h1 _hrest ih =>
      unfold checkCfgOps2 at hchk
      cases ho : checkCfgOp2 c pc op with
      | none => simp [ho] at hchk
      | some pcMid =>
          simp only [ho] at hchk
          obtain ⟨hmid, hnx1, hmeta1, hrun1⟩ :=
            checkCfgOp2_sound P om (n + rest.length) c pc pcMid op s s1 hc hnext ho h1
          have heq : pcMid = pc1 := hmid.trans hpc1.symm
          subst heq
          have hc1 : P[s1.regs.frame.code]? = some c := by rw [hmeta1.1]; exact hc
          obtain ⟨hnx2, hmeta2, hrun2⟩ := ih hc1 hnx1 hchk
          refine ⟨hnx2, sameFrameMeta2_trans hmeta1 hmeta2, ?_⟩
          rw [show n + (op :: rest).length = (n + rest.length) + 1 by simp; omega, hrun1, hrun2]

/-- Source-level terminator outcome matching `CfgTerm2` against `runLoop`. -/
def CfgTerm2Outcome (P : Program) (om : ObjModel) (n : Nat) (c : Code) (pc : Nat)
    (term : CfgTerm2) (s : St) : Prop :=
  match term with
  | .fallthrough tgt =>
      s.regs.next = tgt
  | .retVal =>
      ∃ tc v rest, P[0]? = some tc ∧ tc.instrs[1]? = some { op := .INTERPRETER_EXIT, arg := 0 } ∧
        s.stack = v :: rest ∧ s.regs.prev = [entryFrame] ∧ s.regs.frame.owner = .thread ∧
        runLoop P om (n + 2) s =
          .ok v { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 }
  | .raiseVarargs argc =>
      ∃ ev rt', s.regs.prev = [entryFrame] ∧ s.regs.frame.owner = .thread ∧ c.exceptiontable = #[] ∧
        ((argc = 0 ∧ (∀ ctx, doRaise om ctx .null .null s.regs.rt = .error (.exc ev) rt')) ∨
         (argc = 1 ∧ ∃ exc rest, s.stack = exc :: rest ∧
            doRaise om (evalCtx P om n) exc .null s.regs.rt = .error (.exc ev) rt') ∨
         (argc = 2 ∧ ∃ cause exc rest, s.stack = cause :: exc :: rest ∧
            (∀ ctx, doRaise om ctx exc cause s.regs.rt = .error (.exc ev) rt'))) ∧
        runLoop P om (n + 1) s = .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := pc } ev rt')
  | .jumpForward tgt =>
      ∃ s', SameFrameMeta2 s s' ∧ s'.regs.next = tgt ∧ s'.stack = s.stack ∧ s'.regs.rt = s.regs.rt ∧
        runLoop P om (n + 1) s = runLoop P om n s'
  | .jumpBackward tgt noInt =>
      (noInt = false → s.regs.rt.pendingExc = .null) ∧
        ∃ s', SameFrameMeta2 s s' ∧ s'.regs.next = tgt ∧ s'.stack = s.stack ∧ s'.regs.rt = s.regs.rt ∧
          runLoop P om (n + 1) s = runLoop P om n s'
  | .popJumpIf kind thenTgt elseTgt =>
      match kind with
      | .ifFalse => ∀ b rest, s.stack = .bool b :: rest →
          ∃ s', SameFrameMeta2 s s' ∧ s'.regs.next = (if b then thenTgt else elseTgt) ∧
            s'.stack = rest ∧ s'.regs.rt = s.regs.rt ∧ runLoop P om (n + 1) s = runLoop P om n s'
      | .ifTrue => ∀ b rest, s.stack = .bool b :: rest →
          ∃ s', SameFrameMeta2 s s' ∧ s'.regs.next = (if b then elseTgt else thenTgt) ∧
            s'.stack = rest ∧ s'.regs.rt = s.regs.rt ∧ runLoop P om (n + 1) s = runLoop P om n s'
      | .ifNone => ∀ v rest, s.stack = v :: rest →
          ∃ s', SameFrameMeta2 s s' ∧ s'.regs.next = (if v == .none then elseTgt else thenTgt) ∧
            s'.stack = rest ∧ s'.regs.rt = s.regs.rt ∧ runLoop P om (n + 1) s = runLoop P om n s'
      | .ifNotNone => ∀ v rest, s.stack = v :: rest →
          ∃ s', SameFrameMeta2 s s' ∧ s'.regs.next = (if !(v == .none) then elseTgt else thenTgt) ∧
            s'.stack = rest ∧ s'.regs.rt = s.regs.rt ∧ runLoop P om (n + 1) s = runLoop P om n s'
  | .forIter bodyTgt exitTgt =>
      ∀ idx iter rest, s.stack = idx :: iter :: rest →
        (∀ v idx' rt', (∀ e, (virtualNext e iter idx : RM (Option (Val × Val))) s.regs.rt = .ok (some (v, idx')) rt') →
          ∃ s', SameFrameMeta2 s s' ∧ s'.regs.next = bodyTgt ∧ s'.stack = v :: idx' :: iter :: rest ∧
            s'.regs.rt = rt' ∧ runLoop P om (n + 1) s = runLoop P om n s') ∧
        (∀ rt', (∀ e, (virtualNext e iter idx : RM (Option (Val × Val))) s.regs.rt = .ok none rt') →
          ∃ s', SameFrameMeta2 s s' ∧ s'.regs.next = exitTgt ∧ s'.stack = idx :: iter :: rest ∧
            s'.regs.rt = rt' ∧ runLoop P om (n + 1) s = runLoop P om n s')

/-- Soundness of every `CfgTerm2` terminator against `PyLean.Bytecode.runLoop`. -/
theorem checkCfgTerm2_sound (P : Program) (om : ObjModel) (n : Nat)
    (c : Code) (pc : Nat) (term : CfgTerm2) (s : St)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = pc)
    (hchk : checkCfgTerm2 c pc term = some ())
    (hpre : match term with
      | .retVal => ∃ tc v rest, P[0]? = some tc ∧ tc.instrs[1]? = some { op := .INTERPRETER_EXIT, arg := 0 } ∧
          s.stack = v :: rest ∧ s.regs.prev = [entryFrame] ∧ s.regs.frame.owner = .thread
      | .raiseVarargs argc => ∃ ev rt', s.regs.prev = [entryFrame] ∧ s.regs.frame.owner = .thread ∧ c.exceptiontable = #[] ∧
          ((argc = 0 ∧ (∀ ctx, doRaise om ctx .null .null s.regs.rt = .error (.exc ev) rt')) ∨
           (argc = 1 ∧ ∃ exc rest, s.stack = exc :: rest ∧ doRaise om (evalCtx P om n) exc .null s.regs.rt = .error (.exc ev) rt') ∨
           (argc = 2 ∧ ∃ cause exc rest, s.stack = cause :: exc :: rest ∧ (∀ ctx, doRaise om ctx exc cause s.regs.rt = .error (.exc ev) rt')))
      | .jumpBackward _ false => s.regs.rt.pendingExc = .null
      | _ => True) :
    CfgTerm2Outcome P om n c pc term s := by
  cases term with
  | fallthrough tgt =>
      dsimp only [CfgTerm2Outcome]
      unfold checkCfgTerm2 at hchk
      by_cases he : (pc == tgt) = true
      · rw [hnext, beq_iff_eq.mp he]
      · simp only [he] at hchk; cases hchk
  | retVal =>
      dsimp only [CfgTerm2Outcome]
      unfold checkCfgTerm2 at hchk
      cases hi : isOp0 c pc .RETURN_VALUE with
      | none => simp [hi] at hchk
      | some ir =>
          obtain ⟨tc, v, rest, htr, htri, hst, hprev, hown⟩ := hpre
          have hsp := isOp0_spec c pc .RETURN_VALUE ir hi
          exact ⟨tc, v, rest, htr, htri, hst, hprev, hown,
            runLoop_RETURN_VALUE_top P om n s c tc ir.arg v rest htr htri hc (by rw [hnext]; exact hsp) hst hprev hown⟩
  | raiseVarargs argc =>
      dsimp only [CfgTerm2Outcome]
      unfold checkCfgTerm2 at hchk
      cases hi : isOp0 c pc .RAISE_VARARGS with
      | none => simp [hi] at hchk
      | some ir =>
          simp only [hi] at hchk
          by_cases ha : (ir.arg == argc && argc < 3) = true
          · simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at ha
            have hsp := isOp0_spec c pc .RAISE_VARARGS ir hi
            rw [ha.1] at hsp
            obtain ⟨ev, rt', hprev, hown, het, hkind⟩ := hpre
            refine ⟨ev, rt', hprev, hown, het, hkind, ?_⟩
            rcases hkind with ⟨rfl, hr⟩ | ⟨rfl, exc, rest, hst, hr⟩ | ⟨rfl, cause, exc, rest, hst, hr⟩
            · have hnone : getExceptionHandler c.exceptiontable s.regs.next = none := by simp [het, getExceptionHandler_empty]
              simpa [hnext] using runLoop_RAISE_VARARGS_0_uncaught_top P om n s c ev rt' hc (by rw [hnext]; exact hsp) hprev hown hnone hr
            · simpa [hnext] using runLoop_RAISE_VARARGS_1 P om n s c exc ev rest rt' hc (by rw [hnext]; exact hsp) hst hprev hown het hr
            · have hnone : getExceptionHandler c.exceptiontable s.regs.next = none := by simp [het, getExceptionHandler_empty]
              simpa [hnext] using runLoop_RAISE_VARARGS_2_uncaught_top P om n s c cause exc ev rest rt' hc (by rw [hnext]; exact hsp) hst hprev hown hnone hr
          · simp only [ha] at hchk; cases hchk
  | jumpForward tgt =>
      dsimp only [CfgTerm2Outcome]
      unfold checkCfgTerm2 at hchk
      cases hi : isOp0 c pc .JUMP_FORWARD with
      | none => simp [hi] at hchk
      | some ij =>
          simp only [hi] at hchk
          by_cases ha : (pc + 1 + ij.arg == tgt) = true
          · have hsp := isOp0_spec c pc .JUMP_FORWARD ij hi
            let s1 : St := { s with regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next }, next := s.regs.next + 1 + ij.arg } }
            have hr := runLoop_JUMP_FORWARD P om n s c ij.arg hc (by rw [hnext]; exact hsp)
            exact ⟨s1, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; rw [hnext, beq_iff_eq.mp ha], rfl, rfl, hr⟩
          · simp only [ha] at hchk; cases hchk
  | jumpBackward tgt noInt =>
      dsimp only [CfgTerm2Outcome]
      cases noInt with
      | false =>
          unfold checkCfgTerm2 at hchk
          cases hi : isOp0 c pc .JUMP_BACKWARD with
          | none => simp [hi] at hchk
          | some ij =>
              simp only [hi] at hchk
              by_cases ha : (ij.arg ≤ pc + 2 && pc + 2 - ij.arg == tgt) = true
              · simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ha
                have hsp := isOp0_spec c pc .JUMP_BACKWARD ij hi
                let s1 : St := { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next }, next := s.regs.next + 2 - ij.arg }, stack := s.stack }
                have hr := runLoop_JUMP_BACKWARD P om n s c ij.arg hc (by rw [hnext]; exact hsp) hpre
                exact ⟨fun _ => hpre, s1, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; rw [hnext, ha.2], rfl, rfl, hr⟩
              · simp only [ha] at hchk; cases hchk
      | true =>
          unfold checkCfgTerm2 at hchk
          cases hi : isOp0 c pc .JUMP_BACKWARD_NO_INTERRUPT with
          | none => simp [hi] at hchk
          | some ij =>
              simp only [hi] at hchk
              by_cases ha : (ij.arg ≤ pc + 1 && pc + 1 - ij.arg == tgt) = true
              · simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ha
                have hsp := isOp0_spec c pc .JUMP_BACKWARD_NO_INTERRUPT ij hi
                let s1 : St := { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next }, next := s.regs.next + 1 - ij.arg }, stack := s.stack }
                have hr := runLoop_JUMP_BACKWARD_NO_INTERRUPT P om n s c ij.arg hc (by rw [hnext]; exact hsp)
                exact ⟨fun h => Bool.noConfusion h, s1, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; rw [hnext, ha.2], rfl, rfl, hr⟩
              · simp only [ha] at hchk; cases hchk
  | popJumpIf kind thenTgt elseTgt =>
      dsimp only [CfgTerm2Outcome]
      unfold checkCfgTerm2 at hchk
      cases hi : isOp0 c pc kind.toOp with
      | none => simp [hi] at hchk
      | some ij =>
          simp only [hi] at hchk
          by_cases ha : (condJumpNext c pc ij.arg false == thenTgt && condJumpNext c pc ij.arg true == elseTgt) = true
          · simp only [Bool.and_eq_true, beq_iff_eq] at ha
            have hsp := isOp0_spec c pc kind.toOp ij hi
            cases kind with
            | ifFalse =>
                intro b rest hst
                let s1 : St := { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next }, next := condJumpNext c s.regs.next ij.arg (!b) }, stack := rest }
                have hr := runLoop_POP_JUMP_IF_FALSE P om n s c ij.arg b rest hc (by rw [hnext]; exact hsp) hst
                exact ⟨s1, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; cases b <;> simp [hnext, ha.1, ha.2], rfl, rfl, hr⟩
            | ifTrue =>
                intro b rest hst
                let s1 : St := { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next }, next := condJumpNext c s.regs.next ij.arg b }, stack := rest }
                have hr := runLoop_POP_JUMP_IF_TRUE P om n s c ij.arg b rest hc (by rw [hnext]; exact hsp) hst
                exact ⟨s1, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; cases b <;> simp [hnext, ha.1, ha.2], rfl, rfl, hr⟩
            | ifNone =>
                intro v rest hst
                let s1 : St := { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next }, next := condJumpNext c s.regs.next ij.arg (v == .none) }, stack := rest }
                have hr := runLoop_POP_JUMP_IF_NONE P om n s c ij.arg v rest hc (by rw [hnext]; exact hsp) hst
                exact ⟨s1, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; cases hv : (v == .none) <;> simp [hnext, hv, ha.1, ha.2], rfl, rfl, hr⟩
            | ifNotNone =>
                intro v rest hst
                let s1 : St := { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next }, next := condJumpNext c s.regs.next ij.arg (!(v == .none)) }, stack := rest }
                have hr := runLoop_POP_JUMP_IF_NOT_NONE P om n s c ij.arg v rest hc (by rw [hnext]; exact hsp) hst
                exact ⟨s1, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; cases hv : (v == .none) <;> simp [hnext, hv, ha.1, ha.2], rfl, rfl, hr⟩
          · simp only [ha] at hchk; cases hchk
  | forIter bodyTgt exitTgt =>
      dsimp only [CfgTerm2Outcome]
      unfold checkCfgTerm2 at hchk
      cases hi : isOp0 c pc .FOR_ITER with
      | none => simp [hi] at hchk
      | some ij =>
          simp only [hi] at hchk
          by_cases ha : (pc + 2 == bodyTgt && pc + 2 + (ij.arg + 1) == exitTgt) = true
          · simp only [Bool.and_eq_true, beq_iff_eq] at ha
            have hsp := isOp0_spec c pc .FOR_ITER ij hi
            intro idx iter rest hst
            refine ⟨fun v idx' rt' hvn => ?_, fun rt' hvd => ?_⟩
            · let s1 : St := { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next }, next := s.regs.next + 2 }, stack := v :: idx' :: iter :: rest }
              have hr := runLoop_FOR_ITER_next P om n s c ij.arg idx iter v idx' rest rt' hc (by rw [hnext]; exact hsp) hst (hvn _)
              exact ⟨s1, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; rw [hnext, ha.1], rfl, rfl, hr⟩
            · let s1 : St := { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next }, next := s.regs.next + 2 + (ij.arg + 1) }, stack := idx :: iter :: rest }
              have hr := runLoop_FOR_ITER_done P om n s c ij.arg idx iter rest rt' hc (by rw [hnext]; exact hsp) hst (hvd _)
              exact ⟨s1, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; rw [hnext, ha.2], rfl, rfl, hr⟩
          · simp only [ha] at hchk; cases hchk

/-- Edge-closure extraction for validated block terminators. -/
theorem checkTermEdges_targets_in {table : List (Nat × Nat)} {d : Nat} {term : CfgTerm2}
    (h : checkTermEdges table d term = true) :
    ∀ t ∈ term.targets, ∃ dt, (t, dt) ∈ table := by
  cases term with
  | fallthrough t | jumpForward t | jumpBackward t _ =>
      intro x hx
      simp only [CfgTerm2.targets, List.mem_singleton] at hx
      subst hx
      exact ⟨d, checkEdgeDepth_sound h⟩
  | retVal | raiseVarargs _ =>
      intro x hx
      simp [CfgTerm2.targets] at hx
  | popJumpIf _ t1 t2 =>
      unfold checkTermEdges at h
      simp only [Bool.and_eq_true] at h
      intro x hx
      simp only [CfgTerm2.targets, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl
      · exact ⟨d - 1, checkEdgeDepth_sound h.1.2⟩
      · exact ⟨d - 1, checkEdgeDepth_sound h.2⟩
  | forIter t1 t2 =>
      unfold checkTermEdges at h
      simp only [Bool.and_eq_true] at h
      intro x hx
      simp only [CfgTerm2.targets, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl
      · exact ⟨d + 1, checkEdgeDepth_sound h.1.2⟩
      · exact ⟨d, checkEdgeDepth_sound h.2⟩

/-- Master soundness theorem for `checkCfgCompile2`: a validated `Code` object steps
through `RESUME` into a closed, stack-balanced CFG rooted at `(entryPc = 2, depth = 0)`
whose blocks obey exact `runLoop` semantics (`checkCfgOps2_sound`, `checkCfgTerm2_sound`). -/
theorem checkCfgCompile2_sound (P : Program) (om : ObjModel) (n : Nat)
    (c : Code) (prog : CfgProg2) (s : St)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = 0)
    (hpend : s.regs.rt.pendingExc = .null)
    (hchk : checkCfgCompile2 c prog = true) :
    ∃ (arg : Nat) (s1 : St),
      c.instrs[0]? = some { op := .RESUME, arg := arg } ∧
      SameFrameMeta2 s s1 ∧ s1.regs.next = 2 ∧ s1.stack = s.stack ∧ s1.regs.rt = s.regs.rt ∧
      runLoop P om (n + 1) s = runLoop P om n s1 ∧
      (2, 0) ∈ blockDepthTable prog.blocks ∧
      (∀ b ∈ prog.blocks, ∃ endPc endD,
        checkCfgOps2 c b.entryPc b.ops = some endPc ∧
        checkStackOps b.entryDepth b.ops = some endD ∧
        checkCfgTerm2 c endPc b.term = some () ∧
        (∀ t ∈ b.term.targets, ∃ dt, (t, dt) ∈ blockDepthTable prog.blocks)) := by
  unfold checkCfgCompile2 at hchk
  cases hres : isOp0 c 0 .RESUME with
  | none => simp [hres] at hchk
  | some ir =>
      simp only [hres, Bool.and_eq_true, List.all_eq_true] at hchk
      have hi0 := isOp0_spec c 0 .RESUME ir hres
      let s1 : St := { s with regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next }, next := s.regs.next + 2 } }
      have hr := runLoop_RESUME P om n s c ir.arg hc (by rw [hnext]; exact hi0) hpend
      refine ⟨ir.arg, s1, hi0, ⟨rfl, rfl, rfl, rfl, rfl⟩, by dsimp [s1]; rw [hnext], rfl, rfl, hr,
        checkEdgeDepth_sound hchk.1, ?_⟩
      intro b hb
      have hbl := hchk.2 b hb
      unfold checkCfgBlock2 at hbl
      cases ho : checkCfgOps2 c b.entryPc b.ops with
      | none => simp [ho] at hbl
      | some endPc =>
          cases hd : checkStackOps b.entryDepth b.ops with
          | none => simp [ho, hd] at hbl
          | some endD =>
              simp only [ho, hd] at hbl
              cases ht : checkCfgTerm2 c endPc b.term with
              | none => simp [ht] at hbl
              | some u =>
                  cases u
                  simp only [ht] at hbl
                  exact ⟨endPc, endD, rfl, rfl, ht, checkTermEdges_targets_in hbl⟩

end PyLean.Tier2.CompileValidatorCFG2
