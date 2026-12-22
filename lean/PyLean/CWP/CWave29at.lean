import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29at

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/pytime.c:756-794` (`pytime_divide`). -/
def c_Python_pytime_c_pytime_divide_L756_fn : CFunc :=
  { name := "pytime_divide"
    pyFile := "Python/pytime.c"
    lineStart := 756
    lineEnd := 794
    params := ["t", "k", "round"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .eq (.var "round") (.int 2)) (.seq (.assignLocal "x" (.binop .div (.var "t") (.var "k"))) (.seq (.assignLocal "r" (.binop .mod (.var "t") (.var "k"))) (.seq (.assignLocal "abs_r" (.ite (.binop .lt (.var "r") (.int 0)) (.unop .neg (.var "r")) (.var "r"))) (.seq (.ifElse (.binop .or (.binop .gt (.var "abs_r") (.binop .div (.var "k") (.int 2))) (.binop .and (.binop .eq (.var "abs_r") (.binop .div (.var "k") (.int 2))) (.binop .band (.ite (.binop .lt (.var "x") (.int 0)) (.unop .neg (.var "x")) (.var "x")) (.int 1)))) (.ifElse (.binop .ge (.var "t") (.int 0)) (.assignLocal "x" (.binop .add (.var "x") (.int 1))) (.assignLocal "x" (.binop .sub (.var "x") (.int 1)))) .nop) (.ret (.var "x")))))) (.ifElse (.binop .eq (.var "round") (.int 1)) (.ifElse (.binop .ge (.var "t") (.int 0)) (.ret (.call "pytime_divide_round_up" [(.var "t"), (.var "k")])) (.ret (.binop .div (.var "t") (.var "k")))) (.ifElse (.binop .eq (.var "round") (.int 0)) (.ifElse (.binop .ge (.var "t") (.int 0)) (.ret (.binop .div (.var "t") (.var "k"))) (.ret (.call "pytime_divide_round_up" [(.var "t"), (.var "k")]))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "pytime_divide_round_up" [(.var "t"), (.var "k")]))))))) }

def c_Python_pytime_c_pytime_divide_L756_spec : Prop :=
  ∀ (h : CHeap) (a_t : CVal) (a_k : CVal) (a_round : CVal),
    (((evalBinOp .eq a_round (CVal.int 2))).truthy = false → ((evalBinOp .eq a_round (CVal.int 1))).truthy = true → ((evalBinOp .ge a_t (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pytime_c_pytime_divide_L756_fn [a_t, a_k, a_round] h = (evalBinOp .div a_t a_k))) ∧
    (((evalBinOp .eq a_round (CVal.int 2))).truthy = false → ((evalBinOp .eq a_round (CVal.int 1))).truthy = false → ((evalBinOp .eq a_round (CVal.int 0))).truthy = true → ((evalBinOp .ge a_t (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_divide_L756_fn [a_t, a_k, a_round] h = (evalBinOp .div a_t a_k))) ∧
    (let s_1 := defaultCEnv "pytime_divide_round_up" [a_t, a_k] h; (((evalBinOp .eq a_round (CVal.int 2))).truthy = false → ((evalBinOp .eq a_round (CVal.int 1))).truthy = true → ((evalBinOp .ge a_t (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_pytime_divide_L756_fn [a_t, a_k, a_round] h = s_1.1)))

theorem c_Python_pytime_c_pytime_divide_L756_thm : c_Python_pytime_c_pytime_divide_L756_spec := by unfold c_Python_pytime_c_pytime_divide_L756_spec c_Python_pytime_c_pytime_divide_L756_fn; c_wp_loop

/-- Mirror of `Python/pytime.c:957-1059` (`py_get_system_clock`). -/
def c_Python_pytime_c_py_get_system_clock_L957_fn : CFunc :=
  { name := "py_get_system_clock"
    pyFile := "Python/pytime.c"
    lineStart := 957
    lineEnd := 1059
    params := ["tp", "info", "raise_exc"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.var "raise_exc") (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) .nop) (.seq (.callAssign "err" "clock_gettime" [(.int 0), (.unop .addr (.var "ts"))]) (.seq (.ifElse (.var "err") (.seq (.ifElse (.var "raise_exc") (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "pytime_fromtimespec" [(.var "tp"), (.unop .addr (.var "ts")), (.var "raise_exc")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "info") (.seq (.assignField (.var "info") "implementation" (.str "clock_gettime(CLOCK_REALTIME)")) (.seq (.assignField (.var "info") "monotonic" (.int 0)) (.seq (.assignField (.var "info") "adjustable" (.int 1)) (.ifElse (.binop .eq (.call "clock_getres" [(.int 0), (.unop .addr (.var "res"))]) (.int 0)) (.assignField (.var "info") "resolution" (.binop .add (.field (.var "res") "tv_sec") (.binop .mul (.field (.var "res") "tv_nsec") (.opaque "float_1.0000000000000001E-9" [])))) (.assignField (.var "info") "resolution" (.opaque "float_1.0000000000000001E-9" [])))))) .nop) (.ret (.int 0)))))))) }

def c_Python_pytime_c_py_get_system_clock_L957_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (o_info : Nat) (a_raise_exc : CVal),
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 0), (evalUnOp .addr CVal.null)] h; ((a_raise_exc).truthy = false → (s_1.1).truthy = true → (a_raise_exc).truthy = false → (callCFuncRet c_Python_pytime_c_py_get_system_clock_L957_fn [a_tp, (CVal.ptr o_info), a_raise_exc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "clock_gettime" [(CVal.int 0), (evalUnOp .addr CVal.null)] s_1.2; ((a_raise_exc).truthy = true → (s_2.1).truthy = true → (a_raise_exc).truthy = true → (callCFuncRet c_Python_pytime_c_py_get_system_clock_L957_fn [a_tp, (CVal.ptr o_info), a_raise_exc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 0), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "pytime_fromtimespec" [a_tp, (evalUnOp .addr CVal.null), a_raise_exc] s_1.2; ((a_raise_exc).truthy = false → (s_1.1).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pytime_c_py_get_system_clock_L957_fn [a_tp, (CVal.ptr o_info), a_raise_exc] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_pytime_c_py_get_system_clock_L957_thm : c_Python_pytime_c_py_get_system_clock_L957_spec := by unfold c_Python_pytime_c_py_get_system_clock_L957_spec c_Python_pytime_c_py_get_system_clock_L957_fn; c_wp_loop

/-- Mirror of `Python/pytime.c:1191-1273` (`py_get_monotonic_clock`). -/
def c_Python_pytime_c_py_get_monotonic_clock_L1191_fn : CFunc :=
  { name := "py_get_monotonic_clock"
    pyFile := "Python/pytime.c"
    lineStart := 1191
    lineEnd := 1273
    params := ["tp", "info", "raise_exc"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.var "raise_exc") (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) .nop) (.seq (.assignLocal "clk_id" (.int 1)) (.seq (.assignLocal "implementation" (.str "clock_gettime(CLOCK_MONOTONIC)")) (.seq (.ifElse (.binop .ne (.call "clock_gettime" [(.var "clk_id"), (.unop .addr (.var "ts"))]) (.int 0)) (.seq (.ifElse (.var "raise_exc") (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "pytime_fromtimespec" [(.var "tp"), (.unop .addr (.var "ts")), (.var "raise_exc")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "info") (.seq (.assignField (.var "info") "monotonic" (.int 1)) (.seq (.assignField (.var "info") "implementation" (.var "implementation")) (.seq (.assignField (.var "info") "adjustable" (.int 0)) (.seq (.ifElse (.binop .ne (.call "clock_getres" [(.var "clk_id"), (.unop .addr (.var "res"))]) (.int 0)) (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "info") "resolution" (.binop .add (.field (.var "res") "tv_sec") (.binop .mul (.field (.var "res") "tv_nsec") (.opaque "float_1.0000000000000001E-9" [])))))))) .nop) (.ret (.int 0))))))))) }

def c_Python_pytime_c_py_get_monotonic_clock_L1191_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal) (o_info : Nat) (a_raise_exc : CVal),
    (let s_1 := defaultCEnv "clock_gettime" [(CVal.int 1), (evalUnOp .addr CVal.null)] h; ((a_raise_exc).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (a_raise_exc).truthy = false → (callCFuncRet c_Python_pytime_c_py_get_monotonic_clock_L1191_fn [a_tp, (CVal.ptr o_info), a_raise_exc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "clock_gettime" [(CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; ((a_raise_exc).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (a_raise_exc).truthy = true → (callCFuncRet c_Python_pytime_c_py_get_monotonic_clock_L1191_fn [a_tp, (CVal.ptr o_info), a_raise_exc] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_pytime_c_py_get_monotonic_clock_L1191_thm : c_Python_pytime_c_py_get_monotonic_clock_L1191_spec := by unfold c_Python_pytime_c_py_get_monotonic_clock_L1191_spec c_Python_pytime_c_py_get_monotonic_clock_L1191_fn; c_wp_loop

/-- Mirror of `Python/qsbr.c:130-158` (`qsbr_poll_scan`). -/
def c_Python_qsbr_c_qsbr_poll_scan_L130_fn (fuel : Nat) : CFunc :=
  { name := "qsbr_poll_scan"
    pyFile := "Python/qsbr.c"
    lineStart := 130
    lineEnd := 158
    params := ["shared"]
    body := (.seq (.exprStmt (.call "_Py_atomic_fence_seq_cst" [])) (.seq (.callAssign "min_seq" "_Py_atomic_load_uint64" [(.unop .addr (.field (.var "shared") "wr_seq"))]) (.seq (.assignLocal "array" (.field (.var "shared") "array")) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "size" (.field (.var "shared") "size"))) (.whileLoop fuel (.binop .ne (.var "i") (.var "size")) (.seq (.seq (.assignLocal "qsbr" (.unop .addr (.field (.index (.var "array") (.var "i")) "qsbr"))) (.seq (.callAssign "seq" "_Py_atomic_load_uint64" [(.unop .addr (.field (.var "qsbr") "seq"))]) (.ifElse (.binop .and (.binop .ne (.var "seq") (.int 0)) (.binop .lt (.binop .sub (.var "seq") (.var "min_seq")) (.int 0))) (.assignLocal "min_seq" (.var "seq")) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "rd_seq" "_Py_atomic_load_uint64" [(.unop .addr (.field (.var "shared") "rd_seq"))]) (.seq (.ifElse (.binop .lt (.binop .sub (.var "rd_seq") (.var "min_seq")) (.int 0)) (.seq (.exprStmt (.call "_Py_atomic_compare_exchange_uint64" [(.unop .addr (.field (.var "shared") "rd_seq")), (.unop .addr (.var "rd_seq")), (.var "min_seq")])) (.assignLocal "rd_seq" (.var "min_seq"))) .nop) (.ret (.var "rd_seq")))))))) }

def c_Python_qsbr_c_qsbr_poll_scan_L130_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_shared : Nat),
    (let s_1 := defaultCEnv "_Py_atomic_fence_seq_cst" [] h; let s_2 := defaultCEnv "_Py_atomic_load_uint64" [(evalUnOp .addr (s_1.2.fields o_shared "wr_seq"))] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_uint64" [(evalUnOp .addr (s_2.2.fields o_shared "rd_seq"))] s_2.2; (((evalBinOp .ne (CVal.int 0) (s_2.2.fields o_shared "size"))).truthy = false → ((evalBinOp .lt (evalBinOp .sub s_3.1 s_2.1) (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_qsbr_c_qsbr_poll_scan_L130_fn (fuel + 2)) [(CVal.ptr o_shared)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_fence_seq_cst" [] h; let s_2 := defaultCEnv "_Py_atomic_load_uint64" [(evalUnOp .addr (s_1.2.fields o_shared "wr_seq"))] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_uint64" [(evalUnOp .addr (s_2.2.fields o_shared "rd_seq"))] s_2.2; (((evalBinOp .ne (CVal.int 0) (s_2.2.fields o_shared "size"))).truthy = false → ((evalBinOp .lt (evalBinOp .sub s_3.1 s_2.1) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_qsbr_c_qsbr_poll_scan_L130_fn (fuel + 2)) [(CVal.ptr o_shared)] h = s_3.1)))

theorem c_Python_qsbr_c_qsbr_poll_scan_L130_thm : c_Python_qsbr_c_qsbr_poll_scan_L130_spec := by unfold c_Python_qsbr_c_qsbr_poll_scan_L130_spec c_Python_qsbr_c_qsbr_poll_scan_L130_fn; c_wp_loop

/-- Mirror of `Python/remote_debugging.c:41-98` (`ensure_debug_offset_compatibility`). -/
def c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_fn : CFunc :=
  { name := "ensure_debug_offset_compatibility"
    pyFile := "Python/remote_debugging.c"
    lineStart := 41
    lineEnd := 98
    params := ["debug_offsets"]
    body := (.seq (.ifElse (.binop .ne (.call "memcmp" [(.field (.var "debug_offsets") "cookie"), (.str "xdebugpy"), (.opaque "sizeof_" [])]) (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Can't determine the Python version of the remote process")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.call "is_prerelease_version" [(.var "Py_Version")]) (.binop .ne (.var "Py_Version") (.field (.var "debug_offsets") "version"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Can't send commands from a pre-release Python interpreter to a process running a")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.call "is_prerelease_version" [(.field (.var "debug_offsets") "version")]) (.binop .ne (.var "Py_Version") (.field (.var "debug_offsets") "version"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Can't send commands to a pre-release Python interpreter from a process running a")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "remote_major" (.binop .band (.binop .shr (.field (.var "debug_offsets") "version") (.int 24)) (.int 255))) (.seq (.assignLocal "remote_minor" (.binop .band (.binop .shr (.field (.var "debug_offsets") "version") (.int 16)) (.int 255))) (.seq (.ifElse (.binop .or (.binop .ne (.int 3) (.var "remote_major")) (.binop .ne (.int 15) (.var "remote_minor"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "Can't send commands from a Python %d.%d process to a Python %d.%d process"), (.int 3), (.int 15), (.var "remote_major"), (.var "remote_minor")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.int 0) (.unop .not (.field (.var "debug_offsets") "free_threaded"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Cannot send commands from a free-threaded Python process to a process running a ")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.unop .not (.int 0)) (.field (.var "debug_offsets") "free_threaded")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Cannot send commands to a free-threaded Python process from a process running a ")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))))) }

def c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_spec : Prop :=
  ∀ (h : CHeap) (o_debug_offsets : Nat),
    (let s_1 := defaultCEnv "memcmp" [(h.fields o_debug_offsets "cookie"), (CVal.str "xdebugpy"), (CVal.opaque "sizeof_" [])] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_fn [(CVal.ptr o_debug_offsets)] h).exc.isSome = true ∧ callCFuncRet c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_fn [(CVal.ptr o_debug_offsets)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "memcmp" [(h.fields o_debug_offsets "cookie"), (CVal.str "xdebugpy"), (CVal.opaque "sizeof_" [])] h; let s_2 := defaultCEnv "is_prerelease_version" [CVal.null] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and s_2.1 (evalBinOp .ne CVal.null (s_2.2.fields o_debug_offsets "version")))).truthy = true → ((callCFuncHeap c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_fn [(CVal.ptr o_debug_offsets)] h).exc.isSome = true ∧ callCFuncRet c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_fn [(CVal.ptr o_debug_offsets)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_thm : c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_spec := by unfold c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_spec c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_fn; c_wp_loop

/-- Mirror of `Python/remote_debugging.c:116-276` (`send_exec_to_proc_handle`). -/
def c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_fn (fuel : Nat) : CFunc :=
  { name := "send_exec_to_proc_handle"
    pyFile := "Python/remote_debugging.c"
    lineStart := 116
    lineEnd := 276
    params := ["handle", "tid", "debugger_script_path"]
    body := (.seq (.ifElse (.call "read_offsets" [(.var "handle"), (.unop .addr (.var "runtime_start_address")), (.unop .addr (.var "debug_offsets"))]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "interpreter_state_list_head" (.field (.field (.var "debug_offsets") "runtime_state") "interpreters_head")) (.seq (.ifElse (.binop .ne (.int 0) (.call "read_memory" [(.var "handle"), (.binop .add (.var "runtime_start_address") (.var "interpreter_state_list_head")), (.opaque "sizeof_void__" []), (.unop .addr (.var "interpreter_state_addr"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "interpreter_state_addr") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Can't find a running interpreter in the remote process")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "is_remote_debugging_enabled" (.int 0)) (.seq (.ifElse (.binop .ne (.int 0) (.call "read_memory" [(.var "handle"), (.binop .add (.var "interpreter_state_addr") (.field (.field (.var "debug_offsets") "debugger_support") "remote_debugging_enabled")), (.opaque "sizeof_int" []), (.unop .addr (.var "is_remote_debugging_enabled"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "is_remote_debugging_enabled") (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Remote debugging is not enabled in the remote process")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "this_tid" (.int 0)) (.seq (.ifElse (.binop .ne (.var "tid") (.int 0)) (.seq (.ifElse (.binop .ne (.int 0) (.call "read_memory" [(.var "handle"), (.binop .add (.var "interpreter_state_addr") (.field (.field (.var "debug_offsets") "interpreter_state") "threads_head")), (.opaque "sizeof_void__" []), (.unop .addr (.var "thread_state_addr"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.whileLoop fuel (.binop .ne (.var "thread_state_addr") (.int 0)) (.seq (.ifElse (.binop .ne (.int 0) (.call "read_memory" [(.var "handle"), (.binop .add (.var "thread_state_addr") (.field (.field (.var "debug_offsets") "thread_state") "native_thread_id")), (.opaque "sizeof_" []), (.unop .addr (.var "this_tid"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "this_tid") (.var "tid")) .nop .nop) (.ifElse (.binop .ne (.int 0) (.call "read_memory" [(.var "handle"), (.binop .add (.var "thread_state_addr") (.field (.field (.var "debug_offsets") "thread_state") "next")), (.opaque "sizeof_void__" []), (.unop .addr (.var "thread_state_addr"))])) (.ret (.unop .neg (.int 1))) .nop)))) (.ifElse (.binop .eq (.var "thread_state_addr") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Can't find the specified thread in the remote process")])) (.ret (.unop .neg (.int 1)))) .nop))) (.seq (.ifElse (.binop .ne (.int 0) (.call "read_memory" [(.var "handle"), (.binop .add (.var "interpreter_state_addr") (.field (.field (.var "debug_offsets") "interpreter_state") "threads_main")), (.opaque "sizeof_void__" []), (.unop .addr (.var "thread_state_addr"))])) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .eq (.var "thread_state_addr") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Can't find the main thread in the remote process")])) (.ret (.unop .neg (.int 1)))) .nop))) (.seq (.ifElse (.binop .le (.field (.field (.var "debug_offsets") "debugger_support") "debugger_script_path_size") (.call "strlen" [(.var "debugger_script_path")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Debugger script path is too long")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "debugger_script_path_addr" (.binop .add (.binop .add (.var "thread_state_addr") (.field (.field (.var "debug_offsets") "debugger_support") "remote_debugger_support")) (.field (.field (.var "debug_offsets") "debugger_support") "debugger_script_path"))) (.seq (.ifElse (.binop .ne (.int 0) (.call "write_memory" [(.var "handle"), (.var "debugger_script_path_addr"), (.binop .add (.call "strlen" [(.var "debugger_script_path")]) (.int 1)), (.var "debugger_script_path")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "pending_call" (.int 1)) (.seq (.assignLocal "debugger_pending_call_addr" (.binop .add (.binop .add (.var "thread_state_addr") (.field (.field (.var "debug_offsets") "debugger_support") "remote_debugger_support")) (.field (.field (.var "debug_offsets") "debugger_support") "debugger_pending_call"))) (.seq (.ifElse (.binop .ne (.int 0) (.call "write_memory" [(.var "handle"), (.var "debugger_pending_call_addr"), (.opaque "sizeof_int" []), (.unop .addr (.var "pending_call"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.int 0) (.call "read_memory" [(.var "handle"), (.binop .add (.var "thread_state_addr") (.field (.field (.var "debug_offsets") "debugger_support") "eval_breaker")), (.opaque "sizeof_uintptr_t" []), (.unop .addr (.var "eval_breaker"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "eval_breaker" (.binop .bor (.var "eval_breaker") (.binop .shl (.int 1) (.int 5)))) (.seq (.ifElse (.binop .ne (.int 0) (.call "write_memory" [(.var "handle"), (.binop .add (.var "thread_state_addr") (.field (.field (.var "debug_offsets") "debugger_support") "eval_breaker")), (.opaque "sizeof_uintptr_t" []), (.unop .addr (.var "eval_breaker"))])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))))))))))))) }

def c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_handle : CVal) (a_tid : CVal) (a_debugger_script_path : CVal),
    (let s_1 := defaultCEnv "read_offsets" [a_handle, (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; ((s_1.1).truthy = true → (callCFuncRet (c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_fn (fuel + 2)) [a_handle, a_tid, a_debugger_script_path] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "read_offsets" [a_handle, (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "read_memory" [a_handle, (evalBinOp .add CVal.null (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "runtime_state") "interpreters_head")), (CVal.opaque "sizeof_void__" []), (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .ne (CVal.int 0) s_2.1)).truthy = true → (callCFuncRet (c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_fn (fuel + 2)) [a_handle, a_tid, a_debugger_script_path] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_thm : c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_spec := by unfold c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_spec c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_fn; c_wp_loop

/-- Mirror of `Python/slots.c:115-307` (`_PySlotIterator_Next`). -/
def c_Python_slots_c__PySlotIterator_Next_L115_fn (fuel : Nat) : CFunc :=
  { name := "_PySlotIterator_Next"
    pyFile := "Python/slots.c"
    lineStart := 115
    lineEnd := 307
    params := ["it"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.var "it")])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "it") "is_at_end"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.assignField (.field (.var "it") "current") "sl_id" (.unop .neg (.int 1))) (.seq (.whileLoop fuel (.int 1) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "it") "state") "") "slot") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "it") "recursion_level") (.int 0)) (.seq (.assignField (.var "it") "is_at_end" (.int 1)) (.ret (.int 0))) .nop) (.seq (.assignField (.var "it") "recursion_level" (.binop .sub (.field (.var "it") "recursion_level") (.int 1))) (.seq (.assignField (.var "it") "state" (.unop .addr (.index (.field (.var "it") "states") (.field (.var "it") "recursion_level")))) (.exprStmt (.call "advance" [(.var "it")]))))) .nop) (.seq (.switch (.field (.field (.var "it") "state") "slot_struct_kind") [(3, (.assignField (.var "it") "current" (.unop .deref (.field (.field (.field (.var "it") "state") "") "slot")))), (0, (.seq (.exprStmt (.call "memset" [(.unop .addr (.field (.var "it") "current")), (.int 0), (.opaque "sizeof_" [])])) (.seq (.assignField (.field (.var "it") "current") "sl_id" (.field (.field (.field (.field (.var "it") "state") "") "tp_slot") "slot")) (.seq (.assignField (.field (.var "it") "current") "sl_flags" (.int 4)) (.assignField (.field (.field (.var "it") "current") "") "sl_ptr" (.field (.field (.field (.field (.var "it") "state") "") "tp_slot") "pfunc")))))), (1, (.seq (.exprStmt (.call "memset" [(.unop .addr (.field (.var "it") "current")), (.int 0), (.opaque "sizeof_" [])])) (.seq (.assignField (.field (.var "it") "current") "sl_id" (.field (.field (.field (.field (.var "it") "state") "") "mod_slot") "slot")) (.seq (.assignField (.field (.var "it") "current") "sl_flags" (.int 4)) (.assignField (.field (.field (.var "it") "current") "") "sl_ptr" (.field (.field (.field (.field (.var "it") "state") "") "mod_slot") "value"))))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) (.seq (.assignLocal "result" (.unop .addr (.field (.var "it") "current"))) (.seq (.assignLocal "flags" (.field (.var "result") "sl_flags")) (.seq (.assignLocal "orig_id" (.field (.var "result") "sl_id")) (.seq (.switch (.field (.var "it") "kind") [(0, (.assignField (.var "result") "sl_id" (.call "_PySlot_resolve_type_slot" [(.field (.var "result") "sl_id")]))), (1, (.assignField (.var "result") "sl_id" (.call "_PySlot_resolve_mod_slot" [(.field (.var "result") "sl_id")])))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) (.seq (.ifElse (.binop .eq (.field (.var "result") "sl_id") (.int 65535)) (.seq (.ifElse (.binop .band (.var "flags") (.int 1)) (.exprStmt (.call "advance" [(.var "it")])) .nop) (.exprStmt (.call "_PySlot_err_bad_slot" [(.call "kind_name" [(.field (.var "it") "kind")]), (.var "orig_id")]))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "result") "sl_id") (.int 0)) (.seq (.ifElse (.binop .band (.var "flags") (.int 1)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "invalid flags for Py_slot_end: 0x%x"), (.var "flags")])) .nop) (.assignField (.field (.field (.var "it") "state") "") "slot" (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.field (.var "result") "sl_id") (.int 92)) (.binop .eq (.field (.var "result") "sl_id") (.int 93))) (.binop .eq (.field (.var "result") "sl_id") (.int 94))) (.seq (.ifElse (.binop .eq (.field (.field (.var "result") "") "sl_ptr") (.int 0)) (.exprStmt (.call "advance" [(.var "it")])) .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .eq (.field (.index (.field (.var "it") "states") (.int 0)) "slot_struct_kind") (.int 1)) (.binop .eq (.field (.field (.var "it") "state") "slot_struct_kind") (.int 3))) (.unop .not (.binop .band (.field (.var "result") "sl_flags") (.int 2)))) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "slots included from PyModuleDef must be static")])) .nop) (.seq (.assignField (.var "it") "recursion_level" (.binop .add (.field (.var "it") "recursion_level") (.int 1))) (.seq (.ifElse (.binop .ge (.field (.var "it") "recursion_level") (.int 5)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "%s (slot %d): too many levels of nested slots"), (.call "_PySlot_GetName" [(.field (.var "result") "sl_id")]), (.var "orig_id")])) .nop) (.seq (.assignField (.var "it") "state" (.unop .addr (.index (.field (.var "it") "states") (.field (.var "it") "recursion_level")))) (.seq (.exprStmt (.call "memset" [(.field (.var "it") "state"), (.int 0), (.opaque "sizeof__PySlotIterator_state" [])])) (.seq (.assignField (.field (.field (.var "it") "state") "") "slot" (.field (.field (.var "result") "") "sl_ptr")) (.switch (.field (.var "result") "sl_id") [(92, (.assignField (.field (.var "it") "state") "slot_struct_kind" (.int 3))), (93, (.assignField (.field (.var "it") "state") "slot_struct_kind" (.int 0))), (94, (.assignField (.field (.var "it") "state") "slot_struct_kind" (.int 1)))] .nop)))))))) .nop) (.seq (.ifElse (.binop .band (.var "flags") (.int 4)) (.switch (.call "_PySlot_get_dtype" [(.field (.var "result") "sl_id")]) [(3, (.assignField (.field (.var "result") "") "sl_size" (.field (.field (.var "result") "") "sl_ptr"))), (4, (.assignField (.field (.var "result") "") "sl_int64" (.field (.field (.var "result") "") "sl_ptr"))), (5, (.assignField (.field (.var "result") "") "sl_uint64" (.field (.field (.var "result") "") "sl_ptr"))), (2, .nop)] .nop) .nop) (.seq (.exprStmt (.call "advance" [(.var "it")])) (.seq (.switch (.call "_PySlot_get_dtype" [(.field (.var "result") "sl_id")]) [(0, .nop), (1, .nop), (3, .nop), (4, .nop), (5, .nop)] .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "result") "sl_id") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.field (.var "result") "sl_id") (.int 111))])) (.seq (.ifElse (.binop .and (.field (.var "it") "is_first_run") (.binop .lt (.call "handle_first_run" [(.var "it")]) (.int 0))) .nop .nop) (.ret (.binop .ne (.field (.var "result") "sl_id") (.int 0))))))))))))))))))) (.seq (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])) (.seq (.assignField (.field (.var "it") "current") "sl_id" (.int 65535)) (.ret (.int 1))))))))) }

def c_Python_slots_c__PySlotIterator_Next_L115_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_it : Nat),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; (((CVal.int 1)).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (s_1.2.fields o_it "current") "sl_id" (evalUnOp .neg (CVal.int 1))) (fieldVal (setFieldVal s_1.2 (s_1.2.fields o_it "current") "sl_id" (evalUnOp .neg (CVal.int 1))) ((setFieldVal s_1.2 (s_1.2.fields o_it "current") "sl_id" (evalUnOp .neg (CVal.int 1))).fields o_it "state") "") "slot") (CVal.int 0))).truthy = true → ((evalBinOp .eq ((setFieldVal s_1.2 (s_1.2.fields o_it "current") "sl_id" (evalUnOp .neg (CVal.int 1))).fields o_it "recursion_level") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_slots_c__PySlotIterator_Next_L115_fn (fuel + 2)) [(CVal.ptr o_it)] h = (CVal.int 0))))

theorem c_Python_slots_c__PySlotIterator_Next_L115_thm : c_Python_slots_c__PySlotIterator_Next_L115_spec := by unfold c_Python_slots_c__PySlotIterator_Next_L115_spec c_Python_slots_c__PySlotIterator_Next_L115_fn; c_wp_loop

/-- Mirror of `Python/slots.c:311-404` (`handle_first_run`). -/
def c_Python_slots_c_handle_first_run_L311_fn : CFunc :=
  { name := "handle_first_run"
    pyFile := "Python/slots.c"
    lineStart := 311
    lineEnd := 404
    params := ["it"]
    body := (.seq (.assignLocal "id" (.field (.field (.var "it") "current") "sl_id")) (.seq (.ifElse (.call "_PySlot_get_must_be_static" [(.var "id")]) (.ifElse (.binop .and (.unop .not (.binop .band (.field (.field (.var "it") "current") "sl_flags") (.int 2))) (.binop .eq (.field (.field (.var "it") "state") "slot_struct_kind") (.int 3))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "%s requires PySlot_STATIC"), (.call "_PySlot_GetName" [(.var "id")])])) (.ret (.unop .neg (.int 1)))) .nop) .nop) (.seq (.callAssign "null_handling" "_PySlot_get_null_handling" [(.var "id")]) (.seq (.ifElse (.binop .ne (.var "null_handling") (.int 0)) (.seq (.assignLocal "is_null" (.int 0)) (.seq (.switch (.call "_PySlot_get_dtype" [(.var "id")]) [(2, (.assignLocal "is_null" (.binop .eq (.field (.field (.field (.var "it") "current") "") "sl_ptr") (.int 0)))), (1, (.assignLocal "is_null" (.binop .eq (.field (.field (.field (.var "it") "current") "") "sl_func") (.int 0))))] .nop) (.ifElse (.var "is_null") (.seq (.ifElse (.binop .eq (.var "null_handling") (.int 2)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "NULL not allowed for slot %s"), (.call "_PySlot_GetName" [(.var "id")])])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .eq (.field (.index (.field (.var "it") "states") (.int 0)) "slot_struct_kind") (.int 3)) (.ifElse (.binop .lt (.call "PyErr_WarnFormat" [(.var "PyExc_DeprecationWarning"), (.int 1), (.str "NULL value in slot %s is deprecated"), (.call "_PySlot_GetName" [(.var "id")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop)) .nop))) .nop) (.seq (.callAssign "duplicate_handling" "_PySlot_get_duplicate_handling" [(.var "id")]) (.seq (.ifElse (.binop .ne (.var "duplicate_handling") (.int 0)) (.ifElse (.call "_PySlotIterator_SawSlot" [(.var "it"), (.var "id")]) (.seq (.ifElse (.binop .eq (.var "duplicate_handling") (.int 2)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "%s%s%s has multiple %s (%d) slots"), (.call "kind_name" [(.field (.var "it") "kind")]), (.ite (.field (.var "it") "name") (.str " ") (.str "")), (.ite (.field (.var "it") "name") (.field (.var "it") "name") (.str "")), (.call "_PySlot_GetName" [(.var "id")]), (.field (.field (.var "it") "current") "sl_id")])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.binop .eq (.field (.index (.field (.var "it") "states") (.int 0)) "slot_struct_kind") (.int 3)) (.ifElse (.binop .lt (.call "PyErr_WarnFormat" [(.var "PyExc_DeprecationWarning"), (.int 0), (.str "%s%s%s has multiple %s (%d) slots. This is deprecated."), (.call "kind_name" [(.field (.var "it") "kind")]), (.ite (.field (.var "it") "name") (.str " ") (.str "")), (.ite (.field (.var "it") "name") (.field (.var "it") "name") (.str "")), (.call "_PySlot_GetName" [(.var "id")])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop)) .nop) .nop) (.seq (.assignIndex (.field (.var "it") "seen") (.call "seen_index" [(.var "id")]) (.binop .bor (.index (.field (.var "it") "seen") (.call "seen_index" [(.var "id")])) (.call "seen_mask" [(.var "id")]))) (.ret (.int 0))))))))) }

def c_Python_slots_c_handle_first_run_L311_spec : Prop :=
  ∀ (h : CHeap) (o_it : Nat),
    (let s_1 := defaultCEnv "_PySlot_get_must_be_static" [(fieldVal h (h.fields o_it "current") "sl_id")] h; ((s_1.1).truthy = true → ((evalBinOp .and (evalUnOp .not (evalBinOp .band (fieldVal s_1.2 (s_1.2.fields o_it "current") "sl_flags") (CVal.int 2))) (evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_it "state") "slot_struct_kind") (CVal.int 3)))).truthy = true → ((callCFuncHeap c_Python_slots_c_handle_first_run_L311_fn [(CVal.ptr o_it)] h).exc.isSome = true ∧ callCFuncRet c_Python_slots_c_handle_first_run_L311_fn [(CVal.ptr o_it)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_slots_c_handle_first_run_L311_thm : c_Python_slots_c_handle_first_run_L311_spec := by unfold c_Python_slots_c_handle_first_run_L311_spec c_Python_slots_c_handle_first_run_L311_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:63-123` (`_PyCode_Quicken`). -/
