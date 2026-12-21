import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave8b

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/moduleobject.c:263-272` (`PyModule_New`). -/
def c_Objects_moduleobject_c_PyModule_New_L263_fn : CFunc :=
  { name := "PyModule_New"
    pyFile := "Objects/moduleobject.c"
    lineStart := 263
    lineEnd := 272
    params := ["name"]
    body := (.seq (.callAssign "nameobj" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "module" "PyModule_NewObject" [(.var "nameobj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "nameobj")])) (.ret (.var "module")))))) }

def c_Objects_moduleobject_c_PyModule_New_L263_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_New_L263_fn [a_name] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_New_L263_fn [a_name] h = (defaultCEnv "PyModule_NewObject" [(defaultCEnv "PyUnicode_FromString" [a_name] h).1] (defaultCEnv "PyUnicode_FromString" [a_name] h).2).1))

theorem c_Objects_moduleobject_c_PyModule_New_L263_thm : c_Objects_moduleobject_c_PyModule_New_L263_spec := by unfold c_Objects_moduleobject_c_PyModule_New_L263_spec c_Objects_moduleobject_c_PyModule_New_L263_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:279-292` (`check_api_version`). -/
def c_Objects_moduleobject_c_check_api_version_L279_fn : CFunc :=
  { name := "check_api_version"
    pyFile := "Objects/moduleobject.c"
    lineStart := 279
    lineEnd := 292
    params := ["name", "module_api_version"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "module_api_version") (.int 1013)) (.binop .ne (.var "module_api_version") (.int 3))) (.seq (.callAssign "err" "PyErr_WarnFormat" [(.var "PyExc_RuntimeWarning"), (.int 1), (.str "Python C API version mismatch for module %.100s: This Python has API version %d,"), (.var "name"), (.int 1013), (.var "name"), (.var "module_api_version")]) (.ifElse (.var "err") (.ret (.int 0)) .nop)) .nop) (.ret (.int 1))) }

def c_Objects_moduleobject_c_check_api_version_L279_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_module_api_version : CVal),
    (((evalBinOp .and (evalBinOp .ne a_module_api_version (.int 1013)) (evalBinOp .ne a_module_api_version (.int 3)))).truthy = true → ((defaultCEnv "PyErr_WarnFormat" [.null, (.int 1), (.str "Python C API version mismatch for module %.100s: This Python has API version %d,"), a_name, (.int 1013), a_name, a_module_api_version] h).1).truthy = true → (callCFuncRet c_Objects_moduleobject_c_check_api_version_L279_fn [a_name, a_module_api_version] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .ne a_module_api_version (.int 1013)) (evalBinOp .ne a_module_api_version (.int 3)))).truthy = true → ((defaultCEnv "PyErr_WarnFormat" [.null, (.int 1), (.str "Python C API version mismatch for module %.100s: This Python has API version %d,"), a_name, (.int 1013), a_name, a_module_api_version] h).1).truthy = false → (callCFuncRet c_Objects_moduleobject_c_check_api_version_L279_fn [a_name, a_module_api_version] h = (.int 1))) ∧
    (((evalBinOp .and (evalBinOp .ne a_module_api_version (.int 1013)) (evalBinOp .ne a_module_api_version (.int 3)))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_check_api_version_L279_fn [a_name, a_module_api_version] h = (.int 1)))

theorem c_Objects_moduleobject_c_check_api_version_L279_thm : c_Objects_moduleobject_c_check_api_version_L279_spec := by unfold c_Objects_moduleobject_c_check_api_version_L279_spec c_Objects_moduleobject_c_check_api_version_L279_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:324-332` (`PyModule_Create2`). -/
def c_Objects_moduleobject_c_PyModule_Create2_L324_fn : CFunc :=
  { name := "PyModule_Create2"
    pyFile := "Objects/moduleobject.c"
    lineStart := 324
    lineEnd := 332
    params := ["module", "module_api_version"]
    body := (.seq (.ifElse (.unop .not (.call "_PyImport_IsInitialized" [(.call "_PyInterpreterState_GET" [])])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "Python import machinery not initialized")])) (.ret (.int 0))) .nop) (.ret (.call "_PyModule_CreateInitialized" [(.var "module"), (.var "module_api_version")]))) }

def c_Objects_moduleobject_c_PyModule_Create2_L324_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_module_api_version : CVal),
    (((evalUnOp .not (defaultCEnv "_PyImport_IsInitialized" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_PyModule_Create2_L324_fn [a_module, a_module_api_version] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_PyModule_Create2_L324_fn [a_module, a_module_api_version] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyImport_IsInitialized" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_Create2_L324_fn [a_module, a_module_api_version] h = (defaultCEnv "_PyModule_CreateInitialized" [a_module, a_module_api_version] (defaultCEnv "_PyImport_IsInitialized" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1))

theorem c_Objects_moduleobject_c_PyModule_Create2_L324_thm : c_Objects_moduleobject_c_PyModule_Create2_L324_spec := by unfold c_Objects_moduleobject_c_PyModule_Create2_L324_spec c_Objects_moduleobject_c_PyModule_Create2_L324_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:335-343` (`module_copy_members_from_deflike`). -/
def c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_fn : CFunc :=
  { name := "module_copy_members_from_deflike"
    pyFile := "Objects/moduleobject.c"
    lineStart := 335
    lineEnd := 343
    params := ["md", "def_like"]
    body := (.seq (.assignField (.var "md") "md_state_size" (.field (.var "def_like") "m_size")) (.seq (.assignField (.var "md") "md_state_traverse" (.field (.var "def_like") "m_traverse")) (.seq (.assignField (.var "md") "md_state_clear" (.field (.var "def_like") "m_clear")) (.assignField (.var "md") "md_state_free" (.field (.var "def_like") "m_free"))))) }

