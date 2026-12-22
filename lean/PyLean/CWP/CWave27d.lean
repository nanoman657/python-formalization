import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave27d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/call.c:264-290` (`_PyVectorcall_Call`). -/
def c_Objects_call_c__PyVectorcall_Call_L264_fn : CFunc :=
  { name := "_PyVectorcall_Call"
    pyFile := "Objects/call.c"
    lineStart := 264
    lineEnd := 290
    params := ["tstate", "func", "callable", "tuple", "kwargs"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "nargs" "PyTuple_GET_SIZE" [(.var "tuple")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "kwargs") (.int 0)) (.binop .eq (.call "PyDict_GET_SIZE" [(.var "kwargs")]) (.int 0))) (.ret (.call "func" [(.var "callable"), (.field (.var "tuple") "ob_item"), (.var "nargs"), (.int 0)])) .nop) (.seq (.callAssign "args" "_PyStack_UnpackDict" [(.var "tstate"), (.field (.var "tuple") "ob_item"), (.var "nargs"), (.var "kwargs"), (.unop .addr (.var "kwnames"))]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "func" [(.var "callable"), (.var "args"), (.binop .bor (.var "nargs") (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1)))), (.var "kwnames")]) (.seq (.exprStmt (.call "_PyStack_UnpackDict_Free" [(.var "args"), (.var "nargs"), (.var "kwnames")])) (.ret (.call "_Py_CheckFunctionResult" [(.var "tstate"), (.var "callable"), (.var "result"), (.int 0)]))))))))) }

def c_Objects_call_c__PyVectorcall_Call_L264_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_func : CVal) (a_callable : CVal) (o_tuple : Nat) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tuple)] h; let s_2 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] s_1.2; let s_3 := defaultCEnv "func" [a_callable, (s_2.2.fields o_tuple "ob_item"), s_1.1, (CVal.int 0)] s_2.2; (((evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) (evalBinOp .eq s_2.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_call_c__PyVectorcall_Call_L264_fn [a_tstate, a_func, a_callable, (CVal.ptr o_tuple), a_kwargs] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tuple)] h; let s_2 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] s_1.2; let s_3 := defaultCEnv "_PyStack_UnpackDict" [a_tstate, (s_2.2.fields o_tuple "ob_item"), s_1.1, a_kwargs, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) (evalBinOp .eq s_2.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyVectorcall_Call_L264_fn [a_tstate, a_func, a_callable, (CVal.ptr o_tuple), a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_tuple)] h; let s_2 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] s_1.2; let s_3 := defaultCEnv "_PyStack_UnpackDict" [a_tstate, (s_2.2.fields o_tuple "ob_item"), s_1.1, a_kwargs, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "func" [a_callable, s_3.1, (evalBinOp .bor s_1.1 (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), CVal.null] s_3.2; let s_5 := defaultCEnv "_PyStack_UnpackDict_Free" [s_3.1, s_1.1, CVal.null] s_4.2; let s_6 := defaultCEnv "_Py_CheckFunctionResult" [a_tstate, a_callable, s_4.1, (CVal.int 0)] s_5.2; (((evalBinOp .or (evalBinOp .eq a_kwargs (CVal.int 0)) (evalBinOp .eq s_2.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_call_c__PyVectorcall_Call_L264_fn [a_tstate, a_func, a_callable, (CVal.ptr o_tuple), a_kwargs] h = s_6.1)))

theorem c_Objects_call_c__PyVectorcall_Call_L264_thm : c_Objects_call_c__PyVectorcall_Call_L264_spec := by unfold c_Objects_call_c__PyVectorcall_Call_L264_spec c_Objects_call_c__PyVectorcall_Call_L264_fn; c_wp_loop

/-- Mirror of `Objects/call.c:294-319` (`PyVectorcall_Call`). -/
def c_Objects_call_c_PyVectorcall_Call_L294_fn : CFunc :=
  { name := "PyVectorcall_Call"
    pyFile := "Objects/call.c"
    lineStart := 294
    lineEnd := 319
    params := ["callable", "tuple", "kwargs"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "offset" (.field (.call "_Py_TYPE_impl" [(.var "callable")]) "tp_vectorcall_offset")) (.seq (.ifElse (.binop .le (.var "offset") (.int 0)) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "'%.200s' object does not support vectorcall"), (.field (.call "_Py_TYPE_impl" [(.var "callable")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "func")), (.binop .add (.var "callable") (.var "offset")), (.opaque "sizeof_" [])])) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "'%.200s' object does not support vectorcall"), (.field (.call "_Py_TYPE_impl" [(.var "callable")]) "tp_name")])) (.ret (.int 0))) .nop) (.ret (.call "_PyVectorcall_Call" [(.var "tstate"), (.var "func"), (.var "callable"), (.var "tuple"), (.var "kwargs")])))))))) }

def c_Objects_call_c_PyVectorcall_Call_L294_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_tuple : CVal) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_callable] s_1.2; (((evalBinOp .le (fieldVal s_2.2 s_2.1 "tp_vectorcall_offset") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c_PyVectorcall_Call_L294_fn [a_callable, a_tuple, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_callable] s_1.2; let s_3 := defaultCEnv "memcpy" [(evalUnOp .addr CVal.null), (evalBinOp .add a_callable (fieldVal s_2.2 s_2.1 "tp_vectorcall_offset")), (CVal.opaque "sizeof_" [])] s_2.2; let s_4 := defaultCEnv "_PyVectorcall_Call" [s_1.1, CVal.null, a_callable, a_tuple, a_kwargs] s_3.2; (((evalBinOp .le (fieldVal s_2.2 s_2.1 "tp_vectorcall_offset") (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_call_c_PyVectorcall_Call_L294_fn [a_callable, a_tuple, a_kwargs] h = s_4.1)))

theorem c_Objects_call_c_PyVectorcall_Call_L294_thm : c_Objects_call_c_PyVectorcall_Call_L294_spec := by unfold c_Objects_call_c_PyVectorcall_Call_L294_spec c_Objects_call_c_PyVectorcall_Call_L294_fn; c_wp_loop

/-- Mirror of `Objects/call.c:425-456` (`PyEval_CallObjectWithKeywords`). -/
def c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_fn : CFunc :=
  { name := "PyEval_CallObjectWithKeywords"
    pyFile := "Objects/call.c"
    lineStart := 425
    lineEnd := 456
    params := ["callable", "args", "kwargs"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .and (.binop .ne (.var "args") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "args")]), (.binop .shl (.int 1) (.int 26))]))) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "argument list must be a tuple")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwargs") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "kwargs")]), (.binop .shl (.int 1) (.int 29))]))) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "keyword list must be a dictionary")])) (.ret (.int 0))) .nop) (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.call "_PyObject_VectorcallDictTstate" [(.var "tstate"), (.var "callable"), (.int 0), (.int 0), (.var "kwargs")])) (.ret (.call "_PyObject_Call" [(.var "tstate"), (.var "callable"), (.var "args"), (.var "kwargs")])))))) }

def c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_args : CVal) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_args] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; (((evalBinOp .and (evalBinOp .ne a_args (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_fn [a_callable, a_args, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_args] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_kwargs] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_4.2; (((evalBinOp .and (evalBinOp .ne a_args (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwargs (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = true → (callCFuncRet c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_fn [a_callable, a_args, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_args] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_kwargs] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_4.2; let s_6 := defaultCEnv "_PyObject_VectorcallDictTstate" [s_1.1, a_callable, (CVal.int 0), (CVal.int 0), a_kwargs] s_5.2; (((evalBinOp .and (evalBinOp .ne a_args (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwargs (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = false → ((evalBinOp .eq a_args (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_fn [a_callable, a_args, a_kwargs] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_args] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_kwargs] s_3.2; let s_5 := defaultCEnv "PyType_HasFeature" [s_4.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_4.2; let s_6 := defaultCEnv "_PyObject_Call" [s_1.1, a_callable, a_args, a_kwargs] s_5.2; (((evalBinOp .and (evalBinOp .ne a_args (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwargs (CVal.int 0)) (evalUnOp .not s_5.1))).truthy = false → ((evalBinOp .eq a_args (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_fn [a_callable, a_args, a_kwargs] h = s_6.1)))

theorem c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_thm : c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_spec := by unfold c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_spec c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_fn; c_wp_loop

/-- Mirror of `Objects/call.c:478-511` (`_PyObject_Call_Prepend`). -/
def c_Objects_call_c__PyObject_Call_Prepend_L478_fn : CFunc :=
  { name := "_PyObject_Call_Prepend"
    pyFile := "Objects/call.c"
    lineStart := 478
    lineEnd := 511
    params := ["tstate", "callable", "obj", "args", "kwargs"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "argcount" "PyTuple_GET_SIZE" [(.var "args")]) (.seq (.ifElse (.binop .le (.binop .add (.var "argcount") (.int 1)) (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.assignLocal "stack" (.var "small_stack")) (.seq (.callAssign "stack" "PyMem_Malloc" [(.binop .mul (.binop .add (.var "argcount") (.int 1)) (.opaque "sizeof_PyObject__" []))]) (.ifElse (.binop .eq (.var "stack") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop))) (.seq (.assignIndex (.var "stack") (.int 0) (.var "obj")) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.index (.var "stack") (.int 1))), (.field (.var "args") "ob_item"), (.binop .mul (.var "argcount") (.opaque "sizeof_PyObject__" []))])) (.seq (.callAssign "result" "_PyObject_VectorcallDictTstate" [(.var "tstate"), (.var "callable"), (.var "stack"), (.binop .add (.var "argcount") (.int 1)), (.var "kwargs")]) (.seq (.ifElse (.binop .ne (.var "stack") (.var "small_stack")) (.exprStmt (.call "PyMem_Free" [(.var "stack")])) .nop) (.ret (.var "result"))))))))) }

def c_Objects_call_c__PyObject_Call_Prepend_L478_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_callable : CVal) (a_obj : CVal) (o_args : Nat) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "memcpy" [(evalUnOp .addr (indexVal (setIndexVal s_1.2 CVal.null (CVal.int 0) a_obj) CVal.null (CVal.int 1))), ((setIndexVal s_1.2 CVal.null (CVal.int 0) a_obj).fields o_args "ob_item"), (evalBinOp .mul s_1.1 (CVal.opaque "sizeof_PyObject__" []))] (setIndexVal s_1.2 CVal.null (CVal.int 0) a_obj); let s_3 := defaultCEnv "_PyObject_VectorcallDictTstate" [a_tstate, a_callable, CVal.null, (evalBinOp .add s_1.1 (CVal.int 1)), a_kwargs] s_2.2; (((evalBinOp .le (evalBinOp .add s_1.1 (CVal.int 1)) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = true → ((evalBinOp .ne CVal.null CVal.null)).truthy = false → (callCFuncRet c_Objects_call_c__PyObject_Call_Prepend_L478_fn [a_tstate, a_callable, a_obj, (CVal.ptr o_args), a_kwargs] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.opaque "sizeof_PyObject__" []))] s_1.2; (((evalBinOp .le (evalBinOp .add s_1.1 (CVal.int 1)) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_call_c__PyObject_Call_Prepend_L478_fn [a_tstate, a_callable, a_obj, (CVal.ptr o_args), a_kwargs] h).exc.isSome = true ∧ callCFuncRet c_Objects_call_c__PyObject_Call_Prepend_L478_fn [a_tstate, a_callable, a_obj, (CVal.ptr o_args), a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.opaque "sizeof_PyObject__" []))] s_1.2; let s_3 := defaultCEnv "memcpy" [(evalUnOp .addr (indexVal (setIndexVal s_2.2 s_2.1 (CVal.int 0) a_obj) s_2.1 (CVal.int 1))), ((setIndexVal s_2.2 s_2.1 (CVal.int 0) a_obj).fields o_args "ob_item"), (evalBinOp .mul s_1.1 (CVal.opaque "sizeof_PyObject__" []))] (setIndexVal s_2.2 s_2.1 (CVal.int 0) a_obj); let s_4 := defaultCEnv "_PyObject_VectorcallDictTstate" [a_tstate, a_callable, s_2.1, (evalBinOp .add s_1.1 (CVal.int 1)), a_kwargs] s_3.2; (((evalBinOp .le (evalBinOp .add s_1.1 (CVal.int 1)) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 CVal.null)).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_Call_Prepend_L478_fn [a_tstate, a_callable, a_obj, (CVal.ptr o_args), a_kwargs] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_args)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .add s_1.1 (CVal.int 1)) (CVal.opaque "sizeof_PyObject__" []))] s_1.2; let s_3 := defaultCEnv "memcpy" [(evalUnOp .addr (indexVal (setIndexVal s_2.2 s_2.1 (CVal.int 0) a_obj) s_2.1 (CVal.int 1))), ((setIndexVal s_2.2 s_2.1 (CVal.int 0) a_obj).fields o_args "ob_item"), (evalBinOp .mul s_1.1 (CVal.opaque "sizeof_PyObject__" []))] (setIndexVal s_2.2 s_2.1 (CVal.int 0) a_obj); let s_4 := defaultCEnv "_PyObject_VectorcallDictTstate" [a_tstate, a_callable, s_2.1, (evalBinOp .add s_1.1 (CVal.int 1)), a_kwargs] s_3.2; (((evalBinOp .le (evalBinOp .add s_1.1 (CVal.int 1)) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 CVal.null)).truthy = false → (callCFuncRet c_Objects_call_c__PyObject_Call_Prepend_L478_fn [a_tstate, a_callable, a_obj, (CVal.ptr o_args), a_kwargs] h = s_4.1)))

theorem c_Objects_call_c__PyObject_Call_Prepend_L478_thm : c_Objects_call_c__PyObject_Call_Prepend_L478_spec := by unfold c_Objects_call_c__PyObject_Call_Prepend_L478_spec c_Objects_call_c__PyObject_Call_Prepend_L478_fn; c_wp_loop

/-- Mirror of `Objects/call.c:938-966` (`PyObject_CallMethodObjArgs`). -/
def c_Objects_call_c_PyObject_CallMethodObjArgs_L938_fn : CFunc :=
  { name := "PyObject_CallMethodObjArgs"
    pyFile := "Objects/call.c"
    lineStart := 938
    lineEnd := 966
    params := ["obj", "name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "name") (.int 0))) (.ret (.call "null_error" [(.var "tstate")])) .nop) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "self"))])) (.seq (.exprStmt (.call "_PyThreadState_PushCStackRef" [(.var "tstate"), (.unop .addr (.var "method"))])) (.seq (.assignField (.var "self") "ref" (.call "PyStackRef_FromPyObjectBorrow" [(.var "obj")])) (.seq (.callAssign "res" "_PyObject_GetMethodStackRef" [(.var "tstate"), (.unop .addr (.field (.var "self") "ref")), (.var "name"), (.unop .addr (.field (.var "method") "ref"))]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "method"))])) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "self"))])) (.ret (.int 0)))) .nop) (.seq (.callAssign "callable" "PyStackRef_AsPyObjectBorrow" [(.field (.var "method") "ref")]) (.seq (.callAssign "self_obj" "PyStackRef_AsPyObjectBorrow" [(.field (.var "self") "ref")]) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "name")])) (.seq (.callAssign "result" "object_vacall" [(.var "tstate"), (.var "self_obj"), (.var "callable"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "method"))])) (.seq (.exprStmt (.call "_PyThreadState_PopCStackRef" [(.var "tstate"), (.unop .addr (.var "self"))])) (.ret (.var "result")))))))))))))))) }

def c_Objects_call_c_PyObject_CallMethodObjArgs_L938_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "null_error" [s_1.1] s_1.2; (((evalBinOp .or (evalBinOp .eq a_obj (CVal.int 0)) (evalBinOp .eq a_name (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_call_c_PyObject_CallMethodObjArgs_L938_fn [a_obj, a_name] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyStackRef_FromPyObjectBorrow" [a_obj] s_3.2; let s_5 := defaultCEnv "_PyObject_GetMethodStackRef" [s_1.1, (evalUnOp .addr (fieldVal (setFieldVal s_4.2 CVal.null "ref" s_4.1) CVal.null "ref")), a_name, (evalUnOp .addr (fieldVal (setFieldVal s_4.2 CVal.null "ref" s_4.1) CVal.null "ref"))] (setFieldVal s_4.2 CVal.null "ref" s_4.1); (((evalBinOp .or (evalBinOp .eq a_obj (CVal.int 0)) (evalBinOp .eq a_name (CVal.int 0)))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_call_c_PyObject_CallMethodObjArgs_L938_fn [a_obj, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyThreadState_PushCStackRef" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyStackRef_FromPyObjectBorrow" [a_obj] s_3.2; let s_5 := defaultCEnv "_PyObject_GetMethodStackRef" [s_1.1, (evalUnOp .addr (fieldVal (setFieldVal s_4.2 CVal.null "ref" s_4.1) CVal.null "ref")), a_name, (evalUnOp .addr (fieldVal (setFieldVal s_4.2 CVal.null "ref" s_4.1) CVal.null "ref"))] (setFieldVal s_4.2 CVal.null "ref" s_4.1); let s_6 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_5.2 CVal.null "ref")] s_5.2; let s_7 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(fieldVal s_6.2 CVal.null "ref")] s_6.2; let s_8 := defaultCEnv "__builtin_va_start" [CVal.null, a_name] s_7.2; let s_9 := defaultCEnv "object_vacall" [s_1.1, s_7.1, s_6.1, CVal.null] s_8.2; (((evalBinOp .or (evalBinOp .eq a_obj (CVal.int 0)) (evalBinOp .eq a_name (CVal.int 0)))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_call_c_PyObject_CallMethodObjArgs_L938_fn [a_obj, a_name] h = s_9.1)))

theorem c_Objects_call_c_PyObject_CallMethodObjArgs_L938_thm : c_Objects_call_c_PyObject_CallMethodObjArgs_L938_spec := by unfold c_Objects_call_c_PyObject_CallMethodObjArgs_L938_spec c_Objects_call_c_PyObject_CallMethodObjArgs_L938_fn; c_wp_loop

/-- Mirror of `Objects/call.c:1084-1093` (`_PyStack_UnpackDict_Free`). -/
def c_Objects_call_c__PyStack_UnpackDict_Free_L1084_fn (fuel : Nat) : CFunc :=
  { name := "_PyStack_UnpackDict_Free"
    pyFile := "Objects/call.c"
    lineStart := 1084
    lineEnd := 1093
    params := ["stack", "nargs", "kwnames"]
    body := (.seq (.callAssign "nkwargs" "PyTuple_GET_SIZE" [(.var "kwnames")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "nkwargs")) (.seq (.exprStmt (.call "Py_DECREF" [(.index (.var "stack") (.binop .add (.var "nargs") (.var "i")))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.exprStmt (.call "_PyStack_UnpackDict_FreeNoDecRef" [(.var "stack"), (.var "kwnames")])))) }

def c_Objects_call_c__PyStack_UnpackDict_Free_L1084_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_stack : Nat) (a_nargs : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] h; let s_2 := defaultCEnv "_PyStack_UnpackDict_FreeNoDecRef" [(CVal.ptr o_stack), a_kwnames] s_1.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_call_c__PyStack_UnpackDict_Free_L1084_fn (fuel + 2)) [(CVal.ptr o_stack), a_nargs, a_kwnames] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Objects_call_c__PyStack_UnpackDict_Free_L1084_fn (fuel + 2)) [(CVal.ptr o_stack), a_nargs, a_kwnames] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] h; let s_2 := defaultCEnv "Py_DECREF" [(indexVal s_1.2 (CVal.ptr o_stack) (evalBinOp .add a_nargs (CVal.int 0)))] s_1.2; let s_3 := defaultCEnv "_PyStack_UnpackDict_FreeNoDecRef" [(CVal.ptr o_stack), a_kwnames] s_2.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → ((callCFuncHeap (c_Objects_call_c__PyStack_UnpackDict_Free_L1084_fn (fuel + 2)) [(CVal.ptr o_stack), a_nargs, a_kwnames] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Objects_call_c__PyStack_UnpackDict_Free_L1084_fn (fuel + 2)) [(CVal.ptr o_stack), a_nargs, a_kwnames] h).exc = (s_3.2).exc)))

theorem c_Objects_call_c__PyStack_UnpackDict_Free_L1084_thm : c_Objects_call_c__PyStack_UnpackDict_Free_L1084_spec := by unfold c_Objects_call_c__PyStack_UnpackDict_Free_L1084_spec c_Objects_call_c__PyStack_UnpackDict_Free_L1084_fn; c_wp_loop

/-- Mirror of `Python/optimizer_analysis.c:141-150` (`globals_watcher_callback`). -/
def c_Python_optimizer_analysis_c_globals_watcher_callback_L141_fn : CFunc :=
  { name := "globals_watcher_callback"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 141
    lineEnd := 150
    params := ["event", "dict", "key", "new_value"]
    body := (.seq (.seq (.callAssign "s" "_PyThreadState_GetStatsFast" []) (.ifElse (.binop .ne (.var "s") (.int 0)) (.assignField (.field (.var "s") "rare_event_stats") "watched_globals_modification" (.binop .add (.field (.field (.var "s") "rare_event_stats") "watched_globals_modification") (.int 1))) .nop)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.call "get_mutations" [(.var "dict")]) (.int 6))])) (.seq (.exprStmt (.call "_Py_Executors_InvalidateDependency" [(.call "_PyInterpreterState_GET" []), (.var "dict"), (.int 1)])) (.seq (.exprStmt (.call "increment_mutations" [(.var "dict")])) (.seq (.exprStmt (.call "PyDict_Unwatch" [(.int 1), (.var "dict")])) (.ret (.int 0))))))) }

def c_Python_optimizer_analysis_c_globals_watcher_callback_L141_spec : Prop :=
  ∀ (h : CHeap) (a_event : CVal) (a_dict : CVal) (a_key : CVal) (a_new_value : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_globals_watcher_callback_L141_fn [a_event, a_dict, a_key, a_new_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c_globals_watcher_callback_L141_fn [a_event, a_dict, a_key, a_new_value] h = (CVal.int 0))))

theorem c_Python_optimizer_analysis_c_globals_watcher_callback_L141_thm : c_Python_optimizer_analysis_c_globals_watcher_callback_L141_spec := by unfold c_Python_optimizer_analysis_c_globals_watcher_callback_L141_spec c_Python_optimizer_analysis_c_globals_watcher_callback_L141_fn; c_wp_loop

/-- Mirror of `Python/optimizer_analysis.c:182-209` (`convert_global_to_const`). -/
def c_Python_optimizer_analysis_c_convert_global_to_const_L182_fn : CFunc :=
  { name := "convert_global_to_const"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 182
    lineEnd := 209
    params := ["inst", "obj"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.field (.var "inst") "opcode") (.int 562)) (.binop .eq (.field (.var "inst") "opcode") (.int 561))) (.binop .eq (.field (.var "inst") "opcode") (.int 533)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyDict_Type"))])])) (.seq (.assignLocal "dict" (.var "obj")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "dict") "ma_keys") "dk_kind") (.int 1))])) (.seq (.callAssign "entries" "DK_UNICODE_ENTRIES" [(.field (.var "dict") "ma_keys")]) (.seq (.assignLocal "index" (.field (.var "inst") "operand1")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "index") (.int 65535))])) (.seq (.ifElse (.binop .ge (.var "index") (.field (.field (.var "dict") "ma_keys") "dk_nentries")) (.ret (.int 0)) .nop) (.seq (.assignLocal "keys" (.field (.var "dict") "ma_keys")) (.seq (.ifElse (.binop .ne (.field (.var "keys") "dk_version") (.field (.var "inst") "operand0")) (.ret (.int 0)) .nop) (.seq (.assignLocal "res" (.field (.index (.var "entries") (.var "index")) "me_value")) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "_Py_IsImmortal" [(.var "res")]) (.assignField (.var "inst") "opcode" (.int 541)) (.assignField (.var "inst") "opcode" (.int 540))) (.seq (.assignField (.var "inst") "operand0" (.var "res")) (.ret (.var "res")))))))))))))))) }

def c_Python_optimizer_analysis_c_convert_global_to_const_L182_spec : Prop :=
  ∀ (h : CHeap) (o_inst : Nat) (o_obj : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "DK_UNICODE_ENTRIES" [(s_1.2.fields o_obj "ma_keys")] s_1.2; (((evalBinOp .ge (s_2.2.fields o_inst "operand1") (fieldVal s_2.2 (s_2.2.fields o_obj "ma_keys") "dk_nentries"))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_convert_global_to_const_L182_fn [(CVal.ptr o_inst), (CVal.ptr o_obj)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "DK_UNICODE_ENTRIES" [(s_1.2.fields o_obj "ma_keys")] s_1.2; (((evalBinOp .ge (s_2.2.fields o_inst "operand1") (fieldVal s_2.2 (s_2.2.fields o_obj "ma_keys") "dk_nentries"))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 (s_2.2.fields o_obj "ma_keys") "dk_version") (s_2.2.fields o_inst "operand0"))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_convert_global_to_const_L182_fn [(CVal.ptr o_inst), (CVal.ptr o_obj)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "DK_UNICODE_ENTRIES" [(s_1.2.fields o_obj "ma_keys")] s_1.2; (((evalBinOp .ge (s_2.2.fields o_inst "operand1") (fieldVal s_2.2 (s_2.2.fields o_obj "ma_keys") "dk_nentries"))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 (s_2.2.fields o_obj "ma_keys") "dk_version") (s_2.2.fields o_inst "operand0"))).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 (indexVal s_2.2 s_2.1 (s_2.2.fields o_inst "operand1")) "me_value") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_convert_global_to_const_L182_fn [(CVal.ptr o_inst), (CVal.ptr o_obj)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "DK_UNICODE_ENTRIES" [(s_1.2.fields o_obj "ma_keys")] s_1.2; let s_3 := defaultCEnv "_Py_IsImmortal" [(fieldVal s_2.2 (indexVal s_2.2 s_2.1 (s_2.2.fields o_inst "operand1")) "me_value")] s_2.2; (((evalBinOp .ge (s_2.2.fields o_inst "operand1") (fieldVal s_2.2 (s_2.2.fields o_obj "ma_keys") "dk_nentries"))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 (s_2.2.fields o_obj "ma_keys") "dk_version") (s_2.2.fields o_inst "operand0"))).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 (indexVal s_2.2 s_2.1 (s_2.2.fields o_inst "operand1")) "me_value") (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_convert_global_to_const_L182_fn [(CVal.ptr o_inst), (CVal.ptr o_obj)] h = (fieldVal s_2.2 (indexVal s_2.2 s_2.1 (s_2.2.fields o_inst "operand1")) "me_value")))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_obj), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "DK_UNICODE_ENTRIES" [(s_1.2.fields o_obj "ma_keys")] s_1.2; let s_3 := defaultCEnv "_Py_IsImmortal" [(fieldVal s_2.2 (indexVal s_2.2 s_2.1 (s_2.2.fields o_inst "operand1")) "me_value")] s_2.2; (((evalBinOp .ge (s_2.2.fields o_inst "operand1") (fieldVal s_2.2 (s_2.2.fields o_obj "ma_keys") "dk_nentries"))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 (s_2.2.fields o_obj "ma_keys") "dk_version") (s_2.2.fields o_inst "operand0"))).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 (indexVal s_2.2 s_2.1 (s_2.2.fields o_inst "operand1")) "me_value") (CVal.int 0))).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c_convert_global_to_const_L182_fn [(CVal.ptr o_inst), (CVal.ptr o_obj)] h = (fieldVal s_2.2 (indexVal s_2.2 s_2.1 (s_2.2.fields o_inst "operand1")) "me_value"))))

theorem c_Python_optimizer_analysis_c_convert_global_to_const_L182_thm : c_Python_optimizer_analysis_c_convert_global_to_const_L182_spec := by unfold c_Python_optimizer_analysis_c_convert_global_to_const_L182_spec c_Python_optimizer_analysis_c_convert_global_to_const_L182_fn; c_wp_loop

/-- Mirror of `Python/optimizer_analysis.c:342-368` (`optimize_to_bool`). -/
def c_Python_optimizer_analysis_c_optimize_to_bool_L342_fn : CFunc :=
  { name := "optimize_to_bool"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 342
    lineEnd := 368
    params := ["this_instr", "ctx", "value", "result_ptr", "prefix", "suffix"]
    body := (.seq (.ifElse (.call "_Py_uop_sym_matches_type" [(.var "value"), (.unop .addr (.var "PyBool_Type"))]) (.seq (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 25), (.int 0), (.int 0)])) (.seq (.exprStmt (.var "value")) (.ret (.int 1)))) .nop) (.seq (.callAssign "truthiness" "_Py_uop_sym_truthiness" [(.var "ctx"), (.var "value")]) (.seq (.ifElse (.binop .ge (.var "truthiness") (.int 0)) (.seq (.assignLocal "load" (.ite (.var "truthiness") (.unop .addr (.bool true)) (.unop .addr (.bool false)))) (.seq (.ifElse (.binop .ne (.var "prefix") (.int 25)) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.var "prefix"), (.int 0), (.int 0)])) .nop) (.seq (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 541), (.int 0), (.var "load")])) (.seq (.ifElse (.binop .ne (.var "suffix") (.int 25)) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.var "suffix"), (.int 2), (.int 0)])) .nop) (.seq (.exprStmt (.call "_Py_uop_sym_new_const" [(.var "ctx"), (.var "load")])) (.ret (.int 1))))))) .nop) (.ret (.int 0))))) }

def c_Python_optimizer_analysis_c_optimize_to_bool_L342_spec : Prop :=
  ∀ (h : CHeap) (a_this_instr : CVal) (a_ctx : CVal) (a_value : CVal) (a_result_ptr : CVal) (a_prefix : CVal) (a_suffix : CVal),
    (let s_1 := defaultCEnv "_Py_uop_sym_matches_type" [a_value, (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_optimize_to_bool_L342_fn [a_this_instr, a_ctx, a_value, a_result_ptr, a_prefix, a_suffix] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_matches_type" [a_value, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, a_value] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ge s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_prefix (CVal.int 25))).truthy = true → ((evalBinOp .ne a_suffix (CVal.int 25))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_optimize_to_bool_L342_fn [a_this_instr, a_ctx, a_value, a_result_ptr, a_prefix, a_suffix] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_matches_type" [a_value, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, a_value] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ge s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_prefix (CVal.int 25))).truthy = true → ((evalBinOp .ne a_suffix (CVal.int 25))).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c_optimize_to_bool_L342_fn [a_this_instr, a_ctx, a_value, a_result_ptr, a_prefix, a_suffix] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_matches_type" [a_value, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, a_value] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ge s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_prefix (CVal.int 25))).truthy = false → ((evalBinOp .ne a_suffix (CVal.int 25))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c_optimize_to_bool_L342_fn [a_this_instr, a_ctx, a_value, a_result_ptr, a_prefix, a_suffix] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_matches_type" [a_value, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, a_value] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ge s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_prefix (CVal.int 25))).truthy = false → ((evalBinOp .ne a_suffix (CVal.int 25))).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c_optimize_to_bool_L342_fn [a_this_instr, a_ctx, a_value, a_result_ptr, a_prefix, a_suffix] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_matches_type" [a_value, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_uop_sym_truthiness" [a_ctx, a_value] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ge s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c_optimize_to_bool_L342_fn [a_this_instr, a_ctx, a_value, a_result_ptr, a_prefix, a_suffix] h = (CVal.int 0))))

theorem c_Python_optimizer_analysis_c_optimize_to_bool_L342_thm : c_Python_optimizer_analysis_c_optimize_to_bool_L342_spec := by unfold c_Python_optimizer_analysis_c_optimize_to_bool_L342_spec c_Python_optimizer_analysis_c_optimize_to_bool_L342_fn; c_wp_loop

/-- Mirror of `Python/optimizer_analysis.c:434-454` (`optimize_pop_top`). -/
def c_Python_optimizer_analysis_c_optimize_pop_top_L434_fn : CFunc :=
  { name := "optimize_pop_top"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 434
    lineEnd := 454
    params := ["ctx", "this_instr", "value"]
    body := (.seq (.callAssign "typ" "_Py_uop_sym_get_type" [(.var "value")]) (.ifElse (.binop .or (.binop .or (.call "PyJitRef_IsBorrowed" [(.var "value")]) (.call "_Py_uop_symbol_is_immortal" [(.call "PyJitRef_Unwrap" [(.var "value")])])) (.call "_Py_uop_sym_is_null" [(.var "value")])) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 586), (.int 0), (.int 0)])) (.ifElse (.binop .eq (.var "typ") (.unop .addr (.var "PyLong_Type"))) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 585), (.int 0), (.int 0)])) (.ifElse (.binop .eq (.var "typ") (.unop .addr (.var "PyFloat_Type"))) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 584), (.int 0), (.int 0)])) (.ifElse (.binop .eq (.var "typ") (.unop .addr (.var "PyUnicode_Type"))) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 588), (.int 0), (.int 0)])) (.exprStmt (.call "add_op" [(.var "ctx"), (.var "this_instr"), (.int 29), (.int 0), (.int 0)]))))))) }

def c_Python_optimizer_analysis_c_optimize_pop_top_L434_spec : Prop :=
  ∀ (h : CHeap) (a_ctx : CVal) (a_this_instr : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "_Py_uop_sym_get_type" [a_value] h; let s_2 := defaultCEnv "PyJitRef_IsBorrowed" [a_value] s_1.2; let s_3 := defaultCEnv "PyJitRef_Unwrap" [a_value] s_2.2; let s_4 := defaultCEnv "_Py_uop_symbol_is_immortal" [s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_uop_sym_is_null" [a_value] s_4.2; let s_6 := defaultCEnv "add_op" [a_ctx, a_this_instr, (CVal.int 586), (CVal.int 0), (CVal.int 0)] s_5.2; (((evalBinOp .or (evalBinOp .or s_2.1 s_4.1) s_5.1)).truthy = true → ((callCFuncHeap c_Python_optimizer_analysis_c_optimize_pop_top_L434_fn [a_ctx, a_this_instr, a_value] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_optimizer_analysis_c_optimize_pop_top_L434_fn [a_ctx, a_this_instr, a_value] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_get_type" [a_value] h; let s_2 := defaultCEnv "PyJitRef_IsBorrowed" [a_value] s_1.2; let s_3 := defaultCEnv "PyJitRef_Unwrap" [a_value] s_2.2; let s_4 := defaultCEnv "_Py_uop_symbol_is_immortal" [s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_uop_sym_is_null" [a_value] s_4.2; let s_6 := defaultCEnv "add_op" [a_ctx, a_this_instr, (CVal.int 585), (CVal.int 0), (CVal.int 0)] s_5.2; (((evalBinOp .or (evalBinOp .or s_2.1 s_4.1) s_5.1)).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null))).truthy = true → ((callCFuncHeap c_Python_optimizer_analysis_c_optimize_pop_top_L434_fn [a_ctx, a_this_instr, a_value] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_optimizer_analysis_c_optimize_pop_top_L434_fn [a_ctx, a_this_instr, a_value] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_uop_sym_get_type" [a_value] h; let s_2 := defaultCEnv "PyJitRef_IsBorrowed" [a_value] s_1.2; let s_3 := defaultCEnv "PyJitRef_Unwrap" [a_value] s_2.2; let s_4 := defaultCEnv "_Py_uop_symbol_is_immortal" [s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_uop_sym_is_null" [a_value] s_4.2; let s_6 := defaultCEnv "add_op" [a_ctx, a_this_instr, (CVal.int 29), (CVal.int 0), (CVal.int 0)] s_5.2; (((evalBinOp .or (evalBinOp .or s_2.1 s_4.1) s_5.1)).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null))).truthy = false → ((callCFuncHeap c_Python_optimizer_analysis_c_optimize_pop_top_L434_fn [a_ctx, a_this_instr, a_value] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_optimizer_analysis_c_optimize_pop_top_L434_fn [a_ctx, a_this_instr, a_value] h).exc = (s_6.2).exc)))

theorem c_Python_optimizer_analysis_c_optimize_pop_top_L434_thm : c_Python_optimizer_analysis_c_optimize_pop_top_L434_spec := by unfold c_Python_optimizer_analysis_c_optimize_pop_top_L434_spec c_Python_optimizer_analysis_c_optimize_pop_top_L434_fn; c_wp_loop

/-- Mirror of `Python/optimizer_analysis.c:804-829` (`_Py_uop_analyze_and_optimize`). -/
def c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_fn : CFunc :=
  { name := "_Py_uop_analyze_and_optimize"
    pyFile := "Python/optimizer_analysis.c"
    lineStart := 804
    lineEnd := 829
    params := ["tstate", "buffer", "length", "curr_stacklen", "output", "dependencies"]
    body := (.seq (.seq (.callAssign "s" "_PyThreadState_GetStatsFast" []) (.ifElse (.binop .ne (.var "s") (.int 0)) (.assignField (.field (.var "s") "optimization_stats") "optimizer_attempts" (.binop .add (.field (.field (.var "s") "optimization_stats") "optimizer_attempts") (.int 1))) .nop)) (.seq (.callAssign "length" "optimize_uops" [(.var "tstate"), (.var "buffer"), (.var "length"), (.var "curr_stacklen"), (.var "output"), (.var "dependencies")]) (.seq (.ifElse (.binop .eq (.var "length") (.int 0)) (.ret (.var "length")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "length") (.int 0))])) (.seq (.callAssign "length" "remove_unneeded_uops" [(.var "output"), (.var "length")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "length") (.int 0))])) (.seq (.seq (.callAssign "s" "_PyThreadState_GetStatsFast" []) (.ifElse (.binop .ne (.var "s") (.int 0)) (.assignField (.field (.var "s") "optimization_stats") "optimizer_successes" (.binop .add (.field (.field (.var "s") "optimization_stats") "optimizer_successes") (.int 1))) .nop)) (.ret (.var "length"))))))))) }

def c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_buffer : CVal) (a_length : CVal) (a_curr_stacklen : CVal) (a_output : CVal) (a_dependencies : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; let s_2 := defaultCEnv "optimize_uops" [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] (setFieldVal s_1.2 (fieldVal s_1.2 s_1.1 "optimization_stats") "optimizer_attempts" (evalBinOp .add (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "optimization_stats") "optimizer_attempts") (CVal.int 1))); (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_fn [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; let s_2 := defaultCEnv "optimize_uops" [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] (setFieldVal s_1.2 (fieldVal s_1.2 s_1.1 "optimization_stats") "optimizer_attempts" (evalBinOp .add (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "optimization_stats") "optimizer_attempts") (CVal.int 1))); let s_3 := defaultCEnv "remove_unneeded_uops" [a_output, s_2.1] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GetStatsFast" [] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_fn [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; let s_2 := defaultCEnv "optimize_uops" [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] (setFieldVal s_1.2 (fieldVal s_1.2 s_1.1 "optimization_stats") "optimizer_attempts" (evalBinOp .add (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "optimization_stats") "optimizer_attempts") (CVal.int 1))); let s_3 := defaultCEnv "remove_unneeded_uops" [a_output, s_2.1] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GetStatsFast" [] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_fn [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; let s_2 := defaultCEnv "optimize_uops" [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_fn [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; let s_2 := defaultCEnv "optimize_uops" [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] s_1.2; let s_3 := defaultCEnv "remove_unneeded_uops" [a_output, s_2.1] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GetStatsFast" [] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_fn [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GetStatsFast" [] h; let s_2 := defaultCEnv "optimize_uops" [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] s_1.2; let s_3 := defaultCEnv "remove_unneeded_uops" [a_output, s_2.1] s_2.2; let s_4 := defaultCEnv "_PyThreadState_GetStatsFast" [] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_fn [a_tstate, a_buffer, a_length, a_curr_stacklen, a_output, a_dependencies] h = s_3.1)))

theorem c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_thm : c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_spec := by unfold c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_spec c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:64-85` (`getpath_abspath`). -/
def c_Modules_getpath_c_getpath_abspath_L64_fn : CFunc :=
  { name := "getpath_abspath"
    pyFile := "Modules/getpath.c"
    lineStart := 64
    lineEnd := 85
    params := ["_unused_self", "args"]
    body := (.seq (.assignLocal "r" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "pathobj"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "path" "PyUnicode_AsWideCharString" [(.var "pathobj"), (.unop .addr (.var "len"))]) (.seq (.ifElse (.var "path") (.seq (.ifElse (.binop .and (.binop .eq (.call "_Py_abspath" [(.call "_Py_normpath" [(.var "path"), (.unop .neg (.int 1))]), (.unop .addr (.var "abs"))]) (.int 0)) (.var "abs")) (.seq (.callAssign "r" "PyUnicode_FromWideChar" [(.var "abs"), (.unop .neg (.int 1))]) (.exprStmt (.call "PyMem_RawFree" [(.var "abs")]))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OSError"), (.str "failed to make path absolute")]))) (.exprStmt (.call "PyMem_Free" [(.var "path")]))) .nop) (.ret (.var "r")))))) }

def c_Modules_getpath_c_getpath_abspath_L64_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_abspath_L64_fn [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_normpath" [s_2.1, (evalUnOp .neg (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "_Py_abspath" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromWideChar" [CVal.null, (evalUnOp .neg (CVal.int 1))] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_4.1 (CVal.int 0)) CVal.null)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_abspath_L64_fn [a__unused_self, a_args] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_normpath" [s_2.1, (evalUnOp .neg (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "_Py_abspath" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_4.1 (CVal.int 0)) CVal.null)).truthy = false → ((callCFuncHeap c_Modules_getpath_c_getpath_abspath_L64_fn [a__unused_self, a_args] h).exc.isSome = true ∧ callCFuncRet c_Modules_getpath_c_getpath_abspath_L64_fn [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_abspath_L64_fn [a__unused_self, a_args] h = (CVal.int 0))))

theorem c_Modules_getpath_c_getpath_abspath_L64_thm : c_Modules_getpath_c_getpath_abspath_L64_spec := by unfold c_Modules_getpath_c_getpath_abspath_L64_spec c_Modules_getpath_c_getpath_abspath_L64_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:89-101` (`getpath_basename`). -/
def c_Modules_getpath_c_getpath_basename_L89_fn : CFunc :=
  { name := "getpath_basename"
    pyFile := "Modules/getpath.c"
    lineStart := 89
    lineEnd := 101
    params := ["_unused_self", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "path"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "end" "PyUnicode_GET_LENGTH" [(.var "path")]) (.seq (.callAssign "pos" "PyUnicode_FindChar" [(.var "path"), (.int 47), (.int 0), (.var "end"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .lt (.var "pos") (.int 0)) (.ret (.call "_Py_NewRef" [(.var "path")])) .nop) (.ret (.call "PyUnicode_Substring" [(.var "path"), (.binop .add (.var "pos") (.int 1)), (.var "end")])))))) }

def c_Modules_getpath_c_getpath_basename_L89_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_basename_L89_fn [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyUnicode_FindChar" [CVal.null, (CVal.int 47), (CVal.int 0), s_2.1, (evalUnOp .neg (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [CVal.null] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_basename_L89_fn [a__unused_self, a_args] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyUnicode_FindChar" [CVal.null, (CVal.int 47), (CVal.int 0), s_2.1, (evalUnOp .neg (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "PyUnicode_Substring" [CVal.null, (evalBinOp .add s_3.1 (CVal.int 1)), s_2.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_basename_L89_fn [a__unused_self, a_args] h = s_4.1)))

theorem c_Modules_getpath_c_getpath_basename_L89_thm : c_Modules_getpath_c_getpath_basename_L89_spec := by unfold c_Modules_getpath_c_getpath_basename_L89_spec c_Modules_getpath_c_getpath_basename_L89_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:121-135` (`getpath_isabs`). -/
def c_Modules_getpath_c_getpath_isabs_L121_fn : CFunc :=
  { name := "getpath_isabs"
    pyFile := "Modules/getpath.c"
    lineStart := 121
    lineEnd := 135
    params := ["_unused_self", "args"]
    body := (.seq (.assignLocal "r" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "pathobj"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "path" "PyUnicode_AsWideCharString" [(.var "pathobj"), (.int 0)]) (.seq (.ifElse (.var "path") (.seq (.assignLocal "r" (.ite (.call "_Py_isabs" [(.var "path")]) (.unop .addr (.bool true)) (.unop .addr (.bool false)))) (.exprStmt (.call "PyMem_Free" [(.var "path")]))) .nop) (.ret (.call "_Py_XNewRef" [(.var "r")])))))) }

def c_Modules_getpath_c_getpath_isabs_L121_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_isabs_L121_fn [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_isabs" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [(if (s_3.1).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).1] (if (s_3.1).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_isabs_L121_fn [a__unused_self, a_args] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [(CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_isabs_L121_fn [a__unused_self, a_args] h = s_3.1)))

theorem c_Modules_getpath_c_getpath_isabs_L121_thm : c_Modules_getpath_c_getpath_isabs_L121_spec := by unfold c_Modules_getpath_c_getpath_isabs_L121_spec c_Modules_getpath_c_getpath_isabs_L121_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:139-170` (`getpath_hassuffix`). -/
def c_Modules_getpath_c_getpath_hassuffix_L139_fn : CFunc :=
  { name := "getpath_hassuffix"
    pyFile := "Modules/getpath.c"
    lineStart := 139
    lineEnd := 170
    params := ["_unused_self", "args"]
    body := (.seq (.assignLocal "r" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "UU"), (.unop .addr (.var "pathobj")), (.unop .addr (.var "suffixobj"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "path" "PyUnicode_AsWideCharString" [(.var "pathobj"), (.unop .addr (.var "len"))]) (.seq (.ifElse (.var "path") (.seq (.callAssign "suffix" "PyUnicode_AsWideCharString" [(.var "suffixobj"), (.unop .addr (.var "suffixLen"))]) (.seq (.ifElse (.var "suffix") (.seq (.ifElse (.binop .or (.binop .gt (.var "suffixLen") (.var "len")) (.binop .ne (.call "wcscmp" [(.unop .addr (.index (.var "path") (.binop .sub (.var "len") (.var "suffixLen")))), (.var "suffix")]) (.int 0))) (.callAssign "r" "_Py_NewRef" [(.unop .addr (.bool false))]) (.callAssign "r" "_Py_NewRef" [(.unop .addr (.bool true))])) (.exprStmt (.call "PyMem_Free" [(.var "suffix")]))) .nop) (.exprStmt (.call "PyMem_Free" [(.var "path")])))) .nop) (.ret (.var "r")))))) }

def c_Modules_getpath_c_getpath_hassuffix_L139_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "UU"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_hassuffix_L139_fn [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "UU"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "wcscmp" [(evalUnOp .addr (indexVal s_3.2 s_2.1 (evalBinOp .sub CVal.null CVal.null))), s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.bool false))] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = true → ((evalBinOp .or (evalBinOp .gt CVal.null CVal.null) (evalBinOp .ne s_4.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_hassuffix_L139_fn [a__unused_self, a_args] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "UU"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "wcscmp" [(evalUnOp .addr (indexVal s_3.2 s_2.1 (evalBinOp .sub CVal.null CVal.null))), s_3.1] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.bool true))] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = true → ((evalBinOp .or (evalBinOp .gt CVal.null CVal.null) (evalBinOp .ne s_4.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_hassuffix_L139_fn [a__unused_self, a_args] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "UU"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (s_3.1).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_hassuffix_L139_fn [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "UU"), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_hassuffix_L139_fn [a__unused_self, a_args] h = (CVal.int 0))))

theorem c_Modules_getpath_c_getpath_hassuffix_L139_thm : c_Modules_getpath_c_getpath_hassuffix_L139_spec := by unfold c_Modules_getpath_c_getpath_hassuffix_L139_spec c_Modules_getpath_c_getpath_hassuffix_L139_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:3019-3035` (`KeyError_str`). -/
def c_Objects_exceptions_c_KeyError_str_L3019_fn : CFunc :=
  { name := "KeyError_str"
    pyFile := "Objects/exceptions.c"
    lineStart := 3019
    lineEnd := 3035
    params := ["op"]
    body := (.seq (.callAssign "self" "PyBaseExceptionObject_CAST" [(.var "op")]) (.seq (.ifElse (.binop .eq (.call "PyTuple_GET_SIZE" [(.field (.var "self") "args")]) (.int 1)) (.ret (.call "PyObject_Repr" [(.index (.field (.field (.var "self") "args") "ob_item") (.int 0))])) .nop) (.ret (.call "BaseException_str" [(.var "op")])))) }

def c_Objects_exceptions_c_KeyError_str_L3019_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (let s_1 := defaultCEnv "PyBaseExceptionObject_CAST" [a_op] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(fieldVal s_1.2 s_1.1 "args")] s_1.2; let s_3 := defaultCEnv "PyObject_Repr" [(indexVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "args") "ob_item") (CVal.int 0))] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_exceptions_c_KeyError_str_L3019_fn [a_op] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyBaseExceptionObject_CAST" [a_op] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(fieldVal s_1.2 s_1.1 "args")] s_1.2; let s_3 := defaultCEnv "BaseException_str" [a_op] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_exceptions_c_KeyError_str_L3019_fn [a_op] h = s_3.1)))

theorem c_Objects_exceptions_c_KeyError_str_L3019_thm : c_Objects_exceptions_c_KeyError_str_L3019_spec := by unfold c_Objects_exceptions_c_KeyError_str_L3019_spec c_Objects_exceptions_c_KeyError_str_L3019_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:4592-4626` (`_PyBuiltins_AddExceptions`). -/
def c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn (fuel : Nat) : CFunc :=
  { name := "_PyBuiltins_AddExceptions"
    pyFile := "Objects/exceptions.c"
    lineStart := 4592
    lineEnd := 4626
    params := ["bltinmod"]
    body := (.seq (.callAssign "mod_dict" "PyModule_GetDict" [(.var "bltinmod")]) (.seq (.ifElse (.binop .eq (.var "mod_dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.seq (.assignLocal "item" (.index (.var "static_exceptions") (.var "i"))) (.ifElse (.call "PyDict_SetItemString" [(.var "mod_dict"), (.field (.var "item") "name"), (.field (.var "item") "exc")]) (.ret (.unop .neg (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "PyExc_ExceptionGroup" "create_exception_group_class" []) (.seq (.ifElse (.unop .not (.var "PyExc_ExceptionGroup")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "PyDict_SetItemString" [(.var "mod_dict"), (.str "ExceptionGroup"), (.var "PyExc_ExceptionGroup")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "PyDict_SetItemString" [(.var "mod_dict"), (.str "EnvironmentError"), (.var "PyExc_OSError")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "PyDict_SetItemString" [(.var "mod_dict"), (.str "IOError"), (.var "PyExc_OSError")]) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))) }

def c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_bltinmod : CVal),
    (let s_1 := defaultCEnv "PyModule_GetDict" [a_bltinmod] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn (fuel + 2)) [a_bltinmod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyModule_GetDict" [a_bltinmod] h; let s_2 := defaultCEnv "create_exception_group_class" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn (fuel + 2)) [a_bltinmod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyModule_GetDict" [a_bltinmod] h; let s_2 := defaultCEnv "create_exception_group_class" [] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "ExceptionGroup"), s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = true → (callCFuncRet (c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn (fuel + 2)) [a_bltinmod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyModule_GetDict" [a_bltinmod] h; let s_2 := defaultCEnv "create_exception_group_class" [] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "ExceptionGroup"), s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "EnvironmentError"), CVal.null] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = false → (s_4.1).truthy = true → (callCFuncRet (c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn (fuel + 2)) [a_bltinmod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyModule_GetDict" [a_bltinmod] h; let s_2 := defaultCEnv "create_exception_group_class" [] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "ExceptionGroup"), s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "EnvironmentError"), CVal.null] s_3.2; let s_5 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "IOError"), CVal.null] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = false → (s_4.1).truthy = false → (s_5.1).truthy = true → (callCFuncRet (c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn (fuel + 2)) [a_bltinmod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyModule_GetDict" [a_bltinmod] h; let s_2 := defaultCEnv "create_exception_group_class" [] s_1.2; let s_3 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "ExceptionGroup"), s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "EnvironmentError"), CVal.null] s_3.2; let s_5 := defaultCEnv "PyDict_SetItemString" [s_1.1, (CVal.str "IOError"), CVal.null] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = false → (s_4.1).truthy = false → (s_5.1).truthy = false → (callCFuncRet (c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn (fuel + 2)) [a_bltinmod] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyModule_GetDict" [a_bltinmod] h; let s_2 := defaultCEnv "PyDict_SetItemString" [s_1.1, (fieldVal s_1.2 (indexVal s_1.2 CVal.null (CVal.int 0)) "name"), (fieldVal s_1.2 (indexVal s_1.2 CVal.null (CVal.int 0)) "exc")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = true → (s_2.1).truthy = true → (callCFuncRet (c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn (fuel + 2)) [a_bltinmod] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_thm : c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_spec := by unfold c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_spec c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/fastsearch.h:49-104` (`stringlib_find_char`). -/
def c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_find_char"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 49
    lineEnd := 104
    params := ["s", "n", "ch"]
    body := (.seq (.assignLocal "p" (.var "s")) (.seq (.assignLocal "e" (.binop .add (.var "s") (.var "n"))) (.seq (.ifElse (.binop .gt (.var "n") (.int 15)) (.seq (.callAssign "p" "memchr" [(.var "s"), (.var "ch"), (.var "n")]) (.seq (.ifElse (.binop .ne (.var "p") (.int 0)) (.ret (.binop .sub (.var "p") (.var "s"))) .nop) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.whileLoop fuel (.binop .lt (.var "p") (.var "e")) (.seq (.ifElse (.binop .eq (.unop .deref (.var "p")) (.var "ch")) (.ret (.binop .sub (.var "p") (.var "s"))) .nop) (.assignLocal "p" (.binop .add (.var "p") (.int 1))))) (.ret (.unop .neg (.int 1))))))) }

def c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s : CVal) (a_n : CVal) (a_ch : CVal),
    (let s_1 := defaultCEnv "memchr" [a_s, a_ch, a_n] h; (((evalBinOp .gt a_n (CVal.int 15))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalBinOp .sub s_1.1 a_s)))) ∧
    (let s_1 := defaultCEnv "memchr" [a_s, a_ch, a_n] h; (((evalBinOp .gt a_n (CVal.int 15))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (((evalBinOp .gt a_n (CVal.int 15))).truthy = false → ((evalBinOp .lt a_s (evalBinOp .add a_s a_n))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .gt a_n (CVal.int 15))).truthy = false → ((evalBinOp .lt a_s (evalBinOp .add a_s a_n))).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_s) a_ch)).truthy = true → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalBinOp .sub a_s a_s))) ∧
    (((evalBinOp .gt a_n (CVal.int 15))).truthy = false → ((evalBinOp .lt a_s (evalBinOp .add a_s a_n))).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_s) a_ch)).truthy = false → ((evalBinOp .lt (evalBinOp .add a_s (CVal.int 1)) (evalBinOp .add a_s a_n))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_thm : c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_spec c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/fastsearch.h:115-177` (`stringlib_rfind_char`). -/
def c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_fn (fuel : Nat) : CFunc :=
  { name := "stringlib_rfind_char"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 115
    lineEnd := 177
    params := ["s", "n", "ch"]
    body := (.seq (.ifElse (.binop .gt (.var "n") (.int 15)) (.seq (.callAssign "p" "memrchr" [(.var "s"), (.var "ch"), (.var "n")]) (.seq (.ifElse (.binop .ne (.var "p") (.int 0)) (.ret (.binop .sub (.var "p") (.var "s"))) .nop) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignLocal "p" (.binop .add (.var "s") (.var "n"))) (.seq (.whileLoop fuel (.binop .gt (.var "p") (.var "s")) (.seq (.assignLocal "p" (.binop .sub (.var "p") (.int 1))) (.ifElse (.binop .eq (.unop .deref (.var "p")) (.var "ch")) (.ret (.binop .sub (.var "p") (.var "s"))) .nop))) (.ret (.unop .neg (.int 1)))))) }

def c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s : CVal) (a_n : CVal) (a_ch : CVal),
    (let s_1 := defaultCEnv "memrchr" [a_s, a_ch, a_n] h; (((evalBinOp .gt a_n (CVal.int 15))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalBinOp .sub s_1.1 a_s)))) ∧
    (let s_1 := defaultCEnv "memrchr" [a_s, a_ch, a_n] h; (((evalBinOp .gt a_n (CVal.int 15))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (((evalBinOp .gt a_n (CVal.int 15))).truthy = false → ((evalBinOp .gt (evalBinOp .add a_s a_n) a_s)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .gt a_n (CVal.int 15))).truthy = false → ((evalBinOp .gt (evalBinOp .add a_s a_n) a_s)).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .sub (evalBinOp .add a_s a_n) (CVal.int 1))) a_ch)).truthy = true → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalBinOp .sub (evalBinOp .sub (evalBinOp .add a_s a_n) (CVal.int 1)) a_s))) ∧
    (((evalBinOp .gt a_n (CVal.int 15))).truthy = false → ((evalBinOp .gt (evalBinOp .add a_s a_n) a_s)).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .sub (evalBinOp .add a_s a_n) (CVal.int 1))) a_ch)).truthy = false → ((evalBinOp .gt (evalBinOp .sub (evalBinOp .add a_s a_n) (CVal.int 1)) a_s)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_fn (fuel + 2)) [a_s, a_n, a_ch] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_thm : c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_spec c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/fastsearch.h:196-246` (`stringlib__lex_search`). -/
def c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_fn (fuel : Nat) : CFunc :=
  { name := "stringlib__lex_search"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 196
    lineEnd := 246
    params := ["needle", "len_needle", "return_period", "invert_alphabet"]
    body := (.seq (.assignLocal "max_suffix" (.int 0)) (.seq (.assignLocal "candidate" (.int 1)) (.seq (.assignLocal "k" (.int 0)) (.seq (.assignLocal "period" (.int 1)) (.seq (.whileLoop fuel (.binop .lt (.binop .add (.var "candidate") (.var "k")) (.var "len_needle")) (.seq (.assignLocal "a" (.index (.var "needle") (.binop .add (.var "candidate") (.var "k")))) (.seq (.assignLocal "b" (.index (.var "needle") (.binop .add (.var "max_suffix") (.var "k")))) (.ifElse (.ite (.var "invert_alphabet") (.binop .lt (.var "b") (.var "a")) (.binop .lt (.var "a") (.var "b"))) (.seq (.assignLocal "candidate" (.binop .add (.var "candidate") (.binop .add (.var "k") (.int 1)))) (.seq (.assignLocal "k" (.int 0)) (.assignLocal "period" (.binop .sub (.var "candidate") (.var "max_suffix"))))) (.ifElse (.binop .eq (.var "a") (.var "b")) (.ifElse (.binop .ne (.binop .add (.var "k") (.int 1)) (.var "period")) (.assignLocal "k" (.binop .add (.var "k") (.int 1))) (.seq (.assignLocal "candidate" (.binop .add (.var "candidate") (.var "period"))) (.assignLocal "k" (.int 0)))) (.seq (.assignLocal "max_suffix" (.var "candidate")) (.seq (.assignLocal "candidate" (.binop .add (.var "candidate") (.int 1))) (.seq (.assignLocal "k" (.int 0)) (.assignLocal "period" (.int 1)))))))))) (.seq (.exprStmt (.var "period")) (.ret (.var "max_suffix")))))))) }

def c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_needle : Nat) (a_len_needle : CVal) (a_return_period : CVal) (a_invert_alphabet : CVal),
    (((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 0)) a_len_needle)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_fn (fuel + 2)) [(CVal.ptr o_needle), a_len_needle, a_return_period, a_invert_alphabet] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 0)) a_len_needle)).truthy = true → ((if (a_invert_alphabet).truthy then ((evalBinOp .lt (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 0) (CVal.int 0))) (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 1) (CVal.int 0)))), h) else ((evalBinOp .lt (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 1) (CVal.int 0))) (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 0) (CVal.int 0)))), h)).1).truthy = true → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (CVal.int 1) (evalBinOp .add (CVal.int 0) (CVal.int 1))) (CVal.int 0)) a_len_needle)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_fn (fuel + 2)) [(CVal.ptr o_needle), a_len_needle, a_return_period, a_invert_alphabet] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 0)) a_len_needle)).truthy = true → ((if (a_invert_alphabet).truthy then ((evalBinOp .lt (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 0) (CVal.int 0))) (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 1) (CVal.int 0)))), h) else ((evalBinOp .lt (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 1) (CVal.int 0))) (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 0) (CVal.int 0)))), h)).1).truthy = false → ((evalBinOp .eq (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 1) (CVal.int 0))) (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 0) (CVal.int 0))))).truthy = true → ((evalBinOp .ne (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.int 1))).truthy = false → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (CVal.int 1) (CVal.int 1)) (CVal.int 0)) a_len_needle)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_fn (fuel + 2)) [(CVal.ptr o_needle), a_len_needle, a_return_period, a_invert_alphabet] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 0)) a_len_needle)).truthy = true → ((if (a_invert_alphabet).truthy then ((evalBinOp .lt (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 0) (CVal.int 0))) (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 1) (CVal.int 0)))), h) else ((evalBinOp .lt (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 1) (CVal.int 0))) (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 0) (CVal.int 0)))), h)).1).truthy = false → ((evalBinOp .eq (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 1) (CVal.int 0))) (indexVal h (CVal.ptr o_needle) (evalBinOp .add (CVal.int 0) (CVal.int 0))))).truthy = false → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (CVal.int 1) (CVal.int 1)) (CVal.int 0)) a_len_needle)).truthy = false → (callCFuncRet (c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_fn (fuel + 2)) [(CVal.ptr o_needle), a_len_needle, a_return_period, a_invert_alphabet] h = (CVal.int 1)))

