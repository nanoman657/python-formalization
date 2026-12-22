import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave24f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/instrumentation.c:1691-1712` (`allocate_instrumentation_data`). -/
def c_Python_instrumentation_c_allocate_instrumentation_data_L1691_fn : CFunc :=
  { name := "allocate_instrumentation_data"
    pyFile := "Python/instrumentation.c"
    lineStart := 1691
    lineEnd := 1712
    params := ["code"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "code") "_co_monitoring") (.int 0)) (.seq (.callAssign "monitoring" "PyMem_Malloc" [(.opaque "sizeof__PyCoMonitoringData" [])]) (.seq (.ifElse (.binop .eq (.var "monitoring") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "monitoring") "local_monitors" (.opaque "compound_lit" [])) (.seq (.assignField (.var "monitoring") "active_monitors" (.opaque "compound_lit" [])) (.seq (.exprStmt (.call "memset" [(.field (.var "monitoring") "tool_versions"), (.int 0), (.opaque "sizeof_" [])])) (.seq (.assignField (.var "monitoring") "tools" (.int 0)) (.seq (.assignField (.var "monitoring") "lines" (.int 0)) (.seq (.assignField (.var "monitoring") "line_tools" (.int 0)) (.seq (.assignField (.var "monitoring") "per_instruction_opcodes" (.int 0)) (.seq (.assignField (.var "monitoring") "per_instruction_tools" (.int 0)) (.exprStmt (.call "_Py_atomic_store_ptr_release" [(.unop .addr (.field (.var "code") "_co_monitoring")), (.var "monitoring")])))))))))))) .nop) (.ret (.int 0))) }

def c_Python_instrumentation_c_allocate_instrumentation_data_L1691_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat),
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof__PyCoMonitoringData" [])] h; (((evalBinOp .eq (h.fields o_code "_co_monitoring") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_allocate_instrumentation_data_L1691_fn [(CVal.ptr o_code)] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_allocate_instrumentation_data_L1691_fn [(CVal.ptr o_code)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyMem_Malloc" [(CVal.opaque "sizeof__PyCoMonitoringData" [])] h; (((evalBinOp .eq (h.fields o_code "_co_monitoring") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_allocate_instrumentation_data_L1691_fn [(CVal.ptr o_code)] h = (CVal.int 0)))) ∧
    (((evalBinOp .eq (h.fields o_code "_co_monitoring") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_allocate_instrumentation_data_L1691_fn [(CVal.ptr o_code)] h = (CVal.int 0)))

theorem c_Python_instrumentation_c_allocate_instrumentation_data_L1691_thm : c_Python_instrumentation_c_allocate_instrumentation_data_L1691_spec := by unfold c_Python_instrumentation_c_allocate_instrumentation_data_L1691_spec c_Python_instrumentation_c_allocate_instrumentation_data_L1691_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1985-2005` (`instrument_all_executing_code_objects`). -/
def c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_fn (fuel : Nat) : CFunc :=
  { name := "instrument_all_executing_code_objects"
    pyFile := "Python/instrumentation.c"
    lineStart := 1985
    lineEnd := 2005
    params := ["interp"]
    body := (.seq (.assignLocal "err" (.int 0)) (.seq (.exprStmt (.call "PyMutex_LockFlags" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex")), (.int 0)])) (.seq (.seq (.assignLocal "ts" (.field (.field (.var "interp") "threads") "head")) (.whileLoop fuel (.var "ts") (.seq (.seq (.assignLocal "frame" (.field (.var "ts") "current_frame")) (.whileLoop fuel (.var "frame") (.seq (.ifElse (.binop .lt (.field (.var "frame") "owner") (.int 3)) (.seq (.callAssign "err" "instrument_lock_held" [(.call "_PyFrame_GetCode" [(.var "frame")]), (.var "interp")]) (.ifElse (.var "err") .nop .nop)) .nop) (.assignLocal "frame" (.field (.var "frame") "previous"))))) (.assignLocal "ts" (.field (.var "ts") "next"))))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.field (.field (.var "interp") "runtime") "interpreters") "mutex"))])) (.ret (.var "err")))))) }

def c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_interp : Nat),
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "runtime") "interpreters") "mutex")), (CVal.int 0)] h; (((fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head")).truthy = false → (callCFuncRet (c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_fn (fuel + 2)) [(CVal.ptr o_interp)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMutex_LockFlags" [(evalUnOp .addr (fieldVal h (fieldVal h (h.fields o_interp "runtime") "interpreters") "mutex")), (CVal.int 0)] h; (((fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head")).truthy = true → ((fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head") "current_frame")).truthy = false → ((fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_interp "threads") "head") "next")).truthy = false → (callCFuncRet (c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_fn (fuel + 2)) [(CVal.ptr o_interp)] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_thm : c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_spec := by unfold c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_spec c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2048-2074` (`_PyMonitoring_SetEvents`). -/
def c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_fn : CFunc :=
  { name := "_PyMonitoring_SetEvents"
    pyFile := "Python/instrumentation.c"
    lineStart := 2048
    lineEnd := 2074
    params := ["tool_id", "events"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "tool_id")) (.binop .lt (.var "tool_id") (.int 8)))])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "events") (.binop .shl (.int 1) (.int 16)))])) (.seq (.ifElse (.call "check_tool" [(.var "interp"), (.var "tool_id")]) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "existing_events" "get_events" [(.unop .addr (.field (.var "interp") "monitors")), (.var "tool_id")]) (.seq (.ifElse (.binop .eq (.var "existing_events") (.var "events")) (.ret (.int 0)) .nop) (.seq (.assignLocal "new_version" (.binop .add (.call "global_version" [(.var "interp")]) (.binop .shl (.int 1) (.int 8)))) (.seq (.ifElse (.binop .eq (.var "new_version") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_OverflowError"), (.str "events set too many times")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "set_events" [(.unop .addr (.field (.var "interp") "monitors")), (.var "tool_id"), (.var "events")])) (.seq (.exprStmt (.call "set_global_version" [(.var "tstate"), (.var "new_version")])) (.ret (.call "instrument_all_executing_code_objects" [(.var "interp")]))))))))))))) }

def c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_spec : Prop :=
  ∀ (h : CHeap) (a_tool_id : CVal) (a_events : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "check_tool" [(fieldVal s_1.2 s_1.1 "interp"), a_tool_id] s_1.2; ((s_2.1).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_fn [a_tool_id, a_events] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "check_tool" [(fieldVal s_1.2 s_1.1 "interp"), a_tool_id] s_1.2; let s_3 := defaultCEnv "get_events" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "monitors")), a_tool_id] s_2.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 a_events)).truthy = true → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_fn [a_tool_id, a_events] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "check_tool" [(fieldVal s_1.2 s_1.1 "interp"), a_tool_id] s_1.2; let s_3 := defaultCEnv "get_events" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "monitors")), a_tool_id] s_2.2; let s_4 := defaultCEnv "global_version" [(fieldVal s_1.2 s_1.1 "interp")] s_3.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 a_events)).truthy = false → ((evalBinOp .eq (evalBinOp .add s_4.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_fn [a_tool_id, a_events] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_fn [a_tool_id, a_events] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "check_tool" [(fieldVal s_1.2 s_1.1 "interp"), a_tool_id] s_1.2; let s_3 := defaultCEnv "get_events" [(evalUnOp .addr (fieldVal s_2.2 (fieldVal s_1.2 s_1.1 "interp") "monitors")), a_tool_id] s_2.2; let s_4 := defaultCEnv "global_version" [(fieldVal s_1.2 s_1.1 "interp")] s_3.2; let s_5 := defaultCEnv "set_events" [(evalUnOp .addr (fieldVal s_4.2 (fieldVal s_1.2 s_1.1 "interp") "monitors")), a_tool_id, a_events] s_4.2; let s_6 := defaultCEnv "set_global_version" [s_1.1, (evalBinOp .add s_4.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8)))] s_5.2; let s_7 := defaultCEnv "instrument_all_executing_code_objects" [(fieldVal s_1.2 s_1.1 "interp")] s_6.2; ((s_2.1).truthy = false → ((evalBinOp .eq s_3.1 a_events)).truthy = false → ((evalBinOp .eq (evalBinOp .add s_4.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_fn [a_tool_id, a_events] h = s_7.1)))

theorem c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_thm : c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_spec := by unfold c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_spec c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2194-2211` (`monitoring_use_tool_id_impl`). -/
def c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_fn : CFunc :=
  { name := "monitoring_use_tool_id_impl"
    pyFile := "Python/instrumentation.c"
    lineStart := 2194
    lineEnd := 2211
    params := ["module", "tool_id", "name"]
    body := (.seq (.ifElse (.call "check_valid_tool" [(.var "tool_id")]) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "name")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "tool name must be a str")])) (.ret (.int 0))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .ne (.index (.field (.var "interp") "monitoring_tool_names") (.var "tool_id")) (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "tool %d is already in use"), (.var "tool_id")])) (.ret (.int 0))) .nop) (.seq (.assignIndex (.field (.var "interp") "monitoring_tool_names") (.var "tool_id") (.call "__cwp_Py_NewRef" [(.var "name")])) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (i_tool_id : Int) (o_name : Nat),
    (let s_1 := defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h; ((s_1.1).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_fn [a_module, (CVal.int i_tool_id), (CVal.ptr o_name)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_fn [a_module, (CVal.int i_tool_id), (CVal.ptr o_name)] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_fn [a_module, (CVal.int i_tool_id), (CVal.ptr o_name)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_GET" [] s_2.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne (indexVal s_3.2 (fieldVal s_3.2 s_3.1 "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_fn [a_module, (CVal.int i_tool_id), (CVal.ptr o_name)] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_fn [a_module, (CVal.int i_tool_id), (CVal.ptr o_name)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "check_valid_tool" [(CVal.int i_tool_id)] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_name "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_GET" [] s_2.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne (indexVal s_3.2 (fieldVal s_3.2 s_3.1 "monitoring_tool_names") (CVal.int i_tool_id)) (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_fn [a_module, (CVal.int i_tool_id), (CVal.ptr o_name)] h = (CVal.opaque "Py_None" []))))

theorem c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_thm : c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_spec := by unfold c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_spec c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:204-212` (`monitors_equals`). -/
def c_Python_instrumentation_c_monitors_equals_L204_fn (fuel : Nat) : CFunc :=
  { name := "monitors_equals"
    pyFile := "Python/instrumentation.c"
    lineStart := 204
    lineEnd := 212
    params := ["a", "b"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 16)) (.seq (.ifElse (.binop .ne (.index (.field (.var "a") "tools") (.var "i")) (.index (.field (.var "b") "tools") (.var "i"))) (.ret (.int 0)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))) }

def c_Python_instrumentation_c_monitors_equals_L204_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_a : Nat) (o_b : Nat),
    (((evalBinOp .lt (CVal.int 0) (CVal.int 16))).truthy = true → ((evalBinOp .ne (indexVal h (h.fields o_a "tools") (CVal.int 0)) (indexVal h (h.fields o_b "tools") (CVal.int 0)))).truthy = true → (callCFuncRet (c_Python_instrumentation_c_monitors_equals_L204_fn (fuel + 2)) [(CVal.ptr o_a), (CVal.ptr o_b)] h = (CVal.int 0)))

theorem c_Python_instrumentation_c_monitors_equals_L204_thm : c_Python_instrumentation_c_monitors_equals_L204_spec := by unfold c_Python_instrumentation_c_monitors_equals_L204_spec c_Python_instrumentation_c_monitors_equals_L204_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:253-261` (`monitors_are_empty`). -/
def c_Python_instrumentation_c_monitors_are_empty_L253_fn (fuel : Nat) : CFunc :=
  { name := "monitors_are_empty"
    pyFile := "Python/instrumentation.c"
    lineStart := 253
    lineEnd := 261
    params := ["m"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 16)) (.seq (.ifElse (.index (.field (.var "m") "tools") (.var "i")) (.ret (.int 0)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))) }

def c_Python_instrumentation_c_monitors_are_empty_L253_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_m : Nat),
    (((evalBinOp .lt (CVal.int 0) (CVal.int 16))).truthy = true → ((indexVal h (h.fields o_m "tools") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_instrumentation_c_monitors_are_empty_L253_fn (fuel + 2)) [(CVal.ptr o_m)] h = (CVal.int 0)))

theorem c_Python_instrumentation_c_monitors_are_empty_L253_thm : c_Python_instrumentation_c_monitors_are_empty_L253_spec := by unfold c_Python_instrumentation_c_monitors_are_empty_L253_spec c_Python_instrumentation_c_monitors_are_empty_L253_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:264-272` (`multiple_tools`). -/
def c_Python_instrumentation_c_multiple_tools_L264_fn (fuel : Nat) : CFunc :=
  { name := "multiple_tools"
    pyFile := "Python/instrumentation.c"
    lineStart := 264
    lineEnd := 272
    params := ["m"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 16)) (.seq (.ifElse (.binop .gt (.call "_Py_popcount32" [(.index (.field (.var "m") "tools") (.var "i"))]) (.int 1)) (.ret (.int 1)) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_instrumentation_c_multiple_tools_L264_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_m : Nat),
    (let s_1 := defaultCEnv "_Py_popcount32" [(indexVal h (h.fields o_m "tools") (CVal.int 0))] h; (((evalBinOp .lt (CVal.int 0) (CVal.int 16))).truthy = true → ((evalBinOp .gt s_1.1 (CVal.int 1))).truthy = true → (callCFuncRet (c_Python_instrumentation_c_multiple_tools_L264_fn (fuel + 2)) [(CVal.ptr o_m)] h = (CVal.int 1))))

theorem c_Python_instrumentation_c_multiple_tools_L264_thm : c_Python_instrumentation_c_multiple_tools_L264_spec := by unfold c_Python_instrumentation_c_multiple_tools_L264_spec c_Python_instrumentation_c_multiple_tools_L264_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:352-365` (`get_line_delta`). -/
def c_Python_instrumentation_c_get_line_delta_L352_fn (fuel : Nat) : CFunc :=
  { name := "get_line_delta"
    pyFile := "Python/instrumentation.c"
    lineStart := 352
    lineEnd := 365
    params := ["line_data", "index"]
    body := (.seq (.assignLocal "ptr" (.unop .addr (.index (.field (.var "line_data") "data") (.binop .add (.binop .mul (.var "index") (.field (.var "line_data") "bytes_per_entry")) (.int 1))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "line_data") "bytes_per_entry") (.int 2))])) (.seq (.assignLocal "value" (.unop .deref (.var "ptr"))) (.seq (.seq (.assignLocal "idx" (.int 2)) (.whileLoop fuel (.binop .lt (.var "idx") (.field (.var "line_data") "bytes_per_entry")) (.seq (.seq (.assignLocal "ptr" (.binop .add (.var "ptr") (.int 1))) (.seq (.assignLocal "shift" (.binop .mul (.binop .sub (.var "idx") (.int 1)) (.int 8))) (.assignLocal "value" (.binop .bor (.var "value") (.binop .shl (.unop .deref (.var "ptr")) (.var "shift")))))) (.assignLocal "idx" (.binop .add (.var "idx") (.int 1)))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "value") (.int 2147483647))])) (.ret (.binop .add (.var "value") (.unop .neg (.int 2))))))))) }