def c_Python_specialize_c__PyCode_Quicken_L63_fn (fuel : Nat) : CFunc :=
  { name := "_PyCode_Quicken"
    pyFile := "Python/specialize.c"
    lineStart := 63
    lineEnd := 123
    params := ["instructions", "size", "enable_counters", "flags"]
    body := (.seq (.ifElse (.var "enable_counters") (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.callAssign "jump_counter" "initial_jump_backoff_counter" [(.unop .addr (.field (.var "interp") "opt_config"))]) (.seq (.callAssign "adaptive_counter" "adaptive_counter_warmup" []) (.callAssign "resume_counter" "initial_resume_backoff_counter" [(.unop .addr (.field (.var "interp") "opt_config"))]))))) (.seq (.callAssign "jump_counter" "initial_unreachable_backoff_counter" []) (.seq (.callAssign "adaptive_counter" "initial_unreachable_backoff_counter" []) (.callAssign "resume_counter" "initial_unreachable_backoff_counter" [])))) (.seq (.assignLocal "opcode" (.int 0)) (.seq (.assignLocal "oparg" (.int 0)) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .sub (.var "size") (.int 1))) (.seq (.seq (.assignLocal "opcode" (.field (.field (.index (.var "instructions") (.var "i")) "op") "code")) (.seq (.assignLocal "caches" (.index (.var "_PyOpcode_Caches") (.var "opcode"))) (.seq (.assignLocal "oparg" (.binop .bor (.binop .shl (.var "oparg") (.int 8)) (.field (.field (.index (.var "instructions") (.var "i")) "op") "arg"))) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 70)) (.exprStmt (.call "fixup_getiter" [(.unop .addr (.index (.var "instructions") (.var "i"))), (.var "flags")])) .nop) (.seq (.ifElse (.var "caches") (.seq (.switch (.var "opcode") [(74, (.assignField (.index (.var "instructions") (.binop .add (.var "i") (.int 1))) "counter" (.var "jump_counter"))), (128, (.assignField (.index (.var "instructions") (.binop .add (.var "i") (.int 1))) "counter" (.var "resume_counter"))), (99, .nop)] (.assignField (.index (.var "instructions") (.binop .add (.var "i") (.int 1))) "counter" (.var "adaptive_counter"))) (.assignLocal "i" (.binop .add (.var "i") (.var "caches")))) .nop) (.ifElse (.binop .ne (.var "opcode") (.int 67)) (.assignLocal "oparg" (.int 0)) .nop)))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) }