def c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_spec : Prop :=
  ∀ (h : CHeap) (o_md : Nat) (o_def_like : Nat),
    (callCFuncHeap c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_fn [(.ptr o_md), (.ptr o_def_like)] h).fields o_md "md_state_size" = (h.fields o_def_like "m_size") ∧
    (callCFuncHeap c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_fn [(.ptr o_md), (.ptr o_def_like)] h).fields o_md "md_state_traverse" = ((h.setField o_md "md_state_size" (h.fields o_def_like "m_size")).fields o_def_like "m_traverse") ∧
    (callCFuncHeap c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_fn [(.ptr o_md), (.ptr o_def_like)] h).fields o_md "md_state_clear" = (((h.setField o_md "md_state_size" (h.fields o_def_like "m_size")).setField o_md "md_state_traverse" ((h.setField o_md "md_state_size" (h.fields o_def_like "m_size")).fields o_def_like "m_traverse")).fields o_def_like "m_clear") ∧
    (∀ f' : String, f' ≠ "md_state_clear" → f' ≠ "md_state_free" → f' ≠ "md_state_size" → f' ≠ "md_state_traverse" → (callCFuncHeap c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_fn [(.ptr o_md), (.ptr o_def_like)] h).fields o_md f' = h.fields o_md f')

theorem c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_thm : c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_spec := by unfold c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_spec c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:670-674` (`PyModule_FromDefAndSpec2`). -/
def c_Objects_moduleobject_c_PyModule_FromDefAndSpec2_L670_fn : CFunc :=
  { name := "PyModule_FromDefAndSpec2"
    pyFile := "Objects/moduleobject.c"
    lineStart := 670
    lineEnd := 674
    params := ["def", "spec", "module_api_version"]
    body := (.seq (.exprStmt (.call "PyModuleDef_Init" [(.var "def")])) (.ret (.call "module_from_slots_and_spec" [(.int 0), (.var "spec"), (.var "module_api_version"), (.var "def")]))) }

def c_Objects_moduleobject_c_PyModule_FromDefAndSpec2_L670_spec : Prop :=
  ∀ (h : CHeap) (a_def : CVal) (a_spec : CVal) (a_module_api_version : CVal),
    callCFuncRet c_Objects_moduleobject_c_PyModule_FromDefAndSpec2_L670_fn [a_def, a_spec, a_module_api_version] h = (defaultCEnv "module_from_slots_and_spec" [(.int 0), a_spec, a_module_api_version, a_def] (defaultCEnv "PyModuleDef_Init" [a_def] h).2).1

theorem c_Objects_moduleobject_c_PyModule_FromDefAndSpec2_L670_thm : c_Objects_moduleobject_c_PyModule_FromDefAndSpec2_L670_spec := by unfold c_Objects_moduleobject_c_PyModule_FromDefAndSpec2_L670_spec c_Objects_moduleobject_c_PyModule_FromDefAndSpec2_L670_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:677-688` (`PyModule_FromSlotsAndSpec`). -/
def c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_fn : CFunc :=
  { name := "PyModule_FromSlotsAndSpec"
    pyFile := "Objects/moduleobject.c"
    lineStart := 677
    lineEnd := 688
    params := ["slots", "spec"]
    body := (.seq (.ifElse (.unop .not (.var "slots")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "PyModule_FromSlotsAndSpec called with NULL slots")])) (.ret (.int 0))) .nop) (.ret (.call "module_from_slots_and_spec" [(.var "slots"), (.var "spec"), (.int 1013), (.int 0)]))) }

def c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_spec : Prop :=
  ∀ (h : CHeap) (a_slots : CVal) (a_spec : CVal),
    (((evalUnOp .not a_slots)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_fn [a_slots, a_spec] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_fn [a_slots, a_spec] h = (.int 0))) ∧
    (((evalUnOp .not a_slots)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_fn [a_slots, a_spec] h = (defaultCEnv "module_from_slots_and_spec" [a_slots, a_spec, (.int 1013), (.int 0)] h).1))

theorem c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_thm : c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_spec := by unfold c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_spec c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:705-725` (`run_exec_func`). -/
def c_Objects_moduleobject_c_run_exec_func_L705_fn : CFunc :=
  { name := "run_exec_func"
    pyFile := "Objects/moduleobject.c"
    lineStart := 705
    lineEnd := 725
    params := ["module", "exec"]
    body := (.seq (.callAssign "ret" "exec" [(.var "module")]) (.seq (.ifElse (.binop .ne (.var "ret") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SystemError"), (.str "execution of %R failed without setting an exception"), (.var "module")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "_PyErr_FormatFromCause" [(.var "PyExc_SystemError"), (.str "execution of module %R raised unreported exception"), (.var "module")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Objects_moduleobject_c_run_exec_func_L705_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_exec : CVal),
    (((evalBinOp .ne (defaultCEnv "exec" [a_module] h).1 (.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "exec" [a_module] h).2).1)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_run_exec_func_L705_fn [a_module, a_exec] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_run_exec_func_L705_fn [a_module, a_exec] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "exec" [a_module] h).1 (.int 0))).truthy = true → ((evalUnOp .not (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "exec" [a_module] h).2).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_run_exec_func_L705_fn [a_module, a_exec] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "exec" [a_module] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "exec" [a_module] h).2).1).truthy = true → (callCFuncRet c_Objects_moduleobject_c_run_exec_func_L705_fn [a_module, a_exec] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ne (defaultCEnv "exec" [a_module] h).1 (.int 0))).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "exec" [a_module] h).2).1).truthy = false → (callCFuncRet c_Objects_moduleobject_c_run_exec_func_L705_fn [a_module, a_exec] h = (.int 0)))

theorem c_Objects_moduleobject_c_run_exec_func_L705_thm : c_Objects_moduleobject_c_run_exec_func_L705_spec := by unfold c_Objects_moduleobject_c_run_exec_func_L705_spec c_Objects_moduleobject_c_run_exec_func_L705_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:752-768` (`PyModule_Exec`). -/
def c_Objects_moduleobject_c_PyModule_Exec_L752_fn : CFunc :=
  { name := "PyModule_Exec"
    pyFile := "Objects/moduleobject.c"
    lineStart := 752
    lineEnd := 768
    params := ["module"]
    body := (.seq (.ifElse (.binop .lt (.call "alloc_state" [(.var "module")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "md" (.var "module")) (.seq (.ifElse (.field (.var "md") "md_exec") (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "run_exec_func" [(.var "module"), (.field (.var "md") "md_exec")]))) .nop) (.seq (.callAssign "def" "_PyModule_GetDefOrNull" [(.var "module")]) (.seq (.ifElse (.var "def") (.ret (.call "PyModule_ExecDef" [(.var "module"), (.var "def")])) .nop) (.ret (.int 0))))))) }

def c_Objects_moduleobject_c_PyModule_Exec_L752_spec : Prop :=
  ∀ (h : CHeap) (o_module : Nat),
    (((evalBinOp .lt (defaultCEnv "alloc_state" [(.ptr o_module)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_Exec_L752_fn [(.ptr o_module)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "alloc_state" [(.ptr o_module)] h).1 (.int 0))).truthy = false → (((defaultCEnv "alloc_state" [(.ptr o_module)] h).2.fields o_module "md_exec")).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_Exec_L752_fn [(.ptr o_module)] h = (defaultCEnv "run_exec_func" [(.ptr o_module), ((defaultCEnv "alloc_state" [(.ptr o_module)] h).2.fields o_module "md_exec")] (defaultCEnv "alloc_state" [(.ptr o_module)] h).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "alloc_state" [(.ptr o_module)] h).1 (.int 0))).truthy = false → (((defaultCEnv "alloc_state" [(.ptr o_module)] h).2.fields o_module "md_exec")).truthy = false → ((defaultCEnv "_PyModule_GetDefOrNull" [(.ptr o_module)] (defaultCEnv "alloc_state" [(.ptr o_module)] h).2).1).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_Exec_L752_fn [(.ptr o_module)] h = (defaultCEnv "PyModule_ExecDef" [(.ptr o_module), (defaultCEnv "_PyModule_GetDefOrNull" [(.ptr o_module)] (defaultCEnv "alloc_state" [(.ptr o_module)] h).2).1] (defaultCEnv "_PyModule_GetDefOrNull" [(.ptr o_module)] (defaultCEnv "alloc_state" [(.ptr o_module)] h).2).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "alloc_state" [(.ptr o_module)] h).1 (.int 0))).truthy = false → (((defaultCEnv "alloc_state" [(.ptr o_module)] h).2.fields o_module "md_exec")).truthy = false → ((defaultCEnv "_PyModule_GetDefOrNull" [(.ptr o_module)] (defaultCEnv "alloc_state" [(.ptr o_module)] h).2).1).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_Exec_L752_fn [(.ptr o_module)] h = (.int 0)))

