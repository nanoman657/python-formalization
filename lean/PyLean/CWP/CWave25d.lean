import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave25d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/sysmodule.c:149-167` (`PySys_GetObject`). -/
def c_Python_sysmodule_c_PySys_GetObject_L149_fn : CFunc :=
  { name := "PySys_GetObject"
    pyFile := "Python/sysmodule.c"
    lineStart := 149
    lineEnd := 167
    params := ["name"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "sysdict" (.field (.field (.var "tstate") "interp") "sysdict")) (.seq (.ifElse (.binop .eq (.var "sysdict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "PyDict_GetItemStringRef" [(.var "sysdict"), (.var "name"), (.unop .addr (.var "value"))])) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored in PySys_GetObject()")])) .nop) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "value")])) (.ret (.var "value")))))))))) }

def c_Python_sysmodule_c_PySys_GetObject_L149_spec : Prop :=
  ∀ (h : CHeap) (a_name : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "sysdict") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_PySys_GetObject_L149_fn [a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemStringRef" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "sysdict"), a_name, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "sysdict") (CVal.int 0))).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Python_sysmodule_c_PySys_GetObject_L149_fn [a_name] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemStringRef" [(fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "sysdict"), a_name, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_3.2; (((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "interp") "sysdict") (CVal.int 0))).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Python_sysmodule_c_PySys_GetObject_L149_fn [a_name] h = CVal.null)))

theorem c_Python_sysmodule_c_PySys_GetObject_L149_thm : c_Python_sysmodule_c_PySys_GetObject_L149_spec := by unfold c_Python_sysmodule_c_PySys_GetObject_L149_spec c_Python_sysmodule_c_PySys_GetObject_L149_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:953-969` (`sys_getfilesystemencoding_impl`). -/
def c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_fn : CFunc :=
  { name := "sys_getfilesystemencoding_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 953
    lineEnd := 969
    params := ["module"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.var "interp")]) (.seq (.ifElse (.binop .eq (.call "wcscmp" [(.field (.var "config") "filesystem_encoding"), (.str "L\"utf-8\"")]) (.int 0)) (.ret (.call "get_utf8_unicode" [])) .nop) (.seq (.callAssign "u" "PyUnicode_FromWideChar" [(.field (.var "config") "filesystem_encoding"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "u") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyUnicode_InternImmortal" [(.var "interp"), (.unop .addr (.var "u"))])) (.ret (.var "u")))))))) }

def c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "wcscmp" [(fieldVal s_2.2 s_2.1 "filesystem_encoding"), (CVal.str "L\"utf-8\"")] s_2.2; let s_4 := defaultCEnv "get_utf8_unicode" [] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_fn [a_module] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "wcscmp" [(fieldVal s_2.2 s_2.1 "filesystem_encoding"), (CVal.str "L\"utf-8\"")] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromWideChar" [(fieldVal s_3.2 s_2.1 "filesystem_encoding"), (evalUnOp .neg (CVal.int 1))] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_fn [a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "wcscmp" [(fieldVal s_2.2 s_2.1 "filesystem_encoding"), (CVal.str "L\"utf-8\"")] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromWideChar" [(fieldVal s_3.2 s_2.1 "filesystem_encoding"), (evalUnOp .neg (CVal.int 1))] s_3.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_fn [a_module] h = s_4.1)))

theorem c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_thm : c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_spec := by unfold c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_spec c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:1983-2008` (`sys_getsizeof`). -/
def c_Python_sysmodule_c_sys_getsizeof_L1983_fn : CFunc :=
  { name := "sys_getsizeof"
    pyFile := "Python/sysmodule.c"
    lineStart := 1983
    lineEnd := 2008
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "object"), (.str "default"), (.int 0)])) (.seq (.assignLocal "dflt" (.int 0)) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O|O:getsizeof"), (.var "kwlist"), (.unop .addr (.var "o")), (.unop .addr (.var "dflt"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "size" "_PySys_GetSizeOf" [(.var "o")]) (.seq (.ifElse (.binop .and (.binop .eq (.var "size") (.unop .neg (.int 1))) (.call "_PyErr_Occurred" [(.var "tstate")])) (.ifElse (.binop .and (.binop .ne (.var "dflt") (.int 0)) (.call "_PyErr_ExceptionMatches" [(.var "tstate"), (.var "PyExc_TypeError")])) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.ret (.call "_Py_NewRef" [(.var "dflt")]))) (.ret (.int 0))) .nop) (.ret (.call "PyLong_FromSize_t" [(.var "size")])))))))) }

def c_Python_sysmodule_c_sys_getsizeof_L1983_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O|O:getsizeof"), (CVal.opaque "init_list" [(CVal.str "object"), (CVal.str "default"), (CVal.int 0)]), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_getsizeof_L1983_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O|O:getsizeof"), (CVal.opaque "init_list" [(CVal.str "object"), (CVal.str "default"), (CVal.int 0)]), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PySys_GetSizeOf" [CVal.null] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_3.2; let s_5 := defaultCEnv "_PyErr_ExceptionMatches" [s_1.1, CVal.null] s_4.2; let s_6 := defaultCEnv "_PyErr_Clear" [s_1.1] s_5.2; let s_7 := defaultCEnv "_Py_NewRef" [(CVal.int 0)] s_6.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) s_4.1)).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) s_5.1)).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_getsizeof_L1983_fn [a_self, a_args, a_kwds] h = s_7.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O|O:getsizeof"), (CVal.opaque "init_list" [(CVal.str "object"), (CVal.str "default"), (CVal.int 0)]), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PySys_GetSizeOf" [CVal.null] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_3.2; let s_5 := defaultCEnv "_PyErr_ExceptionMatches" [s_1.1, CVal.null] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) s_4.1)).truthy = true → ((evalBinOp .and (evalBinOp .ne (CVal.int 0) (CVal.int 0)) s_5.1)).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_getsizeof_L1983_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O|O:getsizeof"), (CVal.opaque "init_list" [(CVal.str "object"), (CVal.str "default"), (CVal.int 0)]), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PySys_GetSizeOf" [CVal.null] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [s_1.1] s_3.2; let s_5 := defaultCEnv "PyLong_FromSize_t" [s_3.1] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) s_4.1)).truthy = false → (callCFuncRet c_Python_sysmodule_c_sys_getsizeof_L1983_fn [a_self, a_args, a_kwds] h = s_5.1)))

theorem c_Python_sysmodule_c_sys_getsizeof_L1983_thm : c_Python_sysmodule_c_sys_getsizeof_L1983_spec := by unfold c_Python_sysmodule_c_sys_getsizeof_L1983_spec c_Python_sysmodule_c_sys_getsizeof_L1983_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:2734-2747` (`PyUnstable_PerfMapState_Fini`). -/
def c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_fn : CFunc :=
  { name := "PyUnstable_PerfMapState_Fini"
    pyFile := "Python/sysmodule.c"
    lineStart := 2734
    lineEnd := 2747
    params := []
    body := (.ifElse (.binop .ne (.field (.var "perf_map_state") "perf_map") (.int 0)) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "perf_map_state") "map_lock"), (.int 1)])) (.seq (.exprStmt (.call "fclose" [(.field (.var "perf_map_state") "perf_map")])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "perf_map_state") "map_lock")])) (.seq (.exprStmt (.call "PyThread_free_lock" [(.field (.var "perf_map_state") "map_lock")])) (.assignField (.var "perf_map_state") "perf_map" (.int 0)))))) .nop) }

def c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(fieldVal h CVal.null "map_lock"), (CVal.int 1)] h; let s_2 := defaultCEnv "fclose" [(fieldVal s_1.2 CVal.null "perf_map")] s_1.2; let s_3 := defaultCEnv "PyThread_release_lock" [(fieldVal s_2.2 CVal.null "map_lock")] s_2.2; let s_4 := defaultCEnv "PyThread_free_lock" [(fieldVal s_3.2 CVal.null "map_lock")] s_3.2; (((evalBinOp .ne (fieldVal h CVal.null "perf_map") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_fn [] h).fields = ((setFieldVal s_4.2 CVal.null "perf_map" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_fn [] h).exc = ((setFieldVal s_4.2 CVal.null "perf_map" (CVal.int 0))).exc))) ∧
    (((evalBinOp .ne (fieldVal h CVal.null "perf_map") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_fn [] h) = h))

