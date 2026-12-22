import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpchannelsmodule.c:3127-3183` (`channelsmod_send`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_fn : CFunc :=
  { name := "channelsmod_send"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3127
    lineEnd := 3183
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.str "obj"), (.str "unboundop"), (.str "fallback")])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.assignLocal "unboundarg" (.unop .neg (.int 1))) (.seq (.assignLocal "fallbackarg" (.unop .neg (.int 1))) (.seq (.assignLocal "blocking" (.int 1)) (.seq (.assignLocal "timeout_obj" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&O|ii$pO:channel_send"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data")), (.unop .addr (.var "obj"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.ifElse (.binop .lt (.call "PyThread_ParseTimeoutArg" [(.var "timeout_obj"), (.var "blocking"), (.unop .addr (.var "timeout"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "defaults" (.opaque "init_list" [(.unop .neg (.int 1)), (.unop .neg (.int 1))])) (.seq (.ifElse (.binop .or (.binop .lt (.var "unboundarg") (.int 0)) (.binop .lt (.var "fallbackarg") (.int 0))) (.seq (.callAssign "err" "channel_get_defaults" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.unop .addr (.var "defaults"))]) (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_unboundop" [(.var "unboundarg"), (.field (.var "defaults") "unboundop"), (.unop .addr (.var "unboundop"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_fallback" [(.var "fallbackarg"), (.field (.var "defaults") "fallback"), (.unop .addr (.var "fallback"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "err" (.int 0)) (.seq (.ifElse (.var "blocking") (.callAssign "err" "channel_send_wait" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.var "obj"), (.var "unboundop"), (.var "timeout"), (.var "fallback")]) (.callAssign "err" "channel_send" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.var "obj"), (.int 0), (.var "unboundop"), (.var "fallback")])) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))))))))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&O|ii$pO:channel_send"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "obj"), (CVal.str "unboundop"), (CVal.str "fallback")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&O|ii$pO:channel_send"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "obj"), (CVal.str "unboundop"), (CVal.str "fallback")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyThread_ParseTimeoutArg" [(CVal.int 0), (CVal.int 1), (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_fn [a_self, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_thm : c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_spec c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3192-3254` (`channelsmod_send_buffer`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_fn : CFunc :=
  { name := "channelsmod_send_buffer"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3192
    lineEnd := 3254
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.str "obj"), (.str "unboundop"), (.str "fallback")])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.assignLocal "unboundarg" (.unop .neg (.int 1))) (.seq (.assignLocal "fallbackarg" (.unop .neg (.int 1))) (.seq (.assignLocal "blocking" (.unop .neg (.int 1))) (.seq (.assignLocal "timeout_obj" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&O|ii$pO:channel_send_buffer"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data")), (.unop .addr (.var "obj"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.ifElse (.binop .lt (.call "PyThread_ParseTimeoutArg" [(.var "timeout_obj"), (.var "blocking"), (.unop .addr (.var "timeout"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "defaults" (.opaque "init_list" [(.unop .neg (.int 1)), (.unop .neg (.int 1))])) (.seq (.ifElse (.binop .or (.binop .lt (.var "unboundarg") (.int 0)) (.binop .lt (.var "fallbackarg") (.int 0))) (.seq (.callAssign "err" "channel_get_defaults" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.unop .addr (.var "defaults"))]) (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_unboundop" [(.var "unboundarg"), (.field (.var "defaults") "unboundop"), (.unop .addr (.var "unboundop"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_fallback" [(.var "fallbackarg"), (.field (.var "defaults") "fallback"), (.unop .addr (.var "fallback"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "tempobj" "PyMemoryView_FromObject" [(.var "obj")]) (.seq (.ifElse (.binop .eq (.var "tempobj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "err" (.int 0)) (.seq (.ifElse (.var "blocking") (.callAssign "err" "channel_send_wait" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.var "tempobj"), (.var "unboundop"), (.var "timeout"), (.var "fallback")]) (.callAssign "err" "channel_send" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.var "tempobj"), (.int 0), (.var "unboundop"), (.var "fallback")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tempobj")])) (.seq (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))))))))))))))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&O|ii$pO:channel_send_buffer"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "obj"), (CVal.str "unboundop"), (CVal.str "fallback")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr CVal.null)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_fn [a_self, a_args, a_kwds] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&O|ii$pO:channel_send_buffer"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "obj"), (CVal.str "unboundop"), (CVal.str "fallback")]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyThread_ParseTimeoutArg" [(CVal.int 0), (evalUnOp .neg (CVal.int 1)), (evalUnOp .addr CVal.null)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_fn [a_self, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_thm : c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_spec c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_fn; c_wp_loop

/-- Mirror of `Modules/_interpchannelsmodule.c:3263-3296` (`channelsmod_recv`). -/
def c_Modules__interpchannelsmodule_c_channelsmod_recv_L3263_fn : CFunc :=
  { name := "channelsmod_recv"
    pyFile := "Modules/_interpchannelsmodule.c"
    lineStart := 3263
    lineEnd := 3296
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "kwlist" (.opaque "init_list" [(.str "cid"), (.str "default"), (.int 0)])) (.seq (.assignLocal "cid_data" (.opaque "init_list" [(.var "self"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.assignLocal "dflt" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTupleAndKeywords" [(.var "args"), (.var "kwds"), (.str "O&|O:channel_recv"), (.var "kwlist"), (.var "channel_id_converter"), (.unop .addr (.var "cid_data")), (.unop .addr (.var "dflt"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "cid" (.field (.var "cid_data") "cid")) (.seq (.assignLocal "obj" (.int 0)) (.seq (.assignLocal "unboundop" (.int 0)) (.seq (.callAssign "err" "channel_recv" [(.unop .addr (.field (.var "_globals") "channels")), (.var "cid"), (.unop .addr (.var "obj")), (.unop .addr (.var "unboundop"))]) (.seq (.ifElse (.binop .and (.binop .eq (.var "err") (.unop .neg (.int 5))) (.binop .ne (.var "dflt") (.int 0))) (.seq (.callAssign "obj" "__cwp_Py_NewRef" [(.var "dflt")]) (.assignLocal "err" (.int 0))) (.ifElse (.call "handle_channel_error" [(.var "err"), (.var "self"), (.var "cid")]) (.ret (.int 0)) (.ifElse (.binop .eq (.var "obj") (.int 0)) (.ret (.call "Py_BuildValue" [(.str "Oi"), (.unop .addr (.opaque "Py_None" [])), (.var "unboundop")])) .nop))) (.seq (.callAssign "res" "Py_BuildValue" [(.str "OO"), (.var "obj"), (.unop .addr (.opaque "Py_None" []))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "obj")])) (.ret (.var "res"))))))))))))) }

def c_Modules__interpchannelsmodule_c_channelsmod_recv_L3263_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "PyArg_ParseTupleAndKeywords" [a_args, a_kwds, (CVal.str "O&|O:channel_recv"), (CVal.opaque "init_list" [(CVal.str "cid"), (CVal.str "default"), (CVal.int 0)]), CVal.null, (evalUnOp .addr (CVal.opaque "init_list" [a_self, (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpchannelsmodule_c_channelsmod_recv_L3263_fn [a_self, a_args, a_kwds] h = (CVal.int 0))))

theorem c_Modules__interpchannelsmodule_c_channelsmod_recv_L3263_thm : c_Modules__interpchannelsmodule_c_channelsmod_recv_L3263_spec := by unfold c_Modules__interpchannelsmodule_c_channelsmod_recv_L3263_spec c_Modules__interpchannelsmodule_c_channelsmod_recv_L3263_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:40-68` (`_release_xid_data`). -/
def c_Modules__interpqueuesmodule_c__release_xid_data_L40_fn : CFunc :=
  { name := "_release_xid_data"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 40
    lineEnd := 68
    params := ["data", "flags"]
    body := (.seq (.assignLocal "ignoreexc" (.binop .band (.var "flags") (.int 1))) (.seq (.ifElse (.var "ignoreexc") (.callAssign "exc" "PyErr_GetRaisedException" []) .nop) (.seq (.ifElse (.binop .band (.var "flags") (.int 2)) (.callAssign "res" "_PyXIData_ReleaseAndRawFree" [(.var "data")]) (.callAssign "res" "_PyXIData_Release" [(.var "data")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ifElse (.var "ignoreexc") (.exprStmt (.call "PyErr_Clear" [])) .nop) .nop) (.seq (.ifElse (.binop .band (.var "flags") (.int 2)) .nop .nop) (.seq (.ifElse (.var "ignoreexc") (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) .nop) (.ret (.var "res")))))))) }

def c_Modules__interpqueuesmodule_c__release_xid_data_L40_spec : Prop :=
  ∀ (h : CHeap) (a_data : CVal) (a_flags : CVal),
    (let s_1 := defaultCEnv "_PyXIData_Release" [a_data] h; (((evalBinOp .band a_flags (CVal.int 1))).truthy = false → ((evalBinOp .band a_flags (CVal.int 2))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .band a_flags (CVal.int 2))).truthy = false → ((evalBinOp .band a_flags (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__release_xid_data_L40_fn [a_data, a_flags] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyXIData_ReleaseAndRawFree" [a_data] h; (((evalBinOp .band a_flags (CVal.int 1))).truthy = false → ((evalBinOp .band a_flags (CVal.int 2))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .band a_flags (CVal.int 2))).truthy = true → ((evalBinOp .band a_flags (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__release_xid_data_L40_fn [a_data, a_flags] h = s_1.1)))

theorem c_Modules__interpqueuesmodule_c__release_xid_data_L40_thm : c_Modules__interpqueuesmodule_c__release_xid_data_L40_spec := by unfold c_Modules__interpqueuesmodule_c__release_xid_data_L40_spec c_Modules__interpqueuesmodule_c__release_xid_data_L40_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:103-138` (`idarg_int64_converter`). -/
def c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_fn : CFunc :=
  { name := "idarg_int64_converter"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 103
    lineEnd := 138
    params := ["arg", "ptr"]
    body := (.seq (.assignLocal "data" (.var "ptr")) (.seq (.assignLocal "label" (.field (.var "data") "label")) (.seq (.ifElse (.binop .eq (.var "label") (.int 0)) (.assignLocal "label" (.str "ID")) .nop) (.seq (.ifElse (.call "PyIndex_Check" [(.var "arg")]) (.seq (.assignLocal "overflow" (.int 0)) (.seq (.callAssign "id" "PyLong_AsLongLongAndOverflow" [(.var "arg"), (.unop .addr (.var "overflow"))]) (.ifElse (.binop .and (.binop .eq (.var "id") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) (.ifElse (.binop .and (.binop .eq (.var "id") (.unop .neg (.int 1))) (.binop .eq (.var "overflow") (.int 1))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_OverflowError"), (.str "max %s is %lld, got %R"), (.var "label"), (.int 9223372036854775807), (.var "arg")])) (.ret (.int 0))) (.ifElse (.binop .lt (.var "id") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "%s must be a non-negative int, got %R"), (.var "label"), (.var "arg")])) (.ret (.int 0))) .nop))))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "%s must be an int, got %.100s"), (.var "label"), (.field (.call "__cwp_Py_TYPE" [(.var "arg")]) "tp_name")])) (.ret (.int 0)))) (.seq (.assignField (.var "data") "id" (.var "id")) (.ret (.int 1))))))) }

def c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_spec : Prop :=
  ∀ (h : CHeap) (o_arg : Nat) (o_ptr : Nat),
    (let s_1 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_arg)] h; (((evalBinOp .eq (h.fields o_ptr "label") (CVal.int 0))).truthy = true → (s_1.1).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyIndex_Check" [(CVal.ptr o_arg)] h; (((evalBinOp .eq (h.fields o_ptr "label") (CVal.int 0))).truthy = false → (s_1.1).truthy = false → ((callCFuncHeap c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_fn [(CVal.ptr o_arg), (CVal.ptr o_ptr)] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_thm : c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_spec := by unfold c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_spec c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:177-189` (`traverse_module_state`). -/
def c_Modules__interpqueuesmodule_c_traverse_module_state_L177_fn : CFunc :=
  { name := "traverse_module_state"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 177
    lineEnd := 189
    params := ["state", "visit", "arg"]
    body := (.seq (.ifElse (.field (.var "state") "queue_type") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "queue_type")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "QueueError") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "QueueError")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "QueueNotFoundError") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "QueueNotFoundError")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "QueueEmpty") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "QueueEmpty")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.seq (.ifElse (.field (.var "state") "QueueFull") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "QueueFull")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.ret (.int 0))))))) }

def c_Modules__interpqueuesmodule_c_traverse_module_state_L177_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_visit : CVal) (a_arg : CVal),
    (((h.fields o_state "queue_type")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "QueueError")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "QueueNotFoundError")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "QueueEmpty")).truthy = false → ((h.fields o_state "QueueFull")).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_traverse_module_state_L177_fn [(CVal.ptr o_state), a_visit, a_arg] h = (CVal.int 0))) ∧
    (((h.fields o_state "queue_type")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "QueueError")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "QueueNotFoundError")).truthy = false → ((h.fields o_state "QueueEmpty")).truthy = true → ((CVal.int 0)).truthy = false → ((h.fields o_state "QueueFull")).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c_traverse_module_state_L177_fn [(CVal.ptr o_state), a_visit, a_arg] h = (CVal.int 0)))