def c_Python_specialize_c__PyCode_Quicken_L63_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_instructions : Nat) (a_size : CVal) (a_enable_counters : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "initial_jump_backoff_counter" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "opt_config"))] s_1.2; let s_3 := defaultCEnv "adaptive_counter_warmup" [] s_2.2; let s_4 := defaultCEnv "initial_resume_backoff_counter" [(evalUnOp .addr (fieldVal s_3.2 (fieldVal s_1.2 s_1.1 "interp") "opt_config"))] s_3.2; ((a_enable_counters).truthy = true → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub a_size (CVal.int 1)))).truthy = false → ((callCFuncHeap (c_Python_specialize_c__PyCode_Quicken_L63_fn (fuel + 2)) [(CVal.ptr o_instructions), a_size, a_enable_counters, a_flags] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_specialize_c__PyCode_Quicken_L63_fn (fuel + 2)) [(CVal.ptr o_instructions), a_size, a_enable_counters, a_flags] h).exc = (s_4.2).exc)))

theorem c_Python_specialize_c__PyCode_Quicken_L63_thm : c_Python_specialize_c__PyCode_Quicken_L63_spec := by unfold c_Python_specialize_c__PyCode_Quicken_L63_spec c_Python_specialize_c__PyCode_Quicken_L63_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:509-548` (`classify_descriptor`). -/
def c_Python_specialize_c_classify_descriptor_L509_fn : CFunc :=
  { name := "classify_descriptor"
    pyFile := "Python/specialize.c"
    lineStart := 509
    lineEnd := 548
    params := ["descriptor", "has_getattr"]
    body := (.seq (.ifElse (.binop .eq (.var "descriptor") (.int 0)) (.ret (.int 10)) .nop) (.seq (.callAssign "desc_cls" "__cwp_Py_TYPE" [(.var "descriptor")]) (.seq (.ifElse (.unop .not (.binop .band (.field (.var "desc_cls") "tp_flags") (.binop .shl (.int 1) (.int 8)))) (.ret (.int 9)) .nop) (.seq (.ifElse (.field (.var "desc_cls") "tp_descr_set") (.seq (.ifElse (.binop .eq (.var "desc_cls") (.unop .addr (.var "PyMemberDescr_Type"))) (.seq (.assignLocal "member" (.var "descriptor")) (.seq (.assignLocal "dmem" (.field (.var "member") "d_member")) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "dmem") "type") (.int 16)) (.binop .eq (.field (.var "dmem") "type") (.int 6))) (.ret (.int 3)) .nop) (.ret (.int 4))))) .nop) (.seq (.ifElse (.binop .eq (.var "desc_cls") (.unop .addr (.var "PyProperty_Type"))) (.ret (.ite (.var "has_getattr") (.int 12) (.int 2))) .nop) (.ret (.int 0)))) .nop) (.seq (.ifElse (.field (.var "desc_cls") "tp_descr_get") (.seq (.ifElse (.binop .band (.field (.var "desc_cls") "tp_flags") (.binop .shl (.int 1) (.int 17))) (.ret (.int 1)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "descriptor"), (.unop .addr (.var "PyClassMethodDescr_Type"))]) (.ret (.int 6)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "descriptor"), (.unop .addr (.var "PyClassMethod_Type"))]) (.ret (.int 7)) .nop) (.ret (.int 5))))) .nop) (.ret (.int 8))))))) }

def c_Python_specialize_c_classify_descriptor_L509_spec : Prop :=
  ∀ (h : CHeap) (o_descriptor : Nat) (a_has_getattr : CVal),
    (((evalBinOp .eq (CVal.ptr o_descriptor) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_classify_descriptor_L509_fn [(CVal.ptr o_descriptor), a_has_getattr] h = (CVal.int 10))) ∧
    (((evalBinOp .eq (CVal.ptr o_descriptor) (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .band (fieldVal h (h.fields o_descriptor "__type__") "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 8))))).truthy = true → (callCFuncRet c_Python_specialize_c_classify_descriptor_L509_fn [(CVal.ptr o_descriptor), a_has_getattr] h = (CVal.int 9))) ∧
    (((evalBinOp .eq (CVal.ptr o_descriptor) (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .band (fieldVal h (h.fields o_descriptor "__type__") "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 8))))).truthy = false → ((fieldVal h (h.fields o_descriptor "__type__") "tp_descr_set")).truthy = true → ((evalBinOp .eq (h.fields o_descriptor "__type__") (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq (h.fields o_descriptor "__type__") (evalUnOp .addr CVal.null))).truthy = false → (callCFuncRet c_Python_specialize_c_classify_descriptor_L509_fn [(CVal.ptr o_descriptor), a_has_getattr] h = (CVal.int 0)))

theorem c_Python_specialize_c_classify_descriptor_L509_thm : c_Python_specialize_c_classify_descriptor_L509_spec := by unfold c_Python_specialize_c_classify_descriptor_L509_spec c_Python_specialize_c_classify_descriptor_L509_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:558-615` (`analyze_descriptor_load`). -/
def c_Python_specialize_c_analyze_descriptor_load_L558_fn : CFunc :=
  { name := "analyze_descriptor_load"
    pyFile := "Python/specialize.c"
    lineStart := 558
    lineEnd := 615
    params := ["type", "name", "descr", "tp_version"]
    body := (.seq (.assignLocal "has_getattr" (.int 0)) (.seq (.assignLocal "have_ga_version" (.int 0)) (.seq (.assignLocal "getattro_slot" (.field (.var "type") "tp_getattro")) (.seq (.ifElse (.binop .eq (.var "getattro_slot") (.var "PyObject_GenericGetAttr")) (.assignLocal "has_getattr" (.int 0)) (.ifElse (.binop .or (.binop .eq (.var "getattro_slot") (.var "_Py_slot_tp_getattr_hook")) (.binop .eq (.var "getattro_slot") (.var "_Py_slot_tp_getattro"))) (.seq (.callAssign "getattribute" "_PyType_LookupRefAndVersion" [(.var "type"), (.unop .addr (.opaque "_Py_ID:__getattribute__" [])), (.unop .addr (.var "ga_version"))]) (.seq (.assignLocal "have_ga_version" (.int 1)) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "has_custom_getattribute" (.binop .and (.binop .ne (.var "getattribute") (.int 0)) (.binop .ne (.var "getattribute") (.field (.field (.var "interp") "callable_cache") "object__getattribute__")))) (.seq (.callAssign "getattr" "_PyType_Lookup" [(.var "type"), (.unop .addr (.opaque "_Py_ID:__getattr__" []))]) (.seq (.assignLocal "has_getattr" (.binop .ne (.var "getattr") (.int 0))) (.seq (.ifElse (.var "has_custom_getattribute") (.seq (.ifElse (.binop .and (.unop .not (.var "has_getattr")) (.call "__cwp_Py_IS_TYPE" [(.var "getattribute"), (.unop .addr (.var "PyFunction_Type"))])) (.seq (.exprStmt (.var "getattribute")) (.seq (.exprStmt (.var "ga_version")) (.ret (.int 13)))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "getattribute")])) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.var "ga_version")) (.ret (.int 12)))))) .nop) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "getattribute")]))))))))) (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.field (.var "type") "tp_version_tag")) (.ret (.int 12)))))) (.seq (.callAssign "descriptor" "_PyType_LookupRefAndVersion" [(.var "type"), (.var "name"), (.unop .addr (.var "descr_version"))]) (.seq (.exprStmt (.var "descriptor")) (.seq (.exprStmt (.ite (.var "have_ga_version") (.var "ga_version") (.var "descr_version"))) (.seq (.ifElse (.call "descriptor_is_class" [(.var "descriptor"), (.var "name")]) (.ret (.int 11)) .nop) (.ret (.call "classify_descriptor" [(.var "descriptor"), (.var "has_getattr")])))))))))) }

def c_Python_specialize_c_analyze_descriptor_load_L558_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat) (a_name : CVal) (a_descr : CVal) (a_tp_version : CVal),
    (((evalBinOp .eq (h.fields o_type "tp_getattro") CVal.null)).truthy = false → ((evalBinOp .or (evalBinOp .eq (h.fields o_type "tp_getattro") CVal.null) (evalBinOp .eq (h.fields o_type "tp_getattro") CVal.null))).truthy = false → (callCFuncRet c_Python_specialize_c_analyze_descriptor_load_L558_fn [(CVal.ptr o_type), a_name, a_descr, a_tp_version] h = (CVal.int 12))) ∧
    (let s_1 := defaultCEnv "_PyType_LookupRefAndVersion" [(CVal.ptr o_type), a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "descriptor_is_class" [s_1.1, a_name] (if ((CVal.int 0)).truthy then (CVal.null, s_1.2) else (CVal.null, s_1.2)).2; (((evalBinOp .eq (h.fields o_type "tp_getattro") CVal.null)).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Python_specialize_c_analyze_descriptor_load_L558_fn [(CVal.ptr o_type), a_name, a_descr, a_tp_version] h = (CVal.int 11))))

