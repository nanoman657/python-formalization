import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave26f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_interpretersmodule.c:298-320` (`register_memoryview_xid`). -/
def c_Modules__interpretersmodule_c_register_memoryview_xid_L298_fn : CFunc :=
  { name := "register_memoryview_xid"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 298
    lineEnd := 320
    params := ["mod", "p_state"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.unop .deref (.var "p_state")) (.int 0))])) (.seq (.callAssign "cls" "PyType_FromModuleAndSpec" [(.var "mod"), (.unop .addr (.var "XIBufferViewType_spec")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "cls") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddType" [(.var "mod"), (.var "cls")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cls")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "cls")) (.seq (.ifElse (.binop .lt (.call "ensure_xid_class" [(.unop .addr (.var "PyMemoryView_Type")), (.opaque "compound_lit" [])]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))) }

def c_Modules__interpretersmodule_c_register_memoryview_xid_L298_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_p_state : CVal),
    (let s_1 := defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_register_memoryview_xid_L298_fn [a_mod, a_p_state] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "PyModule_AddType" [a_mod, s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_register_memoryview_xid_L298_fn [a_mod, a_p_state] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "PyModule_AddType" [a_mod, s_1.1] s_1.2; let s_3 := defaultCEnv "ensure_xid_class" [(evalUnOp .addr CVal.null), (CVal.opaque "compound_lit" [])] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_register_memoryview_xid_L298_fn [a_mod, a_p_state] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_FromModuleAndSpec" [a_mod, (evalUnOp .addr CVal.null), (CVal.int 0)] h; let s_2 := defaultCEnv "PyModule_AddType" [a_mod, s_1.1] s_1.2; let s_3 := defaultCEnv "ensure_xid_class" [(evalUnOp .addr CVal.null), (CVal.opaque "compound_lit" [])] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c_register_memoryview_xid_L298_fn [a_mod, a_p_state] h = (CVal.int 0))))

theorem c_Modules__interpretersmodule_c_register_memoryview_xid_L298_thm : c_Modules__interpretersmodule_c_register_memoryview_xid_L298_spec := by unfold c_Modules__interpretersmodule_c_register_memoryview_xid_L298_spec c_Modules__interpretersmodule_c_register_memoryview_xid_L298_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:358-364` (`traverse_module_state`). -/
def c_Modules__interpretersmodule_c_traverse_module_state_L358_fn : CFunc :=
  { name := "traverse_module_state"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 358
    lineEnd := 364
    params := ["state", "visit", "arg"]
    body := (.seq (.ifElse (.field (.var "state") "XIBufferViewType") (.seq (.callAssign "_vret" "__cwp_Py_VISIT" [(.field (.var "state") "XIBufferViewType")]) (.ifElse (.var "_vret") (.ret (.var "_vret")) .nop)) .nop) (.ret (.int 0))) }

def c_Modules__interpretersmodule_c_traverse_module_state_L358_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_visit : CVal) (a_arg : CVal),
    (((h.fields o_state "XIBufferViewType")).truthy = true → ((CVal.int 0)).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c_traverse_module_state_L358_fn [(CVal.ptr o_state), a_visit, a_arg] h = (CVal.int 0))) ∧
    (((h.fields o_state "XIBufferViewType")).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c_traverse_module_state_L358_fn [(CVal.ptr o_state), a_visit, a_arg] h = (CVal.int 0)))

theorem c_Modules__interpretersmodule_c_traverse_module_state_L358_thm : c_Modules__interpretersmodule_c_traverse_module_state_L358_spec := by unfold c_Modules__interpretersmodule_c_traverse_module_state_L358_spec c_Modules__interpretersmodule_c_traverse_module_state_L358_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:534-545` (`wrap_notshareable`). -/
def c_Modules__interpretersmodule_c_wrap_notshareable_L534_fn : CFunc :=
  { name := "wrap_notshareable"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 534
    lineEnd := 545
    params := ["tstate", "label"]
    body := (.seq (.ifElse (.unop .not (.call "is_notshareable_raised" [(.var "tstate")])) (.ret .void) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ne (.var "label") (.int 0)) (.binop .gt (.call "strlen" [(.var "label")]) (.int 0)))])) (.seq (.callAssign "cause" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "_PyXIData_FormatNotShareableError" [(.var "tstate"), (.str "%s not shareable"), (.var "label")])) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "PyException_SetCause" [(.var "exc"), (.var "cause")])) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])))))))) }

def c_Modules__interpretersmodule_c_wrap_notshareable_L534_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_label : CVal),
    (let s_1 := defaultCEnv "is_notshareable_raised" [a_tstate] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c_wrap_notshareable_L534_fn [a_tstate, a_label] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "is_notshareable_raised" [a_tstate] h; let s_2 := defaultCEnv "strlen" [a_label] s_1.2; let s_3 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] s_2.2; let s_4 := defaultCEnv "_PyXIData_FormatNotShareableError" [a_tstate, (CVal.str "%s not shareable"), a_label] s_3.2; let s_5 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] s_4.2; let s_6 := defaultCEnv "PyException_SetCause" [s_5.1, s_3.1] s_5.2; let s_7 := defaultCEnv "_PyErr_SetRaisedException" [a_tstate, s_5.1] s_6.2; (((evalUnOp .not s_1.1)).truthy = false → ((callCFuncHeap c_Modules__interpretersmodule_c_wrap_notshareable_L534_fn [a_tstate, a_label] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Modules__interpretersmodule_c_wrap_notshareable_L534_fn [a_tstate, a_label] h).exc = (s_7.2).exc)))

theorem c_Modules__interpretersmodule_c_wrap_notshareable_L534_thm : c_Modules__interpretersmodule_c_wrap_notshareable_L534_spec := by unfold c_Modules__interpretersmodule_c_wrap_notshareable_L534_spec c_Modules__interpretersmodule_c_wrap_notshareable_L534_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:869-902` (`_interpreters_create_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn : CFunc :=
  { name := "_interpreters_create_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 869
    lineEnd := 902
    params := ["module", "configobj", "reqrefs"]
    body := (.seq (.ifElse (.binop .lt (.call "config_from_object" [(.var "configobj"), (.unop .addr (.var "config"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "whence" (.int 5)) (.seq (.callAssign "interp" "_PyXI_NewInterpreter" [(.unop .addr (.var "config")), (.unop .addr (.var "whence")), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.seq (.callAssign "exc" "PyErr_GetRaisedException" []) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "exc") (.int 0))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_InterpreterError"), (.str "interpreter creation failed")])) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])) (.ret (.int 0)))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyInterpreterState_IsReady" [(.var "interp")])])) (.seq (.callAssign "idobj" "_PyInterpreterState_GetIDObject" [(.var "interp")]) (.seq (.ifElse (.binop .eq (.var "idobj") (.int 0)) (.seq (.exprStmt (.call "_PyXI_EndInterpreter" [(.var "interp"), (.int 0), (.int 0)])) (.ret (.int 0))) .nop) (.seq (.ifElse (.var "reqrefs") (.exprStmt (.call "_PyInterpreterState_RequireIDRef" [(.var "interp"), (.int 1)])) .nop) (.ret (.var "idobj")))))))))) }

def c_Modules__interpretersmodule_c__interpreters_create_impl_L869_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_configobj : CVal) (a_reqrefs : CVal),
    (let s_1 := defaultCEnv "config_from_object" [a_configobj, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn [a_module, a_configobj, a_reqrefs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "config_from_object" [a_configobj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyXI_NewInterpreter" [(evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 5)), (CVal.int 0), (CVal.int 0)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn [a_module, a_configobj, a_reqrefs] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn [a_module, a_configobj, a_reqrefs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "config_from_object" [a_configobj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyXI_NewInterpreter" [(evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 5)), (CVal.int 0), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsReady" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyInterpreterState_GetIDObject" [s_2.1] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn [a_module, a_configobj, a_reqrefs] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "config_from_object" [a_configobj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyXI_NewInterpreter" [(evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 5)), (CVal.int 0), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsReady" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyInterpreterState_GetIDObject" [s_2.1] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (a_reqrefs).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn [a_module, a_configobj, a_reqrefs] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "config_from_object" [a_configobj, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_PyXI_NewInterpreter" [(evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 5)), (CVal.int 0), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_IsReady" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyInterpreterState_GetIDObject" [s_2.1] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (a_reqrefs).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn [a_module, a_configobj, a_reqrefs] h = s_4.1)))

theorem c_Modules__interpretersmodule_c__interpreters_create_impl_L869_thm : c_Modules__interpretersmodule_c__interpreters_create_impl_L869_spec := by unfold c_Modules__interpretersmodule_c__interpreters_create_impl_L869_spec c_Modules__interpretersmodule_c__interpreters_create_impl_L869_fn; c_wp_loop

/-- Mirror of `Modules/_interpretersmodule.c:918-952` (`_interpreters_destroy_impl`). -/
def c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn : CFunc :=
  { name := "_interpreters_destroy_impl"
    pyFile := "Modules/_interpretersmodule.c"
    lineStart := 918
    lineEnd := 952
    params := ["module", "id", "restricted"]
    body := (.seq (.assignLocal "reqready" (.int 0)) (.seq (.callAssign "interp" "resolve_interp" [(.var "id"), (.var "restricted"), (.var "reqready"), (.str "destroy")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "current" "_get_current_interp" []) (.seq (.ifElse (.binop .eq (.var "current") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "interp") (.var "current")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_InterpreterError"), (.str "cannot destroy the current interpreter")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.call "is_running_main" [(.var "interp")]) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_InterpreterError"), (.str "interpreter running")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "_PyXI_EndInterpreter" [(.var "interp"), (.int 0), (.int 0)])) (.ret (.call "__cwp_Py_None" [])))))))))) }

def c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_id : CVal) (a_restricted : CVal),
    (let s_1 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 0), (CVal.str "destroy")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn [a_module, a_id, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 0), (CVal.str "destroy")] h; let s_2 := defaultCEnv "_get_current_interp" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn [a_module, a_id, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 0), (CVal.str "destroy")] h; let s_2 := defaultCEnv "_get_current_interp" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 s_2.1)).truthy = true → ((callCFuncHeap c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn [a_module, a_id, a_restricted] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn [a_module, a_id, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 0), (CVal.str "destroy")] h; let s_2 := defaultCEnv "_get_current_interp" [] s_1.2; let s_3 := defaultCEnv "is_running_main" [s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 s_2.1)).truthy = false → (s_3.1).truthy = true → ((callCFuncHeap c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn [a_module, a_id, a_restricted] h).exc.isSome = true ∧ callCFuncRet c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn [a_module, a_id, a_restricted] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "resolve_interp" [a_id, a_restricted, (CVal.int 0), (CVal.str "destroy")] h; let s_2 := defaultCEnv "_get_current_interp" [] s_1.2; let s_3 := defaultCEnv "is_running_main" [s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 s_2.1)).truthy = false → (s_3.1).truthy = false → (callCFuncRet c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn [a_module, a_id, a_restricted] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_thm : c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_spec := by unfold c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_spec c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:311-340` (`PyCField_get_bit_size`). -/
def c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_fn : CFunc :=
  { name := "PyCField_get_bit_size"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 311
    lineEnd := 340
    params := ["self", "_unused_closure"]
    body := (.seq (.assignLocal "field" (.var "self")) (.seq (.ifElse (.field (.var "field") "bitfield_size") (.ret (.call "PyLong_FromSsize_t" [(.field (.var "field") "bitfield_size")])) .nop) (.seq (.ifElse (.binop .lt (.field (.var "field") "byte_size") (.binop .div (.int 9223372036854775807) (.int 8))) (.ret (.call "PyLong_FromSsize_t" [(.binop .mul (.field (.var "field") "byte_size") (.int 8))])) .nop) (.seq (.assignLocal "byte_size_obj" (.int 0)) (.seq (.assignLocal "eight" (.int 0)) (.seq (.assignLocal "result" (.int 0)) (.seq (.callAssign "byte_size_obj" "PyLong_FromSsize_t" [(.field (.var "field") "byte_size")]) (.seq (.ifElse (.unop .not (.var "byte_size_obj")) .nop .nop) (.seq (.callAssign "eight" "PyLong_FromLong" [(.int 8)]) (.seq (.ifElse (.unop .not (.var "eight")) .nop .nop) (.seq (.callAssign "result" "PyNumber_Multiply" [(.var "byte_size_obj"), (.var "eight")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "byte_size_obj")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "eight")])) (.ret (.var "result"))))))))))))))) }

