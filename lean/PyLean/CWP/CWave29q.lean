import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29q

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/timemodule.c:1301-1425` (`py_process_time`). -/
def c_Modules_timemodule_c_py_process_time_L1301_fn : CFunc :=
  { name := "py_process_time"
    pyFile := "Modules/timemodule.c"
    lineStart := 1301
    lineEnd := 1425
    params := ["state", "tp", "info"]
    body := (.seq (.ifElse (.int 1) (.seq (.assignLocal "clk_id" (.int 2)) (.seq (.assignLocal "function" (.str "clock_gettime(CLOCK_PROCESS_CPUTIME_ID)")) (.ifElse (.binop .eq (.call "clock_gettime" [(.var "clk_id"), (.unop .addr (.var "ts"))]) (.int 0)) (.seq (.ifElse (.var "info") (.seq (.assignField (.var "info") "implementation" (.var "function")) (.seq (.assignField (.var "info") "monotonic" (.int 1)) (.seq (.assignField (.var "info") "adjustable" (.int 0)) (.seq (.ifElse (.call "clock_getres" [(.var "clk_id"), (.unop .addr (.var "res"))]) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "info") "resolution" (.binop .add (.field (.var "res") "tv_sec") (.binop .mul (.field (.var "res") "tv_nsec") (.opaque "float_1.0000000000000001E-9" [])))))))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyTime_FromTimespec" [(.var "tp"), (.unop .addr (.var "ts"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) .nop))) .nop) (.seq (.ifElse (.binop .eq (.call "getrusage" [(.int 0), (.unop .addr (.var "ru"))]) (.int 0)) (.seq (.ifElse (.var "info") (.seq (.assignField (.var "info") "implementation" (.str "getrusage(RUSAGE_SELF)")) (.seq (.assignField (.var "info") "monotonic" (.int 1)) (.seq (.assignField (.var "info") "adjustable" (.int 0)) (.assignField (.var "info") "resolution" (.opaque "float_9.9999999999999995E-7" []))))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyTime_FromTimeval" [(.unop .addr (.var "utime")), (.unop .addr (.field (.var "ru") "ru_utime"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyTime_FromTimeval" [(.unop .addr (.var "stime")), (.unop .addr (.field (.var "ru") "ru_stime"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "total" (.binop .add (.var "utime") (.var "stime"))) (.seq (.exprStmt (.var "total")) (.ret (.int 0))))))) .nop) (.seq (.callAssign "res" "process_time_times" [(.var "state"), (.var "tp"), (.var "info")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "res") (.int 1)) (.ret (.int 0)) .nop) (.ret (.call "py_clock" [(.var "state"), (.var "tp"), (.var "info")]))))))) }

def c_Modules_timemodule_c_py_process_time_L1301_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_tp : CVal) (o_info : Nat),
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 2), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromTimespec" [a_tp, (evalUnOp .addr CVal.null)] s_1.2; (((CVal.int 1)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((CVal.ptr o_info)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_py_process_time_L1301_fn [a_state, a_tp, (CVal.ptr o_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 2), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromTimespec" [a_tp, (evalUnOp .addr CVal.null)] s_1.2; (((CVal.int 1)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((CVal.ptr o_info)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_py_process_time_L1301_fn [a_state, a_tp, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_timemodule_c_py_process_time_L1301_thm : c_Modules_timemodule_c_py_process_time_L1301_spec := by unfold c_Modules_timemodule_c_py_process_time_L1301_spec c_Modules_timemodule_c_py_process_time_L1301_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:1503-1522` (`_PyTime_GetThreadTimeWithInfo`). -/
def c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_fn : CFunc :=
  { name := "_PyTime_GetThreadTimeWithInfo"
    pyFile := "Modules/timemodule.c"
    lineStart := 1503
    lineEnd := 1522
    params := ["tp", "info"]
    body := (.seq (.assignLocal "clk_id" (.int 3)) (.seq (.assignLocal "function" (.str "clock_gettime(CLOCK_THREAD_CPUTIME_ID)")) (.seq (.ifElse (.call "clock_gettime" [(.var "clk_id"), (.unop .addr (.var "ts"))]) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.var "info") (.seq (.assignField (.var "info") "implementation" (.var "function")) (.seq (.assignField (.var "info") "monotonic" (.int 1)) (.seq (.assignField (.var "info") "adjustable" (.int 0)) (.seq (.ifElse (.call "clock_getres" [(.var "clk_id"), (.unop .addr (.var "res"))]) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "info") "resolution" (.binop .add (.field (.var "res") "tv_sec") (.binop .mul (.field (.var "res") "tv_nsec") (.opaque "float_1.0000000000000001E-9" [])))))))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyTime_FromTimespec" [(.var "tp"), (.unop .addr (.var "ts"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (o_info : Nat),
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 3), (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_fn [a_tp, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 3), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromTimespec" [a_tp, (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → ((CVal.ptr o_info)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_fn [a_tp, (CVal.ptr o_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 3), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromTimespec" [a_tp, (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → ((CVal.ptr o_info)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_fn [a_tp, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_thm : c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_spec := by unfold c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_spec c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:1527-1539` (`_PyTime_GetThreadTimeWithInfo`). -/
def c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_fn : CFunc :=
  { name := "_PyTime_GetThreadTimeWithInfo"
    pyFile := "Modules/timemodule.c"
    lineStart := 1527
    lineEnd := 1539
    params := ["tp", "info"]
    body := (.seq (.assignLocal "clk_id" (.int 3)) (.seq (.assignLocal "function" (.str "clock_gettime(CLOCK_THREAD_CPUTIME_ID)")) (.seq (.ifElse (.call "clock_gettime" [(.var "clk_id"), (.unop .addr (.var "ts"))]) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.var "info") (.seq (.assignField (.var "info") "implementation" (.var "function")) (.seq (.assignField (.var "info") "monotonic" (.int 1)) (.seq (.assignField (.var "info") "adjustable" (.int 0)) (.seq (.ifElse (.call "clock_getres" [(.var "clk_id"), (.unop .addr (.var "res"))]) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "info") "resolution" (.binop .add (.field (.var "res") "tv_sec") (.binop .mul (.field (.var "res") "tv_nsec") (.opaque "float_1.0000000000000001E-9" [])))))))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyTime_FromTimespec" [(.var "tp"), (.unop .addr (.var "ts"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (o_info : Nat),
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 3), (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_fn [a_tp, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 3), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromTimespec" [a_tp, (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → ((CVal.ptr o_info)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_fn [a_tp, (CVal.ptr o_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 3), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromTimespec" [a_tp, (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → ((CVal.ptr o_info)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_fn [a_tp, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_thm : c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_spec := by unfold c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_spec c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:1563-1589` (`_PyTime_GetThreadTimeWithInfo`). -/
def c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_fn : CFunc :=
  { name := "_PyTime_GetThreadTimeWithInfo"
    pyFile := "Modules/timemodule.c"
    lineStart := 1563
    lineEnd := 1589
    params := ["tp", "info"]
    body := (.seq (.assignLocal "clk_id" (.int 3)) (.seq (.assignLocal "function" (.str "clock_gettime(CLOCK_THREAD_CPUTIME_ID)")) (.seq (.ifElse (.call "clock_gettime" [(.var "clk_id"), (.unop .addr (.var "ts"))]) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.var "info") (.seq (.assignField (.var "info") "implementation" (.var "function")) (.seq (.assignField (.var "info") "monotonic" (.int 1)) (.seq (.assignField (.var "info") "adjustable" (.int 0)) (.seq (.ifElse (.call "clock_getres" [(.var "clk_id"), (.unop .addr (.var "res"))]) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "info") "resolution" (.binop .add (.field (.var "res") "tv_sec") (.binop .mul (.field (.var "res") "tv_nsec") (.opaque "float_1.0000000000000001E-9" [])))))))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyTime_FromTimespec" [(.var "tp"), (.unop .addr (.var "ts"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))) }

def c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (o_info : Nat),
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 3), (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_fn [a_tp, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 3), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromTimespec" [a_tp, (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → ((CVal.ptr o_info)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_fn [a_tp, (CVal.ptr o_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 3), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_FromTimespec" [a_tp, (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → ((CVal.ptr o_info)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_fn [a_tp, (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_thm : c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_spec := by unfold c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_spec c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:1641-1761` (`time_get_clock_info`). -/
def c_Modules_timemodule_c_time_get_clock_info_L1641_fn : CFunc :=
  { name := "time_get_clock_info"
    pyFile := "Modules/timemodule.c"
    lineStart := 1641
    lineEnd := 1761
    params := ["module", "args"]
    body := (.seq (.assignLocal "obj" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "s:get_clock_info"), (.unop .addr (.var "name"))])) (.ret (.int 0)) .nop) (.seq (.assignField (.var "info") "implementation" (.str "")) (.seq (.assignField (.var "info") "monotonic" (.int 0)) (.seq (.assignField (.var "info") "adjustable" (.int 0)) (.seq (.assignField (.var "info") "resolution" (.opaque "float_1" [])) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.str "time")]) (.int 0)) (.ifElse (.binop .lt (.call "_PyTime_TimeWithInfo" [(.unop .addr (.var "t")), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.str "monotonic")]) (.int 0)) (.ifElse (.binop .lt (.call "_PyTime_MonotonicWithInfo" [(.unop .addr (.var "t")), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.str "perf_counter")]) (.int 0)) (.ifElse (.binop .lt (.call "_PyTime_PerfCounterWithInfo" [(.unop .addr (.var "t")), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.str "process_time")]) (.int 0)) (.seq (.callAssign "state" "get_time_state" [(.var "module")]) (.ifElse (.binop .lt (.call "py_process_time" [(.var "state"), (.unop .addr (.var "t")), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop)) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.str "thread_time")]) (.int 0)) (.ifElse (.binop .lt (.call "_PyTime_GetThreadTimeWithInfo" [(.unop .addr (.var "t")), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "unknown clock")])) (.ret (.int 0)))))))) (.seq (.callAssign "dict" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "obj" "PyUnicode_FromString" [(.field (.var "info") "implementation")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.str "implementation"), (.var "obj")]) (.unop .neg (.int 1))) .nop .nop) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "obj"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "obj" "PyBool_FromLong" [(.field (.var "info") "monotonic")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.str "monotonic"), (.var "obj")]) (.unop .neg (.int 1))) .nop .nop) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "obj"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "obj" "PyBool_FromLong" [(.field (.var "info") "adjustable")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.str "adjustable"), (.var "obj")]) (.unop .neg (.int 1))) .nop .nop) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "obj"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "obj" "PyFloat_FromDouble" [(.field (.var "info") "resolution")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_SetItemString" [(.var "dict"), (.str "resolution"), (.var "obj")]) (.unop .neg (.int 1))) .nop .nop) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "obj"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.callAssign "ns" "_PyNamespace_New" [(.var "dict")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.seq (.ret (.var "ns")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "dict")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "obj")])) (.ret (.int 0))))))))))))))))))))))))))))))))))))) }

def c_Modules_timemodule_c_time_get_clock_info_L1641_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "s:get_clock_info"), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_get_clock_info_L1641_fn [a_module, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "s:get_clock_info"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "strcmp" [CVal.null, (CVal.str "time")] (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 CVal.null "implementation" (CVal.str "")) CVal.null "monotonic" (CVal.int 0)) CVal.null "adjustable" (CVal.int 0)) CVal.null "resolution" (CVal.opaque "float_1" [])); let s_3 := defaultCEnv "_PyTime_TimeWithInfo" [(evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_get_clock_info_L1641_fn [a_module, a_args] h = (CVal.int 0))))

theorem c_Modules_timemodule_c_time_get_clock_info_L1641_thm : c_Modules_timemodule_c_time_get_clock_info_L1641_spec := by unfold c_Modules_timemodule_c_time_get_clock_info_L1641_spec c_Modules_timemodule_c_time_get_clock_info_L1641_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:2228-2407` (`pysleep`). -/
def c_Modules_timemodule_c_pysleep_L2228_fn (fuel : Nat) : CFunc :=
  { name := "pysleep"
    pyFile := "Modules/timemodule.c"
    lineStart := 2228
    lineEnd := 2407
    params := ["timeout"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "err" (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyTime_Monotonic" [(.unop .addr (.var "monotonic"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "deadline" (.binop .add (.var "monotonic") (.var "timeout"))) (.seq (.ifElse (.binop .lt (.call "_PyTime_AsTimespec" [(.var "deadline"), (.unop .addr (.var "timeout_abs"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "ret" "clock_nanosleep" [(.int 1), (.int 1), (.unop .addr (.var "timeout_abs")), (.int 0)]) (.seq (.assignLocal "err" (.var "ret")) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .ne (.var "err") (.int 4)) (.seq (.exprStmt (.var "err")) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1))))) .nop) (.ifElse (.call "PyErr_CheckSignals" []) (.ret (.unop .neg (.int 1))) .nop)))) (.whileLoop fuel (.int 1) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "ret" "clock_nanosleep" [(.int 1), (.int 1), (.unop .addr (.var "timeout_abs")), (.int 0)]) (.seq (.assignLocal "err" (.var "ret")) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .ne (.var "err") (.int 4)) (.seq (.exprStmt (.var "err")) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1))))) .nop) (.ifElse (.call "PyErr_CheckSignals" []) (.ret (.unop .neg (.int 1))) .nop)))))) (.ret (.int 0)))))))) }

def c_Modules_timemodule_c_pysleep_L2228_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_timeout : CVal),
    (let s_1 := defaultCEnv "PyTime_Monotonic" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_timemodule_c_pysleep_L2228_fn (fuel + 2)) [a_timeout] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTime_Monotonic" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyTime_AsTimespec" [(evalBinOp .add CVal.null a_timeout), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_timemodule_c_pysleep_L2228_fn (fuel + 2)) [a_timeout] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_timemodule_c_pysleep_L2228_thm : c_Modules_timemodule_c_pysleep_L2228_spec := by unfold c_Modules_timemodule_c_pysleep_L2228_spec c_Modules_timemodule_c_pysleep_L2228_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:172-206` (`unicodedata_UCD_decimal_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_fn : CFunc :=
  { name := "unicodedata_UCD_decimal_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 172
    lineEnd := 206
    params := ["self", "chr", "default_value"]
    body := (.seq (.assignLocal "have_old" (.int 0)) (.seq (.assignLocal "c" (.var "chr")) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.callAssign "old" "getrecord" [(.var "c")]) (.ifElse (.binop .eq (.field (.var "old") "category_changed") (.int 0)) (.seq (.assignLocal "have_old" (.int 1)) (.assignLocal "rc" (.unop .neg (.int 1)))) (.ifElse (.binop .ne (.field (.var "old") "decimal_changed") (.int 255)) (.seq (.assignLocal "have_old" (.int 1)) (.assignLocal "rc" (.field (.var "old") "decimal_changed"))) .nop))) .nop) (.seq (.ifElse (.unop .not (.var "have_old")) (.callAssign "rc" "_PyUnicode_ToDecimalDigit" [(.var "c")]) .nop) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ifElse (.binop .eq (.var "default_value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "not a decimal")])) (.ret (.int 0))) (.ret (.call "_Py_NewRef" [(.var "default_value")]))) .nop) (.ret (.call "PyLong_FromLong" [(.var "rc")]))))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_chr : CVal) (a_default_value : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyUnicode_ToDecimalDigit" [a_chr] s_1.2; (((evalBinOp .and (evalBinOp .ne a_self (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq a_default_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_fn [a_self, a_chr, a_default_value] h).exc.isSome = true ∧ callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_fn [a_self, a_chr, a_default_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "getrecord" [a_chr] s_1.2; (((evalBinOp .and (evalBinOp .ne a_self (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "category_changed") (CVal.int 0))).truthy = true → ((evalUnOp .not (CVal.int 1))).truthy = false → ((evalBinOp .lt (evalUnOp .neg (CVal.int 1)) (CVal.int 0))).truthy = true → ((evalBinOp .eq a_default_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_fn [a_self, a_chr, a_default_value] h).exc.isSome = true ∧ callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_fn [a_self, a_chr, a_default_value] h = (CVal.int 0))))

theorem c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_thm : c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_spec c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:258-291` (`unicodedata_UCD_numeric_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_fn : CFunc :=
  { name := "unicodedata_UCD_numeric_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 258
    lineEnd := 291
    params := ["self", "chr", "default_value"]
    body := (.seq (.assignLocal "have_old" (.int 0)) (.seq (.assignLocal "c" (.var "chr")) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.callAssign "old" "getrecord" [(.var "c")]) (.ifElse (.binop .eq (.field (.var "old") "category_changed") (.int 0)) (.seq (.assignLocal "have_old" (.int 1)) (.assignLocal "rc" (.unop .neg (.opaque "float_1" [])))) (.ifElse (.binop .ne (.field (.var "old") "numeric_changed") (.opaque "float_0" [])) (.seq (.assignLocal "have_old" (.int 1)) (.assignLocal "rc" (.field (.var "old") "numeric_changed"))) .nop))) .nop) (.seq (.ifElse (.unop .not (.var "have_old")) (.callAssign "rc" "_PyUnicode_ToNumeric" [(.var "c")]) .nop) (.seq (.ifElse (.binop .eq (.var "rc") (.unop .neg (.opaque "float_1" []))) (.ifElse (.binop .eq (.var "default_value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "not a numeric character")])) (.ret (.int 0))) (.ret (.call "_Py_NewRef" [(.var "default_value")]))) .nop) (.ret (.call "PyFloat_FromDouble" [(.var "rc")]))))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_chr : CVal) (a_default_value : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyUnicode_ToNumeric" [a_chr] s_1.2; (((evalBinOp .and (evalBinOp .ne a_self (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.opaque "float_1" [])))).truthy = true → ((evalBinOp .eq a_default_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_fn [a_self, a_chr, a_default_value] h).exc.isSome = true ∧ callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_fn [a_self, a_chr, a_default_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyUnicode_ToNumeric" [a_chr] s_1.2; let s_3 := defaultCEnv "PyFloat_FromDouble" [s_2.1] s_2.2; (((evalBinOp .and (evalBinOp .ne a_self (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → ((evalUnOp .not (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.opaque "float_1" [])))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_fn [a_self, a_chr, a_default_value] h = s_3.1)))

theorem c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_thm : c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_spec c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:461-531` (`unicodedata_UCD_decomposition_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_decomposition_impl_L461_fn (fuel : Nat) : CFunc :=
  { name := "unicodedata_UCD_decomposition_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 461
    lineEnd := 531
    params := ["self", "chr"]
    body := (.seq (.assignLocal "c" (.var "chr")) (.seq (.assignLocal "code" (.var "c")) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.callAssign "old" "getrecord" [(.var "c")]) (.ifElse (.binop .eq (.field (.var "old") "category_changed") (.int 0)) (.ret (.call "Py_GetConstant" [(.int 7)])) .nop)) .nop) (.seq (.ifElse (.binop .and (.binop .le (.int 44032) (.var "code")) (.binop .lt (.var "code") (.binop .add (.int 44032) (.binop .mul (.int 19) (.binop .mul (.int 21) (.int 28)))))) (.seq (.assignLocal "SIndex" (.binop .sub (.var "code") (.int 44032))) (.seq (.assignLocal "L" (.binop .add (.int 4352) (.binop .div (.var "SIndex") (.binop .mul (.int 21) (.int 28))))) (.seq (.assignLocal "V" (.binop .add (.int 4449) (.binop .div (.binop .mod (.var "SIndex") (.binop .mul (.int 21) (.int 28))) (.int 28)))) (.seq (.assignLocal "T" (.binop .add (.int 4519) (.binop .mod (.var "SIndex") (.int 28)))) (.seq (.ifElse (.binop .ne (.var "T") (.int 4519)) (.exprStmt (.call "PyOS_snprintf" [(.var "decomp"), (.opaque "sizeof_" []), (.str "%04X %04X %04X"), (.var "L"), (.var "V"), (.var "T")])) (.exprStmt (.call "PyOS_snprintf" [(.var "decomp"), (.opaque "sizeof_" []), (.str "%04X %04X"), (.var "L"), (.var "V")]))) (.ret (.call "PyUnicode_FromString" [(.var "decomp")]))))))) .nop) (.seq (.ifElse (.binop .or (.binop .lt (.var "code") (.int 0)) (.binop .ge (.var "code") (.int 1114112))) (.assignLocal "index" (.int 0)) (.seq (.assignLocal "index" (.index (.var "decomp_index1") (.binop .shr (.var "code") (.int 7)))) (.assignLocal "index" (.index (.var "decomp_index2") (.binop .add (.binop .shl (.var "index") (.int 7)) (.binop .band (.var "code") (.binop .sub (.binop .shl (.int 1) (.int 7)) (.int 1)))))))) (.seq (.assignLocal "count" (.binop .shr (.index (.var "decomp_data") (.var "index")) (.int 8))) (.seq (.assignLocal "prefix_index" (.binop .band (.index (.var "decomp_data") (.var "index")) (.int 255))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "i" "strlen" [(.index (.var "decomp_prefix") (.var "prefix_index"))]) (.seq (.exprStmt (.call "memcpy" [(.var "decomp"), (.index (.var "decomp_prefix") (.var "prefix_index")), (.var "i")])) (.seq (.whileLoop fuel (.binop .gt (.binop .sub (.var "count") (.int 1)) (.int 0)) (.seq (.ifElse (.var "i") (.assignIndex (.var "decomp") (.binop .add (.var "i") (.int 1)) (.int 32)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "PyOS_snprintf" [(.binop .add (.var "decomp") (.var "i")), (.binop .sub (.opaque "sizeof_" []) (.var "i")), (.str "%04X"), (.index (.var "decomp_data") (.binop .add (.var "index") (.int 1)))])) (.assignLocal "i" (.binop .add (.var "i") (.call "strlen" [(.binop .add (.var "decomp") (.var "i"))]))))))) (.ret (.call "PyUnicode_FromStringAndSize" [(.var "decomp"), (.var "i")]))))))))))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_decomposition_impl_L461_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_chr : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "getrecord" [a_chr] s_1.2; let s_3 := defaultCEnv "Py_GetConstant" [(CVal.int 7)] s_2.2; (((evalBinOp .and (evalBinOp .ne a_self (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = true → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "category_changed") (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_unicodedata_UCD_decomposition_impl_L461_fn (fuel + 2)) [a_self, a_chr] h = s_3.1)))

theorem c_Modules_unicodedata_c_unicodedata_UCD_decomposition_impl_L461_thm : c_Modules_unicodedata_c_unicodedata_UCD_decomposition_impl_L461_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_decomposition_impl_L461_spec c_Modules_unicodedata_c_unicodedata_UCD_decomposition_impl_L461_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:586-615` (`canonical_ordering_sort_counting`). -/
def c_Modules_unicodedata_c_canonical_ordering_sort_counting_L586_fn (fuel : Nat) : CFunc :=
  { name := "canonical_ordering_sort_counting"
    pyFile := "Modules/unicodedata.c"
    lineStart := 586
    lineEnd := 615
    params := ["kind", "data", "start", "end", "sortbuf"]
    body := (.seq (.assignLocal "counts" (.opaque "init_list" [])) (.seq (.assignLocal "run_length" (.binop .sub (.var "end") (.var "start"))) (.seq (.assignLocal "total" (.int 0)) (.seq (.seq (.assignLocal "i" (.var "start")) (.whileLoop fuel (.binop .lt (.var "i") (.var "end")) (.seq (.seq (.callAssign "code" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.seq (.assignLocal "combining" (.field (.call "_getrecord_ex" [(.var "code")]) "combining")) (.assignIndex (.var "counts") (.var "combining") (.binop .add (.index (.var "counts") (.var "combining")) (.int 1))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.seq (.assignLocal "count" (.index (.var "counts") (.var "i"))) (.seq (.assignIndex (.var "counts") (.var "i") (.var "total")) (.assignLocal "total" (.binop .add (.var "total") (.var "count"))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.seq (.assignLocal "i" (.var "start")) (.whileLoop fuel (.binop .lt (.var "i") (.var "end")) (.seq (.seq (.callAssign "code" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.seq (.assignLocal "combining" (.field (.call "_getrecord_ex" [(.var "code")]) "combining")) (.assignIndex (.var "sortbuf") (.binop .add (.index (.var "counts") (.var "combining")) (.int 1)) (.var "code")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "run_length")) (.seq (.exprStmt (.call "PyUnicode_WRITE" [(.var "kind"), (.var "data"), (.binop .add (.var "start") (.var "i")), (.index (.var "sortbuf") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))))))) }

def c_Modules_unicodedata_c_canonical_ordering_sort_counting_L586_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_kind : CVal) (a_data : CVal) (i_start : Int) (a_end : CVal) (o_sortbuf : Nat),
    (((evalBinOp .lt (CVal.int i_start) a_end)).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalBinOp .lt (CVal.int i_start) a_end)).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_end (CVal.int i_start)))).truthy = false → ((callCFuncHeap (c_Modules_unicodedata_c_canonical_ordering_sort_counting_L586_fn (fuel + 2)) [a_kind, a_data, (CVal.int i_start), a_end, (CVal.ptr o_sortbuf)] h) = h))

theorem c_Modules_unicodedata_c_canonical_ordering_sort_counting_L586_thm : c_Modules_unicodedata_c_canonical_ordering_sort_counting_L586_spec := by unfold c_Modules_unicodedata_c_canonical_ordering_sort_counting_L586_spec c_Modules_unicodedata_c_canonical_ordering_sort_counting_L586_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:618-782` (`nfd_nfkd`). -/
def c_Modules_unicodedata_c_nfd_nfkd_L618_fn (fuel : Nat) : CFunc :=
  { name := "nfd_nfkd"
    pyFile := "Modules/unicodedata.c"
    lineStart := 618
    lineEnd := 782
    params := ["self", "input", "k"]
    body := (.seq (.assignLocal "sortbuf" (.int 0)) (.seq (.assignLocal "sortbuflen" (.int 0)) (.seq (.assignLocal "stackptr" (.int 0)) (.seq (.callAssign "isize" "PyUnicode_GET_LENGTH" [(.var "input")]) (.seq (.assignLocal "space" (.var "isize")) (.seq (.ifElse (.binop .gt (.var "space") (.int 10)) (.ifElse (.binop .le (.var "space") (.binop .sub (.int 9223372036854775807) (.int 10))) (.assignLocal "space" (.binop .add (.var "space") (.int 10))) .nop) (.assignLocal "space" (.binop .mul (.var "space") (.int 2)))) (.seq (.assignLocal "osize" (.var "space")) (.seq (.assignLocal "output" (.ite (.binop .gt (.var "space") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_Py_UCS4" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.var "space") (.opaque "sizeof_Py_UCS4" []))]))) (.seq (.ifElse (.unop .not (.var "output")) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignLocal "i" (.int 0)) (.seq (.assignLocal "input_kind" (.field (.field (.var "input") "state") "kind")) (.seq (.callAssign "input_data" "_PyUnicode_DATA" [(.var "input")]) (.seq (.whileLoop fuel (.binop .lt (.var "i") (.var "isize")) (.seq (.assignIndex (.var "stack") (.binop .add (.var "stackptr") (.int 1)) (.call "PyUnicode_READ" [(.var "input_kind"), (.var "input_data"), (.binop .add (.var "i") (.int 1))])) (.whileLoop fuel (.var "stackptr") (.seq (.assignLocal "code" (.index (.var "stack") (.binop .sub (.var "stackptr") (.int 1)))) (.seq (.ifElse (.binop .lt (.var "space") (.int 3)) (.seq (.assignLocal "osize" (.binop .add (.var "osize") (.int 10))) (.seq (.assignLocal "space" (.binop .add (.var "space") (.int 10))) (.seq (.callAssign "new_output" "PyMem_Realloc" [(.var "output"), (.binop .mul (.var "osize") (.opaque "sizeof_Py_UCS4" []))]) (.seq (.ifElse (.binop .eq (.var "new_output") (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.var "output")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.assignLocal "output" (.var "new_output")))))) .nop) (.seq (.ifElse (.binop .and (.binop .le (.int 44032) (.var "code")) (.binop .lt (.var "code") (.binop .add (.int 44032) (.binop .mul (.int 19) (.binop .mul (.int 21) (.int 28)))))) (.seq (.assignLocal "SIndex" (.binop .sub (.var "code") (.int 44032))) (.seq (.assignLocal "L" (.binop .add (.int 4352) (.binop .div (.var "SIndex") (.binop .mul (.int 21) (.int 28))))) (.seq (.assignLocal "V" (.binop .add (.int 4449) (.binop .div (.binop .mod (.var "SIndex") (.binop .mul (.int 21) (.int 28))) (.int 28)))) (.seq (.assignLocal "T" (.binop .add (.int 4519) (.binop .mod (.var "SIndex") (.int 28)))) (.seq (.assignIndex (.var "output") (.binop .add (.var "o") (.int 1)) (.var "L")) (.seq (.assignIndex (.var "output") (.binop .add (.var "o") (.int 1)) (.var "V")) (.seq (.assignLocal "space" (.binop .sub (.var "space") (.int 2))) (.ifElse (.binop .ne (.var "T") (.int 4519)) (.seq (.assignIndex (.var "output") (.binop .add (.var "o") (.int 1)) (.var "T")) (.assignLocal "space" (.binop .sub (.var "space") (.int 1)))) .nop)))))))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.callAssign "value" "normalization" [(.var "code")]) (.ifElse (.binop .ne (.var "value") (.int 0)) (.assignIndex (.var "stack") (.binop .add (.var "stackptr") (.int 1)) (.var "value")) .nop)) .nop) (.seq (.exprStmt (.call "get_decomp_record" [(.var "self"), (.var "code"), (.unop .addr (.var "index")), (.unop .addr (.var "prefix")), (.unop .addr (.var "count"))])) (.seq (.ifElse (.binop .or (.unop .not (.var "count")) (.binop .and (.var "prefix") (.unop .not (.var "k")))) (.seq (.assignIndex (.var "output") (.binop .add (.var "o") (.int 1)) (.var "code")) (.assignLocal "space" (.binop .sub (.var "space") (.int 1)))) .nop) (.whileLoop fuel (.var "count") (.seq (.assignLocal "code" (.index (.var "decomp_data") (.binop .add (.var "index") (.binop .sub (.var "count") (.int 1))))) (.assignIndex (.var "stack") (.binop .add (.var "stackptr") (.int 1)) (.var "code"))))))))))))) (.seq (.callAssign "result" "PyUnicode_FromKindAndData" [(.int 4), (.var "output"), (.var "o")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "output")])) (.seq (.ifElse (.unop .not (.var "result")) (.ret (.int 0)) .nop) (.seq (.assignLocal "result_kind" (.field (.field (.var "result") "state") "kind")) (.seq (.callAssign "result_data" "_PyUnicode_DATA" [(.var "result")]) (.seq (.assignLocal "i" (.int 0)) (.seq (.whileLoop fuel (.binop .lt (.var "i") (.var "o")) (.seq (.assignLocal "needs_sort" (.int 0)) (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "result_kind"), (.var "result_data"), (.var "i")]) (.seq (.assignLocal "prev" (.field (.call "_getrecord_ex" [(.var "ch")]) "combining")) (.seq (.ifElse (.binop .eq (.var "prev") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))) .nop) (.seq (.assignLocal "run_start" (.binop .add (.var "i") (.int 1))) (.seq (.whileLoop fuel (.binop .lt (.var "i") (.var "o")) (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "result_kind"), (.var "result_data"), (.var "i")]) (.seq (.assignLocal "cur" (.field (.call "_getrecord_ex" [(.var "ch")]) "combining")) (.seq (.ifElse (.binop .eq (.var "cur") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .gt (.var "prev") (.var "cur")) (.assignLocal "needs_sort" (.int 1)) .nop) (.seq (.assignLocal "prev" (.var "cur")) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) (.seq (.ifElse (.unop .not (.var "needs_sort")) .nop .nop) (.seq (.assignLocal "run_length" (.binop .sub (.var "i") (.var "run_start"))) (.seq (.ifElse (.binop .lt (.var "run_length") (.int 20)) (.exprStmt (.call "canonical_ordering_sort_insertion" [(.var "result_kind"), (.var "result_data"), (.var "run_start"), (.var "i")])) .nop) (.seq (.ifElse (.binop .gt (.var "run_length") (.var "sortbuflen")) (.seq (.assignLocal "new_sortbuf" (.var "sortbuf")) (.seq (.assignLocal "new_sortbuf" (.ite (.binop .gt (.var "run_length") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_Py_UCS4" []))) (.int 0) (.call "PyMem_Realloc" [(.var "new_sortbuf"), (.binop .mul (.var "run_length") (.opaque "sizeof_Py_UCS4" []))]))) (.seq (.ifElse (.binop .eq (.var "new_sortbuf") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "sortbuf")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))))) .nop) (.seq (.assignLocal "sortbuf" (.var "new_sortbuf")) (.assignLocal "sortbuflen" (.var "run_length")))))) .nop) (.exprStmt (.call "canonical_ordering_sort_counting" [(.var "result_kind"), (.var "result_data"), (.var "run_start"), (.var "i"), (.var "sortbuf")]))))))))))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "sortbuf")])) (.ret (.var "result"))))))))))))))))))))))) }

