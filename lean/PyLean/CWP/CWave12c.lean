import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave12c

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/pystate.c:1473-1479` (`reset_threadstate`). -/
def c_Python_pystate_c_reset_threadstate_L1473_fn : CFunc :=
  { name := "reset_threadstate"
    pyFile := "Python/pystate.c"
    lineStart := 1473
    lineEnd := 1479
    params := ["tstate"]
    body := (.exprStmt (.call "memcpy" [(.var "tstate"), (.unop .addr (.field (.field (.var "initial") "_main_interpreter") "_initial_thread")), (.opaque "sizeof_" [])])) }

def c_Python_pystate_c_reset_threadstate_L1473_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_pystate_c_reset_threadstate_L1473_fn [a_tstate] h).fields = ((defaultCEnv "memcpy" [a_tstate, (evalUnOp .addr (match (match .null with | CVal.ptr o => h.fields o "_main_interpreter" | v => CVal.opaque "field:_main_interpreter" [v]) with | CVal.ptr o => h.fields o "_initial_thread" | v => CVal.opaque "field:_initial_thread" [v])), (.opaque "sizeof_" [])] h).2).fields ∧
    (callCFuncHeap c_Python_pystate_c_reset_threadstate_L1473_fn [a_tstate] h).exc = ((defaultCEnv "memcpy" [a_tstate, (evalUnOp .addr (match (match .null with | CVal.ptr o => h.fields o "_main_interpreter" | v => CVal.opaque "field:_main_interpreter" [v]) with | CVal.ptr o => h.fields o "_initial_thread" | v => CVal.opaque "field:_initial_thread" [v])), (.opaque "sizeof_" [])] h).2).exc

theorem c_Python_pystate_c_reset_threadstate_L1473_thm : c_Python_pystate_c_reset_threadstate_L1473_spec := by unfold c_Python_pystate_c_reset_threadstate_L1473_spec c_Python_pystate_c_reset_threadstate_L1473_fn; c_wp

/-- Mirror of `Python/pystate.c:1523-1529` (`decref_threadstate`). -/
def c_Python_pystate_c_decref_threadstate_L1523_fn : CFunc :=
  { name := "decref_threadstate"
    pyFile := "Python/pystate.c"
    lineStart := 1523
    lineEnd := 1529
    params := ["tstate"]
    body := (.ifElse (.binop .eq (.call "_Py_atomic_add_ssize" [(.unop .addr (.field (.var "tstate") "refcount")), (.unop .neg (.int 1))]) (.int 1)) (.exprStmt (.call "free_threadstate" [(.var "tstate")])) .nop) }

def c_Python_pystate_c_decref_threadstate_L1523_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .eq (defaultCEnv "_Py_atomic_add_ssize" [(evalUnOp .addr (h.fields o_tstate "refcount")), (evalUnOp .neg (.int 1))] h).1 (.int 1))).truthy = true → ((callCFuncHeap c_Python_pystate_c_decref_threadstate_L1523_fn [(.ptr o_tstate)] h).fields = ((defaultCEnv "free_threadstate" [(.ptr o_tstate)] (defaultCEnv "_Py_atomic_add_ssize" [(evalUnOp .addr (h.fields o_tstate "refcount")), (evalUnOp .neg (.int 1))] h).2).2).fields ∧ (callCFuncHeap c_Python_pystate_c_decref_threadstate_L1523_fn [(.ptr o_tstate)] h).exc = ((defaultCEnv "free_threadstate" [(.ptr o_tstate)] (defaultCEnv "_Py_atomic_add_ssize" [(evalUnOp .addr (h.fields o_tstate "refcount")), (evalUnOp .neg (.int 1))] h).2).2).exc)) ∧
    (((evalBinOp .eq (defaultCEnv "_Py_atomic_add_ssize" [(evalUnOp .addr (h.fields o_tstate "refcount")), (evalUnOp .neg (.int 1))] h).1 (.int 1))).truthy = false → ((callCFuncHeap c_Python_pystate_c_decref_threadstate_L1523_fn [(.ptr o_tstate)] h).fields = ((defaultCEnv "_Py_atomic_add_ssize" [(evalUnOp .addr (h.fields o_tstate "refcount")), (evalUnOp .neg (.int 1))] h).2).fields ∧ (callCFuncHeap c_Python_pystate_c_decref_threadstate_L1523_fn [(.ptr o_tstate)] h).exc = ((defaultCEnv "_Py_atomic_add_ssize" [(evalUnOp .addr (h.fields o_tstate "refcount")), (evalUnOp .neg (.int 1))] h).2).exc))

theorem c_Python_pystate_c_decref_threadstate_L1523_thm : c_Python_pystate_c_decref_threadstate_L1523_spec := by unfold c_Python_pystate_c_decref_threadstate_L1523_spec c_Python_pystate_c_decref_threadstate_L1523_fn; c_wp

/-- Mirror of `Python/pystate.c:1705-1708` (`PyThreadState_New`). -/
def c_Python_pystate_c_PyThreadState_New_L1705_fn : CFunc :=
  { name := "PyThreadState_New"
    pyFile := "Python/pystate.c"
    lineStart := 1705
    lineEnd := 1708
    params := ["interp"]
    body := (.ret (.call "_PyThreadState_NewBound" [(.var "interp"), (.int 0)])) }

def c_Python_pystate_c_PyThreadState_New_L1705_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    callCFuncRet c_Python_pystate_c_PyThreadState_New_L1705_fn [a_interp] h = (defaultCEnv "_PyThreadState_NewBound" [a_interp, (.int 0)] h).1

theorem c_Python_pystate_c_PyThreadState_New_L1705_thm : c_Python_pystate_c_PyThreadState_New_L1705_spec := by unfold c_Python_pystate_c_PyThreadState_New_L1705_spec c_Python_pystate_c_PyThreadState_New_L1705_fn; c_wp

/-- Mirror of `Python/pystate.c:1711-1723` (`_PyThreadState_NewBound`). -/
def c_Python_pystate_c__PyThreadState_NewBound_L1711_fn : CFunc :=
  { name := "_PyThreadState_NewBound"
    pyFile := "Python/pystate.c"
    lineStart := 1711
    lineEnd := 1723
    params := ["interp", "whence"]
    body := (.seq (.callAssign "tstate" "new_threadstate" [(.var "interp"), (.var "whence")]) (.seq (.ifElse (.var "tstate") (.seq (.exprStmt (.call "bind_tstate" [(.var "tstate")])) (.ifElse (.binop .eq (.call "gilstate_get" []) (.int 0)) (.exprStmt (.call "bind_gilstate_tstate" [(.var "tstate")])) .nop)) .nop) (.ret (.var "tstate")))) }

def c_Python_pystate_c__PyThreadState_NewBound_L1711_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_whence : CVal),
    (((defaultCEnv "new_threadstate" [a_interp, a_whence] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "gilstate_get" [] (defaultCEnv "bind_tstate" [(defaultCEnv "new_threadstate" [a_interp, a_whence] h).1] (defaultCEnv "new_threadstate" [a_interp, a_whence] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c__PyThreadState_NewBound_L1711_fn [a_interp, a_whence] h = (defaultCEnv "new_threadstate" [a_interp, a_whence] h).1)) ∧
    (((defaultCEnv "new_threadstate" [a_interp, a_whence] h).1).truthy = true → ((evalBinOp .eq (defaultCEnv "gilstate_get" [] (defaultCEnv "bind_tstate" [(defaultCEnv "new_threadstate" [a_interp, a_whence] h).1] (defaultCEnv "new_threadstate" [a_interp, a_whence] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c__PyThreadState_NewBound_L1711_fn [a_interp, a_whence] h = (defaultCEnv "new_threadstate" [a_interp, a_whence] h).1)) ∧
    (((defaultCEnv "new_threadstate" [a_interp, a_whence] h).1).truthy = false → (callCFuncRet c_Python_pystate_c__PyThreadState_NewBound_L1711_fn [a_interp, a_whence] h = (defaultCEnv "new_threadstate" [a_interp, a_whence] h).1))

theorem c_Python_pystate_c__PyThreadState_NewBound_L1711_thm : c_Python_pystate_c__PyThreadState_NewBound_L1711_spec := by unfold c_Python_pystate_c__PyThreadState_NewBound_L1711_spec c_Python_pystate_c__PyThreadState_NewBound_L1711_fn; c_wp

/-- Mirror of `Python/pystate.c:1727-1730` (`_PyThreadState_New`). -/
def c_Python_pystate_c__PyThreadState_New_L1727_fn : CFunc :=
  { name := "_PyThreadState_New"
    pyFile := "Python/pystate.c"
    lineStart := 1727
    lineEnd := 1730
    params := ["interp", "whence"]
    body := (.ret (.call "new_threadstate" [(.var "interp"), (.var "whence")])) }

def c_Python_pystate_c__PyThreadState_New_L1727_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_whence : CVal),
    callCFuncRet c_Python_pystate_c__PyThreadState_New_L1727_fn [a_interp, a_whence] h = (defaultCEnv "new_threadstate" [a_interp, a_whence] h).1

theorem c_Python_pystate_c__PyThreadState_New_L1727_thm : c_Python_pystate_c__PyThreadState_New_L1727_spec := by unfold c_Python_pystate_c__PyThreadState_New_L1727_spec c_Python_pystate_c__PyThreadState_New_L1727_fn; c_wp

/-- Mirror of `Python/pystate.c:1733-1737` (`_PyThreadState_Prealloc`). -/
def c_Python_pystate_c__PyThreadState_Prealloc_L1733_fn : CFunc :=
  { name := "_PyThreadState_Prealloc"
    pyFile := "Python/pystate.c"
    lineStart := 1733
    lineEnd := 1737
    params := ["interp"]
    body := (.ret (.call "_PyThreadState_New" [(.var "interp"), (.int 0)])) }

def c_Python_pystate_c__PyThreadState_Prealloc_L1733_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    callCFuncRet c_Python_pystate_c__PyThreadState_Prealloc_L1733_fn [a_interp] h = (defaultCEnv "_PyThreadState_New" [a_interp, (.int 0)] h).1

theorem c_Python_pystate_c__PyThreadState_Prealloc_L1733_thm : c_Python_pystate_c__PyThreadState_Prealloc_L1733_spec := by unfold c_Python_pystate_c__PyThreadState_Prealloc_L1733_spec c_Python_pystate_c__PyThreadState_Prealloc_L1733_fn; c_wp

/-- Mirror of `Python/pystate.c:2778-2780` (`PyThreadState_Next`). -/
def c_Python_pystate_c_PyThreadState_Next_L2778_fn : CFunc :=
  { name := "PyThreadState_Next"
    pyFile := "Python/pystate.c"
    lineStart := 2778
    lineEnd := 2780
    params := ["tstate"]
    body := (.ret (.field (.var "tstate") "next")) }

def c_Python_pystate_c_PyThreadState_Next_L2778_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    callCFuncRet c_Python_pystate_c_PyThreadState_Next_L2778_fn [(.ptr o_tstate)] h = (h.fields o_tstate "next")

theorem c_Python_pystate_c_PyThreadState_Next_L2778_thm : c_Python_pystate_c_PyThreadState_Next_L2778_spec := by unfold c_Python_pystate_c_PyThreadState_Next_L2778_spec c_Python_pystate_c_PyThreadState_Next_L2778_fn; c_wp

/-- Mirror of `Python/pystate.c:2966-2969` (`_PyGILState_GetInterpreterStateUnsafe`). -/
def c_Python_pystate_c__PyGILState_GetInterpreterStateUnsafe_L2966_fn : CFunc :=
  { name := "_PyGILState_GetInterpreterStateUnsafe"
    pyFile := "Python/pystate.c"
    lineStart := 2966
    lineEnd := 2969
    params := []
    body := (.ret (.field (.field (.var "_PyRuntime") "gilstate") "autoInterpreterState")) }

def c_Python_pystate_c__PyGILState_GetInterpreterStateUnsafe_L2966_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c__PyGILState_GetInterpreterStateUnsafe_L2966_fn [] h = (match (match .null with | CVal.ptr o => h.fields o "gilstate" | v => CVal.opaque "field:gilstate" [v]) with | CVal.ptr o => h.fields o "autoInterpreterState" | v => CVal.opaque "field:autoInterpreterState" [v])

theorem c_Python_pystate_c__PyGILState_GetInterpreterStateUnsafe_L2966_thm : c_Python_pystate_c__PyGILState_GetInterpreterStateUnsafe_L2966_spec := by unfold c_Python_pystate_c__PyGILState_GetInterpreterStateUnsafe_L2966_spec c_Python_pystate_c__PyGILState_GetInterpreterStateUnsafe_L2966_fn; c_wp

/-- Mirror of `Python/pystate.c:2974-2977` (`PyGILState_GetThisThreadState`). -/
def c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_fn : CFunc :=
  { name := "PyGILState_GetThisThreadState"
    pyFile := "Python/pystate.c"
    lineStart := 2974
    lineEnd := 2977
    params := []
    body := (.ret (.call "gilstate_get" [])) }

def c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_fn [] h = (defaultCEnv "gilstate_get" [] h).1

theorem c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_thm : c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_spec := by unfold c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_spec c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_fn; c_wp

/-- Mirror of `Python/pystate.c:2997-3007` (`get_main_interp_guard`). -/
def c_Python_pystate_c_get_main_interp_guard_L2997_fn : CFunc :=
  { name := "get_main_interp_guard"
    pyFile := "Python/pystate.c"
    lineStart := 2997
    lineEnd := 3007
    params := []
    body := (.seq (.callAssign "view" "PyInterpreterView_FromMain" []) (.seq (.ifElse (.binop .eq (.var "view") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "guard" "PyInterpreterGuard_FromView" [(.var "view")]) (.seq (.exprStmt (.call "PyInterpreterView_Close" [(.var "view")])) (.ret (.var "guard")))))) }

def c_Python_pystate_c_get_main_interp_guard_L2997_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyInterpreterView_FromMain" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_get_main_interp_guard_L2997_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyInterpreterView_FromMain" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_get_main_interp_guard_L2997_fn [] h = (defaultCEnv "PyInterpreterGuard_FromView" [(defaultCEnv "PyInterpreterView_FromMain" [] h).1] (defaultCEnv "PyInterpreterView_FromMain" [] h).2).1))

theorem c_Python_pystate_c_get_main_interp_guard_L2997_thm : c_Python_pystate_c_get_main_interp_guard_L2997_spec := by unfold c_Python_pystate_c_get_main_interp_guard_L2997_spec c_Python_pystate_c_get_main_interp_guard_L2997_fn; c_wp

/-- Mirror of `Python/pystate.c:3175-3180` (`_Py_GetConfig`). -/
def c_Python_pystate_c__Py_GetConfig_L3175_fn : CFunc :=
  { name := "_Py_GetConfig"
    pyFile := "Python/pystate.c"
    lineStart := 3175
    lineEnd := 3180
    params := []
    body := (.seq (.callAssign "tstate" "current_fast_get" []) (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.ret (.call "_PyInterpreterState_GetConfig" [(.field (.var "tstate") "interp")])))) }

def c_Python_pystate_c__Py_GetConfig_L3175_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c__Py_GetConfig_L3175_fn [] h = (defaultCEnv "_PyInterpreterState_GetConfig" [(match (defaultCEnv "current_fast_get" [] h).1 with | CVal.ptr o => (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "current_fast_get" [] h).1] (defaultCEnv "current_fast_get" [] h).2).2.fields o "interp" | v => CVal.opaque "field:interp" [v])] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "current_fast_get" [] h).1] (defaultCEnv "current_fast_get" [] h).2).2).1

theorem c_Python_pystate_c__Py_GetConfig_L3175_thm : c_Python_pystate_c__Py_GetConfig_L3175_spec := by unfold c_Python_pystate_c__Py_GetConfig_L3175_spec c_Python_pystate_c__Py_GetConfig_L3175_fn; c_wp

/-- Mirror of `Python/pystate.c:3277-3282` (`_PyThreadState_CheckConsistency`). -/
def c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_fn : CFunc :=
  { name := "_PyThreadState_CheckConsistency"
    pyFile := "Python/pystate.c"
    lineStart := 3277
    lineEnd := 3282
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyMem_IsPtrFreed" [(.var "tstate")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyMem_IsPtrFreed" [(.field (.var "tstate") "interp")]))])) (.ret (.int 1)))) }

def c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    callCFuncRet c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_fn [(.ptr o_tstate)] h = (.int 1)

theorem c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_thm : c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_spec := by unfold c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_spec c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_fn; c_wp

/-- Mirror of `Python/pystate.c:3295-3299` (`_PyThreadState_MustExit`). -/
def c_Python_pystate_c__PyThreadState_MustExit_L3295_fn : CFunc :=
  { name := "_PyThreadState_MustExit"
    pyFile := "Python/pystate.c"
    lineStart := 3295
    lineEnd := 3299
    params := ["tstate"]
    body := (.seq (.callAssign "state" "_Py_atomic_load_int_relaxed" [(.unop .addr (.field (.var "tstate") "state"))]) (.ret (.binop .eq (.var "state") (.int 3)))) }

def c_Python_pystate_c__PyThreadState_MustExit_L3295_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    callCFuncRet c_Python_pystate_c__PyThreadState_MustExit_L3295_fn [(.ptr o_tstate)] h = (evalBinOp .eq (defaultCEnv "_Py_atomic_load_int_relaxed" [(evalUnOp .addr (h.fields o_tstate "state"))] h).1 (.int 3))

theorem c_Python_pystate_c__PyThreadState_MustExit_L3295_thm : c_Python_pystate_c__PyThreadState_MustExit_L3295_spec := by unfold c_Python_pystate_c__PyThreadState_MustExit_L3295_spec c_Python_pystate_c__PyThreadState_MustExit_L3295_fn; c_wp

/-- Mirror of `Python/pystate.c:3302-3307` (`_PyThreadState_HangThread`). -/
def c_Python_pystate_c__PyThreadState_HangThread_L3302_fn : CFunc :=
  { name := "_PyThreadState_HangThread"
    pyFile := "Python/pystate.c"
    lineStart := 3302
    lineEnd := 3307
    params := ["tstate"]
    body := (.seq (.assignLocal "tstate_impl" (.var "tstate")) (.seq (.exprStmt (.call "decref_threadstate" [(.var "tstate_impl")])) (.exprStmt (.call "PyThread_hang_thread" [])))) }

def c_Python_pystate_c__PyThreadState_HangThread_L3302_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_pystate_c__PyThreadState_HangThread_L3302_fn [a_tstate] h).fields = ((defaultCEnv "PyThread_hang_thread" [] (defaultCEnv "decref_threadstate" [a_tstate] h).2).2).fields ∧
    (callCFuncHeap c_Python_pystate_c__PyThreadState_HangThread_L3302_fn [a_tstate] h).exc = ((defaultCEnv "PyThread_hang_thread" [] (defaultCEnv "decref_threadstate" [a_tstate] h).2).2).exc

theorem c_Python_pystate_c__PyThreadState_HangThread_L3302_thm : c_Python_pystate_c__PyThreadState_HangThread_L3302_spec := by unfold c_Python_pystate_c__PyThreadState_HangThread_L3302_spec c_Python_pystate_c__PyThreadState_HangThread_L3302_fn; c_wp

/-- Mirror of `Python/pystate.c:3389-3393` (`_Py_IsMainThread`). -/
def c_Python_pystate_c__Py_IsMainThread_L3389_fn : CFunc :=
  { name := "_Py_IsMainThread"
    pyFile := "Python/pystate.c"
    lineStart := 3389
    lineEnd := 3393
    params := []
    body := (.seq (.callAssign "thread" "PyThread_get_thread_ident" []) (.ret (.binop .eq (.var "thread") (.field (.var "_PyRuntime") "main_thread")))) }

def c_Python_pystate_c__Py_IsMainThread_L3389_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c__Py_IsMainThread_L3389_fn [] h = (evalBinOp .eq (defaultCEnv "PyThread_get_thread_ident" [] h).1 (match .null with | CVal.ptr o => (defaultCEnv "PyThread_get_thread_ident" [] h).2.fields o "main_thread" | v => CVal.opaque "field:main_thread" [v]))

theorem c_Python_pystate_c__Py_IsMainThread_L3389_thm : c_Python_pystate_c__Py_IsMainThread_L3389_spec := by unfold c_Python_pystate_c__Py_IsMainThread_L3389_spec c_Python_pystate_c__Py_IsMainThread_L3389_fn; c_wp

/-- Mirror of `Python/pystate.c:3404-3412` (`_Py_IsMainInterpreterFinalizing`). -/
def c_Python_pystate_c__Py_IsMainInterpreterFinalizing_L3404_fn : CFunc :=
  { name := "_Py_IsMainInterpreterFinalizing"
    pyFile := "Python/pystate.c"
    lineStart := 3404
    lineEnd := 3412
    params := ["interp"]
    body := (.ret (.binop .and (.binop .ne (.call "_PyRuntimeState_GetFinalizing" [(.unop .addr (.var "_PyRuntime"))]) (.int 0)) (.binop .eq (.var "interp") (.unop .addr (.field (.var "_PyRuntime") "_main_interpreter"))))) }

def c_Python_pystate_c__Py_IsMainInterpreterFinalizing_L3404_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    callCFuncRet c_Python_pystate_c__Py_IsMainInterpreterFinalizing_L3404_fn [a_interp] h = (evalBinOp .and (evalBinOp .ne (defaultCEnv "_PyRuntimeState_GetFinalizing" [(evalUnOp .addr .null)] h).1 (.int 0)) (evalBinOp .eq a_interp (evalUnOp .addr (match .null with | CVal.ptr o => (defaultCEnv "_PyRuntimeState_GetFinalizing" [(evalUnOp .addr .null)] h).2.fields o "_main_interpreter" | v => CVal.opaque "field:_main_interpreter" [v]))))

theorem c_Python_pystate_c__Py_IsMainInterpreterFinalizing_L3404_thm : c_Python_pystate_c__Py_IsMainInterpreterFinalizing_L3404_spec := by unfold c_Python_pystate_c__Py_IsMainInterpreterFinalizing_L3404_spec c_Python_pystate_c__Py_IsMainInterpreterFinalizing_L3404_fn; c_wp

/-- Mirror of `Python/pystate.c:3416-3423` (`_Py_GetMainConfig`). -/
def c_Python_pystate_c__Py_GetMainConfig_L3416_fn : CFunc :=
  { name := "_Py_GetMainConfig"
    pyFile := "Python/pystate.c"
    lineStart := 3416
    lineEnd := 3423
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_Main" []) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyInterpreterState_GetConfig" [(.var "interp")])))) }

def c_Python_pystate_c__Py_GetMainConfig_L3416_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyInterpreterState_Main" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c__Py_GetMainConfig_L3416_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyInterpreterState_Main" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c__Py_GetMainConfig_L3416_fn [] h = (defaultCEnv "_PyInterpreterState_GetConfig" [(defaultCEnv "_PyInterpreterState_Main" [] h).1] (defaultCEnv "_PyInterpreterState_Main" [] h).2).1))

theorem c_Python_pystate_c__Py_GetMainConfig_L3416_thm : c_Python_pystate_c__Py_GetMainConfig_L3416_spec := by unfold c_Python_pystate_c__Py_GetMainConfig_L3416_spec c_Python_pystate_c__Py_GetMainConfig_L3416_fn; c_wp

/-- Mirror of `Python/pystate.c:3435-3440` (`_PyInterpreterGuard_GetInterpreter`). -/
def c_Python_pystate_c__PyInterpreterGuard_GetInterpreter_L3435_fn : CFunc :=
  { name := "_PyInterpreterGuard_GetInterpreter"
    pyFile := "Python/pystate.c"
    lineStart := 3435
    lineEnd := 3440
    params := ["guard"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "guard") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "guard") "interp") (.int 0))])) (.ret (.field (.var "guard") "interp")))) }

def c_Python_pystate_c__PyInterpreterGuard_GetInterpreter_L3435_spec : Prop :=
  ∀ (h : CHeap) (o_guard : Nat),
    callCFuncRet c_Python_pystate_c__PyInterpreterGuard_GetInterpreter_L3435_fn [(.ptr o_guard)] h = (h.fields o_guard "interp")

theorem c_Python_pystate_c__PyInterpreterGuard_GetInterpreter_L3435_thm : c_Python_pystate_c__PyInterpreterGuard_GetInterpreter_L3435_spec := by unfold c_Python_pystate_c__PyInterpreterGuard_GetInterpreter_L3435_spec c_Python_pystate_c__PyInterpreterGuard_GetInterpreter_L3435_fn; c_wp

/-- Mirror of `Python/pystate.c:3464-3483` (`PyInterpreterGuard_FromCurrent`). -/
def c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_fn : CFunc :=
  { name := "PyInterpreterGuard_FromCurrent"
    pyFile := "Python/pystate.c"
    lineStart := 3464
    lineEnd := 3483
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interp") (.int 0))])) (.seq (.callAssign "guard" "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])]) (.seq (.ifElse (.binop .eq (.var "guard") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.call "try_acquire_interp_guard" [(.var "interp"), (.var "guard")]) (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "guard")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_PythonFinalizationError"), (.str "cannot acquire finalization guard anymore")])) (.ret (.int 0)))) .nop) (.ret (.var "guard"))))))) }

def c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "try_acquire_interp_guard" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1] (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "try_acquire_interp_guard" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1] (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_fn [] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterGuard" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1))

theorem c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_thm : c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_spec := by unfold c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_spec c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_fn; c_wp

/-- Mirror of `Python/pystate.c:3501-3505` (`PyInterpreterGuard_Close`). -/
def c_Python_pystate_c_PyInterpreterGuard_Close_L3501_fn : CFunc :=
  { name := "PyInterpreterGuard_Close"
    pyFile := "Python/pystate.c"
    lineStart := 3501
    lineEnd := 3505
    params := ["guard"]
    body := (.seq (.exprStmt (.call "release_interp_guard" [(.var "guard")])) (.exprStmt (.call "PyMem_RawFree" [(.var "guard")]))) }

def c_Python_pystate_c_PyInterpreterGuard_Close_L3501_spec : Prop :=
  ∀ (h : CHeap) (a_guard : CVal),
    (callCFuncHeap c_Python_pystate_c_PyInterpreterGuard_Close_L3501_fn [a_guard] h).fields = ((defaultCEnv "PyMem_RawFree" [a_guard] (defaultCEnv "release_interp_guard" [a_guard] h).2).2).fields ∧
    (callCFuncHeap c_Python_pystate_c_PyInterpreterGuard_Close_L3501_fn [a_guard] h).exc = ((defaultCEnv "PyMem_RawFree" [a_guard] (defaultCEnv "release_interp_guard" [a_guard] h).2).2).exc

theorem c_Python_pystate_c_PyInterpreterGuard_Close_L3501_thm : c_Python_pystate_c_PyInterpreterGuard_Close_L3501_spec := by unfold c_Python_pystate_c_PyInterpreterGuard_Close_L3501_spec c_Python_pystate_c_PyInterpreterGuard_Close_L3501_fn; c_wp

/-- Mirror of `Python/pystate.c:3508-3512` (`_PyInterpreterGuard_TryAcquire`). -/
def c_Python_pystate_c__PyInterpreterGuard_TryAcquire_L3508_fn : CFunc :=
  { name := "_PyInterpreterGuard_TryAcquire"
    pyFile := "Python/pystate.c"
    lineStart := 3508
    lineEnd := 3512
    params := ["interp", "guard"]
    body := (.ret (.call "try_acquire_interp_guard" [(.var "interp"), (.var "guard")])) }

def c_Python_pystate_c__PyInterpreterGuard_TryAcquire_L3508_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_guard : CVal),
    callCFuncRet c_Python_pystate_c__PyInterpreterGuard_TryAcquire_L3508_fn [a_interp, a_guard] h = (defaultCEnv "try_acquire_interp_guard" [a_interp, a_guard] h).1

theorem c_Python_pystate_c__PyInterpreterGuard_TryAcquire_L3508_thm : c_Python_pystate_c__PyInterpreterGuard_TryAcquire_L3508_spec := by unfold c_Python_pystate_c__PyInterpreterGuard_TryAcquire_L3508_spec c_Python_pystate_c__PyInterpreterGuard_TryAcquire_L3508_fn; c_wp

/-- Mirror of `Python/pystate.c:3515-3518` (`_PyInterpreterGuard_Release`). -/
def c_Python_pystate_c__PyInterpreterGuard_Release_L3515_fn : CFunc :=
  { name := "_PyInterpreterGuard_Release"
    pyFile := "Python/pystate.c"
    lineStart := 3515
    lineEnd := 3518
    params := ["guard"]
    body := (.exprStmt (.call "release_interp_guard" [(.var "guard")])) }

def c_Python_pystate_c__PyInterpreterGuard_Release_L3515_spec : Prop :=
  ∀ (h : CHeap) (a_guard : CVal),
    (callCFuncHeap c_Python_pystate_c__PyInterpreterGuard_Release_L3515_fn [a_guard] h).fields = ((defaultCEnv "release_interp_guard" [a_guard] h).2).fields ∧
    (callCFuncHeap c_Python_pystate_c__PyInterpreterGuard_Release_L3515_fn [a_guard] h).exc = ((defaultCEnv "release_interp_guard" [a_guard] h).2).exc

theorem c_Python_pystate_c__PyInterpreterGuard_Release_L3515_thm : c_Python_pystate_c__PyInterpreterGuard_Release_L3515_spec := by unfold c_Python_pystate_c__PyInterpreterGuard_Release_L3515_spec c_Python_pystate_c__PyInterpreterGuard_Release_L3515_fn; c_wp

/-- Mirror of `Python/pystate.c:3521-3536` (`PyInterpreterView_FromCurrent`). -/
def c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_fn : CFunc :=
  { name := "PyInterpreterView_FromCurrent"
    pyFile := "Python/pystate.c"
    lineStart := 3521
    lineEnd := 3536
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interp") (.int 0))])) (.seq (.callAssign "view" "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterView" [])]) (.seq (.ifElse (.binop .eq (.var "view") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "view") "id" (.field (.var "interp") "id")) (.ret (.var "view"))))))) }

def c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterView" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterView" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_fn [] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterView" [])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1))

theorem c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_thm : c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_spec := by unfold c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_spec c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_fn; c_wp

/-- Mirror of `Python/pystate.c:3539-3543` (`PyInterpreterView_Close`). -/
def c_Python_pystate_c_PyInterpreterView_Close_L3539_fn : CFunc :=
  { name := "PyInterpreterView_Close"
    pyFile := "Python/pystate.c"
    lineStart := 3539
    lineEnd := 3543
    params := ["view"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "view") (.int 0))])) (.exprStmt (.call "PyMem_RawFree" [(.var "view")]))) }

def c_Python_pystate_c_PyInterpreterView_Close_L3539_spec : Prop :=
  ∀ (h : CHeap) (a_view : CVal),
    (callCFuncHeap c_Python_pystate_c_PyInterpreterView_Close_L3539_fn [a_view] h).fields = ((defaultCEnv "PyMem_RawFree" [a_view] h).2).fields ∧
    (callCFuncHeap c_Python_pystate_c_PyInterpreterView_Close_L3539_fn [a_view] h).exc = ((defaultCEnv "PyMem_RawFree" [a_view] h).2).exc

theorem c_Python_pystate_c_PyInterpreterView_Close_L3539_thm : c_Python_pystate_c_PyInterpreterView_Close_L3539_spec := by unfold c_Python_pystate_c_PyInterpreterView_Close_L3539_spec c_Python_pystate_c_PyInterpreterView_Close_L3539_fn; c_wp

/-- Mirror of `Python/pystate.c:3583-3594` (`PyInterpreterView_FromMain`). -/
def c_Python_pystate_c_PyInterpreterView_FromMain_L3583_fn : CFunc :=
  { name := "PyInterpreterView_FromMain"
    pyFile := "Python/pystate.c"
    lineStart := 3583
    lineEnd := 3594
    params := []
    body := (.seq (.callAssign "view" "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterView" [])]) (.seq (.ifElse (.binop .eq (.var "view") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "view") "id" (.int 0)) (.ret (.var "view"))))) }

def c_Python_pystate_c_PyInterpreterView_FromMain_L3583_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterView" [])] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyInterpreterView_FromMain_L3583_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterView" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_PyInterpreterView_FromMain_L3583_fn [] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_PyInterpreterView" [])] h).1))

theorem c_Python_pystate_c_PyInterpreterView_FromMain_L3583_thm : c_Python_pystate_c_PyInterpreterView_FromMain_L3583_spec := by unfold c_Python_pystate_c_PyInterpreterView_FromMain_L3583_spec c_Python_pystate_c_PyInterpreterView_FromMain_L3583_fn; c_wp

/-- Mirror of `Python/pystate.c:2139-2146` (`PyThreadState_GetDict`). -/
def c_Python_pystate_c_PyThreadState_GetDict_L2139_fn : CFunc :=
  { name := "PyThreadState_GetDict"
    pyFile := "Python/pystate.c"
    lineStart := 2139
    lineEnd := 2146
    params := []
    body := (.seq (.callAssign "tstate" "current_fast_get" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_PyThreadState_GetDict" [(.var "tstate")])))) }

def c_Python_pystate_c_PyThreadState_GetDict_L2139_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "current_fast_get" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c_PyThreadState_GetDict_L2139_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "current_fast_get" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c_PyThreadState_GetDict_L2139_fn [] h = (defaultCEnv "_PyThreadState_GetDict" [(defaultCEnv "current_fast_get" [] h).1] (defaultCEnv "current_fast_get" [] h).2).1))

theorem c_Python_pystate_c_PyThreadState_GetDict_L2139_thm : c_Python_pystate_c_PyThreadState_GetDict_L2139_spec := by unfold c_Python_pystate_c_PyThreadState_GetDict_L2139_spec c_Python_pystate_c_PyThreadState_GetDict_L2139_fn; c_wp

/-- Mirror of `Python/pystate.c:2150-2154` (`PyThreadState_GetInterpreter`). -/
def c_Python_pystate_c_PyThreadState_GetInterpreter_L2150_fn : CFunc :=
  { name := "PyThreadState_GetInterpreter"
    pyFile := "Python/pystate.c"
    lineStart := 2150
    lineEnd := 2154
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.ret (.field (.var "tstate") "interp"))) }

def c_Python_pystate_c_PyThreadState_GetInterpreter_L2150_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    callCFuncRet c_Python_pystate_c_PyThreadState_GetInterpreter_L2150_fn [(.ptr o_tstate)] h = (h.fields o_tstate "interp")

theorem c_Python_pystate_c_PyThreadState_GetInterpreter_L2150_thm : c_Python_pystate_c_PyThreadState_GetInterpreter_L2150_spec := by unfold c_Python_pystate_c_PyThreadState_GetInterpreter_L2150_spec c_Python_pystate_c_PyThreadState_GetInterpreter_L2150_fn; c_wp

/-- Mirror of `Python/pystate.c:2174-2178` (`PyThreadState_GetID`). -/
def c_Python_pystate_c_PyThreadState_GetID_L2174_fn : CFunc :=
  { name := "PyThreadState_GetID"
    pyFile := "Python/pystate.c"
    lineStart := 2174
    lineEnd := 2178
    params := ["tstate"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.ret (.field (.var "tstate") "id"))) }

def c_Python_pystate_c_PyThreadState_GetID_L2174_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    callCFuncRet c_Python_pystate_c_PyThreadState_GetID_L2174_fn [(.ptr o_tstate)] h = (h.fields o_tstate "id")

theorem c_Python_pystate_c_PyThreadState_GetID_L2174_thm : c_Python_pystate_c_PyThreadState_GetID_L2174_spec := by unfold c_Python_pystate_c_PyThreadState_GetID_L2174_spec c_Python_pystate_c_PyThreadState_GetID_L2174_fn; c_wp

/-- Mirror of `Python/pystate.c:2370-2373` (`_PyThreadState_Detach`). -/
def c_Python_pystate_c__PyThreadState_Detach_L2370_fn : CFunc :=
  { name := "_PyThreadState_Detach"
    pyFile := "Python/pystate.c"
    lineStart := 2370
    lineEnd := 2373
    params := ["tstate"]
    body := (.exprStmt (.call "detach_thread" [(.var "tstate"), (.int 0)])) }

def c_Python_pystate_c__PyThreadState_Detach_L2370_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (callCFuncHeap c_Python_pystate_c__PyThreadState_Detach_L2370_fn [a_tstate] h).fields = ((defaultCEnv "detach_thread" [a_tstate, (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_pystate_c__PyThreadState_Detach_L2370_fn [a_tstate] h).exc = ((defaultCEnv "detach_thread" [a_tstate, (.int 0)] h).2).exc

theorem c_Python_pystate_c__PyThreadState_Detach_L2370_thm : c_Python_pystate_c__PyThreadState_Detach_L2370_spec := by unfold c_Python_pystate_c__PyThreadState_Detach_L2370_spec c_Python_pystate_c__PyThreadState_Detach_L2370_fn; c_wp

/-- Mirror of `Python/pystate.c:2409-2415` (`_PyThreadState_SetShuttingDown`). -/
def c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_fn : CFunc :=
  { name := "_PyThreadState_SetShuttingDown"
    pyFile := "Python/pystate.c"
    lineStart := 2409
    lineEnd := 2415
    params := ["tstate"]
    body := (.exprStmt (.call "_Py_atomic_store_int" [(.unop .addr (.field (.var "tstate") "state")), (.int 3)])) }

def c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (callCFuncHeap c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_fn [(.ptr o_tstate)] h).fields = ((defaultCEnv "_Py_atomic_store_int" [(evalUnOp .addr (h.fields o_tstate "state")), (.int 3)] h).2).fields ∧
    (callCFuncHeap c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_fn [(.ptr o_tstate)] h).exc = ((defaultCEnv "_Py_atomic_store_int" [(evalUnOp .addr (h.fields o_tstate "state")), (.int 3)] h).2).exc

theorem c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_thm : c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_spec := by unfold c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_spec c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_fn; c_wp

/-- Mirror of `Python/pystate.c:2688-2691` (`PyThreadState_GetUnchecked`). -/
def c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_fn : CFunc :=
  { name := "PyThreadState_GetUnchecked"
    pyFile := "Python/pystate.c"
    lineStart := 2688
    lineEnd := 2691
    params := []
    body := (.ret (.call "current_fast_get" [])) }

def c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_fn [] h = (defaultCEnv "current_fast_get" [] h).1

theorem c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_thm : c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_spec := by unfold c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_spec c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_fn; c_wp

/-- Mirror of `Python/pystate.c:2695-2700` (`PyThreadState_Get`). -/
def c_Python_pystate_c_PyThreadState_Get_L2695_fn : CFunc :=
  { name := "PyThreadState_Get"
    pyFile := "Python/pystate.c"
    lineStart := 2695
    lineEnd := 2700
    params := []
    body := (.seq (.callAssign "tstate" "current_fast_get" []) (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.ret (.var "tstate")))) }

def c_Python_pystate_c_PyThreadState_Get_L2695_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_pystate_c_PyThreadState_Get_L2695_fn [] h = (defaultCEnv "current_fast_get" [] h).1

theorem c_Python_pystate_c_PyThreadState_Get_L2695_thm : c_Python_pystate_c_PyThreadState_Get_L2695_spec := by unfold c_Python_pystate_c_PyThreadState_Get_L2695_spec c_Python_pystate_c_PyThreadState_Get_L2695_fn; c_wp

/-- Mirror of `Python/pystate.c:2703-2713` (`_PyThreadState_Swap`). -/
def c_Python_pystate_c__PyThreadState_Swap_L2703_fn : CFunc :=
  { name := "_PyThreadState_Swap"
    pyFile := "Python/pystate.c"
    lineStart := 2703
    lineEnd := 2713
    params := ["runtime", "newts"]
    body := (.seq (.callAssign "oldts" "current_fast_get" []) (.seq (.ifElse (.binop .ne (.var "oldts") (.int 0)) (.exprStmt (.call "_PyThreadState_Detach" [(.var "oldts")])) .nop) (.seq (.ifElse (.binop .ne (.var "newts") (.int 0)) (.exprStmt (.call "_PyThreadState_Attach" [(.var "newts")])) .nop) (.ret (.var "oldts"))))) }

def c_Python_pystate_c__PyThreadState_Swap_L2703_spec : Prop :=
  ∀ (h : CHeap) (a_runtime : CVal) (a_newts : CVal),
    (((evalBinOp .ne (defaultCEnv "current_fast_get" [] h).1 (.int 0))).truthy = true → ((evalBinOp .ne a_newts (.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c__PyThreadState_Swap_L2703_fn [a_runtime, a_newts] h = (defaultCEnv "current_fast_get" [] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "current_fast_get" [] h).1 (.int 0))).truthy = true → ((evalBinOp .ne a_newts (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c__PyThreadState_Swap_L2703_fn [a_runtime, a_newts] h = (defaultCEnv "current_fast_get" [] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "current_fast_get" [] h).1 (.int 0))).truthy = false → ((evalBinOp .ne a_newts (.int 0))).truthy = true → (callCFuncRet c_Python_pystate_c__PyThreadState_Swap_L2703_fn [a_runtime, a_newts] h = (defaultCEnv "current_fast_get" [] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "current_fast_get" [] h).1 (.int 0))).truthy = false → ((evalBinOp .ne a_newts (.int 0))).truthy = false → (callCFuncRet c_Python_pystate_c__PyThreadState_Swap_L2703_fn [a_runtime, a_newts] h = (defaultCEnv "current_fast_get" [] h).1))

theorem c_Python_pystate_c__PyThreadState_Swap_L2703_thm : c_Python_pystate_c__PyThreadState_Swap_L2703_spec := by unfold c_Python_pystate_c__PyThreadState_Swap_L2703_spec c_Python_pystate_c__PyThreadState_Swap_L2703_fn; c_wp

/-- Mirror of `Python/pystate.c:2716-2719` (`PyThreadState_Swap`). -/
def c_Python_pystate_c_PyThreadState_Swap_L2716_fn : CFunc :=
  { name := "PyThreadState_Swap"
    pyFile := "Python/pystate.c"
    lineStart := 2716
    lineEnd := 2719
    params := ["newts"]
    body := (.ret (.call "_PyThreadState_Swap" [(.unop .addr (.var "_PyRuntime")), (.var "newts")])) }

def c_Python_pystate_c_PyThreadState_Swap_L2716_spec : Prop :=
  ∀ (h : CHeap) (a_newts : CVal),
    callCFuncRet c_Python_pystate_c_PyThreadState_Swap_L2716_fn [a_newts] h = (defaultCEnv "_PyThreadState_Swap" [(evalUnOp .addr .null), a_newts] h).1

theorem c_Python_pystate_c_PyThreadState_Swap_L2716_thm : c_Python_pystate_c_PyThreadState_Swap_L2716_spec := by unfold c_Python_pystate_c_PyThreadState_Swap_L2716_spec c_Python_pystate_c_PyThreadState_Swap_L2716_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1561-1568` (`_asyncio_Future__source_traceback_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_fn : CFunc :=
  { name := "_asyncio_Future__source_traceback_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1561
    lineEnd := 1568
    params := ["self"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "future_is_alive" [(.var "self")])) (.binop .eq (.field (.var "self") "fut_source_tb") (.int 0))) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "fut_source_tb")]))) }

def c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1) (evalBinOp .eq ((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_source_tb") (.int 0)))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_fn [(.ptr o_self)] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1) (evalBinOp .eq ((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_source_tb") (.int 0)))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_source_tb")] (defaultCEnv "future_is_alive" [(.ptr o_self)] h).2).1))

theorem c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_thm : c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_spec c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-pystate-c-reset-threadstate-L1473"
    pyFile := "Python/pystate.c"
    pyFns := ["reset_threadstate"]
    statement := "reset_threadstate satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:1473-1479"
    status := .proven
    prop := ``c_Python_pystate_c_reset_threadstate_L1473_spec
    thm := some ``c_Python_pystate_c_reset_threadstate_L1473_thm },
  { id := "c-wp-Python-pystate-c-decref-threadstate-L1523"
    pyFile := "Python/pystate.c"
    pyFns := ["decref_threadstate"]
    statement := "decref_threadstate satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:1523-1529"
    status := .proven
    prop := ``c_Python_pystate_c_decref_threadstate_L1523_spec
    thm := some ``c_Python_pystate_c_decref_threadstate_L1523_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-New-L1705"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_New"]
    statement := "PyThreadState_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:1705-1708"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_New_L1705_spec
    thm := some ``c_Python_pystate_c_PyThreadState_New_L1705_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-NewBound-L1711"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_NewBound"]
    statement := "_PyThreadState_NewBound satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pystate.c:1711-1723"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_NewBound_L1711_spec
    thm := some ``c_Python_pystate_c__PyThreadState_NewBound_L1711_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-New-L1727"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_New"]
    statement := "_PyThreadState_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:1727-1730"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_New_L1727_spec
    thm := some ``c_Python_pystate_c__PyThreadState_New_L1727_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Prealloc-L1733"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_Prealloc"]
    statement := "_PyThreadState_Prealloc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:1733-1737"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_Prealloc_L1733_spec
    thm := some ``c_Python_pystate_c__PyThreadState_Prealloc_L1733_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Next-L2778"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_Next"]
    statement := "PyThreadState_Next satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2778-2780"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_Next_L2778_spec
    thm := some ``c_Python_pystate_c_PyThreadState_Next_L2778_thm },
  { id := "c-wp-Python-pystate-c-PyGILState-GetInterpreterStateUnsafe-L2966"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyGILState_GetInterpreterStateUnsafe"]
    statement := "_PyGILState_GetInterpreterStateUnsafe satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2966-2969"
    status := .proven
    prop := ``c_Python_pystate_c__PyGILState_GetInterpreterStateUnsafe_L2966_spec
    thm := some ``c_Python_pystate_c__PyGILState_GetInterpreterStateUnsafe_L2966_thm },
  { id := "c-wp-Python-pystate-c-PyGILState-GetThisThreadState-L2974"
    pyFile := "Python/pystate.c"
    pyFns := ["PyGILState_GetThisThreadState"]
    statement := "PyGILState_GetThisThreadState satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2974-2977"
    status := .proven
    prop := ``c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_spec
    thm := some ``c_Python_pystate_c_PyGILState_GetThisThreadState_L2974_thm },
  { id := "c-wp-Python-pystate-c-get-main-interp-guard-L2997"
    pyFile := "Python/pystate.c"
    pyFns := ["get_main_interp_guard"]
    statement := "get_main_interp_guard satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:2997-3007"
    status := .proven
    prop := ``c_Python_pystate_c_get_main_interp_guard_L2997_spec
    thm := some ``c_Python_pystate_c_get_main_interp_guard_L2997_thm },
  { id := "c-wp-Python-pystate-c-Py-GetConfig-L3175"
    pyFile := "Python/pystate.c"
    pyFns := ["_Py_GetConfig"]
    statement := "_Py_GetConfig satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:3175-3180"
    status := .proven
    prop := ``c_Python_pystate_c__Py_GetConfig_L3175_spec
    thm := some ``c_Python_pystate_c__Py_GetConfig_L3175_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-CheckConsistency-L3277"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_CheckConsistency"]
    statement := "_PyThreadState_CheckConsistency satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:3277-3282"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_spec
    thm := some ``c_Python_pystate_c__PyThreadState_CheckConsistency_L3277_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-MustExit-L3295"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_MustExit"]
    statement := "_PyThreadState_MustExit satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:3295-3299"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_MustExit_L3295_spec
    thm := some ``c_Python_pystate_c__PyThreadState_MustExit_L3295_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-HangThread-L3302"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_HangThread"]
    statement := "_PyThreadState_HangThread satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:3302-3307"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_HangThread_L3302_spec
    thm := some ``c_Python_pystate_c__PyThreadState_HangThread_L3302_thm },
  { id := "c-wp-Python-pystate-c-Py-IsMainThread-L3389"
    pyFile := "Python/pystate.c"
    pyFns := ["_Py_IsMainThread"]
    statement := "_Py_IsMainThread satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:3389-3393"
    status := .proven
    prop := ``c_Python_pystate_c__Py_IsMainThread_L3389_spec
    thm := some ``c_Python_pystate_c__Py_IsMainThread_L3389_thm },
  { id := "c-wp-Python-pystate-c-Py-IsMainInterpreterFinalizing-L3404"
    pyFile := "Python/pystate.c"
    pyFns := ["_Py_IsMainInterpreterFinalizing"]
    statement := "_Py_IsMainInterpreterFinalizing satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:3404-3412"
    status := .proven
    prop := ``c_Python_pystate_c__Py_IsMainInterpreterFinalizing_L3404_spec
    thm := some ``c_Python_pystate_c__Py_IsMainInterpreterFinalizing_L3404_thm },
  { id := "c-wp-Python-pystate-c-Py-GetMainConfig-L3416"
    pyFile := "Python/pystate.c"
    pyFns := ["_Py_GetMainConfig"]
    statement := "_Py_GetMainConfig satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:3416-3423"
    status := .proven
    prop := ``c_Python_pystate_c__Py_GetMainConfig_L3416_spec
    thm := some ``c_Python_pystate_c__Py_GetMainConfig_L3416_thm },
  { id := "c-wp-Python-pystate-c-PyInterpreterGuard-GetInterpreter-L3435"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyInterpreterGuard_GetInterpreter"]
    statement := "_PyInterpreterGuard_GetInterpreter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:3435-3440"
    status := .proven
    prop := ``c_Python_pystate_c__PyInterpreterGuard_GetInterpreter_L3435_spec
    thm := some ``c_Python_pystate_c__PyInterpreterGuard_GetInterpreter_L3435_thm },
  { id := "c-wp-Python-pystate-c-PyInterpreterGuard-FromCurrent-L3464"
    pyFile := "Python/pystate.c"
    pyFns := ["PyInterpreterGuard_FromCurrent"]
    statement := "PyInterpreterGuard_FromCurrent satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pystate.c:3464-3483"
    status := .proven
    prop := ``c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_spec
    thm := some ``c_Python_pystate_c_PyInterpreterGuard_FromCurrent_L3464_thm },
  { id := "c-wp-Python-pystate-c-PyInterpreterGuard-Close-L3501"
    pyFile := "Python/pystate.c"
    pyFns := ["PyInterpreterGuard_Close"]
    statement := "PyInterpreterGuard_Close satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:3501-3505"
    status := .proven
    prop := ``c_Python_pystate_c_PyInterpreterGuard_Close_L3501_spec
    thm := some ``c_Python_pystate_c_PyInterpreterGuard_Close_L3501_thm },
  { id := "c-wp-Python-pystate-c-PyInterpreterGuard-TryAcquire-L3508"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyInterpreterGuard_TryAcquire"]
    statement := "_PyInterpreterGuard_TryAcquire satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:3508-3512"
    status := .proven
    prop := ``c_Python_pystate_c__PyInterpreterGuard_TryAcquire_L3508_spec
    thm := some ``c_Python_pystate_c__PyInterpreterGuard_TryAcquire_L3508_thm },
  { id := "c-wp-Python-pystate-c-PyInterpreterGuard-Release-L3515"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyInterpreterGuard_Release"]
    statement := "_PyInterpreterGuard_Release satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:3515-3518"
    status := .proven
    prop := ``c_Python_pystate_c__PyInterpreterGuard_Release_L3515_spec
    thm := some ``c_Python_pystate_c__PyInterpreterGuard_Release_L3515_thm },
  { id := "c-wp-Python-pystate-c-PyInterpreterView-FromCurrent-L3521"
    pyFile := "Python/pystate.c"
    pyFns := ["PyInterpreterView_FromCurrent"]
    statement := "PyInterpreterView_FromCurrent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:3521-3536"
    status := .proven
    prop := ``c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_spec
    thm := some ``c_Python_pystate_c_PyInterpreterView_FromCurrent_L3521_thm },
  { id := "c-wp-Python-pystate-c-PyInterpreterView-Close-L3539"
    pyFile := "Python/pystate.c"
    pyFns := ["PyInterpreterView_Close"]
    statement := "PyInterpreterView_Close satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:3539-3543"
    status := .proven
    prop := ``c_Python_pystate_c_PyInterpreterView_Close_L3539_spec
    thm := some ``c_Python_pystate_c_PyInterpreterView_Close_L3539_thm },
  { id := "c-wp-Python-pystate-c-PyInterpreterView-FromMain-L3583"
    pyFile := "Python/pystate.c"
    pyFns := ["PyInterpreterView_FromMain"]
    statement := "PyInterpreterView_FromMain satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:3583-3594"
    status := .proven
    prop := ``c_Python_pystate_c_PyInterpreterView_FromMain_L3583_spec
    thm := some ``c_Python_pystate_c_PyInterpreterView_FromMain_L3583_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-GetDict-L2139"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_GetDict"]
    statement := "PyThreadState_GetDict satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/pystate.c:2139-2146"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_GetDict_L2139_spec
    thm := some ``c_Python_pystate_c_PyThreadState_GetDict_L2139_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-GetInterpreter-L2150"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_GetInterpreter"]
    statement := "PyThreadState_GetInterpreter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2150-2154"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_GetInterpreter_L2150_spec
    thm := some ``c_Python_pystate_c_PyThreadState_GetInterpreter_L2150_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-GetID-L2174"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_GetID"]
    statement := "PyThreadState_GetID satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2174-2178"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_GetID_L2174_spec
    thm := some ``c_Python_pystate_c_PyThreadState_GetID_L2174_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Detach-L2370"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_Detach"]
    statement := "_PyThreadState_Detach satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:2370-2373"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_Detach_L2370_spec
    thm := some ``c_Python_pystate_c__PyThreadState_Detach_L2370_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-SetShuttingDown-L2409"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_SetShuttingDown"]
    statement := "_PyThreadState_SetShuttingDown satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pystate.c:2409-2415"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_spec
    thm := some ``c_Python_pystate_c__PyThreadState_SetShuttingDown_L2409_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-GetUnchecked-L2688"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_GetUnchecked"]
    statement := "PyThreadState_GetUnchecked satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2688-2691"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_spec
    thm := some ``c_Python_pystate_c_PyThreadState_GetUnchecked_L2688_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Get-L2695"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_Get"]
    statement := "PyThreadState_Get satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2695-2700"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_Get_L2695_spec
    thm := some ``c_Python_pystate_c_PyThreadState_Get_L2695_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Swap-L2703"
    pyFile := "Python/pystate.c"
    pyFns := ["_PyThreadState_Swap"]
    statement := "_PyThreadState_Swap satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pystate.c:2703-2713"
    status := .proven
    prop := ``c_Python_pystate_c__PyThreadState_Swap_L2703_spec
    thm := some ``c_Python_pystate_c__PyThreadState_Swap_L2703_thm },
  { id := "c-wp-Python-pystate-c-PyThreadState-Swap-L2716"
    pyFile := "Python/pystate.c"
    pyFns := ["PyThreadState_Swap"]
    statement := "PyThreadState_Swap satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystate.c:2716-2719"
    status := .proven
    prop := ``c_Python_pystate_c_PyThreadState_Swap_L2716_spec
    thm := some ``c_Python_pystate_c_PyThreadState_Swap_L2716_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-source-traceback-get-impl-L1561"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__source_traceback_get_impl"]
    statement := "_asyncio_Future__source_traceback_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1561-1568"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__source_traceback_get_impl_L1561_thm }
]

end PyLean.CWP.CWave12c
