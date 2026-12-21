import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave7f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpretersmodule.c:65-79` (`is_running_main`). -/
def c_Modules__interpretersmodule_c_is_running_main_L65_fn : CFunc :=
  { name := "is_running_main"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 65
    lineEnd := 79
    params := ["interp"]
    body := (.seq (.ifElse (.call "_PyInterpreterState_IsRunningMain" [(.var "interp")]) (.ret (.int 1)) .nop) (.seq (.ifElse (.call "_Py_IsMainInterpreter" [(.var "interp")]) (.ret (.int 1)) .nop) (.ret (.int 0)))) }

def c_Modules__interpretersmodule_c_is_running_main_L65_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (((defaultCEnv "_PyInterpreterState_IsRunningMain" [a_interp] h).1).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_is_running_main_L65_fn [a_interp] h = (.int 1))) ∧
    (((defaultCEnv "_PyInterpreterState_IsRunningMain" [a_interp] h).1).truthy = false → ((defaultCEnv "_Py_IsMainInterpreter" [a_interp] (defaultCEnv "_PyInterpreterState_IsRunningMain" [a_interp] h).2).1).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_is_running_main_L65_fn [a_interp] h = (.int 1))) ∧
    (((defaultCEnv "_PyInterpreterState_IsRunningMain" [a_interp] h).1).truthy = false → ((defaultCEnv "_Py_IsMainInterpreter" [a_interp] (defaultCEnv "_PyInterpreterState_IsRunningMain" [a_interp] h).2).1).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c_is_running_main_L65_fn [a_interp] h = (.int 0)))

theorem c_Modules__interpretersmodule_c_is_running_main_L65_thm : c_Modules__interpretersmodule_c_is_running_main_L65_spec := by unfold c_Modules__interpretersmodule_c_is_running_main_L65_spec c_Modules__interpretersmodule_c_is_running_main_L65_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:83-87` (`is_notshareable_raised`). -/
def c_Modules__interpretersmodule_c_is_notshareable_raised_L83_fn : CFunc :=
  { name := "is_notshareable_raised"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 83
    lineEnd := 87
    params := ["tstate"]
    body := (.seq (.callAssign "exctype" "_PyXIData_GetNotShareableErrorType" [(.var "tstate")]) (.ret (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "exctype")]))) }

def c_Modules__interpretersmodule_c_is_notshareable_raised_L83_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    callCFuncRet c_Modules__interpretersmodule_c_is_notshareable_raised_L83_fn [a_tstate] h = (defaultCEnv "_PyErr_ExceptionMatches" [a_tstate, (defaultCEnv "_PyXIData_GetNotShareableErrorType" [a_tstate] h).1] (defaultCEnv "_PyXIData_GetNotShareableErrorType" [a_tstate] h).2).1

theorem c_Modules__interpretersmodule_c_is_notshareable_raised_L83_thm : c_Modules__interpretersmodule_c_is_notshareable_raised_L83_spec := by unfold c_Modules__interpretersmodule_c_is_notshareable_raised_L83_spec c_Modules__interpretersmodule_c_is_notshareable_raised_L83_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:90-95` (`unwrap_not_shareable`). -/
def c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_fn : CFunc :=
  { name := "unwrap_not_shareable"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 90
    lineEnd := 95
    params := ["tstate", "failure"]
    body := (.ifElse (.binop .lt (.call "_PyXI_UnwrapNotShareableError" [(.var "tstate"), (.var "failure")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop) }

def c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_failure : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyXI_UnwrapNotShareableError" [a_tstate, a_failure] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_fn [a_tstate, a_failure] h).fields = ((defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "_PyXI_UnwrapNotShareableError" [a_tstate, a_failure] h).2).2).fields ∧ (callCFuncHeap c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_fn [a_tstate, a_failure] h).exc = ((defaultCEnv "_PyErr_Clear" [a_tstate] (defaultCEnv "_PyXI_UnwrapNotShareableError" [a_tstate, a_failure] h).2).2).exc)) ∧
    (((evalBinOp .lt (defaultCEnv "_PyXI_UnwrapNotShareableError" [a_tstate, a_failure] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_fn [a_tstate, a_failure] h).fields = ((defaultCEnv "_PyXI_UnwrapNotShareableError" [a_tstate, a_failure] h).2).fields ∧ (callCFuncHeap c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_fn [a_tstate, a_failure] h).exc = ((defaultCEnv "_PyXI_UnwrapNotShareableError" [a_tstate, a_failure] h).2).exc))

theorem c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_thm : c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_spec := by unfold c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_spec c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:141-164` (`xibufferview_from_buffer`). -/
def c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_fn : CFunc :=
  { name := "xibufferview_from_buffer"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 141
    lineEnd := 164
    params := ["cls", "view", "interpid"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "interpid") (.int 0))])) (.seq (.callAssign "copied" "PyMem_RawMalloc" [(.opaque "sizeof_Py_buffer" [])]) (.seq (.ifElse (.binop .eq (.var "copied") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.exprStmt (.unop .deref (.var "view"))) (.seq (.callAssign "self" "PyObject_Malloc" [(.opaque "sizeof_xibufferview" [])]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.seq (.exprStmt (.call "PyMem_RawFree" [(.var "copied")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.seq (.exprStmt (.call "PyObject_Init" [(.unop .addr (.field (.var "self") "base")), (.var "cls")])) (.seq (.exprStmt (.opaque "compound_lit" [])) (.ret (.var "self")))))))))) }

def c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_spec : Prop :=
  ∀ (h : CHeap) (a_cls : CVal) (a_view : CVal) (a_interpid : CVal),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_Py_buffer" [])] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_fn [a_cls, a_view, a_interpid] h = .null)) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_Py_buffer" [])] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Malloc" [(.opaque "sizeof_xibufferview" [])] (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_Py_buffer" [])] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_fn [a_cls, a_view, a_interpid] h = .null)) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_Py_buffer" [])] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Malloc" [(.opaque "sizeof_xibufferview" [])] (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_Py_buffer" [])] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_fn [a_cls, a_view, a_interpid] h = (defaultCEnv "PyObject_Malloc" [(.opaque "sizeof_xibufferview" [])] (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_Py_buffer" [])] h).2).1))

theorem c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_thm : c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_spec := by unfold c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_spec c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:200-211` (`xibufferview_getbuf`). -/
def c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_fn : CFunc :=
  { name := "xibufferview_getbuf"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 200
    lineEnd := 211
    params := ["op", "view", "flags"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.unop .deref (.field (.var "self") "view"))) (.seq (.assignField (.var "view") "obj" (.var "op")) (.seq (.assignField (.var "view") "internal" (.int 0)) (.ret (.int 0)))))) }

def c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_view : Nat) (a_flags : CVal),
    (callCFuncHeap c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_fn [(.ptr o_op), (.ptr o_view), a_flags] h).fields o_view "obj" = (.ptr o_op) ∧
    (callCFuncHeap c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_fn [(.ptr o_op), (.ptr o_view), a_flags] h).fields o_view "internal" = (.int 0) ∧
    (∀ f' : String, f' ≠ "internal" → f' ≠ "obj" → (callCFuncHeap c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_fn [(.ptr o_op), (.ptr o_view), a_flags] h).fields o_view f' = h.fields o_view f') ∧
    callCFuncRet c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_fn [(.ptr o_op), (.ptr o_view), a_flags] h = (.int 0)

theorem c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_thm : c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_spec := by unfold c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_spec c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:266-273` (`_pybuffer_shared_free`). -/
def c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_fn : CFunc :=
  { name := "_pybuffer_shared_free"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 266
    lineEnd := 273
    params := ["data"]
    body := (.seq (.assignLocal "view" (.var "data")) (.seq (.ifElse (.unop .not (.field (.var "view") "used")) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.field (.var "view") "view"))])) .nop) (.exprStmt (.call "PyMem_RawFree" [(.var "data")])))) }

