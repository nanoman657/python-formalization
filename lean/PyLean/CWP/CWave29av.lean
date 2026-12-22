import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29av

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/sysmodule.c:2368-2413` (`sys_activate_stack_trampoline_impl`). -/
def c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_fn : CFunc :=
  { name := "sys_activate_stack_trampoline_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2368
    lineEnd := 2413
    params := ["module", "backend"]
    body := (.seq (.ifElse (.binop .eq (.call "strcmp" [(.var "backend"), (.str "perf")]) (.int 0)) (.seq (.exprStmt (.call "_PyPerfTrampoline_GetCallbacks" [(.unop .addr (.var "cur_cb"))])) (.ifElse (.binop .ne (.field (.var "cur_cb") "write_state") (.field (.var "_Py_perfmap_callbacks") "write_state")) (.ifElse (.binop .lt (.call "_PyPerfTrampoline_SetCallbacks" [(.unop .addr (.var "_Py_perfmap_callbacks"))]) (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "can't activate perf trampoline")])) (.ret (.int 0))) .nop) .nop)) (.ifElse (.binop .eq (.call "strcmp" [(.var "backend"), (.str "perf_jit")]) (.int 0)) (.seq (.exprStmt (.call "_PyPerfTrampoline_GetCallbacks" [(.unop .addr (.var "cur_cb"))])) (.ifElse (.binop .ne (.field (.var "cur_cb") "write_state") (.field (.var "_Py_perfmap_jit_callbacks") "write_state")) (.ifElse (.binop .lt (.call "_PyPerfTrampoline_SetCallbacks" [(.unop .addr (.var "_Py_perfmap_jit_callbacks"))]) (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "can't activate perf jit trampoline")])) (.ret (.int 0))) .nop) .nop)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "invalid backend: %s"), (.var "backend")])) (.ret (.int 0))))) (.seq (.ifElse (.binop .lt (.call "_PyPerfTrampoline_Init" [(.int 1)]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_backend : CVal),
    (let s_1 := defaultCEnv "strcmp" [a_backend, (CVal.str "perf")] h; let s_2 := defaultCEnv "strcmp" [a_backend, (CVal.str "perf_jit")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_fn [a_module, a_backend] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_fn [a_module, a_backend] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strcmp" [a_backend, (CVal.str "perf")] h; let s_2 := defaultCEnv "_PyPerfTrampoline_GetCallbacks" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyPerfTrampoline_Init" [(CVal.int 1)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (fieldVal s_2.2 CVal.null "write_state") (fieldVal s_2.2 CVal.null "write_state"))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_fn [a_module, a_backend] h = (CVal.int 0))))

theorem c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_thm : c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_spec := by unfold c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_spec c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:2609-2629` (`sys__getframemodulename_impl`). -/
def c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_fn (fuel : Nat) : CFunc :=
  { name := "sys__getframemodulename_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2609
    lineEnd := 2629
    params := ["module", "depth"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "sys._getframemodulename"), (.str "i"), (.var "depth")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "f" (.field (.call "_PyThreadState_GET" []) "current_frame")) (.seq (.whileLoop fuel (.binop .and (.var "f") (.binop .or (.call "_PyFrame_IsIncomplete" [(.var "f")]) (.binop .gt (.binop .sub (.var "depth") (.int 1)) (.int 0)))) (.assignLocal "f" (.field (.var "f") "previous"))) (.seq (.ifElse (.binop .or (.binop .eq (.var "f") (.int 0)) (.binop .eq (.field (.field (.var "f") "f_funcobj") "bits") (.int 1))) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.seq (.callAssign "func" "PyStackRef_AsPyObjectBorrow" [(.field (.var "f") "f_funcobj")]) (.seq (.callAssign "r" "PyFunction_GetModule" [(.var "func")]) (.seq (.ifElse (.unop .not (.var "r")) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.assignLocal "r" (.unop .addr (.opaque "Py_None" [])))) .nop) (.ret (.call "_Py_NewRef" [(.var "r")]))))))))) }

