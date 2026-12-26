import PyLean.Bytecode.WPExt3Ops

/-!
`PyLean.Bytecode.WPExt3` — Fused single-prefix `EXTENDED_ARG` normal-path WP step
lemmas covering the 9 highest-frequency `EXTENDED_ARG` targets (`LOAD_CONST`,
`JUMP_FORWARD`, `JUMP_BACKWARD`, `JUMP_BACKWARD_NO_INTERRUPT`,
`POP_JUMP_IF_FALSE`, `POP_JUMP_IF_TRUE`, `POP_JUMP_IF_NONE`,
`POP_JUMP_IF_NOT_NONE`, `FOR_ITER`). Imports `PyLean.Bytecode.WPExt3Ops`.
-/

namespace PyLean.Bytecode.WP

open PyLean.Bytecode
open PyLean.Bytecode.Uop

theorem runLoop_LOAD_CONST_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ext arg fullArg : Nat) (k : Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .LOAD_CONST, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hk : c.consts[fullArg]? = some k) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := s.regs.next + 2 }
          stack := k :: s.stack } := by
  subst harg
  refine runLoop_step_ext1_ok P om n s _ c ext _ hc hext hi (by simp) ?_
  let s1 : St := { s with regs := { s.regs with next := s.regs.next + 1 } }
  let e := stepEnv P om n { op := .LOAD_CONST, arg := ((ext <<< 8) ||| arg) } (s.regs.next + 1)
  let s0 := beginInstr .LOAD_CONST s1
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, s1, beginInstr, e] using hc
  have h1 := (loadConstRules_proven e s0 c k hc' hk).1
  simpa [s0, s1, beginInstr, show instrSize .LOAD_CONST = 1 from by decide, Nat.add_assoc] using h1

theorem runLoop_JUMP_FORWARD_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ext arg fullArg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .JUMP_FORWARD, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { s with regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                       next := s.regs.next + 2 + fullArg } } := by
  subst harg
  refine runLoop_step_ext1_ok P om n s _ c ext _ hc hext hi (by simp) ?_
  simp [execOp, JUMP_FORWARD, beginInstr, show instrSize .JUMP_FORWARD = 1 from by decide,
    BM.lift, jumpBy]; omega

theorem runLoop_JUMP_BACKWARD_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ext arg fullArg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .JUMP_BACKWARD, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hpend : s.regs.rt.pendingExc = .null) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := s.regs.next + 3 - fullArg }
          stack := s.stack } := by
  subst harg
  refine runLoop_step_ext1_ok P om n s _ c ext _ hc hext hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hpend
  show (do _SPECIALIZE_JUMP_BACKWARD; _CHECK_PERIODIC; JUMP_BACKWARD_NO_INTERRUPT _) _ = _
  simp [_SPECIALIZE_JUMP_BACKWARD, _CHECK_PERIODIC, checkPeriodics, JUMP_BACKWARD_NO_INTERRUPT,
    jumpBy, beginInstr, show instrSize .JUMP_BACKWARD = 2 from by decide,
    BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift,
    bind, EStateM.bind, pure, EStateM.pure, hpend]
  congr 2; omega

theorem runLoop_JUMP_BACKWARD_NO_INTERRUPT_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (ext arg fullArg : Nat)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := s.regs.next + 2 - fullArg }
          stack := s.stack } := by
  subst harg
  refine runLoop_step_ext1_ok P om n s _ c ext _ hc hext hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  show JUMP_BACKWARD_NO_INTERRUPT _ _ = _
  simp [JUMP_BACKWARD_NO_INTERRUPT, jumpBy, beginInstr,
    show instrSize .JUMP_BACKWARD_NO_INTERRUPT = 1 from by decide,
    BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift,
    bind, EStateM.bind, pure, EStateM.pure]
  congr 2; omega

