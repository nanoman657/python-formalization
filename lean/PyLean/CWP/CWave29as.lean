import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29as

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/pyhash.c:87-130` (`_Py_HashDouble`). -/
def c_Python_pyhash_c__Py_HashDouble_L87_fn (fuel : Nat) : CFunc :=
  { name := "_Py_HashDouble"
    pyFile := "Python/pyhash.c"
    lineStart := 87
    lineEnd := 130
    params := ["inst", "v"]
    body := (.seq (.ifElse (.unop .not (.call "__builtin_isfinite" [(.var "v")])) (.ifElse (.call "__builtin_isinf_sign" [(.var "v")]) (.ret (.ite (.binop .gt (.var "v") (.int 0)) (.int 314159) (.unop .neg (.int 314159)))) (.ret (.call "PyObject_GenericHash" [(.var "inst")]))) .nop) (.seq (.callAssign "m" "frexp" [(.var "v"), (.unop .addr (.var "e"))]) (.seq (.assignLocal "sign" (.int 1)) (.seq (.ifElse (.binop .lt (.var "m") (.int 0)) (.seq (.assignLocal "sign" (.unop .neg (.int 1))) (.assignLocal "m" (.unop .neg (.var "m")))) .nop) (.seq (.assignLocal "x" (.int 0)) (.seq (.whileLoop fuel (.var "m") (.seq (.assignLocal "x" (.binop .bor (.binop .band (.binop .shl (.var "x") (.int 28)) (.binop .sub (.binop .shl (.int 1) (.int 61)) (.int 1))) (.binop .shr (.var "x") (.binop .sub (.int 61) (.int 28))))) (.seq (.assignLocal "m" (.binop .mul (.var "m") (.opaque "float_268435456" []))) (.seq (.assignLocal "e" (.binop .sub (.var "e") (.int 28))) (.seq (.assignLocal "y" (.var "m")) (.seq (.assignLocal "m" (.binop .sub (.var "m") (.var "y"))) (.seq (.assignLocal "x" (.binop .add (.var "x") (.var "y"))) (.ifElse (.binop .ge (.var "x") (.binop .sub (.binop .shl (.int 1) (.int 61)) (.int 1))) (.assignLocal "x" (.binop .sub (.var "x") (.binop .sub (.binop .shl (.int 1) (.int 61)) (.int 1)))) .nop)))))))) (.seq (.assignLocal "e" (.ite (.binop .ge (.var "e") (.int 0)) (.binop .mod (.var "e") (.int 61)) (.binop .sub (.binop .sub (.int 61) (.int 1)) (.binop .mod (.binop .sub (.unop .neg (.int 1)) (.var "e")) (.int 61))))) (.seq (.assignLocal "x" (.binop .bor (.binop .band (.binop .shl (.var "x") (.var "e")) (.binop .sub (.binop .shl (.int 1) (.int 61)) (.int 1))) (.binop .shr (.var "x") (.binop .sub (.int 61) (.var "e"))))) (.seq (.assignLocal "x" (.binop .mul (.var "x") (.var "sign"))) (.seq (.ifElse (.binop .eq (.var "x") (.unop .neg (.int 1))) (.assignLocal "x" (.unop .neg (.int 2))) .nop) (.ret (.var "x")))))))))))) }

def c_Python_pyhash_c__Py_HashDouble_L87_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_inst : CVal) (a_v : CVal),
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_v] h; let s_2 := defaultCEnv "__builtin_isinf_sign" [a_v] s_1.2; (((evalUnOp .not s_1.1)).truthy = true → (s_2.1).truthy = true → (callCFuncRet (c_Python_pyhash_c__Py_HashDouble_L87_fn (fuel + 2)) [a_inst, a_v] h = (if ((evalBinOp .gt a_v (CVal.int 0))).truthy then ((CVal.int 314159), s_2.2) else ((evalUnOp .neg (CVal.int 314159)), s_2.2)).1))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [a_v] h; let s_2 := defaultCEnv "__builtin_isinf_sign" [a_v] s_1.2; let s_3 := defaultCEnv "PyObject_GenericHash" [a_inst] s_2.2; (((evalUnOp .not s_1.1)).truthy = true → (s_2.1).truthy = false → (callCFuncRet (c_Python_pyhash_c__Py_HashDouble_L87_fn (fuel + 2)) [a_inst, a_v] h = s_3.1)))

theorem c_Python_pyhash_c__Py_HashDouble_L87_thm : c_Python_pyhash_c__Py_HashDouble_L87_spec := by unfold c_Python_pyhash_c__Py_HashDouble_L87_spec c_Python_pyhash_c__Py_HashDouble_L87_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:1766-1896` (`PyThreadState_Clear`). -/
def c_Python_pystate_c_PyThreadState_Clear_L1766_fn : CFunc :=
  { name := "PyThreadState_Clear"
    pyFile := "Python/pystate.c"
    lineStart := 1766
    lineEnd := 1896
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.field (.field (.var "tstate") "_status") "initialized") (.unop .not (.field (.field (.var "tstate") "_status") "cleared")))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.call "current_fast_get" []) "interp") (.field (.var "tstate") "interp"))])) (.seq (.assignField (.field (.var "tstate") "_status") "finalizing" (.int 1)) (.seq (.assignLocal "verbose" (.field (.call "_PyInterpreterState_GetConfig" [(.field (.var "tstate") "interp")]) "verbose")) (.seq (.ifElse (.binop .and (.var "verbose") (.binop .ne (.field (.var "tstate") "current_frame") (.field (.var "tstate") "base_frame"))) (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "PyThreadState_Clear: warning: thread still has a frame\\n")])) .nop) (.seq (.ifElse (.binop .and (.var "verbose") (.binop .ne (.field (.var "tstate") "current_exception") (.int 0))) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "PyThreadState_Clear: warning: thread has an exception set\\n")])) (.exprStmt (.call "_PyErr_Print" [(.var "tstate")]))) .nop) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "threading_local_key"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "threading_local_sentinel"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "asyncio_running_loop"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "asyncio_running_task"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "dict"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "async_exc"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "current_exception"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.field (.var "tstate") "exc_state") "exc_value"))])) (.seq (.ifElse (.binop .and (.var "verbose") (.binop .ne (.field (.var "tstate") "exc_info") (.unop .addr (.field (.var "tstate") "exc_state")))) (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "PyThreadState_Clear: warning: thread still has a generator\\n")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "tstate") "c_profilefunc") (.int 0)) (.seq (.assignField (.field (.var "tstate") "interp") "sys_profiling_threads" (.binop .add (.field (.field (.var "tstate") "interp") "sys_profiling_threads") (.unop .neg (.int 1)))) (.assignField (.var "tstate") "c_profilefunc" (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "tstate") "c_tracefunc") (.int 0)) (.seq (.assignField (.field (.var "tstate") "interp") "sys_tracing_threads" (.binop .add (.field (.field (.var "tstate") "interp") "sys_tracing_threads") (.unop .neg (.int 1)))) (.assignField (.var "tstate") "c_tracefunc" (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "c_profileobj"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "c_traceobj"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "async_gen_firstiter"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "async_gen_finalizer"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "context"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "tstate") "lazy_imports"))])) (.seq (.exprStmt (.call "_PyMem_AbandonDelayed" [(.var "tstate")])) (.seq (.exprStmt (.call "_PyThreadState_ClearMimallocHeaps" [(.var "tstate")])) (.assignField (.field (.var "tstate") "_status") "cleared" (.int 1))))))))))))))))))))))))))) }

def c_Python_pystate_c_PyThreadState_Clear_L1766_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [((setFieldVal s_1.2 (s_1.2.fields o_tstate "_status") "finalizing" (CVal.int 1)).fields o_tstate "interp")] (setFieldVal s_1.2 (s_1.2.fields o_tstate "_status") "finalizing" (CVal.int 1)); let s_3 := defaultCEnv "fprintf" [CVal.null, (CVal.str "PyThreadState_Clear: warning: thread still has a frame\\n")] s_2.2; let s_4 := defaultCEnv "fprintf" [CVal.null, (CVal.str "PyThreadState_Clear: warning: thread has an exception set\\n")] s_3.2; let s_5 := defaultCEnv "_PyErr_Print" [(CVal.ptr o_tstate)] s_4.2; let s_6 := defaultCEnv "_PyMem_AbandonDelayed" [(CVal.ptr o_tstate)] s_5.2; let s_7 := defaultCEnv "_PyThreadState_ClearMimallocHeaps" [(CVal.ptr o_tstate)] s_6.2; (((evalBinOp .and (fieldVal s_2.2 s_2.1 "verbose") (evalBinOp .ne (s_2.2.fields o_tstate "current_frame") (s_2.2.fields o_tstate "base_frame")))).truthy = true → ((evalBinOp .and (fieldVal s_2.2 s_2.1 "verbose") (evalBinOp .ne (s_3.2.fields o_tstate "current_exception") (CVal.int 0)))).truthy = true → ((evalBinOp .and (fieldVal s_2.2 s_2.1 "verbose") (evalBinOp .ne (s_5.2.fields o_tstate "exc_info") (evalUnOp .addr (s_5.2.fields o_tstate "exc_state"))))).truthy = false → ((evalBinOp .ne (s_5.2.fields o_tstate "c_profilefunc") (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_5.2.fields o_tstate "c_tracefunc") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pystate_c_PyThreadState_Clear_L1766_fn [(CVal.ptr o_tstate)] h).fields = ((setFieldVal s_7.2 (s_7.2.fields o_tstate "_status") "cleared" (CVal.int 1))).fields ∧ (callCFuncHeap c_Python_pystate_c_PyThreadState_Clear_L1766_fn [(CVal.ptr o_tstate)] h).exc = ((setFieldVal s_7.2 (s_7.2.fields o_tstate "_status") "cleared" (CVal.int 1))).exc)))

theorem c_Python_pystate_c_PyThreadState_Clear_L1766_thm : c_Python_pystate_c_PyThreadState_Clear_L1766_spec := by unfold c_Python_pystate_c_PyThreadState_Clear_L1766_spec c_Python_pystate_c_PyThreadState_Clear_L1766_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:2055-2083` (`_PyThreadState_RemoveExcept`). -/
def c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_fn : CFunc :=
  { name := "_PyThreadState_RemoveExcept"
    pyFile := "Python/pystate.c"
    lineStart := 2055
    lineEnd := 2083
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.assignLocal "runtime" (.field (.var "interp") "runtime")) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.assignLocal "list" (.field (.field (.var "interp") "threads") "head")) (.seq (.ifElse (.binop .eq (.var "list") (.var "tstate")) (.assignLocal "list" (.field (.var "tstate") "next")) .nop) (.seq (.ifElse (.field (.var "tstate") "prev") (.assignField (.field (.var "tstate") "prev") "next" (.field (.var "tstate") "next")) .nop) (.seq (.ifElse (.field (.var "tstate") "next") (.assignField (.field (.var "tstate") "next") "prev" (.field (.var "tstate") "prev")) .nop) (.seq (.assignField (.var "tstate") "prev" (.int 0)) (.seq (.assignField (.field (.var "interp") "threads") "head" (.var "tstate")) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex"))])) (.ret (.var "list"))))))))))))) }

def c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (h.fields o_tstate "interp") "runtime") "interpreters") "mutex")), (CVal.int 0)] h; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (h.fields o_tstate "interp") "threads") "head") (CVal.ptr o_tstate))).truthy = true → ((s_1.2.fields o_tstate "prev")).truthy = false → ((s_1.2.fields o_tstate "next")).truthy = false → (callCFuncRet c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_fn [(CVal.ptr o_tstate)] h = (s_1.2.fields o_tstate "next")))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (h.fields o_tstate "interp") "runtime") "interpreters") "mutex")), (CVal.int 0)] h; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (h.fields o_tstate "interp") "threads") "head") (CVal.ptr o_tstate))).truthy = false → ((s_1.2.fields o_tstate "prev")).truthy = false → ((s_1.2.fields o_tstate "next")).truthy = false → (callCFuncRet c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_fn [(CVal.ptr o_tstate)] h = (fieldVal s_1.2 (fieldVal s_1.2 (h.fields o_tstate "interp") "threads") "head"))))

theorem c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_thm : c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_spec := by unfold c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_spec c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:2376-2406` (`_PyThreadState_Suspend`). -/
def c_Python_pystate_c__PyThreadState_Suspend_L2376_fn : CFunc :=
  { name := "_PyThreadState_Suspend"
    pyFile := "Python/pystate.c"
    lineStart := 2376
    lineEnd := 2406
    params := ["tstate"]
    body := (.seq (.assignLocal "runtime" (.unop .addr (.var "_PyRuntime"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.var "tstate") "state"))]) (.int 1))])) (.seq (.assignLocal "stw" (.int 0)) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.ifElse (.field (.field (.var "runtime") "stoptheworld") "requested") (.assignLocal "stw" (.unop .addr (.field (.var "runtime") "stoptheworld"))) (.ifElse (.field (.field (.field (.var "tstate") "interp") "stoptheworld") "requested") (.assignLocal "stw" (.unop .addr (.field (.field (.var "tstate") "interp") "stoptheworld"))) .nop)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex"))])) (.seq (.ifElse (.binop .eq (.var "stw") (.int 0)) (.seq (.exprStmt (.call "detach_thread" [(.var "tstate"), (.int 0)])) (.ret .void)) .nop) (.seq (.exprStmt (.call "detach_thread" [(.var "tstate"), (.int 2)])) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.exprStmt (.call "decrement_stoptheworld_countdown" [(.var "stw")])) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex"))])))))))))))) }

def c_Python_pystate_c__PyThreadState_Suspend_L2376_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (h.fields o_tstate "state"))] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] s_1.2; (((fieldVal s_2.2 (fieldVal s_2.2 (evalUnOp .addr CVal.null) "stoptheworld") "requested")).truthy = true → ((evalBinOp .eq (evalUnOp .addr (fieldVal s_2.2 (evalUnOp .addr CVal.null) "stoptheworld")) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c__PyThreadState_Suspend_L2376_fn [(CVal.ptr o_tstate)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (h.fields o_tstate "state"))] h; let s_2 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr CVal.null) "interpreters") "mutex")), (CVal.int 0)] s_1.2; (((fieldVal s_2.2 (fieldVal s_2.2 (evalUnOp .addr CVal.null) "stoptheworld") "requested")).truthy = false → ((fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_tstate "interp") "stoptheworld") "requested")).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c__PyThreadState_Suspend_L2376_fn [(CVal.ptr o_tstate)] h = CVal.void)))

