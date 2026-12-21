import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave16c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/typeobject.c:10270-10281` (`hackcheck`). -/
def c_Objects_typeobject_c_hackcheck_L10270_fn : CFunc :=
  { name := "hackcheck"
    pyFile := "Objects/typeobject.c"
    lineStart := 10270
    lineEnd := 10281
    params := ["self", "func", "what"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_Check" [(.var "self")])) (.ret (.int 1)) .nop) (.seq (.callAssign "res" "hackcheck_unlocked" [(.var "self"), (.var "func"), (.var "what")]) (.ret (.var "res")))) }

def c_Objects_typeobject_c_hackcheck_L10270_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_func : CVal) (a_what : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_Check" [a_self] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_hackcheck_L10270_fn [a_self, a_func, a_what] h = (CVal.int 1))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_Check" [a_self] h).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_hackcheck_L10270_fn [a_self, a_func, a_what] h = (defaultCEnv "hackcheck_unlocked" [a_self, a_func, a_what] (defaultCEnv "PyType_Check" [a_self] h).2).1))

theorem c_Objects_typeobject_c_hackcheck_L10270_thm : c_Objects_typeobject_c_hackcheck_L10270_spec := by unfold c_Objects_typeobject_c_hackcheck_L10270_spec c_Objects_typeobject_c_hackcheck_L10270_fn; c_wp

/-- Mirror of `Objects/typeobject.c:10319-10330` (`wrap_hashfunc`). -/
def c_Objects_typeobject_c_wrap_hashfunc_L10319_fn : CFunc :=
  { name := "wrap_hashfunc"
    pyFile := "Objects/typeobject.c"
    lineStart := 10319
    lineEnd := 10330
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 0)])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "self")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromSsize_t" [(.var "res")])))))) }

def c_Objects_typeobject_c_wrap_hashfunc_L10319_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_hashfunc_L10319_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_hashfunc_L10319_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1 (evalUnOp .neg (CVal.int 1))) (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_hashfunc_L10319_fn [a_self, a_args, a_wrapped] h = (defaultCEnv "PyLong_FromSsize_t" [(defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).2).1))

theorem c_Objects_typeobject_c_wrap_hashfunc_L10319_thm : c_Objects_typeobject_c_wrap_hashfunc_L10319_spec := by unfold c_Objects_typeobject_c_wrap_hashfunc_L10319_spec c_Objects_typeobject_c_wrap_hashfunc_L10319_fn; c_wp

/-- Mirror of `Objects/typeobject.c:10333-10338` (`wrap_call`). -/
def c_Objects_typeobject_c_wrap_call_L10333_fn : CFunc :=
  { name := "wrap_call"
    pyFile := "Objects/typeobject.c"
    lineStart := 10333
    lineEnd := 10338
    params := ["self", "args", "wrapped", "kwds"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.ret (.call "indirect_call" [(.var "self"), (.var "args"), (.var "kwds")]))) }

def c_Objects_typeobject_c_wrap_call_L10333_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal) (a_kwds : CVal),
    callCFuncRet c_Objects_typeobject_c_wrap_call_L10333_fn [a_self, a_args, a_wrapped, a_kwds] h = (defaultCEnv "indirect_call" [a_self, a_args, a_kwds] h).1

theorem c_Objects_typeobject_c_wrap_call_L10333_thm : c_Objects_typeobject_c_wrap_call_L10333_spec := by unfold c_Objects_typeobject_c_wrap_call_L10333_spec c_Objects_typeobject_c_wrap_call_L10333_fn; c_wp

/-- Mirror of `Objects/typeobject.c:10341-10350` (`wrap_del`). -/
def c_Objects_typeobject_c_wrap_del_L10341_fn : CFunc :=
  { name := "wrap_del"
    pyFile := "Objects/typeobject.c"
    lineStart := 10341
    lineEnd := 10350
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 0)])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "indirect_call" [(.var "self")])) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Objects_typeobject_c_wrap_del_L10341_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_del_L10341_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_del_L10341_fn [a_self, a_args, a_wrapped] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Objects_typeobject_c_wrap_del_L10341_thm : c_Objects_typeobject_c_wrap_del_L10341_spec := by unfold c_Objects_typeobject_c_wrap_del_L10341_spec c_Objects_typeobject_c_wrap_del_L10341_fn; c_wp

/-- Mirror of `Objects/typeobject.c:10380-10391` (`wrap_next`). -/
def c_Objects_typeobject_c_wrap_next_L10380_fn : CFunc :=
  { name := "wrap_next"
    pyFile := "Objects/typeobject.c"
    lineStart := 10380
    lineEnd := 10391
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "check_num_args" [(.var "args"), (.int 0)])) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "indirect_call" [(.var "self")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "res") (.int 0)) (.unop .not (.call "PyErr_Occurred" []))) (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_StopIteration")])) .nop) (.ret (.var "res")))))) }

def c_Objects_typeobject_c_wrap_next_L10380_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_next_L10380_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1 (CVal.int 0)) (evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).1))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_wrap_next_L10380_fn [a_self, a_args, a_wrapped] h).exc.isSome = true ∧ callCFuncRet c_Objects_typeobject_c_wrap_next_L10380_fn [a_self, a_args, a_wrapped] h = (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).1)).truthy = false → ((evalBinOp .and (evalBinOp .eq (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1 (CVal.int 0)) (evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).2).1))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_next_L10380_fn [a_self, a_args, a_wrapped] h = (defaultCEnv "indirect_call" [a_self] (defaultCEnv "check_num_args" [a_args, (CVal.int 0)] h).2).1))

theorem c_Objects_typeobject_c_wrap_next_L10380_thm : c_Objects_typeobject_c_wrap_next_L10380_spec := by unfold c_Objects_typeobject_c_wrap_next_L10380_spec c_Objects_typeobject_c_wrap_next_L10380_fn; c_wp

/-- Mirror of `Objects/typeobject.c:10415-10427` (`wrap_descr_set`). -/
def c_Objects_typeobject_c_wrap_descr_set_L10415_fn : CFunc :=
  { name := "wrap_descr_set"
    pyFile := "Objects/typeobject.c"
    lineStart := 10415
    lineEnd := 10427
    params := ["self", "args", "wrapped"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "__set__"), (.int 2), (.int 2), (.unop .addr (.var "obj")), (.unop .addr (.var "value"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "ret" "indirect_call" [(.var "self"), (.var "obj"), (.var "value")]) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Objects_typeobject_c_wrap_descr_set_L10415_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__set__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_descr_set_L10415_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__set__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "indirect_call" [a_self, CVal.null, CVal.null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__set__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_descr_set_L10415_fn [a_self, a_args, a_wrapped] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__set__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "indirect_call" [a_self, CVal.null, CVal.null] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__set__"), (CVal.int 2), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_descr_set_L10415_fn [a_self, a_args, a_wrapped] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Objects_typeobject_c_wrap_descr_set_L10415_thm : c_Objects_typeobject_c_wrap_descr_set_L10415_spec := by unfold c_Objects_typeobject_c_wrap_descr_set_L10415_spec c_Objects_typeobject_c_wrap_descr_set_L10415_fn; c_wp

/-- Mirror of `Objects/typeobject.c:10503-10510` (`wrap_init`). -/
def c_Objects_typeobject_c_wrap_init_L10503_fn : CFunc :=
  { name := "wrap_init"
    pyFile := "Objects/typeobject.c"
    lineStart := 10503
    lineEnd := 10510
    params := ["self", "args", "wrapped", "kwds"]
    body := (.seq (.assignLocal "func" (.var "wrapped")) (.seq (.ifElse (.binop .lt (.call "func" [(.var "self"), (.var "args"), (.var "kwds")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Objects_typeobject_c_wrap_init_L10503_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_wrapped : CVal) (a_kwds : CVal),
    (((evalBinOp .lt (defaultCEnv "func" [a_self, a_args, a_kwds] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_wrap_init_L10503_fn [a_self, a_args, a_wrapped, a_kwds] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "func" [a_self, a_args, a_kwds] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_wrap_init_L10503_fn [a_self, a_args, a_wrapped, a_kwds] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Objects_typeobject_c_wrap_init_L10503_thm : c_Objects_typeobject_c_wrap_init_L10503_spec := by unfold c_Objects_typeobject_c_wrap_init_L10503_spec c_Objects_typeobject_c_wrap_init_L10503_fn; c_wp

/-- Mirror of `Objects/typeobject.c:11172-11182` (`slot_tp_richcompare`). -/
def c_Objects_typeobject_c_slot_tp_richcompare_L11172_fn : CFunc :=
  { name := "slot_tp_richcompare"
    pyFile := "Objects/typeobject.c"
    lineStart := 11172
    lineEnd := 11182
    params := ["self", "other", "op"]
    body := (.seq (.callAssign "res" "_PyObject_MaybeCallSpecialOneArg" [(.var "self"), (.index (.var "name_op") (.var "op")), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.ret (.unop .addr (.var "_Py_NotImplementedStruct")))) .nop) (.ret (.var "res")))) }

def c_Objects_typeobject_c_slot_tp_richcompare_L11172_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal) (i_op : Int),
    (((evalBinOp .eq (defaultCEnv "_PyObject_MaybeCallSpecialOneArg" [a_self, (match CVal.null, (CVal.int i_op) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [CVal.null, (CVal.int i_op)], h)).1, a_other] h).1 (CVal.int 0))).truthy = true → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyObject_MaybeCallSpecialOneArg" [a_self, (match CVal.null, (CVal.int i_op) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [CVal.null, (CVal.int i_op)], h)).1, a_other] h).2).1).truthy = true → (callCFuncRet c_Objects_typeobject_c_slot_tp_richcompare_L11172_fn [a_self, a_other, (CVal.int i_op)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_MaybeCallSpecialOneArg" [a_self, (match CVal.null, (CVal.int i_op) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [CVal.null, (CVal.int i_op)], h)).1, a_other] h).1 (CVal.int 0))).truthy = true → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_PyObject_MaybeCallSpecialOneArg" [a_self, (match CVal.null, (CVal.int i_op) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [CVal.null, (CVal.int i_op)], h)).1, a_other] h).2).1).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_tp_richcompare_L11172_fn [a_self, a_other, (CVal.int i_op)] h = (evalUnOp .addr CVal.null))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_MaybeCallSpecialOneArg" [a_self, (match CVal.null, (CVal.int i_op) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [CVal.null, (CVal.int i_op)], h)).1, a_other] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_slot_tp_richcompare_L11172_fn [a_self, a_other, (CVal.int i_op)] h = (defaultCEnv "_PyObject_MaybeCallSpecialOneArg" [a_self, (match CVal.null, (CVal.int i_op) with | CVal.ptr o, CVal.int i => (h.arr o i, h) | _, _ => (CVal.opaque "index" [CVal.null, (CVal.int i_op)], h)).1, a_other] h).1))

theorem c_Objects_typeobject_c_slot_tp_richcompare_L11172_thm : c_Objects_typeobject_c_slot_tp_richcompare_L11172_spec := by unfold c_Objects_typeobject_c_slot_tp_richcompare_L11172_spec c_Objects_typeobject_c_slot_tp_richcompare_L11172_fn; c_wp

/-- Mirror of `Objects/typeobject.c:11225-11228` (`_PyType_HasSlotTpIternext`). -/
def c_Objects_typeobject_c__PyType_HasSlotTpIternext_L11225_fn : CFunc :=
  { name := "_PyType_HasSlotTpIternext"
    pyFile := "Objects/typeobject.c"
    lineStart := 11225
    lineEnd := 11228
    params := ["type"]
    body := (.ret (.binop .eq (.field (.var "type") "tp_iternext") (.var "slot_tp_iternext"))) }

def c_Objects_typeobject_c__PyType_HasSlotTpIternext_L11225_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    callCFuncRet c_Objects_typeobject_c__PyType_HasSlotTpIternext_L11225_fn [(CVal.ptr o_type)] h = (evalBinOp .eq (h.fields o_type "tp_iternext") CVal.null)

theorem c_Objects_typeobject_c__PyType_HasSlotTpIternext_L11225_thm : c_Objects_typeobject_c__PyType_HasSlotTpIternext_L11225_spec := by unfold c_Objects_typeobject_c__PyType_HasSlotTpIternext_L11225_spec c_Objects_typeobject_c__PyType_HasSlotTpIternext_L11225_fn; c_wp

/-- Mirror of `Objects/typeobject.c:11502-11513` (`releasebuffer_maybe_call_super`). -/
def c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_fn : CFunc :=
  { name := "releasebuffer_maybe_call_super"
    pyFile := "Objects/typeobject.c"
    lineStart := 11502
    lineEnd := 11513
    params := ["self", "buffer"]
    body := (.seq (.callAssign "base_releasebuffer" "releasebuffer_maybe_call_super_unlocked" [(.var "self"), (.var "buffer")]) (.ifElse (.binop .ne (.var "base_releasebuffer") (.int 0)) (.exprStmt (.call "base_releasebuffer" [(.var "self"), (.var "buffer")])) .nop)) }

def c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_buffer : CVal),
    (((evalBinOp .ne (defaultCEnv "releasebuffer_maybe_call_super_unlocked" [a_self, a_buffer] h).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_fn [a_self, a_buffer] h).fields = ((defaultCEnv "base_releasebuffer" [a_self, a_buffer] (defaultCEnv "releasebuffer_maybe_call_super_unlocked" [a_self, a_buffer] h).2).2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_fn [a_self, a_buffer] h).exc = ((defaultCEnv "base_releasebuffer" [a_self, a_buffer] (defaultCEnv "releasebuffer_maybe_call_super_unlocked" [a_self, a_buffer] h).2).2).exc)) ∧
    (((evalBinOp .ne (defaultCEnv "releasebuffer_maybe_call_super_unlocked" [a_self, a_buffer] h).1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_fn [a_self, a_buffer] h).fields = ((defaultCEnv "releasebuffer_maybe_call_super_unlocked" [a_self, a_buffer] h).2).fields ∧ (callCFuncHeap c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_fn [a_self, a_buffer] h).exc = ((defaultCEnv "releasebuffer_maybe_call_super_unlocked" [a_self, a_buffer] h).2).exc))

theorem c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_thm : c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_spec := by unfold c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_spec c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_fn; c_wp

/-- Mirror of `Objects/typeobject.c:11586-11590` (`slot_bf_releasebuffer`). -/
def c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_fn : CFunc :=
  { name := "slot_bf_releasebuffer"
    pyFile := "Objects/typeobject.c"
    lineStart := 11586
    lineEnd := 11590
    params := ["self", "buffer"]
    body := (.seq (.exprStmt (.call "releasebuffer_call_python" [(.var "self"), (.var "buffer")])) (.exprStmt (.call "releasebuffer_maybe_call_super" [(.var "self"), (.var "buffer")]))) }

def c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_buffer : CVal),
    (callCFuncHeap c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_fn [a_self, a_buffer] h).fields = ((defaultCEnv "releasebuffer_maybe_call_super" [a_self, a_buffer] (defaultCEnv "releasebuffer_call_python" [a_self, a_buffer] h).2).2).fields ∧
    (callCFuncHeap c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_fn [a_self, a_buffer] h).exc = ((defaultCEnv "releasebuffer_maybe_call_super" [a_self, a_buffer] (defaultCEnv "releasebuffer_call_python" [a_self, a_buffer] h).2).2).exc

theorem c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_thm : c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_spec := by unfold c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_spec c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_fn; c_wp

/-- Mirror of `Objects/typeobject.c:12458-12465` (`update_subclasses`). -/
def c_Objects_typeobject_c_update_subclasses_L12458_fn : CFunc :=
  { name := "update_subclasses"
    pyFile := "Objects/typeobject.c"
    lineStart := 12458
    lineEnd := 12465
    params := ["type", "attr_name", "callback", "data"]
    body := (.seq (.ifElse (.binop .lt (.call "callback" [(.var "type"), (.var "data")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "recurse_down_subclasses" [(.var "type"), (.var "attr_name"), (.var "callback"), (.var "data")]))) }

def c_Objects_typeobject_c_update_subclasses_L12458_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_attr_name : CVal) (a_callback : CVal) (a_data : CVal),
    (((evalBinOp .lt (defaultCEnv "callback" [a_type, a_data] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_update_subclasses_L12458_fn [a_type, a_attr_name, a_callback, a_data] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "callback" [a_type, a_data] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_update_subclasses_L12458_fn [a_type, a_attr_name, a_callback, a_data] h = (defaultCEnv "recurse_down_subclasses" [a_type, a_attr_name, a_callback, a_data] (defaultCEnv "callback" [a_type, a_data] h).2).1))

theorem c_Objects_typeobject_c_update_subclasses_L12458_thm : c_Objects_typeobject_c_update_subclasses_L12458_spec := by unfold c_Objects_typeobject_c_update_subclasses_L12458_spec c_Objects_typeobject_c_update_subclasses_L12458_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6603-6607` (`_Py_type_getattro`). -/
def c_Objects_typeobject_c__Py_type_getattro_L6603_fn : CFunc :=
  { name := "_Py_type_getattro"
    pyFile := "Objects/typeobject.c"
    lineStart := 6603
    lineEnd := 6607
    params := ["tp", "name"]
    body := (.seq (.assignLocal "type" (.var "tp")) (.ret (.call "_Py_type_getattro_impl" [(.var "type"), (.var "name"), (.int 0)]))) }

