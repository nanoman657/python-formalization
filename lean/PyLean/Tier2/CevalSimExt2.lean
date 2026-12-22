import PyLean.Tier2.CevalSimExtBase

/-!
PyLean.Tier2.CevalSimExt2 — Family 2 opcodes (14 additional opcodes: containers,
subscripts, slicing, formatting) backed directly by `PyLean.Bytecode.WP.runLoop_*`.
-/

namespace PyLean.Tier2.CevalSimExt

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

/-- Extract string payload without overlapping match arms. -/
private def isStrVal : Val → Option String
  | .str sv => some sv
  | _ => none

private theorem isStrVal_some (v : Val) (sv : String) (h : isStrVal v = some sv) : v = .str sv := by
  cases v <;> simp_all [isStrVal]

private theorem isStrVal_none (v : Val) (h : isStrVal v = none) : ∀ sv, v ≠ .str sv := by
  intro sv hv; subst hv; simp [isStrVal] at h

/-- Pop `k` elements from the top of `xs`, returning `(vs, rest)` with `xs = vs.reverse ++ rest` and `vs.length = k`. -/
def takeRev : Nat → List Val → Option (List Val × List Val)
  | 0, xs => some ([], xs)
  | k + 1, x :: rest =>
      (takeRev k rest).map fun (vs, r) => (vs ++ [x], r)
  | _ + 1, [] => none

theorem takeRev_sound :
    ∀ (k : Nat) (xs vs rest : List Val),
      takeRev k xs = some (vs, rest) → xs = vs.reverse ++ rest ∧ vs.length = k
  | 0, xs, vs, rest, h => by
      simp only [takeRev, Option.some.injEq, Prod.mk.injEq] at h
      rcases h with ⟨rfl, rfl⟩
      exact ⟨rfl, rfl⟩
  | _ + 1, [], _, _, h => by simp [takeRev] at h
  | k + 1, x :: xs, vs, rest, h => by
      simp only [takeRev] at h
      cases h1 : takeRev k xs with
      | none => simp [h1] at h
      | some p =>
          rcases p with ⟨vs', r'⟩
          simp only [h1, Option.map_some, Option.some.injEq, Prod.mk.injEq] at h
          rcases h with ⟨rfl, rfl⟩
          obtain ⟨heq, hlen⟩ := takeRev_sound k xs vs' r' h1
          exact ⟨by simp [heq], by simp [hlen]⟩

