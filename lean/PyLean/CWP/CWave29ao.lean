import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29ao

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/import.c:2804-2854` (`PyImport_ExecCodeModuleWithPathnames`). -/
def c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_fn : CFunc :=
  { name := "PyImport_ExecCodeModuleWithPathnames"
    pyFile := "Python/import.c"
    lineStart := 2804
    lineEnd := 2854
    params := ["name", "co", "pathname", "cpathname"]
    body := (.seq (.assignLocal "m" (.int 0)) (.seq (.seq (.assignLocal "pathobj" (.int 0)) (.seq (.assignLocal "cpathobj" (.int 0)) (.assignLocal "external" (.int 0)))) (.seq (.callAssign "nameobj" "PyUnicode_FromString" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "cpathname") (.int 0)) (.seq (.callAssign "cpathobj" "PyUnicode_DecodeFSDefault" [(.var "cpathname")]) (.ifElse (.binop .eq (.var "cpathobj") (.int 0)) .nop .nop)) (.assignLocal "cpathobj" (.int 0))) (.seq (.ifElse (.binop .ne (.var "pathname") (.int 0)) (.seq (.callAssign "pathobj" "PyUnicode_DecodeFSDefault" [(.var "pathname")]) (.ifElse (.binop .eq (.var "pathobj") (.int 0)) .nop .nop)) (.ifElse (.binop .ne (.var "cpathobj") (.int 0)) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "no current interpreter")])) .nop) (.seq (.callAssign "external" "PyObject_GetAttrString" [(.field (.field (.var "interp") "imports") "importlib"), (.str "_bootstrap_external")]) (.seq (.ifElse (.binop .ne (.var "external") (.int 0)) (.seq (.callAssign "pathobj" "PyObject_CallMethodOneArg" [(.var "external"), (.unop .addr (.opaque "_Py_ID:_get_sourcefile" [])), (.var "cpathobj")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "external")]))) .nop) (.ifElse (.binop .eq (.var "pathobj") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop))))) (.assignLocal "pathobj" (.int 0)))) (.seq (.callAssign "m" "PyImport_ExecCodeModuleObject" [(.var "nameobj"), (.var "co"), (.var "pathobj"), (.var "cpathobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "pathobj")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "cpathobj")])) (.ret (.var "m")))))))))))) }

def c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (a_co : CVal) (a_pathname : CVal) (a_cpathname : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_fn [a_name, a_co, a_pathname, a_cpathname] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [a_name] h; let s_2 := defaultCEnv "PyUnicode_DecodeFSDefault" [a_cpathname] s_1.2; let s_3 := defaultCEnv "PyUnicode_DecodeFSDefault" [a_pathname] s_2.2; let s_4 := defaultCEnv "PyImport_ExecCodeModuleObject" [s_1.1, a_co, s_3.1, s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_cpathname (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_pathname (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_fn [a_name, a_co, a_pathname, a_cpathname] h = s_4.1)))

theorem c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_thm : c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_spec := by unfold c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_spec c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_fn; c_wp_loop

/-- Mirror of `Python/import.c:2906-2935` (`PyImport_ExecCodeModuleObject`). -/
def c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_fn : CFunc :=
  { name := "PyImport_ExecCodeModuleObject"
    pyFile := "Python/import.c"
    lineStart := 2906
    lineEnd := 2935
    params := ["name", "co", "pathname", "cpathname"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "d" "module_dict_for_exec" [(.var "tstate"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "d") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "pathname") (.int 0)) (.assignLocal "pathname" (.field (.var "co") "co_filename")) .nop) (.seq (.callAssign "external" "PyObject_GetAttrString" [(.field (.field (.field (.var "tstate") "interp") "imports") "importlib"), (.str "_bootstrap_external")]) (.seq (.ifElse (.binop .eq (.var "external") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "d")])) (.ret (.int 0))) .nop) (.seq (.callAssign "res" "PyObject_CallMethodObjArgs" [(.var "external"), (.unop .addr (.opaque "_Py_ID:_fix_up_module" [])), (.var "d"), (.var "name"), (.var "pathname"), (.var "cpathname"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "external")])) (.seq (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.callAssign "res" "exec_code_in_module" [(.var "tstate"), (.var "name"), (.var "d"), (.var "co")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "d")])) (.ret (.var "res")))))))))))) }

def c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal) (o_co : Nat) (a_pathname : CVal) (a_cpathname : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "module_dict_for_exec" [s_1.1, a_name] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_fn [a_name, (CVal.ptr o_co), a_pathname, a_cpathname] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "module_dict_for_exec" [s_1.1, a_name] s_1.2; let s_3 := defaultCEnv "PyObject_GetAttrString" [(fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 s_1.1 "interp") "imports") "importlib"), (CVal.str "_bootstrap_external")] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq a_pathname (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_fn [a_name, (CVal.ptr o_co), a_pathname, a_cpathname] h = (CVal.int 0))))

theorem c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_thm : c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_spec := by unfold c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_spec c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_fn; c_wp_loop

/-- Mirror of `Python/import.c:3017-3094` (`list_frozen_module_names`). -/
def c_Python_import_c_list_frozen_module_names_L3017_fn (fuel : Nat) : CFunc :=
  { name := "list_frozen_module_names"
    pyFile := "Python/import.c"
    lineStart := 3017
    lineEnd := 3094
    params := []
    body := (.seq (.callAssign "names" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "names") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "enabled" "use_frozen" []) (.seq (.seq (.assignLocal "p" (.var "_PyImport_FrozenBootstrap")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.field (.var "p") "name") (.int 0)) .nop .nop) (.seq (.callAssign "nameobj" "PyUnicode_FromString" [(.field (.var "p") "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyList_Append" [(.var "names"), (.var "nameobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.ifElse (.binop .ne (.var "res") (.int 0)) .nop .nop)))))) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.seq (.seq (.assignLocal "p" (.var "_PyImport_FrozenStdlib")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.field (.var "p") "name") (.int 0)) .nop .nop) (.ifElse (.var "enabled") (.seq (.callAssign "nameobj" "PyUnicode_FromString" [(.field (.var "p") "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyList_Append" [(.var "names"), (.var "nameobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.ifElse (.binop .ne (.var "res") (.int 0)) .nop .nop))))) .nop)) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.seq (.seq (.assignLocal "p" (.var "_PyImport_FrozenTest")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.field (.var "p") "name") (.int 0)) .nop .nop) (.ifElse (.var "enabled") (.seq (.callAssign "nameobj" "PyUnicode_FromString" [(.field (.var "p") "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyList_Append" [(.var "names"), (.var "nameobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.ifElse (.binop .ne (.var "res") (.int 0)) .nop .nop))))) .nop)) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.seq (.ifElse (.binop .ne (.var "PyImport_FrozenModules") (.int 0)) (.seq (.assignLocal "p" (.var "PyImport_FrozenModules")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.field (.var "p") "name") (.int 0)) .nop .nop) (.seq (.callAssign "nameobj" "PyUnicode_FromString" [(.field (.var "p") "name")]) (.seq (.ifElse (.binop .eq (.var "nameobj") (.int 0)) .nop .nop) (.seq (.callAssign "found" "PySequence_Contains" [(.var "names"), (.var "nameobj")]) (.ifElse (.binop .lt (.var "found") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.ifElse (.var "found") (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.seq (.callAssign "res" "PyList_Append" [(.var "names"), (.var "nameobj")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "nameobj")])) (.ifElse (.binop .ne (.var "res") (.int 0)) .nop .nop))))))))) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) .nop) (.seq (.ret (.var "names")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "names")])) (.ret (.int 0))))))))))) }

def c_Python_import_c_list_frozen_module_names_L3017_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "PyList_New" [(CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_list_frozen_module_names_L3017_fn (fuel + 2)) [] h = (CVal.int 0))))

theorem c_Python_import_c_list_frozen_module_names_L3017_thm : c_Python_import_c_list_frozen_module_names_L3017_spec := by unfold c_Python_import_c_list_frozen_module_names_L3017_spec c_Python_import_c_list_frozen_module_names_L3017_fn; c_wp_loop

/-- Mirror of `Python/import.c:3108-3139` (`set_frozen_error`). -/
def c_Python_import_c_set_frozen_error_L3108_fn : CFunc :=
  { name := "set_frozen_error"
    pyFile := "Python/import.c"
    lineStart := 3108
    lineEnd := 3139
    params := ["status", "modname"]
    body := (.seq (.assignLocal "err" (.int 0)) (.seq (.switch (.var "status") [(1, .nop), (3, (.assignLocal "err" (.str "Frozen modules are disabled and the frozen object named %R is not essential"))), (4, (.assignLocal "err" (.str "Excluded frozen object named %R"))), (5, (.assignLocal "err" (.str "Frozen object named %R is invalid"))), (0, .nop)] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) (.ifElse (.binop .ne (.var "err") (.int 0)) (.seq (.callAssign "msg" "PyUnicode_FromFormat" [(.var "err"), (.var "modname")]) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.exprStmt (.call "PyErr_SetImportError" [(.var "msg"), (.var "modname"), (.int 0)])) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "msg")]))))) .nop))) }

def c_Python_import_c_set_frozen_error_L3108_spec : Prop :=
  ∀ (h : CHeap) (i_status : Int) (a_modname : CVal),
    (i_status = 1 → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_import_c_set_frozen_error_L3108_fn [(CVal.int i_status), a_modname] h) = h)) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Excluded frozen object named %R"), a_modname] h; (i_status = 4 → ((evalBinOp .ne (CVal.str "Excluded frozen object named %R") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c_set_frozen_error_L3108_fn [(CVal.int i_status), a_modname] h).exc = none))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "Frozen object named %R is invalid"), a_modname] h; (i_status = 5 → ((evalBinOp .ne (CVal.str "Frozen object named %R is invalid") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c_set_frozen_error_L3108_fn [(CVal.int i_status), a_modname] h).exc = none)))

theorem c_Python_import_c_set_frozen_error_L3108_thm : c_Python_import_c_set_frozen_error_L3108_spec := by unfold c_Python_import_c_set_frozen_error_L3108_spec c_Python_import_c_set_frozen_error_L3108_fn; c_wp_loop

/-- Mirror of `Python/import.c:3142-3187` (`look_up_frozen`). -/
def c_Python_import_c_look_up_frozen_L3142_fn (fuel : Nat) : CFunc :=
  { name := "look_up_frozen"
    pyFile := "Python/import.c"
    lineStart := 3142
    lineEnd := 3187
    params := ["name"]
    body := (.seq (.seq (.assignLocal "p" (.var "_PyImport_FrozenBootstrap")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.field (.var "p") "name") (.int 0)) .nop .nop) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.field (.var "p") "name")]) (.int 0)) (.ret (.var "p")) .nop)) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.seq (.ifElse (.binop .ne (.var "PyImport_FrozenModules") (.int 0)) (.seq (.assignLocal "p" (.var "PyImport_FrozenModules")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.field (.var "p") "name") (.int 0)) .nop .nop) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.field (.var "p") "name")]) (.int 0)) (.ret (.var "p")) .nop)) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) .nop) (.seq (.ifElse (.call "use_frozen" []) (.seq (.seq (.assignLocal "p" (.var "_PyImport_FrozenStdlib")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.field (.var "p") "name") (.int 0)) .nop .nop) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.field (.var "p") "name")]) (.int 0)) (.ret (.var "p")) .nop)) (.assignLocal "p" (.binop .add (.var "p") (.int 1)))))) (.seq (.assignLocal "p" (.var "_PyImport_FrozenTest")) (.whileLoop fuel (.bool true) (.seq (.seq (.ifElse (.binop .eq (.field (.var "p") "name") (.int 0)) .nop .nop) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.field (.var "p") "name")]) (.int 0)) (.ret (.var "p")) .nop)) (.assignLocal "p" (.binop .add (.var "p") (.int 1))))))) .nop) (.ret (.int 0))))) }

def c_Python_import_c_look_up_frozen_L3142_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_name : CVal),
    (let s_1 := defaultCEnv "strcmp" [a_name, (fieldVal h CVal.null "name")] h; (((CVal.bool true)).truthy = true → ((evalBinOp .eq (fieldVal h CVal.null "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_look_up_frozen_L3142_fn (fuel + 2)) [a_name] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "strcmp" [a_name, (fieldVal h CVal.null "name")] h; (((CVal.bool true)).truthy = true → ((evalBinOp .eq (fieldVal h CVal.null "name") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_look_up_frozen_L3142_fn (fuel + 2)) [a_name] h = CVal.null)))

theorem c_Python_import_c_look_up_frozen_L3142_thm : c_Python_import_c_look_up_frozen_L3142_spec := by unfold c_Python_import_c_look_up_frozen_L3142_spec c_Python_import_c_look_up_frozen_L3142_fn; c_wp_loop

/-- Mirror of `Python/import.c:3199-3245` (`find_frozen`). -/
def c_Python_import_c_find_frozen_L3199_fn : CFunc :=
  { name := "find_frozen"
    pyFile := "Python/import.c"
    lineStart := 3199
    lineEnd := 3245
    params := ["nameobj", "info"]
    body := (.seq (.ifElse (.binop .ne (.var "info") (.int 0)) (.exprStmt (.call "memset" [(.var "info"), (.int 0), (.opaque "sizeof_" [])])) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "nameobj") (.int 0)) (.binop .eq (.var "nameobj") (.unop .addr (.opaque "Py_None" [])))) (.ret (.int 1)) .nop) (.seq (.callAssign "name" "_PyUnicode_AsUTF8NoNUL" [(.var "nameobj")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 1))) .nop) (.seq (.callAssign "p" "look_up_frozen" [(.var "name")]) (.seq (.ifElse (.binop .eq (.var "p") (.int 0)) (.ret (.int 2)) .nop) (.seq (.ifElse (.binop .ne (.var "info") (.int 0)) (.seq (.assignField (.var "info") "nameobj" (.var "nameobj")) (.seq (.assignField (.var "info") "data" (.field (.var "p") "code")) (.seq (.assignField (.var "info") "size" (.field (.var "p") "size")) (.seq (.assignField (.var "info") "is_package" (.field (.var "p") "is_package")) (.seq (.ifElse (.binop .lt (.field (.var "p") "size") (.int 0)) (.seq (.assignField (.var "info") "size" (.unop .neg (.field (.var "p") "size"))) (.assignField (.var "info") "is_package" (.int 1))) .nop) (.seq (.assignField (.var "info") "origname" (.var "name")) (.assignField (.var "info") "is_alias" (.call "resolve_module_alias" [(.var "name"), (.var "_PyImport_FrozenAliases"), (.unop .addr (.field (.var "info") "origname"))])))))))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "p") "code") (.int 0)) (.ret (.int 4)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.index (.field (.var "p") "code") (.int 0)) (.int 0)) (.binop .eq (.field (.var "p") "size") (.int 0))) (.ret (.int 5)) .nop) (.ret (.int 0))))))))))) }

def c_Python_import_c_find_frozen_L3199_spec : Prop :=
  ∀ (h : CHeap) (a_nameobj : CVal) (o_info : Nat),
    (((evalBinOp .ne (CVal.ptr o_info) (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .eq a_nameobj (CVal.int 0)) (evalBinOp .eq a_nameobj (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Python_import_c_find_frozen_L3199_fn [a_nameobj, (CVal.ptr o_info)] h = (CVal.int 1))) ∧
    (((evalBinOp .ne (CVal.ptr o_info) (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq a_nameobj (CVal.int 0)) (evalBinOp .eq a_nameobj (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → (callCFuncRet c_Python_import_c_find_frozen_L3199_fn [a_nameobj, (CVal.ptr o_info)] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_nameobj] h; (((evalBinOp .ne (CVal.ptr o_info) (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq a_nameobj (CVal.int 0)) (evalBinOp .eq a_nameobj (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_import_c_find_frozen_L3199_fn [a_nameobj, (CVal.ptr o_info)] h).exc = none ∧ callCFuncRet c_Python_import_c_find_frozen_L3199_fn [a_nameobj, (CVal.ptr o_info)] h = (CVal.int 1))))

theorem c_Python_import_c_find_frozen_L3199_thm : c_Python_import_c_find_frozen_L3199_spec := by unfold c_Python_import_c_find_frozen_L3199_spec c_Python_import_c_find_frozen_L3199_fn; c_wp_loop

/-- Mirror of `Python/import.c:3275-3348` (`PyImport_ImportFrozenModuleObject`). -/
def c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_fn : CFunc :=
  { name := "PyImport_ImportFrozenModuleObject"
    pyFile := "Python/import.c"
    lineStart := 3275
    lineEnd := 3348
    params := ["name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "d" (.int 0)) (.seq (.callAssign "status" "find_frozen" [(.var "name"), (.unop .addr (.var "info"))]) (.seq (.ifElse (.binop .or (.binop .eq (.var "status") (.int 2)) (.binop .eq (.var "status") (.int 3))) (.ret (.int 0)) (.ifElse (.binop .eq (.var "status") (.int 1)) (.ret (.int 0)) (.ifElse (.binop .ne (.var "status") (.int 0)) (.seq (.exprStmt (.call "set_frozen_error" [(.var "status"), (.var "name")])) (.ret (.unop .neg (.int 1)))) .nop))) (.seq (.callAssign "co" "unmarshal_frozen_code" [(.field (.var "tstate") "interp"), (.unop .addr (.var "info"))]) (.seq (.ifElse (.binop .eq (.var "co") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.field (.var "info") "is_package") (.seq (.callAssign "m" "import_add_module" [(.var "tstate"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) .nop .nop) (.seq (.callAssign "d" "PyModule_GetDict" [(.var "m")]) (.seq (.callAssign "l" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "l") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "m")])) .nop) (.seq (.callAssign "err" "PyDict_SetItemString" [(.var "d"), (.str "__path__"), (.var "l")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "l")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "m")])) (.ifElse (.binop .ne (.var "err") (.int 0)) .nop .nop))))))))) .nop) (.seq (.callAssign "d" "module_dict_for_exec" [(.var "tstate"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "d") (.int 0)) .nop .nop) (.seq (.callAssign "m" "exec_code_in_module" [(.var "tstate"), (.var "name"), (.var "d"), (.var "co")]) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "m")])) (.seq (.ifElse (.field (.var "info") "origname") (.seq (.callAssign "origname" "PyUnicode_FromString" [(.field (.var "info") "origname")]) (.ifElse (.binop .eq (.var "origname") (.int 0)) .nop .nop)) (.callAssign "origname" "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) (.seq (.callAssign "err" "PyDict_SetItemString" [(.var "d"), (.str "__origname__"), (.var "origname")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "origname")])) (.seq (.ifElse (.binop .ne (.var "err") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "d")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "co")])) (.seq (.ret (.int 1)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "d")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "co")])) (.ret (.unop .neg (.int 1)))))))))))))))))))))))) }

def c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "find_frozen" [a_name, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 2)) (evalBinOp .eq s_2.1 (CVal.int 3)))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_fn [a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "find_frozen" [a_name, (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .or (evalBinOp .eq s_2.1 (CVal.int 2)) (evalBinOp .eq s_2.1 (CVal.int 3)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 1))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_fn [a_name] h = (CVal.int 0))))

theorem c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_thm : c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_spec := by unfold c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_spec c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_fn; c_wp_loop

/-- Mirror of `Python/import.c:3373-3413` (`bootstrap_imp`). -/
def c_Python_import_c_bootstrap_imp_L3373_fn : CFunc :=
  { name := "bootstrap_imp"
    pyFile := "Python/import.c"
    lineStart := 3373
    lineEnd := 3413
    params := ["tstate"]
    body := (.seq (.callAssign "name" "PyUnicode_FromString" [(.str "_imp")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "attrs" "Py_BuildValue" [(.str "{sO}"), (.str "name"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "attrs") (.int 0)) .nop .nop) (.seq (.callAssign "spec" "_PyNamespace_New" [(.var "attrs")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrs")])) (.seq (.ifElse (.binop .eq (.var "spec") (.int 0)) .nop .nop) (.seq (.callAssign "mod" "create_builtin" [(.var "tstate"), (.var "name"), (.var "spec"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "name"))])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "spec")])) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "mod") (.unop .addr (.opaque "Py_None" [])))])) (.seq (.ifElse (.binop .lt (.call "exec_builtin_or_dynamic" [(.var "mod")]) (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) .nop) (.seq (.ret (.var "mod")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "name")])) (.ret (.int 0))))))))))))))))) }

def c_Python_import_c_bootstrap_imp_L3373_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "_imp")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_bootstrap_imp_L3373_fn [a_tstate] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "_imp")] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "{sO}"), (CVal.str "name"), s_1.1] s_1.2; let s_3 := defaultCEnv "_PyNamespace_New" [s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "create_builtin" [a_tstate, s_1.1, s_3.1, (CVal.int 0)] s_4.2; let s_6 := defaultCEnv "__cwp_Py_DECREF" [s_3.1] s_5.2; let s_7 := defaultCEnv "exec_builtin_or_dynamic" [s_5.1] s_6.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_7.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_bootstrap_imp_L3373_fn [a_tstate] h = s_5.1)))

theorem c_Python_import_c_bootstrap_imp_L3373_thm : c_Python_import_c_bootstrap_imp_L3373_spec := by unfold c_Python_import_c_bootstrap_imp_L3373_spec c_Python_import_c_bootstrap_imp_L3373_fn; c_wp_loop

/-- Mirror of `Python/import.c:3427-3472` (`init_importlib`). -/
def c_Python_import_c_init_importlib_L3427_fn : CFunc :=
  { name := "init_importlib"
    pyFile := "Python/import.c"
    lineStart := 3427
    lineEnd := 3472
    params := ["tstate", "sysmod"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.assignLocal "verbose" (.field (.call "_PyInterpreterState_GetConfig" [(.var "interp")]) "verbose")) (.seq (.ifElse (.var "verbose") (.exprStmt (.call "PySys_FormatStderr" [(.str "import _frozen_importlib # frozen\\n")])) .nop) (.seq (.ifElse (.binop .le (.call "PyImport_ImportFrozenModule" [(.str "_frozen_importlib")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "importlib" "PyImport_AddModuleRef" [(.str "_frozen_importlib")]) (.seq (.ifElse (.binop .eq (.var "importlib") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.field (.var "interp") "imports") "importlib" (.var "importlib")) (.seq (.ifElse (.var "verbose") (.exprStmt (.call "PySys_FormatStderr" [(.str "import _imp # builtin\\n")])) .nop) (.seq (.callAssign "imp_mod" "bootstrap_imp" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "imp_mod") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyImport_SetModuleString" [(.str "_imp"), (.var "imp_mod")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "imp_mod")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "value" "PyObject_CallMethod" [(.var "importlib"), (.str "_install"), (.str "OO"), (.var "sysmod"), (.var "imp_mod")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "imp_mod")])) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.ret (.int 0))))))))))))))))))) }

def c_Python_import_c_init_importlib_L3427_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_sysmod : CVal),
    (let s_1 := defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [(s_1.2.fields o_tstate "interp")] s_1.2; let s_3 := defaultCEnv "PySys_FormatStderr" [(CVal.str "import _frozen_importlib # frozen\\n")] s_2.2; let s_4 := defaultCEnv "PyImport_ImportFrozenModule" [(CVal.str "_frozen_importlib")] s_3.2; (((fieldVal s_2.2 s_2.1 "verbose")).truthy = true → ((evalBinOp .le s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_init_importlib_L3427_fn [(CVal.ptr o_tstate), a_sysmod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [(s_1.2.fields o_tstate "interp")] s_1.2; let s_3 := defaultCEnv "PySys_FormatStderr" [(CVal.str "import _frozen_importlib # frozen\\n")] s_2.2; let s_4 := defaultCEnv "PyImport_ImportFrozenModule" [(CVal.str "_frozen_importlib")] s_3.2; let s_5 := defaultCEnv "PyImport_AddModuleRef" [(CVal.str "_frozen_importlib")] s_4.2; (((fieldVal s_2.2 s_2.1 "verbose")).truthy = true → ((evalBinOp .le s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_init_importlib_L3427_fn [(CVal.ptr o_tstate), a_sysmod] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_import_c_init_importlib_L3427_thm : c_Python_import_c_init_importlib_L3427_spec := by unfold c_Python_import_c_init_importlib_L3427_spec c_Python_import_c_init_importlib_L3427_fn; c_wp_loop

/-- Mirror of `Python/import.c:3543-3592` (`get_path_importer`). -/
def c_Python_import_c_get_path_importer_L3543_fn (fuel : Nat) : CFunc :=
  { name := "get_path_importer"
    pyFile := "Python/import.c"
    lineStart := 3543
    lineEnd := 3592
    params := ["tstate", "path_importer_cache", "path_hooks", "p"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "path_hooks")]), (.binop .shl (.int 1) (.int 25))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "sys.path_hooks is not a list")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "path_importer_cache")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "sys.path_importer_cache is not a dict")])) (.ret (.int 0))) .nop) (.seq (.callAssign "nhooks" "PyList_Size" [(.var "path_hooks")]) (.seq (.ifElse (.binop .lt (.var "nhooks") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_GetItemRef" [(.var "path_importer_cache"), (.var "p"), (.unop .addr (.var "importer"))]) (.int 0)) (.ret (.var "importer")) .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.var "path_importer_cache"), (.var "p"), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.var "nhooks")) (.seq (.seq (.callAssign "hook" "PyList_GetItem" [(.var "path_hooks"), (.var "j")]) (.seq (.ifElse (.binop .eq (.var "hook") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "importer" "PyObject_CallOneArg" [(.var "hook"), (.var "p")]) (.seq (.ifElse (.binop .ne (.var "importer") (.int 0)) .nop .nop) (.seq (.ifElse (.unop .not (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "PyExc_ImportError")])) (.ret (.int 0)) .nop) (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")]))))))) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) (.seq (.ifElse (.binop .eq (.var "importer") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "path_importer_cache"), (.var "p"), (.var "importer")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "importer")])) (.ret (.int 0))) .nop) (.ret (.var "importer"))))))))))) }

def c_Python_import_c_get_path_importer_L3543_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (o_path_importer_cache : Nat) (o_path_hooks : Nat) (a_p : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_path_hooks "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 25))] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap (c_Python_import_c_get_path_importer_L3543_fn (fuel + 2)) [a_tstate, (CVal.ptr o_path_importer_cache), (CVal.ptr o_path_hooks), a_p] h).exc.isSome = true ∧ callCFuncRet (c_Python_import_c_get_path_importer_L3543_fn (fuel + 2)) [a_tstate, (CVal.ptr o_path_importer_cache), (CVal.ptr o_path_hooks), a_p] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_path_hooks "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 25))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_path_importer_cache "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap (c_Python_import_c_get_path_importer_L3543_fn (fuel + 2)) [a_tstate, (CVal.ptr o_path_importer_cache), (CVal.ptr o_path_hooks), a_p] h).exc.isSome = true ∧ callCFuncRet (c_Python_import_c_get_path_importer_L3543_fn (fuel + 2)) [a_tstate, (CVal.ptr o_path_importer_cache), (CVal.ptr o_path_hooks), a_p] h = (CVal.int 0))))

theorem c_Python_import_c_get_path_importer_L3543_thm : c_Python_import_c_get_path_importer_L3543_spec := by unfold c_Python_import_c_get_path_importer_L3543_spec c_Python_import_c_get_path_importer_L3543_fn; c_wp_loop

/-- Mirror of `Python/import.c:3913-3971` (`import_find_and_load_with_name`). -/
def c_Python_import_c_import_find_and_load_with_name_L3913_fn : CFunc :=
  { name := "import_find_and_load_with_name"
    pyFile := "Python/import.c"
    lineStart := 3913
    lineEnd := 3971
    params := ["tstate", "abs_name", "find_and_load", "not_found"]
    body := (.seq (.assignLocal "mod" (.int 0)) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.assignLocal "import_time" (.field (.call "_PyInterpreterState_GetConfig" [(.var "interp")]) "import_time")) (.seq (.seq (.assignLocal "t1" (.int 0)) (.assignLocal "accumulated_copy" (.field (.field (.field (.var "interp") "imports") "find_and_load") "accumulated"))) (.seq (.ifElse (.var "import_time") (.seq (.ifElse (.field (.field (.field (.var "interp") "imports") "find_and_load") "header") (.seq (.exprStmt (.call "fputs" [(.str "import time: self [us] | cumulative | imported package\\n"), (.var "stderr")])) (.assignField (.field (.field (.var "interp") "imports") "find_and_load") "header" (.int 0))) .nop) (.seq (.assignField (.field (.field (.var "interp") "imports") "find_and_load") "import_level" (.binop .add (.field (.field (.field (.var "interp") "imports") "find_and_load") "import_level") (.int 1))) (.seq (.exprStmt (.call "PyTime_PerfCounterRaw" [(.unop .addr (.var "t1"))])) (.assignField (.field (.field (.var "interp") "imports") "find_and_load") "accumulated" (.int 0))))) .nop) (.seq (.ifElse (.call "PyDTrace_IMPORT_FIND_LOAD_START_ENABLED" []) (.exprStmt (.call "PyDTrace_IMPORT_FIND_LOAD_START" [(.call "PyUnicode_AsUTF8" [(.var "abs_name")])])) .nop) (.seq (.callAssign "mod" "PyObject_CallMethodObjArgs" [(.field (.field (.var "interp") "imports") "importlib"), (.var "find_and_load"), (.var "abs_name"), (.field (.field (.var "interp") "imports") "import_func"), (.int 0)]) (.seq (.ifElse (.call "PyDTrace_IMPORT_FIND_LOAD_DONE_ENABLED" []) (.seq (.assignLocal "found" (.binop .and (.binop .ne (.var "mod") (.int 0)) (.binop .ne (.var "mod") (.var "not_found")))) (.exprStmt (.call "PyDTrace_IMPORT_FIND_LOAD_DONE" [(.call "PyUnicode_AsUTF8" [(.var "abs_name")]), (.var "found")]))) .nop) (.seq (.ifElse (.var "import_time") (.seq (.exprStmt (.call "PyTime_PerfCounterRaw" [(.unop .addr (.var "t2"))])) (.seq (.assignLocal "cum" (.binop .sub (.var "t2") (.var "t1"))) (.seq (.assignField (.field (.field (.var "interp") "imports") "find_and_load") "import_level" (.binop .sub (.field (.field (.field (.var "interp") "imports") "find_and_load") "import_level") (.int 1))) (.seq (.callAssign "encoded_name" "get_importtime_name" [(.var "abs_name")]) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "import time: %9ld | %10ld | %*s%s\\n"), (.call "_PyTime_AsMicroseconds" [(.binop .sub (.var "cum") (.field (.field (.field (.var "interp") "imports") "find_and_load") "accumulated")), (.int 1)]), (.call "_PyTime_AsMicroseconds" [(.var "cum"), (.int 1)]), (.binop .mul (.field (.field (.field (.var "interp") "imports") "find_and_load") "import_level") (.int 2)), (.str ""), (.ite (.binop .ne (.var "encoded_name") (.int 0)) (.call "__cwp_PyBytes_AS_STRING" [(.var "encoded_name")]) (.str "?"))])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "encoded_name")])) (.assignField (.field (.field (.var "interp") "imports") "find_and_load") "accumulated" (.binop .add (.var "accumulated_copy") (.var "cum"))))))))) .nop) (.ret (.var "mod"))))))))))) }

def c_Python_import_c_import_find_and_load_with_name_L3913_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_abs_name : CVal) (a_find_and_load : CVal) (a_not_found : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "PyTime_PerfCounterRaw" [(evalUnOp .addr (CVal.int 0))] (setFieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (h.fields o_tstate "interp") "imports") "find_and_load") "import_level" (evalBinOp .add (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (h.fields o_tstate "interp") "imports") "find_and_load") "import_level") (CVal.int 1))); let s_3 := defaultCEnv "PyDTrace_IMPORT_FIND_LOAD_START_ENABLED" [] (setFieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 (h.fields o_tstate "interp") "imports") "find_and_load") "accumulated" (CVal.int 0)); let s_4 := defaultCEnv "PyObject_CallMethodObjArgs" [(fieldVal s_3.2 (fieldVal s_3.2 (h.fields o_tstate "interp") "imports") "importlib"), a_find_and_load, a_abs_name, (fieldVal s_3.2 (fieldVal s_3.2 (h.fields o_tstate "interp") "imports") "import_func"), (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "PyDTrace_IMPORT_FIND_LOAD_DONE_ENABLED" [] s_4.2; (((fieldVal s_1.2 s_1.1 "import_time")).truthy = true → ((fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (h.fields o_tstate "interp") "imports") "find_and_load") "header")).truthy = false → (s_3.1).truthy = false → (s_5.1).truthy = true → ((fieldVal s_1.2 s_1.1 "import_time")).truthy = true → (callCFuncRet c_Python_import_c_import_find_and_load_with_name_L3913_fn [(CVal.ptr o_tstate), a_abs_name, a_find_and_load, a_not_found] h = s_4.1)))

theorem c_Python_import_c_import_find_and_load_with_name_L3913_thm : c_Python_import_c_import_find_and_load_with_name_L3913_spec := by unfold c_Python_import_c_import_find_and_load_with_name_L3913_spec c_Python_import_c_import_find_and_load_with_name_L3913_fn; c_wp_loop

/-- Mirror of `Python/import.c:4162-4199` (`lazy_modules_add`). -/
def c_Python_import_c_lazy_modules_add_L4162_fn : CFunc :=
  { name := "lazy_modules_add"
    pyFile := "Python/import.c"
    lineStart := 4162
    lineEnd := 4199
    params := ["tstate", "name", "existing_mod_p"]
    body := (.seq (.callAssign "mod" "import_get_module" [(.var "tstate"), (.var "name")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "mod") (.int 0)) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "loaded" (.binop .and (.binop .ne (.var "mod") (.int 0)) (.binop .ne (.var "mod") (.unop .addr (.opaque "Py_None" []))))) (.seq (.ifElse (.binop .and (.var "loaded") (.call "__cwp_PyObject_TypeCheck" [(.var "mod"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.call "_PyModule_GetDict" [(.var "mod")]), (.unop .addr (.opaque "_Py_ID:__spec__" [])), (.unop .addr (.var "spec"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "loaded" (.binop .or (.binop .eq (.var "spec") (.int 0)) (.binop .eq (.var "spec") (.unop .addr (.opaque "Py_None" []))))) (.seq (.ifElse (.unop .not (.var "loaded")) (.seq (.assignLocal "initializing" (.int 0)) (.seq (.ifElse (.binop .and (.binop .band (.field (.call "__cwp_Py_TYPE" [(.var "spec")]) "tp_flags") (.binop .shl (.int 1) (.int 2))) (.call "_PyObject_TryGetInstanceAttribute" [(.var "spec"), (.unop .addr (.opaque "_Py_ID:_initializing" [])), (.unop .addr (.var "initializing"))])) (.assignLocal "loaded" (.binop .or (.binop .eq (.var "initializing") (.int 0)) (.binop .eq (.var "initializing") (.unop .addr (.bool false))))) .nop) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "initializing")])))) .nop) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "spec")]))))) .nop) (.seq (.ifElse (.binop .ne (.var "existing_mod_p") (.int 0)) (.exprStmt (.var "mod")) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "mod")]))) (.seq (.ifElse (.binop .or (.var "loaded") (.binop .eq (.field (.field (.field (.var "tstate") "interp") "imports") "lazy_modules") (.int 0))) (.ret (.int 0)) .nop) (.ret (.call "PySet_Add" [(.field (.field (.field (.var "tstate") "interp") "imports") "lazy_modules"), (.var "name")])))))))) }

def c_Python_import_c_lazy_modules_add_L4162_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_name : CVal) (a_existing_mod_p : CVal),
    (let s_1 := defaultCEnv "import_get_module" [(CVal.ptr o_tstate), a_name] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet c_Python_import_c_lazy_modules_add_L4162_fn [(CVal.ptr o_tstate), a_name, a_existing_mod_p] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "import_get_module" [(CVal.ptr o_tstate), a_name] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "__cwp_PyObject_TypeCheck" [s_1.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PyModule_GetDict" [s_1.1] s_3.2; let s_5 := defaultCEnv "PyDict_GetItemRef" [s_4.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__spec__" [])), (evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .and (evalBinOp .eq s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) (evalBinOp .ne s_1.1 (evalUnOp .addr (CVal.opaque "Py_None" [])))) s_3.1)).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_lazy_modules_add_L4162_fn [(CVal.ptr o_tstate), a_name, a_existing_mod_p] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_import_c_lazy_modules_add_L4162_thm : c_Python_import_c_lazy_modules_add_L4162_spec := by unfold c_Python_import_c_lazy_modules_add_L4162_spec c_Python_import_c_lazy_modules_add_L4162_fn; c_wp_loop

/-- Mirror of `Python/import.c:4228-4273` (`register_lazy_on_parent`). -/
def c_Python_import_c_register_lazy_on_parent_L4228_fn (fuel : Nat) : CFunc :=
  { name := "register_lazy_on_parent"
    pyFile := "Python/import.c"
    lineStart := 4228
    lineEnd := 4273
    params := ["tstate", "name", "source"]
    body := (.seq (.assignLocal "pending" (.field (.field (.field (.var "tstate") "interp") "imports") "lazy_pending_submodules")) (.seq (.ifElse (.binop .eq (.var "pending") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "end" "__cwp_PyUnicode_GET_LENGTH" [(.var "name")]) (.whileLoop fuel (.int 1) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.int 0), (.var "end"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .lt (.var "dot") (.int 0)) (.ret (.ite (.binop .eq (.var "dot") (.unop .neg (.int 1))) (.int 0) (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "parent" "PyUnicode_Substring" [(.var "name"), (.int 0), (.var "dot")]) (.seq (.ifElse (.binop .eq (.var "parent") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "child" "PyUnicode_Substring" [(.var "name"), (.binop .add (.var "dot") (.int 1)), (.var "end")]) (.seq (.ifElse (.binop .eq (.var "child") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "parent")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "submodules" "ensure_lazy_pending_submodules" [(.var "pending"), (.var "parent")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "parent")])) (.seq (.callAssign "fullname" "PyUnicode_Substring" [(.var "name"), (.int 0), (.var "end")]) (.seq (.assignLocal "cached" (.ite (.binop .eq (.var "fullname") (.int 0)) (.int 0) (.call "import_get_module" [(.var "tstate"), (.var "fullname")]))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "fullname")])) (.seq (.assignLocal "value" (.ite (.binop .and (.binop .ne (.var "cached") (.int 0)) (.binop .ne (.var "cached") (.unop .addr (.opaque "Py_None" [])))) (.unop .addr (.opaque "Py_None" [])) (.var "source"))) (.seq (.assignLocal "err" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .and (.binop .ne (.var "submodules") (.int 0)) (.unop .not (.call "PyErr_Occurred" []))) (.assignLocal "err" (.ite (.binop .eq (.var "source") (.unop .addr (.opaque "Py_None" []))) (.call "PyDict_SetDefaultRef" [(.var "submodules"), (.var "child"), (.var "value"), (.int 0)]) (.call "PyDict_SetItem" [(.var "submodules"), (.var "child"), (.var "value")]))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "cached")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "child")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "submodules")])) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "end" (.var "dot")))))))))))))))))))))))) }

def c_Python_import_c_register_lazy_on_parent_L4228_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_tstate : Nat) (a_name : CVal) (a_source : CVal),
    (((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "lazy_pending_submodules") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_register_lazy_on_parent_L4228_fn (fuel + 2)) [(CVal.ptr o_tstate), a_name, a_source] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [a_name] h; let s_2 := defaultCEnv "PyUnicode_FindChar" [a_name, (CVal.int 46), (CVal.int 0), s_1.1, (evalUnOp .neg (CVal.int 1))] s_1.2; (((evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "lazy_pending_submodules") (CVal.int 0))).truthy = false → ((CVal.int 1)).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c_register_lazy_on_parent_L4228_fn (fuel + 2)) [(CVal.ptr o_tstate), a_name, a_source] h = (if ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy then ((CVal.int 0), s_2.2) else ((evalUnOp .neg (CVal.int 1)), s_2.2)).1)))

theorem c_Python_import_c_register_lazy_on_parent_L4228_thm : c_Python_import_c_register_lazy_on_parent_L4228_spec := by unfold c_Python_import_c_register_lazy_on_parent_L4228_spec c_Python_import_c_register_lazy_on_parent_L4228_fn; c_wp_loop

/-- Mirror of `Python/import.c:4276-4300` (`register_from_lazy_on_parent`). -/
def c_Python_import_c_register_from_lazy_on_parent_L4276_fn : CFunc :=
  { name := "register_from_lazy_on_parent"
    pyFile := "Python/import.c"
    lineStart := 4276
    lineEnd := 4300
    params := ["tstate", "existing_module", "abs_name", "from"]
    body := (.seq (.assignLocal "rc" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "existing_module") (.int 0)) (.call "__cwp_PyObject_TypeCheck" [(.var "existing_module"), (.unop .addr (.var "PyModule_Type"))])) (.seq (.callAssign "rc" "PyDict_Contains" [(.call "_PyModule_GetDict" [(.var "existing_module")]), (.var "from")]) (.ifElse (.binop .ne (.var "rc") (.int 0)) (.ret (.ite (.binop .lt (.var "rc") (.int 0)) (.unop .neg (.int 1)) (.int 0))) .nop)) .nop) (.seq (.callAssign "fromname" "PyUnicode_FromFormat" [(.str "%U.%U"), (.var "abs_name"), (.var "from")]) (.seq (.ifElse (.binop .eq (.var "fromname") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "rc" "lazy_modules_add" [(.var "tstate"), (.var "fromname"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "rc") (.int 0)) (.callAssign "rc" "register_lazy_on_parent" [(.var "tstate"), (.var "fromname"), (.unop .addr (.opaque "Py_None" []))]) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fromname")])) (.ret (.var "rc"))))))))) }

def c_Python_import_c_register_from_lazy_on_parent_L4276_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_existing_module : Nat) (a_abs_name : CVal) (a_from : CVal),
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_existing_module), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%U.%U"), a_abs_name, a_from] s_1.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_existing_module) (CVal.int 0)) s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_register_from_lazy_on_parent_L4276_fn [a_tstate, (CVal.ptr o_existing_module), a_abs_name, a_from] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_existing_module), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%U.%U"), a_abs_name, a_from] s_1.2; let s_3 := defaultCEnv "lazy_modules_add" [a_tstate, s_2.1, (CVal.int 0)] s_2.2; (((evalBinOp .and (evalBinOp .ne (CVal.ptr o_existing_module) (CVal.int 0)) s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_import_c_register_from_lazy_on_parent_L4276_fn [a_tstate, (CVal.ptr o_existing_module), a_abs_name, a_from] h = s_3.1)))

theorem c_Python_import_c_register_from_lazy_on_parent_L4276_thm : c_Python_import_c_register_from_lazy_on_parent_L4276_spec := by unfold c_Python_import_c_register_from_lazy_on_parent_L4276_spec c_Python_import_c_register_from_lazy_on_parent_L4276_fn; c_wp_loop

/-- Mirror of `Python/import.c:4305-4371` (`_PyImport_ClearLazySubmodule`). -/
def c_Python_import_c__PyImport_ClearLazySubmodule_L4305_fn : CFunc :=
  { name := "_PyImport_ClearLazySubmodule"
    pyFile := "Python/import.c"
    lineStart := 4305
    lineEnd := 4371
    params := ["tstate", "name", "bind"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.field (.field (.field (.var "tstate") "interp") "imports") "lazy_pending_submodules") (.int 0)) (.binop .eq (.call "__cwp_PyDict_GET_SIZE" [(.field (.field (.field (.var "tstate") "interp") "imports") "lazy_pending_submodules")]) (.int 0))) (.ret (.int 0)) .nop) (.seq (.callAssign "end" "__cwp_PyUnicode_GET_LENGTH" [(.var "name")]) (.seq (.callAssign "dot" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.int 0), (.var "end"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .lt (.var "dot") (.int 0)) (.ret (.ite (.binop .eq (.var "dot") (.unop .neg (.int 2))) (.unop .neg (.int 1)) (.int 0))) .nop) (.seq (.callAssign "parent" "PyUnicode_Substring" [(.var "name"), (.int 0), (.var "dot")]) (.seq (.callAssign "child" "PyUnicode_Substring" [(.var "name"), (.binop .add (.var "dot") (.int 1)), (.var "end")]) (.seq (.assignLocal "pending" (.int 0)) (.seq (.assignLocal "rc" (.unop .neg (.int 1))) (.seq (.ifElse (.binop .and (.binop .ne (.var "parent") (.int 0)) (.binop .ne (.var "child") (.int 0))) (.seq (.callAssign "rc" "PyDict_GetItemRef" [(.field (.field (.field (.var "tstate") "interp") "imports") "lazy_pending_submodules"), (.var "parent"), (.unop .addr (.var "pending"))]) (.seq (.ifElse (.binop .gt (.var "rc") (.int 0)) (.callAssign "rc" "PyDict_Contains" [(.var "pending"), (.var "child")]) .nop) (.ifElse (.binop .gt (.var "rc") (.int 0)) (.seq (.seq (.callAssign "loaded" "import_get_module" [(.var "tstate"), (.var "name")]) (.assignLocal "loaded_spec" (.int 0))) (.seq (.assignLocal "loading" (.ite (.binop .eq (.var "loaded") (.int 0)) (.ite (.call "PyErr_Occurred" []) (.unop .neg (.int 1)) (.int 0)) (.call "PyObject_GetOptionalAttr" [(.var "loaded"), (.unop .addr (.opaque "_Py_ID:__spec__" [])), (.unop .addr (.var "loaded_spec"))]))) (.seq (.ifElse (.binop .gt (.var "loading") (.int 0)) (.callAssign "loading" "_PyModuleSpec_IsInitializing" [(.var "loaded_spec")]) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "loaded_spec")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "loaded")])) (.seq (.ifElse (.binop .ne (.var "loading") (.int 0)) (.seq (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_Exception")]) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "loading" (.int 1))) .nop) (.assignLocal "rc" (.ite (.binop .lt (.var "loading") (.int 0)) (.unop .neg (.int 1)) (.int 0)))) .nop) (.seq (.callAssign "module" "import_get_module" [(.var "tstate"), (.var "parent")]) (.seq (.assignLocal "spec" (.int 0)) (.seq (.assignLocal "initializing" (.ite (.binop .eq (.var "module") (.int 0)) (.ite (.call "PyErr_Occurred" []) (.unop .neg (.int 1)) (.int 0)) (.call "PyObject_GetOptionalAttr" [(.var "module"), (.unop .addr (.opaque "_Py_ID:__spec__" [])), (.unop .addr (.var "spec"))]))) (.seq (.ifElse (.binop .gt (.var "initializing") (.int 0)) (.callAssign "initializing" "_PyModuleSpec_IsInitializing" [(.var "spec")]) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "spec")])) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .and (.var "bind") (.binop .eq (.var "initializing") (.int 0))) (.binop .ne (.var "module") (.int 0))) (.call "__cwp_Py_IS_TYPE" [(.var "module"), (.unop .addr (.var "PyModule_Type"))])) (.binop .gt (.call "PyDict_Contains" [(.var "pending"), (.var "child")]) (.int 0))) (.seq (.callAssign "value" "import_get_module" [(.var "tstate"), (.var "name")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "value") (.int 0)) (.binop .ne (.var "value") (.unop .addr (.opaque "Py_None" [])))) (.assignLocal "initializing" (.ite (.binop .lt (.call "PyDict_SetDefaultRef" [(.call "_PyModule_GetDict" [(.var "module")]), (.var "child"), (.var "value"), (.int 0)]) (.int 0)) (.unop .neg (.int 1)) (.int 0))) .nop) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "value")])))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "module")])) (.assignLocal "rc" (.ite (.binop .lt (.var "initializing") (.int 0)) (.unop .neg (.int 1)) (.ite (.var "initializing") (.call "PyDict_SetItem" [(.var "pending"), (.var "child"), (.unop .addr (.opaque "Py_None" []))]) (.call "PyDict_Pop" [(.var "pending"), (.var "child"), (.int 0)]))))))))))))))))) .nop))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "pending")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "parent")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "child")])) (.ret (.ite (.binop .lt (.var "rc") (.int 0)) (.unop .neg (.int 1)) (.int 0))))))))))))))) }

def c_Python_import_c__PyImport_ClearLazySubmodule_L4305_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_name : CVal) (a_bind : CVal),
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "lazy_pending_submodules")] h; (((evalBinOp .or (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "lazy_pending_submodules") (CVal.int 0)) (evalBinOp .eq s_1.1 (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_ClearLazySubmodule_L4305_fn [(CVal.ptr o_tstate), a_name, a_bind] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyDict_GET_SIZE" [(fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "lazy_pending_submodules")] h; let s_2 := defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [a_name] s_1.2; let s_3 := defaultCEnv "PyUnicode_FindChar" [a_name, (CVal.int 46), (CVal.int 0), s_2.1, (evalUnOp .neg (CVal.int 1))] s_2.2; (((evalBinOp .or (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_tstate "interp") "imports") "lazy_pending_submodules") (CVal.int 0)) (evalBinOp .eq s_1.1 (CVal.int 0)))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_ClearLazySubmodule_L4305_fn [(CVal.ptr o_tstate), a_name, a_bind] h = (if ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 2)))).truthy then ((evalUnOp .neg (CVal.int 1)), s_3.2) else ((CVal.int 0), s_3.2)).1)))

theorem c_Python_import_c__PyImport_ClearLazySubmodule_L4305_thm : c_Python_import_c__PyImport_ClearLazySubmodule_L4305_spec := by unfold c_Python_import_c__PyImport_ClearLazySubmodule_L4305_spec c_Python_import_c__PyImport_ClearLazySubmodule_L4305_fn; c_wp_loop

/-- Mirror of `Python/import.c:4380-4459` (`_PyImport_TryLoadLazySubmodule`). -/
def c_Python_import_c__PyImport_TryLoadLazySubmodule_L4380_fn : CFunc :=
  { name := "_PyImport_TryLoadLazySubmodule"
    pyFile := "Python/import.c"
    lineStart := 4380
    lineEnd := 4459
    params := ["module", "attr_name", "suppress", "recheck_dict"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.callAssign "mod_dict" "_PyModule_GetDict" [(.var "module")]) (.seq (.ifElse (.binop .le (.call "PyDict_GetItemRef" [(.var "mod_dict"), (.unop .addr (.opaque "_Py_ID:__name__" [])), (.unop .addr (.var "mod_name"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "mod" (.int 0)) (.seq (.assignLocal "pending_set" (.int 0)) (.assignLocal "source" (.int 0)))) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "mod_name")]), (.binop .shl (.int 1) (.int 28))])) .nop .nop) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "lazy_pending" (.field (.field (.field (.var "tstate") "interp") "imports") "lazy_pending_submodules")) (.seq (.ifElse (.binop .or (.binop .eq (.var "lazy_pending") (.int 0)) (.binop .le (.call "PyDict_GetItemRef" [(.var "lazy_pending"), (.var "mod_name"), (.unop .addr (.var "pending_set"))]) (.int 0))) .nop .nop) (.seq (.exprStmt (.int 1)) (.seq (.ifElse (.binop .le (.call "PyDict_GetItemRef" [(.var "pending_set"), (.var "attr_name"), (.unop .addr (.var "source"))]) (.int 0)) .nop .nop) (.seq (.callAssign "full_name" "PyUnicode_FromFormat" [(.str "%U.%U"), (.var "mod_name"), (.var "attr_name")]) (.seq (.ifElse (.binop .eq (.var "full_name") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.binop .and (.binop .ne (.var "source") (.unop .addr (.opaque "Py_None" []))) (.unop .not (.var "suppress"))) (.binop .or (.call "_PyLazyImport_IsActive" [(.var "source")]) (.unop .not (.call "PyDict_Contains" [(.var "mod_dict"), (.unop .addr (.opaque "_Py_ID:__getattr__" []))])))) (.callAssign "mod" "_PyLazyImport_LoadChild" [(.var "tstate"), (.var "source"), (.var "full_name")]) (.seq (.callAssign "mod" "PyImport_GetModule" [(.var "full_name")]) (.ifElse (.binop .or (.binop .and (.binop .eq (.var "mod") (.int 0)) (.unop .not (.call "PyErr_Occurred" []))) (.binop .eq (.var "mod") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "mod")])) (.callAssign "mod" "import_find_and_load_with_name" [(.var "tstate"), (.var "full_name"), (.unop .addr (.opaque "_Py_ID:_find_and_load_lazy_submodule" [])), (.unop .addr (.opaque "Py_None" []))])) .nop))) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "loaded" "import_get_module" [(.var "tstate"), (.var "full_name")]) (.seq (.ifElse (.binop .and (.binop .ne (.var "loaded") (.int 0)) (.binop .ne (.var "loaded") (.unop .addr (.opaque "Py_None" [])))) (.seq (.exprStmt (.call "_PyDict_DelItemIf" [(.var "mod_dict"), (.var "attr_name"), (.var "lazy_submodule_matches"), (.var "loaded")])) (.exprStmt (.call "PyDict_SetDefaultRef" [(.var "pending_set"), (.var "attr_name"), (.var "source"), (.int 0)]))) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "loaded")])) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.exprStmt (.call "remove_importlib_frames" [(.var "tstate")]))))))) (.seq (.assignLocal "spec" (.int 0)) (.seq (.assignLocal "rc" (.ite (.binop .eq (.var "mod") (.unop .addr (.opaque "Py_None" []))) (.int 0) (.call "PyObject_GetOptionalAttr" [(.var "mod"), (.unop .addr (.opaque "_Py_ID:__spec__" [])), (.unop .addr (.var "spec"))]))) (.seq (.assignLocal "initializing" (.ite (.binop .gt (.var "rc") (.int 0)) (.call "_PyModuleSpec_IsInitializing" [(.var "spec")]) (.var "rc"))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "spec")])) (.seq (.ifElse (.binop .and (.binop .lt (.var "initializing") (.int 0)) (.call "PyErr_ExceptionMatches" [(.var "PyExc_Exception")])) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "initializing" (.int 0))) .nop) (.ifElse (.binop .or (.binop .or (.binop .eq (.var "mod") (.unop .addr (.opaque "Py_None" []))) (.binop .lt (.var "initializing") (.int 0))) (.binop .and (.binop .eq (.var "initializing") (.int 0)) (.binop .or (.binop .lt (.call "PyDict_SetItem" [(.var "mod_dict"), (.var "attr_name"), (.var "mod")]) (.int 0)) (.binop .lt (.call "PyDict_Pop" [(.var "pending_set"), (.var "attr_name"), (.int 0)]) (.int 0))))) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "mod"))])) .nop))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "full_name")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "source")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "pending_set")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "mod_name")])) (.ret (.var "mod")))))))))))))))))))) }

def c_Python_import_c__PyImport_TryLoadLazySubmodule_L4380_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_attr_name : CVal) (a_suppress : CVal) (a_recheck_dict : CVal),
    (let s_1 := defaultCEnv "_PyModule_GetDict" [a_module] h; let s_2 := defaultCEnv "PyDict_GetItemRef" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__name__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .le s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__PyImport_TryLoadLazySubmodule_L4380_fn [a_module, a_attr_name, a_suppress, a_recheck_dict] h = (CVal.int 0))))

theorem c_Python_import_c__PyImport_TryLoadLazySubmodule_L4380_thm : c_Python_import_c__PyImport_TryLoadLazySubmodule_L4380_spec := by unfold c_Python_import_c__PyImport_TryLoadLazySubmodule_L4380_spec c_Python_import_c__PyImport_TryLoadLazySubmodule_L4380_fn; c_wp_loop

/-- Mirror of `Python/import.c:4462-4583` (`_PyImport_LazyImportModuleLevelObject`). -/
def c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_fn (fuel : Nat) : CFunc :=
  { name := "_PyImport_LazyImportModuleLevelObject"
    pyFile := "Python/import.c"
    lineStart := 4462
    lineEnd := 4583
    params := ["tstate", "name", "builtins", "globals", "locals", "fromlist", "level"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "name") (.int 0))])) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "module name must be a string, got %T"), (.var "name")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.var "level") (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_ValueError"), (.str "level must be >= 0")])) (.ret (.int 0))) .nop) (.seq (.callAssign "abs_name" "_PyImport_GetAbsName" [(.var "tstate"), (.var "name"), (.var "globals"), (.var "level")]) (.seq (.ifElse (.binop .eq (.var "abs_name") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "frame" "_PyEval_GetFrame" []) (.seq (.ifElse (.binop .or (.binop .eq (.var "frame") (.int 0)) (.binop .ne (.field (.var "frame") "f_globals") (.field (.var "frame") "f_locals"))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "abs_name")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_SyntaxError"), (.str "'lazy import' is only allowed at module level")])) (.ret (.int 0)))) .nop) (.seq (.assignLocal "res" (.int 0)) (.seq (.assignLocal "existing_module" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "fromlist") (.int 0)) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "fromlist")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.callAssign "fromlist" "PyTuple_Pack" [(.int 1), (.var "fromlist")]) (.ifElse (.binop .eq (.var "fromlist") (.int 0)) .nop .nop)) (.callAssign "fromlist" "__cwp_Py_NewRef" [(.ite (.binop .ne (.var "fromlist") (.int 0)) (.var "fromlist") (.unop .addr (.opaque "Py_None" [])))])) (.seq (.callAssign "filter" "PyImport_GetLazyImportsFilter" []) (.seq (.ifElse (.binop .ne (.var "filter") (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "globals"), (.unop .addr (.opaque "_Py_ID:__name__" [])), (.unop .addr (.var "modname"))]) (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "filter")])) .nop) (.seq (.ifElse (.binop .eq (.var "modname") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.callAssign "modname" "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.var "modname"), (.var "abs_name"), (.var "fromlist")])) (.seq (.callAssign "decision" "PyObject_Vectorcall" [(.var "filter"), (.var "args"), (.int 3), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "modname")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "filter")])) (.seq (.ifElse (.binop .eq (.var "decision") (.int 0)) .nop .nop) (.seq (.callAssign "is_true" "PyObject_IsTrue" [(.var "decision")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "decision")])) (.seq (.ifElse (.binop .lt (.var "is_true") (.int 0)) .nop .nop) (.ifElse (.unop .not (.var "is_true")) (.callAssign "res" "PyImport_ImportModuleLevelObject" [(.var "name"), (.var "globals"), (.var "locals"), (.var "fromlist"), (.var "level")]) .nop))))))))))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "fromlist")]), (.binop .shl (.int 1) (.int 26))]) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyTuple_GET_SIZE" [(.var "fromlist")])) (.seq (.seq (.callAssign "item" "__cwp_PyTuple_GET_ITEM" [(.var "fromlist"), (.var "i")]) (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "item")]), (.binop .shl (.int 1) (.int 28))])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "Item in ``from list'' must be str, not %.200s"), (.field (.call "__cwp_Py_TYPE" [(.var "item")]) "tp_name")])) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) .nop) (.seq (.callAssign "res" "_PyLazyImport_New" [(.var "frame"), (.var "builtins"), (.var "abs_name"), (.var "fromlist")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "lazy_modules_add" [(.var "tstate"), (.var "abs_name"), (.unop .addr (.var "existing_module"))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "fromlist")]), (.binop .shl (.int 1) (.int 26))]) (.call "__cwp_PyTuple_GET_SIZE" [(.var "fromlist")])) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_PyTuple_GET_SIZE" [(.var "fromlist")])) (.seq (.ifElse (.binop .lt (.call "register_from_lazy_on_parent" [(.var "tstate"), (.var "existing_module"), (.var "abs_name"), (.call "__cwp_PyTuple_GET_ITEM" [(.var "fromlist"), (.var "i")])]) (.int 0)) .nop .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.binop .lt (.call "register_lazy_on_parent" [(.var "tstate"), (.var "abs_name"), (.var "res")]) (.int 0)) .nop .nop)) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "res"))])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "fromlist")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "abs_name")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "existing_module")])) (.ret (.var "res"))))))))))))))))))))))) }

def c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_tstate : CVal) (o_name : Nat) (a_builtins : CVal) (a_globals : CVal) (a_locals : CVal) (o_fromlist : Nat) (a_level : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_fn (fuel + 2)) [a_tstate, (CVal.ptr o_name), a_builtins, a_globals, a_locals, (CVal.ptr o_fromlist), a_level] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt a_level (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_fn (fuel + 2)) [a_tstate, (CVal.ptr o_name), a_builtins, a_globals, a_locals, (CVal.ptr o_fromlist), a_level] h = (CVal.int 0))))

theorem c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_thm : c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_spec := by unfold c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_spec c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_fn; c_wp_loop

/-- Mirror of `Python/import.c:4635-4706` (`PyImport_Import`). -/
def c_Python_import_c_PyImport_Import_L4635_fn : CFunc :=
  { name := "PyImport_Import"
    pyFile := "Python/import.c"
    lineStart := 4635
    lineEnd := 4706
    params := ["module_name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "globals" (.int 0)) (.seq (.assignLocal "import" (.int 0)) (.seq (.assignLocal "builtins" (.int 0)) (.seq (.assignLocal "r" (.int 0)) (.seq (.callAssign "from_list" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "from_list") (.int 0)) .nop .nop) (.seq (.callAssign "globals" "PyEval_GetGlobals" []) (.seq (.ifElse (.binop .ne (.var "globals") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "globals")])) (.seq (.callAssign "builtins" "PyObject_GetItem" [(.var "globals"), (.unop .addr (.opaque "_Py_ID:__builtins__" []))]) (.ifElse (.binop .eq (.var "builtins") (.int 0)) .nop .nop))) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) .nop (.seq (.callAssign "globals" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "globals") (.int 0)) .nop .nop) (.ifElse (.binop .lt (.call "_PyEval_EnsureBuiltinsWithModule" [(.var "tstate"), (.var "globals"), (.unop .addr (.var "builtins"))]) (.int 0)) .nop .nop))))) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "builtins")]), (.binop .shl (.int 1) (.int 29))]) (.seq (.callAssign "import" "PyObject_GetItem" [(.var "builtins"), (.unop .addr (.opaque "_Py_ID:__import__" []))]) (.ifElse (.binop .eq (.var "import") (.int 0)) (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.var "PyExc_KeyError"), (.unop .addr (.opaque "_Py_ID:__import__" []))])) .nop)) (.callAssign "import" "PyObject_GetAttr" [(.var "builtins"), (.unop .addr (.opaque "_Py_ID:__import__" []))])) (.seq (.ifElse (.binop .eq (.var "import") (.int 0)) .nop .nop) (.seq (.callAssign "r" "PyObject_CallFunction" [(.var "import"), (.str "OOOOi"), (.var "module_name"), (.var "globals"), (.var "globals"), (.var "from_list"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "r") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "r")])) (.seq (.callAssign "r" "import_get_module" [(.var "tstate"), (.var "module_name")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "r") (.int 0)) (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))) (.exprStmt (.call "_PyErr_SetObject" [(.var "tstate"), (.var "PyExc_KeyError"), (.var "module_name")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "globals")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "builtins")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "import")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "from_list")])) (.ret (.var "r")))))))))))))))))))))) }

def c_Python_import_c_PyImport_Import_L4635_spec : Prop :=
  ∀ (h : CHeap) (a_module_name : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyList_New" [(CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyEval_GetGlobals" [] s_2.2; let s_4 := defaultCEnv "__cwp_Py_INCREF" [s_3.1] s_3.2; let s_5 := defaultCEnv "PyObject_GetItem" [s_3.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__builtins__" []))] s_4.2; let s_6 := defaultCEnv "__cwp_Py_TYPE" [s_5.1] s_5.2; let s_7 := defaultCEnv "PyType_HasFeature" [s_6.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_6.2; let s_8 := defaultCEnv "PyObject_GetItem" [s_5.1, (evalUnOp .addr (CVal.opaque "_Py_ID:__import__" []))] s_7.2; let s_9 := defaultCEnv "PyObject_CallFunction" [s_8.1, (CVal.str "OOOOi"), a_module_name, s_3.1, s_3.1, s_2.1, (CVal.int 0)] s_8.2; let s_10 := defaultCEnv "__cwp_Py_DECREF" [s_9.1] s_9.2; let s_11 := defaultCEnv "import_get_module" [s_1.1, a_module_name] s_10.2; let s_12 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_11.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (s_7.1).truthy = true → ((evalBinOp .eq s_8.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_8.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_9.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .eq s_11.1 (CVal.int 0)) (evalUnOp .not s_12.1))).truthy = true → (callCFuncRet c_Python_import_c_PyImport_Import_L4635_fn [a_module_name] h = s_11.1)))

theorem c_Python_import_c_PyImport_Import_L4635_thm : c_Python_import_c_PyImport_Import_L4635_spec := by unfold c_Python_import_c_PyImport_Import_L4635_spec c_Python_import_c_PyImport_Import_L4635_fn; c_wp_loop

/-- Mirror of `Python/import.c:4823-4856` (`init_zipimport`). -/
def c_Python_import_c_init_zipimport_L4823_fn : CFunc :=
  { name := "init_zipimport"
    pyFile := "Python/import.c"
    lineStart := 4823
    lineEnd := 4856
    params := ["tstate", "verbose"]
    body := (.seq (.callAssign "path_hooks" "PySys_GetAttrString" [(.str "path_hooks")]) (.seq (.ifElse (.binop .eq (.var "path_hooks") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "verbose") (.exprStmt (.call "PySys_WriteStderr" [(.str "# installing zipimport hook\\n")])) .nop) (.seq (.callAssign "zipimporter" "PyImport_ImportModuleAttrString" [(.str "zipimport"), (.str "zipimporter")]) (.seq (.ifElse (.binop .eq (.var "zipimporter") (.int 0)) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.ifElse (.var "verbose") (.exprStmt (.call "PySys_WriteStderr" [(.str "# can't import zipimport.zipimporter\\n")])) .nop)) (.seq (.callAssign "err" "PyList_Insert" [(.var "path_hooks"), (.int 0), (.var "zipimporter")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "zipimporter")])) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "path_hooks")])) (.ret (.unop .neg (.int 1)))) .nop) (.ifElse (.var "verbose") (.exprStmt (.call "PySys_WriteStderr" [(.str "# installed zipimport hook\\n")])) .nop))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "path_hooks")])) (.ret (.int 0)))))))) }

def c_Python_import_c_init_zipimport_L4823_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_verbose : CVal),
    (let s_1 := defaultCEnv "PySys_GetAttrString" [(CVal.str "path_hooks")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c_init_zipimport_L4823_fn [a_tstate, a_verbose] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySys_GetAttrString" [(CVal.str "path_hooks")] h; let s_2 := defaultCEnv "PyImport_ImportModuleAttrString" [(CVal.str "zipimport"), (CVal.str "zipimporter")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (a_verbose).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (a_verbose).truthy = false → (callCFuncRet c_Python_import_c_init_zipimport_L4823_fn [a_tstate, a_verbose] h = (CVal.int 0))))

theorem c_Python_import_c_init_zipimport_L4823_thm : c_Python_import_c_init_zipimport_L4823_spec := by unfold c_Python_import_c_init_zipimport_L4823_spec c_Python_import_c_init_zipimport_L4823_fn; c_wp_loop

/-- Mirror of `Python/import.c:5193-5232` (`_imp_find_frozen_impl`). -/
def c_Python_import_c__imp_find_frozen_impl_L5193_fn : CFunc :=
  { name := "_imp_find_frozen_impl"
    pyFile := "Python/import.c"
    lineStart := 5193
    lineEnd := 5232
    params := ["module", "name", "withdata"]
    body := (.seq (.callAssign "status" "find_frozen" [(.var "name"), (.unop .addr (.var "info"))]) (.seq (.ifElse (.binop .or (.binop .eq (.var "status") (.int 2)) (.binop .eq (.var "status") (.int 3))) (.ret (.call "__cwp_Py_None" [])) (.ifElse (.binop .eq (.var "status") (.int 1)) (.ret (.call "__cwp_Py_None" [])) (.ifElse (.binop .ne (.var "status") (.int 0)) (.seq (.exprStmt (.call "set_frozen_error" [(.var "status"), (.var "name")])) (.ret (.int 0))) .nop))) (.seq (.assignLocal "data" (.int 0)) (.seq (.ifElse (.var "withdata") (.seq (.callAssign "data" "PyMemoryView_FromMemory" [(.field (.var "info") "data"), (.field (.var "info") "size"), (.int 256)]) (.ifElse (.binop .eq (.var "data") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.assignLocal "origname" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "info") "origname") (.int 0)) (.binop .ne (.index (.field (.var "info") "origname") (.int 0)) (.int 0))) (.seq (.callAssign "origname" "PyUnicode_FromString" [(.field (.var "info") "origname")]) (.ifElse (.binop .eq (.var "origname") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "data")])) (.ret (.int 0))) .nop)) .nop) (.seq (.callAssign "result" "PyTuple_Pack" [(.int 3), (.ite (.var "data") (.var "data") (.unop .addr (.opaque "Py_None" []))), (.ite (.field (.var "info") "is_package") (.unop .addr (.bool true)) (.unop .addr (.bool false))), (.ite (.var "origname") (.var "origname") (.unop .addr (.opaque "Py_None" [])))]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "origname")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "data")])) (.ret (.var "result"))))))))))) }

def c_Python_import_c__imp_find_frozen_impl_L5193_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_name : CVal) (a_withdata : CVal),
    (let s_1 := defaultCEnv "find_frozen" [a_name, (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 2)) (evalBinOp .eq s_1.1 (CVal.int 3)))).truthy = true → (callCFuncRet c_Python_import_c__imp_find_frozen_impl_L5193_fn [a_module, a_name, a_withdata] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "find_frozen" [a_name, (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 2)) (evalBinOp .eq s_1.1 (CVal.int 3)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = true → (callCFuncRet c_Python_import_c__imp_find_frozen_impl_L5193_fn [a_module, a_name, a_withdata] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "find_frozen" [a_name, (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalBinOp .eq s_1.1 (CVal.int 2)) (evalBinOp .eq s_1.1 (CVal.int 3)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__imp_find_frozen_impl_L5193_fn [a_module, a_name, a_withdata] h = (CVal.int 0))))

theorem c_Python_import_c__imp_find_frozen_impl_L5193_thm : c_Python_import_c__imp_find_frozen_impl_L5193_spec := by unfold c_Python_import_c__imp_find_frozen_impl_L5193_spec c_Python_import_c__imp_find_frozen_impl_L5193_fn; c_wp_loop

/-- Mirror of `Python/import.c:5245-5285` (`_imp_get_frozen_object_impl`). -/
def c_Python_import_c__imp_get_frozen_object_impl_L5245_fn : CFunc :=
  { name := "_imp_get_frozen_object_impl"
    pyFile := "Python/import.c"
    lineStart := 5245
    lineEnd := 5285
    params := ["module", "name", "dataobj"]
    body := (.seq (.assignLocal "info" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.assignLocal "buf" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.call "PyObject_CheckBuffer" [(.var "dataobj")]) (.seq (.ifElse (.binop .ne (.call "PyObject_GetBuffer" [(.var "dataobj"), (.unop .addr (.var "buf")), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "info") "data" (.field (.var "buf") "buf")) (.assignField (.var "info") "size" (.field (.var "buf") "len")))) (.ifElse (.binop .ne (.var "dataobj") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "_PyArg_BadArgument" [(.str "get_frozen_object"), (.str "argument 2"), (.str "bytes"), (.var "dataobj")])) (.ret (.int 0))) (.seq (.callAssign "status" "find_frozen" [(.var "name"), (.unop .addr (.var "info"))]) (.ifElse (.binop .ne (.var "status") (.int 0)) (.seq (.exprStmt (.call "set_frozen_error" [(.var "status"), (.var "name")])) (.ret (.int 0))) .nop)))) (.seq (.ifElse (.binop .eq (.field (.var "info") "nameobj") (.int 0)) (.assignField (.var "info") "nameobj" (.var "name")) .nop) (.seq (.ifElse (.binop .eq (.field (.var "info") "size") (.int 0)) (.seq (.exprStmt (.call "set_frozen_error" [(.int 5), (.var "name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.callAssign "codeobj" "unmarshal_frozen_code" [(.var "interp"), (.unop .addr (.var "info"))]) (.seq (.ifElse (.binop .ne (.var "dataobj") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.var "codeobj")))))))))) }

def c_Python_import_c__imp_get_frozen_object_impl_L5245_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_name : CVal) (a_dataobj : CVal),
    (let s_1 := defaultCEnv "PyObject_CheckBuffer" [a_dataobj] h; ((s_1.1).truthy = false → ((evalBinOp .ne a_dataobj (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Python_import_c__imp_get_frozen_object_impl_L5245_fn [a_module, a_name, a_dataobj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_CheckBuffer" [a_dataobj] h; let s_2 := defaultCEnv "PyObject_GetBuffer" [a_dataobj, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (CVal.int 0)] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__imp_get_frozen_object_impl_L5245_fn [a_module, a_name, a_dataobj] h = (CVal.int 0))))

theorem c_Python_import_c__imp_get_frozen_object_impl_L5245_thm : c_Python_import_c__imp_get_frozen_object_impl_L5245_spec := by unfold c_Python_import_c__imp_get_frozen_object_impl_L5245_spec c_Python_import_c__imp_get_frozen_object_impl_L5245_fn; c_wp_loop

/-- Mirror of `Python/import.c:5429-5518` (`_imp_create_dynamic_impl`). -/
def c_Python_import_c__imp_create_dynamic_impl_L5429_fn : CFunc :=
  { name := "_imp_create_dynamic_impl"
    pyFile := "Python/import.c"
    lineStart := 5429
    lineEnd := 5518
    params := ["module", "spec", "file"]
    body := (.seq (.assignLocal "fp" (.int 0)) (.seq (.assignLocal "mod" (.int 0)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.call "_Py_ext_module_loader_info_init_from_spec" [(.unop .addr (.var "info")), (.var "spec")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "cached" (.int 0)) (.seq (.callAssign "mod" "import_find_extension" [(.var "tstate"), (.unop .addr (.var "info")), (.unop .addr (.var "cached"))]) (.seq (.ifElse (.binop .ne (.var "mod") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cached") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.call "_PyModule_GetDefOrNull" [(.var "mod")]) (.int 0)) (.binop .eq (.field (.var "cached") "def") (.call "_PyModule_GetDefOrNull" [(.var "mod")])))])) (.seq (.callAssign "kind" "_get_extension_kind" [(.field (.var "cached") "def"), (.int 1)]) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "kind") (.int 1))])))))) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) .nop .nop)) (.seq (.ifElse (.binop .ne (.var "cached") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.field (.var "cached") "def") "m_base") "m_copy") (.int 0))])) (.exprStmt (.call "_extensions_cache_delete" [(.field (.var "info") "path"), (.field (.var "info") "name")]))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "import"), (.str "OOOOO"), (.field (.var "info") "name"), (.field (.var "info") "filename"), (.unop .addr (.opaque "Py_None" [])), (.unop .addr (.opaque "Py_None" [])), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .ne (.var "file") (.int 0)) (.seq (.callAssign "fp" "Py_fopen" [(.field (.var "info") "filename"), (.str "r")]) (.ifElse (.binop .eq (.var "fp") (.int 0)) .nop .nop)) .nop) (.seq (.assignLocal "p0" (.int 0)) (.seq (.assignLocal "ex0" (.int 0)) (.seq (.exprStmt (.call "_PyImport_GetModuleExportHooks" [(.unop .addr (.var "info")), (.var "fp"), (.unop .addr (.var "p0")), (.unop .addr (.var "ex0"))])) (.seq (.ifElse (.var "ex0") (.callAssign "mod" "import_run_modexport" [(.var "tstate"), (.var "ex0"), (.unop .addr (.var "info")), (.var "spec")]) .nop) (.seq (.ifElse (.binop .eq (.var "p0") (.int 0)) .nop .nop) (.seq (.callAssign "mod" "import_run_extension" [(.var "tstate"), (.var "p0"), (.unop .addr (.var "info")), (.var "spec"), (.call "get_modules_dict" [(.var "tstate"), (.int 1)])]) (.seq (.ifElse (.binop .ne (.var "fp") (.int 0)) (.exprStmt (.call "fclose" [(.var "fp")])) .nop) (.seq (.exprStmt (.call "_Py_ext_module_loader_info_clear" [(.unop .addr (.var "info"))])) (.ret (.var "mod")))))))))))))))))))) }

def c_Python_import_c__imp_create_dynamic_impl_L5429_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_spec : CVal) (a_file : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_Py_ext_module_loader_info_init_from_spec" [(evalUnOp .addr CVal.null), a_spec] s_1.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_import_c__imp_create_dynamic_impl_L5429_fn [a_module, a_spec, a_file] h = (CVal.int 0))))

theorem c_Python_import_c__imp_create_dynamic_impl_L5429_thm : c_Python_import_c__imp_create_dynamic_impl_L5429_spec := by unfold c_Python_import_c__imp_create_dynamic_impl_L5429_spec c_Python_import_c__imp_create_dynamic_impl_L5429_fn; c_wp_loop

/-- Mirror of `Python/importdl.c:29-82` (`get_encoded_name`). -/
def c_Python_importdl_c_get_encoded_name_L29_fn : CFunc :=
  { name := "get_encoded_name"
    pyFile := "Python/importdl.c"
    lineStart := 29
    lineEnd := 82
    params := ["name", "hook_prefixes"]
    body := (.seq (.assignLocal "encoded" (.int 0)) (.seq (.assignLocal "modname" (.int 0)) (.seq (.callAssign "name_len" "PyUnicode_GetLength" [(.var "name")]) (.seq (.ifElse (.binop .lt (.var "name_len") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "lastdot" "PyUnicode_FindChar" [(.var "name"), (.int 46), (.int 0), (.var "name_len"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .lt (.var "lastdot") (.unop .neg (.int 1))) (.ret (.int 0)) (.ifElse (.binop .ge (.var "lastdot") (.int 0)) (.seq (.callAssign "tmp" "PyUnicode_Substring" [(.var "name"), (.binop .add (.var "lastdot") (.int 1)), (.var "name_len")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.int 0)) .nop) (.assignLocal "name" (.var "tmp")))) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "name")])))) (.seq (.callAssign "encoded" "PyUnicode_AsEncodedString" [(.var "name"), (.str "ascii"), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "encoded") (.int 0)) (.exprStmt (.unop .addr (.var "ascii_only_prefixes"))) (.ifElse (.call "PyErr_ExceptionMatches" [(.var "PyExc_UnicodeEncodeError")]) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.seq (.callAssign "encoded" "PyUnicode_AsEncodedString" [(.var "name"), (.str "punycode"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "encoded") (.int 0)) .nop .nop) (.exprStmt (.unop .addr (.var "nonascii_prefixes")))))) .nop)) (.seq (.callAssign "modname" "_PyObject_CallMethod" [(.var "encoded"), (.unop .addr (.opaque "_Py_ID:replace" [])), (.str "cc"), (.int 45), (.int 95)]) (.seq (.ifElse (.binop .eq (.var "modname") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "encoded")])) (.seq (.ret (.var "modname")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "encoded")])) (.ret (.int 0))))))))))))))))) }

def c_Python_importdl_c_get_encoded_name_L29_spec : Prop :=
  ∀ (h : CHeap) (o_name : Nat) (a_hook_prefixes : CVal),
    (let s_1 := defaultCEnv "PyUnicode_GetLength" [(CVal.ptr o_name)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_importdl_c_get_encoded_name_L29_fn [(CVal.ptr o_name), a_hook_prefixes] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_GetLength" [(CVal.ptr o_name)] h; let s_2 := defaultCEnv "PyUnicode_FindChar" [(CVal.ptr o_name), (CVal.int 46), (CVal.int 0), s_1.1, (evalUnOp .neg (CVal.int 1))] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_importdl_c_get_encoded_name_L29_fn [(CVal.ptr o_name), a_hook_prefixes] h = (CVal.int 0))))

theorem c_Python_importdl_c_get_encoded_name_L29_thm : c_Python_importdl_c_get_encoded_name_L29_spec := by unfold c_Python_importdl_c_get_encoded_name_L29_spec c_Python_importdl_c_get_encoded_name_L29_fn; c_wp_loop

/-- Mirror of `Python/importdl.c:229-277` (`_Py_ext_module_loader_result_set_error`). -/
def c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_fn : CFunc :=
  { name := "_Py_ext_module_loader_result_set_error"
    pyFile := "Python/importdl.c"
    lineStart := 229
    lineEnd := 277
    params := ["res", "kind"]
    body := (.seq (.switch (.var "kind") [(0, .nop), (2, (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])]))), (1, .nop), (3, .nop), (4, .nop), (5, .nop), (6, (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])))] (.exprStmt (.call "__cwp_assert" [(.int 0)]))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .eq (.field (.var "res") "err") (.int 0)) (.binop .eq (.field (.field (.var "res") "_err") "exc") (.int 0)))])) (.seq (.assignField (.var "res") "err" (.unop .addr (.field (.var "res") "_err"))) (.seq (.exprStmt (.opaque "compound_lit" [])) (.switch (.var "kind") [(3, (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "res") "kind") (.int 0))])) (.assignField (.var "res") "kind" (.int 3)))), (0, .nop), (1, .nop), (2, .nop), (4, .nop), (5, .nop), (6, .nop)] (.exprStmt (.call "__cwp_assert" [(.int 0)]))))))) }

def c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_spec : Prop :=
  ∀ (h : CHeap) (o_res : Nat) (i_kind : Int),
    (i_kind = 0 → i_kind = 0 → ((callCFuncHeap c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_fn [(CVal.ptr o_res), (CVal.int i_kind)] h).fields o_res "err" = (evalUnOp .addr (h.fields o_res "_err")) ∧ (∀ f' : String, f' ≠ "err" → (callCFuncHeap c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_fn [(CVal.ptr o_res), (CVal.int i_kind)] h).fields o_res f' = h.fields o_res f'))) ∧
    (i_kind = 1 → i_kind = 1 → ((callCFuncHeap c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_fn [(CVal.ptr o_res), (CVal.int i_kind)] h).fields o_res "err" = (evalUnOp .addr (h.fields o_res "_err")) ∧ (∀ f' : String, f' ≠ "err" → (callCFuncHeap c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_fn [(CVal.ptr o_res), (CVal.int i_kind)] h).fields o_res f' = h.fields o_res f')))

theorem c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_thm : c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_spec := by unfold c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_spec c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_fn; c_wp_loop

/-- Mirror of `Python/importdl.c:376-420` (`_PyImport_GetModuleExportHooks`). -/
def c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_fn : CFunc :=
  { name := "_PyImport_GetModuleExportHooks"
    pyFile := "Python/importdl.c"
    lineStart := 376
    lineEnd := 420
    params := ["info", "fp", "modinit", "modexport"]
    body := (.seq (.exprStmt (.int 0)) (.seq (.exprStmt (.int 0)) (.seq (.callAssign "name_buf" "__cwp_PyBytes_AS_STRING" [(.field (.var "info") "name_encoded")]) (.seq (.callAssign "exportfunc" "findfuncptr" [(.field (.field (.var "info") "hook_prefixes") "export_prefix"), (.var "name_buf"), (.var "info"), (.var "fp")]) (.seq (.ifElse (.var "exportfunc") (.seq (.exprStmt (.var "exportfunc")) (.ret (.int 2))) .nop) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "exportfunc" "findfuncptr" [(.field (.field (.var "info") "hook_prefixes") "init_prefix"), (.var "name_buf"), (.var "info"), (.var "fp")]) (.seq (.ifElse (.var "exportfunc") (.seq (.exprStmt (.var "exportfunc")) (.ret (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.seq (.callAssign "msg" "PyUnicode_FromFormat" [(.str "dynamic module does not define module export function (%s_%s or %s_%s)"), (.field (.field (.var "info") "hook_prefixes") "export_prefix"), (.var "name_buf"), (.field (.field (.var "info") "hook_prefixes") "init_prefix"), (.var "name_buf")]) (.ifElse (.binop .ne (.var "msg") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetImportError" [(.var "msg"), (.field (.var "info") "name"), (.field (.var "info") "filename")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msg")]))) .nop)) .nop) (.ret (.unop .neg (.int 1)))))))))))) }

def c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_spec : Prop :=
  ∀ (h : CHeap) (o_info : Nat) (a_fp : CVal) (a_modinit : CVal) (a_modexport : CVal),
    (let s_1 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_info "name_encoded")] h; let s_2 := defaultCEnv "findfuncptr" [(fieldVal s_1.2 (s_1.2.fields o_info "hook_prefixes") "export_prefix"), s_1.1, (CVal.ptr o_info), a_fp] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_fn [(CVal.ptr o_info), a_fp, a_modinit, a_modexport] h = (CVal.int 2)))) ∧
    (let s_1 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(h.fields o_info "name_encoded")] h; let s_2 := defaultCEnv "findfuncptr" [(fieldVal s_1.2 (s_1.2.fields o_info "hook_prefixes") "export_prefix"), s_1.1, (CVal.ptr o_info), a_fp] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_2.1).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_fn [(CVal.ptr o_info), a_fp, a_modinit, a_modexport] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_thm : c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_spec := by unfold c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_spec c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_fn; c_wp_loop

/-- Mirror of `Python/importdl.c:424-528` (`_PyImport_RunModInitFunc`). -/
def c_Python_importdl_c__PyImport_RunModInitFunc_L424_fn : CFunc :=
  { name := "_PyImport_RunModInitFunc"
    pyFile := "Python/importdl.c"
    lineStart := 424
    lineEnd := 528
    params := ["p0", "info", "p_res"]
    body := (.seq (.assignLocal "res" (.opaque "init_list" [(.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "oldcontext" "_PyImport_SwapPackageContext" [(.field (.var "info") "newcontext")]) (.seq (.callAssign "m" "p0" []) (.seq (.exprStmt (.call "_PyImport_SwapPackageContext" [(.var "oldcontext")])) (.seq (.ifElse (.binop .eq (.var "m") (.int 0)) (.seq (.assignField (.var "res") "kind" (.int 1)) (.ifElse (.call "PyErr_Occurred" []) (.exprStmt (.call "_Py_ext_module_loader_result_set_error" [(.unop .addr (.var "res")), (.int 0)])) (.exprStmt (.call "_Py_ext_module_loader_result_set_error" [(.unop .addr (.var "res")), (.int 1)])))) (.ifElse (.call "PyErr_Occurred" []) (.seq (.assignField (.var "res") "kind" (.int 1)) (.seq (.exprStmt (.call "_Py_ext_module_loader_result_set_error" [(.unop .addr (.var "res")), (.int 2)])) (.assignLocal "m" (.int 0)))) .nop)) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "m"), (.int 0)]) (.seq (.exprStmt (.call "_Py_ext_module_loader_result_set_error" [(.unop .addr (.var "res")), (.int 3)])) (.assignLocal "m" (.int 0))) .nop) (.seq (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModuleDef_Type"))]) (.seq (.assignField (.var "res") "kind" (.int 2)) (.assignField (.var "res") "def" (.var "m"))) (.ifElse (.binop .eq (.field (.var "info") "hook_prefixes") (.unop .addr (.var "nonascii_prefixes"))) (.seq (.assignField (.var "res") "kind" (.int 2)) (.exprStmt (.call "_Py_ext_module_loader_result_set_error" [(.unop .addr (.var "res")), (.int 4)]))) (.seq (.assignField (.var "res") "kind" (.int 1)) (.seq (.assignField (.var "res") "module" (.var "m")) (.seq (.ifElse (.unop .not (.call "__cwp_PyObject_TypeCheck" [(.var "m"), (.unop .addr (.var "PyModule_Type"))])) (.exprStmt (.call "_Py_ext_module_loader_result_set_error" [(.unop .addr (.var "res")), (.int 5)])) .nop) (.seq (.assignField (.var "res") "def" (.call "_PyModule_GetDefOrNull" [(.var "m")])) (.ifElse (.binop .eq (.field (.var "res") "def") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.exprStmt (.call "_Py_ext_module_loader_result_set_error" [(.unop .addr (.var "res")), (.int 6)]))) .nop))))))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "res") "err") (.int 0))])) (.seq (.exprStmt (.var "res")) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "res") "err") (.int 0))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "res") "module"))])) (.seq (.assignField (.var "res") "def" (.int 0)) (.seq (.exprStmt (.var "res")) (.seq (.assignField (.var "p_res") "err" (.unop .addr (.field (.var "p_res") "_err"))) (.ret (.unop .neg (.int 1)))))))))))))))))))) }

def c_Python_importdl_c__PyImport_RunModInitFunc_L424_spec : Prop :=
  ∀ (h : CHeap) (a_p0 : CVal) (o_info : Nat) (o_p_res : Nat),
    (let s_1 := defaultCEnv "_PyImport_SwapPackageContext" [(h.fields o_info "newcontext")] h; let s_2 := defaultCEnv "p0" [] s_1.2; let s_3 := defaultCEnv "_PyImport_SwapPackageContext" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] (setFieldVal s_3.2 (CVal.opaque "init_list" [(CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "kind" (CVal.int 1)); let s_5 := defaultCEnv "_Py_ext_module_loader_result_set_error" [(evalUnOp .addr (CVal.opaque "init_list" [(CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])])), (CVal.int 0)] s_4.2; let s_6 := defaultCEnv "__cwp_Py_IS_TYPE" [s_2.1, (CVal.int 0)] s_5.2; let s_7 := defaultCEnv "_Py_ext_module_loader_result_set_error" [(evalUnOp .addr (CVal.opaque "init_list" [(CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])])), (CVal.int 3)] s_6.2; let s_8 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.int 0), (evalUnOp .addr CVal.null)] s_7.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = true → (s_6.1).truthy = true → (s_8.1).truthy = true → (callCFuncRet c_Python_importdl_c__PyImport_RunModInitFunc_L424_fn [a_p0, (CVal.ptr o_info), (CVal.ptr o_p_res)] h = (CVal.int 0))))

theorem c_Python_importdl_c__PyImport_RunModInitFunc_L424_thm : c_Python_importdl_c__PyImport_RunModInitFunc_L424_spec := by unfold c_Python_importdl_c__PyImport_RunModInitFunc_L424_spec c_Python_importdl_c__PyImport_RunModInitFunc_L424_fn; c_wp_loop

/-- Mirror of `Python/instruction_sequence.c:65-84` (`_PyInstructionSequence_UseLabel`). -/
def c_Python_instruction_sequence_c__PyInstructionSequence_UseLabel_L65_fn (fuel : Nat) : CFunc :=
  { name := "_PyInstructionSequence_UseLabel"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 65
    lineEnd := 84
    params := ["seq", "lbl"]
    body := (.seq (.assignLocal "old_size" (.field (.var "seq") "s_labelmap_size")) (.seq (.assignLocal "array" (.opaque "init_list" [(.field (.var "seq") "s_labelmap"), (.field (.var "seq") "s_labelmap_size"), (.opaque "sizeof_int" []), (.int 10)])) (.seq (.ifElse (.binop .eq (.call "_Py_CArray_EnsureCapacity" [(.unop .addr (.var "array")), (.var "lbl")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "seq") "s_labelmap" (.field (.var "array") "array")) (.seq (.assignField (.var "seq") "s_labelmap_size" (.field (.var "array") "allocated_entries")) (.seq (.seq (.assignLocal "i" (.var "old_size")) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "seq") "s_labelmap_size")) (.seq (.assignIndex (.field (.var "seq") "s_labelmap") (.var "i") (.unop .neg (.int 111))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignIndex (.field (.var "seq") "s_labelmap") (.var "lbl") (.field (.var "seq") "s_used")) (.ret (.int 0))))))))) }

def c_Python_instruction_sequence_c__PyInstructionSequence_UseLabel_L65_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_seq : Nat) (i_lbl : Int),
    (let s_1 := defaultCEnv "_Py_CArray_EnsureCapacity" [(evalUnOp .addr (CVal.opaque "init_list" [(h.fields o_seq "s_labelmap"), (h.fields o_seq "s_labelmap_size"), (CVal.opaque "sizeof_int" []), (CVal.int 10)])), (CVal.int i_lbl)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_instruction_sequence_c__PyInstructionSequence_UseLabel_L65_fn (fuel + 2)) [(CVal.ptr o_seq), (CVal.int i_lbl)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_instruction_sequence_c__PyInstructionSequence_UseLabel_L65_thm : c_Python_instruction_sequence_c__PyInstructionSequence_UseLabel_L65_spec := by unfold c_Python_instruction_sequence_c__PyInstructionSequence_UseLabel_L65_spec c_Python_instruction_sequence_c__PyInstructionSequence_UseLabel_L65_fn; c_wp_loop

/-- Mirror of `Python/instruction_sequence.c:174-186` (`_PyInstructionSequence_AddNested`). -/
def c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_fn : CFunc :=
  { name := "_PyInstructionSequence_AddNested"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 174
    lineEnd := 186
    params := ["seq", "nested"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "seq") "s_nested") (.int 0)) (.seq (.assignField (.var "seq") "s_nested" (.call "PyList_New" [(.int 0)])) (.ifElse (.binop .eq (.field (.var "seq") "s_nested") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)) .nop) (.seq (.ifElse (.binop .lt (.call "PyList_Append" [(.field (.var "seq") "s_nested"), (.var "nested")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_spec : Prop :=
  ∀ (h : CHeap) (o_seq : Nat) (a_nested : CVal),
    (let s_1 := defaultCEnv "PyList_Append" [(h.fields o_seq "s_nested"), a_nested] h; (((evalBinOp .eq (h.fields o_seq "s_nested") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_fn [(CVal.ptr o_seq), a_nested] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_Append" [(h.fields o_seq "s_nested"), a_nested] h; (((evalBinOp .eq (h.fields o_seq "s_nested") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_fn [(CVal.ptr o_seq), a_nested] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_thm : c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_spec := by unfold c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_spec c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:638-674` (`_Py_GetBaseCodeUnit`). -/