def c_Objects_typeobject_c__Py_type_getattro_L6603_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_name : CVal),
    callCFuncRet c_Objects_typeobject_c__Py_type_getattro_L6603_fn [a_tp, a_name] h = (defaultCEnv "_Py_type_getattro_impl" [a_tp, a_name, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c__Py_type_getattro_L6603_thm : c_Objects_typeobject_c__Py_type_getattro_L6603_spec := by unfold c_Objects_typeobject_c__Py_type_getattro_L6603_spec c_Objects_typeobject_c__Py_type_getattro_L6603_fn; c_wp

/-- Mirror of `Objects/typeobject.c:6775-6801` (`update_slot_after_setattr`). -/
def c_Objects_typeobject_c_update_slot_after_setattr_L6775_fn : CFunc :=
  { name := "update_slot_after_setattr"
    pyFile := "Objects/typeobject.c"
    lineStart := 6775
    lineEnd := 6801
    params := ["type", "name"]
    body := (.seq (.exprStmt (.call "update_slot" [(.var "type"), (.var "name"), (.int 0)])) (.ret (.int 0))) }

def c_Objects_typeobject_c_update_slot_after_setattr_L6775_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_name : CVal),
    callCFuncRet c_Objects_typeobject_c_update_slot_after_setattr_L6775_fn [a_type, a_name] h = (CVal.int 0)

theorem c_Objects_typeobject_c_update_slot_after_setattr_L6775_thm : c_Objects_typeobject_c_update_slot_after_setattr_L6775_spec := by unfold c_Objects_typeobject_c_update_slot_after_setattr_L6775_spec c_Objects_typeobject_c_update_slot_after_setattr_L6775_fn; c_wp

/-- Mirror of `Objects/typeobject.c:7111-7115` (`type___subclasses___impl`). -/
def c_Objects_typeobject_c_type___subclasses___impl_L7111_fn : CFunc :=
  { name := "type___subclasses___impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 7111
    lineEnd := 7115
    params := ["self"]
    body := (.ret (.call "_PyType_GetSubclasses" [(.var "self")])) }

def c_Objects_typeobject_c_type___subclasses___impl_L7111_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_typeobject_c_type___subclasses___impl_L7111_fn [a_self] h = (defaultCEnv "_PyType_GetSubclasses" [a_self] h).1

theorem c_Objects_typeobject_c_type___subclasses___impl_L7111_thm : c_Objects_typeobject_c_type___subclasses___impl_L7111_spec := by unfold c_Objects_typeobject_c_type___subclasses___impl_L7111_spec c_Objects_typeobject_c_type___subclasses___impl_L7111_fn; c_wp

/-- Mirror of `Objects/typeobject.c:7118-7122` (`type_prepare`). -/
def c_Objects_typeobject_c_type_prepare_L7118_fn : CFunc :=
  { name := "type_prepare"
    pyFile := "Objects/typeobject.c"
    lineStart := 7118
    lineEnd := 7122
    params := ["self", "args", "nargs", "kwnames"]
    body := (.ret (.call "PyDict_New" [])) }

def c_Objects_typeobject_c_type_prepare_L7118_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_nargs : CVal) (a_kwnames : CVal),
    callCFuncRet c_Objects_typeobject_c_type_prepare_L7118_fn [a_self, a_args, a_nargs, a_kwnames] h = (defaultCEnv "PyDict_New" [] h).1

