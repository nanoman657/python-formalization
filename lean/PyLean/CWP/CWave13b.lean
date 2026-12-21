import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave13b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/sysmodule.c:2425-2432` (`sys_deactivate_stack_trampoline_impl`). -/
def c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_fn : CFunc :=
  { name := "sys_deactivate_stack_trampoline_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2425
    lineEnd := 2432
    params := ["module"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyPerfTrampoline_Init" [(.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyPerfTrampoline_Init" [(.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_fn [a_module] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyPerfTrampoline_Init" [(.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_fn [a_module] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_thm : c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_spec := by unfold c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_spec c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2441-2450` (`sys_is_stack_trampoline_active_impl`). -/
def c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_fn : CFunc :=
  { name := "sys_is_stack_trampoline_active_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2441
    lineEnd := 2450
    params := ["module"]
    body := (.seq (.ifElse (.call "_PyIsPerfTrampolineActive" []) (.ret (.unop .addr (.bool true))) .nop) (.ret (.unop .addr (.bool false)))) }

def c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((defaultCEnv "_PyIsPerfTrampolineActive" [] h).1).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_fn [a_module] h = (evalUnOp .addr (.bool true)))) ∧
    (((defaultCEnv "_PyIsPerfTrampolineActive" [] h).1).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_fn [a_module] h = (evalUnOp .addr (.bool false))))

theorem c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_thm : c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_spec := by unfold c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_spec c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2460-2469` (`sys_is_remote_debug_enabled_impl`). -/
def c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_fn : CFunc :=
  { name := "sys_is_remote_debug_enabled_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2460
    lineEnd := 2469
    params := ["module"]
    body := (.seq (.callAssign "config" "_Py_GetConfig" []) (.ret (.call "PyBool_FromLong" [(.field (.var "config") "remote_debug")]))) }

def c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_fn [a_module] h = (defaultCEnv "PyBool_FromLong" [(match (defaultCEnv "_Py_GetConfig" [] h).1 with | CVal.ptr o => (defaultCEnv "_Py_GetConfig" [] h).2.fields o "remote_debug" | v => CVal.opaque "field:remote_debug" [v])] (defaultCEnv "_Py_GetConfig" [] h).2).1

theorem c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_thm : c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_spec := by unfold c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_spec c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2638-2643` (`sys__get_cpu_count_config_impl`). -/
def c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_fn : CFunc :=
  { name := "sys__get_cpu_count_config_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2638
    lineEnd := 2643
    params := ["module"]
    body := (.seq (.callAssign "config" "_Py_GetConfig" []) (.ret (.field (.var "config") "cpu_count"))) }

def c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_fn [a_module] h = (match (defaultCEnv "_Py_GetConfig" [] h).1 with | CVal.ptr o => (defaultCEnv "_Py_GetConfig" [] h).2.fields o "cpu_count" | v => CVal.opaque "field:cpu_count" [v])

theorem c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_thm : c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_spec := by unfold c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_spec c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2652-2658` (`sys__baserepl_impl`). -/
def c_Python_sysmodule_c_sys__baserepl_impl_L2652_fn : CFunc :=
  { name := "sys__baserepl_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2652
    lineEnd := 2658
    params := ["module"]
    body := (.seq (.assignLocal "cf" (.opaque "compound_lit" [])) (.seq (.exprStmt (.call "PyRun_AnyFileExFlags" [(.var "stdin"), (.str "<stdin>"), (.int 0), (.unop .addr (.var "cf"))])) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Python_sysmodule_c_sys__baserepl_impl_L2652_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__baserepl_impl_L2652_fn [a_module] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Python_sysmodule_c_sys__baserepl_impl_L2652_thm : c_Python_sysmodule_c_sys__baserepl_impl_L2652_spec := by unfold c_Python_sysmodule_c_sys__baserepl_impl_L2652_spec c_Python_sysmodule_c_sys__baserepl_impl_L2652_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2668-2676` (`sys__is_gil_enabled_impl`). -/
def c_Python_sysmodule_c_sys__is_gil_enabled_impl_L2668_fn : CFunc :=
  { name := "sys__is_gil_enabled_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2668
    lineEnd := 2676
    params := ["module"]
    body := (.ret (.int 1)) }

def c_Python_sysmodule_c_sys__is_gil_enabled_impl_L2668_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys__is_gil_enabled_impl_L2668_fn [a_module] h = (.int 1)

theorem c_Python_sysmodule_c_sys__is_gil_enabled_impl_L2668_thm : c_Python_sysmodule_c_sys__is_gil_enabled_impl_L2668_spec := by unfold c_Python_sysmodule_c_sys__is_gil_enabled_impl_L2668_spec c_Python_sysmodule_c_sys__is_gil_enabled_impl_L2668_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2812-2820` (`sys_set_lazy_imports_filter_impl`). -/
def c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_fn : CFunc :=
  { name := "sys_set_lazy_imports_filter_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2812
    lineEnd := 2820
    params := ["module", "filter"]
    body := (.seq (.ifElse (.binop .lt (.call "PyImport_SetLazyImportsFilter" [(.var "filter")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_filter : CVal),
    (((evalBinOp .lt (defaultCEnv "PyImport_SetLazyImportsFilter" [a_filter] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_fn [a_module, a_filter] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyImport_SetLazyImportsFilter" [a_filter] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_fn [a_module, a_filter] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_thm : c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_spec := by unfold c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_spec c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2831-2840` (`sys_get_lazy_imports_filter_impl`). -/
def c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_fn : CFunc :=
  { name := "sys_get_lazy_imports_filter_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2831
    lineEnd := 2840
    params := ["module"]
    body := (.seq (.callAssign "filter" "PyImport_GetLazyImportsFilter" []) (.seq (.ifElse (.binop .eq (.var "filter") (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.unop .addr (.opaque "Py_None" [])))) .nop) (.ret (.var "filter")))) }

def c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "PyImport_GetLazyImportsFilter" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_fn [a_module] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_GetLazyImportsFilter" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_fn [a_module] h = (defaultCEnv "PyImport_GetLazyImportsFilter" [] h).1))

theorem c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_thm : c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_spec := by unfold c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_spec c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_fn; c_wp

/-- Mirror of `Python/sysmodule.c:2995-3011` (`list_builtin_module_names`). -/
def c_Python_sysmodule_c_list_builtin_module_names_L2995_fn : CFunc :=
  { name := "list_builtin_module_names"
    pyFile := "Python/sysmodule.c"
    lineStart := 2995
    lineEnd := 3011
    params := []
    body := (.seq (.callAssign "list" "_PyImport_GetBuiltinModuleNames" []) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.call "PyList_Sort" [(.var "list")]) (.int 0)) .nop .nop) (.seq (.callAssign "tuple" "PyList_AsTuple" [(.var "list")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.seq (.ret (.var "tuple")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.ret (.int 0))))))))) }

