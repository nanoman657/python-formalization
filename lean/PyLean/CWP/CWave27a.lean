import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave27a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/object.c:579-593` (`PyObject_CallFinalizer`). -/
def c_Objects_object_c_PyObject_CallFinalizer_L579_fn : CFunc :=
  { name := "PyObject_CallFinalizer"
    pyFile := "Objects/object.c"
    lineStart := 579
    lineEnd := 593
    params := ["self"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "self")]) (.seq (.ifElse (.binop .eq (.field (.var "tp") "tp_finalize") (.int 0)) (.ret .void) .nop) (.seq (.ifElse (.binop .and (.call "_PyType_HasFeature" [(.var "tp"), (.binop .shl (.int 1) (.int 14))]) (.call "_PyGC_FINALIZED" [(.var "self")])) (.ret .void) .nop) (.seq (.exprStmt (.call "tp_finalize" [(.var "self")])) (.ifElse (.call "_PyType_HasFeature" [(.var "tp"), (.binop .shl (.int 1) (.int 14))]) (.exprStmt (.call "_PyGC_SET_FINALIZED" [(.var "self")])) .nop))))) }

def c_Objects_object_c_PyObject_CallFinalizer_L579_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_finalize") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_CallFinalizer_L579_fn [a_self] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 14))] s_1.2; let s_3 := defaultCEnv "_PyGC_FINALIZED" [a_self] s_2.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_finalize") (CVal.int 0))).truthy = false → ((evalBinOp .and s_2.1 s_3.1)).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_CallFinalizer_L579_fn [a_self] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 14))] s_1.2; let s_3 := defaultCEnv "_PyGC_FINALIZED" [a_self] s_2.2; let s_4 := defaultCEnv "tp_finalize" [a_self] s_3.2; let s_5 := defaultCEnv "_PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 14))] s_4.2; let s_6 := defaultCEnv "_PyGC_SET_FINALIZED" [a_self] s_5.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_finalize") (CVal.int 0))).truthy = false → ((evalBinOp .and s_2.1 s_3.1)).truthy = false → (s_5.1).truthy = true → ((callCFuncHeap c_Objects_object_c_PyObject_CallFinalizer_L579_fn [a_self] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Objects_object_c_PyObject_CallFinalizer_L579_fn [a_self] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 14))] s_1.2; let s_3 := defaultCEnv "_PyGC_FINALIZED" [a_self] s_2.2; let s_4 := defaultCEnv "tp_finalize" [a_self] s_3.2; let s_5 := defaultCEnv "_PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 14))] s_4.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_finalize") (CVal.int 0))).truthy = false → ((evalBinOp .and s_2.1 s_3.1)).truthy = false → (s_5.1).truthy = false → ((callCFuncHeap c_Objects_object_c_PyObject_CallFinalizer_L579_fn [a_self] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Objects_object_c_PyObject_CallFinalizer_L579_fn [a_self] h).exc = (s_5.2).exc)))

theorem c_Objects_object_c_PyObject_CallFinalizer_L579_thm : c_Objects_object_c_PyObject_CallFinalizer_L579_spec := by unfold c_Objects_object_c_PyObject_CallFinalizer_L579_spec c_Objects_object_c_PyObject_CallFinalizer_L579_fn; c_wp_loop

/-- Mirror of `Objects/object.c:722-757` (`PyObject_Dump`). -/
def c_Objects_object_c_PyObject_Dump_L722_fn : CFunc :=
  { name := "PyObject_Dump"
    pyFile := "Objects/object.c"
    lineStart := 722
    lineEnd := 757
    params := ["op"]
    body := (.seq (.ifElse (.call "_PyObject_IsFreed" [(.var "op")]) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "<object at %p is freed>\\n"), (.var "op")])) (.seq (.exprStmt (.call "fflush" [(.var "stderr")])) (.ret .void))) .nop) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "object address  : %p\\n"), (.var "op")])) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "object refcount : %zd\\n"), (.call "_Py_REFCNT" [(.var "op")])])) (.seq (.exprStmt (.call "fflush" [(.var "stderr")])) (.seq (.callAssign "type" "_Py_TYPE_impl" [(.var "op")]) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "object type     : %p\\n"), (.var "type")])) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "object type name: %s\\n"), (.ite (.binop .eq (.var "type") (.int 0)) (.str "NULL") (.field (.var "type") "tp_name"))])) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "object repr     : ")])) (.seq (.exprStmt (.call "fflush" [(.var "stderr")])) (.seq (.callAssign "gil" "PyGILState_Ensure" []) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "PyObject_Print" [(.var "op"), (.var "stderr"), (.int 0)])) (.seq (.exprStmt (.call "fflush" [(.var "stderr")])) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.seq (.exprStmt (.call "PyGILState_Release" [(.var "gil")])) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "\\n")])) (.exprStmt (.call "fflush" [(.var "stderr")])))))))))))))))))) }

def c_Objects_object_c_PyObject_Dump_L722_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (let s_1 := defaultCEnv "_PyObject_IsFreed" [a_op] h; ((s_1.1).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Dump_L722_fn [a_op] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyObject_IsFreed" [a_op] h; let s_2 := defaultCEnv "fprintf" [CVal.null, (CVal.str "object address  : %p\\n"), a_op] s_1.2; let s_3 := defaultCEnv "_Py_REFCNT" [a_op] s_2.2; let s_4 := defaultCEnv "fprintf" [CVal.null, (CVal.str "object refcount : %zd\\n"), s_3.1] s_3.2; let s_5 := defaultCEnv "fflush" [CVal.null] s_4.2; let s_6 := defaultCEnv "_Py_TYPE_impl" [a_op] s_5.2; let s_7 := defaultCEnv "fprintf" [CVal.null, (CVal.str "object type     : %p\\n"), s_6.1] s_6.2; let s_8 := defaultCEnv "fprintf" [CVal.null, (CVal.str "object type name: %s\\n"), (if ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy then ((CVal.str "NULL"), s_7.2) else ((fieldVal s_7.2 s_6.1 "tp_name"), s_7.2)).1] (if ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy then ((CVal.str "NULL"), s_7.2) else ((fieldVal s_7.2 s_6.1 "tp_name"), s_7.2)).2; let s_9 := defaultCEnv "fprintf" [CVal.null, (CVal.str "object repr     : ")] s_8.2; let s_10 := defaultCEnv "fflush" [CVal.null] s_9.2; let s_11 := defaultCEnv "PyGILState_Ensure" [] s_10.2; let s_12 := defaultCEnv "PyErr_GetRaisedException" [] s_11.2; let s_13 := defaultCEnv "PyObject_Print" [a_op, CVal.null, (CVal.int 0)] s_12.2; let s_14 := defaultCEnv "fflush" [CVal.null] s_13.2; let s_15 := defaultCEnv "PyErr_SetRaisedException" [s_12.1] s_14.2; let s_16 := defaultCEnv "PyGILState_Release" [s_11.1] s_15.2; let s_17 := defaultCEnv "fprintf" [CVal.null, (CVal.str "\\n")] s_16.2; let s_18 := defaultCEnv "fflush" [CVal.null] s_17.2; ((s_1.1).truthy = false → ((callCFuncHeap c_Objects_object_c_PyObject_Dump_L722_fn [a_op] h).fields = (s_18.2).fields ∧ (callCFuncHeap c_Objects_object_c_PyObject_Dump_L722_fn [a_op] h).exc = (s_18.2).exc)))

theorem c_Objects_object_c_PyObject_Dump_L722_thm : c_Objects_object_c_PyObject_Dump_L722_spec := by unfold c_Objects_object_c_PyObject_Dump_L722_spec c_Objects_object_c_PyObject_Dump_L722_fn; c_wp_loop

/-- Mirror of `Objects/object.c:844-868` (`PyObject_ASCII`). -/
def c_Objects_object_c_PyObject_ASCII_L844_fn : CFunc :=
  { name := "PyObject_ASCII"
    pyFile := "Objects/object.c"
    lineStart := 844
    lineEnd := 868
    params := ["v"]
    body := (.seq (.callAssign "repr" "PyObject_Repr" [(.var "v")]) (.seq (.ifElse (.binop .eq (.var "repr") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyUnicode_IS_ASCII" [(.var "repr")]) (.ret (.var "repr")) .nop) (.seq (.callAssign "ascii" "_PyUnicode_AsASCIIString" [(.var "repr"), (.str "backslashreplace")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "repr")])) (.seq (.ifElse (.binop .eq (.var "ascii") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyUnicode_DecodeASCII" [(.call "PyBytes_AS_STRING" [(.var "ascii")]), (.call "PyBytes_GET_SIZE" [(.var "ascii")]), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ascii")])) (.ret (.var "res")))))))))) }

def c_Objects_object_c_PyObject_ASCII_L844_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (let s_1 := defaultCEnv "PyObject_Repr" [a_v] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_ASCII_L844_fn [a_v] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_Repr" [a_v] h; let s_2 := defaultCEnv "PyUnicode_IS_ASCII" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_ASCII_L844_fn [a_v] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyObject_Repr" [a_v] h; let s_2 := defaultCEnv "PyUnicode_IS_ASCII" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyUnicode_AsASCIIString" [s_1.1, (CVal.str "backslashreplace")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_ASCII_L844_fn [a_v] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_Repr" [a_v] h; let s_2 := defaultCEnv "PyUnicode_IS_ASCII" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyUnicode_AsASCIIString" [s_1.1, (CVal.str "backslashreplace")] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_1.1] s_3.2; let s_5 := defaultCEnv "PyBytes_AS_STRING" [s_3.1] s_4.2; let s_6 := defaultCEnv "PyBytes_GET_SIZE" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyUnicode_DecodeASCII" [s_5.1, s_6.1, (CVal.int 0)] s_6.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_ASCII_L844_fn [a_v] h = s_7.1)))

theorem c_Objects_object_c_PyObject_ASCII_L844_thm : c_Objects_object_c_PyObject_ASCII_L844_spec := by unfold c_Objects_object_c_PyObject_ASCII_L844_spec c_Objects_object_c_PyObject_ASCII_L844_fn; c_wp_loop

/-- Mirror of `Objects/object.c:1159-1177` (`PyObject_Hash`). -/
def c_Objects_object_c_PyObject_Hash_L1159_fn : CFunc :=
  { name := "PyObject_Hash"
    pyFile := "Objects/object.c"
    lineStart := 1159
    lineEnd := 1177
    params := ["v"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "v")]) (.seq (.ifElse (.binop .ne (.field (.var "tp") "tp_hash") (.int 0)) (.ret (.call "indirect_call" [(.var "v")])) .nop) (.seq (.ifElse (.unop .not (.call "_PyType_IsReady" [(.var "tp")])) (.seq (.ifElse (.binop .lt (.call "PyType_Ready" [(.var "tp")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .ne (.field (.var "tp") "tp_hash") (.int 0)) (.ret (.call "indirect_call" [(.var "v")])) .nop)) .nop) (.ret (.call "PyObject_HashNotImplemented" [(.var "v")]))))) }

def c_Objects_object_c_PyObject_Hash_L1159_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "indirect_call" [a_v] s_1.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "tp_hash") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Hash_L1159_fn [a_v] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "_PyType_IsReady" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_Ready" [s_1.1] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "tp_hash") (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Hash_L1159_fn [a_v] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "_PyType_IsReady" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_Ready" [s_1.1] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_v] s_3.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "tp_hash") (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_1.1 "tp_hash") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_Hash_L1159_fn [a_v] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "_PyType_IsReady" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_Ready" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyObject_HashNotImplemented" [a_v] s_3.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "tp_hash") (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_1.1 "tp_hash") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_Hash_L1159_fn [a_v] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "_PyType_IsReady" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_HashNotImplemented" [a_v] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "tp_hash") (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_Hash_L1159_fn [a_v] h = s_3.1)))

theorem c_Objects_object_c_PyObject_Hash_L1159_thm : c_Objects_object_c_PyObject_Hash_L1159_spec := by unfold c_Objects_object_c_PyObject_Hash_L1159_spec c_Objects_object_c_PyObject_Hash_L1159_fn; c_wp_loop

/-- Mirror of `Objects/object.c:1219-1243` (`PyObject_SetAttrString`). -/
def c_Objects_object_c_PyObject_SetAttrString_L1219_fn : CFunc :=
  { name := "PyObject_SetAttrString"
    pyFile := "Objects/object.c"
    lineStart := 1219
    lineEnd := 1243
    params := ["v", "name", "w"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .and (.binop .eq (.var "w") (.int 0)) (.call "_PyErr_Occurred" [(.var "tstate")])) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "PyObject_SetAttrString() must not be called with NULL value and an exception set")])) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1Tstate" [(.var "tstate"), (.var "exc")])) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.ifElse (.binop .ne (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_setattr") (.int 0)) (.ret (.call "indirect_call" [(.var "v"), (.var "name"), (.var "w")])) .nop) (.seq (.callAssign "s" "PyUnicode_InternFromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyObject_SetAttr" [(.var "v"), (.var "s"), (.var "w")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "s")])) (.ret (.var "res"))))))))) }

def c_Objects_object_c_PyObject_SetAttrString_L1219_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal) (a_name : CVal) (a_w : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_1.2; (((evalBinOp .and (evalBinOp .eq a_w (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_SetAttrString_L1219_fn [a_v, a_name, a_w] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_v, a_name, a_w] s_3.2; (((evalBinOp .and (evalBinOp .eq a_w (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "tp_setattr") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_SetAttrString_L1219_fn [a_v, a_name, a_w] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyUnicode_InternFromString" [a_name] s_3.2; (((evalBinOp .and (evalBinOp .eq a_w (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "tp_setattr") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_SetAttrString_L1219_fn [a_v, a_name, a_w] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_v] s_2.2; let s_4 := defaultCEnv "PyUnicode_InternFromString" [a_name] s_3.2; let s_5 := defaultCEnv "PyObject_SetAttr" [a_v, s_4.1, a_w] s_4.2; (((evalBinOp .and (evalBinOp .eq a_w (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 s_3.1 "tp_setattr") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_SetAttrString_L1219_fn [a_v, a_name, a_w] h = s_5.1)))

theorem c_Objects_object_c_PyObject_SetAttrString_L1219_thm : c_Objects_object_c_PyObject_SetAttrString_L1219_spec := by unfold c_Objects_object_c_PyObject_SetAttrString_L1219_spec c_Objects_object_c_PyObject_SetAttrString_L1219_fn; c_wp_loop

/-- Mirror of `Objects/object.c:1461-1483` (`PyObject_GetOptionalAttrString`). -/
def c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn : CFunc :=
  { name := "PyObject_GetOptionalAttrString"
    pyFile := "Objects/object.c"
    lineStart := 1461
    lineEnd := 1483
    params := ["obj", "name", "result"]
    body := (.seq (.ifElse (.binop .eq (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_getattr") (.int 0)) (.seq (.callAssign "oname" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "oname") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "rc" "PyObject_GetOptionalAttr" [(.var "obj"), (.var "oname"), (.var "result")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "oname")])) (.ret (.var "rc")))))) .nop) (.seq (.exprStmt (.call "indirect_call" [(.var "obj"), (.var "name")])) (.seq (.ifElse (.binop .ne (.unop .deref (.var "result")) (.int 0)) (.ret (.int 1)) .nop) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_AttributeError")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))))))) }

def c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_result : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "PyUnicode_FromString" [a_name] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_getattr") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn [a_obj, a_name, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "PyUnicode_FromString" [a_name] s_1.2; let s_3 := defaultCEnv "PyObject_GetOptionalAttr" [a_obj, s_2.1, a_result] s_2.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_getattr") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn [a_obj, a_name, a_result] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_getattr") (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref a_result) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn [a_obj, a_name, a_result] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "indirect_call" [a_obj, a_name] s_1.2; let s_3 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_2.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_getattr") (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref a_result) (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn [a_obj, a_name, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "indirect_call" [a_obj, a_name] s_1.2; let s_3 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_2.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_getattr") (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref a_result) (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((callCFuncHeap c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn [a_obj, a_name, a_result] h).exc = none ∧ callCFuncRet c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn [a_obj, a_name, a_result] h = (CVal.int 0))))

theorem c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_thm : c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_spec := by unfold c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_spec c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_fn; c_wp_loop

/-- Mirror of `Objects/object.c:1574-1599` (`_PyObject_ComputedDictPointer`). -/
def c_Objects_object_c__PyObject_ComputedDictPointer_L1574_fn : CFunc :=
  { name := "_PyObject_ComputedDictPointer"
    pyFile := "Objects/object.c"
    lineStart := 1574
    lineEnd := 1599
    params := ["obj"]
    body := (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "obj")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "dictoffset" (.field (.var "tp") "tp_dictoffset")) (.seq (.ifElse (.binop .eq (.var "dictoffset") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "dictoffset") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "tsize" "_Py_SIZE_impl" [(.var "obj")]) (.seq (.ifElse (.binop .lt (.var "tsize") (.int 0)) (.assignLocal "tsize" (.unop .neg (.var "tsize"))) .nop) (.seq (.callAssign "size" "_PyObject_VAR_SIZE" [(.var "tp"), (.var "tsize")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.assignLocal "dictoffset" (.binop .add (.var "dictoffset") (.var "size")))))))) .nop) (.ret (.binop .add (.var "obj") (.var "dictoffset")))))))) }

def c_Objects_object_c__PyObject_ComputedDictPointer_L1574_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_dictoffset") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_ComputedDictPointer_L1574_fn [a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_Py_SIZE_impl" [a_obj] s_1.2; let s_3 := defaultCEnv "_PyObject_VAR_SIZE" [s_1.1, (evalUnOp .neg s_2.1)] s_2.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_dictoffset") (CVal.int 0))).truthy = false → ((evalBinOp .lt (fieldVal s_1.2 s_1.1 "tp_dictoffset") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_ComputedDictPointer_L1574_fn [a_obj] h = (evalBinOp .add a_obj (evalBinOp .add (fieldVal s_1.2 s_1.1 "tp_dictoffset") s_3.1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; let s_2 := defaultCEnv "_Py_SIZE_impl" [a_obj] s_1.2; let s_3 := defaultCEnv "_PyObject_VAR_SIZE" [s_1.1, s_2.1] s_2.2; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_dictoffset") (CVal.int 0))).truthy = false → ((evalBinOp .lt (fieldVal s_1.2 s_1.1 "tp_dictoffset") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c__PyObject_ComputedDictPointer_L1574_fn [a_obj] h = (evalBinOp .add a_obj (evalBinOp .add (fieldVal s_1.2 s_1.1 "tp_dictoffset") s_3.1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_obj] h; (((evalBinOp .eq (fieldVal s_1.2 s_1.1 "tp_dictoffset") (CVal.int 0))).truthy = false → ((evalBinOp .lt (fieldVal s_1.2 s_1.1 "tp_dictoffset") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c__PyObject_ComputedDictPointer_L1574_fn [a_obj] h = (evalBinOp .add a_obj (fieldVal s_1.2 s_1.1 "tp_dictoffset")))))

theorem c_Objects_object_c__PyObject_ComputedDictPointer_L1574_thm : c_Objects_object_c__PyObject_ComputedDictPointer_L1574_spec := by unfold c_Objects_object_c__PyObject_ComputedDictPointer_L1574_spec c_Objects_object_c__PyObject_ComputedDictPointer_L1574_fn; c_wp_loop

/-- Mirror of `Objects/object.c:2235-2261` (`_dir_object`). -/
def c_Objects_object_c__dir_object_L2235_fn : CFunc :=
  { name := "_dir_object"
    pyFile := "Objects/object.c"
    lineStart := 2235
    lineEnd := 2261
    params := ["obj"]
    body := (.seq (.callAssign "dirfunc" "_PyObject_LookupSpecial" [(.var "obj"), (.unop .addr (.opaque "_Py_ID:__dir__" []))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "dirfunc") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "object does not provide __dir__")])) .nop) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "_PyObject_CallNoArgs" [(.var "dirfunc")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dirfunc")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "sorted" "PySequence_List" [(.var "result")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.ifElse (.binop .eq (.var "sorted") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "PyList_Sort" [(.var "sorted")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "sorted")])) (.ret (.int 0))) .nop) (.ret (.var "sorted")))))))))))) }

def c_Objects_object_c__dir_object_L2235_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal),
    (let s_1 := defaultCEnv "_PyObject_LookupSpecial" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__dir__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Objects_object_c__dir_object_L2235_fn [a_obj] h).exc.isSome = true ∧ callCFuncRet c_Objects_object_c__dir_object_L2235_fn [a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_LookupSpecial" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__dir__" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Objects_object_c__dir_object_L2235_fn [a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_LookupSpecial" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__dir__" []))] h; let s_2 := defaultCEnv "_PyObject_CallNoArgs" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c__dir_object_L2235_fn [a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_LookupSpecial" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__dir__" []))] h; let s_2 := defaultCEnv "_PyObject_CallNoArgs" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PySequence_List" [s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_object_c__dir_object_L2235_fn [a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_LookupSpecial" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__dir__" []))] h; let s_2 := defaultCEnv "_PyObject_CallNoArgs" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PySequence_List" [s_2.1] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_2.1] s_4.2; let s_6 := defaultCEnv "PyList_Sort" [s_4.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = true → (callCFuncRet c_Objects_object_c__dir_object_L2235_fn [a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_LookupSpecial" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__dir__" []))] h; let s_2 := defaultCEnv "_PyObject_CallNoArgs" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PySequence_List" [s_2.1] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_2.1] s_4.2; let s_6 := defaultCEnv "PyList_Sort" [s_4.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = false → (callCFuncRet c_Objects_object_c__dir_object_L2235_fn [a_obj] h = s_4.1)))

theorem c_Objects_object_c__dir_object_L2235_thm : c_Objects_object_c__dir_object_L2235_spec := by unfold c_Objects_object_c__dir_object_L2235_spec c_Objects_object_c__dir_object_L2235_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:1439-1466` (`odict_repr`). -/
def c_Objects_odictobject_c_odict_repr_L1439_fn : CFunc :=
  { name := "odict_repr"
    pyFile := "Objects/odictobject.c"
    lineStart := 1439
    lineEnd := 1466
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.seq (.assignLocal "result" (.int 0)) (.assignLocal "dcopy" (.int 0))) (.seq (.ifElse (.binop .eq (.call "PyDict_GET_SIZE" [(.var "self")]) (.int 0)) (.ret (.call "PyUnicode_FromFormat" [(.str "%s()"), (.call "_PyType_Name" [(.call "_Py_TYPE_impl" [(.var "self")])])])) .nop) (.seq (.callAssign "i" "Py_ReprEnter" [(.var "self")]) (.seq (.ifElse (.binop .ne (.var "i") (.int 0)) (.ret (.ite (.binop .gt (.var "i") (.int 0)) (.call "PyUnicode_FromString" [(.str "...")]) (.int 0))) .nop) (.seq (.callAssign "dcopy" "PyDict_Copy" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "dcopy") (.int 0)) .nop .nop) (.seq (.callAssign "result" "PyUnicode_FromFormat" [(.str "%s(%R)"), (.call "_PyType_Name" [(.call "_Py_TYPE_impl" [(.var "self")])]), (.var "dcopy")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dcopy")])) (.seq (.exprStmt (.call "Py_ReprLeave" [(.var "self")])) (.ret (.var "result")))))))))))) }

def c_Objects_odictobject_c_odict_repr_L1439_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (let s_1 := defaultCEnv "PyDict_GET_SIZE" [a_op] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_op] s_1.2; let s_3 := defaultCEnv "_PyType_Name" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s()"), s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_repr_L1439_fn [a_op] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyDict_GET_SIZE" [a_op] h; let s_2 := defaultCEnv "Py_ReprEnter" [a_op] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [(CVal.str "...")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_repr_L1439_fn [a_op] h = (if ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy then (s_3.1, s_3.2) else ((CVal.int 0), s_2.2)).1))) ∧
    (let s_1 := defaultCEnv "PyDict_GET_SIZE" [a_op] h; let s_2 := defaultCEnv "Py_ReprEnter" [a_op] s_1.2; let s_3 := defaultCEnv "PyDict_Copy" [a_op] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_op] s_3.2; let s_5 := defaultCEnv "_PyType_Name" [s_4.1] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s(%R)"), s_5.1, s_3.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odict_repr_L1439_fn [a_op] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyDict_GET_SIZE" [a_op] h; let s_2 := defaultCEnv "Py_ReprEnter" [a_op] s_1.2; let s_3 := defaultCEnv "PyDict_Copy" [a_op] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_op] s_3.2; let s_5 := defaultCEnv "_PyType_Name" [s_4.1] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s(%R)"), s_5.1, s_3.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odict_repr_L1439_fn [a_op] h = s_6.1)))

theorem c_Objects_odictobject_c_odict_repr_L1439_thm : c_Objects_odictobject_c_odict_repr_L1439_spec := by unfold c_Objects_odictobject_c_odict_repr_L1439_spec c_Objects_odictobject_c_odict_repr_L1439_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:1881-1898` (`odictiter_reduce`). -/
def c_Objects_odictobject_c_odictiter_reduce_L1881_fn : CFunc :=
  { name := "odictiter_reduce"
    pyFile := "Objects/odictobject.c"
    lineStart := 1881
    lineEnd := 1898
    params := ["op", "_unused_ignored"]
    body := (.seq (.assignLocal "di" (.var "op")) (.seq (.assignLocal "tmp" (.unop .deref (.var "di"))) (.seq (.exprStmt (.call "Py_XINCREF" [(.field (.var "tmp") "di_odict")])) (.seq (.exprStmt (.call "Py_XINCREF" [(.field (.var "tmp") "di_current")])) (.seq (.callAssign "list" "PySequence_List" [(.unop .addr (.var "tmp"))]) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "tmp") "di_odict")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "tmp") "di_current")])) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "Py_BuildValue" [(.str "N(N)"), (.call "_PyEval_GetBuiltin" [(.unop .addr (.opaque "_Py_ID:iter" []))]), (.var "list")])))))))))) }

def c_Objects_odictobject_c_odictiter_reduce_L1881_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "Py_XINCREF" [(fieldVal h (evalUnOp .deref a_op) "di_odict")] h; let s_2 := defaultCEnv "Py_XINCREF" [(fieldVal s_1.2 (evalUnOp .deref a_op) "di_current")] s_1.2; let s_3 := defaultCEnv "PySequence_List" [(evalUnOp .addr (evalUnOp .deref a_op))] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c_odictiter_reduce_L1881_fn [a_op, a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_XINCREF" [(fieldVal h (evalUnOp .deref a_op) "di_odict")] h; let s_2 := defaultCEnv "Py_XINCREF" [(fieldVal s_1.2 (evalUnOp .deref a_op) "di_current")] s_1.2; let s_3 := defaultCEnv "PySequence_List" [(evalUnOp .addr (evalUnOp .deref a_op))] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [(fieldVal s_3.2 (evalUnOp .deref a_op) "di_odict")] s_3.2; let s_5 := defaultCEnv "Py_XDECREF" [(fieldVal s_4.2 (evalUnOp .deref a_op) "di_current")] s_4.2; let s_6 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:iter" []))] s_5.2; let s_7 := defaultCEnv "Py_BuildValue" [(CVal.str "N(N)"), s_6.1, s_3.1] s_6.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c_odictiter_reduce_L1881_fn [a_op, a__unused_ignored] h = s_7.1)))

theorem c_Objects_odictobject_c_odictiter_reduce_L1881_thm : c_Objects_odictobject_c_odictiter_reduce_L1881_spec := by unfold c_Objects_odictobject_c_odictiter_reduce_L1881_spec c_Objects_odictobject_c_odictiter_reduce_L1881_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:33-50` (`_PyPegen_seq_insert_in_front`). -/
def c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_seq_insert_in_front"
    pyFile := "Parser/action_helpers.c"
    lineStart := 33
    lineEnd := 50
    params := ["p", "a", "seq"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "a") (.int 0))])) (.seq (.ifElse (.unop .not (.var "seq")) (.ret (.call "_PyPegen_singleton_seq" [(.var "p"), (.var "a")])) .nop) (.seq (.callAssign "new_seq" "_Py_asdl_generic_seq_new" [(.binop .add (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size")) (.int 1)), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.var "a")) (.seq (.seq (.seq (.assignLocal "i" (.int 1)) (.assignLocal "l" (.ite (.binop .eq (.var "new_seq") (.int 0)) (.int 0) (.field (.var "new_seq") "size")))) (.whileLoop fuel (.binop .lt (.var "i") (.var "l")) (.seq (.exprStmt (.index (.field (.var "seq") "elements") (.binop .sub (.var "i") (.int 1)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq")))))))) }

