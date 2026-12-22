import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave27b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/timemodule.c:394-412` (`time_sleep`). -/
def c_Modules_timemodule_c_time_sleep_L394_fn : CFunc :=
  { name := "time_sleep"
    pyFile := "Modules/timemodule.c"
    lineStart := 394
    lineEnd := 412
    params := ["self", "timeout_obj"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "time.sleep"), (.str "O"), (.var "timeout_obj")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "_PyTime_FromSecondsObject" [(.unop .addr (.var "timeout")), (.var "timeout_obj"), (.int 3)]) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "timeout") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "sleep length must be non-negative")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.call "pysleep" [(.var "timeout")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Modules_timemodule_c_time_sleep_L394_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_timeout_obj : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "time.sleep"), (CVal.str "O"), a_timeout_obj] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_sleep_L394_fn [a_self, a_timeout_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "time.sleep"), (CVal.str "O"), a_timeout_obj] h; let s_2 := defaultCEnv "_PyTime_FromSecondsObject" [(evalUnOp .addr CVal.null), a_timeout_obj, (CVal.int 3)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_sleep_L394_fn [a_self, a_timeout_obj] h = (CVal.int 0))))

theorem c_Modules_timemodule_c_time_sleep_L394_thm : c_Modules_timemodule_c_time_sleep_L394_spec := by unfold c_Modules_timemodule_c_time_sleep_L394_spec c_Modules_timemodule_c_time_sleep_L394_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:784-867` (`time_strftime1`). -/
def c_Modules_timemodule_c_time_strftime1_L784_fn (fuel : Nat) : CFunc :=
  { name := "time_strftime1"
    pyFile := "Modules/timemodule.c"
    lineStart := 784
    lineEnd := 867
    params := ["outbuf", "bufsize", "format", "fmtlen", "tm"]
    body := (.whileLoop fuel (.int 1) (.seq (.ifElse (.binop .gt (.unop .deref (.var "bufsize")) (.binop .div (.int 9223372036854775807) (.opaque "sizeof_wchar_t" []))) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "tmp" "PyMem_Realloc" [(.unop .deref (.var "outbuf")), (.binop .mul (.unop .deref (.var "bufsize")) (.opaque "sizeof_wchar_t" []))]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.unop .deref (.var "outbuf"))])) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))))) .nop) (.seq (.exprStmt (.var "tmp")) (.seq (.callAssign "buflen" "wcsftime" [(.unop .deref (.var "outbuf")), (.unop .deref (.var "bufsize")), (.var "format"), (.var "tm")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "buflen") (.int 0)) (.binop .lt (.unop .deref (.var "bufsize")) (.binop .mul (.int 256) (.var "fmtlen")))) .nop .nop) (.ret (.call "PyUnicode_FromWideChar" [(.unop .deref (.var "outbuf")), (.var "buflen")]))))))))) }

def c_Modules_timemodule_c_time_strftime1_L784_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_outbuf : CVal) (a_bufsize : CVal) (a_format : CVal) (a_fmtlen : CVal) (a_tm : CVal),
    (((CVal.int 1)).truthy = true → ((evalBinOp .gt (evalUnOp .deref a_bufsize) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_wchar_t" [])))).truthy = true → ((callCFuncHeap (c_Modules_timemodule_c_time_strftime1_L784_fn (fuel + 2)) [a_outbuf, a_bufsize, a_format, a_fmtlen, a_tm] h).exc.isSome = true ∧ callCFuncRet (c_Modules_timemodule_c_time_strftime1_L784_fn (fuel + 2)) [a_outbuf, a_bufsize, a_format, a_fmtlen, a_tm] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyMem_Realloc" [(evalUnOp .deref a_outbuf), (evalBinOp .mul (evalUnOp .deref a_bufsize) (CVal.opaque "sizeof_wchar_t" []))] h; (((CVal.int 1)).truthy = true → ((evalBinOp .gt (evalUnOp .deref a_bufsize) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules_timemodule_c_time_strftime1_L784_fn (fuel + 2)) [a_outbuf, a_bufsize, a_format, a_fmtlen, a_tm] h).exc.isSome = true ∧ callCFuncRet (c_Modules_timemodule_c_time_strftime1_L784_fn (fuel + 2)) [a_outbuf, a_bufsize, a_format, a_fmtlen, a_tm] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_Realloc" [(evalUnOp .deref a_outbuf), (evalBinOp .mul (evalUnOp .deref a_bufsize) (CVal.opaque "sizeof_wchar_t" []))] h; let s_2 := defaultCEnv "wcsftime" [(evalUnOp .deref a_outbuf), (evalUnOp .deref a_bufsize), a_format, a_tm] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromWideChar" [(evalUnOp .deref a_outbuf), s_2.1] s_2.2; (((CVal.int 1)).truthy = true → ((evalBinOp .gt (evalUnOp .deref a_bufsize) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) (evalBinOp .lt (evalUnOp .deref a_bufsize) (evalBinOp .mul (CVal.int 256) a_fmtlen)))).truthy = true → (callCFuncRet (c_Modules_timemodule_c_time_strftime1_L784_fn (fuel + 2)) [a_outbuf, a_bufsize, a_format, a_fmtlen, a_tm] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyMem_Realloc" [(evalUnOp .deref a_outbuf), (evalBinOp .mul (evalUnOp .deref a_bufsize) (CVal.opaque "sizeof_wchar_t" []))] h; let s_2 := defaultCEnv "wcsftime" [(evalUnOp .deref a_outbuf), (evalUnOp .deref a_bufsize), a_format, a_tm] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromWideChar" [(evalUnOp .deref a_outbuf), s_2.1] s_2.2; (((CVal.int 1)).truthy = true → ((evalBinOp .gt (evalUnOp .deref a_bufsize) (evalBinOp .div (CVal.int 9223372036854775807) (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_2.1 (CVal.int 0)) (evalBinOp .lt (evalUnOp .deref a_bufsize) (evalBinOp .mul (CVal.int 256) a_fmtlen)))).truthy = false → (callCFuncRet (c_Modules_timemodule_c_time_strftime1_L784_fn (fuel + 2)) [a_outbuf, a_bufsize, a_format, a_fmtlen, a_tm] h = s_3.1)))

theorem c_Modules_timemodule_c_time_strftime1_L784_thm : c_Modules_timemodule_c_time_strftime1_L784_spec := by unfold c_Modules_timemodule_c_time_strftime1_L784_spec c_Modules_timemodule_c_time_strftime1_L784_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:1035-1056` (`time_asctime`). -/
def c_Modules_timemodule_c_time_asctime_L1035_fn : CFunc :=
  { name := "time_asctime"
    pyFile := "Modules/timemodule.c"
    lineStart := 1035
    lineEnd := 1056
    params := ["module", "args"]
    body := (.seq (.assignLocal "tup" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "asctime"), (.int 0), (.int 1), (.unop .addr (.var "tup"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_time_state" [(.var "module")]) (.seq (.ifElse (.binop .eq (.var "tup") (.int 0)) (.seq (.callAssign "tt" "time" [(.int 0)]) (.ifElse (.binop .ne (.call "_PyTime_localtime" [(.var "tt"), (.unop .addr (.var "buf"))]) (.int 0)) (.ret (.int 0)) .nop)) (.ifElse (.binop .or (.unop .not (.call "gettmarg" [(.var "state"), (.var "tup"), (.unop .addr (.var "buf")), (.str "iiiiiiiii;asctime(): illegal time tuple argument")])) (.unop .not (.call "checktm" [(.unop .addr (.var "buf"))]))) (.ret (.int 0)) .nop)) (.ret (.call "_asctime" [(.unop .addr (.var "buf"))])))))) }

def c_Modules_timemodule_c_time_asctime_L1035_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "asctime"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_asctime_L1035_fn [a_module, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "asctime"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "get_time_state" [a_module] s_1.2; let s_3 := defaultCEnv "time" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyTime_localtime" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_asctime_L1035_fn [a_module, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "asctime"), (CVal.int 0), (CVal.int 1), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "get_time_state" [a_module] s_1.2; let s_3 := defaultCEnv "time" [(CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_PyTime_localtime" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_asctime" [(evalUnOp .addr CVal.null)] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_asctime_L1035_fn [a_module, a_args] h = s_5.1)))

theorem c_Modules_timemodule_c_time_asctime_L1035_thm : c_Modules_timemodule_c_time_asctime_L1035_spec := by unfold c_Modules_timemodule_c_time_asctime_L1035_spec c_Modules_timemodule_c_time_asctime_L1035_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:1086-1153` (`time_mktime`). -/
def c_Modules_timemodule_c_time_mktime_L1086_fn : CFunc :=
  { name := "time_mktime"
    pyFile := "Modules/timemodule.c"
    lineStart := 1086
    lineEnd := 1153
    params := ["module", "tm_tuple"]
    body := (.seq (.callAssign "state" "get_time_state" [(.var "module")]) (.seq (.ifElse (.unop .not (.call "gettmarg" [(.var "state"), (.var "tm_tuple"), (.unop .addr (.var "tm")), (.str "iiiiiiiii;mktime(): illegal time tuple argument")])) (.ret (.int 0)) .nop) (.seq (.assignField (.var "tm") "tm_wday" (.unop .neg (.int 1))) (.seq (.callAssign "tt" "mktime" [(.unop .addr (.var "tm"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "tt") (.unop .neg (.int 1))) (.binop .eq (.field (.var "tm") "tm_wday") (.unop .neg (.int 1)))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "mktime argument out of range")])) (.ret (.int 0))) .nop) (.ret (.call "PyFloat_FromDouble" [(.var "tt")]))))))) }

def c_Modules_timemodule_c_time_mktime_L1086_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_tm_tuple : CVal),
    (let s_1 := defaultCEnv "get_time_state" [a_module] h; let s_2 := defaultCEnv "gettmarg" [s_1.1, a_tm_tuple, (evalUnOp .addr CVal.null), (CVal.str "iiiiiiiii;mktime(): illegal time tuple argument")] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_time_mktime_L1086_fn [a_module, a_tm_tuple] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_time_state" [a_module] h; let s_2 := defaultCEnv "gettmarg" [s_1.1, a_tm_tuple, (evalUnOp .addr CVal.null), (CVal.str "iiiiiiiii;mktime(): illegal time tuple argument")] s_1.2; let s_3 := defaultCEnv "mktime" [(evalUnOp .addr CVal.null)] (setFieldVal s_2.2 CVal.null "tm_wday" (evalUnOp .neg (CVal.int 1))); (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) (evalBinOp .eq (fieldVal s_3.2 CVal.null "tm_wday") (evalUnOp .neg (CVal.int 1))))).truthy = true → ((callCFuncHeap c_Modules_timemodule_c_time_mktime_L1086_fn [a_module, a_tm_tuple] h).exc.isSome = true ∧ callCFuncRet c_Modules_timemodule_c_time_mktime_L1086_fn [a_module, a_tm_tuple] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_time_state" [a_module] h; let s_2 := defaultCEnv "gettmarg" [s_1.1, a_tm_tuple, (evalUnOp .addr CVal.null), (CVal.str "iiiiiiiii;mktime(): illegal time tuple argument")] s_1.2; let s_3 := defaultCEnv "mktime" [(evalUnOp .addr CVal.null)] (setFieldVal s_2.2 CVal.null "tm_wday" (evalUnOp .neg (CVal.int 1))); let s_4 := defaultCEnv "PyFloat_FromDouble" [s_3.1] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) (evalBinOp .eq (fieldVal s_3.2 CVal.null "tm_wday") (evalUnOp .neg (CVal.int 1))))).truthy = false → (callCFuncRet c_Modules_timemodule_c_time_mktime_L1086_fn [a_module, a_tm_tuple] h = s_4.1)))