def c_Python_instrumentation_c__Py_GetBaseCodeUnit_L638_fn : CFunc :=
  { name := "_Py_GetBaseCodeUnit"
    pyFile := "Python/instrumentation.c"
    lineStart := 638
    lineEnd := 674
    params := ["code", "i"]
    body := (.seq (.assignLocal "src_instr" (.binop .add (.field (.var "code") "co_code_adaptive") (.var "i"))) (.seq (.assignLocal "inst" (.opaque "init_list" [(.unop .deref (.var "src_instr"))])) (.seq (.assignLocal "opcode" (.field (.field (.var "inst") "op") "code")) (.seq (.ifElse (.binop .lt (.var "opcode") (.int 233)) (.seq (.assignField (.field (.var "inst") "op") "code" (.index (.var "_PyOpcode_Deopt") (.var "opcode"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.field (.var "inst") "op") "code") (.int 129))])) (.ret (.var "inst")))) .nop) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 254)) (.seq (.assignLocal "exec" (.index (.field (.field (.var "code") "co_executors") "executors") (.field (.field (.var "inst") "op") "arg"))) (.seq (.assignLocal "opcode" (.index (.var "_PyOpcode_Deopt") (.field (.field (.var "exec") "vm_data") "opcode"))) (.seq (.assignField (.field (.var "inst") "op") "code" (.var "opcode")) (.seq (.assignField (.field (.var "inst") "op") "arg" (.field (.field (.var "exec") "vm_data") "oparg")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.field (.var "inst") "op") "code") (.int 129))])) (.ret (.var "inst"))))))) .nop) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 253)) (.callAssign "opcode" "_PyCode_GetOriginalOpcode" [(.field (.field (.var "code") "_co_monitoring") "lines"), (.var "i")]) .nop) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 237)) (.assignLocal "opcode" (.index (.field (.field (.var "code") "_co_monitoring") "per_instruction_opcodes") (.var "i"))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 237))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 253))])) (.seq (.assignLocal "deinstrumented" (.index (.var "DE_INSTRUMENT") (.var "opcode"))) (.seq (.ifElse (.var "deinstrumented") (.assignField (.field (.var "inst") "op") "code" (.var "deinstrumented")) (.assignField (.field (.var "inst") "op") "code" (.index (.var "_PyOpcode_Deopt") (.var "opcode")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.field (.var "inst") "op") "code") (.int 129))])) (.ret (.var "inst")))))))))))))) }