def c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_spec : Prop :=
  ∀ (h : CHeap) (o_data : Nat),
    (((evalUnOp .not (h.fields o_data "used"))).truthy = true → ((callCFuncHeap c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_fn [(.ptr o_data)] h).fields = ((defaultCEnv "PyMem_RawFree" [(.ptr o_data)] (defaultCEnv "PyBuffer_Release" [(evalUnOp .addr (h.fields o_data "view"))] h).2).2).fields ∧ (callCFuncHeap c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_fn [(.ptr o_data)] h).exc = ((defaultCEnv "PyMem_RawFree" [(.ptr o_data)] (defaultCEnv "PyBuffer_Release" [(evalUnOp .addr (h.fields o_data "view"))] h).2).2).exc)) ∧
    (((evalUnOp .not (h.fields o_data "used"))).truthy = false → ((callCFuncHeap c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_fn [(.ptr o_data)] h).fields = ((defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).fields ∧ (callCFuncHeap c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_fn [(.ptr o_data)] h).exc = ((defaultCEnv "PyMem_RawFree" [(.ptr o_data)] h).2).exc))

theorem c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_thm : c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_spec := by unfold c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_spec c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:334-340` (`get_module_state`). -/
def c_Modules__interpretersmodule_c_get_module_state_L334_fn : CFunc :=
  { name := "get_module_state"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 334
    lineEnd := 340
    params := ["mod"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.int 0))])) (.seq (.callAssign "state" "PyModule_GetState" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.ret (.var "state"))))) }

def c_Modules__interpretersmodule_c_get_module_state_L334_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    callCFuncRet c_Modules__interpretersmodule_c_get_module_state_L334_fn [a_mod] h = (defaultCEnv "PyModule_GetState" [a_mod] h).1

theorem c_Modules__interpretersmodule_c_get_module_state_L334_thm : c_Modules__interpretersmodule_c_get_module_state_L334_spec := by unfold c_Modules__interpretersmodule_c_get_module_state_L334_spec c_Modules__interpretersmodule_c_get_module_state_L334_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:343-355` (`_get_current_module_state`). -/
def c_Modules__interpretersmodule_c__get_current_module_state_L343_fn : CFunc :=
  { name := "_get_current_module_state"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 343
    lineEnd := 355
    params := []
    body := (.seq (.callAssign "mod" "_get_current_module" []) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.seq (.callAssign "mod" "PyImport_ImportModule" [(.str "_interpreters")]) (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.var "state")))))) }