def c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [(h.fields o_self "bitfield_size")] h; (((h.fields o_self "bitfield_size")).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_fn [(CVal.ptr o_self), a__unused_closure] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [(evalBinOp .mul (h.fields o_self "byte_size") (CVal.int 8))] h; (((h.fields o_self "bitfield_size")).truthy = false → ((evalBinOp .lt (h.fields o_self "byte_size") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 8)))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_fn [(CVal.ptr o_self), a__unused_closure] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [(h.fields o_self "byte_size")] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 8)] s_1.2; let s_3 := defaultCEnv "PyNumber_Multiply" [s_1.1, s_2.1] s_2.2; (((h.fields o_self "bitfield_size")).truthy = false → ((evalBinOp .lt (h.fields o_self "byte_size") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 8)))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_fn [(CVal.ptr o_self), a__unused_closure] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [(h.fields o_self "byte_size")] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 8)] s_1.2; let s_3 := defaultCEnv "PyNumber_Multiply" [s_1.1, s_2.1] s_2.2; (((h.fields o_self "bitfield_size")).truthy = false → ((evalBinOp .lt (h.fields o_self "byte_size") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 8)))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_fn [(CVal.ptr o_self), a__unused_closure] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [(h.fields o_self "byte_size")] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 8)] s_1.2; let s_3 := defaultCEnv "PyNumber_Multiply" [s_1.1, s_2.1] s_2.2; (((h.fields o_self "bitfield_size")).truthy = false → ((evalBinOp .lt (h.fields o_self "byte_size") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 8)))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_fn [(CVal.ptr o_self), a__unused_closure] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyLong_FromSsize_t" [(h.fields o_self "byte_size")] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 8)] s_1.2; let s_3 := defaultCEnv "PyNumber_Multiply" [s_1.1, s_2.1] s_2.2; (((h.fields o_self "bitfield_size")).truthy = false → ((evalBinOp .lt (h.fields o_self "byte_size") (evalBinOp .div (CVal.int 9223372036854775807) (CVal.int 8)))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_fn [(CVal.ptr o_self), a__unused_closure] h = s_3.1)))

