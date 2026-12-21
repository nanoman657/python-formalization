import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave15c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_ctypes/_ctypes.c:3012-3019` (`KeepRef`). -/
def c_Modules__ctypes__ctypes_c_KeepRef_L3012_fn : CFunc :=
  { name := "KeepRef"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3012
    lineEnd := 3019
    params := ["target", "index", "keep"]
    body := (.seq (.callAssign "res" "KeepRef_lock_held" [(.var "target"), (.var "index"), (.var "keep")]) (.ret (.var "res"))) }

def c_Modules__ctypes__ctypes_c_KeepRef_L3012_spec : Prop :=
  ∀ (h : CHeap) (a_target : CVal) (a_index : CVal) (a_keep : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_KeepRef_L3012_fn [a_target, a_index, a_keep] h = (defaultCEnv "KeepRef_lock_held" [a_target, a_index, a_keep] h).1

theorem c_Modules__ctypes__ctypes_c_KeepRef_L3012_thm : c_Modules__ctypes__ctypes_c_KeepRef_L3012_spec := by unfold c_Modules__ctypes__ctypes_c_KeepRef_L3012_spec c_Modules__ctypes__ctypes_c_KeepRef_L3012_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:3145-3149` (`PyCData_nohash`). -/
def c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_fn : CFunc :=
  { name := "PyCData_nohash"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3145
    lineEnd := 3149
    params := ["self"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "unhashable type")])) (.ret (.unop .neg (.int 1)))) }

def c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_fn [a_self] h).exc.isSome = true ∧
    callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_fn [a_self] h = (evalUnOp .neg (CVal.int 1))

theorem c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_thm : c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_spec := by unfold c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_spec c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:3234-3238` (`_ctypes_PyCData___ctypes_from_outparam___impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_PyCData___ctypes_from_outparam___impl_L3234_fn : CFunc :=
  { name := "_ctypes_PyCData___ctypes_from_outparam___impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3234
    lineEnd := 3238
    params := ["self"]
    body := (.ret (.call "_Py_NewRef" [(.var "self")])) }

def c_Modules__ctypes__ctypes_c__ctypes_PyCData___ctypes_from_outparam___impl_L3234_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCData___ctypes_from_outparam___impl_L3234_fn [a_self] h = (defaultCEnv "_Py_NewRef" [a_self] h).1

theorem c_Modules__ctypes__ctypes_c__ctypes_PyCData___ctypes_from_outparam___impl_L3234_thm : c_Modules__ctypes__ctypes_c__ctypes_PyCData___ctypes_from_outparam___impl_L3234_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_PyCData___ctypes_from_outparam___impl_L3234_spec c_Modules__ctypes__ctypes_c__ctypes_PyCData___ctypes_from_outparam___impl_L3234_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:3388-3396` (`_ctypes_simple_instance`). -/
def c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_fn : CFunc :=
  { name := "_ctypes_simple_instance"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3388
    lineEnd := 3396
    params := ["st", "obj"]
    body := (.seq (.assignLocal "type" (.var "obj")) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "type"), (.field (.var "st") "PyCSimpleType_Type")]) (.ret (.binop .ne (.field (.var "type") "tp_base") (.field (.var "st") "Simple_Type"))) .nop) (.ret (.int 0)))) }

def c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_obj : Nat),
    (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (h.fields o_st "PyCSimpleType_Type")] h).1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_fn [(CVal.ptr o_st), (CVal.ptr o_obj)] h = (evalBinOp .ne ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (h.fields o_st "PyCSimpleType_Type")] h).2.fields o_obj "tp_base") ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (h.fields o_st "PyCSimpleType_Type")] h).2.fields o_st "Simple_Type")))) ∧
    (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_obj), (h.fields o_st "PyCSimpleType_Type")] h).1).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_fn [(CVal.ptr o_st), (CVal.ptr o_obj)] h = (CVal.int 0)))

theorem c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_thm : c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_spec c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:3547-3571` (`PyCData_set`). -/
def c_Modules__ctypes__ctypes_c_PyCData_set_L3547_fn : CFunc :=
  { name := "PyCData_set"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3547
    lineEnd := 3571
    params := ["st", "dst", "type", "setfunc", "value", "index", "size", "ptr"]
    body := (.seq (.assignLocal "mem" (.var "dst")) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "dst"), (.field (.var "st") "PyCData_Type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "not a ctype instance")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "result" "_PyCData_set" [(.var "st"), (.var "mem"), (.var "type"), (.var "setfunc"), (.var "value"), (.var "size"), (.var "ptr")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "KeepRef" [(.var "mem"), (.var "index"), (.var "result")])))))) }

def c_Modules__ctypes__ctypes_c_PyCData_set_L3547_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_dst : CVal) (a_type : CVal) (a_setfunc : CVal) (a_value : CVal) (a_index : CVal) (a_size : CVal) (a_ptr : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_dst, (h.fields o_st "PyCData_Type")] h).1)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_set_L3547_fn [(CVal.ptr o_st), a_dst, a_type, a_setfunc, a_value, a_index, a_size, a_ptr] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_set_L3547_fn [(CVal.ptr o_st), a_dst, a_type, a_setfunc, a_value, a_index, a_size, a_ptr] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_dst, (h.fields o_st "PyCData_Type")] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyCData_set" [(CVal.ptr o_st), a_dst, a_type, a_setfunc, a_value, a_size, a_ptr] (defaultCEnv "PyObject_TypeCheck" [a_dst, (h.fields o_st "PyCData_Type")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_set_L3547_fn [(CVal.ptr o_st), a_dst, a_type, a_setfunc, a_value, a_index, a_size, a_ptr] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_dst, (h.fields o_st "PyCData_Type")] h).1)).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyCData_set" [(CVal.ptr o_st), a_dst, a_type, a_setfunc, a_value, a_size, a_ptr] (defaultCEnv "PyObject_TypeCheck" [a_dst, (h.fields o_st "PyCData_Type")] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_set_L3547_fn [(CVal.ptr o_st), a_dst, a_type, a_setfunc, a_value, a_index, a_size, a_ptr] h = (defaultCEnv "KeepRef" [a_dst, a_index, (defaultCEnv "_PyCData_set" [(CVal.ptr o_st), a_dst, a_type, a_setfunc, a_value, a_size, a_ptr] (defaultCEnv "PyObject_TypeCheck" [a_dst, (h.fields o_st "PyCData_Type")] h).2).1] (defaultCEnv "_PyCData_set" [(CVal.ptr o_st), a_dst, a_type, a_setfunc, a_value, a_size, a_ptr] (defaultCEnv "PyObject_TypeCheck" [a_dst, (h.fields o_st "PyCData_Type")] h).2).2).1))

