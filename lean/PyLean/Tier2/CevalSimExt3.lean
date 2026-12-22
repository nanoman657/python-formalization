import PyLean.Tier2.CevalSimExtBase
import PyLean.Tier2.CevalSimExt2

/-!
PyLean.Tier2.CevalSimExt3 — Family 3 opcodes (8 additional opcodes: globals,
attributes, super, special methods, external calls) backed directly by
`PyLean.Bytecode.WP.runLoop_*`.
-/

namespace PyLean.Tier2.CevalSimExt

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

/-- Pure heap-read helper: `isFunction` never modifies `rt`. -/
private def isNotFuncB (rt : Rt) (v : Val) : Bool :=
  match v with
  | .ref a =>
      match rt.heap[a]? with
      | some (.func _) => false
      | some _ => true
      | none => false
  | _ => true

private theorem isNotFuncB_sound (rt : Rt) (v : Val) (h : isNotFuncB rt v = true) :
    isFunction v rt = .ok false rt := by
  cases v with
  | ref a =>
      simp only [isNotFuncB] at h
      cases hg : rt.heap[a]? with
      | none => simp [hg] at h
      | some obj =>
          cases obj <;> simp [hg] at h ⊢ <;>
            simp [isFunction, getObj, hg, bind, EStateM.bind, pure, EStateM.pure]
  | _ =>
      simp [isFunction, pure, EStateM.pure]

private def isNoMethodB (rt : Rt) (v : Val) : Bool :=
  match v with
  | .ref a =>
      match rt.heap[a]? with
      | some (.method _ _) => false
      | some _ => true
      | none => false
  | _ => true

private theorem isNoMethodB_sound (rt : Rt) (v : Val) (h : isNoMethodB rt v = true) :
    methodParts v rt = .ok none rt := by
  cases v with
  | ref a =>
      simp only [isNoMethodB] at h
      cases hg : rt.heap[a]? with
      | none => simp [hg] at h
      | some obj =>
          cases obj <;> simp [hg] at h ⊢ <;>
            simp [methodParts, getObj, hg, bind, EStateM.bind, pure, EStateM.pure]
  | _ =>
      simp [methodParts, pure, EStateM.pure]

private def isExactTupleB (rt : Rt) (v : Val) : Bool :=
  match v with
  | .ref a =>
      match rt.heap[a]? with
      | some (.tuple _) => true
      | _ => false
  | _ => false

private theorem isExactTupleB_sound (rt : Rt) (v : Val) (h : isExactTupleB rt v = true) :
    (isExactTuple v : RM Bool) rt = .ok true rt := by
  cases v with
  | ref a =>
      simp only [isExactTupleB] at h
      cases hg : rt.heap[a]? with
      | none => simp [hg] at h
      | some obj =>
          cases obj <;> simp [hg] at h ⊢
          simp [isExactTuple, getObj, hg, bind, EStateM.bind, pure, EStateM.pure]
  | _ => simp [isExactTupleB] at h

private def kwNamesPure (rt : Rt) (v : Val) : Option (List String) :=
  match v with
  | .null => some []
  | .ref a =>
      match rt.heap[a]? with
      | some (.tuple items) => some (items.toList.map fun | .str s => s | _ => "")
      | _ => none
  | _ => none

private theorem kwNamesPure_sound (rt : Rt) (v : Val) (kw : List String)
    (h : kwNamesPure rt v = some kw) : kwNames v rt = .ok kw rt := by
  cases v with
  | null =>
      simp only [kwNamesPure, Option.some.injEq] at h; subst h
      simp [kwNames, tupleItems, bind, EStateM.bind, pure, EStateM.pure]
  | ref a =>
      simp only [kwNamesPure] at h
      cases hg : rt.heap[a]? with
      | none => simp [hg] at h
      | some obj =>
          cases obj <;> simp [hg] at h
          subst h
          simp [kwNames, tupleItems, getObj, hg, bind, EStateM.bind, pure, EStateM.pure]
          intro a _; cases a <;> rfl
  | _ => simp [kwNamesPure] at h