theorem runLoop_POP_JUMP_IF_FALSE_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ext arg fullArg : Nat) (b : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_FALSE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = .bool b :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg (!b) }
          stack := rest } := by
  subst harg
  refine runLoop_step_ext1_ok P om n s _ c ext _ hc hext hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst; subst hst
  let s1 : St := { regs := { regs with next := regs.next + 1 }, stack := .bool b :: rest }
  let e := stepEnv P om n { op := .POP_JUMP_IF_FALSE, arg := ((ext <<< 8) ||| arg) } (regs.next + 1)
  let s0 := beginInstr .POP_JUMP_IF_FALSE s1
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, s1, beginInstr, e] using hc
  have hn' : s0.regs.next = e.this + 2 := by
    simp [s0, s1, beginInstr, e, show instrSize .POP_JUMP_IF_FALSE = 2 from by decide]
  show stk 1 0 _ s0 = _
  refine (stk_ok (outs := [])
    (r := { s0.regs with next := condJumpNext c (regs.next + 1) ((ext <<< 8) ||| arg) (!b) })
    (by simp [s0, s1, beginInstr]) ?_ rfl).trans (by simp [s0, s1, beginInstr])
  rw [show (s0.stack.take 1).reverse = [.bool b] from rfl]
  simp only [bind, EStateM.bind, pure, EStateM.pure]
  rw [jumpIf_eval3 e c s0.regs (!b) hc' hn']

theorem runLoop_POP_JUMP_IF_FALSE_eq_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (ext arg fullArg : Nat) (b bLit : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_FALSE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg)
    (hst : s.stack = .bool b :: rest) (hb : b = bLit) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg (!bLit) }
          stack := rest } := by
  subst hb; exact runLoop_POP_JUMP_IF_FALSE_ext1 P om n s c ext arg fullArg b rest hc hext hi harg hst

theorem runLoop_POP_JUMP_IF_TRUE_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ext arg fullArg : Nat) (b : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_TRUE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = .bool b :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg b }
          stack := rest } := by
  subst harg
  refine runLoop_step_ext1_ok P om n s _ c ext _ hc hext hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst; subst hst
  let s1 : St := { regs := { regs with next := regs.next + 1 }, stack := .bool b :: rest }
  let e := stepEnv P om n { op := .POP_JUMP_IF_TRUE, arg := ((ext <<< 8) ||| arg) } (regs.next + 1)
  let s0 := beginInstr .POP_JUMP_IF_TRUE s1
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, s1, beginInstr, e] using hc
  have hn' : s0.regs.next = e.this + 2 := by
    simp [s0, s1, beginInstr, e, show instrSize .POP_JUMP_IF_TRUE = 2 from by decide]
  show stk 1 0 _ s0 = _
  refine (stk_ok (outs := [])
    (r := { s0.regs with next := condJumpNext c (regs.next + 1) ((ext <<< 8) ||| arg) b })
    (by simp [s0, s1, beginInstr]) ?_ rfl).trans (by simp [s0, s1, beginInstr])
  rw [show (s0.stack.take 1).reverse = [.bool b] from rfl]
  simp only [bind, EStateM.bind, pure, EStateM.pure]
  rw [jumpIf_eval3 e c s0.regs b hc' hn']

theorem runLoop_POP_JUMP_IF_TRUE_eq_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (ext arg fullArg : Nat) (b bLit : Bool) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_TRUE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg)
    (hst : s.stack = .bool b :: rest) (hb : b = bLit) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg bLit }
          stack := rest } := by
  subst hb; exact runLoop_POP_JUMP_IF_TRUE_ext1 P om n s c ext arg fullArg b rest hc hext hi harg hst