def c_Python_instrumentation_c_get_line_delta_L352_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_line_data : Nat) (a_index : CVal),
    (((evalBinOp .lt (CVal.int 2) (h.fields o_line_data "bytes_per_entry"))).truthy = false → (callCFuncRet (c_Python_instrumentation_c_get_line_delta_L352_fn (fuel + 2)) [(CVal.ptr o_line_data), a_index] h = (evalBinOp .add (evalUnOp .deref (evalUnOp .addr (indexVal h (h.fields o_line_data "data") (evalBinOp .add (evalBinOp .mul a_index (h.fields o_line_data "bytes_per_entry")) (CVal.int 1))))) (evalUnOp .neg (CVal.int 2))))) ∧
    (((evalBinOp .lt (CVal.int 2) (h.fields o_line_data "bytes_per_entry"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 2) (CVal.int 1)) (h.fields o_line_data "bytes_per_entry"))).truthy = false → (callCFuncRet (c_Python_instrumentation_c_get_line_delta_L352_fn (fuel + 2)) [(CVal.ptr o_line_data), a_index] h = (evalBinOp .add (evalBinOp .bor (evalUnOp .deref (evalUnOp .addr (indexVal h (h.fields o_line_data "data") (evalBinOp .add (evalBinOp .mul a_index (h.fields o_line_data "bytes_per_entry")) (CVal.int 1))))) (evalBinOp .shl (evalUnOp .deref (evalBinOp .add (evalUnOp .addr (indexVal h (h.fields o_line_data "data") (evalBinOp .add (evalBinOp .mul a_index (h.fields o_line_data "bytes_per_entry")) (CVal.int 1)))) (CVal.int 1))) (evalBinOp .mul (evalBinOp .sub (CVal.int 2) (CVal.int 1)) (CVal.int 8)))) (evalUnOp .neg (CVal.int 2)))))

theorem c_Python_instrumentation_c_get_line_delta_L352_thm : c_Python_instrumentation_c_get_line_delta_L352_spec := by unfold c_Python_instrumentation_c_get_line_delta_L352_spec c_Python_instrumentation_c_get_line_delta_L352_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:708-726` (`de_instrument_line`). -/
def c_Python_instrumentation_c_de_instrument_line_L708_fn : CFunc :=
  { name := "de_instrument_line"
    pyFile := "Python/instrumentation.c"
    lineStart := 708
    lineEnd := 726
    params := ["code", "bytecode", "monitoring", "i"]
    body := (.seq (.assignLocal "instr" (.unop .addr (.index (.var "bytecode") (.var "i")))) (.seq (.assignLocal "opcode" (.field (.field (.var "instr") "op") "code")) (.seq (.ifElse (.binop .ne (.var "opcode") (.int 253)) (.ret .void) .nop) (.seq (.assignLocal "lines" (.field (.var "monitoring") "lines")) (.seq (.callAssign "original_opcode" "_PyCode_GetOriginalOpcode" [(.var "lines"), (.var "i")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "original_opcode") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "original_opcode") (.index (.var "_PyOpcode_Deopt") (.var "original_opcode")))])) (.seq (.assignField (.field (.var "instr") "op") "code" (.var "original_opcode")) (.seq (.ifElse (.index (.var "_PyOpcode_Caches") (.var "original_opcode")) (.assignField (.field (.index (.var "instr") (.int 1)) "counter") "value_and_backoff" (.field (.call "adaptive_counter_warmup" []) "value_and_backoff")) .nop) (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "instr") "op") "code") (.int 253))]))))))))))) }

def c_Python_instrumentation_c_de_instrument_line_L708_spec : Prop :=
  ∀ (h : CHeap) (a_code : CVal) (o_bytecode : Nat) (o_monitoring : Nat) (i_i : Int),
    (((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code") (CVal.int 253))).truthy = true → (callCFuncRet c_Python_instrumentation_c_de_instrument_line_L708_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h = CVal.void)) ∧
    (let s_1 := defaultCEnv "_PyCode_GetOriginalOpcode" [(h.fields o_monitoring "lines"), (CVal.int i_i)] h; let s_2 := defaultCEnv "adaptive_counter_warmup" [] (setFieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code" s_1.1); (((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code") (CVal.int 253))).truthy = false → ((indexVal (setFieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code" s_1.1) CVal.null s_1.1)).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_de_instrument_line_L708_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h).fields = ((setFieldVal s_2.2 (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code" s_1.1) (indexVal (setFieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code" s_1.1) (evalUnOp .addr (h.arr o_bytecode i_i)) (CVal.int 1)) "counter") "value_and_backoff" (fieldVal s_2.2 s_2.1 "value_and_backoff"))).fields ∧ (callCFuncHeap c_Python_instrumentation_c_de_instrument_line_L708_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h).exc = ((setFieldVal s_2.2 (fieldVal (setFieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code" s_1.1) (indexVal (setFieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code" s_1.1) (evalUnOp .addr (h.arr o_bytecode i_i)) (CVal.int 1)) "counter") "value_and_backoff" (fieldVal s_2.2 s_2.1 "value_and_backoff"))).exc))) ∧
    (let s_1 := defaultCEnv "_PyCode_GetOriginalOpcode" [(h.fields o_monitoring "lines"), (CVal.int i_i)] h; (((evalBinOp .ne (fieldVal h (fieldVal h (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code") (CVal.int 253))).truthy = false → ((indexVal (setFieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code" s_1.1) CVal.null s_1.1)).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_de_instrument_line_L708_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h).fields = ((setFieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code" s_1.1)).fields ∧ (callCFuncHeap c_Python_instrumentation_c_de_instrument_line_L708_fn [a_code, (CVal.ptr o_bytecode), (CVal.ptr o_monitoring), (CVal.int i_i)] h).exc = ((setFieldVal s_1.2 (fieldVal s_1.2 (evalUnOp .addr (h.arr o_bytecode i_i)) "op") "code" s_1.1)).exc)))

theorem c_Python_instrumentation_c_de_instrument_line_L708_thm : c_Python_instrumentation_c_de_instrument_line_L708_spec := by unfold c_Python_instrumentation_c_de_instrument_line_L708_spec c_Python_instrumentation_c_de_instrument_line_L708_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:916-930` (`add_line_tools`). -/
def c_Python_instrumentation_c_add_line_tools_L916_fn : CFunc :=
  { name := "add_line_tools"
    pyFile := "Python/instrumentation.c"
    lineStart := 916
    lineEnd := 930
    params := ["code", "offset", "tools"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "tools_is_subset_for_event" [(.var "code"), (.int 5), (.var "tools")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "code") "_co_monitoring")])) (.seq (.ifElse (.field (.field (.var "code") "_co_monitoring") "line_tools") (.assignIndex (.field (.field (.var "code") "_co_monitoring") "line_tools") (.var "offset") (.binop .bor (.index (.field (.field (.var "code") "_co_monitoring") "line_tools") (.var "offset")) (.var "tools"))) (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "_Py_popcount32" [(.var "tools")]) (.int 1))]))) (.exprStmt (.call "instrument_line" [(.var "code"), (.field (.var "code") "co_code_adaptive"), (.field (.var "code") "_co_monitoring"), (.var "offset")]))))) }

def c_Python_instrumentation_c_add_line_tools_L916_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (i_offset : Int) (a_tools : CVal),
    (let s_1 := defaultCEnv "tools_is_subset_for_event" [(CVal.ptr o_code), (CVal.int 5), a_tools] h; let s_2 := defaultCEnv "instrument_line" [(CVal.ptr o_code), ((setIndexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "line_tools") (CVal.int i_offset) (evalBinOp .bor (indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "line_tools") (CVal.int i_offset)) a_tools)).fields o_code "co_code_adaptive"), ((setIndexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "line_tools") (CVal.int i_offset) (evalBinOp .bor (indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "line_tools") (CVal.int i_offset)) a_tools)).fields o_code "_co_monitoring"), (CVal.int i_offset)] (setIndexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "line_tools") (CVal.int i_offset) (evalBinOp .bor (indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "line_tools") (CVal.int i_offset)) a_tools)); (((fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "line_tools")).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_add_line_tools_L916_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_add_line_tools_L916_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "tools_is_subset_for_event" [(CVal.ptr o_code), (CVal.int 5), a_tools] h; let s_2 := defaultCEnv "_Py_popcount32" [a_tools] s_1.2; let s_3 := defaultCEnv "instrument_line" [(CVal.ptr o_code), (s_2.2.fields o_code "co_code_adaptive"), (s_2.2.fields o_code "_co_monitoring"), (CVal.int i_offset)] s_2.2; (((fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "line_tools")).truthy = false → ((callCFuncHeap c_Python_instrumentation_c_add_line_tools_L916_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Python_instrumentation_c_add_line_tools_L916_fn [(CVal.ptr o_code), (CVal.int i_offset), a_tools] h).exc = (s_3.2).exc)))

theorem c_Python_instrumentation_c_add_line_tools_L916_thm : c_Python_instrumentation_c_add_line_tools_L916_spec := by unfold c_Python_instrumentation_c_add_line_tools_L916_spec c_Python_instrumentation_c_add_line_tools_L916_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:978-1003` (`call_one_instrument`). -/
def c_Python_instrumentation_c_call_one_instrument_L978_fn : CFunc :=
  { name := "call_one_instrument"
    pyFile := "Python/instrumentation.c"
    lineStart := 978
    lineEnd := 1003
    params := ["interp", "tstate", "args", "nargsf", "tool", "event"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .le (.int 0) (.var "tool")) (.binop .lt (.var "tool") (.int 8)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "tstate") "tracing") (.int 0))])) (.seq (.assignLocal "instrument" (.index (.index (.field (.var "interp") "monitoring_callables") (.var "tool")) (.var "event"))) (.seq (.ifElse (.binop .eq (.var "instrument") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "old_what" (.field (.var "tstate") "what_event")) (.seq (.assignField (.var "tstate") "what_event" (.var "event")) (.seq (.assignField (.var "tstate") "tracing" (.binop .add (.field (.var "tstate") "tracing") (.int 1))) (.seq (.callAssign "res" "_PyObject_VectorcallTstate" [(.var "tstate"), (.var "instrument"), (.var "args"), (.var "nargsf"), (.int 0)]) (.seq (.assignField (.var "tstate") "tracing" (.binop .sub (.field (.var "tstate") "tracing") (.int 1))) (.seq (.assignField (.var "tstate") "what_event" (.var "old_what")) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "res") (.unop .addr (.var "_PyInstrumentation_DISABLE"))) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_Py_IsImmortal" [(.var "res")])])) (.ret (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.int 0))))))))))))))) }

def c_Python_instrumentation_c_call_one_instrument_L978_spec : Prop :=
  ∀ (h : CHeap) (o_interp : Nat) (o_tstate : Nat) (a_args : CVal) (a_nargsf : CVal) (i_tool : Int) (i_event : Int),
    (((evalBinOp .eq (indexVal h (indexVal h (h.fields o_interp "monitoring_callables") (CVal.int i_tool)) (CVal.int i_event)) (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_call_one_instrument_L978_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate), a_args, a_nargsf, (CVal.int i_tool), (CVal.int i_event)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyObject_VectorcallTstate" [(CVal.ptr o_tstate), (indexVal h (indexVal h (h.fields o_interp "monitoring_callables") (CVal.int i_tool)) (CVal.int i_event)), a_args, a_nargsf, (CVal.int 0)] ((h.setField o_tstate "what_event" (CVal.int i_event)).setField o_tstate "tracing" (evalBinOp .add ((h.setField o_tstate "what_event" (CVal.int i_event)).fields o_tstate "tracing") (CVal.int 1))); (((evalBinOp .eq (indexVal h (indexVal h (h.fields o_interp "monitoring_callables") (CVal.int i_tool)) (CVal.int i_event)) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_call_one_instrument_L978_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate), a_args, a_nargsf, (CVal.int i_tool), (CVal.int i_event)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyObject_VectorcallTstate" [(CVal.ptr o_tstate), (indexVal h (indexVal h (h.fields o_interp "monitoring_callables") (CVal.int i_tool)) (CVal.int i_event)), a_args, a_nargsf, (CVal.int 0)] ((h.setField o_tstate "what_event" (CVal.int i_event)).setField o_tstate "tracing" (evalBinOp .add ((h.setField o_tstate "what_event" (CVal.int i_event)).fields o_tstate "tracing") (CVal.int 1))); (((evalBinOp .eq (indexVal h (indexVal h (h.fields o_interp "monitoring_callables") (CVal.int i_tool)) (CVal.int i_event)) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null))).truthy = true → (callCFuncRet c_Python_instrumentation_c_call_one_instrument_L978_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate), a_args, a_nargsf, (CVal.int i_tool), (CVal.int i_event)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_PyObject_VectorcallTstate" [(CVal.ptr o_tstate), (indexVal h (indexVal h (h.fields o_interp "monitoring_callables") (CVal.int i_tool)) (CVal.int i_event)), a_args, a_nargsf, (CVal.int 0)] ((h.setField o_tstate "what_event" (CVal.int i_event)).setField o_tstate "tracing" (evalBinOp .add ((h.setField o_tstate "what_event" (CVal.int i_event)).fields o_tstate "tracing") (CVal.int 1))); (((evalBinOp .eq (indexVal h (indexVal h (h.fields o_interp "monitoring_callables") (CVal.int i_tool)) (CVal.int i_event)) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .addr CVal.null))).truthy = false → (callCFuncRet c_Python_instrumentation_c_call_one_instrument_L978_fn [(CVal.ptr o_interp), (CVal.ptr o_tstate), a_args, a_nargsf, (CVal.int i_tool), (CVal.int i_event)] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_call_one_instrument_L978_thm : c_Python_instrumentation_c_call_one_instrument_L978_spec := by unfold c_Python_instrumentation_c_call_one_instrument_L978_spec c_Python_instrumentation_c_call_one_instrument_L978_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1041-1048` (`set_version_raw`). -/
