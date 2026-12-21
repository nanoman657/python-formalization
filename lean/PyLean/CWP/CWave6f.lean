import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave6f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_lzmamodule.c:714-735` (`Compressor_init_raw`). -/
def c_Modules__lzmamodule_c_Compressor_init_raw_L714_fn : CFunc :=
  { name := "Compressor_init_raw"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 714
    lineEnd := 735
    params := ["state", "lzs", "filterspecs"]
    body := (.seq (.ifElse (.binop .eq (.var "filterspecs") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Must specify filters for FORMAT_RAW")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.call "parse_filter_chain_spec" [(.var "state"), (.var "filters"), (.var "filterspecs")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "lzret" "lzma_raw_encoder" [(.var "lzs"), (.var "filters")]) (.seq (.exprStmt (.call "free_filter_chain" [(.var "filters")])) (.ifElse (.call "catch_lzma_error" [(.var "state"), (.var "lzret")]) (.ret (.unop .neg (.int 1))) (.ret (.int 0))))))) }

def c_Modules__lzmamodule_c_Compressor_init_raw_L714_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_lzs : CVal) (a_filterspecs : CVal),
    (((evalBinOp .eq a_filterspecs (evalUnOp .addr (.opaque "Py_None" [])))).truthy = true → ((callCFuncHeap c_Modules__lzmamodule_c_Compressor_init_raw_L714_fn [a_state, a_lzs, a_filterspecs] h).exc.isSome = true ∧ callCFuncRet c_Modules__lzmamodule_c_Compressor_init_raw_L714_fn [a_state, a_lzs, a_filterspecs] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_filterspecs (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_Compressor_init_raw_L714_fn [a_state, a_lzs, a_filterspecs] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_filterspecs (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((defaultCEnv "catch_lzma_error" [a_state, (defaultCEnv "lzma_raw_encoder" [a_lzs, .null] (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).2).1] (defaultCEnv "free_filter_chain" [.null] (defaultCEnv "lzma_raw_encoder" [a_lzs, .null] (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_Compressor_init_raw_L714_fn [a_state, a_lzs, a_filterspecs] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_filterspecs (evalUnOp .addr (.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((defaultCEnv "catch_lzma_error" [a_state, (defaultCEnv "lzma_raw_encoder" [a_lzs, .null] (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).2).1] (defaultCEnv "free_filter_chain" [.null] (defaultCEnv "lzma_raw_encoder" [a_lzs, .null] (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules__lzmamodule_c_Compressor_init_raw_L714_fn [a_state, a_lzs, a_filterspecs] h = (.int 0)))

theorem c_Modules__lzmamodule_c_Compressor_init_raw_L714_thm : c_Modules__lzmamodule_c_Compressor_init_raw_L714_spec := by unfold c_Modules__lzmamodule_c_Compressor_init_raw_L714_spec c_Modules__lzmamodule_c_Compressor_init_raw_L714_fn; c_wp

/-- Mirror of `Modules/_lzmamodule.c:1148-1164` (`Decompressor_init_raw`). -/
def c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_fn : CFunc :=
  { name := "Decompressor_init_raw"
    pyFile := "Modules/_lzmamodule.c"
    lineStart := 1148
    lineEnd := 1164
    params := ["state", "lzs", "filterspecs"]
    body := (.seq (.ifElse (.binop .eq (.call "parse_filter_chain_spec" [(.var "state"), (.var "filters"), (.var "filterspecs")]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "lzret" "lzma_raw_decoder" [(.var "lzs"), (.var "filters")]) (.seq (.exprStmt (.call "free_filter_chain" [(.var "filters")])) (.ifElse (.call "catch_lzma_error" [(.var "state"), (.var "lzret")]) (.ret (.unop .neg (.int 1))) (.ret (.int 0)))))) }

def c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (a_lzs : CVal) (a_filterspecs : CVal),
    (((evalBinOp .eq (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_fn [a_state, a_lzs, a_filterspecs] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((defaultCEnv "catch_lzma_error" [a_state, (defaultCEnv "lzma_raw_decoder" [a_lzs, .null] (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).2).1] (defaultCEnv "free_filter_chain" [.null] (defaultCEnv "lzma_raw_decoder" [a_lzs, .null] (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).2).2).2).1).truthy = true → (callCFuncRet c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_fn [a_state, a_lzs, a_filterspecs] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((defaultCEnv "catch_lzma_error" [a_state, (defaultCEnv "lzma_raw_decoder" [a_lzs, .null] (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).2).1] (defaultCEnv "free_filter_chain" [.null] (defaultCEnv "lzma_raw_decoder" [a_lzs, .null] (defaultCEnv "parse_filter_chain_spec" [a_state, .null, a_filterspecs] h).2).2).2).1).truthy = false → (callCFuncRet c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_fn [a_state, a_lzs, a_filterspecs] h = (.int 0)))

theorem c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_thm : c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_spec := by unfold c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_spec c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:1135-1160` (`faulthandler_suppress_crash_report`). -/
def c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_fn : CFunc :=
  { name := "faulthandler_suppress_crash_report"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1135
    lineEnd := 1160
    params := []
    body := (.ifElse (.binop .eq (.call "getrlimit" [(.var "RLIMIT_CORE"), (.unop .addr (.var "rl"))]) (.int 0)) (.seq (.assignField (.var "rl") "rlim_cur" (.int 0)) (.exprStmt (.call "setrlimit" [(.var "RLIMIT_CORE"), (.unop .addr (.var "rl"))]))) .nop) }

