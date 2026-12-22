import PyLean.Bytecode.WP

/-!
`PyLean.Bytecode.WPExt` — Extension WP step lemmas for the 12 highest-frequency
missing opcodes in the deferred `Lib` strong-spec backlog, kept in a separate
module so `WP.lean` and `Wave1..18*.lean` never need to rebuild.
-/

namespace PyLean.Bytecode.WP

open PyLean.Bytecode
open PyLean.Bytecode.Uop

/-- Pure `RM` body matching `Uops3.MAKE_FUNCTION` (`:1049-1056`). -/
def makeFuncBody (P : Program) (globals builtins codeVal : Val) : RM Val :=
  match codeVal with
  | .code i => do
    let co ← (getCodeR P i : RM _)
    alloc (.func { code := i, globals := globals, builtins := builtins,
                   name := co.name, qualname := co.qualname,
                   version := co.version })
  | _ => fault "MAKE_FUNCTION without a code object"

/-- Pure `RM` body matching `Uops3.SET_FUNCTION_ATTRIBUTE` (`:1059-1071`). -/
def setFuncAttrBody (oparg : Nat) (attr fnVal : Val) : RM Unit :=
  match fnVal with
  | .ref a => do
    match ← (getObj a : RM Obj) with
    | .func f =>
      let f' := match oparg with
        | 0x01 => { f with defaults := attr }
        | 0x02 => { f with kwdefaults := attr }
        | 0x04 => { f with annotations := attr }
        | 0x08 => { f with closure := attr }
        | _ => { f with annotate := attr }
      setObj a (.func f')
    | _ => fault "not a function"
  | _ => fault "not a function"

/-- Pure `RM` body matching `Uops3.WITH_EXCEPT_START` (`:243-253`). -/
def withExceptStartBody (om : ObjModel) (ctx : Ctx) (exitFunc exitSelf val : Val) : RM Val := do
  let exc ← (typeOf val : RM Val)
  let tb := (← (excData val : RM ExcData)).traceback
  let tb := if tb == .null then .none else tb
  let args := if exitSelf != .null then [exitSelf, exc, val, tb] else [exc, val, tb]
  om.call ctx exitFunc args []

private theorem stkE_ok_ext {p q k : Nat} {f : List Val → BM (List Val)} {s : St}
    {outs : List Val} {r : Regs}
    (hp : p ≤ s.stack.length) (hf : f (s.stack.take p).reverse s.regs = .ok outs r)
    (hq : outs.length = q) :
    stkE p q k f s = .ok () { regs := r, stack := outs.reverse ++ s.stack.drop p } := by
  rw [stkE, stkK_ok hp hf hq]

private theorem list_dropLast_append_singleton {α : Type} (xs : List α) (x : α) :
    (xs ++ [x]).dropLast = xs := by
  simp [List.dropLast_concat]

private theorem list_getLastD_append_singleton {α : Type} (xs : List α) (x d : α) :
    (xs ++ [x]).getLastD d = x := by
  induction xs with
  | nil => rfl
  | cons h t ih =>
    cases t with
    | nil => rfl
    | cons h2 t2 => exact ih

private theorem list_take_len_append {α : Type} (xs ys : List α) (n : Nat) (h : xs.length = n) :
    (xs ++ ys).take n = xs := by
  subst h
  exact List.take_left

private theorem list_drop_len_append {α : Type} (xs ys : List α) (n : Nat) (h : xs.length = n) :
    (xs ++ ys).drop n = ys := by
  subst h
  exact List.drop_left

private theorem list_getD_append_mid {α : Type} (xs : List α) (k v d : α) (n : Nat)
    (h : xs.length = n) :
    (xs ++ [k, v]).getD n d = k := by
  subst h
  simp [List.getD_eq_getElem?_getD]

private theorem list_getD_append_last {α : Type} (xs : List α) (k v d : α) (n : Nat)
    (h : xs.length = n) :
    (xs ++ [k, v]).getD (n + 1) d = v := by
  subst h
  simp [List.getD_eq_getElem?_getD]

theorem runLoop_CALL_INTRINSIC_1_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .CALL_INTRINSIC_1, arg := arg })
    (hst : s.stack = v :: rest)
    (hcall : ∀ ctx fr, om.intrinsic1 ctx fr arg v s.regs.rt = .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hcall
  subst hst
  show stkK 1 1 _ _ = _
  refine (stkK_ok (outs := [res])
    (r := { (beginInstr .CALL_INTRINSIC_1 { regs := regs, stack := v :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, stepEnv, getFrame, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hcall]
  · simp [beginInstr, show instrSize .CALL_INTRINSIC_1 = 1 from by decide]

theorem runLoop_DELETE_ATTR_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (nm : String) (owner : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .DELETE_ATTR, arg := arg })
    (hst : s.stack = owner :: rest)
    (hname : c.names[arg]? = some nm)
    (hdel : ∀ ctx, om.delAttr ctx owner nm s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hc hst hdel
  subst hst
  show stk 1 0 _ _ = _
  refine (stk_ok (outs := [])
    (r := { (beginInstr .DELETE_ATTR { regs := regs, stack := owner :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · simp [beginInstr, stepEnv, getName, getCode, getFrame, hc, hname, RM.lift, liftM, monadLift,
      MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hdel]
  · simp [beginInstr, show instrSize .DELETE_ATTR = 1 from by decide]

theorem runLoop_MAKE_FUNCTION_ok_ext (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (codeVal fnVal : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .MAKE_FUNCTION, arg := arg })
    (hst : s.stack = codeVal :: rest)
    (hmk : (makeFuncBody P s.regs.frame.globals s.regs.frame.builtins codeVal : RM Val) s.regs.rt =
      .ok fnVal rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := fnVal :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hmk
  subst hst
  show stk 1 1 _ _ = _
  refine (stk_ok (outs := [fnVal])
    (r := { (beginInstr .MAKE_FUNCTION { regs := regs, stack := codeVal :: rest }).regs with rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · cases codeVal with
    | code i =>
      dsimp only [beginInstr, stepEnv, makeFuncBody] at hmk ⊢
      simp only [List.take_succ_cons, List.take_zero, List.reverse_cons, List.reverse_nil,
        List.nil_append, List.cons_append, show (Op.MAKE_FUNCTION == Op.END_FOR) = false from rfl,
        Bool.false_eq_true, ↓reduceIte, getFrame, RM.lift, liftM, monadLift, MonadLift.monadLift,
        bind, EStateM.bind, pure, EStateM.pure] at hmk ⊢
      cases hc2 : getCodeR P i regs.rt with
      | error e r => rw [hc2] at hmk; cases hmk
      | ok co r1 =>
        rw [hc2] at hmk; dsimp only at hmk ⊢
        cases ha : alloc _ r1 with
        | error e r => rw [ha] at hmk; cases hmk
        | ok v r2 => rw [ha] at hmk; dsimp only at hmk ⊢; cases hmk; rfl
    | _ =>
      simp [makeFuncBody, fault, throw, throwThe, MonadExceptOf.throw, EStateM.throw] at hmk
  · simp [beginInstr, show instrSize .MAKE_FUNCTION = 1 from by decide]

theorem runLoop_SET_FUNCTION_ATTRIBUTE_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (fnVal attr : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .SET_FUNCTION_ATTRIBUTE, arg := arg })
    (hst : s.stack = fnVal :: attr :: rest)
    (hset : (setFuncAttrBody arg attr fnVal : RM Unit) s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := fnVal :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hset
  subst hst
  show stk 2 1 _ _ = _
  refine (stk_ok (outs := [fnVal])
    (r := { (beginInstr .SET_FUNCTION_ATTRIBUTE { regs := regs, stack := fnVal :: attr :: rest }).regs with
              rt := rt' })
    (by simp [beginInstr]) ?_ rfl).trans ?_
  · cases fnVal with
    | ref a =>
      dsimp only [beginInstr, stepEnv, setFuncAttrBody] at hset ⊢
      simp only [show (Op.SET_FUNCTION_ATTRIBUTE == Op.END_FOR) = false from rfl,
        Bool.false_eq_true, ↓reduceIte,
        show (List.take 2 (Val.ref a :: attr :: rest)).reverse = [attr, Val.ref a] from rfl,
        RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure,
        fault, throw, throwThe, MonadExceptOf.throw, EStateM.throw] at hset ⊢
      cases hg : getObj a regs.rt with
      | error e r => rw [hg] at hset; cases hset
      | ok o r =>
        rw [hg] at hset
        cases o with
        | func f =>
          dsimp only at hset ⊢
          simp only [RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure] at hset ⊢
          rcases arg with _ | _ | _ | _ | _ | _ | _ | _ | _ | n <;> simp_all [hset]
        | _ => cases hset
    | _ =>
      simp [setFuncAttrBody, fault, throw, throwThe, MonadExceptOf.throw, EStateM.throw] at hset
  · simp [beginInstr, show instrSize .SET_FUNCTION_ATTRIBUTE = 1 from by decide]

theorem runLoop_WITH_EXCEPT_START_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (val x4 x3 exitSelf exitFunc res : Val) (rest : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .WITH_EXCEPT_START, arg := arg })
    (hst : s.stack = val :: x4 :: x3 :: exitSelf :: exitFunc :: rest)
    (hcall : ∀ ctx, (withExceptStartBody om ctx exitFunc exitSelf val : RM Val) s.regs.rt =
      .ok res rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := res :: val :: x4 :: x3 :: exitSelf :: exitFunc :: rest } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hcall
  subst hst
  show WITH_EXCEPT_START _ _ = _
  have hw := hcall (evalCtx P om n)
  unfold WITH_EXCEPT_START
  unfold withExceptStartBody at hw
  simp only [peekN, beginInstr, stepEnv, List.length_cons,
    show 5 ≤ rest.length + 1 + 1 + 1 + 1 + 1 by omega, ↓reduceIte,
    List.take_succ_cons, List.take_zero, List.reverse_cons, List.reverse_nil, List.nil_append,
    List.cons_append, bind, EStateM.bind, BM.lift, RM.lift, liftM, monadLift, MonadLift.monadLift,
    pushAll, pure, EStateM.pure] at hw ⊢
  cases ht : typeOf val regs.rt with
  | error e r => rw [ht] at hw; cases hw
  | ok exc r1 =>
    rw [ht] at hw
    dsimp only at hw ⊢
    cases he : excData val r1 with
    | error e r => rw [he] at hw; cases hw
    | ok ed r2 =>
      rw [he] at hw
      dsimp only at hw ⊢
      cases hc2 : om.call (evalCtx P om n) exitFunc
          (if (exitSelf != .null) = true then
            [exitSelf, exc, val, if (ed.traceback == .null) = true then .none else ed.traceback]
           else
            [exc, val, if (ed.traceback == .null) = true then .none else ed.traceback]) [] r2 with
      | error e r => rw [hc2] at hw; cases hw
      | ok a r3 =>
        rw [hc2] at hw
        dsimp only at hw ⊢
        cases hw
        simp [show instrSize .WITH_EXCEPT_START = 1 from by decide]

theorem runLoop_LIST_APPEND_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v lst : Val) (mid below : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LIST_APPEND, arg := arg })
    (hst : s.stack = (v :: (mid ++ [lst])) ++ below)
    (hlen : mid.length + 1 = arg)
    (happ : (listAppend lst v : RM Unit) s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := (mid ++ [lst]) ++ below } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst happ
  subst hst
  show stkE (arg + 1) arg 1 _ _ = _
  have htake : (((v :: (mid ++ [lst])) ++ below).take (arg + 1)).reverse = (lst :: mid.reverse) ++ [v] := by
    rw [list_take_len_append (v :: (mid ++ [lst])) below (arg + 1) (by simp; omega)]
    simp [List.reverse_append]
  have hdrop : ((v :: (mid ++ [lst])) ++ below).drop (arg + 1) = below :=
    list_drop_len_append (v :: (mid ++ [lst])) below (arg + 1) (by simp; omega)
  refine (stkE_ok_ext (outs := lst :: mid.reverse)
    (r := { (beginInstr .LIST_APPEND { regs := regs, stack := (v :: (mid ++ [lst])) ++ below }).regs with rt := rt' })
    (by simp [beginInstr]; omega) ?_ (by simp; omega)).trans ?_
  · dsimp only [beginInstr]
    rw [htake, list_getLastD_append_singleton, list_dropLast_append_singleton]
    simp [RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, happ]
  · dsimp only [beginInstr]
    rw [hdrop]
    simp [List.reverse_reverse, show instrSize .LIST_APPEND = 1 from by decide]

theorem runLoop_LIST_EXTEND_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (it lst : Val) (mid below : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .LIST_EXTEND, arg := arg })
    (hst : s.stack = (it :: (mid ++ [lst])) ++ below)
    (hlen : mid.length + 1 = arg)
    (hext : ∀ ctx, om.listExtend ctx lst it s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := (mid ++ [lst]) ++ below } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hext
  subst hst
  show stkK (arg + 1) arg _ _ = _
  have htake : (((it :: (mid ++ [lst])) ++ below).take (arg + 1)).reverse = (lst :: mid.reverse) ++ [it] := by
    rw [list_take_len_append (it :: (mid ++ [lst])) below (arg + 1) (by simp; omega)]
    simp [List.reverse_append]
  have hdrop : ((it :: (mid ++ [lst])) ++ below).drop (arg + 1) = below :=
    list_drop_len_append (it :: (mid ++ [lst])) below (arg + 1) (by simp; omega)
  refine (stkK_ok (outs := lst :: mid.reverse)
    (r := { (beginInstr .LIST_EXTEND { regs := regs, stack := (it :: (mid ++ [lst])) ++ below }).regs with rt := rt' })
    (by simp [beginInstr]; omega) ?_ (by simp; omega)).trans ?_
  · dsimp only [beginInstr]
    rw [htake, list_getLastD_append_singleton, list_dropLast_append_singleton]
    simp [stepEnv, tryExc, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hext]
  · dsimp only [beginInstr]
    rw [hdrop]
    simp [List.reverse_reverse, show instrSize .LIST_EXTEND = 1 from by decide]

theorem runLoop_DICT_UPDATE_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (upd d : Val) (mid below : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .DICT_UPDATE, arg := arg })
    (hst : s.stack = (upd :: (mid ++ [d])) ++ below)
    (hlen : mid.length + 1 = arg)
    (hupd : ∀ ctx, om.dictUpdate ctx d upd s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := (mid ++ [d]) ++ below } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hupd
  subst hst
  show stkK (arg + 1) arg _ _ = _
  have htake : (((upd :: (mid ++ [d])) ++ below).take (arg + 1)).reverse = (d :: mid.reverse) ++ [upd] := by
    rw [list_take_len_append (upd :: (mid ++ [d])) below (arg + 1) (by simp; omega)]
    simp [List.reverse_append]
  have hdrop : ((upd :: (mid ++ [d])) ++ below).drop (arg + 1) = below :=
    list_drop_len_append (upd :: (mid ++ [d])) below (arg + 1) (by simp; omega)
  refine (stkK_ok (outs := d :: mid.reverse)
    (r := { (beginInstr .DICT_UPDATE { regs := regs, stack := (upd :: (mid ++ [d])) ++ below }).regs with rt := rt' })
    (by simp [beginInstr]; omega) ?_ (by simp; omega)).trans ?_
  · dsimp only [beginInstr]
    rw [htake, list_getLastD_append_singleton, list_dropLast_append_singleton]
    simp [stepEnv, tryExc, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hupd]
  · dsimp only [beginInstr]
    rw [hdrop]
    simp [List.reverse_reverse, show instrSize .DICT_UPDATE = 1 from by decide]

theorem runLoop_SET_UPDATE_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (it s0 : Val) (mid below : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .SET_UPDATE, arg := arg })
    (hst : s.stack = (it :: (mid ++ [s0])) ++ below)
    (hlen : mid.length + 1 = arg)
    (hupd : ∀ ctx, om.setUpdate ctx s0 it s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := (mid ++ [s0]) ++ below } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hupd
  subst hst
  show stkK (arg + 1) arg _ _ = _
  have htake : (((it :: (mid ++ [s0])) ++ below).take (arg + 1)).reverse = (s0 :: mid.reverse) ++ [it] := by
    rw [list_take_len_append (it :: (mid ++ [s0])) below (arg + 1) (by simp; omega)]
    simp [List.reverse_append]
  have hdrop : ((it :: (mid ++ [s0])) ++ below).drop (arg + 1) = below :=
    list_drop_len_append (it :: (mid ++ [s0])) below (arg + 1) (by simp; omega)
  refine (stkK_ok (outs := s0 :: mid.reverse)
    (r := { (beginInstr .SET_UPDATE { regs := regs, stack := (it :: (mid ++ [s0])) ++ below }).regs with rt := rt' })
    (by simp [beginInstr]; omega) ?_ (by simp; omega)).trans ?_
  · dsimp only [beginInstr]
    rw [htake, list_getLastD_append_singleton, list_dropLast_append_singleton]
    simp [stepEnv, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hupd]
  · dsimp only [beginInstr]
    rw [hdrop]
    simp [List.reverse_reverse, show instrSize .SET_UPDATE = 1 from by decide]

theorem runLoop_SET_ADD_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v s0 : Val) (mid below : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .SET_ADD, arg := arg })
    (hst : s.stack = (v :: (mid ++ [s0])) ++ below)
    (hlen : mid.length + 1 = arg)
    (hex : (isExactSet s0 : RM Bool) s.regs.rt = .ok true s.regs.rt)
    (hadd : ∀ ctx, (setAdd om ctx s0 v : RM Unit) s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := (mid ++ [s0]) ++ below } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hex hadd
  subst hst
  show stkE (arg + 1) arg 1 _ _ = _
  have htake : (((v :: (mid ++ [s0])) ++ below).take (arg + 1)).reverse = (s0 :: mid.reverse) ++ [v] := by
    rw [list_take_len_append (v :: (mid ++ [s0])) below (arg + 1) (by simp; omega)]
    simp [List.reverse_append]
  have hdrop : ((v :: (mid ++ [s0])) ++ below).drop (arg + 1) = below :=
    list_drop_len_append (v :: (mid ++ [s0])) below (arg + 1) (by simp; omega)
  refine (stkE_ok_ext (outs := s0 :: mid.reverse)
    (r := { (beginInstr .SET_ADD { regs := regs, stack := (v :: (mid ++ [s0])) ++ below }).regs with rt := rt' })
    (by simp [beginInstr]; omega) ?_ (by simp; omega)).trans ?_
  · dsimp only [beginInstr]
    rw [htake, list_getLastD_append_singleton, list_dropLast_append_singleton]
    simp [stepEnv, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hex, hadd]
  · dsimp only [beginInstr]
    rw [hdrop]
    simp [List.reverse_reverse, show instrSize .SET_ADD = 1 from by decide]

theorem runLoop_DICT_MERGE_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (upd d x1 x2 callable : Val) (mid below : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .DICT_MERGE, arg := arg })
    (hst : s.stack = (upd :: (mid ++ [d, x2, x1, callable])) ++ below)
    (hlen : mid.length + 1 = arg)
    (hmerge : ∀ ctx, om.dictMerge ctx d upd s.regs.rt = .ok none rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := (mid ++ [d, x2, x1, callable]) ++ below } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hmerge
  subst hst
  show stkK (arg + 4) (arg + 3) _ _ = _
  have htake : (((upd :: (mid ++ [d, x2, x1, callable])) ++ below).take (arg + 4)).reverse =
      ([callable, x1, x2, d] ++ mid.reverse) ++ [upd] := by
    rw [list_take_len_append (upd :: (mid ++ [d, x2, x1, callable])) below (arg + 4) (by simp; omega)]
    simp [List.reverse_append]
  have hdrop : ((upd :: (mid ++ [d, x2, x1, callable])) ++ below).drop (arg + 4) = below :=
    list_drop_len_append (upd :: (mid ++ [d, x2, x1, callable])) below (arg + 4) (by simp; omega)
  refine (stkK_ok (outs := [callable, x1, x2, d] ++ mid.reverse)
    (r := { (beginInstr .DICT_MERGE { regs := regs, stack := (upd :: (mid ++ [d, x2, x1, callable])) ++ below }).regs with rt := rt' })
    (by simp [beginInstr]; omega) ?_ (by simp; omega)).trans ?_
  · dsimp only [beginInstr]
    rw [htake, list_getLastD_append_singleton, list_dropLast_append_singleton]
    simp [stepEnv, tryExc, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hmerge]
  · dsimp only [beginInstr]
    rw [hdrop]
    simp [List.reverse_append, show instrSize .DICT_MERGE = 1 from by decide]

theorem runLoop_MAP_ADD_ok (P : Program) (om : ObjModel) (n : Nat) (s : St) (c : Code)
    (arg : Nat) (v key d : Val) (mid below : List Val) (rt' : Rt)
    (hc : P[s.regs.frame.code]? = some c)
    (hi : c.instrs[s.regs.next]? = some { op := .MAP_ADD, arg := arg })
    (hst : s.stack = (v :: key :: (mid ++ [d])) ++ below)
    (hlen : mid.length + 1 = arg)
    (hset : ∀ ctx, (dictSet om ctx d key v : RM Unit) s.regs.rt = .ok () rt') :
    runLoop P om (n + 1) s =
      runLoop P om n
        { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next },
                                next := s.regs.next + 1 }
          stack := (mid ++ [d]) ++ below } := by
  refine runLoop_step_ok P om n s _ c _ hc hi (by simp) ?_
  rcases s with ⟨regs, stk0⟩
  simp only [] at hst hset
  subst hst
  show stkE (arg + 2) arg 2 _ _ = _
  have htake : (((v :: key :: (mid ++ [d])) ++ below).take (arg + 2)).reverse =
      (d :: mid.reverse) ++ [key, v] := by
    rw [list_take_len_append (v :: key :: (mid ++ [d])) below (arg + 2) (by simp; omega)]
    simp [List.reverse_append]
  have hdrop : ((v :: key :: (mid ++ [d])) ++ below).drop (arg + 2) = below :=
    list_drop_len_append (v :: key :: (mid ++ [d])) below (arg + 2) (by simp; omega)
  have hkey : ((d :: mid.reverse) ++ [key, v]).getD arg .null = key :=
    list_getD_append_mid (d :: mid.reverse) key v .null arg (by simp; omega)
  have hv : ((d :: mid.reverse) ++ [key, v]).getD (arg + 1) .null = v :=
    list_getD_append_last (d :: mid.reverse) key v .null arg (by simp; omega)
  have hdl : ((d :: mid.reverse) ++ [key, v]).dropLast.dropLast = d :: mid.reverse := by
    rw [show [key, v] = [key] ++ [v] from rfl, ← List.append_assoc,
      list_dropLast_append_singleton, list_dropLast_append_singleton]
  refine (stkE_ok_ext (outs := d :: mid.reverse)
    (r := { (beginInstr .MAP_ADD { regs := regs, stack := (v :: key :: (mid ++ [d])) ++ below }).regs with rt := rt' })
    (by simp [beginInstr]; omega) ?_ (by simp; omega)).trans ?_
  · dsimp only [beginInstr]
    rw [htake, hdl, hkey, hv]
    simp [stepEnv, RM.lift, liftM, monadLift, MonadLift.monadLift,
      bind, EStateM.bind, pure, EStateM.pure, hset]
  · dsimp only [beginInstr]
    rw [hdrop]
    simp [List.reverse_reverse, show instrSize .MAP_ADD = 1 from by decide]

end PyLean.Bytecode.WP