theorem c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_thm : c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_spec := by unfold c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_spec c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:670-683` (`v_set`). -/
def c_Modules__ctypes_cfield_c_v_set_L670_fn : CFunc :=
  { name := "v_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 670
    lineEnd := 683
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_short" [])))])) (.switch (.call "PyObject_IsTrue" [(.var "value")]) [(0, (.seq (.exprStmt (.int 0)) (.ret (.call "__cwp_Py_None" []))))] (.seq (.exprStmt (.int 65535)) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__ctypes_cfield_c_v_set_L670_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_value] s_1.2; (s_2.1 = CVal.int 0 → (callCFuncRet c_Modules__ctypes_cfield_c_v_set_L670_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_value] s_1.2; ((∀ k ∈ [0], s_2.1 ≠ CVal.int k) → (callCFuncRet c_Modules__ctypes_cfield_c_v_set_L670_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__ctypes_cfield_c_v_set_L670_thm : c_Modules__ctypes_cfield_c_v_set_L670_spec := by unfold c_Modules__ctypes_cfield_c_v_set_L670_spec c_Modules__ctypes_cfield_c_v_set_L670_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:694-707` (`bool_set`). -/
def c_Modules__ctypes_cfield_c_bool_set_L694_fn : CFunc :=
  { name := "bool_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 694
    lineEnd := 707
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_bool" [])))])) (.switch (.call "PyObject_IsTrue" [(.var "value")]) [(0, (.seq (.exprStmt (.int 0)) (.ret (.call "__cwp_Py_None" []))))] (.seq (.exprStmt (.int 1)) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__ctypes_cfield_c_bool_set_L694_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_value] s_1.2; (s_2.1 = CVal.int 0 → (callCFuncRet c_Modules__ctypes_cfield_c_bool_set_L694_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyObject_IsTrue" [a_value] s_1.2; ((∀ k ∈ [0], s_2.1 ≠ CVal.int k) → (callCFuncRet c_Modules__ctypes_cfield_c_bool_set_L694_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__ctypes_cfield_c_bool_set_L694_thm : c_Modules__ctypes_cfield_c_bool_set_L694_spec := by unfold c_Modules__ctypes_cfield_c_bool_set_L694_spec c_Modules__ctypes_cfield_c_bool_set_L694_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:796-818` (`Zd_set_sw`). -/
def c_Modules__ctypes_cfield_c_Zd_set_sw_L796_fn : CFunc :=
  { name := "Zd_set_sw"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 796
    lineEnd := 818
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_double" []))))])) (.seq (.callAssign "c" "PyComplex_AsCComplex" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "c") "real") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.call "PyFloat_Pack8" [(.field (.var "c") "real"), (.var "ptr"), (.int 0)]) (.call "PyFloat_Pack8" [(.field (.var "c") "imag"), (.binop .add (.var "ptr") (.opaque "sizeof_double" [])), (.int 0)])) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__ctypes_cfield_c_Zd_set_sw_L796_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_value] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "real") (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Zd_set_sw_L796_fn [a_ptr, a_value, a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_value] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyFloat_Pack8" [(fieldVal s_3.2 s_2.1 "real"), a_ptr, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "PyFloat_Pack8" [(fieldVal s_4.2 s_2.1 "imag"), (evalBinOp .add a_ptr (CVal.opaque "sizeof_double" [])), (CVal.int 0)] s_4.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "real") (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .or s_4.1 s_5.1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Zd_set_sw_L796_fn [a_ptr, a_value, a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_value] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyFloat_Pack8" [(fieldVal s_3.2 s_2.1 "real"), a_ptr, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "PyFloat_Pack8" [(fieldVal s_4.2 s_2.1 "imag"), (evalBinOp .add a_ptr (CVal.opaque "sizeof_double" [])), (CVal.int 0)] s_4.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "real") (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .or s_4.1 s_5.1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_Zd_set_sw_L796_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__ctypes_cfield_c_Zd_set_sw_L796_thm : c_Modules__ctypes_cfield_c_Zd_set_sw_L796_spec := by unfold c_Modules__ctypes_cfield_c_Zd_set_sw_L796_spec c_Modules__ctypes_cfield_c_Zd_set_sw_L796_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:859-881` (`Zf_set_sw`). -/
def c_Modules__ctypes_cfield_c_Zf_set_sw_L859_fn : CFunc :=
  { name := "Zf_set_sw"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 859
    lineEnd := 881
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.binop .mul (.int 2) (.opaque "sizeof_float" []))))])) (.seq (.callAssign "c" "PyComplex_AsCComplex" [(.var "value")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "c") "real") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .or (.call "PyFloat_Pack4" [(.field (.var "c") "real"), (.var "ptr"), (.int 0)]) (.call "PyFloat_Pack4" [(.field (.var "c") "imag"), (.binop .add (.var "ptr") (.opaque "sizeof_float" [])), (.int 0)])) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__ctypes_cfield_c_Zf_set_sw_L859_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_value : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_value] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "real") (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Zf_set_sw_L859_fn [a_ptr, a_value, a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_value] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyFloat_Pack4" [(fieldVal s_3.2 s_2.1 "real"), a_ptr, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "PyFloat_Pack4" [(fieldVal s_4.2 s_2.1 "imag"), (evalBinOp .add a_ptr (CVal.opaque "sizeof_float" [])), (CVal.int 0)] s_4.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "real") (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .or s_4.1 s_5.1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Zf_set_sw_L859_fn [a_ptr, a_value, a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyComplex_AsCComplex" [a_value] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; let s_4 := defaultCEnv "PyFloat_Pack4" [(fieldVal s_3.2 s_2.1 "real"), a_ptr, (CVal.int 0)] s_3.2; let s_5 := defaultCEnv "PyFloat_Pack4" [(fieldVal s_4.2 s_2.1 "imag"), (evalBinOp .add a_ptr (CVal.opaque "sizeof_float" [])), (CVal.int 0)] s_4.2; (((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "real") (evalUnOp .neg (CVal.int 1))) s_3.1)).truthy = false → ((evalBinOp .or s_4.1 s_5.1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_Zf_set_sw_L859_fn [a_ptr, a_value, a_size] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__ctypes_cfield_c_Zf_set_sw_L859_thm : c_Modules__ctypes_cfield_c_Zf_set_sw_L859_spec := by unfold c_Modules__ctypes_cfield_c_Zf_set_sw_L859_spec c_Modules__ctypes_cfield_c_Zf_set_sw_L859_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:1100-1130` (`u_set`). -/
def c_Modules__ctypes_cfield_c_u_set_L1100_fn : CFunc :=
  { name := "u_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1100
    lineEnd := 1130
    params := ["ptr", "value", "size"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.call "NUM_BITS" [(.var "size")]) (.binop .eq (.var "size") (.opaque "sizeof_wchar_t" [])))])) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "a unicode character expected, not instance of %T"), (.var "value")])) (.ret (.int 0))) .nop) (.seq (.callAssign "len" "PyUnicode_AsWideChar" [(.var "value"), (.var "chars"), (.int 2)]) (.seq (.ifElse (.binop .ne (.var "len") (.int 1)) (.seq (.ifElse (.binop .ne (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "value")]) (.int 1)) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "a unicode character expected, not a string of length %zd"), (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "value")])])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "the string %A cannot be converted to a single wchar_t character"), (.var "value")]))) (.ret (.int 0))) .nop) (.seq (.exprStmt (.index (.var "chars") (.int 0))) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Modules__ctypes_cfield_c_u_set_L1100_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (o_value : Nat) (a_size : CVal),
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_u_set_L1100_fn [a_ptr, (CVal.ptr o_value), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_u_set_L1100_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideChar" [(CVal.ptr o_value), CVal.null, (CVal.int 2)] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 1))).truthy = true → ((evalBinOp .ne (s_3.2.fields o_value "__size__") (CVal.int 1))).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_u_set_L1100_fn [a_ptr, (CVal.ptr o_value), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_u_set_L1100_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideChar" [(CVal.ptr o_value), CVal.null, (CVal.int 2)] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 1))).truthy = true → ((evalBinOp .ne (s_3.2.fields o_value "__size__") (CVal.int 1))).truthy = false → ((callCFuncHeap c_Modules__ctypes_cfield_c_u_set_L1100_fn [a_ptr, (CVal.ptr o_value), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_u_set_L1100_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "NUM_BITS" [a_size] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideChar" [(CVal.ptr o_value), CVal.null, (CVal.int 2)] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 1))).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_u_set_L1100_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__ctypes_cfield_c_u_set_L1100_thm : c_Modules__ctypes_cfield_c_u_set_L1100_spec := by unfold c_Modules__ctypes_cfield_c_u_set_L1100_spec c_Modules__ctypes_cfield_c_u_set_L1100_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:1142-1162` (`U_get`). -/
def c_Modules__ctypes_cfield_c_U_get_L1142_fn (fuel : Nat) : CFunc :=
  { name := "U_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1142
    lineEnd := 1162
    params := ["ptr", "size"]
    body := (.seq (.assignLocal "size" (.binop .div (.var "size") (.opaque "sizeof_wchar_t" []))) (.seq (.assignLocal "p" (.var "ptr")) (.seq (.seq (.assignLocal "len" (.int 0)) (.whileLoop fuel (.binop .lt (.var "len") (.var "size")) (.seq (.ifElse (.unop .not (.index (.var "p") (.var "len"))) .nop .nop) (.assignLocal "len" (.binop .add (.var "len") (.int 1)))))) (.ret (.call "PyUnicode_FromWideChar" [(.var "ptr"), (.var "len")]))))) }

def c_Modules__ctypes_cfield_c_U_get_L1142_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ptr : Nat) (a_size : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [(CVal.ptr o_ptr), (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) (evalBinOp .div a_size (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes_cfield_c_U_get_L1142_fn (fuel + 2)) [(CVal.ptr o_ptr), a_size] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [(CVal.ptr o_ptr), (evalBinOp .add (CVal.int 0) (CVal.int 1))] h; (((evalBinOp .lt (CVal.int 0) (evalBinOp .div a_size (CVal.opaque "sizeof_wchar_t" [])))).truthy = true → ((evalUnOp .not (h.arr o_ptr 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div a_size (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes_cfield_c_U_get_L1142_fn (fuel + 2)) [(CVal.ptr o_ptr), a_size] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromWideChar" [(CVal.ptr o_ptr), (evalBinOp .add (CVal.int 0) (CVal.int 1))] h; (((evalBinOp .lt (CVal.int 0) (evalBinOp .div a_size (CVal.opaque "sizeof_wchar_t" [])))).truthy = true → ((evalUnOp .not (h.arr o_ptr 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (evalBinOp .div a_size (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → (callCFuncRet (c_Modules__ctypes_cfield_c_U_get_L1142_fn (fuel + 2)) [(CVal.ptr o_ptr), a_size] h = s_1.1)))

theorem c_Modules__ctypes_cfield_c_U_get_L1142_thm : c_Modules__ctypes_cfield_c_U_get_L1142_spec := by unfold c_Modules__ctypes_cfield_c_U_get_L1142_spec c_Modules__ctypes_cfield_c_U_get_L1142_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:1165-1196` (`U_set`). -/
def c_Modules__ctypes_cfield_c_U_set_L1165_fn : CFunc :=
  { name := "U_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1165
    lineEnd := 1196
    params := ["ptr", "value", "length"]
    body := (.seq (.assignLocal "length" (.binop .div (.var "length") (.opaque "sizeof_wchar_t" []))) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unicode string expected instead of %s instance"), (.field (.call "__cwp_Py_TYPE" [(.var "value")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "size" "PyUnicode_AsWideChar" [(.var "value"), (.int 0), (.int 0)]) (.seq (.ifElse (.binop .lt (.var "size") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "size" (.binop .sub (.var "size") (.int 1))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.var "size") (.int 0))])) (.seq (.ifElse (.binop .gt (.var "size") (.var "length")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "string too long (%zd, maximum length %zd)"), (.var "size"), (.var "length")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.call "PyUnicode_AsWideChar" [(.var "value"), (.var "ptr"), (.var "length")]) (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "value")])))))))))) }

def c_Modules__ctypes_cfield_c_U_set_L1165_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (o_value : Nat) (a_length : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_U_set_L1165_fn [a_ptr, (CVal.ptr o_value), a_length] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_U_set_L1165_fn [a_ptr, (CVal.ptr o_value), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_AsWideChar" [(CVal.ptr o_value), (CVal.int 0), (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_U_set_L1165_fn [a_ptr, (CVal.ptr o_value), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_AsWideChar" [(CVal.ptr o_value), (CVal.int 0), (CVal.int 0)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub s_2.1 (CVal.int 1)) (evalBinOp .div a_length (CVal.opaque "sizeof_wchar_t" [])))).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_U_set_L1165_fn [a_ptr, (CVal.ptr o_value), a_length] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_U_set_L1165_fn [a_ptr, (CVal.ptr o_value), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_AsWideChar" [(CVal.ptr o_value), (CVal.int 0), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideChar" [(CVal.ptr o_value), a_ptr, (evalBinOp .div a_length (CVal.opaque "sizeof_wchar_t" []))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub s_2.1 (CVal.int 1)) (evalBinOp .div a_length (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_U_set_L1165_fn [a_ptr, (CVal.ptr o_value), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h; let s_2 := defaultCEnv "PyUnicode_AsWideChar" [(CVal.ptr o_value), (CVal.int 0), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideChar" [(CVal.ptr o_value), a_ptr, (evalBinOp .div a_length (CVal.opaque "sizeof_wchar_t" []))] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub s_2.1 (CVal.int 1)) (evalBinOp .div a_length (CVal.opaque "sizeof_wchar_t" [])))).truthy = false → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_U_set_L1165_fn [a_ptr, (CVal.ptr o_value), a_length] h = (CVal.ptr o_value))))

theorem c_Modules__ctypes_cfield_c_U_set_L1165_thm : c_Modules__ctypes_cfield_c_U_set_L1165_spec := by unfold c_Modules__ctypes_cfield_c_U_set_L1165_spec c_Modules__ctypes_cfield_c_U_set_L1165_fn; c_wp_loop

/-- Mirror of `Modules/_io/bufferedio.c:2421-2438` (`bufferedrwpair_close`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_fn : CFunc :=
  { name := "bufferedrwpair_close"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2421
    lineEnd := 2438
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "exc" (.int 0)) (.seq (.callAssign "ret" "_forward_call" [(.field (.var "self") "writer"), (.unop .addr (.opaque "_Py_ID:close" [])), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "ret") (.int 0)) (.callAssign "exc" "PyErr_GetRaisedException" []) (.exprStmt (.call "Py_DECREF" [(.var "ret")]))) (.seq (.callAssign "ret" "_forward_call" [(.field (.var "self") "reader"), (.unop .addr (.opaque "_Py_ID:close" [])), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "exc") (.int 0)) (.seq (.exprStmt (.call "_PyErr_ChainExceptions1" [(.var "exc")])) (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "ret"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop)))) .nop) (.ret (.var "ret")))))))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    (let s_1 := defaultCEnv "_forward_call" [(h.fields o_op "writer"), (evalUnOp .addr (CVal.opaque "_Py_ID:close" [])), (CVal.int 0)] h; let s_2 := defaultCEnv "PyErr_GetRaisedException" [] s_1.2; let s_3 := defaultCEnv "_forward_call" [(s_2.2.fields o_op "reader"), (evalUnOp .addr (CVal.opaque "_Py_ID:close" [])), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_3.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_fn [(CVal.ptr o_op), a__unused_dummy] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_forward_call" [(h.fields o_op "writer"), (evalUnOp .addr (CVal.opaque "_Py_ID:close" [])), (CVal.int 0)] h; let s_2 := defaultCEnv "PyErr_GetRaisedException" [] s_1.2; let s_3 := defaultCEnv "_forward_call" [(s_2.2.fields o_op "reader"), (evalUnOp .addr (CVal.opaque "_Py_ID:close" [])), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_3.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_fn [(CVal.ptr o_op), a__unused_dummy] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_forward_call" [(h.fields o_op "writer"), (evalUnOp .addr (CVal.opaque "_Py_ID:close" [])), (CVal.int 0)] h; let s_2 := defaultCEnv "PyErr_GetRaisedException" [] s_1.2; let s_3 := defaultCEnv "_forward_call" [(s_2.2.fields o_op "reader"), (evalUnOp .addr (CVal.opaque "_Py_ID:close" [])), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_fn [(CVal.ptr o_op), a__unused_dummy] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_forward_call" [(h.fields o_op "writer"), (evalUnOp .addr (CVal.opaque "_Py_ID:close" [])), (CVal.int 0)] h; let s_2 := defaultCEnv "Py_DECREF" [s_1.1] s_1.2; let s_3 := defaultCEnv "_forward_call" [(s_2.2.fields o_op "reader"), (evalUnOp .addr (CVal.opaque "_Py_ID:close" [])), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_fn [(CVal.ptr o_op), a__unused_dummy] h = s_3.1)))

theorem c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_thm : c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_spec c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_fn; c_wp_loop

/-- Mirror of `Modules/_io/bufferedio.c:2441-2453` (`bufferedrwpair_isatty`). -/
def c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_fn : CFunc :=
  { name := "bufferedrwpair_isatty"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2441
    lineEnd := 2453
    params := ["op", "_unused_dummy"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "ret" "_forward_call" [(.field (.var "self") "writer"), (.unop .addr (.opaque "_Py_ID:isatty" [])), (.int 0)]) (.seq (.ifElse (.binop .ne (.var "ret") (.unop .addr (.bool false))) (.ret (.var "ret")) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "ret")])) (.ret (.call "_forward_call" [(.field (.var "self") "reader"), (.unop .addr (.opaque "_Py_ID:isatty" [])), (.int 0)])))))) }

def c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_dummy : CVal),
    (let s_1 := defaultCEnv "_forward_call" [(h.fields o_op "writer"), (evalUnOp .addr (CVal.opaque "_Py_ID:isatty" [])), (CVal.int 0)] h; (((evalBinOp .ne s_1.1 (evalUnOp .addr (CVal.bool false)))).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_fn [(CVal.ptr o_op), a__unused_dummy] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_forward_call" [(h.fields o_op "writer"), (evalUnOp .addr (CVal.opaque "_Py_ID:isatty" [])), (CVal.int 0)] h; let s_2 := defaultCEnv "Py_DECREF" [s_1.1] s_1.2; let s_3 := defaultCEnv "_forward_call" [(s_2.2.fields o_op "reader"), (evalUnOp .addr (CVal.opaque "_Py_ID:isatty" [])), (CVal.int 0)] s_2.2; (((evalBinOp .ne s_1.1 (evalUnOp .addr (CVal.bool false)))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_fn [(CVal.ptr o_op), a__unused_dummy] h = s_3.1)))

theorem c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_thm : c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_spec := by unfold c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_spec c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:1201-1213` (`s_get`). -/
def c_Modules__ctypes_cfield_c_s_get_L1201_fn (fuel : Nat) : CFunc :=
  { name := "s_get"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1201
    lineEnd := 1213
    params := ["ptr", "size"]
    body := (.seq (.assignLocal "p" (.var "ptr")) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "size")) (.seq (.ifElse (.binop .eq (.unop .deref (.binop .add (.var "p") (.int 1))) (.int 0)) .nop .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.call "PyBytes_FromStringAndSize" [(.var "ptr"), (.var "i")])))) }

def c_Modules__ctypes_cfield_c_s_get_L1201_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_ptr : CVal) (a_size : CVal),
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [a_ptr, (CVal.int 0)] h; (((evalBinOp .lt (CVal.int 0) a_size)).truthy = false → (callCFuncRet (c_Modules__ctypes_cfield_c_s_get_L1201_fn (fuel + 2)) [a_ptr, a_size] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [a_ptr, (evalBinOp .add (CVal.int 0) (CVal.int 1))] h; (((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add a_ptr (CVal.int 1))) (CVal.int 0))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → (callCFuncRet (c_Modules__ctypes_cfield_c_s_get_L1201_fn (fuel + 2)) [a_ptr, a_size] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "PyBytes_FromStringAndSize" [a_ptr, (evalBinOp .add (CVal.int 0) (CVal.int 1))] h; (((evalBinOp .lt (CVal.int 0) a_size)).truthy = true → ((evalBinOp .eq (evalUnOp .deref (evalBinOp .add a_ptr (CVal.int 1))) (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_size)).truthy = false → (callCFuncRet (c_Modules__ctypes_cfield_c_s_get_L1201_fn (fuel + 2)) [a_ptr, a_size] h = s_1.1)))

theorem c_Modules__ctypes_cfield_c_s_get_L1201_thm : c_Modules__ctypes_cfield_c_s_get_L1201_spec := by unfold c_Modules__ctypes_cfield_c_s_get_L1201_spec c_Modules__ctypes_cfield_c_s_get_L1201_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:1216-1247` (`s_set`). -/
def c_Modules__ctypes_cfield_c_s_set_L1216_fn : CFunc :=
  { name := "s_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1216
    lineEnd := 1247
    params := ["ptr", "value", "length"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 27))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "expected bytes, %s found"), (.field (.call "__cwp_Py_TYPE" [(.var "value")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "data" "__cwp_PyBytes_AS_STRING" [(.var "value")]) (.seq (.callAssign "size" "strlen" [(.var "data")]) (.seq (.ifElse (.binop .lt (.var "size") (.var "length")) (.assignLocal "size" (.binop .add (.var "size") (.int 1))) (.ifElse (.binop .gt (.var "size") (.var "length")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "bytes too long (%zd, maximum length %zd)"), (.var "size"), (.var "length")])) (.ret (.int 0))) .nop)) (.seq (.exprStmt (.call "memcpy" [(.var "ptr"), (.var "data"), (.var "size")])) (.ret (.call "__cwp_Py_None" []))))))) }

def c_Modules__ctypes_cfield_c_s_set_L1216_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (o_value : Nat) (a_length : CVal),
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] h; (((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_s_set_L1216_fn [a_ptr, (CVal.ptr o_value), a_length] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_s_set_L1216_fn [a_ptr, (CVal.ptr o_value), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] h; let s_2 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(CVal.ptr o_value)] s_1.2; let s_3 := defaultCEnv "strlen" [s_2.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_3.1 a_length)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_s_set_L1216_fn [a_ptr, (CVal.ptr o_value), a_length] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] h; let s_2 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(CVal.ptr o_value)] s_1.2; let s_3 := defaultCEnv "strlen" [s_2.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_3.1 a_length)).truthy = false → ((evalBinOp .gt s_3.1 a_length)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_s_set_L1216_fn [a_ptr, (CVal.ptr o_value), a_length] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_s_set_L1216_fn [a_ptr, (CVal.ptr o_value), a_length] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] h; let s_2 := defaultCEnv "__cwp_PyBytes_AS_STRING" [(CVal.ptr o_value)] s_1.2; let s_3 := defaultCEnv "strlen" [s_2.1] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_3.1 a_length)).truthy = false → ((evalBinOp .gt s_3.1 a_length)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_s_set_L1216_fn [a_ptr, (CVal.ptr o_value), a_length] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__ctypes_cfield_c_s_set_L1216_thm : c_Modules__ctypes_cfield_c_s_set_L1216_spec := by unfold c_Modules__ctypes_cfield_c_s_set_L1216_spec c_Modules__ctypes_cfield_c_s_set_L1216_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:1251-1272` (`z_set`). -/
def c_Modules__ctypes_cfield_c_z_set_L1251_fn : CFunc :=
  { name := "z_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1251
    lineEnd := 1272
    params := ["ptr", "value", "size"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.var "value")]))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 27))]) (.seq (.exprStmt (.call "PyBytes_AsString" [(.var "value")])) (.ret (.call "__cwp_Py_NewRef" [(.var "value")]))) (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.exprStmt (.call "PyLong_AsUnsignedLongLongMask" [(.var "value")])) (.ret (.call "__cwp_Py_None" []))) .nop)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "bytes or integer address expected instead of %s instance"), (.field (.call "__cwp_Py_TYPE" [(.var "value")]) "tp_name")])) (.ret (.int 0))))) }

