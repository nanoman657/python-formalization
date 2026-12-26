import PyLean.Tier2.CevalSimExtBase
import PyLean.Tier2.CevalSimExt1
import PyLean.Bytecode.WPExt

/-!
PyLean.Tier2.CevalSimExt6 — Family 6 opcodes (13 opcodes: all 11 `WPExt.lean` ops
plus `IMPORT_NAME` and `EXTENDED_ARG`), bringing `CevalSimExt` from 72 to 85 distinct
CPython 3.15.2 base opcodes without modifying frozen files.
-/

namespace PyLean.Tier2.CevalSimExt

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

private theorem list_dropLast_snoc {α : Type} (xs : List α) (x : α) :
    (xs ++ [x]).dropLast = xs := by simp

private theorem list_getLastD_snoc {α : Type} (xs : List α) (x d : α) :
    (xs ++ [x]).getLastD d = x := by
  induction xs with | nil => rfl | cons _ t ih => cases t with | nil => rfl | cons _ _ => exact ih

private theorem list_take_app {α : Type} (xs ys : List α) (n : Nat) (h : xs.length = n) :
    (xs ++ ys).take n = xs := by subst h; exact List.take_left

private theorem list_drop_app {α : Type} (xs ys : List α) (n : Nat) (h : xs.length = n) :
    (xs ++ ys).drop n = ys := by subst h; exact List.drop_left

private theorem list_getD_mid {α : Type} (xs : List α) (k v d : α) (n : Nat)
    (h : xs.length = n) : (xs ++ [k, v]).getD n d = k := by
  subst h; simp [List.getD_eq_getElem?_getD]

private theorem list_getD_last {α : Type} (xs : List α) (k v d : α) (n : Nat)
    (h : xs.length = n) : (xs ++ [k, v]).getD (n + 1) d = v := by
  subst h; simp [List.getD_eq_getElem?_getD]

private theorem splitOp_td {v x : Val} {mid below : List Val} {arg : Nat}
    (hlen : mid.length = arg - 1) (ha : ¬ (arg < 1)) :
    ((v :: (mid ++ x :: below)).take (arg + 1)).reverse = (x :: mid.reverse) ++ [v] ∧
    (v :: (mid ++ x :: below)).drop (arg + 1) = below := by
  have hrew : v :: (mid ++ x :: below) = (v :: (mid ++ [x])) ++ below := by simp
  exact ⟨by rw [hrew, list_take_app _ _ _ (by simp; omega)]; simp [List.reverse_append],
         by rw [hrew, list_drop_app _ _ _ (by simp; omega)]⟩

private def isExactSetB (rt : Rt) (v : Val) : Bool :=
  match v with
  | .ref a => match rt.heap[a]? with | some (.set false _) => true | _ => false
  | _ => false

private theorem isExactSetB_sound (rt : Rt) (v : Val) (h : isExactSetB rt v = true) :
    (isExactSet v : RM Bool) rt = .ok true rt := by
  cases v with
  | ref a =>
    simp only [isExactSetB] at h; cases hg : rt.heap[a]? with | none => simp [hg] at h | some obj =>
      cases obj <;> simp [hg] at h ⊢; rename_i fr _
      cases fr <;> simp_all [isExactSet, getObj, bind, EStateM.bind, pure, EStateM.pure]
  | _ => simp [isExactSetB] at h

private def frameAt6 (cs : CevalStateExt) (ip : Nat) (fstack : List Val) : Frame :=
  { code := cs.codeIdx, funcobj := cs.funcobj, globals := cs.globals, builtins := cs.builtins,
    locals := cs.locals, instrPtr := ip, returnOffset := cs.returnOffset, fast := cs.fast,
    stack := fstack, owner := cs.owner }

private theorem frame_with_ip_eq6 (cs : CevalStateExt) (s : St)
    (hcode : s.regs.frame.code = cs.codeIdx) (hfn : s.regs.frame.funcobj = cs.funcobj)
    (hglob : s.regs.frame.globals = cs.globals) (hbuil : s.regs.frame.builtins = cs.builtins)
    (hloc : s.regs.frame.locals = cs.locals) (hret : s.regs.frame.returnOffset = cs.returnOffset)
    (hnext : s.regs.next = cs.nextPc) (hfast : s.regs.frame.fast = cs.fast)
    (hown : s.regs.frame.owner = cs.owner) :
    { s.regs.frame with instrPtr := s.regs.next } = frameAt6 cs cs.nextPc s.regs.frame.stack := by
  rcases s with ⟨⟨rt0, ⟨fc, ffo, fgl, fbu, flo, fip, fro, ffa, fsk, fow⟩, prev0, nx0⟩, stk0⟩
  simp only [] at hcode hfn hglob hbuil hloc hret hnext hfast hown
  simp only [frameAt6, hcode, hfn, hglob, hbuil, hloc, hret, hnext, hfast, hown]

/-- Uniformly check `om.intrinsic1` over any saved `frame.stack` (unconstrained by `CevalRelExt`). -/
private noncomputable def intrinsic1Pure (om : ObjModel) (ctx : Ctx) (cs : CevalStateExt)
    (arg : Nat) (v : Val) (rt : Rt) : Option (Val × Rt) := by
  classical
  exact if h : ∃ p : Val × Rt, ∀ stk : List Val,
      om.intrinsic1 ctx (frameAt6 cs cs.nextPc stk) arg v rt = .ok p.1 p.2
    then some (Classical.choose h) else none

