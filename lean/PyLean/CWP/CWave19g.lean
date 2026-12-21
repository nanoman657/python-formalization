import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave19g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/import.c:1693-1710` (`switch_to_main_interpreter`). -/
def c_Python_import_c_switch_to_main_interpreter_L1693_fn : CFunc :=
  { name := "switch_to_main_interpreter"
    pyFile := "Python/import.c"
    lineStart := 1693
    lineEnd := 1710
    params := ["tstate"]
    body := (.seq (.ifElse (.call "_Py_IsMainInterpreter" [(.field (.var "tstate") "interp")]) (.ret (.var "tstate")) .nop) (.seq (.callAssign "main_tstate" "_PyThreadState_NewBound" [(.call "_PyInterpreterState_Main" []), (.int 5)]) (.seq (.ifElse (.binop .eq (.var "main_tstate") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "old_tstate" "PyThreadState_Swap" [(.var "main_tstate")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "old_tstate") (.var "tstate"))])) (.ret (.var "main_tstate"))))))) }

def c_Python_import_c_switch_to_main_interpreter_L1693_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).1).truthy = true → (callCFuncRet c_Python_import_c_switch_to_main_interpreter_L1693_fn [(CVal.ptr o_tstate)] h = (CVal.ptr o_tstate))) ∧
    (((defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyThreadState_NewBound" [(defaultCEnv "_PyInterpreterState_Main" [] (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).2).1, (CVal.int 5)] (defaultCEnv "_PyInterpreterState_Main" [] (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_switch_to_main_interpreter_L1693_fn [(CVal.ptr o_tstate)] h = (CVal.int 0))) ∧
    (((defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).1).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyThreadState_NewBound" [(defaultCEnv "_PyInterpreterState_Main" [] (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).2).1, (CVal.int 5)] (defaultCEnv "_PyInterpreterState_Main" [] (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_switch_to_main_interpreter_L1693_fn [(CVal.ptr o_tstate)] h = (defaultCEnv "_PyThreadState_NewBound" [(defaultCEnv "_PyInterpreterState_Main" [] (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).2).1, (CVal.int 5)] (defaultCEnv "_PyInterpreterState_Main" [] (defaultCEnv "_Py_IsMainInterpreter" [(h.fields o_tstate "interp")] h).2).2).1))

theorem c_Python_import_c_switch_to_main_interpreter_L1693_thm : c_Python_import_c_switch_to_main_interpreter_L1693_spec := by unfold c_Python_import_c_switch_to_main_interpreter_L1693_spec c_Python_import_c_switch_to_main_interpreter_L1693_fn; c_wp_ext

/-- Mirror of `Python/import.c:1713-1739` (`switch_back_from_main_interpreter`). -/
def c_Python_import_c_switch_back_from_main_interpreter_L1713_fn : CFunc :=
  { name := "switch_back_from_main_interpreter"
    pyFile := "Python/import.c"
    lineStart := 1713
    lineEnd := 1739
    params := ["tstate", "main_tstate", "tempobj"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "main_tstate") (.call "PyThreadState_Get" []))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_Py_IsMainInterpreter" [(.field (.var "main_tstate") "interp")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "tstate") "interp") (.field (.var "main_tstate") "interp"))])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_MemoryError")]) (.exprStmt (.call "PyErr_Clear" [])) (.exprStmt (.call "PyErr_PrintEx" [(.int 0)]))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "tempobj")])) (.seq (.exprStmt (.call "PyThreadState_Clear" [(.var "main_tstate")])) (.seq (.exprStmt (.call "PyThreadState_Swap" [(.var "tstate")])) (.exprStmt (.call "PyThreadState_Delete" [(.var "main_tstate")]))))))))) }

def c_Python_import_c_switch_back_from_main_interpreter_L1713_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_main_tstate : Nat) (o_tempobj : Nat),
    (((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "PyThreadState_Get" [] h).2.fields o_main_tstate "interp")] (defaultCEnv "PyThreadState_Get" [] h).2).2).1).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "PyThreadState_Get" [] h).2.fields o_main_tstate "interp")] (defaultCEnv "PyThreadState_Get" [] h).2).2).2).1).truthy = true → ((callCFuncHeap c_Python_import_c_switch_back_from_main_interpreter_L1713_fn [(CVal.ptr o_tstate), (CVal.ptr o_main_tstate), (CVal.ptr o_tempobj)] h).exc = none)) ∧
    (((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "PyThreadState_Get" [] h).2.fields o_main_tstate "interp")] (defaultCEnv "PyThreadState_Get" [] h).2).2).1).truthy = true → ((defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "PyThreadState_Get" [] h).2.fields o_main_tstate "interp")] (defaultCEnv "PyThreadState_Get" [] h).2).2).2).1).truthy = false → ((callCFuncHeap c_Python_import_c_switch_back_from_main_interpreter_L1713_fn [(CVal.ptr o_tstate), (CVal.ptr o_main_tstate), (CVal.ptr o_tempobj)] h).fields = ((defaultCEnv "PyThreadState_Delete" [(CVal.ptr o_main_tstate)] (defaultCEnv "PyThreadState_Swap" [(CVal.ptr o_tstate)] (defaultCEnv "PyThreadState_Clear" [(CVal.ptr o_main_tstate)] ((defaultCEnv "PyErr_PrintEx" [(CVal.int 0)] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "PyThreadState_Get" [] h).2.fields o_main_tstate "interp")] (defaultCEnv "PyThreadState_Get" [] h).2).2).2).2).2.decRef o_tempobj)).2).2).2).fields ∧ (callCFuncHeap c_Python_import_c_switch_back_from_main_interpreter_L1713_fn [(CVal.ptr o_tstate), (CVal.ptr o_main_tstate), (CVal.ptr o_tempobj)] h).exc = ((defaultCEnv "PyThreadState_Delete" [(CVal.ptr o_main_tstate)] (defaultCEnv "PyThreadState_Swap" [(CVal.ptr o_tstate)] (defaultCEnv "PyThreadState_Clear" [(CVal.ptr o_main_tstate)] ((defaultCEnv "PyErr_PrintEx" [(CVal.int 0)] (defaultCEnv "PyErr_ExceptionMatches" [CVal.null] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "PyThreadState_Get" [] h).2.fields o_main_tstate "interp")] (defaultCEnv "PyThreadState_Get" [] h).2).2).2).2).2.decRef o_tempobj)).2).2).2).exc)) ∧
    (((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "PyThreadState_Get" [] h).2.fields o_main_tstate "interp")] (defaultCEnv "PyThreadState_Get" [] h).2).2).1).truthy = false → ((callCFuncHeap c_Python_import_c_switch_back_from_main_interpreter_L1713_fn [(CVal.ptr o_tstate), (CVal.ptr o_main_tstate), (CVal.ptr o_tempobj)] h).fields = ((defaultCEnv "PyThreadState_Delete" [(CVal.ptr o_main_tstate)] (defaultCEnv "PyThreadState_Swap" [(CVal.ptr o_tstate)] (defaultCEnv "PyThreadState_Clear" [(CVal.ptr o_main_tstate)] ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "PyThreadState_Get" [] h).2.fields o_main_tstate "interp")] (defaultCEnv "PyThreadState_Get" [] h).2).2).2.decRef o_tempobj)).2).2).2).fields ∧ (callCFuncHeap c_Python_import_c_switch_back_from_main_interpreter_L1713_fn [(CVal.ptr o_tstate), (CVal.ptr o_main_tstate), (CVal.ptr o_tempobj)] h).exc = ((defaultCEnv "PyThreadState_Delete" [(CVal.ptr o_main_tstate)] (defaultCEnv "PyThreadState_Swap" [(CVal.ptr o_tstate)] (defaultCEnv "PyThreadState_Clear" [(CVal.ptr o_main_tstate)] ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "_Py_IsMainInterpreter" [((defaultCEnv "PyThreadState_Get" [] h).2.fields o_main_tstate "interp")] (defaultCEnv "PyThreadState_Get" [] h).2).2).2.decRef o_tempobj)).2).2).2).exc))

theorem c_Python_import_c_switch_back_from_main_interpreter_L1713_thm : c_Python_import_c_switch_back_from_main_interpreter_L1713_spec := by unfold c_Python_import_c_switch_back_from_main_interpreter_L1713_spec c_Python_import_c_switch_back_from_main_interpreter_L1713_fn; c_wp_ext

/-- Mirror of `Python/import.c:4204-4221` (`ensure_lazy_pending_submodules`). -/
def c_Python_import_c_ensure_lazy_pending_submodules_L4204_fn : CFunc :=
  { name := "ensure_lazy_pending_submodules"
    pyFile := "Python/import.c"
    lineStart := 4204
    lineEnd := 4221
    params := ["lazy_modules", "parent"]
    body := (.seq (.exprStmt (.call "__cwp_Py_BEGIN_CRITICAL_SECTION" [(.var "lazy_modules")])) (.seq (.callAssign "err" "_PyDict_GetItemRef_Unicode_LockHeld" [(.var "lazy_modules"), (.var "parent"), (.unop .addr (.var "lazy_submodules"))]) (.seq (.ifElse (.binop .eq (.var "err") (.int 0)) (.seq (.callAssign "lazy_submodules" "PyDict_New" []) (.ifElse (.binop .and (.binop .ne (.var "lazy_submodules") (.int 0)) (.binop .lt (.call "_PyDict_SetItem_LockHeld" [(.var "lazy_modules"), (.var "parent"), (.var "lazy_submodules")]) (.int 0))) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "lazy_submodules"))])) .nop)) .nop) (.seq (.exprStmt (.call "__cwp_Py_END_CRITICAL_SECTION" [])) (.ret (.var "lazy_submodules")))))) }

def c_Python_import_c_ensure_lazy_pending_submodules_L4204_spec : Prop :=
  ∀ (h : CHeap) (a_lazy_modules : CVal) (a_parent : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyDict_SetItem_LockHeld" [a_lazy_modules, a_parent, (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).2).1] (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).2).2).1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_import_c_ensure_lazy_pending_submodules_L4204_fn [a_lazy_modules, a_parent] h = (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).2).1 (CVal.int 0)) (evalBinOp .lt (defaultCEnv "_PyDict_SetItem_LockHeld" [a_lazy_modules, a_parent, (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).2).1] (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).2).2).1 (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_import_c_ensure_lazy_pending_submodules_L4204_fn [a_lazy_modules, a_parent] h = (defaultCEnv "PyDict_New" [] (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (((evalBinOp .eq (defaultCEnv "_PyDict_GetItemRef_Unicode_LockHeld" [a_lazy_modules, a_parent, (evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_ensure_lazy_pending_submodules_L4204_fn [a_lazy_modules, a_parent] h = CVal.null))

theorem c_Python_import_c_ensure_lazy_pending_submodules_L4204_thm : c_Python_import_c_ensure_lazy_pending_submodules_L4204_spec := by unfold c_Python_import_c_ensure_lazy_pending_submodules_L4204_spec c_Python_import_c_ensure_lazy_pending_submodules_L4204_fn; c_wp_ext

/-- Mirror of `Python/import.c:4714-4723` (`_PyImport_Init`). -/
def c_Python_import_c__PyImport_Init_L4714_fn : CFunc :=
  { name := "_PyImport_Init"
    pyFile := "Python/import.c"
    lineStart := 4714
    lineEnd := 4723
    params := []
    body := (.seq (.ifElse (.binop .ne (.field (.field (.var "_PyRuntime") "imports") "inittab") (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) (.seq (.ifElse (.binop .ne (.call "init_builtin_modules_table" []) (.int 0)) (.ret (.call "PyStatus_NoMemory" [])) .nop) (.ret (.opaque "compound_lit" [])))) }

def c_Python_import_c__PyImport_Init_L4714_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .ne (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_Init_L4714_fn [] h = (CVal.opaque "compound_lit" []))) ∧
    (((evalBinOp .ne (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "init_builtin_modules_table" [] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_Init_L4714_fn [] h = (defaultCEnv "PyStatus_NoMemory" [] (defaultCEnv "init_builtin_modules_table" [] h).2).1)) ∧
    (((evalBinOp .ne (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "init_builtin_modules_table" [] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_Init_L4714_fn [] h = (CVal.opaque "compound_lit" [])))

theorem c_Python_import_c__PyImport_Init_L4714_thm : c_Python_import_c__PyImport_Init_L4714_spec := by unfold c_Python_import_c__PyImport_Init_L4714_spec c_Python_import_c__PyImport_Init_L4714_fn; c_wp_ext

/-- Mirror of `Python/import.c:4774-4779` (`_PyImport_IsInitialized`). -/
def c_Python_import_c__PyImport_IsInitialized_L4774_fn : CFunc :=
  { name := "_PyImport_IsInitialized"
    pyFile := "Python/import.c"
    lineStart := 4774
    lineEnd := 4779
    params := ["interp"]
    body := (.seq (.ifElse (.binop .eq (.field (.field (.var "interp") "imports") "modules") (.int 0)) (.ret (.int 0)) .nop) (.ret (.int 1))) }

def c_Python_import_c__PyImport_IsInitialized_L4774_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (((evalBinOp .eq (fieldVal h (h.fields o_interp "imports") "modules") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_IsInitialized_L4774_fn [(CVal.ptr o_interp)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_interp "imports") "modules") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_IsInitialized_L4774_fn [(CVal.ptr o_interp)] h = (CVal.int 1)))

theorem c_Python_import_c__PyImport_IsInitialized_L4774_thm : c_Python_import_c__PyImport_IsInitialized_L4774_spec := by unfold c_Python_import_c__PyImport_IsInitialized_L4774_spec c_Python_import_c__PyImport_IsInitialized_L4774_fn; c_wp_ext

/-- Mirror of `Python/import.c:4859-4876` (`_PyImport_InitExternal`). -/
def c_Python_import_c__PyImport_InitExternal_L4859_fn : CFunc :=
  { name := "_PyImport_InitExternal"
    pyFile := "Python/import.c"
    lineStart := 4859
    lineEnd := 4876
    params := ["tstate"]
    body := (.seq (.assignLocal "verbose" (.field (.call "_PyInterpreterState_GetConfig" [(.field (.var "tstate") "interp")]) "verbose")) (.seq (.ifElse (.binop .ne (.call "init_importlib_external" [(.field (.var "tstate") "interp")]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_Print" [(.var "tstate")])) (.ret (.opaque "compound_lit" []))) .nop) (.seq (.ifElse (.binop .ne (.call "init_zipimport" [(.var "tstate"), (.var "verbose")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Print" [])) (.ret (.opaque "compound_lit" []))) .nop) (.ret (.opaque "compound_lit" []))))) }

def c_Python_import_c__PyImport_InitExternal_L4859_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (((evalBinOp .ne (defaultCEnv "init_importlib_external" [((defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2.fields o_tstate "interp")] (defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_InitExternal_L4859_fn [(CVal.ptr o_tstate)] h = (CVal.opaque "compound_lit" []))) ∧
    (((evalBinOp .ne (defaultCEnv "init_importlib_external" [((defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2.fields o_tstate "interp")] (defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "init_zipimport" [(CVal.ptr o_tstate), (fieldVal (defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2 (defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).1 "verbose")] (defaultCEnv "init_importlib_external" [((defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2.fields o_tstate "interp")] (defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_InitExternal_L4859_fn [(CVal.ptr o_tstate)] h = (CVal.opaque "compound_lit" []))) ∧
    (((evalBinOp .ne (defaultCEnv "init_importlib_external" [((defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2.fields o_tstate "interp")] (defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (defaultCEnv "init_zipimport" [(CVal.ptr o_tstate), (fieldVal (defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2 (defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).1 "verbose")] (defaultCEnv "init_importlib_external" [((defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2.fields o_tstate "interp")] (defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_InitExternal_L4859_fn [(CVal.ptr o_tstate)] h = (CVal.opaque "compound_lit" [])))

theorem c_Python_import_c__PyImport_InitExternal_L4859_thm : c_Python_import_c__PyImport_InitExternal_L4859_spec := by unfold c_Python_import_c__PyImport_InitExternal_L4859_spec c_Python_import_c__PyImport_InitExternal_L4859_fn; c_wp_ext

/-- Mirror of `Python/import.c:4996-5001` (`_imp_lock_held_impl`). -/
def c_Python_import_c__imp_lock_held_impl_L4996_fn : CFunc :=
  { name := "_imp_lock_held_impl"
    pyFile := "Python/import.c"
    lineStart := 4996
    lineEnd := 5001
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.ret (.call "PyBool_FromLong" [(.call "_PyMutex_IsLocked" [(.unop .addr (.field (.field (.field (.var "interp") "imports") "lock") "mutex"))])]))) }

def c_Python_import_c__imp_lock_held_impl_L4996_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Python_import_c__imp_lock_held_impl_L4996_fn [a_module] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "_PyMutex_IsLocked" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "lock") "mutex"))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1] (defaultCEnv "_PyMutex_IsLocked" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "lock") "mutex"))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1

theorem c_Python_import_c__imp_lock_held_impl_L4996_thm : c_Python_import_c__imp_lock_held_impl_L4996_spec := by unfold c_Python_import_c__imp_lock_held_impl_L4996_spec c_Python_import_c__imp_lock_held_impl_L4996_fn; c_wp_ext

/-- Mirror of `Python/import.c:5031-5042` (`_imp_release_lock_impl`). -/
def c_Python_import_c__imp_release_lock_impl_L5031_fn : CFunc :=
  { name := "_imp_release_lock_impl"
    pyFile := "Python/import.c"
    lineStart := 5031
    lineEnd := 5042
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.unop .not (.call "_PyRecursiveMutex_IsLockedByCurrentThread" [(.unop .addr (.field (.field (.var "interp") "imports") "lock"))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "not holding the import lock")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_PyImport_ReleaseLock" [(.var "interp")])) (.ret (.call "__cwp_Py_None" []))))) }

def c_Python_import_c__imp_release_lock_impl_L5031_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalUnOp .not (defaultCEnv "_PyRecursiveMutex_IsLockedByCurrentThread" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "lock"))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1)).truthy = true → ((callCFuncHeap c_Python_import_c__imp_release_lock_impl_L5031_fn [a_module] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c__imp_release_lock_impl_L5031_fn [a_module] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyRecursiveMutex_IsLockedByCurrentThread" [(evalUnOp .addr (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (fieldVal (defaultCEnv "_PyInterpreterState_GET" [] h).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "lock"))] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1)).truthy = false → (callCFuncRet c_Python_import_c__imp_release_lock_impl_L5031_fn [a_module] h = (CVal.opaque "Py_None" [])))

theorem c_Python_import_c__imp_release_lock_impl_L5031_thm : c_Python_import_c__imp_release_lock_impl_L5031_spec := by unfold c_Python_import_c__imp_release_lock_impl_L5031_spec c_Python_import_c__imp_release_lock_impl_L5031_fn; c_wp_ext

/-- Mirror of `Python/import.c:5393-5414` (`_imp__override_multi_interp_extensions_check_impl`). -/
def c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_fn : CFunc :=
  { name := "_imp__override_multi_interp_extensions_check_impl"
    pyFile := "Python/import.c"
    lineStart := 5393
    lineEnd := 5414
    params := ["module", "override"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.call "_Py_IsMainInterpreter" [(.var "interp")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "_imp._override_multi_interp_extensions_check() cannot be used in the main interp")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "oldvalue" (.field (.field (.var "interp") "imports") "override_multi_interp_extensions_check")) (.seq (.assignField (.field (.var "interp") "imports") "override_multi_interp_extensions_check" (.var "override")) (.ret (.call "PyLong_FromLong" [(.var "oldvalue")])))))) }

def c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_override : CVal),
    (((defaultCEnv "_Py_IsMainInterpreter" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1).truthy = true → ((callCFuncHeap c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_fn [a_module, a_override] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_fn [a_module, a_override] h = (CVal.int 0))) ∧
    (((defaultCEnv "_Py_IsMainInterpreter" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1).truthy = false → (callCFuncRet c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_fn [a_module, a_override] h = (defaultCEnv "PyLong_FromLong" [(fieldVal (defaultCEnv "_Py_IsMainInterpreter" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (fieldVal (defaultCEnv "_Py_IsMainInterpreter" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "override_multi_interp_extensions_check")] (setFieldVal (defaultCEnv "_Py_IsMainInterpreter" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (fieldVal (defaultCEnv "_Py_IsMainInterpreter" [(defaultCEnv "_PyInterpreterState_GET" [] h).1] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2 (defaultCEnv "_PyInterpreterState_GET" [] h).1 "imports") "override_multi_interp_extensions_check" a_override)).1))

theorem c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_thm : c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_spec := by unfold c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_spec c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/_ctypes.c:3081-3099` (`PyCData_item_type`). -/
def c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_fn : CFunc :=
  { name := "PyCData_item_type"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3081
    lineEnd := 3099
    params := ["st", "type"]
    body := (.ifElse (.call "PyObject_TypeCheck" [(.var "type"), (.field (.var "st") "PyCArrayType_Type")]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "type"), (.unop .addr (.var "stg_info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "elem_type" (.field (.var "stg_info") "proto")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.call "PyCData_item_type" [(.var "st"), (.var "elem_type")])))))) (.ret (.var "type"))) }

def c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_type : CVal),
    (((defaultCEnv "PyObject_TypeCheck" [a_type, (h.fields o_st "PyCArrayType_Type")] h).1).truthy = true → ((evalBinOp .lt (defaultCEnv "PyStgInfo_FromType" [(CVal.ptr o_st), a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_type, (h.fields o_st "PyCArrayType_Type")] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_fn [(CVal.ptr o_st), a_type] h = (CVal.int 0))) ∧
    (((defaultCEnv "PyObject_TypeCheck" [a_type, (h.fields o_st "PyCArrayType_Type")] h).1).truthy = true → ((evalBinOp .lt (defaultCEnv "PyStgInfo_FromType" [(CVal.ptr o_st), a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_type, (h.fields o_st "PyCArrayType_Type")] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_fn [(CVal.ptr o_st), a_type] h = (defaultCEnv "PyCData_item_type" [(CVal.ptr o_st), (fieldVal (defaultCEnv "PyStgInfo_FromType" [(CVal.ptr o_st), a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_type, (h.fields o_st "PyCArrayType_Type")] h).2).2 CVal.null "proto")] (defaultCEnv "PyStgInfo_FromType" [(CVal.ptr o_st), a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [a_type, (h.fields o_st "PyCArrayType_Type")] h).2).2).1)) ∧
    (((defaultCEnv "PyObject_TypeCheck" [a_type, (h.fields o_st "PyCArrayType_Type")] h).1).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_fn [(CVal.ptr o_st), a_type] h = a_type))

theorem c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_thm : c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_spec := by unfold c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_spec c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/_ctypes.c:3268-3301` (`PyCData_MallocBuffer`). -/
def c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn : CFunc :=
  { name := "PyCData_MallocBuffer"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 3268
    lineEnd := 3301
    params := ["obj", "info"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .le (.field (.var "info") "size") (.opaque "sizeof_" [])) (.seq (.assignField (.var "obj") "b_ptr" (.unop .addr (.field (.var "obj") "b_value"))) (.assignField (.var "obj") "b_needsfree" (.int 1))) (.seq (.assignField (.var "obj") "b_ptr" (.call "PyMem_Malloc" [(.field (.var "info") "size")])) (.seq (.ifElse (.binop .eq (.field (.var "obj") "b_ptr") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "obj") "b_needsfree" (.int 1)) (.exprStmt (.call "memset" [(.field (.var "obj") "b_ptr"), (.int 0), (.field (.var "info") "size")])))))) (.seq (.assignField (.var "obj") "b_size" (.field (.var "info") "size")) (.ret (.int 0)))))) }

def c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat) (o_info : Nat),
    (((evalBinOp .le (h.fields o_info "size") (CVal.opaque "sizeof_" []))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h).fields o_obj "b_ptr" = (evalUnOp .addr (h.fields o_obj "b_value")) ∧ (callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h).fields o_obj "b_needsfree" = (CVal.int 1) ∧ (callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h).fields o_obj "b_size" = (((h.setField o_obj "b_ptr" (evalUnOp .addr (h.fields o_obj "b_value"))).setField o_obj "b_needsfree" (CVal.int 1)).fields o_info "size") ∧ (∀ f' : String, f' ≠ "b_needsfree" → f' ≠ "b_ptr" → f' ≠ "b_size" → (callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h).fields o_obj f' = h.fields o_obj f') ∧ callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_info "size") (CVal.opaque "sizeof_" []))).truthy = false → ((evalBinOp .eq (((defaultCEnv "PyMem_Malloc" [(h.fields o_info "size")] h).2.setField o_obj "b_ptr" (defaultCEnv "PyMem_Malloc" [(h.fields o_info "size")] h).1).fields o_obj "b_ptr") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h).fields o_obj "b_ptr" = (defaultCEnv "PyMem_Malloc" [(h.fields o_info "size")] h).1 ∧ (∀ f' : String, f' ≠ "b_ptr" → (callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h).fields o_obj f' = h.fields o_obj f') ∧ (callCFuncHeap c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .le (h.fields o_info "size") (CVal.opaque "sizeof_" []))).truthy = false → ((evalBinOp .eq (((defaultCEnv "PyMem_Malloc" [(h.fields o_info "size")] h).2.setField o_obj "b_ptr" (defaultCEnv "PyMem_Malloc" [(h.fields o_info "size")] h).1).fields o_obj "b_ptr") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn [(CVal.ptr o_obj), (CVal.ptr o_info)] h = (CVal.int 0)))

theorem c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_thm : c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_spec := by unfold c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_spec c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/_ctypes.c:5794-5807` (`Pointer_new`). -/
def c_Modules__ctypes__ctypes_c_Pointer_new_L5794_fn : CFunc :=
  { name := "Pointer_new"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 5794
    lineEnd := 5807
    params := ["type", "args", "kw"]
    body := (.seq (.callAssign "st" "get_module_state_by_def" [(.call "_Py_TYPE_impl" [(.var "type")])]) (.seq (.ifElse (.binop .lt (.call "PyStgInfo_FromType" [(.var "st"), (.var "type"), (.unop .addr (.var "info"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.unop .not (.var "info")) (.unop .not (.field (.var "info") "proto"))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Cannot create instance: has no _type_")])) (.ret (.int 0))) .nop) (.ret (.call "generic_pycdata_new" [(.var "st"), (.var "type"), (.var "args"), (.var "kw")]))))) }

def c_Modules__ctypes__ctypes_c_Pointer_new_L5794_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kw : CVal),
    (((evalBinOp .lt (defaultCEnv "PyStgInfo_FromType" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).1, a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_new_L5794_fn [a_type, a_args, a_kw] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyStgInfo_FromType" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).1, a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not CVal.null) (evalUnOp .not (fieldVal (defaultCEnv "PyStgInfo_FromType" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).1, a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).2).2 CVal.null "proto")))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_Pointer_new_L5794_fn [a_type, a_args, a_kw] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_new_L5794_fn [a_type, a_args, a_kw] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PyStgInfo_FromType" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).1, a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalUnOp .not CVal.null) (evalUnOp .not (fieldVal (defaultCEnv "PyStgInfo_FromType" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).1, a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).2).2 CVal.null "proto")))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_Pointer_new_L5794_fn [a_type, a_args, a_kw] h = (defaultCEnv "generic_pycdata_new" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).1, a_type, a_args, a_kw] (defaultCEnv "PyStgInfo_FromType" [(defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).1, a_type, (evalUnOp .addr CVal.null)] (defaultCEnv "get_module_state_by_def" [(defaultCEnv "_Py_TYPE_impl" [a_type] h).1] (defaultCEnv "_Py_TYPE_impl" [a_type] h).2).2).2).1))

theorem c_Modules__ctypes__ctypes_c_Pointer_new_L5794_thm : c_Modules__ctypes__ctypes_c_Pointer_new_L5794_spec := by unfold c_Modules__ctypes__ctypes_c_Pointer_new_L5794_spec c_Modules__ctypes__ctypes_c_Pointer_new_L5794_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/_ctypes.c:6243-6257` (`memoryview_at`). -/
def c_Modules__ctypes__ctypes_c_memoryview_at_L6243_fn : CFunc :=
  { name := "memoryview_at"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 6243
    lineEnd := 6257
    params := ["ptr", "size", "readonly"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "ctypes.memoryview_at"), (.str "nni"), (.var "ptr"), (.var "size"), (.var "readonly")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "size") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "memoryview_at: size is negative (or overflowed): %zd"), (.var "size")])) (.ret (.int 0))) .nop) (.ret (.call "PyMemoryView_FromMemory" [(.var "ptr"), (.var "size"), (.ite (.var "readonly") (.int 256) (.int 512))])))) }

def c_Modules__ctypes__ctypes_c_memoryview_at_L6243_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_size : CVal) (a_readonly : CVal),
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.memoryview_at"), (CVal.str "nni"), a_ptr, a_size, a_readonly] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_memoryview_at_L6243_fn [a_ptr, a_size, a_readonly] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.memoryview_at"), (CVal.str "nni"), a_ptr, a_size, a_readonly] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt a_size (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_memoryview_at_L6243_fn [a_ptr, a_size, a_readonly] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_memoryview_at_L6243_fn [a_ptr, a_size, a_readonly] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.memoryview_at"), (CVal.str "nni"), a_ptr, a_size, a_readonly] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt a_size (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_memoryview_at_L6243_fn [a_ptr, a_size, a_readonly] h = (defaultCEnv "PyMemoryView_FromMemory" [a_ptr, a_size, (if (a_readonly).truthy then ((CVal.int 256), (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.memoryview_at"), (CVal.str "nni"), a_ptr, a_size, a_readonly] h).2) else ((CVal.int 512), (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.memoryview_at"), (CVal.str "nni"), a_ptr, a_size, a_readonly] h).2)).1] (if (a_readonly).truthy then ((CVal.int 256), (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.memoryview_at"), (CVal.str "nni"), a_ptr, a_size, a_readonly] h).2) else ((CVal.int 512), (defaultCEnv "PySys_Audit" [(CVal.str "ctypes.memoryview_at"), (CVal.str "nni"), a_ptr, a_size, a_readonly] h).2)).2).1))

theorem c_Modules__ctypes__ctypes_c_memoryview_at_L6243_thm : c_Modules__ctypes__ctypes_c_memoryview_at_L6243_spec := by unfold c_Modules__ctypes__ctypes_c_memoryview_at_L6243_spec c_Modules__ctypes__ctypes_c_memoryview_at_L6243_fn; c_wp_ext

/-- Mirror of `Python/import.c:5563-5581` (`_imp_source_hash_impl`). -/
def c_Python_import_c__imp_source_hash_impl_L5563_fn : CFunc :=
  { name := "_imp_source_hash_impl"
    pyFile := "Python/import.c"
    lineStart := 5563
    lineEnd := 5581
    params := ["module", "key", "source"]
    body := (.seq (.assignField (.var "hash") "x" (.call "_Py_KeyedHash" [(.var "key"), (.field (.var "source") "buf"), (.field (.var "source") "len")])) (.ret (.call "PyBytes_FromStringAndSize" [(.field (.var "hash") "data"), (.opaque "sizeof_" [])]))) }

def c_Python_import_c__imp_source_hash_impl_L5563_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_key : CVal) (o_source : Nat),
    callCFuncRet c_Python_import_c__imp_source_hash_impl_L5563_fn [a_module, a_key, (CVal.ptr o_source)] h = (defaultCEnv "PyBytes_FromStringAndSize" [(fieldVal (setFieldVal (defaultCEnv "_Py_KeyedHash" [a_key, (h.fields o_source "buf"), (h.fields o_source "len")] h).2 CVal.null "x" (defaultCEnv "_Py_KeyedHash" [a_key, (h.fields o_source "buf"), (h.fields o_source "len")] h).1) CVal.null "data"), (CVal.opaque "sizeof_" [])] (setFieldVal (defaultCEnv "_Py_KeyedHash" [a_key, (h.fields o_source "buf"), (h.fields o_source "len")] h).2 CVal.null "x" (defaultCEnv "_Py_KeyedHash" [a_key, (h.fields o_source "buf"), (h.fields o_source "len")] h).1)).1

theorem c_Python_import_c__imp_source_hash_impl_L5563_thm : c_Python_import_c__imp_source_hash_impl_L5563_spec := by unfold c_Python_import_c__imp_source_hash_impl_L5563_spec c_Python_import_c__imp_source_hash_impl_L5563_fn; c_wp_ext

/-- Mirror of `Python/import.c:5592-5604` (`_imp__set_lazy_attributes_impl`). -/
def c_Python_import_c__imp__set_lazy_attributes_impl_L5592_fn : CFunc :=
  { name := "_imp__set_lazy_attributes_impl"
    pyFile := "Python/import.c"
    lineStart := 5592
    lineEnd := 5604
    params := ["module", "modobj", "name"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .lt (.call "_PyImport_DiscardLazyModule" [(.var "interp"), (.var "name")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PyImport_ClearLazySubmodule" [(.call "_PyThreadState_GET" []), (.var "name"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))))) }

def c_Python_import_c__imp__set_lazy_attributes_impl_L5592_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_modobj : CVal) (a_name : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyImport_DiscardLazyModule" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__imp__set_lazy_attributes_impl_L5592_fn [a_module, a_modobj, a_name] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyImport_DiscardLazyModule" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyImport_ClearLazySubmodule" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyImport_DiscardLazyModule" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1, a_name, (CVal.int 0)] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyImport_DiscardLazyModule" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__imp__set_lazy_attributes_impl_L5592_fn [a_module, a_modobj, a_name] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyImport_DiscardLazyModule" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name] (defaultCEnv "_PyInterpreterState_GET" [] h).2).1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "_PyImport_ClearLazySubmodule" [(defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyImport_DiscardLazyModule" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).1, a_name, (CVal.int 0)] (defaultCEnv "_PyThreadState_GET" [] (defaultCEnv "_PyImport_DiscardLazyModule" [(defaultCEnv "_PyInterpreterState_GET" [] h).1, a_name] (defaultCEnv "_PyInterpreterState_GET" [] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__imp__set_lazy_attributes_impl_L5592_fn [a_module, a_modobj, a_name] h = (CVal.opaque "Py_None" [])))

theorem c_Python_import_c__imp__set_lazy_attributes_impl_L5592_thm : c_Python_import_c__imp__set_lazy_attributes_impl_L5592_spec := by unfold c_Python_import_c__imp__set_lazy_attributes_impl_L5592_spec c_Python_import_c__imp__set_lazy_attributes_impl_L5592_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/_ctypes.c:247-256` (`_PyDict_GetItemProxy`). -/
def c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_fn : CFunc :=
  { name := "_PyDict_GetItemProxy"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 247
    lineEnd := 256
    params := ["dict", "key", "presult"]
    body := (.seq (.callAssign "rc" "PyDict_GetItemRef" [(.var "dict"), (.var "key"), (.var "presult")]) (.seq (.assignLocal "item" (.unop .deref (.var "presult"))) (.seq (.ifElse (.binop .and (.var "item") (.binop .or (.call "_Py_IS_TYPE_impl" [(.var "item"), (.unop .addr (.var "_PyWeakref_ProxyType"))]) (.call "_Py_IS_TYPE_impl" [(.var "item"), (.unop .addr (.var "_PyWeakref_CallableProxyType"))]))) (.seq (.callAssign "rc" "PyWeakref_GetRef" [(.var "item"), (.var "presult")]) (.exprStmt (.call "Py_DECREF" [(.var "item")]))) .nop) (.ret (.var "rc"))))) }

def c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_key : CVal) (a_presult : CVal),
    (((evalBinOp .and (evalUnOp .deref a_presult) (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_presult), (evalUnOp .addr CVal.null)] (defaultCEnv "PyDict_GetItemRef" [a_dict, a_key, a_presult] h).2).1 (defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_presult), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_presult), (evalUnOp .addr CVal.null)] (defaultCEnv "PyDict_GetItemRef" [a_dict, a_key, a_presult] h).2).2).1))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_fn [a_dict, a_key, a_presult] h = (defaultCEnv "PyWeakref_GetRef" [(evalUnOp .deref a_presult), a_presult] (defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_presult), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_presult), (evalUnOp .addr CVal.null)] (defaultCEnv "PyDict_GetItemRef" [a_dict, a_key, a_presult] h).2).2).2).1)) ∧
    (((evalBinOp .and (evalUnOp .deref a_presult) (evalBinOp .or (defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_presult), (evalUnOp .addr CVal.null)] (defaultCEnv "PyDict_GetItemRef" [a_dict, a_key, a_presult] h).2).1 (defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_presult), (evalUnOp .addr CVal.null)] (defaultCEnv "_Py_IS_TYPE_impl" [(evalUnOp .deref a_presult), (evalUnOp .addr CVal.null)] (defaultCEnv "PyDict_GetItemRef" [a_dict, a_key, a_presult] h).2).2).1))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_fn [a_dict, a_key, a_presult] h = (defaultCEnv "PyDict_GetItemRef" [a_dict, a_key, a_presult] h).1))