theorem c_Python_specialize_c_analyze_descriptor_load_L558_thm : c_Python_specialize_c_analyze_descriptor_load_L558_spec := by unfold c_Python_specialize_c_analyze_descriptor_load_L558_spec c_Python_specialize_c_analyze_descriptor_load_L558_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:696-743` (`specialize_dict_access`). -/
def c_Python_specialize_c_specialize_dict_access_L696_fn : CFunc :=
  { name := "specialize_dict_access"
    pyFile := "Python/specialize.c"
    lineStart := 696
    lineEnd := 743
    params := ["owner", "instr", "type", "kind", "name", "tp_version", "base_op", "values_op", "hint_op"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .or (.binop .or (.binop .or (.binop .eq (.var "kind") (.int 5)) (.binop .eq (.var "kind") (.int 8))) (.binop .eq (.var "kind") (.int 10))) (.binop .eq (.var "kind") (.int 6))) (.binop .eq (.var "kind") (.int 7))) (.binop .eq (.var "kind") (.int 1)))])) (.seq (.ifElse (.binop .eq (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 4))) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .and (.binop .and (.binop .band (.field (.var "type") "tp_flags") (.binop .shl (.int 1) (.int 2))) (.field (.call "_PyObject_InlineValues" [(.var "owner")]) "valid")) (.unop .not (.binop .and (.binop .eq (.var "base_op") (.int 109)) (.binop .ne (.call "_PyObject_GetManagedDict" [(.var "owner")]) (.int 0))))) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "owner")])) (.seq (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "owner")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.callAssign "res" "specialize_dict_access_inline" [(.var "owner"), (.var "instr"), (.var "type"), (.var "name"), (.var "tp_version"), (.var "base_op"), (.var "values_op")]) (.assignLocal "res" (.int 0))) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "res")))))) (.seq (.callAssign "dict" "_PyObject_GetManagedDict" [(.var "owner")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "dict") (.int 0)) (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "dict"), (.unop .addr (.var "PyDict_Type"))]))) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "dict")])) (.seq (.callAssign "res" "specialize_dict_access_hint" [(.var "dict"), (.var "instr"), (.var "type"), (.var "name"), (.var "tp_version"), (.var "base_op"), (.var "hint_op")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "res")))))))))) }

def c_Python_specialize_c_specialize_dict_access_L696_spec : Prop :=
  ∀ (h : CHeap) (a_owner : CVal) (a_instr : CVal) (o_type : Nat) (a_kind : CVal) (a_name : CVal) (a_tp_version : CVal) (a_base_op : CVal) (a_values_op : CVal) (a_hint_op : CVal),
    (((evalBinOp .eq (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4))) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_dict_access_L696_fn [a_owner, a_instr, (CVal.ptr o_type), a_kind, a_name, a_tp_version, a_base_op, a_values_op, a_hint_op] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyObject_InlineValues" [a_owner] h; let s_2 := defaultCEnv "_PyObject_GetManagedDict" [a_owner] s_1.2; let s_3 := defaultCEnv "_PyObject_GetManagedDict" [a_owner] s_2.2; (((evalBinOp .eq (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 4))) (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .band (h.fields o_type "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 2))) (fieldVal s_1.2 s_1.1 "valid")) (evalUnOp .not (evalBinOp .and (evalBinOp .eq a_base_op (CVal.int 109)) (evalBinOp .ne s_2.1 (CVal.int 0)))))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_specialize_c_specialize_dict_access_L696_fn [a_owner, a_instr, (CVal.ptr o_type), a_kind, a_name, a_tp_version, a_base_op, a_values_op, a_hint_op] h = (CVal.int 0))))

theorem c_Python_specialize_c_specialize_dict_access_L696_thm : c_Python_specialize_c_specialize_dict_access_L696_spec := by unfold c_Python_specialize_c_specialize_dict_access_L696_spec c_Python_specialize_c_specialize_dict_access_L696_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:788-977` (`do_specialize_instance_load_attr`). -/
def c_Python_specialize_c_do_specialize_instance_load_attr_L788_fn : CFunc :=
  { name := "do_specialize_instance_load_attr"
    pyFile := "Python/specialize.c"
    lineStart := 788
    lineEnd := 977
    params := ["owner", "instr", "name", "shadow", "shared_keys_version", "kind", "descr", "tp_version"]
    body := (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.callAssign "type" "__cwp_Py_TYPE" [(.var "owner")]) (.seq (.ifElse (.binop .eq (.var "tp_version") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "oparg" (.field (.field (.var "instr") "op") "arg")) (.seq (.switch (.var "kind") [(0, (.ret (.unop .neg (.int 1)))), (1, (.seq (.ifElse (.var "shadow") .nop .nop) (.seq (.ifElse (.binop .band (.var "oparg") (.int 1)) (.ifElse (.call "specialize_attr_loadclassattr" [(.var "owner"), (.var "instr"), (.var "name"), (.var "descr"), (.var "tp_version"), (.var "kind"), (.int 1)]) (.ret (.int 0)) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.unop .neg (.int 1)))))), (2, (.seq (.assignLocal "lm_cache" (.binop .add (.var "instr") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "__cwp_Py_TYPE" [(.var "descr")]) (.unop .addr (.var "PyProperty_Type")))])) (.seq (.assignLocal "fget" (.field (.var "descr") "prop_get")) (.seq (.ifElse (.binop .eq (.var "fget") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "fget"), (.unop .addr (.var "PyFunction_Type"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "function_check_args" [(.var "fget"), (.int 1), (.int 79)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .band (.var "oparg") (.int 1)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "_PyInterpreterState_IsSpecializationEnabled" [(.call "_PyInterpreterState_GET" [])])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "func_version" "function_get_version" [(.var "fget"), (.int 79)]) (.seq (.ifElse (.binop .eq (.var "func_version") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tp_version") (.int 0))])) (.seq (.exprStmt (.call "write_u32" [(.field (.var "lm_cache") "type_version"), (.var "tp_version")])) (.seq (.exprStmt (.call "write_u32" [(.field (.field (.var "lm_cache") "") "keys_version"), (.var "func_version")])) (.seq (.exprStmt (.call "write_ptr" [(.field (.var "lm_cache") "descr"), (.var "fget")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 193)])) (.ret (.int 0)))))))))))))))))), (3, (.seq (.assignLocal "member" (.var "descr")) (.seq (.assignLocal "dmem" (.field (.var "member") "d_member")) (.seq (.assignLocal "offset" (.field (.var "dmem") "offset")) (.seq (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "owner"), (.field (.field (.var "member") "d_common") "d_type")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .band (.field (.var "dmem") "flags") (.binop .shl (.int 1) (.int 4))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .band (.field (.var "dmem") "flags") (.binop .shl (.int 1) (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "offset") (.var "offset")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "dmem") "type") (.int 16)) (.binop .eq (.field (.var "dmem") "type") (.int 6)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.var "offset") (.int 0))])) (.seq (.assignField (.var "cache") "index" (.var "offset")) (.seq (.exprStmt (.call "write_u32" [(.field (.var "cache") "version"), (.var "tp_version")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 194)])) (.ret (.int 0))))))))))))))), (11, (.seq (.assignLocal "offset" (.opaque "OffsetOfExpr" [])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "offset") (.var "offset"))])) (.seq (.assignField (.var "cache") "index" (.var "offset")) (.seq (.exprStmt (.call "write_u32" [(.field (.var "cache") "version"), (.var "tp_version")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 194)])) (.ret (.int 0)))))))), (4, (.ret (.unop .neg (.int 1)))), (9, (.ret (.unop .neg (.int 1)))), (12, (.ret (.unop .neg (.int 1)))), (13, (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "descr"), (.unop .addr (.var "PyFunction_Type"))])])) (.seq (.assignLocal "lm_cache" (.binop .add (.var "instr") (.int 1))) (.seq (.ifElse (.unop .not (.call "function_check_args" [(.var "descr"), (.int 2), (.int 79)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .band (.var "oparg") (.int 1)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "version" "function_get_version" [(.var "descr"), (.int 79)]) (.seq (.ifElse (.binop .eq (.var "version") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "_PyInterpreterState_IsSpecializationEnabled" [(.call "_PyInterpreterState_GET" [])])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "write_u32" [(.field (.field (.var "lm_cache") "") "keys_version"), (.var "version")])) (.seq (.exprStmt (.call "write_ptr" [(.field (.var "lm_cache") "descr"), (.var "descr")])) (.seq (.exprStmt (.call "write_u32" [(.field (.var "lm_cache") "type_version"), (.var "tp_version")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 185)])) (.ret (.int 0)))))))))))))), (6, (.ret (.unop .neg (.int 1)))), (8, (.seq (.ifElse (.var "shadow") .nop .nop) (.seq (.ifElse (.binop .eq (.binop .band (.var "oparg") (.int 1)) (.int 0)) (.ifElse (.call "specialize_attr_loadclassattr" [(.var "owner"), (.var "instr"), (.var "name"), (.var "descr"), (.var "tp_version"), (.var "kind"), (.int 0)]) (.ret (.int 0)) .nop) .nop) (.ret (.unop .neg (.int 1)))))), (10, (.seq (.ifElse (.var "shadow") .nop .nop) (.seq (.exprStmt (.call "set_counter" [(.binop .add (.var "instr") (.int 1)), (.call "adaptive_counter_cooldown" [])])) (.ret (.int 0)))))] .nop) (.seq (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])) (.seq (.ifElse (.call "specialize_dict_access" [(.var "owner"), (.var "instr"), (.var "type"), (.var "kind"), (.var "name"), (.var "tp_version"), (.int 79)]) (.ret (.int 0)) .nop) (.ret (.unop .neg (.int 1)))))))))) }

def c_Python_specialize_c_do_specialize_instance_load_attr_L788_spec : Prop :=
  ∀ (h : CHeap) (o_owner : Nat) (o_instr : Nat) (a_name : CVal) (a_shadow : CVal) (a_shared_keys_version : CVal) (i_kind : Int) (o_descr : Nat) (a_tp_version : CVal),
    (((evalBinOp .eq a_tp_version (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_do_specialize_instance_load_attr_L788_fn [(CVal.ptr o_owner), (CVal.ptr o_instr), a_name, a_shadow, a_shared_keys_version, (CVal.int i_kind), (CVal.ptr o_descr), a_tp_version] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_tp_version (CVal.int 0))).truthy = false → i_kind = 0 → (callCFuncRet c_Python_specialize_c_do_specialize_instance_load_attr_L788_fn [(CVal.ptr o_owner), (CVal.ptr o_instr), a_name, a_shadow, a_shared_keys_version, (CVal.int i_kind), (CVal.ptr o_descr), a_tp_version] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq a_tp_version (CVal.int 0))).truthy = false → i_kind = 1 → (a_shadow).truthy = true → ((evalBinOp .band (fieldVal h (h.fields o_instr "op") "arg") (CVal.int 1))).truthy = false → (callCFuncRet c_Python_specialize_c_do_specialize_instance_load_attr_L788_fn [(CVal.ptr o_owner), (CVal.ptr o_instr), a_name, a_shadow, a_shared_keys_version, (CVal.int i_kind), (CVal.ptr o_descr), a_tp_version] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Python_specialize_c_do_specialize_instance_load_attr_L788_thm : c_Python_specialize_c_do_specialize_instance_load_attr_L788_spec := by unfold c_Python_specialize_c_do_specialize_instance_load_attr_L788_spec c_Python_specialize_c_do_specialize_instance_load_attr_L788_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1131-1163` (`load_attr_fail_kind`). -/
def c_Python_specialize_c_load_attr_fail_kind_L1131_fn : CFunc :=
  { name := "load_attr_fail_kind"
    pyFile := "Python/specialize.c"
    lineStart := 1131
    lineEnd := 1163
    params := ["kind"]
    body := (.seq (.switch (.var "kind") [(0, (.ret (.int 9))), (1, (.ret (.int 12))), (2, (.ret (.int 14))), (3, (.ret (.int 24))), (4, (.ret (.int 15))), (11, (.ret (.int 0))), (9, (.ret (.int 13))), (12, .nop), (6, (.ret (.int 22))), (7, (.ret (.int 23))), (5, (.ret (.int 10))), (8, (.ret (.int 11))), (10, (.ret (.int 26)))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_specialize_c_load_attr_fail_kind_L1131_spec : Prop :=
  ∀ (h : CHeap) (i_kind : Int),
    (i_kind = 0 → (callCFuncRet c_Python_specialize_c_load_attr_fail_kind_L1131_fn [(CVal.int i_kind)] h = (CVal.int 9))) ∧
    (i_kind = 1 → (callCFuncRet c_Python_specialize_c_load_attr_fail_kind_L1131_fn [(CVal.int i_kind)] h = (CVal.int 12))) ∧
    (i_kind = 2 → (callCFuncRet c_Python_specialize_c_load_attr_fail_kind_L1131_fn [(CVal.int i_kind)] h = (CVal.int 14))) ∧
    (i_kind = 3 → (callCFuncRet c_Python_specialize_c_load_attr_fail_kind_L1131_fn [(CVal.int i_kind)] h = (CVal.int 24)))

theorem c_Python_specialize_c_load_attr_fail_kind_L1131_thm : c_Python_specialize_c_load_attr_fail_kind_L1131_spec := by unfold c_Python_specialize_c_load_attr_fail_kind_L1131_spec c_Python_specialize_c_load_attr_fail_kind_L1131_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1260-1344` (`specialize_attr_loadclassattr`). -/
def c_Python_specialize_c_specialize_attr_loadclassattr_L1260_fn : CFunc :=
  { name := "specialize_attr_loadclassattr"
    pyFile := "Python/specialize.c"
    lineStart := 1260
    lineEnd := 1344
    params := ["owner", "instr", "name", "descr", "tp_version", "kind", "is_method", "shared_keys_version"]
    body := (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.callAssign "owner_cls" "__cwp_Py_TYPE" [(.var "owner")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "descr") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .and (.var "is_method") (.binop .eq (.var "kind") (.int 1))) (.binop .and (.unop .not (.var "is_method")) (.binop .eq (.var "kind") (.int 8))))])) (.seq (.callAssign "tp_flags" "PyType_GetFlags" [(.var "owner_cls")]) (.seq (.ifElse (.binop .band (.var "tp_flags") (.binop .shl (.int 1) (.int 2))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.call "_PyDictKeys_StringLookup" [(.field (.var "owner_cls") "ht_cached_keys"), (.var "name")]) (.int 0))])) (.seq (.ifElse (.binop .eq (.var "shared_keys_version") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "write_u32" [(.field (.field (.var "cache") "") "keys_version"), (.var "shared_keys_version")])) (.exprStmt (.call "specialize" [(.var "instr"), (.ite (.var "is_method") (.int 189) (.int 192))]))))) (.seq (.ifElse (.binop .band (.var "tp_flags") (.binop .shl (.int 1) (.int 4))) (.assignLocal "dictoffset" (.binop .mul (.opaque "sizeof_PyObject__" []) (.unop .neg (.int 3)))) (.seq (.assignLocal "dictoffset" (.field (.var "owner_cls") "tp_dictoffset")) (.ifElse (.binop .or (.binop .lt (.var "dictoffset") (.int 0)) (.binop .gt (.var "dictoffset") (.binop .add (.int 32767) (.binop .mul (.opaque "sizeof_PyObject__" []) (.unop .neg (.int 3)))))) (.ret (.int 0)) .nop))) (.ifElse (.binop .eq (.var "dictoffset") (.int 0)) (.exprStmt (.call "specialize" [(.var "instr"), (.ite (.var "is_method") (.int 188) (.int 191))])) (.ifElse (.var "is_method") (.seq (.assignLocal "addr" (.binop .add (.var "owner") (.var "dictoffset"))) (.seq (.assignLocal "dict" (.unop .deref (.var "addr"))) (.seq (.ifElse (.var "dict") (.ret (.int 0)) .nop) (.seq (.assignLocal "dictoffset" (.binop .sub (.var "dictoffset") (.binop .mul (.opaque "sizeof_PyObject__" []) (.unop .neg (.int 3))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "dictoffset") (.var "dictoffset"))])) (.seq (.assignField (.field (.var "cache") "") "dict_offset" (.var "dictoffset")) (.exprStmt (.call "specialize" [(.var "instr"), (.int 187)])))))))) (.ret (.int 0)))))) (.seq (.exprStmt (.call "write_u32" [(.field (.var "cache") "type_version"), (.var "tp_version")])) (.seq (.exprStmt (.call "write_ptr" [(.field (.var "cache") "descr"), (.var "descr")])) (.ret (.int 1)))))))))) }

