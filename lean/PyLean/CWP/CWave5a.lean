import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave5a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_remote_debugging/threads.c:876-884` (`_Py_RemoteDebug_ResumeAllThreads`). -/
def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_fn : CFunc :=
  { name := "_Py_RemoteDebug_ResumeAllThreads"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 876
    lineEnd := 884
    params := ["unwinder", "st"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "st") "tids") (.int 0)) (.binop .eq (.field (.var "st") "count") (.int 0))) (.ret .void) .nop) (.seq (.exprStmt (.call "detach_threads" [(.var "st"), (.field (.var "st") "count")])) (.seq (.assignField (.var "st") "tids" (.int 0)) (.assignField (.var "st") "count" (.int 0))))) }

def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_spec : Prop :=
  ∀ (h : CHeap) (a_unwinder : CVal) (o_st : Nat),
    (((evalBinOp .or (evalBinOp .eq (h.fields o_st "tids") (.int 0)) (evalBinOp .eq (h.fields o_st "count") (.int 0)))).truthy = true → (callCFuncRet c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_fn [a_unwinder, (.ptr o_st)] h = .void)) ∧
    (((evalBinOp .or (evalBinOp .eq (h.fields o_st "tids") (.int 0)) (evalBinOp .eq (h.fields o_st "count") (.int 0)))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_fn [a_unwinder, (.ptr o_st)] h).fields = ((((defaultCEnv "detach_threads" [(.ptr o_st), (h.fields o_st "count")] h).2.setField o_st "tids" (.int 0)).setField o_st "count" (.int 0))).fields ∧ (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_fn [a_unwinder, (.ptr o_st)] h).exc = ((((defaultCEnv "detach_threads" [(.ptr o_st), (h.fields o_st "count")] h).2.setField o_st "tids" (.int 0)).setField o_st "count" (.int 0))).exc))

theorem c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_thm : c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_spec := by unfold c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_spec c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/threads.c:972-976` (`_Py_RemoteDebug_InitThreadsState`). -/
def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_fn : CFunc :=
  { name := "_Py_RemoteDebug_InitThreadsState"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 972
    lineEnd := 976
    params := ["unwinder", "st"]
    body := (.seq (.assignField (.var "st") "tids" (.int 0)) (.assignField (.var "st") "count" (.int 0))) }