theorem c_Objects_typeobject_c_type_prepare_L7118_thm : c_Objects_typeobject_c_type_prepare_L7118_spec := by unfold c_Objects_typeobject_c_type_prepare_L7118_spec c_Objects_typeobject_c_type_prepare_L7118_fn; c_wp

/-- Mirror of `Objects/typeobject.c:7197-7208` (`type___dir___impl`). -/
def c_Objects_typeobject_c_type___dir___impl_L7197_fn : CFunc :=
  { name := "type___dir___impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 7197
    lineEnd := 7208
    params := ["self"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "dict" "PyDict_New" []) (.seq (.ifElse (.binop .and (.binop .ne (.var "dict") (.int 0)) (.binop .eq (.call "merge_class_dict" [(.var "dict"), (.var "self")]) (.int 0))) (.callAssign "result" "PyDict_Keys" [(.var "dict")]) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "dict")])) (.ret (.var "result")))))) }

def c_Objects_typeobject_c_type___dir___impl_L7197_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .and (evalBinOp .ne (defaultCEnv "PyDict_New" [] h).1 (CVal.int 0)) (evalBinOp .eq (defaultCEnv "merge_class_dict" [(defaultCEnv "PyDict_New" [] h).1, a_self] (defaultCEnv "PyDict_New" [] h).2).1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_typeobject_c_type___dir___impl_L7197_fn [a_self] h = (defaultCEnv "PyDict_Keys" [(defaultCEnv "PyDict_New" [] h).1] (defaultCEnv "merge_class_dict" [(defaultCEnv "PyDict_New" [] h).1, a_self] (defaultCEnv "PyDict_New" [] h).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .ne (defaultCEnv "PyDict_New" [] h).1 (CVal.int 0)) (evalBinOp .eq (defaultCEnv "merge_class_dict" [(defaultCEnv "PyDict_New" [] h).1, a_self] (defaultCEnv "PyDict_New" [] h).2).1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type___dir___impl_L7197_fn [a_self] h = (CVal.int 0)))

theorem c_Objects_typeobject_c_type___dir___impl_L7197_thm : c_Objects_typeobject_c_type___dir___impl_L7197_spec := by unfold c_Objects_typeobject_c_type___dir___impl_L7197_spec c_Objects_typeobject_c_type___dir___impl_L7197_fn; c_wp

/-- Mirror of `Objects/typeobject.c:7217-7231` (`type___sizeof___impl`). -/
def c_Objects_typeobject_c_type___sizeof___impl_L7217_fn : CFunc :=
  { name := "type___sizeof___impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 7217
    lineEnd := 7231
    params := ["self"]
    body := (.seq (.ifElse (.binop .band (.field (.var "self") "tp_flags") (.binop .shl (.int 1) (.int 9))) (.seq (.assignLocal "et" (.var "self")) (.seq (.assignLocal "size" (.opaque "sizeof_PyHeapTypeObject" [])) (.ifElse (.field (.var "et") "ht_cached_keys") (.assignLocal "size" (.binop .add (.var "size") (.call "_PyDict_KeysSize" [(.field (.var "et") "ht_cached_keys")]))) .nop))) (.assignLocal "size" (.opaque "sizeof_PyTypeObject" []))) (.ret (.call "PyLong_FromSize_t" [(.var "size")]))) }

def c_Objects_typeobject_c_type___sizeof___impl_L7217_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .band (h.fields o_self "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = true → ((h.fields o_self "ht_cached_keys")).truthy = true → (callCFuncRet c_Objects_typeobject_c_type___sizeof___impl_L7217_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyLong_FromSize_t" [(evalBinOp .add (CVal.opaque "sizeof_PyHeapTypeObject" []) (defaultCEnv "_PyDict_KeysSize" [(h.fields o_self "ht_cached_keys")] h).1)] (defaultCEnv "_PyDict_KeysSize" [(h.fields o_self "ht_cached_keys")] h).2).1)) ∧
    (((evalBinOp .band (h.fields o_self "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = true → ((h.fields o_self "ht_cached_keys")).truthy = false → (callCFuncRet c_Objects_typeobject_c_type___sizeof___impl_L7217_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyLong_FromSize_t" [(CVal.opaque "sizeof_PyHeapTypeObject" [])] h).1)) ∧
    (((evalBinOp .band (h.fields o_self "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 9)))).truthy = false → (callCFuncRet c_Objects_typeobject_c_type___sizeof___impl_L7217_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyLong_FromSize_t" [(CVal.opaque "sizeof_PyTypeObject" [])] h).1))

theorem c_Objects_typeobject_c_type___sizeof___impl_L7217_thm : c_Objects_typeobject_c_type___sizeof___impl_L7217_spec := by unfold c_Objects_typeobject_c_type___sizeof___impl_L7217_spec c_Objects_typeobject_c_type___sizeof___impl_L7217_fn; c_wp

/-- Mirror of `Objects/typeobject.c:7566-7574` (`object_str`). -/
def c_Objects_typeobject_c_object_str_L7566_fn : CFunc :=
  { name := "object_str"
    pyFile := "Objects/typeobject.c"
    lineStart := 7566
    lineEnd := 7574
    params := ["self"]
    body := (.seq (.assignLocal "f" (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_repr")) (.seq (.ifElse (.binop .eq (.var "f") (.int 0)) (.assignLocal "f" (.var "object_repr")) .nop) (.ret (.call "f" [(.var "self")])))) }

def c_Objects_typeobject_c_object_str_L7566_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((evalBinOp .eq (match (defaultCEnv "_Py_TYPE_impl" [a_self] h).1 with | CVal.ptr o => ((defaultCEnv "_Py_TYPE_impl" [a_self] h).2.fields o "tp_repr", (defaultCEnv "_Py_TYPE_impl" [a_self] h).2) | _ => (CVal.opaque (toString "field:" ++ toString "tp_repr") [(defaultCEnv "_Py_TYPE_impl" [a_self] h).1], (defaultCEnv "_Py_TYPE_impl" [a_self] h).2)).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_typeobject_c_object_str_L7566_fn [a_self] h = (defaultCEnv "f" [a_self] (defaultCEnv "_Py_TYPE_impl" [a_self] h).2).1)) ∧
    (((evalBinOp .eq (match (defaultCEnv "_Py_TYPE_impl" [a_self] h).1 with | CVal.ptr o => ((defaultCEnv "_Py_TYPE_impl" [a_self] h).2.fields o "tp_repr", (defaultCEnv "_Py_TYPE_impl" [a_self] h).2) | _ => (CVal.opaque (toString "field:" ++ toString "tp_repr") [(defaultCEnv "_Py_TYPE_impl" [a_self] h).1], (defaultCEnv "_Py_TYPE_impl" [a_self] h).2)).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_typeobject_c_object_str_L7566_fn [a_self] h = (defaultCEnv "f" [a_self] (defaultCEnv "_Py_TYPE_impl" [a_self] h).2).1))

theorem c_Objects_typeobject_c_object_str_L7566_thm : c_Objects_typeobject_c_object_str_L7566_spec := by unfold c_Objects_typeobject_c_object_str_L7566_spec c_Objects_typeobject_c_object_str_L7566_fn; c_wp

/-- Mirror of `Objects/typeobject.c:7627-7630` (`object_get_class`). -/
def c_Objects_typeobject_c_object_get_class_L7627_fn : CFunc :=
  { name := "object_get_class"
    pyFile := "Objects/typeobject.c"
    lineStart := 7627
    lineEnd := 7630
    params := ["self", "closure"]
    body := (.ret (.call "_Py_NewRef" [(.call "_Py_TYPE_impl" [(.var "self")])])) }

def c_Objects_typeobject_c_object_get_class_L7627_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_closure : CVal),
    callCFuncRet c_Objects_typeobject_c_object_get_class_L7627_fn [a_self, a_closure] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "_Py_TYPE_impl" [a_self] h).1] (defaultCEnv "_Py_TYPE_impl" [a_self] h).2).1

theorem c_Objects_typeobject_c_object_get_class_L7627_thm : c_Objects_typeobject_c_object_get_class_L7627_spec := by unfold c_Objects_typeobject_c_object_get_class_L7627_spec c_Objects_typeobject_c_object_get_class_L7627_fn; c_wp

/-- Mirror of `Objects/typeobject.c:7673-7681` (`compatible_flags`). -/
def c_Objects_typeobject_c_compatible_flags_L7673_fn : CFunc :=
  { name := "compatible_flags"
    pyFile := "Objects/typeobject.c"
    lineStart := 7673
    lineEnd := 7681
    params := ["setclass", "origto", "newto", "flags"]
    body := (.ret (.ite (.var "setclass") (.binop .eq (.binop .band (.field (.var "origto") "tp_flags") (.var "flags")) (.binop .band (.field (.var "newto") "tp_flags") (.var "flags"))) (.unop .not (.binop .band (.unop .bnot (.binop .band (.field (.var "origto") "tp_flags") (.var "flags"))) (.binop .band (.field (.var "newto") "tp_flags") (.var "flags")))))) }

def c_Objects_typeobject_c_compatible_flags_L7673_spec : Prop :=
  ∀ (h : CHeap) (a_setclass : CVal) (o_origto : Nat) (o_newto : Nat) (a_flags : CVal),
    callCFuncRet c_Objects_typeobject_c_compatible_flags_L7673_fn [a_setclass, (CVal.ptr o_origto), (CVal.ptr o_newto), a_flags] h = (if (a_setclass).truthy then ((evalBinOp .eq (evalBinOp .band (h.fields o_origto "tp_flags") a_flags) (evalBinOp .band (h.fields o_newto "tp_flags") a_flags)), h) else ((evalUnOp .not (evalBinOp .band (evalUnOp .bnot (evalBinOp .band (h.fields o_origto "tp_flags") a_flags)) (evalBinOp .band (h.fields o_newto "tp_flags") a_flags))), h)).1

theorem c_Objects_typeobject_c_compatible_flags_L7673_thm : c_Objects_typeobject_c_compatible_flags_L7673_spec := by unfold c_Objects_typeobject_c_compatible_flags_L7673_spec c_Objects_typeobject_c_compatible_flags_L7673_fn; c_wp

/-- Mirror of `Objects/typeobject.c:8127-8130` (`_PyObject_GetState`). -/
def c_Objects_typeobject_c__PyObject_GetState_L8127_fn : CFunc :=
  { name := "_PyObject_GetState"
    pyFile := "Objects/typeobject.c"
    lineStart := 8127
    lineEnd := 8130
    params := ["obj"]
    body := (.ret (.call "object_getstate" [(.var "obj"), (.int 0)])) }

def c_Objects_typeobject_c__PyObject_GetState_L8127_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    callCFuncRet c_Objects_typeobject_c__PyObject_GetState_L8127_fn [a_obj] h = (defaultCEnv "object_getstate" [a_obj, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c__PyObject_GetState_L8127_thm : c_Objects_typeobject_c__PyObject_GetState_L8127_spec := by unfold c_Objects_typeobject_c__PyObject_GetState_L8127_spec c_Objects_typeobject_c__PyObject_GetState_L8127_fn; c_wp

/-- Mirror of `Objects/typeobject.c:8139-8143` (`object___getstate___impl`). -/
def c_Objects_typeobject_c_object___getstate___impl_L8139_fn : CFunc :=
  { name := "object___getstate___impl"
    pyFile := "Objects/typeobject.c"
    lineStart := 8139
    lineEnd := 8143
    params := ["self"]
    body := (.ret (.call "object_getstate_default" [(.var "self"), (.int 0)])) }

def c_Objects_typeobject_c_object___getstate___impl_L8139_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_typeobject_c_object___getstate___impl_L8139_fn [a_self] h = (defaultCEnv "object_getstate_default" [a_self, (CVal.int 0)] h).1

theorem c_Objects_typeobject_c_object___getstate___impl_L8139_thm : c_Objects_typeobject_c_object___getstate___impl_L8139_spec := by unfold c_Objects_typeobject_c_object___getstate___impl_L8139_spec c_Objects_typeobject_c_object___getstate___impl_L8139_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:211-214` (`get_interned_dict`). -/
def c_Objects_unicodeobject_c_get_interned_dict_L211_fn : CFunc :=
  { name := "get_interned_dict"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 211
    lineEnd := 214
    params := ["interp"]
    body := (.ret (.field (.field (.var "interp") "cached_objects") "interned_strings")) }

def c_Objects_unicodeobject_c_get_interned_dict_L211_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    callCFuncRet c_Objects_unicodeobject_c_get_interned_dict_L211_fn [(CVal.ptr o_interp)] h = (match (h.fields o_interp "cached_objects") with | CVal.ptr o => (h.fields o "interned_strings", h) | _ => (CVal.opaque (toString "field:" ++ toString "interned_strings") [(h.fields o_interp "cached_objects")], h)).1

theorem c_Objects_unicodeobject_c_get_interned_dict_L211_thm : c_Objects_unicodeobject_c_get_interned_dict_L211_spec := by unfold c_Objects_unicodeobject_c_get_interned_dict_L211_spec c_Objects_unicodeobject_c_get_interned_dict_L211_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:254-257` (`hashtable_unicode_hash`). -/
def c_Objects_unicodeobject_c_hashtable_unicode_hash_L254_fn : CFunc :=
  { name := "hashtable_unicode_hash"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 254
    lineEnd := 257
    params := ["key"]
    body := (.ret (.call "unicode_hash" [(.var "key")])) }

def c_Objects_unicodeobject_c_hashtable_unicode_hash_L254_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    callCFuncRet c_Objects_unicodeobject_c_hashtable_unicode_hash_L254_fn [a_key] h = (defaultCEnv "unicode_hash" [a_key] h).1

theorem c_Objects_unicodeobject_c_hashtable_unicode_hash_L254_thm : c_Objects_unicodeobject_c_hashtable_unicode_hash_L254_spec := by unfold c_Objects_unicodeobject_c_hashtable_unicode_hash_L254_spec c_Objects_unicodeobject_c_hashtable_unicode_hash_L254_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:260-270` (`hashtable_unicode_compare`). -/
def c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_fn : CFunc :=
  { name := "hashtable_unicode_compare"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 260
    lineEnd := 270
    params := ["key1", "key2"]
    body := (.seq (.assignLocal "obj1" (.var "key1")) (.seq (.assignLocal "obj2" (.var "key2")) (.ifElse (.binop .and (.binop .ne (.var "obj1") (.int 0)) (.binop .ne (.var "obj2") (.int 0))) (.ret (.call "unicode_eq" [(.var "obj1"), (.var "obj2")])) (.ret (.binop .eq (.var "obj1") (.var "obj2")))))) }

def c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_spec : Prop :=
  ∀ (h : CHeap) (a_key1 : CVal) (a_key2 : CVal),
    (((evalBinOp .and (evalBinOp .ne a_key1 (CVal.int 0)) (evalBinOp .ne a_key2 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_fn [a_key1, a_key2] h = (defaultCEnv "unicode_eq" [a_key1, a_key2] h).1)) ∧
    (((evalBinOp .and (evalBinOp .ne a_key1 (CVal.int 0)) (evalBinOp .ne a_key2 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_fn [a_key1, a_key2] h = (evalBinOp .eq a_key1 a_key2)))

theorem c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_thm : c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_spec := by unfold c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_spec c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:750-758` (`unicode_result_unchanged`). -/
def c_Objects_unicodeobject_c_unicode_result_unchanged_L750_fn : CFunc :=
  { name := "unicode_result_unchanged"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 750
    lineEnd := 758
    params := ["unicode"]
    body := (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "unicode"), (.unop .addr (.var "PyUnicode_Type"))]) (.ret (.call "_Py_NewRef" [(.var "unicode")])) (.ret (.call "_PyUnicode_Copy" [(.var "unicode")]))) }

def c_Objects_unicodeobject_c_unicode_result_unchanged_L750_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal),
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).1).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_unicode_result_unchanged_L750_fn [a_unicode] h = (defaultCEnv "_Py_NewRef" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).1).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_result_unchanged_L750_fn [a_unicode] h = (defaultCEnv "_PyUnicode_Copy" [a_unicode] (defaultCEnv "_Py_IS_TYPE_impl" [a_unicode, (evalUnOp .addr CVal.null)] h).2).1))

