import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave15b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/import.c:2797-2801` (`PyImport_ExecCodeModuleEx`). -/
def c_Python_import_c_PyImport_ExecCodeModuleEx_L2797_fn : CFunc :=
  { name := "PyImport_ExecCodeModuleEx"
    pyFile := "Python/import.c"
    lineStart := 2797
    lineEnd := 2801
    params := ["name", "co", "pathname"]
    body := (.ret (.call "PyImport_ExecCodeModuleWithPathnames" [(.var "name"), (.var "co"), (.var "pathname"), (.int 0)])) }

def c_Python_import_c_PyImport_ExecCodeModuleEx_L2797_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_co : CVal) (a_pathname : CVal),
    callCFuncRet c_Python_import_c_PyImport_ExecCodeModuleEx_L2797_fn [a_name, a_co, a_pathname] h = (defaultCEnv "PyImport_ExecCodeModuleWithPathnames" [a_name, a_co, a_pathname, (.int 0)] h).1

theorem c_Python_import_c_PyImport_ExecCodeModuleEx_L2797_thm : c_Python_import_c_PyImport_ExecCodeModuleEx_L2797_spec := by unfold c_Python_import_c_PyImport_ExecCodeModuleEx_L2797_spec c_Python_import_c_PyImport_ExecCodeModuleEx_L2797_fn; c_wp

/-- Mirror of `Python/import.c:2960-2971` (`update_compiled_module`). -/
def c_Python_import_c_update_compiled_module_L2960_fn : CFunc :=
  { name := "update_compiled_module"
    pyFile := "Python/import.c"
    lineStart := 2960
    lineEnd := 2971
    params := ["co", "newname"]
    body := (.seq (.ifElse (.binop .eq (.call "PyUnicode_Compare" [(.field (.var "co") "co_filename"), (.var "newname")]) (.int 0)) (.ret .void) .nop) (.seq (.assignLocal "oldname" (.field (.var "co") "co_filename")) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "oldname")])) (.seq (.exprStmt (.call "update_code_filenames" [(.var "co"), (.var "oldname"), (.var "newname")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "oldname")])))))) }

def c_Python_import_c_update_compiled_module_L2960_spec : Prop :=
  ∀ (h : CHeap) (o_co : Nat) (a_newname : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_update_compiled_module_L2960_fn [(.ptr o_co), a_newname] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c_update_compiled_module_L2960_fn [(.ptr o_co), a_newname] h).fields = ((defaultCEnv "__cwp_Py_DECREF" [((defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).2.fields o_co "co_filename")] (defaultCEnv "update_code_filenames" [(.ptr o_co), ((defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).2.fields o_co "co_filename"), a_newname] (defaultCEnv "__cwp_Py_INCREF" [((defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).2.fields o_co "co_filename")] (defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).2).2).2).2).fields ∧ (callCFuncHeap c_Python_import_c_update_compiled_module_L2960_fn [(.ptr o_co), a_newname] h).exc = ((defaultCEnv "__cwp_Py_DECREF" [((defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).2.fields o_co "co_filename")] (defaultCEnv "update_code_filenames" [(.ptr o_co), ((defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).2.fields o_co "co_filename"), a_newname] (defaultCEnv "__cwp_Py_INCREF" [((defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).2.fields o_co "co_filename")] (defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_newname] h).2).2).2).2).exc))

theorem c_Python_import_c_update_compiled_module_L2960_thm : c_Python_import_c_update_compiled_module_L2960_spec := by unfold c_Python_import_c_update_compiled_module_L2960_spec c_Python_import_c_update_compiled_module_L2960_fn; c_wp

/-- Mirror of `Python/import.c:3351-3361` (`PyImport_ImportFrozenModule`). -/
def c_Python_import_c_PyImport_ImportFrozenModule_L3351_fn : CFunc :=
  { name := "PyImport_ImportFrozenModule"
    pyFile := "Python/import.c"
    lineStart := 3351
    lineEnd := 3361
    params := ["name"]
    body := (.seq (.callAssign "nameobj" "PyUnicode_InternFromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "PyImport_ImportFrozenModuleObject" [(.var "nameobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.ret (.var "ret")))))) }

def c_Python_import_c_PyImport_ImportFrozenModule_L3351_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_InternFromString" [a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ImportFrozenModule_L3351_fn [a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_InternFromString" [a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_ImportFrozenModule_L3351_fn [a_name] h = (defaultCEnv "PyImport_ImportFrozenModuleObject" [(defaultCEnv "PyUnicode_InternFromString" [a_name] h).1] (defaultCEnv "PyUnicode_InternFromString" [a_name] h).2).1))

theorem c_Python_import_c_PyImport_ImportFrozenModule_L3351_thm : c_Python_import_c_PyImport_ImportFrozenModule_L3351_spec := by unfold c_Python_import_c_PyImport_ImportFrozenModule_L3351_spec c_Python_import_c_PyImport_ImportFrozenModule_L3351_fn; c_wp

/-- Mirror of `Python/import.c:3595-3611` (`PyImport_GetImporter`). -/
def c_Python_import_c_PyImport_GetImporter_L3595_fn : CFunc :=
  { name := "PyImport_GetImporter"
    pyFile := "Python/import.c"
    lineStart := 3595
    lineEnd := 3611
    params := ["path"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "path_importer_cache" "PySys_GetAttrString" [(.str "path_importer_cache")]) (.seq (.ifElse (.binop .eq (.var "path_importer_cache") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "path_hooks" "PySys_GetAttrString" [(.str "path_hooks")]) (.seq (.ifElse (.binop .eq (.var "path_hooks") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "path_importer_cache")])) (.ret (.int 0))) .nop) (.seq (.callAssign "importer" "get_path_importer" [(.var "tstate"), (.var "path_importer_cache"), (.var "path_hooks"), (.var "path")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "path_hooks")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "path_importer_cache")])) (.ret (.var "importer")))))))))) }

def c_Python_import_c_PyImport_GetImporter_L3595_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal),
    (((evalBinOp .eq (defaultCEnv "PySys_GetAttrString" [(.str "path_importer_cache")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_GetImporter_L3595_fn [a_path] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PySys_GetAttrString" [(.str "path_importer_cache")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PySys_GetAttrString" [(.str "path_hooks")] (defaultCEnv "PySys_GetAttrString" [(.str "path_importer_cache")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_GetImporter_L3595_fn [a_path] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PySys_GetAttrString" [(.str "path_importer_cache")] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PySys_GetAttrString" [(.str "path_hooks")] (defaultCEnv "PySys_GetAttrString" [(.str "path_importer_cache")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_GetImporter_L3595_fn [a_path] h = (defaultCEnv "get_path_importer" [(defaultCEnv "_PyThreadState_GET" [] h).1, (defaultCEnv "PySys_GetAttrString" [(.str "path_importer_cache")] (defaultCEnv "_PyThreadState_GET" [] h).2).1, (defaultCEnv "PySys_GetAttrString" [(.str "path_hooks")] (defaultCEnv "PySys_GetAttrString" [(.str "path_importer_cache")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1, a_path] (defaultCEnv "PySys_GetAttrString" [(.str "path_hooks")] (defaultCEnv "PySys_GetAttrString" [(.str "path_importer_cache")] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1))

theorem c_Python_import_c_PyImport_GetImporter_L3595_thm : c_Python_import_c_PyImport_GetImporter_L3595_spec := by unfold c_Python_import_c_PyImport_GetImporter_L3595_spec c_Python_import_c_PyImport_GetImporter_L3595_fn; c_wp

/-- Mirror of `Python/import.c:3653-3664` (`PyImport_ImportModule`). -/
def c_Python_import_c_PyImport_ImportModule_L3653_fn : CFunc :=
  { name := "PyImport_ImportModule"
    pyFile := "Python/import.c"
    lineStart := 3653
    lineEnd := 3664
    params := ["name"]
    body := (.seq (.callAssign "pname" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "pname") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyImport_Import" [(.var "pname")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pname")])) (.ret (.var "result")))))) }

def c_Python_import_c_PyImport_ImportModule_L3653_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ImportModule_L3653_fn [a_name] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_ImportModule_L3653_fn [a_name] h = (defaultCEnv "PyImport_Import" [(defaultCEnv "PyUnicode_FromString" [a_name] h).1] (defaultCEnv "PyUnicode_FromString" [a_name] h).2).1))

theorem c_Python_import_c_PyImport_ImportModule_L3653_thm : c_Python_import_c_PyImport_ImportModule_L3653_spec := by unfold c_Python_import_c_PyImport_ImportModule_L3653_spec c_Python_import_c_PyImport_ImportModule_L3653_fn; c_wp

/-- Mirror of `Python/import.c:3678-3688` (`PyImport_ImportModuleNoBlock`). -/
def c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_fn : CFunc :=
  { name := "PyImport_ImportModuleNoBlock"
    pyFile := "Python/import.c"
    lineStart := 3678
    lineEnd := 3688
    params := ["name"]
    body := (.seq (.ifElse (.call "PyErr_WarnEx" [(.var "PyExc_DeprecationWarning"), (.str "PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python"), (.int 1)]) (.ret (.int 0)) .nop) (.ret (.call "PyImport_ImportModule" [(.var "name")]))) }

def c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((defaultCEnv "PyErr_WarnEx" [.null, (.str "PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python"), (.int 1)] h).1).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_fn [a_name] h = (.int 0))) ∧
    (((defaultCEnv "PyErr_WarnEx" [.null, (.str "PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python"), (.int 1)] h).1).truthy = false → (callCFuncRet c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_fn [a_name] h = (defaultCEnv "PyImport_ImportModule" [a_name] (defaultCEnv "PyErr_WarnEx" [.null, (.str "PyImport_ImportModuleNoBlock() is deprecated and scheduled for removal in Python"), (.int 1)] h).2).1))

theorem c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_thm : c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_spec := by unfold c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_spec c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_fn; c_wp

/-- Mirror of `Python/import.c:4374-4377` (`lazy_submodule_matches`). -/
def c_Python_import_c_lazy_submodule_matches_L4374_fn : CFunc :=
  { name := "lazy_submodule_matches"
    pyFile := "Python/import.c"
    lineStart := 4374
    lineEnd := 4377
    params := ["value", "expected"]
    body := (.ret (.binop .eq (.var "value") (.var "expected"))) }

def c_Python_import_c_lazy_submodule_matches_L4374_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal) (a_expected : CVal),
    callCFuncRet c_Python_import_c_lazy_submodule_matches_L4374_fn [a_value, a_expected] h = (evalBinOp .eq a_value a_expected)

theorem c_Python_import_c_lazy_submodule_matches_L4374_thm : c_Python_import_c_lazy_submodule_matches_L4374_spec := by unfold c_Python_import_c_lazy_submodule_matches_L4374_spec c_Python_import_c_lazy_submodule_matches_L4374_fn; c_wp

/-- Mirror of `Python/import.c:4586-4597` (`PyImport_ImportModuleLevel`). -/
def c_Python_import_c_PyImport_ImportModuleLevel_L4586_fn : CFunc :=
  { name := "PyImport_ImportModuleLevel"
    pyFile := "Python/import.c"
    lineStart := 4586
    lineEnd := 4597
    params := ["name", "globals", "locals", "fromlist", "level"]
    body := (.seq (.callAssign "nameobj" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "PyImport_ImportModuleLevelObject" [(.var "nameobj"), (.var "globals"), (.var "locals"), (.var "fromlist"), (.var "level")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.ret (.var "mod")))))) }

def c_Python_import_c_PyImport_ImportModuleLevel_L4586_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_globals : CVal) (a_locals : CVal) (a_fromlist : CVal) (a_level : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ImportModuleLevel_L4586_fn [a_name, a_globals, a_locals, a_fromlist, a_level] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_ImportModuleLevel_L4586_fn [a_name, a_globals, a_locals, a_fromlist, a_level] h = (defaultCEnv "PyImport_ImportModuleLevelObject" [(defaultCEnv "PyUnicode_FromString" [a_name] h).1, a_globals, a_locals, a_fromlist, a_level] (defaultCEnv "PyUnicode_FromString" [a_name] h).2).1))

theorem c_Python_import_c_PyImport_ImportModuleLevel_L4586_thm : c_Python_import_c_PyImport_ImportModuleLevel_L4586_spec := by unfold c_Python_import_c_PyImport_ImportModuleLevel_L4586_spec c_Python_import_c_PyImport_ImportModuleLevel_L4586_fn; c_wp

/-- Mirror of `Python/import.c:4726-4735` (`_PyImport_Fini`). -/
def c_Python_import_c__PyImport_Fini_L4726_fn : CFunc :=
  { name := "_PyImport_Fini"
    pyFile := "Python/import.c"
    lineStart := 4726
    lineEnd := 4735
    params := []
    body := (.seq (.exprStmt (.call "_extensions_cache_clear_all" [])) (.exprStmt (.call "fini_builtin_modules_table" []))) }

def c_Python_import_c__PyImport_Fini_L4726_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_import_c__PyImport_Fini_L4726_fn [] h).fields = ((defaultCEnv "fini_builtin_modules_table" [] (defaultCEnv "_extensions_cache_clear_all" [] h).2).2).fields ∧
    (callCFuncHeap c_Python_import_c__PyImport_Fini_L4726_fn [] h).exc = ((defaultCEnv "fini_builtin_modules_table" [] (defaultCEnv "_extensions_cache_clear_all" [] h).2).2).exc

theorem c_Python_import_c__PyImport_Fini_L4726_thm : c_Python_import_c__PyImport_Fini_L4726_spec := by unfold c_Python_import_c__PyImport_Fini_L4726_spec c_Python_import_c__PyImport_Fini_L4726_fn; c_wp

/-- Mirror of `Python/import.c:4738-4746` (`_PyImport_Fini2`). -/
def c_Python_import_c__PyImport_Fini2_L4738_fn : CFunc :=
  { name := "_PyImport_Fini2"
    pyFile := "Python/import.c"
    lineStart := 4738
    lineEnd := 4746
    params := []
    body := (.seq (.assignLocal "PyImport_Inittab" (.var "_PyImport_Inittab")) (.seq (.exprStmt (.call "_PyMem_DefaultRawFree" [(.var "inittab_copy")])) (.assignLocal "inittab_copy" (.int 0)))) }

def c_Python_import_c__PyImport_Fini2_L4738_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_import_c__PyImport_Fini2_L4738_fn [] h).fields = ((defaultCEnv "_PyMem_DefaultRawFree" [.null] h).2).fields ∧
    (callCFuncHeap c_Python_import_c__PyImport_Fini2_L4738_fn [] h).exc = ((defaultCEnv "_PyMem_DefaultRawFree" [.null] h).2).exc

theorem c_Python_import_c__PyImport_Fini2_L4738_thm : c_Python_import_c__PyImport_Fini2_L4738_spec := by unfold c_Python_import_c__PyImport_Fini2_L4738_spec c_Python_import_c__PyImport_Fini2_L4738_fn; c_wp

/-- Mirror of `Python/import.c:4754-4767` (`_PyImport_InitCore`). -/
def c_Python_import_c__PyImport_InitCore_L4754_fn : CFunc :=
  { name := "_PyImport_InitCore"
    pyFile := "Python/import.c"
    lineStart := 4754
    lineEnd := 4767
    params := ["tstate", "sysmod", "importlib"]
    body := (.seq (.ifElse (.var "importlib") (.ifElse (.binop .lt (.call "init_importlib" [(.var "tstate"), (.var "sysmod")]) (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) .nop) (.ret (.opaque "compound_lit" []))) }

def c_Python_import_c__PyImport_InitCore_L4754_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_sysmod : CVal) (a_importlib : CVal),
    ((a_importlib).truthy = true → ((evalBinOp .lt (defaultCEnv "init_importlib" [a_tstate, a_sysmod] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_InitCore_L4754_fn [a_tstate, a_sysmod, a_importlib] h = (.opaque "compound_lit" []))) ∧
    ((a_importlib).truthy = true → ((evalBinOp .lt (defaultCEnv "init_importlib" [a_tstate, a_sysmod] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_InitCore_L4754_fn [a_tstate, a_sysmod, a_importlib] h = (.opaque "compound_lit" []))) ∧
    ((a_importlib).truthy = false → (callCFuncRet c_Python_import_c__PyImport_InitCore_L4754_fn [a_tstate, a_sysmod, a_importlib] h = (.opaque "compound_lit" [])))

theorem c_Python_import_c__PyImport_InitCore_L4754_thm : c_Python_import_c__PyImport_InitCore_L4754_spec := by unfold c_Python_import_c__PyImport_InitCore_L4754_spec c_Python_import_c__PyImport_InitCore_L4754_fn; c_wp

/-- Mirror of `Python/import.c:5372-5378` (`_imp__override_frozen_modules_for_tests_impl`). -/
def c_Python_import_c__imp__override_frozen_modules_for_tests_impl_L5372_fn : CFunc :=
  { name := "_imp__override_frozen_modules_for_tests_impl"
    pyFile := "Python/import.c"
    lineStart := 5372
    lineEnd := 5378
    params := ["module", "override"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignField (.field (.var "interp") "imports") "override_frozen_modules" (.var "override")) (.ret (.call "__cwp_Py_None" [])))) }

def c_Python_import_c__imp__override_frozen_modules_for_tests_impl_L5372_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_override : CVal),
    callCFuncRet c_Python_import_c__imp__override_frozen_modules_for_tests_impl_L5372_fn [a_module, a_override] h = (.opaque "Py_None" [])

theorem c_Python_import_c__imp__override_frozen_modules_for_tests_impl_L5372_thm : c_Python_import_c__imp__override_frozen_modules_for_tests_impl_L5372_spec := by unfold c_Python_import_c__imp__override_frozen_modules_for_tests_impl_L5372_spec c_Python_import_c__imp__override_frozen_modules_for_tests_impl_L5372_fn; c_wp

/-- Mirror of `Python/import.c:5530-5534` (`_imp_exec_dynamic_impl`). -/
def c_Python_import_c__imp_exec_dynamic_impl_L5530_fn : CFunc :=
  { name := "_imp_exec_dynamic_impl"
    pyFile := "Python/import.c"
    lineStart := 5530
    lineEnd := 5534
    params := ["module", "mod"]
    body := (.ret (.call "exec_builtin_or_dynamic" [(.var "mod")])) }

def c_Python_import_c__imp_exec_dynamic_impl_L5530_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_mod : CVal),
    callCFuncRet c_Python_import_c__imp_exec_dynamic_impl_L5530_fn [a_module, a_mod] h = (defaultCEnv "exec_builtin_or_dynamic" [a_mod] h).1

theorem c_Python_import_c__imp_exec_dynamic_impl_L5530_thm : c_Python_import_c__imp_exec_dynamic_impl_L5530_spec := by unfold c_Python_import_c__imp_exec_dynamic_impl_L5530_spec c_Python_import_c__imp_exec_dynamic_impl_L5530_fn; c_wp

/-- Mirror of `Python/import.c:5549-5553` (`_imp_exec_builtin_impl`). -/
def c_Python_import_c__imp_exec_builtin_impl_L5549_fn : CFunc :=
  { name := "_imp_exec_builtin_impl"
    pyFile := "Python/import.c"
    lineStart := 5549
    lineEnd := 5553
    params := ["module", "mod"]
    body := (.ret (.call "exec_builtin_or_dynamic" [(.var "mod")])) }

def c_Python_import_c__imp_exec_builtin_impl_L5549_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_mod : CVal),
    callCFuncRet c_Python_import_c__imp_exec_builtin_impl_L5549_fn [a_module, a_mod] h = (defaultCEnv "exec_builtin_or_dynamic" [a_mod] h).1

theorem c_Python_import_c__imp_exec_builtin_impl_L5549_thm : c_Python_import_c__imp_exec_builtin_impl_L5549_spec := by unfold c_Python_import_c__imp_exec_builtin_impl_L5549_spec c_Python_import_c__imp_exec_builtin_impl_L5549_fn; c_wp

/-- Mirror of `Python/import.c:4901-4910` (`PyImport_ImportModuleAttr`). -/
def c_Python_import_c_PyImport_ImportModuleAttr_L4901_fn : CFunc :=
  { name := "PyImport_ImportModuleAttr"
    pyFile := "Python/import.c"
    lineStart := 4901
    lineEnd := 4910
    params := ["modname", "attrname"]
    body := (.seq (.callAssign "mod" "PyImport_Import" [(.var "modname")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "result" "PyObject_GetAttr" [(.var "mod"), (.var "attrname")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.var "result")))))) }

def c_Python_import_c_PyImport_ImportModuleAttr_L4901_spec : Prop :=
  ∀ (h : CHeap) (a_modname : CVal) (a_attrname : CVal),
    (((evalBinOp .eq (defaultCEnv "PyImport_Import" [a_modname] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ImportModuleAttr_L4901_fn [a_modname, a_attrname] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_Import" [a_modname] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_ImportModuleAttr_L4901_fn [a_modname, a_attrname] h = (defaultCEnv "PyObject_GetAttr" [(defaultCEnv "PyImport_Import" [a_modname] h).1, a_attrname] (defaultCEnv "PyImport_Import" [a_modname] h).2).1))

theorem c_Python_import_c_PyImport_ImportModuleAttr_L4901_thm : c_Python_import_c_PyImport_ImportModuleAttr_L4901_spec := by unfold c_Python_import_c_PyImport_ImportModuleAttr_L4901_spec c_Python_import_c_PyImport_ImportModuleAttr_L4901_fn; c_wp

/-- Mirror of `Python/import.c:4913-4928` (`PyImport_ImportModuleAttrString`). -/
def c_Python_import_c_PyImport_ImportModuleAttrString_L4913_fn : CFunc :=
  { name := "PyImport_ImportModuleAttrString"
    pyFile := "Python/import.c"
    lineStart := 4913
    lineEnd := 4928
    params := ["modname", "attrname"]
    body := (.seq (.callAssign "pmodname" "PyUnicode_FromString" [(.var "modname")]) (.seq (.ifElse (.binop .eq (.var "pmodname") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "pattrname" "PyUnicode_FromString" [(.var "attrname")]) (.seq (.ifElse (.binop .eq (.var "pattrname") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pmodname")])) (.ret (.int 0))) .nop) (.seq (.callAssign "result" "PyImport_ImportModuleAttr" [(.var "pmodname"), (.var "pattrname")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pattrname")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pmodname")])) (.ret (.var "result"))))))))) }

def c_Python_import_c_PyImport_ImportModuleAttrString_L4913_spec : Prop :=
  ∀ (h : CHeap) (a_modname : CVal) (a_attrname : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_modname] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ImportModuleAttrString_L4913_fn [a_modname, a_attrname] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_modname] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_attrname] (defaultCEnv "PyUnicode_FromString" [a_modname] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ImportModuleAttrString_L4913_fn [a_modname, a_attrname] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_modname] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_attrname] (defaultCEnv "PyUnicode_FromString" [a_modname] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_ImportModuleAttrString_L4913_fn [a_modname, a_attrname] h = (defaultCEnv "PyImport_ImportModuleAttr" [(defaultCEnv "PyUnicode_FromString" [a_modname] h).1, (defaultCEnv "PyUnicode_FromString" [a_attrname] (defaultCEnv "PyUnicode_FromString" [a_modname] h).2).1] (defaultCEnv "PyUnicode_FromString" [a_attrname] (defaultCEnv "PyUnicode_FromString" [a_modname] h).2).2).1))

theorem c_Python_import_c_PyImport_ImportModuleAttrString_L4913_thm : c_Python_import_c_PyImport_ImportModuleAttrString_L4913_spec := by unfold c_Python_import_c_PyImport_ImportModuleAttrString_L4913_spec c_Python_import_c_PyImport_ImportModuleAttrString_L4913_fn; c_wp

/-- Mirror of `Python/import.c:4957-4964` (`PyImport_GetLazyImportsFilter`). -/
def c_Python_import_c_PyImport_GetLazyImportsFilter_L4957_fn : CFunc :=
  { name := "PyImport_GetLazyImportsFilter"
    pyFile := "Python/import.c"
    lineStart := 4957
    lineEnd := 4964
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.callAssign "res" "__cwp_Py_XNewRef" [(.field (.field (.var "interp") "imports") "lazy_imports_filter")]) (.ret (.var "res")))) }

def c_Python_import_c_PyImport_GetLazyImportsFilter_L4957_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_import_c_PyImport_GetLazyImportsFilter_L4957_fn [] h = (defaultCEnv "__cwp_Py_XNewRef" [(match (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "lazy_imports_filter" | v => CVal.opaque "field:lazy_imports_filter" [v])] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Python_import_c_PyImport_GetLazyImportsFilter_L4957_thm : c_Python_import_c_PyImport_GetLazyImportsFilter_L4957_spec := by unfold c_Python_import_c_PyImport_GetLazyImportsFilter_L4957_spec c_Python_import_c_PyImport_GetLazyImportsFilter_L4957_fn; c_wp

/-- Mirror of `Python/import.c:4967-4972` (`PyImport_SetLazyImportsMode`). -/
def c_Python_import_c_PyImport_SetLazyImportsMode_L4967_fn : CFunc :=
  { name := "PyImport_SetLazyImportsMode"
    pyFile := "Python/import.c"
    lineStart := 4967
    lineEnd := 4972
    params := ["mode"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignField (.field (.var "interp") "imports") "lazy_imports_mode" (.var "mode")) (.ret (.int 0)))) }

def c_Python_import_c_PyImport_SetLazyImportsMode_L4967_spec : Prop :=
  ∀ (h : CHeap) (a_mode : CVal),
    callCFuncRet c_Python_import_c_PyImport_SetLazyImportsMode_L4967_fn [a_mode] h = (.int 0)

theorem c_Python_import_c_PyImport_SetLazyImportsMode_L4967_thm : c_Python_import_c_PyImport_SetLazyImportsMode_L4967_spec := by unfold c_Python_import_c_PyImport_SetLazyImportsMode_L4967_spec c_Python_import_c_PyImport_SetLazyImportsMode_L4967_fn; c_wp

/-- Mirror of `Python/import.c:4977-4981` (`PyImport_GetLazyImportsMode`). -/
def c_Python_import_c_PyImport_GetLazyImportsMode_L4977_fn : CFunc :=
  { name := "PyImport_GetLazyImportsMode"
    pyFile := "Python/import.c"
    lineStart := 4977
    lineEnd := 4981
    params := []
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.field (.field (.var "interp") "imports") "lazy_imports_mode"))) }

def c_Python_import_c_PyImport_GetLazyImportsMode_L4977_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_import_c_PyImport_GetLazyImportsMode_L4977_fn [] h = (match (match (defaultCEnv "_PyInterpreterState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => (defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o "lazy_imports_mode" | v => CVal.opaque "field:lazy_imports_mode" [v])

theorem c_Python_import_c_PyImport_GetLazyImportsMode_L4977_thm : c_Python_import_c_PyImport_GetLazyImportsMode_L4977_spec := by unfold c_Python_import_c_PyImport_GetLazyImportsMode_L4977_spec c_Python_import_c_PyImport_GetLazyImportsMode_L4977_fn; c_wp

/-- Mirror of `Python/import.c:5014-5020` (`_imp_acquire_lock_impl`). -/
def c_Python_import_c__imp_acquire_lock_impl_L5014_fn : CFunc :=
  { name := "_imp_acquire_lock_impl"
    pyFile := "Python/import.c"
    lineStart := 5014
    lineEnd := 5020
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_PyImport_AcquireLock" [(.var "interp")])) (.ret (.call "__cwp_Py_None" [])))) }

def c_Python_import_c__imp_acquire_lock_impl_L5014_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_import_c__imp_acquire_lock_impl_L5014_fn [a_module] h = (.opaque "Py_None" [])

theorem c_Python_import_c__imp_acquire_lock_impl_L5014_thm : c_Python_import_c__imp_acquire_lock_impl_L5014_spec := by unfold c_Python_import_c__imp_acquire_lock_impl_L5014_spec c_Python_import_c__imp_acquire_lock_impl_L5014_fn; c_wp

/-- Mirror of `Python/import.c:5157-5170` (`_imp_init_frozen_impl`). -/
def c_Python_import_c__imp_init_frozen_impl_L5157_fn : CFunc :=
  { name := "_imp_init_frozen_impl"
    pyFile := "Python/import.c"
    lineStart := 5157
    lineEnd := 5170
    params := ["module", "name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "ret" "PyImport_ImportFrozenModuleObject" [(.var "name")]) (.seq (.ifElse (.binop .lt (.var "ret") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "import_add_module" [(.var "tstate"), (.var "name")])))))) }

def c_Python_import_c__imp_init_frozen_impl_L5157_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "PyImport_ImportFrozenModuleObject" [a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c__imp_init_frozen_impl_L5157_fn [a_module, a_name] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyImport_ImportFrozenModuleObject" [a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_ImportFrozenModuleObject" [a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c__imp_init_frozen_impl_L5157_fn [a_module, a_name] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .lt (defaultCEnv "PyImport_ImportFrozenModuleObject" [a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyImport_ImportFrozenModuleObject" [a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c__imp_init_frozen_impl_L5157_fn [a_module, a_name] h = (defaultCEnv "import_add_module" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_name] (defaultCEnv "PyImport_ImportFrozenModuleObject" [a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1))

theorem c_Python_import_c__imp_init_frozen_impl_L5157_thm : c_Python_import_c__imp_init_frozen_impl_L5157_spec := by unfold c_Python_import_c__imp_init_frozen_impl_L5157_spec c_Python_import_c__imp_init_frozen_impl_L5157_fn; c_wp

/-- Mirror of `Python/import.c:5297-5307` (`_imp_is_frozen_package_impl`). -/
def c_Python_import_c__imp_is_frozen_package_impl_L5297_fn : CFunc :=
  { name := "_imp_is_frozen_package_impl"
    pyFile := "Python/import.c"
    lineStart := 5297
    lineEnd := 5307
    params := ["module", "name"]
    body := (.seq (.callAssign "status" "find_frozen" [(.var "name"), (.unop .addr (.var "info"))]) (.seq (.ifElse (.binop .and (.binop .ne (.var "status") (.var "FROZEN_OKAY")) (.binop .ne (.var "status") (.var "FROZEN_EXCLUDED"))) (.seq (.exprStmt (.call "set_frozen_error" [(.var "status"), (.var "name")])) (.ret (.int 0))) .nop) (.ret (.call "PyBool_FromLong" [(.field (.var "info") "is_package")])))) }

def c_Python_import_c__imp_is_frozen_package_impl_L5297_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_name : CVal),
    (((evalBinOp .and (evalBinOp .ne (defaultCEnv "find_frozen" [a_name, (evalUnOp .addr .null)] h).1 .null) (evalBinOp .ne (defaultCEnv "find_frozen" [a_name, (evalUnOp .addr .null)] h).1 .null))).truthy = true → (callCFuncRet c_Python_import_c__imp_is_frozen_package_impl_L5297_fn [a_module, a_name] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne (defaultCEnv "find_frozen" [a_name, (evalUnOp .addr .null)] h).1 .null) (evalBinOp .ne (defaultCEnv "find_frozen" [a_name, (evalUnOp .addr .null)] h).1 .null))).truthy = false → (callCFuncRet c_Python_import_c__imp_is_frozen_package_impl_L5297_fn [a_module, a_name] h = (defaultCEnv "PyBool_FromLong" [(match .null with | CVal.ptr o => (defaultCEnv "find_frozen" [a_name, (evalUnOp .addr .null)] h).2.fields o "is_package" | v => CVal.opaque "field:is_package" [v])] (defaultCEnv "find_frozen" [a_name, (evalUnOp .addr .null)] h).2).1))

theorem c_Python_import_c__imp_is_frozen_package_impl_L5297_thm : c_Python_import_c__imp_is_frozen_package_impl_L5297_spec := by unfold c_Python_import_c__imp_is_frozen_package_impl_L5297_spec c_Python_import_c__imp_is_frozen_package_impl_L5297_fn; c_wp

/-- Mirror of `Python/import.c:5319-5323` (`_imp_is_builtin_impl`). -/
def c_Python_import_c__imp_is_builtin_impl_L5319_fn : CFunc :=
  { name := "_imp_is_builtin_impl"
    pyFile := "Python/import.c"
    lineStart := 5319
    lineEnd := 5323
    params := ["module", "name"]
    body := (.ret (.call "PyLong_FromLong" [(.call "is_builtin" [(.var "name")])])) }

def c_Python_import_c__imp_is_builtin_impl_L5319_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_name : CVal),
    callCFuncRet c_Python_import_c__imp_is_builtin_impl_L5319_fn [a_module, a_name] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "is_builtin" [a_name] h).1] (defaultCEnv "is_builtin" [a_name] h).2).1

theorem c_Python_import_c__imp_is_builtin_impl_L5319_thm : c_Python_import_c__imp_is_builtin_impl_L5319_spec := by unfold c_Python_import_c__imp_is_builtin_impl_L5319_spec c_Python_import_c__imp_is_builtin_impl_L5319_fn; c_wp

/-- Mirror of `Python/import.c:5335-5344` (`_imp_is_frozen_impl`). -/
def c_Python_import_c__imp_is_frozen_impl_L5335_fn : CFunc :=
  { name := "_imp_is_frozen_impl"
    pyFile := "Python/import.c"
    lineStart := 5335
    lineEnd := 5344
    params := ["module", "name"]
    body := (.seq (.callAssign "status" "find_frozen" [(.var "name"), (.unop .addr (.var "info"))]) (.seq (.ifElse (.binop .ne (.var "status") (.var "FROZEN_OKAY")) (.ret (.call "__cwp_Py_False" [])) .nop) (.ret (.call "__cwp_Py_True" [])))) }

def c_Python_import_c__imp_is_frozen_impl_L5335_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_name : CVal),
    (((evalBinOp .ne (defaultCEnv "find_frozen" [a_name, (evalUnOp .addr .null)] h).1 .null)).truthy = true → (callCFuncRet c_Python_import_c__imp_is_frozen_impl_L5335_fn [a_module, a_name] h = (.bool false))) ∧
    (((evalBinOp .ne (defaultCEnv "find_frozen" [a_name, (evalUnOp .addr .null)] h).1 .null)).truthy = false → (callCFuncRet c_Python_import_c__imp_is_frozen_impl_L5335_fn [a_module, a_name] h = (.bool true)))

theorem c_Python_import_c__imp_is_frozen_impl_L5335_thm : c_Python_import_c__imp_is_frozen_impl_L5335_spec := by unfold c_Python_import_c__imp_is_frozen_impl_L5335_spec c_Python_import_c__imp_is_frozen_impl_L5335_fn; c_wp

/-- Mirror of `Python/import.c:5353-5357` (`_imp__frozen_module_names_impl`). -/
def c_Python_import_c__imp__frozen_module_names_impl_L5353_fn : CFunc :=
  { name := "_imp__frozen_module_names_impl"
    pyFile := "Python/import.c"
    lineStart := 5353
    lineEnd := 5357
    params := ["module"]
    body := (.ret (.call "list_frozen_module_names" [])) }

def c_Python_import_c__imp__frozen_module_names_impl_L5353_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_import_c__imp__frozen_module_names_impl_L5353_fn [a_module] h = (defaultCEnv "list_frozen_module_names" [] h).1

theorem c_Python_import_c__imp__frozen_module_names_impl_L5353_thm : c_Python_import_c__imp__frozen_module_names_impl_L5353_spec := by unfold c_Python_import_c__imp__frozen_module_names_impl_L5353_spec c_Python_import_c__imp__frozen_module_names_impl_L5353_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:511-518` (`CType_Type_clear`). -/
def c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_fn : CFunc :=
  { name := "CType_Type_clear"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 511
    lineEnd := 518
    params := ["self"]
    body := (.seq (.callAssign "info" "_PyStgInfo_FromType_DuringGC" [(.var "self")]) (.seq (.ifElse (.var "info") (.exprStmt (.call "ctype_clear_stginfo" [(.var "info")])) .nop) (.ret (.call "tp_clear" [(.var "self")])))) }

