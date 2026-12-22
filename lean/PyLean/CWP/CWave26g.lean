import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave26g

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/longobject.c:6856-6859` (`PyLong_AsUInt32`). -/
def c_Objects_longobject_c_PyLong_AsUInt32_L6856_fn : CFunc :=
  { name := "PyLong_AsUInt32"
    pyFile := "Objects/longobject.c"
    lineStart := 6856
    lineEnd := 6859
    params := ["obj", "result"]
    body := (.seq (.assignLocal "flags" (.binop .bor (.binop .bor (.binop .bor (.int 3) (.int 4)) (.int 8)) (.int 16))) (.seq (.callAssign "bytes" "PyLong_AsNativeBytes" [(.var "obj"), (.unop .addr (.var "value")), (.opaque "sizeof_" []), (.var "flags")]) (.seq (.ifElse (.binop .lt (.var "bytes") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "bytes") (.opaque "sizeof_" [])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "Python int too large to convert to C uint32_t")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "value")) (.ret (.int 0))))))) }

def c_Objects_longobject_c_PyLong_AsUInt32_L6856_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_result : CVal),
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 3) (CVal.int 4)) (CVal.int 8)) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_AsUInt32_L6856_fn [a_obj, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 3) (CVal.int 4)) (CVal.int 8)) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.opaque "sizeof_" []))).truthy = true → ((callCFuncHeap c_Objects_longobject_c_PyLong_AsUInt32_L6856_fn [a_obj, a_result] h).exc.isSome = true ∧ callCFuncRet c_Objects_longobject_c_PyLong_AsUInt32_L6856_fn [a_obj, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 3) (CVal.int 4)) (CVal.int 8)) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.opaque "sizeof_" []))).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_AsUInt32_L6856_fn [a_obj, a_result] h = (CVal.int 0))))

theorem c_Objects_longobject_c_PyLong_AsUInt32_L6856_thm : c_Objects_longobject_c_PyLong_AsUInt32_L6856_spec := by unfold c_Objects_longobject_c_PyLong_AsUInt32_L6856_spec c_Objects_longobject_c_PyLong_AsUInt32_L6856_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:6861-6864` (`PyLong_AsUInt64`). -/
def c_Objects_longobject_c_PyLong_AsUInt64_L6861_fn : CFunc :=
  { name := "PyLong_AsUInt64"
    pyFile := "Objects/longobject.c"
    lineStart := 6861
    lineEnd := 6864
    params := ["obj", "result"]
    body := (.seq (.assignLocal "flags" (.binop .bor (.binop .bor (.binop .bor (.int 3) (.int 4)) (.int 8)) (.int 16))) (.seq (.callAssign "bytes" "PyLong_AsNativeBytes" [(.var "obj"), (.unop .addr (.var "value")), (.opaque "sizeof_" []), (.var "flags")]) (.seq (.ifElse (.binop .lt (.var "bytes") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "bytes") (.opaque "sizeof_" [])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "Python int too large to convert to C uint64_t")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "value")) (.ret (.int 0))))))) }

def c_Objects_longobject_c_PyLong_AsUInt64_L6861_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_result : CVal),
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 3) (CVal.int 4)) (CVal.int 8)) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_AsUInt64_L6861_fn [a_obj, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 3) (CVal.int 4)) (CVal.int 8)) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.opaque "sizeof_" []))).truthy = true → ((callCFuncHeap c_Objects_longobject_c_PyLong_AsUInt64_L6861_fn [a_obj, a_result] h).exc.isSome = true ∧ callCFuncRet c_Objects_longobject_c_PyLong_AsUInt64_L6861_fn [a_obj, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (evalBinOp .bor (evalBinOp .bor (CVal.int 3) (CVal.int 4)) (CVal.int 8)) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.opaque "sizeof_" []))).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_AsUInt64_L6861_fn [a_obj, a_result] h = (CVal.int 0))))

theorem c_Objects_longobject_c_PyLong_AsUInt64_L6861_thm : c_Objects_longobject_c_PyLong_AsUInt64_L6861_spec := by unfold c_Objects_longobject_c_PyLong_AsUInt64_L6861_spec c_Objects_longobject_c_PyLong_AsUInt64_L6861_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:6883-6922` (`PyLong_Export`). -/
def c_Objects_longobject_c_PyLong_Export_L6883_fn : CFunc :=
  { name := "PyLong_Export"
    pyFile := "Objects/longobject.c"
    lineStart := 6883
    lineEnd := 6922
    params := ["obj", "export_long"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "obj")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "memset" [(.var "export_long"), (.int 0), (.opaque "sizeof_" [])])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expect int, got %T"), (.var "obj")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "value" "PyLong_AsLongAndOverflow" [(.var "obj"), (.unop .addr (.var "overflow"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.var "overflow")) (.seq (.assignField (.var "export_long") "value" (.var "value")) (.seq (.assignField (.var "export_long") "negative" (.int 0)) (.seq (.assignField (.var "export_long") "ndigits" (.int 0)) (.seq (.assignField (.var "export_long") "digits" (.int 0)) (.assignField (.var "export_long") "_reserved" (.int 0)))))) (.seq (.assignLocal "self" (.var "obj")) (.seq (.assignField (.var "export_long") "value" (.int 0)) (.seq (.assignField (.var "export_long") "negative" (.call "_PyLong_IsNegative" [(.var "self")])) (.seq (.assignField (.var "export_long") "ndigits" (.call "_PyLong_DigitCount" [(.var "self")])) (.seq (.ifElse (.binop .eq (.field (.var "export_long") "ndigits") (.int 0)) (.assignField (.var "export_long") "ndigits" (.int 1)) .nop) (.seq (.assignField (.var "export_long") "digits" (.field (.field (.var "self") "long_value") "ob_digit")) (.assignField (.var "export_long") "_reserved" (.call "_Py_NewRef" [(.var "obj")]))))))))) (.ret (.int 0)))))) }

def c_Objects_longobject_c_PyLong_Export_L6883_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat) (o_export_long : Nat),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Objects_longobject_c_PyLong_Export_L6883_fn [(CVal.ptr o_obj), (CVal.ptr o_export_long)] h).exc.isSome = true ∧ callCFuncRet c_Objects_longobject_c_PyLong_Export_L6883_fn [(CVal.ptr o_obj), (CVal.ptr o_export_long)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not CVal.null)).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_Export_L6883_fn [(CVal.ptr o_obj), (CVal.ptr o_export_long)] h = (CVal.int 0))))

theorem c_Objects_longobject_c_PyLong_Export_L6883_thm : c_Objects_longobject_c_PyLong_Export_L6883_spec := by unfold c_Objects_longobject_c_PyLong_Export_L6883_spec c_Objects_longobject_c_PyLong_Export_L6883_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:64-91` (`_PyRun_AnyFile`). -/
def c_Python_pythonrun_c__PyRun_AnyFile_L64_fn : CFunc :=
  { name := "_PyRun_AnyFile"
    pyFile := "Python/pythonrun.c"
    lineStart := 64
    lineEnd := 91
    params := ["fp", "filename", "closeit", "flags"]
    body := (.seq (.assignLocal "decref_filename" (.int 0)) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.seq (.callAssign "filename" "PyUnicode_FromString" [(.str "???")]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.ret (.int 0)) .nop) (.assignLocal "decref_filename" (.int 1)))) .nop) (.seq (.ifElse (.call "_Py_FdIsInteractive" [(.var "fp"), (.var "filename")]) (.seq (.callAssign "result" "_PyRun_InteractiveLoop" [(.var "fp"), (.var "filename"), (.var "flags")]) (.ifElse (.var "closeit") (.exprStmt (.call "fclose" [(.var "fp")])) .nop)) (.callAssign "result" "_PyRun_SimpleFile" [(.var "fp"), (.var "filename"), (.var "closeit"), (.var "flags")])) (.seq (.ifElse (.var "decref_filename") (.exprStmt (.call "Py_DECREF" [(.var "filename")])) .nop) (.ret (.var "result")))))) }