theorem c_Objects_unicodeobject_c_unicode_result_unchanged_L750_thm : c_Objects_unicodeobject_c_unicode_result_unchanged_L750_spec := by unfold c_Objects_unicodeobject_c_unicode_result_unchanged_L750_spec c_Objects_unicodeobject_c_unicode_result_unchanged_L750_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:1374-1382` (`unicode_check_modifiable`). -/
def c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_fn : CFunc :=
  { name := "unicode_check_modifiable"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 1374
    lineEnd := 1382
    params := ["unicode"]
    body := (.seq (.ifElse (.unop .not (.call "_PyUnicode_IsModifiable" [(.var "unicode")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Cannot modify a string currently used")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_spec : Prop :=
  ∀ (h : CHeap) (a_unicode : CVal),
    (((evalUnOp .not (defaultCEnv "_PyUnicode_IsModifiable" [a_unicode] h).1)).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_fn [a_unicode] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_fn [a_unicode] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "_PyUnicode_IsModifiable" [a_unicode] h).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_fn [a_unicode] h = (CVal.int 0)))

theorem c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_thm : c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_spec := by unfold c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_spec c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:1528-1533` (`_PyUnicode_FastCopyCharacters`). -/
def c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_fn : CFunc :=
  { name := "_PyUnicode_FastCopyCharacters"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 1528
    lineEnd := 1533
    params := ["to", "to_start", "from", "from_start", "how_many"]
    body := (.exprStmt (.call "_copy_characters" [(.var "to"), (.var "to_start"), (.var "from"), (.var "from_start"), (.var "how_many"), (.int 0)])) }