theorem c_Python_pystate_c__PyThreadState_Suspend_L2376_thm : c_Python_pystate_c__PyThreadState_Suspend_L2376_spec := by unfold c_Python_pystate_c__PyThreadState_Suspend_L2376_spec c_Python_pystate_c__PyThreadState_Suspend_L2376_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:2793-2844` (`_PyThread_CurrentFrames`). -/
def c_Python_pystate_c__PyThread_CurrentFrames_L2793_fn (fuel : Nat) : CFunc :=
  { name := "_PyThread_CurrentFrames"
    pyFile := "Python/pystate.c"
    lineStart := 2793
    lineEnd := 2844
    params := []
    body := (.seq (.assignLocal "runtime" (.unop .addr (.var "_PyRuntime"))) (.seq (.callAssign "tstate" "current_fast_get" []) (.seq (.ifElse (.binop .lt (.call "_PySys_Audit" [(.var "tstate"), (.str "sys._current_frames"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "t" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "t") (.seq (.seq (.assignLocal "frame" (.field (.var "t") "current_frame")) (.seq (.callAssign "frame" "_PyFrame_GetFirstComplete" [(.var "frame")]) (.seq (.ifElse (.binop .eq (.var "frame") (.int 0)) .nop .nop) (.seq (.callAssign "id" "PyLong_FromUnsignedLong" [(.field (.var "t") "thread_id")]) (.seq (.ifElse (.binop .eq (.var "id") (.int 0)) .nop .nop) (.seq (.callAssign "frameobj" "_PyFrame_GetFrameObject" [(.var "frame")]) (.seq (.ifElse (.binop .eq (.var "frameobj") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) .nop) (.seq (.callAssign "stat" "PyDict_SetItem" [(.var "result"), (.var "id"), (.var "frameobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) (.ifElse (.binop .lt (.var "stat") (.int 0)) .nop .nop)))))))))) (.assignLocal "t" (.field (.var "t") "next"))))) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "result"))])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex"))])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.ret (.var "result")))))))))))))) }

def c_Python_pystate_c__PyThread_CurrentFrames_L2793_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "_PySys_Audit" [s_1.1, (CVal.str "sys._current_frames"), (CVal.int 0)] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystate_c__PyThread_CurrentFrames_L2793_fn (fuel + 2)) [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "_PySys_Audit" [s_1.1, (CVal.str "sys._current_frames"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyDict_New" [] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystate_c__PyThread_CurrentFrames_L2793_fn (fuel + 2)) [] h = (CVal.int 0))))

theorem c_Python_pystate_c__PyThread_CurrentFrames_L2793_thm : c_Python_pystate_c__PyThread_CurrentFrames_L2793_spec := by unfold c_Python_pystate_c__PyThread_CurrentFrames_L2793_spec c_Python_pystate_c__PyThread_CurrentFrames_L2793_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:2852-2905` (`_PyThread_CurrentExceptions`). -/
def c_Python_pystate_c__PyThread_CurrentExceptions_L2852_fn (fuel : Nat) : CFunc :=
  { name := "_PyThread_CurrentExceptions"
    pyFile := "Python/pystate.c"
    lineStart := 2852
    lineEnd := 2905
    params := []
    body := (.seq (.assignLocal "runtime" (.unop .addr (.var "_PyRuntime"))) (.seq (.callAssign "tstate" "current_fast_get" []) (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.seq (.ifElse (.binop .lt (.call "_PySys_Audit" [(.var "tstate"), (.str "sys._current_exceptions"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "t" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "t") (.seq (.seq (.callAssign "err_info" "_PyErr_GetTopmostException" [(.var "t")]) (.seq (.ifElse (.binop .eq (.var "err_info") (.int 0)) .nop .nop) (.seq (.callAssign "id" "PyLong_FromUnsignedLong" [(.field (.var "t") "thread_id")]) (.seq (.ifElse (.binop .eq (.var "id") (.int 0)) .nop .nop) (.seq (.assignLocal "exc" (.field (.var "err_info") "exc_value")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.var "exc") (.int 0)) (.binop .eq (.var "exc") (.unop .addr (.opaque "Py_None" [])))) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "exc")]), (.binop .shl (.int 1) (.int 30))]))])) (.seq (.callAssign "stat" "PyDict_SetItem" [(.var "result"), (.var "id"), (.ite (.binop .eq (.var "exc") (.int 0)) (.unop .addr (.opaque "Py_None" [])) (.var "exc"))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) (.ifElse (.binop .lt (.var "stat") (.int 0)) .nop .nop))))))))) (.assignLocal "t" (.field (.var "t") "next"))))) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "result"))])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "runtime") "interpreters") "mutex"))])) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.ret (.var "result"))))))))))))))) }

def c_Python_pystate_c__PyThread_CurrentExceptions_L2852_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(CVal.str "__func__"), s_1.1] s_1.2; let s_3 := defaultCEnv "_PySys_Audit" [s_1.1, (CVal.str "sys._current_exceptions"), (CVal.int 0)] s_2.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystate_c__PyThread_CurrentExceptions_L2852_fn (fuel + 2)) [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(CVal.str "__func__"), s_1.1] s_1.2; let s_3 := defaultCEnv "_PySys_Audit" [s_1.1, (CVal.str "sys._current_exceptions"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyDict_New" [] s_3.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystate_c__PyThread_CurrentExceptions_L2852_fn (fuel + 2)) [] h = (CVal.int 0))))

theorem c_Python_pystate_c__PyThread_CurrentExceptions_L2852_thm : c_Python_pystate_c__PyThread_CurrentExceptions_L2852_spec := by unfold c_Python_pystate_c__PyThread_CurrentExceptions_L2852_spec c_Python_pystate_c__PyThread_CurrentExceptions_L2852_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3010-3059` (`PyGILState_Ensure`). -/
def c_Python_pystate_c_PyGILState_Ensure_L3010_fn : CFunc :=
  { name := "PyGILState_Ensure"
    pyFile := "Python/pystate.c"
    lineStart := 3010
    lineEnd := 3059
    params := []
    body := (.seq (.callAssign "tcur" "gilstate_get" []) (.seq (.ifElse (.binop .eq (.var "tcur") (.int 0)) (.seq (.callAssign "guard" "get_main_interp_guard" []) (.seq (.ifElse (.binop .eq (.var "guard") (.int 0)) (.exprStmt (.call "PyThread_hang_thread" [])) .nop) (.seq (.callAssign "tcur" "new_threadstate" [(.field (.var "guard") "interp"), (.int 4)]) (.seq (.ifElse (.binop .eq (.var "tcur") (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "Couldn't create thread-state for new thread")])) .nop) (.seq (.exprStmt (.call "bind_tstate" [(.var "tcur")])) (.seq (.exprStmt (.call "bind_gilstate_tstate" [(.var "tcur")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tcur") "gilstate_counter") (.int 1))])) (.seq (.assignField (.var "tcur") "gilstate_counter" (.int 0)) (.seq (.assignLocal "has_gil" (.int 0)) (.exprStmt (.call "PyInterpreterGuard_Close" [(.var "guard")]))))))))))) (.callAssign "has_gil" "holds_gil" [(.var "tcur")])) (.seq (.ifElse (.unop .not (.var "has_gil")) (.exprStmt (.call "PyEval_RestoreThread" [(.var "tcur")])) .nop) (.seq (.assignField (.var "tcur") "gilstate_counter" (.binop .add (.field (.var "tcur") "gilstate_counter") (.int 1))) (.ret (.ite (.var "has_gil") (.int 0) (.int 1))))))) }

def c_Python_pystate_c_PyGILState_Ensure_L3010_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "gilstate_get" [] h; let s_2 := defaultCEnv "holds_gil" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Python_pystate_c_PyGILState_Ensure_L3010_fn [] h = (if (s_2.1).truthy then ((CVal.int 0), (setFieldVal s_2.2 s_1.1 "gilstate_counter" (evalBinOp .add (fieldVal s_2.2 s_1.1 "gilstate_counter") (CVal.int 1)))) else ((CVal.int 1), (setFieldVal s_2.2 s_1.1 "gilstate_counter" (evalBinOp .add (fieldVal s_2.2 s_1.1 "gilstate_counter") (CVal.int 1))))).1))) ∧
    (let s_1 := defaultCEnv "gilstate_get" [] h; let s_2 := defaultCEnv "holds_gil" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyEval_RestoreThread" [s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_pystate_c_PyGILState_Ensure_L3010_fn [] h = (if (s_2.1).truthy then ((CVal.int 0), (setFieldVal s_3.2 s_1.1 "gilstate_counter" (evalBinOp .add (fieldVal s_3.2 s_1.1 "gilstate_counter") (CVal.int 1)))) else ((CVal.int 1), (setFieldVal s_3.2 s_1.1 "gilstate_counter" (evalBinOp .add (fieldVal s_3.2 s_1.1 "gilstate_counter") (CVal.int 1))))).1)))

theorem c_Python_pystate_c_PyGILState_Ensure_L3010_thm : c_Python_pystate_c_PyGILState_Ensure_L3010_spec := by unfold c_Python_pystate_c_PyGILState_Ensure_L3010_spec c_Python_pystate_c_PyGILState_Ensure_L3010_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3062-3105` (`PyGILState_Release`). -/
def c_Python_pystate_c_PyGILState_Release_L3062_fn : CFunc :=
  { name := "PyGILState_Release"
    pyFile := "Python/pystate.c"
    lineStart := 3062
    lineEnd := 3105
    params := ["oldstate"]
    body := (.seq (.callAssign "tstate" "gilstate_get" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "auto-releasing thread-state, but no thread-state for this thread")])) .nop) (.seq (.ifElse (.unop .not (.call "holds_gil" [(.var "tstate")])) (.exprStmt (.call "_Py_FatalErrorFormat" [(.str "__func__"), (.str "thread state %p must be current when releasing"), (.var "tstate")])) .nop) (.seq (.assignField (.var "tstate") "gilstate_counter" (.binop .sub (.field (.var "tstate") "gilstate_counter") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "tstate") "gilstate_counter") (.int 0))])) (.ifElse (.binop .eq (.field (.var "tstate") "gilstate_counter") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "oldstate") (.int 1))])) (.seq (.assignField (.var "tstate") "gilstate_counter" (.binop .add (.field (.var "tstate") "gilstate_counter") (.int 1))) (.seq (.exprStmt (.call "PyThreadState_Clear" [(.var "tstate")])) (.seq (.assignField (.var "tstate") "gilstate_counter" (.binop .sub (.field (.var "tstate") "gilstate_counter") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tstate") "gilstate_counter") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "current_fast_get" []) (.var "tstate"))])) (.exprStmt (.call "_PyThreadState_DeleteCurrent" [(.var "tstate")])))))))) (.ifElse (.binop .eq (.var "oldstate") (.int 1)) (.exprStmt (.call "PyEval_SaveThread" [])) .nop))))))) }

def c_Python_pystate_c_PyGILState_Release_L3062_spec : Prop :=
  ∀ (h : CHeap) (a_oldstate : CVal),
    (let s_1 := defaultCEnv "gilstate_get" [] h; let s_2 := defaultCEnv "holds_gil" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_1.1 "gilstate_counter" (evalBinOp .sub (fieldVal s_2.2 s_1.1 "gilstate_counter") (CVal.int 1))) s_1.1 "gilstate_counter") (CVal.int 0))).truthy = false → ((evalBinOp .eq a_oldstate (CVal.int 1))).truthy = false → ((callCFuncHeap c_Python_pystate_c_PyGILState_Release_L3062_fn [a_oldstate] h).fields = ((setFieldVal s_2.2 s_1.1 "gilstate_counter" (evalBinOp .sub (fieldVal s_2.2 s_1.1 "gilstate_counter") (CVal.int 1)))).fields ∧ (callCFuncHeap c_Python_pystate_c_PyGILState_Release_L3062_fn [a_oldstate] h).exc = ((setFieldVal s_2.2 s_1.1 "gilstate_counter" (evalBinOp .sub (fieldVal s_2.2 s_1.1 "gilstate_counter") (CVal.int 1)))).exc)))

theorem c_Python_pystate_c_PyGILState_Release_L3062_thm : c_Python_pystate_c_PyGILState_Release_L3062_spec := by unfold c_Python_pystate_c_PyGILState_Release_L3062_spec c_Python_pystate_c_PyGILState_Release_L3062_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3193-3226` (`push_chunk`). -/
def c_Python_pystate_c_push_chunk_L3193_fn (fuel : Nat) : CFunc :=
  { name := "push_chunk"
    pyFile := "Python/pystate.c"
    lineStart := 3193
    lineEnd := 3226
    params := ["tstate", "size"]
    body := (.seq (.assignLocal "allocate_size" (.binop .mul (.int 16) (.int 1024))) (.seq (.whileLoop fuel (.binop .lt (.var "allocate_size") (.binop .mul (.opaque "sizeof_PyObject__" []) (.binop .add (.var "size") (.int 1000)))) (.assignLocal "allocate_size" (.binop .mul (.var "allocate_size") (.int 2)))) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "tstate") "datastack_cached_chunk") (.int 0)) (.binop .le (.var "allocate_size") (.field (.field (.var "tstate") "datastack_cached_chunk") "size"))) (.seq (.assignLocal "new" (.field (.var "tstate") "datastack_cached_chunk")) (.seq (.assignField (.var "tstate") "datastack_cached_chunk" (.int 0)) (.seq (.assignField (.var "new") "previous" (.field (.var "tstate") "datastack_chunk")) (.assignField (.var "new") "top" (.int 0))))) (.seq (.callAssign "new" "allocate_chunk" [(.var "allocate_size"), (.field (.var "tstate") "datastack_chunk")]) (.ifElse (.binop .eq (.var "new") (.int 0)) (.ret (.int 0)) .nop))) (.seq (.ifElse (.field (.var "tstate") "datastack_chunk") (.assignField (.field (.var "tstate") "datastack_chunk") "top" (.binop .sub (.field (.var "tstate") "datastack_top") (.unop .addr (.index (.field (.field (.var "tstate") "datastack_chunk") "data") (.int 0))))) .nop) (.seq (.assignField (.var "tstate") "datastack_chunk" (.var "new")) (.seq (.assignField (.var "tstate") "datastack_limit" (.binop .add (.var "new") (.var "allocate_size"))) (.seq (.assignLocal "res" (.unop .addr (.index (.field (.var "new") "data") (.binop .eq (.field (.var "new") "previous") (.int 0))))) (.seq (.assignField (.var "tstate") "datastack_top" (.binop .add (.var "res") (.var "size"))) (.ret (.var "res")))))))))) }

def c_Python_pystate_c_push_chunk_L3193_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat) (a_size : CVal),
    (let s_1 := defaultCEnv "allocate_chunk" [(evalBinOp .mul (CVal.int 16) (CVal.int 1024)), (h.fields o_tstate "datastack_chunk")] h; (((evalBinOp .lt (evalBinOp .mul (CVal.int 16) (CVal.int 1024)) (evalBinOp .mul (CVal.opaque "sizeof_PyObject__" []) (evalBinOp .add a_size (CVal.int 1000))))).truthy = false → ((evalBinOp .and (evalBinOp .ne (h.fields o_tstate "datastack_cached_chunk") (CVal.int 0)) (evalBinOp .le (evalBinOp .mul (CVal.int 16) (CVal.int 1024)) (fieldVal h (h.fields o_tstate "datastack_cached_chunk") "size")))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystate_c_push_chunk_L3193_fn (fuel + 2)) [(CVal.ptr o_tstate), a_size] h = (CVal.int 0))))

theorem c_Python_pystate_c_push_chunk_L3193_thm : c_Python_pystate_c_push_chunk_L3193_spec := by unfold c_Python_pystate_c_push_chunk_L3193_spec c_Python_pystate_c_push_chunk_L3193_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3241-3265` (`_PyThreadState_PopFrame`). -/
def c_Python_pystate_c__PyThreadState_PopFrame_L3241_fn : CFunc :=
  { name := "_PyThreadState_PopFrame"
    pyFile := "Python/pystate.c"
    lineStart := 3241
    lineEnd := 3265
    params := ["tstate", "frame"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "tstate") "datastack_chunk")])) (.seq (.assignLocal "base" (.var "frame")) (.ifElse (.binop .eq (.var "base") (.unop .addr (.index (.field (.field (.var "tstate") "datastack_chunk") "data") (.int 0)))) (.seq (.assignLocal "chunk" (.field (.var "tstate") "datastack_chunk")) (.seq (.assignLocal "previous" (.field (.var "chunk") "previous")) (.seq (.assignLocal "cached" (.field (.var "tstate") "datastack_cached_chunk")) (.seq (.exprStmt (.call "__cwp_assert" [(.var "previous")])) (.seq (.assignField (.var "tstate") "datastack_top" (.unop .addr (.index (.field (.var "previous") "data") (.field (.var "previous") "top")))) (.seq (.assignField (.var "tstate") "datastack_chunk" (.var "previous")) (.seq (.assignField (.var "tstate") "datastack_limit" (.binop .add (.var "previous") (.field (.var "previous") "size"))) (.seq (.assignField (.var "chunk") "previous" (.int 0)) (.seq (.ifElse (.binop .ne (.var "cached") (.int 0)) (.exprStmt (.call "_PyObject_VirtualFree" [(.var "cached"), (.field (.var "cached") "size")])) .nop) (.assignField (.var "tstate") "datastack_cached_chunk" (.var "chunk"))))))))))) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "tstate") "datastack_top")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "tstate") "datastack_top") (.var "base"))])) (.assignField (.var "tstate") "datastack_top" (.var "base"))))))) }