theorem c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_thm : c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_spec c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_fn; c_wp_loop

/-- Mirror of `Objects/stringlib/fastsearch.h:248-305` (`stringlib__factorize`). -/
def c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_fn : CFunc :=
  { name := "stringlib__factorize"
    pyFile := "Objects/stringlib/fastsearch.h"
    lineStart := 248
    lineEnd := 305
    params := ["needle", "len_needle", "return_period"]
    body := (.seq (.callAssign "cut1" "asciilib__lex_search" [(.var "needle"), (.var "len_needle"), (.unop .addr (.var "period1")), (.int 0)]) (.seq (.callAssign "cut2" "asciilib__lex_search" [(.var "needle"), (.var "len_needle"), (.unop .addr (.var "period2")), (.int 1)]) (.seq (.ifElse (.binop .gt (.var "cut1") (.var "cut2")) (.seq (.assignLocal "period" (.var "period1")) (.assignLocal "cut" (.var "cut1"))) (.seq (.assignLocal "period" (.var "period2")) (.assignLocal "cut" (.var "cut2")))) (.seq (.exprStmt (.var "period")) (.ret (.var "cut")))))) }

def c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_spec : Prop :=
  ∀ (h : CHeap) (a_needle : CVal) (a_len_needle : CVal) (a_return_period : CVal),
    (let s_1 := defaultCEnv "asciilib__lex_search" [a_needle, a_len_needle, (evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "asciilib__lex_search" [a_needle, a_len_needle, (evalUnOp .addr CVal.null), (CVal.int 1)] s_1.2; (((evalBinOp .gt s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_fn [a_needle, a_len_needle, a_return_period] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "asciilib__lex_search" [a_needle, a_len_needle, (evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "asciilib__lex_search" [a_needle, a_len_needle, (evalUnOp .addr CVal.null), (CVal.int 1)] s_1.2; (((evalBinOp .gt s_1.1 s_2.1)).truthy = false → (callCFuncRet c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_fn [a_needle, a_len_needle, a_return_period] h = s_2.1)))

theorem c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_thm : c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_spec := by unfold c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_spec c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_fn; c_wp_loop

/-- Mirror of `Python/pytime.c:62-74` (`_PyTime_GCD`). -/
def c_Python_pytime_c__PyTime_GCD_L62_fn (fuel : Nat) : CFunc :=
  { name := "_PyTime_GCD"
    pyFile := "Python/pytime.c"
    lineStart := 62
    lineEnd := 74
    params := ["x", "y"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.whileLoop fuel (.binop .ne (.var "y") (.int 0)) (.seq (.assignLocal "tmp" (.var "y")) (.seq (.assignLocal "y" (.binop .mod (.var "x") (.var "y"))) (.assignLocal "x" (.var "tmp"))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "x")))))) }

def c_Python_pytime_c__PyTime_GCD_L62_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_x : CVal) (a_y : CVal),
    (((evalBinOp .ne a_y (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pytime_c__PyTime_GCD_L62_fn (fuel + 2)) [a_x, a_y] h = a_x)) ∧
    (((evalBinOp .ne a_y (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalBinOp .mod a_x a_y) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_pytime_c__PyTime_GCD_L62_fn (fuel + 2)) [a_x, a_y] h = a_y))

theorem c_Python_pytime_c__PyTime_GCD_L62_thm : c_Python_pytime_c__PyTime_GCD_L62_spec := by unfold c_Python_pytime_c__PyTime_GCD_L62_spec c_Python_pytime_c__PyTime_GCD_L62_fn; c_wp_loop

/-- Mirror of `Python/pytime.c:405-449` (`pytime_double_to_denominator`). -/
def c_Python_pytime_c_pytime_double_to_denominator_L405_fn : CFunc :=
  { name := "pytime_double_to_denominator"
    pyFile := "Python/pytime.c"
    lineStart := 405
    lineEnd := 449
    params := ["d", "sec", "numerator", "idenominator", "round"]
    body := (.seq (.assignLocal "denominator" (.var "idenominator")) (.seq (.callAssign "floatpart" "modf" [(.var "d"), (.unop .addr (.var "intpart"))]) (.seq (.assignLocal "floatpart" (.binop .mul (.var "floatpart") (.var "denominator"))) (.seq (.callAssign "floatpart" "pytime_round" [(.var "floatpart"), (.var "round")]) (.seq (.ifElse (.binop .ge (.var "floatpart") (.var "denominator")) (.seq (.assignLocal "floatpart" (.binop .sub (.var "floatpart") (.var "denominator"))) (.assignLocal "intpart" (.binop .add (.var "intpart") (.opaque "float_1" [])))) (.ifElse (.binop .lt (.var "floatpart") (.int 0)) (.seq (.assignLocal "floatpart" (.binop .add (.var "floatpart") (.var "denominator"))) (.assignLocal "intpart" (.binop .sub (.var "intpart") (.opaque "float_1" [])))) .nop)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.binop .and (.binop .le (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)) (.var "intpart")) (.binop .lt (.var "intpart") (.unop .neg (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)))))) (.seq (.exprStmt (.call "pytime_time_t_overflow" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "intpart")) (.seq (.exprStmt (.var "floatpart")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0)))))))))))) }