def c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (((defaultCEnv "_PyStgInfo_FromType_DuringGC" [a_self] h).1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_fn [a_self] h = (defaultCEnv "tp_clear" [a_self] (defaultCEnv "ctype_clear_stginfo" [(defaultCEnv "_PyStgInfo_FromType_DuringGC" [a_self] h).1] (defaultCEnv "_PyStgInfo_FromType_DuringGC" [a_self] h).2).2).1)) ∧
    (((defaultCEnv "_PyStgInfo_FromType_DuringGC" [a_self] h).1).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_fn [a_self] h = (defaultCEnv "tp_clear" [a_self] (defaultCEnv "_PyStgInfo_FromType_DuringGC" [a_self] h).2).1))

theorem c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_thm : c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_spec := by unfold c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_spec c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:794-797` (`PyCStructType_init`). -/
def c_Modules__ctypes__ctypes_c_PyCStructType_init_L794_fn : CFunc :=
  { name := "PyCStructType_init"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 794
    lineEnd := 797
    params := ["self", "args", "kwds"]
    body := (.ret (.call "StructUnionType_init" [(.var "self"), (.var "args"), (.var "kwds"), (.int 1)])) }

def c_Modules__ctypes__ctypes_c_PyCStructType_init_L794_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_PyCStructType_init_L794_fn [a_self, a_args, a_kwds] h = (defaultCEnv "StructUnionType_init" [a_self, a_args, a_kwds, (CVal.int 1)] h).1

theorem c_Modules__ctypes__ctypes_c_PyCStructType_init_L794_thm : c_Modules__ctypes__ctypes_c_PyCStructType_init_L794_spec := by unfold c_Modules__ctypes__ctypes_c_PyCStructType_init_L794_spec c_Modules__ctypes__ctypes_c_PyCStructType_init_L794_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:800-803` (`UnionType_init`). -/
def c_Modules__ctypes__ctypes_c_UnionType_init_L800_fn : CFunc :=
  { name := "UnionType_init"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 800
    lineEnd := 803
    params := ["self", "args", "kwds"]
    body := (.ret (.call "StructUnionType_init" [(.var "self"), (.var "args"), (.var "kwds"), (.int 0)])) }

