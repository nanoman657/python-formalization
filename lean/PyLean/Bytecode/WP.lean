import PyLean.Bytecode.Exec
import PyLean.Bytecode.SpecLocals
import PyLean.Bytecode.SpecJumps
import PyLean.Bytecode.SpecFast
import PyLean.Bytecode.SpecBasic

/-!
Certified weakest-precondition (WP) step engine for `PyLean.Bytecode.runLoop` and
`evalFrame` (CPython 3.15.2 deep-embedded bytecode interpreter).

Every single-opcode lemma directly reduces `runLoop P om (n + 1) s` using `stk_ok`,
`stk_err`, `stkK_ok`, `stkK_err`, and `bc_simp`, avoiding any full unfolding of
`execOp`'s 234-way pattern match in downstream proofs.
-/

namespace PyLean.Bytecode.WP

open PyLean.Bytecode
open PyLean.Bytecode.Uop

/-- The evaluation context passed by `runLoop` at step `n + 1`. -/
abbrev evalCtx (P : Program) (om : ObjModel) (n : Nat) : Ctx :=
  { evalFrame := evalWith P (runLoop P om n) }

/-- The instruction environment built by `stepInstr` at instruction `ins` and offset `this`. -/
abbrev stepEnv (P : Program) (om : ObjModel) (n : Nat) (ins : Instr) (this : Nat) : Env :=
  { P := P, om := om, ctx := evalCtx P om n, opcode := ins.op, oparg := ins.arg,
    this := this, cache := ins.cache }

/-- Initial machine state after entering top-level frame `f`. -/
def enterState (f : Frame) (rt : Rt) : St :=
  { regs := { rt := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
              frame := f
              prev := [entryFrame]
              next := f.instrPtr }
    stack := f.stack }

/-- Final runtime state after an uncaught top-level exception `ev` unwinds `f`. -/
def excFinalRt (P : Program) (f : Frame) (ev : Val) (rt : Rt) : Rt :=
  let rt1 := tracebackHere P f ev rt
  { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining + 1 }

/-- `excFinalRt` depends only on the frame's `owner`, `code`, and `instrPtr`, not `fast`/`stack`. -/
theorem excFinalRt_congr {P : Program} {f1 f2 : Frame} {ev : Val} {rt : Rt}
    (hown : f1.owner = f2.owner) (hcode : f1.code = f2.code) (hptr : f1.instrPtr = f2.instrPtr) :
    excFinalRt P f1 ev rt = excFinalRt P f2 ev rt := by
  have hfi : frameIncomplete P f1 = frameIncomplete P f2 := by
    simp only [frameIncomplete, hown, hcode, hptr]
  have htb : tracebackHere P f1 ev rt = tracebackHere P f2 ev rt := by
    simp only [tracebackHere, hfi, hcode, hptr]
  simp only [excFinalRt, htb]

/-- `evalFrame` enters `runLoop` cleanly when `0 < rt.pyRecursionRemaining`. -/
theorem evalFrame_enter (P : Program) (om : ObjModel) (fuel : Nat) (f : Frame) (rt : Rt)
    (hrec : 0 < rt.pyRecursionRemaining) :
    evalFrame P om fuel f none rt = runLoop P om fuel (enterState f rt) := by
  have hle : ¬ (rt.pyRecursionRemaining ≤ 0) := by omega
  simp [evalFrame, evalWith, enterEval, afterInstr, startFrame, tryExc, enterRecursivePy, hle,
    bind, EStateM.bind, BM.lift, RM.lift, liftM, monadLift, MonadLift.monadLift,
    getFrame, setNext, pure, EStateM.pure, enterState]

theorem stkK_ok {p q : Nat} {f : List Val → BM (List Val)} {s : St} {outs : List Val} {r : Regs}
    (hp : p ≤ s.stack.length) (hf : f (s.stack.take p).reverse s.regs = .ok outs r)
    (hq : outs.length = q) :
    stkK p q f s = .ok () { regs := r, stack := outs.reverse ++ s.stack.drop p } := by
  subst hq
  simp [stkK, peekN, popN, hp, bind, EStateM.bind, BM.lift, hf, pushAll, pure, EStateM.pure]

theorem stkK_err {p q : Nat} {f : List Val → BM (List Val)} {s : St} {e : Err} {r : Regs}
    (hp : p ≤ s.stack.length) (hf : f (s.stack.take p).reverse s.regs = .error e r) :
    stkK p q f s = .error e { regs := r, stack := s.stack } := by
  simp [stkK, peekN, hp, bind, EStateM.bind, BM.lift, hf]

theorem getExceptionHandler_empty (k : Nat) : getExceptionHandler #[] k = none := by
  simp [getExceptionHandler, maxLinearSearch, scanTable]

theorem stepInstr_dispatch (P : Program) (om : ObjModel) (ctx : Ctx) (s : St) (c : Code)
    (ins : Instr) (hc : P[s.regs.frame.code]? = some c) (hi : c.instrs[s.regs.next]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG) :
    stepInstr P om ctx s 6 0 =
      execOp { P := P, om := om, ctx := ctx, opcode := ins.op, oparg := ins.arg,
               this := s.regs.next, cache := ins.cache } ins.op (beginInstr ins.op s) := by
  have hb : (ins.op == .EXTENDED_ARG) = false := by simpa using hne
  simp [stepInstr, hc, hi, hb]

theorem runLoop_step_ok (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (ins : Instr) (hc : P[s.regs.frame.code]? = some c) (hi : c.instrs[s.regs.next]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG)
    (hex : execOp (stepEnv P om n ins s.regs.next) ins.op (beginInstr ins.op s) = .ok () s') :
    runLoop P om (n + 1) s = runLoop P om n s' := by
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s' => runLoop P om n s'
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) s c ins hc hi hne, hex]
  rfl

theorem runLoop_step_dispatch (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (ins : Instr) (hc : P[s.regs.frame.code]? = some c) (hi : c.instrs[s.regs.next]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG)
    (hex : execOp (stepEnv P om n ins s.regs.next) ins.op (beginInstr ins.op s) = .error .dispatch s') :
    runLoop P om (n + 1) s = runLoop P om n s' := by
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s' => runLoop P om n s'
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) s c ins hc hi hne, hex]
  rfl

theorem unwind_top_empty (P : Program) (c : Code) (ev : Val) (s : St)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hc : P[s.regs.frame.code]? = some c) (het : c.exceptiontable = #[]) :
    unwind P 3 ev s = .raised ev { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 } := by
  have htab : (if s.regs.next = 0 then none else getExceptionHandler c.exceptiontable (s.regs.next - 1)) = none := by
    split <;> simp [het, getExceptionHandler_empty]
  simp [unwind, hc, htab, leaveRecursivePy, hprev, frameClearAndPop, hown, pure, EStateM.pure,
    entryFrame, bind, EStateM.bind]

theorem runLoop_step_exc_top (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (ins : Instr) (ev : Val)
    (hc : P[s.regs.frame.code]? = some c) (hi : c.instrs[s.regs.next]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG)
    (hprev : s'.regs.prev = [entryFrame]) (hown : s'.regs.frame.owner = .thread)
    (hc' : P[s'.regs.frame.code]? = some c) (het : c.exceptiontable = #[])
    (hex : execOp (stepEnv P om n ins s.regs.next) ins.op (beginInstr ins.op s) = .error (.exc ev) s') :
    runLoop P om (n + 1) s = .error (.exc ev) (excFinalRt P s'.regs.frame ev s'.regs.rt) := by
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s' => runLoop P om n s'
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) s c ins hc hi hne, hex]
  simp only [afterInstr]
  have hprev' : ({ regs := { s'.regs with rt := tracebackHere P s'.regs.frame ev s'.regs.rt }, stack := s'.stack } : St).regs.prev = [entryFrame] := hprev
  have hown' : ({ regs := { s'.regs with rt := tracebackHere P s'.regs.frame ev s'.regs.rt }, stack := s'.stack } : St).regs.frame.owner = .thread := hown
  have hc'' : P[({ regs := { s'.regs with rt := tracebackHere P s'.regs.frame ev s'.regs.rt }, stack := s'.stack } : St).regs.frame.code]? = some c := hc'
  rw [show s'.regs.prev.length + 2 = 3 by simp [hprev]]
  rw [show ({ regs := have __src := s'.regs; { rt := tracebackHere P s'.regs.frame ev s'.regs.rt, frame := __src.frame, prev := __src.prev, next := __src.next }, stack := s'.stack } : St) =
    { regs := { s'.regs with rt := tracebackHere P s'.regs.frame ev s'.regs.rt }, stack := s'.stack } from rfl]
  rw [unwind_top_empty P c ev _ hprev' hown' hc'' het]
  rfl

/-! ## `RETURN_VALUE` (both caller-returning and top-level exit) -/

theorem runLoop_RETURN_VALUE_caller (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (rest : List Val) (caller : Frame) (prevRest : List Frame)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RETURN_VALUE, arg := arg })
    (hst : s.stack = v :: rest) (hprev : s.regs.prev = caller :: prevRest)
    (hown : s.regs.frame.owner = .thread) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { rt := { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 }
                    frame := caller
                    prev := prevRest
                    next := caller.instrPtr + caller.returnOffset }
          stack := v :: caller.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨⟨rt, fr, prev, nx⟩, stk0⟩
  simp only [] at hst hprev hown
  subst hst hprev
  simp only [execOp, RETURN_VALUE, beginInstr, popN, List.length_cons, Nat.le_add_left,
    ↓reduceIte, List.take_succ_cons, List.take_zero, List.reverse_singleton, List.headD_cons,
    getFrame, leaveRecursivePy, popToPrevious, frameClearAndPop, hown, loadIp, pushAll,
    bind, EStateM.bind, BM.lift, RM.lift, liftM, monadLift, MonadLift.monadLift,
    pure, EStateM.pure, List.drop_succ_cons, List.drop_zero]
  rfl

theorem runLoop_RETURN_VALUE_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (tc : Code) (arg : Nat) (v : Val) (rest : List Val)
    (htr : P[0]? = some tc) (htri : tc.instrs[1]? = some { op := .INTERPRETER_EXIT, arg := 0 })
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RETURN_VALUE, arg := arg })
    (hst : s.stack = v :: rest) (hprev : s.regs.prev = [entryFrame])
    (hown : s.regs.frame.owner = .thread) :
    runLoop P om (n + 2) s =
      .ok v { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 } := by
  rw [runLoop_RETURN_VALUE_caller P om (n + 1) s c arg v rest entryFrame [] hc hi hst hprev hown]
  change (match afterInstr P (stepInstr P om (evalCtx P om n) _ 6 0) with
    | .cont s' => runLoop P om n s'
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) _ tc { op := .INTERPRETER_EXIT, arg := 0 } htr htri (by simp)]
  simp [execOp, INTERPRETER_EXIT, beginInstr, popN, throw, throwThe, MonadExcept.throw,
    EStateM.throw, MonadExceptOf.throw, bind, EStateM.bind, afterInstr, entryFrame]

/-! ## Control flow & basic stack / local / constant instructions -/

theorem runLoop_RESUME (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RESUME, arg := arg })
    (hp : s.regs.rt.pendingExc = .null) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { s with regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                       next := s.regs.next + 2 } } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  have hpeq : (s.regs.rt.pendingExc == .null) = true := by simpa using hp
  have hsz : instrSize .RESUME = 2 := by decide
  simp only [execOp, RESUME, _LOAD_BYTECODE, _MAYBE_INSTRUMENT, _QUICKEN_RESUME,
    _CHECK_PERIODIC_IF_NOT_YIELD_FROM, _CHECK_PERIODIC, beginInstr, hsz]
  split <;> simp [checkPeriodics, BM.lift, RM.lift, liftM, monadLift, MonadLift.monadLift,
    hpeq, bind, EStateM.bind, pure, EStateM.pure]

theorem runLoop_NOT_TAKEN (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .NOT_TAKEN, arg := arg }) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { s with regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                       next := s.regs.next + 1 } } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  have hsz : instrSize .NOT_TAKEN = 1 := by decide
  simp only [execOp, NOT_TAKEN, NOP, beginInstr, hsz, pure, EStateM.pure]
  rfl

theorem runLoop_NOP (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .NOP, arg := arg }) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { s with regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                       next := s.regs.next + 1 } } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  have hsz : instrSize .NOP = 1 := by decide
  simp only [execOp, NOP, beginInstr, hsz, pure, EStateM.pure]
  rfl

theorem runLoop_LOAD_FAST (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat) (v : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_FAST, arg := arg })
    (hv : s.regs.frame.fast[arg]? = some v) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := v :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  have hv' : (beginInstr .LOAD_FAST s).regs.frame.fast[(stepEnv P om n { op := .LOAD_FAST, arg := arg } s.regs.next).oparg]? = some v := by
    simpa [beginInstr] using hv
  have h1 := (loadFastPushes_proven (stepEnv P om n { op := .LOAD_FAST, arg := arg } s.regs.next)
    (beginInstr .LOAD_FAST s) v hv').1
  simpa [beginInstr, show instrSize .LOAD_FAST = 1 from by decide] using h1

theorem runLoop_LOAD_FAST_BORROW (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat) (v : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_BORROW, arg := arg })
    (hv : s.regs.frame.fast[arg]? = some v) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := v :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  have hv' : (beginInstr .LOAD_FAST_BORROW s).regs.frame.fast[(stepEnv P om n { op := .LOAD_FAST_BORROW, arg := arg } s.regs.next).oparg]? = some v := by
    simpa [beginInstr] using hv
  have h1 := (loadFastPushes_proven (stepEnv P om n { op := .LOAD_FAST_BORROW, arg := arg } s.regs.next)
    (beginInstr .LOAD_FAST_BORROW s) v hv').2
  simpa [beginInstr, show instrSize .LOAD_FAST_BORROW = 1 from by decide] using h1

theorem runLoop_LOAD_FAST_LOAD_FAST (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (a b : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hins : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_LOAD_FAST, arg := arg })
    (ha : s.regs.frame.fast[arg >>> 4]? = some a)
    (hb : s.regs.frame.fast[arg &&& 15]? = some b) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := b :: a :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hins (by simp) ?_
  let e := stepEnv P om n { op := .LOAD_FAST_LOAD_FAST, arg := arg } s.regs.next
  let s0 := beginInstr .LOAD_FAST_LOAD_FAST s
  have ha' : s0.regs.frame.fast[e.oparg >>> 4]? = some a := by simpa [s0, beginInstr, e] using ha
  have hb' : s0.regs.frame.fast[e.oparg &&& 15]? = some b := by simpa [s0, beginInstr, e] using hb
  have hexp := (superinstructionsExpand_proven e s0 a b ha' hb').1
  have h1 := (loadFastPushes_proven (PyLean.Bytecode.hi e) s0 a ha').1
  have h2 := (loadFastPushes_proven (PyLean.Bytecode.lo e) { s0 with stack := a :: s0.stack } b hb').1
  rw [hexp]
  simp only [SeqRight.seqRight, EStateM.seqRight, EStateM.bind, bind, h1, h2]
  simp [s0, beginInstr, show instrSize .LOAD_FAST_LOAD_FAST = 1 from by decide]

theorem runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (arg : Nat) (a b : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hins : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := arg })
    (ha : s.regs.frame.fast[arg >>> 4]? = some a)
    (hb : s.regs.frame.fast[arg &&& 15]? = some b) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := b :: a :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hins (by simp) ?_
  let e := stepEnv P om n { op := .LOAD_FAST_BORROW_LOAD_FAST_BORROW, arg := arg } s.regs.next
  let s0 := beginInstr .LOAD_FAST_BORROW_LOAD_FAST_BORROW s
  have ha' : s0.regs.frame.fast[e.oparg >>> 4]? = some a := by simpa [s0, beginInstr, e] using ha
  have hb' : s0.regs.frame.fast[e.oparg &&& 15]? = some b := by simpa [s0, beginInstr, e] using hb
  have hexp := (superinstructionsExpand_proven e s0 a b ha' hb').2
  have h1 := (loadFastPushes_proven (PyLean.Bytecode.hi e) s0 a ha').2
  have h2 := (loadFastPushes_proven (PyLean.Bytecode.lo e) { s0 with stack := a :: s0.stack } b hb').2
  rw [hexp]
  simp only [SeqRight.seqRight, EStateM.seqRight, EStateM.bind, bind, h1, h2]
  simp [s0, beginInstr, show instrSize .LOAD_FAST_BORROW_LOAD_FAST_BORROW = 1 from by decide]

theorem runLoop_STORE_FAST (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_FAST, arg := arg })
    (hst : s.stack = v :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            frame := { s.regs.frame with instrPtr := s.regs.next, fast := s.regs.frame.fast.setIfInBounds arg v }
            next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  have h1 := storeFast_ok (stepEnv P om n { op := .STORE_FAST, arg := arg } regs.next)
    (beginInstr .STORE_FAST { regs := regs, stack := v :: rest }).regs v rest
  simpa [beginInstr, withLocal, show instrSize .STORE_FAST = 1 from by decide] using h1

theorem runLoop_STORE_FAST_STORE_FAST (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (x y : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_FAST_STORE_FAST, arg := arg })
    (hst : s.stack = x :: y :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            frame := { s.regs.frame with
              instrPtr := s.regs.next
              fast := (s.regs.frame.fast.setIfInBounds (arg >>> 4) x).setIfInBounds (arg &&& 15) y }
            next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk 2 0 _ _ = _
  refine (stk_ok (outs := []) (r := { (beginInstr .STORE_FAST_STORE_FAST { regs := regs, stack := x :: y :: rest }).regs with
    frame := { (beginInstr .STORE_FAST_STORE_FAST { regs := regs, stack := x :: y :: rest }).regs.frame with
      fast := (regs.frame.fast.setIfInBounds (arg >>> 4) x).setIfInBounds (arg &&& 15) y } })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, setLocal, bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .STORE_FAST_STORE_FAST = 1 from by decide]

theorem runLoop_LOAD_CONST (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (k : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_CONST, arg := arg })
    (hk : c.consts[arg]? = some k) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := k :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  let e := stepEnv P om n { op := .LOAD_CONST, arg := arg } s.regs.next
  let s0 := beginInstr .LOAD_CONST s
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hk' : c.consts[e.oparg]? = some k := hk
  have h1 := (loadConstRules_proven e s0 c k hc' hk').1
  simpa [s0, beginInstr, show instrSize .LOAD_CONST = 1 from by decide] using h1

theorem runLoop_LOAD_SMALL_INT (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_SMALL_INT, arg := arg }) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .int arg :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  show stk 0 1 _ _ = _
  refine (stk_ok (outs := [.int arg]) (r := _) (by simp) rfl rfl).trans ?_
  simp [beginInstr, show instrSize .LOAD_SMALL_INT = 1 from by decide]

/-- Decode `LOAD_COMMON_CONSTANT oparg` value. -/
def commonConstVal : Nat → Option Val
  | 0 => some (.cls "AssertionError")
  | 1 => some (.cls "NotImplementedError")
  | 2 => some (.cls "tuple")
  | 3 => some (.builtin "all")
  | 4 => some (.builtin "any")
  | 5 => some (.cls "list")
  | 6 => some (.cls "set")
  | 7 => some .none
  | 8 => some (.str "")
  | 9 => some (.bool true)
  | 10 => some (.bool false)
  | 11 => some (.int (-1))
  | _ => none

theorem runLoop_LOAD_COMMON_CONSTANT (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_COMMON_CONSTANT, arg := arg })
    (hv : commonConstVal arg = some v) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := v :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases arg with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | k <;>
    simp [commonConstVal] at hv
  all_goals
    subst hv
    show stk 0 1 _ _ = _
    refine (stk_ok (outs := [_]) (r := _) (by simp [beginInstr]) rfl rfl).trans ?_
    simp [beginInstr, show instrSize .LOAD_COMMON_CONSTANT = 1 from by decide]

theorem runLoop_PUSH_NULL (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .PUSH_NULL, arg := arg }) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .null :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  show stk 0 1 _ _ = _
  refine (stk_ok (outs := [.null]) (r := _) (by simp) rfl rfl).trans ?_
  simp [beginInstr, show instrSize .PUSH_NULL = 1 from by decide]

theorem runLoop_POP_TOP (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat)
    (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_TOP, arg := arg })
    (hst : s.stack = v :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  have h1 := (stackDrops_proven (stepEnv P om n { op := .POP_TOP, arg := arg } regs.next)
    (beginInstr .POP_TOP { regs := regs, stack := v :: rest }).regs v v v rest).1
  simpa [beginInstr, show instrSize .POP_TOP = 1 from by decide] using h1

theorem runLoop_COPY (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat)
    (top : List Val) (b : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .COPY, arg := arg })
    (hst : s.stack = top ++ b :: rest) (hlen : top.length + 1 = arg) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := b :: top ++ b :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  have h1 := copyRules_proven (stepEnv P om n { op := .COPY, arg := arg } regs.next)
    (beginInstr .COPY { regs := regs, stack := top ++ b :: rest }).regs top b rest hlen
  simpa [beginInstr, show instrSize .COPY = 1 from by decide] using h1

theorem runLoop_SWAP (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat)
    (t b : Val) (mid rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .SWAP, arg := arg })
    (hst : s.stack = t :: mid ++ b :: rest) (hlen : mid.length + 2 = arg) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := b :: mid ++ t :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  have h1 := swap_step (stepEnv P om n { op := .SWAP, arg := arg } regs.next)
    (beginInstr .SWAP { regs := regs, stack := t :: mid ++ b :: rest }).regs t b mid rest hlen
  simpa [beginInstr, show instrSize .SWAP = 1 from by decide] using h1

/-! ## `LOAD_GLOBAL` and `LOAD_ATTR` -/