/-- Family 2 step function: 14 container, subscript, slice, and formatting opcodes. -/
def cevalStepFamily2 (P : Program) (om : ObjModel) (n : Nat) (cs : CevalStateExt) :
    Option CevalStateExt :=
  match P[cs.codeIdx]? with
  | none => none
  | some c =>
      match c.instrs[cs.nextPc]? with
      | none => none
      | some { op, arg, cache } =>
          if !cache.isEmpty then none else
          match op, cs.stack with
          | .BUILD_TUPLE, st =>
              match takeRev arg st with
              | some (vs, rest) =>
                  match mkTuple vs cs.rt with
                  | .ok tv rt' =>
                      some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := tv :: rest, rt := rt' }
                  | _ => none
              | none => none
          | .BUILD_LIST, st =>
              (takeRev arg st).map fun (vs, rest) =>
                { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                          rt := { cs.rt with heap := cs.rt.heap.push (.list vs.toArray) },
                          stack := .ref cs.rt.heap.size :: rest }
          | .BUILD_SLICE, st =>
              (takeRev arg st).map fun (vs, rest) =>
                { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                          rt := { cs.rt with heap := cs.rt.heap.push (.slice (vs.getD 0 .null) (vs.getD 1 .null) (if arg == 3 then vs.getD 2 .null else .none)) },
                          stack := .ref cs.rt.heap.size :: rest }
          | .BUILD_SET, st =>
              match takeRev arg st with
              | some (vs, rest) =>
                  let rt0 := { cs.rt with heap := cs.rt.heap.push (.set false #[]) }
                  match (setAddAll (stepEnv P om n { op := .BUILD_SET, arg := arg } cs.nextPc) (.ref cs.rt.heap.size) vs : RM Unit) rt0 with
                  | .ok () rt' =>
                      some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt',
                                     stack := .ref cs.rt.heap.size :: rest }
                  | _ => none
              | none => none
          | .BUILD_MAP, st =>
              match takeRev (arg * 2) st with
              | some (vs, rest) =>
                  match (mkDict : RM Val) cs.rt with
                  | .ok d rt0 =>
                      match (dictFromItems (stepEnv P om n { op := .BUILD_MAP, arg := arg } cs.nextPc) vs d : RM Unit) rt0 with
                      | .ok () rt' =>
                          some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := d :: rest }
                      | _ => none
                  | _ => none
              | none => none
          | .BUILD_STRING, st =>
              (takeRev arg st).map fun (vs, rest) =>
                { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1,
                          stack := .str (String.join (vs.map fun | .str sv => sv | _ => "")) :: rest }
          | .UNPACK_SEQUENCE, seq :: rest =>
              match (unpackIterable om (evalCtx P om n) seq arg none : RM (List Val)) cs.rt with
              | .ok items rt' =>
                  if items.length = arg then
                    some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, rt := rt', stack := items ++ rest }
                  else none
              | _ => none
          | .BINARY_SLICE, stopV :: startV :: cont :: rest =>
              let rt0 := { cs.rt with heap := cs.rt.heap.push (.slice startV stopV .none) }
              match om.getItem (evalCtx P om n) cont (.ref cs.rt.heap.size) rt0 with
              | .ok res rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest }
              | _ => none
          | .DELETE_SUBSCR, sub :: cont :: rest =>
              match om.delItem (evalCtx P om n) cont sub cs.rt with
              | .ok () rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := rest }
              | _ => none
          | .STORE_SUBSCR, sub :: cont :: val :: rest =>
              match om.setItem (evalCtx P om n) cont sub val cs.rt with
              | .ok () rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, rt := rt', stack := rest }
              | _ => none
          | .CONTAINS_OP, r :: l :: rest =>
              match om.contains (evalCtx P om n) r l cs.rt with
              | .ok b rt' =>
                  some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 2, rt := rt',
                                 stack := .bool (((if b then 1 else 0) ^^^ arg) != 0) :: rest }
              | _ => none
          | .CONVERT_VALUE, v :: rest =>
              match arg with
              | 1 =>
                  match om.str (evalCtx P om n) v cs.rt with
                  | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest }
                  | _ => none
              | 2 =>
                  match om.repr (evalCtx P om n) v cs.rt with
                  | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest }
                  | _ => none
              | 3 =>
                  match om.ascii (evalCtx P om n) v cs.rt with
                  | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest }
                  | _ => none
              | _ => none
          | .FORMAT_SIMPLE, v :: rest =>
              match isStrVal v with
              | some sv => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, stack := .str sv :: rest }
              | none =>
                  match om.format (evalCtx P om n) v .null cs.rt with
                  | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest }
                  | _ => none
          | .FORMAT_WITH_SPEC, fmtSpec :: v :: rest =>
              match om.format (evalCtx P om n) v fmtSpec cs.rt with
              | .ok res rt' => some { cs with ip := cs.nextPc, nextPc := cs.nextPc + 1, rt := rt', stack := res :: rest }
              | _ => none
          | _, _ => none

