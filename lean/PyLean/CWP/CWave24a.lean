import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave24a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/import.c:404-423` (`import_add_module_lock_held`). -/
def c_Python_import_c_import_add_module_lock_held_L404_fn : CFunc :=
  { name := "import_add_module_lock_held"
    pyFile := "Python/import.c"
    lineStart := 404
    lineEnd := 423
    params := ["modules", "name"]
    body := (.seq (.ifElse (.binop .lt (.call "PyMapping_GetOptionalItem" [(.var "modules"), (.var "name"), (.unop .addr (.var "m"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "m") (.int 0)) (.call "__cwp_PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))])) (.ret (.var "m")) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "m")])) (.seq (.callAssign "m" "PyModule_NewObject" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.call "PyObject_SetItem" [(.var "modules"), (.var "name"), (.var "m")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "m")])) (.ret (.int 0))) .nop) (.ret (.var "m")))))))) }

def c_Python_import_c_import_add_module_lock_held_L404_spec : Prop :=
  ∀ (h : CHeap) (a_modules : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "PyMapping_GetOptionalItem" [a_modules, a_name, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_import_add_module_lock_held_L404_fn [a_modules, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMapping_GetOptionalItem" [a_modules, a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Python_import_c_import_add_module_lock_held_L404_fn [a_modules, a_name] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyMapping_GetOptionalItem" [a_modules, a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_XDECREF" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyModule_NewObject" [a_name] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_import_add_module_lock_held_L404_fn [a_modules, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMapping_GetOptionalItem" [a_modules, a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_XDECREF" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyModule_NewObject" [a_name] s_3.2; let s_5 := defaultCEnv "PyObject_SetItem" [a_modules, a_name, s_4.1] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_import_add_module_lock_held_L404_fn [a_modules, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMapping_GetOptionalItem" [a_modules, a_name, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [CVal.null, (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_XDECREF" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyModule_NewObject" [a_name] s_3.2; let s_5 := defaultCEnv "PyObject_SetItem" [a_modules, a_name, s_4.1] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_import_add_module_lock_held_L404_fn [a_modules, a_name] h = s_4.1)))

theorem c_Python_import_c_import_add_module_lock_held_L404_thm : c_Python_import_c_import_add_module_lock_held_L404_spec := by unfold c_Python_import_c_import_add_module_lock_held_L404_spec c_Python_import_c_import_add_module_lock_held_L404_fn; c_wp_loop

/-- Mirror of `Python/import.c:455-488` (`PyImport_AddModuleObject`). -/
def c_Python_import_c_PyImport_AddModuleObject_L455_fn : CFunc :=
  { name := "PyImport_AddModuleObject"
    pyFile := "Python/import.c"
    lineStart := 455
    lineEnd := 488
    params := ["name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "mod" "import_add_module" [(.var "tstate"), (.var "name")]) (.seq (.ifElse (.unop .not (.var "mod")) (.ret (.int 0)) .nop) (.seq (.callAssign "ref" "PyWeakref_NewRef" [(.var "mod"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "_PyWeakref_GET_REF" [(.var "ref")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "ref")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "mod")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "mod") (.int 0)) (.unop .not (.call "PyErr_Occurred" []))) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "sys.modules does not hold a strong reference to the module")])) .nop) (.ret (.var "mod")))))))))))) }

def c_Python_import_c_PyImport_AddModuleObject_L455_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "import_add_module" [s_1.1, a_name] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_import_c_PyImport_AddModuleObject_L455_fn [a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "import_add_module" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "PyWeakref_NewRef" [s_2.1, (CVal.int 0)] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_AddModuleObject_L455_fn [a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "import_add_module" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "PyWeakref_NewRef" [s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "_PyWeakref_GET_REF" [s_3.1] s_4.2; let s_6 := defaultCEnv "__cwp_Py_DECREF" [s_3.1] s_5.2; let s_7 := defaultCEnv "__cwp_Py_XDECREF" [s_5.1] s_6.2; let s_8 := defaultCEnv "PyErr_Occurred" [] s_7.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_5.1 (CVal.int 0)) (evalUnOp .not s_8.1))).truthy = true → ((callCFuncHeap c_Python_import_c_PyImport_AddModuleObject_L455_fn [a_name] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c_PyImport_AddModuleObject_L455_fn [a_name] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "import_add_module" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "PyWeakref_NewRef" [s_2.1, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "_PyWeakref_GET_REF" [s_3.1] s_4.2; let s_6 := defaultCEnv "__cwp_Py_DECREF" [s_3.1] s_5.2; let s_7 := defaultCEnv "__cwp_Py_XDECREF" [s_5.1] s_6.2; let s_8 := defaultCEnv "PyErr_Occurred" [] s_7.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_5.1 (CVal.int 0)) (evalUnOp .not s_8.1))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_AddModuleObject_L455_fn [a_name] h = s_5.1)))

theorem c_Python_import_c_PyImport_AddModuleObject_L455_thm : c_Python_import_c_PyImport_AddModuleObject_L455_spec := by unfold c_Python_import_c_PyImport_AddModuleObject_L455_spec c_Python_import_c_PyImport_AddModuleObject_L455_fn; c_wp_loop

/-- Mirror of `Python/import.c:510-526` (`remove_module`). -/
def c_Python_import_c_remove_module_L510_fn : CFunc :=
  { name := "remove_module"
    pyFile := "Python/import.c"
    lineStart := 510
    lineEnd := 526
    params := ["tstate", "name"]
    body := (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.callAssign "modules" "get_modules_dict" [(.var "tstate"), (.int 1)]) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "modules"), (.unop .addr (.var "PyDict_Type"))]) (.exprStmt (.call "PyDict_Pop" [(.var "modules"), (.var "name"), (.int 0)])) (.ifElse (.binop .lt (.call "PyObject_DelItem" [(.var "modules"), (.var "name")]) (.int 0)) (.ifElse (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "PyExc_KeyError")]) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) .nop) .nop)) (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")]))))) }

def c_Python_import_c_remove_module_L510_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h; let s_2 := defaultCEnv "get_modules_dict" [a_tstate, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyDict_Pop" [s_2.1, a_name, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "_PyErr_ChainExceptions1" [s_1.1] s_4.2; ((s_3.1).truthy = true → ((callCFuncHeap c_Python_import_c_remove_module_L510_fn [a_tstate, a_name] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_import_c_remove_module_L510_fn [a_tstate, a_name] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h; let s_2 := defaultCEnv "get_modules_dict" [a_tstate, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyObject_DelItem" [s_2.1, a_name] s_3.2; let s_5 := defaultCEnv "_PyErr_ExceptionMatches" [a_tstate, CVal.null] s_4.2; let s_6 := defaultCEnv "_PyErr_Clear" [a_tstate] s_5.2; let s_7 := defaultCEnv "_PyErr_ChainExceptions1" [s_1.1] s_6.2; ((s_3.1).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (s_5.1).truthy = true → ((callCFuncHeap c_Python_import_c_remove_module_L510_fn [a_tstate, a_name] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_import_c_remove_module_L510_fn [a_tstate, a_name] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h; let s_2 := defaultCEnv "get_modules_dict" [a_tstate, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyObject_DelItem" [s_2.1, a_name] s_3.2; let s_5 := defaultCEnv "_PyErr_ExceptionMatches" [a_tstate, CVal.null] s_4.2; let s_6 := defaultCEnv "_PyErr_ChainExceptions1" [s_1.1] s_5.2; ((s_3.1).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (s_5.1).truthy = false → ((callCFuncHeap c_Python_import_c_remove_module_L510_fn [a_tstate, a_name] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_import_c_remove_module_L510_fn [a_tstate, a_name] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h; let s_2 := defaultCEnv "get_modules_dict" [a_tstate, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyObject_DelItem" [s_2.1, a_name] s_3.2; let s_5 := defaultCEnv "_PyErr_ChainExceptions1" [s_1.1] s_4.2; ((s_3.1).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c_remove_module_L510_fn [a_tstate, a_name] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_import_c_remove_module_L510_fn [a_tstate, a_name] h).exc = (s_5.2).exc)))

theorem c_Python_import_c_remove_module_L510_thm : c_Python_import_c_remove_module_L510_spec := by unfold c_Python_import_c_remove_module_L510_spec c_Python_import_c_remove_module_L510_fn; c_wp_loop

/-- Mirror of `Python/import.c:593-600` (`_modules_by_index_get`). -/
def c_Python_import_c__modules_by_index_get_L593_fn : CFunc :=
  { name := "_modules_by_index_get"
    pyFile := "Python/import.c"
    lineStart := 593
    lineEnd := 600
    params := ["interp", "index"]
    body := (.seq (.ifElse (.binop .ne (.call "_modules_by_index_check" [(.var "interp"), (.var "index")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "__cwp_PyList_GET_ITEM" [(.field (.field (.var "interp") "imports") "modules_by_index"), (.var "index")]) (.ret (.ite (.binop .eq (.var "res") (.unop .addr (.opaque "Py_None" []))) (.int 0) (.var "res"))))) }

def c_Python_import_c__modules_by_index_get_L593_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_index : CVal),
    (let s_1 := defaultCEnv "_modules_by_index_check" [(CVal.ptr o_interp), a_index] h; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__modules_by_index_get_L593_fn [(CVal.ptr o_interp), a_index] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_modules_by_index_check" [(CVal.ptr o_interp), a_index] h; let s_2 := defaultCEnv "__cwp_PyList_GET_ITEM" [(fieldVal s_1.2 (s_1.2.fields o_interp "imports") "modules_by_index"), a_index] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__modules_by_index_get_L593_fn [(CVal.ptr o_interp), a_index] h = (if ((evalBinOp .eq s_2.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy then ((CVal.int 0), s_2.2) else (s_2.1, s_2.2)).1)))

theorem c_Python_import_c__modules_by_index_get_L593_thm : c_Python_import_c__modules_by_index_get_L593_spec := by unfold c_Python_import_c__modules_by_index_get_L593_spec c_Python_import_c__modules_by_index_get_L593_fn; c_wp_loop

/-- Mirror of `Python/import.c:670-697` (`PyState_AddModule`). -/
def c_Python_import_c_PyState_AddModule_L670_fn : CFunc :=
  { name := "PyState_AddModule"
    pyFile := "Python/import.c"
    lineStart := 670
    lineEnd := 697
    params := ["module", "def"]
    body := (.seq (.ifElse (.unop .not (.var "def")) (.seq (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "module definition is NULL")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.field (.var "def") "m_slots") (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "PyState_AddModule called on module with slots")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.callAssign "index" "_get_module_index_from_def" [(.var "def")]) (.seq (.ifElse (.binop .and (.binop .and (.field (.field (.var "interp") "imports") "modules_by_index") (.binop .lt (.var "index") (.call "__cwp_PyList_GET_SIZE" [(.field (.field (.var "interp") "imports") "modules_by_index")]))) (.binop .eq (.var "module") (.call "__cwp_PyList_GET_ITEM" [(.field (.field (.var "interp") "imports") "modules_by_index"), (.var "index")]))) (.seq (.exprStmt (.call "_Py_FatalErrorFormat" [(.str "__func__"), (.str "module %p already added"), (.var "module")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "def") "m_slots") (.int 0))])) (.ret (.call "_modules_by_index_set" [(.var "interp"), (.var "index"), (.var "module")]))))))))) }

def c_Python_import_c_PyState_AddModule_L670_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_def : Nat),
    (((evalUnOp .not (CVal.ptr o_def))).truthy = true → (callCFuncRet c_Python_import_c_PyState_AddModule_L670_fn [a_module, (CVal.ptr o_def)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalUnOp .not (CVal.ptr o_def))).truthy = false → ((s_1.2.fields o_def "m_slots")).truthy = true → (callCFuncRet c_Python_import_c_PyState_AddModule_L670_fn [a_module, (CVal.ptr o_def)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_get_module_index_from_def" [(CVal.ptr o_def)] s_1.2; let s_3 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "imports") "modules_by_index")] s_2.2; let s_4 := defaultCEnv "__cwp_PyList_GET_ITEM" [(fieldVal s_3.2 (fieldVal s_3.2 (fieldVal s_1.2 s_1.1 "interp") "imports") "modules_by_index"), s_2.1] s_3.2; (((evalUnOp .not (CVal.ptr o_def))).truthy = false → ((s_1.2.fields o_def "m_slots")).truthy = false → ((evalBinOp .and (evalBinOp .and (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "imports") "modules_by_index") (evalBinOp .lt s_2.1 s_3.1)) (evalBinOp .eq a_module s_4.1))).truthy = true → (callCFuncRet c_Python_import_c_PyState_AddModule_L670_fn [a_module, (CVal.ptr o_def)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_get_module_index_from_def" [(CVal.ptr o_def)] s_1.2; let s_3 := defaultCEnv "__cwp_PyList_GET_SIZE" [(fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "imports") "modules_by_index")] s_2.2; let s_4 := defaultCEnv "__cwp_PyList_GET_ITEM" [(fieldVal s_3.2 (fieldVal s_3.2 (fieldVal s_1.2 s_1.1 "interp") "imports") "modules_by_index"), s_2.1] s_3.2; let s_5 := defaultCEnv "_modules_by_index_set" [(fieldVal s_1.2 s_1.1 "interp"), s_2.1, a_module] s_4.2; (((evalUnOp .not (CVal.ptr o_def))).truthy = false → ((s_1.2.fields o_def "m_slots")).truthy = false → ((evalBinOp .and (evalBinOp .and (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "imports") "modules_by_index") (evalBinOp .lt s_2.1 s_3.1)) (evalBinOp .eq a_module s_4.1))).truthy = false → (callCFuncRet c_Python_import_c_PyState_AddModule_L670_fn [a_module, (CVal.ptr o_def)] h = s_5.1)))

theorem c_Python_import_c_PyState_AddModule_L670_thm : c_Python_import_c_PyState_AddModule_L670_spec := by unfold c_Python_import_c_PyState_AddModule_L670_spec c_Python_import_c_PyState_AddModule_L670_fn; c_wp_loop

/-- Mirror of `Python/import.c:1156-1189` (`fixup_cached_def`). -/
def c_Python_import_c_fixup_cached_def_L1156_fn : CFunc :=
  { name := "fixup_cached_def"
    pyFile := "Python/import.c"
    lineStart := 1156
    lineEnd := 1189
    params := ["value"]
    body := (.seq (.assignLocal "def" (.field (.var "value") "def")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "def") (.int 0))])) (.seq (.exprStmt (.call "_Py_SetImmortalUntracked" [(.var "def")])) (.seq (.assignField (.field (.var "def") "m_base") "m_init" (.field (.var "value") "m_init")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "value") "m_index") (.int 0))])) (.seq (.exprStmt (.call "_set_module_index" [(.var "def"), (.field (.var "value") "m_index")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.field (.field (.var "def") "m_base") "m_copy") (.int 0)) (.binop .eq (.field (.field (.var "def") "m_base") "m_init") (.int 0))) (.binop .ne (.field (.var "value") "m_dict") (.int 0)))])) (.ifElse (.binop .ne (.field (.var "value") "m_dict") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "value") "m_dict") "copied") (.int 0))])) (.assignField (.field (.var "def") "m_base") "m_copy" (.call "__cwp_Py_NewRef" [(.field (.field (.var "value") "m_dict") "copied")]))) .nop)))))))) }

def c_Python_import_c_fixup_cached_def_L1156_spec : Prop :=
  ∀ (h : CHeap) (o_value : Nat),
    (let s_1 := defaultCEnv "_Py_SetImmortalUntracked" [(h.fields o_value "def")] h; let s_2 := defaultCEnv "_set_module_index" [(h.fields o_value "def"), ((setFieldVal s_1.2 (fieldVal s_1.2 (h.fields o_value "def") "m_base") "m_init" (s_1.2.fields o_value "m_init")).fields o_value "m_index")] (setFieldVal s_1.2 (fieldVal s_1.2 (h.fields o_value "def") "m_base") "m_init" (s_1.2.fields o_value "m_init")); let s_3 := defaultCEnv "__cwp_Py_NewRef" [(fieldVal s_2.2 (s_2.2.fields o_value "m_dict") "copied")] s_2.2; (((evalBinOp .ne (s_2.2.fields o_value "m_dict") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c_fixup_cached_def_L1156_fn [(CVal.ptr o_value)] h).fields = ((setFieldVal s_3.2 (fieldVal s_2.2 (h.fields o_value "def") "m_base") "m_copy" s_3.1)).fields ∧ (callCFuncHeap c_Python_import_c_fixup_cached_def_L1156_fn [(CVal.ptr o_value)] h).exc = ((setFieldVal s_3.2 (fieldVal s_2.2 (h.fields o_value "def") "m_base") "m_copy" s_3.1)).exc))) ∧
    (let s_1 := defaultCEnv "_Py_SetImmortalUntracked" [(h.fields o_value "def")] h; let s_2 := defaultCEnv "_set_module_index" [(h.fields o_value "def"), ((setFieldVal s_1.2 (fieldVal s_1.2 (h.fields o_value "def") "m_base") "m_init" (s_1.2.fields o_value "m_init")).fields o_value "m_index")] (setFieldVal s_1.2 (fieldVal s_1.2 (h.fields o_value "def") "m_base") "m_init" (s_1.2.fields o_value "m_init")); (((evalBinOp .ne (s_2.2.fields o_value "m_dict") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c_fixup_cached_def_L1156_fn [(CVal.ptr o_value)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_import_c_fixup_cached_def_L1156_fn [(CVal.ptr o_value)] h).exc = (s_2.2).exc)))

theorem c_Python_import_c_fixup_cached_def_L1156_thm : c_Python_import_c_fixup_cached_def_L1156_spec := by unfold c_Python_import_c_fixup_cached_def_L1156_spec c_Python_import_c_fixup_cached_def_L1156_fn; c_wp_loop

/-- Mirror of `Python/import.c:1204-1214` (`del_cached_def`). -/
def c_Python_import_c_del_cached_def_L1204_fn : CFunc :=
  { name := "del_cached_def"
    pyFile := "Python/import.c"
    lineStart := 1204
    lineEnd := 1214
    params := ["value"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "value") "def") (.int 0)) (.call "_Py_IsImmortal" [(.field (.var "value") "def")]))])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.field (.field (.field (.var "value") "def") "m_base") "m_copy")])) (.assignField (.field (.field (.var "value") "def") "m_base") "m_copy" (.int 0)))) }

def c_Python_import_c_del_cached_def_L1204_spec : Prop :=
  ∀ (h : CHeap) (o_value : Nat),
    (let s_1 := defaultCEnv "_Py_IsImmortal" [(h.fields o_value "def")] h; let s_2 := defaultCEnv "__cwp_Py_XDECREF" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_value "def") "m_base") "m_copy")] s_1.2; ((callCFuncHeap c_Python_import_c_del_cached_def_L1204_fn [(CVal.ptr o_value)] h).fields = ((setFieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_value "def") "m_base") "m_copy" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_import_c_del_cached_def_L1204_fn [(CVal.ptr o_value)] h).exc = ((setFieldVal s_2.2 (fieldVal s_2.2 (s_2.2.fields o_value "def") "m_base") "m_copy" (CVal.int 0))).exc))

theorem c_Python_import_c_del_cached_def_L1204_thm : c_Python_import_c_del_cached_def_L1204_spec := by unfold c_Python_import_c_del_cached_def_L1204_spec c_Python_import_c_del_cached_def_L1204_fn; c_wp_loop

/-- Mirror of `Python/import.c:1307-1334` (`hashtable_key_from_2_strings`). -/
def c_Python_import_c_hashtable_key_from_2_strings_L1307_fn : CFunc :=
  { name := "hashtable_key_from_2_strings"
    pyFile := "Python/import.c"
    lineStart := 1307
    lineEnd := 1334
    params := ["str1", "str2", "sep"]
    body := (.seq (.callAssign "str1_data" "_PyUnicode_AsUTF8NoNUL" [(.var "str1")]) (.seq (.callAssign "str2_data" "_PyUnicode_AsUTF8NoNUL" [(.var "str2")]) (.seq (.ifElse (.binop .or (.binop .eq (.var "str1_data") (.int 0)) (.binop .eq (.var "str2_data") (.int 0))) (.ret (.int 0)) .nop) (.seq (.callAssign "str1_len" "strlen" [(.var "str1_data")]) (.seq (.callAssign "str2_len" "strlen" [(.var "str2_data")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.binop .sub (.binop .sub (.int 18446744073709551615) (.var "str1_len")) (.var "str2_len")) (.int 2))])) (.seq (.assignLocal "size" (.binop .add (.binop .add (.binop .add (.var "str1_len") (.int 1)) (.var "str2_len")) (.int 1))) (.seq (.callAssign "key" "PyMem_RawMalloc" [(.var "size")]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "key"), (.var "str1_data"), (.var "str1_len")])) (.seq (.assignIndex (.var "key") (.var "str1_len") (.var "sep")) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.binop .add (.var "key") (.var "str1_len")) (.int 1)), (.var "str2_data"), (.var "str2_len")])) (.seq (.assignIndex (.var "key") (.binop .sub (.var "size") (.int 1)) (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "strlen" [(.var "key")]) (.binop .sub (.var "size") (.int 1)))])) (.ret (.var "key")))))))))))))))) }

def c_Python_import_c_hashtable_key_from_2_strings_L1307_spec : Prop :=
  ∀ (h : CHeap) (a_str1 : CVal) (a_str2 : CVal) (a_sep : CVal),
    (let s_1 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_str1] h; let s_2 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_str2] s_1.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) (evalBinOp .eq s_2.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_import_c_hashtable_key_from_2_strings_L1307_fn [a_str1, a_str2, a_sep] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_str1] h; let s_2 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_str2] s_1.2; let s_3 := defaultCEnv "strlen" [s_1.1] s_2.2; let s_4 := defaultCEnv "strlen" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .add (evalBinOp .add (evalBinOp .add s_3.1 (CVal.int 1)) s_4.1) (CVal.int 1))] s_4.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) (evalBinOp .eq s_2.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c_hashtable_key_from_2_strings_L1307_fn [a_str1, a_str2, a_sep] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c_hashtable_key_from_2_strings_L1307_fn [a_str1, a_str2, a_sep] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_str1] h; let s_2 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_str2] s_1.2; let s_3 := defaultCEnv "strlen" [s_1.1] s_2.2; let s_4 := defaultCEnv "strlen" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .add (evalBinOp .add (evalBinOp .add s_3.1 (CVal.int 1)) s_4.1) (CVal.int 1))] s_4.2; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 0)) (evalBinOp .eq s_2.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_hashtable_key_from_2_strings_L1307_fn [a_str1, a_str2, a_sep] h = s_5.1)))

theorem c_Python_import_c_hashtable_key_from_2_strings_L1307_thm : c_Python_import_c_hashtable_key_from_2_strings_L1307_spec := by unfold c_Python_import_c_hashtable_key_from_2_strings_L1307_spec c_Python_import_c_hashtable_key_from_2_strings_L1307_fn; c_wp_loop

/-- Mirror of `Python/import.c:1392-1407` (`_extensions_cache_init`). -/
def c_Python_import_c__extensions_cache_init_L1392_fn : CFunc :=
  { name := "_extensions_cache_init"
    pyFile := "Python/import.c"
    lineStart := 1392
    lineEnd := 1407
    params := []
    body := (.seq (.assignLocal "alloc" (.opaque "init_list" [(.var "PyMem_RawMalloc"), (.var "PyMem_RawFree")])) (.seq (.assignField (.field (.field (.var "_PyRuntime") "imports") "extensions") "hashtable" (.call "_Py_hashtable_new_full" [(.var "hashtable_hash_str"), (.var "hashtable_compare_str"), (.var "hashtable_destroy_str"), (.var "del_extensions_cache_value"), (.unop .addr (.var "alloc"))])) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "imports") "extensions") "hashtable") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Python_import_c__extensions_cache_init_L1392_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, CVal.null, CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [CVal.null, CVal.null]))] h; (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable" s_1.1) CVal.null "imports") "extensions") "hashtable") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c__extensions_cache_init_L1392_fn [] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c__extensions_cache_init_L1392_fn [] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_hashtable_new_full" [CVal.null, CVal.null, CVal.null, CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [CVal.null, CVal.null]))] h; (((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable" s_1.1) CVal.null "imports") "extensions") "hashtable") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__extensions_cache_init_L1392_fn [] h = (CVal.int 0))))

theorem c_Python_import_c__extensions_cache_init_L1392_thm : c_Python_import_c__extensions_cache_init_L1392_spec := by unfold c_Python_import_c__extensions_cache_init_L1392_spec c_Python_import_c__extensions_cache_init_L1392_fn; c_wp_loop

/-- Mirror of `Python/import.c:1410-1429` (`_extensions_cache_find_unlocked`). -/
def c_Python_import_c__extensions_cache_find_unlocked_L1410_fn : CFunc :=
  { name := "_extensions_cache_find_unlocked"
    pyFile := "Python/import.c"
    lineStart := 1410
    lineEnd := 1429
    params := ["path", "name", "p_key"]
    body := (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "imports") "extensions") "hashtable") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "key" "hashtable_key_from_2_strings" [(.var "path"), (.var "name"), (.int 58)]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "entry" "_Py_hashtable_get_entry" [(.field (.field (.field (.var "_PyRuntime") "imports") "extensions") "hashtable"), (.var "key")]) (.seq (.ifElse (.binop .ne (.var "p_key") (.int 0)) (.exprStmt (.var "key")) (.exprStmt (.call "hashtable_destroy_str" [(.var "key")]))) (.ret (.var "entry"))))))) }

def c_Python_import_c__extensions_cache_find_unlocked_L1410_spec : Prop :=
  ∀ (h : CHeap) (a_path : CVal) (a_name : CVal) (a_p_key : CVal),
    (((evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__extensions_cache_find_unlocked_L1410_fn [a_path, a_name, a_p_key] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "hashtable_key_from_2_strings" [a_path, a_name, (CVal.int 58)] h; (((evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__extensions_cache_find_unlocked_L1410_fn [a_path, a_name, a_p_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hashtable_key_from_2_strings" [a_path, a_name, (CVal.int 58)] h; let s_2 := defaultCEnv "_Py_hashtable_get_entry" [(fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "imports") "extensions") "hashtable"), s_1.1] s_1.2; (((evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_p_key (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__extensions_cache_find_unlocked_L1410_fn [a_path, a_name, a_p_key] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "hashtable_key_from_2_strings" [a_path, a_name, (CVal.int 58)] h; let s_2 := defaultCEnv "_Py_hashtable_get_entry" [(fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "imports") "extensions") "hashtable"), s_1.1] s_1.2; (((evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "extensions") "hashtable") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_p_key (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__extensions_cache_find_unlocked_L1410_fn [a_path, a_name, a_p_key] h = s_2.1)))

theorem c_Python_import_c__extensions_cache_find_unlocked_L1410_thm : c_Python_import_c__extensions_cache_find_unlocked_L1410_spec := by unfold c_Python_import_c__extensions_cache_find_unlocked_L1410_spec c_Python_import_c__extensions_cache_find_unlocked_L1410_fn; c_wp_loop

/-- Mirror of `Python/import.c:1670-1689` (`_PyImport_EnableGILAndWarn`). -/
def c_Python_import_c__PyImport_EnableGILAndWarn_L1670_fn : CFunc :=
  { name := "_PyImport_EnableGILAndWarn"
    pyFile := "Python/import.c"
    lineStart := 1670
    lineEnd := 1689
    params := ["tstate", "module_name"]
    body := (.seq (.ifElse (.call "_PyEval_EnableGILPermanent" [(.var "tstate")]) (.ret (.call "PyErr_WarnFormat" [(.var "PyExc_RuntimeWarning"), (.int 1), (.str "The global interpreter lock (GIL) has been enabled to load module '%U', which ha"), (.var "module_name")])) .nop) (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.field (.var "tstate") "interp")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "config") "enable_gil") (.int (-1))) (.field (.var "config") "verbose")) (.exprStmt (.call "PySys_FormatStderr" [(.str "# loading module '%U', which requires the GIL\\n"), (.var "module_name")])) .nop) (.ret (.int 0))))) }

def c_Python_import_c__PyImport_EnableGILAndWarn_L1670_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_module_name : CVal),
    (let s_1 := defaultCEnv "_PyEval_EnableGILPermanent" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "PyErr_WarnFormat" [CVal.null, (CVal.int 1), (CVal.str "The global interpreter lock (GIL) has been enabled to load module '%U', which ha"), a_module_name] s_1.2; ((s_1.1).truthy = true → (callCFuncRet c_Python_import_c__PyImport_EnableGILAndWarn_L1670_fn [(CVal.ptr o_tstate), a_module_name] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyEval_EnableGILPermanent" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [(s_1.2.fields o_tstate "interp")] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "enable_gil") (CVal.int (-1))) (fieldVal s_2.2 s_2.1 "verbose"))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_EnableGILAndWarn_L1670_fn [(CVal.ptr o_tstate), a_module_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyEval_EnableGILPermanent" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [(s_1.2.fields o_tstate "interp")] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "enable_gil") (CVal.int (-1))) (fieldVal s_2.2 s_2.1 "verbose"))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_EnableGILAndWarn_L1670_fn [(CVal.ptr o_tstate), a_module_name] h = (CVal.int 0))))

theorem c_Python_import_c__PyImport_EnableGILAndWarn_L1670_thm : c_Python_import_c__PyImport_EnableGILAndWarn_L1670_spec := by unfold c_Python_import_c__PyImport_EnableGILAndWarn_L1670_spec c_Python_import_c__PyImport_EnableGILAndWarn_L1670_fn; c_wp_loop

/-- Mirror of `Python/import.c:1913-1932` (`finish_singlephase_extension`). -/
def c_Python_import_c_finish_singlephase_extension_L1913_fn : CFunc :=
  { name := "finish_singlephase_extension"
    pyFile := "Python/import.c"
    lineStart := 1913
    lineEnd := 1932
    params := ["tstate", "mod", "cached", "name", "modules"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.var "mod") (.int 0)) (.call "__cwp_PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "cached") "def") (.call "_PyModule_GetDefOrNull" [(.var "mod")]))])) (.seq (.callAssign "index" "_get_cached_module_index" [(.var "cached")]) (.seq (.ifElse (.binop .lt (.call "_modules_by_index_set" [(.field (.var "tstate") "interp"), (.var "index"), (.var "mod")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.var "modules") (.int 0)) (.ifElse (.binop .lt (.call "PyObject_SetItem" [(.var "modules"), (.var "name"), (.var "mod")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.ret (.int 0))))))) }

def c_Python_import_c_finish_singlephase_extension_L1913_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_mod : Nat) (o_cached : Nat) (a_name : CVal) (a_modules : CVal),
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyModule_GetDefOrNull" [(CVal.ptr o_mod)] s_1.2; let s_3 := defaultCEnv "_get_cached_module_index" [(CVal.ptr o_cached)] s_2.2; let s_4 := defaultCEnv "_modules_by_index_set" [(s_3.2.fields o_tstate "interp"), s_3.1, (CVal.ptr o_mod)] s_3.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_finish_singlephase_extension_L1913_fn [(CVal.ptr o_tstate), (CVal.ptr o_mod), (CVal.ptr o_cached), a_name, a_modules] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyModule_GetDefOrNull" [(CVal.ptr o_mod)] s_1.2; let s_3 := defaultCEnv "_get_cached_module_index" [(CVal.ptr o_cached)] s_2.2; let s_4 := defaultCEnv "_modules_by_index_set" [(s_3.2.fields o_tstate "interp"), s_3.1, (CVal.ptr o_mod)] s_3.2; let s_5 := defaultCEnv "PyObject_SetItem" [a_modules, a_name, (CVal.ptr o_mod)] s_4.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_modules (CVal.int 0))).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_finish_singlephase_extension_L1913_fn [(CVal.ptr o_tstate), (CVal.ptr o_mod), (CVal.ptr o_cached), a_name, a_modules] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyModule_GetDefOrNull" [(CVal.ptr o_mod)] s_1.2; let s_3 := defaultCEnv "_get_cached_module_index" [(CVal.ptr o_cached)] s_2.2; let s_4 := defaultCEnv "_modules_by_index_set" [(s_3.2.fields o_tstate "interp"), s_3.1, (CVal.ptr o_mod)] s_3.2; let s_5 := defaultCEnv "PyObject_SetItem" [a_modules, a_name, (CVal.ptr o_mod)] s_4.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_modules (CVal.int 0))).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_finish_singlephase_extension_L1913_fn [(CVal.ptr o_tstate), (CVal.ptr o_mod), (CVal.ptr o_cached), a_name, a_modules] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_mod), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyModule_GetDefOrNull" [(CVal.ptr o_mod)] s_1.2; let s_3 := defaultCEnv "_get_cached_module_index" [(CVal.ptr o_cached)] s_2.2; let s_4 := defaultCEnv "_modules_by_index_set" [(s_3.2.fields o_tstate "interp"), s_3.1, (CVal.ptr o_mod)] s_3.2; (((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_modules (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_finish_singlephase_extension_L1913_fn [(CVal.ptr o_tstate), (CVal.ptr o_mod), (CVal.ptr o_cached), a_name, a_modules] h = (CVal.int 0))))

theorem c_Python_import_c_finish_singlephase_extension_L1913_thm : c_Python_import_c_finish_singlephase_extension_L1913_spec := by unfold c_Python_import_c_finish_singlephase_extension_L1913_spec c_Python_import_c_finish_singlephase_extension_L1913_fn; c_wp_loop

/-- Mirror of `Python/import.c:2047-2082` (`import_find_extension`). -/
def c_Python_import_c_import_find_extension_L2047_fn : CFunc :=
  { name := "import_find_extension"
    pyFile := "Python/import.c"
    lineStart := 2047
    lineEnd := 2082
    params := ["tstate", "info", "p_cached"]
    body := (.seq (.callAssign "cached" "_extensions_cache_get" [(.field (.var "info") "path"), (.field (.var "info") "name")]) (.seq (.ifElse (.binop .eq (.var "cached") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "cached") "def") (.int 0))])) (.seq (.seq (.callAssign "kind" "_get_extension_kind" [(.field (.var "cached") "def"), (.int 1)]) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "kind") (.int 1))]))) (.seq (.exprStmt (.var "cached")) (.seq (.callAssign "name_buf" "PyUnicode_AsUTF8" [(.field (.var "info") "name")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "name_buf") (.int 0))])) (.seq (.ifElse (.binop .lt (.call "_PyImport_CheckSubinterpIncompatibleExtensionAllowed" [(.var "name_buf")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "reload_singlephase_extension" [(.var "tstate"), (.var "cached"), (.var "info")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "verbose" (.field (.call "_PyInterpreterState_GetConfig" [(.field (.var "tstate") "interp")]) "verbose")) (.seq (.ifElse (.var "verbose") (.exprStmt (.call "PySys_FormatStderr" [(.str "import %U # previously loaded (%R)\\n"), (.field (.var "info") "name"), (.field (.var "info") "path")])) .nop) (.ret (.var "mod")))))))))))))) }

def c_Python_import_c_import_find_extension_L2047_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (o_info : Nat) (a_p_cached : CVal),
    (let s_1 := defaultCEnv "_extensions_cache_get" [(h.fields o_info "path"), (h.fields o_info "name")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_import_find_extension_L2047_fn [(CVal.ptr o_tstate), (CVal.ptr o_info), a_p_cached] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_extensions_cache_get" [(h.fields o_info "path"), (h.fields o_info "name")] h; let s_2 := defaultCEnv "_get_extension_kind" [(fieldVal s_1.2 s_1.1 "def"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8" [(s_2.2.fields o_info "name")] s_2.2; let s_4 := defaultCEnv "_PyImport_CheckSubinterpIncompatibleExtensionAllowed" [s_3.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_import_find_extension_L2047_fn [(CVal.ptr o_tstate), (CVal.ptr o_info), a_p_cached] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_extensions_cache_get" [(h.fields o_info "path"), (h.fields o_info "name")] h; let s_2 := defaultCEnv "_get_extension_kind" [(fieldVal s_1.2 s_1.1 "def"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8" [(s_2.2.fields o_info "name")] s_2.2; let s_4 := defaultCEnv "_PyImport_CheckSubinterpIncompatibleExtensionAllowed" [s_3.1] s_3.2; let s_5 := defaultCEnv "reload_singlephase_extension" [(CVal.ptr o_tstate), s_1.1, (CVal.ptr o_info)] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_import_find_extension_L2047_fn [(CVal.ptr o_tstate), (CVal.ptr o_info), a_p_cached] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_extensions_cache_get" [(h.fields o_info "path"), (h.fields o_info "name")] h; let s_2 := defaultCEnv "_get_extension_kind" [(fieldVal s_1.2 s_1.1 "def"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8" [(s_2.2.fields o_info "name")] s_2.2; let s_4 := defaultCEnv "_PyImport_CheckSubinterpIncompatibleExtensionAllowed" [s_3.1] s_3.2; let s_5 := defaultCEnv "reload_singlephase_extension" [(CVal.ptr o_tstate), s_1.1, (CVal.ptr o_info)] s_4.2; let s_6 := defaultCEnv "_PyInterpreterState_GetConfig" [(s_5.2.fields o_tstate "interp")] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((fieldVal s_6.2 s_6.1 "verbose")).truthy = true → (callCFuncRet c_Python_import_c_import_find_extension_L2047_fn [(CVal.ptr o_tstate), (CVal.ptr o_info), a_p_cached] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_extensions_cache_get" [(h.fields o_info "path"), (h.fields o_info "name")] h; let s_2 := defaultCEnv "_get_extension_kind" [(fieldVal s_1.2 s_1.1 "def"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8" [(s_2.2.fields o_info "name")] s_2.2; let s_4 := defaultCEnv "_PyImport_CheckSubinterpIncompatibleExtensionAllowed" [s_3.1] s_3.2; let s_5 := defaultCEnv "reload_singlephase_extension" [(CVal.ptr o_tstate), s_1.1, (CVal.ptr o_info)] s_4.2; let s_6 := defaultCEnv "_PyInterpreterState_GetConfig" [(s_5.2.fields o_tstate "interp")] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → ((fieldVal s_6.2 s_6.1 "verbose")).truthy = false → (callCFuncRet c_Python_import_c_import_find_extension_L2047_fn [(CVal.ptr o_tstate), (CVal.ptr o_info), a_p_cached] h = s_5.1)))

theorem c_Python_import_c_import_find_extension_L2047_thm : c_Python_import_c_import_find_extension_L2047_spec := by unfold c_Python_import_c_import_find_extension_L2047_spec c_Python_import_c_import_find_extension_L2047_fn; c_wp_loop

/-- Mirror of `Python/import.c:2478-2491` (`is_builtin`). -/
def c_Python_import_c_is_builtin_L2478_fn (fuel : Nat) : CFunc :=
  { name := "is_builtin"
    pyFile := "Python/import.c"
    lineStart := 2478
    lineEnd := 2491
    params := ["name"]
    body := (.seq (.assignLocal "inittab" (.field (.field (.var "_PyRuntime") "imports") "inittab")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "inittab") (.var "i")) "name") (.int 0)) (.seq (.ifElse (.call "_PyUnicode_EqualToASCIIString" [(.var "name"), (.field (.index (.var "inittab") (.var "i")) "name")]) (.ifElse (.binop .eq (.field (.index (.var "inittab") (.var "i")) "initfunc") (.int 0)) (.ret (.unop .neg (.int 1))) (.ret (.int 1))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_import_c_is_builtin_L2478_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_name : CVal),
    (((evalBinOp .ne (fieldVal h (indexVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_import_c_is_builtin_L2478_fn (fuel + 2)) [a_name] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (fieldVal h (indexVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0)) "name")] h; (((evalBinOp .ne (fieldVal h (indexVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0)) "name") (CVal.int 0))).truthy = true → (s_1.1).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 (indexVal s_1.2 (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0)) "initfunc") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_is_builtin_L2478_fn (fuel + 2)) [a_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (fieldVal h (indexVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0)) "name")] h; (((evalBinOp .ne (fieldVal h (indexVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0)) "name") (CVal.int 0))).truthy = true → (s_1.1).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 (indexVal s_1.2 (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0)) "initfunc") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_import_c_is_builtin_L2478_fn (fuel + 2)) [a_name] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [a_name, (fieldVal h (indexVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0)) "name")] h; (((evalBinOp .ne (fieldVal h (indexVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0)) "name") (CVal.int 0))).truthy = true → (s_1.1).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (indexVal s_1.2 (fieldVal h (fieldVal h CVal.null "imports") "inittab") (evalBinOp .add (CVal.int 0) (CVal.int 1))) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_import_c_is_builtin_L2478_fn (fuel + 2)) [a_name] h = (CVal.int 0))))

theorem c_Python_import_c_is_builtin_L2478_thm : c_Python_import_c_is_builtin_L2478_spec := by unfold c_Python_import_c_is_builtin_L2478_spec c_Python_import_c_is_builtin_L2478_fn; c_wp_loop

/-- Mirror of `Python/import.c:2494-2503` (`lookup_inittab_entry`). -/
def c_Python_import_c_lookup_inittab_entry_L2494_fn (fuel : Nat) : CFunc :=
  { name := "lookup_inittab_entry"
    pyFile := "Python/import.c"
    lineStart := 2494
    lineEnd := 2503
    params := ["info"]
    body := (.seq (.seq (.assignLocal "p" (.field (.field (.var "_PyRuntime") "imports") "inittab")) (.whileLoop fuel (.binop .ne (.field (.var "p") "name") (.int 0)) (.seq (.ifElse (.call "_PyUnicode_EqualToASCIIString" [(.field (.var "info") "name"), (.field (.var "p") "name")]) (.ret (.var "p")) .nop) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.ret (.int 0))) }

def c_Python_import_c_lookup_inittab_entry_L2494_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_info : Nat),
    (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_import_c_lookup_inittab_entry_L2494_fn (fuel + 2)) [(CVal.ptr o_info)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [(h.fields o_info "name"), (fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") "name")] h; (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") "name") (CVal.int 0))).truthy = true → (s_1.1).truthy = true → (callCFuncRet (c_Python_import_c_lookup_inittab_entry_L2494_fn (fuel + 2)) [(CVal.ptr o_info)] h = (fieldVal h (fieldVal h CVal.null "imports") "inittab")))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_EqualToASCIIString" [(h.fields o_info "name"), (fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") "name")] h; (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "imports") "inittab") "name") (CVal.int 0))).truthy = true → (s_1.1).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (evalBinOp .add (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 1)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_import_c_lookup_inittab_entry_L2494_fn (fuel + 2)) [(CVal.ptr o_info)] h = (CVal.int 0))))

theorem c_Python_import_c_lookup_inittab_entry_L2494_thm : c_Python_import_c_lookup_inittab_entry_L2494_spec := by unfold c_Python_import_c_lookup_inittab_entry_L2494_spec c_Python_import_c_lookup_inittab_entry_L2494_fn; c_wp_loop

/-- Mirror of `Python/import.c:2600-2625` (`PyImport_CreateModuleFromInitfunc`). -/
def c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_fn : CFunc :=
  { name := "PyImport_CreateModuleFromInitfunc"
    pyFile := "Python/import.c"
    lineStart := 2600
    lineEnd := 2625
    params := ["spec", "initfunc"]
    body := (.seq (.ifElse (.binop .eq (.var "initfunc") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/import.c"), (.int 2604)])) (.ret (.int 0))) .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "name" "PyObject_GetAttr" [(.var "spec"), (.unop .addr (.opaque "_Py_ID:name" []))]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "spec name must be string, not %T"), (.var "name")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "mod" "create_builtin" [(.var "tstate"), (.var "name"), (.var "spec"), (.var "initfunc")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.ret (.var "mod"))))))))) }

def c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_spec : Prop :=
  ∀ (h : CHeap) (a_spec : CVal) (a_initfunc : CVal),
    (((evalBinOp .eq a_initfunc (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_fn [a_spec, a_initfunc] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyObject_GetAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:name" []))] s_1.2; (((evalBinOp .eq a_initfunc (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_fn [a_spec, a_initfunc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyObject_GetAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:name" []))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; (((evalBinOp .eq a_initfunc (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_fn [a_spec, a_initfunc] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_fn [a_spec, a_initfunc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyObject_GetAttr" [a_spec, (evalUnOp .addr (CVal.opaque "_Py_ID:name" []))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "create_builtin" [s_1.1, s_2.1, a_spec, a_initfunc] s_4.2; (((evalBinOp .eq a_initfunc (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_fn [a_spec, a_initfunc] h = s_5.1)))

theorem c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_thm : c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_spec := by unfold c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_spec c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_fn; c_wp_loop

/-- Mirror of `Python/import.c:2684-2698` (`PyImport_AppendInittab`). -/
def c_Python_import_c_PyImport_AppendInittab_L2684_fn : CFunc :=
  { name := "PyImport_AppendInittab"
    pyFile := "Python/import.c"
    lineStart := 2684
    lineEnd := 2698
    params := ["name", "initfunc"]
    body := (.seq (.ifElse (.binop .ne (.field (.field (.var "_PyRuntime") "imports") "inittab") (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "PyImport_AppendInittab() may not be called after Py_Initialize()")])) .nop) (.seq (.exprStmt (.call "memset" [(.var "newtab"), (.int 0), (.opaque "sizeof_" [])])) (.seq (.assignField (.index (.var "newtab") (.int 0)) "name" (.var "name")) (.seq (.assignField (.index (.var "newtab") (.int 0)) "initfunc" (.var "initfunc")) (.ret (.call "PyImport_ExtendInittab" [(.var "newtab")])))))) }

def c_Python_import_c_PyImport_AppendInittab_L2684_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_initfunc : CVal),
    (let s_1 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "PyImport_AppendInittab() may not be called after Py_Initialize()")] h; let s_2 := defaultCEnv "memset" [CVal.null, (CVal.int 0), (CVal.opaque "sizeof_" [])] s_1.2; let s_3 := defaultCEnv "PyImport_ExtendInittab" [CVal.null] (setFieldVal (setFieldVal s_2.2 (indexVal s_2.2 CVal.null (CVal.int 0)) "name" a_name) (indexVal (setFieldVal s_2.2 (indexVal s_2.2 CVal.null (CVal.int 0)) "name" a_name) CVal.null (CVal.int 0)) "initfunc" a_initfunc); (((evalBinOp .ne (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_AppendInittab_L2684_fn [a_name, a_initfunc] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "memset" [CVal.null, (CVal.int 0), (CVal.opaque "sizeof_" [])] h; let s_2 := defaultCEnv "PyImport_ExtendInittab" [CVal.null] (setFieldVal (setFieldVal s_1.2 (indexVal s_1.2 CVal.null (CVal.int 0)) "name" a_name) (indexVal (setFieldVal s_1.2 (indexVal s_1.2 CVal.null (CVal.int 0)) "name" a_name) CVal.null (CVal.int 0)) "initfunc" a_initfunc); (((evalBinOp .ne (fieldVal h (fieldVal h CVal.null "imports") "inittab") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_AppendInittab_L2684_fn [a_name, a_initfunc] h = s_2.1)))

theorem c_Python_import_c_PyImport_AppendInittab_L2684_thm : c_Python_import_c_PyImport_AppendInittab_L2684_spec := by unfold c_Python_import_c_PyImport_AppendInittab_L2684_spec c_Python_import_c_PyImport_AppendInittab_L2684_fn; c_wp_loop

/-- Mirror of `Python/import.c:2704-2719` (`init_builtin_modules_table`). -/
def c_Python_import_c_init_builtin_modules_table_L2704_fn (fuel : Nat) : CFunc :=
  { name := "init_builtin_modules_table"
    pyFile := "Python/import.c"
    lineStart := 2704
    lineEnd := 2719
    params := []
    body := (.seq (.seq (.assignLocal "size" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "PyImport_Inittab") (.var "size")) "name") (.int 0)) (.assignLocal "size" (.binop .add (.var "size") (.int 1))))) (.seq (.assignLocal "size" (.binop .add (.var "size") (.int 1))) (.seq (.callAssign "copied" "_PyMem_DefaultRawMalloc" [(.binop .mul (.var "size") (.opaque "sizeof_struct__inittab" []))]) (.seq (.ifElse (.binop .eq (.var "copied") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "copied"), (.var "PyImport_Inittab"), (.binop .mul (.var "size") (.opaque "sizeof_struct__inittab" []))])) (.seq (.assignField (.field (.var "_PyRuntime") "imports") "inittab" (.var "copied")) (.ret (.int 0)))))))) }

def c_Python_import_c_init_builtin_modules_table_L2704_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "_PyMem_DefaultRawMalloc" [(evalBinOp .mul (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.opaque "sizeof_struct__inittab" []))] h; (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_init_builtin_modules_table_L2704_fn (fuel + 2)) [] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyMem_DefaultRawMalloc" [(evalBinOp .mul (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.opaque "sizeof_struct__inittab" []))] h; (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_import_c_init_builtin_modules_table_L2704_fn (fuel + 2)) [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyMem_DefaultRawMalloc" [(evalBinOp .mul (evalBinOp .add (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.int 1)) (CVal.opaque "sizeof_struct__inittab" []))] h; (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal h (indexVal h CVal.null (evalBinOp .add (CVal.int 0) (CVal.int 1))) "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_init_builtin_modules_table_L2704_fn (fuel + 2)) [] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyMem_DefaultRawMalloc" [(evalBinOp .mul (evalBinOp .add (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.int 1)) (CVal.opaque "sizeof_struct__inittab" []))] h; (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal h (indexVal h CVal.null (evalBinOp .add (CVal.int 0) (CVal.int 1))) "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_import_c_init_builtin_modules_table_L2704_fn (fuel + 2)) [] h = (CVal.int 0))))

theorem c_Python_import_c_init_builtin_modules_table_L2704_thm : c_Python_import_c_init_builtin_modules_table_L2704_spec := by unfold c_Python_import_c_init_builtin_modules_table_L2704_spec c_Python_import_c_init_builtin_modules_table_L2704_fn; c_wp_loop

/-- Mirror of `Python/import.c:2883-2903` (`exec_code_in_module`). -/
def c_Python_import_c_exec_code_in_module_L2883_fn : CFunc :=
  { name := "exec_code_in_module"
    pyFile := "Python/import.c"
    lineStart := 2883
    lineEnd := 2903
    params := ["tstate", "name", "module_dict", "code_object"]
    body := (.seq (.callAssign "v" "PyEval_EvalCode" [(.var "code_object"), (.var "module_dict"), (.var "module_dict")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "remove_module" [(.var "tstate"), (.var "name")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.seq (.callAssign "m" "import_get_module" [(.var "tstate"), (.var "name")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "m") (.int 0)) (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_ImportError"), (.str "Loaded module %R not found in sys.modules"), (.var "name")])) .nop) (.ret (.var "m"))))))) }

def c_Python_import_c_exec_code_in_module_L2883_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_name : CVal) (a_module_dict : CVal) (a_code_object : CVal),
    (let s_1 := defaultCEnv "PyEval_EvalCode" [a_code_object, a_module_dict, a_module_dict] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_exec_code_in_module_L2883_fn [a_tstate, a_name, a_module_dict, a_code_object] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyEval_EvalCode" [a_code_object, a_module_dict, a_module_dict] h; let s_2 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_1.2; let s_3 := defaultCEnv "import_get_module" [a_tstate, a_name] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [a_tstate] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_3.1 (CVal.int 0)) (evalUnOp .not s_4.1))).truthy = true → (callCFuncRet c_Python_import_c_exec_code_in_module_L2883_fn [a_tstate, a_name, a_module_dict, a_code_object] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyEval_EvalCode" [a_code_object, a_module_dict, a_module_dict] h; let s_2 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_1.2; let s_3 := defaultCEnv "import_get_module" [a_tstate, a_name] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [a_tstate] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_3.1 (CVal.int 0)) (evalUnOp .not s_4.1))).truthy = false → (callCFuncRet c_Python_import_c_exec_code_in_module_L2883_fn [a_tstate, a_name, a_module_dict, a_code_object] h = s_3.1)))

theorem c_Python_import_c_exec_code_in_module_L2883_thm : c_Python_import_c_exec_code_in_module_L2883_spec := by unfold c_Python_import_c_exec_code_in_module_L2883_spec c_Python_import_c_exec_code_in_module_L2883_fn; c_wp_loop

/-- Mirror of `Python/import.c:2939-2957` (`update_code_filenames`). -/
def c_Python_import_c_update_code_filenames_L2939_fn (fuel : Nat) : CFunc :=
  { name := "update_code_filenames"
    pyFile := "Python/import.c"
    lineStart := 2939
    lineEnd := 2957
    params := ["co", "oldname", "newname"]
    body := (.seq (.ifElse (.call "PyUnicode_Compare" [(.field (.var "co") "co_filename"), (.var "oldname")]) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.var "co") "co_filename")), (.call "__cwp_Py_NewRef" [(.var "newname")])])) (.seq (.assignLocal "constants" (.field (.var "co") "co_consts")) (.seq (.callAssign "n" "__cwp_PyTuple_GET_SIZE" [(.var "constants")]) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.callAssign "tmp" "__cwp_PyTuple_GET_ITEM" [(.var "constants"), (.var "i")]) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "tmp"), (.unop .addr (.var "PyCode_Type"))]) (.exprStmt (.call "update_code_filenames" [(.var "tmp"), (.var "oldname"), (.var "newname")])) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))))) }

def c_Python_import_c_update_code_filenames_L2939_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_co : Nat) (a_oldname : CVal) (o_newname : Nat),
    (let s_1 := defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_oldname] h; ((s_1.1).truthy = true → (callCFuncRet (c_Python_import_c_update_code_filenames_L2939_fn (fuel + 2)) [(CVal.ptr o_co), a_oldname, (CVal.ptr o_newname)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_oldname] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [((s_1.2.incRef o_newname).fields o_co "co_consts")] (s_1.2.incRef o_newname); ((s_1.1).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = false → ((callCFuncHeap (c_Python_import_c_update_code_filenames_L2939_fn (fuel + 2)) [(CVal.ptr o_co), a_oldname, (CVal.ptr o_newname)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_import_c_update_code_filenames_L2939_fn (fuel + 2)) [(CVal.ptr o_co), a_oldname, (CVal.ptr o_newname)] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_oldname] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [((s_1.2.incRef o_newname).fields o_co "co_consts")] (s_1.2.incRef o_newname); let s_3 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [((s_1.2.incRef o_newname).fields o_co "co_consts"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; let s_5 := defaultCEnv "update_code_filenames" [s_3.1, a_oldname, (CVal.ptr o_newname)] s_4.2; ((s_1.1).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → (s_4.1).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_2.1)).truthy = false → ((callCFuncHeap (c_Python_import_c_update_code_filenames_L2939_fn (fuel + 2)) [(CVal.ptr o_co), a_oldname, (CVal.ptr o_newname)] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Python_import_c_update_code_filenames_L2939_fn (fuel + 2)) [(CVal.ptr o_co), a_oldname, (CVal.ptr o_newname)] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "PyUnicode_Compare" [(h.fields o_co "co_filename"), a_oldname] h; let s_2 := defaultCEnv "__cwp_PyTuple_GET_SIZE" [((s_1.2.incRef o_newname).fields o_co "co_consts")] (s_1.2.incRef o_newname); let s_3 := defaultCEnv "__cwp_PyTuple_GET_ITEM" [((s_1.2.incRef o_newname).fields o_co "co_consts"), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [s_3.1, (evalUnOp .addr CVal.null)] s_3.2; ((s_1.1).truthy = false → ((evalBinOp .lt (CVal.int 0) s_2.1)).truthy = true → (s_4.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_2.1)).truthy = false → ((callCFuncHeap (c_Python_import_c_update_code_filenames_L2939_fn (fuel + 2)) [(CVal.ptr o_co), a_oldname, (CVal.ptr o_newname)] h).fields = (s_4.2).fields ∧ (callCFuncHeap (c_Python_import_c_update_code_filenames_L2939_fn (fuel + 2)) [(CVal.ptr o_co), a_oldname, (CVal.ptr o_newname)] h).exc = (s_4.2).exc)))

theorem c_Python_import_c_update_code_filenames_L2939_thm : c_Python_import_c_update_code_filenames_L2939_spec := by unfold c_Python_import_c_update_code_filenames_L2939_spec c_Python_import_c_update_code_filenames_L2939_fn; c_wp_loop

/-- Mirror of `Python/import.c:2982-2998` (`resolve_module_alias`). -/
def c_Python_import_c_resolve_module_alias_L2982_fn (fuel : Nat) : CFunc :=
  { name := "resolve_module_alias"
    pyFile := "Python/import.c"
    lineStart := 2982
    lineEnd := 2998
    params := ["name", "aliases", "alias"]
    body := (.seq (.assignLocal "entry" (.var "aliases")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.field (.var "entry") "name") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.field (.var "entry") "name")]) (.int 0)) (.seq (.ifElse (.binop .ne (.var "alias") (.int 0)) (.exprStmt (.field (.var "entry") "orig")) .nop) (.ret (.int 1))) .nop)) (.assignLocal "entry" (.binop .add (.var "entry") (.int 1)))))) }

def c_Python_import_c_resolve_module_alias_L2982_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_name : CVal) (o_aliases : Nat) (a_alias : CVal),
    (((CVal.bool true)).truthy = true → ((evalBinOp .eq (h.fields o_aliases "name") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_resolve_module_alias_L2982_fn (fuel + 2)) [a_name, (CVal.ptr o_aliases), a_alias] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "strcmp" [a_name, (h.fields o_aliases "name")] h; (((CVal.bool true)).truthy = true → ((evalBinOp .eq (h.fields o_aliases "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_alias (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_resolve_module_alias_L2982_fn (fuel + 2)) [a_name, (CVal.ptr o_aliases), a_alias] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "strcmp" [a_name, (h.fields o_aliases "name")] h; (((CVal.bool true)).truthy = true → ((evalBinOp .eq (h.fields o_aliases "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_alias (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_import_c_resolve_module_alias_L2982_fn (fuel + 2)) [a_name, (CVal.ptr o_aliases), a_alias] h = (CVal.int 1))))

theorem c_Python_import_c_resolve_module_alias_L2982_thm : c_Python_import_c_resolve_module_alias_L2982_spec := by unfold c_Python_import_c_resolve_module_alias_L2982_spec c_Python_import_c_resolve_module_alias_L2982_fn; c_wp_loop

/-- Mirror of `Python/import.c:3619-3635` (`_PyImport_InitDefaultImportFunc`). -/
def c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_fn : CFunc :=
  { name := "_PyImport_InitDefaultImportFunc"
    pyFile := "Python/import.c"
    lineStart := 3619
    lineEnd := 3635
    params := ["interp"]
    body := (.seq (.ifElse (.binop .le (.call "PyDict_GetItemStringRef" [(.field (.var "interp") "builtins"), (.str "__import__"), (.unop .addr (.var "import_func"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.field (.var "interp") "imports") "import_func" (.var "import_func")) (.seq (.ifElse (.binop .le (.call "PyDict_GetItemStringRef" [(.field (.var "interp") "builtins"), (.str "__lazy_import__"), (.unop .addr (.var "import_func"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.field (.var "interp") "imports") "lazy_import_func" (.var "import_func")) (.ret (.int 0)))))) }

def c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "PyDict_GetItemStringRef" [(h.fields o_interp "builtins"), (CVal.str "__import__"), (evalUnOp .addr CVal.null)] h; (((evalBinOp .le s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_fn [(CVal.ptr o_interp)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemStringRef" [(h.fields o_interp "builtins"), (CVal.str "__import__"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_GetItemStringRef" [((setFieldVal s_1.2 (s_1.2.fields o_interp "imports") "import_func" CVal.null).fields o_interp "builtins"), (CVal.str "__lazy_import__"), (evalUnOp .addr CVal.null)] (setFieldVal s_1.2 (s_1.2.fields o_interp "imports") "import_func" CVal.null); (((evalBinOp .le s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_fn [(CVal.ptr o_interp)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyDict_GetItemStringRef" [(h.fields o_interp "builtins"), (CVal.str "__import__"), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyDict_GetItemStringRef" [((setFieldVal s_1.2 (s_1.2.fields o_interp "imports") "import_func" CVal.null).fields o_interp "builtins"), (CVal.str "__lazy_import__"), (evalUnOp .addr CVal.null)] (setFieldVal s_1.2 (s_1.2.fields o_interp "imports") "import_func" CVal.null); (((evalBinOp .le s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_fn [(CVal.ptr o_interp)] h = (CVal.int 0))))

theorem c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_thm : c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_spec := by unfold c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_spec c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_fn; c_wp_loop

/-- Mirror of `Python/import.c:4604-4622` (`PyImport_ReloadModule`). -/
def c_Python_import_c_PyImport_ReloadModule_L4604_fn : CFunc :=
  { name := "PyImport_ReloadModule"
    pyFile := "Python/import.c"
    lineStart := 4604
    lineEnd := 4622
    params := ["m"]
    body := (.seq (.assignLocal "reloaded_module" (.int 0)) (.seq (.callAssign "importlib" "PyImport_GetModule" [(.unop .addr (.opaque "_Py_ID:importlib" []))]) (.seq (.ifElse (.binop .eq (.var "importlib") (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.seq (.callAssign "importlib" "PyImport_ImportModule" [(.str "importlib")]) (.ifElse (.binop .eq (.var "importlib") (.int 0)) (.ret (.int 0)) .nop))) .nop) (.seq (.callAssign "reloaded_module" "PyObject_CallMethodOneArg" [(.var "importlib"), (.unop .addr (.opaque "_Py_ID:reload" [])), (.var "m")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "importlib")])) (.ret (.var "reloaded_module"))))))) }

def c_Python_import_c_PyImport_ReloadModule_L4604_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (let s_1 := defaultCEnv "PyImport_GetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:importlib" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ReloadModule_L4604_fn [a_m] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyImport_GetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:importlib" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyImport_ImportModule" [(CVal.str "importlib")] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ReloadModule_L4604_fn [a_m] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyImport_GetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:importlib" []))] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "PyImport_ImportModule" [(CVal.str "importlib")] s_2.2; let s_4 := defaultCEnv "PyObject_CallMethodOneArg" [s_3.1, (evalUnOp .addr (CVal.opaque "_Py_ID:reload" [])), a_m] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_ReloadModule_L4604_fn [a_m] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyImport_GetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:importlib" []))] h; let s_2 := defaultCEnv "PyObject_CallMethodOneArg" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:reload" [])), a_m] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_ReloadModule_L4604_fn [a_m] h = s_2.1)))

theorem c_Python_import_c_PyImport_ReloadModule_L4604_thm : c_Python_import_c_PyImport_ReloadModule_L4604_spec := by unfold c_Python_import_c_PyImport_ReloadModule_L4604_spec c_Python_import_c_PyImport_ReloadModule_L4604_fn; c_wp_loop

/-- Mirror of `Python/import.c:4798-4815` (`_PyImport_FiniCore`). -/
def c_Python_import_c__PyImport_FiniCore_L4798_fn : CFunc :=
  { name := "_PyImport_FiniCore"
    pyFile := "Python/import.c"
    lineStart := 4798
    lineEnd := 4815
    params := ["interp"]
    body := (.seq (.assignLocal "verbose" (.field (.call "_PyInterpreterState_GetConfig" [(.var "interp")]) "verbose")) (.seq (.ifElse (.binop .lt (.call "_PySys_ClearAttrString" [(.var "interp"), (.str "meta_path"), (.var "verbose")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing sys.meta_path")])) .nop) (.seq (.ifElse (.binop .lt (.call "_PySys_ClearAttrString" [(.var "interp"), (.str "modules"), (.var "verbose")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing sys.modules")])) .nop) (.exprStmt (.call "_PyImport_ClearCore" [(.var "interp")]))))) }

def c_Python_import_c__PyImport_FiniCore_L4798_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [a_interp] h; let s_2 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "meta_path"), (fieldVal s_1.2 s_1.1 "verbose")] s_1.2; let s_3 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing sys.meta_path")] s_2.2; let s_4 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "modules"), (fieldVal s_1.2 s_1.1 "verbose")] s_3.2; let s_5 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing sys.modules")] s_4.2; let s_6 := defaultCEnv "_PyImport_ClearCore" [a_interp] s_5.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c__PyImport_FiniCore_L4798_fn [a_interp] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_import_c__PyImport_FiniCore_L4798_fn [a_interp] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [a_interp] h; let s_2 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "meta_path"), (fieldVal s_1.2 s_1.1 "verbose")] s_1.2; let s_3 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing sys.meta_path")] s_2.2; let s_4 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "modules"), (fieldVal s_1.2 s_1.1 "verbose")] s_3.2; let s_5 := defaultCEnv "_PyImport_ClearCore" [a_interp] s_4.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c__PyImport_FiniCore_L4798_fn [a_interp] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_import_c__PyImport_FiniCore_L4798_fn [a_interp] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [a_interp] h; let s_2 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "meta_path"), (fieldVal s_1.2 s_1.1 "verbose")] s_1.2; let s_3 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "modules"), (fieldVal s_1.2 s_1.1 "verbose")] s_2.2; let s_4 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing sys.modules")] s_3.2; let s_5 := defaultCEnv "_PyImport_ClearCore" [a_interp] s_4.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c__PyImport_FiniCore_L4798_fn [a_interp] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_import_c__PyImport_FiniCore_L4798_fn [a_interp] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [a_interp] h; let s_2 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "meta_path"), (fieldVal s_1.2 s_1.1 "verbose")] s_1.2; let s_3 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "modules"), (fieldVal s_1.2 s_1.1 "verbose")] s_2.2; let s_4 := defaultCEnv "_PyImport_ClearCore" [a_interp] s_3.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c__PyImport_FiniCore_L4798_fn [a_interp] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_import_c__PyImport_FiniCore_L4798_fn [a_interp] h).exc = (s_4.2).exc)))

theorem c_Python_import_c__PyImport_FiniCore_L4798_thm : c_Python_import_c__PyImport_FiniCore_L4798_spec := by unfold c_Python_import_c__PyImport_FiniCore_L4798_spec c_Python_import_c__PyImport_FiniCore_L4798_fn; c_wp_loop

/-- Mirror of `Python/import.c:4879-4893` (`_PyImport_FiniExternal`). -/
def c_Python_import_c__PyImport_FiniExternal_L4879_fn : CFunc :=
  { name := "_PyImport_FiniExternal"
    pyFile := "Python/import.c"
    lineStart := 4879
    lineEnd := 4893
    params := ["interp"]
    body := (.seq (.assignLocal "verbose" (.field (.call "_PyInterpreterState_GetConfig" [(.var "interp")]) "verbose")) (.seq (.ifElse (.binop .lt (.call "_PySys_ClearAttrString" [(.var "interp"), (.str "path_importer_cache"), (.var "verbose")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing sys.path_importer_cache")])) .nop) (.ifElse (.binop .lt (.call "_PySys_ClearAttrString" [(.var "interp"), (.str "path_hooks"), (.var "verbose")]) (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while clearing sys.path_hooks")])) .nop))) }

def c_Python_import_c__PyImport_FiniExternal_L4879_spec : Prop :=
  ∀ (h : CHeap) (a_interp : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [a_interp] h; let s_2 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "path_importer_cache"), (fieldVal s_1.2 s_1.1 "verbose")] s_1.2; let s_3 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing sys.path_importer_cache")] s_2.2; let s_4 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "path_hooks"), (fieldVal s_1.2 s_1.1 "verbose")] s_3.2; let s_5 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing sys.path_hooks")] s_4.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c__PyImport_FiniExternal_L4879_fn [a_interp] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_import_c__PyImport_FiniExternal_L4879_fn [a_interp] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [a_interp] h; let s_2 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "path_importer_cache"), (fieldVal s_1.2 s_1.1 "verbose")] s_1.2; let s_3 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing sys.path_importer_cache")] s_2.2; let s_4 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "path_hooks"), (fieldVal s_1.2 s_1.1 "verbose")] s_3.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c__PyImport_FiniExternal_L4879_fn [a_interp] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_import_c__PyImport_FiniExternal_L4879_fn [a_interp] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [a_interp] h; let s_2 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "path_importer_cache"), (fieldVal s_1.2 s_1.1 "verbose")] s_1.2; let s_3 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "path_hooks"), (fieldVal s_1.2 s_1.1 "verbose")] s_2.2; let s_4 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while clearing sys.path_hooks")] s_3.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c__PyImport_FiniExternal_L4879_fn [a_interp] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_import_c__PyImport_FiniExternal_L4879_fn [a_interp] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [a_interp] h; let s_2 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "path_importer_cache"), (fieldVal s_1.2 s_1.1 "verbose")] s_1.2; let s_3 := defaultCEnv "_PySys_ClearAttrString" [a_interp, (CVal.str "path_hooks"), (fieldVal s_1.2 s_1.1 "verbose")] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c__PyImport_FiniExternal_L4879_fn [a_interp] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_import_c__PyImport_FiniExternal_L4879_fn [a_interp] h).exc = (s_3.2).exc)))

theorem c_Python_import_c__PyImport_FiniExternal_L4879_thm : c_Python_import_c__PyImport_FiniExternal_L4879_spec := by unfold c_Python_import_c__PyImport_FiniExternal_L4879_spec c_Python_import_c__PyImport_FiniExternal_L4879_fn; c_wp_loop

/-- Mirror of `Python/import.c:4931-4951` (`PyImport_SetLazyImportsFilter`). -/
def c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_fn : CFunc :=
  { name := "PyImport_SetLazyImportsFilter"
    pyFile := "Python/import.c"
    lineStart := 4931
    lineEnd := 4951
    params := ["filter"]
    body := (.seq (.ifElse (.binop .eq (.var "filter") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "filter" (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "filter") (.int 0)) (.unop .not (.call "PyCallable_Check" [(.var "filter")]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "filter provided but is not callable")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.assignLocal "old" (.field (.field (.var "interp") "imports") "lazy_imports_filter")) (.seq (.assignField (.field (.var "interp") "imports") "lazy_imports_filter" (.call "__cwp_Py_XNewRef" [(.var "filter")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "old")])) (.ret (.int 0)))))))) }

def c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_spec : Prop :=
  ∀ (h : CHeap) (a_filter : CVal),
    (let s_1 := defaultCEnv "PyCallable_Check" [(CVal.int 0)] h; (((evalBinOp .eq a_filter (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = true → ((callCFuncHeap c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_fn [a_filter] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_fn [a_filter] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyCallable_Check" [(CVal.int 0)] h; (((evalBinOp .eq a_filter (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_fn [a_filter] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyCallable_Check" [a_filter] h; (((evalBinOp .eq a_filter (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_filter (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = true → ((callCFuncHeap c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_fn [a_filter] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_fn [a_filter] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyCallable_Check" [a_filter] h; (((evalBinOp .eq a_filter (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_filter (CVal.int 0)) (evalUnOp .not s_1.1))).truthy = false → (callCFuncRet c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_fn [a_filter] h = (CVal.int 0))))

theorem c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_thm : c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_spec := by unfold c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_spec c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_fn; c_wp_loop

/-- Mirror of `Python/import.c:5080-5107` (`_imp_create_builtin`). -/
def c_Python_import_c__imp_create_builtin_L5080_fn : CFunc :=
  { name := "_imp_create_builtin"
    pyFile := "Python/import.c"
    lineStart := 5080
    lineEnd := 5107
    params := ["module", "spec"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "name" "PyObject_GetAttrString" [(.var "spec"), (.str "name")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "name must be string, not %.200s"), (.field (.call "__cwp_Py_TYPE" [(.var "name")]) "tp_name")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .eq (.call "PyUnicode_GetLength" [(.var "name")]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "name must not be empty")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "mod" "create_builtin" [(.var "tstate"), (.var "name"), (.var "spec"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.ret (.var "mod"))))))))) }

def c_Python_import_c__imp_create_builtin_L5080_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_spec : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [a_spec, (CVal.str "name")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__imp_create_builtin_L5080_fn [a_module, a_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [a_spec, (CVal.str "name")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap c_Python_import_c__imp_create_builtin_L5080_fn [a_module, a_spec] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c__imp_create_builtin_L5080_fn [a_module, a_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [a_spec, (CVal.str "name")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "PyUnicode_GetLength" [s_2.1] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c__imp_create_builtin_L5080_fn [a_module, a_spec] h).exc.isSome = true ∧ callCFuncRet c_Python_import_c__imp_create_builtin_L5080_fn [a_module, a_spec] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyObject_GetAttrString" [a_spec, (CVal.str "name")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_TYPE" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_3.2; let s_5 := defaultCEnv "PyUnicode_GetLength" [s_2.1] s_4.2; let s_6 := defaultCEnv "create_builtin" [s_1.1, s_2.1, a_spec, (CVal.int 0)] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c__imp_create_builtin_L5080_fn [a_module, a_spec] h = s_6.1)))

theorem c_Python_import_c__imp_create_builtin_L5080_thm : c_Python_import_c__imp_create_builtin_L5080_spec := by unfold c_Python_import_c__imp_create_builtin_L5080_spec c_Python_import_c__imp_create_builtin_L5080_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:888-903` (`_channelend_find`). -/
def c_Modules__interpchannelsmodule_c__channelend_find_L888_fn (fuel : Nat) : CFunc :=
  { name := "_channelend_find"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 888
    lineEnd := 903
    params := ["first", "interpid", "pprev"]
    body := (.seq (.assignLocal "prev" (.int 0)) (.seq (.assignLocal "end" (.var "first")) (.seq (.whileLoop fuel (.binop .ne (.var "end") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "end") "interpid") (.var "interpid")) .nop .nop) (.seq (.assignLocal "prev" (.var "end")) (.assignLocal "end" (.field (.var "end") "next"))))) (.seq (.ifElse (.binop .ne (.var "pprev") (.int 0)) (.exprStmt (.var "prev")) .nop) (.ret (.var "end")))))) }