theorem c_Modules__ctypes__ctypes_c_PyCData_set_L3547_thm : c_Modules__ctypes__ctypes_c_PyCData_set_L3547_spec := by unfold c_Modules__ctypes__ctypes_c_PyCData_set_L3547_spec c_Modules__ctypes__ctypes_c_PyCData_set_L3547_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:3576-3580` (`GenericPyCData_new`). -/
def c_Modules__ctypes__ctypes_c_GenericPyCData_new_L3576_fn : CFunc :=
  { name := "GenericPyCData_new"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3576
    lineEnd := 3580
    params := ["type", "args", "kwds"]
    body := (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "type")])]) (.ret (.call "generic_pycdata_new" [(.var "st"), (.var "type"), (.var "args"), (.var "kwds")]))) }

def c_Modules__ctypes__ctypes_c_GenericPyCData_new_L3576_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_GenericPyCData_new_L3576_fn [a_type, a_args, a_kwds] h = (defaultCEnv "generic_pycdata_new" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).1, a_type, a_args, a_kwds] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).2).1

theorem c_Modules__ctypes__ctypes_c_GenericPyCData_new_L3576_thm : c_Modules__ctypes__ctypes_c_GenericPyCData_new_L3576_spec := by unfold c_Modules__ctypes__ctypes_c_GenericPyCData_new_L3576_spec c_Modules__ctypes__ctypes_c_GenericPyCData_new_L3576_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:3638-3655` (`atomic_xgetref`). -/
def c_Modules__ctypes__ctypes_c_atomic_xgetref_L3638_fn : CFunc :=
  { name := "atomic_xgetref"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3638
    lineEnd := 3655
    params := ["obj", "field"]
    body := (.ret (.call "_Py_XNewRef" [(.unop .deref (.var "field"))])) }

def c_Modules__ctypes__ctypes_c_atomic_xgetref_L3638_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_field : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_atomic_xgetref_L3638_fn [a_obj, a_field] h = (defaultCEnv "_Py_XNewRef" [(evalUnOp .deref a_field)] h).1

theorem c_Modules__ctypes__ctypes_c_atomic_xgetref_L3638_thm : c_Modules__ctypes__ctypes_c_atomic_xgetref_L3638_spec := by unfold c_Modules__ctypes__ctypes_c_atomic_xgetref_L3638_spec c_Modules__ctypes__ctypes_c_atomic_xgetref_L3638_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:3670-3681` (`_ctypes_CFuncPtr_errcheck_set_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_fn : CFunc :=
  { name := "_ctypes_CFuncPtr_errcheck_set_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3670
    lineEnd := 3681
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .and (.var "value") (.unop .not (.call "PyCallable_Check" [(.var "value")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "the errcheck attribute must be callable")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_XINCREF" [(.var "value")])) (.seq (.exprStmt (.call "atomic_xsetref" [(.unop .addr (.field (.var "self") "errcheck")), (.var "value")])) (.ret (.int 0))))) }

def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .and a_value (evalUnOp .not (defaultCEnv "PyCallable_Check" [a_value] h).1))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and a_value (evalUnOp .not (defaultCEnv "PyCallable_Check" [a_value] h).1))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))

theorem c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_thm : c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_spec c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:3692-3699` (`_ctypes_CFuncPtr_errcheck_get_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_fn : CFunc :=
  { name := "_ctypes_CFuncPtr_errcheck_get_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3692
    lineEnd := 3699
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "errcheck") (.ret (.call "_Py_NewRef" [(.field (.var "self") "errcheck")])) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "errcheck")).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_fn [(CVal.ptr o_self)] h = (defaultCEnv "_Py_NewRef" [(h.fields o_self "errcheck")] h).1)) ∧
    (((h.fields o_self "errcheck")).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_fn [(CVal.ptr o_self)] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))

theorem c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_thm : c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_spec c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:4792-4805` (`PyCFuncPtr_repr`). -/
def c_Modules__ctypes__ctypes_c_PyCFuncPtr_repr_L4792_fn : CFunc :=
  { name := "PyCFuncPtr_repr"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 4792
    lineEnd := 4805
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyUnicode_FromFormat" [(.str "<%s object at %p>"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name"), (.var "self")]))) }

def c_Modules__ctypes__ctypes_c_PyCFuncPtr_repr_L4792_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtr_repr_L4792_fn [a_op] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%s object at %p>"), (match (defaultCEnv "_Py_TYPE_impl" [a_op] h).1 with | CVal.ptr o => ((defaultCEnv "_Py_TYPE_impl" [a_op] h).2.fields o "tp_name", (defaultCEnv "_Py_TYPE_impl" [a_op] h).2) | _ => (CVal.opaque (toString "field:" ++ toString "tp_name") [(defaultCEnv "_Py_TYPE_impl" [a_op] h).1], (defaultCEnv "_Py_TYPE_impl" [a_op] h).2)).1, a_op] (defaultCEnv "_Py_TYPE_impl" [a_op] h).2).1

theorem c_Modules__ctypes__ctypes_c_PyCFuncPtr_repr_L4792_thm : c_Modules__ctypes__ctypes_c_PyCFuncPtr_repr_L4792_spec := by unfold c_Modules__ctypes__ctypes_c_PyCFuncPtr_repr_L4792_spec c_Modules__ctypes__ctypes_c_PyCFuncPtr_repr_L4792_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:4808-4816` (`PyCFuncPtr_bool`). -/
def c_Modules__ctypes__ctypes_c_PyCFuncPtr_bool_L4808_fn : CFunc :=
  { name := "PyCFuncPtr_bool"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 4808
    lineEnd := 4816
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.binop .ne (.unop .deref (.field (.var "self") "b_ptr")) (.int 0)))) }

def c_Modules__ctypes__ctypes_c_PyCFuncPtr_bool_L4808_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_c_PyCFuncPtr_bool_L4808_fn [(CVal.ptr o_op)] h = (evalBinOp .ne (evalUnOp .deref (h.fields o_op "b_ptr")) (CVal.int 0))