def c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_depth : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "sys._getframemodulename"), (CVal.str "i"), a_depth] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_fn (fuel + 2)) [a_module, a_depth] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "sys._getframemodulename"), (CVal.str "i"), a_depth] h; let s_2 := defaultCEnv "_PyThreadState_GET" [] s_1.2; let s_3 := defaultCEnv "_PyFrame_IsIncomplete" [(fieldVal s_2.2 s_2.1 "current_frame")] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (fieldVal s_2.2 s_2.1 "current_frame") (evalBinOp .or s_3.1 (evalBinOp .gt (evalBinOp .sub a_depth (CVal.int 1)) (CVal.int 0))))).truthy = false → ((evalBinOp .or (evalBinOp .eq (fieldVal s_2.2 s_2.1 "current_frame") (CVal.int 0)) (evalBinOp .eq (fieldVal s_3.2 (fieldVal s_3.2 (fieldVal s_2.2 s_2.1 "current_frame") "f_funcobj") "bits") (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_fn (fuel + 2)) [a_module, a_depth] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_thm : c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_spec := by unfold c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_spec c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:2749-2793` (`PyUnstable_CopyPerfMapFile`). -/
def c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_fn (fuel : Nat) : CFunc :=
  { name := "PyUnstable_CopyPerfMapFile"
    pyFile := "Python/sysmodule.c"
    lineStart := 2749
    lineEnd := 2793
    params := ["parent_filename"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "perf_map_state") "perf_map") (.int 0)) (.seq (.callAssign "ret" "PyUnstable_PerfMapState_Init" []) (.ifElse (.binop .ne (.var "ret") (.int 0)) (.ret (.var "ret")) .nop)) .nop) (.seq (.callAssign "from" "fopen" [(.var "parent_filename"), (.str "r")]) (.seq (.ifElse (.unop .not (.var "from")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "perf_map_state") "map_lock"), (.int 1)])) (.seq (.assignLocal "result" (.int 0)) (.seq (.whileLoop fuel (.int 1) (.seq (.callAssign "bytes_read" "fread" [(.var "buf"), (.int 1), (.opaque "sizeof_" []), (.var "from")]) (.seq (.ifElse (.binop .eq (.var "bytes_read") (.int 0)) (.ifElse (.call "ferror" [(.var "from")]) (.assignLocal "result" (.unop .neg (.int 1))) .nop) .nop) (.seq (.callAssign "bytes_written" "fwrite" [(.var "buf"), (.int 1), (.var "bytes_read"), (.field (.var "perf_map_state") "perf_map")]) (.seq (.ifElse (.binop .lt (.var "bytes_written") (.var "bytes_read")) (.assignLocal "result" (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.call "fflush" [(.field (.var "perf_map_state") "perf_map")]) (.int 0)) (.assignLocal "result" (.unop .neg (.int 1))) .nop) (.ifElse (.binop .and (.binop .lt (.var "bytes_read") (.opaque "sizeof_" [])) (.call "feof" [(.var "from")])) .nop .nop))))))) (.seq (.exprStmt (.call "fclose" [(.var "from")])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "perf_map_state") "map_lock")])) (.seq (.ret (.var "result")) (.ret (.int 0))))))))))) }

def c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_parent_filename : CVal),
    (let s_1 := defaultCEnv "PyUnstable_PerfMapState_Init" [] h; (((evalBinOp .eq (fieldVal h CVal.null "perf_map") (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_fn (fuel + 2)) [a_parent_filename] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnstable_PerfMapState_Init" [] h; let s_2 := defaultCEnv "fopen" [a_parent_filename, (CVal.str "r")] s_1.2; (((evalBinOp .eq (fieldVal h CVal.null "perf_map") (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_fn (fuel + 2)) [a_parent_filename] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "fopen" [a_parent_filename, (CVal.str "r")] h; (((evalBinOp .eq (fieldVal h CVal.null "perf_map") (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_fn (fuel + 2)) [a_parent_filename] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_thm : c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_spec := by unfold c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_spec c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:2860-2885` (`sys_set_lazy_imports_impl`). -/
def c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_fn : CFunc :=
  { name := "sys_set_lazy_imports_impl"
    pyFile := "Python/sysmodule.c"
    lineStart := 2860
    lineEnd := 2885
    params := ["module", "mode"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "mode")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "mode must be a string: 'normal' or 'all'")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "mode"), (.str "normal")]) (.int 0)) (.assignLocal "lazy_mode" (.int 0)) (.ifElse (.binop .eq (.call "PyUnicode_CompareWithASCIIString" [(.var "mode"), (.str "all")]) (.int 0)) (.assignLocal "lazy_mode" (.int 1)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "mode must be 'normal' or 'all'")])) (.ret (.int 0))))) (.seq (.ifElse (.call "PyImport_SetLazyImportsMode" [(.var "lazy_mode")]) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_mode : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_mode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_fn [a_module, a_mode] h).exc.isSome = true ∧ callCFuncRet c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_fn [a_module, a_mode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_mode] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_CompareWithASCIIString" [a_mode, (CVal.str "normal")] s_2.2; let s_4 := defaultCEnv "PyImport_SetLazyImportsMode" [(CVal.int 0)] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (s_4.1).truthy = true → (callCFuncRet c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_fn [a_module, a_mode] h = (CVal.int 0))))

theorem c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_thm : c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_spec := by unfold c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_spec c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3304-3345` (`_PySys_AddXOptionWithError`). -/
def c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_fn : CFunc :=
  { name := "_PySys_AddXOptionWithError"
    pyFile := "Python/sysmodule.c"
    lineStart := 3304
    lineEnd := 3345
    params := ["s"]
    body := (.seq (.seq (.assignLocal "name" (.int 0)) (.assignLocal "value" (.int 0))) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "opts" "get_xoptions" [(.var "tstate")]) (.seq (.ifElse (.binop .eq (.var "opts") (.int 0)) .nop .nop) (.seq (.callAssign "name_end" "wcschr" [(.var "s"), (.int 61)]) (.seq (.ifElse (.unop .not (.var "name_end")) (.seq (.callAssign "name" "PyUnicode_FromWideChar" [(.var "s"), (.unop .neg (.int 1))]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) .nop .nop) (.callAssign "value" "_Py_NewRef" [(.unop .addr (.bool true))]))) (.seq (.callAssign "name" "PyUnicode_FromWideChar" [(.var "s"), (.binop .sub (.var "name_end") (.var "s"))]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) .nop .nop) (.seq (.callAssign "value" "PyUnicode_FromWideChar" [(.binop .add (.var "name_end") (.int 1)), (.unop .neg (.int 1))]) (.ifElse (.binop .eq (.var "value") (.int 0)) .nop .nop))))) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "opts"), (.var "name"), (.var "value")]) (.int 0)) .nop .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "name")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "opts")])) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "name")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "value")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "opts")])) (.ret (.unop .neg (.int 1))))))))))))))))) }

def c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_spec : Prop :=
  ∀ (h : CHeap) (a_s : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "get_xoptions" [s_1.1] s_1.2; let s_3 := defaultCEnv "wcschr" [a_s, (CVal.int 61)] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (CVal.int 1))] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.bool true))] s_4.2; let s_6 := defaultCEnv "PyDict_SetItem" [s_2.1, s_4.1, s_5.1] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_fn [a_s] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "get_xoptions" [s_1.1] s_1.2; let s_3 := defaultCEnv "wcschr" [a_s, (CVal.int 61)] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromWideChar" [a_s, (evalUnOp .neg (CVal.int 1))] s_3.2; let s_5 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.bool true))] s_4.2; let s_6 := defaultCEnv "PyDict_SetItem" [s_2.1, s_4.1, s_5.1] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_6.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_fn [a_s] h = (CVal.int 0))))

theorem c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_thm : c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_spec := by unfold c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_spec c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3532-3567` (`_PySys_SetFlagObj`). -/
def c_Python_sysmodule_c__PySys_SetFlagObj_L3532_fn (fuel : Nat) : CFunc :=
  { name := "_PySys_SetFlagObj"
    pyFile := "Python/sysmodule.c"
    lineStart := 3532
    lineEnd := 3567
    params := ["pos", "value"]
    body := (.seq (.assignLocal "new_flags" (.int 0)) (.seq (.assignLocal "flags_str" (.unop .addr (.opaque "_Py_ID:flags" []))) (.seq (.callAssign "old_flags" "PySys_GetAttr" [(.var "flags_str")]) (.seq (.ifElse (.binop .eq (.var "old_flags") (.int 0)) .nop .nop) (.seq (.callAssign "new_flags" "PyStructSequence_New" [(.unop .addr (.var "FlagsType"))]) (.seq (.ifElse (.binop .eq (.var "new_flags") (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.binop .sub (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)) (.int 1))) (.seq (.ifElse (.binop .ne (.var "i") (.var "pos")) (.seq (.callAssign "old_value" "PyStructSequence_GetItem" [(.var "old_flags"), (.var "i")]) (.exprStmt (.call "sys_set_flag" [(.var "new_flags"), (.var "i"), (.var "old_value")]))) (.exprStmt (.call "sys_set_flag" [(.var "new_flags"), (.var "pos"), (.var "value")]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "res" "_PySys_SetAttr" [(.var "flags_str"), (.var "new_flags")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "old_flags")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new_flags")])) (.seq (.ret (.var "res")) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "old_flags")])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "new_flags")])) (.ret (.unop .neg (.int 1)))))))))))))))) }

def c_Python_sysmodule_c__PySys_SetFlagObj_L3532_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_pos : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "PySys_GetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:flags" []))] h; let s_2 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PySys_SetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:flags" [])), s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_sysmodule_c__PySys_SetFlagObj_L3532_fn (fuel + 2)) [a_pos, a_value] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PySys_GetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:flags" []))] h; let s_2 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PySys_SetAttr" [(evalUnOp .addr (CVal.opaque "_Py_ID:flags" [])), s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (evalBinOp .sub (evalBinOp .add (evalBinOp .div (CVal.opaque "sizeof_" []) (CVal.opaque "sizeof_" [])) (CVal.int 0)) (CVal.int 1)))).truthy = false → (callCFuncRet (c_Python_sysmodule_c__PySys_SetFlagObj_L3532_fn (fuel + 2)) [a_pos, a_value] h = s_3.1)))

theorem c_Python_sysmodule_c__PySys_SetFlagObj_L3532_thm : c_Python_sysmodule_c__PySys_SetFlagObj_L3532_spec := by unfold c_Python_sysmodule_c__PySys_SetFlagObj_L3532_spec c_Python_sysmodule_c__PySys_SetFlagObj_L3532_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3585-3637` (`set_flags_from_config`). -/
def c_Python_sysmodule_c_set_flags_from_config_L3585_fn : CFunc :=
  { name := "set_flags_from_config"
    pyFile := "Python/sysmodule.c"
    lineStart := 3585
    lineEnd := 3637
    params := ["interp", "flags"]
    body := (.seq (.assignLocal "preconfig" (.unop .addr (.field (.field (.var "interp") "runtime") "preconfig"))) (.seq (.callAssign "config" "_PyInterpreterState_GetConfig" [(.var "interp")]) (.seq (.assignLocal "pos" (.int 0)) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "parser_debug")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "inspect")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "interactive")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "optimization_level")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.unop .not (.field (.var "config") "write_bytecode"))]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.unop .not (.field (.var "config") "user_site_directory"))]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.unop .not (.field (.var "config") "site_import"))]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.unop .not (.field (.var "config") "use_environment"))]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "verbose")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "bytes_warning")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "quiet")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.binop .or (.binop .eq (.field (.var "config") "use_hash_seed") (.int 0)) (.binop .ne (.field (.var "config") "hash_seed") (.int 0)))]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "isolated")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyBool_FromLong" [(.field (.var "config") "dev_mode")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "preconfig") "utf8_mode")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "warn_default_encoding")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyBool_FromLong" [(.field (.var "config") "safe_path")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "int_max_str_digits")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.int 1)]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "thread_inherit_context")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "context_aware_warnings")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.seq (.seq (.callAssign "value" "PyLong_FromLong" [(.field (.var "config") "lazy_imports")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "sys_set_flag" [(.var "flags"), (.var "pos"), (.var "value")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.assignLocal "pos" (.binop .add (.var "pos") (.int 1))))))) (.ret (.int 0))))))))))))))))))))))))))) }

def c_Python_sysmodule_c_set_flags_from_config_L3585_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (a_flags : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(CVal.ptr o_interp)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(fieldVal s_1.2 s_1.1 "parser_debug")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_set_flags_from_config_L3585_fn [(CVal.ptr o_interp), a_flags] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GetConfig" [(CVal.ptr o_interp)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(fieldVal s_1.2 s_1.1 "parser_debug")] s_1.2; let s_3 := defaultCEnv "sys_set_flag" [a_flags, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyLong_FromLong" [(fieldVal s_4.2 s_1.1 "inspect")] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_set_flags_from_config_L3585_fn [(CVal.ptr o_interp), a_flags] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_sysmodule_c_set_flags_from_config_L3585_thm : c_Python_sysmodule_c_set_flags_from_config_L3585_spec := by unfold c_Python_sysmodule_c_set_flags_from_config_L3585_spec c_Python_sysmodule_c_set_flags_from_config_L3585_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:3744-3817` (`make_impl_info`). -/
def c_Python_sysmodule_c_make_impl_info_L3744_fn : CFunc :=
  { name := "make_impl_info"
    pyFile := "Python/sysmodule.c"
    lineStart := 3744
    lineEnd := 3817
    params := ["version_info"]
    body := (.seq (.callAssign "impl_info" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "impl_info") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "value" "PyUnicode_FromString" [(.var "_PySys_ImplName")]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "impl_info"), (.str "name"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.assignLocal "value" (.ite (.var "_PySys_ImplCacheTag") (.call "PyUnicode_FromString" [(.var "_PySys_ImplCacheTag")]) (.call "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]))) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "impl_info"), (.str "cache_tag"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "impl_info"), (.str "version"), (.var "version_info")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.callAssign "value" "PyLong_FromLong" [(.binop .bor (.binop .bor (.binop .bor (.binop .bor (.binop .shl (.binop .band (.int 3) (.int 255)) (.int 24)) (.binop .shl (.binop .band (.int 15) (.int 255)) (.int 16))) (.binop .shl (.binop .band (.int 2) (.int 255)) (.int 8))) (.binop .shl (.binop .band (.int 15) (.int 15)) (.int 4))) (.binop .shl (.binop .band (.int 0) (.int 15)) (.int 0)))]) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) .nop .nop) (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "impl_info"), (.str "hexversion"), (.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.assignLocal "value" (.unop .addr (.bool true))) (.seq (.callAssign "res" "PyDict_SetItemString" [(.var "impl_info"), (.str "supports_isolated_interpreters"), (.var "value")]) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop) (.seq (.callAssign "ns" "_PyNamespace_New" [(.var "impl_info")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "impl_info")])) (.seq (.ret (.var "ns")) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "impl_info"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 0)))))))))))))))))))))))))))) }

def c_Python_sysmodule_c_make_impl_info_L3744_spec : Prop :=
  ∀ (h : CHeap) (a_version_info : CVal),
    (let s_1 := defaultCEnv "PyDict_New" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c_make_impl_info_L3744_fn [a_version_info] h = (CVal.int 0))))

theorem c_Python_sysmodule_c_make_impl_info_L3744_thm : c_Python_sysmodule_c_make_impl_info_L3744_spec := by unfold c_Python_sysmodule_c_make_impl_info_L3744_spec c_Python_sysmodule_c_make_impl_info_L3744_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:4259-4277` (`_PySys_SetPreliminaryStderr`). -/
def c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_fn : CFunc :=
  { name := "_PySys_SetPreliminaryStderr"
    pyFile := "Python/sysmodule.c"
    lineStart := 4259
    lineEnd := 4277
    params := ["sysdict"]
    body := (.seq (.callAssign "pstderr" "PyFile_NewStdPrinter" [(.call "fileno" [(.var "stderr")])]) (.seq (.ifElse (.binop .eq (.var "pstderr") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "sysdict"), (.unop .addr (.opaque "_Py_ID:stderr" [])), (.var "pstderr")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "sysdict"), (.str "__stderr__"), (.var "pstderr")]) (.int 0)) .nop .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "pstderr")])) (.seq (.ret (.opaque "compound_lit" [])) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "pstderr")])) (.ret (.opaque "compound_lit" []))))))))) }

def c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_spec : Prop :=
  ∀ (h : CHeap) (a_sysdict : CVal),
    (let s_1 := defaultCEnv "fileno" [CVal.null] h; let s_2 := defaultCEnv "PyFile_NewStdPrinter" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_sysdict, (evalUnOp .addr (CVal.opaque "_Py_ID:stderr" [])), s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItemString" [a_sysdict, (CVal.str "__stderr__"), s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_fn [a_sysdict] h = (CVal.opaque "compound_lit" [])))) ∧
    (let s_1 := defaultCEnv "fileno" [CVal.null] h; let s_2 := defaultCEnv "PyFile_NewStdPrinter" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_sysdict, (evalUnOp .addr (CVal.opaque "_Py_ID:stderr" [])), s_2.1] s_2.2; let s_4 := defaultCEnv "PyDict_SetItemString" [a_sysdict, (CVal.str "__stderr__"), s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_fn [a_sysdict] h = (CVal.opaque "compound_lit" []))))

theorem c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_thm : c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_spec := by unfold c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_spec c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:4352-4436` (`_PySys_Create`). -/
def c_Python_sysmodule_c__PySys_Create_L4352_fn : CFunc :=
  { name := "_PySys_Create"
    pyFile := "Python/sysmodule.c"
    lineStart := 4352
    lineEnd := 4436
    params := ["tstate", "sysmod_p"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.callAssign "modules" "_PyImport_InitModules" [(.var "interp")]) (.seq (.ifElse (.binop .eq (.var "modules") (.int 0)) .nop .nop) (.seq (.callAssign "sysmod" "_PyModule_CreateInitialized" [(.unop .addr (.var "sysmodule")), (.int 1013)]) (.seq (.ifElse (.binop .eq (.var "sysmod") (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) (.seq (.callAssign "sysdict" "PyModule_GetDict" [(.var "sysmod")]) (.seq (.ifElse (.binop .eq (.var "sysdict") (.int 0)) .nop .nop) (.seq (.assignField (.var "interp") "sysdict" (.call "_Py_NewRef" [(.var "sysdict")])) (.seq (.assignField (.var "interp") "sysdict_copy" (.call "PyDict_Copy" [(.var "sysdict")])) (.seq (.ifElse (.binop .eq (.field (.var "interp") "sysdict_copy") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "sysdict"), (.str "modules"), (.var "modules")]) (.int 0)) .nop .nop) (.seq (.callAssign "lazy_modules" "_PyImport_InitLazyModules" [(.var "interp")]) (.seq (.ifElse (.binop .eq (.var "lazy_modules") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "sysdict"), (.str "lazy_modules"), (.var "lazy_modules")]) (.int 0)) .nop .nop) (.seq (.callAssign "status" "_PySys_SetPreliminaryStderr" [(.var "sysdict")]) (.seq (.ifElse (.binop .ne (.field (.var "status") "_type") (.int 0)) (.ret (.var "status")) .nop) (.seq (.callAssign "status" "_PySys_InitCore" [(.var "tstate"), (.var "sysdict")]) (.seq (.ifElse (.binop .ne (.field (.var "status") "_type") (.int 0)) (.ret (.var "status")) .nop) (.seq (.ifElse (.binop .lt (.call "_PyImport_FixupBuiltin" [(.var "tstate"), (.var "sysmod"), (.str "sys"), (.var "modules")]) (.int 0)) .nop .nop) (.seq (.callAssign "monitoring" "_Py_CreateMonitoringObject" []) (.seq (.ifElse (.binop .eq (.var "monitoring") (.int 0)) .nop .nop) (.seq (.callAssign "err" "PyDict_SetItemString" [(.var "sysdict"), (.str "monitoring"), (.var "monitoring")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "monitoring")])) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) .nop .nop) (.seq (.callAssign "_jit" "_PyModule_CreateInitialized" [(.unop .addr (.var "_jit_module")), (.int 1013)]) (.seq (.ifElse (.binop .eq (.var "_jit") (.int 0)) .nop .nop) (.seq (.callAssign "err" "PyDict_SetItemString" [(.var "sysdict"), (.str "_jit"), (.var "_jit")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "_jit")])) (.seq (.ifElse (.var "err") .nop .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.var "sysmod")) (.seq (.ret (.opaque "compound_lit" [])) (.ret (.opaque "compound_lit" []))))))))))))))))))))))))))))))))))) }

