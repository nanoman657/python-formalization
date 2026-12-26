import PyLean.Tier2.CevalSimExtBase

/-!
PyLean.Tier2.CevalSimExt8 — Family 8 opcodes (16 direct `Exec.step` same-frame base
CPython 3.15.2 opcodes), bringing `CevalSimExt` from 89 to 105 distinct base opcodes
without modifying frozen files.
-/

namespace PyLean.Tier2.CevalSimExt

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

private def loadGlobal8 (e : Env) (g b : Val) (name : String) (rt : Rt) : Option (Val × Rt) :=
  match (optItem e g name : RM (Option Val)) rt with
  | .ok (some v) rt' => some (v, rt')
  | .ok none rt1 => match (optItem e b name : RM (Option Val)) rt1 with
    | .ok (some v) rt2 => some (v, rt2) | _ => none
  | _ => none

private theorem loadGlobal8_sound (e : Env) (name : String) (v : Val) (r : Regs) (rt' : Rt)
    (h : loadGlobal8 e r.frame.globals r.frame.builtins name r.rt = some (v, rt')) :
    loadGlobal e name r = .ok v { r with rt := rt' } := by
  unfold loadGlobal8 at h; unfold loadGlobal
  cases hg : (optItem e r.frame.globals name : RM (Option Val)) r.rt with
  | error _ _ => simp [hg] at h
  | ok opt1 rt1 => cases opt1 with
    | some _ => simp only [hg, Option.some.injEq, Prod.mk.injEq] at h; rcases h with ⟨rfl, rfl⟩; simp [getFrame, RM.lift, hg, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, pure, EStateM.pure]
    | none => simp only [hg] at h; cases hb : (optItem e r.frame.builtins name : RM (Option Val)) rt1 with
      | error _ _ => simp [hb] at h
      | ok opt2 rt2 => cases opt2 with
        | none => simp [hb] at h
        | some _ => simp only [hb, Option.some.injEq, Prod.mk.injEq] at h; rcases h with ⟨rfl, rfl⟩; simp [getFrame, RM.lift, hg, hb, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, pure, EStateM.pure]

private def loadName8 (e : Env) (l g b : Val) (name : String) (rt : Rt) : Option (Val × Rt) :=
  if (l == .null) = true then none else
  match (optItem e l name : RM (Option Val)) rt with
  | .ok (some v) rt' => some (v, rt')
  | .ok none rt1 => match (dictGetStr g name : RM (Option Val)) rt1 with
    | .ok (some v) rt2 => some (v, rt2)
    | .ok none rt2 => match (optItem e b name : RM (Option Val)) rt2 with
      | .ok (some v) rt3 => some (v, rt3) | _ => none
    | _ => none
  | _ => none

private theorem loadName8_sound (e : Env) (name : String) (v : Val) (r : Regs) (rt' : Rt)
    (h : loadName8 e r.frame.locals r.frame.globals r.frame.builtins name r.rt = some (v, rt')) :
    loadName e name r = .ok v { r with rt := rt' } := by
  unfold loadName8 at h; unfold loadName
  by_cases hln : (r.frame.locals == .null) = true
  · simp [hln] at h
  · simp only [hln, Bool.false_eq_true, ↓reduceIte] at h
    cases hl : (optItem e r.frame.locals name : RM (Option Val)) r.rt with
    | error _ _ => simp [hl] at h
    | ok opt1 rt1 => cases opt1 with
      | some _ => simp only [hl, Option.some.injEq, Prod.mk.injEq] at h; rcases h with ⟨rfl, rfl⟩; simp [getFrame, hln, RM.lift, hl, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, pure, EStateM.pure]
      | none => simp only [hl] at h; cases hg : (dictGetStr r.frame.globals name : RM (Option Val)) rt1 with
        | error _ _ => simp [hg] at h
        | ok opt2 rt2 => cases opt2 with
          | some _ => simp only [hg, Option.some.injEq, Prod.mk.injEq] at h; rcases h with ⟨rfl, rfl⟩; simp [getFrame, hln, RM.lift, hl, hg, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, pure, EStateM.pure]
          | none => simp only [hg] at h; cases hb : (optItem e r.frame.builtins name : RM (Option Val)) rt2 with
            | error _ _ => simp [hb] at h
            | ok opt3 rt3 => cases opt3 with
              | none => simp [hb] at h
              | some _ => simp only [hb, Option.some.injEq, Prod.mk.injEq] at h; rcases h with ⟨rfl, rfl⟩; simp [getFrame, hln, RM.lift, hl, hg, hb, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, pure, EStateM.pure]

private def storeName8 (om : ObjModel) (ctx : Ctx) (l : Val) (name : String) (v : Val) (rt : Rt) : Option Rt :=
  if (l == .null) = true then none else
  match (isExactDict l : RM Bool) rt with
  | .ok true rt1 => match (dictSetStr l name v : RM Unit) rt1 with | .ok () rt2 => some rt2 | _ => none
  | .ok false rt1 => match om.setItem ctx l (.str name) v rt1 with | .ok () rt2 => some rt2 | _ => none
  | _ => none

private def setupAnnot8 (e : Env) (l : Val) (rt : Rt) : Option Rt :=
  if (l == .null) = true then none else
  match (optItem e l "__annotations__" : RM (Option Val)) rt with
  | .ok (some _) rt1 => some rt1
  | .ok none rt1 => match (mkDict : RM Val) rt1 with
    | .ok d rt2 => match e.om.setItem e.ctx l (.str "__annotations__") d rt2 with | .ok () rt3 => some rt3 | _ => none
    | _ => none
  | _ => none

private def loadDictOrDeref8 (e : Env) (cd : Val) (name : String) (fast : Array Val) (arg : Nat) (rt : Rt) :
    Option (Val × Rt) :=
  match (optItem e cd name : RM (Option Val)) rt with
  | .ok (some v) rt1 => some (v, rt1)
  | .ok none rt1 => match fast[arg]? with
    | some cell => match (cellGet cell : RM Val) rt1 with
      | .ok v rt2 => if (v == .null) = false then some (v, rt2) else none
      | _ => none
    | none => none
  | _ => none

/-- Family 8 step function: 16 direct `Exec.step` same-frame base opcodes. -/
def cevalStepFamily8 (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option CevalStateExt :=
  match P[cs.codeIdx]? with
  | none => none
  | some c => match c.instrs[cs.nextPc]? with
    | none => none
    | some { op, arg, cache } =>
      if !cache.isEmpty then none else
      let e := stepEnv P om n { op := op, arg := arg } cs.nextPc
      match op, cs.stack with
      | .END_SEND, v :: _ :: _ :: rest => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := v :: rest }
      | .LOAD_LOCALS, st =>
          if (cs.locals == .null) = false then some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := cs.locals :: st } else none
      | .EXIT_INIT_CHECK, .none :: rest => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := rest }
      | .DELETE_DEREF, st => match cs.fast[arg]? with
          | some cell => match (cellGet cell : RM Val) cs.rt with
            | .ok old rt1 => if (old == .null) = false then match (cellSet cell .null : RM Unit) rt1 with
                | .ok () rt2 => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt2, stack := st } | _ => none
              else none
            | _ => none
          | none => none
      | .DELETE_GLOBAL, st => match c.names[arg]? with
          | some nm => match (dictPopStr cs.globals nm : RM Bool) cs.rt with
            | .ok true rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := st } | _ => none
          | none => none
      | .DELETE_NAME, st => match c.names[arg]? with
          | some nm => if (cs.locals == .null) = false then match om.delItem (evalCtx P om n) cs.locals (.str nm) cs.rt with
              | .ok () rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := st } | _ => none
            else none
          | none => none
      | .STORE_NAME, v :: rest => match c.names[arg]? with
          | some nm => (storeName8 om (evalCtx P om n) cs.locals nm v cs.rt).map fun rt' =>
              { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := rest }
          | none => none
      | .LOAD_NAME, st => match c.names[arg]? with
          | some nm => (loadName8 e cs.locals cs.globals cs.builtins nm cs.rt).map fun (v, rt') =>
              { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := v :: st }
          | none => none
      | .LOAD_FROM_DICT_OR_GLOBALS, m :: rest => match c.names[arg]? with
          | some nm => match (optItem e m nm : RM (Option Val)) cs.rt with
            | .ok (some v) rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := v :: rest }
            | .ok none rt1 => (loadGlobal8 e cs.globals cs.builtins nm rt1).map fun (v, rt2) =>
                { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt2, stack := v :: rest }
            | _ => none
          | none => none
      | .LOAD_FROM_DICT_OR_DEREF, cd :: rest =>
          (loadDictOrDeref8 e cd (c.localsplusnames.getD arg "") cs.fast arg cs.rt).map fun (v, rt') =>
            { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := v :: rest }
      | .GET_LEN, o :: rest => match om.length (evalCtx P om n) o cs.rt with
          | .ok len rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := .int len :: o :: rest } | _ => none
      | .MATCH_SEQUENCE, subj :: rest => match (om.isSequence subj : RM Bool) cs.rt with
          | .ok b rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := .bool b :: subj :: rest } | _ => none
      | .MATCH_KEYS, k :: subj :: rest => match om.matchKeys (evalCtx P om n) subj k cs.rt with
          | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: k :: subj :: rest } | _ => none
      | .MATCH_CLASS, names :: t :: subj :: rest => match om.matchClass (evalCtx P om n) subj t arg names cs.rt with
          | .ok opt rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := opt.getD .none :: rest } | _ => none
      | .BUILD_TEMPLATE, b :: a :: rest => match om.buildTemplate (evalCtx P om n) a b cs.rt with
          | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest } | _ => none
      | .SETUP_ANNOTATIONS, st => (setupAnnot8 e cs.locals cs.rt).map fun rt' =>
          { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := st }
      | _, _ => none

