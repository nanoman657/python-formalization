import PyLean.Tier2.CompileValidatorCFG2Sound1

/-!
PyLean.Tier2.CompileValidatorCFG2Sound2 — Exact operational relation and `runLoop`
soundness proof for Group 2 of `CfgOp2` (35 opcodes: binary/cmp/subscr/slice,
builders, comprehension updaters, formatting, calls, intrinsics, imports, and
iterator ops), plus the unified `checkCfgOp2_sound` covering all 70 `CfgOp2` ops.
-/

namespace PyLean.Tier2.CompileValidatorCFG2

open PyLean.Bytecode
open PyLean.Bytecode.Uop
open PyLean.Bytecode.WP

/-- Exact source-level transition relation for Group 2 `CfgOp2` instructions. -/
def CfgOp2Step2 (P : Program) (om : ObjModel) (n : Nat) (c : Code) (pc : Nat)
    (op : CfgOp2) (s s' : St) : Prop :=
  match op with
  | .binOp nbArg =>
      ∃ l r res rest rt', s.stack = r :: l :: rest ∧
        om.binaryOp (evalCtx P om n) nbArg l r s.regs.rt = .ok res rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 6 }, stack := res :: rest }
  | .cmpOp idx =>
      ∃ l r res rest rt', s.stack = r :: l :: rest ∧
        (∀ arg, arg >>> 5 = idx → evalCompareOp om (evalCtx P om n) arg l r s.regs.rt = .ok res rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 2 }, stack := res :: rest }
  | .isOp inv =>
      ∃ l r rest, s.stack = r :: l :: rest ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 },
               stack := .bool (((if pyIs s.regs.rt l r then 1 else 0) ^^^ (if inv then 1 else 0)) != 0) :: rest }
  | .containsOp inv =>
      ∃ l r b rest rt', s.stack = r :: l :: rest ∧
        om.contains (evalCtx P om n) r l s.regs.rt = .ok b rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 2 },
               stack := .bool (((if b then 1 else 0) ^^^ (if inv then 1 else 0)) != 0) :: rest }
  | .storeSubscr =>
      ∃ sub cont val rest rt', s.stack = sub :: cont :: val :: rest ∧
        om.setItem (evalCtx P om n) cont sub val s.regs.rt = .ok () rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 2 }, stack := rest }
  | .deleteSubscr =>
      ∃ cont sub rest rt', s.stack = sub :: cont :: rest ∧
        om.delItem (evalCtx P om n) cont sub s.regs.rt = .ok () rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := rest }
  | .binarySlice =>
      ∃ cont startV stopV res rest rt', s.stack = stopV :: startV :: cont :: rest ∧
        (∀ ctx, om.getItem ctx cont (.ref s.regs.rt.heap.size) { s.regs.rt with heap := s.regs.rt.heap.push (.slice startV stopV .none) } = .ok res rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: rest }
  | .storeSlice =>
      ∃ val cont startV stopV rest rt', s.stack = stopV :: startV :: cont :: val :: rest ∧
        (∀ ctx, om.setItem ctx cont (.ref s.regs.rt.heap.size) val { s.regs.rt with heap := s.regs.rt.heap.push (.slice startV stopV .none) } = .ok () rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := rest }
  | .buildTuple count =>
      ∃ (vs rest : List Val) (tv : Val) (rt' : Rt), s.stack = vs.reverse ++ rest ∧ vs.length = count ∧
        mkTuple vs s.regs.rt = .ok tv rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := tv :: rest }
  | .buildList count =>
      ∃ (vs rest : List Val), s.stack = vs.reverse ++ rest ∧ vs.length = count ∧
        s' = { regs := { s.regs with rt := { s.regs.rt with heap := s.regs.rt.heap.push (.list vs.toArray) }, frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := .ref s.regs.rt.heap.size :: rest }
  | .buildSet count =>
      ∃ (vs rest : List Val) (rt' : Rt), s.stack = vs.reverse ++ rest ∧ vs.length = count ∧
        (∀ e, (setAddAll e (.ref s.regs.rt.heap.size) vs : RM Unit) { s.regs.rt with heap := s.regs.rt.heap.push (.set false #[]) } = .ok () rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := .ref s.regs.rt.heap.size :: rest }
  | .buildMap count =>
      ∃ (vs rest : List Val) (d : Val) (rt0 rt' : Rt), s.stack = vs.reverse ++ rest ∧ vs.length = count * 2 ∧
        (mkDict : RM Val) s.regs.rt = .ok d rt0 ∧
        (∀ e, (dictFromItems e vs d : RM Unit) rt0 = .ok () rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := d :: rest }
  | .buildString count =>
      ∃ (vs rest : List Val), s.stack = vs.reverse ++ rest ∧ vs.length = count ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 },
               stack := .str (String.join (vs.map fun | .str sv => sv | _ => "")) :: rest }
  | .buildSlice argc =>
      ∃ (vs rest : List Val), s.stack = vs.reverse ++ rest ∧ vs.length = argc ∧
        s' = { regs := { s.regs with rt := { s.regs.rt with heap := s.regs.rt.heap.push (.slice (vs.getD 0 .null) (vs.getD 1 .null) (if argc == 3 then vs.getD 2 .null else .none)) }, frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := .ref s.regs.rt.heap.size :: rest }
  | .unpackSeq count =>
      ∃ (seq : Val) (items rest : List Val) (rt' : Rt), s.stack = seq :: rest ∧
        (unpackIterable om (evalCtx P om n) seq count none : RM (List Val)) s.regs.rt = .ok items rt' ∧
        items.length = count ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 2 }, stack := items ++ rest }
  | .listAppend idx =>
      ∃ (v lst : Val) (mid below : List Val) (rt' : Rt), s.stack = (v :: (mid ++ [lst])) ++ below ∧ mid.length + 1 = idx ∧
        (listAppend lst v : RM Unit) s.regs.rt = .ok () rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := (mid ++ [lst]) ++ below }
  | .listExtend idx =>
      ∃ (it lst : Val) (mid below : List Val) (rt' : Rt), s.stack = (it :: (mid ++ [lst])) ++ below ∧ mid.length + 1 = idx ∧
        (∀ ctx, om.listExtend ctx lst it s.regs.rt = .ok () rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := (mid ++ [lst]) ++ below }
  | .setAdd idx =>
      ∃ (v s0 : Val) (mid below : List Val) (rt' : Rt), s.stack = (v :: (mid ++ [s0])) ++ below ∧ mid.length + 1 = idx ∧
        (isExactSet s0 : RM Bool) s.regs.rt = .ok true s.regs.rt ∧
        (∀ ctx, (setAdd om ctx s0 v : RM Unit) s.regs.rt = .ok () rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := (mid ++ [s0]) ++ below }
  | .setUpdate idx =>
      ∃ (it s0 : Val) (mid below : List Val) (rt' : Rt), s.stack = (it :: (mid ++ [s0])) ++ below ∧ mid.length + 1 = idx ∧
        (∀ ctx, om.setUpdate ctx s0 it s.regs.rt = .ok () rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := (mid ++ [s0]) ++ below }
  | .mapAdd idx =>
      ∃ (v key d : Val) (mid below : List Val) (rt' : Rt), s.stack = (v :: key :: (mid ++ [d])) ++ below ∧ mid.length + 1 = idx ∧
        (∀ ctx, (dictSet om ctx d key v : RM Unit) s.regs.rt = .ok () rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := (mid ++ [d]) ++ below }
  | .dictUpdate idx =>
      ∃ (upd d : Val) (mid below : List Val) (rt' : Rt), s.stack = (upd :: (mid ++ [d])) ++ below ∧ mid.length + 1 = idx ∧
        (∀ ctx, om.dictUpdate ctx d upd s.regs.rt = .ok () rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := (mid ++ [d]) ++ below }
  | .dictMerge idx =>
      ∃ (upd d x1 x2 callable : Val) (mid below : List Val) (rt' : Rt), s.stack = (upd :: (mid ++ [d, x2, x1, callable])) ++ below ∧ mid.length + 1 = idx ∧
        (∀ ctx, om.dictMerge ctx d upd s.regs.rt = .ok none rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := (mid ++ [d, x2, x1, callable]) ++ below }
  | .convertValue mode =>
      ∃ v res rest rt', s.stack = v :: rest ∧
        (if mode == 1 then om.str (evalCtx P om n) v s.regs.rt = .ok res rt'
         else if mode == 2 then om.repr (evalCtx P om n) v s.regs.rt = .ok res rt'
         else om.ascii (evalCtx P om n) v s.regs.rt = .ok res rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: rest }
  | .formatSimple =>
      (∃ sv rest, s.stack = .str sv :: rest ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := .str sv :: rest }) ∨
      (∃ v res rest rt', s.stack = v :: rest ∧ (∀ sv, v ≠ .str sv) ∧
        om.format (evalCtx P om n) v .null s.regs.rt = .ok res rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: rest })
  | .formatWithSpec =>
      ∃ v fmtSpec res rest rt', s.stack = fmtSpec :: v :: rest ∧
        om.format (evalCtx P om n) v fmtSpec s.regs.rt = .ok res rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: rest }
  | .call argc =>
      ∃ (argsRev rest : List Val) (self callable res : Val) (rt' : Rt), s.stack = argsRev ++ self :: callable :: rest ∧
        argsRev.length = argc ∧ (self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt) ∧
        isFunction callable s.regs.rt = .ok false s.regs.rt ∧
        om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) [] s.regs.rt = .ok res rt' ∧
        rt'.pendingExc = .null ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 4 }, stack := res :: rest }
  | .callKw argc =>
      ∃ (kwv : Val) (argsRev rest : List Val) (self callable res : Val) (kw : List String) (rt' : Rt),
        s.stack = kwv :: argsRev ++ self :: callable :: rest ∧
        argsRev.length = argc ∧ kwNames kwv s.regs.rt = .ok kw s.regs.rt ∧
        (self ≠ .null ∨ methodParts callable s.regs.rt = .ok none s.regs.rt) ∧
        isFunction callable s.regs.rt = .ok false s.regs.rt ∧
        om.call (evalCtx P om n) callable (withSelf self argsRev.reverse) kw s.regs.rt = .ok res rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 4 }, stack := res :: rest }
  | .callFunctionEx _ =>
      ∃ func selfOrNull callargs kwargs res rest rt', s.stack = kwargs :: callargs :: selfOrNull :: func :: rest ∧
        (isExactTuple callargs : RM Bool) s.regs.rt = .ok true s.regs.rt ∧
        (isFunction func : RM Bool) s.regs.rt = .ok false s.regs.rt ∧
        om.callDict (evalCtx P om n) func callargs kwargs s.regs.rt = .ok res rt' ∧
        rt'.pendingExc = .null ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 2 }, stack := res :: rest }
  | .callIntrinsic1 id =>
      ∃ v res rest rt', s.stack = v :: rest ∧
        (∀ ctx fr, om.intrinsic1 ctx fr id v s.regs.rt = .ok res rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: rest }
  | .callIntrinsic2 id =>
      ∃ v1 v2 res rest rt', s.stack = v1 :: v2 :: rest ∧
        (∀ ctx fr, om.intrinsic2 ctx fr id v2 v1 s.regs.rt = .ok res rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: rest }
  | .importName nameIdx =>
      ∃ nm fromlist level res rest rt', c.names[nameIdx]? = some nm ∧ s.stack = fromlist :: level :: rest ∧
        om.importName (evalCtx P om n) { s.regs.frame with instrPtr := pc } nm fromlist level s.regs.rt = .ok res rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: rest }
  | .importFrom nameIdx =>
      ∃ nm from_ res rest rt', c.names[nameIdx]? = some nm ∧ s.stack = from_ :: rest ∧
        (om.isLazyImport from_ : RM Bool) s.regs.rt = .ok false s.regs.rt ∧
        om.importFrom (evalCtx P om n) from_ nm s.regs.rt = .ok res rt' ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := res :: from_ :: rest }
  | .getIter =>
      ∃ o iter idx rest rt', s.stack = o :: rest ∧
        (∀ e, (getIterStack e c o : RM (List Val)) s.regs.rt = .ok [iter, idx] rt') ∧
        s' = { regs := { s.regs with rt := rt', frame := { s.regs.frame with instrPtr := pc }, next := pc + 2 }, stack := idx :: iter :: rest }
  | .endFor =>
      ∃ v rest, s.stack = v :: rest ∧
        s' = { regs := { s.regs with next := pc + 1 }, stack := rest }
  | .popIter =>
      ∃ a b rest, s.stack = a :: b :: rest ∧
        s' = { regs := { s.regs with frame := { s.regs.frame with instrPtr := pc }, next := pc + 1 }, stack := rest }
  | _ => False

theorem checkCfgOp2_sound2 (P : Program) (om : ObjModel) (n : Nat)
    (c : Code) (pc pc' : Nat) (op : CfgOp2) (s s' : St)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = pc)
    (hchk : checkCfgOp2 c pc op = some pc')
    (hstep : CfgOp2Step2 P om n c pc op s s') :
    pc' = pc + op.stride ∧ s'.regs.next = pc' ∧ SameFrameMeta2 s s' ∧
      runLoop P om (n + 1) s = runLoop P om n s' := by
  cases op with
  | binOp nbArg =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨l, r, res, rest, rt', hst, hbin, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_BINARY_OP_ok P om n s c nbArg l r res rest rt' hc (by rw [hnext]; exact hi) hst hbin⟩
  | cmpOp idx =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .COMPARE_OP with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (idx < 6 && ins.arg >>> 5 == idx) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk
            simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at ha
            obtain ⟨l, r, res, rest, rt', hst, hcmp, rfl⟩ := hstep
            have hsp := isOp0_spec c pc .COMPARE_OP ins hi
            exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
              by simpa [hnext] using runLoop_COMPARE_OP_ok P om n s c ins.arg l r res rest rt' hc (by rw [hnext]; exact hsp) hst (hcmp ins.arg ha.2)⟩
          · simp only [ha] at hchk; cases hchk
  | isOp inv =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨l, r, rest, hst, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_IS_OP P om n s c (if inv then 1 else 0) l r rest hc (by rw [hnext]; exact hi) hst⟩
  | containsOp inv =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨l, r, b, rest, rt', hst, hcont, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_CONTAINS_OP_ok P om n s c (if inv then 1 else 0) l r b rest rt' hc (by rw [hnext]; exact hi) hst hcont⟩
  | storeSubscr =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨sub, cont, val, rest, rt', hst, hset, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_STORE_SUBSCR_ok P om n s c arg sub cont val rest rt' hc (by rw [hnext]; exact hi) hst hset⟩
  | deleteSubscr =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨cont, sub, rest, rt', hst, hdel, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_DELETE_SUBSCR_ok P om n s c arg cont sub rest rt' hc (by rw [hnext]; exact hi) hst hdel⟩
  | binarySlice =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨cont, startV, stopV, res, rest, rt', hst, hget, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_BINARY_SLICE_ok_v2 P om n s c arg cont startV stopV res rest rt' hc (by rw [hnext]; exact hi) hst hget⟩
  | storeSlice =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨val, cont, startV, stopV, rest, rt', hst, hset, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_STORE_SLICE_ok P om n s c arg val cont startV stopV rest rt' hc (by rw [hnext]; exact hi) hst hset⟩
  | buildTuple count =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨vs, rest, tv, rt', hst, hlen, htup, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_BUILD_TUPLE P om n s c count vs rest tv rt' hc (by rw [hnext]; exact hi) hst hlen htup⟩
  | buildList count =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨vs, rest, hst, hlen, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_BUILD_LIST P om n s c count vs rest hc (by rw [hnext]; exact hi) hst hlen⟩
  | buildSet count =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨vs, rest, rt', hst, hlen, hadd, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_BUILD_SET_ok_v2 P om n s c count vs rest rt' hc (by rw [hnext]; exact hi) hst hlen hadd⟩
  | buildMap count =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨vs, rest, d, rt0, rt', hst, hlen, hmk, hadd, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_BUILD_MAP_ok P om n s c count vs rest d rt0 rt' hc (by rw [hnext]; exact hi) hst hlen hmk (hadd _)⟩
  | buildString count =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨vs, rest, hst, hlen, rfl⟩ := hstep
      refine ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩, ?_⟩
      have hr := runLoop_BUILD_STRING P om n s c count vs rest hc (by rw [hnext]; exact hi) hst hlen
      rw [hnext] at hr
      rw [hr]
      apply congrArg (runLoop P om n)
      apply congrArg (St.mk _)
      apply congrArg (· :: rest)
      apply congrArg Val.str
      apply congrArg String.join
      apply congrArg (fun f => List.map f vs)
      funext x
      cases x <;> rfl
  | buildSlice argc =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .BUILD_SLICE with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg == argc && (argc == 2 || argc == 3)) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk
            simp only [Bool.and_eq_true, beq_iff_eq] at ha
            obtain ⟨vs, rest, hst, hlen, rfl⟩ := hstep
            have hsp := isOp0_spec c pc .BUILD_SLICE ins hi
            rw [ha.1] at hsp
            exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
              by simpa [hnext] using runLoop_BUILD_SLICE P om n s c argc vs rest hc (by rw [hnext]; exact hsp) hst hlen⟩
          · simp only [ha] at hchk; cases hchk
  | unpackSeq count =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨seq, items, rest, rt', hst, hunp, hlen, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_UNPACK_SEQUENCE_ok P om n s c count seq items rest rt' hc (by rw [hnext]; exact hi) hst hunp hlen⟩
  | listAppend idx =>
      obtain ⟨rfl, _, hi⟩ := checkArgPos_spec hchk
      obtain ⟨v, lst, mid, below, rt', hst, hlen, happ, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LIST_APPEND_ok P om n s c idx v lst mid below rt' hc (by rw [hnext]; exact hi) hst hlen happ⟩
  | listExtend idx =>
      obtain ⟨rfl, _, hi⟩ := checkArgPos_spec hchk
      obtain ⟨it, lst, mid, below, rt', hst, hlen, hext, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_LIST_EXTEND_ok P om n s c idx it lst mid below rt' hc (by rw [hnext]; exact hi) hst hlen hext⟩
  | setAdd idx =>
      obtain ⟨rfl, _, hi⟩ := checkArgPos_spec hchk
      obtain ⟨v, s0, mid, below, rt', hst, hlen, hex, hadd, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_SET_ADD_ok P om n s c idx v s0 mid below rt' hc (by rw [hnext]; exact hi) hst hlen hex hadd⟩
  | setUpdate idx =>
      obtain ⟨rfl, _, hi⟩ := checkArgPos_spec hchk
      obtain ⟨it, s0, mid, below, rt', hst, hlen, hupd, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_SET_UPDATE_ok P om n s c idx it s0 mid below rt' hc (by rw [hnext]; exact hi) hst hlen hupd⟩
  | mapAdd idx =>
      obtain ⟨rfl, _, hi⟩ := checkArgPos_spec hchk
      obtain ⟨v, key, d, mid, below, rt', hst, hlen, hset, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_MAP_ADD_ok P om n s c idx v key d mid below rt' hc (by rw [hnext]; exact hi) hst hlen hset⟩
  | dictUpdate idx =>
      obtain ⟨rfl, _, hi⟩ := checkArgPos_spec hchk
      obtain ⟨upd, d, mid, below, rt', hst, hlen, hupd, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_DICT_UPDATE_ok P om n s c idx upd d mid below rt' hc (by rw [hnext]; exact hi) hst hlen hupd⟩
  | dictMerge idx =>
      obtain ⟨rfl, _, hi⟩ := checkArgPos_spec hchk
      obtain ⟨upd, d, x1, x2, callable, mid, below, rt', hst, hlen, hmerge, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_DICT_MERGE_ok P om n s c idx upd d x1 x2 callable mid below rt' hc (by rw [hnext]; exact hi) hst hlen hmerge⟩
  | convertValue mode =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .CONVERT_VALUE with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg == mode && (mode == 1 || mode == 2 || mode == 3)) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk
            simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq] at ha
            obtain ⟨v, res, rest, rt', hst, hconv, rfl⟩ := hstep
            have hsp := isOp0_spec c pc .CONVERT_VALUE ins hi
            rw [ha.1] at hsp
            rcases ha.2 with (rfl | rfl) | rfl
            · exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                by simpa [hnext] using runLoop_CONVERT_VALUE_str_ok P om n s c v res rest rt' hc (by rw [hnext]; exact hsp) hst (by simpa using hconv)⟩
            · exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                by simpa [hnext] using runLoop_CONVERT_VALUE_repr_ok P om n s c v res rest rt' hc (by rw [hnext]; exact hsp) hst (by simpa using hconv)⟩
            · exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
                by simpa [hnext] using runLoop_CONVERT_VALUE_ascii_ok P om n s c v res rest rt' hc (by rw [hnext]; exact hsp) hst (by simpa using hconv)⟩
          · simp only [ha] at hchk; cases hchk
  | formatSimple =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      rcases hstep with ⟨sv, rest, hst, rfl⟩ | ⟨v, res, rest, rt', hst, hns, hfmt, rfl⟩
      · exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
          by simpa [hnext] using runLoop_FORMAT_SIMPLE_str P om n s c arg sv rest hc (by rw [hnext]; exact hi) hst⟩
      · exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
          by simpa [hnext] using runLoop_FORMAT_SIMPLE_other_ok P om n s c arg v res rest rt' hc (by rw [hnext]; exact hi) hst hns hfmt⟩
  | formatWithSpec =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨v, fmtSpec, res, rest, rt', hst, hfmt, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_FORMAT_WITH_SPEC_ok P om n s c arg v fmtSpec res rest rt' hc (by rw [hnext]; exact hi) hst hfmt⟩
  | call argc =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨argsRev, rest, self, callable, res, rt', hst, hlen, hnoMeth, hnotFn, hcall, hpend, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_CALL_ext_ok P om n s c argc argsRev self callable res rest rt' hc (by rw [hnext]; exact hi) hst hlen hnoMeth hnotFn hcall hpend⟩
  | callKw argc =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨kwv, argsRev, rest, self, callable, res, kw, rt', hst, hlen, hkw, hnoMeth, hnotFn, hcall, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_CALL_KW_ext_ok P om n s c argc kwv argsRev self callable res kw rest rt' hc (by rw [hnext]; exact hi) hst hlen hkw hnoMeth hnotFn hcall⟩
  | callFunctionEx flags =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨func, selfOrNull, callargs, kwargs, res, rest, rt', hst, htup, hnotFn, hcall, hpend, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_CALL_FUNCTION_EX_ok P om n s c flags func selfOrNull callargs kwargs res rest rt' hc (by rw [hnext]; exact hi) hst htup hnotFn hcall hpend⟩
  | callIntrinsic1 id =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v, res, rest, rt', hst, hcall, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_CALL_INTRINSIC_1_ok P om n s c id v res rest rt' hc (by rw [hnext]; exact hi) hst hcall⟩
  | callIntrinsic2 id =>
      obtain ⟨rfl, hi⟩ := checkArgEq_spec hchk
      obtain ⟨v1, v2, res, rest, rt', hst, hcall, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_CALL_INTRINSIC_2_ok P om n s c id v1 v2 res rest rt' hc (by rw [hnext]; exact hi) hst hcall⟩
  | importName nameIdx =>
      unfold checkCfgOp2 at hchk
      cases hi : isOp0 c pc .IMPORT_NAME with
      | none => simp [hi] at hchk
      | some ins =>
          simp only [hi] at hchk
          by_cases ha : (ins.arg >>> 2 == nameIdx && ((ins.arg &&& 2) == 0) == false && (c.names[nameIdx]?).isSome) = true
          · simp only [ha, ↓reduceIte, Option.some.injEq] at hchk
            subst hchk
            simp only [Bool.and_eq_true, beq_iff_eq] at ha
            obtain ⟨nm, fromlist, level, res, rest, rt', hnm, hst, himp, rfl⟩ := hstep
            have hsp := isOp0_spec c pc .IMPORT_NAME ins hi
            exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
              by simpa [hnext] using runLoop_IMPORT_NAME_eager_ok P om n s c ins.arg nm fromlist level res rest rt' hc (by rw [hnext]; exact hsp) hst (by rw [ha.1.1]; exact hnm) ha.1.2 (by rw [hnext]; exact himp)⟩
          · simp only [ha] at hchk; cases hchk
  | importFrom nameIdx =>
      obtain ⟨rfl, hi, _⟩ := checkNameArg_spec hchk
      obtain ⟨nm, from_, res, rest, rt', hnm, hst, hnotlazy, himp, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_IMPORT_FROM_eager_ok P om n s c nameIdx nm from_ res rest rt' hc (by rw [hnext]; exact hi) hst hnm hnotlazy himp⟩
  | getIter =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨o, iter, idx, rest, rt', hst, hget, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_GET_ITER_ok P om n s c arg o iter idx rest rt' hc (by rw [hnext]; exact hi) hst (hget _)⟩
  | endFor =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨v, rest, hst, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_END_FOR P om n s c arg v rest hc (by rw [hnext]; exact hi) hst⟩
  | popIter =>
      obtain ⟨rfl, arg, hi⟩ := checkAnyArg_spec hchk
      obtain ⟨a, b, rest, hst, rfl⟩ := hstep
      exact ⟨rfl, by simp, ⟨rfl, rfl, rfl, rfl, rfl⟩,
        by simpa [hnext] using runLoop_POP_ITER P om n s c arg a b rest hc (by rw [hnext]; exact hi) hst⟩
  | _ => simp [CfgOp2Step2] at hstep