def c_Python_sysmodule_c__PySys_Create_L4352_spec : Prop :=
  ∀ (h : CHeap) (o_tstate : Nat) (a_sysmod_p : CVal),
    (let s_1 := defaultCEnv "_PyImport_InitModules" [(h.fields o_tstate "interp")] h; let s_2 := defaultCEnv "_PyModule_CreateInitialized" [(evalUnOp .addr CVal.null), (CVal.int 1013)] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_sysmodule_c__PySys_Create_L4352_fn [(CVal.ptr o_tstate), a_sysmod_p] h = (CVal.opaque "compound_lit" []))))

theorem c_Python_sysmodule_c__PySys_Create_L4352_thm : c_Python_sysmodule_c__PySys_Create_L4352_spec := by unfold c_Python_sysmodule_c__PySys_Create_L4352_spec c_Python_sysmodule_c__PySys_Create_L4352_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:4524-4568` (`PySys_SetArgvEx`). -/
def c_Python_sysmodule_c_PySys_SetArgvEx_L4524_fn : CFunc :=
  { name := "PySys_SetArgvEx"
    pyFile := "Python/sysmodule.c"
    lineStart := 4524
    lineEnd := 4568
    params := ["argc", "argv", "updatepath"]
    body := (.seq (.assignLocal "empty_argv" (.opaque "init_list" [(.str "L\"\"")])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .or (.binop .lt (.var "argc") (.int 1)) (.binop .eq (.var "argv") (.int 0))) (.seq (.assignLocal "argv" (.var "empty_argv")) (.assignLocal "argc" (.int 1))) .nop) (.seq (.callAssign "av" "make_sys_argv" [(.var "argc"), (.var "argv")]) (.seq (.ifElse (.binop .eq (.var "av") (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "no mem for sys.argv")])) .nop) (.seq (.ifElse (.binop .ne (.call "sys_set_object_str" [(.field (.var "tstate") "interp"), (.str "argv"), (.var "av")]) (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "av")])) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "can't assign sys.argv")]))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "av")])) (.ifElse (.var "updatepath") (.seq (.assignLocal "argv_list" (.opaque "init_list" [(.var "argc"), (.var "argv")])) (.seq (.assignLocal "path0" (.int 0)) (.ifElse (.call "_PyPathConfig_ComputeSysPath0" [(.unop .addr (.var "argv_list")), (.unop .addr (.var "path0"))]) (.seq (.ifElse (.binop .eq (.var "path0") (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "can't compute path0 from argv")])) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:path" [])), (.unop .addr (.var "sys_path"))]) (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "can't get sys.path")])) (.ifElse (.binop .ne (.var "sys_path") (.int 0)) (.seq (.ifElse (.binop .lt (.call "PyList_Insert" [(.var "sys_path"), (.int 0), (.var "path0")]) (.int 0)) (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "can't prepend path0 to sys.path")])) .nop) (.exprStmt (.call "Py_DECREF" [(.var "sys_path")]))) .nop)) (.exprStmt (.call "Py_DECREF" [(.var "path0")])))) .nop))) .nop)))))))) }

def c_Python_sysmodule_c_PySys_SetArgvEx_L4524_spec : Prop :=
  ∀ (h : CHeap) (a_argc : CVal) (a_argv : CVal) (a_updatepath : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "make_sys_argv" [(CVal.int 1), (CVal.opaque "init_list" [(CVal.str "L\"\"")])] s_1.2; let s_3 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "no mem for sys.argv")] s_2.2; let s_4 := defaultCEnv "sys_set_object_str" [(fieldVal s_3.2 s_1.1 "interp"), (CVal.str "argv"), s_2.1] s_3.2; let s_5 := defaultCEnv "Py_DECREF" [s_2.1] s_4.2; let s_6 := defaultCEnv "_Py_FatalErrorFunc" [(CVal.str "__func__"), (CVal.str "can't assign sys.argv")] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_2.1] s_6.2; (((evalBinOp .or (evalBinOp .lt a_argc (CVal.int 1)) (evalBinOp .eq a_argv (CVal.int 0)))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (a_updatepath).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_PySys_SetArgvEx_L4524_fn [a_argc, a_argv, a_updatepath] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_PySys_SetArgvEx_L4524_fn [a_argc, a_argv, a_updatepath] h).exc = (s_7.2).exc)))

theorem c_Python_sysmodule_c_PySys_SetArgvEx_L4524_thm : c_Python_sysmodule_c_PySys_SetArgvEx_L4524_spec := by unfold c_Python_sysmodule_c_PySys_SetArgvEx_L4524_spec c_Python_sysmodule_c_PySys_SetArgvEx_L4524_fn; c_wp_loop

/-- Mirror of `Python/sysmodule.c:4643-4664` (`sys_write`). -/
def c_Python_sysmodule_c_sys_write_L4643_fn : CFunc :=
  { name := "sys_write"
    pyFile := "Python/sysmodule.c"
    lineStart := 4643
    lineEnd := 4664
    params := ["key", "fp", "format", "va"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.callAssign "written" "PyOS_vsnprintf" [(.var "buffer"), (.opaque "sizeof_" []), (.var "format"), (.var "va")]) (.seq (.callAssign "file" "PySys_GetAttr" [(.var "key")]) (.seq (.ifElse (.binop .ne (.call "sys_pyfile_write" [(.var "buffer"), (.var "file")]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_Clear" [(.var "tstate")])) (.exprStmt (.call "fputs" [(.var "buffer"), (.var "fp")]))) .nop) (.seq (.ifElse (.binop .or (.binop .lt (.var "written") (.int 0)) (.binop .ge (.var "written") (.opaque "sizeof_" []))) (.seq (.assignLocal "truncated" (.str "... truncated")) (.ifElse (.binop .ne (.call "sys_pyfile_write" [(.var "truncated"), (.var "file")]) (.int 0)) (.exprStmt (.call "fputs" [(.var "truncated"), (.var "fp")])) .nop)) .nop) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "file")])) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")]))))))))) }

def c_Python_sysmodule_c_sys_write_L4643_spec : Prop :=
  ∀ (h : CHeap) (a_key : CVal) (a_fp : CVal) (a_format : CVal) (a_va : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyOS_vsnprintf" [CVal.null, (CVal.opaque "sizeof_" []), a_format, a_va] s_2.2; let s_4 := defaultCEnv "PySys_GetAttr" [a_key] s_3.2; let s_5 := defaultCEnv "sys_pyfile_write" [CVal.null, s_4.1] s_4.2; let s_6 := defaultCEnv "Py_XDECREF" [s_4.1] s_5.2; let s_7 := defaultCEnv "_PyErr_SetRaisedException" [s_1.1, s_2.1] s_6.2; (((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .lt s_3.1 (CVal.int 0)) (evalBinOp .ge s_3.1 (CVal.opaque "sizeof_" [])))).truthy = false → ((callCFuncHeap c_Python_sysmodule_c_sys_write_L4643_fn [a_key, a_fp, a_format, a_va] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_sysmodule_c_sys_write_L4643_fn [a_key, a_fp, a_format, a_va] h).exc = (s_7.2).exc)))

theorem c_Python_sysmodule_c_sys_write_L4643_thm : c_Python_sysmodule_c_sys_write_L4643_spec := by unfold c_Python_sysmodule_c_sys_write_L4643_spec c_Python_sysmodule_c_sys_write_L4643_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:340-374` (`_PyTraceback_Add`). -/
def c_Python_traceback_c__PyTraceback_Add_L340_fn : CFunc :=
  { name := "_PyTraceback_Add"
    pyFile := "Python/traceback.c"
    lineStart := 340
    lineEnd := 374
    params := ["funcname", "filename", "lineno"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.callAssign "globals" "PyDict_New" []) (.seq (.ifElse (.unop .not (.var "globals")) .nop .nop) (.seq (.callAssign "code" "PyCode_NewEmpty" [(.var "filename"), (.var "funcname"), (.var "lineno")]) (.seq (.ifElse (.unop .not (.var "code")) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "globals")])) .nop) (.seq (.callAssign "frame" "PyFrame_New" [(.var "tstate"), (.var "code"), (.var "globals"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "globals")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "code")])) (.seq (.ifElse (.unop .not (.var "frame")) .nop .nop) (.seq (.assignField (.var "frame") "f_lineno" (.var "lineno")) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])) (.seq (.exprStmt (.call "PyTraceBack_Here" [(.var "frame")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "frame")])) (.seq (.ret .void) (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")]))))))))))))))))) }

def c_Python_traceback_c__PyTraceback_Add_L340_spec : Prop :=
  ∀ (h : CHeap) (a_funcname : CVal) (a_filename : CVal) (a_lineno : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_New" [] s_2.2; let s_4 := defaultCEnv "PyCode_NewEmpty" [a_filename, a_funcname, a_lineno] s_3.2; let s_5 := defaultCEnv "PyFrame_New" [s_1.1, s_4.1, s_3.1, (CVal.int 0)] s_4.2; (((evalUnOp .not s_3.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((evalUnOp .not s_5.1)).truthy = true → (callCFuncRet c_Python_traceback_c__PyTraceback_Add_L340_fn [a_funcname, a_filename, a_lineno] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyDict_New" [] s_2.2; let s_4 := defaultCEnv "PyCode_NewEmpty" [a_filename, a_funcname, a_lineno] s_3.2; let s_5 := defaultCEnv "PyFrame_New" [s_1.1, s_4.1, s_3.1, (CVal.int 0)] s_4.2; (((evalUnOp .not s_3.1)).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → ((evalUnOp .not s_5.1)).truthy = false → (callCFuncRet c_Python_traceback_c__PyTraceback_Add_L340_fn [a_funcname, a_filename, a_lineno] h = CVal.void)))

theorem c_Python_traceback_c__PyTraceback_Add_L340_thm : c_Python_traceback_c__PyTraceback_Add_L340_spec := by unfold c_Python_traceback_c__PyTraceback_Add_L340_spec c_Python_traceback_c__PyTraceback_Add_L340_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:377-464` (`_Py_FindSourceFile`). -/
def c_Python_traceback_c__Py_FindSourceFile_L377_fn (fuel : Nat) : CFunc :=
  { name := "_Py_FindSourceFile"
    pyFile := "Python/traceback.c"
    lineStart := 377
    lineEnd := 464
    params := ["filename", "namebuf", "namelen", "io"]
    body := (.seq (.assignLocal "open" (.int 0)) (.seq (.callAssign "filebytes" "PyUnicode_EncodeFSDefault" [(.var "filename")]) (.seq (.ifElse (.binop .eq (.var "filebytes") (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "filepath" "__cwp_PyBytes_AS_STRING" [(.var "filebytes")]) (.seq (.callAssign "tail" "strrchr" [(.var "filepath"), (.int 47)]) (.seq (.ifElse (.binop .eq (.var "tail") (.int 0)) (.assignLocal "tail" (.var "filepath")) (.assignLocal "tail" (.binop .add (.var "tail") (.int 1)))) (.seq (.callAssign "taillen" "strlen" [(.var "tail")]) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttr" [(.unop .addr (.opaque "_Py_ID:path" [])), (.unop .addr (.var "syspath"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.ifElse (.binop .or (.binop .eq (.var "syspath") (.int 0)) (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "syspath")]), (.binop .shl (.int 1) (.int 25))]))) .nop .nop) (.seq (.callAssign "npath" "PyList_Size" [(.var "syspath")]) (.seq (.callAssign "open" "PyObject_GetAttr" [(.var "io"), (.unop .addr (.opaque "_Py_ID:open" []))]) (.seq (.ifElse (.binop .eq (.var "open") (.int 0)) .nop .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "npath")) (.seq (.seq (.callAssign "v" "PyList_GetItem" [(.var "syspath"), (.var "i")]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 28))])) .nop .nop) (.seq (.callAssign "path" "PyUnicode_EncodeFSDefault" [(.var "v")]) (.seq (.ifElse (.binop .eq (.var "path") (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.callAssign "len" "__cwp_PyBytes_GET_SIZE" [(.var "path")]) (.seq (.ifElse (.binop .ge (.binop .add (.binop .add (.var "len") (.int 1)) (.var "taillen")) (.binop .sub (.var "namelen") (.int 1))) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "path")])) .nop) (.seq (.exprStmt (.call "strcpy" [(.var "namebuf"), (.call "__cwp_PyBytes_AS_STRING" [(.var "path")])])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "path")])) (.seq (.ifElse (.binop .ne (.call "strlen" [(.var "namebuf")]) (.var "len")) .nop .nop) (.seq (.ifElse (.binop .and (.binop .gt (.var "len") (.int 0)) (.binop .ne (.index (.var "namebuf") (.binop .sub (.var "len") (.int 1))) (.int 47))) (.assignIndex (.var "namebuf") (.binop .add (.var "len") (.int 1)) (.int 47)) .nop) (.seq (.exprStmt (.call "strcpy" [(.binop .add (.var "namebuf") (.var "len")), (.var "tail")])) (.seq (.callAssign "binary" "_PyObject_CallMethodFormat" [(.var "tstate"), (.var "open"), (.str "ss"), (.var "namebuf"), (.str "rb")]) (.seq (.ifElse (.binop .ne (.var "binary") (.int 0)) (.assignLocal "result" (.var "binary")) .nop) (.exprStmt (.call "PyErr_Clear" [])))))))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignLocal "result" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "open")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "syspath")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "filebytes")])) (.ret (.var "result")))))))))))))))))))) }

def c_Python_traceback_c__Py_FindSourceFile_L377_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_filename : CVal) (o_namebuf : Nat) (a_namelen : CVal) (a_io : CVal),
    (let s_1 := defaultCEnv "PyUnicode_EncodeFSDefault" [a_filename] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Python_traceback_c__Py_FindSourceFile_L377_fn (fuel + 2)) [a_filename, (CVal.ptr o_namebuf), a_namelen, a_io] h).exc = none ∧ callCFuncRet (c_Python_traceback_c__Py_FindSourceFile_L377_fn (fuel + 2)) [a_filename, (CVal.ptr o_namebuf), a_namelen, a_io] h = (CVal.int 0))))

theorem c_Python_traceback_c__Py_FindSourceFile_L377_thm : c_Python_traceback_c__Py_FindSourceFile_L377_spec := by unfold c_Python_traceback_c__Py_FindSourceFile_L377_spec c_Python_traceback_c__Py_FindSourceFile_L377_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:778-815` (`_PyTraceBack_Print`). -/
def c_Python_traceback_c__PyTraceBack_Print_L778_fn : CFunc :=
  { name := "_PyTraceBack_Print"
    pyFile := "Python/traceback.c"
    lineStart := 778
    lineEnd := 815
    params := ["v", "header", "f"]
    body := (.seq (.assignLocal "limit" (.int 1000)) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "__cwp_Py_IS_TYPE" [(.var "v"), (.unop .addr (.var "PyTraceBack_Type"))])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/traceback.c"), (.int 787)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "PySys_GetOptionalAttrString" [(.str "tracebacklimit"), (.unop .addr (.var "limitv"))]) (.int 0)) (.ret (.unop .neg (.int 1))) (.ifElse (.binop .and (.binop .ne (.var "limitv") (.int 0)) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "limitv")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.callAssign "limit" "PyLong_AsLongAndOverflow" [(.var "limitv"), (.unop .addr (.var "overflow"))]) (.ifElse (.binop .gt (.var "overflow") (.int 0)) (.assignLocal "limit" (.int 9223372036854775807)) (.ifElse (.binop .le (.var "limit") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "limitv")])) (.ret (.int 0))) .nop))) .nop)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "limitv")])) (.seq (.ifElse (.binop .lt (.call "PyFile_WriteString" [(.var "header"), (.var "f")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "tb_printinternal" [(.var "v"), (.var "f"), (.var "limit")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))) }

def c_Python_traceback_c__PyTraceBack_Print_L778_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat) (a_header : CVal) (a_f : CVal),
    (((evalBinOp .eq (CVal.ptr o_v) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_traceback_c__PyTraceBack_Print_L778_fn [(CVal.ptr o_v), a_header, a_f] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; (((evalBinOp .eq (CVal.ptr o_v) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_traceback_c__PyTraceBack_Print_L778_fn [(CVal.ptr o_v), a_header, a_f] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_v), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PySys_GetOptionalAttrString" [(CVal.str "tracebacklimit"), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq (CVal.ptr o_v) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_traceback_c__PyTraceBack_Print_L778_fn [(CVal.ptr o_v), a_header, a_f] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_traceback_c__PyTraceBack_Print_L778_thm : c_Python_traceback_c__PyTraceBack_Print_L778_spec := by unfold c_Python_traceback_c__PyTraceBack_Print_L778_spec c_Python_traceback_c__PyTraceBack_Print_L778_fn; c_wp_loop

/-- Mirror of `Python/traceback.c:1269-1348` (`PyUnstable_DumpTracebackThreads`). -/
def c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_fn (fuel : Nat) : CFunc :=
  { name := "PyUnstable_DumpTracebackThreads"
    pyFile := "Python/traceback.c"
    lineStart := 1269
    lineEnd := 1348
    params := ["fd", "interp", "current_tstate", "max_threads"]
    body := (.seq (.ifElse (.binop .eq (.var "max_threads") (.int 0)) (.assignLocal "max_threads" (.int 100)) .nop) (.seq (.ifElse (.binop .eq (.var "current_tstate") (.int 0)) (.callAssign "current_tstate" "PyGILState_GetThisThreadState" []) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "current_tstate") (.int 0)) (.call "tstate_is_freed" [(.var "current_tstate")])) (.ret (.str "tstate is freed")) .nop) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ifElse (.binop .eq (.var "current_tstate") (.int 0)) (.seq (.callAssign "interp" "_PyGILState_GetInterpreterStateUnsafe" []) (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.str "unable to get the interpreter state")) .nop)) (.assignLocal "interp" (.field (.var "current_tstate") "interp"))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interp") (.int 0))])) (.seq (.ifElse (.call "interp_is_freed" [(.var "interp")]) (.ret (.str "interp is freed")) .nop) (.seq (.callAssign "tstate" "PyInterpreterState_ThreadHead" [(.var "interp")]) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.ret (.str "unable to get the thread head state")) .nop) (.seq (.assignLocal "nthreads" (.int 0)) (.seq (.seq (.seq (.ifElse (.binop .ne (.var "nthreads") (.int 0)) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "\\n"), (.call "strlen" [(.str "\\n")])])) .nop) (.seq (.ifElse (.binop .ge (.var "nthreads") (.var "max_threads")) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "...\\n"), (.call "strlen" [(.str "...\\n")])])) .nop) (.seq (.ifElse (.call "tstate_is_freed" [(.var "tstate")]) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "<freed thread state>\\n"), (.call "strlen" [(.str "<freed thread state>\\n")])])) .nop) (.seq (.exprStmt (.call "write_thread_id" [(.var "fd"), (.var "tstate"), (.binop .eq (.var "tstate") (.var "current_tstate"))])) (.seq (.ifElse (.binop .and (.binop .eq (.var "tstate") (.var "current_tstate")) (.field (.field (.field (.var "tstate") "interp") "gc") "collecting")) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "  Garbage-collecting\\n"), (.call "strlen" [(.str "  Garbage-collecting\\n")])])) .nop) (.seq (.exprStmt (.call "dump_traceback" [(.var "fd"), (.var "tstate"), (.int 0)])) (.seq (.assignLocal "tstate" (.field (.var "tstate") "next")) (.assignLocal "nthreads" (.binop .add (.var "nthreads") (.int 1)))))))))) (.whileLoop fuel (.binop .ne (.var "tstate") (.int 0)) (.seq (.ifElse (.binop .ne (.var "nthreads") (.int 0)) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "\\n"), (.call "strlen" [(.str "\\n")])])) .nop) (.seq (.ifElse (.binop .ge (.var "nthreads") (.var "max_threads")) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "...\\n"), (.call "strlen" [(.str "...\\n")])])) .nop) (.seq (.ifElse (.call "tstate_is_freed" [(.var "tstate")]) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "<freed thread state>\\n"), (.call "strlen" [(.str "<freed thread state>\\n")])])) .nop) (.seq (.exprStmt (.call "write_thread_id" [(.var "fd"), (.var "tstate"), (.binop .eq (.var "tstate") (.var "current_tstate"))])) (.seq (.ifElse (.binop .and (.binop .eq (.var "tstate") (.var "current_tstate")) (.field (.field (.field (.var "tstate") "interp") "gc") "collecting")) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "  Garbage-collecting\\n"), (.call "strlen" [(.str "  Garbage-collecting\\n")])])) .nop) (.seq (.exprStmt (.call "dump_traceback" [(.var "fd"), (.var "tstate"), (.int 0)])) (.seq (.assignLocal "tstate" (.field (.var "tstate") "next")) (.assignLocal "nthreads" (.binop .add (.var "nthreads") (.int 1)))))))))))) (.ret (.int 0)))))))))))) }

def c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_fd : CVal) (a_interp : CVal) (o_current_tstate : Nat) (a_max_threads : CVal),
    (let s_1 := defaultCEnv "PyGILState_GetThisThreadState" [] h; let s_2 := defaultCEnv "tstate_is_freed" [s_1.1] s_1.2; (((evalBinOp .eq a_max_threads (CVal.int 0))).truthy = true → ((evalBinOp .eq (CVal.ptr o_current_tstate) (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) s_2.1)).truthy = true → (callCFuncRet (c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_fn (fuel + 2)) [a_fd, a_interp, (CVal.ptr o_current_tstate), a_max_threads] h = (CVal.str "tstate is freed")))) ∧
    (let s_1 := defaultCEnv "PyGILState_GetThisThreadState" [] h; let s_2 := defaultCEnv "tstate_is_freed" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyGILState_GetInterpreterStateUnsafe" [] s_2.2; (((evalBinOp .eq a_max_threads (CVal.int 0))).truthy = true → ((evalBinOp .eq (CVal.ptr o_current_tstate) (CVal.int 0))).truthy = true → ((evalBinOp .and (evalBinOp .ne s_1.1 (CVal.int 0)) s_2.1)).truthy = false → ((evalBinOp .eq a_interp (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_fn (fuel + 2)) [a_fd, a_interp, (CVal.ptr o_current_tstate), a_max_threads] h = (CVal.str "unable to get the interpreter state"))))

theorem c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_thm : c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_spec := by unfold c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_spec c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:188-227` (`tracemalloc_encode_filename`). -/
def c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_fn (fuel : Nat) : CFunc :=
  { name := "tracemalloc_encode_filename"
    pyFile := "Python/tracemalloc.c"
    lineStart := 188
    lineEnd := 227
    params := ["obj"]
    body := (.seq (.assignLocal "kind" (.field (.field (.var "obj") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "obj")]) (.seq (.callAssign "length" "__cwp_PyUnicode_GET_LENGTH" [(.var "obj")]) (.seq (.ifElse (.binop .gt (.var "length") (.binop .div (.binop .sub (.int 18446744073709551615) (.int 1)) (.int 4))) (.ret (.int 0)) .nop) (.seq (.callAssign "buffer" "raw_malloc" [(.binop .add (.binop .mul (.var "length") (.int 4)) (.int 1))]) (.seq (.ifElse (.binop .eq (.var "buffer") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "p" (.var "buffer")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.ifElse (.binop .lt (.var "ch") (.int 128)) (.exprStmt (.var "ch")) (.ifElse (.binop .lt (.var "ch") (.int 2048)) (.seq (.exprStmt (.binop .bor (.int 192) (.binop .shr (.var "ch") (.int 6)))) (.exprStmt (.binop .bor (.int 128) (.binop .band (.var "ch") (.int 63))))) (.ifElse (.binop .lt (.var "ch") (.int 65536)) (.seq (.exprStmt (.binop .bor (.int 224) (.binop .shr (.var "ch") (.int 12)))) (.seq (.exprStmt (.binop .bor (.int 128) (.binop .band (.binop .shr (.var "ch") (.int 6)) (.int 63)))) (.exprStmt (.binop .bor (.int 128) (.binop .band (.var "ch") (.int 63)))))) (.seq (.exprStmt (.binop .bor (.int 240) (.binop .shr (.var "ch") (.int 18)))) (.seq (.exprStmt (.binop .bor (.int 128) (.binop .band (.binop .shr (.var "ch") (.int 12)) (.int 63)))) (.seq (.exprStmt (.binop .bor (.int 128) (.binop .band (.binop .shr (.var "ch") (.int 6)) (.int 63)))) (.exprStmt (.binop .bor (.int 128) (.binop .band (.var "ch") (.int 63))))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.int 0)) (.ret (.var "buffer"))))))))))) }

def c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_obj : Nat),
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_obj)] h; (((evalBinOp .gt (s_1.2.fields o_obj "__size__") (evalBinOp .div (evalBinOp .sub (CVal.int 18446744073709551615) (CVal.int 1)) (CVal.int 4)))).truthy = true → (callCFuncRet (c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_fn (fuel + 2)) [(CVal.ptr o_obj)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_obj)] h; let s_2 := defaultCEnv "raw_malloc" [(evalBinOp .add (evalBinOp .mul (s_1.2.fields o_obj "__size__") (CVal.int 4)) (CVal.int 1))] s_1.2; (((evalBinOp .gt (s_1.2.fields o_obj "__size__") (evalBinOp .div (evalBinOp .sub (CVal.int 18446744073709551615) (CVal.int 1)) (CVal.int 4)))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_fn (fuel + 2)) [(CVal.ptr o_obj)] h = (CVal.int 0))))

theorem c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_thm : c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_spec := by unfold c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_spec c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:234-276` (`tracemalloc_intern_filename`). -/
def c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_fn : CFunc :=
  { name := "tracemalloc_intern_filename"
    pyFile := "Python/tracemalloc.c"
    lineStart := 234
    lineEnd := 276
    params := ["obj"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "obj")]), (.binop .shl (.int 1) (.int 28))])])) (.seq (.assignLocal "encoded" (.int 0)) (.seq (.ifElse (.call "PyUnicode_IS_COMPACT_ASCII" [(.var "obj")]) (.callAssign "utf8" "_PyUnicode_DATA" [(.var "obj")]) (.seq (.callAssign "encoded" "tracemalloc_encode_filename" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "encoded") (.int 0)) (.ret (.int 0)) .nop) (.assignLocal "utf8" (.var "encoded"))))) (.seq (.callAssign "entry" "_Py_hashtable_get_entry" [(.field (.field (.var "_PyRuntime") "tracemalloc") "filenames"), (.var "utf8")]) (.seq (.ifElse (.binop .ne (.var "entry") (.int 0)) (.assignLocal "result" (.field (.var "entry") "key")) (.seq (.assignLocal "size" (.binop .add (.call "strlen" [(.var "utf8")]) (.int 1))) (.seq (.callAssign "filename" "raw_malloc" [(.var "size")]) (.seq (.ifElse (.binop .eq (.var "filename") (.int 0)) (.seq (.exprStmt (.call "raw_free" [(.var "encoded")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "filename"), (.var "utf8"), (.var "size")])) (.seq (.ifElse (.binop .lt (.call "_Py_hashtable_set" [(.field (.field (.var "_PyRuntime") "tracemalloc") "filenames"), (.var "filename"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "raw_free" [(.var "filename")])) (.seq (.exprStmt (.call "raw_free" [(.var "encoded")])) (.ret (.int 0)))) .nop) (.assignLocal "result" (.var "filename")))))))) (.seq (.exprStmt (.call "raw_free" [(.var "encoded")])) (.ret (.var "result")))))))) }

