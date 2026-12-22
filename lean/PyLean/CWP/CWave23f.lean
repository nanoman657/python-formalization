import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave23f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_ctypes/_ctypes.c:5188-5220` (`Array_ass_item_lock_held`). -/
def c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_fn : CFunc :=
  { name := "Array_ass_item_lock_held"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5188
    lineEnd := 5220
    params := ["myself", "index", "value"]
    body := (.seq (.assignLocal "self" (.var "myself")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Array does not support item deletion")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "myself"), (.unop .addr (.var "stginfo"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .or (.binop .lt (.var "index") (.int 0)) (.binop .ge (.var "index") (.field (.var "stginfo") "length"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_IndexError"), (.str "invalid index")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "size" (.binop .div (.field (.var "stginfo") "size") (.field (.var "stginfo") "length"))) (.seq (.assignLocal "offset" (.binop .mul (.var "index") (.var "size"))) (.seq (.assignLocal "ptr" (.binop .add (.field (.var "self") "b_ptr") (.var "offset"))) (.ret (.call "PyCData_set" [(.var "st"), (.var "myself"), (.field (.var "stginfo") "proto"), (.field (.var "stginfo") "setfunc"), (.var "value"), (.var "index"), (.var "size")]))))))))))) }

def c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_spec : Prop :=
  ∀ (h : CHeap) (o_myself : Nat) (a_index : CVal) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_fn [(CVal.ptr o_myself), a_index, a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_fn [(CVal.ptr o_myself), a_index, a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_fn [(CVal.ptr o_myself), a_index, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .lt a_index (CVal.int 0)) (evalBinOp .ge a_index (fieldVal s_4.2 CVal.null "length")))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_fn [(CVal.ptr o_myself), a_index, a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_fn [(CVal.ptr o_myself), a_index, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyCData_set" [s_3.1, (CVal.ptr o_myself), (fieldVal s_4.2 CVal.null "proto"), (fieldVal s_4.2 CVal.null "setfunc"), a_value, a_index, (evalBinOp .div (fieldVal s_4.2 CVal.null "size") (fieldVal s_4.2 CVal.null "length"))] s_4.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .lt a_index (CVal.int 0)) (evalBinOp .ge a_index (fieldVal s_4.2 CVal.null "length")))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_fn [(CVal.ptr o_myself), a_index, a_value] h = s_5.1)))

theorem c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_thm : c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_spec := by unfold c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_spec c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:5422-5447` (`_ctypes_Simple_value_set_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_fn : CFunc :=
  { name := "_ctypes_Simple_value_set_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5422
    lineEnd := 5447
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "can't delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "self"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "result" "setfunc" [(.field (.var "self") "b_ptr"), (.var "value"), (.field (.var "info") "size")]) (.seq (.ifElse (.unop .not (.var "result")) (.ret (.unop .neg (.int 1))) .nop) (.ret (.call "KeepRef" [(.var "self"), (.int 0), (.var "result")]))))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "setfunc" [(s_4.2.fields o_self "b_ptr"), a_value, (fieldVal s_4.2 CVal.null "size")] s_4.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_5.1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "setfunc" [(s_4.2.fields o_self "b_ptr"), a_value, (fieldVal s_4.2 CVal.null "size")] s_4.2; let s_6 := defaultCEnv "KeepRef" [(CVal.ptr o_self), (CVal.int 0), s_5.1] s_5.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_fn [(CVal.ptr o_self), a_value] h = s_6.1)))

theorem c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_thm : c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_spec c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1295-1333` (`PyCPointerType_init`). -/
def c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_fn : CFunc :=
  { name := "PyCPointerType_init"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1295
    lineEnd := 1333
    params := ["self", "args", "kwds"]
    body := (.seq (.callAssign "typedict" "PyTuple_GetItem" [(.var "args"), (.int 2)]) (.seq (.ifElse (.unop .not (.var "typedict")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.callAssign "stginfo" "PyStgInfo_Init" [(.var "st"), (.var "self")]) (.seq (.ifElse (.unop .not (.var "stginfo")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "stginfo") "size" (.opaque "sizeof_void__" [])) (.seq (.assignField (.var "stginfo") "align" (.field (.field (.call "_ctypes_get_fielddesc" [(.str "P")]) "pffi_type") "alignment")) (.seq (.assignField (.var "stginfo") "length" (.int 1)) (.seq (.assignField (.var "stginfo") "ffi_type_pointer" (.var "ffi_type_pointer")) (.seq (.assignField (.var "stginfo") "paramfunc" (.var "PyCPointerType_paramfunc")) (.seq (.assignField (.var "stginfo") "flags" (.binop .bor (.field (.var "stginfo") "flags") (.int 256))) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "typedict"), (.unop .addr (.opaque "_Py_ID:_type_" [])), (.unop .addr (.var "proto"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "proto") (.seq (.ifElse (.binop .lt (.call "PyCPointerType_SetProto" [(.var "st"), (.var "self"), (.var "stginfo"), (.var "proto")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "proto")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "proto")]))) .nop) (.ret (.int 0))))))))))))))) }

def c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyTuple_GetItem" [a_args, (CVal.int 2)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_GetItem" [a_args, (CVal.int 2)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_Init" [s_3.1, a_self] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_GetItem" [a_args, (CVal.int 2)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_Init" [s_3.1, a_self] s_3.2; let s_5 := defaultCEnv "_ctypes_get_fielddesc" [(CVal.str "P")] (setFieldVal s_4.2 s_4.1 "size" (CVal.opaque "sizeof_void__" [])); let s_6 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:_type_" [])), (evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_5.2 s_4.1 "align" (fieldVal s_5.2 (fieldVal s_5.2 s_5.1 "pffi_type") "alignment")) s_4.1 "length" (CVal.int 1)) s_4.1 "ffi_type_pointer" CVal.null) s_4.1 "paramfunc" CVal.null) s_4.1 "flags" (evalBinOp .bor (fieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_5.2 s_4.1 "align" (fieldVal s_5.2 (fieldVal s_5.2 s_5.1 "pffi_type") "alignment")) s_4.1 "length" (CVal.int 1)) s_4.1 "ffi_type_pointer" CVal.null) s_4.1 "paramfunc" CVal.null) s_4.1 "flags") (CVal.int 256))); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_fn [a_self, a_args, a_kwds] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_GetItem" [a_args, (CVal.int 2)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_self] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_Init" [s_3.1, a_self] s_3.2; let s_5 := defaultCEnv "_ctypes_get_fielddesc" [(CVal.str "P")] (setFieldVal s_4.2 s_4.1 "size" (CVal.opaque "sizeof_void__" [])); let s_6 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:_type_" [])), (evalUnOp .addr CVal.null)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_5.2 s_4.1 "align" (fieldVal s_5.2 (fieldVal s_5.2 s_5.1 "pffi_type") "alignment")) s_4.1 "length" (CVal.int 1)) s_4.1 "ffi_type_pointer" CVal.null) s_4.1 "paramfunc" CVal.null) s_4.1 "flags" (evalBinOp .bor (fieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_5.2 s_4.1 "align" (fieldVal s_5.2 (fieldVal s_5.2 s_5.1 "pffi_type") "alignment")) s_4.1 "length" (CVal.int 1)) s_4.1 "ffi_type_pointer" CVal.null) s_4.1 "paramfunc" CVal.null) s_4.1 "flags") (CVal.int 256))); (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_fn [a_self, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_thm : c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_spec := by unfold c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_spec c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1345-1367` (`PyCPointerType_set_type_impl`). -/
def c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_fn : CFunc :=
  { name := "PyCPointerType_set_type_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1345
    lineEnd := 1367
    params := ["self", "cls", "type"]
    body := (.seq (.callAssign "st" "get_module_state_by_class" [(.var "cls")]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "self"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.var "info")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "abstract class")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PyCPointerType_SetProto" [(.var "st"), (.var "self"), (.var "info"), (.var "type")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_SetAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:_type_" [])), (.var "type")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_type : CVal),
    (let s_1 := defaultCEnv "get_module_state_by_class" [a_cls] h; let s_2 := defaultCEnv "PyStgInfo_FromType" [s_1.1, a_self, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_fn [a_self, a_cls, a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_module_state_by_class" [a_cls] h; let s_2 := defaultCEnv "PyStgInfo_FromType" [s_1.1, a_self, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_fn [a_self, a_cls, a_type] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_fn [a_self, a_cls, a_type] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_thm : c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_spec := by unfold c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_spec c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1488-1512` (`_ctypes_PyCArrayType_Type_raw_set_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_fn : CFunc :=
  { name := "_ctypes_PyCArrayType_Type_raw_set_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1488
    lineEnd := 1512
    params := ["self", "value"]
    body := (.seq (.ifElse (.binop .lt (.call "PyObject_GetBuffer" [(.var "value"), (.unop .addr (.var "view")), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "size" (.field (.var "view") "len")) (.seq (.assignLocal "ptr" (.field (.var "view") "buf")) (.seq (.ifElse (.binop .gt (.var "size") (.field (.var "self") "b_size")) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "byte string too long")])) .nop) (.seq (.exprStmt (.call "memcpy" [(.field (.var "self") "b_ptr"), (.var "ptr"), (.var "size")])) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.unop .neg (.int 1))))))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [a_value, (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_fn [(CVal.ptr o_self), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [a_value, (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (s_1.2.fields o_self "b_size"))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_fn [(CVal.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetBuffer" [a_value, (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (s_1.2.fields o_self "b_size"))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_fn [(CVal.ptr o_self), a_value] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_thm : c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_spec c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1534-1545` (`_ctypes_PyCArrayType_Type_value_get_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_fn (fuel : Nat) : CFunc :=
  { name := "_ctypes_PyCArrayType_Type_value_get_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1534
    lineEnd := 1545
    params := ["self"]
    body := (.seq (.assignLocal "ptr" (.field (.var "self") "b_ptr")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "self") "b_size")) (.seq (.ifElse (.binop .eq (.unop .deref (.binop .add (.var "ptr") (.int 1))) (.int 0)) .nop .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "res" "PyBytes_FromStringAndSize" [(.field (.var "self") "b_ptr"), (.var "i")]) (.ret (.var "res"))))) }

def c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_self "b_ptr"), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_self "b_size"))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_self "b_ptr"), (evalBinOp .add (CVal.int 0) (CVal.int 1))] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_self "b_size"))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add (h.fields o_self "b_ptr") (CVal.int 1))) (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_self "b_size"))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_self "b_ptr"), (evalBinOp .add (CVal.int 0) (CVal.int 1))] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_self "b_size"))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add (h.fields o_self "b_ptr") (CVal.int 1))) (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_self "b_size"))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_fn (fuel + 2)) [(CVal.ptr o_self)] h = s_1.1)))

theorem c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_thm : c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_spec c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1598-1610` (`WCharArray_get_value_lock_held`). -/
def c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_fn (fuel : Nat) : CFunc :=
  { name := "WCharArray_get_value_lock_held"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1598
    lineEnd := 1610
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "ptr" (.field (.var "self") "b_ptr")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .div (.field (.var "self") "b_size") (.opaque "sizeof_wchar_t" []))) (.seq (.ifElse (.binop .eq (.unop .deref (.binop .add (.var "ptr") (.int 1))) (.int 0)) .nop .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "res" "PyUnicode_FromWideChar" [(.field (.var "self") "b_ptr"), (.var "i")]) (.ret (.var "res")))))) }

def c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [(h.fields o_op "b_ptr"), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (h.fields o_op "b_size") (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_fn (fuel + 2)) [(CVal.ptr o_op)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [(h.fields o_op "b_ptr"), (evalBinOp .add (CVal.int 0) (CVal.int 1))] h; (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (h.fields o_op "b_size") (CVal.opaque "sizeof_wchar_t" [])))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add (h.fields o_op "b_ptr") (CVal.int 1))) (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (h.fields o_op "b_size") (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_fn (fuel + 2)) [(CVal.ptr o_op)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [(h.fields o_op "b_ptr"), (evalBinOp .add (CVal.int 0) (CVal.int 1))] h; (((evalBinOp .lt (CVal.int 0) (evalBinOp .div (h.fields o_op "b_size") (CVal.opaque "sizeof_wchar_t" [])))).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add (h.fields o_op "b_ptr") (CVal.int 1))) (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div (h.fields o_op "b_size") (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_fn (fuel + 2)) [(CVal.ptr o_op)] h = s_1.1)))

theorem c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_thm : c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_spec := by unfold c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_spec c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1623-1655` (`WCharArray_set_value_lock_held`). -/
def c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn : CFunc :=
  { name := "WCharArray_set_value_lock_held"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1623
    lineEnd := 1655
    params := ["op", "value"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "can't delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unicode string expected instead of %s instance"), (.field (.call "_Py_TYPE_impl" [(.var "value")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "size" (.binop .div (.field (.var "self") "b_size") (.opaque "sizeof_wchar_t" []))) (.seq (.callAssign "len" "PyUnicode_AsWideChar" [(.var "value"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .lt (.var "len") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .gt (.binop .sub (.var "len") (.int 1)) (.var "size")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "string too long")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "rc" "PyUnicode_AsWideChar" [(.var "value"), (.field (.var "self") "b_ptr"), (.var "size")]) (.ret (.ite (.binop .lt (.var "rc") (.int 0)) (.unop .neg (.int 1)) (.int 0)))))))))))) }