def c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "getrlimit" [.null, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_fn [] h).fields = ((defaultCEnv "setrlimit" [.null, (evalUnOp .addr .null)] (match .null with | CVal.ptr o => (defaultCEnv "getrlimit" [.null, (evalUnOp .addr .null)] h).2.setField o "rlim_cur" (.int 0) | _ => (defaultCEnv "getrlimit" [.null, (evalUnOp .addr .null)] h).2)).2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_fn [] h).exc = ((defaultCEnv "setrlimit" [.null, (evalUnOp .addr .null)] (match .null with | CVal.ptr o => (defaultCEnv "getrlimit" [.null, (evalUnOp .addr .null)] h).2.setField o "rlim_cur" (.int 0) | _ => (defaultCEnv "getrlimit" [.null, (evalUnOp .addr .null)] h).2)).2).exc)) ∧
    (((evalBinOp .eq (defaultCEnv "getrlimit" [.null, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_fn [] h).fields = ((defaultCEnv "getrlimit" [.null, (evalUnOp .addr .null)] h).2).fields ∧ (callCFuncHeap c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_fn [] h).exc = ((defaultCEnv "getrlimit" [.null, (evalUnOp .addr .null)] h).2).exc))

theorem c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_thm : c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_spec := by unfold c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_spec c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:1164-1184` (`faulthandler_raise_sigsegv`). -/
def c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_fn : CFunc :=
  { name := "faulthandler_raise_sigsegv"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1164
    lineEnd := 1184
    params := []
    body := (.seq (.exprStmt (.call "faulthandler_suppress_crash_report" [])) (.exprStmt (.call "raise" [(.int 11)]))) }

def c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_spec : Prop :=
  ∀ (h : CHeap),
    (callCFuncHeap c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_fn [] h).fields = ((defaultCEnv "raise" [(.int 11)] (defaultCEnv "faulthandler_suppress_crash_report" [] h).2).2).fields ∧
    (callCFuncHeap c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_fn [] h).exc = ((defaultCEnv "raise" [(.int 11)] (defaultCEnv "faulthandler_suppress_crash_report" [] h).2).2).exc

theorem c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_thm : c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_spec := by unfold c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_spec c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:1197-1208` (`faulthandler__sigsegv_impl`). -/
def c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_fn : CFunc :=
  { name := "faulthandler__sigsegv_impl"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1197
    lineEnd := 1208
    params := ["module", "release_gil"]
    body := (.seq (.ifElse (.var "release_gil") (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "faulthandler_raise_sigsegv" [])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.exprStmt (.call "faulthandler_raise_sigsegv" []))) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_release_gil : CVal),
    ((a_release_gil).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_fn [a_module, a_release_gil] h = (evalUnOp .addr (.opaque "Py_None" [])))) ∧
    ((a_release_gil).truthy = false → (callCFuncRet c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_fn [a_module, a_release_gil] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_thm : c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_spec := by unfold c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_spec c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:1211-1214` (`faulthandler_fatal_error_thread`). -/
def c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_fn : CFunc :=
  { name := "faulthandler_fatal_error_thread"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1211
    lineEnd := 1214
    params := ["plock"]
    body := (.exprStmt (.call "_Py_FatalErrorFunc" [(.str "__func__"), (.str "in new thread")])) }

def c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_spec : Prop :=
  ∀ (h : CHeap) (a_plock : CVal),
    (callCFuncHeap c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_fn [a_plock] h).fields = ((defaultCEnv "_Py_FatalErrorFunc" [(.str "__func__"), (.str "in new thread")] h).2).fields ∧
    (callCFuncHeap c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_fn [a_plock] h).exc = ((defaultCEnv "_Py_FatalErrorFunc" [(.str "__func__"), (.str "in new thread")] h).2).exc

theorem c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_thm : c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_spec := by unfold c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_spec c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:1262-1268` (`faulthandler__sigfpe_impl`). -/
def c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_fn : CFunc :=
  { name := "faulthandler__sigfpe_impl"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1262
    lineEnd := 1268
    params := ["module"]
    body := (.seq (.exprStmt (.call "faulthandler_suppress_crash_report" [])) (.seq (.exprStmt (.call "raise" [(.int 8)])) (.exprStmt (.call "__builtin_unreachable" [])))) }

def c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_fn [a_module] h).fields = ((defaultCEnv "__builtin_unreachable" [] (defaultCEnv "raise" [(.int 8)] (defaultCEnv "faulthandler_suppress_crash_report" [] h).2).2).2).fields ∧
    (callCFuncHeap c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_fn [a_module] h).exc = ((defaultCEnv "__builtin_unreachable" [] (defaultCEnv "raise" [(.int 8)] (defaultCEnv "faulthandler_suppress_crash_report" [] h).2).2).2).exc

theorem c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_thm : c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_spec := by unfold c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_spec c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:1278-1284` (`faulthandler__sigabrt_impl`). -/
def c_Modules_faulthandler_c_faulthandler__sigabrt_impl_L1278_fn : CFunc :=
  { name := "faulthandler__sigabrt_impl"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1278
    lineEnd := 1284
    params := ["module"]
    body := (.seq (.exprStmt (.call "faulthandler_suppress_crash_report" [])) (.seq (.exprStmt (.call "abort" [])) (.ret (.unop .addr (.opaque "Py_None" []))))) }

def c_Modules_faulthandler_c_faulthandler__sigabrt_impl_L1278_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_faulthandler_c_faulthandler__sigabrt_impl_L1278_fn [a_module] h = (evalUnOp .addr (.opaque "Py_None" []))

theorem c_Modules_faulthandler_c_faulthandler__sigabrt_impl_L1278_thm : c_Modules_faulthandler_c_faulthandler__sigabrt_impl_L1278_spec := by unfold c_Modules_faulthandler_c_faulthandler__sigabrt_impl_L1278_spec c_Modules_faulthandler_c_faulthandler__sigabrt_impl_L1278_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:1403-1431` (`PyExec_faulthandler`). -/
def c_Modules_faulthandler_c_PyExec_faulthandler_L1403_fn : CFunc :=
  { name := "PyExec_faulthandler"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1403
    lineEnd := 1431
    params := ["module"]
    body := (.ret (.int 0)) }

def c_Modules_faulthandler_c_PyExec_faulthandler_L1403_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules_faulthandler_c_PyExec_faulthandler_L1403_fn [a_module] h = (.int 0)

theorem c_Modules_faulthandler_c_PyExec_faulthandler_L1403_thm : c_Modules_faulthandler_c_PyExec_faulthandler_L1403_spec := by unfold c_Modules_faulthandler_c_PyExec_faulthandler_L1403_spec c_Modules_faulthandler_c_PyExec_faulthandler_L1403_fn; c_wp

/-- Mirror of `Modules/faulthandler.c:1457-1472` (`faulthandler_init_enable`). -/
def c_Modules_faulthandler_c_faulthandler_init_enable_L1457_fn : CFunc :=
  { name := "faulthandler_init_enable"
    pyFile := "Modules/faulthandler.c"
    lineStart := 1457
    lineEnd := 1472
    params := []
    body := (.seq (.callAssign "enable" "PyImport_ImportModuleAttrString" [(.str "faulthandler"), (.str "enable")]) (.seq (.ifElse (.binop .eq (.var "enable") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "res" "PyObject_CallNoArgs" [(.var "enable")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "enable")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.int 0)))))))) }

def c_Modules_faulthandler_c_faulthandler_init_enable_L1457_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "faulthandler"), (.str "enable")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_init_enable_L1457_fn [] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "faulthandler"), (.str "enable")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallNoArgs" [(defaultCEnv "PyImport_ImportModuleAttrString" [(.str "faulthandler"), (.str "enable")] h).1] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "faulthandler"), (.str "enable")] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_faulthandler_c_faulthandler_init_enable_L1457_fn [] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "faulthandler"), (.str "enable")] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_CallNoArgs" [(defaultCEnv "PyImport_ImportModuleAttrString" [(.str "faulthandler"), (.str "enable")] h).1] (defaultCEnv "PyImport_ImportModuleAttrString" [(.str "faulthandler"), (.str "enable")] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_faulthandler_c_faulthandler_init_enable_L1457_fn [] h = (.int 0)))

theorem c_Modules_faulthandler_c_faulthandler_init_enable_L1457_thm : c_Modules_faulthandler_c_faulthandler_init_enable_L1457_spec := by unfold c_Modules_faulthandler_c_faulthandler_init_enable_L1457_spec c_Modules_faulthandler_c_faulthandler_init_enable_L1457_fn; c_wp