theorem c_Modules_timemodule_c_time_mktime_L1086_thm : c_Modules_timemodule_c_time_mktime_L1086_spec := by unfold c_Modules_timemodule_c_time_mktime_L1086_spec c_Modules_timemodule_c_time_mktime_L1086_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:1274-1296` (`process_time_times`). -/
def c_Modules_timemodule_c_process_time_times_L1274_fn : CFunc :=
  { name := "process_time_times"
    pyFile := "Modules/timemodule.c"
    lineStart := 1274
    lineEnd := 1296
    params := ["state", "tp", "info"]
    body := (.seq (.assignLocal "base" (.unop .addr (.field (.var "state") "times_base"))) (.seq (.ifElse (.binop .eq (.call "times" [(.unop .addr (.var "process"))]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "info") (.seq (.assignField (.var "info") "implementation" (.str "times()")) (.seq (.assignField (.var "info") "resolution" (.call "_PyTimeFraction_Resolution" [(.var "base")])) (.seq (.assignField (.var "info") "monotonic" (.int 1)) (.assignField (.var "info") "adjustable" (.int 0))))) .nop) (.seq (.callAssign "ns" "_PyTimeFraction_Mul" [(.field (.var "process") "tms_utime"), (.var "base")]) (.seq (.assignLocal "ns" (.binop .add (.var "ns") (.call "_PyTimeFraction_Mul" [(.field (.var "process") "tms_stime"), (.var "base")]))) (.seq (.exprStmt (.var "ns")) (.ret (.int 1)))))))) }

def c_Modules_timemodule_c_process_time_times_L1274_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_tp : CVal) (o_info : Nat),
    (let s_1 := defaultCEnv "times" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules_timemodule_c_process_time_times_L1274_fn [(CVal.ptr o_state), a_tp, (CVal.ptr o_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "times" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((CVal.ptr o_info)).truthy = true → (callCFuncRet c_Modules_timemodule_c_process_time_times_L1274_fn [(CVal.ptr o_state), a_tp, (CVal.ptr o_info)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "times" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((CVal.ptr o_info)).truthy = false → (callCFuncRet c_Modules_timemodule_c_process_time_times_L1274_fn [(CVal.ptr o_state), a_tp, (CVal.ptr o_info)] h = (CVal.int 1))))

theorem c_Modules_timemodule_c_process_time_times_L1274_thm : c_Modules_timemodule_c_process_time_times_L1274_spec := by unfold c_Modules_timemodule_c_process_time_times_L1274_spec c_Modules_timemodule_c_process_time_times_L1274_fn; c_wp_loop

/-- Mirror of `Python/pystats.c:611-631` (`stats_zero_all`). -/
def c_Python_pystats_c_stats_zero_all_L611_fn : CFunc :=
  { name := "stats_zero_all"
    pyFile := "Python/pystats.c"
    lineStart := 611
    lineEnd := 631
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.ret .void) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "tstate") "interp") "pystats_struct") (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.ifElse (.field (.var "interp") "pystats_struct") (.exprStmt (.call "memset" [(.field (.var "interp") "pystats_struct"), (.int 0), (.opaque "sizeof_PyStats" [])])) .nop) (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])))))))) }

def c_Python_pystats_c_stats_zero_all_L611_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystats_c_stats_zero_all_L611_fn [] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "pystats_struct") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pystats_c_stats_zero_all_L611_fn [] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyEval_StopTheWorld" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "memset" [(fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "pystats_struct"), (CVal.int 0), (CVal.opaque "sizeof_PyStats" [])] s_2.2; let s_4 := defaultCEnv "_PyEval_StartTheWorld" [(fieldVal s_1.2 s_1.1 "interp")] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "pystats_struct") (CVal.int 0))).truthy = false → ((fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "pystats_struct")).truthy = true → ((callCFuncHeap c_Python_pystats_c_stats_zero_all_L611_fn [] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_pystats_c_stats_zero_all_L611_fn [] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyEval_StopTheWorld" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "_PyEval_StartTheWorld" [(fieldVal s_1.2 s_1.1 "interp")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "pystats_struct") (CVal.int 0))).truthy = false → ((fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "pystats_struct")).truthy = false → ((callCFuncHeap c_Python_pystats_c_stats_zero_all_L611_fn [] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_pystats_c_stats_zero_all_L611_fn [] h).exc = (s_3.2).exc)))

theorem c_Python_pystats_c_stats_zero_all_L611_thm : c_Python_pystats_c_stats_zero_all_L611_spec := by unfold c_Python_pystats_c_stats_zero_all_L611_spec c_Python_pystats_c_stats_zero_all_L611_fn; c_wp_loop

/-- Mirror of `Python/pystats.c:676-685` (`mem_is_zero`). -/
def c_Python_pystats_c_mem_is_zero_L676_fn (fuel : Nat) : CFunc :=
  { name := "mem_is_zero"
    pyFile := "Python/pystats.c"
    lineStart := 676
    lineEnd := 685
    params := ["ptr", "size"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.seq (.ifElse (.binop .ne (.unop .deref (.var "ptr")) (.int 0)) (.ret (.int 0)) .nop) (.assignLocal "ptr" (.binop .add (.var "ptr") (.int 1)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))) }

def c_Python_pystats_c_mem_is_zero_L676_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    (((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → (callCFuncRet (c_Python_pystats_c_mem_is_zero_L676_fn (fuel + 2)) [a_ptr, a_size] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .ne (evalUnOp .deref a_ptr) (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_pystats_c_mem_is_zero_L676_fn (fuel + 2)) [a_ptr, a_size] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .ne (evalUnOp .deref a_ptr) (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → (callCFuncRet (c_Python_pystats_c_mem_is_zero_L676_fn (fuel + 2)) [a_ptr, a_size] h = (CVal.int 1)))

theorem c_Python_pystats_c_mem_is_zero_L676_thm : c_Python_pystats_c_mem_is_zero_L676_spec := by unfold c_Python_pystats_c_mem_is_zero_L676_spec c_Python_pystats_c_mem_is_zero_L676_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:133-155` (`assemble_emit_exception_table_entry`). -/
def c_Python_assemble_c_assemble_emit_exception_table_entry_L133_fn : CFunc :=
  { name := "assemble_emit_exception_table_entry"
    pyFile := "Python/assemble.c"
    lineStart := 133
    lineEnd := 155
    params := ["a", "start", "end", "handler_offset", "handler"]
    body := (.seq (.callAssign "len" "__cwp_PyBytes_GET_SIZE" [(.field (.var "a") "a_except_table")]) (.seq (.ifElse (.binop .ge (.binop .add (.field (.var "a") "a_except_table_off") (.int 20)) (.var "len")) (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.field (.var "a") "a_except_table")), (.binop .mul (.var "len") (.int 2))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.assignLocal "size" (.binop .sub (.var "end") (.var "start"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "end") (.var "start"))])) (.seq (.assignLocal "target" (.var "handler_offset")) (.seq (.assignLocal "depth" (.binop .sub (.field (.var "handler") "h_startdepth") (.int 1))) (.seq (.ifElse (.binop .gt (.field (.var "handler") "h_preserve_lasti") (.int 0)) (.assignLocal "depth" (.binop .sub (.var "depth") (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "depth") (.int 0))])) (.seq (.assignLocal "depth_lasti" (.binop .bor (.binop .shl (.var "depth") (.int 1)) (.field (.var "handler") "h_preserve_lasti"))) (.seq (.exprStmt (.call "assemble_emit_exception_table_item" [(.var "a"), (.var "start"), (.binop .shl (.int 1) (.int 7))])) (.seq (.exprStmt (.call "assemble_emit_exception_table_item" [(.var "a"), (.var "size"), (.int 0)])) (.seq (.exprStmt (.call "assemble_emit_exception_table_item" [(.var "a"), (.var "target"), (.int 0)])) (.seq (.exprStmt (.call "assemble_emit_exception_table_item" [(.var "a"), (.var "depth_lasti"), (.int 0)])) (.ret (.int 0))))))))))))))) }

def c_Python_assemble_c_assemble_emit_exception_table_entry_L133_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (a_start : CVal) (a_end : CVal) (a_handler_offset : CVal) (o_handler : Nat),
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_except_table")] h; let s_2 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr (s_1.2.fields o_a "a_except_table")), (evalBinOp .mul s_1.1 (CVal.int 2))] s_1.2; (((evalBinOp .ge (evalBinOp .add (s_1.2.fields o_a "a_except_table_off") (CVal.int 20)) s_1.1)).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c_assemble_emit_exception_table_entry_L133_fn [(CVal.ptr o_a), a_start, a_end, a_handler_offset, (CVal.ptr o_handler)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_except_table")] h; let s_2 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr (s_1.2.fields o_a "a_except_table")), (evalBinOp .mul s_1.1 (CVal.int 2))] s_1.2; (((evalBinOp .ge (evalBinOp .add (s_1.2.fields o_a "a_except_table_off") (CVal.int 20)) s_1.1)).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (s_2.2.fields o_handler "h_preserve_lasti") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c_assemble_emit_exception_table_entry_L133_fn [(CVal.ptr o_a), a_start, a_end, a_handler_offset, (CVal.ptr o_handler)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_except_table")] h; let s_2 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr (s_1.2.fields o_a "a_except_table")), (evalBinOp .mul s_1.1 (CVal.int 2))] s_1.2; (((evalBinOp .ge (evalBinOp .add (s_1.2.fields o_a "a_except_table_off") (CVal.int 20)) s_1.1)).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (s_2.2.fields o_handler "h_preserve_lasti") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_assemble_c_assemble_emit_exception_table_entry_L133_fn [(CVal.ptr o_a), a_start, a_end, a_handler_offset, (CVal.ptr o_handler)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_except_table")] h; (((evalBinOp .ge (evalBinOp .add (s_1.2.fields o_a "a_except_table_off") (CVal.int 20)) s_1.1)).truthy = false → ((evalBinOp .gt (s_1.2.fields o_handler "h_preserve_lasti") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c_assemble_emit_exception_table_entry_L133_fn [(CVal.ptr o_a), a_start, a_end, a_handler_offset, (CVal.ptr o_handler)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_except_table")] h; (((evalBinOp .ge (evalBinOp .add (s_1.2.fields o_a "a_except_table_off") (CVal.int 20)) s_1.1)).truthy = false → ((evalBinOp .gt (s_1.2.fields o_handler "h_preserve_lasti") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_assemble_c_assemble_emit_exception_table_entry_L133_fn [(CVal.ptr o_a), a_start, a_end, a_handler_offset, (CVal.ptr o_handler)] h = (CVal.int 0))))

theorem c_Python_assemble_c_assemble_emit_exception_table_entry_L133_thm : c_Python_assemble_c_assemble_emit_exception_table_entry_L133_spec := by unfold c_Python_assemble_c_assemble_emit_exception_table_entry_L133_spec c_Python_assemble_c_assemble_emit_exception_table_entry_L133_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:258-267` (`write_location_info_long_form`). -/
def c_Python_assemble_c_write_location_info_long_form_L258_fn : CFunc :=
  { name := "write_location_info_long_form"
    pyFile := "Python/assemble.c"
    lineStart := 258
    lineEnd := 267
    params := ["a", "loc", "length"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .gt (.var "length") (.int 0)) (.binop .le (.var "length") (.int 8)))])) (.seq (.exprStmt (.call "write_location_first_byte" [(.var "a"), (.int 14), (.var "length")])) (.seq (.exprStmt (.call "write_location_signed_varint" [(.var "a"), (.binop .sub (.field (.var "loc") "lineno") (.field (.var "a") "a_lineno"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "loc") "end_lineno") (.field (.var "loc") "lineno"))])) (.seq (.exprStmt (.call "write_location_varint" [(.var "a"), (.binop .sub (.field (.var "loc") "end_lineno") (.field (.var "loc") "lineno"))])) (.seq (.exprStmt (.call "write_location_varint" [(.var "a"), (.binop .add (.field (.var "loc") "col_offset") (.int 1))])) (.exprStmt (.call "write_location_varint" [(.var "a"), (.binop .add (.field (.var "loc") "end_col_offset") (.int 1))])))))))) }

def c_Python_assemble_c_write_location_info_long_form_L258_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (o_loc : Nat) (a_length : CVal),
    (let s_1 := defaultCEnv "write_location_first_byte" [(CVal.ptr o_a), (CVal.int 14), a_length] h; let s_2 := defaultCEnv "write_location_signed_varint" [(CVal.ptr o_a), (evalBinOp .sub (s_1.2.fields o_loc "lineno") (s_1.2.fields o_a "a_lineno"))] s_1.2; let s_3 := defaultCEnv "write_location_varint" [(CVal.ptr o_a), (evalBinOp .sub (s_2.2.fields o_loc "end_lineno") (s_2.2.fields o_loc "lineno"))] s_2.2; let s_4 := defaultCEnv "write_location_varint" [(CVal.ptr o_a), (evalBinOp .add (s_3.2.fields o_loc "col_offset") (CVal.int 1))] s_3.2; let s_5 := defaultCEnv "write_location_varint" [(CVal.ptr o_a), (evalBinOp .add (s_4.2.fields o_loc "end_col_offset") (CVal.int 1))] s_4.2; ((callCFuncHeap c_Python_assemble_c_write_location_info_long_form_L258_fn [(CVal.ptr o_a), (CVal.ptr o_loc), a_length] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_assemble_c_write_location_info_long_form_L258_fn [(CVal.ptr o_a), (CVal.ptr o_loc), a_length] h).exc = (s_5.2).exc))

theorem c_Python_assemble_c_write_location_info_long_form_L258_thm : c_Python_assemble_c_write_location_info_long_form_L258_spec := by unfold c_Python_assemble_c_write_location_info_long_form_L258_spec c_Python_assemble_c_write_location_info_long_form_L258_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:324-334` (`assemble_emit_location`). -/
def c_Python_assemble_c_assemble_emit_location_L324_fn (fuel : Nat) : CFunc :=
  { name := "assemble_emit_location"
    pyFile := "Python/assemble.c"
    lineStart := 324
    lineEnd := 334
    params := ["a", "loc", "isize"]
    body := (.seq (.ifElse (.binop .eq (.var "isize") (.int 0)) (.ret (.int 0)) .nop) (.seq (.whileLoop fuel (.binop .gt (.var "isize") (.int 8)) (.seq (.ifElse (.binop .lt (.call "write_location_info_entry" [(.var "a"), (.var "loc"), (.int 8)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "isize" (.binop .sub (.var "isize") (.int 8))))) (.ret (.call "write_location_info_entry" [(.var "a"), (.var "loc"), (.var "isize")])))) }

def c_Python_assemble_c_assemble_emit_location_L324_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_a : CVal) (a_loc : CVal) (a_isize : CVal),
    (((evalBinOp .eq a_isize (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_assemble_c_assemble_emit_location_L324_fn (fuel + 2)) [a_a, a_loc, a_isize] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "write_location_info_entry" [a_a, a_loc, a_isize] h; (((evalBinOp .eq a_isize (CVal.int 0))).truthy = false → ((evalBinOp .gt a_isize (CVal.int 8))).truthy = false → (callCFuncRet (c_Python_assemble_c_assemble_emit_location_L324_fn (fuel + 2)) [a_a, a_loc, a_isize] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "write_location_info_entry" [a_a, a_loc, (CVal.int 8)] h; (((evalBinOp .eq a_isize (CVal.int 0))).truthy = false → ((evalBinOp .gt a_isize (CVal.int 8))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_assemble_c_assemble_emit_location_L324_fn (fuel + 2)) [a_a, a_loc, a_isize] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "write_location_info_entry" [a_a, a_loc, (CVal.int 8)] h; let s_2 := defaultCEnv "write_location_info_entry" [a_a, a_loc, (evalBinOp .sub a_isize (CVal.int 8))] s_1.2; (((evalBinOp .eq a_isize (CVal.int 0))).truthy = false → ((evalBinOp .gt a_isize (CVal.int 8))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub a_isize (CVal.int 8)) (CVal.int 8))).truthy = false → (callCFuncRet (c_Python_assemble_c_assemble_emit_location_L324_fn (fuel + 2)) [a_a, a_loc, a_isize] h = s_2.1)))

theorem c_Python_assemble_c_assemble_emit_location_L324_thm : c_Python_assemble_c_assemble_emit_location_L324_spec := by unfold c_Python_assemble_c_assemble_emit_location_L324_spec c_Python_assemble_c_assemble_emit_location_L324_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:413-430` (`assemble_emit_instr`). -/
def c_Python_assemble_c_assemble_emit_instr_L413_fn : CFunc :=
  { name := "assemble_emit_instr"
    pyFile := "Python/assemble.c"
    lineStart := 413
    lineEnd := 430
    params := ["a", "instr"]
    body := (.seq (.callAssign "len" "__cwp_PyBytes_GET_SIZE" [(.field (.var "a") "a_bytecode")]) (.seq (.callAssign "size" "instr_size" [(.var "instr")]) (.seq (.ifElse (.binop .ge (.binop .add (.field (.var "a") "a_offset") (.var "size")) (.binop .div (.var "len") (.opaque "sizeof__Py_CODEUNIT" []))) (.seq (.ifElse (.binop .gt (.var "len") (.binop .div (.int 9223372036854775807) (.int 2))) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .lt (.call "_PyBytes_Resize" [(.unop .addr (.field (.var "a") "a_bytecode")), (.binop .mul (.var "len") (.int 2))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.seq (.assignLocal "code" (.binop .add (.call "__cwp_PyBytes_AS_STRING" [(.field (.var "a") "a_bytecode")]) (.field (.var "a") "a_offset"))) (.seq (.assignField (.var "a") "a_offset" (.binop .add (.field (.var "a") "a_offset") (.var "size"))) (.seq (.exprStmt (.call "write_instr" [(.var "code"), (.var "instr"), (.var "size")])) (.ret (.int 0)))))))) }

def c_Python_assemble_c_assemble_emit_instr_L413_spec : Prop :=
  ∀ (h : CHeap) (o_a : Nat) (a_instr : CVal),
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_bytecode")] h; let s_2 := defaultCEnv "instr_size" [a_instr] s_1.2; (((evalBinOp .ge (evalBinOp .add (s_2.2.fields o_a "a_offset") s_2.1) (evalBinOp .div s_1.1 (CVal.opaque "sizeof__Py_CODEUNIT" [])))).truthy = true → ((evalBinOp .gt s_1.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 2)))).truthy = true → ((callCFuncHeap c_Python_assemble_c_assemble_emit_instr_L413_fn [(CVal.ptr o_a), a_instr] h).exc.isSome = true ∧ callCFuncRet c_Python_assemble_c_assemble_emit_instr_L413_fn [(CVal.ptr o_a), a_instr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_bytecode")] h; let s_2 := defaultCEnv "instr_size" [a_instr] s_1.2; let s_3 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr (s_2.2.fields o_a "a_bytecode")), (evalBinOp .mul s_1.1 (CVal.int 2))] s_2.2; (((evalBinOp .ge (evalBinOp .add (s_2.2.fields o_a "a_offset") s_2.1) (evalBinOp .div s_1.1 (CVal.opaque "sizeof__Py_CODEUNIT" [])))).truthy = true → ((evalBinOp .gt s_1.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 2)))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c_assemble_emit_instr_L413_fn [(CVal.ptr o_a), a_instr] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_bytecode")] h; let s_2 := defaultCEnv "instr_size" [a_instr] s_1.2; let s_3 := defaultCEnv "_PyBytes_Resize" [(evalUnOp .addr (s_2.2.fields o_a "a_bytecode")), (evalBinOp .mul s_1.1 (CVal.int 2))] s_2.2; (((evalBinOp .ge (evalBinOp .add (s_2.2.fields o_a "a_offset") s_2.1) (evalBinOp .div s_1.1 (CVal.opaque "sizeof__Py_CODEUNIT" [])))).truthy = true → ((evalBinOp .gt s_1.1 (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 2)))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_assemble_c_assemble_emit_instr_L413_fn [(CVal.ptr o_a), a_instr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_GET_SIZE" [(h.fields o_a "a_bytecode")] h; let s_2 := defaultCEnv "instr_size" [a_instr] s_1.2; (((evalBinOp .ge (evalBinOp .add (s_2.2.fields o_a "a_offset") s_2.1) (evalBinOp .div s_1.1 (CVal.opaque "sizeof__Py_CODEUNIT" [])))).truthy = false → (callCFuncRet c_Python_assemble_c_assemble_emit_instr_L413_fn [(CVal.ptr o_a), a_instr] h = (CVal.int 0))))

theorem c_Python_assemble_c_assemble_emit_instr_L413_thm : c_Python_assemble_c_assemble_emit_instr_L413_spec := by unfold c_Python_assemble_c_assemble_emit_instr_L413_spec c_Python_assemble_c_assemble_emit_instr_L413_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:459-478` (`dict_keys_inorder`). -/
def c_Python_assemble_c_dict_keys_inorder_L459_fn (fuel : Nat) : CFunc :=
  { name := "dict_keys_inorder"
    pyFile := "Python/assemble.c"
    lineStart := 459
    lineEnd := 478
    params := ["dict", "offset"]
    body := (.seq (.seq (.assignLocal "pos" (.int 0)) (.callAssign "size" "__cwp_PyDict_GET_SIZE" [(.var "dict")])) (.seq (.callAssign "tuple" "PyTuple_New" [(.var "size")]) (.seq (.ifElse (.binop .eq (.var "tuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "dict"), (.unop .addr (.var "pos")), (.unop .addr (.var "k")), (.unop .addr (.var "v"))]) (.seq (.callAssign "i" "PyLong_AsSsize_t" [(.var "v")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "i") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tuple")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.binop .sub (.var "i") (.var "offset")) (.var "size"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.binop .sub (.var "i") (.var "offset")) (.int 0))])) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "tuple"), (.binop .sub (.var "i") (.var "offset")), (.call "__cwp_Py_NewRef" [(.var "k")])]))))))) (.ret (.var "tuple")))))) }