def c_Python_pystate_c__PyThreadState_PopFrame_L3241_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_frame : CVal),
    (((evalBinOp .eq a_frame (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_tstate "datastack_chunk") "data") (CVal.int 0))))).truthy = false → ((callCFuncHeap c_Python_pystate_c__PyThreadState_PopFrame_L3241_fn [(CVal.ptr o_tstate), a_frame] h).fields o_tstate "datastack_top" = a_frame ∧ (∀ f' : String, f' ≠ "datastack_top" → (callCFuncHeap c_Python_pystate_c__PyThreadState_PopFrame_L3241_fn [(CVal.ptr o_tstate), a_frame] h).fields o_tstate f' = h.fields o_tstate f')))

theorem c_Python_pystate_c__PyThreadState_PopFrame_L3241_thm : c_Python_pystate_c__PyThreadState_PopFrame_L3241_spec := by unfold c_Python_pystate_c__PyThreadState_PopFrame_L3241_spec c_Python_pystate_c__PyThreadState_PopFrame_L3241_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3600-3635` (`PyThreadState_Ensure`). -/
def c_Python_pystate_c_PyThreadState_Ensure_L3600_fn : CFunc :=
  { name := "PyThreadState_Ensure"
    pyFile := "Python/pystate.c"
    lineStart := 3600
    lineEnd := 3635
    params := ["guard"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "guard") (.int 0))])) (.seq (.assignLocal "interp" (.field (.var "guard") "interp")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interp") (.int 0))])) (.seq (.callAssign "attached_tstate" "current_fast_get" []) (.seq (.ifElse (.binop .and (.binop .ne (.var "attached_tstate") (.int 0)) (.binop .eq (.field (.var "attached_tstate") "interp") (.var "interp"))) (.seq (.assignField (.field (.var "attached_tstate") "ensure") "counter" (.binop .add (.field (.field (.var "attached_tstate") "ensure") "counter") (.int 1))) (.ret (.var "attached_tstate"))) .nop) (.seq (.callAssign "detached_gilstate" "gilstate_get" []) (.seq (.ifElse (.binop .and (.binop .ne (.var "detached_gilstate") (.int 0)) (.binop .eq (.field (.var "detached_gilstate") "interp") (.var "interp"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "attached_tstate") (.int 0))])) (.seq (.assignField (.field (.var "detached_gilstate") "ensure") "counter" (.binop .add (.field (.field (.var "detached_gilstate") "ensure") "counter") (.int 1))) (.seq (.exprStmt (.call "_PyThreadState_Attach" [(.var "detached_gilstate")])) (.ret (.var "_no_tstate_sentinel"))))) .nop) (.seq (.callAssign "fresh_tstate" "_PyThreadState_NewBound" [(.var "interp"), (.int 4)]) (.seq (.ifElse (.binop .eq (.var "fresh_tstate") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.var "fresh_tstate") "ensure") "counter" (.int 1)) (.seq (.assignField (.field (.var "fresh_tstate") "ensure") "delete_on_release" (.int 1)) (.seq (.ifElse (.binop .ne (.var "attached_tstate") (.int 0)) (.ret (.call "PyThreadState_Swap" [(.var "fresh_tstate")])) .nop) (.seq (.exprStmt (.call "_PyThreadState_Attach" [(.var "fresh_tstate")])) (.ret (.var "_no_tstate_sentinel"))))))))))))))) }

def c_Python_pystate_c_PyThreadState_Ensure_L3600_spec : Prop :=
  ∀ (h : CHeap) (o_guard : Nat),
    (let s_1 := defaultCEnv "current_fast_get" [] h; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "interp") (h.fields o_guard "interp")))).truthy = true → (callCFuncRet c_Python_pystate_c_PyThreadState_Ensure_L3600_fn [(CVal.ptr o_guard)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "gilstate_get" [] s_1.2; (((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 s_1.1 "interp") (h.fields o_guard "interp")))).truthy = false → ((evalBinOp .and (evalBinOp .ne s_2.1 (CVal.int 0)) (evalBinOp .eq (fieldVal s_2.2 s_2.1 "interp") (h.fields o_guard "interp")))).truthy = true → (callCFuncRet c_Python_pystate_c_PyThreadState_Ensure_L3600_fn [(CVal.ptr o_guard)] h = CVal.null)))

theorem c_Python_pystate_c_PyThreadState_Ensure_L3600_thm : c_Python_pystate_c_PyThreadState_Ensure_L3600_spec := by unfold c_Python_pystate_c_PyThreadState_Ensure_L3600_spec c_Python_pystate_c_PyThreadState_Ensure_L3600_fn; c_wp_loop

/-- Mirror of `Python/pystate.c:3668-3716` (`PyThreadState_Release`). -/
def c_Python_pystate_c_PyThreadState_Release_L3668_fn : CFunc :=
  { name := "PyThreadState_Release"
    pyFile := "Python/pystate.c"
    lineStart := 3668
    lineEnd := 3716
    params := ["token"]
    body := (.seq (.callAssign "tstate" "current_fast_get" []) (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.seq (.assignLocal "remaining" (.binop .sub (.field (.field (.var "tstate") "ensure") "counter") (.int 1))) (.seq (.ifElse (.binop .lt (.var "remaining") (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "PyThreadState_Release() called more times than PyThreadState_Ensure()")])) .nop) (.seq (.ifElse (.binop .ne (.var "remaining") (.int 0)) (.seq (.ifElse (.binop .eq (.var "token") (.var "_no_tstate_sentinel")) (.exprStmt (.call "PyThreadState_Swap" [(.int 0)])) .nop) (.ret .void)) .nop) (.seq (.ifElse (.binop .eq (.var "token") (.var "_no_tstate_sentinel")) (.assignLocal "to_restore" (.int 0)) (.assignLocal "to_restore" (.var "token"))) (.seq (.assignLocal "owned_guard" (.field (.field (.var "tstate") "ensure") "owned_guard")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.field (.var "tstate") "ensure") "delete_on_release") (.int 1)) (.binop .eq (.field (.field (.var "tstate") "ensure") "delete_on_release") (.int 0)))])) (.seq (.ifElse (.field (.field (.var "tstate") "ensure") "delete_on_release") (.seq (.assignField (.field (.var "tstate") "ensure") "counter" (.binop .add (.field (.field (.var "tstate") "ensure") "counter") (.int 1))) (.seq (.exprStmt (.call "PyThreadState_Clear" [(.var "tstate")])) (.assignField (.field (.var "tstate") "ensure") "counter" (.binop .sub (.field (.field (.var "tstate") "ensure") "counter") (.int 1))))) (.ifElse (.binop .ne (.var "owned_guard") (.int 0)) (.assignField (.field (.var "tstate") "ensure") "owned_guard" (.int 0)) .nop)) (.seq (.callAssign "check_tstate" "PyThreadState_Swap" [(.var "to_restore")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "check_tstate") (.var "tstate"))])) (.seq (.ifElse (.field (.field (.var "tstate") "ensure") "delete_on_release") (.exprStmt (.call "PyThreadState_Delete" [(.var "tstate")])) .nop) (.ifElse (.binop .ne (.var "owned_guard") (.int 0)) (.exprStmt (.call "PyInterpreterGuard_Close" [(.var "owned_guard")])) .nop))))))))))))) }

def c_Python_pystate_c_PyThreadState_Release_L3668_spec : Prop :=
  ∀ (h : CHeap) (a_token : CVal),
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(CVal.str "__func__"), s_1.1] s_1.2; (((evalBinOp .lt (evalBinOp .sub (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "ensure") "counter") (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalBinOp .sub (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "ensure") "counter") (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .eq a_token CVal.null)).truthy = true → (callCFuncRet c_Python_pystate_c_PyThreadState_Release_L3668_fn [a_token] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "current_fast_get" [] h; let s_2 := defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(CVal.str "__func__"), s_1.1] s_1.2; (((evalBinOp .lt (evalBinOp .sub (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "ensure") "counter") (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalBinOp .sub (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "ensure") "counter") (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .eq a_token CVal.null)).truthy = false → (callCFuncRet c_Python_pystate_c_PyThreadState_Release_L3668_fn [a_token] h = CVal.void)))

theorem c_Python_pystate_c_PyThreadState_Release_L3668_thm : c_Python_pystate_c_PyThreadState_Release_L3668_spec := by unfold c_Python_pystate_c_PyThreadState_Release_L3668_spec c_Python_pystate_c_PyThreadState_Release_L3668_fn; c_wp_loop

/-- Mirror of `Python/pystats.c:110-141` (`_Py_GetSpecializationStats`). -/
def c_Python_pystats_c__Py_GetSpecializationStats_L110_fn : CFunc :=
  { name := "_Py_GetSpecializationStats"
    pyFile := "Python/pystats.c"
    lineStart := 110
    lineEnd := 141
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "src" (.field (.field (.var "tstate") "interp") "pystats_struct")) (.seq (.ifElse (.binop .eq (.var "src") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.callAssign "stats" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "stats") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "err" (.int 0)) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 55), (.str "contains_op")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 95), (.str "load_super_attr")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 79), (.str "load_attr")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 91), (.str "load_global")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 36), (.str "store_subscr")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 109), (.str "store_attr")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 74), (.str "jump_backward")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 50), (.str "call")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 53), (.str "call_kw")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 42), (.str "binary_op")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 54), (.str "compare_op")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 118), (.str "unpack_sequence")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 68), (.str "for_iter")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 37), (.str "to_bool")]))) (.seq (.assignLocal "err" (.binop .add (.var "err") (.call "add_stat_dict" [(.var "src"), (.var "stats"), (.int 105), (.str "send")]))) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "stats")])) (.ret (.int 0))) .nop) (.ret (.var "stats")))))))))))))))))))))))) }

def c_Python_pystats_c__Py_GetSpecializationStats_L110_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "pystats_struct") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystats_c__Py_GetSpecializationStats_L110_fn [] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "pystats_struct") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystats_c__Py_GetSpecializationStats_L110_fn [] h = (CVal.int 0))))

theorem c_Python_pystats_c__Py_GetSpecializationStats_L110_thm : c_Python_pystats_c__Py_GetSpecializationStats_L110_spec := by unfold c_Python_pystats_c__Py_GetSpecializationStats_L110_spec c_Python_pystats_c__Py_GetSpecializationStats_L110_fn; c_wp_loop

/-- Mirror of `Python/pystats.c:567-607` (`stats_toggle_on_off`). -/
def c_Python_pystats_c_stats_toggle_on_off_L567_fn (fuel : Nat) : CFunc :=
  { name := "stats_toggle_on_off"
    pyFile := "Python/pystats.c"
    lineStart := 567
    lineEnd := 607
    params := ["tstate", "on"]
    body := (.seq (.assignLocal "changed" (.int 0)) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.ifElse (.binop .and (.var "on") (.binop .eq (.field (.var "interp") "pystats_struct") (.int 0))) (.seq (.callAssign "s" "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof_PyStats" [])]) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignField (.var "interp") "pystats_struct" (.var "s")))) .nop) (.seq (.ifElse (.binop .ne (.field (.field (.var "tstate") "interp") "pystats_enabled") (.var "on")) (.seq (.assignField (.var "interp") "pystats_enabled" (.var "on")) (.assignLocal "changed" (.int 1))) .nop) (.seq (.ifElse (.unop .not (.var "changed")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.seq (.assignLocal "ts" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "ts") (.seq (.seq (.assignLocal "s" (.int 0)) (.seq (.ifElse (.field (.var "interp") "pystats_enabled") (.assignLocal "s" (.field (.field (.var "ts") "interp") "pystats_struct")) .nop) (.assignField (.var "ts") "pystats" (.var "s")))) (.assignLocal "ts" (.field (.var "ts") "next"))))) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.ret (.int 0)))))))))) }

def c_Python_pystats_c_stats_toggle_on_off_L567_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat) (a_on : CVal),
    (((evalBinOp .and a_on (evalBinOp .eq (fieldVal h (h.fields o_tstate "interp") "pystats_struct") (CVal.int 0)))).truthy = false → ((evalBinOp .ne (fieldVal h (h.fields o_tstate "interp") "pystats_enabled") a_on)).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystats_c_stats_toggle_on_off_L567_fn (fuel + 2)) [(CVal.ptr o_tstate), a_on] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof_PyStats" [])] h; (((evalBinOp .and a_on (evalBinOp .eq (fieldVal h (h.fields o_tstate "interp") "pystats_struct") (CVal.int 0)))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystats_c_stats_toggle_on_off_L567_fn (fuel + 2)) [(CVal.ptr o_tstate), a_on] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_pystats_c_stats_toggle_on_off_L567_thm : c_Python_pystats_c_stats_toggle_on_off_L567_spec := by unfold c_Python_pystats_c_stats_toggle_on_off_L567_spec c_Python_pystats_c_stats_toggle_on_off_L567_fn; c_wp_loop

/-- Mirror of `Python/pystats.c:688-752` (`_Py_PrintSpecializationStats`). -/
def c_Python_pystats_c__Py_PrintSpecializationStats_L688_fn (fuel : Nat) : CFunc :=
  { name := "_Py_PrintSpecializationStats"
    pyFile := "Python/pystats.c"
    lineStart := 688
    lineEnd := 752
    params := ["to_file"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.var "to_file")])) (.seq (.exprStmt (.call "stats_merge_all" [])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "stats" (.field (.field (.var "tstate") "interp") "pystats_struct")) (.seq (.ifElse (.binop .eq (.var "stats") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "is_zero" (.binop .and (.binop .and (.binop .and (.call "mem_is_zero" [(.field (.var "stats") "gc_stats"), (.opaque "sizeof_" [])]) (.call "mem_is_zero" [(.unop .addr (.field (.var "stats") "opcode_stats")), (.opaque "sizeof_" [])])) (.call "mem_is_zero" [(.unop .addr (.field (.var "stats") "call_stats")), (.opaque "sizeof_" [])])) (.call "mem_is_zero" [(.unop .addr (.field (.var "stats") "object_stats")), (.opaque "sizeof_" [])]))) (.seq (.ifElse (.var "is_zero") (.ret (.int 0)) .nop) (.seq (.assignLocal "out" (.var "stderr")) (.seq (.ifElse (.var "to_file") (.seq (.assignLocal "dirname" (.str "/tmp/py_stats/")) (.seq (.exprStmt (.call "_PyOS_URandomNonblock" [(.var "rand"), (.int 20)])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 20)) (.seq (.seq (.assignIndex (.var "hex_name") (.binop .mul (.int 2) (.var "i")) (.index (.var "Py_hexdigits") (.binop .band (.index (.var "rand") (.var "i")) (.int 15)))) (.assignIndex (.var "hex_name") (.binop .add (.binop .mul (.int 2) (.var "i")) (.int 1)) (.index (.var "Py_hexdigits") (.binop .band (.binop .shr (.index (.var "rand") (.var "i")) (.int 4)) (.int 15))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignIndex (.var "hex_name") (.int 40) (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.binop .add (.binop .add (.call "strlen" [(.var "dirname")]) (.int 40)) (.call "strlen" [(.str ".txt")])) (.int 64))])) (.seq (.exprStmt (.call "sprintf" [(.var "buf"), (.str "%s%s.txt"), (.var "dirname"), (.var "hex_name")])) (.seq (.callAssign "fout" "fopen" [(.var "buf"), (.str "w")]) (.ifElse (.var "fout") (.assignLocal "out" (.var "fout")) .nop)))))))) (.exprStmt (.call "fprintf" [(.var "out"), (.str "Specialization stats:\\n")]))) (.seq (.exprStmt (.call "print_stats" [(.var "out"), (.var "stats")])) (.seq (.ifElse (.binop .ne (.var "out") (.var "stderr")) (.exprStmt (.call "fclose" [(.var "out")])) .nop) (.ret (.int 1))))))))))))) }

def c_Python_pystats_c__Py_PrintSpecializationStats_L688_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_to_file : CVal),
    (let s_1 := defaultCEnv "stats_merge_all" [] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; (((evalBinOp .eq (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "interp") "pystats_struct") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystats_c__Py_PrintSpecializationStats_L688_fn (fuel + 2)) [a_to_file] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "stats_merge_all" [] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "mem_is_zero" [(fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "interp") "pystats_struct") "gc_stats"), (CVal.opaque "sizeof_" [])] s_2.2; let s_4 := defaultCEnv "mem_is_zero" [(evalUnOp .addr (fieldVal s_3.2 (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "interp") "pystats_struct") "opcode_stats")), (CVal.opaque "sizeof_" [])] s_3.2; let s_5 := defaultCEnv "mem_is_zero" [(evalUnOp .addr (fieldVal s_4.2 (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "interp") "pystats_struct") "call_stats")), (CVal.opaque "sizeof_" [])] s_4.2; let s_6 := defaultCEnv "mem_is_zero" [(evalUnOp .addr (fieldVal s_5.2 (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "interp") "pystats_struct") "object_stats")), (CVal.opaque "sizeof_" [])] s_5.2; (((evalBinOp .eq (fieldVal s_2.2 (fieldVal s_2.2 s_2.1 "interp") "pystats_struct") (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .and s_3.1 s_4.1) s_5.1) s_6.1)).truthy = true → (callCFuncRet (c_Python_pystats_c__Py_PrintSpecializationStats_L688_fn (fuel + 2)) [a_to_file] h = (CVal.int 0))))

theorem c_Python_pystats_c__Py_PrintSpecializationStats_L688_thm : c_Python_pystats_c__Py_PrintSpecializationStats_L688_spec := by unfold c_Python_pystats_c__Py_PrintSpecializationStats_L688_spec c_Python_pystats_c__Py_PrintSpecializationStats_L688_fn; c_wp_loop

/-- Mirror of `Python/pystats.c:755-767` (`_PyStats_InterpInit`). -/
def c_Python_pystats_c__PyStats_InterpInit_L755_fn : CFunc :=
  { name := "_PyStats_InterpInit"
    pyFile := "Python/pystats.c"
    lineStart := 755
    lineEnd := 767
    params := ["interp"]
    body := (.seq (.ifElse (.field (.field (.var "interp") "config") "_pystats") (.seq (.assignField (.var "interp") "pystats_enabled" (.int 1)) (.seq (.assignField (.var "interp") "pystats_struct" (.call "PyMem_RawCalloc" [(.int 1), (.opaque "sizeof_PyStats" [])])) (.ifElse (.binop .eq (.field (.var "interp") "pystats_struct") (.int 0)) (.ret (.opaque "compound_lit" [])) .nop))) .nop) (.ret (.opaque "compound_lit" []))) }

def c_Python_pystats_c__PyStats_InterpInit_L755_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((fieldVal h (h.fields o_interp "config") "_pystats")).truthy = false → (callCFuncRet c_Python_pystats_c__PyStats_InterpInit_L755_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" []))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(CVal.int 1), (CVal.opaque "sizeof_PyStats" [])] (h.setField o_interp "pystats_enabled" (CVal.int 1)); (((fieldVal h (h.fields o_interp "config") "_pystats")).truthy = true → ((evalBinOp .eq ((s_1.2.setField o_interp "pystats_struct" s_1.1).fields o_interp "pystats_struct") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_pystats_c__PyStats_InterpInit_L755_fn [(CVal.ptr o_interp)] h).fields o_interp "pystats_enabled" = (CVal.int 1) ∧ (callCFuncHeap c_Python_pystats_c__PyStats_InterpInit_L755_fn [(CVal.ptr o_interp)] h).fields o_interp "pystats_struct" = s_1.1 ∧ (∀ f' : String, f' ≠ "pystats_enabled" → f' ≠ "pystats_struct" → (callCFuncHeap c_Python_pystats_c__PyStats_InterpInit_L755_fn [(CVal.ptr o_interp)] h).fields o_interp f' = h.fields o_interp f') ∧ callCFuncRet c_Python_pystats_c__PyStats_InterpInit_L755_fn [(CVal.ptr o_interp)] h = (CVal.opaque "compound_lit" []))))

theorem c_Python_pystats_c__PyStats_InterpInit_L755_thm : c_Python_pystats_c__PyStats_InterpInit_L755_spec := by unfold c_Python_pystats_c__PyStats_InterpInit_L755_spec c_Python_pystats_c__PyStats_InterpInit_L755_fn; c_wp_loop

/-- Mirror of `Python/pystrhex.c:116-254` (`_Py_strhex_impl`). -/
def c_Python_pystrhex_c__Py_strhex_impl_L116_fn (fuel : Nat) : CFunc :=
  { name := "_Py_strhex_impl"
    pyFile := "Python/pystrhex.c"
    lineStart := 116
    lineEnd := 254
    params := ["argbuf", "arglen", "sep", "bytes_per_sep_group", "return_bytes"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "arglen") (.int 0))])) (.seq (.assignLocal "sep_char" (.int 0)) (.seq (.ifElse (.var "sep") (.seq (.callAssign "seplen" "PyObject_Size" [(.var "sep")]) (.seq (.ifElse (.binop .lt (.var "seplen") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "seplen") (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "sep must be length 1.")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "sep")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.ifElse (.binop .ne (.field (.field (.var "sep") "state") "kind") (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "sep must be ASCII.")])) (.ret (.int 0))) .nop) (.callAssign "sep_char" "PyUnicode_READ_CHAR" [(.var "sep"), (.int 0)])) (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "sep")]), (.binop .shl (.int 1) (.int 27))]) (.assignLocal "sep_char" (.index (.call "__cwp_PyBytes_AS_STRING" [(.var "sep")]) (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "sep must be str or bytes.")])) (.ret (.int 0))))) (.ifElse (.binop .and (.binop .gt (.var "sep_char") (.int 127)) (.unop .not (.var "return_bytes"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "sep must be ASCII.")])) (.ret (.int 0))) .nop))))) (.assignLocal "bytes_per_sep_group" (.int 0))) (.seq (.assignLocal "abs_bytes_per_sep" (.ite (.binop .ge (.var "bytes_per_sep_group") (.int 0)) (.var "bytes_per_sep_group") (.binop .add (.unop .neg (.binop .add (.var "bytes_per_sep_group") (.int 1))) (.int 1)))) (.seq (.assignLocal "resultlen" (.int 0)) (.seq (.ifElse (.binop .and (.var "bytes_per_sep_group") (.binop .gt (.var "arglen") (.int 0))) (.assignLocal "resultlen" (.binop .div (.binop .sub (.var "arglen") (.int 1)) (.var "abs_bytes_per_sep"))) .nop) (.seq (.ifElse (.binop .ge (.var "arglen") (.binop .sub (.binop .div (.int 9223372036854775807) (.int 2)) (.var "resultlen"))) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignLocal "resultlen" (.binop .add (.var "resultlen") (.binop .mul (.var "arglen") (.int 2)))) (.seq (.ifElse (.binop .ge (.var "abs_bytes_per_sep") (.var "arglen")) (.seq (.assignLocal "bytes_per_sep_group" (.int 0)) (.assignLocal "abs_bytes_per_sep" (.int 0))) .nop) (.seq (.ifElse (.var "return_bytes") (.seq (.callAssign "retval" "PyBytes_FromStringAndSize" [(.int 0), (.var "resultlen")]) (.seq (.ifElse (.unop .not (.var "retval")) (.ret (.int 0)) .nop) (.callAssign "retbuf" "__cwp_PyBytes_AS_STRING" [(.var "retval")]))) (.seq (.callAssign "retval" "PyUnicode_New" [(.var "resultlen"), (.int 127)]) (.seq (.ifElse (.unop .not (.var "retval")) (.ret (.int 0)) .nop) (.callAssign "retbuf" "_PyUnicode_DATA" [(.var "retval")])))) (.seq (.ifElse (.binop .eq (.var "bytes_per_sep_group") (.int 0)) (.ifElse (.binop .ge (.var "arglen") (.int 16)) (.exprStmt (.call "_Py_hexlify_simd" [(.var "argbuf"), (.var "retbuf"), (.var "arglen")])) (.exprStmt (.call "_Py_hexlify_scalar" [(.var "argbuf"), (.var "retbuf"), (.var "arglen")]))) (.seq (.assignLocal "chunks" (.binop .div (.binop .sub (.var "arglen") (.int 1)) (.var "abs_bytes_per_sep"))) (.ifElse (.binop .lt (.var "bytes_per_sep_group") (.int 0)) (.seq (.assignLocal "i" (.int 0)) (.seq (.seq (.assignLocal "chunk" (.int 0)) (.whileLoop fuel (.binop .lt (.var "chunk") (.var "chunks")) (.seq (.seq (.seq (.assignLocal "k" (.int 0)) (.whileLoop fuel (.binop .lt (.var "k") (.var "abs_bytes_per_sep")) (.seq (.seq (.assignLocal "c" (.index (.var "argbuf") (.binop .add (.var "i") (.int 1)))) (.seq (.assignIndex (.var "retbuf") (.binop .add (.var "j") (.int 1)) (.index (.var "Py_hexdigits") (.binop .shr (.var "c") (.int 4)))) (.assignIndex (.var "retbuf") (.binop .add (.var "j") (.int 1)) (.index (.var "Py_hexdigits") (.binop .band (.var "c") (.int 15)))))) (.assignLocal "k" (.binop .add (.var "k") (.int 1)))))) (.assignIndex (.var "retbuf") (.binop .add (.var "j") (.int 1)) (.var "sep_char"))) (.assignLocal "chunk" (.binop .add (.var "chunk") (.int 1)))))) (.seq (.whileLoop fuel (.binop .lt (.var "i") (.var "arglen")) (.seq (.assignLocal "c" (.index (.var "argbuf") (.binop .add (.var "i") (.int 1)))) (.seq (.assignIndex (.var "retbuf") (.binop .add (.var "j") (.int 1)) (.index (.var "Py_hexdigits") (.binop .shr (.var "c") (.int 4)))) (.assignIndex (.var "retbuf") (.binop .add (.var "j") (.int 1)) (.index (.var "Py_hexdigits") (.binop .band (.var "c") (.int 15))))))) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "j") (.var "resultlen"))]))))) (.seq (.assignLocal "i" (.binop .sub (.var "arglen") (.int 1))) (.seq (.assignLocal "j" (.binop .sub (.var "resultlen") (.int 1))) (.seq (.seq (.assignLocal "chunk" (.int 0)) (.whileLoop fuel (.binop .lt (.var "chunk") (.var "chunks")) (.seq (.seq (.seq (.assignLocal "k" (.int 0)) (.whileLoop fuel (.binop .lt (.var "k") (.var "abs_bytes_per_sep")) (.seq (.seq (.assignLocal "c" (.index (.var "argbuf") (.binop .sub (.var "i") (.int 1)))) (.seq (.assignIndex (.var "retbuf") (.binop .sub (.var "j") (.int 1)) (.index (.var "Py_hexdigits") (.binop .band (.var "c") (.int 15)))) (.assignIndex (.var "retbuf") (.binop .sub (.var "j") (.int 1)) (.index (.var "Py_hexdigits") (.binop .shr (.var "c") (.int 4)))))) (.assignLocal "k" (.binop .add (.var "k") (.int 1)))))) (.assignIndex (.var "retbuf") (.binop .sub (.var "j") (.int 1)) (.var "sep_char"))) (.assignLocal "chunk" (.binop .add (.var "chunk") (.int 1)))))) (.seq (.whileLoop fuel (.binop .ge (.var "i") (.int 0)) (.seq (.assignLocal "c" (.index (.var "argbuf") (.binop .sub (.var "i") (.int 1)))) (.seq (.assignIndex (.var "retbuf") (.binop .sub (.var "j") (.int 1)) (.index (.var "Py_hexdigits") (.binop .band (.var "c") (.int 15)))) (.assignIndex (.var "retbuf") (.binop .sub (.var "j") (.int 1)) (.index (.var "Py_hexdigits") (.binop .shr (.var "c") (.int 4))))))) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "j") (.unop .neg (.int 1)))]))))))))) (.ret (.var "retval"))))))))))))) }

def c_Python_pystrhex_c__Py_strhex_impl_L116_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_argbuf : Nat) (a_arglen : CVal) (o_sep : Nat) (a_bytes_per_sep_group : CVal) (a_return_bytes : CVal),
    (let s_1 := defaultCEnv "PyObject_Size" [(CVal.ptr o_sep)] h; (((CVal.ptr o_sep)).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystrhex_c__Py_strhex_impl_L116_fn (fuel + 2)) [(CVal.ptr o_argbuf), a_arglen, (CVal.ptr o_sep), a_bytes_per_sep_group, a_return_bytes] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_Size" [(CVal.ptr o_sep)] h; (((CVal.ptr o_sep)).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 1))).truthy = true → ((callCFuncHeap (c_Python_pystrhex_c__Py_strhex_impl_L116_fn (fuel + 2)) [(CVal.ptr o_argbuf), a_arglen, (CVal.ptr o_sep), a_bytes_per_sep_group, a_return_bytes] h).exc.isSome = true ∧ callCFuncRet (c_Python_pystrhex_c__Py_strhex_impl_L116_fn (fuel + 2)) [(CVal.ptr o_argbuf), a_arglen, (CVal.ptr o_sep), a_bytes_per_sep_group, a_return_bytes] h = (CVal.int 0))))

theorem c_Python_pystrhex_c__Py_strhex_impl_L116_thm : c_Python_pystrhex_c__Py_strhex_impl_L116_spec := by unfold c_Python_pystrhex_c__Py_strhex_impl_L116_spec c_Python_pystrhex_c__Py_strhex_impl_L116_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:118-191` (`_PyRun_InteractiveLoop`). -/
def c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_fn (fuel : Nat) : CFunc :=
  { name := "_PyRun_InteractiveLoop"
    pyFile := "Python/pythonrun.c"
    lineStart := 118
    lineEnd := 191
    params := ["fp", "filename", "flags"]
    body := (.seq (.assignLocal "local_flags" (.opaque "compound_lit" [])) (.seq (.ifElse (.binop .eq (.var "flags") (.int 0)) (.assignLocal "flags" (.unop .addr (.var "local_flags"))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:ps1" [])), (.unop .addr (.var "v"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.callAssign "v" "PyUnicode_FromString" [(.str ">>> ")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.ifElse (.binop .lt (.call "_PySys_SetAttr" [(.unop .addr (.opaque "_Py_ID:ps1" [])), (.var "v")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "v")])) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:ps2" [])), (.unop .addr (.var "v"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.callAssign "v" "PyUnicode_FromString" [(.str "... ")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.ifElse (.binop .lt (.call "_PySys_SetAttr" [(.unop .addr (.opaque "_Py_ID:ps2" [])), (.var "v")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "v")])) (.seq (.assignLocal "nomem_count" (.int 0)) (.seq (.seq (.seq (.callAssign "ret" "_PyRun_InteractiveOne" [(.var "fp"), (.var "filename"), (.var "flags")]) (.ifElse (.binop .and (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_MemoryError")]) (.ifElse (.binop .gt (.binop .add (.var "nomem_count") (.int 1)) (.int 16)) (.ret (.int 0)) .nop) (.assignLocal "nomem_count" (.int 0))) (.seq (.assignLocal "inspect" (.field (.call "_Py_GetConfig" []) "inspect")) (.seq (.ifElse (.binop .and (.unop .not (.var "inspect")) (.call "PyErr_ExceptionMatches" [(.var "PyExc_SystemExit")])) (.ret (.int 0)) .nop) (.exprStmt (.call "PyErr_Print" []))))) (.assignLocal "nomem_count" (.int 0)))) (.whileLoop fuel (.binop .ne (.var "ret") (.int 11)) (.seq (.callAssign "ret" "_PyRun_InteractiveOne" [(.var "fp"), (.var "filename"), (.var "flags")]) (.ifElse (.binop .and (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_MemoryError")]) (.ifElse (.binop .gt (.binop .add (.var "nomem_count") (.int 1)) (.int 16)) (.ret (.int 0)) .nop) (.assignLocal "nomem_count" (.int 0))) (.seq (.assignLocal "inspect" (.field (.call "_Py_GetConfig" []) "inspect")) (.seq (.ifElse (.binop .and (.unop .not (.var "inspect")) (.call "PyErr_ExceptionMatches" [(.var "PyExc_SystemExit")])) (.ret (.int 0)) .nop) (.exprStmt (.call "PyErr_Print" []))))) (.assignLocal "nomem_count" (.int 0)))))) (.ret (.unop .addr (.opaque "Py_None" []))))))))))))) }