/-- Uniformly check eager/lazy `IMPORT_NAME` over any saved `frame.stack`. -/
private noncomputable def importNamePure (om : ObjModel) (ctx : Ctx) (cs : CevalStateExt)
    (arg : Nat) (nm : String) (fromlist level : Val) (rt : Rt) : Option (Val × Rt) := by
  classical
  exact if (arg &&& 2 == 0) = true then
    if h : ∃ p : Val × Rt, ∀ stk : List Val,
        om.lazyImportName ctx (frameAt6 cs cs.nextPc stk) nm fromlist level (arg &&& 1 != 0) rt = .ok p.1 p.2
      then some (Classical.choose h) else none
  else
    if h : ∃ p : Val × Rt, ∀ stk : List Val,
        om.importName ctx (frameAt6 cs cs.nextPc stk) nm fromlist level rt = .ok p.1 p.2
      then some (Classical.choose h) else none

private theorem runLoop_EXT_ok (P : Program) (om : ObjModel) (n : Nat) (s s' : St) (c : Code)
    (hi : Nat) (ins : Instr) (hc : P[s.regs.frame.code]? = some c)
    (h1 : c.instrs[s.regs.next]? = some { op := .EXTENDED_ARG, arg := hi })
    (h2 : c.instrs[s.regs.next + 1]? = some ins) (hne : ins.op ≠ .EXTENDED_ARG)
    (hex : execOp (stepEnv P om n { ins with arg := (hi <<< 8) ||| ins.arg } (s.regs.next + 1))
        ins.op (beginInstr ins.op { s with regs := { s.regs with next := s.regs.next + 1 } }) = .ok () s') :
    runLoop P om (n + 1) s = runLoop P om n s' := by
  have hb : (ins.op == .EXTENDED_ARG) = false := by simpa using hne
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s' => runLoop P om n s' | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt | .stop e rt => .error e rt) = _
  rw [show stepInstr P om (evalCtx P om n) s 6 0 =
        execOp (stepEnv P om n { ins with arg := (hi <<< 8) ||| ins.arg } (s.regs.next + 1))
          ins.op (beginInstr ins.op { s with regs := { s.regs with next := s.regs.next + 1 } })
      by simp [stepInstr, hc, h1, h2, hb, stepEnv], hex]; rfl

private theorem splitStkK_ok {op : Op} {arg : Nat} {v x : Val} {mid below : List Val}
    {regs : Regs} {rt' : Rt} {act : List Val → BM (List Val)}
    (hsz : instrSize op = 1) (hef : (op == .END_FOR) = false)
    (hlen : mid.length = arg - 1) (ha : ¬ (arg < 1))
    (hact : act ((x :: mid.reverse) ++ [v]) (beginInstr op { regs := regs, stack := v :: (mid ++ x :: below) }).regs =
            .ok (x :: mid.reverse) { (beginInstr op { regs := regs, stack := v :: (mid ++ x :: below) }).regs with rt := rt' }) :
    stkK (arg + 1) arg act (beginInstr op { regs := regs, stack := v :: (mid ++ x :: below) }) =
      .ok () { regs := { regs with rt := rt', frame := { regs.frame with instrPtr := regs.next }, next := regs.next + 1 },
               stack := mid ++ x :: below } := by
  obtain ⟨htake, hdrop⟩ := splitOp_td (v := v) (x := x) (below := below) hlen ha
  refine (stkK_ok (outs := x :: mid.reverse)
    (r := { (beginInstr op { regs := regs, stack := v :: (mid ++ x :: below) }).regs with rt := rt' })
    (by simp [beginInstr]; omega) (by dsimp only [beginInstr] at hact ⊢; rwa [htake]) (by simp; omega)).trans ?_
  dsimp only [beginInstr]; rw [hdrop]; simp [List.reverse_reverse, hsz, hef]

private def extArgStep (c : Code) (cs : CevalStateExt) (op2 : Op) (arg2 : Nat) (st : List Val) :
    Option CevalStateExt :=
  match op2 with
  | .NOP | .NOT_TAKEN => some { cs with ip := cs.nextPc + 1, nextPc := cs.nextPc + 2 }
  | .LOAD_SMALL_INT => some { cs with ip := cs.nextPc + 1, nextPc := cs.nextPc + 2, stack := .int arg2 :: st }
  | .LOAD_CONST => (c.consts[arg2]?).map fun k => { cs with ip := cs.nextPc + 1, nextPc := cs.nextPc + 2, stack := k :: st }
  | .LOAD_FAST | .LOAD_FAST_BORROW => (cs.fast[arg2]?).map fun v => { cs with ip := cs.nextPc + 1, nextPc := cs.nextPc + 2, stack := v :: st }
  | .STORE_FAST => match st with
      | v :: rest => some { cs with ip := cs.nextPc + 1, nextPc := cs.nextPc + 2, fast := cs.fast.setIfInBounds arg2 v, stack := rest }
      | [] => none
  | .JUMP_FORWARD => some { cs with ip := cs.nextPc + 1, nextPc := cs.nextPc + 2 + arg2 }
  | .JUMP_BACKWARD => if cs.rt.pendingExc == .null then some { cs with ip := cs.nextPc + 1, nextPc := cs.nextPc + 3 - arg2 } else none
  | .JUMP_BACKWARD_NO_INTERRUPT => some { cs with ip := cs.nextPc + 1, nextPc := cs.nextPc + 2 - arg2 }
  | _ => none

/-- Family 6 step function: 11 `WPExt` ops + `IMPORT_NAME` + `EXTENDED_ARG`. -/
noncomputable def cevalStepFamily6 (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option CevalStateExt :=
  match P[cs.codeIdx]? with
  | none => none
  | some c => match c.instrs[cs.nextPc]? with
    | none => none
    | some { op, arg, cache } =>
      if !cache.isEmpty then none else
      match op, cs.stack with
      | .CALL_INTRINSIC_1, v :: rest => (intrinsic1Pure om (evalCtx P om n) cs arg v cs.rt).map fun (res, rt') =>
          { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest }
      | .DELETE_ATTR, owner :: rest => match c.names[arg]? with
          | some nm => match om.delAttr (evalCtx P om n) owner nm cs.rt with | .ok () rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := rest } | _ => none
          | none => none
      | .LIST_APPEND, v :: tail => if arg < 1 then none else match splitAtIdx tail (arg - 1) with
          | some (_, lst, _) => match (listAppend lst v : RM Unit) cs.rt with | .ok () rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := tail } | _ => none
          | none => none
      | .LIST_EXTEND, it :: tail => if arg < 1 then none else match splitAtIdx tail (arg - 1) with
          | some (_, lst, _) => match om.listExtend (evalCtx P om n) lst it cs.rt with | .ok () rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := tail } | _ => none
          | none => none
      | .DICT_UPDATE, upd :: tail => if arg < 1 then none else match splitAtIdx tail (arg - 1) with
          | some (_, d, _) => match om.dictUpdate (evalCtx P om n) d upd cs.rt with | .ok () rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := tail } | _ => none
          | none => none
      | .SET_UPDATE, it :: tail => if arg < 1 then none else match splitAtIdx tail (arg - 1) with
          | some (_, s0, _) => match om.setUpdate (evalCtx P om n) s0 it cs.rt with | .ok () rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := tail } | _ => none
          | none => none
      | .SET_ADD, v :: tail => if arg < 1 then none else match splitAtIdx tail (arg - 1) with
          | some (_, s0, _) => if !isExactSetB cs.rt s0 then none else
              match (setAdd om (evalCtx P om n) s0 v : RM Unit) cs.rt with | .ok () rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := tail } | _ => none
          | none => none
      | .DICT_MERGE, upd :: tail => if arg < 1 then none else match splitAtIdx tail (arg - 1) with
          | some (_, d, _ :: _ :: _ :: _) => match om.dictMerge (evalCtx P om n) d upd cs.rt with | .ok none rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := tail } | _ => none
          | _ => none
      | .MAP_ADD, v :: key :: tail => if arg < 1 then none else match splitAtIdx tail (arg - 1) with
          | some (_, d, _) => match (dictSet om (evalCtx P om n) d key v : RM Unit) cs.rt with | .ok () rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := tail } | _ => none
          | none => none
      | .SET_FUNCTION_ATTRIBUTE, fnVal :: attr :: rest => match (setFuncAttrBody arg attr fnVal : RM Unit) cs.rt with
          | .ok () rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := fnVal :: rest } | _ => none
      | .WITH_EXCEPT_START, val :: x4 :: x3 :: exitSelf :: exitFunc :: rest =>
          match (withExceptStartBody om (evalCtx P om n) exitFunc exitSelf val : RM Val) cs.rt with
          | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: val :: x4 :: x3 :: exitSelf :: exitFunc :: rest } | _ => none
      | .IMPORT_NAME, fromlist :: level :: rest => match c.names[arg >>> 2]? with
          | some nm => (importNamePure om (evalCtx P om n) cs arg nm fromlist level cs.rt).map fun (res, rt') =>
              { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest }
          | none => none
      | .EXTENDED_ARG, st => match c.instrs[cs.nextPc + 1]? with
          | some { op := op2, arg := lo, cache := cache2 } => if !cache2.isEmpty then none else extArgStep c cs op2 ((arg <<< 8) ||| lo) st
          | none => none
      | _, _ => none

private abbrev advSt6 (s : St) (rt' : Rt) (stk' : List Val) : St :=
  { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next }, next := s.regs.next + 1 }, stack := stk' }

