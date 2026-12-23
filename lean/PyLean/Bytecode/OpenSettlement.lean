import PyLean.Bytecode.Props
import PyLean.Binary64.Props

/-!
Settlement of the remaining `.open` entries in `PyLean.Bytecode`:
- Kernel refutations for the 3 already-stated gap propositions (`FormatRuns`, `FloatPowRuns`,
  `HugeShiftRuns`).
- Concrete, non-hollow propositions and kernel refutations for the 5 previously `NotYetStated`
  excluded runtime behaviors (`HugeIntPowBounded`, `HugeSeqRepeatOverflow`, `IsOnSmallIntAgrees`,
  `SetIterationOrderMatchesCPython`, `PopTopClosesDroppedGen`).
- `StackEffectsFull`: proves `Eff (numPopped op e.oparg) (numPushed op e.oparg) (execOp e op)`
  across all same-frame `stk`/`stkK`/`stkE`/`withDeopt`/guard/jump opcodes (with CPython's
  documented `oparg` lower bounds for `LIST_APPEND`-style, `COPY`, and `SWAP` opcodes).
-/

namespace PyLean.Bytecode

open Uop

/-! ## 1. Refutations of the 3 already-stated gap propositions -/

theorem formatRuns_refuted : ¬ FormatRuns := by
  intro h
  have h1 := (h (Proto.mkOM #[] 0) ⟨fun _ _ => throw .fuel⟩ "%s" [] {} {}
    "str % with conversions is not modelled").1
  apply h1
  unfold Proto.seqBinary
  simp [String.contains]
  rfl

private theorem cpow_neg2_half :
    Binary64.floatPowCore Proto.cpow (toF 0xc000000000000000) (toF 0x3fe0000000000000) =
      .ok (.complexPow (toF 0xc000000000000000) (toF 0x3fe0000000000000)) := by
  have hxfin : (toF 0xc000000000000000).isFinite = true := by decide +kernel
  have hyfin : (toF 0x3fe0000000000000).isFinite = true := by decide +kernel
  have hxr : (toF 0xc000000000000000).toRat = -2 := by decide +kernel
  have hyr : (toF 0x3fe0000000000000).toRat = 1 / 2 := by decide +kernel
  have h0f : Binary64.d0.isFinite = true := Binary64.d0_isFinite
  have h0r : Binary64.d0.toRat = 0 := Binary64.d0_toRat
  have heq_y0 : Binary64.F64.eq (toF 0x3fe0000000000000) Binary64.d0 = false := by
    rw [Binary64.eq_of_finite hyfin h0f, hyr, h0r]; decide +kernel
  have hx_nan : (toF 0xc000000000000000).isNaN = false := by decide +kernel
  have hy_nan : (toF 0x3fe0000000000000).isNaN = false := by decide +kernel
  have hx_inf : (toF 0xc000000000000000).isInf = false := by decide +kernel
  have hy_inf : (toF 0x3fe0000000000000).isInf = false := by decide +kernel
  have heq_x0 : Binary64.F64.eq (toF 0xc000000000000000) Binary64.d0 = false := by
    rw [Binary64.eq_of_finite hxfin h0f, hxr, h0r]; decide +kernel
  have hlt_x0 : Binary64.F64.lt (toF 0xc000000000000000) Binary64.d0 = true := by
    rw [Binary64.lt_of_finite hxfin h0f, hxr, h0r]; decide +kernel
  have hfl : Binary64.F64.floor (toF 0x3fe0000000000000) = Binary64.d0 := by
    unfold Binary64.F64.floor
    have hys : (toF 0x3fe0000000000000).sign = false := by decide +kernel
    have hyz : (toF 0x3fe0000000000000).isZero = false := by decide +kernel
    have hfi : (toF 0x3fe0000000000000).floorInt = 0 := by
      unfold Binary64.F64.floorInt
      rw [hyr]
      decide +kernel
    simp [hy_nan, hyfin, hyz, hys, hfi]; decide +kernel
  have hne_fl : Binary64.F64.ne (toF 0x3fe0000000000000)
      (Binary64.F64.floor (toF 0x3fe0000000000000)) = true := by
    rw [hfl]; simp [Binary64.F64.ne, heq_y0]
  simp [Binary64.floatPowCore, heq_y0, hx_nan, hy_nan, hx_inf, hy_inf, heq_x0, hlt_x0, hne_fl]

theorem floatPowRuns_refuted : ¬ FloatPowRuns := by
  intro h
  have h1 := h 0xc000000000000000 0x3fe0000000000000 {} {}
    "float ** gives a complex result, which is not modelled"
  apply h1
  simp only [Proto.floatBinary, cpow_neg2_half]
  rfl

theorem hugeShiftRuns_refuted : ¬ HugeShiftRuns := by
  intro h
  have h1 := h 1 (1 <<< 24) {} {} "left shift too large for the model"
  apply h1
  simp only [Proto.intBinary]
  rw [ite_eq_right (by decide), ite_eq_right (by decide), ite_eq_left (by decide)]
  rfl

/-! ## 2. Non-hollow propositions & refutations for the 5 gap entries -/

/-- `long_pow` bounds huge integer exponentiation by raising a Python exception above some limit.
False in the VM: `Proto.intBinary 8` computes `a ^ b.toNat` unboundedly with no `MemoryError`. -/
def HugeIntPowBounded : Prop :=
  ∃ limit : Int, ∀ (a b : Int) (rt : Rt), 2 ≤ a → limit ≤ b →
    ∃ e rt', Proto.intBinary 8 a b rt = .error (.exc e) rt'

theorem hugeIntPowBounded_refuted : ¬ HugeIntPowBounded := by
  intro ⟨limit, h⟩
  let b : Int := max limit 0
  obtain ⟨e, rt', he⟩ := h 2 b {} (by decide) (by omega)
  have hb : b ≥ 0 := by omega
  have hres : Proto.intBinary 8 2 b {} = .ok (some (.int ((2 : Int) ^ b.toNat))) {} := by
    simp only [Proto.intBinary, hb, ite_true]
    rfl
  rw [hres] at he
  cases he

/-- Repeating a `str` by more than `Py_ssize_t` max raises a Python exception (`OverflowError` or
`MemoryError`). False in the VM: `Proto.seqBinary 5` returns `pyStrRepeat` with no bounds check. -/
def HugeSeqRepeatOverflow : Prop :=
  ∀ (om : ObjModel) (ctx : Ctx) (s : String) (n : Int) (rt : Rt),
    PyLean.ssizeMax < n →
    ∃ e rt', Proto.seqBinary om ctx 5 (.str s) (.int n) rt = .error (.exc e) rt'

theorem hugeSeqRepeatOverflow_refuted : ¬ HugeSeqRepeatOverflow := by
  intro h
  obtain ⟨e, rt', he⟩ := h (Proto.mkOM #[] 0) ⟨fun _ _ => throw .fuel⟩ "a" (PyLean.ssizeMax + 1) {}
    (by omega)
  have hres : Proto.seqBinary (Proto.mkOM #[] 0) ⟨fun _ _ => throw .fuel⟩ 5
      (.str "a") (.int (PyLean.ssizeMax + 1)) {} =
      .ok (some (.str (Proto.pyStrRepeat "a" (PyLean.ssizeMax + 1)))) {} := by
    simp [Proto.seqBinary, Proto.intOf, pure, EStateM.pure]
  rw [hres] at he
  cases he

/-- `1 is 1` evaluates to `True` under the default runtime (`Rt.sameImmediate` defaults to
`fun _ _ => false`, so equal ints return `False`). -/
def IsOnSmallIntAgrees : Prop :=
  ∀ (e : Env) (s : St), e.oparg = 0 → s.regs.rt = {} → s.stack = [.int 1, .int 1] →
    ∃ s', execOp e .IS_OP s = .ok () s' ∧ s'.stack = [.bool true]

theorem isOnSmallIntAgrees_refuted : ¬ IsOnSmallIntAgrees := by
  intro h
  obtain ⟨s', heq, hst⟩ := h { recEnv with oparg := 0 } { stack := [.int 1, .int 1] } rfl rfl rfl
  have hval : execOp { recEnv with oparg := 0 } .IS_OP { stack := [.int 1, .int 1] } =
      .ok () { stack := [.bool false] } := by
    simp [execOp, IS_OP, stk, popN, BM.lift, pyIs, singletonVal,
      bind, EStateM.bind, pure, EStateM.pure]
    rfl
  rw [hval] at heq
  cases heq
  simp at hst

/-- Building `{100, 1}` orders elements as CPython 3.15.2 does (`list({100, 1}) == [1, 100]`
by hash table slot order). False in the VM: `BUILD_SET` preserves insertion order `[100, 1]`. -/
def SetIterationOrderMatchesCPython : Prop :=
  let e : Env := { P := #[], om := Proto.builtinOM #[], ctx := ⟨fun _ _ => throw .fuel⟩,
                   opcode := .BUILD_SET, oparg := 2, this := 0 }
  let s : St := { stack := [.int 1, .int 100] }
  match execOp e .BUILD_SET s with
  | .ok () s' =>
    match s'.stack with
    | [.ref a] =>
      match s'.regs.rt.heap[a]? with
      | some (.set _ items) => items[0]?.map Prod.snd = some (.int 1)
      | _ => False
    | _ => False
  | .error _ _ => False

theorem setIterationOrderMatchesCPython_refuted : ¬ SetIterationOrderMatchesCPython := by
  unfold SetIterationOrderMatchesCPython
  dsimp only
  let ctx0 : Ctx := ⟨fun _ _ => throw .fuel⟩
  let e0 : Env := { P := #[], om := Proto.builtinOM #[], ctx := ctx0,
                    opcode := .BUILD_SET, oparg := 2, this := 0 }
  have h100 : (Proto.builtinOM #[]).hash ctx0 (.int 100) ({ heap := #[.set false #[]] } : Rt) =
      .ok 100 { heap := #[.set false #[]] } := by
    show Proto.hashImpl (Proto.mkOM #[] 23) ctx0 (.int 100) _ = _
    simp only [Proto.hashImpl, pure, EStateM.pure]
    rfl
  have h1 : (Proto.builtinOM #[]).hash ctx0 (.int 1)
      ({ heap := #[.set false #[(100, .int 100)]] } : Rt) =
      .ok 1 { heap := #[.set false #[(100, .int 100)]] } := by
    show Proto.hashImpl (Proto.mkOM #[] 23) ctx0 (.int 1) _ = _
    simp only [Proto.hashImpl, pure, EStateM.pure]
    rfl
  have hadd : setAddAll e0 (.ref 0) [.int 100, .int 1] ({ heap := #[.set false #[]] } : Rt) =
      .ok () { heap := #[.set false #[(100, .int 100), (1, .int 1)]] } := by
    have hg0 : getObj 0 ({ heap := #[.set false #[]] } : Rt) = .ok (.set false #[]) { heap := #[.set false #[]] } := rfl
    have hg1 : getObj 0 ({ heap := #[.set false #[(100, .int 100)]] } : Rt) =
        .ok (.set false #[(100, .int 100)]) { heap := #[.set false #[(100, .int 100)]] } := rfl
    have hs0 : setObj 0 (.set false #[(100, .int 100)]) ({ heap := #[.set false #[]] } : Rt) =
        .ok () { heap := #[.set false #[(100, .int 100)]] } := rfl
    have hs1 : setObj 0 (.set false #[(100, .int 100), (1, .int 1)])
        ({ heap := #[.set false #[(100, .int 100)]] } : Rt) =
        .ok () { heap := #[.set false #[(100, .int 100), (1, .int 1)]] } := rfl
    have hh100 : hashFor (Proto.builtinOM #[]) ctx0 "set element" (.int 100)
        ({ heap := #[.set false #[]] } : Rt) = .ok 100 { heap := #[.set false #[]] } := by
      simp only [hashFor, tryExc, h100]
    have hh1 : hashFor (Proto.builtinOM #[]) ctx0 "set element" (.int 1)
        ({ heap := #[.set false #[(100, .int 100)]] } : Rt) =
        .ok 1 { heap := #[.set false #[(100, .int 100)]] } := by
      simp only [hashFor, tryExc, h1]
    simp only [setAddAll, setAdd, e0, bind, EStateM.bind, pure, EStateM.pure,
      hh100, hg0]
    have hf0 : ((#[] : Array (Int × Val)).toList.anyM (fun kv =>
        if (kv.fst == 100) = true then eqBool (Proto.builtinOM #[]) ctx0 (.int 100) kv.snd
        else EStateM.pure false) : RM Bool)
        ({ heap := #[.set false #[]] } : Rt) = .ok false { heap := #[.set false #[]] } := rfl
    simp only [hf0, Bool.not_false, ↓reduceIte]
    rfl
  have hbody : execOp e0 .BUILD_SET { stack := [.int 1, .int 100] } =
      .ok () { regs := { rt := { heap := #[.set false #[(100, .int 100), (1, .int 1)]] } },
               stack := [.ref 0] } := by
    have halloc : alloc (.set false #[]) ({} : Rt) = .ok (.ref 0) { heap := #[.set false #[]] } := rfl
    have hrm : (do
        let s ← (alloc (.set false #[]) : RM Val)
        (setAddAll e0 s [.int 100, .int 1] : RM Unit)
        pure [s] : RM (List Val)) {} =
        .ok [.ref 0] { heap := #[.set false #[(100, .int 100), (1, .int 1)]] } := by
      show (alloc (.set false #[]) >>= fun s =>
        setAddAll e0 s [.int 100, .int 1] >>= fun _ => pure [s]) {} = _
      simp only [bind, EStateM.bind, halloc, hadd, pure, EStateM.pure]
    have hbm : (BM.lift (do
        let s ← (alloc (.set false #[]) : RM Val)
        (setAddAll e0 s [.int 100, .int 1] : RM Unit)
        pure [s] : RM (List Val)) : M (List Val)) { stack := [] } =
        .ok [.ref 0] { regs := { rt := { heap := #[.set false #[(100, .int 100), (1, .int 1)]] } },
                       stack := [] } := by
      unfold BM.lift
      dsimp only
      change (match (match (do
        let s ← (alloc (.set false #[]) : RM Val)
        (setAddAll e0 s [.int 100, .int 1] : RM Unit)
        pure [s] : RM (List Val)) {} with
        | EStateM.Result.ok a rt => EStateM.Result.ok a ({ rt := rt } : Regs)
        | EStateM.Result.error e rt => EStateM.Result.error e ({ rt := rt } : Regs)) with
        | EStateM.Result.ok a r => EStateM.Result.ok a ({ regs := r, stack := [] } : St)
        | EStateM.Result.error e r => EStateM.Result.error e ({ regs := r, stack := [] } : St)) = _
      rw [hrm]
    unfold execOp BUILD_SET stk
    show (popN 2 >>= fun ins =>
      BM.lift (do let s ← (alloc (.set false #[]) : RM Val); setAddAll e0 s ins; pure [s]) >>= fun outs =>
      if outs.length = 1 then pushAll outs else fault "wrong number of outputs") { stack := [.int 1, .int 100] } = _
    have hpop : popN 2 { stack := [.int 1, .int 100] } = .ok [.int 100, .int 1] { stack := [] } := rfl
    simp only [bind, EStateM.bind, hpop]
    exact congrArg (fun x => match x with
      | EStateM.Result.ok outs s => (if outs.length = 1 then pushAll outs else fault "wrong number of outputs") s
      | EStateM.Result.error e s => EStateM.Result.error e s) hbm
  rw [hbody]
  simp

/-- Dropping the sole reference to a suspended generator with `POP_TOP` closes it (runs its
finalizer). False in the VM: there are no reference counts, so `POP_TOP` leaves the heap intact. -/
def PopTopClosesDroppedGen : Prop :=
  let s : St := { regs := { rt := { heap := #[.gen susp] } }, stack := [.ref 0] }
  match execOp recEnv .POP_TOP s with
  | .ok () s' =>
    match (s'.regs.rt.heap[0]? : Option Obj) with
    | some (.gen g) => g.frameState ≠ 1
    | _ => True
  | .error _ _ => False

theorem popTopClosesDroppedGen_refuted : ¬ PopTopClosesDroppedGen := by
  unfold PopTopClosesDroppedGen
  dsimp only
  simp [execOp, POP_TOP, stk, popN, pushAll, BM.lift, susp,
    bind, EStateM.bind, pure, EStateM.pure]

/-! ## 3. Semantic `Eff` combinators & full same-frame opcode coverage -/

theorem eff_pure {α : Type} (a : α) : Eff 0 0 (pure a : M α) := by
  intro s b s' h
  simp only [pure, EStateM.pure] at h
  cases h
  simp

theorem eff_fault {α : Type} (msg : String) (p q : Nat) : Eff p q (fault msg : M α) := by
  intro s a s' h
  unfold fault at h
  simp [throw, throwThe, MonadExceptOf.throw, EStateM.throw] at h

theorem eff_liftBM {α : Type} (m : BM α) : Eff 0 0 (BM.lift m) := by
  intro s a s' h
  have := liftB_stack h
  simp [this]

theorem eff_withDeopt {p q : Nat} {m g : M Unit} (hm : Eff p q m) (hg : Eff p q g) :
    Eff p q (withDeopt m g) := by
  intro s a s' h
  simp only [withDeopt] at h
  split at h
  · exact hg s a s' h
  · exact hm s a s' h

theorem Eff.seqK {α β : Type} {m : M α} {k : M β} {p q : Nat}
    (h₁ : Eff p q m) (h₂ : Eff 0 0 k) : Eff p q (m *> k) := by
  intro s a s' h
  simp only [SeqRight.seqRight, EStateM.seqRight] at h
  split at h
  · rename_i s1 hm
    obtain ⟨h1, h2, h3⟩ := h₁ s _ s1 hm
    obtain ⟨_, h4, h5⟩ := h₂ s1 a s' h
    simp only [List.drop_zero] at h5
    exact ⟨h1, by omega, by rw [h5, h3]⟩
  · cases h

theorem Eff.bind0 {α β : Type} {m : M α} {f : α → M β} {p q : Nat}
    (h₁ : Eff 0 0 m) (h₂ : ∀ x, Eff p q (f x)) : Eff p q (m >>= f) := by
  intro s a s' h
  simp only [bind, EStateM.bind] at h
  split at h
  · rename_i x s1 hm
    obtain ⟨_, _, h4⟩ := h₁ s x s1 hm
    obtain ⟨h5, h6, h7⟩ := h₂ x s1 a s' h
    simp only [List.drop_zero] at h4
    rw [h4] at h5 h6 h7
    exact ⟨h5, h6, h7⟩
  · cases h

theorem Eff.seqAdd {α β : Type} {m : M α} {k : M β} {p q r : Nat}
    (h₁ : Eff p q m) (h₂ : Eff 0 r k) : Eff p (q + r) (m *> k) := by
  intro s a s' h
  simp only [SeqRight.seqRight, EStateM.seqRight] at h
  split at h
  · rename_i s1 hm
    obtain ⟨h1, h2, h3⟩ := h₁ s _ s1 hm
    obtain ⟨_, h5, h6⟩ := h₂ s1 a s' h
    simp only [List.drop_zero] at h6
    refine ⟨h1, by omega, ?_⟩
    have : s'.stack.drop (q + r) = (s'.stack.drop r).drop q := by
      rw [Nat.add_comm, ← List.drop_drop]
    rw [this, h6, h3]
  · cases h

theorem Eff.step {α β : Type} {m : M α} {k : M β} {p q r : Nat}
    (h₁ : Eff p q m) (h₂ : Eff q r k) : Eff p r (m *> k) := by
  intro s a s' h
  simp only [SeqRight.seqRight, EStateM.seqRight] at h
  split at h
  · rename_i s1 hm
    obtain ⟨h1, h2, h3⟩ := h₁ s _ s1 hm
    obtain ⟨h4, h5, h6⟩ := h₂ s1 a s' h
    exact ⟨h1, by omega, by rw [h6, h3]⟩
  · cases h

theorem eff_pushNullConditional (e : Env) :
    Eff 0 (e.oparg &&& 1) (_PUSH_NULL_CONDITIONAL e) :=
  eff_stk 0 (e.oparg &&& 1) _

/-- Opcodes whose execution in `execOp` stays within the current frame and matches
`(numPopped op oparg, numPushed op oparg)`. -/
def SameFrameOp (o : Op) (a : Nat) : Bool :=
  match o with
  | .CACHE | .RESERVED | .TRACE_RECORD | .ENTER_EXECUTOR
  | .INSTRUMENTED_LINE | .INSTRUMENTED_INSTRUCTION | .EXTENDED_ARG
  | .NOP | .NOT_TAKEN | .INSTRUMENTED_NOT_TAKEN
  | .RESUME | .RESUME_CHECK | .RESUME_CHECK_JIT | .INSTRUMENTED_RESUME
  | .LOAD_FAST_CHECK | .LOAD_FAST | .LOAD_FAST_BORROW | .LOAD_FAST_AND_CLEAR
  | .LOAD_FAST_LOAD_FAST | .LOAD_FAST_BORROW_LOAD_FAST_BORROW
  | .LOAD_CONST | .LOAD_SMALL_INT
  | .STORE_FAST | .STORE_FAST_LOAD_FAST | .STORE_FAST_STORE_FAST
  | .POP_TOP | .PUSH_NULL | .END_FOR | .POP_ITER | .INSTRUMENTED_POP_ITER
  | .END_SEND | .INSTRUMENTED_END_SEND
  | .UNARY_NEGATIVE | .UNARY_NOT | .UNARY_INVERT
  | .TO_BOOL | .TO_BOOL_BOOL | .TO_BOOL_INT | .TO_BOOL_LIST | .TO_BOOL_NONE
  | .TO_BOOL_STR | .TO_BOOL_ALWAYS_TRUE
  | .BINARY_OP | .BINARY_OP_MULTIPLY_INT | .BINARY_OP_ADD_INT | .BINARY_OP_SUBTRACT_INT
  | .BINARY_OP_MULTIPLY_FLOAT | .BINARY_OP_ADD_FLOAT | .BINARY_OP_SUBTRACT_FLOAT
  | .BINARY_OP_ADD_UNICODE | .BINARY_OP_INPLACE_ADD_UNICODE | .BINARY_OP_EXTEND
  | .BINARY_OP_SUBSCR_LIST_INT | .BINARY_OP_SUBSCR_LIST_SLICE
  | .BINARY_OP_SUBSCR_STR_INT | .BINARY_OP_SUBSCR_USTR_INT
  | .BINARY_OP_SUBSCR_TUPLE_INT | .BINARY_OP_SUBSCR_DICT
  | .BINARY_SLICE | .STORE_SLICE
  | .STORE_SUBSCR | .STORE_SUBSCR_LIST_INT | .STORE_SUBSCR_DICT | .DELETE_SUBSCR
  | .CALL_INTRINSIC_1 | .CALL_INTRINSIC_2
  | .GET_AITER | .GET_ANEXT | .GET_AWAITABLE
  | .POP_EXCEPT | .LOAD_COMMON_CONSTANT | .LOAD_BUILD_CLASS
  | .STORE_NAME | .DELETE_NAME
  | .UNPACK_SEQUENCE | .UNPACK_SEQUENCE_TUPLE | .UNPACK_SEQUENCE_LIST
  | .STORE_ATTR | .STORE_ATTR_INSTANCE_VALUE | .STORE_ATTR_SLOT | .STORE_ATTR_WITH_HINT
  | .DELETE_ATTR | .STORE_GLOBAL | .DELETE_GLOBAL
  | .LOAD_LOCALS | .LOAD_FROM_DICT_OR_GLOBALS | .LOAD_NAME
  | .LOAD_GLOBAL | .LOAD_GLOBAL_MODULE | .LOAD_GLOBAL_BUILTIN
  | .DELETE_FAST | .MAKE_CELL | .DELETE_DEREF | .LOAD_FROM_DICT_OR_DEREF
  | .LOAD_DEREF | .STORE_DEREF | .COPY_FREE_VARS
  | .BUILD_STRING | .BUILD_INTERPOLATION | .BUILD_TEMPLATE | .BUILD_TUPLE
  | .BUILD_LIST | .BUILD_SET | .BUILD_MAP | .SETUP_ANNOTATIONS
  | .LOAD_ATTR_INSTANCE_VALUE | .LOAD_ATTR_MODULE | .LOAD_ATTR_WITH_HINT
  | .LOAD_ATTR_SLOT | .LOAD_ATTR_CLASS | .LOAD_ATTR_CLASS_WITH_METACLASS_CHECK
  | .COMPARE_OP | .COMPARE_OP_FLOAT | .COMPARE_OP_INT | .COMPARE_OP_STR
  | .IS_OP | .CONTAINS_OP | .CONTAINS_OP_SET | .CONTAINS_OP_DICT
  | .CHECK_EG_MATCH | .CHECK_EXC_MATCH | .IMPORT_NAME | .IMPORT_FROM
  | .JUMP_FORWARD | .JUMP_BACKWARD | .JUMP_BACKWARD_NO_JIT | .JUMP_BACKWARD_JIT
  | .JUMP_BACKWARD_NO_INTERRUPT
  | .INSTRUMENTED_JUMP_FORWARD | .INSTRUMENTED_JUMP_BACKWARD
  | .POP_JUMP_IF_TRUE | .POP_JUMP_IF_FALSE | .POP_JUMP_IF_NONE | .POP_JUMP_IF_NOT_NONE
  | .INSTRUMENTED_POP_JUMP_IF_TRUE | .INSTRUMENTED_POP_JUMP_IF_FALSE
  | .INSTRUMENTED_POP_JUMP_IF_NONE | .INSTRUMENTED_POP_JUMP_IF_NOT_NONE
  | .GET_LEN | .MATCH_CLASS | .MATCH_MAPPING | .MATCH_SEQUENCE | .MATCH_KEYS
  | .GET_ITER | .GET_ITER_SELF | .GET_ITER_VIRTUAL
  | .LOAD_SPECIAL | .PUSH_EXC_INFO
  | .MAKE_FUNCTION | .SET_FUNCTION_ATTRIBUTE | .BUILD_SLICE
  | .CONVERT_VALUE | .FORMAT_SIMPLE | .FORMAT_WITH_SPEC
  | .EXIT_INIT_CHECK | .LOAD_ATTR | .LOAD_SUPER_ATTR
  | .INSTRUMENTED_LOAD_SUPER_ATTR => true
  | .UNPACK_SEQUENCE_TWO_TUPLE => a == 2
  | .LOAD_ATTR_METHOD_WITH_VALUES | .LOAD_ATTR_METHOD_NO_DICT | .LOAD_ATTR_METHOD_LAZY_DICT
  | .LOAD_SUPER_ATTR_METHOD => (a &&& 1) == 1
  | .LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES | .LOAD_ATTR_NONDESCRIPTOR_NO_DICT
  | .LOAD_SUPER_ATTR_ATTR => (a &&& 1) == 0
  | .LIST_APPEND | .LIST_EXTEND | .SET_ADD | .SET_UPDATE
  | .DICT_UPDATE | .DICT_MERGE | .MAP_ADD | .COPY => decide (1 ≤ a)
  | .SWAP => decide (2 ≤ a)
  | _ => false

/-- `Eff (numPopped op e.oparg) (numPushed op e.oparg) (execOp e op)` for every same-frame
opcode in `SameFrameOp`. -/
def StackEffectsFull : Prop :=
  ∀ (e : Env) (op : Op), SameFrameOp op e.oparg = true →
    Eff (numPopped op e.oparg) (numPushed op e.oparg) (execOp e op)

private theorem eff_inplace_add_unicode (e : Env) :
    Eff 2 1 (BINARY_OP_INPLACE_ADD_UNICODE e) := by
  unfold BINARY_OP_INPLACE_ADD_UNICODE _BINARY_OP_INPLACE_ADD_UNICODE
  apply Eff.seq0 (eff_guardTop _ _)
  apply Eff.seq0 (eff_guardTop _ _)
  apply Eff.bind0 (eff_liftBM _); intro _
  apply Eff.bind0 (eff_liftBM _); intro _
  apply Eff.bind0 (eff_peekN 2); intro ins
  split
  · apply Eff.bind0 (eff_liftBM _); intro _
    apply Eff.bind0 (eff_liftBM _); intro _
    exact eff_stk 2 1 _
  · exact eff_fault _ 2 1

private theorem eff_load_attr_gen (e : Env) :
    Eff 1 (1 + (e.oparg &&& 1)) (_LOAD_ATTR e) :=
  eff_stk 1 (1 + (e.oparg &&& 1)) _

private theorem eff_load_super_attr (e : Env) :
    Eff 3 (1 + (e.oparg &&& 1)) (LOAD_SUPER_ATTR e) := by
  unfold LOAD_SUPER_ATTR _SPECIALIZE_LOAD_SUPER_ATTR _LOAD_SUPER_ATTR
  intro s a s' h
  exact Eff.seqAdd (eff_stk 3 1 _) (eff_pushNullConditional e) s a s' h

private theorem eff_instr_load_super_attr (e : Env) :
    Eff 3 (1 + (e.oparg &&& 1)) (INSTRUMENTED_LOAD_SUPER_ATTR e) := by
  unfold INSTRUMENTED_LOAD_SUPER_ATTR _LOAD_SUPER_ATTR
  exact Eff.seqAdd (eff_stk 3 1 _) (eff_pushNullConditional e)

private theorem eff_load_global (e : Env) :
    Eff 0 (1 + (e.oparg &&& 1)) (LOAD_GLOBAL e) := by
  unfold LOAD_GLOBAL _SPECIALIZE_LOAD_GLOBAL _LOAD_GLOBAL
  intro s a s' h
  exact Eff.seqAdd (eff_stk 0 1 _) (eff_pushNullConditional e) s a s' h

private theorem eff_load_global_mod (e : Env) :
    Eff 0 (1 + (e.oparg &&& 1)) (LOAD_GLOBAL_MODULE e) := by
  unfold LOAD_GLOBAL_MODULE _LOAD_GLOBAL_MODULE
  exact Eff.seqAdd (eff_stk 0 1 _) (eff_pushNullConditional e)

private theorem eff_load_global_builtin (e : Env) :
    Eff 0 (1 + (e.oparg &&& 1)) (LOAD_GLOBAL_BUILTIN e) := by
  unfold LOAD_GLOBAL_BUILTIN _GUARD_GLOBALS_VERSION _LOAD_GLOBAL_BUILTINS
  exact Eff.seq0 (eff_guardTop _ _) (Eff.seqAdd (eff_stk 0 1 _) (eff_pushNullConditional e))

private theorem eff_load_attr_mod (e : Env) :
    Eff 1 (1 + (e.oparg &&& 1)) (LOAD_ATTR_MODULE e) := by
  unfold LOAD_ATTR_MODULE _LOAD_ATTR_MODULE
  exact Eff.seqAdd (eff_stk 1 1 _) (eff_pushNullConditional e)

private theorem eff_pop_jump_none (e : Env) : Eff 1 0 (POP_JUMP_IF_NONE e) :=
  Eff.step (eff_stk 1 1 _) (eff_stk 1 0 _)

private theorem eff_pop_jump_not_none (e : Env) : Eff 1 0 (POP_JUMP_IF_NOT_NONE e) :=
  Eff.step (eff_stk 1 1 _) (eff_stk 1 0 _)

private theorem eff_load_attr_gen_wrap (e : Env) : Eff 1 (1 + (e.oparg &&& 1)) (LOAD_ATTR e) := by
  unfold LOAD_ATTR _SPECIALIZE_LOAD_ATTR _LOAD_ATTR
  intro s a s' h
  exact eff_stk 1 (1 + (e.oparg &&& 1)) _ s a s' h

private theorem eff_check_periodic_if (e : Env) : Eff 0 0 (_CHECK_PERIODIC_IF_NOT_YIELD_FROM e) := by
  unfold _CHECK_PERIODIC_IF_NOT_YIELD_FROM _CHECK_PERIODIC
  split
  · exact eff_liftBM _
  · exact eff_pure _

private theorem eff_resume (e : Env) : Eff 0 0 (RESUME e) := by
  unfold RESUME _LOAD_BYTECODE _MAYBE_INSTRUMENT _QUICKEN_RESUME
  intro s a s' h
  exact eff_check_periodic_if e s a s' h

private theorem eff_instr_resume (e : Env) : Eff 0 0 (INSTRUMENTED_RESUME e) := by
  unfold INSTRUMENTED_RESUME _LOAD_BYTECODE _MAYBE_INSTRUMENT _MONITOR_RESUME
  intro s a s' h
  exact Eff.seqK (eff_check_periodic_if e) (eff_pure ()) s a s' h

private theorem eff_jump_backward (e : Env) : Eff 0 0 (JUMP_BACKWARD e) := by
  unfold JUMP_BACKWARD _SPECIALIZE_JUMP_BACKWARD _CHECK_PERIODIC JUMP_BACKWARD_NO_INTERRUPT
  intro s a s' h
  exact Eff.seq0 (eff_liftBM _) (eff_liftBM _) s a s' h

private theorem eff_jump_backward_jit (e : Env) : Eff 0 0 (JUMP_BACKWARD_JIT e) := by
  unfold JUMP_BACKWARD_JIT _CHECK_PERIODIC JUMP_BACKWARD_NO_INTERRUPT _JIT
  exact Eff.bind0 (eff_liftBM _) (fun _ => Eff.bind0 (eff_liftBM _) (fun _ => eff_pure ()))

private theorem eff_jump_backward_no_jit (e : Env) : Eff 0 0 (JUMP_BACKWARD_NO_JIT e) := by
  unfold JUMP_BACKWARD_NO_JIT _CHECK_PERIODIC JUMP_BACKWARD_NO_INTERRUPT
  exact Eff.seq0 (eff_liftBM _) (eff_liftBM _)

private theorem eff_instr_jump_backward (e : Env) : Eff 0 0 (INSTRUMENTED_JUMP_BACKWARD e) := by
  unfold INSTRUMENTED_JUMP_BACKWARD _CHECK_PERIODIC _MONITOR_JUMP_BACKWARD JUMP_BACKWARD_NO_INTERRUPT
  exact Eff.seq0 (eff_liftBM _) (eff_liftBM _)

private theorem Eff.cast {α : Type} {m : M α} {p q p' q' : Nat}
    (h : Eff p q m) (hp : p = p') (hq : q = q') : Eff p' q' m := by
  subst hp; subst hq; exact h

private theorem Eff.stepSub {α β : Type} {m : M α} {k : M β} {p q r t : Nat}
    (h₁ : Eff p q m) (h₂ : Eff r t k) (hr : r ≤ q) : Eff p (t + (q - r)) (m *> k) := by
  intro st a st' h
  simp only [SeqRight.seqRight, EStateM.seqRight] at h
  split at h
  · rename_i st1 hm
    obtain ⟨h1, h2, h3⟩ := h₁ st _ st1 hm
    obtain ⟨h4, h5, h6⟩ := h₂ st1 a st' h
    refine ⟨h1, by omega, ?_⟩
    have hd : st'.stack.drop (t + (q - r)) = (st'.stack.drop t).drop (q - r) := by
      rw [List.drop_drop, Nat.add_comm]
    rw [hd, h6, List.drop_drop, show r + (q - r) = q by omega, h3]
  · cases h

private theorem eff_guardTop_n (n : Nat) (bad : List Val → BM Bool) : Eff n n (guardTop n bad) := by
  intro s a s' h
  simp only [guardTop, bind, EStateM.bind] at h
  split at h
  · rename_i ins s1 hpeek
    obtain ⟨hlen, rfl⟩ := peekN_ok hpeek
    have hs := liftB_stack h
    exact ⟨hlen, by rw [hs]; omega, by rw [hs]⟩
  · cases h

private theorem eff_to_bool_int : Eff 1 1 TO_BOOL_INT := by
  unfold TO_BOOL_INT _GUARD_TOS_INT _TO_BOOL_INT _POP_TOP_INT
  exact Eff.seq0 (eff_guardTop _ _) (Eff.stepSub (eff_stk 1 2 _) (eff_stk 1 0 _) (by decide))

private theorem eff_get_iter_self : Eff 1 2 GET_ITER_SELF := by
  unfold GET_ITER_SELF _GUARD_ITERATOR PUSH_NULL
  exact Eff.stepSub (eff_guardTop_n 1 _) (eff_stk 0 1 _) (by decide)

private theorem eff_get_iter_virtual : Eff 1 2 GET_ITER_VIRTUAL := by
  unfold GET_ITER_VIRTUAL _GUARD_ITER_VIRTUAL _PUSH_TAGGED_ZERO
  exact Eff.stepSub (eff_guardTop_n 1 _) (eff_stk 0 1 _) (by decide)

private theorem eff_to_bool_gen (e : Env) : Eff 1 1 (TO_BOOL e) := by
  unfold TO_BOOL _SPECIALIZE_TO_BOOL _TO_BOOL
  intro s a s' h; exact eff_stk 1 1 _ s a s' h

private theorem eff_binary_op_gen (e : Env) : Eff 2 1 (BINARY_OP e) := by
  unfold BINARY_OP _SPECIALIZE_BINARY_OP _BINARY_OP
  exact Eff.bind0 (eff_pure _) fun _ => eff_stkK 2 1 _

private theorem eff_binary_slice_gen (e : Env) : Eff 3 1 (BINARY_SLICE e) := by
  unfold BINARY_SLICE _SPECIALIZE_BINARY_SLICE _BINARY_SLICE
  intro s a s' h; exact eff_stk 3 1 _ s a s' h

private theorem eff_store_slice_gen (e : Env) : Eff 4 0 (STORE_SLICE e) := by
  unfold STORE_SLICE _SPECIALIZE_STORE_SLICE _STORE_SLICE
  intro s a s' h; exact eff_stk 4 0 _ s a s' h

private theorem eff_store_subscr_gen (e : Env) : Eff 3 0 (STORE_SUBSCR e) := by
  unfold STORE_SUBSCR _SPECIALIZE_STORE_SUBSCR _STORE_SUBSCR
  intro s a s' h; exact eff_stk 3 0 _ s a s' h

private theorem eff_unpack_seq_gen (e : Env) : Eff 1 e.oparg (UNPACK_SEQUENCE e) := by
  unfold UNPACK_SEQUENCE _SPECIALIZE_UNPACK_SEQUENCE _UNPACK_SEQUENCE
  intro s a s' h; exact eff_stk 1 e.oparg _ s a s' h

private theorem eff_store_attr_gen (e : Env) : Eff 2 0 (STORE_ATTR e) := by
  unfold STORE_ATTR _SPECIALIZE_STORE_ATTR _STORE_ATTR
  intro s a s' h; exact eff_stk 2 0 _ s a s' h

private theorem eff_compare_op_gen (e : Env) : Eff 2 1 (COMPARE_OP e) := by
  unfold COMPARE_OP _SPECIALIZE_COMPARE_OP _COMPARE_OP
  intro s a s' h; exact eff_stk 2 1 _ s a s' h

private theorem eff_contains_op_gen (e : Env) : Eff 2 1 (CONTAINS_OP e) := by
  unfold CONTAINS_OP _SPECIALIZE_CONTAINS_OP _CONTAINS_OP
  exact Eff.bind0 (eff_pure _) fun _ => eff_stkK 2 1 _

private theorem eff_get_iter_gen (e : Env) : Eff 1 2 (GET_ITER e) := by
  unfold GET_ITER _SPECIALIZE_GET_ITER _GET_ITER
  intro s a s' h; exact eff_stk 1 2 _ s a s' h

private theorem eff_load_attr_with_pn (e : Env) (m : M Unit) (hm : Eff 1 1 m) :
    Eff 1 (1 + (e.oparg &&& 1)) (m *> _PUSH_NULL_CONDITIONAL e) :=
  Eff.seqAdd hm (eff_pushNullConditional e)

private theorem eff_guard_seq {p q : Nat} {g m : M Unit}
    (hg : Eff 0 0 g) (hm : Eff p q m) : Eff p q (g *> m) :=
  Eff.seq0 hg hm

private theorem eff_resume_check : Eff 0 0 RESUME_CHECK := by
  unfold RESUME_CHECK _RESUME_CHECK; exact eff_liftBM _

private theorem eff_jump_fwd (e : Env) : Eff 0 0 (JUMP_FORWARD e) := by
  unfold JUMP_FORWARD; exact eff_liftBM _

private theorem eff_jump_bwd_noint (e : Env) : Eff 0 0 (JUMP_BACKWARD_NO_INTERRUPT e) := by
  unfold JUMP_BACKWARD_NO_INTERRUPT; exact eff_liftBM _

private theorem eff_instr_jump_fwd (e : Env) : Eff 0 0 (INSTRUMENTED_JUMP_FORWARD e) := by
  unfold INSTRUMENTED_JUMP_FORWARD; exact eff_jump_fwd e

theorem stackEffectsFull_proven : StackEffectsFull := by
  intro e op hop
  match op with
  | .CACHE =>
    exact eff_fault _ _ _
  | .RESERVED =>
    exact eff_fault _ _ _
  | .TRACE_RECORD =>
    exact eff_fault _ _ _
  | .ENTER_EXECUTOR =>
    exact eff_fault _ _ _
  | .INSTRUMENTED_LINE =>
    exact eff_fault _ _ _
  | .INSTRUMENTED_INSTRUCTION =>
    exact eff_fault _ _ _
  | .EXTENDED_ARG =>
    exact eff_fault _ _ _
  | .NOP =>
    exact eff_pure _
  | .NOT_TAKEN =>
    exact eff_pure _
  | .INSTRUMENTED_NOT_TAKEN =>
    exact eff_pure _
  | .RESUME =>
    exact eff_resume e
  | .RESUME_CHECK =>
    exact eff_withDeopt eff_resume_check (eff_resume e)
  | .RESUME_CHECK_JIT =>
    exact eff_withDeopt eff_resume_check (eff_resume e)
  | .INSTRUMENTED_RESUME =>
    exact eff_instr_resume e
  | .LOAD_FAST_CHECK => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_FAST => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_FAST_BORROW => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_FAST_AND_CLEAR => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_FAST_LOAD_FAST => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_FAST_BORROW_LOAD_FAST_BORROW => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_CONST => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_SMALL_INT => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .STORE_FAST => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .STORE_FAST_LOAD_FAST => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .STORE_FAST_STORE_FAST => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .POP_TOP => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .PUSH_NULL => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .END_FOR => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .POP_ITER => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .INSTRUMENTED_POP_ITER => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .END_SEND => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .INSTRUMENTED_END_SEND => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .UNARY_NEGATIVE => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .UNARY_NOT => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .UNARY_INVERT => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .TO_BOOL =>
    exact eff_to_bool_gen e
  | .TO_BOOL_BOOL =>
    exact eff_withDeopt (eff_guardTop_n 1 _) (eff_to_bool_gen e)
  | .TO_BOOL_INT =>
    exact eff_withDeopt eff_to_bool_int (eff_to_bool_gen e)
  | .TO_BOOL_LIST =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 1 1 _)) (eff_to_bool_gen e)
  | .TO_BOOL_NONE =>
    exact eff_withDeopt (eff_stk 1 1 _) (eff_to_bool_gen e)
  | .TO_BOOL_STR =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 1 1 _)) (eff_to_bool_gen e)
  | .TO_BOOL_ALWAYS_TRUE =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 1 1 _)) (eff_to_bool_gen e)
  | .BINARY_OP =>
    exact eff_binary_op_gen e
  | .BINARY_OP_MULTIPLY_INT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_ADD_INT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_SUBTRACT_INT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_MULTIPLY_FLOAT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_ADD_FLOAT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_SUBTRACT_FLOAT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_ADD_UNICODE =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_INPLACE_ADD_UNICODE =>
    exact eff_withDeopt (eff_inplace_add_unicode e) (eff_binary_op_gen e)
  | .BINARY_OP_EXTEND =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _)) (eff_binary_op_gen e)
  | .BINARY_OP_SUBSCR_LIST_INT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_SUBSCR_LIST_SLICE =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stkK 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_SUBSCR_STR_INT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_SUBSCR_USTR_INT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_binary_op_gen e)
  | .BINARY_OP_SUBSCR_TUPLE_INT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _)))) (eff_binary_op_gen e)
  | .BINARY_OP_SUBSCR_DICT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stkK 2 1 _)) (eff_binary_op_gen e)
  | .BINARY_SLICE =>
    exact eff_binary_slice_gen e
  | .STORE_SLICE =>
    exact eff_store_slice_gen e
  | .STORE_SUBSCR =>
    exact eff_store_subscr_gen e
  | .STORE_SUBSCR_LIST_INT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 3 0 _))) (eff_store_subscr_gen e)
  | .STORE_SUBSCR_DICT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 3 0 _)) (eff_store_subscr_gen e)
  | .DELETE_SUBSCR => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .CALL_INTRINSIC_1 => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .CALL_INTRINSIC_2 => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .GET_AITER => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .GET_ANEXT => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .GET_AWAITABLE => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .POP_EXCEPT => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_COMMON_CONSTANT => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_BUILD_CLASS => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .STORE_NAME => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .DELETE_NAME => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .UNPACK_SEQUENCE =>
    exact eff_unpack_seq_gen e
  | .UNPACK_SEQUENCE_TUPLE =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 1 e.oparg _)) (eff_unpack_seq_gen e)
  | .UNPACK_SEQUENCE_LIST =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 1 e.oparg _)) (eff_unpack_seq_gen e)
  | .STORE_ATTR =>
    exact eff_store_attr_gen e
  | .STORE_ATTR_INSTANCE_VALUE =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (Eff.bind0 (eff_pure ()) fun _ => eff_stk 2 0 _)) (eff_store_attr_gen e)
  | .STORE_ATTR_SLOT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 0 _)) (eff_store_attr_gen e)
  | .STORE_ATTR_WITH_HINT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 0 _)) (eff_store_attr_gen e)
  | .DELETE_ATTR => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .STORE_GLOBAL => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .DELETE_GLOBAL => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_LOCALS => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_FROM_DICT_OR_GLOBALS => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_NAME => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_GLOBAL =>
    exact eff_load_global e
  | .LOAD_GLOBAL_MODULE =>
    exact eff_withDeopt (eff_load_global_mod e) (eff_load_global e)
  | .LOAD_GLOBAL_BUILTIN =>
    exact eff_withDeopt (eff_load_global_builtin e) (eff_load_global e)
  | .DELETE_FAST => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .MAKE_CELL => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .DELETE_DEREF => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_FROM_DICT_OR_DEREF => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_DEREF => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .STORE_DEREF => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .COPY_FREE_VARS => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .BUILD_STRING => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .BUILD_INTERPOLATION => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .BUILD_TEMPLATE => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .BUILD_TUPLE => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .BUILD_LIST => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .BUILD_SET => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .BUILD_MAP => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .SETUP_ANNOTATIONS => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_ATTR_INSTANCE_VALUE =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_load_attr_with_pn e _ (eff_stk 1 1 _)))) (eff_load_attr_gen_wrap e)
  | .LOAD_ATTR_MODULE =>
    exact eff_withDeopt (eff_load_attr_mod e) (eff_load_attr_gen_wrap e)
  | .LOAD_ATTR_WITH_HINT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_load_attr_with_pn e _ (eff_stk 1 1 _))) (eff_load_attr_gen_wrap e)
  | .LOAD_ATTR_SLOT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_load_attr_with_pn e _ (eff_stk 1 1 _))) (eff_load_attr_gen_wrap e)
  | .LOAD_ATTR_CLASS =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_load_attr_with_pn e _ (eff_stk 1 1 _))) (eff_load_attr_gen_wrap e)
  | .LOAD_ATTR_CLASS_WITH_METACLASS_CHECK =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_load_attr_with_pn e _ (eff_stk 1 1 _)))) (eff_load_attr_gen_wrap e)
  | .COMPARE_OP =>
    exact eff_compare_op_gen e
  | .COMPARE_OP_FLOAT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_compare_op_gen e)
  | .COMPARE_OP_INT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_compare_op_gen e)
  | .COMPARE_OP_STR =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 2 1 _))) (eff_compare_op_gen e)
  | .IS_OP => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .CONTAINS_OP =>
    exact eff_contains_op_gen e
  | .CONTAINS_OP_SET =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stkK 2 1 _)) (eff_contains_op_gen e)
  | .CONTAINS_OP_DICT =>
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stkK 2 1 _)) (eff_contains_op_gen e)
  | .CHECK_EG_MATCH => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .CHECK_EXC_MATCH => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .IMPORT_NAME => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .IMPORT_FROM => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .JUMP_FORWARD =>
    exact eff_jump_fwd e
  | .JUMP_BACKWARD =>
    exact eff_jump_backward e
  | .JUMP_BACKWARD_NO_JIT =>
    exact eff_jump_backward_no_jit e
  | .JUMP_BACKWARD_JIT =>
    exact eff_jump_backward_jit e
  | .JUMP_BACKWARD_NO_INTERRUPT =>
    exact eff_jump_bwd_noint e
  | .INSTRUMENTED_JUMP_FORWARD =>
    exact eff_instr_jump_fwd e
  | .INSTRUMENTED_JUMP_BACKWARD =>
    exact eff_instr_jump_backward e
  | .POP_JUMP_IF_TRUE =>
    exact eff_stk 1 0 _
  | .POP_JUMP_IF_FALSE =>
    exact eff_stk 1 0 _
  | .POP_JUMP_IF_NONE =>
    exact eff_pop_jump_none e
  | .POP_JUMP_IF_NOT_NONE =>
    exact eff_pop_jump_not_none e
  | .INSTRUMENTED_POP_JUMP_IF_TRUE =>
    exact eff_stk 1 0 _
  | .INSTRUMENTED_POP_JUMP_IF_FALSE =>
    exact eff_stk 1 0 _
  | .INSTRUMENTED_POP_JUMP_IF_NONE =>
    exact eff_pop_jump_none e
  | .INSTRUMENTED_POP_JUMP_IF_NOT_NONE =>
    exact eff_pop_jump_not_none e
  | .GET_LEN => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .MATCH_CLASS => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .MATCH_MAPPING => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .MATCH_SEQUENCE => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .MATCH_KEYS => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .GET_ITER =>
    exact eff_get_iter_gen e
  | .GET_ITER_SELF =>
    exact eff_withDeopt eff_get_iter_self (eff_get_iter_gen e)
  | .GET_ITER_VIRTUAL =>
    exact eff_withDeopt eff_get_iter_virtual (eff_get_iter_gen e)
  | .LOAD_SPECIAL => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .PUSH_EXC_INFO => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .MAKE_FUNCTION => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .SET_FUNCTION_ATTRIBUTE => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .BUILD_SLICE => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .CONVERT_VALUE => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .FORMAT_SIMPLE => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .FORMAT_WITH_SPEC => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .EXIT_INIT_CHECK => first | exact eff_stk _ _ _ | exact eff_stkK _ _ _ | exact eff_stkE _ _ _ _ | exact eff_pure _ | exact eff_liftBM _
  | .LOAD_ATTR =>
    exact eff_load_attr_gen_wrap e
  | .LOAD_SUPER_ATTR =>
    exact eff_load_super_attr e
  | .INSTRUMENTED_LOAD_SUPER_ATTR =>
    exact eff_instr_load_super_attr e
  | .UNPACK_SEQUENCE_TWO_TUPLE =>
    have ha : e.oparg = 2 := by dsimp only [SameFrameOp] at hop; simpa only [beq_iff_eq] using hop
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 1 2 _)) (Eff.cast (eff_unpack_seq_gen e) rfl ha)
  | .LOAD_ATTR_METHOD_WITH_VALUES =>
    have ha : (e.oparg &&& 1) = 1 := by dsimp only [SameFrameOp] at hop; simpa only [beq_iff_eq] using hop
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (Eff.bind0 (eff_pure ()) fun _ => eff_guard_seq (eff_guardTop _ _) (eff_stk 1 2 _))) (Eff.cast (eff_load_attr_gen_wrap e) rfl (by simp only [numPushed]; omega))
  | .LOAD_ATTR_METHOD_NO_DICT =>
    have ha : (e.oparg &&& 1) = 1 := by dsimp only [SameFrameOp] at hop; simpa only [beq_iff_eq] using hop
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 1 2 _)) (Eff.cast (eff_load_attr_gen_wrap e) rfl (by simp only [numPushed]; omega))
  | .LOAD_ATTR_METHOD_LAZY_DICT =>
    have ha : (e.oparg &&& 1) = 1 := by dsimp only [SameFrameOp] at hop; simpa only [beq_iff_eq] using hop
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_guard_seq (eff_guardTop _ _) (eff_stk 1 2 _))) (Eff.cast (eff_load_attr_gen_wrap e) rfl (by simp only [numPushed]; omega))
  | .LOAD_SUPER_ATTR_METHOD =>
    have ha : (e.oparg &&& 1) = 1 := by dsimp only [SameFrameOp] at hop; simpa only [beq_iff_eq] using hop
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stkK 3 2 _)) (Eff.cast (eff_load_super_attr e) rfl (by simp only [numPushed]; omega))
  | .LOAD_ATTR_NONDESCRIPTOR_WITH_VALUES =>
    have ha : (e.oparg &&& 1) = 0 := by dsimp only [SameFrameOp] at hop; simpa only [beq_iff_eq] using hop
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (Eff.bind0 (eff_pure ()) fun _ => eff_guard_seq (eff_guardTop _ _) (eff_stk 1 1 _))) (Eff.cast (eff_load_attr_gen_wrap e) rfl (by simp only [numPushed]; omega))
  | .LOAD_ATTR_NONDESCRIPTOR_NO_DICT =>
    have ha : (e.oparg &&& 1) = 0 := by dsimp only [SameFrameOp] at hop; simpa only [beq_iff_eq] using hop
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 1 1 _)) (Eff.cast (eff_load_attr_gen_wrap e) rfl (by simp only [numPushed]; omega))
  | .LOAD_SUPER_ATTR_ATTR =>
    have ha : (e.oparg &&& 1) = 0 := by dsimp only [SameFrameOp] at hop; simpa only [beq_iff_eq] using hop
    exact eff_withDeopt (eff_guard_seq (eff_guardTop _ _) (eff_stk 3 1 _)) (Eff.cast (eff_load_super_attr e) rfl (by simp only [numPushed]; omega))
  | .LIST_APPEND =>
    have ha : 1 ≤ e.oparg := by dsimp only [SameFrameOp] at hop; simpa only [decide_eq_true_eq] using hop
    exact Eff.cast (eff_stkE _ _ _ _) (by simp only [numPopped]; omega) (by simp only [numPushed]; omega)
  | .LIST_EXTEND =>
    have ha : 1 ≤ e.oparg := by dsimp only [SameFrameOp] at hop; simpa only [decide_eq_true_eq] using hop
    exact Eff.cast (eff_stkK _ _ _) (by simp only [numPopped]; omega) (by simp only [numPushed]; omega)
  | .SET_ADD =>
    have ha : 1 ≤ e.oparg := by dsimp only [SameFrameOp] at hop; simpa only [decide_eq_true_eq] using hop
    exact Eff.cast (eff_stkE _ _ _ _) (by simp only [numPopped]; omega) (by simp only [numPushed]; omega)
  | .SET_UPDATE =>
    have ha : 1 ≤ e.oparg := by dsimp only [SameFrameOp] at hop; simpa only [decide_eq_true_eq] using hop
    exact Eff.cast (eff_stkK _ _ _) (by simp only [numPopped]; omega) (by simp only [numPushed]; omega)
  | .DICT_UPDATE =>
    have ha : 1 ≤ e.oparg := by dsimp only [SameFrameOp] at hop; simpa only [decide_eq_true_eq] using hop
    exact Eff.cast (eff_stkK _ _ _) (by simp only [numPopped]; omega) (by simp only [numPushed]; omega)
  | .DICT_MERGE =>
    have ha : 1 ≤ e.oparg := by dsimp only [SameFrameOp] at hop; simpa only [decide_eq_true_eq] using hop
    exact Eff.cast (eff_stkK _ _ _) (by simp only [numPopped]; omega) (by simp only [numPushed]; omega)
  | .MAP_ADD =>
    have ha : 1 ≤ e.oparg := by dsimp only [SameFrameOp] at hop; simpa only [decide_eq_true_eq] using hop
    exact Eff.cast (eff_stkE _ _ _ _) (by simp only [numPopped]; omega) (by simp only [numPushed]; omega)
  | .COPY =>
    have ha : 1 ≤ e.oparg := by dsimp only [SameFrameOp] at hop; simpa only [decide_eq_true_eq] using hop
    exact Eff.cast (eff_stk _ _ _) (by simp only [numPopped]; omega) (by simp only [numPushed]; omega)
  | .SWAP =>
    have ha : 2 ≤ e.oparg := by dsimp only [SameFrameOp] at hop; simpa only [decide_eq_true_eq] using hop
    exact Eff.cast (eff_stk _ _ _) (by simp only [numPopped]; omega) (by simp only [numPushed]; omega)
  | .CALL_FUNCTION_EX => cases hop
  | .CLEANUP_THROW => cases hop
  | .INTERPRETER_EXIT => cases hop
  | .RETURN_GENERATOR => cases hop
  | .RETURN_VALUE => cases hop
  | .WITH_EXCEPT_START => cases hop
  | .CALL => cases hop
  | .CALL_KW => cases hop
  | .END_ASYNC_FOR => cases hop
  | .FOR_ITER => cases hop
  | .RAISE_VARARGS => cases hop
  | .RERAISE => cases hop
  | .SEND => cases hop
  | .UNPACK_EX => cases hop
  | .YIELD_VALUE => cases hop
  | .BINARY_OP_SUBSCR_GETITEM => cases hop
  | .CALL_ALLOC_AND_ENTER_INIT => cases hop
  | .CALL_BOUND_METHOD_EXACT_ARGS => cases hop
  | .CALL_BOUND_METHOD_GENERAL => cases hop
  | .CALL_BUILTIN_CLASS => cases hop
  | .CALL_BUILTIN_FAST => cases hop
  | .CALL_BUILTIN_FAST_WITH_KEYWORDS => cases hop
  | .CALL_BUILTIN_O => cases hop
  | .CALL_EX_NON_PY_GENERAL => cases hop
  | .CALL_EX_PY => cases hop
  | .CALL_ISINSTANCE => cases hop
  | .CALL_KW_BOUND_METHOD => cases hop
  | .CALL_KW_NON_PY => cases hop
  | .CALL_KW_PY => cases hop
  | .CALL_LEN => cases hop
  | .CALL_LIST_APPEND => cases hop
  | .CALL_METHOD_DESCRIPTOR_FAST => cases hop
  | .CALL_METHOD_DESCRIPTOR_FAST_WITH_KEYWORDS => cases hop
  | .CALL_METHOD_DESCRIPTOR_NOARGS => cases hop
  | .CALL_METHOD_DESCRIPTOR_O => cases hop
  | .CALL_NON_PY_GENERAL => cases hop
  | .CALL_PY_EXACT_ARGS => cases hop
  | .CALL_PY_GENERAL => cases hop
  | .CALL_STR_1 => cases hop
  | .CALL_TUPLE_1 => cases hop
  | .CALL_TYPE_1 => cases hop
  | .FOR_ITER_GEN => cases hop
  | .FOR_ITER_LIST => cases hop
  | .FOR_ITER_RANGE => cases hop
  | .FOR_ITER_TUPLE => cases hop
  | .FOR_ITER_VIRTUAL => cases hop
  | .LOAD_ATTR_GETATTRIBUTE_OVERRIDDEN => cases hop
  | .LOAD_ATTR_PROPERTY => cases hop
  | .SEND_ASYNC_GEN => cases hop
  | .SEND_GEN => cases hop
  | .SEND_VIRTUAL => cases hop
  | .INSTRUMENTED_END_FOR => cases hop
  | .INSTRUMENTED_FOR_ITER => cases hop
  | .INSTRUMENTED_RETURN_VALUE => cases hop
  | .INSTRUMENTED_YIELD_VALUE => cases hop
  | .INSTRUMENTED_END_ASYNC_FOR => cases hop
  | .INSTRUMENTED_CALL => cases hop
  | .INSTRUMENTED_CALL_KW => cases hop
  | .INSTRUMENTED_CALL_FUNCTION_EX => cases hop

end PyLean.Bytecode