def c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (a_a : CVal) (o_seq : Nat),
    (let s_1 := defaultCEnv "_PyPegen_singleton_seq" [(CVal.ptr o_p), a_a] h; (((evalUnOp .not (CVal.ptr o_seq))).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_fn (fuel + 2)) [(CVal.ptr o_p), a_a, (CVal.ptr o_seq)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_generic_seq_new" [(evalBinOp .add (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1 (CVal.int 1)), ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not (CVal.ptr o_seq))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_fn (fuel + 2)) [(CVal.ptr o_p), a_a, (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_generic_seq_new" [(evalBinOp .add (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1 (CVal.int 1)), ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not (CVal.ptr o_seq))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 1) (if ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((fieldVal s_1.2 s_1.1 "size"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_fn (fuel + 2)) [(CVal.ptr o_p), a_a, (CVal.ptr o_seq)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_generic_seq_new" [(evalBinOp .add (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1 (CVal.int 1)), ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not (CVal.ptr o_seq))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 1) (if ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((fieldVal s_1.2 s_1.1 "size"), s_1.2)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 1)) (if ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((fieldVal s_1.2 s_1.1 "size"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_fn (fuel + 2)) [(CVal.ptr o_p), a_a, (CVal.ptr o_seq)] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_thm : c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_spec := by unfold c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_spec c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:54-71` (`_PyPegen_seq_append_to_end`). -/
def c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_seq_append_to_end"
    pyFile := "Parser/action_helpers.c"
    lineStart := 54
    lineEnd := 71
    params := ["p", "seq", "a"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "a") (.int 0))])) (.seq (.ifElse (.unop .not (.var "seq")) (.ret (.call "_PyPegen_singleton_seq" [(.var "p"), (.var "a")])) .nop) (.seq (.callAssign "new_seq" "_Py_asdl_generic_seq_new" [(.binop .add (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size")) (.int 1)), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "l" (.ite (.binop .eq (.var "new_seq") (.int 0)) (.int 0) (.field (.var "new_seq") "size")))) (.whileLoop fuel (.binop .lt (.binop .add (.var "i") (.int 1)) (.var "l")) (.seq (.exprStmt (.index (.field (.var "seq") "elements") (.var "i"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.var "a")) (.ret (.var "new_seq")))))))) }

def c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_seq : Nat) (a_a : CVal),
    (let s_1 := defaultCEnv "_PyPegen_singleton_seq" [(CVal.ptr o_p), a_a] h; (((evalUnOp .not (CVal.ptr o_seq))).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq), a_a] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_generic_seq_new" [(evalBinOp .add (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1 (CVal.int 1)), ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not (CVal.ptr o_seq))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq), a_a] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_generic_seq_new" [(evalBinOp .add (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1 (CVal.int 1)), ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not (CVal.ptr o_seq))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((fieldVal s_1.2 s_1.1 "size"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq), a_a] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_generic_seq_new" [(evalBinOp .add (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1 (CVal.int 1)), ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not (CVal.ptr o_seq))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((fieldVal s_1.2 s_1.1 "size"), s_1.2)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.int 1)) (if ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((fieldVal s_1.2 s_1.1 "size"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq), a_a] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_thm : c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_spec := by unfold c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_spec c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:74-82` (`_get_flattened_seq_size`). -/
def c_Parser_action_helpers_c__get_flattened_seq_size_L74_fn (fuel : Nat) : CFunc :=
  { name := "_get_flattened_seq_size"
    pyFile := "Parser/action_helpers.c"
    lineStart := 74
    lineEnd := 82
    params := ["seqs"]
    body := (.seq (.assignLocal "size" (.int 0)) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "l" (.ite (.binop .eq (.var "seqs") (.int 0)) (.int 0) (.field (.var "seqs") "size")))) (.whileLoop fuel (.binop .lt (.var "i") (.var "l")) (.seq (.seq (.assignLocal "inner_seq" (.index (.field (.var "seqs") "elements") (.var "i"))) (.assignLocal "size" (.binop .add (.var "size") (.ite (.binop .eq (.var "inner_seq") (.int 0)) (.int 0) (.field (.var "inner_seq") "size"))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "size")))) }

def c_Parser_action_helpers_c__get_flattened_seq_size_L74_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_seqs : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seqs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seqs "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__get_flattened_seq_size_L74_fn (fuel + 2)) [(CVal.ptr o_seqs)] h = (CVal.int 0)))

theorem c_Parser_action_helpers_c__get_flattened_seq_size_L74_thm : c_Parser_action_helpers_c__get_flattened_seq_size_L74_spec := by unfold c_Parser_action_helpers_c__get_flattened_seq_size_L74_spec c_Parser_action_helpers_c__get_flattened_seq_size_L74_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:86-106` (`_PyPegen_seq_flatten`). -/
def c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_seq_flatten"
    pyFile := "Parser/action_helpers.c"
    lineStart := 86
    lineEnd := 106
    params := ["p", "seqs"]
    body := (.seq (.callAssign "flattened_seq_size" "_get_flattened_seq_size" [(.var "seqs")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "flattened_seq_size") (.int 0))])) (.seq (.callAssign "flattened_seq" "_Py_asdl_generic_seq_new" [(.var "flattened_seq_size"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "flattened_seq")) (.ret (.int 0)) .nop) (.seq (.assignLocal "flattened_seq_idx" (.int 0)) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "l" (.ite (.binop .eq (.var "seqs") (.int 0)) (.int 0) (.field (.var "seqs") "size")))) (.whileLoop fuel (.binop .lt (.var "i") (.var "l")) (.seq (.seq (.assignLocal "inner_seq" (.index (.field (.var "seqs") "elements") (.var "i"))) (.seq (.seq (.assignLocal "j" (.int 0)) (.assignLocal "li" (.ite (.binop .eq (.var "inner_seq") (.int 0)) (.int 0) (.field (.var "inner_seq") "size")))) (.whileLoop fuel (.binop .lt (.var "j") (.var "li")) (.seq (.exprStmt (.index (.field (.var "inner_seq") "elements") (.var "j"))) (.assignLocal "j" (.binop .add (.var "j") (.int 1))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "flattened_seq_idx") (.var "flattened_seq_size"))])) (.ret (.var "flattened_seq"))))))))) }

def c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_seqs : Nat),
    (let s_1 := defaultCEnv "_get_flattened_seq_size" [(CVal.ptr o_seqs)] h; let s_2 := defaultCEnv "_Py_asdl_generic_seq_new" [s_1.1, (s_1.2.fields o_p "arena")] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seqs)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_get_flattened_seq_size" [(CVal.ptr o_seqs)] h; let s_2 := defaultCEnv "_Py_asdl_generic_seq_new" [s_1.1, (s_1.2.fields o_p "arena")] s_1.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seqs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_seqs "size"), s_2.2)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seqs)] h = s_2.1)))

theorem c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_thm : c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_spec := by unfold c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_spec c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:143-161` (`_PyPegen_seq_count_dots`). -/
def c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_seq_count_dots"
    pyFile := "Parser/action_helpers.c"
    lineStart := 143
    lineEnd := 161
    params := ["seq"]
    body := (.seq (.assignLocal "number_of_dots" (.int 0)) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "l" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size")))) (.whileLoop fuel (.binop .lt (.var "i") (.var "l")) (.seq (.seq (.assignLocal "current_expr" (.index (.field (.var "seq") "elements") (.var "i"))) (.switch (.field (.var "current_expr") "type") [(52, (.assignLocal "number_of_dots" (.binop .add (.var "number_of_dots") (.int 3)))), (23, (.assignLocal "number_of_dots" (.binop .add (.var "number_of_dots") (.int 1))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "number_of_dots")))) }

def c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_seq : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_fn (fuel + 2)) [(CVal.ptr o_seq)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → (fieldVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_seq "elements") (CVal.int 0)) "type") = CVal.int 52 → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_fn (fuel + 2)) [(CVal.ptr o_seq)] h = (evalBinOp .add (CVal.int 0) (CVal.int 3)))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → (fieldVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_seq "elements") (CVal.int 0)) "type") = CVal.int 23 → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_fn (fuel + 2)) [(CVal.ptr o_seq)] h = (evalBinOp .add (CVal.int 0) (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → (∀ k ∈ [52, 23], (fieldVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_seq "elements") (CVal.int 0)) "type") ≠ CVal.int k) → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_fn (fuel + 2)) [(CVal.ptr o_seq)] h = (CVal.int 0)))