def c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn [(CVal.ptr o_op), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn [(CVal.ptr o_op), a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn [(CVal.ptr o_op), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn [(CVal.ptr o_op), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideChar" [a_value, (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn [(CVal.ptr o_op), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideChar" [a_value, (CVal.int 0), (CVal.int 0)] s_2.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub s_3.1 (CVal.int 1)) (evalBinOp .div (s_2.2.fields o_op "b_size") (CVal.opaque "sizeof_wchar_t" [])))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn [(CVal.ptr o_op), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn [(CVal.ptr o_op), a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideChar" [a_value, (CVal.int 0), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyUnicode_AsWideChar" [a_value, (s_3.2.fields o_op "b_ptr"), (evalBinOp .div (s_2.2.fields o_op "b_size") (CVal.opaque "sizeof_wchar_t" []))] s_3.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub s_3.1 (CVal.int 1)) (evalBinOp .div (s_2.2.fields o_op "b_size") (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn [(CVal.ptr o_op), a_value] h = (if ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy then ((evalUnOp .neg (CVal.int 1)), s_4.2) else ((CVal.int 0), s_4.2)).1)))

theorem c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_thm : c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_spec := by unfold c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_spec c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:1681-1696` (`add_getset`). -/
def c_Modules__ctypes__ctypes_c_add_getset_L1681_fn (fuel : Nat) : CFunc :=
  { name := "add_getset"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1681
    lineEnd := 1696
    params := ["type", "gsp"]
    body := (.seq (.assignLocal "dict" (.field (.var "type") "tp_dict")) (.seq (.seq .nop (.whileLoop fuel (.binop .ne (.field (.var "gsp") "name") (.int 0)) (.seq (.seq (.callAssign "descr" "PyDescr_NewGetSet" [(.var "type"), (.var "gsp")]) (.seq (.ifElse (.binop .eq (.var "descr") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "dict"), (.field (.var "gsp") "name"), (.var "descr")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "descr")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "Py_DECREF" [(.var "descr")]))))) (.assignLocal "gsp" (.binop .add (.var "gsp") (.int 1)))))) (.ret (.int 0)))) }

def c_Modules__ctypes__ctypes_c_add_getset_L1681_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_type : Nat) (o_gsp : Nat),
    (((evalBinOp .ne (h.fields o_gsp "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_add_getset_L1681_fn (fuel + 2)) [(CVal.ptr o_type), (CVal.ptr o_gsp)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyDescr_NewGetSet" [(CVal.ptr o_type), (CVal.ptr o_gsp)] h; (((evalBinOp .ne (h.fields o_gsp "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__ctypes__ctypes_c_add_getset_L1681_fn (fuel + 2)) [(CVal.ptr o_type), (CVal.ptr o_gsp)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDescr_NewGetSet" [(CVal.ptr o_type), (CVal.ptr o_gsp)] h; let s_2 := defaultCEnv "PyDict_SetItemString" [(h.fields o_type "tp_dict"), (s_1.2.fields o_gsp "name"), s_1.1] s_1.2; (((evalBinOp .ne (h.fields o_gsp "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__ctypes__ctypes_c_add_getset_L1681_fn (fuel + 2)) [(CVal.ptr o_type), (CVal.ptr o_gsp)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDescr_NewGetSet" [(CVal.ptr o_type), (CVal.ptr o_gsp)] h; let s_2 := defaultCEnv "PyDict_SetItemString" [(h.fields o_type "tp_dict"), (s_1.2.fields o_gsp "name"), s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; (((evalBinOp .ne (h.fields o_gsp "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 (evalBinOp .add (CVal.ptr o_gsp) (CVal.int 1)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_add_getset_L1681_fn (fuel + 2)) [(CVal.ptr o_type), (CVal.ptr o_gsp)] h = (CVal.int 0))))

theorem c_Modules__ctypes__ctypes_c_add_getset_L1681_thm : c_Modules__ctypes__ctypes_c_add_getset_L1681_spec := by unfold c_Modules__ctypes__ctypes_c_add_getset_L1681_spec c_Modules__ctypes__ctypes_c_add_getset_L1681_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:5469-5482` (`_ctypes_Simple_value_get_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_fn : CFunc :=
  { name := "_ctypes_Simple_value_get_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5469
    lineEnd := 5482
    params := ["self"]
    body := (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "self"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "res" "getfunc" [(.field (.var "self") "b_ptr"), (.field (.var "info") "size")]) (.ret (.var "res"))))))) }

def c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "getfunc" [(s_4.2.fields o_self "b_ptr"), (fieldVal s_4.2 CVal.null "size")] s_4.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_fn [(CVal.ptr o_self)] h = s_5.1)))

theorem c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_thm : c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_spec c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:5527-5545` (`Simple_repr`). -/
def c_Modules__ctypes__ctypes_c_Simple_repr_L5527_fn : CFunc :=
  { name := "Simple_repr"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5527
    lineEnd := 5545
    params := ["self"]
    body := (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .ne (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_base") (.field (.var "st") "Simple_Type")) (.ret (.call "PyUnicode_FromFormat" [(.str "<%s object at %p>"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name"), (.var "self")])) .nop) (.seq (.callAssign "val" "_ctypes_Simple_value_get" [(.var "self"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "val") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyUnicode_FromFormat" [(.str "%s(%R)"), (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name"), (.var "val")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "val")])) (.ret (.var "result")))))))) }

def c_Modules__ctypes__ctypes_c_Simple_repr_L5527_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_self] s_3.2; let s_5 := defaultCEnv "_Py_TYPE_impl" [a_self] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%s object at %p>"), (fieldVal s_5.2 s_5.1 "tp_name"), a_self] s_5.2; (((evalBinOp .ne (fieldVal s_4.2 s_4.1 "tp_base") (fieldVal s_4.2 s_3.1 "Simple_Type"))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Simple_repr_L5527_fn [a_self] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_self] s_3.2; let s_5 := defaultCEnv "_ctypes_Simple_value_get" [a_self, (CVal.int 0)] s_4.2; (((evalBinOp .ne (fieldVal s_4.2 s_4.1 "tp_base") (fieldVal s_4.2 s_3.1 "Simple_Type"))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Simple_repr_L5527_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_self] s_3.2; let s_5 := defaultCEnv "_ctypes_Simple_value_get" [a_self, (CVal.int 0)] s_4.2; let s_6 := defaultCEnv "_Py_TYPE_impl" [a_self] s_5.2; let s_7 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s(%R)"), (fieldVal s_6.2 s_6.1 "tp_name"), s_5.1] s_6.2; (((evalBinOp .ne (fieldVal s_4.2 s_4.1 "tp_base") (fieldVal s_4.2 s_3.1 "Simple_Type"))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Simple_repr_L5527_fn [a_self] h = s_7.1)))

