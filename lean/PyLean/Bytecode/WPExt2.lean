import PyLean.Bytecode.WPExt

/-!
`PyLean.Bytecode.WPExt2` — Extension WP step lemmas for `RAISE_VARARGS` (arg 0/2),
`BINARY_SLICE` (`∀ ctx` ok/err), `STORE_SLICE`, `CALL_INTRINSIC_2`, `LOAD_BUILD_CLASS`,
and `RETURN_GENERATOR`, kept in a separate module so `WP.lean`, `WPExt.lean`, and
`Wave1..20*.lean` never need to rebuild.
-/

namespace PyLean.Bytecode.WP

open PyLean.Bytecode
open PyLean.Bytecode.Uop

/-! ### `RAISE_VARARGS` (`arg = 0` and `arg = 2`) -/

theorem runLoop_RAISE_VARARGS_0_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ev : Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RAISE_VARARGS, arg := 0 })
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hraise : ∀ ctx, doRaise om ctx .null .null s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := handler }
          stack := ev ::
            (if lasti then Val.tagged s.regs.next :: s.stack.drop (s.stack.length - level)
             else s.stack.drop (s.stack.length - level)) } := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hraise
  let e := stepEnv P om n { op := .RAISE_VARARGS, arg := 0 } regs.next
  let s0 := beginInstr .RAISE_VARARGS { regs := regs, stack := stk0 }
  have hraise' : doRaise e.om e.ctx .null .null s0.regs.rt = .error (.exc ev) rt' := hraise e.ctx
  have hex : execOp e .RAISE_VARARGS s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := stk0 } := by
    simp only [execOp, RAISE_VARARGS]
    show stk 0 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    simp [e, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hraise']
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := stk0 }
    { regs := { s0.regs with rt := rt' }, stack := stk0 }
    c { op := .RAISE_VARARGS, arg := 0 } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_RAISE_VARARGS_0_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ev : Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RAISE_VARARGS, arg := 0 })
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hraise : ∀ ctx, doRaise om ctx .null .null s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hprev hown hraise
  let e := stepEnv P om n { op := .RAISE_VARARGS, arg := 0 } regs.next
  let s0 := beginInstr .RAISE_VARARGS { regs := regs, stack := stk0 }
  have hraise' : doRaise e.om e.ctx .null .null s0.regs.rt = .error (.exc ev) rt' := hraise e.ctx
  have hex : execOp e .RAISE_VARARGS s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := stk0 } := by
    simp only [execOp, RAISE_VARARGS]
    show stk 0 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    simp [e, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hraise']
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := stk0 }
    { regs := { s0.regs with rt := rt' }, stack := stk0 }
    c { op := .RAISE_VARARGS, arg := 0 } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_RAISE_VARARGS_2_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (cause exc ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RAISE_VARARGS, arg := 2 })
    (hst : s.stack = cause :: exc :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hraise : ∀ ctx, doRaise om ctx exc cause s.regs.rt = .error (.exc ev) rt') :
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
  let e := stepEnv P om n { op := .RAISE_VARARGS, arg := 2 } regs.next
  let s0 := beginInstr .RAISE_VARARGS { regs := regs, stack := cause :: exc :: rest }
  have hraise' : doRaise e.om e.ctx exc cause s0.regs.rt = .error (.exc ev) rt' := hraise e.ctx
  have hex : execOp e .RAISE_VARARGS s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, RAISE_VARARGS]
    show stk 2 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 2).reverse = [exc, cause] from rfl]
    simp [e, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hraise']
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := cause :: exc :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .RAISE_VARARGS, arg := 2 } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_RAISE_VARARGS_2_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (cause exc ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RAISE_VARARGS, arg := 2 })
    (hst : s.stack = cause :: exc :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hraise : ∀ ctx, doRaise om ctx exc cause s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hraise
  subst hst
  let e := stepEnv P om n { op := .RAISE_VARARGS, arg := 2 } regs.next
  let s0 := beginInstr .RAISE_VARARGS { regs := regs, stack := cause :: exc :: rest }
  have hraise' : doRaise e.om e.ctx exc cause s0.regs.rt = .error (.exc ev) rt' := hraise e.ctx
  have hex : execOp e .RAISE_VARARGS s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, RAISE_VARARGS]
    show stk 2 0 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 2).reverse = [exc, cause] from rfl]
    simp [e, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hraise']
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := cause :: exc :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .RAISE_VARARGS, arg := 2 } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