def c_Python_specialize_c_specialize_attr_loadclassattr_L1260_spec : Prop :=
  ∀ (h : CHeap) (a_owner : CVal) (a_instr : CVal) (a_name : CVal) (a_descr : CVal) (a_tp_version : CVal) (a_kind : CVal) (a_is_method : CVal) (a_shared_keys_version : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_owner] h; let s_2 := defaultCEnv "PyType_GetFlags" [s_1.1] s_1.2; (((evalBinOp .band s_2.1 (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → ((evalBinOp .eq a_shared_keys_version (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_attr_loadclassattr_L1260_fn [a_owner, a_instr, a_name, a_descr, a_tp_version, a_kind, a_is_method, a_shared_keys_version] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [a_owner] h; let s_2 := defaultCEnv "PyType_GetFlags" [s_1.1] s_1.2; (((evalBinOp .band s_2.1 (evalBinOp .shl (CVal.int 1) (CVal.int 2)))).truthy = true → ((evalBinOp .eq a_shared_keys_version (CVal.int 0))).truthy = false → (callCFuncRet c_Python_specialize_c_specialize_attr_loadclassattr_L1260_fn [a_owner, a_instr, a_name, a_descr, a_tp_version, a_kind, a_is_method, a_shared_keys_version] h = (CVal.int 1))))

theorem c_Python_specialize_c_specialize_attr_loadclassattr_L1260_thm : c_Python_specialize_c_specialize_attr_loadclassattr_L1260_spec := by unfold c_Python_specialize_c_specialize_attr_loadclassattr_L1260_spec c_Python_specialize_c_specialize_attr_loadclassattr_L1260_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1347-1451` (`specialize_load_global_lock_held`). -/
def c_Python_specialize_c_specialize_load_global_lock_held_L1347_fn : CFunc :=
  { name := "specialize_load_global_lock_held"
    pyFile := "Python/specialize.c"
    lineStart := 1347
    lineEnd := 1451
    params := ["globals", "builtins", "instr", "name"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 91)) (.binop .div (.opaque "sizeof__PyLoadGlobalCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "name"), (.unop .addr (.var "PyUnicode_Type"))])])) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "globals"), (.unop .addr (.var "PyDict_Type"))])) .nop .nop) (.seq (.assignLocal "globals_keys" (.field (.var "globals") "ma_keys")) (.seq (.ifElse (.binop .ne (.field (.var "globals_keys") "dk_kind") (.int 1)) .nop .nop) (.seq (.callAssign "index" "_PyDict_LookupIndexAndValue" [(.var "globals"), (.var "name"), (.unop .addr (.var "value"))]) (.seq (.ifElse (.binop .eq (.var "index") (.unop .neg (.int 3))) .nop .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyLazyImport_Type"))])) .nop .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .ne (.var "index") (.unop .neg (.int 1))) (.seq (.ifElse (.binop .ne (.var "index") (.var "index")) .nop .nop) (.seq (.callAssign "keys_version" "_PyDict_GetKeysVersionForCurrentState" [(.var "interp"), (.var "globals")]) (.seq (.ifElse (.binop .eq (.var "keys_version") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .ne (.var "keys_version") (.var "keys_version")) .nop .nop) (.seq (.exprStmt (.call "PyDict_Watch" [(.int 2), (.var "globals")])) (.seq (.assignField (.var "cache") "index" (.var "index")) (.seq (.assignField (.var "cache") "module_keys_version" (.var "keys_version")) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 197)])) (.ret .void))))))))) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "builtins"), (.unop .addr (.var "PyDict_Type"))])) .nop .nop) (.seq (.assignLocal "builtin_keys" (.field (.var "builtins") "ma_keys")) (.seq (.ifElse (.binop .ne (.field (.var "builtin_keys") "dk_kind") (.int 1)) .nop .nop) (.seq (.callAssign "index" "_PyDict_LookupIndexAndValue" [(.var "builtins"), (.var "name"), (.unop .addr (.var "value"))]) (.seq (.ifElse (.binop .eq (.var "index") (.unop .neg (.int 3))) .nop .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyLazyImport_Type"))])) .nop .nop) (.seq (.ifElse (.binop .ne (.var "index") (.var "index")) .nop .nop) (.seq (.callAssign "globals_version" "_PyDict_GetKeysVersionForCurrentState" [(.var "interp"), (.var "globals")]) (.seq (.ifElse (.binop .eq (.var "globals_version") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .ne (.var "globals_version") (.var "globals_version")) .nop .nop) (.seq (.exprStmt (.call "PyDict_Watch" [(.int 2), (.var "globals")])) (.seq (.callAssign "builtins_version" "_PyDict_GetKeysVersionForCurrentState" [(.var "interp"), (.var "builtins")]) (.seq (.ifElse (.binop .eq (.var "builtins_version") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .gt (.var "builtins_version") (.int 65535)) .nop .nop) (.seq (.exprStmt (.call "PyDict_Watch" [(.int 2), (.var "builtins")])) (.seq (.assignField (.var "cache") "index" (.var "index")) (.seq (.assignField (.var "cache") "module_keys_version" (.var "globals_version")) (.seq (.assignField (.var "cache") "builtin_keys_version" (.var "builtins_version")) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 196)])) (.seq (.ret .void) (.exprStmt (.call "unspecialize" [(.var "instr")])))))))))))))))))))))))))))))))))) }

def c_Python_specialize_c_specialize_load_global_lock_held_L1347_spec : Prop :=
  ∀ (h : CHeap) (o_globals : Nat) (o_builtins : Nat) (a_instr : CVal) (o_name : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_name), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_globals), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyDict_LookupIndexAndValue" [(CVal.ptr o_globals), (CVal.ptr o_name), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [CVal.null, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "_PyInterpreterState_GET" [] s_4.2; let s_6 := defaultCEnv "_PyDict_GetKeysVersionForCurrentState" [s_5.1, (CVal.ptr o_globals)] s_5.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 (s_2.2.fields o_globals "ma_keys") "dk_kind") (CVal.int 1))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 3)))).truthy = true → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_4.1)).truthy = true → ((evalBinOp .ne s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .ne s_3.1 s_3.1)).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_6.1 s_6.1)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_load_global_lock_held_L1347_fn [(CVal.ptr o_globals), (CVal.ptr o_builtins), a_instr, (CVal.ptr o_name)] h = CVal.void)))

theorem c_Python_specialize_c_specialize_load_global_lock_held_L1347_thm : c_Python_specialize_c_specialize_load_global_lock_held_L1347_spec := by unfold c_Python_specialize_c_specialize_load_global_lock_held_L1347_spec c_Python_specialize_c_specialize_load_global_lock_held_L1347_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1518-1578` (`store_subscr_fail_kind`). -/
def c_Python_specialize_c_store_subscr_fail_kind_L1518_fn : CFunc :=
  { name := "store_subscr_fail_kind"
    pyFile := "Python/specialize.c"
    lineStart := 1518
    lineEnd := 1578
    params := ["container", "sub"]
    body := (.seq (.callAssign "container_type" "__cwp_Py_TYPE" [(.var "container")]) (.seq (.assignLocal "as_mapping" (.field (.var "container_type") "tp_as_mapping")) (.seq (.ifElse (.binop .and (.var "as_mapping") (.binop .eq (.field (.var "as_mapping") "mp_ass_subscript") (.field (.field (.var "PyDict_Type") "tp_as_mapping") "mp_ass_subscript"))) (.ret (.int 22)) .nop) (.seq (.ifElse (.call "PyObject_CheckBuffer" [(.var "container")]) (.seq (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyLong_Type"))]) (.unop .not (.call "_PyLong_IsNonNegativeCompact" [(.var "sub")]))) (.ret (.int 4)) (.ifElse (.binop .eq (.call "strcmp" [(.field (.var "container_type") "tp_name"), (.str "array.array")]) (.int 0)) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyLong_Type"))]) (.ret (.int 9)) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PySlice_Type"))]) (.ret (.int 10)) (.ret (.int 0)))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "container"), (.unop .addr (.var "PyByteArray_Type"))]) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyLong_Type"))]) (.ret (.int 18)) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PySlice_Type"))]) (.ret (.int 19)) (.ret (.int 0)))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyLong_Type"))]) (.ret (.int 12)) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PySlice_Type"))]) (.ret (.int 13)) (.ret (.int 0))))))) (.ret (.int 0))) .nop) (.seq (.callAssign "descriptor" "_PyType_Lookup" [(.var "container_type"), (.unop .addr (.opaque "_Py_ID:__setitem__" []))]) (.seq (.ifElse (.binop .and (.var "descriptor") (.binop .eq (.call "__cwp_Py_TYPE" [(.var "descriptor")]) (.unop .addr (.var "PyFunction_Type")))) (.seq (.assignLocal "func" (.var "descriptor")) (.seq (.assignLocal "code" (.field (.var "func") "func_code")) (.seq (.callAssign "kind" "function_kind" [(.var "code")]) (.ifElse (.binop .eq (.var "kind") (.int 0)) (.ret (.int 20)) (.ret (.int 21)))))) .nop) (.ret (.int 0)))))))) }

def c_Python_specialize_c_store_subscr_fail_kind_L1518_spec : Prop :=
  ∀ (h : CHeap) (o_container : Nat) (o_sub : Nat),
    (((evalBinOp .and (fieldVal h (h.fields o_container "__type__") "tp_as_mapping") (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_container "__type__") "tp_as_mapping") "mp_ass_subscript") (fieldVal h (fieldVal h CVal.null "tp_as_mapping") "mp_ass_subscript")))).truthy = true → (callCFuncRet c_Python_specialize_c_store_subscr_fail_kind_L1518_fn [(CVal.ptr o_container), (CVal.ptr o_sub)] h = (CVal.int 22))) ∧
    (let s_1 := defaultCEnv "PyObject_CheckBuffer" [(CVal.ptr o_container)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_sub), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyLong_IsNonNegativeCompact" [(CVal.ptr o_sub)] s_2.2; (((evalBinOp .and (fieldVal h (h.fields o_container "__type__") "tp_as_mapping") (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_container "__type__") "tp_as_mapping") "mp_ass_subscript") (fieldVal h (fieldVal h CVal.null "tp_as_mapping") "mp_ass_subscript")))).truthy = false → (s_1.1).truthy = true → ((evalBinOp .and s_2.1 (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Python_specialize_c_store_subscr_fail_kind_L1518_fn [(CVal.ptr o_container), (CVal.ptr o_sub)] h = (CVal.int 4))))

theorem c_Python_specialize_c_store_subscr_fail_kind_L1518_thm : c_Python_specialize_c_store_subscr_fail_kind_L1518_spec := by unfold c_Python_specialize_c_store_subscr_fail_kind_L1518_spec c_Python_specialize_c_store_subscr_fail_kind_L1518_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1582-1622` (`_Py_Specialize_StoreSubscr`). -/
def c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_fn : CFunc :=
  { name := "_Py_Specialize_StoreSubscr"
    pyFile := "Python/specialize.c"
    lineStart := 1582
    lineEnd := 1622
    params := ["container_st", "sub_st", "instr"]
    body := (.seq (.callAssign "container" "PyStackRef_AsPyObjectBorrow" [(.var "container_st")]) (.seq (.callAssign "sub" "PyStackRef_AsPyObjectBorrow" [(.var "sub_st")]) (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.callAssign "container_type" "__cwp_Py_TYPE" [(.var "container")]) (.seq (.ifElse (.binop .eq (.var "container_type") (.unop .addr (.var "PyList_Type"))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PyLong_Type"))]) (.ifElse (.binop .and (.call "_PyLong_IsNonNegativeCompact" [(.var "sub")]) (.binop .lt (.index (.field (.field (.var "sub") "long_value") "ob_digit") (.int 0)) (.call "__cwp_PyList_GET_SIZE" [(.var "container")]))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 209)])) (.ret .void)) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.ret .void))) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "sub"), (.unop .addr (.var "PySlice_Type"))]) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.ret .void)) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.ret .void)))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "container_type") "tp_as_mapping") (.int 0)) (.binop .eq (.field (.field (.var "container_type") "tp_as_mapping") "mp_ass_subscript") (.var "_PyDict_StoreSubscript"))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 208)])) (.ret .void)) .nop) (.exprStmt (.call "unspecialize" [(.var "instr")])))))))) }

def c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_spec : Prop :=
  ∀ (h : CHeap) (a_container_st : CVal) (a_sub_st : CVal) (a_instr : CVal),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_container_st] h; let s_2 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_sub_st] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_2.2; (((evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .and (evalBinOp .ne (fieldVal s_3.2 s_3.1 "tp_as_mapping") (CVal.int 0)) (evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "tp_as_mapping") "mp_ass_subscript") CVal.null))).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_fn [a_container_st, a_sub_st, a_instr] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_container_st] h; let s_2 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_sub_st] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_2.2; let s_4 := defaultCEnv "unspecialize" [a_instr] s_3.2; (((evalBinOp .eq s_3.1 (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .and (evalBinOp .ne (fieldVal s_3.2 s_3.1 "tp_as_mapping") (CVal.int 0)) (evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 s_3.1 "tp_as_mapping") "mp_ass_subscript") CVal.null))).truthy = false → ((callCFuncHeap c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_fn [a_container_st, a_sub_st, a_instr] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_fn [a_container_st, a_sub_st, a_instr] h).exc = (s_4.2).exc)))

theorem c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_thm : c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_spec := by unfold c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_spec c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1655-1705` (`specialize_class_call`). -/
def c_Python_specialize_c_specialize_class_call_L1655_fn : CFunc :=
  { name := "specialize_class_call"
    pyFile := "Python/specialize.c"
    lineStart := 1655
    lineEnd := 1705
    params := ["callable", "instr", "nargs"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_Check" [(.var "callable")])])) (.seq (.assignLocal "tp" (.var "callable")) (.seq (.ifElse (.binop .band (.field (.var "tp") "tp_flags") (.binop .shl (.int 1) (.int 8))) (.seq (.assignLocal "oparg" (.field (.field (.var "instr") "op") "arg")) (.seq (.ifElse (.binop .and (.binop .eq (.var "nargs") (.int 1)) (.binop .eq (.var "oparg") (.int 1))) (.ifElse (.binop .eq (.var "tp") (.unop .addr (.var "PyUnicode_Type"))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 166)])) (.ret (.int 0))) (.ifElse (.binop .eq (.var "tp") (.unop .addr (.var "PyType_Type"))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 168)])) (.ret (.int 0))) (.ifElse (.binop .eq (.var "tp") (.unop .addr (.var "PyTuple_Type"))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 167)])) (.ret (.int 0))) .nop))) .nop) (.ifElse (.binop .ne (.field (.var "tp") "tp_vectorcall") (.int 0)) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 147)])) (.ret (.int 0))) .nop))) .nop) (.seq (.ifElse (.binop .ne (.call "__cwp_Py_TYPE" [(.var "tp")]) (.unop .addr (.var "PyType_Type"))) .nop .nop) (.seq (.ifElse (.binop .eq (.field (.var "tp") "tp_new") (.field (.var "PyBaseObject_Type") "tp_new")) (.seq (.assignLocal "tp_version" (.int 0)) (.seq (.callAssign "init" "get_init_for_simple_managed_python_class" [(.var "tp"), (.unop .addr (.var "tp_version"))]) (.seq (.ifElse (.unop .not (.var "tp_version")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "init")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "init") (.int 0)) (.call "_PyType_CacheInitForSpecialization" [(.var "tp"), (.var "init"), (.var "tp_version")])) (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.exprStmt (.call "write_u32" [(.field (.var "cache") "func_version"), (.var "tp_version")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 144)])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "init")])) (.ret (.int 0)))))) .nop) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "init")])))))) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 163)])) (.ret (.int 0)))))))) }

def c_Python_specialize_c_specialize_class_call_L1655_spec : Prop :=
  ∀ (h : CHeap) (o_callable : Nat) (o_instr : Nat) (a_nargs : CVal),
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_callable)] h; (((evalBinOp .band (s_1.2.fields o_callable "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 8)))).truthy = true → ((evalBinOp .and (evalBinOp .eq a_nargs (CVal.int 1)) (evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_instr "op") "arg") (CVal.int 1)))).truthy = true → ((evalBinOp .eq (CVal.ptr o_callable) (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_class_call_L1655_fn [(CVal.ptr o_callable), (CVal.ptr o_instr), a_nargs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [(CVal.ptr o_callable)] h; (((evalBinOp .band (s_1.2.fields o_callable "tp_flags") (evalBinOp .shl (CVal.int 1) (CVal.int 8)))).truthy = true → ((evalBinOp .and (evalBinOp .eq a_nargs (CVal.int 1)) (evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_instr "op") "arg") (CVal.int 1)))).truthy = true → ((evalBinOp .eq (CVal.ptr o_callable) (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq (CVal.ptr o_callable) (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .eq (CVal.ptr o_callable) (evalUnOp .addr CVal.null))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_callable "tp_vectorcall") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_class_call_L1655_fn [(CVal.ptr o_callable), (CVal.ptr o_instr), a_nargs] h = (CVal.int 0))))

theorem c_Python_specialize_c_specialize_class_call_L1655_thm : c_Python_specialize_c_specialize_class_call_L1655_spec := by unfold c_Python_specialize_c_specialize_class_call_L1655_spec c_Python_specialize_c_specialize_class_call_L1655_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1708-1751` (`specialize_method_descriptor`). -/
def c_Python_specialize_c_specialize_method_descriptor_L1708_fn : CFunc :=
  { name := "specialize_method_descriptor"
    pyFile := "Python/specialize.c"
    lineStart := 1708
    lineEnd := 1751
    params := ["descr", "self_or_null", "instr", "nargs"]
    body := (.seq (.switch (.binop .band (.field (.field (.var "descr") "d_method") "ml_flags") (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.int 1) (.int 128)) (.int 4)) (.int 8)) (.int 2)) (.int 512))) [(4, (.seq (.ifElse (.binop .ne (.var "nargs") (.int 1)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 161)])) (.ret (.int 0))))), (8, (.seq (.ifElse (.binop .ne (.var "nargs") (.int 2)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "list_append" (.field (.field (.var "interp") "callable_cache") "list_append")) (.seq (.assignLocal "oparg" (.field (.field (.var "instr") "op") "arg")) (.seq (.ifElse (.binop .and (.binop .eq (.var "descr") (.var "list_append")) (.binop .eq (.var "oparg") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "self_or_null") (.int 0))])) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "self_or_null"), (.unop .addr (.var "PyList_Type"))]) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 158)])) (.ret (.int 0))) .nop)) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 162)])) (.ret (.int 0))))))))), (128, (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 159)])) (.ret (.int 0))))] .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 163)])) (.ret (.int 0)))) }

def c_Python_specialize_c_specialize_method_descriptor_L1708_spec : Prop :=
  ∀ (h : CHeap) (o_descr : Nat) (o_self_or_null : Nat) (o_instr : Nat) (a_nargs : CVal),
    ((evalBinOp .band (fieldVal h (h.fields o_descr "d_method") "ml_flags") (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 128)) (CVal.int 4)) (CVal.int 8)) (CVal.int 2)) (CVal.int 512))) = CVal.int 128 → (callCFuncRet c_Python_specialize_c_specialize_method_descriptor_L1708_fn [(CVal.ptr o_descr), (CVal.ptr o_self_or_null), (CVal.ptr o_instr), a_nargs] h = (CVal.int 0))) ∧
    ((∀ k ∈ [4, 8, 128], (evalBinOp .band (fieldVal h (h.fields o_descr "d_method") "ml_flags") (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 128)) (CVal.int 4)) (CVal.int 8)) (CVal.int 2)) (CVal.int 512))) ≠ CVal.int k) → (callCFuncRet c_Python_specialize_c_specialize_method_descriptor_L1708_fn [(CVal.ptr o_descr), (CVal.ptr o_self_or_null), (CVal.ptr o_instr), a_nargs] h = (CVal.int 0)))

theorem c_Python_specialize_c_specialize_method_descriptor_L1708_thm : c_Python_specialize_c_specialize_method_descriptor_L1708_spec := by unfold c_Python_specialize_c_specialize_method_descriptor_L1708_spec c_Python_specialize_c_specialize_method_descriptor_L1708_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1754-1793` (`specialize_py_call`). -/
def c_Python_specialize_c_specialize_py_call_L1754_fn : CFunc :=
  { name := "specialize_py_call"
    pyFile := "Python/specialize.c"
    lineStart := 1754
    lineEnd := 1793
    params := ["func", "instr", "nargs", "bound_method"]
    body := (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.assignLocal "code" (.field (.var "func") "func_code")) (.seq (.callAssign "kind" "function_kind" [(.var "code")]) (.seq (.ifElse (.unop .not (.call "_PyInterpreterState_IsSpecializationEnabled" [(.call "_PyInterpreterState_GET" [])])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "func") "vectorcall") (.var "_PyFunction_Vectorcall")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "argcount" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .eq (.var "kind") (.int 8)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "kind") (.int 0)) (.assignLocal "argcount" (.field (.var "code") "co_argcount")) .nop) (.seq (.callAssign "version" "_PyFunction_GetVersionForCurrentState" [(.var "func")]) (.seq (.ifElse (.unop .not (.call "_PyFunction_IsVersionValid" [(.var "version")])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "write_u32" [(.field (.var "cache") "func_version"), (.var "version")])) (.seq (.ifElse (.binop .eq (.var "argcount") (.binop .add (.var "nargs") (.var "bound_method"))) (.assignLocal "opcode" (.ite (.var "bound_method") (.int 145) (.int 164))) (.assignLocal "opcode" (.ite (.var "bound_method") (.int 146) (.int 165)))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.var "opcode")])) (.ret (.int 0))))))))))))))) }

