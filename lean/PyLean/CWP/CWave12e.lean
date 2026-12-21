import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave12e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_elementtree.c:188-191` (`elementtree_free`). -/
def c_Modules__elementtree_c_elementtree_free_L188_fn : CFunc :=
  { name := "elementtree_free"
    pyFile := "Modules/_elementtree.c"
    lineStart := 188
    lineEnd := 191
    params := ["m"]
    body := (.exprStmt (.call "elementtree_clear" [(.var "m")])) }

def c_Modules__elementtree_c_elementtree_free_L188_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (callCFuncHeap c_Modules__elementtree_c_elementtree_free_L188_fn [a_m] h).fields = ((defaultCEnv "elementtree_clear" [a_m] h).2).fields ∧
    (callCFuncHeap c_Modules__elementtree_c_elementtree_free_L188_fn [a_m] h).exc = ((defaultCEnv "elementtree_clear" [a_m] h).2).exc

theorem c_Modules__elementtree_c_elementtree_free_L188_thm : c_Modules__elementtree_c_elementtree_free_L188_spec := by unfold c_Modules__elementtree_c_elementtree_free_L188_spec c_Modules__elementtree_c_elementtree_free_L188_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:196-208` (`list_join`). -/
def c_Modules__elementtree_c_list_join_L196_fn : CFunc :=
  { name := "list_join"
    pyFile := "Modules/_elementtree.c"
    lineStart := 196
    lineEnd := 208
    params := ["list"]
    body := (.seq (.callAssign "joiner" "Py_GetConstant" [(.int 7)]) (.seq (.ifElse (.unop .not (.var "joiner")) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyUnicode_Join" [(.var "joiner"), (.var "list")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "joiner")])) (.ret (.var "result")))))) }

def c_Modules__elementtree_c_list_join_L196_spec : Prop :=
  ∀ (h : CHeap) (a_list : CVal),
    (((evalUnOp .not (defaultCEnv "Py_GetConstant" [(.int 7)] h).1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_list_join_L196_fn [a_list] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "Py_GetConstant" [(.int 7)] h).1)).truthy = false → (callCFuncRet c_Modules__elementtree_c_list_join_L196_fn [a_list] h = (defaultCEnv "PyUnicode_Join" [(defaultCEnv "Py_GetConstant" [(.int 7)] h).1, a_list] (defaultCEnv "Py_GetConstant" [(.int 7)] h).2).1))

theorem c_Modules__elementtree_c_list_join_L196_thm : c_Modules__elementtree_c_list_join_L196_spec := by unfold c_Modules__elementtree_c_list_join_L196_spec c_Modules__elementtree_c_list_join_L196_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:213-216` (`is_empty_dict`). -/
def c_Modules__elementtree_c_is_empty_dict_L213_fn : CFunc :=
  { name := "is_empty_dict"
    pyFile := "Modules/_elementtree.c"
    lineStart := 213
    lineEnd := 216
    params := ["obj"]
    body := (.ret (.binop .and (.call "__cwp_Py_IS_TYPE" [(.var "obj"), (.unop .addr (.var "PyDict_Type"))]) (.binop .eq (.call "__cwp_PyDict_GET_SIZE" [(.var "obj")]) (.int 0)))) }

def c_Modules__elementtree_c_is_empty_dict_L213_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat),
    callCFuncRet c_Modules__elementtree_c_is_empty_dict_L213_fn [(.ptr o_obj)] h = (evalBinOp .and (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_obj), (evalUnOp .addr .null)] h).1 (evalBinOp .eq ((defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_obj), (evalUnOp .addr .null)] h).2.fields o_obj "__size__") (.int 0)))

theorem c_Modules__elementtree_c_is_empty_dict_L213_thm : c_Modules__elementtree_c_is_empty_dict_L213_spec := by unfold c_Modules__elementtree_c_is_empty_dict_L213_spec c_Modules__elementtree_c_is_empty_dict_L213_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:310-323` (`clear_extra`). -/
def c_Modules__elementtree_c_clear_extra_L310_fn : CFunc :=
  { name := "clear_extra"
    pyFile := "Modules/_elementtree.c"
    lineStart := 310
    lineEnd := 323
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "extra")) (.ret .void) .nop) (.seq (.assignLocal "myextra" (.field (.var "self") "extra")) (.seq (.assignField (.var "self") "extra" (.int 0)) (.exprStmt (.call "dealloc_extra" [(.var "myextra")]))))) }

def c_Modules__elementtree_c_clear_extra_L310_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalUnOp .not (h.fields o_self "extra"))).truthy = true → (callCFuncRet c_Modules__elementtree_c_clear_extra_L310_fn [(.ptr o_self)] h = .void)) ∧
    (((evalUnOp .not (h.fields o_self "extra"))).truthy = false → ((callCFuncHeap c_Modules__elementtree_c_clear_extra_L310_fn [(.ptr o_self)] h).fields = ((defaultCEnv "dealloc_extra" [(h.fields o_self "extra")] (h.setField o_self "extra" (.int 0))).2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_clear_extra_L310_fn [(.ptr o_self)] h).exc = ((defaultCEnv "dealloc_extra" [(h.fields o_self "extra")] (h.setField o_self "extra" (.int 0))).2).exc))

theorem c_Modules__elementtree_c_clear_extra_L310_thm : c_Modules__elementtree_c_clear_extra_L310_spec := by unfold c_Modules__elementtree_c_clear_extra_L310_spec c_Modules__elementtree_c_clear_extra_L310_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:530-535` (`raise_type_error`). -/
def c_Modules__elementtree_c_raise_type_error_L530_fn : CFunc :=
  { name := "raise_type_error"
    pyFile := "Modules/_elementtree.c"
    lineStart := 530
    lineEnd := 535
    params := ["element"]
    body := (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected an Element, not \\\"%.200s\\\""), (.field (.call "__cwp_Py_TYPE" [(.var "element")]) "tp_name")])) }

def c_Modules__elementtree_c_raise_type_error_L530_spec : Prop :=
  ∀ (h : CHeap) (o_element : Nat),
    (callCFuncHeap c_Modules__elementtree_c_raise_type_error_L530_fn [(.ptr o_element)] h).exc.isSome = true

theorem c_Modules__elementtree_c_raise_type_error_L530_thm : c_Modules__elementtree_c_raise_type_error_L530_spec := by unfold c_Modules__elementtree_c_raise_type_error_L530_spec c_Modules__elementtree_c_raise_type_error_L530_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:1175-1189` (`_elementtree_Element___setstate___impl`). -/
def c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_fn : CFunc :=
  { name := "_elementtree_Element___setstate___impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1175
    lineEnd := 1189
    params := ["self", "cls", "state"]
    body := (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "state"), (.unop .addr (.var "PyDict_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "Don't know how to unpickle \\\"%.200R\\\" as an Element"), (.var "state")])) (.ret (.int 0))) (.seq (.callAssign "st" "get_elementtree_state_by_cls" [(.var "cls")]) (.ret (.call "element_setstate_from_Python" [(.var "st"), (.var "self"), (.var "state")])))) }

def c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (o_state : Nat),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_state), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_fn [a_self, a_cls, (.ptr o_state)] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_fn [a_self, a_cls, (.ptr o_state)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_state), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_fn [a_self, a_cls, (.ptr o_state)] h = (defaultCEnv "element_setstate_from_Python" [(defaultCEnv "get_elementtree_state_by_cls" [a_cls] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_state), (evalUnOp .addr .null)] h).2).1, a_self, (.ptr o_state)] (defaultCEnv "get_elementtree_state_by_cls" [a_cls] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_state), (evalUnOp .addr .null)] h).2).2).1))