def c_Python_assemble_c_dict_keys_inorder_L459_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_dict : CVal) (a_offset : CVal),
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_assemble_c_dict_keys_inorder_L459_fn (fuel + 2)) [a_dict, a_offset] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [a_dict, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → (callCFuncRet (c_Python_assemble_c_dict_keys_inorder_L459_fn (fuel + 2)) [a_dict, a_offset] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [a_dict, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyLong_AsSsize_t" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = true → (callCFuncRet (c_Python_assemble_c_dict_keys_inorder_L459_fn (fuel + 2)) [a_dict, a_offset] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [a_dict, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyLong_AsSsize_t" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; let s_6 := defaultCEnv "__cwp_Py_NewRef" [CVal.null] s_5.2; let s_7 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_2.1, (evalBinOp .sub s_4.1 a_offset), s_6.1] s_6.2; let s_8 := defaultCEnv "PyDict_Next" [a_dict, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_7.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = false → (s_8.1).truthy = false → (callCFuncRet (c_Python_assemble_c_dict_keys_inorder_L459_fn (fuel + 2)) [a_dict, a_offset] h = s_2.1)))

theorem c_Python_assemble_c_dict_keys_inorder_L459_thm : c_Python_assemble_c_dict_keys_inorder_L459_spec := by unfold c_Python_assemble_c_dict_keys_inorder_L459_spec c_Python_assemble_c_dict_keys_inorder_L459_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:750-777` (`resolve_unconditional_jumps`). -/
def c_Python_assemble_c_resolve_unconditional_jumps_L750_fn (fuel : Nat) : CFunc :=
  { name := "resolve_unconditional_jumps"
    pyFile := "Python/assemble.c"
    lineStart := 750
    lineEnd := 777
    params := ["instrs"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "instrs") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.var "i")))) (.seq (.assignLocal "is_forward" (.binop .gt (.field (.var "instr") "i_oparg") (.var "i"))) (.switch (.field (.var "instr") "i_opcode") [(257, (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_pseudo_target" [(.int 257), (.int 76)])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_pseudo_target" [(.int 257), (.int 74)])])) (.assignField (.var "instr") "i_opcode" (.ite (.var "is_forward") (.int 76) (.int 74)))))), (260, (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_pseudo_target" [(.int 260), (.int 76)])])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_pseudo_target" [(.int 260), (.int 75)])])) (.assignField (.var "instr") "i_opcode" (.ite (.var "is_forward") (.int 76) (.int 75))))))] (.ifElse (.binop .and (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 261)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 266))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 256))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 257))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 260))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 258))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 259))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 264))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 263))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 265))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 262))) (.int 0))) (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_assemble_c_resolve_unconditional_jumps_L750_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_instrs : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_instrs "s_used"))).truthy = false → (callCFuncRet (c_Python_assemble_c_resolve_unconditional_jumps_L750_fn (fuel + 2)) [(CVal.ptr o_instrs)] h = (CVal.int 0)))

theorem c_Python_assemble_c_resolve_unconditional_jumps_L750_thm : c_Python_assemble_c_resolve_unconditional_jumps_L750_spec := by unfold c_Python_assemble_c_resolve_unconditional_jumps_L750_spec c_Python_assemble_c_resolve_unconditional_jumps_L750_fn; c_wp_loop

/-- Mirror of `Python/assemble.c:780-803` (`_PyAssemble_MakeCodeObject`). -/
def c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_fn : CFunc :=
  { name := "_PyAssemble_MakeCodeObject"
    pyFile := "Python/assemble.c"
    lineStart := 780
    lineEnd := 803
    params := ["umd", "const_cache", "consts", "maxdepth", "instrs", "nlocalsplus", "code_flags", "filename"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyInstructionSequence_ApplyLabelMap" [(.var "instrs")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_unconditional_jumps" [(.var "instrs")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_jump_offsets" [(.var "instrs")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "co" (.int 0)) (.seq (.callAssign "res" "assemble_emit" [(.unop .addr (.var "a")), (.var "instrs"), (.field (.var "umd") "u_firstlineno"), (.var "const_cache")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.callAssign "co" "makecode" [(.var "umd"), (.unop .addr (.var "a")), (.var "const_cache"), (.var "consts"), (.var "maxdepth"), (.var "nlocalsplus"), (.var "code_flags")]) .nop) (.seq (.exprStmt (.call "assemble_free" [(.unop .addr (.var "a"))])) (.ret (.var "co"))))))))) }

def c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_spec : Prop :=
  ∀ (h : CHeap) (o_umd : Nat) (a_const_cache : CVal) (a_consts : CVal) (a_maxdepth : CVal) (a_instrs : CVal) (a_nlocalsplus : CVal) (a_code_flags : CVal) (a_filename : CVal),
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [a_instrs] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_fn [(CVal.ptr o_umd), a_const_cache, a_consts, a_maxdepth, a_instrs, a_nlocalsplus, a_code_flags, a_filename] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [a_instrs] h; let s_2 := defaultCEnv "resolve_unconditional_jumps" [a_instrs] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_fn [(CVal.ptr o_umd), a_const_cache, a_consts, a_maxdepth, a_instrs, a_nlocalsplus, a_code_flags, a_filename] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [a_instrs] h; let s_2 := defaultCEnv "resolve_unconditional_jumps" [a_instrs] s_1.2; let s_3 := defaultCEnv "resolve_jump_offsets" [a_instrs] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_fn [(CVal.ptr o_umd), a_const_cache, a_consts, a_maxdepth, a_instrs, a_nlocalsplus, a_code_flags, a_filename] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [a_instrs] h; let s_2 := defaultCEnv "resolve_unconditional_jumps" [a_instrs] s_1.2; let s_3 := defaultCEnv "resolve_jump_offsets" [a_instrs] s_2.2; let s_4 := defaultCEnv "assemble_emit" [(evalUnOp .addr CVal.null), a_instrs, (s_3.2.fields o_umd "u_firstlineno"), a_const_cache] s_3.2; let s_5 := defaultCEnv "makecode" [(CVal.ptr o_umd), (evalUnOp .addr CVal.null), a_const_cache, a_consts, a_maxdepth, a_nlocalsplus, a_code_flags] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_fn [(CVal.ptr o_umd), a_const_cache, a_consts, a_maxdepth, a_instrs, a_nlocalsplus, a_code_flags, a_filename] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyInstructionSequence_ApplyLabelMap" [a_instrs] h; let s_2 := defaultCEnv "resolve_unconditional_jumps" [a_instrs] s_1.2; let s_3 := defaultCEnv "resolve_jump_offsets" [a_instrs] s_2.2; let s_4 := defaultCEnv "assemble_emit" [(evalUnOp .addr CVal.null), a_instrs, (s_3.2.fields o_umd "u_firstlineno"), a_const_cache] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_fn [(CVal.ptr o_umd), a_const_cache, a_consts, a_maxdepth, a_instrs, a_nlocalsplus, a_code_flags, a_filename] h = (CVal.int 0))))

theorem c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_thm : c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_spec := by unfold c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_spec c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/binary_io_reader.c:132-149` (`reader_parse_footer`). -/
def c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_fn : CFunc :=
  { name := "reader_parse_footer"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    lineStart := 132
    lineEnd := 149
    params := ["reader", "data", "file_size"]
    body := (.seq (.ifElse (.binop .lt (.var "file_size") (.binop .add (.binop .add (.binop .add (.binop .add (.int 0) (.opaque "sizeof_uint32_t" [])) (.opaque "sizeof_uint32_t" [])) (.opaque "sizeof_uint64_t" [])) (.binop .mul (.int 2) (.opaque "sizeof_uint64_t" [])))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "File too small for footer")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "footer" (.binop .sub (.binop .add (.var "data") (.var "file_size")) (.binop .add (.binop .add (.binop .add (.binop .add (.int 0) (.opaque "sizeof_uint32_t" [])) (.opaque "sizeof_uint32_t" [])) (.opaque "sizeof_uint64_t" [])) (.binop .mul (.int 2) (.opaque "sizeof_uint64_t" []))))) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "strings_count")), (.unop .addr (.index (.var "footer") (.int 0))), (.opaque "sizeof_uint32_t" [])])) (.seq (.exprStmt (.call "memcpy" [(.unop .addr (.var "frames_count")), (.unop .addr (.index (.var "footer") (.binop .add (.int 0) (.opaque "sizeof_uint32_t" [])))), (.opaque "sizeof_uint32_t" [])])) (.seq (.assignField (.var "reader") "strings_count" (.ite (.field (.var "reader") "needs_swap") (.call "_Py_bswap32" [(.var "strings_count")]) (.var "strings_count"))) (.seq (.assignField (.var "reader") "frames_count" (.ite (.field (.var "reader") "needs_swap") (.call "_Py_bswap32" [(.var "frames_count")]) (.var "frames_count"))) (.ret (.int 0)))))))) }