def c_Modules_unicodedata_c_nfd_nfkd_L618_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (o_input : Nat) (a_k : CVal),
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [(CVal.ptr o_input)] h; let s_2 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul (evalBinOp .mul s_1.1 (CVal.int 2)) (CVal.opaque "sizeof_Py_UCS4" []))] s_1.2; (((evalBinOp .gt s_1.1 (CVal.int 10))).truthy = false → ((evalUnOp .not (if ((evalBinOp .gt (evalBinOp .mul s_1.1 (CVal.int 2)) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_Py_UCS4" [])))).truthy then ((CVal.int 0), s_1.2) else (s_2.1, s_2.2)).1)).truthy = true → ((callCFuncHeap (c_Modules_unicodedata_c_nfd_nfkd_L618_fn (fuel + 2)) [a_self, (CVal.ptr o_input), a_k] h).exc.isSome = true ∧ callCFuncRet (c_Modules_unicodedata_c_nfd_nfkd_L618_fn (fuel + 2)) [a_self, (CVal.ptr o_input), a_k] h = (CVal.int 0))))

theorem c_Modules_unicodedata_c_nfd_nfkd_L618_thm : c_Modules_unicodedata_c_nfd_nfkd_L618_spec := by unfold c_Modules_unicodedata_c_nfd_nfkd_L618_spec c_Modules_unicodedata_c_nfd_nfkd_L618_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:801-937` (`nfc_nfkc`). -/
def c_Modules_unicodedata_c_nfc_nfkc_L801_fn (fuel : Nat) : CFunc :=
  { name := "nfc_nfkc"
    pyFile := "Modules/unicodedata.c"
    lineStart := 801
    lineEnd := 937
    params := ["self", "input", "k"]
    body := (.seq (.assignLocal "cskipped" (.int 0)) (.seq (.callAssign "result" "nfd_nfkd" [(.var "self"), (.var "input"), (.var "k")]) (.seq (.ifElse (.unop .not (.var "result")) (.ret (.int 0)) .nop) (.seq (.assignLocal "kind" (.field (.field (.var "result") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "result")]) (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "result")]) (.seq (.assignLocal "output" (.ite (.binop .gt (.var "len") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_Py_UCS4" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.var "len") (.opaque "sizeof_Py_UCS4" []))]))) (.seq (.ifElse (.unop .not (.var "output")) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))) .nop) (.seq (.assignLocal "i" (.int 0)) (.seq (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.assignLocal "index" (.int 0)) (.whileLoop fuel (.binop .lt (.var "index") (.var "cskipped")) (.seq (.ifElse (.binop .eq (.index (.var "skipped") (.var "index")) (.var "i")) (.seq (.assignIndex (.var "skipped") (.var "index") (.index (.var "skipped") (.binop .sub (.var "cskipped") (.int 1)))) (.seq (.assignLocal "cskipped" (.binop .sub (.var "cskipped") (.int 1))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))) .nop) (.assignLocal "index" (.binop .add (.var "index") (.int 1)))))) (.seq (.callAssign "code" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .and (.binop .le (.int 4352) (.var "code")) (.binop .lt (.var "code") (.binop .add (.int 4352) (.int 19)))) (.binop .lt (.binop .add (.var "i") (.int 1)) (.var "len"))) (.binop .le (.int 4449) (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.binop .add (.var "i") (.int 1))]))) (.binop .lt (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.binop .add (.var "i") (.int 1))]) (.binop .add (.int 4449) (.int 21)))) (.seq (.assignLocal "LIndex" (.binop .sub (.var "code") (.int 4352))) (.seq (.assignLocal "VIndex" (.binop .sub (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.binop .add (.var "i") (.int 1))]) (.int 4449))) (.seq (.assignLocal "code" (.binop .add (.int 44032) (.binop .mul (.binop .add (.binop .mul (.var "LIndex") (.int 21)) (.var "VIndex")) (.int 28)))) (.seq (.assignLocal "i" (.binop .add (.var "i") (.int 2))) (.seq (.ifElse (.binop .and (.binop .and (.binop .lt (.var "i") (.var "len")) (.binop .lt (.int 4519) (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]))) (.binop .lt (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.binop .add (.int 4519) (.int 28)))) (.seq (.assignLocal "code" (.binop .add (.var "code") (.binop .sub (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.int 4519)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))) .nop) (.assignIndex (.var "output") (.binop .add (.var "o") (.int 1)) (.var "code"))))))) .nop) (.seq (.callAssign "f" "find_nfc_index" [(.var "nfc_first"), (.var "code")]) (.seq (.ifElse (.binop .eq (.var "f") (.unop .neg (.int 1))) (.seq (.assignIndex (.var "output") (.binop .add (.var "o") (.int 1)) (.var "code")) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))) .nop) (.seq (.assignLocal "i1" (.binop .add (.var "i") (.int 1))) (.seq (.assignLocal "comb" (.int 0)) (.seq (.assignIndex (.var "output") (.var "o") (.call "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")])) (.seq (.whileLoop fuel (.binop .lt (.var "i1") (.var "len")) (.seq (.callAssign "code1" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i1")]) (.seq (.assignLocal "comb1" (.field (.call "_getrecord_ex" [(.var "code1")]) "combining")) (.seq (.ifElse (.var "comb") (.seq (.ifElse (.binop .eq (.var "comb1") (.int 0)) .nop .nop) (.ifElse (.binop .ge (.var "comb") (.var "comb1")) (.assignLocal "i1" (.binop .add (.var "i1") (.int 1))) .nop)) .nop) (.seq (.callAssign "l" "find_nfc_index" [(.var "nfc_last"), (.var "code1")]) (.seq (.ifElse (.binop .eq (.var "l") (.unop .neg (.int 1))) (.seq (.ifElse (.binop .eq (.var "comb1") (.int 0)) .nop .nop) (.seq (.assignLocal "comb" (.var "comb1")) (.assignLocal "i1" (.binop .add (.var "i1") (.int 1))))) .nop) (.seq (.assignLocal "index" (.binop .add (.binop .mul (.var "f") (.int 72)) (.var "l"))) (.seq (.assignLocal "index1" (.index (.var "comp_index") (.binop .shr (.var "index") (.int 2)))) (.seq (.assignLocal "code" (.index (.var "comp_data") (.binop .add (.binop .shl (.var "index1") (.int 2)) (.binop .band (.var "index") (.binop .sub (.binop .shl (.int 1) (.int 2)) (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "code") (.int 0)) .nop .nop) (.seq (.assignIndex (.var "output") (.var "o") (.var "code")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignIndex (.var "skipped") (.binop .add (.var "cskipped") (.int 1)) (.var "i1")) (.seq (.assignLocal "i1" (.binop .add (.var "i1") (.int 1))) (.seq (.callAssign "f" "find_nfc_index" [(.var "nfc_first"), (.index (.var "output") (.var "o"))]) (.ifElse (.binop .eq (.var "f") (.unop .neg (.int 1))) .nop .nop)))))))))))))))) (.seq (.assignLocal "o" (.binop .add (.var "o") (.int 1))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))))))))) (.seq (.ifElse (.binop .eq (.var "o") (.var "len")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "output")])) (.ret (.var "result"))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.callAssign "result" "PyUnicode_FromKindAndData" [(.int 4), (.var "output"), (.var "o")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "output")])) (.ret (.var "result")))))))))))))))) }

def c_Modules_unicodedata_c_nfc_nfkc_L801_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_input : CVal) (a_k : CVal),
    (let s_1 := defaultCEnv "nfd_nfkd" [a_self, a_input, a_k] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_nfc_nfkc_L801_fn (fuel + 2)) [a_self, a_input, a_k] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "nfd_nfkd" [a_self, a_input, a_k] h; let s_2 := defaultCEnv "_PyUnicode_DATA" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyMem_Malloc" [(evalBinOp .mul s_3.1 (CVal.opaque "sizeof_Py_UCS4" []))] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not (if ((evalBinOp .gt s_3.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_Py_UCS4" [])))).truthy then ((CVal.int 0), s_3.2) else (s_4.1, s_4.2)).1)).truthy = false → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = false → ((evalBinOp .eq CVal.null s_3.1)).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_nfc_nfkc_L801_fn (fuel + 2)) [a_self, a_input, a_k] h = s_1.1)))

theorem c_Modules_unicodedata_c_nfc_nfkc_L801_thm : c_Modules_unicodedata_c_nfc_nfkc_L801_spec := by unfold c_Modules_unicodedata_c_nfc_nfkc_L801_spec c_Modules_unicodedata_c_nfc_nfkc_L801_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:956-1005` (`is_normalized_quickcheck`). -/
def c_Modules_unicodedata_c_is_normalized_quickcheck_L956_fn (fuel : Nat) : CFunc :=
  { name := "is_normalized_quickcheck"
    pyFile := "Modules/unicodedata.c"
    lineStart := 956
    lineEnd := 1005
    params := ["self", "input", "nfc", "k", "yes_only"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.ret (.int 1)) .nop) (.seq (.ifElse (.call "PyUnicode_IS_ASCII" [(.var "input")]) (.ret (.int 0)) .nop) (.seq (.assignLocal "prev_combining" (.int 0)) (.seq (.assignLocal "quickcheck_shift" (.binop .add (.ite (.var "nfc") (.int 4) (.int 0)) (.ite (.var "k") (.int 2) (.int 0)))) (.seq (.assignLocal "result" (.int 0)) (.seq (.assignLocal "i" (.int 0)) (.seq (.assignLocal "kind" (.field (.field (.var "input") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "input")]) (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "input")]) (.seq (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.binop .add (.var "i") (.int 1))]) (.seq (.callAssign "record" "_getrecord_ex" [(.var "ch")]) (.seq (.assignLocal "combining" (.field (.var "record") "combining")) (.seq (.ifElse (.binop .and (.var "combining") (.binop .gt (.var "prev_combining") (.var "combining"))) (.ret (.int 2)) .nop) (.seq (.assignLocal "prev_combining" (.var "combining")) (.seq (.assignLocal "quickcheck_whole" (.field (.var "record") "normalization_quick_check")) (.ifElse (.var "yes_only") (.ifElse (.binop .band (.var "quickcheck_whole") (.binop .shl (.int 3) (.var "quickcheck_shift"))) (.ret (.int 1)) .nop) (.switch (.binop .band (.binop .shr (.var "quickcheck_whole") (.var "quickcheck_shift")) (.int 3)) [(2, (.ret (.int 2))), (1, (.assignLocal "result" (.int 1)))] .nop))))))))) (.ret (.var "result")))))))))))) }