def c_Python_instrumentation_c_set_version_raw_L1041_fn (fuel : Nat) : CFunc :=
  { name := "set_version_raw"
    pyFile := "Python/instrumentation.c"
    lineStart := 1041
    lineEnd := 1048
    params := ["ptr", "version"]
    body := (.seq (.callAssign "old" "_Py_atomic_load_uintptr_relaxed" [(.var "ptr")]) (.seq (.assignLocal "new" (.binop .bor (.binop .band (.var "old") (.binop .sub (.binop .shl (.int 1) (.int 8)) (.int 1))) (.var "version"))) (.whileLoop fuel (.unop .not (.call "_Py_atomic_compare_exchange_uintptr" [(.var "ptr"), (.unop .addr (.var "old")), (.var "new")])) (.assignLocal "new" (.binop .bor (.binop .band (.var "old") (.binop .sub (.binop .shl (.int 1) (.int 8)) (.int 1))) (.var "version")))))) }

def c_Python_instrumentation_c_set_version_raw_L1041_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_ptr : CVal) (a_version : CVal),
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr_relaxed" [a_ptr] h; let s_2 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [a_ptr, (evalUnOp .addr s_1.1), (evalBinOp .bor (evalBinOp .band s_1.1 (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 8)) (CVal.int 1))) a_version)] s_1.2; (((evalUnOp .not s_2.1)).truthy = false → ((callCFuncHeap (c_Python_instrumentation_c_set_version_raw_L1041_fn (fuel + 2)) [a_ptr, a_version] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Python_instrumentation_c_set_version_raw_L1041_fn (fuel + 2)) [a_ptr, a_version] h).exc = (s_2.2).exc))) ∧
    (let s_1 := defaultCEnv "_Py_atomic_load_uintptr_relaxed" [a_ptr] h; let s_2 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [a_ptr, (evalUnOp .addr s_1.1), (evalBinOp .bor (evalBinOp .band s_1.1 (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 8)) (CVal.int 1))) a_version)] s_1.2; let s_3 := defaultCEnv "_Py_atomic_compare_exchange_uintptr" [a_ptr, (evalUnOp .addr s_1.1), (evalBinOp .bor (evalBinOp .band s_1.1 (evalBinOp .sub (evalBinOp .shl (CVal.int 1) (CVal.int 8)) (CVal.int 1))) a_version)] s_2.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → ((callCFuncHeap (c_Python_instrumentation_c_set_version_raw_L1041_fn (fuel + 2)) [a_ptr, a_version] h).fields = (s_3.2).fields ∧ (callCFuncHeap (c_Python_instrumentation_c_set_version_raw_L1041_fn (fuel + 2)) [a_ptr, a_version] h).exc = (s_3.2).exc)))

theorem c_Python_instrumentation_c_set_version_raw_L1041_thm : c_Python_instrumentation_c_set_version_raw_L1041_spec := by unfold c_Python_instrumentation_c_set_version_raw_L1041_spec c_Python_instrumentation_c_set_version_raw_L1041_fn; c_wp_loop

/-- Mirror of `Python/Python-ast.c:5970-5987` (`add_attributes`). -/
def c_Python_Python_ast_c_add_attributes_L5970_fn (fuel : Nat) : CFunc :=
  { name := "add_attributes"
    pyFile := "Python/Python-ast.c"
    lineStart := 5970
    lineEnd := 5987
    params := ["state", "type", "attrs", "num_fields"]
    body := (.seq (.callAssign "l" "PyTuple_New" [(.var "num_fields")]) (.seq (.ifElse (.unop .not (.var "l")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "num_fields")) (.seq (.seq (.callAssign "s" "PyUnicode_InternFromString" [(.index (.var "attrs") (.var "i"))]) (.seq (.ifElse (.unop .not (.var "s")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "l")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "l"), (.var "i"), (.var "s")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "result" "PyObject_SetAttr" [(.var "type"), (.field (.var "state") "_attributes"), (.var "l")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "l")])) (.ret (.var "result"))))))) }

def c_Python_Python_ast_c_add_attributes_L5970_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat) (a_type : CVal) (o_attrs : Nat) (a_num_fields : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [a_num_fields] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_Python_ast_c_add_attributes_L5970_fn (fuel + 2)) [(CVal.ptr o_state), a_type, (CVal.ptr o_attrs), a_num_fields] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_num_fields] h; let s_2 := defaultCEnv "PyObject_SetAttr" [a_type, (s_1.2.fields o_state "_attributes"), s_1.1] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_num_fields)).truthy = false → (callCFuncRet (c_Python_Python_ast_c_add_attributes_L5970_fn (fuel + 2)) [(CVal.ptr o_state), a_type, (CVal.ptr o_attrs), a_num_fields] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_num_fields] h; let s_2 := defaultCEnv "PyUnicode_InternFromString" [(s_1.2.arr o_attrs 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_num_fields)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_Python_ast_c_add_attributes_L5970_fn (fuel + 2)) [(CVal.ptr o_state), a_type, (CVal.ptr o_attrs), a_num_fields] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_num_fields] h; let s_2 := defaultCEnv "PyUnicode_InternFromString" [(s_1.2.arr o_attrs 0)] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_1.1, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "PyObject_SetAttr" [a_type, (s_3.2.fields o_state "_attributes"), s_1.1] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_num_fields)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_num_fields)).truthy = false → (callCFuncRet (c_Python_Python_ast_c_add_attributes_L5970_fn (fuel + 2)) [(CVal.ptr o_state), a_type, (CVal.ptr o_attrs), a_num_fields] h = s_4.1)))

theorem c_Python_Python_ast_c_add_attributes_L5970_thm : c_Python_Python_ast_c_add_attributes_L5970_spec := by unfold c_Python_Python_ast_c_add_attributes_L5970_spec c_Python_Python_ast_c_add_attributes_L5970_fn; c_wp_loop

/-- Mirror of `Python/Python-ast.c:5991-6008` (`ast2obj_list`). -/
def c_Python_Python_ast_c_ast2obj_list_L5991_fn (fuel : Nat) : CFunc :=
  { name := "ast2obj_list"
    pyFile := "Python/Python-ast.c"
    lineStart := 5991
    lineEnd := 6008
    params := ["state", "seq", "func"]
    body := (.seq (.assignLocal "n" (.ite (.binop .eq (.var "seq") (.int 0)) (.int 0) (.field (.var "seq") "size"))) (.seq (.callAssign "result" "PyList_New" [(.var "n")]) (.seq (.ifElse (.unop .not (.var "result")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.callAssign "value" "func" [(.var "state"), (.index (.field (.var "seq") "elements") (.var "i"))]) (.seq (.ifElse (.unop .not (.var "value")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "result"), (.var "i"), (.var "value")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.var "result")))))) }

def c_Python_Python_ast_c_ast2obj_list_L5991_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_state : CVal) (o_seq : Nat) (a_func : CVal),
    (let s_1 := defaultCEnv "PyList_New" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_Python_ast_c_ast2obj_list_L5991_fn (fuel + 2)) [a_state, (CVal.ptr o_seq), a_func] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_Python_ast_c_ast2obj_list_L5991_fn (fuel + 2)) [a_state, (CVal.ptr o_seq), a_func] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; let s_2 := defaultCEnv "func" [a_state, (indexVal s_1.2 (s_1.2.fields o_seq "elements") (CVal.int 0))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_Python_ast_c_ast2obj_list_L5991_fn (fuel + 2)) [a_state, (CVal.ptr o_seq), a_func] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyList_New" [(if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1] (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).2; let s_2 := defaultCEnv "func" [a_state, (indexVal s_1.2 (s_1.2.fields o_seq "elements") (CVal.int 0))] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_seq) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_seq "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_Python_ast_c_ast2obj_list_L5991_fn (fuel + 2)) [a_state, (CVal.ptr o_seq), a_func] h = s_1.1)))

theorem c_Python_Python_ast_c_ast2obj_list_L5991_thm : c_Python_Python_ast_c_ast2obj_list_L5991_spec := by unfold c_Python_Python_ast_c_ast2obj_list_L5991_spec c_Python_Python_ast_c_ast2obj_list_L5991_fn; c_wp_loop