theorem c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_thm : c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_spec := by unfold c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_spec c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:1433-1442` (`_elementtree_Element_iterfind_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_fn : CFunc :=
  { name := "_elementtree_Element_iterfind_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1433
    lineEnd := 1442
    params := ["self", "cls", "path", "namespaces"]
    body := (.seq (.assignLocal "tag" (.var "path")) (.seq (.callAssign "st" "get_elementtree_state_by_cls" [(.var "cls")]) (.ret (.call "PyObject_CallMethodObjArgs" [(.field (.var "st") "elementpath_obj"), (.field (.var "st") "str_iterfind"), (.var "self"), (.var "tag"), (.var "namespaces"), (.int 0)])))) }

def c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_path : CVal) (a_namespaces : CVal),
    callCFuncRet c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_fn [a_self, a_cls, a_path, a_namespaces] h = (defaultCEnv "PyObject_CallMethodObjArgs" [(match (defaultCEnv "get_elementtree_state_by_cls" [a_cls] h).1 with | CVal.ptr o => (defaultCEnv "get_elementtree_state_by_cls" [a_cls] h).2.fields o "elementpath_obj" | v => CVal.opaque "field:elementpath_obj" [v]), (match (defaultCEnv "get_elementtree_state_by_cls" [a_cls] h).1 with | CVal.ptr o => (defaultCEnv "get_elementtree_state_by_cls" [a_cls] h).2.fields o "str_iterfind" | v => CVal.opaque "field:str_iterfind" [v]), a_self, a_path, a_namespaces, (.int 0)] (defaultCEnv "get_elementtree_state_by_cls" [a_cls] h).2).1

