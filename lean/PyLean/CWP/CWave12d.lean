import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave12d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_asynciomodule.c:1577-1584` (`_asyncio_Future__cancel_message_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_fn : CFunc :=
  { name := "_asyncio_Future__cancel_message_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1577
    lineEnd := 1584
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "fut_cancel_msg") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "fut_cancel_msg")]))) }

def c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "fut_cancel_msg") (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_fn [(.ptr o_self)] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .eq (h.fields o_self "fut_cancel_msg") (.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "fut_cancel_msg")] h).1))

theorem c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_thm : c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_spec c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1593-1599` (`_asyncio_Future__cancel_message_set_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__cancel_message_set_impl_L1593_fn : CFunc :=
  { name := "_asyncio_Future__cancel_message_set_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1593
    lineEnd := 1599
    params := ["self", "value"]
    body := (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "value")])) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "fut_cancel_msg")), (.var "value")])) (.ret (.int 0)))) }

def c_Modules__asynciomodule_c__asyncio_Future__cancel_message_set_impl_L1593_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_value : Nat),
    callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__cancel_message_set_impl_L1593_fn [(.ptr o_self), (.ptr o_value)] h = (.int 0)

theorem c_Modules__asynciomodule_c__asyncio_Future__cancel_message_set_impl_L1593_thm : c_Modules__asynciomodule_c__asyncio_Future__cancel_message_set_impl_L1593_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__cancel_message_set_impl_L1593_spec c_Modules__asynciomodule_c__asyncio_Future__cancel_message_set_impl_L1593_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1653-1658` (`_asyncio_Future__make_cancelled_error_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__make_cancelled_error_impl_L1653_fn : CFunc :=
  { name := "_asyncio_Future__make_cancelled_error_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1653
    lineEnd := 1658
    params := ["self"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "self")]) (.ret (.call "create_cancelled_error" [(.var "state"), (.var "self")]))) }

def c_Modules__asynciomodule_c__asyncio_Future__make_cancelled_error_impl_L1653_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__make_cancelled_error_impl_L1653_fn [a_self] h = (defaultCEnv "create_cancelled_error" [(defaultCEnv "get_asyncio_state_by_def" [a_self] h).1, a_self] (defaultCEnv "get_asyncio_state_by_def" [a_self] h).2).1

theorem c_Modules__asynciomodule_c__asyncio_Future__make_cancelled_error_impl_L1653_thm : c_Modules__asynciomodule_c__asyncio_Future__make_cancelled_error_impl_L1653_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__make_cancelled_error_impl_L1653_spec c_Modules__asynciomodule_c__asyncio_Future__make_cancelled_error_impl_L1653_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1899-1905` (`FutureIter_send`). -/
def c_Modules__asynciomodule_c_FutureIter_send_L1899_fn : CFunc :=
  { name := "FutureIter_send"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1899
    lineEnd := 1905
    params := ["self", "unused"]
    body := (.ret (.call "FutureIter_iternext" [(.var "self")])) }

def c_Modules__asynciomodule_c_FutureIter_send_L1899_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_unused : CVal),
    callCFuncRet c_Modules__asynciomodule_c_FutureIter_send_L1899_fn [a_self, a_unused] h = (defaultCEnv "FutureIter_iternext" [a_self] h).1

theorem c_Modules__asynciomodule_c_FutureIter_send_L1899_thm : c_Modules__asynciomodule_c_FutureIter_send_L1899_spec := by unfold c_Modules__asynciomodule_c_FutureIter_send_L1899_spec c_Modules__asynciomodule_c_FutureIter_send_L1899_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1985-1992` (`FutureIter_close`). -/
def c_Modules__asynciomodule_c_FutureIter_close_L1985_fn : CFunc :=
  { name := "FutureIter_close"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1985
    lineEnd := 1992
    params := ["self", "arg"]
    body := (.seq (.assignLocal "it" (.var "self")) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "self")])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "it") "future"))])) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__asynciomodule_c_FutureIter_close_L1985_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_arg : CVal),
    callCFuncRet c_Modules__asynciomodule_c_FutureIter_close_L1985_fn [(.ptr o_self), a_arg] h = (.opaque "Py_None" [])