def c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_spec : Prop :=
  ∀ (h : CHeap) (a_to : CVal) (a_to_start : CVal) (a_from : CVal) (a_from_start : CVal) (a_how_many : CVal),
    (callCFuncHeap c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_fn [a_to, a_to_start, a_from, a_from_start, a_how_many] h).fields = ((defaultCEnv "_copy_characters" [a_to, a_to_start, a_from, a_from_start, a_how_many, (CVal.int 0)] h).2).fields ∧
    (callCFuncHeap c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_fn [a_to, a_to_start, a_from, a_from_start, a_how_many] h).exc = ((defaultCEnv "_copy_characters" [a_to, a_to_start, a_from, a_from_start, a_how_many, (CVal.int 0)] h).2).exc

theorem c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_thm : c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_spec c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:1588-1593` (`unicode_invalid_character`). -/
def c_Objects_unicodeobject_c_unicode_invalid_character_L1588_fn : CFunc :=
  { name := "unicode_invalid_character"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 1588
    lineEnd := 1593
    params := ["exc", "ch"]
    body := (.exprStmt (.call "PyErr_Format" [(.var "exc"), (.str "character U+%x is not in range [U+0000; U+%x]"), (.var "ch"), (.int 1114111)])) }

def c_Objects_unicodeobject_c_unicode_invalid_character_L1588_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal) (a_ch : CVal),
    (callCFuncHeap c_Objects_unicodeobject_c_unicode_invalid_character_L1588_fn [a_exc, a_ch] h).exc.isSome = true

theorem c_Objects_unicodeobject_c_unicode_invalid_character_L1588_thm : c_Objects_unicodeobject_c_unicode_invalid_character_L1588_spec := by unfold c_Objects_unicodeobject_c_unicode_invalid_character_L1588_spec c_Objects_unicodeobject_c_unicode_invalid_character_L1588_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:1810-1824` (`PyUnicode_Resize`). -/
def c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_fn : CFunc :=
  { name := "PyUnicode_Resize"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 1810
    lineEnd := 1824
    params := ["p_unicode", "length"]
    body := (.seq (.ifElse (.binop .eq (.var "p_unicode") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/unicodeobject.c"), (.int 1816)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "unicode" (.unop .deref (.var "p_unicode"))) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "unicode") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "unicode")]), (.binop .shl (.int 1) (.int 28))]))) (.binop .lt (.var "length") (.int 0))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/unicodeobject.c"), (.int 1822)])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "unicode_resize" [(.var "p_unicode"), (.var "length")]))))) }