theorem c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_thm : c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_spec := by unfold c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_spec c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2803-2811` (`_asyncio_Task_get_context_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_fn : CFunc :=
  { name := "_asyncio_Task_get_context_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2803
    lineEnd := 2811
    params := ["self"]
    body := (.seq (.ifElse (.field (.var "self") "task_context") (.ret (.call "__cwp_Py_NewRef" [(.field (.var "self") "task_context")])) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "task_context")).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_fn [(.ptr o_self)] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_self "task_context")] h).1)) ∧
    (((h.fields o_self "task_context")).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_fn [(.ptr o_self)] h = (.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_thm : c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_spec c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:2845-2859` (`_asyncio_Task_set_name_impl`). -/
def c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_fn : CFunc :=
  { name := "_asyncio_Task_set_name_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 2845
    lineEnd := 2859
    params := ["self", "value"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "value"), (.unop .addr (.var "PyUnicode_Type"))])) (.seq (.callAssign "value" "PyObject_Str" [(.var "value")]) (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.int 0)) .nop)) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "value")]))) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "self") "task_name")), (.var "value")])) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_value : Nat),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_value), (evalUnOp .addr .null)] h).1)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyObject_Str" [(.ptr o_value)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_value), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_fn [(.ptr o_self), (.ptr o_value)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_value), (evalUnOp .addr .null)] h).1)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyObject_Str" [(.ptr o_value)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_value), (evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_fn [(.ptr o_self), (.ptr o_value)] h = (.opaque "Py_None" []))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_value), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_fn [(.ptr o_self), (.ptr o_value)] h = (.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_thm : c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_spec := by unfold c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_spec c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:3010-3020` (`task_call_step_soon`). -/
def c_Modules__asynciomodule_c_task_call_step_soon_L3010_fn : CFunc :=
  { name := "task_call_step_soon"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3010
    lineEnd := 3020
    params := ["state", "task", "arg"]
    body := (.seq (.callAssign "cb" "TaskStepMethWrapper_new" [(.var "task"), (.var "arg")]) (.seq (.ifElse (.binop .eq (.var "cb") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "call_soon" [(.var "state"), (.field (.var "task") "task_loop"), (.var "cb"), (.int 0), (.field (.var "task") "task_context")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cb")])) (.ret (.var "ret")))))) }

def c_Modules__asynciomodule_c_task_call_step_soon_L3010_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_task : Nat) (a_arg : CVal),
    (((evalBinOp .eq (defaultCEnv "TaskStepMethWrapper_new" [(.ptr o_task), a_arg] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_task_call_step_soon_L3010_fn [a_state, (.ptr o_task), a_arg] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "TaskStepMethWrapper_new" [(.ptr o_task), a_arg] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_task_call_step_soon_L3010_fn [a_state, (.ptr o_task), a_arg] h = (defaultCEnv "call_soon" [a_state, ((defaultCEnv "TaskStepMethWrapper_new" [(.ptr o_task), a_arg] h).2.fields o_task "task_loop"), (defaultCEnv "TaskStepMethWrapper_new" [(.ptr o_task), a_arg] h).1, (.int 0), ((defaultCEnv "TaskStepMethWrapper_new" [(.ptr o_task), a_arg] h).2.fields o_task "task_context")] (defaultCEnv "TaskStepMethWrapper_new" [(.ptr o_task), a_arg] h).2).1))

theorem c_Modules__asynciomodule_c_task_call_step_soon_L3010_thm : c_Modules__asynciomodule_c_task_call_step_soon_L3010_spec := by unfold c_Modules__asynciomodule_c_task_call_step_soon_L3010_spec c_Modules__asynciomodule_c_task_call_step_soon_L3010_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:3053-3064` (`gen_status_from_result`). -/
def c_Modules__asynciomodule_c_gen_status_from_result_L3053_fn : CFunc :=
  { name := "gen_status_from_result"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3053
    lineEnd := 3064
    params := ["result"]
    body := (.seq (.ifElse (.binop .ne (.unop .deref (.var "result")) (.int 0)) (.ret (.var "PYGEN_NEXT")) .nop) (.seq (.ifElse (.binop .eq (.call "_PyGen_FetchStopIterationValue" [(.var "result")]) (.int 0)) (.ret (.var "PYGEN_RETURN")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.ret (.var "PYGEN_ERROR"))))) }

def c_Modules__asynciomodule_c_gen_status_from_result_L3053_spec : Prop :=
  ∀ (h : CHeap) (a_result : CVal),
    (((evalBinOp .ne (evalUnOp .deref a_result) (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_gen_status_from_result_L3053_fn [a_result] h = .null)) ∧
    (((evalBinOp .ne (evalUnOp .deref a_result) (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyGen_FetchStopIterationValue" [a_result] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c_gen_status_from_result_L3053_fn [a_result] h = .null)) ∧
    (((evalBinOp .ne (evalUnOp .deref a_result) (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyGen_FetchStopIterationValue" [a_result] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c_gen_status_from_result_L3053_fn [a_result] h = .null))

theorem c_Modules__asynciomodule_c_gen_status_from_result_L3053_thm : c_Modules__asynciomodule_c_gen_status_from_result_L3053_spec := by unfold c_Modules__asynciomodule_c_gen_status_from_result_L3053_spec c_Modules__asynciomodule_c_gen_status_from_result_L3053_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:3595-3603` (`task_wakeup`). -/
def c_Modules__asynciomodule_c_task_wakeup_L3595_fn : CFunc :=
  { name := "task_wakeup"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3595
    lineEnd := 3603
    params := ["op", "arg"]
    body := (.seq (.assignLocal "task" (.var "op")) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "task")])) (.seq (.callAssign "res" "task_wakeup_lock_held" [(.var "task"), (.var "arg")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "res")))))) }

def c_Modules__asynciomodule_c_task_wakeup_L3595_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_arg : CVal),
    callCFuncRet c_Modules__asynciomodule_c_task_wakeup_L3595_fn [a_op, a_arg] h = (defaultCEnv "task_wakeup_lock_held" [a_op, a_arg] h).1

theorem c_Modules__asynciomodule_c_task_wakeup_L3595_thm : c_Modules__asynciomodule_c_task_wakeup_L3595_spec := by unfold c_Modules__asynciomodule_c_task_wakeup_L3595_spec c_Modules__asynciomodule_c_task_wakeup_L3595_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:3644-3653` (`_asyncio__set_running_loop`). -/
def c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_fn : CFunc :=
  { name := "_asyncio__set_running_loop"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3644
    lineEnd := 3653
    params := ["module", "loop"]
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "loop") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "loop" (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "ts") "asyncio_running_loop")), (.call "__cwp_Py_XNewRef" [(.var "loop")])])) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_loop : CVal),
    (((evalBinOp .eq a_loop (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_fn [a_module, a_loop] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .eq a_loop (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_fn [a_module, a_loop] h = (.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_thm : c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_spec := by unfold c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_spec c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:3669-3674` (`_asyncio_get_event_loop_impl`). -/
def c_Modules__asynciomodule_c__asyncio_get_event_loop_impl_L3669_fn : CFunc :=
  { name := "_asyncio_get_event_loop_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3669
    lineEnd := 3674
    params := ["module"]
    body := (.seq (.callAssign "state" "get_asyncio_state" [(.var "module")]) (.ret (.call "get_event_loop" [(.var "state")]))) }

def c_Modules__asynciomodule_c__asyncio_get_event_loop_impl_L3669_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__asynciomodule_c__asyncio_get_event_loop_impl_L3669_fn [a_module] h = (defaultCEnv "get_event_loop" [(defaultCEnv "get_asyncio_state" [a_module] h).1] (defaultCEnv "get_asyncio_state" [a_module] h).2).1

theorem c_Modules__asynciomodule_c__asyncio_get_event_loop_impl_L3669_thm : c_Modules__asynciomodule_c__asyncio_get_event_loop_impl_L3669_spec := by unfold c_Modules__asynciomodule_c__asyncio_get_event_loop_impl_L3669_spec c_Modules__asynciomodule_c__asyncio_get_event_loop_impl_L3669_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:3837-3845` (`_asyncio__enter_task_impl`). -/
def c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_fn : CFunc :=
  { name := "_asyncio__enter_task_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3837
    lineEnd := 3845
    params := ["module", "loop", "task"]
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.call "enter_task" [(.var "ts"), (.var "loop"), (.var "task")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_loop : CVal) (a_task : CVal),
    (((evalBinOp .lt (defaultCEnv "enter_task" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_loop, a_task] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_fn [a_module, a_loop, a_task] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "enter_task" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_loop, a_task] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_fn [a_module, a_loop, a_task] h = (.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_thm : c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_spec := by unfold c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_spec c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:3862-3870` (`_asyncio__leave_task_impl`). -/
def c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_fn : CFunc :=
  { name := "_asyncio__leave_task_impl"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 3862
    lineEnd := 3870
    params := ["module", "loop", "task"]
    body := (.seq (.callAssign "ts" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.call "leave_task" [(.var "ts"), (.var "loop"), (.var "task")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_loop : CVal) (a_task : CVal),
    (((evalBinOp .lt (defaultCEnv "leave_task" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_loop, a_task] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_fn [a_module, a_loop, a_task] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "leave_task" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_loop, a_task] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_fn [a_module, a_loop, a_task] h = (.opaque "Py_None" [])))

theorem c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_thm : c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_spec := by unfold c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_spec c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_fn; c_wp

/-- Mirror of `Modules/_asynciomodule.c:4273-4276` (`module_free`). -/
def c_Modules__asynciomodule_c_module_free_L4273_fn : CFunc :=
  { name := "module_free"
    pyFile := "Modules/_asynciomodule.c"
    lineStart := 4273
    lineEnd := 4276
    params := ["mod"]
    body := (.exprStmt (.call "module_clear" [(.var "mod")])) }

def c_Modules__asynciomodule_c_module_free_L4273_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (callCFuncHeap c_Modules__asynciomodule_c_module_free_L4273_fn [a_mod] h).fields = ((defaultCEnv "module_clear" [a_mod] h).2).fields ∧
    (callCFuncHeap c_Modules__asynciomodule_c_module_free_L4273_fn [a_mod] h).exc = ((defaultCEnv "module_clear" [a_mod] h).2).exc

theorem c_Modules__asynciomodule_c_module_free_L4273_thm : c_Modules__asynciomodule_c_module_free_L4273_spec := by unfold c_Modules__asynciomodule_c_module_free_L4273_spec c_Modules__asynciomodule_c_module_free_L4273_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:1511-1516` (`_elementtree_Element_itertext_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_fn : CFunc :=
  { name := "_elementtree_Element_itertext_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1511
    lineEnd := 1516
    params := ["self", "cls"]
    body := (.seq (.callAssign "st" "get_elementtree_state_by_cls" [(.var "cls")]) (.ret (.call "create_elementiter" [(.var "st"), (.var "self"), (.unop .addr (.opaque "Py_None" [])), (.int 1)]))) }

def c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal),
    callCFuncRet c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_fn [a_self, a_cls] h = (defaultCEnv "create_elementiter" [(defaultCEnv "get_elementtree_state_by_cls" [a_cls] h).1, a_self, (evalUnOp .addr (.opaque "Py_None" [])), (.int 1)] (defaultCEnv "get_elementtree_state_by_cls" [a_cls] h).2).1

theorem c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_thm : c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_spec := by unfold c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_spec c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:1645-1661` (`_elementtree_Element_makeelement_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_fn : CFunc :=
  { name := "_elementtree_Element_makeelement_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1645
    lineEnd := 1661
    params := ["self", "cls", "tag", "attrib"]
    body := (.seq (.callAssign "attrib" "PyDict_Copy" [(.var "attrib")]) (.seq (.ifElse (.unop .not (.var "attrib")) (.ret (.int 0)) .nop) (.seq (.callAssign "st" "get_elementtree_state_by_cls" [(.var "cls")]) (.seq (.callAssign "elem" "create_new_element" [(.var "st"), (.var "tag"), (.var "attrib")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.ret (.var "elem"))))))) }

def c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_tag : CVal) (o_attrib : Nat),
    (((evalUnOp .not (defaultCEnv "PyDict_Copy" [(.ptr o_attrib)] h).1)).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_fn [a_self, a_cls, a_tag, (.ptr o_attrib)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyDict_Copy" [(.ptr o_attrib)] h).1)).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_fn [a_self, a_cls, a_tag, (.ptr o_attrib)] h = (defaultCEnv "create_new_element" [(defaultCEnv "get_elementtree_state_by_cls" [a_cls] (defaultCEnv "PyDict_Copy" [(.ptr o_attrib)] h).2).1, a_tag, (defaultCEnv "PyDict_Copy" [(.ptr o_attrib)] h).1] (defaultCEnv "get_elementtree_state_by_cls" [a_cls] (defaultCEnv "PyDict_Copy" [(.ptr o_attrib)] h).2).2).1))

theorem c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_thm : c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_spec := by unfold c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_spec c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:1723-1742` (`element_repr`). -/
def c_Modules__elementtree_c_element_repr_L1723_fn : CFunc :=
  { name := "element_repr"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1723
    lineEnd := 1742
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.field (.var "self") "tag") (.int 0)) (.ret (.call "PyUnicode_FromFormat" [(.str "<Element at %p>"), (.var "self")])) .nop) (.seq (.callAssign "status" "Py_ReprEnter" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "status") (.int 0)) (.seq (.callAssign "res" "PyUnicode_FromFormat" [(.str "<Element %R at %p>"), (.field (.var "self") "tag"), (.var "self")]) (.seq (.exprStmt (.call "Py_ReprLeave" [(.var "self")])) (.ret (.var "res")))) .nop) (.seq (.ifElse (.binop .gt (.var "status") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_RuntimeError"), (.str "reentrant call inside %s.__repr__"), (.field (.call "__cwp_Py_TYPE" [(.var "self")]) "tp_name")])) .nop) (.ret (.int 0))))))) }

def c_Modules__elementtree_c_element_repr_L1723_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .eq (h.fields o_op "tag") (.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_repr_L1723_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<Element at %p>"), (.ptr o_op)] h).1)) ∧
    (((evalBinOp .eq (h.fields o_op "tag") (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "Py_ReprEnter" [(.ptr o_op)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_repr_L1723_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<Element %R at %p>"), ((defaultCEnv "Py_ReprEnter" [(.ptr o_op)] h).2.fields o_op "tag"), (.ptr o_op)] (defaultCEnv "Py_ReprEnter" [(.ptr o_op)] h).2).1)) ∧
    (((evalBinOp .eq (h.fields o_op "tag") (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "Py_ReprEnter" [(.ptr o_op)] h).1 (.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "Py_ReprEnter" [(.ptr o_op)] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_element_repr_L1723_fn [(.ptr o_op)] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c_element_repr_L1723_fn [(.ptr o_op)] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_op "tag") (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "Py_ReprEnter" [(.ptr o_op)] h).1 (.int 0))).truthy = false → ((evalBinOp .gt (defaultCEnv "Py_ReprEnter" [(.ptr o_op)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_repr_L1723_fn [(.ptr o_op)] h = (.int 0)))

theorem c_Modules__elementtree_c_element_repr_L1723_thm : c_Modules__elementtree_c_element_repr_L1723_spec := by unfold c_Modules__elementtree_c_element_repr_L1723_spec c_Modules__elementtree_c_element_repr_L1723_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2056-2061` (`element_tag_getter`). -/
def c_Modules__elementtree_c_element_tag_getter_L2056_fn : CFunc :=
  { name := "element_tag_getter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2056
    lineEnd := 2061
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "res" (.field (.var "self") "tag")) (.ret (.call "__cwp_Py_NewRef" [(.var "res")])))) }

def c_Modules__elementtree_c_element_tag_getter_L2056_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    callCFuncRet c_Modules__elementtree_c_element_tag_getter_L2056_fn [(.ptr o_op), a_closure] h = (defaultCEnv "__cwp_Py_NewRef" [(h.fields o_op "tag")] h).1

theorem c_Modules__elementtree_c_element_tag_getter_L2056_thm : c_Modules__elementtree_c_element_tag_getter_L2056_spec := by unfold c_Modules__elementtree_c_element_tag_getter_L2056_spec c_Modules__elementtree_c_element_tag_getter_L2056_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2064-2068` (`element_text_getter`). -/
def c_Modules__elementtree_c_element_text_getter_L2064_fn : CFunc :=
  { name := "element_text_getter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2064
    lineEnd := 2068
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "element_get_text" [(.var "self")]))) }

def c_Modules__elementtree_c_element_text_getter_L2064_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_closure : CVal),
    callCFuncRet c_Modules__elementtree_c_element_text_getter_L2064_fn [a_op, a_closure] h = (defaultCEnv "element_get_text" [a_op] h).1

theorem c_Modules__elementtree_c_element_text_getter_L2064_thm : c_Modules__elementtree_c_element_text_getter_L2064_spec := by unfold c_Modules__elementtree_c_element_text_getter_L2064_spec c_Modules__elementtree_c_element_text_getter_L2064_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2071-2075` (`element_tail_getter`). -/
def c_Modules__elementtree_c_element_tail_getter_L2071_fn : CFunc :=
  { name := "element_tail_getter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2071
    lineEnd := 2075
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "element_get_tail" [(.var "self")]))) }

