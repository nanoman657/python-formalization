import PyLean.Tier2.CevalSimExtBase

/-!
PyLean.Tier2.CevalSimExt5 — Family 5 opcodes (4 remaining same-frame `WP.lean` opcodes
that fit `CevalRelExt` verbatim: `LOAD_GLOBAL`, `IMPORT_FROM`, `COPY_FREE_VARS`, `RERAISE`),
bringing `CevalSimExt` from 68 to 72 distinct CPython 3.15.2 base opcodes without modifying
`CevalSimExtBase.lean` or `CevalSimExt1..4.lean`.
-/

namespace PyLean.Tier2.CevalSimExt

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

/-- Pure heap-read helper matching `getFunc` without modifying `rt`. -/
private def getFuncPure (rt : Rt) (v : Val) : Option FuncObj :=
  match v with
  | .ref a =>
      match rt.heap[a]? with
      | some (.func f) => some f
      | _ => none
  | _ => none

private theorem getFuncPure_sound (rt : Rt) (v : Val) (f : FuncObj)
    (h : getFuncPure rt v = some f) : (getFunc v : RM FuncObj) rt = .ok f rt := by
  cases v with
  | ref a =>
      simp only [getFuncPure] at h
      cases hg : rt.heap[a]? with
      | none => simp [hg] at h
      | some obj =>
          cases obj <;> simp [hg] at h ⊢
          subst h
          simp [getFunc, getObj, hg, bind, EStateM.bind, pure, EStateM.pure]
  | _ => simp [getFuncPure] at h

/-- Pure heap-read helper matching `tupleItems` on a 1-element tuple without modifying `rt`. -/
private def tupleItem1Pure (rt : Rt) (v : Val) : Option Val :=
  match v with
  | .ref a =>
      match rt.heap[a]? with
      | some (.tuple items) =>
          match items.toList with
          | [c0] => some c0
          | _ => none
      | _ => none
  | _ => none

private theorem tupleItem1Pure_sound (rt : Rt) (v c0 : Val)
    (h : tupleItem1Pure rt v = some c0) :
    (tupleItems v : RM (Array Val)) rt = .ok #[c0] rt := by
  cases v with
  | ref a =>
      simp only [tupleItem1Pure] at h
      cases hg : rt.heap[a]? with
      | none => simp [hg] at h
      | some obj =>
          cases obj <;> simp [hg] at h ⊢
          rename_i items
          cases items using Array.casesOn with
          | mk xs =>
              cases xs with
              | nil => simp at h
              | cons x xs' =>
                  cases xs' with
                  | nil =>
                      simp at h; subst h
                      simp [tupleItems, getObj, hg, bind, EStateM.bind, pure, EStateM.pure]
                  | cons _ _ => simp at h
  | _ => simp [tupleItem1Pure] at h

/-- Pure helper mirroring `loadGlobal` lookup across globals then builtins. -/
private def loadGlobalPure (e : Env) (g b : Val) (name : String) (rt : Rt) : Option (Val × Rt) :=
  match (optItem e g name : RM (Option Val)) rt with
  | .ok (some v) rt' => some (v, rt')
  | .ok none rt1 =>
      match (optItem e b name : RM (Option Val)) rt1 with
      | .ok (some v) rt2 => some (v, rt2)
      | _ => none
  | _ => none