theorem c_Modules__ctypes__ctypes_c_PyCFuncPtr_bool_L4808_thm : c_Modules__ctypes__ctypes_c_PyCFuncPtr_bool_L4808_spec := by unfold c_Modules__ctypes__ctypes_c_PyCFuncPtr_bool_L4808_spec c_Modules__ctypes__ctypes_c_PyCFuncPtr_bool_L4808_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5049-5056` (`Array_item`). -/
def c_Modules__ctypes__ctypes_c_Array_item_L5049_fn : CFunc :=
  { name := "Array_item"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5049
    lineEnd := 5056
    params := ["myself", "index"]
    body := (.seq (.callAssign "result" "Array_item_lock_held" [(.var "myself"), (.var "index")]) (.ret (.var "result"))) }

def c_Modules__ctypes__ctypes_c_Array_item_L5049_spec : Prop :=
  ∀ (h : CHeap) (a_myself : CVal) (a_index : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_Array_item_L5049_fn [a_myself, a_index] h = (defaultCEnv "Array_item_lock_held" [a_myself, a_index] h).1

theorem c_Modules__ctypes__ctypes_c_Array_item_L5049_thm : c_Modules__ctypes__ctypes_c_Array_item_L5049_spec := by unfold c_Modules__ctypes__ctypes_c_Array_item_L5049_spec c_Modules__ctypes__ctypes_c_Array_item_L5049_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5178-5185` (`Array_subscript`). -/
def c_Modules__ctypes__ctypes_c_Array_subscript_L5178_fn : CFunc :=
  { name := "Array_subscript"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5178
    lineEnd := 5185
    params := ["myself", "item"]
    body := (.seq (.callAssign "result" "Array_subscript_lock_held" [(.var "myself"), (.var "item")]) (.ret (.var "result"))) }

def c_Modules__ctypes__ctypes_c_Array_subscript_L5178_spec : Prop :=
  ∀ (h : CHeap) (a_myself : CVal) (a_item : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_Array_subscript_L5178_fn [a_myself, a_item] h = (defaultCEnv "Array_subscript_lock_held" [a_myself, a_item] h).1

theorem c_Modules__ctypes__ctypes_c_Array_subscript_L5178_thm : c_Modules__ctypes__ctypes_c_Array_subscript_L5178_spec := by unfold c_Modules__ctypes__ctypes_c_Array_subscript_L5178_spec c_Modules__ctypes__ctypes_c_Array_subscript_L5178_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5223-5230` (`Array_ass_item`). -/
def c_Modules__ctypes__ctypes_c_Array_ass_item_L5223_fn : CFunc :=
  { name := "Array_ass_item"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5223
    lineEnd := 5230
    params := ["myself", "index", "value"]
    body := (.seq (.callAssign "result" "Array_ass_item_lock_held" [(.var "myself"), (.var "index"), (.var "value")]) (.ret (.var "result"))) }

def c_Modules__ctypes__ctypes_c_Array_ass_item_L5223_spec : Prop :=
  ∀ (h : CHeap) (a_myself : CVal) (a_index : CVal) (a_value : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_Array_ass_item_L5223_fn [a_myself, a_index, a_value] h = (defaultCEnv "Array_ass_item_lock_held" [a_myself, a_index, a_value] h).1

theorem c_Modules__ctypes__ctypes_c_Array_ass_item_L5223_thm : c_Modules__ctypes__ctypes_c_Array_ass_item_L5223_spec := by unfold c_Modules__ctypes__ctypes_c_Array_ass_item_L5223_spec c_Modules__ctypes__ctypes_c_Array_ass_item_L5223_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5291-5298` (`Array_ass_subscript`). -/
def c_Modules__ctypes__ctypes_c_Array_ass_subscript_L5291_fn : CFunc :=
  { name := "Array_ass_subscript"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5291
    lineEnd := 5298
    params := ["myself", "item", "value"]
    body := (.seq (.callAssign "result" "Array_ass_subscript_lock_held" [(.var "myself"), (.var "item"), (.var "value")]) (.ret (.var "result"))) }

def c_Modules__ctypes__ctypes_c_Array_ass_subscript_L5291_spec : Prop :=
  ∀ (h : CHeap) (a_myself : CVal) (a_item : CVal) (a_value : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_Array_ass_subscript_L5291_fn [a_myself, a_item, a_value] h = (defaultCEnv "Array_ass_subscript_lock_held" [a_myself, a_item, a_value] h).1

theorem c_Modules__ctypes__ctypes_c_Array_ass_subscript_L5291_thm : c_Modules__ctypes__ctypes_c_Array_ass_subscript_L5291_spec := by unfold c_Modules__ctypes__ctypes_c_Array_ass_subscript_L5291_spec c_Modules__ctypes__ctypes_c_Array_ass_subscript_L5291_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5302-5306` (`Array_length`). -/
def c_Modules__ctypes__ctypes_c_Array_length_L5302_fn : CFunc :=
  { name := "Array_length"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5302
    lineEnd := 5306
    params := ["myself"]
    body := (.seq (.assignLocal "self" (.var "myself")) (.ret (.field (.var "self") "b_length"))) }

def c_Modules__ctypes__ctypes_c_Array_length_L5302_spec : Prop :=
  ∀ (h : CHeap) (o_myself : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_c_Array_length_L5302_fn [(CVal.ptr o_myself)] h = (h.fields o_myself "b_length")

theorem c_Modules__ctypes__ctypes_c_Array_length_L5302_thm : c_Modules__ctypes__ctypes_c_Array_length_L5302_spec := by unfold c_Modules__ctypes__ctypes_c_Array_length_L5302_spec c_Modules__ctypes__ctypes_c_Array_length_L5302_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5451-5459` (`Simple_init`). -/
def c_Modules__ctypes__ctypes_c_Simple_init_L5451_fn : CFunc :=
  { name := "Simple_init"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5451
    lineEnd := 5459
    params := ["self", "args", "kw"]
    body := (.seq (.assignLocal "value" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "__init__"), (.int 0), (.int 1), (.unop .addr (.var "value"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "value") (.ret (.call "_ctypes_Simple_value_set" [(.var "self"), (.var "value"), (.int 0)])) .nop) (.ret (.int 0))))) }