theorem runLoop_LOAD_GLOBAL_ok0 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (v : Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_GLOBAL, arg := arg })
    (hpnull : arg &&& 1 = 0)
    (hname : c.names[arg >>> 1]? = some name)
    (hglob : (loadGlobal (stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next) name)
      (beginInstr .LOAD_GLOBAL s).regs = .ok v { (beginInstr .LOAD_GLOBAL s).regs with rt := rt' }) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 5 }
          stack := v :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  let e := stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next
  let s0 := beginInstr .LOAD_GLOBAL s
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hglob' : loadGlobal e name s0.regs = .ok v { s0.regs with rt := rt' } := hglob
  have hg1 : _LOAD_GLOBAL e s0 = .ok () { regs := { s0.regs with rt := rt' }, stack := v :: s0.stack } := by
    show stk 0 1 _ s0 = _
    refine (stk_ok (outs := [v]) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) (by
      simp [bind, EStateM.bind, hname', hglob', pure, EStateM.pure]) rfl).trans ?_
    simp [s0]
  have hp1 : _PUSH_NULL_CONDITIONAL e { regs := { s0.regs with rt := rt' }, stack := v :: s0.stack } =
      .ok () { regs := { s0.regs with rt := rt' }, stack := v :: s0.stack } := by
    show stk 0 (e.oparg &&& 1) _ _ = _
    rw [show e.oparg &&& 1 = 0 from hpnull]
    refine (stk_ok (outs := []) (r := { s0.regs with rt := rt' }) (by simp)
      (by simp [hpnull, e, pure, EStateM.pure]) rfl).trans ?_
    simp
  simp only [execOp, LOAD_GLOBAL, _SPECIALIZE_LOAD_GLOBAL, bind, EStateM.bind, pure, EStateM.pure]
  change ((_LOAD_GLOBAL e >>= fun _ => _PUSH_NULL_CONDITIONAL e) s0) = _
  simp only [bind, EStateM.bind, hg1]
  rw [hp1]
  simp [s0, beginInstr, show instrSize .LOAD_GLOBAL = 5 from by decide]

theorem runLoop_LOAD_GLOBAL_ok1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (v : Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_GLOBAL, arg := arg })
    (hpnull : arg &&& 1 = 1)
    (hname : c.names[arg >>> 1]? = some name)
    (hglob : (loadGlobal (stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next) name)
      (beginInstr .LOAD_GLOBAL s).regs = .ok v { (beginInstr .LOAD_GLOBAL s).regs with rt := rt' }) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 5 }
          stack := .null :: v :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  let e := stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next
  let s0 := beginInstr .LOAD_GLOBAL s
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hglob' : loadGlobal e name s0.regs = .ok v { s0.regs with rt := rt' } := hglob
  have hg1 : _LOAD_GLOBAL e s0 = .ok () { regs := { s0.regs with rt := rt' }, stack := v :: s0.stack } := by
    show stk 0 1 _ s0 = _
    refine (stk_ok (outs := [v]) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) (by
      simp [bind, EStateM.bind, hname', hglob', pure, EStateM.pure]) rfl).trans ?_
    simp [s0]
  have hp1 : _PUSH_NULL_CONDITIONAL e { regs := { s0.regs with rt := rt' }, stack := v :: s0.stack } =
      .ok () { regs := { s0.regs with rt := rt' }, stack := .null :: v :: s0.stack } := by
    show stk 0 (e.oparg &&& 1) _ _ = _
    rw [show e.oparg &&& 1 = 1 from hpnull]
    refine (stk_ok (outs := [.null]) (r := { s0.regs with rt := rt' }) (by simp)
      (by simp [hpnull, e, pure, EStateM.pure]) rfl).trans ?_
    simp
  simp only [execOp, LOAD_GLOBAL, _SPECIALIZE_LOAD_GLOBAL, bind, EStateM.bind, pure, EStateM.pure]
  change ((_LOAD_GLOBAL e >>= fun _ => _PUSH_NULL_CONDITIONAL e) s0) = _
  simp only [bind, EStateM.bind, hg1]
  rw [hp1]
  simp [s0, beginInstr, show instrSize .LOAD_GLOBAL = 5 from by decide]

theorem runLoop_LOAD_GLOBAL_err (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (ev : Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_GLOBAL, arg := arg })
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (hname : c.names[arg >>> 1]? = some name)
    (hglob : (loadGlobal (stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next) name)
      (beginInstr .LOAD_GLOBAL s).regs = .error (.exc ev) { (beginInstr .LOAD_GLOBAL s).regs with rt := rt' }) :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  let e := stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next
  let s0 := beginInstr .LOAD_GLOBAL s
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hglob' : loadGlobal e name s0.regs = .error (.exc ev) { s0.regs with rt := rt' } := hglob
  have hg1 : _LOAD_GLOBAL e s0 = .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := s0.stack } := by
    show stk 0 1 _ s0 = _
    exact stk_err (by simp [s0, beginInstr]) (by simp [bind, EStateM.bind, hname', hglob'])
  have hex : execOp e .LOAD_GLOBAL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := s0.stack } := by
    simp only [execOp, LOAD_GLOBAL, _SPECIALIZE_LOAD_GLOBAL, bind, EStateM.bind, pure, EStateM.pure]
    change ((_LOAD_GLOBAL e >>= fun _ => _PUSH_NULL_CONDITIONAL e) s0) = _
    simp [bind, EStateM.bind, hg1]
  have hstep := runLoop_step_exc_top P om n s _ c { op := .LOAD_GLOBAL, arg := arg } ev hc hi
    (by simp) (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

/-- Exact dictionary helper for `loadGlobal` when `f.globals` is an exact dict holding `name`. -/
theorem loadGlobal_globals_hit (e : Env) (regs : Regs) (a : Addr) (d : DictObj) (name : String) (v : Val)
    (hfg : regs.frame.globals = .ref a) (hdict : regs.rt.heap[a]? = some (.dict d))
    (hd : dictGetStr (.ref a) name regs.rt = .ok (some v) regs.rt) :
    loadGlobal e name regs = .ok v regs := by
  simp [loadGlobal, getFrame, optItem, isExactDict, getObj, hfg, hdict, hd,
    bind, EStateM.bind, RM.lift, BM.lift, liftM, monadLift, MonadLift.monadLift, pure, EStateM.pure]

/-- `LOAD_GLOBAL` when `f.globals` is an exact dict missing `name`, falling back to `f.builtins`. -/
theorem loadGlobal_builtins_hit (e : Env) (regs : Regs) (ag ab : Addr) (dg db : DictObj)
    (name : String) (v : Val)
    (hfg : regs.frame.globals = .ref ag) (hdg : regs.rt.heap[ag]? = some (.dict dg))
    (hmiss : dictGetStr (.ref ag) name regs.rt = .ok none regs.rt)
    (hfb : regs.frame.builtins = .ref ab) (hdb : regs.rt.heap[ab]? = some (.dict db))
    (hhit : dictGetStr (.ref ab) name regs.rt = .ok (some v) regs.rt) :
    loadGlobal e name regs = .ok v regs := by
  simp [loadGlobal, getFrame, optItem, isExactDict, getObj, hfg, hdg, hmiss, hfb, hdb, hhit,
    bind, EStateM.bind, RM.lift, BM.lift, liftM, monadLift, MonadLift.monadLift, pure, EStateM.pure]

theorem runLoop_LOAD_ATTR_plain_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (owner val : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_ATTR, arg := arg })
    (hst : s.stack = owner :: rest) (hbit : arg &&& 1 = 0)
    (hname : c.names[arg >>> 1]? = some name)
    (hattr : om.getAttr (evalCtx P om n) owner name s.regs.rt = .ok val rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 10 }
          stack := val :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hattr
  subst hst
  let e := stepEnv P om n { op := .LOAD_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_ATTR { regs := regs, stack := owner :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hbm : 1 + (e.oparg &&& 1) = 1 := by simp [e, hbit]
  have hne0 : (e.oparg &&& 1 != 0) = false := by simp [e, hbit]
  have hattr' : e.om.getAttr e.ctx owner name s0.regs.rt = .ok val rt' := hattr
  have hat : _LOAD_ATTR e s0 = .ok () { regs := { s0.regs with rt := rt' }, stack := val :: rest } := by
    show stk 1 (1 + (e.oparg &&& 1)) _ s0 = _
    rw [hbm]
    refine (stk_ok (outs := [val]) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_ rfl).trans ?_
    · rw [show (s0.stack.take 1).reverse = [owner] from rfl]
      simp only [bind, EStateM.bind, hname', hne0, Bool.false_eq_true, ↓reduceIte, hattr',
        liftM, monadLift, MonadLift.monadLift, RM.lift, pure, EStateM.pure]
    · simp [s0, beginInstr]
  simp only [execOp, LOAD_ATTR, _SPECIALIZE_LOAD_ATTR, bind, EStateM.bind, pure, EStateM.pure]
  change _LOAD_ATTR e s0 = _
  rw [hat]
  simp [s0, beginInstr, show instrSize .LOAD_ATTR = 10 from by decide]

theorem runLoop_LOAD_ATTR_plain_err (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (owner ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_ATTR, arg := arg })
    (hst : s.stack = owner :: rest) (hbit : arg &&& 1 = 0)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (hname : c.names[arg >>> 1]? = some name)
    (hattr : om.getAttr (evalCtx P om n) owner name s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hattr
  subst hst
  let e := stepEnv P om n { op := .LOAD_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_ATTR { regs := regs, stack := owner :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hne0 : (e.oparg &&& 1 != 0) = false := by simp [e, hbit]
  have hattr' : e.om.getAttr e.ctx owner name s0.regs.rt = .error (.exc ev) rt' := hattr
  have hex : execOp e .LOAD_ATTR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, LOAD_ATTR, _SPECIALIZE_LOAD_ATTR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 (1 + (e.oparg &&& 1)) _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [owner] from rfl]
    simp only [bind, EStateM.bind, hname', hne0, Bool.false_eq_true, ↓reduceIte, hattr',
      liftM, monadLift, MonadLift.monadLift, RM.lift]
  have hstep := runLoop_step_exc_top P om n { regs := regs, stack := owner :: rest } _ c
    { op := .LOAD_ATTR, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_LOAD_ATTR_method_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (owner fn selfVal : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_ATTR, arg := arg })
    (hst : s.stack = owner :: rest) (hbit : arg &&& 1 = 1)
    (hname : c.names[arg >>> 1]? = some name)
    (hmeth : om.getMethod (evalCtx P om n) owner name s.regs.rt = .ok (fn, selfVal) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 10 }
          stack := selfVal :: fn :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hmeth
  subst hst
  let e := stepEnv P om n { op := .LOAD_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_ATTR { regs := regs, stack := owner :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hbm : 1 + (e.oparg &&& 1) = 2 := by simp [e, hbit]
  have hne1 : (e.oparg &&& 1 != 0) = true := by simp [e, hbit]
  have hmeth' : e.om.getMethod e.ctx owner name s0.regs.rt = .ok (fn, selfVal) rt' := hmeth
  have hat : _LOAD_ATTR e s0 = .ok () { regs := { s0.regs with rt := rt' }, stack := selfVal :: fn :: rest } := by
    show stk 1 (1 + (e.oparg &&& 1)) _ s0 = _
    rw [hbm]
    refine (stk_ok (outs := [fn, selfVal]) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr]) ?_ rfl).trans ?_
    · rw [show (s0.stack.take 1).reverse = [owner] from rfl]
      simp only [bind, EStateM.bind, hname', hne1, ↓reduceIte, hmeth',
        liftM, monadLift, MonadLift.monadLift, RM.lift, pure, EStateM.pure]
    · simp [s0, beginInstr]
  simp only [execOp, LOAD_ATTR, _SPECIALIZE_LOAD_ATTR, bind, EStateM.bind, pure, EStateM.pure]
  change _LOAD_ATTR e s0 = _
  rw [hat]
  simp [s0, beginInstr, show instrSize .LOAD_ATTR = 10 from by decide]

theorem runLoop_LOAD_ATTR_method_err (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (owner ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_ATTR, arg := arg })
    (hst : s.stack = owner :: rest) (hbit : arg &&& 1 = 1)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (hname : c.names[arg >>> 1]? = some name)
    (hmeth : om.getMethod (evalCtx P om n) owner name s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hmeth
  subst hst
  let e := stepEnv P om n { op := .LOAD_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_ATTR { regs := regs, stack := owner :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hne1 : (e.oparg &&& 1 != 0) = true := by simp [e, hbit]
  have hmeth' : e.om.getMethod e.ctx owner name s0.regs.rt = .error (.exc ev) rt' := hmeth
  have hex : execOp e .LOAD_ATTR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, LOAD_ATTR, _SPECIALIZE_LOAD_ATTR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 (1 + (e.oparg &&& 1)) _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [owner] from rfl]
    simp only [bind, EStateM.bind, hname', hne1, ↓reduceIte, hmeth',
      liftM, monadLift, MonadLift.monadLift, RM.lift]
  have hstep := runLoop_step_exc_top P om n { regs := regs, stack := owner :: rest } _ c
    { op := .LOAD_ATTR, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

/-! ## `BINARY_OP`, `COMPARE_OP`, `IS_OP`, `TO_BOOL`, `UNARY_*`, `RAISE_VARARGS` -/

theorem runLoop_BINARY_OP_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BINARY_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hbin : om.binaryOp (evalCtx P om n) arg l r s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 6 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hbin
  subst hst
  let e := stepEnv P om n { op := .BINARY_OP, arg := arg } regs.next
  let s0 := beginInstr .BINARY_OP { regs := regs, stack := r :: l :: rest }
  simp only [execOp, BINARY_OP, _SPECIALIZE_BINARY_OP, _BINARY_OP, bind, EStateM.bind, pure, EStateM.pure]
  show stkK 2 1 _ s0 = _
  refine (stkK_ok (outs := [res]) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_ rfl).trans ?_
  · simp [s0, beginInstr, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift,
      e, hbin, pure, EStateM.pure]
  · simp [s0, beginInstr, show instrSize .BINARY_OP = 6 from by decide]

theorem runLoop_BINARY_OP_err (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BINARY_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (hbin : om.binaryOp (evalCtx P om n) arg l r s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hbin
  subst hst
  let e := stepEnv P om n { op := .BINARY_OP, arg := arg } regs.next
  let s0 := beginInstr .BINARY_OP { regs := regs, stack := r :: l :: rest }
  have hex : execOp e .BINARY_OP s0 = .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := r :: l :: rest } := by
    simp only [execOp, BINARY_OP, _SPECIALIZE_BINARY_OP, _BINARY_OP, bind, EStateM.bind, pure, EStateM.pure]
    show stkK 2 1 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, e, hbin]
  have hstep := runLoop_step_exc_top P om n { regs := regs, stack := r :: l :: rest } _ c
    { op := .BINARY_OP, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

/-- Exact semantics of `COMPARE_OP oparg` (richCompare + optional boolean conversion `oparg &&& 16`). -/
def evalCompareOp (om : ObjModel) (ctx : Ctx) (arg : Nat) (l r : Val) : RM Val := do
  let res ← om.richCompare ctx l r (arg >>> 5)
  if arg &&& 16 != 0 then pure (.bool (← om.isTrue ctx res)) else pure res

private theorem st_pure_bind_app {α : Type _} (k : Unit → EStateM Err St α) (s : St) :
    (pure () >>= k) s = k () s := rfl

private theorem rm_lift_compareOp (om : ObjModel) (ctx : Ctx) (arg : Nat) (l r : Val) (regs : Regs) :
    ((do
      let res ← liftM (om.richCompare ctx l r (arg >>> 5))
      if (arg &&& 16 != 0) = true then do
          let __do_lift ← liftM (om.isTrue ctx res)
          pure ([Val.bool __do_lift] : List Val)
        else pure ([res] : List Val)) : BM (List Val)) regs =
      match evalCompareOp om ctx arg l r regs.rt with
      | EStateM.Result.ok v rt' => EStateM.Result.ok ([v] : List Val) ({ regs with rt := rt' } : Regs)
      | EStateM.Result.error e rt' => EStateM.Result.error e ({ regs with rt := rt' } : Regs) := by
  simp only [evalCompareOp, bind, EStateM.bind, pure, EStateM.pure, liftM, monadLift, MonadLift.monadLift, RM.lift]
  cases om.richCompare ctx l r (arg >>> 5) regs.rt with
  | error e rt1 => rfl
  | ok res1 rt1 =>
    by_cases h16 : (arg &&& 16 != 0) = true
    · simp only [h16, ↓reduceIte]
      cases hit : om.isTrue ctx res1 rt1 <;> simp [hit, RM.lift, EStateM.bind, EStateM.pure]
    · simp only [Bool.eq_false_iff.mpr h16, Bool.false_eq_true, ↓reduceIte]; rfl

theorem runLoop_COMPARE_OP_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .COMPARE_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hcmp : evalCompareOp om (evalCtx P om n) arg l r s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hcmp
  subst hst
  let e := stepEnv P om n { op := .COMPARE_OP, arg := arg } regs.next
  let s0 := beginInstr .COMPARE_OP { regs := regs, stack := r :: l :: rest }
  simp only [execOp, COMPARE_OP, _SPECIALIZE_COMPARE_OP, _COMPARE_OP]
  rw [st_pure_bind_app]
  show stk 2 1 _ s0 = _
  refine (stk_ok (outs := [res]) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_ rfl).trans ?_
  · rw [show (s0.stack.take 2).reverse = [l, r] from rfl]
    have hcmp' : evalCompareOp om (evalCtx P om n) arg l r s0.regs.rt = .ok res rt' := hcmp
    exact (rm_lift_compareOp om (evalCtx P om n) arg l r s0.regs).trans (by simp [hcmp'])
  · simp [s0, beginInstr, show instrSize .COMPARE_OP = 2 from by decide]

theorem runLoop_IS_OP (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .IS_OP, arg := arg })
    (hst : s.stack = r :: l :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .bool (((if pyIs s.regs.rt l r then 1 else 0) ^^^ arg) != 0) :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk 2 1 _ _ = _
  refine (stk_ok (outs := [.bool (((if pyIs regs.rt l r then 1 else 0) ^^^ arg) != 0)])
    (r := (beginInstr .IS_OP { regs := regs, stack := r :: l :: rest }).regs)
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getRt, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind,
      pure, EStateM.pure]
  · simp [beginInstr, show instrSize .IS_OP = 1 from by decide]

theorem runLoop_TO_BOOL_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (b : Bool) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .TO_BOOL, arg := arg })
    (hst : s.stack = v :: rest)
    (htb : om.isTrue (evalCtx P om n) v s.regs.rt = .ok b rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 4 }
          stack := .bool b :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst htb
  subst hst
  simp only [execOp, TO_BOOL, _SPECIALIZE_TO_BOOL, _TO_BOOL, bind, EStateM.bind, pure, EStateM.pure]
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [.bool b])
    (r := { (beginInstr .TO_BOOL { regs := regs, stack := v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, htb, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind,
      pure, EStateM.pure]
  · simp [beginInstr, show instrSize .TO_BOOL = 4 from by decide]

theorem runLoop_UNARY_NOT (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (b : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .UNARY_NOT, arg := arg })
    (hst : s.stack = .bool b :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .bool (!b) :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [.bool (!b)])
    (r := (beginInstr .UNARY_NOT { regs := regs, stack := .bool b :: rest }).regs)
    (by simp [beginInstr]) rfl rfl).trans ?_
  simp [beginInstr, show instrSize .UNARY_NOT = 1 from by decide]

theorem runLoop_UNARY_NEGATIVE_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .UNARY_NEGATIVE, arg := arg })
    (hst : s.stack = v :: rest)
    (hneg : om.negative (evalCtx P om n) v s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hneg
  subst hst
  show stkK 1 1 _ _ = _
  refine (stkK_ok (outs := [res])
    (r := { (beginInstr .UNARY_NEGATIVE { regs := regs, stack := v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, hneg, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind,
      pure, EStateM.pure]
  · simp [beginInstr, show instrSize .UNARY_NEGATIVE = 1 from by decide]

theorem runLoop_RAISE_VARARGS_1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (exc ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RAISE_VARARGS, arg := 1 })
    (hst : s.stack = exc :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (hraise : doRaise om (evalCtx P om n) exc .null s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hraise
  subst hst
  let e := stepEnv P om n { op := .RAISE_VARARGS, arg := 1 } regs.next
  let s0 := beginInstr .RAISE_VARARGS { regs := regs, stack := exc :: rest }
  have hpos : (0 < e.oparg) = true := by simp [e]
  have hraise' : doRaise e.om e.ctx exc .null s0.regs.rt = .error (.exc ev) rt' := hraise
  have hex : execOp e .RAISE_VARARGS s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, RAISE_VARARGS]
    show stk 1 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [exc] from rfl]
    simp [bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hpos, hraise']
  have hstep := runLoop_step_exc_top P om n { regs := regs, stack := exc :: rest } _ c
    { op := .RAISE_VARARGS, arg := 1 } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

/-! ## Conditional & unconditional jumps (accounting for `NOT_TAKEN`) -/

/-- Next instruction index after a conditional jump at `this` with `oparg = arg`, taken iff `jump`. -/
def condJumpNext (c : Code) (this arg : Nat) (jump : Bool) : Nat :=
  if jump then this + 2 + arg
  else if (c.instrs[this + 2]?.map (·.op)) == some .NOT_TAKEN then this + 3 else this + 2

theorem runLoop_JUMP_FORWARD (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code) (arg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .JUMP_FORWARD, arg := arg }) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { s with regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                       next := s.regs.next + 1 + arg } } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  have hsz : instrSize .JUMP_FORWARD = 1 := by decide
  simp [execOp, JUMP_FORWARD, beginInstr, hsz, BM.lift, jumpBy]
  omega

private theorem jumpIf_eval (e : Env) (c : Code) (r : Regs) (flag : Bool)
    (hc : e.P[r.frame.code]? = some c) (hn : r.next = e.this + 2) :
    jumpIf e flag r = .ok () { r with next := condJumpNext c e.this e.oparg flag } := by
  unfold jumpIf
  by_cases hfl : flag = true
  · subst hfl
    simp [condJumpNext, jumpBy, hn]
    omega
  · have hff : flag = false := Bool.eq_false_iff.mpr hfl
    subst hff
    simp only [Bool.false_eq_true, ↓reduceIte, nextIsNotTaken, getCode, getFrame, hc, getNext, hn,
      condJumpNext, bind, EStateM.bind, pure, EStateM.pure]
    cases hnt : (c.instrs[e.this + 2]?.map (·.op)) == some .NOT_TAKEN
    · rcases r with ⟨rt, fr, prev, nx⟩
      simp at hn
      subst hn
      rfl
    · simp [jumpBy, hn]
      omega

theorem runLoop_POP_JUMP_IF_FALSE (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (b : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_FALSE, arg := arg })
    (hst : s.stack = .bool b :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg (!b) }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  let e := stepEnv P om n { op := .POP_JUMP_IF_FALSE, arg := arg } regs.next
  let s0 := beginInstr .POP_JUMP_IF_FALSE { regs := regs, stack := .bool b :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hn' : s0.regs.next = e.this + 2 := by
    simp [s0, beginInstr, e, show instrSize .POP_JUMP_IF_FALSE = 2 from by decide]
  show stk 1 0 _ s0 = _
  refine (stk_ok (outs := []) (r := { s0.regs with next := condJumpNext c regs.next arg (!b) })
    (by simp [s0, beginInstr]) ?_ rfl).trans ?_
  · rw [show (s0.stack.take 1).reverse = [.bool b] from rfl]
    simp only [bind, EStateM.bind, pure, EStateM.pure]
    rw [jumpIf_eval e c s0.regs (!b) hc' hn']
  · simp [s0, beginInstr]

theorem runLoop_POP_JUMP_IF_TRUE (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (b : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_TRUE, arg := arg })
    (hst : s.stack = .bool b :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg b }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  let e := stepEnv P om n { op := .POP_JUMP_IF_TRUE, arg := arg } regs.next
  let s0 := beginInstr .POP_JUMP_IF_TRUE { regs := regs, stack := .bool b :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hn' : s0.regs.next = e.this + 2 := by
    simp [s0, beginInstr, e, show instrSize .POP_JUMP_IF_TRUE = 2 from by decide]
  show stk 1 0 _ s0 = _
  refine (stk_ok (outs := []) (r := { s0.regs with next := condJumpNext c regs.next arg b })
    (by simp [s0, beginInstr]) ?_ rfl).trans ?_
  · rw [show (s0.stack.take 1).reverse = [.bool b] from rfl]
    simp only [bind, EStateM.bind, pure, EStateM.pure]
    rw [jumpIf_eval e c s0.regs b hc' hn']
  · simp [s0, beginInstr]

theorem runLoop_POP_JUMP_IF_FALSE_eq (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (b bLit : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_FALSE, arg := arg })
    (hst : s.stack = .bool b :: rest)
    (hb : b = bLit) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg (!bLit) }
          stack := rest } := by
  subst hb
  exact runLoop_POP_JUMP_IF_FALSE P om n s c arg b rest hc hi hst

theorem runLoop_POP_JUMP_IF_TRUE_eq (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (b bLit : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_TRUE, arg := arg })
    (hst : s.stack = .bool b :: rest)
    (hb : b = bLit) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg bLit }
          stack := rest } := by
  subst hb
  exact runLoop_POP_JUMP_IF_TRUE P om n s c arg b rest hc hi hst

theorem runLoop_POP_JUMP_IF_NONE (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_NONE, arg := arg })
    (hst : s.stack = v :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg (v == .none) }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  let e := stepEnv P om n { op := .POP_JUMP_IF_NONE, arg := arg } regs.next
  let s0 := beginInstr .POP_JUMP_IF_NONE { regs := regs, stack := v :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hn' : s0.regs.next = e.this + 2 := by
    simp [s0, beginInstr, e, show instrSize .POP_JUMP_IF_NONE = 2 from by decide]
  have h1 : _IS_NONE s0 = .ok () { regs := s0.regs, stack := .bool (v == .none) :: rest } := by
    show stk 1 1 _ s0 = _
    exact (stk_ok (outs := [.bool (v == .none)]) (r := s0.regs) (by simp [s0, beginInstr]) rfl rfl).trans
      (by simp [s0, beginInstr])
  have h2 : _POP_JUMP_IF_TRUE e { regs := s0.regs, stack := .bool (v == .none) :: rest } =
      .ok () { regs := { s0.regs with next := condJumpNext c regs.next arg (v == .none) }, stack := rest } := by
    show stk 1 0 _ _ = _
    refine (stk_ok (outs := []) (r := { s0.regs with next := condJumpNext c regs.next arg (v == .none) })
      (by simp) ?_ rfl).trans (by simp)
    rw [show (({ regs := s0.regs, stack := .bool (v == .none) :: rest } : St).stack.take 1).reverse =
      [.bool (v == .none)] from rfl]
    simp only [bind, EStateM.bind, pure, EStateM.pure]
    rw [jumpIf_eval e c s0.regs (v == .none) hc' hn']
  simp only [execOp, POP_JUMP_IF_NONE, bind, EStateM.bind]
  change ((_IS_NONE >>= fun _ => _POP_JUMP_IF_TRUE e) s0) = _
  simp only [bind, EStateM.bind, h1]
  simpa [s0, beginInstr] using h2

theorem runLoop_POP_JUMP_IF_NONE_eq (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_NONE, arg := arg })
    (hst : s.stack = v :: rest)
    (hv : v = .none) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg true }
          stack := rest } := by
  have h := runLoop_POP_JUMP_IF_NONE P om n s c arg v rest hc hi hst
  simpa [hv] using h

theorem runLoop_POP_JUMP_IF_NONE_ne (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_NONE, arg := arg })
    (hst : s.stack = v :: rest)
    (hv : v ≠ .none) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg false }
          stack := rest } := by
  have h := runLoop_POP_JUMP_IF_NONE P om n s c arg v rest hc hi hst
  have hbeq : (v == .none) = false := by cases v <;> simp at hv ⊢
  simpa [hbeq] using h

theorem runLoop_POP_JUMP_IF_NOT_NONE (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_NOT_NONE, arg := arg })
    (hst : s.stack = v :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg (!(v == .none)) }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  let e := stepEnv P om n { op := .POP_JUMP_IF_NOT_NONE, arg := arg } regs.next
  let s0 := beginInstr .POP_JUMP_IF_NOT_NONE { regs := regs, stack := v :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hn' : s0.regs.next = e.this + 2 := by
    simp [s0, beginInstr, e, show instrSize .POP_JUMP_IF_NOT_NONE = 2 from by decide]
  have h1 : _IS_NONE s0 = .ok () { regs := s0.regs, stack := .bool (v == .none) :: rest } := by
    show stk 1 1 _ s0 = _
    exact (stk_ok (outs := [.bool (v == .none)]) (r := s0.regs) (by simp [s0, beginInstr]) rfl rfl).trans
      (by simp [s0, beginInstr])
  have h2 : _POP_JUMP_IF_FALSE e { regs := s0.regs, stack := .bool (v == .none) :: rest } =
      .ok () { regs := { s0.regs with next := condJumpNext c regs.next arg (!(v == .none)) }, stack := rest } := by
    show stk 1 0 _ _ = _
    refine (stk_ok (outs := []) (r := { s0.regs with next := condJumpNext c regs.next arg (!(v == .none)) })
      (by simp) ?_ rfl).trans (by simp)
    rw [show (({ regs := s0.regs, stack := .bool (v == .none) :: rest } : St).stack.take 1).reverse =
      [.bool (v == .none)] from rfl]
    simp only [bind, EStateM.bind, pure, EStateM.pure]
    rw [jumpIf_eval e c s0.regs (!(v == .none)) hc' hn']
  simp only [execOp, POP_JUMP_IF_NOT_NONE, bind, EStateM.bind]
  change ((_IS_NONE >>= fun _ => _POP_JUMP_IF_FALSE e) s0) = _
  simp only [bind, EStateM.bind, h1]
  simpa [s0, beginInstr] using h2

theorem runLoop_POP_JUMP_IF_NOT_NONE_eq (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_NOT_NONE, arg := arg })
    (hst : s.stack = v :: rest)
    (hv : v = .none) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg false }
          stack := rest } := by
  have h := runLoop_POP_JUMP_IF_NOT_NONE P om n s c arg v rest hc hi hst
  simpa [hv] using h

theorem runLoop_POP_JUMP_IF_NOT_NONE_ne (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_JUMP_IF_NOT_NONE, arg := arg })
    (hst : s.stack = v :: rest)
    (hv : v ≠ .none) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := condJumpNext c s.regs.next arg true }
          stack := rest } := by
  have h := runLoop_POP_JUMP_IF_NOT_NONE P om n s c arg v rest hc hi hst
  have hbeq : (v == .none) = false := by cases v <;> simp at hv ⊢
  simpa [hbeq] using h

/-! ## Builders: `BUILD_TUPLE`, `BUILD_LIST` -/

theorem runLoop_BUILD_TUPLE (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val) (tv : Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_TUPLE, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg)
    (htup : mkTuple vs s.regs.rt = .ok tv rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := tv :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst htup
  subst hst
  show stk arg 1 _ _ = _
  have htake : ((vs.reverse ++ rest).take arg).reverse = vs := by
    rw [← hlen, ← List.length_reverse (as := vs), List.take_left, List.reverse_reverse]
  have hdrop : (vs.reverse ++ rest).drop arg = rest := by
    rw [← hlen, ← List.length_reverse (as := vs), List.drop_left]
  refine (stk_ok (outs := [tv])
    (r := { (beginInstr .BUILD_TUPLE { regs := regs, stack := vs.reverse ++ rest }).regs with rt := rt' })
    (by simp [beginInstr, ← hlen]) ?_ rfl).trans ?_
  · simp [beginInstr, htake, htup, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind,
      pure, EStateM.pure]
  · simp [beginInstr, hdrop, show instrSize .BUILD_TUPLE = 1 from by decide]

theorem runLoop_BUILD_TUPLE_ne (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_TUPLE, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg) (hne : vs ≠ []) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := { s.regs.rt with heap := s.regs.rt.heap.push (.tuple vs.toArray) }
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := s.regs.next + 1 }
          stack := .ref s.regs.rt.heap.size :: rest } := by
  have hem : vs.isEmpty = false := List.isEmpty_eq_false_iff.mpr hne
  exact runLoop_BUILD_TUPLE P om n s c arg vs rest (.ref s.regs.rt.heap.size)
    { s.regs.rt with heap := s.regs.rt.heap.push (.tuple vs.toArray) } hc hi hst hlen
    (by simp [mkTuple, hem, alloc])

theorem runLoop_BUILD_LIST (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_LIST, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := { s.regs.rt with heap := s.regs.rt.heap.push (.list vs.toArray) }
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := s.regs.next + 1 }
          stack := .ref s.regs.rt.heap.size :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk arg 1 _ _ = _
  have htake : ((vs.reverse ++ rest).take arg).reverse = vs := by
    rw [← hlen, ← List.length_reverse (as := vs), List.take_left, List.reverse_reverse]
  have hdrop : (vs.reverse ++ rest).drop arg = rest := by
    rw [← hlen, ← List.length_reverse (as := vs), List.drop_left]
  refine (stk_ok (outs := [.ref regs.rt.heap.size])
    (r := { (beginInstr .BUILD_LIST { regs := regs, stack := vs.reverse ++ rest }).regs with
      rt := { regs.rt with heap := regs.rt.heap.push (.list vs.toArray) } })
    (by simp [beginInstr, ← hlen]) ?_ rfl).trans ?_
  · simp [beginInstr, htake, mkList, alloc, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, hdrop, show instrSize .BUILD_LIST = 1 from by decide]

/-! ## Additional error step lemmas (`COMPARE_OP`, `TO_BOOL`, `UNARY_NEGATIVE`) -/

theorem runLoop_COMPARE_OP_err (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .COMPARE_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (hcmp : evalCompareOp om (evalCtx P om n) arg l r s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hcmp
  subst hst
  let e := stepEnv P om n { op := .COMPARE_OP, arg := arg } regs.next
  let s0 := beginInstr .COMPARE_OP { regs := regs, stack := r :: l :: rest }
  have hex : execOp e .COMPARE_OP s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, COMPARE_OP, _SPECIALIZE_COMPARE_OP, _COMPARE_OP]
    rw [st_pure_bind_app]
    show stk 2 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 2).reverse = [l, r] from rfl]
    dsimp only [e]
    have hcmp' : evalCompareOp om (evalCtx P om n) arg l r s0.regs.rt = .error (.exc ev) rt' := hcmp
    rw [rm_lift_compareOp, hcmp']
  have hstep := runLoop_step_exc_top P om n { regs := regs, stack := r :: l :: rest } _ c
    { op := .COMPARE_OP, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_TO_BOOL_err (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .TO_BOOL, arg := arg })
    (hst : s.stack = v :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (htb : om.isTrue (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown htb
  subst hst
  let e := stepEnv P om n { op := .TO_BOOL, arg := arg } regs.next
  let s0 := beginInstr .TO_BOOL { regs := regs, stack := v :: rest }
  have htb' : e.om.isTrue e.ctx v s0.regs.rt = .error (.exc ev) rt' := htb
  have hex : execOp e .TO_BOOL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, TO_BOOL, _SPECIALIZE_TO_BOOL, _TO_BOOL, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    simp [bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, htb']
  have hstep := runLoop_step_exc_top P om n { regs := regs, stack := v :: rest } _ c
    { op := .TO_BOOL, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_UNARY_NEGATIVE_err (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .UNARY_NEGATIVE, arg := arg })
    (hst : s.stack = v :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (hneg : om.negative (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hneg
  subst hst
  let e := stepEnv P om n { op := .UNARY_NEGATIVE, arg := arg } regs.next
  let s0 := beginInstr .UNARY_NEGATIVE { regs := regs, stack := v :: rest }
  have hex : execOp e .UNARY_NEGATIVE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := v :: rest } := by
    simp only [execOp, UNARY_NEGATIVE]
    show stkK 1 1 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, e, hneg]
  have hstep := runLoop_step_exc_top P om n { regs := regs, stack := v :: rest } _ c
    { op := .UNARY_NEGATIVE, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

/-! ## Calls: `CALL` and `CALL_KW` (external callables & inlined Python functions) -/

theorem methodParts_ok_rt {v : Val} {rt rt' : Rt} {res : Option (Val × Val)}
    (h : methodParts v rt = .ok res rt') : rt' = rt := by
  cases v with
  | ref a =>
    simp only [methodParts, getObj, bind, EStateM.bind, pure, EStateM.pure] at h
    cases hget : rt.heap[a]? with
    | none => simp [hget] at h
    | some obj =>
      cases obj <;> simp only [hget] at h <;> (injection h with _ hrt; exact hrt.symm)
  | _ =>
    simp only [methodParts, pure, EStateM.pure] at h
    injection h with _ hrt
    exact hrt.symm

theorem methodParts_of_isFunction_false {v : Val} {rt : Rt}
    (h : isFunction v rt = .ok false rt) :
    ∃ m, methodParts v rt = .ok m rt := by
  cases v with
  | ref a =>
    simp only [isFunction, getObj, bind, EStateM.bind, pure, EStateM.pure] at h
    cases hget : rt.heap[a]? with
    | none => simp [hget] at h
    | some obj =>
      cases obj <;> simp [hget, methodParts, getObj, bind, EStateM.bind, pure, EStateM.pure]
  | _ => exact ⟨none, rfl⟩

theorem methodParts_of_isFunction_true {v : Val} {rt : Rt}
    (h : isFunction v rt = .ok true rt) :
    methodParts v rt = .ok none rt := by
  cases v with
  | ref a =>
    simp only [isFunction, getObj, bind, EStateM.bind, pure, EStateM.pure] at h
    cases hget : rt.heap[a]? with
    | none => simp [hget] at h
    | some obj =>
      cases obj <;> simp [hget, EStateM.pure] at h
      simp [methodParts, getObj, hget, bind, EStateM.bind, pure, EStateM.pure]
  | _ => simp [isFunction, pure, EStateM.pure] at h

private theorem list_take_rev_call (arg : Nat) (argsRev : List Val) (self callable : Val)
    (rest : List Val) (hlen : argsRev.length = arg) :
    ((argsRev ++ self :: callable :: rest).take (arg + 2)).reverse =
      callable :: self :: argsRev.reverse := by
  have hp : (argsRev ++ [self, callable]).length = arg + 2 := by simp [hlen]
  have ht : (argsRev ++ self :: callable :: rest).take (arg + 2) = argsRev ++ [self, callable] := by
    rw [← hp]
    rw [show argsRev ++ self :: callable :: rest = (argsRev ++ [self, callable]) ++ rest by
      simp [List.append_assoc]]
    exact List.take_left
  rw [ht]; simp

private theorem list_drop_call (arg : Nat) (argsRev : List Val) (self callable : Val)
    (rest : List Val) (hlen : argsRev.length = arg) :
    (argsRev ++ self :: callable :: rest).drop (arg + 2) = rest := by
  have hp : (argsRev ++ [self, callable]).length = arg + 2 := by simp [hlen]
  rw [← hp]
  rw [show argsRev ++ self :: callable :: rest = (argsRev ++ [self, callable]) ++ rest by
    simp [List.append_assoc]]
  exact List.drop_left

private theorem maybe_expand_method_noop (e : Env) (s0 : St)
    (arg : Nat) (argsRev : List Val) (self callable : Val) (rest : List Val)
    (harg : e.oparg = arg)
    (hst : s0.stack = argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hnotFn : isFunction callable s0.regs.rt = .ok false s0.regs.rt)
    (hnoMeth : self ≠ .null ∨ methodParts callable s0.regs.rt = .ok none s0.regs.rt) :
    _MAYBE_EXPAND_METHOD e s0 = .ok () s0 := by
  rcases s0 with ⟨r0, stk0⟩
  simp only [] at hst hnotFn hnoMeth
  subst hst
  show stk (e.oparg + 2) (e.oparg + 2) _ _ = _
  rw [harg]
  have htake := list_take_rev_call arg argsRev self callable rest hlen
  have hdrop := list_drop_call arg argsRev self callable rest hlen
  refine (stk_ok (outs := callable :: self :: argsRev.reverse) (r := r0)
    (by simp [hlen]) ?_ (by simp [hlen])).trans (by simp [hdrop, List.append_assoc])
  rw [htake]
  obtain ⟨m, hm⟩ := methodParts_of_isFunction_false hnotFn
  cases hm' : m with
  | none =>
    simp [hm', hm, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure]
  | some p =>
    rcases p with ⟨f, s_meth⟩
    have hsne : self ≠ .null := by
      rcases hnoMeth with h1 | h2
      · exact h1
      · rw [hm, hm'] at h2; cases h2
    have hbeq : (self == .null) = false := by simpa using hsne
    simp [hm', hm, hbeq, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure]

theorem runLoop_CALL_ext_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (argsRev : List Val) (self callable res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL, arg := arg })
    (hst : s.stack = argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt)
    (hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt)
    (hcall : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) [] s.regs.rt = .ok res rt')
    (hpend : rt'.pendingExc = .null) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 4 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hnoMeth hnotFn hcall
  subst hst
  let e := stepEnv P om n { op := .CALL, arg := arg } regs.next
  let s0 := beginInstr .CALL { regs := regs, stack := argsRev ++ self :: callable :: rest }
  have htake := list_take_rev_call arg argsRev self callable rest hlen
  have hdrop := list_drop_call arg argsRev self callable rest hlen
  have hmexp : _MAYBE_EXPAND_METHOD e s0 = .ok () s0 :=
    maybe_expand_method_noop e s0 arg argsRev self callable rest rfl rfl hlen hnotFn hnoMeth
  have hdo : _DO_CALL e s0 =
      .ok () { regs := { s0.regs with rt := rt' }, stack := res :: rest } := by
    have hpeek : peekN (arg + 2) s0 = .ok (callable :: self :: argsRev.reverse) s0 := by
      simp [peekN, s0, beginInstr, hlen, htake]
    have hnotFn' : isFunction callable s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL, e, hpeek, bind, EStateM.bind, pure, EStateM.pure,
      BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift, hnotFn']
    change stk (arg + 2) 1 _ s0 = _
    refine (stk_ok (outs := [res]) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr, hlen]) ?_ rfl).trans ?_
    · have hcall' : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) [] s0.regs.rt = .ok res rt' := hcall
      simp [liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind,
        pure, EStateM.pure, hcall']
    · rw [show s0.stack.drop (arg + 2) = rest from hdrop]; rfl
  have hper : _CHECK_PERIODIC_AT_END e { regs := { s0.regs with rt := rt' }, stack := res :: rest } =
      .ok () { regs := { s0.regs with rt := rt' }, stack := res :: rest } := by
    have hp' : (rt'.pendingExc == .null) = true := by simpa using hpend
    simp [_CHECK_PERIODIC_AT_END, checkPeriodicsAtEnd, liftM, monadLift, MonadLift.monadLift,
      BM.lift, hp', pure, EStateM.pure]
  simp only [execOp, CALL, _SPECIALIZE_CALL, bind, EStateM.bind, pure, EStateM.pure]
  change ((_MAYBE_EXPAND_METHOD e >>= fun _ => _DO_CALL e >>= fun _ => _CHECK_PERIODIC_AT_END e) s0) = _
  simp only [bind, EStateM.bind, hmexp, hdo]
  simpa [s0, beginInstr, show instrSize .CALL = 4 from by decide] using hper

theorem runLoop_CALL_ext_err (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (argsRev : List Val) (self callable ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL, arg := arg })
    (hst : s.stack = argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt)
    (hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt)
    (hcall : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) [] s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hnoMeth hnotFn hcall
  subst hst
  let e := stepEnv P om n { op := .CALL, arg := arg } regs.next
  let s0 := beginInstr .CALL { regs := regs, stack := argsRev ++ self :: callable :: rest }
  have htake := list_take_rev_call arg argsRev self callable rest hlen
  have hdrop := list_drop_call arg argsRev self callable rest hlen
  have hmexp : _MAYBE_EXPAND_METHOD e s0 = .ok () s0 :=
    maybe_expand_method_noop e s0 arg argsRev self callable rest rfl rfl hlen hnotFn hnoMeth
  have hdo : _DO_CALL e s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    have hpeek : peekN (arg + 2) s0 = .ok (callable :: self :: argsRev.reverse) s0 := by
      simp [peekN, s0, beginInstr, hlen, htake]
    have hnotFn' : isFunction callable s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL, e, hpeek, bind, EStateM.bind, pure, EStateM.pure,
      BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift, hnotFn']
    change stk (arg + 2) 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr, hlen]) ?_).trans (by simp only [s0, beginInstr]; rw [hdrop])
    have hcall' : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) [] s0.regs.rt = .error (.exc ev) rt' := hcall
    simp [liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, hcall']
  have hex : execOp e .CALL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CALL, _SPECIALIZE_CALL, bind, EStateM.bind, pure, EStateM.pure]
    change ((_MAYBE_EXPAND_METHOD e >>= fun _ => _DO_CALL e >>= fun _ => _CHECK_PERIODIC_AT_END e) s0) = _
    simp only [bind, EStateM.bind, hmexp, hdo]
  have hstep := runLoop_step_exc_top P om n { regs := regs, stack := argsRev ++ self :: callable :: rest }
    _ c { op := .CALL, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CALL_py_enter (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (argsRev : List Val) (self callable : Val) (rest : List Val)
    (nf : Frame) (rt1 : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL, arg := arg })
    (hst : s.stack = argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hfn : isFunction callable s.regs.rt = .ok true s.regs.rt)
    (hpush : pushInit (stepEnv P om n { op := .CALL, arg := arg } s.regs.next)
      callable (withSelf self argsRev.reverse) [] (beginInstr .CALL s).regs =
      .ok nf { (beginInstr .CALL s).regs with rt := rt1 })
    (hrec : 0 < rt1.pyRecursionRemaining) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { rt := { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining - 1 }
                    frame := nf
                    prev := { s.regs.frame with instrPtr := s.regs.next, returnOffset := 4,
                                                stack := rest } :: s.regs.prev
                    next := nf.instrPtr }
          stack := nf.stack } := by
  refine runLoop_step_dispatch P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hfn hpush
  subst hst
  let e := stepEnv P om n { op := .CALL, arg := arg } regs.next
  let s0 := beginInstr .CALL { regs := regs, stack := argsRev ++ self :: callable :: rest }
  have htake := list_take_rev_call arg argsRev self callable rest hlen
  have hdrop := list_drop_call arg argsRev self callable rest hlen
  have hm : methodParts callable s0.regs.rt = .ok none s0.regs.rt :=
    methodParts_of_isFunction_true hfn
  have hmexp : _MAYBE_EXPAND_METHOD e s0 = .ok () s0 := by
    show stk (e.oparg + 2) (e.oparg + 2) _ s0 = _
    rw [show e.oparg = arg from rfl]
    refine (stk_ok (outs := callable :: self :: argsRev.reverse) (r := s0.regs)
      (by simp [s0, beginInstr, hlen]) ?_ (by simp [hlen])).trans
      (by simp [s0, beginInstr, hdrop, List.append_assoc])
    rw [show s0.stack = argsRev ++ self :: callable :: rest from rfl, htake]
    simp [hm, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure]
  have hle : ¬ (rt1.pyRecursionRemaining ≤ 0) := by omega
  have hsz : instrSize Op.CALL = 4 := by decide
  have hdo : _DO_CALL e s0 =
      .error .dispatch
        { regs := { rt := { rt1 with pyRecursionRemaining := rt1.pyRecursionRemaining - 1 }
                    frame := nf
                    prev := { regs.frame with instrPtr := regs.next, returnOffset := 4, stack := rest } :: regs.prev
                    next := nf.instrPtr }
          stack := nf.stack } := by
    have hpeek : peekN (arg + 2) s0 = .ok (callable :: self :: argsRev.reverse) s0 := by
      simp [peekN, s0, beginInstr, hlen, htake]
    have hpop : popN (arg + 2) s0 = .ok (callable :: self :: argsRev.reverse)
        { regs := s0.regs, stack := rest } := by
      simp [popN, s0, beginInstr, hlen, htake, hdrop]
    have hfn' : isFunction callable s0.regs.rt = .ok true s0.regs.rt := hfn
    simp only [_DO_CALL, e, hpeek, ite_true, hpop, bind, EStateM.bind, pure,
      BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift, hfn']
    change ((BM.lift (pushInit e callable (withSelf self argsRev.reverse) []) >>= fun nf_0 =>
      (setReturnOffset (instrSize Op.CALL)).lift >>= fun _ => dispatchInlined nf_0)
      { regs := s0.regs, stack := rest }) = _
    have hp' : BM.lift (pushInit e callable (withSelf self argsRev.reverse) [])
        { regs := s0.regs, stack := rest } =
        .ok nf { regs := { s0.regs with rt := rt1 }, stack := rest } := by
      simp [BM.lift, hpush, e, s0]
    simp only [bind, EStateM.bind, hp']
    simp [setReturnOffset, modifyFrame, liftM, monadLift, MonadLift.monadLift, dispatchInlined, enterFrame,
      startFrame, tryExc, enterRecursivePy, hle, getFrame, setNext, hsz,
      throw, throwThe, MonadExcept.throw, EStateM.throw, MonadExceptOf.throw,
      bind, EStateM.bind, pure, EStateM.pure, s0, beginInstr, BM.lift, RM.lift]
  simp only [execOp, CALL, _SPECIALIZE_CALL, bind, EStateM.bind, pure, EStateM.pure]
  change ((_MAYBE_EXPAND_METHOD e >>= fun _ => _DO_CALL e >>= fun _ => _CHECK_PERIODIC_AT_END e) s0) = _
  simp only [bind, EStateM.bind, hmexp, hdo]

/-- Simple positional Python call initialization: initializes `args` directly into `fast` without allocating or mutating `rt`. -/
theorem pushInit_simple_pos (e : Env) (regs : Regs) (fa : Addr) (fn : FuncObj) (callee : Code)
    (args : List Val)
    (hfn : regs.rt.heap[fa]? = some (.func fn))
    (hcallee : e.P[fn.code]? = some callee)
    (hva : flagSet callee.flags coVarargs = false)
    (hvkw : flagSet callee.flags coVarkeywords = false)
    (hkwo : callee.kwonlyargcount = 0)
    (harg : args.length = callee.argcount) :
    pushInit e (.ref fa) args [] regs =
      .ok { code := fn.code
            funcobj := .ref fa
            globals := fn.globals
            builtins := fn.builtins
            locals := localsFor callee fn
            fast := List.foldl (fun f j => f.setIfInBounds j (args.getD j .null))
              (Array.replicate callee.nlocalsplus .null) (List.range callee.argcount) }
          regs := by
  have hgt : ¬ (args.length > callee.argcount) := by omega
  have hlt : ¬ (args.length < callee.argcount) := by omega
  have hk0 : ¬ (callee.kwonlyargcount > 0) := by omega
  have htake : List.take callee.argcount args = args := by rw [← harg, List.take_length]
  have hbind : ∀ hk f kw0, bindKeywords hk callee (.ref fa) kw0 [] [] f = pure f := by
    intro hk f kw0
    funext rt0
    rfl
  simp [pushInit, pushInitV, liftM, monadLift, MonadLift.monadLift, RM.lift, getFunc, getObj, hfn,
    getCodeR, hcallee, framePushAndInit, frameInitialize, initializeLocals, hva, hvkw, harg, hgt,
    defaultsFill, hlt, kwonlyStage, hk0, htake, hbind, bind, EStateM.bind, pure, EStateM.pure]

theorem runLoop_CALL_py_pos (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (argsRev : List Val) (self : Val) (fa : Addr) (fn : FuncObj) (callee : Code)
    (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL, arg := arg })
    (hst : s.stack = argsRev ++ self :: .ref fa :: rest) (hlen : argsRev.length = arg)
    (hfn : s.regs.rt.heap[fa]? = some (.func fn))
    (hcallee : P[fn.code]? = some callee)
    (hva : flagSet callee.flags coVarargs = false)
    (hvkw : flagSet callee.flags coVarkeywords = false)
    (hkwo : callee.kwonlyargcount = 0)
    (harg : (withSelf self argsRev.reverse).length = callee.argcount)
    (hrec : 0 < s.regs.rt.pyRecursionRemaining) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { rt := { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining - 1 }
                    frame := { code := fn.code
                               funcobj := .ref fa
                               globals := fn.globals
                               builtins := fn.builtins
                               locals := localsFor callee fn
                               fast := List.foldl
                                 (fun f j => f.setIfInBounds j ((withSelf self argsRev.reverse).getD j .null))
                                 (Array.replicate callee.nlocalsplus .null)
                                 (List.range callee.argcount) }
                    prev := { s.regs.frame with instrPtr := s.regs.next, returnOffset := 4,
                                                stack := rest } :: s.regs.prev
                    next := 0 }
          stack := [] } := by
  have his : isFunction (.ref fa) s.regs.rt = .ok true s.regs.rt := by
    simp [isFunction, getObj, hfn, bind, EStateM.bind, pure, EStateM.pure]
  have hpush := pushInit_simple_pos
    (stepEnv P om n { op := .CALL, arg := arg } s.regs.next)
    (beginInstr .CALL s).regs fa fn callee (withSelf self argsRev.reverse)
    hfn hcallee hva hvkw hkwo harg
  exact runLoop_CALL_py_enter P om n s c arg argsRev self (.ref fa) rest _ s.regs.rt
    hc hi hst hlen his hpush hrec

private theorem list_take_rev_call_kw (arg : Nat) (kwv : Val) (argsRev : List Val)
    (self callable : Val) (rest : List Val) (hlen : argsRev.length = arg) :
    ((kwv :: argsRev ++ self :: callable :: rest).take (arg + 3)).reverse =
      callable :: self :: (argsRev.reverse ++ [kwv]) := by
  have hp : (kwv :: argsRev ++ [self, callable]).length = arg + 3 := by simp [hlen]
  have ht : (kwv :: argsRev ++ self :: callable :: rest).take (arg + 3) =
      kwv :: argsRev ++ [self, callable] := by
    rw [← hp]
    rw [show kwv :: argsRev ++ self :: callable :: rest = (kwv :: argsRev ++ [self, callable]) ++ rest by
      simp [List.append_assoc, List.cons_append]]
    exact List.take_left
  rw [ht]; simp [List.cons_append]

private theorem list_drop_call_kw (arg : Nat) (kwv : Val) (argsRev : List Val)
    (self callable : Val) (rest : List Val) (hlen : argsRev.length = arg) :
    (kwv :: argsRev ++ self :: callable :: rest).drop (arg + 3) = rest := by
  have hp : (kwv :: argsRev ++ [self, callable]).length = arg + 3 := by simp [hlen]
  rw [← hp]
  rw [show kwv :: argsRev ++ self :: callable :: rest = (kwv :: argsRev ++ [self, callable]) ++ rest by
    simp [List.append_assoc, List.cons_append]]
  exact List.drop_left

private theorem maybe_expand_method_kw_noop (e : Env) (s0 : St)
    (arg : Nat) (kwv : Val) (argsRev : List Val) (self callable : Val) (rest : List Val)
    (harg : e.oparg = arg)
    (hst : s0.stack = kwv :: argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hnotFn : isFunction callable s0.regs.rt = .ok false s0.regs.rt)
    (hnoMeth : self ≠ .null ∨ methodParts callable s0.regs.rt = .ok none s0.regs.rt) :
    _MAYBE_EXPAND_METHOD_KW e s0 = .ok () s0 := by
  rcases s0 with ⟨r0, stk0⟩
  simp only [] at hst hnotFn hnoMeth
  subst hst
  show stk (e.oparg + 3) (e.oparg + 3) _ _ = _
  rw [harg]
  have htake := list_take_rev_call_kw arg kwv argsRev self callable rest hlen
  have hdrop := list_drop_call_kw arg kwv argsRev self callable rest hlen
  refine (stk_ok (outs := callable :: self :: (argsRev.reverse ++ [kwv])) (r := r0)
    (by simp [hlen]) ?_ (by simp [hlen])).trans (by rw [hdrop]; simp [List.append_assoc, List.cons_append])
  rw [htake]
  obtain ⟨m, hm⟩ := methodParts_of_isFunction_false hnotFn
  cases hm' : m with
  | none =>
    simp [hm', hm, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure]
  | some p =>
    rcases p with ⟨f, s_meth⟩
    have hsne : self ≠ .null := by
      rcases hnoMeth with h1 | h2
      · exact h1
      · rw [hm, hm'] at h2; cases h2
    have hbeq : (self == .null) = false := by simpa using hsne
    simp [hm', hm, hbeq, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure]

private theorem dropLast_append_one {α : Type _} (xs : List α) (x : α) :
    (xs ++ [x]).dropLast = xs := by
  induction xs with
  | nil => rfl
  | cons a as ih => cases as <;> simp [List.dropLast, ih]

private theorem getLast?_append_one {α : Type _} (xs : List α) (x : α) :
    (xs ++ [x]).getLast? = some x := by
  induction xs with
  | nil => rfl
  | cons a as ih =>
    cases as with
    | nil => rfl
    | cons b bs => simp [List.getLast?] at ih ⊢; exact ih

theorem runLoop_CALL_KW_ext_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (kwv : Val) (argsRev : List Val) (self callable res : Val)
    (kw : List String) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL_KW, arg := arg })
    (hst : s.stack = kwv :: argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hkw : kwNames kwv s.regs.rt = .ok kw s.regs.rt)
    (hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt)
    (hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt)
    (hcall : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) kw s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 4 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hkw hnoMeth hnotFn hcall
  subst hst
  let e := stepEnv P om n { op := .CALL_KW, arg := arg } regs.next
  let s0 := beginInstr .CALL_KW { regs := regs, stack := kwv :: argsRev ++ self :: callable :: rest }
  have htake := list_take_rev_call_kw arg kwv argsRev self callable rest hlen
  have hdrop := list_drop_call_kw arg kwv argsRev self callable rest hlen
  have hmexp : _MAYBE_EXPAND_METHOD_KW e s0 = .ok () s0 :=
    maybe_expand_method_kw_noop e s0 arg kwv argsRev self callable rest rfl rfl hlen hnotFn hnoMeth
  have hdo : _DO_CALL_KW e s0 =
      .ok () { regs := { s0.regs with rt := rt' }, stack := res :: rest } := by
    have hpeek : peekN (arg + 3) s0 = .ok (callable :: self :: (argsRev.reverse ++ [kwv])) s0 := by
      simp only [peekN, s0, beginInstr]
      rw [if_pos (by simp [hlen]), htake]
    have hkw' : kwNames kwv s0.regs.rt = .ok kw s0.regs.rt := hkw
    have hnotFn' : isFunction callable s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL_KW, e, hpeek, dropLast_append_one,
      List.getLastD_eq_getLast?, getLast?_append_one, Option.getD_some,
      bind, EStateM.bind, pure, EStateM.pure, BM.lift, liftM, monadLift, MonadLift.monadLift,
      RM.lift, hkw', hnotFn']
    change stk (arg + 3) 1 _ s0 = _
    refine (stk_ok (outs := [res]) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr, hlen]) ?_ rfl).trans ?_
    · have hcall' : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) kw s0.regs.rt = .ok res rt' := hcall
      simp [liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind,
        pure, EStateM.pure, hcall']
    · rw [show s0.stack.drop (arg + 3) = rest from hdrop]; rfl
  simp only [execOp, CALL_KW, _SPECIALIZE_CALL_KW, bind, EStateM.bind, pure, EStateM.pure]
  change ((_MAYBE_EXPAND_METHOD_KW e >>= fun _ => _DO_CALL_KW e) s0) = _
  simp only [bind, EStateM.bind, hmexp, hdo]
  simp [s0, beginInstr, show instrSize .CALL_KW = 4 from by decide]

theorem runLoop_CALL_KW_ext_err (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (kwv : Val) (argsRev : List Val) (self callable ev : Val)
    (kw : List String) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL_KW, arg := arg })
    (hst : s.stack = kwv :: argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (het : c.exceptiontable = #[])
    (hkw : kwNames kwv s.regs.rt = .ok kw s.regs.rt)
    (hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt)
    (hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt)
    (hcall : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) kw s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hkw hnoMeth hnotFn hcall
  subst hst
  let e := stepEnv P om n { op := .CALL_KW, arg := arg } regs.next
  let s0 := beginInstr .CALL_KW { regs := regs, stack := kwv :: argsRev ++ self :: callable :: rest }
  have htake := list_take_rev_call_kw arg kwv argsRev self callable rest hlen
  have hdrop := list_drop_call_kw arg kwv argsRev self callable rest hlen
  have hmexp : _MAYBE_EXPAND_METHOD_KW e s0 = .ok () s0 :=
    maybe_expand_method_kw_noop e s0 arg kwv argsRev self callable rest rfl rfl hlen hnotFn hnoMeth
  have hdo : _DO_CALL_KW e s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    have hpeek : peekN (arg + 3) s0 = .ok (callable :: self :: (argsRev.reverse ++ [kwv])) s0 := by
      simp only [peekN, s0, beginInstr]
      rw [if_pos (by simp [hlen]), htake]
    have hkw' : kwNames kwv s0.regs.rt = .ok kw s0.regs.rt := hkw
    have hnotFn' : isFunction callable s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL_KW, e, hpeek, dropLast_append_one,
      List.getLastD_eq_getLast?, getLast?_append_one, Option.getD_some,
      bind, EStateM.bind, pure, EStateM.pure, BM.lift, liftM, monadLift, MonadLift.monadLift,
      RM.lift, hkw', hnotFn']
    change stk (arg + 3) 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr, hlen]) ?_).trans (by simp only [s0, beginInstr]; rw [hdrop])
    have hcall' : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) kw s0.regs.rt = .error (.exc ev) rt' := hcall
    simp [liftM, monadLift, RM.lift, EStateM.bind, hcall']
  have hex : execOp e .CALL_KW s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CALL_KW, _SPECIALIZE_CALL_KW, bind, EStateM.bind, pure, EStateM.pure]
    change ((_MAYBE_EXPAND_METHOD_KW e >>= fun _ => _DO_CALL_KW e) s0) = _
    simp only [bind, EStateM.bind, hmexp, hdo]
  have hstep := runLoop_step_exc_top P om n { regs := regs, stack := kwv :: argsRev ++ self :: callable :: rest }
    _ c { op := .CALL_KW, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) het hex
  simpa [s0, beginInstr] using hstep

/-! ## Exception handling (`try`/`except`): `PUSH_EXC_INFO`, `CHECK_EXC_MATCH`, `POP_EXCEPT`, `RERAISE`, caught unwinds -/

/-- Update the top slot of `tstate->exc_info`. -/
def setExcInfoVal (v : Val) (rt : Rt) : Rt :=
  match rt.excInfo with
  | _ :: rest => { rt with excInfo := v :: rest }
  | [] => { rt with excInfo := [v] }

/-- Previous exception pushed onto the operand stack by `PUSH_EXC_INFO`. -/
def pushExcVal (rt : Rt) : Val :=
  let cur := rt.excInfo.headD .null
  if cur != .null then cur else .none

/-- Value restored into `tstate->exc_info` by `POP_EXCEPT`. -/
def popExcVal (v : Val) : Val :=
  if v == .none then .null else v

theorem setExcInfoTop_eq_val (v : Val) (rt : Rt) :
    setExcInfoTop v rt = .ok () (setExcInfoVal v rt) := by
  cases h : rt.excInfo <;> simp [setExcInfoTop, setExcInfoVal, h]

theorem popExcVal_pushExcVal (rt : Rt) (x : Val) (xs : List Val)
    (he : rt.excInfo = x :: xs) (hne : x ≠ .none) :
    popExcVal (pushExcVal rt) = x := by
  simp only [pushExcVal, popExcVal, he, List.headD_cons]
  by_cases hnull : x = .null
  · subst hnull; simp
  · have hbn : (x != Val.null) = true := bne_iff_ne.mpr hnull
    have hbe : (x == Val.none) = false := beq_false_of_ne hne
    simp [hbn, hbe]

theorem setExcInfoVal_restore (ev : Val) (rt rt' : Rt) (x : Val) (xs : List Val)
    (he : rt.excInfo = x :: xs) (hne : x ≠ .none)
    (he' : rt'.excInfo = (setExcInfoVal ev rt).excInfo) :
    (setExcInfoVal (popExcVal (pushExcVal rt)) rt').excInfo = rt.excInfo := by
  rw [popExcVal_pushExcVal rt x xs he hne]
  unfold setExcInfoVal at he' ⊢
  rw [he] at he'
  cases h : rt'.excInfo with
  | nil => simp [h] at he'
  | cons y ys =>
    simp only [h] at he'
    simp only [he]
    cases he'
    rfl

theorem setExcInfoVal_restore_rt (ev : Val) (rt rt' : Rt) (x : Val) (xs : List Val)
    (he : rt.excInfo = x :: xs) (hne : x ≠ .none)
    (hother : rt' = setExcInfoVal ev rt) :
    setExcInfoVal (popExcVal (pushExcVal rt)) rt' = rt := by
  subst hother
  rw [popExcVal_pushExcVal rt x xs he hne]
  cases rt with
  | mk heap out excInfo pyRec recLim ntv =>
    simp only [] at he
    simp [setExcInfoVal, he]

theorem enterState_with_fast (f : Frame) (rt : Rt) (arr : Array Val) (hfast : f.fast = arr) :
    enterState f rt =
      { regs := { rt := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
                  frame := { f with fast := arr }
                  prev := [entryFrame]
                  next := f.instrPtr }
        stack := f.stack } := by
  cases f; simp only [] at hfast; subst hfast; rfl

theorem enterState_eq_of (f : Frame) (rt : Rt) (p : Nat) (stk : List Val)
    (hptr : f.instrPtr = p) (hstk : f.stack = stk) :
    enterState f rt =
      { regs := { rt := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
                  frame := f
                  prev := [entryFrame]
                  next := p }
        stack := stk } := by
  simp [enterState, hptr, hstk]

theorem enterState_with_fast_of (f : Frame) (rt : Rt) (arr : Array Val) (p : Nat) (stk : List Val)
    (hfast : f.fast = arr) (hptr : f.instrPtr = p) (hstk : f.stack = stk) :
    enterState f rt =
      { regs := { rt := { rt with pyRecursionRemaining := rt.pyRecursionRemaining - 1 }
                  frame := { f with fast := arr }
                  prev := [entryFrame]
                  next := p }
        stack := stk } := by
  rw [enterState_with_fast f rt arr hfast, hptr, hstk]

theorem unwind_handled (P : Program) (c : Code) (n : Nat) (ev : Val) (s : St)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hnext : s.regs.next ≠ 0)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next - 1) = some (handler, level, lasti)) :
    unwind P (n + 1) ev s =
      .cont { regs := { s.regs with next := handler }
              stack := ev :: (if lasti then Val.tagged s.regs.frame.instrPtr :: s.stack.drop (s.stack.length - level)
                              else s.stack.drop (s.stack.length - level)) } := by
  simp only [unwind, hc, Option.map_some, Option.getD_some, hnext, ↓reduceIte, hhand]

theorem unwind_top_none (P : Program) (c : Code) (ev : Val) (s : St)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hc : P[s.regs.frame.code]? = some c)
    (hnone : s.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s.regs.next - 1) = none) :
    unwind P 3 ev s = .raised ev { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 } := by
  have htab : (if s.regs.next = 0 then none else getExceptionHandler c.exceptiontable (s.regs.next - 1)) = none := by
    rcases hnone with h0 | hn
    · simp [h0]
    · split <;> simp [hn]
  simp [unwind, hc, htab, leaveRecursivePy, hprev, frameClearAndPop, hown, pure, EStateM.pure,
    entryFrame]

theorem runLoop_step_exc_caught (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (ins : Instr) (ev : Val) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c) (hi : c.instrs[s.regs.next]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG)
    (hc' : P[s'.regs.frame.code]? = some c)
    (hnext' : s'.regs.next ≠ 0)
    (hhand : getExceptionHandler c.exceptiontable (s'.regs.next - 1) = some (handler, level, lasti))
    (hex : execOp (stepEnv P om n ins s.regs.next) ins.op (beginInstr ins.op s) = .error (.exc ev) s') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s'.regs with rt := tracebackHere P s'.regs.frame ev s'.regs.rt, next := handler }
          stack := ev :: (if lasti then Val.tagged s'.regs.frame.instrPtr :: s'.stack.drop (s'.stack.length - level)
                          else s'.stack.drop (s'.stack.length - level)) } := by
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s1 => runLoop P om n s1
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) s c ins hc hi hne, hex]
  simp only [afterInstr]
  let st1 : St := { s' with regs := { s'.regs with rt := tracebackHere P s'.regs.frame ev s'.regs.rt } }
  change (match unwind P (s'.regs.prev.length + 2) ev st1 with
    | .cont s1 => runLoop P om n s1
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  have hc1 : P[st1.regs.frame.code]? = some c := hc'
  have hnext1 : st1.regs.next ≠ 0 := hnext'
  have hhand1 : getExceptionHandler c.exceptiontable (st1.regs.next - 1) = some (handler, level, lasti) := hhand
  rw [unwind_handled P c (s'.regs.prev.length + 1) ev st1 handler level lasti hc1 hnext1 hhand1]

theorem runLoop_step_exc_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (ins : Instr) (ev : Val)
    (hc : P[s.regs.frame.code]? = some c) (hi : c.instrs[s.regs.next]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG)
    (hprev : s'.regs.prev = [entryFrame]) (hown : s'.regs.frame.owner = .thread)
    (hc' : P[s'.regs.frame.code]? = some c)
    (hnone : s'.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s'.regs.next - 1) = none)
    (hex : execOp (stepEnv P om n ins s.regs.next) ins.op (beginInstr ins.op s) = .error (.exc ev) s') :
    runLoop P om (n + 1) s = .error (.exc ev) (excFinalRt P s'.regs.frame ev s'.regs.rt) := by
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s1 => runLoop P om n s1
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) s c ins hc hi hne, hex]
  simp only [afterInstr]
  let st1 : St := { s' with regs := { s'.regs with rt := tracebackHere P s'.regs.frame ev s'.regs.rt } }
  have hprev1 : st1.regs.prev = [entryFrame] := hprev
  have hown1 : st1.regs.frame.owner = .thread := hown
  have hc1 : P[st1.regs.frame.code]? = some c := hc'
  have hnone1 : st1.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (st1.regs.next - 1) = none := hnone
  rw [show s'.regs.prev.length + 2 = 3 by simp [hprev]]
  rw [unwind_top_none P c ev st1 hprev1 hown1 hc1 hnone1]
  rfl

theorem runLoop_step_unwind_caught (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (ins : Instr) (ev : Val) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c) (hi : c.instrs[s.regs.next]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG)
    (hc' : P[s'.regs.frame.code]? = some c)
    (hnext' : s'.regs.next ≠ 0)
    (hhand : getExceptionHandler c.exceptiontable (s'.regs.next - 1) = some (handler, level, lasti))
    (hex : execOp (stepEnv P om n ins s.regs.next) ins.op (beginInstr ins.op s) = .error (.unwind ev) s') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s'.regs with next := handler }
          stack := ev :: (if lasti then Val.tagged s'.regs.frame.instrPtr :: s'.stack.drop (s'.stack.length - level)
                          else s'.stack.drop (s'.stack.length - level)) } := by
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s1 => runLoop P om n s1
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) s c ins hc hi hne, hex]
  simp only [afterInstr]
  rw [unwind_handled P c (s'.regs.prev.length + 1) ev s' handler level lasti hc' hnext' hhand]

theorem runLoop_step_unwind_top (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (ins : Instr) (ev : Val)
    (hc : P[s.regs.frame.code]? = some c) (hi : c.instrs[s.regs.next]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG)
    (hprev : s'.regs.prev = [entryFrame]) (hown : s'.regs.frame.owner = .thread)
    (hc' : P[s'.regs.frame.code]? = some c)
    (hnone : s'.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s'.regs.next - 1) = none)
    (hex : execOp (stepEnv P om n ins s.regs.next) ins.op (beginInstr ins.op s) = .error (.unwind ev) s') :
    runLoop P om (n + 1) s =
      .error (.exc ev) { s'.regs.rt with pyRecursionRemaining := s'.regs.rt.pyRecursionRemaining + 1 } := by
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s1 => runLoop P om n s1
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) s c ins hc hi hne, hex]
  simp only [afterInstr]
  rw [show s'.regs.prev.length + 2 = 3 by simp [hprev]]
  rw [unwind_top_none P c ev s' hprev hown hc' hnone]

theorem runLoop_PUSH_EXC_INFO (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (ev : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .PUSH_EXC_INFO, arg := arg })
    (hst : s.stack = ev :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := setExcInfoVal ev s.regs.rt
                                frame := { s.regs.frame with instrPtr := s.regs.next }
                                next := s.regs.next + 1 }
          stack := ev :: pushExcVal s.regs.rt :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk 1 2 _ _ = _
  refine (stk_ok (outs := [pushExcVal regs.rt, ev])
    (r := { (beginInstr .PUSH_EXC_INFO { regs := regs, stack := ev :: rest }).regs with
            rt := setExcInfoVal ev regs.rt })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getExcInfoTop, setExcInfoTop_eq_val, pushExcVal,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .PUSH_EXC_INFO = 1 from by decide]

theorem runLoop_CHECK_EXC_MATCH_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (matchTy ev : Val) (matched : Bool) (rest : List Val) (rt1 rt2 : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CHECK_EXC_MATCH, arg := arg })
    (hst : s.stack = matchTy :: ev :: rest)
    (hvalid : checkExceptTypeValid matchTy s.regs.rt = .ok () rt1)
    (hmatch : givenMatches ev 8 matchTy rt1 = .ok matched rt2) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt2
                                frame := { s.regs.frame with instrPtr := s.regs.next }
                                next := s.regs.next + 1 }
          stack := .bool matched :: ev :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hvalid hmatch
  subst hst
  show stkK 2 2 _ _ = _
  refine (stkK_ok (outs := [ev, .bool matched])
    (r := { (beginInstr .CHECK_EXC_MATCH { regs := regs, stack := matchTy :: ev :: rest }).regs with rt := rt2 })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, hvalid, hmatch, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .CHECK_EXC_MATCH = 1 from by decide]

theorem runLoop_CHECK_EXC_MATCH_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (matchTy ev errV : Val) (rest : List Val) (rt1 : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CHECK_EXC_MATCH, arg := arg })
    (hst : s.stack = matchTy :: ev :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hvalid : checkExceptTypeValid matchTy s.regs.rt = .error (.exc errV) rt1) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } errV rt1
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := errV ::
            (if lasti then Val.tagged s.regs.next :: (matchTy :: ev :: rest).drop ((matchTy :: ev :: rest).length - level)
             else (matchTy :: ev :: rest).drop ((matchTy :: ev :: rest).length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hvalid
  subst hst
  let e := stepEnv P om n { op := .CHECK_EXC_MATCH, arg := arg } regs.next
  let s0 := beginInstr .CHECK_EXC_MATCH { regs := regs, stack := matchTy :: ev :: rest }
  have hex : execOp e .CHECK_EXC_MATCH s0 =
      .error (.exc errV) { regs := { s0.regs with rt := rt1 }, stack := matchTy :: ev :: rest } := by
    show stkK 2 2 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, hvalid, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .CHECK_EXC_MATCH = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .CHECK_EXC_MATCH = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := matchTy :: ev :: rest }
    { regs := { s0.regs with rt := rt1 }, stack := matchTy :: ev :: rest }
    c { op := .CHECK_EXC_MATCH, arg := arg } errV handler level lasti
    hc hi (by simp) (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CHECK_EXC_MATCH_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (matchTy ev errV : Val) (rest : List Val) (rt1 : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CHECK_EXC_MATCH, arg := arg })
    (hst : s.stack = matchTy :: ev :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hvalid : checkExceptTypeValid matchTy s.regs.rt = .error (.exc errV) rt1) :
    runLoop P om (n + 1) s =
      .error (.exc errV) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } errV rt1) := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hvalid
  subst hst
  let e := stepEnv P om n { op := .CHECK_EXC_MATCH, arg := arg } regs.next
  let s0 := beginInstr .CHECK_EXC_MATCH { regs := regs, stack := matchTy :: ev :: rest }
  have hex : execOp e .CHECK_EXC_MATCH s0 =
      .error (.exc errV) { regs := { s0.regs with rt := rt1 }, stack := matchTy :: ev :: rest } := by
    show stkK 2 2 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, hvalid, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind]
  have hnone0 : ({ regs := { s0.regs with rt := rt1 }, stack := matchTy :: ev :: rest } : St).regs.next = 0 ∨
      getExceptionHandler c.exceptiontable (({ regs := { s0.regs with rt := rt1 }, stack := matchTy :: ev :: rest } : St).regs.next - 1) = none := by
    right
    simpa [s0, beginInstr, show instrSize .CHECK_EXC_MATCH = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := matchTy :: ev :: rest }
    { regs := { s0.regs with rt := rt1 }, stack := matchTy :: ev :: rest }
    c { op := .CHECK_EXC_MATCH, arg := arg } errV hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_POP_EXCEPT (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (prevExc : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_EXCEPT, arg := arg })
    (hst : s.stack = prevExc :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := setExcInfoVal (popExcVal prevExc) s.regs.rt
                                frame := { s.regs.frame with instrPtr := s.regs.next }
                                next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk 1 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .POP_EXCEPT { regs := regs, stack := prevExc :: rest }).regs with
            rt := setExcInfoVal (popExcVal prevExc) regs.rt })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, popExcVal, setExcInfoTop_eq_val,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .POP_EXCEPT = 1 from by decide]

theorem runLoop_RERAISE_0_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ev : Val) (rest : List Val) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RERAISE, arg := 0 })
    (hst : s.stack = ev :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti)) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  let e := stepEnv P om n { op := .RERAISE, arg := 0 } regs.next
  let s0 := beginInstr .RERAISE { regs := regs, stack := ev :: rest }
  have hex : execOp e .RERAISE s0 = .error (.unwind ev) { regs := s0.regs, stack := rest } := by
    simp [execOp, RERAISE, popN, s0, beginInstr, e, bind, EStateM.bind,
      throw, throwThe, MonadExcept.throw, EStateM.throw, MonadExceptOf.throw]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .RERAISE = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .RERAISE = 1 from by decide] using hhand
  have hstep := runLoop_step_unwind_caught P om n { regs := regs, stack := ev :: rest }
    { regs := s0.regs, stack := rest } c { op := .RERAISE, arg := 0 } ev handler level lasti
    hc hi (by simp) (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_RERAISE_0_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ev : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RERAISE, arg := 0 })
    (hst : s.stack = ev :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none) :
    runLoop P om (n + 1) s =
      .error (.exc ev) { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown
  subst hst
  let e := stepEnv P om n { op := .RERAISE, arg := 0 } regs.next
  let s0 := beginInstr .RERAISE { regs := regs, stack := ev :: rest }
  have hex : execOp e .RERAISE s0 = .error (.unwind ev) { regs := s0.regs, stack := rest } := by
    simp [execOp, RERAISE, popN, s0, beginInstr, e, bind, EStateM.bind,
      throw, throwThe, MonadExcept.throw, EStateM.throw, MonadExceptOf.throw]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .RERAISE = 1 from by decide] using hnone
  have hstep := runLoop_step_unwind_top P om n { regs := regs, stack := ev :: rest }
    { regs := s0.regs, stack := rest } c { op := .RERAISE, arg := 0 } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_RERAISE_1_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ev : Val) (lastiPtr : Nat) (rest : List Val) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RERAISE, arg := 1 })
    (hst : s.stack = ev :: .tagged lastiPtr :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti)) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            frame := { s.regs.frame with instrPtr := lastiPtr }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged lastiPtr :: (.tagged lastiPtr :: rest).drop ((.tagged lastiPtr :: rest).length - level)
             else (.tagged lastiPtr :: rest).drop ((.tagged lastiPtr :: rest).length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  let e := stepEnv P om n { op := .RERAISE, arg := 1 } regs.next
  let s0 := beginInstr .RERAISE { regs := regs, stack := ev :: .tagged lastiPtr :: rest }
  let s1 : St := { regs := { s0.regs with frame := { s0.regs.frame with instrPtr := lastiPtr } }, stack := .tagged lastiPtr :: rest }
  have hex : execOp e .RERAISE s0 = .error (.unwind ev) s1 := by
    simp [execOp, RERAISE, popN, peekN, s0, s1, beginInstr, e, modifyFrame, bind, EStateM.bind,
      BM.lift, throw, throwThe, MonadExcept.throw, EStateM.throw, MonadExceptOf.throw]
  have hnext1 : s1.regs.next ≠ 0 := by
    simp [s1, s0, beginInstr, show instrSize .RERAISE = 1 from by decide]
  have hhand1 : getExceptionHandler c.exceptiontable (s1.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s1, s0, beginInstr, show instrSize .RERAISE = 1 from by decide] using hhand
  have hstep := runLoop_step_unwind_caught P om n { regs := regs, stack := ev :: .tagged lastiPtr :: rest }
    s1 c { op := .RERAISE, arg := 1 } ev handler level lasti
    hc hi (by simp) (by simpa [s1, s0, beginInstr] using hc) hnext1 hhand1 hex
  simpa [s1, s0, beginInstr] using hstep

theorem runLoop_RERAISE_1_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ev : Val) (lastiPtr : Nat) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RERAISE, arg := 1 })
    (hst : s.stack = ev :: .tagged lastiPtr :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none) :
    runLoop P om (n + 1) s =
      .error (.exc ev) { s.regs.rt with pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown
  subst hst
  let e := stepEnv P om n { op := .RERAISE, arg := 1 } regs.next
  let s0 := beginInstr .RERAISE { regs := regs, stack := ev :: .tagged lastiPtr :: rest }
  let s1 : St := { regs := { s0.regs with frame := { s0.regs.frame with instrPtr := lastiPtr } }, stack := .tagged lastiPtr :: rest }
  have hex : execOp e .RERAISE s0 = .error (.unwind ev) s1 := by
    simp [execOp, RERAISE, popN, peekN, s0, s1, beginInstr, e, modifyFrame, bind, EStateM.bind,
      BM.lift, throw, throwThe, MonadExcept.throw, EStateM.throw, MonadExceptOf.throw]
  have hnone1 : s1.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s1.regs.next - 1) = none := by
    right; simpa [s1, s0, beginInstr, show instrSize .RERAISE = 1 from by decide] using hnone
  have hstep := runLoop_step_unwind_top P om n { regs := regs, stack := ev :: .tagged lastiPtr :: rest }
    s1 c { op := .RERAISE, arg := 1 } ev hc hi (by simp)
    (by simpa [s1, s0, beginInstr] using hprev) (by simpa [s1, s0, beginInstr] using hown)
    (by simpa [s1, s0, beginInstr] using hc) hnone1 hex
  simpa [s1, s0, beginInstr] using hstep