def c_Modules__interpretersmodule_c__get_current_module_state_L343_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_get_current_module" [] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "_interpreters")] (defaultCEnv "_get_current_module" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__get_current_module_state_L343_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_module" [] h).1 (.int 0))).truthy = true → ((evalBinOp .eq (defaultCEnv "PyImport_ImportModule" [(.str "_interpreters")] (defaultCEnv "_get_current_module" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__get_current_module_state_L343_fn [] h = (defaultCEnv "get_module_state" [(defaultCEnv "PyImport_ImportModule" [(.str "_interpreters")] (defaultCEnv "_get_current_module" [] h).2).1] (defaultCEnv "PyImport_ImportModule" [(.str "_interpreters")] (defaultCEnv "_get_current_module" [] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_module" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__get_current_module_state_L343_fn [] h = (defaultCEnv "get_module_state" [(defaultCEnv "_get_current_module" [] h).1] (defaultCEnv "_get_current_module" [] h).2).1))

theorem c_Modules__interpretersmodule_c__get_current_module_state_L343_thm : c_Modules__interpretersmodule_c__get_current_module_state_L343_spec := by unfold c_Modules__interpretersmodule_c__get_current_module_state_L343_spec c_Modules__interpretersmodule_c__get_current_module_state_L343_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:367-373` (`clear_module_state`). -/
def c_Modules__interpretersmodule_c_clear_module_state_L367_fn : CFunc :=
  { name := "clear_module_state"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 367
    lineEnd := 373
    params := ["state"]
    body := (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "state") "XIBufferViewType"))])) (.ret (.int 0))) }

def c_Modules__interpretersmodule_c_clear_module_state_L367_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    callCFuncRet c_Modules__interpretersmodule_c_clear_module_state_L367_fn [(.ptr o_state)] h = (.int 0)

theorem c_Modules__interpretersmodule_c_clear_module_state_L367_thm : c_Modules__interpretersmodule_c_clear_module_state_L367_spec := by unfold c_Modules__interpretersmodule_c_clear_module_state_L367_spec c_Modules__interpretersmodule_c_clear_module_state_L367_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:377-384` (`_get_current_xibufferview_type`). -/
def c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_fn : CFunc :=
  { name := "_get_current_xibufferview_type"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 377
    lineEnd := 384
    params := []
    body := (.seq (.callAssign "state" "_get_current_module_state" []) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.ret (.field (.var "state") "XIBufferViewType")))) }

def c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_get_current_module_state" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_get_current_module_state" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_fn [] h = (match (defaultCEnv "_get_current_module_state" [] h).1 with | CVal.ptr o => (defaultCEnv "_get_current_module_state" [] h).2.fields o "XIBufferViewType" | v => CVal.opaque "field:XIBufferViewType" [v])))

theorem c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_thm : c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_spec := by unfold c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_spec c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:627-643` (`_run_script`). -/
def c_Modules__interpretersmodule_c__run_script_L627_fn : CFunc :=
  { name := "_run_script"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 627
    lineEnd := 643
    params := ["script", "ns", "failure"]
    body := (.seq (.callAssign "code" "_PyXIData_NewObject" [(.var "script")]) (.seq (.ifElse (.binop .eq (.var "code") (.int 0)) (.seq (.exprStmt (.call "_PyXI_InitFailure" [(.var "failure"), (.var "_PyXI_ERR_NOT_SHAREABLE"), (.int 0)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "result" "PyEval_EvalCode" [(.var "code"), (.var "ns"), (.var "ns")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "code")])) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.seq (.exprStmt (.call "_PyXI_InitFailure" [(.var "failure"), (.var "_PyXI_ERR_UNCAUGHT_EXCEPTION"), (.int 0)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "result") (.unop .addr (.opaque "Py_None" [])))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "result")])) (.ret (.int 0))))))))) }

def c_Modules__interpretersmodule_c__run_script_L627_spec : Prop :=
  ∀ (h : CHeap) (a_script : CVal) (a_ns : CVal) (a_failure : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyXIData_NewObject" [a_script] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__run_script_L627_fn [a_script, a_ns, a_failure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyXIData_NewObject" [a_script] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyEval_EvalCode" [(defaultCEnv "_PyXIData_NewObject" [a_script] h).1, a_ns, a_ns] (defaultCEnv "_PyXIData_NewObject" [a_script] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__run_script_L627_fn [a_script, a_ns, a_failure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyXIData_NewObject" [a_script] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyEval_EvalCode" [(defaultCEnv "_PyXIData_NewObject" [a_script] h).1, a_ns, a_ns] (defaultCEnv "_PyXIData_NewObject" [a_script] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__run_script_L627_fn [a_script, a_ns, a_failure] h = (.int 0)))

theorem c_Modules__interpretersmodule_c__run_script_L627_thm : c_Modules__interpretersmodule_c__run_script_L627_spec := by unfold c_Modules__interpretersmodule_c__run_script_L627_spec c_Modules__interpretersmodule_c__run_script_L627_fn; c_wp

/-- Mirror of `Modules/_interpretersmodule.c:1664-1669` (`module_free`). -/
def c_Modules__interpretersmodule_c_module_free_L1664_fn : CFunc :=
  { name := "module_free"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1664
    lineEnd := 1669
    params := ["mod"]
    body := (.seq (.callAssign "state" "get_module_state" [(.var "mod")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "state") (.int 0))])) (.exprStmt (.call "clear_module_state" [(.var "state")])))) }

def c_Modules__interpretersmodule_c_module_free_L1664_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (callCFuncHeap c_Modules__interpretersmodule_c_module_free_L1664_fn [a_mod] h).fields = ((defaultCEnv "clear_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1] (defaultCEnv "get_module_state" [a_mod] h).2).2).fields ∧
    (callCFuncHeap c_Modules__interpretersmodule_c_module_free_L1664_fn [a_mod] h).exc = ((defaultCEnv "clear_module_state" [(defaultCEnv "get_module_state" [a_mod] h).1] (defaultCEnv "get_module_state" [a_mod] h).2).2).exc

theorem c_Modules__interpretersmodule_c_module_free_L1664_thm : c_Modules__interpretersmodule_c_module_free_L1664_spec := by unfold c_Modules__interpretersmodule_c_module_free_L1664_spec c_Modules__interpretersmodule_c_module_free_L1664_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:55-60` (`set_invalid_key_length_error`). -/
def c_Modules_hmacmodule_c_set_invalid_key_length_error_L55_fn : CFunc :=
  { name := "set_invalid_key_length_error"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 55
    lineEnd := 60
    params := []
    body := (.exprStmt (.call "PyErr_Format" [(.var "PyExc_OverflowError"), (.str "key length exceeds %u"), (.int 4294967295)])) }

def c_Modules_hmacmodule_c_set_invalid_key_length_error_L55_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Modules_hmacmodule_c_set_invalid_key_length_error_L55_fn [] h).exc.isSome = true

theorem c_Modules_hmacmodule_c_set_invalid_key_length_error_L55_thm : c_Modules_hmacmodule_c_set_invalid_key_length_error_L55_spec := by unfold c_Modules_hmacmodule_c_set_invalid_key_length_error_L55_spec c_Modules_hmacmodule_c_set_invalid_key_length_error_L55_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:63-68` (`set_invalid_msg_length_error`). -/
def c_Modules_hmacmodule_c_set_invalid_msg_length_error_L63_fn : CFunc :=
  { name := "set_invalid_msg_length_error"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 63
    lineEnd := 68
    params := []
    body := (.exprStmt (.call "PyErr_Format" [(.var "PyExc_OverflowError"), (.str "message length exceeds %u"), (.int 4294967295)])) }

def c_Modules_hmacmodule_c_set_invalid_msg_length_error_L63_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Modules_hmacmodule_c_set_invalid_msg_length_error_L63_fn [] h).exc.isSome = true

theorem c_Modules_hmacmodule_c_set_invalid_msg_length_error_L63_thm : c_Modules_hmacmodule_c_set_invalid_msg_length_error_L63_spec := by unfold c_Modules_hmacmodule_c_set_invalid_msg_length_error_L63_spec c_Modules_hmacmodule_c_set_invalid_msg_length_error_L63_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:267-272` (`get_hmacmodule_state`). -/
def c_Modules_hmacmodule_c_get_hmacmodule_state_L267_fn : CFunc :=
  { name := "get_hmacmodule_state"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 267
    lineEnd := 272
    params := ["module"]
    body := (.seq (.callAssign "state" "PyModule_GetState" [(.var "module")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "state")))) }

def c_Modules_hmacmodule_c_get_hmacmodule_state_L267_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_hmacmodule_c_get_hmacmodule_state_L267_fn [a_module] h = (defaultCEnv "PyModule_GetState" [a_module] h).1

theorem c_Modules_hmacmodule_c_get_hmacmodule_state_L267_thm : c_Modules_hmacmodule_c_get_hmacmodule_state_L267_spec := by unfold c_Modules_hmacmodule_c_get_hmacmodule_state_L267_spec c_Modules_hmacmodule_c_get_hmacmodule_state_L267_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:426-436` (`_hacl_hmac_state_new`). -/
def c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_fn : CFunc :=
  { name := "_hacl_hmac_state_new"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 426
    lineEnd := 436
    params := ["kind", "key", "len"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "state" (.int 0)) (.seq (.callAssign "retcode" "_Py_LibHacl_Hacl_Streaming_HMAC_malloc_" [(.var "kind"), (.var "key"), (.var "len"), (.unop .addr (.var "state"))]) (.seq (.ifElse (.binop .lt (.call "_hacl_convert_errno" [(.var "retcode")]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.ret (.var "state")))))) }

def c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_spec : Prop :=
  ∀ (h : CHeap) (a_kind : CVal) (a_key : CVal) (a_len : CVal),
    (((evalBinOp .lt (defaultCEnv "_hacl_convert_errno" [(defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_malloc_" [a_kind, a_key, a_len, (evalUnOp .addr (.int 0))] h).1] (defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_malloc_" [a_kind, a_key, a_len, (evalUnOp .addr (.int 0))] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_fn [a_kind, a_key, a_len] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_hacl_convert_errno" [(defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_malloc_" [a_kind, a_key, a_len, (evalUnOp .addr (.int 0))] h).1] (defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_malloc_" [a_kind, a_key, a_len, (evalUnOp .addr (.int 0))] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_fn [a_kind, a_key, a_len] h = (.int 0)))

theorem c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_thm : c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_spec := by unfold c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_spec c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:456-460` (`_hacl_hmac_state_update_once`). -/
def c_Modules_hmacmodule_c__hacl_hmac_state_update_once_L456_fn : CFunc :=
  { name := "_hacl_hmac_state_update_once"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 456
    lineEnd := 460
    params := ["state", "buf", "len"]
    body := (.ret (.call "_Py_LibHacl_Hacl_Streaming_HMAC_update" [(.var "state"), (.var "buf"), (.var "len")])) }

def c_Modules_hmacmodule_c__hacl_hmac_state_update_once_L456_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_buf : CVal) (a_len : CVal),
    callCFuncRet c_Modules_hmacmodule_c__hacl_hmac_state_update_once_L456_fn [a_state, a_buf, a_len] h = (defaultCEnv "_Py_LibHacl_Hacl_Streaming_HMAC_update" [a_state, a_buf, a_len] h).1