def c_Modules__elementtree_c_element_tail_getter_L2071_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_closure : CVal),
    callCFuncRet c_Modules__elementtree_c_element_tail_getter_L2071_fn [a_op, a_closure] h = (defaultCEnv "element_get_tail" [a_op] h).1

theorem c_Modules__elementtree_c_element_tail_getter_L2071_thm : c_Modules__elementtree_c_element_tail_getter_L2071_spec := by unfold c_Modules__elementtree_c_element_tail_getter_L2071_spec c_Modules__elementtree_c_element_tail_getter_L2071_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2078-2088` (`element_attrib_getter`). -/
def c_Modules__elementtree_c_element_attrib_getter_L2078_fn : CFunc :=
  { name := "element_attrib_getter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2078
    lineEnd := 2088
    params := ["op", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.field (.var "self") "extra")) (.ifElse (.binop .lt (.call "create_extra" [(.var "self"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.seq (.callAssign "res" "element_get_attrib" [(.var "self")]) (.ret (.call "__cwp_Py_XNewRef" [(.var "res")]))))) }

def c_Modules__elementtree_c_element_attrib_getter_L2078_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_closure : CVal),
    (((evalUnOp .not (h.fields o_op "extra"))).truthy = true → ((evalBinOp .lt (defaultCEnv "create_extra" [(.ptr o_op), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_attrib_getter_L2078_fn [(.ptr o_op), a_closure] h = (.int 0))) ∧
    (((evalUnOp .not (h.fields o_op "extra"))).truthy = true → ((evalBinOp .lt (defaultCEnv "create_extra" [(.ptr o_op), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_attrib_getter_L2078_fn [(.ptr o_op), a_closure] h = (defaultCEnv "__cwp_Py_XNewRef" [(defaultCEnv "element_get_attrib" [(.ptr o_op)] (defaultCEnv "create_extra" [(.ptr o_op), (.int 0)] h).2).1] (defaultCEnv "element_get_attrib" [(.ptr o_op)] (defaultCEnv "create_extra" [(.ptr o_op), (.int 0)] h).2).2).1)) ∧
    (((evalUnOp .not (h.fields o_op "extra"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_attrib_getter_L2078_fn [(.ptr o_op), a_closure] h = (defaultCEnv "__cwp_Py_XNewRef" [(defaultCEnv "element_get_attrib" [(.ptr o_op)] h).1] (defaultCEnv "element_get_attrib" [(.ptr o_op)] h).2).1))

theorem c_Modules__elementtree_c_element_attrib_getter_L2078_thm : c_Modules__elementtree_c_element_attrib_getter_L2078_spec := by unfold c_Modules__elementtree_c_element_attrib_getter_L2078_spec c_Modules__elementtree_c_element_attrib_getter_L2078_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2100-2106` (`element_tag_setter`). -/
def c_Modules__elementtree_c_element_tag_setter_L2100_fn : CFunc :=
  { name := "element_tag_setter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2100
    lineEnd := 2106
    params := ["op", "value", "closure"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "can't delete element attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.field (.var "self") "tag")), (.call "__cwp_Py_NewRef" [(.var "value")])])) (.ret (.int 0))))) }

def c_Modules__elementtree_c_element_tag_setter_L2100_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_value : Nat) (a_closure : CVal),
    (((evalBinOp .eq (.ptr o_value) (.int 0))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_element_tag_setter_L2100_fn [(.ptr o_op), (.ptr o_value), a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c_element_tag_setter_L2100_fn [(.ptr o_op), (.ptr o_value), a_closure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (.ptr o_value) (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_tag_setter_L2100_fn [(.ptr o_op), (.ptr o_value), a_closure] h = (.int 0)))

theorem c_Modules__elementtree_c_element_tag_setter_L2100_thm : c_Modules__elementtree_c_element_tag_setter_L2100_spec := by unfold c_Modules__elementtree_c_element_tag_setter_L2100_spec c_Modules__elementtree_c_element_tag_setter_L2100_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2109-2115` (`element_text_setter`). -/
def c_Modules__elementtree_c_element_text_setter_L2109_fn : CFunc :=
  { name := "element_text_setter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2109
    lineEnd := 2115
    params := ["op", "value", "closure"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "can't delete element attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "self") "text")), (.call "__cwp_Py_NewRef" [(.var "value")])])) (.ret (.int 0))))) }

def c_Modules__elementtree_c_element_text_setter_L2109_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_value : Nat) (a_closure : CVal),
    (((evalBinOp .eq (.ptr o_value) (.int 0))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_element_text_setter_L2109_fn [(.ptr o_op), (.ptr o_value), a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c_element_text_setter_L2109_fn [(.ptr o_op), (.ptr o_value), a_closure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (.ptr o_value) (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_text_setter_L2109_fn [(.ptr o_op), (.ptr o_value), a_closure] h = (.int 0)))

theorem c_Modules__elementtree_c_element_text_setter_L2109_thm : c_Modules__elementtree_c_element_text_setter_L2109_spec := by unfold c_Modules__elementtree_c_element_text_setter_L2109_spec c_Modules__elementtree_c_element_text_setter_L2109_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:2118-2124` (`element_tail_setter`). -/
def c_Modules__elementtree_c_element_tail_setter_L2118_fn : CFunc :=
  { name := "element_tail_setter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2118
    lineEnd := 2124
    params := ["op", "value", "closure"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "can't delete element attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "self") "tail")), (.call "__cwp_Py_NewRef" [(.var "value")])])) (.ret (.int 0))))) }

def c_Modules__elementtree_c_element_tail_setter_L2118_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_value : Nat) (a_closure : CVal),
    (((evalBinOp .eq (.ptr o_value) (.int 0))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_element_tail_setter_L2118_fn [(.ptr o_op), (.ptr o_value), a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c_element_tail_setter_L2118_fn [(.ptr o_op), (.ptr o_value), a_closure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (.ptr o_value) (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_tail_setter_L2118_fn [(.ptr o_op), (.ptr o_value), a_closure] h = (.int 0)))

theorem c_Modules__elementtree_c_element_tail_setter_L2118_thm : c_Modules__elementtree_c_element_tail_setter_L2118_spec := by unfold c_Modules__elementtree_c_element_tail_setter_L2118_spec c_Modules__elementtree_c_element_tail_setter_L2118_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:3701-3710` (`ignore_attribute_error`). -/
def c_Modules__elementtree_c_ignore_attribute_error_L3701_fn : CFunc :=
  { name := "ignore_attribute_error"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3701
    lineEnd := 3710
    params := ["value"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_AttributeError")])) (.ret (.unop .neg (.int 1))) .nop) (.exprStmt (.call "PyErr_Clear" []))) .nop) (.ret (.int 0))) }

def c_Modules__elementtree_c_ignore_attribute_error_L3701_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal),
    (((evalBinOp .eq a_value (.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_ExceptionMatches" [.null] h).1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_ignore_attribute_error_L3701_fn [a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_value (.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_ExceptionMatches" [.null] h).1)).truthy = false → ((callCFuncHeap c_Modules__elementtree_c_ignore_attribute_error_L3701_fn [a_value] h).exc = none ∧ callCFuncRet c_Modules__elementtree_c_ignore_attribute_error_L3701_fn [a_value] h = (.int 0))) ∧
    (((evalBinOp .eq a_value (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_ignore_attribute_error_L3701_fn [a_value] h = (.int 0)))

theorem c_Modules__elementtree_c_ignore_attribute_error_L3701_thm : c_Modules__elementtree_c_ignore_attribute_error_L3701_spec := by unfold c_Modules__elementtree_c_ignore_attribute_error_L3701_spec c_Modules__elementtree_c_ignore_attribute_error_L3701_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:3906-3915` (`_check_xmlparser`). -/
def c_Modules__elementtree_c__check_xmlparser_L3906_fn : CFunc :=
  { name := "_check_xmlparser"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3906
    lineEnd := 3915
    params := ["self"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "self") "target") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "XMLParser.__init__() wasn't called")])) (.ret (.int 0))) .nop) (.ret (.int 1))) }