def c_Python_sysmodule_c_list_builtin_module_names_L2995_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_list_builtin_module_names_L2995_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).1 (.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyList_Sort" [(defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).1] (defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_list_builtin_module_names_L2995_fn [] h = (defaultCEnv "PyList_AsTuple" [(defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).1] (defaultCEnv "PyList_Sort" [(defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).1] (defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).2).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).1 (.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "PyList_Sort" [(defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).1] (defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_list_builtin_module_names_L2995_fn [] h = (defaultCEnv "PyList_AsTuple" [(defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).1] (defaultCEnv "PyList_Sort" [(defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).1] (defaultCEnv "_PyImport_GetBuiltinModuleNames" [] h).2).2).1))

theorem c_Python_sysmodule_c_list_builtin_module_names_L2995_thm : c_Python_sysmodule_c_list_builtin_module_names_L2995_spec := by unfold c_Python_sysmodule_c_list_builtin_module_names_L2995_spec c_Python_sysmodule_c_list_builtin_module_names_L2995_fn; c_wp

/-- Mirror of `Python/sysmodule.c:3209-3222` (`_PySys_AddWarnOptionWithError`). -/
def c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_fn : CFunc :=
  { name := "_PySys_AddWarnOptionWithError"
    pyFile := "Python/sysmodule.c"
    lineStart := 3209
    lineEnd := 3222
    params := ["tstate", "option"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "warnoptions" "get_warnoptions" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "warnoptions") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.call "PyList_Append" [(.var "warnoptions"), (.var "option")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "warnoptions")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "warnoptions")])) (.ret (.int 0))))))) }

def c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_option : CVal),
    (((evalBinOp .eq (defaultCEnv "get_warnoptions" [a_tstate] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_fn [a_tstate, a_option] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "get_warnoptions" [a_tstate] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyList_Append" [(defaultCEnv "get_warnoptions" [a_tstate] h).1, a_option] (defaultCEnv "get_warnoptions" [a_tstate] h).2).1).truthy = true → (callCFuncRet c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_fn [a_tstate, a_option] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "get_warnoptions" [a_tstate] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyList_Append" [(defaultCEnv "get_warnoptions" [a_tstate] h).1, a_option] (defaultCEnv "get_warnoptions" [a_tstate] h).2).1).truthy = false → (callCFuncRet c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_fn [a_tstate, a_option] h = (.int 0)))

theorem c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_thm : c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_spec := by unfold c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_spec c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_fn; c_wp

/-- Mirror of `Python/sysmodule.c:3225-3235` (`PySys_AddWarnOptionUnicode`). -/
def c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_fn : CFunc :=
  { name := "PySys_AddWarnOptionUnicode"
    pyFile := "Python/sysmodule.c"
    lineStart := 3225
    lineEnd := 3235
    params := ["option"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (.var "tstate")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .lt (.call "_PySys_AddWarnOptionWithError" [(.var "tstate"), (.var "option")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop)))) }

def c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_spec : Prop :=
  ∀ (h : CHeap) (a_option : CVal),
    (((evalBinOp .lt (defaultCEnv "_PySys_AddWarnOptionWithError" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_option] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_fn [a_option] h).fields = ((defaultCEnv "_PyErr_Clear" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PySys_AddWarnOptionWithError" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_option] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_fn [a_option] h).exc = ((defaultCEnv "_PyErr_Clear" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PySys_AddWarnOptionWithError" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_option] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).exc)) ∧
    (((evalBinOp .lt (defaultCEnv "_PySys_AddWarnOptionWithError" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_option] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_fn [a_option] h).fields = ((defaultCEnv "_PySys_AddWarnOptionWithError" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_option] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_fn [a_option] h).exc = ((defaultCEnv "_PySys_AddWarnOptionWithError" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_option] (defaultCEnv "_Py_EnsureFuncTstateNotNULL" [(.str "__func__"), (defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).exc))

theorem c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_thm : c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_spec := by unfold c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_spec c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_fn; c_wp

/-- Mirror of `Python/sysmodule.c:3238-3255` (`PySys_AddWarnOption`). -/
def c_Python_sysmodule_c_PySys_AddWarnOption_L3238_fn : CFunc :=
  { name := "PySys_AddWarnOption"
    pyFile := "Python/sysmodule.c"
    lineStart := 3238
    lineEnd := 3255
    params := ["s"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.seq (.exprStmt (.call "_append_preinit_entry" [(.unop .addr (.var "_preinit_warnoptions")), (.var "s")])) (.ret .void)) .nop) (.seq (.callAssign "unicode" "PyUnicode_FromWideChar" [(.var "s"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "unicode") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "PySys_AddWarnOptionUnicode" [(.var "unicode")])) (.exprStmt (.call "Py_DECREF" [(.var "unicode")]))))))) }

def c_Python_sysmodule_c_PySys_AddWarnOption_L3238_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_PySys_AddWarnOption_L3238_fn [a_s] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (.int 1))] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_PySys_AddWarnOption_L3238_fn [a_s] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (.int 1))] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_PySys_AddWarnOption_L3238_fn [a_s] h).fields = ((defaultCEnv "Py_DECREF" [(defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (.int 1))] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "PySys_AddWarnOptionUnicode" [(defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (.int 1))] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (.int 1))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_PySys_AddWarnOption_L3238_fn [a_s] h).exc = ((defaultCEnv "Py_DECREF" [(defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (.int 1))] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "PySys_AddWarnOptionUnicode" [(defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (.int 1))] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (.int 1))] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).2).exc))

theorem c_Python_sysmodule_c_PySys_AddWarnOption_L3238_thm : c_Python_sysmodule_c_PySys_AddWarnOption_L3238_spec := by unfold c_Python_sysmodule_c_PySys_AddWarnOption_L3238_spec c_Python_sysmodule_c_PySys_AddWarnOption_L3238_fn; c_wp

/-- Mirror of `Python/sysmodule.c:3348-3360` (`PySys_AddXOption`). -/
def c_Python_sysmodule_c_PySys_AddXOption_L3348_fn : CFunc :=
  { name := "PySys_AddXOption"
    pyFile := "Python/sysmodule.c"
    lineStart := 3348
    lineEnd := 3360
    params := ["s"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.seq (.exprStmt (.call "_append_preinit_entry" [(.unop .addr (.var "_preinit_xoptions")), (.var "s")])) (.ret .void)) .nop) (.ifElse (.binop .lt (.call "_PySys_AddXOptionWithError" [(.var "s")]) (.int 0)) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop))) }

def c_Python_sysmodule_c_PySys_AddXOption_L3348_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_PySys_AddXOption_L3348_fn [a_s] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PySys_AddXOptionWithError" [a_s] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_AddXOption_L3348_fn [a_s] h).fields = ((defaultCEnv "_PyErr_Clear" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PySys_AddXOptionWithError" [a_s] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_PySys_AddXOption_L3348_fn [a_s] h).exc = ((defaultCEnv "_PyErr_Clear" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PySys_AddXOptionWithError" [a_s] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).exc)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyThreadState_GET" [] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PySys_AddXOptionWithError" [a_s] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_PySys_AddXOption_L3348_fn [a_s] h).fields = ((defaultCEnv "_PySys_AddXOptionWithError" [a_s] (defaultCEnv "_PyThreadState_GET" [] h).2).2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_PySys_AddXOption_L3348_fn [a_s] h).exc = ((defaultCEnv "_PySys_AddXOptionWithError" [a_s] (defaultCEnv "_PyThreadState_GET" [] h).2).2).exc))

theorem c_Python_sysmodule_c_PySys_AddXOption_L3348_thm : c_Python_sysmodule_c_PySys_AddXOption_L3348_spec := by unfold c_Python_sysmodule_c_PySys_AddXOption_L3348_spec c_Python_sysmodule_c_PySys_AddXOption_L3348_fn; c_wp

/-- Mirror of `Python/sysmodule.c:3363-3369` (`PySys_GetXOptions`). -/
def c_Python_sysmodule_c_PySys_GetXOptions_L3363_fn : CFunc :=
  { name := "PySys_GetXOptions"
    pyFile := "Python/sysmodule.c"
    lineStart := 3363
    lineEnd := 3369
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "opts" "get_xoptions" [(.var "tstate")]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "opts")])) (.ret (.var "opts"))))) }