def c_Modules__ctypes_cfield_c_z_set_L1251_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (o_value : Nat) (a_size : CVal),
    (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_z_set_L1251_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.ptr o_value))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] h; (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_z_set_L1251_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.ptr o_value)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → (s_2.1).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_z_set_L1251_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] s_1.2; (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → (s_2.1).truthy = false → ((callCFuncHeap c_Modules__ctypes_cfield_c_z_set_L1251_fn [a_ptr, (CVal.ptr o_value), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_z_set_L1251_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0))))

theorem c_Modules__ctypes_cfield_c_z_set_L1251_thm : c_Modules__ctypes_cfield_c_z_set_L1251_spec := by unfold c_Modules__ctypes_cfield_c_z_set_L1251_spec c_Modules__ctypes_cfield_c_z_set_L1251_fn; c_wp_loop

/-- Mirror of `Modules/_ctypes/cfield.c:1288-1325` (`Z_set`). -/
def c_Modules__ctypes_cfield_c_Z_set_L1288_fn : CFunc :=
  { name := "Z_set"
    pyFile := "Modules/_ctypes/cfield.c"
    lineStart := 1288
    lineEnd := 1325
    params := ["ptr", "value", "size"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.int 0)) (.ret (.call "__cwp_Py_NewRef" [(.var "value")]))) .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 24))]) (.seq (.exprStmt (.call "PyLong_AsUnsignedLongLongMask" [(.var "value")])) (.ret (.call "__cwp_Py_None" []))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "unicode string or integer address expected instead of %s instance"), (.field (.call "__cwp_Py_TYPE" [(.var "value")]) "tp_name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "buffer" "PyUnicode_AsWideCharString" [(.var "value"), (.unop .addr (.var "bsize"))]) (.seq (.ifElse (.unop .not (.var "buffer")) (.ret (.int 0)) .nop) (.seq (.callAssign "keep" "PyCapsule_New" [(.var "buffer"), (.str "_ctypes/cfield.c pymem"), (.var "pymem_destructor")]) (.seq (.ifElse (.unop .not (.var "keep")) (.seq (.exprStmt (.call "PyMem_Free" [(.var "buffer")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.var "buffer")) (.ret (.var "keep")))))))))) }

def c_Modules__ctypes_cfield_c_Z_set_L1288_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (o_value : Nat) (a_size : CVal),
    (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Z_set_L1288_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.ptr o_value))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Z_set_L1288_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → ((callCFuncHeap c_Modules__ctypes_cfield_c_Z_set_L1288_fn [a_ptr, (CVal.ptr o_value), a_size] h).exc.isSome = true ∧ callCFuncRet c_Modules__ctypes_cfield_c_Z_set_L1288_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideCharString" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Z_set_L1288_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideCharString" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyCapsule_New" [s_3.1, (CVal.str "_ctypes/cfield.c pymem"), CVal.null] s_3.2; (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules__ctypes_cfield_c_Z_set_L1288_fn [a_ptr, (CVal.ptr o_value), a_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsWideCharString" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyCapsule_New" [s_3.1, (CVal.str "_ctypes/cfield.c pymem"), CVal.null] s_3.2; (((evalBinOp .eq (CVal.ptr o_value) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Modules__ctypes_cfield_c_Z_set_L1288_fn [a_ptr, (CVal.ptr o_value), a_size] h = s_4.1)))

theorem c_Modules__ctypes_cfield_c_Z_set_L1288_thm : c_Modules__ctypes_cfield_c_Z_set_L1288_spec := by unfold c_Modules__ctypes_cfield_c_Z_set_L1288_spec c_Modules__ctypes_cfield_c_Z_set_L1288_fn; c_wp_loop

/-- Mirror of `Modules/_io/bufferedio.c:51-83` (`_bufferediobase_readinto_generic`). -/
def c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_fn : CFunc :=
  { name := "_bufferediobase_readinto_generic"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 51
    lineEnd := 83
    params := ["self", "buffer", "readinto1"]
    body := (.seq (.assignLocal "attr" (.ite (.var "readinto1") (.unop .addr (.opaque "_Py_ID:read1" [])) (.unop .addr (.opaque "_Py_ID:read" [])))) (.seq (.callAssign "data" "_PyObject_CallMethod" [(.var "self"), (.var "attr"), (.str "n"), (.field (.var "buffer") "len")]) (.seq (.ifElse (.binop .eq (.var "data") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "data")]), (.binop .shl (.int 1) (.int 27))])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "data")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "read() should return bytes")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "len" "PyBytes_GET_SIZE" [(.var "data")]) (.seq (.ifElse (.binop .gt (.var "len") (.field (.var "buffer") "len")) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "read() returned too much data: %zd bytes requested, %zd returned"), (.field (.var "buffer") "len"), (.var "len")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "data")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "memcpy" [(.field (.var "buffer") "buf"), (.call "PyBytes_AS_STRING" [(.var "data")]), (.var "len")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "data")])) (.ret (.call "PyLong_FromSsize_t" [(.var "len")])))))))))) }