def c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:ps1" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .eq a_flags (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_fn (fuel + 2)) [a_fp, a_filename, a_flags] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:ps1" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "Py_XDECREF" [CVal.null] s_1.2; let s_3 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:ps2" [])), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq a_flags (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_fn (fuel + 2)) [a_fp, a_filename, a_flags] h = (CVal.int 0))))

theorem c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_thm : c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_spec := by unfold c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_spec c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:216-300` (`pyrun_one_parse_ast`). -/
def c_Python_pythonrun_c_pyrun_one_parse_ast_L216_fn : CFunc :=
  { name := "pyrun_one_parse_ast"
    pyFile := "Python/pythonrun.c"
    lineStart := 216
    lineEnd := 300
    params := ["fp", "filename", "flags", "arena", "pmod", "interactive_src"]
    body := (.seq (.assignLocal "encoding_obj" (.int 0)) (.seq (.assignLocal "encoding" (.int 0)) (.seq (.ifElse (.binop .eq (.var "fp") (.var "stdin")) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:stdin" [])), (.unop .addr (.var "attr"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.ifElse (.binop .and (.binop .ne (.var "attr") (.int 0)) (.binop .ne (.var "attr") (.unop .addr (.opaque "Py_None" [])))) (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "attr"), (.unop .addr (.opaque "_Py_ID:encoding" [])), (.unop .addr (.var "encoding_obj"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.ifElse (.binop .and (.var "encoding_obj") (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "encoding_obj")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.callAssign "encoding" "PyUnicode_AsUTF8" [(.var "encoding_obj")]) (.ifElse (.unop .not (.var "encoding")) (.exprStmt (.call "PyErr_Clear" [])) .nop)) .nop)) .nop)) (.exprStmt (.call "Py_XDECREF" [(.var "attr")]))) .nop) (.seq (.assignLocal "ps1_obj" (.int 0)) (.seq (.assignLocal "ps1" (.str "")) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:ps1" [])), (.unop .addr (.var "attr"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.ifElse (.binop .ne (.var "attr") (.int 0)) (.seq (.callAssign "ps1_obj" "PyObject_Str" [(.var "attr")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "attr")])) (.ifElse (.binop .eq (.var "ps1_obj") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "ps1_obj")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.callAssign "ps1" "PyUnicode_AsUTF8" [(.var "ps1_obj")]) (.ifElse (.binop .eq (.var "ps1") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "ps1" (.str ""))) .nop)) .nop)))) .nop)) (.seq (.assignLocal "ps2_obj" (.int 0)) (.seq (.assignLocal "ps2" (.str "")) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:ps2" [])), (.unop .addr (.var "attr"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.ifElse (.binop .ne (.var "attr") (.int 0)) (.seq (.callAssign "ps2_obj" "PyObject_Str" [(.var "attr")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "attr")])) (.ifElse (.binop .eq (.var "ps2_obj") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "ps2_obj")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.callAssign "ps2" "PyUnicode_AsUTF8" [(.var "ps2_obj")]) (.ifElse (.binop .eq (.var "ps2") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "ps2" (.str ""))) .nop)) .nop)))) .nop)) (.seq (.assignLocal "errcode" (.int 0)) (.seq (.exprStmt (.call "_PyParser_InteractiveASTFromFile" [(.var "fp"), (.var "filename"), (.var "encoding"), (.int 256), (.var "ps1"), (.var "ps2"), (.var "flags")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "ps1_obj")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "ps2_obj")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "encoding_obj")])) (.seq (.ifElse (.binop .eq (.unop .deref (.var "pmod")) (.int 0)) (.seq (.ifElse (.binop .eq (.var "errcode") (.int 11)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 11))) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))))))))))))))) }

def c_Python_pythonrun_c_pyrun_one_parse_ast_L216_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_flags : CVal) (a_arena : CVal) (a_pmod : CVal) (a_interactive_src : CVal),
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stdin" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "Py_XDECREF" [CVal.null] (s_1.2.setExc none); let s_3 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:ps1" [])), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:ps2" [])), (evalUnOp .addr CVal.null)] (s_3.2.setExc none); (((evalBinOp .eq a_fp CVal.null)).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_pmod) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_pythonrun_c_pyrun_one_parse_ast_L216_fn [a_fp, a_filename, a_flags, a_arena, a_pmod, a_interactive_src] h).exc = none ∧ callCFuncRet c_Python_pythonrun_c_pyrun_one_parse_ast_L216_fn [a_fp, a_filename, a_flags, a_arena, a_pmod, a_interactive_src] h = (CVal.int 0))))

theorem c_Python_pythonrun_c_pyrun_one_parse_ast_L216_thm : c_Python_pythonrun_c_pyrun_one_parse_ast_L216_spec := by unfold c_Python_pythonrun_c_pyrun_one_parse_ast_L216_spec c_Python_pythonrun_c_pyrun_one_parse_ast_L216_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:306-375` (`_PyRun_InteractiveOne`). -/
def c_Python_pythonrun_c__PyRun_InteractiveOne_L306_fn : CFunc :=
  { name := "_PyRun_InteractiveOne"
    pyFile := "Python/pythonrun.c"
    lineStart := 306
    lineEnd := 375
    params := ["fp", "filename", "flags"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "filename")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expect str for filename, got %T"), (.var "filename")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "arena" "_PyArena_New" []) (.seq (.ifElse (.binop .eq (.var "arena") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "parse_res" "pyrun_one_parse_ast" [(.var "fp"), (.var "filename"), (.var "flags"), (.var "arena"), (.unop .addr (.var "mod")), (.unop .addr (.var "interactive_src"))]) (.seq (.ifElse (.binop .ne (.var "parse_res") (.int 0)) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.var "parse_res"))) .nop) (.seq (.callAssign "main_module" "PyImport_AddModuleRef" [(.str "__main__")]) (.seq (.ifElse (.binop .eq (.var "main_module") (.int 0)) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "main_dict" "PyModule_GetDict" [(.var "main_module")]) (.seq (.callAssign "res" "run_mod" [(.var "mod"), (.var "filename"), (.var "main_dict"), (.var "main_dict"), (.var "flags"), (.var "arena"), (.var "interactive_src")]) (.seq (.exprStmt (.call "Py_INCREF" [(.var "interactive_src")])) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "main_module")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.ifElse (.call "PyType_IsSubtype" [(.call "_Py_TYPE_impl" [(.var "exc")]), (.var "PyExc_SyntaxError")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "xs" "PyUnicode_Splitlines" [(.var "interactive_src"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "xs") (.int 0)) .nop .nop) (.seq (.callAssign "exc_lineno" "PyObject_GetAttr" [(.var "exc"), (.unop .addr (.opaque "_Py_ID:lineno" []))]) (.seq (.ifElse (.binop .eq (.var "exc_lineno") (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "xs")])) .nop) (.seq (.callAssign "n" "PyLong_AsInt" [(.var "exc_lineno")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "exc_lineno")])) (.seq (.ifElse (.binop .or (.binop .le (.var "n") (.int 0)) (.binop .gt (.var "n") (.call "PyList_GET_SIZE" [(.var "xs")]))) (.exprStmt (.call "Py_DECREF" [(.var "xs")])) .nop) (.seq (.assignLocal "line" (.index (.field (.var "xs") "ob_item") (.binop .sub (.var "n") (.int 1)))) (.seq (.exprStmt (.call "PyObject_SetAttr" [(.var "exc"), (.unop .addr (.opaque "_Py_ID:text" [])), (.var "line")])) (.exprStmt (.call "Py_DECREF" [(.var "xs")])))))))))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "interactive_src")])) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])) (.ret (.unop .neg (.int 1)))))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "interactive_src")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.seq (.exprStmt (.call "flush_io" [])) (.ret (.int 0)))))))))))))))))) }

def c_Python_pythonrun_c__PyRun_InteractiveOne_L306_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_filename] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Python_pythonrun_c__PyRun_InteractiveOne_L306_fn [a_fp, a_filename, a_flags] h).exc.isSome = true ∧ callCFuncRet c_Python_pythonrun_c__PyRun_InteractiveOne_L306_fn [a_fp, a_filename, a_flags] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_filename] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyArena_New" [] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_InteractiveOne_L306_fn [a_fp, a_filename, a_flags] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_pythonrun_c__PyRun_InteractiveOne_L306_thm : c_Python_pythonrun_c__PyRun_InteractiveOne_L306_spec := by unfold c_Python_pythonrun_c__PyRun_InteractiveOne_L306_spec c_Python_pythonrun_c__PyRun_InteractiveOne_L306_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:409-451` (`maybe_pyc_file`). -/
def c_Python_pythonrun_c_maybe_pyc_file_L409_fn : CFunc :=
  { name := "maybe_pyc_file"
    pyFile := "Python/pythonrun.c"
    lineStart := 409
    lineEnd := 451
    params := ["fp", "filename", "closeit"]
    body := (.seq (.callAssign "ext" "PyUnicode_FromString" [(.str ".pyc")]) (.seq (.ifElse (.binop .eq (.var "ext") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "endswith" "PyUnicode_Tailmatch" [(.var "filename"), (.var "ext"), (.int 0), (.int 9223372036854775807), (.unop .pos (.int 1))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ext")])) (.seq (.ifElse (.var "endswith") (.ret (.int 1)) .nop) (.seq (.ifElse (.unop .not (.var "closeit")) (.ret (.int 0)) .nop) (.seq (.assignLocal "halfmagic" (.binop .band (.call "PyImport_GetMagicNumber" []) (.int 65535))) (.seq (.assignLocal "ispyc" (.int 0)) (.seq (.ifElse (.binop .eq (.call "ftell" [(.var "fp")]) (.int 0)) (.seq (.ifElse (.binop .and (.binop .eq (.call "fread" [(.var "buf"), (.int 1), (.int 2), (.var "fp")]) (.int 2)) (.binop .eq (.binop .bor (.binop .shl (.index (.var "buf") (.int 1)) (.int 8)) (.index (.var "buf") (.int 0))) (.var "halfmagic"))) (.assignLocal "ispyc" (.int 1)) .nop) (.exprStmt (.call "rewind" [(.var "fp")]))) .nop) (.ret (.var "ispyc"))))))))))) }

def c_Python_pythonrun_c_maybe_pyc_file_L409_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_closeit : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str ".pyc")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_maybe_pyc_file_L409_fn [a_fp, a_filename, a_closeit] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str ".pyc")] h; let s_2 := defaultCEnv "PyUnicode_Tailmatch" [a_filename, s_1.1, (CVal.int 0), (CVal.int 9223372036854775807), (evalUnOp .pos (CVal.int 1))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Python_pythonrun_c_maybe_pyc_file_L409_fn [a_fp, a_filename, a_closeit] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str ".pyc")] h; let s_2 := defaultCEnv "PyUnicode_Tailmatch" [a_filename, s_1.1, (CVal.int 0), (CVal.int 9223372036854775807), (evalUnOp .pos (CVal.int 1))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → ((evalUnOp .not a_closeit)).truthy = true → (callCFuncRet c_Python_pythonrun_c_maybe_pyc_file_L409_fn [a_fp, a_filename, a_closeit] h = (CVal.int 0))))

theorem c_Python_pythonrun_c_maybe_pyc_file_L409_thm : c_Python_pythonrun_c_maybe_pyc_file_L409_spec := by unfold c_Python_pythonrun_c_maybe_pyc_file_L409_spec c_Python_pythonrun_c_maybe_pyc_file_L409_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:481-550` (`_PyRun_SimpleFile`). -/
def c_Python_pythonrun_c__PyRun_SimpleFile_L481_fn : CFunc :=
  { name := "_PyRun_SimpleFile"
    pyFile := "Python/pythonrun.c"
    lineStart := 481
    lineEnd := 550
    params := ["fp", "filename", "closeit", "flags"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "set_file_name" (.int 0)) (.seq (.callAssign "main_module" "PyImport_AddModuleRef" [(.str "__main__")]) (.seq (.ifElse (.binop .eq (.var "main_module") (.int 0)) .nop .nop) (.seq (.callAssign "dict" "PyModule_GetDict" [(.var "main_module")]) (.seq (.callAssign "has_file" "PyDict_ContainsString" [(.var "dict"), (.str "__file__")]) (.seq (.ifElse (.binop .lt (.var "has_file") (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.var "has_file")) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "dict"), (.str "__file__"), (.var "filename")]) (.int 0)) (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "python: failed to set __main__.__file__\\n")])) .nop) (.assignLocal "set_file_name" (.int 1))) .nop) (.seq (.callAssign "pyc" "maybe_pyc_file" [(.var "fp"), (.var "filename"), (.var "closeit")]) (.seq (.ifElse (.binop .lt (.var "pyc") (.int 0)) .nop .nop) (.seq (.ifElse (.var "pyc") (.seq (.ifElse (.var "closeit") (.exprStmt (.call "fclose" [(.var "fp")])) .nop) (.seq (.callAssign "pyc_fp" "Py_fopen" [(.var "filename"), (.str "rb")]) (.seq (.ifElse (.binop .eq (.var "pyc_fp") (.int 0)) (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "python: Can't reopen .pyc file\\n")])) .nop) (.seq (.ifElse (.binop .lt (.call "set_main_loader" [(.var "dict"), (.var "filename"), (.str "SourcelessFileLoader")]) (.int 0)) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "python: failed to set __main__.__loader__\\n")])) (.exprStmt (.call "fclose" [(.var "pyc_fp")]))) .nop) (.callAssign "res" "run_pyc_file" [(.var "pyc_fp"), (.var "dict"), (.var "dict"), (.var "flags")]))))) (.seq (.ifElse (.binop .and (.binop .or (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "filename")]), (.binop .shl (.int 1) (.int 28))])) (.unop .not (.call "PyUnicode_EqualToUTF8" [(.var "filename"), (.str "<stdin>")]))) (.binop .lt (.call "set_main_loader" [(.var "dict"), (.var "filename"), (.str "SourceFileLoader")]) (.int 0))) (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "python: failed to set __main__.__loader__\\n")])) .nop) (.callAssign "res" "_PyRun_File" [(.var "fp"), (.var "filename"), (.int 257), (.var "dict"), (.var "dict"), (.var "closeit"), (.var "flags")]))) (.seq (.exprStmt (.call "flush_io" [])) (.seq (.ifElse (.var "set_file_name") (.ifElse (.binop .lt (.call "PyDict_PopString" [(.var "dict"), (.str "__file__"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "python: failed to delete __main__.__file__\\n")])) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "res"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop)))) .nop) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "main_module")])) (.ret (.var "res")))))))))))))))) }

def c_Python_pythonrun_c__PyRun_SimpleFile_L481_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_closeit : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "PyImport_AddModuleRef" [(CVal.str "__main__")] h; let s_2 := defaultCEnv "PyModule_GetDict" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_ContainsString" [s_2.1, (CVal.str "__file__")] s_2.2; let s_4 := defaultCEnv "PyDict_SetItemString" [s_2.1, (CVal.str "__file__"), a_filename] s_3.2; let s_5 := defaultCEnv "fprintf" [CVal.null, (CVal.str "python: failed to set __main__.__file__\\n")] s_4.2; let s_6 := defaultCEnv "maybe_pyc_file" [a_fp, a_filename, a_closeit] s_5.2; let s_7 := defaultCEnv "fclose" [a_fp] s_6.2; let s_8 := defaultCEnv "Py_fopen" [a_filename, (CVal.str "rb")] s_7.2; let s_9 := defaultCEnv "fprintf" [CVal.null, (CVal.str "python: Can't reopen .pyc file\\n")] s_8.2; let s_10 := defaultCEnv "set_main_loader" [s_2.1, a_filename, (CVal.str "SourcelessFileLoader")] s_9.2; let s_11 := defaultCEnv "run_pyc_file" [s_8.1, s_2.1, s_2.1, a_flags] s_10.2; let s_12 := defaultCEnv "flush_io" [] s_11.2; let s_13 := defaultCEnv "PyDict_PopString" [s_2.1, (CVal.str "__file__"), (CVal.int 0)] s_12.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (s_6.1).truthy = true → (a_closeit).truthy = true → ((evalBinOp .eq s_8.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_10.1 (CVal.int 0))).truthy = false → ((CVal.int 1)).truthy = true → ((evalBinOp .lt s_13.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c__PyRun_SimpleFile_L481_fn [a_fp, a_filename, a_closeit, a_flags] h = s_11.1)))

theorem c_Python_pythonrun_c__PyRun_SimpleFile_L481_thm : c_Python_pythonrun_c__PyRun_SimpleFile_L481_spec := by unfold c_Python_pythonrun_c__PyRun_SimpleFile_L481_spec c_Python_pythonrun_c__PyRun_SimpleFile_L481_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:625-683` (`_Py_HandleSystemExitAndKeyboardInterrupt`). -/
def c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_fn : CFunc :=
  { name := "_Py_HandleSystemExitAndKeyboardInterrupt"
    pyFile := "Python/pythonrun.c"
    lineStart := 625
    lineEnd := 683
    params := ["exitcode_p"]
    body := (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_KeyboardInterrupt")]) (.seq (.exprStmt (.call "_Py_atomic_store_int" [(.unop .addr (.field (.field (.var "_PyRuntime") "signals") "unhandled_keyboard_interrupt")), (.int 1)])) (.ret (.int 0))) .nop) (.seq (.assignLocal "inspect" (.field (.call "_Py_GetConfig" []) "inspect")) (.seq (.ifElse (.var "inspect") (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_SystemExit")])) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "fflush" [(.var "stdout")])) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "code" "PyObject_GetAttr" [(.var "exc"), (.unop .addr (.opaque "_Py_ID:code" []))]) (.seq (.ifElse (.binop .eq (.var "code") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.ifElse (.call "parse_exit_code" [(.var "code"), (.var "exitcode_p")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "code")])) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "exc"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 1)))) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "exc"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "code")) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))))) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:stderr" [])), (.unop .addr (.var "sys_stderr"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) (.ifElse (.binop .and (.binop .ne (.var "sys_stderr") (.int 0)) (.binop .ne (.var "sys_stderr") (.unop .addr (.opaque "Py_None" [])))) (.ifElse (.binop .lt (.call "PyFile_WriteObject" [(.var "exc"), (.var "sys_stderr"), (.int 1)]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.ifElse (.binop .lt (.call "PyObject_Print" [(.var "exc"), (.var "stderr"), (.int 1)]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.exprStmt (.call "fflush" [(.var "stderr")]))))) (.seq (.exprStmt (.call "PySys_WriteStderr" [(.str "\\n")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "sys_stderr")])) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "exc"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.exprStmt (.int 1)) (.ret (.int 1)))))))))))))))) }