theorem c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_thm : c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_spec := by unfold c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_spec c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3015-3036` (`list_stdlib_module_names`). -/
def c_Python_sysmodule_c_list_stdlib_module_names_L3015_fn (fuel : Nat) : CFunc :=
  { name := "list_stdlib_module_names"
    pyFile := "Python/sysmodule.c"
    lineStart := 3015
    lineEnd := 3036
    params := []
    body := (.seq (.assignLocal "len" (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0))) (.seq (.callAssign "names" "PyTuple_New" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "names") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.seq (.callAssign "name" "PyUnicode_FromString" [(.index (.var "_Py_stdlib_module_names") (.var "i"))]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "names")])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "names"), (.var "i"), (.var "name")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "set" "PyObject_CallFunction" [(.unop .addr (.var "PyFrozenSet_Type")), (.str "(O)"), (.var "names")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "names")])) (.ret (.var "set")))))))) }

def c_Python_sysmodule_c_list_stdlib_module_names_L3015_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap),
    (let s_1 := defaultCEnv "PyTuple_New" [(evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_sysmodule_c_list_stdlib_module_names_L3015_fn (fuel + 2)) [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0))] h; let s_2 := defaultCEnv "PyObject_CallFunction" [(evalUnOp .addr CVal.null), (CVal.str "(O)"), s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → (callCFuncRet (c_Python_sysmodule_c_list_stdlib_module_names_L3015_fn (fuel + 2)) [] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0))] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(indexVal s_1.2 CVal.null (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_sysmodule_c_list_stdlib_module_names_L3015_fn (fuel + 2)) [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0))] h; let s_2 := defaultCEnv "PyUnicode_FromString" [(indexVal s_1.2 CVal.null (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "PyTuple_SET_ITEM" [s_1.1, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "PyObject_CallFunction" [(evalUnOp .addr CVal.null), (CVal.str "(O)"), s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)))).truthy = false → (callCFuncRet (c_Python_sysmodule_c_list_stdlib_module_names_L3015_fn (fuel + 2)) [] h = s_4.1)))

theorem c_Python_sysmodule_c_list_stdlib_module_names_L3015_thm : c_Python_sysmodule_c_list_stdlib_module_names_L3015_spec := by unfold c_Python_sysmodule_c_list_stdlib_module_names_L3015_spec c_Python_sysmodule_c_list_stdlib_module_names_L3015_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3158-3186` (`get_warnoptions`). -/
def c_Python_sysmodule_c_get_warnoptions_L3158_fn : CFunc :=
  { name := "get_warnoptions"
    pyFile := "Python/sysmodule.c"
    lineStart := 3158
    lineEnd := 3186
    params := ["tstate"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:warnoptions" [])), (.unop .addr (.var "warnoptions"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "warnoptions") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "warnoptions")]), (.binop .shl (.int 1) (.int 25))]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "warnoptions")])) (.seq (.callAssign "warnoptions" "PyList_New" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "warnoptions") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.call "sys_set_object" [(.field (.var "tstate") "interp"), (.unop .addr (.opaque "_Py_ID:warnoptions" [])), (.var "warnoptions")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "warnoptions")])) (.ret (.int 0))) .nop)))) .nop) (.ret (.var "warnoptions")))) }

def c_Python_sysmodule_c_get_warnoptions_L3158_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_get_warnoptions_L3158_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyList_New" [(CVal.int 0)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_get_warnoptions_L3158_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyList_New" [(CVal.int 0)] s_4.2; let s_6 := defaultCEnv "sys_set_object" [(s_5.2.fields o_tstate "interp"), (evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), s_5.1] s_5.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = true → (callCFuncRet c_Python_sysmodule_c_get_warnoptions_L3158_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyList_New" [(CVal.int 0)] s_4.2; let s_6 := defaultCEnv "sys_set_object" [(s_5.2.fields o_tstate "interp"), (evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), s_5.1] s_5.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = false → (callCFuncRet c_Python_sysmodule_c_get_warnoptions_L3158_fn [(CVal.ptr o_tstate)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → (callCFuncRet c_Python_sysmodule_c_get_warnoptions_L3158_fn [(CVal.ptr o_tstate)] h = CVal.null)))

theorem c_Python_sysmodule_c_get_warnoptions_L3158_thm : c_Python_sysmodule_c_get_warnoptions_L3158_spec := by unfold c_Python_sysmodule_c_get_warnoptions_L3158_spec c_Python_sysmodule_c_get_warnoptions_L3158_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3188-3206` (`PySys_ResetWarnOptions`). -/
def c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn : CFunc :=
  { name := "PySys_ResetWarnOptions"
    pyFile := "Python/sysmodule.c"
    lineStart := 3188
    lineEnd := 3206
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.seq (.exprStmt (.call "_clear_preinit_entries" [(.unop .addr (.var "_preinit_warnoptions"))])) (.ret .void)) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:warnoptions" [])), (.unop .addr (.var "warnoptions"))]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret .void)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "warnoptions") (.int 0)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "warnoptions")]), (.binop .shl (.int 1) (.int 25))])) (.exprStmt (.call "PyList_SetSlice" [(.var "warnoptions"), (.int 0), (.call "PyList_GET_SIZE" [(.var "warnoptions")]), (.int 0)])) .nop) (.exprStmt (.call "Py_XDECREF" [(.var "warnoptions")])))))) }

def c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn [] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn [] h).exc = none ∧ callCFuncRet c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn [] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_3.2; let s_5 := defaultCEnv "PyList_GET_SIZE" [CVal.null] s_4.2; let s_6 := defaultCEnv "PyList_SetSlice" [CVal.null, (CVal.int 0), s_5.1, (CVal.int 0)] s_5.2; let s_7 := defaultCEnv "Py_XDECREF" [CVal.null] s_6.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_4.1)).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn [] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn [] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_3.2; let s_5 := defaultCEnv "Py_XDECREF" [CVal.null] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_4.1)).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn [] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn [] h).exc = (s_5.2).exc)))

theorem c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_thm : c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_spec := by unfold c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_spec c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3258-3270` (`PySys_HasWarnOptions`). -/
def c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_fn : CFunc :=
  { name := "PySys_HasWarnOptions"
    pyFile := "Python/sysmodule.c"
    lineStart := 3258
    lineEnd := 3270
    params := []
    body := (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:warnoptions" [])), (.unop .addr (.var "warnoptions"))]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.seq (.assignLocal "r" (.binop .and (.binop .and (.binop .ne (.var "warnoptions") (.int 0)) (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "warnoptions")]), (.binop .shl (.int 1) (.int 25))])) (.binop .gt (.call "PyList_GET_SIZE" [(.var "warnoptions")]) (.int 0)))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "warnoptions")])) (.ret (.var "r"))))) }

def c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_fn [] h).exc = none ∧ callCFuncRet c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:warnoptions" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 25))] s_2.2; let s_4 := defaultCEnv "PyList_GET_SIZE" [CVal.null] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_fn [] h = (evalBinOp .and (evalBinOp .and (evalBinOp .ne CVal.null (CVal.int 0)) s_3.1) (evalBinOp .gt s_4.1 (CVal.int 0))))))

theorem c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_thm : c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_spec := by unfold c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_spec c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3273-3301` (`get_xoptions`). -/
def c_Python_sysmodule_c_get_xoptions_L3273_fn : CFunc :=
  { name := "get_xoptions"
    pyFile := "Python/sysmodule.c"
    lineStart := 3273
    lineEnd := 3301
    params := ["tstate"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:_xoptions" [])), (.unop .addr (.var "xoptions"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "xoptions") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "xoptions")]), (.binop .shl (.int 1) (.int 29))]))) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "xoptions")])) (.seq (.callAssign "xoptions" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "xoptions") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.call "sys_set_object" [(.field (.var "tstate") "interp"), (.unop .addr (.opaque "_Py_ID:_xoptions" [])), (.var "xoptions")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "xoptions")])) (.ret (.int 0))) .nop)))) .nop) (.ret (.var "xoptions")))) }

def c_Python_sysmodule_c_get_xoptions_L3273_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat),
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:_xoptions" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_get_xoptions_L3273_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:_xoptions" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyDict_New" [] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_get_xoptions_L3273_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:_xoptions" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyDict_New" [] s_4.2; let s_6 := defaultCEnv "sys_set_object" [(s_5.2.fields o_tstate "interp"), (evalUnOp .addr (CVal.opaque "_Py_ID:_xoptions" [])), s_5.1] s_5.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = true → (callCFuncRet c_Python_sysmodule_c_get_xoptions_L3273_fn [(CVal.ptr o_tstate)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:_xoptions" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; let s_4 := defaultCEnv "Py_XDECREF" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyDict_New" [] s_4.2; let s_6 := defaultCEnv "sys_set_object" [(s_5.2.fields o_tstate "interp"), (evalUnOp .addr (CVal.opaque "_Py_ID:_xoptions" [])), s_5.1] s_5.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = true → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = false → (callCFuncRet c_Python_sysmodule_c_get_xoptions_L3273_fn [(CVal.ptr o_tstate)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:_xoptions" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq CVal.null (CVal.int 0)) (evalUnOp .not s_3.1))).truthy = false → (callCFuncRet c_Python_sysmodule_c_get_xoptions_L3273_fn [(CVal.ptr o_tstate)] h = CVal.null)))

theorem c_Python_sysmodule_c_get_xoptions_L3273_thm : c_Python_sysmodule_c_get_xoptions_L3273_spec := by unfold c_Python_sysmodule_c_get_xoptions_L3273_spec c_Python_sysmodule_c_get_xoptions_L3273_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3680-3723` (`make_version_info`). -/
def c_Python_sysmodule_c_make_version_info_L3680_fn : CFunc :=
  { name := "make_version_info"
    pyFile := "Python/sysmodule.c"
    lineStart := 3680
    lineEnd := 3723
    params := ["tstate"]
    body := (.seq (.assignLocal "pos" (.int 0)) (.seq (.callAssign "version_info" "PyStructSequence_New" [(.unop .addr (.var "VersionInfoType"))]) (.seq (.ifElse (.binop .eq (.var "version_info") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "s" (.str "final")) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "version_info"), (.binop .add (.var "pos") (.int 1)), (.call "PyLong_FromLong" [(.int 3)])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "version_info"), (.binop .add (.var "pos") (.int 1)), (.call "PyLong_FromLong" [(.int 15)])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "version_info"), (.binop .add (.var "pos") (.int 1)), (.call "PyLong_FromLong" [(.int 2)])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "version_info"), (.binop .add (.var "pos") (.int 1)), (.call "PyUnicode_FromString" [(.var "s")])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "version_info"), (.binop .add (.var "pos") (.int 1)), (.call "PyLong_FromLong" [(.int 0)])])) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "version_info"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 0))) .nop) (.ret (.var "version_info")))))))))))) }

def c_Python_sysmodule_c_make_version_info_L3680_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (let s_1 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_make_version_info_L3680_fn [a_tstate] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 3)] s_1.2; let s_3 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.int 15)] s_3.2; let s_5 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_4.1] s_4.2; let s_6 := defaultCEnv "PyLong_FromLong" [(CVal.int 2)] s_5.2; let s_7 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_6.1] s_6.2; let s_8 := defaultCEnv "PyUnicode_FromString" [(CVal.str "final")] s_7.2; let s_9 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_8.1] s_8.2; let s_10 := defaultCEnv "PyLong_FromLong" [(CVal.int 0)] s_9.2; let s_11 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_10.1] s_10.2; let s_12 := defaultCEnv "_PyErr_Occurred" [a_tstate] s_11.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_12.1).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_make_version_info_L3680_fn [a_tstate] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 3)] s_1.2; let s_3 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.int 15)] s_3.2; let s_5 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_4.1] s_4.2; let s_6 := defaultCEnv "PyLong_FromLong" [(CVal.int 2)] s_5.2; let s_7 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_6.1] s_6.2; let s_8 := defaultCEnv "PyUnicode_FromString" [(CVal.str "final")] s_7.2; let s_9 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_8.1] s_8.2; let s_10 := defaultCEnv "PyLong_FromLong" [(CVal.int 0)] s_9.2; let s_11 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_10.1] s_10.2; let s_12 := defaultCEnv "_PyErr_Occurred" [a_tstate] s_11.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_12.1).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c_make_version_info_L3680_fn [a_tstate] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 3)] s_1.2; let s_3 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.int 15)] s_3.2; let s_5 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_4.1] s_4.2; let s_6 := defaultCEnv "PyLong_FromLong" [(CVal.int 2)] s_5.2; let s_7 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_6.1] s_6.2; let s_8 := defaultCEnv "PyUnicode_FromString" [(CVal.str "final")] s_7.2; let s_9 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_8.1] s_8.2; let s_10 := defaultCEnv "PyLong_FromLong" [(CVal.int 0)] s_9.2; let s_11 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_10.1] s_10.2; let s_12 := defaultCEnv "_PyErr_Occurred" [a_tstate] s_11.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_12.1).truthy = false → (callCFuncRet c_Python_sysmodule_c_make_version_info_L3680_fn [a_tstate] h = s_1.1)))

theorem c_Python_sysmodule_c_make_version_info_L3680_thm : c_Python_sysmodule_c_make_version_info_L3680_spec := by unfold c_Python_sysmodule_c_make_version_info_L3680_spec c_Python_sysmodule_c_make_version_info_L3680_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:4505-4521` (`make_sys_argv`). -/
def c_Python_sysmodule_c_make_sys_argv_L4505_fn (fuel : Nat) : CFunc :=
  { name := "make_sys_argv"
    pyFile := "Python/sysmodule.c"
    lineStart := 4505
    lineEnd := 4521
    params := ["argc", "argv"]
    body := (.seq (.callAssign "list" "PyList_New" [(.var "argc")]) (.seq (.ifElse (.binop .eq (.var "list") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "argc")) (.seq (.seq (.callAssign "v" "PyUnicode_FromWideChar" [(.index (.var "argv") (.var "i")), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "list")])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyList_SET_ITEM" [(.var "list"), (.var "i"), (.var "v")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "list"))))) }

def c_Python_sysmodule_c_make_sys_argv_L4505_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_argc : CVal) (o_argv : Nat),
    (let s_1 := defaultCEnv "PyList_New" [a_argc] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_sysmodule_c_make_sys_argv_L4505_fn (fuel + 2)) [a_argc, (CVal.ptr o_argv)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [a_argc] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_argc)).truthy = false → (callCFuncRet (c_Python_sysmodule_c_make_sys_argv_L4505_fn (fuel + 2)) [a_argc, (CVal.ptr o_argv)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyList_New" [a_argc] h; let s_2 := defaultCEnv "PyUnicode_FromWideChar" [(s_1.2.arr o_argv 0), (evalUnOp .neg (CVal.int 1))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_argc)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_sysmodule_c_make_sys_argv_L4505_fn (fuel + 2)) [a_argc, (CVal.ptr o_argv)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [a_argc] h; let s_2 := defaultCEnv "PyUnicode_FromWideChar" [(s_1.2.arr o_argv 0), (evalUnOp .neg (CVal.int 1))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_argc)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_argc)).truthy = false → (callCFuncRet (c_Python_sysmodule_c_make_sys_argv_L4505_fn (fuel + 2)) [a_argc, (CVal.ptr o_argv)] h = s_1.1)))

theorem c_Python_sysmodule_c_make_sys_argv_L4505_thm : c_Python_sysmodule_c_make_sys_argv_L4505_spec := by unfold c_Python_sysmodule_c_make_sys_argv_L4505_spec c_Python_sysmodule_c_make_sys_argv_L4505_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:4687-4707` (`sys_format`). -/
def c_Python_sysmodule_c_sys_format_L4687_fn : CFunc :=
  { name := "sys_format"
    pyFile := "Python/sysmodule.c"
    lineStart := 4687
    lineEnd := 4707
    params := ["key", "fp", "format", "va"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.callAssign "message" "PyUnicode_FromFormatV" [(.var "format"), (.var "va")]) (.seq (.ifElse (.binop .ne (.var "message") (.int 0)) (.seq (.callAssign "file" "PySys_GetAttr" [(.var "key")]) (.seq (.ifElse (.binop .ne (.call "sys_pyfile_write_unicode" [(.var "message"), (.var "file")]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.seq (.callAssign "utf8" "PyUnicode_AsUTF8" [(.var "message")]) (.ifElse (.binop .ne (.var "utf8") (.int 0)) (.exprStmt (.call "fputs" [(.var "utf8"), (.var "fp")])) .nop))) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "file")])) (.exprStmt (.call "Py_DECREF" [(.var "message")]))))) .nop) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])))))) }

