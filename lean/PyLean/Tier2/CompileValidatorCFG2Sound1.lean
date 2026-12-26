import PyLean.Tier2.CompileValidatorCFG2Core

/-!
PyLean.Tier2.CompileValidatorCFG2Sound1 — Exact operational relation and `runLoop`
soundness proof for Group 1 of `CfgOp2` (35 opcodes: control hints, loads, stores,
deletes, cells, closures, stack ops, unary ops, and `TO_BOOL`).
-/

namespace PyLean.Tier2.CompileValidatorCFG2

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

/-- Structural preservation of frame metadata across non-returning instructions. -/
abbrev SameFrameMeta2 (s s' : St) : Prop :=
  s'.regs.frame.code = s.regs.frame.code ∧
  s'.regs.frame.globals = s.regs.frame.globals ∧
  s'.regs.frame.builtins = s.regs.frame.builtins ∧
  s'.regs.frame.owner = s.regs.frame.owner ∧
  s'.regs.prev = s.regs.prev

private theorem commonConstVal_isSome (idx : Nat) (h : idx < 12) :
    ∃ v, commonConstVal idx = some v := by
  match idx with
  | 0 => exact ⟨.cls "AssertionError", rfl⟩
  | 1 => exact ⟨.cls "NotImplementedError", rfl⟩
  | 2 => exact ⟨.cls "tuple", rfl⟩
  | 3 => exact ⟨.builtin "all", rfl⟩
  | 4 => exact ⟨.builtin "any", rfl⟩
  | 5 => exact ⟨.cls "list", rfl⟩
  | 6 => exact ⟨.cls "set", rfl⟩
  | 7 => exact ⟨.none, rfl⟩
  | 8 => exact ⟨.str "", rfl⟩
  | 9 => exact ⟨.bool true, rfl⟩
  | 10 => exact ⟨.bool false, rfl⟩
  | 11 => exact ⟨.int (-1), rfl⟩
  | n + 12 => omega

/-- Exact source-level transition relation for Group 1 `CfgOp2` instructions. -/
def CfgOp2Step1 (P : Program) (om : ObjModel) (n : Nat) (c : Code) (pc : Nat)
    (op : CfgOp2) (s s' : St) : Prop :=
  match op with
  | .nop | .notTaken =>
      s' = { s with regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 } }
  | .popTop =>
      ∃ v rest, s.stack = v :: rest ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := rest }
  | .pushNull =>
      s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := .null :: s.stack }
  | .loadBuildClass =>
      ∃ b rt', (∀ ctx, optItemOf om ctx s.regs.frame.builtins "__build_class__" s.regs.rt = .ok (some b) rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := b :: s.stack }
  | .matchMapping =>
      ∃ subj b rest rt', s.stack = subj :: rest ∧
        (om.isMapping subj : RM Bool) s.regs.rt = .ok b rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := .bool b :: subj :: rest }
  | .loadConst idx =>
      ∃ v, c.consts[idx]? = some v ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := v :: s.stack }
  | .loadSmallInt k =>
      s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := .int k :: s.stack }
  | .loadCommonConst idx =>
      ∃ v, commonConstVal idx = some v ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := v :: s.stack }
  | .loadLocal slot | .loadLocalBorrow slot =>
      ∃ v, s.regs.frame.fast[slot]? = some v ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := v :: s.stack }
  | .loadLocalCheck slot =>
      ∃ v, s.regs.frame.fast[slot]? = some v ∧ (v == .null) = false ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := v :: s.stack }
  | .loadLocalAndClear slot =>
      ∃ v, s.regs.frame.fast[slot]? = some v ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc, fast := s.regs.frame.fast.setIfInBounds slot .null }, next := pc + 1 }, stack := v :: s.stack }
  | .loadLocal2 s1 s2 | .loadLocalBorrow2 s1 s2 =>
      ∃ a b, s.regs.frame.fast[s1]? = some a ∧ s.regs.frame.fast[s2]? = some b ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := b :: a :: s.stack }
  | .storeLocal slot =>
      ∃ v rest, s.stack = v :: rest ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc, fast := s.regs.frame.fast.setIfInBounds slot v }, next := pc + 1 }, stack := rest }
  | .storeLocalLoadLocal s1 s2 =>
      ∃ v w rest, s.stack = v :: rest ∧ (s.regs.frame.fast.setIfInBounds s1 v)[s2]? = some w ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc, fast := s.regs.frame.fast.setIfInBounds s1 v }, next := pc + 1 }, stack := w :: rest }
  | .storeLocalStoreLocal s1 s2 =>
      ∃ x y rest, s.stack = x :: y :: rest ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc, fast := (s.regs.frame.fast.setIfInBounds s1 x).setIfInBounds s2 y }, next := pc + 1 }, stack := rest }
  | .deleteLocal slot =>
      ∃ v, s.regs.frame.fast[slot]? = some v ∧ (v == .null) = false ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc, fast := s.regs.frame.fast.setIfInBounds slot .null }, next := pc + 1 }, stack := s.stack }
  | .loadGlobal nameIdx p =>
      ∃ nm v rt', c.names[nameIdx]? = some nm ∧
        (∀ e r, r.frame.globals = s.regs.frame.globals → r.frame.builtins = s.regs.frame.builtins →
          r.rt = s.regs.rt → loadGlobal e nm r = .ok v { r with rt := rt' }) ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 5 }, stack := if p then .null :: v :: s.stack else v :: s.stack }
  | .storeGlobal nameIdx =>
      ∃ nm v rest rt', c.names[nameIdx]? = some nm ∧ s.stack = v :: rest ∧
        (dictSetStr s.regs.frame.globals nm v : RM Unit) s.regs.rt = .ok () rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := rest }
  | .loadAttr nameIdx false =>
      ∃ nm owner val rest rt', c.names[nameIdx]? = some nm ∧ s.stack = owner :: rest ∧
        om.getAttr (evalCtx P om n) owner nm s.regs.rt = .ok val rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 10 }, stack := val :: rest }
  | .loadAttr nameIdx true =>
      ∃ nm owner fn selfVal rest rt', c.names[nameIdx]? = some nm ∧ s.stack = owner :: rest ∧
        om.getMethod (evalCtx P om n) owner nm s.regs.rt = .ok (fn, selfVal) rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 10 }, stack := selfVal :: fn :: rest }
  | .storeAttr nameIdx =>
      ∃ nm owner val rest rt', c.names[nameIdx]? = some nm ∧ s.stack = owner :: val :: rest ∧
        om.setAttr (evalCtx P om n) owner nm val s.regs.rt = .ok () rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 5 }, stack := rest }
  | .deleteAttr nameIdx =>
      ∃ nm owner rest rt', c.names[nameIdx]? = some nm ∧ s.stack = owner :: rest ∧
        (∀ ctx, om.delAttr ctx owner nm s.regs.rt = .ok () rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := rest }
  | .loadSuperAttr nameIdx loadSelf p =>
      ∃ nm gs cls slf sup attr rest rt1 rt2, c.names[nameIdx]? = some nm ∧ s.stack = slf :: cls :: gs :: rest ∧
        om.call (evalCtx P om n) gs (if loadSelf || (gs == .cls "super") then [cls, slf] else []) [] s.regs.rt = .ok sup rt1 ∧
        om.getAttr (evalCtx P om n) sup nm rt1 = .ok attr rt2 ∧
        s' = { regs := { s.regs with rt := rt2, frame := { s.regs.frame with instrPtr := pc }, next := pc + 2 }, stack := if p then .null :: attr :: rest else attr :: rest }
  | .loadDeref slot =>
      ∃ cell v rt', s.regs.frame.fast[slot]? = some cell ∧
        (cellGet cell : RM Val) s.regs.rt = .ok v rt' ∧ v ≠ .null ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := v :: s.stack }
  | .storeDeref slot =>
      ∃ v cell rest rt', s.stack = v :: rest ∧ s.regs.frame.fast[slot]? = some cell ∧
        (cellSet cell v : RM Unit) s.regs.rt = .ok () rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := rest }
  | .makeCell slot =>
      ∃ v, s.regs.frame.fast[slot]? = some v ∧
        s' = { regs := { s.regs with rt := { s.regs.rt with heap := s.regs.rt.heap.push (.cell v) }, frame := { s.regs.frame with instrPtr := pc, fast := s.regs.frame.fast.setIfInBounds slot (.ref s.regs.rt.heap.size) }, next := pc + 1 }, stack := s.stack }
  | .copyFreeVars1 =>
      ∃ fnObj c0, (getFunc s.regs.frame.funcobj : RM FuncObj) s.regs.rt = .ok fnObj s.regs.rt ∧
        (tupleItems fnObj.closure : RM (Array Val)) s.regs.rt = .ok #[c0] s.regs.rt ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc, fast := s.regs.frame.fast.setIfInBounds (c.nlocalsplus - 1) c0 }, next := pc + 1 }, stack := s.stack }
  | .copy depth =>
      ∃ top b rest, s.stack = top ++ b :: rest ∧ top.length + 1 = depth ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := b :: top ++ b :: rest }
  | .swap depth =>
      ∃ t b mid rest, s.stack = t :: mid ++ b :: rest ∧ mid.length + 2 = depth ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := b :: mid ++ t :: rest }
  | .unaryNeg =>
      ∃ v res rest rt', s.stack = v :: rest ∧ om.negative (evalCtx P om n) v s.regs.rt = .ok res rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: rest }
  | .unaryInvert =>
      ∃ v res rest rt', s.stack = v :: rest ∧ om.invert (evalCtx P om n) v s.regs.rt = .ok res rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: rest }
  | .unaryNot =>
      ∃ b rest, s.stack = .bool b :: rest ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := .bool (!b) :: rest }
  | .toBool =>
      ∃ v b rest rt', s.stack = v :: rest ∧ om.isTrue (evalCtx P om n) v s.regs.rt = .ok b rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 4 }, stack := .bool b :: rest }
  | _ => False