def c_Python_pytime_c_pytime_double_to_denominator_L405_spec : Prop :=
  ∀ (h : CHeap) (a_d : CVal) (a_sec : CVal) (a_numerator : CVal) (a_idenominator : CVal) (a_round : CVal),
    (let s_1 := defaultCEnv "modf" [a_d, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "pytime_round" [(evalBinOp .mul s_1.1 a_idenominator), a_round] s_1.2; (((evalBinOp .ge s_2.1 a_idenominator)).truthy = true → ((evalUnOp .not (evalBinOp .and (evalBinOp .le (evalBinOp .sub (evalUnOp .neg (CVal.int 9223372036854775807)) (CVal.int 1)) (evalBinOp .add CVal.null (CVal.opaque "float_1" []))) (evalBinOp .lt (evalBinOp .add CVal.null (CVal.opaque "float_1" [])) (evalUnOp .neg (evalBinOp .sub (evalUnOp .neg (CVal.int 9223372036854775807)) (CVal.int 1))))))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_double_to_denominator_L405_fn [a_d, a_sec, a_numerator, a_idenominator, a_round] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "modf" [a_d, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "pytime_round" [(evalBinOp .mul s_1.1 a_idenominator), a_round] s_1.2; (((evalBinOp .ge s_2.1 a_idenominator)).truthy = true → ((evalUnOp .not (evalBinOp .and (evalBinOp .le (evalBinOp .sub (evalUnOp .neg (CVal.int 9223372036854775807)) (CVal.int 1)) (evalBinOp .add CVal.null (CVal.opaque "float_1" []))) (evalBinOp .lt (evalBinOp .add CVal.null (CVal.opaque "float_1" [])) (evalUnOp .neg (evalBinOp .sub (evalUnOp .neg (CVal.int 9223372036854775807)) (CVal.int 1))))))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_double_to_denominator_L405_fn [a_d, a_sec, a_numerator, a_idenominator, a_round] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "modf" [a_d, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "pytime_round" [(evalBinOp .mul s_1.1 a_idenominator), a_round] s_1.2; (((evalBinOp .ge s_2.1 a_idenominator)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not (evalBinOp .and (evalBinOp .le (evalBinOp .sub (evalUnOp .neg (CVal.int 9223372036854775807)) (CVal.int 1)) (evalBinOp .sub CVal.null (CVal.opaque "float_1" []))) (evalBinOp .lt (evalBinOp .sub CVal.null (CVal.opaque "float_1" [])) (evalUnOp .neg (evalBinOp .sub (evalUnOp .neg (CVal.int 9223372036854775807)) (CVal.int 1))))))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_double_to_denominator_L405_fn [a_d, a_sec, a_numerator, a_idenominator, a_round] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "modf" [a_d, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "pytime_round" [(evalBinOp .mul s_1.1 a_idenominator), a_round] s_1.2; (((evalBinOp .ge s_2.1 a_idenominator)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not (evalBinOp .and (evalBinOp .le (evalBinOp .sub (evalUnOp .neg (CVal.int 9223372036854775807)) (CVal.int 1)) (evalBinOp .sub CVal.null (CVal.opaque "float_1" []))) (evalBinOp .lt (evalBinOp .sub CVal.null (CVal.opaque "float_1" [])) (evalUnOp .neg (evalBinOp .sub (evalUnOp .neg (CVal.int 9223372036854775807)) (CVal.int 1))))))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_double_to_denominator_L405_fn [a_d, a_sec, a_numerator, a_idenominator, a_round] h = (CVal.int 0))))

theorem c_Python_pytime_c_pytime_double_to_denominator_L405_thm : c_Python_pytime_c_pytime_double_to_denominator_L405_spec := by unfold c_Python_pytime_c_pytime_double_to_denominator_L405_spec c_Python_pytime_c_pytime_double_to_denominator_L405_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:174-195` (`getpath_isdir`). -/
def c_Modules_getpath_c_getpath_isdir_L174_fn : CFunc :=
  { name := "getpath_isdir"
    pyFile := "Modules/getpath.c"
    lineStart := 174
    lineEnd := 195
    params := ["_unused_self", "args"]
    body := (.seq (.assignLocal "r" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "pathobj"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "path" "PyUnicode_AsWideCharString" [(.var "pathobj"), (.int 0)]) (.seq (.ifElse (.var "path") (.seq (.assignLocal "r" (.ite (.binop .and (.binop .eq (.call "_Py_wstat" [(.var "path"), (.unop .addr (.var "st"))]) (.int 0)) (.binop .eq (.binop .band (.field (.var "st") "st_mode") (.int 61440)) (.int 16384))) (.unop .addr (.bool true)) (.unop .addr (.bool false)))) (.exprStmt (.call "PyMem_Free" [(.var "path")]))) .nop) (.ret (.call "_Py_XNewRef" [(.var "r")])))))) }

def c_Modules_getpath_c_getpath_isdir_L174_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_isdir_L174_fn [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_wstat" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [(if ((evalBinOp .and (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .eq (evalBinOp .band (fieldVal s_3.2 CVal.null "st_mode") (CVal.int 61440)) (CVal.int 16384)))).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).1] (if ((evalBinOp .and (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .eq (evalBinOp .band (fieldVal s_3.2 CVal.null "st_mode") (CVal.int 61440)) (CVal.int 16384)))).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_isdir_L174_fn [a__unused_self, a_args] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [(CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_isdir_L174_fn [a__unused_self, a_args] h = s_3.1)))

theorem c_Modules_getpath_c_getpath_isdir_L174_thm : c_Modules_getpath_c_getpath_isdir_L174_spec := by unfold c_Modules_getpath_c_getpath_isdir_L174_spec c_Modules_getpath_c_getpath_isdir_L174_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:199-220` (`getpath_isfile`). -/
def c_Modules_getpath_c_getpath_isfile_L199_fn : CFunc :=
  { name := "getpath_isfile"
    pyFile := "Modules/getpath.c"
    lineStart := 199
    lineEnd := 220
    params := ["_unused_self", "args"]
    body := (.seq (.assignLocal "r" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "pathobj"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "path" "PyUnicode_AsWideCharString" [(.var "pathobj"), (.int 0)]) (.seq (.ifElse (.var "path") (.seq (.assignLocal "r" (.ite (.binop .and (.binop .eq (.call "_Py_wstat" [(.var "path"), (.unop .addr (.var "st"))]) (.int 0)) (.binop .eq (.binop .band (.field (.var "st") "st_mode") (.int 61440)) (.int 32768))) (.unop .addr (.bool true)) (.unop .addr (.bool false)))) (.exprStmt (.call "PyMem_Free" [(.var "path")]))) .nop) (.ret (.call "_Py_XNewRef" [(.var "r")])))))) }

def c_Modules_getpath_c_getpath_isfile_L199_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_isfile_L199_fn [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_wstat" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [(if ((evalBinOp .and (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .eq (evalBinOp .band (fieldVal s_3.2 CVal.null "st_mode") (CVal.int 61440)) (CVal.int 32768)))).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).1] (if ((evalBinOp .and (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .eq (evalBinOp .band (fieldVal s_3.2 CVal.null "st_mode") (CVal.int 61440)) (CVal.int 32768)))).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_isfile_L199_fn [a__unused_self, a_args] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [(CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_isfile_L199_fn [a__unused_self, a_args] h = s_3.1)))

theorem c_Modules_getpath_c_getpath_isfile_L199_thm : c_Modules_getpath_c_getpath_isfile_L199_spec := by unfold c_Modules_getpath_c_getpath_isfile_L199_spec c_Modules_getpath_c_getpath_isfile_L199_fn; c_wp_loop

/-- Mirror of `Modules/getpath.c:224-252` (`getpath_isxfile`). -/
def c_Modules_getpath_c_getpath_isxfile_L224_fn : CFunc :=
  { name := "getpath_isxfile"
    pyFile := "Modules/getpath.c"
    lineStart := 224
    lineEnd := 252
    params := ["_unused_self", "args"]
    body := (.seq (.assignLocal "r" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U"), (.unop .addr (.var "pathobj"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "path" "PyUnicode_AsWideCharString" [(.var "pathobj"), (.unop .addr (.var "cchPath"))]) (.seq (.ifElse (.var "path") (.seq (.assignLocal "r" (.ite (.binop .and (.binop .and (.binop .eq (.call "_Py_wstat" [(.var "path"), (.unop .addr (.var "st"))]) (.int 0)) (.binop .eq (.binop .band (.field (.var "st") "st_mode") (.int 61440)) (.int 32768))) (.binop .band (.field (.var "st") "st_mode") (.int 73))) (.unop .addr (.bool true)) (.unop .addr (.bool false)))) (.exprStmt (.call "PyMem_Free" [(.var "path")]))) .nop) (.ret (.call "_Py_XNewRef" [(.var "r")])))))) }

def c_Modules_getpath_c_getpath_isxfile_L224_spec : Prop :=
  ∀ (h : CHeap) (a__unused_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_isxfile_L224_fn [a__unused_self, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_wstat" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_XNewRef" [(if ((evalBinOp .and (evalBinOp .and (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .eq (evalBinOp .band (fieldVal s_3.2 CVal.null "st_mode") (CVal.int 61440)) (CVal.int 32768))) (evalBinOp .band (fieldVal s_3.2 CVal.null "st_mode") (CVal.int 73)))).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).1] (if ((evalBinOp .and (evalBinOp .and (evalBinOp .eq s_3.1 (CVal.int 0)) (evalBinOp .eq (evalBinOp .band (fieldVal s_3.2 CVal.null "st_mode") (CVal.int 61440)) (CVal.int 32768))) (evalBinOp .band (fieldVal s_3.2 CVal.null "st_mode") (CVal.int 73)))).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules_getpath_c_getpath_isxfile_L224_fn [a__unused_self, a_args] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_AsWideCharString" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [(CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules_getpath_c_getpath_isxfile_L224_fn [a__unused_self, a_args] h = s_3.1)))

theorem c_Modules_getpath_c_getpath_isxfile_L224_thm : c_Modules_getpath_c_getpath_isxfile_L224_spec := by unfold c_Modules_getpath_c_getpath_isxfile_L224_spec c_Modules_getpath_c_getpath_isxfile_L224_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:163-182` (`BaseException_str`). -/
def c_Objects_exceptions_c_BaseException_str_L163_fn : CFunc :=
  { name := "BaseException_str"
    pyFile := "Objects/exceptions.c"
    lineStart := 163
    lineEnd := 182
    params := ["op"]
    body := (.seq (.callAssign "self" "PyBaseExceptionObject_CAST" [(.var "op")]) (.seq (.switch (.call "PyTuple_GET_SIZE" [(.field (.var "self") "args")]) [(0, (.callAssign "res" "Py_GetConstant" [(.int 7)])), (1, (.callAssign "res" "PyObject_Str" [(.index (.field (.field (.var "self") "args") "ob_item") (.int 0))]))] (.callAssign "res" "PyObject_Str" [(.field (.var "self") "args")])) (.ret (.var "res")))) }

def c_Objects_exceptions_c_BaseException_str_L163_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (let s_1 := defaultCEnv "PyBaseExceptionObject_CAST" [a_op] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(fieldVal s_1.2 s_1.1 "args")] s_1.2; let s_3 := defaultCEnv "Py_GetConstant" [(CVal.int 7)] s_2.2; (s_2.1 = CVal.int 0 → (callCFuncRet c_Objects_exceptions_c_BaseException_str_L163_fn [a_op] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyBaseExceptionObject_CAST" [a_op] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(fieldVal s_1.2 s_1.1 "args")] s_1.2; let s_3 := defaultCEnv "PyObject_Str" [(indexVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "args") "ob_item") (CVal.int 0))] s_2.2; (s_2.1 = CVal.int 1 → (callCFuncRet c_Objects_exceptions_c_BaseException_str_L163_fn [a_op] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyBaseExceptionObject_CAST" [a_op] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(fieldVal s_1.2 s_1.1 "args")] s_1.2; let s_3 := defaultCEnv "PyObject_Str" [(fieldVal s_2.2 s_1.1 "args")] s_2.2; ((∀ k ∈ [0, 1], s_2.1 ≠ CVal.int k) → (callCFuncRet c_Objects_exceptions_c_BaseException_str_L163_fn [a_op] h = s_3.1)))

theorem c_Objects_exceptions_c_BaseException_str_L163_thm : c_Objects_exceptions_c_BaseException_str_L163_spec := by unfold c_Objects_exceptions_c_BaseException_str_L163_spec c_Objects_exceptions_c_BaseException_str_L163_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:185-202` (`BaseException_repr`). -/
def c_Objects_exceptions_c_BaseException_repr_L185_fn : CFunc :=
  { name := "BaseException_repr"
    pyFile := "Objects/exceptions.c"
    lineStart := 185
    lineEnd := 202
    params := ["op"]
    body := (.seq (.callAssign "self" "PyBaseExceptionObject_CAST" [(.var "op")]) (.seq (.seq (.callAssign "name" "_PyType_Name" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.ifElse (.binop .eq (.call "PyTuple_GET_SIZE" [(.field (.var "self") "args")]) (.int 1)) (.callAssign "res" "PyUnicode_FromFormat" [(.str "%s(%R)"), (.var "name"), (.index (.field (.field (.var "self") "args") "ob_item") (.int 0))]) (.callAssign "res" "PyUnicode_FromFormat" [(.str "%s%R"), (.var "name"), (.field (.var "self") "args")]))) (.ret (.var "res")))) }

def c_Objects_exceptions_c_BaseException_repr_L185_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (let s_1 := defaultCEnv "PyBaseExceptionObject_CAST" [a_op] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyType_Name" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [(fieldVal s_3.2 s_1.1 "args")] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s(%R)"), s_3.1, (indexVal s_4.2 (fieldVal s_4.2 (fieldVal s_4.2 s_1.1 "args") "ob_item") (CVal.int 0))] s_4.2; (((evalBinOp .eq s_4.1 (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_exceptions_c_BaseException_repr_L185_fn [a_op] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyBaseExceptionObject_CAST" [a_op] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyType_Name" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyTuple_GET_SIZE" [(fieldVal s_3.2 s_1.1 "args")] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s%R"), s_3.1, (fieldVal s_4.2 s_1.1 "args")] s_4.2; (((evalBinOp .eq s_4.1 (CVal.int 1))).truthy = false → (callCFuncRet c_Objects_exceptions_c_BaseException_repr_L185_fn [a_op] h = s_5.1)))

theorem c_Objects_exceptions_c_BaseException_repr_L185_thm : c_Objects_exceptions_c_BaseException_repr_L185_spec := by unfold c_Objects_exceptions_c_BaseException_repr_L185_spec c_Objects_exceptions_c_BaseException_repr_L185_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:586-592` (`PyException_SetArgs`). -/
def c_Objects_exceptions_c_PyException_SetArgs_L586_fn : CFunc :=
  { name := "PyException_SetArgs"
    pyFile := "Objects/exceptions.c"
    lineStart := 586
    lineEnd := 592
    params := ["self", "args"]
    body := (.seq (.exprStmt (.call "Py_INCREF" [(.var "args")])) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.call "PyBaseExceptionObject_CAST" [(.var "self")]) "args"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "args")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")])))))) }

def c_Objects_exceptions_c_PyException_SetArgs_L586_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "Py_INCREF" [a_args] h; let s_2 := defaultCEnv "PyBaseExceptionObject_CAST" [a_self] s_1.2; let s_3 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (fieldVal s_2.2 s_2.1 "args")))] s_2.2; ((callCFuncHeap c_Objects_exceptions_c_PyException_SetArgs_L586_fn [a_self, a_args] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Objects_exceptions_c_PyException_SetArgs_L586_fn [a_self, a_args] h).exc = (s_3.2).exc))

theorem c_Objects_exceptions_c_PyException_SetArgs_L586_thm : c_Objects_exceptions_c_PyException_SetArgs_L586_spec := by unfold c_Objects_exceptions_c_PyException_SetArgs_L586_spec c_Objects_exceptions_c_PyException_SetArgs_L586_fn; c_wp_loop

/-- Mirror of `Objects/exceptions.c:1010-1023` (`_PyExc_CreateExceptionGroup`). -/
def c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_fn : CFunc :=
  { name := "_PyExc_CreateExceptionGroup"
    pyFile := "Objects/exceptions.c"
    lineStart := 1010
    lineEnd := 1023
    params := ["msg_str", "excs"]
    body := (.seq (.callAssign "msg" "PyUnicode_FromString" [(.var "msg_str")]) (.seq (.ifElse (.unop .not (.var "msg")) (.ret (.int 0)) .nop) (.seq (.callAssign "args" "_PyTuple_FromPairSteal" [(.var "msg"), (.call "_Py_NewRef" [(.var "excs")])]) (.seq (.ifElse (.unop .not (.var "args")) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyObject_CallObject" [(.var "PyExc_BaseExceptionGroup"), (.var "args")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "args")])) (.ret (.var "result")))))))) }

def c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_spec : Prop :=
  ∀ (h : CHeap) (a_msg_str : CVal) (a_excs : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_msg_str] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_fn [a_msg_str, a_excs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_msg_str] h; let s_2 := defaultCEnv "_Py_NewRef" [a_excs] s_1.2; let s_3 := defaultCEnv "_PyTuple_FromPairSteal" [s_1.1, s_2.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_fn [a_msg_str, a_excs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_msg_str] h; let s_2 := defaultCEnv "_Py_NewRef" [a_excs] s_1.2; let s_3 := defaultCEnv "_PyTuple_FromPairSteal" [s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "PyObject_CallObject" [CVal.null, s_3.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_fn [a_msg_str, a_excs] h = s_4.1)))

theorem c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_thm : c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_spec := by unfold c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_spec c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_fn; c_wp_loop

/-- Mirror of `Python/pytime.c:484-518` (`_PyTime_ObjectToTime_t`). -/
def c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn : CFunc :=
  { name := "_PyTime_ObjectToTime_t"
    pyFile := "Python/pytime.c"
    lineStart := 484
    lineEnd := 518
    params := ["obj", "sec", "round"]
    body := (.ifElse (.call "PyIndex_Check" [(.var "obj")]) (.seq (.exprStmt (.call "_PyLong_AsTime_t" [(.var "obj")])) (.seq (.ifElse (.binop .and (.binop .eq (.unop .deref (.var "sec")) (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) (.seq (.callAssign "d" "PyFloat_AsDouble" [(.var "obj")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "d") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "__builtin_isnan" [(.var "d")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Invalid value NaN (not a number)")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "d" "pytime_round" [(.var "d"), (.var "round")]) (.seq (.exprStmt (.call "modf" [(.var "d"), (.unop .addr (.var "intpart"))])) (.seq (.ifElse (.unop .not (.binop .and (.binop .le (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)) (.var "intpart")) (.binop .lt (.var "intpart") (.unop .neg (.binop .sub (.unop .neg (.int 9223372036854775807)) (.int 1)))))) (.seq (.exprStmt (.call "pytime_time_t_overflow" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "intpart")) (.ret (.int 0)))))))))) }

def c_Python_pytime_c__PyTime_ObjectToTime_t_L484_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_sec : CVal) (a_round : CVal),
    (let s_1 := defaultCEnv "PyIndex_Check" [a_obj] h; let s_2 := defaultCEnv "_PyLong_AsTime_t" [a_obj] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq (evalUnOp .deref a_sec) (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn [a_obj, a_sec, a_round] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyIndex_Check" [a_obj] h; let s_2 := defaultCEnv "_PyLong_AsTime_t" [a_obj] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq (evalUnOp .deref a_sec) (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → (callCFuncRet c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn [a_obj, a_sec, a_round] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyIndex_Check" [a_obj] h; let s_2 := defaultCEnv "PyFloat_AsDouble" [a_obj] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn [a_obj, a_sec, a_round] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyIndex_Check" [a_obj] h; let s_2 := defaultCEnv "PyFloat_AsDouble" [a_obj] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "__builtin_isnan" [s_2.1] s_3.2; ((s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → (s_4.1).truthy = true → ((callCFuncHeap c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn [a_obj, a_sec, a_round] h).exc.isSome = true ∧ callCFuncRet c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn [a_obj, a_sec, a_round] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_pytime_c__PyTime_ObjectToTime_t_L484_thm : c_Python_pytime_c__PyTime_ObjectToTime_t_L484_spec := by unfold c_Python_pytime_c__PyTime_ObjectToTime_t_L484_spec c_Python_pytime_c__PyTime_ObjectToTime_t_L484_fn; c_wp_loop

/-- Mirror of `Python/pytime.c:564-584` (`pytime_fromtimespec`). -/
def c_Python_pytime_c_pytime_fromtimespec_L564_fn : CFunc :=
  { name := "pytime_fromtimespec"
    pyFile := "Python/pytime.c"
    lineStart := 564
    lineEnd := 584
    params := ["tp", "ts", "raise_exc"]
    body := (.seq (.assignLocal "t" (.field (.var "ts") "tv_sec")) (.seq (.callAssign "res1" "pytime_mul" [(.unop .addr (.var "t")), (.binop .mul (.int 1000) (.binop .mul (.int 1000) (.int 1000)))]) (.seq (.assignLocal "tv_nsec" (.field (.var "ts") "tv_nsec")) (.seq (.callAssign "res2" "pytime_add" [(.unop .addr (.var "t")), (.var "tv_nsec")]) (.seq (.exprStmt (.var "t")) (.seq (.ifElse (.binop .and (.var "raise_exc") (.binop .or (.binop .lt (.var "res1") (.int 0)) (.binop .lt (.var "res2") (.int 0)))) (.seq (.exprStmt (.call "pytime_overflow" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))) }

def c_Python_pytime_c_pytime_fromtimespec_L564_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (o_ts : Nat) (a_raise_exc : CVal),
    (let s_1 := defaultCEnv "pytime_mul" [(evalUnOp .addr (h.fields o_ts "tv_sec")), (evalBinOp .mul (CVal.int 1000) (evalBinOp .mul (CVal.int 1000) (CVal.int 1000)))] h; let s_2 := defaultCEnv "pytime_add" [(evalUnOp .addr (h.fields o_ts "tv_sec")), (s_1.2.fields o_ts "tv_nsec")] s_1.2; (((evalBinOp .and a_raise_exc (evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0))))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_fromtimespec_L564_fn [a_tp, (CVal.ptr o_ts), a_raise_exc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "pytime_mul" [(evalUnOp .addr (h.fields o_ts "tv_sec")), (evalBinOp .mul (CVal.int 1000) (evalBinOp .mul (CVal.int 1000) (CVal.int 1000)))] h; let s_2 := defaultCEnv "pytime_add" [(evalUnOp .addr (h.fields o_ts "tv_sec")), (s_1.2.fields o_ts "tv_nsec")] s_1.2; (((evalBinOp .and a_raise_exc (evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0))))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_fromtimespec_L564_fn [a_tp, (CVal.ptr o_ts), a_raise_exc] h = (CVal.int 0))))

theorem c_Python_pytime_c_pytime_fromtimespec_L564_thm : c_Python_pytime_c_pytime_fromtimespec_L564_spec := by unfold c_Python_pytime_c_pytime_fromtimespec_L564_spec c_Python_pytime_c_pytime_fromtimespec_L564_fn; c_wp_loop

/-- Mirror of `Python/pytime.c:596-614` (`pytime_fromtimeval`). -/
def c_Python_pytime_c_pytime_fromtimeval_L596_fn : CFunc :=
  { name := "pytime_fromtimeval"
    pyFile := "Python/pytime.c"
    lineStart := 596
    lineEnd := 614
    params := ["tp", "tv", "raise_exc"]
    body := (.seq (.assignLocal "t" (.field (.var "tv") "tv_sec")) (.seq (.callAssign "res1" "pytime_mul" [(.unop .addr (.var "t")), (.binop .mul (.int 1000) (.binop .mul (.int 1000) (.int 1000)))]) (.seq (.assignLocal "usec" (.binop .mul (.field (.var "tv") "tv_usec") (.int 1000))) (.seq (.callAssign "res2" "pytime_add" [(.unop .addr (.var "t")), (.var "usec")]) (.seq (.exprStmt (.var "t")) (.seq (.ifElse (.binop .and (.var "raise_exc") (.binop .or (.binop .lt (.var "res1") (.int 0)) (.binop .lt (.var "res2") (.int 0)))) (.seq (.exprStmt (.call "pytime_overflow" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))) }

def c_Python_pytime_c_pytime_fromtimeval_L596_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (o_tv : Nat) (a_raise_exc : CVal),
    (let s_1 := defaultCEnv "pytime_mul" [(evalUnOp .addr (h.fields o_tv "tv_sec")), (evalBinOp .mul (CVal.int 1000) (evalBinOp .mul (CVal.int 1000) (CVal.int 1000)))] h; let s_2 := defaultCEnv "pytime_add" [(evalUnOp .addr (h.fields o_tv "tv_sec")), (evalBinOp .mul (s_1.2.fields o_tv "tv_usec") (CVal.int 1000))] s_1.2; (((evalBinOp .and a_raise_exc (evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0))))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_fromtimeval_L596_fn [a_tp, (CVal.ptr o_tv), a_raise_exc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "pytime_mul" [(evalUnOp .addr (h.fields o_tv "tv_sec")), (evalBinOp .mul (CVal.int 1000) (evalBinOp .mul (CVal.int 1000) (CVal.int 1000)))] h; let s_2 := defaultCEnv "pytime_add" [(evalUnOp .addr (h.fields o_tv "tv_sec")), (evalBinOp .mul (s_1.2.fields o_tv "tv_usec") (CVal.int 1000))] s_1.2; (((evalBinOp .and a_raise_exc (evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0))))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_fromtimeval_L596_fn [a_tp, (CVal.ptr o_tv), a_raise_exc] h = (CVal.int 0))))

theorem c_Python_pytime_c_pytime_fromtimeval_L596_thm : c_Python_pytime_c_pytime_fromtimeval_L596_spec := by unfold c_Python_pytime_c_pytime_fromtimeval_L596_spec c_Python_pytime_c_pytime_fromtimeval_L596_fn; c_wp_loop

/-- Mirror of `Modules/_abc.c:124-143` (`abc_data_new`). -/
def c_Modules__abc_c_abc_data_new_L124_fn : CFunc :=
  { name := "abc_data_new"
    pyFile := "Modules/_abc.c"
    lineStart := 124
    lineEnd := 143
    params := ["type", "args", "kwds"]
    body := (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.assignLocal "state" (.int 0)) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "_PyType_GetModuleState" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "self") "_abc_registry" (.int 0)) (.seq (.assignField (.var "self") "_abc_cache" (.int 0)) (.seq (.assignField (.var "self") "_abc_negative_cache" (.int 0)) (.seq (.assignField (.var "self") "_abc_negative_cache_version" (.call "get_invalidation_counter" [(.var "state")])) (.ret (.var "self"))))))))))) }

def c_Modules__abc_c_abc_data_new_L124_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c_abc_data_new_L124_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "_PyType_GetModuleState" [a_type] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c_abc_data_new_L124_fn [a_type, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; let s_2 := defaultCEnv "_PyType_GetModuleState" [a_type] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__abc_c_abc_data_new_L124_fn [a_type, a_args, a_kwds] h = s_1.1)))

theorem c_Modules__abc_c_abc_data_new_L124_thm : c_Modules__abc_c_abc_data_new_L124_spec := by unfold c_Modules__abc_c_abc_data_new_L124_spec c_Modules__abc_c_abc_data_new_L124_fn; c_wp_loop

/-- Mirror of `Modules/_abc.c:165-178` (`_get_impl`). -/
def c_Modules__abc_c__get_impl_L165_fn : CFunc :=
  { name := "_get_impl"
    pyFile := "Modules/_abc.c"
    lineStart := 165
    lineEnd := 178
    params := ["module", "self"]
    body := (.seq (.callAssign "state" "get_abc_state" [(.var "module")]) (.seq (.callAssign "impl" "PyObject_GetAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:_abc_impl" []))]) (.seq (.ifElse (.binop .eq (.var "impl") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "impl"), (.field (.var "state") "_abc_data_type")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "_abc_impl is set to a wrong type")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "impl")])) (.ret (.int 0)))) .nop) (.ret (.var "impl")))))) }

def c_Modules__abc_c__get_impl_L165_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_self : CVal),
    (let s_1 := defaultCEnv "get_abc_state" [a_module] h; let s_2 := defaultCEnv "PyObject_GetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:_abc_impl" []))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__abc_c__get_impl_L165_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_abc_state" [a_module] h; let s_2 := defaultCEnv "PyObject_GetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:_abc_impl" []))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (fieldVal s_2.2 s_1.1 "_abc_data_type")] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Modules__abc_c__get_impl_L165_fn [a_module, a_self] h).exc.isSome = true ∧ callCFuncRet c_Modules__abc_c__get_impl_L165_fn [a_module, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_abc_state" [a_module] h; let s_2 := defaultCEnv "PyObject_GetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:_abc_impl" []))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (fieldVal s_2.2 s_1.1 "_abc_data_type")] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Modules__abc_c__get_impl_L165_fn [a_module, a_self] h = s_2.1)))

theorem c_Modules__abc_c__get_impl_L165_thm : c_Modules__abc_c__get_impl_L165_spec := by unfold c_Modules__abc_c__get_impl_L165_spec c_Modules__abc_c__get_impl_L165_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-call-c-PyVectorcall-Call-L264"
    pyFile := "Objects/call.c"
    pyFns := ["_PyVectorcall_Call"]
    statement := "_PyVectorcall_Call satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/call.c:264-290"
    status := .proven
    prop := ``c_Objects_call_c__PyVectorcall_Call_L264_spec
    thm := some ``c_Objects_call_c__PyVectorcall_Call_L264_thm },
  { id := "c-wp-Objects-call-c-PyVectorcall-Call-L294"
    pyFile := "Objects/call.c"
    pyFns := ["PyVectorcall_Call"]
    statement := "PyVectorcall_Call satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/call.c:294-319"
    status := .proven
    prop := ``c_Objects_call_c_PyVectorcall_Call_L294_spec
    thm := some ``c_Objects_call_c_PyVectorcall_Call_L294_thm },
  { id := "c-wp-Objects-call-c-PyEval-CallObjectWithKeywords-L425"
    pyFile := "Objects/call.c"
    pyFns := ["PyEval_CallObjectWithKeywords"]
    statement := "PyEval_CallObjectWithKeywords satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/call.c:425-456"
    status := .proven
    prop := ``c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_spec
    thm := some ``c_Objects_call_c_PyEval_CallObjectWithKeywords_L425_thm },
  { id := "c-wp-Objects-call-c-PyObject-Call-Prepend-L478"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_Call_Prepend"]
    statement := "_PyObject_Call_Prepend satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/call.c:478-511"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_Call_Prepend_L478_spec
    thm := some ``c_Objects_call_c__PyObject_Call_Prepend_L478_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallMethodObjArgs-L938"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_CallMethodObjArgs"]
    statement := "PyObject_CallMethodObjArgs satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/call.c:938-966"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_CallMethodObjArgs_L938_spec
    thm := some ``c_Objects_call_c_PyObject_CallMethodObjArgs_L938_thm },
  { id := "c-wp-Objects-call-c-PyStack-UnpackDict-Free-L1084"
    pyFile := "Objects/call.c"
    pyFns := ["_PyStack_UnpackDict_Free"]
    statement := "_PyStack_UnpackDict_Free satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Objects/call.c:1084-1093"
    status := .proven
    prop := ``c_Objects_call_c__PyStack_UnpackDict_Free_L1084_spec
    thm := some ``c_Objects_call_c__PyStack_UnpackDict_Free_L1084_thm },
  { id := "c-wp-Python-optimizer-analysis-c-globals-watcher-callback-L141"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["globals_watcher_callback"]
    statement := "globals_watcher_callback satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer_analysis.c:141-150"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_globals_watcher_callback_L141_spec
    thm := some ``c_Python_optimizer_analysis_c_globals_watcher_callback_L141_thm },
  { id := "c-wp-Python-optimizer-analysis-c-convert-global-to-const-L182"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["convert_global_to_const"]
    statement := "convert_global_to_const satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/optimizer_analysis.c:182-209"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_convert_global_to_const_L182_spec
    thm := some ``c_Python_optimizer_analysis_c_convert_global_to_const_L182_thm },
  { id := "c-wp-Python-optimizer-analysis-c-optimize-to-bool-L342"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["optimize_to_bool"]
    statement := "optimize_to_bool satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/optimizer_analysis.c:342-368"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_optimize_to_bool_L342_spec
    thm := some ``c_Python_optimizer_analysis_c_optimize_to_bool_L342_thm },
  { id := "c-wp-Python-optimizer-analysis-c-optimize-pop-top-L434"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["optimize_pop_top"]
    statement := "optimize_pop_top satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer_analysis.c:434-454"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c_optimize_pop_top_L434_spec
    thm := some ``c_Python_optimizer_analysis_c_optimize_pop_top_L434_thm },
  { id := "c-wp-Python-optimizer-analysis-c-Py-uop-analyze-and-optimize-L804"
    pyFile := "Python/optimizer_analysis.c"
    pyFns := ["_Py_uop_analyze_and_optimize"]
    statement := "_Py_uop_analyze_and_optimize satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/optimizer_analysis.c:804-829"
    status := .proven
    prop := ``c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_spec
    thm := some ``c_Python_optimizer_analysis_c__Py_uop_analyze_and_optimize_L804_thm },
  { id := "c-wp-Modules-getpath-c-getpath-abspath-L64"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_abspath"]
    statement := "getpath_abspath satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/getpath.c:64-85"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_abspath_L64_spec
    thm := some ``c_Modules_getpath_c_getpath_abspath_L64_thm },
  { id := "c-wp-Modules-getpath-c-getpath-basename-L89"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_basename"]
    statement := "getpath_basename satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/getpath.c:89-101"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_basename_L89_spec
    thm := some ``c_Modules_getpath_c_getpath_basename_L89_thm },
  { id := "c-wp-Modules-getpath-c-getpath-isabs-L121"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_isabs"]
    statement := "getpath_isabs satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/getpath.c:121-135"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_isabs_L121_spec
    thm := some ``c_Modules_getpath_c_getpath_isabs_L121_thm },
  { id := "c-wp-Modules-getpath-c-getpath-hassuffix-L139"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_hassuffix"]
    statement := "getpath_hassuffix satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/getpath.c:139-170"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_hassuffix_L139_spec
    thm := some ``c_Modules_getpath_c_getpath_hassuffix_L139_thm },
  { id := "c-wp-Objects-exceptions-c-KeyError-str-L3019"
    pyFile := "Objects/exceptions.c"
    pyFns := ["KeyError_str"]
    statement := "KeyError_str satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/exceptions.c:3019-3035"
    status := .proven
    prop := ``c_Objects_exceptions_c_KeyError_str_L3019_spec
    thm := some ``c_Objects_exceptions_c_KeyError_str_L3019_thm },
  { id := "c-wp-Objects-exceptions-c-PyBuiltins-AddExceptions-L4592"
    pyFile := "Objects/exceptions.c"
    pyFns := ["_PyBuiltins_AddExceptions"]
    statement := "_PyBuiltins_AddExceptions satisfies universal fuel bounded-unroll postconditions on 7 loop path(s)"
    source := "Objects/exceptions.c:4592-4626"
    status := .proven
    prop := ``c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_spec
    thm := some ``c_Objects_exceptions_c__PyBuiltins_AddExceptions_L4592_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-find-char-L49"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib_find_char"]
    statement := "stringlib_find_char satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/stringlib/fastsearch.h:49-104"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib_find_char_L49_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-rfind-char-L115"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib_rfind_char"]
    statement := "stringlib_rfind_char satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/stringlib/fastsearch.h:115-177"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib_rfind_char_L115_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-lex-search-L196"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib__lex_search"]
    statement := "stringlib__lex_search satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Objects/stringlib/fastsearch.h:196-246"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib__lex_search_L196_thm },
  { id := "c-wp-Objects-stringlib-fastsearch-h-stringlib-factorize-L248"
    pyFile := "Objects/stringlib/fastsearch.h"
    pyFns := ["stringlib__factorize"]
    statement := "stringlib__factorize satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/stringlib/fastsearch.h:248-305"
    status := .proven
    prop := ``c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_spec
    thm := some ``c_Objects_stringlib_fastsearch_h_stringlib__factorize_L248_thm },
  { id := "c-wp-Python-pytime-c-PyTime-GCD-L62"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_GCD"]
    statement := "_PyTime_GCD satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/pytime.c:62-74"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_GCD_L62_spec
    thm := some ``c_Python_pytime_c__PyTime_GCD_L62_thm },
  { id := "c-wp-Python-pytime-c-pytime-double-to-denominator-L405"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_double_to_denominator"]
    statement := "pytime_double_to_denominator satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pytime.c:405-449"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_double_to_denominator_L405_spec
    thm := some ``c_Python_pytime_c_pytime_double_to_denominator_L405_thm },
  { id := "c-wp-Modules-getpath-c-getpath-isdir-L174"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_isdir"]
    statement := "getpath_isdir satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/getpath.c:174-195"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_isdir_L174_spec
    thm := some ``c_Modules_getpath_c_getpath_isdir_L174_thm },
  { id := "c-wp-Modules-getpath-c-getpath-isfile-L199"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_isfile"]
    statement := "getpath_isfile satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/getpath.c:199-220"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_isfile_L199_spec
    thm := some ``c_Modules_getpath_c_getpath_isfile_L199_thm },
  { id := "c-wp-Modules-getpath-c-getpath-isxfile-L224"
    pyFile := "Modules/getpath.c"
    pyFns := ["getpath_isxfile"]
    statement := "getpath_isxfile satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/getpath.c:224-252"
    status := .proven
    prop := ``c_Modules_getpath_c_getpath_isxfile_L224_spec
    thm := some ``c_Modules_getpath_c_getpath_isxfile_L224_thm },
  { id := "c-wp-Objects-exceptions-c-BaseException-str-L163"
    pyFile := "Objects/exceptions.c"
    pyFns := ["BaseException_str"]
    statement := "BaseException_str satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/exceptions.c:163-182"
    status := .proven
    prop := ``c_Objects_exceptions_c_BaseException_str_L163_spec
    thm := some ``c_Objects_exceptions_c_BaseException_str_L163_thm },
  { id := "c-wp-Objects-exceptions-c-BaseException-repr-L185"
    pyFile := "Objects/exceptions.c"
    pyFns := ["BaseException_repr"]
    statement := "BaseException_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/exceptions.c:185-202"
    status := .proven
    prop := ``c_Objects_exceptions_c_BaseException_repr_L185_spec
    thm := some ``c_Objects_exceptions_c_BaseException_repr_L185_thm },
  { id := "c-wp-Objects-exceptions-c-PyException-SetArgs-L586"
    pyFile := "Objects/exceptions.c"
    pyFns := ["PyException_SetArgs"]
    statement := "PyException_SetArgs satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/exceptions.c:586-592"
    status := .proven
    prop := ``c_Objects_exceptions_c_PyException_SetArgs_L586_spec
    thm := some ``c_Objects_exceptions_c_PyException_SetArgs_L586_thm },
  { id := "c-wp-Objects-exceptions-c-PyExc-CreateExceptionGroup-L1010"
    pyFile := "Objects/exceptions.c"
    pyFns := ["_PyExc_CreateExceptionGroup"]
    statement := "_PyExc_CreateExceptionGroup satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/exceptions.c:1010-1023"
    status := .proven
    prop := ``c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_spec
    thm := some ``c_Objects_exceptions_c__PyExc_CreateExceptionGroup_L1010_thm },
  { id := "c-wp-Python-pytime-c-PyTime-ObjectToTime-t-L484"
    pyFile := "Python/pytime.c"
    pyFns := ["_PyTime_ObjectToTime_t"]
    statement := "_PyTime_ObjectToTime_t satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pytime.c:484-518"
    status := .proven
    prop := ``c_Python_pytime_c__PyTime_ObjectToTime_t_L484_spec
    thm := some ``c_Python_pytime_c__PyTime_ObjectToTime_t_L484_thm },
  { id := "c-wp-Python-pytime-c-pytime-fromtimespec-L564"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_fromtimespec"]
    statement := "pytime_fromtimespec satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:564-584"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_fromtimespec_L564_spec
    thm := some ``c_Python_pytime_c_pytime_fromtimespec_L564_thm },
  { id := "c-wp-Python-pytime-c-pytime-fromtimeval-L596"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_fromtimeval"]
    statement := "pytime_fromtimeval satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pytime.c:596-614"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_fromtimeval_L596_spec
    thm := some ``c_Python_pytime_c_pytime_fromtimeval_L596_thm },
  { id := "c-wp-Modules-abc-c-abc-data-new-L124"
    pyFile := "Modules/_abc.c"
    pyFns := ["abc_data_new"]
    statement := "abc_data_new satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_abc.c:124-143"
    status := .proven
    prop := ``c_Modules__abc_c_abc_data_new_L124_spec
    thm := some ``c_Modules__abc_c_abc_data_new_L124_thm },
  { id := "c-wp-Modules-abc-c-get-impl-L165"
    pyFile := "Modules/_abc.c"
    pyFns := ["_get_impl"]
    statement := "_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_abc.c:165-178"
    status := .proven
    prop := ``c_Modules__abc_c__get_impl_L165_spec
    thm := some ``c_Modules__abc_c__get_impl_L165_thm }
]

end PyLean.CWP.CWave27d