theorem c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_thm : c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_spec := by unfold c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_spec c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_fn; c_wp_loop

/-- Mirror of `Objects/object.c:3142-3170` (`Py_ReprLeave`). -/
def c_Objects_object_c_Py_ReprLeave_L3142_fn (fuel : Nat) : CFunc :=
  { name := "Py_ReprLeave"
    pyFile := "Objects/object.c"
    lineStart := 3142
    lineEnd := 3170
    params := ["obj"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "dict" "PyThreadState_GetDict" []) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) .nop .nop) (.seq (.callAssign "list" "PyDict_GetItemWithError" [(.var "dict"), (.unop .addr (.opaque "_Py_ID:Py_Repr" []))]) (.seq (.ifElse (.binop .or (.binop .eq (.var "list") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "list")]), (.binop .shl (.int 1) (.int 25))]))) .nop .nop) (.seq (.callAssign "i" "PyList_GET_SIZE" [(.var "list")]) (.seq (.whileLoop fuel (.binop .ge (.binop .sub (.var "i") (.int 1)) (.int 0)) (.ifElse (.binop .eq (.index (.field (.var "list") "ob_item") (.var "i")) (.var "obj")) (.exprStmt (.call "PyList_SetSlice" [(.var "list"), (.var "i"), (.binop .add (.var "i") (.int 1)), (.int 0)])) .nop)) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")]))))))))) }

def c_Objects_object_c_Py_ReprLeave_L3142_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_obj : CVal),
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "PyThreadState_GetDict" [] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemWithError" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:Py_Repr" []))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_4.2; let s_6 := defaultCEnv "PyList_GET_SIZE" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyErr_SetRaisedException" [s_1.1] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq s_3.1 (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = true → ((evalBinOp .ge (evalBinOp .sub s_6.1 (CVal.int 1)) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_object_c_Py_ReprLeave_L3142_fn (fuel + 2)) [a_obj] h).fields = (s_7.2).fields ∧ (callCFuncHeap (c_Objects_object_c_Py_ReprLeave_L3142_fn (fuel + 2)) [a_obj] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "PyThreadState_GetDict" [] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemWithError" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:Py_Repr" []))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_4.2; let s_6 := defaultCEnv "PyList_GET_SIZE" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyErr_SetRaisedException" [s_1.1] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq s_3.1 (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_6.1 (CVal.int 1)) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_object_c_Py_ReprLeave_L3142_fn (fuel + 2)) [a_obj] h).fields = (s_7.2).fields ∧ (callCFuncHeap (c_Objects_object_c_Py_ReprLeave_L3142_fn (fuel + 2)) [a_obj] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "PyThreadState_GetDict" [] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemWithError" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:Py_Repr" []))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_4.2; let s_6 := defaultCEnv "PyList_GET_SIZE" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyErr_SetRaisedException" [s_1.1] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_3.1 (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = true → ((evalBinOp .ge (evalBinOp .sub s_6.1 (CVal.int 1)) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_object_c_Py_ReprLeave_L3142_fn (fuel + 2)) [a_obj] h).fields = (s_7.2).fields ∧ (callCFuncHeap (c_Objects_object_c_Py_ReprLeave_L3142_fn (fuel + 2)) [a_obj] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "PyThreadState_GetDict" [] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemWithError" [s_2.1, (evalUnOp .addr (CVal.opaque "_Py_ID:Py_Repr" []))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_4.2; let s_6 := defaultCEnv "PyList_GET_SIZE" [s_3.1] s_5.2; let s_7 := defaultCEnv "PyErr_SetRaisedException" [s_1.1] s_6.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_3.1 (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_6.1 (CVal.int 1)) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_object_c_Py_ReprLeave_L3142_fn (fuel + 2)) [a_obj] h).fields = (s_7.2).fields ∧ (callCFuncHeap (c_Objects_object_c_Py_ReprLeave_L3142_fn (fuel + 2)) [a_obj] h).exc = (s_7.2).exc)))