def c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_spec : Prop :=
  ∀ (h : CHeap) (o_obj : Nat),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_IS_COMPACT_ASCII" [(CVal.ptr o_obj)] s_1.2; let s_3 := defaultCEnv "tracemalloc_encode_filename" [(CVal.ptr o_obj)] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_fn [(CVal.ptr o_obj)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_obj "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_IS_COMPACT_ASCII" [(CVal.ptr o_obj)] s_1.2; let s_3 := defaultCEnv "_PyUnicode_DATA" [(CVal.ptr o_obj)] s_2.2; let s_4 := defaultCEnv "_Py_hashtable_get_entry" [(fieldVal s_3.2 (fieldVal s_3.2 CVal.null "tracemalloc") "filenames"), s_3.1] s_3.2; ((s_2.1).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_fn [(CVal.ptr o_obj)] h = (fieldVal s_4.2 s_4.1 "key"))))

theorem c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_thm : c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_spec := by unfold c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_spec c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:391-405` (`traceback_get_frames`). -/
def c_Python_tracemalloc_c_traceback_get_frames_L391_fn (fuel : Nat) : CFunc :=
  { name := "traceback_get_frames"
    pyFile := "Python/tracemalloc.c"
    lineStart := 391
    lineEnd := 405
    params := ["traceback", "tstate"]
    body := (.seq (.callAssign "pyframe" "_PyThreadState_GetFrame" [(.var "tstate")]) (.whileLoop fuel (.var "pyframe") (.seq (.ifElse (.binop .lt (.field (.var "traceback") "nframe") (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "max_nframe")) (.seq (.exprStmt (.call "tracemalloc_get_frame" [(.var "pyframe"), (.unop .addr (.index (.field (.var "traceback") "frames") (.field (.var "traceback") "nframe")))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.index (.field (.var "traceback") "frames") (.field (.var "traceback") "nframe")) "filename") (.int 0))])) (.assignField (.var "traceback") "nframe" (.binop .add (.field (.var "traceback") "nframe") (.int 1))))) .nop) (.seq (.ifElse (.binop .lt (.field (.var "traceback") "total_nframe") (.int 65535)) (.assignField (.var "traceback") "total_nframe" (.binop .add (.field (.var "traceback") "total_nframe") (.int 1))) .nop) (.callAssign "pyframe" "_PyFrame_GetFirstComplete" [(.field (.var "pyframe") "previous")]))))) }

def c_Python_tracemalloc_c_traceback_get_frames_L391_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_traceback : Nat) (a_tstate : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h; ((s_1.1).truthy = false → ((callCFuncHeap (c_Python_tracemalloc_c_traceback_get_frames_L391_fn (fuel + 2)) [(CVal.ptr o_traceback), a_tstate] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_tracemalloc_c_traceback_get_frames_L391_fn (fuel + 2)) [(CVal.ptr o_traceback), a_tstate] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GetFrame" [a_tstate] h; let s_2 := defaultCEnv "_PyFrame_GetFirstComplete" [(fieldVal s_1.2 s_1.1 "previous")] s_1.2; ((s_1.1).truthy = true → ((evalBinOp .lt (s_1.2.fields o_traceback "nframe") (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "max_nframe"))).truthy = false → ((evalBinOp .lt (s_1.2.fields o_traceback "total_nframe") (CVal.int 65535))).truthy = false → (s_2.1).truthy = false → ((callCFuncHeap (c_Python_tracemalloc_c_traceback_get_frames_L391_fn (fuel + 2)) [(CVal.ptr o_traceback), a_tstate] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_tracemalloc_c_traceback_get_frames_L391_fn (fuel + 2)) [(CVal.ptr o_traceback), a_tstate] h).exc = (s_2.2).exc)))

theorem c_Python_tracemalloc_c_traceback_get_frames_L391_thm : c_Python_tracemalloc_c_traceback_get_frames_L391_spec := by unfold c_Python_tracemalloc_c_traceback_get_frames_L391_spec c_Python_tracemalloc_c_traceback_get_frames_L391_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:409-479` (`traceback_new`). -/
def c_Python_tracemalloc_c_traceback_new_L409_fn : CFunc :=
  { name := "traceback_new"
    pyFile := "Python/tracemalloc.c"
    lineStart := 409
    lineEnd := 479
    params := []
    body := (.seq (.assignLocal "detached" (.int 0)) (.seq (.assignLocal "guard" (.opaque "init_list" [(.int 0)])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.seq (.ifElse (.binop .lt (.call "_PyInterpreterGuard_TryAcquire" [(.call "_PyInterpreterState_Main" []), (.unop .addr (.var "guard"))]) (.int 0)) (.ret (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback")) .nop) (.seq (.assignLocal "detached" (.int 1)) (.seq (.callAssign "tstate" "PyGILState_GetThisThreadState" []) (.ifElse (.binop .eq (.var "tstate") (.int 0)) (.seq (.exprStmt (.call "_PyInterpreterGuard_Release" [(.unop .addr (.var "guard"))])) (.ret (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback"))) .nop)))) .nop) (.seq (.assignLocal "traceback" (.field (.field (.var "_PyRuntime") "tracemalloc") "traceback")) (.seq (.assignField (.var "traceback") "nframe" (.int 0)) (.seq (.assignField (.var "traceback") "total_nframe" (.int 0)) (.seq (.exprStmt (.call "traceback_get_frames" [(.var "traceback"), (.var "tstate")])) (.seq (.ifElse (.var "detached") (.exprStmt (.call "_PyInterpreterGuard_Release" [(.unop .addr (.var "guard"))])) .nop) (.seq (.ifElse (.binop .eq (.field (.var "traceback") "nframe") (.int 0)) (.ret (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback")) .nop) (.seq (.assignField (.var "traceback") "hash" (.call "traceback_hash" [(.var "traceback")])) (.seq (.callAssign "entry" "_Py_hashtable_get_entry" [(.field (.field (.var "_PyRuntime") "tracemalloc") "tracebacks"), (.var "traceback")]) (.seq (.ifElse (.binop .ne (.var "entry") (.int 0)) (.assignLocal "traceback" (.field (.var "entry") "key")) (.seq (.assignLocal "traceback_size" (.binop .add (.opaque "sizeof_traceback_t" []) (.binop .mul (.opaque "sizeof_frame_t" []) (.field (.var "traceback") "nframe")))) (.seq (.callAssign "copy" "raw_malloc" [(.var "traceback_size")]) (.seq (.ifElse (.binop .eq (.var "copy") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "copy"), (.var "traceback"), (.var "traceback_size")])) (.seq (.ifElse (.binop .lt (.call "_Py_hashtable_set" [(.field (.field (.var "_PyRuntime") "tracemalloc") "tracebacks"), (.var "copy"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "raw_free" [(.var "copy")])) (.ret (.int 0))) .nop) (.assignLocal "traceback" (.var "copy")))))))) (.ret (.var "traceback"))))))))))))))) }

def c_Python_tracemalloc_c_traceback_new_L409_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_Main" [] s_1.2; let s_3 := defaultCEnv "_PyInterpreterGuard_TryAcquire" [s_2.1, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0)]))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_traceback_new_L409_fn [] h = (fieldVal s_3.2 (fieldVal s_3.2 CVal.null "tracemalloc") "empty_traceback")))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_Main" [] s_1.2; let s_3 := defaultCEnv "_PyInterpreterGuard_TryAcquire" [s_2.1, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0)]))] s_2.2; let s_4 := defaultCEnv "PyGILState_GetThisThreadState" [] s_3.2; let s_5 := defaultCEnv "_PyInterpreterGuard_Release" [(evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0)]))] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_traceback_new_L409_fn [] h = (fieldVal s_5.2 (fieldVal s_5.2 CVal.null "tracemalloc") "empty_traceback"))))