theorem runLoop_POP_JUMP_IF_NONE_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ext arg fullArg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_NONE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = v :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg (v == .none) }
          stack := rest } := by
  subst harg
  refine runLoop_step_ext1_ok P om n s _ c ext _ hc hext hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst; subst hst
  let s1 : St := { regs := { regs with next := regs.next + 1 }, stack := v :: rest }
  let e := stepEnv P om n { op := .POP_JUMP_IF_NONE, arg := ((ext <<< 8) ||| arg) } (regs.next + 1)
  let s0 := beginInstr .POP_JUMP_IF_NONE s1
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, s1, beginInstr, e] using hc
  have hn' : s0.regs.next = e.this + 2 := by
    simp [s0, s1, beginInstr, e, show instrSize .POP_JUMP_IF_NONE = 2 from by decide]
  have h1 : _IS_NONE s0 = .ok () { regs := s0.regs, stack := .bool (v == .none) :: rest } := by
    show stk 1 1 _ s0 = _
    exact (stk_ok (outs := [.bool (v == .none)]) (r := s0.regs) (by simp [s0, s1, beginInstr]) rfl rfl).trans
      (by simp [s0, s1, beginInstr])
  have h2 : _POP_JUMP_IF_TRUE e { regs := s0.regs, stack := .bool (v == .none) :: rest } =
      .ok () { regs := { s0.regs with next := condJumpNext c (regs.next + 1) ((ext <<< 8) ||| arg) (v == .none) },
               stack := rest } := by
    show stk 1 0 _ _ = _
    refine (stk_ok (outs := [])
      (r := { s0.regs with next := condJumpNext c (regs.next + 1) ((ext <<< 8) ||| arg) (v == .none) })
      (by simp) ?_ rfl).trans (by simp)
    rw [show (({ regs := s0.regs, stack := .bool (v == .none) :: rest } : St).stack.take 1).reverse =
      [.bool (v == .none)] from rfl]
    simp only [bind, EStateM.bind, pure, EStateM.pure]
    rw [jumpIf_eval3 e c s0.regs (v == .none) hc' hn']
  simp only [execOp, POP_JUMP_IF_NONE, bind, EStateM.bind]
  change ((_IS_NONE >>= fun _ => _POP_JUMP_IF_TRUE e) s0) = _
  simp only [bind, EStateM.bind, h1]; simpa [s0, s1, beginInstr] using h2

theorem runLoop_POP_JUMP_IF_NONE_eq_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (ext arg fullArg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_NONE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = v :: rest) (hv : v = .none) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg true }
          stack := rest } := by
  simpa [hv] using runLoop_POP_JUMP_IF_NONE_ext1 P om n s c ext arg fullArg v rest hc hext hi harg hst

theorem runLoop_POP_JUMP_IF_NONE_ne_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (ext arg fullArg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_NONE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = v :: rest) (hv : v ≠ .none) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg false }
          stack := rest } := by
  have hbeq : (v == .none) = false := by cases v <;> simp at hv ⊢
  simpa [hbeq] using runLoop_POP_JUMP_IF_NONE_ext1 P om n s c ext arg fullArg v rest hc hext hi harg hst

theorem runLoop_POP_JUMP_IF_NOT_NONE_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (ext arg fullArg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_NOT_NONE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = v :: rest) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg (!(v == .none)) }
          stack := rest } := by
  subst harg
  refine runLoop_step_ext1_ok P om n s _ c ext _ hc hext hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst; subst hst
  let s1 : St := { regs := { regs with next := regs.next + 1 }, stack := v :: rest }
  let e := stepEnv P om n { op := .POP_JUMP_IF_NOT_NONE, arg := ((ext <<< 8) ||| arg) } (regs.next + 1)
  let s0 := beginInstr .POP_JUMP_IF_NOT_NONE s1
  have hc' : e.P[s0.regs.frame.code]? = some c := by simpa [s0, s1, beginInstr, e] using hc
  have hn' : s0.regs.next = e.this + 2 := by
    simp [s0, s1, beginInstr, e, show instrSize .POP_JUMP_IF_NOT_NONE = 2 from by decide]
  have h1 : _IS_NONE s0 = .ok () { regs := s0.regs, stack := .bool (v == .none) :: rest } := by
    show stk 1 1 _ s0 = _
    exact (stk_ok (outs := [.bool (v == .none)]) (r := s0.regs) (by simp [s0, s1, beginInstr]) rfl rfl).trans
      (by simp [s0, s1, beginInstr])
  have h2 : _POP_JUMP_IF_FALSE e { regs := s0.regs, stack := .bool (v == .none) :: rest } =
      .ok () { regs := { s0.regs with next := condJumpNext c (regs.next + 1) ((ext <<< 8) ||| arg) (!(v == .none)) },
               stack := rest } := by
    show stk 1 0 _ _ = _
    refine (stk_ok (outs := [])
      (r := { s0.regs with next := condJumpNext c (regs.next + 1) ((ext <<< 8) ||| arg) (!(v == .none)) })
      (by simp) ?_ rfl).trans (by simp)
    rw [show (({ regs := s0.regs, stack := .bool (v == .none) :: rest } : St).stack.take 1).reverse =
      [.bool (v == .none)] from rfl]
    simp only [bind, EStateM.bind, pure, EStateM.pure]
    rw [jumpIf_eval3 e c s0.regs (!(v == .none)) hc' hn']
  simp only [execOp, POP_JUMP_IF_NOT_NONE, bind, EStateM.bind]
  change ((_IS_NONE >>= fun _ => _POP_JUMP_IF_FALSE e) s0) = _
  simp only [bind, EStateM.bind, h1]; simpa [s0, s1, beginInstr] using h2