def c_Modules__ctypes__ctypes_c_UnionType_init_L800_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_UnionType_init_L800_fn [a_self, a_args, a_kwds] h = (defaultCEnv "StructUnionType_init" [a_self, a_args, a_kwds, (CVal.int 0)] h).1

theorem c_Modules__ctypes__ctypes_c_UnionType_init_L800_thm : c_Modules__ctypes__ctypes_c_UnionType_init_L800_spec := by unfold c_Modules__ctypes__ctypes_c_UnionType_init_L800_spec c_Modules__ctypes__ctypes_c_UnionType_init_L800_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:1144-1152` (`CType_Type_repeat`). -/
def c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_fn : CFunc :=
  { name := "CType_Type_repeat"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1144
    lineEnd := 1152
    params := ["self", "length"]
    body := (.seq (.ifElse (.binop .lt (.var "length") (.int 0)) (.ret (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Array length must be >= 0, not %zd"), (.var "length")])) .nop) (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.ret (.call "PyCArrayType_from_ctype" [(.var "st"), (.var "self"), (.var "length")])))) }

def c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_length : CVal),
    (((evalBinOp .lt a_length (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_fn [a_self, a_length] h = (defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "Array length must be >= 0, not %zd"), a_length] h).1)) ∧
    (((evalBinOp .lt a_length (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_fn [a_self, a_length] h = (defaultCEnv "PyCArrayType_from_ctype" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_self] h).1] (defaultCEnv "_Py_TYPE_impl" [a_self] h).2).1, a_self, a_length] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_self] h).1] (defaultCEnv "_Py_TYPE_impl" [a_self] h).2).2).1))

theorem c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_thm : c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_spec := by unfold c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_spec c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:1170-1173` (`PyCStructType_setattro`). -/
def c_Modules__ctypes__ctypes_c_PyCStructType_setattro_L1170_fn : CFunc :=
  { name := "PyCStructType_setattro"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1170
    lineEnd := 1173
    params := ["self", "key", "value"]
    body := (.ret (.call "_structunion_setattro" [(.var "self"), (.var "key"), (.var "value"), (.int 1)])) }