def c_Modules__ctypes__ctypes_c_Simple_init_L5451_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kw : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__init__"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h).1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Simple_init_L5451_fn [a_self, a_args, a_kw] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__init__"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h).1)).truthy = false → ((CVal.int 0)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Simple_init_L5451_fn [a_self, a_args, a_kw] h = (defaultCEnv "_ctypes_Simple_value_set" [a_self, (CVal.int 0), (CVal.int 0)] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__init__"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h).2).1)) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "__init__"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h).1)).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Simple_init_L5451_fn [a_self, a_args, a_kw] h = (CVal.int 0)))

theorem c_Modules__ctypes__ctypes_c_Simple_init_L5451_thm : c_Modules__ctypes__ctypes_c_Simple_init_L5451_spec := by unfold c_Modules__ctypes__ctypes_c_Simple_init_L5451_spec c_Modules__ctypes__ctypes_c_Simple_init_L5451_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5498-5507` (`Simple_from_outparm_impl`). -/
def c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_fn : CFunc :=
  { name := "Simple_from_outparm_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5498
    lineEnd := 5507
    params := ["self", "cls"]
    body := (.seq (.callAssign "st" "get_module_state_by_class" [(.var "cls")]) (.seq (.ifElse (.call "_ctypes_simple_instance" [(.var "st"), (.call "_Py_TYPE_impl" [(.var "self")])]) (.ret (.call "_Py_NewRef" [(.var "self")])) .nop) (.ret (.call "_ctypes_Simple_value_get" [(.var "self"), (.int 0)])))) }

def c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    (((defaultCEnv "_ctypes_simple_instance" [(defaultCEnv "get_module_state_by_class" [a_cls] h).1, (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "get_module_state_by_class" [a_cls] h).2).1] (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "get_module_state_by_class" [a_cls] h).2).2).1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_fn [a_self, a_cls] h = (defaultCEnv "_Py_NewRef" [a_self] (defaultCEnv "_ctypes_simple_instance" [(defaultCEnv "get_module_state_by_class" [a_cls] h).1, (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "get_module_state_by_class" [a_cls] h).2).1] (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "get_module_state_by_class" [a_cls] h).2).2).2).1)) ∧
    (((defaultCEnv "_ctypes_simple_instance" [(defaultCEnv "get_module_state_by_class" [a_cls] h).1, (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "get_module_state_by_class" [a_cls] h).2).1] (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "get_module_state_by_class" [a_cls] h).2).2).1).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_fn [a_self, a_cls] h = (defaultCEnv "_ctypes_Simple_value_get" [a_self, (CVal.int 0)] (defaultCEnv "_ctypes_simple_instance" [(defaultCEnv "get_module_state_by_class" [a_cls] h).1, (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "get_module_state_by_class" [a_cls] h).2).1] (defaultCEnv "_Py_TYPE_impl" [a_self] (defaultCEnv "get_module_state_by_class" [a_cls] h).2).2).2).1))

theorem c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_thm : c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_spec := by unfold c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_spec c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5515-5523` (`Simple_bool`). -/
def c_Modules__ctypes__ctypes_c_Simple_bool_L5515_fn : CFunc :=
  { name := "Simple_bool"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5515
    lineEnd := 5523
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "cmp" "memcmp" [(.field (.var "self") "b_ptr"), (.str "\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000"), (.field (.var "self") "b_size")]) (.ret (.var "cmp")))) }

def c_Modules__ctypes__ctypes_c_Simple_bool_L5515_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_c_Simple_bool_L5515_fn [(CVal.ptr o_op)] h = (defaultCEnv "memcmp" [(h.fields o_op "b_ptr"), (CVal.str "\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000\\000"), (h.fields o_op "b_size")] h).1

theorem c_Modules__ctypes__ctypes_c_Simple_bool_L5515_thm : c_Modules__ctypes__ctypes_c_Simple_bool_L5515_spec := by unfold c_Modules__ctypes__ctypes_c_Simple_bool_L5515_spec c_Modules__ctypes__ctypes_c_Simple_bool_L5515_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5617-5624` (`Pointer_item`). -/
def c_Modules__ctypes__ctypes_c_Pointer_item_L5617_fn : CFunc :=
  { name := "Pointer_item"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5617
    lineEnd := 5624
    params := ["self", "index"]
    body := (.seq (.callAssign "res" "Pointer_item_lock_held" [(.var "self"), (.var "index")]) (.ret (.var "res"))) }

def c_Modules__ctypes__ctypes_c_Pointer_item_L5617_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_index : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_item_L5617_fn [a_self, a_index] h = (defaultCEnv "Pointer_item_lock_held" [a_self, a_index] h).1

theorem c_Modules__ctypes__ctypes_c_Pointer_item_L5617_thm : c_Modules__ctypes__ctypes_c_Pointer_item_L5617_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_item_L5617_spec c_Modules__ctypes__ctypes_c_Pointer_item_L5617_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5673-5680` (`Pointer_ass_item`). -/
def c_Modules__ctypes__ctypes_c_Pointer_ass_item_L5673_fn : CFunc :=
  { name := "Pointer_ass_item"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5673
    lineEnd := 5680
    params := ["self", "index", "value"]
    body := (.seq (.callAssign "res" "Pointer_ass_item_lock_held" [(.var "self"), (.var "index"), (.var "value")]) (.ret (.var "res"))) }