def c_Python_sysmodule_c_sys_format_L4687_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal) (a_fp : CVal) (a_format : CVal) (a_va : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormatV" [a_format, a_va] s_2.2; let s_4 := defaultCEnv "PySys_GetAttr" [a_key] s_3.2; let s_5 := defaultCEnv "sys_pyfile_write_unicode" [s_3.1, s_4.1] s_4.2; let s_6 := defaultCEnv "_PyErr_Clear" [s_1.1] s_5.2; let s_7 := defaultCEnv "PyUnicode_AsUTF8" [s_3.1] s_6.2; let s_8 := defaultCEnv "fputs" [s_7.1, a_fp] s_7.2; let s_9 := defaultCEnv "Py_XDECREF" [s_4.1] s_8.2; let s_10 := defaultCEnv "Py_DECREF" [s_3.1] s_9.2; let s_11 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_2.1] s_10.2; (((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_7.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_sys_format_L4687_fn [a_key, a_fp, a_format, a_va] h).fields = (s_11.2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_sys_format_L4687_fn [a_key, a_fp, a_format, a_va] h).exc = (s_11.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormatV" [a_format, a_va] s_2.2; let s_4 := defaultCEnv "PySys_GetAttr" [a_key] s_3.2; let s_5 := defaultCEnv "sys_pyfile_write_unicode" [s_3.1, s_4.1] s_4.2; let s_6 := defaultCEnv "_PyErr_Clear" [s_1.1] s_5.2; let s_7 := defaultCEnv "PyUnicode_AsUTF8" [s_3.1] s_6.2; let s_8 := defaultCEnv "Py_XDECREF" [s_4.1] s_7.2; let s_9 := defaultCEnv "Py_DECREF" [s_3.1] s_8.2; let s_10 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_2.1] s_9.2; (((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_7.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_sys_format_L4687_fn [a_key, a_fp, a_format, a_va] h).fields = (s_10.2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_sys_format_L4687_fn [a_key, a_fp, a_format, a_va] h).exc = (s_10.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormatV" [a_format, a_va] s_2.2; let s_4 := defaultCEnv "PySys_GetAttr" [a_key] s_3.2; let s_5 := defaultCEnv "sys_pyfile_write_unicode" [s_3.1, s_4.1] s_4.2; let s_6 := defaultCEnv "Py_XDECREF" [s_4.1] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_3.1] s_6.2; let s_8 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_2.1] s_7.2; (((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_sys_format_L4687_fn [a_key, a_fp, a_format, a_va] h).fields = (s_8.2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_sys_format_L4687_fn [a_key, a_fp, a_format, a_va] h).exc = (s_8.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromFormatV" [a_format, a_va] s_2.2; let s_4 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_2.1] s_3.2; (((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_sys_format_L4687_fn [a_key, a_fp, a_format, a_va] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_sys_format_L4687_fn [a_key, a_fp, a_format, a_va] h).exc = (s_4.2).exc)))

theorem c_Python_sysmodule_c_sys_format_L4687_thm : c_Python_sysmodule_c_sys_format_L4687_spec := by unfold c_Python_sysmodule_c_sys_format_L4687_spec c_Python_sysmodule_c_sys_format_L4687_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:4731-4752` (`_PySys_SetIntMaxStrDigits`). -/
def c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_fn : CFunc :=
  { name := "_PySys_SetIntMaxStrDigits"
    pyFile := "Python/sysmodule.c"
    lineStart := 4731
    lineEnd := 4752
    params := ["maxdigits"]
    body := (.seq (.ifElse (.binop .and (.binop .ne (.var "maxdigits") (.int 0)) (.binop .lt (.var "maxdigits") (.int 640))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "maxdigits must be >= %d or 0 for unlimited"), (.int 640)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "pos" (.int 17)) (.seq (.ifElse (.binop .lt (.call "_PySys_SetFlagInt" [(.var "pos"), (.var "maxdigits")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.exprStmt (.call "_Py_atomic_store_int" [(.unop .addr (.field (.field (.var "interp") "long_state") "max_str_digits")), (.var "maxdigits")])) (.seq (.exprStmt (.call "_Py_atomic_store_int" [(.unop .addr (.field (.field (.var "interp") "config") "int_max_str_digits")), (.var "maxdigits")])) (.ret (.int 0)))))))) }

def c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_spec : Prop :=
  ∀ (h : CHeap) (a_maxdigits : CVal),
    (((evalBinOp .and (evalBinOp .ne a_maxdigits (CVal.int 0)) (evalBinOp .lt a_maxdigits (CVal.int 640)))).truthy = true → ((callCFuncHeap c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_fn [a_maxdigits] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_fn [a_maxdigits] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PySys_SetFlagInt" [(CVal.int 17), a_maxdigits] h; (((evalBinOp .and (evalBinOp .ne a_maxdigits (CVal.int 0)) (evalBinOp .lt a_maxdigits (CVal.int 640)))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_fn [a_maxdigits] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PySys_SetFlagInt" [(CVal.int 17), a_maxdigits] h; (((evalBinOp .and (evalBinOp .ne a_maxdigits (CVal.int 0)) (evalBinOp .lt a_maxdigits (CVal.int 640)))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_fn [a_maxdigits] h = (CVal.int 0))))

theorem c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_thm : c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_spec := by unfold c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_spec c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:206-220` (`get_executor_lock_held`). -/
def c_Python_optimizer_c_get_executor_lock_held_L206_fn (fuel : Nat) : CFunc :=
  { name := "get_executor_lock_held"
    pyFile := "Python/optimizer.c"
    lineStart := 206
    lineEnd := 220
    params := ["code", "offset"]
    body := (.seq (.callAssign "code_len" "__cwp_Py_SIZE" [(.var "code")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.ifElse (.binop .and (.binop .eq (.field (.field (.index (.field (.var "code") "co_code_adaptive") (.var "i")) "op") "code") (.int 254)) (.binop .eq (.binop .mul (.var "i") (.int 2)) (.var "offset"))) (.seq (.assignLocal "oparg" (.field (.field (.index (.field (.var "code") "co_code_adaptive") (.var "i")) "op") "arg")) (.seq (.assignLocal "res" (.index (.field (.field (.var "code") "co_executors") "executors") (.var "oparg"))) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "res")])) (.ret (.var "res"))))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.call "_PyInstruction_GetLength" [(.var "code"), (.var "i")])))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "no executor at given byte offset")])) (.ret (.int 0))))) }

def c_Python_optimizer_c_get_executor_lock_held_L206_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_code : Nat) (a_offset : CVal),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = false → ((callCFuncHeap (c_Python_optimizer_c_get_executor_lock_held_L206_fn (fuel + 2)) [(CVal.ptr o_code), a_offset] h).exc.isSome = true ∧ callCFuncRet (c_Python_optimizer_c_get_executor_lock_held_L206_fn (fuel + 2)) [(CVal.ptr o_code), a_offset] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = true → ((evalBinOp .and (evalBinOp .eq (fieldVal h (fieldVal h (indexVal h (h.fields o_code "co_code_adaptive") (CVal.int 0)) "op") "code") (CVal.int 254)) (evalBinOp .eq (evalBinOp .mul (CVal.int 0) (CVal.int 2)) a_offset))).truthy = true → (callCFuncRet (c_Python_optimizer_c_get_executor_lock_held_L206_fn (fuel + 2)) [(CVal.ptr o_code), a_offset] h = (indexVal h (fieldVal h (h.fields o_code "co_executors") "executors") (fieldVal h (fieldVal h (indexVal h (h.fields o_code "co_code_adaptive") (CVal.int 0)) "op") "arg")))) ∧
    (let s_1 := defaultCEnv "_PyInstruction_GetLength" [(CVal.ptr o_code), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = true → ((evalBinOp .and (evalBinOp .eq (fieldVal h (fieldVal h (indexVal h (h.fields o_code "co_code_adaptive") (CVal.int 0)) "op") "code") (CVal.int 254)) (evalBinOp .eq (evalBinOp .mul (CVal.int 0) (CVal.int 2)) a_offset))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) s_1.1) (h.fields o_code "__size__"))).truthy = false → ((callCFuncHeap (c_Python_optimizer_c_get_executor_lock_held_L206_fn (fuel + 2)) [(CVal.ptr o_code), a_offset] h).exc.isSome = true ∧ callCFuncRet (c_Python_optimizer_c_get_executor_lock_held_L206_fn (fuel + 2)) [(CVal.ptr o_code), a_offset] h = (CVal.int 0))))

theorem c_Python_optimizer_c_get_executor_lock_held_L206_thm : c_Python_optimizer_c_get_executor_lock_held_L206_spec := by unfold c_Python_optimizer_c_get_executor_lock_held_L206_spec c_Python_optimizer_c_get_executor_lock_held_L206_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:2067-2089` (`write_str`). -/
def c_Python_optimizer_c_write_str_L2067_fn : CFunc :=
  { name := "write_str"
    pyFile := "Python/optimizer.c"
    lineStart := 2067
    lineEnd := 2089
    params := ["str", "out"]
    body := (.seq (.callAssign "encoded_obj" "PyUnicode_AsEncodedString" [(.var "str"), (.str "utf8"), (.str "strict")]) (.seq (.ifElse (.binop .eq (.var "encoded_obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret .void)) .nop) (.seq (.callAssign "encoded_str" "PyBytes_AsString" [(.var "encoded_obj")]) (.seq (.callAssign "encoded_size" "PyBytes_Size" [(.var "encoded_obj")]) (.seq (.assignLocal "truncated" (.int 0)) (.seq (.ifElse (.binop .gt (.var "encoded_size") (.int 24)) (.seq (.assignLocal "encoded_size" (.int 24)) (.assignLocal "truncated" (.int 1))) .nop) (.seq (.callAssign "size" "escape_angles" [(.var "encoded_str"), (.var "encoded_size"), (.var "buffer")]) (.seq (.exprStmt (.call "fwrite" [(.var "buffer"), (.int 1), (.var "size"), (.var "out")])) (.seq (.ifElse (.var "truncated") (.exprStmt (.call "fwrite" [(.str "..."), (.int 1), (.int 3), (.var "out")])) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "encoded_obj")]))))))))))) }

def c_Python_optimizer_c_write_str_L2067_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_out : CVal),
    (let s_1 := defaultCEnv "PyUnicode_AsEncodedString" [a_str, (CVal.str "utf8"), (CVal.str "strict")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_optimizer_c_write_str_L2067_fn [a_str, a_out] h).exc = none ∧ callCFuncRet c_Python_optimizer_c_write_str_L2067_fn [a_str, a_out] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsEncodedString" [a_str, (CVal.str "utf8"), (CVal.str "strict")] h; let s_2 := defaultCEnv "PyBytes_AsString" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyBytes_Size" [s_1.1] s_2.2; let s_4 := defaultCEnv "escape_angles" [s_2.1, (CVal.int 24), CVal.null] s_3.2; let s_5 := defaultCEnv "fwrite" [CVal.null, (CVal.int 1), s_4.1, a_out] s_4.2; let s_6 := defaultCEnv "fwrite" [(CVal.str "..."), (CVal.int 1), (CVal.int 3), a_out] s_5.2; let s_7 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_6.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_3.1 (CVal.int 24))).truthy = true → ((CVal.int 1)).truthy = true → ((callCFuncHeap c_Python_optimizer_c_write_str_L2067_fn [a_str, a_out] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_optimizer_c_write_str_L2067_fn [a_str, a_out] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsEncodedString" [a_str, (CVal.str "utf8"), (CVal.str "strict")] h; let s_2 := defaultCEnv "PyBytes_AsString" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyBytes_Size" [s_1.1] s_2.2; let s_4 := defaultCEnv "escape_angles" [s_2.1, s_3.1, CVal.null] s_3.2; let s_5 := defaultCEnv "fwrite" [CVal.null, (CVal.int 1), s_4.1, a_out] s_4.2; let s_6 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_5.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_3.1 (CVal.int 24))).truthy = false → ((CVal.int 0)).truthy = false → ((callCFuncHeap c_Python_optimizer_c_write_str_L2067_fn [a_str, a_out] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Python_optimizer_c_write_str_L2067_fn [a_str, a_out] h).exc = (s_6.2).exc)))

theorem c_Python_optimizer_c_write_str_L2067_thm : c_Python_optimizer_c_write_str_L2067_spec := by unfold c_Python_optimizer_c_write_str_L2067_spec c_Python_optimizer_c_write_str_L2067_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:2092-2107` (`find_line_number`). -/
def c_Python_optimizer_c_find_line_number_L2092_fn (fuel : Nat) : CFunc :=
  { name := "find_line_number"
    pyFile := "Python/optimizer.c"
    lineStart := 2092
    lineEnd := 2107
    params := ["code", "executor"]
    body := (.seq (.callAssign "code_len" "__cwp_Py_SIZE" [(.var "code")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "code") "co_code_adaptive") (.var "i")))) (.seq (.assignLocal "opcode" (.field (.field (.var "instr") "op") "code")) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 254)) (.seq (.assignLocal "exec" (.index (.field (.field (.var "code") "co_executors") "executors") (.field (.field (.var "instr") "op") "arg"))) (.ifElse (.binop .eq (.var "exec") (.var "executor")) (.ret (.call "PyCode_Addr2Line" [(.var "code"), (.binop .mul (.var "i") (.int 2))])) .nop)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.index (.var "_PyOpcode_Caches") (.field (.field (.call "_Py_GetBaseCodeUnit" [(.var "code"), (.var "i")]) "op") "code"))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .neg (.int 1))))) }