/-! ### `BINARY_SLICE` (`∀ ctx` ok & err), `STORE_SLICE`, `CALL_INTRINSIC_2` -/

theorem runLoop_BINARY_SLICE_ok_v2 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (cont startV stopV res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BINARY_SLICE, arg := arg })
    (hst : s.stack = stopV :: startV :: cont :: rest)
    (hget : ∀ ctx, om.getItem ctx cont (.ref s.regs.rt.heap.size)
      { s.regs.rt with heap := s.regs.rt.heap.push (.slice startV stopV .none) } = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } :=
  runLoop_BINARY_SLICE_ok P om n s c arg cont startV stopV res rest rt' hc hi hst (hget (evalCtx P om n))

theorem runLoop_BINARY_SLICE_err_v2_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (cont startV stopV ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BINARY_SLICE, arg := arg })
    (hst : s.stack = stopV :: startV :: cont :: rest)
    (hhand : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti))
    (hget : ∀ ctx, om.getItem ctx cont (.ref s.regs.rt.heap.size)
      { s.regs.rt with heap := s.regs.rt.heap.push (.slice startV stopV .none) } = .error (.exc ev) rt') :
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
  let e := stepEnv P om n { op := .BINARY_SLICE, arg := arg } regs.next
  let s0 := beginInstr .BINARY_SLICE { regs := regs, stack := stopV :: startV :: cont :: rest }
  have hget' := hget e.ctx
  have hex : execOp e .BINARY_SLICE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, BINARY_SLICE, _SPECIALIZE_BINARY_SLICE, _BINARY_SLICE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 3 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 3).reverse = [cont, startV, stopV] from rfl]
    simp only [e, s0, beginInstr, stepEnv, buildSlice2, alloc, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hget']
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .BINARY_SLICE = 1 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .BINARY_SLICE = 1 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := stopV :: startV :: cont :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .BINARY_SLICE, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_BINARY_SLICE_err_v2_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (cont startV stopV ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BINARY_SLICE, arg := arg })
    (hst : s.stack = stopV :: startV :: cont :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable s.regs.next = none)
    (hget : ∀ ctx, om.getItem ctx cont (.ref s.regs.rt.heap.size)
      { s.regs.rt with heap := s.regs.rt.heap.push (.slice startV stopV .none) } = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hget
  subst hst
  let e := stepEnv P om n { op := .BINARY_SLICE, arg := arg } regs.next
  let s0 := beginInstr .BINARY_SLICE { regs := regs, stack := stopV :: startV :: cont :: rest }
  have hget' := hget e.ctx
  have hex : execOp e .BINARY_SLICE s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, BINARY_SLICE, _SPECIALIZE_BINARY_SLICE, _BINARY_SLICE, bind, EStateM.bind, pure, EStateM.pure]
    show stk 3 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr]) ?_).trans
      (by simp [s0, beginInstr])
    rw [show (s0.stack.take 3).reverse = [cont, startV, stopV] from rfl]
    simp only [e, s0, beginInstr, stepEnv, buildSlice2, alloc, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hget']
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .BINARY_SLICE = 1 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := stopV :: startV :: cont :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .BINARY_SLICE, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_STORE_SLICE_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (val cont startV stopV : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .STORE_SLICE, arg := arg })
    (hst : s.stack = stopV :: startV :: cont :: val :: rest)
    (hset : ∀ ctx, om.setItem ctx cont (.ref s.regs.rt.heap.size) val
      { s.regs.rt with heap := s.regs.rt.heap.push (.slice startV stopV .none) } = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hset
  subst hst
  show (do _SPECIALIZE_STORE_SLICE; _STORE_SLICE _) _ = _
  simp only [_SPECIALIZE_STORE_SLICE, bind, EStateM.bind, pure, EStateM.pure]
  show stk 4 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .STORE_SLICE { regs := regs, stack := stopV :: startV :: cont :: val :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, buildSlice2, alloc, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hset]
  · simp [beginInstr, show instrSize .STORE_SLICE = 1 from by decide]

theorem runLoop_CALL_INTRINSIC_2_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v1 v2 res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL_INTRINSIC_2, arg := arg })
    (hst : s.stack = v1 :: v2 :: rest)
    (hcall : ∀ ctx fr, om.intrinsic2 ctx fr arg v2 v1 s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hcall
  subst hst
  show stkK 2 1 _ _ = _
  refine (stkK_ok (outs := [res])
    (r := { (beginInstr .CALL_INTRINSIC_2 { regs := regs, stack := v1 :: v2 :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, stepEnv, getFrame, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hcall]
  · simp [beginInstr, show instrSize .CALL_INTRINSIC_2 = 1 from by decide]

/-! ### `LOAD_BUILD_CLASS` -/

/-- `Env`-free counterpart of `Uops1.optItem` for concise `LOAD_BUILD_CLASS` specs. -/
def optItemOf (om : ObjModel) (ctx : Ctx) (o : Val) (n : String) : RM (Option Val) := do
  if ← isExactDict o then dictGetStr o n else getOptionalItem om ctx o (.str n)

private theorem optItem_eq_of (e : Env) (o : Val) (n : String) :
    optItem e o n = optItemOf e.om e.ctx o n := rfl

theorem runLoop_LOAD_BUILD_CLASS_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (b : Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LOAD_BUILD_CLASS, arg := arg })
    (hbc : ∀ ctx, optItemOf om ctx s.regs.frame.builtins "__build_class__" s.regs.rt = .ok (some b) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := b :: s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hbc
  show stk 0 1 _ _ = _
  refine (stk_ok (outs := [b])
    (r := { (beginInstr .LOAD_BUILD_CLASS { regs := regs, stack := stk0 }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · have h := hbc (evalCtx P om n)
    simp [beginInstr, stepEnv, getFrame, optItem_eq_of,
      show (Op.LOAD_BUILD_CLASS == Op.END_FOR) = false from rfl,
      RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, h]
  · simp [beginInstr, show instrSize .LOAD_BUILD_CLASS = 1 from by decide]

/-! ### `RETURN_GENERATOR` -/

/-- Exact runtime state produced by `RETURN_GENERATOR` (`Uops3.lean:1133-1154`). -/
def returnGenRt (P : Program) (c : Code) (f : Frame) (stk : List Val) (prev : List Frame)
    (func : FuncObj) (rt : Rt) : Rt :=
  let kind := genKindOfFlags c.flags
  let origin := makeCoroOrigin P kind rt.coroOriginDepth prev
  let a := rt.heap.size
  let gf := { f with instrPtr := f.instrPtr + 1, owner := .generator a, stack := stk }
  let gObj := Obj.gen { kind := kind, frame := gf, frameState := 0,
                        name := func.name, qualname := func.qualname, origin := origin }
  let h1 := rt.heap.push (Obj.gen { kind := kind, name := func.name, qualname := func.qualname, origin := origin })
  { rt with heap := h1.setIfInBounds a gObj, pyRecursionRemaining := rt.pyRecursionRemaining + 1 }

theorem runLoop_RETURN_GENERATOR_ok (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c tc : Code) (arg : Nat) (func : FuncObj)
    (htr : P[0]? = some tc) (htri : tc.instrs[1]? = some { op := .INTERPRETER_EXIT, arg := 0 })
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .RETURN_GENERATOR, arg := arg })
    (hprev : s.regs.prev = [entryFrame])
    (hfunc : getFunc s.regs.frame.funcobj s.regs.rt = .ok func s.regs.rt) :
    runLoop P om (n + 2) s =
      .ok (.ref s.regs.rt.heap.size)
        (returnGenRt P c { s.regs.frame with instrPtr := s.regs.next } s.stack [entryFrame] func s.regs.rt) := by
  have hstep1 : runLoop P om (n + 2) s =
      runLoop P om (n + 1)
        { regs := { rt := returnGenRt P c { s.regs.frame with instrPtr := s.regs.next } s.stack [entryFrame] func s.regs.rt
                    frame := entryFrame
                    prev := []
                    next := 1 }
          stack := [.ref s.regs.rt.heap.size] } := by
    refine runLoop_step_ok P om (n + 1) s _ c _ hc hi (by simp) ?_
    rcases s with ⟨⟨rt, fr, prev, nx⟩, stk0⟩
    simp only [] at hc hprev hfunc
    subst hprev
    simp only [execOp, RETURN_GENERATOR, beginInstr, returnGenRt,
      show (Op.RETURN_GENERATOR == Op.END_FOR) = false from rfl,
      Bool.false_eq_true, ↓reduceIte,
      get, MonadState.get, getThe, MonadStateOf.get, EStateM.get,
      BM.lift, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure,
      getCode, getFrame, alloc, setObj, leaveRecursivePy,
      popToPrevious, loadIp, pushAll, List.reverse_singleton, List.singleton_append, entryFrame]
    rw [hfunc]; dsimp only
    rw [hc]; dsimp only
  rw [hstep1]
  change (match afterInstr P (stepInstr P om (evalCtx P om n) _ 6 0) with
    | .cont s' => runLoop P om n s'
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) _ tc { op := .INTERPRETER_EXIT, arg := 0 } htr htri (by simp)]
  simp [execOp, INTERPRETER_EXIT, beginInstr, popN, throw, throwThe, MonadExcept.throw,
    EStateM.throw, MonadExceptOf.throw, bind, EStateM.bind, afterInstr, entryFrame]

/-! ### `CONTAINS_OP` error & `COPY_FREE_VARS` literal slot -/

theorem runLoop_CONTAINS_OP_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r ev : Val) (rest : List Val) (rt' : Rt) (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONTAINS_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 1) = some (handler, level, lasti))
    (hcont : ∀ ctx, om.contains ctx r l s.regs.rt = .error (.exc ev) rt') :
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
  simp only [] at hst hcont
  subst hst
  let e := stepEnv P om n { op := .CONTAINS_OP, arg := arg } regs.next
  let s0 := beginInstr .CONTAINS_OP { regs := regs, stack := r :: l :: rest }
  have hcont' := hcont e.ctx
  have hex : execOp e .CONTAINS_OP s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := r :: l :: rest } := by
    simp only [execOp, CONTAINS_OP, _SPECIALIZE_CONTAINS_OP, _CONTAINS_OP, bind, EStateM.bind, pure, EStateM.pure]
    show stkK 2 1 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, e, hcont']
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .CONTAINS_OP = 2 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .CONTAINS_OP = 2 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := r :: l :: rest }
    { regs := { s0.regs with rt := rt' }, stack := r :: l :: rest }
    c { op := .CONTAINS_OP, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CONTAINS_OP_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (l r ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CONTAINS_OP, arg := arg })
    (hst : s.stack = r :: l :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 1) = none)
    (hcont : ∀ ctx, om.contains ctx r l s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown hcont
  subst hst
  let e := stepEnv P om n { op := .CONTAINS_OP, arg := arg } regs.next
  let s0 := beginInstr .CONTAINS_OP { regs := regs, stack := r :: l :: rest }
  have hcont' := hcont e.ctx
  have hex : execOp e .CONTAINS_OP s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := r :: l :: rest } := by
    simp only [execOp, CONTAINS_OP, _SPECIALIZE_CONTAINS_OP, _CONTAINS_OP, bind, EStateM.bind, pure, EStateM.pure]
    show stkK 2 1 _ s0 = _
    refine stkK_err (by simp [s0, beginInstr]) ?_
    simp [s0, beginInstr, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, e, hcont']
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .CONTAINS_OP = 2 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := r :: l :: rest }
    { regs := { s0.regs with rt := rt' }, stack := r :: l :: rest }
    c { op := .CONTAINS_OP, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_COPY_FREE_VARS_1_lit (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (fnObj : FuncObj) (c0 : Val) (slot : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .COPY_FREE_VARS, arg := 1 })
    (hslot : c.nlocalsplus - 1 = slot)
    (hfn : (getFunc s.regs.frame.funcobj : RM FuncObj) s.regs.rt = .ok fnObj s.regs.rt)
    (hcl : (tupleItems fnObj.closure : RM (Array Val)) s.regs.rt = .ok #[c0] s.regs.rt) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            frame := { s.regs.frame with
              instrPtr := s.regs.next
              fast := s.regs.frame.fast.setIfInBounds slot c0 }
            next := s.regs.next + 1 }
          stack := s.stack } := by
  rw [← hslot]
  exact runLoop_COPY_FREE_VARS_1 P om n s c fnObj c0 hc hi hfn hcl

theorem runLoop_MAKE_CELL_eq (P : Program) (om : ObjModel) (n : Nat)
    (rt0 : Rt)
    (fc : Nat) (ffo fgl fbu flo : Val) (fip fro : Nat) (ffast : Array Val) (fstk : List Val) (fown : FrameOwner)
    (prev0 : List Frame) (nx0 nx1 : Nat) (stk0 : List Val)
    (c : Code) (arg : Nat) (v : Val) (rt' : Rt)
    (hc : P[fc]? = some c)
    (hi : c.instrs[nx0]? = some { op := .MAKE_CELL, arg := arg })
    (hnx1 : nx0 + 1 = nx1)
    (hloc : ffast[arg]? = some v)
    (hrt : { rt0 with heap := rt0.heap.push (.cell v) } = rt') :
    runLoop P om (n + 1)
        { regs := { rt := rt0, frame := Frame.mk fc ffo fgl fbu flo fip fro ffast fstk fown, prev := prev0, next := nx0 }, stack := stk0 } =
      runLoop P om n
        { regs := { rt := rt'
                    frame := Frame.mk fc ffo fgl fbu flo nx0 fro (ffast.setIfInBounds arg (.ref rt0.heap.size)) fstk fown
                    prev := prev0
                    next := nx1 }
          stack := stk0 } := by
  subst hrt; subst hnx1
  exact runLoop_MAKE_CELL P om n
    { regs := { rt := rt0, frame := Frame.mk fc ffo fgl fbu flo fip fro ffast fstk fown, prev := prev0, next := nx0 }, stack := stk0 } c arg v hc hi hloc

theorem runLoop_MATCH_MAPPING_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (subj : Val) (b : Bool) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .MATCH_MAPPING, arg := arg })
    (hst : s.stack = subj :: rest)
    (hmap : (om.isMapping subj : RM Bool) s.regs.rt = .ok b rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .bool b :: subj :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hmap
  subst hst
  show stk 1 2 _ _ = _
  refine (stk_ok (outs := [subj, .bool b])
    (r := { (beginInstr .MATCH_MAPPING { regs := regs, stack := subj :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hmap]
  · simp [beginInstr, show instrSize .MATCH_MAPPING = 1 from by decide]

/-! ### `BUILD_SET` (`∀ e`) & `CALL_FUNCTION_EX` error -/

theorem runLoop_BUILD_SET_ok_v2 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_SET, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg)
    (hadd : ∀ e, (setAddAll e (.ref s.regs.rt.heap.size) vs : RM Unit)
      { s.regs.rt with heap := s.regs.rt.heap.push (.set false #[]) } = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .ref s.regs.rt.heap.size :: rest } :=
  runLoop_BUILD_SET_ok P om n s c arg vs rest rt' hc hi hst hlen
    (hadd (stepEnv P om n { op := .BUILD_SET, arg := arg } s.regs.next))

theorem runLoop_CALL_FUNCTION_EX_err_caught (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (func selfOrNull callargs kwargs ev : Val) (rest : List Val) (rt' : Rt)
    (handler level : Nat) (lasti : Bool)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL_FUNCTION_EX, arg := arg })
    (hst : s.stack = kwargs :: callargs :: selfOrNull :: func :: rest)
    (hhand : getExceptionHandler c.exceptiontable (s.regs.next + 1) = some (handler, level, lasti))
    (htup : (isExactTuple callargs : RM Bool) s.regs.rt = .ok true s.regs.rt)
    (hnotFn : (isFunction func : RM Bool) s.regs.rt = .ok false s.regs.rt)
    (hcall : ∀ ctx, om.callDict ctx func callargs kwargs s.regs.rt = .error (.exc ev) rt') :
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
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    have hpeek : peekN 4 s0 = .ok [func, selfOrNull, callargs, kwargs] s0 := by
      simp [peekN, s0, beginInstr]
    have hnotFn' : (isFunction func : RM Bool) s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL_FUNCTION_EX, hpeek, bind, EStateM.bind, pure, EStateM.pure,
      BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift, hnotFn']
    change stk 4 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr]) ?_).trans (by simp [s0, beginInstr])
    have hcall' : om.callDict (evalCtx P om n) func callargs kwargs s0.regs.rt = .error (.exc ev) rt' := hcall (evalCtx P om n)
    simp [e, RM.lift, EStateM.bind, hcall']
  have hex : execOp e .CALL_FUNCTION_EX s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CALL_FUNCTION_EX, bind, EStateM.bind]
    change ((_MAKE_CALLARGS_A_TUPLE e >>= fun _ => _DO_CALL_FUNCTION_EX e >>= fun _ => _CHECK_PERIODIC_AT_END e) s0) = _
    simp only [bind, EStateM.bind, h1, h2]
  have hnext0 : s0.regs.next ≠ 0 := by
    simp [s0, beginInstr, show instrSize .CALL_FUNCTION_EX = 2 from by decide]
  have hhand0 : getExceptionHandler c.exceptiontable (s0.regs.next - 1) = some (handler, level, lasti) := by
    simpa [s0, beginInstr, show instrSize .CALL_FUNCTION_EX = 2 from by decide] using hhand
  have hstep := runLoop_step_exc_caught P om n { regs := regs, stack := kwargs :: callargs :: selfOrNull :: func :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CALL_FUNCTION_EX, arg := arg } ev handler level lasti hc hi (by simp)
    (by simpa [s0, beginInstr] using hc) hnext0 hhand0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_CALL_FUNCTION_EX_err_uncaught_top (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (func selfOrNull callargs kwargs ev : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL_FUNCTION_EX, arg := arg })
    (hst : s.stack = kwargs :: callargs :: selfOrNull :: func :: rest)
    (hprev : s.regs.prev = [entryFrame]) (hown : s.regs.frame.owner = .thread)
    (hnone : getExceptionHandler c.exceptiontable (s.regs.next + 1) = none)
    (htup : (isExactTuple callargs : RM Bool) s.regs.rt = .ok true s.regs.rt)
    (hnotFn : (isFunction func : RM Bool) s.regs.rt = .ok false s.regs.rt)
    (hcall : ∀ ctx, om.callDict ctx func callargs kwargs s.regs.rt = .error (.exc ev) rt') :
    runLoop P om (n + 1) s =
      .error (.exc ev) (excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt') := by
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hprev hown htup hnotFn hcall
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
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    have hpeek : peekN 4 s0 = .ok [func, selfOrNull, callargs, kwargs] s0 := by
      simp [peekN, s0, beginInstr]
    have hnotFn' : (isFunction func : RM Bool) s0.regs.rt = .ok false s0.regs.rt := hnotFn
    simp only [_DO_CALL_FUNCTION_EX, hpeek, bind, EStateM.bind, pure, EStateM.pure,
      BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift, hnotFn']
    change stk 4 1 _ s0 = _
    refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' })
      (by simp [s0, beginInstr]) ?_).trans (by simp [s0, beginInstr])
    have hcall' : om.callDict (evalCtx P om n) func callargs kwargs s0.regs.rt = .error (.exc ev) rt' := hcall (evalCtx P om n)
    simp [e, RM.lift, EStateM.bind, hcall']
  have hex : execOp e .CALL_FUNCTION_EX s0 =
      .error (.exc ev) { regs := { s0.regs with rt := rt' }, stack := rest } := by
    simp only [execOp, CALL_FUNCTION_EX, bind, EStateM.bind]
    change ((_MAKE_CALLARGS_A_TUPLE e >>= fun _ => _DO_CALL_FUNCTION_EX e >>= fun _ => _CHECK_PERIODIC_AT_END e) s0) = _
    simp only [bind, EStateM.bind, h1, h2]
  have hnone0 : s0.regs.next = 0 ∨ getExceptionHandler c.exceptiontable (s0.regs.next - 1) = none := by
    right; simpa [s0, beginInstr, show instrSize .CALL_FUNCTION_EX = 2 from by decide] using hnone
  have hstep := runLoop_step_exc_uncaught_top P om n { regs := regs, stack := kwargs :: callargs :: selfOrNull :: func :: rest }
    { regs := { s0.regs with rt := rt' }, stack := rest }
    c { op := .CALL_FUNCTION_EX, arg := arg } ev hc hi (by simp)
    (by simpa [s0, beginInstr] using hprev) (by simpa [s0, beginInstr] using hown)
    (by simpa [s0, beginInstr] using hc) hnone0 hex
  simpa [s0, beginInstr] using hstep

theorem runLoop_BUILD_TUPLE_ne_eq (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_TUPLE, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg) (hne : vs ≠ [])
    (hrt : { s.regs.rt with heap := s.regs.rt.heap.push (.tuple vs.toArray) } = rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with
            rt := rt'
            frame := { s.regs.frame with instrPtr := s.regs.next }
            next := s.regs.next + 1 }
          stack := .ref s.regs.rt.heap.size :: rest } := by
  subst hrt
  exact runLoop_BUILD_TUPLE_ne P om n s c arg vs rest hc hi hst hlen hne

end PyLean.Bytecode.WP