def c_Python_sysmodule_c_PySys_GetXOptions_L3363_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_sysmodule_c_PySys_GetXOptions_L3363_fn [] h = (defaultCEnv "get_xoptions" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_sysmodule_c_PySys_GetXOptions_L3363_thm : c_Python_sysmodule_c_PySys_GetXOptions_L3363_spec := by unfold c_Python_sysmodule_c_PySys_GetXOptions_L3363_spec c_Python_sysmodule_c_PySys_GetXOptions_L3363_fn; c_wp

/-- Mirror of `Python/sysmodule.c:3521-3528` (`sys_set_flag`). -/
def c_Python_sysmodule_c_sys_set_flag_L3521_fn : CFunc :=
  { name := "sys_set_flag"
    pyFile := "Python/sysmodule.c"
    lineStart := 3521
    lineEnd := 3528
    params := ["flags", "pos", "value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "old_value" "PyStructSequence_GetItem" [(.var "flags"), (.var "pos")]) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "flags"), (.var "pos"), (.call "_Py_NewRef" [(.var "value")])])) (.exprStmt (.call "Py_XDECREF" [(.var "old_value")]))))) }

def c_Python_sysmodule_c_sys_set_flag_L3521_spec : Prop :=
  ∀ (h : CHeap) (a_flags : CVal) (a_pos : CVal) (a_value : CVal),
    (callCFuncHeap c_Python_sysmodule_c_sys_set_flag_L3521_fn [a_flags, a_pos, a_value] h).fields = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyStructSequence_GetItem" [a_flags, a_pos] h).1] (defaultCEnv "PyStructSequence_SetItem" [a_flags, a_pos, (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "PyStructSequence_GetItem" [a_flags, a_pos] h).2).1] (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "PyStructSequence_GetItem" [a_flags, a_pos] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Python_sysmodule_c_sys_set_flag_L3521_fn [a_flags, a_pos, a_value] h).exc = ((defaultCEnv "Py_XDECREF" [(defaultCEnv "PyStructSequence_GetItem" [a_flags, a_pos] h).1] (defaultCEnv "PyStructSequence_SetItem" [a_flags, a_pos, (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "PyStructSequence_GetItem" [a_flags, a_pos] h).2).1] (defaultCEnv "_Py_NewRef" [a_value] (defaultCEnv "PyStructSequence_GetItem" [a_flags, a_pos] h).2).2).2).2).exc

theorem c_Python_sysmodule_c_sys_set_flag_L3521_thm : c_Python_sysmodule_c_sys_set_flag_L3521_spec := by unfold c_Python_sysmodule_c_sys_set_flag_L3521_spec c_Python_sysmodule_c_sys_set_flag_L3521_fn; c_wp

/-- Mirror of `Python/sysmodule.c:3571-3581` (`_PySys_SetFlagInt`). -/
def c_Python_sysmodule_c__PySys_SetFlagInt_L3571_fn : CFunc :=
  { name := "_PySys_SetFlagInt"
    pyFile := "Python/sysmodule.c"
    lineStart := 3571
    lineEnd := 3581
    params := ["pos", "value"]
    body := (.seq (.callAssign "obj" "PyLong_FromLong" [(.var "value")]) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "_PySys_SetFlagObj" [(.var "pos"), (.var "obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "res")))))) }

def c_Python_sysmodule_c__PySys_SetFlagInt_L3571_spec : Prop :=
  ∀ (h : CHeap) (a_pos : CVal) (a_value : CVal),
    (((evalBinOp .eq (defaultCEnv "PyLong_FromLong" [a_value] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c__PySys_SetFlagInt_L3571_fn [a_pos, a_value] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromLong" [a_value] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c__PySys_SetFlagInt_L3571_fn [a_pos, a_value] h = (defaultCEnv "_PySys_SetFlagObj" [a_pos, (defaultCEnv "PyLong_FromLong" [a_value] h).1] (defaultCEnv "PyLong_FromLong" [a_value] h).2).1))

theorem c_Python_sysmodule_c__PySys_SetFlagInt_L3571_thm : c_Python_sysmodule_c__PySys_SetFlagInt_L3571_spec := by unfold c_Python_sysmodule_c__PySys_SetFlagInt_L3571_spec c_Python_sysmodule_c__PySys_SetFlagInt_L3571_fn; c_wp

/-- Mirror of `Python/sysmodule.c:3641-3653` (`make_flags`). -/
def c_Python_sysmodule_c_make_flags_L3641_fn : CFunc :=
  { name := "make_flags"
    pyFile := "Python/sysmodule.c"
    lineStart := 3641
    lineEnd := 3653
    params := ["interp"]
    body := (.seq (.callAssign "flags" "PyStructSequence_New" [(.unop .addr (.var "FlagsType"))]) (.seq (.ifElse (.binop .eq (.var "flags") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "set_flags_from_config" [(.var "interp"), (.var "flags")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "flags")])) (.ret (.int 0))) .nop) (.ret (.var "flags"))))) }

def c_Python_sysmodule_c_make_flags_L3641_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (((evalBinOp .eq (defaultCEnv "PyStructSequence_New" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_make_flags_L3641_fn [a_interp] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyStructSequence_New" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "set_flags_from_config" [a_interp, (defaultCEnv "PyStructSequence_New" [(evalUnOp .addr .null)] h).1] (defaultCEnv "PyStructSequence_New" [(evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_make_flags_L3641_fn [a_interp] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyStructSequence_New" [(evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "set_flags_from_config" [a_interp, (defaultCEnv "PyStructSequence_New" [(evalUnOp .addr .null)] h).1] (defaultCEnv "PyStructSequence_New" [(evalUnOp .addr .null)] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_make_flags_L3641_fn [a_interp] h = (defaultCEnv "PyStructSequence_New" [(evalUnOp .addr .null)] h).1))

theorem c_Python_sysmodule_c_make_flags_L3641_thm : c_Python_sysmodule_c_make_flags_L3641_spec := by unfold c_Python_sysmodule_c_make_flags_L3641_spec c_Python_sysmodule_c_make_flags_L3641_fn; c_wp

/-- Mirror of `Python/sysmodule.c:4295-4304` (`_jit_is_available_impl`). -/
def c_Python_sysmodule_c__jit_is_available_impl_L4295_fn : CFunc :=
  { name := "_jit_is_available_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 4295
    lineEnd := 4304
    params := ["module"]
    body := (.ret (.int 0)) }

def c_Python_sysmodule_c__jit_is_available_impl_L4295_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c__jit_is_available_impl_L4295_fn [a_module] h = (.int 0)

theorem c_Python_sysmodule_c__jit_is_available_impl_L4295_thm : c_Python_sysmodule_c__jit_is_available_impl_L4295_spec := by unfold c_Python_sysmodule_c__jit_is_available_impl_L4295_spec c_Python_sysmodule_c__jit_is_available_impl_L4295_fn; c_wp

/-- Mirror of `Python/sysmodule.c:4313-4318` (`_jit_is_enabled_impl`). -/
def c_Python_sysmodule_c__jit_is_enabled_impl_L4313_fn : CFunc :=
  { name := "_jit_is_enabled_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 4313
    lineEnd := 4318
    params := ["module"]
    body := (.ret (.field (.call "_PyInterpreterState_GET" []) "jit")) }

def c_Python_sysmodule_c__jit_is_enabled_impl_L4313_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c__jit_is_enabled_impl_L4313_fn [a_module] h = (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "jit" | v => CVal.opaque "field:jit" [v])

theorem c_Python_sysmodule_c__jit_is_enabled_impl_L4313_thm : c_Python_sysmodule_c__jit_is_enabled_impl_L4313_spec := by unfold c_Python_sysmodule_c__jit_is_enabled_impl_L4313_spec c_Python_sysmodule_c__jit_is_enabled_impl_L4313_fn; c_wp

/-- Mirror of `Python/sysmodule.c:4327-4332` (`_jit_is_active_impl`). -/
def c_Python_sysmodule_c__jit_is_active_impl_L4327_fn : CFunc :=
  { name := "_jit_is_active_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 4327
    lineEnd := 4332
    params := ["module"]
    body := (.ret (.binop .ne (.field (.call "_PyThreadState_GET" []) "current_executor") (.int 0))) }

def c_Python_sysmodule_c__jit_is_active_impl_L4327_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c__jit_is_active_impl_L4327_fn [a_module] h = (evalBinOp .ne (match (defaultCEnv "_PyThreadState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyThreadState_GET" [] h).2.fields o "current_executor" | v => CVal.opaque "field:current_executor" [v]) (.int 0))

theorem c_Python_sysmodule_c__jit_is_active_impl_L4327_thm : c_Python_sysmodule_c__jit_is_active_impl_L4327_spec := by unfold c_Python_sysmodule_c__jit_is_active_impl_L4327_spec c_Python_sysmodule_c__jit_is_active_impl_L4327_fn; c_wp

/-- Mirror of `Python/sysmodule.c:4571-4577` (`PySys_SetArgv`). -/
def c_Python_sysmodule_c_PySys_SetArgv_L4571_fn : CFunc :=
  { name := "PySys_SetArgv"
    pyFile := "Python/sysmodule.c"
    lineStart := 4571
    lineEnd := 4577
    params := ["argc", "argv"]
    body := (.exprStmt (.call "PySys_SetArgvEx" [(.var "argc"), (.var "argv"), (.binop .eq (.var "Py_IsolatedFlag") (.int 0))])) }

def c_Python_sysmodule_c_PySys_SetArgv_L4571_spec : Prop :=
  ∀ (h : CHeap) (a_argc : CVal) (a_argv : CVal),
    (callCFuncHeap c_Python_sysmodule_c_PySys_SetArgv_L4571_fn [a_argc, a_argv] h).fields = ((defaultCEnv "PySys_SetArgvEx" [a_argc, a_argv, (evalBinOp .eq .null (.int 0))] h).2).fields ∧
    (callCFuncHeap c_Python_sysmodule_c_PySys_SetArgv_L4571_fn [a_argc, a_argv] h).exc = ((defaultCEnv "PySys_SetArgvEx" [a_argc, a_argv, (evalBinOp .eq .null (.int 0))] h).2).exc

theorem c_Python_sysmodule_c_PySys_SetArgv_L4571_thm : c_Python_sysmodule_c_PySys_SetArgv_L4571_spec := by unfold c_Python_sysmodule_c_PySys_SetArgv_L4571_spec c_Python_sysmodule_c_PySys_SetArgv_L4571_fn; c_wp

/-- Mirror of `Python/sysmodule.c:4597-4612` (`sys_pyfile_write`). -/
def c_Python_sysmodule_c_sys_pyfile_write_L4597_fn : CFunc :=
  { name := "sys_pyfile_write"
    pyFile := "Python/sysmodule.c"
    lineStart := 4597
    lineEnd := 4612
    params := ["text", "file"]
    body := (.seq (.assignLocal "unicode" (.int 0)) (.seq (.ifElse (.binop .eq (.var "file") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "unicode" "PyUnicode_FromString" [(.var "text")]) (.seq (.ifElse (.binop .eq (.var "unicode") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "err" "sys_pyfile_write_unicode" [(.var "unicode"), (.var "file")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "unicode")])) (.ret (.var "err")))))))) }

def c_Python_sysmodule_c_sys_pyfile_write_L4597_spec : Prop :=
  ∀ (h : CHeap) (a_text : CVal) (a_file : CVal),
    (((evalBinOp .eq a_file (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_pyfile_write_L4597_fn [a_text, a_file] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_file (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_text] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_pyfile_write_L4597_fn [a_text, a_file] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_file (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_text] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_pyfile_write_L4597_fn [a_text, a_file] h = (defaultCEnv "sys_pyfile_write_unicode" [(defaultCEnv "PyUnicode_FromString" [a_text] h).1, a_file] (defaultCEnv "PyUnicode_FromString" [a_text] h).2).1))

theorem c_Python_sysmodule_c_sys_pyfile_write_L4597_thm : c_Python_sysmodule_c_sys_pyfile_write_L4597_spec := by unfold c_Python_sysmodule_c_sys_pyfile_write_L4597_spec c_Python_sysmodule_c_sys_pyfile_write_L4597_fn; c_wp

/-- Mirror of `Python/flowgraph.c:4171-4176` (`_PyCfg_JumpLabelsToTargets`). -/
def c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_fn : CFunc :=
  { name := "_PyCfg_JumpLabelsToTargets"
    pyFile := "Python/flowgraph.c"
    lineStart := 4171
    lineEnd := 4176
    params := ["g"]
    body := (.seq (.ifElse (.binop .eq (.call "translate_jump_labels_to_targets" [(.field (.var "g") "g_entryblock")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.call "label_exception_targets" [(.field (.var "g") "g_entryblock")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat),
    (((evalBinOp .eq (defaultCEnv "translate_jump_labels_to_targets" [(h.fields o_g "g_entryblock")] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_fn [(.ptr o_g)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "translate_jump_labels_to_targets" [(h.fields o_g "g_entryblock")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "label_exception_targets" [((defaultCEnv "translate_jump_labels_to_targets" [(h.fields o_g "g_entryblock")] h).2.fields o_g "g_entryblock")] (defaultCEnv "translate_jump_labels_to_targets" [(h.fields o_g "g_entryblock")] h).2).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_fn [(.ptr o_g)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "translate_jump_labels_to_targets" [(h.fields o_g "g_entryblock")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "label_exception_targets" [((defaultCEnv "translate_jump_labels_to_targets" [(h.fields o_g "g_entryblock")] h).2.fields o_g "g_entryblock")] (defaultCEnv "translate_jump_labels_to_targets" [(h.fields o_g "g_entryblock")] h).2).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_fn [(.ptr o_g)] h = (.int 0)))

theorem c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_thm : c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_spec := by unfold c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_spec c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_fn; c_wp

/-- Mirror of `Python/flowgraph.c:4181-4188` (`PyCompile_OpcodeStackEffectWithJump`). -/
def c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_fn : CFunc :=
  { name := "PyCompile_OpcodeStackEffectWithJump"
    pyFile := "Python/flowgraph.c"
    lineStart := 4181
    lineEnd := 4188
    params := ["opcode", "oparg", "jump"]
    body := (.seq (.ifElse (.binop .lt (.call "get_stack_effects" [(.var "opcode"), (.var "oparg"), (.var "jump"), (.unop .addr (.var "effs"))]) (.int 0)) (.ret (.int 2147483647)) .nop) (.ret (.field (.var "effs") "net"))) }

def c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_spec : Prop :=
  ∀ (h : CHeap) (a_opcode : CVal) (a_oparg : CVal) (a_jump : CVal),
    (((evalBinOp .lt (defaultCEnv "get_stack_effects" [a_opcode, a_oparg, a_jump, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_fn [a_opcode, a_oparg, a_jump] h = (.int 2147483647))) ∧
    (((evalBinOp .lt (defaultCEnv "get_stack_effects" [a_opcode, a_oparg, a_jump, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_fn [a_opcode, a_oparg, a_jump] h = (match .null with | CVal.ptr o => (defaultCEnv "get_stack_effects" [a_opcode, a_oparg, a_jump, (evalUnOp .addr .null)] h).2.fields o "net" | v => CVal.opaque "field:net" [v])))

theorem c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_thm : c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_spec := by unfold c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_spec c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_fn; c_wp

/-- Mirror of `Python/flowgraph.c:4191-4198` (`PyCompile_OpcodeStackEffect`). -/
def c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_fn : CFunc :=
  { name := "PyCompile_OpcodeStackEffect"
    pyFile := "Python/flowgraph.c"
    lineStart := 4191
    lineEnd := 4198
    params := ["opcode", "oparg"]
    body := (.seq (.ifElse (.binop .lt (.call "get_stack_effects" [(.var "opcode"), (.var "oparg"), (.unop .neg (.int 1)), (.unop .addr (.var "effs"))]) (.int 0)) (.ret (.int 2147483647)) .nop) (.ret (.field (.var "effs") "net"))) }

def c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_spec : Prop :=
  ∀ (h : CHeap) (a_opcode : CVal) (a_oparg : CVal),
    (((evalBinOp .lt (defaultCEnv "get_stack_effects" [a_opcode, a_oparg, (evalUnOp .neg (.int 1)), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_fn [a_opcode, a_oparg] h = (.int 2147483647))) ∧
    (((evalBinOp .lt (defaultCEnv "get_stack_effects" [a_opcode, a_oparg, (evalUnOp .neg (.int 1)), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_fn [a_opcode, a_oparg] h = (match .null with | CVal.ptr o => (defaultCEnv "get_stack_effects" [a_opcode, a_oparg, (evalUnOp .neg (.int 1)), (evalUnOp .addr .null)] h).2.fields o "net" | v => CVal.opaque "field:net" [v])))

theorem c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_thm : c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_spec := by unfold c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_spec c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_fn; c_wp

/-- Mirror of `Python/flowgraph.c:4207-4218` (`cfg_to_instruction_sequence`). -/
def c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_fn : CFunc :=
  { name := "cfg_to_instruction_sequence"
    pyFile := "Python/flowgraph.c"
    lineStart := 4207
    lineEnd := 4218
    params := ["g"]
    body := (.seq (.callAssign "seq" "_PyInstructionSequence_New" []) (.seq (.ifElse (.binop .eq (.var "seq") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PyCfg_ToInstructionSequence" [(.var "g"), (.var "seq")]) (.int 0)) (.seq (.exprStmt (.call "PyInstructionSequence_Fini" [(.var "seq")])) (.ret (.int 0))) .nop) (.ret (.var "seq"))))) }

def c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_spec : Prop :=
  ∀ (h : CHeap) (a_g : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyInstructionSequence_New" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_fn [a_g] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyInstructionSequence_New" [] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyCfg_ToInstructionSequence" [a_g, (defaultCEnv "_PyInstructionSequence_New" [] h).1] (defaultCEnv "_PyInstructionSequence_New" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_fn [a_g] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyInstructionSequence_New" [] h).1 (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyCfg_ToInstructionSequence" [a_g, (defaultCEnv "_PyInstructionSequence_New" [] h).1] (defaultCEnv "_PyInstructionSequence_New" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_fn [a_g] h = (defaultCEnv "_PyInstructionSequence_New" [] h).1))

theorem c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_thm : c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_spec := by unfold c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_spec c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_fn; c_wp

/-- Mirror of `Python/sysmodule.c:192-196` (`_PySys_SetAttr`). -/
def c_Python_sysmodule_c__PySys_SetAttr_L192_fn : CFunc :=
  { name := "_PySys_SetAttr"
    pyFile := "Python/sysmodule.c"
    lineStart := 192
    lineEnd := 196
    params := ["key", "v"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.call "sys_set_object" [(.var "interp"), (.var "key"), (.var "v")]))) }

def c_Python_sysmodule_c__PySys_SetAttr_L192_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal) (a_v : CVal),
    callCFuncRet c_Python_sysmodule_c__PySys_SetAttr_L192_fn [a_key, a_v] h = (defaultCEnv "sys_set_object" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_key, a_v] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Python_sysmodule_c__PySys_SetAttr_L192_thm : c_Python_sysmodule_c__PySys_SetAttr_L192_spec := by unfold c_Python_sysmodule_c__PySys_SetAttr_L192_spec c_Python_sysmodule_c__PySys_SetAttr_L192_fn; c_wp

/-- Mirror of `Python/sysmodule.c:209-213` (`PySys_SetObject`). -/
def c_Python_sysmodule_c_PySys_SetObject_L209_fn : CFunc :=
  { name := "PySys_SetObject"
    pyFile := "Python/sysmodule.c"
    lineStart := 209
    lineEnd := 213
    params := ["name", "v"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.call "sys_set_object_str" [(.var "interp"), (.var "name"), (.var "v")]))) }

def c_Python_sysmodule_c_PySys_SetObject_L209_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_v : CVal),
    callCFuncRet c_Python_sysmodule_c_PySys_SetObject_L209_fn [a_name, a_v] h = (defaultCEnv "sys_set_object_str" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name, a_v] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Python_sysmodule_c_PySys_SetObject_L209_thm : c_Python_sysmodule_c_PySys_SetObject_L209_spec := by unfold c_Python_sysmodule_c_PySys_SetObject_L209_spec c_Python_sysmodule_c_PySys_SetObject_L209_fn; c_wp

/-- Mirror of `Python/sysmodule.c:216-227` (`_PySys_ClearAttrString`). -/
def c_Python_sysmodule_c__PySys_ClearAttrString_L216_fn : CFunc :=
  { name := "_PySys_ClearAttrString"
    pyFile := "Python/sysmodule.c"
    lineStart := 216
    lineEnd := 227
    params := ["interp", "name", "verbose"]
    body := (.seq (.ifElse (.var "verbose") (.exprStmt (.call "PySys_WriteStderr" [(.str "# clear sys.%s\\n"), (.var "name")])) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.field (.var "interp") "sysdict"), (.var "name"), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_sysmodule_c__PySys_ClearAttrString_L216_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_name : CVal) (a_verbose : CVal),
    ((a_verbose).truthy = true → ((evalBinOp .lt (defaultCEnv "PyDict_SetItemString" [((defaultCEnv "PySys_WriteStderr" [(.str "# clear sys.%s\\n"), a_name] h).2.fields o_interp "sysdict"), a_name, (evalUnOp .addr (.opaque "Py_None" []))] (defaultCEnv "PySys_WriteStderr" [(.str "# clear sys.%s\\n"), a_name] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c__PySys_ClearAttrString_L216_fn [(.ptr o_interp), a_name, a_verbose] h = (evalUnOp .neg (.int 1)))) ∧
    ((a_verbose).truthy = true → ((evalBinOp .lt (defaultCEnv "PyDict_SetItemString" [((defaultCEnv "PySys_WriteStderr" [(.str "# clear sys.%s\\n"), a_name] h).2.fields o_interp "sysdict"), a_name, (evalUnOp .addr (.opaque "Py_None" []))] (defaultCEnv "PySys_WriteStderr" [(.str "# clear sys.%s\\n"), a_name] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c__PySys_ClearAttrString_L216_fn [(.ptr o_interp), a_name, a_verbose] h = (.int 0))) ∧
    ((a_verbose).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_SetItemString" [(h.fields o_interp "sysdict"), a_name, (evalUnOp .addr (.opaque "Py_None" []))] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c__PySys_ClearAttrString_L216_fn [(.ptr o_interp), a_name, a_verbose] h = (evalUnOp .neg (.int 1)))) ∧
    ((a_verbose).truthy = false → ((evalBinOp .lt (defaultCEnv "PyDict_SetItemString" [(h.fields o_interp "sysdict"), a_name, (evalUnOp .addr (.opaque "Py_None" []))] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c__PySys_ClearAttrString_L216_fn [(.ptr o_interp), a_name, a_verbose] h = (.int 0)))

theorem c_Python_sysmodule_c__PySys_ClearAttrString_L216_thm : c_Python_sysmodule_c__PySys_ClearAttrString_L216_spec := by unfold c_Python_sysmodule_c__PySys_ClearAttrString_L216_spec c_Python_sysmodule_c__PySys_ClearAttrString_L216_fn; c_wp

/-- Mirror of `Python/sysmodule.c:868-873` (`sys_exc_info_impl`). -/
def c_Python_sysmodule_c_sys_exc_info_impl_L868_fn : CFunc :=
  { name := "sys_exc_info_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 868
    lineEnd := 873
    params := ["module"]
    body := (.seq (.callAssign "err_info" "_PyErr_GetTopmostException" [(.call "_PyThreadState_GET" [])]) (.ret (.call "_PyErr_StackItemToExcInfoTuple" [(.var "err_info")]))) }

def c_Python_sysmodule_c_sys_exc_info_impl_L868_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_sysmodule_c_sys_exc_info_impl_L868_fn [a_module] h = (defaultCEnv "_PyErr_StackItemToExcInfoTuple" [(defaultCEnv "_PyErr_GetTopmostException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "_PyErr_GetTopmostException" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1

theorem c_Python_sysmodule_c_sys_exc_info_impl_L868_thm : c_Python_sysmodule_c_sys_exc_info_impl_L868_spec := by unfold c_Python_sysmodule_c_sys_exc_info_impl_L868_spec c_Python_sysmodule_c_sys_exc_info_impl_L868_fn; c_wp

/-- Mirror of `Python/sysmodule.c:916-922` (`sys_exit_impl`). -/
def c_Python_sysmodule_c_sys_exit_impl_L916_fn : CFunc :=
  { name := "sys_exit_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 916
    lineEnd := 922
    params := ["module", "status"]
    body := (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_SystemExit"), (.var "status")])) (.ret (.int 0))) }

def c_Python_sysmodule_c_sys_exit_impl_L916_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_status : CVal),
    (callCFuncHeap c_Python_sysmodule_c_sys_exit_impl_L916_fn [a_module, a_status] h).exc.isSome = true ∧
    callCFuncRet c_Python_sysmodule_c_sys_exit_impl_L916_fn [a_module, a_status] h = (.int 0)

theorem c_Python_sysmodule_c_sys_exit_impl_L916_thm : c_Python_sysmodule_c_sys_exit_impl_L916_spec := by unfold c_Python_sysmodule_c_sys_exit_impl_L916_spec c_Python_sysmodule_c_sys_exit_impl_L916_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1293-1301` (`_PyLineTable_NextAddressRange`). -/
def c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_fn : CFunc :=
  { name := "_PyLineTable_NextAddressRange"
    pyFile := "Objects/codeobject.c"
    lineStart := 1293
    lineEnd := 1301
    params := ["range"]
    body := (.seq (.ifElse (.call "at_end" [(.var "range")]) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "advance" [(.var "range")])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 1))))) }

def c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_spec : Prop :=
  ∀ (h : CHeap) (a_range : CVal),
    (((defaultCEnv "at_end" [a_range] h).1).truthy = true → (callCFuncRet c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_fn [a_range] h = (.int 0))) ∧
    (((defaultCEnv "at_end" [a_range] h).1).truthy = false → (callCFuncRet c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_fn [a_range] h = (.int 1)))

theorem c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_thm : c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_spec := by unfold c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_spec c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1320-1326` (`_source_offset_converter`). -/
def c_Objects_codeobject_c__source_offset_converter_L1320_fn : CFunc :=
  { name := "_source_offset_converter"
    pyFile := "Objects/codeobject.c"
    lineStart := 1320
    lineEnd := 1326
    params := ["arg"]
    body := (.seq (.assignLocal "value" (.var "arg")) (.seq (.ifElse (.binop .eq (.unop .deref (.var "value")) (.unop .neg (.int 1))) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "PyLong_FromLong" [(.unop .deref (.var "value"))])))) }

def c_Objects_codeobject_c__source_offset_converter_L1320_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal),
    (((evalBinOp .eq (evalUnOp .deref a_arg) (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_codeobject_c__source_offset_converter_L1320_fn [a_arg] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (evalUnOp .deref a_arg) (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_codeobject_c__source_offset_converter_L1320_fn [a_arg] h = (defaultCEnv "PyLong_FromLong" [(evalUnOp .deref a_arg)] h).1))

theorem c_Objects_codeobject_c__source_offset_converter_L1320_thm : c_Objects_codeobject_c__source_offset_converter_L1320_spec := by unfold c_Objects_codeobject_c__source_offset_converter_L1320_spec c_Objects_codeobject_c__source_offset_converter_L1320_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1512-1515` (`code_extra_size`). -/
def c_Objects_codeobject_c_code_extra_size_L1512_fn : CFunc :=
  { name := "code_extra_size"
    pyFile := "Objects/codeobject.c"
    lineStart := 1512
    lineEnd := 1515
    params := ["n"]
    body := (.ret (.binop .add (.opaque "sizeof__PyCodeObjectExtra" []) (.binop .mul (.binop .sub (.var "n") (.int 1)) (.opaque "sizeof_void__" [])))) }

def c_Objects_codeobject_c_code_extra_size_L1512_spec : Prop :=
  ∀ (h : CHeap) (a_n : CVal),
    callCFuncRet c_Objects_codeobject_c_code_extra_size_L1512_fn [a_n] h = (evalBinOp .add (.opaque "sizeof__PyCodeObjectExtra" []) (evalBinOp .mul (evalBinOp .sub a_n (.int 1)) (.opaque "sizeof_void__" [])))

theorem c_Objects_codeobject_c_code_extra_size_L1512_thm : c_Objects_codeobject_c_code_extra_size_L1512_spec := by unfold c_Objects_codeobject_c_code_extra_size_L1512_spec c_Objects_codeobject_c_code_extra_size_L1512_fn; c_wp

/-- Mirror of `Objects/codeobject.c:1663-1683` (`get_cached_locals`). -/
def c_Objects_codeobject_c_get_cached_locals_L1663_fn : CFunc :=
  { name := "get_cached_locals"
    pyFile := "Objects/codeobject.c"
    lineStart := 1663
    lineEnd := 1683
    params := ["co", "cached_field", "kind", "num"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "varnames" (.unop .deref (.var "cached_field"))) (.seq (.ifElse (.binop .ne (.var "varnames") (.int 0)) (.ret (.call "_Py_NewRef" [(.var "varnames")])) .nop) (.seq (.seq (.assignLocal "varnames" (.unop .deref (.var "cached_field"))) (.ifElse (.binop .eq (.var "varnames") (.int 0)) (.seq (.callAssign "varnames" "get_localsplus_names" [(.var "co"), (.var "kind"), (.var "num")]) (.ifElse (.binop .ne (.var "varnames") (.int 0)) (.exprStmt (.var "varnames")) .nop)) .nop)) (.ret (.call "_Py_XNewRef" [(.var "varnames")]))))))) }

def c_Objects_codeobject_c_get_cached_locals_L1663_spec : Prop :=
  ∀ (h : CHeap) (a_co : CVal) (a_cached_field : CVal) (a_kind : CVal) (a_num : CVal),
    (((evalBinOp .ne (evalUnOp .deref a_cached_field) (.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_get_cached_locals_L1663_fn [a_co, a_cached_field, a_kind, a_num] h = (defaultCEnv "_Py_NewRef" [(evalUnOp .deref a_cached_field)] h).1)) ∧
    (((evalBinOp .ne (evalUnOp .deref a_cached_field) (.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_cached_field) (.int 0))).truthy = true → ((evalBinOp .ne (defaultCEnv "get_localsplus_names" [a_co, a_kind, a_num] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_codeobject_c_get_cached_locals_L1663_fn [a_co, a_cached_field, a_kind, a_num] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "get_localsplus_names" [a_co, a_kind, a_num] h).1] (defaultCEnv "get_localsplus_names" [a_co, a_kind, a_num] h).2).1)) ∧
    (((evalBinOp .ne (evalUnOp .deref a_cached_field) (.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_cached_field) (.int 0))).truthy = true → ((evalBinOp .ne (defaultCEnv "get_localsplus_names" [a_co, a_kind, a_num] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_get_cached_locals_L1663_fn [a_co, a_cached_field, a_kind, a_num] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "get_localsplus_names" [a_co, a_kind, a_num] h).1] (defaultCEnv "get_localsplus_names" [a_co, a_kind, a_num] h).2).1)) ∧
    (((evalBinOp .ne (evalUnOp .deref a_cached_field) (.int 0))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_cached_field) (.int 0))).truthy = false → (callCFuncRet c_Objects_codeobject_c_get_cached_locals_L1663_fn [a_co, a_cached_field, a_kind, a_num] h = (defaultCEnv "_Py_XNewRef" [(evalUnOp .deref a_cached_field)] h).1))

theorem c_Objects_codeobject_c_get_cached_locals_L1663_thm : c_Objects_codeobject_c_get_cached_locals_L1663_spec := by unfold c_Objects_codeobject_c_get_cached_locals_L1663_spec c_Objects_codeobject_c_get_cached_locals_L1663_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-sysmodule-c-sys-deactivate-stack-trampoline-impl-L2425"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_deactivate_stack_trampoline_impl"]
    statement := "sys_deactivate_stack_trampoline_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:2425-2432"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_spec
    thm := some ``c_Python_sysmodule_c_sys_deactivate_stack_trampoline_impl_L2425_thm },
  { id := "c-wp-Python-sysmodule-c-sys-is-stack-trampoline-active-impl-L2441"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_is_stack_trampoline_active_impl"]
    statement := "sys_is_stack_trampoline_active_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:2441-2450"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_spec
    thm := some ``c_Python_sysmodule_c_sys_is_stack_trampoline_active_impl_L2441_thm },
  { id := "c-wp-Python-sysmodule-c-sys-is-remote-debug-enabled-impl-L2460"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_is_remote_debug_enabled_impl"]
    statement := "sys_is_remote_debug_enabled_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2460-2469"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_spec
    thm := some ``c_Python_sysmodule_c_sys_is_remote_debug_enabled_impl_L2460_thm },
  { id := "c-wp-Python-sysmodule-c-sys-get-cpu-count-config-impl-L2638"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__get_cpu_count_config_impl"]
    statement := "sys__get_cpu_count_config_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2638-2643"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_spec
    thm := some ``c_Python_sysmodule_c_sys__get_cpu_count_config_impl_L2638_thm },
  { id := "c-wp-Python-sysmodule-c-sys-baserepl-impl-L2652"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__baserepl_impl"]
    statement := "sys__baserepl_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2652-2658"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__baserepl_impl_L2652_spec
    thm := some ``c_Python_sysmodule_c_sys__baserepl_impl_L2652_thm },
  { id := "c-wp-Python-sysmodule-c-sys-is-gil-enabled-impl-L2668"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__is_gil_enabled_impl"]
    statement := "sys__is_gil_enabled_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:2668-2676"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__is_gil_enabled_impl_L2668_spec
    thm := some ``c_Python_sysmodule_c_sys__is_gil_enabled_impl_L2668_thm },
  { id := "c-wp-Python-sysmodule-c-sys-set-lazy-imports-filter-impl-L2812"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_set_lazy_imports_filter_impl"]
    statement := "sys_set_lazy_imports_filter_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:2812-2820"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_spec
    thm := some ``c_Python_sysmodule_c_sys_set_lazy_imports_filter_impl_L2812_thm },
  { id := "c-wp-Python-sysmodule-c-sys-get-lazy-imports-filter-impl-L2831"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_get_lazy_imports_filter_impl"]
    statement := "sys_get_lazy_imports_filter_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:2831-2840"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_spec
    thm := some ``c_Python_sysmodule_c_sys_get_lazy_imports_filter_impl_L2831_thm },
  { id := "c-wp-Python-sysmodule-c-list-builtin-module-names-L2995"
    pyFile := "Python/sysmodule.c"
    pyFns := ["list_builtin_module_names"]
    statement := "list_builtin_module_names satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:2995-3011"
    status := .proven
    prop := ``c_Python_sysmodule_c_list_builtin_module_names_L2995_spec
    thm := some ``c_Python_sysmodule_c_list_builtin_module_names_L2995_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-AddWarnOptionWithError-L3209"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_PySys_AddWarnOptionWithError"]
    statement := "_PySys_AddWarnOptionWithError satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:3209-3222"
    status := .proven
    prop := ``c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_spec
    thm := some ``c_Python_sysmodule_c__PySys_AddWarnOptionWithError_L3209_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-AddWarnOptionUnicode-L3225"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_AddWarnOptionUnicode"]
    statement := "PySys_AddWarnOptionUnicode satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:3225-3235"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_spec
    thm := some ``c_Python_sysmodule_c_PySys_AddWarnOptionUnicode_L3225_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-AddWarnOption-L3238"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_AddWarnOption"]
    statement := "PySys_AddWarnOption satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:3238-3255"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_AddWarnOption_L3238_spec
    thm := some ``c_Python_sysmodule_c_PySys_AddWarnOption_L3238_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-AddXOption-L3348"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_AddXOption"]
    statement := "PySys_AddXOption satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:3348-3360"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_AddXOption_L3348_spec
    thm := some ``c_Python_sysmodule_c_PySys_AddXOption_L3348_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-GetXOptions-L3363"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_GetXOptions"]
    statement := "PySys_GetXOptions satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:3363-3369"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_GetXOptions_L3363_spec
    thm := some ``c_Python_sysmodule_c_PySys_GetXOptions_L3363_thm },
  { id := "c-wp-Python-sysmodule-c-sys-set-flag-L3521"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_set_flag"]
    statement := "sys_set_flag satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/sysmodule.c:3521-3528"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_set_flag_L3521_spec
    thm := some ``c_Python_sysmodule_c_sys_set_flag_L3521_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-SetFlagInt-L3571"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_PySys_SetFlagInt"]
    statement := "_PySys_SetFlagInt satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:3571-3581"
    status := .proven
    prop := ``c_Python_sysmodule_c__PySys_SetFlagInt_L3571_spec
    thm := some ``c_Python_sysmodule_c__PySys_SetFlagInt_L3571_thm },
  { id := "c-wp-Python-sysmodule-c-make-flags-L3641"
    pyFile := "Python/sysmodule.c"
    pyFns := ["make_flags"]
    statement := "make_flags satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:3641-3653"
    status := .proven
    prop := ``c_Python_sysmodule_c_make_flags_L3641_spec
    thm := some ``c_Python_sysmodule_c_make_flags_L3641_thm },
  { id := "c-wp-Python-sysmodule-c-jit-is-available-impl-L4295"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_jit_is_available_impl"]
    statement := "_jit_is_available_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:4295-4304"
    status := .proven
    prop := ``c_Python_sysmodule_c__jit_is_available_impl_L4295_spec
    thm := some ``c_Python_sysmodule_c__jit_is_available_impl_L4295_thm },
  { id := "c-wp-Python-sysmodule-c-jit-is-enabled-impl-L4313"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_jit_is_enabled_impl"]
    statement := "_jit_is_enabled_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:4313-4318"
    status := .proven
    prop := ``c_Python_sysmodule_c__jit_is_enabled_impl_L4313_spec
    thm := some ``c_Python_sysmodule_c__jit_is_enabled_impl_L4313_thm },
  { id := "c-wp-Python-sysmodule-c-jit-is-active-impl-L4327"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_jit_is_active_impl"]
    statement := "_jit_is_active_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:4327-4332"
    status := .proven
    prop := ``c_Python_sysmodule_c__jit_is_active_impl_L4327_spec
    thm := some ``c_Python_sysmodule_c__jit_is_active_impl_L4327_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-SetArgv-L4571"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_SetArgv"]
    statement := "PySys_SetArgv satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/sysmodule.c:4571-4577"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_SetArgv_L4571_spec
    thm := some ``c_Python_sysmodule_c_PySys_SetArgv_L4571_thm },
  { id := "c-wp-Python-sysmodule-c-sys-pyfile-write-L4597"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_pyfile_write"]
    statement := "sys_pyfile_write satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:4597-4612"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_pyfile_write_L4597_spec
    thm := some ``c_Python_sysmodule_c_sys_pyfile_write_L4597_thm },
  { id := "c-wp-Python-flowgraph-c-PyCfg-JumpLabelsToTargets-L4171"
    pyFile := "Python/flowgraph.c"
    pyFns := ["_PyCfg_JumpLabelsToTargets"]
    statement := "_PyCfg_JumpLabelsToTargets satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/flowgraph.c:4171-4176"
    status := .proven
    prop := ``c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_spec
    thm := some ``c_Python_flowgraph_c__PyCfg_JumpLabelsToTargets_L4171_thm },
  { id := "c-wp-Python-flowgraph-c-PyCompile-OpcodeStackEffectWithJump-L4181"
    pyFile := "Python/flowgraph.c"
    pyFns := ["PyCompile_OpcodeStackEffectWithJump"]
    statement := "PyCompile_OpcodeStackEffectWithJump satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:4181-4188"
    status := .proven
    prop := ``c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_spec
    thm := some ``c_Python_flowgraph_c_PyCompile_OpcodeStackEffectWithJump_L4181_thm },
  { id := "c-wp-Python-flowgraph-c-PyCompile-OpcodeStackEffect-L4191"
    pyFile := "Python/flowgraph.c"
    pyFns := ["PyCompile_OpcodeStackEffect"]
    statement := "PyCompile_OpcodeStackEffect satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:4191-4198"
    status := .proven
    prop := ``c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_spec
    thm := some ``c_Python_flowgraph_c_PyCompile_OpcodeStackEffect_L4191_thm },
  { id := "c-wp-Python-flowgraph-c-cfg-to-instruction-sequence-L4207"
    pyFile := "Python/flowgraph.c"
    pyFns := ["cfg_to_instruction_sequence"]
    statement := "cfg_to_instruction_sequence satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/flowgraph.c:4207-4218"
    status := .proven
    prop := ``c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_spec
    thm := some ``c_Python_flowgraph_c_cfg_to_instruction_sequence_L4207_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-SetAttr-L192"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_PySys_SetAttr"]
    statement := "_PySys_SetAttr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:192-196"
    status := .proven
    prop := ``c_Python_sysmodule_c__PySys_SetAttr_L192_spec
    thm := some ``c_Python_sysmodule_c__PySys_SetAttr_L192_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-SetObject-L209"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_SetObject"]
    statement := "PySys_SetObject satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:209-213"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_SetObject_L209_spec
    thm := some ``c_Python_sysmodule_c_PySys_SetObject_L209_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-ClearAttrString-L216"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_PySys_ClearAttrString"]
    statement := "_PySys_ClearAttrString satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/sysmodule.c:216-227"
    status := .proven
    prop := ``c_Python_sysmodule_c__PySys_ClearAttrString_L216_spec
    thm := some ``c_Python_sysmodule_c__PySys_ClearAttrString_L216_thm },
  { id := "c-wp-Python-sysmodule-c-sys-exc-info-impl-L868"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_exc_info_impl"]
    statement := "sys_exc_info_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/sysmodule.c:868-873"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_exc_info_impl_L868_spec
    thm := some ``c_Python_sysmodule_c_sys_exc_info_impl_L868_thm },
  { id := "c-wp-Python-sysmodule-c-sys-exit-impl-L916"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_exit_impl"]
    statement := "sys_exit_impl satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/sysmodule.c:916-922"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_exit_impl_L916_spec
    thm := some ``c_Python_sysmodule_c_sys_exit_impl_L916_thm },
  { id := "c-wp-Objects-codeobject-c-PyLineTable-NextAddressRange-L1293"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_PyLineTable_NextAddressRange"]
    statement := "_PyLineTable_NextAddressRange satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1293-1301"
    status := .proven
    prop := ``c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_spec
    thm := some ``c_Objects_codeobject_c__PyLineTable_NextAddressRange_L1293_thm },
  { id := "c-wp-Objects-codeobject-c-source-offset-converter-L1320"
    pyFile := "Objects/codeobject.c"
    pyFns := ["_source_offset_converter"]
    statement := "_source_offset_converter satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/codeobject.c:1320-1326"
    status := .proven
    prop := ``c_Objects_codeobject_c__source_offset_converter_L1320_spec
    thm := some ``c_Objects_codeobject_c__source_offset_converter_L1320_thm },
  { id := "c-wp-Objects-codeobject-c-code-extra-size-L1512"
    pyFile := "Objects/codeobject.c"
    pyFns := ["code_extra_size"]
    statement := "code_extra_size satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/codeobject.c:1512-1515"
    status := .proven
    prop := ``c_Objects_codeobject_c_code_extra_size_L1512_spec
    thm := some ``c_Objects_codeobject_c_code_extra_size_L1512_thm },
  { id := "c-wp-Objects-codeobject-c-get-cached-locals-L1663"
    pyFile := "Objects/codeobject.c"
    pyFns := ["get_cached_locals"]
    statement := "get_cached_locals satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/codeobject.c:1663-1683"
    status := .proven
    prop := ``c_Objects_codeobject_c_get_cached_locals_L1663_spec
    thm := some ``c_Objects_codeobject_c_get_cached_locals_L1663_thm }
]

end PyLean.CWP.CWave13b