theorem c_Modules__interpqueuesmodule_c_traverse_module_state_L177_thm : c_Modules__interpqueuesmodule_c_traverse_module_state_L177_spec := by unfold c_Modules__interpqueuesmodule_c_traverse_module_state_L177_spec c_Modules__interpqueuesmodule_c_traverse_module_state_L177_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:632-665` (`_queue_add`). -/
def c_Modules__interpqueuesmodule_c__queue_add_L632_fn : CFunc :=
  { name := "_queue_add"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 632
    lineEnd := 665
    params := ["queue", "interpid", "data", "unboundop"]
    body := (.seq (.callAssign "err" "_queue_lock" [(.var "queue")]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.assignLocal "maxsize" (.field (.field (.var "queue") "items") "maxsize")) (.seq (.ifElse (.binop .le (.var "maxsize") (.int 0)) (.assignLocal "maxsize" (.int 9223372036854775807)) .nop) (.seq (.ifElse (.binop .ge (.field (.field (.var "queue") "items") "count") (.var "maxsize")) (.seq (.exprStmt (.call "_queue_unlock" [(.var "queue")])) (.ret (.unop .neg (.int 22)))) .nop) (.seq (.callAssign "item" "_queueitem_new" [(.var "interpid"), (.var "data"), (.var "unboundop")]) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.seq (.exprStmt (.call "_queue_unlock" [(.var "queue")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.field (.var "queue") "items") "count" (.binop .add (.field (.field (.var "queue") "items") "count") (.int 1))) (.seq (.ifElse (.binop .eq (.field (.field (.var "queue") "items") "first") (.int 0)) (.assignField (.field (.var "queue") "items") "first" (.var "item")) (.assignField (.field (.field (.var "queue") "items") "last") "next" (.var "item"))) (.seq (.assignField (.field (.var "queue") "items") "last" (.var "item")) (.seq (.exprStmt (.call "_queue_unlock" [(.var "queue")])) (.ret (.int 0))))))))))))) }

def c_Modules__interpqueuesmodule_c__queue_add_L632_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_interpid : CVal) (a_data : CVal) (a_unboundop : CVal),
    (let s_1 := defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_add_L632_fn [(CVal.ptr o_queue), a_interpid, a_data, a_unboundop] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .le (fieldVal s_1.2 (s_1.2.fields o_queue "items") "maxsize") (CVal.int 0))).truthy = true → ((evalBinOp .ge (fieldVal s_1.2 (s_1.2.fields o_queue "items") "count") (CVal.int 9223372036854775807))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_add_L632_fn [(CVal.ptr o_queue), a_interpid, a_data, a_unboundop] h = (evalUnOp .neg (CVal.int 22)))))

theorem c_Modules__interpqueuesmodule_c__queue_add_L632_thm : c_Modules__interpqueuesmodule_c__queue_add_L632_spec := by unfold c_Modules__interpqueuesmodule_c__queue_add_L632_spec c_Modules__interpqueuesmodule_c__queue_add_L632_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:668-691` (`_queue_next`). -/
def c_Modules__interpqueuesmodule_c__queue_next_L668_fn : CFunc :=
  { name := "_queue_next"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 668
    lineEnd := 691
    params := ["queue", "p_data", "p_unboundop"]
    body := (.seq (.callAssign "err" "_queue_lock" [(.var "queue")]) (.seq (.ifElse (.binop .lt (.var "err") (.int 0)) (.ret (.var "err")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.field (.var "queue") "items") "count") (.int 0))])) (.seq (.assignLocal "item" (.field (.field (.var "queue") "items") "first")) (.seq (.ifElse (.binop .eq (.var "item") (.int 0)) (.seq (.exprStmt (.call "_queue_unlock" [(.var "queue")])) (.ret (.unop .neg (.int 21)))) .nop) (.seq (.assignField (.field (.var "queue") "items") "first" (.field (.var "item") "next")) (.seq (.ifElse (.binop .eq (.field (.field (.var "queue") "items") "last") (.var "item")) (.assignField (.field (.var "queue") "items") "last" (.int 0)) .nop) (.seq (.assignField (.field (.var "queue") "items") "count" (.binop .sub (.field (.field (.var "queue") "items") "count") (.int 1))) (.seq (.exprStmt (.call "_queueitem_popped" [(.var "item"), (.var "p_data"), (.var "p_unboundop")])) (.seq (.exprStmt (.call "_queue_unlock" [(.var "queue")])) (.ret (.int 0)))))))))))) }