def c_Modules__elementtree_c__check_xmlparser_L3906_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .eq (h.fields o_self "target") (.int 0))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c__check_xmlparser_L3906_fn [(.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c__check_xmlparser_L3906_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .eq (h.fields o_self "target") (.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c__check_xmlparser_L3906_fn [(.ptr o_self)] h = (.int 1)))

theorem c_Modules__elementtree_c__check_xmlparser_L3906_thm : c_Modules__elementtree_c__check_xmlparser_L3906_spec := by unfold c_Modules__elementtree_c__check_xmlparser_L3906_spec c_Modules__elementtree_c__check_xmlparser_L3906_fn; c_wp

/-- Mirror of `Modules/_elementtree.c:4286-4291` (`xmlparser_version_getter`). -/
def c_Modules__elementtree_c_xmlparser_version_getter_L4286_fn : CFunc :=
  { name := "xmlparser_version_getter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 4286
    lineEnd := 4291
    params := ["op", "closure"]
    body := (.ret (.call "PyUnicode_FromFormat" [(.str "Expat %d.%d.%d"), (.int 2), (.int 6), (.int 1)])) }

def c_Modules__elementtree_c_xmlparser_version_getter_L4286_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_closure : CVal),
    callCFuncRet c_Modules__elementtree_c_xmlparser_version_getter_L4286_fn [a_op, a_closure] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "Expat %d.%d.%d"), (.int 2), (.int 6), (.int 1)] h).1