def c_Python_specialize_c_specialize_py_call_L1754_spec : Prop :=
  ∀ (h : CHeap) (o_func : Nat) (a_instr : CVal) (a_nargs : CVal) (a_bound_method : CVal),
    (let s_1 := defaultCEnv "function_kind" [(h.fields o_func "func_code")] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsSpecializationEnabled" [s_2.1] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_py_call_L1754_fn [(CVal.ptr o_func), a_instr, a_nargs, a_bound_method] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "function_kind" [(h.fields o_func "func_code")] h; let s_2 := defaultCEnv "_PyInterpreterState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsSpecializationEnabled" [s_2.1] s_2.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .ne (s_3.2.fields o_func "vectorcall") CVal.null)).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_py_call_L1754_fn [(CVal.ptr o_func), a_instr, a_nargs, a_bound_method] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_specialize_c_specialize_py_call_L1754_thm : c_Python_specialize_c_specialize_py_call_L1754_spec := by unfold c_Python_specialize_c_specialize_py_call_L1754_spec c_Python_specialize_c_specialize_py_call_L1754_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1827-1870` (`specialize_c_call`). -/
def c_Python_specialize_c_specialize_c_call_L1827_fn : CFunc :=
  { name := "specialize_c_call"
    pyFile := "Python/specialize.c"
    lineStart := 1827
    lineEnd := 1870
    params := ["callable", "instr", "nargs"]
    body := (.seq (.ifElse (.binop .eq (.call "PyCFunction_GET_FUNCTION" [(.var "callable")]) (.int 0)) (.ret (.int 1)) .nop) (.switch (.binop .band (.call "PyCFunction_GET_FLAGS" [(.var "callable")]) (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .bor (.int 1) (.int 128)) (.int 4)) (.int 8)) (.int 2)) (.int 512))) [(8, (.seq (.ifElse (.binop .ne (.var "nargs") (.int 1)) (.ret (.int 1)) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .and (.binop .eq (.var "callable") (.field (.field (.var "interp") "callable_cache") "len")) (.binop .eq (.field (.field (.var "instr") "op") "arg") (.int 1))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 157)])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 150)])) (.ret (.int 0))))))), (128, (.seq (.ifElse (.binop .eq (.var "nargs") (.int 2)) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ifElse (.binop .and (.binop .eq (.var "callable") (.field (.field (.var "interp") "callable_cache") "isinstance")) (.binop .eq (.field (.field (.var "instr") "op") "arg") (.int 2))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 153)])) (.ret (.int 0))) .nop)) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 148)])) (.ret (.int 0)))))] (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 163)])) (.ret (.int 0))))) }

def c_Python_specialize_c_specialize_c_call_L1827_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (o_instr : Nat) (a_nargs : CVal),
    (let s_1 := defaultCEnv "PyCFunction_GET_FUNCTION" [a_callable] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_specialize_c_specialize_c_call_L1827_fn [a_callable, (CVal.ptr o_instr), a_nargs] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyCFunction_GET_FUNCTION" [a_callable] h; let s_2 := defaultCEnv "PyCFunction_GET_FLAGS" [a_callable] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (∀ k ∈ [8, 128], (evalBinOp .band s_2.1 (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 1) (CVal.int 128)) (CVal.int 4)) (CVal.int 8)) (CVal.int 2)) (CVal.int 512))) ≠ CVal.int k) → (callCFuncRet c_Python_specialize_c_specialize_c_call_L1827_fn [a_callable, (CVal.ptr o_instr), a_nargs] h = (CVal.int 0))))

theorem c_Python_specialize_c_specialize_c_call_L1827_thm : c_Python_specialize_c_specialize_c_call_L1827_spec := by unfold c_Python_specialize_c_specialize_c_call_L1827_spec c_Python_specialize_c_specialize_c_call_L1827_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1873-1912` (`_Py_Specialize_Call`). -/
def c_Python_specialize_c__Py_Specialize_Call_L1873_fn : CFunc :=
  { name := "_Py_Specialize_Call"
    pyFile := "Python/specialize.c"
    lineStart := 1873
    lineEnd := 1912
    params := ["callable_st", "self_or_null_st", "instr", "nargs"]
    body := (.seq (.callAssign "callable" "PyStackRef_AsPyObjectBorrow" [(.var "callable_st")]) (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 50)) (.binop .div (.opaque "sizeof__PyCallCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.unop .deref (.var "instr")) "op") "code") (.int 249))])) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "callable"), (.unop .addr (.var "PyCFunction_Type"))]) (.callAssign "fail" "specialize_c_call" [(.var "callable"), (.var "instr"), (.var "nargs")]) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "callable"), (.unop .addr (.var "PyFunction_Type"))]) (.callAssign "fail" "specialize_py_call" [(.var "callable"), (.var "instr"), (.var "nargs"), (.int 0)]) (.ifElse (.call "PyType_Check" [(.var "callable")]) (.callAssign "fail" "specialize_class_call" [(.var "callable"), (.var "instr"), (.var "nargs")]) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "callable"), (.unop .addr (.var "PyMethodDescr_Type"))]) (.seq (.callAssign "self_or_null" "PyStackRef_AsPyObjectBorrow" [(.var "self_or_null_st")]) (.callAssign "fail" "specialize_method_descriptor" [(.var "callable"), (.var "self_or_null"), (.var "instr"), (.var "nargs")])) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "callable"), (.unop .addr (.var "PyMethod_Type"))]) (.seq (.assignLocal "func" (.field (.var "callable") "im_func")) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "func"), (.unop .addr (.var "PyFunction_Type"))]) (.callAssign "fail" "specialize_py_call" [(.var "func"), (.var "instr"), (.var "nargs"), (.int 1)]) (.assignLocal "fail" (.unop .neg (.int 1))))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 163)])) (.assignLocal "fail" (.int 0)))))))) (.ifElse (.var "fail") (.exprStmt (.call "unspecialize" [(.var "instr")])) .nop)))))) }

def c_Python_specialize_c__Py_Specialize_Call_L1873_spec : Prop :=
  ∀ (h : CHeap) (a_callable_st : CVal) (a_self_or_null_st : CVal) (a_instr : CVal) (a_nargs : CVal),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_callable_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "specialize_c_call" [s_1.1, a_instr, a_nargs] s_2.2; ((s_2.1).truthy = true → (s_3.1).truthy = false → ((callCFuncHeap c_Python_specialize_c__Py_Specialize_Call_L1873_fn [a_callable_st, a_self_or_null_st, a_instr, a_nargs] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_specialize_c__Py_Specialize_Call_L1873_fn [a_callable_st, a_self_or_null_st, a_instr, a_nargs] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_callable_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "specialize_c_call" [s_1.1, a_instr, a_nargs] s_2.2; let s_4 := defaultCEnv "unspecialize" [a_instr] s_3.2; ((s_2.1).truthy = true → (s_3.1).truthy = true → ((callCFuncHeap c_Python_specialize_c__Py_Specialize_Call_L1873_fn [a_callable_st, a_self_or_null_st, a_instr, a_nargs] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_specialize_c__Py_Specialize_Call_L1873_fn [a_callable_st, a_self_or_null_st, a_instr, a_nargs] h).exc = (s_4.2).exc)))

theorem c_Python_specialize_c__Py_Specialize_Call_L1873_thm : c_Python_specialize_c__Py_Specialize_Call_L1873_spec := by unfold c_Python_specialize_c__Py_Specialize_Call_L1873_spec c_Python_specialize_c__Py_Specialize_Call_L1873_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1915-1943` (`_Py_Specialize_CallKw`). -/
def c_Python_specialize_c__Py_Specialize_CallKw_L1915_fn : CFunc :=
  { name := "_Py_Specialize_CallKw"
    pyFile := "Python/specialize.c"
    lineStart := 1915
    lineEnd := 1943
    params := ["callable_st", "instr", "nargs"]
    body := (.seq (.callAssign "callable" "PyStackRef_AsPyObjectBorrow" [(.var "callable_st")]) (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 53)) (.binop .div (.opaque "sizeof__PyCallCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.unop .deref (.var "instr")) "op") "code") (.int 250))])) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "callable"), (.unop .addr (.var "PyFunction_Type"))]) (.callAssign "fail" "specialize_py_call_kw" [(.var "callable"), (.var "instr"), (.var "nargs"), (.int 0)]) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "callable"), (.unop .addr (.var "PyMethod_Type"))]) (.seq (.assignLocal "func" (.field (.var "callable") "im_func")) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "func"), (.unop .addr (.var "PyFunction_Type"))]) (.callAssign "fail" "specialize_py_call_kw" [(.var "func"), (.var "instr"), (.var "nargs"), (.int 1)]) (.assignLocal "fail" (.unop .neg (.int 1))))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 155)])) (.assignLocal "fail" (.int 0))))) (.ifElse (.var "fail") (.exprStmt (.call "unspecialize" [(.var "instr")])) .nop)))))) }

def c_Python_specialize_c__Py_Specialize_CallKw_L1915_spec : Prop :=
  ∀ (h : CHeap) (a_callable_st : CVal) (a_instr : CVal) (a_nargs : CVal),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_callable_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "specialize_py_call_kw" [s_1.1, a_instr, a_nargs, (CVal.int 0)] s_2.2; ((s_2.1).truthy = true → (s_3.1).truthy = false → ((callCFuncHeap c_Python_specialize_c__Py_Specialize_CallKw_L1915_fn [a_callable_st, a_instr, a_nargs] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_specialize_c__Py_Specialize_CallKw_L1915_fn [a_callable_st, a_instr, a_nargs] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_callable_st] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "specialize_py_call_kw" [s_1.1, a_instr, a_nargs, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "unspecialize" [a_instr] s_3.2; ((s_2.1).truthy = true → (s_3.1).truthy = true → ((callCFuncHeap c_Python_specialize_c__Py_Specialize_CallKw_L1915_fn [a_callable_st, a_instr, a_nargs] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_specialize_c__Py_Specialize_CallKw_L1915_fn [a_callable_st, a_instr, a_nargs] h).exc = (s_4.2).exc)))

theorem c_Python_specialize_c__Py_Specialize_CallKw_L1915_thm : c_Python_specialize_c__Py_Specialize_CallKw_L1915_spec := by unfold c_Python_specialize_c__Py_Specialize_CallKw_L1915_spec c_Python_specialize_c__Py_Specialize_CallKw_L1915_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:1947-2129` (`binary_op_fail_kind`). -/
def c_Python_specialize_c_binary_op_fail_kind_L1947_fn : CFunc :=
  { name := "binary_op_fail_kind"
    pyFile := "Python/specialize.c"
    lineStart := 1947
    lineEnd := 2129
    params := ["oparg", "lhs", "rhs"]
    body := (.seq (.switch (.var "oparg") [(0, (.ret (.int 10))), (1, (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyLong_Type"))]) (.ret (.int 12)) .nop) (.ret (.int 13)))), (2, .nop), (3, .nop), (4, .nop), (5, (.ret (.int 18))), (7, (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyLong_Type"))]) (.ret (.int 29)) .nop) (.ret (.int 19)))), (8, .nop), (6, .nop), (9, .nop), (10, (.ret (.int 24))), (11, (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyFloat_Type"))]) (.ret (.int 26)) .nop) (.ret (.int 27)))), (12, (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyLong_Type"))]) (.ret (.int 31)) .nop) (.ret (.int 28)))), (26, (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyList_Type"))]) (.seq (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PyLong_Type"))]) (.unop .not (.call "_PyLong_IsNonNegativeCompact" [(.var "rhs")]))) (.ret (.int 4)) .nop) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PySlice_Type"))]) (.ret (.int 34)) .nop)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PyLong_Type"))]) (.unop .not (.call "_PyLong_IsNonNegativeCompact" [(.var "rhs")]))) (.ret (.int 4)) .nop) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PySlice_Type"))]) (.ret (.int 35)) .nop)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyUnicode_Type"))]) (.seq (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PyLong_Type"))]) (.unop .not (.call "_PyLong_IsNonNegativeCompact" [(.var "rhs")]))) (.ret (.int 4)) .nop) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PySlice_Type"))]) (.ret (.int 36)) .nop)) .nop) (.seq (.callAssign "container_type" "__cwp_Py_TYPE" [(.var "lhs")]) (.seq (.callAssign "descriptor" "_PyType_LookupRefAndVersion" [(.var "container_type"), (.unop .addr (.opaque "_Py_ID:__getitem__" [])), (.unop .addr (.var "tp_version"))]) (.seq (.ifElse (.binop .and (.var "descriptor") (.binop .eq (.call "__cwp_Py_TYPE" [(.var "descriptor")]) (.unop .addr (.var "PyFunction_Type")))) (.seq (.ifElse (.unop .not (.binop .band (.field (.var "container_type") "tp_flags") (.binop .shl (.int 1) (.int 9)))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "descriptor")])) (.ret (.int 37))) .nop) (.seq (.assignLocal "func" (.var "descriptor")) (.seq (.assignLocal "fcode" (.field (.var "func") "func_code")) (.seq (.callAssign "kind" "function_kind" [(.var "fcode")]) (.seq (.ifElse (.binop .ne (.var "kind") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "descriptor")])) (.ret (.var "kind"))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "fcode") "co_argcount") (.int 2)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "descriptor")])) (.ret (.int 6))) .nop) (.ifElse (.unop .not (.call "_PyInterpreterState_IsSpecializationEnabled" [(.call "_PyInterpreterState_GET" [])])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "descriptor")])) (.ret (.int 0))) .nop))))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "descriptor")])) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "lhs"), (.unop .addr (.var "PyDictProxy_Type"))]) (.ret (.int 39)) .nop) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "lhs"), (.unop .addr (.var "PyBytes_Type"))]) (.ret (.int 48)) .nop) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "lhs"), (.unop .addr (.var "PyRange_Type"))]) (.ret (.int 50)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.field (.var "container_type") "tp_name"), (.str "array.array")]) (.int 0)) (.ret (.int 41)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.field (.var "container_type") "tp_name"), (.str "re.Match")]) (.int 0)) (.ret (.int 40)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.field (.var "container_type") "tp_name"), (.str "collections.deque")]) (.int 0)) (.ret (.int 42)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.call "_PyType_Name" [(.var "container_type")]), (.str "EnumDict")]) (.int 0)) (.ret (.int 43)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.field (.var "container_type") "tp_name"), (.str "StackSummary")]) (.int 0)) (.ret (.int 44)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.field (.var "container_type") "tp_name"), (.str "collections.defaultdict")]) (.int 0)) (.ret (.int 45)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.field (.var "container_type") "tp_name"), (.str "Counter")]) (.int 0)) (.ret (.int 46)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.field (.var "container_type") "tp_name"), (.str "collections.OrderedDict")]) (.int 0)) (.ret (.int 47)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.field (.var "container_type") "tp_name"), (.str "time.struct_time")]) (.int 0)) (.ret (.int 49)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PySlice_Type"))]) (.ret (.int 38)) .nop) (.ret (.int 33)))))))))))))))))))))))] .nop) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) }

def c_Python_specialize_c_binary_op_fail_kind_L1947_spec : Prop :=
  ∀ (h : CHeap) (i_oparg : Int) (o_lhs : Nat) (o_rhs : Nat),
    (i_oparg = 0 → (callCFuncRet c_Python_specialize_c_binary_op_fail_kind_L1947_fn [(CVal.int i_oparg), (CVal.ptr o_lhs), (CVal.ptr o_rhs)] h = (CVal.int 10))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_lhs), (evalUnOp .addr CVal.null)] h; (i_oparg = 1 → (s_1.1).truthy = true → (callCFuncRet c_Python_specialize_c_binary_op_fail_kind_L1947_fn [(CVal.int i_oparg), (CVal.ptr o_lhs), (CVal.ptr o_rhs)] h = (CVal.int 12)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_lhs), (evalUnOp .addr CVal.null)] h; (i_oparg = 1 → (s_1.1).truthy = false → (callCFuncRet c_Python_specialize_c_binary_op_fail_kind_L1947_fn [(CVal.int i_oparg), (CVal.ptr o_lhs), (CVal.ptr o_rhs)] h = (CVal.int 13)))) ∧
    (i_oparg = 2 → ((callCFuncHeap c_Python_specialize_c_binary_op_fail_kind_L1947_fn [(CVal.int i_oparg), (CVal.ptr o_lhs), (CVal.ptr o_rhs)] h) = h)) ∧
    (i_oparg = 3 → ((callCFuncHeap c_Python_specialize_c_binary_op_fail_kind_L1947_fn [(CVal.int i_oparg), (CVal.ptr o_lhs), (CVal.ptr o_rhs)] h) = h))

theorem c_Python_specialize_c_binary_op_fail_kind_L1947_thm : c_Python_specialize_c_binary_op_fail_kind_L1947_spec := by unfold c_Python_specialize_c_binary_op_fail_kind_L1947_spec c_Python_specialize_c_binary_op_fail_kind_L1947_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:2372-2502` (`_Py_Specialize_BinaryOp`). -/
def c_Python_specialize_c__Py_Specialize_BinaryOp_L2372_fn : CFunc :=
  { name := "_Py_Specialize_BinaryOp"
    pyFile := "Python/specialize.c"
    lineStart := 2372
    lineEnd := 2502
    params := ["lhs_st", "rhs_st", "instr", "oparg", "locals"]
    body := (.seq (.callAssign "lhs" "PyStackRef_AsPyObjectBorrow" [(.var "lhs_st")]) (.seq (.callAssign "rhs" "PyStackRef_AsPyObjectBorrow" [(.var "rhs_st")]) (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 42)) (.binop .div (.opaque "sizeof__PyBinaryOpCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.field (.var "instr") "op") "code") (.int 132)) (.exprStmt (.call "write_ptr" [(.field (.var "cache") "external_cache"), (.int 0)])) .nop) (.seq (.switch (.var "oparg") [(0, (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyUnicode_Type"))]) (.seq (.assignLocal "next" (.index (.var "instr") (.binop .add (.binop .div (.opaque "sizeof__PyBinaryOpCache" []) (.opaque "sizeof__Py_CODEUNIT" [])) (.int 1)))) (.seq (.assignLocal "to_store" (.binop .eq (.field (.field (.var "next") "op") "code") (.int 111))) (.seq (.ifElse (.binop .and (.var "to_store") (.binop .eq (.call "PyStackRef_AsPyObjectBorrow" [(.index (.var "locals") (.field (.field (.var "next") "op") "arg"))]) (.var "lhs"))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 3)])) (.ret .void)) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 131)])) (.ret .void))))) .nop) (.seq (.ifElse (.binop .and (.call "_PyLong_CheckExactAndCompact" [(.var "lhs")]) (.call "_PyLong_CheckExactAndCompact" [(.var "rhs")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 130)])) (.ret .void)) .nop) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyFloat_Type"))]) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 129)])) (.ret .void)) .nop)))), (5, (.seq (.ifElse (.binop .and (.call "_PyLong_CheckExactAndCompact" [(.var "lhs")]) (.call "_PyLong_CheckExactAndCompact" [(.var "rhs")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 134)])) (.ret .void)) .nop) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyFloat_Type"))]) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 133)])) (.ret .void)) .nop))), (10, (.seq (.ifElse (.binop .and (.call "_PyLong_CheckExactAndCompact" [(.var "lhs")]) (.call "_PyLong_CheckExactAndCompact" [(.var "rhs")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 143)])) (.ret .void)) .nop) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyFloat_Type"))]) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 142)])) (.ret .void)) .nop))), (26, (.seq (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PyLong_Type"))]) (.call "_PyLong_IsNonNegativeCompact" [(.var "rhs")])) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyList_Type"))]) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 137)])) (.ret .void)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyTuple_Type"))]) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 140)])) (.ret .void)) .nop) (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyUnicode_Type"))]) (.call "_PyLong_IsNonNegativeCompact" [(.var "rhs")])) (.ifElse (.call "PyUnicode_IS_COMPACT_ASCII" [(.var "lhs")]) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 139)])) (.ret .void)) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 141)])) (.ret .void))) .nop))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.field (.call "__cwp_Py_TYPE" [(.var "lhs")]) "tp_as_mapping") (.int 0)) (.binop .eq (.field (.field (.call "__cwp_Py_TYPE" [(.var "lhs")]) "tp_as_mapping") "mp_subscript") (.var "_PyDict_Subscript"))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 135)])) (.ret .void)) .nop) (.seq (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyList_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PySlice_Type"))])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 138)])) (.ret .void)) .nop) (.seq (.callAssign "container_type" "__cwp_Py_TYPE" [(.var "lhs")]) (.seq (.callAssign "descriptor" "_PyType_LookupRefAndVersion" [(.var "container_type"), (.unop .addr (.opaque "_Py_ID:__getitem__" [])), (.unop .addr (.var "tp_version"))]) (.seq (.ifElse (.binop .and (.binop .and (.var "descriptor") (.binop .eq (.call "__cwp_Py_TYPE" [(.var "descriptor")]) (.unop .addr (.var "PyFunction_Type")))) (.binop .band (.field (.var "container_type") "tp_flags") (.binop .shl (.int 1) (.int 9)))) (.seq (.assignLocal "func" (.var "descriptor")) (.seq (.assignLocal "fcode" (.field (.var "func") "func_code")) (.seq (.callAssign "kind" "function_kind" [(.var "fcode")]) (.seq (.assignLocal "ht" (.var "container_type")) (.ifElse (.binop .and (.binop .and (.binop .and (.binop .eq (.var "kind") (.int 0)) (.binop .eq (.field (.var "fcode") "co_argcount") (.int 2))) (.call "_PyInterpreterState_IsSpecializationEnabled" [(.call "_PyInterpreterState_GET" [])])) (.call "_PyType_CacheGetItemForSpecialization" [(.var "ht"), (.var "descriptor"), (.var "tp_version")])) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 136)])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "descriptor")])) (.ret .void))) .nop))))) .nop) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "descriptor")])))))))))] .nop) (.seq (.ifElse (.call "binary_op_extended_specialization" [(.var "lhs"), (.var "rhs"), (.var "oparg"), (.unop .addr (.var "descr"))]) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 132)])) (.seq (.exprStmt (.call "write_ptr" [(.field (.var "cache") "external_cache"), (.var "descr")])) (.ret .void))) .nop) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.ret .void)))))))))) }