/-! ### Caught-handler and general-uncaught bridges for raising instructions -/

theorem runLoop_CALL_ext_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (argsRev : List Val) (self callable ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL, arg := arg })
    (hst : s.stack = argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 3) = some (handler, level, lasti))
    (hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt)
    (hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt)
    (hcall : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) [] s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hnoMeth hnotFn hcall
  subst hst
  let e := stepEnv P om n { op := .CALL, arg := arg } regs.next
  let s0 := beginInstr .CALL { regs := regs, stack := argsRev ++ self :: callable :: rest }
  have htake := list_take_rev_call arg argsRev self callable rest hlen
  have hdrop := list_drop_call arg argsRev self callable rest hlen
  have hmexp : _MAYBE_EXPAND_METHOD e s0 = .ok () s0 :=
    maybe_expand_method_noop e s0 arg argsRev self callable rest rfl rfl hlen hnotFn hnoMeth
  have hdo : _DO_CALL e s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    have hpeek : peekN (arg + 2) s0 = .ok (callable :: self :: argsRev.reverse) s0 := by
      simp [peekN, s0, beginInstr, hlen, htake]
    have hnotFn' : isFunction callable s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL, e, hpeek, bind, EStateM.bind, pure,
      BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift, hnotFn']
    change stk (arg + 2) 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr, hlen]) ?_).trans (by simp only [s0, beginInstr]; rw [hdrop])
    have hcall' : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) [] s0.regs.rt = .error (.exc ev) rt' := hcall
    simp [RM.lift, EStateM.bind, hcall']
  have hex : execOp e .CALL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CALL, _SPECIALIZE_CALL, bind, EStateM.bind, pure, EStateM.pure]
    change ((_MAYBE_EXPAND_METHOD e >>= fun _ => _DO_CALL e >>= fun _ => _CHECK_PERIODIC_AT_END e) s0) = _
    simp only [bind, EStateM.bind, hmexp, hdo]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .CALL = 4 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .CALL = 4 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := argsRev ++ self :: callable :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CALL, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CALL_ext_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (argsRev : List Val) (self callable ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL, arg := arg })
    (hst : s.stack = argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 3) = none)
    (hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt)
    (hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt)
    (hcall : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) [] s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hnoMeth hnotFn hcall
  subst hst
  let e := stepEnv P om n { op := .CALL, arg := arg } regs.next
  let s0 := beginInstr .CALL { regs := regs, stack := argsRev ++ self :: callable :: rest }
  have htake := list_take_rev_call arg argsRev self callable rest hlen
  have hdrop := list_drop_call arg argsRev self callable rest hlen
  have hmexp : _MAYBE_EXPAND_METHOD e s0 = .ok () s0 :=
    maybe_expand_method_noop e s0 arg argsRev self callable rest rfl rfl hlen hnotFn hnoMeth
  have hdo : _DO_CALL e s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    have hpeek : peekN (arg + 2) s0 = .ok (callable :: self :: argsRev.reverse) s0 := by
      simp [peekN, s0, beginInstr, hlen, htake]
    have hnotFn' : isFunction callable s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL, e, hpeek, bind, EStateM.bind, pure,
      BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift, hnotFn']
    change stk (arg + 2) 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr, hlen]) ?_).trans (by simp only [s0, beginInstr]; rw [hdrop])
    have hcall' : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) [] s0.regs.rt = .error (.exc ev) rt' := hcall
    simp [RM.lift, EStateM.bind, hcall']
  have hex : execOp e .CALL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CALL, _SPECIALIZE_CALL, bind, EStateM.bind, pure, EStateM.pure]
    change ((_MAYBE_EXPAND_METHOD e >>= fun _ => _DO_CALL e >>= fun _ => _CHECK_PERIODIC_AT_END e) s0) = _
    simp only [bind, EStateM.bind, hmexp, hdo]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .CALL = 4 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := argsRev ++ self :: callable :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CALL, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CALL_KW_ext_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (kwv : Val) (argsRev : List Val) (self callable ev : Val)
    (kw : List String) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL_KW, arg := arg })
    (hst : s.stack = kwv :: argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 3) = some (handler, level, lasti))
    (hkw : kwNames kwv s.regs.rt = .ok kw s.regs.rt)
    (hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt)
    (hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt)
    (hcall : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) kw s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hkw hnoMeth hnotFn hcall
  subst hst
  let e := stepEnv P om n { op := .CALL_KW, arg := arg } regs.next
  let s0 := beginInstr .CALL_KW { regs := regs, stack := kwv :: argsRev ++ self :: callable :: rest }
  have htake := list_take_rev_call_kw arg kwv argsRev self callable rest hlen
  have hdrop := list_drop_call_kw arg kwv argsRev self callable rest hlen
  have hmexp : _MAYBE_EXPAND_METHOD_KW e s0 = .ok () s0 :=
    maybe_expand_method_kw_noop e s0 arg kwv argsRev self callable rest rfl rfl hlen hnotFn hnoMeth
  have hdo : _DO_CALL_KW e s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    have hp : arg + 3 ≤ (kwv :: argsRev ++ self :: callable :: rest).length := by simp [hlen]
    have hpeek : peekN (arg + 3) s0 = .ok (callable :: self :: (argsRev.reverse ++ [kwv])) s0 := by
      simp only [peekN, s0, beginInstr, hp, ↓reduceIte, htake]
    have hkw' : kwNames kwv s0.regs.rt = .ok kw s0.regs.rt := hkw
    have hnotFn' : isFunction callable s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL_KW, e, hpeek, dropLast_append_one,
      List.getLastD_eq_getLast?, getLast?_append_one, Option.getD_some,
      bind, EStateM.bind, pure, BM.lift, liftM, monadLift, MonadLift.monadLift,
      RM.lift, hkw', hnotFn']
    change stk (arg + 3) 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr, hlen]) ?_).trans (by simp only [s0, beginInstr]; rw [hdrop])
    have hcall' : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) kw s0.regs.rt = .error (.exc ev) rt' := hcall
    simp [RM.lift, EStateM.bind, hcall']
  have hex : execOp e .CALL_KW s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CALL_KW, _SPECIALIZE_CALL_KW, bind, EStateM.bind, pure, EStateM.pure]
    change ((_MAYBE_EXPAND_METHOD_KW e >>= fun _ => _DO_CALL_KW e) s0) = _
    simp only [bind, EStateM.bind, hmexp, hdo]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .CALL_KW = 4 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .CALL_KW = 4 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := kwv :: argsRev ++ self :: callable :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CALL_KW, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_LOAD_GLOBAL_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (ev : Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_GLOBAL, arg := arg })
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 4) = some (handler, level, lasti))
    (hname : c.names[arg >>> 1]? = some name)
    (hglob : (loadGlobal (stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next) name)
      (beginInstr .LOAD_GLOBAL s).regs = .error (.exc ev) { (beginInstr .LOAD_GLOBAL s).regs with rt := rt' }) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: s.stack.drop (s.stack.length - level)
             else s.stack.drop (s.stack.length - level)) } := by
  let e := stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next
  let s0 := beginInstr .LOAD_GLOBAL s
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hglob' : loadGlobal e name s0.regs = .error (.exc ev) { s0.regs with rt := rt' } := hglob
  have hg1 : _LOAD_GLOBAL e s0 = .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := s0.stack } := by
    show stk 0 1 _ s0 = _
    exact stk_err (by simp [s0, beginInstr]) (by simp [bind, EStateM.bind, hname', hglob'])
  have hex : execOp e .LOAD_GLOBAL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := s0.stack } := by
    simp only [execOp, LOAD_GLOBAL, _SPECIALIZE_LOAD_GLOBAL, bind, EStateM.bind, pure, EStateM.pure]
    change ((_LOAD_GLOBAL e >>= fun _ => _PUSH_NULL_CONDITIONAL e) s0) = _
    simp [bind, EStateM.bind, hg1]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .LOAD_GLOBAL = 5 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .LOAD_GLOBAL = 5 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n s { regs := { s0.regs with rt := rt' }, stack := s0.stack }
    c { op := .LOAD_GLOBAL, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_LOAD_ATTR_plain_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (owner ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_ATTR, arg := arg })
    (hst : s.stack = owner :: rest) (hbit : arg &&& 1 = 0)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 9) = some (handler, level, lasti))
    (hname : c.names[arg >>> 1]? = some name)
    (hattr : om.getAttr (evalCtx P om n) owner name s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hattr
  subst hst
  let e := stepEnv P om n { op := .LOAD_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_ATTR { regs := regs, stack := owner :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hne0 : (e.oparg &&& 1 != 0) = false := by simp [e, hbit]
  have hattr' : e.om.getAttr e.ctx owner name s0.regs.rt = .error (.exc ev) rt' := hattr
  have hex : execOp e .LOAD_ATTR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, LOAD_ATTR, _SPECIALIZE_LOAD_ATTR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 (1 + (e.oparg &&& 1)) _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [owner] from rfl]
    simp only [bind, EStateM.bind, hname', hne0, Bool.false_eq_true, ↓reduceIte, hattr',
      liftM, monadLift, MonadLift.monadLift, RM.lift]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .LOAD_ATTR = 10 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .LOAD_ATTR = 10 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := owner :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .LOAD_ATTR, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_LOAD_ATTR_plain_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (owner ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_ATTR, arg := arg })
    (hst : s.stack = owner :: rest) (hbit : arg &&& 1 = 0)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 9) = none)
    (hname : c.names[arg >>> 1]? = some name)
    (hattr : om.getAttr (evalCtx P om n) owner name s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hattr
  subst hst
  let e := stepEnv P om n { op := .LOAD_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_ATTR { regs := regs, stack := owner :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hne0 : (e.oparg &&& 1 != 0) = false := by simp [e, hbit]
  have hattr' : e.om.getAttr e.ctx owner name s0.regs.rt = .error (.exc ev) rt' := hattr
  have hex : execOp e .LOAD_ATTR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, LOAD_ATTR, _SPECIALIZE_LOAD_ATTR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 (1 + (e.oparg &&& 1)) _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [owner] from rfl]
    simp only [bind, EStateM.bind, hname', hne0, Bool.false_eq_true, ↓reduceIte, hattr',
      liftM, monadLift, MonadLift.monadLift, RM.lift]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .LOAD_ATTR = 10 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := owner :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .LOAD_ATTR, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_LOAD_ATTR_method_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (owner ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_ATTR, arg := arg })
    (hst : s.stack = owner :: rest) (hbit : arg &&& 1 = 1)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 9) = some (handler, level, lasti))
    (hname : c.names[arg >>> 1]? = some name)
    (hmeth : om.getMethod (evalCtx P om n) owner name s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hmeth
  subst hst
  let e := stepEnv P om n { op := .LOAD_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_ATTR { regs := regs, stack := owner :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hne1 : (e.oparg &&& 1 != 0) = true := by simp [e, hbit]
  have hmeth' : e.om.getMethod e.ctx owner name s0.regs.rt = .error (.exc ev) rt' := hmeth
  have hex : execOp e .LOAD_ATTR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, LOAD_ATTR, _SPECIALIZE_LOAD_ATTR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 (1 + (e.oparg &&& 1)) _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [owner] from rfl]
    simp only [bind, EStateM.bind, hname', hne1, ↓reduceIte, hmeth',
      liftM, monadLift, MonadLift.monadLift, RM.lift]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .LOAD_ATTR = 10 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .LOAD_ATTR = 10 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := owner :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .LOAD_ATTR, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_BINARY_OP_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BINARY_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 5) = some (handler, level, lasti))
    (hbin : om.binaryOp (evalCtx P om n) arg l r s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: (r :: l :: rest).drop ((r :: l :: rest).length - level)
             else (r :: l :: rest).drop ((r :: l :: rest).length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hbin
  subst hst
  let e := stepEnv P om n { op := .BINARY_OP, arg := arg } regs.next
  let s0 := beginInstr .BINARY_OP { regs := regs, stack := r :: l :: rest }
  have hex : execOp e .BINARY_OP s0 = .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := r :: l :: rest } := by
    simp only [execOp, BINARY_OP, _SPECIALIZE_BINARY_OP, _BINARY_OP, bind, EStateM.bind, pure, EStateM.pure]
    show stkK 2 1 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, e, hbin]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .BINARY_OP = 6 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .BINARY_OP = 6 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := r :: l :: rest }
    { regs := { s0.regs with rt := rt' }, stack := r :: l :: rest }
    c { op := .BINARY_OP, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_COMPARE_OP_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .COMPARE_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 1) = some (handler, level, lasti))
    (hcmp : evalCompareOp om (evalCtx P om n) arg l r s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hcmp
  subst hst
  let e := stepEnv P om n { op := .COMPARE_OP, arg := arg } regs.next
  let s0 := beginInstr .COMPARE_OP { regs := regs, stack := r :: l :: rest }
  have hex : execOp e .COMPARE_OP s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, COMPARE_OP, _SPECIALIZE_COMPARE_OP, _COMPARE_OP]
    rw [st_pure_bind_app]
    show stk 2 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 2).reverse = [l, r] from rfl]
    dsimp only [e]
    have hcmp' : evalCompareOp om (evalCtx P om n) arg l r s0.regs.rt = .error (.exc ev) rt' := hcmp
    rw [rm_lift_compareOp, hcmp']
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .COMPARE_OP = 2 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .COMPARE_OP = 2 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := r :: l :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .COMPARE_OP, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_TO_BOOL_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .TO_BOOL, arg := arg })
    (hst : s.stack = v :: rest)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 3) = some (handler, level, lasti))
    (htb : om.isTrue (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst htb
  subst hst
  let e := stepEnv P om n { op := .TO_BOOL, arg := arg } regs.next
  let s0 := beginInstr .TO_BOOL { regs := regs, stack := v :: rest }
  have htb' : e.om.isTrue e.ctx v s0.regs.rt = .error (.exc ev) rt' := htb
  have hex : execOp e .TO_BOOL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, TO_BOOL, _SPECIALIZE_TO_BOOL, _TO_BOOL, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    simp [EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, htb']
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .TO_BOOL = 4 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .TO_BOOL = 4 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .TO_BOOL, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_UNARY_NEGATIVE_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .UNARY_NEGATIVE, arg := arg })
    (hst : s.stack = v :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hneg : om.negative (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: (v :: rest).drop ((v :: rest).length - level)
             else (v :: rest).drop ((v :: rest).length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hneg
  subst hst
  let e := stepEnv P om n { op := .UNARY_NEGATIVE, arg := arg } regs.next
  let s0 := beginInstr .UNARY_NEGATIVE { regs := regs, stack := v :: rest }
  have hex : execOp e .UNARY_NEGATIVE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := v :: rest } := by
    simp only [execOp, UNARY_NEGATIVE]
    show stkK 1 1 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, e, hneg]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .UNARY_NEGATIVE = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .UNARY_NEGATIVE = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := v :: rest }
    c { op := .UNARY_NEGATIVE, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_RAISE_VARARGS_1_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (exc ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RAISE_VARARGS, arg := 1 })
    (hst : s.stack = exc :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hraise : doRaise om (evalCtx P om n) exc .null s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hraise
  subst hst
  let e := stepEnv P om n { op := .RAISE_VARARGS, arg := 1 } regs.next
  let s0 := beginInstr .RAISE_VARARGS { regs := regs, stack := exc :: rest }
  have hpos : (0 < e.oparg) = true := by simp [e]
  have hraise' : doRaise e.om e.ctx exc .null s0.regs.rt = .error (.exc ev) rt' := hraise
  have hex : execOp e .RAISE_VARARGS s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, RAISE_VARARGS]
    show stk 1 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [exc] from rfl]
    simp [bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hpos, hraise']
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := exc :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .RAISE_VARARGS, arg := 1 } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