theorem c_Python_tracemalloc_c_traceback_new_L409_thm : c_Python_tracemalloc_c_traceback_new_L409_spec := by unfold c_Python_tracemalloc_c_traceback_new_L409_spec c_Python_tracemalloc_c_traceback_new_L409_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:545-598` (`tracemalloc_add_trace_unlocked`). -/
def c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_fn : CFunc :=
  { name := "tracemalloc_add_trace_unlocked"
    pyFile := "Python/tracemalloc.c"
    lineStart := 545
    lineEnd := 598
    params := ["domain", "ptr", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing")])) (.seq (.callAssign "traceback" "traceback_new" []) (.seq (.ifElse (.binop .eq (.var "traceback") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "traces" "tracemalloc_get_traces_table" [(.var "domain")]) (.seq (.ifElse (.binop .eq (.var "traces") (.int 0)) (.seq (.callAssign "traces" "tracemalloc_create_traces_table" []) (.seq (.ifElse (.binop .eq (.var "traces") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "_Py_hashtable_set" [(.field (.field (.var "_PyRuntime") "tracemalloc") "domains"), (.var "domain"), (.var "traces")]) (.int 0)) (.seq (.exprStmt (.call "_Py_hashtable_destroy" [(.var "traces")])) (.ret (.unop .neg (.int 1)))) .nop))) .nop) (.seq (.callAssign "trace" "_Py_hashtable_get" [(.var "traces"), (.var "ptr")]) (.seq (.ifElse (.binop .ne (.var "trace") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory") (.field (.var "trace") "size"))])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "traced_memory" (.binop .sub (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory") (.field (.var "trace") "size"))) (.seq (.assignField (.var "trace") "size" (.var "size")) (.assignField (.var "trace") "traceback" (.var "traceback"))))) (.seq (.callAssign "trace" "raw_malloc" [(.opaque "sizeof_trace_t" [])]) (.seq (.ifElse (.binop .eq (.var "trace") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "trace") "size" (.var "size")) (.seq (.assignField (.var "trace") "traceback" (.var "traceback")) (.seq (.callAssign "res" "_Py_hashtable_set" [(.var "traces"), (.var "ptr"), (.var "trace")]) (.ifElse (.binop .ne (.var "res") (.int 0)) (.seq (.exprStmt (.call "raw_free" [(.var "trace")])) (.ret (.var "res"))) .nop))))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory") (.binop .sub (.int 18446744073709551615) (.var "size")))])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "traced_memory" (.binop .add (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory") (.var "size"))) (.seq (.ifElse (.binop .gt (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory") (.field (.field (.var "_PyRuntime") "tracemalloc") "peak_traced_memory")) (.assignField (.field (.var "_PyRuntime") "tracemalloc") "peak_traced_memory" (.field (.field (.var "_PyRuntime") "tracemalloc") "traced_memory")) .nop) (.ret (.int 0)))))))))))) }

def c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_spec : Prop :=
  ∀ (h : CHeap) (a_domain : CVal) (a_ptr : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "traceback_new" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_fn [a_domain, a_ptr, a_size] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "traceback_new" [] h; let s_2 := defaultCEnv "tracemalloc_get_traces_table" [a_domain] s_1.2; let s_3 := defaultCEnv "tracemalloc_create_traces_table" [] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_fn [a_domain, a_ptr, a_size] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_thm : c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_spec := by unfold c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_spec c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:786-827` (`_PyTraceMalloc_Init`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_Init_L786_fn : CFunc :=
  { name := "_PyTraceMalloc_Init"
    pyFile := "Python/tracemalloc.c"
    lineStart := 786
    lineEnd := 827
    params := []
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "initialized") (.int 0))])) (.seq (.exprStmt (.call "PyMem_GetAllocator" [(.int 0), (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "raw"))])) (.seq (.ifElse (.binop .ne (.call "PyThread_tss_create" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "reentrant_key"))]) (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "filenames" (.call "hashtable_new" [(.var "hashtable_hash_filename"), (.var "hashtable_compare_filename"), (.var "raw_free"), (.int 0)])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "tracebacks" (.call "hashtable_new" [(.var "hashtable_hash_traceback"), (.var "hashtable_compare_traceback"), (.var "raw_free"), (.int 0)])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "traces" (.call "tracemalloc_create_traces_table" [])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "domains" (.call "tracemalloc_create_domains_table" [])) (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .eq (.field (.field (.var "_PyRuntime") "tracemalloc") "filenames") (.int 0)) (.binop .eq (.field (.field (.var "_PyRuntime") "tracemalloc") "tracebacks") (.int 0))) (.binop .eq (.field (.field (.var "_PyRuntime") "tracemalloc") "traces") (.int 0))) (.binop .eq (.field (.field (.var "_PyRuntime") "tracemalloc") "domains") (.int 0))) (.ret (.opaque "compound_lit" [])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback") (.int 0))])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback" (.call "raw_malloc" [(.binop .add (.opaque "sizeof_traceback_t" []) (.binop .mul (.opaque "sizeof_frame_t" []) (.int 1)))])) (.seq (.ifElse (.binop .eq (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback") (.int 0)) (.ret (.opaque "compound_lit" [])) .nop) (.seq (.assignField (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback") "nframe" (.int 1)) (.seq (.assignField (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback") "total_nframe" (.int 1)) (.seq (.assignField (.index (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback") "frames") (.int 0)) "filename" (.var "tracemalloc_unknown_filename")) (.seq (.assignField (.index (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback") "frames") (.int 0)) "lineno" (.int 0)) (.seq (.assignField (.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback") "hash" (.call "traceback_hash" [(.field (.field (.var "_PyRuntime") "tracemalloc") "empty_traceback")])) (.seq (.assignField (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "initialized" (.int 1)) (.ret (.opaque "compound_lit" []))))))))))))))))))) }