def c_Python_optimizer_c_find_line_number_L2092_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_code : Nat) (a_executor : CVal),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = false → (callCFuncRet (c_Python_optimizer_c_find_line_number_L2092_fn (fuel + 2)) [(CVal.ptr o_code), a_executor] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyCode_Addr2Line" [(CVal.ptr o_code), (evalBinOp .mul (CVal.int 0) (CVal.int 2))] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = true → ((evalBinOp .eq (fieldVal h (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_code "co_code_adaptive") (CVal.int 0))) "op") "code") (CVal.int 254))).truthy = true → ((evalBinOp .eq (indexVal h (fieldVal h (h.fields o_code "co_executors") "executors") (fieldVal h (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_code "co_code_adaptive") (CVal.int 0))) "op") "arg")) a_executor)).truthy = true → (callCFuncRet (c_Python_optimizer_c_find_line_number_L2092_fn (fuel + 2)) [(CVal.ptr o_code), a_executor] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_GetBaseCodeUnit" [(CVal.ptr o_code), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = true → ((evalBinOp .eq (fieldVal h (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_code "co_code_adaptive") (CVal.int 0))) "op") "code") (CVal.int 254))).truthy = true → ((evalBinOp .eq (indexVal h (fieldVal h (h.fields o_code "co_executors") "executors") (fieldVal h (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_code "co_code_adaptive") (CVal.int 0))) "op") "arg")) a_executor)).truthy = false → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (CVal.int 0) (indexVal s_1.2 CVal.null (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "op") "code"))) (CVal.int 1)) (h.fields o_code "__size__"))).truthy = false → (callCFuncRet (c_Python_optimizer_c_find_line_number_L2092_fn (fuel + 2)) [(CVal.ptr o_code), a_executor] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_GetBaseCodeUnit" [(CVal.ptr o_code), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = true → ((evalBinOp .eq (fieldVal h (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_code "co_code_adaptive") (CVal.int 0))) "op") "code") (CVal.int 254))).truthy = false → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (CVal.int 0) (indexVal s_1.2 CVal.null (fieldVal s_1.2 (fieldVal s_1.2 s_1.1 "op") "code"))) (CVal.int 1)) (h.fields o_code "__size__"))).truthy = false → (callCFuncRet (c_Python_optimizer_c_find_line_number_L2092_fn (fuel + 2)) [(CVal.ptr o_code), a_executor] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_optimizer_c_find_line_number_L2092_thm : c_Python_optimizer_c_find_line_number_L2092_spec := by unfold c_Python_optimizer_c_find_line_number_L2092_spec c_Python_optimizer_c_find_line_number_L2092_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:2159-2178` (`write_row_for_uop`). -/
def c_Python_optimizer_c_write_row_for_uop_L2159_fn : CFunc :=
  { name := "write_row_for_uop"
    pyFile := "Python/optimizer.c"
    lineStart := 2159
    lineEnd := 2178
    params := ["executor", "i", "out"]
    body := (.seq (.assignLocal "inst" (.unop .addr (.index (.field (.var "executor") "trace") (.var "i")))) (.seq (.assignLocal "opname" (.index (.var "_PyOpcode_uop_name") (.field (.var "inst") "opcode"))) (.seq (.callAssign "bg_color" "get_background_color" [(.var "inst"), (.field (.index (.field (.var "executor") "trace") (.int 0)) "execution_count")]) (.seq (.callAssign "color" "get_foreground_color" [(.var "inst"), (.field (.index (.field (.var "executor") "trace") (.int 0)) "execution_count")]) (.exprStmt (.call "fprintf" [(.var "out"), (.str "        <tr><td port=\\\"i%d\\\" border=\\\"1\\\" color=\\\"%s\\\" bgcolor=\\\"%s\\\" ><font col"), (.var "i"), (.var "color"), (.var "bg_color"), (.var "color"), (.var "opname")])))))) }

def c_Python_optimizer_c_write_row_for_uop_L2159_spec : Prop :=
  ∀ (h : CHeap) (o_executor : Nat) (i_i : Int) (a_out : CVal),
    (let s_1 := defaultCEnv "get_background_color" [(evalUnOp .addr (indexVal h (h.fields o_executor "trace") (CVal.int i_i))), (fieldVal h (indexVal h (h.fields o_executor "trace") (CVal.int 0)) "execution_count")] h; let s_2 := defaultCEnv "get_foreground_color" [(evalUnOp .addr (indexVal h (h.fields o_executor "trace") (CVal.int i_i))), (fieldVal s_1.2 (indexVal s_1.2 (s_1.2.fields o_executor "trace") (CVal.int 0)) "execution_count")] s_1.2; let s_3 := defaultCEnv "fprintf" [a_out, (CVal.str "        <tr><td port=\\\"i%d\\\" border=\\\"1\\\" color=\\\"%s\\\" bgcolor=\\\"%s\\\" ><font col"), (CVal.int i_i), s_2.1, s_1.1, s_2.1, (indexVal h CVal.null (fieldVal h (evalUnOp .addr (indexVal h (h.fields o_executor "trace") (CVal.int i_i))) "opcode"))] s_2.2; ((callCFuncHeap c_Python_optimizer_c_write_row_for_uop_L2159_fn [(CVal.ptr o_executor), (CVal.int i_i), a_out] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_optimizer_c_write_row_for_uop_L2159_fn [(CVal.ptr o_executor), (CVal.int i_i), a_out] h).exc = (s_3.2).exc))

theorem c_Python_optimizer_c_write_row_for_uop_L2159_thm : c_Python_optimizer_c_write_row_for_uop_L2159_spec := by unfold c_Python_optimizer_c_write_row_for_uop_L2159_spec c_Python_optimizer_c_write_row_for_uop_L2159_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:491-526` (`hamt_node_bitmap_new`). -/
def c_Python_hamt_c_hamt_node_bitmap_new_L491_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_bitmap_new"
    pyFile := "Python/hamt.c"
    lineStart := 491
    lineEnd := 526
    params := ["size"]
    body := (.seq (.ifElse (.binop .eq (.var "size") (.int 0)) (.ret (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.hamt_bitmap_node_empty" []))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "size") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .mod (.var "size") (.int 2)) (.int 0))])) (.seq (.callAssign "node" "_PyObject_GC_NewVar" [(.unop .addr (.var "_PyHamt_BitmapNode_Type")), (.var "size")]) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_SET_SIZE" [(.var "node"), (.var "size")])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.assignIndex (.field (.var "node") "b_array") (.var "i") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "node") "b_bitmap" (.int 0)) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/hamt.c"), (.int 523), (.var "node")])) (.ret (.var "node"))))))))))) }

def c_Python_hamt_c_hamt_node_bitmap_new_L491_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_size : CVal),
    (((evalBinOp .eq a_size (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_new_L491_fn (fuel + 2)) [a_size] h = (evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.hamt_bitmap_node_empty" [])))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), a_size] h; (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_new_L491_fn (fuel + 2)) [a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), a_size] h; (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_new_L491_fn (fuel + 2)) [a_size] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), a_size] h; (((evalBinOp .eq a_size (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_new_L491_fn (fuel + 2)) [a_size] h = s_1.1)))

theorem c_Python_hamt_c_hamt_node_bitmap_new_L491_thm : c_Python_hamt_c_hamt_node_bitmap_new_L491_spec := by unfold c_Python_hamt_c_hamt_node_bitmap_new_L491_spec c_Python_hamt_c_hamt_node_bitmap_new_L491_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:535-553` (`hamt_node_bitmap_clone`). -/
def c_Python_hamt_c_hamt_node_bitmap_clone_L535_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_bitmap_clone"
    pyFile := "Python/hamt.c"
    lineStart := 535
    lineEnd := 553
    params := ["node"]
    body := (.seq (.callAssign "clone" "hamt_node_bitmap_new" [(.call "__cwp_Py_SIZE" [(.var "node")])]) (.seq (.ifElse (.binop .eq (.var "clone") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_Py_SIZE" [(.var "node")])) (.seq (.assignIndex (.field (.var "clone") "b_array") (.var "i") (.call "__cwp_Py_XNewRef" [(.index (.field (.var "node") "b_array") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "clone") "b_bitmap" (.field (.var "node") "b_bitmap")) (.ret (.var "clone")))))) }

def c_Python_hamt_c_hamt_node_bitmap_clone_L535_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_node : Nat),
    (let s_1 := defaultCEnv "hamt_node_bitmap_new" [(h.fields o_node "__size__")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_clone_L535_fn (fuel + 2)) [(CVal.ptr o_node)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_node_bitmap_new" [(h.fields o_node "__size__")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_node "__size__"))).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_clone_L535_fn (fuel + 2)) [(CVal.ptr o_node)] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "hamt_node_bitmap_new" [(h.fields o_node "__size__")] h; let s_2 := defaultCEnv "__cwp_Py_XNewRef" [(indexVal s_1.2 (s_1.2.fields o_node "b_array") (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_node "__size__"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) ((setIndexVal s_2.2 (fieldVal s_1.2 s_1.1 "b_array") (CVal.int 0) s_2.1).fields o_node "__size__"))).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_clone_L535_fn (fuel + 2)) [(CVal.ptr o_node)] h = s_1.1)))

theorem c_Python_hamt_c_hamt_node_bitmap_clone_L535_thm : c_Python_hamt_c_hamt_node_bitmap_clone_L535_spec := by unfold c_Python_hamt_c_hamt_node_bitmap_clone_L535_spec c_Python_hamt_c_hamt_node_bitmap_clone_L535_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:556-583` (`hamt_node_bitmap_clone_without`). -/
def c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_bitmap_clone_without"
    pyFile := "Python/hamt.c"
    lineStart := 556
    lineEnd := 583
    params := ["o", "bit"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.var "bit") (.field (.var "o") "b_bitmap"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.call "hamt_node_bitmap_count" [(.var "o")]) (.int 1))])) (.seq (.callAssign "new" "hamt_node_bitmap_new" [(.binop .sub (.call "__cwp_Py_SIZE" [(.var "o")]) (.int 2))]) (.seq (.ifElse (.binop .eq (.var "new") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "idx" "hamt_bitindex" [(.field (.var "o") "b_bitmap"), (.var "bit")]) (.seq (.assignLocal "key_idx" (.binop .mul (.int 2) (.var "idx"))) (.seq (.assignLocal "val_idx" (.binop .add (.var "key_idx") (.int 1))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "key_idx")) (.seq (.assignIndex (.field (.var "new") "b_array") (.var "i") (.call "__cwp_Py_XNewRef" [(.index (.field (.var "o") "b_array") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.call "__cwp_Py_SIZE" [(.var "o")]) (.int 0)) (.binop .le (.call "__cwp_Py_SIZE" [(.var "o")]) (.int 32)))])) (.seq (.seq (.assignLocal "i" (.binop .add (.var "val_idx") (.int 1))) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_Py_SIZE" [(.var "o")])) (.seq (.assignIndex (.field (.var "new") "b_array") (.binop .sub (.var "i") (.int 2)) (.call "__cwp_Py_XNewRef" [(.index (.field (.var "o") "b_array") (.var "i"))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "new") "b_bitmap" (.binop .band (.field (.var "o") "b_bitmap") (.unop .bnot (.var "bit")))) (.ret (.var "new"))))))))))))) }

def c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_o : Nat) (a_bit : CVal),
    (let s_1 := defaultCEnv "hamt_node_bitmap_count" [(CVal.ptr o_o)] h; let s_2 := defaultCEnv "hamt_node_bitmap_new" [(evalBinOp .sub (s_1.2.fields o_o "__size__") (CVal.int 2))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_fn (fuel + 2)) [(CVal.ptr o_o), a_bit] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_node_bitmap_count" [(CVal.ptr o_o)] h; let s_2 := defaultCEnv "hamt_node_bitmap_new" [(evalBinOp .sub (s_1.2.fields o_o "__size__") (CVal.int 2))] s_1.2; let s_3 := defaultCEnv "hamt_bitindex" [(s_2.2.fields o_o "b_bitmap"), a_bit] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .mul (CVal.int 2) s_3.1))).truthy = false → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (evalBinOp .mul (CVal.int 2) s_3.1) (CVal.int 1)) (CVal.int 1)) (s_3.2.fields o_o "__size__"))).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_fn (fuel + 2)) [(CVal.ptr o_o), a_bit] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "hamt_node_bitmap_count" [(CVal.ptr o_o)] h; let s_2 := defaultCEnv "hamt_node_bitmap_new" [(evalBinOp .sub (s_1.2.fields o_o "__size__") (CVal.int 2))] s_1.2; let s_3 := defaultCEnv "hamt_bitindex" [(s_2.2.fields o_o "b_bitmap"), a_bit] s_2.2; let s_4 := defaultCEnv "__cwp_Py_XNewRef" [(indexVal s_3.2 (s_3.2.fields o_o "b_array") (evalBinOp .add (evalBinOp .add (evalBinOp .mul (CVal.int 2) s_3.1) (CVal.int 1)) (CVal.int 1)))] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .mul (CVal.int 2) s_3.1))).truthy = false → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (evalBinOp .mul (CVal.int 2) s_3.1) (CVal.int 1)) (CVal.int 1)) (s_3.2.fields o_o "__size__"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (evalBinOp .add (evalBinOp .mul (CVal.int 2) s_3.1) (CVal.int 1)) (CVal.int 1)) (CVal.int 1)) ((setIndexVal s_4.2 (fieldVal s_3.2 s_2.1 "b_array") (evalBinOp .sub (evalBinOp .add (evalBinOp .add (evalBinOp .mul (CVal.int 2) s_3.1) (CVal.int 1)) (CVal.int 1)) (CVal.int 2)) s_4.1).fields o_o "__size__"))).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_fn (fuel + 2)) [(CVal.ptr o_o), a_bit] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "hamt_node_bitmap_count" [(CVal.ptr o_o)] h; let s_2 := defaultCEnv "hamt_node_bitmap_new" [(evalBinOp .sub (s_1.2.fields o_o "__size__") (CVal.int 2))] s_1.2; let s_3 := defaultCEnv "hamt_bitindex" [(s_2.2.fields o_o "b_bitmap"), a_bit] s_2.2; let s_4 := defaultCEnv "__cwp_Py_XNewRef" [(indexVal s_3.2 (s_3.2.fields o_o "b_array") (CVal.int 0))] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .mul (CVal.int 2) s_3.1))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .mul (CVal.int 2) s_3.1))).truthy = false → ((evalBinOp .lt (evalBinOp .add (evalBinOp .add (evalBinOp .mul (CVal.int 2) s_3.1) (CVal.int 1)) (CVal.int 1)) ((setIndexVal s_4.2 (fieldVal s_3.2 s_2.1 "b_array") (CVal.int 0) s_4.1).fields o_o "__size__"))).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_fn (fuel + 2)) [(CVal.ptr o_o), a_bit] h = s_2.1)))

theorem c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_thm : c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_spec := by unfold c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_spec c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:1044-1092` (`hamt_node_bitmap_find`). -/
def c_Python_hamt_c_hamt_node_bitmap_find_L1044_fn : CFunc :=
  { name := "hamt_node_bitmap_find"
    pyFile := "Python/hamt.c"
    lineStart := 1044
    lineEnd := 1092
    params := ["self", "shift", "hash", "key", "val"]
    body := (.seq (.callAssign "bit" "hamt_bitpos" [(.var "hash"), (.var "shift")]) (.seq (.ifElse (.binop .eq (.binop .band (.field (.var "self") "b_bitmap") (.var "bit")) (.int 0)) (.ret (.int 1)) .nop) (.seq (.callAssign "idx" "hamt_bitindex" [(.field (.var "self") "b_bitmap"), (.var "bit")]) (.seq (.assignLocal "key_idx" (.binop .mul (.var "idx") (.int 2))) (.seq (.assignLocal "val_idx" (.binop .add (.var "key_idx") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "val_idx") (.call "__cwp_Py_SIZE" [(.var "self")]))])) (.seq (.assignLocal "key_or_null" (.index (.field (.var "self") "b_array") (.var "key_idx"))) (.seq (.assignLocal "val_or_node" (.index (.field (.var "self") "b_array") (.var "val_idx"))) (.seq (.ifElse (.binop .eq (.var "key_or_null") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "val_or_node") (.int 0))])) (.ret (.call "hamt_node_find" [(.var "val_or_node"), (.binop .add (.var "shift") (.int 5)), (.var "hash"), (.var "key"), (.var "val")]))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "key") (.int 0))])) (.seq (.callAssign "comp_err" "PyObject_RichCompareBool" [(.var "key"), (.var "key_or_null"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "comp_err") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "comp_err") (.int 1)) (.seq (.exprStmt (.var "val_or_node")) (.ret (.int 2))) .nop) (.ret (.int 1))))))))))))))) }