theorem c_Objects_moduleobject_c_PyModule_Exec_L752_thm : c_Objects_moduleobject_c_PyModule_Exec_L752_spec := by unfold c_Objects_moduleobject_c_PyModule_Exec_L752_spec c_Objects_moduleobject_c_PyModule_Exec_L752_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:802-813` (`PyModule_AddFunctions`). -/
def c_Objects_moduleobject_c_PyModule_AddFunctions_L802_fn : CFunc :=
  { name := "PyModule_AddFunctions"
    pyFile := "Objects/moduleobject.c"
    lineStart := 802
    lineEnd := 813
    params := ["m", "functions"]
    body := (.seq (.callAssign "name" "PyModule_GetNameObject" [(.var "m")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "_add_methods_to_object" [(.var "m"), (.var "name"), (.var "functions")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.ret (.var "res")))))) }

def c_Objects_moduleobject_c_PyModule_AddFunctions_L802_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal) (a_functions : CVal),
    (((evalBinOp .eq (defaultCEnv "PyModule_GetNameObject" [a_m] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_AddFunctions_L802_fn [a_m, a_functions] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyModule_GetNameObject" [a_m] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_AddFunctions_L802_fn [a_m, a_functions] h = (defaultCEnv "_add_methods_to_object" [a_m, (defaultCEnv "PyModule_GetNameObject" [a_m] h).1, a_functions] (defaultCEnv "PyModule_GetNameObject" [a_m] h).2).1))

theorem c_Objects_moduleobject_c_PyModule_AddFunctions_L802_thm : c_Objects_moduleobject_c_PyModule_AddFunctions_L802_spec := by unfold c_Objects_moduleobject_c_PyModule_AddFunctions_L802_spec c_Objects_moduleobject_c_PyModule_AddFunctions_L802_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:830-837` (`PyModule_GetDict`). -/
def c_Objects_moduleobject_c_PyModule_GetDict_L830_fn : CFunc :=
  { name := "PyModule_GetDict"
    pyFile := "Objects/moduleobject.c"
    lineStart := 830
    lineEnd := 837
    params := ["m"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/moduleobject.c"), (.int 833)])) (.ret (.int 0))) .nop) (.ret (.call "_PyModule_GetDict" [(.var "m")]))) }

def c_Objects_moduleobject_c_PyModule_GetDict_L830_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetDict_L830_fn [a_m] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetDict_L830_fn [a_m] h = (defaultCEnv "_PyModule_GetDict" [a_m] (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_moduleobject_c_PyModule_GetDict_L830_thm : c_Objects_moduleobject_c_PyModule_GetDict_L830_spec := by unfold c_Objects_moduleobject_c_PyModule_GetDict_L830_spec c_Objects_moduleobject_c_PyModule_GetDict_L830_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:840-850` (`PyModule_GetStateSize`). -/
def c_Objects_moduleobject_c_PyModule_GetStateSize_L840_fn : CFunc :=
  { name := "PyModule_GetStateSize"
    pyFile := "Objects/moduleobject.c"
    lineStart := 840
    lineEnd := 850
    params := ["m", "size_p"]
    body := (.seq (.exprStmt (.unop .neg (.int 1))) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected module, got %T"), (.var "m")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "mod" (.var "m")) (.seq (.exprStmt (.field (.var "mod") "md_state_size")) (.ret (.int 0)))))) }

def c_Objects_moduleobject_c_PyModule_GetStateSize_L840_spec : Prop :=
  ∀ (h : CHeap) (o_m : Nat) (a_size_p : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [(.ptr o_m), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_PyModule_GetStateSize_L840_fn [(.ptr o_m), a_size_p] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_PyModule_GetStateSize_L840_fn [(.ptr o_m), a_size_p] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [(.ptr o_m), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetStateSize_L840_fn [(.ptr o_m), a_size_p] h = (.int 0)))

theorem c_Objects_moduleobject_c_PyModule_GetStateSize_L840_thm : c_Objects_moduleobject_c_PyModule_GetStateSize_L840_spec := by unfold c_Objects_moduleobject_c_PyModule_GetStateSize_L840_spec c_Objects_moduleobject_c_PyModule_GetStateSize_L840_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:853-861` (`PyModule_GetToken_DuringGC`). -/
def c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_fn : CFunc :=
  { name := "PyModule_GetToken_DuringGC"
    pyFile := "Objects/moduleobject.c"
    lineStart := 853
    lineEnd := 861
    params := ["m", "token_p"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyModule_GetToken" [(.var "m")])) (.ret (.int 0))))) }

def c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal) (a_token_p : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_fn [a_m, a_token_p] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_fn [a_m, a_token_p] h = (.int 0)))

theorem c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_thm : c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_spec := by unfold c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_spec c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:864-873` (`PyModule_GetToken`). -/
def c_Objects_moduleobject_c_PyModule_GetToken_L864_fn : CFunc :=
  { name := "PyModule_GetToken"
    pyFile := "Objects/moduleobject.c"
    lineStart := 864
    lineEnd := 873
    params := ["m", "token_p"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected module, got %T"), (.var "m")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "_PyModule_GetToken" [(.var "m")])) (.ret (.int 0))))) }

def c_Objects_moduleobject_c_PyModule_GetToken_L864_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal) (a_token_p : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_PyModule_GetToken_L864_fn [a_m, a_token_p] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_PyModule_GetToken_L864_fn [a_m, a_token_p] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetToken_L864_fn [a_m, a_token_p] h = (.int 0)))

theorem c_Objects_moduleobject_c_PyModule_GetToken_L864_thm : c_Objects_moduleobject_c_PyModule_GetToken_L864_spec := by unfold c_Objects_moduleobject_c_PyModule_GetToken_L864_spec c_Objects_moduleobject_c_PyModule_GetToken_L864_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:905-914` (`PyModule_GetName`). -/
def c_Objects_moduleobject_c_PyModule_GetName_L905_fn : CFunc :=
  { name := "PyModule_GetName"
    pyFile := "Objects/moduleobject.c"
    lineStart := 905
    lineEnd := 914
    params := ["m"]
    body := (.seq (.callAssign "name" "PyModule_GetNameObject" [(.var "m")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.ret (.call "PyUnicode_AsUTF8" [(.var "name")])))))) }

def c_Objects_moduleobject_c_PyModule_GetName_L905_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (((evalBinOp .eq (defaultCEnv "PyModule_GetNameObject" [a_m] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetName_L905_fn [a_m] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyModule_GetNameObject" [a_m] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetName_L905_fn [a_m] h = (defaultCEnv "PyUnicode_AsUTF8" [(defaultCEnv "PyModule_GetNameObject" [a_m] h).1] (defaultCEnv "Py_DECREF" [(defaultCEnv "PyModule_GetNameObject" [a_m] h).1] (defaultCEnv "PyModule_GetNameObject" [a_m] h).2).2).1))

theorem c_Objects_moduleobject_c_PyModule_GetName_L905_thm : c_Objects_moduleobject_c_PyModule_GetName_L905_spec := by unfold c_Objects_moduleobject_c_PyModule_GetName_L905_spec c_Objects_moduleobject_c_PyModule_GetName_L905_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:951-962` (`PyModule_GetFilenameObject`). -/
def c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_fn : CFunc :=
  { name := "PyModule_GetFilenameObject"
    pyFile := "Objects/moduleobject.c"
    lineStart := 951
    lineEnd := 962
    params := ["mod"]
    body := (.seq (.callAssign "fileobj" "_PyModule_GetFilenameObject" [(.var "mod")]) (.seq (.ifElse (.binop .eq (.var "fileobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "fileobj") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SystemError"), (.str "module filename missing")])) (.ret (.int 0))) .nop) (.ret (.var "fileobj"))))) }

def c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_fn [a_mod] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h).1 (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → ((callCFuncHeap c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_fn [a_mod] h).exc.isSome = true ∧ callCFuncRet c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_fn [a_mod] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h).1 (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_fn [a_mod] h = (defaultCEnv "_PyModule_GetFilenameObject" [a_mod] h).1))

theorem c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_thm : c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_spec := by unfold c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_spec c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:965-975` (`PyModule_GetFilename`). -/
def c_Objects_moduleobject_c_PyModule_GetFilename_L965_fn : CFunc :=
  { name := "PyModule_GetFilename"
    pyFile := "Objects/moduleobject.c"
    lineStart := 965
    lineEnd := 975
    params := ["m"]
    body := (.seq (.callAssign "fileobj" "PyModule_GetFilenameObject" [(.var "m")]) (.seq (.ifElse (.binop .eq (.var "fileobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "utf8" "PyUnicode_AsUTF8" [(.var "fileobj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "fileobj")])) (.ret (.var "utf8")))))) }

def c_Objects_moduleobject_c_PyModule_GetFilename_L965_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (((evalBinOp .eq (defaultCEnv "PyModule_GetFilenameObject" [a_m] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetFilename_L965_fn [a_m] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyModule_GetFilenameObject" [a_m] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetFilename_L965_fn [a_m] h = (defaultCEnv "PyUnicode_AsUTF8" [(defaultCEnv "PyModule_GetFilenameObject" [a_m] h).1] (defaultCEnv "PyModule_GetFilenameObject" [a_m] h).2).1))

theorem c_Objects_moduleobject_c_PyModule_GetFilename_L965_thm : c_Objects_moduleobject_c_PyModule_GetFilename_L965_spec := by unfold c_Objects_moduleobject_c_PyModule_GetFilename_L965_spec c_Objects_moduleobject_c_PyModule_GetFilename_L965_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:1013-1020` (`PyModule_GetDef`). -/
def c_Objects_moduleobject_c_PyModule_GetDef_L1013_fn : CFunc :=
  { name := "PyModule_GetDef"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1013
    lineEnd := 1020
    params := ["m"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "PyErr_BadArgument" [])) (.ret (.int 0))) .nop) (.ret (.call "_PyModule_GetDefOrNull" [(.var "m")]))) }

def c_Objects_moduleobject_c_PyModule_GetDef_L1013_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetDef_L1013_fn [a_m] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetDef_L1013_fn [a_m] h = (defaultCEnv "_PyModule_GetDefOrNull" [a_m] (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_moduleobject_c_PyModule_GetDef_L1013_thm : c_Objects_moduleobject_c_PyModule_GetDef_L1013_spec := by unfold c_Objects_moduleobject_c_PyModule_GetDef_L1013_spec c_Objects_moduleobject_c_PyModule_GetDef_L1013_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:1023-1029` (`PyModule_GetState_DuringGC`). -/
def c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_fn : CFunc :=
  { name := "PyModule_GetState_DuringGC"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1023
    lineEnd := 1029
    params := ["m"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))])) (.ret (.int 0)) .nop) (.ret (.call "_PyModule_GetState" [(.var "m")]))) }

def c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_fn [a_m] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_fn [a_m] h = (defaultCEnv "_PyModule_GetState" [a_m] (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_thm : c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_spec := by unfold c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_spec c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:1032-1039` (`PyModule_GetState`). -/
def c_Objects_moduleobject_c_PyModule_GetState_L1032_fn : CFunc :=
  { name := "PyModule_GetState"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1032
    lineEnd := 1039
    params := ["m"]
    body := (.seq (.ifElse (.unop .not (.call "PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.exprStmt (.call "PyErr_BadArgument" [])) (.ret (.int 0))) .nop) (.ret (.call "_PyModule_GetState" [(.var "m")]))) }

def c_Objects_moduleobject_c_PyModule_GetState_L1032_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetState_L1032_fn [a_m] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_PyModule_GetState_L1032_fn [a_m] h = (defaultCEnv "_PyModule_GetState" [a_m] (defaultCEnv "PyObject_TypeCheck" [a_m, (evalUnOp .addr .null)] h).2).1))

theorem c_Objects_moduleobject_c_PyModule_GetState_L1032_thm : c_Objects_moduleobject_c_PyModule_GetState_L1032_spec := by unfold c_Objects_moduleobject_c_PyModule_GetState_L1032_spec c_Objects_moduleobject_c_PyModule_GetState_L1032_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:1133-1137` (`module___init___impl`). -/
def c_Objects_moduleobject_c_module___init___impl_L1133_fn : CFunc :=
  { name := "module___init___impl"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1133
    lineEnd := 1137
    params := ["self", "name", "doc"]
    body := (.ret (.call "module_init_dict" [(.var "self"), (.field (.var "self") "md_dict"), (.var "name"), (.var "doc")])) }

def c_Objects_moduleobject_c_module___init___impl_L1133_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_name : CVal) (a_doc : CVal),
    callCFuncRet c_Objects_moduleobject_c_module___init___impl_L1133_fn [(.ptr o_self), a_name, a_doc] h = (defaultCEnv "module_init_dict" [(.ptr o_self), (h.fields o_self "md_dict"), a_name, a_doc] h).1

theorem c_Objects_moduleobject_c_module___init___impl_L1133_thm : c_Objects_moduleobject_c_module___init___impl_L1133_spec := by unfold c_Objects_moduleobject_c_module___init___impl_L1133_spec c_Objects_moduleobject_c_module___init___impl_L1133_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:1168-1173` (`module_repr`). -/
def c_Objects_moduleobject_c_module_repr_L1168_fn : CFunc :=
  { name := "module_repr"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1168
    lineEnd := 1173
    params := ["self"]
    body := (.seq (.assignLocal "m" (.var "self")) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.call "_PyImport_ImportlibModuleRepr" [(.var "interp"), (.var "m")])))) }

def c_Objects_moduleobject_c_module_repr_L1168_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    callCFuncRet c_Objects_moduleobject_c_module_repr_L1168_fn [a_self] h = (defaultCEnv "_PyImport_ImportlibModuleRepr" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_self] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1

theorem c_Objects_moduleobject_c_module_repr_L1168_thm : c_Objects_moduleobject_c_module_repr_L1168_spec := by unfold c_Objects_moduleobject_c_module_repr_L1168_spec c_Objects_moduleobject_c_module_repr_L1168_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:1524-1528` (`_Py_module_getattro`). -/
def c_Objects_moduleobject_c__Py_module_getattro_L1524_fn : CFunc :=
  { name := "_Py_module_getattro"
    pyFile := "Objects/moduleobject.c"
    lineStart := 1524
    lineEnd := 1528
    params := ["self", "name"]
    body := (.seq (.assignLocal "m" (.var "self")) (.ret (.call "_Py_module_getattro_impl" [(.var "m"), (.var "name"), (.int 0)]))) }

def c_Objects_moduleobject_c__Py_module_getattro_L1524_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_name : CVal),
    callCFuncRet c_Objects_moduleobject_c__Py_module_getattro_L1524_fn [a_self, a_name] h = (defaultCEnv "_Py_module_getattro_impl" [a_self, a_name, (.int 0)] h).1

theorem c_Objects_moduleobject_c__Py_module_getattro_L1524_thm : c_Objects_moduleobject_c__Py_module_getattro_L1524_spec := by unfold c_Objects_moduleobject_c__Py_module_getattro_L1524_spec c_Objects_moduleobject_c__Py_module_getattro_L1524_fn; c_wp

/-- Mirror of `Python/context.c:70-79` (`context_get_vars`). -/
def c_Python_context_c_context_get_vars_L70_fn : CFunc :=
  { name := "context_get_vars"
    pyFile := "Python/context.c"
    lineStart := 70
    lineEnd := 79
    params := ["ctx"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "ctx")])) (.seq (.assignLocal "vars" (.field (.var "ctx") "ctx_vars")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "vars") (.int 0))])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "vars")])) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "vars"))))))) }