def c_Python_instrumentation_c__Py_GetBaseCodeUnit_L638_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_i : Int),
    (((evalBinOp .lt (fieldVal h (fieldVal h (CVal.opaque "init_list" [(evalUnOp .deref (evalBinOp .add (h.fields o_code "co_code_adaptive") (CVal.int i_i)))]) "op") "code") (CVal.int 233))).truthy = false → ((evalBinOp .eq (fieldVal h (fieldVal h (CVal.opaque "init_list" [(evalUnOp .deref (evalBinOp .add (h.fields o_code "co_code_adaptive") (CVal.int i_i)))]) "op") "code") (CVal.int 254))).truthy = false → ((evalBinOp .eq (fieldVal h (fieldVal h (CVal.opaque "init_list" [(evalUnOp .deref (evalBinOp .add (h.fields o_code "co_code_adaptive") (CVal.int i_i)))]) "op") "code") (CVal.int 253))).truthy = false → ((evalBinOp .eq (fieldVal h (fieldVal h (CVal.opaque "init_list" [(evalUnOp .deref (evalBinOp .add (h.fields o_code "co_code_adaptive") (CVal.int i_i)))]) "op") "code") (CVal.int 237))).truthy = true → ((indexVal h CVal.null (indexVal h (fieldVal h (h.fields o_code "_co_monitoring") "per_instruction_opcodes") (CVal.int i_i)))).truthy = true → (callCFuncRet c_Python_instrumentation_c__Py_GetBaseCodeUnit_L638_fn [(CVal.ptr o_code), (CVal.int i_i)] h = (CVal.opaque "init_list" [(evalUnOp .deref (evalBinOp .add (h.fields o_code "co_code_adaptive") (CVal.int i_i)))])))