theorem c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_thm : c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_spec := by unfold c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_spec c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/_ctypes.c:497-508` (`ctype_free_stginfo_members`). -/
def c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_fn : CFunc :=
  { name := "ctype_free_stginfo_members"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 497
    lineEnd := 508
    params := ["info"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.field (.var "info") "ffi_type_pointer") "elements")])) (.seq (.assignField (.field (.var "info") "ffi_type_pointer") "elements" (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "info") "format")])) (.seq (.assignField (.var "info") "format" (.int 0)) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "info") "shape")])) (.seq (.assignField (.var "info") "shape" (.int 0)) (.exprStmt (.call "ctype_clear_stginfo" [(.var "info")]))))))))) }

def c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat),
    (callCFuncHeap c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_fn [(CVal.ptr o_info)] h).fields = ((defaultCEnv "ctype_clear_stginfo" [(CVal.ptr o_info)] (((setFieldVal h (h.fields o_info "ffi_type_pointer") "elements" (CVal.int 0)).setField o_info "format" (CVal.int 0)).setField o_info "shape" (CVal.int 0))).2).fields ∧
    (callCFuncHeap c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_fn [(CVal.ptr o_info)] h).exc = ((defaultCEnv "ctype_clear_stginfo" [(CVal.ptr o_info)] (((setFieldVal h (h.fields o_info "ffi_type_pointer") "elements" (CVal.int 0)).setField o_info "format" (CVal.int 0)).setField o_info "shape" (CVal.int 0))).2).exc

theorem c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_thm : c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_spec := by unfold c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_spec c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/_ctypes.c:825-840` (`CDataType_from_address_impl`). -/
def c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_fn : CFunc :=
  { name := "CDataType_from_address_impl"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 825
    lineEnd := 840
    params := ["type", "cls", "value"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "value")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "integer expected")])) (.ret (.int 0))) .nop) (.seq (.callAssign "buf" "PyLong_AsVoidPtr" [(.var "value")]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.seq (.callAssign "st" "get_module_state_by_class" [(.var "cls")]) (.ret (.call "PyCData_AtAddress" [(.var "st"), (.var "type"), (.var "buf")])))))) }