theorem c_Modules__elementtree_c_xmlparser_version_getter_L4286_thm : c_Modules__elementtree_c_xmlparser_version_getter_L4286_spec := by unfold c_Modules__elementtree_c_xmlparser_version_getter_L4286_spec c_Modules__elementtree_c_xmlparser_version_getter_L4286_fn; c_wp

/-- Mirror of `Python/errors.c:25-30` (`_PyErr_SetRaisedException`). -/
def c_Python_errors_c__PyErr_SetRaisedException_L25_fn : CFunc :=
  { name := "_PyErr_SetRaisedException"
    pyFile := "Python/errors.c"
    lineStart := 25
    lineEnd := 30
    params := ["tstate", "exc"]
    body := (.seq (.assignLocal "old_exc" (.field (.var "tstate") "current_exception")) (.seq (.assignField (.var "tstate") "current_exception" (.var "exc")) (.exprStmt (.call "Py_XDECREF" [(.var "old_exc")])))) }

def c_Python_errors_c__PyErr_SetRaisedException_L25_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_exc : CVal),
    (callCFuncHeap c_Python_errors_c__PyErr_SetRaisedException_L25_fn [(.ptr o_tstate), a_exc] h).fields = ((defaultCEnv "Py_XDECREF" [(h.fields o_tstate "current_exception")] (h.setField o_tstate "current_exception" a_exc)).2).fields ∧
    (callCFuncHeap c_Python_errors_c__PyErr_SetRaisedException_L25_fn [(.ptr o_tstate), a_exc] h).exc = ((defaultCEnv "Py_XDECREF" [(h.fields o_tstate "current_exception")] (h.setField o_tstate "current_exception" a_exc)).2).exc

theorem c_Python_errors_c__PyErr_SetRaisedException_L25_thm : c_Python_errors_c__PyErr_SetRaisedException_L25_spec := by unfold c_Python_errors_c__PyErr_SetRaisedException_L25_spec c_Python_errors_c__PyErr_SetRaisedException_L25_fn; c_wp