def c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_spec : Prop :=
  ∀ (h : CHeap) (o_reader : Nat) (a_data : CVal) (a_file_size : CVal),
    (((evalBinOp .lt a_file_size (evalBinOp .add (evalBinOp .add (evalBinOp .add (evalBinOp .add (CVal.int 0) (CVal.opaque "sizeof_uint32_t" [])) (CVal.opaque "sizeof_uint32_t" [])) (CVal.opaque "sizeof_uint64_t" [])) (evalBinOp .mul (CVal.int 2) (CVal.opaque "sizeof_uint64_t" []))))).truthy = true → ((callCFuncHeap c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_fn [(CVal.ptr o_reader), a_data, a_file_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_fn [(CVal.ptr o_reader), a_data, a_file_size] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt a_file_size (evalBinOp .add (evalBinOp .add (evalBinOp .add (evalBinOp .add (CVal.int 0) (CVal.opaque "sizeof_uint32_t" [])) (CVal.opaque "sizeof_uint32_t" [])) (CVal.opaque "sizeof_uint64_t" [])) (evalBinOp .mul (CVal.int 2) (CVal.opaque "sizeof_uint64_t" []))))).truthy = false → (callCFuncRet c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_fn [(CVal.ptr o_reader), a_data, a_file_size] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_thm : c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_spec := by unfold c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_spec c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_fn; c_wp_loop

/-- Mirror of `Modules/cmathmodule.c:185-209` (`cmath_acos_impl`). -/
def c_Modules_cmathmodule_c_cmath_acos_impl_L185_fn : CFunc :=
  { name := "cmath_acos_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 185
    lineEnd := 209
    params := ["module", "z"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "__builtin_isfinite" [(.field (.var "z") "real")])) (.unop .not (.call "__builtin_isfinite" [(.field (.var "z") "imag")]))) (.seq (.exprStmt (.int 0)) (.ret (.index (.index (.var "acos_special_values") (.call "special_type" [(.field (.var "z") "real")])) (.call "special_type" [(.field (.var "z") "imag")])))) .nop) (.seq (.ifElse (.binop .or (.binop .gt (.call "fabs" [(.field (.var "z") "real")]) (.binop .div (.opaque "float_1.7976931348623157E+308" []) (.opaque "float_4" []))) (.binop .gt (.call "fabs" [(.field (.var "z") "imag")]) (.binop .div (.opaque "float_1.7976931348623157E+308" []) (.opaque "float_4" [])))) (.seq (.assignField (.var "r") "real" (.call "atan2" [(.call "fabs" [(.field (.var "z") "imag")]), (.field (.var "z") "real")])) (.assignField (.var "r") "imag" (.unop .neg (.call "copysign" [(.binop .add (.call "log" [(.call "hypot" [(.binop .div (.field (.var "z") "real") (.opaque "float_2" [])), (.binop .div (.field (.var "z") "imag") (.opaque "float_2" []))])]) (.binop .mul (.opaque "float_0.69314718055994529" []) (.opaque "float_2" []))), (.field (.var "z") "imag")])))) (.seq (.assignField (.var "s1") "real" (.binop .sub (.opaque "float_1" []) (.field (.var "z") "real"))) (.seq (.assignField (.var "s1") "imag" (.unop .neg (.field (.var "z") "imag"))) (.seq (.callAssign "s1" "cmath_sqrt_impl" [(.var "module"), (.var "s1")]) (.seq (.assignField (.var "s2") "real" (.binop .add (.opaque "float_1" []) (.field (.var "z") "real"))) (.seq (.assignField (.var "s2") "imag" (.field (.var "z") "imag")) (.seq (.callAssign "s2" "cmath_sqrt_impl" [(.var "module"), (.var "s2")]) (.seq (.assignField (.var "r") "real" (.binop .mul (.opaque "float_2" []) (.call "atan2" [(.field (.var "s1") "real"), (.field (.var "s2") "real")]))) (.assignField (.var "r") "imag" (.call "asinh" [(.binop .sub (.binop .mul (.field (.var "s2") "real") (.field (.var "s1") "imag")) (.binop .mul (.field (.var "s2") "imag") (.field (.var "s1") "real")))])))))))))) (.seq (.exprStmt (.int 0)) (.ret (.var "r"))))) }

def c_Modules_cmathmodule_c_cmath_acos_impl_L185_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_z : Nat),
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "special_type" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "special_type" [(s_2.2.fields o_z "imag")] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules_cmathmodule_c_cmath_acos_impl_L185_fn [a_module, (CVal.ptr o_z)] h = (indexVal s_4.2 (indexVal s_3.2 CVal.null s_3.1) s_4.1)))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "fabs" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "fabs" [(s_3.2.fields o_z "imag")] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .or (evalBinOp .gt s_3.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))) (evalBinOp .gt s_4.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))))).truthy = true → (callCFuncRet c_Modules_cmathmodule_c_cmath_acos_impl_L185_fn [a_module, (CVal.ptr o_z)] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "fabs" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "fabs" [(s_3.2.fields o_z "imag")] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .or (evalBinOp .gt s_3.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))) (evalBinOp .gt s_4.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))))).truthy = false → (callCFuncRet c_Modules_cmathmodule_c_cmath_acos_impl_L185_fn [a_module, (CVal.ptr o_z)] h = CVal.null)))

theorem c_Modules_cmathmodule_c_cmath_acos_impl_L185_thm : c_Modules_cmathmodule_c_cmath_acos_impl_L185_spec := by unfold c_Modules_cmathmodule_c_cmath_acos_impl_L185_spec c_Modules_cmathmodule_c_cmath_acos_impl_L185_fn; c_wp_loop

/-- Mirror of `Modules/cmathmodule.c:229-252` (`cmath_acosh_impl`). -/
def c_Modules_cmathmodule_c_cmath_acosh_impl_L229_fn : CFunc :=
  { name := "cmath_acosh_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 229
    lineEnd := 252
    params := ["module", "z"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "__builtin_isfinite" [(.field (.var "z") "real")])) (.unop .not (.call "__builtin_isfinite" [(.field (.var "z") "imag")]))) (.seq (.exprStmt (.int 0)) (.ret (.index (.index (.var "acosh_special_values") (.call "special_type" [(.field (.var "z") "real")])) (.call "special_type" [(.field (.var "z") "imag")])))) .nop) (.seq (.ifElse (.binop .or (.binop .gt (.call "fabs" [(.field (.var "z") "real")]) (.binop .div (.opaque "float_1.7976931348623157E+308" []) (.opaque "float_4" []))) (.binop .gt (.call "fabs" [(.field (.var "z") "imag")]) (.binop .div (.opaque "float_1.7976931348623157E+308" []) (.opaque "float_4" [])))) (.seq (.assignField (.var "r") "real" (.binop .add (.call "log" [(.call "hypot" [(.binop .div (.field (.var "z") "real") (.opaque "float_2" [])), (.binop .div (.field (.var "z") "imag") (.opaque "float_2" []))])]) (.binop .mul (.opaque "float_0.69314718055994529" []) (.opaque "float_2" [])))) (.assignField (.var "r") "imag" (.call "atan2" [(.field (.var "z") "imag"), (.field (.var "z") "real")]))) (.seq (.assignField (.var "s1") "real" (.binop .sub (.field (.var "z") "real") (.opaque "float_1" []))) (.seq (.assignField (.var "s1") "imag" (.field (.var "z") "imag")) (.seq (.callAssign "s1" "cmath_sqrt_impl" [(.var "module"), (.var "s1")]) (.seq (.assignField (.var "s2") "real" (.binop .add (.field (.var "z") "real") (.opaque "float_1" []))) (.seq (.assignField (.var "s2") "imag" (.field (.var "z") "imag")) (.seq (.callAssign "s2" "cmath_sqrt_impl" [(.var "module"), (.var "s2")]) (.seq (.assignField (.var "r") "real" (.call "asinh" [(.binop .add (.binop .mul (.field (.var "s1") "real") (.field (.var "s2") "real")) (.binop .mul (.field (.var "s1") "imag") (.field (.var "s2") "imag")))])) (.assignField (.var "r") "imag" (.binop .mul (.opaque "float_2" []) (.call "atan2" [(.field (.var "s1") "imag"), (.field (.var "s2") "real")]))))))))))) (.seq (.exprStmt (.int 0)) (.ret (.var "r"))))) }

def c_Modules_cmathmodule_c_cmath_acosh_impl_L229_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_z : Nat),
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "special_type" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "special_type" [(s_2.2.fields o_z "imag")] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules_cmathmodule_c_cmath_acosh_impl_L229_fn [a_module, (CVal.ptr o_z)] h = (indexVal s_4.2 (indexVal s_3.2 CVal.null s_3.1) s_4.1)))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "fabs" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "fabs" [(s_3.2.fields o_z "imag")] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .or (evalBinOp .gt s_3.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))) (evalBinOp .gt s_4.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))))).truthy = true → (callCFuncRet c_Modules_cmathmodule_c_cmath_acosh_impl_L229_fn [a_module, (CVal.ptr o_z)] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "fabs" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "fabs" [(s_3.2.fields o_z "imag")] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .or (evalBinOp .gt s_3.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))) (evalBinOp .gt s_4.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))))).truthy = false → (callCFuncRet c_Modules_cmathmodule_c_cmath_acosh_impl_L229_fn [a_module, (CVal.ptr o_z)] h = CVal.null)))

theorem c_Modules_cmathmodule_c_cmath_acosh_impl_L229_thm : c_Modules_cmathmodule_c_cmath_acosh_impl_L229_spec := by unfold c_Modules_cmathmodule_c_cmath_acosh_impl_L229_spec c_Modules_cmathmodule_c_cmath_acosh_impl_L229_fn; c_wp_loop

/-- Mirror of `Modules/cmathmodule.c:261-272` (`cmath_asin_impl`). -/
def c_Modules_cmathmodule_c_cmath_asin_impl_L261_fn : CFunc :=
  { name := "cmath_asin_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 261
    lineEnd := 272
    params := ["module", "z"]
    body := (.seq (.assignField (.var "s") "real" (.unop .neg (.field (.var "z") "imag"))) (.seq (.assignField (.var "s") "imag" (.field (.var "z") "real")) (.seq (.callAssign "s" "cmath_asinh_impl" [(.var "module"), (.var "s")]) (.seq (.assignField (.var "r") "real" (.field (.var "s") "imag")) (.seq (.assignField (.var "r") "imag" (.unop .neg (.field (.var "s") "real"))) (.ret (.var "r"))))))) }

def c_Modules_cmathmodule_c_cmath_asin_impl_L261_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_z : Nat),
    (callCFuncRet c_Modules_cmathmodule_c_cmath_asin_impl_L261_fn [a_module, (CVal.ptr o_z)] h = CVal.null)

theorem c_Modules_cmathmodule_c_cmath_asin_impl_L261_thm : c_Modules_cmathmodule_c_cmath_asin_impl_L261_spec := by unfold c_Modules_cmathmodule_c_cmath_asin_impl_L261_spec c_Modules_cmathmodule_c_cmath_asin_impl_L261_fn; c_wp_loop

/-- Mirror of `Modules/cmathmodule.c:292-320` (`cmath_asinh_impl`). -/
def c_Modules_cmathmodule_c_cmath_asinh_impl_L292_fn : CFunc :=
  { name := "cmath_asinh_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 292
    lineEnd := 320
    params := ["module", "z"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "__builtin_isfinite" [(.field (.var "z") "real")])) (.unop .not (.call "__builtin_isfinite" [(.field (.var "z") "imag")]))) (.seq (.exprStmt (.int 0)) (.ret (.index (.index (.var "asinh_special_values") (.call "special_type" [(.field (.var "z") "real")])) (.call "special_type" [(.field (.var "z") "imag")])))) .nop) (.seq (.ifElse (.binop .or (.binop .gt (.call "fabs" [(.field (.var "z") "real")]) (.binop .div (.opaque "float_1.7976931348623157E+308" []) (.opaque "float_4" []))) (.binop .gt (.call "fabs" [(.field (.var "z") "imag")]) (.binop .div (.opaque "float_1.7976931348623157E+308" []) (.opaque "float_4" [])))) (.seq (.ifElse (.binop .ge (.field (.var "z") "imag") (.opaque "float_0" [])) (.assignField (.var "r") "real" (.call "copysign" [(.binop .add (.call "log" [(.call "hypot" [(.binop .div (.field (.var "z") "real") (.opaque "float_2" [])), (.binop .div (.field (.var "z") "imag") (.opaque "float_2" []))])]) (.binop .mul (.opaque "float_0.69314718055994529" []) (.opaque "float_2" []))), (.field (.var "z") "real")])) (.assignField (.var "r") "real" (.unop .neg (.call "copysign" [(.binop .add (.call "log" [(.call "hypot" [(.binop .div (.field (.var "z") "real") (.opaque "float_2" [])), (.binop .div (.field (.var "z") "imag") (.opaque "float_2" []))])]) (.binop .mul (.opaque "float_0.69314718055994529" []) (.opaque "float_2" []))), (.unop .neg (.field (.var "z") "real"))])))) (.assignField (.var "r") "imag" (.call "atan2" [(.field (.var "z") "imag"), (.call "fabs" [(.field (.var "z") "real")])]))) (.seq (.assignField (.var "s1") "real" (.binop .add (.opaque "float_1" []) (.field (.var "z") "imag"))) (.seq (.assignField (.var "s1") "imag" (.unop .neg (.field (.var "z") "real"))) (.seq (.callAssign "s1" "cmath_sqrt_impl" [(.var "module"), (.var "s1")]) (.seq (.assignField (.var "s2") "real" (.binop .sub (.opaque "float_1" []) (.field (.var "z") "imag"))) (.seq (.assignField (.var "s2") "imag" (.field (.var "z") "real")) (.seq (.callAssign "s2" "cmath_sqrt_impl" [(.var "module"), (.var "s2")]) (.seq (.assignField (.var "r") "real" (.call "asinh" [(.binop .sub (.binop .mul (.field (.var "s1") "real") (.field (.var "s2") "imag")) (.binop .mul (.field (.var "s2") "real") (.field (.var "s1") "imag")))])) (.assignField (.var "r") "imag" (.call "atan2" [(.field (.var "z") "imag"), (.binop .sub (.binop .mul (.field (.var "s1") "real") (.field (.var "s2") "real")) (.binop .mul (.field (.var "s1") "imag") (.field (.var "s2") "imag")))])))))))))) (.seq (.exprStmt (.int 0)) (.ret (.var "r"))))) }