def c_Modules__ctypes__ctypes_c_PyCStructType_setattro_L1170_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal) (a_value : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_PyCStructType_setattro_L1170_fn [a_self, a_key, a_value] h = (defaultCEnv "_structunion_setattro" [a_self, a_key, a_value, (CVal.int 1)] h).1

theorem c_Modules__ctypes__ctypes_c_PyCStructType_setattro_L1170_thm : c_Modules__ctypes__ctypes_c_PyCStructType_setattro_L1170_spec := by unfold c_Modules__ctypes__ctypes_c_PyCStructType_setattro_L1170_spec c_Modules__ctypes__ctypes_c_PyCStructType_setattro_L1170_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:1176-1179` (`UnionType_setattro`). -/
def c_Modules__ctypes__ctypes_c_UnionType_setattro_L1176_fn : CFunc :=
  { name := "UnionType_setattro"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1176
    lineEnd := 1179
    params := ["self", "key", "value"]
    body := (.ret (.call "_structunion_setattro" [(.var "self"), (.var "key"), (.var "value"), (.int 0)])) }

def c_Modules__ctypes__ctypes_c_UnionType_setattro_L1176_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal) (a_value : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_UnionType_setattro_L1176_fn [a_self, a_key, a_value] h = (defaultCEnv "_structunion_setattro" [a_self, a_key, a_value, (CVal.int 0)] h).1

theorem c_Modules__ctypes__ctypes_c_UnionType_setattro_L1176_thm : c_Modules__ctypes__ctypes_c_UnionType_setattro_L1176_spec := by unfold c_Modules__ctypes__ctypes_c_UnionType_setattro_L1176_spec c_Modules__ctypes__ctypes_c_UnionType_setattro_L1176_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:1521-1525` (`_ctypes_PyCArrayType_Type_raw_get_impl`). -/
def c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_get_impl_L1521_fn : CFunc :=
  { name := "_ctypes_PyCArrayType_Type_raw_get_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1521
    lineEnd := 1525
    params := ["self"]
    body := (.ret (.call "PyBytes_FromStringAndSize" [(.field (.var "self") "b_ptr"), (.field (.var "self") "b_size")])) }

def c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_get_impl_L1521_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_get_impl_L1521_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyBytes_FromStringAndSize" [(h.fields o_self "b_ptr"), (h.fields o_self "b_size")] h).1

theorem c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_get_impl_L1521_thm : c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_get_impl_L1521_spec := by unfold c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_get_impl_L1521_spec c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_get_impl_L1521_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:1613-1620` (`WCharArray_get_value`). -/
def c_Modules__ctypes__ctypes_c_WCharArray_get_value_L1613_fn : CFunc :=
  { name := "WCharArray_get_value"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1613
    lineEnd := 1620
    params := ["op", "_unused_ignored"]
    body := (.seq (.callAssign "res" "WCharArray_get_value_lock_held" [(.var "op")]) (.ret (.var "res"))) }

def c_Modules__ctypes__ctypes_c_WCharArray_get_value_L1613_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_WCharArray_get_value_L1613_fn [a_op, a__unused_ignored] h = (defaultCEnv "WCharArray_get_value_lock_held" [a_op] h).1

theorem c_Modules__ctypes__ctypes_c_WCharArray_get_value_L1613_thm : c_Modules__ctypes__ctypes_c_WCharArray_get_value_L1613_spec := by unfold c_Modules__ctypes__ctypes_c_WCharArray_get_value_L1613_spec c_Modules__ctypes__ctypes_c_WCharArray_get_value_L1613_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:1658-1665` (`WCharArray_set_value`). -/
def c_Modules__ctypes__ctypes_c_WCharArray_set_value_L1658_fn : CFunc :=
  { name := "WCharArray_set_value"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1658
    lineEnd := 1665
    params := ["op", "value", "_unused_ignored"]
    body := (.seq (.callAssign "rc" "WCharArray_set_value_lock_held" [(.var "op"), (.var "value")]) (.ret (.var "rc"))) }

def c_Modules__ctypes__ctypes_c_WCharArray_set_value_L1658_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_value : CVal) (a__unused_ignored : CVal),
    callCFuncRet c_Modules__ctypes__ctypes_c_WCharArray_set_value_L1658_fn [a_op, a_value, a__unused_ignored] h = (defaultCEnv "WCharArray_set_value_lock_held" [a_op, a_value] h).1