theorem c_Modules_hmacmodule_c__hacl_hmac_state_update_once_L456_thm : c_Modules_hmacmodule_c__hacl_hmac_state_update_once_L456_spec := by unfold c_Modules_hmacmodule_c__hacl_hmac_state_update_once_L456_spec c_Modules_hmacmodule_c__hacl_hmac_state_update_once_L456_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:543-550` (`find_hash_info_by_utf8name`). -/
def c_Modules_hmacmodule_c_find_hash_info_by_utf8name_L543_fn : CFunc :=
  { name := "find_hash_info_by_utf8name"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 543
    lineEnd := 550
    params := ["state", "name", "info"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_Py_hashtable_get" [(.field (.var "state") "hinfo_table"), (.var "name")])) (.ret (.binop .ne (.unop .deref (.var "info")) (.int 0))))) }

def c_Modules_hmacmodule_c_find_hash_info_by_utf8name_L543_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_name : CVal) (a_info : CVal),
    callCFuncRet c_Modules_hmacmodule_c_find_hash_info_by_utf8name_L543_fn [(.ptr o_state), a_name, a_info] h = (evalBinOp .ne (evalUnOp .deref a_info) (.int 0))

theorem c_Modules_hmacmodule_c_find_hash_info_by_utf8name_L543_thm : c_Modules_hmacmodule_c_find_hash_info_by_utf8name_L543_spec := by unfold c_Modules_hmacmodule_c_find_hash_info_by_utf8name_L543_spec c_Modules_hmacmodule_c_find_hash_info_by_utf8name_L543_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:613-625` (`find_hash_info_impl`). -/
def c_Modules_hmacmodule_c_find_hash_info_impl_L613_fn : CFunc :=
  { name := "find_hash_info_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 613
    lineEnd := 625
    params := ["state", "hash_info_ref", "info"]
    body := (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "hash_info_ref")]), (.binop .shl (.int 1) (.int 28))]) (.ret (.call "find_hash_info_by_name" [(.var "state"), (.var "hash_info_ref"), (.var "info")])) .nop) (.seq (.exprStmt (.int 0)) (.ret (.int 0)))) }

def c_Modules_hmacmodule_c_find_hash_info_impl_L613_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_hash_info_ref : CVal) (a_info : CVal),
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_hash_info_ref] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_hash_info_ref] h).2).1).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_find_hash_info_impl_L613_fn [a_state, a_hash_info_ref, a_info] h = (defaultCEnv "find_hash_info_by_name" [a_state, a_hash_info_ref, a_info] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_hash_info_ref] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_hash_info_ref] h).2).2).1)) ∧
    (((defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_hash_info_ref] h).1, (evalBinOp .shl (.int 1) (.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_hash_info_ref] h).2).1).truthy = false → (callCFuncRet c_Modules_hmacmodule_c_find_hash_info_impl_L613_fn [a_state, a_hash_info_ref, a_info] h = (.int 0)))

theorem c_Modules_hmacmodule_c_find_hash_info_impl_L613_thm : c_Modules_hmacmodule_c_find_hash_info_impl_L613_spec := by unfold c_Modules_hmacmodule_c_find_hash_info_impl_L613_spec c_Modules_hmacmodule_c_find_hash_info_impl_L613_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:634-650` (`find_hash_info`). -/
def c_Modules_hmacmodule_c_find_hash_info_L634_fn : CFunc :=
  { name := "find_hash_info"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 634
    lineEnd := 650
    params := ["state", "hash_info_ref"]
    body := (.seq (.assignLocal "info" (.int 0)) (.seq (.callAssign "rc" "find_hash_info_impl" [(.var "state"), (.var "hash_info_ref"), (.unop .addr (.var "info"))]) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "rc") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.field (.var "state") "unknown_hash_error"), (.str "unsupported hash algorithm %S"), (.var "hash_info_ref")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.var "info"))))))) }

def c_Modules_hmacmodule_c_find_hash_info_L634_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_hash_info_ref : CVal),
    (((evalBinOp .lt (defaultCEnv "find_hash_info_impl" [(.ptr o_state), a_hash_info_ref, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_find_hash_info_L634_fn [(.ptr o_state), a_hash_info_ref] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "find_hash_info_impl" [(.ptr o_state), a_hash_info_ref, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "find_hash_info_impl" [(.ptr o_state), a_hash_info_ref, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules_hmacmodule_c_find_hash_info_L634_fn [(.ptr o_state), a_hash_info_ref] h).exc.isSome = true ∧ callCFuncRet c_Modules_hmacmodule_c_find_hash_info_L634_fn [(.ptr o_state), a_hash_info_ref] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "find_hash_info_impl" [(.ptr o_state), a_hash_info_ref, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "find_hash_info_impl" [(.ptr o_state), a_hash_info_ref, (evalUnOp .addr (.int 0))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c_find_hash_info_L634_fn [(.ptr o_state), a_hash_info_ref] h = (.int 0)))

theorem c_Modules_hmacmodule_c_find_hash_info_L634_thm : c_Modules_hmacmodule_c_find_hash_info_L634_spec := by unfold c_Modules_hmacmodule_c_find_hash_info_L634_spec c_Modules_hmacmodule_c_find_hash_info_L634_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:654-661` (`has_uint32_t_buffer_length`). -/
def c_Modules_hmacmodule_c_has_uint32_t_buffer_length_L654_fn : CFunc :=
  { name := "has_uint32_t_buffer_length"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 654
    lineEnd := 661
    params := ["buffer"]
    body := (.ret (.binop .le (.field (.var "buffer") "len") (.int 4294967295))) }

def c_Modules_hmacmodule_c_has_uint32_t_buffer_length_L654_spec : Prop :=
  ∀ (h : CHeap) (o_buffer : Nat),
    callCFuncRet c_Modules_hmacmodule_c_has_uint32_t_buffer_length_L654_fn [(.ptr o_buffer)] h = (evalBinOp .le (h.fields o_buffer "len") (.int 4294967295))