def c_Python_context_c_context_get_vars_L70_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    callCFuncRet c_Python_context_c_context_get_vars_L70_fn [(.ptr o_ctx)] h = (h.fields o_ctx "ctx_vars")

theorem c_Python_context_c_context_get_vars_L70_thm : c_Python_context_c_context_get_vars_L70_spec := by unfold c_Python_context_c_context_get_vars_L70_spec c_Python_context_c_context_get_vars_L70_fn; c_wp

/-- Mirror of `Python/context.c:82-89` (`context_get_current_vars`). -/
def c_Python_context_c_context_get_current_vars_L82_fn : CFunc :=
  { name := "context_get_current_vars"
    pyFile := "Python/context.c"
    lineStart := 82
    lineEnd := 89
    params := ["ctx"]
    body := (.seq (.assignLocal "vars" (.field (.var "ctx") "ctx_vars")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "vars") (.int 0))])) (.ret (.var "vars")))) }

def c_Python_context_c_context_get_current_vars_L82_spec : Prop :=
  ∀ (h : CHeap) (o_ctx : Nat),
    callCFuncRet c_Python_context_c_context_get_current_vars_L82_fn [(.ptr o_ctx)] h = (h.fields o_ctx "ctx_vars")

theorem c_Python_context_c_context_get_current_vars_L82_thm : c_Python_context_c_context_get_current_vars_L82_spec := by unfold c_Python_context_c_context_get_current_vars_L82_spec c_Python_context_c_context_get_current_vars_L82_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:1198-1202` (`_io__Buffered_readinto1_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_readinto1_impl_L1198_fn : CFunc :=
  { name := "_io__Buffered_readinto1_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 1198
    lineEnd := 1202
    params := ["self", "buffer"]
    body := (.ret (.call "_buffered_readinto_generic" [(.var "self"), (.var "buffer"), (.int 1)])) }