theorem c_Objects_object_c_Py_ReprLeave_L3142_thm : c_Objects_object_c_Py_ReprLeave_L3142_spec := by unfold c_Objects_object_c_Py_ReprLeave_L3142_spec c_Objects_object_c_Py_ReprLeave_L3142_fn; c_wp_loop

/-- Mirror of `Objects/object.c:3412-3427` (`PyRefTracer_SetTracer`). -/
def c_Objects_object_c_PyRefTracer_SetTracer_L3412_fn : CFunc :=
  { name := "PyRefTracer_SetTracer"
    pyFile := "Objects/object.c"
    lineStart := 3412
    lineEnd := 3427
    params := ["tracer", "data"]
    body := (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.exprStmt (.call "_PyEval_StopTheWorldAll" [(.unop .addr (.var "_PyRuntime"))])) (.seq (.ifElse (.binop .ne (.field (.field (.var "_PyRuntime") "ref_tracer") "tracer_func") (.int 0)) (.seq (.seq (.assignLocal "tracer" (.unop .addr (.field (.var "_PyRuntime") "ref_tracer"))) (.ifElse (.binop .ne (.field (.var "tracer") "tracer_func") (.int 0)) (.seq (.assignLocal "data" (.field (.var "tracer") "tracer_data")) (.exprStmt (.call "tracer_func" [(.int 0), (.int 2), (.var "data")]))) .nop)) (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "_PyEval_StartTheWorldAll" [(.unop .addr (.var "_PyRuntime"))])) (.ret (.unop .neg (.int 1)))) .nop)) .nop) (.seq (.assignField (.field (.var "_PyRuntime") "ref_tracer") "tracer_func" (.var "tracer")) (.seq (.assignField (.field (.var "_PyRuntime") "ref_tracer") "tracer_data" (.var "data")) (.seq (.exprStmt (.call "_PyEval_StartTheWorldAll" [(.unop .addr (.var "_PyRuntime"))])) (.ret (.int 0)))))))) }