def c_Modules_cmathmodule_c_cmath_asinh_impl_L292_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_z : Nat),
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "special_type" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "special_type" [(s_2.2.fields o_z "imag")] s_2.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules_cmathmodule_c_cmath_asinh_impl_L292_fn [a_module, (CVal.ptr o_z)] h = (indexVal s_4.2 (indexVal s_3.2 CVal.null s_3.1) s_4.1)))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "fabs" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "fabs" [(s_3.2.fields o_z "imag")] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .or (evalBinOp .gt s_3.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))) (evalBinOp .gt s_4.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))))).truthy = true → ((evalBinOp .ge (s_4.2.fields o_z "imag") (CVal.opaque "float_0" []))).truthy = true → (callCFuncRet c_Modules_cmathmodule_c_cmath_asinh_impl_L292_fn [a_module, (CVal.ptr o_z)] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "fabs" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "fabs" [(s_3.2.fields o_z "imag")] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .or (evalBinOp .gt s_3.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))) (evalBinOp .gt s_4.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))))).truthy = true → ((evalBinOp .ge (s_4.2.fields o_z "imag") (CVal.opaque "float_0" []))).truthy = false → (callCFuncRet c_Modules_cmathmodule_c_cmath_asinh_impl_L292_fn [a_module, (CVal.ptr o_z)] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "__builtin_isfinite" [(h.fields o_z "real")] h; let s_2 := defaultCEnv "__builtin_isfinite" [(s_1.2.fields o_z "imag")] s_1.2; let s_3 := defaultCEnv "fabs" [(s_2.2.fields o_z "real")] s_2.2; let s_4 := defaultCEnv "fabs" [(s_3.2.fields o_z "imag")] s_3.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .or (evalBinOp .gt s_3.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))) (evalBinOp .gt s_4.1 (evalBinOp .div (CVal.opaque "float_1.7976931348623157E+308" []) (CVal.opaque "float_4" []))))).truthy = false → (callCFuncRet c_Modules_cmathmodule_c_cmath_asinh_impl_L292_fn [a_module, (CVal.ptr o_z)] h = CVal.null)))

theorem c_Modules_cmathmodule_c_cmath_asinh_impl_L292_thm : c_Modules_cmathmodule_c_cmath_asinh_impl_L292_spec := by unfold c_Modules_cmathmodule_c_cmath_asinh_impl_L292_spec c_Modules_cmathmodule_c_cmath_asinh_impl_L292_fn; c_wp_loop

/-- Mirror of `Modules/cmathmodule.c:330-341` (`cmath_atan_impl`). -/
def c_Modules_cmathmodule_c_cmath_atan_impl_L330_fn : CFunc :=
  { name := "cmath_atan_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 330
    lineEnd := 341
    params := ["module", "z"]
    body := (.seq (.assignField (.var "s") "real" (.unop .neg (.field (.var "z") "imag"))) (.seq (.assignField (.var "s") "imag" (.field (.var "z") "real")) (.seq (.callAssign "s" "cmath_atanh_impl" [(.var "module"), (.var "s")]) (.seq (.assignField (.var "r") "real" (.field (.var "s") "imag")) (.seq (.assignField (.var "r") "imag" (.unop .neg (.field (.var "s") "real"))) (.ret (.var "r"))))))) }

def c_Modules_cmathmodule_c_cmath_atan_impl_L330_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_z : Nat),
    (callCFuncRet c_Modules_cmathmodule_c_cmath_atan_impl_L330_fn [a_module, (CVal.ptr o_z)] h = CVal.null)

theorem c_Modules_cmathmodule_c_cmath_atan_impl_L330_thm : c_Modules_cmathmodule_c_cmath_atan_impl_L330_spec := by unfold c_Modules_cmathmodule_c_cmath_atan_impl_L330_spec c_Modules_cmathmodule_c_cmath_atan_impl_L330_fn; c_wp_loop

/-- Mirror of `Modules/cmathmodule.c:671-682` (`cmath_sin_impl`). -/
def c_Modules_cmathmodule_c_cmath_sin_impl_L671_fn : CFunc :=
  { name := "cmath_sin_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 671
    lineEnd := 682
    params := ["module", "z"]
    body := (.seq (.assignField (.var "s") "real" (.unop .neg (.field (.var "z") "imag"))) (.seq (.assignField (.var "s") "imag" (.field (.var "z") "real")) (.seq (.callAssign "s" "cmath_sinh_impl" [(.var "module"), (.var "s")]) (.seq (.assignField (.var "r") "real" (.field (.var "s") "imag")) (.seq (.assignField (.var "r") "imag" (.unop .neg (.field (.var "s") "real"))) (.ret (.var "r"))))))) }

def c_Modules_cmathmodule_c_cmath_sin_impl_L671_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_z : Nat),
    (callCFuncRet c_Modules_cmathmodule_c_cmath_sin_impl_L671_fn [a_module, (CVal.ptr o_z)] h = CVal.null)

theorem c_Modules_cmathmodule_c_cmath_sin_impl_L671_thm : c_Modules_cmathmodule_c_cmath_sin_impl_L671_spec := by unfold c_Modules_cmathmodule_c_cmath_sin_impl_L671_spec c_Modules_cmathmodule_c_cmath_sin_impl_L671_fn; c_wp_loop

/-- Mirror of `Modules/cmathmodule.c:845-856` (`cmath_tan_impl`). -/
def c_Modules_cmathmodule_c_cmath_tan_impl_L845_fn : CFunc :=
  { name := "cmath_tan_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 845
    lineEnd := 856
    params := ["module", "z"]
    body := (.seq (.assignField (.var "s") "real" (.unop .neg (.field (.var "z") "imag"))) (.seq (.assignField (.var "s") "imag" (.field (.var "z") "real")) (.seq (.callAssign "s" "cmath_tanh_impl" [(.var "module"), (.var "s")]) (.seq (.assignField (.var "r") "real" (.field (.var "s") "imag")) (.seq (.assignField (.var "r") "imag" (.unop .neg (.field (.var "s") "real"))) (.ret (.var "r"))))))) }

def c_Modules_cmathmodule_c_cmath_tan_impl_L845_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_z : Nat),
    (callCFuncRet c_Modules_cmathmodule_c_cmath_tan_impl_L845_fn [a_module, (CVal.ptr o_z)] h = CVal.null)

theorem c_Modules_cmathmodule_c_cmath_tan_impl_L845_thm : c_Modules_cmathmodule_c_cmath_tan_impl_L845_spec := by unfold c_Modules_cmathmodule_c_cmath_tan_impl_L845_spec c_Modules_cmathmodule_c_cmath_tan_impl_L845_fn; c_wp_loop

/-- Mirror of `Modules/cmathmodule.c:956-974` (`cmath_log_impl`). -/
def c_Modules_cmathmodule_c_cmath_log_impl_L956_fn : CFunc :=
  { name := "cmath_log_impl"
    pyFile := "Modules/cmathmodule.c"
    lineStart := 956
    lineEnd := 974
    params := ["module", "x", "y_obj"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.callAssign "x" "c_log" [(.var "x")]) (.seq (.ifElse (.binop .ne (.var "y_obj") (.int 0)) (.seq (.callAssign "y" "PyComplex_AsCComplex" [(.var "y_obj")]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.seq (.callAssign "y" "c_log" [(.var "y")]) (.callAssign "x" "_Py_c_quot" [(.var "x"), (.var "y")])))) .nop) (.seq (.ifElse (.binop .ne (.unop .deref (.call "__errno_location" [])) (.int 0)) (.ret (.call "math_error" [])) .nop) (.ret (.call "PyComplex_FromCComplex" [(.var "x")])))))) }