theorem c_Modules__asynciomodule_c_FutureIter_close_L1985_thm : c_Modules__asynciomodule_c_FutureIter_close_L1985_spec := by unfold c_Modules__asynciomodule_c_FutureIter_close_L1985_spec c_Modules__asynciomodule_c_FutureIter_close_L1985_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2098-2116` (`TaskStepMethWrapper_call`). -/
def c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_fn : CFunc :=
  { name := "TaskStepMethWrapper_call"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2098
    lineEnd := 2116
    params := ["op", "args", "kwds"]
    body := (.seq (.assignLocal "o" (.var "op")) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwds") (.int 0)) (.binop .ne (.call "__cwp_PyDict_GET_SIZE" [(.var "kwds")]) (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "function takes no keyword arguments")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "args") (.int 0)) (.binop .ne (.call "__cwp_PyTuple_GET_SIZE" [(.var "args")]) (.int 0))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "function takes no positional arguments")])) (.ret (.int 0))) .nop) (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "o")]) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.field (.var "o") "sw_task")])) (.seq (.callAssign "res" "task_step" [(.var "state"), (.field (.var "o") "sw_task"), (.field (.var "o") "sw_arg")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "res"))))))))) }

def c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_args : Nat) (o_kwds : Nat),
    (((evalBinOp .and (evalBinOp .ne (.ptr o_kwds) (.int 0)) (evalBinOp .ne (h.fields o_kwds "__size__") (.int 0)))).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_fn [(.ptr o_op), (.ptr o_args), (.ptr o_kwds)] h).exc.isSome = true ∧ callCFuncRet c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_fn [(.ptr o_op), (.ptr o_args), (.ptr o_kwds)] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne (.ptr o_kwds) (.int 0)) (evalBinOp .ne (h.fields o_kwds "__size__") (.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne (.ptr o_args) (.int 0)) (evalBinOp .ne (h.fields o_args "__size__") (.int 0)))).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_fn [(.ptr o_op), (.ptr o_args), (.ptr o_kwds)] h).exc.isSome = true ∧ callCFuncRet c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_fn [(.ptr o_op), (.ptr o_args), (.ptr o_kwds)] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne (.ptr o_kwds) (.int 0)) (evalBinOp .ne (h.fields o_kwds "__size__") (.int 0)))).truthy = false → ((evalBinOp .and (evalBinOp .ne (.ptr o_args) (.int 0)) (evalBinOp .ne (h.fields o_args "__size__") (.int 0)))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_fn [(.ptr o_op), (.ptr o_args), (.ptr o_kwds)] h = (defaultCEnv "task_step" [(defaultCEnv "get_asyncio_state_by_def" [(.ptr o_op)] h).1, ((defaultCEnv "get_asyncio_state_by_def" [(.ptr o_op)] h).2.fields o_op "sw_task"), ((defaultCEnv "get_asyncio_state_by_def" [(.ptr o_op)] h).2.fields o_op "sw_arg")] (defaultCEnv "get_asyncio_state_by_def" [(.ptr o_op)] h).2).1))

theorem c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_thm : c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_spec := by unfold c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_spec c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2130-2137` (`TaskStepMethWrapper_get___self__`). -/
def c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_fn : CFunc :=
  { name := "TaskStepMethWrapper_get___self__"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2130
    lineEnd := 2137
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "o" (.var "op")) (.seq (.ifElse (.field (.var "o") "sw_task") (.ret (.call "__cwp_Py_NewRef" [(.field (.var "o") "sw_task")])) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    (((h.fields o_op "sw_task")).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_op "sw_task")] h).1)) ∧
    (((h.fields o_op "sw_task")).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_fn [(.ptr o_op), a__unused_closure] h = (.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_thm : c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_spec := by unfold c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_spec c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2214-2233` (`unregister_task`). -/
def c_Modules__asynciomodule_c_unregister_task_L2214_fn : CFunc :=
  { name := "unregister_task"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2214
    lineEnd := 2233
    params := ["task"]
    body := (.exprStmt (.call "unregister_task_safe" [(.var "task")])) }

def c_Modules__asynciomodule_c_unregister_task_L2214_spec : Prop :=
  ∀ (h : CHeap) (a_task : CVal),
    (callCFuncHeap c_Modules__asynciomodule_c_unregister_task_L2214_fn [a_task] h).fields = ((defaultCEnv "unregister_task_safe" [a_task] h).2).fields ∧
    (callCFuncHeap c_Modules__asynciomodule_c_unregister_task_L2214_fn [a_task] h).exc = ((defaultCEnv "unregister_task_safe" [a_task] h).2).exc

theorem c_Modules__asynciomodule_c_unregister_task_L2214_thm : c_Modules__asynciomodule_c_unregister_task_L2214_spec := by unfold c_Modules__asynciomodule_c_unregister_task_L2214_spec c_Modules__asynciomodule_c_unregister_task_L2214_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2453-2462` (`_asyncio_Task__log_destroy_pending_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_fn : CFunc :=
  { name := "_asyncio_Task__log_destroy_pending_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2453
    lineEnd := 2462
    params := ["self"]
    body := (.ifElse (.field (.var "self") "task_log_destroy_pending") (.ret (.call "__cwp_Py_True" [])) (.ret (.call "__cwp_Py_False" []))) }

def c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "task_log_destroy_pending")).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_fn [(.ptr o_self)] h = (.bool true))) ∧
    (((h.fields o_self "task_log_destroy_pending")).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_fn [(.ptr o_self)] h = (.bool false)))

theorem c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_thm : c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_spec c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2471-2480` (`_asyncio_Task__log_destroy_pending_set_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_fn : CFunc :=
  { name := "_asyncio_Task__log_destroy_pending_set_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2471
    lineEnd := 2480
    params := ["self", "value"]
    body := (.seq (.callAssign "is_true" "PyObject_IsTrue" [(.var "value")]) (.seq (.ifElse (.binop .lt (.var "is_true") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "task_log_destroy_pending" (.var "is_true")) (.ret (.int 0))))) }

def c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_value] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_fn [(.ptr o_self), a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_value] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_fn [(.ptr o_self), a_value] h = (.int 0)))

theorem c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_thm : c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_spec c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2490-2499` (`_asyncio_Task__must_cancel_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_fn : CFunc :=
  { name := "_asyncio_Task__must_cancel_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2490
    lineEnd := 2499
    params := ["self"]
    body := (.ifElse (.field (.var "self") "task_must_cancel") (.ret (.call "__cwp_Py_True" [])) (.ret (.call "__cwp_Py_False" []))) }

def c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "task_must_cancel")).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_fn [(.ptr o_self)] h = (.bool true))) ∧
    (((h.fields o_self "task_must_cancel")).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_fn [(.ptr o_self)] h = (.bool false)))

theorem c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_thm : c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_spec c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2508-2516` (`_asyncio_Task__coro_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_fn : CFunc :=
  { name := "_asyncio_Task__coro_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2508
    lineEnd := 2516
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "task_coro") (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "task_coro")])) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "task_coro")).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "task_coro")] h).1)) ∧
    (((h.fields o_self "task_coro")).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_fn [(.ptr o_self)] h = (.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_thm : c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_spec c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2526-2534` (`_asyncio_Task__fut_waiter_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_fn : CFunc :=
  { name := "_asyncio_Task__fut_waiter_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2526
    lineEnd := 2534
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "task_fut_waiter") (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "task_fut_waiter")])) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "task_fut_waiter")).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "task_fut_waiter")] h).1)) ∧
    (((h.fields o_self "task_fut_waiter")).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_fn [(.ptr o_self)] h = (.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_thm : c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_spec c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2537-2541` (`TaskObj_repr`). -/
def c_Modules__asynciomodule_c_TaskObj_repr_L2537_fn : CFunc :=
  { name := "TaskObj_repr"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2537
    lineEnd := 2541
    params := ["task"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_def" [(.var "task")]) (.ret (.call "PyObject_CallOneArg" [(.field (.var "state") "asyncio_task_repr_func"), (.var "task")]))) }

def c_Modules__asynciomodule_c_TaskObj_repr_L2537_spec : Prop :=
  ∀ (h : CHeap) (a_task : CVal),
    callCFuncRet c_Modules__asynciomodule_c_TaskObj_repr_L2537_fn [a_task] h = (defaultCEnv "PyObject_CallOneArg" [(match (defaultCEnv "get_asyncio_state_by_def" [a_task] h).1 with | CVal.ptr o => (defaultCEnv "get_asyncio_state_by_def" [a_task] h).2.fields o "asyncio_task_repr_func" | v => CVal.opaque "field:asyncio_task_repr_func" [v]), a_task] (defaultCEnv "get_asyncio_state_by_def" [a_task] h).2).1

theorem c_Modules__asynciomodule_c_TaskObj_repr_L2537_thm : c_Modules__asynciomodule_c_TaskObj_repr_L2537_spec := by unfold c_Modules__asynciomodule_c_TaskObj_repr_L2537_spec c_Modules__asynciomodule_c_TaskObj_repr_L2537_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2555-2560` (`_asyncio_Task__make_cancelled_error_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task__make_cancelled_error_impl_L2555_fn : CFunc :=
  { name := "_asyncio_Task__make_cancelled_error_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2555
    lineEnd := 2560
    params := ["self"]
    body := (.seq (.assignLocal "fut" (.var "self")) (.ret (.call "_asyncio_Future__make_cancelled_error_impl" [(.var "fut")]))) }

def c_Modules__asynciomodule_c__asyncio_Task__make_cancelled_error_impl_L2555_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Modules__asynciomodule_c__asyncio_Task__make_cancelled_error_impl_L2555_fn [a_self] h = (defaultCEnv "_asyncio_Future__make_cancelled_error_impl" [a_self] h).1

theorem c_Modules__asynciomodule_c__asyncio_Task__make_cancelled_error_impl_L2555_thm : c_Modules__asynciomodule_c__asyncio_Task__make_cancelled_error_impl_L2555_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task__make_cancelled_error_impl_L2555_spec c_Modules__asynciomodule_c__asyncio_Task__make_cancelled_error_impl_L2555_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2648-2653` (`_asyncio_Task_cancelling_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task_cancelling_impl_L2648_fn : CFunc :=
  { name := "_asyncio_Task_cancelling_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2648
    lineEnd := 2653
    params := ["self"]
    body := (.ret (.call "PyLong_FromLong" [(.field (.var "self") "task_num_cancels_requested")])) }

def c_Modules__asynciomodule_c__asyncio_Task_cancelling_impl_L2648_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_cancelling_impl_L2648_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_self "task_num_cancels_requested")] h).1

theorem c_Modules__asynciomodule_c__asyncio_Task_cancelling_impl_L2648_thm : c_Modules__asynciomodule_c__asyncio_Task_cancelling_impl_L2648_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task_cancelling_impl_L2648_spec c_Modules__asynciomodule_c__asyncio_Task_cancelling_impl_L2648_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2711-2719` (`_asyncio_Task_get_stack_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task_get_stack_impl_L2711_fn : CFunc :=
  { name := "_asyncio_Task_get_stack_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2711
    lineEnd := 2719
    params := ["self", "cls", "limit"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_cls" [(.var "cls")]) (.seq (.assignLocal "stack" (.opaque "init_list" [(.var "self"), (.var "limit")])) (.ret (.call "PyObject_Vectorcall" [(.field (.var "state") "asyncio_task_get_stack_func"), (.var "stack"), (.int 2), (.int 0)])))) }

def c_Modules__asynciomodule_c__asyncio_Task_get_stack_impl_L2711_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_limit : CVal),
    callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_get_stack_impl_L2711_fn [a_self, a_cls, a_limit] h = (defaultCEnv "PyObject_Vectorcall" [(match (defaultCEnv "get_asyncio_state_by_cls" [a_cls] h).1 with | CVal.ptr o => (defaultCEnv "get_asyncio_state_by_cls" [a_cls] h).2.fields o "asyncio_task_get_stack_func" | v => CVal.opaque "field:asyncio_task_get_stack_func" [v]), (.opaque "init_list" [a_self, a_limit]), (.int 2), (.int 0)] (defaultCEnv "get_asyncio_state_by_cls" [a_cls] h).2).1

theorem c_Modules__asynciomodule_c__asyncio_Task_get_stack_impl_L2711_thm : c_Modules__asynciomodule_c__asyncio_Task_get_stack_impl_L2711_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task_get_stack_impl_L2711_spec c_Modules__asynciomodule_c__asyncio_Task_get_stack_impl_L2711_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2740-2748` (`_asyncio_Task_print_stack_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task_print_stack_impl_L2740_fn : CFunc :=
  { name := "_asyncio_Task_print_stack_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2740
    lineEnd := 2748
    params := ["self", "cls", "limit", "file"]
    body := (.seq (.callAssign "state" "get_asyncio_state_by_cls" [(.var "cls")]) (.seq (.assignLocal "stack" (.opaque "init_list" [(.var "self"), (.var "limit"), (.var "file")])) (.ret (.call "PyObject_Vectorcall" [(.field (.var "state") "asyncio_task_print_stack_func"), (.var "stack"), (.int 3), (.int 0)])))) }

def c_Modules__asynciomodule_c__asyncio_Task_print_stack_impl_L2740_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_limit : CVal) (a_file : CVal),
    callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_print_stack_impl_L2740_fn [a_self, a_cls, a_limit, a_file] h = (defaultCEnv "PyObject_Vectorcall" [(match (defaultCEnv "get_asyncio_state_by_cls" [a_cls] h).1 with | CVal.ptr o => (defaultCEnv "get_asyncio_state_by_cls" [a_cls] h).2.fields o "asyncio_task_print_stack_func" | v => CVal.opaque "field:asyncio_task_print_stack_func" [v]), (.opaque "init_list" [a_self, a_limit, a_file]), (.int 3), (.int 0)] (defaultCEnv "get_asyncio_state_by_cls" [a_cls] h).2).1

theorem c_Modules__asynciomodule_c__asyncio_Task_print_stack_impl_L2740_thm : c_Modules__asynciomodule_c__asyncio_Task_print_stack_impl_L2740_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task_print_stack_impl_L2740_spec c_Modules__asynciomodule_c__asyncio_Task_print_stack_impl_L2740_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2758-2764` (`_asyncio_Task_set_result_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_fn : CFunc :=
  { name := "_asyncio_Task_set_result_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2758
    lineEnd := 2764
    params := ["self", "result"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Task does not support set_result operation")])) (.ret (.int 0))) }

def c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_result : CVal),
    (callCFuncHeap c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_fn [a_self, a_result] h).exc.isSome = true ∧
    callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_fn [a_self, a_result] h = (.int 0)

theorem c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_thm : c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_spec c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2774-2780` (`_asyncio_Task_set_exception_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_fn : CFunc :=
  { name := "_asyncio_Task_set_exception_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2774
    lineEnd := 2780
    params := ["self", "exception"]
    body := (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Task does not support set_exception operation")])) (.ret (.int 0))) }

def c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_exception : CVal),
    (callCFuncHeap c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_fn [a_self, a_exception] h).exc.isSome = true ∧
    callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_fn [a_self, a_exception] h = (.int 0)

theorem c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_thm : c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_spec c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2788-2796` (`_asyncio_Task_get_coro_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_fn : CFunc :=
  { name := "_asyncio_Task_get_coro_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2788
    lineEnd := 2796
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "task_coro") (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "task_coro")])) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "task_coro")).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "task_coro")] h).1)) ∧
    (((h.fields o_self "task_coro")).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_fn [(.ptr o_self)] h = (.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_thm : c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_spec c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:246-251` (`set_task_coro`). -/
def c_Modules__asynciomodule_c_set_task_coro_L246_fn : CFunc :=
  { name := "set_task_coro"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 246
    lineEnd := 251
    params := ["task", "coro"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "coro") (.int 0))])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "coro")])) (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "task") "task_coro")), (.var "coro")])))) }

def c_Modules__asynciomodule_c_set_task_coro_L246_spec : Prop :=
  ∀ (h : CHeap) (o_task : Nat) (o_coro : Nat),
    (callCFuncHeap c_Modules__asynciomodule_c_set_task_coro_L246_fn [(.ptr o_task), (.ptr o_coro)] h).fields = ((defaultCEnv "__cwp_Py_XSETREF" [(evalUnOp .addr ((h.incRef o_coro).fields o_task "task_coro")), (.ptr o_coro)] (h.incRef o_coro)).2).fields ∧
    (callCFuncHeap c_Modules__asynciomodule_c_set_task_coro_L246_fn [(.ptr o_task), (.ptr o_coro)] h).exc = ((defaultCEnv "__cwp_Py_XSETREF" [(evalUnOp .addr ((h.incRef o_coro).fields o_task "task_coro")), (.ptr o_coro)] (h.incRef o_coro)).2).exc

theorem c_Modules__asynciomodule_c_set_task_coro_L246_thm : c_Modules__asynciomodule_c_set_task_coro_L246_spec := by unfold c_Modules__asynciomodule_c_set_task_coro_L246_spec c_Modules__asynciomodule_c_set_task_coro_L246_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:289-315` (`is_coroutine`). -/
def c_Modules__asynciomodule_c_is_coroutine_L289_fn : CFunc :=
  { name := "is_coroutine"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 289
    lineEnd := 315
    params := ["state", "coro"]
    body := (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "coro"), (.unop .addr (.var "PyCoro_Type"))]) (.ret (.int 1)) .nop) (.seq (.callAssign "has_it" "PySet_Contains" [(.field (.var "state") "iscoroutine_typecache"), (.call "__cwp_Py_TYPE" [(.var "coro")])]) (.seq (.ifElse (.binop .eq (.var "has_it") (.int 0)) (.ret (.call "_is_coroutine" [(.var "state"), (.var "coro")])) .nop) (.ret (.var "has_it"))))) }