def c_Modules__interpchannelsmodule_c__channelend_find_L888_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_first : Nat) (a_interpid : CVal) (a_pprev : CVal),
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelend_find_L888_fn (fuel + 2)) [(CVal.ptr o_first), a_interpid, a_pprev] h = (CVal.ptr o_first))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelend_find_L888_fn (fuel + 2)) [(CVal.ptr o_first), a_interpid, a_pprev] h = (CVal.ptr o_first))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "interpid") a_interpid)).truthy = true → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelend_find_L888_fn (fuel + 2)) [(CVal.ptr o_first), a_interpid, a_pprev] h = (h.fields o_first "next"))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "interpid") a_interpid)).truthy = true → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelend_find_L888_fn (fuel + 2)) [(CVal.ptr o_first), a_interpid, a_pprev] h = (h.fields o_first "next"))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "interpid") a_interpid)).truthy = false → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelend_find_L888_fn (fuel + 2)) [(CVal.ptr o_first), a_interpid, a_pprev] h = (h.fields o_first "next"))) ∧
    (((evalBinOp .ne (CVal.ptr o_first) (CVal.int 0))).truthy = true → ((evalBinOp .eq (h.fields o_first "interpid") a_interpid)).truthy = false → ((evalBinOp .ne (h.fields o_first "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne a_pprev (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__interpchannelsmodule_c__channelend_find_L888_fn (fuel + 2)) [(CVal.ptr o_first), a_interpid, a_pprev] h = (h.fields o_first "next")))

theorem c_Modules__interpchannelsmodule_c__channelend_find_L888_thm : c_Modules__interpchannelsmodule_c__channelend_find_L888_spec := by unfold c_Modules__interpchannelsmodule_c__channelend_find_L888_spec c_Modules__interpchannelsmodule_c__channelend_find_L888_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1057-1072` (`_channelends_release_all`). -/
def c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_fn (fuel : Nat) : CFunc :=
  { name := "_channelends_release_all"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1057
    lineEnd := 1072
    params := ["ends", "which", "force"]
    body := (.seq (.seq (.assignLocal "end" (.field (.var "ends") "send")) (.whileLoop fuel (.binop .ne (.var "end") (.int 0)) (.seq (.exprStmt (.call "_channelends_release_end" [(.var "ends"), (.var "end"), (.int 1)])) (.assignLocal "end" (.field (.var "end") "next"))))) (.seq (.assignLocal "end" (.field (.var "ends") "recv")) (.whileLoop fuel (.binop .ne (.var "end") (.int 0)) (.seq (.exprStmt (.call "_channelends_release_end" [(.var "ends"), (.var "end"), (.int 0)])) (.assignLocal "end" (.field (.var "end") "next")))))) }

def c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ends : Nat) (a_which : CVal) (a_force : CVal),
    (((evalBinOp .ne (h.fields o_ends "send") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_ends "recv") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_fn (fuel + 2)) [(CVal.ptr o_ends), a_which, a_force] h) = h)) ∧
    (let s_1 := defaultCEnv "_channelends_release_end" [(CVal.ptr o_ends), (h.fields o_ends "recv"), (CVal.int 0)] h; (((evalBinOp .ne (h.fields o_ends "send") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_ends "recv") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_ends "recv") "next") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_fn (fuel + 2)) [(CVal.ptr o_ends), a_which, a_force] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_fn (fuel + 2)) [(CVal.ptr o_ends), a_which, a_force] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_channelends_release_end" [(CVal.ptr o_ends), (h.fields o_ends "send"), (CVal.int 1)] h; (((evalBinOp .ne (h.fields o_ends "send") (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_1.2 (h.fields o_ends "send") "next") (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_ends "recv") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_fn (fuel + 2)) [(CVal.ptr o_ends), a_which, a_force] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_fn (fuel + 2)) [(CVal.ptr o_ends), a_which, a_force] h).exc = (s_1.2).exc)))

theorem c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_thm : c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_spec := by unfold c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_spec c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1075-1087` (`_channelends_clear_interpreter`). -/
def c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn : CFunc :=
  { name := "_channelends_clear_interpreter"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1075
    lineEnd := 1087
    params := ["ends", "interpid"]
    body := (.seq (.callAssign "end" "_channelend_find" [(.field (.var "ends") "send"), (.var "interpid"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "end") (.int 0)) (.exprStmt (.call "_channelends_release_end" [(.var "ends"), (.var "end"), (.int 1)])) .nop) (.seq (.callAssign "end" "_channelend_find" [(.field (.var "ends") "recv"), (.var "interpid"), (.int 0)]) (.ifElse (.binop .ne (.var "end") (.int 0)) (.exprStmt (.call "_channelends_release_end" [(.var "ends"), (.var "end"), (.int 0)])) .nop)))) }

def c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_spec : Prop :=
  ∀ (h : CHeap) (o_ends : Nat) (a_interpid : CVal),
    (let s_1 := defaultCEnv "_channelend_find" [(h.fields o_ends "send"), a_interpid, (CVal.int 0)] h; let s_2 := defaultCEnv "_channelends_release_end" [(CVal.ptr o_ends), s_1.1, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_channelend_find" [(s_2.2.fields o_ends "recv"), a_interpid, (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "_channelends_release_end" [(CVal.ptr o_ends), s_3.1, (CVal.int 0)] s_3.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn [(CVal.ptr o_ends), a_interpid] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn [(CVal.ptr o_ends), a_interpid] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "_channelend_find" [(h.fields o_ends "send"), a_interpid, (CVal.int 0)] h; let s_2 := defaultCEnv "_channelends_release_end" [(CVal.ptr o_ends), s_1.1, (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_channelend_find" [(s_2.2.fields o_ends "recv"), a_interpid, (CVal.int 0)] s_2.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn [(CVal.ptr o_ends), a_interpid] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn [(CVal.ptr o_ends), a_interpid] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_channelend_find" [(h.fields o_ends "send"), a_interpid, (CVal.int 0)] h; let s_2 := defaultCEnv "_channelend_find" [(s_1.2.fields o_ends "recv"), a_interpid, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_channelends_release_end" [(CVal.ptr o_ends), s_2.1, (CVal.int 0)] s_2.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn [(CVal.ptr o_ends), a_interpid] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn [(CVal.ptr o_ends), a_interpid] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "_channelend_find" [(h.fields o_ends "send"), a_interpid, (CVal.int 0)] h; let s_2 := defaultCEnv "_channelend_find" [(s_1.2.fields o_ends "recv"), a_interpid, (CVal.int 0)] s_1.2; (((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn [(CVal.ptr o_ends), a_interpid] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn [(CVal.ptr o_ends), a_interpid] h).exc = (s_2.2).exc)))

theorem c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_thm : c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_spec := by unfold c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_spec c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1137-1147` (`_channel_free`). -/
def c_Modules__interpchannelsmodule_c__channel_free_L1137_fn : CFunc :=
  { name := "_channel_free"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1137
    lineEnd := 1147
    params := ["chan"]
    body := (.seq (.exprStmt (.call "_channel_clear_closing" [(.var "chan")])) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "chan") "mutex"), (.int 1)])) (.seq (.exprStmt (.call "_channelqueue_free" [(.field (.var "chan") "queue")])) (.seq (.exprStmt (.call "_channelends_free" [(.field (.var "chan") "ends")])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "chan") "mutex")])) (.seq (.exprStmt (.call "PyThread_free_lock" [(.field (.var "chan") "mutex")])) (.exprStmt (.call "PyMem_RawFree" [(.var "chan")])))))))) }

def c_Modules__interpchannelsmodule_c__channel_free_L1137_spec : Prop :=
  ∀ (h : CHeap) (o_chan : Nat),
    (let s_1 := defaultCEnv "_channel_clear_closing" [(CVal.ptr o_chan)] h; let s_2 := defaultCEnv "PyThread_acquire_lock" [(s_1.2.fields o_chan "mutex"), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "_channelqueue_free" [(s_2.2.fields o_chan "queue")] s_2.2; let s_4 := defaultCEnv "_channelends_free" [(s_3.2.fields o_chan "ends")] s_3.2; let s_5 := defaultCEnv "PyThread_release_lock" [(s_4.2.fields o_chan "mutex")] s_4.2; let s_6 := defaultCEnv "PyThread_free_lock" [(s_5.2.fields o_chan "mutex")] s_5.2; ((callCFuncHeap c_Modules__interpchannelsmodule_c__channel_free_L1137_fn [(CVal.ptr o_chan)] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channel_free_L1137_fn [(CVal.ptr o_chan)] h).exc = (s_6.2).exc))

theorem c_Modules__interpchannelsmodule_c__channel_free_L1137_thm : c_Modules__interpchannelsmodule_c__channel_free_L1137_spec := by unfold c_Modules__interpchannelsmodule_c__channel_free_L1137_spec c_Modules__interpchannelsmodule_c__channel_free_L1137_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1212-1229` (`_channel_remove`). -/
def c_Modules__interpchannelsmodule_c__channel_remove_L1212_fn : CFunc :=
  { name := "_channel_remove"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1212
    lineEnd := 1229
    params := ["chan", "itemid"]
    body := (.seq (.assignLocal "data" (.int 0)) (.seq (.assignLocal "waiting" (.int 0)) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "chan") "mutex"), (.int 1)])) (.seq (.exprStmt (.call "_channelqueue_remove" [(.field (.var "chan") "queue"), (.var "itemid"), (.unop .addr (.var "data")), (.unop .addr (.var "waiting"))])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "chan") "mutex")])) (.seq (.exprStmt (.call "_release_xid_data" [(.var "data"), (.binop .bor (.int 1) (.int 2))])) (.seq (.ifElse (.binop .ne (.var "waiting") (.int 0)) (.exprStmt (.call "_waiting_release" [(.var "waiting"), (.int 0)])) .nop) (.ifElse (.binop .eq (.field (.field (.var "chan") "queue") "count") (.int 0)) (.exprStmt (.call "_channel_finish_closing" [(.var "chan")])) .nop)))))))) }