def c_Objects_object_c_PyRefTracer_SetTracer_L3412_spec : Prop :=
  ∀ (h : CHeap) (o_tracer : Nat) (a_data : CVal),
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "_PyEval_StopTheWorldAll" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "tracer_func" [(CVal.int 0), (CVal.int 2), (fieldVal s_2.2 (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref_tracer")) "tracer_data")] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ref_tracer") "tracer_func") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref_tracer")) "tracer_func") (CVal.int 0))).truthy = true → (s_4.1).truthy = true → (callCFuncRet c_Objects_object_c_PyRefTracer_SetTracer_L3412_fn [(CVal.ptr o_tracer), a_data] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "_PyEval_StopTheWorldAll" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "tracer_func" [(CVal.int 0), (CVal.int 2), (fieldVal s_2.2 (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref_tracer")) "tracer_data")] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ref_tracer") "tracer_func") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref_tracer")) "tracer_func") (CVal.int 0))).truthy = true → (s_4.1).truthy = false → (callCFuncRet c_Objects_object_c_PyRefTracer_SetTracer_L3412_fn [(CVal.ptr o_tracer), a_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "_PyEval_StopTheWorldAll" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ref_tracer") "tracer_func") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref_tracer")) "tracer_func") (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Objects_object_c_PyRefTracer_SetTracer_L3412_fn [(CVal.ptr o_tracer), a_data] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "_PyEval_StopTheWorldAll" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ref_tracer") "tracer_func") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 (evalUnOp .addr (fieldVal s_2.2 CVal.null "ref_tracer")) "tracer_func") (CVal.int 0))).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Objects_object_c_PyRefTracer_SetTracer_L3412_fn [(CVal.ptr o_tracer), a_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "_PyEval_StopTheWorldAll" [(evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .ne (fieldVal s_2.2 (fieldVal s_2.2 CVal.null "ref_tracer") "tracer_func") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_object_c_PyRefTracer_SetTracer_L3412_fn [(CVal.ptr o_tracer), a_data] h = (CVal.int 0))))

theorem c_Objects_object_c_PyRefTracer_SetTracer_L3412_thm : c_Objects_object_c_PyRefTracer_SetTracer_L3412_spec := by unfold c_Objects_object_c_PyRefTracer_SetTracer_L3412_spec c_Objects_object_c_PyRefTracer_SetTracer_L3412_fn; c_wp_loop

/-- Mirror of `Objects/object.c:3506-3513` (`_PyObject_VisitType`). -/
def c_Objects_object_c__PyObject_VisitType_L3506_fn : CFunc :=
  { name := "_PyObject_VisitType"
    pyFile := "Objects/object.c"
    lineStart := 3506
    lineEnd := 3513
    params := ["op", "visit", "arg"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "tp" "_Py_TYPE_impl" [(.var "op")]) (.seq (.ifElse (.var "tp") (.seq (.callAssign "vret" "visit" [(.var "tp"), (.var "arg")]) (.ifElse (.var "vret") (.ret (.var "vret")) .nop)) .nop) (.ret (.int 0))))) }