/-- Mirror of `Python/Python-ast.c:15753-15777` (`obj2ast_boolop`). -/
def c_Python_Python_ast_c_obj2ast_boolop_L15753_fn : CFunc :=
  { name := "obj2ast_boolop"
    pyFile := "Python/Python-ast.c"
    lineStart := 15753
    lineEnd := 15777
    params := ["state", "obj", "out", "arena"]
    body := (.seq (.callAssign "isinstance" "PyObject_IsInstance" [(.var "obj"), (.field (.var "state") "And_type")]) (.seq (.ifElse (.binop .eq (.var "isinstance") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "isinstance") (.seq (.exprStmt (.int 1)) (.ret (.int 0))) .nop) (.seq (.callAssign "isinstance" "PyObject_IsInstance" [(.var "obj"), (.field (.var "state") "Or_type")]) (.seq (.ifElse (.binop .eq (.var "isinstance") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "isinstance") (.seq (.exprStmt (.int 2)) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected some sort of boolop, but got %R"), (.var "obj")])) (.ret (.unop .neg (.int 1)))))))))) }

def c_Python_Python_ast_c_obj2ast_boolop_L15753_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_obj : CVal) (a_out : CVal) (a_arena : CVal),
    (let s_1 := defaultCEnv "PyObject_IsInstance" [a_obj, (h.fields o_state "And_type")] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_Python_ast_c_obj2ast_boolop_L15753_fn [(CVal.ptr o_state), a_obj, a_out, a_arena] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_IsInstance" [a_obj, (h.fields o_state "And_type")] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Python_Python_ast_c_obj2ast_boolop_L15753_fn [(CVal.ptr o_state), a_obj, a_out, a_arena] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_IsInstance" [a_obj, (h.fields o_state "And_type")] h; let s_2 := defaultCEnv "PyObject_IsInstance" [a_obj, (s_1.2.fields o_state "Or_type")] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_Python_ast_c_obj2ast_boolop_L15753_fn [(CVal.ptr o_state), a_obj, a_out, a_arena] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_IsInstance" [a_obj, (h.fields o_state "And_type")] h; let s_2 := defaultCEnv "PyObject_IsInstance" [a_obj, (s_1.2.fields o_state "Or_type")] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Python_Python_ast_c_obj2ast_boolop_L15753_fn [(CVal.ptr o_state), a_obj, a_out, a_arena] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_IsInstance" [a_obj, (h.fields o_state "And_type")] h; let s_2 := defaultCEnv "PyObject_IsInstance" [a_obj, (s_1.2.fields o_state "Or_type")] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_1.1).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (s_2.1).truthy = false → ((callCFuncHeap c_Python_Python_ast_c_obj2ast_boolop_L15753_fn [(CVal.ptr o_state), a_obj, a_out, a_arena] h).exc.isSome = true ∧ callCFuncRet c_Python_Python_ast_c_obj2ast_boolop_L15753_fn [(CVal.ptr o_state), a_obj, a_out, a_arena] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Python_Python_ast_c_obj2ast_boolop_L15753_thm : c_Python_Python_ast_c_obj2ast_boolop_L15753_spec := by unfold c_Python_Python_ast_c_obj2ast_boolop_L15753_spec c_Python_Python_ast_c_obj2ast_boolop_L15753_fn; c_wp_loop

/-- Mirror of `Python/Python-ast.c:18496-18516` (`PyAST_obj2mod`). -/
def c_Python_Python_ast_c_PyAST_obj2mod_L18496_fn : CFunc :=
  { name := "PyAST_obj2mod"
    pyFile := "Python/Python-ast.c"
    lineStart := 18496
    lineEnd := 18516
    params := ["ast", "arena", "mode"]
    body := (.seq (.ifElse (.binop .lt (.call "PySys_Audit" [(.str "compile"), (.str "OO"), (.var "ast"), (.unop .addr (.opaque "Py_None" []))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_ast_state" []) (.seq (.ifElse (.binop .eq (.var "state") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyAst_CheckMode" [(.var "ast"), (.var "mode")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "res" (.int 0)) (.ifElse (.binop .ne (.call "obj2ast_mod" [(.var "state"), (.var "ast"), (.unop .addr (.var "res")), (.var "arena")]) (.int 0)) (.ret (.int 0)) (.ret (.var "res")))))))) }

def c_Python_Python_ast_c_PyAST_obj2mod_L18496_spec : Prop :=
  ∀ (h : CHeap) (a_ast : CVal) (a_arena : CVal) (a_mode : CVal),
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "compile"), (CVal.str "OO"), a_ast, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_PyAST_obj2mod_L18496_fn [a_ast, a_arena, a_mode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "compile"), (CVal.str "OO"), a_ast, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "get_ast_state" [] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_PyAST_obj2mod_L18496_fn [a_ast, a_arena, a_mode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "compile"), (CVal.str "OO"), a_ast, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "get_ast_state" [] s_1.2; let s_3 := defaultCEnv "PyAst_CheckMode" [a_ast, a_mode] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_PyAST_obj2mod_L18496_fn [a_ast, a_arena, a_mode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "compile"), (CVal.str "OO"), a_ast, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "get_ast_state" [] s_1.2; let s_3 := defaultCEnv "PyAst_CheckMode" [a_ast, a_mode] s_2.2; let s_4 := defaultCEnv "obj2ast_mod" [s_2.1, a_ast, (evalUnOp .addr (CVal.int 0)), a_arena] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_Python_ast_c_PyAST_obj2mod_L18496_fn [a_ast, a_arena, a_mode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySys_Audit" [(CVal.str "compile"), (CVal.str "OO"), a_ast, (evalUnOp .addr (CVal.opaque "Py_None" []))] h; let s_2 := defaultCEnv "get_ast_state" [] s_1.2; let s_3 := defaultCEnv "PyAst_CheckMode" [a_ast, a_mode] s_2.2; let s_4 := defaultCEnv "obj2ast_mod" [s_2.1, a_ast, (evalUnOp .addr (CVal.int 0)), a_arena] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_Python_ast_c_PyAST_obj2mod_L18496_fn [a_ast, a_arena, a_mode] h = (CVal.int 0))))

theorem c_Python_Python_ast_c_PyAST_obj2mod_L18496_thm : c_Python_Python_ast_c_PyAST_obj2mod_L18496_spec := by unfold c_Python_Python_ast_c_PyAST_obj2mod_L18496_spec c_Python_Python_ast_c_PyAST_obj2mod_L18496_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2483-2513` (`monitoring_restart_events_impl`). -/
def c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_fn : CFunc :=
  { name := "monitoring_restart_events_impl"
    pyFile := "Python/instrumentation.c"
    lineStart := 2483
    lineEnd := 2513
    params := ["module"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.assignLocal "restart_version" (.binop .add (.call "global_version" [(.var "interp")]) (.binop .shl (.int 1) (.int 8)))) (.seq (.assignLocal "new_version" (.binop .add (.var "restart_version") (.binop .shl (.int 1) (.int 8)))) (.seq (.ifElse (.binop .le (.var "new_version") (.binop .shl (.int 1) (.int 8))) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_OverflowError"), (.str "events set too many times")])) (.ret (.int 0)))) .nop) (.seq (.assignField (.var "interp") "last_restart_version" (.var "restart_version")) (.seq (.exprStmt (.call "set_global_version" [(.var "tstate"), (.var "new_version")])) (.seq (.callAssign "res" "instrument_all_executing_code_objects" [(.var "interp")]) (.seq (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])) (.seq (.ifElse (.var "res") (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))))))))))))) }

def c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyEval_StopTheWorld" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "global_version" [(fieldVal s_1.2 s_1.1 "interp")] s_2.2; (((evalBinOp .le (evalBinOp .add (evalBinOp .add s_3.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (evalBinOp .shl (CVal.int 1) (CVal.int 8)))).truthy = true → ((callCFuncHeap c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_fn [a_module] h).exc.isSome = true ∧ callCFuncRet c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_fn [a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyEval_StopTheWorld" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "global_version" [(fieldVal s_1.2 s_1.1 "interp")] s_2.2; let s_4 := defaultCEnv "set_global_version" [s_1.1, (evalBinOp .add (evalBinOp .add s_3.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (evalBinOp .shl (CVal.int 1) (CVal.int 8)))] (setFieldVal s_3.2 (fieldVal s_1.2 s_1.1 "interp") "last_restart_version" (evalBinOp .add s_3.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8)))); let s_5 := defaultCEnv "instrument_all_executing_code_objects" [(fieldVal s_1.2 s_1.1 "interp")] s_4.2; (((evalBinOp .le (evalBinOp .add (evalBinOp .add s_3.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (evalBinOp .shl (CVal.int 1) (CVal.int 8)))).truthy = false → (s_5.1).truthy = true → (callCFuncRet c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_fn [a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "_PyEval_StopTheWorld" [(fieldVal s_1.2 s_1.1 "interp")] s_1.2; let s_3 := defaultCEnv "global_version" [(fieldVal s_1.2 s_1.1 "interp")] s_2.2; let s_4 := defaultCEnv "set_global_version" [s_1.1, (evalBinOp .add (evalBinOp .add s_3.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (evalBinOp .shl (CVal.int 1) (CVal.int 8)))] (setFieldVal s_3.2 (fieldVal s_1.2 s_1.1 "interp") "last_restart_version" (evalBinOp .add s_3.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8)))); let s_5 := defaultCEnv "instrument_all_executing_code_objects" [(fieldVal s_1.2 s_1.1 "interp")] s_4.2; (((evalBinOp .le (evalBinOp .add (evalBinOp .add s_3.1 (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (evalBinOp .shl (CVal.int 1) (CVal.int 8))) (evalBinOp .shl (CVal.int 1) (CVal.int 8)))).truthy = false → (s_5.1).truthy = false → (callCFuncRet c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_fn [a_module] h = (CVal.opaque "Py_None" []))))

theorem c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_thm : c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_spec := by unfold c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_spec c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:2694-2709` (`PyMonitoring_EnterScope`). -/
def c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_fn (fuel : Nat) : CFunc :=
  { name := "PyMonitoring_EnterScope"
    pyFile := "Python/instrumentation.c"
    lineStart := 2694
    lineEnd := 2709
    params := ["state_array", "version", "event_types", "length"]
    body := (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.binop .eq (.call "global_version" [(.var "interp")]) (.unop .deref (.var "version"))) (.ret (.int 0)) .nop) (.seq (.assignLocal "m" (.unop .addr (.field (.var "interp") "monitors"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "length")) (.seq (.seq (.assignLocal "event" (.index (.var "event_types") (.var "i"))) (.assignField (.index (.var "state_array") (.var "i")) "active" (.index (.field (.var "m") "tools") (.var "event")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "global_version" [(.var "interp")])) (.ret (.int 0))))))) }

def c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state_array : Nat) (a_version : CVal) (o_event_types : Nat) (a_length : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "global_version" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .deref a_version))).truthy = true → (callCFuncRet (c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_fn (fuel + 2)) [(CVal.ptr o_state_array), a_version, (CVal.ptr o_event_types), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "global_version" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .deref a_version))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_length)).truthy = false → (callCFuncRet (c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_fn (fuel + 2)) [(CVal.ptr o_state_array), a_version, (CVal.ptr o_event_types), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "global_version" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (evalUnOp .deref a_version))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_length)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_length)).truthy = false → (callCFuncRet (c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_fn (fuel + 2)) [(CVal.ptr o_state_array), a_version, (CVal.ptr o_event_types), a_length] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_thm : c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_spec := by unfold c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_spec c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:3125-3147` (`int_triple`). -/
def c_Python_instrumentation_c_int_triple_L3125_fn : CFunc :=
  { name := "int_triple"
    pyFile := "Python/instrumentation.c"
    lineStart := 3125
    lineEnd := 3147
    params := ["a", "b", "c"]
    body := (.seq (.callAssign "obja" "PyLong_FromLong" [(.var "a")]) (.seq (.assignLocal "objb" (.int 0)) (.seq (.assignLocal "objc" (.int 0)) (.seq (.ifElse (.binop .eq (.var "obja") (.int 0)) .nop .nop) (.seq (.callAssign "objb" "PyLong_FromLong" [(.var "b")]) (.seq (.ifElse (.binop .eq (.var "objb") (.int 0)) .nop .nop) (.seq (.callAssign "objc" "PyLong_FromLong" [(.var "c")]) (.seq (.ifElse (.binop .eq (.var "objc") (.int 0)) .nop .nop) (.seq (.assignLocal "array" (.opaque "init_list" [(.var "obja"), (.var "objb"), (.var "objc")])) (.seq (.ret (.call "_PyTuple_FromArraySteal" [(.var "array"), (.int 3)])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "obja")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "objb")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "objc")])) (.ret (.int 0))))))))))))))) }

def c_Python_instrumentation_c_int_triple_L3125_spec : Prop :=
  ∀ (h : CHeap) (a_a : CVal) (a_b : CVal) (a_c : CVal),
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_a] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_b] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [a_c] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromArraySteal" [(CVal.opaque "init_list" [s_1.1, s_2.1, s_3.1]), (CVal.int 3)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_int_triple_L3125_fn [a_a, a_b, a_c] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_a] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_b] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [a_c] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromArraySteal" [(CVal.opaque "init_list" [s_1.1, s_2.1, s_3.1]), (CVal.int 3)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_int_triple_L3125_fn [a_a, a_b, a_c] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_a] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_b] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [a_c] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromArraySteal" [(CVal.opaque "init_list" [s_1.1, s_2.1, s_3.1]), (CVal.int 3)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_int_triple_L3125_fn [a_a, a_b, a_c] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_a] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_b] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [a_c] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromArraySteal" [(CVal.opaque "init_list" [s_1.1, s_2.1, s_3.1]), (CVal.int 3)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_int_triple_L3125_fn [a_a, a_b, a_c] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_a] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_b] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [a_c] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromArraySteal" [(CVal.opaque "init_list" [s_1.1, s_2.1, s_3.1]), (CVal.int 3)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_int_triple_L3125_fn [a_a, a_b, a_c] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_a] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_b] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [a_c] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromArraySteal" [(CVal.opaque "init_list" [s_1.1, s_2.1, s_3.1]), (CVal.int 3)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_int_triple_L3125_fn [a_a, a_b, a_c] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_a] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_b] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [a_c] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromArraySteal" [(CVal.opaque "init_list" [s_1.1, s_2.1, s_3.1]), (CVal.int 3)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c_int_triple_L3125_fn [a_a, a_b, a_c] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [a_a] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_b] s_1.2; let s_3 := defaultCEnv "PyLong_FromLong" [a_c] s_2.2; let s_4 := defaultCEnv "_PyTuple_FromArraySteal" [(CVal.opaque "init_list" [s_1.1, s_2.1, s_3.1]), (CVal.int 3)] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instrumentation_c_int_triple_L3125_fn [a_a, a_b, a_c] h = s_4.1)))

theorem c_Python_instrumentation_c_int_triple_L3125_thm : c_Python_instrumentation_c_int_triple_L3125_spec := by unfold c_Python_instrumentation_c_int_triple_L3125_spec c_Python_instrumentation_c_int_triple_L3125_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:3150-3190` (`branchesiter_next`). -/
def c_Python_instrumentation_c_branchesiter_next_L3150_fn (fuel : Nat) : CFunc :=
  { name := "branchesiter_next"
    pyFile := "Python/instrumentation.c"
    lineStart := 3150
    lineEnd := 3190
    params := ["op"]
    body := (.seq (.assignLocal "bi" (.var "op")) (.seq (.assignLocal "offset" (.field (.var "bi") "bi_offset")) (.seq (.assignLocal "oparg" (.int 0)) (.seq (.whileLoop fuel (.binop .lt (.var "offset") (.call "__cwp_Py_SIZE" [(.field (.var "bi") "bi_code")])) (.seq (.callAssign "inst" "_Py_GetBaseCodeUnit" [(.field (.var "bi") "bi_code"), (.var "offset")]) (.seq (.assignLocal "next_offset" (.binop .add (.binop .add (.var "offset") (.int 1)) (.index (.var "_PyOpcode_Caches") (.field (.field (.var "inst") "op") "code")))) (.seq (.switch (.field (.field (.var "inst") "op") "code") [(67, (.assignLocal "oparg" (.binop .bor (.binop .shl (.var "oparg") (.int 8)) (.field (.field (.var "inst") "op") "arg")))), (68, (.seq (.assignLocal "oparg" (.binop .bor (.binop .shl (.var "oparg") (.int 8)) (.field (.field (.var "inst") "op") "arg"))) (.seq (.assignField (.var "bi") "bi_offset" (.var "next_offset")) (.seq (.assignLocal "target" (.binop .add (.binop .add (.var "next_offset") (.var "oparg")) (.int 2))) (.ret (.call "int_triple" [(.binop .mul (.var "offset") (.int 2)), (.binop .mul (.var "next_offset") (.int 2)), (.binop .mul (.var "target") (.int 2))])))))), (99, (.seq (.assignLocal "not_taken" (.binop .add (.var "next_offset") (.int 1))) (.seq (.assignField (.var "bi") "bi_offset" (.var "not_taken")) (.ret (.call "int_triple" [(.binop .mul (.var "offset") (.int 2)), (.binop .mul (.var "not_taken") (.int 2)), (.binop .mul (.binop .add (.var "next_offset") (.var "oparg")) (.int 2))]))))), (66, (.seq (.assignLocal "oparg" (.binop .bor (.binop .shl (.var "oparg") (.int 8)) (.field (.field (.var "inst") "op") "arg"))) (.seq (.assignLocal "src_offset" (.binop .sub (.var "next_offset") (.var "oparg"))) (.seq (.assignField (.var "bi") "bi_offset" (.var "next_offset")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.call "_Py_GetBaseCodeUnit" [(.field (.var "bi") "bi_code"), (.var "src_offset")]) "op") "code") (.int 10))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.call "_Py_GetBaseCodeUnit" [(.field (.var "bi") "bi_code"), (.binop .add (.var "src_offset") (.int 1))]) "op") "code") (.int 26))])) (.seq (.assignLocal "not_taken" (.binop .add (.var "src_offset") (.int 2))) (.ret (.call "int_triple" [(.binop .mul (.var "src_offset") (.int 2)), (.binop .mul (.var "not_taken") (.int 2)), (.binop .mul (.var "next_offset") (.int 2))])))))))))] (.assignLocal "oparg" (.int 0))) (.assignLocal "offset" (.var "next_offset")))))) (.ret (.int 0)))))) }

def c_Python_instrumentation_c_branchesiter_next_L3150_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_SIZE" [(h.fields o_op "bi_code")] h; (((evalBinOp .lt (h.fields o_op "bi_offset") s_1.1)).truthy = false → (callCFuncRet (c_Python_instrumentation_c_branchesiter_next_L3150_fn (fuel + 2)) [(CVal.ptr o_op)] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_branchesiter_next_L3150_thm : c_Python_instrumentation_c_branchesiter_next_L3150_spec := by unfold c_Python_instrumentation_c_branchesiter_next_L3150_spec c_Python_instrumentation_c_branchesiter_next_L3150_fn; c_wp_loop