/-- Mirror of `Objects/call.c:14-21` (`null_error`). -/
def c_Objects_call_c_null_error_L14_fn : CFunc :=
  { name := "null_error"
    pyFile := "Objects/call.c"
    lineStart := 14
    lineEnd := 21
    params := ["tstate"]
    body := (.seq (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_SystemError"), (.str "null argument to internal routine")])) .nop) (.ret (.int 0))) }

def c_Objects_call_c_null_error_L14_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal),
    (((evalUnOp .not (defaultCEnv "_PyErr_Occurred" [a_tstate] h).1)).truthy = true → (callCFuncRet c_Objects_call_c_null_error_L14_fn [a_tstate] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "_PyErr_Occurred" [a_tstate] h).1)).truthy = false → (callCFuncRet c_Objects_call_c_null_error_L14_fn [a_tstate] h = (.int 0)))

theorem c_Objects_call_c_null_error_L14_thm : c_Objects_call_c_null_error_L14_spec := by unfold c_Objects_call_c_null_error_L14_spec c_Objects_call_c_null_error_L14_fn; c_wp

/-- Mirror of `Objects/call.c:75-95` (`_Py_CheckSlotResult`). -/
def c_Objects_call_c__Py_CheckSlotResult_L75_fn : CFunc :=
  { name := "_Py_CheckSlotResult"
    pyFile := "Objects/call.c"
    lineStart := 75
    lineEnd := 95
    params := ["obj", "slot_name", "success"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.unop .not (.var "success")) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_Py_FatalErrorFormat" [(.str "__func__"), (.str "Slot %s of type %s failed without setting an exception"), (.var "slot_name"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) .nop) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.exprStmt (.call "_Py_FatalErrorFormat" [(.str "__func__"), (.str "Slot %s of type %s succeeded with an exception set"), (.var "slot_name"), (.field (.call "_Py_TYPE_impl" [(.var "obj")]) "tp_name")])) .nop)) (.ret (.int 1)))) }

def c_Objects_call_c__Py_CheckSlotResult_L75_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_slot_name : CVal) (a_success : CVal),
    (((evalUnOp .not a_success)).truthy = true → ((evalUnOp .not (defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)).truthy = true → (callCFuncRet c_Objects_call_c__Py_CheckSlotResult_L75_fn [a_obj, a_slot_name, a_success] h = (.int 1))) ∧
    (((evalUnOp .not a_success)).truthy = true → ((evalUnOp .not (defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)).truthy = false → (callCFuncRet c_Objects_call_c__Py_CheckSlotResult_L75_fn [a_obj, a_slot_name, a_success] h = (.int 1))) ∧
    (((evalUnOp .not a_success)).truthy = false → ((defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1).truthy = true → (callCFuncRet c_Objects_call_c__Py_CheckSlotResult_L75_fn [a_obj, a_slot_name, a_success] h = (.int 1))) ∧
    (((evalUnOp .not a_success)).truthy = false → ((defaultCEnv "_PyErr_Occurred" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1).truthy = false → (callCFuncRet c_Objects_call_c__Py_CheckSlotResult_L75_fn [a_obj, a_slot_name, a_success] h = (.int 1)))

theorem c_Objects_call_c__Py_CheckSlotResult_L75_thm : c_Objects_call_c__Py_CheckSlotResult_L75_spec := by unfold c_Objects_call_c__Py_CheckSlotResult_L75_spec c_Objects_call_c__Py_CheckSlotResult_L75_fn; c_wp

/-- Mirror of `Objects/call.c:102-107` (`PyObject_CallNoArgs`). -/
def c_Objects_call_c_PyObject_CallNoArgs_L102_fn : CFunc :=
  { name := "PyObject_CallNoArgs"
    pyFile := "Objects/call.c"
    lineStart := 102
    lineEnd := 107
    params := ["func"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "func"), (.int 0), (.int 0), (.int 0)]))) }

def c_Objects_call_c_PyObject_CallNoArgs_L102_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal),
    callCFuncRet c_Objects_call_c_PyObject_CallNoArgs_L102_fn [a_func] h = (defaultCEnv "_PyObject_VectorcallTstate" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_func, (.int 0), (.int 0), (.int 0)] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Objects_call_c_PyObject_CallNoArgs_L102_thm : c_Objects_call_c_PyObject_CallNoArgs_L102_spec := by unfold c_Objects_call_c_PyObject_CallNoArgs_L102_spec c_Objects_call_c_PyObject_CallNoArgs_L102_fn; c_wp

/-- Mirror of `Objects/call.c:155-160` (`PyObject_VectorcallDict`). -/
def c_Objects_call_c_PyObject_VectorcallDict_L155_fn : CFunc :=
  { name := "PyObject_VectorcallDict"
    pyFile := "Objects/call.c"
    lineStart := 155
    lineEnd := 160
    params := ["callable", "args", "nargsf", "kwargs"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyObject_VectorcallDictTstate" [(.var "tstate"), (.var "callable"), (.var "args"), (.var "nargsf"), (.var "kwargs")]))) }

def c_Objects_call_c_PyObject_VectorcallDict_L155_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_args : CVal) (a_nargsf : CVal) (a_kwargs : CVal),
    callCFuncRet c_Objects_call_c_PyObject_VectorcallDict_L155_fn [a_callable, a_args, a_nargsf, a_kwargs] h = (defaultCEnv "_PyObject_VectorcallDictTstate" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_callable, a_args, a_nargsf, a_kwargs] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Objects_call_c_PyObject_VectorcallDict_L155_thm : c_Objects_call_c_PyObject_VectorcallDict_L155_spec := by unfold c_Objects_call_c_PyObject_VectorcallDict_L155_spec c_Objects_call_c_PyObject_VectorcallDict_L155_fn; c_wp

/-- Mirror of `Objects/call.c:257-260` (`PyVectorcall_Function`). -/
def c_Objects_call_c_PyVectorcall_Function_L257_fn : CFunc :=
  { name := "PyVectorcall_Function"
    pyFile := "Objects/call.c"
    lineStart := 257
    lineEnd := 260
    params := ["callable"]
    body := (.ret (.call "_PyVectorcall_FunctionInline" [(.var "callable")])) }

def c_Objects_call_c_PyVectorcall_Function_L257_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal),
    callCFuncRet c_Objects_call_c_PyVectorcall_Function_L257_fn [a_callable] h = (defaultCEnv "_PyVectorcall_FunctionInline" [a_callable] h).1

theorem c_Objects_call_c_PyVectorcall_Function_L257_thm : c_Objects_call_c_PyVectorcall_Function_L257_spec := by unfold c_Objects_call_c_PyVectorcall_Function_L257_spec c_Objects_call_c_PyVectorcall_Function_L257_fn; c_wp