def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_spec : Prop :=
  ∀ (h : CHeap) (a_unwinder : CVal) (o_st : Nat),
    (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_fn [a_unwinder, (.ptr o_st)] h).fields o_st "tids" = (.int 0) ∧
    (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_fn [a_unwinder, (.ptr o_st)] h).fields o_st "count" = (.int 0) ∧
    (∀ f' : String, f' ≠ "count" → f' ≠ "tids" → (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_fn [a_unwinder, (.ptr o_st)] h).fields o_st f' = h.fields o_st f')

theorem c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_thm : c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_spec := by unfold c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_spec c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/threads.c:1022-1044` (`_Py_RemoteDebug_ResumeAllThreads`). -/
def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_fn : CFunc :=
  { name := "_Py_RemoteDebug_ResumeAllThreads"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 1022
    lineEnd := 1044
    params := ["unwinder", "st"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "st") "tids") (.int 0)) (.binop .eq (.field (.var "st") "count") (.int 0))) (.ret .void) .nop) (.seq (.exprStmt (.call "detach_threads" [(.var "st"), (.field (.var "st") "count")])) (.seq (.assignField (.var "st") "tids" (.int 0)) (.assignField (.var "st") "count" (.int 0))))) }

def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_spec : Prop :=
  ∀ (h : CHeap) (a_unwinder : CVal) (o_st : Nat),
    (((evalBinOp .or (evalBinOp .eq (h.fields o_st "tids") (.int 0)) (evalBinOp .eq (h.fields o_st "count") (.int 0)))).truthy = true → (callCFuncRet c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_fn [a_unwinder, (.ptr o_st)] h = .void)) ∧
    (((evalBinOp .or (evalBinOp .eq (h.fields o_st "tids") (.int 0)) (evalBinOp .eq (h.fields o_st "count") (.int 0)))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_fn [a_unwinder, (.ptr o_st)] h).fields = ((((defaultCEnv "detach_threads" [(.ptr o_st), (h.fields o_st "count")] h).2.setField o_st "tids" (.int 0)).setField o_st "count" (.int 0))).fields ∧ (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_fn [a_unwinder, (.ptr o_st)] h).exc = ((((defaultCEnv "detach_threads" [(.ptr o_st), (h.fields o_st "count")] h).2.setField o_st "tids" (.int 0)).setField o_st "count" (.int 0))).exc))

theorem c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_thm : c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_spec := by unfold c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_spec c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/threads.c:1049-1053` (`_Py_RemoteDebug_InitThreadsState`). -/
def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_fn : CFunc :=
  { name := "_Py_RemoteDebug_InitThreadsState"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 1049
    lineEnd := 1053
    params := ["unwinder", "st"]
    body := (.seq (.assignField (.var "st") "tids" (.int 0)) (.assignField (.var "st") "count" (.int 0))) }

def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_spec : Prop :=
  ∀ (h : CHeap) (a_unwinder : CVal) (o_st : Nat),
    (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_fn [a_unwinder, (.ptr o_st)] h).fields o_st "tids" = (.int 0) ∧
    (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_fn [a_unwinder, (.ptr o_st)] h).fields o_st "count" = (.int 0) ∧
    (∀ f' : String, f' ≠ "count" → f' ≠ "tids" → (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_fn [a_unwinder, (.ptr o_st)] h).fields o_st f' = h.fields o_st f')

theorem c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_thm : c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_spec := by unfold c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_spec c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/threads.c:1064-1068` (`_Py_RemoteDebug_ResumeAllThreads`). -/
def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_fn : CFunc :=
  { name := "_Py_RemoteDebug_ResumeAllThreads"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 1064
    lineEnd := 1068
    params := ["unwinder", "st"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "st") "tids") (.int 0)) (.binop .eq (.field (.var "st") "count") (.int 0))) (.ret .void) .nop) (.seq (.exprStmt (.call "detach_threads" [(.var "st"), (.field (.var "st") "count")])) (.seq (.assignField (.var "st") "tids" (.int 0)) (.assignField (.var "st") "count" (.int 0))))) }

def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_spec : Prop :=
  ∀ (h : CHeap) (a_unwinder : CVal) (o_st : Nat),
    (((evalBinOp .or (evalBinOp .eq (h.fields o_st "tids") (.int 0)) (evalBinOp .eq (h.fields o_st "count") (.int 0)))).truthy = true → (callCFuncRet c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_fn [a_unwinder, (.ptr o_st)] h = .void)) ∧
    (((evalBinOp .or (evalBinOp .eq (h.fields o_st "tids") (.int 0)) (evalBinOp .eq (h.fields o_st "count") (.int 0)))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_fn [a_unwinder, (.ptr o_st)] h).fields = ((((defaultCEnv "detach_threads" [(.ptr o_st), (h.fields o_st "count")] h).2.setField o_st "tids" (.int 0)).setField o_st "count" (.int 0))).fields ∧ (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_fn [a_unwinder, (.ptr o_st)] h).exc = ((((defaultCEnv "detach_threads" [(.ptr o_st), (h.fields o_st "count")] h).2.setField o_st "tids" (.int 0)).setField o_st "count" (.int 0))).exc))

theorem c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_thm : c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_spec := by unfold c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_spec c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_fn; c_wp

/-- Mirror of `Objects/classobject.c:26-33` (`PyMethod_Function`). -/
def c_Objects_classobject_c_PyMethod_Function_L26_fn : CFunc :=
  { name := "PyMethod_Function"
    pyFile := "Objects/classobject.c"
    lineStart := 26
    lineEnd := 33
    params := ["im"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "im"), (.unop .addr (.var "PyMethod_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/classobject.c"), (.int 29)])) (.ret (.int 0))) .nop) (.ret (.field (.var "im") "im_func"))) }

def c_Objects_classobject_c_PyMethod_Function_L26_spec : Prop :=
  ∀ (h : CHeap) (o_im : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_im), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_classobject_c_PyMethod_Function_L26_fn [(.ptr o_im)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_im), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_classobject_c_PyMethod_Function_L26_fn [(.ptr o_im)] h = ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_im), (evalUnOp .addr .null)] h).2.fields o_im "im_func")))

theorem c_Objects_classobject_c_PyMethod_Function_L26_thm : c_Objects_classobject_c_PyMethod_Function_L26_spec := by unfold c_Objects_classobject_c_PyMethod_Function_L26_spec c_Objects_classobject_c_PyMethod_Function_L26_fn; c_wp

/-- Mirror of `Objects/classobject.c:36-43` (`PyMethod_Self`). -/
def c_Objects_classobject_c_PyMethod_Self_L36_fn : CFunc :=
  { name := "PyMethod_Self"
    pyFile := "Objects/classobject.c"
    lineStart := 36
    lineEnd := 43
    params := ["im"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "im"), (.unop .addr (.var "PyMethod_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/classobject.c"), (.int 39)])) (.ret (.int 0))) .nop) (.ret (.field (.var "im") "im_self"))) }

def c_Objects_classobject_c_PyMethod_Self_L36_spec : Prop :=
  ∀ (h : CHeap) (o_im : Nat),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_im), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_classobject_c_PyMethod_Self_L36_fn [(.ptr o_im)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_im), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_classobject_c_PyMethod_Self_L36_fn [(.ptr o_im)] h = ((defaultCEnv "_Py_IS_TYPE_impl" [(.ptr o_im), (evalUnOp .addr .null)] h).2.fields o_im "im_self")))

theorem c_Objects_classobject_c_PyMethod_Self_L36_thm : c_Objects_classobject_c_PyMethod_Self_L36_spec := by unfold c_Objects_classobject_c_PyMethod_Self_L36_spec c_Objects_classobject_c_PyMethod_Self_L36_fn; c_wp

/-- Mirror of `Objects/classobject.c:47-56` (`method_vectorcall`). -/
def c_Objects_classobject_c_method_vectorcall_L47_fn : CFunc :=
  { name := "method_vectorcall"
    pyFile := "Objects/classobject.c"
    lineStart := 47
    lineEnd := 56
    params := ["method", "args", "nargsf", "kwnames"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "self" "PyMethod_GET_SELF" [(.var "method")]) (.seq (.callAssign "func" "PyMethod_GET_FUNCTION" [(.var "method")]) (.ret (.call "_PyObject_VectorcallPrepend" [(.var "tstate"), (.var "func"), (.var "self"), (.var "args"), (.var "nargsf"), (.var "kwnames")])))))) }

def c_Objects_classobject_c_method_vectorcall_L47_spec : Prop :=
  ∀ (h : CHeap) (a_method : CVal) (a_args : CVal) (a_nargsf : CVal) (a_kwnames : CVal),
    callCFuncRet c_Objects_classobject_c_method_vectorcall_L47_fn [a_method, a_args, a_nargsf, a_kwnames] h = (defaultCEnv "_PyObject_VectorcallPrepend" [(defaultCEnv "_PyThreadState_GET" [] h).1, (defaultCEnv "PyMethod_GET_FUNCTION" [a_method] (defaultCEnv "PyMethod_GET_SELF" [a_method] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1, (defaultCEnv "PyMethod_GET_SELF" [a_method] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_args, a_nargsf, a_kwnames] (defaultCEnv "PyMethod_GET_FUNCTION" [a_method] (defaultCEnv "PyMethod_GET_SELF" [a_method] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1

theorem c_Objects_classobject_c_method_vectorcall_L47_thm : c_Objects_classobject_c_method_vectorcall_L47_spec := by unfold c_Objects_classobject_c_method_vectorcall_L47_spec c_Objects_classobject_c_method_vectorcall_L47_fn; c_wp

/-- Mirror of `Objects/classobject.c:307-311` (`method_descr_get`). -/
def c_Objects_classobject_c_method_descr_get_L307_fn : CFunc :=
  { name := "method_descr_get"
    pyFile := "Objects/classobject.c"
    lineStart := 307
    lineEnd := 311
    params := ["meth", "obj", "cls"]
    body := (.seq (.exprStmt (.call "Py_INCREF" [(.var "meth")])) (.ret (.var "meth"))) }

def c_Objects_classobject_c_method_descr_get_L307_spec : Prop :=
  ∀ (h : CHeap) (a_meth : CVal) (a_obj : CVal) (a_cls : CVal),
    callCFuncRet c_Objects_classobject_c_method_descr_get_L307_fn [a_meth, a_obj, a_cls] h = a_meth

theorem c_Objects_classobject_c_method_descr_get_L307_thm : c_Objects_classobject_c_method_descr_get_L307_spec := by unfold c_Objects_classobject_c_method_descr_get_L307_spec c_Objects_classobject_c_method_descr_get_L307_fn; c_wp

/-- Mirror of `Objects/classobject.c:347-355` (`PyInstanceMethod_New`). -/
def c_Objects_classobject_c_PyInstanceMethod_New_L347_fn : CFunc :=
  { name := "PyInstanceMethod_New"
    pyFile := "Objects/classobject.c"
    lineStart := 347
    lineEnd := 355
    params := ["func"]
    body := (.seq (.callAssign "method" "_PyObject_GC_New" [(.unop .addr (.var "PyInstanceMethod_Type"))]) (.seq (.ifElse (.binop .eq (.var "method") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "method") "func" (.call "_Py_NewRef" [(.var "func")])) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/classobject.c"), (.int 353), (.var "method")])) (.ret (.var "method")))))) }

def c_Objects_classobject_c_PyInstanceMethod_New_L347_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_PyInstanceMethod_New_L347_fn [a_func] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_classobject_c_PyInstanceMethod_New_L347_fn [a_func] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr .null)] h).1))

theorem c_Objects_classobject_c_PyInstanceMethod_New_L347_thm : c_Objects_classobject_c_PyInstanceMethod_New_L347_spec := by unfold c_Objects_classobject_c_PyInstanceMethod_New_L347_spec c_Objects_classobject_c_PyInstanceMethod_New_L347_fn; c_wp

/-- Mirror of `Objects/classobject.c:358-365` (`PyInstanceMethod_Function`). -/
def c_Objects_classobject_c_PyInstanceMethod_Function_L358_fn : CFunc :=
  { name := "PyInstanceMethod_Function"
    pyFile := "Objects/classobject.c"
    lineStart := 358
    lineEnd := 365
    params := ["im"]
    body := (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "im"), (.unop .addr (.var "PyInstanceMethod_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/classobject.c"), (.int 361)])) (.ret (.int 0))) .nop) (.ret (.call "PyInstanceMethod_GET_FUNCTION" [(.var "im")]))) }

def c_Objects_classobject_c_PyInstanceMethod_Function_L358_spec : Prop :=
  ∀ (h : CHeap) (a_im : CVal),
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_im, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_classobject_c_PyInstanceMethod_Function_L358_fn [a_im] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_Py_IS_TYPE_impl" [a_im, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_classobject_c_PyInstanceMethod_Function_L358_fn [a_im] h = (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_im] (defaultCEnv "_Py_IS_TYPE_impl" [a_im, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_classobject_c_PyInstanceMethod_Function_L358_thm : c_Objects_classobject_c_PyInstanceMethod_Function_L358_spec := by unfold c_Objects_classobject_c_PyInstanceMethod_Function_L358_spec c_Objects_classobject_c_PyInstanceMethod_Function_L358_fn; c_wp

/-- Mirror of `Objects/classobject.c:428-431` (`instancemethod_call`). -/
def c_Objects_classobject_c_instancemethod_call_L428_fn : CFunc :=
  { name := "instancemethod_call"
    pyFile := "Objects/classobject.c"
    lineStart := 428
    lineEnd := 431
    params := ["self", "arg", "kw"]
    body := (.ret (.call "PyObject_Call" [(.call "PyInstanceMethod_GET_FUNCTION" [(.var "self")]), (.var "arg"), (.var "kw")])) }

def c_Objects_classobject_c_instancemethod_call_L428_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_arg : CVal) (a_kw : CVal),
    callCFuncRet c_Objects_classobject_c_instancemethod_call_L428_fn [a_self, a_arg, a_kw] h = (defaultCEnv "PyObject_Call" [(defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).1, a_arg, a_kw] (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_self] h).2).1

theorem c_Objects_classobject_c_instancemethod_call_L428_thm : c_Objects_classobject_c_instancemethod_call_L428_spec := by unfold c_Objects_classobject_c_instancemethod_call_L428_spec c_Objects_classobject_c_instancemethod_call_L428_fn; c_wp

/-- Mirror of `Modules/_datetimemodule.c:2414-2434` (`truedivide_timedelta_timedelta`). -/
def c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_fn : CFunc :=
  { name := "truedivide_timedelta_timedelta"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 2414
    lineEnd := 2434
    params := ["left", "right"]
    body := (.seq (.callAssign "pyus_left" "delta_to_microseconds" [(.var "left")]) (.seq (.ifElse (.binop .eq (.var "pyus_left") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "pyus_right" "delta_to_microseconds" [(.var "right")]) (.seq (.ifElse (.binop .eq (.var "pyus_right") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pyus_left")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyNumber_TrueDivide" [(.var "pyus_left"), (.var "pyus_right")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pyus_left")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pyus_right")])) (.ret (.var "result"))))))))) }

def c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_spec : Prop :=
  ∀ (h : CHeap) (a_left : CVal) (a_right : CVal),
    (((evalBinOp .eq (defaultCEnv "delta_to_microseconds" [a_left] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_fn [a_left, a_right] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "delta_to_microseconds" [a_left] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "delta_to_microseconds" [a_right] (defaultCEnv "delta_to_microseconds" [a_left] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_fn [a_left, a_right] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "delta_to_microseconds" [a_left] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "delta_to_microseconds" [a_right] (defaultCEnv "delta_to_microseconds" [a_left] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_fn [a_left, a_right] h = (defaultCEnv "PyNumber_TrueDivide" [(defaultCEnv "delta_to_microseconds" [a_left] h).1, (defaultCEnv "delta_to_microseconds" [a_right] (defaultCEnv "delta_to_microseconds" [a_left] h).2).1] (defaultCEnv "delta_to_microseconds" [a_right] (defaultCEnv "delta_to_microseconds" [a_left] h).2).2).1))

theorem c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_thm : c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_spec := by unfold c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_spec c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_fn; c_wp

/-- Mirror of `Modules/_datetimemodule.c:3032-3053` (`delta_total_seconds`). -/
def c_Modules__datetimemodule_c_delta_total_seconds_L3032_fn : CFunc :=
  { name := "delta_total_seconds"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 3032
    lineEnd := 3053
    params := ["op", "_unused_dummy"]
    body := (.seq (.callAssign "total_microseconds" "delta_to_microseconds" [(.var "op")]) (.seq (.ifElse (.binop .eq (.var "total_microseconds") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "st" "_get_current_state" [(.unop .addr (.var "current_mod"))]) (.seq (.ifElse (.binop .eq (.var "st") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "total_microseconds")])) (.ret (.int 0))) .nop) (.seq (.callAssign "total_seconds" "PyNumber_TrueDivide" [(.var "total_microseconds"), (.field (.var "st") "us_per_second")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "current_mod")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "total_microseconds")])) (.ret (.var "total_seconds"))))))))) }

def c_Modules__datetimemodule_c_delta_total_seconds_L3032_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_dummy : CVal),
    (((evalBinOp .eq (defaultCEnv "delta_to_microseconds" [a_op] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_delta_total_seconds_L3032_fn [a_op, a__unused_dummy] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "delta_to_microseconds" [a_op] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_get_current_state" [(evalUnOp .addr .null)] (defaultCEnv "delta_to_microseconds" [a_op] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_delta_total_seconds_L3032_fn [a_op, a__unused_dummy] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "delta_to_microseconds" [a_op] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_get_current_state" [(evalUnOp .addr .null)] (defaultCEnv "delta_to_microseconds" [a_op] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__datetimemodule_c_delta_total_seconds_L3032_fn [a_op, a__unused_dummy] h = (defaultCEnv "PyNumber_TrueDivide" [(defaultCEnv "delta_to_microseconds" [a_op] h).1, (match (defaultCEnv "_get_current_state" [(evalUnOp .addr .null)] (defaultCEnv "delta_to_microseconds" [a_op] h).2).1 with | CVal.ptr o => (defaultCEnv "_get_current_state" [(evalUnOp .addr .null)] (defaultCEnv "delta_to_microseconds" [a_op] h).2).2.fields o "us_per_second" | v => CVal.opaque "field:us_per_second" [v])] (defaultCEnv "_get_current_state" [(evalUnOp .addr .null)] (defaultCEnv "delta_to_microseconds" [a_op] h).2).2).1))

theorem c_Modules__datetimemodule_c_delta_total_seconds_L3032_thm : c_Modules__datetimemodule_c_delta_total_seconds_L3032_spec := by unfold c_Modules__datetimemodule_c_delta_total_seconds_L3032_spec c_Modules__datetimemodule_c_delta_total_seconds_L3032_fn; c_wp

/-- Mirror of `Modules/_datetimemodule.c:4413-4429` (`timezone_repr`). -/
def c_Modules__datetimemodule_c_timezone_repr_L4413_fn : CFunc :=
  { name := "timezone_repr"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 4413
    lineEnd := 4429
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "type_name" (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_name")) (.seq (.ifElse (.binop .eq (.var "op") (.unop .addr (.var "utc_timezone"))) (.ret (.call "PyUnicode_FromFormat" [(.str "%s.utc"), (.var "type_name")])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "name") (.int 0)) (.ret (.call "PyUnicode_FromFormat" [(.str "%s(%R)"), (.var "type_name"), (.field (.var "self") "offset")])) .nop) (.ret (.call "PyUnicode_FromFormat" [(.str "%s(%R, %R)"), (.var "type_name"), (.field (.var "self") "offset"), (.field (.var "self") "name")])))))) }

def c_Modules__datetimemodule_c_timezone_repr_L4413_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .eq (.ptr o_op) (evalUnOp .addr .null))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_timezone_repr_L4413_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "%s.utc"), (match (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o "tp_name" | v => CVal.opaque "field:tp_name" [v])] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2).1)) ∧
    (((evalBinOp .eq (.ptr o_op) (evalUnOp .addr .null))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "name") (.int 0))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_timezone_repr_L4413_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "%s(%R)"), (match (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o "tp_name" | v => CVal.opaque "field:tp_name" [v]), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "offset")] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2).1)) ∧
    (((evalBinOp .eq (.ptr o_op) (evalUnOp .addr .null))).truthy = false → ((evalBinOp .eq ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "name") (.int 0))).truthy = false → (callCFuncRet c_Modules__datetimemodule_c_timezone_repr_L4413_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "%s(%R, %R)"), (match (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).1 with | CVal.ptr o => (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o "tp_name" | v => CVal.opaque "field:tp_name" [v]), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "offset"), ((defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2.fields o_op "name")] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_op)] h).2).1))

theorem c_Modules__datetimemodule_c_timezone_repr_L4413_thm : c_Modules__datetimemodule_c_timezone_repr_L4413_spec := by unfold c_Modules__datetimemodule_c_timezone_repr_L4413_spec c_Modules__datetimemodule_c_timezone_repr_L4413_fn; c_wp

/-- Mirror of `Modules/_datetimemodule.c:4657-4661` (`time_fold`). -/
def c_Modules__datetimemodule_c_time_fold_L4657_fn : CFunc :=
  { name := "time_fold"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 4657
    lineEnd := 4661
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "fold")]))) }

def c_Modules__datetimemodule_c_time_fold_L4657_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules__datetimemodule_c_time_fold_L4657_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "fold")] h).1

theorem c_Modules__datetimemodule_c_time_fold_L4657_thm : c_Modules__datetimemodule_c_time_fold_L4657_spec := by unfold c_Modules__datetimemodule_c_time_fold_L4657_spec c_Modules__datetimemodule_c_time_fold_L4657_fn; c_wp

/-- Mirror of `Modules/_datetimemodule.c:5434-5438` (`datetime_fold`). -/
def c_Modules__datetimemodule_c_datetime_fold_L5434_fn : CFunc :=
  { name := "datetime_fold"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 5434
    lineEnd := 5438
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "fold")]))) }

def c_Modules__datetimemodule_c_datetime_fold_L5434_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules__datetimemodule_c_datetime_fold_L5434_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "fold")] h).1

theorem c_Modules__datetimemodule_c_datetime_fold_L5434_thm : c_Modules__datetimemodule_c_datetime_fold_L5434_spec := by unfold c_Modules__datetimemodule_c_datetime_fold_L5434_spec c_Modules__datetimemodule_c_datetime_fold_L5434_fn; c_wp

/-- Mirror of `Modules/_datetimemodule.c:5671-5682` (`datetime_from_timestamp`). -/
def c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_fn : CFunc :=
  { name := "datetime_from_timestamp"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 5671
    lineEnd := 5682
    params := ["cls", "f", "timestamp", "tzinfo"]
    body := (.seq (.ifElse (.binop .eq (.call "_PyTime_ObjectToTimeval" [(.var "timestamp"), (.unop .addr (.var "timet")), (.unop .addr (.var "us")), (.var "_PyTime_ROUND_HALF_EVEN")]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ret (.call "datetime_from_timet_and_us" [(.var "cls"), (.var "f"), (.var "timet"), (.var "us"), (.var "tzinfo")]))) }

def c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_f : CVal) (a_timestamp : CVal) (a_tzinfo : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyTime_ObjectToTimeval" [a_timestamp, (evalUnOp .addr .null), (evalUnOp .addr .null), .null] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_fn [a_cls, a_f, a_timestamp, a_tzinfo] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyTime_ObjectToTimeval" [a_timestamp, (evalUnOp .addr .null), (evalUnOp .addr .null), .null] h).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_fn [a_cls, a_f, a_timestamp, a_tzinfo] h = (defaultCEnv "datetime_from_timet_and_us" [a_cls, a_f, .null, .null, a_tzinfo] (defaultCEnv "_PyTime_ObjectToTimeval" [a_timestamp, (evalUnOp .addr .null), (evalUnOp .addr .null), .null] h).2).1))

theorem c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_thm : c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_spec := by unfold c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_spec c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_fn; c_wp

/-- Mirror of `Modules/_datetimemodule.c:5831-5844` (`datetime_datetime_utcfromtimestamp_impl`). -/
def c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_fn : CFunc :=
  { name := "datetime_datetime_utcfromtimestamp_impl"
    pyFile := "Modules/_datetimemodule.c"
    lineStart := 5831
    lineEnd := 5844
    params := ["type", "timestamp"]
    body := (.seq (.ifElse (.call "PyErr_WarnEx" [(.var "PyExc_DeprecationWarning"), (.str "datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in "), (.int 1)]) (.ret (.int 0)) .nop) (.ret (.call "datetime_from_timestamp" [(.var "type"), (.var "_PyTime_gmtime"), (.var "timestamp"), (.unop .addr (.opaque "Py_None" []))]))) }

def c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_timestamp : CVal),
    (((defaultCEnv "PyErr_WarnEx" [.null, (.str "datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in "), (.int 1)] h).1).truthy = true → (callCFuncRet c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_fn [a_type, a_timestamp] h = (.int 0))) ∧
    (((defaultCEnv "PyErr_WarnEx" [.null, (.str "datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in "), (.int 1)] h).1).truthy = false → (callCFuncRet c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_fn [a_type, a_timestamp] h = (defaultCEnv "datetime_from_timestamp" [a_type, .null, a_timestamp, (evalUnOp .addr (.opaque "Py_None" []))] (defaultCEnv "PyErr_WarnEx" [.null, (.str "datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in "), (.int 1)] h).2).1))

theorem c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_thm : c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_spec := by unfold c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_spec c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/threads.c:644-648` (`_Py_RemoteDebug_InitThreadsState`). -/
def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_fn : CFunc :=
  { name := "_Py_RemoteDebug_InitThreadsState"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 644
    lineEnd := 648
    params := ["unwinder", "st"]
    body := (.seq (.assignField (.var "st") "tids" (.int 0)) (.assignField (.var "st") "count" (.int 0))) }

def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_spec : Prop :=
  ∀ (h : CHeap) (a_unwinder : CVal) (o_st : Nat),
    (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_fn [a_unwinder, (.ptr o_st)] h).fields o_st "tids" = (.int 0) ∧
    (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_fn [a_unwinder, (.ptr o_st)] h).fields o_st "count" = (.int 0) ∧
    (∀ f' : String, f' ≠ "count" → f' ≠ "tids" → (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_fn [a_unwinder, (.ptr o_st)] h).fields o_st f' = h.fields o_st f')

theorem c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_thm : c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_spec := by unfold c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_spec c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/threads.c:673-681` (`_Py_RemoteDebug_ResumeAllThreads`). -/
def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_fn : CFunc :=
  { name := "_Py_RemoteDebug_ResumeAllThreads"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 673
    lineEnd := 681
    params := ["unwinder", "st"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "st") "tids") (.int 0)) (.binop .eq (.field (.var "st") "count") (.int 0))) (.ret .void) .nop) (.seq (.exprStmt (.call "detach_threads" [(.var "st"), (.field (.var "st") "count")])) (.seq (.assignField (.var "st") "tids" (.int 0)) (.assignField (.var "st") "count" (.int 0))))) }

def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_spec : Prop :=
  ∀ (h : CHeap) (a_unwinder : CVal) (o_st : Nat),
    (((evalBinOp .or (evalBinOp .eq (h.fields o_st "tids") (.int 0)) (evalBinOp .eq (h.fields o_st "count") (.int 0)))).truthy = true → (callCFuncRet c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_fn [a_unwinder, (.ptr o_st)] h = .void)) ∧
    (((evalBinOp .or (evalBinOp .eq (h.fields o_st "tids") (.int 0)) (evalBinOp .eq (h.fields o_st "count") (.int 0)))).truthy = false → ((callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_fn [a_unwinder, (.ptr o_st)] h).fields = ((((defaultCEnv "detach_threads" [(.ptr o_st), (h.fields o_st "count")] h).2.setField o_st "tids" (.int 0)).setField o_st "count" (.int 0))).fields ∧ (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_fn [a_unwinder, (.ptr o_st)] h).exc = ((((defaultCEnv "detach_threads" [(.ptr o_st), (h.fields o_st "count")] h).2.setField o_st "tids" (.int 0)).setField o_st "count" (.int 0))).exc))

theorem c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_thm : c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_spec := by unfold c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_spec c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/threads.c:686-690` (`_Py_RemoteDebug_InitThreadsState`). -/
def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_fn : CFunc :=
  { name := "_Py_RemoteDebug_InitThreadsState"
    pyFile := "Modules/_remote_debugging/threads.c"
    lineStart := 686
    lineEnd := 690
    params := ["unwinder", "st"]
    body := (.seq (.assignField (.var "st") "tids" (.int 0)) (.assignField (.var "st") "count" (.int 0))) }

def c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_spec : Prop :=
  ∀ (h : CHeap) (a_unwinder : CVal) (o_st : Nat),
    (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_fn [a_unwinder, (.ptr o_st)] h).fields o_st "tids" = (.int 0) ∧
    (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_fn [a_unwinder, (.ptr o_st)] h).fields o_st "count" = (.int 0) ∧
    (∀ f' : String, f' ≠ "count" → f' ≠ "tids" → (callCFuncHeap c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_fn [a_unwinder, (.ptr o_st)] h).fields o_st f' = h.fields o_st f')

theorem c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_thm : c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_spec := by unfold c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_spec c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_fn; c_wp

/-- Mirror of `Python/instruction_sequence.c:232-239` (`_PyInstructionSequence_New`). -/
def c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_fn : CFunc :=
  { name := "_PyInstructionSequence_New"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 232
    lineEnd := 239
    params := []
    body := (.seq (.callAssign "seq" "inst_seq_create" []) (.seq (.ifElse (.binop .eq (.var "seq") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "seq")))) }

def c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "inst_seq_create" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "inst_seq_create" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_fn [] h = (defaultCEnv "inst_seq_create" [] h).1))

theorem c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_thm : c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_spec := by unfold c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_spec c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_fn; c_wp

/-- Mirror of `Python/instruction_sequence.c:249-253` (`inst_seq_new_impl`). -/
def c_Python_instruction_sequence_c_inst_seq_new_impl_L249_fn : CFunc :=
  { name := "inst_seq_new_impl"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 249
    lineEnd := 253
    params := ["type"]
    body := (.ret (.call "inst_seq_create" [])) }

def c_Python_instruction_sequence_c_inst_seq_new_impl_L249_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Python_instruction_sequence_c_inst_seq_new_impl_L249_fn [a_type] h = (defaultCEnv "inst_seq_create" [] h).1

theorem c_Python_instruction_sequence_c_inst_seq_new_impl_L249_thm : c_Python_instruction_sequence_c_inst_seq_new_impl_L249_spec := by unfold c_Python_instruction_sequence_c_inst_seq_new_impl_L249_spec c_Python_instruction_sequence_c_inst_seq_new_impl_L249_fn; c_wp

/-- Mirror of `Python/instruction_sequence.c:289-299` (`InstructionSequenceType_addop_impl`). -/
def c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_fn : CFunc :=
  { name := "InstructionSequenceType_addop_impl"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 289
    lineEnd := 299
    params := ["self", "opcode", "oparg", "lineno", "col_offset", "end_lineno", "end_col_offset"]
    body := (.seq (.assignLocal "loc" (.opaque "init_list" [(.var "lineno"), (.var "col_offset"), (.var "end_lineno"), (.var "end_col_offset")])) (.seq (.ifElse (.binop .lt (.call "_PyInstructionSequence_Addop" [(.var "self"), (.var "opcode"), (.var "oparg"), (.var "loc")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_opcode : CVal) (a_oparg : CVal) (a_lineno : CVal) (a_col_offset : CVal) (a_end_lineno : CVal) (a_end_col_offset : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyInstructionSequence_Addop" [a_self, a_opcode, a_oparg, (.opaque "init_list" [a_lineno, a_col_offset, a_end_lineno, a_end_col_offset])] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_fn [a_self, a_opcode, a_oparg, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyInstructionSequence_Addop" [a_self, a_opcode, a_oparg, (.opaque "init_list" [a_lineno, a_col_offset, a_end_lineno, a_end_col_offset])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_fn [a_self, a_opcode, a_oparg, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset] h = (.opaque "Py_None" [])))

theorem c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_thm : c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_spec := by unfold c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_spec c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_fn; c_wp

/-- Mirror of `Python/instruction_sequence.c:308-313` (`InstructionSequenceType_new_label_impl`). -/
def c_Python_instruction_sequence_c_InstructionSequenceType_new_label_impl_L308_fn : CFunc :=
  { name := "InstructionSequenceType_new_label_impl"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 308
    lineEnd := 313
    params := ["self"]
    body := (.seq (.callAssign "lbl" "_PyInstructionSequence_NewLabel" [(.var "self")]) (.ret (.field (.var "lbl") "id"))) }

def c_Python_instruction_sequence_c_InstructionSequenceType_new_label_impl_L308_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Python_instruction_sequence_c_InstructionSequenceType_new_label_impl_L308_fn [a_self] h = (match (defaultCEnv "_PyInstructionSequence_NewLabel" [a_self] h).1 with | CVal.ptr o => (defaultCEnv "_PyInstructionSequence_NewLabel" [a_self] h).2.fields o "id" | v => CVal.opaque "field:id" [v])

theorem c_Python_instruction_sequence_c_InstructionSequenceType_new_label_impl_L308_thm : c_Python_instruction_sequence_c_InstructionSequenceType_new_label_impl_L308_spec := by unfold c_Python_instruction_sequence_c_InstructionSequenceType_new_label_impl_L308_spec c_Python_instruction_sequence_c_InstructionSequenceType_new_label_impl_L308_fn; c_wp

/-- Mirror of `Python/instruction_sequence.c:324-338` (`InstructionSequenceType_add_nested_impl`). -/
def c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_fn : CFunc :=
  { name := "InstructionSequenceType_add_nested_impl"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 324
    lineEnd := 338
    params := ["self", "nested"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "nested"), (.unop .addr (.var "_PyInstructionSequence_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected an instruction sequence, not %T"), (.call "__cwp_Py_TYPE" [(.var "nested")])])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyInstructionSequence_AddNested" [(.var "self"), (.var "nested")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_nested : Nat),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_nested), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_fn [a_self, (.ptr o_nested)] h).exc.isSome = true ∧ callCFuncRet c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_fn [a_self, (.ptr o_nested)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_nested), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyInstructionSequence_AddNested" [a_self, (.ptr o_nested)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_nested), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_fn [a_self, (.ptr o_nested)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_nested), (evalUnOp .addr .null)] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyInstructionSequence_AddNested" [a_self, (.ptr o_nested)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_nested), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_fn [a_self, (.ptr o_nested)] h = (.opaque "Py_None" [])))

theorem c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_thm : c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_spec := by unfold c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_spec c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_fn; c_wp

/-- Mirror of `Python/instruction_sequence.c:347-354` (`InstructionSequenceType_get_nested_impl`). -/
def c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_fn : CFunc :=
  { name := "InstructionSequenceType_get_nested_impl"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 347
    lineEnd := 354
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "s_nested") (.int 0)) (.ret (.call "PyList_New" [(.int 0)])) .nop) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "s_nested")]))) }