def c_Python_hamt_c_hamt_node_bitmap_find_L1044_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_shift : CVal) (a_hash : CVal) (a_key : CVal) (a_val : CVal),
    (let s_1 := defaultCEnv "hamt_bitpos" [a_hash, a_shift] h; (((evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "b_bitmap") s_1.1) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_bitmap_find_L1044_fn [(CVal.ptr o_self), a_shift, a_hash, a_key, a_val] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "hamt_bitpos" [a_hash, a_shift] h; let s_2 := defaultCEnv "hamt_bitindex" [(s_1.2.fields o_self "b_bitmap"), s_1.1] s_1.2; let s_3 := defaultCEnv "hamt_node_find" [(indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .add (evalBinOp .mul s_2.1 (CVal.int 2)) (CVal.int 1))), (evalBinOp .add a_shift (CVal.int 5)), a_hash, a_key, a_val] s_2.2; (((evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "b_bitmap") s_1.1) (CVal.int 0))).truthy = false → ((evalBinOp .eq (indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .mul s_2.1 (CVal.int 2))) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_bitmap_find_L1044_fn [(CVal.ptr o_self), a_shift, a_hash, a_key, a_val] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "hamt_bitpos" [a_hash, a_shift] h; let s_2 := defaultCEnv "hamt_bitindex" [(s_1.2.fields o_self "b_bitmap"), s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_RichCompareBool" [a_key, (indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .mul s_2.1 (CVal.int 2))), (CVal.int 2)] s_2.2; (((evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "b_bitmap") s_1.1) (CVal.int 0))).truthy = false → ((evalBinOp .eq (indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .mul s_2.1 (CVal.int 2))) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_bitmap_find_L1044_fn [(CVal.ptr o_self), a_shift, a_hash, a_key, a_val] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_bitpos" [a_hash, a_shift] h; let s_2 := defaultCEnv "hamt_bitindex" [(s_1.2.fields o_self "b_bitmap"), s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_RichCompareBool" [a_key, (indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .mul s_2.1 (CVal.int 2))), (CVal.int 2)] s_2.2; (((evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "b_bitmap") s_1.1) (CVal.int 0))).truthy = false → ((evalBinOp .eq (indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .mul s_2.1 (CVal.int 2))) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 1))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_node_bitmap_find_L1044_fn [(CVal.ptr o_self), a_shift, a_hash, a_key, a_val] h = (CVal.int 2)))) ∧
    (let s_1 := defaultCEnv "hamt_bitpos" [a_hash, a_shift] h; let s_2 := defaultCEnv "hamt_bitindex" [(s_1.2.fields o_self "b_bitmap"), s_1.1] s_1.2; let s_3 := defaultCEnv "PyObject_RichCompareBool" [a_key, (indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .mul s_2.1 (CVal.int 2))), (CVal.int 2)] s_2.2; (((evalBinOp .eq (evalBinOp .band (s_1.2.fields o_self "b_bitmap") s_1.1) (CVal.int 0))).truthy = false → ((evalBinOp .eq (indexVal s_2.2 (s_2.2.fields o_self "b_array") (evalBinOp .mul s_2.1 (CVal.int 2))) (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 1))).truthy = false → (callCFuncRet c_Python_hamt_c_hamt_node_bitmap_find_L1044_fn [(CVal.ptr o_self), a_shift, a_hash, a_key, a_val] h = (CVal.int 1))))

theorem c_Python_hamt_c_hamt_node_bitmap_find_L1044_thm : c_Python_hamt_c_hamt_node_bitmap_find_L1044_spec := by unfold c_Python_hamt_c_hamt_node_bitmap_find_L1044_spec c_Python_hamt_c_hamt_node_bitmap_find_L1044_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:1216-1242` (`hamt_node_collision_new`). -/
def c_Python_hamt_c_hamt_node_collision_new_L1216_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_collision_new"
    pyFile := "Python/hamt.c"
    lineStart := 1216
    lineEnd := 1242
    params := ["hash", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "size") (.int 4))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .mod (.var "size") (.int 2)) (.int 0))])) (.seq (.callAssign "node" "_PyObject_GC_NewVar" [(.unop .addr (.var "_PyHamt_CollisionNode_Type")), (.var "size")]) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.assignIndex (.field (.var "node") "c_array") (.var "i") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_Py_SET_SIZE" [(.var "node"), (.var "size")])) (.seq (.assignField (.var "node") "c_hash" (.var "hash")) (.seq (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/hamt.c"), (.int 1239), (.var "node")])) (.ret (.var "node")))))))))) }

def c_Python_hamt_c_hamt_node_collision_new_L1216_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_hash : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), a_size] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_new_L1216_fn (fuel + 2)) [a_hash, a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), a_size] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_new_L1216_fn (fuel + 2)) [a_hash, a_size] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_NewVar" [(evalUnOp .addr CVal.null), a_size] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_new_L1216_fn (fuel + 2)) [a_hash, a_size] h = s_1.1)))

theorem c_Python_hamt_c_hamt_node_collision_new_L1216_thm : c_Python_hamt_c_hamt_node_collision_new_L1216_spec := by unfold c_Python_hamt_c_hamt_node_collision_new_L1216_spec c_Python_hamt_c_hamt_node_collision_new_L1216_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:266-277` (`executor_clear_exits`). -/
def c_Python_optimizer_c_executor_clear_exits_L266_fn (fuel : Nat) : CFunc :=
  { name := "executor_clear_exits"
    pyFile := "Python/optimizer.c"
    lineStart := 266
    lineEnd := 277
    params := ["executor"]
    body := (.seq (.callAssign "cold" "_PyExecutor_GetColdExecutor" []) (.seq (.callAssign "cold_dynamic" "_PyExecutor_GetColdDynamicExecutor" []) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "executor") "exit_count")) (.seq (.seq (.assignLocal "exit" (.unop .addr (.index (.field (.var "executor") "exits") (.var "i")))) (.seq (.assignField (.var "exit") "temperature" (.call "initial_unreachable_backoff_counter" [])) (.seq (.assignLocal "old" (.field (.index (.field (.var "executor") "exits") (.var "i")) "executor")) (.seq (.assignField (.var "exit") "executor" (.ite (.field (.var "exit") "is_dynamic") (.var "cold_dynamic") (.var "cold"))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "old")])))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))))) }

def c_Python_optimizer_c_executor_clear_exits_L266_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_executor : Nat),
    (let s_1 := defaultCEnv "_PyExecutor_GetColdExecutor" [] h; let s_2 := defaultCEnv "_PyExecutor_GetColdDynamicExecutor" [] s_1.2; (((evalBinOp .lt (CVal.int 0) (s_2.2.fields o_executor "exit_count"))).truthy = false → ((callCFuncHeap (c_Python_optimizer_c_executor_clear_exits_L266_fn (fuel + 2)) [(CVal.ptr o_executor)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_optimizer_c_executor_clear_exits_L266_fn (fuel + 2)) [(CVal.ptr o_executor)] h).exc = (s_2.2).exc)))

theorem c_Python_optimizer_c_executor_clear_exits_L266_thm : c_Python_optimizer_c_executor_clear_exits_L266_spec := by unfold c_Python_optimizer_c_executor_clear_exits_L266_spec c_Python_optimizer_c_executor_clear_exits_L266_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:320-330` (`add_to_pending_deletion_list`). -/
def c_Python_optimizer_c_add_to_pending_deletion_list_L320_fn : CFunc :=
  { name := "add_to_pending_deletion_list"
    pyFile := "Python/optimizer.c"
    lineStart := 320
    lineEnd := 330
    params := ["self"]
    body := (.seq (.ifElse (.field (.field (.var "self") "vm_data") "pending_deletion") (.ret .void) .nop) (.seq (.assignField (.field (.var "self") "vm_data") "pending_deletion" (.int 1)) (.seq (.callAssign "interp" "PyInterpreterState_Get" []) (.seq (.assignField (.field (.field (.var "self") "vm_data") "links") "previous" (.int 0)) (.seq (.assignField (.field (.field (.var "self") "vm_data") "links") "next" (.field (.var "interp") "executor_deletion_list_head")) (.assignField (.var "interp") "executor_deletion_list_head" (.var "self"))))))) }

def c_Python_optimizer_c_add_to_pending_deletion_list_L320_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((fieldVal h (h.fields o_self "vm_data") "pending_deletion")).truthy = true → (callCFuncRet c_Python_optimizer_c_add_to_pending_deletion_list_L320_fn [(CVal.ptr o_self)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "PyInterpreterState_Get" [] (setFieldVal h (h.fields o_self "vm_data") "pending_deletion" (CVal.int 1)); (((fieldVal h (h.fields o_self "vm_data") "pending_deletion")).truthy = false → ((callCFuncHeap c_Python_optimizer_c_add_to_pending_deletion_list_L320_fn [(CVal.ptr o_self)] h).fields = ((setFieldVal (setFieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "vm_data") "links") "previous" (CVal.int 0)) (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "vm_data") "links") "previous" (CVal.int 0)) ((setFieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "vm_data") "links") "previous" (CVal.int 0)).fields o_self "vm_data") "links") "next" (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "vm_data") "links") "previous" (CVal.int 0)) s_1.1 "executor_deletion_list_head")) s_1.1 "executor_deletion_list_head" (CVal.ptr o_self))).fields ∧ (callCFuncHeap c_Python_optimizer_c_add_to_pending_deletion_list_L320_fn [(CVal.ptr o_self)] h).exc = ((setFieldVal (setFieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "vm_data") "links") "previous" (CVal.int 0)) (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "vm_data") "links") "previous" (CVal.int 0)) ((setFieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "vm_data") "links") "previous" (CVal.int 0)).fields o_self "vm_data") "links") "next" (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "vm_data") "links") "previous" (CVal.int 0)) s_1.1 "executor_deletion_list_head")) s_1.1 "executor_deletion_list_head" (CVal.ptr o_self))).exc)))

theorem c_Python_optimizer_c_add_to_pending_deletion_list_L320_thm : c_Python_optimizer_c_add_to_pending_deletion_list_L320_spec := by unfold c_Python_optimizer_c_add_to_pending_deletion_list_L320_spec c_Python_optimizer_c_add_to_pending_deletion_list_L320_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:1324-1334` (`count_exits`). -/
def c_Python_optimizer_c_count_exits_L1324_fn (fuel : Nat) : CFunc :=
  { name := "count_exits"
    pyFile := "Python/optimizer.c"
    lineStart := 1324
    lineEnd := 1334
    params := ["buffer", "length"]
    body := (.seq (.assignLocal "exit_count" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.assignLocal "base_opcode" (.index (.var "_PyUop_Uncached") (.field (.index (.var "buffer") (.var "i")) "opcode"))) (.ifElse (.binop .or (.binop .eq (.var "base_opcode") (.int 300)) (.binop .eq (.var "base_opcode") (.int 405))) (.assignLocal "exit_count" (.binop .add (.var "exit_count") (.int 1))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "exit_count")))) }