/-! ## WP Single-Step and Execution Tactics -/

/-- Advance one structural/pure/return step of `runLoop` without unfolding `execOp`. -/
syntax "wp_step" : tactic

macro_rules
  | `(tactic| wp_step) => `(tactic|
    first
    | rw [runLoop_RETURN_VALUE_top (htr := rfl) (htri := rfl) (hc := rfl) (hi := rfl)
        (hst := rfl) (hprev := rfl) (hown := rfl)]
    | rw [runLoop_RETURN_VALUE_caller (hc := rfl) (hi := rfl) (hst := rfl) (hprev := rfl) (hown := rfl)]
    | rw [runLoop_RESUME (hc := rfl) (hi := rfl) (hp := by assumption)]
    | rw [runLoop_NOT_TAKEN (hc := rfl) (hi := rfl)]
    | rw [runLoop_NOP (hc := rfl) (hi := rfl)]
    | rw [runLoop_LOAD_FAST (hc := rfl) (hi := rfl) (hv := rfl)]
    | rw [runLoop_LOAD_FAST_BORROW (hc := rfl) (hi := rfl) (hv := rfl)]
    | rw [runLoop_LOAD_FAST_LOAD_FAST (hc := rfl) (hins := rfl) (ha := rfl) (hb := rfl)]
    | rw [runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW (hc := rfl) (hins := rfl) (ha := rfl) (hb := rfl)]
    | rw [runLoop_STORE_FAST (hc := rfl) (hi := rfl) (hst := rfl)]
    | rw [runLoop_STORE_FAST_STORE_FAST (hc := rfl) (hi := rfl) (hst := rfl)]
    | rw [runLoop_LOAD_CONST (hc := rfl) (hi := rfl) (hk := rfl)]
    | rw [runLoop_LOAD_SMALL_INT (hc := rfl) (hi := rfl)]
    | rw [runLoop_LOAD_COMMON_CONSTANT (hc := rfl) (hi := rfl) (hv := rfl)]
    | rw [runLoop_PUSH_NULL (hc := rfl) (hi := rfl)]
    | rw [runLoop_POP_TOP (hc := rfl) (hi := rfl) (hst := rfl)]
    | rw [runLoop_COPY (hc := rfl) (hi := rfl) (hst := rfl) (hlen := rfl)]
    | rw [runLoop_SWAP (hc := rfl) (hi := rfl) (hst := rfl) (hlen := rfl)]
    | rw [runLoop_IS_OP (hc := rfl) (hi := rfl) (hst := rfl)]
    | rw [runLoop_UNARY_NOT (hc := rfl) (hi := rfl) (hst := rfl)]
    | rw [runLoop_JUMP_FORWARD (hc := rfl) (hi := rfl)]
    | rw [runLoop_POP_JUMP_IF_FALSE (hc := rfl) (hi := rfl) (hst := rfl)]
    | rw [runLoop_POP_JUMP_IF_TRUE (hc := rfl) (hi := rfl) (hst := rfl)]
    | rw [runLoop_POP_JUMP_IF_NONE (hc := rfl) (hi := rfl) (hst := rfl)]
    | rw [runLoop_POP_JUMP_IF_NOT_NONE (hc := rfl) (hi := rfl) (hst := rfl)]
    | rw [runLoop_BUILD_TUPLE_ne (hc := rfl) (hi := rfl) (hst := rfl) (hlen := rfl) (hne := by decide)]
    | rw [runLoop_BUILD_LIST (hc := rfl) (hi := rfl) (hst := rfl) (hlen := rfl)]
    | rw [runLoop_LOAD_GLOBAL_ok0 (hc := rfl) (hi := rfl) (hpnull := rfl) (hname := rfl) (hglob := by assumption)]
    | rw [runLoop_LOAD_GLOBAL_ok1 (hc := rfl) (hi := rfl) (hpnull := rfl) (hname := rfl) (hglob := by assumption)]
    | rw [runLoop_LOAD_ATTR_plain_ok (hc := rfl) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl) (hattr := by assumption)]
    | rw [runLoop_LOAD_ATTR_method_ok (hc := rfl) (hi := rfl) (hst := rfl) (hbit := rfl) (hname := rfl) (hmeth := by assumption)]
    | rw [runLoop_BINARY_OP_ok (hc := rfl) (hi := rfl) (hst := rfl) (hbin := by assumption)]
    | rw [runLoop_COMPARE_OP_ok (hc := rfl) (hi := rfl) (hst := rfl) (hcmp := by assumption)]
    | rw [runLoop_TO_BOOL_ok (hc := rfl) (hi := rfl) (hst := rfl) (htb := by assumption)]
    | rw [runLoop_UNARY_NEGATIVE_ok (hc := rfl) (hi := rfl) (hst := rfl) (hneg := by assumption)]
    | rw [runLoop_CALL_ext_ok (hc := rfl) (hi := rfl) (hst := rfl) (hlen := rfl)
        (hnoMeth := by assumption) (hnotFn := by assumption) (hcall := by assumption) (hpend := by assumption)]
    | rw [runLoop_CALL_KW_ext_ok (hc := rfl) (hi := rfl) (hst := rfl) (hlen := rfl)
        (hkw := by assumption) (hnoMeth := by assumption) (hnotFn := by assumption) (hcall := by assumption)])