/-- Unified source-level transition relation covering all 70 `CfgOp2` constructors. -/
def CfgOp2Step (P : Program) (om : ObjModel) (n : Nat) (c : Code) (pc : Nat)
    (op : CfgOp2) (s s' : St) : Prop :=
  if op.isGroup1 then CfgOp2Step1 P om n c pc op s s' else CfgOp2Step2 P om n c pc op s s'

/-- Unified single-instruction soundness theorem for all 70 `CfgOp2` instructions. -/
theorem checkCfgOp2_sound (P : Program) (om : ObjModel) (n : Nat)
    (c : Code) (pc pc' : Nat) (op : CfgOp2) (s s' : St)
    (hc : P[s.regs.frame.code]? = some c) (hnext : s.regs.next = pc)
    (hchk : checkCfgOp2 c pc op = some pc')
    (hstep : CfgOp2Step P om n c pc op s s') :
    pc' = pc + op.stride ∧ s'.regs.next = pc' ∧ SameFrameMeta2 s s' ∧
      runLoop P om (n + 1) s = runLoop P om n s' := by
  unfold CfgOp2Step at hstep
  by_cases hg : op.isGroup1 = true
  · simp only [hg, ↓reduceIte] at hstep
    exact checkCfgOp2_sound1 P om n c pc pc' op s s' hc hnext hchk hstep
  · simp only [hg, Bool.false_eq_true, ↓reduceIte] at hstep
    exact checkCfgOp2_sound2 P om n c pc pc' op s s' hc hnext hchk hstep

end PyLean.Tier2.CompileValidatorCFG2