/-- Mirror of `Python/errors.c:102-106` (`PyErr_Restore`). -/
def c_Python_errors_c_PyErr_Restore_L102_fn : CFunc :=
  { name := "PyErr_Restore"
    pyFile := "Python/errors.c"
    lineStart := 102
    lineEnd := 106
    params := ["type", "value", "traceback"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_Restore" [(.var "tstate"), (.var "type"), (.var "value"), (.var "traceback")]))) }

def c_Python_errors_c_PyErr_Restore_L102_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_value : CVal) (a_traceback : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_Restore_L102_fn [a_type, a_value, a_traceback] h).fields = ((defaultCEnv "_PyErr_Restore" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_type, a_value, a_traceback] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_Restore_L102_fn [a_type, a_value, a_traceback] h).exc = ((defaultCEnv "_PyErr_Restore" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_type, a_value, a_traceback] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_Restore_L102_thm : c_Python_errors_c_PyErr_Restore_L102_spec := by unfold c_Python_errors_c_PyErr_Restore_L102_spec c_Python_errors_c_PyErr_Restore_L102_fn; c_wp

/-- Mirror of `Python/errors.c:109-113` (`PyErr_SetRaisedException`). -/
def c_Python_errors_c_PyErr_SetRaisedException_L109_fn : CFunc :=
  { name := "PyErr_SetRaisedException"
    pyFile := "Python/errors.c"
    lineStart := 109
    lineEnd := 113
    params := ["exc"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")]))) }

def c_Python_errors_c_PyErr_SetRaisedException_L109_spec : Prop :=
  ∀ (h : CHeap) (a_exc : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_SetRaisedException_L109_fn [a_exc] h).fields = ((defaultCEnv "_PyErr_SetRaisedException" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exc] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_SetRaisedException_L109_fn [a_exc] h).exc = ((defaultCEnv "_PyErr_SetRaisedException" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exc] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_SetRaisedException_L109_thm : c_Python_errors_c_PyErr_SetRaisedException_L109_spec := by unfold c_Python_errors_c_PyErr_SetRaisedException_L109_spec c_Python_errors_c_PyErr_SetRaisedException_L109_fn; c_wp

/-- Mirror of `Python/errors.c:244-248` (`PyErr_SetObject`). -/
def c_Python_errors_c_PyErr_SetObject_L244_fn : CFunc :=
  { name := "PyErr_SetObject"
    pyFile := "Python/errors.c"
    lineStart := 244
    lineEnd := 248
    params := ["exception", "value"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.var "exception"), (.var "value")]))) }

def c_Python_errors_c_PyErr_SetObject_L244_spec : Prop :=
  ∀ (h : CHeap) (a_exception : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_errors_c_PyErr_SetObject_L244_fn [a_exception, a_value] h).fields = ((defaultCEnv "_PyErr_SetObject" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exception, a_value] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_errors_c_PyErr_SetObject_L244_fn [a_exception, a_value] h).exc = ((defaultCEnv "_PyErr_SetObject" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_exception, a_value] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc

theorem c_Python_errors_c_PyErr_SetObject_L244_thm : c_Python_errors_c_PyErr_SetObject_L244_spec := by unfold c_Python_errors_c_PyErr_SetObject_L244_spec c_Python_errors_c_PyErr_SetObject_L244_fn; c_wp

/-- Mirror of `Python/errors.c:278-281` (`_PyErr_SetNone`). -/
def c_Python_errors_c__PyErr_SetNone_L278_fn : CFunc :=
  { name := "_PyErr_SetNone"
    pyFile := "Python/errors.c"
    lineStart := 278
    lineEnd := 281
    params := ["tstate", "exception"]
    body := (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.var "exception"), (.int 0)])) }