def c_Modules__ctypes__ctypes_c_Pointer_ass_item_L5673_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_index : CVal) (a_value : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_ass_item_L5673_fn [a_self, a_index, a_value] h = (defaultCEnv "Pointer_ass_item_lock_held" [a_self, a_index, a_value] h).1

theorem c_Modules__ctypes__ctypes_c_Pointer_ass_item_L5673_thm : c_Modules__ctypes__ctypes_c_Pointer_ass_item_L5673_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_ass_item_L5673_spec c_Modules__ctypes__ctypes_c_Pointer_ass_item_L5673_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5704-5711` (`Pointer_get_contents`). -/
def c_Modules__ctypes__ctypes_c_Pointer_get_contents_L5704_fn : CFunc :=
  { name := "Pointer_get_contents"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5704
    lineEnd := 5711
    params := ["self", "closure"]
    body := (.seq (.callAssign "res" "Pointer_get_contents_lock_held" [(.var "self"), (.var "closure")]) (.ret (.var "res"))) }

def c_Modules__ctypes__ctypes_c_Pointer_get_contents_L5704_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_closure : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_get_contents_L5704_fn [a_self, a_closure] h = (defaultCEnv "Pointer_get_contents_lock_held" [a_self, a_closure] h).1

theorem c_Modules__ctypes__ctypes_c_Pointer_get_contents_L5704_thm : c_Modules__ctypes__ctypes_c_Pointer_get_contents_L5704_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_get_contents_L5704_spec c_Modules__ctypes__ctypes_c_Pointer_get_contents_L5704_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5762-5774` (`Pointer_set_contents`). -/
def c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_fn : CFunc :=
  { name := "Pointer_set_contents"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5762
    lineEnd := 5774
    params := ["op", "value", "closure"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Pointer does not support item deletion")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "Pointer_set_contents_lock_held" [(.var "op"), (.var "value"), (.var "closure")]) (.ret (.var "res")))) }

def c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_value : CVal) (a_closure : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_fn [a_op, a_value, a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_fn [a_op, a_value, a_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_fn [a_op, a_value, a_closure] h = (defaultCEnv "Pointer_set_contents_lock_held" [a_op, a_value, a_closure] h).1))

theorem c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_thm : c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_spec c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5783-5791` (`Pointer_init`). -/
def c_Modules__ctypes__ctypes_c_Pointer_init_L5783_fn : CFunc :=
  { name := "Pointer_init"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5783
    lineEnd := 5791
    params := ["self", "args", "kw"]
    body := (.seq (.assignLocal "value" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "POINTER"), (.int 0), (.int 1), (.unop .addr (.var "value"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "Pointer_set_contents" [(.var "self"), (.var "value"), (.int 0)]))))) }

def c_Modules__ctypes__ctypes_c_Pointer_init_L5783_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kw : CVal),
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "POINTER"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h).1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_init_L5783_fn [a_self, a_args, a_kw] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "POINTER"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h).1)).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_init_L5783_fn [a_self, a_args, a_kw] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "POINTER"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h).1)).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_init_L5783_fn [a_self, a_args, a_kw] h = (defaultCEnv "Pointer_set_contents" [a_self, (CVal.int 0), (CVal.int 0)] (defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "POINTER"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h).2).1))

theorem c_Modules__ctypes__ctypes_c_Pointer_init_L5783_thm : c_Modules__ctypes__ctypes_c_Pointer_init_L5783_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_init_L5783_spec c_Modules__ctypes__ctypes_c_Pointer_init_L5783_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:5985-5992` (`Pointer_bool`). -/
def c_Modules__ctypes__ctypes_c_Pointer_bool_L5985_fn : CFunc :=
  { name := "Pointer_bool"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5985
    lineEnd := 5992
    params := ["self"]
    body := (.seq (.assignLocal "res" (.binop .ne (.unop .deref (.field (.var "self") "b_ptr")) (.int 0))) (.ret (.var "res"))) }

def c_Modules__ctypes__ctypes_c_Pointer_bool_L5985_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_bool_L5985_fn [(CVal.ptr o_self)] h = (evalBinOp .ne (evalUnOp .deref (h.fields o_self "b_ptr")) (CVal.int 0))

theorem c_Modules__ctypes__ctypes_c_Pointer_bool_L5985_thm : c_Modules__ctypes__ctypes_c_Pointer_bool_L5985_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_bool_L5985_spec c_Modules__ctypes__ctypes_c_Pointer_bool_L5985_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:6117-6125` (`string_at`). -/
def c_Modules__ctypes__ctypes_c_string_at_L6117_fn : CFunc :=
  { name := "string_at"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 6117
    lineEnd := 6125
    params := ["ptr", "size"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "ctypes.string_at"), (.str "ni"), (.var "ptr"), (.var "size")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "size") (.unop .neg (.int 1))) (.ret (.call "PyBytes_FromStringAndSize" [(.var "ptr"), (.call "strlen" [(.var "ptr")])])) .nop) (.ret (.call "PyBytes_FromStringAndSize" [(.var "ptr"), (.var "size")])))) }

def c_Modules__ctypes__ctypes_c_string_at_L6117_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.string_at"), (CVal.str "ni"), a_ptr, a_size] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_string_at_L6117_fn [a_ptr, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.string_at"), (CVal.str "ni"), a_ptr, a_size] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_size (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_string_at_L6117_fn [a_ptr, a_size] h = (defaultCEnv "PyBytes_FromStringAndSize" [a_ptr, (defaultCEnv "strlen" [a_ptr] (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.string_at"), (CVal.str "ni"), a_ptr, a_size] h).2).1] (defaultCEnv "strlen" [a_ptr] (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.string_at"), (CVal.str "ni"), a_ptr, a_size] h).2).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.string_at"), (CVal.str "ni"), a_ptr, a_size] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_size (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_string_at_L6117_fn [a_ptr, a_size] h = (defaultCEnv "PyBytes_FromStringAndSize" [a_ptr, a_size] (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.string_at"), (CVal.str "ni"), a_ptr, a_size] h).2).1))

theorem c_Modules__ctypes__ctypes_c_string_at_L6117_thm : c_Modules__ctypes__ctypes_c_string_at_L6117_spec := by unfold c_Modules__ctypes__ctypes_c_string_at_L6117_spec c_Modules__ctypes__ctypes_c_string_at_L6117_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:6221-6228` (`cast`). -/
def c_Modules__ctypes__ctypes_c_cast_L6221_fn : CFunc :=
  { name := "cast"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 6221
    lineEnd := 6228
    params := ["ptr", "src", "ctype"]
    body := (.seq (.callAssign "res" "cast_lock_held" [(.var "ptr"), (.var "src"), (.var "ctype")]) (.ret (.var "res"))) }

def c_Modules__ctypes__ctypes_c_cast_L6221_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_src : CVal) (a_ctype : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_cast_L6221_fn [a_ptr, a_src, a_ctype] h = (defaultCEnv "cast_lock_held" [a_ptr, a_src, a_ctype] h).1

theorem c_Modules__ctypes__ctypes_c_cast_L6221_thm : c_Modules__ctypes__ctypes_c_cast_L6221_spec := by unfold c_Modules__ctypes__ctypes_c_cast_L6221_spec c_Modules__ctypes__ctypes_c_cast_L6221_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:6231-6240` (`wstring_at`). -/
def c_Modules__ctypes__ctypes_c_wstring_at_L6231_fn : CFunc :=
  { name := "wstring_at"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 6231
    lineEnd := 6240
    params := ["ptr", "size"]
    body := (.seq (.assignLocal "ssize" (.var "size")) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "ctypes.wstring_at"), (.str "nn"), (.var "ptr"), (.var "ssize")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "ssize") (.unop .neg (.int 1))) (.callAssign "ssize" "wcslen" [(.var "ptr")]) .nop) (.ret (.call "PyUnicode_FromWideChar" [(.var "ptr"), (.var "ssize")]))))) }

def c_Modules__ctypes__ctypes_c_wstring_at_L6231_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.wstring_at"), (CVal.str "nn"), a_ptr, a_size] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_wstring_at_L6231_fn [a_ptr, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.wstring_at"), (CVal.str "nn"), a_ptr, a_size] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_size (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_wstring_at_L6231_fn [a_ptr, a_size] h = (defaultCEnv "PyUnicode_FromWideChar" [a_ptr, (defaultCEnv "wcslen" [a_ptr] (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.wstring_at"), (CVal.str "nn"), a_ptr, a_size] h).2).1] (defaultCEnv "wcslen" [a_ptr] (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.wstring_at"), (CVal.str "nn"), a_ptr, a_size] h).2).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.wstring_at"), (CVal.str "nn"), a_ptr, a_size] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_size (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_wstring_at_L6231_fn [a_ptr, a_size] h = (defaultCEnv "PyUnicode_FromWideChar" [a_ptr, a_size] (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.wstring_at"), (CVal.str "nn"), a_ptr, a_size] h).2).1))

theorem c_Modules__ctypes__ctypes_c_wstring_at_L6231_thm : c_Modules__ctypes__ctypes_c_wstring_at_L6231_spec := by unfold c_Modules__ctypes__ctypes_c_wstring_at_L6231_spec c_Modules__ctypes__ctypes_c_wstring_at_L6231_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:6533-6536` (`module_free`). -/
def c_Modules__ctypes__ctypes_c_module_free_L6533_fn : CFunc :=
  { name := "module_free"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 6533
    lineEnd := 6536
    params := ["module"]
    body := (.exprStmt (.call "module_clear" [(.var "module")])) }

def c_Modules__ctypes__ctypes_c_module_free_L6533_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules__ctypes__ctypes_c_module_free_L6533_fn [a_module] h).fields = ((defaultCEnv "module_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules__ctypes__ctypes_c_module_free_L6533_fn [a_module] h).exc = ((defaultCEnv "module_clear" [a_module] h).2).exc

theorem c_Modules__ctypes__ctypes_c_module_free_L6533_thm : c_Modules__ctypes__ctypes_c_module_free_L6533_spec := by unfold c_Modules__ctypes__ctypes_c_module_free_L6533_spec c_Modules__ctypes__ctypes_c_module_free_L6533_fn; c_wp

/-- Mirror of `Python/codegen.c:110-115` (`_Py_CArray_Init`). -/
def c_Python_codegen_c__Py_CArray_Init_L110_fn : CFunc :=
  { name := "_Py_CArray_Init"
    pyFile := "Python/codegen.c"
    lineStart := 110
    lineEnd := 115
    params := ["array", "item_size", "initial_num_entries"]
    body := (.seq (.exprStmt (.call "memset" [(.var "array"), (.int 0), (.opaque "sizeof__Py_c_array_t" [])])) (.seq (.assignField (.var "array") "item_size" (.var "item_size")) (.seq (.assignField (.var "array") "initial_num_entries" (.var "initial_num_entries")) (.ret (.int 0))))) }

def c_Python_codegen_c__Py_CArray_Init_L110_spec : Prop :=
  ∀ (h : CHeap) (o_array : Nat) (a_item_size : CVal) (a_initial_num_entries : CVal),
    callCFuncRet c_Python_codegen_c__Py_CArray_Init_L110_fn [(CVal.ptr o_array), a_item_size, a_initial_num_entries] h = (CVal.int 0)

theorem c_Python_codegen_c__Py_CArray_Init_L110_thm : c_Python_codegen_c__Py_CArray_Init_L110_spec := by unfold c_Python_codegen_c__Py_CArray_Init_L110_spec c_Python_codegen_c__Py_CArray_Init_L110_fn; c_wp

/-- Mirror of `Python/codegen.c:260-273` (`codegen_addop_i`). -/
def c_Python_codegen_c_codegen_addop_i_L260_fn : CFunc :=
  { name := "codegen_addop_i"
    pyFile := "Python/codegen.c"
    lineStart := 260
    lineEnd := 273
    params := ["seq", "opcode", "oparg", "loc"]
    body := (.seq (.assignLocal "oparg_" (.var "oparg")) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 76)) (.binop .eq (.var "opcode") (.int 74))) (.binop .eq (.var "opcode") (.int 75))))])) (.ret (.call "_PyInstructionSequence_Addop" [(.var "seq"), (.var "opcode"), (.var "oparg_"), (.var "loc")])))) }