def c_Python_specialize_c__Py_Specialize_BinaryOp_L2372_spec : Prop :=
  ∀ (h : CHeap) (a_lhs_st : CVal) (a_rhs_st : CVal) (o_instr : Nat) (i_oparg : Int) (o_locals : Nat),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_lhs_st] h; let s_2 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_rhs_st] s_1.2; let s_3 := defaultCEnv "write_ptr" [(fieldVal s_2.2 (evalBinOp .add (CVal.ptr o_instr) (CVal.int 1)) "external_cache"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [(indexVal s_4.2 (CVal.ptr o_locals) (fieldVal s_4.2 (fieldVal s_4.2 (indexVal s_4.2 (CVal.ptr o_instr) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof__PyBinaryOpCache" []) (CVal.opaque "sizeof__Py_CODEUNIT" [])) (CVal.int 1))) "op") "arg"))] s_4.2; (((evalBinOp .eq (fieldVal s_2.2 (s_2.2.fields o_instr "op") "code") (CVal.int 132))).truthy = true → i_oparg = 0 → (s_4.1).truthy = true → ((evalBinOp .and (evalBinOp .eq (fieldVal s_4.2 (fieldVal s_4.2 (indexVal s_4.2 (CVal.ptr o_instr) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof__PyBinaryOpCache" []) (CVal.opaque "sizeof__Py_CODEUNIT" [])) (CVal.int 1))) "op") "code") (CVal.int 111)) (evalBinOp .eq s_5.1 s_1.1))).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_BinaryOp_L2372_fn [a_lhs_st, a_rhs_st, (CVal.ptr o_instr), (CVal.int i_oparg), (CVal.ptr o_locals)] h = CVal.void)))

theorem c_Python_specialize_c__Py_Specialize_BinaryOp_L2372_thm : c_Python_specialize_c__Py_Specialize_BinaryOp_L2372_spec := by unfold c_Python_specialize_c__Py_Specialize_BinaryOp_L2372_spec c_Python_specialize_c__Py_Specialize_BinaryOp_L2372_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:2507-2537` (`compare_op_fail_kind`). -/
def c_Python_specialize_c_compare_op_fail_kind_L2507_fn : CFunc :=
  { name := "compare_op_fail_kind"
    pyFile := "Python/specialize.c"
    lineStart := 2507
    lineEnd := 2537
    params := ["lhs", "rhs"]
    body := (.seq (.ifElse (.binop .ne (.call "__cwp_Py_TYPE" [(.var "lhs")]) (.call "__cwp_Py_TYPE" [(.var "rhs")])) (.seq (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyFloat_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PyLong_Type"))])) (.ret (.int 21)) .nop) (.seq (.ifElse (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyLong_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "rhs"), (.unop .addr (.var "PyFloat_Type"))])) (.ret (.int 22)) .nop) (.ret (.int 12)))) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyBytes_Type"))]) (.ret (.int 15)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyTuple_Type"))]) (.ret (.int 16)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyList_Type"))]) (.ret (.int 17)) .nop) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PySet_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyFrozenSet_Type"))])) (.ret (.int 18)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyBool_Type"))]) (.ret (.int 19)) .nop) (.seq (.ifElse (.binop .eq (.field (.call "__cwp_Py_TYPE" [(.var "lhs")]) "tp_richcompare") (.field (.var "PyBaseObject_Type") "tp_richcompare")) (.ret (.int 20)) .nop) (.ret (.int 0))))))))) }

def c_Python_specialize_c_compare_op_fail_kind_L2507_spec : Prop :=
  ∀ (h : CHeap) (o_lhs : Nat) (o_rhs : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_lhs), (evalUnOp .addr CVal.null)] h; (((evalBinOp .ne (h.fields o_lhs "__type__") (h.fields o_rhs "__type__"))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Python_specialize_c_compare_op_fail_kind_L2507_fn [(CVal.ptr o_lhs), (CVal.ptr o_rhs)] h = (CVal.int 15)))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_lhs), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_rhs), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .ne (h.fields o_lhs "__type__") (h.fields o_rhs "__type__"))).truthy = true → ((evalBinOp .and s_1.1 s_2.1)).truthy = true → (callCFuncRet c_Python_specialize_c_compare_op_fail_kind_L2507_fn [(CVal.ptr o_lhs), (CVal.ptr o_rhs)] h = (CVal.int 21))))

theorem c_Python_specialize_c_compare_op_fail_kind_L2507_thm : c_Python_specialize_c_compare_op_fail_kind_L2507_spec := by unfold c_Python_specialize_c_compare_op_fail_kind_L2507_spec c_Python_specialize_c_compare_op_fail_kind_L2507_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:2541-2587` (`_Py_Specialize_CompareOp`). -/
def c_Python_specialize_c__Py_Specialize_CompareOp_L2541_fn : CFunc :=
  { name := "_Py_Specialize_CompareOp"
    pyFile := "Python/specialize.c"
    lineStart := 2541
    lineEnd := 2587
    params := ["lhs_st", "rhs_st", "instr", "oparg"]
    body := (.seq (.callAssign "lhs" "PyStackRef_AsPyObjectBorrow" [(.var "lhs_st")]) (.seq (.callAssign "rhs" "PyStackRef_AsPyObjectBorrow" [(.var "rhs_st")]) (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 54)) (.binop .div (.opaque "sizeof__PyCompareOpCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.ifElse (.binop .ne (.call "__cwp_Py_TYPE" [(.var "lhs")]) (.call "__cwp_Py_TYPE" [(.var "rhs")])) .nop .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyFloat_Type"))]) (.assignLocal "specialized_op" (.int 169)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyLong_Type"))]) (.ifElse (.binop .and (.call "_PyLong_IsCompact" [(.var "lhs")]) (.call "_PyLong_IsCompact" [(.var "rhs")])) (.assignLocal "specialized_op" (.int 170)) .nop) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "lhs"), (.unop .addr (.var "PyUnicode_Type"))]) (.seq (.assignLocal "cmp" (.binop .shr (.var "oparg") (.int 5))) (.ifElse (.binop .and (.binop .ne (.var "cmp") (.int 2)) (.binop .ne (.var "cmp") (.int 3))) .nop (.assignLocal "specialized_op" (.int 171)))) .nop) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.seq (.ret .void) (.exprStmt (.call "specialize" [(.var "instr"), (.var "specialized_op")])))))))))))) }

def c_Python_specialize_c__Py_Specialize_CompareOp_L2541_spec : Prop :=
  ∀ (h : CHeap) (a_lhs_st : CVal) (a_rhs_st : CVal) (a_instr : CVal) (a_oparg : CVal),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_lhs_st] h; let s_2 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_rhs_st] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "_PyLong_IsCompact" [s_1.1] s_6.2; let s_8 := defaultCEnv "_PyLong_IsCompact" [s_2.1] s_7.2; let s_9 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_8.2; (((evalBinOp .ne s_3.1 s_4.1)).truthy = true → (s_5.1).truthy = true → (s_6.1).truthy = true → ((evalBinOp .and s_7.1 s_8.1)).truthy = true → (s_9.1).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_CompareOp_L2541_fn [a_lhs_st, a_rhs_st, a_instr, a_oparg] h = CVal.void)))