def c_Modules__io_bufferedio_c__io__Buffered_readinto1_impl_L1198_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_buffer : CVal),
    callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_readinto1_impl_L1198_fn [a_self, a_buffer] h = (defaultCEnv "_buffered_readinto_generic" [a_self, a_buffer, (.int 1)] h).1

theorem c_Modules__io_bufferedio_c__io__Buffered_readinto1_impl_L1198_thm : c_Modules__io_bufferedio_c__io__Buffered_readinto1_impl_L1198_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_readinto1_impl_L1198_spec c_Modules__io_bufferedio_c__io__Buffered_readinto1_impl_L1198_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:1321-1326` (`_io__Buffered_readline_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_fn : CFunc :=
  { name := "_io__Buffered_readline_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 1321
    lineEnd := 1326
    params := ["self", "size"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.ret (.call "_buffered_readline" [(.var "self"), (.var "size")]))) }

def c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_size : CVal),
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_fn [(.ptr o_self), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_fn [(.ptr o_self), a_size] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_fn [(.ptr o_self), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_fn [(.ptr o_self), a_size] h = (.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_fn [(.ptr o_self), a_size] h = (defaultCEnv "_buffered_readline" [(.ptr o_self), a_size] h).1))

theorem c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_thm : c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_spec c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:1578-1581` (`_bufferedreader_reset_buf`). -/
def c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_fn : CFunc :=
  { name := "_bufferedreader_reset_buf"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 1578
    lineEnd := 1581
    params := ["self"]
    body := (.assignField (.var "self") "read_end" (.unop .neg (.int 1))) }

def c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (callCFuncHeap c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_fn [(.ptr o_self)] h).fields o_self "read_end" = (evalUnOp .neg (.int 1)) ∧
    (∀ f' : String, f' ≠ "read_end" → (callCFuncHeap c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_fn [(.ptr o_self)] h).fields o_self f' = h.fields o_self f')

theorem c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_thm : c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_spec := by unfold c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_spec c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_fn; c_wp

/-- Mirror of `Modules/_io/bufferedio.c:1925-1929` (`_bufferedwriter_reset_buf`). -/
def c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_fn : CFunc :=
  { name := "_bufferedwriter_reset_buf"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 1925
    lineEnd := 1929
    params := ["self"]
    body := (.seq (.assignField (.var "self") "write_pos" (.int 0)) (.assignField (.var "self") "write_end" (.unop .neg (.int 1)))) }

def c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (callCFuncHeap c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_fn [(.ptr o_self)] h).fields o_self "write_pos" = (.int 0) ∧
    (callCFuncHeap c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_fn [(.ptr o_self)] h).fields o_self "write_end" = (evalUnOp .neg (.int 1)) ∧
    (∀ f' : String, f' ≠ "write_end" → f' ≠ "write_pos" → (callCFuncHeap c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_fn [(.ptr o_self)] h).fields o_self f' = h.fields o_self f')

theorem c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_thm : c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_spec := by unfold c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_spec c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:204-216` (`module_dict_watcher`). -/
def c_Objects_moduleobject_c_module_dict_watcher_L204_fn : CFunc :=
  { name := "module_dict_watcher"
    pyFile := "Objects/moduleobject.c"
    lineStart := 204
    lineEnd := 216
    params := ["event", "dict", "key", "new_value"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .and (.binop .eq (.var "event") (.var "PyDict_EVENT_MODIFIED")) (.binop .ne (.var "new_value") (.int 0))) (.call "_Py_IS_TYPE_impl" [(.var "new_value"), (.unop .addr (.var "PyLazyImport_Type"))])) (.exprStmt (.call "_PyDict_ClearKeysVersionLockHeld" [(.var "dict")])) .nop) (.ret (.int 0)))) }