def c_Python_pythonrun_c__PyRun_AnyFile_L64_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_closeit : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "???")] h; (((evalBinOp .eq a_filename (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_AnyFile_L64_fn [a_fp, a_filename, a_closeit, a_flags] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "???")] h; let s_2 := defaultCEnv "_Py_FdIsInteractive" [a_fp, s_1.1] s_1.2; let s_3 := defaultCEnv "_PyRun_InteractiveLoop" [a_fp, s_1.1, a_flags] s_2.2; (((evalBinOp .eq a_filename (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (a_closeit).truthy = true → ((CVal.int 1)).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_AnyFile_L64_fn [a_fp, a_filename, a_closeit, a_flags] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "???")] h; let s_2 := defaultCEnv "_Py_FdIsInteractive" [a_fp, s_1.1] s_1.2; let s_3 := defaultCEnv "_PyRun_InteractiveLoop" [a_fp, s_1.1, a_flags] s_2.2; (((evalBinOp .eq a_filename (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (a_closeit).truthy = false → ((CVal.int 1)).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_AnyFile_L64_fn [a_fp, a_filename, a_closeit, a_flags] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(CVal.str "???")] h; let s_2 := defaultCEnv "_Py_FdIsInteractive" [a_fp, s_1.1] s_1.2; let s_3 := defaultCEnv "_PyRun_SimpleFile" [a_fp, s_1.1, a_closeit, a_flags] s_2.2; (((evalBinOp .eq a_filename (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_2.1).truthy = false → ((CVal.int 1)).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_AnyFile_L64_fn [a_fp, a_filename, a_closeit, a_flags] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_FdIsInteractive" [a_fp, a_filename] h; let s_2 := defaultCEnv "_PyRun_InteractiveLoop" [a_fp, a_filename, a_flags] s_1.2; (((evalBinOp .eq a_filename (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (a_closeit).truthy = true → ((CVal.int 0)).truthy = false → (callCFuncRet c_Python_pythonrun_c__PyRun_AnyFile_L64_fn [a_fp, a_filename, a_closeit, a_flags] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_FdIsInteractive" [a_fp, a_filename] h; let s_2 := defaultCEnv "_PyRun_InteractiveLoop" [a_fp, a_filename, a_flags] s_1.2; (((evalBinOp .eq a_filename (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (a_closeit).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet c_Python_pythonrun_c__PyRun_AnyFile_L64_fn [a_fp, a_filename, a_closeit, a_flags] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_Py_FdIsInteractive" [a_fp, a_filename] h; let s_2 := defaultCEnv "_PyRun_SimpleFile" [a_fp, a_filename, a_closeit, a_flags] s_1.2; (((evalBinOp .eq a_filename (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((CVal.int 0)).truthy = false → (callCFuncRet c_Python_pythonrun_c__PyRun_AnyFile_L64_fn [a_fp, a_filename, a_closeit, a_flags] h = s_2.1)))

theorem c_Python_pythonrun_c__PyRun_AnyFile_L64_thm : c_Python_pythonrun_c__PyRun_AnyFile_L64_spec := by unfold c_Python_pythonrun_c__PyRun_AnyFile_L64_spec c_Python_pythonrun_c__PyRun_AnyFile_L64_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:455-477` (`set_main_loader`). -/
def c_Python_pythonrun_c_set_main_loader_L455_fn : CFunc :=
  { name := "set_main_loader"
    pyFile := "Python/pythonrun.c"
    lineStart := 455
    lineEnd := 477
    params := ["d", "filename", "loader_name"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.callAssign "loader_type" "_PyImport_GetImportlibExternalLoader" [(.var "interp"), (.var "loader_name")]) (.seq (.ifElse (.binop .eq (.var "loader_type") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "loader" "PyObject_CallFunction" [(.var "loader_type"), (.str "sO"), (.str "__main__"), (.var "filename")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "loader_type")])) (.seq (.ifElse (.binop .eq (.var "loader") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "d"), (.str "__loader__"), (.var "loader")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "loader")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "loader")])) (.ret (.int 0)))))))))) }

def c_Python_pythonrun_c_set_main_loader_L455_spec : Prop :=
  ∀ (h : CHeap) (a_d : CVal) (a_filename : CVal) (a_loader_name : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyImport_GetImportlibExternalLoader" [s_1.1, a_loader_name] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_set_main_loader_L455_fn [a_d, a_filename, a_loader_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyImport_GetImportlibExternalLoader" [s_1.1, a_loader_name] s_1.2; let s_3 := defaultCEnv "PyObject_CallFunction" [s_2.1, (CVal.str "sO"), (CVal.str "__main__"), a_filename] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_set_main_loader_L455_fn [a_d, a_filename, a_loader_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyImport_GetImportlibExternalLoader" [s_1.1, a_loader_name] s_1.2; let s_3 := defaultCEnv "PyObject_CallFunction" [s_2.1, (CVal.str "sO"), (CVal.str "__main__"), a_filename] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyDict_SetItemString" [a_d, (CVal.str "__loader__"), s_3.1] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_set_main_loader_L455_fn [a_d, a_filename, a_loader_name] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyImport_GetImportlibExternalLoader" [s_1.1, a_loader_name] s_1.2; let s_3 := defaultCEnv "PyObject_CallFunction" [s_2.1, (CVal.str "sO"), (CVal.str "__main__"), a_filename] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyDict_SetItemString" [a_d, (CVal.str "__loader__"), s_3.1] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c_set_main_loader_L455_fn [a_d, a_filename, a_loader_name] h = (CVal.int 0))))

theorem c_Python_pythonrun_c_set_main_loader_L455_thm : c_Python_pythonrun_c_set_main_loader_L455_spec := by unfold c_Python_pythonrun_c_set_main_loader_L455_spec c_Python_pythonrun_c_set_main_loader_L455_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1201-1223` (`PyErr_Display`). -/
def c_Python_pythonrun_c_PyErr_Display_L1201_fn : CFunc :=
  { name := "PyErr_Display"
    pyFile := "Python/pythonrun.c"
    lineStart := 1201
    lineEnd := 1223
    params := ["unused", "value", "tb"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:stderr" [])), (.unop .addr (.var "file"))]) (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "PyObject_Dump" [(.var "value")])) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "lost sys.stderr\\n")])) (.seq (.exprStmt (.call "PyObject_Dump" [(.var "exc")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "exc")])) (.ret .void)))))) .nop) (.seq (.ifElse (.binop .eq (.var "file") (.int 0)) (.seq (.exprStmt (.call "PyObject_Dump" [(.var "value")])) (.seq (.exprStmt (.call "fprintf" [(.var "stderr"), (.str "lost sys.stderr\\n")])) (.ret .void))) .nop) (.seq (.ifElse (.binop .eq (.var "file") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "file")])) (.ret .void)) .nop) (.seq (.exprStmt (.call "_PyErr_Display" [(.var "file"), (.int 0), (.var "value"), (.var "tb")])) (.exprStmt (.call "Py_DECREF" [(.var "file")])))))) }

def c_Python_pythonrun_c_PyErr_Display_L1201_spec : Prop :=
  ∀ (h : CHeap) (a_unused : CVal) (a_value : CVal) (a_tb : CVal),
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stderr" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyErr_Display_L1201_fn [a_unused, a_value, a_tb] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stderr" [])), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Python_pythonrun_c_PyErr_Display_L1201_fn [a_unused, a_value, a_tb] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PySys_GetOptionalAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:stderr" [])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyErr_Display" [CVal.null, (CVal.int 0), a_value, a_tb] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [CVal.null] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((callCFuncHeap c_Python_pythonrun_c_PyErr_Display_L1201_fn [a_unused, a_value, a_tb] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_pythonrun_c_PyErr_Display_L1201_fn [a_unused, a_value, a_tb] h).exc = (s_3.2).exc)))

theorem c_Python_pythonrun_c_PyErr_Display_L1201_thm : c_Python_pythonrun_c_PyErr_Display_L1201_spec := by unfold c_Python_pythonrun_c_PyErr_Display_L1201_spec c_Python_pythonrun_c_PyErr_Display_L1201_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1302-1332` (`_PyRun_File`). -/
def c_Python_pythonrun_c__PyRun_File_L1302_fn : CFunc :=
  { name := "_PyRun_File"
    pyFile := "Python/pythonrun.c"
    lineStart := 1302
    lineEnd := 1332
    params := ["fp", "filename", "start", "globals", "locals", "closeit", "flags"]
    body := (.seq (.ifElse (.binop .lt (.call "check_start" [(.var "start")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "arena" "_PyArena_New" []) (.seq (.ifElse (.binop .eq (.var "arena") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "_PyParser_ASTFromFile" [(.var "fp"), (.var "filename"), (.int 0), (.var "start"), (.int 0), (.int 0), (.var "flags")]) (.seq (.ifElse (.var "closeit") (.exprStmt (.call "fclose" [(.var "fp")])) .nop) (.seq (.ifElse (.binop .ne (.var "mod") (.int 0)) (.callAssign "ret" "run_mod" [(.var "mod"), (.var "filename"), (.var "globals"), (.var "locals"), (.var "flags"), (.var "arena"), (.int 0)]) (.assignLocal "ret" (.int 0))) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.var "ret"))))))))) }

def c_Python_pythonrun_c__PyRun_File_L1302_spec : Prop :=
  ∀ (h : CHeap) (a_fp : CVal) (a_filename : CVal) (a_start : CVal) (a_globals : CVal) (a_locals : CVal) (a_closeit : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "check_start" [a_start] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_File_L1302_fn [a_fp, a_filename, a_start, a_globals, a_locals, a_closeit, a_flags] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_start" [a_start] h; let s_2 := defaultCEnv "_PyArena_New" [] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_File_L1302_fn [a_fp, a_filename, a_start, a_globals, a_locals, a_closeit, a_flags] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_start" [a_start] h; let s_2 := defaultCEnv "_PyArena_New" [] s_1.2; let s_3 := defaultCEnv "_PyParser_ASTFromFile" [a_fp, a_filename, (CVal.int 0), a_start, (CVal.int 0), (CVal.int 0), a_flags] s_2.2; let s_4 := defaultCEnv "fclose" [a_fp] s_3.2; let s_5 := defaultCEnv "run_mod" [s_3.1, a_filename, a_globals, a_locals, a_flags, s_2.1, (CVal.int 0)] s_4.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (a_closeit).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_File_L1302_fn [a_fp, a_filename, a_start, a_globals, a_locals, a_closeit, a_flags] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "check_start" [a_start] h; let s_2 := defaultCEnv "_PyArena_New" [] s_1.2; let s_3 := defaultCEnv "_PyParser_ASTFromFile" [a_fp, a_filename, (CVal.int 0), a_start, (CVal.int 0), (CVal.int 0), a_flags] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (a_closeit).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c__PyRun_File_L1302_fn [a_fp, a_filename, a_start, a_globals, a_locals, a_closeit, a_flags] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_start" [a_start] h; let s_2 := defaultCEnv "_PyArena_New" [] s_1.2; let s_3 := defaultCEnv "_PyParser_ASTFromFile" [a_fp, a_filename, (CVal.int 0), a_start, (CVal.int 0), (CVal.int 0), a_flags] s_2.2; let s_4 := defaultCEnv "run_mod" [s_3.1, a_filename, a_globals, a_locals, a_flags, s_2.1, (CVal.int 0)] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (a_closeit).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyRun_File_L1302_fn [a_fp, a_filename, a_start, a_globals, a_locals, a_closeit, a_flags] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "check_start" [a_start] h; let s_2 := defaultCEnv "_PyArena_New" [] s_1.2; let s_3 := defaultCEnv "_PyParser_ASTFromFile" [a_fp, a_filename, (CVal.int 0), a_start, (CVal.int 0), (CVal.int 0), a_flags] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (a_closeit).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_pythonrun_c__PyRun_File_L1302_fn [a_fp, a_filename, a_start, a_globals, a_locals, a_closeit, a_flags] h = (CVal.int 0))))

theorem c_Python_pythonrun_c__PyRun_File_L1302_thm : c_Python_pythonrun_c__PyRun_File_L1302_spec := by unfold c_Python_pythonrun_c__PyRun_File_L1302_spec c_Python_pythonrun_c__PyRun_File_L1302_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1368-1375` (`flush_io`). -/
def c_Python_pythonrun_c_flush_io_L1368_fn : CFunc :=
  { name := "flush_io"
    pyFile := "Python/pythonrun.c"
    lineStart := 1368
    lineEnd := 1375
    params := []
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "flush_io_stream" [(.var "tstate"), (.unop .addr (.opaque "_Py_ID:stderr" []))])) (.seq (.exprStmt (.call "flush_io_stream" [(.var "tstate"), (.unop .addr (.opaque "_Py_ID:stdout" []))])) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])))))) }

def c_Python_pythonrun_c_flush_io_L1368_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "flush_io_stream" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:stderr" []))] s_2.2; let s_4 := defaultCEnv "flush_io_stream" [s_1.1, (evalUnOp .addr (CVal.opaque "_Py_ID:stdout" []))] s_3.2; let s_5 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_2.1] s_4.2; ((callCFuncHeap c_Python_pythonrun_c_flush_io_L1368_fn [] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_pythonrun_c_flush_io_L1368_fn [] h).exc = (s_5.2).exc))

theorem c_Python_pythonrun_c_flush_io_L1368_thm : c_Python_pythonrun_c_flush_io_L1368_spec := by unfold c_Python_pythonrun_c_flush_io_L1368_spec c_Python_pythonrun_c_flush_io_L1368_fn; c_wp_loop

/-- Mirror of `Python/pythonrun.c:1606-1623` (`_PyObject_SupportedAsScript`). -/
def c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_fn : CFunc :=
  { name := "_PyObject_SupportedAsScript"
    pyFile := "Python/pythonrun.c"
    lineStart := 1606
    lineEnd := 1623
    params := ["cmd"]
    body := (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "cmd")]), (.binop .shl (.int 1) (.int 28))]) (.ret (.int 1)) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "cmd")]), (.binop .shl (.int 1) (.int 27))]) (.ret (.int 1)) (.ifElse (.call "PyObject_TypeCheck" [(.var "cmd"), (.unop .addr (.var "PyByteArray_Type"))]) (.ret (.int 1)) (.ifElse (.call "PyObject_CheckBuffer" [(.var "cmd")]) (.ret (.int 1)) (.ret (.int 0)))))) }

