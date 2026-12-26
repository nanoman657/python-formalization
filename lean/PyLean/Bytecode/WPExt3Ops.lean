import PyLean.Bytecode.WPExt2

/-!
`PyLean.Bytecode.WPExt3Ops` — Single-prefix `EXTENDED_ARG` dispatch helpers and
normal-path WP step lemmas for `GET_LEN`, `UNPACK_EX`, `MATCH_KEYS`,
`MATCH_SEQUENCE`, `DELETE_GLOBAL`, `DELETE_DEREF`, and equality-abstracted
`BUILD_LIST`/`BUILD_SLICE`. Re-exported by `PyLean.Bytecode.WPExt3`.
-/

namespace PyLean.Bytecode.WP

open PyLean.Bytecode
open PyLean.Bytecode.Uop

/-! ### Single-prefix `EXTENDED_ARG` dispatch helpers -/

theorem stepInstr_dispatch_ext1 (P : Program) (om : ObjModel) (ctx : Ctx) (s : St) (c : Code)
    (ext : Nat) (ins : Instr)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG) :
    stepInstr P om ctx s 6 0 =
      execOp { P := P, om := om, ctx := ctx, opcode := ins.op,
               oparg := (ext <<< 8) ||| ins.arg, this := s.regs.next + 1, cache := ins.cache }
        ins.op (beginInstr ins.op { s with regs := { s.regs with next := s.regs.next + 1 } }) := by
  have hb : (ins.op == .EXTENDED_ARG) = false := by simpa using hne
  have hcarry : ((0 : Nat) <<< 8) ||| ext = ext := by
    rw [show (0 : Nat) <<< 8 = 0 from by decide, Nat.zero_or]
  rw [stepInstr]
  simp only [hc, hext, Option.bind_some, show (Op.EXTENDED_ARG == Op.EXTENDED_ARG) = true from rfl,
    ↓reduceIte, hcarry]
  rw [stepInstr]
  simp only [hc, hi, Option.bind_some, hb, Bool.false_eq_true, ↓reduceIte]

theorem runLoop_step_ext1_ok (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (ext : Nat) (ins : Instr)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG)
    (hex : execOp (stepEnv P om n { op := ins.op, arg := (ext <<< 8) ||| ins.arg, cache := ins.cache }
        (s.regs.next + 1)) ins.op
        (beginInstr ins.op { s with regs := { s.regs with next := s.regs.next + 1 } }) = .ok () s') :
    runLoop P om (n + 1) s = runLoop P om n s' := by
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s' => runLoop P om n s'
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch_ext1 P om (evalCtx P om n) s c ext ins hc hext hi hne, hex]
  rfl

theorem runLoop_step_ext1_dispatch (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (ext : Nat) (ins : Instr)
    (hc : P[s.regs.frame.code]? = some c)
    (hext : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := ext })
    (hi : c.instrs[s.regs.next + 1]? = some ins)
    (hne : ins.op ≠ .EXTENDED_ARG)
    (hex : execOp (stepEnv P om n { op := ins.op, arg := (ext <<< 8) ||| ins.arg, cache := ins.cache }
        (s.regs.next + 1)) ins.op
        (beginInstr ins.op { s with regs := { s.regs with next := s.regs.next + 1 } }) = .error .dispatch s') :
    runLoop P om (n + 1) s = runLoop P om n s' := by
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s' => runLoop P om n s'
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch_ext1 P om (evalCtx P om n) s c ext ins hc hext hi hne, hex]
  rfl

theorem jumpIf_eval3 (e : Env) (c : Code) (r : Regs) (flag : Bool)
    (hc : e.P[r.frame.code]? = some c) (hn : r.next = e.this + 2) :
    jumpIf e flag r = .ok () { r with next := condJumpNext c e.this e.oparg flag } := by
  unfold jumpIf
  by_cases hfl : flag = true
  · subst hfl; simp [condJumpNext, jumpBy, hn]; omega
  · have hff : flag = false := Bool.eq_false_iff.mpr hfl
    subst hff
    simp only [Bool.false_eq_true, ↓reduceIte, nextIsNotTaken, getCode, getFrame, hc, getNext, hn,
      condJumpNext, bind, EStateM.bind, pure, EStateM.pure]
    cases hnt : (c.instrs[e.this + 2]?.map (·.op)) == some .NOT_TAKEN
    · rcases r with ⟨rt, fr, prev, nx⟩; simp at hn; subst hn; rfl
    · simp [jumpBy, hn]; omega

/-! ### Normal-path opcode lemmas -/