def c_Python_tracemalloc_c__PyTraceMalloc_Init_L786_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyMem_GetAllocator" [(CVal.int 0), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h CVal.null "tracemalloc") "allocators") "raw"))] h; let s_2 := defaultCEnv "PyThread_tss_create" [(evalUnOp .addr (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "reentrant_key"))] s_1.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_Init_L786_fn [] h = (CVal.opaque "compound_lit" []))))

theorem c_Python_tracemalloc_c__PyTraceMalloc_Init_L786_thm : c_Python_tracemalloc_c__PyTraceMalloc_Init_L786_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_Init_L786_spec c_Python_tracemalloc_c__PyTraceMalloc_Init_L786_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:853-906` (`_PyTraceMalloc_Start`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_fn : CFunc :=
  { name := "_PyTraceMalloc_Start"
    pyFile := "Python/tracemalloc.c"
    lineStart := 853
    lineEnd := 906
    params := ["max_nframe"]
    body := (.seq (.ifElse (.binop .or (.binop .lt (.var "max_nframe") (.int 1)) (.binop .gt (.var "max_nframe") (.var "MAX_NFRAME"))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "the number of frames must be in range [1; %i]"), (.var "MAX_NFRAME")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.call "_PyTraceMalloc_IsTracing" []) (.ret (.int 0)) .nop) (.seq (.assignField (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "max_nframe" (.var "max_nframe")) (.seq (.assignLocal "size" (.binop .add (.opaque "sizeof_traceback_t" []) (.binop .mul (.opaque "sizeof_frame_t" []) (.var "max_nframe")))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "_PyRuntime") "tracemalloc") "traceback") (.int 0))])) (.seq (.assignField (.field (.var "_PyRuntime") "tracemalloc") "traceback" (.call "raw_malloc" [(.var "size")])) (.seq (.ifElse (.binop .eq (.field (.field (.var "_PyRuntime") "tracemalloc") "traceback") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "alloc") "malloc" (.var "tracemalloc_malloc")) (.seq (.assignField (.var "alloc") "calloc" (.var "tracemalloc_calloc")) (.seq (.assignField (.var "alloc") "realloc" (.var "tracemalloc_realloc")) (.seq (.assignField (.var "alloc") "free" (.var "tracemalloc_free")) (.seq (.assignField (.var "alloc") "ctx" (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "raw"))) (.seq (.exprStmt (.call "PyMem_GetAllocator" [(.int 0), (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "raw"))])) (.seq (.exprStmt (.call "PyMem_SetAllocator" [(.int 0), (.unop .addr (.var "alloc"))])) (.seq (.assignField (.var "alloc") "ctx" (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "mem"))) (.seq (.exprStmt (.call "PyMem_GetAllocator" [(.int 1), (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "mem"))])) (.seq (.exprStmt (.call "PyMem_SetAllocator" [(.int 1), (.unop .addr (.var "alloc"))])) (.seq (.assignField (.var "alloc") "ctx" (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "obj"))) (.seq (.exprStmt (.call "PyMem_GetAllocator" [(.int 2), (.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "allocators") "obj"))])) (.seq (.exprStmt (.call "PyMem_SetAllocator" [(.int 2), (.unop .addr (.var "alloc"))])) (.seq (.ifElse (.binop .lt (.call "PyRefTracer_SetTracer" [(.var "_PyTraceMalloc_TraceRef"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.exprStmt (.call "_Py_atomic_store_int_relaxed" [(.unop .addr (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing")), (.int 1)])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.ret (.int 0)))))))))))))))))))))))))) }

def c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_spec : Prop :=
  ∀ (h : CHeap) (a_max_nframe : CVal),
    (((evalBinOp .or (evalBinOp .lt a_max_nframe (CVal.int 1)) (evalBinOp .gt a_max_nframe CVal.null))).truthy = true → ((callCFuncHeap c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_fn [a_max_nframe] h).exc.isSome = true ∧ callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_fn [a_max_nframe] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyTraceMalloc_IsTracing" [] h; (((evalBinOp .or (evalBinOp .lt a_max_nframe (CVal.int 1)) (evalBinOp .gt a_max_nframe CVal.null))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_fn [a_max_nframe] h = (CVal.int 0))))

theorem c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_thm : c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_spec c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:946-978` (`filename_to_pyobject`). -/
def c_Python_tracemalloc_c_filename_to_pyobject_L946_fn : CFunc :=
  { name := "filename_to_pyobject"
    pyFile := "Python/tracemalloc.c"
    lineStart := 946
    lineEnd := 978
    params := ["filename", "intern_filenames"]
    body := (.seq (.ifElse (.binop .ne (.var "intern_filenames") (.int 0)) (.seq (.callAssign "filename_obj" "_Py_hashtable_get" [(.var "intern_filenames"), (.var "filename")]) (.ifElse (.binop .ne (.var "filename_obj") (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.var "filename_obj")])) .nop)) .nop) (.seq (.ifElse (.binop .eq (.var "filename") (.var "tracemalloc_unknown_filename")) (.callAssign "filename_obj" "__cwp_Py_NewRef" [(.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_anon_unknown" []))]) (.seq (.callAssign "filename_obj" "PyUnicode_DecodeUTF8" [(.var "filename"), (.call "strlen" [(.var "filename")]), (.str "surrogatepass")]) (.ifElse (.binop .eq (.var "filename_obj") (.int 0)) (.ret (.int 0)) .nop))) (.seq (.ifElse (.binop .ne (.var "intern_filenames") (.int 0)) (.seq (.ifElse (.binop .lt (.call "_Py_hashtable_set" [(.var "intern_filenames"), (.var "filename"), (.var "filename_obj")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "filename_obj")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "filename_obj")]))) .nop) (.ret (.var "filename_obj"))))) }

def c_Python_tracemalloc_c_filename_to_pyobject_L946_spec : Prop :=
  ∀ (h : CHeap) (a_filename : CVal) (a_intern_filenames : CVal),
    (let s_1 := defaultCEnv "__cwp_Py_NewRef" [(evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_anon_unknown" []))] h; (((evalBinOp .ne a_intern_filenames (CVal.int 0))).truthy = false → ((evalBinOp .eq a_filename CVal.null)).truthy = true → ((evalBinOp .ne a_intern_filenames (CVal.int 0))).truthy = false → (callCFuncRet c_Python_tracemalloc_c_filename_to_pyobject_L946_fn [a_filename, a_intern_filenames] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_Py_hashtable_get" [a_intern_filenames, a_filename] h; let s_2 := defaultCEnv "__cwp_Py_NewRef" [s_1.1] s_1.2; (((evalBinOp .ne a_intern_filenames (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_filename_to_pyobject_L946_fn [a_filename, a_intern_filenames] h = s_2.1)))

theorem c_Python_tracemalloc_c_filename_to_pyobject_L946_thm : c_Python_tracemalloc_c_filename_to_pyobject_L946_spec := by unfold c_Python_tracemalloc_c_filename_to_pyobject_L946_spec c_Python_tracemalloc_c_filename_to_pyobject_L946_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:982-1008` (`frame_to_pyobject`). -/
def c_Python_tracemalloc_c_frame_to_pyobject_L982_fn : CFunc :=
  { name := "frame_to_pyobject"
    pyFile := "Python/tracemalloc.c"
    lineStart := 982
    lineEnd := 1008
    params := ["frame", "intern_filenames"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "get_reentrant" [])])) (.seq (.callAssign "filename_obj" "filename_to_pyobject" [(.field (.var "frame") "filename"), (.var "intern_filenames")]) (.seq (.ifElse (.binop .eq (.var "filename_obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "frame_obj" "PyTuple_New" [(.int 2)]) (.seq (.ifElse (.binop .eq (.var "frame_obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "filename_obj")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "frame_obj"), (.int 0), (.var "filename_obj")])) (.seq (.callAssign "lineno_obj" "PyLong_FromUnsignedLong" [(.field (.var "frame") "lineno")]) (.seq (.ifElse (.binop .eq (.var "lineno_obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "frame_obj")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "frame_obj"), (.int 1), (.var "lineno_obj")])) (.ret (.var "frame_obj"))))))))))) }

def c_Python_tracemalloc_c_frame_to_pyobject_L982_spec : Prop :=
  ∀ (h : CHeap) (o_frame : Nat) (a_intern_filenames : CVal),
    (let s_1 := defaultCEnv "get_reentrant" [] h; let s_2 := defaultCEnv "filename_to_pyobject" [(s_1.2.fields o_frame "filename"), a_intern_filenames] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_frame_to_pyobject_L982_fn [(CVal.ptr o_frame), a_intern_filenames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "get_reentrant" [] h; let s_2 := defaultCEnv "filename_to_pyobject" [(s_1.2.fields o_frame "filename"), a_intern_filenames] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [(CVal.int 2)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c_frame_to_pyobject_L982_fn [(CVal.ptr o_frame), a_intern_filenames] h = (CVal.int 0))))

theorem c_Python_tracemalloc_c_frame_to_pyobject_L982_thm : c_Python_tracemalloc_c_frame_to_pyobject_L982_spec := by unfold c_Python_tracemalloc_c_frame_to_pyobject_L982_spec c_Python_tracemalloc_c_frame_to_pyobject_L982_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1012-1048` (`traceback_to_pyobject`). -/
def c_Python_tracemalloc_c_traceback_to_pyobject_L1012_fn (fuel : Nat) : CFunc :=
  { name := "traceback_to_pyobject"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1012
    lineEnd := 1048
    params := ["traceback", "intern_table", "intern_filenames"]
    body := (.seq (.ifElse (.binop .ne (.var "intern_table") (.int 0)) (.seq (.callAssign "frames" "_Py_hashtable_get" [(.var "intern_table"), (.var "traceback")]) (.ifElse (.var "frames") (.ret (.call "__cwp_Py_NewRef" [(.var "frames")])) .nop)) .nop) (.seq (.callAssign "frames" "PyTuple_New" [(.field (.var "traceback") "nframe")]) (.seq (.ifElse (.binop .eq (.var "frames") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "traceback") "nframe")) (.seq (.seq (.callAssign "frame" "frame_to_pyobject" [(.unop .addr (.index (.field (.var "traceback") "frames") (.var "i"))), (.var "intern_filenames")]) (.seq (.ifElse (.binop .eq (.var "frame") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "frames")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "frames"), (.var "i"), (.var "frame")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.binop .ne (.var "intern_table") (.int 0)) (.seq (.ifElse (.binop .lt (.call "_Py_hashtable_set" [(.var "intern_table"), (.var "traceback"), (.var "frames")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "frames")])) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0)))) .nop) (.exprStmt (.call "__cwp_Py_INCREF" [(.var "frames")]))) .nop) (.ret (.var "frames"))))))) }

def c_Python_tracemalloc_c_traceback_to_pyobject_L1012_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_traceback : Nat) (a_intern_table : CVal) (a_intern_filenames : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [(h.fields o_traceback "nframe")] h; (((evalBinOp .ne a_intern_table (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_tracemalloc_c_traceback_to_pyobject_L1012_fn (fuel + 2)) [(CVal.ptr o_traceback), a_intern_table, a_intern_filenames] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [(h.fields o_traceback "nframe")] h; (((evalBinOp .ne a_intern_table (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (s_1.2.fields o_traceback "nframe"))).truthy = false → ((evalBinOp .ne a_intern_table (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_tracemalloc_c_traceback_to_pyobject_L1012_fn (fuel + 2)) [(CVal.ptr o_traceback), a_intern_table, a_intern_filenames] h = s_1.1)))

theorem c_Python_tracemalloc_c_traceback_to_pyobject_L1012_thm : c_Python_tracemalloc_c_traceback_to_pyobject_L1012_spec := by unfold c_Python_tracemalloc_c_traceback_to_pyobject_L1012_spec c_Python_tracemalloc_c_traceback_to_pyobject_L1012_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1259-1284` (`_PyMem_DumpFilename`). -/
def c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_fn (fuel : Nat) : CFunc :=
  { name := "_PyMem_DumpFilename"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1259
    lineEnd := 1284
    params := ["fd", "filename"]
    body := (.seq (.assignLocal "max_length" (.int 500)) (.seq (.callAssign "length" "strlen" [(.var "filename")]) (.seq (.assignLocal "truncated" (.int 0)) (.seq (.ifElse (.binop .gt (.var "length") (.var "max_length")) (.seq (.assignLocal "length" (.var "max_length")) (.assignLocal "truncated" (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.assignLocal "ch" (.index (.var "filename") (.var "i"))) (.ifElse (.binop .and (.binop .le (.int 32) (.var "ch")) (.binop .le (.var "ch") (.int 126))) (.seq (.assignLocal "c" (.var "ch")) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.unop .addr (.var "c")), (.int 1)]))) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "\\\\x"), (.call "strlen" [(.str "\\\\x")])])) (.exprStmt (.call "_Py_DumpHexadecimal" [(.var "fd"), (.var "ch"), (.int 2)]))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.var "truncated") (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "..."), (.call "strlen" [(.str "...")])])) .nop)))))) }

def c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_fd : CVal) (o_filename : Nat),
    (let s_1 := defaultCEnv "strlen" [(CVal.ptr o_filename)] h; (((evalBinOp .gt s_1.1 (CVal.int 500))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((CVal.int 0)).truthy = false → ((callCFuncHeap (c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_fn (fuel + 2)) [a_fd, (CVal.ptr o_filename)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_fn (fuel + 2)) [a_fd, (CVal.ptr o_filename)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "strlen" [(CVal.ptr o_filename)] h; let s_2 := defaultCEnv "_Py_write_noraise" [a_fd, (evalUnOp .addr (s_1.2.arr o_filename 0)), (CVal.int 1)] s_1.2; (((evalBinOp .gt s_1.1 (CVal.int 500))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .and (evalBinOp .le (CVal.int 32) (s_1.2.arr o_filename 0)) (evalBinOp .le (s_1.2.arr o_filename 0) (CVal.int 126)))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → ((CVal.int 0)).truthy = false → ((callCFuncHeap (c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_fn (fuel + 2)) [a_fd, (CVal.ptr o_filename)] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_fn (fuel + 2)) [a_fd, (CVal.ptr o_filename)] h).exc = (s_2.2).exc)))

theorem c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_thm : c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_spec := by unfold c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_spec c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1299-1323` (`_PyMem_DumpTraceback`). -/
def c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_fn (fuel : Nat) : CFunc :=
  { name := "_PyMem_DumpTraceback"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1299
    lineEnd := 1323
    params := ["fd", "ptr"]
    body := (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.unop .not (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing")) (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "Enable tracemalloc to get the memory block allocation traceback\\n\\n"), (.call "strlen" [(.str "Enable tracemalloc to get the memory block allocation traceback\\n\\n")])])) .nop) (.seq (.callAssign "traceback" "tracemalloc_get_traceback_unlocked" [(.int 0), (.var "ptr")]) (.seq (.ifElse (.binop .eq (.var "traceback") (.int 0)) .nop .nop) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "Memory block allocated at (most recent call first):\\n"), (.call "strlen" [(.str "Memory block allocated at (most recent call first):\\n")])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "traceback") "nframe")) (.seq (.exprStmt (.call "_PyMem_DumpFrame" [(.var "fd"), (.unop .addr (.index (.field (.var "traceback") "frames") (.var "i")))])) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "_Py_write_noraise" [(.var "fd"), (.str "\\n"), (.call "strlen" [(.str "\\n")])])) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))]))))))))) }

def c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_fd : CVal) (a_ptr : CVal),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h CVal.null "tracemalloc") "tables_lock")), (CVal.int 0)] h; let s_2 := defaultCEnv "tracemalloc_get_traceback_unlocked" [(CVal.int 0), a_ptr] s_1.2; let s_3 := defaultCEnv "strlen" [(CVal.str "Memory block allocated at (most recent call first):\\n")] s_2.2; let s_4 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "Memory block allocated at (most recent call first):\\n"), s_3.1] s_3.2; let s_5 := defaultCEnv "strlen" [(CVal.str "\\n")] s_4.2; let s_6 := defaultCEnv "_Py_write_noraise" [a_fd, (CVal.str "\\n"), s_5.1] s_5.2; let s_7 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (fieldVal s_6.2 (fieldVal s_6.2 CVal.null "tracemalloc") "tables_lock"))] s_6.2; (((evalUnOp .not (fieldVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 CVal.null "tracemalloc") "config") "tracing"))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (fieldVal s_4.2 s_2.1 "nframe"))).truthy = false → ((callCFuncHeap (c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_fn (fuel + 2)) [a_fd, a_ptr] h).fields = (s_7.2).fields ∧ (callCFuncHeap (c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_fn (fuel + 2)) [a_fd, a_ptr] h).exc = (s_7.2).exc)))