def c_Python_codegen_c_codegen_addop_i_L260_spec : Prop :=
  ∀ (h : CHeap) (a_seq : CVal) (a_opcode : CVal) (a_oparg : CVal) (a_loc : CVal),
    callCFuncRet c_Python_codegen_c_codegen_addop_i_L260_fn [a_seq, a_opcode, a_oparg, a_loc] h = (defaultCEnv "_PyInstructionSequence_Addop" [a_seq, a_opcode, a_oparg, a_loc] h).1

theorem c_Python_codegen_c_codegen_addop_i_L260_thm : c_Python_codegen_c_codegen_addop_i_L260_spec := by unfold c_Python_codegen_c_codegen_addop_i_L260_spec c_Python_codegen_c_codegen_addop_i_L260_fn; c_wp

/-- Mirror of `Python/codegen.c:282-287` (`codegen_addop_noarg`). -/
def c_Python_codegen_c_codegen_addop_noarg_L282_fn : CFunc :=
  { name := "codegen_addop_noarg"
    pyFile := "Python/codegen.c"
    lineStart := 282
    lineEnd := 287
    params := ["seq", "opcode", "loc"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 1)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 76)) (.binop .eq (.var "opcode") (.int 74))) (.binop .eq (.var "opcode") (.int 75))))])) (.ret (.call "_PyInstructionSequence_Addop" [(.var "seq"), (.var "opcode"), (.int 0), (.var "loc")])))) }

def c_Python_codegen_c_codegen_addop_noarg_L282_spec : Prop :=
  ∀ (h : CHeap) (a_seq : CVal) (i_opcode : Int) (a_loc : CVal),
    callCFuncRet c_Python_codegen_c_codegen_addop_noarg_L282_fn [a_seq, (CVal.int i_opcode), a_loc] h = (defaultCEnv "_PyInstructionSequence_Addop" [a_seq, (CVal.int i_opcode), (CVal.int 0), a_loc] h).1