def c_Modules__interpqueuesmodule_c__queue_next_L668_spec : Prop :=
  ∀ (h : CHeap) (o_queue : Nat) (a_p_data : CVal) (a_p_unboundop : CVal),
    (let s_1 := defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_next_L668_fn [(CVal.ptr o_queue), a_p_data, a_p_unboundop] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_queue "items") "first") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_next_L668_fn [(CVal.ptr o_queue), a_p_data, a_p_unboundop] h = (evalUnOp .neg (CVal.int 21))))) ∧
    (let s_1 := defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (s_1.2.fields o_queue "items") "first") (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal (setFieldVal s_1.2 (s_1.2.fields o_queue "items") "first" (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_queue "items") "first") "next")) ((setFieldVal s_1.2 (s_1.2.fields o_queue "items") "first" (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_queue "items") "first") "next")).fields o_queue "items") "last") (fieldVal s_1.2 (s_1.2.fields o_queue "items") "first"))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queue_next_L668_fn [(CVal.ptr o_queue), a_p_data, a_p_unboundop] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c__queue_next_L668_thm : c_Modules__interpqueuesmodule_c__queue_next_L668_spec := by unfold c_Modules__interpqueuesmodule_c__queue_next_L668_spec c_Modules__interpqueuesmodule_c__queue_next_L668_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:740-774` (`_queue_clear_interpreter`). -/
def c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_fn (fuel : Nat) : CFunc :=
  { name := "_queue_clear_interpreter"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 740
    lineEnd := 774
    params := ["queue", "interpid"]
    body := (.seq (.callAssign "err" "_queue_lock" [(.var "queue")]) (.seq (.ifElse (.binop .eq (.var "err") (.unop .neg (.int 14))) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.ret .void)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "err") (.int 0))])) (.seq (.assignLocal "prev" (.int 0)) (.seq (.assignLocal "next" (.field (.field (.var "queue") "items") "first")) (.seq (.whileLoop fuel (.binop .ne (.var "next") (.int 0)) (.seq (.assignLocal "item" (.var "next")) (.seq (.assignLocal "next" (.field (.var "item") "next")) (.seq (.assignLocal "remove" (.ite (.binop .eq (.field (.var "item") "interpid") (.var "interpid")) (.call "_queueitem_clear_interpreter" [(.var "item")]) (.int 0))) (.ifElse (.var "remove") (.seq (.exprStmt (.call "_queueitem_free" [(.var "item")])) (.seq (.ifElse (.binop .eq (.var "prev") (.int 0)) (.assignField (.field (.var "queue") "items") "first" (.var "next")) (.assignField (.var "prev") "next" (.var "next"))) (.assignField (.field (.var "queue") "items") "count" (.binop .sub (.field (.field (.var "queue") "items") "count") (.int 1))))) (.assignLocal "prev" (.var "item"))))))) (.exprStmt (.call "_queue_unlock" [(.var "queue")])))))))) }

def c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_queue : Nat) (a_interpid : CVal),
    (let s_1 := defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 14)))).truthy = true → (callCFuncRet (c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_fn (fuel + 2)) [(CVal.ptr o_queue), a_interpid] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_queue_lock" [(CVal.ptr o_queue)] h; let s_2 := defaultCEnv "_queue_unlock" [(CVal.ptr o_queue)] s_1.2; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 14)))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_queue "items") "first") (CVal.int 0))).truthy = false → ((callCFuncHeap (c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_fn (fuel + 2)) [(CVal.ptr o_queue), a_interpid] h).fields = (s_2.2).fields ∧ (callCFuncHeap (c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_fn (fuel + 2)) [(CVal.ptr o_queue), a_interpid] h).exc = (s_2.2).exc)))

theorem c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_thm : c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_spec := by unfold c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_spec c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:998-1033` (`_queues_decref`). -/
def c_Modules__interpqueuesmodule_c__queues_decref_L998_fn : CFunc :=
  { name := "_queues_decref"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 998
    lineEnd := 1033
    params := ["queues", "qid"]
    body := (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.exprStmt (.call "PyThread_acquire_lock" [(.field (.var "queues") "mutex"), (.int 1)])) (.seq (.assignLocal "prev" (.int 0)) (.seq (.callAssign "ref" "_queuerefs_find" [(.field (.var "queues") "head"), (.var "qid"), (.unop .addr (.var "prev"))]) (.seq (.ifElse (.binop .eq (.var "ref") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.assignLocal "res" (.unop .neg (.int 14)))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "ref") "refcount") (.int 0)) (.assignLocal "res" (.unop .neg (.int 23))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "ref") "refcount") (.int 0))])) (.seq (.assignField (.var "ref") "refcount" (.binop .sub (.field (.var "ref") "refcount") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "ref") "queue") (.int 0))])) (.seq (.ifElse (.binop .eq (.field (.var "ref") "refcount") (.int 0)) (.seq (.assignLocal "queue" (.int 0)) (.seq (.exprStmt (.call "_queues_remove_ref" [(.var "queues"), (.var "ref"), (.var "prev"), (.unop .addr (.var "queue"))])) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")])) (.seq (.exprStmt (.call "_queue_kill_and_wait" [(.var "queue")])) (.seq (.exprStmt (.call "_queue_free" [(.var "queue")])) (.ret (.int 0))))))) .nop) (.seq (.assignLocal "res" (.int 0)) (.seq (.exprStmt (.call "PyThread_release_lock" [(.field (.var "queues") "mutex")])) (.ret (.var "res")))))))))))))) }

def c_Modules__interpqueuesmodule_c__queues_decref_L998_spec : Prop :=
  ∀ (h : CHeap) (o_queues : Nat) (a_qid : CVal),
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queuerefs_find" [(s_1.2.fields o_queues "head"), a_qid, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "refcount") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_2.1 "refcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "refcount") (CVal.int 1))) s_2.1 "refcount") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_decref_L998_fn [(CVal.ptr o_queues), a_qid] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_queues "mutex"), (CVal.int 1)] h; let s_2 := defaultCEnv "_queuerefs_find" [(s_1.2.fields o_queues "head"), a_qid, (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (fieldVal s_2.2 s_2.1 "refcount") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_2.2 s_2.1 "refcount" (evalBinOp .sub (fieldVal s_2.2 s_2.1 "refcount") (CVal.int 1))) s_2.1 "refcount") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpqueuesmodule_c__queues_decref_L998_fn [(CVal.ptr o_queues), a_qid] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c__queues_decref_L998_thm : c_Modules__interpqueuesmodule_c__queues_decref_L998_spec := by unfold c_Modules__interpqueuesmodule_c__queues_decref_L998_spec c_Modules__interpqueuesmodule_c__queues_decref_L998_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1514-1549` (`_interpqueues_create_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_fn : CFunc :=
  { name := "_interpqueues_create_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1514
    lineEnd := 1549
    params := ["module", "maxsize", "unboundarg", "fallbackarg"]
    body := (.seq (.assignLocal "defaults" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.binop .lt (.call "resolve_unboundop" [(.var "unboundarg"), (.int 3), (.unop .addr (.field (.var "defaults") "unboundop"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_fallback" [(.var "fallbackarg"), (.int 1), (.unop .addr (.field (.var "defaults") "fallback"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "qid" "queue_create" [(.unop .addr (.field (.var "_globals") "queues")), (.var "maxsize"), (.var "defaults")]) (.seq (.ifElse (.binop .lt (.var "qid") (.int 0)) (.seq (.exprStmt (.call "handle_queue_error" [(.var "qid"), (.var "module"), (.var "qid")])) (.ret (.int 0))) .nop) (.seq (.callAssign "qidobj" "PyLong_FromLongLong" [(.var "qid")]) (.seq (.ifElse (.binop .eq (.var "qidobj") (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.callAssign "err" "queue_destroy" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid")]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.seq (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.ret (.int 0)))))) .nop) (.ret (.var "qidobj"))))))))) }