def c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (o_buffer : Nat) (a_readinto1 : CVal),
    (let s_1 := defaultCEnv "_PyObject_CallMethod" [a_self, (if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).1, (CVal.str "n"), ((if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).2.fields o_buffer "len")] (if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_fn [a_self, (CVal.ptr o_buffer), a_readinto1] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_CallMethod" [a_self, (if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).1, (CVal.str "n"), ((if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).2.fields o_buffer "len")] (if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).2; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_fn [a_self, (CVal.ptr o_buffer), a_readinto1] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_fn [a_self, (CVal.ptr o_buffer), a_readinto1] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_CallMethod" [a_self, (if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).1, (CVal.str "n"), ((if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).2.fields o_buffer "len")] (if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).2; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_2.2; let s_4 := defaultCEnv "PyBytes_GET_SIZE" [s_1.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .gt s_4.1 (s_4.2.fields o_buffer "len"))).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_fn [a_self, (CVal.ptr o_buffer), a_readinto1] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_fn [a_self, (CVal.ptr o_buffer), a_readinto1] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_CallMethod" [a_self, (if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).1, (CVal.str "n"), ((if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).2.fields o_buffer "len")] (if (a_readinto1).truthy then ((evalUnOp .addr (CVal.opaque "_Py_ID:read1" [])), h) else ((evalUnOp .addr (CVal.opaque "_Py_ID:read" [])), h)).2; let s_2 := defaultCEnv "_Py_TYPE_impl" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_2.2; let s_4 := defaultCEnv "PyBytes_GET_SIZE" [s_1.1] s_3.2; let s_5 := defaultCEnv "PyBytes_AS_STRING" [s_1.1] s_4.2; let s_6 := defaultCEnv "memcpy" [(s_4.2.fields o_buffer "buf"), s_5.1, s_4.1] s_5.2; let s_7 := defaultCEnv "Py_DECREF" [s_1.1] s_6.2; let s_8 := defaultCEnv "PyLong_FromSsize_t" [s_4.1] s_7.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((evalBinOp .gt s_4.1 (s_4.2.fields o_buffer "len"))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_fn [a_self, (CVal.ptr o_buffer), a_readinto1] h = s_8.1)))

theorem c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_thm : c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_spec := by unfold c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_spec c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_fn; c_wp_loop

/-- Mirror of `Modules/_io/bufferedio.c:521-532` (`buffered_closed`). -/
def c_Modules__io_bufferedio_c_buffered_closed_L521_fn : CFunc :=
  { name := "buffered_closed"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 521
    lineEnd := 532
    params := ["self"]
    body := (.seq (.ifElse (.binop .le (.field (.var "self") "ok") (.int 0)) (.seq (.ifElse (.field (.var "self") "detached") (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "raw stream has been detached")])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")]))) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "PyObject_GetAttr" [(.field (.var "self") "raw"), (.unop .addr (.opaque "_Py_ID:closed" []))]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "closed" "PyObject_IsTrue" [(.var "res")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.ret (.var "closed"))))))) }

def c_Modules__io_bufferedio_c_buffered_closed_L521_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c_buffered_closed_L521_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c_buffered_closed_L521_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = true → ((h.fields o_self "detached")).truthy = false → ((callCFuncHeap c_Modules__io_bufferedio_c_buffered_closed_L521_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c_buffered_closed_L521_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [(h.fields o_self "raw"), (evalUnOp .addr (CVal.opaque "_Py_ID:closed" []))] h; (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c_buffered_closed_L521_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [(h.fields o_self "raw"), (evalUnOp .addr (CVal.opaque "_Py_ID:closed" []))] h; let s_2 := defaultCEnv "PyObject_IsTrue" [s_1.1] s_1.2; (((evalBinOp .le (h.fields o_self "ok") (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c_buffered_closed_L521_fn [(CVal.ptr o_self)] h = s_2.1)))

theorem c_Modules__io_bufferedio_c_buffered_closed_L521_thm : c_Modules__io_bufferedio_c_buffered_closed_L521_spec := by unfold c_Modules__io_bufferedio_c_buffered_closed_L521_spec c_Modules__io_bufferedio_c_buffered_closed_L521_fn; c_wp_loop

/-- Mirror of `Modules/_io/bufferedio.c:784-802` (`_buffered_raw_tell`). -/
def c_Modules__io_bufferedio_c__buffered_raw_tell_L784_fn : CFunc :=
  { name := "_buffered_raw_tell"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 784
    lineEnd := 802
    params := ["self"]
    body := (.seq (.callAssign "res" "PyObject_CallMethodNoArgs" [(.field (.var "self") "raw"), (.unop .addr (.opaque "_Py_ID:tell" []))]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "n" "PyNumber_AsOff_t" [(.var "res"), (.var "PyExc_ValueError")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "res")])) (.seq (.ifElse (.binop .lt (.var "n") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_OSError"), (.str "Raw stream returned invalid position %zd"), (.var "n")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "self") "abs_pos" (.var "n")) (.ret (.var "n")))))))) }

def c_Modules__io_bufferedio_c__buffered_raw_tell_L784_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (CVal.opaque "_Py_ID:tell" []))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__io_bufferedio_c__buffered_raw_tell_L784_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (CVal.opaque "_Py_ID:tell" []))] h; let s_2 := defaultCEnv "PyNumber_AsOff_t" [s_1.1, CVal.null] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__buffered_raw_tell_L784_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__buffered_raw_tell_L784_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (CVal.opaque "_Py_ID:tell" []))] h; let s_2 := defaultCEnv "PyNumber_AsOff_t" [s_1.1, CVal.null] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "PyErr_Occurred" [] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__buffered_raw_tell_L784_fn [(CVal.ptr o_self)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "raw"), (evalUnOp .addr (CVal.opaque "_Py_ID:tell" []))] h; let s_2 := defaultCEnv "PyNumber_AsOff_t" [s_1.1, CVal.null] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__buffered_raw_tell_L784_fn [(CVal.ptr o_self)] h = s_2.1)))

theorem c_Modules__io_bufferedio_c__buffered_raw_tell_L784_thm : c_Modules__io_bufferedio_c__buffered_raw_tell_L784_spec := by unfold c_Modules__io_bufferedio_c__buffered_raw_tell_L784_spec c_Modules__io_bufferedio_c__buffered_raw_tell_L784_fn; c_wp_loop

/-- Mirror of `Modules/_io/bufferedio.c:2337-2355` (`_forward_call`). -/
def c_Modules__io_bufferedio_c__forward_call_L2337_fn : CFunc :=
  { name := "_forward_call"
    pyFile := "Modules/_io/bufferedio.c"
    lineStart := 2337
    lineEnd := 2355
    params := ["self", "name", "args"]
    body := (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "I/O operation on uninitialized object")])) (.ret (.int 0))) .nop) (.seq (.callAssign "func" "PyObject_GetAttr" [(.var "self"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "func") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetObject" [(.var "PyExc_AttributeError"), (.var "name")])) (.ret (.int 0))) .nop) (.seq (.callAssign "ret" "PyObject_CallObject" [(.var "func"), (.var "args")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "func")])) (.ret (.var "ret"))))))) }

def c_Modules__io_bufferedio_c__forward_call_L2337_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_name : CVal) (a_args : CVal),
    (((evalBinOp .eq a_self (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__forward_call_L2337_fn [a_self, a_name, a_args] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__forward_call_L2337_fn [a_self, a_name, a_args] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_self, a_name] h; (((evalBinOp .eq a_self (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__io_bufferedio_c__forward_call_L2337_fn [a_self, a_name, a_args] h).exc.isSome = true ∧ callCFuncRet c_Modules__io_bufferedio_c__forward_call_L2337_fn [a_self, a_name, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_GetAttr" [a_self, a_name] h; let s_2 := defaultCEnv "PyObject_CallObject" [s_1.1, a_args] s_1.2; (((evalBinOp .eq a_self (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__io_bufferedio_c__forward_call_L2337_fn [a_self, a_name, a_args] h = s_2.1)))

theorem c_Modules__io_bufferedio_c__forward_call_L2337_thm : c_Modules__io_bufferedio_c__forward_call_L2337_spec := by unfold c_Modules__io_bufferedio_c__forward_call_L2337_spec c_Modules__io_bufferedio_c__forward_call_L2337_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:150-158` (`tuple_index`). -/
def c_Objects_genericaliasobject_c_tuple_index_L150_fn (fuel : Nat) : CFunc :=
  { name := "tuple_index"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 150
    lineEnd := 158
    params := ["self", "len", "item"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.ifElse (.binop .eq (.index (.field (.var "self") "ob_item") (.var "i")) (.var "item")) (.ret (.var "i")) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.unop .neg (.int 1)))) }

def c_Objects_genericaliasobject_c_tuple_index_L150_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_len : CVal) (a_item : CVal),
    (((evalBinOp .lt (CVal.int 0) a_len)).truthy = false → (callCFuncRet (c_Objects_genericaliasobject_c_tuple_index_L150_fn (fuel + 2)) [(CVal.ptr o_self), a_len, a_item] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (CVal.int 0) a_len)).truthy = true → ((evalBinOp .eq (indexVal h (h.fields o_self "ob_item") (CVal.int 0)) a_item)).truthy = true → (callCFuncRet (c_Objects_genericaliasobject_c_tuple_index_L150_fn (fuel + 2)) [(CVal.ptr o_self), a_len, a_item] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) a_len)).truthy = true → ((evalBinOp .eq (indexVal h (h.fields o_self "ob_item") (CVal.int 0)) a_item)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_len)).truthy = false → (callCFuncRet (c_Objects_genericaliasobject_c_tuple_index_L150_fn (fuel + 2)) [(CVal.ptr o_self), a_len, a_item] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_genericaliasobject_c_tuple_index_L150_thm : c_Objects_genericaliasobject_c_tuple_index_L150_spec := by unfold c_Objects_genericaliasobject_c_tuple_index_L150_spec c_Objects_genericaliasobject_c_tuple_index_L150_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:171-184` (`tuple_extend`). -/
def c_Objects_genericaliasobject_c_tuple_extend_L171_fn (fuel : Nat) : CFunc :=
  { name := "tuple_extend"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 171
    lineEnd := 184
    params := ["dst", "dstindex", "src", "count"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .ne (.call "_PyTuple_Resize" [(.var "dst"), (.binop .sub (.binop .add (.call "PyTuple_GET_SIZE" [(.unop .deref (.var "dst"))]) (.var "count")) (.int 1))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "count")) (.seq (.seq (.assignLocal "item" (.index (.var "src") (.var "i"))) (.exprStmt (.call "PyTuple_SET_ITEM" [(.unop .deref (.var "dst")), (.binop .add (.var "dstindex") (.var "i")), (.call "_Py_NewRef" [(.var "item")])]))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.binop .add (.var "dstindex") (.var "count"))))))) }

def c_Objects_genericaliasobject_c_tuple_extend_L171_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_dst : CVal) (a_dstindex : CVal) (o_src : Nat) (a_count : CVal),
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(evalUnOp .deref a_dst)] h; let s_2 := defaultCEnv "_PyTuple_Resize" [a_dst, (evalBinOp .sub (evalBinOp .add s_1.1 a_count) (CVal.int 1))] s_1.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Objects_genericaliasobject_c_tuple_extend_L171_fn (fuel + 2)) [a_dst, a_dstindex, (CVal.ptr o_src), a_count] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(evalUnOp .deref a_dst)] h; let s_2 := defaultCEnv "_PyTuple_Resize" [a_dst, (evalBinOp .sub (evalBinOp .add s_1.1 a_count) (CVal.int 1))] s_1.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_count)).truthy = false → (callCFuncRet (c_Objects_genericaliasobject_c_tuple_extend_L171_fn (fuel + 2)) [a_dst, a_dstindex, (CVal.ptr o_src), a_count] h = (evalBinOp .add a_dstindex a_count)))) ∧
    (let s_1 := defaultCEnv "PyTuple_GET_SIZE" [(evalUnOp .deref a_dst)] h; let s_2 := defaultCEnv "_PyTuple_Resize" [a_dst, (evalBinOp .sub (evalBinOp .add s_1.1 a_count) (CVal.int 1))] s_1.2; (((evalBinOp .ne s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) a_count)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) a_count)).truthy = false → (callCFuncRet (c_Objects_genericaliasobject_c_tuple_extend_L171_fn (fuel + 2)) [a_dst, a_dstindex, (CVal.ptr o_src), a_count] h = (evalBinOp .add a_dstindex a_count))))