def c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_spec : Prop :=
  ∀ (h : CHeap) (a_p_unicode : CVal) (a_length : CVal),
    (((evalBinOp .eq a_p_unicode (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_fn [a_p_unicode, a_length] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_p_unicode (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_p_unicode) (CVal.int 0)) (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(evalUnOp .deref a_p_unicode)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [(evalUnOp .deref a_p_unicode)] h).2).1)) (evalBinOp .lt a_length (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_fn [a_p_unicode, a_length] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_p_unicode (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq (evalUnOp .deref a_p_unicode) (CVal.int 0)) (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(evalUnOp .deref a_p_unicode)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [(evalUnOp .deref a_p_unicode)] h).2).1)) (evalBinOp .lt a_length (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_fn [a_p_unicode, a_length] h = (defaultCEnv "unicode_resize" [a_p_unicode, a_length] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [(evalUnOp .deref a_p_unicode)] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [(evalUnOp .deref a_p_unicode)] h).2).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_thm : c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_spec c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:2024-2040` (`PyUnicode_FromStringAndSize`). -/
def c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_fn : CFunc :=
  { name := "PyUnicode_FromStringAndSize"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 2024
    lineEnd := 2040
    params := ["u", "size"]
    body := (.seq (.ifElse (.binop .lt (.var "size") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Negative size passed to PyUnicode_FromStringAndSize")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.var "u") (.int 0)) (.ret (.call "PyUnicode_DecodeUTF8Stateful" [(.var "u"), (.var "size"), (.int 0), (.int 0)])) .nop) (.seq (.ifElse (.binop .gt (.var "size") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "NULL string with positive size with NULL passed to PyUnicode_FromStringAndSize")])) (.ret (.int 0))) .nop) (.ret (.call "_PyUnicode_GetEmpty" []))))) }

def c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_spec : Prop :=
  ∀ (h : CHeap) (a_u : CVal) (a_size : CVal),
    (((evalBinOp .lt a_size (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_fn [a_u, a_size] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_fn [a_u, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_size (CVal.int 0))).truthy = false → ((evalBinOp .ne a_u (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_fn [a_u, a_size] h = (defaultCEnv "PyUnicode_DecodeUTF8Stateful" [a_u, a_size, (CVal.int 0), (CVal.int 0)] h).1)) ∧
    (((evalBinOp .lt a_size (CVal.int 0))).truthy = false → ((evalBinOp .ne a_u (CVal.int 0))).truthy = false → ((evalBinOp .gt a_size (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_fn [a_u, a_size] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_fn [a_u, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_size (CVal.int 0))).truthy = false → ((evalBinOp .ne a_u (CVal.int 0))).truthy = false → ((evalBinOp .gt a_size (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_fn [a_u, a_size] h = (defaultCEnv "_PyUnicode_GetEmpty" [] h).1))

theorem c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_thm : c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_spec c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:2043-2051` (`PyUnicode_FromString`). -/
def c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_fn : CFunc :=
  { name := "PyUnicode_FromString"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 2043
    lineEnd := 2051
    params := ["u"]
    body := (.seq (.callAssign "size" "strlen" [(.var "u")]) (.seq (.ifElse (.binop .gt (.var "size") (.int 9223372036854775807)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "input too long")])) (.ret (.int 0))) .nop) (.ret (.call "PyUnicode_DecodeUTF8Stateful" [(.var "u"), (.var "size"), (.int 0), (.int 0)])))) }