def c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_spec : Prop :=
  ∀ (h : CHeap) (a_cmd : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_cmd] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_fn [a_cmd] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_cmd] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_cmd] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_3.2; ((s_2.1).truthy = false → (s_4.1).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_fn [a_cmd] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_cmd] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_cmd] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_3.2; let s_5 := defaultCEnv "PyObject_TypeCheck" [a_cmd, (evalUnOp .addr CVal.null)] s_4.2; ((s_2.1).truthy = false → (s_4.1).truthy = false → (s_5.1).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_fn [a_cmd] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_cmd] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_cmd] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_3.2; let s_5 := defaultCEnv "PyObject_TypeCheck" [a_cmd, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyObject_CheckBuffer" [a_cmd] s_5.2; ((s_2.1).truthy = false → (s_4.1).truthy = false → (s_5.1).truthy = false → (s_6.1).truthy = true → (callCFuncRet c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_fn [a_cmd] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_cmd] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_cmd] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_3.2; let s_5 := defaultCEnv "PyObject_TypeCheck" [a_cmd, (evalUnOp .addr CVal.null)] s_4.2; let s_6 := defaultCEnv "PyObject_CheckBuffer" [a_cmd] s_5.2; ((s_2.1).truthy = false → (s_4.1).truthy = false → (s_5.1).truthy = false → (s_6.1).truthy = false → (callCFuncRet c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_fn [a_cmd] h = (CVal.int 0))))

theorem c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_thm : c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_spec := by unfold c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_spec c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_fn; c_wp_loop

/-- Mirror of `Modules/faulthandler.c:187-221` (`faulthandler_dump_traceback`). -/
def c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn : CFunc :=
  { name := "faulthandler_dump_traceback"
    pyFile := "Modules/faulthandler.c"
    lineStart := 187
    lineEnd := 221
    params := ["fd", "all_threads", "interp", "max_threads"]
    body := (.seq (.assignLocal "reentrant" (.int 0)) (.seq (.ifElse (.var "reentrant") (.ret .void) .nop) (.seq (.assignLocal "reentrant" (.int 1)) (.seq (.callAssign "tstate" "PyGILState_GetThisThreadState" []) (.seq (.ifElse (.binop .eq (.var "all_threads") (.int 1)) (.exprStmt (.call "PyUnstable_DumpTracebackThreads" [(.var "fd"), (.int 0), (.var "tstate"), (.var "max_threads")])) (.seq (.ifElse (.binop .eq (.var "all_threads") (.int 2)) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "<Cannot show all threads while the GIL is disabled>\\n"), (.call "strlen" [(.str "<Cannot show all threads while the GIL is disabled>\\n")])])) .nop) (.ifElse (.binop .ne (.var "tstate") (.int 0)) (.exprStmt (.call "PyUnstable_DumpTraceback" [(.var "fd"), (.var "tstate")])) .nop))) (.assignLocal "reentrant" (.int 0))))))) }

def c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_spec : Prop :=
  ∀ (h : CHeap) (a_fd : CVal) (a_all_threads : CVal) (a_interp : CVal) (a_max_threads : CVal),
    (let s_1 := defaultCEnv "PyGILState_GetThisThreadState" [] h; let s_2 := defaultCEnv "PyUnstable_DumpTracebackThreads" [a_fd, (CVal.int 0), s_1.1, a_max_threads] s_1.2; (((CVal.int 0)).truthy = false → ((evalBinOp .eq a_all_threads (CVal.int 1))).truthy = true → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyGILState_GetThisThreadState" [] h; let s_2 := defaultCEnv "strlen" [(CVal.str "<Cannot show all threads while the GIL is disabled>\\n")] s_1.2; let s_3 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "<Cannot show all threads while the GIL is disabled>\\n"), s_2.1] s_2.2; let s_4 := defaultCEnv "PyUnstable_DumpTraceback" [a_fd, s_1.1] s_3.2; (((CVal.int 0)).truthy = false → ((evalBinOp .eq a_all_threads (CVal.int 1))).truthy = false → ((evalBinOp .eq a_all_threads (CVal.int 2))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "PyGILState_GetThisThreadState" [] h; let s_2 := defaultCEnv "strlen" [(CVal.str "<Cannot show all threads while the GIL is disabled>\\n")] s_1.2; let s_3 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "<Cannot show all threads while the GIL is disabled>\\n"), s_2.1] s_2.2; (((CVal.int 0)).truthy = false → ((evalBinOp .eq a_all_threads (CVal.int 1))).truthy = false → ((evalBinOp .eq a_all_threads (CVal.int 2))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).exc = (s_3.2).exc))) ∧
    (let s_1 := defaultCEnv "PyGILState_GetThisThreadState" [] h; let s_2 := defaultCEnv "PyUnstable_DumpTraceback" [a_fd, s_1.1] s_1.2; (((CVal.int 0)).truthy = false → ((evalBinOp .eq a_all_threads (CVal.int 1))).truthy = false → ((evalBinOp .eq a_all_threads (CVal.int 2))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "PyGILState_GetThisThreadState" [] h; (((CVal.int 0)).truthy = false → ((evalBinOp .eq a_all_threads (CVal.int 1))).truthy = false → ((evalBinOp .eq a_all_threads (CVal.int 2))).truthy = false → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn [a_fd, a_all_threads, a_interp, a_max_threads] h).exc = (s_1.2).exc)))

theorem c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_thm : c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_spec := by unfold c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_spec c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_fn; c_wp_loop

/-- Mirror of `Modules/faulthandler.c:507-529` (`faulthandler_allocate_stack`). -/
def c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_fn : CFunc :=
  { name := "faulthandler_allocate_stack"
    pyFile := "Modules/faulthandler.c"
    lineStart := 507
    lineEnd := 529
    params := []
    body := (.seq (.ifElse (.binop .ne (.field (.field (.field (.var "_PyRuntime") "faulthandler") "stack") "ss_sp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.field (.var "_PyRuntime") "faulthandler") "stack") "ss_sp" (.call "PyMem_Malloc" [(.field (.field (.field (.var "_PyRuntime") "faulthandler") "stack") "ss_size")])) (.seq (.ifElse (.binop .eq (.field (.field (.field (.var "_PyRuntime") "faulthandler") "stack") "ss_sp") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "err" "sigaltstack" [(.unop .addr (.field (.field (.var "_PyRuntime") "faulthandler") "stack")), (.unop .addr (.field (.field (.var "_PyRuntime") "faulthandler") "old_stack"))]) (.seq (.ifElse (.var "err") (.seq (.exprStmt (.call "PyErr_SetFromErrno" [(.var "PyExc_OSError")])) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.field (.field (.var "_PyRuntime") "faulthandler") "stack") "ss_sp")])) (.seq (.assignField (.field (.field (.var "_PyRuntime") "faulthandler") "stack") "ss_sp" (.int 0)) (.ret (.unop .neg (.int 1)))))) .nop) (.ret (.int 0))))))) }

def c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_fn [] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_size")] h; (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) CVal.null "faulthandler") "stack") "ss_sp") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_fn [] h).exc.isSome = true ∧ callCFuncRet c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_fn [] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_size")] h; let s_2 := defaultCEnv "sigaltstack" [(evalUnOp .addr (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) CVal.null "faulthandler") "stack")), (evalUnOp .addr (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) CVal.null "faulthandler") "old_stack"))] (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1); (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) CVal.null "faulthandler") "stack") "ss_sp") (CVal.int 0))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_fn [] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_size")] h; let s_2 := defaultCEnv "sigaltstack" [(evalUnOp .addr (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) CVal.null "faulthandler") "stack")), (evalUnOp .addr (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) CVal.null "faulthandler") "old_stack"))] (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1); (((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) (fieldVal (setFieldVal s_1.2 (fieldVal h (fieldVal h CVal.null "faulthandler") "stack") "ss_sp" s_1.1) CVal.null "faulthandler") "stack") "ss_sp") (CVal.int 0))).truthy = false → (s_2.1).truthy = false → (callCFuncRet c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_fn [] h = (CVal.int 0))))

