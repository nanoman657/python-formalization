import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave26c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/ceval_gil.c:912-917` (`clear_pending_handling_thread`). -/
def c_Python_ceval_gil_c_clear_pending_handling_thread_L912_fn : CFunc :=
  { name := "clear_pending_handling_thread"
    pyFile := "Python/ceval_gil.c"
    lineStart := 912
    lineEnd := 917
    params := ["pending"]
    body := (.assignField (.var "pending") "handling_thread" (.int 0)) }

def c_Python_ceval_gil_c_clear_pending_handling_thread_L912_spec : Prop :=
  ∀ (h : CHeap) (o_pending : Nat),
    (callCFuncHeap c_Python_ceval_gil_c_clear_pending_handling_thread_L912_fn [(CVal.ptr o_pending)] h).fields o_pending "handling_thread" = (CVal.int 0) ∧
    (∀ f' : String, f' ≠ "handling_thread" → (callCFuncHeap c_Python_ceval_gil_c_clear_pending_handling_thread_L912_fn [(CVal.ptr o_pending)] h).fields o_pending f' = h.fields o_pending f')

theorem c_Python_ceval_gil_c_clear_pending_handling_thread_L912_thm : c_Python_ceval_gil_c_clear_pending_handling_thread_L912_spec := by unfold c_Python_ceval_gil_c_clear_pending_handling_thread_L912_spec c_Python_ceval_gil_c_clear_pending_handling_thread_L912_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:920-976` (`make_pending_calls`). -/
def c_Python_ceval_gil_c_make_pending_calls_L920_fn : CFunc :=
  { name := "make_pending_calls"
    pyFile := "Python/ceval_gil.c"
    lineStart := 920
    lineEnd := 976
    params := ["tstate"]
    body := (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.assignLocal "pending" (.unop .addr (.field (.field (.var "interp") "ceval") "pending"))) (.seq (.assignLocal "pending_main" (.unop .addr (.field (.field (.var "_PyRuntime") "ceval") "pending_mainthread"))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "pending") "mutex"))])) (.seq (.ifElse (.binop .ne (.field (.var "pending") "handling_thread") (.int 0)) (.seq (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.field (.var "pending") "handling_thread"), (.binop .shl (.int 1) (.int 2))])) (.seq (.exprStmt (.call "_Py_unset_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 2))])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "pending") "mutex"))])) (.ret (.int 0))))) .nop) (.seq (.assignField (.var "pending") "handling_thread" (.var "tstate")) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "pending") "mutex"))])) (.seq (.exprStmt (.call "unsignal_pending_calls" [(.var "tstate"), (.var "interp")])) (.seq (.ifElse (.binop .ne (.call "_make_pending_calls" [(.var "pending"), (.unop .addr (.var "npending"))]) (.int 0)) (.seq (.exprStmt (.call "clear_pending_handling_thread" [(.var "pending")])) (.seq (.exprStmt (.call "signal_pending_calls" [(.var "tstate"), (.var "interp")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.ifElse (.binop .gt (.var "npending") (.int 0)) (.exprStmt (.call "signal_pending_calls" [(.var "tstate"), (.var "interp")])) .nop) (.seq (.ifElse (.binop .and (.call "_Py_IsMainThread" []) (.call "_Py_IsMainInterpreter" [(.var "interp")])) (.seq (.ifElse (.binop .ne (.call "_make_pending_calls" [(.var "pending_main"), (.unop .addr (.var "npending"))]) (.int 0)) (.seq (.exprStmt (.call "clear_pending_handling_thread" [(.var "pending")])) (.seq (.exprStmt (.call "signal_pending_calls" [(.var "tstate"), (.var "interp")])) (.ret (.unop .neg (.int 1))))) .nop) (.ifElse (.binop .gt (.var "npending") (.int 0)) (.exprStmt (.call "signal_pending_calls" [(.var "tstate"), (.var "interp")])) .nop)) .nop) (.seq (.exprStmt (.call "clear_pending_handling_thread" [(.var "pending")])) (.ret (.int 0)))))))))))))) }

def c_Python_ceval_gil_c_make_pending_calls_L920_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "pending")) "mutex"))] h; (((evalBinOp .ne (fieldVal s_1.2 (evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "pending")) "handling_thread") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c_make_pending_calls_L920_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal h (evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "pending")) "mutex"))] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal (setFieldVal s_1.2 (evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "pending")) "handling_thread" (CVal.ptr o_tstate)) (evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "pending")) "mutex"))] (setFieldVal s_1.2 (evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "pending")) "handling_thread" (CVal.ptr o_tstate)); let s_3 := defaultCEnv "unsignal_pending_calls" [(CVal.ptr o_tstate), (h.fields o_tstate "interp")] s_2.2; let s_4 := defaultCEnv "_make_pending_calls" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "pending")), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .ne (fieldVal s_1.2 (evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_tstate "interp") "ceval") "pending")) "handling_thread") (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c_make_pending_calls_L920_fn [(CVal.ptr o_tstate)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_ceval_gil_c_make_pending_calls_L920_thm : c_Python_ceval_gil_c_make_pending_calls_L920_spec := by unfold c_Python_ceval_gil_c_make_pending_calls_L920_spec c_Python_ceval_gil_c_make_pending_calls_L920_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:980-986` (`_Py_set_eval_breaker_bit_all`). -/
def c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_fn (fuel : Nat) : CFunc :=
  { name := "_Py_set_eval_breaker_bit_all"
    pyFile := "Python/ceval_gil.c"
    lineStart := 980
    lineEnd := 986
    params := ["interp", "bit"]
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "tstate" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "tstate") (.seq (.exprStmt (.call "_Py_set_eval_breaker_bit" [(.var "tstate"), (.var "bit")])) (.assignLocal "tstate" (.field (.var "tstate") "next"))))) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex"))])))) }

def c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat) (a_bit : CVal),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "runtime") "interpreters") "mutex")), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "runtime") "interpreters") "mutex"))] s_1.2; (((fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head")).truthy = false → ((callCFuncHeap (c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_fn (fuel + 2)) [(CVal.ptr o_interp), a_bit] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_fn (fuel + 2)) [(CVal.ptr o_interp), a_bit] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "runtime") "interpreters") "mutex")), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_set_eval_breaker_bit" [(fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head"), a_bit] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_interp "runtime") "interpreters") "mutex"))] s_2.2; (((fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head")).truthy = true → ((fieldVal s_2.2 (fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head") "next")).truthy = false → ((callCFuncHeap (c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_fn (fuel + 2)) [(CVal.ptr o_interp), a_bit] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_fn (fuel + 2)) [(CVal.ptr o_interp), a_bit] h).exc = (s_3.2).exc)))

theorem c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_thm : c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_spec := by unfold c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_spec c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:989-995` (`_Py_unset_eval_breaker_bit_all`). -/
def c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_fn (fuel : Nat) : CFunc :=
  { name := "_Py_unset_eval_breaker_bit_all"
    pyFile := "Python/ceval_gil.c"
    lineStart := 989
    lineEnd := 995
    params := ["interp", "bit"]
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "tstate" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "tstate") (.seq (.exprStmt (.call "_Py_unset_eval_breaker_bit" [(.var "tstate"), (.var "bit")])) (.assignLocal "tstate" (.field (.var "tstate") "next"))))) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex"))])))) }

def c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat) (a_bit : CVal),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "runtime") "interpreters") "mutex")), (CVal.int 0)] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "runtime") "interpreters") "mutex"))] s_1.2; (((fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head")).truthy = false → ((callCFuncHeap (c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_fn (fuel + 2)) [(CVal.ptr o_interp), a_bit] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_fn (fuel + 2)) [(CVal.ptr o_interp), a_bit] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "runtime") "interpreters") "mutex")), (CVal.int 0)] h; let s_2 := defaultCEnv "_Py_unset_eval_breaker_bit" [(fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head"), a_bit] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_interp "runtime") "interpreters") "mutex"))] s_2.2; (((fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head")).truthy = true → ((fieldVal s_2.2 (fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head") "next")).truthy = false → ((callCFuncHeap (c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_fn (fuel + 2)) [(CVal.ptr o_interp), a_bit] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_fn (fuel + 2)) [(CVal.ptr o_interp), a_bit] h).exc = (s_3.2).exc)))

theorem c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_thm : c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_spec := by unfold c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_spec c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:1059-1071` (`Py_MakePendingCalls`). -/
def c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_fn : CFunc :=
  { name := "Py_MakePendingCalls"
    pyFile := "Python/ceval_gil.c"
    lineStart := 1059
    lineEnd := 1071
    params := []
    body := (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyThreadState_CheckConsistency" [(.var "tstate")])])) (.seq (.ifElse (.binop .or (.unop .not (.call "_Py_IsMainThread" [])) (.unop .not (.call "_Py_IsMainInterpreter" [(.field (.var "tstate") "interp")]))) (.ret (.int 0)) .nop) (.ret (.call "_PyEval_MakePendingCalls" [(.var "tstate")])))))) }

def c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyThreadState_CheckConsistency" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_IsMainThread" [] s_3.2; let s_5 := defaultCEnv "_Py_IsMainInterpreter" [(fieldVal s_4.2 s_2.1 "interp")] s_4.2; (((evalBinOp .or (evalUnOp .not s_4.1) (evalUnOp .not s_5.1))).truthy = true → (callCFuncRet c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_AssertHoldsTstateFunc" [(CVal.str "__func__")] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyThreadState_CheckConsistency" [s_2.1] s_2.2; let s_4 := defaultCEnv "_Py_IsMainThread" [] s_3.2; let s_5 := defaultCEnv "_Py_IsMainInterpreter" [(fieldVal s_4.2 s_2.1 "interp")] s_4.2; let s_6 := defaultCEnv "_PyEval_MakePendingCalls" [s_2.1] s_5.2; (((evalBinOp .or (evalUnOp .not s_4.1) (evalUnOp .not s_5.1))).truthy = false → (callCFuncRet c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_fn [] h = s_6.1)))

theorem c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_thm : c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_spec := by unfold c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_spec c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:1133-1150` (`_PyEval_EnableGILPermanent`). -/
def c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_fn : CFunc :=
  { name := "_PyEval_EnableGILPermanent"
    pyFile := "Python/ceval_gil.c"
    lineStart := 1133
    lineEnd := 1150
    params := ["tstate"]
    body := (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.field (.var "tstate") "interp")]) (.seq (.ifElse (.binop .ne (.field (.var "config") "enable_gil") (.int (-1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "gil" (.field (.field (.field (.var "tstate") "interp") "ceval") "gil")) (.seq (.exprStmt (.call "__cwp_assert" [(.call "current_thread_holds_gil" [(.var "gil"), (.var "tstate")])])) (.seq (.callAssign "enabled" "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.var "gil") "enabled"))]) (.seq (.ifElse (.binop .eq (.var "enabled") (.int 2147483647)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_atomic_store_int_relaxed" [(.unop .addr (.field (.var "gil") "enabled")), (.int 2147483647)])) (.ret (.int 1))))))))) }

def c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "enable_gil") (CVal.int (-1)))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "current_thread_holds_gil" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil"), (CVal.ptr o_tstate)] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil") "enabled"))] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "enable_gil") (CVal.int (-1)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 2147483647))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "current_thread_holds_gil" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil"), (CVal.ptr o_tstate)] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil") "enabled"))] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "enable_gil") (CVal.int (-1)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 2147483647))).truthy = false → (callCFuncRet c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_fn [(CVal.ptr o_tstate)] h = (CVal.int 1))))

theorem c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_thm : c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_spec := by unfold c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_spec c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_fn; c_wp_loop