theorem c_Objects_genericaliasobject_c_tuple_extend_L171_thm : c_Objects_genericaliasobject_c_tuple_extend_L171_spec := by unfold c_Objects_genericaliasobject_c_tuple_extend_L171_spec c_Objects_genericaliasobject_c_tuple_extend_L171_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:329-341` (`_is_unpacked_typevartuple`). -/
def c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_fn : CFunc :=
  { name := "_is_unpacked_typevartuple"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 329
    lineEnd := 341
    params := ["arg"]
    body := (.seq (.ifElse (.call "PyType_Check" [(.var "arg")]) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_GetOptionalAttr" [(.var "arg"), (.unop .addr (.opaque "_Py_ID:__typing_is_unpacked_typevartuple__" [])), (.unop .addr (.var "tmp"))]) (.seq (.ifElse (.binop .gt (.var "res") (.int 0)) (.seq (.callAssign "res" "PyObject_IsTrue" [(.var "tmp")]) (.exprStmt (.call "Py_DECREF" [(.var "tmp")]))) .nop) (.ret (.var "res"))))) }

def c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal),
    (let s_1 := defaultCEnv "PyType_Check" [a_arg] h; ((s_1.1).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_fn [a_arg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_arg] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [a_arg, (evalUnOp .addr (CVal.opaque "_Py_ID:__typing_is_unpacked_typevartuple__" [])), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "PyObject_IsTrue" [CVal.null] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_fn [a_arg] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyType_Check" [a_arg] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [a_arg, (evalUnOp .addr (CVal.opaque "_Py_ID:__typing_is_unpacked_typevartuple__" [])), (evalUnOp .addr CVal.null)] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_fn [a_arg] h = s_2.1)))

theorem c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_thm : c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_spec := by unfold c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_spec c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:344-365` (`_unpacked_tuple_args`). -/
def c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_fn : CFunc :=
  { name := "_unpacked_tuple_args"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 344
    lineEnd := 365
    params := ["arg"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .and (.binop .and (.call "PyObject_TypeCheck" [(.var "arg"), (.unop .addr (.var "Py_GenericAliasType"))]) (.field (.var "arg") "starred")) (.binop .eq (.field (.var "arg") "origin") (.unop .addr (.var "PyTuple_Type")))) (.seq (.assignLocal "result" (.field (.var "arg") "args")) (.ret (.call "_Py_NewRef" [(.var "result")]))) .nop) (.seq (.ifElse (.binop .gt (.call "PyObject_GetOptionalAttr" [(.var "arg"), (.unop .addr (.opaque "_Py_ID:__typing_unpacked_tuple_args__" [])), (.unop .addr (.var "result"))]) (.int 0)) (.seq (.ifElse (.binop .eq (.var "result") (.unop .addr (.opaque "Py_None" []))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0))) .nop) (.ret (.var "result"))) .nop) (.ret (.int 0))))) }