theorem c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_thm : c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_spec := by unfold c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_spec c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:906-930` (`setup_ga`). -/
def c_Objects_genericaliasobject_c_setup_ga_L906_fn : CFunc :=
  { name := "setup_ga"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 906
    lineEnd := 930
    params := ["alias", "origin", "args"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.callAssign "args" "PyTuple_Pack" [(.int 1), (.var "args")]) (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.int 0)) .nop)) (.exprStmt (.call "Py_INCREF" [(.var "args")]))) (.seq (.assignField (.var "alias") "origin" (.call "_Py_NewRef" [(.var "origin")])) (.seq (.assignField (.var "alias") "args" (.var "args")) (.seq (.assignField (.var "alias") "parameters" (.int 0)) (.seq (.assignField (.var "alias") "weakreflist" (.int 0)) (.seq (.ifElse (.binop .ne (.call "PyVectorcall_Function" [(.var "origin")]) (.int 0)) (.assignField (.var "alias") "vectorcall" (.var "ga_vectorcall")) (.assignField (.var "alias") "vectorcall" (.int 0))) (.ret (.int 1)))))))) }

def c_Objects_genericaliasobject_c_setup_ga_L906_spec : Prop :=
  ∀ (h : CHeap) (o_alias : Nat) (a_origin : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_args] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_Pack" [(CVal.int 1), a_args] s_2.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_setup_ga_L906_fn [(CVal.ptr o_alias), a_origin, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_args] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_Pack" [(CVal.int 1), a_args] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [a_origin] s_3.2; let s_5 := defaultCEnv "PyVectorcall_Function" [a_origin] ((((s_4.2.setField o_alias "origin" s_4.1).setField o_alias "args" s_3.1).setField o_alias "parameters" (CVal.int 0)).setField o_alias "weakreflist" (CVal.int 0)); (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_setup_ga_L906_fn [(CVal.ptr o_alias), a_origin, a_args] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_args] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "PyTuple_Pack" [(CVal.int 1), a_args] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [a_origin] s_3.2; let s_5 := defaultCEnv "PyVectorcall_Function" [a_origin] ((((s_4.2.setField o_alias "origin" s_4.1).setField o_alias "args" s_3.1).setField o_alias "parameters" (CVal.int 0)).setField o_alias "weakreflist" (CVal.int 0)); (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_setup_ga_L906_fn [(CVal.ptr o_alias), a_origin, a_args] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_args] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "Py_INCREF" [a_args] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [a_origin] s_3.2; let s_5 := defaultCEnv "PyVectorcall_Function" [a_origin] ((((s_4.2.setField o_alias "origin" s_4.1).setField o_alias "args" a_args).setField o_alias "parameters" (CVal.int 0)).setField o_alias "weakreflist" (CVal.int 0)); (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_setup_ga_L906_fn [(CVal.ptr o_alias), a_origin, a_args] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_args] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_1.2; let s_3 := defaultCEnv "Py_INCREF" [a_args] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [a_origin] s_3.2; let s_5 := defaultCEnv "PyVectorcall_Function" [a_origin] ((((s_4.2.setField o_alias "origin" s_4.1).setField o_alias "args" a_args).setField o_alias "parameters" (CVal.int 0)).setField o_alias "weakreflist" (CVal.int 0)); (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_setup_ga_L906_fn [(CVal.ptr o_alias), a_origin, a_args] h = (CVal.int 1))))

theorem c_Objects_genericaliasobject_c_setup_ga_L906_thm : c_Objects_genericaliasobject_c_setup_ga_L906_spec := by unfold c_Objects_genericaliasobject_c_setup_ga_L906_spec c_Objects_genericaliasobject_c_setup_ga_L906_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:959-979` (`ga_iternext`). -/
def c_Objects_genericaliasobject_c_ga_iternext_L959_fn : CFunc :=
  { name := "ga_iternext"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 959
    lineEnd := 979
    params := ["op"]
    body := (.seq (.assignLocal "gi" (.var "op")) (.seq (.seq (.assignLocal "obj" (.field (.var "gi") "obj")) (.assignField (.var "gi") "obj" (.int 0))) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetNone" [(.var "PyExc_StopIteration")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "alias" (.var "obj")) (.seq (.callAssign "starred_alias" "Py_GenericAlias" [(.field (.var "alias") "origin"), (.field (.var "alias") "args")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.seq (.ifElse (.binop .eq (.var "starred_alias") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "starred_alias") "starred" (.int 1)) (.ret (.var "starred_alias")))))))))) }

def c_Objects_genericaliasobject_c_ga_iternext_L959_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .eq (h.fields o_op "obj") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Objects_genericaliasobject_c_ga_iternext_L959_fn [(CVal.ptr o_op)] h).fields o_op "obj" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "obj" → (callCFuncHeap c_Objects_genericaliasobject_c_ga_iternext_L959_fn [(CVal.ptr o_op)] h).fields o_op f' = h.fields o_op f') ∧ (callCFuncHeap c_Objects_genericaliasobject_c_ga_iternext_L959_fn [(CVal.ptr o_op)] h).exc.isSome = true ∧ callCFuncRet c_Objects_genericaliasobject_c_ga_iternext_L959_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "Py_GenericAlias" [(fieldVal (h.setField o_op "obj" (CVal.int 0)) (h.fields o_op "obj") "origin"), (fieldVal (h.setField o_op "obj" (CVal.int 0)) (h.fields o_op "obj") "args")] (h.setField o_op "obj" (CVal.int 0)); (((evalBinOp .eq (h.fields o_op "obj") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_iternext_L959_fn [(CVal.ptr o_op)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_GenericAlias" [(fieldVal (h.setField o_op "obj" (CVal.int 0)) (h.fields o_op "obj") "origin"), (fieldVal (h.setField o_op "obj" (CVal.int 0)) (h.fields o_op "obj") "args")] (h.setField o_op "obj" (CVal.int 0)); (((evalBinOp .eq (h.fields o_op "obj") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_iternext_L959_fn [(CVal.ptr o_op)] h = s_1.1)))

theorem c_Objects_genericaliasobject_c_ga_iternext_L959_thm : c_Objects_genericaliasobject_c_ga_iternext_L959_spec := by unfold c_Objects_genericaliasobject_c_ga_iternext_L959_spec c_Objects_genericaliasobject_c_ga_iternext_L959_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:1007-1029` (`ga_iter_reduce`). -/
def c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_fn : CFunc :=
  { name := "ga_iter_reduce"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 1007
    lineEnd := 1029
    params := ["self", "_unused_ignored"]
    body := (.seq (.callAssign "iter" "_PyEval_GetBuiltin" [(.unop .addr (.opaque "_Py_ID:iter" []))]) (.seq (.assignLocal "gi" (.var "self")) (.seq (.callAssign "obj" "_Py_XNewRef" [(.field (.var "gi") "obj")]) (.ifElse (.var "obj") (.seq (.callAssign "result" "Py_BuildValue" [(.str "N(O)"), (.var "iter"), (.var "obj")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.var "result")))) (.ret (.call "Py_BuildValue" [(.str "N(())"), (.var "iter")])))))) }

def c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:iter" []))] h; let s_2 := defaultCEnv "_Py_XNewRef" [(s_1.2.fields o_self "obj")] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "N(O)"), s_1.1, s_2.1] s_2.2; ((s_2.1).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_fn [(CVal.ptr o_self), a__unused_ignored] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:iter" []))] h; let s_2 := defaultCEnv "_Py_XNewRef" [(s_1.2.fields o_self "obj")] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "N(())"), s_1.1] s_2.2; ((s_2.1).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_fn [(CVal.ptr o_self), a__unused_ignored] h = s_3.1)))

theorem c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_thm : c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_spec := by unfold c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_spec c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:222-248` (`_PyLong_Copy`). -/
def c_Objects_longobject_c__PyLong_Copy_L222_fn : CFunc :=
  { name := "_PyLong_Copy"
    pyFile := "Objects/longobject.c"
    lineStart := 222
    lineEnd := 248
    params := ["src"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.call "_PyLong_IsCompact" [(.var "src")]) (.seq (.callAssign "ival" "_PyLong_CompactValue" [(.var "src")]) (.seq (.ifElse (.binop .and (.binop .le (.unop .neg (.int 5)) (.var "ival")) (.binop .lt (.var "ival") (.int 1025))) (.ret (.call "get_small_int" [(.var "ival")])) .nop) (.callAssign "sign" "_PyLong_CompactSign" [(.var "src")]))) (.callAssign "sign" "_PyLong_NonCompactSign" [(.var "src")])) (.seq (.callAssign "size" "_PyLong_DigitCount" [(.var "src")]) (.seq (.callAssign "result" "long_alloc" [(.var "size")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_PyLong_SetSignAndDigitCount" [(.var "result"), (.var "sign"), (.var "size")])) (.seq (.exprStmt (.call "memcpy" [(.field (.field (.var "result") "long_value") "ob_digit"), (.field (.field (.var "src") "long_value") "ob_digit"), (.binop .mul (.var "size") (.opaque "sizeof_digit" []))])) (.ret (.var "result"))))))))) }

def c_Objects_longobject_c__PyLong_Copy_L222_spec : Prop :=
  ∀ (h : CHeap) (o_src : Nat),
    (let s_1 := defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_src)] h; let s_2 := defaultCEnv "_PyLong_CompactValue" [(CVal.ptr o_src)] s_1.2; let s_3 := defaultCEnv "get_small_int" [s_2.1] s_2.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .le (evalUnOp .neg (CVal.int 5)) s_2.1) (evalBinOp .lt s_2.1 (CVal.int 1025)))).truthy = true → (callCFuncRet c_Objects_longobject_c__PyLong_Copy_L222_fn [(CVal.ptr o_src)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_src)] h; let s_2 := defaultCEnv "_PyLong_CompactValue" [(CVal.ptr o_src)] s_1.2; let s_3 := defaultCEnv "_PyLong_CompactSign" [(CVal.ptr o_src)] s_2.2; let s_4 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_src)] s_3.2; let s_5 := defaultCEnv "long_alloc" [s_4.1] s_4.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .le (evalUnOp .neg (CVal.int 5)) s_2.1) (evalBinOp .lt s_2.1 (CVal.int 1025)))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c__PyLong_Copy_L222_fn [(CVal.ptr o_src)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_src)] h; let s_2 := defaultCEnv "_PyLong_CompactValue" [(CVal.ptr o_src)] s_1.2; let s_3 := defaultCEnv "_PyLong_CompactSign" [(CVal.ptr o_src)] s_2.2; let s_4 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_src)] s_3.2; let s_5 := defaultCEnv "long_alloc" [s_4.1] s_4.2; ((s_1.1).truthy = true → ((evalBinOp .and (evalBinOp .le (evalUnOp .neg (CVal.int 5)) s_2.1) (evalBinOp .lt s_2.1 (CVal.int 1025)))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_longobject_c__PyLong_Copy_L222_fn [(CVal.ptr o_src)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_src)] h; let s_2 := defaultCEnv "_PyLong_NonCompactSign" [(CVal.ptr o_src)] s_1.2; let s_3 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_src)] s_2.2; let s_4 := defaultCEnv "long_alloc" [s_3.1] s_3.2; ((s_1.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c__PyLong_Copy_L222_fn [(CVal.ptr o_src)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyLong_IsCompact" [(CVal.ptr o_src)] h; let s_2 := defaultCEnv "_PyLong_NonCompactSign" [(CVal.ptr o_src)] s_1.2; let s_3 := defaultCEnv "_PyLong_DigitCount" [(CVal.ptr o_src)] s_2.2; let s_4 := defaultCEnv "long_alloc" [s_3.1] s_3.2; ((s_1.1).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_longobject_c__PyLong_Copy_L222_fn [(CVal.ptr o_src)] h = s_4.1)))

theorem c_Objects_longobject_c__PyLong_Copy_L222_thm : c_Objects_longobject_c__PyLong_Copy_L222_spec := by unfold c_Objects_longobject_c__PyLong_Copy_L222_spec c_Objects_longobject_c__PyLong_Copy_L222_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:1525-1555` (`PyLong_AsVoidPtr`). -/
def c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_fn : CFunc :=
  { name := "PyLong_AsVoidPtr"
    pyFile := "Objects/longobject.c"
    lineStart := 1525
    lineEnd := 1555
    params := ["vv"]
    body := (.seq (.ifElse (.binop .and (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "vv")]), (.binop .shl (.int 1) (.int 24))]) (.call "_PyLong_IsNegative" [(.var "vv")])) (.callAssign "x" "PyLong_AsLong" [(.var "vv")]) (.callAssign "x" "PyLong_AsUnsignedLong" [(.var "vv")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "x") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ret (.var "x")))) }

def c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_spec : Prop :=
  ∀ (h : CHeap) (a_vv : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_vv] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsNegative" [a_vv] s_2.2; let s_4 := defaultCEnv "PyLong_AsLong" [a_vv] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .and s_2.1 s_3.1)).truthy = true → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_fn [a_vv] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_vv] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsNegative" [a_vv] s_2.2; let s_4 := defaultCEnv "PyLong_AsLong" [a_vv] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .and s_2.1 s_3.1)).truthy = true → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_fn [a_vv] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_vv] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsNegative" [a_vv] s_2.2; let s_4 := defaultCEnv "PyLong_AsUnsignedLong" [a_vv] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .and s_2.1 s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_fn [a_vv] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_vv] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsNegative" [a_vv] s_2.2; let s_4 := defaultCEnv "PyLong_AsUnsignedLong" [a_vv] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .and s_2.1 s_3.1)).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1))) s_5.1)).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_fn [a_vv] h = s_4.1)))

theorem c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_thm : c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_spec := by unfold c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_spec c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:3567-3596` (`PyLong_AsDouble`). -/
def c_Objects_longobject_c_PyLong_AsDouble_L3567_fn : CFunc :=
  { name := "PyLong_AsDouble"
    pyFile := "Objects/longobject.c"
    lineStart := 3567
    lineEnd := 3596
    params := ["v"]
    body := (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/longobject.c"), (.int 3573)])) (.ret (.unop .neg (.opaque "float_1" [])))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "v")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "an integer is required")])) (.ret (.unop .neg (.opaque "float_1" [])))) .nop) (.seq (.ifElse (.call "_PyLong_IsCompact" [(.var "v")]) (.ret (.call "_PyLong_CompactValue" [(.var "v")])) .nop) (.seq (.callAssign "x" "_PyLong_Frexp" [(.var "v"), (.unop .addr (.var "exponent"))]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .gt (.var "exponent") (.int 1024)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "int too large to convert to float")])) (.ret (.unop .neg (.opaque "float_1" [])))) .nop) (.ret (.call "ldexp" [(.var "x"), (.var "exponent")]))))))))) }

def c_Objects_longobject_c_PyLong_AsDouble_L3567_spec : Prop :=
  ∀ (h : CHeap) (a_v : CVal),
    (((evalBinOp .eq a_v (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_AsDouble_L3567_fn [a_v] h = (evalUnOp .neg (CVal.opaque "float_1" [])))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Objects_longobject_c_PyLong_AsDouble_L3567_fn [a_v] h).exc.isSome = true ∧ callCFuncRet c_Objects_longobject_c_PyLong_AsDouble_L3567_fn [a_v] h = (evalUnOp .neg (CVal.opaque "float_1" []))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_v] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "_PyLong_IsCompact" [a_v] s_2.2; let s_4 := defaultCEnv "_PyLong_CompactValue" [a_v] s_3.2; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_AsDouble_L3567_fn [a_v] h = s_4.1)))

theorem c_Objects_longobject_c_PyLong_AsDouble_L3567_thm : c_Objects_longobject_c_PyLong_AsDouble_L3567_spec := by unfold c_Objects_longobject_c_PyLong_AsDouble_L3567_spec c_Objects_longobject_c_PyLong_AsDouble_L3567_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:142-153` (`newSHA384object`). -/
def c_Modules_sha2module_c_newSHA384object_L142_fn : CFunc :=
  { name := "newSHA384object"
    pyFile := "Modules/sha2module.c"
    lineStart := 142
    lineEnd := 153
    params := ["state"]
    body := (.seq (.callAssign "sha" "_PyObject_GC_New" [(.field (.var "state") "sha384_type")]) (.seq (.ifElse (.unop .not (.var "sha")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "sha") "mutex" (.opaque "compound_lit" [])) (.seq (.assignField (.var "sha") "state" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "sha")])) (.ret (.var "sha"))))))) }

def c_Modules_sha2module_c_newSHA384object_L142_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "sha384_type")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_sha2module_c_newSHA384object_L142_fn [(CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "sha384_type")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Modules_sha2module_c_newSHA384object_L142_fn [(CVal.ptr o_state)] h = s_1.1)))

theorem c_Modules_sha2module_c_newSHA384object_L142_thm : c_Modules_sha2module_c_newSHA384object_L142_spec := by unfold c_Modules_sha2module_c_newSHA384object_L142_spec c_Modules_sha2module_c_newSHA384object_L142_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:156-167` (`newSHA512object`). -/
def c_Modules_sha2module_c_newSHA512object_L156_fn : CFunc :=
  { name := "newSHA512object"
    pyFile := "Modules/sha2module.c"
    lineStart := 156
    lineEnd := 167
    params := ["state"]
    body := (.seq (.callAssign "sha" "_PyObject_GC_New" [(.field (.var "state") "sha512_type")]) (.seq (.ifElse (.unop .not (.var "sha")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "sha") "mutex" (.opaque "compound_lit" [])) (.seq (.assignField (.var "sha") "state" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "sha")])) (.ret (.var "sha"))))))) }