/-- Mirror of `Python/compile.c:461-484` (`_PyCompile_DictAddObj`). -/
def c_Python_compile_c__PyCompile_DictAddObj_L461_fn : CFunc :=
  { name := "_PyCompile_DictAddObj"
    pyFile := "Python/compile.c"
    lineStart := 461
    lineEnd := 484
    params := ["dict", "o"]
    body := (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "dict"), (.var "o"), (.unop .addr (.var "v"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.var "v")) (.seq (.callAssign "arg" "__cwp_PyDict_GET_SIZE" [(.var "dict")]) (.seq (.callAssign "v" "PyLong_FromSsize_t" [(.var "arg")]) (.seq (.ifElse (.unop .not (.var "v")) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "dict"), (.var "o"), (.var "v")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.ret (.unop .neg (.int 1)))) .nop)))) (.callAssign "arg" "PyLong_AsLong" [(.var "v")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.ret (.var "arg"))))) }

def c_Python_compile_c__PyCompile_DictAddObj_L461_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_o : CVal),
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, a_o, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_DictAddObj_L461_fn [a_dict, a_o] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] s_1.2; let s_3 := defaultCEnv "PyLong_FromSsize_t" [s_2.1] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_DictAddObj_L461_fn [a_dict, a_o] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] s_1.2; let s_3 := defaultCEnv "PyLong_FromSsize_t" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [a_dict, a_o, s_3.1] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_DictAddObj_L461_fn [a_dict, a_o] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemRef" [a_dict, a_o, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] s_1.2; let s_3 := defaultCEnv "PyLong_FromSsize_t" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [a_dict, a_o, s_3.1] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_DictAddObj_L461_fn [a_dict, a_o] h = s_2.1)))

theorem c_Python_compile_c__PyCompile_DictAddObj_L461_thm : c_Python_compile_c__PyCompile_DictAddObj_L461_spec := by unfold c_Python_compile_c__PyCompile_DictAddObj_L461_spec c_Python_compile_c__PyCompile_DictAddObj_L461_fn; c_wp_loop

/-- Mirror of `Python/compile.c:820-837` (`_PyCompile_InExceptionHandler`). -/
def c_Python_compile_c__PyCompile_InExceptionHandler_L820_fn (fuel : Nat) : CFunc :=
  { name := "_PyCompile_InExceptionHandler"
    pyFile := "Python/compile.c"
    lineStart := 820
    lineEnd := 837
    params := ["c"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.field (.var "c") "u") "u_nfblocks")) (.seq (.seq (.assignLocal "block" (.unop .addr (.index (.field (.field (.var "c") "u") "u_fblock") (.var "i")))) (.switch (.field (.var "block") "fb_type") [(3, .nop)] .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_compile_c__PyCompile_InExceptionHandler_L820_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_c : Nat),
    (((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_c "u") "u_nfblocks"))).truthy = false → (callCFuncRet (c_Python_compile_c__PyCompile_InExceptionHandler_L820_fn (fuel + 2)) [(CVal.ptr o_c)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_c "u") "u_nfblocks"))).truthy = true → (fieldVal h (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_c "u") "u_fblock") (CVal.int 0))) "fb_type") = CVal.int 3 → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal h (h.fields o_c "u") "u_nfblocks"))).truthy = false → (callCFuncRet (c_Python_compile_c__PyCompile_InExceptionHandler_L820_fn (fuel + 2)) [(CVal.ptr o_c)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (fieldVal h (h.fields o_c "u") "u_nfblocks"))).truthy = true → (∀ k ∈ [3], (fieldVal h (evalUnOp .addr (indexVal h (fieldVal h (h.fields o_c "u") "u_fblock") (CVal.int 0))) "fb_type") ≠ CVal.int k) → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (fieldVal h (h.fields o_c "u") "u_nfblocks"))).truthy = false → (callCFuncRet (c_Python_compile_c__PyCompile_InExceptionHandler_L820_fn (fuel + 2)) [(CVal.ptr o_c)] h = (CVal.int 0)))

theorem c_Python_compile_c__PyCompile_InExceptionHandler_L820_thm : c_Python_compile_c__PyCompile_InExceptionHandler_L820_spec := by unfold c_Python_compile_c__PyCompile_InExceptionHandler_L820_spec c_Python_compile_c__PyCompile_InExceptionHandler_L820_fn; c_wp_loop

/-- Mirror of `Python/compile.c:911-934` (`_PyCompile_GetRefType`). -/
def c_Python_compile_c__PyCompile_GetRefType_L911_fn : CFunc :=
  { name := "_PyCompile_GetRefType"
    pyFile := "Python/compile.c"
    lineStart := 911
    lineEnd := 934
    params := ["c", "name"]
    body := (.seq (.ifElse (.binop .and (.binop .eq (.field (.field (.var "c") "u") "u_scope_type") (.int 1)) (.binop .or (.binop .or (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.str "__class__")]) (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.str "__classdict__")])) (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.str "__conditional_annotations__")]))) (.ret (.int 5)) .nop) (.seq (.assignLocal "ste" (.field (.field (.var "c") "u") "u_ste")) (.seq (.callAssign "scope" "_PyST_GetScope" [(.var "ste"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "scope") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "_PyST_GetScope(name=%R) failed: unknown scope in unit %S (%R); symbols: %R; loca"), (.var "name"), (.field (.field (.field (.var "c") "u") "u_metadata") "u_name"), (.field (.var "ste") "ste_id"), (.field (.var "ste") "ste_symbols"), (.field (.field (.field (.var "c") "u") "u_metadata") "u_varnames")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.var "scope")))))) }

def c_Python_compile_c__PyCompile_GetRefType_L911_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__class__")] h; let s_2 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__classdict__")] s_1.2; let s_3 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__conditional_annotations__")] s_2.2; (((evalBinOp .and (evalBinOp .eq (fieldVal h (h.fields o_c "u") "u_scope_type") (CVal.int 1)) (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_3.1))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_GetRefType_L911_fn [(CVal.ptr o_c), a_name] h = (CVal.int 5)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__class__")] h; let s_2 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__classdict__")] s_1.2; let s_3 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__conditional_annotations__")] s_2.2; let s_4 := defaultCEnv "_PyST_GetScope" [(fieldVal s_3.2 (s_3.2.fields o_c "u") "u_ste"), a_name] s_3.2; (((evalBinOp .and (evalBinOp .eq (fieldVal h (h.fields o_c "u") "u_scope_type") (CVal.int 1)) (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_3.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_compile_c__PyCompile_GetRefType_L911_fn [(CVal.ptr o_c), a_name] h).exc.isSome = true ∧ callCFuncRet c_Python_compile_c__PyCompile_GetRefType_L911_fn [(CVal.ptr o_c), a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__class__")] h; let s_2 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__classdict__")] s_1.2; let s_3 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (CVal.str "__conditional_annotations__")] s_2.2; let s_4 := defaultCEnv "_PyST_GetScope" [(fieldVal s_3.2 (s_3.2.fields o_c "u") "u_ste"), a_name] s_3.2; (((evalBinOp .and (evalBinOp .eq (fieldVal h (h.fields o_c "u") "u_scope_type") (CVal.int 1)) (evalBinOp .or (evalBinOp .or s_1.1 s_2.1) s_3.1))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_GetRefType_L911_fn [(CVal.ptr o_c), a_name] h = s_4.1)))

theorem c_Python_compile_c__PyCompile_GetRefType_L911_thm : c_Python_compile_c__PyCompile_GetRefType_L911_spec := by unfold c_Python_compile_c__PyCompile_GetRefType_L911_spec c_Python_compile_c__PyCompile_GetRefType_L911_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1240-1253` (`_PyCompile_Error`). -/
def c_Python_compile_c__PyCompile_Error_L1240_fn : CFunc :=
  { name := "_PyCompile_Error"
    pyFile := "Python/compile.c"
    lineStart := 1240
    lineEnd := 1253
    params := ["c", "loc", "format"]
    body := (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.callAssign "msg" "PyUnicode_FromFormatV" [(.var "format"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyErr_RaiseSyntaxError" [(.var "msg"), (.field (.var "c") "c_filename"), (.field (.var "loc") "lineno"), (.binop .add (.field (.var "loc") "col_offset") (.int 1)), (.field (.var "loc") "end_lineno"), (.binop .add (.field (.var "loc") "end_col_offset") (.int 1))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msg")])) (.ret (.unop .neg (.int 1))))))))) }

def c_Python_compile_c__PyCompile_Error_L1240_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (o_loc : Nat) (a_format : CVal),
    (let s_1 := defaultCEnv "__builtin_va_start" [CVal.null, a_format] h; let s_2 := defaultCEnv "PyUnicode_FromFormatV" [a_format, CVal.null] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_Error_L1240_fn [(CVal.ptr o_c), (CVal.ptr o_loc), a_format] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__builtin_va_start" [CVal.null, a_format] h; let s_2 := defaultCEnv "PyUnicode_FromFormatV" [a_format, CVal.null] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_Error_L1240_fn [(CVal.ptr o_c), (CVal.ptr o_loc), a_format] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_compile_c__PyCompile_Error_L1240_thm : c_Python_compile_c__PyCompile_Error_L1240_spec := by unfold c_Python_compile_c__PyCompile_Error_L1240_spec c_Python_compile_c__PyCompile_Error_L1240_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1260-1277` (`_PyCompile_Warn`). -/