theorem c_Modules__ctypes__ctypes_c_Simple_repr_L5527_thm : c_Modules__ctypes__ctypes_c_Simple_repr_L5527_spec := by unfold c_Modules__ctypes__ctypes_c_Simple_repr_L5527_spec c_Modules__ctypes__ctypes_c_Simple_repr_L5527_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:5577-5614` (`Pointer_item_lock_held`). -/
def c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_fn : CFunc :=
  { name := "Pointer_item_lock_held"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5577
    lineEnd := 5614
    params := ["myself", "index"]
    body := (.seq (.assignLocal "self" (.var "myself")) (.seq (.assignLocal "deref" (.unop .deref (.field (.var "self") "b_ptr"))) (.seq (.ifElse (.binop .eq (.var "deref") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "NULL pointer access")])) (.ret (.int 0))) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "myself")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "myself"), (.unop .addr (.var "stginfo"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "proto" (.field (.var "stginfo") "proto")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "proto"), (.unop .addr (.var "iteminfo"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "size" (.field (.var "iteminfo") "size")) (.seq (.assignLocal "offset" (.binop .mul (.var "index") (.field (.var "iteminfo") "size"))) (.ret (.call "PyCData_get" [(.var "st"), (.var "proto"), (.field (.var "stginfo") "getfunc"), (.var "myself"), (.var "index"), (.var "size"), (.binop .add (.var "deref") (.var "offset"))])))))))))))))) }

def c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_spec : Prop :=
  ∀ (h : CHeap) (o_myself : Nat) (a_index : CVal),
    (((evalBinOp .eq (evalUnOp .deref (h.fields o_myself "b_ptr")) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_fn [(CVal.ptr o_myself), a_index] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_fn [(CVal.ptr o_myself), a_index] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq (evalUnOp .deref (h.fields o_myself "b_ptr")) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_fn [(CVal.ptr o_myself), a_index] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyStgInfo_FromType" [s_3.1, (fieldVal s_4.2 CVal.null "proto"), (evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .eq (evalUnOp .deref (h.fields o_myself "b_ptr")) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_fn [(CVal.ptr o_myself), a_index] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyStgInfo_FromType" [s_3.1, (fieldVal s_4.2 CVal.null "proto"), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyCData_get" [s_3.1, (fieldVal s_4.2 CVal.null "proto"), (fieldVal s_5.2 CVal.null "getfunc"), (CVal.ptr o_myself), a_index, (fieldVal s_5.2 CVal.null "size"), (evalBinOp .add (evalUnOp .deref (h.fields o_myself "b_ptr")) (evalBinOp .mul a_index (fieldVal s_5.2 CVal.null "size")))] s_5.2; (((evalBinOp .eq (evalUnOp .deref (h.fields o_myself "b_ptr")) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_fn [(CVal.ptr o_myself), a_index] h = s_6.1)))

theorem c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_thm : c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_spec c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:5627-5670` (`Pointer_ass_item_lock_held`). -/
def c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn : CFunc :=
  { name := "Pointer_ass_item_lock_held"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5627
    lineEnd := 5670
    params := ["myself", "index", "value"]
    body := (.seq (.assignLocal "self" (.var "myself")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Pointer does not support item deletion")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "deref" (.unop .deref (.field (.var "self") "b_ptr"))) (.seq (.ifElse (.binop .eq (.var "deref") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "NULL pointer access")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "myself")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "myself"), (.unop .addr (.var "stginfo"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "proto" (.field (.var "stginfo") "proto")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "proto"), (.unop .addr (.var "iteminfo"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "size" (.field (.var "iteminfo") "size")) (.seq (.assignLocal "offset" (.binop .mul (.var "index") (.field (.var "iteminfo") "size"))) (.ret (.call "PyCData_set" [(.var "st"), (.var "myself"), (.var "proto"), (.field (.var "stginfo") "setfunc"), (.var "value"), (.var "index"), (.var "size")]))))))))))))))) }

def c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_spec : Prop :=
  ∀ (h : CHeap) (o_myself : Nat) (a_index : CVal) (a_value : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn [(CVal.ptr o_myself), a_index, a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn [(CVal.ptr o_myself), a_index, a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (h.fields o_myself "b_ptr")) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn [(CVal.ptr o_myself), a_index, a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn [(CVal.ptr o_myself), a_index, a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (h.fields o_myself "b_ptr")) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn [(CVal.ptr o_myself), a_index, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyStgInfo_FromType" [s_3.1, (fieldVal s_4.2 CVal.null "proto"), (evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (h.fields o_myself "b_ptr")) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn [(CVal.ptr o_myself), a_index, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_myself)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_myself), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyStgInfo_FromType" [s_3.1, (fieldVal s_4.2 CVal.null "proto"), (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyCData_set" [s_3.1, (CVal.ptr o_myself), (fieldVal s_4.2 CVal.null "proto"), (fieldVal s_5.2 CVal.null "setfunc"), a_value, a_index, (fieldVal s_5.2 CVal.null "size")] s_5.2; (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (h.fields o_myself "b_ptr")) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn [(CVal.ptr o_myself), a_index, a_value] h = s_6.1)))

theorem c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_thm : c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_spec c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:5683-5701` (`Pointer_get_contents_lock_held`). -/
def c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_fn : CFunc :=
  { name := "Pointer_get_contents_lock_held"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5683
    lineEnd := 5701
    params := ["self", "closure"]
    body := (.seq (.assignLocal "deref" (.unop .deref (.field (.var "self") "b_ptr"))) (.seq (.ifElse (.binop .eq (.var "deref") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "NULL pointer access")])) (.ret (.int 0))) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.call "_Py_TYPE_impl" [(.var "self")])])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromObject" [(.var "st"), (.var "self"), (.unop .addr (.var "stginfo"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "PyCData_FromBaseObj" [(.var "st"), (.field (.var "stginfo") "proto"), (.var "self"), (.int 0), (.var "deref")]))))))) }

def c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    (((evalBinOp .eq (evalUnOp .deref (h.fields o_self "b_ptr")) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_fn [(CVal.ptr o_self), a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_fn [(CVal.ptr o_self), a_closure] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq (evalUnOp .deref (h.fields o_self "b_ptr")) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_fn [(CVal.ptr o_self), a_closure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "get_module_state_by_def" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyStgInfo_FromObject" [s_3.1, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyCData_FromBaseObj" [s_3.1, (fieldVal s_4.2 CVal.null "proto"), (CVal.ptr o_self), (CVal.int 0), (evalUnOp .deref (h.fields o_self "b_ptr"))] s_4.2; (((evalBinOp .eq (evalUnOp .deref (h.fields o_self "b_ptr")) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_fn [(CVal.ptr o_self), a_closure] h = s_5.1)))

theorem c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_thm : c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_spec c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/_ctypes.c:5810-5825` (`copy_pointer_to_list_lock_held`). -/
def c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_fn (fuel : Nat) : CFunc :=
  { name := "copy_pointer_to_list_lock_held"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5810
    lineEnd := 5825
    params := ["myself", "np", "len", "start", "step"]
    body := (.seq (.seq (.exprStmt (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.callAssign "v" "Pointer_item_lock_held" [(.var "myself"), (.var "cur")]) (.seq (.ifElse (.unop .not (.var "v")) (.ret (.unop .neg (.int 1))) .nop) (.exprStmt (.call "PyList_SET_ITEM" [(.var "np"), (.var "i"), (.var "v")])))) (.exprStmt (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_myself : CVal) (a_np : CVal) (a_len : CVal) (a_start : CVal) (a_step : CVal),
    (((evalBinOp .lt CVal.null a_len)).truthy = false → (callCFuncRet (c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_fn (fuel + 2)) [a_myself, a_np, a_len, a_start, a_step] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "Pointer_item_lock_held" [a_myself, CVal.null] h; (((evalBinOp .lt CVal.null a_len)).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_fn (fuel + 2)) [a_myself, a_np, a_len, a_start, a_step] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_thm : c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_spec := by unfold c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_spec c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:814-824` (`PyMemoTable_Clear`). -/
def c_Modules__pickle_c_PyMemoTable_Clear_L814_fn (fuel : Nat) : CFunc :=
  { name := "PyMemoTable_Clear"
    pyFile := "Modules/_pickle.c"
    lineStart := 814
    lineEnd := 824
    params := ["self"]
    body := (.seq (.assignLocal "i" (.field (.var "self") "mt_allocated")) (.seq (.whileLoop fuel (.binop .ge (.binop .sub (.var "i") (.int 1)) (.int 0)) (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.index (.field (.var "self") "mt_table") (.var "i")) "me_key")]))) (.seq (.assignField (.var "self") "mt_used" (.int 0)) (.seq (.exprStmt (.call "memset" [(.field (.var "self") "mt_table"), (.int 0), (.binop .mul (.field (.var "self") "mt_allocated") (.opaque "sizeof_PyMemoEntry" []))])) (.ret (.int 0)))))) }

def c_Modules__pickle_c_PyMemoTable_Clear_L814_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (((evalBinOp .ge (evalBinOp .sub (h.fields o_self "mt_allocated") (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__pickle_c_PyMemoTable_Clear_L814_fn (fuel + 2)) [(CVal.ptr o_self)] h = (CVal.int 0)))

theorem c_Modules__pickle_c_PyMemoTable_Clear_L814_thm : c_Modules__pickle_c_PyMemoTable_Clear_L814_spec := by unfold c_Modules__pickle_c_PyMemoTable_Clear_L814_spec c_Modules__pickle_c_PyMemoTable_Clear_L814_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:1183-1207` (`_Pickler_SetProtocol`). -/
def c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn : CFunc :=
  { name := "_Pickler_SetProtocol"
    pyFile := "Modules/_pickle.c"
    lineStart := 1183
    lineEnd := 1207
    params := ["self", "protocol", "fix_imports"]
    body := (.seq (.ifElse (.binop .eq (.var "protocol") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "proto" (.int 5)) (.seq (.callAssign "proto" "PyLong_AsLong" [(.var "protocol")]) (.ifElse (.binop .lt (.var "proto") (.int 0)) (.seq (.ifElse (.binop .and (.binop .eq (.var "proto") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "proto" (.int 5))) (.ifElse (.binop .gt (.var "proto") (.int 5)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "pickle protocol must be <= %d"), (.int 5)])) (.ret (.unop .neg (.int 1)))) .nop)))) (.seq (.assignField (.var "self") "proto" (.var "proto")) (.seq (.assignField (.var "self") "bin" (.binop .gt (.var "proto") (.int 0))) (.seq (.assignField (.var "self") "fix_imports" (.binop .and (.var "fix_imports") (.binop .lt (.var "proto") (.int 3)))) (.ret (.int 0)))))) }

def c_Modules__pickle_c__Pickler_SetProtocol_L1183_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_protocol : CVal) (a_fix_imports : CVal),
    (((evalBinOp .eq a_protocol (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((callCFuncHeap c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h).fields o_self "proto" = (CVal.int 5) ∧ (callCFuncHeap c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h).fields o_self "bin" = (evalBinOp .gt (CVal.int 5) (CVal.int 0)) ∧ (callCFuncHeap c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h).fields o_self "fix_imports" = (evalBinOp .and a_fix_imports (evalBinOp .lt (CVal.int 5) (CVal.int 3))) ∧ (∀ f' : String, f' ≠ "bin" → f' ≠ "fix_imports" → f' ≠ "proto" → (callCFuncHeap c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyLong_AsLong" [a_protocol] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq a_protocol (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = true → (callCFuncRet c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsLong" [a_protocol] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq a_protocol (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → (callCFuncRet c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_AsLong" [a_protocol] h; (((evalBinOp .eq a_protocol (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 5))).truthy = true → ((callCFuncHeap c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h).exc.isSome = true ∧ callCFuncRet c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsLong" [a_protocol] h; (((evalBinOp .eq a_protocol (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 5))).truthy = false → (callCFuncRet c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn [(CVal.ptr o_self), a_protocol, a_fix_imports] h = (CVal.int 0))))

theorem c_Modules__pickle_c__Pickler_SetProtocol_L1183_thm : c_Modules__pickle_c__Pickler_SetProtocol_L1183_spec := by unfold c_Modules__pickle_c__Pickler_SetProtocol_L1183_spec c_Modules__pickle_c__Pickler_SetProtocol_L1183_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:1642-1659` (`_Unpickler_ResizeMemoList`). -/
def c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn (fuel : Nat) : CFunc :=
  { name := "_Unpickler_ResizeMemoList"
    pyFile := "Modules/_pickle.c"
    lineStart := 1642
    lineEnd := 1659
    params := ["self", "new_size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "new_size") (.field (.var "self") "memo_size"))])) (.seq (.assignLocal "memo_new" (.field (.var "self") "memo")) (.seq (.assignLocal "memo_new" (.ite (.binop .gt (.var "new_size") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_PyObject__" []))) (.int 0) (.call "PyMem_Realloc" [(.var "memo_new"), (.binop .mul (.var "new_size") (.opaque "sizeof_PyObject__" []))]))) (.seq (.ifElse (.binop .eq (.var "memo_new") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "self") "memo" (.var "memo_new")) (.seq (.seq (.assignLocal "i" (.field (.var "self") "memo_size")) (.whileLoop fuel (.binop .lt (.var "i") (.var "new_size")) (.seq (.assignIndex (.field (.var "self") "memo") (.var "i") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "self") "memo_size" (.var "new_size")) (.ret (.int 0))))))))) }

def c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_new_size : CVal),
    (let s_1 := defaultCEnv "PyMem_Realloc" [(h.fields o_self "memo"), (evalBinOp .mul a_new_size (CVal.opaque "sizeof_PyObject__" []))] h; (((evalBinOp .eq (if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn (fuel + 2)) [(CVal.ptr o_self), a_new_size] h).exc.isSome = true ∧ callCFuncRet (c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn (fuel + 2)) [(CVal.ptr o_self), a_new_size] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_Realloc" [(h.fields o_self "memo"), (evalBinOp .mul a_new_size (CVal.opaque "sizeof_PyObject__" []))] h; (((evalBinOp .eq (if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (((if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).2.setField o_self "memo" (if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1).fields o_self "memo_size") a_new_size)).truthy = false → ((callCFuncHeap (c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn (fuel + 2)) [(CVal.ptr o_self), a_new_size] h).fields o_self "memo" = (if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 ∧ (callCFuncHeap (c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn (fuel + 2)) [(CVal.ptr o_self), a_new_size] h).fields o_self "memo_size" = a_new_size ∧ (∀ f' : String, f' ≠ "memo" → f' ≠ "memo_size" → (callCFuncHeap (c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn (fuel + 2)) [(CVal.ptr o_self), a_new_size] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet (c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn (fuel + 2)) [(CVal.ptr o_self), a_new_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_Realloc" [(h.fields o_self "memo"), (evalBinOp .mul a_new_size (CVal.opaque "sizeof_PyObject__" []))] h; (((evalBinOp .eq (if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (((if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).2.setField o_self "memo" (if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1).fields o_self "memo_size") a_new_size)).truthy = true → ((evalBinOp .lt (evalBinOp .add (((if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).2.setField o_self "memo" (if ((evalBinOp .gt a_new_size (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_PyObject__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1).fields o_self "memo_size") (CVal.int 1)) a_new_size)).truthy = false → (callCFuncRet (c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn (fuel + 2)) [(CVal.ptr o_self), a_new_size] h = (CVal.int 0))))

theorem c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_thm : c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_spec := by unfold c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_spec c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:1752-1765` (`_Unpickler_MemoCleanup`). -/
def c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_fn (fuel : Nat) : CFunc :=
  { name := "_Unpickler_MemoCleanup"
    pyFile := "Modules/_pickle.c"
    lineStart := 1752
    lineEnd := 1765
    params := ["self", "replacement"]
    body := (.seq (.assignLocal "memo" (.field (.var "self") "memo")) (.seq (.assignField (.var "self") "memo" (.var "replacement")) (.seq (.ifElse (.binop .eq (.var "memo") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "i" (.field (.var "self") "memo_size")) (.seq (.whileLoop fuel (.binop .ge (.binop .sub (.var "i") (.int 1)) (.int 0)) (.exprStmt (.call "__cwp_Py_XDECREF" [(.index (.var "memo") (.var "i"))]))) (.exprStmt (.call "PyMem_Free" [(.var "memo")]))))))) }

def c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_replacement : CVal),
    (((evalBinOp .eq (h.fields o_self "memo") (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_fn (fuel + 2)) [(CVal.ptr o_self), a_replacement] h).fields o_self "memo" = a_replacement ∧ (∀ f' : String, f' ≠ "memo" → (callCFuncHeap (c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_fn (fuel + 2)) [(CVal.ptr o_self), a_replacement] h).fields o_self f' = h.fields o_self f') ∧ callCFuncRet (c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_fn (fuel + 2)) [(CVal.ptr o_self), a_replacement] h = CVal.void)) ∧
    (((evalBinOp .eq (h.fields o_self "memo") (CVal.int 0))).truthy = false → ((evalBinOp .ge (evalBinOp .sub ((h.setField o_self "memo" a_replacement).fields o_self "memo_size") (CVal.int 1)) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_fn (fuel + 2)) [(CVal.ptr o_self), a_replacement] h).fields o_self "memo" = a_replacement ∧ (∀ f' : String, f' ≠ "memo" → (callCFuncHeap (c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_fn (fuel + 2)) [(CVal.ptr o_self), a_replacement] h).fields o_self f' = h.fields o_self f')))

theorem c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_thm : c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_spec := by unfold c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_spec c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:2000-2003` (`get_dotted_path`). -/
def c_Modules__pickle_c_get_dotted_path_L2000_fn : CFunc :=
  { name := "get_dotted_path"
    pyFile := "Modules/_pickle.c"
    lineStart := 2000
    lineEnd := 2003
    params := ["name"]
    body := (.ret (.call "PyUnicode_Split" [(.var "name"), (.ite (.binop .lt (.int 46) (.int 128)) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.int 46))) (.unop .addr (.index (.opaque "_PyRuntime:static_objects.singletons.strings" []) (.binop .sub (.int 46) (.int 128))))), (.unop .neg (.int 1))])) }

def c_Modules__pickle_c_get_dotted_path_L2000_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (let s_1 := defaultCEnv "PyUnicode_Split" [a_name, (if ((evalBinOp .lt (CVal.int 46) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 46))), h) else ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 46) (CVal.int 128)))), h)).1, (evalUnOp .neg (CVal.int 1))] (if ((evalBinOp .lt (CVal.int 46) (CVal.int 128))).truthy then ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (CVal.int 46))), h) else ((evalUnOp .addr (indexVal h (CVal.opaque "_PyRuntime:static_objects.singletons.strings" []) (evalBinOp .sub (CVal.int 46) (CVal.int 128)))), h)).2; (callCFuncRet c_Modules__pickle_c_get_dotted_path_L2000_fn [a_name] h = s_1.1))

theorem c_Modules__pickle_c_get_dotted_path_L2000_thm : c_Modules__pickle_c_get_dotted_path_L2000_spec := by unfold c_Modules__pickle_c_get_dotted_path_L2000_spec c_Modules__pickle_c_get_dotted_path_L2000_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:2014-2034` (`mangle_dotted_path`). -/
def c_Modules__pickle_c_mangle_dotted_path_L2014_fn (fuel : Nat) : CFunc :=
  { name := "mangle_dotted_path"
    pyFile := "Modules/_pickle.c"
    lineStart := 2014
    lineEnd := 2034
    params := ["dotted_path"]
    body := (.seq (.assignLocal "rc" (.int 0)) (.seq (.callAssign "n" "__cwp_PyList_GET_SIZE" [(.var "dotted_path")]) (.seq (.seq (.assignLocal "i" (.binop .sub (.var "n") (.int 1))) (.whileLoop fuel (.binop .gt (.var "i") (.int 0)) (.seq (.seq (.callAssign "subpath" "__cwp_PyList_GET_ITEM" [(.var "dotted_path"), (.var "i")]) (.ifElse (.call "_Py_IsPrivateName" [(.var "subpath")]) (.seq (.callAssign "parent" "__cwp_PyList_GET_ITEM" [(.var "dotted_path"), (.binop .sub (.var "i") (.int 1))]) (.seq (.callAssign "mangled" "_Py_Mangle" [(.var "parent"), (.var "subpath")]) (.seq (.ifElse (.binop .eq (.var "mangled") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "mangled") (.var "subpath")) (.assignLocal "rc" (.int 1)) .nop) (.seq (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "dotted_path"), (.var "i"), (.var "mangled")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "subpath")]))))))) .nop)) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.ret (.var "rc"))))) }

def c_Modules__pickle_c_mangle_dotted_path_L2014_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_dotted_path : Nat),
    (((evalBinOp .gt (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__pickle_c_mangle_dotted_path_L2014_fn (fuel + 2)) [(CVal.ptr o_dotted_path)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_dotted_path), (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1))] h; let s_2 := defaultCEnv "_Py_IsPrivateName" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_dotted_path), (evalBinOp .sub (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "_Py_Mangle" [s_3.1, s_1.1] s_3.2; (((evalBinOp .gt (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 0))).truthy = true → (s_2.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__pickle_c_mangle_dotted_path_L2014_fn (fuel + 2)) [(CVal.ptr o_dotted_path)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_dotted_path), (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1))] h; let s_2 := defaultCEnv "_Py_IsPrivateName" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_dotted_path), (evalBinOp .sub (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "_Py_Mangle" [s_3.1, s_1.1] s_3.2; (((evalBinOp .gt (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 0))).truthy = true → (s_2.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 s_1.1)).truthy = true → ((evalBinOp .gt (evalBinOp .sub (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__pickle_c_mangle_dotted_path_L2014_fn (fuel + 2)) [(CVal.ptr o_dotted_path)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_dotted_path), (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1))] h; let s_2 := defaultCEnv "_Py_IsPrivateName" [s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_dotted_path), (evalBinOp .sub (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "_Py_Mangle" [s_3.1, s_1.1] s_3.2; (((evalBinOp .gt (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 0))).truthy = true → (s_2.1).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 s_1.1)).truthy = false → ((evalBinOp .gt (evalBinOp .sub (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__pickle_c_mangle_dotted_path_L2014_fn (fuel + 2)) [(CVal.ptr o_dotted_path)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_dotted_path), (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1))] h; let s_2 := defaultCEnv "_Py_IsPrivateName" [s_1.1] s_1.2; (((evalBinOp .gt (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 0))).truthy = true → (s_2.1).truthy = false → ((evalBinOp .gt (evalBinOp .sub (evalBinOp .sub (h.fields o_dotted_path "__size__") (CVal.int 1)) (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__pickle_c_mangle_dotted_path_L2014_fn (fuel + 2)) [(CVal.ptr o_dotted_path)] h = (CVal.int 0))))

theorem c_Modules__pickle_c_mangle_dotted_path_L2014_thm : c_Modules__pickle_c_mangle_dotted_path_L2014_spec := by unfold c_Modules__pickle_c_mangle_dotted_path_L2014_spec c_Modules__pickle_c_mangle_dotted_path_L2014_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:2037-2051` (`check_dotted_path`). -/
def c_Modules__pickle_c_check_dotted_path_L2037_fn (fuel : Nat) : CFunc :=
  { name := "check_dotted_path"
    pyFile := "Modules/_pickle.c"
    lineStart := 2037
    lineEnd := 2051
    params := ["st", "obj", "dotted_path"]
    body := (.seq (.callAssign "n" "__cwp_PyList_GET_SIZE" [(.var "dotted_path")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "n") (.int 1))])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.callAssign "subpath" "__cwp_PyList_GET_ITEM" [(.var "dotted_path"), (.var "i")]) (.ifElse (.call "_PyUnicode_EqualToASCIIString" [(.var "subpath"), (.str "<locals>")]) (.seq (.exprStmt (.call "PyErr_Format" [(.field (.var "st") "PicklingError"), (.str "Can't pickle local object %R"), (.var "obj")])) (.ret (.unop .neg (.int 1)))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))) }

def c_Modules__pickle_c_check_dotted_path_L2037_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_st : Nat) (a_obj : CVal) (a_dotted_path : CVal),
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [a_dotted_path] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Modules__pickle_c_check_dotted_path_L2037_fn (fuel + 2)) [(CVal.ptr o_st), a_obj, a_dotted_path] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [a_dotted_path] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [a_dotted_path, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyUnicode_EqualToASCIIString" [s_2.1, (CVal.str "<locals>")] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_3.1).truthy = true → ((callCFuncHeap (c_Modules__pickle_c_check_dotted_path_L2037_fn (fuel + 2)) [(CVal.ptr o_st), a_obj, a_dotted_path] h).exc.isSome = true ∧ callCFuncRet (c_Modules__pickle_c_check_dotted_path_L2037_fn (fuel + 2)) [(CVal.ptr o_st), a_obj, a_dotted_path] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyList_GET_SIZE" [a_dotted_path] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [a_dotted_path, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyUnicode_EqualToASCIIString" [s_2.1, (CVal.str "<locals>")] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → (s_3.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Modules__pickle_c_check_dotted_path_L2037_fn (fuel + 2)) [(CVal.ptr o_st), a_obj, a_dotted_path] h = (CVal.int 0))))

theorem c_Modules__pickle_c_check_dotted_path_L2037_thm : c_Modules__pickle_c_check_dotted_path_L2037_spec := by unfold c_Modules__pickle_c_check_dotted_path_L2037_spec c_Modules__pickle_c_check_dotted_path_L2037_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:2054-2076` (`getattribute`). -/
def c_Modules__pickle_c_getattribute_L2054_fn (fuel : Nat) : CFunc :=
  { name := "getattribute"
    pyFile := "Modules/_pickle.c"
    lineStart := 2054
    lineEnd := 2076
    params := ["obj", "names", "raises"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "names"), (.unop .addr (.var "PyList_Type"))])])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "obj")])) (.seq (.callAssign "n" "__cwp_PyList_GET_SIZE" [(.var "names")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.callAssign "name" "__cwp_PyList_GET_ITEM" [(.var "names"), (.var "i")]) (.seq (.assignLocal "parent" (.var "obj")) (.seq (.ifElse (.var "raises") (.callAssign "obj" "PyObject_GetAttr" [(.var "parent"), (.var "name")]) (.exprStmt (.call "PyObject_GetOptionalAttr" [(.var "parent"), (.var "name"), (.unop .addr (.var "obj"))]))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "parent")])) (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.int 0)) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "obj")))))) }

def c_Modules__pickle_c_getattribute_L2054_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_obj : Nat) (o_names : Nat) (a_raises : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_names), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt (CVal.int 0) ((s_1.2.incRef o_obj).fields o_names "__size__"))).truthy = false → (callCFuncRet (c_Modules__pickle_c_getattribute_L2054_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_names), a_raises] h = (CVal.ptr o_obj)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_names), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_names), (CVal.int 0)] (s_1.2.incRef o_obj); let s_3 := defaultCEnv "PyObject_GetAttr" [(CVal.ptr o_obj), s_2.1] s_2.2; (((evalBinOp .lt (CVal.int 0) ((s_1.2.incRef o_obj).fields o_names "__size__"))).truthy = true → (a_raises).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__pickle_c_getattribute_L2054_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_names), a_raises] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_names), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(CVal.ptr o_names), (CVal.int 0)] (s_1.2.incRef o_obj); let s_3 := defaultCEnv "PyObject_GetAttr" [(CVal.ptr o_obj), s_2.1] s_2.2; (((evalBinOp .lt (CVal.int 0) ((s_1.2.incRef o_obj).fields o_names "__size__"))).truthy = true → (a_raises).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) ((s_1.2.incRef o_obj).fields o_names "__size__"))).truthy = false → (callCFuncRet (c_Modules__pickle_c_getattribute_L2054_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_names), a_raises] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_names), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt (CVal.int 0) ((s_1.2.incRef o_obj).fields o_names "__size__"))).truthy = true → (a_raises).truthy = false → ((evalBinOp .eq (CVal.ptr o_obj) (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__pickle_c_getattribute_L2054_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_names), a_raises] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_names), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt (CVal.int 0) ((s_1.2.incRef o_obj).fields o_names "__size__"))).truthy = true → (a_raises).truthy = false → ((evalBinOp .eq (CVal.ptr o_obj) (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) ((s_1.2.incRef o_obj).fields o_names "__size__"))).truthy = false → (callCFuncRet (c_Modules__pickle_c_getattribute_L2054_fn (fuel + 2)) [(CVal.ptr o_obj), (CVal.ptr o_names), a_raises] h = (CVal.ptr o_obj))))