def c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_cls : CVal) (a_value : CVal),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_value] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_value] h).2).1)).truthy = true → ((callCFuncHeap c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_fn [a_type, a_cls, a_value] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_fn [a_type, a_cls, a_value] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_value] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_value] h).2).1)).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsVoidPtr" [a_value] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_value] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_value] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_fn [a_type, a_cls, a_value] h = (CVal.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_value] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_value] h).2).1)).truthy = false → ((defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsVoidPtr" [a_value] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_value] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_value] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_fn [a_type, a_cls, a_value] h = (defaultCEnv "PyCData_AtAddress" [(defaultCEnv "get_module_state_by_class" [a_cls] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsVoidPtr" [a_value] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_value] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_value] h).2).2).2).2).1, a_type, (defaultCEnv "PyLong_AsVoidPtr" [a_value] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_value] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_value] h).2).2).1] (defaultCEnv "get_module_state_by_class" [a_cls] (defaultCEnv "PyErr_Occurred" [] (defaultCEnv "PyLong_AsVoidPtr" [a_value] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_value] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] (defaultCEnv "_Py_TYPE_impl" [a_value] h).2).2).2).2).2).1))

theorem c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_thm : c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_spec := by unfold c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_spec c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_fn; c_wp_ext

/-- Mirror of `Modules/_ctypes/_ctypes.c:1155-1167` (`_structunion_setattro`). -/
def c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_fn : CFunc :=
  { name := "_structunion_setattro"
    pyFile := "Modules/_ctypes/_ctypes.c"
    lineStart := 1155
    lineEnd := 1167
    params := ["self", "key", "value", "is_struct"]
    body := (.seq (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "key")]), (.binop .shl (.int 1) (.int 28))]) (.call "_PyUnicode_EqualToASCIIString" [(.var "key"), (.str "_fields_")])) (.ifElse (.binop .lt (.call "PyCStructUnionType_update_stginfo" [(.var "self"), (.var "value"), (.var "is_struct")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ret (.call "tp_setattro" [(.var "self"), (.var "key"), (.var "value")]))) }

def c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_key : CVal) (a_value : CVal) (a_is_struct : CVal),
    (((evalBinOp .and (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).1 (defaultCEnv "_PyUnicode_EqualToASCIIString" [a_key, (CVal.str "_fields_")] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).2).1)).truthy = true → ((evalBinOp .lt (defaultCEnv "PyCStructUnionType_update_stginfo" [a_self, a_value, a_is_struct] (defaultCEnv "_PyUnicode_EqualToASCIIString" [a_key, (CVal.str "_fields_")] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).2).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_fn [a_self, a_key, a_value, a_is_struct] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .and (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).1 (defaultCEnv "_PyUnicode_EqualToASCIIString" [a_key, (CVal.str "_fields_")] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).2).1)).truthy = true → ((evalBinOp .lt (defaultCEnv "PyCStructUnionType_update_stginfo" [a_self, a_value, a_is_struct] (defaultCEnv "_PyUnicode_EqualToASCIIString" [a_key, (CVal.str "_fields_")] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).2).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_fn [a_self, a_key, a_value, a_is_struct] h = (defaultCEnv "tp_setattro" [a_self, a_key, a_value] (defaultCEnv "PyCStructUnionType_update_stginfo" [a_self, a_value, a_is_struct] (defaultCEnv "_PyUnicode_EqualToASCIIString" [a_key, (CVal.str "_fields_")] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).2).2).2).1)) ∧
    (((evalBinOp .and (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).1 (defaultCEnv "_PyUnicode_EqualToASCIIString" [a_key, (CVal.str "_fields_")] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).2).1)).truthy = false → (callCFuncRet c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_fn [a_self, a_key, a_value, a_is_struct] h = (defaultCEnv "tp_setattro" [a_self, a_key, a_value] (defaultCEnv "_PyUnicode_EqualToASCIIString" [a_key, (CVal.str "_fields_")] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_key] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] (defaultCEnv "_Py_TYPE_impl" [a_key] h).2).2).2).1))