def c_Modules_sha2module_c_newSHA512object_L156_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "sha512_type")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_sha2module_c_newSHA512object_L156_fn [(CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "sha512_type")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Modules_sha2module_c_newSHA512object_L156_fn [(CVal.ptr o_state)] h = s_1.1)))

theorem c_Modules_sha2module_c_newSHA512object_L156_thm : c_Modules_sha2module_c_newSHA512object_L156_spec := by unfold c_Modules_sha2module_c_newSHA512object_L156_spec c_Modules_sha2module_c_newSHA512object_L156_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:202-218` (`update_256`). -/
def c_Modules_sha2module_c_update_256_L202_fn (fuel : Nat) : CFunc :=
  { name := "update_256"
    pyFile := "Modules/sha2module.c"
    lineStart := 202
    lineEnd := 218
    params := ["state", "buf", "len"]
    body := (.seq (.whileLoop fuel (.binop .gt (.var "len") (.int 4294967295)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA2_update_256" [(.var "state"), (.var "buf"), (.int 4294967295)])) (.seq (.assignLocal "len" (.binop .sub (.var "len") (.int 4294967295))) (.assignLocal "buf" (.binop .add (.var "buf") (.int 4294967295)))))) (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA2_update_256" [(.var "state"), (.var "buf"), (.var "len")]))) }

def c_Modules_sha2module_c_update_256_L202_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (a_buf : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_update_256" [a_state, a_buf, a_len] h; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_sha2module_c_update_256_L202_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules_sha2module_c_update_256_L202_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_update_256" [a_state, a_buf, (CVal.int 4294967295)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_update_256" [a_state, (evalBinOp .add a_buf (CVal.int 4294967295)), (evalBinOp .sub a_len (CVal.int 4294967295))] s_1.2; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = true → ((evalBinOp .gt (evalBinOp .sub a_len (CVal.int 4294967295)) (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_sha2module_c_update_256_L202_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules_sha2module_c_update_256_L202_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_2.2).exc)))

theorem c_Modules_sha2module_c_update_256_L202_thm : c_Modules_sha2module_c_update_256_L202_spec := by unfold c_Modules_sha2module_c_update_256_L202_spec c_Modules_sha2module_c_update_256_L202_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:221-237` (`update_512`). -/
def c_Modules_sha2module_c_update_512_L221_fn (fuel : Nat) : CFunc :=
  { name := "update_512"
    pyFile := "Modules/sha2module.c"
    lineStart := 221
    lineEnd := 237
    params := ["state", "buf", "len"]
    body := (.seq (.whileLoop fuel (.binop .gt (.var "len") (.int 4294967295)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA2_update_512" [(.var "state"), (.var "buf"), (.int 4294967295)])) (.seq (.assignLocal "len" (.binop .sub (.var "len") (.int 4294967295))) (.assignLocal "buf" (.binop .add (.var "buf") (.int 4294967295)))))) (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA2_update_512" [(.var "state"), (.var "buf"), (.var "len")]))) }

def c_Modules_sha2module_c_update_512_L221_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (a_buf : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_update_512" [a_state, a_buf, a_len] h; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_sha2module_c_update_512_L221_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules_sha2module_c_update_512_L221_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_update_512" [a_state, a_buf, (CVal.int 4294967295)] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_update_512" [a_state, (evalBinOp .add a_buf (CVal.int 4294967295)), (evalBinOp .sub a_len (CVal.int 4294967295))] s_1.2; (((evalBinOp .gt a_len (CVal.int 4294967295))).truthy = true → ((evalBinOp .gt (evalBinOp .sub a_len (CVal.int 4294967295)) (CVal.int 4294967295))).truthy = false → ((callCFuncHeap (c_Modules_sha2module_c_update_512_L221_fn (fuel + 2)) [a_state, a_buf, a_len] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules_sha2module_c_update_512_L221_fn (fuel + 2)) [a_state, a_buf, a_len] h).exc = (s_2.2).exc)))

theorem c_Modules_sha2module_c_update_512_L221_thm : c_Modules_sha2module_c_update_512_L221_spec := by unfold c_Modules_sha2module_c_update_512_L221_spec c_Modules_sha2module_c_update_512_L221_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:251-276` (`SHA256Type_copy_impl`). -/
def c_Modules_sha2module_c_SHA256Type_copy_impl_L251_fn : CFunc :=
  { name := "SHA256Type_copy_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 251
    lineEnd := 276
    params := ["self", "cls"]
    body := (.seq (.callAssign "state" "_PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "self"), (.field (.var "state") "sha256_type")]) (.ifElse (.binop .eq (.call "newSHA256object" [(.var "state")]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.call "newSHA224object" [(.var "state")]) (.int 0)) (.ret (.int 0)) .nop)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.callAssign "rc" "SHA256copy" [(.var "self"), (.var "newobj")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newobj")])) (.ret (.int 0))) .nop) (.ret (.var "newobj")))))))) }

def c_Modules_sha2module_c_SHA256Type_copy_impl_L251_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha256_type")] s_1.2; let s_3 := defaultCEnv "newSHA256object" [s_1.1] s_2.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA256Type_copy_impl_L251_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha256_type")] s_1.2; let s_3 := defaultCEnv "newSHA256object" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "SHA256copy" [(CVal.ptr o_self), CVal.null] s_4.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA256Type_copy_impl_L251_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha256_type")] s_1.2; let s_3 := defaultCEnv "newSHA256object" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "SHA256copy" [(CVal.ptr o_self), CVal.null] s_4.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha2module_c_SHA256Type_copy_impl_L251_fn [(CVal.ptr o_self), a_cls] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha256_type")] s_1.2; let s_3 := defaultCEnv "newSHA224object" [s_1.1] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA256Type_copy_impl_L251_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha256_type")] s_1.2; let s_3 := defaultCEnv "newSHA224object" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "SHA256copy" [(CVal.ptr o_self), CVal.null] s_4.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA256Type_copy_impl_L251_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha256_type")] s_1.2; let s_3 := defaultCEnv "newSHA224object" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "SHA256copy" [(CVal.ptr o_self), CVal.null] s_4.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha2module_c_SHA256Type_copy_impl_L251_fn [(CVal.ptr o_self), a_cls] h = CVal.null)))

theorem c_Modules_sha2module_c_SHA256Type_copy_impl_L251_thm : c_Modules_sha2module_c_SHA256Type_copy_impl_L251_spec := by unfold c_Modules_sha2module_c_SHA256Type_copy_impl_L251_spec c_Modules_sha2module_c_SHA256Type_copy_impl_L251_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:287-313` (`SHA512Type_copy_impl`). -/
def c_Modules_sha2module_c_SHA512Type_copy_impl_L287_fn : CFunc :=
  { name := "SHA512Type_copy_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 287
    lineEnd := 313
    params := ["self", "cls"]
    body := (.seq (.callAssign "state" "_PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "self"), (.field (.var "state") "sha512_type")]) (.ifElse (.binop .eq (.call "newSHA512object" [(.var "state")]) (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.binop .eq (.call "newSHA384object" [(.var "state")]) (.int 0)) (.ret (.int 0)) .nop)) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.callAssign "rc" "SHA512copy" [(.var "self"), (.var "newobj")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.ifElse (.binop .lt (.var "rc") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newobj")])) (.ret (.int 0))) .nop) (.ret (.var "newobj")))))))) }