private abbrev extSt6 (s : St) (nx : Nat) (fast' : Array Val) (stk' : List Val) : St :=
  { regs := { s.regs with frame := { s.regs.frame with instrPtr := s.regs.next + 1, fast := fast' }, next := nx }, stack := stk' }

theorem cevalStepFamily6_sim (P : Program) (om : ObjModel) (n : Nat)
    (cs cs' : CevalStateExt) (s : St)
    (hrel : CevalRelExt cs s) (hstep : cevalStepFamily6 P om n cs = some cs') :
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepFamily6 at hstep
  cases hc : P[cs.codeIdx]? with | none => simp [hc] at hstep | some c =>
    have hcs : P[s.regs.frame.code]? = some c := by rw [hcode]; exact hc
    simp only [hc] at hstep; cases hi : c.instrs[cs.nextPc]? with | none => simp [hi] at hstep | some ins =>
      have his : c.instrs[s.regs.next]? = some ins := by rw [hnext]; exact hi
      simp only [hi] at hstep; rcases ins with ⟨op, arg, cache⟩
      by_cases hcache : cache.isEmpty = true
      · simp only [hcache, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hstep
        have hcs0 : cache = [] := List.isEmpty_iff.mp hcache; subst hcs0
        have hfrEq := frame_with_ip_eq6 cs s hcode hfn hglob hbuil hloc hret hnext hfast hown
        cases op with
        | CALL_INTRINSIC_1 =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons v rest =>
            simp only [hsk] at hstep; cases hp : intrinsic1Pure om (evalCtx P om n) cs arg v cs.rt with | none => simp [hp] at hstep | some pair =>
              rcases pair with ⟨res, rt'⟩; simp only [hp, Option.map_some, Option.some.injEq] at hstep; subst hstep; unfold intrinsic1Pure at hp
              by_cases hex : ∃ p : Val × Rt, ∀ stk, om.intrinsic1 (evalCtx P om n) (frameAt6 cs cs.nextPc stk) arg v cs.rt = .ok p.1 p.2
              · simp only [hex, ↓reduceDIte, Option.some.injEq] at hp; have hcall := Classical.choose_spec hex s.regs.frame.stack; rw [hp] at hcall; rw [← hfrEq, ← hrt] at hcall
                refine ⟨advSt6 s rt' (res :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hcall; rw [hsk] at hstk; subst hstk; show stkK 1 1 _ _ = _
                  exact (stkK_ok (outs := [res]) (r := { (beginInstr .CALL_INTRINSIC_1 { regs := regs, stack := v :: rest }).regs with rt := rt' }) (by simp [beginInstr])
                    (by simp [beginInstr, getFrame, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hcall]) rfl).trans (by simp [beginInstr, show instrSize .CALL_INTRINSIC_1 = 1 from by decide])
              · simp [hex] at hp
        | DELETE_ATTR =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons owner rest =>
            simp only [hsk] at hstep; cases hn : c.names[arg]? with | none => simp [hn] at hstep | some nm =>
              simp only [hn] at hstep; cases hd : om.delAttr (evalCtx P om n) owner nm cs.rt with | error _ _ => simp [hd] at hstep | ok u rt' =>
                cases u; simp only [hd, Option.some.injEq] at hstep; subst hstep
                refine ⟨advSt6 s rt' rest, ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt hcs; rw [hsk] at hstk; subst hstk; rw [← hrt] at hd; show stk 1 0 _ _ = _
                  exact (stk_ok (outs := []) (r := { (beginInstr .DELETE_ATTR { regs := regs, stack := owner :: rest }).regs with rt := rt' }) (by simp [beginInstr])
                    (by simp [beginInstr, getName, getCode, hcs, hn, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hd]) rfl).trans (by simp [beginInstr, show instrSize .DELETE_ATTR = 1 from by decide])
        | LIST_APPEND =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons v tail =>
            simp only [hsk] at hstep; by_cases ha : arg < 1; · simp [ha] at hstep
            simp only [ha, ↓reduceIte] at hstep; cases hsp : splitAtIdx tail (arg - 1) with | none => simp [hsp] at hstep | some tr =>
              rcases tr with ⟨mid, lst, below⟩; simp only [hsp] at hstep; cases ho : (listAppend lst v : RM Unit) cs.rt with | error _ _ => simp [ho] at hstep | ok u rt' =>
                cases u; simp only [ho, Option.some.injEq] at hstep; subst hstep; obtain ⟨heq, hlen⟩ := splitAtIdx_sound tail (arg - 1) mid lst below hsp
                refine ⟨advSt6 s rt' (mid ++ lst :: below), ?_, by simpa [heq] using runLoop_LIST_APPEND_ok P om n s c arg v lst mid below rt' hcs his (by rw [hstk, hsk, heq]; simp) (by omega) (by rw [hrt]; exact ho)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [heq], hfast, hown, rfl, hprev⟩
        | LIST_EXTEND =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons it tail =>
            simp only [hsk] at hstep; by_cases ha : arg < 1; · simp [ha] at hstep
            simp only [ha, ↓reduceIte] at hstep; cases hsp : splitAtIdx tail (arg - 1) with | none => simp [hsp] at hstep | some tr =>
              rcases tr with ⟨mid, lst, below⟩; simp only [hsp] at hstep; cases ho : om.listExtend (evalCtx P om n) lst it cs.rt with | error _ _ => simp [ho] at hstep | ok u rt' =>
                cases u; simp only [ho, Option.some.injEq] at hstep; subst hstep; obtain ⟨heq, hlen⟩ := splitAtIdx_sound tail (arg - 1) mid lst below hsp
                refine ⟨advSt6 s rt' (mid ++ lst :: below), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [heq], hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk, heq] at hstk; subst hstk; rw [← hrt] at ho; show stkK (arg + 1) arg _ _ = _
                  exact splitStkK_ok (op := .LIST_EXTEND) (by decide) rfl hlen ha (by rw [list_getLastD_snoc, list_dropLast_snoc]; simp [beginInstr, tryExc, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure])
        | DICT_UPDATE =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons upd tail =>
            simp only [hsk] at hstep; by_cases ha : arg < 1; · simp [ha] at hstep
            simp only [ha, ↓reduceIte] at hstep; cases hsp : splitAtIdx tail (arg - 1) with | none => simp [hsp] at hstep | some tr =>
              rcases tr with ⟨mid, d, below⟩; simp only [hsp] at hstep; cases ho : om.dictUpdate (evalCtx P om n) d upd cs.rt with | error _ _ => simp [ho] at hstep | ok u rt' =>
                cases u; simp only [ho, Option.some.injEq] at hstep; subst hstep; obtain ⟨heq, hlen⟩ := splitAtIdx_sound tail (arg - 1) mid d below hsp
                refine ⟨advSt6 s rt' (mid ++ d :: below), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [heq], hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk, heq] at hstk; subst hstk; rw [← hrt] at ho; show stkK (arg + 1) arg _ _ = _
                  exact splitStkK_ok (op := .DICT_UPDATE) (by decide) rfl hlen ha (by rw [list_getLastD_snoc, list_dropLast_snoc]; simp [beginInstr, tryExc, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure])
        | SET_UPDATE =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons it tail =>
            simp only [hsk] at hstep; by_cases ha : arg < 1; · simp [ha] at hstep
            simp only [ha, ↓reduceIte] at hstep; cases hsp : splitAtIdx tail (arg - 1) with | none => simp [hsp] at hstep | some tr =>
              rcases tr with ⟨mid, s0, below⟩; simp only [hsp] at hstep; cases ho : om.setUpdate (evalCtx P om n) s0 it cs.rt with | error _ _ => simp [ho] at hstep | ok u rt' =>
                cases u; simp only [ho, Option.some.injEq] at hstep; subst hstep; obtain ⟨heq, hlen⟩ := splitAtIdx_sound tail (arg - 1) mid s0 below hsp
                refine ⟨advSt6 s rt' (mid ++ s0 :: below), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [heq], hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk, heq] at hstk; subst hstk; rw [← hrt] at ho; show stkK (arg + 1) arg _ _ = _
                  exact splitStkK_ok (op := .SET_UPDATE) (by decide) rfl hlen ha (by rw [list_getLastD_snoc, list_dropLast_snoc]; simp [beginInstr, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure])
        | SET_ADD =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons v tail =>
            simp only [hsk] at hstep; by_cases ha : arg < 1; · simp [ha] at hstep
            simp only [ha, ↓reduceIte] at hstep; cases hsp : splitAtIdx tail (arg - 1) with | none => simp [hsp] at hstep | some tr =>
              rcases tr with ⟨mid, s0, below⟩; simp only [hsp] at hstep; by_cases hsetb : isExactSetB cs.rt s0 = true
              · simp only [hsetb, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hstep
                cases ho : (setAdd om (evalCtx P om n) s0 v : RM Unit) cs.rt with | error _ _ => simp [ho] at hstep | ok u rt' =>
                  cases u; simp only [ho, Option.some.injEq] at hstep; subst hstep; obtain ⟨heq, hlen⟩ := splitAtIdx_sound tail (arg - 1) mid s0 below hsp
                  obtain ⟨htake, hdrop⟩ := splitOp_td (v := v) (x := s0) (below := below) hlen ha; have hex := isExactSetB_sound cs.rt s0 hsetb
                  refine ⟨advSt6 s rt' (mid ++ s0 :: below), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                  · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [heq], hfast, hown, rfl, hprev⟩
                  · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk, heq] at hstk; subst hstk; rw [← hrt] at ho hex; show stkE (arg + 1) arg 1 _ _ = _
                    refine (stkE_ok (outs := s0 :: mid.reverse) (r := { (beginInstr .SET_ADD { regs := regs, stack := v :: (mid ++ s0 :: below) }).regs with rt := rt' }) (by simp [beginInstr]; omega)
                      (by dsimp only [beginInstr]; rw [htake, list_getLastD_snoc, list_dropLast_snoc]; simp [stepEnv, hex, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) (by simp; omega)).trans
                      (by dsimp only [beginInstr]; rw [hdrop]; simp [List.reverse_reverse, show instrSize .SET_ADD = 1 from by decide])
              · simp [hsetb] at hstep
        | DICT_MERGE =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons upd tail =>
            simp only [hsk] at hstep; by_cases ha : arg < 1; · simp [ha] at hstep
            simp only [ha, ↓reduceIte] at hstep; cases hsp : splitAtIdx tail (arg - 1) with | none => simp [hsp] at hstep | some tr =>
              rcases tr with ⟨mid, d, b0⟩; cases b0 with | nil => simp [hsp] at hstep | cons x2 b1 =>
              cases b1 with | nil => simp [hsp] at hstep | cons x1 b2 => cases b2 with | nil => simp [hsp] at hstep | cons callable below =>
              simp only [hsp] at hstep; cases ho : om.dictMerge (evalCtx P om n) d upd cs.rt with | error _ _ => simp [ho] at hstep | ok opt rt' =>
                cases opt with | some _ => simp [ho] at hstep | none =>
                simp only [ho, Option.some.injEq] at hstep; subst hstep; obtain ⟨heq, hlen⟩ := splitAtIdx_sound tail (arg - 1) mid d (x2 :: x1 :: callable :: below) hsp
                refine ⟨advSt6 s rt' (mid ++ d :: x2 :: x1 :: callable :: below), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [heq], hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk, heq] at hstk; subst hstk; rw [← hrt] at ho
                  have hrew : upd :: (mid ++ d :: x2 :: x1 :: callable :: below) = (upd :: (mid ++ [d, x2, x1, callable])) ++ below := by simp
                  have htake : ((upd :: (mid ++ d :: x2 :: x1 :: callable :: below)).take (arg + 4)).reverse = ([callable, x1, x2, d] ++ mid.reverse) ++ [upd] := by
                    rw [hrew, list_take_app _ _ _ (by simp; omega)]; simp [List.reverse_append]
                  show stkK (arg + 4) (arg + 3) _ _ = _
                  refine (stkK_ok (outs := [callable, x1, x2, d] ++ mid.reverse) (r := { (beginInstr .DICT_MERGE { regs := regs, stack := upd :: (mid ++ d :: x2 :: x1 :: callable :: below) }).regs with rt := rt' }) (by simp [beginInstr]; omega)
                    (by dsimp only [beginInstr]; rw [htake, list_getLastD_snoc, list_dropLast_snoc]; simp [stepEnv, tryExc, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) (by simp; omega)).trans
                    (by dsimp only [beginInstr]; rw [hrew, list_drop_app _ _ _ (by simp; omega)]; simp [List.reverse_append, show instrSize .DICT_MERGE = 1 from by decide])
        | MAP_ADD =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons v t1 => cases t1 with | nil => simp [hsk] at hstep | cons key tail =>
            simp only [hsk] at hstep; by_cases ha : arg < 1; · simp [ha] at hstep
            simp only [ha, ↓reduceIte] at hstep; cases hsp : splitAtIdx tail (arg - 1) with | none => simp [hsp] at hstep | some tr =>
              rcases tr with ⟨mid, d, below⟩; simp only [hsp] at hstep; cases ho : (dictSet om (evalCtx P om n) d key v : RM Unit) cs.rt with | error _ _ => simp [ho] at hstep | ok u rt' =>
                cases u; simp only [ho, Option.some.injEq] at hstep; subst hstep; obtain ⟨heq, hlen⟩ := splitAtIdx_sound tail (arg - 1) mid d below hsp
                refine ⟨advSt6 s rt' (mid ++ d :: below), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [heq], hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk, heq] at hstk; subst hstk; rw [← hrt] at ho
                  have hrew : v :: key :: (mid ++ d :: below) = (v :: key :: (mid ++ [d])) ++ below := by simp
                  have htake : ((v :: key :: (mid ++ d :: below)).take (arg + 2)).reverse = (d :: mid.reverse) ++ [key, v] := by
                    rw [hrew, list_take_app _ _ _ (by simp; omega)]; simp [List.reverse_append]
                  have hdl : ((d :: mid.reverse) ++ [key, v]).dropLast.dropLast = d :: mid.reverse := by
                    rw [show [key, v] = [key] ++ [v] from rfl, ← List.append_assoc, list_dropLast_snoc, list_dropLast_snoc]
                  show stkE (arg + 2) arg 2 _ _ = _
                  refine (stkE_ok (outs := d :: mid.reverse) (r := { (beginInstr .MAP_ADD { regs := regs, stack := v :: key :: (mid ++ d :: below) }).regs with rt := rt' }) (by simp [beginInstr]; omega)
                    (by dsimp only [beginInstr]; rw [htake, hdl, list_getD_mid _ key v .null arg (by simp; omega), list_getD_last _ key v .null arg (by simp; omega)]; simp [stepEnv, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) (by simp; omega)).trans
                    (by dsimp only [beginInstr]; rw [hrew, list_drop_app _ _ _ (by simp; omega)]; simp [List.reverse_reverse, show instrSize .MAP_ADD = 1 from by decide])
        | SET_FUNCTION_ATTRIBUTE =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons fnVal t1 => cases t1 with | nil => simp [hsk] at hstep | cons attr rest =>
            simp only [hsk] at hstep; cases ho : (setFuncAttrBody arg attr fnVal : RM Unit) cs.rt with | error _ _ => simp [ho] at hstep | ok u rt' =>
              cases u; simp only [ho, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt6 s rt' (fnVal :: rest), ?_, runLoop_SET_FUNCTION_ATTRIBUTE_ok P om n s c arg fnVal attr rest rt' hcs his (by rw [hstk, hsk]) (by rw [hrt]; exact ho)⟩
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
        | WITH_EXCEPT_START =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons val t1 => cases t1 with | nil => simp [hsk] at hstep | cons x4 t2 =>
          cases t2 with | nil => simp [hsk] at hstep | cons x3 t3 => cases t3 with | nil => simp [hsk] at hstep | cons exitSelf t4 =>
          cases t4 with | nil => simp [hsk] at hstep | cons exitFunc rest =>
            simp only [hsk] at hstep; cases ho : (withExceptStartBody om (evalCtx P om n) exitFunc exitSelf val : RM Val) cs.rt with | error _ _ => simp [ho] at hstep | ok res rt' =>
              simp only [ho, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt6 s rt' (res :: val :: x4 :: x3 :: exitSelf :: exitFunc :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
              · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
              · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk] at hstk; subst hstk; rw [← hrt] at ho
                show WITH_EXCEPT_START _ _ = _; unfold WITH_EXCEPT_START; unfold withExceptStartBody at ho
                simp only [peekN, beginInstr, stepEnv, List.length_cons, show 5 ≤ rest.length + 1 + 1 + 1 + 1 + 1 by omega, ↓reduceIte,
                  List.take_succ_cons, List.take_zero, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append,
                  bind, EStateM.bind, BM.lift, RM.lift, liftM, monadLift, MonadLift.monadLift, pushAll, pure, EStateM.pure] at ho ⊢
                cases ht : typeOf val regs.rt with | error _ _ => rw [ht] at ho; cases ho | ok exc r1 =>
                  rw [ht] at ho; dsimp only at ho ⊢; cases he : excData val r1 with | error _ _ => rw [he] at ho; cases ho | ok ed r2 =>
                    rw [he] at ho; dsimp only at ho ⊢
                    cases hc2 : om.call (evalCtx P om n) exitFunc (if (exitSelf != .null) = true then [exitSelf, exc, val, if (ed.traceback == .null) = true then .none else ed.traceback] else [exc, val, if (ed.traceback == .null) = true then .none else ed.traceback]) [] r2 with
                    | error _ _ => rw [hc2] at ho; cases ho | ok _ _ => rw [hc2] at ho; dsimp only at ho ⊢; cases ho; simp [show instrSize .WITH_EXCEPT_START = 1 from by decide]
        | IMPORT_NAME =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons fromlist t1 => cases t1 with | nil => simp [hsk] at hstep | cons level rest =>
            simp only [hsk] at hstep; cases hn : c.names[arg >>> 2]? with | none => simp [hn] at hstep | some nm =>
              simp only [hn] at hstep; cases hp : importNamePure om (evalCtx P om n) cs arg nm fromlist level cs.rt with | none => simp [hp] at hstep | some pair =>
                rcases pair with ⟨res, rt'⟩; simp only [hp, Option.map_some, Option.some.injEq] at hstep; subst hstep
                refine ⟨advSt6 s rt' (res :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
                · have hfr := hfrEq; rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt hcs hfr; rw [hsk] at hstk; subst hstk
                  unfold importNamePure at hp; show stk 2 1 _ _ = _
                  by_cases hlazy : (arg &&& 2 == 0) = true
                  · simp only [hlazy, ↓reduceIte] at hp; by_cases hex : ∃ p : Val × Rt, ∀ stk, om.lazyImportName (evalCtx P om n) (frameAt6 cs cs.nextPc stk) nm fromlist level (arg &&& 1 != 0) cs.rt = .ok p.1 p.2
                    · simp only [hex, ↓reduceDIte, Option.some.injEq] at hp; have himp := Classical.choose_spec hex regs.frame.stack; rw [hp] at himp; rw [← hfr, ← hrt] at himp; simp at himp
                      exact (stk_ok (outs := [res]) (r := { (beginInstr .IMPORT_NAME { regs := regs, stack := fromlist :: level :: rest }).regs with rt := rt' }) (by simp [beginInstr])
                        (by simp [beginInstr, getName, getCode, getFrame, hcs, hn, hlazy, himp, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .IMPORT_NAME = 1 from by decide])
                    · simp only [hex, ↓reduceDIte] at hp; cases hp
                  · simp only [hlazy, Bool.false_eq_true, ↓reduceIte] at hp; by_cases hex : ∃ p : Val × Rt, ∀ stk, om.importName (evalCtx P om n) (frameAt6 cs cs.nextPc stk) nm fromlist level cs.rt = .ok p.1 p.2
                    · simp only [hex, ↓reduceDIte, Option.some.injEq] at hp; have himp := Classical.choose_spec hex regs.frame.stack; rw [hp] at himp; rw [← hfr, ← hrt] at himp; dsimp only at himp
                      exact (stk_ok (outs := [res]) (r := { (beginInstr .IMPORT_NAME { regs := regs, stack := fromlist :: level :: rest }).regs with rt := rt' }) (by simp [beginInstr])
                        (by simp [beginInstr, getName, getCode, getFrame, hcs, hn, hlazy, himp, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .IMPORT_NAME = 1 from by decide])
                    · simp only [hex, ↓reduceDIte] at hp; cases hp
        | EXTENDED_ARG =>
          dsimp only [] at hstep; cases hi2 : c.instrs[cs.nextPc + 1]? with | none => simp [hi2] at hstep | some ins2 =>
            rcases ins2 with ⟨op2, lo, cache2⟩; simp only [hi2] at hstep
            by_cases hc2 : cache2.isEmpty = true
            · simp only [hc2, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hstep
              have hce2 : cache2 = [] := List.isEmpty_iff.mp hc2; subst hce2
              have hi2s : c.instrs[s.regs.next + 1]? = some { op := op2, arg := lo } := by rw [hnext]; exact hi2
              unfold extArgStep at hstep
              cases op2 with
              | NOP => simp only [Option.some.injEq] at hstep; subst hstep; refine ⟨extSt6 s (s.regs.next + 1 + 1) s.regs.frame.fast s.stack, ?_, runLoop_EXT_ok P om n s _ c arg { op := .NOP, arg := lo } hcs his hi2s (by simp) (by simp [execOp, NOP, beginInstr, show instrSize .NOP = 1 from by decide, pure, EStateM.pure])⟩; exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (· + 2) hnext, hstk, hfast, hown, hrt, hprev⟩
              | NOT_TAKEN => simp only [Option.some.injEq] at hstep; subst hstep; refine ⟨extSt6 s (s.regs.next + 1 + 1) s.regs.frame.fast s.stack, ?_, runLoop_EXT_ok P om n s _ c arg { op := .NOT_TAKEN, arg := lo } hcs his hi2s (by simp) (by simp [execOp, NOT_TAKEN, NOP, beginInstr, show instrSize .NOT_TAKEN = 1 from by decide, pure, EStateM.pure])⟩; exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (· + 2) hnext, hstk, hfast, hown, hrt, hprev⟩
              | LOAD_SMALL_INT => simp only [Option.some.injEq] at hstep; subst hstep; refine ⟨extSt6 s (s.regs.next + 1 + 1) s.regs.frame.fast (.int ((arg <<< 8) ||| lo) :: s.stack), ?_, runLoop_EXT_ok P om n s _ c arg { op := .LOAD_SMALL_INT, arg := lo } hcs his hi2s (by simp) (by dsimp only [execOp, LOAD_SMALL_INT]; exact (stk_ok (outs := [.int ((arg <<< 8) ||| lo)]) (r := (beginInstr .LOAD_SMALL_INT { s with regs := { s.regs with next := s.regs.next + 1 } }).regs) (by simp [beginInstr]) (by simp [pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_SMALL_INT = 1 from by decide]))⟩; exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (· + 2) hnext, by simp [hstk], hfast, hown, hrt, hprev⟩
              | LOAD_CONST => cases hk : c.consts[(arg <<< 8) ||| lo]? with | none => simp [hk] at hstep | some k => simp only [hk, Option.map_some, Option.some.injEq] at hstep; subst hstep; refine ⟨extSt6 s (s.regs.next + 1 + 1) s.regs.frame.fast (k :: s.stack), ?_, runLoop_EXT_ok P om n s _ c arg { op := .LOAD_CONST, arg := lo } hcs his hi2s (by simp) (by dsimp only [execOp, LOAD_CONST]; exact (stk_ok (outs := [k]) (r := (beginInstr .LOAD_CONST { s with regs := { s.regs with next := s.regs.next + 1 } }).regs) (by simp [beginInstr]) (by simp [beginInstr, getConst, getCode, hcs, hk, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_CONST = 1 from by decide]))⟩; exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (· + 2) hnext, by simp [hstk], hfast, hown, hrt, hprev⟩
              | LOAD_FAST => cases hf : cs.fast[(arg <<< 8) ||| lo]? with | none => simp [hf] at hstep | some v => simp only [hf, Option.map_some, Option.some.injEq] at hstep; subst hstep; refine ⟨extSt6 s (s.regs.next + 1 + 1) s.regs.frame.fast (v :: s.stack), ?_, runLoop_EXT_ok P om n s _ c arg { op := .LOAD_FAST, arg := lo } hcs his hi2s (by simp) (by dsimp only [execOp, LOAD_FAST]; exact (stk_ok (outs := [v]) (r := (beginInstr .LOAD_FAST { s with regs := { s.regs with next := s.regs.next + 1 } }).regs) (by simp [beginInstr]) (by simp [beginInstr, getLocal, hfast, hf, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_FAST = 1 from by decide]))⟩; exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (· + 2) hnext, by simp [hstk], hfast, hown, hrt, hprev⟩
              | LOAD_FAST_BORROW => cases hf : cs.fast[(arg <<< 8) ||| lo]? with | none => simp [hf] at hstep | some v => simp only [hf, Option.map_some, Option.some.injEq] at hstep; subst hstep; refine ⟨extSt6 s (s.regs.next + 1 + 1) s.regs.frame.fast (v :: s.stack), ?_, runLoop_EXT_ok P om n s _ c arg { op := .LOAD_FAST_BORROW, arg := lo } hcs his hi2s (by simp) (by dsimp only [execOp, LOAD_FAST_BORROW]; exact (stk_ok (outs := [v]) (r := (beginInstr .LOAD_FAST_BORROW { s with regs := { s.regs with next := s.regs.next + 1 } }).regs) (by simp [beginInstr]) (by simp [beginInstr, getLocal, hfast, hf, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_FAST_BORROW = 1 from by decide]))⟩; exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (· + 2) hnext, by simp [hstk], hfast, hown, hrt, hprev⟩
              | STORE_FAST => cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons v rest => simp only [hsk, Option.some.injEq] at hstep; subst hstep; refine ⟨extSt6 s (s.regs.next + 1 + 1) (s.regs.frame.fast.setIfInBounds ((arg <<< 8) ||| lo) v) rest, ?_, runLoop_EXT_ok P om n s _ c arg { op := .STORE_FAST, arg := lo } hcs his hi2s (by simp) (by dsimp only [execOp, STORE_FAST]; exact (stk_ok (outs := []) (r := { (beginInstr .STORE_FAST { s with regs := { s.regs with next := s.regs.next + 1 } }).regs with frame := { (beginInstr .STORE_FAST { s with regs := { s.regs with next := s.regs.next + 1 } }).regs.frame with fast := s.regs.frame.fast.setIfInBounds ((arg <<< 8) ||| lo) v } }) (by simp [beginInstr, hstk, hsk]) (by simp [beginInstr, hstk, hsk, setLocal, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, hstk, hsk, show instrSize .STORE_FAST = 1 from by decide]))⟩; exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (· + 2) hnext, rfl, by simp [hfast], hown, hrt, hprev⟩
              | JUMP_FORWARD => simp only [Option.some.injEq] at hstep; subst hstep; refine ⟨extSt6 s (s.regs.next + 2 + ((arg <<< 8) ||| lo)) s.regs.frame.fast s.stack, ?_, runLoop_EXT_ok P om n s _ c arg { op := .JUMP_FORWARD, arg := lo } hcs his hi2s (by simp) (by simp [execOp, JUMP_FORWARD, beginInstr, show instrSize .JUMP_FORWARD = 1 from by decide, BM.lift, jumpBy]; omega)⟩; exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (fun x => x + 2 + ((arg <<< 8) ||| lo)) hnext, hstk, hfast, hown, hrt, hprev⟩
              | JUMP_BACKWARD => by_cases hp : (cs.rt.pendingExc == .null) = true
                                 · simp only [hp, ↓reduceIte, Option.some.injEq] at hstep; subst hstep; have hp' : (s.regs.rt.pendingExc == .null) = true := by rw [hrt]; exact hp
                                   refine ⟨extSt6 s (s.regs.next + 3 - ((arg <<< 8) ||| lo)) s.regs.frame.fast s.stack, ?_, runLoop_EXT_ok P om n s _ c arg { op := .JUMP_BACKWARD, arg := lo } hcs his hi2s (by simp) (by simp [execOp, JUMP_BACKWARD, _SPECIALIZE_JUMP_BACKWARD, _CHECK_PERIODIC, checkPeriodics, JUMP_BACKWARD_NO_INTERRUPT, jumpBy, beginInstr, show instrSize .JUMP_BACKWARD = 2 from by decide, BM.lift, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure, hp']; omega)⟩
                                   exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (fun x => x + 3 - ((arg <<< 8) ||| lo)) hnext, hstk, hfast, hown, hrt, hprev⟩
                                 · simp [hp] at hstep
              | JUMP_BACKWARD_NO_INTERRUPT => simp only [Option.some.injEq] at hstep; subst hstep; refine ⟨extSt6 s (s.regs.next + 2 - ((arg <<< 8) ||| lo)) s.regs.frame.fast s.stack, ?_, runLoop_EXT_ok P om n s _ c arg { op := .JUMP_BACKWARD_NO_INTERRUPT, arg := lo } hcs his hi2s (by simp) (by simp [execOp, JUMP_BACKWARD_NO_INTERRUPT, jumpBy, beginInstr, show instrSize .JUMP_BACKWARD_NO_INTERRUPT = 1 from by decide, BM.lift]; omega)⟩; exact ⟨hcode, hfn, hglob, hbuil, hloc, congrArg (· + 1) hnext, hret, congrArg (fun x => x + 2 - ((arg <<< 8) ||| lo)) hnext, hstk, hfast, hown, hrt, hprev⟩
              | _ => simp at hstep
            · simp [hc2] at hstep
        | _ => simp at hstep
      · simp [hcache] at hstep

end PyLean.Tier2.CevalSimExt