def c_Modules_unicodedata_c_is_normalized_quickcheck_L956_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (o_input : Nat) (a_nfc : CVal) (a_k : CVal) (a_yes_only : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; (((evalBinOp .and (evalBinOp .ne a_self (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_is_normalized_quickcheck_L956_fn (fuel + 2)) [a_self, (CVal.ptr o_input), a_nfc, a_k, a_yes_only] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_self, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_IS_ASCII" [(CVal.ptr o_input)] s_1.2; (((evalBinOp .and (evalBinOp .ne a_self (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → (s_2.1).truthy = true → (callCFuncRet (c_Modules_unicodedata_c_is_normalized_quickcheck_L956_fn (fuel + 2)) [a_self, (CVal.ptr o_input), a_nfc, a_k, a_yes_only] h = (CVal.int 0))))

theorem c_Modules_unicodedata_c_is_normalized_quickcheck_L956_thm : c_Modules_unicodedata_c_is_normalized_quickcheck_L956_spec := by unfold c_Modules_unicodedata_c_is_normalized_quickcheck_L956_spec c_Modules_unicodedata_c_is_normalized_quickcheck_L956_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1022-1073` (`unicodedata_UCD_is_normalized_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_fn : CFunc :=
  { name := "unicodedata_UCD_is_normalized_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1022
    lineEnd := 1073
    params := ["self", "form", "input"]
    body := (.seq (.ifElse (.binop .eq (.call "PyUnicode_GET_LENGTH" [(.var "input")]) (.int 0)) (.ret (.unop .addr (.bool true))) .nop) (.seq (.assignLocal "nfc" (.int 0)) (.seq (.assignLocal "k" (.int 0)) (.seq (.assignLocal "match" (.int 0)) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "form"), (.str "NFC")]) (.int 0)) (.assignLocal "nfc" (.int 1)) (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "form"), (.str "NFKC")]) (.int 0)) (.seq (.assignLocal "nfc" (.int 1)) (.assignLocal "k" (.int 1))) (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "form"), (.str "NFD")]) (.int 0)) .nop (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "form"), (.str "NFKD")]) (.int 0)) (.assignLocal "k" (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "invalid normalization form")])) (.ret (.int 0))))))) (.seq (.callAssign "m" "is_normalized_quickcheck" [(.var "self"), (.var "input"), (.var "nfc"), (.var "k"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "m") (.int 1)) (.seq (.callAssign "cmp" "indirect_call" [(.var "self"), (.var "input"), (.var "k")]) (.seq (.ifElse (.binop .eq (.var "cmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "match" "PyUnicode_Compare" [(.var "input"), (.var "cmp")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "cmp")])) (.assignLocal "result" (.ite (.binop .eq (.var "match") (.int 0)) (.unop .addr (.bool true)) (.unop .addr (.bool false)))))))) (.assignLocal "result" (.ite (.binop .eq (.var "m") (.int 0)) (.unop .addr (.bool true)) (.unop .addr (.bool false))))) (.ret (.call "_Py_NewRef" [(.var "result")]))))))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_form : CVal) (a_input : CVal),
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [a_input] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_fn [a_self, a_form, a_input] h = (evalUnOp .addr (CVal.bool true))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [a_input] h; let s_2 := defaultCEnv "PyUnicode_CompareWithASCIIString" [a_form, (CVal.str "NFC")] s_1.2; let s_3 := defaultCEnv "is_normalized_quickcheck" [a_self, a_input, (CVal.int 1), (CVal.int 0), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "indirect_call" [a_self, a_input, (CVal.int 0)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 1))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_fn [a_self, a_form, a_input] h = (CVal.int 0))))

theorem c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_thm : c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_spec c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1090-1130` (`unicodedata_UCD_normalize_impl`). -/
def c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_fn : CFunc :=
  { name := "unicodedata_UCD_normalize_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1090
    lineEnd := 1130
    params := ["self", "form", "input"]
    body := (.seq (.ifElse (.binop .eq (.call "PyUnicode_GET_LENGTH" [(.var "input")]) (.int 0)) (.ret (.call "PyUnicode_FromObject" [(.var "input")])) .nop) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "form"), (.str "NFC")]) (.int 0)) (.seq (.ifElse (.binop .eq (.call "is_normalized_quickcheck" [(.var "self"), (.var "input"), (.int 1), (.int 0), (.int 1)]) (.int 0)) (.ret (.call "PyUnicode_FromObject" [(.var "input")])) .nop) (.ret (.call "nfc_nfkc" [(.var "self"), (.var "input"), (.int 0)]))) .nop) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "form"), (.str "NFKC")]) (.int 0)) (.seq (.ifElse (.binop .eq (.call "is_normalized_quickcheck" [(.var "self"), (.var "input"), (.int 1), (.int 1), (.int 1)]) (.int 0)) (.ret (.call "PyUnicode_FromObject" [(.var "input")])) .nop) (.ret (.call "nfc_nfkc" [(.var "self"), (.var "input"), (.int 1)]))) .nop) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "form"), (.str "NFD")]) (.int 0)) (.seq (.ifElse (.binop .eq (.call "is_normalized_quickcheck" [(.var "self"), (.var "input"), (.int 0), (.int 0), (.int 1)]) (.int 0)) (.ret (.call "PyUnicode_FromObject" [(.var "input")])) .nop) (.ret (.call "nfd_nfkd" [(.var "self"), (.var "input"), (.int 0)]))) .nop) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "form"), (.str "NFKD")]) (.int 0)) (.seq (.ifElse (.binop .eq (.call "is_normalized_quickcheck" [(.var "self"), (.var "input"), (.int 0), (.int 1), (.int 1)]) (.int 0)) (.ret (.call "PyUnicode_FromObject" [(.var "input")])) .nop) (.ret (.call "nfd_nfkd" [(.var "self"), (.var "input"), (.int 1)]))) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "invalid normalization form")])) (.ret (.int 0)))))))) }

def c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_form : CVal) (a_input : CVal),
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [a_input] h; let s_2 := defaultCEnv "PyUnicode_FromObject" [a_input] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_fn [a_self, a_form, a_input] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GET_LENGTH" [a_input] h; let s_2 := defaultCEnv "PyUnicode_CompareWithASCIIString" [a_form, (CVal.str "NFC")] s_1.2; let s_3 := defaultCEnv "is_normalized_quickcheck" [a_self, a_input, (CVal.int 1), (CVal.int 0), (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromObject" [a_input] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_fn [a_self, a_form, a_input] h = s_4.1)))

theorem c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_thm : c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_spec := by unfold c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_spec c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1434-1502` (`_getucname`). -/
def c_Modules_unicodedata_c__getucname_L1434_fn : CFunc :=
  { name := "_getucname"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1434
    lineEnd := 1502
    params := ["self", "code", "buffer", "buflen", "with_alias_and_seq"]
    body := (.seq (.ifElse (.binop .ge (.var "code") (.int 1114112)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.unop .not (.var "with_alias_and_seq")) (.binop .or (.binop .and (.binop .ge (.var "code") (.var "aliases_start")) (.binop .lt (.var "code") (.var "aliases_end"))) (.binop .and (.binop .ge (.var "code") (.var "named_sequences_start")) (.binop .lt (.var "code") (.var "named_sequences_end"))))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "self") (.int 0)) (.unop .not (.call "PyObject_TypeCheck" [(.var "self"), (.unop .addr (.var "PyModule_Type"))]))) (.seq (.ifElse (.binop .or (.binop .and (.binop .ge (.var "code") (.var "aliases_start")) (.binop .lt (.var "code") (.var "aliases_end"))) (.binop .and (.binop .ge (.var "code") (.var "named_sequences_start")) (.binop .lt (.var "code") (.var "named_sequences_end")))) (.ret (.int 0)) .nop) (.seq (.callAssign "old" "getrecord" [(.var "code")]) (.ifElse (.binop .eq (.field (.var "old") "category_changed") (.int 0)) (.ret (.int 0)) .nop))) .nop) (.seq (.callAssign "prefixid" "find_prefix_id" [(.var "code")]) (.seq (.ifElse (.binop .eq (.var "prefixid") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "SIndex" (.binop .sub (.var "code") (.int 44032))) (.seq (.assignLocal "L" (.binop .div (.var "SIndex") (.binop .mul (.int 21) (.int 28)))) (.seq (.assignLocal "V" (.binop .div (.binop .mod (.var "SIndex") (.binop .mul (.int 21) (.int 28))) (.int 28))) (.seq (.assignLocal "T" (.binop .mod (.var "SIndex") (.int 28))) (.seq (.ifElse (.binop .lt (.var "buflen") (.int 27)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "strcpy" [(.var "buffer"), (.str "HANGUL SYLLABLE ")])) (.seq (.assignLocal "buffer" (.binop .add (.var "buffer") (.int 16))) (.seq (.exprStmt (.call "strcpy" [(.var "buffer"), (.index (.index (.var "hangul_syllables") (.var "L")) (.int 0))])) (.seq (.assignLocal "buffer" (.binop .add (.var "buffer") (.call "strlen" [(.index (.index (.var "hangul_syllables") (.var "L")) (.int 0))]))) (.seq (.exprStmt (.call "strcpy" [(.var "buffer"), (.index (.index (.var "hangul_syllables") (.var "V")) (.int 1))])) (.seq (.assignLocal "buffer" (.binop .add (.var "buffer") (.call "strlen" [(.index (.index (.var "hangul_syllables") (.var "V")) (.int 1))]))) (.seq (.exprStmt (.call "strcpy" [(.var "buffer"), (.index (.index (.var "hangul_syllables") (.var "T")) (.int 2))])) (.seq (.assignLocal "buffer" (.binop .add (.var "buffer") (.call "strlen" [(.index (.index (.var "hangul_syllables") (.var "T")) (.int 2))]))) (.seq (.exprStmt (.int 0)) (.ret (.int 1))))))))))))))))) .nop) (.seq (.ifElse (.binop .gt (.var "prefixid") (.int 0)) (.seq (.assignLocal "prefix" (.index (.var "derived_name_prefixes") (.var "prefixid"))) (.seq (.ifElse (.binop .ge (.call "snprintf" [(.var "buffer"), (.var "buflen"), (.str "%s%04X"), (.var "prefix"), (.var "code")]) (.var "buflen")) (.ret (.int 0)) .nop) (.ret (.int 1)))) .nop) (.seq (.assignLocal "offset" (.index (.var "dawg_codepoint_to_pos_index1") (.binop .shr (.var "code") (.int 8)))) (.seq (.assignLocal "offset" (.index (.var "dawg_codepoint_to_pos_index2") (.binop .add (.binop .shl (.var "offset") (.int 8)) (.binop .band (.var "code") (.binop .sub (.binop .shl (.int 1) (.int 8)) (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "offset") (.int 35536)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "_inverse_dawg_lookup" [(.var "buffer"), (.var "buflen"), (.var "offset")])))))))))))) }