def c_Python_compile_c__PyCompile_Warn_L1260_fn : CFunc :=
  { name := "_PyCompile_Warn"
    pyFile := "Python/compile.c"
    lineStart := 1260
    lineEnd := 1277
    params := ["c", "loc", "format"]
    body := (.seq (.ifElse (.field (.var "c") "c_disable_warning") (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.callAssign "msg" "PyUnicode_FromFormatV" [(.var "format"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "_PyErr_EmitSyntaxWarning" [(.var "msg"), (.field (.var "c") "c_filename"), (.field (.var "loc") "lineno"), (.binop .add (.field (.var "loc") "col_offset") (.int 1)), (.field (.var "loc") "end_lineno"), (.binop .add (.field (.var "loc") "end_col_offset") (.int 1)), (.field (.var "c") "c_module")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msg")])) (.ret (.var "ret"))))))))) }

def c_Python_compile_c__PyCompile_Warn_L1260_spec : Prop :=
  ∀ (h : CHeap) (o_c : Nat) (o_loc : Nat) (a_format : CVal),
    (((h.fields o_c "c_disable_warning")).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_Warn_L1260_fn [(CVal.ptr o_c), (CVal.ptr o_loc), a_format] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__builtin_va_start" [CVal.null, a_format] h; let s_2 := defaultCEnv "PyUnicode_FromFormatV" [a_format, CVal.null] s_1.2; (((h.fields o_c "c_disable_warning")).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_Warn_L1260_fn [(CVal.ptr o_c), (CVal.ptr o_loc), a_format] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__builtin_va_start" [CVal.null, a_format] h; let s_2 := defaultCEnv "PyUnicode_FromFormatV" [a_format, CVal.null] s_1.2; let s_3 := defaultCEnv "__builtin_va_end" [CVal.null] s_2.2; let s_4 := defaultCEnv "_PyErr_EmitSyntaxWarning" [s_2.1, (s_3.2.fields o_c "c_filename"), (s_3.2.fields o_loc "lineno"), (evalBinOp .add (s_3.2.fields o_loc "col_offset") (CVal.int 1)), (s_3.2.fields o_loc "end_lineno"), (evalBinOp .add (s_3.2.fields o_loc "end_col_offset") (CVal.int 1)), (s_3.2.fields o_c "c_module")] s_3.2; (((h.fields o_c "c_disable_warning")).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_Warn_L1260_fn [(CVal.ptr o_c), (CVal.ptr o_loc), a_format] h = s_4.1)))

theorem c_Python_compile_c__PyCompile_Warn_L1260_thm : c_Python_compile_c__PyCompile_Warn_L1260_spec := by unfold c_Python_compile_c__PyCompile_Warn_L1260_spec c_Python_compile_c__PyCompile_Warn_L1260_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1404-1426` (`consts_dict_keys_inorder`). -/
def c_Python_compile_c_consts_dict_keys_inorder_L1404_fn (fuel : Nat) : CFunc :=
  { name := "consts_dict_keys_inorder"
    pyFile := "Python/compile.c"
    lineStart := 1404
    lineEnd := 1426
    params := ["dict"]
    body := (.seq (.seq (.assignLocal "pos" (.int 0)) (.callAssign "size" "__cwp_PyDict_GET_SIZE" [(.var "dict")])) (.seq (.callAssign "consts" "PyList_New" [(.var "size")]) (.seq (.ifElse (.binop .eq (.var "consts") (.int 0)) (.ret (.int 0)) .nop) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "dict"), (.unop .addr (.var "pos")), (.unop .addr (.var "k")), (.unop .addr (.var "v"))]) (.seq (.exprStmt (.call "__cwp_assert" [(.call "__cwp_Py_IS_TYPE" [(.var "v"), (.unop .addr (.var "PyLong_Type"))])])) (.seq (.callAssign "i" "PyLong_AsLong" [(.var "v")]) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "k"), (.unop .addr (.var "PyTuple_Type"))]) (.callAssign "k" "__cwp_PyTuple_GET_ITEM" [(.var "k"), (.int 1)]) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "i") (.var "size"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "i") (.int 0))])) (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "consts"), (.var "i"), (.call "__cwp_Py_NewRef" [(.var "k")])])))))))) (.ret (.var "consts")))))) }

def c_Python_compile_c_consts_dict_keys_inorder_L1404_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_dict : CVal),
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] h; let s_2 := defaultCEnv "PyList_New" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_compile_c_consts_dict_keys_inorder_L1404_fn (fuel + 2)) [a_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] h; let s_2 := defaultCEnv "PyList_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [a_dict, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → (callCFuncRet (c_Python_compile_c_consts_dict_keys_inorder_L1404_fn (fuel + 2)) [a_dict] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] h; let s_2 := defaultCEnv "PyList_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [a_dict, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [CVal.null, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyLong_AsLong" [CVal.null] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [CVal.null, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [CVal.null, (CVal.int 1)] s_6.2; let s_8 := defaultCEnv "__cwp_Py_NewRef" [s_7.1] s_7.2; let s_9 := defaultCEnv "__cwp_PyList_SET_ITEM" [s_2.1, s_5.1, s_8.1] s_8.2; let s_10 := defaultCEnv "PyDict_Next" [a_dict, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr s_7.1), (evalUnOp .addr CVal.null)] s_9.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (s_6.1).truthy = true → (s_10.1).truthy = false → (callCFuncRet (c_Python_compile_c_consts_dict_keys_inorder_L1404_fn (fuel + 2)) [a_dict] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [a_dict] h; let s_2 := defaultCEnv "PyList_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_Next" [a_dict, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [CVal.null, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "PyLong_AsLong" [CVal.null] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [CVal.null, (evalUnOp .addr CVal.null)] s_5.2; let s_7 := defaultCEnv "__cwp_Py_NewRef" [CVal.null] s_6.2; let s_8 := defaultCEnv "__cwp_PyList_SET_ITEM" [s_2.1, s_5.1, s_7.1] s_7.2; let s_9 := defaultCEnv "PyDict_Next" [a_dict, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_8.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (s_6.1).truthy = false → (s_9.1).truthy = false → (callCFuncRet (c_Python_compile_c_consts_dict_keys_inorder_L1404_fn (fuel + 2)) [a_dict] h = s_2.1)))

theorem c_Python_compile_c_consts_dict_keys_inorder_L1404_thm : c_Python_compile_c_consts_dict_keys_inorder_L1404_spec := by unfold c_Python_compile_c_consts_dict_keys_inorder_L1404_spec c_Python_compile_c_consts_dict_keys_inorder_L1404_fn; c_wp_loop

/-- Mirror of `Python/compile.c:1544-1562` (`_PyCompile_AstPreprocess`). -/
def c_Python_compile_c__PyCompile_AstPreprocess_L1544_fn : CFunc :=
  { name := "_PyCompile_AstPreprocess"
    pyFile := "Python/compile.c"
    lineStart := 1544
    lineEnd := 1562
    params := ["mod", "filename", "cf", "optimize", "arena", "no_const_folding", "module"]
    body := (.seq (.ifElse (.unop .not (.call "_PyFuture_FromAST" [(.var "mod"), (.var "filename"), (.unop .addr (.var "future"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "flags" (.binop .bor (.field (.var "future") "ff_features") (.field (.var "cf") "cf_flags"))) (.seq (.ifElse (.binop .eq (.var "optimize") (.unop .neg (.int 1))) (.assignLocal "optimize" (.field (.call "_Py_GetConfig" []) "optimization_level")) .nop) (.seq (.ifElse (.unop .not (.call "_PyAST_Preprocess" [(.var "mod"), (.var "arena"), (.var "filename"), (.var "optimize"), (.var "flags"), (.var "no_const_folding"), (.int 0)])) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))) }

def c_Python_compile_c__PyCompile_AstPreprocess_L1544_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_filename : CVal) (o_cf : Nat) (a_optimize : CVal) (a_arena : CVal) (a_no_const_folding : CVal) (a_module : CVal),
    (let s_1 := defaultCEnv "_PyFuture_FromAST" [a_mod, a_filename, (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_AstPreprocess_L1544_fn [a_mod, a_filename, (CVal.ptr o_cf), a_optimize, a_arena, a_no_const_folding, a_module] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyFuture_FromAST" [a_mod, a_filename, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_GetConfig" [] s_1.2; let s_3 := defaultCEnv "_PyAST_Preprocess" [a_mod, a_arena, a_filename, (fieldVal s_2.2 s_2.1 "optimization_level"), (evalBinOp .bor (fieldVal s_1.2 CVal.null "ff_features") (s_1.2.fields o_cf "cf_flags")), a_no_const_folding, (CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_optimize (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_AstPreprocess_L1544_fn [a_mod, a_filename, (CVal.ptr o_cf), a_optimize, a_arena, a_no_const_folding, a_module] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyFuture_FromAST" [a_mod, a_filename, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_GetConfig" [] s_1.2; let s_3 := defaultCEnv "_PyAST_Preprocess" [a_mod, a_arena, a_filename, (fieldVal s_2.2 s_2.1 "optimization_level"), (evalBinOp .bor (fieldVal s_1.2 CVal.null "ff_features") (s_1.2.fields o_cf "cf_flags")), a_no_const_folding, (CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_optimize (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_AstPreprocess_L1544_fn [a_mod, a_filename, (CVal.ptr o_cf), a_optimize, a_arena, a_no_const_folding, a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFuture_FromAST" [a_mod, a_filename, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyAST_Preprocess" [a_mod, a_arena, a_filename, a_optimize, (evalBinOp .bor (fieldVal s_1.2 CVal.null "ff_features") (s_1.2.fields o_cf "cf_flags")), a_no_const_folding, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_optimize (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_compile_c__PyCompile_AstPreprocess_L1544_fn [a_mod, a_filename, (CVal.ptr o_cf), a_optimize, a_arena, a_no_const_folding, a_module] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyFuture_FromAST" [a_mod, a_filename, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyAST_Preprocess" [a_mod, a_arena, a_filename, a_optimize, (evalBinOp .bor (fieldVal s_1.2 CVal.null "ff_features") (s_1.2.fields o_cf "cf_flags")), a_no_const_folding, (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq a_optimize (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Python_compile_c__PyCompile_AstPreprocess_L1544_fn [a_mod, a_filename, (CVal.ptr o_cf), a_optimize, a_arena, a_no_const_folding, a_module] h = (CVal.int 0))))

theorem c_Python_compile_c__PyCompile_AstPreprocess_L1544_thm : c_Python_compile_c__PyCompile_AstPreprocess_L1544_spec := by unfold c_Python_compile_c__PyCompile_AstPreprocess_L1544_spec c_Python_compile_c__PyCompile_AstPreprocess_L1544_fn; c_wp_loop

/-- Mirror of `Python/ceval_gil.c:1153-1192` (`_PyEval_DisableGIL`). -/
def c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_fn : CFunc :=
  { name := "_PyEval_DisableGIL"
    pyFile := "Python/ceval_gil.c"
    lineStart := 1153
    lineEnd := 1192
    params := ["tstate"]
    body := (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.field (.var "tstate") "interp")]) (.seq (.ifElse (.binop .ne (.field (.var "config") "enable_gil") (.int (-1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "gil" (.field (.field (.field (.var "tstate") "interp") "ceval") "gil")) (.seq (.exprStmt (.call "__cwp_assert" [(.call "current_thread_holds_gil" [(.var "gil"), (.var "tstate")])])) (.seq (.callAssign "enabled" "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.var "gil") "enabled"))]) (.seq (.ifElse (.binop .eq (.var "enabled") (.int 2147483647)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "enabled") (.int 1))])) (.seq (.assignLocal "enabled" (.binop .sub (.var "enabled") (.int 1))) (.seq (.exprStmt (.call "_Py_atomic_store_int_relaxed" [(.unop .addr (.field (.var "gil") "enabled")), (.var "enabled")])) (.seq (.ifElse (.binop .eq (.var "enabled") (.int 0)) (.seq (.exprStmt (.call "drop_gil_impl" [(.var "tstate"), (.var "gil")])) (.seq (.exprStmt (.call "_Py_unset_eval_breaker_bit" [(.var "tstate"), (.binop .shl (.int 1) (.int 0))])) (.ret (.int 1)))) .nop) (.ret (.int 0)))))))))))) }

def c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "enable_gil") (CVal.int (-1)))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "current_thread_holds_gil" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil"), (CVal.ptr o_tstate)] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil") "enabled"))] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "enable_gil") (CVal.int (-1)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 2147483647))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "current_thread_holds_gil" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil"), (CVal.ptr o_tstate)] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil") "enabled"))] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "enable_gil") (CVal.int (-1)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 2147483647))).truthy = false → ((evalBinOp .eq (evalBinOp .sub s_3.1 (CVal.int 1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_fn [(CVal.ptr o_tstate)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "current_thread_holds_gil" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil"), (CVal.ptr o_tstate)] s_1.2; let s_3 := defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_tstate "interp") "ceval") "gil") "enabled"))] s_2.2; (((evalBinOp .ne (fieldVal s_1.2 s_1.1 "enable_gil") (CVal.int (-1)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 2147483647))).truthy = false → ((evalBinOp .eq (evalBinOp .sub s_3.1 (CVal.int 1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_fn [(CVal.ptr o_tstate)] h = (CVal.int 0))))

theorem c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_thm : c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_spec := by unfold c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_spec c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_fn; c_wp_loop

/-- Mirror of `Python/errors.c:116-127` (`_PyErr_GetTopmostException`). -/
def c_Python_errors_c__PyErr_GetTopmostException_L116_fn (fuel : Nat) : CFunc :=
  { name := "_PyErr_GetTopmostException"
    pyFile := "Python/errors.c"
    lineStart := 116
    lineEnd := 127
    params := ["tstate"]
    body := (.seq (.assignLocal "exc_info" (.field (.var "tstate") "exc_info")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.whileLoop fuel (.binop .and (.binop .eq (.field (.var "exc_info") "exc_value") (.int 0)) (.binop .ne (.field (.var "exc_info") "previous_item") (.int 0))) (.assignLocal "exc_info" (.field (.var "exc_info") "previous_item"))) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "exc_info")))))) }

def c_Python_errors_c__PyErr_GetTopmostException_L116_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .and (evalBinOp .eq (fieldVal h (h.fields o_tstate "exc_info") "exc_value") (CVal.int 0)) (evalBinOp .ne (fieldVal h (h.fields o_tstate "exc_info") "previous_item") (CVal.int 0)))).truthy = false → (callCFuncRet (c_Python_errors_c__PyErr_GetTopmostException_L116_fn (fuel + 2)) [(CVal.ptr o_tstate)] h = (h.fields o_tstate "exc_info"))) ∧
    (((evalBinOp .and (evalBinOp .eq (fieldVal h (h.fields o_tstate "exc_info") "exc_value") (CVal.int 0)) (evalBinOp .ne (fieldVal h (h.fields o_tstate "exc_info") "previous_item") (CVal.int 0)))).truthy = true → ((evalBinOp .and (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_tstate "exc_info") "previous_item") "exc_value") (CVal.int 0)) (evalBinOp .ne (fieldVal h (fieldVal h (h.fields o_tstate "exc_info") "previous_item") "previous_item") (CVal.int 0)))).truthy = false → (callCFuncRet (c_Python_errors_c__PyErr_GetTopmostException_L116_fn (fuel + 2)) [(CVal.ptr o_tstate)] h = (fieldVal h (h.fields o_tstate "exc_info") "previous_item")))

theorem c_Python_errors_c__PyErr_GetTopmostException_L116_thm : c_Python_errors_c__PyErr_GetTopmostException_L116_spec := by unfold c_Python_errors_c__PyErr_GetTopmostException_L116_spec c_Python_errors_c__PyErr_GetTopmostException_L116_fn; c_wp_loop

/-- Mirror of `Python/errors.c:258-275` (`_PyErr_SetKeyError`). -/
def c_Python_errors_c__PyErr_SetKeyError_L258_fn : CFunc :=
  { name := "_PyErr_SetKeyError"
    pyFile := "Python/errors.c"
    lineStart := 258
    lineEnd := 275
    params := ["arg"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.seq (.callAssign "exc" "PyObject_CallOneArg" [(.var "PyExc_KeyError"), (.var "arg")]) (.seq (.ifElse (.unop .not (.var "exc")) (.ret .void) .nop) (.seq (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.call "_Py_TYPE_impl" [(.var "exc")]), (.var "exc")])) (.exprStmt (.call "Py_DECREF" [(.var "exc")]))))))) }

def c_Python_errors_c__PyErr_SetKeyError_L258_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_Clear" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_CallOneArg" [CVal.null, a_arg] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_SetKeyError_L258_fn [a_arg] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_Clear" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_CallOneArg" [CVal.null, a_arg] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [s_3.1] s_3.2; let s_5 := defaultCEnv "_PyErr_SetObject" [s_1.1, s_4.1, s_3.1] s_4.2; let s_6 := defaultCEnv "Py_DECREF" [s_3.1] s_5.2; (((evalUnOp .not s_3.1)).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_SetKeyError_L258_fn [a_arg] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_SetKeyError_L258_fn [a_arg] h).exc = (s_6.2).exc)))

theorem c_Python_errors_c__PyErr_SetKeyError_L258_thm : c_Python_errors_c__PyErr_SetKeyError_L258_spec := by unfold c_Python_errors_c__PyErr_SetKeyError_L258_spec c_Python_errors_c__PyErr_SetKeyError_L258_fn; c_wp_loop

/-- Mirror of `Python/errors.c:590-598` (`_PyErr_GetExcInfo`). -/
def c_Python_errors_c__PyErr_GetExcInfo_L590_fn : CFunc :=
  { name := "_PyErr_GetExcInfo"
    pyFile := "Python/errors.c"
    lineStart := 590
    lineEnd := 598
    params := ["tstate", "p_type", "p_value", "p_traceback"]
    body := (.seq (.callAssign "exc_info" "_PyErr_GetTopmostException" [(.var "tstate")]) (.seq (.exprStmt (.call "get_exc_type" [(.field (.var "exc_info") "exc_value")])) (.seq (.exprStmt (.call "_Py_XNewRef" [(.field (.var "exc_info") "exc_value")])) (.exprStmt (.call "get_exc_traceback" [(.field (.var "exc_info") "exc_value")]))))) }

def c_Python_errors_c__PyErr_GetExcInfo_L590_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_p_type : CVal) (a_p_value : CVal) (a_p_traceback : CVal),
    (let s_1 := defaultCEnv "_PyErr_GetTopmostException" [a_tstate] h; let s_2 := defaultCEnv "get_exc_type" [(fieldVal s_1.2 s_1.1 "exc_value")] s_1.2; let s_3 := defaultCEnv "_Py_XNewRef" [(fieldVal s_2.2 s_1.1 "exc_value")] s_2.2; let s_4 := defaultCEnv "get_exc_traceback" [(fieldVal s_3.2 s_1.1 "exc_value")] s_3.2; ((callCFuncHeap c_Python_errors_c__PyErr_GetExcInfo_L590_fn [a_tstate, a_p_type, a_p_value, a_p_traceback] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_GetExcInfo_L590_fn [a_tstate, a_p_type, a_p_value, a_p_traceback] h).exc = (s_4.2).exc))

theorem c_Python_errors_c__PyErr_GetExcInfo_L590_thm : c_Python_errors_c__PyErr_GetExcInfo_L590_spec := by unfold c_Python_errors_c__PyErr_GetExcInfo_L590_spec c_Python_errors_c__PyErr_GetExcInfo_L590_fn; c_wp_loop

/-- Mirror of `Python/errors.c:619-622` (`_PyErr_SetHandledException`). -/
def c_Python_errors_c__PyErr_SetHandledException_L619_fn : CFunc :=
  { name := "_PyErr_SetHandledException"
    pyFile := "Python/errors.c"
    lineStart := 619
    lineEnd := 622
    params := ["tstate", "exc"]
    body := (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.field (.var "tstate") "exc_info") "exc_value"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "_Py_XNewRef" [(.ite (.binop .eq (.var "exc") (.unop .addr (.opaque "Py_None" []))) (.int 0) (.var "exc"))])) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) }

def c_Python_errors_c__PyErr_SetHandledException_L619_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_exc : CVal),
    (let s_1 := defaultCEnv "_Py_XNewRef" [(if ((evalBinOp .eq a_exc (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy then ((CVal.int 0), h) else (a_exc, h)).1] (if ((evalBinOp .eq a_exc (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy then ((CVal.int 0), h) else (a_exc, h)).2; let s_2 := defaultCEnv "Py_XDECREF" [(evalUnOp .deref (evalUnOp .addr (fieldVal h (h.fields o_tstate "exc_info") "exc_value")))] s_1.2; ((callCFuncHeap c_Python_errors_c__PyErr_SetHandledException_L619_fn [(CVal.ptr o_tstate), a_exc] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_SetHandledException_L619_fn [(CVal.ptr o_tstate), a_exc] h).exc = (s_2.2).exc))

theorem c_Python_errors_c__PyErr_SetHandledException_L619_thm : c_Python_errors_c__PyErr_SetHandledException_L619_spec := by unfold c_Python_errors_c__PyErr_SetHandledException_L619_spec c_Python_errors_c__PyErr_SetHandledException_L619_fn; c_wp_loop

/-- Mirror of `Python/errors.c:650-671` (`_PyErr_StackItemToExcInfoTuple`). -/
def c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_fn : CFunc :=
  { name := "_PyErr_StackItemToExcInfoTuple"
    pyFile := "Python/errors.c"
    lineStart := 650
    lineEnd := 671
    params := ["err_info"]
    body := (.seq (.assignLocal "exc_value" (.field (.var "err_info") "exc_value")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "ret" "PyTuple_New" [(.int 3)]) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "exc_type" "get_exc_type" [(.var "exc_value")]) (.seq (.callAssign "exc_traceback" "get_exc_traceback" [(.var "exc_value")]) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "ret"), (.int 0), (.ite (.var "exc_type") (.var "exc_type") (.unop .addr (.opaque "Py_None" [])))])) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "ret"), (.int 1), (.ite (.var "exc_value") (.call "_Py_NewRef" [(.var "exc_value")]) (.unop .addr (.opaque "Py_None" [])))])) (.seq (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "ret"), (.int 2), (.ite (.var "exc_traceback") (.var "exc_traceback") (.unop .addr (.opaque "Py_None" [])))])) (.ret (.var "ret"))))))))))) }

def c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_spec : Prop :=
  ∀ (h : CHeap) (o_err_info : Nat),
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 3)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_fn [(CVal.ptr o_err_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(CVal.int 3)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_fn [(CVal.ptr o_err_info)] h = s_1.1)))

theorem c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_thm : c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_spec := by unfold c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_spec c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_fn; c_wp_loop

/-- Mirror of `Python/errors.c:680-709` (`_PyErr_ChainExceptions`). -/
def c_Python_errors_c__PyErr_ChainExceptions_L680_fn : CFunc :=
  { name := "_PyErr_ChainExceptions"
    pyFile := "Python/errors.c"
    lineStart := 680
    lineEnd := 709
    params := ["typ", "val", "tb"]
    body := (.seq (.ifElse (.binop .eq (.var "typ") (.int 0)) (.ret .void) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.unop .not (.binop .and (.call "PyType_Check" [(.var "typ")]) (.call "PyType_HasFeature" [(.var "typ"), (.binop .shl (.int 1) (.int 30))]))) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "_PyErr_ChainExceptions: exception %R is not a BaseException subclass"), (.var "typ")])) (.ret .void)) .nop) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.seq (.exprStmt (.call "_PyErr_NormalizeException" [(.var "tstate"), (.unop .addr (.var "typ")), (.unop .addr (.var "val")), (.unop .addr (.var "tb"))])) (.seq (.ifElse (.binop .ne (.var "tb") (.int 0)) (.seq (.exprStmt (.call "PyException_SetTraceback" [(.var "val"), (.var "tb")])) (.exprStmt (.call "Py_DECREF" [(.var "tb")]))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "typ")])) (.seq (.callAssign "exc2" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "PyException_SetContext" [(.var "exc2"), (.var "val")])) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc2")]))))))) (.exprStmt (.call "_PyErr_Restore" [(.var "tstate"), (.var "typ"), (.var "val"), (.var "tb")])))))) }

def c_Python_errors_c__PyErr_ChainExceptions_L680_spec : Prop :=
  ∀ (h : CHeap) (a_typ : CVal) (a_val : CVal) (a_tb : CVal),
    (((evalBinOp .eq a_typ (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_ChainExceptions_L680_fn [a_typ, a_val, a_tb] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyType_Check" [a_typ] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [a_typ, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_2.2; (((evalBinOp .eq a_typ (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .and s_2.1 s_3.1))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_ChainExceptions_L680_fn [a_typ, a_val, a_tb] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyType_Check" [a_typ] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [a_typ, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_3.2; let s_5 := defaultCEnv "_PyErr_NormalizeException" [s_1.1, (evalUnOp .addr a_typ), (evalUnOp .addr a_val), (evalUnOp .addr a_tb)] s_4.2; let s_6 := defaultCEnv "PyException_SetTraceback" [a_val, a_tb] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [a_tb] s_6.2; let s_8 := defaultCEnv "Py_DECREF" [a_typ] s_7.2; let s_9 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_8.2; let s_10 := defaultCEnv "PyException_SetContext" [s_9.1, a_val] s_9.2; let s_11 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_9.1] s_10.2; (((evalBinOp .eq a_typ (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .and s_2.1 s_3.1))).truthy = false → (s_4.1).truthy = true → ((evalBinOp .ne a_tb (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions_L680_fn [a_typ, a_val, a_tb] h).fields = (s_11.2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions_L680_fn [a_typ, a_val, a_tb] h).exc = (s_11.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyType_Check" [a_typ] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [a_typ, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_3.2; let s_5 := defaultCEnv "_PyErr_NormalizeException" [s_1.1, (evalUnOp .addr a_typ), (evalUnOp .addr a_val), (evalUnOp .addr a_tb)] s_4.2; let s_6 := defaultCEnv "Py_DECREF" [a_typ] s_5.2; let s_7 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_6.2; let s_8 := defaultCEnv "PyException_SetContext" [s_7.1, a_val] s_7.2; let s_9 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_7.1] s_8.2; (((evalBinOp .eq a_typ (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .and s_2.1 s_3.1))).truthy = false → (s_4.1).truthy = true → ((evalBinOp .ne a_tb (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions_L680_fn [a_typ, a_val, a_tb] h).fields = (s_9.2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions_L680_fn [a_typ, a_val, a_tb] h).exc = (s_9.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyType_Check" [a_typ] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [a_typ, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_3.2; let s_5 := defaultCEnv "_PyErr_Restore" [s_1.1, a_typ, a_val, a_tb] s_4.2; (((evalBinOp .eq a_typ (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .and s_2.1 s_3.1))).truthy = false → (s_4.1).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions_L680_fn [a_typ, a_val, a_tb] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_ChainExceptions_L680_fn [a_typ, a_val, a_tb] h).exc = (s_5.2).exc)))

theorem c_Python_errors_c__PyErr_ChainExceptions_L680_thm : c_Python_errors_c__PyErr_ChainExceptions_L680_spec := by unfold c_Python_errors_c__PyErr_ChainExceptions_L680_spec c_Python_errors_c__PyErr_ChainExceptions_L680_fn; c_wp_loop

/-- Mirror of `Python/errors.c:746-761` (`_PyErr_ChainStackItem`). -/
def c_Python_errors_c__PyErr_ChainStackItem_L746_fn : CFunc :=
  { name := "_PyErr_ChainStackItem"
    pyFile := "Python/errors.c"
    lineStart := 746
    lineEnd := 761
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "exc_info" (.field (.var "tstate") "exc_info")) (.seq (.ifElse (.binop .or (.binop .eq (.field (.var "exc_info") "exc_value") (.int 0)) (.binop .eq (.field (.var "exc_info") "exc_value") (.unop .addr (.opaque "Py_None" [])))) (.ret .void) .nop) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.call "_Py_TYPE_impl" [(.var "exc")]), (.var "exc")])) (.exprStmt (.call "Py_DECREF" [(.var "exc")])))))))) }

def c_Python_errors_c__PyErr_ChainStackItem_L746_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "exc_info") "exc_value") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "exc_info") "exc_value") (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_ChainStackItem_L746_fn [] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyErr_SetObject" [s_1.1, s_3.1, s_2.1] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_2.1] s_4.2; (((evalBinOp .or (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "exc_info") "exc_value") (CVal.int 0)) (evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "exc_info") "exc_value") (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_ChainStackItem_L746_fn [] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_errors_c__PyErr_ChainStackItem_L746_fn [] h).exc = (s_5.2).exc)))

theorem c_Python_errors_c__PyErr_ChainStackItem_L746_thm : c_Python_errors_c__PyErr_ChainStackItem_L746_spec := by unfold c_Python_errors_c__PyErr_ChainStackItem_L746_spec c_Python_errors_c__PyErr_ChainStackItem_L746_fn; c_wp_loop

/-- Mirror of `Python/errors.c:764-777` (`_PyErr_FormatVFromCause`). -/
def c_Python_errors_c__PyErr_FormatVFromCause_L764_fn : CFunc :=
  { name := "_PyErr_FormatVFromCause"
    pyFile := "Python/errors.c"
    lineStart := 764
    lineEnd := 777
    params := ["tstate", "exception", "format", "vargs"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyErr_FormatV" [(.var "tstate"), (.var "exception"), (.var "format"), (.var "vargs")])) (.seq (.callAssign "exc2" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "PyException_SetCause" [(.var "exc2"), (.call "_Py_NewRef" [(.var "exc")])])) (.seq (.exprStmt (.call "PyException_SetContext" [(.var "exc2"), (.call "_Py_NewRef" [(.var "exc")])])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "exc")])) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc2")])) (.ret (.int 0))))))))))) }

def c_Python_errors_c__PyErr_FormatVFromCause_L764_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exception : CVal) (a_format : CVal) (a_vargs : CVal),
    (callCFuncRet c_Python_errors_c__PyErr_FormatVFromCause_L764_fn [a_tstate, a_exception, a_format, a_vargs] h = (CVal.int 0))

theorem c_Python_errors_c__PyErr_FormatVFromCause_L764_thm : c_Python_errors_c__PyErr_FormatVFromCause_L764_spec := by unfold c_Python_errors_c__PyErr_FormatVFromCause_L764_spec c_Python_errors_c__PyErr_FormatVFromCause_L764_fn; c_wp_loop

/-- Mirror of `Python/errors.c:1271-1293` (`_PyErr_FormatNote`). -/
def c_Python_errors_c__PyErr_FormatNote_L1271_fn : CFunc :=
  { name := "_PyErr_FormatNote"
    pyFile := "Python/errors.c"
    lineStart := 1271
    lineEnd := 1293
    params := ["format"]
    body := (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.ifElse (.binop .eq (.var "exc") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "format")])) (.seq (.callAssign "note" "PyUnicode_FromFormatV" [(.var "format"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.seq (.ifElse (.binop .eq (.var "note") (.int 0)) .nop .nop) (.seq (.callAssign "res" "_PyException_AddNote" [(.var "exc"), (.var "note")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "note")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.seq (.ret .void) (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")]))))))))))))) }

def c_Python_errors_c__PyErr_FormatNote_L1271_spec : Prop :=
  ∀ (h : CHeap) (a_format : CVal),
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_FormatNote_L1271_fn [a_format] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "__builtin_va_start" [CVal.null, a_format] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormatV" [a_format, CVal.null] s_2.2; let s_4 := defaultCEnv "__builtin_va_end" [CVal.null] s_3.2; let s_5 := defaultCEnv "_PyException_AddNote" [s_1.1, s_3.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_FormatNote_L1271_fn [a_format] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "__builtin_va_start" [CVal.null, a_format] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormatV" [a_format, CVal.null] s_2.2; let s_4 := defaultCEnv "__builtin_va_end" [CVal.null] s_3.2; let s_5 := defaultCEnv "_PyException_AddNote" [s_1.1, s_3.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_FormatNote_L1271_fn [a_format] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "__builtin_va_start" [CVal.null, a_format] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormatV" [a_format, CVal.null] s_2.2; let s_4 := defaultCEnv "__builtin_va_end" [CVal.null] s_3.2; let s_5 := defaultCEnv "_PyException_AddNote" [s_1.1, s_3.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_FormatNote_L1271_fn [a_format] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "__builtin_va_start" [CVal.null, a_format] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormatV" [a_format, CVal.null] s_2.2; let s_4 := defaultCEnv "__builtin_va_end" [CVal.null] s_3.2; let s_5 := defaultCEnv "_PyException_AddNote" [s_1.1, s_3.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_FormatNote_L1271_fn [a_format] h = CVal.void)))

theorem c_Python_errors_c__PyErr_FormatNote_L1271_thm : c_Python_errors_c__PyErr_FormatNote_L1271_spec := by unfold c_Python_errors_c__PyErr_FormatNote_L1271_spec c_Python_errors_c__PyErr_FormatNote_L1271_fn; c_wp_loop

/-- Mirror of `Python/errors.c:1612-1630` (`write_unraisable_exc`). -/
def c_Python_errors_c_write_unraisable_exc_L1612_fn : CFunc :=
  { name := "write_unraisable_exc"
    pyFile := "Python/errors.c"
    lineStart := 1612
    lineEnd := 1630
    params := ["tstate", "exc_type", "exc_value", "exc_tb", "err_msg", "obj"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:stderr" [])), (.unop .addr (.var "file"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "file") (.int 0)) (.binop .eq (.var "file") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "file")])) (.ret (.int 0))) .nop) (.seq (.callAssign "res" "write_unraisable_exc_file" [(.var "tstate"), (.var "exc_type"), (.var "exc_value"), (.var "exc_tb"), (.var "err_msg"), (.var "obj"), (.var "file")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "file")])) (.ret (.var "res")))))) }

def c_Python_errors_c_write_unraisable_exc_L1612_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exc_type : CVal) (a_exc_value : CVal) (a_exc_tb : CVal) (a_err_msg : CVal) (a_obj : CVal),
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stderr" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c_write_unraisable_exc_L1612_fn [a_tstate, a_exc_type, a_exc_value, a_exc_tb, a_err_msg, a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stderr" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Python_errors_c_write_unraisable_exc_L1612_fn [a_tstate, a_exc_type, a_exc_value, a_exc_tb, a_err_msg, a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stderr" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "write_unraisable_exc_file" [a_tstate, a_exc_type, a_exc_value, a_exc_tb, a_err_msg, a_obj, CVal.null] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → (callCFuncRet c_Python_errors_c_write_unraisable_exc_L1612_fn [a_tstate, a_exc_type, a_exc_value, a_exc_tb, a_err_msg, a_obj] h = s_2.1)))

theorem c_Python_errors_c_write_unraisable_exc_L1612_thm : c_Python_errors_c_write_unraisable_exc_L1612_spec := by unfold c_Python_errors_c_write_unraisable_exc_L1612_spec c_Python_errors_c_write_unraisable_exc_L1612_fn; c_wp_loop

/-- Mirror of `Python/errors.c:1634-1656` (`_PyErr_WriteUnraisableDefaultHook`). -/
def c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_fn : CFunc :=
  { name := "_PyErr_WriteUnraisableDefaultHook"
    pyFile := "Python/errors.c"
    lineStart := 1634
    lineEnd := 1656
    params := ["args"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.unop .not (.call "_Py_IS_TYPE_impl" [(.var "args"), (.unop .addr (.var "UnraisableHookArgsType"))])) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "sys.unraisablehook argument type must be UnraisableHookArgs")])) (.ret (.int 0))) .nop) (.seq (.callAssign "exc_type" "PyStructSequence_GetItem" [(.var "args"), (.int 0)]) (.seq (.callAssign "exc_value" "PyStructSequence_GetItem" [(.var "args"), (.int 1)]) (.seq (.callAssign "exc_tb" "PyStructSequence_GetItem" [(.var "args"), (.int 2)]) (.seq (.callAssign "err_msg" "PyStructSequence_GetItem" [(.var "args"), (.int 3)]) (.seq (.callAssign "obj" "PyStructSequence_GetItem" [(.var "args"), (.int 4)]) (.seq (.ifElse (.binop .lt (.call "write_unraisable_exc" [(.var "tstate"), (.var "exc_type"), (.var "exc_value"), (.var "exc_tb"), (.var "err_msg"), (.var "obj")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))))))))) }

def c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_spec : Prop :=
  ∀ (h : CHeap) (a_args : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_fn [a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 1)] s_3.2; let s_5 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 2)] s_4.2; let s_6 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 3)] s_5.2; let s_7 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 4)] s_6.2; let s_8 := defaultCEnv "write_unraisable_exc" [s_1.1, s_3.1, s_4.1, s_5.1, s_6.1, s_7.1] s_7.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_8.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_fn [a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_args, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 1)] s_3.2; let s_5 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 2)] s_4.2; let s_6 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 3)] s_5.2; let s_7 := defaultCEnv "PyStructSequence_GetItem" [a_args, (CVal.int 4)] s_6.2; let s_8 := defaultCEnv "write_unraisable_exc" [s_1.1, s_3.1, s_4.1, s_5.1, s_6.1, s_7.1] s_7.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_8.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_fn [a_args] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_thm : c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_spec := by unfold c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_spec c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_fn; c_wp_loop

/-- Mirror of `Python/errors.c:1956-1973` (`_PyErr_RaiseSyntaxError`). -/
def c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_fn : CFunc :=
  { name := "_PyErr_RaiseSyntaxError"
    pyFile := "Python/errors.c"
    lineStart := 1956
    lineEnd := 1973
    params := ["msg", "filename", "lineno", "col_offset", "end_lineno", "end_col_offset"]
    body := (.seq (.callAssign "text" "PyErr_ProgramTextObject" [(.var "filename"), (.var "lineno")]) (.seq (.ifElse (.binop .eq (.var "text") (.int 0)) (.callAssign "text" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) .nop) (.seq (.callAssign "args" "Py_BuildValue" [(.str "O(OiiOii)"), (.var "msg"), (.var "filename"), (.var "lineno"), (.var "col_offset"), (.var "text"), (.var "end_lineno")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_SyntaxError"), (.var "args")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "text")])) (.exprStmt (.call "Py_XDECREF" [(.var "args")])))))))) }

def c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_spec : Prop :=
  ∀ (h : CHeap) (a_msg : CVal) (a_filename : CVal) (a_lineno : CVal) (a_col_offset : CVal) (a_end_lineno : CVal) (a_end_col_offset : CVal),
    (let s_1 := defaultCEnv "PyErr_ProgramTextObject" [a_filename, a_lineno] h; let s_2 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "O(OiiOii)"), a_msg, a_filename, a_lineno, a_col_offset, s_2.1, a_end_lineno] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_fn [a_msg, a_filename, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset] h).exc.isSome = true))) ∧
    (let s_1 := defaultCEnv "PyErr_ProgramTextObject" [a_filename, a_lineno] h; let s_2 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "O(OiiOii)"), a_msg, a_filename, a_lineno, a_col_offset, s_2.1, a_end_lineno] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_fn [a_msg, a_filename, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset] h).exc.isSome = true))) ∧
    (let s_1 := defaultCEnv "PyErr_ProgramTextObject" [a_filename, a_lineno] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "O(OiiOii)"), a_msg, a_filename, a_lineno, a_col_offset, s_1.1, a_end_lineno] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_fn [a_msg, a_filename, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset] h).exc.isSome = true))) ∧
    (let s_1 := defaultCEnv "PyErr_ProgramTextObject" [a_filename, a_lineno] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "O(OiiOii)"), a_msg, a_filename, a_lineno, a_col_offset, s_1.1, a_end_lineno] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_fn [a_msg, a_filename, a_lineno, a_col_offset, a_end_lineno, a_end_col_offset] h).exc.isSome = true)))

theorem c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_thm : c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_spec := by unfold c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_spec c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:42-53` (`descr_repr`). -/
def c_Objects_descrobject_c_descr_repr_L42_fn : CFunc :=
  { name := "descr_repr"
    pyFile := "Objects/descrobject.c"
    lineStart := 42
    lineEnd := 53
    params := ["descr", "kind"]
    body := (.seq (.assignLocal "name" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "descr") "d_name") (.int 0)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.field (.var "descr") "d_name")]), (.binop .shl (.int 1) (.int 28))])) (.assignLocal "name" (.field (.var "descr") "d_name")) .nop) (.seq (.ifElse (.binop .eq (.field (.var "descr") "d_type") (.unop .addr (.var "PyBaseObject_Type"))) (.ret (.call "PyUnicode_FromFormat" [(.str "<%s '%V'>"), (.var "kind"), (.var "name"), (.str "?")])) .nop) (.ret (.call "PyUnicode_FromFormat" [(.str "<%s '%V' of '%s' objects>"), (.var "kind"), (.var "name"), (.str "?"), (.field (.field (.var "descr") "d_type") "tp_name")]))))) }

