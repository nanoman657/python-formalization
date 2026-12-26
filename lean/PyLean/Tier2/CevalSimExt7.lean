import PyLean.Tier2.CevalSimExtBase
import PyLean.Bytecode.WPExt2

/-!
PyLean.Tier2.CevalSimExt7 — Family 7 opcodes (4 same-frame `WPExt2.lean` ops:
`CALL_INTRINSIC_2`, `LOAD_BUILD_CLASS`, `MATCH_MAPPING`, `STORE_SLICE`), bringing
`CevalSimExt` from 85 to 89 distinct CPython 3.15.2 base opcodes.
-/

namespace PyLean.Tier2.CevalSimExt

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

private def frameAt7 (cs : CevalStateExt) (ip : Nat) (fstack : List Val) : Frame :=
  { code := cs.codeIdx, funcobj := cs.funcobj, globals := cs.globals,
    builtins := cs.builtins, locals := cs.locals, instrPtr := ip,
    returnOffset := cs.returnOffset, fast := cs.fast, stack := fstack,
    owner := cs.owner }

private theorem frame_with_ip_eq7 (cs : CevalStateExt) (s : St)
    (hcode : s.regs.frame.code = cs.codeIdx) (hfn : s.regs.frame.funcobj = cs.funcobj)
    (hglob : s.regs.frame.globals = cs.globals) (hbuil : s.regs.frame.builtins = cs.builtins)
    (hloc : s.regs.frame.locals = cs.locals) (hret : s.regs.frame.returnOffset = cs.returnOffset)
    (hnext : s.regs.next = cs.nextPc) (hfast : s.regs.frame.fast = cs.fast)
    (hown : s.regs.frame.owner = cs.owner) :
    { s.regs.frame with instrPtr := s.regs.next } = frameAt7 cs cs.nextPc s.regs.frame.stack := by
  rcases s with ⟨⟨rt0, ⟨fc, ffo, fgl, fbu, flo, fip, fro, ffa, fsk, fow⟩, prev0, nx0⟩, stk0⟩
  simp only [] at hcode hfn hglob hbuil hloc hret hnext hfast hown
  simp only [frameAt7, hcode, hfn, hglob, hbuil, hloc, hret, hnext, hfast, hown]

/-- Uniformly check `om.intrinsic2` over any saved `frame.stack` (unconstrained by `CevalRelExt`). -/
private noncomputable def intrinsic2Pure (om : ObjModel) (ctx : Ctx) (cs : CevalStateExt)
    (arg : Nat) (v2 v1 : Val) (rt : Rt) : Option (Val × Rt) := by
  classical
  exact if h : ∃ p : Val × Rt, ∀ stk : List Val,
      om.intrinsic2 ctx (frameAt7 cs cs.nextPc stk) arg v2 v1 rt = .ok p.1 p.2
    then some (Classical.choose h) else none