private abbrev advSt8 (s : St) (rt' : Rt) (stk' : List Val) : St :=
  { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next }, next := s.regs.next + 1 }, stack := stk' }

theorem cevalStepFamily8_sim (P : Program) (om : ObjModel) (n : Nat)
    (cs cs' : CevalStateExt) (s : St)
    (hrel : CevalRelExt cs s) (hstep : cevalStepFamily8 P om n cs = some cs') :
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepFamily8 at hstep
  cases hc : P[cs.codeIdx]? with | none => simp [hc] at hstep | some c =>
    have hcs : P[s.regs.frame.code]? = some c := by rw [hcode]; exact hc
    simp only [hc] at hstep; cases hi : c.instrs[cs.nextPc]? with | none => simp [hi] at hstep | some ins =>
      have his : c.instrs[s.regs.next]? = some ins := by rw [hnext]; exact hi
      simp only [hi] at hstep; rcases ins with ⟨op, arg, cache⟩
      by_cases hcache : cache.isEmpty = true
      · simp only [hcache, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hstep
        have hcs0 : cache = [] := List.isEmpty_iff.mp hcache; subst hcs0
        cases op with
        | END_SEND =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons v t1 =>
            cases t1 with | nil => simp [hsk] at hstep | cons x t2 =>
            cases t2 with | nil => simp [hsk] at hstep | cons recv rest =>
            simp only [hsk, Option.some.injEq] at hstep; subst hstep
            refine ⟨advSt8 s s.regs.rt (v :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
            · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, hrt, hprev⟩
            · rcases s with ⟨regs, stk0⟩; simp only [] at hstk; rw [hsk] at hstk; subst hstk; show stk 3 1 _ _ = _
              exact (stk_ok (outs := [v]) (r := (beginInstr .END_SEND { regs := regs, stack := v :: x :: recv :: rest }).regs) (by simp [beginInstr]) (by simp [beginInstr, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .END_SEND = 1 from by decide])
        | LOAD_LOCALS =>
          dsimp only [] at hstep; by_cases hln : (cs.locals == .null) = false
          · simp only [hln, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
            refine ⟨advSt8 s s.regs.rt (s.regs.frame.locals :: s.stack), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
            · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [hloc, hstk], hfast, hown, hrt, hprev⟩
            · rcases s with ⟨regs, stk0⟩; simp only [] at hloc; rw [← hloc] at hln; show stk 0 1 _ _ = _
              exact (stk_ok (outs := [regs.frame.locals]) (r := (beginInstr .LOAD_LOCALS { regs := regs, stack := stk0 }).regs) (by simp [beginInstr]) (by simp [beginInstr, getFrame, hln, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_LOCALS = 1 from by decide])
          · simp [hln] at hstep
        | EXIT_INIT_CHECK =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons v rest =>
            cases v <;> simp [hsk] at hstep; subst hstep
            refine ⟨advSt8 s s.regs.rt rest, ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
            · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, hrt, hprev⟩
            · rcases s with ⟨regs, stk0⟩; simp only [] at hstk; rw [hsk] at hstk; subst hstk; show stkK 1 0 _ _ = _
              exact (stkK_ok (outs := []) (r := (beginInstr .EXIT_INIT_CHECK { regs := regs, stack := .none :: rest }).regs) (by simp [beginInstr]) (by simp [beginInstr, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .EXIT_INIT_CHECK = 1 from by decide])
        | DELETE_DEREF =>
          dsimp only [] at hstep; cases hf : cs.fast[arg]? with | none => simp [hf] at hstep | some cell =>
            simp only [hf] at hstep; cases hcg : (cellGet cell : RM Val) cs.rt with | error _ _ => simp [hcg] at hstep | ok old rt1 =>
              simp only [hcg] at hstep; by_cases hnn : (old == .null) = false
              · simp only [hnn, ↓reduceIte] at hstep; cases hcsg : (cellSet cell .null : RM Unit) rt1 with | error _ _ => simp [hcsg] at hstep | ok u rt2 =>
                  cases u; simp only [hcsg, Option.some.injEq] at hstep; subst hstep
                  refine ⟨advSt8 s rt2 s.stack, ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                  · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, hstk, hfast, hown, rfl, hprev⟩
                  · rcases s with ⟨regs, stk0⟩; simp only [] at hfast hrt; rw [← hfast] at hf; rw [← hrt] at hcg; show stk 0 0 _ _ = _
                    exact (stk_ok (outs := []) (r := { (beginInstr .DELETE_DEREF { regs := regs, stack := stk0 }).regs with rt := rt2 }) (by simp [beginInstr]) (by simp [beginInstr, getLocal, hf, hcg, hnn, hcsg, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .DELETE_DEREF = 1 from by decide])
              · simp [hnn] at hstep
        | DELETE_GLOBAL =>
          dsimp only [] at hstep; cases hn : c.names[arg]? with | none => simp [hn] at hstep | some nm =>
            simp only [hn] at hstep; cases hp : (dictPopStr cs.globals nm : RM Bool) cs.rt with | error _ _ => simp [hp] at hstep | ok found rt' =>
              cases found with | false => simp [hp] at hstep | true =>
                simp only [hp, Option.some.injEq] at hstep; subst hstep
                refine ⟨advSt8 s rt' s.stack, ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, hstk, hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hcs hglob hrt; rw [← hglob, ← hrt] at hp; show stk 0 0 _ _ = _
                  exact (stk_ok (outs := []) (r := { (beginInstr .DELETE_GLOBAL { regs := regs, stack := stk0 }).regs with rt := rt' }) (by simp [beginInstr]) (by simp [beginInstr, getName, getCode, getFrame, hcs, hn, hp, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .DELETE_GLOBAL = 1 from by decide])
        | DELETE_NAME =>
          dsimp only [] at hstep; cases hn : c.names[arg]? with | none => simp [hn] at hstep | some nm =>
            simp only [hn] at hstep; by_cases hln : (cs.locals == .null) = false
            · simp only [hln, ↓reduceIte] at hstep; cases hd : om.delItem (evalCtx P om n) cs.locals (.str nm) cs.rt with | error _ _ => simp [hd] at hstep | ok u rt' =>
                cases u; simp only [hd, Option.some.injEq] at hstep; subst hstep
                refine ⟨advSt8 s rt' s.stack, ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, hstk, hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hcs hloc hrt; rw [← hloc] at hln hd; rw [← hrt] at hd; show stk 0 0 _ _ = _
                  exact (stk_ok (outs := []) (r := { (beginInstr .DELETE_NAME { regs := regs, stack := stk0 }).regs with rt := rt' }) (by simp [beginInstr]) (by simp [beginInstr, stepEnv, getName, getCode, getFrame, hcs, hn, hln, tryExc, hd, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .DELETE_NAME = 1 from by decide])
            · simp [hln] at hstep
        | STORE_NAME =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons v rest =>
            simp only [hsk] at hstep; cases hn : c.names[arg]? with | none => simp [hn] at hstep | some nm =>
              simp only [hn] at hstep; cases hs8 : storeName8 om (evalCtx P om n) cs.locals nm v cs.rt with | none => simp [hs8] at hstep | some rt' =>
                simp only [hs8, Option.map_some, Option.some.injEq] at hstep; subst hstep
                refine ⟨advSt8 s rt' rest, ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hcs hloc hrt hstk; rw [hsk] at hstk; subst hstk
                  unfold storeName8 at hs8; rw [← hloc, ← hrt] at hs8; show stk 1 0 _ _ = _
                  by_cases hln : (regs.frame.locals == .null) = true
                  · simp [hln] at hs8
                  · simp only [hln, Bool.false_eq_true, ↓reduceIte] at hs8; cases hed : (isExactDict regs.frame.locals : RM Bool) regs.rt with | error _ _ => simp [hed] at hs8 | ok b rt1 =>
                    cases b with
                    | true =>
                      simp only [hed] at hs8; cases hds : (dictSetStr regs.frame.locals nm v : RM Unit) rt1 with | error _ _ => simp [hds] at hs8 | ok u rt2 =>
                        cases u; simp only [hds, Option.some.injEq] at hs8; subst hs8
                        exact (stk_ok (outs := []) (r := { (beginInstr .STORE_NAME { regs := regs, stack := v :: rest }).regs with rt := rt2 }) (by simp [beginInstr]) (by simp [beginInstr, stepEnv, getName, getCode, getFrame, hcs, hn, hln, hed, hds, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .STORE_NAME = 1 from by decide])
                    | false =>
                      simp only [hed] at hs8; cases hsi : om.setItem (evalCtx P om n) regs.frame.locals (.str nm) v rt1 with | error _ _ => simp [hsi] at hs8 | ok u rt2 =>
                        cases u; simp only [hsi, Option.some.injEq] at hs8; subst hs8
                        exact (stk_ok (outs := []) (r := { (beginInstr .STORE_NAME { regs := regs, stack := v :: rest }).regs with rt := rt2 }) (by simp [beginInstr]) (by simp [beginInstr, stepEnv, getName, getCode, getFrame, hcs, hn, hln, hed, hsi, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .STORE_NAME = 1 from by decide])
        | LOAD_NAME =>
          dsimp only [] at hstep; cases hn : c.names[arg]? with | none => simp [hn] at hstep | some nm =>
            simp only [hn] at hstep; cases hln : loadName8 (stepEnv P om n { op := .LOAD_NAME, arg := arg } cs.nextPc) cs.locals cs.globals cs.builtins nm cs.rt with
            | none => simp [hln] at hstep | some pair =>
              rcases pair with ⟨v, rt'⟩; simp only [hln, Option.map_some, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt8 s rt' (v :: s.stack), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
              · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [hstk], hfast, hown, rfl, hprev⟩
              · rcases s with ⟨regs, stk0⟩; simp only [] at hcs hloc hglob hbuil hrt hnext; show stk 0 1 _ _ = _
                have hln' := loadName8_sound (stepEnv P om n { op := .LOAD_NAME, arg := arg } regs.next) nm v
                  (beginInstr .LOAD_NAME { regs := regs, stack := stk0 }).regs rt' (by simpa [beginInstr, hloc, hglob, hbuil, hrt, hnext] using hln)
                simp [beginInstr] at hln'
                exact (stk_ok (outs := [v]) (r := { (beginInstr .LOAD_NAME { regs := regs, stack := stk0 }).regs with rt := rt' }) (by simp [beginInstr]) (by simp [beginInstr, getName, getCode, hcs, hn, hln', bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_NAME = 1 from by decide])
        | LOAD_FROM_DICT_OR_GLOBALS =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons m rest =>
            simp only [hsk] at hstep; cases hn : c.names[arg]? with | none => simp [hn] at hstep | some nm =>
              simp only [hn] at hstep; cases ho : (optItem (stepEnv P om n { op := .LOAD_FROM_DICT_OR_GLOBALS, arg := arg } cs.nextPc) m nm : RM (Option Val)) cs.rt with
              | error _ _ => simp [ho] at hstep | ok opt rt1 => cases opt with
                | some v =>
                  simp only [ho, Option.some.injEq] at hstep; subst hstep
                  refine ⟨advSt8 s rt1 (v :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                  · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
                  · rcases s with ⟨regs, stk0⟩; simp only [] at hcs hrt hnext hstk; rw [hsk] at hstk; subst hstk; show stk 1 1 _ _ = _
                    have ho' : (optItem (stepEnv P om n { op := .LOAD_FROM_DICT_OR_GLOBALS, arg := arg } regs.next) m nm : RM (Option Val)) regs.rt = .ok (some v) rt1 := by simpa [hrt, hnext] using ho
                    exact (stk_ok (outs := [v]) (r := { (beginInstr .LOAD_FROM_DICT_OR_GLOBALS { regs := regs, stack := m :: rest }).regs with rt := rt1 }) (by simp [beginInstr]) (by simp [beginInstr, getName, getCode, hcs, hn, ho', RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_FROM_DICT_OR_GLOBALS = 1 from by decide])
                | none =>
                  simp only [ho] at hstep; cases hg : loadGlobal8 (stepEnv P om n { op := .LOAD_FROM_DICT_OR_GLOBALS, arg := arg } cs.nextPc) cs.globals cs.builtins nm rt1 with
                  | none => simp [hg] at hstep | some pair =>
                    rcases pair with ⟨v, rt2⟩; simp only [hg, Option.map_some, Option.some.injEq] at hstep; subst hstep
                    refine ⟨advSt8 s rt2 (v :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                    · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
                    · rcases s with ⟨regs, stk0⟩; simp only [] at hcs hglob hbuil hrt hnext hstk; rw [hsk] at hstk; subst hstk; show stk 1 1 _ _ = _
                      have ho' : (optItem (stepEnv P om n { op := .LOAD_FROM_DICT_OR_GLOBALS, arg := arg } regs.next) m nm : RM (Option Val)) regs.rt = .ok none rt1 := by simpa [hrt, hnext] using ho
                      have hg' := loadGlobal8_sound (stepEnv P om n { op := .LOAD_FROM_DICT_OR_GLOBALS, arg := arg } regs.next) nm v
                        { (beginInstr .LOAD_FROM_DICT_OR_GLOBALS { regs := regs, stack := m :: rest }).regs with rt := rt1 } rt2 (by simpa [beginInstr, hglob, hbuil, hnext] using hg)
                      simp [beginInstr] at hg'
                      exact (stk_ok (outs := [v]) (r := { (beginInstr .LOAD_FROM_DICT_OR_GLOBALS { regs := regs, stack := m :: rest }).regs with rt := rt2 }) (by simp [beginInstr]) (by simp [beginInstr, getName, getCode, hcs, hn, ho', hg', RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_FROM_DICT_OR_GLOBALS = 1 from by decide])
        | LOAD_FROM_DICT_OR_DEREF =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons cd rest =>
            simp only [hsk] at hstep; cases hld : loadDictOrDeref8 (stepEnv P om n { op := .LOAD_FROM_DICT_OR_DEREF, arg := arg } cs.nextPc) cd (c.localsplusnames.getD arg "") cs.fast arg cs.rt with
            | none => simp only [Array.getD_eq_getD_getElem?] at hld; simp [hld] at hstep | some pair =>
              rcases pair with ⟨v, rt'⟩; simp only [hld, Option.map_some, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt8 s rt' (v :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
              · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
              · rcases s with ⟨regs, stk0⟩; simp only [] at hcs hfast hrt hnext hstk; rw [hsk] at hstk; subst hstk
                unfold loadDictOrDeref8 at hld; rw [← hfast, ← hrt, ← hnext] at hld; simp only [Array.getD_eq_getD_getElem?] at hld; show stkK 1 1 _ _ = _
                cases ho : (optItem (stepEnv P om n { op := .LOAD_FROM_DICT_OR_DEREF, arg := arg } regs.next) cd (c.localsplusnames[arg]?.getD "") : RM (Option Val)) regs.rt with
                | error _ _ => simp [ho] at hld | ok opt rt1 => cases opt with
                  | some v1 =>
                    simp only [ho, Option.some.injEq, Prod.mk.injEq] at hld; rcases hld with ⟨rfl, rfl⟩
                    exact (stkK_ok (outs := [v1]) (r := { (beginInstr .LOAD_FROM_DICT_OR_DEREF { regs := regs, stack := cd :: rest }).regs with rt := rt1 }) (by simp [beginInstr]) (by simp [beginInstr, getCode, hcs, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_FROM_DICT_OR_DEREF = 1 from by decide])
                  | none =>
                    simp only [ho] at hld; cases hf : regs.frame.fast[arg]? with | none => simp [hf] at hld | some cell =>
                      simp only [hf] at hld; cases hcg : (cellGet cell : RM Val) rt1 with | error _ _ => simp [hcg] at hld | ok v0 rt2 =>
                        simp only [hcg] at hld; by_cases hnn : (v0 == .null) = false
                        · simp only [hnn, ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at hld; rcases hld with ⟨rfl, rfl⟩
                          exact (stkK_ok (outs := [v0]) (r := { (beginInstr .LOAD_FROM_DICT_OR_DEREF { regs := regs, stack := cd :: rest }).regs with rt := rt2 }) (by simp [beginInstr]) (by simp [beginInstr, getCode, getLocal, hcs, ho, hf, hcg, (by simpa using hnn : v0 ≠ .null), RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .LOAD_FROM_DICT_OR_DEREF = 1 from by decide])
                        · simp [hnn] at hld
        | GET_LEN =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons o rest =>
            simp only [hsk] at hstep; cases ho : om.length (evalCtx P om n) o cs.rt with | error _ _ => simp [ho] at hstep | ok len rt' =>
              simp only [ho, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt8 s rt' (.int len :: o :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
              · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
              · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk] at hstk; subst hstk; rw [← hrt] at ho; show stkK 1 2 _ _ = _
                exact (stkK_ok (outs := [o, .int len]) (r := { (beginInstr .GET_LEN { regs := regs, stack := o :: rest }).regs with rt := rt' }) (by simp [beginInstr]) (by simp [beginInstr, stepEnv, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .GET_LEN = 1 from by decide])
        | MATCH_SEQUENCE =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons subj rest =>
            simp only [hsk] at hstep; cases ho : (om.isSequence subj : RM Bool) cs.rt with | error _ _ => simp [ho] at hstep | ok b rt' =>
              simp only [ho, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt8 s rt' (.bool b :: subj :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
              · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
              · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk] at hstk; subst hstk; rw [← hrt] at ho; show stk 1 2 _ _ = _
                exact (stk_ok (outs := [subj, .bool b]) (r := { (beginInstr .MATCH_SEQUENCE { regs := regs, stack := subj :: rest }).regs with rt := rt' }) (by simp [beginInstr]) (by simp [beginInstr, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .MATCH_SEQUENCE = 1 from by decide])
        | MATCH_KEYS =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons k t1 =>
            cases t1 with | nil => simp [hsk] at hstep | cons subj rest =>
            simp only [hsk] at hstep; cases ho : om.matchKeys (evalCtx P om n) subj k cs.rt with | error _ _ => simp [ho] at hstep | ok res rt' =>
              simp only [ho, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt8 s rt' (res :: k :: subj :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
              · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
              · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk] at hstk; subst hstk; rw [← hrt] at ho; show stkK 2 3 _ _ = _
                exact (stkK_ok (outs := [subj, k, res]) (r := { (beginInstr .MATCH_KEYS { regs := regs, stack := k :: subj :: rest }).regs with rt := rt' }) (by simp [beginInstr]) (by simp [beginInstr, stepEnv, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .MATCH_KEYS = 1 from by decide])
        | MATCH_CLASS =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons names t1 =>
            cases t1 with | nil => simp [hsk] at hstep | cons t t2 =>
            cases t2 with | nil => simp [hsk] at hstep | cons subj rest =>
            simp only [hsk] at hstep; cases ho : om.matchClass (evalCtx P om n) subj t arg names cs.rt with | error _ _ => simp [ho] at hstep | ok opt rt' =>
              simp only [ho, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt8 s rt' (opt.getD .none :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
              · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
              · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk] at hstk; subst hstk; rw [← hrt] at ho; show stkK 3 1 _ _ = _
                exact (stkK_ok (outs := [opt.getD .none]) (r := { (beginInstr .MATCH_CLASS { regs := regs, stack := names :: t :: subj :: rest }).regs with rt := rt' }) (by simp [beginInstr]) (by cases opt <;> simp [beginInstr, stepEnv, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .MATCH_CLASS = 1 from by decide])
        | BUILD_TEMPLATE =>
          cases hsk : cs.stack with | nil => simp [hsk] at hstep | cons b t1 =>
            cases t1 with | nil => simp [hsk] at hstep | cons a rest =>
            simp only [hsk] at hstep; cases ho : om.buildTemplate (evalCtx P om n) a b cs.rt with | error _ _ => simp [ho] at hstep | ok res rt' =>
              simp only [ho, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt8 s rt' (res :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
              · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
              · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk] at hstk; subst hstk; rw [← hrt] at ho; show stk 2 1 _ _ = _
                exact (stk_ok (outs := [res]) (r := { (beginInstr .BUILD_TEMPLATE { regs := regs, stack := b :: a :: rest }).regs with rt := rt' }) (by simp [beginInstr]) (by simp [beginInstr, stepEnv, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .BUILD_TEMPLATE = 1 from by decide])
        | SETUP_ANNOTATIONS =>
          dsimp only [] at hstep; cases hsa : setupAnnot8 (stepEnv P om n { op := .SETUP_ANNOTATIONS, arg := arg } cs.nextPc) cs.locals cs.rt with
          | none => simp [hsa] at hstep | some rt' =>
            simp only [hsa, Option.map_some, Option.some.injEq] at hstep; subst hstep
            refine ⟨advSt8 s rt' s.stack, ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
            · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, hstk, hfast, hown, rfl, hprev⟩
            · rcases s with ⟨regs, stk0⟩; simp only [] at hloc hrt hnext
              unfold setupAnnot8 at hsa; rw [← hloc, ← hrt, ← hnext] at hsa; show stk 0 0 _ _ = _
              by_cases hln : (regs.frame.locals == .null) = true
              · simp [hln] at hsa
              · simp only [hln, Bool.false_eq_true, ↓reduceIte] at hsa
                cases ho : (optItem (stepEnv P om n { op := .SETUP_ANNOTATIONS, arg := arg } regs.next) regs.frame.locals "__annotations__" : RM (Option Val)) regs.rt with
                | error _ _ => simp [ho] at hsa | ok opt rt1 => cases opt with
                  | some _ =>
                    simp only [ho, Option.some.injEq] at hsa; subst hsa
                    exact (stk_ok (outs := []) (r := { (beginInstr .SETUP_ANNOTATIONS { regs := regs, stack := stk0 }).regs with rt := rt1 }) (by simp [beginInstr]) (by simp [beginInstr, getFrame, hln, ho, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .SETUP_ANNOTATIONS = 1 from by decide])
                  | none =>
                    simp only [ho] at hsa; cases hmd : (mkDict : RM Val) rt1 with | error _ _ => simp [hmd] at hsa | ok d rt2 =>
                      simp only [hmd] at hsa; cases hsi : om.setItem (evalCtx P om n) regs.frame.locals (.str "__annotations__") d rt2 with | error _ _ => simp [hsi] at hsa | ok u rt3 =>
                        cases u; simp only [hsi, Option.some.injEq] at hsa; subst hsa
                        exact (stk_ok (outs := []) (r := { (beginInstr .SETUP_ANNOTATIONS { regs := regs, stack := stk0 }).regs with rt := rt3 }) (by simp [beginInstr]) (by simp [beginInstr, stepEnv, getFrame, hln, ho, hmd, hsi, RM.lift, liftM, monadLift, MonadLift.monadLift, bind, EStateM.bind, pure, EStateM.pure]) rfl).trans (by simp [beginInstr, show instrSize .SETUP_ANNOTATIONS = 1 from by decide])
        | _ => simp at hstep
      · simp [hcache] at hstep

end PyLean.Tier2.CevalSimExt