/-- Family 5 step function: 4 remaining same-frame `WP.lean` opcodes fitting `CevalRelExt`. -/
def cevalStepFamily5 (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option CevalStateExt :=
  match P[cs.codeIdx]? with
  | none => none
  | some c =>
      match c.instrs[cs.nextPc]? with
      | none => none
      | some { op, arg, cache } =>
          if !cache.isEmpty then none else
          match op, cs.stack with
          | .LOAD_GLOBAL, st =>
              match c.names[arg >>> 1]? with
              | some name =>
                  match loadGlobalPure (stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } cs.nextPc)
                          cs.globals cs.builtins name cs.rt with
                  | some (v, rt') =>
                      if arg &&& 1 = 0 then
                        some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 5, rt := rt', stack := v :: st }
                      else
                        some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 5, rt := rt', stack := .null :: v :: st }
                  | none => none
              | none => none
          | .IMPORT_FROM, from_ :: rest =>
              match c.names[arg]? with
              | some nm =>
                  match (om.isLazyImport from_ : RM Bool) cs.rt with
                  | .ok false rt1 =>
                      match om.importFrom (evalCtx P om n) from_ nm rt1 with
                      | .ok res rt2 =>
                          some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt2, stack := res :: from_ :: rest }
                      | _ => none
                  | _ => none
              | none => none
          | .COPY_FREE_VARS, st =>
              if arg = 1 then
                match getFuncPure cs.rt cs.funcobj with
                | some fnObj =>
                    match tupleItem1Pure cs.rt fnObj.closure with
                    | some c0 =>
                        some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                                       fast := cs.fast.setIfInBounds (c.nlocalsplus - 1) c0,
                                       stack := st }
                    | none => none
                | none => none
              else none
          | .RERAISE, ev :: rest =>
              if arg = 0 then
                match getExceptionHandler c.exceptiontable cs.nextPc with
                | some (handler, level, lasti) =>
                    let stk' :=
                      ev :: (if lasti then Val.tagged cs.nextPc :: rest.drop (rest.length - level)
                             else rest.drop (rest.length - level))
                    some { cs with ip := cs.nextPc, nextPc := handler, stack := stk' }
                | none => none
              else if arg = 1 then
                match rest with
                | .tagged lastiPtr :: rest2 =>
                    match getExceptionHandler c.exceptiontable cs.nextPc with
                    | some (handler, level, lasti) =>
                        let stk' :=
                          ev :: (if lasti then Val.tagged lastiPtr :: (.tagged lastiPtr :: rest2).drop ((.tagged lastiPtr :: rest2).length - level)
                                 else (.tagged lastiPtr :: rest2).drop ((.tagged lastiPtr :: rest2).length - level))
                        some { cs with ip := lastiPtr, nextPc := handler, stack := stk' }
                    | none => none
                | _ => none
              else none
          | _, _ => none

private theorem loadGlobal_of_optItem (e : Env) (name : String) (v : Val) (r : Regs) (rt' : Rt)
    (h : loadGlobalPure e r.frame.globals r.frame.builtins name r.rt = some (v, rt')) :
    loadGlobal e name r = .ok v { r with rt := rt' } := by
  unfold loadGlobalPure at h
  unfold loadGlobal
  simp only [getFrame, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift]
  cases hg : (optItem e r.frame.globals name : RM (Option Val)) r.rt with
  | error e0 rt0 => simp [hg] at h
  | ok opt1 rt1 =>
      cases opt1 with
      | some v0 =>
          simp only [hg, Option.some.injEq, Prod.mk.injEq] at h
          rcases h with ⟨rfl, rfl⟩
          simp [pure, EStateM.pure]
      | none =>
          simp only [hg] at h
          dsimp only []
          cases hb : (optItem e r.frame.builtins name : RM (Option Val)) rt1 with
          | error e0 rt2 => simp [hb] at h
          | ok opt2 rt2 =>
              cases opt2 with
              | none => simp [hb] at h
              | some v0 =>
                  simp only [hb, Option.some.injEq, Prod.mk.injEq] at h
                  rcases h with ⟨rfl, rfl⟩
                  simp [RM.lift, EStateM.bind, hb, pure, EStateM.pure]

theorem cevalStepFamily5_sim (P : Program) (om : ObjModel) (n : Nat)
    (cs cs' : CevalStateExt) (s : St)
    (hrel : CevalRelExt cs s) (hstep : cevalStepFamily5 P om n cs = some cs') :
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepFamily5 at hstep
  cases hc : P[cs.codeIdx]? with
  | none => simp [hc] at hstep
  | some c =>
      have hcs : P[s.regs.frame.code]? = some c := by rw [hcode]; exact hc
      simp only [hc] at hstep
      cases hi : c.instrs[cs.nextPc]? with
      | none => simp [hi] at hstep
      | some ins =>
          have his : c.instrs[s.regs.next]? = some ins := by rw [hnext]; exact hi
          simp only [hi] at hstep
          rcases ins with ⟨op, arg, cache⟩
          by_cases hcache : cache.isEmpty = true
          · simp only [hcache, Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hstep
            have hcs0 : cache = [] := List.isEmpty_iff.mp hcache
            subst hcs0
            cases op with
            | LOAD_GLOBAL =>
                dsimp only [] at hstep
                cases hn : c.names[arg >>> 1]? with
                | none => simp [hn] at hstep
                | some name =>
                    simp only [hn] at hstep
                    cases hres : loadGlobalPure (stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } cs.nextPc)
                                  cs.globals cs.builtins name cs.rt with
                    | none => simp only [hres] at hstep; cases hstep
                    | some pair =>
                        rcases pair with ⟨v, rt'⟩
                        have hgl : loadGlobal (stepEnv P om n { op := .LOAD_GLOBAL, arg := arg } s.regs.next) name
                            (beginInstr .LOAD_GLOBAL s).regs = .ok v { (beginInstr .LOAD_GLOBAL s).regs with rt := rt' } := by
                          apply loadGlobal_of_optItem
                          simpa [beginInstr, hglob, hbuil, hrt, hnext] using hres
                        by_cases hp : arg &&& 1 = 0
                        · simp only [hres, hp, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                          refine ⟨_, ?_, runLoop_LOAD_GLOBAL_ok0 P om n s c arg name v rt' hcs his hp hn hgl⟩
                          exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by rw [hstk], hfast, hown, rfl, hprev⟩
                        · have hp1 : arg &&& 1 = 1 := by
                            have hm : arg &&& 1 = arg % 2 := Nat.and_one_is_mod arg
                            omega
                          simp only [hres, hp, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                          refine ⟨_, ?_, runLoop_LOAD_GLOBAL_ok1 P om n s c arg name v rt' hcs his hp1 hn hgl⟩
                          exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by rw [hstk], hfast, hown, rfl, hprev⟩
            | IMPORT_FROM =>
                cases hsk : cs.stack with
                | nil => simp [hsk] at hstep
                | cons from_ rest =>
                    simp only [hsk] at hstep
                    cases hn : c.names[arg]? with
                    | none => simp [hn] at hstep
                    | some nm =>
                        simp only [hn] at hstep
                        cases hlazy : (om.isLazyImport from_ : RM Bool) cs.rt with
                        | error _ _ => simp [hlazy] at hstep
                        | ok b rt1 =>
                            cases b with
                            | true => simp [hlazy] at hstep
                            | false =>
                                simp only [hlazy] at hstep
                                cases himp : om.importFrom (evalCtx P om n) from_ nm rt1 with
                                | error _ _ => simp [himp] at hstep
                                | ok res rt2 =>
                                    simp only [himp, Option.some.injEq] at hstep; subst hstep
                                    refine ⟨{ regs := { s.regs with rt := rt2, frame := { s.regs.frame with instrPtr := s.regs.next },
                                                                    next := s.regs.next + 1 },
                                              stack := res :: from_ :: rest }, ?_, ?_⟩
                                    · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
                                    · refine runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_
                                      rcases s with ⟨regs, stk0⟩
                                      simp only [] at hstk hrt hcs hnext
                                      rw [hsk] at hstk; subst hstk; rw [← hrt] at hlazy
                                      show stkK 1 2 _ _ = _
                                      refine (stkK_ok (outs := [from_, res])
                                        (r := { (beginInstr .IMPORT_FROM { regs := regs, stack := from_ :: rest }).regs with rt := rt2 })
                                        (by simp [beginInstr]) ?_ rfl).trans ?_
                                      · simp [beginInstr, getName, getCode, hcs, hn, hlazy, himp,
                                              liftM, monadLift, MonadLift.monadLift, RM.lift,
                                              bind, EStateM.bind, pure, EStateM.pure]
                                      · simp [beginInstr, show instrSize .IMPORT_FROM = 1 from by decide]
            | COPY_FREE_VARS =>
                dsimp only [] at hstep
                by_cases ha : arg = 1
                · subst ha; simp only [↓reduceIte] at hstep
                  cases hgf : getFuncPure cs.rt cs.funcobj with
                  | none => simp [hgf] at hstep
                  | some fnObj =>
                      simp only [hgf] at hstep
                      cases hti : tupleItem1Pure cs.rt fnObj.closure with
                      | none => simp [hti] at hstep
                      | some c0 =>
                          simp only [hti, Option.some.injEq] at hstep; subst hstep
                          have hgf' : (getFunc s.regs.frame.funcobj : RM FuncObj) s.regs.rt = .ok fnObj s.regs.rt := by
                            rw [hfn, hrt]; exact getFuncPure_sound cs.rt cs.funcobj fnObj hgf
                          have hti' : (tupleItems fnObj.closure : RM (Array Val)) s.regs.rt = .ok #[c0] s.regs.rt := by
                            rw [hrt]; exact tupleItem1Pure_sound cs.rt fnObj.closure c0 hti
                          refine ⟨_, ?_, runLoop_COPY_FREE_VARS_1 P om n s c fnObj c0 hcs his hgf' hti'⟩
                          exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], hstk, by rw [hfast], hown, hrt, hprev⟩
                · simp [ha] at hstep
            | RERAISE =>
                cases hsk : cs.stack with
                | nil => simp [hsk] at hstep
                | cons ev rest =>
                    simp only [hsk] at hstep
                    by_cases ha0 : arg = 0
                    · subst ha0; simp only [↓reduceIte] at hstep
                      cases hhd : getExceptionHandler c.exceptiontable cs.nextPc with
                      | none => simp [hhd] at hstep
                      | some hinfo =>
                          rcases hinfo with ⟨handler, level, lasti⟩
                          simp only [hhd, Option.some.injEq] at hstep; subst hstep
                          have hhd' : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti) := by
                            rw [hnext]; exact hhd
                          refine ⟨_, ?_, runLoop_RERAISE_0_caught P om n s c ev rest handler level lasti
                            hcs his (by rw [hstk, hsk]) hhd'⟩
                          exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, rfl, by simp [hnext], hfast, hown, hrt, hprev⟩
                    · by_cases ha1 : arg = 1
                      · subst ha1; simp only [ha0, ↓reduceIte] at hstep
                        cases rest with
                        | nil => simp at hstep
                        | cons lp rest2 =>
                            cases lp with
                            | tagged lastiPtr =>
                                cases hhd : getExceptionHandler c.exceptiontable cs.nextPc with
                                | none => simp [hhd] at hstep
                                | some hinfo =>
                                    rcases hinfo with ⟨handler, level, lasti⟩
                                    simp only [hhd, Option.some.injEq] at hstep; subst hstep
                                    have hhd' : getExceptionHandler c.exceptiontable s.regs.next = some (handler, level, lasti) := by
                                      rw [hnext]; exact hhd
                                    refine ⟨_, ?_, runLoop_RERAISE_1_caught P om n s c ev lastiPtr rest2 handler level lasti
                                      hcs his (by rw [hstk, hsk]) hhd'⟩
                                    exact ⟨hcode, hfn, hglob, hbuil, hloc, rfl, hret, rfl, rfl, hfast, hown, hrt, hprev⟩
                            | _ => simp at hstep
                      · simp [ha0, ha1] at hstep
            | _ => simp at hstep
          · simp [hcache] at hstep

end PyLean.Tier2.CevalSimExt
