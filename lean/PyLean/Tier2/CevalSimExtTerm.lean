import PyLean.Registry
import PyLean.Tier2.CevalSimExtBase
import PyLean.Bytecode.WPExt2

/-!
PyLean.Tier2.CevalSimExtTerm — Exact terminal and control-flow bisimulation theorems
for the 4 non-same-frame/terminal opcodes outside `CevalSimExt.cevalStepExt`:
`INTERPRETER_EXIT`, `RAISE_VARARGS` (arg 0/1/2, caught and uncaught top-level),
`RETURN_GENERATOR`, and `YIELD_VALUE`.
-/

namespace PyLean.Tier2.CevalSimExtTerm

open PyLean.Registry
open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP
open PyLean.Tier2.CevalSimExt

private def frameAtT (cs : CevalStateExt) (ip : Nat) (fstack : List Val) : Frame :=
  { code := cs.codeIdx, funcobj := cs.funcobj, globals := cs.globals,
    builtins := cs.builtins, locals := cs.locals, instrPtr := ip,
    returnOffset := cs.returnOffset, fast := cs.fast, stack := fstack,
    owner := cs.owner }

private theorem frame_with_ip_eqT (cs : CevalStateExt) (s : St)
    (hcode : s.regs.frame.code = cs.codeIdx) (hfn : s.regs.frame.funcobj = cs.funcobj)
    (hglob : s.regs.frame.globals = cs.globals) (hbuil : s.regs.frame.builtins = cs.builtins)
    (hloc : s.regs.frame.locals = cs.locals) (hret : s.regs.frame.returnOffset = cs.returnOffset)
    (hnext : s.regs.next = cs.nextPc) (hfast : s.regs.frame.fast = cs.fast)
    (hown : s.regs.frame.owner = cs.owner) :
    { s.regs.frame with instrPtr := s.regs.next } = frameAtT cs cs.nextPc s.regs.frame.stack := by
  rcases s with ⟨⟨rt0, ⟨fc, ffo, fgl, fbu, flo, fip, fro, ffa, fsk, fow⟩, prev0, nx0⟩, stk0⟩
  simp only [] at hcode hfn hglob hbuil hloc hret hnext hfast hown
  simp only [frameAtT, hcode, hfn, hglob, hbuil, hloc, hret, hnext, hfast, hown]

private theorem tracebackHere_congr {P : Program} {f1 f2 : Frame} {ev : Val} {rt : Rt}
    (hown : f1.owner = f2.owner) (hcode : f1.code = f2.code) (hptr : f1.instrPtr = f2.instrPtr) :
    tracebackHere P f1 ev rt = tracebackHere P f2 ev rt := by
  have hfi : frameIncomplete P f1 = frameIncomplete P f2 := by
    simp only [frameIncomplete, hown, hcode, hptr]
  simp only [tracebackHere, hfi, hcode, hptr]

/-- Decidable check `prev = [entryFrame]` (`Frame` does not derive `BEq`). -/
private noncomputable def isEntryPrev (prev : List Frame) : Bool := by
  classical exact decide (prev = [entryFrame])

/-- Exact terminal bisimulation for `INTERPRETER_EXIT`. -/
def interpreterExitSim_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) (s : St)
    (c : Code) (arg : Nat) (v : Val) (rest : List Val),
    CevalRelExt cs s → P[cs.codeIdx]? = some c →
    c.instrs[cs.nextPc]? = some { op := .INTERPRETER_EXIT, arg := arg } →
    cs.stack = v :: rest →
    runLoop P om (n + 1) s = .ok v cs.rt

theorem interpreterExitSim_thm : interpreterExitSim_spec := by
  intro P om n cs s c arg v rest hrel hc hi hst
  rcases hrel with ⟨hcode, _, _, _, _, _, _, hnext, hstk, _, _, hrt, _⟩
  change (match afterInstr P (stepInstr P om (evalCtx P om n) s 6 0) with
    | .cont s' => runLoop P om n s'
    | .ret v rt => .ok v rt
    | .raised v rt => .error (.exc v) rt
    | .stop e rt => .error e rt) = _
  rw [stepInstr_dispatch P om (evalCtx P om n) s c { op := .INTERPRETER_EXIT, arg := arg }
    (by rw [hcode]; exact hc) (by rw [hnext]; exact hi) (by simp)]
  simp [execOp, INTERPRETER_EXIT, beginInstr, popN, hstk, hst, throw, throwThe,
    MonadExcept.throw, EStateM.throw, MonadExceptOf.throw, bind, EStateM.bind, afterInstr, hrt]