def c_Python_errors_c__PyErr_SetNone_L278_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_exception : CVal),
    (callCFuncHeap c_Python_errors_c__PyErr_SetNone_L278_fn [a_tstate, a_exception] h).fields = ((defaultCEnv "_PyErr_SetObject" [a_tstate, a_exception, (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_errors_c__PyErr_SetNone_L278_fn [a_tstate, a_exception] h).exc = ((defaultCEnv "_PyErr_SetObject" [a_tstate, a_exception, (.int 0)] h).2).exc

theorem c_Python_errors_c__PyErr_SetNone_L278_thm : c_Python_errors_c__PyErr_SetNone_L278_spec := by unfold c_Python_errors_c__PyErr_SetNone_L278_spec c_Python_errors_c__PyErr_SetNone_L278_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-elementtree-c-elementtree-free-L188"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["elementtree_free"]
    statement := "elementtree_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_elementtree.c:188-191"
    status := .proven
    prop := ``c_Modules__elementtree_c_elementtree_free_L188_spec
    thm := some ``c_Modules__elementtree_c_elementtree_free_L188_thm },
  { id := "c-wp-Modules-elementtree-c-list-join-L196"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["list_join"]
    statement := "list_join satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:196-208"
    status := .proven
    prop := ``c_Modules__elementtree_c_list_join_L196_spec
    thm := some ``c_Modules__elementtree_c_list_join_L196_thm },
  { id := "c-wp-Modules-elementtree-c-is-empty-dict-L213"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["is_empty_dict"]
    statement := "is_empty_dict satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:213-216"
    status := .proven
    prop := ``c_Modules__elementtree_c_is_empty_dict_L213_spec
    thm := some ``c_Modules__elementtree_c_is_empty_dict_L213_thm },
  { id := "c-wp-Modules-elementtree-c-clear-extra-L310"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["clear_extra"]
    statement := "clear_extra satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:310-323"
    status := .proven
    prop := ``c_Modules__elementtree_c_clear_extra_L310_spec
    thm := some ``c_Modules__elementtree_c_clear_extra_L310_thm },
  { id := "c-wp-Modules-elementtree-c-raise-type-error-L530"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["raise_type_error"]
    statement := "raise_type_error satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:530-535"
    status := .proven
    prop := ``c_Modules__elementtree_c_raise_type_error_L530_spec
    thm := some ``c_Modules__elementtree_c_raise_type_error_L530_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-setstate-impl-L1175"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element___setstate___impl"]
    statement := "_elementtree_Element___setstate___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:1175-1189"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element___setstate___impl_L1175_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-iterfind-impl-L1433"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_iterfind_impl"]
    statement := "_elementtree_Element_iterfind_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:1433-1442"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_iterfind_impl_L1433_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-get-context-impl-L2803"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task_get_context_impl"]
    statement := "_asyncio_Task_get_context_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:2803-2811"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task_get_context_impl_L2803_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-Task-set-name-impl-L2845"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_Task_set_name_impl"]
    statement := "_asyncio_Task_set_name_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:2845-2859"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_Task_set_name_impl_L2845_thm },
  { id := "c-wp-Modules-asynciomodule-c-task-call-step-soon-L3010"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["task_call_step_soon"]
    statement := "task_call_step_soon satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:3010-3020"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_task_call_step_soon_L3010_spec
    thm := some ``c_Modules__asynciomodule_c_task_call_step_soon_L3010_thm },
  { id := "c-wp-Modules-asynciomodule-c-gen-status-from-result-L3053"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["gen_status_from_result"]
    statement := "gen_status_from_result satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_asynciomodule.c:3053-3064"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_gen_status_from_result_L3053_spec
    thm := some ``c_Modules__asynciomodule_c_gen_status_from_result_L3053_thm },
  { id := "c-wp-Modules-asynciomodule-c-task-wakeup-L3595"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["task_wakeup"]
    statement := "task_wakeup satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:3595-3603"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_task_wakeup_L3595_spec
    thm := some ``c_Modules__asynciomodule_c_task_wakeup_L3595_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-set-running-loop-L3644"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio__set_running_loop"]
    statement := "_asyncio__set_running_loop satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:3644-3653"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio__set_running_loop_L3644_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-get-event-loop-impl-L3669"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio_get_event_loop_impl"]
    statement := "_asyncio_get_event_loop_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_asynciomodule.c:3669-3674"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio_get_event_loop_impl_L3669_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio_get_event_loop_impl_L3669_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-enter-task-impl-L3837"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio__enter_task_impl"]
    statement := "_asyncio__enter_task_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:3837-3845"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio__enter_task_impl_L3837_thm },
  { id := "c-wp-Modules-asynciomodule-c-asyncio-leave-task-impl-L3862"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["_asyncio__leave_task_impl"]
    statement := "_asyncio__leave_task_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_asynciomodule.c:3862-3870"
    status := .proven
    prop := ``c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_spec
    thm := some ``c_Modules__asynciomodule_c__asyncio__leave_task_impl_L3862_thm },
  { id := "c-wp-Modules-asynciomodule-c-module-free-L4273"
    pyFile := "Modules/_asynciomodule.c"
    pyFns := ["module_free"]
    statement := "module_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_asynciomodule.c:4273-4276"
    status := .proven
    prop := ``c_Modules__asynciomodule_c_module_free_L4273_spec
    thm := some ``c_Modules__asynciomodule_c_module_free_L4273_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-itertext-impl-L1511"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_itertext_impl"]
    statement := "_elementtree_Element_itertext_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:1511-1516"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_itertext_impl_L1511_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-makeelement-impl-L1645"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_makeelement_impl"]
    statement := "_elementtree_Element_makeelement_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:1645-1661"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_makeelement_impl_L1645_thm },
  { id := "c-wp-Modules-elementtree-c-element-repr-L1723"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_repr"]
    statement := "element_repr satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_elementtree.c:1723-1742"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_repr_L1723_spec
    thm := some ``c_Modules__elementtree_c_element_repr_L1723_thm },
  { id := "c-wp-Modules-elementtree-c-element-tag-getter-L2056"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_tag_getter"]
    statement := "element_tag_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:2056-2061"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_tag_getter_L2056_spec
    thm := some ``c_Modules__elementtree_c_element_tag_getter_L2056_thm },
  { id := "c-wp-Modules-elementtree-c-element-text-getter-L2064"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_text_getter"]
    statement := "element_text_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:2064-2068"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_text_getter_L2064_spec
    thm := some ``c_Modules__elementtree_c_element_text_getter_L2064_thm },
  { id := "c-wp-Modules-elementtree-c-element-tail-getter-L2071"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_tail_getter"]
    statement := "element_tail_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:2071-2075"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_tail_getter_L2071_spec
    thm := some ``c_Modules__elementtree_c_element_tail_getter_L2071_thm },
  { id := "c-wp-Modules-elementtree-c-element-attrib-getter-L2078"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_attrib_getter"]
    statement := "element_attrib_getter satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:2078-2088"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_attrib_getter_L2078_spec
    thm := some ``c_Modules__elementtree_c_element_attrib_getter_L2078_thm },
  { id := "c-wp-Modules-elementtree-c-element-tag-setter-L2100"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_tag_setter"]
    statement := "element_tag_setter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:2100-2106"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_tag_setter_L2100_spec
    thm := some ``c_Modules__elementtree_c_element_tag_setter_L2100_thm },
  { id := "c-wp-Modules-elementtree-c-element-text-setter-L2109"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_text_setter"]
    statement := "element_text_setter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:2109-2115"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_text_setter_L2109_spec
    thm := some ``c_Modules__elementtree_c_element_text_setter_L2109_thm },
  { id := "c-wp-Modules-elementtree-c-element-tail-setter-L2118"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_tail_setter"]
    statement := "element_tail_setter satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:2118-2124"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_tail_setter_L2118_spec
    thm := some ``c_Modules__elementtree_c_element_tail_setter_L2118_thm },
  { id := "c-wp-Modules-elementtree-c-ignore-attribute-error-L3701"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["ignore_attribute_error"]
    statement := "ignore_attribute_error satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:3701-3710"
    status := .proven
    prop := ``c_Modules__elementtree_c_ignore_attribute_error_L3701_spec
    thm := some ``c_Modules__elementtree_c_ignore_attribute_error_L3701_thm },
  { id := "c-wp-Modules-elementtree-c-check-xmlparser-L3906"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_check_xmlparser"]
    statement := "_check_xmlparser satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:3906-3915"
    status := .proven
    prop := ``c_Modules__elementtree_c__check_xmlparser_L3906_spec
    thm := some ``c_Modules__elementtree_c__check_xmlparser_L3906_thm },
  { id := "c-wp-Modules-elementtree-c-xmlparser-version-getter-L4286"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["xmlparser_version_getter"]
    statement := "xmlparser_version_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:4286-4291"
    status := .proven
    prop := ``c_Modules__elementtree_c_xmlparser_version_getter_L4286_spec
    thm := some ``c_Modules__elementtree_c_xmlparser_version_getter_L4286_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetRaisedException-L25"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetRaisedException"]
    statement := "_PyErr_SetRaisedException satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:25-30"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetRaisedException_L25_spec
    thm := some ``c_Python_errors_c__PyErr_SetRaisedException_L25_thm },
  { id := "c-wp-Python-errors-c-PyErr-Restore-L102"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_Restore"]
    statement := "PyErr_Restore satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:102-106"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_Restore_L102_spec
    thm := some ``c_Python_errors_c_PyErr_Restore_L102_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetRaisedException-L109"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetRaisedException"]
    statement := "PyErr_SetRaisedException satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:109-113"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetRaisedException_L109_spec
    thm := some ``c_Python_errors_c_PyErr_SetRaisedException_L109_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetObject-L244"
    pyFile := "Python/errors.c"
    pyFns := ["PyErr_SetObject"]
    statement := "PyErr_SetObject satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:244-248"
    status := .proven
    prop := ``c_Python_errors_c_PyErr_SetObject_L244_spec
    thm := some ``c_Python_errors_c_PyErr_SetObject_L244_thm },
  { id := "c-wp-Python-errors-c-PyErr-SetNone-L278"
    pyFile := "Python/errors.c"
    pyFns := ["_PyErr_SetNone"]
    statement := "_PyErr_SetNone satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/errors.c:278-281"
    status := .proven
    prop := ``c_Python_errors_c__PyErr_SetNone_L278_spec
    thm := some ``c_Python_errors_c__PyErr_SetNone_L278_thm }
]

end PyLean.CWP.CWave12e