theorem c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_thm : c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_spec := by unfold c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_spec c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_fn; c_wp_loop

/-- Mirror of `Python/tracemalloc.c:1402-1436` (`_PyTraceMalloc_TraceRef`). -/
def c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_fn : CFunc :=
  { name := "_PyTraceMalloc_TraceRef"
    pyFile := "Python/tracemalloc.c"
    lineStart := 1402
    lineEnd := 1436
    params := ["op", "event", "_unused_ignore"]
    body := (.seq (.ifElse (.binop .ne (.var "event") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "get_reentrant" []) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "_Py_AssertHoldsTstateFunc" [(.str "__func__")])) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock")), (.int 0)])) (.seq (.ifElse (.unop .not (.field (.field (.field (.var "_PyRuntime") "tracemalloc") "config") "tracing")) .nop .nop) (.seq (.callAssign "type" "__cwp_Py_TYPE" [(.var "op")]) (.seq (.callAssign "presize" "_PyType_PreHeaderSize" [(.var "type")]) (.seq (.assignLocal "ptr" (.binop .sub (.var "op") (.var "presize"))) (.seq (.callAssign "trace" "_Py_hashtable_get" [(.field (.field (.var "_PyRuntime") "tracemalloc") "traces"), (.var "ptr")]) (.seq (.ifElse (.binop .ne (.var "trace") (.int 0)) (.seq (.callAssign "traceback" "traceback_new" []) (.ifElse (.binop .ne (.var "traceback") (.int 0)) (.assignField (.var "trace") "traceback" (.var "traceback")) .nop)) .nop) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.var "_PyRuntime") "tracemalloc") "tables_lock"))])) (.ret (.int 0))))))))))))) }

def c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal) (a_event : CVal) (a__unused_ignore : CVal),
    (((evalBinOp .ne a_event (CVal.int 0))).truthy = true → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_fn [a_op, a_event, a__unused_ignore] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "get_reentrant" [] h; (((evalBinOp .ne a_event (CVal.int 0))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_fn [a_op, a_event, a__unused_ignore] h = (CVal.int 0))))