/-- Mirror of `Objects/call.c:323-329` (`PyObject_Vectorcall`). -/
def c_Objects_call_c_PyObject_Vectorcall_L323_fn : CFunc :=
  { name := "PyObject_Vectorcall"
    pyFile := "Objects/call.c"
    lineStart := 323
    lineEnd := 329
    params := ["callable", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "callable"), (.var "args"), (.var "nargsf"), (.var "kwnames")]))) }

def c_Objects_call_c_PyObject_Vectorcall_L323_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_args : CVal) (a_nargsf : CVal) (a_kwnames : CVal),
    callCFuncRet c_Objects_call_c_PyObject_Vectorcall_L323_fn [a_callable, a_args, a_nargsf, a_kwnames] h = (defaultCEnv "_PyObject_VectorcallTstate" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_callable, a_args, a_nargsf, a_kwnames] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Objects_call_c_PyObject_Vectorcall_L323_thm : c_Objects_call_c_PyObject_Vectorcall_L323_spec := by unfold c_Objects_call_c_PyObject_Vectorcall_L323_spec c_Objects_call_c_PyObject_Vectorcall_L323_fn; c_wp

/-- Mirror of `Objects/call.c:370-374` (`PyObject_Call`). -/
def c_Objects_call_c_PyObject_Call_L370_fn : CFunc :=
  { name := "PyObject_Call"
    pyFile := "Objects/call.c"
    lineStart := 370
    lineEnd := 374
    params := ["callable", "args", "kwargs"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ret (.call "_PyObject_Call" [(.var "tstate"), (.var "callable"), (.var "args"), (.var "kwargs")]))) }

def c_Objects_call_c_PyObject_Call_L370_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_args : CVal) (a_kwargs : CVal),
    callCFuncRet c_Objects_call_c_PyObject_Call_L370_fn [a_callable, a_args, a_kwargs] h = (defaultCEnv "_PyObject_Call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_callable, a_args, a_kwargs] (defaultCEnv "_PyThreadState_GET" [] h).2).1

theorem c_Objects_call_c_PyObject_Call_L370_thm : c_Objects_call_c_PyObject_Call_L370_spec := by unfold c_Objects_call_c_PyObject_Call_L370_spec c_Objects_call_c_PyObject_Call_L370_fn; c_wp

/-- Mirror of `Objects/call.c:378-382` (`PyCFunction_Call`). -/
def c_Objects_call_c_PyCFunction_Call_L378_fn : CFunc :=
  { name := "PyCFunction_Call"
    pyFile := "Objects/call.c"
    lineStart := 378
    lineEnd := 382
    params := ["callable", "args", "kwargs"]
    body := (.ret (.call "PyObject_Call" [(.var "callable"), (.var "args"), (.var "kwargs")])) }

def c_Objects_call_c_PyCFunction_Call_L378_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_args : CVal) (a_kwargs : CVal),
    callCFuncRet c_Objects_call_c_PyCFunction_Call_L378_fn [a_callable, a_args, a_kwargs] h = (defaultCEnv "PyObject_Call" [a_callable, a_args, a_kwargs] h).1

theorem c_Objects_call_c_PyCFunction_Call_L378_thm : c_Objects_call_c_PyCFunction_Call_L378_spec := by unfold c_Objects_call_c_PyCFunction_Call_L378_spec c_Objects_call_c_PyCFunction_Call_L378_fn; c_wp

/-- Mirror of `Objects/call.c:386-396` (`PyObject_CallOneArg`). -/
def c_Objects_call_c_PyObject_CallOneArg_L386_fn : CFunc :=
  { name := "PyObject_CallOneArg"
    pyFile := "Objects/call.c"
    lineStart := 386
    lineEnd := 396
    params := ["func", "arg"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "args" (.binop .add (.var "_args") (.int 1))) (.seq (.assignIndex (.var "args") (.int 0) (.var "arg")) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "nargsf" (.binop .bor (.int 1) (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.ret (.call "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "func"), (.var "args"), (.var "nargsf"), (.int 0)]))))))) }

def c_Objects_call_c_PyObject_CallOneArg_L386_spec : Prop :=
  ∀ (h : CHeap) (a_func : CVal) (a_arg : CVal),
    callCFuncRet c_Objects_call_c_PyObject_CallOneArg_L386_fn [a_func, a_arg] h = (defaultCEnv "_PyObject_VectorcallTstate" [(defaultCEnv "_PyThreadState_GET" [] (match (evalBinOp .add .null (.int 1)), (.int 0) with | CVal.ptr o, CVal.int i => h.setArr o i a_arg | _, _ => h)).1, a_func, (evalBinOp .add .null (.int 1)), (evalBinOp .bor (.int 1) (evalBinOp .shl (.int 1) (evalBinOp .sub (evalBinOp .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1)))), (.int 0)] (defaultCEnv "_PyThreadState_GET" [] (match (evalBinOp .add .null (.int 1)), (.int 0) with | CVal.ptr o, CVal.int i => h.setArr o i a_arg | _, _ => h)).2).1

theorem c_Objects_call_c_PyObject_CallOneArg_L386_thm : c_Objects_call_c_PyObject_CallOneArg_L386_spec := by unfold c_Objects_call_c_PyObject_CallOneArg_L386_spec c_Objects_call_c_PyObject_CallOneArg_L386_fn; c_wp

/-- Mirror of `Objects/call.c:460-473` (`PyObject_CallObject`). -/
def c_Objects_call_c_PyObject_CallObject_L460_fn : CFunc :=
  { name := "PyObject_CallObject"
    pyFile := "Objects/call.c"
    lineStart := 460
    lineEnd := 473
    params := ["callable", "args"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret (.call "_PyObject_CallNoArgsTstate" [(.var "tstate"), (.var "callable")])) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.exprStmt (.call "_PyErr_SetString" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "argument list must be a tuple")])) (.ret (.int 0))) .nop) (.ret (.call "_PyObject_Call" [(.var "tstate"), (.var "callable"), (.var "args"), (.int 0)])))))) }

def c_Objects_call_c_PyObject_CallObject_L460_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_args : CVal),
    (((evalBinOp .eq a_args (.int 0))).truthy = true → (callCFuncRet c_Objects_call_c_PyObject_CallObject_L460_fn [a_callable, a_args] h = (defaultCEnv "_PyObject_CallNoArgsTstate" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_callable] (defaultCEnv "_PyThreadState_GET" [] h).2).1)) ∧
    (((evalBinOp .eq a_args (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_args] (defaultCEnv "_PyThreadState_GET" [] h).2).1, (evalBinOp .shl (.int 1) (.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_args] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1)).truthy = true → (callCFuncRet c_Objects_call_c_PyObject_CallObject_L460_fn [a_callable, a_args] h = (.int 0))) ∧
    (((evalBinOp .eq a_args (.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_args] (defaultCEnv "_PyThreadState_GET" [] h).2).1, (evalBinOp .shl (.int 1) (.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_args] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1)).truthy = false → (callCFuncRet c_Objects_call_c_PyObject_CallObject_L460_fn [a_callable, a_args] h = (defaultCEnv "_PyObject_Call" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_callable, a_args, (.int 0)] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_args] (defaultCEnv "_PyThreadState_GET" [] h).2).1, (evalBinOp .shl (.int 1) (.int 26))] (defaultCEnv "_Py_TYPE_impl" [a_args] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1))