theorem c_Modules__ctypes__ctypes_c_WCharArray_set_value_L1658_thm : c_Modules__ctypes__ctypes_c_WCharArray_set_value_L1658_spec := by unfold c_Modules__ctypes__ctypes_c_WCharArray_set_value_L1658_spec c_Modules__ctypes__ctypes_c_WCharArray_set_value_L1658_fn; c_wp

/-- Mirror of `Modules/_ctypes/_ctypes.c:2928-2935` (`GetKeepedObjects`). -/
def c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_fn : CFunc :=
  { name := "GetKeepedObjects"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 2928
    lineEnd := 2935
    params := ["target"]
    body := (.seq (.callAssign "container" "PyCData_GetContainer" [(.var "target")]) (.seq (.ifElse (.binop .eq (.var "container") (.int 0)) (.ret (.int 0)) .nop) (.ret (.field (.var "container") "b_objects")))) }

def c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_spec : Prop :=
  ∀ (h : CHeap) (a_target : CVal),
    (((evalBinOp .eq (defaultCEnv "PyCData_GetContainer" [a_target] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_fn [a_target] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyCData_GetContainer" [a_target] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_fn [a_target] h = (match (defaultCEnv "PyCData_GetContainer" [a_target] h).1 with | CVal.ptr o => ((defaultCEnv "PyCData_GetContainer" [a_target] h).2.fields o "b_objects", (defaultCEnv "PyCData_GetContainer" [a_target] h).2) | _ => (CVal.opaque (toString "field:" ++ toString "b_objects") [(defaultCEnv "PyCData_GetContainer" [a_target] h).1], (defaultCEnv "PyCData_GetContainer" [a_target] h).2)).1))

theorem c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_thm : c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_spec := by unfold c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_spec c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-import-c-PyImport-ExecCodeModuleEx-L2797"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ExecCodeModuleEx"]
    statement := "PyImport_ExecCodeModuleEx satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:2797-2801"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ExecCodeModuleEx_L2797_spec
    thm := some ``c_Python_import_c_PyImport_ExecCodeModuleEx_L2797_thm },
  { id := "c-wp-Python-import-c-update-compiled-module-L2960"
    pyFile := "Python/import.c"
    pyFns := ["update_compiled_module"]
    statement := "update_compiled_module satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:2960-2971"
    status := .proven
    prop := ``c_Python_import_c_update_compiled_module_L2960_spec
    thm := some ``c_Python_import_c_update_compiled_module_L2960_thm },
  { id := "c-wp-Python-import-c-PyImport-ImportFrozenModule-L3351"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ImportFrozenModule"]
    statement := "PyImport_ImportFrozenModule satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:3351-3361"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ImportFrozenModule_L3351_spec
    thm := some ``c_Python_import_c_PyImport_ImportFrozenModule_L3351_thm },
  { id := "c-wp-Python-import-c-PyImport-GetImporter-L3595"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_GetImporter"]
    statement := "PyImport_GetImporter satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:3595-3611"
    status := .proven
    prop := ``c_Python_import_c_PyImport_GetImporter_L3595_spec
    thm := some ``c_Python_import_c_PyImport_GetImporter_L3595_thm },
  { id := "c-wp-Python-import-c-PyImport-ImportModule-L3653"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ImportModule"]
    statement := "PyImport_ImportModule satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:3653-3664"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ImportModule_L3653_spec
    thm := some ``c_Python_import_c_PyImport_ImportModule_L3653_thm },
  { id := "c-wp-Python-import-c-PyImport-ImportModuleNoBlock-L3678"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ImportModuleNoBlock"]
    statement := "PyImport_ImportModuleNoBlock satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:3678-3688"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_spec
    thm := some ``c_Python_import_c_PyImport_ImportModuleNoBlock_L3678_thm },
  { id := "c-wp-Python-import-c-lazy-submodule-matches-L4374"
    pyFile := "Python/import.c"
    pyFns := ["lazy_submodule_matches"]
    statement := "lazy_submodule_matches satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:4374-4377"
    status := .proven
    prop := ``c_Python_import_c_lazy_submodule_matches_L4374_spec
    thm := some ``c_Python_import_c_lazy_submodule_matches_L4374_thm },
  { id := "c-wp-Python-import-c-PyImport-ImportModuleLevel-L4586"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ImportModuleLevel"]
    statement := "PyImport_ImportModuleLevel satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:4586-4597"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ImportModuleLevel_L4586_spec
    thm := some ``c_Python_import_c_PyImport_ImportModuleLevel_L4586_thm },
  { id := "c-wp-Python-import-c-PyImport-Fini-L4726"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_Fini"]
    statement := "_PyImport_Fini satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:4726-4735"
    status := .proven
    prop := ``c_Python_import_c__PyImport_Fini_L4726_spec
    thm := some ``c_Python_import_c__PyImport_Fini_L4726_thm },
  { id := "c-wp-Python-import-c-PyImport-Fini2-L4738"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_Fini2"]
    statement := "_PyImport_Fini2 satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:4738-4746"
    status := .proven
    prop := ``c_Python_import_c__PyImport_Fini2_L4738_spec
    thm := some ``c_Python_import_c__PyImport_Fini2_L4738_thm },
  { id := "c-wp-Python-import-c-PyImport-InitCore-L4754"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_InitCore"]
    statement := "_PyImport_InitCore satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:4754-4767"
    status := .proven
    prop := ``c_Python_import_c__PyImport_InitCore_L4754_spec
    thm := some ``c_Python_import_c__PyImport_InitCore_L4754_thm },
  { id := "c-wp-Python-import-c-imp-override-frozen-modules-for-tests-impl-L5372"
    pyFile := "Python/import.c"
    pyFns := ["_imp__override_frozen_modules_for_tests_impl"]
    statement := "_imp__override_frozen_modules_for_tests_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:5372-5378"
    status := .proven
    prop := ``c_Python_import_c__imp__override_frozen_modules_for_tests_impl_L5372_spec
    thm := some ``c_Python_import_c__imp__override_frozen_modules_for_tests_impl_L5372_thm },
  { id := "c-wp-Python-import-c-imp-exec-dynamic-impl-L5530"
    pyFile := "Python/import.c"
    pyFns := ["_imp_exec_dynamic_impl"]
    statement := "_imp_exec_dynamic_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:5530-5534"
    status := .proven
    prop := ``c_Python_import_c__imp_exec_dynamic_impl_L5530_spec
    thm := some ``c_Python_import_c__imp_exec_dynamic_impl_L5530_thm },
  { id := "c-wp-Python-import-c-imp-exec-builtin-impl-L5549"
    pyFile := "Python/import.c"
    pyFns := ["_imp_exec_builtin_impl"]
    statement := "_imp_exec_builtin_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:5549-5553"
    status := .proven
    prop := ``c_Python_import_c__imp_exec_builtin_impl_L5549_spec
    thm := some ``c_Python_import_c__imp_exec_builtin_impl_L5549_thm },
  { id := "c-wp-Python-import-c-PyImport-ImportModuleAttr-L4901"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ImportModuleAttr"]
    statement := "PyImport_ImportModuleAttr satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:4901-4910"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ImportModuleAttr_L4901_spec
    thm := some ``c_Python_import_c_PyImport_ImportModuleAttr_L4901_thm },
  { id := "c-wp-Python-import-c-PyImport-ImportModuleAttrString-L4913"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ImportModuleAttrString"]
    statement := "PyImport_ImportModuleAttrString satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:4913-4928"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ImportModuleAttrString_L4913_spec
    thm := some ``c_Python_import_c_PyImport_ImportModuleAttrString_L4913_thm },
  { id := "c-wp-Python-import-c-PyImport-GetLazyImportsFilter-L4957"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_GetLazyImportsFilter"]
    statement := "PyImport_GetLazyImportsFilter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:4957-4964"
    status := .proven
    prop := ``c_Python_import_c_PyImport_GetLazyImportsFilter_L4957_spec
    thm := some ``c_Python_import_c_PyImport_GetLazyImportsFilter_L4957_thm },
  { id := "c-wp-Python-import-c-PyImport-SetLazyImportsMode-L4967"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_SetLazyImportsMode"]
    statement := "PyImport_SetLazyImportsMode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:4967-4972"
    status := .proven
    prop := ``c_Python_import_c_PyImport_SetLazyImportsMode_L4967_spec
    thm := some ``c_Python_import_c_PyImport_SetLazyImportsMode_L4967_thm },
  { id := "c-wp-Python-import-c-PyImport-GetLazyImportsMode-L4977"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_GetLazyImportsMode"]
    statement := "PyImport_GetLazyImportsMode satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:4977-4981"
    status := .proven
    prop := ``c_Python_import_c_PyImport_GetLazyImportsMode_L4977_spec
    thm := some ``c_Python_import_c_PyImport_GetLazyImportsMode_L4977_thm },
  { id := "c-wp-Python-import-c-imp-acquire-lock-impl-L5014"
    pyFile := "Python/import.c"
    pyFns := ["_imp_acquire_lock_impl"]
    statement := "_imp_acquire_lock_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:5014-5020"
    status := .proven
    prop := ``c_Python_import_c__imp_acquire_lock_impl_L5014_spec
    thm := some ``c_Python_import_c__imp_acquire_lock_impl_L5014_thm },
  { id := "c-wp-Python-import-c-imp-init-frozen-impl-L5157"
    pyFile := "Python/import.c"
    pyFns := ["_imp_init_frozen_impl"]
    statement := "_imp_init_frozen_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:5157-5170"
    status := .proven
    prop := ``c_Python_import_c__imp_init_frozen_impl_L5157_spec
    thm := some ``c_Python_import_c__imp_init_frozen_impl_L5157_thm },
  { id := "c-wp-Python-import-c-imp-is-frozen-package-impl-L5297"
    pyFile := "Python/import.c"
    pyFns := ["_imp_is_frozen_package_impl"]
    statement := "_imp_is_frozen_package_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:5297-5307"
    status := .proven
    prop := ``c_Python_import_c__imp_is_frozen_package_impl_L5297_spec
    thm := some ``c_Python_import_c__imp_is_frozen_package_impl_L5297_thm },
  { id := "c-wp-Python-import-c-imp-is-builtin-impl-L5319"
    pyFile := "Python/import.c"
    pyFns := ["_imp_is_builtin_impl"]
    statement := "_imp_is_builtin_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:5319-5323"
    status := .proven
    prop := ``c_Python_import_c__imp_is_builtin_impl_L5319_spec
    thm := some ``c_Python_import_c__imp_is_builtin_impl_L5319_thm },
  { id := "c-wp-Python-import-c-imp-is-frozen-impl-L5335"
    pyFile := "Python/import.c"
    pyFns := ["_imp_is_frozen_impl"]
    statement := "_imp_is_frozen_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:5335-5344"
    status := .proven
    prop := ``c_Python_import_c__imp_is_frozen_impl_L5335_spec
    thm := some ``c_Python_import_c__imp_is_frozen_impl_L5335_thm },
  { id := "c-wp-Python-import-c-imp-frozen-module-names-impl-L5353"
    pyFile := "Python/import.c"
    pyFns := ["_imp__frozen_module_names_impl"]
    statement := "_imp__frozen_module_names_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:5353-5357"
    status := .proven
    prop := ``c_Python_import_c__imp__frozen_module_names_impl_L5353_spec
    thm := some ``c_Python_import_c__imp__frozen_module_names_impl_L5353_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-CType-Type-clear-L511"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["CType_Type_clear"]
    statement := "CType_Type_clear satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:511-518"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_spec
    thm := some ``c_Modules__ctypes__ctypes_c_CType_Type_clear_L511_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCStructType-init-L794"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCStructType_init"]
    statement := "PyCStructType_init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:794-797"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCStructType_init_L794_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCStructType_init_L794_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-UnionType-init-L800"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["UnionType_init"]
    statement := "UnionType_init satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:800-803"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_UnionType_init_L800_spec
    thm := some ``c_Modules__ctypes__ctypes_c_UnionType_init_L800_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-CType-Type-repeat-L1144"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["CType_Type_repeat"]
    statement := "CType_Type_repeat satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1144-1152"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_spec
    thm := some ``c_Modules__ctypes__ctypes_c_CType_Type_repeat_L1144_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCStructType-setattro-L1170"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCStructType_setattro"]
    statement := "PyCStructType_setattro satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:1170-1173"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCStructType_setattro_L1170_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCStructType_setattro_L1170_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-UnionType-setattro-L1176"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["UnionType_setattro"]
    statement := "UnionType_setattro satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:1176-1179"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_UnionType_setattro_L1176_spec
    thm := some ``c_Modules__ctypes__ctypes_c_UnionType_setattro_L1176_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctypes-PyCArrayType-Type-raw-get-impl-L1521"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_ctypes_PyCArrayType_Type_raw_get_impl"]
    statement := "_ctypes_PyCArrayType_Type_raw_get_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:1521-1525"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_get_impl_L1521_spec
    thm := some ``c_Modules__ctypes__ctypes_c__ctypes_PyCArrayType_Type_raw_get_impl_L1521_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-WCharArray-get-value-L1613"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["WCharArray_get_value"]
    statement := "WCharArray_get_value satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:1613-1620"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_WCharArray_get_value_L1613_spec
    thm := some ``c_Modules__ctypes__ctypes_c_WCharArray_get_value_L1613_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-WCharArray-set-value-L1658"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["WCharArray_set_value"]
    statement := "WCharArray_set_value satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:1658-1665"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_WCharArray_set_value_L1658_spec
    thm := some ``c_Modules__ctypes__ctypes_c_WCharArray_set_value_L1658_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-GetKeepedObjects-L2928"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["GetKeepedObjects"]
    statement := "GetKeepedObjects satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:2928-2935"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_spec
    thm := some ``c_Modules__ctypes__ctypes_c_GetKeepedObjects_L2928_thm }
]

end PyLean.CWP.CWave15b