theorem runLoop_POP_JUMP_IF_NOT_NONE_eq_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (ext arg fullArg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_NOT_NONE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = v :: rest) (hv : v = .none) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg false }
          stack := rest } := by
  simpa [hv] using runLoop_POP_JUMP_IF_NOT_NONE_ext1 P om n s c ext arg fullArg v rest hc hext hi harg hst

theorem runLoop_POP_JUMP_IF_NOT_NONE_ne_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (c : Code) (ext arg fullArg : Nat) (v : Val) (rest : List Val)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .POP_JUMP_IF_NOT_NONE, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = v :: rest) (hv : v ≠ .none) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := condJumpNext c (s.regs.next + 1) fullArg true }
          stack := rest } := by
  have hbeq : (v == .none) = false := by cases v <;> simp at hv ⊢
  simpa [hbeq] using runLoop_POP_JUMP_IF_NOT_NONE_ext1 P om n s c ext arg fullArg v rest hc hext hi harg hst

theorem runLoop_FOR_ITER_next_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ext arg fullArg : Nat) (idx iter v idx' : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .FOR_ITER, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = idx :: iter :: rest)
    (hnext : ∀ e, (virtualNext e iter idx : RM (Option (Val × Val))) s.regs.rt =
      .ok (some (v, idx')) rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := s.regs.next + 3 }
          stack := v :: idx' :: iter :: rest } := by
  subst harg
  refine runLoop_step_ext1_ok P om n s _ c ext _ hc hext hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst hnext; subst hst
  have hnext' := hnext (stepEnv P om n { op := .FOR_ITER, arg := ((ext <<< 8) ||| arg) } (regs.next + 1))
  show (do _SPECIALIZE_FOR_ITER; _FOR_ITER _) _ = _
  simp [_SPECIALIZE_FOR_ITER, _FOR_ITER, peekN, popN, pushAll, beginInstr,
    show instrSize .FOR_ITER = 2 from by decide,
    BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift,
    bind, EStateM.bind, pure, EStateM.pure, get, MonadState.get, getThe, MonadStateOf.get,
    set, MonadStateOf.set, EStateM.get, EStateM.set, hnext', Nat.add_assoc]

theorem runLoop_FOR_ITER_done_ext1 (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (ext arg fullArg : Nat) (idx iter : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some { op := .FOR_ITER, arg := arg })
    (harg : ((ext <<< 8) ||| arg) = fullArg) (hst : s.stack = idx :: iter :: rest)
    (hdone : ∀ e, (virtualNext e iter idx : RM (Option (Val × Val))) s.regs.rt = .ok none rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next + 1 },
                                next := s.regs.next + 3 + (fullArg + 1) }
          stack := idx :: iter :: rest } := by
  subst harg
  refine runLoop_step_ext1_dispatch P om n s _ c ext _ hc hext hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst hdone; subst hst
  have hdone' := hdone (stepEnv P om n { op := .FOR_ITER, arg := ((ext <<< 8) ||| arg) } (regs.next + 1))
  show (do _SPECIALIZE_FOR_ITER; _FOR_ITER _) _ = _
  simp [_SPECIALIZE_FOR_ITER, _FOR_ITER, peekN, jumpBy, beginInstr,
    show instrSize .FOR_ITER = 2 from by decide,
    BM.lift, liftM, monadLift, MonadLift.monadLift, RM.lift,
    bind, EStateM.bind, pure, EStateM.pure, throw, throwThe, MonadExcept.throw, MonadExceptOf.throw,
    EStateM.throw, hdone']
  omega

end PyLean.Bytecode.WP