def c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_spec : Prop :=
  ∀ (h : CHeap) (a_exitcode_p : CVal),
    (let s_1 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h; ((s_1.1).truthy = true → (callCFuncRet c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_fn [a_exitcode_p] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h; let s_2 := defaultCEnv "_Py_GetConfig" [] s_1.2; ((s_1.1).truthy = false → ((fieldVal s_2.2 s_2.1 "inspect")).truthy = true → (callCFuncRet c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_fn [a_exitcode_p] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] h; let s_2 := defaultCEnv "_Py_GetConfig" [] s_1.2; let s_3 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_2.2; ((s_1.1).truthy = false → ((fieldVal s_2.2 s_2.1 "inspect")).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_fn [a_exitcode_p] h = (CVal.int 0))))

theorem c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_thm : c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_spec := by unfold c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_spec c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1135-1198` (`_PyErr_Display`). -/
def c_Python_pythonrun_c__PyErr_Display_L1135_fn : CFunc :=
  { name := "_PyErr_Display"
    pyFile := "Python/pythonrun.c"
    lineStart := 1135
    lineEnd := 1198
    params := ["file", "unused", "value", "tb"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 30))]) (.binop .ne (.var "tb") (.int 0))) (.call "_Py_IS_TYPE_impl" [(.var "tb"), (.unop .addr (.var "PyTraceBack_Type"))])) (.seq (.callAssign "cur_tb" "PyException_GetTraceback" [(.var "value")]) (.ifElse (.binop .eq (.var "cur_tb") (.int 0)) (.exprStmt (.call "PyException_SetTraceback" [(.var "value"), (.var "tb")])) (.exprStmt (.call "Py_DECREF" [(.var "cur_tb")])))) .nop) (.seq (.callAssign "print_exception_fn" "PyImport_ImportModuleAttrString" [(.str "traceback"), (.str "_print_exception_bltin")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "print_exception_fn") (.int 0)) (.unop .not (.call "PyCallable_Check" [(.var "print_exception_fn")]))) (.exprStmt (.call "Py_XDECREF" [(.var "print_exception_fn")])) .nop) (.seq (.callAssign "result" "PyObject_CallOneArg" [(.var "print_exception_fn"), (.var "value")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "print_exception_fn")])) (.seq (.ifElse (.var "result") (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret .void)) .nop) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.assignField (.var "ctx") "file" (.var "file")) (.seq (.assignField (.var "ctx") "seen" (.call "PySet_New" [(.int 0)])) (.seq (.ifElse (.binop .eq (.field (.var "ctx") "seen") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.ifElse (.binop .lt (.call "print_exception_recursive" [(.unop .addr (.var "ctx")), (.var "value")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.exprStmt (.call "PyObject_Dump" [(.var "value")])) (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "lost sys.stderr\\n")])))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.field (.var "ctx") "seen")])) (.ifElse (.binop .lt (.call "_PyFile_Flush" [(.var "file")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop))))))))))))))) }

def c_Python_pythonrun_c__PyErr_Display_L1135_spec : Prop :=
  ∀ (h : CHeap) (a_file : CVal) (a_unused : CVal) (a_value : CVal) (a_tb : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_value] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_tb, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyException_GetTraceback" [a_value] s_3.2; let s_5 := defaultCEnv "PyException_SetTraceback" [a_value, a_tb] s_4.2; let s_6 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "traceback"), (CVal.str "_print_exception_bltin")] s_5.2; let s_7 := defaultCEnv "PyCallable_Check" [s_6.1] s_6.2; let s_8 := defaultCEnv "Py_XDECREF" [s_6.1] s_7.2; let s_9 := defaultCEnv "PyObject_CallOneArg" [s_6.1, a_value] s_8.2; (((evalBinOp .and (evalBinOp .and s_2.1 (evalBinOp .ne a_tb (CVal.int 0))) s_3.1)).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq s_6.1 (CVal.int 0)) (evalUnOp .not s_7.1))).truthy = true → (s_9.1).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyErr_Display_L1135_fn [a_file, a_unused, a_value, a_tb] h = CVal.void)))

theorem c_Python_pythonrun_c__PyErr_Display_L1135_thm : c_Python_pythonrun_c__PyErr_Display_L1135_spec := by unfold c_Python_pythonrun_c__PyErr_Display_L1135_spec c_Python_pythonrun_c__PyErr_Display_L1135_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1248-1291` (`_PyRun_String`). -/
def c_Python_pythonrun_c__PyRun_String_L1248_fn : CFunc :=
  { name := "_PyRun_String"
    pyFile := "Python/pythonrun.c"
    lineStart := 1248
    lineEnd := 1291
    params := ["str", "name", "start", "globals", "locals", "flags", "generate_new_source"]
    body := (.seq (.ifElse (.binop .lt (.call "check_start" [(.var "start")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "ret" (.int 0)) (.seq (.callAssign "arena" "_PyArena_New" []) (.seq (.ifElse (.binop .eq (.var "arena") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "source" (.int 0)) (.seq (.ifElse (.var "name") (.seq (.callAssign "source" "PyUnicode_FromString" [(.var "str")]) (.ifElse (.unop .not (.var "source")) (.exprStmt (.call "PyErr_Clear" [])) .nop)) (.assignLocal "name" (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_anon_string" [])))) (.seq (.assignLocal "module" (.int 0)) (.seq (.ifElse (.binop .and (.var "globals") (.binop .lt (.call "PyDict_GetItemStringRef" [(.var "globals"), (.str "__name__"), (.unop .addr (.var "module"))]) (.int 0))) .nop .nop) (.seq (.callAssign "mod" "_PyParser_ASTFromString" [(.var "str"), (.var "name"), (.var "start"), (.var "flags"), (.var "arena"), (.var "module")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "module")])) (.seq (.ifElse (.binop .ne (.var "mod") (.int 0)) (.callAssign "ret" "run_mod" [(.var "mod"), (.var "name"), (.var "globals"), (.var "locals"), (.var "flags"), (.var "arena"), (.var "source")]) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "source")])) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.var "ret"))))))))))))))) }

def c_Python_pythonrun_c__PyRun_String_L1248_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_name : CVal) (a_start : CVal) (a_globals : CVal) (a_locals : CVal) (a_flags : CVal) (a_generate_new_source : CVal),
    (let s_1 := defaultCEnv "check_start" [a_start] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_String_L1248_fn [a_str, a_name, a_start, a_globals, a_locals, a_flags, a_generate_new_source] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_start" [a_start] h; let s_2 := defaultCEnv "_PyArena_New" [] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_String_L1248_fn [a_str, a_name, a_start, a_globals, a_locals, a_flags, a_generate_new_source] h = (CVal.int 0))))

theorem c_Python_pythonrun_c__PyRun_String_L1248_thm : c_Python_pythonrun_c__PyRun_String_L1248_spec := by unfold c_Python_pythonrun_c__PyRun_String_L1248_spec c_Python_pythonrun_c__PyRun_String_L1248_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1378-1399` (`run_eval_code_obj`). -/
def c_Python_pythonrun_c_run_eval_code_obj_L1378_fn : CFunc :=
  { name := "run_eval_code_obj"
    pyFile := "Python/pythonrun.c"
    lineStart := 1378
    lineEnd := 1399
    params := ["tstate", "co", "globals", "locals"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.var "globals")) (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "globals")]), (.binop .shl (.int 1) (.int 29))]) (.call "PyObject_TypeCheck" [(.var "globals"), (.unop .addr (.var "PyFrozenDict_Type"))])))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "globals must be a real dict or a real frozendict")])) (.ret (.int 0))) .nop) (.seq (.callAssign "has_builtins" "PyDict_ContainsString" [(.var "globals"), (.str "__builtins__")]) (.seq (.ifElse (.binop .lt (.var "has_builtins") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.var "has_builtins")) (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "globals"), (.str "__builtins__"), (.field (.field (.var "tstate") "interp") "builtins")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.ret (.call "PyEval_EvalCode" [(.var "co"), (.var "globals"), (.var "locals")])))))) }

def c_Python_pythonrun_c_run_eval_code_obj_L1378_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_co : CVal) (a_globals : CVal) (a_locals : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_globals, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .or (evalUnOp .not a_globals) (evalUnOp .not (evalBinOp .or s_2.1 s_3.1)))).truthy = true → ((callCFuncHeap c_Python_pythonrun_c_run_eval_code_obj_L1378_fn [(CVal.ptr o_tstate), a_co, a_globals, a_locals] h).exc.isSome = true ∧ callCFuncRet c_Python_pythonrun_c_run_eval_code_obj_L1378_fn [(CVal.ptr o_tstate), a_co, a_globals, a_locals] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_globals] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; let s_3 := defaultCEnv "PyObject_TypeCheck" [a_globals, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyDict_ContainsString" [a_globals, (CVal.str "__builtins__")] s_3.2; (((evalBinOp .or (evalUnOp .not a_globals) (evalUnOp .not (evalBinOp .or s_2.1 s_3.1)))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_run_eval_code_obj_L1378_fn [(CVal.ptr o_tstate), a_co, a_globals, a_locals] h = (CVal.int 0))))

theorem c_Python_pythonrun_c_run_eval_code_obj_L1378_thm : c_Python_pythonrun_c_run_eval_code_obj_L1378_spec := by unfold c_Python_pythonrun_c_run_eval_code_obj_L1378_spec c_Python_pythonrun_c_run_eval_code_obj_L1378_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1425-1504` (`run_mod`). -/
def c_Python_pythonrun_c_run_mod_L1425_fn : CFunc :=
  { name := "run_mod"
    pyFile := "Python/pythonrun.c"
    lineStart := 1425
    lineEnd := 1504
    params := ["mod", "filename", "globals", "locals", "flags", "arena", "interactive_src", "generate_new_source"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "interactive_filename" (.var "filename")) (.seq (.ifElse (.var "interactive_src") (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.ifElse (.var "generate_new_source") (.callAssign "interactive_filename" "get_interactive_filename" [(.var "filename"), (.binop .add (.field (.var "interp") "_interactive_src_count") (.int 1))]) (.exprStmt (.call "Py_INCREF" [(.var "interactive_filename")]))) (.ifElse (.binop .eq (.var "interactive_filename") (.int 0)) (.ret (.int 0)) .nop))) .nop) (.seq (.assignLocal "module" (.int 0)) (.seq (.ifElse (.binop .and (.var "globals") (.binop .lt (.call "PyDict_GetItemStringRef" [(.var "globals"), (.str "__name__"), (.unop .addr (.var "module"))]) (.int 0))) (.seq (.ifElse (.var "interactive_src") (.exprStmt (.call "Py_DECREF" [(.var "interactive_filename")])) .nop) (.ret (.int 0))) .nop) (.seq (.callAssign "co" "_PyAST_Compile" [(.var "mod"), (.var "interactive_filename"), (.var "flags"), (.unop .neg (.int 1)), (.var "arena"), (.var "module")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "module")])) (.seq (.ifElse (.binop .eq (.var "co") (.int 0)) (.seq (.ifElse (.var "interactive_src") (.exprStmt (.call "Py_DECREF" [(.var "interactive_filename")])) .nop) (.ret (.int 0))) .nop) (.seq (.ifElse (.var "interactive_src") (.seq (.callAssign "print_tb_func" "PyImport_ImportModuleAttrString" [(.str "linecache"), (.str "_register_code")]) (.seq (.ifElse (.binop .eq (.var "print_tb_func") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "co")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "interactive_filename")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.unop .not (.call "PyCallable_Check" [(.var "print_tb_func")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "co")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "interactive_filename")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "print_tb_func")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "linecache._register_code is not callable")])) (.ret (.int 0)))))) .nop) (.seq (.callAssign "result" "PyObject_CallFunction" [(.var "print_tb_func"), (.str "OOO"), (.var "co"), (.var "interactive_src"), (.var "filename")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "interactive_filename")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "print_tb_func")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result")])) (.ifElse (.unop .not (.var "result")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "co")])) (.ret (.int 0))) .nop)))))))) .nop) (.seq (.ifElse (.binop .lt (.call "_PySys_Audit" [(.var "tstate"), (.str "exec"), (.str "O"), (.var "co")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "co")])) (.ret (.int 0))) .nop) (.seq (.callAssign "v" "run_eval_code_obj" [(.var "tstate"), (.var "co"), (.var "globals"), (.var "locals")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "co")])) (.ret (.var "v")))))))))))))) }

def c_Python_pythonrun_c_run_mod_L1425_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_filename : CVal) (a_globals : CVal) (a_locals : CVal) (a_flags : CVal) (a_arena : CVal) (a_interactive_src : CVal) (a_generate_new_source : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "get_interactive_filename" [a_filename, (evalBinOp .add (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "_interactive_src_count") (CVal.int 1))] s_1.2; ((a_interactive_src).truthy = true → (a_generate_new_source).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_run_mod_L1425_fn [a_mod, a_filename, a_globals, a_locals, a_flags, a_arena, a_interactive_src, a_generate_new_source] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "get_interactive_filename" [a_filename, (evalBinOp .add (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "_interactive_src_count") (CVal.int 1))] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemStringRef" [a_globals, (CVal.str "__name__"), (evalUnOp .addr (CVal.int 0))] s_2.2; ((a_interactive_src).truthy = true → (a_generate_new_source).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and a_globals (evalBinOp .lt s_3.1 (CVal.int 0)))).truthy = true → (a_interactive_src).truthy = true → (callCFuncRet c_Python_pythonrun_c_run_mod_L1425_fn [a_mod, a_filename, a_globals, a_locals, a_flags, a_arena, a_interactive_src, a_generate_new_source] h = (CVal.int 0))))

theorem c_Python_pythonrun_c_run_mod_L1425_thm : c_Python_pythonrun_c_run_mod_L1425_spec := by unfold c_Python_pythonrun_c_run_mod_L1425_spec c_Python_pythonrun_c_run_mod_L1425_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1507-1547` (`run_pyc_file`). -/
def c_Python_pythonrun_c_run_pyc_file_L1507_fn : CFunc :=
  { name := "run_pyc_file"
    pyFile := "Python/pythonrun.c"
    lineStart := 1507
    lineEnd := 1547
    params := ["fp", "globals", "locals", "flags"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "magic" "PyMarshal_ReadLongFromFile" [(.var "fp")]) (.seq (.ifElse (.binop .ne (.var "magic") (.call "PyImport_GetMagicNumber" [])) (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Bad magic number in .pyc file")])) .nop) .nop) (.seq (.exprStmt (.call "PyMarshal_ReadLongFromFile" [(.var "fp")])) (.seq (.exprStmt (.call "PyMarshal_ReadLongFromFile" [(.var "fp")])) (.seq (.exprStmt (.call "PyMarshal_ReadLongFromFile" [(.var "fp")])) (.seq (.ifElse (.call "PyErr_Occurred" []) .nop .nop) (.seq (.callAssign "v" "PyMarshal_ReadLastObjectFromFile" [(.var "fp")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "v") (.int 0)) (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "v"), (.unop .addr (.var "PyCode_Type"))]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "v")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Bad code object in .pyc file")]))) .nop) (.seq (.exprStmt (.call "fclose" [(.var "fp")])) (.seq (.assignLocal "co" (.var "v")) (.seq (.callAssign "v" "run_eval_code_obj" [(.var "tstate"), (.var "co"), (.var "globals"), (.var "locals")]) (.seq (.ifElse (.binop .and (.var "v") (.var "flags")) (.assignField (.var "flags") "cf_flags" (.binop .bor (.field (.var "flags") "cf_flags") (.binop .band (.field (.var "co") "co_flags") (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.int 131072) (.int 262144)) (.int 524288)) (.int 1048576)) (.int 2097152)) (.int 4194304)) (.int 8388608)) (.int 16777216))))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "co")])) (.seq (.ret (.var "v")) (.seq (.exprStmt (.call "fclose" [(.var "fp")])) (.ret (.int 0)))))))))))))))))) }

def c_Python_pythonrun_c_run_pyc_file_L1507_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_globals : CVal) (a_locals : CVal) (o_flags : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyMarshal_ReadLongFromFile" [a_fp] s_1.2; let s_3 := defaultCEnv "PyImport_GetMagicNumber" [] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; let s_5 := defaultCEnv "PyErr_SetString" [CVal.null, (CVal.str "Bad magic number in .pyc file")] s_4.2; let s_6 := defaultCEnv "PyMarshal_ReadLongFromFile" [a_fp] s_5.2; let s_7 := defaultCEnv "PyMarshal_ReadLongFromFile" [a_fp] s_6.2; let s_8 := defaultCEnv "PyMarshal_ReadLongFromFile" [a_fp] s_7.2; let s_9 := defaultCEnv "PyErr_Occurred" [] s_8.2; let s_10 := defaultCEnv "PyMarshal_ReadLastObjectFromFile" [a_fp] s_9.2; let s_11 := defaultCEnv "_Py_IS_TYPE_impl" [s_10.1, (evalUnOp .addr CVal.null)] s_10.2; let s_12 := defaultCEnv "fclose" [a_fp] s_11.2; let s_13 := defaultCEnv "run_eval_code_obj" [s_1.1, s_10.1, a_globals, a_locals] s_12.2; (((evalBinOp .ne s_2.1 s_3.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → (s_9.1).truthy = true → ((evalBinOp .or (evalBinOp .eq s_10.1 (CVal.int 0)) (evalUnOp .not s_11.1))).truthy = false → ((evalBinOp .and s_13.1 (CVal.ptr o_flags))).truthy = true → ((callCFuncHeap c_Python_pythonrun_c_run_pyc_file_L1507_fn [a_fp, a_globals, a_locals, (CVal.ptr o_flags)] h).exc.isSome = true ∧ callCFuncRet c_Python_pythonrun_c_run_pyc_file_L1507_fn [a_fp, a_globals, a_locals, (CVal.ptr o_flags)] h = s_13.1)))

theorem c_Python_pythonrun_c_run_pyc_file_L1507_thm : c_Python_pythonrun_c_run_pyc_file_L1507_spec := by unfold c_Python_pythonrun_c_run_pyc_file_L1507_spec c_Python_pythonrun_c_run_pyc_file_L1507_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1557-1590` (`_Py_CompileString`). -/
def c_Python_pythonrun_c__Py_CompileString_L1557_fn : CFunc :=
  { name := "_Py_CompileString"
    pyFile := "Python/pythonrun.c"
    lineStart := 1557
    lineEnd := 1590
    params := ["str", "filename", "start", "flags", "optimize", "module"]
    body := (.seq (.ifElse (.binop .lt (.call "check_start" [(.var "start")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "arena" "_PyArena_New" []) (.seq (.ifElse (.binop .eq (.var "arena") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "_PyParser_ASTFromString" [(.var "str"), (.var "filename"), (.var "start"), (.var "flags"), (.var "arena"), (.var "module")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.var "flags") (.binop .band (.field (.var "flags") "cf_flags") (.int 1024))) (.seq (.assignLocal "syntax_check_only" (.binop .eq (.binop .band (.field (.var "flags") "cf_flags") (.binop .bor (.int 32768) (.int 1024))) (.int 1024))) (.seq (.ifElse (.binop .lt (.call "_PyCompile_AstPreprocess" [(.var "mod"), (.var "filename"), (.var "flags"), (.var "optimize"), (.var "arena"), (.var "syntax_check_only"), (.var "module")]) (.int 0)) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyAST_mod2obj" [(.var "mod")]) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.var "result")))))) .nop) (.seq (.callAssign "co" "_PyAST_Compile" [(.var "mod"), (.var "filename"), (.var "flags"), (.var "optimize"), (.var "arena"), (.var "module")]) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.var "co")))))))))) }

def c_Python_pythonrun_c__Py_CompileString_L1557_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_filename : CVal) (a_start : CVal) (o_flags : Nat) (a_optimize : CVal) (a_module : CVal),
    (let s_1 := defaultCEnv "check_start" [a_start] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__Py_CompileString_L1557_fn [a_str, a_filename, a_start, (CVal.ptr o_flags), a_optimize, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_start" [a_start] h; let s_2 := defaultCEnv "_PyArena_New" [] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__Py_CompileString_L1557_fn [a_str, a_filename, a_start, (CVal.ptr o_flags), a_optimize, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_start" [a_start] h; let s_2 := defaultCEnv "_PyArena_New" [] s_1.2; let s_3 := defaultCEnv "_PyParser_ASTFromString" [a_str, a_filename, a_start, (CVal.ptr o_flags), s_2.1, a_module] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__Py_CompileString_L1557_fn [a_str, a_filename, a_start, (CVal.ptr o_flags), a_optimize, a_module] h = (CVal.int 0))))

theorem c_Python_pythonrun_c__Py_CompileString_L1557_thm : c_Python_pythonrun_c__Py_CompileString_L1557_spec := by unfold c_Python_pythonrun_c__Py_CompileString_L1557_spec c_Python_pythonrun_c__Py_CompileString_L1557_fn; c_wp_loop

/-- Mirror of `Python/pytime.c:651-686` (`pytime_from_object`). -/
def c_Python_pytime_c_pytime_from_object_L651_fn : CFunc :=
  { name := "pytime_from_object"
    pyFile := "Python/pytime.c"
    lineStart := 651
    lineEnd := 686
    params := ["tp", "obj", "round", "unit_to_ns"]
    body := (.ifElse (.call "PyIndex_Check" [(.var "obj")]) (.seq (.callAssign "sec" "PyLong_AsLongLong" [(.var "obj")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "sec") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_OverflowError")]) (.exprStmt (.call "pytime_overflow" [])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "ns" (.var "sec")) (.seq (.ifElse (.binop .lt (.call "pytime_mul" [(.unop .addr (.var "ns")), (.var "unit_to_ns")]) (.int 0)) (.seq (.exprStmt (.call "pytime_overflow" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "ns")) (.ret (.int 0))))))) (.seq (.callAssign "d" "PyFloat_AsDouble" [(.var "obj")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "d") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "__builtin_isnan" [(.var "d")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Invalid value NaN (not a number)")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.call "pytime_from_double" [(.var "tp"), (.var "d"), (.var "round"), (.var "unit_to_ns")])))))) }

def c_Python_pytime_c_pytime_from_object_L651_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (a_obj : CVal) (a_round : CVal) (a_unit_to_ns : CVal),
    (let s_1 := defaultCEnv "PyIndex_Check" [a_obj] h; let s_2 := defaultCEnv "PyFloat_AsDouble" [a_obj] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_from_object_L651_fn [a_tp, a_obj, a_round, a_unit_to_ns] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyIndex_Check" [a_obj] h; let s_2 := defaultCEnv "PyLong_AsLongLong" [a_obj] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_3.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (s_4.1).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_from_object_L651_fn [a_tp, a_obj, a_round, a_unit_to_ns] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_pytime_c_pytime_from_object_L651_thm : c_Python_pytime_c_pytime_from_object_L651_spec := by unfold c_Python_pytime_c_pytime_from_object_L651_spec c_Python_pytime_c_pytime_from_object_L651_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-pyhash-c-Py-HashDouble-L87"
    pyFile := "Python/pyhash.c"
    pyFns := ["_Py_HashDouble"]
    statement := "_Py_HashDouble satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/pyhash.c:87-130"
    status := .proven
    prop := ``c_Python_pyhash_c__Py_HashDouble_L87_spec
    thm := some ``c_Python_pyhash_c__Py_HashDouble_L87_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Clear-L1766"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_Clear"]
    statement := "PyThreadState_Clear satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/pystate.c:1766-1896"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_Clear_L1766_spec
    thm := some ``c_Python_pystate_c_PyThreadState_Clear_L1766_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-RemoveExcept-L2055"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_RemoveExcept"]
    statement := "_PyThreadState_RemoveExcept satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/pystate.c:2055-2083"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_spec
    thm := some ``c_Python_pystate_c__PyThreadState_RemoveExcept_L2055_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Suspend-L2376"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_Suspend"]
    statement := "_PyThreadState_Suspend satisfies exact postconditions on 2 branch path(s)"
    source := "Python/pystate.c:2376-2406"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_Suspend_L2376_spec
    thm := some ``c_Python_pystate_c__PyThreadState_Suspend_L2376_thm },
  { id := "c-wp-Python-pystate-c-PyThread-CurrentFrames-L2793"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThread_CurrentFrames"]
    statement := "_PyThread_CurrentFrames satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/pystate.c:2793-2844"
    status := .proven
    prop := ``c_Python_pystate_c__PyThread_CurrentFrames_L2793_spec
    thm := some ``c_Python_pystate_c__PyThread_CurrentFrames_L2793_thm },
  { id := "c-wp-Python-pystate-c-PyThread-CurrentExceptions-L2852"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThread_CurrentExceptions"]
    statement := "_PyThread_CurrentExceptions satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/pystate.c:2852-2905"
    status := .proven
    prop := ``c_Python_pystate_c__PyThread_CurrentExceptions_L2852_spec
    thm := some ``c_Python_pystate_c__PyThread_CurrentExceptions_L2852_thm },
  { id := "c-wp-Python-pystate-c-PyGILState-Ensure-L3010"
    pyFile := "Python/pystate.c"
    pyFns := ["PyGILState_Ensure"]
    statement := "PyGILState_Ensure satisfies exact postconditions on 2 branch path(s)"
    source := "Python/pystate.c:3010-3059"
    status := .proven
    prop := ``c_Python_pystate_c_PyGILState_Ensure_L3010_spec
    thm := some ``c_Python_pystate_c_PyGILState_Ensure_L3010_thm },
  { id := "c-wp-Python-pystate-c-PyGILState-Release-L3062"
    pyFile := "Python/pystate.c"
    pyFns := ["PyGILState_Release"]
    statement := "PyGILState_Release satisfies exact postconditions on 1 branch path(s)"
    source := "Python/pystate.c:3062-3105"
    status := .proven
    prop := ``c_Python_pystate_c_PyGILState_Release_L3062_spec
    thm := some ``c_Python_pystate_c_PyGILState_Release_L3062_thm },
  { id := "c-wp-Python-pystate-c-push-chunk-L3193"
    pyFile := "Python/pystate.c"
    pyFns := ["push_chunk"]
    statement := "push_chunk satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/pystate.c:3193-3226"
    status := .proven
    prop := ``c_Python_pystate_c_push_chunk_L3193_spec
    thm := some ``c_Python_pystate_c_push_chunk_L3193_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-PopFrame-L3241"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_PopFrame"]
    statement := "_PyThreadState_PopFrame satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/pystate.c:3241-3265"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_PopFrame_L3241_spec
    thm := some ``c_Python_pystate_c__PyThreadState_PopFrame_L3241_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Ensure-L3600"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_Ensure"]
    statement := "PyThreadState_Ensure satisfies exact postconditions on 2 branch path(s)"
    source := "Python/pystate.c:3600-3635"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_Ensure_L3600_spec
    thm := some ``c_Python_pystate_c_PyThreadState_Ensure_L3600_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Release-L3668"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_Release"]
    statement := "PyThreadState_Release satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/pystate.c:3668-3716"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_Release_L3668_spec
    thm := some ``c_Python_pystate_c_PyThreadState_Release_L3668_thm },
  { id := "c-wp-Python-pystats-c-Py-GetSpecializationStats-L110"
    pyFile := "Python/pystats.c"
    pyFns := ["_Py_GetSpecializationStats"]
    statement := "_Py_GetSpecializationStats satisfies exact postconditions on 2 branch path(s)"
    source := "Python/pystats.c:110-141"
    status := .proven
    prop := ``c_Python_pystats_c__Py_GetSpecializationStats_L110_spec
    thm := some ``c_Python_pystats_c__Py_GetSpecializationStats_L110_thm },
  { id := "c-wp-Python-pystats-c-stats-toggle-on-off-L567"
    pyFile := "Python/pystats.c"
    pyFns := ["stats_toggle_on_off"]
    statement := "stats_toggle_on_off satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/pystats.c:567-607"
    status := .proven
    prop := ``c_Python_pystats_c_stats_toggle_on_off_L567_spec
    thm := some ``c_Python_pystats_c_stats_toggle_on_off_L567_thm },
  { id := "c-wp-Python-pystats-c-Py-PrintSpecializationStats-L688"
    pyFile := "Python/pystats.c"
    pyFns := ["_Py_PrintSpecializationStats"]
    statement := "_Py_PrintSpecializationStats satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/pystats.c:688-752"
    status := .proven
    prop := ``c_Python_pystats_c__Py_PrintSpecializationStats_L688_spec
    thm := some ``c_Python_pystats_c__Py_PrintSpecializationStats_L688_thm },
  { id := "c-wp-Python-pystats-c-PyStats-InterpInit-L755"
    pyFile := "Python/pystats.c"
    pyFns := ["_PyStats_InterpInit"]
    statement := "_PyStats_InterpInit satisfies exact postconditions on 2 branch path(s)"
    source := "Python/pystats.c:755-767"
    status := .proven
    prop := ``c_Python_pystats_c__PyStats_InterpInit_L755_spec
    thm := some ``c_Python_pystats_c__PyStats_InterpInit_L755_thm },
  { id := "c-wp-Python-pystrhex-c-Py-strhex-impl-L116"
    pyFile := "Python/pystrhex.c"
    pyFns := ["_Py_strhex_impl"]
    statement := "_Py_strhex_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/pystrhex.c:116-254"
    status := .proven
    prop := ``c_Python_pystrhex_c__Py_strhex_impl_L116_spec
    thm := some ``c_Python_pystrhex_c__Py_strhex_impl_L116_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-InteractiveLoop-L118"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyRun_InteractiveLoop"]
    statement := "_PyRun_InteractiveLoop satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/pythonrun.c:118-191"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_spec
    thm := some ``c_Python_pythonrun_c__PyRun_InteractiveLoop_L118_thm },
  { id := "c-wp-Python-pythonrun-c-pyrun-one-parse-ast-L216"
    pyFile := "Python/pythonrun.c"
    pyFns := ["pyrun_one_parse_ast"]
    statement := "pyrun_one_parse_ast satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/pythonrun.c:216-300"
    status := .proven
    prop := ``c_Python_pythonrun_c_pyrun_one_parse_ast_L216_spec
    thm := some ``c_Python_pythonrun_c_pyrun_one_parse_ast_L216_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-InteractiveOne-L306"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyRun_InteractiveOne"]
    statement := "_PyRun_InteractiveOne satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/pythonrun.c:306-375"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyRun_InteractiveOne_L306_spec
    thm := some ``c_Python_pythonrun_c__PyRun_InteractiveOne_L306_thm },
  { id := "c-wp-Python-pythonrun-c-maybe-pyc-file-L409"
    pyFile := "Python/pythonrun.c"
    pyFns := ["maybe_pyc_file"]
    statement := "maybe_pyc_file satisfies exact postconditions on 3 branch path(s)"
    source := "Python/pythonrun.c:409-451"
    status := .proven
    prop := ``c_Python_pythonrun_c_maybe_pyc_file_L409_spec
    thm := some ``c_Python_pythonrun_c_maybe_pyc_file_L409_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-SimpleFile-L481"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyRun_SimpleFile"]
    statement := "_PyRun_SimpleFile satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/pythonrun.c:481-550"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyRun_SimpleFile_L481_spec
    thm := some ``c_Python_pythonrun_c__PyRun_SimpleFile_L481_thm },
  { id := "c-wp-Python-pythonrun-c-Py-HandleSystemExitAndKeyboardInterrupt-L625"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_Py_HandleSystemExitAndKeyboardInterrupt"]
    statement := "_Py_HandleSystemExitAndKeyboardInterrupt satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/pythonrun.c:625-683"
    status := .proven
    prop := ``c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_spec
    thm := some ``c_Python_pythonrun_c__Py_HandleSystemExitAndKeyboardInterrupt_L625_thm },
  { id := "c-wp-Python-pythonrun-c-PyErr-Display-L1135"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyErr_Display"]
    statement := "_PyErr_Display satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/pythonrun.c:1135-1198"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyErr_Display_L1135_spec
    thm := some ``c_Python_pythonrun_c__PyErr_Display_L1135_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-String-L1248"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyRun_String"]
    statement := "_PyRun_String satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/pythonrun.c:1248-1291"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyRun_String_L1248_spec
    thm := some ``c_Python_pythonrun_c__PyRun_String_L1248_thm },
  { id := "c-wp-Python-pythonrun-c-run-eval-code-obj-L1378"
    pyFile := "Python/pythonrun.c"
    pyFns := ["run_eval_code_obj"]
    statement := "run_eval_code_obj satisfies exact postconditions on 2 branch path(s)"
    source := "Python/pythonrun.c:1378-1399"
    status := .proven
    prop := ``c_Python_pythonrun_c_run_eval_code_obj_L1378_spec
    thm := some ``c_Python_pythonrun_c_run_eval_code_obj_L1378_thm },
  { id := "c-wp-Python-pythonrun-c-run-mod-L1425"
    pyFile := "Python/pythonrun.c"
    pyFns := ["run_mod"]
    statement := "run_mod satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/pythonrun.c:1425-1504"
    status := .proven
    prop := ``c_Python_pythonrun_c_run_mod_L1425_spec
    thm := some ``c_Python_pythonrun_c_run_mod_L1425_thm },
  { id := "c-wp-Python-pythonrun-c-run-pyc-file-L1507"
    pyFile := "Python/pythonrun.c"
    pyFns := ["run_pyc_file"]
    statement := "run_pyc_file satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/pythonrun.c:1507-1547"
    status := .proven
    prop := ``c_Python_pythonrun_c_run_pyc_file_L1507_spec
    thm := some ``c_Python_pythonrun_c_run_pyc_file_L1507_thm },
  { id := "c-wp-Python-pythonrun-c-Py-CompileString-L1557"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_Py_CompileString"]
    statement := "_Py_CompileString satisfies exact postconditions on 3 branch path(s)"
    source := "Python/pythonrun.c:1557-1590"
    status := .proven
    prop := ``c_Python_pythonrun_c__Py_CompileString_L1557_spec
    thm := some ``c_Python_pythonrun_c__Py_CompileString_L1557_thm },
  { id := "c-wp-Python-pytime-c-pytime-from-object-L651"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_from_object"]
    statement := "pytime_from_object satisfies exact postconditions on 2 branch path(s)"
    source := "Python/pytime.c:651-686"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_from_object_L651_spec
    thm := some ``c_Python_pytime_c_pytime_from_object_L651_thm }
]

end PyLean.CWP.CWave29as