def c_Modules_cmathmodule_c_cmath_log_impl_L956_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_x : CVal) (a_y_obj : CVal),
    (let s_1 := defaultCEnv "c_log" [a_x] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_y_obj] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .ne a_y_obj (CVal.int 0))).truthy = true → (s_3.1).truthy = true → (callCFuncRet c_Modules_cmathmodule_c_cmath_log_impl_L956_fn [a_module, a_x, a_y_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "c_log" [a_x] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_y_obj] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "c_log" [s_2.1] s_3.2; let s_5 := defaultCEnv "_Py_c_quot" [s_1.1, s_4.1] s_4.2; let s_6 := defaultCEnv "__errno_location" [] s_5.2; let s_7 := defaultCEnv "math_error" [] s_6.2; (((evalBinOp .ne a_y_obj (CVal.int 0))).truthy = true → (s_3.1).truthy = false → ((evalBinOp .ne (evalUnOp .deref s_6.1) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_cmathmodule_c_cmath_log_impl_L956_fn [a_module, a_x, a_y_obj] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "c_log" [a_x] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_y_obj] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "c_log" [s_2.1] s_3.2; let s_5 := defaultCEnv "_Py_c_quot" [s_1.1, s_4.1] s_4.2; let s_6 := defaultCEnv "__errno_location" [] s_5.2; let s_7 := defaultCEnv "PyComplex_FromCComplex" [s_5.1] s_6.2; (((evalBinOp .ne a_y_obj (CVal.int 0))).truthy = true → (s_3.1).truthy = false → ((evalBinOp .ne (evalUnOp .deref s_6.1) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_cmathmodule_c_cmath_log_impl_L956_fn [a_module, a_x, a_y_obj] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "c_log" [a_x] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; let s_3 := defaultCEnv "math_error" [] s_2.2; (((evalBinOp .ne a_y_obj (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref s_2.1) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_cmathmodule_c_cmath_log_impl_L956_fn [a_module, a_x, a_y_obj] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "c_log" [a_x] h; let s_2 := defaultCEnv "__errno_location" [] s_1.2; let s_3 := defaultCEnv "PyComplex_FromCComplex" [s_1.1] s_2.2; (((evalBinOp .ne a_y_obj (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .deref s_2.1) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_cmathmodule_c_cmath_log_impl_L956_fn [a_module, a_x, a_y_obj] h = s_3.1)))

theorem c_Modules_cmathmodule_c_cmath_log_impl_L956_thm : c_Modules_cmathmodule_c_cmath_log_impl_L956_spec := by unfold c_Modules_cmathmodule_c_cmath_log_impl_L956_spec c_Modules_cmathmodule_c_cmath_log_impl_L956_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/cursor.c:1421-1431` (`cursor_set_row_factory`). -/
def c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_fn : CFunc :=
  { name := "cursor_set_row_factory"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 1421
    lineEnd := 1431
    params := ["op", "value", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "cannot delete row_factory attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "self") "row_factory"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_NewRef" [(.var "value")])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.int 0))))) }

def c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_value : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_fn [(CVal.ptr o_op), a_value, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_fn [(CVal.ptr o_op), a_value, a__unused_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_value (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_fn [(CVal.ptr o_op), a_value, a__unused_closure] h = (CVal.int 0)))

theorem c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_thm : c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_spec := by unfold c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_spec c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:27-49` (`_PyPegen_byte_offset_to_character_offset_line`). -/
def c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_fn (fuel : Nat) : CFunc :=
  { name := "_PyPegen_byte_offset_to_character_offset_line"
    pyFile := "Parser/pegen.c"
    lineStart := 27
    lineEnd := 49
    params := ["line", "col_offset", "end_col_offset"]
    body := (.seq (.callAssign "data" "PyUnicode_AsUTF8" [(.var "line")]) (.seq (.assignLocal "len" (.int 0)) (.seq (.whileLoop fuel (.binop .lt (.var "col_offset") (.var "end_col_offset")) (.seq (.assignLocal "ch" (.index (.var "data") (.var "col_offset"))) (.seq (.ifElse (.binop .lt (.var "ch") (.int 128)) (.assignLocal "col_offset" (.binop .add (.var "col_offset") (.int 1))) (.ifElse (.binop .eq (.binop .band (.var "ch") (.int 224)) (.int 192)) (.assignLocal "col_offset" (.binop .add (.var "col_offset") (.int 2))) (.ifElse (.binop .eq (.binop .band (.var "ch") (.int 240)) (.int 224)) (.assignLocal "col_offset" (.binop .add (.var "col_offset") (.int 3))) (.ifElse (.binop .eq (.binop .band (.var "ch") (.int 248)) (.int 240)) (.assignLocal "col_offset" (.binop .add (.var "col_offset") (.int 4))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Invalid UTF-8 sequence")])) (.ret (.unop .neg (.int 1)))))))) (.assignLocal "len" (.binop .add (.var "len") (.int 1)))))) (.ret (.var "len"))))) }

def c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_line : CVal) (i_col_offset : Int) (a_end_col_offset : CVal),
    (((evalBinOp .lt (CVal.int i_col_offset) a_end_col_offset)).truthy = false → (callCFuncRet (c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_fn (fuel + 2)) [a_line, (CVal.int i_col_offset), a_end_col_offset] h = (CVal.int 0)))

theorem c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_thm : c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_spec := by unfold c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_spec c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:659-685` (`parsenumber`). -/
def c_Parser_pegen_c_parsenumber_L659_fn (fuel : Nat) : CFunc :=
  { name := "parsenumber"
    pyFile := "Parser/pegen.c"
    lineStart := 659
    lineEnd := 685
    params := ["s"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "s") (.int 0))])) (.seq (.ifElse (.binop .eq (.call "strchr" [(.var "s"), (.int 95)]) (.int 0)) (.ret (.call "parsenumber_raw" [(.var "s")])) .nop) (.seq (.callAssign "dup" "PyMem_Malloc" [(.binop .add (.call "strlen" [(.var "s")]) (.int 1))]) (.seq (.ifElse (.binop .eq (.var "dup") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignLocal "end" (.var "dup")) (.seq (.seq .nop (.whileLoop fuel (.unop .deref (.var "s")) (.seq (.ifElse (.binop .ne (.unop .deref (.var "s")) (.int 95)) (.exprStmt (.unop .deref (.var "s"))) .nop) (.assignLocal "s" (.binop .add (.var "s") (.int 1)))))) (.seq (.exprStmt (.int 0)) (.seq (.callAssign "res" "parsenumber_raw" [(.var "dup")]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "dup")])) (.ret (.var "res")))))))))))) }

def c_Parser_pegen_c_parsenumber_L659_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_s : CVal),
    (let s_1 := defaultCEnv "strchr" [a_s, (CVal.int 95)] h; let s_2 := defaultCEnv "parsenumber_raw" [a_s] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Parser_pegen_c_parsenumber_L659_fn (fuel + 2)) [a_s] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "strchr" [a_s, (CVal.int 95)] h; let s_2 := defaultCEnv "strlen" [a_s] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add s_2.1 (CVal.int 1))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Parser_pegen_c_parsenumber_L659_fn (fuel + 2)) [a_s] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "strchr" [a_s, (CVal.int 95)] h; let s_2 := defaultCEnv "strlen" [a_s] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add s_2.1 (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "parsenumber_raw" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .deref a_s)).truthy = false → (callCFuncRet (c_Parser_pegen_c_parsenumber_L659_fn (fuel + 2)) [a_s] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "strchr" [a_s, (CVal.int 95)] h; let s_2 := defaultCEnv "strlen" [a_s] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add s_2.1 (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "parsenumber_raw" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .deref a_s)).truthy = true → ((evalBinOp .ne (evalUnOp .deref a_s) (CVal.int 95))).truthy = true → ((evalUnOp .deref (evalBinOp .add a_s (CVal.int 1)))).truthy = false → (callCFuncRet (c_Parser_pegen_c_parsenumber_L659_fn (fuel + 2)) [a_s] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "strchr" [a_s, (CVal.int 95)] h; let s_2 := defaultCEnv "strlen" [a_s] s_1.2; let s_3 := defaultCEnv "PyMem_Malloc" [(evalBinOp .add s_2.1 (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "parsenumber_raw" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .deref a_s)).truthy = true → ((evalBinOp .ne (evalUnOp .deref a_s) (CVal.int 95))).truthy = false → ((evalUnOp .deref (evalBinOp .add a_s (CVal.int 1)))).truthy = false → (callCFuncRet (c_Parser_pegen_c_parsenumber_L659_fn (fuel + 2)) [a_s] h = s_4.1)))

theorem c_Parser_pegen_c_parsenumber_L659_thm : c_Parser_pegen_c_parsenumber_L659_spec := by unfold c_Parser_pegen_c_parsenumber_L659_spec c_Parser_pegen_c_parsenumber_L659_fn; c_wp_loop

/-- Mirror of `Parser/pegen.c:747-770` (`bad_single_statement`). -/
def c_Parser_pegen_c_bad_single_statement_L747_fn (fuel : Nat) : CFunc :=
  { name := "bad_single_statement"
    pyFile := "Parser/pegen.c"
    lineStart := 747
    lineEnd := 770
    params := ["p"]
    body := (.seq (.assignLocal "cur" (.field (.field (.var "p") "tok") "cur")) (.seq (.assignLocal "c" (.unop .deref (.var "cur"))) (.seq .nop (.whileLoop fuel (.bool true) (.seq (.whileLoop fuel (.binop .or (.binop .or (.binop .or (.binop .eq (.var "c") (.int 32)) (.binop .eq (.var "c") (.int 9))) (.binop .eq (.var "c") (.int 10))) (.binop .eq (.var "c") (.int 12))) (.assignLocal "c" (.unop .deref (.binop .add (.var "cur") (.int 1))))) (.seq (.ifElse (.unop .not (.var "c")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "c") (.int 35)) (.ret (.int 1)) .nop) (.whileLoop fuel (.binop .and (.var "c") (.binop .ne (.var "c") (.int 10))) (.assignLocal "c" (.unop .deref (.binop .add (.var "cur") (.int 1)))))))))))) }

def c_Parser_pegen_c_bad_single_statement_L747_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_p : Nat),
    (((CVal.bool true)).truthy = true → ((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")) (CVal.int 32)) (evalBinOp .eq (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")) (CVal.int 9))) (evalBinOp .eq (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")) (CVal.int 10))) (evalBinOp .eq (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")) (CVal.int 12)))).truthy = false → ((evalUnOp .not (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")))).truthy = true → (callCFuncRet (c_Parser_pegen_c_bad_single_statement_L747_fn (fuel + 2)) [(CVal.ptr o_p)] h = (CVal.int 0))) ∧
    (((CVal.bool true)).truthy = true → ((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")) (CVal.int 32)) (evalBinOp .eq (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")) (CVal.int 9))) (evalBinOp .eq (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")) (CVal.int 10))) (evalBinOp .eq (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")) (CVal.int 12)))).truthy = false → ((evalUnOp .not (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (fieldVal h (h.fields o_p "tok") "cur")) (CVal.int 35))).truthy = true → (callCFuncRet (c_Parser_pegen_c_bad_single_statement_L747_fn (fuel + 2)) [(CVal.ptr o_p)] h = (CVal.int 1)))

theorem c_Parser_pegen_c_bad_single_statement_L747_thm : c_Parser_pegen_c_bad_single_statement_L747_spec := by unfold c_Parser_pegen_c_bad_single_statement_L747_spec c_Parser_pegen_c_bad_single_statement_L747_fn; c_wp_loop

/-- Mirror of `Modules/_lzmamodule.c:289-310` (`parse_filter_spec_delta`). -/
def c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_fn : CFunc :=
  { name := "parse_filter_spec_delta"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 289
    lineEnd := 310
    params := ["state", "spec"]
    body := (.seq (.assignLocal "optnames" (.opaque "init_list" [(.str "id"), (.str "dist"), (.int 0)])) (.seq (.assignLocal "dist" (.int 1)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.field (.var "state") "empty_tuple"), (.var "spec"), (.str "|OO&"), (.var "optnames"), (.unop .addr (.var "id")), (.var "_PyLong_UInt32_Converter"), (.unop .addr (.var "dist"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Invalid filter specifier for delta filter")])) (.ret (.int 0))) .nop) (.seq (.callAssign "options" "PyMem_Calloc" [(.int 1), (.opaque "sizeof_" [])]) (.seq (.ifElse (.binop .eq (.var "options") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.assignField (.var "options") "type" (.int 0)) (.seq (.assignField (.var "options") "dist" (.var "dist")) (.ret (.var "options"))))))))) }

def c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_spec : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [(h.fields o_state "empty_tuple"), a_spec, (CVal.str "|OO&"), (CVal.opaque "init_list" [(CVal.str "id"), (CVal.str "dist"), (CVal.int 0)]), (evalUnOp .addr CVal.null), CVal.null, (evalUnOp .addr (CVal.int 1))] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_fn [(CVal.ptr o_state), a_spec] h).exc.isSome = true ∧ callCFuncRet c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_fn [(CVal.ptr o_state), a_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [(h.fields o_state "empty_tuple"), a_spec, (CVal.str "|OO&"), (CVal.opaque "init_list" [(CVal.str "id"), (CVal.str "dist"), (CVal.int 0)]), (evalUnOp .addr CVal.null), CVal.null, (evalUnOp .addr (CVal.int 1))] h; let s_2 := defaultCEnv "PyMem_Calloc" [(CVal.int 1), (CVal.opaque "sizeof_" [])] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_fn [(CVal.ptr o_state), a_spec] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [(h.fields o_state "empty_tuple"), a_spec, (CVal.str "|OO&"), (CVal.opaque "init_list" [(CVal.str "id"), (CVal.str "dist"), (CVal.int 0)]), (evalUnOp .addr CVal.null), CVal.null, (evalUnOp .addr (CVal.int 1))] h; let s_2 := defaultCEnv "PyMem_Calloc" [(CVal.int 1), (CVal.opaque "sizeof_" [])] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_fn [(CVal.ptr o_state), a_spec] h = s_2.1)))

theorem c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_thm : c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_spec := by unfold c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_spec c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_fn; c_wp_loop

/-- Mirror of `Modules/_lzmamodule.c:393-423` (`parse_filter_chain_spec`). -/
def c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_fn (fuel : Nat) : CFunc :=
  { name := "parse_filter_chain_spec"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 393
    lineEnd := 423
    params := ["state", "filters", "filterspecs"]
    body := (.seq (.callAssign "num_filters" "PySequence_Size" [(.var "filterspecs")]) (.seq (.ifElse (.binop .eq (.var "num_filters") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "num_filters") (.int 4)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Too many filters - liblzma supports a maximum of %d"), (.int 4)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "num_filters")) (.seq (.seq (.assignLocal "ok" (.int 1)) (.seq (.callAssign "spec" "PySequence_GetItem" [(.var "filterspecs"), (.var "i")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "spec") (.int 0)) (.unop .not (.call "lzma_filter_converter" [(.var "state"), (.var "spec"), (.unop .addr (.index (.var "filters") (.var "i")))]))) (.assignLocal "ok" (.int 0)) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "spec")])) (.ifElse (.unop .not (.var "ok")) (.seq (.assignField (.index (.var "filters") (.var "i")) "id" (.int 18446744073709551615)) (.seq (.exprStmt (.call "free_filter_chain" [(.var "filters")])) (.ret (.unop .neg (.int 1))))) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.index (.var "filters") (.var "num_filters")) "id" (.int 18446744073709551615)) (.ret (.int 0))))))) }

def c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (o_filters : Nat) (a_filterspecs : CVal),
    (let s_1 := defaultCEnv "PySequence_Size" [a_filterspecs] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_fn (fuel + 2)) [a_state, (CVal.ptr o_filters), a_filterspecs] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_filterspecs] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 4))).truthy = true → ((callCFuncHeap (c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_fn (fuel + 2)) [a_state, (CVal.ptr o_filters), a_filterspecs] h).exc.isSome = true ∧ callCFuncRet (c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_fn (fuel + 2)) [a_state, (CVal.ptr o_filters), a_filterspecs] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_filterspecs] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 4))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_fn (fuel + 2)) [a_state, (CVal.ptr o_filters), a_filterspecs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_filterspecs] h; let s_2 := defaultCEnv "PySequence_GetItem" [a_filterspecs, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "lzma_filter_converter" [a_state, s_2.1, (evalUnOp .addr (s_2.2.arr o_filters 0))] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 4))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((evalUnOp .not (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_fn (fuel + 2)) [a_state, (CVal.ptr o_filters), a_filterspecs] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_filterspecs] h; let s_2 := defaultCEnv "PySequence_GetItem" [a_filterspecs, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "lzma_filter_converter" [a_state, s_2.1, (evalUnOp .addr (s_2.2.arr o_filters 0))] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.int 4))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → ((evalUnOp .not (CVal.int 1))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_fn (fuel + 2)) [a_state, (CVal.ptr o_filters), a_filterspecs] h = (CVal.int 0))))

theorem c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_thm : c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_spec := by unfold c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_spec c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_fn; c_wp_loop

/-- Mirror of `Modules/_lzmamodule.c:1406-1424` (`_lzma__encode_filter_properties`). -/
def c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_fn : CFunc :=
  { name := "_lzma__encode_filter_properties"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 1406
    lineEnd := 1424
    params := ["module", "arg"]
    body := (.seq (.assignLocal "return_value" (.int 0)) (.seq (.assignLocal "filter" (.opaque "init_list" [(.int 18446744073709551615), (.int 0)])) (.seq (.callAssign "state" "get_lzma_state" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "lzma_filter_converter" [(.var "state"), (.var "arg"), (.unop .addr (.var "filter"))])) .nop .nop) (.seq (.callAssign "return_value" "_lzma__encode_filter_properties_impl" [(.var "module"), (.var "filter")]) (.seq (.ifElse (.binop .ne (.field (.var "filter") "id") (.int 18446744073709551615)) (.exprStmt (.call "PyMem_Free" [(.field (.var "filter") "options")])) .nop) (.ret (.var "return_value"))))))))) }

def c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_arg : CVal),
    (let s_1 := defaultCEnv "get_lzma_state" [a_module] h; let s_2 := defaultCEnv "lzma_filter_converter" [s_1.1, a_arg, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)]))] s_1.2; let s_3 := defaultCEnv "_lzma__encode_filter_properties_impl" [a_module, (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)])] s_2.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (fieldVal s_3.2 (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)]) "id") (CVal.int 18446744073709551615))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_fn [a_module, a_arg] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "get_lzma_state" [a_module] h; let s_2 := defaultCEnv "lzma_filter_converter" [s_1.1, a_arg, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)]))] s_1.2; let s_3 := defaultCEnv "_lzma__encode_filter_properties_impl" [a_module, (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)])] s_2.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (fieldVal s_3.2 (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)]) "id") (CVal.int 18446744073709551615))).truthy = false → (callCFuncRet c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_fn [a_module, a_arg] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "get_lzma_state" [a_module] h; let s_2 := defaultCEnv "lzma_filter_converter" [s_1.1, a_arg, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)]))] s_1.2; let s_3 := defaultCEnv "_lzma__encode_filter_properties_impl" [a_module, (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)])] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)]) "id") (CVal.int 18446744073709551615))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_fn [a_module, a_arg] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "get_lzma_state" [a_module] h; let s_2 := defaultCEnv "lzma_filter_converter" [s_1.1, a_arg, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)]))] s_1.2; let s_3 := defaultCEnv "_lzma__encode_filter_properties_impl" [a_module, (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)])] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne (fieldVal s_3.2 (CVal.opaque "init_list" [(CVal.int 18446744073709551615), (CVal.int 0)]) "id") (CVal.int 18446744073709551615))).truthy = false → (callCFuncRet c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_fn [a_module, a_arg] h = s_3.1)))

theorem c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_thm : c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_spec := by unfold c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_spec c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_fn; c_wp_loop

/-- Mirror of `Modules/_lzmamodule.c:1470-1493` (`_lzma__decode_filter_properties_impl`). -/
def c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_fn : CFunc :=
  { name := "_lzma__decode_filter_properties_impl"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 1470
    lineEnd := 1493
    params := ["module", "filter_id", "encoded_props"]
    body := (.seq (.assignLocal "result" (.int 0)) (.seq (.assignField (.var "filter") "id" (.var "filter_id")) (.seq (.callAssign "state" "get_lzma_state" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "lzret" "lzma_properties_decode" [(.unop .addr (.var "filter")), (.int 0), (.field (.var "encoded_props") "buf"), (.field (.var "encoded_props") "len")]) (.seq (.ifElse (.call "catch_lzma_error" [(.var "state"), (.var "lzret")]) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "build_filter_spec" [(.unop .addr (.var "filter"))]) (.seq (.exprStmt (.call "free" [(.field (.var "filter") "options")])) (.ret (.var "result")))))))))) }

def c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_filter_id : CVal) (o_encoded_props : Nat),
    (let s_1 := defaultCEnv "get_lzma_state" [a_module] (setFieldVal h CVal.null "id" a_filter_id); let s_2 := defaultCEnv "lzma_properties_decode" [(evalUnOp .addr CVal.null), (CVal.int 0), (s_1.2.fields o_encoded_props "buf"), (s_1.2.fields o_encoded_props "len")] s_1.2; let s_3 := defaultCEnv "catch_lzma_error" [s_1.1, s_2.1] s_2.2; ((s_3.1).truthy = true → (callCFuncRet c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_fn [a_module, a_filter_id, (CVal.ptr o_encoded_props)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_lzma_state" [a_module] (setFieldVal h CVal.null "id" a_filter_id); let s_2 := defaultCEnv "lzma_properties_decode" [(evalUnOp .addr CVal.null), (CVal.int 0), (s_1.2.fields o_encoded_props "buf"), (s_1.2.fields o_encoded_props "len")] s_1.2; let s_3 := defaultCEnv "catch_lzma_error" [s_1.1, s_2.1] s_2.2; let s_4 := defaultCEnv "build_filter_spec" [(evalUnOp .addr CVal.null)] s_3.2; ((s_3.1).truthy = false → (callCFuncRet c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_fn [a_module, a_filter_id, (CVal.ptr o_encoded_props)] h = s_4.1)))

theorem c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_thm : c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_spec := by unfold c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_spec c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/binary_io_reader.c:792-817` (`decode_stack_full`). -/
def c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_fn (fuel : Nat) : CFunc :=
  { name := "decode_stack_full"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    lineStart := 792
    lineEnd := 817
    params := ["ts", "data", "offset", "max_size"]
    body := (.seq (.assignLocal "prev_offset" (.unop .deref (.var "offset"))) (.seq (.callAssign "depth" "decode_varint_u32" [(.var "data"), (.var "offset"), (.var "max_size")]) (.seq (.ifElse (.binop .eq (.unop .deref (.var "offset")) (.var "prev_offset")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "depth") (.field (.var "ts") "current_stack_capacity")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Stack depth %u exceeds capacity %zu"), (.var "depth"), (.field (.var "ts") "current_stack_capacity")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "ts") "current_stack_depth" (.var "depth")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "depth")) (.seq (.seq (.assignLocal "prev_offset" (.unop .deref (.var "offset"))) (.seq (.assignIndex (.field (.var "ts") "current_stack") (.var "i") (.call "decode_varint_u32" [(.var "data"), (.var "offset"), (.var "max_size")])) (.ifElse (.binop .eq (.unop .deref (.var "offset")) (.var "prev_offset")) (.ret (.unop .neg (.int 1))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))))))) }

def c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ts : Nat) (a_data : CVal) (a_offset : CVal) (a_max_size : CVal),
    (((evalBinOp .eq (evalUnOp .deref a_offset) (evalUnOp .deref a_offset))).truthy = true → (callCFuncRet (c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_fn (fuel + 2)) [(CVal.ptr o_ts), a_data, a_offset, a_max_size] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "decode_varint_u32" [a_data, a_offset, a_max_size] h; (((evalBinOp .eq (evalUnOp .deref a_offset) (evalUnOp .deref a_offset))).truthy = false → ((evalBinOp .gt s_1.1 (s_1.2.fields o_ts "current_stack_capacity"))).truthy = true → ((callCFuncHeap (c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_fn (fuel + 2)) [(CVal.ptr o_ts), a_data, a_offset, a_max_size] h).exc.isSome = true ∧ callCFuncRet (c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_fn (fuel + 2)) [(CVal.ptr o_ts), a_data, a_offset, a_max_size] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "decode_varint_u32" [a_data, a_offset, a_max_size] h; (((evalBinOp .eq (evalUnOp .deref a_offset) (evalUnOp .deref a_offset))).truthy = false → ((evalBinOp .gt s_1.1 (s_1.2.fields o_ts "current_stack_capacity"))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_fn (fuel + 2)) [(CVal.ptr o_ts), a_data, a_offset, a_max_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "decode_varint_u32" [a_data, a_offset, a_max_size] h; (((evalBinOp .eq (evalUnOp .deref a_offset) (evalUnOp .deref a_offset))).truthy = false → ((evalBinOp .gt s_1.1 (s_1.2.fields o_ts "current_stack_capacity"))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_offset) (evalUnOp .deref a_offset))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_fn (fuel + 2)) [(CVal.ptr o_ts), a_data, a_offset, a_max_size] h = (CVal.int 0))))

theorem c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_thm : c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_spec := by unfold c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_spec c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/cursor.c:209-233` (`_pysqlite_get_converter`). -/
def c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_fn : CFunc :=
  { name := "_pysqlite_get_converter"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 209
    lineEnd := 233
    params := ["state", "keystr", "keylen"]
    body := (.seq (.callAssign "key" "PyUnicode_FromStringAndSize" [(.var "keystr"), (.var "keylen")]) (.seq (.ifElse (.unop .not (.var "key")) (.ret (.int 0)) .nop) (.seq (.callAssign "upcase_key" "PyObject_CallMethodNoArgs" [(.var "key"), (.field (.var "state") "str_upper")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.ifElse (.unop .not (.var "upcase_key")) (.ret (.int 0)) .nop) (.seq (.callAssign "rc" "PyDict_GetItemRef" [(.field (.var "state") "converters"), (.var "upcase_key"), (.unop .addr (.var "retval"))]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "upcase_key")])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.int 0)) .nop) (.ret (.var "retval")))))))))) }

def c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_keystr : CVal) (a_keylen : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromStringAndSize" [a_keystr, a_keylen] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_fn [(CVal.ptr o_state), a_keystr, a_keylen] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromStringAndSize" [a_keystr, a_keylen] h; let s_2 := defaultCEnv "PyObject_CallMethodNoArgs" [s_1.1, (s_1.2.fields o_state "str_upper")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_fn [(CVal.ptr o_state), a_keystr, a_keylen] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromStringAndSize" [a_keystr, a_keylen] h; let s_2 := defaultCEnv "PyObject_CallMethodNoArgs" [s_1.1, (s_1.2.fields o_state "str_upper")] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [(s_3.2.fields o_state "converters"), s_2.1, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_fn [(CVal.ptr o_state), a_keystr, a_keylen] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromStringAndSize" [a_keystr, a_keylen] h; let s_2 := defaultCEnv "PyObject_CallMethodNoArgs" [s_1.1, (s_1.2.fields o_state "str_upper")] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyDict_GetItemRef" [(s_3.2.fields o_state "converters"), s_2.1, (evalUnOp .addr CVal.null)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_fn [(CVal.ptr o_state), a_keystr, a_keylen] h = CVal.null)))

theorem c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_thm : c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_spec := by unfold c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_spec c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/cursor.c:315-335` (`_pysqlite_build_column_name`). -/
def c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_fn (fuel : Nat) : CFunc :=
  { name := "_pysqlite_build_column_name"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 315
    lineEnd := 335
    params := ["self", "colname"]
    body := (.seq (.ifElse (.binop .band (.field (.field (.var "self") "connection") "detect_types") (.int 2)) (.seq (.seq (.assignLocal "pos" (.var "colname")) (.whileLoop fuel (.unop .deref (.var "pos")) (.seq (.ifElse (.binop .eq (.unop .deref (.var "pos")) (.int 91)) (.ifElse (.binop .and (.binop .ne (.var "pos") (.var "colname")) (.binop .eq (.unop .deref (.binop .sub (.var "pos") (.int 1))) (.int 32))) (.assignLocal "pos" (.binop .sub (.var "pos") (.int 1))) .nop) .nop) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1)))))) (.assignLocal "len" (.binop .sub (.var "pos") (.var "colname")))) (.callAssign "len" "strlen" [(.var "colname")])) (.ret (.call "PyUnicode_FromStringAndSize" [(.var "colname"), (.var "len")]))) }

def c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_colname : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromStringAndSize" [a_colname, (evalBinOp .sub a_colname a_colname)] h; (((evalBinOp .band (fieldVal h (h.fields o_self "connection") "detect_types") (CVal.int 2))).truthy = true → ((evalUnOp .deref a_colname)).truthy = false → (callCFuncRet (c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_fn (fuel + 2)) [(CVal.ptr o_self), a_colname] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromStringAndSize" [a_colname, (evalBinOp .sub (evalBinOp .add (evalBinOp .sub a_colname (CVal.int 1)) (CVal.int 1)) a_colname)] h; (((evalBinOp .band (fieldVal h (h.fields o_self "connection") "detect_types") (CVal.int 2))).truthy = true → ((evalUnOp .deref a_colname)).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_colname) (CVal.int 91))).truthy = true → ((evalBinOp .and (evalBinOp .ne a_colname a_colname) (evalBinOp .eq (evalUnOp .deref (evalBinOp .sub a_colname (CVal.int 1))) (CVal.int 32)))).truthy = true → ((evalUnOp .deref (evalBinOp .add (evalBinOp .sub a_colname (CVal.int 1)) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_fn (fuel + 2)) [(CVal.ptr o_self), a_colname] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromStringAndSize" [a_colname, (evalBinOp .sub (evalBinOp .add a_colname (CVal.int 1)) a_colname)] h; (((evalBinOp .band (fieldVal h (h.fields o_self "connection") "detect_types") (CVal.int 2))).truthy = true → ((evalUnOp .deref a_colname)).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_colname) (CVal.int 91))).truthy = true → ((evalBinOp .and (evalBinOp .ne a_colname a_colname) (evalBinOp .eq (evalUnOp .deref (evalBinOp .sub a_colname (CVal.int 1))) (CVal.int 32)))).truthy = false → ((evalUnOp .deref (evalBinOp .add a_colname (CVal.int 1)))).truthy = false → (callCFuncRet (c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_fn (fuel + 2)) [(CVal.ptr o_self), a_colname] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromStringAndSize" [a_colname, (evalBinOp .sub (evalBinOp .add a_colname (CVal.int 1)) a_colname)] h; (((evalBinOp .band (fieldVal h (h.fields o_self "connection") "detect_types") (CVal.int 2))).truthy = true → ((evalUnOp .deref a_colname)).truthy = true → ((evalBinOp .eq (evalUnOp .deref a_colname) (CVal.int 91))).truthy = false → ((evalUnOp .deref (evalBinOp .add a_colname (CVal.int 1)))).truthy = false → (callCFuncRet (c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_fn (fuel + 2)) [(CVal.ptr o_self), a_colname] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "strlen" [a_colname] h; let s_2 := defaultCEnv "PyUnicode_FromStringAndSize" [a_colname, s_1.1] s_1.2; (((evalBinOp .band (fieldVal h (h.fields o_self "connection") "detect_types") (CVal.int 2))).truthy = false → (callCFuncRet (c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_fn (fuel + 2)) [(CVal.ptr o_self), a_colname] h = s_2.1)))

theorem c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_thm : c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_spec := by unfold c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_spec c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/cursor.c:504-530` (`begin_transaction`). -/
def c_Modules__sqlite_cursor_c_begin_transaction_L504_fn : CFunc :=
  { name := "begin_transaction"
    pyFile := "Modules/_sqlite/cursor.c"
    lineStart := 504
    lineEnd := 530
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.assignLocal "begin_stmt" (.str "BEGIN ")) (.seq (.exprStmt (.call "strcat" [(.var "begin_stmt"), (.field (.var "self") "isolation_level")])) (.seq (.callAssign "rc" "sqlite3_prepare_v2" [(.field (.var "self") "db"), (.var "begin_stmt"), (.unop .neg (.int 1)), (.unop .addr (.var "statement")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "rc") (.int 0)) (.seq (.exprStmt (.call "sqlite3_step" [(.var "statement")])) (.callAssign "rc" "sqlite3_finalize" [(.var "statement")])) .nop) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))))))) (.seq (.ifElse (.binop .ne (.var "rc") (.int 0)) (.seq (.exprStmt (.call "set_error_from_db" [(.field (.var "self") "state"), (.field (.var "self") "db")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Modules__sqlite_cursor_c_begin_transaction_L504_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "strcat" [(CVal.str "BEGIN "), (s_1.2.fields o_self "isolation_level")] s_1.2; let s_3 := defaultCEnv "sqlite3_prepare_v2" [(s_2.2.fields o_self "db"), (CVal.str "BEGIN "), (evalUnOp .neg (CVal.int 1)), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "sqlite3_step" [CVal.null] s_3.2; let s_5 := defaultCEnv "sqlite3_finalize" [CVal.null] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_begin_transaction_L504_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "strcat" [(CVal.str "BEGIN "), (s_1.2.fields o_self "isolation_level")] s_1.2; let s_3 := defaultCEnv "sqlite3_prepare_v2" [(s_2.2.fields o_self "db"), (CVal.str "BEGIN "), (evalUnOp .neg (CVal.int 1)), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "sqlite3_step" [CVal.null] s_3.2; let s_5 := defaultCEnv "sqlite3_finalize" [CVal.null] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c_begin_transaction_L504_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "strcat" [(CVal.str "BEGIN "), (s_1.2.fields o_self "isolation_level")] s_1.2; let s_3 := defaultCEnv "sqlite3_prepare_v2" [(s_2.2.fields o_self "db"), (CVal.str "BEGIN "), (evalUnOp .neg (CVal.int 1)), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_cursor_c_begin_transaction_L504_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "strcat" [(CVal.str "BEGIN "), (s_1.2.fields o_self "isolation_level")] s_1.2; let s_3 := defaultCEnv "sqlite3_prepare_v2" [(s_2.2.fields o_self "db"), (CVal.str "BEGIN "), (evalUnOp .neg (CVal.int 1)), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_cursor_c_begin_transaction_L504_fn [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__sqlite_cursor_c_begin_transaction_L504_thm : c_Modules__sqlite_cursor_c_begin_transaction_L504_spec := by unfold c_Modules__sqlite_cursor_c_begin_transaction_L504_spec c_Modules__sqlite_cursor_c_begin_transaction_L504_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-timemodule-c-time-sleep-L394"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_sleep"]
    statement := "time_sleep satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/timemodule.c:394-412"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_sleep_L394_spec
    thm := some ``c_Modules_timemodule_c_time_sleep_L394_thm },
  { id := "c-wp-Modules-timemodule-c-time-strftime1-L784"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_strftime1"]
    statement := "time_strftime1 satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/timemodule.c:784-867"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_strftime1_L784_spec
    thm := some ``c_Modules_timemodule_c_time_strftime1_L784_thm },
  { id := "c-wp-Modules-timemodule-c-time-asctime-L1035"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_asctime"]
    statement := "time_asctime satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/timemodule.c:1035-1056"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_asctime_L1035_spec
    thm := some ``c_Modules_timemodule_c_time_asctime_L1035_thm },
  { id := "c-wp-Modules-timemodule-c-time-mktime-L1086"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_mktime"]
    statement := "time_mktime satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/timemodule.c:1086-1153"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_mktime_L1086_spec
    thm := some ``c_Modules_timemodule_c_time_mktime_L1086_thm },
  { id := "c-wp-Modules-timemodule-c-process-time-times-L1274"
    pyFile := "Modules/timemodule.c"
    pyFns := ["process_time_times"]
    statement := "process_time_times satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/timemodule.c:1274-1296"
    status := .proven
    prop := ``c_Modules_timemodule_c_process_time_times_L1274_spec
    thm := some ``c_Modules_timemodule_c_process_time_times_L1274_thm },
  { id := "c-wp-Python-pystats-c-stats-zero-all-L611"
    pyFile := "Python/pystats.c"
    pyFns := ["stats_zero_all"]
    statement := "stats_zero_all satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pystats.c:611-631"
    status := .proven
    prop := ``c_Python_pystats_c_stats_zero_all_L611_spec
    thm := some ``c_Python_pystats_c_stats_zero_all_L611_thm },
  { id := "c-wp-Python-pystats-c-mem-is-zero-L676"
    pyFile := "Python/pystats.c"
    pyFns := ["mem_is_zero"]
    statement := "mem_is_zero satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/pystats.c:676-685"
    status := .proven
    prop := ``c_Python_pystats_c_mem_is_zero_L676_spec
    thm := some ``c_Python_pystats_c_mem_is_zero_L676_thm },
  { id := "c-wp-Python-assemble-c-assemble-emit-exception-table-entry-L133"
    pyFile := "Python/assemble.c"
    pyFns := ["assemble_emit_exception_table_entry"]
    statement := "assemble_emit_exception_table_entry satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/assemble.c:133-155"
    status := .proven
    prop := ``c_Python_assemble_c_assemble_emit_exception_table_entry_L133_spec
    thm := some ``c_Python_assemble_c_assemble_emit_exception_table_entry_L133_thm },
  { id := "c-wp-Python-assemble-c-write-location-info-long-form-L258"
    pyFile := "Python/assemble.c"
    pyFns := ["write_location_info_long_form"]
    statement := "write_location_info_long_form satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/assemble.c:258-267"
    status := .proven
    prop := ``c_Python_assemble_c_write_location_info_long_form_L258_spec
    thm := some ``c_Python_assemble_c_write_location_info_long_form_L258_thm },
  { id := "c-wp-Python-assemble-c-assemble-emit-location-L324"
    pyFile := "Python/assemble.c"
    pyFns := ["assemble_emit_location"]
    statement := "assemble_emit_location satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/assemble.c:324-334"
    status := .proven
    prop := ``c_Python_assemble_c_assemble_emit_location_L324_spec
    thm := some ``c_Python_assemble_c_assemble_emit_location_L324_thm },
  { id := "c-wp-Python-assemble-c-assemble-emit-instr-L413"
    pyFile := "Python/assemble.c"
    pyFns := ["assemble_emit_instr"]
    statement := "assemble_emit_instr satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/assemble.c:413-430"
    status := .proven
    prop := ``c_Python_assemble_c_assemble_emit_instr_L413_spec
    thm := some ``c_Python_assemble_c_assemble_emit_instr_L413_thm },
  { id := "c-wp-Python-assemble-c-dict-keys-inorder-L459"
    pyFile := "Python/assemble.c"
    pyFns := ["dict_keys_inorder"]
    statement := "dict_keys_inorder satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/assemble.c:459-478"
    status := .proven
    prop := ``c_Python_assemble_c_dict_keys_inorder_L459_spec
    thm := some ``c_Python_assemble_c_dict_keys_inorder_L459_thm },
  { id := "c-wp-Python-assemble-c-resolve-unconditional-jumps-L750"
    pyFile := "Python/assemble.c"
    pyFns := ["resolve_unconditional_jumps"]
    statement := "resolve_unconditional_jumps satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/assemble.c:750-777"
    status := .proven
    prop := ``c_Python_assemble_c_resolve_unconditional_jumps_L750_spec
    thm := some ``c_Python_assemble_c_resolve_unconditional_jumps_L750_thm },
  { id := "c-wp-Python-assemble-c-PyAssemble-MakeCodeObject-L780"
    pyFile := "Python/assemble.c"
    pyFns := ["_PyAssemble_MakeCodeObject"]
    statement := "_PyAssemble_MakeCodeObject satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/assemble.c:780-803"
    status := .proven
    prop := ``c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_spec
    thm := some ``c_Python_assemble_c__PyAssemble_MakeCodeObject_L780_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-reader-c-reader-parse-footer-L132"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    pyFns := ["reader_parse_footer"]
    statement := "reader_parse_footer satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/binary_io_reader.c:132-149"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_spec
    thm := some ``c_Modules__remote_debugging_binary_io_reader_c_reader_parse_footer_L132_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-acos-impl-L185"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_acos_impl"]
    statement := "cmath_acos_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/cmathmodule.c:185-209"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_acos_impl_L185_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_acos_impl_L185_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-acosh-impl-L229"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_acosh_impl"]
    statement := "cmath_acosh_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/cmathmodule.c:229-252"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_acosh_impl_L229_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_acosh_impl_L229_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-asin-impl-L261"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_asin_impl"]
    statement := "cmath_asin_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/cmathmodule.c:261-272"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_asin_impl_L261_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_asin_impl_L261_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-asinh-impl-L292"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_asinh_impl"]
    statement := "cmath_asinh_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/cmathmodule.c:292-320"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_asinh_impl_L292_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_asinh_impl_L292_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-atan-impl-L330"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_atan_impl"]
    statement := "cmath_atan_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/cmathmodule.c:330-341"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_atan_impl_L330_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_atan_impl_L330_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-sin-impl-L671"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_sin_impl"]
    statement := "cmath_sin_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/cmathmodule.c:671-682"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_sin_impl_L671_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_sin_impl_L671_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-tan-impl-L845"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_tan_impl"]
    statement := "cmath_tan_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/cmathmodule.c:845-856"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_tan_impl_L845_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_tan_impl_L845_thm },
  { id := "c-wp-Modules-cmathmodule-c-cmath-log-impl-L956"
    pyFile := "Modules/cmathmodule.c"
    pyFns := ["cmath_log_impl"]
    statement := "cmath_log_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/cmathmodule.c:956-974"
    status := .proven
    prop := ``c_Modules_cmathmodule_c_cmath_log_impl_L956_spec
    thm := some ``c_Modules_cmathmodule_c_cmath_log_impl_L956_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-cursor-set-row-factory-L1421"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["cursor_set_row_factory"]
    statement := "cursor_set_row_factory satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/cursor.c:1421-1431"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_spec
    thm := some ``c_Modules__sqlite_cursor_c_cursor_set_row_factory_L1421_thm },
  { id := "c-wp-Parser-pegen-c-PyPegen-byte-offset-to-character-offset-line-L27"
    pyFile := "Parser/pegen.c"
    pyFns := ["_PyPegen_byte_offset_to_character_offset_line"]
    statement := "_PyPegen_byte_offset_to_character_offset_line satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Parser/pegen.c:27-49"
    status := .proven
    prop := ``c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_spec
    thm := some ``c_Parser_pegen_c__PyPegen_byte_offset_to_character_offset_line_L27_thm },
  { id := "c-wp-Parser-pegen-c-parsenumber-L659"
    pyFile := "Parser/pegen.c"
    pyFns := ["parsenumber"]
    statement := "parsenumber satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Parser/pegen.c:659-685"
    status := .proven
    prop := ``c_Parser_pegen_c_parsenumber_L659_spec
    thm := some ``c_Parser_pegen_c_parsenumber_L659_thm },
  { id := "c-wp-Parser-pegen-c-bad-single-statement-L747"
    pyFile := "Parser/pegen.c"
    pyFns := ["bad_single_statement"]
    statement := "bad_single_statement satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Parser/pegen.c:747-770"
    status := .proven
    prop := ``c_Parser_pegen_c_bad_single_statement_L747_spec
    thm := some ``c_Parser_pegen_c_bad_single_statement_L747_thm },
  { id := "c-wp-Modules-lzmamodule-c-parse-filter-spec-delta-L289"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["parse_filter_spec_delta"]
    statement := "parse_filter_spec_delta satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_lzmamodule.c:289-310"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_spec
    thm := some ``c_Modules__lzmamodule_c_parse_filter_spec_delta_L289_thm },
  { id := "c-wp-Modules-lzmamodule-c-parse-filter-chain-spec-L393"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["parse_filter_chain_spec"]
    statement := "parse_filter_chain_spec satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Modules/_lzmamodule.c:393-423"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_spec
    thm := some ``c_Modules__lzmamodule_c_parse_filter_chain_spec_L393_thm },
  { id := "c-wp-Modules-lzmamodule-c-lzma-encode-filter-properties-L1406"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["_lzma__encode_filter_properties"]
    statement := "_lzma__encode_filter_properties satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_lzmamodule.c:1406-1424"
    status := .proven
    prop := ``c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_spec
    thm := some ``c_Modules__lzmamodule_c__lzma__encode_filter_properties_L1406_thm },
  { id := "c-wp-Modules-lzmamodule-c-lzma-decode-filter-properties-impl-L1470"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["_lzma__decode_filter_properties_impl"]
    statement := "_lzma__decode_filter_properties_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_lzmamodule.c:1470-1493"
    status := .proven
    prop := ``c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_spec
    thm := some ``c_Modules__lzmamodule_c__lzma__decode_filter_properties_impl_L1470_thm },
  { id := "c-wp-Modules-remote-debugging-binary-io-reader-c-decode-stack-full-L792"
    pyFile := "Modules/_remote_debugging/binary_io_reader.c"
    pyFns := ["decode_stack_full"]
    statement := "decode_stack_full satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Modules/_remote_debugging/binary_io_reader.c:792-817"
    status := .proven
    prop := ``c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_spec
    thm := some ``c_Modules__remote_debugging_binary_io_reader_c_decode_stack_full_L792_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-get-converter-L209"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["_pysqlite_get_converter"]
    statement := "_pysqlite_get_converter satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/cursor.c:209-233"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_spec
    thm := some ``c_Modules__sqlite_cursor_c__pysqlite_get_converter_L209_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-pysqlite-build-column-name-L315"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["_pysqlite_build_column_name"]
    statement := "_pysqlite_build_column_name satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Modules/_sqlite/cursor.c:315-335"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_spec
    thm := some ``c_Modules__sqlite_cursor_c__pysqlite_build_column_name_L315_thm },
  { id := "c-wp-Modules-sqlite-cursor-c-begin-transaction-L504"
    pyFile := "Modules/_sqlite/cursor.c"
    pyFns := ["begin_transaction"]
    statement := "begin_transaction satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/cursor.c:504-530"
    status := .proven
    prop := ``c_Modules__sqlite_cursor_c_begin_transaction_L504_spec
    thm := some ``c_Modules__sqlite_cursor_c_begin_transaction_L504_thm }
]

end PyLean.CWP.CWave27b