/-- Family 3 step function: 8 global/attribute/super/special/call opcodes. -/
def cevalStepFamily3 (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option CevalStateExt :=
  match P[cs.codeIdx]? with
  | none => none
  | some c =>
      match c.instrs[cs.nextPc]? with
      | none => none
      | some { op, arg, cache } =>
          if !cache.isEmpty then none else
          match op, cs.stack with
          | .STORE_GLOBAL, val :: rest =>
              match c.names[arg]? with
              | some nm =>
                  match (dictSetStr cs.globals nm val : RM Unit) cs.rt with
                  | .ok () rt' =>
                      some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := rest }
                  | _ => none
              | none => none
          | .LOAD_ATTR, owner :: rest =>
              match c.names[arg >>> 1]? with
              | some name =>
                  if arg &&& 1 = 0 then
                    match om.getAttr (evalCtx P om n) owner name cs.rt with
                    | .ok val rt' =>
                        some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 10, rt := rt', stack := val :: rest }
                    | _ => none
                  else
                    match om.getMethod (evalCtx P om n) owner name cs.rt with
                    | .ok (fn, selfVal) rt' =>
                        some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 10, rt := rt', stack := selfVal :: fn :: rest }
                    | _ => none
              | none => none
          | .STORE_ATTR, owner :: val :: rest =>
              match c.names[arg]? with
              | some nm =>
                  match om.setAttr (evalCtx P om n) owner nm val cs.rt with
                  | .ok () rt' =>
                      some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 5, rt := rt', stack := rest }
                  | _ => none
              | none => none
          | .LOAD_SUPER_ATTR, slf :: cls :: gs :: rest =>
              match c.names[arg >>> 2]? with
              | some nm =>
                  let supArgs := if (arg &&& 2 != 0) || (gs == .cls "super") then [cls, slf] else []
                  match om.call (evalCtx P om n) gs supArgs [] cs.rt with
                  | .ok sup rt1 =>
                      match om.getAttr (evalCtx P om n) sup nm rt1 with
                      | .ok attr rt2 =>
                          if arg &&& 1 = 0 then
                            some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, rt := rt2, stack := attr :: rest }
                          else
                            some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, rt := rt2, stack := .null :: attr :: rest }
                      | _ => none
                  | _ => none
              | none => none
          | .LOAD_SPECIAL, owner :: rest =>
              match om.lookupSpecial (evalCtx P om n) owner (specialName arg) cs.rt with
              | .ok (some (m, self)) rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := self :: m :: rest }
              | _ => none
          | .CALL, st =>
              match takeRev arg st with
              | some (argsRev, self :: callable :: rest) =>
                  if (self != .null || isNoMethodB cs.rt callable) && isNotFuncB cs.rt callable then
                    match om.call (evalCtx P om n) callable (withSelf self argsRev) [] cs.rt with
                    | .ok res rt' =>
                        if rt'.pendingExc == .null then
                          some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 4, rt := rt', stack := res :: rest }
                        else none
                    | _ => none
                  else none
              | _ => none
          | .CALL_KW, kwv :: st =>
              match takeRev arg st with
              | some (argsRev, self :: callable :: rest) =>
                  match kwNamesPure cs.rt kwv with
                  | some kw =>
                      if (self != .null || isNoMethodB cs.rt callable) && isNotFuncB cs.rt callable then
                        match om.call (evalCtx P om n) callable (withSelf self argsRev) kw cs.rt with
                        | .ok res rt' =>
                            some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 4, rt := rt', stack := res :: rest }
                        | _ => none
                      else none
                  | none => none
              | _ => none
          | .CALL_FUNCTION_EX, kwargs :: callargs :: selfOrNull :: func :: rest =>
              if isExactTupleB cs.rt callargs && isNotFuncB cs.rt func then
                match om.callDict (evalCtx P om n) func callargs kwargs cs.rt with
                | .ok res rt' =>
                    if rt'.pendingExc == .null then
                      some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, rt := rt', stack := res :: rest }
                    else none
                | _ => none
              else none
          | _, _ => none