def c_Modules_unicodedata_c__getucname_L1434_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_code : CVal) (a_buffer : CVal) (a_buflen : CVal) (a_with_alias_and_seq : CVal),
    (((evalBinOp .ge a_code (CVal.int 1114112))).truthy = true → (callCFuncRet c_Modules_unicodedata_c__getucname_L1434_fn [a_self, a_code, a_buffer, a_buflen, a_with_alias_and_seq] h = (CVal.int 0))) ∧
    (((evalBinOp .ge a_code (CVal.int 1114112))).truthy = false → ((evalBinOp .and (evalUnOp .not a_with_alias_and_seq) (evalBinOp .or (evalBinOp .and (evalBinOp .ge a_code CVal.null) (evalBinOp .lt a_code CVal.null)) (evalBinOp .and (evalBinOp .ge a_code CVal.null) (evalBinOp .lt a_code CVal.null))))).truthy = true → (callCFuncRet c_Modules_unicodedata_c__getucname_L1434_fn [a_self, a_code, a_buffer, a_buflen, a_with_alias_and_seq] h = (CVal.int 0)))

theorem c_Modules_unicodedata_c__getucname_L1434_thm : c_Modules_unicodedata_c__getucname_L1434_spec := by unfold c_Modules_unicodedata_c__getucname_L1434_spec c_Modules_unicodedata_c__getucname_L1434_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1514-1531` (`find_syllable`). -/
def c_Modules_unicodedata_c_find_syllable_L1514_fn (fuel : Nat) : CFunc :=
  { name := "find_syllable"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1514
    lineEnd := 1531
    params := ["str", "len", "pos", "count", "column"]
    body := (.seq (.exprStmt (.unop .neg (.int 1))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "count")) (.seq (.seq (.assignLocal "s" (.index (.index (.var "hangul_syllables") (.var "i")) (.var "column"))) (.seq (.callAssign "len1" "strlen" [(.var "s")]) (.seq (.ifElse (.binop .le (.var "len1") (.unop .deref (.var "len"))) .nop .nop) (.ifElse (.binop .eq (.call "PyOS_mystrnicmp" [(.var "str"), (.var "s"), (.var "len1")]) (.int 0)) (.seq (.exprStmt (.var "len1")) (.exprStmt (.var "i"))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.binop .eq (.unop .deref (.var "len")) (.unop .neg (.int 1))) (.exprStmt (.int 0)) .nop))) }

def c_Modules_unicodedata_c_find_syllable_L1514_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_str : CVal) (a_len : CVal) (a_pos : CVal) (a_count : CVal) (i_column : Int),
    (((evalBinOp .lt (CVal.int 0) a_count)).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_len) (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap (c_Modules_unicodedata_c_find_syllable_L1514_fn (fuel + 2)) [a_str, a_len, a_pos, a_count, (CVal.int i_column)] h) = h)) ∧
    (((evalBinOp .lt (CVal.int 0) a_count)).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_len) (evalUnOp .neg (CVal.int 1)))).truthy = false → ((callCFuncHeap (c_Modules_unicodedata_c_find_syllable_L1514_fn (fuel + 2)) [a_str, a_len, a_pos, a_count, (CVal.int i_column)] h) = h))

theorem c_Modules_unicodedata_c_find_syllable_L1514_thm : c_Modules_unicodedata_c_find_syllable_L1514_spec := by unfold c_Modules_unicodedata_c_find_syllable_L1514_spec c_Modules_unicodedata_c_find_syllable_L1514_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1577-1628` (`_getcode`). -/
def c_Modules_unicodedata_c__getcode_L1577_fn (fuel : Nat) : CFunc :=
  { name := "_getcode"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1577
    lineEnd := 1628
    params := ["name", "namelen", "code"]
    body := (.seq (.assignLocal "i" (.int 0)) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.seq (.assignLocal "prefix" (.index (.var "derived_name_prefixes") (.var "i"))) (.seq (.callAssign "prefixlen" "strlen" [(.index (.var "derived_name_prefixes") (.var "i"))]) (.ifElse (.binop .eq (.call "PyOS_mystrnicmp" [(.var "name"), (.var "prefix"), (.var "prefixlen")]) (.int 0)) .nop .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "i") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "L" (.unop .neg (.int 1))) (.seq (.assignLocal "V" (.unop .neg (.int 1))) (.assignLocal "T" (.unop .neg (.int 1))))) (.seq (.assignLocal "pos" (.binop .add (.var "name") (.int 16))) (.seq (.exprStmt (.call "find_syllable" [(.var "pos"), (.unop .addr (.var "len")), (.unop .addr (.var "L")), (.int 19), (.int 0)])) (.seq (.assignLocal "pos" (.binop .add (.var "pos") (.var "len"))) (.seq (.exprStmt (.call "find_syllable" [(.var "pos"), (.unop .addr (.var "len")), (.unop .addr (.var "V")), (.int 21), (.int 1)])) (.seq (.assignLocal "pos" (.binop .add (.var "pos") (.var "len"))) (.seq (.exprStmt (.call "find_syllable" [(.var "pos"), (.unop .addr (.var "len")), (.unop .addr (.var "T")), (.int 28), (.int 2)])) (.seq (.assignLocal "pos" (.binop .add (.var "pos") (.var "len"))) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .ne (.var "L") (.unop .neg (.int 1))) (.binop .ne (.var "V") (.unop .neg (.int 1)))) (.binop .ne (.var "T") (.unop .neg (.int 1)))) (.binop .eq (.binop .sub (.var "pos") (.var "name")) (.var "namelen"))) (.seq (.exprStmt (.binop .add (.binop .add (.int 44032) (.binop .mul (.binop .add (.binop .mul (.var "L") (.int 21)) (.var "V")) (.int 28))) (.var "T"))) (.ret (.int 1))) .nop) (.ret (.int 0)))))))))))) .nop) (.seq (.ifElse (.binop .lt (.var "i") (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.callAssign "v" "parse_hex_code" [(.binop .add (.var "name") (.var "prefixlen")), (.binop .sub (.var "namelen") (.var "prefixlen"))]) (.seq (.ifElse (.binop .ne (.call "find_prefix_id" [(.var "v")]) (.var "i")) (.ret (.int 0)) .nop) (.seq (.exprStmt (.var "v")) (.ret (.int 1))))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "position" "_lookup_dawg_packed" [(.var "name"), (.var "namelen")]) (.seq (.ifElse (.binop .lt (.var "position") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.index (.var "dawg_pos_to_codepoint") (.var "position"))) (.ret (.int 1)))))))))) }