/-- Repeatedly advance deterministic `runLoop` steps via `wp_step`. -/
syntax "wp_exec" : tactic

macro_rules
  | `(tactic| wp_exec) => `(tactic| repeat wp_step)

/-! ## Phase 1 opcodes (`UNARY_INVERT`, `CONTAINS_OP`, `STORE_SUBSCR`, `STORE_ATTR`, `STORE_GLOBAL`, `BUILD_SLICE`) -/

theorem runLoop_UNARY_INVERT_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .UNARY_INVERT, arg := arg })
    (hst : s.stack = v :: rest)
    (hinv : om.invert (evalCtx P om n) v s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hinv
  subst hst
  show stkK 1 1 _ _ = _
  refine (stkK_ok (outs := [res])
    (r := { (beginInstr .UNARY_INVERT { regs := regs, stack := v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hinv]
  · simp [beginInstr, show instrSize .UNARY_INVERT = 1 from by decide]

theorem runLoop_CONTAINS_OP_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r : Val) (b : Bool) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONTAINS_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hcont : om.contains (evalCtx P om n) r l s.regs.rt = .ok b rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 }
          stack := .bool (((if b then 1 else 0) ^^^ arg) != 0) :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hcont
  subst hst
  show (do _SPECIALIZE_CONTAINS_OP; _CONTAINS_OP _) _ = _
  simp only [_SPECIALIZE_CONTAINS_OP, bind, EStateM.bind, pure, EStateM.pure]
  show stkK 2 1 _ _ = _
  refine (stkK_ok (outs := [.bool (((if b then 1 else 0) ^^^ arg) != 0)])
    (r := { (beginInstr .CONTAINS_OP { regs := regs, stack := r :: l :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hcont]
  · simp [beginInstr, show instrSize .CONTAINS_OP = 2 from by decide]

theorem runLoop_STORE_SUBSCR_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (sub cont val : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_SUBSCR, arg := arg })
    (hst : s.stack = sub :: cont :: val :: rest)
    (hset : om.setItem (evalCtx P om n) cont sub val s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hset
  subst hst
  show (do _SPECIALIZE_STORE_SUBSCR; _STORE_SUBSCR _) _ = _
  simp only [_SPECIALIZE_STORE_SUBSCR, bind, EStateM.bind, pure, EStateM.pure]
  show stk 3 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .STORE_SUBSCR { regs := regs, stack := sub :: cont :: val :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hset]
  · simp [beginInstr, show instrSize .STORE_SUBSCR = 2 from by decide]

theorem runLoop_STORE_ATTR_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (owner val : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_ATTR, arg := arg })
    (hst : s.stack = owner :: val :: rest)
    (hname : c.names[arg]? = some nm)
    (hset : om.setAttr (evalCtx P om n) owner nm val s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 5 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hset
  subst hst
  show (do _SPECIALIZE_STORE_ATTR; _STORE_ATTR _) _ = _
  simp only [_SPECIALIZE_STORE_ATTR, bind, EStateM.bind, pure, EStateM.pure]
  show stk 2 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .STORE_ATTR { regs := regs, stack := owner :: val :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getName, getCode, getFrame, hc, hname, liftM, monadLift, MonadLift.monadLift,
      RM.lift, bind, EStateM.bind, pure, EStateM.pure, hset]
  · simp [beginInstr, show instrSize .STORE_ATTR = 5 from by decide]

theorem runLoop_STORE_GLOBAL_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (val : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_GLOBAL, arg := arg })
    (hst : s.stack = val :: rest)
    (hname : c.names[arg]? = some nm)
    (hset : (dictSetStr s.regs.frame.globals nm val : RM Unit) s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hset
  subst hst
  show stk 1 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .STORE_GLOBAL { regs := regs, stack := val :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getName, getCode, getFrame, hc, hname, liftM, monadLift, MonadLift.monadLift,
      RM.lift, bind, EStateM.bind, pure, EStateM.pure, hset]
  · simp [beginInstr, show instrSize .STORE_GLOBAL = 1 from by decide]

theorem runLoop_BUILD_SLICE (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_SLICE, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := { s.regs.rt with
              heap := s.regs.rt.heap.push (.slice (vs.getD 0 .null) (vs.getD 1 .null) (if arg == 3 then vs.getD 2 .null else .none)) }
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := s.regs.next + 1 }
          stack := .ref s.regs.rt.heap.size :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk arg 1 _ _ = _
  have htake : ((vs.reverse ++ rest).take arg).reverse = vs := by
    rw [← hlen, ← List.length_reverse (as := vs), List.take_left, List.reverse_reverse]
  have hdrop : (vs.reverse ++ rest).drop arg = rest := by
    rw [← hlen, ← List.length_reverse (as := vs), List.drop_left]
  refine (stk_ok (outs := [.ref regs.rt.heap.size])
    (r := { (beginInstr .BUILD_SLICE { regs := regs, stack := vs.reverse ++ rest }).regs with
      rt := { regs.rt with
        heap := regs.rt.heap.push (.slice (vs.getD 0 .null) (vs.getD 1 .null) (if arg == 3 then vs.getD 2 .null else .none)) } })
    (by simp [beginInstr, ← hlen]) ?_ rfl).trans ?_
  · simp [beginInstr, htake, alloc, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, hdrop, show instrSize .BUILD_SLICE = 1 from by decide]

theorem runLoop_UNPACK_SEQUENCE_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (seq : Val) (items rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .UNPACK_SEQUENCE, arg := arg })
    (hst : s.stack = seq :: rest)
    (hunp : (unpackIterable om (evalCtx P om n) seq arg none : RM (List Val)) s.regs.rt = .ok items rt')
    (hlen : items.length = arg) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 }
          stack := items ++ rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hunp
  subst hst
  show (do _SPECIALIZE_UNPACK_SEQUENCE; _UNPACK_SEQUENCE _) _ = _
  simp only [_SPECIALIZE_UNPACK_SEQUENCE, bind, EStateM.bind, pure, EStateM.pure]
  show stk 1 arg _ _ = _
  refine (stk_ok (outs := items.reverse)
    (r := { (beginInstr .UNPACK_SEQUENCE { regs := regs, stack := seq :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ (by simp [hlen])).trans ?_
  · simp [beginInstr, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hunp]
  · simp [beginInstr, show instrSize .UNPACK_SEQUENCE = 2 from by decide]

theorem runLoop_BUILD_SET_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_SET, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg)
    (hadd : (setAddAll (stepEnv P om n { op := .BUILD_SET, arg := arg } s.regs.next)
      (.ref s.regs.rt.heap.size) vs : RM Unit)
      { s.regs.rt with heap := s.regs.rt.heap.push (.set false #[]) } = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .ref s.regs.rt.heap.size :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hadd
  subst hst
  show stk arg 1 _ _ = _
  have htake : ((vs.reverse ++ rest).take arg).reverse = vs := by
    rw [← hlen, ← List.length_reverse (as := vs), List.take_left, List.reverse_reverse]
  have hdrop : (vs.reverse ++ rest).drop arg = rest := by
    rw [← hlen, ← List.length_reverse (as := vs), List.drop_left]
  refine (stk_ok (outs := [.ref regs.rt.heap.size])
    (r := { (beginInstr .BUILD_SET { regs := regs, stack := vs.reverse ++ rest }).regs with rt := rt' })
    (by simp [beginInstr, ← hlen]) ?_ rfl).trans ?_
  · simp [beginInstr, htake, alloc, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hadd]
  · simp [beginInstr, hdrop, show instrSize .BUILD_SET = 1 from by decide]

theorem runLoop_BUILD_MAP_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val) (d : Val) (rt0 rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_MAP, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg * 2)
    (hmk : (mkDict : RM Val) s.regs.rt = .ok d rt0)
    (hadd : (dictFromItems (stepEnv P om n { op := .BUILD_MAP, arg := arg } s.regs.next)
      vs d : RM Unit) rt0 = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := d :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hmk hadd
  subst hst
  show stk (arg * 2) 1 _ _ = _
  have htake : ((vs.reverse ++ rest).take (arg * 2)).reverse = vs := by
    rw [← hlen, ← List.length_reverse (as := vs), List.take_left, List.reverse_reverse]
  have hdrop : (vs.reverse ++ rest).drop (arg * 2) = rest := by
    rw [← hlen, ← List.length_reverse (as := vs), List.drop_left]
  refine (stk_ok (outs := [d])
    (r := { (beginInstr .BUILD_MAP { regs := regs, stack := vs.reverse ++ rest }).regs with rt := rt' })
    (by simp [beginInstr, ← hlen]) ?_ rfl).trans ?_
  · simp [beginInstr, htake, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hmk, hadd]
  · simp [beginInstr, hdrop, show instrSize .BUILD_MAP = 1 from by decide]

theorem runLoop_LOAD_DEREF_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (cell v : Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_DEREF, arg := arg })
    (hloc : s.regs.frame.fast[arg]? = some cell)
    (hcell : (cellGet cell : RM Val) s.regs.rt = .ok v rt')
    (hnn : v ≠ .null) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := v :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hloc hcell
  show stk 0 1 _ _ = _
  have hbeq : (v == .null) = false := beq_false_of_ne hnn
  refine (stk_ok (outs := [v])
    (r := { (beginInstr .LOAD_DEREF { regs := regs, stack := stk0 }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getLocal, getFrame, hloc, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hcell, hbeq]
  · simp [beginInstr, show instrSize .LOAD_DEREF = 1 from by decide]

theorem runLoop_STORE_DEREF_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v cell : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_DEREF, arg := arg })
    (hst : s.stack = v :: rest)
    (hloc : s.regs.frame.fast[arg]? = some cell)
    (hcell : (cellSet cell v : RM Unit) s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hloc hcell
  subst hst
  show stk 1 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .STORE_DEREF { regs := regs, stack := v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getLocal, getFrame, hloc, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hcell]
  · simp [beginInstr, show instrSize .STORE_DEREF = 1 from by decide]

theorem runLoop_MAKE_FUNCTION_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (ci : Nat) (co : Code) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .MAKE_FUNCTION, arg := arg })
    (hst : s.stack = .code ci :: rest)
    (hco : P[ci]? = some co) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := { s.regs.rt with
              heap := s.regs.rt.heap.push (.func {
                code := ci, globals := s.regs.frame.globals, builtins := s.regs.frame.builtins,
                name := co.name, qualname := co.qualname, version := co.version }) }
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := s.regs.next + 1 }
          stack := .ref s.regs.rt.heap.size :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [.ref regs.rt.heap.size])
    (r := { (beginInstr .MAKE_FUNCTION { regs := regs, stack := .code ci :: rest }).regs with
      rt := { regs.rt with
        heap := regs.rt.heap.push (.func {
          code := ci, globals := regs.frame.globals, builtins := regs.frame.builtins,
          name := co.name, qualname := co.qualname, version := co.version }) } })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getFrame, getCodeR, hco, alloc, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .MAKE_FUNCTION = 1 from by decide]

theorem runLoop_IMPORT_NAME_eager_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (fromlist level res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .IMPORT_NAME, arg := arg })
    (hst : s.stack = fromlist :: level :: rest)
    (hname : c.names[arg >>> 2]? = some nm)
    (heager : (arg &&& 2 == 0) = false)
    (himp : om.importName (evalCtx P om n) { s.regs.frame with instrPtr := s.regs.next } nm fromlist level s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst himp
  subst hst
  show stk 2 1 _ _ = _
  refine (stk_ok (outs := [res])
    (r := { (beginInstr .IMPORT_NAME { regs := regs, stack := fromlist :: level :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getName, getCode, getFrame, hc, hname, heager, liftM, monadLift, MonadLift.monadLift,
      RM.lift, bind, EStateM.bind, pure, EStateM.pure, himp]
  · simp [beginInstr, show instrSize .IMPORT_NAME = 1 from by decide]

theorem runLoop_IMPORT_FROM_eager_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (from_ res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .IMPORT_FROM, arg := arg })
    (hst : s.stack = from_ :: rest)
    (hname : c.names[arg]? = some nm)
    (hnotlazy : (om.isLazyImport from_ : RM Bool) s.regs.rt = .ok false s.regs.rt)
    (himp : om.importFrom (evalCtx P om n) from_ nm s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: from_ :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hnotlazy himp
  subst hst
  show stkK 1 2 _ _ = _
  refine (stkK_ok (outs := [from_, res])
    (r := { (beginInstr .IMPORT_FROM { regs := regs, stack := from_ :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getName, getCode, hc, hname, hnotlazy, liftM, monadLift, MonadLift.monadLift,
      RM.lift, bind, EStateM.bind, pure, EStateM.pure, himp]
  · simp [beginInstr, show instrSize .IMPORT_FROM = 1 from by decide]

theorem runLoop_LOAD_SPECIAL_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (owner m self : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_SPECIAL, arg := arg })
    (hst : s.stack = owner :: rest)
    (hsp : om.lookupSpecial (evalCtx P om n) owner (specialName arg) s.regs.rt = .ok (some (m, self)) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := self :: m :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hsp
  subst hst
  show stkK 1 2 _ _ = _
  refine (stkK_ok (outs := [m, self])
    (r := { (beginInstr .LOAD_SPECIAL { regs := regs, stack := owner :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hsp]
  · simp [beginInstr, show instrSize .LOAD_SPECIAL = 1 from by decide]

theorem runLoop_CALL_FUNCTION_EX_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (func selfOrNull callargs kwargs res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL_FUNCTION_EX, arg := arg })
    (hst : s.stack = kwargs :: callargs :: selfOrNull :: func :: rest)
    (htup : (isExactTuple callargs : RM Bool) s.regs.rt = .ok true s.regs.rt)
    (hnotFn : (isFunction func : RM Bool) s.regs.rt = .ok false s.regs.rt)
    (hcall : om.callDict (evalCtx P om n) func callargs kwargs s.regs.rt = .ok res rt')
    (hpend : rt'.pendingExc = .null) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst htup hnotFn hcall
  subst hst
  let e := stepEnv P om n { op := .CALL_FUNCTION_EX, arg := arg } regs.next
  let s0 := beginInstr .CALL_FUNCTION_EX { regs := regs, stack := kwargs :: callargs :: selfOrNull :: func :: rest }
  have h1 : _MAKE_CALLARGS_A_TUPLE e s0 = .ok () s0 := by
    show stkK 4 4 _ s0 = _
    refine (stkK_ok (outs := [func, selfOrNull, callargs, kwargs]) (r := s0.regs)
      (by simp [s0, beginInstr]) ?_ rfl).trans (by simp [s0, beginInstr])
    have htup' : isExactTuple callargs regs.rt = .ok true regs.rt := htup
    simp [s0, beginInstr, BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, htup']
  have h2 : _DO_CALL_FUNCTION_EX e s0 =
      .ok () { regs := { s0.regs with rt := rt' }, stack := res :: rest } := by
    have hpeek : peekN 4 s0 = .ok [func, selfOrNull, callargs, kwargs] s0 := by
      simp [peekN, s0, beginInstr]
    have hnotFn' : (isFunction func : RM Bool) s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL_FUNCTION_EX, hpeek, bind, EStateM.bind, pure, EStateM.pure,
      BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift, hnotFn']
    change stk 4 1 _ s0 = _
    refine (stk_ok (outs := [res]) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr]) ?_ rfl).trans (by simp [s0, beginInstr])
    have hcall' : om.callDict (evalCtx P om n) func callargs kwargs s0.regs.rt = .ok res rt' := hcall
    simp [e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind,
      pure, EStateM.pure, hcall']
  have h3 : _CHECK_PERIODIC_AT_END e { regs := { s0.regs with rt := rt' }, stack := res :: rest } =
      .ok () { regs := { s0.regs with rt := rt' }, stack := res :: rest } := by
    simp [_CHECK_PERIODIC_AT_END, BM.lift, checkPeriodicsAtEnd, hpend]
  simp only [execOp, CALL_FUNCTION_EX, bind, EStateM.bind]
  change ((_MAKE_CALLARGS_A_TUPLE e >>= fun _ => _DO_CALL_FUNCTION_EX e >>= fun _ => _CHECK_PERIODIC_AT_END e) s0) = _
  simp only [bind, EStateM.bind, h1, h2, h3]
  simp [s0, beginInstr, show instrSize .CALL_FUNCTION_EX = 2 from by decide]

theorem runLoop_LOAD_SUPER_ATTR_attr_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (gs cls slf sup attr : Val) (rest : List Val) (rt1 rt2 : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_SUPER_ATTR, arg := arg })
    (hst : s.stack = slf :: cls :: gs :: rest)
    (hname : c.names[arg >>> 2]? = some nm)
    (hbit : (arg &&& 1) = 0)
    (hsup : om.call (evalCtx P om n) gs (if (arg &&& 2 != 0) || (gs == .cls "super") then [cls, slf] else []) [] s.regs.rt = .ok sup rt1)
    (hattr : om.getAttr (evalCtx P om n) sup nm rt1 = .ok attr rt2) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt2, frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 }
          stack := attr :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hsup hattr
  subst hst
  let e := stepEnv P om n { op := .LOAD_SUPER_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_SUPER_ATTR { regs := regs, stack := slf :: cls :: gs :: rest }
  have h1 : _LOAD_SUPER_ATTR e s0 =
      .ok () { regs := { s0.regs with rt := rt2 }, stack := attr :: rest } := by
    show stk 3 1 _ s0 = _
    refine (stk_ok (outs := [attr]) (r := { s0.regs with rt := rt2 })
      (by simp [s0, beginInstr]) ?_ rfl).trans (by simp [s0, beginInstr])
    have hsup' : om.call (evalCtx P om n) gs (if (arg &&& 2 != 0) || (gs == .cls "super") then [cls, slf] else []) [] regs.rt = .ok sup rt1 := hsup
    simp only [Bool.or_eq_true, bne_iff_ne, ne_eq, beq_iff_eq] at hsup'
    simp [e, s0, beginInstr, getName, getCode, hc, hname, hsup', hattr,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure]
  have h2 : _PUSH_NULL_CONDITIONAL e { regs := { s0.regs with rt := rt2 }, stack := attr :: rest } =
      .ok () { regs := { s0.regs with rt := rt2 }, stack := attr :: rest } := by
    show stk 0 (arg &&& 1) _ _ = _
    rw [hbit]
    refine (stk_ok (outs := []) (r := { s0.regs with rt := rt2 })
      (by simp) (by simp [pure, EStateM.pure]) rfl).trans (by simp)
  simp only [execOp, LOAD_SUPER_ATTR, _SPECIALIZE_LOAD_SUPER_ATTR, bind, EStateM.bind, pure, EStateM.pure]
  change ((_LOAD_SUPER_ATTR e >>= fun _ => _PUSH_NULL_CONDITIONAL e) s0) = _
  simp only [bind, EStateM.bind, h1, h2]
  simp [s0, beginInstr, show instrSize .LOAD_SUPER_ATTR = 2 from by decide]

theorem runLoop_LOAD_SUPER_ATTR_method_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (gs cls slf sup attr : Val) (rest : List Val) (rt1 rt2 : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_SUPER_ATTR, arg := arg })
    (hst : s.stack = slf :: cls :: gs :: rest)
    (hname : c.names[arg >>> 2]? = some nm)
    (hbit : (arg &&& 1) = 1)
    (hsup : om.call (evalCtx P om n) gs (if (arg &&& 2 != 0) || (gs == .cls "super") then [cls, slf] else []) [] s.regs.rt = .ok sup rt1)
    (hattr : om.getAttr (evalCtx P om n) sup nm rt1 = .ok attr rt2) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt2, frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 }
          stack := .null :: attr :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hsup hattr
  subst hst
  let e := stepEnv P om n { op := .LOAD_SUPER_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_SUPER_ATTR { regs := regs, stack := slf :: cls :: gs :: rest }
  have h1 : _LOAD_SUPER_ATTR e s0 =
      .ok () { regs := { s0.regs with rt := rt2 }, stack := attr :: rest } := by
    show stk 3 1 _ s0 = _
    refine (stk_ok (outs := [attr]) (r := { s0.regs with rt := rt2 })
      (by simp [s0, beginInstr]) ?_ rfl).trans (by simp [s0, beginInstr])
    have hsup' : om.call (evalCtx P om n) gs (if (arg &&& 2 != 0) || (gs == .cls "super") then [cls, slf] else []) [] regs.rt = .ok sup rt1 := hsup
    simp only [Bool.or_eq_true, bne_iff_ne, ne_eq, beq_iff_eq] at hsup'
    simp [e, s0, beginInstr, getName, getCode, hc, hname, hsup', hattr,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure]
  have h2 : _PUSH_NULL_CONDITIONAL e { regs := { s0.regs with rt := rt2 }, stack := attr :: rest } =
      .ok () { regs := { s0.regs with rt := rt2 }, stack := .null :: attr :: rest } := by
    show stk 0 (arg &&& 1) _ _ = _
    rw [hbit]
    refine (stk_ok (outs := [.null]) (r := { s0.regs with rt := rt2 })
      (by simp) (by simp [pure, EStateM.pure]) rfl).trans (by simp)
  simp only [execOp, LOAD_SUPER_ATTR, _SPECIALIZE_LOAD_SUPER_ATTR, bind, EStateM.bind, pure, EStateM.pure]
  change ((_LOAD_SUPER_ATTR e >>= fun _ => _PUSH_NULL_CONDITIONAL e) s0) = _
  simp only [bind, EStateM.bind, h1, h2]
  simp [s0, beginInstr, show instrSize .LOAD_SUPER_ATTR = 2 from by decide]

/-! ## Phase 2: Loops, Iterators & Generators (`GET_ITER`, `FOR_ITER`, `END_FOR`, `POP_ITER`, `JUMP_BACKWARD`, `YIELD_VALUE`) -/

theorem runLoop_GET_ITER_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (o iter idx : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .GET_ITER, arg := arg })
    (hst : s.stack = o :: rest)
    (hget : (getIterStack (stepEnv P om n { op := .GET_ITER, arg := arg } s.regs.next) c o : RM (List Val)) s.regs.rt =
      .ok [iter, idx] rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 }
          stack := idx :: iter :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hget
  subst hst
  show (do _SPECIALIZE_GET_ITER; _GET_ITER _) _ = _
  simp only [_SPECIALIZE_GET_ITER, bind, EStateM.bind, pure, EStateM.pure]
  show stk 1 2 _ _ = _
  refine (stk_ok (outs := [iter, idx])
    (r := { (beginInstr .GET_ITER { regs := regs, stack := o :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getCode, hc, liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure, hget]
  · simp [beginInstr, show instrSize .GET_ITER = 2 from by decide]

theorem runLoop_END_FOR (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .END_FOR, arg := arg })
    (hst : s.stack = v :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk 1 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := (beginInstr .END_FOR { regs := regs, stack := v :: rest }).regs)
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .END_FOR = 1 from by decide]

theorem runLoop_POP_ITER (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (a b : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .POP_ITER, arg := arg })
    (hst : s.stack = a :: b :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk 2 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := (beginInstr .POP_ITER { regs := regs, stack := a :: b :: rest }).regs)
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .POP_ITER = 1 from by decide]

theorem runLoop_FOR_ITER_next (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (idx iter v idx' : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .FOR_ITER, arg := arg })
    (hst : s.stack = idx :: iter :: rest)
    (hnext : (virtualNext (stepEnv P om n { op := .FOR_ITER, arg := arg } s.regs.next) iter idx : RM (Option (Val × Val))) s.regs.rt =
      .ok (some (v, idx')) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 }
          stack := v :: idx' :: iter :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hnext
  subst hst
  show (do _SPECIALIZE_FOR_ITER; _FOR_ITER _) _ = _
  simp [_SPECIALIZE_FOR_ITER, _FOR_ITER, peekN, popN, pushAll, beginInstr,
    show instrSize .FOR_ITER = 2 from by decide,
    BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift,
    bind, EStateM.bind, pure, EStateM.pure, get, MonadState.get, getThe, MonadStateOf.get,
    set, MonadStateOf.set, EStateM.get, EStateM.set, hnext]

theorem runLoop_FOR_ITER_done (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (idx iter : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .FOR_ITER, arg := arg })
    (hst : s.stack = idx :: iter :: rest)
    (hdone : (virtualNext (stepEnv P om n { op := .FOR_ITER, arg := arg } s.regs.next) iter idx : RM (Option (Val × Val))) s.regs.rt =
      .ok none rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 + (arg + 1) }
          stack := idx :: iter :: rest } := by
  refine runLoop_step_dispatch P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hdone
  subst hst
  show (do _SPECIALIZE_FOR_ITER; _FOR_ITER _) _ = _
  simp [_SPECIALIZE_FOR_ITER, _FOR_ITER, peekN, jumpBy, beginInstr,
    show instrSize .FOR_ITER = 2 from by decide,
    BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift,
    bind, EStateM.bind, pure, EStateM.pure, throw, throwThe, MonadExcept.throw, MonadExceptOf.throw, EStateM.throw,
    hdone]
  omega

theorem runLoop_JUMP_BACKWARD (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .JUMP_BACKWARD, arg := arg })
    (hpend : s.regs.rt.pendingExc = .null) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 2 - arg }
          stack := s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hpend
  show (do _SPECIALIZE_JUMP_BACKWARD; _CHECK_PERIODIC; JUMP_BACKWARD_NO_INTERRUPT _) _ = _
  simp [_SPECIALIZE_JUMP_BACKWARD, _CHECK_PERIODIC, checkPeriodics, JUMP_BACKWARD_NO_INTERRUPT,
    jumpBy, beginInstr, show instrSize .JUMP_BACKWARD = 2 from by decide,
    BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift,
    bind, EStateM.bind, pure, EStateM.pure, hpend]
  congr 2; omega

/-- Reusable loop-invariant induction principle for `runLoop`:
if `Inv k s` implies either exit (`k = 0`) or a `stepFuel`-step body transition to `Inv k s'`,
then `Inv k s` reaches the exit state in `k * stepFuel` steps. -/
theorem runLoop_for_inv (P : Program) (om : ObjModel) (stepFuel : Nat)
    (Inv : Nat → St → Prop) (Exit : St → EStateM.Result Err Rt Val)
    (hBase : ∀ fuel s, Inv 0 s → runLoop P om fuel s = Exit s)
    (hStep : ∀ k fuel s, Inv (k + 1) s →
      ∃ s', Inv k s' ∧ runLoop P om (fuel + stepFuel) s = runLoop P om fuel s' ∧ Exit s' = Exit s) :
    ∀ k fuel s, Inv k s → runLoop P om (fuel + k * stepFuel) s = Exit s := by
  intro k
  induction k with
  | zero =>
    intro fuel s h0
    simpa using hBase fuel s h0
  | succ k ih =>
    intro fuel s hsucc
    obtain ⟨s', hInv', hEq, hExit⟩ := hStep k (fuel + k * stepFuel) s hsucc
    have hmul : fuel + (k + 1) * stepFuel = (fuel + k * stepFuel) + stepFuel := by
      rw [Nat.add_mul, Nat.one_mul, Nat.add_assoc]
    rw [hmul, hEq, ih fuel s' hInv', hExit]

/-- Generator suspension WP rule (`YIELD_VALUE`): suspends the current generator frame into heap
address `gaddr`, restores the caller frame at `ip = 2`, and pushes `retval`. -/
theorem runLoop_YIELD_VALUE (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (retval : Val) (rest : List Val) (gaddr : Addr) (g : GenObj)
    (caller : Frame) (prevRest : List Frame) (ev : Val) (excRest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .YIELD_VALUE, arg := arg })
    (hst : s.stack = retval :: rest)
    (hown : s.regs.frame.owner = .generator gaddr)
    (hgen : s.regs.rt.heap[gaddr]? = some (.gen g))
    (hexc : s.regs.rt.excInfo = ev :: excRest)
    (hprev : s.regs.prev = caller :: prevRest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := {
            rt := { s.regs.rt with
              heap := s.regs.rt.heap.setIfInBounds gaddr
                (.gen { g with frameState := 1 + (arg : Int), excValue := ev,
                               frame := { s.regs.frame with instrPtr := s.regs.next + 1, stack := rest } })
              excInfo := excRest
              pyRecursionRemaining := s.regs.rt.pyRecursionRemaining + 1 }
            frame := caller
            prev := prevRest
            next := caller.instrPtr + 2 }
          stack := retval :: caller.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨⟨rt0, ⟨f0, f1, f2, f3, f4, f5, f6, f7, f8, f9⟩, prev0, next0⟩, stk0⟩
  simp only [] at hst hown hgen hexc hprev
  subst hst hprev hown
  show YIELD_VALUE _ _ = _
  simp [YIELD_VALUE, popN, beginInstr, frameGen, getFrame, getGen, getObj, popExcState,
    setObj, leaveRecursivePy, popToPrevious, loadIp, pushAll, BM.lift, RM.lift, liftM, monadLift,
    MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, get, MonadState.get, getThe,
    MonadStateOf.get, EStateM.get, set, MonadStateOf.set, EStateM.set,
    hgen, hexc, show instrSize .YIELD_VALUE = 1 from by decide]

/-! ## f-string & slice WP rules (`CONVERT_VALUE`, `FORMAT_SIMPLE`, `BUILD_STRING`, `BINARY_SLICE`) -/

theorem runLoop_CONVERT_VALUE_str_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (v res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONVERT_VALUE, arg := 1 })
    (hst : s.stack = v :: rest)
    (hconv : om.str (evalCtx P om n) v s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hconv
  subst hst
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [res])
    (r := { (beginInstr .CONVERT_VALUE { regs := regs, stack := v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hconv]
  · simp [beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide]

theorem runLoop_CONVERT_VALUE_repr_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (v res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONVERT_VALUE, arg := 2 })
    (hst : s.stack = v :: rest)
    (hconv : om.repr (evalCtx P om n) v s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hconv
  subst hst
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [res])
    (r := { (beginInstr .CONVERT_VALUE { regs := regs, stack := v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hconv]
  · simp [beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide]

theorem runLoop_CONVERT_VALUE_ascii_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (v res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONVERT_VALUE, arg := 3 })
    (hst : s.stack = v :: rest)
    (hconv : om.ascii (evalCtx P om n) v s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hconv
  subst hst
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [res])
    (r := { (beginInstr .CONVERT_VALUE { regs := regs, stack := v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hconv]
  · simp [beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide]

theorem runLoop_FORMAT_SIMPLE_str (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (sv : String) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .FORMAT_SIMPLE, arg := arg })
    (hst : s.stack = .str sv :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .str sv :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [.str sv])
    (r := (beginInstr .FORMAT_SIMPLE { regs := regs, stack := .str sv :: rest }).regs)
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .FORMAT_SIMPLE = 1 from by decide]

theorem runLoop_FORMAT_SIMPLE_other_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .FORMAT_SIMPLE, arg := arg })
    (hst : s.stack = v :: rest)
    (hns : ∀ sv, v ≠ .str sv)
    (hfmt : om.format (evalCtx P om n) v .null s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hfmt
  subst hst
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [res])
    (r := { (beginInstr .FORMAT_SIMPLE { regs := regs, stack := v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · cases v with
    | str sv => exact absurd rfl (hns sv)
    | _ =>
      simp [beginInstr, RM.lift, liftM, monadLift, MonadLift.monadLift,
        bind, EStateM.bind, pure, EStateM.pure, hfmt]
  · simp [beginInstr, show instrSize .FORMAT_SIMPLE = 1 from by decide]

theorem runLoop_BUILD_STRING (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_STRING, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .str (String.join (vs.map fun | .str sv => sv | _ => "")) :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst
  subst hst
  show stk arg 1 _ _ = _
  have htake : (vs.reverse ++ rest).take arg = vs.reverse := by
    rw [List.take_append_of_le_length (by simp [hlen])]
    exact List.take_of_length_le (by simp [hlen])
  have hdrop : (vs.reverse ++ rest).drop arg = rest := by
    rw [List.drop_append_of_le_length (by simp [hlen])]
    simp [hlen]
  refine (stk_ok (outs := [.str (String.join (vs.map fun | .str sv => sv | _ => ""))])
    (r := (beginInstr .BUILD_STRING { regs := regs, stack := vs.reverse ++ rest }).regs)
    (by simp [beginInstr, hlen]) ?_ rfl).trans ?_
  · simp [beginInstr, htake, pure, EStateM.pure]; rfl
  · simp [beginInstr, hdrop, show instrSize .BUILD_STRING = 1 from by decide]

theorem runLoop_BINARY_SLICE_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (cont startV stopV res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BINARY_SLICE, arg := arg })
    (hst : s.stack = stopV :: startV :: cont :: rest)
    (hget : om.getItem (evalCtx P om n) cont (.ref s.regs.rt.heap.size)
      { s.regs.rt with heap := s.regs.rt.heap.push (.slice startV stopV .none) } = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hget
  subst hst
  show (do _SPECIALIZE_BINARY_SLICE; _BINARY_SLICE _) _ = _
  simp only [_SPECIALIZE_BINARY_SLICE, bind, EStateM.bind, pure, EStateM.pure]
  show stk 3 1 _ _ = _
  refine (stk_ok (outs := [res])
    (r := { (beginInstr .BINARY_SLICE { regs := regs, stack := stopV :: startV :: cont :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, buildSlice2, alloc, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hget]
  · simp [beginInstr, show instrSize .BINARY_SLICE = 1 from by decide]

/-! ## Additional Phase 2 WP rules (`JUMP_BACKWARD_NO_INTERRUPT`, `LOAD_FAST_CHECK`,
`LOAD_FAST_AND_CLEAR`, `STORE_FAST_LOAD_FAST`, `DELETE_FAST`, `DELETE_SUBSCR`, `FORMAT_WITH_SPEC`) -/

theorem runLoop_JUMP_BACKWARD_NO_INTERRUPT (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (arg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := arg }) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 - arg }
          stack := s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  show JUMP_BACKWARD_NO_INTERRUPT _ _ = _
  simp [JUMP_BACKWARD_NO_INTERRUPT, jumpBy, beginInstr,
    show instrSize .JUMP_BACKWARD_NO_INTERRUPT = 1 from by decide,
    BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift,
    bind, EStateM.bind, pure, EStateM.pure]
  congr 2; omega

theorem runLoop_LOAD_FAST_CHECK (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_CHECK, arg := arg })
    (hloc : s.regs.frame.fast[arg]? = some v) (hnn : (v == .null) = false) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := v :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hloc
  show stk 0 1 _ _ = _
  refine (stk_ok (outs := [v])
    (r := (beginInstr .LOAD_FAST_CHECK { regs := regs, stack := stk0 }).regs)
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getLocal, hloc, hnn, bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .LOAD_FAST_CHECK = 1 from by decide]

theorem runLoop_LOAD_FAST_AND_CLEAR (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_FAST_AND_CLEAR, arg := arg })
    (hloc : s.regs.frame.fast[arg]? = some v) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with
                                             instrPtr := s.regs.next,
                                             fast := s.regs.frame.fast.setIfInBounds arg .null },
                                next := s.regs.next + 1 }
          stack := v :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hloc
  show stk 0 1 _ _ = _
  refine (stk_ok (outs := [v])
    (r := { (beginInstr .LOAD_FAST_AND_CLEAR { regs := regs, stack := stk0 }).regs with
              frame := { (beginInstr .LOAD_FAST_AND_CLEAR { regs := regs, stack := stk0 }).regs.frame with
                           fast := regs.frame.fast.setIfInBounds arg .null } })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getLocal, setLocal, hloc, bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .LOAD_FAST_AND_CLEAR = 1 from by decide]

theorem runLoop_STORE_FAST_LOAD_FAST (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v w : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_FAST_LOAD_FAST, arg := arg })
    (hst : s.stack = v :: rest)
    (hloc : (s.regs.frame.fast.setIfInBounds (arg >>> 4) v)[arg &&& 15]? = some w) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with
                                             instrPtr := s.regs.next,
                                             fast := s.regs.frame.fast.setIfInBounds (arg >>> 4) v },
                                next := s.regs.next + 1 }
          stack := w :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hloc
  subst hst
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [w])
    (r := { (beginInstr .STORE_FAST_LOAD_FAST { regs := regs, stack := v :: rest }).regs with
              frame := { (beginInstr .STORE_FAST_LOAD_FAST { regs := regs, stack := v :: rest }).regs.frame with
                           fast := regs.frame.fast.setIfInBounds (arg >>> 4) v } })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, setLocal, getLocal, hloc, bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .STORE_FAST_LOAD_FAST = 1 from by decide]

theorem runLoop_DELETE_FAST (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .DELETE_FAST, arg := arg })
    (hloc : s.regs.frame.fast[arg]? = some v) (hnn : (v == .null) = false) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with
                                             instrPtr := s.regs.next,
                                             fast := s.regs.frame.fast.setIfInBounds arg .null },
                                next := s.regs.next + 1 }
          stack := s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hloc
  show stk 0 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .DELETE_FAST { regs := regs, stack := stk0 }).regs with
              frame := { (beginInstr .DELETE_FAST { regs := regs, stack := stk0 }).regs.frame with
                           fast := regs.frame.fast.setIfInBounds arg .null } })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getLocal, setLocal, hloc, hnn, bind, EStateM.bind, pure, EStateM.pure]
  · simp [beginInstr, show instrSize .DELETE_FAST = 1 from by decide]

theorem runLoop_DELETE_SUBSCR_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (cont sub : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .DELETE_SUBSCR, arg := arg })
    (hst : s.stack = sub :: cont :: rest)
    (hdel : om.delItem (evalCtx P om n) cont sub s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hdel
  subst hst
  show stk 2 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .DELETE_SUBSCR { regs := regs, stack := sub :: cont :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hdel]
  · simp [beginInstr, show instrSize .DELETE_SUBSCR = 1 from by decide]

theorem runLoop_FORMAT_WITH_SPEC_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v fmtSpec res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .FORMAT_WITH_SPEC, arg := arg })
    (hst : s.stack = fmtSpec :: v :: rest)
    (hfmt : om.format (evalCtx P om n) v fmtSpec s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hfmt
  subst hst
  show stk 2 1 _ _ = _
  refine (stk_ok (outs := [res])
    (r := { (beginInstr .FORMAT_WITH_SPEC { regs := regs, stack := fmtSpec :: v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hfmt]
  · simp [beginInstr, show instrSize .FORMAT_WITH_SPEC = 1 from by decide]

/-! ## Batch A & B: Additional `_err_caught`, `_err_uncaught_top`, `tracebackHere_congr`, and `MAKE_CELL` -/

theorem tracebackHere_congr {P : Program} {f1 f2 : Frame} {ev : Val} {rt : Rt}
    (hown : f1.owner = f2.owner) (hcode : f1.code = f2.code) (hptr : f1.instrPtr = f2.instrPtr) :
    tracebackHere P f1 ev rt = tracebackHere P f2 ev rt := by
  have hfi : frameIncomplete P f1 = frameIncomplete P f2 := by
    simp only [frameIncomplete, hown, hcode, hptr]
  simp only [tracebackHere, hfi, hcode, hptr]

theorem runLoop_STORE_ATTR_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (owner val ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_ATTR, arg := arg })
    (hst : s.stack = owner :: val :: rest)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 4) = some (handler, level, lasti))
    (hname : c.names[arg]? = some nm)
    (hset : om.setAttr (evalCtx P om n) owner nm val s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hset
  subst hst
  let e := stepEnv P om n { op := .STORE_ATTR, arg := arg } regs.next
  let s0 := beginInstr .STORE_ATTR { regs := regs, stack := owner :: val :: rest }
  have hex : execOp e .STORE_ATTR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, STORE_ATTR, _SPECIALIZE_STORE_ATTR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 2 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 2).reverse = [val, owner] from rfl]
    simp [s0, beginInstr, getName, getCode, getFrame, hc, hname, e,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hset]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .STORE_ATTR = 5 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .STORE_ATTR = 5 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := owner :: val :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .STORE_ATTR, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_STORE_ATTR_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (owner val ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_ATTR, arg := arg })
    (hst : s.stack = owner :: val :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 4) = none)
    (hname : c.names[arg]? = some nm)
    (hset : om.setAttr (evalCtx P om n) owner nm val s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hset
  subst hst
  let e := stepEnv P om n { op := .STORE_ATTR, arg := arg } regs.next
  let s0 := beginInstr .STORE_ATTR { regs := regs, stack := owner :: val :: rest }
  have hex : execOp e .STORE_ATTR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, STORE_ATTR, _SPECIALIZE_STORE_ATTR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 2 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 2).reverse = [val, owner] from rfl]
    simp [s0, beginInstr, getName, getCode, getFrame, hc, hname, e,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hset]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .STORE_ATTR = 5 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := owner :: val :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .STORE_ATTR, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_STORE_SUBSCR_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (sub cont val ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_SUBSCR, arg := arg })
    (hst : s.stack = sub :: cont :: val :: rest)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 1) = some (handler, level, lasti))
    (hset : om.setItem (evalCtx P om n) cont sub val s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hset
  subst hst
  let e := stepEnv P om n { op := .STORE_SUBSCR, arg := arg } regs.next
  let s0 := beginInstr .STORE_SUBSCR { regs := regs, stack := sub :: cont :: val :: rest }
  have hex : execOp e .STORE_SUBSCR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, STORE_SUBSCR, _SPECIALIZE_STORE_SUBSCR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 3 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 3).reverse = [val, cont, sub] from rfl]
    simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hset]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .STORE_SUBSCR = 2 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .STORE_SUBSCR = 2 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := sub :: cont :: val :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .STORE_SUBSCR, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_STORE_SUBSCR_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (sub cont val ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_SUBSCR, arg := arg })
    (hst : s.stack = sub :: cont :: val :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 1) = none)
    (hset : om.setItem (evalCtx P om n) cont sub val s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hset
  subst hst
  let e := stepEnv P om n { op := .STORE_SUBSCR, arg := arg } regs.next
  let s0 := beginInstr .STORE_SUBSCR { regs := regs, stack := sub :: cont :: val :: rest }
  have hex : execOp e .STORE_SUBSCR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, STORE_SUBSCR, _SPECIALIZE_STORE_SUBSCR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 3 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 3).reverse = [val, cont, sub] from rfl]
    simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hset]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .STORE_SUBSCR = 2 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := sub :: cont :: val :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .STORE_SUBSCR, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_STORE_GLOBAL_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (val ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_GLOBAL, arg := arg })
    (hst : s.stack = val :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hname : c.names[arg]? = some nm)
    (hset : (dictSetStr s.regs.frame.globals nm val : RM Unit) s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hset
  subst hst
  let e := stepEnv P om n { op := .STORE_GLOBAL, arg := arg } regs.next
  let s0 := beginInstr .STORE_GLOBAL { regs := regs, stack := val :: rest }
  have hex : execOp e .STORE_GLOBAL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, STORE_GLOBAL, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [val] from rfl]
    simp [s0, beginInstr, getName, getCode, getFrame, hc, hname, e,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hset]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .STORE_GLOBAL = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .STORE_GLOBAL = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := val :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .STORE_GLOBAL, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_STORE_GLOBAL_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (val ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_GLOBAL, arg := arg })
    (hst : s.stack = val :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hname : c.names[arg]? = some nm)
    (hset : (dictSetStr s.regs.frame.globals nm val : RM Unit) s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hset
  subst hst
  let e := stepEnv P om n { op := .STORE_GLOBAL, arg := arg } regs.next
  let s0 := beginInstr .STORE_GLOBAL { regs := regs, stack := val :: rest }
  have hex : execOp e .STORE_GLOBAL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, STORE_GLOBAL, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [val] from rfl]
    simp [s0, beginInstr, getName, getCode, getFrame, hc, hname, e,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hset]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .STORE_GLOBAL = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := val :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .STORE_GLOBAL, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_LOAD_ATTR_method_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (owner ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_ATTR, arg := arg })
    (hst : s.stack = owner :: rest) (hbit : arg &&& 1 = 1)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 9) = none)
    (hname : c.names[arg >>> 1]? = some name)
    (hmeth : om.getMethod (evalCtx P om n) owner name s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hmeth
  subst hst
  let e := stepEnv P om n { op := .LOAD_ATTR, arg := arg } regs.next
  let s0 := beginInstr .LOAD_ATTR { regs := regs, stack := owner :: rest }
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hne1 : (e.oparg &&& 1 != 0) = true := by simp [e, hbit]
  have hmeth' : e.om.getMethod e.ctx owner name s0.regs.rt = .error (.exc ev) rt' := hmeth
  have hex : execOp e .LOAD_ATTR s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, LOAD_ATTR, _SPECIALIZE_LOAD_ATTR, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 (1 + (e.oparg &&& 1)) _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [owner] from rfl]
    simp only [bind, EStateM.bind, hname', hne1, ↓reduceIte, hmeth',
      liftM, monadLift, MonadLift.monadLift, RM.lift]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .LOAD_ATTR = 10 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := owner :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .LOAD_ATTR, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_LOAD_GLOBAL_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (name : String) (ev : Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_GLOBAL, arg := arg })
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 4) = none)
    (hname : c.names[arg >>> 1]? = some name)
    (hglob : loadGlobal (stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next) name
      (beginInstr .LOAD_GLOBAL s).regs = .error (.exc ev) { (beginInstr .LOAD_GLOBAL s).regs with rt := rt' }) :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  let e := stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next
  let s0 := beginInstr .LOAD_GLOBAL s
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, beginInstr, e] using hc
  have hname' : getName e (e.oparg >>> 1) s0.regs = .ok name s0.regs := by
    simp [getName, getCode_ok hc', hname, bind, EStateM.bind, pure, EStateM.pure, e]
  have hglob' : loadGlobal e name s0.regs = .error (.exc ev) { s0.regs with rt := rt' } := hglob
  have hg1 : _LOAD_GLOBAL e s0 = .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := s0.stack } := by
    show stk 0 1 _ s0 = _
    exact stk_err (by simp [s0, beginInstr]) (by simp [bind, EStateM.bind, hname', hglob'])
  have hex : execOp e .LOAD_GLOBAL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := s0.stack } := by
    simp only [execOp, LOAD_GLOBAL, _SPECIALIZE_LOAD_GLOBAL, bind, EStateM.bind, pure, EStateM.pure]
    change ((_LOAD_GLOBAL e >>= fun _ => _PUSH_NULL_CONDITIONAL e) s0) = _
    simp [bind, EStateM.bind, hg1]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .LOAD_GLOBAL = 5 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n s
    { regs := { s0.regs with rt := rt' }, stack := s0.stack }
    c { op := .LOAD_GLOBAL, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_BINARY_OP_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BINARY_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 5) = none)
    (hbin : om.binaryOp (evalCtx P om n) arg l r s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hbin
  subst hst
  let e := stepEnv P om n { op := .BINARY_OP, arg := arg } regs.next
  let s0 := beginInstr .BINARY_OP { regs := regs, stack := r :: l :: rest }
  have hex : execOp e .BINARY_OP s0 = .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := r :: l :: rest } := by
    simp only [execOp, BINARY_OP, _SPECIALIZE_BINARY_OP, _BINARY_OP, bind, EStateM.bind, pure, EStateM.pure]
    show stkK 2 1 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, e, hbin]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .BINARY_OP = 6 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := r :: l :: rest }
    { regs := { s0.regs with rt := rt' }, stack := r :: l :: rest }
    c { op := .BINARY_OP, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_COMPARE_OP_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .COMPARE_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 1) = none)
    (hcmp : evalCompareOp om (evalCtx P om n) arg l r s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hcmp
  subst hst
  let e := stepEnv P om n { op := .COMPARE_OP, arg := arg } regs.next
  let s0 := beginInstr .COMPARE_OP { regs := regs, stack := r :: l :: rest }
  have hex : execOp e .COMPARE_OP s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, COMPARE_OP, _SPECIALIZE_COMPARE_OP, _COMPARE_OP]
    rw [st_pure_bind_app]
    show stk 2 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 2).reverse = [l, r] from rfl]
    dsimp only [e]
    have hcmp' : evalCompareOp om (evalCtx P om n) arg l r s0.regs.rt = .error (.exc ev) rt' := hcmp
    rw [rm_lift_compareOp, hcmp']
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .COMPARE_OP = 2 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := r :: l :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .COMPARE_OP, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_TO_BOOL_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .TO_BOOL, arg := arg })
    (hst : s.stack = v :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 3) = none)
    (htb : om.isTrue (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown htb
  subst hst
  let e := stepEnv P om n { op := .TO_BOOL, arg := arg } regs.next
  let s0 := beginInstr .TO_BOOL { regs := regs, stack := v :: rest }
  have htb' : e.om.isTrue e.ctx v s0.regs.rt = .error (.exc ev) rt' := htb
  have hex : execOp e .TO_BOOL s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, TO_BOOL, _SPECIALIZE_TO_BOOL, _TO_BOOL, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    simp [EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, htb']
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .TO_BOOL = 4 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .TO_BOOL, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_UNARY_NEGATIVE_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .UNARY_NEGATIVE, arg := arg })
    (hst : s.stack = v :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hneg : om.negative (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hneg
  subst hst
  let e := stepEnv P om n { op := .UNARY_NEGATIVE, arg := arg } regs.next
  let s0 := beginInstr .UNARY_NEGATIVE { regs := regs, stack := v :: rest }
  have hex : execOp e .UNARY_NEGATIVE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := v :: rest } := by
    simp only [execOp, UNARY_NEGATIVE]
    show stkK 1 1 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, e, hneg]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .UNARY_NEGATIVE = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := v :: rest }
    c { op := .UNARY_NEGATIVE, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_RAISE_VARARGS_1_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (exc ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RAISE_VARARGS, arg := 1 })
    (hst : s.stack = exc :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hraise : doRaise om (evalCtx P om n) exc .null s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hraise
  subst hst
  let e := stepEnv P om n { op := .RAISE_VARARGS, arg := 1 } regs.next
  let s0 := beginInstr .RAISE_VARARGS { regs := regs, stack := exc :: rest }
  have hpos : (0 < e.oparg) = true := by simp [e]
  have hraise' : doRaise e.om e.ctx exc .null s0.regs.rt = .error (.exc ev) rt' := hraise
  have hex : execOp e .RAISE_VARARGS s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, RAISE_VARARGS]
    show stk 1 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [exc] from rfl]
    simp [bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hpos, hraise']
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := exc :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .RAISE_VARARGS, arg := 1 } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CALL_KW_ext_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (kwv : Val) (argsRev : List Val) (self callable ev : Val)
    (kw : List String) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL_KW, arg := arg })
    (hst : s.stack = kwv :: argsRev ++ self :: callable :: rest) (hlen : argsRev.length = arg)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 3) = none)
    (hkw : kwNames kwv s.regs.rt = .ok kw s.regs.rt)
    (hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt)
    (hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt)
    (hcall : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) kw s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hkw hnoMeth hnotFn hcall
  subst hst
  let e := stepEnv P om n { op := .CALL_KW, arg := arg } regs.next
  let s0 := beginInstr .CALL_KW { regs := regs, stack := kwv :: argsRev ++ self :: callable :: rest }
  have htake := list_take_rev_call_kw arg kwv argsRev self callable rest hlen
  have hdrop := list_drop_call_kw arg kwv argsRev self callable rest hlen
  have hmexp : _MAYBE_EXPAND_METHOD_KW e s0 = .ok () s0 :=
    maybe_expand_method_kw_noop e s0 arg kwv argsRev self callable rest rfl rfl hlen hnotFn hnoMeth
  have hdo : _DO_CALL_KW e s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    have hp : arg + 3 ≤ (kwv :: argsRev ++ self :: callable :: rest).length := by simp [hlen]
    have hpeek : peekN (arg + 3) s0 = .ok (callable :: self :: (argsRev.reverse ++ [kwv])) s0 := by
      simp only [peekN, s0, beginInstr, hp, ↓reduceIte, htake]
    have hkw' : kwNames kwv s0.regs.rt = .ok kw s0.regs.rt := hkw
    have hnotFn' : isFunction callable s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL_KW, e, hpeek, dropLast_append_one,
      List.getLastD_eq_getLast?, getLast?_append_one, Option.getD_some,
      bind, EStateM.bind, pure, BM.lift, liftM, monadLift, MonadLift.monadLift,
      RM.lift, hkw', hnotFn']
    change stk (arg + 3) 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr, hlen]) ?_).trans (by simp only [s0, beginInstr]; rw [hdrop])
    have hcall' : om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) kw s0.regs.rt = .error (.exc ev) rt' := hcall
    simp [RM.lift, EStateM.bind, hcall']
  have hex : execOp e .CALL_KW s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CALL_KW, _SPECIALIZE_CALL_KW, bind, EStateM.bind, pure, EStateM.pure]
    change ((_MAYBE_EXPAND_METHOD_KW e >>= fun _ => _DO_CALL_KW e) s0) = _
    simp only [bind, EStateM.bind, hmexp, hdo]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .CALL_KW = 4 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := kwv :: argsRev ++ self :: callable :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CALL_KW, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CONVERT_VALUE_str_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (v ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONVERT_VALUE, arg := 1 })
    (hst : s.stack = v :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hconv : om.str (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hconv
  subst hst
  let e := stepEnv P om n { op := .CONVERT_VALUE, arg := 1 } regs.next
  let s0 := beginInstr .CONVERT_VALUE { regs := regs, stack := v :: rest }
  have hex : execOp e .CONVERT_VALUE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CONVERT_VALUE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hconv]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CONVERT_VALUE, arg := 1 } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CONVERT_VALUE_str_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (v ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONVERT_VALUE, arg := 1 })
    (hst : s.stack = v :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hconv : om.str (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hconv
  subst hst
  let e := stepEnv P om n { op := .CONVERT_VALUE, arg := 1 } regs.next
  let s0 := beginInstr .CONVERT_VALUE { regs := regs, stack := v :: rest }
  have hex : execOp e .CONVERT_VALUE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CONVERT_VALUE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hconv]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CONVERT_VALUE, arg := 1 } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CONVERT_VALUE_repr_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (v ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONVERT_VALUE, arg := 2 })
    (hst : s.stack = v :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hconv : om.repr (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hconv
  subst hst
  let e := stepEnv P om n { op := .CONVERT_VALUE, arg := 2 } regs.next
  let s0 := beginInstr .CONVERT_VALUE { regs := regs, stack := v :: rest }
  have hex : execOp e .CONVERT_VALUE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CONVERT_VALUE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hconv]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CONVERT_VALUE, arg := 2 } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CONVERT_VALUE_repr_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (v ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONVERT_VALUE, arg := 2 })
    (hst : s.stack = v :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hconv : om.repr (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hconv
  subst hst
  let e := stepEnv P om n { op := .CONVERT_VALUE, arg := 2 } regs.next
  let s0 := beginInstr .CONVERT_VALUE { regs := regs, stack := v :: rest }
  have hex : execOp e .CONVERT_VALUE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CONVERT_VALUE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hconv]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CONVERT_VALUE, arg := 2 } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CONVERT_VALUE_ascii_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (v ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONVERT_VALUE, arg := 3 })
    (hst : s.stack = v :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hconv : om.ascii (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hconv
  subst hst
  let e := stepEnv P om n { op := .CONVERT_VALUE, arg := 3 } regs.next
  let s0 := beginInstr .CONVERT_VALUE { regs := regs, stack := v :: rest }
  have hex : execOp e .CONVERT_VALUE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CONVERT_VALUE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hconv]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CONVERT_VALUE, arg := 3 } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CONVERT_VALUE_ascii_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (v ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONVERT_VALUE, arg := 3 })
    (hst : s.stack = v :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hconv : om.ascii (evalCtx P om n) v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hconv
  subst hst
  let e := stepEnv P om n { op := .CONVERT_VALUE, arg := 3 } regs.next
  let s0 := beginInstr .CONVERT_VALUE { regs := regs, stack := v :: rest }
  have hex : execOp e .CONVERT_VALUE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CONVERT_VALUE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hconv]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .CONVERT_VALUE = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CONVERT_VALUE, arg := 3 } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_FORMAT_SIMPLE_other_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .FORMAT_SIMPLE, arg := arg })
    (hst : s.stack = v :: rest)
    (hns : ∀ sv, v ≠ .str sv)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hfmt : om.format (evalCtx P om n) v .null s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hfmt
  subst hst
  let e := stepEnv P om n { op := .FORMAT_SIMPLE, arg := arg } regs.next
  let s0 := beginInstr .FORMAT_SIMPLE { regs := regs, stack := v :: rest }
  have hex : execOp e .FORMAT_SIMPLE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, FORMAT_SIMPLE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    cases v with
    | str sv => exact absurd rfl (hns sv)
    | _ =>
      simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hfmt]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .FORMAT_SIMPLE = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .FORMAT_SIMPLE = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .FORMAT_SIMPLE, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_FORMAT_SIMPLE_other_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .FORMAT_SIMPLE, arg := arg })
    (hst : s.stack = v :: rest)
    (hns : ∀ sv, v ≠ .str sv)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hfmt : om.format (evalCtx P om n) v .null s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hfmt
  subst hst
  let e := stepEnv P om n { op := .FORMAT_SIMPLE, arg := arg } regs.next
  let s0 := beginInstr .FORMAT_SIMPLE { regs := regs, stack := v :: rest }
  have hex : execOp e .FORMAT_SIMPLE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, FORMAT_SIMPLE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [v] from rfl]
    cases v with
    | str sv => exact absurd rfl (hns sv)
    | _ =>
      simp [s0, beginInstr, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hfmt]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .FORMAT_SIMPLE = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .FORMAT_SIMPLE, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_IMPORT_NAME_eager_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (fromlist level_v ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .IMPORT_NAME, arg := arg })
    (hst : s.stack = fromlist :: level_v :: rest)
    (hname : c.names[arg >>> 2]? = some nm)
    (heager : (arg &&& 2 == 0) = false)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (himp : om.importName (evalCtx P om n) { s.regs.frame with instrPtr := s.regs.next } nm fromlist level_v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst himp
  subst hst
  let e := stepEnv P om n { op := .IMPORT_NAME, arg := arg } regs.next
  let s0 := beginInstr .IMPORT_NAME { regs := regs, stack := fromlist :: level_v :: rest }
  have hex : execOp e .IMPORT_NAME s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, IMPORT_NAME, bind, EStateM.bind, pure, EStateM.pure]
    show stk 2 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 2).reverse = [level_v, fromlist] from rfl]
    simp [s0, beginInstr, getName, getCode, getFrame, hc, hname, heager, e,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, himp]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .IMPORT_NAME = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .IMPORT_NAME = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := fromlist :: level_v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .IMPORT_NAME, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_IMPORT_NAME_eager_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (fromlist level_v ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .IMPORT_NAME, arg := arg })
    (hst : s.stack = fromlist :: level_v :: rest)
    (hname : c.names[arg >>> 2]? = some nm)
    (heager : (arg &&& 2 == 0) = false)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (himp : om.importName (evalCtx P om n) { s.regs.frame with instrPtr := s.regs.next } nm fromlist level_v s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown himp
  subst hst
  let e := stepEnv P om n { op := .IMPORT_NAME, arg := arg } regs.next
  let s0 := beginInstr .IMPORT_NAME { regs := regs, stack := fromlist :: level_v :: rest }
  have hex : execOp e .IMPORT_NAME s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, IMPORT_NAME, bind, EStateM.bind, pure, EStateM.pure]
    show stk 2 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 2).reverse = [level_v, fromlist] from rfl]
    simp [s0, beginInstr, getName, getCode, getFrame, hc, hname, heager, e,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, himp]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .IMPORT_NAME = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := fromlist :: level_v :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .IMPORT_NAME, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_IMPORT_FROM_eager_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (from_ ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .IMPORT_FROM, arg := arg })
    (hst : s.stack = from_ :: rest)
    (hname : c.names[arg]? = some nm)
    (hnotlazy : (om.isLazyImport from_ : RM Bool) s.regs.rt = .ok false s.regs.rt)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (himp : om.importFrom (evalCtx P om n) from_ nm s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: (from_ :: rest).drop ((from_ :: rest).length - level)
             else (from_ :: rest).drop ((from_ :: rest).length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hnotlazy himp
  subst hst
  let e := stepEnv P om n { op := .IMPORT_FROM, arg := arg } regs.next
  let s0 := beginInstr .IMPORT_FROM { regs := regs, stack := from_ :: rest }
  have hex : execOp e .IMPORT_FROM s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := from_ :: rest } := by
    simp only [execOp, IMPORT_FROM]
    show stkK 1 2 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, getName, getCode, hc, hname, hnotlazy, e,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, himp]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .IMPORT_FROM = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .IMPORT_FROM = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := from_ :: rest }
    { regs := { s0.regs with rt := rt' }, stack := from_ :: rest }
    c { op := .IMPORT_FROM, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_IMPORT_FROM_eager_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (from_ ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .IMPORT_FROM, arg := arg })
    (hst : s.stack = from_ :: rest)
    (hname : c.names[arg]? = some nm)
    (hnotlazy : (om.isLazyImport from_ : RM Bool) s.regs.rt = .ok false s.regs.rt)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (himp : om.importFrom (evalCtx P om n) from_ nm s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hnotlazy hprev hown himp
  subst hst
  let e := stepEnv P om n { op := .IMPORT_FROM, arg := arg } regs.next
  let s0 := beginInstr .IMPORT_FROM { regs := regs, stack := from_ :: rest }
  have hex : execOp e .IMPORT_FROM s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := from_ :: rest } := by
    simp only [execOp, IMPORT_FROM]
    show stkK 1 2 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, getName, getCode, hc, hname, hnotlazy, e,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, himp]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .IMPORT_FROM = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := from_ :: rest }
    { regs := { s0.regs with rt := rt' }, stack := from_ :: rest }
    c { op := .IMPORT_FROM, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_GET_ITER_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (o ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .GET_ITER, arg := arg })
    (hst : s.stack = o :: rest)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 1) = some (handler, level, lasti))
    (hget : (getIterStack (stepEnv P om n { op := .GET_ITER, arg := arg } s.regs.next) c o : RM (List Val)) s.regs.rt =
      .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: rest.drop (rest.length - level)
             else rest.drop (rest.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hget
  subst hst
  let e := stepEnv P om n { op := .GET_ITER, arg := arg } regs.next
  let s0 := beginInstr .GET_ITER { regs := regs, stack := o :: rest }
  have hex : execOp e .GET_ITER s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, GET_ITER, _SPECIALIZE_GET_ITER, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 2 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [o] from rfl]
    simp [s0, beginInstr, getCode, hc, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hget]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .GET_ITER = 2 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .GET_ITER = 2 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := o :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .GET_ITER, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_GET_ITER_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (o ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .GET_ITER, arg := arg })
    (hst : s.stack = o :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 1) = none)
    (hget : (getIterStack (stepEnv P om n { op := .GET_ITER, arg := arg } s.regs.next) c o : RM (List Val)) s.regs.rt =
      .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hget
  subst hst
  let e := stepEnv P om n { op := .GET_ITER, arg := arg } regs.next
  let s0 := beginInstr .GET_ITER { regs := regs, stack := o :: rest }
  have hex : execOp e .GET_ITER s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, GET_ITER, _SPECIALIZE_GET_ITER, bind, EStateM.bind, pure, EStateM.pure]
    show stk 1 2 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 1).reverse = [o] from rfl]
    simp [s0, beginInstr, getCode, hc, e, liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure, hget]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .GET_ITER = 2 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := o :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .GET_ITER, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_MAKE_CELL (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .MAKE_CELL, arg := arg })
    (hloc : s.regs.frame.fast[arg]? = some v) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := { s.regs.rt with heap := s.regs.rt.heap.push (.cell v) }
            frame := { s.regs.frame with
              instrPtr := s.regs.next
              fast := s.regs.frame.fast.setIfInBounds arg (.ref s.regs.rt.heap.size) }
            next := s.regs.next + 1 }
          stack := s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hloc
  show stk 0 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .MAKE_CELL { regs := regs, stack := stk0 }).regs with
              rt := { regs.rt with heap := regs.rt.heap.push (.cell v) }
              frame := { regs.frame with
                instrPtr := regs.next
                fast := regs.frame.fast.setIfInBounds arg (.ref regs.rt.heap.size) } })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, getLocal, setLocal, getFrame, cellNew, alloc, hloc,
      liftM, monadLift, MonadLift.monadLift, RM.lift, bind, EStateM.bind, pure, EStateM.pure,
      get, MonadState.get, getThe, MonadStateOf.get, set, MonadStateOf.set, EStateM.get, EStateM.set]
  · simp [beginInstr, show instrSize .MAKE_CELL = 1 from by decide]