theorem c_Modules__pickle_c_getattribute_L2054_thm : c_Modules__pickle_c_getattribute_L2054_spec := by unfold c_Modules__pickle_c_getattribute_L2054_spec c_Modules__pickle_c_getattribute_L2054_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:5983-6006` (`load_readonly_buffer`). -/
def c_Modules__pickle_c_load_readonly_buffer_L5983_fn : CFunc :=
  { name := "load_readonly_buffer"
    pyFile := "Modules/_pickle.c"
    lineStart := 5983
    lineEnd := 6006
    params := ["state", "self"]
    body := (.seq (.callAssign "len" "__cwp_Py_SIZE" [(.field (.var "self") "stack")]) (.seq (.ifElse (.binop .le (.var "len") (.field (.field (.var "self") "stack") "fence")) (.ret (.call "Pdata_stack_underflow" [(.var "state"), (.field (.var "self") "stack")])) .nop) (.seq (.assignLocal "obj" (.index (.field (.field (.var "self") "stack") "data") (.binop .sub (.var "len") (.int 1)))) (.seq (.callAssign "view" "PyMemoryView_FromObject" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "view") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.field (.call "PyMemoryView_GET_BUFFER" [(.var "view")]) "readonly")) (.seq (.assignField (.call "PyMemoryView_GET_BUFFER" [(.var "view")]) "readonly" (.int 1)) (.seq (.assignIndex (.field (.field (.var "self") "stack") "data") (.binop .sub (.var "len") (.int 1)) (.var "view")) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "view")]))) (.ret (.int 0)))))))) }

def c_Modules__pickle_c_load_readonly_buffer_L5983_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h; let s_2 := defaultCEnv "Pdata_stack_underflow" [a_state, (s_1.2.fields o_self "stack")] s_1.2; (((evalBinOp .le s_1.1 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "fence"))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_readonly_buffer_L5983_fn [a_state, (CVal.ptr o_self)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h; let s_2 := defaultCEnv "PyMemoryView_FromObject" [(indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "data") (evalBinOp .sub s_1.1 (CVal.int 1)))] s_1.2; (((evalBinOp .le s_1.1 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "fence"))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_readonly_buffer_L5983_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h; let s_2 := defaultCEnv "PyMemoryView_FromObject" [(indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "data") (evalBinOp .sub s_1.1 (CVal.int 1)))] s_1.2; let s_3 := defaultCEnv "PyMemoryView_GET_BUFFER" [s_2.1] s_2.2; (((evalBinOp .le s_1.1 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "fence"))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal s_3.2 s_3.1 "readonly"))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_readonly_buffer_L5983_fn [a_state, (CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h; let s_2 := defaultCEnv "PyMemoryView_FromObject" [(indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "data") (evalBinOp .sub s_1.1 (CVal.int 1)))] s_1.2; let s_3 := defaultCEnv "PyMemoryView_GET_BUFFER" [s_2.1] s_2.2; (((evalBinOp .le s_1.1 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "fence"))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal s_3.2 s_3.1 "readonly"))).truthy = false → (callCFuncRet c_Modules__pickle_c_load_readonly_buffer_L5983_fn [a_state, (CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__pickle_c_load_readonly_buffer_L5983_thm : c_Modules__pickle_c_load_readonly_buffer_L5983_spec := by unfold c_Modules__pickle_c_load_readonly_buffer_L5983_spec c_Modules__pickle_c_load_readonly_buffer_L5983_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:6188-6204` (`instantiate`). -/
def c_Modules__pickle_c_instantiate_L6188_fn : CFunc :=
  { name := "instantiate"
    pyFile := "Modules/_pickle.c"
    lineStart := 6188
    lineEnd := 6204
    params := ["cls", "args"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])])) (.seq (.ifElse (.binop .and (.unop .not (.call "__cwp_PyTuple_GET_SIZE" [(.var "args")])) (.call "PyType_Check" [(.var "cls")])) (.seq (.callAssign "rc" "PyObject_HasAttrWithError" [(.var "cls"), (.unop .addr (.opaque "_Py_ID:__getinitargs__" []))]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.unop .not (.var "rc")) (.ret (.call "PyObject_CallMethodOneArg" [(.var "cls"), (.unop .addr (.opaque "_Py_ID:__new__" [])), (.var "cls")])) .nop))) .nop) (.ret (.call "PyObject_CallObject" [(.var "cls"), (.var "args")])))) }