def c_Modules_unicodedata_c__getcode_L1577_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_name : CVal) (a_namelen : CVal) (a_code : CVal),
    (((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .ne (evalUnOp .neg (CVal.int 1)) (evalUnOp .neg (CVal.int 1))) (evalBinOp .ne (evalUnOp .neg (CVal.int 1)) (evalUnOp .neg (CVal.int 1)))) (evalBinOp .ne (evalUnOp .neg (CVal.int 1)) (evalUnOp .neg (CVal.int 1)))) (evalBinOp .eq (evalBinOp .sub (evalBinOp .add (evalBinOp .add (evalBinOp .add (evalBinOp .add a_name (CVal.int 16)) CVal.null) CVal.null) CVal.null) a_name) a_namelen))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c__getcode_L1577_fn (fuel + 2)) [a_name, a_namelen, a_code] h = (CVal.int 1)))

theorem c_Modules_unicodedata_c__getcode_L1577_thm : c_Modules_unicodedata_c__getcode_L1577_spec := by unfold c_Modules_unicodedata_c__getcode_L1577_spec c_Modules_unicodedata_c__getcode_L1577_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1855-1935` (`grapheme_break`). -/
def c_Modules_unicodedata_c_grapheme_break_L1855_fn : CFunc :=
  { name := "grapheme_break"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1855
    lineEnd := 1935
    params := ["prev_gcb", "curr_gcb", "ep_state", "ri_flag", "incb_state"]
    body := (.seq (.ifElse (.binop .and (.binop .eq (.var "prev_gcb") (.int 2)) (.binop .eq (.var "curr_gcb") (.int 3))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "prev_gcb") (.int 2)) (.binop .eq (.var "prev_gcb") (.int 3))) (.binop .eq (.var "prev_gcb") (.int 4))) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "curr_gcb") (.int 2)) (.binop .eq (.var "curr_gcb") (.int 3))) (.binop .eq (.var "curr_gcb") (.int 4))) (.ret (.int 1)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "prev_gcb") (.int 8)) (.binop .or (.binop .or (.binop .or (.binop .eq (.var "curr_gcb") (.int 8)) (.binop .eq (.var "curr_gcb") (.int 9))) (.binop .eq (.var "curr_gcb") (.int 11))) (.binop .eq (.var "curr_gcb") (.int 12)))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .or (.binop .eq (.var "prev_gcb") (.int 11)) (.binop .eq (.var "prev_gcb") (.int 9))) (.binop .or (.binop .eq (.var "curr_gcb") (.int 9)) (.binop .eq (.var "curr_gcb") (.int 10)))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .or (.binop .eq (.var "prev_gcb") (.int 12)) (.binop .eq (.var "prev_gcb") (.int 10))) (.binop .eq (.var "curr_gcb") (.int 10))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "curr_gcb") (.int 5)) (.binop .eq (.var "curr_gcb") (.int 13))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "curr_gcb") (.int 7)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "prev_gcb") (.int 1)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "incb_state") (.int 3)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "ep_state") (.int 3)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.var "prev_gcb") (.int 6)) (.binop .eq (.var "curr_gcb") (.var "prev_gcb"))) (.ret (.var "ri_flag")) .nop) (.ret (.int 1)))))))))))))) }

def c_Modules_unicodedata_c_grapheme_break_L1855_spec : Prop :=
  ∀ (h : CHeap) (a_prev_gcb : CVal) (a_curr_gcb : CVal) (a_ep_state : CVal) (a_ri_flag : CVal) (a_incb_state : CVal),
    (((evalBinOp .and (evalBinOp .eq a_prev_gcb (CVal.int 2)) (evalBinOp .eq a_curr_gcb (CVal.int 3)))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_grapheme_break_L1855_fn [a_prev_gcb, a_curr_gcb, a_ep_state, a_ri_flag, a_incb_state] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .eq a_prev_gcb (CVal.int 2)) (evalBinOp .eq a_curr_gcb (CVal.int 3)))).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_prev_gcb (CVal.int 2)) (evalBinOp .eq a_prev_gcb (CVal.int 3))) (evalBinOp .eq a_prev_gcb (CVal.int 4)))).truthy = true → (callCFuncRet c_Modules_unicodedata_c_grapheme_break_L1855_fn [a_prev_gcb, a_curr_gcb, a_ep_state, a_ri_flag, a_incb_state] h = (CVal.int 1)))

theorem c_Modules_unicodedata_c_grapheme_break_L1855_thm : c_Modules_unicodedata_c_grapheme_break_L1855_spec := by unfold c_Modules_unicodedata_c_grapheme_break_L1855_spec c_Modules_unicodedata_c_grapheme_break_L1855_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:1951-1979` (`_Py_NextGraphemeBreak`). -/
def c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_fn (fuel : Nat) : CFunc :=
  { name := "_Py_NextGraphemeBreak"
    pyFile := "Modules/unicodedata.c"
    lineStart := 1951
    lineEnd := 1979
    params := ["iter"]
    body := (.seq (.ifElse (.binop .ge (.field (.var "iter") "start") (.field (.var "iter") "end")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "kind" (.field (.field (.field (.var "iter") "str") "state") "kind")) (.seq (.callAssign "pstr" "_PyUnicode_DATA" [(.field (.var "iter") "str")]) (.seq (.whileLoop fuel (.binop .lt (.field (.var "iter") "pos") (.field (.var "iter") "end")) (.seq (.callAssign "chr" "PyUnicode_READ" [(.var "kind"), (.var "pstr"), (.field (.var "iter") "pos")]) (.seq (.callAssign "record" "_getrecord_ex" [(.var "chr")]) (.seq (.assignLocal "gcb" (.field (.var "record") "grapheme_cluster_break")) (.seq (.assignField (.var "iter") "ep_state" (.call "update_ext_pict_state" [(.field (.var "iter") "ep_state"), (.var "gcb"), (.field (.var "record") "ext_pict")])) (.seq (.assignField (.var "iter") "ri_flag" (.call "update_ri_flag" [(.field (.var "iter") "ri_flag"), (.var "gcb")])) (.seq (.assignField (.var "iter") "incb_state" (.call "update_incb_state" [(.field (.var "iter") "incb_state"), (.field (.var "record") "incb")])) (.seq (.assignLocal "prev_gcb" (.field (.var "iter") "gcb")) (.seq (.assignField (.var "iter") "gcb" (.var "gcb")) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "iter") "pos") (.field (.var "iter") "start")) (.call "grapheme_break" [(.var "prev_gcb"), (.var "gcb"), (.field (.var "iter") "ep_state"), (.field (.var "iter") "ri_flag"), (.field (.var "iter") "incb_state")])) (.seq (.assignField (.var "iter") "start" (.field (.var "iter") "pos")) (.ret (.binop .add (.field (.var "iter") "pos") (.int 1)))) .nop) (.assignField (.var "iter") "pos" (.binop .add (.field (.var "iter") "pos") (.int 1))))))))))))) (.seq (.assignField (.var "iter") "start" (.field (.var "iter") "pos")) (.ret (.field (.var "iter") "pos"))))))) }

def c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_iter : Nat),
    (((evalBinOp .ge (h.fields o_iter "start") (h.fields o_iter "end"))).truthy = true → (callCFuncRet (c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_fn (fuel + 2)) [(CVal.ptr o_iter)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(h.fields o_iter "str")] h; (((evalBinOp .ge (h.fields o_iter "start") (h.fields o_iter "end"))).truthy = false → ((evalBinOp .lt (s_1.2.fields o_iter "pos") (s_1.2.fields o_iter "end"))).truthy = false → (callCFuncRet (c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_fn (fuel + 2)) [(CVal.ptr o_iter)] h = ((s_1.2.setField o_iter "start" (s_1.2.fields o_iter "pos")).fields o_iter "pos"))))

theorem c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_thm : c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_spec := by unfold c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_spec c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_fn; c_wp_loop

/-- Mirror of `Modules/unicodedata.c:2138-2155` (`unicodedata_iter_graphemes_impl`). -/
def c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_fn : CFunc :=
  { name := "unicodedata_iter_graphemes_impl"
    pyFile := "Modules/unicodedata.c"
    lineStart := 2138
    lineEnd := 2155
    params := ["module", "unistr", "start", "end"]
    body := (.seq (.assignLocal "GraphemeBreakIteratorType" (.field (.call "get_unicodedata_state" [(.var "module")]) "GraphemeBreakIteratorType")) (.seq (.callAssign "gbi" "_PyObject_GC_New" [(.var "GraphemeBreakIteratorType")]) (.seq (.ifElse (.unop .not (.var "gbi")) (.ret (.int 0)) .nop) (.seq (.callAssign "len" "PyUnicode_GET_LENGTH" [(.var "unistr")]) (.seq (.seq (.ifElse (.binop .gt (.var "end") (.var "len")) (.assignLocal "end" (.var "len")) (.ifElse (.binop .lt (.var "end") (.int 0)) (.seq (.assignLocal "end" (.binop .add (.var "end") (.var "len"))) (.ifElse (.binop .lt (.var "end") (.int 0)) (.assignLocal "end" (.int 0)) .nop)) .nop)) (.ifElse (.binop .lt (.var "start") (.int 0)) (.seq (.assignLocal "start" (.binop .add (.var "start") (.var "len"))) (.ifElse (.binop .lt (.var "start") (.int 0)) (.assignLocal "start" (.int 0)) .nop)) .nop)) (.seq (.exprStmt (.call "Py_INCREF" [(.var "unistr")])) (.seq (.exprStmt (.call "_Py_InitGraphemeBreak" [(.unop .addr (.field (.var "gbi") "iter")), (.var "unistr"), (.var "start"), (.var "end")])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "gbi")])) (.ret (.var "gbi")))))))))) }