def c_Objects_descrobject_c_descr_repr_L42_spec : Prop :=
  ∀ (h : CHeap) (o_descr : Nat) (a_kind : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%s '%V'>"), a_kind, (s_2.2.fields o_descr "d_name"), (CVal.str "?")] s_2.2; (((evalBinOp .and (evalBinOp .ne (h.fields o_descr "d_name") (CVal.int 0)) s_2.1)).truthy = true → ((evalBinOp .eq (s_2.2.fields o_descr "d_type") (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Objects_descrobject_c_descr_repr_L42_fn [(CVal.ptr o_descr), a_kind] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%s '%V' of '%s' objects>"), a_kind, (s_2.2.fields o_descr "d_name"), (CVal.str "?"), (fieldVal s_2.2 (s_2.2.fields o_descr "d_type") "tp_name")] s_2.2; (((evalBinOp .and (evalBinOp .ne (h.fields o_descr "d_name") (CVal.int 0)) s_2.1)).truthy = true → ((evalBinOp .eq (s_2.2.fields o_descr "d_type") (evalUnOp .addr CVal.null))).truthy = false → (callCFuncRet c_Objects_descrobject_c_descr_repr_L42_fn [(CVal.ptr o_descr), a_kind] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%s '%V'>"), a_kind, (CVal.int 0), (CVal.str "?")] s_2.2; (((evalBinOp .and (evalBinOp .ne (h.fields o_descr "d_name") (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq (s_2.2.fields o_descr "d_type") (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Objects_descrobject_c_descr_repr_L42_fn [(CVal.ptr o_descr), a_kind] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(h.fields o_descr "d_name")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<%s '%V' of '%s' objects>"), a_kind, (CVal.int 0), (CVal.str "?"), (fieldVal s_2.2 (s_2.2.fields o_descr "d_type") "tp_name")] s_2.2; (((evalBinOp .and (evalBinOp .ne (h.fields o_descr "d_name") (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq (s_2.2.fields o_descr "d_type") (evalUnOp .addr CVal.null))).truthy = false → (callCFuncRet c_Objects_descrobject_c_descr_repr_L42_fn [(CVal.ptr o_descr), a_kind] h = s_3.1)))

theorem c_Objects_descrobject_c_descr_repr_L42_thm : c_Objects_descrobject_c_descr_repr_L42_spec := by unfold c_Objects_descrobject_c_descr_repr_L42_spec c_Objects_descrobject_c_descr_repr_L42_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:163-181` (`member_get`). -/
def c_Objects_descrobject_c_member_get_L163_fn : CFunc :=
  { name := "member_get"
    pyFile := "Objects/descrobject.c"
    lineStart := 163
    lineEnd := 181
    params := ["self", "obj", "type"]
    body := (.seq (.assignLocal "descr" (.var "self")) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.call "_Py_NewRef" [(.var "descr")])) .nop) (.seq (.ifElse (.binop .lt (.call "descr_check" [(.var "descr"), (.var "obj")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .band (.field (.field (.var "descr") "d_member") "flags") (.binop .shl (.int 1) (.int 1))) (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "object.__getattr__"), (.str "Os"), (.ite (.var "obj") (.var "obj") (.unop .addr (.opaque "Py_None" []))), (.field (.field (.var "descr") "d_member") "name")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.ret (.call "PyMember_GetOne" [(.var "obj"), (.field (.var "descr") "d_member")])))))) }

def c_Objects_descrobject_c_member_get_L163_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal) (a_type : CVal),
    (let s_1 := defaultCEnv "_Py_NewRef" [(CVal.ptr o_self)] h; (((evalBinOp .eq a_obj (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_member_get_L163_fn [(CVal.ptr o_self), a_obj, a_type] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h; (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_member_get_L163_fn [(CVal.ptr o_self), a_obj, a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "object.__getattr__"), (CVal.str "Os"), (if (a_obj).truthy then (a_obj, s_1.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_1.2)).1, (fieldVal (if (a_obj).truthy then (a_obj, s_1.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_1.2)).2 ((if (a_obj).truthy then (a_obj, s_1.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_1.2)).2.fields o_self "d_member") "name")] (if (a_obj).truthy then (a_obj, s_1.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_1.2)).2; (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_1.2 (s_1.2.fields o_self "d_member") "flags") (evalBinOp .shl (CVal.int 1) (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_member_get_L163_fn [(CVal.ptr o_self), a_obj, a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h; let s_2 := defaultCEnv "PySys_Audit" [(CVal.str "object.__getattr__"), (CVal.str "Os"), (if (a_obj).truthy then (a_obj, s_1.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_1.2)).1, (fieldVal (if (a_obj).truthy then (a_obj, s_1.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_1.2)).2 ((if (a_obj).truthy then (a_obj, s_1.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_1.2)).2.fields o_self "d_member") "name")] (if (a_obj).truthy then (a_obj, s_1.2) else ((evalUnOp .addr (CVal.opaque "Py_None" [])), s_1.2)).2; let s_3 := defaultCEnv "PyMember_GetOne" [a_obj, (s_2.2.fields o_self "d_member")] s_2.2; (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_1.2 (s_1.2.fields o_self "d_member") "flags") (evalBinOp .shl (CVal.int 1) (CVal.int 1)))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_member_get_L163_fn [(CVal.ptr o_self), a_obj, a_type] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "descr_check" [(CVal.ptr o_self), a_obj] h; let s_2 := defaultCEnv "PyMember_GetOne" [a_obj, (s_1.2.fields o_self "d_member")] s_1.2; (((evalBinOp .eq a_obj (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .band (fieldVal s_1.2 (s_1.2.fields o_self "d_member") "flags") (evalBinOp .shl (CVal.int 1) (CVal.int 1)))).truthy = false → (callCFuncRet c_Objects_descrobject_c_member_get_L163_fn [(CVal.ptr o_self), a_obj, a_type] h = s_2.1)))

theorem c_Objects_descrobject_c_member_get_L163_thm : c_Objects_descrobject_c_member_get_L163_spec := by unfold c_Objects_descrobject_c_member_get_L163_spec c_Objects_descrobject_c_member_get_L163_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:217-230` (`descr_setcheck`). -/
def c_Objects_descrobject_c_descr_setcheck_L217_fn : CFunc :=
  { name := "descr_setcheck"
    pyFile := "Objects/descrobject.c"
    lineStart := 217
    lineEnd := 230
    params := ["descr", "obj", "value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "obj"), (.field (.var "descr") "d_type")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "descriptor '%V' for '%.100s' objects doesn't apply to a '%.100s' object"), (.call "descr_name" [(.var "descr")]), (.str "?"), (.field (.field (.var "descr") "d_type") "tp_name"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))) }

def c_Objects_descrobject_c_descr_setcheck_L217_spec : Prop :=
  ∀ (h : CHeap) (o_descr : Nat) (a_obj : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_obj, (h.fields o_descr "d_type")] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_descr_setcheck_L217_fn [(CVal.ptr o_descr), a_obj, a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_descr_setcheck_L217_fn [(CVal.ptr o_descr), a_obj, a_value] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [a_obj, (h.fields o_descr "d_type")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Objects_descrobject_c_descr_setcheck_L217_fn [(CVal.ptr o_descr), a_obj, a_value] h = (CVal.int 0))))

theorem c_Objects_descrobject_c_descr_setcheck_L217_thm : c_Objects_descrobject_c_descr_setcheck_L217_spec := by unfold c_Objects_descrobject_c_descr_setcheck_L217_spec c_Objects_descrobject_c_descr_setcheck_L217_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:267-293` (`method_check_args`). -/
def c_Objects_descrobject_c_method_check_args_L267_fn : CFunc :=
  { name := "method_check_args"
    pyFile := "Objects/descrobject.c"
    lineStart := 267
    lineEnd := 293
    params := ["func", "args", "nargs", "kwnames"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.var "nargs") (.int 1)) (.seq (.callAssign "funcstr" "_PyObject_FunctionStr" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "funcstr") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unbound method %U needs an argument"), (.var "funcstr")])) (.exprStmt (.call "Py_DECREF" [(.var "funcstr")]))) .nop) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.assignLocal "self" (.index (.var "args") (.int 0))) (.seq (.ifElse (.binop .lt (.call "descr_check" [(.var "func"), (.var "self")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .and (.var "kwnames") (.call "PyTuple_GET_SIZE" [(.var "kwnames")])) (.seq (.callAssign "funcstr" "_PyObject_FunctionStr" [(.var "func")]) (.seq (.ifElse (.binop .ne (.var "funcstr") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%U takes no keyword arguments"), (.var "funcstr")])) (.exprStmt (.call "Py_DECREF" [(.var "funcstr")]))) .nop) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0))))))) }

def c_Objects_descrobject_c_method_check_args_L267_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (o_args : Nat) (a_nargs : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyObject_FunctionStr" [a_func] h; (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_method_check_args_L267_fn [a_func, (CVal.ptr o_args), a_nargs, a_kwnames] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_method_check_args_L267_fn [a_func, (CVal.ptr o_args), a_nargs, a_kwnames] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyObject_FunctionStr" [a_func] h; (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_check_args_L267_fn [a_func, (CVal.ptr o_args), a_nargs, a_kwnames] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "descr_check" [a_func, (h.arr o_args 0)] h; (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_check_args_L267_fn [a_func, (CVal.ptr o_args), a_nargs, a_kwnames] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "descr_check" [a_func, (h.arr o_args 0)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_2.2; (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and a_kwnames s_2.1)).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_method_check_args_L267_fn [a_func, (CVal.ptr o_args), a_nargs, a_kwnames] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_method_check_args_L267_fn [a_func, (CVal.ptr o_args), a_nargs, a_kwnames] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "descr_check" [a_func, (h.arr o_args 0)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] s_1.2; let s_3 := defaultCEnv "_PyObject_FunctionStr" [a_func] s_2.2; (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and a_kwnames s_2.1)).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_check_args_L267_fn [a_func, (CVal.ptr o_args), a_nargs, a_kwnames] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "descr_check" [a_func, (h.arr o_args 0)] h; let s_2 := defaultCEnv "PyTuple_GET_SIZE" [a_kwnames] s_1.2; (((evalBinOp .lt a_nargs (CVal.int 1))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and a_kwnames s_2.1)).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_check_args_L267_fn [a_func, (CVal.ptr o_args), a_nargs, a_kwnames] h = (CVal.int 0))))

theorem c_Objects_descrobject_c_method_check_args_L267_thm : c_Objects_descrobject_c_method_check_args_L267_spec := by unfold c_Objects_descrobject_c_method_check_args_L267_spec c_Objects_descrobject_c_method_check_args_L267_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:308-330` (`method_vectorcall_VARARGS`). -/
def c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_fn : CFunc :=
  { name := "method_vectorcall_VARARGS"
    pyFile := "Objects/descrobject.c"
    lineStart := 308
    lineEnd := 330
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.call "method_check_args" [(.var "func"), (.var "args"), (.var "nargs"), (.var "kwnames")]) (.ret (.int 0)) .nop) (.seq (.callAssign "argstuple" "PyTuple_FromArray" [(.binop .add (.var "args") (.int 1)), (.binop .sub (.var "nargs") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "argstuple") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "meth" "method_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "argstuple")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "meth" [(.index (.var "args") (.int 0)), (.var "argstuple")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "argstuple")])) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result")))))))))))) }