def c_Modules__pickle_c_instantiate_L6188_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (o_args : Nat),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_Check" [a_cls] s_1.2; let s_3 := defaultCEnv "PyObject_HasAttrWithError" [a_cls, (evalUnOp .addr (CVal.opaque "_Py_ID:__getinitargs__" []))] s_2.2; (((evalBinOp .and (evalUnOp .not (s_1.2.fields o_args "__size__")) s_2.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_instantiate_L6188_fn [a_cls, (CVal.ptr o_args)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_Check" [a_cls] s_1.2; let s_3 := defaultCEnv "PyObject_HasAttrWithError" [a_cls, (evalUnOp .addr (CVal.opaque "_Py_ID:__getinitargs__" []))] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [a_cls, (evalUnOp .addr (CVal.opaque "_Py_ID:__new__" [])), a_cls] s_3.2; (((evalBinOp .and (evalUnOp .not (s_1.2.fields o_args "__size__")) s_2.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__pickle_c_instantiate_L6188_fn [a_cls, (CVal.ptr o_args)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_Check" [a_cls] s_1.2; let s_3 := defaultCEnv "PyObject_HasAttrWithError" [a_cls, (evalUnOp .addr (CVal.opaque "_Py_ID:__getinitargs__" []))] s_2.2; let s_4 := defaultCEnv "PyObject_CallObject" [a_cls, (CVal.ptr o_args)] s_3.2; (((evalBinOp .and (evalUnOp .not (s_1.2.fields o_args "__size__")) s_2.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__pickle_c_instantiate_L6188_fn [a_cls, (CVal.ptr o_args)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_args "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 26))] h; let s_2 := defaultCEnv "PyType_Check" [a_cls] s_1.2; let s_3 := defaultCEnv "PyObject_CallObject" [a_cls, (CVal.ptr o_args)] s_2.2; (((evalBinOp .and (evalUnOp .not (s_1.2.fields o_args "__size__")) s_2.1)).truthy = false → (callCFuncRet c_Modules__pickle_c_instantiate_L6188_fn [a_cls, (CVal.ptr o_args)] h = s_3.1)))

theorem c_Modules__pickle_c_instantiate_L6188_thm : c_Modules__pickle_c_instantiate_L6188_spec := by unfold c_Modules__pickle_c_instantiate_L6188_spec c_Modules__pickle_c_instantiate_L6188_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:6438-6466` (`load_persid`). -/
def c_Modules__pickle_c_load_persid_L6438_fn : CFunc :=
  { name := "load_persid"
    pyFile := "Modules/_pickle.c"
    lineStart := 6438
    lineEnd := 6466
    params := ["st", "self"]
    body := (.seq (.ifElse (.binop .lt (.call "_Unpickler_Readline" [(.var "st"), (.var "self"), (.unop .addr (.var "s"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.var "len") (.int 1)) (.ret (.call "bad_readline" [(.var "st")])) .nop) (.seq (.callAssign "pid" "PyUnicode_DecodeASCII" [(.var "s"), (.binop .sub (.var "len") (.int 1)), (.str "strict")]) (.seq (.ifElse (.binop .eq (.var "pid") (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_UnicodeDecodeError")]) (.exprStmt (.call "PyErr_SetString" [(.field (.var "st") "UnpicklingError"), (.str "persistent IDs in protocol 0 must be ASCII strings")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "obj" "PyObject_CallOneArg" [(.field (.var "self") "persistent_load"), (.var "pid")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pid")])) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "Pdata_push" [(.field (.var "self") "stack"), (.var "obj")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))) }

def c_Modules__pickle_c_load_persid_L6438_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_self : Nat),
    (let s_1 := defaultCEnv "_Unpickler_Readline" [(CVal.ptr o_st), (CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_persid_L6438_fn [(CVal.ptr o_st), (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__pickle_c_load_persid_L6438_thm : c_Modules__pickle_c_load_persid_L6438_spec := by unfold c_Modules__pickle_c_load_persid_L6438_spec c_Modules__pickle_c_load_persid_L6438_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:6469-6484` (`load_binpersid`). -/