theorem c_Objects_call_c_PyObject_CallObject_L460_thm : c_Objects_call_c_PyObject_CallObject_L460_spec := by unfold c_Objects_call_c_PyObject_CallObject_L460_spec c_Objects_call_c_PyObject_CallObject_L460_fn; c_wp

/-- Mirror of `Objects/call.c:567-578` (`PyObject_CallFunction`). -/
def c_Objects_call_c_PyObject_CallFunction_L567_fn : CFunc :=
  { name := "PyObject_CallFunction"
    pyFile := "Objects/call.c"
    lineStart := 567
    lineEnd := 578
    params := ["callable", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "result" "_PyObject_CallFunctionVa" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "result")))))) }

def c_Objects_call_c_PyObject_CallFunction_L567_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_format : CVal),
    callCFuncRet c_Objects_call_c_PyObject_CallFunction_L567_fn [a_callable, a_format] h = (defaultCEnv "_PyObject_CallFunctionVa" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_callable, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1

theorem c_Objects_call_c_PyObject_CallFunction_L567_thm : c_Objects_call_c_PyObject_CallFunction_L567_spec := by unfold c_Objects_call_c_PyObject_CallFunction_L567_spec c_Objects_call_c_PyObject_CallFunction_L567_fn; c_wp

/-- Mirror of `Objects/call.c:583-595` (`PyEval_CallFunction`). -/
def c_Objects_call_c_PyEval_CallFunction_L583_fn : CFunc :=
  { name := "PyEval_CallFunction"
    pyFile := "Objects/call.c"
    lineStart := 583
    lineEnd := 595
    params := ["callable", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "result" "_PyObject_CallFunctionVa" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "result")))))) }

def c_Objects_call_c_PyEval_CallFunction_L583_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_format : CVal),
    callCFuncRet c_Objects_call_c_PyEval_CallFunction_L583_fn [a_callable, a_format] h = (defaultCEnv "_PyObject_CallFunctionVa" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_callable, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1

theorem c_Objects_call_c_PyEval_CallFunction_L583_thm : c_Objects_call_c_PyEval_CallFunction_L583_spec := by unfold c_Objects_call_c_PyEval_CallFunction_L583_spec c_Objects_call_c_PyEval_CallFunction_L583_fn; c_wp

/-- Mirror of `Objects/call.c:602-612` (`_PyObject_CallFunction_SizeT`). -/
def c_Objects_call_c__PyObject_CallFunction_SizeT_L602_fn : CFunc :=
  { name := "_PyObject_CallFunction_SizeT"
    pyFile := "Objects/call.c"
    lineStart := 602
    lineEnd := 612
    params := ["callable", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "result" "_PyObject_CallFunctionVa" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "result")))))) }

def c_Objects_call_c__PyObject_CallFunction_SizeT_L602_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal) (a_format : CVal),
    callCFuncRet c_Objects_call_c__PyObject_CallFunction_SizeT_L602_fn [a_callable, a_format] h = (defaultCEnv "_PyObject_CallFunctionVa" [(defaultCEnv "_PyThreadState_GET" [] h).1, a_callable, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1

theorem c_Objects_call_c__PyObject_CallFunction_SizeT_L602_thm : c_Objects_call_c__PyObject_CallFunction_SizeT_L602_spec := by unfold c_Objects_call_c__PyObject_CallFunction_SizeT_L602_spec c_Objects_call_c__PyObject_CallFunction_SizeT_L602_fn; c_wp

/-- Mirror of `Objects/call.c:616-627` (`callmethod`). -/
def c_Objects_call_c_callmethod_L616_fn : CFunc :=
  { name := "callmethod"
    pyFile := "Objects/call.c"
    lineStart := 616
    lineEnd := 627
    params := ["tstate", "callable", "format", "va"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.unop .not (.call "PyCallable_Check" [(.var "callable")])) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "attribute of type '%.200s' is not callable"), (.field (.call "_Py_TYPE_impl" [(.var "callable")]) "tp_name")])) (.ret (.int 0))) .nop) (.ret (.call "_PyObject_CallFunctionVa" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")])))) }

def c_Objects_call_c_callmethod_L616_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_callable : CVal) (a_format : CVal) (a_va : CVal),
    (((evalUnOp .not (defaultCEnv "PyCallable_Check" [a_callable] h).1)).truthy = true → (callCFuncRet c_Objects_call_c_callmethod_L616_fn [a_tstate, a_callable, a_format, a_va] h = (.int 0))) ∧
    (((evalUnOp .not (defaultCEnv "PyCallable_Check" [a_callable] h).1)).truthy = false → (callCFuncRet c_Objects_call_c_callmethod_L616_fn [a_tstate, a_callable, a_format, a_va] h = (defaultCEnv "_PyObject_CallFunctionVa" [a_tstate, a_callable, a_format, a_va] (defaultCEnv "PyCallable_Check" [a_callable] h).2).1))

theorem c_Objects_call_c_callmethod_L616_thm : c_Objects_call_c_callmethod_L616_spec := by unfold c_Objects_call_c_callmethod_L616_spec c_Objects_call_c_callmethod_L616_fn; c_wp

/-- Mirror of `Objects/call.c:630-650` (`PyObject_CallMethod`). -/
def c_Objects_call_c_PyObject_CallMethod_L630_fn : CFunc :=
  { name := "PyObject_CallMethod"
    pyFile := "Objects/call.c"
    lineStart := 630
    lineEnd := 650
    params := ["obj", "name", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "name") (.int 0))) (.ret (.call "null_error" [(.var "tstate")])) .nop) (.seq (.callAssign "callable" "PyObject_GetAttrString" [(.var "obj"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "callable") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "callmethod" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "callable")])) (.ret (.var "retval")))))))))) }

def c_Objects_call_c_PyObject_CallMethod_L630_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_format : CVal),
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = true → (callCFuncRet c_Objects_call_c_PyObject_CallMethod_L630_fn [a_obj, a_name, a_format] h = (defaultCEnv "null_error" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_call_c_PyObject_CallMethod_L630_fn [a_obj, a_name, a_format] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_call_c_PyObject_CallMethod_L630_fn [a_obj, a_name, a_format] h = (defaultCEnv "callmethod" [(defaultCEnv "_PyThreadState_GET" [] h).1, (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1))

theorem c_Objects_call_c_PyObject_CallMethod_L630_thm : c_Objects_call_c_PyObject_CallMethod_L630_spec := by unfold c_Objects_call_c_PyObject_CallMethod_L630_spec c_Objects_call_c_PyObject_CallMethod_L630_fn; c_wp

/-- Mirror of `Objects/call.c:655-675` (`PyEval_CallMethod`). -/
def c_Objects_call_c_PyEval_CallMethod_L655_fn : CFunc :=
  { name := "PyEval_CallMethod"
    pyFile := "Objects/call.c"
    lineStart := 655
    lineEnd := 675
    params := ["obj", "name", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "name") (.int 0))) (.ret (.call "null_error" [(.var "tstate")])) .nop) (.seq (.callAssign "callable" "PyObject_GetAttrString" [(.var "obj"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "callable") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "callmethod" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "callable")])) (.ret (.var "retval")))))))))) }