def c_Modules__asynciomodule_c_is_coroutine_L289_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (o_coro : Nat),
    (((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).1).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_is_coroutine_L289_fn [(.ptr o_state), (.ptr o_coro)] h = (.int 1))) ∧
    (((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PySet_Contains" [((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2.fields o_state "iscoroutine_typecache"), ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2.fields o_coro "__type__")] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_is_coroutine_L289_fn [(.ptr o_state), (.ptr o_coro)] h = (defaultCEnv "_is_coroutine" [(.ptr o_state), (.ptr o_coro)] (defaultCEnv "PySet_Contains" [((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2.fields o_state "iscoroutine_typecache"), ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2.fields o_coro "__type__")] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2).2).1)) ∧
    (((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "PySet_Contains" [((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2.fields o_state "iscoroutine_typecache"), ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2.fields o_coro "__type__")] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_is_coroutine_L289_fn [(.ptr o_state), (.ptr o_coro)] h = (defaultCEnv "PySet_Contains" [((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2.fields o_state "iscoroutine_typecache"), ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2.fields o_coro "__type__")] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_coro), (evalUnOp .addr .null)] h).2).1))

theorem c_Modules__asynciomodule_c_is_coroutine_L289_thm : c_Modules__asynciomodule_c_is_coroutine_L289_spec := by unfold c_Modules__asynciomodule_c_is_coroutine_L289_spec c_Modules__asynciomodule_c_is_coroutine_L289_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:402-405` (`future_is_alive`). -/
def c_Modules__asynciomodule_c_future_is_alive_L402_fn : CFunc :=
  { name := "future_is_alive"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 402
    lineEnd := 405
    params := ["fut"]
    body := (.ret (.binop .ne (.field (.var "fut") "fut_loop") (.int 0))) }

def c_Modules__asynciomodule_c_future_is_alive_L402_spec : Prop :=
  ∀ (h : CHeap) (o_fut : Nat),
    callCFuncRet c_Modules__asynciomodule_c_future_is_alive_L402_fn [(.ptr o_fut)] h = (evalBinOp .ne (h.fields o_fut "fut_loop") (.int 0))

theorem c_Modules__asynciomodule_c_future_is_alive_L402_thm : c_Modules__asynciomodule_c_future_is_alive_L402_spec := by unfold c_Modules__asynciomodule_c_future_is_alive_L402_spec c_Modules__asynciomodule_c_future_is_alive_L402_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:409-417` (`future_ensure_alive`). -/
def c_Modules__asynciomodule_c_future_ensure_alive_L409_fn : CFunc :=
  { name := "future_ensure_alive"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 409
    lineEnd := 417
    params := ["fut"]
    body := (.seq (.ifElse (.unop .not (.call "future_is_alive" [(.var "fut")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Future object is not initialized.")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))) }

def c_Modules__asynciomodule_c_future_ensure_alive_L409_spec : Prop :=
  ∀ (h : CHeap) (a_fut : CVal),
    (((evalUnOp .not (defaultCEnv "future_is_alive" [a_fut] h).1)).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c_future_ensure_alive_L409_fn [a_fut] h).exc.isSome = true ∧ callCFuncRet c_Modules__asynciomodule_c_future_ensure_alive_L409_fn [a_fut] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "future_is_alive" [a_fut] h).1)).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_future_ensure_alive_L409_fn [a_fut] h = (.int 0)))

theorem c_Modules__asynciomodule_c_future_ensure_alive_L409_thm : c_Modules__asynciomodule_c_future_ensure_alive_L409_spec := by unfold c_Modules__asynciomodule_c_future_ensure_alive_L409_spec c_Modules__asynciomodule_c_future_ensure_alive_L409_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:742-752` (`future_set_cancelled_error`). -/
def c_Modules__asynciomodule_c_future_set_cancelled_error_L742_fn : CFunc :=
  { name := "future_set_cancelled_error"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 742
    lineEnd := 752
    params := ["state", "fut"]
    body := (.seq (.callAssign "exc" "create_cancelled_error" [(.var "state"), (.var "fut")]) (.seq (.ifElse (.binop .eq (.var "exc") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "PyErr_SetObject" [(.field (.var "state") "asyncio_CancelledError"), (.var "exc")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc")]))))) }

def c_Modules__asynciomodule_c_future_set_cancelled_error_L742_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_fut : CVal),
    (((evalBinOp .eq (defaultCEnv "create_cancelled_error" [(.ptr o_state), a_fut] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_future_set_cancelled_error_L742_fn [(.ptr o_state), a_fut] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "create_cancelled_error" [(.ptr o_state), a_fut] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Modules__asynciomodule_c_future_set_cancelled_error_L742_fn [(.ptr o_state), a_fut] h).exc.isSome = true))

theorem c_Modules__asynciomodule_c_future_set_cancelled_error_L742_thm : c_Modules__asynciomodule_c_future_set_cancelled_error_L742_spec := by unfold c_Modules__asynciomodule_c_future_set_cancelled_error_L742_spec c_Modules__asynciomodule_c_future_set_cancelled_error_L742_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1279-1288` (`_asyncio_Future_cancelled_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_fn : CFunc :=
  { name := "_asyncio_Future_cancelled_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1279
    lineEnd := 1288
    params := ["self"]
    body := (.ifElse (.binop .and (.call "future_is_alive" [(.var "self")]) (.binop .eq (.field (.var "self") "fut_state") (.var "STATE_CANCELLED"))) (.ret (.call "__cwp_Py_True" [])) (.ret (.call "__cwp_Py_False" []))) }

def c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .and (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1 (evalBinOp .eq ((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_state") .null))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_fn [(.ptr o_self)] h = (.bool true))) ∧
    (((evalBinOp .and (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1 (evalBinOp .eq ((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_state") .null))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_fn [(.ptr o_self)] h = (.bool false)))

theorem c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_thm : c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_spec c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1301-1310` (`_asyncio_Future_done_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_fn : CFunc :=
  { name := "_asyncio_Future_done_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1301
    lineEnd := 1310
    params := ["self"]
    body := (.ifElse (.binop .or (.unop .not (.call "future_is_alive" [(.var "self")])) (.binop .eq (.field (.var "self") "fut_state") (.var "STATE_PENDING"))) (.ret (.call "__cwp_Py_False" [])) (.ret (.call "__cwp_Py_True" []))) }

def c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1) (evalBinOp .eq ((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_state") .null))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_fn [(.ptr o_self)] h = (.bool false))) ∧
    (((evalBinOp .or (evalUnOp .not (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1) (evalBinOp .eq ((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_state") .null))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_fn [(.ptr o_self)] h = (.bool true)))

theorem c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_thm : c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_spec c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1370-1379` (`_asyncio_Future__asyncio_future_blocking_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_fn : CFunc :=
  { name := "_asyncio_Future__asyncio_future_blocking_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1370
    lineEnd := 1379
    params := ["self"]
    body := (.ifElse (.binop .and (.call "future_is_alive" [(.var "self")]) (.field (.var "self") "fut_blocking")) (.ret (.call "__cwp_Py_True" [])) (.ret (.call "__cwp_Py_False" []))) }

def c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .and (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1 ((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_blocking"))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_fn [(.ptr o_self)] h = (.bool true))) ∧
    (((evalBinOp .and (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1 ((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_blocking"))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_fn [(.ptr o_self)] h = (.bool false)))

theorem c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_thm : c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_spec c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1432-1446` (`_asyncio_Future__log_traceback_set_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_fn : CFunc :=
  { name := "_asyncio_Future__log_traceback_set_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1432
    lineEnd := 1446
    params := ["self", "value"]
    body := (.seq (.callAssign "is_true" "PyObject_IsTrue" [(.var "value")]) (.seq (.ifElse (.binop .lt (.var "is_true") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "is_true") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "_log_traceback can only be set to False")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "self") "fut_log_tb" (.var "is_true")) (.ret (.int 0)))))) }

def c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_value : CVal),
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_value] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_fn [(.ptr o_self), a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_value] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyObject_IsTrue" [a_value] h).1).truthy = true → ((callCFuncHeap c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_fn [(.ptr o_self), a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_fn [(.ptr o_self), a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_value] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyObject_IsTrue" [a_value] h).1).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_fn [(.ptr o_self), a_value] h = (.int 0)))

theorem c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_thm : c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_spec c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:1454-1461` (`_asyncio_Future__loop_get_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_fn : CFunc :=
  { name := "_asyncio_Future__loop_get_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 1454
    lineEnd := 1461
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.call "future_is_alive" [(.var "self")])) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "fut_loop")]))) }

def c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1)).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_fn [(.ptr o_self)] h = (.opaque "Py_None" []))) ∧
    (((evalUnOp .not (defaultCEnv "future_is_alive" [(.ptr o_self)] h).1)).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [((defaultCEnv "future_is_alive" [(.ptr o_self)] h).2.fields o_self "fut_loop")] (defaultCEnv "future_is_alive" [(.ptr o_self)] h).2).1))

theorem c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_thm : c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_spec := by unfold c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_spec c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:64-70` (`_set_joined_ptr`). -/
def c_Modules__elementtree_c__set_joined_ptr_L64_fn : CFunc :=
  { name := "_set_joined_ptr"
    pyFile := "Modules/_elementtree.c"
    lineStart := 64
    lineEnd := 70
    params := ["p", "new_joined_ptr"]
    body := (.seq (.assignLocal "tmp" (.binop .band (.unop .deref (.var "p")) (.unop .bnot (.int 1)))) (.seq (.exprStmt (.var "new_joined_ptr")) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tmp")])))) }

def c_Modules__elementtree_c__set_joined_ptr_L64_spec : Prop :=
  ∀ (h : CHeap) (a_p : CVal) (a_new_joined_ptr : CVal),
    (callCFuncHeap c_Modules__elementtree_c__set_joined_ptr_L64_fn [a_p, a_new_joined_ptr] h).fields = ((defaultCEnv "__cwp_Py_DECREF" [(evalBinOp .band (evalUnOp .deref a_p) (evalUnOp .bnot (.int 1)))] h).2).fields ∧
    (callCFuncHeap c_Modules__elementtree_c__set_joined_ptr_L64_fn [a_p, a_new_joined_ptr] h).exc = ((defaultCEnv "__cwp_Py_DECREF" [(evalBinOp .band (evalUnOp .deref a_p) (evalUnOp .bnot (.int 1)))] h).2).exc

theorem c_Modules__elementtree_c__set_joined_ptr_L64_thm : c_Modules__elementtree_c__set_joined_ptr_L64_spec := by unfold c_Modules__elementtree_c__set_joined_ptr_L64_spec c_Modules__elementtree_c__set_joined_ptr_L64_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:114-119` (`get_elementtree_state`). -/
def c_Modules__elementtree_c_get_elementtree_state_L114_fn : CFunc :=
  { name := "get_elementtree_state"
    pyFile := "Modules/_elementtree.c"
    lineStart := 114
    lineEnd := 119
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.var "state")))) }

def c_Modules__elementtree_c_get_elementtree_state_L114_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__elementtree_c_get_elementtree_state_L114_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules__elementtree_c_get_elementtree_state_L114_thm : c_Modules__elementtree_c_get_elementtree_state_L114_spec := by unfold c_Modules__elementtree_c_get_elementtree_state_L114_spec c_Modules__elementtree_c_get_elementtree_state_L114_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:122-127` (`get_elementtree_state_by_cls`). -/
def c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_fn : CFunc :=
  { name := "get_elementtree_state_by_cls"
    pyFile := "Modules/_elementtree.c"
    lineStart := 122
    lineEnd := 127
    params := ["cls"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.var "state")))) }

def c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal),
    callCFuncRet c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_fn [a_cls] h = (defaultCEnv "PyType_GetModuleState" [a_cls] h).1

theorem c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_thm : c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_spec := by unfold c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_spec c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:130-135` (`get_elementtree_state_by_type`). -/
def c_Modules__elementtree_c_get_elementtree_state_by_type_L130_fn : CFunc :=
  { name := "get_elementtree_state_by_type"
    pyFile := "Modules/_elementtree.c"
    lineStart := 130
    lineEnd := 135
    params := ["tp"]
    body := (.seq (.callAssign "mod" "PyType_GetModuleByDef" [(.var "tp"), (.unop .addr (.var "elementtreemodule"))]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.int 0))])) (.ret (.call "get_elementtree_state" [(.var "mod")])))) }

def c_Modules__elementtree_c_get_elementtree_state_by_type_L130_spec : Prop :=
  ∀ (h : CHeap) (a_tp : CVal),
    callCFuncRet c_Modules__elementtree_c_get_elementtree_state_by_type_L130_fn [a_tp] h = (defaultCEnv "get_elementtree_state" [(defaultCEnv "PyType_GetModuleByDef" [a_tp, (evalUnOp .addr .null)] h).1] (defaultCEnv "PyType_GetModuleByDef" [a_tp, (evalUnOp .addr .null)] h).2).1

theorem c_Modules__elementtree_c_get_elementtree_state_by_type_L130_thm : c_Modules__elementtree_c_get_elementtree_state_by_type_L130_spec := by unfold c_Modules__elementtree_c_get_elementtree_state_by_type_L130_spec c_Modules__elementtree_c_get_elementtree_state_by_type_L130_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-cancel-message-get-impl-L1577"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__cancel_message_get_impl"]
    statement := "_asyncio_Future__cancel_message_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1577-1584"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__cancel_message_get_impl_L1577_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-cancel-message-set-impl-L1593"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__cancel_message_set_impl"]
    statement := "_asyncio_Future__cancel_message_set_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:1593-1599"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__cancel_message_set_impl_L1593_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__cancel_message_set_impl_L1593_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-make-cancelled-error-impl-L1653"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__make_cancelled_error_impl"]
    statement := "_asyncio_Future__make_cancelled_error_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:1653-1658"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__make_cancelled_error_impl_L1653_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__make_cancelled_error_impl_L1653_thm },
  { id := "c-wp-Modules-asynciomodule-c-FutureIter-send-L1899"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["FutureIter_send"]
    statement := "FutureIter_send satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:1899-1905"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_FutureIter_send_L1899_spec
    thm := some ``c_Modules__asynciomodule_c_FutureIter_send_L1899_thm },
  { id := "c-wp-Modules-asynciomodule-c-FutureIter-close-L1985"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["FutureIter_close"]
    statement := "FutureIter_close satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:1985-1992"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_FutureIter_close_L1985_spec
    thm := some ``c_Modules__asynciomodule_c_FutureIter_close_L1985_thm },
  { id := "c-wp-Modules-asynciomodule-c-TaskStepMethWrapper-call-L2098"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["TaskStepMethWrapper_call"]
    statement := "TaskStepMethWrapper_call satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:2098-2116"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_spec
    thm := some ``c_Modules__asynciomodule_c_TaskStepMethWrapper_call_L2098_thm },
  { id := "c-wp-Modules-asynciomodule-c-TaskStepMethWrapper-get-self-L2130"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["TaskStepMethWrapper_get___self__"]
    statement := "TaskStepMethWrapper_get___self__ satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2130-2137"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_spec
    thm := some ``c_Modules__asynciomodule_c_TaskStepMethWrapper_get___self___L2130_thm },
  { id := "c-wp-Modules-asynciomodule-c-unregister-task-L2214"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["unregister_task"]
    statement := "unregister_task satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_asynciomodule.c:2214-2233"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_unregister_task_L2214_spec
    thm := some ``c_Modules__asynciomodule_c_unregister_task_L2214_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-log-destroy-pending-get-impl-L2453"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task__log_destroy_pending_get_impl"]
    statement := "_asyncio_Task__log_destroy_pending_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2453-2462"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_get_impl_L2453_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-log-destroy-pending-set-impl-L2471"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task__log_destroy_pending_set_impl"]
    statement := "_asyncio_Task__log_destroy_pending_set_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2471-2480"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task__log_destroy_pending_set_impl_L2471_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-must-cancel-get-impl-L2490"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task__must_cancel_get_impl"]
    statement := "_asyncio_Task__must_cancel_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2490-2499"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task__must_cancel_get_impl_L2490_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-coro-get-impl-L2508"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task__coro_get_impl"]
    statement := "_asyncio_Task__coro_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2508-2516"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task__coro_get_impl_L2508_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-fut-waiter-get-impl-L2526"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task__fut_waiter_get_impl"]
    statement := "_asyncio_Task__fut_waiter_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2526-2534"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task__fut_waiter_get_impl_L2526_thm },
  { id := "c-wp-Modules-asynciomodule-c-TaskObj-repr-L2537"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["TaskObj_repr"]
    statement := "TaskObj_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:2537-2541"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_TaskObj_repr_L2537_spec
    thm := some ``c_Modules__asynciomodule_c_TaskObj_repr_L2537_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-make-cancelled-error-impl-L2555"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task__make_cancelled_error_impl"]
    statement := "_asyncio_Task__make_cancelled_error_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:2555-2560"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task__make_cancelled_error_impl_L2555_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task__make_cancelled_error_impl_L2555_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-cancelling-impl-L2648"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task_cancelling_impl"]
    statement := "_asyncio_Task_cancelling_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:2648-2653"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task_cancelling_impl_L2648_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task_cancelling_impl_L2648_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-get-stack-impl-L2711"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task_get_stack_impl"]
    statement := "_asyncio_Task_get_stack_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:2711-2719"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task_get_stack_impl_L2711_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task_get_stack_impl_L2711_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-print-stack-impl-L2740"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task_print_stack_impl"]
    statement := "_asyncio_Task_print_stack_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:2740-2748"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task_print_stack_impl_L2740_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task_print_stack_impl_L2740_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-set-result-impl-L2758"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task_set_result_impl"]
    statement := "_asyncio_Task_set_result_impl satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_asynciomodule.c:2758-2764"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task_set_result_impl_L2758_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-set-exception-impl-L2774"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task_set_exception_impl"]
    statement := "_asyncio_Task_set_exception_impl satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_asynciomodule.c:2774-2780"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task_set_exception_impl_L2774_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-get-coro-impl-L2788"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task_get_coro_impl"]
    statement := "_asyncio_Task_get_coro_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2788-2796"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task_get_coro_impl_L2788_thm },
  { id := "c-wp-Modules-asynciomodule-c-set-task-coro-L246"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["set_task_coro"]
    statement := "set_task_coro satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_asynciomodule.c:246-251"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_set_task_coro_L246_spec
    thm := some ``c_Modules__asynciomodule_c_set_task_coro_L246_thm },
  { id := "c-wp-Modules-asynciomodule-c-is-coroutine-L289"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["is_coroutine"]
    statement := "is_coroutine satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:289-315"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_is_coroutine_L289_spec
    thm := some ``c_Modules__asynciomodule_c_is_coroutine_L289_thm },
  { id := "c-wp-Modules-asynciomodule-c-future-is-alive-L402"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["future_is_alive"]
    statement := "future_is_alive satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:402-405"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_future_is_alive_L402_spec
    thm := some ``c_Modules__asynciomodule_c_future_is_alive_L402_thm },
  { id := "c-wp-Modules-asynciomodule-c-future-ensure-alive-L409"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["future_ensure_alive"]
    statement := "future_ensure_alive satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:409-417"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_future_ensure_alive_L409_spec
    thm := some ``c_Modules__asynciomodule_c_future_ensure_alive_L409_thm },
  { id := "c-wp-Modules-asynciomodule-c-future-set-cancelled-error-L742"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["future_set_cancelled_error"]
    statement := "future_set_cancelled_error satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:742-752"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_future_set_cancelled_error_L742_spec
    thm := some ``c_Modules__asynciomodule_c_future_set_cancelled_error_L742_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-cancelled-impl-L1279"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future_cancelled_impl"]
    statement := "_asyncio_Future_cancelled_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1279-1288"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future_cancelled_impl_L1279_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-done-impl-L1301"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future_done_impl"]
    statement := "_asyncio_Future_done_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1301-1310"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future_done_impl_L1301_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-asyncio-future-blocking-get-impl-L1370"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__asyncio_future_blocking_get_impl"]
    statement := "_asyncio_Future__asyncio_future_blocking_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1370-1379"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__asyncio_future_blocking_get_impl_L1370_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-log-traceback-set-impl-L1432"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__log_traceback_set_impl"]
    statement := "_asyncio_Future__log_traceback_set_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:1432-1446"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__log_traceback_set_impl_L1432_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Future-loop-get-impl-L1454"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Future__loop_get_impl"]
    statement := "_asyncio_Future__loop_get_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:1454-1461"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Future__loop_get_impl_L1454_thm },
  { id := "c-wp-Modules-elementtree-c-set-joined-ptr-L64"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_set_joined_ptr"]
    statement := "_set_joined_ptr satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_elementtree.c:64-70"
    status := .proven
    prop := ``c_Modules__elementtree_c__set_joined_ptr_L64_spec
    thm := some ``c_Modules__elementtree_c__set_joined_ptr_L64_thm },
  { id := "c-wp-Modules-elementtree-c-get-elementtree-state-L114"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["get_elementtree_state"]
    statement := "get_elementtree_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:114-119"
    status := .proven
    prop := ``c_Modules__elementtree_c_get_elementtree_state_L114_spec
    thm := some ``c_Modules__elementtree_c_get_elementtree_state_L114_thm },
  { id := "c-wp-Modules-elementtree-c-get-elementtree-state-by-cls-L122"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["get_elementtree_state_by_cls"]
    statement := "get_elementtree_state_by_cls satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:122-127"
    status := .proven
    prop := ``c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_spec
    thm := some ``c_Modules__elementtree_c_get_elementtree_state_by_cls_L122_thm },
  { id := "c-wp-Modules-elementtree-c-get-elementtree-state-by-type-L130"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["get_elementtree_state_by_type"]
    statement := "get_elementtree_state_by_type satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:130-135"
    status := .proven
    prop := ``c_Modules__elementtree_c_get_elementtree_state_by_type_L130_spec
    thm := some ``c_Modules__elementtree_c_get_elementtree_state_by_type_L130_thm }
]

end PyLean.CWP.CWave12d