def c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_maxsize : CVal) (a_unboundarg : CVal) (a_fallbackarg : CVal),
    (let s_1 := defaultCEnv "resolve_unboundop" [a_unboundarg, (CVal.int 3), (evalUnOp .addr (fieldVal h (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "unboundop"))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_fn [a_module, a_maxsize, a_unboundarg, a_fallbackarg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "resolve_unboundop" [a_unboundarg, (CVal.int 3), (evalUnOp .addr (fieldVal h (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "unboundop"))] h; let s_2 := defaultCEnv "resolve_fallback" [a_fallbackarg, (CVal.int 1), (evalUnOp .addr (fieldVal s_1.2 (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" [])]) "fallback"))] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_fn [a_module, a_maxsize, a_unboundarg, a_fallbackarg] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_thm : c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_spec c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1624-1652` (`_interpqueues_put_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_fn : CFunc :=
  { name := "_interpqueues_put_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1624
    lineEnd := 1652
    params := ["module", "qid", "obj", "unboundarg", "fallbackarg"]
    body := (.seq (.assignLocal "defaults" (.opaque "init_list" [(.unop .neg (.int 1)), (.unop .neg (.int 1))])) (.seq (.ifElse (.binop .or (.binop .lt (.var "unboundarg") (.int 0)) (.binop .lt (.var "fallbackarg") (.int 0))) (.seq (.callAssign "err" "queue_get_defaults" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid"), (.unop .addr (.var "defaults"))]) (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_unboundop" [(.var "unboundarg"), (.field (.var "defaults") "unboundop"), (.unop .addr (.var "unboundop"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "resolve_fallback" [(.var "fallbackarg"), (.field (.var "defaults") "fallback"), (.unop .addr (.var "fallback"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "err" "queue_put" [(.unop .addr (.field (.var "_globals") "queues")), (.var "qid"), (.var "obj"), (.var "unboundop"), (.var "fallback")]) (.seq (.ifElse (.call "handle_queue_error" [(.var "err"), (.var "module"), (.var "qid")]) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))))) }

def c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_qid : CVal) (a_obj : CVal) (a_unboundarg : CVal) (a_fallbackarg : CVal),
    (let s_1 := defaultCEnv "resolve_unboundop" [a_unboundarg, (fieldVal h (CVal.opaque "init_list" [(evalUnOp .neg (CVal.int 1)), (evalUnOp .neg (CVal.int 1))]) "unboundop"), (evalUnOp .addr CVal.null)] h; (((evalBinOp .or (evalBinOp .lt a_unboundarg (CVal.int 0)) (evalBinOp .lt a_fallbackarg (CVal.int 0)))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_fn [a_module, a_qid, a_obj, a_unboundarg, a_fallbackarg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "queue_get_defaults" [(evalUnOp .addr (fieldVal h CVal.null "queues")), a_qid, (evalUnOp .addr (CVal.opaque "init_list" [(evalUnOp .neg (CVal.int 1)), (evalUnOp .neg (CVal.int 1))]))] h; let s_2 := defaultCEnv "handle_queue_error" [s_1.1, a_module, a_qid] s_1.2; (((evalBinOp .or (evalBinOp .lt a_unboundarg (CVal.int 0)) (evalBinOp .lt a_fallbackarg (CVal.int 0)))).truthy = true → (s_2.1).truthy = true → (callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_fn [a_module, a_qid, a_obj, a_unboundarg, a_fallbackarg] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_thm : c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_spec c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_fn; c_wp_loop

/-- Mirror of `Modules/_interpqueuesmodule.c:1826-1853` (`_interpqueues__register_heap_types_impl`). -/
def c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_fn : CFunc :=
  { name := "_interpqueues__register_heap_types_impl"
    pyFile := "Modules/_interpqueuesmodule.c"
    lineStart := 1826
    lineEnd := 1853
    params := ["module", "queuetype", "emptyerror", "fullerror"]
    body := (.seq (.ifElse (.unop .not (.binop .and (.call "PyType_Check" [(.var "emptyerror")]) (.call "PyType_HasFeature" [(.var "emptyerror"), (.binop .shl (.int 1) (.int 30))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected an exception type for 'emptyerror'")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.binop .and (.call "PyType_Check" [(.var "fullerror")]) (.call "PyType_HasFeature" [(.var "fullerror"), (.binop .shl (.int 1) (.int 30))]))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "expected an exception type for 'fullerror'")])) (.ret (.int 0))) .nop) (.seq (.callAssign "state" "get_module_state" [(.var "module")]) (.seq (.ifElse (.binop .lt (.call "set_external_queue_type" [(.var "state"), (.var "queuetype")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "set_external_exc_types" [(.var "state"), (.var "emptyerror"), (.var "fullerror")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_queuetype : CVal) (a_emptyerror : CVal) (a_fullerror : CVal),
    (let s_1 := defaultCEnv "PyType_Check" [a_emptyerror] h; let s_2 := defaultCEnv "PyType_HasFeature" [a_emptyerror, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_1.2; (((evalUnOp .not (evalBinOp .and s_1.1 s_2.1))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_fn [a_module, a_queuetype, a_emptyerror, a_fullerror] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_fn [a_module, a_queuetype, a_emptyerror, a_fullerror] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_emptyerror] h; let s_2 := defaultCEnv "PyType_HasFeature" [a_emptyerror, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_1.2; let s_3 := defaultCEnv "PyType_Check" [a_fullerror] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [a_fullerror, (evalBinOp .shl (CVal.int 1) (CVal.int 30))] s_3.2; (((evalUnOp .not (evalBinOp .and s_1.1 s_2.1))).truthy = false → ((evalUnOp .not (evalBinOp .and s_3.1 s_4.1))).truthy = true → ((callCFuncHeap c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_fn [a_module, a_queuetype, a_emptyerror, a_fullerror] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_fn [a_module, a_queuetype, a_emptyerror, a_fullerror] h = (CVal.int 0))))

theorem c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_thm : c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_spec := by unfold c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_spec c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:390-414` (`init_named_config`). -/
def c_Modules__interpretersmodule_c_init_named_config_L390_fn : CFunc :=
  { name := "init_named_config"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 390
    lineEnd := 414
    params := ["config", "name"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .eq (.var "name") (.int 0)) (.binop .eq (.call "strcmp" [(.var "name"), (.str "")]) (.int 0))) (.binop .eq (.call "strcmp" [(.var "name"), (.str "default")]) (.int 0))) (.assignLocal "name" (.str "isolated")) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.str "isolated")]) (.int 0)) (.exprStmt (.opaque "compound_lit" [])) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.str "legacy")]) (.int 0)) (.exprStmt (.opaque "compound_lit" [])) (.ifElse (.binop .eq (.call "strcmp" [(.var "name"), (.str "empty")]) (.int 0)) (.exprStmt (.opaque "compound_lit" [])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "unsupported config name '%s'"), (.var "name")])) (.ret (.unop .neg (.int 1))))))) (.ret (.int 0)))) }

def c_Modules__interpretersmodule_c_init_named_config_L390_spec : Prop :=
  ∀ (h : CHeap) (a_config : CVal) (a_name : CVal),
    (let s_1 := defaultCEnv "strcmp" [a_name, (CVal.str "")] h; let s_2 := defaultCEnv "strcmp" [a_name, (CVal.str "default")] s_1.2; let s_3 := defaultCEnv "strcmp" [a_name, (CVal.str "isolated")] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_name (CVal.int 0)) (evalBinOp .eq s_1.1 (CVal.int 0))) (evalBinOp .eq s_2.1 (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_init_named_config_L390_fn [a_config, a_name] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strcmp" [a_name, (CVal.str "")] h; let s_2 := defaultCEnv "strcmp" [a_name, (CVal.str "default")] s_1.2; let s_3 := defaultCEnv "strcmp" [(CVal.str "isolated"), (CVal.str "isolated")] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .eq a_name (CVal.int 0)) (evalBinOp .eq s_1.1 (CVal.int 0))) (evalBinOp .eq s_2.1 (CVal.int 0)))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_init_named_config_L390_fn [a_config, a_name] h = (CVal.int 0))))

theorem c_Modules__interpretersmodule_c_init_named_config_L390_thm : c_Modules__interpretersmodule_c_init_named_config_L390_spec := by unfold c_Modules__interpretersmodule_c_init_named_config_L390_spec c_Modules__interpretersmodule_c_init_named_config_L390_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:417-446` (`config_from_object`). -/
def c_Modules__interpretersmodule_c_config_from_object_L417_fn : CFunc :=
  { name := "config_from_object"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 417
    lineEnd := 446
    params := ["configobj", "config"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "configobj") (.int 0)) (.binop .eq (.var "configobj") (.unop .addr (.opaque "Py_None" [])))) (.ifElse (.binop .lt (.call "init_named_config" [(.var "config"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "configobj")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.callAssign "utf8name" "PyUnicode_AsUTF8" [(.var "configobj")]) (.seq (.ifElse (.binop .eq (.var "utf8name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ifElse (.binop .lt (.call "init_named_config" [(.var "config"), (.var "utf8name")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.seq (.callAssign "dict" "PyObject_GetAttrString" [(.var "configobj"), (.str "__dict__")]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "bad config %R"), (.var "configobj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "_PyInterpreterConfig_InitFromDict" [(.var "config"), (.var "dict")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "dict")])) (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop))))))) (.ret (.int 0))) }

def c_Modules__interpretersmodule_c_config_from_object_L417_spec : Prop :=
  ∀ (h : CHeap) (o_configobj : Nat) (a_config : CVal),
    (let s_1 := defaultCEnv "init_named_config" [a_config, (CVal.int 0)] h; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_configobj) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_configobj) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c_config_from_object_L417_fn [(CVal.ptr o_configobj), a_config] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "init_named_config" [a_config, (CVal.int 0)] h; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_configobj) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_configobj) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_config_from_object_L417_fn [(CVal.ptr o_configobj), a_config] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__interpretersmodule_c_config_from_object_L417_thm : c_Modules__interpretersmodule_c_config_from_object_L417_spec := by unfold c_Modules__interpretersmodule_c_config_from_object_L417_spec c_Modules__interpretersmodule_c_config_from_object_L417_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:461-473` (`_interp_call_clear`). -/
def c_Modules__interpretersmodule_c__interp_call_clear_L461_fn : CFunc :=
  { name := "_interp_call_clear"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 461
    lineEnd := 473
    params := ["call"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "call") "func") (.int 0)) (.exprStmt (.call "_PyXIData_Clear" [(.int 0), (.field (.var "call") "func")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "call") "args") (.int 0)) (.exprStmt (.call "_PyXIData_Clear" [(.int 0), (.field (.var "call") "args")])) .nop) (.seq (.ifElse (.binop .ne (.field (.var "call") "kwargs") (.int 0)) (.exprStmt (.call "_PyXIData_Clear" [(.int 0), (.field (.var "call") "kwargs")])) .nop) (.exprStmt (.opaque "compound_lit" []))))) }

def c_Modules__interpretersmodule_c__interp_call_clear_L461_spec : Prop :=
  ∀ (h : CHeap) (o_call : Nat),
    (((evalBinOp .ne (h.fields o_call "func") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_call "args") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_call "kwargs") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__interpretersmodule_c__interp_call_clear_L461_fn [(CVal.ptr o_call)] h) = h)) ∧
    (let s_1 := defaultCEnv "_PyXIData_Clear" [(CVal.int 0), (h.fields o_call "kwargs")] h; (((evalBinOp .ne (h.fields o_call "func") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_call "args") (CVal.int 0))).truthy = false → ((evalBinOp .ne (h.fields o_call "kwargs") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpretersmodule_c__interp_call_clear_L461_fn [(CVal.ptr o_call)] h).fields = (s_1.2).fields ∧ (callCFuncHeap c_Modules__interpretersmodule_c__interp_call_clear_L461_fn [(CVal.ptr o_call)] h).exc = (s_1.2).exc)))

theorem c_Modules__interpretersmodule_c__interp_call_clear_L461_thm : c_Modules__interpretersmodule_c__interp_call_clear_L461_spec := by unfold c_Modules__interpretersmodule_c__interp_call_clear_L461_spec c_Modules__interpretersmodule_c__interp_call_clear_L461_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:476-531` (`_interp_call_pack`). -/
def c_Modules__interpretersmodule_c__interp_call_pack_L476_fn : CFunc :=
  { name := "_interp_call_pack"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 476
    lineEnd := 531
    params := ["tstate", "call", "func", "args", "kwargs"]
    body := (.seq (.assignLocal "fallback" (.int 1)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "call") "func") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "call") "args") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "call") "kwargs") (.int 0))])) (.seq (.ifElse (.unop .not (.call "PyCallable_Check" [(.var "func")])) (.seq (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_TypeError"), (.str "expected a callable, got %R"), (.var "func")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "_PyFunction_GetXIData" [(.var "tstate"), (.var "func"), (.unop .addr (.field (.field (.var "call") "_preallocated") "func"))]) (.int 0)) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.ifElse (.binop .lt (.call "_PyPickle_GetXIData" [(.var "tstate"), (.var "func"), (.unop .addr (.field (.field (.var "call") "_preallocated") "func"))]) (.int 0)) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])) (.ret (.unop .neg (.int 1)))) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "exc")])))) .nop) (.seq (.assignField (.var "call") "func" (.unop .addr (.field (.field (.var "call") "_preallocated") "func"))) (.seq (.ifElse (.binop .or (.binop .eq (.var "args") (.int 0)) (.binop .eq (.var "args") (.unop .addr (.opaque "Py_None" [])))) .nop (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])])) (.ifElse (.binop .gt (.call "__cwp_PyTuple_GET_SIZE" [(.var "args")]) (.int 0)) (.seq (.ifElse (.binop .lt (.call "_PyObject_GetXIData" [(.var "tstate"), (.var "args"), (.var "fallback"), (.unop .addr (.field (.field (.var "call") "_preallocated") "args"))]) (.int 0)) (.seq (.exprStmt (.call "_interp_call_clear" [(.var "call")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "call") "args" (.unop .addr (.field (.field (.var "call") "_preallocated") "args")))) .nop))) (.seq (.ifElse (.binop .or (.binop .eq (.var "kwargs") (.int 0)) (.binop .eq (.var "kwargs") (.unop .addr (.opaque "Py_None" [])))) .nop (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwargs")]), (.binop .shl (.int 1) (.int 29))])])) (.ifElse (.binop .gt (.call "__cwp_PyDict_GET_SIZE" [(.var "kwargs")]) (.int 0)) (.seq (.ifElse (.binop .lt (.call "_PyObject_GetXIData" [(.var "tstate"), (.var "kwargs"), (.var "fallback"), (.unop .addr (.field (.field (.var "call") "_preallocated") "kwargs"))]) (.int 0)) (.seq (.exprStmt (.call "_interp_call_clear" [(.var "call")])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "call") "kwargs" (.unop .addr (.field (.field (.var "call") "_preallocated") "kwargs")))) .nop))) (.ret (.int 0))))))))))) }

def c_Modules__interpretersmodule_c__interp_call_pack_L476_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_call : Nat) (a_func : CVal) (o_args : Nat) (o_kwargs : Nat),
    (let s_1 := defaultCEnv "PyCallable_Check" [a_func] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interp_call_pack_L476_fn [a_tstate, (CVal.ptr o_call), a_func, (CVal.ptr o_args), (CVal.ptr o_kwargs)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyCallable_Check" [a_func] h; let s_2 := defaultCEnv "_PyFunction_GetXIData" [a_tstate, a_func, (evalUnOp .addr (fieldVal s_1.2 (s_1.2.fields o_call "_preallocated") "func"))] s_1.2; let s_3 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] s_2.2; let s_4 := defaultCEnv "_PyPickle_GetXIData" [a_tstate, a_func, (evalUnOp .addr (fieldVal s_3.2 (s_3.2.fields o_call "_preallocated") "func"))] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interp_call_pack_L476_fn [a_tstate, (CVal.ptr o_call), a_func, (CVal.ptr o_args), (CVal.ptr o_kwargs)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__interpretersmodule_c__interp_call_pack_L476_thm : c_Modules__interpretersmodule_c__interp_call_pack_L476_spec := by unfold c_Modules__interpretersmodule_c__interp_call_pack_L476_spec c_Modules__interpretersmodule_c__interp_call_pack_L476_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:548-593` (`_interp_call_unpack`). -/
def c_Modules__interpretersmodule_c__interp_call_unpack_L548_fn : CFunc :=
  { name := "_interp_call_unpack"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 548
    lineEnd := 593
    params := ["call", "p_func", "p_args", "p_kwargs"]
    body := (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.callAssign "func" "_PyXIData_NewObject" [(.field (.var "call") "func")]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.exprStmt (.call "wrap_notshareable" [(.var "tstate"), (.str "func")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "call") "args") (.int 0)) (.seq (.callAssign "args" "PyTuple_New" [(.int 0)]) (.ifElse (.binop .eq (.var "args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "func")])) (.ret (.unop .neg (.int 1)))) .nop)) (.seq (.callAssign "args" "_PyXIData_NewObject" [(.field (.var "call") "args")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.seq (.exprStmt (.call "wrap_notshareable" [(.var "tstate"), (.str "args")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "func")])) (.ret (.unop .neg (.int 1))))) .nop) (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])]))))) (.seq (.assignLocal "kwargs" (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "call") "kwargs") (.int 0)) (.seq (.callAssign "kwargs" "_PyXIData_NewObject" [(.field (.var "call") "kwargs")]) (.seq (.ifElse (.binop .eq (.var "kwargs") (.int 0)) (.seq (.exprStmt (.call "wrap_notshareable" [(.var "tstate"), (.str "kwargs")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "func")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.ret (.unop .neg (.int 1)))))) .nop) (.exprStmt (.call "__cwp_assert" [(.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "kwargs")]), (.binop .shl (.int 1) (.int 29))])])))) .nop) (.seq (.exprStmt (.var "func")) (.seq (.exprStmt (.var "args")) (.seq (.exprStmt (.var "kwargs")) (.ret (.int 0))))))))))) }

def c_Modules__interpretersmodule_c__interp_call_unpack_L548_spec : Prop :=
  ∀ (h : CHeap) (o_call : Nat) (a_p_func : CVal) (a_p_args : CVal) (a_p_kwargs : CVal),
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_PyXIData_NewObject" [(s_1.2.fields o_call "func")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interp_call_unpack_L548_fn [(CVal.ptr o_call), a_p_func, a_p_args, a_p_kwargs] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_PyXIData_NewObject" [(s_1.2.fields o_call "func")] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [(CVal.int 0)] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_call "args") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interp_call_unpack_L548_fn [(CVal.ptr o_call), a_p_func, a_p_args, a_p_kwargs] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__interpretersmodule_c__interp_call_unpack_L548_thm : c_Modules__interpretersmodule_c__interp_call_unpack_L548_spec := by unfold c_Modules__interpretersmodule_c__interp_call_unpack_L548_spec c_Modules__interpretersmodule_c__interp_call_unpack_L548_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:658-734` (`_run_in_interpreter`). -/
def c_Modules__interpretersmodule_c__run_in_interpreter_L658_fn : CFunc :=
  { name := "_run_in_interpreter"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 658
    lineEnd := 734
    params := ["tstate", "interp", "script", "call", "shareables", "runres"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.assignLocal "res" (.unop .neg (.int 1))) (.seq (.callAssign "failure" "_PyXI_NewFailure" []) (.seq (.ifElse (.binop .eq (.var "failure") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "session" "_PyXI_NewSession" []) (.seq (.ifElse (.binop .eq (.var "session") (.int 0)) (.seq (.exprStmt (.call "_PyXI_FreeFailure" [(.var "failure")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "result" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.binop .lt (.call "_PyXI_Enter" [(.var "session"), (.var "interp"), (.var "shareables"), (.unop .addr (.var "result"))]) (.int 0)) (.seq (.exprStmt (.call "_PyXI_FreeSession" [(.var "session")])) (.seq (.exprStmt (.call "_PyXI_FreeFailure" [(.var "failure")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "result") "excinfo") (.int 0))])) (.ret (.unop .neg (.int 1)))))) .nop) (.seq (.ifElse (.binop .ne (.var "script") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "call") (.int 0))])) (.seq (.callAssign "mainns" "_PyXI_GetMainNamespace" [(.var "session"), (.var "failure")]) (.seq (.ifElse (.binop .eq (.var "mainns") (.int 0)) .nop .nop) (.callAssign "res" "_run_script" [(.var "script"), (.var "mainns"), (.var "failure")])))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "call") (.int 0))])) (.seq (.callAssign "res" "_make_call" [(.var "call"), (.unop .addr (.var "resobj")), (.var "failure")]) (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.callAssign "res" "_PyXI_Preserve" [(.var "session"), (.str "resobj"), (.var "resobj"), (.var "failure")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "resobj")])) (.ifElse (.binop .lt (.var "res") (.int 0)) .nop .nop))) .nop)))) (.seq (.callAssign "exitres" "_PyXI_Exit" [(.var "session"), (.var "failure"), (.unop .addr (.var "result"))]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "res") (.int 0)) (.binop .ne (.var "exitres") (.int 0)))])) (.seq (.exprStmt (.call "_PyXI_FreeSession" [(.var "session")])) (.seq (.exprStmt (.call "_PyXI_FreeFailure" [(.var "failure")])) (.seq (.assignLocal "res" (.var "exitres")) (.seq (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "res") (.int 0))])) (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "result") "excinfo") (.int 0))])) (.seq (.assignField (.var "runres") "excinfo" (.call "__cwp_Py_NewRef" [(.field (.var "result") "excinfo")])) (.assignLocal "res" (.unop .neg (.int 1))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "result") "excinfo") (.int 0))])) (.seq (.assignField (.var "runres") "result" (.call "_PyXI_GetPreserved" [(.unop .addr (.var "result")), (.str "resobj")])) (.ifElse (.call "_PyErr_Occurred" [(.var "tstate")]) (.assignLocal "res" (.unop .neg (.int 1))) .nop))))) (.seq (.exprStmt (.call "_PyXI_ClearResult" [(.unop .addr (.var "result"))])) (.ret (.var "res")))))))))))))))))) }

def c_Modules__interpretersmodule_c__run_in_interpreter_L658_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_interp : CVal) (a_script : CVal) (a_call : CVal) (a_shareables : CVal) (o_runres : Nat),
    (let s_1 := defaultCEnv "_PyErr_Occurred" [a_tstate] h; let s_2 := defaultCEnv "_PyXI_NewFailure" [] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__run_in_interpreter_L658_fn [a_tstate, a_interp, a_script, a_call, a_shareables, (CVal.ptr o_runres)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyErr_Occurred" [a_tstate] h; let s_2 := defaultCEnv "_PyXI_NewFailure" [] s_1.2; let s_3 := defaultCEnv "_PyXI_NewSession" [] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__run_in_interpreter_L658_fn [a_tstate, a_interp, a_script, a_call, a_shareables, (CVal.ptr o_runres)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__interpretersmodule_c__run_in_interpreter_L658_thm : c_Modules__interpretersmodule_c__run_in_interpreter_L658_spec := by unfold c_Modules__interpretersmodule_c__run_in_interpreter_L658_spec c_Modules__interpretersmodule_c__run_in_interpreter_L658_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:747-785` (`resolve_interp`). -/
def c_Modules__interpretersmodule_c_resolve_interp_L747_fn : CFunc :=
  { name := "resolve_interp"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 747
    lineEnd := 785
    params := ["idobj", "restricted", "reqready", "op"]
    body := (.seq (.ifElse (.binop .eq (.var "idobj") (.int 0)) (.callAssign "interp" "PyInterpreterState_Get" []) (.seq (.callAssign "interp" "_PyInterpreterState_LookUpIDObject" [(.var "idobj")]) (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop))) (.seq (.ifElse (.binop .and (.var "reqready") (.unop .not (.call "_PyInterpreterState_IsReady" [(.var "interp")]))) (.seq (.ifElse (.binop .eq (.var "idobj") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_InterpreterError"), (.str "cannot %s current interpreter (not ready)"), (.var "op")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_InterpreterError"), (.str "cannot %s interpreter %R (not ready)"), (.var "op"), (.var "idobj")]))) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .and (.var "restricted") (.binop .ne (.call "get_whence" [(.var "interp")]) (.int 5))) (.seq (.ifElse (.binop .eq (.var "idobj") (.int 0)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_InterpreterError"), (.str "cannot %s unrecognized current interpreter"), (.var "op")])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_InterpreterError"), (.str "cannot %s unrecognized interpreter %R"), (.var "op"), (.var "idobj")]))) (.ret (.int 0))) .nop) (.ret (.var "interp"))))) }