def c_Objects_call_c_PyEval_CallMethod_L655_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_format : CVal),
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = true → (callCFuncRet c_Objects_call_c_PyEval_CallMethod_L655_fn [a_obj, a_name, a_format] h = (defaultCEnv "null_error" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_call_c_PyEval_CallMethod_L655_fn [a_obj, a_name, a_format] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_call_c_PyEval_CallMethod_L655_fn [a_obj, a_name, a_format] h = (defaultCEnv "callmethod" [(defaultCEnv "_PyThreadState_GET" [] h).1, (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1))

theorem c_Objects_call_c_PyEval_CallMethod_L655_thm : c_Objects_call_c_PyEval_CallMethod_L655_spec := by unfold c_Objects_call_c_PyEval_CallMethod_L655_spec c_Objects_call_c_PyEval_CallMethod_L655_fn; c_wp

/-- Mirror of `Objects/call.c:679-699` (`_PyObject_CallMethod`). -/
def c_Objects_call_c__PyObject_CallMethod_L679_fn : CFunc :=
  { name := "_PyObject_CallMethod"
    pyFile := "Objects/call.c"
    lineStart := 679
    lineEnd := 699
    params := ["obj", "name", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "name") (.int 0))) (.ret (.call "null_error" [(.var "tstate")])) .nop) (.seq (.callAssign "callable" "PyObject_GetAttr" [(.var "obj"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "callable") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "callmethod" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "callable")])) (.ret (.var "retval")))))))))) }

def c_Objects_call_c__PyObject_CallMethod_L679_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_format : CVal),
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_CallMethod_L679_fn [a_obj, a_name, a_format] h = (defaultCEnv "null_error" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttr" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_CallMethod_L679_fn [a_obj, a_name, a_format] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttr" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_call_c__PyObject_CallMethod_L679_fn [a_obj, a_name, a_format] h = (defaultCEnv "callmethod" [(defaultCEnv "_PyThreadState_GET" [] h).1, (defaultCEnv "PyObject_GetAttr" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] (defaultCEnv "PyObject_GetAttr" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1))

theorem c_Objects_call_c__PyObject_CallMethod_L679_thm : c_Objects_call_c__PyObject_CallMethod_L679_spec := by unfold c_Objects_call_c__PyObject_CallMethod_L679_spec c_Objects_call_c__PyObject_CallMethod_L679_fn; c_wp

/-- Mirror of `Objects/call.c:703-726` (`_PyObject_CallMethodId`). -/
def c_Objects_call_c__PyObject_CallMethodId_L703_fn : CFunc :=
  { name := "_PyObject_CallMethodId"
    pyFile := "Objects/call.c"
    lineStart := 703
    lineEnd := 726
    params := ["obj", "name", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "name") (.int 0))) (.ret (.call "null_error" [(.var "tstate")])) .nop) (.seq (.callAssign "callable" "_PyObject_GetAttrId" [(.var "obj"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "callable") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "callmethod" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "callable")])) (.ret (.var "retval")))))))))) }

def c_Objects_call_c__PyObject_CallMethodId_L703_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_format : CVal),
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_CallMethodId_L703_fn [a_obj, a_name, a_format] h = (defaultCEnv "null_error" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyObject_GetAttrId" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_CallMethodId_L703_fn [a_obj, a_name, a_format] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "_PyObject_GetAttrId" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_call_c__PyObject_CallMethodId_L703_fn [a_obj, a_name, a_format] h = (defaultCEnv "callmethod" [(defaultCEnv "_PyThreadState_GET" [] h).1, (defaultCEnv "_PyObject_GetAttrId" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] (defaultCEnv "_PyObject_GetAttrId" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1))

theorem c_Objects_call_c__PyObject_CallMethodId_L703_thm : c_Objects_call_c__PyObject_CallMethodId_L703_spec := by unfold c_Objects_call_c__PyObject_CallMethodId_L703_spec c_Objects_call_c__PyObject_CallMethodId_L703_fn; c_wp

/-- Mirror of `Objects/call.c:729-738` (`_PyObject_CallMethodFormat`). -/
def c_Objects_call_c__PyObject_CallMethodFormat_L729_fn : CFunc :=
  { name := "_PyObject_CallMethodFormat"
    pyFile := "Objects/call.c"
    lineStart := 729
    lineEnd := 738
    params := ["tstate", "callable", "format"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "callmethod" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.ret (.var "retval")))))) }

def c_Objects_call_c__PyObject_CallMethodFormat_L729_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_callable : CVal) (a_format : CVal),
    callCFuncRet c_Objects_call_c__PyObject_CallMethodFormat_L729_fn [a_tstate, a_callable, a_format] h = (defaultCEnv "callmethod" [a_tstate, a_callable, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] h).2).1

theorem c_Objects_call_c__PyObject_CallMethodFormat_L729_thm : c_Objects_call_c__PyObject_CallMethodFormat_L729_spec := by unfold c_Objects_call_c__PyObject_CallMethodFormat_L729_spec c_Objects_call_c__PyObject_CallMethodFormat_L729_fn; c_wp

/-- Mirror of `Objects/call.c:744-764` (`_PyObject_CallMethod_SizeT`). -/
def c_Objects_call_c__PyObject_CallMethod_SizeT_L744_fn : CFunc :=
  { name := "_PyObject_CallMethod_SizeT"
    pyFile := "Objects/call.c"
    lineStart := 744
    lineEnd := 764
    params := ["obj", "name", "format"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.ifElse (.binop .or (.binop .eq (.var "obj") (.int 0)) (.binop .eq (.var "name") (.int 0))) (.ret (.call "null_error" [(.var "tstate")])) .nop) (.seq (.callAssign "callable" "PyObject_GetAttrString" [(.var "obj"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "callable") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "va"), (.var "format")])) (.seq (.callAssign "retval" "callmethod" [(.var "tstate"), (.var "callable"), (.var "format"), (.var "va")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "va")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "callable")])) (.ret (.var "retval")))))))))) }