def c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; ((s_3.1).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "PyTuple_FromArray" [(evalBinOp .add (CVal.ptr o_args) (CVal.int 1)), (evalBinOp .sub s_2.1 (CVal.int 1))] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "PyTuple_FromArray" [(evalBinOp .add (CVal.ptr o_args) (CVal.int 1)), (evalBinOp .sub s_2.1 (CVal.int 1))] s_3.2; let s_5 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_4.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "PyTuple_FromArray" [(evalBinOp .add (CVal.ptr o_args) (CVal.int 1)), (evalBinOp .sub s_2.1 (CVal.int 1))] s_3.2; let s_5 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_4.2; let s_6 := defaultCEnv "meth" [(s_5.2.arr o_args 0), s_4.1] s_5.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_6.1)))

theorem c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_thm : c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_spec := by unfold c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_spec c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:369-386` (`method_vectorcall_FASTCALL_KEYWORDS_METHOD`). -/
def c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_fn : CFunc :=
  { name := "method_vectorcall_FASTCALL_KEYWORDS_METHOD"
    pyFile := "Objects/descrobject.c"
    lineStart := 369
    lineEnd := 386
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.call "method_check_args" [(.var "func"), (.var "args"), (.var "nargs"), (.int 0)]) (.ret (.int 0)) .nop) (.seq (.callAssign "meth" "method_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.index (.var "args") (.int 0)), (.field (.field (.var "func") "d_common") "d_type"), (.binop .add (.var "args") (.int 1)), (.binop .sub (.var "nargs") (.int 1)), (.var "kwnames")]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCall" [])) (.ret (.var "result"))))))))) }

def c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_spec : Prop :=
  ∀ (h : CHeap) (o_func : Nat) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [(CVal.ptr o_func), (CVal.ptr o_args), s_2.1, (CVal.int 0)] s_2.2; ((s_3.1).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_fn [(CVal.ptr o_func), (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [(CVal.ptr o_func), (CVal.ptr o_args), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, (CVal.ptr o_func)] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_fn [(CVal.ptr o_func), (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [(CVal.ptr o_func), (CVal.ptr o_args), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, (CVal.ptr o_func)] s_3.2; let s_5 := defaultCEnv "meth" [(s_4.2.arr o_args 0), (fieldVal s_4.2 (s_4.2.fields o_func "d_common") "d_type"), (evalBinOp .add (CVal.ptr o_args) (CVal.int 1)), (evalBinOp .sub s_2.1 (CVal.int 1)), a_kwnames] s_4.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_fn [(CVal.ptr o_func), (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_5.1)))

theorem c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_thm : c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_spec := by unfold c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_spec c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:389-405` (`method_vectorcall_FASTCALL`). -/
def c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_fn : CFunc :=
  { name := "method_vectorcall_FASTCALL"
    pyFile := "Objects/descrobject.c"
    lineStart := 389
    lineEnd := 405
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.call "method_check_args" [(.var "func"), (.var "args"), (.var "nargs"), (.var "kwnames")]) (.ret (.int 0)) .nop) (.seq (.callAssign "meth" "method_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.index (.var "args") (.int 0)), (.binop .add (.var "args") (.int 1)), (.binop .sub (.var "nargs") (.int 1))]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result"))))))))) }