def c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_spec : Prop :=
  ∀ (h : CHeap) (a_u : CVal),
    (((evalBinOp .gt (defaultCEnv "strlen" [a_u] h).1 (CVal.int 9223372036854775807))).truthy = true → ((callCFuncHeap c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_fn [a_u] h).exc.isSome = true ∧ callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_fn [a_u] h = (CVal.int 0))) ∧
    (((evalBinOp .gt (defaultCEnv "strlen" [a_u] h).1 (CVal.int 9223372036854775807))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_fn [a_u] h = (defaultCEnv "PyUnicode_DecodeUTF8Stateful" [a_u, (defaultCEnv "strlen" [a_u] h).1, (CVal.int 0), (CVal.int 0)] (defaultCEnv "strlen" [a_u] h).2).1))

theorem c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_thm : c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_spec c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:2138-2154` (`_PyUnicode_FromASCII`). -/
def c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_fn : CFunc :=
  { name := "_PyUnicode_FromASCII"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 2138
    lineEnd := 2154
    params := ["buffer", "size"]
    body := (.seq (.assignLocal "s" (.var "buffer")) (.seq (.ifElse (.binop .eq (.var "size") (.int 1)) (.ret (.call "get_latin1_char" [(.index (.var "s") (.int 0))])) .nop) (.seq (.callAssign "unicode" "PyUnicode_New" [(.var "size"), (.int 127)]) (.seq (.ifElse (.unop .not (.var "unicode")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "memcpy" [(.call "_PyUnicode_DATA" [(.var "unicode")]), (.var "s"), (.var "size")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "unicode")))))))) }

def c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_spec : Prop :=
  ∀ (h : CHeap) (o_buffer : Nat) (a_size : CVal),
    (((evalBinOp .eq a_size (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_fn [(CVal.ptr o_buffer), a_size] h = (defaultCEnv "get_latin1_char" [(h.arr o_buffer 0)] h).1)) ∧
    (((evalBinOp .eq a_size (CVal.int 1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyUnicode_New" [a_size, (CVal.int 127)] h).1)).truthy = true → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_fn [(CVal.ptr o_buffer), a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .eq a_size (CVal.int 1))).truthy = false → ((evalUnOp .not (defaultCEnv "PyUnicode_New" [a_size, (CVal.int 127)] h).1)).truthy = false → (callCFuncRet c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_fn [(CVal.ptr o_buffer), a_size] h = (defaultCEnv "PyUnicode_New" [a_size, (CVal.int 127)] h).1))

theorem c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_thm : c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_spec := by unfold c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_spec c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_fn; c_wp

/-- Mirror of `Objects/unicodeobject.c:2554-2562` (`PyUnicode_AsUCS4`). -/
def c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_fn : CFunc :=
  { name := "PyUnicode_AsUCS4"
    pyFile := "Objects/unicodeobject.c"
    lineStart := 2554
    lineEnd := 2562
    params := ["string", "target", "targetsize", "copy_null"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "target") (.int 0)) (.binop .lt (.var "targetsize") (.int 0))) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/unicodeobject.c"), (.int 2560)])) (.ret (.int 0))) .nop) (.ret (.call "as_ucs4" [(.var "string"), (.var "target"), (.var "targetsize"), (.var "copy_null")]))) }

def c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_spec : Prop :=
  ∀ (h : CHeap) (a_string : CVal) (a_target : CVal) (a_targetsize : CVal) (a_copy_null : CVal),
    (((evalBinOp .or (evalBinOp .eq a_target (CVal.int 0)) (evalBinOp .lt a_targetsize (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_fn [a_string, a_target, a_targetsize, a_copy_null] h = (CVal.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_target (CVal.int 0)) (evalBinOp .lt a_targetsize (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_fn [a_string, a_target, a_targetsize, a_copy_null] h = (defaultCEnv "as_ucs4" [a_string, a_target, a_targetsize, a_copy_null] h).1))

theorem c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_thm : c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_spec := by unfold c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_spec c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-typeobject-c-hackcheck-L10270"
    pyFile := "Objects/typeobject.c"
    pyFns := ["hackcheck"]
    statement := "hackcheck satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:10270-10281"
    status := .proven
    prop := ``c_Objects_typeobject_c_hackcheck_L10270_spec
    thm := some ``c_Objects_typeobject_c_hackcheck_L10270_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-hashfunc-L10319"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_hashfunc"]
    statement := "wrap_hashfunc satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10319-10330"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_hashfunc_L10319_spec
    thm := some ``c_Objects_typeobject_c_wrap_hashfunc_L10319_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-call-L10333"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_call"]
    statement := "wrap_call satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:10333-10338"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_call_L10333_spec
    thm := some ``c_Objects_typeobject_c_wrap_call_L10333_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-del-L10341"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_del"]
    statement := "wrap_del satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:10341-10350"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_del_L10341_spec
    thm := some ``c_Objects_typeobject_c_wrap_del_L10341_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-next-L10380"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_next"]
    statement := "wrap_next satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10380-10391"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_next_L10380_spec
    thm := some ``c_Objects_typeobject_c_wrap_next_L10380_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-descr-set-L10415"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_descr_set"]
    statement := "wrap_descr_set satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:10415-10427"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_descr_set_L10415_spec
    thm := some ``c_Objects_typeobject_c_wrap_descr_set_L10415_thm },
  { id := "c-wp-Objects-typeobject-c-wrap-init-L10503"
    pyFile := "Objects/typeobject.c"
    pyFns := ["wrap_init"]
    statement := "wrap_init satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:10503-10510"
    status := .proven
    prop := ``c_Objects_typeobject_c_wrap_init_L10503_spec
    thm := some ``c_Objects_typeobject_c_wrap_init_L10503_thm },
  { id := "c-wp-Objects-typeobject-c-slot-tp-richcompare-L11172"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_tp_richcompare"]
    statement := "slot_tp_richcompare satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:11172-11182"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_tp_richcompare_L11172_spec
    thm := some ``c_Objects_typeobject_c_slot_tp_richcompare_L11172_thm },
  { id := "c-wp-Objects-typeobject-c-PyType-HasSlotTpIternext-L11225"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyType_HasSlotTpIternext"]
    statement := "_PyType_HasSlotTpIternext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:11225-11228"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyType_HasSlotTpIternext_L11225_spec
    thm := some ``c_Objects_typeobject_c__PyType_HasSlotTpIternext_L11225_thm },
  { id := "c-wp-Objects-typeobject-c-releasebuffer-maybe-call-super-L11502"
    pyFile := "Objects/typeobject.c"
    pyFns := ["releasebuffer_maybe_call_super"]
    statement := "releasebuffer_maybe_call_super satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:11502-11513"
    status := .proven
    prop := ``c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_spec
    thm := some ``c_Objects_typeobject_c_releasebuffer_maybe_call_super_L11502_thm },
  { id := "c-wp-Objects-typeobject-c-slot-bf-releasebuffer-L11586"
    pyFile := "Objects/typeobject.c"
    pyFns := ["slot_bf_releasebuffer"]
    statement := "slot_bf_releasebuffer satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/typeobject.c:11586-11590"
    status := .proven
    prop := ``c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_spec
    thm := some ``c_Objects_typeobject_c_slot_bf_releasebuffer_L11586_thm },
  { id := "c-wp-Objects-typeobject-c-update-subclasses-L12458"
    pyFile := "Objects/typeobject.c"
    pyFns := ["update_subclasses"]
    statement := "update_subclasses satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:12458-12465"
    status := .proven
    prop := ``c_Objects_typeobject_c_update_subclasses_L12458_spec
    thm := some ``c_Objects_typeobject_c_update_subclasses_L12458_thm },
  { id := "c-wp-Objects-typeobject-c-Py-type-getattro-L6603"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_Py_type_getattro"]
    statement := "_Py_type_getattro satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:6603-6607"
    status := .proven
    prop := ``c_Objects_typeobject_c__Py_type_getattro_L6603_spec
    thm := some ``c_Objects_typeobject_c__Py_type_getattro_L6603_thm },
  { id := "c-wp-Objects-typeobject-c-update-slot-after-setattr-L6775"
    pyFile := "Objects/typeobject.c"
    pyFns := ["update_slot_after_setattr"]
    statement := "update_slot_after_setattr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:6775-6801"
    status := .proven
    prop := ``c_Objects_typeobject_c_update_slot_after_setattr_L6775_spec
    thm := some ``c_Objects_typeobject_c_update_slot_after_setattr_L6775_thm },
  { id := "c-wp-Objects-typeobject-c-type-subclasses-impl-L7111"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type___subclasses___impl"]
    statement := "type___subclasses___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:7111-7115"
    status := .proven
    prop := ``c_Objects_typeobject_c_type___subclasses___impl_L7111_spec
    thm := some ``c_Objects_typeobject_c_type___subclasses___impl_L7111_thm },
  { id := "c-wp-Objects-typeobject-c-type-prepare-L7118"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type_prepare"]
    statement := "type_prepare satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:7118-7122"
    status := .proven
    prop := ``c_Objects_typeobject_c_type_prepare_L7118_spec
    thm := some ``c_Objects_typeobject_c_type_prepare_L7118_thm },
  { id := "c-wp-Objects-typeobject-c-type-dir-impl-L7197"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type___dir___impl"]
    statement := "type___dir___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:7197-7208"
    status := .proven
    prop := ``c_Objects_typeobject_c_type___dir___impl_L7197_spec
    thm := some ``c_Objects_typeobject_c_type___dir___impl_L7197_thm },
  { id := "c-wp-Objects-typeobject-c-type-sizeof-impl-L7217"
    pyFile := "Objects/typeobject.c"
    pyFns := ["type___sizeof___impl"]
    statement := "type___sizeof___impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/typeobject.c:7217-7231"
    status := .proven
    prop := ``c_Objects_typeobject_c_type___sizeof___impl_L7217_spec
    thm := some ``c_Objects_typeobject_c_type___sizeof___impl_L7217_thm },
  { id := "c-wp-Objects-typeobject-c-object-str-L7566"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object_str"]
    statement := "object_str satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/typeobject.c:7566-7574"
    status := .proven
    prop := ``c_Objects_typeobject_c_object_str_L7566_spec
    thm := some ``c_Objects_typeobject_c_object_str_L7566_thm },
  { id := "c-wp-Objects-typeobject-c-object-get-class-L7627"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object_get_class"]
    statement := "object_get_class satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:7627-7630"
    status := .proven
    prop := ``c_Objects_typeobject_c_object_get_class_L7627_spec
    thm := some ``c_Objects_typeobject_c_object_get_class_L7627_thm },
  { id := "c-wp-Objects-typeobject-c-compatible-flags-L7673"
    pyFile := "Objects/typeobject.c"
    pyFns := ["compatible_flags"]
    statement := "compatible_flags satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:7673-7681"
    status := .proven
    prop := ``c_Objects_typeobject_c_compatible_flags_L7673_spec
    thm := some ``c_Objects_typeobject_c_compatible_flags_L7673_thm },
  { id := "c-wp-Objects-typeobject-c-PyObject-GetState-L8127"
    pyFile := "Objects/typeobject.c"
    pyFns := ["_PyObject_GetState"]
    statement := "_PyObject_GetState satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:8127-8130"
    status := .proven
    prop := ``c_Objects_typeobject_c__PyObject_GetState_L8127_spec
    thm := some ``c_Objects_typeobject_c__PyObject_GetState_L8127_thm },
  { id := "c-wp-Objects-typeobject-c-object-getstate-impl-L8139"
    pyFile := "Objects/typeobject.c"
    pyFns := ["object___getstate___impl"]
    statement := "object___getstate___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/typeobject.c:8139-8143"
    status := .proven
    prop := ``c_Objects_typeobject_c_object___getstate___impl_L8139_spec
    thm := some ``c_Objects_typeobject_c_object___getstate___impl_L8139_thm },
  { id := "c-wp-Objects-unicodeobject-c-get-interned-dict-L211"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["get_interned_dict"]
    statement := "get_interned_dict satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:211-214"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_get_interned_dict_L211_spec
    thm := some ``c_Objects_unicodeobject_c_get_interned_dict_L211_thm },
  { id := "c-wp-Objects-unicodeobject-c-hashtable-unicode-hash-L254"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["hashtable_unicode_hash"]
    statement := "hashtable_unicode_hash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:254-257"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_hashtable_unicode_hash_L254_spec
    thm := some ``c_Objects_unicodeobject_c_hashtable_unicode_hash_L254_thm },
  { id := "c-wp-Objects-unicodeobject-c-hashtable-unicode-compare-L260"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["hashtable_unicode_compare"]
    statement := "hashtable_unicode_compare satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:260-270"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_spec
    thm := some ``c_Objects_unicodeobject_c_hashtable_unicode_compare_L260_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-result-unchanged-L750"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_result_unchanged"]
    statement := "unicode_result_unchanged satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:750-758"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_result_unchanged_L750_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_result_unchanged_L750_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-check-modifiable-L1374"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_check_modifiable"]
    statement := "unicode_check_modifiable satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:1374-1382"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_check_modifiable_L1374_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FastCopyCharacters-L1528"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_FastCopyCharacters"]
    statement := "_PyUnicode_FastCopyCharacters satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/unicodeobject.c:1528-1533"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_FastCopyCharacters_L1528_thm },
  { id := "c-wp-Objects-unicodeobject-c-unicode-invalid-character-L1588"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["unicode_invalid_character"]
    statement := "unicode_invalid_character satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/unicodeobject.c:1588-1593"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_unicode_invalid_character_L1588_spec
    thm := some ``c_Objects_unicodeobject_c_unicode_invalid_character_L1588_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-Resize-L1810"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_Resize"]
    statement := "PyUnicode_Resize satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:1810-1824"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_Resize_L1810_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FromStringAndSize-L2024"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_FromStringAndSize"]
    statement := "PyUnicode_FromStringAndSize satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/unicodeobject.c:2024-2040"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_FromStringAndSize_L2024_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FromString-L2043"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_FromString"]
    statement := "PyUnicode_FromString satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:2043-2051"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_FromString_L2043_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-FromASCII-L2138"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["_PyUnicode_FromASCII"]
    statement := "_PyUnicode_FromASCII satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/unicodeobject.c:2138-2154"
    status := .proven
    prop := ``c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_spec
    thm := some ``c_Objects_unicodeobject_c__PyUnicode_FromASCII_L2138_thm },
  { id := "c-wp-Objects-unicodeobject-c-PyUnicode-AsUCS4-L2554"
    pyFile := "Objects/unicodeobject.c"
    pyFns := ["PyUnicode_AsUCS4"]
    statement := "PyUnicode_AsUCS4 satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/unicodeobject.c:2554-2562"
    status := .proven
    prop := ``c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_spec
    thm := some ``c_Objects_unicodeobject_c_PyUnicode_AsUCS4_L2554_thm }
]

end PyLean.CWP.CWave16c