private theorem intrinsic2Pure_sound (om : ObjModel) (ctx : Ctx) (cs : CevalStateExt)
    (arg : Nat) (v2 v1 res : Val) (rt rt' : Rt)
    (h : intrinsic2Pure om ctx cs arg v2 v1 rt = some (res, rt')) :
    ∀ stk : List Val, om.intrinsic2 ctx (frameAt7 cs cs.nextPc stk) arg v2 v1 rt = .ok res rt' := by
  classical
  unfold intrinsic2Pure at h
  by_cases hex : ∃ p : Val × Rt, ∀ stk : List Val,
      om.intrinsic2 ctx (frameAt7 cs cs.nextPc stk) arg v2 v1 rt = .ok p.1 p.2
  · simp only [hex, ↓reduceDIte, Option.some.injEq] at h
    have hs := Classical.choose_spec hex; rwa [h] at hs
  · simp [hex] at h

/-- Family 7 step function: 4 same-frame `WPExt2` opcodes. -/
noncomputable def cevalStepFamily7 (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option CevalStateExt :=
  match P[cs.codeIdx]? with
  | none => none
  | some c =>
      match c.instrs[cs.nextPc]? with
      | none => none
      | some { op, arg, cache } =>
          if !cache.isEmpty then none else
          match op, cs.stack with
          | .CALL_INTRINSIC_2, v1 :: v2 :: rest =>
              (intrinsic2Pure om (evalCtx P om n) cs arg v2 v1 cs.rt).map fun (res, rt') =>
                { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest }
          | .LOAD_BUILD_CLASS, st =>
              match (optItem (stepEnv P om n { op := .LOAD_BUILD_CLASS, arg := arg } cs.nextPc)
                      cs.builtins "__build_class__" : RM (Option Val)) cs.rt with
              | .ok (some b) rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := b :: st }
              | _ => none
          | .MATCH_MAPPING, subj :: rest =>
              match (om.isMapping subj : RM Bool) cs.rt with
              | .ok b rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := .bool b :: subj :: rest }
              | _ => none
          | .STORE_SLICE, stopV :: startV :: cont :: val :: rest =>
              let rt0 := { cs.rt with heap := cs.rt.heap.push (.slice startV stopV .none) }
              match om.setItem (evalCtx P om n) cont (.ref cs.rt.heap.size) val rt0 with
              | .ok () rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := rest }
              | _ => none
          | _, _ => none

private abbrev advSt7 (s : St) (rt' : Rt) (stk' : List Val) : St :=
  { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := s.regs.next }, next := s.regs.next + 1 }, stack := stk' }

theorem cevalStepFamily7_sim (P : Program) (om : ObjModel) (n : Nat)
    (cs cs' : CevalStateExt) (s : St)
    (hrel : CevalRelExt cs s) (hstep : cevalStepFamily7 P om n cs = some cs') :
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepFamily7 at hstep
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
        have hcs0 : cache = [] := List.isEmpty_iff.mp hcache; subst hcs0
        have hfrEq := frame_with_ip_eq7 cs s hcode hfn hglob hbuil hloc hret hnext hfast hown
        cases op with
        | CALL_INTRINSIC_2 =>
          cases hsk : cs.stack with
          | nil => simp [hsk] at hstep
          | cons v1 t1 =>
            cases t1 with
            | nil => simp [hsk] at hstep
            | cons v2 rest =>
              simp only [hsk] at hstep
              cases hp : intrinsic2Pure om (evalCtx P om n) cs arg v2 v1 cs.rt with
              | none => simp [hp] at hstep
              | some pair =>
                rcases pair with ⟨res, rt'⟩
                simp only [hp, Option.map_some, Option.some.injEq] at hstep; subst hstep
                have hcall := intrinsic2Pure_sound om (evalCtx P om n) cs arg v2 v1 res cs.rt rt' hp s.regs.frame.stack
                rw [← hfrEq, ← hrt] at hcall
                refine ⟨advSt7 s rt' (res :: rest), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
                · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hcall; rw [hsk] at hstk; subst hstk
                  show stkK 2 1 _ _ = _
                  exact (stkK_ok (outs := [res])
                    (r := { (beginInstr .CALL_INTRINSIC_2 { regs := regs, stack := v1 :: v2 :: rest }).regs with rt := rt' })
                    (by simp [beginInstr])
                    (by simp [beginInstr, stepEnv, getFrame, RM.lift, liftM, monadLift, MonadLift.monadLift,
                              bind, EStateM.bind, pure, EStateM.pure, hcall])
                    rfl).trans (by simp [beginInstr, show instrSize .CALL_INTRINSIC_2 = 1 from by decide])
        | LOAD_BUILD_CLASS =>
          dsimp only [] at hstep
          cases ho : (optItem (stepEnv P om n { op := .LOAD_BUILD_CLASS, arg := arg } cs.nextPc)
                        cs.builtins "__build_class__" : RM (Option Val)) cs.rt with
          | error _ _ => simp [ho] at hstep
          | ok opt rt' =>
            cases opt with
            | none => simp [ho] at hstep
            | some b =>
              simp only [ho, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt7 s rt' (b :: s.stack), ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
              · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, by simp [hstk], hfast, hown, rfl, hprev⟩
              · rcases s with ⟨regs, stk0⟩
                simp only [] at hbuil hrt hnext
                have ho' : (optItem (stepEnv P om n { op := .LOAD_BUILD_CLASS, arg := arg } regs.next)
                              regs.frame.builtins "__build_class__" : RM (Option Val)) regs.rt = .ok (some b) rt' := by
                  simpa [stepEnv, hbuil, hrt, hnext] using ho
                show stk 0 1 _ _ = _
                exact (stk_ok (outs := [b])
                  (r := { (beginInstr .LOAD_BUILD_CLASS { regs := regs, stack := stk0 }).regs with rt := rt' })
                  (by simp [beginInstr])
                  (by simp [beginInstr, getFrame, RM.lift, liftM, monadLift, MonadLift.monadLift,
                            bind, EStateM.bind, pure, EStateM.pure, ho'])
                  rfl).trans (by simp [beginInstr, show instrSize .LOAD_BUILD_CLASS = 1 from by decide])
        | MATCH_MAPPING =>
          cases hsk : cs.stack with
          | nil => simp [hsk] at hstep
          | cons subj rest =>
            simp only [hsk] at hstep
            cases ho : (om.isMapping subj : RM Bool) cs.rt with
            | error _ _ => simp [ho] at hstep
            | ok b rt' =>
              simp only [ho, Option.some.injEq] at hstep; subst hstep
              refine ⟨advSt7 s rt' (.bool b :: subj :: rest), ?_, runLoop_MATCH_MAPPING_ok P om n s c arg subj b rest rt' hcs his (by rw [hstk, hsk]) (by rw [hrt]; exact ho)⟩
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
        | STORE_SLICE =>
          cases hsk : cs.stack with
          | nil => simp [hsk] at hstep
          | cons stopV t1 =>
            cases t1 with
            | nil => simp [hsk] at hstep
            | cons startV t2 =>
              cases t2 with
              | nil => simp [hsk] at hstep
              | cons cont t3 =>
                cases t3 with
                | nil => simp [hsk] at hstep
                | cons val rest =>
                  simp only [hsk] at hstep
                  cases ho : om.setItem (evalCtx P om n) cont (.ref cs.rt.heap.size) val
                                { cs.rt with heap := cs.rt.heap.push (.slice startV stopV .none) } with
                  | error _ _ => simp [ho] at hstep
                  | ok u rt' =>
                    cases u; simp only [ho, Option.some.injEq] at hstep; subst hstep
                    refine ⟨advSt7 s rt' rest, ?_, runLoop_step_ok P om n s _ c _ hcs his (by simp) ?_⟩
                    · exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, congrArg (· + 1) hnext, rfl, hfast, hown, rfl, hprev⟩
                    · rcases s with ⟨regs, stk0⟩; simp only [] at hstk hrt; rw [hsk] at hstk; subst hstk; rw [← hrt] at ho
                      show (do _SPECIALIZE_STORE_SLICE; _STORE_SLICE _) _ = _
                      simp only [_SPECIALIZE_STORE_SLICE, bind, EStateM.bind, pure, EStateM.pure]
                      show stk 4 0 _ _ = _
                      exact (stk_ok (outs := [])
                        (r := { (beginInstr .STORE_SLICE { regs := regs, stack := stopV :: startV :: cont :: val :: rest }).regs with rt := rt' })
                        (by simp [beginInstr])
                        (by simp [beginInstr, buildSlice2, alloc, RM.lift, liftM, monadLift, MonadLift.monadLift,
                                  bind, EStateM.bind, pure, EStateM.pure, ho])
                        rfl).trans (by simp [beginInstr, show instrSize .STORE_SLICE = 1 from by decide])
        | _ => simp at hstep
      · simp [hcache] at hstep

end PyLean.Tier2.CevalSimExt