theorem c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_thm : c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_spec := by unfold c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_spec c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Python-import-c-switch-to-main-interpreter-L1693"
    pyFile := "Python/import.c"
    pyFns := ["switch_to_main_interpreter"]
    statement := "switch_to_main_interpreter satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:1693-1710"
    status := .proven
    prop := ``c_Python_import_c_switch_to_main_interpreter_L1693_spec
    thm := some ``c_Python_import_c_switch_to_main_interpreter_L1693_thm },
  { id := "c-wp-Python-import-c-switch-back-from-main-interpreter-L1713"
    pyFile := "Python/import.c"
    pyFns := ["switch_back_from_main_interpreter"]
    statement := "switch_back_from_main_interpreter satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:1713-1739"
    status := .proven
    prop := ``c_Python_import_c_switch_back_from_main_interpreter_L1713_spec
    thm := some ``c_Python_import_c_switch_back_from_main_interpreter_L1713_thm },
  { id := "c-wp-Python-import-c-ensure-lazy-pending-submodules-L4204"
    pyFile := "Python/import.c"
    pyFns := ["ensure_lazy_pending_submodules"]
    statement := "ensure_lazy_pending_submodules satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:4204-4221"
    status := .proven
    prop := ``c_Python_import_c_ensure_lazy_pending_submodules_L4204_spec
    thm := some ``c_Python_import_c_ensure_lazy_pending_submodules_L4204_thm },
  { id := "c-wp-Python-import-c-PyImport-Init-L4714"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_Init"]
    statement := "_PyImport_Init satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:4714-4723"
    status := .proven
    prop := ``c_Python_import_c__PyImport_Init_L4714_spec
    thm := some ``c_Python_import_c__PyImport_Init_L4714_thm },
  { id := "c-wp-Python-import-c-PyImport-IsInitialized-L4774"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_IsInitialized"]
    statement := "_PyImport_IsInitialized satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:4774-4779"
    status := .proven
    prop := ``c_Python_import_c__PyImport_IsInitialized_L4774_spec
    thm := some ``c_Python_import_c__PyImport_IsInitialized_L4774_thm },
  { id := "c-wp-Python-import-c-PyImport-InitExternal-L4859"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_InitExternal"]
    statement := "_PyImport_InitExternal satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:4859-4876"
    status := .proven
    prop := ``c_Python_import_c__PyImport_InitExternal_L4859_spec
    thm := some ``c_Python_import_c__PyImport_InitExternal_L4859_thm },
  { id := "c-wp-Python-import-c-imp-lock-held-impl-L4996"
    pyFile := "Python/import.c"
    pyFns := ["_imp_lock_held_impl"]
    statement := "_imp_lock_held_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:4996-5001"
    status := .proven
    prop := ``c_Python_import_c__imp_lock_held_impl_L4996_spec
    thm := some ``c_Python_import_c__imp_lock_held_impl_L4996_thm },
  { id := "c-wp-Python-import-c-imp-release-lock-impl-L5031"
    pyFile := "Python/import.c"
    pyFns := ["_imp_release_lock_impl"]
    statement := "_imp_release_lock_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:5031-5042"
    status := .proven
    prop := ``c_Python_import_c__imp_release_lock_impl_L5031_spec
    thm := some ``c_Python_import_c__imp_release_lock_impl_L5031_thm },
  { id := "c-wp-Python-import-c-imp-override-multi-interp-extensions-check-impl-L5393"
    pyFile := "Python/import.c"
    pyFns := ["_imp__override_multi_interp_extensions_check_impl"]
    statement := "_imp__override_multi_interp_extensions_check_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:5393-5414"
    status := .proven
    prop := ``c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_spec
    thm := some ``c_Python_import_c__imp__override_multi_interp_extensions_check_impl_L5393_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCData-item-type-L3081"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCData_item_type"]
    statement := "PyCData_item_type satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3081-3099"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCData_item_type_L3081_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyCData-MallocBuffer-L3268"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["PyCData_MallocBuffer"]
    statement := "PyCData_MallocBuffer satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:3268-3301"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_spec
    thm := some ``c_Modules__ctypes__ctypes_c_PyCData_MallocBuffer_L3268_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-Pointer-new-L5794"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["Pointer_new"]
    statement := "Pointer_new satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:5794-5807"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_Pointer_new_L5794_spec
    thm := some ``c_Modules__ctypes__ctypes_c_Pointer_new_L5794_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-memoryview-at-L6243"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["memoryview_at"]
    statement := "memoryview_at satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:6243-6257"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_memoryview_at_L6243_spec
    thm := some ``c_Modules__ctypes__ctypes_c_memoryview_at_L6243_thm },
  { id := "c-wp-Python-import-c-imp-source-hash-impl-L5563"
    pyFile := "Python/import.c"
    pyFns := ["_imp_source_hash_impl"]
    statement := "_imp_source_hash_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/import.c:5563-5581"
    status := .proven
    prop := ``c_Python_import_c__imp_source_hash_impl_L5563_spec
    thm := some ``c_Python_import_c__imp_source_hash_impl_L5563_thm },
  { id := "c-wp-Python-import-c-imp-set-lazy-attributes-impl-L5592"
    pyFile := "Python/import.c"
    pyFns := ["_imp__set_lazy_attributes_impl"]
    statement := "_imp__set_lazy_attributes_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:5592-5604"
    status := .proven
    prop := ``c_Python_import_c__imp__set_lazy_attributes_impl_L5592_spec
    thm := some ``c_Python_import_c__imp__set_lazy_attributes_impl_L5592_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-PyDict-GetItemProxy-L247"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_PyDict_GetItemProxy"]
    statement := "_PyDict_GetItemProxy satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:247-256"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_spec
    thm := some ``c_Modules__ctypes__ctypes_c__PyDict_GetItemProxy_L247_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-ctype-free-stginfo-members-L497"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["ctype_free_stginfo_members"]
    statement := "ctype_free_stginfo_members satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_ctypes/_ctypes.c:497-508"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_spec
    thm := some ``c_Modules__ctypes__ctypes_c_ctype_free_stginfo_members_L497_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-CDataType-from-address-impl-L825"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["CDataType_from_address_impl"]
    statement := "CDataType_from_address_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:825-840"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_spec
    thm := some ``c_Modules__ctypes__ctypes_c_CDataType_from_address_impl_L825_thm },
  { id := "c-wp-Modules-ctypes-ctypes-c-structunion-setattro-L1155"
    pyFile := "Modules/_ctypes/_ctypes.c"
    pyFns := ["_structunion_setattro"]
    statement := "_structunion_setattro satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/_ctypes.c:1155-1167"
    status := .proven
    prop := ``c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_spec
    thm := some ``c_Modules__ctypes__ctypes_c__structunion_setattro_L1155_thm }
]

end PyLean.CWP.CWave19g