def c_Modules_sha2module_c_SHA512Type_copy_impl_L287_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal),
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha512_type")] s_1.2; let s_3 := defaultCEnv "newSHA512object" [s_1.1] s_2.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA512Type_copy_impl_L287_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha512_type")] s_1.2; let s_3 := defaultCEnv "newSHA512object" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "SHA512copy" [(CVal.ptr o_self), CVal.null] s_4.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA512Type_copy_impl_L287_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha512_type")] s_1.2; let s_3 := defaultCEnv "newSHA512object" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "SHA512copy" [(CVal.ptr o_self), CVal.null] s_4.2; ((s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha2module_c_SHA512Type_copy_impl_L287_fn [(CVal.ptr o_self), a_cls] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha512_type")] s_1.2; let s_3 := defaultCEnv "newSHA384object" [s_1.1] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA512Type_copy_impl_L287_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha512_type")] s_1.2; let s_3 := defaultCEnv "newSHA384object" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "SHA512copy" [(CVal.ptr o_self), CVal.null] s_4.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA512Type_copy_impl_L287_fn [(CVal.ptr o_self), a_cls] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_Py_IS_TYPE_impl" [(CVal.ptr o_self), (fieldVal s_1.2 s_1.1 "sha512_type")] s_1.2; let s_3 := defaultCEnv "newSHA384object" [s_1.1] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (s_3.2.fields o_self "mutex"))] s_3.2; let s_5 := defaultCEnv "SHA512copy" [(CVal.ptr o_self), CVal.null] s_4.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_sha2module_c_SHA512Type_copy_impl_L287_fn [(CVal.ptr o_self), a_cls] h = CVal.null)))

theorem c_Modules_sha2module_c_SHA512Type_copy_impl_L287_thm : c_Modules_sha2module_c_SHA512Type_copy_impl_L287_spec := by unfold c_Modules_sha2module_c_SHA512Type_copy_impl_L287_spec c_Modules_sha2module_c_SHA512Type_copy_impl_L287_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:322-333` (`SHA256Type_digest_impl`). -/
def c_Modules_sha2module_c_SHA256Type_digest_impl_L322_fn : CFunc :=
  { name := "SHA256Type_digest_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 322
    lineEnd := 333
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA2_digest_256" [(.field (.var "self") "state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "digest"), (.field (.var "self") "digestsize")])))))) }

def c_Modules_sha2module_c_SHA256Type_digest_impl_L322_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_digest_256" [(s_1.2.fields o_self "state"), CVal.null] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (s_3.2.fields o_self "digestsize")] s_3.2; (callCFuncRet c_Modules_sha2module_c_SHA256Type_digest_impl_L322_fn [(CVal.ptr o_self)] h = s_4.1))

theorem c_Modules_sha2module_c_SHA256Type_digest_impl_L322_thm : c_Modules_sha2module_c_SHA256Type_digest_impl_L322_spec := by unfold c_Modules_sha2module_c_SHA256Type_digest_impl_L322_spec c_Modules_sha2module_c_SHA256Type_digest_impl_L322_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:342-353` (`SHA512Type_digest_impl`). -/
def c_Modules_sha2module_c_SHA512Type_digest_impl_L342_fn : CFunc :=
  { name := "SHA512Type_digest_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 342
    lineEnd := 353
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA2_digest_512" [(.field (.var "self") "state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "PyBytes_FromStringAndSize" [(.var "digest"), (.field (.var "self") "digestsize")])))))) }

def c_Modules_sha2module_c_SHA512Type_digest_impl_L342_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_digest_512" [(s_1.2.fields o_self "state"), CVal.null] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "PyBytes_FromStringAndSize" [CVal.null, (s_3.2.fields o_self "digestsize")] s_3.2; (callCFuncRet c_Modules_sha2module_c_SHA512Type_digest_impl_L342_fn [(CVal.ptr o_self)] h = s_4.1))

theorem c_Modules_sha2module_c_SHA512Type_digest_impl_L342_thm : c_Modules_sha2module_c_SHA512Type_digest_impl_L342_spec := by unfold c_Modules_sha2module_c_SHA512Type_digest_impl_L342_spec c_Modules_sha2module_c_SHA512Type_digest_impl_L342_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:362-371` (`SHA256Type_hexdigest_impl`). -/
def c_Modules_sha2module_c_SHA256Type_hexdigest_impl_L362_fn : CFunc :=
  { name := "SHA256Type_hexdigest_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 362
    lineEnd := 371
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA2_digest_256" [(.field (.var "self") "state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "_Py_strhex" [(.var "digest"), (.field (.var "self") "digestsize")])))))) }

def c_Modules_sha2module_c_SHA256Type_hexdigest_impl_L362_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_digest_256" [(s_1.2.fields o_self "state"), CVal.null] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_Py_strhex" [CVal.null, (s_3.2.fields o_self "digestsize")] s_3.2; (callCFuncRet c_Modules_sha2module_c_SHA256Type_hexdigest_impl_L362_fn [(CVal.ptr o_self)] h = s_4.1))

theorem c_Modules_sha2module_c_SHA256Type_hexdigest_impl_L362_thm : c_Modules_sha2module_c_SHA256Type_hexdigest_impl_L362_spec := by unfold c_Modules_sha2module_c_SHA256Type_hexdigest_impl_L362_spec c_Modules_sha2module_c_SHA256Type_hexdigest_impl_L362_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:380-389` (`SHA512Type_hexdigest_impl`). -/
def c_Modules_sha2module_c_SHA512Type_hexdigest_impl_L380_fn : CFunc :=
  { name := "SHA512Type_hexdigest_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 380
    lineEnd := 389
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_SHA2_digest_512" [(.field (.var "self") "state"), (.var "digest")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.ret (.call "_Py_strhex" [(.var "digest"), (.field (.var "self") "digestsize")])))))) }

def c_Modules_sha2module_c_SHA512Type_hexdigest_impl_L380_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "mutex"))] h; let s_2 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA2_digest_512" [(s_1.2.fields o_self "state"), CVal.null] s_1.2; let s_3 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_2.2.fields o_self "mutex"))] s_2.2; let s_4 := defaultCEnv "_Py_strhex" [CVal.null, (s_3.2.fields o_self "digestsize")] s_3.2; (callCFuncRet c_Modules_sha2module_c_SHA512Type_hexdigest_impl_L380_fn [(CVal.ptr o_self)] h = s_4.1))

theorem c_Modules_sha2module_c_SHA512Type_hexdigest_impl_L380_thm : c_Modules_sha2module_c_SHA512Type_hexdigest_impl_L380_spec := by unfold c_Modules_sha2module_c_SHA512Type_hexdigest_impl_L380_spec c_Modules_sha2module_c_SHA512Type_hexdigest_impl_L380_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:401-412` (`SHA256Type_update_impl`). -/
def c_Modules_sha2module_c_SHA256Type_update_impl_L401_fn : CFunc :=
  { name := "SHA256Type_update_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 401
    lineEnd := 412
    params := ["self", "obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "obj"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "update_256" [(.field (.var "self") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "update_256" [(.field (.var "self") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))]))))) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Modules_sha2module_c_SHA256Type_update_impl_L401_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA256Type_update_impl_L401_fn [(CVal.ptr o_self), a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA256Type_update_impl_L401_fn [(CVal.ptr o_self), a_obj] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = false → (callCFuncRet c_Modules_sha2module_c_SHA256Type_update_impl_L401_fn [(CVal.ptr o_self), a_obj] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules_sha2module_c_SHA256Type_update_impl_L401_thm : c_Modules_sha2module_c_SHA256Type_update_impl_L401_spec := by unfold c_Modules_sha2module_c_SHA256Type_update_impl_L401_spec c_Modules_sha2module_c_SHA256Type_update_impl_L401_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:424-435` (`SHA512Type_update_impl`). -/
def c_Modules_sha2module_c_SHA512Type_update_impl_L424_fn : CFunc :=
  { name := "SHA512Type_update_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 424
    lineEnd := 435
    params := ["self", "obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "obj"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "update_512" [(.field (.var "self") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "update_512" [(.field (.var "self") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))]))))) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Modules_sha2module_c_SHA512Type_update_impl_L424_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA512Type_update_impl_L424_fn [(CVal.ptr o_self), a_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = true → (callCFuncRet c_Modules_sha2module_c_SHA512Type_update_impl_L424_fn [(CVal.ptr o_self), a_obj] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_obj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = false → (callCFuncRet c_Modules_sha2module_c_SHA512Type_update_impl_L424_fn [(CVal.ptr o_self), a_obj] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules_sha2module_c_SHA512Type_update_impl_L424_thm : c_Modules_sha2module_c_SHA512Type_update_impl_L424_spec := by unfold c_Modules_sha2module_c_SHA512Type_update_impl_L424_spec c_Modules_sha2module_c_SHA512Type_update_impl_L424_fn; c_wp_loop

/-- Mirror of `Modules/faulthandler.c:917-947` (`faulthandler_register`). -/
def c_Modules_faulthandler_c_faulthandler_register_L917_fn : CFunc :=
  { name := "faulthandler_register"
    pyFile := "Modules/faulthandler.c"
    lineStart := 917
    lineEnd := 947
    params := ["signum", "chain", "previous_p"]
    body := (.seq (.assignField (.field (.var "action") "__sigaction_handler") "sa_handler" (.var "faulthandler_user")) (.seq (.exprStmt (.call "sigemptyset" [(.unop .addr (.field (.var "action") "sa_mask"))])) (.seq (.assignField (.var "action") "sa_flags" (.int 268435456)) (.seq (.ifElse (.var "chain") (.assignField (.var "action") "sa_flags" (.int 1073741824)) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "action") "sa_flags" (.binop .bor (.field (.var "action") "sa_flags") (.int 134217728))) (.ret (.call "sigaction" [(.var "signum"), (.unop .addr (.var "action")), (.var "previous_p")])))))))) }