def c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_unistr : CVal) (a_start : CVal) (a_end : CVal),
    (let s_1 := defaultCEnv "get_unicodedata_state" [a_module] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 s_1.1 "GraphemeBreakIteratorType")] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_fn [a_module, a_unistr, a_start, a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_unicodedata_state" [a_module] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 s_1.1 "GraphemeBreakIteratorType")] s_1.2; let s_3 := defaultCEnv "PyUnicode_GET_LENGTH" [a_unistr] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .gt a_end s_3.1)).truthy = true → ((evalBinOp .lt a_start (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_fn [a_module, a_unistr, a_start, a_end] h = s_2.1)))

theorem c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_thm : c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_spec := by unfold c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_spec c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:561-616` (`zlib_compressobj_impl`). -/
def c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_fn : CFunc :=
  { name := "zlib_compressobj_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 561
    lineEnd := 616
    params := ["module", "level", "method", "wbits", "memLevel", "strategy", "zdict"]
    body := (.seq (.callAssign "state" "get_zlib_state" [(.var "module")]) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "zdict") "buf") (.int 0)) (.binop .gt (.field (.var "zdict") "len") (.binop .add (.binop .mul (.int 2147483647) (.int 2)) (.int 1)))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "zdict length does not fit in an unsigned int")])) (.ret (.int 0))) .nop) (.seq (.callAssign "self" "newcompobject" [(.field (.var "state") "Comptype")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) .nop .nop) (.seq (.assignField (.field (.var "self") "zst") "opaque" (.int 0)) (.seq (.assignField (.field (.var "self") "zst") "zalloc" (.var "PyZlib_Malloc")) (.seq (.assignField (.field (.var "self") "zst") "zfree" (.var "PyZlib_Free")) (.seq (.assignField (.field (.var "self") "zst") "next_in" (.int 0)) (.seq (.assignField (.field (.var "self") "zst") "avail_in" (.int 0)) (.seq (.callAssign "err" "deflateInit2_" [(.unop .addr (.field (.var "self") "zst")), (.var "level"), (.var "method"), (.var "wbits"), (.var "memLevel"), (.var "strategy"), (.str "1.3")]) (.seq (.switch (.var "err") [(0, (.seq (.assignField (.var "self") "is_initialised" (.int 1)) (.ifElse (.binop .eq (.field (.var "zdict") "buf") (.int 0)) .nop (.seq (.callAssign "err" "deflateSetDictionary" [(.unop .addr (.field (.var "self") "zst")), (.field (.var "zdict") "buf"), (.field (.var "zdict") "len")]) (.switch (.var "err") [(0, .nop)] (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "deflateSetDictionary()")])))))))] (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while creating compression object")]))) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "self"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.var "self")))))))))))))) }

def c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_level : CVal) (a_method : CVal) (a_wbits : CVal) (a_memLevel : CVal) (a_strategy : CVal) (o_zdict : Nat),
    (let s_1 := defaultCEnv "get_zlib_state" [a_module] h; (((evalBinOp .and (evalBinOp .ne (s_1.2.fields o_zdict "buf") (CVal.int 0)) (evalBinOp .gt (s_1.2.fields o_zdict "len") (evalBinOp .add (evalBinOp .mul (CVal.int 2147483647) (CVal.int 2)) (CVal.int 1))))).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_fn [a_module, a_level, a_method, a_wbits, a_memLevel, a_strategy, (CVal.ptr o_zdict)] h).exc.isSome = true ∧ callCFuncRet c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_fn [a_module, a_level, a_method, a_wbits, a_memLevel, a_strategy, (CVal.ptr o_zdict)] h = (CVal.int 0))))

theorem c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_thm : c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_spec := by unfold c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_spec c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:655-702` (`zlib_decompressobj_impl`). -/
def c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_fn : CFunc :=
  { name := "zlib_decompressobj_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 655
    lineEnd := 702
    params := ["module", "wbits", "zdict"]
    body := (.seq (.callAssign "state" "get_zlib_state" [(.var "module")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "zdict") (.int 0)) (.unop .not (.call "PyObject_CheckBuffer" [(.var "zdict")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "zdict argument must support the buffer protocol")])) (.ret (.int 0))) .nop) (.seq (.callAssign "self" "newcompobject" [(.field (.var "state") "Decomptype")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.var "self") "zst") "opaque" (.int 0)) (.seq (.assignField (.field (.var "self") "zst") "zalloc" (.var "PyZlib_Malloc")) (.seq (.assignField (.field (.var "self") "zst") "zfree" (.var "PyZlib_Free")) (.seq (.assignField (.field (.var "self") "zst") "next_in" (.int 0)) (.seq (.assignField (.field (.var "self") "zst") "avail_in" (.int 0)) (.seq (.ifElse (.binop .ne (.var "zdict") (.int 0)) (.assignField (.var "self") "zdict" (.call "_Py_NewRef" [(.var "zdict")])) .nop) (.seq (.callAssign "err" "inflateInit2_" [(.unop .addr (.field (.var "self") "zst")), (.var "wbits"), (.str "1.3"), (.opaque "sizeof_z_stream" [])]) (.switch (.var "err") [(0, (.seq (.assignField (.var "self") "is_initialised" (.int 1)) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "self") "zdict") (.int 0)) (.binop .lt (.var "wbits") (.int 0))) (.ifElse (.binop .lt (.call "set_inflate_zdict" [(.var "state"), (.var "self")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) .nop) (.ret (.var "self")))))] (.seq (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while creating decompression object")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0)))))))))))))))) }

def c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_wbits : CVal) (a_zdict : CVal),
    (let s_1 := defaultCEnv "get_zlib_state" [a_module] h; let s_2 := defaultCEnv "PyObject_CheckBuffer" [a_zdict] s_1.2; (((evalBinOp .and (evalBinOp .ne a_zdict (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_fn [a_module, a_wbits, a_zdict] h).exc.isSome = true ∧ callCFuncRet c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_fn [a_module, a_wbits, a_zdict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_zlib_state" [a_module] h; let s_2 := defaultCEnv "PyObject_CheckBuffer" [a_zdict] s_1.2; let s_3 := defaultCEnv "newcompobject" [(fieldVal s_2.2 s_1.1 "Decomptype")] s_2.2; (((evalBinOp .and (evalBinOp .ne a_zdict (CVal.int 0)) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_fn [a_module, a_wbits, a_zdict] h = (CVal.int 0))))

theorem c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_thm : c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_spec := by unfold c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_spec c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:882-974` (`zlib_Decompress_decompress_impl`). -/
def c_Modules_zlibmodule_c_zlib_Decompress_decompress_impl_L882_fn (fuel : Nat) : CFunc :=
  { name := "zlib_Decompress_decompress_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 882
    lineEnd := 974
    params := ["self", "cls", "data", "max_length"]
    body := (.seq (.assignLocal "err" (.int 0)) (.seq (.assignLocal "buffer" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "module" "PyType_GetModule" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "module") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_zlib_state" [(.var "module")]) (.seq (.ifElse (.binop .eq (.var "max_length") (.int 0)) (.assignLocal "max_length" (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.assignField (.field (.var "self") "zst") "next_in" (.field (.var "data") "buf")) (.seq (.assignLocal "ibuflen" (.field (.var "data") "len")) (.seq (.ifElse (.binop .lt (.call "OutputBuffer_InitAndGrow" [(.unop .addr (.var "buffer")), (.var "max_length"), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop) (.seq (.seq (.seq (.exprStmt (.call "arrange_input_buffer" [(.unop .addr (.field (.var "self") "zst")), (.unop .addr (.var "ibuflen"))])) (.seq (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.seq (.ifElse (.binop .eq (.call "OutputBuffer_GetDataSize" [(.unop .addr (.var "buffer")), (.field (.field (.var "self") "zst") "avail_out")]) (.var "max_length")) .nop .nop) (.ifElse (.binop .lt (.call "OutputBuffer_Grow" [(.unop .addr (.var "buffer")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop)) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "inflate" [(.unop .addr (.field (.var "self") "zst")), (.int 2)]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.switch (.var "err") [(0, .nop), (1, .nop)] (.ifElse (.binop .and (.binop .eq (.var "err") (.int 2)) (.binop .ne (.field (.var "self") "zdict") (.int 0))) (.ifElse (.binop .lt (.call "set_inflate_zdict" [(.var "state"), (.var "self")]) (.int 0)) .nop .nop) .nop)))) (.whileLoop fuel (.binop .or (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.binop .eq (.var "err") (.int 2))) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.seq (.ifElse (.binop .eq (.call "OutputBuffer_GetDataSize" [(.unop .addr (.var "buffer")), (.field (.field (.var "self") "zst") "avail_out")]) (.var "max_length")) .nop .nop) (.ifElse (.binop .lt (.call "OutputBuffer_Grow" [(.unop .addr (.var "buffer")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop)) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "inflate" [(.unop .addr (.field (.var "self") "zst")), (.int 2)]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.switch (.var "err") [(0, .nop), (1, .nop)] (.ifElse (.binop .and (.binop .eq (.var "err") (.int 2)) (.binop .ne (.field (.var "self") "zdict") (.int 0))) (.ifElse (.binop .lt (.call "set_inflate_zdict" [(.var "state"), (.var "self")]) (.int 0)) .nop .nop) .nop))))))) (.whileLoop fuel (.binop .and (.binop .ne (.var "err") (.int 1)) (.binop .ne (.var "ibuflen") (.int 0))) (.seq (.exprStmt (.call "arrange_input_buffer" [(.unop .addr (.field (.var "self") "zst")), (.unop .addr (.var "ibuflen"))])) (.seq (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.seq (.ifElse (.binop .eq (.call "OutputBuffer_GetDataSize" [(.unop .addr (.var "buffer")), (.field (.field (.var "self") "zst") "avail_out")]) (.var "max_length")) .nop .nop) (.ifElse (.binop .lt (.call "OutputBuffer_Grow" [(.unop .addr (.var "buffer")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop)) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "inflate" [(.unop .addr (.field (.var "self") "zst")), (.int 2)]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.switch (.var "err") [(0, .nop), (1, .nop)] (.ifElse (.binop .and (.binop .eq (.var "err") (.int 2)) (.binop .ne (.field (.var "self") "zdict") (.int 0))) (.ifElse (.binop .lt (.call "set_inflate_zdict" [(.var "state"), (.var "self")]) (.int 0)) .nop .nop) .nop)))) (.whileLoop fuel (.binop .or (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.binop .eq (.var "err") (.int 2))) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.seq (.ifElse (.binop .eq (.call "OutputBuffer_GetDataSize" [(.unop .addr (.var "buffer")), (.field (.field (.var "self") "zst") "avail_out")]) (.var "max_length")) .nop .nop) (.ifElse (.binop .lt (.call "OutputBuffer_Grow" [(.unop .addr (.var "buffer")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop)) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "inflate" [(.unop .addr (.field (.var "self") "zst")), (.int 2)]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.switch (.var "err") [(0, .nop), (1, .nop)] (.ifElse (.binop .and (.binop .eq (.var "err") (.int 2)) (.binop .ne (.field (.var "self") "zdict") (.int 0))) (.ifElse (.binop .lt (.call "set_inflate_zdict" [(.var "state"), (.var "self")]) (.int 0)) .nop .nop) .nop))))))))) (.seq (.ifElse (.binop .lt (.call "save_unconsumed_input" [(.var "self"), (.var "data"), (.var "err")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "err") (.int 1)) (.assignField (.var "self") "eof" (.int 1)) (.ifElse (.binop .and (.binop .ne (.var "err") (.int 0)) (.binop .ne (.var "err") (.unop .neg (.int 5)))) (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while decompressing data")])) .nop)) (.seq (.callAssign "return_value" "OutputBuffer_Finish" [(.unop .addr (.var "buffer")), (.field (.field (.var "self") "zst") "avail_out")]) (.seq (.ifElse (.binop .ne (.var "return_value") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "OutputBuffer_OnError" [(.unop .addr (.var "buffer"))])) (.seq (.assignLocal "return_value" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "return_value")))))))))))))))))))) }

def c_Modules_zlibmodule_c_zlib_Decompress_decompress_impl_L882_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal) (o_data : Nat) (a_max_length : CVal),
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_zlibmodule_c_zlib_Decompress_decompress_impl_L882_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, (CVal.ptr o_data), a_max_length] h = (CVal.int 0))))

theorem c_Modules_zlibmodule_c_zlib_Decompress_decompress_impl_L882_thm : c_Modules_zlibmodule_c_zlib_Decompress_decompress_impl_L882_spec := by unfold c_Modules_zlibmodule_c_zlib_Decompress_decompress_impl_L882_spec c_Modules_zlibmodule_c_zlib_Decompress_decompress_impl_L882_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:991-1063` (`zlib_Compress_flush_impl`). -/
def c_Modules_zlibmodule_c_zlib_Compress_flush_impl_L991_fn (fuel : Nat) : CFunc :=
  { name := "zlib_Compress_flush_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 991
    lineEnd := 1063
    params := ["self", "cls", "mode"]
    body := (.seq (.assignLocal "buffer" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "mode") (.int 0)) (.ret (.call "Py_GetConstant" [(.int 8)])) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.assignField (.field (.var "self") "zst") "avail_in" (.int 0)) (.seq (.ifElse (.binop .lt (.call "OutputBuffer_InitAndGrow" [(.unop .addr (.var "buffer")), (.unop .neg (.int 1)), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop) (.seq (.seq (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.ifElse (.binop .lt (.call "OutputBuffer_Grow" [(.unop .addr (.var "buffer")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "deflate" [(.unop .addr (.field (.var "self") "zst")), (.var "mode")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 2))) (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while flushing")])) .nop))) (.whileLoop fuel (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.ifElse (.binop .lt (.call "OutputBuffer_Grow" [(.unop .addr (.var "buffer")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "deflate" [(.unop .addr (.field (.var "self") "zst")), (.var "mode")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 2))) (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while flushing")])) .nop))))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .eq (.var "err") (.int 1)) (.binop .eq (.var "mode") (.int 4))) (.seq (.callAssign "err" "deflateEnd" [(.unop .addr (.field (.var "self") "zst"))]) (.ifElse (.binop .ne (.var "err") (.int 0)) (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while finishing compression")])) (.assignField (.var "self") "is_initialised" (.int 0)))) (.ifElse (.binop .and (.binop .ne (.var "err") (.int 0)) (.binop .ne (.var "err") (.unop .neg (.int 5)))) (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while flushing")])) .nop)) (.seq (.callAssign "return_value" "OutputBuffer_Finish" [(.unop .addr (.var "buffer")), (.field (.field (.var "self") "zst") "avail_out")]) (.seq (.ifElse (.binop .ne (.var "return_value") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "OutputBuffer_OnError" [(.unop .addr (.var "buffer"))])) (.seq (.assignLocal "return_value" (.int 0)) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "return_value")))))))))))))))) }

def c_Modules_zlibmodule_c_zlib_Compress_flush_impl_L991_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_mode : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] s_1.2; (((evalBinOp .eq a_mode (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_zlibmodule_c_zlib_Compress_flush_impl_L991_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_mode] h = s_2.1)))