def c_Python_optimizer_c_count_exits_L1324_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_buffer : Nat) (a_length : CVal),
    (((evalBinOp .lt (CVal.int 0) a_length)).truthy = false → (callCFuncRet (c_Python_optimizer_c_count_exits_L1324_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) a_length)).truthy = true → ((evalBinOp .or (evalBinOp .eq (indexVal h CVal.null (fieldVal h (h.arr o_buffer 0) "opcode")) (CVal.int 300)) (evalBinOp .eq (indexVal h CVal.null (fieldVal h (h.arr o_buffer 0) "opcode")) (CVal.int 405)))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_length)).truthy = false → (callCFuncRet (c_Python_optimizer_c_count_exits_L1324_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h = (evalBinOp .add (CVal.int 0) (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) a_length)).truthy = true → ((evalBinOp .or (evalBinOp .eq (indexVal h CVal.null (fieldVal h (h.arr o_buffer 0) "opcode")) (CVal.int 300)) (evalBinOp .eq (indexVal h CVal.null (fieldVal h (h.arr o_buffer 0) "opcode")) (CVal.int 405)))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_length)).truthy = false → (callCFuncRet (c_Python_optimizer_c_count_exits_L1324_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h = (CVal.int 0)))

theorem c_Python_optimizer_c_count_exits_L1324_thm : c_Python_optimizer_c_count_exits_L1324_spec := by unfold c_Python_optimizer_c_count_exits_L1324_spec c_Python_optimizer_c_count_exits_L1324_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:1341-1353` (`get_cached_entries_for_side_exit`). -/
def c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_fn (fuel : Nat) : CFunc :=
  { name := "get_cached_entries_for_side_exit"
    pyFile := "Python/optimizer.c"
    lineStart := 1341
    lineEnd := 1353
    params := ["inst"]
    body := (.seq (.assignLocal "base_opcode" (.index (.var "_PyUop_Uncached") (.field (.var "inst") "opcode"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "base_opcode") (.int 0))])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .le (.var "i") (.int 3)) (.seq (.seq (.assignLocal "entry" (.unop .addr (.index (.field (.index (.var "_PyUop_Caching") (.var "base_opcode")) "entries") (.var "i")))) (.ifElse (.binop .eq (.field (.var "entry") "opcode") (.field (.var "inst") "opcode")) (.ret (.field (.var "entry") "exit")) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) }

def c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_inst : Nat),
    (((evalBinOp .le (CVal.int 0) (CVal.int 3))).truthy = true → ((evalBinOp .eq (fieldVal h (evalUnOp .addr (indexVal h (fieldVal h (indexVal h CVal.null (indexVal h CVal.null (h.fields o_inst "opcode"))) "entries") (CVal.int 0))) "opcode") (h.fields o_inst "opcode"))).truthy = true → (callCFuncRet (c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_fn (fuel + 2)) [(CVal.ptr o_inst)] h = (fieldVal h (evalUnOp .addr (indexVal h (fieldVal h (indexVal h CVal.null (indexVal h CVal.null (h.fields o_inst "opcode"))) "entries") (CVal.int 0))) "exit")))

theorem c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_thm : c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_spec := by unfold c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_spec c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:1623-1637` (`effective_trace_length`). -/
def c_Python_optimizer_c_effective_trace_length_L1623_fn (fuel : Nat) : CFunc :=
  { name := "effective_trace_length"
    pyFile := "Python/optimizer.c"
    lineStart := 1623
    lineEnd := 1637
    params := ["buffer", "length"]
    body := (.seq (.assignLocal "nop_count" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.assignLocal "opcode" (.field (.index (.var "buffer") (.var "i")) "opcode")) (.seq (.ifElse (.binop .eq (.var "opcode") (.int 25)) (.assignLocal "nop_count" (.binop .add (.var "nop_count") (.int 1))) .nop) (.ifElse (.call "is_terminator" [(.unop .addr (.index (.var "buffer") (.var "i")))]) (.ret (.binop .sub (.binop .add (.var "i") (.int 1)) (.var "nop_count"))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "No terminating instruction")])) (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))) }