def c_Modules_faulthandler_c_faulthandler_register_L917_spec : Prop :=
  ∀ (h : CHeap) (a_signum : CVal) (a_chain : CVal) (a_previous_p : CVal),
    (let s_1 := defaultCEnv "sigemptyset" [(evalUnOp .addr (fieldVal (setFieldVal h (fieldVal h CVal.null "__sigaction_handler") "sa_handler" CVal.null) CVal.null "sa_mask"))] (setFieldVal h (fieldVal h CVal.null "__sigaction_handler") "sa_handler" CVal.null); let s_2 := defaultCEnv "sigaction" [a_signum, (evalUnOp .addr CVal.null), a_previous_p] (setFieldVal (setFieldVal (setFieldVal s_1.2 CVal.null "sa_flags" (CVal.int 268435456)) CVal.null "sa_flags" (CVal.int 1073741824)) CVal.null "sa_flags" (evalBinOp .bor (fieldVal (setFieldVal (setFieldVal s_1.2 CVal.null "sa_flags" (CVal.int 268435456)) CVal.null "sa_flags" (CVal.int 1073741824)) CVal.null "sa_flags") (CVal.int 134217728))); ((a_chain).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_register_L917_fn [a_signum, a_chain, a_previous_p] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "sigemptyset" [(evalUnOp .addr (fieldVal (setFieldVal h (fieldVal h CVal.null "__sigaction_handler") "sa_handler" CVal.null) CVal.null "sa_mask"))] (setFieldVal h (fieldVal h CVal.null "__sigaction_handler") "sa_handler" CVal.null); let s_2 := defaultCEnv "sigaction" [a_signum, (evalUnOp .addr CVal.null), a_previous_p] (setFieldVal (setFieldVal s_1.2 CVal.null "sa_flags" (CVal.int 268435456)) CVal.null "sa_flags" (evalBinOp .bor (fieldVal (setFieldVal s_1.2 CVal.null "sa_flags" (CVal.int 268435456)) CVal.null "sa_flags") (CVal.int 134217728))); ((a_chain).truthy = false → (callCFuncRet c_Modules_faulthandler_c_faulthandler_register_L917_fn [a_signum, a_chain, a_previous_p] h = s_2.1)))

theorem c_Modules_faulthandler_c_faulthandler_register_L917_thm : c_Modules_faulthandler_c_faulthandler_register_L917_spec := by unfold c_Modules_faulthandler_c_faulthandler_register_L917_spec c_Modules_faulthandler_c_faulthandler_register_L917_fn; c_wp_loop

/-- Mirror of `Modules/faulthandler.c:957-988` (`faulthandler_user`). -/
def c_Modules_faulthandler_c_faulthandler_user_L957_fn : CFunc :=
  { name := "faulthandler_user"
    pyFile := "Modules/faulthandler.c"
    lineStart := 957
    lineEnd := 988
    params := ["signum"]
    body := (.seq (.assignLocal "save_errno" (.unop .deref (.call "__errno_location" []))) (.seq (.assignLocal "user" (.unop .addr (.index (.field (.field (.var "_PyRuntime") "faulthandler") "user_signals") (.var "signum")))) (.seq (.ifElse (.unop .not (.field (.var "user") "enabled")) (.ret .void) .nop) (.seq (.exprStmt (.call "faulthandler_dump_traceback" [(.field (.var "user") "fd"), (.field (.var "user") "all_threads"), (.field (.var "user") "interp"), (.field (.var "user") "max_threads")])) (.ifElse (.field (.var "user") "chain") (.seq (.exprStmt (.call "sigaction" [(.var "signum"), (.unop .addr (.field (.var "user") "previous")), (.int 0)])) (.seq (.exprStmt (.var "save_errno")) (.seq (.exprStmt (.call "raise" [(.var "signum")])) (.seq (.assignLocal "save_errno" (.unop .deref (.call "__errno_location" []))) (.seq (.exprStmt (.call "faulthandler_register" [(.var "signum"), (.field (.var "user") "chain"), (.int 0)])) (.exprStmt (.var "save_errno"))))))) .nop))))) }

def c_Modules_faulthandler_c_faulthandler_user_L957_spec : Prop :=
  ∀ (h : CHeap) (i_signum : Int),
    (let s_1 := defaultCEnv "__errno_location" [] h; (((evalUnOp .not (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "enabled"))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_user_L957_fn [(CVal.int i_signum)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "__errno_location" [] h; let s_2 := defaultCEnv "faulthandler_dump_traceback" [(fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "fd"), (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "all_threads"), (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "interp"), (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "max_threads")] s_1.2; let s_3 := defaultCEnv "sigaction" [(CVal.int i_signum), (evalUnOp .addr (fieldVal s_2.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "previous")), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "raise" [(CVal.int i_signum)] s_3.2; let s_5 := defaultCEnv "__errno_location" [] s_4.2; let s_6 := defaultCEnv "faulthandler_register" [(CVal.int i_signum), (fieldVal s_5.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "chain"), (CVal.int 0)] s_5.2; (((evalUnOp .not (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "enabled"))).truthy = false → ((fieldVal s_2.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "chain")).truthy = true → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_user_L957_fn [(CVal.int i_signum)] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_user_L957_fn [(CVal.int i_signum)] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "__errno_location" [] h; let s_2 := defaultCEnv "faulthandler_dump_traceback" [(fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "fd"), (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "all_threads"), (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "interp"), (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "max_threads")] s_1.2; (((evalUnOp .not (fieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "enabled"))).truthy = false → ((fieldVal s_2.2 (evalUnOp .addr (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "faulthandler") "user_signals") (CVal.int i_signum))) "chain")).truthy = false → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_user_L957_fn [(CVal.int i_signum)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_user_L957_fn [(CVal.int i_signum)] h).exc = (s_2.2).exc)))

theorem c_Modules_faulthandler_c_faulthandler_user_L957_thm : c_Modules_faulthandler_c_faulthandler_user_L957_spec := by unfold c_Modules_faulthandler_c_faulthandler_user_L957_spec c_Modules_faulthandler_c_faulthandler_user_L957_fn; c_wp_loop

/-- Mirror of `Modules/faulthandler.c:1089-1102` (`faulthandler_unregister`). -/
def c_Modules_faulthandler_c_faulthandler_unregister_L1089_fn : CFunc :=
  { name := "faulthandler_unregister"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1089
    lineEnd := 1102
    params := ["user", "signum"]
    body := (.seq (.ifElse (.unop .not (.field (.var "user") "enabled")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "user") "enabled" (.int 0)) (.seq (.exprStmt (.call "sigaction" [(.var "signum"), (.unop .addr (.field (.var "user") "previous")), (.int 0)])) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "user") "file"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.assignField (.var "user") "fd" (.unop .neg (.int 1))) (.ret (.int 1))))))) }

def c_Modules_faulthandler_c_faulthandler_unregister_L1089_spec : Prop :=
  ∀ (h : CHeap) (o_user : Nat) (a_signum : CVal),
    (((evalUnOp .not (h.fields o_user "enabled"))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_unregister_L1089_fn [(CVal.ptr o_user), a_signum] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "sigaction" [a_signum, (evalUnOp .addr ((h.setField o_user "enabled" (CVal.int 0)).fields o_user "previous")), (CVal.int 0)] (h.setField o_user "enabled" (CVal.int 0)); (((evalUnOp .not (h.fields o_user "enabled"))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_user "file"))) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_unregister_L1089_fn [(CVal.ptr o_user), a_signum] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "sigaction" [a_signum, (evalUnOp .addr ((h.setField o_user "enabled" (CVal.int 0)).fields o_user "previous")), (CVal.int 0)] (h.setField o_user "enabled" (CVal.int 0)); (((evalUnOp .not (h.fields o_user "enabled"))).truthy = false → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (s_1.2.fields o_user "file"))) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_faulthandler_c_faulthandler_unregister_L1089_fn [(CVal.ptr o_user), a_signum] h = (CVal.int 1))))

theorem c_Modules_faulthandler_c_faulthandler_unregister_L1089_thm : c_Modules_faulthandler_c_faulthandler_unregister_L1089_spec := by unfold c_Modules_faulthandler_c_faulthandler_unregister_L1089_spec c_Modules_faulthandler_c_faulthandler_unregister_L1089_fn; c_wp_loop