def c_Objects_call_c__PyObject_CallMethod_SizeT_L744_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_name : CVal) (a_format : CVal),
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_CallMethod_SizeT_L744_fn [a_obj, a_name, a_format] h = (defaultCEnv "null_error" [(defaultCEnv "_PyThreadState_GET" [] h).1] (defaultCEnv "_PyThreadState_GET" [] h).2).1)) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_call_c__PyObject_CallMethod_SizeT_L744_fn [a_obj, a_name, a_format] h = (.int 0))) ∧
    (((evalBinOp .or (evalBinOp .eq a_obj (.int 0)) (evalBinOp .eq a_name (.int 0)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_call_c__PyObject_CallMethod_SizeT_L744_fn [a_obj, a_name, a_format] h = (defaultCEnv "callmethod" [(defaultCEnv "_PyThreadState_GET" [] h).1, (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).1, a_format, .null] (defaultCEnv "__builtin_va_start" [.null, a_format] (defaultCEnv "PyObject_GetAttrString" [a_obj, a_name] (defaultCEnv "_PyThreadState_GET" [] h).2).2).2).1))

theorem c_Objects_call_c__PyObject_CallMethod_SizeT_L744_thm : c_Objects_call_c__PyObject_CallMethod_SizeT_L744_spec := by unfold c_Objects_call_c__PyObject_CallMethod_SizeT_L744_spec c_Objects_call_c__PyObject_CallMethod_SizeT_L744_fn; c_wp

/-- Mirror of `Objects/call.c:970-981` (`PyObject_CallFunctionObjArgs`). -/
def c_Objects_call_c_PyObject_CallFunctionObjArgs_L970_fn : CFunc :=
  { name := "PyObject_CallFunctionObjArgs"
    pyFile := "Objects/call.c"
    lineStart := 970
    lineEnd := 981
    params := ["callable"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.exprStmt (.call "__builtin_va_start" [(.var "vargs"), (.var "callable")])) (.seq (.callAssign "result" "object_vacall" [(.var "tstate"), (.int 0), (.var "callable"), (.var "vargs")]) (.seq (.exprStmt (.call "__builtin_va_end" [(.var "vargs")])) (.ret (.var "result")))))) }

def c_Objects_call_c_PyObject_CallFunctionObjArgs_L970_spec : Prop :=
  ∀ (h : CHeap) (a_callable : CVal),
    callCFuncRet c_Objects_call_c_PyObject_CallFunctionObjArgs_L970_fn [a_callable] h = (defaultCEnv "object_vacall" [(defaultCEnv "_PyThreadState_GET" [] h).1, (.int 0), a_callable, .null] (defaultCEnv "__builtin_va_start" [.null, a_callable] (defaultCEnv "_PyThreadState_GET" [] h).2).2).1

theorem c_Objects_call_c_PyObject_CallFunctionObjArgs_L970_thm : c_Objects_call_c_PyObject_CallFunctionObjArgs_L970_spec := by unfold c_Objects_call_c_PyObject_CallFunctionObjArgs_L970_spec c_Objects_call_c_PyObject_CallFunctionObjArgs_L970_fn; c_wp

/-- Mirror of `Objects/call.c:1096-1100` (`_PyStack_UnpackDict_FreeNoDecRef`). -/
def c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_fn : CFunc :=
  { name := "_PyStack_UnpackDict_FreeNoDecRef"
    pyFile := "Objects/call.c"
    lineStart := 1096
    lineEnd := 1100
    params := ["stack", "kwnames"]
    body := (.seq (.exprStmt (.call "PyMem_Free" [(.binop .sub (.var "stack") (.int 1))])) (.exprStmt (.call "Py_DECREF" [(.var "kwnames")]))) }

def c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_spec : Prop :=
  ∀ (h : CHeap) (a_stack : CVal) (a_kwnames : CVal),
    (callCFuncHeap c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_fn [a_stack, a_kwnames] h).fields = ((defaultCEnv "Py_DECREF" [a_kwnames] (defaultCEnv "PyMem_Free" [(evalBinOp .sub a_stack (.int 1))] h).2).2).fields ∧
    (callCFuncHeap c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_fn [a_stack, a_kwnames] h).exc = ((defaultCEnv "Py_DECREF" [a_kwnames] (defaultCEnv "PyMem_Free" [(evalBinOp .sub a_stack (.int 1))] h).2).2).exc