theorem c_Modules_zlibmodule_c_zlib_Compress_flush_impl_L991_thm : c_Modules_zlibmodule_c_zlib_Compress_flush_impl_L991_spec := by unfold c_Modules_zlibmodule_c_zlib_Compress_flush_impl_L991_spec c_Modules_zlibmodule_c_zlib_Compress_flush_impl_L991_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:1250-1356` (`zlib_Decompress_flush_impl`). -/
def c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_fn (fuel : Nat) : CFunc :=
  { name := "zlib_Decompress_flush_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1250
    lineEnd := 1356
    params := ["self", "cls", "length"]
    body := (.seq (.assignLocal "buffer" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "module" "PyType_GetModule" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "module") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_zlib_state" [(.var "module")]) (.seq (.ifElse (.binop .le (.var "length") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "length must be greater than zero")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.unop .not (.field (.var "self") "is_initialised")) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "Py_GetConstant" [(.int 8)]))) .nop) (.seq (.ifElse (.binop .eq (.call "PyObject_GetBuffer" [(.field (.var "self") "unconsumed_tail"), (.unop .addr (.var "data")), (.int 0)]) (.unop .neg (.int 1))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.int 0))) .nop) (.seq (.assignField (.field (.var "self") "zst") "next_in" (.field (.var "data") "buf")) (.seq (.assignLocal "ibuflen" (.field (.var "data") "len")) (.seq (.ifElse (.binop .lt (.call "OutputBuffer_WindowInitWithSize" [(.unop .addr (.var "buffer")), (.unop .addr (.var "window")), (.var "length"), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop) (.seq (.seq (.seq (.exprStmt (.call "arrange_input_buffer" [(.unop .addr (.field (.var "self") "zst")), (.unop .addr (.var "ibuflen"))])) (.seq (.assignLocal "flush" (.ite (.binop .eq (.var "ibuflen") (.int 0)) (.int 4) (.int 0))) (.seq (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.ifElse (.binop .lt (.call "OutputBuffer_WindowGrow" [(.unop .addr (.var "buffer")), (.unop .addr (.var "window")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "inflate" [(.unop .addr (.field (.var "self") "zst")), (.var "flush")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.switch (.var "err") [(0, .nop), (1, .nop)] .nop))) (.whileLoop fuel (.binop .or (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.binop .eq (.var "err") (.int 2))) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.ifElse (.binop .lt (.call "OutputBuffer_WindowGrow" [(.unop .addr (.var "buffer")), (.unop .addr (.var "window")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "inflate" [(.unop .addr (.field (.var "self") "zst")), (.var "flush")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.switch (.var "err") [(0, .nop), (1, .nop)] .nop))))))) (.whileLoop fuel (.binop .and (.binop .ne (.var "err") (.int 1)) (.binop .ne (.var "ibuflen") (.int 0))) (.seq (.exprStmt (.call "arrange_input_buffer" [(.unop .addr (.field (.var "self") "zst")), (.unop .addr (.var "ibuflen"))])) (.seq (.assignLocal "flush" (.ite (.binop .eq (.var "ibuflen") (.int 0)) (.int 4) (.int 0))) (.seq (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.ifElse (.binop .lt (.call "OutputBuffer_WindowGrow" [(.unop .addr (.var "buffer")), (.unop .addr (.var "window")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "inflate" [(.unop .addr (.field (.var "self") "zst")), (.var "flush")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.switch (.var "err") [(0, .nop), (1, .nop)] .nop))) (.whileLoop fuel (.binop .or (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.binop .eq (.var "err") (.int 2))) (.seq (.ifElse (.binop .eq (.field (.field (.var "self") "zst") "avail_out") (.int 0)) (.ifElse (.binop .lt (.call "OutputBuffer_WindowGrow" [(.unop .addr (.var "buffer")), (.unop .addr (.var "window")), (.unop .addr (.field (.field (.var "self") "zst") "next_out")), (.unop .addr (.field (.field (.var "self") "zst") "avail_out"))]) (.int 0)) .nop .nop) .nop) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.callAssign "err" "inflate" [(.unop .addr (.field (.var "self") "zst")), (.var "flush")]) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.switch (.var "err") [(0, .nop), (1, .nop)] .nop))))))))) (.seq (.ifElse (.binop .lt (.call "save_unconsumed_input" [(.var "self"), (.unop .addr (.var "data")), (.var "err")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .eq (.var "err") (.int 1)) (.seq (.assignField (.var "self") "eof" (.int 1)) (.seq (.assignField (.var "self") "is_initialised" (.int 0)) (.seq (.callAssign "err" "inflateEnd" [(.unop .addr (.field (.var "self") "zst"))]) (.ifElse (.binop .ne (.var "err") (.int 0)) (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while finishing decompression")])) .nop)))) (.ifElse (.binop .and (.binop .ne (.var "err") (.int 0)) (.binop .ne (.var "err") (.unop .neg (.int 5)))) (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while decompressing data")])) .nop)) (.seq (.callAssign "return_value" "OutputBuffer_WindowFinish" [(.unop .addr (.var "buffer")), (.unop .addr (.var "window")), (.field (.field (.var "self") "zst") "avail_out")]) (.seq (.ifElse (.binop .ne (.var "return_value") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "OutputBuffer_WindowOnError" [(.unop .addr (.var "buffer")), (.unop .addr (.var "window"))])) (.seq (.assignLocal "return_value" (.int 0)) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "data"))])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.var "return_value")))))))))))))))))))))) }

def c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_length : CVal),
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModule" [a_cls] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le a_length (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_length] h).exc.isSome = true ∧ callCFuncRet (c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_length] h = (CVal.int 0))))

theorem c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_thm : c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_spec := by unfold c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_spec c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:1434-1470` (`arrange_output_buffer_with_maximum`). -/
def c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_fn : CFunc :=
  { name := "arrange_output_buffer_with_maximum"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1434
    lineEnd := 1470
    params := ["avail_out", "next_out", "buffer", "length", "max_length"]
    body := (.seq (.ifElse (.binop .eq (.unop .deref (.var "buffer")) (.int 0)) (.seq (.ifElse (.unop .not (.call "PyBytes_FromStringAndSize" [(.int 0), (.var "length")])) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "occupied" (.int 0))) (.seq (.assignLocal "occupied" (.binop .sub (.unop .deref (.var "next_out")) (.call "PyBytes_AS_STRING" [(.unop .deref (.var "buffer"))]))) (.ifElse (.binop .eq (.var "length") (.var "occupied")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "length") (.var "max_length")) (.ret (.unop .neg (.int 2))) .nop) (.seq (.ifElse (.binop .le (.var "length") (.binop .shr (.var "max_length") (.int 1))) (.assignLocal "new_length" (.binop .shl (.var "length") (.int 1))) (.assignLocal "new_length" (.var "max_length"))) (.seq (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.var "buffer"), (.var "new_length")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "length" (.var "new_length")))))) .nop))) (.seq (.exprStmt (.ite (.binop .gt (.binop .sub (.var "length") (.var "occupied")) (.int 4294967295)) (.int 4294967295) (.binop .sub (.var "length") (.var "occupied")))) (.seq (.exprStmt (.binop .add (.call "PyBytes_AS_STRING" [(.unop .deref (.var "buffer"))]) (.var "occupied"))) (.ret (.var "length"))))) }