theorem cevalStepFamily2_sim (P : Program) (om : ObjModel) (n : Nat)
    (cs cs' : CevalStateExt) (s : St)
    (hrel : CevalRelExt cs s) (hstep : cevalStepFamily2 P om n cs = some cs') :
    ∃ s', CevalRelExt cs' s' ∧ runLoop P om (n + 1) s = runLoop P om n s' := by
  rcases hrel with ⟨hcode, hfn, hglob, hbuil, hloc, hip, hret, hnext, hstk, hfast, hown, hrt, hprev⟩
  unfold cevalStepFamily2 at hstep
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
        | BUILD_TUPLE =>
          cases ht : takeRev arg cs.stack with
          | none => simp [ht] at hstep
          | some p =>
            rcases p with ⟨vs, rest⟩
            simp only [ht] at hstep
            cases hmk : mkTuple vs cs.rt with
            | error _ _ => simp [hmk] at hstep
            | ok tv rt' =>
              simp only [hmk, Option.some.injEq] at hstep; subst hstep
              obtain ⟨heq, hlen⟩ := takeRev_sound arg cs.stack vs rest ht
              refine ⟨_, ?_, runLoop_BUILD_TUPLE P om n s c arg vs rest tv rt' hcs his (by rw [hstk, heq]) hlen (by rw [hrt]; exact hmk)⟩
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | BUILD_LIST =>
          cases ht : takeRev arg cs.stack with
          | none => simp [ht] at hstep
          | some p =>
            rcases p with ⟨vs, rest⟩
            simp only [ht, Option.map_some, Option.some.injEq] at hstep; subst hstep
            obtain ⟨heq, hlen⟩ := takeRev_sound arg cs.stack vs rest ht
            refine ⟨_, ?_, runLoop_BUILD_LIST P om n s c arg vs rest hcs his (by rw [hstk, heq]) hlen⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hrt], hfast, hown, by simp [hrt], hprev⟩
        | BUILD_SLICE =>
          cases ht : takeRev arg cs.stack with
          | none => simp [ht] at hstep
          | some p =>
            rcases p with ⟨vs, rest⟩
            simp only [ht, Option.map_some, Option.some.injEq] at hstep; subst hstep
            obtain ⟨heq, hlen⟩ := takeRev_sound arg cs.stack vs rest ht
            refine ⟨_, ?_, runLoop_BUILD_SLICE P om n s c arg vs rest hcs his (by rw [hstk, heq]) hlen⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hrt], hfast, hown, by simp [hrt], hprev⟩
        | BUILD_SET =>
          cases ht : takeRev arg cs.stack with
          | none => simp [ht] at hstep
          | some p =>
            rcases p with ⟨vs, rest⟩
            simp only [ht] at hstep
            cases hadd : (setAddAll (stepEnv P om n { op := .BUILD_SET, arg := arg } cs.nextPc) (.ref cs.rt.heap.size) vs : RM Unit)
                { cs.rt with heap := cs.rt.heap.push (.set false #[]) } with
            | error _ _ => simp [hadd] at hstep
            | ok u rt' =>
              cases u
              simp only [hadd, Option.some.injEq] at hstep; subst hstep
              obtain ⟨heq, hlen⟩ := takeRev_sound arg cs.stack vs rest ht
              refine ⟨_, ?_, runLoop_BUILD_SET_ok P om n s c arg vs rest rt' hcs his (by rw [hstk, heq]) hlen (by rw [hnext, hrt]; exact hadd)⟩
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], by simp [hrt], hfast, hown, rfl, hprev⟩
        | BUILD_MAP =>
          cases ht : takeRev (arg * 2) cs.stack with
          | none => simp [ht] at hstep
          | some p =>
            rcases p with ⟨vs, rest⟩
            simp only [ht] at hstep
            cases hmk : (mkDict : RM Val) cs.rt with
            | error _ _ => simp [hmk] at hstep
            | ok d rt0 =>
              simp only [hmk] at hstep
              cases hadd : (dictFromItems (stepEnv P om n { op := .BUILD_MAP, arg := arg } cs.nextPc) vs d : RM Unit) rt0 with
              | error _ _ => simp [hadd] at hstep
              | ok u rt' =>
                cases u
                simp only [hadd, Option.some.injEq] at hstep; subst hstep
                obtain ⟨heq, hlen⟩ := takeRev_sound (arg * 2) cs.stack vs rest ht
                refine ⟨_, ?_, runLoop_BUILD_MAP_ok P om n s c arg vs rest d rt0 rt' hcs his (by rw [hstk, heq]) hlen (by rw [hrt]; exact hmk) (by rw [hnext]; exact hadd)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | BUILD_STRING =>
          cases ht : takeRev arg cs.stack with
          | none => simp [ht] at hstep
          | some p =>
            rcases p with ⟨vs, rest⟩
            simp only [ht, Option.map_some, Option.some.injEq] at hstep; subst hstep
            obtain ⟨heq, hlen⟩ := takeRev_sound arg cs.stack vs rest ht
            refine ⟨_, ?_, runLoop_BUILD_STRING P om n s c arg vs rest hcs his (by rw [hstk, heq]) hlen⟩
            exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
        | UNPACK_SEQUENCE =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons seq rest =>
            simp only [hs_eq] at hstep
            cases hu : (unpackIterable om (evalCtx P om n) seq arg none : RM (List Val)) cs.rt with
            | error _ _ => simp [hu] at hstep
            | ok items rt' =>
              simp only [hu] at hstep
              by_cases hlen : items.length = arg
              · simp only [hlen, ↓reduceIte, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_UNPACK_SEQUENCE_ok P om n s c arg seq items rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hu) hlen⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
              · simp [hlen] at hstep
        | BINARY_SLICE =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons stopV t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons startV t2 =>
              cases t2 with
              | nil => simp [hs_eq] at hstep
              | cons cont rest =>
                simp only [hs_eq] at hstep
                cases hg : om.getItem (evalCtx P om n) cont (.ref cs.rt.heap.size)
                    { cs.rt with heap := cs.rt.heap.push (.slice startV stopV .none) } with
                | error _ _ => simp [hg] at hstep
                | ok res rt' =>
                  simp only [hg, Option.some.injEq] at hstep; subst hstep
                  refine ⟨_, ?_, runLoop_BINARY_SLICE_ok P om n s c arg cont startV stopV res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hg)⟩
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | DELETE_SUBSCR =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons sub t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons cont rest =>
              simp only [hs_eq] at hstep
              cases hd : om.delItem (evalCtx P om n) cont sub cs.rt with
              | error _ _ => simp [hd] at hstep
              | ok u rt' =>
                cases u
                simp only [hd, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_DELETE_SUBSCR_ok P om n s c arg cont sub rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hd)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | STORE_SUBSCR =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons sub t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons cont t2 =>
              cases t2 with
              | nil => simp [hs_eq] at hstep
              | cons val rest =>
                simp only [hs_eq] at hstep
                cases hs : om.setItem (evalCtx P om n) cont sub val cs.rt with
                | error _ _ => simp [hs] at hstep
                | ok u rt' =>
                  cases u
                  simp only [hs, Option.some.injEq] at hstep; subst hstep
                  refine ⟨_, ?_, runLoop_STORE_SUBSCR_ok P om n s c arg sub cont val rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hs)⟩
                  exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | CONTAINS_OP =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons r t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons l rest =>
              simp only [hs_eq] at hstep
              cases hct : om.contains (evalCtx P om n) r l cs.rt with
              | error _ _ => simp [hct] at hstep
              | ok b rt' =>
                simp only [hct, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_CONTAINS_OP_ok P om n s c arg l r b rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hct)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | CONVERT_VALUE =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons v rest =>
            simp only [hs_eq] at hstep
            match arg with
            | 1 =>
              cases hv : om.str (evalCtx P om n) v cs.rt with
              | error _ _ => simp [hv] at hstep
              | ok res rt' =>
                simp only [hv, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_CONVERT_VALUE_str_ok P om n s c v res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hv)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
            | 2 =>
              cases hv : om.repr (evalCtx P om n) v cs.rt with
              | error _ _ => simp [hv] at hstep
              | ok res rt' =>
                simp only [hv, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_CONVERT_VALUE_repr_ok P om n s c v res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hv)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
            | 3 =>
              cases hv : om.ascii (evalCtx P om n) v cs.rt with
              | error _ _ => simp [hv] at hstep
              | ok res rt' =>
                simp only [hv, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_CONVERT_VALUE_ascii_ok P om n s c v res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hv)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
            | 0 => simp at hstep
            | _ + 4 => simp at hstep
        | FORMAT_SIMPLE =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons v rest =>
            simp only [hs_eq] at hstep
            cases his_str : isStrVal v with
            | some sv =>
              have hv_eq := isStrVal_some v sv his_str
              simp only [his_str, Option.some.injEq] at hstep; subst hstep
              refine ⟨_, ?_, runLoop_FORMAT_SIMPLE_str P om n s c arg sv rest hcs his (by rw [hstk, hs_eq, hv_eq])⟩
              exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, hrt, hprev⟩
            | none =>
              have hns := isStrVal_none v his_str
              simp only [his_str] at hstep
              cases hf : om.format (evalCtx P om n) v .null cs.rt with
              | error _ _ => simp [hf] at hstep
              | ok res rt' =>
                simp only [hf, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_FORMAT_SIMPLE_other_ok P om n s c arg v res rest rt' hcs his (by rw [hstk, hs_eq]) hns (by rw [hrt]; exact hf)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | FORMAT_WITH_SPEC =>
          cases hs_eq : cs.stack with
          | nil => simp [hs_eq] at hstep
          | cons fmtSpec t1 =>
            cases t1 with
            | nil => simp [hs_eq] at hstep
            | cons v rest =>
              simp only [hs_eq] at hstep
              cases hf : om.format (evalCtx P om n) v fmtSpec cs.rt with
              | error _ _ => simp [hf] at hstep
              | ok res rt' =>
                simp only [hf, Option.some.injEq] at hstep; subst hstep
                refine ⟨_, ?_, runLoop_FORMAT_WITH_SPEC_ok P om n s c arg v fmtSpec res rest rt' hcs his (by rw [hstk, hs_eq]) (by rw [hrt]; exact hf)⟩
                exact ⟨hcode, hfn, hglob, hbuil, hloc, hnext, hret, by rw [hnext], rfl, hfast, hown, rfl, hprev⟩
        | _ => simp at hstep
      · simp [hcache] at hstep

end PyLean.Tier2.CevalSimExt