def c_Modules__interpchannelsmodule_c__channel_remove_L1212_spec : Prop :=
  ∀ (h : CHeap) (o_chan : Nat) (a_itemid : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelqueue_remove" [(s_1.2.fields o_chan "queue"), a_itemid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyThread_release_lock" [(s_2.2.fields o_chan "mutex")] s_2.2; let s_4 := defaultCEnv "_release_xid_data" [(CVal.int 0), (evalBinOp .bor (CVal.int 1) (CVal.int 2))] s_3.2; let s_5 := defaultCEnv "_channel_finish_closing" [(CVal.ptr o_chan)] s_4.2; (((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_4.2 (s_4.2.fields o_chan "queue") "count") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channel_remove_L1212_fn [(CVal.ptr o_chan), a_itemid] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channel_remove_L1212_fn [(CVal.ptr o_chan), a_itemid] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelqueue_remove" [(s_1.2.fields o_chan "queue"), a_itemid, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyThread_release_lock" [(s_2.2.fields o_chan "mutex")] s_2.2; let s_4 := defaultCEnv "_release_xid_data" [(CVal.int 0), (evalBinOp .bor (CVal.int 1) (CVal.int 2))] s_3.2; (((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_4.2 (s_4.2.fields o_chan "queue") "count") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpchannelsmodule_c__channel_remove_L1212_fn [(CVal.ptr o_chan), a_itemid] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channel_remove_L1212_fn [(CVal.ptr o_chan), a_itemid] h).exc = (s_4.2).exc)))

theorem c_Modules__interpchannelsmodule_c__channel_remove_L1212_thm : c_Modules__interpchannelsmodule_c__channel_remove_L1212_spec := by unfold c_Modules__interpchannelsmodule_c__channel_remove_L1212_spec c_Modules__interpchannelsmodule_c__channel_remove_L1212_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1232-1253` (`_channel_release_interpreter`). -/
def c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_fn : CFunc :=
  { name := "_channel_release_interpreter"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1232
    lineEnd := 1253
    params := ["chan", "interpid", "end"]
    body := (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "chan") "mutex"), (.int 1)])) (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.ifElse (.unop .not (.field (.var "chan") "open")) (.assignLocal "res" (.unop .neg (.int 3))) .nop) (.seq (.ifElse (.binop .ne (.call "_channelends_release_interpreter" [(.field (.var "chan") "ends"), (.var "interpid"), (.var "end")]) (.int 0)) .nop .nop) (.seq (.assignField (.var "chan") "open" (.call "_channelends_is_open" [(.field (.var "chan") "ends")])) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "chan") "mutex")])) (.ret (.var "res"))))))))) }

def c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_spec : Prop :=
  ∀ (h : CHeap) (o_chan : Nat) (a_interpid : CVal) (a_end : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelends_release_interpreter" [(s_1.2.fields o_chan "ends"), a_interpid, a_end] s_1.2; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_fn [(CVal.ptr o_chan), a_interpid, a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelends_release_interpreter" [(s_1.2.fields o_chan "ends"), a_interpid, a_end] s_1.2; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_fn [(CVal.ptr o_chan), a_interpid, a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelends_release_interpreter" [(s_1.2.fields o_chan "ends"), a_interpid, a_end] s_1.2; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_fn [(CVal.ptr o_chan), a_interpid, a_end] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelends_release_interpreter" [(s_1.2.fields o_chan "ends"), a_interpid, a_end] s_1.2; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = false → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_fn [(CVal.ptr o_chan), a_interpid, a_end] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_thm : c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_spec := by unfold c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_spec c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1256-1282` (`_channel_release_all`). -/
def c_Modules__interpchannelsmodule_c__channel_release_all_L1256_fn : CFunc :=
  { name := "_channel_release_all"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1256
    lineEnd := 1282
    params := ["chan", "end", "force"]
    body := (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "chan") "mutex"), (.int 1)])) (.seq (.ifElse (.unop .not (.field (.var "chan") "open")) (.assignLocal "res" (.unop .neg (.int 3))) .nop) (.seq (.ifElse (.binop .and (.unop .not (.var "force")) (.binop .gt (.field (.field (.var "chan") "queue") "count") (.int 0))) (.assignLocal "res" (.unop .neg (.int 6))) .nop) (.seq (.assignField (.var "chan") "open" (.int 0)) (.seq (.exprStmt (.call "_channelends_release_all" [(.field (.var "chan") "ends"), (.var "end"), (.var "force")])) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "chan") "mutex")])) (.ret (.var "res")))))))))) }