/-- Outcome of a single `RAISE_VARARGS` step (`arg ∈ {0, 1, 2}`). -/
inductive RaiseOutcome where
  | caught (cs' : CevalStateExt)
  | uncaught (ev : Val) (rt' : Rt)

/-- C-level transition function for `RAISE_VARARGS` (arg 0/1/2, caught or uncaught top-level). -/
noncomputable def cevalStepRaise (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option RaiseOutcome :=
  match P[cs.codeIdx]? with
  | none => none
  | some c =>
      match c.instrs[cs.nextPc]? with
      | none => none
      | some { op, arg, cache } =>
          if !cache.isEmpty then none else
          match op with
          | .RAISE_VARARGS =>
              let pair? : Option (Val × Val × List Val) :=
                match arg, cs.stack with
                | 0, st => some (.null, .null, st)
                | 1, exc :: rest => some (exc, .null, rest)
                | 2, cause :: exc :: rest => some (exc, cause, rest)
                | _, _ => none
              match pair? with
              | none => none
              | some (exc, cause, rest) =>
                  match doRaise om (evalCtx P om n) exc cause cs.rt with
                  | .error (.exc ev) rt' =>
                      match getExceptionHandler c.exceptiontable cs.nextPc with
                      | some (handler, level, lasti) =>
                          let kept := rest.drop (rest.length - level)
                          let stk' := ev :: (if lasti then Val.tagged cs.nextPc :: kept else kept)
                          some (.caught { cs with
                            ip := cs.nextPc, nextPc := handler,
                            rt := tracebackHere P (frameAtT cs cs.nextPc []) ev rt',
                            stack := stk' })
                      | none =>
                          if isEntryPrev cs.prev && cs.owner == .thread then
                            some (.uncaught ev (excFinalRt P (frameAtT cs cs.nextPc []) ev rt'))
                          else none
                  | _ => none
          | _ => none

private theorem runLoop_raise_exec_err (P : Program) (om : ObjModel) (n : Nat) (s : St)
    (arg : Nat) (exc cause ev : Val) (rest : List Val) (rt' : Rt)
    (hlen : arg ≤ s.stack.length) (hdrop : s.stack.drop arg = rest)
    (hspec : (arg = 0 ∧ exc = .null ∧ cause = .null) ∨
             (arg = 1 ∧ (s.stack.take 1).reverse = [exc] ∧ cause = .null) ∨
             (arg = 2 ∧ (s.stack.take 2).reverse = [exc, cause]))
    (hraise : doRaise om (evalCtx P om n) exc cause s.regs.rt = .error (.exc ev) rt') :
    execOp (stepEnv P om n { op := .RAISE_VARARGS, arg := arg } s.regs.next) .RAISE_VARARGS
      (beginInstr .RAISE_VARARGS s) =
      .error (.exc ev) { regs := { (beginInstr .RAISE_VARARGS s).regs with rt := rt' }, stack := rest } := by
  let e := stepEnv P om n { op := .RAISE_VARARGS, arg := arg } s.regs.next
  let s0 := beginInstr .RAISE_VARARGS s
  simp only [execOp, RAISE_VARARGS]
  show stk arg 0 _ s0 = _
  refine (stk_err (e := .exc ev) (r := { s0.regs with rt := rt' }) (by simp [s0, beginInstr, hlen]) ?_).trans
    (by simp [s0, beginInstr, hdrop])
  rcases hspec with ⟨rfl, rfl, rfl⟩ | ⟨rfl, ht, rfl⟩ | ⟨rfl, ht⟩
  · simp [s0, beginInstr, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hraise]
  · have ht' : (s0.stack.take 1).reverse = [exc] := ht
    rw [ht']; simp [s0, beginInstr, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hraise]
  · have ht' : (s0.stack.take 2).reverse = [exc, cause] := ht
    rw [ht']; simp [s0, beginInstr, bind, EStateM.bind, liftM, monadLift, MonadLift.monadLift, RM.lift, hraise]

/-- Exact caught and uncaught bisimulation for `RAISE_VARARGS` (`arg ∈ {0, 1, 2}`). -/
def raiseVarargsSim_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) (s : St) (out : RaiseOutcome),
    CevalRelExt cs s → cevalStepRaise P om n cs = some out →
    match out with
    | .caught cs' => ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s'
    | .uncaught ev rt' => runLoop P om (n + 1) s = .error (.exc ev) rt'

theorem raiseVarargsSim_thm : raiseVarargsSim_spec := by
  intro P om n cs s out hrel hstep
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepRaise at hstep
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
        cases op with
        | RAISE_VARARGS =>
          dsimp only [] at hstep
          have hpair : ∃ exc cause rest,
              (arg = 0 ∧ exc = .null ∧ cause = .null ∧ s.stack = rest) ∨
              (arg = 1 ∧ s.stack = exc :: rest ∧ cause = .null) ∨
              (arg = 2 ∧ s.stack = cause :: exc :: rest) := by
            rcases arg with _ | _ | _ | k
            · exact ⟨.null, .null, s.stack, Or.inl ⟨rfl, rfl, rfl, rfl⟩⟩
            · cases hsk : cs.stack with
              | nil => simp [hsk] at hstep
              | cons exc rest => exact ⟨exc, .null, rest, Or.inr (Or.inl ⟨rfl, by rw [hstk, hsk], rfl⟩)⟩
            · cases hsk : cs.stack with
              | nil => simp [hsk] at hstep
              | cons cause t1 => cases t1 with
                | nil => simp [hsk] at hstep
                | cons exc rest => exact ⟨exc, cause, rest, Or.inr (Or.inr ⟨rfl, by rw [hstk, hsk]⟩)⟩
            · simp at hstep
          obtain ⟨exc, cause, rest, hp⟩ := hpair
          have hspec : (arg = 0 ∧ exc = .null ∧ cause = .null) ∨
                       (arg = 1 ∧ (s.stack.take 1).reverse = [exc] ∧ cause = .null) ∨
                       (arg = 2 ∧ (s.stack.take 2).reverse = [exc, cause]) := by
            rcases hp with ⟨rfl, rfl, rfl, _⟩ | ⟨rfl, hs, rfl⟩ | ⟨rfl, hs⟩
            · exact Or.inl ⟨rfl, rfl, rfl⟩
            · exact Or.inr (Or.inl ⟨rfl, by rw [hs]; rfl, rfl⟩)
            · exact Or.inr (Or.inr ⟨rfl, by rw [hs]; rfl⟩)
          have hlen : arg ≤ s.stack.length := by
            rcases hp with ⟨rfl, _, _, hs⟩ | ⟨rfl, hs, _⟩ | ⟨rfl, hs⟩ <;> simp [hs]
          have hdrop : s.stack.drop arg = rest := by
            rcases hp with ⟨rfl, _, _, hs⟩ | ⟨rfl, hs, _⟩ | ⟨rfl, hs⟩ <;> simp [hs]
          have hpm : (match arg, cs.stack with
                      | 0, st => some (Val.null, Val.null, st)
                      | 1, exc :: rest => some (exc, Val.null, rest)
                      | 2, cause :: exc :: rest => some (exc, cause, rest)
                      | _, _ => none) = some (exc, cause, rest) := by
            rcases hp with ⟨rfl, rfl, rfl, hs⟩ | ⟨rfl, hs, rfl⟩ | ⟨rfl, hs⟩
            · rw [← hstk, hs]
              rfl
            · rw [hstk] at hs; simp [hs]
            · rw [hstk] at hs; simp [hs]
          rw [hpm] at hstep; dsimp only [] at hstep
          cases hr : doRaise om (evalCtx P om n) exc cause cs.rt with
          | ok _ _ => simp [hr] at hstep
          | error e rt' =>
            cases e with
            | exc ev =>
              simp only [hr] at hstep
              have hex := runLoop_raise_exec_err P om n s arg exc cause ev rest rt' hlen hdrop hspec (by rw [hrt]; exact hr)
              have htb : tracebackHere P { s.regs.frame with instrPtr := s.regs.next } ev rt' =
                         tracebackHere P (frameAtT cs cs.nextPc []) ev rt' :=
                tracebackHere_congr hown hcode hnext
              have hfin : excFinalRt P { s.regs.frame with instrPtr := s.regs.next } ev rt' =
                          excFinalRt P (frameAtT cs cs.nextPc []) ev rt' :=
                excFinalRt_congr hown hcode hnext
              cases hhd : getExceptionHandler c.exceptiontable cs.nextPc with
              | some hinfo =>
                rcases hinfo with ⟨handler, level, lasti⟩
                simp only [hhd, Option.some.injEq] at hstep; subst hstep
                have hs1 := runLoop_step_exc_caught P om n s
                  { regs := { (beginInstr .RAISE_VARARGS s).regs with rt := rt' }, stack := rest }
                  c { op := .RAISE_VARARGS, arg := arg } ev handler level lasti hcs his (by simp)
                  (by simpa [beginInstr] using hcs)
                  (by simp [beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide])
                  (by simpa [beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide, hnext] using hhd)
                  hex
                refine ⟨_, ?_, by simpa [beginInstr] using hs1⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, rfl, by simp [hnext], hfast, hown, by simpa [beginInstr] using htb, hprev⟩
              | none =>
                simp only [hhd] at hstep
                by_cases htop : (isEntryPrev cs.prev && cs.owner == .thread) = true
                · simp only [htop, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                  have ⟨hp0, ho0⟩ : s.regs.prev = [entryFrame] ∧ s.regs.frame.owner = .thread := by
                    simp only [Bool.and_eq_true, isEntryPrev, decide_eq_true_eq, beq_iff_eq] at htop
                    rw [hprev, hown]; exact htop
                  have hs1 := runLoop_step_exc_uncaught_top P om n s
                    { regs := { (beginInstr .RAISE_VARARGS s).regs with rt := rt' }, stack := rest }
                    c { op := .RAISE_VARARGS, arg := arg } ev hcs his (by simp)
                    (by simpa [beginInstr] using hp0) (by simpa [beginInstr] using ho0)
                    (by simpa [beginInstr] using hcs)
                    (Or.inr (by simpa [beginInstr, show instrSize .RAISE_VARARGS = 1 from by decide, hnext] using hhd))
                    hex
                  simpa [beginInstr, hfin] using hs1
                · simp [htop] at hstep
            | _ => simp [hr] at hstep
        | _ => simp at hstep
      · simp [hcache] at hstep

/-- Exact terminal bisimulation for `RETURN_GENERATOR`. -/
def returnGeneratorSim_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) (s : St)
    (c tc : Code) (arg : Nat) (func : FuncObj),
    CevalRelExt cs s → P[0]? = some tc →
    tc.instrs[1]? = some { op := .INTERPRETER_EXIT, arg := 0 } →
    P[cs.codeIdx]? = some c →
    c.instrs[cs.nextPc]? = some { op := .RETURN_GENERATOR, arg := arg } →
    cs.prev = [entryFrame] → getFunc cs.funcobj cs.rt = .ok func cs.rt →
    runLoop P om (n + 2) s =
      .ok (.ref cs.rt.heap.size)
        (returnGenRt P c (frameAtT cs cs.nextPc cs.stack) cs.stack [entryFrame] func cs.rt)

theorem returnGeneratorSim_thm : returnGeneratorSim_spec := by
  intro P om n cs s c tc arg func hrel htr htri hc hi hpr hfunc
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, _, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  have h := runLoop_RETURN_GENERATOR_ok P om n s c tc arg func htr htri
    (by rw [hcode]; exact hc) (by rw [hnext]; exact hi) (by rw [hprev]; exact hpr) (by rw [hfn, hrt]; exact hfunc)
  simp only [returnGenRt, frameAtT, hcode, hfn, hglob, hbuil, hloc, hret, hnext, hfast, hstk, hrt] at h ⊢
  exact h

/-- Exact cross-frame suspension bisimulation for `YIELD_VALUE`. -/
def yieldValueSim_spec : Prop :=
  ∀ (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) (s : St)
    (c : Code) (arg : Nat) (retval : Val) (rest : List Val) (gaddr : Addr) (g : GenObj)
    (caller : Frame) (prevRest : List Frame) (ev : Val) (excRest : List Val),
    CevalRelExt cs s → P[cs.codeIdx]? = some c →
    c.instrs[cs.nextPc]? = some { op := .YIELD_VALUE, arg := arg } →
    cs.stack = retval :: rest → cs.owner = .generator gaddr →
    cs.rt.heap[gaddr]? = some (.gen g) → cs.rt.excInfo = ev :: excRest →
    cs.prev = caller :: prevRest →
    let rt' := { cs.rt with
      heap := cs.rt.heap.setIfInBounds gaddr
        (.gen { g with frameState := 1 + (arg : Int), excValue := ev,
                       frame := { frameAtT cs (cs.nextPc + 1) rest with stack := rest } })
      excInfo := excRest
      pyRecursionRemaining := cs.rt.pyRecursionRemaining + 1 }
    let cs' : CevalStateExt :=
      { codeIdx := caller.code, funcobj := caller.funcobj, globals := caller.globals,
        builtins := caller.builtins, locals := caller.locals, ip := caller.instrPtr,
        returnOffset := caller.returnOffset, nextPc := caller.instrPtr + 2,
        stack := retval :: caller.stack, fast := caller.fast, owner := caller.owner,
        rt := rt', prev := prevRest }
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s'

theorem yieldValueSim_thm : yieldValueSim_spec := by
  intro P om n cs s c arg retval rest gaddr g caller prevRest ev excRest
    hrel hc hi hst how hg hexc hpr
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, _, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  have h := runLoop_YIELD_VALUE P om n s c arg retval rest gaddr g caller prevRest ev excRest
    (by rw [hcode]; exact hc) (by rw [hnext]; exact hi) (by rw [hstk, hst])
    (by rw [hown]; exact how) (by rw [hrt]; exact hg) (by rw [hrt]; exact hexc) (by rw [hprev]; exact hpr)
  have hfr : { s.regs.frame with instrPtr := s.regs.next + 1, stack := rest } =
             { frameAtT cs (cs.nextPc + 1) rest with stack := rest } := by
    rcases s with ⟨⟨rt0, ⟨fc, ffo, fgl, fbu, flo, fip, fro, ffa, fsk, fow⟩, prev0, nx0⟩, stk0⟩
    simp only [] at hcode hfn hglob hbuil hloc hret hnext hfast hown
    simp only [frameAtT, hcode, hfn, hglob, hbuil, hloc, hret, hnext, hfast, hown]
  refine ⟨_, ?_, h⟩
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, by simp [hfr, hrt], rfl⟩

def entries : List Entry := [
  { id := "t2-ceval-ext-term-interpreter-exit"
    pyFile := "Python/bytecodes.c"
    pyFns := ["INTERPRETER_EXIT"]
    statement := "Exact terminal bisimulation for INTERPRETER_EXIT returning top-of-stack with preserved Rt"
    source := "lean/PyLean/Tier2/CevalSimExtTerm.lean"
    status := .proven
    prop := ``interpreterExitSim_spec
    thm := some ``interpreterExitSim_thm },
  { id := "t2-ceval-ext-term-raise-varargs"
    pyFile := "Python/bytecodes.c"
    pyFns := ["RAISE_VARARGS"]
    statement := "Exact caught and uncaught top-level bisimulation for RAISE_VARARGS (arg 0, 1, 2)"
    source := "lean/PyLean/Tier2/CevalSimExtTerm.lean"
    status := .proven
    prop := ``raiseVarargsSim_spec
    thm := some ``raiseVarargsSim_thm },
  { id := "t2-ceval-ext-term-return-generator"
    pyFile := "Python/bytecodes.c"
    pyFns := ["RETURN_GENERATOR"]
    statement := "Exact terminal bisimulation for RETURN_GENERATOR via WPExt2.runLoop_RETURN_GENERATOR_ok"
    source := "lean/PyLean/Tier2/CevalSimExtTerm.lean"
    status := .proven
    prop := ``returnGeneratorSim_spec
    thm := some ``returnGeneratorSim_thm },
  { id := "t2-ceval-ext-term-yield-value"
    pyFile := "Python/bytecodes.c"
    pyFns := ["YIELD_VALUE"]
    statement := "Exact cross-frame generator suspension bisimulation for YIELD_VALUE via WP.runLoop_YIELD_VALUE"
    source := "lean/PyLean/Tier2/CevalSimExtTerm.lean"
    status := .proven
    prop := ``yieldValueSim_spec
    thm := some ``yieldValueSim_thm }
]

end PyLean.Tier2.CevalSimExtTerm