theorem checkCfgOp2_sound1 (P : Program) (om : ObjModel) (n : Nat)
    (c : Code) (pc pc' : Nat) (op : CfgOp2) (s s' : St)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = pc)
    (hchk : checkCfgOp2 c pc op = some pc')
    (hstep : CfgOp2Step1 P om n c pc op s s') :
    pc' = pc + op.stride ∧ s'.regs.next = pc' ∧ SameFrameMeta2 s s' ∧
      runLoop P om (n + 1) s = runLoop P om n s' := by
  cases op with
  | nop =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      subst hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_NOP P om n s c arg hc (by rw [hnext]; exact hi)⟩
  | notTaken =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      subst hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_NOT_TAKEN P om n s c arg hc (by rw [hnext]; exact hi)⟩
  | popTop =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨v, rest, hst, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_POP_TOP P om n s c arg v rest hc (by rw [hnext]; exact hi) hst⟩
  | pushNull =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      subst hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_PUSH_NULL P om n s c arg hc (by rw [hnext]; exact hi)⟩
  | loadBuildClass =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨b, rt', hbc, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LOAD_BUILD_CLASS_ok P om n s c arg b rt' hc (by rw [hnext]; exact hi) hbc⟩
  | matchMapping =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨subj, b, rest, rt', hst, hmap, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_MATCH_MAPPING_ok P om n s c arg subj b rest rt' hc (by rw [hnext]; exact hi) hst hmap⟩
  | loadConst idx =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .LOAD_CONST with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg == idx) = true
          · simp only [ha, ↓reduceIte] at hchk
            cases hk : c.consts[idx]? with
            | none => simp [hk] at hchk
            | some cv =>
                simp only [hk] at hchk
                by_cases hnn : valNotNull cv = true
                · simp only [hnn, ↓reduceIte, Option.some.injEq] at hchk
                  subst hchk
                  obtain ⟨v, hv, rfl⟩ := hstep
                  have hsp := isOp0_spec c pc .LOAD_CONST ins hi
                  rw [beq_iff_eq.mp ha] at hsp
                  exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                    by simpa [hnext] using runLoop_LOAD_CONST P om n s c idx v hc (by rw [hnext]; exact hsp) hv⟩
                · simp [hnn] at hchk
          · simp [ha] at hchk
  | loadSmallInt k =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .LOAD_SMALL_INT with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg == k && k < 256) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk; subst hstep
            simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at ha
            have hsp := isOp0_spec c pc .LOAD_SMALL_INT ins hi
            rw [ha.1] at hsp
            exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
              by simpa [hnext] using runLoop_LOAD_SMALL_INT P om n s c k hc (by rw [hnext]; exact hsp)⟩
          · simp [ha] at hchk
  | loadCommonConst idx =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .LOAD_COMMON_CONSTANT with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg == idx && idx < 12) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk
            simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at ha
            obtain ⟨v, hv, rfl⟩ := hstep
            have hsp := isOp0_spec c pc .LOAD_COMMON_CONSTANT ins hi
            rw [ha.1] at hsp
            exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
              by simpa [hnext] using runLoop_LOAD_COMMON_CONSTANT P om n s c idx v hc (by rw [hnext]; exact hsp) hv⟩
          · simp [ha] at hchk
  | loadLocal slot =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v, hv, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LOAD_FAST P om n s c slot v hc (by rw [hnext]; exact hi) hv⟩
  | loadLocalBorrow slot =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v, hv, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LOAD_FAST_BORROW P om n s c slot v hc (by rw [hnext]; exact hi) hv⟩
  | loadLocalCheck slot =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v, hv, hnn, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LOAD_FAST_CHECK P om n s c slot v hc (by rw [hnext]; exact hi) hv hnn⟩
  | loadLocalAndClear slot =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v, hv, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LOAD_FAST_AND_CLEAR P om n s c slot v hc (by rw [hnext]; exact hi) hv⟩
  | loadLocal2 s1 s2 =>
      obtain ⟨rfl, arg, hi, hhi, hlo⟩ := checkPack4_spec hchk
      obtain ⟨a, b, ha, hb, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LOAD_FAST_LOAD_FAST P om n s c arg a b hc (by rw [hnext]; exact hi) (by rw [hhi]; exact ha) (by rw [hlo]; exact hb)⟩
  | loadLocalBorrow2 s1 s2 =>
      obtain ⟨rfl, arg, hi, hhi, hlo⟩ := checkPack4_spec hchk
      obtain ⟨a, b, ha, hb, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LOAD_FAST_BORROW_LOAD_FAST_BORROW P om n s c arg a b hc (by rw [hnext]; exact hi) (by rw [hhi]; exact ha) (by rw [hlo]; exact hb)⟩
  | storeLocal slot =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v, rest, hst, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_STORE_FAST P om n s c slot v rest hc (by rw [hnext]; exact hi) hst⟩
  | storeLocalLoadLocal s1 s2 =>
      obtain ⟨rfl, arg, hi, hhi, hlo⟩ := checkPack4_spec hchk
      obtain ⟨v, w, rest, hst, hw, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext, hhi, hlo] using runLoop_STORE_FAST_LOAD_FAST P om n s c arg v w rest hc (by rw [hnext]; exact hi) hst (by rw [hhi, hlo]; exact hw)⟩
  | storeLocalStoreLocal s1 s2 =>
      obtain ⟨rfl, arg, hi, hhi, hlo⟩ := checkPack4_spec hchk
      obtain ⟨x, y, rest, hst, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext, hhi, hlo] using runLoop_STORE_FAST_STORE_FAST P om n s c arg x y rest hc (by rw [hnext]; exact hi) hst⟩
  | deleteLocal slot =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v, hv, hnn, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_DELETE_FAST P om n s c slot v hc (by rw [hnext]; exact hi) hv hnn⟩
  | loadGlobal nameIdx p =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .LOAD_GLOBAL with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg >>> 1 == nameIdx && ins.arg &&& 1 == (if p then 1 else 0) && (c.names[nameIdx]?).isSome) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk
            simp only [Bool.and_eq_true, beq_iff_eq] at ha
            obtain ⟨nm, v, rt', hnm, hglob, rfl⟩ := hstep
            have hsp := isOp0_spec c pc .LOAD_GLOBAL ins hi
            cases p with
            | false =>
                exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                  by simpa [hnext] using runLoop_LOAD_GLOBAL_ok0 P om n s c ins.arg nm v rt' hc (by rw [hnext]; exact hsp) ha.1.2 (by rw [ha.1.1]; exact hnm) (hglob _ _ (by simp [beginInstr]) (by simp [beginInstr]) (by simp [beginInstr]))⟩
            | true =>
                exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                  by simpa [hnext] using runLoop_LOAD_GLOBAL_ok1 P om n s c ins.arg nm v rt' hc (by rw [hnext]; exact hsp) ha.1.2 (by rw [ha.1.1]; exact hnm) (hglob _ _ (by simp [beginInstr]) (by simp [beginInstr]) (by simp [beginInstr]))⟩
          · simp only [ha, ↓reduceIte] at hchk; cases hchk
  | storeGlobal nameIdx =>
      obtain ⟨rfl, hi, _⟩ := checkNameArg_spec hchk
      obtain ⟨nm, v, rest, rt', hnm, hst, hset, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_STORE_GLOBAL_ok P om n s c nameIdx nm v rest rt' hc (by rw [hnext]; exact hi) hst hnm hset⟩
  | loadAttr nameIdx p =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .LOAD_ATTR with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg >>> 1 == nameIdx && ins.arg &&& 1 == (if p then 1 else 0) && (c.names[nameIdx]?).isSome) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk
            simp only [Bool.and_eq_true, beq_iff_eq] at ha
            have hsp := isOp0_spec c pc .LOAD_ATTR ins hi
            cases p with
            | false =>
                obtain ⟨nm, owner, val, rest, rt', hnm, hst, hattr, rfl⟩ := hstep
                exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                  by simpa [hnext] using runLoop_LOAD_ATTR_plain_ok P om n s c ins.arg nm owner val rest rt' hc (by rw [hnext]; exact hsp) hst ha.1.2 (by rw [ha.1.1]; exact hnm) hattr⟩
            | true =>
                obtain ⟨nm, owner, fn, selfVal, rest, rt', hnm, hst, hmeth, rfl⟩ := hstep
                exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                  by simpa [hnext] using runLoop_LOAD_ATTR_method_ok P om n s c ins.arg nm owner fn selfVal rest rt' hc (by rw [hnext]; exact hsp) hst ha.1.2 (by rw [ha.1.1]; exact hnm) hmeth⟩
          · simp only [ha, ↓reduceIte] at hchk; cases hchk
  | storeAttr nameIdx =>
      obtain ⟨rfl, hi, _⟩ := checkNameArg_spec hchk
      obtain ⟨nm, owner, val, rest, rt', hnm, hst, hset, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_STORE_ATTR_ok P om n s c nameIdx nm owner val rest rt' hc (by rw [hnext]; exact hi) hst hnm hset⟩
  | deleteAttr nameIdx =>
      obtain ⟨rfl, hi, _⟩ := checkNameArg_spec hchk
      obtain ⟨nm, owner, rest, rt', hnm, hst, hdel, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_DELETE_ATTR_ok P om n s c nameIdx nm owner rest rt' hc (by rw [hnext]; exact hi) hst hnm hdel⟩
  | loadSuperAttr nameIdx loadSelf p =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .LOAD_SUPER_ATTR with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg >>> 2 == nameIdx && (ins.arg &&& 2 != 0) == loadSelf && ins.arg &&& 1 == (if p then 1 else 0) && (c.names[nameIdx]?).isSome) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk
            simp only [Bool.and_eq_true, beq_iff_eq] at ha
            obtain ⟨nm, gs, cls, slf, sup, attr, rest, rt1, rt2, hnm, hst, hsup, hattr, rfl⟩ := hstep
            have hsp := isOp0_spec c pc .LOAD_SUPER_ATTR ins hi
            have hsup' : om.call (evalCtx P om n) gs (if (ins.arg &&& 2 != 0) || (gs == .cls "super") then [cls, slf] else []) [] s.regs.rt = .ok sup rt1 := by
              rw [ha.1.1.2]; exact hsup
            cases p with
            | false =>
                exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                  by simpa [hnext] using runLoop_LOAD_SUPER_ATTR_attr_ok P om n s c ins.arg nm gs cls slf sup attr rest rt1 rt2 hc (by rw [hnext]; exact hsp) hst (by rw [ha.1.1.1]; exact hnm) ha.1.2 hsup' hattr⟩
            | true =>
                exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                  by simpa [hnext] using runLoop_LOAD_SUPER_ATTR_method_ok P om n s c ins.arg nm gs cls slf sup attr rest rt1 rt2 hc (by rw [hnext]; exact hsp) hst (by rw [ha.1.1.1]; exact hnm) ha.1.2 hsup' hattr⟩
          · simp only [ha, ↓reduceIte] at hchk; cases hchk
  | loadDeref slot =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨cell, v, rt', hloc, hcell, hnn, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LOAD_DEREF_ok P om n s c slot cell v rt' hc (by rw [hnext]; exact hi) hloc hcell hnn⟩
  | storeDeref slot =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v, cell, rest, rt', hst, hloc, hcell, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_STORE_DEREF_ok P om n s c slot v cell rest rt' hc (by rw [hnext]; exact hi) hst hloc hcell⟩
  | makeCell slot =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v, hloc, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_MAKE_CELL P om n s c slot v hc (by rw [hnext]; exact hi) hloc⟩
  | copyFreeVars1 =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨fnObj, c0, hfn, hcl, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_COPY_FREE_VARS_1 P om n s c fnObj c0 hc (by rw [hnext]; exact hi) hfn hcl⟩
  | copy depth =>
      obtain ⟨rfl, _, hi⟩ := checkArgPos_spec hchk
      obtain ⟨top, b, rest, hst, hlen, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_COPY P om n s c depth top b rest hc (by rw [hnext]; exact hi) hst hlen⟩
  | swap depth =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .SWAP with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg == depth && 2 ≤ depth) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk
            simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at ha
            obtain ⟨t, b, mid, rest, hst, hlen, rfl⟩ := hstep
            have hsp := isOp0_spec c pc .SWAP ins hi
            rw [ha.1] at hsp
            exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
              by simpa [hnext] using runLoop_SWAP P om n s c depth t b mid rest hc (by rw [hnext]; exact hsp) hst hlen⟩
          · simp [ha] at hchk
  | unaryNeg =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨v, res, rest, rt', hst, hneg, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_UNARY_NEGATIVE_ok P om n s c arg v res rest rt' hc (by rw [hnext]; exact hi) hst hneg⟩
  | unaryInvert =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨v, res, rest, rt', hst, hinv, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_UNARY_INVERT_ok P om n s c arg v res rest rt' hc (by rw [hnext]; exact hi) hst hinv⟩
  | unaryNot =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨b, rest, hst, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_UNARY_NOT P om n s c arg b rest hc (by rw [hnext]; exact hi) hst⟩
  | toBool =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨v, b, rest, rt', hst, htb, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_TO_BOOL_ok P om n s c arg v b rest rt' hc (by rw [hnext]; exact hi) hst htb⟩
  | _ => exact False.elim hstep

end PyLean.Tier2.CompileValidatorCFG2
