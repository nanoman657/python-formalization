import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave15a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/import.c:426-438` (`import_add_module`). -/
def c_Python_import_c_import_add_module_L426_fn : CFunc :=
  { name := "import_add_module"
    pyFile := "Python/import.c"
    lineStart := 426
    lineEnd := 438
    params := ["tstate", "name"]
    body := (.seq (.callAssign "modules" "get_modules_dict" [(.var "tstate"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "modules") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "modules")])) (.seq (.callAssign "m" "import_add_module_lock_held" [(.var "modules"), (.var "name")]) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "m"))))))) }

def c_Python_import_c_import_add_module_L426_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "get_modules_dict" [a_tstate, (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_import_add_module_L426_fn [a_tstate, a_name] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "get_modules_dict" [a_tstate, (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_import_add_module_L426_fn [a_tstate, a_name] h = (defaultCEnv "import_add_module_lock_held" [(defaultCEnv "get_modules_dict" [a_tstate, (.int 0)] h).1, a_name] (defaultCEnv "get_modules_dict" [a_tstate, (.int 0)] h).2).1))

theorem c_Python_import_c_import_add_module_L426_thm : c_Python_import_c_import_add_module_L426_spec := by unfold c_Python_import_c_import_add_module_L426_spec c_Python_import_c_import_add_module_L426_fn; c_wp

/-- Mirror of `Python/import.c:441-451` (`PyImport_AddModuleRef`). -/
def c_Python_import_c_PyImport_AddModuleRef_L441_fn : CFunc :=
  { name := "PyImport_AddModuleRef"
    pyFile := "Python/import.c"
    lineStart := 441
    lineEnd := 451
    params := ["name"]
    body := (.seq (.callAssign "name_obj" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "name_obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "module" "import_add_module" [(.var "tstate"), (.var "name_obj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name_obj")])) (.ret (.var "module"))))))) }

def c_Python_import_c_PyImport_AddModuleRef_L441_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_AddModuleRef_L441_fn [a_name] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_AddModuleRef_L441_fn [a_name] h = (defaultCEnv "import_add_module" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "PyUnicode_FromString" [a_name] h).2).1, (defaultCEnv "PyUnicode_FromString" [a_name] h).1] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "PyUnicode_FromString" [a_name] h).2).2).1))

theorem c_Python_import_c_PyImport_AddModuleRef_L441_thm : c_Python_import_c_PyImport_AddModuleRef_L441_spec := by unfold c_Python_import_c_PyImport_AddModuleRef_L441_spec c_Python_import_c_PyImport_AddModuleRef_L441_fn; c_wp

/-- Mirror of `Python/import.c:492-501` (`PyImport_AddModule`). -/
def c_Python_import_c_PyImport_AddModule_L492_fn : CFunc :=
  { name := "PyImport_AddModule"
    pyFile := "Python/import.c"
    lineStart := 492
    lineEnd := 501
    params := ["name"]
    body := (.seq (.callAssign "nameobj" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "module" "PyImport_AddModuleObject" [(.var "nameobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.ret (.var "module")))))) }

def c_Python_import_c_PyImport_AddModule_L492_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_AddModule_L492_fn [a_name] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromString" [a_name] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_AddModule_L492_fn [a_name] h = (defaultCEnv "PyImport_AddModuleObject" [(defaultCEnv "PyUnicode_FromString" [a_name] h).1] (defaultCEnv "PyUnicode_FromString" [a_name] h).2).1))

theorem c_Python_import_c_PyImport_AddModule_L492_thm : c_Python_import_c_PyImport_AddModule_L492_spec := by unfold c_Python_import_c_PyImport_AddModule_L492_spec c_Python_import_c_PyImport_AddModule_L492_fn; c_wp

/-- Mirror of `Python/import.c:534-537` (`_PyImport_GetNextModuleIndex`). -/
def c_Python_import_c__PyImport_GetNextModuleIndex_L534_fn : CFunc :=
  { name := "_PyImport_GetNextModuleIndex"
    pyFile := "Python/import.c"
    lineStart := 534
    lineEnd := 537
    params := []
    body := (.ret (.binop .add (.call "_Py_atomic_add_ssize" [(.unop .addr (.field (.field (.var "_PyRuntime") "imports") "last_module_index")), (.int 1)]) (.int 1))) }

def c_Python_import_c__PyImport_GetNextModuleIndex_L534_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_import_c__PyImport_GetNextModuleIndex_L534_fn [] h = (evalBinOp .add (defaultCEnv "_Py_atomic_add_ssize" [(evalUnOp .addr (match (match .null with | CVal.ptr o => h.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => h.fields o "last_module_index" | v => CVal.opaque "field:last_module_index" [v])), (.int 1)] h).1 (.int 1))

theorem c_Python_import_c__PyImport_GetNextModuleIndex_L534_thm : c_Python_import_c__PyImport_GetNextModuleIndex_L534_spec := by unfold c_Python_import_c__PyImport_GetNextModuleIndex_L534_spec c_Python_import_c__PyImport_GetNextModuleIndex_L534_fn; c_wp

/-- Mirror of `Python/import.c:637-645` (`PyState_FindModule`). -/
def c_Python_import_c_PyState_FindModule_L637_fn : CFunc :=
  { name := "PyState_FindModule"
    pyFile := "Python/import.c"
    lineStart := 637
    lineEnd := 645
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.field (.var "module") "m_slots") (.ret (.int 0)) .nop) (.seq (.callAssign "index" "_get_module_index_from_def" [(.var "module")]) (.ret (.call "_modules_by_index_get" [(.var "interp"), (.var "index")]))))) }

def c_Python_import_c_PyState_FindModule_L637_spec : Prop :=
  ∀ (h : CHeap) (o_module : Nat),
    ((((defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o_module "m_slots")).truthy = true → (callCFuncRet c_Python_import_c_PyState_FindModule_L637_fn [(.ptr o_module)] h = (.int 0))) ∧
    ((((defaultCEnv "_PyInterpreterState_GET" [] h).2.fields o_module "m_slots")).truthy = false → (callCFuncRet c_Python_import_c_PyState_FindModule_L637_fn [(.ptr o_module)] h = (defaultCEnv "_modules_by_index_get" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, (defaultCEnv "_get_module_index_from_def" [(.ptr o_module)] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1] (defaultCEnv "_get_module_index_from_def" [(.ptr o_module)] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1))

theorem c_Python_import_c_PyState_FindModule_L637_thm : c_Python_import_c_PyState_FindModule_L637_spec := by unfold c_Python_import_c_PyState_FindModule_L637_spec c_Python_import_c_PyState_FindModule_L637_fn; c_wp

/-- Mirror of `Python/import.c:652-667` (`_PyState_AddModule`). -/
def c_Python_import_c__PyState_AddModule_L652_fn : CFunc :=
  { name := "_PyState_AddModule"
    pyFile := "Python/import.c"
    lineStart := 652
    lineEnd := 667
    params := ["tstate", "module", "def"]
    body := (.seq (.ifElse (.unop .not (.var "def")) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.field (.var "def") "m_slots") (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "PyState_AddModule called on module with slots")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "def") "m_slots") (.int 0))])) (.seq (.callAssign "index" "_get_module_index_from_def" [(.var "def")]) (.ret (.call "_modules_by_index_set" [(.field (.var "tstate") "interp"), (.var "index"), (.var "module")])))))) }

def c_Python_import_c__PyState_AddModule_L652_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_module : CVal) (o_def : Nat),
    (((evalUnOp .not (.ptr o_def))).truthy = true → (callCFuncRet c_Python_import_c__PyState_AddModule_L652_fn [(.ptr o_tstate), a_module, (.ptr o_def)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (.ptr o_def))).truthy = false → ((h.fields o_def "m_slots")).truthy = true → (callCFuncRet c_Python_import_c__PyState_AddModule_L652_fn [(.ptr o_tstate), a_module, (.ptr o_def)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (.ptr o_def))).truthy = false → ((h.fields o_def "m_slots")).truthy = false → (callCFuncRet c_Python_import_c__PyState_AddModule_L652_fn [(.ptr o_tstate), a_module, (.ptr o_def)] h = (defaultCEnv "_modules_by_index_set" [((defaultCEnv "_get_module_index_from_def" [(.ptr o_def)] h).2.fields o_tstate "interp"), (defaultCEnv "_get_module_index_from_def" [(.ptr o_def)] h).1, a_module] (defaultCEnv "_get_module_index_from_def" [(.ptr o_def)] h).2).1))

theorem c_Python_import_c__PyState_AddModule_L652_thm : c_Python_import_c__PyState_AddModule_L652_spec := by unfold c_Python_import_c__PyState_AddModule_L652_spec c_Python_import_c__PyState_AddModule_L652_fn; c_wp

/-- Mirror of `Python/import.c:700-711` (`PyState_RemoveModule`). -/
def c_Python_import_c_PyState_RemoveModule_L700_fn : CFunc :=
  { name := "PyState_RemoveModule"
    pyFile := "Python/import.c"
    lineStart := 700
    lineEnd := 711
    params := ["def"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.field (.var "def") "m_slots") (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "PyState_RemoveModule called on module with slots")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "index" "_get_module_index_from_def" [(.var "def")]) (.ret (.call "_modules_by_index_clear_one" [(.field (.var "tstate") "interp"), (.var "index")]))))) }

def c_Python_import_c_PyState_RemoveModule_L700_spec : Prop :=
  ∀ (h : CHeap) (o_def : Nat),
    ((((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_def "m_slots")).truthy = true → (callCFuncRet c_Python_import_c_PyState_RemoveModule_L700_fn [(.ptr o_def)] h = (evalUnOp .neg (.int 1)))) ∧
    ((((defaultCEnv "_PyThreadState_GET" [] h).2.fields o_def "m_slots")).truthy = false → (callCFuncRet c_Python_import_c_PyState_RemoveModule_L700_fn [(.ptr o_def)] h = (defaultCEnv "_modules_by_index_clear_one" [(match (defaultCEnv "_PyThreadState_GET" [] h).1 with | CVal.ptr o => (defaultCEnv "_get_module_index_from_def" [(.ptr o_def)] (defaultCEnv "_PyThreadState_GET" [] h).2).2.fields o "interp" | v => CVal.opaque "field:interp" [v]), (defaultCEnv "_get_module_index_from_def" [(.ptr o_def)] (defaultCEnv "_PyThreadState_GET" [] h).2).1] (defaultCEnv "_get_module_index_from_def" [(.ptr o_def)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1))

theorem c_Python_import_c_PyState_RemoveModule_L700_thm : c_Python_import_c_PyState_RemoveModule_L700_spec := by unfold c_Python_import_c_PyState_RemoveModule_L700_spec c_Python_import_c_PyState_RemoveModule_L700_fn; c_wp

/-- Mirror of `Python/import.c:914-924` (`_PyImport_ResolveNameWithPackageContext`). -/
def c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_fn : CFunc :=
  { name := "_PyImport_ResolveNameWithPackageContext"
    pyFile := "Python/import.c"
    lineStart := 914
    lineEnd := 924
    params := ["name"]
    body := (.seq (.ifElse (.binop .ne (.var "pkgcontext") (.int 0)) (.seq (.callAssign "p" "strrchr" [(.var "pkgcontext"), (.int 46)]) (.ifElse (.binop .and (.binop .ne (.var "p") (.int 0)) (.binop .eq (.call "strcmp" [(.var "name"), (.binop .add (.var "p") (.int 1))]) (.int 0))) (.seq (.assignLocal "name" (.var "pkgcontext")) (.assignLocal "pkgcontext" (.int 0))) .nop)) .nop) (.ret (.var "name"))) }

def c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((evalBinOp .ne .null (.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne (defaultCEnv "strrchr" [.null, (.int 46)] h).1 (.int 0)) (evalBinOp .eq (defaultCEnv "strcmp" [a_name, (evalBinOp .add (defaultCEnv "strrchr" [.null, (.int 46)] h).1 (.int 1))] (defaultCEnv "strrchr" [.null, (.int 46)] h).2).1 (.int 0)))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_fn [a_name] h = .null)) ∧
    (((evalBinOp .ne .null (.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne (defaultCEnv "strrchr" [.null, (.int 46)] h).1 (.int 0)) (evalBinOp .eq (defaultCEnv "strcmp" [a_name, (evalBinOp .add (defaultCEnv "strrchr" [.null, (.int 46)] h).1 (.int 1))] (defaultCEnv "strrchr" [.null, (.int 46)] h).2).1 (.int 0)))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_fn [a_name] h = a_name)) ∧
    (((evalBinOp .ne .null (.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_fn [a_name] h = a_name))

theorem c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_thm : c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_spec := by unfold c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_spec c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_fn; c_wp

/-- Mirror of `Python/import.c:927-932` (`_PyImport_SwapPackageContext`). -/
def c_Python_import_c__PyImport_SwapPackageContext_L927_fn : CFunc :=
  { name := "_PyImport_SwapPackageContext"
    pyFile := "Python/import.c"
    lineStart := 927
    lineEnd := 932
    params := ["newcontext"]
    body := (.seq (.assignLocal "oldcontext" (.var "pkgcontext")) (.seq (.assignLocal "pkgcontext" (.var "newcontext")) (.ret (.var "oldcontext")))) }

def c_Python_import_c__PyImport_SwapPackageContext_L927_spec : Prop :=
  ∀ (h : CHeap) (a_newcontext : CVal),
    callCFuncRet c_Python_import_c__PyImport_SwapPackageContext_L927_fn [a_newcontext] h = .null

theorem c_Python_import_c__PyImport_SwapPackageContext_L927_thm : c_Python_import_c__PyImport_SwapPackageContext_L927_spec := by unfold c_Python_import_c__PyImport_SwapPackageContext_L927_spec c_Python_import_c__PyImport_SwapPackageContext_L927_fn; c_wp

/-- Mirror of `Python/import.c:50-55` (`is_interpreter_isolated`). -/
def c_Python_import_c_is_interpreter_isolated_L50_fn : CFunc :=
  { name := "is_interpreter_isolated"
    pyFile := "Python/import.c"
    lineStart := 50
    lineEnd := 55
    params := ["interp"]
    body := (.ret (.binop .and (.binop .and (.unop .not (.call "_Py_IsMainInterpreter" [(.var "interp")])) (.unop .not (.binop .band (.field (.var "interp") "feature_flags") (.binop .shl (.int 1) (.int 5))))) (.field (.field (.var "interp") "ceval") "own_gil"))) }

def c_Python_import_c_is_interpreter_isolated_L50_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    callCFuncRet c_Python_import_c_is_interpreter_isolated_L50_fn [(.ptr o_interp)] h = (evalBinOp .and (evalBinOp .and (evalUnOp .not (defaultCEnv "_Py_IsMainInterpreter" [(.ptr o_interp)] h).1) (evalUnOp .not (evalBinOp .band ((defaultCEnv "_Py_IsMainInterpreter" [(.ptr o_interp)] h).2.fields o_interp "feature_flags") (evalBinOp .shl (.int 1) (.int 5))))) (match ((defaultCEnv "_Py_IsMainInterpreter" [(.ptr o_interp)] h).2.fields o_interp "ceval") with | CVal.ptr o => (defaultCEnv "_Py_IsMainInterpreter" [(.ptr o_interp)] h).2.fields o "own_gil" | v => CVal.opaque "field:own_gil" [v]))

theorem c_Python_import_c_is_interpreter_isolated_L50_thm : c_Python_import_c_is_interpreter_isolated_L50_spec := by unfold c_Python_import_c_is_interpreter_isolated_L50_spec c_Python_import_c_is_interpreter_isolated_L50_fn; c_wp

/-- Mirror of `Python/import.c:153-156` (`_PyImport_AcquireLock`). -/
def c_Python_import_c__PyImport_AcquireLock_L153_fn : CFunc :=
  { name := "_PyImport_AcquireLock"
    pyFile := "Python/import.c"
    lineStart := 153
    lineEnd := 156
    params := ["interp"]
    body := (.exprStmt (.call "_PyRecursiveMutex_Lock" [(.unop .addr (.field (.field (.var "interp") "imports") "lock"))])) }

def c_Python_import_c__PyImport_AcquireLock_L153_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_import_c__PyImport_AcquireLock_L153_fn [(.ptr o_interp)] h).fields = ((defaultCEnv "_PyRecursiveMutex_Lock" [(evalUnOp .addr (match (h.fields o_interp "imports") with | CVal.ptr o => h.fields o "lock" | v => CVal.opaque "field:lock" [v]))] h).2).fields ∧
    (callCFuncHeap c_Python_import_c__PyImport_AcquireLock_L153_fn [(.ptr o_interp)] h).exc = ((defaultCEnv "_PyRecursiveMutex_Lock" [(evalUnOp .addr (match (h.fields o_interp "imports") with | CVal.ptr o => h.fields o "lock" | v => CVal.opaque "field:lock" [v]))] h).2).exc

theorem c_Python_import_c__PyImport_AcquireLock_L153_thm : c_Python_import_c__PyImport_AcquireLock_L153_spec := by unfold c_Python_import_c__PyImport_AcquireLock_L153_spec c_Python_import_c__PyImport_AcquireLock_L153_fn; c_wp

/-- Mirror of `Python/import.c:159-162` (`_PyImport_ReleaseLock`). -/
def c_Python_import_c__PyImport_ReleaseLock_L159_fn : CFunc :=
  { name := "_PyImport_ReleaseLock"
    pyFile := "Python/import.c"
    lineStart := 159
    lineEnd := 162
    params := ["interp"]
    body := (.exprStmt (.call "_PyRecursiveMutex_Unlock" [(.unop .addr (.field (.field (.var "interp") "imports") "lock"))])) }

def c_Python_import_c__PyImport_ReleaseLock_L159_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_import_c__PyImport_ReleaseLock_L159_fn [(.ptr o_interp)] h).fields = ((defaultCEnv "_PyRecursiveMutex_Unlock" [(evalUnOp .addr (match (h.fields o_interp "imports") with | CVal.ptr o => h.fields o "lock" | v => CVal.opaque "field:lock" [v]))] h).2).fields ∧
    (callCFuncHeap c_Python_import_c__PyImport_ReleaseLock_L159_fn [(.ptr o_interp)] h).exc = ((defaultCEnv "_PyRecursiveMutex_Unlock" [(evalUnOp .addr (match (h.fields o_interp "imports") with | CVal.ptr o => h.fields o "lock" | v => CVal.opaque "field:lock" [v]))] h).2).exc

theorem c_Python_import_c__PyImport_ReleaseLock_L159_thm : c_Python_import_c__PyImport_ReleaseLock_L159_spec := by unfold c_Python_import_c__PyImport_ReleaseLock_L159_spec c_Python_import_c__PyImport_ReleaseLock_L159_fn; c_wp

/-- Mirror of `Python/import.c:208-211` (`_PyImport_ClearModules`). -/
def c_Python_import_c__PyImport_ClearModules_L208_fn : CFunc :=
  { name := "_PyImport_ClearModules"
    pyFile := "Python/import.c"
    lineStart := 208
    lineEnd := 211
    params := ["interp"]
    body := (.exprStmt (.call "__cwp_Py_SETREF" [(.unop .addr (.field (.field (.var "interp") "imports") "modules")), (.int 0)])) }

def c_Python_import_c__PyImport_ClearModules_L208_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (callCFuncHeap c_Python_import_c__PyImport_ClearModules_L208_fn [(.ptr o_interp)] h).fields = ((defaultCEnv "__cwp_Py_SETREF" [(evalUnOp .addr (match (h.fields o_interp "imports") with | CVal.ptr o => h.fields o "modules" | v => CVal.opaque "field:modules" [v])), (.int 0)] h).2).fields ∧
    (callCFuncHeap c_Python_import_c__PyImport_ClearModules_L208_fn [(.ptr o_interp)] h).exc = ((defaultCEnv "__cwp_Py_SETREF" [(evalUnOp .addr (match (h.fields o_interp "imports") with | CVal.ptr o => h.fields o "modules" | v => CVal.opaque "field:modules" [v])), (.int 0)] h).2).exc

theorem c_Python_import_c__PyImport_ClearModules_L208_thm : c_Python_import_c__PyImport_ClearModules_L208_spec := by unfold c_Python_import_c__PyImport_ClearModules_L208_spec c_Python_import_c__PyImport_ClearModules_L208_fn; c_wp

/-- Mirror of `Python/import.c:234-238` (`PyImport_GetModuleDict`). -/
def c_Python_import_c_PyImport_GetModuleDict_L234_fn : CFunc :=
  { name := "PyImport_GetModuleDict"
    pyFile := "Python/import.c"
    lineStart := 234
    lineEnd := 238
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "get_modules_dict" [(.var "tstate"), (.int 1)]))) }

def c_Python_import_c_PyImport_GetModuleDict_L234_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_import_c_PyImport_GetModuleDict_L234_fn [] h = (defaultCEnv "get_modules_dict" [(defaultCEnv "_PyThreadState_GET" [] h).1, (.int 1)] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Python_import_c_PyImport_GetModuleDict_L234_thm : c_Python_import_c_PyImport_GetModuleDict_L234_spec := by unfold c_Python_import_c_PyImport_GetModuleDict_L234_spec c_Python_import_c_PyImport_GetModuleDict_L234_fn; c_wp

/-- Mirror of `Python/import.c:241-246` (`_PyImport_SetModule`). -/
def c_Python_import_c__PyImport_SetModule_L241_fn : CFunc :=
  { name := "_PyImport_SetModule"
    pyFile := "Python/import.c"
    lineStart := 241
    lineEnd := 246
    params := ["name", "m"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "modules" "get_modules_dict" [(.var "tstate"), (.int 1)]) (.ret (.call "PyObject_SetItem" [(.var "modules"), (.var "name"), (.var "m")])))) }

def c_Python_import_c__PyImport_SetModule_L241_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_m : CVal),
    callCFuncRet c_Python_import_c__PyImport_SetModule_L241_fn [a_name, a_m] h = (defaultCEnv "PyObject_SetItem" [(defaultCEnv "get_modules_dict" [(defaultCEnv "_PyThreadState_GET" [] h).1, (.int 1)] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_name, a_m] (defaultCEnv "get_modules_dict" [(defaultCEnv "_PyThreadState_GET" [] h).1, (.int 1)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1

theorem c_Python_import_c__PyImport_SetModule_L241_thm : c_Python_import_c__PyImport_SetModule_L241_spec := by unfold c_Python_import_c__PyImport_SetModule_L241_spec c_Python_import_c__PyImport_SetModule_L241_fn; c_wp

/-- Mirror of `Python/import.c:249-254` (`_PyImport_SetModuleString`). -/
def c_Python_import_c__PyImport_SetModuleString_L249_fn : CFunc :=
  { name := "_PyImport_SetModuleString"
    pyFile := "Python/import.c"
    lineStart := 249
    lineEnd := 254
    params := ["name", "m"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "modules" "get_modules_dict" [(.var "tstate"), (.int 1)]) (.ret (.call "PyMapping_SetItemString" [(.var "modules"), (.var "name"), (.var "m")])))) }

def c_Python_import_c__PyImport_SetModuleString_L249_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_m : CVal),
    callCFuncRet c_Python_import_c__PyImport_SetModuleString_L249_fn [a_name, a_m] h = (defaultCEnv "PyMapping_SetItemString" [(defaultCEnv "get_modules_dict" [(defaultCEnv "_PyThreadState_GET" [] h).1, (.int 1)] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_name, a_m] (defaultCEnv "get_modules_dict" [(defaultCEnv "_PyThreadState_GET" [] h).1, (.int 1)] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1

theorem c_Python_import_c__PyImport_SetModuleString_L249_thm : c_Python_import_c__PyImport_SetModuleString_L249_spec := by unfold c_Python_import_c__PyImport_SetModuleString_L249_spec c_Python_import_c__PyImport_SetModuleString_L249_fn; c_wp

/-- Mirror of `Python/import.c:951-965` (`exec_builtin_or_dynamic`). -/
def c_Python_import_c_exec_builtin_or_dynamic_L951_fn : CFunc :=
  { name := "exec_builtin_or_dynamic"
    pyFile := "Python/import.c"
    lineStart := 951
    lineEnd := 965
    params := ["mod"]
    body := (.seq (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "PyModule_GetState" [(.var "mod")]) (.seq (.ifElse (.var "state") (.ret (.int 0)) .nop) (.ret (.call "PyModule_Exec" [(.var "mod")]))))) }

def c_Python_import_c_exec_builtin_or_dynamic_L951_spec : Prop :=
  ∀ (h : CHeap) (o_mod : Nat),
    (((evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_mod), (evalUnOp .addr .null)] h).1)).truthy = true → (callCFuncRet c_Python_import_c_exec_builtin_or_dynamic_L951_fn [(.ptr o_mod)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_mod), (evalUnOp .addr .null)] h).1)).truthy = false → ((defaultCEnv "PyModule_GetState" [(.ptr o_mod)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_mod), (evalUnOp .addr .null)] h).2).1).truthy = true → (callCFuncRet c_Python_import_c_exec_builtin_or_dynamic_L951_fn [(.ptr o_mod)] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_mod), (evalUnOp .addr .null)] h).1)).truthy = false → ((defaultCEnv "PyModule_GetState" [(.ptr o_mod)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_mod), (evalUnOp .addr .null)] h).2).1).truthy = false → (callCFuncRet c_Python_import_c_exec_builtin_or_dynamic_L951_fn [(.ptr o_mod)] h = (defaultCEnv "PyModule_Exec" [(.ptr o_mod)] (defaultCEnv "PyModule_GetState" [(.ptr o_mod)] (defaultCEnv "__cwp_PyObject_TypeCheck" [(.ptr o_mod), (evalUnOp .addr .null)] h).2).2).1))

theorem c_Python_import_c_exec_builtin_or_dynamic_L951_thm : c_Python_import_c_exec_builtin_or_dynamic_L951_spec := by unfold c_Python_import_c_exec_builtin_or_dynamic_L951_spec c_Python_import_c_exec_builtin_or_dynamic_L951_fn; c_wp

/-- Mirror of `Python/import.c:976-989` (`_PyImport_ClearExtension`). -/
def c_Python_import_c__PyImport_ClearExtension_L976_fn : CFunc :=
  { name := "_PyImport_ClearExtension"
    pyFile := "Python/import.c"
    lineStart := 976
    lineEnd := 989
    params := ["name", "filename"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .lt (.call "clear_singlephase_extension" [(.var "interp"), (.var "name"), (.var "filename")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_import_c__PyImport_ClearExtension_L976_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_filename : CVal),
    (((evalBinOp .lt (defaultCEnv "clear_singlephase_extension" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name, a_filename] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_ClearExtension_L976_fn [a_name, a_filename] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "clear_singlephase_extension" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name, a_filename] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_ClearExtension_L976_fn [a_name, a_filename] h = (.int 0)))

theorem c_Python_import_c__PyImport_ClearExtension_L976_thm : c_Python_import_c__PyImport_ClearExtension_L976_spec := by unfold c_Python_import_c__PyImport_ClearExtension_L976_spec c_Python_import_c__PyImport_ClearExtension_L976_fn; c_wp

/-- Mirror of `Python/import.c:1062-1065` (`extensions_lock_acquire`). -/
def c_Python_import_c_extensions_lock_acquire_L1062_fn : CFunc :=
  { name := "extensions_lock_acquire"
    pyFile := "Python/import.c"
    lineStart := 1062
    lineEnd := 1065
    params := []
    body := (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.field (.field (.var "_PyRuntime") "imports") "extensions") "mutex"))])) }

def c_Python_import_c_extensions_lock_acquire_L1062_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_import_c_extensions_lock_acquire_L1062_fn [] h).fields = ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (match (match (match .null with | CVal.ptr o => h.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => h.fields o "extensions" | v => CVal.opaque "field:extensions" [v]) with | CVal.ptr o => h.fields o "mutex" | v => CVal.opaque "field:mutex" [v]))] h).2).fields ∧
    (callCFuncHeap c_Python_import_c_extensions_lock_acquire_L1062_fn [] h).exc = ((defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (match (match (match .null with | CVal.ptr o => h.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => h.fields o "extensions" | v => CVal.opaque "field:extensions" [v]) with | CVal.ptr o => h.fields o "mutex" | v => CVal.opaque "field:mutex" [v]))] h).2).exc

theorem c_Python_import_c_extensions_lock_acquire_L1062_thm : c_Python_import_c_extensions_lock_acquire_L1062_spec := by unfold c_Python_import_c_extensions_lock_acquire_L1062_spec c_Python_import_c_extensions_lock_acquire_L1062_fn; c_wp

/-- Mirror of `Python/import.c:1068-1071` (`extensions_lock_release`). -/
def c_Python_import_c_extensions_lock_release_L1068_fn : CFunc :=
  { name := "extensions_lock_release"
    pyFile := "Python/import.c"
    lineStart := 1068
    lineEnd := 1071
    params := []
    body := (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.field (.var "_PyRuntime") "imports") "extensions") "mutex"))])) }

def c_Python_import_c_extensions_lock_release_L1068_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_import_c_extensions_lock_release_L1068_fn [] h).fields = ((defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (match (match (match .null with | CVal.ptr o => h.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => h.fields o "extensions" | v => CVal.opaque "field:extensions" [v]) with | CVal.ptr o => h.fields o "mutex" | v => CVal.opaque "field:mutex" [v]))] h).2).fields ∧
    (callCFuncHeap c_Python_import_c_extensions_lock_release_L1068_fn [] h).exc = ((defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (match (match (match .null with | CVal.ptr o => h.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => h.fields o "extensions" | v => CVal.opaque "field:extensions" [v]) with | CVal.ptr o => h.fields o "mutex" | v => CVal.opaque "field:mutex" [v]))] h).2).exc

theorem c_Python_import_c_extensions_lock_release_L1068_thm : c_Python_import_c_extensions_lock_release_L1068_spec := by unfold c_Python_import_c_extensions_lock_release_L1068_spec c_Python_import_c_extensions_lock_release_L1068_fn; c_wp

/-- Mirror of `Python/import.c:1130-1140` (`alloc_extensions_cache_value`). -/
def c_Python_import_c_alloc_extensions_cache_value_L1130_fn : CFunc :=
  { name := "alloc_extensions_cache_value"
    pyFile := "Python/import.c"
    lineStart := 1130
    lineEnd := 1140
    params := []
    body := (.seq (.callAssign "value" "PyMem_RawMalloc" [(.opaque "sizeof_struct_extensions_cache_value" [])]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.opaque "compound_lit" [])) (.ret (.var "value"))))) }

def c_Python_import_c_alloc_extensions_cache_value_L1130_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_struct_extensions_cache_value" [])] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c_alloc_extensions_cache_value_L1130_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c_alloc_extensions_cache_value_L1130_fn [] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_struct_extensions_cache_value" [])] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_alloc_extensions_cache_value_L1130_fn [] h = (defaultCEnv "PyMem_RawMalloc" [(.opaque "sizeof_struct_extensions_cache_value" [])] h).1))

theorem c_Python_import_c_alloc_extensions_cache_value_L1130_thm : c_Python_import_c_alloc_extensions_cache_value_L1130_spec := by unfold c_Python_import_c_alloc_extensions_cache_value_L1130_spec c_Python_import_c_alloc_extensions_cache_value_L1130_fn; c_wp

/-- Mirror of `Python/import.c:1143-1146` (`free_extensions_cache_value`). -/
def c_Python_import_c_free_extensions_cache_value_L1143_fn : CFunc :=
  { name := "free_extensions_cache_value"
    pyFile := "Python/import.c"
    lineStart := 1143
    lineEnd := 1146
    params := ["value"]
    body := (.exprStmt (.call "PyMem_RawFree" [(.var "value")])) }

def c_Python_import_c_free_extensions_cache_value_L1143_spec : Prop :=
  ∀ (h : CHeap) (a_value : CVal),
    (callCFuncHeap c_Python_import_c_free_extensions_cache_value_L1143_fn [a_value] h).fields = ((defaultCEnv "PyMem_RawFree" [a_value] h).2).fields ∧
    (callCFuncHeap c_Python_import_c_free_extensions_cache_value_L1143_fn [a_value] h).exc = ((defaultCEnv "PyMem_RawFree" [a_value] h).2).exc

theorem c_Python_import_c_free_extensions_cache_value_L1143_thm : c_Python_import_c_free_extensions_cache_value_L1143_spec := by unfold c_Python_import_c_free_extensions_cache_value_L1143_spec c_Python_import_c_free_extensions_cache_value_L1143_fn; c_wp

/-- Mirror of `Python/import.c:1149-1153` (`_get_cached_module_index`). -/
def c_Python_import_c__get_cached_module_index_L1149_fn : CFunc :=
  { name := "_get_cached_module_index"
    pyFile := "Python/import.c"
    lineStart := 1149
    lineEnd := 1153
    params := ["cached"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "cached") "m_index") (.int 0))])) (.ret (.field (.var "cached") "m_index"))) }

def c_Python_import_c__get_cached_module_index_L1149_spec : Prop :=
  ∀ (h : CHeap) (o_cached : Nat),
    callCFuncRet c_Python_import_c__get_cached_module_index_L1149_fn [(.ptr o_cached)] h = (h.fields o_cached "m_index")

theorem c_Python_import_c__get_cached_module_index_L1149_thm : c_Python_import_c__get_cached_module_index_L1149_spec := by unfold c_Python_import_c__get_cached_module_index_L1149_spec c_Python_import_c__get_cached_module_index_L1149_fn; c_wp

/-- Mirror of `Python/import.c:1192-1195` (`restore_old_cached_def`). -/
def c_Python_import_c_restore_old_cached_def_L1192_fn : CFunc :=
  { name := "restore_old_cached_def"
    pyFile := "Python/import.c"
    lineStart := 1192
    lineEnd := 1195
    params := ["def", "oldbase"]
    body := (.assignField (.var "def") "m_base" (.unop .deref (.var "oldbase"))) }

def c_Python_import_c_restore_old_cached_def_L1192_spec : Prop :=
  ∀ (h : CHeap) (o_def : Nat) (a_oldbase : CVal),
    (callCFuncHeap c_Python_import_c_restore_old_cached_def_L1192_fn [(.ptr o_def), a_oldbase] h).fields o_def "m_base" = (evalUnOp .deref a_oldbase) ∧
    (∀ f' : String, f' ≠ "m_base" → (callCFuncHeap c_Python_import_c_restore_old_cached_def_L1192_fn [(.ptr o_def), a_oldbase] h).fields o_def f' = h.fields o_def f')

theorem c_Python_import_c_restore_old_cached_def_L1192_thm : c_Python_import_c_restore_old_cached_def_L1192_spec := by unfold c_Python_import_c_restore_old_cached_def_L1192_spec c_Python_import_c_restore_old_cached_def_L1192_fn; c_wp

/-- Mirror of `Python/import.c:1198-1201` (`cleanup_old_cached_def`). -/
def c_Python_import_c_cleanup_old_cached_def_L1198_fn : CFunc :=
  { name := "cleanup_old_cached_def"
    pyFile := "Python/import.c"
    lineStart := 1198
    lineEnd := 1201
    params := ["oldbase"]
    body := (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.var "oldbase") "m_copy")])) }

def c_Python_import_c_cleanup_old_cached_def_L1198_spec : Prop :=
  ∀ (h : CHeap) (o_oldbase : Nat),
    (callCFuncHeap c_Python_import_c_cleanup_old_cached_def_L1198_fn [(.ptr o_oldbase)] h).fields = ((defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_oldbase "m_copy")] h).2).fields ∧
    (callCFuncHeap c_Python_import_c_cleanup_old_cached_def_L1198_fn [(.ptr o_oldbase)] h).exc = ((defaultCEnv "__cwp_Py_XDECREF" [(h.fields o_oldbase "m_copy")] h).2).exc

theorem c_Python_import_c_cleanup_old_cached_def_L1198_thm : c_Python_import_c_cleanup_old_cached_def_L1198_spec := by unfold c_Python_import_c_cleanup_old_cached_def_L1198_spec c_Python_import_c_cleanup_old_cached_def_L1198_fn; c_wp

/-- Mirror of `Python/import.c:1337-1340` (`hashtable_hash_str`). -/
def c_Python_import_c_hashtable_hash_str_L1337_fn : CFunc :=
  { name := "hashtable_hash_str"
    pyFile := "Python/import.c"
    lineStart := 1337
    lineEnd := 1340
    params := ["key"]
    body := (.ret (.call "Py_HashBuffer" [(.var "key"), (.call "strlen" [(.var "key")])])) }

def c_Python_import_c_hashtable_hash_str_L1337_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal),
    callCFuncRet c_Python_import_c_hashtable_hash_str_L1337_fn [a_key] h = (defaultCEnv "Py_HashBuffer" [a_key, (defaultCEnv "strlen" [a_key] h).1] (defaultCEnv "strlen" [a_key] h).2).1

theorem c_Python_import_c_hashtable_hash_str_L1337_thm : c_Python_import_c_hashtable_hash_str_L1337_spec := by unfold c_Python_import_c_hashtable_hash_str_L1337_spec c_Python_import_c_hashtable_hash_str_L1337_fn; c_wp

/-- Mirror of `Python/import.c:1343-1346` (`hashtable_compare_str`). -/
def c_Python_import_c_hashtable_compare_str_L1343_fn : CFunc :=
  { name := "hashtable_compare_str"
    pyFile := "Python/import.c"
    lineStart := 1343
    lineEnd := 1346
    params := ["key1", "key2"]
    body := (.ret (.binop .eq (.call "strcmp" [(.var "key1"), (.var "key2")]) (.int 0))) }

def c_Python_import_c_hashtable_compare_str_L1343_spec : Prop :=
  ∀ (h : CHeap) (a_key1 : CVal) (a_key2 : CVal),
    callCFuncRet c_Python_import_c_hashtable_compare_str_L1343_fn [a_key1, a_key2] h = (evalBinOp .eq (defaultCEnv "strcmp" [a_key1, a_key2] h).1 (.int 0))

theorem c_Python_import_c_hashtable_compare_str_L1343_thm : c_Python_import_c_hashtable_compare_str_L1343_spec := by unfold c_Python_import_c_hashtable_compare_str_L1343_spec c_Python_import_c_hashtable_compare_str_L1343_fn; c_wp

/-- Mirror of `Python/import.c:1349-1352` (`hashtable_destroy_str`). -/
def c_Python_import_c_hashtable_destroy_str_L1349_fn : CFunc :=
  { name := "hashtable_destroy_str"
    pyFile := "Python/import.c"
    lineStart := 1349
    lineEnd := 1352
    params := ["ptr"]
    body := (.exprStmt (.call "PyMem_RawFree" [(.var "ptr")])) }

def c_Python_import_c_hashtable_destroy_str_L1349_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal),
    (callCFuncHeap c_Python_import_c_hashtable_destroy_str_L1349_fn [a_ptr] h).fields = ((defaultCEnv "PyMem_RawFree" [a_ptr] h).2).fields ∧
    (callCFuncHeap c_Python_import_c_hashtable_destroy_str_L1349_fn [a_ptr] h).exc = ((defaultCEnv "PyMem_RawFree" [a_ptr] h).2).exc

theorem c_Python_import_c_hashtable_destroy_str_L1349_thm : c_Python_import_c_hashtable_destroy_str_L1349_spec := by unfold c_Python_import_c_hashtable_destroy_str_L1349_spec c_Python_import_c_hashtable_destroy_str_L1349_fn; c_wp

/-- Mirror of `Python/import.c:1433-1449` (`_extensions_cache_get`). -/
def c_Python_import_c__extensions_cache_get_L1433_fn : CFunc :=
  { name := "_extensions_cache_get"
    pyFile := "Python/import.c"
    lineStart := 1433
    lineEnd := 1449
    params := ["path", "name"]
    body := (.seq (.assignLocal "value" (.int 0)) (.seq (.exprStmt (.call "extensions_lock_acquire" [])) (.seq (.callAssign "entry" "_extensions_cache_find_unlocked" [(.var "path"), (.var "name"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "entry") (.int 0)) .nop .nop) (.seq (.assignLocal "value" (.field (.var "entry") "value")) (.seq (.exprStmt (.call "extensions_lock_release" [])) (.ret (.var "value")))))))) }

def c_Python_import_c__extensions_cache_get_L1433_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal) (a_name : CVal),
    (((evalBinOp .eq (defaultCEnv "_extensions_cache_find_unlocked" [a_path, a_name, (.int 0)] (defaultCEnv "extensions_lock_acquire" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c__extensions_cache_get_L1433_fn [a_path, a_name] h = (match (defaultCEnv "_extensions_cache_find_unlocked" [a_path, a_name, (.int 0)] (defaultCEnv "extensions_lock_acquire" [] h).2).1 with | CVal.ptr o => (defaultCEnv "_extensions_cache_find_unlocked" [a_path, a_name, (.int 0)] (defaultCEnv "extensions_lock_acquire" [] h).2).2.fields o "value" | v => CVal.opaque "field:value" [v]))) ∧
    (((evalBinOp .eq (defaultCEnv "_extensions_cache_find_unlocked" [a_path, a_name, (.int 0)] (defaultCEnv "extensions_lock_acquire" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c__extensions_cache_get_L1433_fn [a_path, a_name] h = (match (defaultCEnv "_extensions_cache_find_unlocked" [a_path, a_name, (.int 0)] (defaultCEnv "extensions_lock_acquire" [] h).2).1 with | CVal.ptr o => (defaultCEnv "_extensions_cache_find_unlocked" [a_path, a_name, (.int 0)] (defaultCEnv "extensions_lock_acquire" [] h).2).2.fields o "value" | v => CVal.opaque "field:value" [v])))

theorem c_Python_import_c__extensions_cache_get_L1433_thm : c_Python_import_c__extensions_cache_get_L1433_spec := by unfold c_Python_import_c__extensions_cache_get_L1433_spec c_Python_import_c__extensions_cache_get_L1433_fn; c_wp

/-- Mirror of `Python/import.c:1629-1640` (`_PyImport_CheckSubinterpIncompatibleExtensionAllowed`). -/
def c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_fn : CFunc :=
  { name := "_PyImport_CheckSubinterpIncompatibleExtensionAllowed"
    pyFile := "Python/import.c"
    lineStart := 1629
    lineEnd := 1640
    params := ["name"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.call "check_multi_interp_extensions" [(.var "interp")]) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_Py_IsMainInterpreter" [(.var "interp")]))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ImportError"), (.str "module %s does not support loading in subinterpreters"), (.var "name")])) (.ret (.unop .neg (.int 1))))) .nop) (.ret (.int 0)))) }

def c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (((defaultCEnv "check_multi_interp_extensions" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1).truthy = true → ((callCFuncHeap c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_fn [a_name] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_fn [a_name] h = (evalUnOp .neg (.int 1)))) ∧
    (((defaultCEnv "check_multi_interp_extensions" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1).truthy = false → (callCFuncRet c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_fn [a_name] h = (.int 0)))

theorem c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_thm : c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_spec := by unfold c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_spec c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_fn; c_wp

/-- Mirror of `Python/import.c:1762-1775` (`is_core_module`). -/
def c_Python_import_c_is_core_module_L1762_fn : CFunc :=
  { name := "is_core_module"
    pyFile := "Python/import.c"
    lineStart := 1762
    lineEnd := 1775
    params := ["interp", "name", "path"]
    body := (.seq (.ifElse (.binop .eq (.var "path") (.var "name")) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "name"), (.str "sys")]) (.int 0)) (.ret (.int 1)) .nop) (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "name"), (.str "builtins")]) (.int 0)) (.ret (.int 1)) .nop)) .nop) (.ret (.int 0))) }

def c_Python_import_c_is_core_module_L1762_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal) (a_name : CVal) (a_path : CVal),
    (((evalBinOp .eq a_path a_name)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (.str "sys")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_is_core_module_L1762_fn [a_interp, a_name, a_path] h = (.int 1))) ∧
    (((evalBinOp .eq a_path a_name)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (.str "sys")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (.str "builtins")] (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (.str "sys")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_import_c_is_core_module_L1762_fn [a_interp, a_name, a_path] h = (.int 1))) ∧
    (((evalBinOp .eq a_path a_name)).truthy = true → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (.str "sys")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (.str "builtins")] (defaultCEnv "PyUnicode_CompareWithASCIIString" [a_name, (.str "sys")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_import_c_is_core_module_L1762_fn [a_interp, a_name, a_path] h = (.int 0))) ∧
    (((evalBinOp .eq a_path a_name)).truthy = false → (callCFuncRet c_Python_import_c_is_core_module_L1762_fn [a_interp, a_name, a_path] h = (.int 0)))

theorem c_Python_import_c_is_core_module_L1762_thm : c_Python_import_c_is_core_module_L1762_spec := by unfold c_Python_import_c_is_core_module_L1762_spec c_Python_import_c_is_core_module_L1762_fn; c_wp

/-- Mirror of `Python/import.c:2722-2727` (`fini_builtin_modules_table`). -/
def c_Python_import_c_fini_builtin_modules_table_L2722_fn : CFunc :=
  { name := "fini_builtin_modules_table"
    pyFile := "Python/import.c"
    lineStart := 2722
    lineEnd := 2727
    params := []
    body := (.seq (.assignLocal "inittab" (.field (.field (.var "_PyRuntime") "imports") "inittab")) (.seq (.assignField (.field (.var "_PyRuntime") "imports") "inittab" (.int 0)) (.exprStmt (.call "_PyMem_DefaultRawFree" [(.var "inittab")])))) }

def c_Python_import_c_fini_builtin_modules_table_L2722_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Python_import_c_fini_builtin_modules_table_L2722_fn [] h).fields = ((defaultCEnv "_PyMem_DefaultRawFree" [(match (match .null with | CVal.ptr o => h.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => h.fields o "inittab" | v => CVal.opaque "field:inittab" [v])] (match (match .null with | CVal.ptr o => h.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => h.setField o "inittab" (.int 0) | _ => h)).2).fields ∧
    (callCFuncHeap c_Python_import_c_fini_builtin_modules_table_L2722_fn [] h).exc = ((defaultCEnv "_PyMem_DefaultRawFree" [(match (match .null with | CVal.ptr o => h.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => h.fields o "inittab" | v => CVal.opaque "field:inittab" [v])] (match (match .null with | CVal.ptr o => h.fields o "imports" | v => CVal.opaque "field:imports" [v]) with | CVal.ptr o => h.setField o "inittab" (.int 0) | _ => h)).2).exc

theorem c_Python_import_c_fini_builtin_modules_table_L2722_thm : c_Python_import_c_fini_builtin_modules_table_L2722_spec := by unfold c_Python_import_c_fini_builtin_modules_table_L2722_spec c_Python_import_c_fini_builtin_modules_table_L2722_fn; c_wp

/-- Mirror of `Python/import.c:2761-2764` (`PyImport_GetMagicNumber`). -/
def c_Python_import_c_PyImport_GetMagicNumber_L2761_fn : CFunc :=
  { name := "PyImport_GetMagicNumber"
    pyFile := "Python/import.c"
    lineStart := 2761
    lineEnd := 2764
    params := []
    body := (.ret (.binop .bor (.binop .bor (.int 3666) (.binop .shl (.int 13) (.int 16))) (.binop .shl (.int 10) (.int 24)))) }

def c_Python_import_c_PyImport_GetMagicNumber_L2761_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_import_c_PyImport_GetMagicNumber_L2761_fn [] h = (evalBinOp .bor (evalBinOp .bor (.int 3666) (evalBinOp .shl (.int 13) (.int 16))) (evalBinOp .shl (.int 10) (.int 24)))

theorem c_Python_import_c_PyImport_GetMagicNumber_L2761_thm : c_Python_import_c_PyImport_GetMagicNumber_L2761_spec := by unfold c_Python_import_c_PyImport_GetMagicNumber_L2761_spec c_Python_import_c_PyImport_GetMagicNumber_L2761_fn; c_wp

/-- Mirror of `Python/import.c:2769-2772` (`PyImport_GetMagicTag`). -/
def c_Python_import_c_PyImport_GetMagicTag_L2769_fn : CFunc :=
  { name := "PyImport_GetMagicTag"
    pyFile := "Python/import.c"
    lineStart := 2769
    lineEnd := 2772
    params := []
    body := (.ret (.var "_PySys_ImplCacheTag")) }

def c_Python_import_c_PyImport_GetMagicTag_L2769_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_import_c_PyImport_GetMagicTag_L2769_fn [] h = .null

theorem c_Python_import_c_PyImport_GetMagicTag_L2769_thm : c_Python_import_c_PyImport_GetMagicTag_L2769_spec := by unfold c_Python_import_c_PyImport_GetMagicTag_L2769_spec c_Python_import_c_PyImport_GetMagicTag_L2769_fn; c_wp

/-- Mirror of `Python/import.c:2790-2794` (`PyImport_ExecCodeModule`). -/
def c_Python_import_c_PyImport_ExecCodeModule_L2790_fn : CFunc :=
  { name := "PyImport_ExecCodeModule"
    pyFile := "Python/import.c"
    lineStart := 2790
    lineEnd := 2794
    params := ["name", "co"]
    body := (.ret (.call "PyImport_ExecCodeModuleWithPathnames" [(.var "name"), (.var "co"), (.int 0), (.int 0)])) }

def c_Python_import_c_PyImport_ExecCodeModule_L2790_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_co : CVal),
    callCFuncRet c_Python_import_c_PyImport_ExecCodeModule_L2790_fn [a_name, a_co] h = (defaultCEnv "PyImport_ExecCodeModuleWithPathnames" [a_name, a_co, (.int 0), (.int 0)] h).1

theorem c_Python_import_c_PyImport_ExecCodeModule_L2790_thm : c_Python_import_c_PyImport_ExecCodeModule_L2790_spec := by unfold c_Python_import_c_PyImport_ExecCodeModule_L2790_spec c_Python_import_c_PyImport_ExecCodeModule_L2790_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-import-c-import-add-module-L426"
    pyFile := "Python/import.c"
    pyFns := ["import_add_module"]
    statement := "import_add_module satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:426-438"
    status := .proven
    prop := ``c_Python_import_c_import_add_module_L426_spec
    thm := some ``c_Python_import_c_import_add_module_L426_thm },
  { id := "c-wp-Python-import-c-PyImport-AddModuleRef-L441"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_AddModuleRef"]
    statement := "PyImport_AddModuleRef satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:441-451"
    status := .proven
    prop := ``c_Python_import_c_PyImport_AddModuleRef_L441_spec
    thm := some ``c_Python_import_c_PyImport_AddModuleRef_L441_thm },
  { id := "c-wp-Python-import-c-PyImport-AddModule-L492"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_AddModule"]
    statement := "PyImport_AddModule satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:492-501"
    status := .proven
    prop := ``c_Python_import_c_PyImport_AddModule_L492_spec
    thm := some ``c_Python_import_c_PyImport_AddModule_L492_thm },
  { id := "c-wp-Python-import-c-PyImport-GetNextModuleIndex-L534"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_GetNextModuleIndex"]
    statement := "_PyImport_GetNextModuleIndex satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:534-537"
    status := .proven
    prop := ``c_Python_import_c__PyImport_GetNextModuleIndex_L534_spec
    thm := some ``c_Python_import_c__PyImport_GetNextModuleIndex_L534_thm },
  { id := "c-wp-Python-import-c-PyState-FindModule-L637"
    pyFile := "Python/import.c"
    pyFns := ["PyState_FindModule"]
    statement := "PyState_FindModule satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:637-645"
    status := .proven
    prop := ``c_Python_import_c_PyState_FindModule_L637_spec
    thm := some ``c_Python_import_c_PyState_FindModule_L637_thm },
  { id := "c-wp-Python-import-c-PyState-AddModule-L652"
    pyFile := "Python/import.c"
    pyFns := ["_PyState_AddModule"]
    statement := "_PyState_AddModule satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:652-667"
    status := .proven
    prop := ``c_Python_import_c__PyState_AddModule_L652_spec
    thm := some ``c_Python_import_c__PyState_AddModule_L652_thm },
  { id := "c-wp-Python-import-c-PyState-RemoveModule-L700"
    pyFile := "Python/import.c"
    pyFns := ["PyState_RemoveModule"]
    statement := "PyState_RemoveModule satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:700-711"
    status := .proven
    prop := ``c_Python_import_c_PyState_RemoveModule_L700_spec
    thm := some ``c_Python_import_c_PyState_RemoveModule_L700_thm },
  { id := "c-wp-Python-import-c-PyImport-ResolveNameWithPackageContext-L914"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_ResolveNameWithPackageContext"]
    statement := "_PyImport_ResolveNameWithPackageContext satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:914-924"
    status := .proven
    prop := ``c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_spec
    thm := some ``c_Python_import_c__PyImport_ResolveNameWithPackageContext_L914_thm },
  { id := "c-wp-Python-import-c-PyImport-SwapPackageContext-L927"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_SwapPackageContext"]
    statement := "_PyImport_SwapPackageContext satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:927-932"
    status := .proven
    prop := ``c_Python_import_c__PyImport_SwapPackageContext_L927_spec
    thm := some ``c_Python_import_c__PyImport_SwapPackageContext_L927_thm },
  { id := "c-wp-Python-import-c-is-interpreter-isolated-L50"
    pyFile := "Python/import.c"
    pyFns := ["is_interpreter_isolated"]
    statement := "is_interpreter_isolated satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:50-55"
    status := .proven
    prop := ``c_Python_import_c_is_interpreter_isolated_L50_spec
    thm := some ``c_Python_import_c_is_interpreter_isolated_L50_thm },
  { id := "c-wp-Python-import-c-PyImport-AcquireLock-L153"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_AcquireLock"]
    statement := "_PyImport_AcquireLock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:153-156"
    status := .proven
    prop := ``c_Python_import_c__PyImport_AcquireLock_L153_spec
    thm := some ``c_Python_import_c__PyImport_AcquireLock_L153_thm },
  { id := "c-wp-Python-import-c-PyImport-ReleaseLock-L159"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_ReleaseLock"]
    statement := "_PyImport_ReleaseLock satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:159-162"
    status := .proven
    prop := ``c_Python_import_c__PyImport_ReleaseLock_L159_spec
    thm := some ``c_Python_import_c__PyImport_ReleaseLock_L159_thm },
  { id := "c-wp-Python-import-c-PyImport-ClearModules-L208"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_ClearModules"]
    statement := "_PyImport_ClearModules satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:208-211"
    status := .proven
    prop := ``c_Python_import_c__PyImport_ClearModules_L208_spec
    thm := some ``c_Python_import_c__PyImport_ClearModules_L208_thm },
  { id := "c-wp-Python-import-c-PyImport-GetModuleDict-L234"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_GetModuleDict"]
    statement := "PyImport_GetModuleDict satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:234-238"
    status := .proven
    prop := ``c_Python_import_c_PyImport_GetModuleDict_L234_spec
    thm := some ``c_Python_import_c_PyImport_GetModuleDict_L234_thm },
  { id := "c-wp-Python-import-c-PyImport-SetModule-L241"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_SetModule"]
    statement := "_PyImport_SetModule satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:241-246"
    status := .proven
    prop := ``c_Python_import_c__PyImport_SetModule_L241_spec
    thm := some ``c_Python_import_c__PyImport_SetModule_L241_thm },
  { id := "c-wp-Python-import-c-PyImport-SetModuleString-L249"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_SetModuleString"]
    statement := "_PyImport_SetModuleString satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:249-254"
    status := .proven
    prop := ``c_Python_import_c__PyImport_SetModuleString_L249_spec
    thm := some ``c_Python_import_c__PyImport_SetModuleString_L249_thm },
  { id := "c-wp-Python-import-c-exec-builtin-or-dynamic-L951"
    pyFile := "Python/import.c"
    pyFns := ["exec_builtin_or_dynamic"]
    statement := "exec_builtin_or_dynamic satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:951-965"
    status := .proven
    prop := ``c_Python_import_c_exec_builtin_or_dynamic_L951_spec
    thm := some ``c_Python_import_c_exec_builtin_or_dynamic_L951_thm },
  { id := "c-wp-Python-import-c-PyImport-ClearExtension-L976"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_ClearExtension"]
    statement := "_PyImport_ClearExtension satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:976-989"
    status := .proven
    prop := ``c_Python_import_c__PyImport_ClearExtension_L976_spec
    thm := some ``c_Python_import_c__PyImport_ClearExtension_L976_thm },
  { id := "c-wp-Python-import-c-extensions-lock-acquire-L1062"
    pyFile := "Python/import.c"
    pyFns := ["extensions_lock_acquire"]
    statement := "extensions_lock_acquire satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:1062-1065"
    status := .proven
    prop := ``c_Python_import_c_extensions_lock_acquire_L1062_spec
    thm := some ``c_Python_import_c_extensions_lock_acquire_L1062_thm },
  { id := "c-wp-Python-import-c-extensions-lock-release-L1068"
    pyFile := "Python/import.c"
    pyFns := ["extensions_lock_release"]
    statement := "extensions_lock_release satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:1068-1071"
    status := .proven
    prop := ``c_Python_import_c_extensions_lock_release_L1068_spec
    thm := some ``c_Python_import_c_extensions_lock_release_L1068_thm },
  { id := "c-wp-Python-import-c-alloc-extensions-cache-value-L1130"
    pyFile := "Python/import.c"
    pyFns := ["alloc_extensions_cache_value"]
    statement := "alloc_extensions_cache_value satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:1130-1140"
    status := .proven
    prop := ``c_Python_import_c_alloc_extensions_cache_value_L1130_spec
    thm := some ``c_Python_import_c_alloc_extensions_cache_value_L1130_thm },
  { id := "c-wp-Python-import-c-free-extensions-cache-value-L1143"
    pyFile := "Python/import.c"
    pyFns := ["free_extensions_cache_value"]
    statement := "free_extensions_cache_value satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:1143-1146"
    status := .proven
    prop := ``c_Python_import_c_free_extensions_cache_value_L1143_spec
    thm := some ``c_Python_import_c_free_extensions_cache_value_L1143_thm },
  { id := "c-wp-Python-import-c-get-cached-module-index-L1149"
    pyFile := "Python/import.c"
    pyFns := ["_get_cached_module_index"]
    statement := "_get_cached_module_index satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:1149-1153"
    status := .proven
    prop := ``c_Python_import_c__get_cached_module_index_L1149_spec
    thm := some ``c_Python_import_c__get_cached_module_index_L1149_thm },
  { id := "c-wp-Python-import-c-restore-old-cached-def-L1192"
    pyFile := "Python/import.c"
    pyFns := ["restore_old_cached_def"]
    statement := "restore_old_cached_def satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:1192-1195"
    status := .proven
    prop := ``c_Python_import_c_restore_old_cached_def_L1192_spec
    thm := some ``c_Python_import_c_restore_old_cached_def_L1192_thm },
  { id := "c-wp-Python-import-c-cleanup-old-cached-def-L1198"
    pyFile := "Python/import.c"
    pyFns := ["cleanup_old_cached_def"]
    statement := "cleanup_old_cached_def satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:1198-1201"
    status := .proven
    prop := ``c_Python_import_c_cleanup_old_cached_def_L1198_spec
    thm := some ``c_Python_import_c_cleanup_old_cached_def_L1198_thm },
  { id := "c-wp-Python-import-c-hashtable-hash-str-L1337"
    pyFile := "Python/import.c"
    pyFns := ["hashtable_hash_str"]
    statement := "hashtable_hash_str satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:1337-1340"
    status := .proven
    prop := ``c_Python_import_c_hashtable_hash_str_L1337_spec
    thm := some ``c_Python_import_c_hashtable_hash_str_L1337_thm },
  { id := "c-wp-Python-import-c-hashtable-compare-str-L1343"
    pyFile := "Python/import.c"
    pyFns := ["hashtable_compare_str"]
    statement := "hashtable_compare_str satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:1343-1346"
    status := .proven
    prop := ``c_Python_import_c_hashtable_compare_str_L1343_spec
    thm := some ``c_Python_import_c_hashtable_compare_str_L1343_thm },
  { id := "c-wp-Python-import-c-hashtable-destroy-str-L1349"
    pyFile := "Python/import.c"
    pyFns := ["hashtable_destroy_str"]
    statement := "hashtable_destroy_str satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:1349-1352"
    status := .proven
    prop := ``c_Python_import_c_hashtable_destroy_str_L1349_spec
    thm := some ``c_Python_import_c_hashtable_destroy_str_L1349_thm },
  { id := "c-wp-Python-import-c-extensions-cache-get-L1433"
    pyFile := "Python/import.c"
    pyFns := ["_extensions_cache_get"]
    statement := "_extensions_cache_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:1433-1449"
    status := .proven
    prop := ``c_Python_import_c__extensions_cache_get_L1433_spec
    thm := some ``c_Python_import_c__extensions_cache_get_L1433_thm },
  { id := "c-wp-Python-import-c-PyImport-CheckSubinterpIncompatibleExtensionAllowed-L1629"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_CheckSubinterpIncompatibleExtensionAllowed"]
    statement := "_PyImport_CheckSubinterpIncompatibleExtensionAllowed satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:1629-1640"
    status := .proven
    prop := ``c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_spec
    thm := some ``c_Python_import_c__PyImport_CheckSubinterpIncompatibleExtensionAllowed_L1629_thm },
  { id := "c-wp-Python-import-c-is-core-module-L1762"
    pyFile := "Python/import.c"
    pyFns := ["is_core_module"]
    statement := "is_core_module satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:1762-1775"
    status := .proven
    prop := ``c_Python_import_c_is_core_module_L1762_spec
    thm := some ``c_Python_import_c_is_core_module_L1762_thm },
  { id := "c-wp-Python-import-c-fini-builtin-modules-table-L2722"
    pyFile := "Python/import.c"
    pyFns := ["fini_builtin_modules_table"]
    statement := "fini_builtin_modules_table satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:2722-2727"
    status := .proven
    prop := ``c_Python_import_c_fini_builtin_modules_table_L2722_spec
    thm := some ``c_Python_import_c_fini_builtin_modules_table_L2722_thm },
  { id := "c-wp-Python-import-c-PyImport-GetMagicNumber-L2761"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_GetMagicNumber"]
    statement := "PyImport_GetMagicNumber satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:2761-2764"
    status := .proven
    prop := ``c_Python_import_c_PyImport_GetMagicNumber_L2761_spec
    thm := some ``c_Python_import_c_PyImport_GetMagicNumber_L2761_thm },
  { id := "c-wp-Python-import-c-PyImport-GetMagicTag-L2769"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_GetMagicTag"]
    statement := "PyImport_GetMagicTag satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:2769-2772"
    status := .proven
    prop := ``c_Python_import_c_PyImport_GetMagicTag_L2769_spec
    thm := some ``c_Python_import_c_PyImport_GetMagicTag_L2769_thm },
  { id := "c-wp-Python-import-c-PyImport-ExecCodeModule-L2790"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ExecCodeModule"]
    statement := "PyImport_ExecCodeModule satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:2790-2794"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ExecCodeModule_L2790_spec
    thm := some ``c_Python_import_c_PyImport_ExecCodeModule_L2790_thm }
]

end PyLean.CWP.CWave15a