def c_Objects_object_c__PyObject_VisitType_L3506_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_visit : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_op] h; let s_2 := defaultCEnv "visit" [s_1.1, a_arg] s_1.2; ((s_1.1).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Objects_object_c__PyObject_VisitType_L3506_fn [a_op, a_visit, a_arg] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_op] h; let s_2 := defaultCEnv "visit" [s_1.1, a_arg] s_1.2; ((s_1.1).truthy = true → (s_2.1).truthy = false → (callCFuncRet c_Objects_object_c__PyObject_VisitType_L3506_fn [a_op, a_visit, a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_op] h; ((s_1.1).truthy = false → (callCFuncRet c_Objects_object_c__PyObject_VisitType_L3506_fn [a_op, a_visit, a_arg] h = (CVal.int 0))))

theorem c_Objects_object_c__PyObject_VisitType_L3506_thm : c_Objects_object_c__PyObject_VisitType_L3506_spec := by unfold c_Objects_object_c__PyObject_VisitType_L3506_spec c_Objects_object_c__PyObject_VisitType_L3506_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:561-594` (`_odict_resize`). -/
def c_Objects_odictobject_c__odict_resize_L561_fn (fuel : Nat) : CFunc :=
  { name := "_odict_resize"
    pyFile := "Objects/odictobject.c"
    lineStart := 561
    lineEnd := 594
    params := ["od"]
    body := (.seq (.assignLocal "size" (.binop .shl (.int 1) (.field (.field (.var "od") "ma_keys") "dk_log2_size"))) (.seq (.assignLocal "fast_nodes" (.ite (.binop .gt (.var "size") (.binop .div (.int 9223372036854775807) (.opaque "sizeof__ODictNode__" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.var "size") (.opaque "sizeof__ODictNode__" []))]))) (.seq (.ifElse (.binop .eq (.var "fast_nodes") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.assignIndex (.var "fast_nodes") (.var "i") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "node" (.field (.var "od") "od_first")) (.whileLoop fuel (.binop .ne (.var "node") (.int 0)) (.seq (.seq (.callAssign "i" "_odict_get_index_raw" [(.var "od"), (.field (.var "node") "key"), (.field (.var "node") "hash")]) (.seq (.ifElse (.binop .lt (.var "i") (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.var "fast_nodes")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignIndex (.var "fast_nodes") (.var "i") (.var "node")))) (.assignLocal "node" (.field (.var "node") "next"))))) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "od") "od_fast_nodes")])) (.seq (.assignField (.var "od") "od_fast_nodes" (.var "fast_nodes")) (.seq (.assignField (.var "od") "od_fast_nodes_size" (.var "size")) (.seq (.assignField (.var "od") "od_resize_sentinel" (.field (.var "od") "ma_keys")) (.ret (.int 0))))))))))) }

def c_Objects_odictobject_c__odict_resize_L561_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_od : Nat),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (CVal.opaque "sizeof__ODictNode__" []))] h; (((evalBinOp .eq (if ((evalBinOp .gt (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__ODictNode__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Objects_odictobject_c__odict_resize_L561_fn (fuel + 2)) [(CVal.ptr o_od)] h).exc.isSome = true ∧ callCFuncRet (c_Objects_odictobject_c__odict_resize_L561_fn (fuel + 2)) [(CVal.ptr o_od)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (CVal.opaque "sizeof__ODictNode__" []))] h; (((evalBinOp .eq (if ((evalBinOp .gt (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__ODictNode__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")))).truthy = false → ((evalBinOp .ne ((if ((evalBinOp .gt (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__ODictNode__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).2.fields o_od "od_first") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Objects_odictobject_c__odict_resize_L561_fn (fuel + 2)) [(CVal.ptr o_od)] h).fields o_od "od_fast_nodes" = (if ((evalBinOp .gt (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__ODictNode__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 ∧ (callCFuncHeap (c_Objects_odictobject_c__odict_resize_L561_fn (fuel + 2)) [(CVal.ptr o_od)] h).fields o_od "od_fast_nodes_size" = (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) ∧ (∀ f' : String, f' ≠ "od_fast_nodes" → f' ≠ "od_fast_nodes_size" → f' ≠ "od_resize_sentinel" → (callCFuncHeap (c_Objects_odictobject_c__odict_resize_L561_fn (fuel + 2)) [(CVal.ptr o_od)] h).fields o_od f' = h.fields o_od f') ∧ callCFuncRet (c_Objects_odictobject_c__odict_resize_L561_fn (fuel + 2)) [(CVal.ptr o_od)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (CVal.opaque "sizeof__ODictNode__" []))] h; (((evalBinOp .eq (if ((evalBinOp .gt (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__ODictNode__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")))).truthy = false → ((evalBinOp .ne ((setIndexVal (if ((evalBinOp .gt (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__ODictNode__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).2 (if ((evalBinOp .gt (evalBinOp .shl (CVal.int 1) (fieldVal h (h.fields o_od "ma_keys") "dk_log2_size")) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof__ODictNode__" [])))).truthy then ((CVal.int 0), h) else (s_1.1, s_1.2)).1 (CVal.int 0) (CVal.int 0)).fields o_od "od_first") (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_odictobject_c__odict_resize_L561_fn (fuel + 2)) [(CVal.ptr o_od)] h = (CVal.int 0))))

theorem c_Objects_odictobject_c__odict_resize_L561_thm : c_Objects_odictobject_c__odict_resize_L561_spec := by unfold c_Objects_odictobject_c__odict_resize_L561_spec c_Objects_odictobject_c__odict_resize_L561_fn; c_wp_loop

/-- Mirror of `Objects/odictobject.c:762-792` (`_odict_clear_node`). -/
def c_Objects_odictobject_c__odict_clear_node_L762_fn : CFunc :=
  { name := "_odict_clear_node"
    pyFile := "Objects/odictobject.c"
    lineStart := 762
    lineEnd := 792
    params := ["od", "node", "key", "hash"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.field (.var "od") "od_first") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "i" "_odict_get_index" [(.var "od"), (.var "key"), (.var "hash")]) (.seq (.ifElse (.binop .lt (.var "i") (.int 0)) (.ret (.ite (.call "PyErr_Occurred" []) (.unop .neg (.int 1)) (.int 0))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.assignLocal "node" (.index (.field (.var "od") "od_fast_nodes") (.var "i"))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignIndex (.field (.var "od") "od_fast_nodes") (.var "i") (.int 0)) (.seq (.exprStmt (.call "_odict_remove_node" [(.var "od"), (.var "node")])) (.seq (.seq (.exprStmt (.call "Py_DECREF" [(.field (.var "node") "key")])) (.exprStmt (.call "PyMem_Free" [(.var "node")]))) (.ret (.int 0))))))))))))) }

def c_Objects_odictobject_c__odict_clear_node_L762_spec : Prop :=
  ∀ (h : CHeap) (o_od : Nat) (o_node : Nat) (a_key : CVal) (a_hash : CVal),
    (((evalBinOp .eq (h.fields o_od "od_first") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c__odict_clear_node_L762_fn [(CVal.ptr o_od), (CVal.ptr o_node), a_key, a_hash] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_odict_get_index" [(CVal.ptr o_od), a_key, a_hash] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq (h.fields o_od "od_first") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c__odict_clear_node_L762_fn [(CVal.ptr o_od), (CVal.ptr o_node), a_key, a_hash] h = (if (s_2.1).truthy then ((evalUnOp .neg (CVal.int 1)), s_2.2) else ((CVal.int 0), s_2.2)).1))) ∧
    (let s_1 := defaultCEnv "_odict_get_index" [(CVal.ptr o_od), a_key, a_hash] h; (((evalBinOp .eq (h.fields o_od "od_first") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_node) (CVal.int 0))).truthy = true → ((evalBinOp .eq (indexVal s_1.2 (s_1.2.fields o_od "od_fast_nodes") s_1.1) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_odictobject_c__odict_clear_node_L762_fn [(CVal.ptr o_od), (CVal.ptr o_node), a_key, a_hash] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_odict_get_index" [(CVal.ptr o_od), a_key, a_hash] h; (((evalBinOp .eq (h.fields o_od "od_first") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_node) (CVal.int 0))).truthy = true → ((evalBinOp .eq (indexVal s_1.2 (s_1.2.fields o_od "od_fast_nodes") s_1.1) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c__odict_clear_node_L762_fn [(CVal.ptr o_od), (CVal.ptr o_node), a_key, a_hash] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_odict_get_index" [(CVal.ptr o_od), a_key, a_hash] h; (((evalBinOp .eq (h.fields o_od "od_first") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_node) (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.ptr o_node) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_odictobject_c__odict_clear_node_L762_fn [(CVal.ptr o_od), (CVal.ptr o_node), a_key, a_hash] h = (CVal.int 0))))

theorem c_Objects_odictobject_c__odict_clear_node_L762_thm : c_Objects_odictobject_c__odict_clear_node_L762_spec := by unfold c_Objects_odictobject_c__odict_clear_node_L762_spec c_Objects_odictobject_c__odict_clear_node_L762_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:180-194` (`_PyPegen_map_names_to_ids`). -/
def c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_map_names_to_ids"
    pyFile := "Parser/action_helpers.c"
    lineStart := 180
    lineEnd := 194
    params := ["p", "seq"]
    body := (.seq (.assignLocal "len" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "len") (.int 0))])) (.seq (.callAssign "new_seq" "_Py_asdl_identifier_seq_new" [(.var "len"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "e" (.index (.field (.var "seq") "typed_elements") (.var "i"))) (.exprStmt (.field (.field (.field (.var "e") "v") "Name") "id"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq"))))))) }

def c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_seq : Nat),
    (let s_1 := defaultCEnv "_Py_asdl_identifier_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_identifier_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_identifier_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_thm : c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_spec := by unfold c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_spec c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:211-225` (`_PyPegen_get_cmpops`). -/
def c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_get_cmpops"
    pyFile := "Parser/action_helpers.c"
    lineStart := 211
    lineEnd := 225
    params := ["p", "seq"]
    body := (.seq (.assignLocal "len" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "len") (.int 0))])) (.seq (.callAssign "new_seq" "_Py_asdl_int_seq_new" [(.var "len"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "pair" (.index (.field (.var "seq") "elements") (.var "i"))) (.exprStmt (.field (.var "pair") "cmpop"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq"))))))) }

def c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_seq : Nat),
    (let s_1 := defaultCEnv "_Py_asdl_int_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_int_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_int_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_thm : c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_spec := by unfold c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_spec c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:228-242` (`_PyPegen_get_exprs`). -/
def c_Parser_action_helpers_c__PyPegen_get_exprs_L228_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_get_exprs"
    pyFile := "Parser/action_helpers.c"
    lineStart := 228
    lineEnd := 242
    params := ["p", "seq"]
    body := (.seq (.assignLocal "len" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "len") (.int 0))])) (.seq (.callAssign "new_seq" "_Py_asdl_expr_seq_new" [(.var "len"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "pair" (.index (.field (.var "seq") "elements") (.var "i"))) (.exprStmt (.field (.var "pair") "expr"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq"))))))) }

def c_Parser_action_helpers_c__PyPegen_get_exprs_L228_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_seq : Nat),
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_exprs_L228_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_exprs_L228_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_exprs_L228_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_get_exprs_L228_thm : c_Parser_action_helpers_c__PyPegen_get_exprs_L228_spec := by unfold c_Parser_action_helpers_c__PyPegen_get_exprs_L228_spec c_Parser_action_helpers_c__PyPegen_get_exprs_L228_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:365-377` (`_PyPegen_get_keys`). -/
def c_Parser_action_helpers_c__PyPegen_get_keys_L365_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_get_keys"
    pyFile := "Parser/action_helpers.c"
    lineStart := 365
    lineEnd := 377
    params := ["p", "seq"]
    body := (.seq (.assignLocal "len" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.callAssign "new_seq" "_Py_asdl_expr_seq_new" [(.var "len"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "pair" (.index (.field (.var "seq") "elements") (.var "i"))) (.exprStmt (.field (.var "pair") "key"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq")))))) }

def c_Parser_action_helpers_c__PyPegen_get_keys_L365_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_seq : Nat),
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_keys_L365_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_keys_L365_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_keys_L365_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_get_keys_L365_thm : c_Parser_action_helpers_c__PyPegen_get_keys_L365_spec := by unfold c_Parser_action_helpers_c__PyPegen_get_keys_L365_spec c_Parser_action_helpers_c__PyPegen_get_keys_L365_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:381-393` (`_PyPegen_get_values`). -/
def c_Parser_action_helpers_c__PyPegen_get_values_L381_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_get_values"
    pyFile := "Parser/action_helpers.c"
    lineStart := 381
    lineEnd := 393
    params := ["p", "seq"]
    body := (.seq (.assignLocal "len" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.callAssign "new_seq" "_Py_asdl_expr_seq_new" [(.var "len"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "pair" (.index (.field (.var "seq") "elements") (.var "i"))) (.exprStmt (.field (.var "pair") "value"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq")))))) }

def c_Parser_action_helpers_c__PyPegen_get_values_L381_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_seq : Nat),
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_values_L381_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_values_L381_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_values_L381_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_get_values_L381_thm : c_Parser_action_helpers_c__PyPegen_get_values_L381_spec := by unfold c_Parser_action_helpers_c__PyPegen_get_values_L381_spec c_Parser_action_helpers_c__PyPegen_get_values_L381_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:410-422` (`_PyPegen_get_pattern_keys`). -/
def c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_get_pattern_keys"
    pyFile := "Parser/action_helpers.c"
    lineStart := 410
    lineEnd := 422
    params := ["p", "seq"]
    body := (.seq (.assignLocal "len" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.callAssign "new_seq" "_Py_asdl_expr_seq_new" [(.var "len"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "pair" (.index (.field (.var "seq") "elements") (.var "i"))) (.exprStmt (.field (.var "pair") "key"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq")))))) }

def c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_seq : Nat),
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_expr_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_thm : c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_spec := by unfold c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_spec c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:426-438` (`_PyPegen_get_patterns`). -/
def c_Parser_action_helpers_c__PyPegen_get_patterns_L426_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_get_patterns"
    pyFile := "Parser/action_helpers.c"
    lineStart := 426
    lineEnd := 438
    params := ["p", "seq"]
    body := (.seq (.assignLocal "len" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.callAssign "new_seq" "_Py_asdl_pattern_seq_new" [(.var "len"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "pair" (.index (.field (.var "seq") "elements") (.var "i"))) (.exprStmt (.field (.var "pair") "pattern"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq")))))) }

def c_Parser_action_helpers_c__PyPegen_get_patterns_L426_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_seq : Nat),
    (let s_1 := defaultCEnv "_Py_asdl_pattern_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_patterns_L426_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_pattern_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_patterns_L426_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_pattern_seq_new" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1, ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_p "arena")] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_get_patterns_L426_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_seq)] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_get_patterns_L426_thm : c_Parser_action_helpers_c__PyPegen_get_patterns_L426_spec := by unfold c_Parser_action_helpers_c__PyPegen_get_patterns_L426_spec c_Parser_action_helpers_c__PyPegen_get_patterns_L426_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:442-454` (`_PyPegen_name_default_pair`). -/
def c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_fn : CFunc :=
  { name := "_PyPegen_name_default_pair"
    pyFile := "Parser/action_helpers.c"
    lineStart := 442
    lineEnd := 454
    params := ["p", "arg", "value", "tc"]
    body := (.seq (.callAssign "a" "_PyArena_Malloc" [(.field (.var "p") "arena"), (.opaque "sizeof_NameDefaultPair" [])]) (.seq (.ifElse (.unop .not (.var "a")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "a") "arg" (.call "_PyPegen_add_type_comment_to_arg" [(.var "p"), (.var "arg"), (.var "tc")])) (.seq (.ifElse (.unop .not (.field (.var "a") "arg")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "a") "value" (.var "value")) (.ret (.var "a"))))))) }

def c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat) (a_arg : CVal) (a_value : CVal) (a_tc : CVal),
    (let s_1 := defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (CVal.opaque "sizeof_NameDefaultPair" [])] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_fn [(CVal.ptr o_p), a_arg, a_value, a_tc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (CVal.opaque "sizeof_NameDefaultPair" [])] h; let s_2 := defaultCEnv "_PyPegen_add_type_comment_to_arg" [(CVal.ptr o_p), a_arg, a_tc] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal s_2.2 s_1.1 "arg" s_2.1) s_1.1 "arg"))).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_fn [(CVal.ptr o_p), a_arg, a_value, a_tc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArena_Malloc" [(h.fields o_p "arena"), (CVal.opaque "sizeof_NameDefaultPair" [])] h; let s_2 := defaultCEnv "_PyPegen_add_type_comment_to_arg" [(CVal.ptr o_p), a_arg, a_tc] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (fieldVal (setFieldVal s_2.2 s_1.1 "arg" s_2.1) s_1.1 "arg"))).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_fn [(CVal.ptr o_p), a_arg, a_value, a_tc] h = s_1.1)))

theorem c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_thm : c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_spec := by unfold c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_spec c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:698-723` (`_PyPegen_empty_arguments`). -/
def c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_fn : CFunc :=
  { name := "_PyPegen_empty_arguments"
    pyFile := "Parser/action_helpers.c"
    lineStart := 698
    lineEnd := 723
    params := ["p"]
    body := (.seq (.callAssign "posonlyargs" "_Py_asdl_arg_seq_new" [(.int 0), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "posonlyargs")) (.ret (.int 0)) .nop) (.seq (.callAssign "posargs" "_Py_asdl_arg_seq_new" [(.int 0), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "posargs")) (.ret (.int 0)) .nop) (.seq (.callAssign "posdefaults" "_Py_asdl_expr_seq_new" [(.int 0), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "posdefaults")) (.ret (.int 0)) .nop) (.seq (.callAssign "kwonlyargs" "_Py_asdl_arg_seq_new" [(.int 0), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "kwonlyargs")) (.ret (.int 0)) .nop) (.seq (.callAssign "kwdefaults" "_Py_asdl_expr_seq_new" [(.int 0), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "kwdefaults")) (.ret (.int 0)) .nop) (.ret (.call "_PyAST_arguments" [(.var "posonlyargs"), (.var "posargs"), (.int 0), (.var "kwonlyargs"), (.var "kwdefaults"), (.int 0), (.var "posdefaults")])))))))))))) }

def c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_spec : Prop :=
  ∀ (h : CHeap) (o_p : Nat),
    (let s_1 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (h.fields o_p "arena")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_fn [(CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (h.fields o_p "arena")] h; let s_2 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (s_1.2.fields o_p "arena")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_fn [(CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (h.fields o_p "arena")] h; let s_2 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (s_1.2.fields o_p "arena")] s_1.2; let s_3 := defaultCEnv "_Py_asdl_expr_seq_new" [(CVal.int 0), (s_2.2.fields o_p "arena")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_fn [(CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (h.fields o_p "arena")] h; let s_2 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (s_1.2.fields o_p "arena")] s_1.2; let s_3 := defaultCEnv "_Py_asdl_expr_seq_new" [(CVal.int 0), (s_2.2.fields o_p "arena")] s_2.2; let s_4 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (s_3.2.fields o_p "arena")] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_fn [(CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (h.fields o_p "arena")] h; let s_2 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (s_1.2.fields o_p "arena")] s_1.2; let s_3 := defaultCEnv "_Py_asdl_expr_seq_new" [(CVal.int 0), (s_2.2.fields o_p "arena")] s_2.2; let s_4 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (s_3.2.fields o_p "arena")] s_3.2; let s_5 := defaultCEnv "_Py_asdl_expr_seq_new" [(CVal.int 0), (s_4.2.fields o_p "arena")] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalUnOp .not s_5.1)).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_fn [(CVal.ptr o_p)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (h.fields o_p "arena")] h; let s_2 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (s_1.2.fields o_p "arena")] s_1.2; let s_3 := defaultCEnv "_Py_asdl_expr_seq_new" [(CVal.int 0), (s_2.2.fields o_p "arena")] s_2.2; let s_4 := defaultCEnv "_Py_asdl_arg_seq_new" [(CVal.int 0), (s_3.2.fields o_p "arena")] s_3.2; let s_5 := defaultCEnv "_Py_asdl_expr_seq_new" [(CVal.int 0), (s_4.2.fields o_p "arena")] s_4.2; let s_6 := defaultCEnv "_PyAST_arguments" [s_1.1, s_2.1, (CVal.int 0), s_4.1, s_5.1, (CVal.int 0), s_3.1] s_5.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_fn [(CVal.ptr o_p)] h = s_6.1)))