theorem c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_thm : c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_spec := by unfold c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_spec c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-lzmamodule-c-Compressor-init-raw-L714"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["Compressor_init_raw"]
    statement := "Compressor_init_raw satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_lzmamodule.c:714-735"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_Compressor_init_raw_L714_spec
    thm := some ``c_Modules__lzmamodule_c_Compressor_init_raw_L714_thm },
  { id := "c-wp-Modules-lzmamodule-c-Decompressor-init-raw-L1148"
    pyFile := "Modules/_lzmamodule.c"
    pyFns := ["Decompressor_init_raw"]
    statement := "Decompressor_init_raw satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_lzmamodule.c:1148-1164"
    status := .proven
    prop := ``c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_spec
    thm := some ``c_Modules__lzmamodule_c_Decompressor_init_raw_L1148_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-suppress-crash-report-L1135"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_suppress_crash_report"]
    statement := "faulthandler_suppress_crash_report satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/faulthandler.c:1135-1160"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_suppress_crash_report_L1135_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-raise-sigsegv-L1164"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_raise_sigsegv"]
    statement := "faulthandler_raise_sigsegv satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/faulthandler.c:1164-1184"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_raise_sigsegv_L1164_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-sigsegv-impl-L1197"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler__sigsegv_impl"]
    statement := "faulthandler__sigsegv_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/faulthandler.c:1197-1208"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler__sigsegv_impl_L1197_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-fatal-error-thread-L1211"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_fatal_error_thread"]
    statement := "faulthandler_fatal_error_thread satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/faulthandler.c:1211-1214"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_fatal_error_thread_L1211_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-sigfpe-impl-L1262"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler__sigfpe_impl"]
    statement := "faulthandler__sigfpe_impl satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/faulthandler.c:1262-1268"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler__sigfpe_impl_L1262_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-sigabrt-impl-L1278"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler__sigabrt_impl"]
    statement := "faulthandler__sigabrt_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/faulthandler.c:1278-1284"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler__sigabrt_impl_L1278_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler__sigabrt_impl_L1278_thm },
  { id := "c-wp-Modules-faulthandler-c-PyExec-faulthandler-L1403"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["PyExec_faulthandler"]
    statement := "PyExec_faulthandler satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/faulthandler.c:1403-1431"
    status := .proven
    prop := ``c_Modules_faulthandler_c_PyExec_faulthandler_L1403_spec
    thm := some ``c_Modules_faulthandler_c_PyExec_faulthandler_L1403_thm },
  { id := "c-wp-Modules-faulthandler-c-faulthandler-init-enable-L1457"
    pyFile := "Modules/faulthandler.c"
    pyFns := ["faulthandler_init_enable"]
    statement := "faulthandler_init_enable satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/faulthandler.c:1457-1472"
    status := .proven
    prop := ``c_Modules_faulthandler_c_faulthandler_init_enable_L1457_spec
    thm := some ``c_Modules_faulthandler_c_faulthandler_init_enable_L1457_thm },
  { id := "c-wp-Objects-call-c-null-error-L14"
    pyFile := "Objects/call.c"
    pyFns := ["null_error"]
    statement := "null_error satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/call.c:14-21"
    status := .proven
    prop := ``c_Objects_call_c_null_error_L14_spec
    thm := some ``c_Objects_call_c_null_error_L14_thm },
  { id := "c-wp-Objects-call-c-Py-CheckSlotResult-L75"
    pyFile := "Objects/call.c"
    pyFns := ["_Py_CheckSlotResult"]
    statement := "_Py_CheckSlotResult satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/call.c:75-95"
    status := .proven
    prop := ``c_Objects_call_c__Py_CheckSlotResult_L75_spec
    thm := some ``c_Objects_call_c__Py_CheckSlotResult_L75_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallNoArgs-L102"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_CallNoArgs"]
    statement := "PyObject_CallNoArgs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:102-107"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_CallNoArgs_L102_spec
    thm := some ``c_Objects_call_c_PyObject_CallNoArgs_L102_thm },
  { id := "c-wp-Objects-call-c-PyObject-VectorcallDict-L155"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_VectorcallDict"]
    statement := "PyObject_VectorcallDict satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:155-160"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_VectorcallDict_L155_spec
    thm := some ``c_Objects_call_c_PyObject_VectorcallDict_L155_thm },
  { id := "c-wp-Objects-call-c-PyVectorcall-Function-L257"
    pyFile := "Objects/call.c"
    pyFns := ["PyVectorcall_Function"]
    statement := "PyVectorcall_Function satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:257-260"
    status := .proven
    prop := ``c_Objects_call_c_PyVectorcall_Function_L257_spec
    thm := some ``c_Objects_call_c_PyVectorcall_Function_L257_thm },
  { id := "c-wp-Objects-call-c-PyObject-Vectorcall-L323"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_Vectorcall"]
    statement := "PyObject_Vectorcall satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:323-329"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_Vectorcall_L323_spec
    thm := some ``c_Objects_call_c_PyObject_Vectorcall_L323_thm },
  { id := "c-wp-Objects-call-c-PyObject-Call-L370"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_Call"]
    statement := "PyObject_Call satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:370-374"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_Call_L370_spec
    thm := some ``c_Objects_call_c_PyObject_Call_L370_thm },
  { id := "c-wp-Objects-call-c-PyCFunction-Call-L378"
    pyFile := "Objects/call.c"
    pyFns := ["PyCFunction_Call"]
    statement := "PyCFunction_Call satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:378-382"
    status := .proven
    prop := ``c_Objects_call_c_PyCFunction_Call_L378_spec
    thm := some ``c_Objects_call_c_PyCFunction_Call_L378_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallOneArg-L386"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_CallOneArg"]
    statement := "PyObject_CallOneArg satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:386-396"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_CallOneArg_L386_spec
    thm := some ``c_Objects_call_c_PyObject_CallOneArg_L386_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallObject-L460"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_CallObject"]
    statement := "PyObject_CallObject satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/call.c:460-473"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_CallObject_L460_spec
    thm := some ``c_Objects_call_c_PyObject_CallObject_L460_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallFunction-L567"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_CallFunction"]
    statement := "PyObject_CallFunction satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:567-578"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_CallFunction_L567_spec
    thm := some ``c_Objects_call_c_PyObject_CallFunction_L567_thm },
  { id := "c-wp-Objects-call-c-PyEval-CallFunction-L583"
    pyFile := "Objects/call.c"
    pyFns := ["PyEval_CallFunction"]
    statement := "PyEval_CallFunction satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:583-595"
    status := .proven
    prop := ``c_Objects_call_c_PyEval_CallFunction_L583_spec
    thm := some ``c_Objects_call_c_PyEval_CallFunction_L583_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallFunction-SizeT-L602"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_CallFunction_SizeT"]
    statement := "_PyObject_CallFunction_SizeT satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:602-612"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_CallFunction_SizeT_L602_spec
    thm := some ``c_Objects_call_c__PyObject_CallFunction_SizeT_L602_thm },
  { id := "c-wp-Objects-call-c-callmethod-L616"
    pyFile := "Objects/call.c"
    pyFns := ["callmethod"]
    statement := "callmethod satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/call.c:616-627"
    status := .proven
    prop := ``c_Objects_call_c_callmethod_L616_spec
    thm := some ``c_Objects_call_c_callmethod_L616_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallMethod-L630"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_CallMethod"]
    statement := "PyObject_CallMethod satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/call.c:630-650"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_CallMethod_L630_spec
    thm := some ``c_Objects_call_c_PyObject_CallMethod_L630_thm },
  { id := "c-wp-Objects-call-c-PyEval-CallMethod-L655"
    pyFile := "Objects/call.c"
    pyFns := ["PyEval_CallMethod"]
    statement := "PyEval_CallMethod satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/call.c:655-675"
    status := .proven
    prop := ``c_Objects_call_c_PyEval_CallMethod_L655_spec
    thm := some ``c_Objects_call_c_PyEval_CallMethod_L655_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallMethod-L679"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_CallMethod"]
    statement := "_PyObject_CallMethod satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/call.c:679-699"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_CallMethod_L679_spec
    thm := some ``c_Objects_call_c__PyObject_CallMethod_L679_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallMethodId-L703"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_CallMethodId"]
    statement := "_PyObject_CallMethodId satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/call.c:703-726"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_CallMethodId_L703_spec
    thm := some ``c_Objects_call_c__PyObject_CallMethodId_L703_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallMethodFormat-L729"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_CallMethodFormat"]
    statement := "_PyObject_CallMethodFormat satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:729-738"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_CallMethodFormat_L729_spec
    thm := some ``c_Objects_call_c__PyObject_CallMethodFormat_L729_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallMethod-SizeT-L744"
    pyFile := "Objects/call.c"
    pyFns := ["_PyObject_CallMethod_SizeT"]
    statement := "_PyObject_CallMethod_SizeT satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/call.c:744-764"
    status := .proven
    prop := ``c_Objects_call_c__PyObject_CallMethod_SizeT_L744_spec
    thm := some ``c_Objects_call_c__PyObject_CallMethod_SizeT_L744_thm },
  { id := "c-wp-Objects-call-c-PyObject-CallFunctionObjArgs-L970"
    pyFile := "Objects/call.c"
    pyFns := ["PyObject_CallFunctionObjArgs"]
    statement := "PyObject_CallFunctionObjArgs satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/call.c:970-981"
    status := .proven
    prop := ``c_Objects_call_c_PyObject_CallFunctionObjArgs_L970_spec
    thm := some ``c_Objects_call_c_PyObject_CallFunctionObjArgs_L970_thm },
  { id := "c-wp-Objects-call-c-PyStack-UnpackDict-FreeNoDecRef-L1096"
    pyFile := "Objects/call.c"
    pyFns := ["_PyStack_UnpackDict_FreeNoDecRef"]
    statement := "_PyStack_UnpackDict_FreeNoDecRef satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/call.c:1096-1100"
    status := .proven
    prop := ``c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_spec
    thm := some ``c_Objects_call_c__PyStack_UnpackDict_FreeNoDecRef_L1096_thm }
]

end PyLean.CWP.CWave6f