theorem runLoop_COPY_FREE_VARS_1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (fnObj : FuncObj) (c0 : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .COPY_FREE_VARS, arg := 1 })
    (hfn : (getFunc s.regs.frame.funcobj : RM FuncObj) s.regs.rt = .ok fnObj s.regs.rt)
    (hcl : (tupleItems fnObj.closure : RM (Array Val)) s.regs.rt = .ok #[c0] s.regs.rt) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            frame := { s.regs.frame with
              instrPtr := s.regs.next
              fast := s.regs.frame.fast.setIfInBounds (c.nlocalsplus - 1) c0 }
            next := s.regs.next + 1 }
          stack := s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hfn hcl
  show stk 0 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .COPY_FREE_VARS { regs := regs, stack := stk0 }).regs with
              frame := { regs.frame with
                instrPtr := regs.next
                fast := regs.frame.fast.setIfInBounds (c.nlocalsplus - 1) c0 } })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · have hgetd : (#[c0] : Array Val).getD 0 .null = c0 := rfl
    simp [beginInstr, getFrame, getCode, hc, setLocal, hfn, hcl,
      liftM, monadLift, MonadLift.monadLift, RM.lift,
      bind, EStateM.bind, pure, EStateM.pure,
      List.range, List.range.loop, forIn, ForIn.forIn, List.forIn', List.forIn'.loop, hgetd]
  · simp [beginInstr, show instrSize .COPY_FREE_VARS = 1 from by decide]

end PyLean.Bytecode.WP