/-- Mirror of `Modules/faulthandler.c:1224-1252` (`faulthandler__fatal_error_c_thread_impl`). -/
def c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_fn : CFunc :=
  { name := "faulthandler__fatal_error_c_thread_impl"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1224
    lineEnd := 1252
    params := ["module"]
    body := (.seq (.exprStmt (.call "faulthandler_suppress_crash_report" [])) (.seq (.callAssign "lock" "PyThread_allocate_lock" []) (.seq (.ifElse (.binop .eq (.var "lock") (.int 0)) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.var "lock"), (.int 1)])) (.seq (.callAssign "tid" "PyThread_start_new_thread" [(.var "faulthandler_fatal_error_thread"), (.var "lock")]) (.seq (.ifElse (.binop .eq (.var "tid") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_free_lock" [(.var "lock")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "unable to start the thread")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.var "lock"), (.int 1)])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.var "lock")])) (.seq (.exprStmt (.call "PyThread_free_lock" [(.var "lock")])) (.ret (.unop .addr (.opaque "Py_None" [])))))))))))) }

def c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (let s_1 := defaultCEnv "faulthandler_suppress_crash_report" [] h; let s_2 := defaultCEnv "PyThread_allocate_lock" [] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_fn [a_module] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "faulthandler_suppress_crash_report" [] h; let s_2 := defaultCEnv "PyThread_allocate_lock" [] s_1.2; let s_3 := defaultCEnv "PyThread_acquire_lock" [s_2.1, (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "PyThread_start_new_thread" [CVal.null, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_fn [a_module] h).exc.isSome = true ∧ callCFuncRet c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_fn [a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "faulthandler_suppress_crash_report" [] h; let s_2 := defaultCEnv "PyThread_allocate_lock" [] s_1.2; let s_3 := defaultCEnv "PyThread_acquire_lock" [s_2.1, (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "PyThread_start_new_thread" [CVal.null, s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_fn [a_module] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_thm : c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_spec := by unfold c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_spec c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:116-126` (`newSHA224object`). -/
def c_Modules_sha2module_c_newSHA224object_L116_fn : CFunc :=
  { name := "newSHA224object"
    pyFile := "Modules/sha2module.c"
    lineStart := 116
    lineEnd := 126
    params := ["state"]
    body := (.seq (.callAssign "sha" "_PyObject_GC_New" [(.field (.var "state") "sha224_type")]) (.seq (.ifElse (.unop .not (.var "sha")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "sha") "mutex" (.opaque "compound_lit" [])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "sha")])) (.ret (.var "sha")))))) }

def c_Modules_sha2module_c_newSHA224object_L116_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "sha224_type")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_sha2module_c_newSHA224object_L116_fn [(CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "sha224_type")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Modules_sha2module_c_newSHA224object_L116_fn [(CVal.ptr o_state)] h = s_1.1)))

theorem c_Modules_sha2module_c_newSHA224object_L116_thm : c_Modules_sha2module_c_newSHA224object_L116_spec := by unfold c_Modules_sha2module_c_newSHA224object_L116_spec c_Modules_sha2module_c_newSHA224object_L116_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:129-139` (`newSHA256object`). -/
def c_Modules_sha2module_c_newSHA256object_L129_fn : CFunc :=
  { name := "newSHA256object"
    pyFile := "Modules/sha2module.c"
    lineStart := 129
    lineEnd := 139
    params := ["state"]
    body := (.seq (.callAssign "sha" "_PyObject_GC_New" [(.field (.var "state") "sha256_type")]) (.seq (.ifElse (.unop .not (.var "sha")) (.ret (.int 0)) .nop) (.seq (.assignField (.var "sha") "mutex" (.opaque "compound_lit" [])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "sha")])) (.ret (.var "sha")))))) }

def c_Modules_sha2module_c_newSHA256object_L129_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "sha256_type")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_sha2module_c_newSHA256object_L129_fn [(CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "sha256_type")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Modules_sha2module_c_newSHA256object_L129_fn [(CVal.ptr o_state)] h = s_1.1)))

theorem c_Modules_sha2module_c_newSHA256object_L129_thm : c_Modules_sha2module_c_newSHA256object_L129_spec := by unfold c_Modules_sha2module_c_newSHA256object_L129_spec c_Modules_sha2module_c_newSHA256object_L129_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Objects-longobject-c-PyLong-AsUInt32-L6856"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_AsUInt32"]
    statement := "PyLong_AsUInt32 satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/longobject.c:6856-6859"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_AsUInt32_L6856_spec
    thm := some ``c_Objects_longobject_c_PyLong_AsUInt32_L6856_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-AsUInt64-L6861"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_AsUInt64"]
    statement := "PyLong_AsUInt64 satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/longobject.c:6861-6864"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_AsUInt64_L6861_spec
    thm := some ``c_Objects_longobject_c_PyLong_AsUInt64_L6861_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-Export-L6883"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_Export"]
    statement := "PyLong_Export satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/longobject.c:6883-6922"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_Export_L6883_spec
    thm := some ``c_Objects_longobject_c_PyLong_Export_L6883_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-AnyFile-L64"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyRun_AnyFile"]
    statement := "_PyRun_AnyFile satisfies exact postconditions on all 7 branch path(s)"
    source := "Python/pythonrun.c:64-91"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyRun_AnyFile_L64_spec
    thm := some ``c_Python_pythonrun_c__PyRun_AnyFile_L64_thm },
  { id := "c-wp-Python-pythonrun-c-set-main-loader-L455"
    pyFile := "Python/pythonrun.c"
    pyFns := ["set_main_loader"]
    statement := "set_main_loader satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/pythonrun.c:455-477"
    status := .proven
    prop := ``c_Python_pythonrun_c_set_main_loader_L455_spec
    thm := some ``c_Python_pythonrun_c_set_main_loader_L455_thm },
  { id := "c-wp-Python-pythonrun-c-PyErr-Display-L1201"
    pyFile := "Python/pythonrun.c"
    pyFns := ["PyErr_Display"]
    statement := "PyErr_Display satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/pythonrun.c:1201-1223"
    status := .proven
    prop := ``c_Python_pythonrun_c_PyErr_Display_L1201_spec
    thm := some ``c_Python_pythonrun_c_PyErr_Display_L1201_thm },
  { id := "c-wp-Python-pythonrun-c-PyRun-File-L1302"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyRun_File"]
    statement := "_PyRun_File satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/pythonrun.c:1302-1332"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyRun_File_L1302_spec
    thm := some ``c_Python_pythonrun_c__PyRun_File_L1302_thm },
  { id := "c-wp-Python-pythonrun-c-flush-io-L1368"
    pyFile := "Python/pythonrun.c"
    pyFns := ["flush_io"]
    statement := "flush_io satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/pythonrun.c:1368-1375"
    status := .proven
    prop := ``c_Python_pythonrun_c_flush_io_L1368_spec
    thm := some ``c_Python_pythonrun_c_flush_io_L1368_thm },
  { id := "c-wp-Python-pythonrun-c-PyObject-SupportedAsScript-L1606"
    pyFile := "Python/pythonrun.c"
    pyFns := ["_PyObject_SupportedAsScript"]
    statement := "_PyObject_SupportedAsScript satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/pythonrun.c:1606-1623"
    status := .proven
    prop := ``c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_spec
    thm := some ``c_Python_pythonrun_c__PyObject_SupportedAsScript_L1606_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-dump-traceback-L187"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_dump_traceback"]
    statement := "faulthandler_dump_traceback satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/faulthandler.c:187-221"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_dump_traceback_L187_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-allocate-stack-L507"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_allocate_stack"]
    statement := "faulthandler_allocate_stack satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/faulthandler.c:507-529"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_allocate_stack_L507_thm },
  { id := "c-wp-Objects-genericaliasobject-c-setup-ga-L906"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["setup_ga"]
    statement := "setup_ga satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/genericaliasobject.c:906-930"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_setup_ga_L906_spec
    thm := some ``c_Objects_genericaliasobject_c_setup_ga_L906_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-iternext-L959"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_iternext"]
    statement := "ga_iternext satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/genericaliasobject.c:959-979"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_iternext_L959_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_iternext_L959_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-iter-reduce-L1007"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_iter_reduce"]
    statement := "ga_iter_reduce satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/genericaliasobject.c:1007-1029"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_iter_reduce_L1007_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-Copy-L222"
    pyFile := "Objects/longobject.c"
    pyFns := ["_PyLong_Copy"]
    statement := "_PyLong_Copy satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/longobject.c:222-248"
    status := .proven
    prop := ``c_Objects_longobject_c__PyLong_Copy_L222_spec
    thm := some ``c_Objects_longobject_c__PyLong_Copy_L222_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-AsVoidPtr-L1525"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_AsVoidPtr"]
    statement := "PyLong_AsVoidPtr satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/longobject.c:1525-1555"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_spec
    thm := some ``c_Objects_longobject_c_PyLong_AsVoidPtr_L1525_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-AsDouble-L3567"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_AsDouble"]
    statement := "PyLong_AsDouble satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/longobject.c:3567-3596"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_AsDouble_L3567_spec
    thm := some ``c_Objects_longobject_c_PyLong_AsDouble_L3567_thm },
  { id := "c-wp-Modules-sha2module-c-newSHA384object-L142"
    pyFile := "Modules/sha2module.c"
    pyFns := ["newSHA384object"]
    statement := "newSHA384object satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha2module.c:142-153"
    status := .proven
    prop := ``c_Modules_sha2module_c_newSHA384object_L142_spec
    thm := some ``c_Modules_sha2module_c_newSHA384object_L142_thm },
  { id := "c-wp-Modules-sha2module-c-newSHA512object-L156"
    pyFile := "Modules/sha2module.c"
    pyFns := ["newSHA512object"]
    statement := "newSHA512object satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha2module.c:156-167"
    status := .proven
    prop := ``c_Modules_sha2module_c_newSHA512object_L156_spec
    thm := some ``c_Modules_sha2module_c_newSHA512object_L156_thm },
  { id := "c-wp-Modules-sha2module-c-update-256-L202"
    pyFile := "Modules/sha2module.c"
    pyFns := ["update_256"]
    statement := "update_256 satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/sha2module.c:202-218"
    status := .proven
    prop := ``c_Modules_sha2module_c_update_256_L202_spec
    thm := some ``c_Modules_sha2module_c_update_256_L202_thm },
  { id := "c-wp-Modules-sha2module-c-update-512-L221"
    pyFile := "Modules/sha2module.c"
    pyFns := ["update_512"]
    statement := "update_512 satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/sha2module.c:221-237"
    status := .proven
    prop := ``c_Modules_sha2module_c_update_512_L221_spec
    thm := some ``c_Modules_sha2module_c_update_512_L221_thm },
  { id := "c-wp-Modules-sha2module-c-SHA256Type-copy-impl-L251"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA256Type_copy_impl"]
    statement := "SHA256Type_copy_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/sha2module.c:251-276"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA256Type_copy_impl_L251_spec
    thm := some ``c_Modules_sha2module_c_SHA256Type_copy_impl_L251_thm },
  { id := "c-wp-Modules-sha2module-c-SHA512Type-copy-impl-L287"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA512Type_copy_impl"]
    statement := "SHA512Type_copy_impl satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/sha2module.c:287-313"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA512Type_copy_impl_L287_spec
    thm := some ``c_Modules_sha2module_c_SHA512Type_copy_impl_L287_thm },
  { id := "c-wp-Modules-sha2module-c-SHA256Type-digest-impl-L322"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA256Type_digest_impl"]
    statement := "SHA256Type_digest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha2module.c:322-333"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA256Type_digest_impl_L322_spec
    thm := some ``c_Modules_sha2module_c_SHA256Type_digest_impl_L322_thm },
  { id := "c-wp-Modules-sha2module-c-SHA512Type-digest-impl-L342"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA512Type_digest_impl"]
    statement := "SHA512Type_digest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha2module.c:342-353"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA512Type_digest_impl_L342_spec
    thm := some ``c_Modules_sha2module_c_SHA512Type_digest_impl_L342_thm },
  { id := "c-wp-Modules-sha2module-c-SHA256Type-hexdigest-impl-L362"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA256Type_hexdigest_impl"]
    statement := "SHA256Type_hexdigest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha2module.c:362-371"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA256Type_hexdigest_impl_L362_spec
    thm := some ``c_Modules_sha2module_c_SHA256Type_hexdigest_impl_L362_thm },
  { id := "c-wp-Modules-sha2module-c-SHA512Type-hexdigest-impl-L380"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA512Type_hexdigest_impl"]
    statement := "SHA512Type_hexdigest_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/sha2module.c:380-389"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA512Type_hexdigest_impl_L380_spec
    thm := some ``c_Modules_sha2module_c_SHA512Type_hexdigest_impl_L380_thm },
  { id := "c-wp-Modules-sha2module-c-SHA256Type-update-impl-L401"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA256Type_update_impl"]
    statement := "SHA256Type_update_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/sha2module.c:401-412"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA256Type_update_impl_L401_spec
    thm := some ``c_Modules_sha2module_c_SHA256Type_update_impl_L401_thm },
  { id := "c-wp-Modules-sha2module-c-SHA512Type-update-impl-L424"
    pyFile := "Modules/sha2module.c"
    pyFns := ["SHA512Type_update_impl"]
    statement := "SHA512Type_update_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/sha2module.c:424-435"
    status := .proven
    prop := ``c_Modules_sha2module_c_SHA512Type_update_impl_L424_spec
    thm := some ``c_Modules_sha2module_c_SHA512Type_update_impl_L424_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-register-L917"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_register"]
    statement := "faulthandler_register satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/faulthandler.c:917-947"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_register_L917_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_register_L917_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-user-L957"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_user"]
    statement := "faulthandler_user satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/faulthandler.c:957-988"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_user_L957_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_user_L957_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-unregister-L1089"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_unregister"]
    statement := "faulthandler_unregister satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/faulthandler.c:1089-1102"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_unregister_L1089_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_unregister_L1089_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-fatal-error-c-thread-impl-L1224"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler__fatal_error_c_thread_impl"]
    statement := "faulthandler__fatal_error_c_thread_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/faulthandler.c:1224-1252"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler__fatal_error_c_thread_impl_L1224_thm },
  { id := "c-wp-Modules-sha2module-c-newSHA224object-L116"
    pyFile := "Modules/sha2module.c"
    pyFns := ["newSHA224object"]
    statement := "newSHA224object satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha2module.c:116-126"
    status := .proven
    prop := ``c_Modules_sha2module_c_newSHA224object_L116_spec
    thm := some ``c_Modules_sha2module_c_newSHA224object_L116_thm },
  { id := "c-wp-Modules-sha2module-c-newSHA256object-L129"
    pyFile := "Modules/sha2module.c"
    pyFns := ["newSHA256object"]
    statement := "newSHA256object satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/sha2module.c:129-139"
    status := .proven
    prop := ``c_Modules_sha2module_c_newSHA256object_L129_spec
    thm := some ``c_Modules_sha2module_c_newSHA256object_L129_thm }
]

end PyLean.CWP.CWave26g