def c_Objects_moduleobject_c_module_dict_watcher_L204_spec : Prop :=
  ∀ (h : CHeap) (a_event : CVal) (a_dict : CVal) (a_key : CVal) (a_new_value : CVal),
    (((evalBinOp .and (evalBinOp .and (evalBinOp .eq a_event .null) (evalBinOp .ne a_new_value (.int 0))) (defaultCEnv "_Py_IS_TYPE_impl" [a_new_value, (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Objects_moduleobject_c_module_dict_watcher_L204_fn [a_event, a_dict, a_key, a_new_value] h = (.int 0))) ∧
    (((evalBinOp .and (evalBinOp .and (evalBinOp .eq a_event .null) (evalBinOp .ne a_new_value (.int 0))) (defaultCEnv "_Py_IS_TYPE_impl" [a_new_value, (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Objects_moduleobject_c_module_dict_watcher_L204_fn [a_event, a_dict, a_key, a_new_value] h = (.int 0)))

theorem c_Objects_moduleobject_c_module_dict_watcher_L204_thm : c_Objects_moduleobject_c_module_dict_watcher_L204_spec := by unfold c_Objects_moduleobject_c_module_dict_watcher_L204_spec c_Objects_moduleobject_c_module_dict_watcher_L204_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:228-234` (`track_module`). -/
def c_Objects_moduleobject_c_track_module_L228_fn : CFunc :=
  { name := "track_module"
    pyFile := "Objects/moduleobject.c"
    lineStart := 228
    lineEnd := 234
    params := ["m"]
    body := (.seq (.exprStmt (.call "_PyDict_EnablePerThreadRefcounting" [(.field (.var "m") "md_dict")])) (.seq (.exprStmt (.call "_PyObject_SetDeferredRefcount" [(.var "m")])) (.seq (.exprStmt (.call "PyDict_Watch" [(.int 2), (.field (.var "m") "md_dict")])) (.exprStmt (.call "PyObject_GC_Track" [(.var "m")]))))) }

def c_Objects_moduleobject_c_track_module_L228_spec : Prop :=
  ∀ (h : CHeap) (o_m : Nat),
    (callCFuncHeap c_Objects_moduleobject_c_track_module_L228_fn [(.ptr o_m)] h).fields = ((defaultCEnv "PyObject_GC_Track" [(.ptr o_m)] (defaultCEnv "PyDict_Watch" [(.int 2), ((defaultCEnv "_PyObject_SetDeferredRefcount" [(.ptr o_m)] (defaultCEnv "_PyDict_EnablePerThreadRefcounting" [(h.fields o_m "md_dict")] h).2).2.fields o_m "md_dict")] (defaultCEnv "_PyObject_SetDeferredRefcount" [(.ptr o_m)] (defaultCEnv "_PyDict_EnablePerThreadRefcounting" [(h.fields o_m "md_dict")] h).2).2).2).2).fields ∧
    (callCFuncHeap c_Objects_moduleobject_c_track_module_L228_fn [(.ptr o_m)] h).exc = ((defaultCEnv "PyObject_GC_Track" [(.ptr o_m)] (defaultCEnv "PyDict_Watch" [(.int 2), ((defaultCEnv "_PyObject_SetDeferredRefcount" [(.ptr o_m)] (defaultCEnv "_PyDict_EnablePerThreadRefcounting" [(h.fields o_m "md_dict")] h).2).2.fields o_m "md_dict")] (defaultCEnv "_PyObject_SetDeferredRefcount" [(.ptr o_m)] (defaultCEnv "_PyDict_EnablePerThreadRefcounting" [(h.fields o_m "md_dict")] h).2).2).2).2).exc

theorem c_Objects_moduleobject_c_track_module_L228_thm : c_Objects_moduleobject_c_track_module_L228_spec := by unfold c_Objects_moduleobject_c_track_module_L228_spec c_Objects_moduleobject_c_track_module_L228_fn; c_wp

/-- Mirror of `Objects/moduleobject.c:237-244` (`new_module`). -/
def c_Objects_moduleobject_c_new_module_L237_fn : CFunc :=
  { name := "new_module"
    pyFile := "Objects/moduleobject.c"
    lineStart := 237
    lineEnd := 244
    params := ["mt", "args", "kws"]
    body := (.seq (.callAssign "m" "new_module_notrack" [(.var "mt")]) (.seq (.ifElse (.binop .ne (.var "m") (.int 0)) (.exprStmt (.call "track_module" [(.var "m")])) .nop) (.ret (.var "m")))) }

def c_Objects_moduleobject_c_new_module_L237_spec : Prop :=
  ∀ (h : CHeap) (a_mt : CVal) (a_args : CVal) (a_kws : CVal),
    (((evalBinOp .ne (defaultCEnv "new_module_notrack" [a_mt] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_moduleobject_c_new_module_L237_fn [a_mt, a_args, a_kws] h = (defaultCEnv "new_module_notrack" [a_mt] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "new_module_notrack" [a_mt] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_moduleobject_c_new_module_L237_fn [a_mt, a_args, a_kws] h = (defaultCEnv "new_module_notrack" [a_mt] h).1))

theorem c_Objects_moduleobject_c_new_module_L237_thm : c_Objects_moduleobject_c_new_module_L237_spec := by unfold c_Objects_moduleobject_c_new_module_L237_spec c_Objects_moduleobject_c_new_module_L237_fn; c_wp

/-- Mirror of `Python/context.c:106-109` (`_PyContext_NewHamtForTests`). -/
def c_Python_context_c__PyContext_NewHamtForTests_L106_fn : CFunc :=
  { name := "_PyContext_NewHamtForTests"
    pyFile := "Python/context.c"
    lineStart := 106
    lineEnd := 109
    params := []
    body := (.ret (.call "_PyHamt_New" [])) }

def c_Python_context_c__PyContext_NewHamtForTests_L106_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_context_c__PyContext_NewHamtForTests_L106_fn [] h = (defaultCEnv "_PyHamt_New" [] h).1

theorem c_Python_context_c__PyContext_NewHamtForTests_L106_thm : c_Python_context_c__PyContext_NewHamtForTests_L106_spec := by unfold c_Python_context_c__PyContext_NewHamtForTests_L106_spec c_Python_context_c__PyContext_NewHamtForTests_L106_fn; c_wp

/-- Mirror of `Python/context.c:113-116` (`PyContext_New`). -/
def c_Python_context_c_PyContext_New_L113_fn : CFunc :=
  { name := "PyContext_New"
    pyFile := "Python/context.c"
    lineStart := 113
    lineEnd := 116
    params := []
    body := (.ret (.call "context_new_empty" [])) }

def c_Python_context_c_PyContext_New_L113_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_context_c_PyContext_New_L113_fn [] h = (defaultCEnv "context_new_empty" [] h).1

theorem c_Python_context_c_PyContext_New_L113_thm : c_Python_context_c_PyContext_New_L113_spec := by unfold c_Python_context_c_PyContext_New_L113_spec c_Python_context_c_PyContext_New_L113_fn; c_wp

/-- Mirror of `Python/context.c:120-128` (`PyContext_Copy`). -/
def c_Python_context_c_PyContext_Copy_L120_fn : CFunc :=
  { name := "PyContext_Copy"
    pyFile := "Python/context.c"
    lineStart := 120
    lineEnd := 128
    params := ["octx"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "octx"), (.unop .addr (.var "PyContext_Type"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "an instance of Context was expected")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "ctx" (.var "octx")) (.seq (.callAssign "vars" "context_get_vars" [(.var "ctx")]) (.seq (.callAssign "res" "context_new_from_vars" [(.var "vars")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "vars")])) (.ret (.var "res"))))))) }

def c_Python_context_c_PyContext_Copy_L120_spec : Prop :=
  ∀ (h : CHeap) (o_octx : Nat),
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).1)).truthy = true → ((callCFuncHeap c_Python_context_c_PyContext_Copy_L120_fn [(.ptr o_octx)] h).exc.isSome = true ∧ callCFuncRet c_Python_context_c_PyContext_Copy_L120_fn [(.ptr o_octx)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).1)).truthy = false → (callCFuncRet c_Python_context_c_PyContext_Copy_L120_fn [(.ptr o_octx)] h = (defaultCEnv "context_new_from_vars" [(defaultCEnv "context_get_vars" [(.ptr o_octx)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).2).1] (defaultCEnv "context_get_vars" [(.ptr o_octx)] (defaultCEnv "__cwp_Py_IS_TYPE" [(.ptr o_octx), (evalUnOp .addr .null)] h).2).2).1))

theorem c_Python_context_c_PyContext_Copy_L120_thm : c_Python_context_c_PyContext_Copy_L120_spec := by unfold c_Python_context_c_PyContext_Copy_L120_spec c_Python_context_c_PyContext_Copy_L120_fn; c_wp

/-- Mirror of `Python/context.c:132-140` (`PyContext_CopyCurrent`). -/
def c_Python_context_c_PyContext_CopyCurrent_L132_fn : CFunc :=
  { name := "PyContext_CopyCurrent"
    pyFile := "Python/context.c"
    lineStart := 132
    lineEnd := 140
    params := []
    body := (.seq (.callAssign "ctx" "context_get" []) (.seq (.ifElse (.binop .eq (.var "ctx") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "context_new_from_vars" [(.call "context_get_current_vars" [(.var "ctx")])])))) }

def c_Python_context_c_PyContext_CopyCurrent_L132_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "context_get" [] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_context_c_PyContext_CopyCurrent_L132_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "context_get" [] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_context_c_PyContext_CopyCurrent_L132_fn [] h = (defaultCEnv "context_new_from_vars" [(defaultCEnv "context_get_current_vars" [(defaultCEnv "context_get" [] h).1] (defaultCEnv "context_get" [] h).2).1] (defaultCEnv "context_get_current_vars" [(defaultCEnv "context_get" [] h).1] (defaultCEnv "context_get" [] h).2).2).1))

theorem c_Python_context_c_PyContext_CopyCurrent_L132_thm : c_Python_context_c_PyContext_CopyCurrent_L132_spec := by unfold c_Python_context_c_PyContext_CopyCurrent_L132_spec c_Python_context_c_PyContext_CopyCurrent_L132_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Objects-moduleobject-c-PyModule-New-L263"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_New"]
    statement := "PyModule_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:263-272"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_New_L263_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_New_L263_thm },
  { id := "c-wp-Objects-moduleobject-c-check-api-version-L279"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["check_api_version"]
    statement := "check_api_version satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/moduleobject.c:279-292"
    status := .proven
    prop := ``c_Objects_moduleobject_c_check_api_version_L279_spec
    thm := some ``c_Objects_moduleobject_c_check_api_version_L279_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-Create2-L324"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_Create2"]
    statement := "PyModule_Create2 satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:324-332"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_Create2_L324_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_Create2_L324_thm },
  { id := "c-wp-Objects-moduleobject-c-module-copy-members-from-deflike-L335"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_copy_members_from_deflike"]
    statement := "module_copy_members_from_deflike satisfies its exact straight-line postcondition (4 clause(s))"
    source := "Objects/moduleobject.c:335-343"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_spec
    thm := some ``c_Objects_moduleobject_c_module_copy_members_from_deflike_L335_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-FromDefAndSpec2-L670"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_FromDefAndSpec2"]
    statement := "PyModule_FromDefAndSpec2 satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/moduleobject.c:670-674"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_FromDefAndSpec2_L670_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_FromDefAndSpec2_L670_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-FromSlotsAndSpec-L677"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_FromSlotsAndSpec"]
    statement := "PyModule_FromSlotsAndSpec satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:677-688"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_FromSlotsAndSpec_L677_thm },
  { id := "c-wp-Objects-moduleobject-c-run-exec-func-L705"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["run_exec_func"]
    statement := "run_exec_func satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/moduleobject.c:705-725"
    status := .proven
    prop := ``c_Objects_moduleobject_c_run_exec_func_L705_spec
    thm := some ``c_Objects_moduleobject_c_run_exec_func_L705_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-Exec-L752"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_Exec"]
    statement := "PyModule_Exec satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/moduleobject.c:752-768"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_Exec_L752_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_Exec_L752_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-AddFunctions-L802"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_AddFunctions"]
    statement := "PyModule_AddFunctions satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:802-813"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_AddFunctions_L802_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_AddFunctions_L802_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetDict-L830"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetDict"]
    statement := "PyModule_GetDict satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:830-837"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetDict_L830_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetDict_L830_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetStateSize-L840"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetStateSize"]
    statement := "PyModule_GetStateSize satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:840-850"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetStateSize_L840_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetStateSize_L840_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetToken-DuringGC-L853"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetToken_DuringGC"]
    statement := "PyModule_GetToken_DuringGC satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:853-861"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetToken_DuringGC_L853_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetToken-L864"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetToken"]
    statement := "PyModule_GetToken satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:864-873"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetToken_L864_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetToken_L864_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetName-L905"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetName"]
    statement := "PyModule_GetName satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:905-914"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetName_L905_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetName_L905_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetFilenameObject-L951"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetFilenameObject"]
    statement := "PyModule_GetFilenameObject satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/moduleobject.c:951-962"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetFilenameObject_L951_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetFilename-L965"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetFilename"]
    statement := "PyModule_GetFilename satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:965-975"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetFilename_L965_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetFilename_L965_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetDef-L1013"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetDef"]
    statement := "PyModule_GetDef satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:1013-1020"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetDef_L1013_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetDef_L1013_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetState-DuringGC-L1023"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetState_DuringGC"]
    statement := "PyModule_GetState_DuringGC satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:1023-1029"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetState_DuringGC_L1023_thm },
  { id := "c-wp-Objects-moduleobject-c-PyModule-GetState-L1032"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["PyModule_GetState"]
    statement := "PyModule_GetState satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:1032-1039"
    status := .proven
    prop := ``c_Objects_moduleobject_c_PyModule_GetState_L1032_spec
    thm := some ``c_Objects_moduleobject_c_PyModule_GetState_L1032_thm },
  { id := "c-wp-Objects-moduleobject-c-module-init-impl-L1133"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module___init___impl"]
    statement := "module___init___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/moduleobject.c:1133-1137"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module___init___impl_L1133_spec
    thm := some ``c_Objects_moduleobject_c_module___init___impl_L1133_thm },
  { id := "c-wp-Objects-moduleobject-c-module-repr-L1168"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_repr"]
    statement := "module_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/moduleobject.c:1168-1173"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_repr_L1168_spec
    thm := some ``c_Objects_moduleobject_c_module_repr_L1168_thm },
  { id := "c-wp-Objects-moduleobject-c-Py-module-getattro-L1524"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["_Py_module_getattro"]
    statement := "_Py_module_getattro satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/moduleobject.c:1524-1528"
    status := .proven
    prop := ``c_Objects_moduleobject_c__Py_module_getattro_L1524_spec
    thm := some ``c_Objects_moduleobject_c__Py_module_getattro_L1524_thm },
  { id := "c-wp-Python-context-c-context-get-vars-L70"
    pyFile := "Python/context.c"
    pyFns := ["context_get_vars"]
    statement := "context_get_vars satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:70-79"
    status := .proven
    prop := ``c_Python_context_c_context_get_vars_L70_spec
    thm := some ``c_Python_context_c_context_get_vars_L70_thm },
  { id := "c-wp-Python-context-c-context-get-current-vars-L82"
    pyFile := "Python/context.c"
    pyFns := ["context_get_current_vars"]
    statement := "context_get_current_vars satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:82-89"
    status := .proven
    prop := ``c_Python_context_c_context_get_current_vars_L82_spec
    thm := some ``c_Python_context_c_context_get_current_vars_L82_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-readinto1-impl-L1198"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_readinto1_impl"]
    statement := "_io__Buffered_readinto1_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_io/bufferedio.c:1198-1202"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_readinto1_impl_L1198_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_readinto1_impl_L1198_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-readline-impl-L1321"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_readline_impl"]
    statement := "_io__Buffered_readline_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:1321-1326"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_readline_impl_L1321_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedreader-reset-buf-L1578"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_bufferedreader_reset_buf"]
    statement := "_bufferedreader_reset_buf satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_io/bufferedio.c:1578-1581"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_spec
    thm := some ``c_Modules__io_bufferedio_c__bufferedreader_reset_buf_L1578_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedwriter-reset-buf-L1925"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_bufferedwriter_reset_buf"]
    statement := "_bufferedwriter_reset_buf satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Modules/_io/bufferedio.c:1925-1929"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_spec
    thm := some ``c_Modules__io_bufferedio_c__bufferedwriter_reset_buf_L1925_thm },
  { id := "c-wp-Objects-moduleobject-c-module-dict-watcher-L204"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["module_dict_watcher"]
    statement := "module_dict_watcher satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:204-216"
    status := .proven
    prop := ``c_Objects_moduleobject_c_module_dict_watcher_L204_spec
    thm := some ``c_Objects_moduleobject_c_module_dict_watcher_L204_thm },
  { id := "c-wp-Objects-moduleobject-c-track-module-L228"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["track_module"]
    statement := "track_module satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/moduleobject.c:228-234"
    status := .proven
    prop := ``c_Objects_moduleobject_c_track_module_L228_spec
    thm := some ``c_Objects_moduleobject_c_track_module_L228_thm },
  { id := "c-wp-Objects-moduleobject-c-new-module-L237"
    pyFile := "Objects/moduleobject.c"
    pyFns := ["new_module"]
    statement := "new_module satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/moduleobject.c:237-244"
    status := .proven
    prop := ``c_Objects_moduleobject_c_new_module_L237_spec
    thm := some ``c_Objects_moduleobject_c_new_module_L237_thm },
  { id := "c-wp-Python-context-c-PyContext-NewHamtForTests-L106"
    pyFile := "Python/context.c"
    pyFns := ["_PyContext_NewHamtForTests"]
    statement := "_PyContext_NewHamtForTests satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:106-109"
    status := .proven
    prop := ``c_Python_context_c__PyContext_NewHamtForTests_L106_spec
    thm := some ``c_Python_context_c__PyContext_NewHamtForTests_L106_thm },
  { id := "c-wp-Python-context-c-PyContext-New-L113"
    pyFile := "Python/context.c"
    pyFns := ["PyContext_New"]
    statement := "PyContext_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/context.c:113-116"
    status := .proven
    prop := ``c_Python_context_c_PyContext_New_L113_spec
    thm := some ``c_Python_context_c_PyContext_New_L113_thm },
  { id := "c-wp-Python-context-c-PyContext-Copy-L120"
    pyFile := "Python/context.c"
    pyFns := ["PyContext_Copy"]
    statement := "PyContext_Copy satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:120-128"
    status := .proven
    prop := ``c_Python_context_c_PyContext_Copy_L120_spec
    thm := some ``c_Python_context_c_PyContext_Copy_L120_thm },
  { id := "c-wp-Python-context-c-PyContext-CopyCurrent-L132"
    pyFile := "Python/context.c"
    pyFns := ["PyContext_CopyCurrent"]
    statement := "PyContext_CopyCurrent satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/context.c:132-140"
    status := .proven
    prop := ``c_Python_context_c_PyContext_CopyCurrent_L132_spec
    thm := some ``c_Python_context_c_PyContext_CopyCurrent_L132_thm }
]

end PyLean.CWP.CWave8b