def c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "s_nested") (.int 0))).truthy = true → (callCFuncRet c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_fn [(.ptr o_self)] h = (defaultCEnv "PyList_New" [(.int 0)] h).1)) ∧
    (((evalBinOp .eq (h.fields o_self "s_nested") (.int 0))).truthy = false → (callCFuncRet c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "s_nested")] h).1))

theorem c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_thm : c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_spec := by unfold c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_spec c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:27-32` (`get_module_state`). -/
def c_Modules__bz2module_c_get_module_state_L27_fn : CFunc :=
  { name := "get_module_state"
    pyFile := "Modules/_bz2module.c"
    lineStart := 27
    lineEnd := 32
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules__bz2module_c_get_module_state_L27_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__bz2module_c_get_module_state_L27_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules__bz2module_c_get_module_state_L27_thm : c_Modules__bz2module_c_get_module_state_L27_spec := by unfold c_Modules__bz2module_c_get_module_state_L27_spec c_Modules__bz2module_c_get_module_state_L27_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:37-42` (`find_module_state_by_def`). -/
def c_Modules__bz2module_c_find_module_state_by_def_L37_fn : CFunc :=
  { name := "find_module_state_by_def"
    pyFile := "Modules/_bz2module.c"
    lineStart := 37
    lineEnd := 42
    params := ["type"]
    body := (.seq (.callAssign "module" "PyType_GetModuleByDef" [(.var "type"), (.unop .addr (.var "_bz2module"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "get_module_state" [(.var "module")])))) }

def c_Modules__bz2module_c_find_module_state_by_def_L37_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    callCFuncRet c_Modules__bz2module_c_find_module_state_by_def_L37_fn [a_type] h = (defaultCEnv "get_module_state" [(defaultCEnv "PyType_GetModuleByDef" [a_type, (evalUnOp .addr .null)] h).1] (defaultCEnv "PyType_GetModuleByDef" [a_type, (evalUnOp .addr .null)] h).2).1

theorem c_Modules__bz2module_c_find_module_state_by_def_L37_thm : c_Modules__bz2module_c_find_module_state_by_def_L37_spec := by unfold c_Modules__bz2module_c_find_module_state_by_def_L37_spec c_Modules__bz2module_c_find_module_state_by_def_L37_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:47-56` (`OutputBuffer_InitAndGrow`). -/
def c_Modules__bz2module_c_OutputBuffer_InitAndGrow_L47_fn : CFunc :=
  { name := "OutputBuffer_InitAndGrow"
    pyFile := "Modules/_bz2module.c"
    lineStart := 47
    lineEnd := 56
    params := ["buffer", "max_length", "next_out", "avail_out"]
    body := (.seq (.callAssign "allocated" "_BlocksOutputBuffer_InitAndGrow" [(.var "buffer"), (.var "max_length"), (.var "next_out")]) (.seq (.exprStmt (.var "allocated")) (.ret (.var "allocated")))) }

def c_Modules__bz2module_c_OutputBuffer_InitAndGrow_L47_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_max_length : CVal) (a_next_out : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules__bz2module_c_OutputBuffer_InitAndGrow_L47_fn [a_buffer, a_max_length, a_next_out, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_InitAndGrow" [a_buffer, a_max_length, a_next_out] h).1

theorem c_Modules__bz2module_c_OutputBuffer_InitAndGrow_L47_thm : c_Modules__bz2module_c_OutputBuffer_InitAndGrow_L47_spec := by unfold c_Modules__bz2module_c_OutputBuffer_InitAndGrow_L47_spec c_Modules__bz2module_c_OutputBuffer_InitAndGrow_L47_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:61-70` (`OutputBuffer_Grow`). -/
def c_Modules__bz2module_c_OutputBuffer_Grow_L61_fn : CFunc :=
  { name := "OutputBuffer_Grow"
    pyFile := "Modules/_bz2module.c"
    lineStart := 61
    lineEnd := 70
    params := ["buffer", "next_out", "avail_out"]
    body := (.seq (.callAssign "allocated" "_BlocksOutputBuffer_Grow" [(.var "buffer"), (.var "next_out"), (.unop .deref (.var "avail_out"))]) (.seq (.exprStmt (.var "allocated")) (.ret (.var "allocated")))) }

def c_Modules__bz2module_c_OutputBuffer_Grow_L61_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_next_out : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules__bz2module_c_OutputBuffer_Grow_L61_fn [a_buffer, a_next_out, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_Grow" [a_buffer, a_next_out, (evalUnOp .deref a_avail_out)] h).1

theorem c_Modules__bz2module_c_OutputBuffer_Grow_L61_thm : c_Modules__bz2module_c_OutputBuffer_Grow_L61_spec := by unfold c_Modules__bz2module_c_OutputBuffer_Grow_L61_spec c_Modules__bz2module_c_OutputBuffer_Grow_L61_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:73-76` (`OutputBuffer_GetDataSize`). -/
def c_Modules__bz2module_c_OutputBuffer_GetDataSize_L73_fn : CFunc :=
  { name := "OutputBuffer_GetDataSize"
    pyFile := "Modules/_bz2module.c"
    lineStart := 73
    lineEnd := 76
    params := ["buffer", "avail_out"]
    body := (.ret (.call "_BlocksOutputBuffer_GetDataSize" [(.var "buffer"), (.var "avail_out")])) }

def c_Modules__bz2module_c_OutputBuffer_GetDataSize_L73_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules__bz2module_c_OutputBuffer_GetDataSize_L73_fn [a_buffer, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_GetDataSize" [a_buffer, a_avail_out] h).1

theorem c_Modules__bz2module_c_OutputBuffer_GetDataSize_L73_thm : c_Modules__bz2module_c_OutputBuffer_GetDataSize_L73_spec := by unfold c_Modules__bz2module_c_OutputBuffer_GetDataSize_L73_spec c_Modules__bz2module_c_OutputBuffer_GetDataSize_L73_fn; c_wp

/-- Mirror of `Modules/_bz2module.c:79-82` (`OutputBuffer_Finish`). -/
def c_Modules__bz2module_c_OutputBuffer_Finish_L79_fn : CFunc :=
  { name := "OutputBuffer_Finish"
    pyFile := "Modules/_bz2module.c"
    lineStart := 79
    lineEnd := 82
    params := ["buffer", "avail_out"]
    body := (.ret (.call "_BlocksOutputBuffer_Finish" [(.var "buffer"), (.var "avail_out")])) }

def c_Modules__bz2module_c_OutputBuffer_Finish_L79_spec : Prop :=
  ∀ (h : CHeap) (a_buffer : CVal) (a_avail_out : CVal),
    callCFuncRet c_Modules__bz2module_c_OutputBuffer_Finish_L79_fn [a_buffer, a_avail_out] h = (defaultCEnv "_BlocksOutputBuffer_Finish" [a_buffer, a_avail_out] h).1

theorem c_Modules__bz2module_c_OutputBuffer_Finish_L79_thm : c_Modules__bz2module_c_OutputBuffer_Finish_L79_spec := by unfold c_Modules__bz2module_c_OutputBuffer_Finish_L79_spec c_Modules__bz2module_c_OutputBuffer_Finish_L79_fn; c_wp

/-- Mirror of `Objects/classobject.c:434-441` (`instancemethod_descr_get`). -/
def c_Objects_classobject_c_instancemethod_descr_get_L434_fn : CFunc :=
  { name := "instancemethod_descr_get"
    pyFile := "Objects/classobject.c"
    lineStart := 434
    lineEnd := 441
    params := ["descr", "obj", "type"]
    body := (.seq (.callAssign "func" "PyInstanceMethod_GET_FUNCTION" [(.var "descr")]) (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.call "_Py_NewRef" [(.var "func")])) (.ret (.call "PyMethod_New" [(.var "func"), (.var "obj")])))) }

def c_Objects_classobject_c_instancemethod_descr_get_L434_spec : Prop :=
  ∀ (h : CHeap) (a_descr : CVal) (a_obj : CVal) (a_type : CVal),
    (((evalBinOp .eq a_obj (.int 0))).truthy = true → (callCFuncRet c_Objects_classobject_c_instancemethod_descr_get_L434_fn [a_descr, a_obj, a_type] h = (defaultCEnv "_Py_NewRef" [(defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_descr] h).1] (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_descr] h).2).1)) ∧
    (((evalBinOp .eq a_obj (.int 0))).truthy = false → (callCFuncRet c_Objects_classobject_c_instancemethod_descr_get_L434_fn [a_descr, a_obj, a_type] h = (defaultCEnv "PyMethod_New" [(defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_descr] h).1, a_obj] (defaultCEnv "PyInstanceMethod_GET_FUNCTION" [a_descr] h).2).1))

theorem c_Objects_classobject_c_instancemethod_descr_get_L434_thm : c_Objects_classobject_c_instancemethod_descr_get_L434_spec := by unfold c_Objects_classobject_c_instancemethod_descr_get_L434_spec c_Objects_classobject_c_instancemethod_descr_get_L434_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-remote-debugging-threads-c-Py-RemoteDebug-ResumeAllThreads-L876"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["_Py_RemoteDebug_ResumeAllThreads"]
    statement := "_Py_RemoteDebug_ResumeAllThreads satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/threads.c:876-884"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_spec
    thm := some ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L876_thm },
  { id := "c-wp-Modules-remote-debugging-threads-c-Py-RemoteDebug-InitThreadsState-L972"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["_Py_RemoteDebug_InitThreadsState"]
    statement := "_Py_RemoteDebug_InitThreadsState satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Modules/_remote_debugging/threads.c:972-976"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_spec
    thm := some ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L972_thm },
  { id := "c-wp-Modules-remote-debugging-threads-c-Py-RemoteDebug-ResumeAllThreads-L1022"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["_Py_RemoteDebug_ResumeAllThreads"]
    statement := "_Py_RemoteDebug_ResumeAllThreads satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/threads.c:1022-1044"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_spec
    thm := some ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1022_thm },
  { id := "c-wp-Modules-remote-debugging-threads-c-Py-RemoteDebug-InitThreadsState-L1049"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["_Py_RemoteDebug_InitThreadsState"]
    statement := "_Py_RemoteDebug_InitThreadsState satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Modules/_remote_debugging/threads.c:1049-1053"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_spec
    thm := some ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L1049_thm },
  { id := "c-wp-Modules-remote-debugging-threads-c-Py-RemoteDebug-ResumeAllThreads-L1064"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["_Py_RemoteDebug_ResumeAllThreads"]
    statement := "_Py_RemoteDebug_ResumeAllThreads satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/threads.c:1064-1068"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_spec
    thm := some ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L1064_thm },
  { id := "c-wp-Objects-classobject-c-PyMethod-Function-L26"
    pyFile := "Objects/classobject.c"
    pyFns := ["PyMethod_Function"]
    statement := "PyMethod_Function satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/classobject.c:26-33"
    status := .proven
    prop := ``c_Objects_classobject_c_PyMethod_Function_L26_spec
    thm := some ``c_Objects_classobject_c_PyMethod_Function_L26_thm },
  { id := "c-wp-Objects-classobject-c-PyMethod-Self-L36"
    pyFile := "Objects/classobject.c"
    pyFns := ["PyMethod_Self"]
    statement := "PyMethod_Self satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/classobject.c:36-43"
    status := .proven
    prop := ``c_Objects_classobject_c_PyMethod_Self_L36_spec
    thm := some ``c_Objects_classobject_c_PyMethod_Self_L36_thm },
  { id := "c-wp-Objects-classobject-c-method-vectorcall-L47"
    pyFile := "Objects/classobject.c"
    pyFns := ["method_vectorcall"]
    statement := "method_vectorcall satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/classobject.c:47-56"
    status := .proven
    prop := ``c_Objects_classobject_c_method_vectorcall_L47_spec
    thm := some ``c_Objects_classobject_c_method_vectorcall_L47_thm },
  { id := "c-wp-Objects-classobject-c-method-descr-get-L307"
    pyFile := "Objects/classobject.c"
    pyFns := ["method_descr_get"]
    statement := "method_descr_get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/classobject.c:307-311"
    status := .proven
    prop := ``c_Objects_classobject_c_method_descr_get_L307_spec
    thm := some ``c_Objects_classobject_c_method_descr_get_L307_thm },
  { id := "c-wp-Objects-classobject-c-PyInstanceMethod-New-L347"
    pyFile := "Objects/classobject.c"
    pyFns := ["PyInstanceMethod_New"]
    statement := "PyInstanceMethod_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/classobject.c:347-355"
    status := .proven
    prop := ``c_Objects_classobject_c_PyInstanceMethod_New_L347_spec
    thm := some ``c_Objects_classobject_c_PyInstanceMethod_New_L347_thm },
  { id := "c-wp-Objects-classobject-c-PyInstanceMethod-Function-L358"
    pyFile := "Objects/classobject.c"
    pyFns := ["PyInstanceMethod_Function"]
    statement := "PyInstanceMethod_Function satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/classobject.c:358-365"
    status := .proven
    prop := ``c_Objects_classobject_c_PyInstanceMethod_Function_L358_spec
    thm := some ``c_Objects_classobject_c_PyInstanceMethod_Function_L358_thm },
  { id := "c-wp-Objects-classobject-c-instancemethod-call-L428"
    pyFile := "Objects/classobject.c"
    pyFns := ["instancemethod_call"]
    statement := "instancemethod_call satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/classobject.c:428-431"
    status := .proven
    prop := ``c_Objects_classobject_c_instancemethod_call_L428_spec
    thm := some ``c_Objects_classobject_c_instancemethod_call_L428_thm },
  { id := "c-wp-Modules-datetimemodule-c-truedivide-timedelta-timedelta-L2414"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["truedivide_timedelta_timedelta"]
    statement := "truedivide_timedelta_timedelta satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_datetimemodule.c:2414-2434"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_spec
    thm := some ``c_Modules__datetimemodule_c_truedivide_timedelta_timedelta_L2414_thm },
  { id := "c-wp-Modules-datetimemodule-c-delta-total-seconds-L3032"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["delta_total_seconds"]
    statement := "delta_total_seconds satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_datetimemodule.c:3032-3053"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_delta_total_seconds_L3032_spec
    thm := some ``c_Modules__datetimemodule_c_delta_total_seconds_L3032_thm },
  { id := "c-wp-Modules-datetimemodule-c-timezone-repr-L4413"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["timezone_repr"]
    statement := "timezone_repr satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_datetimemodule.c:4413-4429"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_timezone_repr_L4413_spec
    thm := some ``c_Modules__datetimemodule_c_timezone_repr_L4413_thm },
  { id := "c-wp-Modules-datetimemodule-c-time-fold-L4657"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["time_fold"]
    statement := "time_fold satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_datetimemodule.c:4657-4661"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_time_fold_L4657_spec
    thm := some ``c_Modules__datetimemodule_c_time_fold_L4657_thm },
  { id := "c-wp-Modules-datetimemodule-c-datetime-fold-L5434"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["datetime_fold"]
    statement := "datetime_fold satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_datetimemodule.c:5434-5438"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_datetime_fold_L5434_spec
    thm := some ``c_Modules__datetimemodule_c_datetime_fold_L5434_thm },
  { id := "c-wp-Modules-datetimemodule-c-datetime-from-timestamp-L5671"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["datetime_from_timestamp"]
    statement := "datetime_from_timestamp satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_datetimemodule.c:5671-5682"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_spec
    thm := some ``c_Modules__datetimemodule_c_datetime_from_timestamp_L5671_thm },
  { id := "c-wp-Modules-datetimemodule-c-datetime-datetime-utcfromtimestamp-impl-L5831"
    pyFile := "Modules/_datetimemodule.c"
    pyFns := ["datetime_datetime_utcfromtimestamp_impl"]
    statement := "datetime_datetime_utcfromtimestamp_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_datetimemodule.c:5831-5844"
    status := .proven
    prop := ``c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_spec
    thm := some ``c_Modules__datetimemodule_c_datetime_datetime_utcfromtimestamp_impl_L5831_thm },
  { id := "c-wp-Modules-remote-debugging-threads-c-Py-RemoteDebug-InitThreadsState-L644"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["_Py_RemoteDebug_InitThreadsState"]
    statement := "_Py_RemoteDebug_InitThreadsState satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Modules/_remote_debugging/threads.c:644-648"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_spec
    thm := some ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L644_thm },
  { id := "c-wp-Modules-remote-debugging-threads-c-Py-RemoteDebug-ResumeAllThreads-L673"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["_Py_RemoteDebug_ResumeAllThreads"]
    statement := "_Py_RemoteDebug_ResumeAllThreads satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/threads.c:673-681"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_spec
    thm := some ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_ResumeAllThreads_L673_thm },
  { id := "c-wp-Modules-remote-debugging-threads-c-Py-RemoteDebug-InitThreadsState-L686"
    pyFile := "Modules/_remote_debugging/threads.c"
    pyFns := ["_Py_RemoteDebug_InitThreadsState"]
    statement := "_Py_RemoteDebug_InitThreadsState satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Modules/_remote_debugging/threads.c:686-690"
    status := .proven
    prop := ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_spec
    thm := some ``c_Modules__remote_debugging_threads_c__Py_RemoteDebug_InitThreadsState_L686_thm },
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-New-L232"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["_PyInstructionSequence_New"]
    statement := "_PyInstructionSequence_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instruction_sequence.c:232-239"
    status := .proven
    prop := ``c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_spec
    thm := some ``c_Python_instruction_sequence_c__PyInstructionSequence_New_L232_thm },
  { id := "c-wp-Python-instruction-sequence-c-inst-seq-new-impl-L249"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["inst_seq_new_impl"]
    statement := "inst_seq_new_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instruction_sequence.c:249-253"
    status := .proven
    prop := ``c_Python_instruction_sequence_c_inst_seq_new_impl_L249_spec
    thm := some ``c_Python_instruction_sequence_c_inst_seq_new_impl_L249_thm },
  { id := "c-wp-Python-instruction-sequence-c-InstructionSequenceType-addop-impl-L289"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["InstructionSequenceType_addop_impl"]
    statement := "InstructionSequenceType_addop_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instruction_sequence.c:289-299"
    status := .proven
    prop := ``c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_spec
    thm := some ``c_Python_instruction_sequence_c_InstructionSequenceType_addop_impl_L289_thm },
  { id := "c-wp-Python-instruction-sequence-c-InstructionSequenceType-new-label-impl-L308"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["InstructionSequenceType_new_label_impl"]
    statement := "InstructionSequenceType_new_label_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/instruction_sequence.c:308-313"
    status := .proven
    prop := ``c_Python_instruction_sequence_c_InstructionSequenceType_new_label_impl_L308_spec
    thm := some ``c_Python_instruction_sequence_c_InstructionSequenceType_new_label_impl_L308_thm },
  { id := "c-wp-Python-instruction-sequence-c-InstructionSequenceType-add-nested-impl-L324"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["InstructionSequenceType_add_nested_impl"]
    statement := "InstructionSequenceType_add_nested_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/instruction_sequence.c:324-338"
    status := .proven
    prop := ``c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_spec
    thm := some ``c_Python_instruction_sequence_c_InstructionSequenceType_add_nested_impl_L324_thm },
  { id := "c-wp-Python-instruction-sequence-c-InstructionSequenceType-get-nested-impl-L347"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["InstructionSequenceType_get_nested_impl"]
    statement := "InstructionSequenceType_get_nested_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instruction_sequence.c:347-354"
    status := .proven
    prop := ``c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_spec
    thm := some ``c_Python_instruction_sequence_c_InstructionSequenceType_get_nested_impl_L347_thm },
  { id := "c-wp-Modules-bz2module-c-get-module-state-L27"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["get_module_state"]
    statement := "get_module_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_bz2module.c:27-32"
    status := .proven
    prop := ``c_Modules__bz2module_c_get_module_state_L27_spec
    thm := some ``c_Modules__bz2module_c_get_module_state_L27_thm },
  { id := "c-wp-Modules-bz2module-c-find-module-state-by-def-L37"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["find_module_state_by_def"]
    statement := "find_module_state_by_def satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_bz2module.c:37-42"
    status := .proven
    prop := ``c_Modules__bz2module_c_find_module_state_by_def_L37_spec
    thm := some ``c_Modules__bz2module_c_find_module_state_by_def_L37_thm },
  { id := "c-wp-Modules-bz2module-c-OutputBuffer-InitAndGrow-L47"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["OutputBuffer_InitAndGrow"]
    statement := "OutputBuffer_InitAndGrow satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_bz2module.c:47-56"
    status := .proven
    prop := ``c_Modules__bz2module_c_OutputBuffer_InitAndGrow_L47_spec
    thm := some ``c_Modules__bz2module_c_OutputBuffer_InitAndGrow_L47_thm },
  { id := "c-wp-Modules-bz2module-c-OutputBuffer-Grow-L61"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["OutputBuffer_Grow"]
    statement := "OutputBuffer_Grow satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_bz2module.c:61-70"
    status := .proven
    prop := ``c_Modules__bz2module_c_OutputBuffer_Grow_L61_spec
    thm := some ``c_Modules__bz2module_c_OutputBuffer_Grow_L61_thm },
  { id := "c-wp-Modules-bz2module-c-OutputBuffer-GetDataSize-L73"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["OutputBuffer_GetDataSize"]
    statement := "OutputBuffer_GetDataSize satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_bz2module.c:73-76"
    status := .proven
    prop := ``c_Modules__bz2module_c_OutputBuffer_GetDataSize_L73_spec
    thm := some ``c_Modules__bz2module_c_OutputBuffer_GetDataSize_L73_thm },
  { id := "c-wp-Modules-bz2module-c-OutputBuffer-Finish-L79"
    pyFile := "Modules/_bz2module.c"
    pyFns := ["OutputBuffer_Finish"]
    statement := "OutputBuffer_Finish satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_bz2module.c:79-82"
    status := .proven
    prop := ``c_Modules__bz2module_c_OutputBuffer_Finish_L79_spec
    thm := some ``c_Modules__bz2module_c_OutputBuffer_Finish_L79_thm },
  { id := "c-wp-Objects-classobject-c-instancemethod-descr-get-L434"
    pyFile := "Objects/classobject.c"
    pyFns := ["instancemethod_descr_get"]
    statement := "instancemethod_descr_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/classobject.c:434-441"
    status := .proven
    prop := ``c_Objects_classobject_c_instancemethod_descr_get_L434_spec
    thm := some ``c_Objects_classobject_c_instancemethod_descr_get_L434_thm }
]

end PyLean.CWP.CWave5a