def c_Modules__interpchannelsmodule_c__channel_release_all_L1256_spec : Prop :=
  ∀ (h : CHeap) (o_chan : Nat) (a_end : CVal) (a_force : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = true → ((evalBinOp .and (evalUnOp .not a_force) (evalBinOp .gt (fieldVal s_1.2 (s_1.2.fields o_chan "queue") "count") (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_release_all_L1256_fn [(CVal.ptr o_chan), a_end, a_force] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = true → ((evalBinOp .and (evalUnOp .not a_force) (evalBinOp .gt (fieldVal s_1.2 (s_1.2.fields o_chan "queue") "count") (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_release_all_L1256_fn [(CVal.ptr o_chan), a_end, a_force] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = false → ((evalBinOp .and (evalUnOp .not a_force) (evalBinOp .gt (fieldVal s_1.2 (s_1.2.fields o_chan "queue") "count") (CVal.int 0)))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_release_all_L1256_fn [(CVal.ptr o_chan), a_end, a_force] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; (((evalUnOp .not (s_1.2.fields o_chan "open"))).truthy = false → ((evalBinOp .and (evalUnOp .not a_force) (evalBinOp .gt (fieldVal s_1.2 (s_1.2.fields o_chan "queue") "count") (CVal.int 0)))).truthy = false → (callCFuncRet c_Modules__interpchannelsmodule_c__channel_release_all_L1256_fn [(CVal.ptr o_chan), a_end, a_force] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c__channel_release_all_L1256_thm : c_Modules__interpchannelsmodule_c__channel_release_all_L1256_spec := by unfold c_Modules__interpchannelsmodule_c__channel_release_all_L1256_spec c_Modules__interpchannelsmodule_c__channel_release_all_L1256_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:1285-1294` (`_channel_clear_interpreter`). -/
def c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_fn : CFunc :=
  { name := "_channel_clear_interpreter"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 1285
    lineEnd := 1294
    params := ["chan", "interpid"]
    body := (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "chan") "mutex"), (.int 1)])) (.seq (.exprStmt (.call "_channelqueue_clear_interpreter" [(.field (.var "chan") "queue"), (.var "interpid")])) (.seq (.exprStmt (.call "_channelends_clear_interpreter" [(.field (.var "chan") "ends"), (.var "interpid")])) (.seq (.assignField (.var "chan") "open" (.call "_channelends_is_open" [(.field (.var "chan") "ends")])) (.exprStmt (.call "PyThread_release_lock" [(.field (.var "chan") "mutex")])))))) }

def c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_spec : Prop :=
  ∀ (h : CHeap) (o_chan : Nat) (a_interpid : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_chan "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_channelqueue_clear_interpreter" [(s_1.2.fields o_chan "queue"), a_interpid] s_1.2; let s_3 := defaultCEnv "_channelends_clear_interpreter" [(s_2.2.fields o_chan "ends"), a_interpid] s_2.2; let s_4 := defaultCEnv "_channelends_is_open" [(s_3.2.fields o_chan "ends")] s_3.2; let s_5 := defaultCEnv "PyThread_release_lock" [((s_4.2.setField o_chan "open" s_4.1).fields o_chan "mutex")] (s_4.2.setField o_chan "open" s_4.1); ((callCFuncHeap c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_fn [(CVal.ptr o_chan), a_interpid] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_fn [(CVal.ptr o_chan), a_interpid] h).exc = (s_5.2).exc))

theorem c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_thm : c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_spec := by unfold c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_spec c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-import-c-import-add-module-lock-held-L404"
    pyFile := "Python/import.c"
    pyFns := ["import_add_module_lock_held"]
    statement := "import_add_module_lock_held satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/import.c:404-423"
    status := .proven
    prop := ``c_Python_import_c_import_add_module_lock_held_L404_spec
    thm := some ``c_Python_import_c_import_add_module_lock_held_L404_thm },
  { id := "c-wp-Python-import-c-PyImport-AddModuleObject-L455"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_AddModuleObject"]
    statement := "PyImport_AddModuleObject satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:455-488"
    status := .proven
    prop := ``c_Python_import_c_PyImport_AddModuleObject_L455_spec
    thm := some ``c_Python_import_c_PyImport_AddModuleObject_L455_thm },
  { id := "c-wp-Python-import-c-remove-module-L510"
    pyFile := "Python/import.c"
    pyFns := ["remove_module"]
    statement := "remove_module satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:510-526"
    status := .proven
    prop := ``c_Python_import_c_remove_module_L510_spec
    thm := some ``c_Python_import_c_remove_module_L510_thm },
  { id := "c-wp-Python-import-c-modules-by-index-get-L593"
    pyFile := "Python/import.c"
    pyFns := ["_modules_by_index_get"]
    statement := "_modules_by_index_get satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:593-600"
    status := .proven
    prop := ``c_Python_import_c__modules_by_index_get_L593_spec
    thm := some ``c_Python_import_c__modules_by_index_get_L593_thm },
  { id := "c-wp-Python-import-c-PyState-AddModule-L670"
    pyFile := "Python/import.c"
    pyFns := ["PyState_AddModule"]
    statement := "PyState_AddModule satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:670-697"
    status := .proven
    prop := ``c_Python_import_c_PyState_AddModule_L670_spec
    thm := some ``c_Python_import_c_PyState_AddModule_L670_thm },
  { id := "c-wp-Python-import-c-fixup-cached-def-L1156"
    pyFile := "Python/import.c"
    pyFns := ["fixup_cached_def"]
    statement := "fixup_cached_def satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:1156-1189"
    status := .proven
    prop := ``c_Python_import_c_fixup_cached_def_L1156_spec
    thm := some ``c_Python_import_c_fixup_cached_def_L1156_thm },
  { id := "c-wp-Python-import-c-del-cached-def-L1204"
    pyFile := "Python/import.c"
    pyFns := ["del_cached_def"]
    statement := "del_cached_def satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/import.c:1204-1214"
    status := .proven
    prop := ``c_Python_import_c_del_cached_def_L1204_spec
    thm := some ``c_Python_import_c_del_cached_def_L1204_thm },
  { id := "c-wp-Python-import-c-hashtable-key-from-2-strings-L1307"
    pyFile := "Python/import.c"
    pyFns := ["hashtable_key_from_2_strings"]
    statement := "hashtable_key_from_2_strings satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:1307-1334"
    status := .proven
    prop := ``c_Python_import_c_hashtable_key_from_2_strings_L1307_spec
    thm := some ``c_Python_import_c_hashtable_key_from_2_strings_L1307_thm },
  { id := "c-wp-Python-import-c-extensions-cache-init-L1392"
    pyFile := "Python/import.c"
    pyFns := ["_extensions_cache_init"]
    statement := "_extensions_cache_init satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:1392-1407"
    status := .proven
    prop := ``c_Python_import_c__extensions_cache_init_L1392_spec
    thm := some ``c_Python_import_c__extensions_cache_init_L1392_thm },
  { id := "c-wp-Python-import-c-extensions-cache-find-unlocked-L1410"
    pyFile := "Python/import.c"
    pyFns := ["_extensions_cache_find_unlocked"]
    statement := "_extensions_cache_find_unlocked satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:1410-1429"
    status := .proven
    prop := ``c_Python_import_c__extensions_cache_find_unlocked_L1410_spec
    thm := some ``c_Python_import_c__extensions_cache_find_unlocked_L1410_thm },
  { id := "c-wp-Python-import-c-PyImport-EnableGILAndWarn-L1670"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_EnableGILAndWarn"]
    statement := "_PyImport_EnableGILAndWarn satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:1670-1689"
    status := .proven
    prop := ``c_Python_import_c__PyImport_EnableGILAndWarn_L1670_spec
    thm := some ``c_Python_import_c__PyImport_EnableGILAndWarn_L1670_thm },
  { id := "c-wp-Python-import-c-finish-singlephase-extension-L1913"
    pyFile := "Python/import.c"
    pyFns := ["finish_singlephase_extension"]
    statement := "finish_singlephase_extension satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:1913-1932"
    status := .proven
    prop := ``c_Python_import_c_finish_singlephase_extension_L1913_spec
    thm := some ``c_Python_import_c_finish_singlephase_extension_L1913_thm },
  { id := "c-wp-Python-import-c-import-find-extension-L2047"
    pyFile := "Python/import.c"
    pyFns := ["import_find_extension"]
    statement := "import_find_extension satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/import.c:2047-2082"
    status := .proven
    prop := ``c_Python_import_c_import_find_extension_L2047_spec
    thm := some ``c_Python_import_c_import_find_extension_L2047_thm },
  { id := "c-wp-Python-import-c-is-builtin-L2478"
    pyFile := "Python/import.c"
    pyFns := ["is_builtin"]
    statement := "is_builtin satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/import.c:2478-2491"
    status := .proven
    prop := ``c_Python_import_c_is_builtin_L2478_spec
    thm := some ``c_Python_import_c_is_builtin_L2478_thm },
  { id := "c-wp-Python-import-c-lookup-inittab-entry-L2494"
    pyFile := "Python/import.c"
    pyFns := ["lookup_inittab_entry"]
    statement := "lookup_inittab_entry satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/import.c:2494-2503"
    status := .proven
    prop := ``c_Python_import_c_lookup_inittab_entry_L2494_spec
    thm := some ``c_Python_import_c_lookup_inittab_entry_L2494_thm },
  { id := "c-wp-Python-import-c-PyImport-CreateModuleFromInitfunc-L2600"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_CreateModuleFromInitfunc"]
    statement := "PyImport_CreateModuleFromInitfunc satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:2600-2625"
    status := .proven
    prop := ``c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_spec
    thm := some ``c_Python_import_c_PyImport_CreateModuleFromInitfunc_L2600_thm },
  { id := "c-wp-Python-import-c-PyImport-AppendInittab-L2684"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_AppendInittab"]
    statement := "PyImport_AppendInittab satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/import.c:2684-2698"
    status := .proven
    prop := ``c_Python_import_c_PyImport_AppendInittab_L2684_spec
    thm := some ``c_Python_import_c_PyImport_AppendInittab_L2684_thm },
  { id := "c-wp-Python-import-c-init-builtin-modules-table-L2704"
    pyFile := "Python/import.c"
    pyFns := ["init_builtin_modules_table"]
    statement := "init_builtin_modules_table satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/import.c:2704-2719"
    status := .proven
    prop := ``c_Python_import_c_init_builtin_modules_table_L2704_spec
    thm := some ``c_Python_import_c_init_builtin_modules_table_L2704_thm },
  { id := "c-wp-Python-import-c-exec-code-in-module-L2883"
    pyFile := "Python/import.c"
    pyFns := ["exec_code_in_module"]
    statement := "exec_code_in_module satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:2883-2903"
    status := .proven
    prop := ``c_Python_import_c_exec_code_in_module_L2883_spec
    thm := some ``c_Python_import_c_exec_code_in_module_L2883_thm },
  { id := "c-wp-Python-import-c-update-code-filenames-L2939"
    pyFile := "Python/import.c"
    pyFns := ["update_code_filenames"]
    statement := "update_code_filenames satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/import.c:2939-2957"
    status := .proven
    prop := ``c_Python_import_c_update_code_filenames_L2939_spec
    thm := some ``c_Python_import_c_update_code_filenames_L2939_thm },
  { id := "c-wp-Python-import-c-resolve-module-alias-L2982"
    pyFile := "Python/import.c"
    pyFns := ["resolve_module_alias"]
    statement := "resolve_module_alias satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/import.c:2982-2998"
    status := .proven
    prop := ``c_Python_import_c_resolve_module_alias_L2982_spec
    thm := some ``c_Python_import_c_resolve_module_alias_L2982_thm },
  { id := "c-wp-Python-import-c-PyImport-InitDefaultImportFunc-L3619"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_InitDefaultImportFunc"]
    statement := "_PyImport_InitDefaultImportFunc satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/import.c:3619-3635"
    status := .proven
    prop := ``c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_spec
    thm := some ``c_Python_import_c__PyImport_InitDefaultImportFunc_L3619_thm },
  { id := "c-wp-Python-import-c-PyImport-ReloadModule-L4604"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ReloadModule"]
    statement := "PyImport_ReloadModule satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:4604-4622"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ReloadModule_L4604_spec
    thm := some ``c_Python_import_c_PyImport_ReloadModule_L4604_thm },
  { id := "c-wp-Python-import-c-PyImport-FiniCore-L4798"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_FiniCore"]
    statement := "_PyImport_FiniCore satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:4798-4815"
    status := .proven
    prop := ``c_Python_import_c__PyImport_FiniCore_L4798_spec
    thm := some ``c_Python_import_c__PyImport_FiniCore_L4798_thm },
  { id := "c-wp-Python-import-c-PyImport-FiniExternal-L4879"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_FiniExternal"]
    statement := "_PyImport_FiniExternal satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:4879-4893"
    status := .proven
    prop := ``c_Python_import_c__PyImport_FiniExternal_L4879_spec
    thm := some ``c_Python_import_c__PyImport_FiniExternal_L4879_thm },
  { id := "c-wp-Python-import-c-PyImport-SetLazyImportsFilter-L4931"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_SetLazyImportsFilter"]
    statement := "PyImport_SetLazyImportsFilter satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:4931-4951"
    status := .proven
    prop := ``c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_spec
    thm := some ``c_Python_import_c_PyImport_SetLazyImportsFilter_L4931_thm },
  { id := "c-wp-Python-import-c-imp-create-builtin-L5080"
    pyFile := "Python/import.c"
    pyFns := ["_imp_create_builtin"]
    statement := "_imp_create_builtin satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/import.c:5080-5107"
    status := .proven
    prop := ``c_Python_import_c__imp_create_builtin_L5080_spec
    thm := some ``c_Python_import_c__imp_create_builtin_L5080_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelend-find-L888"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelend_find"]
    statement := "_channelend_find satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:888-903"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelend_find_L888_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelend_find_L888_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelends-release-all-L1057"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelends_release_all"]
    statement := "_channelends_release_all satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_interpchannelsmodule.c:1057-1072"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelends_release_all_L1057_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelends-clear-interpreter-L1075"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channelends_clear_interpreter"]
    statement := "_channelends_clear_interpreter satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1075-1087"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channelends_clear_interpreter_L1075_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-free-L1137"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_free"]
    statement := "_channel_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:1137-1147"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_free_L1137_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_free_L1137_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-remove-L1212"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_remove"]
    statement := "_channel_remove satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1212-1229"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_remove_L1212_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_remove_L1212_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-release-interpreter-L1232"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_release_interpreter"]
    statement := "_channel_release_interpreter satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1232-1253"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_release_interpreter_L1232_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-release-all-L1256"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_release_all"]
    statement := "_channel_release_all satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:1256-1282"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_release_all_L1256_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_release_all_L1256_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channel-clear-interpreter-L1285"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["_channel_clear_interpreter"]
    statement := "_channel_clear_interpreter satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/_interpchannelsmodule.c:1285-1294"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_spec
    thm := some ``c_Modules__interpchannelsmodule_c__channel_clear_interpreter_L1285_thm }
]

end PyLean.CWP.CWave24a