theorem runLoop_GET_LEN_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (o : Val) (k : Int) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .GET_LEN, arg := arg })
    (hst : s.stack = o :: rest)
    (hlen : ∀ ctx, om.length ctx o s.regs.rt = .ok k rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .int k :: o :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst hlen; subst hst
  show stkK 1 2 _ _ = _
  refine (stkK_ok (outs := [o, .int k])
    (r := { (beginInstr .GET_LEN { regs := regs, stack := o :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans (by simp [beginInstr, show instrSize .GET_LEN = 1 from by decide])
  simp [beginInstr, stepEnv, RM.lift, liftM, monadLift, MonadLift.monadLift,
    bind, EStateM.bind, pure, EStateM.pure, hlen]

theorem runLoop_UNPACK_EX_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (seq : Val) (items rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .UNPACK_EX, arg := arg })
    (hst : s.stack = seq :: rest)
    (hunp : ∀ ctx, (unpackIterable om ctx seq (arg &&& 255) (some (arg >>> 8)) : RM (List Val)) s.regs.rt = .ok items rt')
    (hlen : items.length = (arg &&& 255) + 1 + (arg >>> 8)) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := items ++ rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst hunp; subst hst
  show stk 1 ((arg &&& 255) + 1 + (arg >>> 8)) _ _ = _
  refine (stk_ok (outs := items.reverse)
    (r := { (beginInstr .UNPACK_EX { regs := regs, stack := seq :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ (by simp [hlen])).trans (by simp [beginInstr, show instrSize .UNPACK_EX = 1 from by decide])
  simp [beginInstr, stepEnv, RM.lift, liftM, monadLift, MonadLift.monadLift,
    bind, EStateM.bind, pure, EStateM.pure, hunp]

theorem runLoop_MATCH_KEYS_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (subj keys res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .MATCH_KEYS, arg := arg })
    (hst : s.stack = keys :: subj :: rest)
    (hmk : ∀ ctx, om.matchKeys ctx subj keys s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: keys :: subj :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst hmk; subst hst
  show stkK 2 3 _ _ = _
  refine (stkK_ok (outs := [subj, keys, res])
    (r := { (beginInstr .MATCH_KEYS { regs := regs, stack := keys :: subj :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans (by simp [beginInstr, show instrSize .MATCH_KEYS = 1 from by decide])
  simp [beginInstr, stepEnv, RM.lift, liftM, monadLift, MonadLift.monadLift,
    bind, EStateM.bind, pure, EStateM.pure, hmk]

theorem runLoop_MATCH_SEQUENCE_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (subj : Val) (b : Bool) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .MATCH_SEQUENCE, arg := arg })
    (hst : s.stack = subj :: rest)
    (hseq : (om.isSequence subj : RM Bool) s.regs.rt = .ok b rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .bool b :: subj :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hst hseq; subst hst
  show stk 1 2 _ _ = _
  refine (stk_ok (outs := [subj, .bool b])
    (r := { (beginInstr .MATCH_SEQUENCE { regs := regs, stack := subj :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans (by simp [beginInstr, show instrSize .MATCH_SEQUENCE = 1 from by decide])
  simp [beginInstr, RM.lift, liftM, monadLift, MonadLift.monadLift,
    bind, EStateM.bind, pure, EStateM.pure, hseq]

theorem runLoop_DELETE_GLOBAL_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .DELETE_GLOBAL, arg := arg })
    (hname : c.names[arg]? = some nm)
    (hpop : (dictPopStr s.regs.frame.globals nm : RM Bool) s.regs.rt = .ok true rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hc hpop
  show stk 0 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .DELETE_GLOBAL { regs := regs, stack := stk0 }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans (by simp [beginInstr, show instrSize .DELETE_GLOBAL = 1 from by decide])
  simp [beginInstr, getName, getCode, getFrame, hc, hname,
    RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hpop]

theorem runLoop_DELETE_DEREF_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (cell old : Val) (rt1 rt2 : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .DELETE_DEREF, arg := arg })
    (hloc : s.regs.frame.fast[arg]? = some cell)
    (hget : (cellGet cell : RM Val) s.regs.rt = .ok old rt1)
    (hnn : (old == .null) = false)
    (hset : (cellSet cell .null : RM Unit) rt1 = .ok () rt2) :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt2, frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := s.stack } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩; simp only [] at hloc hget
  show stk 0 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .DELETE_DEREF { regs := regs, stack := stk0 }).regs with rt := rt2 })
    (by simp [beginInstr]) ?_ rfl).trans (by simp [beginInstr, show instrSize .DELETE_DEREF = 1 from by decide])
  simp [beginInstr, getLocal, hloc, hget, hnn, hset,
    RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]

theorem runLoop_BUILD_LIST_eq (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_LIST, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg)
    (hrt : { s.regs.rt with heap := s.regs.rt.heap.push (.list vs.toArray) } = rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .ref s.regs.rt.heap.size :: rest } := by
  subst hrt; exact runLoop_BUILD_LIST P om n s c arg vs rest hc hi hst hlen

theorem runLoop_BUILD_SLICE_eq (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (vs rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .BUILD_SLICE, arg := arg })
    (hst : s.stack = vs.reverse ++ rest) (hlen : vs.length = arg)
    (hrt : { s.regs.rt with heap := s.regs.rt.heap.push (.slice (vs.getD 0 .null) (vs.getD 1 .null) (if arg == 3 then vs.getD 2 .null else .none)) } = rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := .ref s.regs.rt.heap.size :: rest } := by
  subst hrt; exact runLoop_BUILD_SLICE P om n s c arg vs rest hc hi hst hlen

end PyLean.Bytecode.WP