def c_Python_optimizer_c_effective_trace_length_L1623_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_buffer : Nat) (a_length : CVal),
    (let s_1 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "No terminating instruction")] h; (((evalBinOp .lt (CVal.int 0) a_length)).truthy = false → ((callCFuncHeap (c_Python_optimizer_c_effective_trace_length_L1623_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_optimizer_c_effective_trace_length_L1623_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "is_terminator" [(evalUnOp .addr (h.arr o_buffer 0))] h; (((evalBinOp .lt (CVal.int 0) a_length)).truthy = true → ((evalBinOp .eq (fieldVal h (h.arr o_buffer 0) "opcode") (CVal.int 25))).truthy = true → (s_1.1).truthy = true → (callCFuncRet (c_Python_optimizer_c_effective_trace_length_L1623_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h = (evalBinOp .sub (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .add (CVal.int 0) (CVal.int 1)))))) ∧
    (let s_1 := defaultCEnv "is_terminator" [(evalUnOp .addr (h.arr o_buffer 0))] h; let s_2 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "No terminating instruction")] s_1.2; (((evalBinOp .lt (CVal.int 0) a_length)).truthy = true → ((evalBinOp .eq (fieldVal h (h.arr o_buffer 0) "opcode") (CVal.int 25))).truthy = true → (s_1.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_length)).truthy = false → ((callCFuncHeap (c_Python_optimizer_c_effective_trace_length_L1623_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_optimizer_c_effective_trace_length_L1623_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "is_terminator" [(evalUnOp .addr (h.arr o_buffer 0))] h; (((evalBinOp .lt (CVal.int 0) a_length)).truthy = true → ((evalBinOp .eq (fieldVal h (h.arr o_buffer 0) "opcode") (CVal.int 25))).truthy = false → (s_1.1).truthy = true → (callCFuncRet (c_Python_optimizer_c_effective_trace_length_L1623_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h = (evalBinOp .sub (evalBinOp .add (CVal.int 0) (CVal.int 1)) (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "is_terminator" [(evalUnOp .addr (h.arr o_buffer 0))] h; let s_2 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "No terminating instruction")] s_1.2; (((evalBinOp .lt (CVal.int 0) a_length)).truthy = true → ((evalBinOp .eq (fieldVal h (h.arr o_buffer 0) "opcode") (CVal.int 25))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_length)).truthy = false → ((callCFuncHeap (c_Python_optimizer_c_effective_trace_length_L1623_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_optimizer_c_effective_trace_length_L1623_fn (fuel + 2)) [(CVal.ptr o_buffer), a_length] h).exc = (s_2.2).exc)))

theorem c_Python_optimizer_c_effective_trace_length_L1623_thm : c_Python_optimizer_c_effective_trace_length_L1623_spec := by unfold c_Python_optimizer_c_effective_trace_length_L1623_spec c_Python_optimizer_c_effective_trace_length_L1623_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:1642-1683` (`stack_allocate`). -/
def c_Python_optimizer_c_stack_allocate_L1642_fn (fuel : Nat) : CFunc :=
  { name := "stack_allocate"
    pyFile := "Python/optimizer.c"
    lineStart := 1642
    lineEnd := 1683
    params := ["buffer", "output", "length"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.index (.var "buffer") (.int 0)) "opcode") (.int 618))])) (.seq (.ifElse (.binop .eq (.var "buffer") (.var "output")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.assignIndex (.var "buffer") (.binop .add (.var "i") (.binop .add (.int 2500) (.int 10))) (.index (.var "buffer") (.var "i"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.assignLocal "buffer" (.binop .add (.var "buffer") (.binop .add (.int 2500) (.int 10))))) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .add (.var "output") (.binop .add (.int 2500) (.int 10))) (.var "buffer"))]))) (.seq (.assignLocal "depth" (.int 0)) (.seq (.assignLocal "write" (.var "output")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.assignLocal "uop" (.field (.index (.var "buffer") (.var "i")) "opcode")) (.seq (.ifElse (.binop .eq (.var "uop") (.int 25)) .nop .nop) (.seq (.assignLocal "new_depth" (.index (.field (.index (.var "_PyUop_Caching") (.var "uop")) "best") (.var "depth"))) (.seq (.ifElse (.binop .ne (.var "new_depth") (.var "depth")) (.seq (.assignField (.var "write") "opcode" (.index (.index (.var "_PyUop_SpillsAndReloads") (.var "depth")) (.var "new_depth"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "write") "opcode") (.int 0))])) (.seq (.assignField (.var "write") "format" (.int 0)) (.seq (.assignField (.var "write") "oparg" (.int 0)) (.seq (.assignField (.field (.var "write") "") "target" (.int 0)) (.seq (.assignLocal "write" (.binop .add (.var "write") (.int 1))) (.assignLocal "depth" (.var "new_depth")))))))) .nop) (.seq (.exprStmt (.index (.var "buffer") (.var "i"))) (.seq (.assignLocal "new_opcode" (.field (.index (.field (.index (.var "_PyUop_Caching") (.var "uop")) "entries") (.var "depth")) "opcode")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "new_opcode") (.int 0))])) (.seq (.assignField (.var "write") "opcode" (.var "new_opcode")) (.seq (.assignLocal "write" (.binop .add (.var "write") (.int 1))) (.assignLocal "depth" (.field (.index (.field (.index (.var "_PyUop_Caching") (.var "uop")) "entries") (.var "depth")) "output"))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.binop .sub (.var "write") (.var "output")))))))) }

def c_Python_optimizer_c_stack_allocate_L1642_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_buffer : Nat) (o_output : Nat) (a_length : CVal),
    (((evalBinOp .eq (CVal.ptr o_buffer) (CVal.ptr o_output))).truthy = true → ((evalBinOp .lt (CVal.int 0) a_length)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_length)).truthy = false → (callCFuncRet (c_Python_optimizer_c_stack_allocate_L1642_fn (fuel + 2)) [(CVal.ptr o_buffer), (CVal.ptr o_output), a_length] h = (evalBinOp .sub (CVal.ptr o_output) (CVal.ptr o_output)))) ∧
    (((evalBinOp .eq (CVal.ptr o_buffer) (CVal.ptr o_output))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_length)).truthy = false → (callCFuncRet (c_Python_optimizer_c_stack_allocate_L1642_fn (fuel + 2)) [(CVal.ptr o_buffer), (CVal.ptr o_output), a_length] h = (evalBinOp .sub (CVal.ptr o_output) (CVal.ptr o_output))))

theorem c_Python_optimizer_c_stack_allocate_L1642_thm : c_Python_optimizer_c_stack_allocate_L1642_spec := by unfold c_Python_optimizer_c_stack_allocate_L1642_spec c_Python_optimizer_c_stack_allocate_L1642_fn; c_wp_loop

/-- Mirror of `Python/optimizer.c:2049-2064` (`escape_angles`). -/
def c_Python_optimizer_c_escape_angles_L2049_fn (fuel : Nat) : CFunc :=
  { name := "escape_angles"
    pyFile := "Python/optimizer.c"
    lineStart := 2049
    lineEnd := 2064
    params := ["input", "size", "buffer"]
    body := (.seq (.assignLocal "written" (.int 0)) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.seq (.assignLocal "c" (.index (.var "input") (.var "i"))) (.ifElse (.binop .or (.binop .eq (.var "c") (.int 60)) (.binop .eq (.var "c") (.int 62))) (.seq (.assignIndex (.var "buffer") (.binop .add (.var "written") (.int 1)) (.int 38)) (.seq (.assignIndex (.var "buffer") (.binop .add (.var "written") (.int 1)) (.ite (.binop .eq (.var "c") (.int 62)) (.int 103) (.int 108))) (.seq (.assignIndex (.var "buffer") (.binop .add (.var "written") (.int 1)) (.int 116)) (.assignIndex (.var "buffer") (.binop .add (.var "written") (.int 1)) (.int 59))))) (.assignIndex (.var "buffer") (.binop .add (.var "written") (.int 1)) (.var "c")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "written")))) }

def c_Python_optimizer_c_escape_angles_L2049_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_input : Nat) (a_size : CVal) (o_buffer : Nat),
    (((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → (callCFuncRet (c_Python_optimizer_c_escape_angles_L2049_fn (fuel + 2)) [(CVal.ptr o_input), a_size, (CVal.ptr o_buffer)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .or (evalBinOp .eq (h.arr o_input 0) (CVal.int 60)) (evalBinOp .eq (h.arr o_input 0) (CVal.int 62)))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → (callCFuncRet (c_Python_optimizer_c_escape_angles_L2049_fn (fuel + 2)) [(CVal.ptr o_input), a_size, (CVal.ptr o_buffer)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .or (evalBinOp .eq (h.arr o_input 0) (CVal.int 60)) (evalBinOp .eq (h.arr o_input 0) (CVal.int 62)))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → (callCFuncRet (c_Python_optimizer_c_escape_angles_L2049_fn (fuel + 2)) [(CVal.ptr o_input), a_size, (CVal.ptr o_buffer)] h = (CVal.int 0)))

theorem c_Python_optimizer_c_escape_angles_L2049_thm : c_Python_optimizer_c_escape_angles_L2049_spec := by unfold c_Python_optimizer_c_escape_angles_L2049_spec c_Python_optimizer_c_escape_angles_L2049_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:2750-2775` (`hamt_py_get`). -/
def c_Python_hamt_c_hamt_py_get_L2750_fn : CFunc :=
  { name := "hamt_py_get"
    pyFile := "Python/hamt.c"
    lineStart := 2750
    lineEnd := 2775
    params := ["op", "args"]
    body := (.seq (.assignLocal "def" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_UnpackTuple" [(.var "args"), (.str "get"), (.int 1), (.int 2), (.unop .addr (.var "key")), (.unop .addr (.var "def"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "val" (.int 0)) (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "res" "hamt_find" [(.var "self"), (.var "key"), (.unop .addr (.var "val"))]) (.switch (.var "res") [(0, (.ret (.int 0))), (2, (.ret (.call "__cwp_Py_NewRef" [(.var "val")]))), (1, (.seq (.ifElse (.binop .eq (.var "def") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "def")]))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])))))))) }

def c_Python_hamt_c_hamt_py_get_L2750_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "get"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_py_get_L2750_fn [a_op, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "get"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "hamt_find" [a_op, CVal.null, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → s_2.1 = CVal.int 0 → (callCFuncRet c_Python_hamt_c_hamt_py_get_L2750_fn [a_op, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "get"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "hamt_find" [a_op, CVal.null, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [(CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → s_2.1 = CVal.int 2 → (callCFuncRet c_Python_hamt_c_hamt_py_get_L2750_fn [a_op, a_args] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "get"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "hamt_find" [a_op, CVal.null, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → s_2.1 = CVal.int 1 → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c_hamt_py_get_L2750_fn [a_op, a_args] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "PyArg_UnpackTuple" [a_args, (CVal.str "get"), (CVal.int 1), (CVal.int 2), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "hamt_find" [a_op, CVal.null, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → (∀ k ∈ [0, 2, 1], s_2.1 ≠ CVal.int k) → ((callCFuncHeap c_Python_hamt_c_hamt_py_get_L2750_fn [a_op, a_args] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_hamt_c_hamt_py_get_L2750_fn [a_op, a_args] h).exc = (s_2.2).exc)))

theorem c_Python_hamt_c_hamt_py_get_L2750_thm : c_Python_hamt_c_hamt_py_get_L2750_spec := by unfold c_Python_hamt_c_hamt_py_get_L2750_spec c_Python_hamt_c_hamt_py_get_L2750_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:1245-1269` (`hamt_node_collision_find_index`). -/
def c_Python_hamt_c_hamt_node_collision_find_index_L1245_fn (fuel : Nat) : CFunc :=
  { name := "hamt_node_collision_find_index"
    pyFile := "Python/hamt.c"
    lineStart := 1245
    lineEnd := 1269
    params := ["self", "key", "idx"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "__cwp_Py_SIZE" [(.var "self")])) (.seq (.seq (.assignLocal "el" (.index (.field (.var "self") "c_array") (.var "i"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "el") (.int 0))])) (.seq (.callAssign "cmp" "PyObject_RichCompareBool" [(.var "key"), (.var "el"), (.int 2)]) (.seq (.ifElse (.binop .lt (.var "cmp") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.var "cmp") (.int 1)) (.seq (.exprStmt (.var "i")) (.ret (.int 2))) .nop))))) (.assignLocal "i" (.binop .add (.var "i") (.int 2)))))) (.ret (.int 1))) }

def c_Python_hamt_c_hamt_node_collision_find_index_L1245_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_key : CVal) (a_idx : CVal),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_self "__size__"))).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_find_index_L1245_fn (fuel + 2)) [(CVal.ptr o_self), a_key, a_idx] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "PyObject_RichCompareBool" [a_key, (indexVal h (h.fields o_self "c_array") (CVal.int 0)), (CVal.int 2)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_self "__size__"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_find_index_L1245_fn (fuel + 2)) [(CVal.ptr o_self), a_key, a_idx] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_RichCompareBool" [a_key, (indexVal h (h.fields o_self "c_array") (CVal.int 0)), (CVal.int 2)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_self "__size__"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = true → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_find_index_L1245_fn (fuel + 2)) [(CVal.ptr o_self), a_key, a_idx] h = (CVal.int 2)))) ∧
    (let s_1 := defaultCEnv "PyObject_RichCompareBool" [a_key, (indexVal h (h.fields o_self "c_array") (CVal.int 0)), (CVal.int 2)] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_self "__size__"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 1))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 2)) (s_1.2.fields o_self "__size__"))).truthy = false → (callCFuncRet (c_Python_hamt_c_hamt_node_collision_find_index_L1245_fn (fuel + 2)) [(CVal.ptr o_self), a_key, a_idx] h = (CVal.int 1))))

theorem c_Python_hamt_c_hamt_node_collision_find_index_L1245_thm : c_Python_hamt_c_hamt_node_collision_find_index_L1245_spec := by unfold c_Python_hamt_c_hamt_node_collision_find_index_L1245_spec c_Python_hamt_c_hamt_node_collision_find_index_L1245_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:2213-2247` (`_PyHamt_Assoc`). -/
def c_Python_hamt_c__PyHamt_Assoc_L2213_fn : CFunc :=
  { name := "_PyHamt_Assoc"
    pyFile := "Python/hamt.c"
    lineStart := 2213
    lineEnd := 2247
    params := ["o", "key", "val"]
    body := (.seq (.assignLocal "added_leaf" (.int 0)) (.seq (.callAssign "key_hash" "hamt_hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "key_hash") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.callAssign "new_root" "hamt_node_assoc" [(.field (.var "o") "h_root"), (.int 0), (.var "key_hash"), (.var "key"), (.var "val"), (.unop .addr (.var "added_leaf"))]) (.seq (.ifElse (.binop .eq (.var "new_root") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "new_root") (.field (.var "o") "h_root")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_root")])) (.ret (.call "__cwp_Py_NewRef" [(.var "o")]))) .nop) (.seq (.callAssign "new_o" "hamt_alloc" []) (.seq (.ifElse (.binop .eq (.var "new_o") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_root")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "new_o") "h_root" (.var "new_root")) (.seq (.assignField (.var "new_o") "h_count" (.ite (.var "added_leaf") (.binop .add (.field (.var "o") "h_count") (.int 1)) (.field (.var "o") "h_count"))) (.ret (.var "new_o")))))))))))) }

def c_Python_hamt_c__PyHamt_Assoc_L2213_spec : Prop :=
  ∀ (h : CHeap) (o_o : Nat) (a_key : CVal) (a_val : CVal),
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_hamt_c__PyHamt_Assoc_L2213_fn [(CVal.ptr o_o), a_key, a_val] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_assoc" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, a_val, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c__PyHamt_Assoc_L2213_fn [(CVal.ptr o_o), a_key, a_val] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_assoc" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, a_val, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (s_2.2.fields o_o "h_root"))).truthy = true → (callCFuncRet c_Python_hamt_c__PyHamt_Assoc_L2213_fn [(CVal.ptr o_o), a_key, a_val] h = (CVal.ptr o_o)))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_assoc" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, a_val, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "hamt_alloc" [] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (s_2.2.fields o_o "h_root"))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c__PyHamt_Assoc_L2213_fn [(CVal.ptr o_o), a_key, a_val] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_assoc" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, a_val, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "hamt_alloc" [] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (s_2.2.fields o_o "h_root"))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_hamt_c__PyHamt_Assoc_L2213_fn [(CVal.ptr o_o), a_key, a_val] h = s_3.1)))

theorem c_Python_hamt_c__PyHamt_Assoc_L2213_thm : c_Python_hamt_c__PyHamt_Assoc_L2213_spec := by unfold c_Python_hamt_c__PyHamt_Assoc_L2213_spec c_Python_hamt_c__PyHamt_Assoc_L2213_fn; c_wp_loop

/-- Mirror of `Python/hamt.c:2250-2288` (`_PyHamt_Without`). -/
def c_Python_hamt_c__PyHamt_Without_L2250_fn : CFunc :=
  { name := "_PyHamt_Without"
    pyFile := "Python/hamt.c"
    lineStart := 2250
    lineEnd := 2288
    params := ["o", "key"]
    body := (.seq (.callAssign "key_hash" "hamt_hash" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "key_hash") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "new_root" (.int 0)) (.seq (.callAssign "res" "hamt_node_without" [(.field (.var "o") "h_root"), (.int 0), (.var "key_hash"), (.var "key"), (.unop .addr (.var "new_root"))]) (.switch (.var "res") [(0, (.ret (.int 0))), (2, (.ret (.call "_PyHamt_New" []))), (1, (.ret (.call "__cwp_Py_NewRef" [(.var "o")]))), (3, (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "new_root") (.int 0))])) (.seq (.callAssign "new_o" "hamt_alloc" []) (.seq (.ifElse (.binop .eq (.var "new_o") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_root")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "new_o") "h_root" (.var "new_root")) (.seq (.assignField (.var "new_o") "h_count" (.binop .sub (.field (.var "o") "h_count") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "new_o") "h_count") (.int 0))])) (.ret (.var "new_o")))))))))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))))))) }

def c_Python_hamt_c__PyHamt_Without_L2250_spec : Prop :=
  ∀ (h : CHeap) (o_o : Nat) (a_key : CVal),
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_hamt_c__PyHamt_Without_L2250_fn [(CVal.ptr o_o), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_without" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → s_2.1 = CVal.int 0 → (callCFuncRet c_Python_hamt_c__PyHamt_Without_L2250_fn [(CVal.ptr o_o), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_without" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "_PyHamt_New" [] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → s_2.1 = CVal.int 2 → (callCFuncRet c_Python_hamt_c__PyHamt_Without_L2250_fn [(CVal.ptr o_o), a_key] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_without" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → s_2.1 = CVal.int 1 → (callCFuncRet c_Python_hamt_c__PyHamt_Without_L2250_fn [(CVal.ptr o_o), a_key] h = (CVal.ptr o_o)))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_without" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "hamt_alloc" [] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → s_2.1 = CVal.int 3 → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_hamt_c__PyHamt_Without_L2250_fn [(CVal.ptr o_o), a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_without" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "hamt_alloc" [] s_2.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → s_2.1 = CVal.int 3 → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_hamt_c__PyHamt_Without_L2250_fn [(CVal.ptr o_o), a_key] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "hamt_hash" [a_key] h; let s_2 := defaultCEnv "hamt_node_without" [(s_1.2.fields o_o "h_root"), (CVal.int 0), s_1.1, a_key, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (∀ k ∈ [0, 2, 1, 3], s_2.1 ≠ CVal.int k) → ((callCFuncHeap c_Python_hamt_c__PyHamt_Without_L2250_fn [(CVal.ptr o_o), a_key] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_hamt_c__PyHamt_Without_L2250_fn [(CVal.ptr o_o), a_key] h).exc = (s_2.2).exc)))

theorem c_Python_hamt_c__PyHamt_Without_L2250_thm : c_Python_hamt_c__PyHamt_Without_L2250_spec := by unfold c_Python_hamt_c__PyHamt_Without_L2250_spec c_Python_hamt_c__PyHamt_Without_L2250_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1235-1251` (`tracemalloc_get_traceback_unlocked`). -/
def c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_fn : CFunc :=
  { name := "tracemalloc_get_traceback_unlocked"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1235
    lineEnd := 1251
    params := ["domain", "ptr"]
    body := (.seq (.ifElse (.unop .not (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing")) (.ret (.int 0)) .nop) (.seq (.callAssign "traces" "tracemalloc_get_traces_table" [(.var "domain")]) (.seq (.ifElse (.unop .not (.var "traces")) (.ret (.int 0)) .nop) (.seq (.callAssign "trace" "_Py_hashtable_get" [(.var "traces"), (.var "ptr")]) (.seq (.ifElse (.unop .not (.var "trace")) (.ret (.int 0)) .nop) (.ret (.field (.var "trace") "traceback"))))))) }

def c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_spec : Prop :=
  ∀ (h : CHeap) (a_domain : CVal) (a_ptr : CVal),
    (((evalUnOp .not (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_fn [a_domain, a_ptr] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "tracemalloc_get_traces_table" [a_domain] h; (((evalUnOp .not (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_fn [a_domain, a_ptr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tracemalloc_get_traces_table" [a_domain] h; let s_2 := defaultCEnv "_Py_hashtable_get" [s_1.1, a_ptr] s_1.2; (((evalUnOp .not (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_fn [a_domain, a_ptr] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "tracemalloc_get_traces_table" [a_domain] h; let s_2 := defaultCEnv "_Py_hashtable_get" [s_1.1, a_ptr] s_1.2; (((evalUnOp .not (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "config") "tracing"))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_fn [a_domain, a_ptr] h = (fieldVal s_2.2 s_2.1 "traceback"))))

theorem c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_thm : c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_spec := by unfold c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_spec c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1287-1294` (`_PyMem_DumpFrame`). -/
def c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_fn : CFunc :=
  { name := "_PyMem_DumpFrame"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1287
    lineEnd := 1294
    params := ["fd", "frame"]
    body := (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "  File \\\""), (.call "strlen" [(.str "  File \\\"")])])) (.seq (.exprStmt (.call "_PyMem_DumpFilename" [(.var "fd"), (.field (.var "frame") "filename")])) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "\\\", line "), (.call "strlen" [(.str "\\\", line ")])])) (.seq (.exprStmt (.call "_Py_DumpDecimal" [(.var "fd"), (.field (.var "frame") "lineno")])) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "\\n"), (.call "strlen" [(.str "\\n")])])))))) }

def c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (o_frame : Nat),
    (let s_1 := defaultCEnv "strlen" [(CVal.str "  File \\\"")] h; let s_2 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "  File \\\""), s_1.1] s_1.2; let s_3 := defaultCEnv "_PyMem_DumpFilename" [a_fd, (s_2.2.fields o_frame "filename")] s_2.2; let s_4 := defaultCEnv "strlen" [(CVal.str "\\\", line ")] s_3.2; let s_5 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "\\\", line "), s_4.1] s_4.2; let s_6 := defaultCEnv "_Py_DumpDecimal" [a_fd, (s_5.2.fields o_frame "lineno")] s_5.2; let s_7 := defaultCEnv "strlen" [(CVal.str "\\n")] s_6.2; let s_8 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "\\n"), s_7.1] s_7.2; ((callCFuncHeap c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_fn [a_fd, (CVal.ptr o_frame)] h).fields = (s_8.2).fields ∧ (callCFuncHeap c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_fn [a_fd, (CVal.ptr o_frame)] h).exc = (s_8.2).exc))

theorem c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_thm : c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_spec := by unfold c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_spec c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-sysmodule-c-PySys-GetObject-L149"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_GetObject"]
    statement := "PySys_GetObject satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:149-167"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_GetObject_L149_spec
    thm := some ``c_Python_sysmodule_c_PySys_GetObject_L149_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getfilesystemencoding-impl-L953"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getfilesystemencoding_impl"]
    statement := "sys_getfilesystemencoding_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:953-969"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_spec
    thm := some ``c_Python_sysmodule_c_sys_getfilesystemencoding_impl_L953_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getsizeof-L1983"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_getsizeof"]
    statement := "sys_getsizeof satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/sysmodule.c:1983-2008"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_getsizeof_L1983_spec
    thm := some ``c_Python_sysmodule_c_sys_getsizeof_L1983_thm },
  { id := "c-wp-Python-sysmodule-c-PyUnstable-PerfMapState-Fini-L2734"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PyUnstable_PerfMapState_Fini"]
    statement := "PyUnstable_PerfMapState_Fini satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:2734-2747"
    status := .proven
    prop := ``c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_spec
    thm := some ``c_Python_sysmodule_c_PyUnstable_PerfMapState_Fini_L2734_thm },
  { id := "c-wp-Python-sysmodule-c-list-stdlib-module-names-L3015"
    pyFile := "Python/sysmodule.c"
    pyFns := ["list_stdlib_module_names"]
    statement := "list_stdlib_module_names satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/sysmodule.c:3015-3036"
    status := .proven
    prop := ``c_Python_sysmodule_c_list_stdlib_module_names_L3015_spec
    thm := some ``c_Python_sysmodule_c_list_stdlib_module_names_L3015_thm },
  { id := "c-wp-Python-sysmodule-c-get-warnoptions-L3158"
    pyFile := "Python/sysmodule.c"
    pyFns := ["get_warnoptions"]
    statement := "get_warnoptions satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/sysmodule.c:3158-3186"
    status := .proven
    prop := ``c_Python_sysmodule_c_get_warnoptions_L3158_spec
    thm := some ``c_Python_sysmodule_c_get_warnoptions_L3158_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-ResetWarnOptions-L3188"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_ResetWarnOptions"]
    statement := "PySys_ResetWarnOptions satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/sysmodule.c:3188-3206"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_spec
    thm := some ``c_Python_sysmodule_c_PySys_ResetWarnOptions_L3188_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-HasWarnOptions-L3258"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_HasWarnOptions"]
    statement := "PySys_HasWarnOptions satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/sysmodule.c:3258-3270"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_spec
    thm := some ``c_Python_sysmodule_c_PySys_HasWarnOptions_L3258_thm },
  { id := "c-wp-Python-sysmodule-c-get-xoptions-L3273"
    pyFile := "Python/sysmodule.c"
    pyFns := ["get_xoptions"]
    statement := "get_xoptions satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/sysmodule.c:3273-3301"
    status := .proven
    prop := ``c_Python_sysmodule_c_get_xoptions_L3273_spec
    thm := some ``c_Python_sysmodule_c_get_xoptions_L3273_thm },
  { id := "c-wp-Python-sysmodule-c-make-version-info-L3680"
    pyFile := "Python/sysmodule.c"
    pyFns := ["make_version_info"]
    statement := "make_version_info satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/sysmodule.c:3680-3723"
    status := .proven
    prop := ``c_Python_sysmodule_c_make_version_info_L3680_spec
    thm := some ``c_Python_sysmodule_c_make_version_info_L3680_thm },
  { id := "c-wp-Python-sysmodule-c-make-sys-argv-L4505"
    pyFile := "Python/sysmodule.c"
    pyFns := ["make_sys_argv"]
    statement := "make_sys_argv satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/sysmodule.c:4505-4521"
    status := .proven
    prop := ``c_Python_sysmodule_c_make_sys_argv_L4505_spec
    thm := some ``c_Python_sysmodule_c_make_sys_argv_L4505_thm },
  { id := "c-wp-Python-sysmodule-c-sys-format-L4687"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_format"]
    statement := "sys_format satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/sysmodule.c:4687-4707"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_format_L4687_spec
    thm := some ``c_Python_sysmodule_c_sys_format_L4687_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-SetIntMaxStrDigits-L4731"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_PySys_SetIntMaxStrDigits"]
    statement := "_PySys_SetIntMaxStrDigits satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/sysmodule.c:4731-4752"
    status := .proven
    prop := ``c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_spec
    thm := some ``c_Python_sysmodule_c__PySys_SetIntMaxStrDigits_L4731_thm },
  { id := "c-wp-Python-optimizer-c-get-executor-lock-held-L206"
    pyFile := "Python/optimizer.c"
    pyFns := ["get_executor_lock_held"]
    statement := "get_executor_lock_held satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/optimizer.c:206-220"
    status := .proven
    prop := ``c_Python_optimizer_c_get_executor_lock_held_L206_spec
    thm := some ``c_Python_optimizer_c_get_executor_lock_held_L206_thm },
  { id := "c-wp-Python-optimizer-c-write-str-L2067"
    pyFile := "Python/optimizer.c"
    pyFns := ["write_str"]
    statement := "write_str satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/optimizer.c:2067-2089"
    status := .proven
    prop := ``c_Python_optimizer_c_write_str_L2067_spec
    thm := some ``c_Python_optimizer_c_write_str_L2067_thm },
  { id := "c-wp-Python-optimizer-c-find-line-number-L2092"
    pyFile := "Python/optimizer.c"
    pyFns := ["find_line_number"]
    statement := "find_line_number satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/optimizer.c:2092-2107"
    status := .proven
    prop := ``c_Python_optimizer_c_find_line_number_L2092_spec
    thm := some ``c_Python_optimizer_c_find_line_number_L2092_thm },
  { id := "c-wp-Python-optimizer-c-write-row-for-uop-L2159"
    pyFile := "Python/optimizer.c"
    pyFns := ["write_row_for_uop"]
    statement := "write_row_for_uop satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/optimizer.c:2159-2178"
    status := .proven
    prop := ``c_Python_optimizer_c_write_row_for_uop_L2159_spec
    thm := some ``c_Python_optimizer_c_write_row_for_uop_L2159_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-bitmap-new-L491"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_bitmap_new"]
    statement := "hamt_node_bitmap_new satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/hamt.c:491-526"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_bitmap_new_L491_spec
    thm := some ``c_Python_hamt_c_hamt_node_bitmap_new_L491_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-bitmap-clone-L535"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_bitmap_clone"]
    statement := "hamt_node_bitmap_clone satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/hamt.c:535-553"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_bitmap_clone_L535_spec
    thm := some ``c_Python_hamt_c_hamt_node_bitmap_clone_L535_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-bitmap-clone-without-L556"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_bitmap_clone_without"]
    statement := "hamt_node_bitmap_clone_without satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/hamt.c:556-583"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_spec
    thm := some ``c_Python_hamt_c_hamt_node_bitmap_clone_without_L556_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-bitmap-find-L1044"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_bitmap_find"]
    statement := "hamt_node_bitmap_find satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/hamt.c:1044-1092"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_bitmap_find_L1044_spec
    thm := some ``c_Python_hamt_c_hamt_node_bitmap_find_L1044_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-collision-new-L1216"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_collision_new"]
    statement := "hamt_node_collision_new satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/hamt.c:1216-1242"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_collision_new_L1216_spec
    thm := some ``c_Python_hamt_c_hamt_node_collision_new_L1216_thm },
  { id := "c-wp-Python-optimizer-c-executor-clear-exits-L266"
    pyFile := "Python/optimizer.c"
    pyFns := ["executor_clear_exits"]
    statement := "executor_clear_exits satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/optimizer.c:266-277"
    status := .proven
    prop := ``c_Python_optimizer_c_executor_clear_exits_L266_spec
    thm := some ``c_Python_optimizer_c_executor_clear_exits_L266_thm },
  { id := "c-wp-Python-optimizer-c-add-to-pending-deletion-list-L320"
    pyFile := "Python/optimizer.c"
    pyFns := ["add_to_pending_deletion_list"]
    statement := "add_to_pending_deletion_list satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/optimizer.c:320-330"
    status := .proven
    prop := ``c_Python_optimizer_c_add_to_pending_deletion_list_L320_spec
    thm := some ``c_Python_optimizer_c_add_to_pending_deletion_list_L320_thm },
  { id := "c-wp-Python-optimizer-c-count-exits-L1324"
    pyFile := "Python/optimizer.c"
    pyFns := ["count_exits"]
    statement := "count_exits satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/optimizer.c:1324-1334"
    status := .proven
    prop := ``c_Python_optimizer_c_count_exits_L1324_spec
    thm := some ``c_Python_optimizer_c_count_exits_L1324_thm },
  { id := "c-wp-Python-optimizer-c-get-cached-entries-for-side-exit-L1341"
    pyFile := "Python/optimizer.c"
    pyFns := ["get_cached_entries_for_side_exit"]
    statement := "get_cached_entries_for_side_exit satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/optimizer.c:1341-1353"
    status := .proven
    prop := ``c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_spec
    thm := some ``c_Python_optimizer_c_get_cached_entries_for_side_exit_L1341_thm },
  { id := "c-wp-Python-optimizer-c-effective-trace-length-L1623"
    pyFile := "Python/optimizer.c"
    pyFns := ["effective_trace_length"]
    statement := "effective_trace_length satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Python/optimizer.c:1623-1637"
    status := .proven
    prop := ``c_Python_optimizer_c_effective_trace_length_L1623_spec
    thm := some ``c_Python_optimizer_c_effective_trace_length_L1623_thm },
  { id := "c-wp-Python-optimizer-c-stack-allocate-L1642"
    pyFile := "Python/optimizer.c"
    pyFns := ["stack_allocate"]
    statement := "stack_allocate satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/optimizer.c:1642-1683"
    status := .proven
    prop := ``c_Python_optimizer_c_stack_allocate_L1642_spec
    thm := some ``c_Python_optimizer_c_stack_allocate_L1642_thm },
  { id := "c-wp-Python-optimizer-c-escape-angles-L2049"
    pyFile := "Python/optimizer.c"
    pyFns := ["escape_angles"]
    statement := "escape_angles satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/optimizer.c:2049-2064"
    status := .proven
    prop := ``c_Python_optimizer_c_escape_angles_L2049_spec
    thm := some ``c_Python_optimizer_c_escape_angles_L2049_thm },
  { id := "c-wp-Python-hamt-c-hamt-py-get-L2750"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_py_get"]
    statement := "hamt_py_get satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/hamt.c:2750-2775"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_py_get_L2750_spec
    thm := some ``c_Python_hamt_c_hamt_py_get_L2750_thm },
  { id := "c-wp-Python-hamt-c-hamt-node-collision-find-index-L1245"
    pyFile := "Python/hamt.c"
    pyFns := ["hamt_node_collision_find_index"]
    statement := "hamt_node_collision_find_index satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/hamt.c:1245-1269"
    status := .proven
    prop := ``c_Python_hamt_c_hamt_node_collision_find_index_L1245_spec
    thm := some ``c_Python_hamt_c_hamt_node_collision_find_index_L1245_thm },
  { id := "c-wp-Python-hamt-c-PyHamt-Assoc-L2213"
    pyFile := "Python/hamt.c"
    pyFns := ["_PyHamt_Assoc"]
    statement := "_PyHamt_Assoc satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/hamt.c:2213-2247"
    status := .proven
    prop := ``c_Python_hamt_c__PyHamt_Assoc_L2213_spec
    thm := some ``c_Python_hamt_c__PyHamt_Assoc_L2213_thm },
  { id := "c-wp-Python-hamt-c-PyHamt-Without-L2250"
    pyFile := "Python/hamt.c"
    pyFns := ["_PyHamt_Without"]
    statement := "_PyHamt_Without satisfies exact postconditions on all 7 branch path(s)"
    source := "Python/hamt.c:2250-2288"
    status := .proven
    prop := ``c_Python_hamt_c__PyHamt_Without_L2250_spec
    thm := some ``c_Python_hamt_c__PyHamt_Without_L2250_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-get-traceback-unlocked-L1235"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_get_traceback_unlocked"]
    statement := "tracemalloc_get_traceback_unlocked satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/tracemalloc.c:1235-1251"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_get_traceback_unlocked_L1235_thm },
  { id := "c-wp-Python-tracemalloc-c-PyMem-DumpFrame-L1287"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyMem_DumpFrame"]
    statement := "_PyMem_DumpFrame satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/tracemalloc.c:1287-1294"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_spec
    thm := some ``c_Python_tracemalloc_c__PyMem_DumpFrame_L1287_thm }
]

end PyLean.CWP.CWave25d