theorem c_Modules_hmacmodule_c_has_uint32_t_buffer_length_L654_thm : c_Modules_hmacmodule_c_has_uint32_t_buffer_length_L654_spec := by unfold c_Modules_hmacmodule_c_has_uint32_t_buffer_length_L654_spec c_Modules_hmacmodule_c_has_uint32_t_buffer_length_L654_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:849-870` (`_hmac_HMAC_copy_impl`). -/
def c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_fn : CFunc :=
  { name := "_hmac_HMAC_copy_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 849
    lineEnd := 870
    params := ["self", "cls"]
    body := (.seq (.callAssign "copy" "hmac_new_object" [(.var "cls")]) (.seq (.ifElse (.binop .eq (.var "copy") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "hmac_copy_hinfo" [(.var "copy"), (.var "self")])) (.seq (.callAssign "rc" "hmac_copy_state" [(.var "copy"), (.var "self")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "copy")])) (.ret (.int 0))) .nop) (.ret (.var "copy"))))))))) }

def c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (((evalBinOp .eq (defaultCEnv "hmac_new_object" [a_cls] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_fn [(.ptr o_self), a_cls] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "hmac_new_object" [a_cls] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "hmac_copy_state" [(defaultCEnv "hmac_new_object" [a_cls] h).1, (.ptr o_self)] (defaultCEnv "hmac_copy_hinfo" [(defaultCEnv "hmac_new_object" [a_cls] h).1, (.ptr o_self)] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr ((defaultCEnv "hmac_new_object" [a_cls] h).2.fields o_self "mutex"))] (defaultCEnv "hmac_new_object" [a_cls] h).2).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_fn [(.ptr o_self), a_cls] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "hmac_new_object" [a_cls] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "hmac_copy_state" [(defaultCEnv "hmac_new_object" [a_cls] h).1, (.ptr o_self)] (defaultCEnv "hmac_copy_hinfo" [(defaultCEnv "hmac_new_object" [a_cls] h).1, (.ptr o_self)] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr ((defaultCEnv "hmac_new_object" [a_cls] h).2.fields o_self "mutex"))] (defaultCEnv "hmac_new_object" [a_cls] h).2).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_fn [(.ptr o_self), a_cls] h = (defaultCEnv "hmac_new_object" [a_cls] h).1))

theorem c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_thm : c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_spec := by unfold c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_spec c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:929-938` (`_hmac_HMAC_digest_impl`). -/
def c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_fn : CFunc :=
  { name := "_hmac_HMAC_digest_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 929
    lineEnd := 938
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "hmac_digest_compute_locked" [(.var "self"), (.var "digest")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyBytes_FromStringAndSize" [(.var "digest"), (.field (.var "self") "digest_size")])))) }

def c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (defaultCEnv "hmac_digest_compute_locked" [(.ptr o_self), .null] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "hmac_digest_compute_locked" [(.ptr o_self), .null] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_fn [(.ptr o_self)] h = (defaultCEnv "PyBytes_FromStringAndSize" [.null, ((defaultCEnv "hmac_digest_compute_locked" [(.ptr o_self), .null] h).2.fields o_self "digest_size")] (defaultCEnv "hmac_digest_compute_locked" [(.ptr o_self), .null] h).2).1))

theorem c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_thm : c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_spec := by unfold c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_spec c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:953-962` (`_hmac_HMAC_hexdigest_impl`). -/
def c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_fn : CFunc :=
  { name := "_hmac_HMAC_hexdigest_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 953
    lineEnd := 962
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .lt (.call "hmac_digest_compute_locked" [(.var "self"), (.var "digest")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "_Py_strhex" [(.var "digest"), (.field (.var "self") "digest_size")])))) }

def c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .lt (defaultCEnv "hmac_digest_compute_locked" [(.ptr o_self), .null] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_fn [(.ptr o_self)] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "hmac_digest_compute_locked" [(.ptr o_self), .null] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_fn [(.ptr o_self)] h = (defaultCEnv "_Py_strhex" [.null, ((defaultCEnv "hmac_digest_compute_locked" [(.ptr o_self), .null] h).2.fields o_self "digest_size")] (defaultCEnv "hmac_digest_compute_locked" [(.ptr o_self), .null] h).2).1))

theorem c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_thm : c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_spec := by unfold c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_spec c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:970-975` (`_hmac_HMAC_name_get_impl`). -/
def c_Modules_hmacmodule_c__hmac_HMAC_name_get_impl_L970_fn : CFunc :=
  { name := "_hmac_HMAC_name_get_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 970
    lineEnd := 975
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "PyUnicode_FromFormat" [(.str "hmac-%U"), (.field (.var "self") "name")]))) }

def c_Modules_hmacmodule_c__hmac_HMAC_name_get_impl_L970_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_name_get_impl_L970_fn [(.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "hmac-%U"), (h.fields o_self "name")] h).1

theorem c_Modules_hmacmodule_c__hmac_HMAC_name_get_impl_L970_thm : c_Modules_hmacmodule_c__hmac_HMAC_name_get_impl_L970_spec := by unfold c_Modules_hmacmodule_c__hmac_HMAC_name_get_impl_L970_spec c_Modules_hmacmodule_c__hmac_HMAC_name_get_impl_L970_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:983-987` (`_hmac_HMAC_block_size_get_impl`). -/
def c_Modules_hmacmodule_c__hmac_HMAC_block_size_get_impl_L983_fn : CFunc :=
  { name := "_hmac_HMAC_block_size_get_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 983
    lineEnd := 987
    params := ["self"]
    body := (.ret (.call "PyLong_FromUInt32" [(.field (.var "self") "block_size")])) }

def c_Modules_hmacmodule_c__hmac_HMAC_block_size_get_impl_L983_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_block_size_get_impl_L983_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromUInt32" [(h.fields o_self "block_size")] h).1

theorem c_Modules_hmacmodule_c__hmac_HMAC_block_size_get_impl_L983_thm : c_Modules_hmacmodule_c__hmac_HMAC_block_size_get_impl_L983_spec := by unfold c_Modules_hmacmodule_c__hmac_HMAC_block_size_get_impl_L983_spec c_Modules_hmacmodule_c__hmac_HMAC_block_size_get_impl_L983_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:995-999` (`_hmac_HMAC_digest_size_get_impl`). -/
def c_Modules_hmacmodule_c__hmac_HMAC_digest_size_get_impl_L995_fn : CFunc :=
  { name := "_hmac_HMAC_digest_size_get_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 995
    lineEnd := 999
    params := ["self"]
    body := (.ret (.call "PyLong_FromUInt32" [(.field (.var "self") "digest_size")])) }

def c_Modules_hmacmodule_c__hmac_HMAC_digest_size_get_impl_L995_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_hmacmodule_c__hmac_HMAC_digest_size_get_impl_L995_fn [(.ptr o_self)] h = (defaultCEnv "PyLong_FromUInt32" [(h.fields o_self "digest_size")] h).1