theorem c_Python_codegen_c_codegen_addop_noarg_L282_thm : c_Python_codegen_c_codegen_addop_noarg_L282_spec := by unfold c_Python_codegen_c_codegen_addop_noarg_L282_spec c_Python_codegen_c_codegen_addop_noarg_L282_fn; c_wp

/-- Mirror of `Python/codegen.c:313-321` (`codegen_addop_load_const_new`). -/
def c_Python_codegen_c_codegen_addop_load_const_new_L313_fn : CFunc :=
  { name := "codegen_addop_load_const_new"
    pyFile := "Python/codegen.c"
    lineStart := 313
    lineEnd := 321
    params := ["c", "loc", "o"]
    body := (.seq (.ifElse (.binop .eq (.var "o") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "codegen_addop_load_const" [(.var "c"), (.var "loc"), (.var "o")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "o")])) (.ret (.var "ret"))))) }

def c_Python_codegen_c_codegen_addop_load_const_new_L313_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal) (o_o : Nat),
    (((evalBinOp .eq (CVal.ptr o_o) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_addop_load_const_new_L313_fn [a_c, a_loc, (CVal.ptr o_o)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.ptr o_o) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_addop_load_const_new_L313_fn [a_c, a_loc, (CVal.ptr o_o)] h = (defaultCEnv "codegen_addop_load_const" [a_c, a_loc, (CVal.ptr o_o)] h).1))

theorem c_Python_codegen_c_codegen_addop_load_const_new_L313_thm : c_Python_codegen_c_codegen_addop_load_const_new_L313_spec := by unfold c_Python_codegen_c_codegen_addop_load_const_new_L313_spec c_Python_codegen_c_codegen_addop_load_const_new_L313_fn; c_wp

/-- Mirror of `Python/codegen.c:421-428` (`codegen_addop_j`). -/
def c_Python_codegen_c_codegen_addop_j_L421_fn : CFunc :=
  { name := "codegen_addop_j"
    pyFile := "Python/codegen.c"
    lineStart := 421
    lineEnd := 428
    params := ["seq", "loc", "opcode", "target"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .eq (.field (.var "target") "id") (.field (.opaque "compound_lit" []) "id")))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.var "opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 264)) (.binop .eq (.var "opcode") (.int 265))) (.binop .eq (.var "opcode") (.int 263))))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 76)) (.binop .eq (.var "opcode") (.int 74))) (.binop .eq (.var "opcode") (.int 75))))])) (.ret (.call "_PyInstructionSequence_Addop" [(.var "seq"), (.var "opcode"), (.field (.var "target") "id"), (.var "loc")]))))) }

def c_Python_codegen_c_codegen_addop_j_L421_spec : Prop :=
  ∀ (h : CHeap) (a_seq : CVal) (a_loc : CVal) (i_opcode : Int) (o_target : Nat),
    callCFuncRet c_Python_codegen_c_codegen_addop_j_L421_fn [a_seq, a_loc, (CVal.int i_opcode), (CVal.ptr o_target)] h = (defaultCEnv "_PyInstructionSequence_Addop" [a_seq, (CVal.int i_opcode), (h.fields o_target "id"), a_loc] h).1

theorem c_Python_codegen_c_codegen_addop_j_L421_thm : c_Python_codegen_c_codegen_addop_j_L421_spec := by unfold c_Python_codegen_c_codegen_addop_j_L421_spec c_Python_codegen_c_codegen_addop_j_L421_fn; c_wp

/-- Mirror of `Python/codegen.c:2906-2914` (`codegen_validate_lazy_import`). -/
def c_Python_codegen_c_codegen_validate_lazy_import_L2906_fn : CFunc :=
  { name := "codegen_validate_lazy_import"
    pyFile := "Python/codegen.c"
    lineStart := 2906
    lineEnd := 2914
    params := ["c", "loc"]
    body := (.seq (.ifElse (.binop .ne (.call "_PyCompile_ScopeType" [(.var "c")]) (.var "COMPILE_SCOPE_MODULE")) (.ret (.call "_PyCompile_Error" [(.var "c"), (.var "loc"), (.str "lazy imports only allowed in module scope")])) .nop) (.ret (.int 0))) }

def c_Python_codegen_c_codegen_validate_lazy_import_L2906_spec : Prop :=
  ∀ (h : CHeap) (a_c : CVal) (a_loc : CVal),
    (((evalBinOp .ne (defaultCEnv "_PyCompile_ScopeType" [a_c] h).1 CVal.null)).truthy = true → (callCFuncRet c_Python_codegen_c_codegen_validate_lazy_import_L2906_fn [a_c, a_loc] h = (defaultCEnv "_PyCompile_Error" [a_c, a_loc, (CVal.str "lazy imports only allowed in module scope")] (defaultCEnv "_PyCompile_ScopeType" [a_c] h).2).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_PyCompile_ScopeType" [a_c] h).1 CVal.null)).truthy = false → (callCFuncRet c_Python_codegen_c_codegen_validate_lazy_import_L2906_fn [a_c, a_loc] h = (CVal.int 0)))

theorem c_Python_codegen_c_codegen_validate_lazy_import_L2906_thm : c_Python_codegen_c_codegen_validate_lazy_import_L2906_spec := by unfold c_Python_codegen_c_codegen_validate_lazy_import_L2906_spec c_Python_codegen_c_codegen_validate_lazy_import_L2906_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-ctypes-ctypes-c-KeepRef-L3012"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["KeepRef"]
    statement := "KeepRef satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:3012-3019"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_KeepRef_L3012_spec
    thm := some ``c_Modules__ctypes__ctypes_c_KeepRef_L3012_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCData-nohash-L3145"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCData_nohash"]
    statement := "PyCData_nohash satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:3145-3149"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCData_nohash_L3145_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-PyCData-ctypes-from-outparam-impl-L3234"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_PyCData___ctypes_from_outparam___impl"]
    statement := "_ctypes_PyCData___ctypes_from_outparam___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:3234-3238"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_PyCData___ctypes_from_outparam___impl_L3234_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_PyCData___ctypes_from_outparam___impl_L3234_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-simple-instance-L3388"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_simple_instance"]
    statement := "_ctypes_simple_instance satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3388-3396"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_simple_instance_L3388_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCData-set-L3547"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCData_set"]
    statement := "PyCData_set satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3547-3571"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCData_set_L3547_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCData_set_L3547_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-GenericPyCData-new-L3576"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["GenericPyCData_new"]
    statement := "GenericPyCData_new satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:3576-3580"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_GenericPyCData_new_L3576_spec
    thm := some ``c_Modules__ctypes__ctypes_c_GenericPyCData_new_L3576_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-atomic-xgetref-L3638"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["atomic_xgetref"]
    statement := "atomic_xgetref satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:3638-3655"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_atomic_xgetref_L3638_spec
    thm := some ``c_Modules__ctypes__ctypes_c_atomic_xgetref_L3638_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-CFuncPtr-errcheck-set-impl-L3670"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_CFuncPtr_errcheck_set_impl"]
    statement := "_ctypes_CFuncPtr_errcheck_set_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3670-3681"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_set_impl_L3670_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-CFuncPtr-errcheck-get-impl-L3692"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_CFuncPtr_errcheck_get_impl"]
    statement := "_ctypes_CFuncPtr_errcheck_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3692-3699"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_CFuncPtr_errcheck_get_impl_L3692_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCFuncPtr-repr-L4792"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCFuncPtr_repr"]
    statement := "PyCFuncPtr_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:4792-4805"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCFuncPtr_repr_L4792_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCFuncPtr_repr_L4792_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCFuncPtr-bool-L4808"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCFuncPtr_bool"]
    statement := "PyCFuncPtr_bool satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:4808-4816"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCFuncPtr_bool_L4808_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCFuncPtr_bool_L4808_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Array-item-L5049"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Array_item"]
    statement := "Array_item satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5049-5056"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Array_item_L5049_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Array_item_L5049_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Array-subscript-L5178"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Array_subscript"]
    statement := "Array_subscript satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5178-5185"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Array_subscript_L5178_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Array_subscript_L5178_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Array-ass-item-L5223"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Array_ass_item"]
    statement := "Array_ass_item satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5223-5230"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Array_ass_item_L5223_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Array_ass_item_L5223_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Array-ass-subscript-L5291"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Array_ass_subscript"]
    statement := "Array_ass_subscript satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5291-5298"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Array_ass_subscript_L5291_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Array_ass_subscript_L5291_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Array-length-L5302"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Array_length"]
    statement := "Array_length satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5302-5306"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Array_length_L5302_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Array_length_L5302_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Simple-init-L5451"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Simple_init"]
    statement := "Simple_init satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5451-5459"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Simple_init_L5451_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Simple_init_L5451_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Simple-from-outparm-impl-L5498"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Simple_from_outparm_impl"]
    statement := "Simple_from_outparm_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5498-5507"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Simple_from_outparm_impl_L5498_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Simple-bool-L5515"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Simple_bool"]
    statement := "Simple_bool satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5515-5523"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Simple_bool_L5515_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Simple_bool_L5515_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-item-L5617"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_item"]
    statement := "Pointer_item satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5617-5624"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_item_L5617_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_item_L5617_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-ass-item-L5673"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_ass_item"]
    statement := "Pointer_ass_item satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5673-5680"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_ass_item_L5673_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_ass_item_L5673_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-get-contents-L5704"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_get_contents"]
    statement := "Pointer_get_contents satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5704-5711"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_get_contents_L5704_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_get_contents_L5704_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-set-contents-L5762"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_set_contents"]
    statement := "Pointer_set_contents satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5762-5774"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_set_contents_L5762_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-init-L5783"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_init"]
    statement := "Pointer_init satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5783-5791"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_init_L5783_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_init_L5783_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-bool-L5985"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_bool"]
    statement := "Pointer_bool satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:5985-5992"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_bool_L5985_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_bool_L5985_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-string-at-L6117"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["string_at"]
    statement := "string_at satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:6117-6125"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_string_at_L6117_spec
    thm := some ``c_Modules__ctypes__ctypes_c_string_at_L6117_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-cast-L6221"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["cast"]
    statement := "cast satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:6221-6228"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_cast_L6221_spec
    thm := some ``c_Modules__ctypes__ctypes_c_cast_L6221_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-wstring-at-L6231"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["wstring_at"]
    statement := "wstring_at satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:6231-6240"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_wstring_at_L6231_spec
    thm := some ``c_Modules__ctypes__ctypes_c_wstring_at_L6231_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-module-free-L6533"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["module_free"]
    statement := "module_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:6533-6536"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_module_free_L6533_spec
    thm := some ``c_Modules__ctypes__ctypes_c_module_free_L6533_thm },
  { id := "c-wp-Python-codegen-c-Py-CArray-Init-L110"
    pyFile := "Python/codegen.c"
    pyFns := ["_Py_CArray_Init"]
    statement := "_Py_CArray_Init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:110-115"
    status := .proven
    prop := ``c_Python_codegen_c__Py_CArray_Init_L110_spec
    thm := some ``c_Python_codegen_c__Py_CArray_Init_L110_thm },
  { id := "c-wp-Python-codegen-c-codegen-addop-i-L260"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_addop_i"]
    statement := "codegen_addop_i satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:260-273"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_addop_i_L260_spec
    thm := some ``c_Python_codegen_c_codegen_addop_i_L260_thm },
  { id := "c-wp-Python-codegen-c-codegen-addop-noarg-L282"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_addop_noarg"]
    statement := "codegen_addop_noarg satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:282-287"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_addop_noarg_L282_spec
    thm := some ``c_Python_codegen_c_codegen_addop_noarg_L282_thm },
  { id := "c-wp-Python-codegen-c-codegen-addop-load-const-new-L313"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_addop_load_const_new"]
    statement := "codegen_addop_load_const_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:313-321"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_addop_load_const_new_L313_spec
    thm := some ``c_Python_codegen_c_codegen_addop_load_const_new_L313_thm },
  { id := "c-wp-Python-codegen-c-codegen-addop-j-L421"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_addop_j"]
    statement := "codegen_addop_j satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/codegen.c:421-428"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_addop_j_L421_spec
    thm := some ``c_Python_codegen_c_codegen_addop_j_L421_thm },
  { id := "c-wp-Python-codegen-c-codegen-validate-lazy-import-L2906"
    pyFile := "Python/codegen.c"
    pyFns := ["codegen_validate_lazy_import"]
    statement := "codegen_validate_lazy_import satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/codegen.c:2906-2914"
    status := .proven
    prop := ``c_Python_codegen_c_codegen_validate_lazy_import_L2906_spec
    thm := some ``c_Python_codegen_c_codegen_validate_lazy_import_L2906_thm }
]

end PyLean.CWP.CWave15c
