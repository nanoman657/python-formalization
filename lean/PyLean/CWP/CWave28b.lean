import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave28b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_datetimemodule.c:1863-1874` (`make_freplacement`). -/
def c_Modules__datetimemodule_c_make_freplacement_L1863_fn : CFunc :=
  { name := "make_freplacement"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 1863
    lineEnd := 1874
    params := ["object"]
    body := (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "object"), (.unop .addr (.var "PyDateTime_TimeType"))]) (.exprStmt (.call "sprintf" [(.var "freplacement"), (.str "%06d"), (.binop .bor (.binop .bor (.binop .shl (.index (.field (.var "object") "data") (.int 3)) (.int 16)) (.binop .shl (.index (.field (.var "object") "data") (.int 4)) (.int 8))) (.index (.field (.var "object") "data") (.int 5)))])) (.ifElse (.call "PyObject_TypeCheck" [(.var "object"), (.unop .addr (.var "PyDateTime_DateTimeType"))]) (.exprStmt (.call "sprintf" [(.var "freplacement"), (.str "%06d"), (.binop .bor (.binop .bor (.binop .shl (.index (.field (.var "object") "data") (.int 7)) (.int 16)) (.binop .shl (.index (.field (.var "object") "data") (.int 8)) (.int 8))) (.index (.field (.var "object") "data") (.int 9)))])) (.exprStmt (.call "sprintf" [(.var "freplacement"), (.str "%06d"), (.int 0)])))) (.ret (.call "PyUnicode_FromString" [(.var "freplacement")]))) }

def c_Modules__datetimemodule_c_make_freplacement_L1863_spec : Prop :=
  ∀ (h : CHeap) (o_object : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_object), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "sprintf" [CVal.null, (CVal.str "%06d"), (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (indexVal s_1.2 (s_1.2.fields o_object "data") (CVal.int 3)) (CVal.int 16)) (evalBinOp .shl (indexVal s_1.2 (s_1.2.fields o_object "data") (CVal.int 4)) (CVal.int 8))) (indexVal s_1.2 (s_1.2.fields o_object "data") (CVal.int 5)))] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [CVal.null] s_2.2; ((s_1.1).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_make_freplacement_L1863_fn [(CVal.ptr o_object)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_object), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_object), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "sprintf" [CVal.null, (CVal.str "%06d"), (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (indexVal s_2.2 (s_2.2.fields o_object "data") (CVal.int 7)) (CVal.int 16)) (evalBinOp .shl (indexVal s_2.2 (s_2.2.fields o_object "data") (CVal.int 8)) (CVal.int 8))) (indexVal s_2.2 (s_2.2.fields o_object "data") (CVal.int 9)))] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [CVal.null] s_3.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_make_freplacement_L1863_fn [(CVal.ptr o_object)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_object), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_object), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "sprintf" [CVal.null, (CVal.str "%06d"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromString" [CVal.null] s_3.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules__datetimemodule_c_make_freplacement_L1863_fn [(CVal.ptr o_object)] h = s_4.1)))

theorem c_Modules__datetimemodule_c_make_freplacement_L1863_thm : c_Modules__datetimemodule_c_make_freplacement_L1863_spec := by unfold c_Modules__datetimemodule_c_make_freplacement_L1863_spec c_Modules__datetimemodule_c_make_freplacement_L1863_fn; c_wp_loop

/-- Mirror of `Objects/genobject.c:1319-1336` (`cr_getstate`). -/
def c_Objects_genobject_c_cr_getstate_L1319_fn : CFunc :=
  { name := "cr_getstate"
    pyFile := "Objects/genobject.c"
    lineStart := 1319
    lineEnd := 1336
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "gen" (.var "self")) (.seq (.assignLocal "frame_state" (.field (.var "gen") "gi_frame_state")) (.seq (.assignLocal "state_strings" (.opaque "init_list" [(.unop .addr (.opaque "_Py_ID:CORO_CREATED" [])), (.unop .addr (.opaque "_Py_ID:CORO_SUSPENDED" [])), (.unop .addr (.opaque "_Py_ID:CORO_SUSPENDED" [])), (.unop .addr (.opaque "_Py_ID:CORO_SUSPENDED" []))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.index (.var "state_strings") (.var "frame_state"))))))) }

def c_Objects_genobject_c_cr_getstate_L1319_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_cr_getstate_L1319_fn [(CVal.ptr o_self), a__unused_ignored] h = (indexVal h (CVal.opaque "init_list" [(evalUnOp .addr (CVal.opaque "_Py_ID:CORO_CREATED" [])), (evalUnOp .addr (CVal.opaque "_Py_ID:CORO_SUSPENDED" [])), (evalUnOp .addr (CVal.opaque "_Py_ID:CORO_SUSPENDED" [])), (evalUnOp .addr (CVal.opaque "_Py_ID:CORO_SUSPENDED" []))]) (h.fields o_self "gi_frame_state"))

theorem c_Objects_genobject_c_cr_getstate_L1319_thm : c_Objects_genobject_c_cr_getstate_L1319_spec := by unfold c_Objects_genobject_c_cr_getstate_L1319_spec c_Objects_genobject_c_cr_getstate_L1319_fn; c_wp_loop

/-- Mirror of `Objects/genobject.c:1573-1595` (`PyCoro_New`). -/
def c_Objects_genobject_c_PyCoro_New_L1573_fn : CFunc :=
  { name := "PyCoro_New"
    pyFile := "Objects/genobject.c"
    lineStart := 1573
    lineEnd := 1595
    params := ["f", "name", "qualname"]
    body := (.seq (.callAssign "coro" "gen_new_with_qualname" [(.unop .addr (.var "PyCoro_Type")), (.var "f"), (.var "name"), (.var "qualname")]) (.seq (.ifElse (.unop .not (.var "coro")) (.ret (.int 0)) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "origin_depth" (.field (.var "tstate") "coroutine_origin_tracking_depth")) (.seq (.ifElse (.binop .eq (.var "origin_depth") (.int 0)) (.assignField (.var "coro") "cr_origin_or_finalizer" (.int 0)) (.seq (.callAssign "cr_origin" "_PyCoro_ComputeOrigin" [(.var "origin_depth"), (.call "_PyEval_GetFrame" [])]) (.seq (.assignField (.var "coro") "cr_origin_or_finalizer" (.var "cr_origin")) (.ifElse (.unop .not (.var "cr_origin")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "coro")])) (.ret (.int 0))) .nop)))) (.ret (.var "coro"))))))) }

def c_Objects_genobject_c_PyCoro_New_L1573_spec : Prop :=
  ∀ (h : CHeap) (a_f : CVal) (a_name : CVal) (a_qualname : CVal),
    (let s_1 := defaultCEnv "gen_new_with_qualname" [(evalUnOp .addr CVal.null), a_f, a_name, a_qualname] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Objects_genobject_c_PyCoro_New_L1573_fn [a_f, a_name, a_qualname] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "gen_new_with_qualname" [(evalUnOp .addr CVal.null), a_f, a_name, a_qualname] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "coroutine_origin_tracking_depth") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c_PyCoro_New_L1573_fn [a_f, a_name, a_qualname] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "gen_new_with_qualname" [(evalUnOp .addr CVal.null), a_f, a_name, a_qualname] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyEval_GetFrame" [] s_2.2; let s_4 := defaultCEnv "_PyCoro_ComputeOrigin" [(fieldVal s_2.2 s_2.1 "coroutine_origin_tracking_depth"), s_3.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "coroutine_origin_tracking_depth") (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Objects_genobject_c_PyCoro_New_L1573_fn [a_f, a_name, a_qualname] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "gen_new_with_qualname" [(evalUnOp .addr CVal.null), a_f, a_name, a_qualname] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyEval_GetFrame" [] s_2.2; let s_4 := defaultCEnv "_PyCoro_ComputeOrigin" [(fieldVal s_2.2 s_2.1 "coroutine_origin_tracking_depth"), s_3.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "coroutine_origin_tracking_depth") (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Objects_genobject_c_PyCoro_New_L1573_fn [a_f, a_name, a_qualname] h = s_1.1)))

theorem c_Objects_genobject_c_PyCoro_New_L1573_thm : c_Objects_genobject_c_PyCoro_New_L1573_spec := by unfold c_Objects_genobject_c_PyCoro_New_L1573_spec c_Objects_genobject_c_PyCoro_New_L1573_fn; c_wp_loop

/-- Mirror of `Objects/genobject.c:1768-1785` (`ag_getstate`). -/
def c_Objects_genobject_c_ag_getstate_L1768_fn : CFunc :=
  { name := "ag_getstate"
    pyFile := "Objects/genobject.c"
    lineStart := 1768
    lineEnd := 1785
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "gen" (.var "self")) (.seq (.assignLocal "frame_state" (.field (.var "gen") "gi_frame_state")) (.seq (.assignLocal "state_strings" (.opaque "init_list" [(.unop .addr (.opaque "_Py_ID:AGEN_CREATED" [])), (.unop .addr (.opaque "_Py_ID:AGEN_SUSPENDED" [])), (.unop .addr (.opaque "_Py_ID:AGEN_SUSPENDED" [])), (.unop .addr (.opaque "_Py_ID:AGEN_SUSPENDED" []))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.index (.var "state_strings") (.var "frame_state"))))))) }

def c_Objects_genobject_c_ag_getstate_L1768_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_ag_getstate_L1768_fn [(CVal.ptr o_self), a__unused_ignored] h = (indexVal h (CVal.opaque "init_list" [(evalUnOp .addr (CVal.opaque "_Py_ID:AGEN_CREATED" [])), (evalUnOp .addr (CVal.opaque "_Py_ID:AGEN_SUSPENDED" [])), (evalUnOp .addr (CVal.opaque "_Py_ID:AGEN_SUSPENDED" [])), (evalUnOp .addr (CVal.opaque "_Py_ID:AGEN_SUSPENDED" []))]) (h.fields o_self "gi_frame_state"))

theorem c_Objects_genobject_c_ag_getstate_L1768_thm : c_Objects_genobject_c_ag_getstate_L1768_spec := by unfold c_Objects_genobject_c_ag_getstate_L1768_spec c_Objects_genobject_c_ag_getstate_L1768_fn; c_wp_loop

/-- Mirror of `Objects/methodobject.c:303-315` (`meth_repr`). -/
def c_Objects_methodobject_c_meth_repr_L303_fn : CFunc :=
  { name := "meth_repr"
    pyFile := "Objects/methodobject.c"
    lineStart := 303
    lineEnd := 315
    params := ["self"]
    body := (.seq (.assignLocal "m" (.var "self")) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "m") "m_self") (.int 0)) (.call "PyObject_TypeCheck" [(.field (.var "m") "m_self"), (.unop .addr (.var "PyModule_Type"))])) (.ret (.call "PyUnicode_FromFormat" [(.str "<built-in function %s>"), (.field (.field (.var "m") "m_ml") "ml_name")])) .nop) (.ret (.call "PyUnicode_FromFormat" [(.str "<built-in method %s of %s object at %p>"), (.field (.field (.var "m") "m_ml") "ml_name"), (.field (.call "_Py_TYPE_impl" [(.field (.var "m") "m_self")]) "tp_name"), (.field (.var "m") "m_self")])))) }

def c_Objects_methodobject_c_meth_repr_L303_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(h.fields o_self "m_self"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<built-in function %s>"), (fieldVal s_1.2 (s_1.2.fields o_self "m_ml") "ml_name")] s_1.2; (((evalBinOp .or (evalBinOp .eq (h.fields o_self "m_self") (CVal.int 0)) s_1.1)).truthy = true → (callCFuncRet c_Objects_methodobject_c_meth_repr_L303_fn [(CVal.ptr o_self)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(h.fields o_self "m_self"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [(s_1.2.fields o_self "m_self")] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<built-in method %s of %s object at %p>"), (fieldVal s_1.2 (s_1.2.fields o_self "m_ml") "ml_name"), (fieldVal s_2.2 s_2.1 "tp_name"), (s_2.2.fields o_self "m_self")] s_2.2; (((evalBinOp .or (evalBinOp .eq (h.fields o_self "m_self") (CVal.int 0)) s_1.1)).truthy = false → (callCFuncRet c_Objects_methodobject_c_meth_repr_L303_fn [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Objects_methodobject_c_meth_repr_L303_thm : c_Objects_methodobject_c_meth_repr_L303_spec := by unfold c_Objects_methodobject_c_meth_repr_L303_spec c_Objects_methodobject_c_meth_repr_L303_fn; c_wp_loop

/-- Mirror of `Objects/methodobject.c:436-452` (`cfunction_vectorcall_FASTCALL`). -/
def c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_fn : CFunc :=
  { name := "cfunction_vectorcall_FASTCALL"
    pyFile := "Objects/methodobject.c"
    lineStart := 436
    lineEnd := 452
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.call "cfunction_check_kwargs" [(.var "tstate"), (.var "func"), (.var "kwnames")]) (.ret (.int 0)) .nop) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.callAssign "meth" "cfunction_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.call "PyCFunction_GET_SELF" [(.var "func")]), (.var "args"), (.var "nargs")]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result"))))))))) }

def c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_args : CVal) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_fn [a_func, a_args, a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "cfunction_enter_call" [s_1.1, a_func] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_fn [a_func, a_args, a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "cfunction_enter_call" [s_1.1, a_func] s_3.2; let s_5 := defaultCEnv "PyCFunction_GET_SELF" [a_func] s_4.2; let s_6 := defaultCEnv "meth" [s_5.1, a_args, s_3.1] s_5.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_fn [a_func, a_args, a_nargsf, a_kwnames] h = s_6.1)))

theorem c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_thm : c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_spec := by unfold c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_spec c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_fn; c_wp_loop

/-- Mirror of `Objects/methodobject.c:487-512` (`cfunction_vectorcall_NOARGS`). -/
def c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_fn : CFunc :=
  { name := "cfunction_vectorcall_NOARGS"
    pyFile := "Objects/methodobject.c"
    lineStart := 487
    lineEnd := 512
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.call "cfunction_check_kwargs" [(.var "tstate"), (.var "func"), (.var "kwnames")]) (.ret (.int 0)) .nop) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.binop .ne (.var "nargs") (.int 0)) (.seq (.callAssign "funcstr" "_PyObject_FunctionStr" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "funcstr") (.int 0)) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "%U takes no arguments (%zd given)"), (.var "funcstr"), (.var "nargs")])) (.exprStmt (.call "Py_DECREF" [(.var "funcstr")]))) .nop) (.ret (.int 0)))) .nop) (.seq (.callAssign "meth" "cfunction_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.call "PyCFunction_GET_SELF" [(.var "func")]), (.int 0)]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result")))))))))) }

def c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_args : CVal) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_fn [a_func, a_args, a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_fn [a_func, a_args, a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_fn [a_func, a_args, a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "cfunction_enter_call" [s_1.1, a_func] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_fn [a_func, a_args, a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "cfunction_enter_call" [s_1.1, a_func] s_3.2; let s_5 := defaultCEnv "PyCFunction_GET_SELF" [a_func] s_4.2; let s_6 := defaultCEnv "meth" [s_5.1, (CVal.int 0)] s_5.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_fn [a_func, a_args, a_nargsf, a_kwnames] h = s_6.1)))

theorem c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_thm : c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_spec := by unfold c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_spec c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_fn; c_wp_loop

/-- Mirror of `Objects/methodobject.c:515-540` (`cfunction_vectorcall_O`). -/
def c_Objects_methodobject_c_cfunction_vectorcall_O_L515_fn : CFunc :=
  { name := "cfunction_vectorcall_O"
    pyFile := "Objects/methodobject.c"
    lineStart := 515
    lineEnd := 540
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.call "cfunction_check_kwargs" [(.var "tstate"), (.var "func"), (.var "kwnames")]) (.ret (.int 0)) .nop) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.binop .ne (.var "nargs") (.int 1)) (.seq (.callAssign "funcstr" "_PyObject_FunctionStr" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "funcstr") (.int 0)) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "%U takes exactly one argument (%zd given)"), (.var "funcstr"), (.var "nargs")])) (.exprStmt (.call "Py_DECREF" [(.var "funcstr")]))) .nop) (.ret (.int 0)))) .nop) (.seq (.callAssign "meth" "cfunction_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.call "PyCFunction_GET_SELF" [(.var "func")]), (.index (.var "args") (.int 0))]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result")))))))))) }

def c_Objects_methodobject_c_cfunction_vectorcall_O_L515_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_O_L515_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 1))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_O_L515_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 1))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_O_L515_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "cfunction_enter_call" [s_1.1, a_func] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_O_L515_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "cfunction_check_kwargs" [s_1.1, a_func, a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_2.2; let s_4 := defaultCEnv "cfunction_enter_call" [s_1.1, a_func] s_3.2; let s_5 := defaultCEnv "PyCFunction_GET_SELF" [a_func] s_4.2; let s_6 := defaultCEnv "meth" [s_5.1, (s_5.2.arr o_args 0)] s_5.2; ((s_2.1).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_vectorcall_O_L515_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_6.1)))

theorem c_Objects_methodobject_c_cfunction_vectorcall_O_L515_thm : c_Objects_methodobject_c_cfunction_vectorcall_O_L515_spec := by unfold c_Objects_methodobject_c_cfunction_vectorcall_O_L515_spec c_Objects_methodobject_c_cfunction_vectorcall_O_L515_fn; c_wp_loop

/-- Mirror of `Objects/classobject.c:65-84` (`PyMethod_New`). -/
def c_Objects_classobject_c_PyMethod_New_L65_fn : CFunc :=
  { name := "PyMethod_New"
    pyFile := "Objects/classobject.c"
    lineStart := 65
    lineEnd := 84
    params := ["func", "self"]
    body := (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/classobject.c"), (.int 68)])) (.ret (.int 0))) .nop) (.seq (.callAssign "im" "_PyFreeList_Pop" [(.unop .addr (.field (.call "_Py_freelists_GET" []) "pymethodobjects"))]) (.seq (.ifElse (.binop .eq (.var "im") (.int 0)) (.seq (.callAssign "im" "_PyObject_GC_New" [(.unop .addr (.var "PyMethod_Type"))]) (.ifElse (.binop .eq (.var "im") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.assignField (.var "im") "im_weakreflist" (.int 0)) (.seq (.assignField (.var "im") "im_func" (.call "_Py_NewRef" [(.var "func")])) (.seq (.assignField (.var "im") "im_self" (.call "_Py_NewRef" [(.var "self")])) (.seq (.assignField (.var "im") "vectorcall" (.var "method_vectorcall")) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/classobject.c"), (.int 82), (.var "im")])) (.ret (.var "im")))))))))) }

def c_Objects_classobject_c_PyMethod_New_L65_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_self : CVal),
    (((evalBinOp .eq a_self (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_PyMethod_New_L65_fn [a_func, a_self] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_Py_freelists_GET" [] h; let s_2 := defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal s_1.2 s_1.1 "pymethodobjects"))] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq a_self (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_PyMethod_New_L65_fn [a_func, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_freelists_GET" [] h; let s_2 := defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal s_1.2 s_1.1 "pymethodobjects"))] s_1.2; let s_3 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq a_self (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_classobject_c_PyMethod_New_L65_fn [a_func, a_self] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_freelists_GET" [] h; let s_2 := defaultCEnv "_PyFreeList_Pop" [(evalUnOp .addr (fieldVal s_1.2 s_1.1 "pymethodobjects"))] s_1.2; (((evalBinOp .eq a_self (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_classobject_c_PyMethod_New_L65_fn [a_func, a_self] h = s_2.1)))

theorem c_Objects_classobject_c_PyMethod_New_L65_thm : c_Objects_classobject_c_PyMethod_New_L65_spec := by unfold c_Objects_classobject_c_PyMethod_New_L65_spec c_Objects_classobject_c_PyMethod_New_L65_fn; c_wp_loop

/-- Mirror of `Objects/classobject.c:253-278` (`method_repr`). -/
def c_Objects_classobject_c_method_repr_L253_fn : CFunc :=
  { name := "method_repr"
    pyFile := "Objects/classobject.c"
    lineStart := 253
    lineEnd := 278
    params := ["op"]
    body := (.seq (.assignLocal "a" (.var "op")) (.seq (.assignLocal "self" (.field (.var "a") "im_self")) (.seq (.assignLocal "func" (.field (.var "a") "im_func")) (.seq (.assignLocal "defname" (.str "?")) (.seq (.ifElse (.binop .or (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "func"), (.unop .addr (.opaque "_Py_ID:__qualname__" [])), (.unop .addr (.var "funcname"))]) (.int 0)) (.binop .and (.binop .eq (.var "funcname") (.int 0)) (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "func"), (.unop .addr (.opaque "_Py_ID:__name__" [])), (.unop .addr (.var "funcname"))]) (.int 0)))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "funcname") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "funcname")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "funcname"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.seq (.callAssign "result" "PyUnicode_FromFormat" [(.str "<bound method %V of %R>"), (.var "funcname"), (.var "defname"), (.var "self")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "funcname")])) (.ret (.var "result")))))))))) }

def c_Objects_classobject_c_method_repr_L253_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [(h.fields o_op "im_func"), (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(h.fields o_op "im_func"), (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .and (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0))))).truthy = true → (callCFuncRet c_Objects_classobject_c_method_repr_L253_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [(h.fields o_op "im_func"), (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(h.fields o_op "im_func"), (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr CVal.null))] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<bound method %V of %R>"), CVal.null, (CVal.str "?"), (h.fields o_op "im_self")] s_5.2; (((evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .and (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0))))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) (evalUnOp .not s_4.1))).truthy = true → (callCFuncRet c_Objects_classobject_c_method_repr_L253_fn [(CVal.ptr o_op)] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyObject_GetOptionalAttr" [(h.fields o_op "im_func"), (evalUnOp .addr (CVal.opaque "_Py_ID:__qualname__" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(h.fields o_op "im_func"), (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<bound method %V of %R>"), CVal.null, (CVal.str "?"), (h.fields o_op "im_self")] s_4.2; (((evalBinOp .or (evalBinOp .lt s_1.1 (CVal.int 0)) (evalBinOp .and (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .lt s_2.1 (CVal.int 0))))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) (evalUnOp .not s_4.1))).truthy = false → (callCFuncRet c_Objects_classobject_c_method_repr_L253_fn [(CVal.ptr o_op)] h = s_5.1)))

theorem c_Objects_classobject_c_method_repr_L253_thm : c_Objects_classobject_c_method_repr_L253_spec := by unfold c_Objects_classobject_c_method_repr_L253_spec c_Objects_classobject_c_method_repr_L253_fn; c_wp_loop

/-- Mirror of `Objects/classobject.c:444-466` (`instancemethod_richcompare`). -/
def c_Objects_classobject_c_instancemethod_richcompare_L444_fn : CFunc :=
  { name := "instancemethod_richcompare"
    pyFile := "Objects/classobject.c"
    lineStart := 444
    lineEnd := 466
    params := ["self", "other", "op"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .and (.binop .ne (.var "op") (.int 2)) (.binop .ne (.var "op") (.int 3))) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "PyInstanceMethod_Type"))]))) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "PyInstanceMethod_Type"))]))) (.ret (.unop .addr (.var "_Py_NotImplementedStruct"))) .nop) (.seq (.assignLocal "a" (.var "self")) (.seq (.assignLocal "b" (.var "other")) (.seq (.callAssign "eq" "PyObject_RichCompareBool" [(.field (.var "a") "func"), (.field (.var "b") "func"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "eq") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "op") (.int 2)) (.assignLocal "res" (.ite (.var "eq") (.unop .addr (.bool true)) (.unop .addr (.bool false)))) (.assignLocal "res" (.ite (.var "eq") (.unop .addr (.bool false)) (.unop .addr (.bool true))))) (.ret (.call "_Py_NewRef" [(.var "res")])))))))) }

def c_Objects_classobject_c_instancemethod_richcompare_L444_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_other : Nat) (a_op : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_other), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))) (evalUnOp .not s_1.1)) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Objects_classobject_c_instancemethod_richcompare_L444_fn [(CVal.ptr o_self), (CVal.ptr o_other), a_op] h = (evalUnOp .addr CVal.null)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_other), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_RichCompareBool" [(s_2.2.fields o_self "func"), (s_2.2.fields o_other "func"), (CVal.int 2)] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))) (evalUnOp .not s_1.1)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_instancemethod_richcompare_L444_fn [(CVal.ptr o_self), (CVal.ptr o_other), a_op] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_other), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_RichCompareBool" [(s_2.2.fields o_self "func"), (s_2.2.fields o_other "func"), (CVal.int 2)] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [(if (s_3.1).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).1] (if (s_3.1).truthy then ((evalUnOp .addr (CVal.bool true)), s_3.2) else ((evalUnOp .addr (CVal.bool false)), s_3.2)).2; (((evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))) (evalUnOp .not s_1.1)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_op (CVal.int 2))).truthy = true → (callCFuncRet c_Objects_classobject_c_instancemethod_richcompare_L444_fn [(CVal.ptr o_self), (CVal.ptr o_other), a_op] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_other), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_RichCompareBool" [(s_2.2.fields o_self "func"), (s_2.2.fields o_other "func"), (CVal.int 2)] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [(if (s_3.1).truthy then ((evalUnOp .addr (CVal.bool false)), s_3.2) else ((evalUnOp .addr (CVal.bool true)), s_3.2)).1] (if (s_3.1).truthy then ((evalUnOp .addr (CVal.bool false)), s_3.2) else ((evalUnOp .addr (CVal.bool true)), s_3.2)).2; (((evalBinOp .or (evalBinOp .or (evalBinOp .and (evalBinOp .ne a_op (CVal.int 2)) (evalBinOp .ne a_op (CVal.int 3))) (evalUnOp .not s_1.1)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_op (CVal.int 2))).truthy = false → (callCFuncRet c_Objects_classobject_c_instancemethod_richcompare_L444_fn [(CVal.ptr o_self), (CVal.ptr o_other), a_op] h = s_4.1)))

theorem c_Objects_classobject_c_instancemethod_richcompare_L444_thm : c_Objects_classobject_c_instancemethod_richcompare_L444_spec := by unfold c_Objects_classobject_c_instancemethod_richcompare_L444_spec c_Objects_classobject_c_instancemethod_richcompare_L444_fn; c_wp_loop

/-- Mirror of `Objects/classobject.c:469-492` (`instancemethod_repr`). -/
def c_Objects_classobject_c_instancemethod_repr_L469_fn : CFunc :=
  { name := "instancemethod_repr"
    pyFile := "Objects/classobject.c"
    lineStart := 469
    lineEnd := 492
    params := ["self"]
    body := (.seq (.callAssign "func" "PyInstanceMethod_Function" [(.var "self")]) (.seq (.assignLocal "defname" (.str "?")) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/classobject.c"), (.int 476)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "func"), (.unop .addr (.opaque "_Py_ID:__name__" [])), (.unop .addr (.var "funcname"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "funcname") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "funcname")]), (.binop .shl (.int 1) (.int 28))]))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "funcname"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.seq (.callAssign "result" "PyUnicode_FromFormat" [(.str "<instancemethod %V at %p>"), (.var "funcname"), (.var "defname"), (.var "self")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "funcname")])) (.ret (.var "result"))))))))) }

def c_Objects_classobject_c_instancemethod_repr_L469_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "PyInstanceMethod_Function" [a_self] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_instancemethod_repr_L469_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyInstanceMethod_Function" [a_self] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_instancemethod_repr_L469_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyInstanceMethod_Function" [a_self] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr CVal.null))] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<instancemethod %V at %p>"), CVal.null, (CVal.str "?"), a_self] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) (evalUnOp .not s_4.1))).truthy = true → (callCFuncRet c_Objects_classobject_c_instancemethod_repr_L469_fn [a_self] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "PyInstanceMethod_Function" [a_self] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<instancemethod %V at %p>"), CVal.null, (CVal.str "?"), a_self] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) (evalUnOp .not s_4.1))).truthy = false → (callCFuncRet c_Objects_classobject_c_instancemethod_repr_L469_fn [a_self] h = s_5.1)))

theorem c_Objects_classobject_c_instancemethod_repr_L469_thm : c_Objects_classobject_c_instancemethod_repr_L469_spec := by unfold c_Objects_classobject_c_instancemethod_repr_L469_spec c_Objects_classobject_c_instancemethod_repr_L469_fn; c_wp_loop

/-- Mirror of `Objects/genobject.c:934-951` (`gen_getstate`). -/
def c_Objects_genobject_c_gen_getstate_L934_fn : CFunc :=
  { name := "gen_getstate"
    pyFile := "Objects/genobject.c"
    lineStart := 934
    lineEnd := 951
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "gen" (.var "self")) (.seq (.assignLocal "frame_state" (.field (.var "gen") "gi_frame_state")) (.seq (.assignLocal "state_strings" (.opaque "init_list" [(.unop .addr (.opaque "_Py_ID:GEN_CREATED" [])), (.unop .addr (.opaque "_Py_ID:GEN_SUSPENDED" [])), (.unop .addr (.opaque "_Py_ID:GEN_SUSPENDED" [])), (.unop .addr (.opaque "_Py_ID:GEN_SUSPENDED" []))])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.index (.var "state_strings") (.var "frame_state"))))))) }

def c_Objects_genobject_c_gen_getstate_L934_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_genobject_c_gen_getstate_L934_fn [(CVal.ptr o_self), a__unused_ignored] h = (indexVal h (CVal.opaque "init_list" [(evalUnOp .addr (CVal.opaque "_Py_ID:GEN_CREATED" [])), (evalUnOp .addr (CVal.opaque "_Py_ID:GEN_SUSPENDED" [])), (evalUnOp .addr (CVal.opaque "_Py_ID:GEN_SUSPENDED" [])), (evalUnOp .addr (CVal.opaque "_Py_ID:GEN_SUSPENDED" []))]) (h.fields o_self "gi_frame_state"))

theorem c_Objects_genobject_c_gen_getstate_L934_thm : c_Objects_genobject_c_gen_getstate_L934_spec := by unfold c_Objects_genobject_c_gen_getstate_L934_spec c_Objects_genobject_c_gen_getstate_L934_fn; c_wp_loop

/-- Mirror of `Objects/genobject.c:1165-1199` (`gen_new_with_qualname`). -/
def c_Objects_genobject_c_gen_new_with_qualname_L1165_fn : CFunc :=
  { name := "gen_new_with_qualname"
    pyFile := "Objects/genobject.c"
    lineStart := 1165
    lineEnd := 1199
    params := ["type", "f", "name", "qualname"]
    body := (.seq (.callAssign "code" "_PyFrame_GetCode" [(.field (.var "f") "f_frame")]) (.seq (.assignLocal "size" (.binop .add (.field (.var "code") "co_nlocalsplus") (.field (.var "code") "co_stacksize"))) (.seq (.callAssign "gen" "_PyObject_GC_NewVar" [(.var "type"), (.var "size")]) (.seq (.ifElse (.binop .eq (.var "gen") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "f")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "frame" (.unop .addr (.field (.var "gen") "gi_iframe"))) (.seq (.exprStmt (.call "_PyFrame_Copy" [(.field (.var "f") "_f_frame_data"), (.var "frame")])) (.seq (.assignField (.var "gen") "gi_frame_state" (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "f") "f_frame" (.var "frame")) (.seq (.assignField (.var "frame") "owner" (.int 1)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "f")])) (.seq (.assignField (.var "gen") "gi_weakreflist" (.int 0)) (.seq (.assignField (.field (.var "gen") "gi_exc_state") "exc_value" (.int 0)) (.seq (.assignField (.field (.var "gen") "gi_exc_state") "previous_item" (.int 0)) (.seq (.ifElse (.binop .ne (.var "name") (.int 0)) (.assignField (.var "gen") "gi_name" (.call "_Py_NewRef" [(.var "name")])) (.assignField (.var "gen") "gi_name" (.call "_Py_NewRef" [(.field (.call "_PyGen_GetCode" [(.var "gen")]) "co_name")]))) (.seq (.ifElse (.binop .ne (.var "qualname") (.int 0)) (.assignField (.var "gen") "gi_qualname" (.call "_Py_NewRef" [(.var "qualname")])) (.assignField (.var "gen") "gi_qualname" (.call "_Py_NewRef" [(.field (.call "_PyGen_GetCode" [(.var "gen")]) "co_qualname")]))) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/genobject.c"), (.int 1197), (.var "gen")])) (.ret (.var "gen")))))))))))))))))))))) }

def c_Objects_genobject_c_gen_new_with_qualname_L1165_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_f : Nat) (a_name : CVal) (a_qualname : CVal),
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(h.fields o_f "f_frame")] h; let s_2 := defaultCEnv "_PyObject_GC_NewVar" [a_type, (evalBinOp .add (fieldVal s_1.2 s_1.1 "co_nlocalsplus") (fieldVal s_1.2 s_1.1 "co_stacksize"))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c_gen_new_with_qualname_L1165_fn [a_type, (CVal.ptr o_f), a_name, a_qualname] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(h.fields o_f "f_frame")] h; let s_2 := defaultCEnv "_PyObject_GC_NewVar" [a_type, (evalBinOp .add (fieldVal s_1.2 s_1.1 "co_nlocalsplus") (fieldVal s_1.2 s_1.1 "co_stacksize"))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_name (CVal.int 0))).truthy = true → ((evalBinOp .ne a_qualname (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c_gen_new_with_qualname_L1165_fn [a_type, (CVal.ptr o_f), a_name, a_qualname] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(h.fields o_f "f_frame")] h; let s_2 := defaultCEnv "_PyObject_GC_NewVar" [a_type, (evalBinOp .add (fieldVal s_1.2 s_1.1 "co_nlocalsplus") (fieldVal s_1.2 s_1.1 "co_stacksize"))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_name (CVal.int 0))).truthy = true → ((evalBinOp .ne a_qualname (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genobject_c_gen_new_with_qualname_L1165_fn [a_type, (CVal.ptr o_f), a_name, a_qualname] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(h.fields o_f "f_frame")] h; let s_2 := defaultCEnv "_PyObject_GC_NewVar" [a_type, (evalBinOp .add (fieldVal s_1.2 s_1.1 "co_nlocalsplus") (fieldVal s_1.2 s_1.1 "co_stacksize"))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_name (CVal.int 0))).truthy = false → ((evalBinOp .ne a_qualname (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genobject_c_gen_new_with_qualname_L1165_fn [a_type, (CVal.ptr o_f), a_name, a_qualname] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetCode" [(h.fields o_f "f_frame")] h; let s_2 := defaultCEnv "_PyObject_GC_NewVar" [a_type, (evalBinOp .add (fieldVal s_1.2 s_1.1 "co_nlocalsplus") (fieldVal s_1.2 s_1.1 "co_stacksize"))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_name (CVal.int 0))).truthy = false → ((evalBinOp .ne a_qualname (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genobject_c_gen_new_with_qualname_L1165_fn [a_type, (CVal.ptr o_f), a_name, a_qualname] h = s_2.1)))

theorem c_Objects_genobject_c_gen_new_with_qualname_L1165_thm : c_Objects_genobject_c_gen_new_with_qualname_L1165_spec := by unfold c_Objects_genobject_c_gen_new_with_qualname_L1165_spec c_Objects_genobject_c_gen_new_with_qualname_L1165_fn; c_wp_loop

/-- Mirror of `Objects/methodobject.c:544-578` (`cfunction_call`). -/
def c_Objects_methodobject_c_cfunction_call_L544_fn : CFunc :=
  { name := "cfunction_call"
    pyFile := "Objects/methodobject.c"
    lineStart := 544
    lineEnd := 578
    params := ["func", "args", "kwargs"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "flags" "PyCFunction_GET_FLAGS" [(.var "func")]) (.seq (.ifElse (.unop .not (.binop .band (.var "flags") (.int 1))) (.ret (.call "PyVectorcall_Call" [(.var "func"), (.var "args"), (.var "kwargs")])) .nop) (.seq (.callAssign "meth" "PyCFunction_GET_FUNCTION" [(.var "func")]) (.seq (.callAssign "self" "PyCFunction_GET_SELF" [(.var "func")]) (.seq (.ifElse (.binop .band (.var "flags") (.int 2)) (.callAssign "result" "indirect_call" [(.var "self"), (.var "args"), (.var "kwargs")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwargs") (.int 0)) (.binop .ne (.call "PyDict_GET_SIZE" [(.var "kwargs")]) (.int 0))) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "%.200s() takes no keyword arguments"), (.field (.field (.var "func") "m_ml") "ml_name")])) (.ret (.int 0))) .nop) (.callAssign "result" "meth" [(.var "self"), (.var "args")]))) (.ret (.call "_Py_CheckFunctionResult" [(.var "tstate"), (.var "func"), (.var "result"), (.int 0)])))))))))) }

def c_Objects_methodobject_c_cfunction_call_L544_spec : Prop :=
  ∀ (h : CHeap) (o_func : Nat) (a_args : CVal) (a_kwargs : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyCFunction_GET_FLAGS" [(CVal.ptr o_func)] s_1.2; let s_3 := defaultCEnv "PyVectorcall_Call" [(CVal.ptr o_func), a_args, a_kwargs] s_2.2; (((evalUnOp .not (evalBinOp .band s_2.1 (CVal.int 1)))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_call_L544_fn [(CVal.ptr o_func), a_args, a_kwargs] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyCFunction_GET_FLAGS" [(CVal.ptr o_func)] s_1.2; let s_3 := defaultCEnv "PyCFunction_GET_FUNCTION" [(CVal.ptr o_func)] s_2.2; let s_4 := defaultCEnv "PyCFunction_GET_SELF" [(CVal.ptr o_func)] s_3.2; let s_5 := defaultCEnv "indirect_call" [s_4.1, a_args, a_kwargs] s_4.2; let s_6 := defaultCEnv "_Py_CheckFunctionResult" [s_1.1, (CVal.ptr o_func), s_5.1, (CVal.int 0)] s_5.2; (((evalUnOp .not (evalBinOp .band s_2.1 (CVal.int 1)))).truthy = false → ((evalBinOp .band s_2.1 (CVal.int 2))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_call_L544_fn [(CVal.ptr o_func), a_args, a_kwargs] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyCFunction_GET_FLAGS" [(CVal.ptr o_func)] s_1.2; let s_3 := defaultCEnv "PyCFunction_GET_FUNCTION" [(CVal.ptr o_func)] s_2.2; let s_4 := defaultCEnv "PyCFunction_GET_SELF" [(CVal.ptr o_func)] s_3.2; let s_5 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] s_4.2; (((evalUnOp .not (evalBinOp .band s_2.1 (CVal.int 1)))).truthy = false → ((evalBinOp .band s_2.1 (CVal.int 2))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwargs (CVal.int 0)) (evalBinOp .ne s_5.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_methodobject_c_cfunction_call_L544_fn [(CVal.ptr o_func), a_args, a_kwargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyCFunction_GET_FLAGS" [(CVal.ptr o_func)] s_1.2; let s_3 := defaultCEnv "PyCFunction_GET_FUNCTION" [(CVal.ptr o_func)] s_2.2; let s_4 := defaultCEnv "PyCFunction_GET_SELF" [(CVal.ptr o_func)] s_3.2; let s_5 := defaultCEnv "PyDict_GET_SIZE" [a_kwargs] s_4.2; let s_6 := defaultCEnv "meth" [s_4.1, a_args] s_5.2; let s_7 := defaultCEnv "_Py_CheckFunctionResult" [s_1.1, (CVal.ptr o_func), s_6.1, (CVal.int 0)] s_6.2; (((evalUnOp .not (evalBinOp .band s_2.1 (CVal.int 1)))).truthy = false → ((evalBinOp .band s_2.1 (CVal.int 2))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwargs (CVal.int 0)) (evalBinOp .ne s_5.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_methodobject_c_cfunction_call_L544_fn [(CVal.ptr o_func), a_args, a_kwargs] h = s_7.1)))

theorem c_Objects_methodobject_c_cfunction_call_L544_thm : c_Objects_methodobject_c_cfunction_call_L544_spec := by unfold c_Objects_methodobject_c_cfunction_call_L544_spec c_Objects_methodobject_c_cfunction_call_L544_fn; c_wp_loop

/-- Mirror of `Objects/templateobject.c:19-39` (`templateiter_next`). -/
def c_Objects_templateobject_c_templateiter_next_L19_fn : CFunc :=
  { name := "templateiter_next"
    pyFile := "Objects/templateobject.c"
    lineStart := 19
    lineEnd := 39
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.field (.var "self") "from_strings") (.seq (.callAssign "item" "PyIter_Next" [(.field (.var "self") "stringsiter")]) (.seq (.assignField (.var "self") "from_strings" (.int 0)) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.call "PyUnicode_GET_LENGTH" [(.var "item")]) (.int 0)) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "item"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "PyIter_Next" [(.field (.var "self") "interpolationsiter")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) (.assignField (.var "self") "from_strings" (.int 1))) .nop)))) (.seq (.callAssign "item" "PyIter_Next" [(.field (.var "self") "interpolationsiter")]) (.assignField (.var "self") "from_strings" (.int 1)))) (.ret (.var "item")))) }

def c_Objects_templateobject_c_templateiter_next_L19_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyIter_Next" [(h.fields o_op "stringsiter")] h; (((h.fields o_op "from_strings")).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c_templateiter_next_L19_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyIter_Next" [(h.fields o_op "stringsiter")] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [s_1.1] (s_1.2.setField o_op "from_strings" (CVal.int 0)); (((h.fields o_op "from_strings")).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c_templateiter_next_L19_fn [(CVal.ptr o_op)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyIter_Next" [(h.fields o_op "stringsiter")] h; let s_2 := defaultCEnv "PyUnicode_GET_LENGTH" [s_1.1] (s_1.2.setField o_op "from_strings" (CVal.int 0)); (((h.fields o_op "from_strings")).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_templateobject_c_templateiter_next_L19_fn [(CVal.ptr o_op)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyIter_Next" [(h.fields o_op "interpolationsiter")] h; (((h.fields o_op "from_strings")).truthy = false → (callCFuncRet c_Objects_templateobject_c_templateiter_next_L19_fn [(CVal.ptr o_op)] h = s_1.1)))

theorem c_Objects_templateobject_c_templateiter_next_L19_thm : c_Objects_templateobject_c_templateiter_next_L19_spec := by unfold c_Objects_templateobject_c_templateiter_next_L19_spec c_Objects_templateobject_c_templateiter_next_L19_fn; c_wp_loop

/-- Mirror of `Objects/templateobject.c:222-250` (`template_iter`). -/
def c_Objects_templateobject_c_template_iter_L222_fn : CFunc :=
  { name := "template_iter"
    pyFile := "Objects/templateobject.c"
    lineStart := 222
    lineEnd := 250
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "iter" "_PyObject_GC_New" [(.unop .addr (.var "_PyTemplateIter_Type"))]) (.seq (.ifElse (.binop .eq (.var "iter") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "iter") "stringsiter" (.int 0)) (.seq (.assignField (.var "iter") "interpolationsiter" (.int 0)) (.seq (.callAssign "stringsiter" "PyObject_GetIter" [(.field (.var "self") "strings")]) (.seq (.ifElse (.binop .eq (.var "stringsiter") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "iter")])) (.ret (.int 0))) .nop) (.seq (.callAssign "interpolationsiter" "PyObject_GetIter" [(.field (.var "self") "interpolations")]) (.seq (.ifElse (.binop .eq (.var "interpolationsiter") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "iter")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "stringsiter")])) (.ret (.int 0)))) .nop) (.seq (.assignField (.var "iter") "stringsiter" (.var "stringsiter")) (.seq (.assignField (.var "iter") "interpolationsiter" (.var "interpolationsiter")) (.seq (.assignField (.var "iter") "from_strings" (.int 1)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "iter")])) (.ret (.var "iter"))))))))))))))) }

def c_Objects_templateobject_c_template_iter_L222_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c_template_iter_L222_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetIter" [((setFieldVal (setFieldVal s_1.2 s_1.1 "stringsiter" (CVal.int 0)) s_1.1 "interpolationsiter" (CVal.int 0)).fields o_op "strings")] (setFieldVal (setFieldVal s_1.2 s_1.1 "stringsiter" (CVal.int 0)) s_1.1 "interpolationsiter" (CVal.int 0)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c_template_iter_L222_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetIter" [((setFieldVal (setFieldVal s_1.2 s_1.1 "stringsiter" (CVal.int 0)) s_1.1 "interpolationsiter" (CVal.int 0)).fields o_op "strings")] (setFieldVal (setFieldVal s_1.2 s_1.1 "stringsiter" (CVal.int 0)) s_1.1 "interpolationsiter" (CVal.int 0)); let s_3 := defaultCEnv "PyObject_GetIter" [(s_2.2.fields o_op "interpolations")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c_template_iter_L222_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetIter" [((setFieldVal (setFieldVal s_1.2 s_1.1 "stringsiter" (CVal.int 0)) s_1.1 "interpolationsiter" (CVal.int 0)).fields o_op "strings")] (setFieldVal (setFieldVal s_1.2 s_1.1 "stringsiter" (CVal.int 0)) s_1.1 "interpolationsiter" (CVal.int 0)); let s_3 := defaultCEnv "PyObject_GetIter" [(s_2.2.fields o_op "interpolations")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_templateobject_c_template_iter_L222_fn [(CVal.ptr o_op)] h = s_1.1)))

theorem c_Objects_templateobject_c_template_iter_L222_thm : c_Objects_templateobject_c_template_iter_L222_spec := by unfold c_Objects_templateobject_c_template_iter_L222_spec c_Objects_templateobject_c_template_iter_L222_fn; c_wp_loop

/-- Mirror of `Objects/templateobject.c:253-281` (`template_strings_concat`). -/
def c_Objects_templateobject_c_template_strings_concat_L253_fn (fuel : Nat) : CFunc :=
  { name := "template_strings_concat"
    pyFile := "Objects/templateobject.c"
    lineStart := 253
    lineEnd := 281
    params := ["left", "right"]
    body := (.seq (.callAssign "left_stringslen" "PyTuple_GET_SIZE" [(.var "left")]) (.seq (.assignLocal "left_laststring" (.index (.field (.var "left") "ob_item") (.binop .sub (.var "left_stringslen") (.int 1)))) (.seq (.callAssign "right_stringslen" "PyTuple_GET_SIZE" [(.var "right")]) (.seq (.assignLocal "right_firststring" (.index (.field (.var "right") "ob_item") (.int 0))) (.seq (.callAssign "concat" "PyUnicode_Concat" [(.var "left_laststring"), (.var "right_firststring")]) (.seq (.ifElse (.binop .eq (.var "concat") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "newstrings" "PyTuple_New" [(.binop .sub (.binop .add (.var "left_stringslen") (.var "right_stringslen")) (.int 1))]) (.seq (.ifElse (.binop .eq (.var "newstrings") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "concat")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "index" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .sub (.var "left_stringslen") (.int 1))) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "newstrings"), (.binop .add (.var "index") (.int 1)), (.call "_Py_NewRef" [(.index (.field (.var "left") "ob_item") (.var "i"))])])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "newstrings"), (.binop .add (.var "index") (.int 1)), (.var "concat")])) (.seq (.seq (.assignLocal "i" (.int 1)) (.whileLoop fuel (.binop .lt (.var "i") (.var "right_stringslen")) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "newstrings"), (.binop .add (.var "index") (.int 1)), (.call "_Py_NewRef" [(.index (.field (.var "right") "ob_item") (.var "i"))])])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "newstrings")))))))))))))) }

def c_Objects_templateobject_c_template_strings_concat_L253_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_left : Nat) (o_right : Nat),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_left)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_right)] s_1.2; let s_3 := defaultCEnv "PyUnicode_Concat" [(indexVal s_1.2 (s_1.2.fields o_left "ob_item") (evalBinOp .sub s_1.1 (CVal.int 1))), (indexVal s_2.2 (s_2.2.fields o_right "ob_item") (CVal.int 0))] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_templateobject_c_template_strings_concat_L253_fn (fuel + 2)) [(CVal.ptr o_left), (CVal.ptr o_right)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_left)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_right)] s_1.2; let s_3 := defaultCEnv "PyUnicode_Concat" [(indexVal s_1.2 (s_1.2.fields o_left "ob_item") (evalBinOp .sub s_1.1 (CVal.int 1))), (indexVal s_2.2 (s_2.2.fields o_right "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "PyTuple_New" [(evalBinOp .sub (evalBinOp .add s_1.1 s_2.1) (CVal.int 1))] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_templateobject_c_template_strings_concat_L253_fn (fuel + 2)) [(CVal.ptr o_left), (CVal.ptr o_right)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_left)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_right)] s_1.2; let s_3 := defaultCEnv "PyUnicode_Concat" [(indexVal s_1.2 (s_1.2.fields o_left "ob_item") (evalBinOp .sub s_1.1 (CVal.int 1))), (indexVal s_2.2 (s_2.2.fields o_right "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "PyTuple_New" [(evalBinOp .sub (evalBinOp .add s_1.1 s_2.1) (CVal.int 1))] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub s_1.1 (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 1) s_2.1)).truthy = false → (callCFuncRet (c_Objects_templateobject_c_template_strings_concat_L253_fn (fuel + 2)) [(CVal.ptr o_left), (CVal.ptr o_right)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_left)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_right)] s_1.2; let s_3 := defaultCEnv "PyUnicode_Concat" [(indexVal s_1.2 (s_1.2.fields o_left "ob_item") (evalBinOp .sub s_1.1 (CVal.int 1))), (indexVal s_2.2 (s_2.2.fields o_right "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "PyTuple_New" [(evalBinOp .sub (evalBinOp .add s_1.1 s_2.1) (CVal.int 1))] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub s_1.1 (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 1) s_2.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 1) (CVal.int 1)) s_2.1)).truthy = false → (callCFuncRet (c_Objects_templateobject_c_template_strings_concat_L253_fn (fuel + 2)) [(CVal.ptr o_left), (CVal.ptr o_right)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_left)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_right)] s_1.2; let s_3 := defaultCEnv "PyUnicode_Concat" [(indexVal s_1.2 (s_1.2.fields o_left "ob_item") (evalBinOp .sub s_1.1 (CVal.int 1))), (indexVal s_2.2 (s_2.2.fields o_right "ob_item") (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "PyTuple_New" [(evalBinOp .sub (evalBinOp .add s_1.1 s_2.1) (CVal.int 1))] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub s_1.1 (CVal.int 1)))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .sub s_1.1 (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 1) s_2.1)).truthy = false → (callCFuncRet (c_Objects_templateobject_c_template_strings_concat_L253_fn (fuel + 2)) [(CVal.ptr o_left), (CVal.ptr o_right)] h = s_4.1)))

theorem c_Objects_templateobject_c_template_strings_concat_L253_thm : c_Objects_templateobject_c_template_strings_concat_L253_spec := by unfold c_Objects_templateobject_c_template_strings_concat_L253_spec c_Objects_templateobject_c_template_strings_concat_L253_fn; c_wp_loop

/-- Mirror of `Objects/templateobject.c:284-301` (`template_concat_templates`). -/
def c_Objects_templateobject_c_template_concat_templates_L284_fn : CFunc :=
  { name := "template_concat_templates"
    pyFile := "Objects/templateobject.c"
    lineStart := 284
    lineEnd := 301
    params := ["self", "other"]
    body := (.seq (.callAssign "newstrings" "template_strings_concat" [(.field (.var "self") "strings"), (.field (.var "other") "strings")]) (.seq (.ifElse (.binop .eq (.var "newstrings") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "newinterpolations" "PySequence_Concat" [(.field (.var "self") "interpolations"), (.field (.var "other") "interpolations")]) (.seq (.ifElse (.binop .eq (.var "newinterpolations") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newstrings")])) (.ret (.int 0))) .nop) (.seq (.callAssign "newtemplate" "_PyTemplate_Build" [(.var "newstrings"), (.var "newinterpolations")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newstrings")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newinterpolations")])) (.ret (.var "newtemplate"))))))))) }

def c_Objects_templateobject_c_template_concat_templates_L284_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_other : Nat),
    (let s_1 := defaultCEnv "template_strings_concat" [(h.fields o_self "strings"), (h.fields o_other "strings")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c_template_concat_templates_L284_fn [(CVal.ptr o_self), (CVal.ptr o_other)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "template_strings_concat" [(h.fields o_self "strings"), (h.fields o_other "strings")] h; let s_2 := defaultCEnv "PySequence_Concat" [(s_1.2.fields o_self "interpolations"), (s_1.2.fields o_other "interpolations")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c_template_concat_templates_L284_fn [(CVal.ptr o_self), (CVal.ptr o_other)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "template_strings_concat" [(h.fields o_self "strings"), (h.fields o_other "strings")] h; let s_2 := defaultCEnv "PySequence_Concat" [(s_1.2.fields o_self "interpolations"), (s_1.2.fields o_other "interpolations")] s_1.2; let s_3 := defaultCEnv "_PyTemplate_Build" [s_1.1, s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_templateobject_c_template_concat_templates_L284_fn [(CVal.ptr o_self), (CVal.ptr o_other)] h = s_3.1)))

theorem c_Objects_templateobject_c_template_concat_templates_L284_thm : c_Objects_templateobject_c_template_concat_templates_L284_spec := by unfold c_Objects_templateobject_c_template_concat_templates_L284_spec c_Objects_templateobject_c_template_concat_templates_L284_fn; c_wp_loop

/-- Mirror of `Objects/templateobject.c:317-333` (`template_values_get`). -/
def c_Objects_templateobject_c_template_values_get_L317_fn (fuel : Nat) : CFunc :=
  { name := "template_values_get"
    pyFile := "Objects/templateobject.c"
    lineStart := 317
    lineEnd := 333
    params := ["op", "_unused_data"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "len" "PyTuple_GET_SIZE" [(.field (.var "self") "interpolations")]) (.seq (.callAssign "values" "PyTuple_New" [(.call "PyTuple_GET_SIZE" [(.field (.var "self") "interpolations")])]) (.seq (.ifElse (.binop .eq (.var "values") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "item" (.index (.field (.field (.var "self") "interpolations") "ob_item") (.var "i"))) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "values"), (.var "i"), (.call "_PyInterpolation_GetValueRef" [(.var "item")])]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "values"))))))) }

def c_Objects_templateobject_c_template_values_get_L317_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_op : Nat) (a__unused_data : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_op "interpolations")] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(s_1.2.fields o_op "interpolations")] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_templateobject_c_template_values_get_L317_fn (fuel + 2)) [(CVal.ptr o_op), a__unused_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_op "interpolations")] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(s_1.2.fields o_op "interpolations")] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Objects_templateobject_c_template_values_get_L317_fn (fuel + 2)) [(CVal.ptr o_op), a__unused_data] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_op "interpolations")] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [(s_1.2.fields o_op "interpolations")] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [s_2.1] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Objects_templateobject_c_template_values_get_L317_fn (fuel + 2)) [(CVal.ptr o_op), a__unused_data] h = s_3.1)))

theorem c_Objects_templateobject_c_template_values_get_L317_thm : c_Objects_templateobject_c_template_values_get_L317_spec := by unfold c_Objects_templateobject_c_template_values_get_L317_spec c_Objects_templateobject_c_template_values_get_L317_fn; c_wp_loop

/-- Mirror of `Objects/templateobject.c:352-372` (`template_reduce`). -/
def c_Objects_templateobject_c_template_reduce_L352_fn : CFunc :=
  { name := "template_reduce"
    pyFile := "Objects/templateobject.c"
    lineStart := 352
    lineEnd := 372
    params := ["op", "_unused_dummy"]
    body := (.seq (.callAssign "mod" "PyImport_ImportModule" [(.str "string.templatelib")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "func" "PyObject_GetAttrString" [(.var "mod"), (.str "_template_unpickle")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "mod")])) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "result" "Py_BuildValue" [(.str "O(OO)"), (.var "func"), (.field (.var "self") "strings"), (.field (.var "self") "interpolations")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.ret (.var "result")))))))))) }

def c_Objects_templateobject_c_template_reduce_L352_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    (let s_1 := defaultCEnv "PyImport_ImportModule" [(CVal.str "string.templatelib")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c_template_reduce_L352_fn [(CVal.ptr o_op), a__unused_dummy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyImport_ImportModule" [(CVal.str "string.templatelib")] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [s_1.1, (CVal.str "_template_unpickle")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_templateobject_c_template_reduce_L352_fn [(CVal.ptr o_op), a__unused_dummy] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyImport_ImportModule" [(CVal.str "string.templatelib")] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [s_1.1, (CVal.str "_template_unpickle")] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "Py_BuildValue" [(CVal.str "O(OO)"), s_2.1, (s_3.2.fields o_op "strings"), (s_3.2.fields o_op "interpolations")] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_templateobject_c_template_reduce_L352_fn [(CVal.ptr o_op), a__unused_dummy] h = s_4.1)))

theorem c_Objects_templateobject_c_template_reduce_L352_thm : c_Objects_templateobject_c_template_reduce_L352_spec := by unfold c_Objects_templateobject_c_template_reduce_L352_spec c_Objects_templateobject_c_template_reduce_L352_fn; c_wp_loop

/-- Mirror of `Python/qsbr.c:275-291` (`_Py_qsbr_after_fork`). -/
def c_Python_qsbr_c__Py_qsbr_after_fork_L275_fn (fuel : Nat) : CFunc :=
  { name := "_Py_qsbr_after_fork"
    pyFile := "Python/qsbr.c"
    lineStart := 275
    lineEnd := 291
    params := ["tstate"]
    body := (.seq (.assignLocal "this_qsbr" (.field (.var "tstate") "qsbr")) (.seq (.assignLocal "shared" (.field (.var "this_qsbr") "shared")) (.seq (.exprStmt (.call "_PyMutex_at_fork_reinit" [(.unop .addr (.field (.var "shared") "mutex"))])) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.var "i") (.field (.var "shared") "size")) (.seq (.seq (.assignLocal "qsbr" (.unop .addr (.field (.index (.field (.var "shared") "array") (.var "i")) "qsbr"))) (.ifElse (.binop .and (.binop .ne (.var "qsbr") (.var "this_qsbr")) (.field (.var "qsbr") "allocated")) (.seq (.assignField (.var "qsbr") "tstate" (.int 0)) (.seq (.assignField (.var "qsbr") "allocated" (.int 0)) (.seq (.assignField (.var "qsbr") "freelist_next" (.field (.var "shared") "freelist")) (.assignField (.var "shared") "freelist" (.var "qsbr"))))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) }

def c_Python_qsbr_c__Py_qsbr_after_fork_L275_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "_PyMutex_at_fork_reinit" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "qsbr") "shared") "mutex"))] h; (((evalBinOp .ne (CVal.int 0) (fieldVal s_1.2 (fieldVal h (h.fields o_tstate "qsbr") "shared") "size"))).truthy = false → ((callCFuncHeap (c_Python_qsbr_c__Py_qsbr_after_fork_L275_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_qsbr_c__Py_qsbr_after_fork_L275_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyMutex_at_fork_reinit" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "qsbr") "shared") "mutex"))] h; (((evalBinOp .ne (CVal.int 0) (fieldVal s_1.2 (fieldVal h (h.fields o_tstate "qsbr") "shared") "size"))).truthy = true → ((evalBinOp .and (evalBinOp .ne (evalUnOp .addr (fieldVal s_1.2 (indexVal s_1.2 (fieldVal s_1.2 (fieldVal h (h.fields o_tstate "qsbr") "shared") "array") (CVal.int 0)) "qsbr")) (h.fields o_tstate "qsbr")) (fieldVal s_1.2 (evalUnOp .addr (fieldVal s_1.2 (indexVal s_1.2 (fieldVal s_1.2 (fieldVal h (h.fields o_tstate "qsbr") "shared") "array") (CVal.int 0)) "qsbr")) "allocated"))).truthy = false → ((evalBinOp .ne (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal s_1.2 (fieldVal h (h.fields o_tstate "qsbr") "shared") "size"))).truthy = false → ((callCFuncHeap (c_Python_qsbr_c__Py_qsbr_after_fork_L275_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_qsbr_c__Py_qsbr_after_fork_L275_fn (fuel + 2)) [(CVal.ptr o_tstate)] h).exc = (s_1.2).exc)))

theorem c_Python_qsbr_c__Py_qsbr_after_fork_L275_thm : c_Python_qsbr_c__Py_qsbr_after_fork_L275_spec := by unfold c_Python_qsbr_c__Py_qsbr_after_fork_L275_spec c_Python_qsbr_c__Py_qsbr_after_fork_L275_fn; c_wp_loop

/-- Mirror of `Modules/_io/iobase.c:270-291` (`_io__IOBase_close_impl`). -/
def c_Modules__io_iobase_c__io__IOBase_close_impl_L270_fn : CFunc :=
  { name := "_io__IOBase_close_impl"
    pyFile := "Modules/_io/iobase.c"
    lineStart := 270
    lineEnd := 291
    params := ["self"]
    body := (.seq (.callAssign "closed" "iobase_is_closed" [(.var "self")]) (.seq (.ifElse (.binop .lt (.var "closed") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "closed") (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.callAssign "rc1" "_PyFile_Flush" [(.var "self")]) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "rc2" "PyObject_SetAttr" [(.var "self"), (.unop .addr (.opaque "_Py_ID:__IOBase_closed" [])), (.unop .addr (.bool true))]) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])) (.seq (.ifElse (.binop .or (.binop .lt (.var "rc1") (.int 0)) (.binop .lt (.var "rc2") (.int 0))) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))))))) }

def c_Modules__io_iobase_c__io__IOBase_close_impl_L270_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "iobase_is_closed" [a_self] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_iobase_c__io__IOBase_close_impl_L270_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "iobase_is_closed" [a_self] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Modules__io_iobase_c__io__IOBase_close_impl_L270_fn [a_self] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "iobase_is_closed" [a_self] h; let s_2 := defaultCEnv "_PyFile_Flush" [a_self] s_1.2; let s_3 := defaultCEnv "PyErr_GetRaisedException" [] s_2.2; let s_4 := defaultCEnv "PyObject_SetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__IOBase_closed" [])), (evalUnOp .addr (CVal.bool true))] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .or (evalBinOp .lt s_2.1 (CVal.int 0)) (evalBinOp .lt s_4.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__io_iobase_c__io__IOBase_close_impl_L270_fn [a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "iobase_is_closed" [a_self] h; let s_2 := defaultCEnv "_PyFile_Flush" [a_self] s_1.2; let s_3 := defaultCEnv "PyErr_GetRaisedException" [] s_2.2; let s_4 := defaultCEnv "PyObject_SetAttr" [a_self, (evalUnOp .addr (CVal.opaque "_Py_ID:__IOBase_closed" [])), (evalUnOp .addr (CVal.bool true))] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .or (evalBinOp .lt s_2.1 (CVal.int 0)) (evalBinOp .lt s_4.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__io_iobase_c__io__IOBase_close_impl_L270_fn [a_self] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__io_iobase_c__io__IOBase_close_impl_L270_thm : c_Modules__io_iobase_c__io__IOBase_close_impl_L270_spec := by unfold c_Modules__io_iobase_c__io__IOBase_close_impl_L270_spec c_Modules__io_iobase_c__io__IOBase_close_impl_L270_fn; c_wp_loop

/-- Mirror of `Objects/complexobject.c:310-339` (`_Py_c_pow`). -/
def c_Objects_complexobject_c__Py_c_pow_L310_fn : CFunc :=
  { name := "_Py_c_pow"
    pyFile := "Objects/complexobject.c"
    lineStart := 310
    lineEnd := 339
    params := ["a", "b"]
    body := (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "b") "real") (.opaque "float_0" [])) (.binop .eq (.field (.var "b") "imag") (.opaque "float_0" []))) (.seq (.assignField (.var "r") "real" (.opaque "float_1" [])) (.assignField (.var "r") "imag" (.opaque "float_0" []))) (.ifElse (.binop .and (.binop .eq (.field (.var "a") "real") (.opaque "float_0" [])) (.binop .eq (.field (.var "a") "imag") (.opaque "float_0" []))) (.seq (.ifElse (.binop .or (.binop .ne (.field (.var "b") "imag") (.opaque "float_0" [])) (.binop .lt (.field (.var "b") "real") (.opaque "float_0" []))) (.exprStmt (.int 33)) .nop) (.seq (.assignField (.var "r") "real" (.opaque "float_0" [])) (.assignField (.var "r") "imag" (.opaque "float_0" [])))) (.seq (.callAssign "vabs" "hypot" [(.field (.var "a") "real"), (.field (.var "a") "imag")]) (.seq (.callAssign "len" "pow" [(.var "vabs"), (.field (.var "b") "real")]) (.seq (.callAssign "at" "atan2" [(.field (.var "a") "imag"), (.field (.var "a") "real")]) (.seq (.assignLocal "phase" (.binop .mul (.var "at") (.field (.var "b") "real"))) (.seq (.ifElse (.binop .ne (.field (.var "b") "imag") (.opaque "float_0" [])) (.seq (.assignLocal "len" (.binop .mul (.var "len") (.call "exp" [(.binop .mul (.unop .neg (.var "at")) (.field (.var "b") "imag"))]))) (.assignLocal "phase" (.binop .add (.var "phase") (.binop .mul (.field (.var "b") "imag") (.call "log" [(.var "vabs")]))))) .nop) (.seq (.assignField (.var "r") "real" (.binop .mul (.var "len") (.call "cos" [(.var "phase")]))) (.seq (.assignField (.var "r") "imag" (.binop .mul (.var "len") (.call "sin" [(.var "phase")]))) (.exprStmt (.call "_Py_ADJUST_ERANGE2" [(.field (.var "r") "real"), (.field (.var "r") "imag")]))))))))))) (.ret (.var "r"))) }

def c_Objects_complexobject_c__Py_c_pow_L310_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (o_b : Nat),
    (((evalBinOp .and (evalBinOp .eq (h.fields o_b "real") (CVal.opaque "float_0" [])) (evalBinOp .eq (h.fields o_b "imag") (CVal.opaque "float_0" [])))).truthy = true → (callCFuncRet c_Objects_complexobject_c__Py_c_pow_L310_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h = CVal.null)) ∧
    (((evalBinOp .and (evalBinOp .eq (h.fields o_b "real") (CVal.opaque "float_0" [])) (evalBinOp .eq (h.fields o_b "imag") (CVal.opaque "float_0" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (h.fields o_a "real") (CVal.opaque "float_0" [])) (evalBinOp .eq (h.fields o_a "imag") (CVal.opaque "float_0" [])))).truthy = true → ((evalBinOp .or (evalBinOp .ne (h.fields o_b "imag") (CVal.opaque "float_0" [])) (evalBinOp .lt (h.fields o_b "real") (CVal.opaque "float_0" [])))).truthy = true → (callCFuncRet c_Objects_complexobject_c__Py_c_pow_L310_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h = CVal.null)) ∧
    (((evalBinOp .and (evalBinOp .eq (h.fields o_b "real") (CVal.opaque "float_0" [])) (evalBinOp .eq (h.fields o_b "imag") (CVal.opaque "float_0" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (h.fields o_a "real") (CVal.opaque "float_0" [])) (evalBinOp .eq (h.fields o_a "imag") (CVal.opaque "float_0" [])))).truthy = true → ((evalBinOp .or (evalBinOp .ne (h.fields o_b "imag") (CVal.opaque "float_0" [])) (evalBinOp .lt (h.fields o_b "real") (CVal.opaque "float_0" [])))).truthy = false → (callCFuncRet c_Objects_complexobject_c__Py_c_pow_L310_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h = CVal.null)) ∧
    (let s_1 := defaultCEnv "hypot" [(h.fields o_a "real"), (h.fields o_a "imag")] h; let s_2 := defaultCEnv "pow" [s_1.1, (s_1.2.fields o_b "real")] s_1.2; let s_3 := defaultCEnv "atan2" [(s_2.2.fields o_a "imag"), (s_2.2.fields o_a "real")] s_2.2; (((evalBinOp .and (evalBinOp .eq (h.fields o_b "real") (CVal.opaque "float_0" [])) (evalBinOp .eq (h.fields o_b "imag") (CVal.opaque "float_0" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (h.fields o_a "real") (CVal.opaque "float_0" [])) (evalBinOp .eq (h.fields o_a "imag") (CVal.opaque "float_0" [])))).truthy = false → ((evalBinOp .ne (s_3.2.fields o_b "imag") (CVal.opaque "float_0" []))).truthy = true → (callCFuncRet c_Objects_complexobject_c__Py_c_pow_L310_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "hypot" [(h.fields o_a "real"), (h.fields o_a "imag")] h; let s_2 := defaultCEnv "pow" [s_1.1, (s_1.2.fields o_b "real")] s_1.2; let s_3 := defaultCEnv "atan2" [(s_2.2.fields o_a "imag"), (s_2.2.fields o_a "real")] s_2.2; (((evalBinOp .and (evalBinOp .eq (h.fields o_b "real") (CVal.opaque "float_0" [])) (evalBinOp .eq (h.fields o_b "imag") (CVal.opaque "float_0" [])))).truthy = false → ((evalBinOp .and (evalBinOp .eq (h.fields o_a "real") (CVal.opaque "float_0" [])) (evalBinOp .eq (h.fields o_a "imag") (CVal.opaque "float_0" [])))).truthy = false → ((evalBinOp .ne (s_3.2.fields o_b "imag") (CVal.opaque "float_0" []))).truthy = false → (callCFuncRet c_Objects_complexobject_c__Py_c_pow_L310_fn [(CVal.ptr o_a), (CVal.ptr o_b)] h = CVal.null)))

theorem c_Objects_complexobject_c__Py_c_pow_L310_thm : c_Objects_complexobject_c__Py_c_pow_L310_spec := by unfold c_Objects_complexobject_c__Py_c_pow_L310_spec c_Objects_complexobject_c__Py_c_pow_L310_fn; c_wp_loop

/-- Mirror of `Objects/complexobject.c:1330-1346` (`complex_from_number_impl`). -/
def c_Objects_complexobject_c_complex_from_number_impl_L1330_fn : CFunc :=
  { name := "complex_from_number_impl"
    pyFile := "Objects/complexobject.c"
    lineStart := 1330
    lineEnd := 1346
    params := ["type", "number"]
    body := (.seq (.ifElse (.binop .and (.call "_Py_IS_TYPE_impl" [(.var "number"), (.unop .addr (.var "PyComplex_Type"))]) (.binop .eq (.var "type") (.unop .addr (.var "PyComplex_Type")))) (.seq (.exprStmt (.call "Py_INCREF" [(.var "number")])) (.ret (.var "number"))) .nop) (.seq (.callAssign "cv" "PyComplex_AsCComplex" [(.var "number")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "cv") "real") (.unop .neg (.opaque "float_1" []))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyComplex_FromCComplex" [(.var "cv")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "type") (.unop .addr (.var "PyComplex_Type"))) (.binop .ne (.var "result") (.int 0))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "result"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "PyObject_CallOneArg" [(.var "type"), (.var "result")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.ret (.var "result"))))))) }

def c_Objects_complexobject_c_complex_from_number_impl_L1330_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_number : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_number, (evalUnOp .addr CVal.null)] h; (((evalBinOp .and s_1.1 (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet c_Objects_complexobject_c_complex_from_number_impl_L1330_fn [a_type, a_number] h = a_number))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_number, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_number] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .and s_1.1 (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "real") (evalUnOp .neg (CVal.opaque "float_1" []))) s_3.1)).truthy = true → (callCFuncRet c_Objects_complexobject_c_complex_from_number_impl_L1330_fn [a_type, a_number] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_number, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_number] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyComplex_FromCComplex" [s_2.1] s_3.2; (((evalBinOp .and s_1.1 (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "real") (evalUnOp .neg (CVal.opaque "float_1" []))) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .ne a_type (evalUnOp .addr CVal.null)) (evalBinOp .ne s_4.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Objects_complexobject_c_complex_from_number_impl_L1330_fn [a_type, a_number] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [a_number, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_number] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyComplex_FromCComplex" [s_2.1] s_3.2; (((evalBinOp .and s_1.1 (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "real") (evalUnOp .neg (CVal.opaque "float_1" []))) s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .ne a_type (evalUnOp .addr CVal.null)) (evalBinOp .ne s_4.1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Objects_complexobject_c_complex_from_number_impl_L1330_fn [a_type, a_number] h = s_4.1)))

theorem c_Objects_complexobject_c_complex_from_number_impl_L1330_thm : c_Objects_complexobject_c_complex_from_number_impl_L1330_spec := by unfold c_Objects_complexobject_c_complex_from_number_impl_L1330_spec c_Objects_complexobject_c_complex_from_number_impl_L1330_fn; c_wp_loop

/-- Mirror of `Objects/fileobject.c:231-262` (`_Py_UniversalNewlineFgetsWithSize`). -/
def c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_fn (fuel : Nat) : CFunc :=
  { name := "_Py_UniversalNewlineFgetsWithSize"
    pyFile := "Objects/fileobject.c"
    lineStart := 231
    lineEnd := 262
    params := ["buf", "n", "stream", "fobj", "size"]
    body := (.seq (.assignLocal "p" (.var "buf")) (.seq (.ifElse (.var "fobj") (.seq (.exprStmt (.int 6)) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "flockfile" [(.var "stream")])) (.seq (.whileLoop fuel (.binop .and (.binop .gt (.binop .sub (.var "n") (.int 1)) (.int 0)) (.binop .ne (.call "getc_unlocked" [(.var "stream")]) (.unop .neg (.int 1)))) (.seq (.ifElse (.binop .eq (.var "c") (.int 13)) (.seq (.callAssign "c" "getc_unlocked" [(.var "stream")]) (.ifElse (.binop .ne (.var "c") (.int 10)) (.seq (.exprStmt (.call "ungetc" [(.var "c"), (.var "stream")])) (.assignLocal "c" (.int 10))) .nop)) .nop) (.seq (.exprStmt (.var "c")) (.ifElse (.binop .eq (.var "c") (.int 10)) .nop .nop)))) (.seq (.exprStmt (.call "funlockfile" [(.var "stream")])) (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.binop .eq (.var "p") (.var "buf")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.binop .sub (.var "p") (.var "buf"))) (.ret (.var "buf")))))))))) }

def c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_buf : CVal) (a_n : CVal) (a_stream : CVal) (a_fobj : CVal) (a_size : CVal),
    ((a_fobj).truthy = true → (callCFuncRet (c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_fn (fuel + 2)) [a_buf, a_n, a_stream, a_fobj, a_size] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "flockfile" [a_stream] h; let s_2 := defaultCEnv "getc_unlocked" [a_stream] s_1.2; ((a_fobj).truthy = false → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub a_n (CVal.int 1)) (CVal.int 0)) (evalBinOp .ne s_2.1 (evalUnOp .neg (CVal.int 1))))).truthy = false → ((evalBinOp .eq a_buf a_buf)).truthy = true → (callCFuncRet (c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_fn (fuel + 2)) [a_buf, a_n, a_stream, a_fobj, a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "flockfile" [a_stream] h; let s_2 := defaultCEnv "getc_unlocked" [a_stream] s_1.2; ((a_fobj).truthy = false → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub a_n (CVal.int 1)) (CVal.int 0)) (evalBinOp .ne s_2.1 (evalUnOp .neg (CVal.int 1))))).truthy = false → ((evalBinOp .eq a_buf a_buf)).truthy = false → (callCFuncRet (c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_fn (fuel + 2)) [a_buf, a_n, a_stream, a_fobj, a_size] h = a_buf))) ∧
    (let s_1 := defaultCEnv "flockfile" [a_stream] h; let s_2 := defaultCEnv "getc_unlocked" [a_stream] s_1.2; let s_3 := defaultCEnv "getc_unlocked" [a_stream] s_2.2; ((a_fobj).truthy = false → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub a_n (CVal.int 1)) (CVal.int 0)) (evalBinOp .ne s_2.1 (evalUnOp .neg (CVal.int 1))))).truthy = true → ((evalBinOp .eq CVal.null (CVal.int 13))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 10))).truthy = false → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub a_n (CVal.int 1)) (CVal.int 0)) (evalBinOp .ne s_3.1 (evalUnOp .neg (CVal.int 1))))).truthy = false → ((evalBinOp .eq a_buf a_buf)).truthy = true → (callCFuncRet (c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_fn (fuel + 2)) [a_buf, a_n, a_stream, a_fobj, a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "flockfile" [a_stream] h; let s_2 := defaultCEnv "getc_unlocked" [a_stream] s_1.2; let s_3 := defaultCEnv "getc_unlocked" [a_stream] s_2.2; ((a_fobj).truthy = false → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub a_n (CVal.int 1)) (CVal.int 0)) (evalBinOp .ne s_2.1 (evalUnOp .neg (CVal.int 1))))).truthy = true → ((evalBinOp .eq CVal.null (CVal.int 13))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 10))).truthy = false → ((evalBinOp .and (evalBinOp .gt (evalBinOp .sub a_n (CVal.int 1)) (CVal.int 0)) (evalBinOp .ne s_3.1 (evalUnOp .neg (CVal.int 1))))).truthy = false → ((evalBinOp .eq a_buf a_buf)).truthy = false → (callCFuncRet (c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_fn (fuel + 2)) [a_buf, a_n, a_stream, a_fobj, a_size] h = a_buf)))

theorem c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_thm : c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_spec := by unfold c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_spec c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_fn; c_wp_loop

/-- Mirror of `Objects/fileobject.c:501-523` (`PyFile_OpenCodeObject`). -/
def c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_fn : CFunc :=
  { name := "PyFile_OpenCodeObject"
    pyFile := "Objects/fileobject.c"
    lineStart := 501
    lineEnd := 523
    params := ["path"]
    body := (.seq (.assignLocal "f" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "path")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "'path' must be 'str', not '%.200s'"), (.field (.call "_Py_TYPE_impl" [(.var "path")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "hook" (.field (.var "_PyRuntime") "open_code_hook")) (.seq (.ifElse (.var "hook") (.callAssign "f" "hook" [(.var "path"), (.field (.var "_PyRuntime") "open_code_userdata")]) (.seq (.callAssign "open" "PyImport_ImportModuleAttrString" [(.str "_io"), (.str "open")]) (.ifElse (.var "open") (.seq (.callAssign "f" "PyObject_CallFunction" [(.var "open"), (.str "Os"), (.var "path"), (.str "rb")]) (.exprStmt (.call "Py_DECREF" [(.var "open")]))) .nop))) (.ret (.var "f")))))) }

def c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_path] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_fn [a_path] h).exc.isSome = true ∧ callCFuncRet c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_fn [a_path] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_path] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "hook" [a_path, (fieldVal s_2.2 CVal.null "open_code_userdata")] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((fieldVal s_2.2 CVal.null "open_code_hook")).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_fn [a_path] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_path] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "_io"), (CVal.str "open")] s_2.2; let s_4 := defaultCEnv "PyObject_CallFunction" [s_3.1, (CVal.str "Os"), a_path, (CVal.str "rb")] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((fieldVal s_2.2 CVal.null "open_code_hook")).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_fn [a_path] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_path] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "_io"), (CVal.str "open")] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((fieldVal s_2.2 CVal.null "open_code_hook")).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_fn [a_path] h = (CVal.int 0))))

theorem c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_thm : c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_spec := by unfold c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_spec c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_fn; c_wp_loop

/-- Mirror of `Python/_warnings.c:1481-1501` (`PyErr_WarnExplicitObject`). -/
def c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_fn : CFunc :=
  { name := "PyErr_WarnExplicitObject"
    pyFile := "Python/_warnings.c"
    lineStart := 1481
    lineEnd := 1501
    params := ["category", "message", "filename", "lineno", "module", "registry"]
    body := (.seq (.ifElse (.binop .eq (.var "category") (.int 0)) (.assignLocal "category" (.var "PyExc_RuntimeWarning")) .nop) (.seq (.callAssign "tstate" "get_current_tstate" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "warnings_lock" [(.field (.var "tstate") "interp")])) (.seq (.callAssign "res" "warn_explicit" [(.var "tstate"), (.var "category"), (.var "message"), (.var "filename"), (.var "lineno"), (.var "module"), (.var "registry")]) (.seq (.exprStmt (.call "warnings_unlock" [(.field (.var "tstate") "interp")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.int 0)))))))))) }

def c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_spec : Prop :=
  ∀ (h : CHeap) (a_category : CVal) (a_message : CVal) (a_filename : CVal) (a_lineno : CVal) (a_module : CVal) (a_registry : CVal),
    (let s_1 := defaultCEnv "get_current_tstate" [] h; (((evalBinOp .eq a_category (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_fn [a_category, a_message, a_filename, a_lineno, a_module, a_registry] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_current_tstate" [] h; let s_2 := defaultCEnv "warnings_lock" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "warn_explicit" [s_1.1, CVal.null, a_message, a_filename, a_lineno, a_module, a_registry] s_2.2; (((evalBinOp .eq a_category (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_fn [a_category, a_message, a_filename, a_lineno, a_module, a_registry] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_current_tstate" [] h; let s_2 := defaultCEnv "warnings_lock" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "warn_explicit" [s_1.1, CVal.null, a_message, a_filename, a_lineno, a_module, a_registry] s_2.2; (((evalBinOp .eq a_category (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_fn [a_category, a_message, a_filename, a_lineno, a_module, a_registry] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_current_tstate" [] h; (((evalBinOp .eq a_category (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_fn [a_category, a_message, a_filename, a_lineno, a_module, a_registry] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_current_tstate" [] h; let s_2 := defaultCEnv "warnings_lock" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "warn_explicit" [s_1.1, a_category, a_message, a_filename, a_lineno, a_module, a_registry] s_2.2; (((evalBinOp .eq a_category (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_fn [a_category, a_message, a_filename, a_lineno, a_module, a_registry] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_current_tstate" [] h; let s_2 := defaultCEnv "warnings_lock" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "warn_explicit" [s_1.1, a_category, a_message, a_filename, a_lineno, a_module, a_registry] s_2.2; (((evalBinOp .eq a_category (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_fn [a_category, a_message, a_filename, a_lineno, a_module, a_registry] h = (CVal.int 0))))

theorem c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_thm : c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_spec := by unfold c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_spec c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_fn; c_wp_loop

/-- Mirror of `Python/_warnings.c:1504-1533` (`PyErr_WarnExplicit`). -/
def c_Python__warnings_c_PyErr_WarnExplicit_L1504_fn : CFunc :=
  { name := "PyErr_WarnExplicit"
    pyFile := "Python/_warnings.c"
    lineStart := 1504
    lineEnd := 1533
    params := ["category", "text", "filename_str", "lineno", "module_str", "registry"]
    body := (.seq (.callAssign "message" "PyUnicode_FromString" [(.var "text")]) (.seq (.ifElse (.binop .eq (.var "message") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "filename" "PyUnicode_DecodeFSDefault" [(.var "filename_str")]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "message")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "module" (.int 0)) (.seq (.ifElse (.binop .ne (.var "module_str") (.int 0)) (.seq (.callAssign "module" "PyUnicode_FromString" [(.var "module_str")]) (.ifElse (.binop .eq (.var "module") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "filename")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "message")])) (.ret (.unop .neg (.int 1))))) .nop)) .nop) (.seq (.callAssign "ret" "PyErr_WarnExplicitObject" [(.var "category"), (.var "message"), (.var "filename"), (.var "lineno"), (.var "module"), (.var "registry")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "module")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "filename")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "message")])) (.ret (.var "ret")))))))))))) }

def c_Python__warnings_c_PyErr_WarnExplicit_L1504_spec : Prop :=
  ∀ (h : CHeap) (a_category : CVal) (a_text : CVal) (a_filename_str : CVal) (a_lineno : CVal) (a_module_str : CVal) (a_registry : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_text] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicit_L1504_fn [a_category, a_text, a_filename_str, a_lineno, a_module_str, a_registry] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_text] h; let s_2 := defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicit_L1504_fn [a_category, a_text, a_filename_str, a_lineno, a_module_str, a_registry] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_text] h; let s_2 := defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [a_module_str] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module_str (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicit_L1504_fn [a_category, a_text, a_filename_str, a_lineno, a_module_str, a_registry] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_text] h; let s_2 := defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [a_module_str] s_2.2; let s_4 := defaultCEnv "PyErr_WarnExplicitObject" [a_category, s_1.1, s_2.1, a_lineno, s_3.1, a_registry] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module_str (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicit_L1504_fn [a_category, a_text, a_filename_str, a_lineno, a_module_str, a_registry] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_text] h; let s_2 := defaultCEnv "PyUnicode_DecodeFSDefault" [a_filename_str] s_1.2; let s_3 := defaultCEnv "PyErr_WarnExplicitObject" [a_category, s_1.1, s_2.1, a_lineno, (CVal.int 0), a_registry] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_module_str (CVal.int 0))).truthy = false → (callCFuncRet c_Python__warnings_c_PyErr_WarnExplicit_L1504_fn [a_category, a_text, a_filename_str, a_lineno, a_module_str, a_registry] h = s_3.1)))

theorem c_Python__warnings_c_PyErr_WarnExplicit_L1504_thm : c_Python__warnings_c_PyErr_WarnExplicit_L1504_spec := by unfold c_Python__warnings_c_PyErr_WarnExplicit_L1504_spec c_Python__warnings_c_PyErr_WarnExplicit_L1504_fn; c_wp_loop

/-- Mirror of `Python/pathconfig.c:55-74` (`_PyPathConfig_ClearGlobal`). -/
def c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_fn : CFunc :=
  { name := "_PyPathConfig_ClearGlobal"
    pyFile := "Python/pathconfig.c"
    lineStart := 55
    lineEnd := 74
    params := []
    body := (.seq (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "program_full_path")])) (.assignField (.var "_Py_path_config") "program_full_path" (.int 0))) (.seq (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "prefix")])) (.assignField (.var "_Py_path_config") "prefix" (.int 0))) (.seq (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "exec_prefix")])) (.assignField (.var "_Py_path_config") "exec_prefix" (.int 0))) (.seq (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "stdlib_dir")])) (.assignField (.var "_Py_path_config") "stdlib_dir" (.int 0))) (.seq (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "module_search_path")])) (.assignField (.var "_Py_path_config") "module_search_path" (.int 0))) (.seq (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "calculated_module_search_path")])) (.assignField (.var "_Py_path_config") "calculated_module_search_path" (.int 0))) (.seq (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "program_name")])) (.assignField (.var "_Py_path_config") "program_name" (.int 0))) (.seq (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "home")])) (.assignField (.var "_Py_path_config") "home" (.int 0))) (.assignField (.var "_Py_path_config") "_is_python_build" (.int 0)))))))))) }

def c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal h CVal.null "program_full_path")] h; let s_2 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal (setFieldVal s_1.2 CVal.null "program_full_path" (CVal.int 0)) CVal.null "prefix")] (setFieldVal s_1.2 CVal.null "program_full_path" (CVal.int 0)); let s_3 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal (setFieldVal s_2.2 CVal.null "prefix" (CVal.int 0)) CVal.null "exec_prefix")] (setFieldVal s_2.2 CVal.null "prefix" (CVal.int 0)); let s_4 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal (setFieldVal s_3.2 CVal.null "exec_prefix" (CVal.int 0)) CVal.null "stdlib_dir")] (setFieldVal s_3.2 CVal.null "exec_prefix" (CVal.int 0)); let s_5 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal (setFieldVal s_4.2 CVal.null "stdlib_dir" (CVal.int 0)) CVal.null "module_search_path")] (setFieldVal s_4.2 CVal.null "stdlib_dir" (CVal.int 0)); let s_6 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal (setFieldVal s_5.2 CVal.null "module_search_path" (CVal.int 0)) CVal.null "calculated_module_search_path")] (setFieldVal s_5.2 CVal.null "module_search_path" (CVal.int 0)); let s_7 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal (setFieldVal s_6.2 CVal.null "calculated_module_search_path" (CVal.int 0)) CVal.null "program_name")] (setFieldVal s_6.2 CVal.null "calculated_module_search_path" (CVal.int 0)); let s_8 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal (setFieldVal s_7.2 CVal.null "program_name" (CVal.int 0)) CVal.null "home")] (setFieldVal s_7.2 CVal.null "program_name" (CVal.int 0)); ((callCFuncHeap c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_fn [] h).fields = ((setFieldVal (setFieldVal s_8.2 CVal.null "home" (CVal.int 0)) CVal.null "_is_python_build" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_fn [] h).exc = ((setFieldVal (setFieldVal s_8.2 CVal.null "home" (CVal.int 0)) CVal.null "_is_python_build" (CVal.int 0))).exc))

theorem c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_thm : c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_spec := by unfold c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_spec c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_fn; c_wp_loop

/-- Mirror of `Python/pathconfig.c:240-254` (`Py_SetPythonHome`). -/
def c_Python_pathconfig_c_Py_SetPythonHome_L240_fn : CFunc :=
  { name := "Py_SetPythonHome"
    pyFile := "Python/pathconfig.c"
    lineStart := 240
    lineEnd := 254
    params := ["home"]
    body := (.seq (.assignLocal "has_value" (.binop .and (.var "home") (.index (.var "home") (.int 0)))) (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "home")])) (.seq (.assignField (.var "_Py_path_config") "home" (.int 0)) (.seq (.ifElse (.var "has_value") (.assignField (.var "_Py_path_config") "home" (.call "_PyMem_DefaultRawWcsdup" [(.var "home")])) .nop) (.ifElse (.binop .and (.var "has_value") (.binop .eq (.field (.var "_Py_path_config") "home") (.int 0))) (.exprStmt (.call "path_out_of_memory" [(.str "__func__")])) .nop))))) }

def c_Python_pathconfig_c_Py_SetPythonHome_L240_spec : Prop :=
  ∀ (h : CHeap) (o_home : Nat),
    (let s_1 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal h CVal.null "home")] h; let s_2 := defaultCEnv "_PyMem_DefaultRawWcsdup" [(CVal.ptr o_home)] (setFieldVal s_1.2 CVal.null "home" (CVal.int 0)); let s_3 := defaultCEnv "path_out_of_memory" [(CVal.str "__func__")] (setFieldVal s_2.2 CVal.null "home" s_2.1); (((evalBinOp .and (CVal.ptr o_home) (h.arr o_home 0))).truthy = true → ((evalBinOp .and (evalBinOp .and (CVal.ptr o_home) (h.arr o_home 0)) (evalBinOp .eq (fieldVal (setFieldVal s_2.2 CVal.null "home" s_2.1) CVal.null "home") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Python_pathconfig_c_Py_SetPythonHome_L240_fn [(CVal.ptr o_home)] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_pathconfig_c_Py_SetPythonHome_L240_fn [(CVal.ptr o_home)] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal h CVal.null "home")] h; let s_2 := defaultCEnv "_PyMem_DefaultRawWcsdup" [(CVal.ptr o_home)] (setFieldVal s_1.2 CVal.null "home" (CVal.int 0)); (((evalBinOp .and (CVal.ptr o_home) (h.arr o_home 0))).truthy = true → ((evalBinOp .and (evalBinOp .and (CVal.ptr o_home) (h.arr o_home 0)) (evalBinOp .eq (fieldVal (setFieldVal s_2.2 CVal.null "home" s_2.1) CVal.null "home") (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Python_pathconfig_c_Py_SetPythonHome_L240_fn [(CVal.ptr o_home)] h).fields = ((setFieldVal s_2.2 CVal.null "home" s_2.1)).fields ∧ (callCFuncHeap c_Python_pathconfig_c_Py_SetPythonHome_L240_fn [(CVal.ptr o_home)] h).exc = ((setFieldVal s_2.2 CVal.null "home" s_2.1)).exc))) ∧
    (let s_1 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal h CVal.null "home")] h; let s_2 := defaultCEnv "path_out_of_memory" [(CVal.str "__func__")] (setFieldVal s_1.2 CVal.null "home" (CVal.int 0)); (((evalBinOp .and (CVal.ptr o_home) (h.arr o_home 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (CVal.ptr o_home) (h.arr o_home 0)) (evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "home" (CVal.int 0)) CVal.null "home") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Python_pathconfig_c_Py_SetPythonHome_L240_fn [(CVal.ptr o_home)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_pathconfig_c_Py_SetPythonHome_L240_fn [(CVal.ptr o_home)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal h CVal.null "home")] h; (((evalBinOp .and (CVal.ptr o_home) (h.arr o_home 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (CVal.ptr o_home) (h.arr o_home 0)) (evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "home" (CVal.int 0)) CVal.null "home") (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Python_pathconfig_c_Py_SetPythonHome_L240_fn [(CVal.ptr o_home)] h).fields = ((setFieldVal s_1.2 CVal.null "home" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_pathconfig_c_Py_SetPythonHome_L240_fn [(CVal.ptr o_home)] h).exc = ((setFieldVal s_1.2 CVal.null "home" (CVal.int 0))).exc)))

theorem c_Python_pathconfig_c_Py_SetPythonHome_L240_thm : c_Python_pathconfig_c_Py_SetPythonHome_L240_spec := by unfold c_Python_pathconfig_c_Py_SetPythonHome_L240_spec c_Python_pathconfig_c_Py_SetPythonHome_L240_fn; c_wp_loop

/-- Mirror of `Python/pathconfig.c:258-272` (`Py_SetProgramName`). -/
def c_Python_pathconfig_c_Py_SetProgramName_L258_fn : CFunc :=
  { name := "Py_SetProgramName"
    pyFile := "Python/pathconfig.c"
    lineStart := 258
    lineEnd := 272
    params := ["program_name"]
    body := (.seq (.assignLocal "has_value" (.binop .and (.var "program_name") (.index (.var "program_name") (.int 0)))) (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.field (.var "_Py_path_config") "program_name")])) (.seq (.assignField (.var "_Py_path_config") "program_name" (.int 0)) (.seq (.ifElse (.var "has_value") (.assignField (.var "_Py_path_config") "program_name" (.call "_PyMem_DefaultRawWcsdup" [(.var "program_name")])) .nop) (.ifElse (.binop .and (.var "has_value") (.binop .eq (.field (.var "_Py_path_config") "program_name") (.int 0))) (.exprStmt (.call "path_out_of_memory" [(.str "__func__")])) .nop))))) }

def c_Python_pathconfig_c_Py_SetProgramName_L258_spec : Prop :=
  ∀ (h : CHeap) (o_program_name : Nat),
    (let s_1 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal h CVal.null "program_name")] h; let s_2 := defaultCEnv "_PyMem_DefaultRawWcsdup" [(CVal.ptr o_program_name)] (setFieldVal s_1.2 CVal.null "program_name" (CVal.int 0)); let s_3 := defaultCEnv "path_out_of_memory" [(CVal.str "__func__")] (setFieldVal s_2.2 CVal.null "program_name" s_2.1); (((evalBinOp .and (CVal.ptr o_program_name) (h.arr o_program_name 0))).truthy = true → ((evalBinOp .and (evalBinOp .and (CVal.ptr o_program_name) (h.arr o_program_name 0)) (evalBinOp .eq (fieldVal (setFieldVal s_2.2 CVal.null "program_name" s_2.1) CVal.null "program_name") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Python_pathconfig_c_Py_SetProgramName_L258_fn [(CVal.ptr o_program_name)] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_pathconfig_c_Py_SetProgramName_L258_fn [(CVal.ptr o_program_name)] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal h CVal.null "program_name")] h; let s_2 := defaultCEnv "_PyMem_DefaultRawWcsdup" [(CVal.ptr o_program_name)] (setFieldVal s_1.2 CVal.null "program_name" (CVal.int 0)); (((evalBinOp .and (CVal.ptr o_program_name) (h.arr o_program_name 0))).truthy = true → ((evalBinOp .and (evalBinOp .and (CVal.ptr o_program_name) (h.arr o_program_name 0)) (evalBinOp .eq (fieldVal (setFieldVal s_2.2 CVal.null "program_name" s_2.1) CVal.null "program_name") (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Python_pathconfig_c_Py_SetProgramName_L258_fn [(CVal.ptr o_program_name)] h).fields = ((setFieldVal s_2.2 CVal.null "program_name" s_2.1)).fields ∧ (callCFuncHeap c_Python_pathconfig_c_Py_SetProgramName_L258_fn [(CVal.ptr o_program_name)] h).exc = ((setFieldVal s_2.2 CVal.null "program_name" s_2.1)).exc))) ∧
    (let s_1 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal h CVal.null "program_name")] h; let s_2 := defaultCEnv "path_out_of_memory" [(CVal.str "__func__")] (setFieldVal s_1.2 CVal.null "program_name" (CVal.int 0)); (((evalBinOp .and (CVal.ptr o_program_name) (h.arr o_program_name 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (CVal.ptr o_program_name) (h.arr o_program_name 0)) (evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "program_name" (CVal.int 0)) CVal.null "program_name") (CVal.int 0)))).truthy = true → ((callCFuncHeap c_Python_pathconfig_c_Py_SetProgramName_L258_fn [(CVal.ptr o_program_name)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_pathconfig_c_Py_SetProgramName_L258_fn [(CVal.ptr o_program_name)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyMem_DefaultRawFree" [(fieldVal h CVal.null "program_name")] h; (((evalBinOp .and (CVal.ptr o_program_name) (h.arr o_program_name 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (CVal.ptr o_program_name) (h.arr o_program_name 0)) (evalBinOp .eq (fieldVal (setFieldVal s_1.2 CVal.null "program_name" (CVal.int 0)) CVal.null "program_name") (CVal.int 0)))).truthy = false → ((callCFuncHeap c_Python_pathconfig_c_Py_SetProgramName_L258_fn [(CVal.ptr o_program_name)] h).fields = ((setFieldVal s_1.2 CVal.null "program_name" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_pathconfig_c_Py_SetProgramName_L258_fn [(CVal.ptr o_program_name)] h).exc = ((setFieldVal s_1.2 CVal.null "program_name" (CVal.int 0))).exc)))

theorem c_Python_pathconfig_c_Py_SetProgramName_L258_thm : c_Python_pathconfig_c_Py_SetProgramName_L258_spec := by unfold c_Python_pathconfig_c_Py_SetProgramName_L258_spec c_Python_pathconfig_c_Py_SetProgramName_L258_fn; c_wp_loop

/-- Mirror of `Python/qsbr.c:62-77` (`initialize_new_array`). -/
def c_Python_qsbr_c_initialize_new_array_L62_fn (fuel : Nat) : CFunc :=
  { name := "initialize_new_array"
    pyFile := "Python/qsbr.c"
    lineStart := 62
    lineEnd := 77
    params := ["shared"]
    body := (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.var "i") (.field (.var "shared") "size")) (.seq (.seq (.assignLocal "qsbr" (.unop .addr (.field (.index (.field (.var "shared") "array") (.var "i")) "qsbr"))) (.seq (.ifElse (.binop .ne (.field (.var "qsbr") "tstate") (.int 0)) (.seq (.assignLocal "tstate" (.field (.var "qsbr") "tstate")) (.assignField (.var "tstate") "qsbr" (.var "qsbr"))) .nop) (.ifElse (.unop .not (.field (.var "qsbr") "allocated")) (.seq (.assignField (.var "qsbr") "freelist_next" (.field (.var "shared") "freelist")) (.assignField (.var "shared") "freelist" (.var "qsbr"))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) }

def c_Python_qsbr_c_initialize_new_array_L62_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_shared : Nat),
    (((evalBinOp .ne (CVal.int 0) (h.fields o_shared "size"))).truthy = false → ((callCFuncHeap (c_Python_qsbr_c_initialize_new_array_L62_fn (fuel + 2)) [(CVal.ptr o_shared)] h) = h)) ∧
    (((evalBinOp .ne (CVal.int 0) (h.fields o_shared "size"))).truthy = true → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "tstate") (CVal.int 0))).truthy = true → ((evalUnOp .not (fieldVal (setFieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "tstate") "qsbr" (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr"))) (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "allocated"))).truthy = false → ((evalBinOp .ne (evalBinOp .add (CVal.int 0) (CVal.int 1)) ((setFieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "tstate") "qsbr" (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr"))).fields o_shared "size"))).truthy = false → ((callCFuncHeap (c_Python_qsbr_c_initialize_new_array_L62_fn (fuel + 2)) [(CVal.ptr o_shared)] h).fields = ((setFieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "tstate") "qsbr" (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")))).fields ∧ (callCFuncHeap (c_Python_qsbr_c_initialize_new_array_L62_fn (fuel + 2)) [(CVal.ptr o_shared)] h).exc = ((setFieldVal h (fieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "tstate") "qsbr" (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")))).exc)) ∧
    (((evalBinOp .ne (CVal.int 0) (h.fields o_shared "size"))).truthy = true → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "tstate") (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "allocated"))).truthy = true → ((evalBinOp .ne (evalBinOp .add (CVal.int 0) (CVal.int 1)) (((setFieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "freelist_next" (h.fields o_shared "freelist")).setField o_shared "freelist" (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr"))).fields o_shared "size"))).truthy = false → ((callCFuncHeap (c_Python_qsbr_c_initialize_new_array_L62_fn (fuel + 2)) [(CVal.ptr o_shared)] h).fields = (((setFieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "freelist_next" (h.fields o_shared "freelist")).setField o_shared "freelist" (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")))).fields ∧ (callCFuncHeap (c_Python_qsbr_c_initialize_new_array_L62_fn (fuel + 2)) [(CVal.ptr o_shared)] h).exc = (((setFieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "freelist_next" (h.fields o_shared "freelist")).setField o_shared "freelist" (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")))).exc)) ∧
    (((evalBinOp .ne (CVal.int 0) (h.fields o_shared "size"))).truthy = true → ((evalBinOp .ne (fieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "tstate") (CVal.int 0))).truthy = false → ((evalUnOp .not (fieldVal h (evalUnOp .addr (fieldVal h (indexVal h (h.fields o_shared "array") (CVal.int 0)) "qsbr")) "allocated"))).truthy = false → ((evalBinOp .ne (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_shared "size"))).truthy = false → ((callCFuncHeap (c_Python_qsbr_c_initialize_new_array_L62_fn (fuel + 2)) [(CVal.ptr o_shared)] h) = h))

theorem c_Python_qsbr_c_initialize_new_array_L62_thm : c_Python_qsbr_c_initialize_new_array_L62_spec := by unfold c_Python_qsbr_c_initialize_new_array_L62_spec c_Python_qsbr_c_initialize_new_array_L62_fn; c_wp_loop

/-- Mirror of `Python/qsbr.c:81-112` (`grow_thread_array`). -/
def c_Python_qsbr_c_grow_thread_array_L81_fn : CFunc :=
  { name := "grow_thread_array"
    pyFile := "Python/qsbr.c"
    lineStart := 81
    lineEnd := 112
    params := ["shared"]
    body := (.seq (.assignLocal "new_size" (.binop .mul (.field (.var "shared") "size") (.int 2))) (.seq (.ifElse (.binop .lt (.var "new_size") (.int 8)) (.assignLocal "new_size" (.int 8)) .nop) (.seq (.assignLocal "alignment" (.int 64)) (.seq (.assignLocal "alloc_size" (.binop .sub (.binop .add (.binop .mul (.var "new_size") (.opaque "sizeof_struct__qsbr_pad" [])) (.var "alignment")) (.int 1))) (.seq (.callAssign "raw" "PyMem_RawCalloc" [(.int 1), (.var "alloc_size")]) (.seq (.ifElse (.binop .eq (.var "raw") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "array" (.binop .band (.binop .add (.var "raw") (.binop .sub (.var "alignment") (.int 1))) (.unop .bnot (.binop .sub (.var "alignment") (.int 1))))) (.seq (.assignLocal "old_raw" (.field (.var "shared") "array_raw")) (.seq (.ifElse (.binop .ne (.field (.var "shared") "array") (.int 0)) (.exprStmt (.call "memcpy" [(.var "array"), (.field (.var "shared") "array"), (.binop .mul (.field (.var "shared") "size") (.opaque "sizeof_" []))])) .nop) (.seq (.assignField (.var "shared") "array" (.var "array")) (.seq (.assignField (.var "shared") "array_raw" (.var "raw")) (.seq (.assignField (.var "shared") "size" (.var "new_size")) (.seq (.assignField (.var "shared") "freelist" (.int 0)) (.seq (.exprStmt (.call "initialize_new_array" [(.var "shared")])) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "old_raw")])) (.ret (.int 0))))))))))))))))) }

def c_Python_qsbr_c_grow_thread_array_L81_spec : Prop :=
  ∀ (h : CHeap) (o_shared : Nat),
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (evalBinOp .sub (evalBinOp .add (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_struct__qsbr_pad" [])) (CVal.int 64)) (CVal.int 1))] h; (((evalBinOp .lt (evalBinOp .mul (h.fields o_shared "size") (CVal.int 2)) (CVal.int 8))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_qsbr_c_grow_thread_array_L81_fn [(CVal.ptr o_shared)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (evalBinOp .sub (evalBinOp .add (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_struct__qsbr_pad" [])) (CVal.int 64)) (CVal.int 1))] h; (((evalBinOp .lt (evalBinOp .mul (h.fields o_shared "size") (CVal.int 2)) (CVal.int 8))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_shared "array") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_qsbr_c_grow_thread_array_L81_fn [(CVal.ptr o_shared)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (evalBinOp .sub (evalBinOp .add (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_struct__qsbr_pad" [])) (CVal.int 64)) (CVal.int 1))] h; (((evalBinOp .lt (evalBinOp .mul (h.fields o_shared "size") (CVal.int 2)) (CVal.int 8))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_shared "array") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_qsbr_c_grow_thread_array_L81_fn [(CVal.ptr o_shared)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (evalBinOp .sub (evalBinOp .add (evalBinOp .mul (evalBinOp .mul (h.fields o_shared "size") (CVal.int 2)) (CVal.opaque "sizeof_struct__qsbr_pad" [])) (CVal.int 64)) (CVal.int 1))] h; (((evalBinOp .lt (evalBinOp .mul (h.fields o_shared "size") (CVal.int 2)) (CVal.int 8))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_qsbr_c_grow_thread_array_L81_fn [(CVal.ptr o_shared)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (evalBinOp .sub (evalBinOp .add (evalBinOp .mul (evalBinOp .mul (h.fields o_shared "size") (CVal.int 2)) (CVal.opaque "sizeof_struct__qsbr_pad" [])) (CVal.int 64)) (CVal.int 1))] h; (((evalBinOp .lt (evalBinOp .mul (h.fields o_shared "size") (CVal.int 2)) (CVal.int 8))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_shared "array") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_qsbr_c_grow_thread_array_L81_fn [(CVal.ptr o_shared)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (evalBinOp .sub (evalBinOp .add (evalBinOp .mul (evalBinOp .mul (h.fields o_shared "size") (CVal.int 2)) (CVal.opaque "sizeof_struct__qsbr_pad" [])) (CVal.int 64)) (CVal.int 1))] h; (((evalBinOp .lt (evalBinOp .mul (h.fields o_shared "size") (CVal.int 2)) (CVal.int 8))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_shared "array") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_qsbr_c_grow_thread_array_L81_fn [(CVal.ptr o_shared)] h = (CVal.int 0))))

theorem c_Python_qsbr_c_grow_thread_array_L81_thm : c_Python_qsbr_c_grow_thread_array_L81_spec := by unfold c_Python_qsbr_c_grow_thread_array_L81_spec c_Python_qsbr_c_grow_thread_array_L81_fn; c_wp_loop

/-- Mirror of `Python/qsbr.c:192-218` (`_Py_qsbr_reserve`). -/
def c_Python_qsbr_c__Py_qsbr_reserve_L192_fn : CFunc :=
  { name := "_Py_qsbr_reserve"
    pyFile := "Python/qsbr.c"
    lineStart := 192
    lineEnd := 218
    params := ["interp"]
    body := (.seq (.assignLocal "shared" (.unop .addr (.field (.var "interp") "qsbr"))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "shared") "mutex"))])) (.seq (.callAssign "qsbr" "qsbr_allocate" [(.var "shared")]) (.seq (.ifElse (.binop .eq (.var "qsbr") (.int 0)) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.ifElse (.binop .eq (.call "grow_thread_array" [(.var "shared")]) (.int 0)) (.callAssign "qsbr" "qsbr_allocate" [(.var "shared")]) .nop) (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])))) .nop) (.seq (.assignLocal "index" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .ne (.var "qsbr") (.int 0)) (.assignLocal "index" (.binop .sub (.var "qsbr") (.field (.var "shared") "array"))) .nop) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "shared") "mutex"))])) (.ret (.var "index"))))))))) }

def c_Python_qsbr_c__Py_qsbr_reserve_L192_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (h.fields o_interp "qsbr")) "mutex"))] h; let s_2 := defaultCEnv "qsbr_allocate" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_1.2; let s_3 := defaultCEnv "_PyEval_StopTheWorld" [(CVal.ptr o_interp)] s_2.2; let s_4 := defaultCEnv "grow_thread_array" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_3.2; let s_5 := defaultCEnv "qsbr_allocate" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_4.2; let s_6 := defaultCEnv "_PyEval_StartTheWorld" [(CVal.ptr o_interp)] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_qsbr_c__Py_qsbr_reserve_L192_fn [(CVal.ptr o_interp)] h = (evalBinOp .sub s_5.1 (fieldVal s_6.2 (evalUnOp .addr (h.fields o_interp "qsbr")) "array"))))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (h.fields o_interp "qsbr")) "mutex"))] h; let s_2 := defaultCEnv "qsbr_allocate" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_1.2; let s_3 := defaultCEnv "_PyEval_StopTheWorld" [(CVal.ptr o_interp)] s_2.2; let s_4 := defaultCEnv "grow_thread_array" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_3.2; let s_5 := defaultCEnv "qsbr_allocate" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_qsbr_c__Py_qsbr_reserve_L192_fn [(CVal.ptr o_interp)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (h.fields o_interp "qsbr")) "mutex"))] h; let s_2 := defaultCEnv "qsbr_allocate" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_1.2; let s_3 := defaultCEnv "_PyEval_StopTheWorld" [(CVal.ptr o_interp)] s_2.2; let s_4 := defaultCEnv "grow_thread_array" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_3.2; let s_5 := defaultCEnv "_PyEval_StartTheWorld" [(CVal.ptr o_interp)] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_qsbr_c__Py_qsbr_reserve_L192_fn [(CVal.ptr o_interp)] h = (evalBinOp .sub s_2.1 (fieldVal s_5.2 (evalUnOp .addr (h.fields o_interp "qsbr")) "array"))))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (h.fields o_interp "qsbr")) "mutex"))] h; let s_2 := defaultCEnv "qsbr_allocate" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_1.2; let s_3 := defaultCEnv "_PyEval_StopTheWorld" [(CVal.ptr o_interp)] s_2.2; let s_4 := defaultCEnv "grow_thread_array" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_qsbr_c__Py_qsbr_reserve_L192_fn [(CVal.ptr o_interp)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (h.fields o_interp "qsbr")) "mutex"))] h; let s_2 := defaultCEnv "qsbr_allocate" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_qsbr_c__Py_qsbr_reserve_L192_fn [(CVal.ptr o_interp)] h = (evalBinOp .sub s_2.1 (fieldVal s_2.2 (evalUnOp .addr (h.fields o_interp "qsbr")) "array"))))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (h.fields o_interp "qsbr")) "mutex"))] h; let s_2 := defaultCEnv "qsbr_allocate" [(evalUnOp .addr (h.fields o_interp "qsbr"))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_qsbr_c__Py_qsbr_reserve_L192_fn [(CVal.ptr o_interp)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_qsbr_c__Py_qsbr_reserve_L192_thm : c_Python_qsbr_c__Py_qsbr_reserve_L192_spec := by unfold c_Python_qsbr_c__Py_qsbr_reserve_L192_spec c_Python_qsbr_c__Py_qsbr_reserve_L192_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-datetimemodule-c-make-freplacement-L1863"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["make_freplacement"]
    statement := "make_freplacement satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_datetimemodule.c:1863-1874"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_make_freplacement_L1863_spec
    thm := some ``c_Modules__datetimemodule_c_make_freplacement_L1863_thm },
  { id := "c-wp-Objects-genobject-c-cr-getstate-L1319"
    pyFile := "Objects/genobject.c"
    pyFns := ["cr_getstate"]
    statement := "cr_getstate satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1319-1336"
    status := .proven
    prop := ``c_Objects_genobject_c_cr_getstate_L1319_spec
    thm := some ``c_Objects_genobject_c_cr_getstate_L1319_thm },
  { id := "c-wp-Objects-genobject-c-PyCoro-New-L1573"
    pyFile := "Objects/genobject.c"
    pyFns := ["PyCoro_New"]
    statement := "PyCoro_New satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/genobject.c:1573-1595"
    status := .proven
    prop := ``c_Objects_genobject_c_PyCoro_New_L1573_spec
    thm := some ``c_Objects_genobject_c_PyCoro_New_L1573_thm },
  { id := "c-wp-Objects-genobject-c-ag-getstate-L1768"
    pyFile := "Objects/genobject.c"
    pyFns := ["ag_getstate"]
    statement := "ag_getstate satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:1768-1785"
    status := .proven
    prop := ``c_Objects_genobject_c_ag_getstate_L1768_spec
    thm := some ``c_Objects_genobject_c_ag_getstate_L1768_thm },
  { id := "c-wp-Objects-methodobject-c-meth-repr-L303"
    pyFile := "Objects/methodobject.c"
    pyFns := ["meth_repr"]
    statement := "meth_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/methodobject.c:303-315"
    status := .proven
    prop := ``c_Objects_methodobject_c_meth_repr_L303_spec
    thm := some ``c_Objects_methodobject_c_meth_repr_L303_thm },
  { id := "c-wp-Objects-methodobject-c-cfunction-vectorcall-FASTCALL-L436"
    pyFile := "Objects/methodobject.c"
    pyFns := ["cfunction_vectorcall_FASTCALL"]
    statement := "cfunction_vectorcall_FASTCALL satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/methodobject.c:436-452"
    status := .proven
    prop := ``c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_spec
    thm := some ``c_Objects_methodobject_c_cfunction_vectorcall_FASTCALL_L436_thm },
  { id := "c-wp-Objects-methodobject-c-cfunction-vectorcall-NOARGS-L487"
    pyFile := "Objects/methodobject.c"
    pyFns := ["cfunction_vectorcall_NOARGS"]
    statement := "cfunction_vectorcall_NOARGS satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/methodobject.c:487-512"
    status := .proven
    prop := ``c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_spec
    thm := some ``c_Objects_methodobject_c_cfunction_vectorcall_NOARGS_L487_thm },
  { id := "c-wp-Objects-methodobject-c-cfunction-vectorcall-O-L515"
    pyFile := "Objects/methodobject.c"
    pyFns := ["cfunction_vectorcall_O"]
    statement := "cfunction_vectorcall_O satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/methodobject.c:515-540"
    status := .proven
    prop := ``c_Objects_methodobject_c_cfunction_vectorcall_O_L515_spec
    thm := some ``c_Objects_methodobject_c_cfunction_vectorcall_O_L515_thm },
  { id := "c-wp-Objects-classobject-c-PyMethod-New-L65"
    pyFile := "Objects/classobject.c"
    pyFns := ["PyMethod_New"]
    statement := "PyMethod_New satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/classobject.c:65-84"
    status := .proven
    prop := ``c_Objects_classobject_c_PyMethod_New_L65_spec
    thm := some ``c_Objects_classobject_c_PyMethod_New_L65_thm },
  { id := "c-wp-Objects-classobject-c-method-repr-L253"
    pyFile := "Objects/classobject.c"
    pyFns := ["method_repr"]
    statement := "method_repr satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/classobject.c:253-278"
    status := .proven
    prop := ``c_Objects_classobject_c_method_repr_L253_spec
    thm := some ``c_Objects_classobject_c_method_repr_L253_thm },
  { id := "c-wp-Objects-classobject-c-instancemethod-richcompare-L444"
    pyFile := "Objects/classobject.c"
    pyFns := ["instancemethod_richcompare"]
    statement := "instancemethod_richcompare satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/classobject.c:444-466"
    status := .proven
    prop := ``c_Objects_classobject_c_instancemethod_richcompare_L444_spec
    thm := some ``c_Objects_classobject_c_instancemethod_richcompare_L444_thm },
  { id := "c-wp-Objects-classobject-c-instancemethod-repr-L469"
    pyFile := "Objects/classobject.c"
    pyFns := ["instancemethod_repr"]
    statement := "instancemethod_repr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/classobject.c:469-492"
    status := .proven
    prop := ``c_Objects_classobject_c_instancemethod_repr_L469_spec
    thm := some ``c_Objects_classobject_c_instancemethod_repr_L469_thm },
  { id := "c-wp-Objects-genobject-c-gen-getstate-L934"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_getstate"]
    statement := "gen_getstate satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/genobject.c:934-951"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_getstate_L934_spec
    thm := some ``c_Objects_genobject_c_gen_getstate_L934_thm },
  { id := "c-wp-Objects-genobject-c-gen-new-with-qualname-L1165"
    pyFile := "Objects/genobject.c"
    pyFns := ["gen_new_with_qualname"]
    statement := "gen_new_with_qualname satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/genobject.c:1165-1199"
    status := .proven
    prop := ``c_Objects_genobject_c_gen_new_with_qualname_L1165_spec
    thm := some ``c_Objects_genobject_c_gen_new_with_qualname_L1165_thm },
  { id := "c-wp-Objects-methodobject-c-cfunction-call-L544"
    pyFile := "Objects/methodobject.c"
    pyFns := ["cfunction_call"]
    statement := "cfunction_call satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/methodobject.c:544-578"
    status := .proven
    prop := ``c_Objects_methodobject_c_cfunction_call_L544_spec
    thm := some ``c_Objects_methodobject_c_cfunction_call_L544_thm },
  { id := "c-wp-Objects-templateobject-c-templateiter-next-L19"
    pyFile := "Objects/templateobject.c"
    pyFns := ["templateiter_next"]
    statement := "templateiter_next satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/templateobject.c:19-39"
    status := .proven
    prop := ``c_Objects_templateobject_c_templateiter_next_L19_spec
    thm := some ``c_Objects_templateobject_c_templateiter_next_L19_thm },
  { id := "c-wp-Objects-templateobject-c-template-iter-L222"
    pyFile := "Objects/templateobject.c"
    pyFns := ["template_iter"]
    statement := "template_iter satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/templateobject.c:222-250"
    status := .proven
    prop := ``c_Objects_templateobject_c_template_iter_L222_spec
    thm := some ``c_Objects_templateobject_c_template_iter_L222_thm },
  { id := "c-wp-Objects-templateobject-c-template-strings-concat-L253"
    pyFile := "Objects/templateobject.c"
    pyFns := ["template_strings_concat"]
    statement := "template_strings_concat satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/templateobject.c:253-281"
    status := .proven
    prop := ``c_Objects_templateobject_c_template_strings_concat_L253_spec
    thm := some ``c_Objects_templateobject_c_template_strings_concat_L253_thm },
  { id := "c-wp-Objects-templateobject-c-template-concat-templates-L284"
    pyFile := "Objects/templateobject.c"
    pyFns := ["template_concat_templates"]
    statement := "template_concat_templates satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/templateobject.c:284-301"
    status := .proven
    prop := ``c_Objects_templateobject_c_template_concat_templates_L284_spec
    thm := some ``c_Objects_templateobject_c_template_concat_templates_L284_thm },
  { id := "c-wp-Objects-templateobject-c-template-values-get-L317"
    pyFile := "Objects/templateobject.c"
    pyFns := ["template_values_get"]
    statement := "template_values_get satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/templateobject.c:317-333"
    status := .proven
    prop := ``c_Objects_templateobject_c_template_values_get_L317_spec
    thm := some ``c_Objects_templateobject_c_template_values_get_L317_thm },
  { id := "c-wp-Objects-templateobject-c-template-reduce-L352"
    pyFile := "Objects/templateobject.c"
    pyFns := ["template_reduce"]
    statement := "template_reduce satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/templateobject.c:352-372"
    status := .proven
    prop := ``c_Objects_templateobject_c_template_reduce_L352_spec
    thm := some ``c_Objects_templateobject_c_template_reduce_L352_thm },
  { id := "c-wp-Python-qsbr-c-Py-qsbr-after-fork-L275"
    pyFile := "Python/qsbr.c"
    pyFns := ["_Py_qsbr_after_fork"]
    statement := "_Py_qsbr_after_fork satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/qsbr.c:275-291"
    status := .proven
    prop := ``c_Python_qsbr_c__Py_qsbr_after_fork_L275_spec
    thm := some ``c_Python_qsbr_c__Py_qsbr_after_fork_L275_thm },
  { id := "c-wp-Modules-io-iobase-c-io-IOBase-close-impl-L270"
    pyFile := "Modules/_io/iobase.c"
    pyFns := ["_io__IOBase_close_impl"]
    statement := "_io__IOBase_close_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/iobase.c:270-291"
    status := .proven
    prop := ``c_Modules__io_iobase_c__io__IOBase_close_impl_L270_spec
    thm := some ``c_Modules__io_iobase_c__io__IOBase_close_impl_L270_thm },
  { id := "c-wp-Objects-complexobject-c-Py-c-pow-L310"
    pyFile := "Objects/complexobject.c"
    pyFns := ["_Py_c_pow"]
    statement := "_Py_c_pow satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/complexobject.c:310-339"
    status := .proven
    prop := ``c_Objects_complexobject_c__Py_c_pow_L310_spec
    thm := some ``c_Objects_complexobject_c__Py_c_pow_L310_thm },
  { id := "c-wp-Objects-complexobject-c-complex-from-number-impl-L1330"
    pyFile := "Objects/complexobject.c"
    pyFns := ["complex_from_number_impl"]
    statement := "complex_from_number_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/complexobject.c:1330-1346"
    status := .proven
    prop := ``c_Objects_complexobject_c_complex_from_number_impl_L1330_spec
    thm := some ``c_Objects_complexobject_c_complex_from_number_impl_L1330_thm },
  { id := "c-wp-Objects-fileobject-c-Py-UniversalNewlineFgetsWithSize-L231"
    pyFile := "Objects/fileobject.c"
    pyFns := ["_Py_UniversalNewlineFgetsWithSize"]
    statement := "_Py_UniversalNewlineFgetsWithSize satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Objects/fileobject.c:231-262"
    status := .proven
    prop := ``c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_spec
    thm := some ``c_Objects_fileobject_c__Py_UniversalNewlineFgetsWithSize_L231_thm },
  { id := "c-wp-Objects-fileobject-c-PyFile-OpenCodeObject-L501"
    pyFile := "Objects/fileobject.c"
    pyFns := ["PyFile_OpenCodeObject"]
    statement := "PyFile_OpenCodeObject satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/fileobject.c:501-523"
    status := .proven
    prop := ``c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_spec
    thm := some ``c_Objects_fileobject_c_PyFile_OpenCodeObject_L501_thm },
  { id := "c-wp-Python-warnings-c-PyErr-WarnExplicitObject-L1481"
    pyFile := "Python/_warnings.c"
    pyFns := ["PyErr_WarnExplicitObject"]
    statement := "PyErr_WarnExplicitObject satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/_warnings.c:1481-1501"
    status := .proven
    prop := ``c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_spec
    thm := some ``c_Python__warnings_c_PyErr_WarnExplicitObject_L1481_thm },
  { id := "c-wp-Python-warnings-c-PyErr-WarnExplicit-L1504"
    pyFile := "Python/_warnings.c"
    pyFns := ["PyErr_WarnExplicit"]
    statement := "PyErr_WarnExplicit satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/_warnings.c:1504-1533"
    status := .proven
    prop := ``c_Python__warnings_c_PyErr_WarnExplicit_L1504_spec
    thm := some ``c_Python__warnings_c_PyErr_WarnExplicit_L1504_thm },
  { id := "c-wp-Python-pathconfig-c-PyPathConfig-ClearGlobal-L55"
    pyFile := "Python/pathconfig.c"
    pyFns := ["_PyPathConfig_ClearGlobal"]
    statement := "_PyPathConfig_ClearGlobal satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pathconfig.c:55-74"
    status := .proven
    prop := ``c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_spec
    thm := some ``c_Python_pathconfig_c__PyPathConfig_ClearGlobal_L55_thm },
  { id := "c-wp-Python-pathconfig-c-Py-SetPythonHome-L240"
    pyFile := "Python/pathconfig.c"
    pyFns := ["Py_SetPythonHome"]
    statement := "Py_SetPythonHome satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pathconfig.c:240-254"
    status := .proven
    prop := ``c_Python_pathconfig_c_Py_SetPythonHome_L240_spec
    thm := some ``c_Python_pathconfig_c_Py_SetPythonHome_L240_thm },
  { id := "c-wp-Python-pathconfig-c-Py-SetProgramName-L258"
    pyFile := "Python/pathconfig.c"
    pyFns := ["Py_SetProgramName"]
    statement := "Py_SetProgramName satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pathconfig.c:258-272"
    status := .proven
    prop := ``c_Python_pathconfig_c_Py_SetProgramName_L258_spec
    thm := some ``c_Python_pathconfig_c_Py_SetProgramName_L258_thm },
  { id := "c-wp-Python-qsbr-c-initialize-new-array-L62"
    pyFile := "Python/qsbr.c"
    pyFns := ["initialize_new_array"]
    statement := "initialize_new_array satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/qsbr.c:62-77"
    status := .proven
    prop := ``c_Python_qsbr_c_initialize_new_array_L62_spec
    thm := some ``c_Python_qsbr_c_initialize_new_array_L62_thm },
  { id := "c-wp-Python-qsbr-c-grow-thread-array-L81"
    pyFile := "Python/qsbr.c"
    pyFns := ["grow_thread_array"]
    statement := "grow_thread_array satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/qsbr.c:81-112"
    status := .proven
    prop := ``c_Python_qsbr_c_grow_thread_array_L81_spec
    thm := some ``c_Python_qsbr_c_grow_thread_array_L81_thm },
  { id := "c-wp-Python-qsbr-c-Py-qsbr-reserve-L192"
    pyFile := "Python/qsbr.c"
    pyFns := ["_Py_qsbr_reserve"]
    statement := "_Py_qsbr_reserve satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/qsbr.c:192-218"
    status := .proven
    prop := ``c_Python_qsbr_c__Py_qsbr_reserve_L192_spec
    thm := some ``c_Python_qsbr_c__Py_qsbr_reserve_L192_thm }
]

end PyLean.CWP.CWave28b