theorem c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_thm : c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_spec := by unfold c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_spec c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:794-804` (`_seq_number_of_starred_exprs`). -/
def c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_fn (fuel : Nat) : CFunc :=
  { name := "_seq_number_of_starred_exprs"
    pyFile := "Parser/action_helpers.c"
    lineStart := 794
    lineEnd := 804
    params := ["seq"]
    body := (.seq (.assignLocal "n" (.int 0)) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "l" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size")))) (.whileLoop fuel (.binop .lt (.var "i") (.var "l")) (.seq (.seq (.assignLocal "k" (.index (.field (.var "seq") "elements") (.var "i"))) (.ifElse (.unop .not (.field (.var "k") "is_keyword")) (.assignLocal "n" (.binop .add (.var "n") (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "n")))) }

def c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_seq : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_fn (fuel + 2)) [(CVal.ptr o_seq)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalUnOp .not (fieldVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_seq "elements") (CVal.int 0)) "is_keyword"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_fn (fuel + 2)) [(CVal.ptr o_seq)] h = (evalBinOp .add (CVal.int 0) (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalUnOp .not (fieldVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2.fields o_seq "elements") (CVal.int 0)) "is_keyword"))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_fn (fuel + 2)) [(CVal.ptr o_seq)] h = (CVal.int 0)))

theorem c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_thm : c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_spec := by unfold c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_spec c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:808-827` (`_PyPegen_seq_extract_starred_exprs`). -/
def c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_seq_extract_starred_exprs"
    pyFile := "Parser/action_helpers.c"
    lineStart := 808
    lineEnd := 827
    params := ["p", "kwargs"]
    body := (.seq (.callAssign "new_len" "_seq_number_of_starred_exprs" [(.var "kwargs")]) (.seq (.ifElse (.binop .eq (.var "new_len") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "new_seq" "_Py_asdl_expr_seq_new" [(.var "new_len"), (.field (.var "p") "arena")]) (.seq (.ifElse (.unop .not (.var "new_seq")) (.ret (.int 0)) .nop) (.seq (.assignLocal "idx" (.int 0)) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "len" (.ite (.binop .eq (.var "kwargs") (.int 0)) (.int 0) (.field (.var "kwargs") "size")))) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "k" (.index (.field (.var "kwargs") "elements") (.var "i"))) (.ifElse (.unop .not (.field (.var "k") "is_keyword")) (.exprStmt (.field (.var "k") "element")) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "new_seq")))))))) }

def c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat) (o_kwargs : Nat),
    (let s_1 := defaultCEnv "_seq_number_of_starred_exprs" [(CVal.ptr o_kwargs)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_kwargs)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_seq_number_of_starred_exprs" [(CVal.ptr o_kwargs)] h; let s_2 := defaultCEnv "_Py_asdl_expr_seq_new" [s_1.1, (s_1.2.fields o_p "arena")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_kwargs)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_seq_number_of_starred_exprs" [(CVal.ptr o_kwargs)] h; let s_2 := defaultCEnv "_Py_asdl_expr_seq_new" [s_1.1, (s_1.2.fields o_p "arena")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_kwargs)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_seq_number_of_starred_exprs" [(CVal.ptr o_kwargs)] h; let s_2 := defaultCEnv "_Py_asdl_expr_seq_new" [s_1.1, (s_1.2.fields o_p "arena")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).1)).truthy = true → ((evalUnOp .not (fieldVal (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).2 ((if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).2.fields o_kwargs "elements") (CVal.int 0)) "is_keyword"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_kwargs)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_seq_number_of_starred_exprs" [(CVal.ptr o_kwargs)] h; let s_2 := defaultCEnv "_Py_asdl_expr_seq_new" [s_1.1, (s_1.2.fields o_p "arena")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).1)).truthy = true → ((evalUnOp .not (fieldVal (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).2 ((if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).2.fields o_kwargs "elements") (CVal.int 0)) "is_keyword"))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_kwargs) (CVal.int 0))).truthy then ((CVal.int 0), s_2.2) else ((s_2.2.fields o_kwargs "size"), s_2.2)).1)).truthy = false → (callCFuncRet (c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_fn (fuel + 2)) [(CVal.ptr o_p), (CVal.ptr o_kwargs)] h = s_2.1)))

theorem c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_thm : c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_spec := by unfold c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_spec c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_fn; c_wp_loop