theorem cevalStepFamily3_sim (P : Program) (om : ObjModel) (n : Nat)
    (cs cs' : CevalStateExt) (s : St)
    (hrel : CevalRelExt cs s) (hstep : cevalStepFamily3 P om n cs = some cs') :
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepFamily3 at hstep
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
        | STORE_GLOBAL =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons val rest =>
            simp only [hs_eq] at hstep
            cases hnm : c.names[arg]? with
            | none => simp [hnm] at hstep
            | some nm =>
              simp only [hnm] at hstep
              cases hst : (dictSetStr cs.globals nm val : RM Unit) cs.rt with
              | error _ _ => simp [hst] at hstep
              | ok u rt' =>
                cases u
                simp only [hst, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_STORE_GLOBAL_ok P om n s c arg nm val rest rt' hcs his (by rw [hstk, hs_eq]) hnm (by rw [hglob, hrt]; exact hst)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | LOAD_ATTR =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons owner rest =>
            simp only [hs_eq] at hstep
            cases hnm : c.names[arg >>> 1]? with
            | none => simp [hnm] at hstep
            | some name =>
              simp only [hnm] at hstep
              by_cases hb : arg &&& 1 = 0
              · simp only [hb, ↓reduceIte] at hstep
                cases ha : om.getAttr (evalCtx P om n) owner name cs.rt with
                | error _ _ => simp [ha] at hstep
                | ok val rt' =>
                  simp only [ha, Option.some.injEq] at hstep; subst hstep
                  refine ⟨_, ?_, runLoop_LOAD_ATTR_plain_ok P om n s c arg name owner val rest rt' hcs his (by rw [hstk, hs_eq]) hb hnm (by rw [hrt]; exact ha)⟩
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
              · simp only [hb, ↓reduceIte] at hstep
                have hb1 : arg &&& 1 = 1 := by rw [Nat.and_one_is_mod] at hb ⊢; omega
                cases hm : om.getMethod (evalCtx P om n) owner name cs.rt with
                | error _ _ => simp [hm] at hstep
                | ok pair rt' =>
                  rcases pair with ⟨fn, selfVal⟩
                  simp only [hm, Option.some.injEq] at hstep; subst hstep
                  refine ⟨_, ?_, runLoop_LOAD_ATTR_method_ok P om n s c arg name owner fn selfVal rest rt' hcs his (by rw [hstk, hs_eq]) hb1 hnm (by rw [hrt]; exact hm)⟩
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | STORE_ATTR =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons owner t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons val rest =>
              simp only [hs_eq] at hstep
              cases hnm : c.names[arg]? with
              | none => simp [hnm] at hstep
              | some nm =>
                simp only [hnm] at hstep
                cases hsa : om.setAttr (evalCtx P om n) owner nm val cs.rt with
                | error _ _ => simp [hsa] at hstep
                | ok u rt' =>
                  cases u
                  simp only [hsa, Option.some.injEq] at hstep; subst hstep
                  refine ⟨_, ?_, runLoop_STORE_ATTR_ok P om n s c arg nm owner val rest rt' hcs his (by rw [hstk, hs_eq]) hnm (by rw [hrt]; exact hsa)⟩
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | LOAD_SUPER_ATTR =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons slf t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons cls t2 =>
              cases t2 with
              | nil => simp [hs_eq] at hstep
              | cons gs rest =>
                simp only [hs_eq] at hstep
                cases hnm : c.names[arg >>> 2]? with
                | none => simp [hnm] at hstep
                | some nm =>
                  simp only [hnm] at hstep
                  cases hsup : om.call (evalCtx P om n) gs (if (arg &&& 2 != 0) || (gs == .cls "super") then [cls, slf] else []) [] cs.rt with
                  | error _ _ => rw [hsup] at hstep; simp at hstep
                  | ok sup rt1 =>
                    simp only [hsup] at hstep
                    cases ha : om.getAttr (evalCtx P om n) sup nm rt1 with
                    | error _ _ => simp [ha] at hstep
                    | ok attr rt2 =>
                      simp only [ha] at hstep
                      by_cases hb : arg &&& 1 = 0
                      · simp only [hb, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_LOAD_SUPER_ATTR_attr_ok P om n s c arg nm gs cls slf sup attr rest rt1 rt2 hcs his (by rw [hstk, hs_eq]) hnm hb (by rw [hrt]; exact hsup) ha⟩
                        exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
                      · simp only [hb, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                        have hb1 : arg &&& 1 = 1 := by rw [Nat.and_one_is_mod] at hb ⊢; omega
                        refine ⟨_, ?_, runLoop_LOAD_SUPER_ATTR_method_ok P om n s c arg nm gs cls slf sup attr rest rt1 rt2 hcs his (by rw [hstk, hs_eq]) hnm hb1 (by rw [hrt]; exact hsup) ha⟩
                        exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | LOAD_SPECIAL =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons owner rest =>
            simp only [hs_eq] at hstep
            cases hsp : om.lookupSpecial (evalCtx P om n) owner (specialName arg) cs.rt with
            | error _ _ => simp [hsp] at hstep
            | ok opt rt' =>
              cases opt with
              | none => simp [hsp] at hstep
              | some pair =>
                rcases pair with ⟨m, self⟩
                simp only [hsp, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_LOAD_SPECIAL_ok P om n s c arg owner m self rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hsp)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | CALL =>
          cases ht : takeRev arg cs.stack with
          | none => simp [ht] at hstep
          | some p =>
            rcases p with ⟨argsRev, tail⟩
            cases tail with
            | nil => simp [ht] at hstep
            | cons self t2 =>
              cases t2 with
              | nil => simp [ht] at hstep
              | cons callable rest =>
                simp only [ht] at hstep
                by_cases hcond : ((self != .null || isNoMethodB cs.rt callable) && isNotFuncB cs.rt callable) = true
                · simp only [hcond, ↓reduceIte] at hstep
                  simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne] at hcond
                  have hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt :=
                    hcond.1.imp id (fun hm => by rw [hrt]; exact isNoMethodB_sound cs.rt callable hm)
                  have hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt := by
                    rw [hrt]; exact isNotFuncB_sound cs.rt callable hcond.2
                  cases hcall : om.call (evalCtx P om n) callable (withSelf self argsRev) [] cs.rt with
                  | error _ _ => simp [hcall] at hstep
                  | ok res rt' =>
                    simp only [hcall] at hstep
                    by_cases hpend : (rt'.pendingExc == .null) = true
                    · simp only [hpend, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                      obtain ⟨heq, hlen⟩ := takeRev_sound arg cs.stack argsRev (self :: callable :: rest) ht
                      refine ⟨_, ?_, runLoop_CALL_ext_ok P om n s c arg argsRev.reverse self callable res rest rt' hcs his (by rw [hstk, heq]) (by simpa using hlen) hnoMeth hnotFn (by rw [hrt, List.reverse_reverse]; exact hcall) (by simpa using hpend)⟩
                      exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
                    · simp [hpend] at hstep
                · simp [hcond] at hstep
        | CALL_KW =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons kwv st =>
            simp only [hs_eq] at hstep
            cases ht : takeRev arg st with
            | none => simp [ht] at hstep
            | some p =>
              rcases p with ⟨argsRev, tail⟩
              cases tail with
              | nil => simp [ht] at hstep
              | cons self t2 =>
                cases t2 with
                | nil => simp [ht] at hstep
                | cons callable rest =>
                  simp only [ht] at hstep
                  cases hkw : kwNamesPure cs.rt kwv with
                  | none => simp [hkw] at hstep
                  | some kw =>
                    simp only [hkw] at hstep
                    by_cases hcond : ((self != .null || isNoMethodB cs.rt callable) && isNotFuncB cs.rt callable) = true
                    · simp only [hcond, ↓reduceIte] at hstep
                      simp only [Bool.and_eq_true, Bool.or_eq_true, bne_iff_ne] at hcond
                      have hnoMeth : self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt :=
                        hcond.1.imp id (fun hm => by rw [hrt]; exact isNoMethodB_sound cs.rt callable hm)
                      have hnotFn : isFunction callable s.regs.rt = .ok false s.regs.rt := by
                        rw [hrt]; exact isNotFuncB_sound cs.rt callable hcond.2
                      cases hcall : om.call (evalCtx P om n) callable (withSelf self argsRev) kw cs.rt with
                      | error _ _ => simp [hcall] at hstep
                      | ok res rt' =>
                        simp only [hcall, Option.some.injEq] at hstep; subst hstep
                        obtain ⟨heq, hlen⟩ := takeRev_sound arg st argsRev (self :: callable :: rest) ht
                        refine ⟨_, ?_, runLoop_CALL_KW_ext_ok P om n s c arg kwv argsRev.reverse self callable res kw rest rt' hcs his (by rw [hstk, hs_eq, heq]; simp) (by simpa using hlen) (by rw [hrt]; exact kwNamesPure_sound cs.rt kwv kw hkw) hnoMeth hnotFn (by rw [hrt, List.reverse_reverse]; exact hcall)⟩
                        exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
                    · simp [hcond] at hstep
        | CALL_FUNCTION_EX =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons kwargs t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons callargs t2 =>
              cases t2 with
              | nil => simp [hs_eq] at hstep
              | cons selfOrNull t3 =>
                cases t3 with
                | nil => simp [hs_eq] at hstep
                | cons func rest =>
                  simp only [hs_eq] at hstep
                  by_cases hcond : (isExactTupleB cs.rt callargs && isNotFuncB cs.rt func) = true
                  · simp only [hcond, ↓reduceIte] at hstep
                    simp only [Bool.and_eq_true] at hcond
                    have htup := isExactTupleB_sound cs.rt callargs hcond.1
                    have hnotFn := isNotFuncB_sound cs.rt func hcond.2
                    cases hcall : om.callDict (evalCtx P om n) func callargs kwargs cs.rt with
                    | error _ _ => simp [hcall] at hstep
                    | ok res rt' =>
                      simp only [hcall] at hstep
                      by_cases hpend : (rt'.pendingExc == .null) = true
                      · simp only [hpend, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                        refine ⟨_, ?_, runLoop_CALL_FUNCTION_EX_ok P om n s c arg func selfOrNull callargs kwargs res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact htup) (by rw [hrt]; exact hnotFn) (by rw [hrt]; exact hcall) (by simpa using hpend)⟩
                        exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
                      · simp [hpend] at hstep
                  · simp [hcond] at hstep
        | _ => simp at hstep
      · simp [hcache] at hstep

end PyLean.Tier2.CevalSimExt