def c_Modules__interpretersmodule_c_resolve_interp_L747_spec : Prop :=
  ∀ (h : CHeap) (a_idobj : CVal) (a_restricted : CVal) (a_reqready : CVal) (a_op : CVal),
    (let s_1 := defaultCEnv "_PyInterpreterState_LookUpIDObject" [a_idobj] h; (((evalBinOp .eq a_idobj (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_resolve_interp_L747_fn [a_idobj, a_restricted, a_reqready, a_op] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyInterpreterState_Get" [] h; let s_2 := defaultCEnv "_PyInterpreterState_IsReady" [s_1.1] s_1.2; (((evalBinOp .eq a_idobj (CVal.int 0))).truthy = true → ((evalBinOp .and a_reqready (evalUnOp .not s_2.1))).truthy = true → ((evalBinOp .eq a_idobj (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpretersmodule_c_resolve_interp_L747_fn [a_idobj, a_restricted, a_reqready, a_op] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpretersmodule_c_resolve_interp_L747_fn [a_idobj, a_restricted, a_reqready, a_op] h = (CVal.int 0))))

theorem c_Modules__interpretersmodule_c_resolve_interp_L747_thm : c_Modules__interpretersmodule_c_resolve_interp_L747_spec := by unfold c_Modules__interpretersmodule_c_resolve_interp_L747_spec c_Modules__interpretersmodule_c_resolve_interp_L747_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:807-835` (`interp_new_config`). -/
def c_Modules__interpretersmodule_c_interp_new_config_L807_fn : CFunc :=
  { name := "interp_new_config"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 807
    lineEnd := 835
    params := ["self", "args", "kwds"]
    body := (.seq (.assignLocal "name" (.int 0)) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "|s:_interpreters.new_config"), (.unop .addr (.var "name"))])) (.ret (.int 0)) .nop) (.seq (.assignLocal "overrides" (.var "kwds")) (.seq (.ifElse (.binop .lt (.call "init_named_config" [(.unop .addr (.var "config")), (.var "name")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "overrides") (.int 0)) (.binop .gt (.call "__cwp_PyDict_GET_SIZE" [(.var "overrides")]) (.int 0))) (.ifElse (.binop .lt (.call "_PyInterpreterConfig_UpdateFromDict" [(.unop .addr (.var "config")), (.var "overrides")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.seq (.callAssign "dict" "_PyInterpreterConfig_AsDict" [(.unop .addr (.var "config"))]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "configobj" "_PyNamespace_New" [(.var "dict")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "dict")])) (.ret (.var "configobj"))))))))))) }

def c_Modules__interpretersmodule_c_interp_new_config_L807_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_args : CVal) (o_kwds : Nat),
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "|s:_interpreters.new_config"), (evalUnOp .addr (CVal.int 0))] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_interp_new_config_L807_fn [a_self, a_args, (CVal.ptr o_kwds)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "|s:_interpreters.new_config"), (evalUnOp .addr (CVal.int 0))] h; let s_2 := defaultCEnv "init_named_config" [(evalUnOp .addr CVal.null), (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_interp_new_config_L807_fn [a_self, a_args, (CVal.ptr o_kwds)] h = (CVal.int 0))))

theorem c_Modules__interpretersmodule_c_interp_new_config_L807_thm : c_Modules__interpretersmodule_c_interp_new_config_L807_spec := by unfold c_Modules__interpretersmodule_c_interp_new_config_L807_spec c_Modules__interpretersmodule_c_interp_new_config_L807_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:1042-1090` (`_interpreters_set___main___attrs_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_fn : CFunc :=
  { name := "_interpreters_set___main___attrs_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1042
    lineEnd := 1090
    params := ["module", "id", "updates", "restricted"]
    body := (.seq (.assignLocal "reqready" (.int 1)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "update __main__ for")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "size" "PyDict_Size" [(.var "updates")]) (.seq (.ifElse (.binop .lt (.var "size") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "size") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "arg 2 must be a non-empty dict")])) (.ret (.int 0))) .nop) (.seq (.callAssign "session" "_PyXI_NewSession" []) (.seq (.ifElse (.binop .eq (.var "session") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PyXI_Enter" [(.var "session"), (.var "interp"), (.var "updates"), (.int 0)]) (.int 0)) (.seq (.exprStmt (.call "_PyXI_FreeSession" [(.var "session")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.callAssign "res" "_PyXI_Exit" [(.var "session"), (.int 0), (.int 0)]) (.seq (.exprStmt (.call "_PyXI_FreeSession" [(.var "session")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "res") (.int 0))])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "unresolved error")])) .nop) (.ret (.int 0))) .nop) (.ret (.call "__cwp_Py_None" [])))))))))))))))) }

def c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (a_updates : CVal) (a_restricted : CVal),
    (let s_1 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "update __main__ for")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_fn [a_module, a_id, a_updates, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "update __main__ for")] h; let s_2 := defaultCEnv "PyDict_Size" [a_updates] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_fn [a_module, a_id, a_updates, a_restricted] h = (CVal.int 0))))

theorem c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_thm : c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_spec := by unfold c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_spec c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:1175-1210` (`_interpreters_run_string_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_fn : CFunc :=
  { name := "_interpreters_run_string_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1175
    lineEnd := 1210
    params := ["module", "id", "script", "shared", "restricted"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "reqready" (.int 1)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "run a string in")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.call "__cwp_Py_IS_TYPE" [(.var "script"), (.unop .addr (.var "PyFunction_Type"))]) (.call "__cwp_Py_IS_TYPE" [(.var "script"), (.unop .addr (.var "PyCode_Type"))])) (.seq (.exprStmt (.call "_PyArg_BadArgument" [(.str "_interpreters.run_string"), (.str "argument 2"), (.str "a string"), (.var "script")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "xidata" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.binop .lt (.call "_PyCode_GetScriptXIData" [(.var "tstate"), (.var "script"), (.unop .addr (.var "xidata"))]) (.int 0)) (.seq (.exprStmt (.call "unwrap_not_shareable" [(.var "tstate"), (.int 0)])) (.ret (.int 0))) .nop) (.seq (.assignLocal "runres" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "res" "_run_in_interpreter" [(.var "tstate"), (.var "interp"), (.unop .addr (.var "xidata")), (.int 0), (.var "shared"), (.unop .addr (.var "runres"))]) (.seq (.exprStmt (.call "_PyXIData_Release" [(.unop .addr (.var "xidata"))])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.call "_handle_script_error" [(.unop .addr (.var "runres"))])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "runres") "result") (.int 0))])) (.ret (.call "__cwp_Py_None" [])))))))))))))) }

def c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (o_script : Nat) (a_shared : CVal) (a_restricted : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "run a string in")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_fn [a_module, a_id, (CVal.ptr o_script), a_shared, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "run a string in")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_script), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_script), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or s_3.1 s_4.1)).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_fn [a_module, a_id, (CVal.ptr o_script), a_shared, a_restricted] h = (CVal.int 0))))

theorem c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_thm : c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_spec := by unfold c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_spec c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:1230-1273` (`_interpreters_run_func_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_fn : CFunc :=
  { name := "_interpreters_run_func_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1230
    lineEnd := 1273
    params := ["module", "id", "func", "shared", "restricted"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "reqready" (.int 1)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "run a function in")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "func"), (.unop .addr (.var "PyFunction_Type"))]) (.callAssign "code" "PyFunction_GET_CODE" [(.var "func")]) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "func"), (.unop .addr (.var "PyCode_Type"))]) (.assignLocal "code" (.var "func")) (.seq (.exprStmt (.call "_PyArg_BadArgument" [(.str "_interpreters.run_func"), (.str "argument 2"), (.str "a function"), (.var "func")])) (.ret (.int 0))))) (.seq (.assignLocal "xidata" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.binop .lt (.call "_PyCode_GetScriptXIData" [(.var "tstate"), (.var "code"), (.unop .addr (.var "xidata"))]) (.int 0)) (.seq (.exprStmt (.call "unwrap_not_shareable" [(.var "tstate"), (.int 0)])) (.ret (.int 0))) .nop) (.seq (.assignLocal "runres" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "res" "_run_in_interpreter" [(.var "tstate"), (.var "interp"), (.unop .addr (.var "xidata")), (.int 0), (.var "shared"), (.unop .addr (.var "runres"))]) (.seq (.exprStmt (.call "_PyXIData_Release" [(.unop .addr (.var "xidata"))])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.call "_handle_script_error" [(.unop .addr (.var "runres"))])) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "runres") "result") (.int 0))])) (.ret (.call "__cwp_Py_None" [])))))))))))))) }

def c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (o_func : Nat) (a_shared : CVal) (a_restricted : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "run a function in")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_fn [a_module, a_id, (CVal.ptr o_func), a_shared, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "run a function in")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_func), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_func), (evalUnOp .addr CVal.null)] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → (s_4.1).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_fn [a_module, a_id, (CVal.ptr o_func), a_shared, a_restricted] h = (CVal.int 0))))

theorem c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_thm : c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_spec := by unfold c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_spec c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:1291-1327` (`_interpreters_call_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_fn : CFunc :=
  { name := "_interpreters_call_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1291
    lineEnd := 1327
    params := ["module", "id", "callable", "args", "kwargs", "preserve_exc", "restricted"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "reqready" (.int 1)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "make a call in")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "call" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.binop .lt (.call "_interp_call_pack" [(.var "tstate"), (.unop .addr (.var "call")), (.var "callable"), (.var "args"), (.var "kwargs")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "res_and_exc" (.int 0)) (.seq (.assignLocal "runres" (.opaque "init_list" [(.int 0), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.ifElse (.binop .lt (.call "_run_in_interpreter" [(.var "tstate"), (.var "interp"), (.int 0), (.unop .addr (.var "call")), (.int 0), (.unop .addr (.var "runres"))]) (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "runres") "excinfo") (.int 0)) (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) .nop) (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))]))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.field (.var "runres") "result") (.int 0)) (.binop .eq (.field (.var "runres") "excinfo") (.int 0)))])) (.seq (.callAssign "res_and_exc" "Py_BuildValue" [(.str "OO"), (.ite (.field (.var "runres") "result") (.field (.var "runres") "result") (.unop .addr (.opaque "Py_None" []))), (.ite (.field (.var "runres") "excinfo") (.field (.var "runres") "excinfo") (.unop .addr (.opaque "Py_None" [])))]) (.seq (.exprStmt (.call "_interp_call_clear" [(.unop .addr (.var "call"))])) (.seq (.exprStmt (.call "_run_result_clear" [(.unop .addr (.var "runres"))])) (.ret (.var "res_and_exc"))))))))))))))) }

def c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (a_callable : CVal) (a_args : CVal) (a_kwargs : CVal) (a_preserve_exc : CVal) (a_restricted : CVal),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "make a call in")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_fn [a_module, a_id, a_callable, a_args, a_kwargs, a_preserve_exc, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 1), (CVal.str "make a call in")] s_1.2; let s_3 := defaultCEnv "_interp_call_pack" [s_1.1, (evalUnOp .addr (CVal.opaque "init_list" [(CVal.int 0), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])), a_callable, a_args, a_kwargs] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_fn [a_module, a_id, a_callable, a_args, a_kwargs, a_preserve_exc, a_restricted] h = (CVal.int 0))))

theorem c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_thm : c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_spec := by unfold c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_spec c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:1389-1415` (`_interpreters_get_config_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_fn : CFunc :=
  { name := "_interpreters_get_config_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1389
    lineEnd := 1415
    params := ["module", "id", "restricted"]
    body := (.seq (.ifElse (.binop .eq (.var "id") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "id" (.int 0)) .nop) (.seq (.assignLocal "reqready" (.int 0)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "get the config of")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "_PyInterpreterConfig_InitFromState" [(.unop .addr (.var "config")), (.var "interp")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "dict" "_PyInterpreterConfig_AsDict" [(.unop .addr (.var "config"))]) (.seq (.ifElse (.binop .eq (.var "dict") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "configobj" "_PyNamespace_New" [(.var "dict")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "dict")])) (.ret (.var "configobj"))))))))))) }

def c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (a_restricted : CVal),
    (let s_1 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 0), (CVal.str "get the config of")] h; (((evalBinOp .eq a_id (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_fn [a_module, a_id, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "resolve_interp" [(CVal.int 0), a_restricted, (CVal.int 0), (CVal.str "get the config of")] h; (((evalBinOp .eq a_id (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_fn [a_module, a_id, a_restricted] h = (CVal.int 0))))

theorem c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_thm : c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_spec := by unfold c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_spec c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:1507-1557` (`_interpreters_capture_exception_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_fn : CFunc :=
  { name := "_interpreters_capture_exception_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 1507
    lineEnd := 1557
    params := ["module", "exc_arg"]
    body := (.seq (.assignLocal "exc" (.var "exc_arg")) (.seq (.ifElse (.binop .or (.binop .eq (.var "exc") (.int 0)) (.binop .eq (.var "exc") (.unop .addr (.opaque "Py_None" [])))) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.ifElse (.binop .eq (.var "exc") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop)) (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "exc")]), (.binop .shl (.int 1) (.int 30))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected exception, got %R"), (.var "exc")])) (.ret (.int 0))) .nop)) (.seq (.assignLocal "captured" (.int 0)) (.seq (.callAssign "info" "_PyXI_NewExcInfo" [(.var "exc")]) (.seq (.ifElse (.binop .eq (.var "info") (.int 0)) .nop .nop) (.seq (.callAssign "captured" "_PyXI_ExcInfoAsObject" [(.var "info")]) (.seq (.ifElse (.binop .eq (.var "captured") (.int 0)) .nop .nop) (.seq (.callAssign "formatted" "_PyXI_FormatExcInfo" [(.var "info")]) (.seq (.ifElse (.binop .eq (.var "formatted") (.int 0)) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "captured"))])) .nop) (.seq (.callAssign "res" "PyObject_SetAttrString" [(.var "captured"), (.str "formatted"), (.var "formatted")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "formatted")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.var "captured"))])) .nop) (.seq (.ifElse (.binop .ne (.var "info") (.int 0)) (.exprStmt (.call "_PyXI_FreeExcInfo" [(.var "info")])) .nop) (.seq (.ifElse (.binop .ne (.var "exc") (.var "exc_arg")) (.ifElse (.call "PyErr_Occurred" []) (.exprStmt (.call "PyErr_SetRaisedException" [(.var "exc")])) (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")]))) .nop) (.ret (.var "captured")))))))))))))))) }

def c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_exc_arg : Nat),
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_exc_arg) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_exc_arg) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_fn [a_module, (CVal.ptr o_exc_arg)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "PyErr_GetRaisedException" [] h; let s_2 := defaultCEnv "_PyXI_NewExcInfo" [s_1.1] s_1.2; let s_3 := defaultCEnv "_PyXI_ExcInfoAsObject" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyXI_FormatExcInfo" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyObject_SetAttrString" [s_3.1, (CVal.str "formatted"), s_4.1] s_4.2; (((evalBinOp .or (evalBinOp .eq (CVal.ptr o_exc_arg) (CVal.int 0)) (evalBinOp .eq (CVal.ptr o_exc_arg) (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_5.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.ptr o_exc_arg))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_fn [a_module, (CVal.ptr o_exc_arg)] h = s_3.1)))

theorem c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_thm : c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_spec := by unfold c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_spec c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_fn; c_wp_loop

/-- Mirror of `Modules/_io/_iomodule.c:477-498` (`_io_text_encoding_impl`). -/
def c_Modules__io__iomodule_c__io_text_encoding_impl_L477_fn : CFunc :=
  { name := "_io_text_encoding_impl"
    pyFile := "Modules/_io/_iomodule.c"
    lineStart := 477
    lineEnd := 498
    params := ["module", "encoding", "stacklevel"]
    body := (.seq (.ifElse (.binop .or (.binop .eq (.var "encoding") (.int 0)) (.binop .eq (.var "encoding") (.unop .addr (.opaque "Py_None" [])))) (.seq (.callAssign "interp" "_PyInterpreterState_GET" []) (.seq (.ifElse (.field (.call "_PyInterpreterState_GetConfig" [(.var "interp")]) "warn_default_encoding") (.ifElse (.call "PyErr_WarnEx" [(.var "PyExc_EncodingWarning"), (.str "'encoding' argument not specified"), (.var "stacklevel")]) (.ret (.int 0)) .nop) .nop) (.seq (.assignLocal "preconfig" (.unop .addr (.field (.var "_PyRuntime") "preconfig"))) (.ifElse (.field (.var "preconfig") "utf8_mode") (.assignLocal "encoding" (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_utf_8" []))) (.assignLocal "encoding" (.unop .addr (.opaque "_Py_ID:locale" []))))))) .nop) (.ret (.call "_Py_NewRef" [(.var "encoding")]))) }

def c_Modules__io__iomodule_c__io_text_encoding_impl_L477_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_encoding : CVal) (a_stacklevel : CVal),
    (let s_1 := defaultCEnv "_Py_NewRef" [a_encoding] h; (((evalBinOp .or (evalBinOp .eq a_encoding (CVal.int 0)) (evalBinOp .eq a_encoding (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = false → (callCFuncRet c_Modules__io__iomodule_c__io_text_encoding_impl_L477_fn [a_module, a_encoding, a_stacklevel] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_GET" [] h; let s_2 := defaultCEnv "_PyInterpreterState_GetConfig" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "'encoding' argument not specified"), a_stacklevel] s_2.2; (((evalBinOp .or (evalBinOp .eq a_encoding (CVal.int 0)) (evalBinOp .eq a_encoding (evalUnOp .addr (CVal.opaque "Py_None" []))))).truthy = true → ((fieldVal s_2.2 s_2.1 "warn_default_encoding")).truthy = true → (s_3.1).truthy = true → (callCFuncRet c_Modules__io__iomodule_c__io_text_encoding_impl_L477_fn [a_module, a_encoding, a_stacklevel] h = (CVal.int 0))))

theorem c_Modules__io__iomodule_c__io_text_encoding_impl_L477_thm : c_Modules__io__iomodule_c__io_text_encoding_impl_L477_spec := by unfold c_Modules__io__iomodule_c__io_text_encoding_impl_L477_spec c_Modules__io__iomodule_c__io_text_encoding_impl_L477_fn; c_wp_loop

/-- Mirror of `Modules/_io/bufferedio.c:554-609` (`_io__Buffered_close_impl`). -/
def c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_fn : CFunc :=
  { name := "_io__Buffered_close_impl"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 554
    lineEnd := 609
    params := ["self"]
    body := (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.binop .and (.ite (.call "PyThread_acquire_lock" [(.field (.var "self") "lock"), (.int 0)]) (.int 1) (.call "_enter_buffered_busy" [(.var "self")])) (.int 1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "r" (.ite (.unop .not (.field (.var "self") "buffer")) (.int 1) (.ite (.field (.var "self") "fast_closed_checks") (.call "_PyFileIO_closed" [(.field (.var "self") "raw")]) (.call "buffered_closed" [(.var "self")])))) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .gt (.var "r") (.int 0)) (.callAssign "res" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) .nop) (.seq (.ifElse (.field (.var "self") "finalizing") (.seq (.callAssign "r" "_io__Buffered__dealloc_warn_impl" [(.var "self"), (.var "self")]) (.ifElse (.var "r") (.exprStmt (.call "Py_DECREF" [(.var "r")])) (.exprStmt (.call "PyErr_Clear" [])))) .nop) (.seq (.seq (.assignField (.var "self") "owner" (.int 0)) (.exprStmt (.call "PyThread_release_lock" [(.field (.var "self") "lock")]))) (.seq (.callAssign "r" "_PyFile_Flush" [(.var "self")]) (.seq (.ifElse (.unop .not (.binop .and (.ite (.call "PyThread_acquire_lock" [(.field (.var "self") "lock"), (.int 0)]) (.int 1) (.call "_enter_buffered_busy" [(.var "self")])) (.int 1))) (.ret (.int 0)) .nop) (.seq (.assignLocal "exc" (.int 0)) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) (.callAssign "exc" "PyErr_GetRaisedException" []) .nop) (.seq (.callAssign "res" "PyObject_CallMethodNoArgs" [(.field (.var "self") "raw"), (.unop .addr (.opaque "_Py_ID:close" []))]) (.seq (.ifElse (.field (.var "self") "buffer") (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "self") "buffer")])) (.assignField (.var "self") "buffer" (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.var "exc") (.int 0)) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "res"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop)))) .nop) (.seq (.assignField (.var "self") "read_end" (.int 0)) (.seq (.assignField (.var "self") "pos" (.int 0)) (.seq (.seq (.assignField (.var "self") "owner" (.int 0)) (.exprStmt (.call "PyThread_release_lock" [(.field (.var "self") "lock")]))) (.ret (.var "res")))))))))))))))))))) }

def c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_fn [(CVal.ptr o_self)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyThread_acquire_lock" [(h.fields o_self "lock"), (CVal.int 0)] h; let s_2 := defaultCEnv "_enter_buffered_busy" [(CVal.ptr o_self)] s_1.2; (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .and (if (s_1.1).truthy then ((CVal.int 1), s_1.2) else (s_2.1, s_2.2)).1 (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_fn [(CVal.ptr o_self)] h = (CVal.int 0))))

theorem c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_thm : c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_spec := by unfold c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_spec c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_fn; c_wp_loop

/-- Mirror of `Modules/_io/bufferedio.c:805-835` (`_buffered_raw_seek`). -/
def c_Modules__io_bufferedio_c__buffered_raw_seek_L805_fn : CFunc :=
  { name := "_buffered_raw_seek"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 805
    lineEnd := 835
    params := ["self", "target", "whence"]
    body := (.seq (.callAssign "posobj" "PyLong_FromSsize_t" [(.var "target")]) (.seq (.ifElse (.binop .eq (.var "posobj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "whenceobj" "PyLong_FromLong" [(.var "whence")]) (.seq (.ifElse (.binop .eq (.var "whenceobj") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "posobj")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "PyObject_CallMethodObjArgs" [(.field (.var "self") "raw"), (.unop .addr (.opaque "_Py_ID:seek" [])), (.var "posobj"), (.var "whenceobj"), (.int 0)]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "posobj")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "whenceobj")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "n" "PyNumber_AsOff_t" [(.var "res"), (.var "PyExc_ValueError")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_OSError"), (.str "Raw stream returned invalid position %zd"), (.var "n")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "self") "abs_pos" (.var "n")) (.ret (.var "n")))))))))))))) }

def c_Modules__io_bufferedio_c__buffered_raw_seek_L805_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_target : CVal) (a_whence : CVal),
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [a_target] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c__buffered_raw_seek_L805_fn [(CVal.ptr o_self), a_target, a_whence] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [a_target] h; let s_2 := defaultCEnv "PyLong_FromLong" [a_whence] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c__buffered_raw_seek_L805_fn [(CVal.ptr o_self), a_target, a_whence] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules__io_bufferedio_c__buffered_raw_seek_L805_thm : c_Modules__io_bufferedio_c__buffered_raw_seek_L805_spec := by unfold c_Modules__io_bufferedio_c__buffered_raw_seek_L805_spec c_Modules__io_bufferedio_c__buffered_raw_seek_L805_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-send-L3127"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_send"]
    statement := "channelsmod_send satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3127-3183"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_send_L3127_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-send-buffer-L3192"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_send_buffer"]
    statement := "channelsmod_send_buffer satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3192-3254"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_send_buffer_L3192_thm },
  { id := "c-wp-Modules-interpchannelsmodule-c-channelsmod-recv-L3263"
    pyFile := "Modules/_interpchannelsmodule.c"
    pyFns := ["channelsmod_recv"]
    statement := "channelsmod_recv satisfies exact postconditions on 1 branch path(s)"
    source := "Modules/_interpchannelsmodule.c:3263-3296"
    status := .proven
    prop := ``c_Modules__interpchannelsmodule_c_channelsmod_recv_L3263_spec
    thm := some ``c_Modules__interpchannelsmodule_c_channelsmod_recv_L3263_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-release-xid-data-L40"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_release_xid_data"]
    statement := "_release_xid_data satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:40-68"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__release_xid_data_L40_spec
    thm := some ``c_Modules__interpqueuesmodule_c__release_xid_data_L40_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-idarg-int64-converter-L103"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["idarg_int64_converter"]
    statement := "idarg_int64_converter satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:103-138"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_spec
    thm := some ``c_Modules__interpqueuesmodule_c_idarg_int64_converter_L103_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-traverse-module-state-L177"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["traverse_module_state"]
    statement := "traverse_module_state satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpqueuesmodule.c:177-189"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c_traverse_module_state_L177_spec
    thm := some ``c_Modules__interpqueuesmodule_c_traverse_module_state_L177_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-add-L632"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_add"]
    statement := "_queue_add satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpqueuesmodule.c:632-665"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_add_L632_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_add_L632_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-next-L668"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_next"]
    statement := "_queue_next satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_interpqueuesmodule.c:668-691"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_next_L668_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_next_L668_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queue-clear-interpreter-L740"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queue_clear_interpreter"]
    statement := "_queue_clear_interpreter satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Modules/_interpqueuesmodule.c:740-774"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queue_clear_interpreter_L740_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-queues-decref-L998"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_queues_decref"]
    statement := "_queues_decref satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:998-1033"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__queues_decref_L998_spec
    thm := some ``c_Modules__interpqueuesmodule_c__queues_decref_L998_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-create-impl-L1514"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_create_impl"]
    statement := "_interpqueues_create_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1514-1549"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_create_impl_L1514_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-put-impl-L1624"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues_put_impl"]
    statement := "_interpqueues_put_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1624-1652"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues_put_impl_L1624_thm },
  { id := "c-wp-Modules-interpqueuesmodule-c-interpqueues-register-heap-types-impl-L1826"
    pyFile := "Modules/_interpqueuesmodule.c"
    pyFns := ["_interpqueues__register_heap_types_impl"]
    statement := "_interpqueues__register_heap_types_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpqueuesmodule.c:1826-1853"
    status := .proven
    prop := ``c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_spec
    thm := some ``c_Modules__interpqueuesmodule_c__interpqueues__register_heap_types_impl_L1826_thm },
  { id := "c-wp-Modules-interpretersmodule-c-init-named-config-L390"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["init_named_config"]
    statement := "init_named_config satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:390-414"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_init_named_config_L390_spec
    thm := some ``c_Modules__interpretersmodule_c_init_named_config_L390_thm },
  { id := "c-wp-Modules-interpretersmodule-c-config-from-object-L417"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["config_from_object"]
    statement := "config_from_object satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpretersmodule.c:417-446"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_config_from_object_L417_spec
    thm := some ``c_Modules__interpretersmodule_c_config_from_object_L417_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interp-call-clear-L461"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interp_call_clear"]
    statement := "_interp_call_clear satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:461-473"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interp_call_clear_L461_spec
    thm := some ``c_Modules__interpretersmodule_c__interp_call_clear_L461_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interp-call-pack-L476"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interp_call_pack"]
    statement := "_interp_call_pack satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpretersmodule.c:476-531"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interp_call_pack_L476_spec
    thm := some ``c_Modules__interpretersmodule_c__interp_call_pack_L476_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interp-call-unpack-L548"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interp_call_unpack"]
    statement := "_interp_call_unpack satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:548-593"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interp_call_unpack_L548_spec
    thm := some ``c_Modules__interpretersmodule_c__interp_call_unpack_L548_thm },
  { id := "c-wp-Modules-interpretersmodule-c-run-in-interpreter-L658"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_run_in_interpreter"]
    statement := "_run_in_interpreter satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpretersmodule.c:658-734"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__run_in_interpreter_L658_spec
    thm := some ``c_Modules__interpretersmodule_c__run_in_interpreter_L658_thm },
  { id := "c-wp-Modules-interpretersmodule-c-resolve-interp-L747"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["resolve_interp"]
    statement := "resolve_interp satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:747-785"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_resolve_interp_L747_spec
    thm := some ``c_Modules__interpretersmodule_c_resolve_interp_L747_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interp-new-config-L807"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["interp_new_config"]
    statement := "interp_new_config satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:807-835"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_interp_new_config_L807_spec
    thm := some ``c_Modules__interpretersmodule_c_interp_new_config_L807_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-set-main-attrs-impl-L1042"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_set___main___attrs_impl"]
    statement := "_interpreters_set___main___attrs_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpretersmodule.c:1042-1090"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_set___main___attrs_impl_L1042_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-run-string-impl-L1175"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_run_string_impl"]
    statement := "_interpreters_run_string_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:1175-1210"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_run_string_impl_L1175_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-run-func-impl-L1230"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_run_func_impl"]
    statement := "_interpreters_run_func_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:1230-1273"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_run_func_impl_L1230_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-call-impl-L1291"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_call_impl"]
    statement := "_interpreters_call_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpretersmodule.c:1291-1327"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_call_impl_L1291_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-get-config-impl-L1389"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_get_config_impl"]
    statement := "_interpreters_get_config_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:1389-1415"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_get_config_impl_L1389_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-capture-exception-impl-L1507"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_capture_exception_impl"]
    statement := "_interpreters_capture_exception_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/_interpretersmodule.c:1507-1557"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_capture_exception_impl_L1507_thm },
  { id := "c-wp-Modules-io-iomodule-c-io-text-encoding-impl-L477"
    pyFile := "Modules/_io/_iomodule.c"
    pyFns := ["_io_text_encoding_impl"]
    statement := "_io_text_encoding_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_io/_iomodule.c:477-498"
    status := .proven
    prop := ``c_Modules__io__iomodule_c__io_text_encoding_impl_L477_spec
    thm := some ``c_Modules__io__iomodule_c__io_text_encoding_impl_L477_thm },
  { id := "c-wp-Modules-io-bufferedio-c-io-Buffered-close-impl-L554"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_io__Buffered_close_impl"]
    statement := "_io__Buffered_close_impl satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/_io/bufferedio.c:554-609"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_spec
    thm := some ``c_Modules__io_bufferedio_c__io__Buffered_close_impl_L554_thm },
  { id := "c-wp-Modules-io-bufferedio-c-buffered-raw-seek-L805"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_buffered_raw_seek"]
    statement := "_buffered_raw_seek satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/_io/bufferedio.c:805-835"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__buffered_raw_seek_L805_spec
    thm := some ``c_Modules__io_bufferedio_c__buffered_raw_seek_L805_thm }
]

end PyLean.CWP.CWave29f