/-- Mirror of `Parser/action_helpers.c:914-930` (`_PyPegen_add_type_comment_to_arg`). -/
def c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_fn : CFunc :=
  { name := "_PyPegen_add_type_comment_to_arg"
    pyFile := "Parser/action_helpers.c"
    lineStart := 914
    lineEnd := 930
    params := ["p", "a", "tc"]
    body := (.seq (.ifElse (.binop .eq (.var "tc") (.int 0)) (.ret (.var "a")) .nop) (.seq (.callAssign "bytes" "PyBytes_AsString" [(.field (.var "tc") "bytes")]) (.seq (.ifElse (.binop .eq (.var "bytes") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "tco" "_PyPegen_new_type_comment" [(.var "p"), (.var "bytes")]) (.seq (.ifElse (.binop .eq (.var "tco") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyAST_arg" [(.field (.var "a") "arg"), (.field (.var "a") "annotation"), (.var "tco"), (.field (.var "a") "lineno"), (.field (.var "a") "col_offset"), (.field (.var "a") "end_lineno"), (.field (.var "a") "end_col_offset")]))))))) }

def c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal) (o_a : Nat) (o_tc : Nat),
    (((evalBinOp .eq (CVal.ptr o_tc) (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_fn [a_p, (CVal.ptr o_a), (CVal.ptr o_tc)] h = (CVal.ptr o_a))) ∧
    (let s_1 := defaultCEnv "PyBytes_AsString" [(h.fields o_tc "bytes")] h; (((evalBinOp .eq (CVal.ptr o_tc) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_fn [a_p, (CVal.ptr o_a), (CVal.ptr o_tc)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBytes_AsString" [(h.fields o_tc "bytes")] h; let s_2 := defaultCEnv "_PyPegen_new_type_comment" [a_p, s_1.1] s_1.2; (((evalBinOp .eq (CVal.ptr o_tc) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_fn [a_p, (CVal.ptr o_a), (CVal.ptr o_tc)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyBytes_AsString" [(h.fields o_tc "bytes")] h; let s_2 := defaultCEnv "_PyPegen_new_type_comment" [a_p, s_1.1] s_1.2; let s_3 := defaultCEnv "_PyAST_arg" [(s_2.2.fields o_a "arg"), (s_2.2.fields o_a "annotation"), s_2.1, (s_2.2.fields o_a "lineno"), (s_2.2.fields o_a "col_offset"), (s_2.2.fields o_a "end_lineno"), (s_2.2.fields o_a "end_col_offset")] s_2.2; (((evalBinOp .eq (CVal.ptr o_tc) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_fn [a_p, (CVal.ptr o_a), (CVal.ptr o_tc)] h = s_3.1)))

theorem c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_thm : c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_spec := by unfold c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_spec c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:186-206` (`time_clockid_converter`). -/
def c_Modules_timemodule_c_time_clockid_converter_L186_fn : CFunc :=
  { name := "time_clockid_converter"
    pyFile := "Modules/timemodule.c"
    lineStart := 186
    lineEnd := 206
    params := ["obj", "p"]
    body := (.seq (.callAssign "clk_id" "PyLong_AsInt" [(.var "obj")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "clk_id") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "clk_id should be integer, not %s"), (.call "_PyType_Name" [(.call "_Py_TYPE_impl" [(.var "obj")])])])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.var "clk_id")) (.ret (.int 1))))) }

def c_Modules_timemodule_c_time_clockid_converter_L186_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_p : CVal),
    (let s_1 := defaultCEnv "PyLong_AsInt" [a_obj] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = true → ((callCFuncHeap c_Modules_timemodule_c_time_clockid_converter_L186_fn [a_obj, a_p] h).exc.isSome = true ∧ callCFuncRet c_Modules_timemodule_c_time_clockid_converter_L186_fn [a_obj, a_p] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_AsInt" [a_obj] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1))) s_2.1)).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_clockid_converter_L186_fn [a_obj, a_p] h = (CVal.int 1))))

theorem c_Modules_timemodule_c_time_clockid_converter_L186_thm : c_Modules_timemodule_c_time_clockid_converter_L186_spec := by unfold c_Modules_timemodule_c_time_clockid_converter_L186_spec c_Modules_timemodule_c_time_clockid_converter_L186_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:270-293` (`time_clock_settime`). -/
def c_Modules_timemodule_c_time_clock_settime_L270_fn : CFunc :=
  { name := "time_clock_settime"
    pyFile := "Modules/timemodule.c"
    lineStart := 270
    lineEnd := 293
    params := ["self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "iO:clock_settime"), (.unop .addr (.var "clk_id")), (.unop .addr (.var "obj"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PyTime_FromSecondsObject" [(.unop .addr (.var "t")), (.var "obj"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "_PyTime_AsTimespec" [(.var "t"), (.unop .addr (.var "tp"))]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.callAssign "ret" "clock_settime" [(.var "clk_id"), (.unop .addr (.var "tp"))]) (.seq (.ifElse (.binop .ne (.var "ret") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules_timemodule_c_time_clock_settime_L270_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_L270_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromSecondsObject" [(evalUnOp .addr CVal.null), CVal.null, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_L270_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromSecondsObject" [(evalUnOp .addr CVal.null), CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyTime_AsTimespec" [CVal.null, (evalUnOp .addr CVal.null)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_L270_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromSecondsObject" [(evalUnOp .addr CVal.null), CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyTime_AsTimespec" [CVal.null, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "clock_settime" [CVal.null, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_L270_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromSecondsObject" [(evalUnOp .addr CVal.null), CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyTime_AsTimespec" [CVal.null, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "clock_settime" [CVal.null, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_L270_fn [a_self, a_args] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules_timemodule_c_time_clock_settime_L270_thm : c_Modules_timemodule_c_time_clock_settime_L270_spec := by unfold c_Modules_timemodule_c_time_clock_settime_L270_spec c_Modules_timemodule_c_time_clock_settime_L270_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:301-326` (`time_clock_settime_ns`). -/
def c_Modules_timemodule_c_time_clock_settime_ns_L301_fn : CFunc :=
  { name := "time_clock_settime_ns"
    pyFile := "Modules/timemodule.c"
    lineStart := 301
    lineEnd := 326
    params := ["self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "iO:clock_settime"), (.unop .addr (.var "clk_id")), (.unop .addr (.var "obj"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyLong_AsInt64" [(.var "obj"), (.unop .addr (.var "t"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "_PyTime_AsTimespec" [(.var "t"), (.unop .addr (.var "ts"))]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.callAssign "ret" "clock_settime" [(.var "clk_id"), (.unop .addr (.var "ts"))]) (.seq (.ifElse (.binop .ne (.var "ret") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.int 0))) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules_timemodule_c_time_clock_settime_ns_L301_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_ns_L301_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_AsInt64" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_ns_L301_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_AsInt64" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyTime_AsTimespec" [CVal.null, (evalUnOp .addr CVal.null)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_ns_L301_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_AsInt64" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyTime_AsTimespec" [CVal.null, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "clock_settime" [CVal.null, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_ns_L301_fn [a_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "iO:clock_settime"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_AsInt64" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyTime_AsTimespec" [CVal.null, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "clock_settime" [CVal.null, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_clock_settime_ns_L301_fn [a_self, a_args] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules_timemodule_c_time_clock_settime_ns_L301_thm : c_Modules_timemodule_c_time_clock_settime_ns_L301_spec := by unfold c_Modules_timemodule_c_time_clock_settime_ns_L301_spec c_Modules_timemodule_c_time_clock_settime_ns_L301_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-object-c-PyObject-CallFinalizer-L579"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_CallFinalizer"]
    statement := "PyObject_CallFinalizer satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/object.c:579-593"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_CallFinalizer_L579_spec
    thm := some ``c_Objects_object_c_PyObject_CallFinalizer_L579_thm },
  { id := "c-wp-Objects-object-c-PyObject-Dump-L722"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_Dump"]
    statement := "PyObject_Dump satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/object.c:722-757"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_Dump_L722_spec
    thm := some ``c_Objects_object_c_PyObject_Dump_L722_thm },
  { id := "c-wp-Objects-object-c-PyObject-ASCII-L844"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_ASCII"]
    statement := "PyObject_ASCII satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/object.c:844-868"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_ASCII_L844_spec
    thm := some ``c_Objects_object_c_PyObject_ASCII_L844_thm },
  { id := "c-wp-Objects-object-c-PyObject-Hash-L1159"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_Hash"]
    statement := "PyObject_Hash satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/object.c:1159-1177"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_Hash_L1159_spec
    thm := some ``c_Objects_object_c_PyObject_Hash_L1159_thm },
  { id := "c-wp-Objects-object-c-PyObject-SetAttrString-L1219"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_SetAttrString"]
    statement := "PyObject_SetAttrString satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/object.c:1219-1243"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_SetAttrString_L1219_spec
    thm := some ``c_Objects_object_c_PyObject_SetAttrString_L1219_thm },
  { id := "c-wp-Objects-object-c-PyObject-GetOptionalAttrString-L1461"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_GetOptionalAttrString"]
    statement := "PyObject_GetOptionalAttrString satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/object.c:1461-1483"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_spec
    thm := some ``c_Objects_object_c_PyObject_GetOptionalAttrString_L1461_thm },
  { id := "c-wp-Objects-object-c-PyObject-ComputedDictPointer-L1574"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_ComputedDictPointer"]
    statement := "_PyObject_ComputedDictPointer satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/object.c:1574-1599"
    status := .proven
    prop := ``c_Objects_object_c__PyObject_ComputedDictPointer_L1574_spec
    thm := some ``c_Objects_object_c__PyObject_ComputedDictPointer_L1574_thm },
  { id := "c-wp-Objects-object-c-dir-object-L2235"
    pyFile := "Objects/object.c"
    pyFns := ["_dir_object"]
    statement := "_dir_object satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/object.c:2235-2261"
    status := .proven
    prop := ``c_Objects_object_c__dir_object_L2235_spec
    thm := some ``c_Objects_object_c__dir_object_L2235_thm },
  { id := "c-wp-Objects-odictobject-c-odict-repr-L1439"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odict_repr"]
    statement := "odict_repr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/odictobject.c:1439-1466"
    status := .proven
    prop := ``c_Objects_odictobject_c_odict_repr_L1439_spec
    thm := some ``c_Objects_odictobject_c_odict_repr_L1439_thm },
  { id := "c-wp-Objects-odictobject-c-odictiter-reduce-L1881"
    pyFile := "Objects/odictobject.c"
    pyFns := ["odictiter_reduce"]
    statement := "odictiter_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/odictobject.c:1881-1898"
    status := .proven
    prop := ``c_Objects_odictobject_c_odictiter_reduce_L1881_spec
    thm := some ``c_Objects_odictobject_c_odictiter_reduce_L1881_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-seq-insert-in-front-L33"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_seq_insert_in_front"]
    statement := "_PyPegen_seq_insert_in_front satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Parser/action_helpers.c:33-50"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_seq_insert_in_front_L33_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-seq-append-to-end-L54"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_seq_append_to_end"]
    statement := "_PyPegen_seq_append_to_end satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Parser/action_helpers.c:54-71"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_seq_append_to_end_L54_thm },
  { id := "c-wp-Parser-action-helpers-c-get-flattened-seq-size-L74"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_get_flattened_seq_size"]
    statement := "_get_flattened_seq_size satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Parser/action_helpers.c:74-82"
    status := .proven
    prop := ``c_Parser_action_helpers_c__get_flattened_seq_size_L74_spec
    thm := some ``c_Parser_action_helpers_c__get_flattened_seq_size_L74_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-seq-flatten-L86"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_seq_flatten"]
    statement := "_PyPegen_seq_flatten satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Parser/action_helpers.c:86-106"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_seq_flatten_L86_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-seq-count-dots-L143"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_seq_count_dots"]
    statement := "_PyPegen_seq_count_dots satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Parser/action_helpers.c:143-161"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_seq_count_dots_L143_thm },
  { id := "c-wp-Objects-object-c-Py-ReprLeave-L3142"
    pyFile := "Objects/object.c"
    pyFns := ["Py_ReprLeave"]
    statement := "Py_ReprLeave satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/object.c:3142-3170"
    status := .proven
    prop := ``c_Objects_object_c_Py_ReprLeave_L3142_spec
    thm := some ``c_Objects_object_c_Py_ReprLeave_L3142_thm },
  { id := "c-wp-Objects-object-c-PyRefTracer-SetTracer-L3412"
    pyFile := "Objects/object.c"
    pyFns := ["PyRefTracer_SetTracer"]
    statement := "PyRefTracer_SetTracer satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/object.c:3412-3427"
    status := .proven
    prop := ``c_Objects_object_c_PyRefTracer_SetTracer_L3412_spec
    thm := some ``c_Objects_object_c_PyRefTracer_SetTracer_L3412_thm },
  { id := "c-wp-Objects-object-c-PyObject-VisitType-L3506"
    pyFile := "Objects/object.c"
    pyFns := ["_PyObject_VisitType"]
    statement := "_PyObject_VisitType satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/object.c:3506-3513"
    status := .proven
    prop := ``c_Objects_object_c__PyObject_VisitType_L3506_spec
    thm := some ``c_Objects_object_c__PyObject_VisitType_L3506_thm },
  { id := "c-wp-Objects-odictobject-c-odict-resize-L561"
    pyFile := "Objects/odictobject.c"
    pyFns := ["_odict_resize"]
    statement := "_odict_resize satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/odictobject.c:561-594"
    status := .proven
    prop := ``c_Objects_odictobject_c__odict_resize_L561_spec
    thm := some ``c_Objects_odictobject_c__odict_resize_L561_thm },
  { id := "c-wp-Objects-odictobject-c-odict-clear-node-L762"
    pyFile := "Objects/odictobject.c"
    pyFns := ["_odict_clear_node"]
    statement := "_odict_clear_node satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/odictobject.c:762-792"
    status := .proven
    prop := ``c_Objects_odictobject_c__odict_clear_node_L762_spec
    thm := some ``c_Objects_odictobject_c__odict_clear_node_L762_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-map-names-to-ids-L180"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_map_names_to_ids"]
    statement := "_PyPegen_map_names_to_ids satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/action_helpers.c:180-194"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_map_names_to_ids_L180_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-get-cmpops-L211"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_get_cmpops"]
    statement := "_PyPegen_get_cmpops satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/action_helpers.c:211-225"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_get_cmpops_L211_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-get-exprs-L228"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_get_exprs"]
    statement := "_PyPegen_get_exprs satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/action_helpers.c:228-242"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_get_exprs_L228_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_get_exprs_L228_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-get-keys-L365"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_get_keys"]
    statement := "_PyPegen_get_keys satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/action_helpers.c:365-377"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_get_keys_L365_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_get_keys_L365_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-get-values-L381"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_get_values"]
    statement := "_PyPegen_get_values satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/action_helpers.c:381-393"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_get_values_L381_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_get_values_L381_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-get-pattern-keys-L410"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_get_pattern_keys"]
    statement := "_PyPegen_get_pattern_keys satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/action_helpers.c:410-422"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_get_pattern_keys_L410_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-get-patterns-L426"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_get_patterns"]
    statement := "_PyPegen_get_patterns satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/action_helpers.c:426-438"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_get_patterns_L426_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_get_patterns_L426_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-name-default-pair-L442"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_name_default_pair"]
    statement := "_PyPegen_name_default_pair satisfies exact postconditions on all 3 branch path(s)"
    source := "Parser/action_helpers.c:442-454"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_name_default_pair_L442_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-empty-arguments-L698"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_empty_arguments"]
    statement := "_PyPegen_empty_arguments satisfies exact postconditions on all 6 branch path(s)"
    source := "Parser/action_helpers.c:698-723"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_empty_arguments_L698_thm },
  { id := "c-wp-Parser-action-helpers-c-seq-number-of-starred-exprs-L794"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_seq_number_of_starred_exprs"]
    statement := "_seq_number_of_starred_exprs satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Parser/action_helpers.c:794-804"
    status := .proven
    prop := ``c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_spec
    thm := some ``c_Parser_action_helpers_c__seq_number_of_starred_exprs_L794_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-seq-extract-starred-exprs-L808"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_seq_extract_starred_exprs"]
    statement := "_PyPegen_seq_extract_starred_exprs satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Parser/action_helpers.c:808-827"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_seq_extract_starred_exprs_L808_thm },
  { id := "c-wp-Parser-action-helpers-c-PyPegen-add-type-comment-to-arg-L914"
    pyFile := "Parser/action_helpers.c"
    pyFns := ["_PyPegen_add_type_comment_to_arg"]
    statement := "_PyPegen_add_type_comment_to_arg satisfies exact postconditions on all 4 branch path(s)"
    source := "Parser/action_helpers.c:914-930"
    status := .proven
    prop := ``c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_spec
    thm := some ``c_Parser_action_helpers_c__PyPegen_add_type_comment_to_arg_L914_thm },
  { id := "c-wp-Modules-timemodule-c-time-clockid-converter-L186"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_clockid_converter"]
    statement := "time_clockid_converter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:186-206"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_clockid_converter_L186_spec
    thm := some ``c_Modules_timemodule_c_time_clockid_converter_L186_thm },
  { id := "c-wp-Modules-timemodule-c-time-clock-settime-L270"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_clock_settime"]
    statement := "time_clock_settime satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/timemodule.c:270-293"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_clock_settime_L270_spec
    thm := some ``c_Modules_timemodule_c_time_clock_settime_L270_thm },
  { id := "c-wp-Modules-timemodule-c-time-clock-settime-ns-L301"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_clock_settime_ns"]
    statement := "time_clock_settime_ns satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/timemodule.c:301-326"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_clock_settime_ns_L301_spec
    thm := some ``c_Modules_timemodule_c_time_clock_settime_ns_L301_thm }
]

end PyLean.CWP.CWave27a