def c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_spec : Prop :=
  ∀ (h : CHeap) (a_avail_out : CVal) (a_next_out : CVal) (a_buffer : CVal) (a_length : CVal) (a_max_length : CVal),
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), a_length] h; (((evalBinOp .eq (evalUnOp .deref a_buffer) (CVal.int 0))).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_fn [a_avail_out, a_next_out, a_buffer, a_length, a_max_length] h = a_length))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [(CVal.int 0), a_length] h; (((evalBinOp .eq (evalUnOp .deref a_buffer) (CVal.int 0))).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_fn [a_avail_out, a_next_out, a_buffer, a_length, a_max_length] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyBytes_AS_STRING" [(evalUnOp .deref a_buffer)] h; (((evalBinOp .eq (evalUnOp .deref a_buffer) (CVal.int 0))).truthy = false → ((evalBinOp .eq a_length (evalBinOp .sub (evalUnOp .deref a_next_out) s_1.1))).truthy = false → (callCFuncRet c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_fn [a_avail_out, a_next_out, a_buffer, a_length, a_max_length] h = a_length)))

theorem c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_thm : c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_spec := by unfold c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_spec c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:1577-1687` (`decompress`). -/
def c_Modules_zlibmodule_c_decompress_L1577_fn : CFunc :=
  { name := "decompress"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1577
    lineEnd := 1687
    params := ["self", "data", "len", "max_length"]
    body := (.seq (.ifElse (.binop .ne (.field (.field (.var "self") "zst") "next_in") (.int 0)) (.seq (.assignLocal "avail_now" (.binop .sub (.binop .add (.field (.var "self") "input_buffer") (.field (.var "self") "input_buffer_size")) (.binop .add (.field (.field (.var "self") "zst") "next_in") (.field (.var "self") "avail_in_real")))) (.seq (.assignLocal "avail_total" (.binop .sub (.field (.var "self") "input_buffer_size") (.field (.var "self") "avail_in_real"))) (.seq (.ifElse (.binop .lt (.var "avail_total") (.var "len")) (.seq (.assignLocal "offset" (.binop .sub (.field (.field (.var "self") "zst") "next_in") (.field (.var "self") "input_buffer"))) (.seq (.assignLocal "new_size" (.binop .sub (.binop .add (.field (.var "self") "input_buffer_size") (.var "len")) (.var "avail_now"))) (.seq (.callAssign "tmp" "PyMem_Realloc" [(.field (.var "self") "input_buffer"), (.var "new_size")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_MemoryError")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "self") "input_buffer" (.var "tmp")) (.seq (.assignField (.var "self") "input_buffer_size" (.var "new_size")) (.assignField (.field (.var "self") "zst") "next_in" (.binop .add (.field (.var "self") "input_buffer") (.var "offset"))))))))) (.ifElse (.binop .lt (.var "avail_now") (.var "len")) (.seq (.exprStmt (.call "memmove" [(.field (.var "self") "input_buffer"), (.field (.field (.var "self") "zst") "next_in"), (.field (.var "self") "avail_in_real")])) (.assignField (.field (.var "self") "zst") "next_in" (.field (.var "self") "input_buffer"))) .nop)) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.field (.field (.var "self") "zst") "next_in") (.field (.var "self") "avail_in_real")), (.var "data"), (.var "len")])) (.seq (.assignField (.var "self") "avail_in_real" (.binop .add (.field (.var "self") "avail_in_real") (.var "len"))) (.assignLocal "input_buffer_in_use" (.int 1))))))) (.seq (.assignField (.field (.var "self") "zst") "next_in" (.var "data")) (.seq (.assignField (.var "self") "avail_in_real" (.var "len")) (.assignLocal "input_buffer_in_use" (.int 0))))) (.seq (.callAssign "result" "decompress_buf" [(.var "self"), (.var "max_length")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.assignField (.field (.var "self") "zst") "next_in" (.int 0)) (.ret (.int 0))) .nop) (.seq (.ifElse (.field (.var "self") "eof") (.seq (.assignField (.var "self") "needs_input" (.int 0)) (.ifElse (.binop .gt (.field (.var "self") "avail_in_real") (.int 0)) (.seq (.callAssign "unused_data" "PyBytes_FromStringAndSize" [(.field (.field (.var "self") "zst") "next_in"), (.field (.var "self") "avail_in_real")]) (.seq (.ifElse (.binop .eq (.var "unused_data") (.int 0)) .nop .nop) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "unused_data"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "unused_data")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))))) .nop)) (.ifElse (.binop .eq (.field (.var "self") "avail_in_real") (.int 0)) (.seq (.assignField (.field (.var "self") "zst") "next_in" (.int 0)) (.assignField (.var "self") "needs_input" (.int 1))) (.seq (.assignField (.var "self") "needs_input" (.int 0)) (.ifElse (.unop .not (.var "input_buffer_in_use")) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "self") "input_buffer") (.int 0)) (.binop .lt (.field (.var "self") "input_buffer_size") (.field (.var "self") "avail_in_real"))) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "self") "input_buffer")])) (.assignField (.var "self") "input_buffer" (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "input_buffer") (.int 0)) (.seq (.assignField (.var "self") "input_buffer" (.call "PyMem_Malloc" [(.field (.var "self") "avail_in_real")])) (.seq (.ifElse (.binop .eq (.field (.var "self") "input_buffer") (.int 0)) (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_MemoryError")])) .nop) (.assignField (.var "self") "input_buffer_size" (.field (.var "self") "avail_in_real")))) .nop) (.seq (.exprStmt (.call "memcpy" [(.field (.var "self") "input_buffer"), (.field (.field (.var "self") "zst") "next_in"), (.field (.var "self") "avail_in_real")])) (.assignField (.field (.var "self") "zst") "next_in" (.field (.var "self") "input_buffer"))))) .nop)))) (.seq (.ret (.var "result")) (.seq (.assignField (.field (.var "self") "zst") "next_in" (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "result")])) (.ret (.int 0))))))))) }

def c_Modules_zlibmodule_c_decompress_L1577_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_data : CVal) (a_len : CVal) (a_max_length : CVal),
    (let s_1 := defaultCEnv "PyMem_Realloc" [(h.fields o_self "input_buffer"), (evalBinOp .sub (evalBinOp .add (h.fields o_self "input_buffer_size") a_len) (evalBinOp .sub (evalBinOp .add (h.fields o_self "input_buffer") (h.fields o_self "input_buffer_size")) (evalBinOp .add (fieldVal h (h.fields o_self "zst") "next_in") (h.fields o_self "avail_in_real"))))] h; (((evalBinOp .ne (fieldVal h (h.fields o_self "zst") "next_in") (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .sub (h.fields o_self "input_buffer_size") (h.fields o_self "avail_in_real")) a_len)).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_zlibmodule_c_decompress_L1577_fn [(CVal.ptr o_self), a_data, a_len, a_max_length] h).exc.isSome = true ∧ callCFuncRet c_Modules_zlibmodule_c_decompress_L1577_fn [(CVal.ptr o_self), a_data, a_len, a_max_length] h = (CVal.int 0))))

theorem c_Modules_zlibmodule_c_decompress_L1577_thm : c_Modules_zlibmodule_c_decompress_L1577_spec := by unfold c_Modules_zlibmodule_c_decompress_L1577_spec c_Modules_zlibmodule_c_decompress_L1577_fn; c_wp_loop

/-- Mirror of `Modules/zlibmodule.c:1749-1796` (`zlib__ZlibDecompressor_impl`). -/
def c_Modules_zlibmodule_c_zlib__ZlibDecompressor_impl_L1749_fn : CFunc :=
  { name := "zlib__ZlibDecompressor_impl"
    pyFile := "Modules/zlibmodule.c"
    lineStart := 1749
    lineEnd := 1796
    params := ["type", "wbits", "zdict"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "type")]) (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "eof" (.int 0)) (.seq (.assignField (.var "self") "needs_input" (.int 1)) (.seq (.assignField (.var "self") "avail_in_real" (.int 0)) (.seq (.assignField (.var "self") "input_buffer" (.int 0)) (.seq (.assignField (.var "self") "input_buffer_size" (.int 0)) (.seq (.assignField (.var "self") "zdict" (.call "_Py_XNewRef" [(.var "zdict")])) (.seq (.assignField (.field (.var "self") "zst") "opaque" (.int 0)) (.seq (.assignField (.field (.var "self") "zst") "zalloc" (.var "PyZlib_Malloc")) (.seq (.assignField (.field (.var "self") "zst") "zfree" (.var "PyZlib_Free")) (.seq (.assignField (.field (.var "self") "zst") "next_in" (.int 0)) (.seq (.assignField (.field (.var "self") "zst") "avail_in" (.int 0)) (.seq (.assignField (.var "self") "unused_data" (.call "Py_GetConstant" [(.int 8)])) (.seq (.assignField (.var "self") "mutex" (.opaque "compound_lit" [])) (.seq (.callAssign "err" "inflateInit2_" [(.unop .addr (.field (.var "self") "zst")), (.var "wbits"), (.str "1.3"), (.opaque "sizeof_z_stream" [])]) (.switch (.var "err") [(0, (.seq (.assignField (.var "self") "is_initialised" (.int 1)) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "self") "zdict") (.int 0)) (.binop .lt (.var "wbits") (.int 0))) (.ifElse (.binop .lt (.call "set_inflate_zdict_ZlibDecompressor" [(.var "state"), (.var "self")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))) .nop) .nop) (.ret (.var "self")))))] (.seq (.exprStmt (.call "zlib_error" [(.var "state"), (.field (.var "self") "zst"), (.var "err"), (.str "while creating decompression object")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "self")])) (.ret (.int 0))))))))))))))))))))))) }

def c_Modules_zlibmodule_c_zlib__ZlibDecompressor_impl_L1749_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_wbits : CVal) (a_zdict : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_type] h; let s_2 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_zlibmodule_c_zlib__ZlibDecompressor_impl_L1749_fn [a_type, a_wbits, a_zdict] h = (CVal.int 0))))

theorem c_Modules_zlibmodule_c_zlib__ZlibDecompressor_impl_L1749_thm : c_Modules_zlibmodule_c_zlib__ZlibDecompressor_impl_L1749_spec := by unfold c_Modules_zlibmodule_c_zlib__ZlibDecompressor_impl_L1749_spec c_Modules_zlibmodule_c_zlib__ZlibDecompressor_impl_L1749_fn; c_wp_loop

/-- Mirror of `Objects/abstract.c:95-152` (`PyObject_LengthHint`). -/
def c_Objects_abstract_c_PyObject_LengthHint_L95_fn : CFunc :=
  { name := "PyObject_LengthHint"
    pyFile := "Objects/abstract.c"
    lineStart := 95
    lineEnd := 152
    params := ["o", "defaultvalue"]
    body := (.seq (.ifElse (.call "_PyObject_HasLen" [(.var "o")]) (.seq (.callAssign "res" "PyObject_Size" [(.var "o")]) (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "PyExc_TypeError")])) (.ret (.unop .neg (.int 1))) .nop) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")]))))) (.ret (.var "res")))) .nop) (.seq (.callAssign "hint" "_PyObject_LookupSpecial" [(.var "o"), (.unop .addr (.opaque "_Py_ID:__length_hint__" []))]) (.seq (.ifElse (.binop .eq (.var "hint") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.ret (.var "defaultvalue"))) .nop) (.seq (.callAssign "result" "_PyObject_CallNoArgs" [(.var "hint")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "hint")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "PyExc_TypeError")]) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.ret (.var "defaultvalue"))) .nop) (.ret (.unop .neg (.int 1))))) (.ifElse (.binop .eq (.var "result") (.unop .addr (.var "_Py_NotImplementedStruct"))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.var "defaultvalue"))) .nop)) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "result")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%T.__length_hint__() must return an int, not %T"), (.var "o"), (.var "result")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "res" "PyLong_AsSsize_t" [(.var "result")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.seq (.ifElse (.binop .and (.binop .lt (.var "res") (.int 0)) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "%T.__length_hint__() must return a non-negative int"), (.var "o")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "res"))))))))))))) }

def c_Objects_abstract_c_PyObject_LengthHint_L95_spec : Prop :=
  ∀ (h : CHeap) (a_o : CVal) (a_defaultvalue : CVal),
    (let s_1 := defaultCEnv "_PyObject_HasLen" [a_o] h; let s_2 := defaultCEnv "PyObject_Size" [a_o] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_abstract_c_PyObject_LengthHint_L95_fn [a_o, a_defaultvalue] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_HasLen" [a_o] h; let s_2 := defaultCEnv "PyObject_Size" [a_o] s_1.2; let s_3 := defaultCEnv "_PyThreadState_GET" [] s_2.2; let s_4 := defaultCEnv "_PyErr_ExceptionMatches" [s_3.1, CVal.null] s_3.2; ((s_1.1).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Objects_abstract_c_PyObject_LengthHint_L95_fn [a_o, a_defaultvalue] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Objects_abstract_c_PyObject_LengthHint_L95_thm : c_Objects_abstract_c_PyObject_LengthHint_L95_spec := by unfold c_Objects_abstract_c_PyObject_LengthHint_L95_spec c_Objects_abstract_c_PyObject_LengthHint_L95_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-timemodule-c-py-process-time-L1301"
    pyFile := "Modules/timemodule.c"
    pyFns := ["py_process_time"]
    statement := "py_process_time satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/timemodule.c:1301-1425"
    status := .proven
    prop := ``c_Modules_timemodule_c_py_process_time_L1301_spec
    thm := some ``c_Modules_timemodule_c_py_process_time_L1301_thm },
  { id := "c-wp-Modules-timemodule-c-PyTime-GetThreadTimeWithInfo-L1503"
    pyFile := "Modules/timemodule.c"
    pyFns := ["_PyTime_GetThreadTimeWithInfo"]
    statement := "_PyTime_GetThreadTimeWithInfo satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/timemodule.c:1503-1522"
    status := .proven
    prop := ``c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_spec
    thm := some ``c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1503_thm },
  { id := "c-wp-Modules-timemodule-c-PyTime-GetThreadTimeWithInfo-L1527"
    pyFile := "Modules/timemodule.c"
    pyFns := ["_PyTime_GetThreadTimeWithInfo"]
    statement := "_PyTime_GetThreadTimeWithInfo satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/timemodule.c:1527-1539"
    status := .proven
    prop := ``c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_spec
    thm := some ``c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1527_thm },
  { id := "c-wp-Modules-timemodule-c-PyTime-GetThreadTimeWithInfo-L1563"
    pyFile := "Modules/timemodule.c"
    pyFns := ["_PyTime_GetThreadTimeWithInfo"]
    statement := "_PyTime_GetThreadTimeWithInfo satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/timemodule.c:1563-1589"
    status := .proven
    prop := ``c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_spec
    thm := some ``c_Modules_timemodule_c__PyTime_GetThreadTimeWithInfo_L1563_thm },
  { id := "c-wp-Modules-timemodule-c-time-get-clock-info-L1641"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_get_clock_info"]
    statement := "time_get_clock_info satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/timemodule.c:1641-1761"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_get_clock_info_L1641_spec
    thm := some ``c_Modules_timemodule_c_time_get_clock_info_L1641_thm },
  { id := "c-wp-Modules-timemodule-c-pysleep-L2228"
    pyFile := "Modules/timemodule.c"
    pyFns := ["pysleep"]
    statement := "pysleep satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/timemodule.c:2228-2407"
    status := .proven
    prop := ``c_Modules_timemodule_c_pysleep_L2228_spec
    thm := some ``c_Modules_timemodule_c_pysleep_L2228_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-decimal-impl-L172"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_decimal_impl"]
    statement := "unicodedata_UCD_decimal_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/unicodedata.c:172-206"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_decimal_impl_L172_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-numeric-impl-L258"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_numeric_impl"]
    statement := "unicodedata_UCD_numeric_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/unicodedata.c:258-291"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_numeric_impl_L258_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-decomposition-impl-L461"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_decomposition_impl"]
    statement := "unicodedata_UCD_decomposition_impl satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/unicodedata.c:461-531"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_decomposition_impl_L461_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_decomposition_impl_L461_thm },
  { id := "c-wp-Modules-unicodedata-c-canonical-ordering-sort-counting-L586"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["canonical_ordering_sort_counting"]
    statement := "canonical_ordering_sort_counting satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/unicodedata.c:586-615"
    status := .proven
    prop := ``c_Modules_unicodedata_c_canonical_ordering_sort_counting_L586_spec
    thm := some ``c_Modules_unicodedata_c_canonical_ordering_sort_counting_L586_thm },
  { id := "c-wp-Modules-unicodedata-c-nfd-nfkd-L618"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["nfd_nfkd"]
    statement := "nfd_nfkd satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/unicodedata.c:618-782"
    status := .proven
    prop := ``c_Modules_unicodedata_c_nfd_nfkd_L618_spec
    thm := some ``c_Modules_unicodedata_c_nfd_nfkd_L618_thm },
  { id := "c-wp-Modules-unicodedata-c-nfc-nfkc-L801"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["nfc_nfkc"]
    statement := "nfc_nfkc satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/unicodedata.c:801-937"
    status := .proven
    prop := ``c_Modules_unicodedata_c_nfc_nfkc_L801_spec
    thm := some ``c_Modules_unicodedata_c_nfc_nfkc_L801_thm },
  { id := "c-wp-Modules-unicodedata-c-is-normalized-quickcheck-L956"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["is_normalized_quickcheck"]
    statement := "is_normalized_quickcheck satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/unicodedata.c:956-1005"
    status := .proven
    prop := ``c_Modules_unicodedata_c_is_normalized_quickcheck_L956_spec
    thm := some ``c_Modules_unicodedata_c_is_normalized_quickcheck_L956_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-is-normalized-impl-L1022"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_is_normalized_impl"]
    statement := "unicodedata_UCD_is_normalized_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/unicodedata.c:1022-1073"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_is_normalized_impl_L1022_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-UCD-normalize-impl-L1090"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_UCD_normalize_impl"]
    statement := "unicodedata_UCD_normalize_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/unicodedata.c:1090-1130"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_UCD_normalize_impl_L1090_thm },
  { id := "c-wp-Modules-unicodedata-c-getucname-L1434"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_getucname"]
    statement := "_getucname satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/unicodedata.c:1434-1502"
    status := .proven
    prop := ``c_Modules_unicodedata_c__getucname_L1434_spec
    thm := some ``c_Modules_unicodedata_c__getucname_L1434_thm },
  { id := "c-wp-Modules-unicodedata-c-find-syllable-L1514"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["find_syllable"]
    statement := "find_syllable satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/unicodedata.c:1514-1531"
    status := .proven
    prop := ``c_Modules_unicodedata_c_find_syllable_L1514_spec
    thm := some ``c_Modules_unicodedata_c_find_syllable_L1514_thm },
  { id := "c-wp-Modules-unicodedata-c-getcode-L1577"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_getcode"]
    statement := "_getcode satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/unicodedata.c:1577-1628"
    status := .proven
    prop := ``c_Modules_unicodedata_c__getcode_L1577_spec
    thm := some ``c_Modules_unicodedata_c__getcode_L1577_thm },
  { id := "c-wp-Modules-unicodedata-c-grapheme-break-L1855"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["grapheme_break"]
    statement := "grapheme_break satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/unicodedata.c:1855-1935"
    status := .proven
    prop := ``c_Modules_unicodedata_c_grapheme_break_L1855_spec
    thm := some ``c_Modules_unicodedata_c_grapheme_break_L1855_thm },
  { id := "c-wp-Modules-unicodedata-c-Py-NextGraphemeBreak-L1951"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["_Py_NextGraphemeBreak"]
    statement := "_Py_NextGraphemeBreak satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/unicodedata.c:1951-1979"
    status := .proven
    prop := ``c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_spec
    thm := some ``c_Modules_unicodedata_c__Py_NextGraphemeBreak_L1951_thm },
  { id := "c-wp-Modules-unicodedata-c-unicodedata-iter-graphemes-impl-L2138"
    pyFile := "Modules/unicodedata.c"
    pyFns := ["unicodedata_iter_graphemes_impl"]
    statement := "unicodedata_iter_graphemes_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/unicodedata.c:2138-2155"
    status := .proven
    prop := ``c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_spec
    thm := some ``c_Modules_unicodedata_c_unicodedata_iter_graphemes_impl_L2138_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-compressobj-impl-L561"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_compressobj_impl"]
    statement := "zlib_compressobj_impl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/zlibmodule.c:561-616"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_compressobj_impl_L561_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-decompressobj-impl-L655"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_decompressobj_impl"]
    statement := "zlib_decompressobj_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/zlibmodule.c:655-702"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_decompressobj_impl_L655_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-Decompress-decompress-impl-L882"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_Decompress_decompress_impl"]
    statement := "zlib_Decompress_decompress_impl satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/zlibmodule.c:882-974"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_Decompress_decompress_impl_L882_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_Decompress_decompress_impl_L882_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-Compress-flush-impl-L991"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_Compress_flush_impl"]
    statement := "zlib_Compress_flush_impl satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/zlibmodule.c:991-1063"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_Compress_flush_impl_L991_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_Compress_flush_impl_L991_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-Decompress-flush-impl-L1250"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib_Decompress_flush_impl"]
    statement := "zlib_Decompress_flush_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/zlibmodule.c:1250-1356"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_spec
    thm := some ``c_Modules_zlibmodule_c_zlib_Decompress_flush_impl_L1250_thm },
  { id := "c-wp-Modules-zlibmodule-c-arrange-output-buffer-with-maximum-L1434"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["arrange_output_buffer_with_maximum"]
    statement := "arrange_output_buffer_with_maximum satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/zlibmodule.c:1434-1470"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_spec
    thm := some ``c_Modules_zlibmodule_c_arrange_output_buffer_with_maximum_L1434_thm },
  { id := "c-wp-Modules-zlibmodule-c-decompress-L1577"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["decompress"]
    statement := "decompress satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/zlibmodule.c:1577-1687"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_decompress_L1577_spec
    thm := some ``c_Modules_zlibmodule_c_decompress_L1577_thm },
  { id := "c-wp-Modules-zlibmodule-c-zlib-ZlibDecompressor-impl-L1749"
    pyFile := "Modules/zlibmodule.c"
    pyFns := ["zlib__ZlibDecompressor_impl"]
    statement := "zlib__ZlibDecompressor_impl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/zlibmodule.c:1749-1796"
    status := .proven
    prop := ``c_Modules_zlibmodule_c_zlib__ZlibDecompressor_impl_L1749_spec
    thm := some ``c_Modules_zlibmodule_c_zlib__ZlibDecompressor_impl_L1749_thm },
  { id := "c-wp-Objects-abstract-c-PyObject-LengthHint-L95"
    pyFile := "Objects/abstract.c"
    pyFns := ["PyObject_LengthHint"]
    statement := "PyObject_LengthHint satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Objects/abstract.c:95-152"
    status := .proven
    prop := ``c_Objects_abstract_c_PyObject_LengthHint_L95_spec
    thm := some ``c_Objects_abstract_c_PyObject_LengthHint_L95_thm }
]

end PyLean.CWP.CWave29q