/-- Mirror of `Python/Python-ast.c:5573-5610` (`ast_type_replace_update_payload`). -/
def c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn (fuel : Nat) : CFunc :=
  { name := "ast_type_replace_update_payload"
    pyFile := "Python/Python-ast.c"
    lineStart := 5573
    lineEnd := 5610
    params := ["payload", "keys", "dict"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "dict") (.int 0))])) (.seq (.ifElse (.binop .eq (.var "keys") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "n" "PySequence_Size" [(.var "keys")]) (.seq (.ifElse (.binop .eq (.var "n") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.callAssign "key" "PySequence_GetItem" [(.var "keys"), (.var "i")]) (.seq (.ifElse (.binop .eq (.var "key") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_GetItemRef" [(.var "dict"), (.var "key"), (.unop .addr (.var "value"))]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) .nop) (.seq (.callAssign "rc" "PyDict_SetItem" [(.var "payload"), (.var "key"), (.var "value")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "key")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.ifElse (.binop .lt (.var "rc") (.int 0)) (.ret (.unop .neg (.int 1))) .nop)))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))))) }

def c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_payload : CVal) (a_keys : CVal) (a_dict : CVal),
    (((evalBinOp .eq a_keys (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn (fuel + 2)) [a_payload, a_keys, a_dict] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_keys] h; (((evalBinOp .eq a_keys (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn (fuel + 2)) [a_payload, a_keys, a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_keys] h; (((evalBinOp .eq a_keys (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn (fuel + 2)) [a_payload, a_keys, a_dict] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_keys] h; let s_2 := defaultCEnv "PySequence_GetItem" [a_keys, (CVal.int 0)] s_1.2; (((evalBinOp .eq a_keys (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn (fuel + 2)) [a_payload, a_keys, a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_keys] h; let s_2 := defaultCEnv "PySequence_GetItem" [a_keys, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemRef" [a_dict, s_2.1, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq a_keys (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn (fuel + 2)) [a_payload, a_keys, a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_keys] h; let s_2 := defaultCEnv "PySequence_GetItem" [a_keys, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemRef" [a_dict, s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [a_payload, s_2.1, CVal.null] s_3.2; (((evalBinOp .eq a_keys (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn (fuel + 2)) [a_payload, a_keys, a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PySequence_Size" [a_keys] h; let s_2 := defaultCEnv "PySequence_GetItem" [a_keys, (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyDict_GetItemRef" [a_dict, s_2.1, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyDict_SetItem" [a_payload, s_2.1, CVal.null] s_3.2; (((evalBinOp .eq a_keys (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq CVal.null (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn (fuel + 2)) [a_payload, a_keys, a_dict] h = (CVal.int 0))))

theorem c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_thm : c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_spec := by unfold c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_spec c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_fn; c_wp_loop

/-- Mirror of `Python/Python-ast.c:5943-5967` (`make_type`). -/
def c_Python_Python_ast_c_make_type_L5943_fn (fuel : Nat) : CFunc :=
  { name := "make_type"
    pyFile := "Python/Python-ast.c"
    lineStart := 5943
    lineEnd := 5967
    params := ["state", "type", "base", "fields", "num_fields", "doc"]
    body := (.seq (.callAssign "fnames" "PyTuple_New" [(.var "num_fields")]) (.seq (.ifElse (.unop .not (.var "fnames")) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "num_fields")) (.seq (.seq (.callAssign "field" "PyUnicode_InternFromString" [(.index (.var "fields") (.var "i"))]) (.seq (.ifElse (.unop .not (.var "field")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fnames")])) (.ret (.int 0))) .nop) (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "fnames"), (.var "i"), (.var "field")])))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.callAssign "result" "PyObject_CallFunction" [(.unop .addr (.var "PyType_Type")), (.str "s(O){OOOOOOOs}"), (.var "type"), (.var "base"), (.field (.var "state") "_fields"), (.var "fnames"), (.field (.var "state") "__match_args__")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "fnames")])) (.ret (.var "result"))))))) }

def c_Python_Python_ast_c_make_type_L5943_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat) (a_type : CVal) (a_base : CVal) (o_fields : Nat) (a_num_fields : CVal) (a_doc : CVal),
    (let s_1 := defaultCEnv "PyTuple_New" [a_num_fields] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_Python_ast_c_make_type_L5943_fn (fuel + 2)) [(CVal.ptr o_state), a_type, a_base, (CVal.ptr o_fields), a_num_fields, a_doc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_num_fields] h; let s_2 := defaultCEnv "PyObject_CallFunction" [(evalUnOp .addr CVal.null), (CVal.str "s(O){OOOOOOOs}"), a_type, a_base, (s_1.2.fields o_state "_fields"), s_1.1, (s_1.2.fields o_state "__match_args__")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_num_fields)).truthy = false → (callCFuncRet (c_Python_Python_ast_c_make_type_L5943_fn (fuel + 2)) [(CVal.ptr o_state), a_type, a_base, (CVal.ptr o_fields), a_num_fields, a_doc] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_num_fields] h; let s_2 := defaultCEnv "PyUnicode_InternFromString" [(s_1.2.arr o_fields 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_num_fields)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Python_Python_ast_c_make_type_L5943_fn (fuel + 2)) [(CVal.ptr o_state), a_type, a_base, (CVal.ptr o_fields), a_num_fields, a_doc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyTuple_New" [a_num_fields] h; let s_2 := defaultCEnv "PyUnicode_InternFromString" [(s_1.2.arr o_fields 0)] s_1.2; let s_3 := defaultCEnv "__cwp_PyTuple_SET_ITEM" [s_1.1, (CVal.int 0), s_2.1] s_2.2; let s_4 := defaultCEnv "PyObject_CallFunction" [(evalUnOp .addr CVal.null), (CVal.str "s(O){OOOOOOOs}"), a_type, a_base, (s_3.2.fields o_state "_fields"), s_1.1, (s_3.2.fields o_state "__match_args__")] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (CVal.int 0) a_num_fields)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_num_fields)).truthy = false → (callCFuncRet (c_Python_Python_ast_c_make_type_L5943_fn (fuel + 2)) [(CVal.ptr o_state), a_type, a_base, (CVal.ptr o_fields), a_num_fields, a_doc] h = s_4.1)))

theorem c_Python_Python_ast_c_make_type_L5943_thm : c_Python_Python_ast_c_make_type_L5943_spec := by unfold c_Python_Python_ast_c_make_type_L5943_spec c_Python_Python_ast_c_make_type_L5943_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:1840-1849` (`has_kwonlydefaults`). -/
def c_Python_symtable_c_has_kwonlydefaults_L1840_fn (fuel : Nat) : CFunc :=
  { name := "has_kwonlydefaults"
    pyFile := "Python/symtable.c"
    lineStart := 1840
    lineEnd := 1849
    params := ["kwonlyargs", "kw_defaults"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "kwonlyargs") (.int 0)) (.int 0) (.field (.var "kwonlyargs") "size"))) (.seq (.seq (.assignLocal "default_" (.index (.field (.var "kw_defaults") "typed_elements") (.var "i"))) (.ifElse (.var "default_") (.ret (.int 1)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_symtable_c_has_kwonlydefaults_L1840_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_kwonlyargs : Nat) (o_kw_defaults : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_symtable_c_has_kwonlydefaults_L1840_fn (fuel + 2)) [(CVal.ptr o_kwonlyargs), (CVal.ptr o_kw_defaults)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).1)).truthy = true → ((indexVal (if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).2.fields o_kw_defaults "typed_elements") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_symtable_c_has_kwonlydefaults_L1840_fn (fuel + 2)) [(CVal.ptr o_kwonlyargs), (CVal.ptr o_kw_defaults)] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).1)).truthy = true → ((indexVal (if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).2.fields o_kw_defaults "typed_elements") (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), (if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).2) else (((if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).2.fields o_kwonlyargs "size"), (if ((evalBinOp .eq (CVal.ptr o_kwonlyargs) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_kwonlyargs "size"), h)).2)).1)).truthy = false → (callCFuncRet (c_Python_symtable_c_has_kwonlydefaults_L1840_fn (fuel + 2)) [(CVal.ptr o_kwonlyargs), (CVal.ptr o_kw_defaults)] h = (CVal.int 0)))

theorem c_Python_symtable_c_has_kwonlydefaults_L1840_thm : c_Python_symtable_c_has_kwonlydefaults_L1840_spec := by unfold c_Python_symtable_c_has_kwonlydefaults_L1840_spec c_Python_symtable_c_has_kwonlydefaults_L1840_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:1871-1900` (`check_lazy_import_context`). -/
def c_Python_symtable_c_check_lazy_import_context_L1871_fn : CFunc :=
  { name := "check_lazy_import_context"
    pyFile := "Python/symtable.c"
    lineStart := 1871
    lineEnd := 1900
    params := ["st", "s", "import_type"]
    body := (.seq (.ifElse (.field (.field (.var "st") "st_cur") "ste_in_try_block") (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SyntaxError"), (.str "lazy %s not allowed inside try/except blocks"), (.var "import_type")])) (.seq (.exprStmt (.call "PyErr_RangedSyntaxLocationObject" [(.field (.var "st") "st_filename"), (.field (.opaque "compound_lit" []) "lineno"), (.binop .add (.field (.opaque "compound_lit" []) "col_offset") (.int 1)), (.field (.opaque "compound_lit" []) "end_lineno"), (.binop .add (.field (.opaque "compound_lit" []) "end_col_offset") (.int 1))])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "st") "st_cur") "ste_type") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SyntaxError"), (.str "lazy %s not allowed inside functions"), (.var "import_type")])) (.seq (.exprStmt (.call "PyErr_RangedSyntaxLocationObject" [(.field (.var "st") "st_filename"), (.field (.opaque "compound_lit" []) "lineno"), (.binop .add (.field (.opaque "compound_lit" []) "col_offset") (.int 1)), (.field (.opaque "compound_lit" []) "end_lineno"), (.binop .add (.field (.opaque "compound_lit" []) "end_col_offset") (.int 1))])) (.ret (.int 0)))) .nop) (.seq (.ifElse (.binop .eq (.field (.field (.var "st") "st_cur") "ste_type") (.int 1)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SyntaxError"), (.str "lazy %s not allowed inside classes"), (.var "import_type")])) (.seq (.exprStmt (.call "PyErr_RangedSyntaxLocationObject" [(.field (.var "st") "st_filename"), (.field (.opaque "compound_lit" []) "lineno"), (.binop .add (.field (.opaque "compound_lit" []) "col_offset") (.int 1)), (.field (.opaque "compound_lit" []) "end_lineno"), (.binop .add (.field (.opaque "compound_lit" []) "end_col_offset") (.int 1))])) (.ret (.int 0)))) .nop) (.ret (.int 1))))) }

def c_Python_symtable_c_check_lazy_import_context_L1871_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_s : CVal) (a_import_type : CVal),
    (((fieldVal h (h.fields o_st "st_cur") "ste_in_try_block")).truthy = true → ((callCFuncHeap c_Python_symtable_c_check_lazy_import_context_L1871_fn [(CVal.ptr o_st), a_s, a_import_type] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_check_lazy_import_context_L1871_fn [(CVal.ptr o_st), a_s, a_import_type] h = (CVal.int 0))) ∧
    (((fieldVal h (h.fields o_st "st_cur") "ste_in_try_block")).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_symtable_c_check_lazy_import_context_L1871_fn [(CVal.ptr o_st), a_s, a_import_type] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_check_lazy_import_context_L1871_fn [(CVal.ptr o_st), a_s, a_import_type] h = (CVal.int 0))) ∧
    (((fieldVal h (h.fields o_st "st_cur") "ste_in_try_block")).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 1))).truthy = true → ((callCFuncHeap c_Python_symtable_c_check_lazy_import_context_L1871_fn [(CVal.ptr o_st), a_s, a_import_type] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_check_lazy_import_context_L1871_fn [(CVal.ptr o_st), a_s, a_import_type] h = (CVal.int 0))) ∧
    (((fieldVal h (h.fields o_st "st_cur") "ste_in_try_block")).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 1))).truthy = false → (callCFuncRet c_Python_symtable_c_check_lazy_import_context_L1871_fn [(CVal.ptr o_st), a_s, a_import_type] h = (CVal.int 1)))

theorem c_Python_symtable_c_check_lazy_import_context_L1871_thm : c_Python_symtable_c_check_lazy_import_context_L1871_spec := by unfold c_Python_symtable_c_check_lazy_import_context_L1871_spec c_Python_symtable_c_check_lazy_import_context_L1871_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:2863-2874` (`symtable_visit_params`). -/
def c_Python_symtable_c_symtable_visit_params_L2863_fn (fuel : Nat) : CFunc :=
  { name := "symtable_visit_params"
    pyFile := "Python/symtable.c"
    lineStart := 2863
    lineEnd := 2874
    params := ["st", "args"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "args") (.int 0)) (.int 0) (.field (.var "args") "size"))) (.seq (.seq (.assignLocal "arg" (.index (.field (.var "args") "typed_elements") (.var "i"))) (.ifElse (.unop .not (.call "symtable_add_def" [(.var "st"), (.field (.var "arg") "arg"), (.binop .shl (.int 2) (.int 1)), (.opaque "compound_lit" [])])) (.ret (.int 0)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))) }

def c_Python_symtable_c_symtable_visit_params_L2863_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_st : CVal) (o_args : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_symtable_c_symtable_visit_params_L2863_fn (fuel + 2)) [a_st, (CVal.ptr o_args)] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "symtable_add_def" [a_st, (fieldVal (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).2.fields o_args "typed_elements") (CVal.int 0)) "arg"), (evalBinOp .shl (CVal.int 2) (CVal.int 1)), (CVal.opaque "compound_lit" [])] (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).1)).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet (c_Python_symtable_c_symtable_visit_params_L2863_fn (fuel + 2)) [a_st, (CVal.ptr o_args)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "symtable_add_def" [a_st, (fieldVal (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).2.fields o_args "typed_elements") (CVal.int 0)) "arg"), (evalBinOp .shl (CVal.int 2) (CVal.int 1)), (CVal.opaque "compound_lit" [])] (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).2; (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).1)).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), s_1.2) else ((s_1.2.fields o_args "size"), s_1.2)).1)).truthy = false → (callCFuncRet (c_Python_symtable_c_symtable_visit_params_L2863_fn (fuel + 2)) [a_st, (CVal.ptr o_args)] h = (CVal.int 1))))

theorem c_Python_symtable_c_symtable_visit_params_L2863_thm : c_Python_symtable_c_symtable_visit_params_L2863_spec := by unfold c_Python_symtable_c_symtable_visit_params_L2863_spec c_Python_symtable_c_symtable_visit_params_L2863_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:2931-2944` (`symtable_visit_argannotations`). -/
def c_Python_symtable_c_symtable_visit_argannotations_L2931_fn (fuel : Nat) : CFunc :=
  { name := "symtable_visit_argannotations"
    pyFile := "Python/symtable.c"
    lineStart := 2931
    lineEnd := 2944
    params := ["st", "args"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.ite (.binop .eq (.var "args") (.int 0)) (.int 0) (.field (.var "args") "size"))) (.seq (.seq (.assignLocal "arg" (.index (.field (.var "args") "typed_elements") (.var "i"))) (.ifElse (.field (.var "arg") "annotation") (.seq (.assignField (.field (.var "st") "st_cur") "ste_annotations_used" (.int 1)) (.ifElse (.unop .not (.call "symtable_visit_expr" [(.var "st"), (.field (.var "arg") "annotation")])) (.ret (.int 0)) .nop)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 1))) }

def c_Python_symtable_c_symtable_visit_argannotations_L2931_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_st : Nat) (o_args : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_args) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_args "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_symtable_c_symtable_visit_argannotations_L2931_fn (fuel + 2)) [(CVal.ptr o_st), (CVal.ptr o_args)] h = (CVal.int 1)))

theorem c_Python_symtable_c_symtable_visit_argannotations_L2931_thm : c_Python_symtable_c_symtable_visit_argannotations_L2931_spec := by unfold c_Python_symtable_c_symtable_visit_argannotations_L2931_spec c_Python_symtable_c_symtable_visit_argannotations_L2931_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:3026-3033` (`symtable_visit_withitem`). -/
def c_Python_symtable_c_symtable_visit_withitem_L3026_fn : CFunc :=
  { name := "symtable_visit_withitem"
    pyFile := "Python/symtable.c"
    lineStart := 3026
    lineEnd := 3033
    params := ["st", "item"]
    body := (.seq (.ifElse (.unop .not (.call "symtable_visit_expr" [(.var "st"), (.field (.var "item") "context_expr")])) (.ret (.int 0)) .nop) (.seq (.ifElse (.field (.var "item") "optional_vars") (.ifElse (.unop .not (.call "symtable_visit_expr" [(.var "st"), (.field (.var "item") "optional_vars")])) (.ret (.int 0)) .nop) .nop) (.ret (.int 1)))) }

def c_Python_symtable_c_symtable_visit_withitem_L3026_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_item : Nat),
    (let s_1 := defaultCEnv "symtable_visit_expr" [a_st, (h.fields o_item "context_expr")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_visit_withitem_L3026_fn [a_st, (CVal.ptr o_item)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "symtable_visit_expr" [a_st, (h.fields o_item "context_expr")] h; let s_2 := defaultCEnv "symtable_visit_expr" [a_st, (s_1.2.fields o_item "optional_vars")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((s_1.2.fields o_item "optional_vars")).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_visit_withitem_L3026_fn [a_st, (CVal.ptr o_item)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "symtable_visit_expr" [a_st, (h.fields o_item "context_expr")] h; let s_2 := defaultCEnv "symtable_visit_expr" [a_st, (s_1.2.fields o_item "optional_vars")] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((s_1.2.fields o_item "optional_vars")).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_visit_withitem_L3026_fn [a_st, (CVal.ptr o_item)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "symtable_visit_expr" [a_st, (h.fields o_item "context_expr")] h; (((evalUnOp .not s_1.1)).truthy = false → ((s_1.2.fields o_item "optional_vars")).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_visit_withitem_L3026_fn [a_st, (CVal.ptr o_item)] h = (CVal.int 1))))

theorem c_Python_symtable_c_symtable_visit_withitem_L3026_thm : c_Python_symtable_c_symtable_visit_withitem_L3026_spec := by unfold c_Python_symtable_c_symtable_visit_withitem_L3026_spec c_Python_symtable_c_symtable_visit_withitem_L3026_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:3101-3105` (`symtable_visit_keyword`). -/
def c_Python_symtable_c_symtable_visit_keyword_L3101_fn : CFunc :=
  { name := "symtable_visit_keyword"
    pyFile := "Python/symtable.c"
    lineStart := 3101
    lineEnd := 3105
    params := ["st", "k"]
    body := (.seq (.ifElse (.unop .not (.call "symtable_visit_expr" [(.var "st"), (.field (.var "k") "value")])) (.ret (.int 0)) .nop) (.ret (.int 1))) }

def c_Python_symtable_c_symtable_visit_keyword_L3101_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_k : Nat),
    (let s_1 := defaultCEnv "symtable_visit_expr" [a_st, (h.fields o_k "value")] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_visit_keyword_L3101_fn [a_st, (CVal.ptr o_k)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "symtable_visit_expr" [a_st, (h.fields o_k "value")] h; (((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_visit_keyword_L3101_fn [a_st, (CVal.ptr o_k)] h = (CVal.int 1))))

theorem c_Python_symtable_c_symtable_visit_keyword_L3101_thm : c_Python_symtable_c_symtable_visit_keyword_L3101_spec := by unfold c_Python_symtable_c_symtable_visit_keyword_L3101_spec c_Python_symtable_c_symtable_visit_keyword_L3101_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:3213-3238` (`symtable_raise_if_annotation_block`). -/
def c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn : CFunc :=
  { name := "symtable_raise_if_annotation_block"
    pyFile := "Python/symtable.c"
    lineStart := 3213
    lineEnd := 3238
    params := ["st", "name", "e"]
    body := (.seq (.assignLocal "type" (.field (.field (.var "st") "st_cur") "ste_type")) (.seq (.ifElse (.binop .eq (.var "type") (.int 3)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SyntaxError"), (.str "%s cannot be used within an annotation"), (.var "name")])) (.ifElse (.binop .eq (.var "type") (.int 6)) (.seq (.assignLocal "info" (.field (.field (.var "st") "st_cur") "ste_scope_info")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "info") (.int 0))])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SyntaxError"), (.str "%s cannot be used within %s"), (.var "name"), (.var "info")])))) (.ifElse (.binop .eq (.var "type") (.int 4)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "st") "st_cur") "ste_scope_info") (.int 0))])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SyntaxError"), (.str "%s cannot be used within a type alias"), (.var "name")]))) (.ifElse (.binop .eq (.var "type") (.int 5)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "st") "st_cur") "ste_scope_info") (.int 0))])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_SyntaxError"), (.str "%s cannot be used within the definition of a generic"), (.var "name")]))) (.ret (.int 1)))))) (.seq (.exprStmt (.call "PyErr_RangedSyntaxLocationObject" [(.field (.var "st") "st_filename"), (.field (.opaque "compound_lit" []) "lineno"), (.binop .add (.field (.opaque "compound_lit" []) "col_offset") (.int 1)), (.field (.opaque "compound_lit" []) "end_lineno"), (.binop .add (.field (.opaque "compound_lit" []) "end_col_offset") (.int 1))])) (.ret (.int 0))))) }

def c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_name : CVal) (a_e : CVal),
    (((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 3))).truthy = true → ((callCFuncHeap c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn [(CVal.ptr o_st), a_name, a_e] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn [(CVal.ptr o_st), a_name, a_e] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 3))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 6))).truthy = true → ((callCFuncHeap c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn [(CVal.ptr o_st), a_name, a_e] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn [(CVal.ptr o_st), a_name, a_e] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 3))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 6))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 4))).truthy = true → ((callCFuncHeap c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn [(CVal.ptr o_st), a_name, a_e] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn [(CVal.ptr o_st), a_name, a_e] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 3))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 6))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 4))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 5))).truthy = true → ((callCFuncHeap c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn [(CVal.ptr o_st), a_name, a_e] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn [(CVal.ptr o_st), a_name, a_e] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 3))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 6))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 4))).truthy = false → ((evalBinOp .eq (fieldVal h (h.fields o_st "st_cur") "ste_type") (CVal.int 5))).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn [(CVal.ptr o_st), a_name, a_e] h = (CVal.int 1)))

theorem c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_thm : c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_spec := by unfold c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_spec c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:3263-3288` (`_Py_SymtableStringObjectFlags`). -/
def c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_fn : CFunc :=
  { name := "_Py_SymtableStringObjectFlags"
    pyFile := "Python/symtable.c"
    lineStart := 3263
    lineEnd := 3288
    params := ["str", "filename", "start", "flags", "module"]
    body := (.seq (.callAssign "arena" "_PyArena_New" []) (.seq (.ifElse (.binop .eq (.var "arena") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "mod" "_PyParser_ASTFromString" [(.var "str"), (.var "filename"), (.var "start"), (.var "flags"), (.var "arena"), (.var "module")]) (.seq (.ifElse (.binop .eq (.var "mod") (.int 0)) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "_PyFuture_FromAST" [(.var "mod"), (.var "filename"), (.unop .addr (.var "future"))])) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "future") "ff_features" (.binop .bor (.field (.var "future") "ff_features") (.field (.var "flags") "cf_flags"))) (.seq (.callAssign "st" "_PySymtable_Build" [(.var "mod"), (.var "filename"), (.unop .addr (.var "future"))]) (.seq (.exprStmt (.call "_PyArena_Free" [(.var "arena")])) (.ret (.var "st")))))))))) }

def c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_filename : CVal) (a_start : CVal) (o_flags : Nat) (a_module : CVal),
    (let s_1 := defaultCEnv "_PyArena_New" [] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_fn [a_str, a_filename, a_start, (CVal.ptr o_flags), a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArena_New" [] h; let s_2 := defaultCEnv "_PyParser_ASTFromString" [a_str, a_filename, a_start, (CVal.ptr o_flags), s_1.1, a_module] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_fn [a_str, a_filename, a_start, (CVal.ptr o_flags), a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArena_New" [] h; let s_2 := defaultCEnv "_PyParser_ASTFromString" [a_str, a_filename, a_start, (CVal.ptr o_flags), s_1.1, a_module] s_1.2; let s_3 := defaultCEnv "_PyFuture_FromAST" [s_2.1, a_filename, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_fn [a_str, a_filename, a_start, (CVal.ptr o_flags), a_module] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyArena_New" [] h; let s_2 := defaultCEnv "_PyParser_ASTFromString" [a_str, a_filename, a_start, (CVal.ptr o_flags), s_1.1, a_module] s_1.2; let s_3 := defaultCEnv "_PyFuture_FromAST" [s_2.1, a_filename, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "_PySymtable_Build" [s_2.1, a_filename, (evalUnOp .addr CVal.null)] (setFieldVal s_3.2 CVal.null "ff_features" (evalBinOp .bor (fieldVal s_3.2 CVal.null "ff_features") (s_3.2.fields o_flags "cf_flags"))); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_fn [a_str, a_filename, a_start, (CVal.ptr o_flags), a_module] h = s_4.1)))

theorem c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_thm : c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_spec := by unfold c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_spec c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_fn; c_wp_loop

/-- Mirror of `Python/symtable.c:3311-3329` (`_Py_IsPrivateName`). -/
def c_Python_symtable_c__Py_IsPrivateName_L3311_fn : CFunc :=
  { name := "_Py_IsPrivateName"
    pyFile := "Python/symtable.c"
    lineStart := 3311
    lineEnd := 3329
    params := ["ident"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "ident")]), (.binop .shl (.int 1) (.int 28))])) (.ret (.int 0)) .nop) (.seq (.callAssign "nlen" "__cwp_PyUnicode_GET_LENGTH" [(.var "ident")]) (.seq (.ifElse (.binop .or (.binop .or (.binop .lt (.var "nlen") (.int 3)) (.binop .ne (.call "PyUnicode_READ_CHAR" [(.var "ident"), (.int 0)]) (.int 95))) (.binop .ne (.call "PyUnicode_READ_CHAR" [(.var "ident"), (.int 1)]) (.int 95))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .eq (.call "PyUnicode_READ_CHAR" [(.var "ident"), (.binop .sub (.var "nlen") (.int 1))]) (.int 95)) (.binop .eq (.call "PyUnicode_READ_CHAR" [(.var "ident"), (.binop .sub (.var "nlen") (.int 2))]) (.int 95))) (.ret (.int 0)) .nop) (.ret (.int 1)))))) }

def c_Python_symtable_c__Py_IsPrivateName_L3311_spec : Prop :=
  ∀ (h : CHeap) (o_ident : Nat),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_ident "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_symtable_c__Py_IsPrivateName_L3311_fn [(CVal.ptr o_ident)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_ident "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (CVal.int 1)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .lt (s_1.2.fields o_ident "__size__") (CVal.int 3)) (evalBinOp .ne s_2.1 (CVal.int 95))) (evalBinOp .ne s_3.1 (CVal.int 95)))).truthy = true → (callCFuncRet c_Python_symtable_c__Py_IsPrivateName_L3311_fn [(CVal.ptr o_ident)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_ident "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (evalBinOp .sub (s_1.2.fields o_ident "__size__") (CVal.int 1))] s_3.2; let s_5 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (evalBinOp .sub (s_1.2.fields o_ident "__size__") (CVal.int 2))] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .lt (s_1.2.fields o_ident "__size__") (CVal.int 3)) (evalBinOp .ne s_2.1 (CVal.int 95))) (evalBinOp .ne s_3.1 (CVal.int 95)))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (CVal.int 95)) (evalBinOp .eq s_5.1 (CVal.int 95)))).truthy = true → (callCFuncRet c_Python_symtable_c__Py_IsPrivateName_L3311_fn [(CVal.ptr o_ident)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_ident "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (CVal.int 1)] s_2.2; let s_4 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (evalBinOp .sub (s_1.2.fields o_ident "__size__") (CVal.int 1))] s_3.2; let s_5 := defaultCEnv "PyUnicode_READ_CHAR" [(CVal.ptr o_ident), (evalBinOp .sub (s_1.2.fields o_ident "__size__") (CVal.int 2))] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .or (evalBinOp .or (evalBinOp .lt (s_1.2.fields o_ident "__size__") (CVal.int 3)) (evalBinOp .ne s_2.1 (CVal.int 95))) (evalBinOp .ne s_3.1 (CVal.int 95)))).truthy = false → ((evalBinOp .and (evalBinOp .eq s_4.1 (CVal.int 95)) (evalBinOp .eq s_5.1 (CVal.int 95)))).truthy = false → (callCFuncRet c_Python_symtable_c__Py_IsPrivateName_L3311_fn [(CVal.ptr o_ident)] h = (CVal.int 1))))

theorem c_Python_symtable_c__Py_IsPrivateName_L3311_thm : c_Python_symtable_c__Py_IsPrivateName_L3311_spec := by unfold c_Python_symtable_c__Py_IsPrivateName_L3311_spec c_Python_symtable_c__Py_IsPrivateName_L3311_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:49-69` (`get_isolation_level`). -/
def c_Modules__sqlite_connection_c_get_isolation_level_L49_fn (fuel : Nat) : CFunc :=
  { name := "get_isolation_level"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 49
    lineEnd := 69
    params := ["level"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "allowed_levels" (.opaque "init_list" [(.str ""), (.str "DEFERRED"), (.str "IMMEDIATE"), (.str "EXCLUSIVE")])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.index (.var "allowed_levels") (.var "i")) (.int 0)) (.seq (.seq (.assignLocal "candidate" (.index (.var "allowed_levels") (.var "i"))) (.ifElse (.binop .eq (.call "sqlite3_stricmp" [(.var "level"), (.var "candidate")]) (.int 0)) (.ret (.var "candidate")) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "isolation_level string must be '', 'DEFERRED', 'IMMEDIATE', or 'EXCLUSIVE'")])) (.ret (.int 0)))))) }

def c_Modules__sqlite_connection_c_get_isolation_level_L49_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_level : CVal),
    (((evalBinOp .ne (indexVal h (CVal.opaque "init_list" [(CVal.str ""), (CVal.str "DEFERRED"), (CVal.str "IMMEDIATE"), (CVal.str "EXCLUSIVE")]) (CVal.int 0)) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__sqlite_connection_c_get_isolation_level_L49_fn (fuel + 2)) [a_level] h).exc.isSome = true ∧ callCFuncRet (c_Modules__sqlite_connection_c_get_isolation_level_L49_fn (fuel + 2)) [a_level] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "sqlite3_stricmp" [a_level, (indexVal h (CVal.opaque "init_list" [(CVal.str ""), (CVal.str "DEFERRED"), (CVal.str "IMMEDIATE"), (CVal.str "EXCLUSIVE")]) (CVal.int 0))] h; (((evalBinOp .ne (indexVal h (CVal.opaque "init_list" [(CVal.str ""), (CVal.str "DEFERRED"), (CVal.str "IMMEDIATE"), (CVal.str "EXCLUSIVE")]) (CVal.int 0)) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__sqlite_connection_c_get_isolation_level_L49_fn (fuel + 2)) [a_level] h = (indexVal h (CVal.opaque "init_list" [(CVal.str ""), (CVal.str "DEFERRED"), (CVal.str "IMMEDIATE"), (CVal.str "EXCLUSIVE")]) (CVal.int 0))))) ∧
    (let s_1 := defaultCEnv "sqlite3_stricmp" [a_level, (indexVal h (CVal.opaque "init_list" [(CVal.str ""), (CVal.str "DEFERRED"), (CVal.str "IMMEDIATE"), (CVal.str "EXCLUSIVE")]) (CVal.int 0))] h; (((evalBinOp .ne (indexVal h (CVal.opaque "init_list" [(CVal.str ""), (CVal.str "DEFERRED"), (CVal.str "IMMEDIATE"), (CVal.str "EXCLUSIVE")]) (CVal.int 0)) (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (indexVal s_1.2 (CVal.opaque "init_list" [(CVal.str ""), (CVal.str "DEFERRED"), (CVal.str "IMMEDIATE"), (CVal.str "EXCLUSIVE")]) (evalBinOp .add (CVal.int 0) (CVal.int 1))) (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__sqlite_connection_c_get_isolation_level_L49_fn (fuel + 2)) [a_level] h).exc.isSome = true ∧ callCFuncRet (c_Modules__sqlite_connection_c_get_isolation_level_L49_fn (fuel + 2)) [a_level] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_get_isolation_level_L49_thm : c_Modules__sqlite_connection_c_get_isolation_level_L49_spec := by unfold c_Modules__sqlite_connection_c_get_isolation_level_L49_spec c_Modules__sqlite_connection_c_get_isolation_level_L49_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:72-94` (`isolation_level_converter`). -/
def c_Modules__sqlite_connection_c_isolation_level_converter_L72_fn : CFunc :=
  { name := "isolation_level_converter"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 72
    lineEnd := 94
    params := ["str_or_none", "result"]
    body := (.seq (.ifElse (.binop .eq (.var "str_or_none") (.unop .addr (.opaque "Py_None" []))) (.exprStmt (.int 0)) (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "str_or_none")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.callAssign "str" "_PyUnicode_AsUTF8NoNUL" [(.var "str_or_none")]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "level" "get_isolation_level" [(.var "str")]) (.seq (.ifElse (.binop .eq (.var "level") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.var "level")))))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "isolation_level must be str or None")])) (.ret (.int 0))))) (.ret (.int 1))) }