theorem c_Modules_hmacmodule_c__hmac_HMAC_digest_size_get_impl_L995_thm : c_Modules_hmacmodule_c__hmac_HMAC_digest_size_get_impl_L995_spec := by unfold c_Modules_hmacmodule_c__hmac_HMAC_digest_size_get_impl_L995_spec c_Modules_hmacmodule_c__hmac_HMAC_digest_size_get_impl_L995_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:1002-1007` (`HMACObject_repr`). -/
def c_Modules_hmacmodule_c_HMACObject_repr_L1002_fn : CFunc :=
  { name := "HMACObject_repr"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1002
    lineEnd := 1007
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "PyUnicode_FromFormat" [(.str "<%U HMAC object @ %p>"), (.field (.var "self") "name"), (.var "self")])))) }

def c_Modules_hmacmodule_c_HMACObject_repr_L1002_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Modules_hmacmodule_c_HMACObject_repr_L1002_fn [(.ptr o_op)] h = (defaultCEnv "PyUnicode_FromFormat" [(.str "<%U HMAC object @ %p>"), (h.fields o_op "name"), (.ptr o_op)] h).1

theorem c_Modules_hmacmodule_c_HMACObject_repr_L1002_thm : c_Modules_hmacmodule_c_HMACObject_repr_L1002_spec := by unfold c_Modules_hmacmodule_c_HMACObject_repr_L1002_spec c_Modules_hmacmodule_c_HMACObject_repr_L1002_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:1073-1084` (`_hmac_compute_digest_impl`). -/
def c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_fn : CFunc :=
  { name := "_hmac_compute_digest_impl"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1073
    lineEnd := 1084
    params := ["module", "key", "msg", "digest"]
    body := (.seq (.callAssign "state" "get_hmacmodule_state" [(.var "module")]) (.seq (.callAssign "info" "find_hash_info" [(.var "state"), (.var "digest")]) (.seq (.ifElse (.binop .eq (.var "info") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "compute_py" [(.var "module"), (.var "key"), (.var "msg")])))))) }