def c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_spec : Prop :=
  ∀ (h : CHeap) (o_arg : Nat),
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "_Py_NewRef" [(s_1.2.fields o_arg "args")] s_1.2; (((evalBinOp .and (evalBinOp .and s_1.1 (s_1.2.fields o_arg "starred")) (evalBinOp .eq (s_1.2.fields o_arg "origin") (evalUnOp .addr CVal.null)))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_fn [(CVal.ptr o_arg)] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_arg), (evalUnOp .addr (CVal.opaque "_Py_ID:__typing_unpacked_tuple_args__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .and (evalBinOp .and s_1.1 (s_1.2.fields o_arg "starred")) (evalBinOp .eq (s_1.2.fields o_arg "origin") (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_fn [(CVal.ptr o_arg)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_arg), (evalUnOp .addr (CVal.opaque "_Py_ID:__typing_unpacked_tuple_args__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .and (evalBinOp .and s_1.1 (s_1.2.fields o_arg "starred")) (evalBinOp .eq (s_1.2.fields o_arg "origin") (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq CVal.null (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_fn [(CVal.ptr o_arg)] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_arg), (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [(CVal.ptr o_arg), (evalUnOp .addr (CVal.opaque "_Py_ID:__typing_unpacked_tuple_args__" [])), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .and (evalBinOp .and s_1.1 (s_1.2.fields o_arg "starred")) (evalBinOp .eq (s_1.2.fields o_arg "origin") (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .gt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_fn [(CVal.ptr o_arg)] h = (CVal.int 0))))

theorem c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_thm : c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_spec := by unfold c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_spec c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:596-623` (`ga_getitem`). -/
def c_Objects_genericaliasobject_c_ga_getitem_L596_fn : CFunc :=
  { name := "ga_getitem"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 596
    lineEnd := 623
    params := ["self", "item"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.callAssign "parameters" "ga_parameters_lock_held" [(.var "self")]) (.seq (.ifElse (.binop .eq (.var "parameters") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "newargs" "_Py_subs_parameters" [(.var "self"), (.field (.var "alias") "args"), (.var "parameters"), (.var "item")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "parameters")])) (.seq (.ifElse (.binop .eq (.var "newargs") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "Py_GenericAlias" [(.field (.var "alias") "origin"), (.var "newargs")]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newargs")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "res") "starred" (.field (.var "alias") "starred")) (.seq (.exprStmt (.call "Py_DECREF" [(.var "newargs")])) (.ret (.var "res")))))))))))) }

def c_Objects_genericaliasobject_c_ga_getitem_L596_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_item : CVal),
    (let s_1 := defaultCEnv "ga_parameters_lock_held" [(CVal.ptr o_self)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_getitem_L596_fn [(CVal.ptr o_self), a_item] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "ga_parameters_lock_held" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_subs_parameters" [(CVal.ptr o_self), (s_1.2.fields o_self "args"), s_1.1, a_item] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_getitem_L596_fn [(CVal.ptr o_self), a_item] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "ga_parameters_lock_held" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_subs_parameters" [(CVal.ptr o_self), (s_1.2.fields o_self "args"), s_1.1, a_item] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "Py_GenericAlias" [(s_3.2.fields o_self "origin"), s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_getitem_L596_fn [(CVal.ptr o_self), a_item] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "ga_parameters_lock_held" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "_Py_subs_parameters" [(CVal.ptr o_self), (s_1.2.fields o_self "args"), s_1.1, a_item] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "Py_GenericAlias" [(s_3.2.fields o_self "origin"), s_2.1] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_getitem_L596_fn [(CVal.ptr o_self), a_item] h = s_4.1)))

theorem c_Objects_genericaliasobject_c_ga_getitem_L596_thm : c_Objects_genericaliasobject_c_ga_getitem_L596_spec := by unfold c_Objects_genericaliasobject_c_ga_getitem_L596_spec c_Objects_genericaliasobject_c_ga_getitem_L596_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:646-660` (`set_orig_class`). -/
def c_Objects_genericaliasobject_c_set_orig_class_L646_fn : CFunc :=
  { name := "set_orig_class"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 646
    lineEnd := 660
    params := ["obj", "self"]
    body := (.seq (.ifElse (.binop .ne (.var "obj") (.int 0)) (.ifElse (.binop .lt (.call "PyObject_SetAttr" [(.var "obj"), (.unop .addr (.opaque "_Py_ID:__orig_class__" [])), (.var "self")]) (.int 0)) (.seq (.ifElse (.binop .and (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_AttributeError")])) (.unop .not (.call "PyErr_ExceptionMatches" [(.var "PyExc_TypeError")]))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "obj")])) (.ret (.int 0))) .nop) (.exprStmt (.call "PyErr_Clear" []))) .nop) .nop) (.ret (.var "obj"))) }

def c_Objects_genericaliasobject_c_set_orig_class_L646_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_self : CVal),
    (let s_1 := defaultCEnv "PyObject_SetAttr" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__orig_class__" [])), a_self] h; let s_2 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_2.2; (((evalBinOp .ne a_obj (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalUnOp .not s_2.1) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_set_orig_class_L646_fn [a_obj, a_self] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_SetAttr" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__orig_class__" [])), a_self] h; let s_2 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_1.2; let s_3 := defaultCEnv "PyErr_ExceptionMatches" [CVal.null] s_2.2; (((evalBinOp .ne a_obj (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (evalUnOp .not s_2.1) (evalUnOp .not s_3.1))).truthy = false → ((callCFuncHeap c_Objects_genericaliasobject_c_set_orig_class_L646_fn [a_obj, a_self] h).exc = none ∧ callCFuncRet c_Objects_genericaliasobject_c_set_orig_class_L646_fn [a_obj, a_self] h = a_obj))) ∧
    (let s_1 := defaultCEnv "PyObject_SetAttr" [a_obj, (evalUnOp .addr (CVal.opaque "_Py_ID:__orig_class__" [])), a_self] h; (((evalBinOp .ne a_obj (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_set_orig_class_L646_fn [a_obj, a_self] h = a_obj))) ∧
    (((evalBinOp .ne a_obj (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_set_orig_class_L646_fn [a_obj, a_self] h = a_obj))

theorem c_Objects_genericaliasobject_c_set_orig_class_L646_thm : c_Objects_genericaliasobject_c_set_orig_class_L646_spec := by unfold c_Objects_genericaliasobject_c_set_orig_class_L646_spec c_Objects_genericaliasobject_c_set_orig_class_L646_fn; c_wp_loop

/-- Mirror of `Objects/genericaliasobject.c:791-806` (`ga_reduce`). -/
def c_Objects_genericaliasobject_c_ga_reduce_L791_fn : CFunc :=
  { name := "ga_reduce"
    pyFile := "Objects/genericaliasobject.c"
    lineStart := 791
    lineEnd := 806
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "alias" (.var "self")) (.seq (.ifElse (.field (.var "alias") "starred") (.seq (.callAssign "tmp" "Py_GenericAlias" [(.field (.var "alias") "origin"), (.field (.var "alias") "args")]) (.seq (.ifElse (.binop .ne (.var "tmp") (.int 0)) (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.var "tmp"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.call "PyObject_GetIter" [(.var "tmp")])) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_dst")]))))) .nop) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "Py_BuildValue" [(.str "N(N)"), (.call "_PyEval_GetBuiltin" [(.unop .addr (.opaque "_Py_ID:next" []))]), (.var "tmp")]))))) .nop) (.ret (.call "Py_BuildValue" [(.str "O(OO)"), (.call "_Py_TYPE_impl" [(.var "alias")]), (.field (.var "alias") "origin"), (.field (.var "alias") "args")])))) }

def c_Objects_genericaliasobject_c_ga_reduce_L791_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    (let s_1 := defaultCEnv "Py_GenericAlias" [(h.fields o_self "origin"), (h.fields o_self "args")] h; (((h.fields o_self "starred")).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_reduce_L791_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_GenericAlias" [(h.fields o_self "origin"), (h.fields o_self "args")] h; let s_2 := defaultCEnv "PyObject_GetIter" [s_1.1] s_1.2; let s_3 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr s_1.1))] s_2.2; let s_4 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:next" []))] s_3.2; let s_5 := defaultCEnv "Py_BuildValue" [(CVal.str "N(N)"), s_4.1, s_1.1] s_4.2; (((h.fields o_self "starred")).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_reduce_L791_fn [(CVal.ptr o_self), a__unused_ignored] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "Py_GenericAlias" [(h.fields o_self "origin"), (h.fields o_self "args")] h; (((h.fields o_self "starred")).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_genericaliasobject_c_ga_reduce_L791_fn [(CVal.ptr o_self), a__unused_ignored] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "Py_GenericAlias" [(h.fields o_self "origin"), (h.fields o_self "args")] h; let s_2 := defaultCEnv "_PyEval_GetBuiltin" [(evalUnOp .addr (CVal.opaque "_Py_ID:next" []))] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "N(N)"), s_2.1, s_1.1] s_2.2; (((h.fields o_self "starred")).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_reduce_L791_fn [(CVal.ptr o_self), a__unused_ignored] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "Py_BuildValue" [(CVal.str "O(OO)"), s_1.1, (s_1.2.fields o_self "origin"), (s_1.2.fields o_self "args")] s_1.2; (((h.fields o_self "starred")).truthy = false → (callCFuncRet c_Objects_genericaliasobject_c_ga_reduce_L791_fn [(CVal.ptr o_self), a__unused_ignored] h = s_2.1)))

theorem c_Objects_genericaliasobject_c_ga_reduce_L791_thm : c_Objects_genericaliasobject_c_ga_reduce_L791_spec := by unfold c_Objects_genericaliasobject_c_ga_reduce_L791_spec c_Objects_genericaliasobject_c_ga_reduce_L791_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:6274-6281` (`int___sizeof___impl`). -/
def c_Objects_longobject_c_int___sizeof___impl_L6274_fn : CFunc :=
  { name := "int___sizeof___impl"
    pyFile := "Objects/longobject.c"
    lineStart := 6274
    lineEnd := 6281
    params := ["self"]
    body := (.seq (.assignLocal "ndigits" (.ite (.binop .gt (.call "_PyLong_DigitCount" [(.var "self")]) (.int 1)) (.call "_PyLong_DigitCount" [(.var "self")]) (.int 1))) (.ret (.binop .add (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_basicsize") (.binop .mul (.field (.call "_Py_TYPE_impl" [(.var "self")]) "tp_itemsize") (.var "ndigits"))))) }

def c_Objects_longobject_c_int___sizeof___impl_L6274_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "_PyLong_DigitCount" [a_self] h; let s_2 := defaultCEnv "_PyLong_DigitCount" [a_self] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] (if ((evalBinOp .gt s_1.1 (CVal.int 1))).truthy then (s_2.1, s_2.2) else ((CVal.int 1), s_1.2)).2; let s_4 := defaultCEnv "_Py_TYPE_impl" [a_self] s_3.2; (callCFuncRet c_Objects_longobject_c_int___sizeof___impl_L6274_fn [a_self] h = (evalBinOp .add (fieldVal s_3.2 s_3.1 "tp_basicsize") (evalBinOp .mul (fieldVal s_4.2 s_4.1 "tp_itemsize") (if ((evalBinOp .gt s_1.1 (CVal.int 1))).truthy then (s_2.1, s_2.2) else ((CVal.int 1), s_1.2)).1))))

theorem c_Objects_longobject_c_int___sizeof___impl_L6274_thm : c_Objects_longobject_c_int___sizeof___impl_L6274_spec := by unfold c_Objects_longobject_c_int___sizeof___impl_L6274_spec c_Objects_longobject_c_int___sizeof___impl_L6274_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:6533-6553` (`long_vectorcall`). -/
def c_Objects_longobject_c_long_vectorcall_L6533_fn : CFunc :=
  { name := "long_vectorcall"
    pyFile := "Objects/longobject.c"
    lineStart := 6533
    lineEnd := 6553
    params := ["type", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.binop .ne (.var "kwnames") (.int 0)) (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.ret (.call "_PyObject_MakeTpCall" [(.var "tstate"), (.var "type"), (.var "args"), (.var "nargs"), (.var "kwnames")]))) .nop) (.switch (.var "nargs") [(0, (.ret (.call "_PyLong_GetZero" []))), (1, (.ret (.call "PyNumber_Long" [(.index (.var "args") (.int 0))]))), (2, (.ret (.call "long_new_impl" [(.var "type"), (.index (.var "args") (.int 0)), (.index (.var "args") (.int 1))])))] (.ret (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "int expected at most 2 arguments, got %zd"), (.var "nargs")]))))) }

def c_Objects_longobject_c_long_vectorcall_L6533_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (o_args : Nat) (a_nargsf : CVal) (a_kwnames : CVal),
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "PyThreadState_Get" [] s_1.2; let s_3 := defaultCEnv "_PyObject_MakeTpCall" [s_2.1, a_type, (CVal.ptr o_args), s_1.1, a_kwnames] s_2.2; (((evalBinOp .ne a_kwnames (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_long_vectorcall_L6533_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "_PyLong_GetZero" [] s_1.2; (((evalBinOp .ne a_kwnames (CVal.int 0))).truthy = false → s_1.1 = CVal.int 0 → (callCFuncRet c_Objects_longobject_c_long_vectorcall_L6533_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "PyNumber_Long" [(s_1.2.arr o_args 0)] s_1.2; (((evalBinOp .ne a_kwnames (CVal.int 0))).truthy = false → s_1.1 = CVal.int 1 → (callCFuncRet c_Objects_longobject_c_long_vectorcall_L6533_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "long_new_impl" [a_type, (s_1.2.arr o_args 0), (s_1.2.arr o_args 1)] s_1.2; (((evalBinOp .ne a_kwnames (CVal.int 0))).truthy = false → s_1.1 = CVal.int 2 → (callCFuncRet c_Objects_longobject_c_long_vectorcall_L6533_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] h; let s_2 := defaultCEnv "PyErr_Format" [CVal.null, (CVal.str "int expected at most 2 arguments, got %zd"), s_1.1] s_1.2; (((evalBinOp .ne a_kwnames (CVal.int 0))).truthy = false → (∀ k ∈ [0, 1, 2], s_1.1 ≠ CVal.int k) → (callCFuncRet c_Objects_longobject_c_long_vectorcall_L6533_fn [a_type, (CVal.ptr o_args), a_nargsf, a_kwnames] h = s_2.1)))

theorem c_Objects_longobject_c_long_vectorcall_L6533_thm : c_Objects_longobject_c_long_vectorcall_L6533_spec := by unfold c_Objects_longobject_c_long_vectorcall_L6533_spec c_Objects_longobject_c_long_vectorcall_L6533_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:6721-6748` (`PyLong_GetInfo`). -/
def c_Objects_longobject_c_PyLong_GetInfo_L6721_fn : CFunc :=
  { name := "PyLong_GetInfo"
    pyFile := "Objects/longobject.c"
    lineStart := 6721
    lineEnd := 6748
    params := []
    body := (.seq (.assignLocal "field" (.int 0)) (.seq (.callAssign "int_info" "PyStructSequence_New" [(.unop .addr (.var "Int_InfoType"))]) (.seq (.ifElse (.binop .eq (.var "int_info") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "int_info"), (.binop .add (.var "field") (.int 1)), (.call "PyLong_FromLong" [(.int 30)])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "int_info"), (.binop .add (.var "field") (.int 1)), (.call "PyLong_FromLong" [(.opaque "sizeof_digit" [])])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "int_info"), (.binop .add (.var "field") (.int 1)), (.call "PyLong_FromLong" [(.int 4300)])])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "int_info"), (.binop .add (.var "field") (.int 1)), (.call "PyLong_FromLong" [(.int 640)])])) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.var "int_info"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.ret (.int 0))) .nop) (.ret (.var "int_info")))))))))) }

def c_Objects_longobject_c_PyLong_GetInfo_L6721_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_GetInfo_L6721_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 30)] s_1.2; let s_3 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.opaque "sizeof_digit" [])] s_3.2; let s_5 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_4.1] s_4.2; let s_6 := defaultCEnv "PyLong_FromLong" [(CVal.int 4300)] s_5.2; let s_7 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_6.1] s_6.2; let s_8 := defaultCEnv "PyLong_FromLong" [(CVal.int 640)] s_7.2; let s_9 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_8.1] s_8.2; let s_10 := defaultCEnv "PyErr_Occurred" [] s_9.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_10.1).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_GetInfo_L6721_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 30)] s_1.2; let s_3 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.opaque "sizeof_digit" [])] s_3.2; let s_5 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_4.1] s_4.2; let s_6 := defaultCEnv "PyLong_FromLong" [(CVal.int 4300)] s_5.2; let s_7 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_6.1] s_6.2; let s_8 := defaultCEnv "PyLong_FromLong" [(CVal.int 640)] s_7.2; let s_9 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_8.1] s_8.2; let s_10 := defaultCEnv "PyErr_Occurred" [] s_9.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_10.1).truthy = true → ((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr s_1.1)) (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_GetInfo_L6721_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyStructSequence_New" [(evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(CVal.int 30)] s_1.2; let s_3 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_2.1] s_2.2; let s_4 := defaultCEnv "PyLong_FromLong" [(CVal.opaque "sizeof_digit" [])] s_3.2; let s_5 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_4.1] s_4.2; let s_6 := defaultCEnv "PyLong_FromLong" [(CVal.int 4300)] s_5.2; let s_7 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_6.1] s_6.2; let s_8 := defaultCEnv "PyLong_FromLong" [(CVal.int 640)] s_7.2; let s_9 := defaultCEnv "PyStructSequence_SetItem" [s_1.1, (evalBinOp .add (CVal.int 0) (CVal.int 1)), s_8.1] s_8.2; let s_10 := defaultCEnv "PyErr_Occurred" [] s_9.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_10.1).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_GetInfo_L6721_fn [] h = s_1.1)))

theorem c_Objects_longobject_c_PyLong_GetInfo_L6721_thm : c_Objects_longobject_c_PyLong_GetInfo_L6721_spec := by unfold c_Objects_longobject_c_PyLong_GetInfo_L6721_spec c_Objects_longobject_c_PyLong_GetInfo_L6721_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:6826-6829` (`PyLong_AsInt32`). -/
def c_Objects_longobject_c_PyLong_AsInt32_L6826_fn : CFunc :=
  { name := "PyLong_AsInt32"
    pyFile := "Objects/longobject.c"
    lineStart := 6826
    lineEnd := 6829
    params := ["obj", "result"]
    body := (.seq (.assignLocal "flags" (.binop .bor (.int 3) (.int 16))) (.seq (.callAssign "bytes" "PyLong_AsNativeBytes" [(.var "obj"), (.unop .addr (.var "value")), (.opaque "sizeof_" []), (.var "flags")]) (.seq (.ifElse (.binop .lt (.var "bytes") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "bytes") (.opaque "sizeof_" [])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "Python int too large to convert to C int32_t")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "value")) (.ret (.int 0))))))) }

def c_Objects_longobject_c_PyLong_AsInt32_L6826_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_result : CVal),
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (CVal.int 3) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_AsInt32_L6826_fn [a_obj, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (CVal.int 3) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.opaque "sizeof_" []))).truthy = true → ((callCFuncHeap c_Objects_longobject_c_PyLong_AsInt32_L6826_fn [a_obj, a_result] h).exc.isSome = true ∧ callCFuncRet c_Objects_longobject_c_PyLong_AsInt32_L6826_fn [a_obj, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (CVal.int 3) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.opaque "sizeof_" []))).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_AsInt32_L6826_fn [a_obj, a_result] h = (CVal.int 0))))

theorem c_Objects_longobject_c_PyLong_AsInt32_L6826_thm : c_Objects_longobject_c_PyLong_AsInt32_L6826_spec := by unfold c_Objects_longobject_c_PyLong_AsInt32_L6826_spec c_Objects_longobject_c_PyLong_AsInt32_L6826_fn; c_wp_loop

/-- Mirror of `Objects/longobject.c:6831-6834` (`PyLong_AsInt64`). -/
def c_Objects_longobject_c_PyLong_AsInt64_L6831_fn : CFunc :=
  { name := "PyLong_AsInt64"
    pyFile := "Objects/longobject.c"
    lineStart := 6831
    lineEnd := 6834
    params := ["obj", "result"]
    body := (.seq (.assignLocal "flags" (.binop .bor (.int 3) (.int 16))) (.seq (.callAssign "bytes" "PyLong_AsNativeBytes" [(.var "obj"), (.unop .addr (.var "value")), (.opaque "sizeof_" []), (.var "flags")]) (.seq (.ifElse (.binop .lt (.var "bytes") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .gt (.var "bytes") (.opaque "sizeof_" [])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "Python int too large to convert to C int64_t")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.var "value")) (.ret (.int 0))))))) }

def c_Objects_longobject_c_PyLong_AsInt64_L6831_spec : Prop :=
  ∀ (h : CHeap) (a_obj : CVal) (a_result : CVal),
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (CVal.int 3) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_longobject_c_PyLong_AsInt64_L6831_fn [a_obj, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (CVal.int 3) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.opaque "sizeof_" []))).truthy = true → ((callCFuncHeap c_Objects_longobject_c_PyLong_AsInt64_L6831_fn [a_obj, a_result] h).exc.isSome = true ∧ callCFuncRet c_Objects_longobject_c_PyLong_AsInt64_L6831_fn [a_obj, a_result] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyLong_AsNativeBytes" [a_obj, (evalUnOp .addr CVal.null), (CVal.opaque "sizeof_" []), (evalBinOp .bor (CVal.int 3) (CVal.int 16))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt s_1.1 (CVal.opaque "sizeof_" []))).truthy = false → (callCFuncRet c_Objects_longobject_c_PyLong_AsInt64_L6831_fn [a_obj, a_result] h = (CVal.int 0))))

theorem c_Objects_longobject_c_PyLong_AsInt64_L6831_thm : c_Objects_longobject_c_PyLong_AsInt64_L6831_spec := by unfold c_Objects_longobject_c_PyLong_AsInt64_L6831_spec c_Objects_longobject_c_PyLong_AsInt64_L6831_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-interpretersmodule-c-register-memoryview-xid-L298"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["register_memoryview_xid"]
    statement := "register_memoryview_xid satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_interpretersmodule.c:298-320"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_register_memoryview_xid_L298_spec
    thm := some ``c_Modules__interpretersmodule_c_register_memoryview_xid_L298_thm },
  { id := "c-wp-Modules-interpretersmodule-c-traverse-module-state-L358"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["traverse_module_state"]
    statement := "traverse_module_state satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:358-364"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_traverse_module_state_L358_spec
    thm := some ``c_Modules__interpretersmodule_c_traverse_module_state_L358_thm },
  { id := "c-wp-Modules-interpretersmodule-c-wrap-notshareable-L534"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["wrap_notshareable"]
    statement := "wrap_notshareable satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_interpretersmodule.c:534-545"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c_wrap_notshareable_L534_spec
    thm := some ``c_Modules__interpretersmodule_c_wrap_notshareable_L534_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-create-impl-L869"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_create_impl"]
    statement := "_interpreters_create_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_interpretersmodule.c:869-902"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_create_impl_L869_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_create_impl_L869_thm },
  { id := "c-wp-Modules-interpretersmodule-c-interpreters-destroy-impl-L918"
    pyFile := "Modules/_interpretersmodule.c"
    pyFns := ["_interpreters_destroy_impl"]
    statement := "_interpreters_destroy_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_interpretersmodule.c:918-952"
    status := .proven
    prop := ``c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_spec
    thm := some ``c_Modules__interpretersmodule_c__interpreters_destroy_impl_L918_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-PyCField-get-bit-size-L311"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["PyCField_get_bit_size"]
    statement := "PyCField_get_bit_size satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_ctypes/cfield.c:311-340"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_spec
    thm := some ``c_Modules__ctypes_cfield_c_PyCField_get_bit_size_L311_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-v-set-L670"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["v_set"]
    statement := "v_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:670-683"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_v_set_L670_spec
    thm := some ``c_Modules__ctypes_cfield_c_v_set_L670_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-bool-set-L694"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["bool_set"]
    statement := "bool_set satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_ctypes/cfield.c:694-707"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_bool_set_L694_spec
    thm := some ``c_Modules__ctypes_cfield_c_bool_set_L694_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zd-set-sw-L796"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zd_set_sw"]
    statement := "Zd_set_sw satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/cfield.c:796-818"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zd_set_sw_L796_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zd_set_sw_L796_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Zf-set-sw-L859"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Zf_set_sw"]
    statement := "Zf_set_sw satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_ctypes/cfield.c:859-881"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Zf_set_sw_L859_spec
    thm := some ``c_Modules__ctypes_cfield_c_Zf_set_sw_L859_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-u-set-L1100"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["u_set"]
    statement := "u_set satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1100-1130"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_u_set_L1100_spec
    thm := some ``c_Modules__ctypes_cfield_c_u_set_L1100_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-U-get-L1142"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["U_get"]
    statement := "U_get satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_ctypes/cfield.c:1142-1162"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_U_get_L1142_spec
    thm := some ``c_Modules__ctypes_cfield_c_U_get_L1142_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-U-set-L1165"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["U_set"]
    statement := "U_set satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1165-1196"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_U_set_L1165_spec
    thm := some ``c_Modules__ctypes_cfield_c_U_set_L1165_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-close-L2421"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_close"]
    statement := "bufferedrwpair_close satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/bufferedio.c:2421-2438"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_close_L2421_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferedrwpair-isatty-L2441"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["bufferedrwpair_isatty"]
    statement := "bufferedrwpair_isatty satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_io/bufferedio.c:2441-2453"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_spec
    thm := some ``c_Modules__io_bufferedio_c_bufferedrwpair_isatty_L2441_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-s-get-L1201"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["s_get"]
    statement := "s_get satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_ctypes/cfield.c:1201-1213"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_s_get_L1201_spec
    thm := some ``c_Modules__ctypes_cfield_c_s_get_L1201_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-s-set-L1216"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["s_set"]
    statement := "s_set satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1216-1247"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_s_set_L1216_spec
    thm := some ``c_Modules__ctypes_cfield_c_s_set_L1216_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-z-set-L1251"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["z_set"]
    statement := "z_set satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1251-1272"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_z_set_L1251_spec
    thm := some ``c_Modules__ctypes_cfield_c_z_set_L1251_thm },
  { id := "c-wp-Modules-ctypes-cfield-c-Z-set-L1288"
    pyFile := "Modules/_ctypes/cfield.c"
    pyFns := ["Z_set"]
    statement := "Z_set satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/_ctypes/cfield.c:1288-1325"
    status := .proven
    prop := ``c_Modules__ctypes_cfield_c_Z_set_L1288_spec
    thm := some ``c_Modules__ctypes_cfield_c_Z_set_L1288_thm },
  { id := "c-wp-Modules-io-bufferedio-c-bufferediobase-readinto-generic-L51"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_bufferediobase_readinto_generic"]
    statement := "_bufferediobase_readinto_generic satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/bufferedio.c:51-83"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_spec
    thm := some ``c_Modules__io_bufferedio_c__bufferediobase_readinto_generic_L51_thm },
  { id := "c-wp-Modules-io-bufferedio-c-buffered-closed-L521"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["buffered_closed"]
    statement := "buffered_closed satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/bufferedio.c:521-532"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c_buffered_closed_L521_spec
    thm := some ``c_Modules__io_bufferedio_c_buffered_closed_L521_thm },
  { id := "c-wp-Modules-io-bufferedio-c-buffered-raw-tell-L784"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_buffered_raw_tell"]
    statement := "_buffered_raw_tell satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_io/bufferedio.c:784-802"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__buffered_raw_tell_L784_spec
    thm := some ``c_Modules__io_bufferedio_c__buffered_raw_tell_L784_thm },
  { id := "c-wp-Modules-io-bufferedio-c-forward-call-L2337"
    pyFile := "Modules/_io/bufferedio.c"
    pyFns := ["_forward_call"]
    statement := "_forward_call satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_io/bufferedio.c:2337-2355"
    status := .proven
    prop := ``c_Modules__io_bufferedio_c__forward_call_L2337_spec
    thm := some ``c_Modules__io_bufferedio_c__forward_call_L2337_thm },
  { id := "c-wp-Objects-genericaliasobject-c-tuple-index-L150"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["tuple_index"]
    statement := "tuple_index satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/genericaliasobject.c:150-158"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_tuple_index_L150_spec
    thm := some ``c_Objects_genericaliasobject_c_tuple_index_L150_thm },
  { id := "c-wp-Objects-genericaliasobject-c-tuple-extend-L171"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["tuple_extend"]
    statement := "tuple_extend satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Objects/genericaliasobject.c:171-184"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_tuple_extend_L171_spec
    thm := some ``c_Objects_genericaliasobject_c_tuple_extend_L171_thm },
  { id := "c-wp-Objects-genericaliasobject-c-is-unpacked-typevartuple-L329"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["_is_unpacked_typevartuple"]
    statement := "_is_unpacked_typevartuple satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/genericaliasobject.c:329-341"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_spec
    thm := some ``c_Objects_genericaliasobject_c__is_unpacked_typevartuple_L329_thm },
  { id := "c-wp-Objects-genericaliasobject-c-unpacked-tuple-args-L344"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["_unpacked_tuple_args"]
    statement := "_unpacked_tuple_args satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/genericaliasobject.c:344-365"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_spec
    thm := some ``c_Objects_genericaliasobject_c__unpacked_tuple_args_L344_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-getitem-L596"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_getitem"]
    statement := "ga_getitem satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/genericaliasobject.c:596-623"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_getitem_L596_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_getitem_L596_thm },
  { id := "c-wp-Objects-genericaliasobject-c-set-orig-class-L646"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["set_orig_class"]
    statement := "set_orig_class satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/genericaliasobject.c:646-660"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_set_orig_class_L646_spec
    thm := some ``c_Objects_genericaliasobject_c_set_orig_class_L646_thm },
  { id := "c-wp-Objects-genericaliasobject-c-ga-reduce-L791"
    pyFile := "Objects/genericaliasobject.c"
    pyFns := ["ga_reduce"]
    statement := "ga_reduce satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/genericaliasobject.c:791-806"
    status := .proven
    prop := ``c_Objects_genericaliasobject_c_ga_reduce_L791_spec
    thm := some ``c_Objects_genericaliasobject_c_ga_reduce_L791_thm },
  { id := "c-wp-Objects-longobject-c-int-sizeof-impl-L6274"
    pyFile := "Objects/longobject.c"
    pyFns := ["int___sizeof___impl"]
    statement := "int___sizeof___impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/longobject.c:6274-6281"
    status := .proven
    prop := ``c_Objects_longobject_c_int___sizeof___impl_L6274_spec
    thm := some ``c_Objects_longobject_c_int___sizeof___impl_L6274_thm },
  { id := "c-wp-Objects-longobject-c-long-vectorcall-L6533"
    pyFile := "Objects/longobject.c"
    pyFns := ["long_vectorcall"]
    statement := "long_vectorcall satisfies exact postconditions on all 5 branch path(s)"
    source := "Objects/longobject.c:6533-6553"
    status := .proven
    prop := ``c_Objects_longobject_c_long_vectorcall_L6533_spec
    thm := some ``c_Objects_longobject_c_long_vectorcall_L6533_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-GetInfo-L6721"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_GetInfo"]
    statement := "PyLong_GetInfo satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/longobject.c:6721-6748"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_GetInfo_L6721_spec
    thm := some ``c_Objects_longobject_c_PyLong_GetInfo_L6721_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-AsInt32-L6826"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_AsInt32"]
    statement := "PyLong_AsInt32 satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/longobject.c:6826-6829"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_AsInt32_L6826_spec
    thm := some ``c_Objects_longobject_c_PyLong_AsInt32_L6826_thm },
  { id := "c-wp-Objects-longobject-c-PyLong-AsInt64-L6831"
    pyFile := "Objects/longobject.c"
    pyFns := ["PyLong_AsInt64"]
    statement := "PyLong_AsInt64 satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/longobject.c:6831-6834"
    status := .proven
    prop := ``c_Objects_longobject_c_PyLong_AsInt64_L6831_spec
    thm := some ``c_Objects_longobject_c_PyLong_AsInt64_L6831_thm }
]

end PyLean.CWP.CWave26f