theorem c_Python_specialize_c__Py_Specialize_CompareOp_L2541_thm : c_Python_specialize_c__Py_Specialize_CompareOp_L2541_spec := by unfold c_Python_specialize_c__Py_Specialize_CompareOp_L2541_spec c_Python_specialize_c__Py_Specialize_CompareOp_L2541_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:2711-2769` (`_Py_Specialize_ForIter`). -/
def c_Python_specialize_c__Py_Specialize_ForIter_L2711_fn : CFunc :=
  { name := "_Py_Specialize_ForIter"
    pyFile := "Python/specialize.c"
    lineStart := 2711
    lineEnd := 2769
    params := ["iter", "null_or_index", "instr", "oparg"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 68)) (.binop .div (.opaque "sizeof__PyForIterCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.callAssign "iter_o" "PyStackRef_AsPyObjectBorrow" [(.var "iter")]) (.seq (.callAssign "tp" "__cwp_Py_TYPE" [(.var "iter_o")]) (.seq (.ifElse (.binop .eq (.field (.var "null_or_index") "bits") (.int 1)) (.ifElse (.binop .eq (.var "tp") (.unop .addr (.var "PyRangeIter_Type"))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 176)])) (.ret .void)) (.ifElse (.binop .and (.binop .eq (.var "tp") (.unop .addr (.var "PyGen_Type"))) (.binop .le (.var "oparg") (.int 32767))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.field (.index (.var "instr") (.binop .add (.binop .add (.var "oparg") (.binop .div (.opaque "sizeof__PyForIterCache" []) (.opaque "sizeof__Py_CODEUNIT" []))) (.int 1))) "op") "code") (.int 9)) (.binop .eq (.field (.field (.index (.var "instr") (.binop .add (.binop .add (.var "oparg") (.binop .div (.opaque "sizeof__PyForIterCache" []) (.opaque "sizeof__Py_CODEUNIT" []))) (.int 1))) "op") "code") (.int 233)))])) (.seq (.ifElse (.unop .not (.call "_PyInterpreterState_IsSpecializationEnabled" [(.call "_PyInterpreterState_GET" [])])) .nop .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 174)])) (.ret .void)))) .nop)) (.seq (.ifElse (.binop .ne (.field (.var "tp") "_tp_iteritem") (.int 0)) (.ifElse (.binop .eq (.var "tp") (.unop .addr (.var "PyList_Type"))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 175)])) (.ret .void)) (.ifElse (.binop .eq (.var "tp") (.unop .addr (.var "PyTuple_Type"))) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 177)])) (.ret .void)) .nop)) .nop) (.seq (.exprStmt (.call "specialize" [(.var "instr"), (.int 178)])) (.ret .void)))) (.exprStmt (.call "unspecialize" [(.var "instr")]))))))) }

def c_Python_specialize_c__Py_Specialize_ForIter_L2711_spec : Prop :=
  ∀ (h : CHeap) (a_iter : CVal) (o_null_or_index : Nat) (o_instr : Nat) (a_oparg : CVal),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_iter] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_1.2; (((evalBinOp .eq (s_2.2.fields o_null_or_index "bits") (CVal.int 1))).truthy = true → ((evalBinOp .eq s_2.1 (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Python_specialize_c__Py_Specialize_ForIter_L2711_fn [a_iter, (CVal.ptr o_null_or_index), (CVal.ptr o_instr), a_oparg] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_iter] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_1.2; (((evalBinOp .eq (s_2.2.fields o_null_or_index "bits") (CVal.int 1))).truthy = false → ((evalBinOp .ne (fieldVal s_2.2 s_2.1 "_tp_iteritem") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_ForIter_L2711_fn [a_iter, (CVal.ptr o_null_or_index), (CVal.ptr o_instr), a_oparg] h = CVal.void)))

theorem c_Python_specialize_c__Py_Specialize_ForIter_L2711_thm : c_Python_specialize_c__Py_Specialize_ForIter_L2711_spec := by unfold c_Python_specialize_c__Py_Specialize_ForIter_L2711_spec c_Python_specialize_c__Py_Specialize_ForIter_L2711_fn; c_wp_loop

/-- Mirror of `Python/specialize.c:2872-2924` (`_Py_Specialize_ToBool`). -/
def c_Python_specialize_c__Py_Specialize_ToBool_L2872_fn : CFunc :=
  { name := "_Py_Specialize_ToBool"
    pyFile := "Python/specialize.c"
    lineStart := 2872
    lineEnd := 2924
    params := ["value_o", "instr"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.int 1)])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Caches") (.int 37)) (.binop .div (.opaque "sizeof__PyToBoolCache" []) (.opaque "sizeof__Py_CODEUNIT" [])))])) (.seq (.assignLocal "cache" (.binop .add (.var "instr") (.int 1))) (.seq (.callAssign "value" "PyStackRef_AsPyObjectBorrow" [(.var "value_o")]) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyBool_Type"))]) (.assignLocal "specialized_op" (.int 211)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyLong_Type"))]) (.assignLocal "specialized_op" (.int 212)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyList_Type"))]) (.assignLocal "specialized_op" (.int 213)) .nop) (.seq (.ifElse (.call "__cwp_Py_IsNone" [(.var "value")]) (.assignLocal "specialized_op" (.int 214)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyUnicode_Type"))]) (.assignLocal "specialized_op" (.int 215)) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 9))]) (.seq (.assignLocal "version" (.int 0)) (.seq (.callAssign "err" "_PyType_Validate" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.var "check_type_always_true"), (.unop .addr (.var "version"))]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) .nop (.ifElse (.binop .gt (.var "err") (.int 0)) .nop .nop)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "err") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.var "version")])) (.seq (.exprStmt (.call "write_u32" [(.field (.var "cache") "version"), (.var "version")])) (.assignLocal "specialized_op" (.int 210)))))))) .nop) (.seq (.exprStmt (.call "unspecialize" [(.var "instr")])) (.seq (.ret .void) (.exprStmt (.call "specialize" [(.var "instr"), (.var "specialized_op")])))))))))))))) }

def c_Python_specialize_c__Py_Specialize_ToBool_L2872_spec : Prop :=
  ∀ (h : CHeap) (a_value_o : CVal) (a_instr : CVal),
    (let s_1 := defaultCEnv "PyStackRef_AsPyObjectBorrow" [a_value_o] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "__cwp_Py_IsNone" [s_1.1] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [s_1.1, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_6.2; let s_8 := defaultCEnv "PyType_HasFeature" [s_7.1, (evalBinOp .shl (CVal.int 1) (CVal.int 9))] s_7.2; ((s_2.1).truthy = true → (s_3.1).truthy = true → (s_4.1).truthy = true → (s_5.1).truthy = true → (s_6.1).truthy = true → (s_8.1).truthy = false → (callCFuncRet c_Python_specialize_c__Py_Specialize_ToBool_L2872_fn [a_value_o, a_instr] h = CVal.void)))

theorem c_Python_specialize_c__Py_Specialize_ToBool_L2872_thm : c_Python_specialize_c__Py_Specialize_ToBool_L2872_spec := by unfold c_Python_specialize_c__Py_Specialize_ToBool_L2872_spec c_Python_specialize_c__Py_Specialize_ToBool_L2872_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-pytime-c-pytime-divide-L756"
    pyFile := "Python/pytime.c"
    pyFns := ["pytime_divide"]
    statement := "pytime_divide satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/pytime.c:756-794"
    status := .proven
    prop := ``c_Python_pytime_c_pytime_divide_L756_spec
    thm := some ``c_Python_pytime_c_pytime_divide_L756_thm },
  { id := "c-wp-Python-pytime-c-py-get-system-clock-L957"
    pyFile := "Python/pytime.c"
    pyFns := ["py_get_system_clock"]
    statement := "py_get_system_clock satisfies exact postconditions on 3 branch path(s)"
    source := "Python/pytime.c:957-1059"
    status := .proven
    prop := ``c_Python_pytime_c_py_get_system_clock_L957_spec
    thm := some ``c_Python_pytime_c_py_get_system_clock_L957_thm },
  { id := "c-wp-Python-pytime-c-py-get-monotonic-clock-L1191"
    pyFile := "Python/pytime.c"
    pyFns := ["py_get_monotonic_clock"]
    statement := "py_get_monotonic_clock satisfies exact postconditions on 2 branch path(s)"
    source := "Python/pytime.c:1191-1273"
    status := .proven
    prop := ``c_Python_pytime_c_py_get_monotonic_clock_L1191_spec
    thm := some ``c_Python_pytime_c_py_get_monotonic_clock_L1191_thm },
  { id := "c-wp-Python-qsbr-c-qsbr-poll-scan-L130"
    pyFile := "Python/qsbr.c"
    pyFns := ["qsbr_poll_scan"]
    statement := "qsbr_poll_scan satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/qsbr.c:130-158"
    status := .proven
    prop := ``c_Python_qsbr_c_qsbr_poll_scan_L130_spec
    thm := some ``c_Python_qsbr_c_qsbr_poll_scan_L130_thm },
  { id := "c-wp-Python-remote-debugging-c-ensure-debug-offset-compatibility-L41"
    pyFile := "Python/remote_debugging.c"
    pyFns := ["ensure_debug_offset_compatibility"]
    statement := "ensure_debug_offset_compatibility satisfies exact postconditions on 2 branch path(s)"
    source := "Python/remote_debugging.c:41-98"
    status := .proven
    prop := ``c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_spec
    thm := some ``c_Python_remote_debugging_c_ensure_debug_offset_compatibility_L41_thm },
  { id := "c-wp-Python-remote-debugging-c-send-exec-to-proc-handle-L116"
    pyFile := "Python/remote_debugging.c"
    pyFns := ["send_exec_to_proc_handle"]
    statement := "send_exec_to_proc_handle satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/remote_debugging.c:116-276"
    status := .proven
    prop := ``c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_spec
    thm := some ``c_Python_remote_debugging_c_send_exec_to_proc_handle_L116_thm },
  { id := "c-wp-Python-slots-c-PySlotIterator-Next-L115"
    pyFile := "Python/slots.c"
    pyFns := ["_PySlotIterator_Next"]
    statement := "_PySlotIterator_Next satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/slots.c:115-307"
    status := .proven
    prop := ``c_Python_slots_c__PySlotIterator_Next_L115_spec
    thm := some ``c_Python_slots_c__PySlotIterator_Next_L115_thm },
  { id := "c-wp-Python-slots-c-handle-first-run-L311"
    pyFile := "Python/slots.c"
    pyFns := ["handle_first_run"]
    statement := "handle_first_run satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/slots.c:311-404"
    status := .proven
    prop := ``c_Python_slots_c_handle_first_run_L311_spec
    thm := some ``c_Python_slots_c_handle_first_run_L311_thm },
  { id := "c-wp-Python-specialize-c-PyCode-Quicken-L63"
    pyFile := "Python/specialize.c"
    pyFns := ["_PyCode_Quicken"]
    statement := "_PyCode_Quicken satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/specialize.c:63-123"
    status := .proven
    prop := ``c_Python_specialize_c__PyCode_Quicken_L63_spec
    thm := some ``c_Python_specialize_c__PyCode_Quicken_L63_thm },
  { id := "c-wp-Python-specialize-c-classify-descriptor-L509"
    pyFile := "Python/specialize.c"
    pyFns := ["classify_descriptor"]
    statement := "classify_descriptor satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/specialize.c:509-548"
    status := .proven
    prop := ``c_Python_specialize_c_classify_descriptor_L509_spec
    thm := some ``c_Python_specialize_c_classify_descriptor_L509_thm },
  { id := "c-wp-Python-specialize-c-analyze-descriptor-load-L558"
    pyFile := "Python/specialize.c"
    pyFns := ["analyze_descriptor_load"]
    statement := "analyze_descriptor_load satisfies exact postconditions on 2 branch path(s)"
    source := "Python/specialize.c:558-615"
    status := .proven
    prop := ``c_Python_specialize_c_analyze_descriptor_load_L558_spec
    thm := some ``c_Python_specialize_c_analyze_descriptor_load_L558_thm },
  { id := "c-wp-Python-specialize-c-specialize-dict-access-L696"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_dict_access"]
    statement := "specialize_dict_access satisfies exact postconditions on 2 branch path(s)"
    source := "Python/specialize.c:696-743"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_dict_access_L696_spec
    thm := some ``c_Python_specialize_c_specialize_dict_access_L696_thm },
  { id := "c-wp-Python-specialize-c-do-specialize-instance-load-attr-L788"
    pyFile := "Python/specialize.c"
    pyFns := ["do_specialize_instance_load_attr"]
    statement := "do_specialize_instance_load_attr satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/specialize.c:788-977"
    status := .proven
    prop := ``c_Python_specialize_c_do_specialize_instance_load_attr_L788_spec
    thm := some ``c_Python_specialize_c_do_specialize_instance_load_attr_L788_thm },
  { id := "c-wp-Python-specialize-c-load-attr-fail-kind-L1131"
    pyFile := "Python/specialize.c"
    pyFns := ["load_attr_fail_kind"]
    statement := "load_attr_fail_kind satisfies exact postconditions on 4 concrete branch path(s)"
    source := "Python/specialize.c:1131-1163"
    status := .proven
    prop := ``c_Python_specialize_c_load_attr_fail_kind_L1131_spec
    thm := some ``c_Python_specialize_c_load_attr_fail_kind_L1131_thm },
  { id := "c-wp-Python-specialize-c-specialize-attr-loadclassattr-L1260"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_attr_loadclassattr"]
    statement := "specialize_attr_loadclassattr satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/specialize.c:1260-1344"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_attr_loadclassattr_L1260_spec
    thm := some ``c_Python_specialize_c_specialize_attr_loadclassattr_L1260_thm },
  { id := "c-wp-Python-specialize-c-specialize-load-global-lock-held-L1347"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_load_global_lock_held"]
    statement := "specialize_load_global_lock_held satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/specialize.c:1347-1451"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_load_global_lock_held_L1347_spec
    thm := some ``c_Python_specialize_c_specialize_load_global_lock_held_L1347_thm },
  { id := "c-wp-Python-specialize-c-store-subscr-fail-kind-L1518"
    pyFile := "Python/specialize.c"
    pyFns := ["store_subscr_fail_kind"]
    statement := "store_subscr_fail_kind satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/specialize.c:1518-1578"
    status := .proven
    prop := ``c_Python_specialize_c_store_subscr_fail_kind_L1518_spec
    thm := some ``c_Python_specialize_c_store_subscr_fail_kind_L1518_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-StoreSubscr-L1582"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_StoreSubscr"]
    statement := "_Py_Specialize_StoreSubscr satisfies exact postconditions on 2 branch path(s)"
    source := "Python/specialize.c:1582-1622"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_StoreSubscr_L1582_thm },
  { id := "c-wp-Python-specialize-c-specialize-class-call-L1655"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_class_call"]
    statement := "specialize_class_call satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/specialize.c:1655-1705"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_class_call_L1655_spec
    thm := some ``c_Python_specialize_c_specialize_class_call_L1655_thm },
  { id := "c-wp-Python-specialize-c-specialize-method-descriptor-L1708"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_method_descriptor"]
    statement := "specialize_method_descriptor satisfies exact postconditions on 2 branch path(s)"
    source := "Python/specialize.c:1708-1751"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_method_descriptor_L1708_spec
    thm := some ``c_Python_specialize_c_specialize_method_descriptor_L1708_thm },
  { id := "c-wp-Python-specialize-c-specialize-py-call-L1754"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_py_call"]
    statement := "specialize_py_call satisfies exact postconditions on 2 branch path(s)"
    source := "Python/specialize.c:1754-1793"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_py_call_L1754_spec
    thm := some ``c_Python_specialize_c_specialize_py_call_L1754_thm },
  { id := "c-wp-Python-specialize-c-specialize-c-call-L1827"
    pyFile := "Python/specialize.c"
    pyFns := ["specialize_c_call"]
    statement := "specialize_c_call satisfies exact postconditions on 2 branch path(s)"
    source := "Python/specialize.c:1827-1870"
    status := .proven
    prop := ``c_Python_specialize_c_specialize_c_call_L1827_spec
    thm := some ``c_Python_specialize_c_specialize_c_call_L1827_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-Call-L1873"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_Call"]
    statement := "_Py_Specialize_Call satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/specialize.c:1873-1912"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_Call_L1873_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_Call_L1873_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-CallKw-L1915"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_CallKw"]
    statement := "_Py_Specialize_CallKw satisfies exact postconditions on 2 branch path(s)"
    source := "Python/specialize.c:1915-1943"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_CallKw_L1915_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_CallKw_L1915_thm },
  { id := "c-wp-Python-specialize-c-binary-op-fail-kind-L1947"
    pyFile := "Python/specialize.c"
    pyFns := ["binary_op_fail_kind"]
    statement := "binary_op_fail_kind satisfies exact postconditions on 5 concrete branch path(s)"
    source := "Python/specialize.c:1947-2129"
    status := .proven
    prop := ``c_Python_specialize_c_binary_op_fail_kind_L1947_spec
    thm := some ``c_Python_specialize_c_binary_op_fail_kind_L1947_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-BinaryOp-L2372"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_BinaryOp"]
    statement := "_Py_Specialize_BinaryOp satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/specialize.c:2372-2502"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_BinaryOp_L2372_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_BinaryOp_L2372_thm },
  { id := "c-wp-Python-specialize-c-compare-op-fail-kind-L2507"
    pyFile := "Python/specialize.c"
    pyFns := ["compare_op_fail_kind"]
    statement := "compare_op_fail_kind satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/specialize.c:2507-2537"
    status := .proven
    prop := ``c_Python_specialize_c_compare_op_fail_kind_L2507_spec
    thm := some ``c_Python_specialize_c_compare_op_fail_kind_L2507_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-CompareOp-L2541"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_CompareOp"]
    statement := "_Py_Specialize_CompareOp satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/specialize.c:2541-2587"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_CompareOp_L2541_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_CompareOp_L2541_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-ForIter-L2711"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_ForIter"]
    statement := "_Py_Specialize_ForIter satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/specialize.c:2711-2769"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_ForIter_L2711_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_ForIter_L2711_thm },
  { id := "c-wp-Python-specialize-c-Py-Specialize-ToBool-L2872"
    pyFile := "Python/specialize.c"
    pyFns := ["_Py_Specialize_ToBool"]
    statement := "_Py_Specialize_ToBool satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/specialize.c:2872-2924"
    status := .proven
    prop := ``c_Python_specialize_c__Py_Specialize_ToBool_L2872_spec
    thm := some ``c_Python_specialize_c__Py_Specialize_ToBool_L2872_thm }
]

end PyLean.CWP.CWave29at