def c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (a_msg : CVal) (a_digest : CVal),
    (((evalBinOp .eq (defaultCEnv "find_hash_info" [(defaultCEnv "get_hmacmodule_state" [a_module] h).1, a_digest] (defaultCEnv "get_hmacmodule_state" [a_module] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_fn [a_module, a_key, a_msg, a_digest] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "find_hash_info" [(defaultCEnv "get_hmacmodule_state" [a_module] h).1, a_digest] (defaultCEnv "get_hmacmodule_state" [a_module] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_fn [a_module, a_key, a_msg, a_digest] h = (defaultCEnv "compute_py" [a_module, a_key, a_msg] (defaultCEnv "find_hash_info" [(defaultCEnv "get_hmacmodule_state" [a_module] h).1, a_digest] (defaultCEnv "get_hmacmodule_state" [a_module] h).2).2).1))

theorem c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_thm : c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_spec := by unfold c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_spec c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:1362-1365` (`py_hmac_hinfo_ht_hash`). -/
def c_Modules_hmacmodule_c_py_hmac_hinfo_ht_hash_L1362_fn : CFunc :=
  { name := "py_hmac_hinfo_ht_hash"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1362
    lineEnd := 1365
    params := ["name"]
    body := (.ret (.call "Py_HashBuffer" [(.var "name"), (.call "strlen" [(.var "name")])])) }

def c_Modules_hmacmodule_c_py_hmac_hinfo_ht_hash_L1362_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    callCFuncRet c_Modules_hmacmodule_c_py_hmac_hinfo_ht_hash_L1362_fn [a_name] h = (defaultCEnv "Py_HashBuffer" [a_name, (defaultCEnv "strlen" [a_name] h).1] (defaultCEnv "strlen" [a_name] h).2).1

theorem c_Modules_hmacmodule_c_py_hmac_hinfo_ht_hash_L1362_thm : c_Modules_hmacmodule_c_py_hmac_hinfo_ht_hash_L1362_spec := by unfold c_Modules_hmacmodule_c_py_hmac_hinfo_ht_hash_L1362_spec c_Modules_hmacmodule_c_py_hmac_hinfo_ht_hash_L1362_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:1368-1371` (`py_hmac_hinfo_ht_comp`). -/
def c_Modules_hmacmodule_c_py_hmac_hinfo_ht_comp_L1368_fn : CFunc :=
  { name := "py_hmac_hinfo_ht_comp"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1368
    lineEnd := 1371
    params := ["a", "b"]
    body := (.ret (.binop .eq (.call "strcmp" [(.var "a"), (.var "b")]) (.int 0))) }

def c_Modules_hmacmodule_c_py_hmac_hinfo_ht_comp_L1368_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal),
    callCFuncRet c_Modules_hmacmodule_c_py_hmac_hinfo_ht_comp_L1368_fn [a_a, a_b] h = (evalBinOp .eq (defaultCEnv "strcmp" [a_a, a_b] h).1 (.int 0))

theorem c_Modules_hmacmodule_c_py_hmac_hinfo_ht_comp_L1368_thm : c_Modules_hmacmodule_c_py_hmac_hinfo_ht_comp_L1368_spec := by unfold c_Modules_hmacmodule_c_py_hmac_hinfo_ht_comp_L1368_spec c_Modules_hmacmodule_c_py_hmac_hinfo_ht_comp_L1368_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:1396-1407` (`py_hmac_hinfo_ht_add`). -/
def c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_fn : CFunc :=
  { name := "py_hmac_hinfo_ht_add"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1396
    lineEnd := 1407
    params := ["table", "key", "info"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "key") (.int 0)) (.binop .ne (.call "_Py_hashtable_get_entry" [(.var "table"), (.var "key")]) (.int 0))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_Py_hashtable_set" [(.var "table"), (.var "key"), (.var "info")]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 1)))) }

def c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_spec : Prop :=
  ∀ (h : CHeap) (a_table : CVal) (a_key : CVal) (a_info : CVal),
    (((evalBinOp .or (evalBinOp .eq a_key (.int 0)) (evalBinOp .ne (defaultCEnv "_Py_hashtable_get_entry" [a_table, a_key] h).1 (.int 0)))).truthy = true → (callCFuncRet c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_fn [a_table, a_key, a_info] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_key (.int 0)) (evalBinOp .ne (defaultCEnv "_Py_hashtable_get_entry" [a_table, a_key] h).1 (.int 0)))).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_hashtable_set" [a_table, a_key, a_info] (defaultCEnv "_Py_hashtable_get_entry" [a_table, a_key] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_fn [a_table, a_key, a_info] h).exc.isSome = true ∧ callCFuncRet c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_fn [a_table, a_key, a_info] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .or (evalBinOp .eq a_key (.int 0)) (evalBinOp .ne (defaultCEnv "_Py_hashtable_get_entry" [a_table, a_key] h).1 (.int 0)))).truthy = false → ((evalBinOp .lt (defaultCEnv "_Py_hashtable_set" [a_table, a_key, a_info] (defaultCEnv "_Py_hashtable_get_entry" [a_table, a_key] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_fn [a_table, a_key, a_info] h = (.int 1)))

theorem c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_thm : c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_spec := by unfold c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_spec c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_fn; c_wp

/-- Mirror of `Modules/hmacmodule.c:1683-1686` (`hmacmodule_free`). -/
def c_Modules_hmacmodule_c_hmacmodule_free_L1683_fn : CFunc :=
  { name := "hmacmodule_free"
    pyFile := "Modules/hmacmodule.c"
    lineStart := 1683
    lineEnd := 1686
    params := ["mod"]
    body := (.exprStmt (.call "hmacmodule_clear" [(.var "mod")])) }

def c_Modules_hmacmodule_c_hmacmodule_free_L1683_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_free_L1683_fn [a_mod] h).fields = ((defaultCEnv "hmacmodule_clear" [a_mod] h).2).fields ∧
    (callCFuncHeap c_Modules_hmacmodule_c_hmacmodule_free_L1683_fn [a_mod] h).exc = ((defaultCEnv "hmacmodule_clear" [a_mod] h).2).exc

theorem c_Modules_hmacmodule_c_hmacmodule_free_L1683_thm : c_Modules_hmacmodule_c_hmacmodule_free_L1683_spec := by unfold c_Modules_hmacmodule_c_hmacmodule_free_L1683_spec c_Modules_hmacmodule_c_hmacmodule_free_L1683_fn; c_wp

/-- Mirror of `Objects/object.c:1151-1156` (`PyObject_HashNotImplemented`). -/
def c_Objects_object_c_PyObject_HashNotImplemented_L1151_fn : CFunc :=
  { name := "PyObject_HashNotImplemented"
    pyFile := "Objects/object.c"
    lineStart := 1151
    lineEnd := 1156
    params := ["v"]
    body := (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unhashable type: '%.200s'"), (.field (.call "_Py_TYPE_impl" [(.var "v")]) "tp_name")])) (.ret (.unop .neg (.int 1)))) }

def c_Objects_object_c_PyObject_HashNotImplemented_L1151_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (callCFuncHeap c_Objects_object_c_PyObject_HashNotImplemented_L1151_fn [a_v] h).exc.isSome = true ∧
    callCFuncRet c_Objects_object_c_PyObject_HashNotImplemented_L1151_fn [a_v] h = (evalUnOp .neg (.int 1))

theorem c_Objects_object_c_PyObject_HashNotImplemented_L1151_thm : c_Objects_object_c_PyObject_HashNotImplemented_L1151_spec := by unfold c_Objects_object_c_PyObject_HashNotImplemented_L1151_spec c_Objects_object_c_PyObject_HashNotImplemented_L1151_fn; c_wp

/-- Mirror of `Objects/object.c:1195-1201` (`PyObject_HasAttrStringWithError`). -/
def c_Objects_object_c_PyObject_HasAttrStringWithError_L1195_fn : CFunc :=
  { name := "PyObject_HasAttrStringWithError"
    pyFile := "Objects/object.c"
    lineStart := 1195
    lineEnd := 1201
    params := ["obj", "name"]
    body := (.seq (.callAssign "rc" "PyObject_GetOptionalAttrString" [(.var "obj"), (.var "name"), (.unop .addr (.var "res"))]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "res")])) (.ret (.var "rc")))) }

def c_Objects_object_c_PyObject_HasAttrStringWithError_L1195_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal),
    callCFuncRet c_Objects_object_c_PyObject_HasAttrStringWithError_L1195_fn [a_obj, a_name] h = (defaultCEnv "PyObject_GetOptionalAttrString" [a_obj, a_name, (evalUnOp .addr .null)] h).1

theorem c_Objects_object_c_PyObject_HasAttrStringWithError_L1195_thm : c_Objects_object_c_PyObject_HasAttrStringWithError_L1195_spec := by unfold c_Objects_object_c_PyObject_HasAttrStringWithError_L1195_spec c_Objects_object_c_PyObject_HasAttrStringWithError_L1195_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-interpretersmodule-c-is-running-main-L65"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["is_running_main"]
    statement := "is_running_main satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpretersmodule.c:65-79"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_is_running_main_L65_spec
    thm := some ``c_Modules__interpretersmodule_c_is_running_main_L65_thm },
  { id := "c-wp-Modules-interpretersmodule-c-is-notshareable-raised-L83"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["is_notshareable_raised"]
    statement := "is_notshareable_raised satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpretersmodule.c:83-87"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_is_notshareable_raised_L83_spec
    thm := some ``c_Modules__interpretersmodule_c_is_notshareable_raised_L83_thm },
  { id := "c-wp-Modules-interpretersmodule-c-unwrap-not-shareable-L90"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["unwrap_not_shareable"]
    statement := "unwrap_not_shareable satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:90-95"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_spec
    thm := some ``c_Modules__interpretersmodule_c_unwrap_not_shareable_L90_thm },
  { id := "c-wp-Modules-interpretersmodule-c-xibufferview-from-buffer-L141"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["xibufferview_from_buffer"]
    statement := "xibufferview_from_buffer satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpretersmodule.c:141-164"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_spec
    thm := some ``c_Modules__interpretersmodule_c_xibufferview_from_buffer_L141_thm },
  { id := "c-wp-Modules-interpretersmodule-c-xibufferview-getbuf-L200"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["xibufferview_getbuf"]
    statement := "xibufferview_getbuf satisfies its exact straight-line postcondition (4 clause(s))"
    source := "Modules/_interpretersmodule.c:200-211"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_spec
    thm := some ``c_Modules__interpretersmodule_c_xibufferview_getbuf_L200_thm },
  { id := "c-wp-Modules-interpretersmodule-c-pybuffer-shared-free-L266"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_pybuffer_shared_free"]
    statement := "_pybuffer_shared_free satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:266-273"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_spec
    thm := some ``c_Modules__interpretersmodule_c__pybuffer_shared_free_L266_thm },
  { id := "c-wp-Modules-interpretersmodule-c-get-module-state-L334"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["get_module_state"]
    statement := "get_module_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpretersmodule.c:334-340"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_get_module_state_L334_spec
    thm := some ``c_Modules__interpretersmodule_c_get_module_state_L334_thm },
  { id := "c-wp-Modules-interpretersmodule-c-get-current-module-state-L343"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_get_current_module_state"]
    statement := "_get_current_module_state satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpretersmodule.c:343-355"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__get_current_module_state_L343_spec
    thm := some ``c_Modules__interpretersmodule_c__get_current_module_state_L343_thm },
  { id := "c-wp-Modules-interpretersmodule-c-clear-module-state-L367"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["clear_module_state"]
    statement := "clear_module_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_interpretersmodule.c:367-373"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_clear_module_state_L367_spec
    thm := some ``c_Modules__interpretersmodule_c_clear_module_state_L367_thm },
  { id := "c-wp-Modules-interpretersmodule-c-get-current-xibufferview-type-L377"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_get_current_xibufferview_type"]
    statement := "_get_current_xibufferview_type satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:377-384"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_spec
    thm := some ``c_Modules__interpretersmodule_c__get_current_xibufferview_type_L377_thm },
  { id := "c-wp-Modules-interpretersmodule-c-run-script-L627"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_run_script"]
    statement := "_run_script satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_interpretersmodule.c:627-643"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__run_script_L627_spec
    thm := some ``c_Modules__interpretersmodule_c__run_script_L627_thm },
  { id := "c-wp-Modules-interpretersmodule-c-module-free-L1664"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["module_free"]
    statement := "module_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpretersmodule.c:1664-1669"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_module_free_L1664_spec
    thm := some ``c_Modules__interpretersmodule_c_module_free_L1664_thm },
  { id := "c-wp-Modules-hmacmodule-c-set-invalid-key-length-error-L55"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["set_invalid_key_length_error"]
    statement := "set_invalid_key_length_error satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:55-60"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_set_invalid_key_length_error_L55_spec
    thm := some ``c_Modules_hmacmodule_c_set_invalid_key_length_error_L55_thm },
  { id := "c-wp-Modules-hmacmodule-c-set-invalid-msg-length-error-L63"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["set_invalid_msg_length_error"]
    statement := "set_invalid_msg_length_error satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:63-68"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_set_invalid_msg_length_error_L63_spec
    thm := some ``c_Modules_hmacmodule_c_set_invalid_msg_length_error_L63_thm },
  { id := "c-wp-Modules-hmacmodule-c-get-hmacmodule-state-L267"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["get_hmacmodule_state"]
    statement := "get_hmacmodule_state satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:267-272"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_get_hmacmodule_state_L267_spec
    thm := some ``c_Modules_hmacmodule_c_get_hmacmodule_state_L267_thm },
  { id := "c-wp-Modules-hmacmodule-c-hacl-hmac-state-new-L426"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hacl_hmac_state_new"]
    statement := "_hacl_hmac_state_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:426-436"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_spec
    thm := some ``c_Modules_hmacmodule_c__hacl_hmac_state_new_L426_thm },
  { id := "c-wp-Modules-hmacmodule-c-hacl-hmac-state-update-once-L456"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hacl_hmac_state_update_once"]
    statement := "_hacl_hmac_state_update_once satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:456-460"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hacl_hmac_state_update_once_L456_spec
    thm := some ``c_Modules_hmacmodule_c__hacl_hmac_state_update_once_L456_thm },
  { id := "c-wp-Modules-hmacmodule-c-find-hash-info-by-utf8name-L543"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["find_hash_info_by_utf8name"]
    statement := "find_hash_info_by_utf8name satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:543-550"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_find_hash_info_by_utf8name_L543_spec
    thm := some ``c_Modules_hmacmodule_c_find_hash_info_by_utf8name_L543_thm },
  { id := "c-wp-Modules-hmacmodule-c-find-hash-info-impl-L613"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["find_hash_info_impl"]
    statement := "find_hash_info_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:613-625"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_find_hash_info_impl_L613_spec
    thm := some ``c_Modules_hmacmodule_c_find_hash_info_impl_L613_thm },
  { id := "c-wp-Modules-hmacmodule-c-find-hash-info-L634"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["find_hash_info"]
    statement := "find_hash_info satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/hmacmodule.c:634-650"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_find_hash_info_L634_spec
    thm := some ``c_Modules_hmacmodule_c_find_hash_info_L634_thm },
  { id := "c-wp-Modules-hmacmodule-c-has-uint32-t-buffer-length-L654"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["has_uint32_t_buffer_length"]
    statement := "has_uint32_t_buffer_length satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:654-661"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_has_uint32_t_buffer_length_L654_spec
    thm := some ``c_Modules_hmacmodule_c_has_uint32_t_buffer_length_L654_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-HMAC-copy-impl-L849"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_HMAC_copy_impl"]
    statement := "_hmac_HMAC_copy_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/hmacmodule.c:849-870"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_HMAC_copy_impl_L849_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-HMAC-digest-impl-L929"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_HMAC_digest_impl"]
    statement := "_hmac_HMAC_digest_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:929-938"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_HMAC_digest_impl_L929_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-HMAC-hexdigest-impl-L953"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_HMAC_hexdigest_impl"]
    statement := "_hmac_HMAC_hexdigest_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:953-962"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_HMAC_hexdigest_impl_L953_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-HMAC-name-get-impl-L970"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_HMAC_name_get_impl"]
    statement := "_hmac_HMAC_name_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:970-975"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_HMAC_name_get_impl_L970_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_HMAC_name_get_impl_L970_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-HMAC-block-size-get-impl-L983"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_HMAC_block_size_get_impl"]
    statement := "_hmac_HMAC_block_size_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:983-987"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_HMAC_block_size_get_impl_L983_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_HMAC_block_size_get_impl_L983_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-HMAC-digest-size-get-impl-L995"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_HMAC_digest_size_get_impl"]
    statement := "_hmac_HMAC_digest_size_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:995-999"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_HMAC_digest_size_get_impl_L995_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_HMAC_digest_size_get_impl_L995_thm },
  { id := "c-wp-Modules-hmacmodule-c-HMACObject-repr-L1002"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["HMACObject_repr"]
    statement := "HMACObject_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:1002-1007"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_HMACObject_repr_L1002_spec
    thm := some ``c_Modules_hmacmodule_c_HMACObject_repr_L1002_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmac-compute-digest-impl-L1073"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["_hmac_compute_digest_impl"]
    statement := "_hmac_compute_digest_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/hmacmodule.c:1073-1084"
    status := .proven
    prop := ``c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_spec
    thm := some ``c_Modules_hmacmodule_c__hmac_compute_digest_impl_L1073_thm },
  { id := "c-wp-Modules-hmacmodule-c-py-hmac-hinfo-ht-hash-L1362"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["py_hmac_hinfo_ht_hash"]
    statement := "py_hmac_hinfo_ht_hash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:1362-1365"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_py_hmac_hinfo_ht_hash_L1362_spec
    thm := some ``c_Modules_hmacmodule_c_py_hmac_hinfo_ht_hash_L1362_thm },
  { id := "c-wp-Modules-hmacmodule-c-py-hmac-hinfo-ht-comp-L1368"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["py_hmac_hinfo_ht_comp"]
    statement := "py_hmac_hinfo_ht_comp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/hmacmodule.c:1368-1371"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_py_hmac_hinfo_ht_comp_L1368_spec
    thm := some ``c_Modules_hmacmodule_c_py_hmac_hinfo_ht_comp_L1368_thm },
  { id := "c-wp-Modules-hmacmodule-c-py-hmac-hinfo-ht-add-L1396"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["py_hmac_hinfo_ht_add"]
    statement := "py_hmac_hinfo_ht_add satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/hmacmodule.c:1396-1407"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_spec
    thm := some ``c_Modules_hmacmodule_c_py_hmac_hinfo_ht_add_L1396_thm },
  { id := "c-wp-Modules-hmacmodule-c-hmacmodule-free-L1683"
    pyFile := "Modules/hmacmodule.c"
    pyFns := ["hmacmodule_free"]
    statement := "hmacmodule_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/hmacmodule.c:1683-1686"
    status := .proven
    prop := ``c_Modules_hmacmodule_c_hmacmodule_free_L1683_spec
    thm := some ``c_Modules_hmacmodule_c_hmacmodule_free_L1683_thm },
  { id := "c-wp-Objects-object-c-PyObject-HashNotImplemented-L1151"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_HashNotImplemented"]
    statement := "PyObject_HashNotImplemented satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/object.c:1151-1156"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_HashNotImplemented_L1151_spec
    thm := some ``c_Objects_object_c_PyObject_HashNotImplemented_L1151_thm },
  { id := "c-wp-Objects-object-c-PyObject-HasAttrStringWithError-L1195"
    pyFile := "Objects/object.c"
    pyFns := ["PyObject_HasAttrStringWithError"]
    statement := "PyObject_HasAttrStringWithError satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/object.c:1195-1201"
    status := .proven
    prop := ``c_Objects_object_c_PyObject_HasAttrStringWithError_L1195_spec
    thm := some ``c_Objects_object_c_PyObject_HasAttrStringWithError_L1195_thm }
]

end PyLean.CWP.CWave7f