def c_Modules__sqlite_connection_c_isolation_level_converter_L72_spec : Prop :=
  ∀ (h : CHeap) (a_str_or_none : CVal) (a_result : CVal),
    (((evalBinOp .eq a_str_or_none (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_isolation_level_converter_L72_fn [a_str_or_none, a_result] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_str_or_none] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_str_or_none] s_2.2; (((evalBinOp .eq a_str_or_none (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_isolation_level_converter_L72_fn [a_str_or_none, a_result] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_str_or_none] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_str_or_none] s_2.2; let s_4 := defaultCEnv "get_isolation_level" [s_3.1] s_3.2; (((evalBinOp .eq a_str_or_none (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_isolation_level_converter_L72_fn [a_str_or_none, a_result] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_str_or_none] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "_PyUnicode_AsUTF8NoNUL" [a_str_or_none] s_2.2; let s_4 := defaultCEnv "get_isolation_level" [s_3.1] s_3.2; (((evalBinOp .eq a_str_or_none (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_isolation_level_converter_L72_fn [a_str_or_none, a_result] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_str_or_none] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .eq a_str_or_none (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_2.1).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_isolation_level_converter_L72_fn [a_str_or_none, a_result] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_isolation_level_converter_L72_fn [a_str_or_none, a_result] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_isolation_level_converter_L72_thm : c_Modules__sqlite_connection_c_isolation_level_converter_L72_spec := by unfold c_Modules__sqlite_connection_c_isolation_level_converter_L72_spec c_Modules__sqlite_connection_c_isolation_level_converter_L72_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:97-123` (`autocommit_converter`). -/
def c_Modules__sqlite_connection_c_autocommit_converter_L97_fn : CFunc :=
  { name := "autocommit_converter"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 97
    lineEnd := 123
    params := ["val", "result"]
    body := (.seq (.ifElse (.binop .eq (.var "val") (.unop .addr (.bool true))) (.seq (.exprStmt (.int 1)) (.ret (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.var "val") (.unop .addr (.bool false))) (.seq (.exprStmt (.int 0)) (.ret (.int 1))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "val")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.callAssign "value" "PyLong_AsLongAndOverflow" [(.var "val"), (.unop .addr (.var "overflow"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "value") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.ifElse (.binop .and (.unop .not (.var "overflow")) (.binop .eq (.var "value") (.unop .neg (.int 1)))) (.seq (.exprStmt (.int (-1))) (.ret (.int 1))) .nop))) .nop) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "autocommit must be True, False, or sqlite3.LEGACY_TRANSACTION_CONTROL")])) (.ret (.int 0)))))) }

def c_Modules__sqlite_connection_c_autocommit_converter_L97_spec : Prop :=
  ∀ (h : CHeap) (a_val : CVal) (a_result : CVal),
    (((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool true)))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_autocommit_converter_L97_fn [a_val, a_result] h = (CVal.int 1))) ∧
    (((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool true)))).truthy = false → ((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool false)))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_autocommit_converter_L97_fn [a_val, a_result] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_val] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "PyLong_AsLongAndOverflow" [a_val, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool true)))).truthy = false → ((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool false)))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) s_4.1)).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_autocommit_converter_L97_fn [a_val, a_result] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_val] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "PyLong_AsLongAndOverflow" [a_val, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool true)))).truthy = false → ((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool false)))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) s_4.1)).truthy = false → ((evalBinOp .and (evalUnOp .not CVal.null) (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_autocommit_converter_L97_fn [a_val, a_result] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_val] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; let s_3 := defaultCEnv "PyLong_AsLongAndOverflow" [a_val, (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool true)))).truthy = false → ((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool false)))).truthy = false → (s_2.1).truthy = true → ((evalBinOp .and (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))) s_4.1)).truthy = false → ((evalBinOp .and (evalUnOp .not CVal.null) (evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1))))).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_autocommit_converter_L97_fn [a_val, a_result] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_autocommit_converter_L97_fn [a_val, a_result] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_val] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool true)))).truthy = false → ((evalBinOp .eq a_val (evalUnOp .addr (CVal.bool false)))).truthy = false → (s_2.1).truthy = false → ((callCFuncHeap c_Modules__sqlite_connection_c_autocommit_converter_L97_fn [a_val, a_result] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_connection_c_autocommit_converter_L97_fn [a_val, a_result] h = (CVal.int 0))))

theorem c_Modules__sqlite_connection_c_autocommit_converter_L97_thm : c_Modules__sqlite_connection_c_autocommit_converter_L97_spec := by unfold c_Modules__sqlite_connection_c_autocommit_converter_L97_spec c_Modules__sqlite_connection_c_autocommit_converter_L97_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/connection.c:159-179` (`new_statement_cache`). -/
def c_Modules__sqlite_connection_c_new_statement_cache_L159_fn : CFunc :=
  { name := "new_statement_cache"
    pyFile := "Modules/_sqlite/connection.c"
    lineStart := 159
    lineEnd := 179
    params := ["self", "state", "maxsize"]
    body := (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.call "PyLong_FromLong" [(.var "maxsize")])])) (.seq (.ifElse (.binop .eq (.index (.var "args") (.int 1)) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "lru_cache" (.field (.var "state") "lru_cache")) (.seq (.assignLocal "nargsf" (.binop .bor (.int 1) (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.seq (.callAssign "inner" "PyObject_Vectorcall" [(.var "lru_cache"), (.binop .add (.var "args") (.int 1)), (.var "nargsf"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.index (.var "args") (.int 1))])) (.seq (.ifElse (.binop .eq (.var "inner") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignIndex (.var "args") (.int 1) (.var "self")) (.seq (.assignLocal "nargsf" (.binop .bor (.int 1) (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.seq (.callAssign "res" "PyObject_Vectorcall" [(.var "inner"), (.binop .add (.var "args") (.int 1)), (.var "nargsf"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "inner")])) (.ret (.var "res"))))))))))))) }

def c_Modules__sqlite_connection_c_new_statement_cache_L159_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_state : Nat) (i_maxsize : Int),
    (let s_1 := defaultCEnv "PyLong_FromLong" [(CVal.int i_maxsize)] h; (((evalBinOp .eq (indexVal s_1.2 (CVal.opaque "init_list" [(CVal.int 0), s_1.1]) (CVal.int 1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_new_statement_cache_L159_fn [a_self, (CVal.ptr o_state), (CVal.int i_maxsize)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [(CVal.int i_maxsize)] h; let s_2 := defaultCEnv "PyObject_Vectorcall" [(s_1.2.fields o_state "lru_cache"), (evalBinOp .add (CVal.opaque "init_list" [(CVal.int 0), s_1.1]) (CVal.int 1)), (evalBinOp .bor (CVal.int 1) (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), (CVal.int 0)] s_1.2; (((evalBinOp .eq (indexVal s_1.2 (CVal.opaque "init_list" [(CVal.int 0), s_1.1]) (CVal.int 1)) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_connection_c_new_statement_cache_L159_fn [a_self, (CVal.ptr o_state), (CVal.int i_maxsize)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyLong_FromLong" [(CVal.int i_maxsize)] h; let s_2 := defaultCEnv "PyObject_Vectorcall" [(s_1.2.fields o_state "lru_cache"), (evalBinOp .add (CVal.opaque "init_list" [(CVal.int 0), s_1.1]) (CVal.int 1)), (evalBinOp .bor (CVal.int 1) (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(indexVal s_2.2 (CVal.opaque "init_list" [(CVal.int 0), s_1.1]) (CVal.int 1))] s_2.2; let s_4 := defaultCEnv "PyObject_Vectorcall" [s_2.1, (evalBinOp .add (CVal.opaque "init_list" [(CVal.int 0), s_1.1]) (CVal.int 1)), (evalBinOp .bor (CVal.int 1) (evalBinOp .shl (CVal.int 1) (evalBinOp .sub (evalBinOp .mul (CVal.int 8) (CVal.opaque "sizeof_size_t" [])) (CVal.int 1)))), (CVal.int 0)] (setIndexVal s_3.2 (CVal.opaque "init_list" [(CVal.int 0), s_1.1]) (CVal.int 1) a_self); (((evalBinOp .eq (indexVal s_1.2 (CVal.opaque "init_list" [(CVal.int 0), s_1.1]) (CVal.int 1)) (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_connection_c_new_statement_cache_L159_fn [a_self, (CVal.ptr o_state), (CVal.int i_maxsize)] h = s_4.1)))

theorem c_Modules__sqlite_connection_c_new_statement_cache_L159_thm : c_Modules__sqlite_connection_c_new_statement_cache_L159_spec := by unfold c_Modules__sqlite_connection_c_new_statement_cache_L159_spec c_Modules__sqlite_connection_c_new_statement_cache_L159_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Python-instrumentation-c-allocate-instrumentation-data-L1691"
    pyFile := "Python/instrumentation.c"
    pyFns := ["allocate_instrumentation_data"]
    statement := "allocate_instrumentation_data satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/instrumentation.c:1691-1712"
    status := .proven
    prop := ``c_Python_instrumentation_c_allocate_instrumentation_data_L1691_spec
    thm := some ``c_Python_instrumentation_c_allocate_instrumentation_data_L1691_thm },
  { id := "c-wp-Python-instrumentation-c-instrument-all-executing-code-objects-L1985"
    pyFile := "Python/instrumentation.c"
    pyFns := ["instrument_all_executing_code_objects"]
    statement := "instrument_all_executing_code_objects satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/instrumentation.c:1985-2005"
    status := .proven
    prop := ``c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_spec
    thm := some ``c_Python_instrumentation_c_instrument_all_executing_code_objects_L1985_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-SetEvents-L2048"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_PyMonitoring_SetEvents"]
    statement := "_PyMonitoring_SetEvents satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/instrumentation.c:2048-2074"
    status := .proven
    prop := ``c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_spec
    thm := some ``c_Python_instrumentation_c__PyMonitoring_SetEvents_L2048_thm },
  { id := "c-wp-Python-instrumentation-c-monitoring-use-tool-id-impl-L2194"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitoring_use_tool_id_impl"]
    statement := "monitoring_use_tool_id_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/instrumentation.c:2194-2211"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_spec
    thm := some ``c_Python_instrumentation_c_monitoring_use_tool_id_impl_L2194_thm },
  { id := "c-wp-Python-instrumentation-c-monitors-equals-L204"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitors_equals"]
    statement := "monitors_equals satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/instrumentation.c:204-212"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitors_equals_L204_spec
    thm := some ``c_Python_instrumentation_c_monitors_equals_L204_thm },
  { id := "c-wp-Python-instrumentation-c-monitors-are-empty-L253"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitors_are_empty"]
    statement := "monitors_are_empty satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/instrumentation.c:253-261"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitors_are_empty_L253_spec
    thm := some ``c_Python_instrumentation_c_monitors_are_empty_L253_thm },
  { id := "c-wp-Python-instrumentation-c-multiple-tools-L264"
    pyFile := "Python/instrumentation.c"
    pyFns := ["multiple_tools"]
    statement := "multiple_tools satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/instrumentation.c:264-272"
    status := .proven
    prop := ``c_Python_instrumentation_c_multiple_tools_L264_spec
    thm := some ``c_Python_instrumentation_c_multiple_tools_L264_thm },
  { id := "c-wp-Python-instrumentation-c-get-line-delta-L352"
    pyFile := "Python/instrumentation.c"
    pyFns := ["get_line_delta"]
    statement := "get_line_delta satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/instrumentation.c:352-365"
    status := .proven
    prop := ``c_Python_instrumentation_c_get_line_delta_L352_spec
    thm := some ``c_Python_instrumentation_c_get_line_delta_L352_thm },
  { id := "c-wp-Python-instrumentation-c-de-instrument-line-L708"
    pyFile := "Python/instrumentation.c"
    pyFns := ["de_instrument_line"]
    statement := "de_instrument_line satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/instrumentation.c:708-726"
    status := .proven
    prop := ``c_Python_instrumentation_c_de_instrument_line_L708_spec
    thm := some ``c_Python_instrumentation_c_de_instrument_line_L708_thm },
  { id := "c-wp-Python-instrumentation-c-add-line-tools-L916"
    pyFile := "Python/instrumentation.c"
    pyFns := ["add_line_tools"]
    statement := "add_line_tools satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instrumentation.c:916-930"
    status := .proven
    prop := ``c_Python_instrumentation_c_add_line_tools_L916_spec
    thm := some ``c_Python_instrumentation_c_add_line_tools_L916_thm },
  { id := "c-wp-Python-instrumentation-c-call-one-instrument-L978"
    pyFile := "Python/instrumentation.c"
    pyFns := ["call_one_instrument"]
    statement := "call_one_instrument satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/instrumentation.c:978-1003"
    status := .proven
    prop := ``c_Python_instrumentation_c_call_one_instrument_L978_spec
    thm := some ``c_Python_instrumentation_c_call_one_instrument_L978_thm },
  { id := "c-wp-Python-instrumentation-c-set-version-raw-L1041"
    pyFile := "Python/instrumentation.c"
    pyFns := ["set_version_raw"]
    statement := "set_version_raw satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/instrumentation.c:1041-1048"
    status := .proven
    prop := ``c_Python_instrumentation_c_set_version_raw_L1041_spec
    thm := some ``c_Python_instrumentation_c_set_version_raw_L1041_thm },
  { id := "c-wp-Python-Python-ast-c-add-attributes-L5970"
    pyFile := "Python/Python-ast.c"
    pyFns := ["add_attributes"]
    statement := "add_attributes satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/Python-ast.c:5970-5987"
    status := .proven
    prop := ``c_Python_Python_ast_c_add_attributes_L5970_spec
    thm := some ``c_Python_Python_ast_c_add_attributes_L5970_thm },
  { id := "c-wp-Python-Python-ast-c-ast2obj-list-L5991"
    pyFile := "Python/Python-ast.c"
    pyFns := ["ast2obj_list"]
    statement := "ast2obj_list satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/Python-ast.c:5991-6008"
    status := .proven
    prop := ``c_Python_Python_ast_c_ast2obj_list_L5991_spec
    thm := some ``c_Python_Python_ast_c_ast2obj_list_L5991_thm },
  { id := "c-wp-Python-Python-ast-c-obj2ast-boolop-L15753"
    pyFile := "Python/Python-ast.c"
    pyFns := ["obj2ast_boolop"]
    statement := "obj2ast_boolop satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/Python-ast.c:15753-15777"
    status := .proven
    prop := ``c_Python_Python_ast_c_obj2ast_boolop_L15753_spec
    thm := some ``c_Python_Python_ast_c_obj2ast_boolop_L15753_thm },
  { id := "c-wp-Python-Python-ast-c-PyAST-obj2mod-L18496"
    pyFile := "Python/Python-ast.c"
    pyFns := ["PyAST_obj2mod"]
    statement := "PyAST_obj2mod satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/Python-ast.c:18496-18516"
    status := .proven
    prop := ``c_Python_Python_ast_c_PyAST_obj2mod_L18496_spec
    thm := some ``c_Python_Python_ast_c_PyAST_obj2mod_L18496_thm },
  { id := "c-wp-Python-instrumentation-c-monitoring-restart-events-impl-L2483"
    pyFile := "Python/instrumentation.c"
    pyFns := ["monitoring_restart_events_impl"]
    statement := "monitoring_restart_events_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/instrumentation.c:2483-2513"
    status := .proven
    prop := ``c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_spec
    thm := some ``c_Python_instrumentation_c_monitoring_restart_events_impl_L2483_thm },
  { id := "c-wp-Python-instrumentation-c-PyMonitoring-EnterScope-L2694"
    pyFile := "Python/instrumentation.c"
    pyFns := ["PyMonitoring_EnterScope"]
    statement := "PyMonitoring_EnterScope satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/instrumentation.c:2694-2709"
    status := .proven
    prop := ``c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_spec
    thm := some ``c_Python_instrumentation_c_PyMonitoring_EnterScope_L2694_thm },
  { id := "c-wp-Python-instrumentation-c-int-triple-L3125"
    pyFile := "Python/instrumentation.c"
    pyFns := ["int_triple"]
    statement := "int_triple satisfies exact postconditions on all 8 branch path(s)"
    source := "Python/instrumentation.c:3125-3147"
    status := .proven
    prop := ``c_Python_instrumentation_c_int_triple_L3125_spec
    thm := some ``c_Python_instrumentation_c_int_triple_L3125_thm },
  { id := "c-wp-Python-instrumentation-c-branchesiter-next-L3150"
    pyFile := "Python/instrumentation.c"
    pyFns := ["branchesiter_next"]
    statement := "branchesiter_next satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/instrumentation.c:3150-3190"
    status := .proven
    prop := ``c_Python_instrumentation_c_branchesiter_next_L3150_spec
    thm := some ``c_Python_instrumentation_c_branchesiter_next_L3150_thm },
  { id := "c-wp-Python-Python-ast-c-ast-type-replace-update-payload-L5573"
    pyFile := "Python/Python-ast.c"
    pyFns := ["ast_type_replace_update_payload"]
    statement := "ast_type_replace_update_payload satisfies universal fuel bounded-unroll postconditions on 7 loop path(s)"
    source := "Python/Python-ast.c:5573-5610"
    status := .proven
    prop := ``c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_spec
    thm := some ``c_Python_Python_ast_c_ast_type_replace_update_payload_L5573_thm },
  { id := "c-wp-Python-Python-ast-c-make-type-L5943"
    pyFile := "Python/Python-ast.c"
    pyFns := ["make_type"]
    statement := "make_type satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/Python-ast.c:5943-5967"
    status := .proven
    prop := ``c_Python_Python_ast_c_make_type_L5943_spec
    thm := some ``c_Python_Python_ast_c_make_type_L5943_thm },
  { id := "c-wp-Python-symtable-c-has-kwonlydefaults-L1840"
    pyFile := "Python/symtable.c"
    pyFns := ["has_kwonlydefaults"]
    statement := "has_kwonlydefaults satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/symtable.c:1840-1849"
    status := .proven
    prop := ``c_Python_symtable_c_has_kwonlydefaults_L1840_spec
    thm := some ``c_Python_symtable_c_has_kwonlydefaults_L1840_thm },
  { id := "c-wp-Python-symtable-c-check-lazy-import-context-L1871"
    pyFile := "Python/symtable.c"
    pyFns := ["check_lazy_import_context"]
    statement := "check_lazy_import_context satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/symtable.c:1871-1900"
    status := .proven
    prop := ``c_Python_symtable_c_check_lazy_import_context_L1871_spec
    thm := some ``c_Python_symtable_c_check_lazy_import_context_L1871_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-params-L2863"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_params"]
    statement := "symtable_visit_params satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/symtable.c:2863-2874"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_params_L2863_spec
    thm := some ``c_Python_symtable_c_symtable_visit_params_L2863_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-argannotations-L2931"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_argannotations"]
    statement := "symtable_visit_argannotations satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Python/symtable.c:2931-2944"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_argannotations_L2931_spec
    thm := some ``c_Python_symtable_c_symtable_visit_argannotations_L2931_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-withitem-L3026"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_withitem"]
    statement := "symtable_visit_withitem satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/symtable.c:3026-3033"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_withitem_L3026_spec
    thm := some ``c_Python_symtable_c_symtable_visit_withitem_L3026_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-keyword-L3101"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_keyword"]
    statement := "symtable_visit_keyword satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/symtable.c:3101-3105"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_keyword_L3101_spec
    thm := some ``c_Python_symtable_c_symtable_visit_keyword_L3101_thm },
  { id := "c-wp-Python-symtable-c-symtable-raise-if-annotation-block-L3213"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_raise_if_annotation_block"]
    statement := "symtable_raise_if_annotation_block satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/symtable.c:3213-3238"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_spec
    thm := some ``c_Python_symtable_c_symtable_raise_if_annotation_block_L3213_thm },
  { id := "c-wp-Python-symtable-c-Py-SymtableStringObjectFlags-L3263"
    pyFile := "Python/symtable.c"
    pyFns := ["_Py_SymtableStringObjectFlags"]
    statement := "_Py_SymtableStringObjectFlags satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/symtable.c:3263-3288"
    status := .proven
    prop := ``c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_spec
    thm := some ``c_Python_symtable_c__Py_SymtableStringObjectFlags_L3263_thm },
  { id := "c-wp-Python-symtable-c-Py-IsPrivateName-L3311"
    pyFile := "Python/symtable.c"
    pyFns := ["_Py_IsPrivateName"]
    statement := "_Py_IsPrivateName satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/symtable.c:3311-3329"
    status := .proven
    prop := ``c_Python_symtable_c__Py_IsPrivateName_L3311_spec
    thm := some ``c_Python_symtable_c__Py_IsPrivateName_L3311_thm },
  { id := "c-wp-Modules-sqlite-connection-c-get-isolation-level-L49"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["get_isolation_level"]
    statement := "get_isolation_level satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_sqlite/connection.c:49-69"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_get_isolation_level_L49_spec
    thm := some ``c_Modules__sqlite_connection_c_get_isolation_level_L49_thm },
  { id := "c-wp-Modules-sqlite-connection-c-isolation-level-converter-L72"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["isolation_level_converter"]
    statement := "isolation_level_converter satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_sqlite/connection.c:72-94"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_isolation_level_converter_L72_spec
    thm := some ``c_Modules__sqlite_connection_c_isolation_level_converter_L72_thm },
  { id := "c-wp-Modules-sqlite-connection-c-autocommit-converter-L97"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["autocommit_converter"]
    statement := "autocommit_converter satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_sqlite/connection.c:97-123"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_autocommit_converter_L97_spec
    thm := some ``c_Modules__sqlite_connection_c_autocommit_converter_L97_thm },
  { id := "c-wp-Modules-sqlite-connection-c-new-statement-cache-L159"
    pyFile := "Modules/_sqlite/connection.c"
    pyFns := ["new_statement_cache"]
    statement := "new_statement_cache satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/connection.c:159-179"
    status := .proven
    prop := ``c_Modules__sqlite_connection_c_new_statement_cache_L159_spec
    thm := some ``c_Modules__sqlite_connection_c_new_statement_cache_L159_thm }
]

end PyLean.CWP.CWave24f