theorem c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_thm : c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_spec := by unfold c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_spec c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-sysmodule-c-sys-activate-stack-trampoline-impl-L2368"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_activate_stack_trampoline_impl"]
    statement := "sys_activate_stack_trampoline_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/sysmodule.c:2368-2413"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_spec
    thm := some ``c_Python_sysmodule_c_sys_activate_stack_trampoline_impl_L2368_thm },
  { id := "c-wp-Python-sysmodule-c-sys-getframemodulename-impl-L2609"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys__getframemodulename_impl"]
    statement := "sys__getframemodulename_impl satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/sysmodule.c:2609-2629"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_spec
    thm := some ``c_Python_sysmodule_c_sys__getframemodulename_impl_L2609_thm },
  { id := "c-wp-Python-sysmodule-c-PyUnstable-CopyPerfMapFile-L2749"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PyUnstable_CopyPerfMapFile"]
    statement := "PyUnstable_CopyPerfMapFile satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Python/sysmodule.c:2749-2793"
    status := .proven
    prop := ``c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_spec
    thm := some ``c_Python_sysmodule_c_PyUnstable_CopyPerfMapFile_L2749_thm },
  { id := "c-wp-Python-sysmodule-c-sys-set-lazy-imports-impl-L2860"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_set_lazy_imports_impl"]
    statement := "sys_set_lazy_imports_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Python/sysmodule.c:2860-2885"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_spec
    thm := some ``c_Python_sysmodule_c_sys_set_lazy_imports_impl_L2860_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-AddXOptionWithError-L3304"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_PySys_AddXOptionWithError"]
    statement := "_PySys_AddXOptionWithError satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/sysmodule.c:3304-3345"
    status := .proven
    prop := ``c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_spec
    thm := some ``c_Python_sysmodule_c__PySys_AddXOptionWithError_L3304_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-SetFlagObj-L3532"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_PySys_SetFlagObj"]
    statement := "_PySys_SetFlagObj satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/sysmodule.c:3532-3567"
    status := .proven
    prop := ``c_Python_sysmodule_c__PySys_SetFlagObj_L3532_spec
    thm := some ``c_Python_sysmodule_c__PySys_SetFlagObj_L3532_thm },
  { id := "c-wp-Python-sysmodule-c-set-flags-from-config-L3585"
    pyFile := "Python/sysmodule.c"
    pyFns := ["set_flags_from_config"]
    statement := "set_flags_from_config satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/sysmodule.c:3585-3637"
    status := .proven
    prop := ``c_Python_sysmodule_c_set_flags_from_config_L3585_spec
    thm := some ``c_Python_sysmodule_c_set_flags_from_config_L3585_thm },
  { id := "c-wp-Python-sysmodule-c-make-impl-info-L3744"
    pyFile := "Python/sysmodule.c"
    pyFns := ["make_impl_info"]
    statement := "make_impl_info satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/sysmodule.c:3744-3817"
    status := .proven
    prop := ``c_Python_sysmodule_c_make_impl_info_L3744_spec
    thm := some ``c_Python_sysmodule_c_make_impl_info_L3744_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-SetPreliminaryStderr-L4259"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_PySys_SetPreliminaryStderr"]
    statement := "_PySys_SetPreliminaryStderr satisfies exact postconditions on 2 branch path(s)"
    source := "Python/sysmodule.c:4259-4277"
    status := .proven
    prop := ``c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_spec
    thm := some ``c_Python_sysmodule_c__PySys_SetPreliminaryStderr_L4259_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-Create-L4352"
    pyFile := "Python/sysmodule.c"
    pyFns := ["_PySys_Create"]
    statement := "_PySys_Create satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/sysmodule.c:4352-4436"
    status := .proven
    prop := ``c_Python_sysmodule_c__PySys_Create_L4352_spec
    thm := some ``c_Python_sysmodule_c__PySys_Create_L4352_thm },
  { id := "c-wp-Python-sysmodule-c-PySys-SetArgvEx-L4524"
    pyFile := "Python/sysmodule.c"
    pyFns := ["PySys_SetArgvEx"]
    statement := "PySys_SetArgvEx satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/sysmodule.c:4524-4568"
    status := .proven
    prop := ``c_Python_sysmodule_c_PySys_SetArgvEx_L4524_spec
    thm := some ``c_Python_sysmodule_c_PySys_SetArgvEx_L4524_thm },
  { id := "c-wp-Python-sysmodule-c-sys-write-L4643"
    pyFile := "Python/sysmodule.c"
    pyFns := ["sys_write"]
    statement := "sys_write satisfies exact postconditions on 1 branch path(s)"
    source := "Python/sysmodule.c:4643-4664"
    status := .proven
    prop := ``c_Python_sysmodule_c_sys_write_L4643_spec
    thm := some ``c_Python_sysmodule_c_sys_write_L4643_thm },
  { id := "c-wp-Python-traceback-c-PyTraceback-Add-L340"
    pyFile := "Python/traceback.c"
    pyFns := ["_PyTraceback_Add"]
    statement := "_PyTraceback_Add satisfies exact postconditions on 2 branch path(s)"
    source := "Python/traceback.c:340-374"
    status := .proven
    prop := ``c_Python_traceback_c__PyTraceback_Add_L340_spec
    thm := some ``c_Python_traceback_c__PyTraceback_Add_L340_thm },
  { id := "c-wp-Python-traceback-c-Py-FindSourceFile-L377"
    pyFile := "Python/traceback.c"
    pyFns := ["_Py_FindSourceFile"]
    statement := "_Py_FindSourceFile satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Python/traceback.c:377-464"
    status := .proven
    prop := ``c_Python_traceback_c__Py_FindSourceFile_L377_spec
    thm := some ``c_Python_traceback_c__Py_FindSourceFile_L377_thm },
  { id := "c-wp-Python-traceback-c-PyTraceBack-Print-L778"
    pyFile := "Python/traceback.c"
    pyFns := ["_PyTraceBack_Print"]
    statement := "_PyTraceBack_Print satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Python/traceback.c:778-815"
    status := .proven
    prop := ``c_Python_traceback_c__PyTraceBack_Print_L778_spec
    thm := some ``c_Python_traceback_c__PyTraceBack_Print_L778_thm },
  { id := "c-wp-Python-traceback-c-PyUnstable-DumpTracebackThreads-L1269"
    pyFile := "Python/traceback.c"
    pyFns := ["PyUnstable_DumpTracebackThreads"]
    statement := "PyUnstable_DumpTracebackThreads satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/traceback.c:1269-1348"
    status := .proven
    prop := ``c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_spec
    thm := some ``c_Python_traceback_c_PyUnstable_DumpTracebackThreads_L1269_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-encode-filename-L188"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_encode_filename"]
    statement := "tracemalloc_encode_filename satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/tracemalloc.c:188-227"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_encode_filename_L188_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-intern-filename-L234"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_intern_filename"]
    statement := "tracemalloc_intern_filename satisfies exact postconditions on 2 branch path(s)"
    source := "Python/tracemalloc.c:234-276"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_intern_filename_L234_thm },
  { id := "c-wp-Python-tracemalloc-c-traceback-get-frames-L391"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["traceback_get_frames"]
    statement := "traceback_get_frames satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/tracemalloc.c:391-405"
    status := .proven
    prop := ``c_Python_tracemalloc_c_traceback_get_frames_L391_spec
    thm := some ``c_Python_tracemalloc_c_traceback_get_frames_L391_thm },
  { id := "c-wp-Python-tracemalloc-c-traceback-new-L409"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["traceback_new"]
    statement := "traceback_new satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/tracemalloc.c:409-479"
    status := .proven
    prop := ``c_Python_tracemalloc_c_traceback_new_L409_spec
    thm := some ``c_Python_tracemalloc_c_traceback_new_L409_thm },
  { id := "c-wp-Python-tracemalloc-c-tracemalloc-add-trace-unlocked-L545"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["tracemalloc_add_trace_unlocked"]
    statement := "tracemalloc_add_trace_unlocked satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/tracemalloc.c:545-598"
    status := .proven
    prop := ``c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_spec
    thm := some ``c_Python_tracemalloc_c_tracemalloc_add_trace_unlocked_L545_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-Init-L786"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_Init"]
    statement := "_PyTraceMalloc_Init satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Python/tracemalloc.c:786-827"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_Init_L786_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_Init_L786_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-Start-L853"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_Start"]
    statement := "_PyTraceMalloc_Start satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Python/tracemalloc.c:853-906"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_Start_L853_thm },
  { id := "c-wp-Python-tracemalloc-c-filename-to-pyobject-L946"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["filename_to_pyobject"]
    statement := "filename_to_pyobject satisfies exact postconditions on 2 branch path(s)"
    source := "Python/tracemalloc.c:946-978"
    status := .proven
    prop := ``c_Python_tracemalloc_c_filename_to_pyobject_L946_spec
    thm := some ``c_Python_tracemalloc_c_filename_to_pyobject_L946_thm },
  { id := "c-wp-Python-tracemalloc-c-frame-to-pyobject-L982"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["frame_to_pyobject"]
    statement := "frame_to_pyobject satisfies exact postconditions on 2 branch path(s)"
    source := "Python/tracemalloc.c:982-1008"
    status := .proven
    prop := ``c_Python_tracemalloc_c_frame_to_pyobject_L982_spec
    thm := some ``c_Python_tracemalloc_c_frame_to_pyobject_L982_thm },
  { id := "c-wp-Python-tracemalloc-c-traceback-to-pyobject-L1012"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["traceback_to_pyobject"]
    statement := "traceback_to_pyobject satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/tracemalloc.c:1012-1048"
    status := .proven
    prop := ``c_Python_tracemalloc_c_traceback_to_pyobject_L1012_spec
    thm := some ``c_Python_tracemalloc_c_traceback_to_pyobject_L1012_thm },
  { id := "c-wp-Python-tracemalloc-c-PyMem-DumpFilename-L1259"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyMem_DumpFilename"]
    statement := "_PyMem_DumpFilename satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Python/tracemalloc.c:1259-1284"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_spec
    thm := some ``c_Python_tracemalloc_c__PyMem_DumpFilename_L1259_thm },
  { id := "c-wp-Python-tracemalloc-c-PyMem-DumpTraceback-L1299"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyMem_DumpTraceback"]
    statement := "_PyMem_DumpTraceback satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/tracemalloc.c:1299-1323"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_spec
    thm := some ``c_Python_tracemalloc_c__PyMem_DumpTraceback_L1299_thm },
  { id := "c-wp-Python-tracemalloc-c-PyTraceMalloc-TraceRef-L1402"
    pyFile := "Python/tracemalloc.c"
    pyFns := ["_PyTraceMalloc_TraceRef"]
    statement := "_PyTraceMalloc_TraceRef satisfies exact postconditions on 2 branch path(s)"
    source := "Python/tracemalloc.c:1402-1436"
    status := .proven
    prop := ``c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_spec
    thm := some ``c_Python_tracemalloc_c__PyTraceMalloc_TraceRef_L1402_thm }
]

end PyLean.CWP.CWave29av