def c_Modules__pickle_c_load_binpersid_L6469_fn : CFunc :=
  { name := "load_binpersid"
    pyFile := "Modules/_pickle.c"
    lineStart := 6469
    lineEnd := 6484
    params := ["st", "self"]
    body := (.seq (.callAssign "pid" "Pdata_pop" [(.var "st"), (.field (.var "self") "stack")]) (.seq (.ifElse (.binop .eq (.var "pid") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "obj" "PyObject_CallOneArg" [(.field (.var "self") "persistent_load"), (.var "pid")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pid")])) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "Pdata_push" [(.field (.var "self") "stack"), (.var "obj")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))) }

def c_Modules__pickle_c_load_binpersid_L6469_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "Pdata_pop" [a_st, (h.fields o_self "stack")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_binpersid_L6469_fn [a_st, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "Pdata_pop" [a_st, (h.fields o_self "stack")] h; let s_2 := defaultCEnv "PyObject_CallOneArg" [(s_1.2.fields o_self "persistent_load"), s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_binpersid_L6469_fn [a_st, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "Pdata_pop" [a_st, (h.fields o_self "stack")] h; let s_2 := defaultCEnv "PyObject_CallOneArg" [(s_1.2.fields o_self "persistent_load"), s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "Pdata_push" [(s_3.2.fields o_self "stack"), s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_binpersid_L6469_fn [a_st, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "Pdata_pop" [a_st, (h.fields o_self "stack")] h; let s_2 := defaultCEnv "PyObject_CallOneArg" [(s_1.2.fields o_self "persistent_load"), s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "Pdata_push" [(s_3.2.fields o_self "stack"), s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_load_binpersid_L6469_fn [a_st, (CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__pickle_c_load_binpersid_L6469_thm : c_Modules__pickle_c_load_binpersid_L6469_spec := by unfold c_Modules__pickle_c_load_binpersid_L6469_spec c_Modules__pickle_c_load_binpersid_L6469_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:6539-6567` (`load_get`). -/
def c_Modules__pickle_c_load_get_L6539_fn : CFunc :=
  { name := "load_get"
    pyFile := "Modules/_pickle.c"
    lineStart := 6539
    lineEnd := 6567
    params := ["st", "self"]
    body := (.seq (.ifElse (.binop .lt (.call "_Unpickler_Readline" [(.var "st"), (.var "self"), (.unop .addr (.var "s"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.var "len") (.int 2)) (.ret (.call "bad_readline" [(.var "st")])) .nop) (.seq (.callAssign "key" "PyLong_FromString" [(.var "s"), (.int 0), (.int 10)]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "idx" "PyLong_AsSsize_t" [(.var "key")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "idx") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "value" "_Unpickler_MemoGet" [(.var "st"), (.var "self"), (.var "idx")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "value")])) (.ifElse (.binop .lt (.call "Pdata_push" [(.field (.var "self") "stack"), (.var "value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) (.ret (.int 0)))))))))))) }

def c_Modules__pickle_c_load_get_L6539_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "_Unpickler_Readline" [a_st, (CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_get_L6539_fn [a_st, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__pickle_c_load_get_L6539_thm : c_Modules__pickle_c_load_get_L6539_spec := by unfold c_Modules__pickle_c_load_get_L6539_spec c_Modules__pickle_c_load_get_L6539_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:6732-6748` (`load_binput`). -/
def c_Modules__pickle_c_load_binput_L6732_fn : CFunc :=
  { name := "load_binput"
    pyFile := "Modules/_pickle.c"
    lineStart := 6732
    lineEnd := 6748
    params := ["state", "self"]
    body := (.seq (.ifElse (.binop .lt (.ite (.binop .le (.int 1) (.binop .sub (.field (.var "self") "input_len") (.field (.var "self") "next_read_idx"))) (.int 1) (.call "_Unpickler_ReadImpl" [(.var "self"), (.var "state"), (.unop .addr (.var "s")), (.int 1)])) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .le (.call "__cwp_Py_SIZE" [(.field (.var "self") "stack")]) (.field (.field (.var "self") "stack") "fence")) (.ret (.call "Pdata_stack_underflow" [(.var "state"), (.field (.var "self") "stack")])) .nop) (.seq (.assignLocal "value" (.index (.field (.field (.var "self") "stack") "data") (.binop .sub (.call "__cwp_Py_SIZE" [(.field (.var "self") "stack")]) (.int 1)))) (.seq (.assignLocal "idx" (.binop .band (.index (.var "s") (.int 0)) (.int 255))) (.ret (.call "_Unpickler_MemoPut" [(.var "self"), (.var "idx"), (.var "value")])))))) }

def c_Modules__pickle_c_load_binput_L6732_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "_Unpickler_ReadImpl" [(CVal.ptr o_self), a_state, (evalUnOp .addr CVal.null), (CVal.int 1)] h; (((evalBinOp .lt (if ((evalBinOp .le (CVal.int 1) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 1), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_binput_L6732_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Unpickler_ReadImpl" [(CVal.ptr o_self), a_state, (evalUnOp .addr CVal.null), (CVal.int 1)] h; let s_2 := defaultCEnv "__cwp_Py_SIZE" [((if ((evalBinOp .le (CVal.int 1) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 1), h) else (s_1.1, s_1.2)).2.fields o_self "stack")] (if ((evalBinOp .le (CVal.int 1) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 1), h) else (s_1.1, s_1.2)).2; let s_3 := defaultCEnv "Pdata_stack_underflow" [a_state, (s_2.2.fields o_self "stack")] s_2.2; (((evalBinOp .lt (if ((evalBinOp .le (CVal.int 1) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 1), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (fieldVal s_2.2 (s_2.2.fields o_self "stack") "fence"))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_binput_L6732_fn [a_state, (CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Unpickler_ReadImpl" [(CVal.ptr o_self), a_state, (evalUnOp .addr CVal.null), (CVal.int 1)] h; let s_2 := defaultCEnv "__cwp_Py_SIZE" [((if ((evalBinOp .le (CVal.int 1) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 1), h) else (s_1.1, s_1.2)).2.fields o_self "stack")] (if ((evalBinOp .le (CVal.int 1) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 1), h) else (s_1.1, s_1.2)).2; let s_3 := defaultCEnv "__cwp_Py_SIZE" [(s_2.2.fields o_self "stack")] s_2.2; let s_4 := defaultCEnv "_Unpickler_MemoPut" [(CVal.ptr o_self), (evalBinOp .band (indexVal s_3.2 CVal.null (CVal.int 0)) (CVal.int 255)), (indexVal s_3.2 (fieldVal s_2.2 (s_2.2.fields o_self "stack") "data") (evalBinOp .sub s_3.1 (CVal.int 1)))] s_3.2; (((evalBinOp .lt (if ((evalBinOp .le (CVal.int 1) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 1), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (fieldVal s_2.2 (s_2.2.fields o_self "stack") "fence"))).truthy = false → (callCFuncRet c_Modules__pickle_c_load_binput_L6732_fn [a_state, (CVal.ptr o_self)] h = s_4.1)))

theorem c_Modules__pickle_c_load_binput_L6732_thm : c_Modules__pickle_c_load_binput_L6732_spec := by unfold c_Modules__pickle_c_load_binput_L6732_spec c_Modules__pickle_c_load_binput_L6732_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:6751-6772` (`load_long_binput`). -/
def c_Modules__pickle_c_load_long_binput_L6751_fn : CFunc :=
  { name := "load_long_binput"
    pyFile := "Modules/_pickle.c"
    lineStart := 6751
    lineEnd := 6772
    params := ["state", "self"]
    body := (.seq (.ifElse (.binop .lt (.ite (.binop .le (.int 4) (.binop .sub (.field (.var "self") "input_len") (.field (.var "self") "next_read_idx"))) (.int 4) (.call "_Unpickler_ReadImpl" [(.var "self"), (.var "state"), (.unop .addr (.var "s")), (.int 4)])) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .le (.call "__cwp_Py_SIZE" [(.field (.var "self") "stack")]) (.field (.field (.var "self") "stack") "fence")) (.ret (.call "Pdata_stack_underflow" [(.var "state"), (.field (.var "self") "stack")])) .nop) (.seq (.assignLocal "value" (.index (.field (.field (.var "self") "stack") "data") (.binop .sub (.call "__cwp_Py_SIZE" [(.field (.var "self") "stack")]) (.int 1)))) (.seq (.callAssign "idx" "calc_binsize" [(.var "s"), (.int 4)]) (.seq (.ifElse (.binop .lt (.var "idx") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "negative LONG_BINPUT argument")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "_Unpickler_MemoPut" [(.var "self"), (.var "idx"), (.var "value")]))))))) }

def c_Modules__pickle_c_load_long_binput_L6751_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "_Unpickler_ReadImpl" [(CVal.ptr o_self), a_state, (evalUnOp .addr CVal.null), (CVal.int 4)] h; (((evalBinOp .lt (if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_long_binput_L6751_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Unpickler_ReadImpl" [(CVal.ptr o_self), a_state, (evalUnOp .addr CVal.null), (CVal.int 4)] h; let s_2 := defaultCEnv "__cwp_Py_SIZE" [((if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).2.fields o_self "stack")] (if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).2; let s_3 := defaultCEnv "Pdata_stack_underflow" [a_state, (s_2.2.fields o_self "stack")] s_2.2; (((evalBinOp .lt (if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (fieldVal s_2.2 (s_2.2.fields o_self "stack") "fence"))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_long_binput_L6751_fn [a_state, (CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Unpickler_ReadImpl" [(CVal.ptr o_self), a_state, (evalUnOp .addr CVal.null), (CVal.int 4)] h; let s_2 := defaultCEnv "__cwp_Py_SIZE" [((if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).2.fields o_self "stack")] (if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).2; let s_3 := defaultCEnv "__cwp_Py_SIZE" [(s_2.2.fields o_self "stack")] s_2.2; let s_4 := defaultCEnv "calc_binsize" [CVal.null, (CVal.int 4)] s_3.2; (((evalBinOp .lt (if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (fieldVal s_2.2 (s_2.2.fields o_self "stack") "fence"))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__pickle_c_load_long_binput_L6751_fn [a_state, (CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__pickle_c_load_long_binput_L6751_fn [a_state, (CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Unpickler_ReadImpl" [(CVal.ptr o_self), a_state, (evalUnOp .addr CVal.null), (CVal.int 4)] h; let s_2 := defaultCEnv "__cwp_Py_SIZE" [((if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).2.fields o_self "stack")] (if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).2; let s_3 := defaultCEnv "__cwp_Py_SIZE" [(s_2.2.fields o_self "stack")] s_2.2; let s_4 := defaultCEnv "calc_binsize" [CVal.null, (CVal.int 4)] s_3.2; let s_5 := defaultCEnv "_Unpickler_MemoPut" [(CVal.ptr o_self), s_4.1, (indexVal s_3.2 (fieldVal s_2.2 (s_2.2.fields o_self "stack") "data") (evalBinOp .sub s_3.1 (CVal.int 1)))] s_4.2; (((evalBinOp .lt (if ((evalBinOp .le (CVal.int 4) (evalBinOp .sub (h.fields o_self "input_len") (h.fields o_self "next_read_idx")))).truthy then ((CVal.int 4), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (fieldVal s_2.2 (s_2.2.fields o_self "stack") "fence"))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_load_long_binput_L6751_fn [a_state, (CVal.ptr o_self)] h = s_5.1)))

theorem c_Modules__pickle_c_load_long_binput_L6751_thm : c_Modules__pickle_c_load_long_binput_L6751_spec := by unfold c_Modules__pickle_c_load_long_binput_L6751_spec c_Modules__pickle_c_load_long_binput_L6751_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:6775-6784` (`load_memoize`). -/
def c_Modules__pickle_c_load_memoize_L6775_fn : CFunc :=
  { name := "load_memoize"
    pyFile := "Modules/_pickle.c"
    lineStart := 6775
    lineEnd := 6784
    params := ["state", "self"]
    body := (.seq (.ifElse (.binop .le (.call "__cwp_Py_SIZE" [(.field (.var "self") "stack")]) (.field (.field (.var "self") "stack") "fence")) (.ret (.call "Pdata_stack_underflow" [(.var "state"), (.field (.var "self") "stack")])) .nop) (.seq (.assignLocal "value" (.index (.field (.field (.var "self") "stack") "data") (.binop .sub (.call "__cwp_Py_SIZE" [(.field (.var "self") "stack")]) (.int 1)))) (.ret (.call "_Unpickler_MemoPut" [(.var "self"), (.field (.var "self") "memo_len"), (.var "value")])))) }

def c_Modules__pickle_c_load_memoize_L6775_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h; let s_2 := defaultCEnv "Pdata_stack_underflow" [a_state, (s_1.2.fields o_self "stack")] s_1.2; (((evalBinOp .le s_1.1 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "fence"))).truthy = true → (callCFuncRet c_Modules__pickle_c_load_memoize_L6775_fn [a_state, (CVal.ptr o_self)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_SIZE" [(h.fields o_self "stack")] h; let s_2 := defaultCEnv "__cwp_Py_SIZE" [(s_1.2.fields o_self "stack")] s_1.2; let s_3 := defaultCEnv "_Unpickler_MemoPut" [(CVal.ptr o_self), (s_2.2.fields o_self "memo_len"), (indexVal s_2.2 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "data") (evalBinOp .sub s_2.1 (CVal.int 1)))] s_2.2; (((evalBinOp .le s_1.1 (fieldVal s_1.2 (s_1.2.fields o_self "stack") "fence"))).truthy = false → (callCFuncRet c_Modules__pickle_c_load_memoize_L6775_fn [a_state, (CVal.ptr o_self)] h = s_3.1)))

theorem c_Modules__pickle_c_load_memoize_L6775_thm : c_Modules__pickle_c_load_memoize_L6775_spec := by unfold c_Modules__pickle_c_load_memoize_L6775_spec c_Modules__pickle_c_load_memoize_L6775_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:2667-2713` (`save_bytes`). -/
def c_Modules__pickle_c_save_bytes_L2667_fn : CFunc :=
  { name := "save_bytes"
    pyFile := "Modules/_pickle.c"
    lineStart := 2667
    lineEnd := 2713
    params := ["st", "self", "obj"]
    body := (.ifElse (.binop .lt (.field (.var "self") "proto") (.int 3)) (.seq (.ifElse (.binop .eq (.call "__cwp_PyBytes_GET_SIZE" [(.var "obj")]) (.int 0)) (.callAssign "reduce_value" "Py_BuildValue" [(.str "(O())"), (.unop .addr (.var "PyBytes_Type"))]) (.seq (.callAssign "unicode_str" "PyUnicode_DecodeLatin1" [(.call "__cwp_PyBytes_AS_STRING" [(.var "obj")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "obj")]), (.str "strict")]) (.seq (.ifElse (.binop .eq (.var "unicode_str") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "reduce_value" "Py_BuildValue" [(.str "(O(OO))"), (.field (.var "st") "codecs_encode"), (.var "unicode_str"), (.unop .addr (.opaque "_Py_ID:latin1" []))]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "unicode_str")])))))) (.seq (.ifElse (.binop .eq (.var "reduce_value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "status" "save_reduce" [(.var "st"), (.var "self"), (.var "reduce_value"), (.var "obj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "reduce_value")])) (.ret (.var "status")))))) (.ret (.call "_save_bytes_data" [(.var "st"), (.var "self"), (.var "obj"), (.call "__cwp_PyBytes_AS_STRING" [(.var "obj")]), (.call "__cwp_PyBytes_GET_SIZE" [(.var "obj")])]))) }

def c_Modules__pickle_c_save_bytes_L2667_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (o_self : Nat) (o_obj : Nat),
    (let s_1 := defaultCEnv "Py_BuildValue" [(CVal.str "(O())"), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 3))).truthy = true → ((evalBinOp .eq (h.fields o_obj "__size__") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_bytes_L2667_fn [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_obj)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "Py_BuildValue" [(CVal.str "(O())"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "save_reduce" [(CVal.ptr o_st), (CVal.ptr o_self), s_1.1, (CVal.ptr o_obj)] s_1.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 3))).truthy = true → ((evalBinOp .eq (h.fields o_obj "__size__") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_save_bytes_L2667_fn [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_obj)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyUnicode_DecodeLatin1" [s_1.1, (s_1.2.fields o_obj "__size__"), (CVal.str "strict")] s_1.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 3))).truthy = true → ((evalBinOp .eq (h.fields o_obj "__size__") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_bytes_L2667_fn [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_obj)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyUnicode_DecodeLatin1" [s_1.1, (s_1.2.fields o_obj "__size__"), (CVal.str "strict")] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "(O(OO))"), (s_2.2.fields o_st "codecs_encode"), s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:latin1" []))] s_2.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 3))).truthy = true → ((evalBinOp .eq (h.fields o_obj "__size__") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_bytes_L2667_fn [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_obj)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyUnicode_DecodeLatin1" [s_1.1, (s_1.2.fields o_obj "__size__"), (CVal.str "strict")] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "(O(OO))"), (s_2.2.fields o_st "codecs_encode"), s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:latin1" []))] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "save_reduce" [(CVal.ptr o_st), (CVal.ptr o_self), s_3.1, (CVal.ptr o_obj)] s_4.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 3))).truthy = true → ((evalBinOp .eq (h.fields o_obj "__size__") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_save_bytes_L2667_fn [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_obj)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "_save_bytes_data" [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_obj), s_1.1, (s_1.2.fields o_obj "__size__")] s_1.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 3))).truthy = false → (callCFuncRet c_Modules__pickle_c_save_bytes_L2667_fn [(CVal.ptr o_st), (CVal.ptr o_self), (CVal.ptr o_obj)] h = s_2.1)))

theorem c_Modules__pickle_c_save_bytes_L2667_thm : c_Modules__pickle_c_save_bytes_L2667_spec := by unfold c_Modules__pickle_c_save_bytes_L2667_spec c_Modules__pickle_c_save_bytes_L2667_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:2743-2777` (`save_bytearray`). -/
def c_Modules__pickle_c_save_bytearray_L2743_fn : CFunc :=
  { name := "save_bytearray"
    pyFile := "Modules/_pickle.c"
    lineStart := 2743
    lineEnd := 2777
    params := ["state", "self", "obj"]
    body := (.ifElse (.binop .lt (.field (.var "self") "proto") (.int 5)) (.seq (.assignLocal "reduce_value" (.int 0)) (.seq (.ifElse (.binop .eq (.call "__cwp_PyByteArray_GET_SIZE" [(.var "obj")]) (.int 0)) (.callAssign "reduce_value" "Py_BuildValue" [(.str "(O())"), (.unop .addr (.var "PyByteArray_Type"))]) (.seq (.callAssign "bytes_obj" "PyBytes_FromObject" [(.var "obj")]) (.ifElse (.binop .ne (.var "bytes_obj") (.int 0)) (.seq (.callAssign "reduce_value" "Py_BuildValue" [(.str "(O(O))"), (.unop .addr (.var "PyByteArray_Type")), (.var "bytes_obj")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytes_obj")]))) .nop))) (.seq (.ifElse (.binop .eq (.var "reduce_value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "status" "save_reduce" [(.var "state"), (.var "self"), (.var "reduce_value"), (.var "obj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "reduce_value")])) (.ret (.var "status"))))))) (.ret (.call "_save_bytearray_data" [(.var "state"), (.var "self"), (.var "obj"), (.call "__cwp_PyByteArray_AS_STRING" [(.var "obj")]), (.call "__cwp_PyByteArray_GET_SIZE" [(.var "obj")])]))) }

def c_Modules__pickle_c_save_bytearray_L2743_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat) (a_obj : CVal),
    (let s_1 := defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_obj] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "(O())"), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 5))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_bytearray_L2743_fn [a_state, (CVal.ptr o_self), a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_obj] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "(O())"), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "save_reduce" [a_state, (CVal.ptr o_self), s_2.1, a_obj] s_2.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 5))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_save_bytearray_L2743_fn [a_state, (CVal.ptr o_self), a_obj] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_obj] h; let s_2 := defaultCEnv "PyBytes_FromObject" [a_obj] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "(O(O))"), (evalUnOp .addr CVal.null), s_2.1] s_2.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 5))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_bytearray_L2743_fn [a_state, (CVal.ptr o_self), a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_obj] h; let s_2 := defaultCEnv "PyBytes_FromObject" [a_obj] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "(O(O))"), (evalUnOp .addr CVal.null), s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "save_reduce" [a_state, (CVal.ptr o_self), s_3.1, a_obj] s_4.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 5))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__pickle_c_save_bytearray_L2743_fn [a_state, (CVal.ptr o_self), a_obj] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_obj] h; let s_2 := defaultCEnv "PyBytes_FromObject" [a_obj] s_1.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 5))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__pickle_c_save_bytearray_L2743_fn [a_state, (CVal.ptr o_self), a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyByteArray_AS_STRING" [a_obj] h; let s_2 := defaultCEnv "__cwp_PyByteArray_GET_SIZE" [a_obj] s_1.2; let s_3 := defaultCEnv "_save_bytearray_data" [a_state, (CVal.ptr o_self), a_obj, s_1.1, s_2.1] s_2.2; (((evalBinOp .lt (h.fields o_self "proto") (CVal.int 5))).truthy = false → (callCFuncRet c_Modules__pickle_c_save_bytearray_L2743_fn [a_state, (CVal.ptr o_self), a_obj] h = s_3.1)))

theorem c_Modules__pickle_c_save_bytearray_L2743_thm : c_Modules__pickle_c_save_bytearray_L2743_spec := by unfold c_Modules__pickle_c_save_bytearray_L2743_spec c_Modules__pickle_c_save_bytearray_L2743_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:2847-2909` (`raw_unicode_escape`). -/
def c_Modules__pickle_c_raw_unicode_escape_L2847_fn (fuel : Nat) : CFunc :=
  { name := "raw_unicode_escape"
    pyFile := "Modules/_pickle.c"
    lineStart := 2847
    lineEnd := 2909
    params := ["obj"]
    body := (.seq (.callAssign "size" "__cwp_PyUnicode_GET_LENGTH" [(.var "obj")]) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "obj")]) (.seq (.assignLocal "kind" (.field (.field (.var "obj") "state") "kind")) (.seq (.assignLocal "alloc" (.var "size")) (.seq (.callAssign "writer" "PyBytesWriter_Create" [(.var "alloc")]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "p" "PyBytesWriter_GetData" [(.var "writer")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.ifElse (.binop .ge (.var "ch") (.int 65536)) (.seq (.callAssign "p" "PyBytesWriter_GrowAndUpdatePointer" [(.var "writer"), (.binop .sub (.int 10) (.int 1)), (.var "p")]) (.seq (.ifElse (.binop .eq (.var "p") (.int 0)) .nop .nop) (.seq (.exprStmt (.int 92)) (.seq (.exprStmt (.int 85)) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 28)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 24)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 20)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 16)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 12)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 8)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 4)) (.int 15)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.var "ch") (.int 15))))))))))))))) (.ifElse (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .ge (.var "ch") (.int 256)) (.binop .eq (.var "ch") (.int 92))) (.binop .eq (.var "ch") (.int 0))) (.binop .eq (.var "ch") (.int 10))) (.binop .eq (.var "ch") (.int 13))) (.binop .eq (.var "ch") (.int 26))) (.seq (.callAssign "p" "PyBytesWriter_GrowAndUpdatePointer" [(.var "writer"), (.binop .sub (.int 6) (.int 1)), (.var "p")]) (.seq (.ifElse (.binop .eq (.var "p") (.int 0)) .nop .nop) (.seq (.exprStmt (.int 92)) (.seq (.exprStmt (.int 117)) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 12)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 8)) (.int 15)))) (.seq (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.var "ch") (.int 4)) (.int 15)))) (.exprStmt (.index (.var "Py_hexdigits") (.binop .band (.var "ch") (.int 15))))))))))) (.exprStmt (.var "ch"))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ret (.call "PyBytesWriter_FinishWithPointer" [(.var "writer"), (.var "p")])) (.seq (.exprStmt (.call "PyBytesWriter_Discard" [(.var "writer")])) (.ret (.int 0)))))))))))) }

def c_Modules__pickle_c_raw_unicode_escape_L2847_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_obj : Nat),
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyBytesWriter_Create" [(h.fields o_obj "__size__")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__pickle_c_raw_unicode_escape_L2847_fn (fuel + 2)) [(CVal.ptr o_obj)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyBytesWriter_Create" [(h.fields o_obj "__size__")] s_1.2; let s_3 := defaultCEnv "PyBytesWriter_GetData" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyBytesWriter_FinishWithPointer" [s_2.1, s_3.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (h.fields o_obj "__size__"))).truthy = false → (callCFuncRet (c_Modules__pickle_c_raw_unicode_escape_L2847_fn (fuel + 2)) [(CVal.ptr o_obj)] h = s_4.1)))

theorem c_Modules__pickle_c_raw_unicode_escape_L2847_thm : c_Modules__pickle_c_raw_unicode_escape_L2847_spec := by unfold c_Modules__pickle_c_raw_unicode_escape_L2847_spec c_Modules__pickle_c_raw_unicode_escape_L2847_fn; c_wp_loop

/-- Mirror of `Modules/_pickle.c:3007-3026` (`store_tuple_elements`). -/
def c_Modules__pickle_c_store_tuple_elements_L3007_fn (fuel : Nat) : CFunc :=
  { name := "store_tuple_elements"
    pyFile := "Modules/_pickle.c"
    lineStart := 3007
    lineEnd := 3026
    params := ["state", "self", "t", "len"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "PyTuple_Size" [(.var "t")]) (.var "len"))])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.callAssign "element" "__cwp_PyTuple_GET_ITEM" [(.var "t"), (.var "i")]) (.seq (.ifElse (.binop .eq (.var "element") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "save" [(.var "state"), (.var "self"), (.var "element"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_FormatNote" [(.str "when serializing %T item %zd"), (.var "t"), (.var "i")])) (.ret (.unop .neg (.int 1)))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Modules__pickle_c_store_tuple_elements_L3007_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (a_self : CVal) (a_t : CVal) (a_len : CVal),
    (((evalBinOp .lt (CVal.int 0) a_len)).truthy = false → (callCFuncRet (c_Modules__pickle_c_store_tuple_elements_L3007_fn (fuel + 2)) [a_state, a_self, a_t, a_len] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyTuple_Size" [a_t] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [a_t, (CVal.int 0)] s_1.2; (((evalBinOp .lt (CVal.int 0) a_len)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__pickle_c_store_tuple_elements_L3007_fn (fuel + 2)) [a_state, a_self, a_t, a_len] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_Size" [a_t] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [a_t, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "save" [a_state, a_self, s_2.1, (CVal.int 0)] s_2.2; (((evalBinOp .lt (CVal.int 0) a_len)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__pickle_c_store_tuple_elements_L3007_fn (fuel + 2)) [a_state, a_self, a_t, a_len] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_Size" [a_t] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [a_t, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "save" [a_state, a_self, s_2.1, (CVal.int 0)] s_2.2; (((evalBinOp .lt (CVal.int 0) a_len)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_len)).truthy = false → (callCFuncRet (c_Modules__pickle_c_store_tuple_elements_L3007_fn (fuel + 2)) [a_state, a_self, a_t, a_len] h = (CVal.int 0))))

theorem c_Modules__pickle_c_store_tuple_elements_L3007_thm : c_Modules__pickle_c_store_tuple_elements_L3007_spec := by unfold c_Modules__pickle_c_store_tuple_elements_L3007_spec c_Modules__pickle_c_store_tuple_elements_L3007_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-ctypes-ctypes-c-Array-ass-item-lock-held-L5188"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Array_ass_item_lock_held"]
    statement := "Array_ass_item_lock_held satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5188-5220"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Array_ass_item_lock_held_L5188_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-Simple-value-set-impl-L5422"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_Simple_value_set_impl"]
    statement := "_ctypes_Simple_value_set_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5422-5447"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_Simple_value_set_impl_L5422_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCPointerType-init-L1295"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCPointerType_init"]
    statement := "PyCPointerType_init satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1295-1333"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCPointerType_init_L1295_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCPointerType-set-type-impl-L1345"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCPointerType_set_type_impl"]
    statement := "PyCPointerType_set_type_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1345-1367"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCPointerType_set_type_impl_L1345_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-PyCArrayType-Type-raw-set-impl-L1488"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_PyCArrayType_Type_raw_set_impl"]
    statement := "_ctypes_PyCArrayType_Type_raw_set_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1488-1512"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_set_impl_L1488_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-PyCArrayType-Type-value-get-impl-L1534"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_PyCArrayType_Type_value_get_impl"]
    statement := "_ctypes_PyCArrayType_Type_value_get_impl satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_ctypes/_ctypes.c:1534-1545"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_value_get_impl_L1534_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-WCharArray-get-value-lock-held-L1598"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["WCharArray_get_value_lock_held"]
    statement := "WCharArray_get_value_lock_held satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_ctypes/_ctypes.c:1598-1610"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_spec
    thm := some ``c_Modules__ctypes__ctypes_c_WCharArray_get_value_lock_held_L1598_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-WCharArray-set-value-lock-held-L1623"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["WCharArray_set_value_lock_held"]
    statement := "WCharArray_set_value_lock_held satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1623-1655"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_spec
    thm := some ``c_Modules__ctypes__ctypes_c_WCharArray_set_value_lock_held_L1623_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-add-getset-L1681"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["add_getset"]
    statement := "add_getset satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/_ctypes/_ctypes.c:1681-1696"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_add_getset_L1681_spec
    thm := some ``c_Modules__ctypes__ctypes_c_add_getset_L1681_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-Simple-value-get-impl-L5469"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_Simple_value_get_impl"]
    statement := "_ctypes_Simple_value_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5469-5482"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_Simple_value_get_impl_L5469_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Simple-repr-L5527"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Simple_repr"]
    statement := "Simple_repr satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5527-5545"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Simple_repr_L5527_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Simple_repr_L5527_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-item-lock-held-L5577"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_item_lock_held"]
    statement := "Pointer_item_lock_held satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5577-5614"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_item_lock_held_L5577_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-ass-item-lock-held-L5627"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_ass_item_lock_held"]
    statement := "Pointer_ass_item_lock_held satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5627-5670"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_ass_item_lock_held_L5627_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-get-contents-lock-held-L5683"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_get_contents_lock_held"]
    statement := "Pointer_get_contents_lock_held satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5683-5701"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_get_contents_lock_held_L5683_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-copy-pointer-to-list-lock-held-L5810"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["copy_pointer_to_list_lock_held"]
    statement := "copy_pointer_to_list_lock_held satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_ctypes/_ctypes.c:5810-5825"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_spec
    thm := some ``c_Modules__ctypes__ctypes_c_copy_pointer_to_list_lock_held_L5810_thm },
  { id := "c-wp-Modules-pickle-c-PyMemoTable-Clear-L814"
    pyFile := "Modules/_pickle.c"
    pyFns := ["PyMemoTable_Clear"]
    statement := "PyMemoTable_Clear satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_pickle.c:814-824"
    status := .proven
    prop := ``c_Modules__pickle_c_PyMemoTable_Clear_L814_spec
    thm := some ``c_Modules__pickle_c_PyMemoTable_Clear_L814_thm },
  { id := "c-wp-Modules-pickle-c-Pickler-SetProtocol-L1183"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Pickler_SetProtocol"]
    statement := "_Pickler_SetProtocol satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_pickle.c:1183-1207"
    status := .proven
    prop := ``c_Modules__pickle_c__Pickler_SetProtocol_L1183_spec
    thm := some ``c_Modules__pickle_c__Pickler_SetProtocol_L1183_thm },
  { id := "c-wp-Modules-pickle-c-Unpickler-ResizeMemoList-L1642"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Unpickler_ResizeMemoList"]
    statement := "_Unpickler_ResizeMemoList satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_pickle.c:1642-1659"
    status := .proven
    prop := ``c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_spec
    thm := some ``c_Modules__pickle_c__Unpickler_ResizeMemoList_L1642_thm },
  { id := "c-wp-Modules-pickle-c-Unpickler-MemoCleanup-L1752"
    pyFile := "Modules/_pickle.c"
    pyFns := ["_Unpickler_MemoCleanup"]
    statement := "_Unpickler_MemoCleanup satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_pickle.c:1752-1765"
    status := .proven
    prop := ``c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_spec
    thm := some ``c_Modules__pickle_c__Unpickler_MemoCleanup_L1752_thm },
  { id := "c-wp-Modules-pickle-c-get-dotted-path-L2000"
    pyFile := "Modules/_pickle.c"
    pyFns := ["get_dotted_path"]
    statement := "get_dotted_path satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_pickle.c:2000-2003"
    status := .proven
    prop := ``c_Modules__pickle_c_get_dotted_path_L2000_spec
    thm := some ``c_Modules__pickle_c_get_dotted_path_L2000_thm },
  { id := "c-wp-Modules-pickle-c-mangle-dotted-path-L2014"
    pyFile := "Modules/_pickle.c"
    pyFns := ["mangle_dotted_path"]
    statement := "mangle_dotted_path satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Modules/_pickle.c:2014-2034"
    status := .proven
    prop := ``c_Modules__pickle_c_mangle_dotted_path_L2014_spec
    thm := some ``c_Modules__pickle_c_mangle_dotted_path_L2014_thm },
  { id := "c-wp-Modules-pickle-c-check-dotted-path-L2037"
    pyFile := "Modules/_pickle.c"
    pyFns := ["check_dotted_path"]
    statement := "check_dotted_path satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_pickle.c:2037-2051"
    status := .proven
    prop := ``c_Modules__pickle_c_check_dotted_path_L2037_spec
    thm := some ``c_Modules__pickle_c_check_dotted_path_L2037_thm },
  { id := "c-wp-Modules-pickle-c-getattribute-L2054"
    pyFile := "Modules/_pickle.c"
    pyFns := ["getattribute"]
    statement := "getattribute satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Modules/_pickle.c:2054-2076"
    status := .proven
    prop := ``c_Modules__pickle_c_getattribute_L2054_spec
    thm := some ``c_Modules__pickle_c_getattribute_L2054_thm },
  { id := "c-wp-Modules-pickle-c-load-readonly-buffer-L5983"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_readonly_buffer"]
    statement := "load_readonly_buffer satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_pickle.c:5983-6006"
    status := .proven
    prop := ``c_Modules__pickle_c_load_readonly_buffer_L5983_spec
    thm := some ``c_Modules__pickle_c_load_readonly_buffer_L5983_thm },
  { id := "c-wp-Modules-pickle-c-instantiate-L6188"
    pyFile := "Modules/_pickle.c"
    pyFns := ["instantiate"]
    statement := "instantiate satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_pickle.c:6188-6204"
    status := .proven
    prop := ``c_Modules__pickle_c_instantiate_L6188_spec
    thm := some ``c_Modules__pickle_c_instantiate_L6188_thm },
  { id := "c-wp-Modules-pickle-c-load-persid-L6438"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_persid"]
    statement := "load_persid satisfies exact postconditions on all 1 branch path(s)"
    source := "Modules/_pickle.c:6438-6466"
    status := .proven
    prop := ``c_Modules__pickle_c_load_persid_L6438_spec
    thm := some ``c_Modules__pickle_c_load_persid_L6438_thm },
  { id := "c-wp-Modules-pickle-c-load-binpersid-L6469"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_binpersid"]
    statement := "load_binpersid satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_pickle.c:6469-6484"
    status := .proven
    prop := ``c_Modules__pickle_c_load_binpersid_L6469_spec
    thm := some ``c_Modules__pickle_c_load_binpersid_L6469_thm },
  { id := "c-wp-Modules-pickle-c-load-get-L6539"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_get"]
    statement := "load_get satisfies exact postconditions on all 1 branch path(s)"
    source := "Modules/_pickle.c:6539-6567"
    status := .proven
    prop := ``c_Modules__pickle_c_load_get_L6539_spec
    thm := some ``c_Modules__pickle_c_load_get_L6539_thm },
  { id := "c-wp-Modules-pickle-c-load-binput-L6732"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_binput"]
    statement := "load_binput satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_pickle.c:6732-6748"
    status := .proven
    prop := ``c_Modules__pickle_c_load_binput_L6732_spec
    thm := some ``c_Modules__pickle_c_load_binput_L6732_thm },
  { id := "c-wp-Modules-pickle-c-load-long-binput-L6751"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_long_binput"]
    statement := "load_long_binput satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_pickle.c:6751-6772"
    status := .proven
    prop := ``c_Modules__pickle_c_load_long_binput_L6751_spec
    thm := some ``c_Modules__pickle_c_load_long_binput_L6751_thm },
  { id := "c-wp-Modules-pickle-c-load-memoize-L6775"
    pyFile := "Modules/_pickle.c"
    pyFns := ["load_memoize"]
    statement := "load_memoize satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_pickle.c:6775-6784"
    status := .proven
    prop := ``c_Modules__pickle_c_load_memoize_L6775_spec
    thm := some ``c_Modules__pickle_c_load_memoize_L6775_thm },
  { id := "c-wp-Modules-pickle-c-save-bytes-L2667"
    pyFile := "Modules/_pickle.c"
    pyFns := ["save_bytes"]
    statement := "save_bytes satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_pickle.c:2667-2713"
    status := .proven
    prop := ``c_Modules__pickle_c_save_bytes_L2667_spec
    thm := some ``c_Modules__pickle_c_save_bytes_L2667_thm },
  { id := "c-wp-Modules-pickle-c-save-bytearray-L2743"
    pyFile := "Modules/_pickle.c"
    pyFns := ["save_bytearray"]
    statement := "save_bytearray satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_pickle.c:2743-2777"
    status := .proven
    prop := ``c_Modules__pickle_c_save_bytearray_L2743_spec
    thm := some ``c_Modules__pickle_c_save_bytearray_L2743_thm },
  { id := "c-wp-Modules-pickle-c-raw-unicode-escape-L2847"
    pyFile := "Modules/_pickle.c"
    pyFns := ["raw_unicode_escape"]
    statement := "raw_unicode_escape satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_pickle.c:2847-2909"
    status := .proven
    prop := ``c_Modules__pickle_c_raw_unicode_escape_L2847_spec
    thm := some ``c_Modules__pickle_c_raw_unicode_escape_L2847_thm },
  { id := "c-wp-Modules-pickle-c-store-tuple-elements-L3007"
    pyFile := "Modules/_pickle.c"
    pyFns := ["store_tuple_elements"]
    statement := "store_tuple_elements satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/_pickle.c:3007-3026"
    status := .proven
    prop := ``c_Modules__pickle_c_store_tuple_elements_L3007_spec
    thm := some ``c_Modules__pickle_c_store_tuple_elements_L3007_thm }
]

end PyLean.CWP.CWave23f