theorem c_Python_instrumentation_c__Py_GetBaseCodeUnit_L638_thm : c_Python_instrumentation_c__Py_GetBaseCodeUnit_L638_spec := by unfold c_Python_instrumentation_c__Py_GetBaseCodeUnit_L638_spec c_Python_instrumentation_c__Py_GetBaseCodeUnit_L638_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:677-705` (`de_instrument`). -/
def c_Python_instrumentation_c_de_instrument_L677_fn : CFunc :=
  { name := "de_instrument"
    pyFile := "Python/instrumentation.c"
    lineStart := 677
    lineEnd := 705
    params := ["code", "bytecode", "monitoring", "i", "event"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "event") (.int 6))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "event") (.int 5))])) (.seq (.assignLocal "instr" (.unop .addr (.index (.var "bytecode") (.var "i")))) (.seq (.assignLocal "opcode_ptr" (.unop .addr (.field (.field (.var "instr") "op") "code"))) (.seq (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "opcode") (.int 254))])) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 253)) (.seq (.callAssign "opcode_ptr" "get_original_opcode_ptr" [(.field (.var "monitoring") "lines"), (.var "i")]) (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr")))) .nop) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 237)) (.seq (.assignLocal "opcode_ptr" (.unop .addr (.index (.field (.var "monitoring") "per_instruction_opcodes") (.var "i")))) (.assignLocal "opcode" (.unop .deref (.var "opcode_ptr")))) .nop) (.seq (.assignLocal "deinstrumented" (.index (.var "DE_INSTRUMENT") (.var "opcode"))) (.seq (.ifElse (.binop .eq (.var "deinstrumented") (.int 0)) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "_PyOpcode_Deopt") (.var "deinstrumented")) (.var "deinstrumented"))])) (.seq (.exprStmt (.var "deinstrumented")) (.ifElse (.index (.var "_PyOpcode_Caches") (.var "deinstrumented")) (.assignField (.field (.index (.var "instr") (.int 1)) "counter") "value_and_backoff" (.field (.call "adaptive_counter_warmup" []) "value_and_backoff")) .nop))))))))))))) }

def c_Python_instrumentation_c_de_instrument_L677_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (o_bytecode : Nat) (o_monitoring : Nat) (i_i : Int) (a_event : CVal),
    (((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 253))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 237))).truthy = true → ((evalBinOp .eq (indexVal h CVal.null (evalUnOp .deref (evalUnOp .addr (indexVal h (h.fields o_monitoring "per_instruction_opcodes") (CVal.int i_i))))) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_de_instrument_L677_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i), a_event] h = CVal.void)) ∧
    (((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 253))).truthy = false → ((evalBinOp .eq (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code"))) (CVal.int 237))).truthy = false → ((evalBinOp .eq (indexVal h CVal.null (evalUnOp .deref (evalUnOp .addr (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code")))) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_de_instrument_L677_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i), a_event] h = CVal.void))

theorem c_Python_instrumentation_c_de_instrument_L677_thm : c_Python_instrumentation_c_de_instrument_L677_spec := by unfold c_Python_instrumentation_c_de_instrument_L677_spec c_Python_instrumentation_c_de_instrument_L677_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-import-c-PyImport-ExecCodeModuleWithPathnames-L2804"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ExecCodeModuleWithPathnames"]
    statement := "PyImport_ExecCodeModuleWithPathnames satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/import.c:2804-2854"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_spec
    thm := some ``c_Python_import_c_PyImport_ExecCodeModuleWithPathnames_L2804_thm },
  { id := "c-wp-Python-import-c-PyImport-ExecCodeModuleObject-L2906"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ExecCodeModuleObject"]
    statement := "PyImport_ExecCodeModuleObject satisfies exact postconditions on 2 branch path(s)"
    source := "Python/import.c:2906-2935"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_spec
    thm := some ``c_Python_import_c_PyImport_ExecCodeModuleObject_L2906_thm },
  { id := "c-wp-Python-import-c-list-frozen-module-names-L3017"
    pyFile := "Python/import.c"
    pyFns := ["list_frozen_module_names"]
    statement := "list_frozen_module_names satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/import.c:3017-3094"
    status := .proven
    prop := ``c_Python_import_c_list_frozen_module_names_L3017_spec
    thm := some ``c_Python_import_c_list_frozen_module_names_L3017_thm },
  { id := "c-wp-Python-import-c-set-frozen-error-L3108"
    pyFile := "Python/import.c"
    pyFns := ["set_frozen_error"]
    statement := "set_frozen_error satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/import.c:3108-3139"
    status := .proven
    prop := ``c_Python_import_c_set_frozen_error_L3108_spec
    thm := some ``c_Python_import_c_set_frozen_error_L3108_thm },
  { id := "c-wp-Python-import-c-look-up-frozen-L3142"
    pyFile := "Python/import.c"
    pyFns := ["look_up_frozen"]
    statement := "look_up_frozen satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/import.c:3142-3187"
    status := .proven
    prop := ``c_Python_import_c_look_up_frozen_L3142_spec
    thm := some ``c_Python_import_c_look_up_frozen_L3142_thm },
  { id := "c-wp-Python-import-c-find-frozen-L3199"
    pyFile := "Python/import.c"
    pyFns := ["find_frozen"]
    statement := "find_frozen satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/import.c:3199-3245"
    status := .proven
    prop := ``c_Python_import_c_find_frozen_L3199_spec
    thm := some ``c_Python_import_c_find_frozen_L3199_thm },
  { id := "c-wp-Python-import-c-PyImport-ImportFrozenModuleObject-L3275"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_ImportFrozenModuleObject"]
    statement := "PyImport_ImportFrozenModuleObject satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/import.c:3275-3348"
    status := .proven
    prop := ``c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_spec
    thm := some ``c_Python_import_c_PyImport_ImportFrozenModuleObject_L3275_thm },
  { id := "c-wp-Python-import-c-bootstrap-imp-L3373"
    pyFile := "Python/import.c"
    pyFns := ["bootstrap_imp"]
    statement := "bootstrap_imp satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/import.c:3373-3413"
    status := .proven
    prop := ``c_Python_import_c_bootstrap_imp_L3373_spec
    thm := some ``c_Python_import_c_bootstrap_imp_L3373_thm },
  { id := "c-wp-Python-import-c-init-importlib-L3427"
    pyFile := "Python/import.c"
    pyFns := ["init_importlib"]
    statement := "init_importlib satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/import.c:3427-3472"
    status := .proven
    prop := ``c_Python_import_c_init_importlib_L3427_spec
    thm := some ``c_Python_import_c_init_importlib_L3427_thm },
  { id := "c-wp-Python-import-c-get-path-importer-L3543"
    pyFile := "Python/import.c"
    pyFns := ["get_path_importer"]
    statement := "get_path_importer satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/import.c:3543-3592"
    status := .proven
    prop := ``c_Python_import_c_get_path_importer_L3543_spec
    thm := some ``c_Python_import_c_get_path_importer_L3543_thm },
  { id := "c-wp-Python-import-c-import-find-and-load-with-name-L3913"
    pyFile := "Python/import.c"
    pyFns := ["import_find_and_load_with_name"]
    statement := "import_find_and_load_with_name satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/import.c:3913-3971"
    status := .proven
    prop := ``c_Python_import_c_import_find_and_load_with_name_L3913_spec
    thm := some ``c_Python_import_c_import_find_and_load_with_name_L3913_thm },
  { id := "c-wp-Python-import-c-lazy-modules-add-L4162"
    pyFile := "Python/import.c"
    pyFns := ["lazy_modules_add"]
    statement := "lazy_modules_add satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/import.c:4162-4199"
    status := .proven
    prop := ``c_Python_import_c_lazy_modules_add_L4162_spec
    thm := some ``c_Python_import_c_lazy_modules_add_L4162_thm },
  { id := "c-wp-Python-import-c-register-lazy-on-parent-L4228"
    pyFile := "Python/import.c"
    pyFns := ["register_lazy_on_parent"]
    statement := "register_lazy_on_parent satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/import.c:4228-4273"
    status := .proven
    prop := ``c_Python_import_c_register_lazy_on_parent_L4228_spec
    thm := some ``c_Python_import_c_register_lazy_on_parent_L4228_thm },
  { id := "c-wp-Python-import-c-register-from-lazy-on-parent-L4276"
    pyFile := "Python/import.c"
    pyFns := ["register_from_lazy_on_parent"]
    statement := "register_from_lazy_on_parent satisfies exact postconditions on 2 branch path(s)"
    source := "Python/import.c:4276-4300"
    status := .proven
    prop := ``c_Python_import_c_register_from_lazy_on_parent_L4276_spec
    thm := some ``c_Python_import_c_register_from_lazy_on_parent_L4276_thm },
  { id := "c-wp-Python-import-c-PyImport-ClearLazySubmodule-L4305"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_ClearLazySubmodule"]
    statement := "_PyImport_ClearLazySubmodule satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/import.c:4305-4371"
    status := .proven
    prop := ``c_Python_import_c__PyImport_ClearLazySubmodule_L4305_spec
    thm := some ``c_Python_import_c__PyImport_ClearLazySubmodule_L4305_thm },
  { id := "c-wp-Python-import-c-PyImport-TryLoadLazySubmodule-L4380"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_TryLoadLazySubmodule"]
    statement := "_PyImport_TryLoadLazySubmodule satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/import.c:4380-4459"
    status := .proven
    prop := ``c_Python_import_c__PyImport_TryLoadLazySubmodule_L4380_spec
    thm := some ``c_Python_import_c__PyImport_TryLoadLazySubmodule_L4380_thm },
  { id := "c-wp-Python-import-c-PyImport-LazyImportModuleLevelObject-L4462"
    pyFile := "Python/import.c"
    pyFns := ["_PyImport_LazyImportModuleLevelObject"]
    statement := "_PyImport_LazyImportModuleLevelObject satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/import.c:4462-4583"
    status := .proven
    prop := ``c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_spec
    thm := some ``c_Python_import_c__PyImport_LazyImportModuleLevelObject_L4462_thm },
  { id := "c-wp-Python-import-c-PyImport-Import-L4635"
    pyFile := "Python/import.c"
    pyFns := ["PyImport_Import"]
    statement := "PyImport_Import satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/import.c:4635-4706"
    status := .proven
    prop := ``c_Python_import_c_PyImport_Import_L4635_spec
    thm := some ``c_Python_import_c_PyImport_Import_L4635_thm },
  { id := "c-wp-Python-import-c-init-zipimport-L4823"
    pyFile := "Python/import.c"
    pyFns := ["init_zipimport"]
    statement := "init_zipimport satisfies exact postconditions on 2 branch path(s)"
    source := "Python/import.c:4823-4856"
    status := .proven
    prop := ``c_Python_import_c_init_zipimport_L4823_spec
    thm := some ``c_Python_import_c_init_zipimport_L4823_thm },
  { id := "c-wp-Python-import-c-imp-find-frozen-impl-L5193"
    pyFile := "Python/import.c"
    pyFns := ["_imp_find_frozen_impl"]
    statement := "_imp_find_frozen_impl satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/import.c:5193-5232"
    status := .proven
    prop := ``c_Python_import_c__imp_find_frozen_impl_L5193_spec
    thm := some ``c_Python_import_c__imp_find_frozen_impl_L5193_thm },
  { id := "c-wp-Python-import-c-imp-get-frozen-object-impl-L5245"
    pyFile := "Python/import.c"
    pyFns := ["_imp_get_frozen_object_impl"]
    statement := "_imp_get_frozen_object_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/import.c:5245-5285"
    status := .proven
    prop := ``c_Python_import_c__imp_get_frozen_object_impl_L5245_spec
    thm := some ``c_Python_import_c__imp_get_frozen_object_impl_L5245_thm },
  { id := "c-wp-Python-import-c-imp-create-dynamic-impl-L5429"
    pyFile := "Python/import.c"
    pyFns := ["_imp_create_dynamic_impl"]
    statement := "_imp_create_dynamic_impl satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/import.c:5429-5518"
    status := .proven
    prop := ``c_Python_import_c__imp_create_dynamic_impl_L5429_spec
    thm := some ``c_Python_import_c__imp_create_dynamic_impl_L5429_thm },
  { id := "c-wp-Python-importdl-c-get-encoded-name-L29"
    pyFile := "Python/importdl.c"
    pyFns := ["get_encoded_name"]
    statement := "get_encoded_name satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/importdl.c:29-82"
    status := .proven
    prop := ``c_Python_importdl_c_get_encoded_name_L29_spec
    thm := some ``c_Python_importdl_c_get_encoded_name_L29_thm },
  { id := "c-wp-Python-importdl-c-Py-ext-module-loader-result-set-error-L229"
    pyFile := "Python/importdl.c"
    pyFns := ["_Py_ext_module_loader_result_set_error"]
    statement := "_Py_ext_module_loader_result_set_error satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/importdl.c:229-277"
    status := .proven
    prop := ``c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_spec
    thm := some ``c_Python_importdl_c__Py_ext_module_loader_result_set_error_L229_thm },
  { id := "c-wp-Python-importdl-c-PyImport-GetModuleExportHooks-L376"
    pyFile := "Python/importdl.c"
    pyFns := ["_PyImport_GetModuleExportHooks"]
    statement := "_PyImport_GetModuleExportHooks satisfies exact postconditions on 2 branch path(s)"
    source := "Python/importdl.c:376-420"
    status := .proven
    prop := ``c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_spec
    thm := some ``c_Python_importdl_c__PyImport_GetModuleExportHooks_L376_thm },
  { id := "c-wp-Python-importdl-c-PyImport-RunModInitFunc-L424"
    pyFile := "Python/importdl.c"
    pyFns := ["_PyImport_RunModInitFunc"]
    statement := "_PyImport_RunModInitFunc satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/importdl.c:424-528"
    status := .proven
    prop := ``c_Python_importdl_c__PyImport_RunModInitFunc_L424_spec
    thm := some ``c_Python_importdl_c__PyImport_RunModInitFunc_L424_thm },
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-UseLabel-L65"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["_PyInstructionSequence_UseLabel"]
    statement := "_PyInstructionSequence_UseLabel satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/instruction_sequence.c:65-84"
    status := .proven
    prop := ``c_Python_instruction_sequence_c__PyInstructionSequence_UseLabel_L65_spec
    thm := some ``c_Python_instruction_sequence_c__PyInstructionSequence_UseLabel_L65_thm },
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-AddNested-L174"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["_PyInstructionSequence_AddNested"]
    statement := "_PyInstructionSequence_AddNested satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instruction_sequence.c:174-186"
    status := .proven
    prop := ``c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_spec
    thm := some ``c_Python_instruction_sequence_c__PyInstructionSequence_AddNested_L174_thm },
  { id := "c-wp-Python-instrumentation-c-Py-GetBaseCodeUnit-L638"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_GetBaseCodeUnit"]
    statement := "_Py_GetBaseCodeUnit satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/instrumentation.c:638-674"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_GetBaseCodeUnit_L638_spec
    thm := some ``c_Python_instrumentation_c__Py_GetBaseCodeUnit_L638_thm },
  { id := "c-wp-Python-instrumentation-c-de-instrument-L677"
    pyFile := "Python/instrumentation.c"
    pyFns := ["de_instrument"]
    statement := "de_instrument satisfies exact postconditions on 2 branch path(s)"
    source := "Python/instrumentation.c:677-705"
    status := .proven
    prop := ``c_Python_instrumentation_c_de_instrument_L677_spec
    thm := some ``c_Python_instrumentation_c_de_instrument_L677_thm }
]

end PyLean.CWP.CWave29ao