def c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; ((s_3.1).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, a_kwnames] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_3.2; let s_5 := defaultCEnv "meth" [(s_4.2.arr o_args 0), (evalBinOp .add (CVal.ptr o_args) (CVal.int 1)), (evalBinOp .sub s_2.1 (CVal.int 1))] s_4.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_5.1)))

theorem c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_thm : c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_spec := by unfold c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_spec c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:408-424` (`method_vectorcall_FASTCALL_KEYWORDS`). -/
def c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_fn : CFunc :=
  { name := "method_vectorcall_FASTCALL_KEYWORDS"
    pyFile := "Objects/descrobject.c"
    lineStart := 408
    lineEnd := 424
    params := ["func", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.call "method_check_args" [(.var "func"), (.var "args"), (.var "nargs"), (.int 0)]) (.ret (.int 0)) .nop) (.seq (.callAssign "meth" "method_enter_call" [(.var "tstate"), (.var "func")]) (.seq (.ifElse (.binop .eq (.var "meth") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "meth" [(.index (.var "args") (.int 0)), (.binop .add (.var "args") (.int 1)), (.binop .sub (.var "nargs") (.int 1)), (.var "kwnames")]) (.seq (.exprStmt (.call "_Py_LeaveRecursiveCallTstate" [(.var "tstate")])) (.ret (.var "result"))))))))) }

def c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, (CVal.int 0)] s_2.2; ((s_3.1).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_3.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "method_check_args" [a_func, (CVal.ptr o_args), s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "method_enter_call" [s_1.1, a_func] s_3.2; let s_5 := defaultCEnv "meth" [(s_4.2.arr o_args 0), (evalBinOp .add (CVal.ptr o_args) (CVal.int 1)), (evalBinOp .sub s_2.1 (CVal.int 1)), a_kwnames] s_4.2; ((s_3.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_fn [a_func, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_5.1)))

theorem c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_thm : c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_spec := by unfold c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_spec c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_fn; c_wp_loop

/-- Mirror of `Objects/descrobject.c:1233-1261` (`mappingproxy_richcompare`). -/
def c_Objects_descrobject_c_mappingproxy_richcompare_L1233_fn : CFunc :=
  { name := "mappingproxy_richcompare"
    pyFile := "Objects/descrobject.c"
    lineStart := 1233
    lineEnd := 1261
    params := ["self", "w", "op"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "op") (.int 2)) (.binop .eq (.var "op") (.int 3))) (.seq (.assignLocal "v" (.var "self")) (.seq (.ifElse (.binop .and (.call "_Py_IS_TYPE_impl" [(.field (.var "v") "mapping"), (.unop .addr (.var "PyDict_Type"))]) (.unop .not (.binop .or (.binop .or (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "w"), (.unop .addr (.var "PyDict_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "w"), (.unop .addr (.var "PyFrozenDict_Type"))])) (.binop .eq (.call "_Py_TYPE_impl" [(.var "w")]) (.unop .addr (.var "PyDictProxy_Type")))) (.call "_Py_IS_TYPE_impl" [(.var "w"), (.unop .addr (.var "PyODict_Type"))])))) (.seq (.callAssign "copy" "PyDict_Copy" [(.field (.var "v") "mapping")]) (.seq (.ifElse (.binop .eq (.var "copy") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_RichCompare" [(.var "copy"), (.var "w"), (.var "op")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "copy")])) (.ret (.var "res")))))) .nop) (.ret (.call "PyObject_RichCompare" [(.field (.var "v") "mapping"), (.var "w"), (.var "op")])))) .nop) (.ret (.unop .addr (.var "_Py_NotImplementedStruct")))) }

def c_Objects_descrobject_c_mappingproxy_richcompare_L1233_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_w : CVal) (a_op : CVal),
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_self "mapping"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_w] s_3.2; let s_5 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyDict_Copy" [(s_5.2.fields o_self "mapping")] s_5.2; (((evalBinOp .or (evalBinOp .eq a_op (CVal.int 2)) (evalBinOp .eq a_op (CVal.int 3)))).truthy = true → ((evalBinOp .and s_1.1 (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) (evalBinOp .eq s_4.1 (evalUnOp .addr CVal.null))) s_5.1)))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_mappingproxy_richcompare_L1233_fn [(CVal.ptr o_self), a_w, a_op] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_self "mapping"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_w] s_3.2; let s_5 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyDict_Copy" [(s_5.2.fields o_self "mapping")] s_5.2; let s_7 := defaultCEnv "PyObject_RichCompare" [s_6.1, a_w, a_op] s_6.2; (((evalBinOp .or (evalBinOp .eq a_op (CVal.int 2)) (evalBinOp .eq a_op (CVal.int 3)))).truthy = true → ((evalBinOp .and s_1.1 (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) (evalBinOp .eq s_4.1 (evalUnOp .addr CVal.null))) s_5.1)))).truthy = true → ((evalBinOp .eq s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_mappingproxy_richcompare_L1233_fn [(CVal.ptr o_self), a_w, a_op] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "_Py_IS_TYPE_impl" [(h.fields o_self "mapping"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_w] s_3.2; let s_5 := defaultCEnv "_Py_IS_TYPE_impl" [a_w, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyObject_RichCompare" [(s_5.2.fields o_self "mapping"), a_w, a_op] s_5.2; (((evalBinOp .or (evalBinOp .eq a_op (CVal.int 2)) (evalBinOp .eq a_op (CVal.int 3)))).truthy = true → ((evalBinOp .and s_1.1 (evalUnOp .not (evalBinOp .or (evalBinOp .or (evalBinOp .or s_2.1 s_3.1) (evalBinOp .eq s_4.1 (evalUnOp .addr CVal.null))) s_5.1)))).truthy = false → (callCFuncRet c_Objects_descrobject_c_mappingproxy_richcompare_L1233_fn [(CVal.ptr o_self), a_w, a_op] h = s_6.1))) ∧
    (((evalBinOp .or (evalBinOp .eq a_op (CVal.int 2)) (evalBinOp .eq a_op (CVal.int 3)))).truthy = false → (callCFuncRet c_Objects_descrobject_c_mappingproxy_richcompare_L1233_fn [(CVal.ptr o_self), a_w, a_op] h = (evalUnOp .addr CVal.null)))

theorem c_Objects_descrobject_c_mappingproxy_richcompare_L1233_thm : c_Objects_descrobject_c_mappingproxy_richcompare_L1233_spec := by unfold c_Objects_descrobject_c_mappingproxy_richcompare_L1233_spec c_Objects_descrobject_c_mappingproxy_richcompare_L1233_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-ceval-gil-c-clear-pending-handling-thread-L912"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["clear_pending_handling_thread"]
    statement := "clear_pending_handling_thread satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/ceval_gil.c:912-917"
    status := .proven
    prop := ``c_Python_ceval_gil_c_clear_pending_handling_thread_L912_spec
    thm := some ``c_Python_ceval_gil_c_clear_pending_handling_thread_L912_thm },
  { id := "c-wp-Python-ceval-gil-c-make-pending-calls-L920"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["make_pending_calls"]
    statement := "make_pending_calls satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:920-976"
    status := .proven
    prop := ``c_Python_ceval_gil_c_make_pending_calls_L920_spec
    thm := some ``c_Python_ceval_gil_c_make_pending_calls_L920_thm },
  { id := "c-wp-Python-ceval-gil-c-Py-set-eval-breaker-bit-all-L980"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_Py_set_eval_breaker_bit_all"]
    statement := "_Py_set_eval_breaker_bit_all satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ceval_gil.c:980-986"
    status := .proven
    prop := ``c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_spec
    thm := some ``c_Python_ceval_gil_c__Py_set_eval_breaker_bit_all_L980_thm },
  { id := "c-wp-Python-ceval-gil-c-Py-unset-eval-breaker-bit-all-L989"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_Py_unset_eval_breaker_bit_all"]
    statement := "_Py_unset_eval_breaker_bit_all satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ceval_gil.c:989-995"
    status := .proven
    prop := ``c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_spec
    thm := some ``c_Python_ceval_gil_c__Py_unset_eval_breaker_bit_all_L989_thm },
  { id := "c-wp-Python-ceval-gil-c-Py-MakePendingCalls-L1059"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["Py_MakePendingCalls"]
    statement := "Py_MakePendingCalls satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ceval_gil.c:1059-1071"
    status := .proven
    prop := ``c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_spec
    thm := some ``c_Python_ceval_gil_c_Py_MakePendingCalls_L1059_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-EnableGILPermanent-L1133"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_EnableGILPermanent"]
    statement := "_PyEval_EnableGILPermanent satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/ceval_gil.c:1133-1150"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_EnableGILPermanent_L1133_thm },
  { id := "c-wp-Python-compile-c-PyCompile-DictAddObj-L461"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_DictAddObj"]
    statement := "_PyCompile_DictAddObj satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/compile.c:461-484"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_DictAddObj_L461_spec
    thm := some ``c_Python_compile_c__PyCompile_DictAddObj_L461_thm },
  { id := "c-wp-Python-compile-c-PyCompile-InExceptionHandler-L820"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_InExceptionHandler"]
    statement := "_PyCompile_InExceptionHandler satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/compile.c:820-837"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_InExceptionHandler_L820_spec
    thm := some ``c_Python_compile_c__PyCompile_InExceptionHandler_L820_thm },
  { id := "c-wp-Python-compile-c-PyCompile-GetRefType-L911"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_GetRefType"]
    statement := "_PyCompile_GetRefType satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/compile.c:911-934"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_GetRefType_L911_spec
    thm := some ``c_Python_compile_c__PyCompile_GetRefType_L911_thm },
  { id := "c-wp-Python-compile-c-PyCompile-Error-L1240"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_Error"]
    statement := "_PyCompile_Error satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/compile.c:1240-1253"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_Error_L1240_spec
    thm := some ``c_Python_compile_c__PyCompile_Error_L1240_thm },
  { id := "c-wp-Python-compile-c-PyCompile-Warn-L1260"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_Warn"]
    statement := "_PyCompile_Warn satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/compile.c:1260-1277"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_Warn_L1260_spec
    thm := some ``c_Python_compile_c__PyCompile_Warn_L1260_thm },
  { id := "c-wp-Python-compile-c-consts-dict-keys-inorder-L1404"
    pyFile := "Python/compile.c"
    pyFns := ["consts_dict_keys_inorder"]
    statement := "consts_dict_keys_inorder satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/compile.c:1404-1426"
    status := .proven
    prop := ``c_Python_compile_c_consts_dict_keys_inorder_L1404_spec
    thm := some ``c_Python_compile_c_consts_dict_keys_inorder_L1404_thm },
  { id := "c-wp-Python-compile-c-PyCompile-AstPreprocess-L1544"
    pyFile := "Python/compile.c"
    pyFns := ["_PyCompile_AstPreprocess"]
    statement := "_PyCompile_AstPreprocess satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/compile.c:1544-1562"
    status := .proven
    prop := ``c_Python_compile_c__PyCompile_AstPreprocess_L1544_spec
    thm := some ``c_Python_compile_c__PyCompile_AstPreprocess_L1544_thm },
  { id := "c-wp-Python-ceval-gil-c-PyEval-DisableGIL-L1153"
    pyFile := "Python/ceval_gil.c"
    pyFns := ["_PyEval_DisableGIL"]
    statement := "_PyEval_DisableGIL satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ceval_gil.c:1153-1192"
    status := .proven
    prop := ``c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_spec
    thm := some ``c_Python_ceval_gil_c__PyEval_DisableGIL_L1153_thm },
  { id := "c-wp-Python-errors-c-PyErr-GetTopmostException-L116"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_GetTopmostException"]
    statement := "_PyErr_GetTopmostException satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/errors.c:116-127"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_GetTopmostException_L116_spec
    thm := some ``c_Python_errors_c__PyErr_GetTopmostException_L116_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetKeyError-L258"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetKeyError"]
    statement := "_PyErr_SetKeyError satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:258-275"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetKeyError_L258_spec
    thm := some ``c_Python_errors_c__PyErr_SetKeyError_L258_thm },
  { id := "c-wp-Python-errors-c-PyErr-GetExcInfo-L590"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_GetExcInfo"]
    statement := "_PyErr_GetExcInfo satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:590-598"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_GetExcInfo_L590_spec
    thm := some ``c_Python_errors_c__PyErr_GetExcInfo_L590_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetHandledException-L619"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetHandledException"]
    statement := "_PyErr_SetHandledException satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:619-622"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetHandledException_L619_spec
    thm := some ``c_Python_errors_c__PyErr_SetHandledException_L619_thm },
  { id := "c-wp-Python-errors-c-PyErr-StackItemToExcInfoTuple-L650"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_StackItemToExcInfoTuple"]
    statement := "_PyErr_StackItemToExcInfoTuple satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:650-671"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_spec
    thm := some ``c_Python_errors_c__PyErr_StackItemToExcInfoTuple_L650_thm },
  { id := "c-wp-Python-errors-c-PyErr-ChainExceptions-L680"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_ChainExceptions"]
    statement := "_PyErr_ChainExceptions satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/errors.c:680-709"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_ChainExceptions_L680_spec
    thm := some ``c_Python_errors_c__PyErr_ChainExceptions_L680_thm },
  { id := "c-wp-Python-errors-c-PyErr-ChainStackItem-L746"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_ChainStackItem"]
    statement := "_PyErr_ChainStackItem satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/errors.c:746-761"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_ChainStackItem_L746_spec
    thm := some ``c_Python_errors_c__PyErr_ChainStackItem_L746_thm },
  { id := "c-wp-Python-errors-c-PyErr-FormatVFromCause-L764"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_FormatVFromCause"]
    statement := "_PyErr_FormatVFromCause satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/errors.c:764-777"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_FormatVFromCause_L764_spec
    thm := some ``c_Python_errors_c__PyErr_FormatVFromCause_L764_thm },
  { id := "c-wp-Python-errors-c-PyErr-FormatNote-L1271"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_FormatNote"]
    statement := "_PyErr_FormatNote satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/errors.c:1271-1293"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_FormatNote_L1271_spec
    thm := some ``c_Python_errors_c__PyErr_FormatNote_L1271_thm },
  { id := "c-wp-Python-errors-c-write-unraisable-exc-L1612"
    pyFile := "Python/errors.c"
    pyFns := ["write_unraisable_exc"]
    statement := "write_unraisable_exc satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/errors.c:1612-1630"
    status := .proven
    prop := ``c_Python_errors_c_write_unraisable_exc_L1612_spec
    thm := some ``c_Python_errors_c_write_unraisable_exc_L1612_thm },
  { id := "c-wp-Python-errors-c-PyErr-WriteUnraisableDefaultHook-L1634"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_WriteUnraisableDefaultHook"]
    statement := "_PyErr_WriteUnraisableDefaultHook satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/errors.c:1634-1656"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_spec
    thm := some ``c_Python_errors_c__PyErr_WriteUnraisableDefaultHook_L1634_thm },
  { id := "c-wp-Python-errors-c-PyErr-RaiseSyntaxError-L1956"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_RaiseSyntaxError"]
    statement := "_PyErr_RaiseSyntaxError satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/errors.c:1956-1973"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_spec
    thm := some ``c_Python_errors_c__PyErr_RaiseSyntaxError_L1956_thm },
  { id := "c-wp-Objects-descrobject-c-descr-repr-L42"
    pyFile := "Objects/descrobject.c"
    pyFns := ["descr_repr"]
    statement := "descr_repr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/descrobject.c:42-53"
    status := .proven
    prop := ``c_Objects_descrobject_c_descr_repr_L42_spec
    thm := some ``c_Objects_descrobject_c_descr_repr_L42_thm },
  { id := "c-wp-Objects-descrobject-c-member-get-L163"
    pyFile := "Objects/descrobject.c"
    pyFns := ["member_get"]
    statement := "member_get satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/descrobject.c:163-181"
    status := .proven
    prop := ``c_Objects_descrobject_c_member_get_L163_spec
    thm := some ``c_Objects_descrobject_c_member_get_L163_thm },
  { id := "c-wp-Objects-descrobject-c-descr-setcheck-L217"
    pyFile := "Objects/descrobject.c"
    pyFns := ["descr_setcheck"]
    statement := "descr_setcheck satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:217-230"
    status := .proven
    prop := ``c_Objects_descrobject_c_descr_setcheck_L217_spec
    thm := some ``c_Objects_descrobject_c_descr_setcheck_L217_thm },
  { id := "c-wp-Objects-descrobject-c-method-check-args-L267"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_check_args"]
    statement := "method_check_args satisfies exact postconditions on all 6 branch path(s)"
    source := "Objects/descrobject.c:267-293"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_check_args_L267_spec
    thm := some ``c_Objects_descrobject_c_method_check_args_L267_thm },
  { id := "c-wp-Objects-descrobject-c-method-vectorcall-VARARGS-L308"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_vectorcall_VARARGS"]
    statement := "method_vectorcall_VARARGS satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/descrobject.c:308-330"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_spec
    thm := some ``c_Objects_descrobject_c_method_vectorcall_VARARGS_L308_thm },
  { id := "c-wp-Objects-descrobject-c-method-vectorcall-FASTCALL-KEYWORDS-METHOD-L369"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_vectorcall_FASTCALL_KEYWORDS_METHOD"]
    statement := "method_vectorcall_FASTCALL_KEYWORDS_METHOD satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:369-386"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_spec
    thm := some ``c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_METHOD_L369_thm },
  { id := "c-wp-Objects-descrobject-c-method-vectorcall-FASTCALL-L389"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_vectorcall_FASTCALL"]
    statement := "method_vectorcall_FASTCALL satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:389-405"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_spec
    thm := some ``c_Objects_descrobject_c_method_vectorcall_FASTCALL_L389_thm },
  { id := "c-wp-Objects-descrobject-c-method-vectorcall-FASTCALL-KEYWORDS-L408"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_vectorcall_FASTCALL_KEYWORDS"]
    statement := "method_vectorcall_FASTCALL_KEYWORDS satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:408-424"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_spec
    thm := some ``c_Objects_descrobject_c_method_vectorcall_FASTCALL_KEYWORDS_L408_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-richcompare-L1233"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_richcompare"]
    statement := "mappingproxy_richcompare satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/descrobject.c:1233-1261"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_richcompare_L1233_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_richcompare_L1233_thm }
]

end PyLean.CWP.CWave26c
