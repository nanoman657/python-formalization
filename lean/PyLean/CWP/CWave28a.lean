import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave28a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_zstd/_zstdmodule.c:474-493` (`_zstd_get_frame_size_impl`). -/
def c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_fn : CFunc :=
  { name := "_zstd_get_frame_size_impl"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 474
    lineEnd := 493
    params := ["module", "frame_buffer"]
    body := (.seq (.callAssign "frame_size" "ZSTD_findFrameCompressedSize" [(.field (.var "frame_buffer") "buf"), (.field (.var "frame_buffer") "len")]) (.seq (.ifElse (.call "ZSTD_isError" [(.var "frame_size")]) (.seq (.callAssign "mod_state" "get_zstd_state" [(.var "module")]) (.seq (.exprStmt (.call "PyErr_Format" [(.field (.var "mod_state") "ZstdError"), (.str "Error when finding the compressed size of a Zstandard frame. Ensure the frame_bu"), (.call "ZSTD_getErrorName" [(.var "frame_size")])])) (.ret (.int 0)))) .nop) (.ret (.call "PyLong_FromSize_t" [(.var "frame_size")])))) }

def c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_frame_buffer : Nat),
    (let s_1 := defaultCEnv "ZSTD_findFrameCompressedSize" [(h.fields o_frame_buffer "buf"), (h.fields o_frame_buffer "len")] h; let s_2 := defaultCEnv "ZSTD_isError" [s_1.1] s_1.2; ((s_2.1).truthy = true → ((callCFuncHeap c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_fn [a_module, (CVal.ptr o_frame_buffer)] h).exc.isSome = true ∧ callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_fn [a_module, (CVal.ptr o_frame_buffer)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "ZSTD_findFrameCompressedSize" [(h.fields o_frame_buffer "buf"), (h.fields o_frame_buffer "len")] h; let s_2 := defaultCEnv "ZSTD_isError" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyLong_FromSize_t" [s_1.1] s_2.2; ((s_2.1).truthy = false → (callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_fn [a_module, (CVal.ptr o_frame_buffer)] h = s_3.1)))

theorem c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_thm : c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_spec := by unfold c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_spec c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/_zstdmodule.c:505-535` (`_zstd_get_frame_info_impl`). -/
def c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_fn : CFunc :=
  { name := "_zstd_get_frame_info_impl"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 505
    lineEnd := 535
    params := ["module", "frame_buffer"]
    body := (.seq (.callAssign "decompressed_size" "ZSTD_getFrameContentSize" [(.field (.var "frame_buffer") "buf"), (.field (.var "frame_buffer") "len")]) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.seq (.callAssign "mod_state" "get_zstd_state" [(.var "module")]) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "mod_state") "ZstdError"), (.str "Error when getting information from the header of a Zstandard frame. Ensure the ")])) (.ret (.int 0)))) .nop) (.seq (.callAssign "dict_id" "ZSTD_getDictID_fromFrame" [(.field (.var "frame_buffer") "buf"), (.field (.var "frame_buffer") "len")]) (.seq (.ifElse (.opaque "RecoveryExpr" []) (.ret (.call "Py_BuildValue" [(.str "OI"), (.unop .addr (.opaque "Py_None" [])), (.var "dict_id")])) .nop) (.ret (.call "Py_BuildValue" [(.str "KI"), (.var "decompressed_size"), (.var "dict_id")])))))) }

def c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (o_frame_buffer : Nat),
    (((CVal.opaque "RecoveryExpr" [])).truthy = true → ((callCFuncHeap c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_fn [a_module, (CVal.ptr o_frame_buffer)] h).exc.isSome = true ∧ callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_fn [a_module, (CVal.ptr o_frame_buffer)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "ZSTD_getFrameContentSize" [(h.fields o_frame_buffer "buf"), (h.fields o_frame_buffer "len")] h; let s_2 := defaultCEnv "ZSTD_getDictID_fromFrame" [(s_1.2.fields o_frame_buffer "buf"), (s_1.2.fields o_frame_buffer "len")] s_1.2; let s_3 := defaultCEnv "Py_BuildValue" [(CVal.str "KI"), s_1.1, s_2.1] s_2.2; (((CVal.opaque "RecoveryExpr" [])).truthy = false → ((CVal.opaque "RecoveryExpr" [])).truthy = false → (callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_fn [a_module, (CVal.ptr o_frame_buffer)] h = s_3.1)))

theorem c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_thm : c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_spec := by unfold c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_spec c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/_zstdmodule.c:550-562` (`_zstd_set_parameter_types_impl`). -/
def c_Modules__zstd__zstdmodule_c__zstd_set_parameter_types_impl_L550_fn : CFunc :=
  { name := "_zstd_set_parameter_types_impl"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    lineStart := 550
    lineEnd := 562
    params := ["module", "c_parameter_type", "d_parameter_type"]
    body := (.seq (.callAssign "mod_state" "get_zstd_state" [(.var "module")]) (.seq (.exprStmt (.call "Py_INCREF" [(.var "c_parameter_type")])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "mod_state") "CParameter_type"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "c_parameter_type")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.seq (.exprStmt (.call "Py_INCREF" [(.var "d_parameter_type")])) (.seq (.seq (.assignLocal "_tmp_dst_ptr" (.unop .addr (.field (.var "mod_state") "DParameter_type"))) (.seq (.assignLocal "_tmp_old_dst" (.unop .deref (.var "_tmp_dst_ptr"))) (.seq (.exprStmt (.var "d_parameter_type")) (.exprStmt (.call "Py_XDECREF" [(.var "_tmp_old_dst")]))))) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__zstd__zstdmodule_c__zstd_set_parameter_types_impl_L550_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_c_parameter_type : CVal) (a_d_parameter_type : CVal),
    (callCFuncRet c_Modules__zstd__zstdmodule_c__zstd_set_parameter_types_impl_L550_fn [a_module, a_c_parameter_type, a_d_parameter_type] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))

theorem c_Modules__zstd__zstdmodule_c__zstd_set_parameter_types_impl_L550_thm : c_Modules__zstd__zstdmodule_c__zstd_set_parameter_types_impl_L550_spec := by unfold c_Modules__zstd__zstdmodule_c__zstd_set_parameter_types_impl_L550_spec c_Modules__zstd__zstdmodule_c__zstd_set_parameter_types_impl_L550_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/decompressor.c:58-81` (`_get_DDict`). -/
def c_Modules__zstd_decompressor_c__get_DDict_L58_fn : CFunc :=
  { name := "_get_DDict"
    pyFile := "Modules/_zstd/decompressor.c"
    lineStart := 58
    lineEnd := 81
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.opaque "RecoveryExpr" []) (.int 0)) (.seq (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")]))) (.ifElse (.binop .eq (.opaque "RecoveryExpr" []) (.int 0)) (.seq (.callAssign "mod_state" "PyType_GetModuleState" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.ifElse (.binop .ne (.var "mod_state") (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.field (.var "mod_state") "ZstdError"), (.str "Failed to create a ZSTD_DDict instance from Zstandard dictionary content.")])) .nop)) .nop)) .nop) (.ret (.opaque "RecoveryExpr" [])))) }

def c_Modules__zstd_decompressor_c__get_DDict_L58_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal),
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "PyEval_RestoreThread" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_GetModuleState" [s_3.1] s_3.2; (((evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__zstd_decompressor_c__get_DDict_L58_fn [a_self] h).exc.isSome = true ∧ callCFuncRet c_Modules__zstd_decompressor_c__get_DDict_L58_fn [a_self] h = (CVal.opaque "RecoveryExpr" [])))) ∧
    (let s_1 := defaultCEnv "PyEval_SaveThread" [] h; let s_2 := defaultCEnv "PyEval_RestoreThread" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_self] s_2.2; let s_4 := defaultCEnv "PyType_GetModuleState" [s_3.1] s_3.2; (((evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__zstd_decompressor_c__get_DDict_L58_fn [a_self] h = (CVal.opaque "RecoveryExpr" [])))) ∧
    (((evalBinOp .eq (CVal.opaque "RecoveryExpr" []) (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__zstd_decompressor_c__get_DDict_L58_fn [a_self] h = (CVal.opaque "RecoveryExpr" [])))

theorem c_Modules__zstd_decompressor_c__get_DDict_L58_thm : c_Modules__zstd_decompressor_c__get_DDict_L58_spec := by unfold c_Modules__zstd_decompressor_c__get_DDict_L58_spec c_Modules__zstd_decompressor_c__get_DDict_L58_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/decompressor.c:84-134` (`_zstd_set_d_parameters`). -/
def c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_fn (fuel : Nat) : CFunc :=
  { name := "_zstd_set_d_parameters"
    pyFile := "Modules/_zstd/decompressor.c"
    lineStart := 84
    lineEnd := 134
    params := ["self", "options"]
    body := (.seq (.callAssign "mod_state" "PyType_GetModuleState" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.ifElse (.binop .eq (.var "mod_state") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "options")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "ZstdDecompressor() argument 'options' must be dict, not %T"), (.var "options")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "pos" (.int 0)) (.seq (.whileLoop fuel (.call "PyDict_Next" [(.var "options"), (.unop .addr (.var "pos")), (.unop .addr (.var "key")), (.unop .addr (.var "value"))]) (.seq (.ifElse (.binop .eq (.call "_Py_TYPE_impl" [(.var "key")]) (.field (.var "mod_state") "CParameter_type")) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "decompression options dictionary key must not be a CompressionParameter attribut")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.var "key")])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "value")])) (.seq (.callAssign "key_v" "PyLong_AsInt" [(.var "key")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "key")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "key_v") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "value_v" "PyLong_AsInt" [(.var "value")]) (.seq (.exprStmt (.call "Py_DECREF" [(.var "value")])) (.seq (.ifElse (.binop .and (.binop .eq (.var "value_v") (.unop .neg (.int 1))) (.call "PyErr_Occurred" [])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "zstd_ret" "ZSTD_DCtx_setParameter" [(.opaque "RecoveryExpr" []), (.var "key_v"), (.var "value_v")]) (.ifElse (.call "ZSTD_isError" [(.var "zstd_ret")]) (.seq (.exprStmt (.call "set_parameter_error" [(.int 0), (.var "key_v"), (.var "value_v")])) (.ret (.unop .neg (.int 1)))) .nop)))))))))))) (.ret (.int 0))))))) }

def c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_options : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "PyType_GetModuleState" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_fn (fuel + 2)) [a_self, a_options] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "PyType_GetModuleState" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_options] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → ((callCFuncHeap (c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_fn (fuel + 2)) [a_self, a_options] h).exc.isSome = true ∧ callCFuncRet (c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_fn (fuel + 2)) [a_self, a_options] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "PyType_GetModuleState" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_TYPE_impl" [a_options] s_2.2; let s_4 := defaultCEnv "PyType_HasFeature" [s_3.1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] s_3.2; let s_5 := defaultCEnv "PyDict_Next" [a_options, (evalUnOp .addr (CVal.int 0)), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_4.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → (s_5.1).truthy = false → (callCFuncRet (c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_fn (fuel + 2)) [a_self, a_options] h = (CVal.int 0))))

theorem c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_thm : c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_spec := by unfold c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_spec c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/decompressor.c:174-188` (`_zstd_load_d_dict`). -/
def c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_fn : CFunc :=
  { name := "_zstd_load_d_dict"
    pyFile := "Modules/_zstd/decompressor.c"
    lineStart := 174
    lineEnd := 188
    params := ["self", "dict"]
    body := (.seq (.callAssign "mod_state" "PyType_GetModuleState" [(.call "_Py_TYPE_impl" [(.var "self")])]) (.seq (.assignLocal "type" (.int 0)) (.seq (.callAssign "zd" "_Py_parse_zstd_dict" [(.var "mod_state"), (.var "dict"), (.unop .addr (.var "type"))]) (.seq (.ifElse (.binop .eq (.var "zd") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "zd") "lock"))])) (.seq (.callAssign "ret" "_zstd_load_impl" [(.var "self"), (.var "zd"), (.var "mod_state"), (.var "type")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "zd") "lock"))])) (.ret (.var "ret"))))))))) }

def c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_dict : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "PyType_GetModuleState" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_parse_zstd_dict" [s_2.1, a_dict, (evalUnOp .addr (CVal.int 0))] s_2.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_fn [a_self, a_dict] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "PyType_GetModuleState" [s_1.1] s_1.2; let s_3 := defaultCEnv "_Py_parse_zstd_dict" [s_2.1, a_dict, (evalUnOp .addr (CVal.int 0))] s_2.2; let s_4 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (fieldVal s_3.2 s_3.1 "lock"))] s_3.2; let s_5 := defaultCEnv "_zstd_load_impl" [a_self, s_3.1, s_2.1, (CVal.int 0)] s_4.2; (((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_fn [a_self, a_dict] h = s_5.1)))

theorem c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_thm : c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_spec := by unfold c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_spec c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/decompressor.c:284-300` (`decompressor_reset_session_lock_held`). -/
def c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_fn : CFunc :=
  { name := "decompressor_reset_session_lock_held"
    pyFile := "Modules/_zstd/decompressor.c"
    lineStart := 284
    lineEnd := 300
    params := ["self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignField (.var "self") "in_begin" (.int 0)) (.seq (.assignField (.var "self") "in_end" (.int 0)) (.seq (.seq (.assignLocal "_tmp_op_ptr" (.unop .addr (.field (.var "self") "unused_data"))) (.seq (.assignLocal "_tmp_old_op" (.unop .deref (.var "_tmp_op_ptr"))) (.ifElse (.binop .ne (.var "_tmp_old_op") (.int 0)) (.seq (.exprStmt (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "_tmp_old_op")]))) .nop))) (.seq (.assignField (.var "self") "needs_input" (.int 1)) (.assignField (.var "self") "eof" (.int 0))))))) }

def c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "Py_DECREF" [(evalUnOp .deref (evalUnOp .addr (((h.setField o_self "in_begin" (CVal.int 0)).setField o_self "in_end" (CVal.int 0)).fields o_self "unused_data")))] ((h.setField o_self "in_begin" (CVal.int 0)).setField o_self "in_end" (CVal.int 0)); (((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (((h.setField o_self "in_begin" (CVal.int 0)).setField o_self "in_end" (CVal.int 0)).fields o_self "unused_data"))) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_fn [(CVal.ptr o_self)] h).fields = (((s_1.2.setField o_self "needs_input" (CVal.int 1)).setField o_self "eof" (CVal.int 0))).fields ∧ (callCFuncHeap c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_fn [(CVal.ptr o_self)] h).exc = (((s_1.2.setField o_self "needs_input" (CVal.int 1)).setField o_self "eof" (CVal.int 0))).exc))) ∧
    (((evalBinOp .ne (evalUnOp .deref (evalUnOp .addr (((h.setField o_self "in_begin" (CVal.int 0)).setField o_self "in_end" (CVal.int 0)).fields o_self "unused_data"))) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_fn [(CVal.ptr o_self)] h).fields o_self "in_begin" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_fn [(CVal.ptr o_self)] h).fields o_self "in_end" = (CVal.int 0) ∧ (callCFuncHeap c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_fn [(CVal.ptr o_self)] h).fields o_self "needs_input" = (CVal.int 1) ∧ (callCFuncHeap c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_fn [(CVal.ptr o_self)] h).fields o_self "eof" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "eof" → f' ≠ "in_begin" → f' ≠ "in_end" → f' ≠ "needs_input" → (callCFuncHeap c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_fn [(CVal.ptr o_self)] h).fields o_self f' = h.fields o_self f')))

theorem c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_thm : c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_spec := by unfold c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_spec c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_fn; c_wp_loop

/-- Mirror of `Modules/_zstd/decompressor.c:584-616` (`_zstd_ZstdDecompressor_unused_data_get_impl`). -/
def c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_fn : CFunc :=
  { name := "_zstd_ZstdDecompressor_unused_data_get_impl"
    pyFile := "Modules/_zstd/decompressor.c"
    lineStart := 584
    lineEnd := 616
    params := ["self"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "lock"))])) (.seq (.ifElse (.unop .not (.field (.var "self") "eof")) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "lock"))])) (.ret (.call "Py_GetConstant" [(.int 8)]))) (.ifElse (.binop .eq (.field (.var "self") "unused_data") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "self") "input_buffer") (.int 0)) (.assignField (.var "self") "unused_data" (.call "Py_GetConstant" [(.int 8)])) (.assignField (.var "self") "unused_data" (.call "PyBytes_FromStringAndSize" [(.binop .add (.field (.var "self") "input_buffer") (.field (.var "self") "in_begin")), (.binop .sub (.field (.var "self") "in_end") (.field (.var "self") "in_begin"))]))) (.seq (.assignLocal "ret" (.field (.var "self") "unused_data")) (.exprStmt (.call "Py_XINCREF" [(.var "ret")])))) (.seq (.assignLocal "ret" (.field (.var "self") "unused_data")) (.exprStmt (.call "Py_INCREF" [(.var "ret")]))))) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "lock"))])) (.ret (.var "ret"))))) }

def c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h; let s_2 := defaultCEnv "_PyMutex_Unlock" [(evalUnOp .addr (s_1.2.fields o_self "lock"))] s_1.2; let s_3 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] s_2.2; (((evalUnOp .not (s_1.2.fields o_self "eof"))).truthy = true → (callCFuncRet c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_fn [(CVal.ptr o_self)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h; let s_2 := defaultCEnv "Py_GetConstant" [(CVal.int 8)] s_1.2; (((evalUnOp .not (s_1.2.fields o_self "eof"))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_self "unused_data") (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_self "input_buffer") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_fn [(CVal.ptr o_self)] h = ((s_2.2.setField o_self "unused_data" s_2.1).fields o_self "unused_data")))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h; let s_2 := defaultCEnv "PyBytes_FromStringAndSize" [(evalBinOp .add (s_1.2.fields o_self "input_buffer") (s_1.2.fields o_self "in_begin")), (evalBinOp .sub (s_1.2.fields o_self "in_end") (s_1.2.fields o_self "in_begin"))] s_1.2; (((evalUnOp .not (s_1.2.fields o_self "eof"))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_self "unused_data") (CVal.int 0))).truthy = true → ((evalBinOp .eq (s_1.2.fields o_self "input_buffer") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_fn [(CVal.ptr o_self)] h = ((s_2.2.setField o_self "unused_data" s_2.1).fields o_self "unused_data")))) ∧
    (let s_1 := defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h; (((evalUnOp .not (s_1.2.fields o_self "eof"))).truthy = false → ((evalBinOp .eq (s_1.2.fields o_self "unused_data") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_fn [(CVal.ptr o_self)] h = (s_1.2.fields o_self "unused_data"))))

theorem c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_thm : c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_spec := by unfold c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_spec c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_fn; c_wp_loop

/-- Mirror of `Objects/floatobject.c:339-354` (`float_repr`). -/
def c_Objects_floatobject_c_float_repr_L339_fn : CFunc :=
  { name := "float_repr"
    pyFile := "Objects/floatobject.c"
    lineStart := 339
    lineEnd := 354
    params := ["op"]
    body := (.seq (.assignLocal "v" (.var "op")) (.seq (.callAssign "buf" "PyOS_double_to_string" [(.call "PyFloat_AS_DOUBLE" [(.var "v")]), (.int 114), (.int 0), (.int 2), (.int 0)]) (.seq (.ifElse (.unop .not (.var "buf")) (.ret (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "result" "_PyUnicode_FromASCII" [(.var "buf"), (.call "strlen" [(.var "buf")])]) (.seq (.exprStmt (.call "PyMem_Free" [(.var "buf")])) (.ret (.var "result"))))))) }

def c_Objects_floatobject_c_float_repr_L339_spec : Prop :=
  ∀ (h : CHeap) (a_op : CVal),
    (let s_1 := defaultCEnv "PyFloat_AS_DOUBLE" [a_op] h; let s_2 := defaultCEnv "PyOS_double_to_string" [s_1.1, (CVal.int 114), (CVal.int 0), (CVal.int 2), (CVal.int 0)] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Objects_floatobject_c_float_repr_L339_fn [a_op] h = CVal.null))) ∧
    (let s_1 := defaultCEnv "PyFloat_AS_DOUBLE" [a_op] h; let s_2 := defaultCEnv "PyOS_double_to_string" [s_1.1, (CVal.int 114), (CVal.int 0), (CVal.int 2), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "strlen" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyUnicode_FromASCII" [s_2.1, s_3.1] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Objects_floatobject_c_float_repr_L339_fn [a_op] h = s_4.1)))

theorem c_Objects_floatobject_c_float_repr_L339_thm : c_Objects_floatobject_c_float_repr_L339_spec := by unfold c_Objects_floatobject_c_float_repr_L339_spec c_Objects_floatobject_c_float_repr_L339_fn; c_wp_loop

/-- Mirror of `Python/ast_preprocess.c:44-57` (`push_cf_context`). -/
def c_Python_ast_preprocess_c_push_cf_context_L44_fn : CFunc :=
  { name := "push_cf_context"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 44
    lineEnd := 57
    params := ["state", "node", "finally", "funcdef", "loop"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_CArray_EnsureCapacity" [(.unop .addr (.field (.var "state") "cf_finally")), (.binop .add (.field (.var "state") "cf_finally_used") (.int 1))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "state") "cf_finally_used" (.binop .add (.field (.var "state") "cf_finally_used") (.int 1))) (.seq (.callAssign "ctx" "get_cf_finally_top" [(.var "state")]) (.seq (.assignField (.var "ctx") "in_finally" (.var "finally")) (.seq (.assignField (.var "ctx") "in_funcdef" (.var "funcdef")) (.seq (.assignField (.var "ctx") "in_loop" (.var "loop")) (.ret (.int 1)))))))) }

def c_Python_ast_preprocess_c_push_cf_context_L44_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_node : CVal) (a_finally : CVal) (a_funcdef : CVal) (a_loop : CVal),
    (let s_1 := defaultCEnv "_Py_CArray_EnsureCapacity" [(evalUnOp .addr (h.fields o_state "cf_finally")), (evalBinOp .add (h.fields o_state "cf_finally_used") (CVal.int 1))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ast_preprocess_c_push_cf_context_L44_fn [(CVal.ptr o_state), a_node, a_finally, a_funcdef, a_loop] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_CArray_EnsureCapacity" [(evalUnOp .addr (h.fields o_state "cf_finally")), (evalBinOp .add (h.fields o_state "cf_finally_used") (CVal.int 1))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ast_preprocess_c_push_cf_context_L44_fn [(CVal.ptr o_state), a_node, a_finally, a_funcdef, a_loop] h = (CVal.int 1))))

theorem c_Python_ast_preprocess_c_push_cf_context_L44_thm : c_Python_ast_preprocess_c_push_cf_context_L44_spec := by unfold c_Python_ast_preprocess_c_push_cf_context_L44_spec c_Python_ast_preprocess_c_push_cf_context_L44_fn; c_wp_loop

/-- Mirror of `Python/ast_preprocess.c:67-79` (`control_flow_in_finally_warning`). -/
def c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_fn : CFunc :=
  { name := "control_flow_in_finally_warning"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 67
    lineEnd := 79
    params := ["kw", "n", "state"]
    body := (.seq (.callAssign "msg" "PyUnicode_FromFormat" [(.str "'%s' in a 'finally' block"), (.var "kw")]) (.seq (.ifElse (.binop .eq (.var "msg") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "ret" "_PyErr_EmitSyntaxWarning" [(.var "msg"), (.field (.var "state") "filename"), (.field (.var "n") "lineno"), (.binop .add (.field (.var "n") "col_offset") (.int 1)), (.field (.var "n") "end_lineno"), (.binop .add (.field (.var "n") "end_col_offset") (.int 1)), (.field (.var "state") "module")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "msg")])) (.ret (.ite (.binop .lt (.var "ret") (.int 0)) (.int 0) (.int 1))))))) }

def c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_spec : Prop :=
  ∀ (h : CHeap) (a_kw : CVal) (o_n : Nat) (o_state : Nat),
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "'%s' in a 'finally' block"), a_kw] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_fn [a_kw, (CVal.ptr o_n), (CVal.ptr o_state)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "'%s' in a 'finally' block"), a_kw] h; let s_2 := defaultCEnv "_PyErr_EmitSyntaxWarning" [s_1.1, (s_1.2.fields o_state "filename"), (s_1.2.fields o_n "lineno"), (evalBinOp .add (s_1.2.fields o_n "col_offset") (CVal.int 1)), (s_1.2.fields o_n "end_lineno"), (evalBinOp .add (s_1.2.fields o_n "end_col_offset") (CVal.int 1)), (s_1.2.fields o_state "module")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_fn [a_kw, (CVal.ptr o_n), (CVal.ptr o_state)] h = (if ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy then ((CVal.int 0), s_3.2) else ((CVal.int 1), s_3.2)).1)))

theorem c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_thm : c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_spec := by unfold c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_spec c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_fn; c_wp_loop

/-- Mirror of `Python/ast_preprocess.c:158-168` (`has_starred`). -/
def c_Python_ast_preprocess_c_has_starred_L158_fn (fuel : Nat) : CFunc :=
  { name := "has_starred"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 158
    lineEnd := 168
    params := ["elts"]
    body := (.seq (.assignLocal "n" (.ite (.binop .eq (.var "elts") (.int 0)) (.int 0) (.field (.var "elts") "size"))) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "n")) (.seq (.seq (.assignLocal "e" (.index (.field (.var "elts") "typed_elements") (.var "i"))) (.ifElse (.binop .eq (.field (.var "e") "kind") (.int 25)) (.ret (.int 1)) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0)))) }

def c_Python_ast_preprocess_c_has_starred_L158_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_elts : Nat),
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_ast_preprocess_c_has_starred_L158_fn (fuel + 2)) [(CVal.ptr o_elts)] h = (CVal.int 0))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = true → ((evalBinOp .eq (fieldVal (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2.fields o_elts "typed_elements") (CVal.int 0)) "kind") (CVal.int 25))).truthy = true → (callCFuncRet (c_Python_ast_preprocess_c_has_starred_L158_fn (fuel + 2)) [(CVal.ptr o_elts)] h = (CVal.int 1))) ∧
    (((evalBinOp .lt (CVal.int 0) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = true → ((evalBinOp .eq (fieldVal (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2 (indexVal (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2 ((if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).2.fields o_elts "typed_elements") (CVal.int 0)) "kind") (CVal.int 25))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (if ((evalBinOp .eq (CVal.ptr o_elts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_elts "size"), h)).1)).truthy = false → (callCFuncRet (c_Python_ast_preprocess_c_has_starred_L158_fn (fuel + 2)) [(CVal.ptr o_elts)] h = (CVal.int 0)))

theorem c_Python_ast_preprocess_c_has_starred_L158_thm : c_Python_ast_preprocess_c_has_starred_L158_spec := by unfold c_Python_ast_preprocess_c_has_starred_L158_spec c_Python_ast_preprocess_c_has_starred_L158_fn; c_wp_loop

/-- Mirror of `Python/ast_preprocess.c:371-393` (`fold_binop`). -/
def c_Python_ast_preprocess_c_fold_binop_L371_fn : CFunc :=
  { name := "fold_binop"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 371
    lineEnd := 393
    params := ["node", "arena", "state"]
    body := (.seq (.ifElse (.field (.var "state") "syntax_check_only") (.ret (.int 1)) .nop) (.seq (.assignLocal "lhs" (.field (.field (.field (.var "node") "v") "BinOp") "left")) (.seq (.assignLocal "rhs" (.field (.field (.field (.var "node") "v") "BinOp") "right")) (.seq (.ifElse (.binop .ne (.field (.var "lhs") "kind") (.int 22)) (.ret (.int 1)) .nop) (.seq (.assignLocal "lv" (.field (.field (.field (.var "lhs") "v") "Constant") "value")) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .eq (.field (.field (.field (.var "node") "v") "BinOp") "op") (.int 6)) (.binop .eq (.field (.var "rhs") "kind") (.int 28))) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "lv")]), (.binop .shl (.int 1) (.int 28))])) (.unop .not (.call "has_starred" [(.field (.field (.field (.var "rhs") "v") "Tuple") "elts")]))) (.ret (.call "optimize_format" [(.var "node"), (.var "lv"), (.field (.field (.field (.var "rhs") "v") "Tuple") "elts"), (.var "arena")])) .nop) (.ret (.int 1)))))))) }

def c_Python_ast_preprocess_c_fold_binop_L371_spec : Prop :=
  ∀ (h : CHeap) (o_node : Nat) (a_arena : CVal) (o_state : Nat),
    (((h.fields o_state "syntax_check_only")).truthy = true → (callCFuncRet c_Python_ast_preprocess_c_fold_binop_L371_fn [(CVal.ptr o_node), a_arena, (CVal.ptr o_state)] h = (CVal.int 1))) ∧
    (((h.fields o_state "syntax_check_only")).truthy = false → ((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "left") "kind") (CVal.int 22))).truthy = true → (callCFuncRet c_Python_ast_preprocess_c_fold_binop_L371_fn [(CVal.ptr o_node), a_arena, (CVal.ptr o_state)] h = (CVal.int 1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "left") "v") "Constant") "value")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "has_starred" [(fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "right") "v") "Tuple") "elts")] s_2.2; let s_4 := defaultCEnv "optimize_format" [(CVal.ptr o_node), (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "left") "v") "Constant") "value"), (fieldVal s_3.2 (fieldVal s_3.2 (fieldVal s_3.2 (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "right") "v") "Tuple") "elts"), a_arena] s_3.2; (((h.fields o_state "syntax_check_only")).truthy = false → ((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "left") "kind") (CVal.int 22))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "op") (CVal.int 6)) (evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "right") "kind") (CVal.int 28))) s_2.1) (evalUnOp .not s_3.1))).truthy = true → (callCFuncRet c_Python_ast_preprocess_c_fold_binop_L371_fn [(CVal.ptr o_node), a_arena, (CVal.ptr o_state)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_TYPE" [(fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "left") "v") "Constant") "value")] h; let s_2 := defaultCEnv "PyType_HasFeature" [s_1.1, (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "has_starred" [(fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "right") "v") "Tuple") "elts")] s_2.2; (((h.fields o_state "syntax_check_only")).truthy = false → ((evalBinOp .ne (fieldVal h (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "left") "kind") (CVal.int 22))).truthy = false → ((evalBinOp .and (evalBinOp .and (evalBinOp .and (evalBinOp .eq (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "op") (CVal.int 6)) (evalBinOp .eq (fieldVal h (fieldVal h (fieldVal h (h.fields o_node "v") "BinOp") "right") "kind") (CVal.int 28))) s_2.1) (evalUnOp .not s_3.1))).truthy = false → (callCFuncRet c_Python_ast_preprocess_c_fold_binop_L371_fn [(CVal.ptr o_node), a_arena, (CVal.ptr o_state)] h = (CVal.int 1))))

theorem c_Python_ast_preprocess_c_fold_binop_L371_thm : c_Python_ast_preprocess_c_fold_binop_L371_spec := by unfold c_Python_ast_preprocess_c_fold_binop_L371_spec c_Python_ast_preprocess_c_fold_binop_L371_fn; c_wp_loop

/-- Mirror of `Python/ast_preprocess.c:428-439` (`stmt_seq_remove_item`). -/
def c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_fn (fuel : Nat) : CFunc :=
  { name := "stmt_seq_remove_item"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 428
    lineEnd := 439
    params := ["stmts", "idx"]
    body := (.seq (.ifElse (.binop .ge (.var "idx") (.ite (.binop .eq (.var "stmts") (.int 0)) (.int 0) (.field (.var "stmts") "size"))) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.var "idx")) (.whileLoop fuel (.binop .lt (.var "i") (.binop .sub (.ite (.binop .eq (.var "stmts") (.int 0)) (.int 0) (.field (.var "stmts") "size")) (.int 1))) (.seq (.seq (.assignLocal "st" (.index (.field (.var "stmts") "typed_elements") (.binop .add (.var "i") (.int 1)))) (.exprStmt (.var "st"))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "stmts") "size" (.binop .sub (.field (.var "stmts") "size") (.int 1))) (.ret (.int 1))))) }

def c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_stmts : Nat) (a_idx : CVal),
    (((evalBinOp .ge a_idx (if ((evalBinOp .eq (CVal.ptr o_stmts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_stmts "size"), h)).1)).truthy = true → (callCFuncRet (c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_fn (fuel + 2)) [(CVal.ptr o_stmts), a_idx] h = (CVal.int 0))) ∧
    (((evalBinOp .ge a_idx (if ((evalBinOp .eq (CVal.ptr o_stmts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_stmts "size"), h)).1)).truthy = false → ((evalBinOp .lt a_idx (evalBinOp .sub (if ((evalBinOp .eq (CVal.ptr o_stmts) (CVal.int 0))).truthy then ((CVal.int 0), (if ((evalBinOp .eq (CVal.ptr o_stmts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_stmts "size"), h)).2) else (((if ((evalBinOp .eq (CVal.ptr o_stmts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_stmts "size"), h)).2.fields o_stmts "size"), (if ((evalBinOp .eq (CVal.ptr o_stmts) (CVal.int 0))).truthy then ((CVal.int 0), h) else ((h.fields o_stmts "size"), h)).2)).1 (CVal.int 1)))).truthy = false → ((∀ f' : String, f' ≠ "size" → (callCFuncHeap (c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_fn (fuel + 2)) [(CVal.ptr o_stmts), a_idx] h).fields o_stmts f' = h.fields o_stmts f') ∧ callCFuncRet (c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_fn (fuel + 2)) [(CVal.ptr o_stmts), a_idx] h = (CVal.int 1)))

theorem c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_thm : c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_spec := by unfold c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_spec c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_fn; c_wp_loop

/-- Mirror of `Python/ast_preprocess.c:975-996` (`_PyAST_Preprocess`). -/
def c_Python_ast_preprocess_c__PyAST_Preprocess_L975_fn : CFunc :=
  { name := "_PyAST_Preprocess"
    pyFile := "Python/ast_preprocess.c"
    lineStart := 975
    lineEnd := 996
    params := ["mod", "arena", "filename", "optimize", "ff_features", "syntax_check_only", "enable_warnings", "module"]
    body := (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "state")), (.int 0), (.opaque "sizeof__PyASTPreprocessState" [])])) (.seq (.assignField (.var "state") "filename" (.var "filename")) (.seq (.assignField (.var "state") "module" (.var "module")) (.seq (.assignField (.var "state") "optimize" (.var "optimize")) (.seq (.assignField (.var "state") "ff_features" (.var "ff_features")) (.seq (.assignField (.var "state") "syntax_check_only" (.var "syntax_check_only")) (.seq (.assignField (.var "state") "enable_warnings" (.var "enable_warnings")) (.seq (.ifElse (.binop .lt (.call "_Py_CArray_Init" [(.unop .addr (.field (.var "state") "cf_finally")), (.opaque "sizeof_ControlFlowInFinallyContext" []), (.int 20)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "ret" "astfold_mod" [(.var "mod"), (.var "arena"), (.unop .addr (.var "state"))]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.var "ret") (.call "PyErr_Occurred" []))])) (.seq (.exprStmt (.call "_Py_CArray_Fini" [(.unop .addr (.field (.var "state") "cf_finally"))])) (.ret (.var "ret"))))))))))))) }

def c_Python_ast_preprocess_c__PyAST_Preprocess_L975_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal) (a_arena : CVal) (a_filename : CVal) (a_optimize : CVal) (a_ff_features : CVal) (a_syntax_check_only : CVal) (a_enable_warnings : CVal) (a_module : CVal),
    (let s_1 := defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof__PyASTPreprocessState" [])] h; let s_2 := defaultCEnv "_Py_CArray_Init" [(evalUnOp .addr (fieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 CVal.null "filename" a_filename) CVal.null "module" a_module) CVal.null "optimize" a_optimize) CVal.null "ff_features" a_ff_features) CVal.null "syntax_check_only" a_syntax_check_only) CVal.null "enable_warnings" a_enable_warnings) CVal.null "cf_finally")), (CVal.opaque "sizeof_ControlFlowInFinallyContext" []), (CVal.int 20)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 CVal.null "filename" a_filename) CVal.null "module" a_module) CVal.null "optimize" a_optimize) CVal.null "ff_features" a_ff_features) CVal.null "syntax_check_only" a_syntax_check_only) CVal.null "enable_warnings" a_enable_warnings); (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_ast_preprocess_c__PyAST_Preprocess_L975_fn [a_mod, a_arena, a_filename, a_optimize, a_ff_features, a_syntax_check_only, a_enable_warnings, a_module] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof__PyASTPreprocessState" [])] h; let s_2 := defaultCEnv "_Py_CArray_Init" [(evalUnOp .addr (fieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 CVal.null "filename" a_filename) CVal.null "module" a_module) CVal.null "optimize" a_optimize) CVal.null "ff_features" a_ff_features) CVal.null "syntax_check_only" a_syntax_check_only) CVal.null "enable_warnings" a_enable_warnings) CVal.null "cf_finally")), (CVal.opaque "sizeof_ControlFlowInFinallyContext" []), (CVal.int 20)] (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal (setFieldVal s_1.2 CVal.null "filename" a_filename) CVal.null "module" a_module) CVal.null "optimize" a_optimize) CVal.null "ff_features" a_ff_features) CVal.null "syntax_check_only" a_syntax_check_only) CVal.null "enable_warnings" a_enable_warnings); let s_3 := defaultCEnv "astfold_mod" [a_mod, a_arena, (evalUnOp .addr CVal.null)] s_2.2; (((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_ast_preprocess_c__PyAST_Preprocess_L975_fn [a_mod, a_arena, a_filename, a_optimize, a_ff_features, a_syntax_check_only, a_enable_warnings, a_module] h = s_3.1)))

theorem c_Python_ast_preprocess_c__PyAST_Preprocess_L975_thm : c_Python_ast_preprocess_c__PyAST_Preprocess_L975_spec := by unfold c_Python_ast_preprocess_c__PyAST_Preprocess_L975_spec c_Python_ast_preprocess_c__PyAST_Preprocess_L975_fn; c_wp_loop

/-- Mirror of `Python/instruction_sequence.c:37-55` (`instr_sequence_next_inst`). -/
def c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_fn : CFunc :=
  { name := "instr_sequence_next_inst"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 37
    lineEnd := 55
    params := ["seq"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .ne (.field (.var "seq") "s_instrs") (.int 0)) (.binop .eq (.field (.var "seq") "s_used") (.int 0)))])) (.seq (.assignLocal "array" (.opaque "init_list" [(.field (.var "seq") "s_instrs"), (.field (.var "seq") "s_allocated"), (.opaque "sizeof_instruction" []), (.int 100)])) (.seq (.ifElse (.binop .eq (.call "_Py_CArray_EnsureCapacity" [(.unop .addr (.var "array")), (.binop .add (.field (.var "seq") "s_used") (.int 1))]) (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "seq") "s_instrs" (.field (.var "array") "array")) (.seq (.assignField (.var "seq") "s_allocated" (.field (.var "array") "allocated_entries")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ge (.field (.var "seq") "s_allocated") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "seq") "s_used") (.field (.var "seq") "s_allocated"))])) (.ret (.binop .add (.field (.var "seq") "s_used") (.int 1)))))))))) }

def c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_spec : Prop :=
  ∀ (h : CHeap) (o_seq : Nat),
    (let s_1 := defaultCEnv "_Py_CArray_EnsureCapacity" [(evalUnOp .addr (CVal.opaque "init_list" [(h.fields o_seq "s_instrs"), (h.fields o_seq "s_allocated"), (CVal.opaque "sizeof_instruction" []), (CVal.int 100)])), (evalBinOp .add (h.fields o_seq "s_used") (CVal.int 1))] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_fn [(CVal.ptr o_seq)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_Py_CArray_EnsureCapacity" [(evalUnOp .addr (CVal.opaque "init_list" [(h.fields o_seq "s_instrs"), (h.fields o_seq "s_allocated"), (CVal.opaque "sizeof_instruction" []), (CVal.int 100)])), (evalBinOp .add (h.fields o_seq "s_used") (CVal.int 1))] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((callCFuncHeap c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_fn [(CVal.ptr o_seq)] h).fields o_seq "s_instrs" = (fieldVal s_1.2 (CVal.opaque "init_list" [(h.fields o_seq "s_instrs"), (h.fields o_seq "s_allocated"), (CVal.opaque "sizeof_instruction" []), (CVal.int 100)]) "array") ∧ (callCFuncHeap c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_fn [(CVal.ptr o_seq)] h).fields o_seq "s_allocated" = (fieldVal (s_1.2.setField o_seq "s_instrs" (fieldVal s_1.2 (CVal.opaque "init_list" [(h.fields o_seq "s_instrs"), (h.fields o_seq "s_allocated"), (CVal.opaque "sizeof_instruction" []), (CVal.int 100)]) "array")) (CVal.opaque "init_list" [(h.fields o_seq "s_instrs"), (h.fields o_seq "s_allocated"), (CVal.opaque "sizeof_instruction" []), (CVal.int 100)]) "allocated_entries") ∧ (∀ f' : String, f' ≠ "s_allocated" → f' ≠ "s_instrs" → (callCFuncHeap c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_fn [(CVal.ptr o_seq)] h).fields o_seq f' = h.fields o_seq f') ∧ callCFuncRet c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_fn [(CVal.ptr o_seq)] h = (evalBinOp .add (((s_1.2.setField o_seq "s_instrs" (fieldVal s_1.2 (CVal.opaque "init_list" [(h.fields o_seq "s_instrs"), (h.fields o_seq "s_allocated"), (CVal.opaque "sizeof_instruction" []), (CVal.int 100)]) "array")).setField o_seq "s_allocated" (fieldVal (s_1.2.setField o_seq "s_instrs" (fieldVal s_1.2 (CVal.opaque "init_list" [(h.fields o_seq "s_instrs"), (h.fields o_seq "s_allocated"), (CVal.opaque "sizeof_instruction" []), (CVal.int 100)]) "array")) (CVal.opaque "init_list" [(h.fields o_seq "s_instrs"), (h.fields o_seq "s_allocated"), (CVal.opaque "sizeof_instruction" []), (CVal.int 100)]) "allocated_entries")).fields o_seq "s_used") (CVal.int 1)))))

theorem c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_thm : c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_spec := by unfold c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_spec c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_fn; c_wp_loop

/-- Mirror of `Modules/blake2module.c:335-355` (`type_to_impl`). -/
def c_Modules_blake2module_c_type_to_impl_L335_fn : CFunc :=
  { name := "type_to_impl"
    pyFile := "Modules/blake2module.c"
    lineStart := 335
    lineEnd := 355
    params := ["type"]
    body := (.seq (.callAssign "st" "blake2_get_state_from_type" [(.var "type")]) (.seq (.ifElse (.unop .not (.call "strcmp" [(.field (.var "type") "tp_name"), (.field (.var "blake2b_type_spec") "name")])) (.ret (.ite (.field (.var "st") "can_run_simd256") (.int 3) (.int 1))) (.ifElse (.unop .not (.call "strcmp" [(.field (.var "type") "tp_name"), (.field (.var "blake2s_type_spec") "name")])) (.ret (.ite (.field (.var "st") "can_run_simd128") (.int 2) (.int 0))) .nop)) (.exprStmt (.call "__builtin_unreachable" [])))) }

def c_Modules_blake2module_c_type_to_impl_L335_spec : Prop :=
  ∀ (h : CHeap) (o_type : Nat),
    (let s_1 := defaultCEnv "blake2_get_state_from_type" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "strcmp" [(s_1.2.fields o_type "tp_name"), (fieldVal s_1.2 CVal.null "name")] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules_blake2module_c_type_to_impl_L335_fn [(CVal.ptr o_type)] h = (if ((fieldVal s_2.2 s_1.1 "can_run_simd256")).truthy then ((CVal.int 3), s_2.2) else ((CVal.int 1), s_2.2)).1))) ∧
    (let s_1 := defaultCEnv "blake2_get_state_from_type" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "strcmp" [(s_1.2.fields o_type "tp_name"), (fieldVal s_1.2 CVal.null "name")] s_1.2; let s_3 := defaultCEnv "strcmp" [(s_2.2.fields o_type "tp_name"), (fieldVal s_2.2 CVal.null "name")] s_2.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Modules_blake2module_c_type_to_impl_L335_fn [(CVal.ptr o_type)] h = (if ((fieldVal s_3.2 s_1.1 "can_run_simd128")).truthy then ((CVal.int 2), s_3.2) else ((CVal.int 0), s_3.2)).1))) ∧
    (let s_1 := defaultCEnv "blake2_get_state_from_type" [(CVal.ptr o_type)] h; let s_2 := defaultCEnv "strcmp" [(s_1.2.fields o_type "tp_name"), (fieldVal s_1.2 CVal.null "name")] s_1.2; let s_3 := defaultCEnv "strcmp" [(s_2.2.fields o_type "tp_name"), (fieldVal s_2.2 CVal.null "name")] s_2.2; let s_4 := defaultCEnv "__builtin_unreachable" [] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalUnOp .not s_3.1)).truthy = false → ((callCFuncHeap c_Modules_blake2module_c_type_to_impl_L335_fn [(CVal.ptr o_type)] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules_blake2module_c_type_to_impl_L335_fn [(CVal.ptr o_type)] h).exc = (s_4.2).exc)))

theorem c_Modules_blake2module_c_type_to_impl_L335_thm : c_Modules_blake2module_c_type_to_impl_L335_spec := by unfold c_Modules_blake2module_c_type_to_impl_L335_spec c_Modules_blake2module_c_type_to_impl_L335_fn; c_wp_loop

/-- Mirror of `Modules/blake2module.c:388-421` (`new_Blake2Object`). -/
def c_Modules_blake2module_c_new_Blake2Object_L388_fn : CFunc :=
  { name := "new_Blake2Object"
    pyFile := "Modules/blake2module.c"
    lineStart := 388
    lineEnd := 421
    params := ["type"]
    body := (.seq (.callAssign "self" "_PyObject_GC_New" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "mutex" (.opaque "compound_lit" [])) (.seq (.assignField (.var "self") "impl" (.call "type_to_impl" [(.var "type")])) (.seq (.switch (.field (.var "self") "impl") [(3, (.assignField (.field (.var "self") "") "blake2b_256_state" (.int 0))), (2, (.assignField (.field (.var "self") "") "blake2s_128_state" (.int 0))), (1, (.assignField (.field (.var "self") "") "blake2b_state" (.int 0))), (0, (.assignField (.field (.var "self") "") "blake2s_state" (.int 0)))] (.exprStmt (.call "__builtin_unreachable" []))) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "self")])) (.ret (.var "self")))))))) }

def c_Modules_blake2module_c_new_Blake2Object_L388_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c_new_Blake2Object_L388_fn [a_type] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; let s_2 := defaultCEnv "type_to_impl" [a_type] (setFieldVal s_1.2 s_1.1 "mutex" (CVal.opaque "compound_lit" [])); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (fieldVal (setFieldVal s_2.2 s_1.1 "impl" s_2.1) s_1.1 "impl") = CVal.int 3 → (callCFuncRet c_Modules_blake2module_c_new_Blake2Object_L388_fn [a_type] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; let s_2 := defaultCEnv "type_to_impl" [a_type] (setFieldVal s_1.2 s_1.1 "mutex" (CVal.opaque "compound_lit" [])); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (fieldVal (setFieldVal s_2.2 s_1.1 "impl" s_2.1) s_1.1 "impl") = CVal.int 2 → (callCFuncRet c_Modules_blake2module_c_new_Blake2Object_L388_fn [a_type] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; let s_2 := defaultCEnv "type_to_impl" [a_type] (setFieldVal s_1.2 s_1.1 "mutex" (CVal.opaque "compound_lit" [])); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (fieldVal (setFieldVal s_2.2 s_1.1 "impl" s_2.1) s_1.1 "impl") = CVal.int 1 → (callCFuncRet c_Modules_blake2module_c_new_Blake2Object_L388_fn [a_type] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; let s_2 := defaultCEnv "type_to_impl" [a_type] (setFieldVal s_1.2 s_1.1 "mutex" (CVal.opaque "compound_lit" [])); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (fieldVal (setFieldVal s_2.2 s_1.1 "impl" s_2.1) s_1.1 "impl") = CVal.int 0 → (callCFuncRet c_Modules_blake2module_c_new_Blake2Object_L388_fn [a_type] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [a_type] h; let s_2 := defaultCEnv "type_to_impl" [a_type] (setFieldVal s_1.2 s_1.1 "mutex" (CVal.opaque "compound_lit" [])); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (∀ k ∈ [3, 2, 1, 0], (fieldVal (setFieldVal s_2.2 s_1.1 "impl" s_2.1) s_1.1 "impl") ≠ CVal.int k) → (callCFuncRet c_Modules_blake2module_c_new_Blake2Object_L388_fn [a_type] h = s_1.1)))

theorem c_Modules_blake2module_c_new_Blake2Object_L388_thm : c_Modules_blake2module_c_new_Blake2Object_L388_spec := by unfold c_Modules_blake2module_c_new_Blake2Object_L388_spec c_Modules_blake2module_c_new_Blake2Object_L388_fn; c_wp_loop

/-- Mirror of `Modules/blake2module.c:830-841` (`_blake2_blake2b_update_impl`). -/
def c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_fn : CFunc :=
  { name := "_blake2_blake2b_update_impl"
    pyFile := "Modules/blake2module.c"
    lineStart := 830
    lineEnd := 841
    params := ["self", "data"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "data"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "blake2_update_unlocked" [(.var "self"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))))) (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "mutex"))])) (.seq (.exprStmt (.call "blake2_update_unlocked" [(.var "self"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "mutex"))]))))) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) (.ret (.unop .addr (.opaque "Py_None" [])))))) }

def c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_data : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_data, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_fn [(CVal.ptr o_self), a_data] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_data, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = true → (callCFuncRet c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_fn [(CVal.ptr o_self), a_data] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_get_buffer_view" [a_data, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (fieldVal s_1.2 CVal.null "len") (CVal.int 2048))).truthy = false → (callCFuncRet c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_fn [(CVal.ptr o_self), a_data] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_thm : c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_spec := by unfold c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_spec c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_fn; c_wp_loop

/-- Mirror of `Modules/blake2module.c:966-1003` (`py_blake2_clear`). -/
def c_Modules_blake2module_c_py_blake2_clear_L966_fn : CFunc :=
  { name := "py_blake2_clear"
    pyFile := "Modules/blake2module.c"
    lineStart := 966
    lineEnd := 1003
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.switch (.field (.var "self") "impl") [(3, (.ifElse (.binop .ne (.field (.field (.var "self") "") "blake2b_256_state") (.int 0)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_Blake2b_Simd256_free" [(.field (.field (.var "self") "") "blake2b_256_state")])) (.assignField (.field (.var "self") "") "blake2b_256_state" (.int 0))) .nop)), (2, (.ifElse (.binop .ne (.field (.field (.var "self") "") "blake2s_128_state") (.int 0)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_Blake2s_Simd128_free" [(.field (.field (.var "self") "") "blake2s_128_state")])) (.assignField (.field (.var "self") "") "blake2s_128_state" (.int 0))) .nop)), (1, (.ifElse (.binop .ne (.field (.field (.var "self") "") "blake2b_state") (.int 0)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_Blake2b_free" [(.field (.field (.var "self") "") "blake2b_state")])) (.assignField (.field (.var "self") "") "blake2b_state" (.int 0))) .nop)), (0, (.ifElse (.binop .ne (.field (.field (.var "self") "") "blake2s_state") (.int 0)) (.seq (.exprStmt (.call "_Py_LibHacl_Hacl_Hash_Blake2s_free" [(.field (.field (.var "self") "") "blake2s_state")])) (.assignField (.field (.var "self") "") "blake2s_state" (.int 0))) .nop))] (.exprStmt (.call "__builtin_unreachable" []))) (.ret (.int 0)))) }

def c_Modules_blake2module_c_py_blake2_clear_L966_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    ((h.fields o_op "impl") = CVal.int 3 → ((evalBinOp .ne (fieldVal h (h.fields o_op "") "blake2b_256_state") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c_py_blake2_clear_L966_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    ((h.fields o_op "impl") = CVal.int 3 → ((evalBinOp .ne (fieldVal h (h.fields o_op "") "blake2b_256_state") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_blake2module_c_py_blake2_clear_L966_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    ((h.fields o_op "impl") = CVal.int 2 → ((evalBinOp .ne (fieldVal h (h.fields o_op "") "blake2s_128_state") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c_py_blake2_clear_L966_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    ((h.fields o_op "impl") = CVal.int 2 → ((evalBinOp .ne (fieldVal h (h.fields o_op "") "blake2s_128_state") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_blake2module_c_py_blake2_clear_L966_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    ((h.fields o_op "impl") = CVal.int 1 → ((evalBinOp .ne (fieldVal h (h.fields o_op "") "blake2b_state") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c_py_blake2_clear_L966_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    ((h.fields o_op "impl") = CVal.int 1 → ((evalBinOp .ne (fieldVal h (h.fields o_op "") "blake2b_state") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_blake2module_c_py_blake2_clear_L966_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    ((h.fields o_op "impl") = CVal.int 0 → ((evalBinOp .ne (fieldVal h (h.fields o_op "") "blake2s_state") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_blake2module_c_py_blake2_clear_L966_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    ((h.fields o_op "impl") = CVal.int 0 → ((evalBinOp .ne (fieldVal h (h.fields o_op "") "blake2s_state") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_blake2module_c_py_blake2_clear_L966_fn [(CVal.ptr o_op)] h = (CVal.int 0))) ∧
    ((∀ k ∈ [3, 2, 1, 0], (h.fields o_op "impl") ≠ CVal.int k) → (callCFuncRet c_Modules_blake2module_c_py_blake2_clear_L966_fn [(CVal.ptr o_op)] h = (CVal.int 0)))

theorem c_Modules_blake2module_c_py_blake2_clear_L966_thm : c_Modules_blake2module_c_py_blake2_clear_L966_spec := by unfold c_Modules_blake2module_c_py_blake2_clear_L966_spec c_Modules_blake2module_c_py_blake2_clear_L966_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/blob.c:68-81` (`check_blob`). -/
def c_Modules__sqlite_blob_c_check_blob_L68_fn : CFunc :=
  { name := "check_blob"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 68
    lineEnd := 81
    params := ["self"]
    body := (.seq (.ifElse (.binop .or (.unop .not (.call "pysqlite_check_connection" [(.field (.var "self") "connection")])) (.unop .not (.call "pysqlite_check_thread" [(.field (.var "self") "connection")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.field (.var "self") "blob") (.int 0)) (.seq (.assignLocal "state" (.field (.field (.var "self") "connection") "state")) (.seq (.exprStmt (.call "PyErr_SetString" [(.field (.var "state") "ProgrammingError"), (.str "Cannot operate on a closed blob.")])) (.ret (.int 0)))) .nop) (.ret (.int 1)))) }

def c_Modules__sqlite_blob_c_check_blob_L68_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "pysqlite_check_connection" [(h.fields o_self "connection")] h; let s_2 := defaultCEnv "pysqlite_check_thread" [(s_1.2.fields o_self "connection")] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = true → (callCFuncRet c_Modules__sqlite_blob_c_check_blob_L68_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_connection" [(h.fields o_self "connection")] h; let s_2 := defaultCEnv "pysqlite_check_thread" [(s_1.2.fields o_self "connection")] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_self "blob") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__sqlite_blob_c_check_blob_L68_fn [(CVal.ptr o_self)] h).exc.isSome = true ∧ callCFuncRet c_Modules__sqlite_blob_c_check_blob_L68_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_check_connection" [(h.fields o_self "connection")] h; let s_2 := defaultCEnv "pysqlite_check_thread" [(s_1.2.fields o_self "connection")] s_1.2; (((evalBinOp .or (evalUnOp .not s_1.1) (evalUnOp .not s_2.1))).truthy = false → ((evalBinOp .eq (s_2.2.fields o_self "blob") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_blob_c_check_blob_L68_fn [(CVal.ptr o_self)] h = (CVal.int 1))))

theorem c_Modules__sqlite_blob_c_check_blob_L68_thm : c_Modules__sqlite_blob_c_check_blob_L68_spec := by unfold c_Modules__sqlite_blob_c_check_blob_L68_spec c_Modules__sqlite_blob_c_check_blob_L68_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/blob.c:104-115` (`pysqlite_close_all_blobs`). -/
def c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_fn (fuel : Nat) : CFunc :=
  { name := "pysqlite_close_all_blobs"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 104
    lineEnd := 115
    params := ["self"]
    body := (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "PyList_GET_SIZE" [(.field (.var "self") "blobs")])) (.seq (.seq (.assignLocal "weakref" (.index (.field (.field (.var "self") "blobs") "ob_item") (.var "i"))) (.seq (.ifElse (.unop .not (.call "PyWeakref_GetRef" [(.var "weakref"), (.unop .addr (.var "blob"))])) .nop .nop) (.seq (.exprStmt (.call "close_blob" [(.var "blob")])) (.exprStmt (.call "Py_DECREF" [(.var "blob")]))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) }

def c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "PyList_GET_SIZE" [(h.fields o_self "blobs")] h; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → ((callCFuncHeap (c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_fn (fuel + 2)) [(CVal.ptr o_self)] h).fields = (s_1.2).fields ∧ (callCFuncHeap (c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_fn (fuel + 2)) [(CVal.ptr o_self)] h).exc = (s_1.2).exc))) ∧
    (let s_1 := defaultCEnv "PyList_GET_SIZE" [(h.fields o_self "blobs")] h; let s_2 := defaultCEnv "PyWeakref_GetRef" [(indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "blobs") "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "close_blob" [CVal.null] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyList_GET_SIZE" [(s_4.2.fields o_self "blobs")] s_4.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_5.1)).truthy = false → ((callCFuncHeap (c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_fn (fuel + 2)) [(CVal.ptr o_self)] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_fn (fuel + 2)) [(CVal.ptr o_self)] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "PyList_GET_SIZE" [(h.fields o_self "blobs")] h; let s_2 := defaultCEnv "PyWeakref_GetRef" [(indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "blobs") "ob_item") (CVal.int 0)), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "close_blob" [CVal.null] s_2.2; let s_4 := defaultCEnv "Py_DECREF" [CVal.null] s_3.2; let s_5 := defaultCEnv "PyList_GET_SIZE" [(s_4.2.fields o_self "blobs")] s_4.2; (((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_5.1)).truthy = false → ((callCFuncHeap (c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_fn (fuel + 2)) [(CVal.ptr o_self)] h).fields = (s_5.2).fields ∧ (callCFuncHeap (c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_fn (fuel + 2)) [(CVal.ptr o_self)] h).exc = (s_5.2).exc)))

theorem c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_thm : c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_spec := by unfold c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_spec c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/blob.c:442-481` (`subscript_slice`). -/
def c_Modules__sqlite_blob_c_subscript_slice_L442_fn (fuel : Nat) : CFunc :=
  { name := "subscript_slice"
    pyFile := "Modules/_sqlite/blob.c"
    lineStart := 442
    lineEnd := 481
    params := ["self", "item"]
    body := (.seq (.ifElse (.binop .lt (.call "get_slice_info" [(.var "self"), (.var "item"), (.unop .addr (.var "start")), (.unop .addr (.var "stop")), (.unop .addr (.var "step")), (.unop .addr (.var "len"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "len") (.int 0)) (.ret (.call "PyBytes_FromStringAndSize" [(.int 0), (.int 0)])) .nop) (.seq (.ifElse (.binop .lt (.var "step") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "Blob doesn't support slices with a negative step")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "step") (.int 1)) (.ret (.call "read_multiple" [(.var "self"), (.var "len"), (.var "start")])) .nop) (.seq (.callAssign "blob" "read_multiple" [(.var "self"), (.binop .sub (.var "stop") (.var "start")), (.var "start")]) (.seq (.ifElse (.binop .eq (.var "blob") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "writer" "PyBytesWriter_Create" [(.var "len")]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "blob")])) (.ret (.int 0))) .nop) (.seq (.callAssign "res_buf" "PyBytesWriter_GetData" [(.var "writer")]) (.seq (.callAssign "blob_buf" "PyBytes_AS_STRING" [(.var "blob")]) (.seq (.seq (.seq (.assignLocal "i" (.int 0)) (.assignLocal "j" (.int 0))) (.whileLoop fuel (.binop .lt (.var "i") (.var "len")) (.seq (.assignIndex (.var "res_buf") (.var "i") (.index (.var "blob_buf") (.var "j"))) (.exprStmt (.opaque "CompoundAssignOperator" []))))) (.seq (.exprStmt (.call "Py_DECREF" [(.var "blob")])) (.ret (.call "PyBytesWriter_Finish" [(.var "writer")])))))))))))))) }

def c_Modules__sqlite_blob_c_subscript_slice_L442_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_self : CVal) (a_item : CVal),
    (let s_1 := defaultCEnv "get_slice_info" [a_self, a_item, (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__sqlite_blob_c_subscript_slice_L442_fn (fuel + 2)) [a_self, a_item] h = (CVal.int 0))))

theorem c_Modules__sqlite_blob_c_subscript_slice_L442_thm : c_Modules__sqlite_blob_c_subscript_slice_L442_spec := by unfold c_Modules__sqlite_blob_c_subscript_slice_L442_spec c_Modules__sqlite_blob_c_subscript_slice_L442_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/code_objects.c:319-337` (`make_frame_info`). -/
def c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_fn : CFunc :=
  { name := "make_frame_info"
    pyFile := "Modules/_remote_debugging/code_objects.c"
    lineStart := 319
    lineEnd := 337
    params := ["unwinder", "file", "location", "func", "opcode"]
    body := (.seq (.callAssign "state" "RemoteDebugging_GetStateFromObject" [(.var "unwinder")]) (.seq (.callAssign "info" "PyStructSequence_New" [(.field (.var "state") "FrameInfo_Type")]) (.seq (.ifElse (.binop .eq (.var "info") (.int 0)) (.seq (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .and (.field (.var "unwinder") "debug") (.unop .not (.call "_Py_RemoteDebug_IsFatalReadError" []))) (.ifElse (.unop .not (.call "_Py_RemoteDebug_IsFatalReadError" [])) (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_PyErr_Format" [(.var "tstate"), (.var "PyExc_MemoryError"), (.str "Failed to create FrameInfo")])) (.exprStmt (.call "_PyErr_FormatFromCause" [(.var "PyExc_MemoryError"), (.str "Failed to create FrameInfo")])))) .nop) .nop)) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "Py_INCREF" [(.var "file")])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "location")])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "func")])) (.seq (.exprStmt (.call "Py_INCREF" [(.var "opcode")])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "info"), (.int 0), (.var "file")])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "info"), (.int 1), (.var "location")])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "info"), (.int 2), (.var "func")])) (.seq (.exprStmt (.call "PyStructSequence_SetItem" [(.var "info"), (.int 3), (.var "opcode")])) (.ret (.var "info"))))))))))))) }

def c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_spec : Prop :=
  ∀ (h : CHeap) (o_unwinder : Nat) (a_file : CVal) (a_location : CVal) (a_func : CVal) (a_opcode : CVal),
    (let s_1 := defaultCEnv "RemoteDebugging_GetStateFromObject" [(CVal.ptr o_unwinder)] h; let s_2 := defaultCEnv "PyStructSequence_New" [(fieldVal s_1.2 s_1.1 "FrameInfo_Type")] s_1.2; let s_3 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_2.2; let s_4 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_3.2; let s_5 := defaultCEnv "_PyThreadState_GET" [] s_4.2; let s_6 := defaultCEnv "_PyErr_Occurred" [s_5.1] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (s_2.2.fields o_unwinder "debug") (evalUnOp .not s_3.1))).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → ((evalUnOp .not s_6.1)).truthy = true → (callCFuncRet c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_fn [(CVal.ptr o_unwinder), a_file, a_location, a_func, a_opcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "RemoteDebugging_GetStateFromObject" [(CVal.ptr o_unwinder)] h; let s_2 := defaultCEnv "PyStructSequence_New" [(fieldVal s_1.2 s_1.1 "FrameInfo_Type")] s_1.2; let s_3 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_2.2; let s_4 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_3.2; let s_5 := defaultCEnv "_PyThreadState_GET" [] s_4.2; let s_6 := defaultCEnv "_PyErr_Occurred" [s_5.1] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (s_2.2.fields o_unwinder "debug") (evalUnOp .not s_3.1))).truthy = true → ((evalUnOp .not s_4.1)).truthy = true → ((evalUnOp .not s_6.1)).truthy = false → (callCFuncRet c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_fn [(CVal.ptr o_unwinder), a_file, a_location, a_func, a_opcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "RemoteDebugging_GetStateFromObject" [(CVal.ptr o_unwinder)] h; let s_2 := defaultCEnv "PyStructSequence_New" [(fieldVal s_1.2 s_1.1 "FrameInfo_Type")] s_1.2; let s_3 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_2.2; let s_4 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (s_2.2.fields o_unwinder "debug") (evalUnOp .not s_3.1))).truthy = true → ((evalUnOp .not s_4.1)).truthy = false → (callCFuncRet c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_fn [(CVal.ptr o_unwinder), a_file, a_location, a_func, a_opcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "RemoteDebugging_GetStateFromObject" [(CVal.ptr o_unwinder)] h; let s_2 := defaultCEnv "PyStructSequence_New" [(fieldVal s_1.2 s_1.1 "FrameInfo_Type")] s_1.2; let s_3 := defaultCEnv "_Py_RemoteDebug_IsFatalReadError" [] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .and (s_2.2.fields o_unwinder "debug") (evalUnOp .not s_3.1))).truthy = false → (callCFuncRet c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_fn [(CVal.ptr o_unwinder), a_file, a_location, a_func, a_opcode] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "RemoteDebugging_GetStateFromObject" [(CVal.ptr o_unwinder)] h; let s_2 := defaultCEnv "PyStructSequence_New" [(fieldVal s_1.2 s_1.1 "FrameInfo_Type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_fn [(CVal.ptr o_unwinder), a_file, a_location, a_func, a_opcode] h = s_2.1)))

theorem c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_thm : c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_spec := by unfold c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_spec c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/frames.c:142-160` (`find_frame_in_chunks`). -/
def c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_fn (fuel : Nat) : CFunc :=
  { name := "find_frame_in_chunks"
    pyFile := "Modules/_remote_debugging/frames.c"
    lineStart := 142
    lineEnd := 160
    params := ["chunks", "remote_ptr"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "chunks") "count")) (.seq (.seq (.ifElse (.binop .le (.field (.index (.field (.var "chunks") "chunks") (.var "i")) "size") (.opaque "OffsetOfExpr" [])) .nop .nop) (.seq (.assignLocal "base" (.binop .add (.field (.index (.field (.var "chunks") "chunks") (.var "i")) "remote_addr") (.opaque "OffsetOfExpr" []))) (.seq (.assignLocal "payload" (.binop .sub (.field (.index (.field (.var "chunks") "chunks") (.var "i")) "size") (.opaque "OffsetOfExpr" []))) (.ifElse (.binop .and (.binop .and (.binop .ge (.var "payload") (.opaque "sizeof__PyInterpreterFrame" [])) (.binop .ge (.var "remote_ptr") (.var "base"))) (.binop .le (.var "remote_ptr") (.binop .sub (.binop .add (.var "base") (.var "payload")) (.opaque "sizeof__PyInterpreterFrame" [])))) (.ret (.binop .add (.field (.index (.field (.var "chunks") "chunks") (.var "i")) "local_copy") (.binop .sub (.var "remote_ptr") (.field (.index (.field (.var "chunks") "chunks") (.var "i")) "remote_addr")))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_chunks : Nat) (a_remote_ptr : CVal),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_chunks "count"))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_fn (fuel + 2)) [(CVal.ptr o_chunks), a_remote_ptr] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_thm : c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_spec := by unfold c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_spec c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_fn; c_wp_loop

/-- Mirror of `Modules/_remote_debugging/frames.c:452-505` (`clear_last_profiled_frames`). -/
def c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_fn (fuel : Nat) : CFunc :=
  { name := "clear_last_profiled_frames"
    pyFile := "Modules/_remote_debugging/frames.c"
    lineStart := 452
    lineEnd := 505
    params := ["unwinder"]
    body := (.seq (.assignLocal "current_interp" (.field (.var "unwinder") "interpreter_addr")) (.seq (.assignLocal "MAX_INTERPRETERS" (.int 256)) (.seq (.assignLocal "interp_count" (.int 0)) (.seq (.whileLoop fuel (.binop .and (.binop .ne (.var "current_interp") (.int 0)) (.binop .lt (.var "interp_count") (.var "MAX_INTERPRETERS"))) (.seq (.assignLocal "interp_count" (.binop .add (.var "interp_count") (.int 1))) (.seq (.ifElse (.binop .lt (.call "_Py_RemoteDebug_PagedReadRemoteMemory" [(.unop .addr (.field (.var "unwinder") "handle")), (.binop .add (.var "current_interp") (.field (.field (.field (.var "unwinder") "debug_offsets") "interpreter_state") "threads_head")), (.opaque "sizeof_void__" []), (.unop .addr (.var "tstate_addr"))]) (.int 0)) (.seq (.exprStmt (.call "PyErr_Clear" [])) (.ret (.int 0))) .nop) (.seq (.assignLocal "MAX_THREADS_PER_INTERP" (.int 8192)) (.seq (.assignLocal "thread_count" (.int 0)) (.seq (.whileLoop fuel (.binop .and (.binop .ne (.var "tstate_addr") (.int 0)) (.binop .lt (.var "thread_count") (.var "MAX_THREADS_PER_INTERP"))) (.seq (.assignLocal "thread_count" (.binop .add (.var "thread_count") (.int 1))) (.seq (.assignLocal "no_frame" (.int 0)) (.seq (.ifElse (.binop .lt (.call "set_last_profiled_frame" [(.var "unwinder"), (.var "tstate_addr"), (.var "no_frame")]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop) (.ifElse (.binop .lt (.call "_Py_RemoteDebug_PagedReadRemoteMemory" [(.unop .addr (.field (.var "unwinder") "handle")), (.binop .add (.var "tstate_addr") (.field (.field (.field (.var "unwinder") "debug_offsets") "thread_state") "next")), (.opaque "sizeof_void__" []), (.unop .addr (.var "tstate_addr"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop))))) (.ifElse (.binop .lt (.call "_Py_RemoteDebug_PagedReadRemoteMemory" [(.unop .addr (.field (.var "unwinder") "handle")), (.binop .add (.var "current_interp") (.field (.field (.field (.var "unwinder") "debug_offsets") "interpreter_state") "next")), (.opaque "sizeof_void__" []), (.unop .addr (.var "current_interp"))]) (.int 0)) (.exprStmt (.call "PyErr_Clear" [])) .nop))))))) (.ret (.int 0)))))) }

def c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_unwinder : Nat),
    (((evalBinOp .and (evalBinOp .ne (h.fields o_unwinder "interpreter_addr") (CVal.int 0)) (evalBinOp .lt (CVal.int 0) (CVal.int 256)))).truthy = false → (callCFuncRet (c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_fn (fuel + 2)) [(CVal.ptr o_unwinder)] h = (CVal.int 0)))

theorem c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_thm : c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_spec := by unfold c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_spec c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/module.c:58-81` (`pysqlite_connect`). -/
def c_Modules__sqlite_module_c_pysqlite_connect_L58_fn (fuel : Nat) : CFunc :=
  { name := "pysqlite_connect"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 58
    lineEnd := 81
    params := ["module", "args", "nargsf", "kwnames"]
    body := (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignLocal "factory" (.field (.var "state") "ConnectionType")) (.seq (.callAssign "nargs" "_PyVectorcall_NARGS" [(.var "nargsf")]) (.seq (.ifElse (.binop .gt (.var "nargs") (.int 1)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "connect() takes at most 1 positional arguments (%zd given)"), (.var "nargs")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.var "kwnames") (.int 0)) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.call "PyTuple_GET_SIZE" [(.var "kwnames")])) (.seq (.seq (.assignLocal "item" (.index (.field (.var "kwnames") "ob_item") (.var "i"))) (.ifElse (.call "PyUnicode_EqualToUTF8" [(.var "item"), (.str "factory")]) (.assignLocal "factory" (.index (.var "args") (.binop .add (.var "nargs") (.var "i")))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) .nop) (.ret (.call "PyObject_Vectorcall" [(.var "factory"), (.var "args"), (.var "nargsf"), (.var "kwnames")]))))))) }

def c_Modules__sqlite_module_c_pysqlite_connect_L58_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (o_args : Nat) (a_nargsf : CVal) (o_kwnames : Nat),
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; (((evalBinOp .gt s_2.1 (CVal.int 1))).truthy = true → ((callCFuncHeap (c_Modules__sqlite_module_c_pysqlite_connect_L58_fn (fuel + 2)) [a_module, (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] h).exc.isSome = true ∧ callCFuncRet (c_Modules__sqlite_module_c_pysqlite_connect_L58_fn (fuel + 2)) [a_module, (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_kwnames)] s_2.2; let s_4 := defaultCEnv "PyObject_Vectorcall" [(fieldVal s_1.2 s_1.1 "ConnectionType"), (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] s_3.2; (((evalBinOp .gt s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .ne (CVal.ptr o_kwnames) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_pysqlite_connect_L58_fn (fuel + 2)) [a_module, (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_kwnames)] s_2.2; let s_4 := defaultCEnv "PyUnicode_EqualToUTF8" [(indexVal s_3.2 (s_3.2.fields o_kwnames "ob_item") (CVal.int 0)), (CVal.str "factory")] s_3.2; let s_5 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_kwnames)] s_4.2; let s_6 := defaultCEnv "PyObject_Vectorcall" [(indexVal s_4.2 (CVal.ptr o_args) (evalBinOp .add s_2.1 (CVal.int 0))), (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] s_5.2; (((evalBinOp .gt s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .ne (CVal.ptr o_kwnames) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = true → (s_4.1).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_5.1)).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_pysqlite_connect_L58_fn (fuel + 2)) [a_module, (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_kwnames)] s_2.2; let s_4 := defaultCEnv "PyUnicode_EqualToUTF8" [(indexVal s_3.2 (s_3.2.fields o_kwnames "ob_item") (CVal.int 0)), (CVal.str "factory")] s_3.2; let s_5 := defaultCEnv "PyTuple_GET_SIZE" [(CVal.ptr o_kwnames)] s_4.2; let s_6 := defaultCEnv "PyObject_Vectorcall" [(fieldVal s_1.2 s_1.1 "ConnectionType"), (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] s_5.2; (((evalBinOp .gt s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .ne (CVal.ptr o_kwnames) (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) s_3.1)).truthy = true → (s_4.1).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_5.1)).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_pysqlite_connect_L58_fn (fuel + 2)) [a_module, (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "_PyVectorcall_NARGS" [a_nargsf] s_1.2; let s_3 := defaultCEnv "PyObject_Vectorcall" [(fieldVal s_1.2 s_1.1 "ConnectionType"), (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] s_2.2; (((evalBinOp .gt s_2.1 (CVal.int 1))).truthy = false → ((evalBinOp .ne (CVal.ptr o_kwnames) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_pysqlite_connect_L58_fn (fuel + 2)) [a_module, (CVal.ptr o_args), a_nargsf, (CVal.ptr o_kwnames)] h = s_3.1)))

theorem c_Modules__sqlite_module_c_pysqlite_connect_L58_thm : c_Modules__sqlite_module_c_pysqlite_connect_L58_spec := by unfold c_Modules__sqlite_module_c_pysqlite_connect_L58_spec c_Modules__sqlite_module_c_pysqlite_connect_L58_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/module.c:113-135` (`pysqlite_register_adapter_impl`). -/
def c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_fn : CFunc :=
  { name := "pysqlite_register_adapter_impl"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 113
    lineEnd := 135
    params := ["module", "type", "caster"]
    body := (.seq (.ifElse (.binop .or (.binop .or (.binop .or (.binop .eq (.var "type") (.unop .addr (.var "PyLong_Type"))) (.binop .eq (.var "type") (.unop .addr (.var "PyFloat_Type")))) (.binop .eq (.var "type") (.unop .addr (.var "PyUnicode_Type")))) (.binop .eq (.var "type") (.unop .addr (.var "PyByteArray_Type")))) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.assignField (.var "state") "BaseTypeAdapted" (.int 1))) .nop) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignLocal "protocol" (.field (.var "state") "PrepareProtocolType")) (.seq (.callAssign "rc" "pysqlite_microprotocols_add" [(.var "state"), (.var "type"), (.var "protocol"), (.var "caster")]) (.seq (.ifElse (.binop .eq (.var "rc") (.unop .neg (.int 1))) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))))))) }

def c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_type : CVal) (a_caster : CVal),
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "pysqlite_get_state" [a_module] (setFieldVal s_1.2 s_1.1 "BaseTypeAdapted" (CVal.int 1)); let s_3 := defaultCEnv "pysqlite_microprotocols_add" [s_2.1, a_type, (fieldVal s_2.2 s_2.1 "PrepareProtocolType"), a_caster] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_type (evalUnOp .addr CVal.null)) (evalBinOp .eq a_type (evalUnOp .addr CVal.null))) (evalBinOp .eq a_type (evalUnOp .addr CVal.null))) (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_fn [a_module, a_type, a_caster] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "pysqlite_get_state" [a_module] (setFieldVal s_1.2 s_1.1 "BaseTypeAdapted" (CVal.int 1)); let s_3 := defaultCEnv "pysqlite_microprotocols_add" [s_2.1, a_type, (fieldVal s_2.2 s_2.1 "PrepareProtocolType"), a_caster] s_2.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_type (evalUnOp .addr CVal.null)) (evalBinOp .eq a_type (evalUnOp .addr CVal.null))) (evalBinOp .eq a_type (evalUnOp .addr CVal.null))) (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = true → ((evalBinOp .eq s_3.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_fn [a_module, a_type, a_caster] h = (evalUnOp .addr (CVal.opaque "Py_None" []))))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "pysqlite_microprotocols_add" [s_1.1, a_type, (fieldVal s_1.2 s_1.1 "PrepareProtocolType"), a_caster] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_type (evalUnOp .addr CVal.null)) (evalBinOp .eq a_type (evalUnOp .addr CVal.null))) (evalBinOp .eq a_type (evalUnOp .addr CVal.null))) (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_fn [a_module, a_type, a_caster] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "pysqlite_microprotocols_add" [s_1.1, a_type, (fieldVal s_1.2 s_1.1 "PrepareProtocolType"), a_caster] s_1.2; (((evalBinOp .or (evalBinOp .or (evalBinOp .or (evalBinOp .eq a_type (evalUnOp .addr CVal.null)) (evalBinOp .eq a_type (evalUnOp .addr CVal.null))) (evalBinOp .eq a_type (evalUnOp .addr CVal.null))) (evalBinOp .eq a_type (evalUnOp .addr CVal.null)))).truthy = false → ((evalBinOp .eq s_2.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_fn [a_module, a_type, a_caster] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))))

theorem c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_thm : c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_spec := by unfold c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_spec c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/module.c:148-170` (`pysqlite_register_converter_impl`). -/
def c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_fn : CFunc :=
  { name := "pysqlite_register_converter_impl"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 148
    lineEnd := 170
    params := ["module", "orig_name", "callable"]
    body := (.seq (.assignLocal "name" (.int 0)) (.seq (.assignLocal "retval" (.int 0)) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.callAssign "name" "PyObject_CallMethodNoArgs" [(.var "orig_name"), (.field (.var "state") "str_upper")]) (.seq (.ifElse (.unop .not (.var "name")) .nop .nop) (.seq (.ifElse (.binop .ne (.call "PyDict_SetItem" [(.field (.var "state") "converters"), (.var "name"), (.var "callable")]) (.int 0)) .nop .nop) (.seq (.callAssign "retval" "_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))]) (.seq (.exprStmt (.call "Py_XDECREF" [(.var "name")])) (.ret (.var "retval")))))))))) }

def c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_orig_name : CVal) (a_callable : CVal),
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "PyObject_CallMethodNoArgs" [a_orig_name, (fieldVal s_1.2 s_1.1 "str_upper")] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [(fieldVal s_2.2 s_1.1 "converters"), s_2.1, a_callable] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_3.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_fn [a_module, a_orig_name, a_callable] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "PyObject_CallMethodNoArgs" [a_orig_name, (fieldVal s_1.2 s_1.1 "str_upper")] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [(fieldVal s_2.2 s_1.1 "converters"), s_2.1, a_callable] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_3.2; (((evalUnOp .not s_2.1)).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_fn [a_module, a_orig_name, a_callable] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "PyObject_CallMethodNoArgs" [a_orig_name, (fieldVal s_1.2 s_1.1 "str_upper")] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [(fieldVal s_2.2 s_1.1 "converters"), s_2.1, a_callable] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_fn [a_module, a_orig_name, a_callable] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "pysqlite_get_state" [a_module] h; let s_2 := defaultCEnv "PyObject_CallMethodNoArgs" [a_orig_name, (fieldVal s_1.2 s_1.1 "str_upper")] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [(fieldVal s_2.2 s_1.1 "converters"), s_2.1, a_callable] s_2.2; let s_4 := defaultCEnv "_Py_NewRef" [(evalUnOp .addr (CVal.opaque "Py_None" []))] s_3.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_fn [a_module, a_orig_name, a_callable] h = s_4.1)))

theorem c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_thm : c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_spec := by unfold c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_spec c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/module.c:384-394` (`add_error_constants`). -/
def c_Modules__sqlite_module_c_add_error_constants_L384_fn (fuel : Nat) : CFunc :=
  { name := "add_error_constants"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 384
    lineEnd := 394
    params := ["module"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "error_codes") (.var "i")) "name") (.int 0)) (.seq (.seq (.assignLocal "name" (.field (.index (.var "error_codes") (.var "i")) "name")) (.seq (.assignLocal "value" (.field (.index (.var "error_codes") (.var "i")) "value")) (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "module"), (.var "name"), (.var "value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Modules__sqlite_module_c_add_error_constants_L384_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal),
    (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_add_error_constants_L384_fn (fuel + 2)) [a_module] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyModule_AddIntConstant" [a_module, (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name"), (fieldVal h (indexVal h CVal.null (CVal.int 0)) "value")] h; (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__sqlite_module_c_add_error_constants_L384_fn (fuel + 2)) [a_module] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyModule_AddIntConstant" [a_module, (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name"), (fieldVal h (indexVal h CVal.null (CVal.int 0)) "value")] h; (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal s_1.2 (indexVal s_1.2 CVal.null (evalBinOp .add (CVal.int 0) (CVal.int 1))) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_add_error_constants_L384_fn (fuel + 2)) [a_module] h = (CVal.int 0))))

theorem c_Modules__sqlite_module_c_add_error_constants_L384_thm : c_Modules__sqlite_module_c_add_error_constants_L384_spec := by unfold c_Modules__sqlite_module_c_add_error_constants_L384_spec c_Modules__sqlite_module_c_add_error_constants_L384_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/module.c:397-406` (`pysqlite_error_name`). -/
def c_Modules__sqlite_module_c_pysqlite_error_name_L397_fn (fuel : Nat) : CFunc :=
  { name := "pysqlite_error_name"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 397
    lineEnd := 406
    params := ["rc"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "error_codes") (.var "i")) "name") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.index (.var "error_codes") (.var "i")) "value") (.var "rc")) (.ret (.field (.index (.var "error_codes") (.var "i")) "name")) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Modules__sqlite_module_c_pysqlite_error_name_L397_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_rc : CVal),
    (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_pysqlite_error_name_L397_fn (fuel + 2)) [a_rc] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal h (indexVal h CVal.null (CVal.int 0)) "value") a_rc)).truthy = true → (callCFuncRet (c_Modules__sqlite_module_c_pysqlite_error_name_L397_fn (fuel + 2)) [a_rc] h = (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name"))) ∧
    (((evalBinOp .ne (fieldVal h (indexVal h CVal.null (CVal.int 0)) "name") (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal h (indexVal h CVal.null (CVal.int 0)) "value") a_rc)).truthy = false → ((evalBinOp .ne (fieldVal h (indexVal h CVal.null (evalBinOp .add (CVal.int 0) (CVal.int 1))) "name") (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_pysqlite_error_name_L397_fn (fuel + 2)) [a_rc] h = (CVal.int 0)))

theorem c_Modules__sqlite_module_c_pysqlite_error_name_L397_thm : c_Modules__sqlite_module_c_pysqlite_error_name_L397_spec := by unfold c_Modules__sqlite_module_c_pysqlite_error_name_L397_spec c_Modules__sqlite_module_c_pysqlite_error_name_L397_fn; c_wp_loop

/-- Mirror of `Modules/_sqlite/module.c:409-440` (`add_keyword_tuple`). -/
def c_Modules__sqlite_module_c_add_keyword_tuple_L409_fn (fuel : Nat) : CFunc :=
  { name := "add_keyword_tuple"
    pyFile := "Modules/_sqlite/module.c"
    lineStart := 409
    lineEnd := 440
    params := ["module"]
    body := (.seq (.callAssign "count" "sqlite3_keyword_count" []) (.seq (.callAssign "keywords" "PyTuple_New" [(.var "count")]) (.seq (.ifElse (.binop .eq (.var "keywords") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "count")) (.seq (.seq (.callAssign "result" "sqlite3_keyword_name" [(.var "i"), (.unop .addr (.var "keyword")), (.unop .addr (.var "size"))]) (.seq (.ifElse (.binop .ne (.var "result") (.int 0)) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.exprStmt (.call "set_error_from_code" [(.var "state"), (.var "result")]))) .nop) (.seq (.callAssign "kwd" "PyUnicode_FromStringAndSize" [(.var "keyword"), (.var "size")]) (.seq (.ifElse (.unop .not (.var "kwd")) .nop .nop) (.exprStmt (.call "PyTuple_SET_ITEM" [(.var "keywords"), (.var "i"), (.var "kwd")])))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ret (.call "PyModule_Add" [(.var "module"), (.str "SQLITE_KEYWORDS"), (.var "keywords")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "keywords")])) (.ret (.unop .neg (.int 1))))))))) }

def c_Modules__sqlite_module_c_add_keyword_tuple_L409_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal),
    (let s_1 := defaultCEnv "sqlite3_keyword_count" [] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__sqlite_module_c_add_keyword_tuple_L409_fn (fuel + 2)) [a_module] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "sqlite3_keyword_count" [] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyModule_Add" [a_module, (CVal.str "SQLITE_KEYWORDS"), s_2.1] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_add_keyword_tuple_L409_fn (fuel + 2)) [a_module] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "sqlite3_keyword_count" [] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "sqlite3_keyword_name" [(CVal.int 0), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "pysqlite_get_state" [a_module] s_3.2; let s_5 := defaultCEnv "set_error_from_code" [s_4.1, s_3.1] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromStringAndSize" [CVal.null, CVal.null] s_5.2; let s_7 := defaultCEnv "PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_6.1] s_6.2; let s_8 := defaultCEnv "PyModule_Add" [a_module, (CVal.str "SQLITE_KEYWORDS"), s_2.1] s_7.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_6.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_add_keyword_tuple_L409_fn (fuel + 2)) [a_module] h = s_8.1))) ∧
    (let s_1 := defaultCEnv "sqlite3_keyword_count" [] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "sqlite3_keyword_name" [(CVal.int 0), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "pysqlite_get_state" [a_module] s_3.2; let s_5 := defaultCEnv "set_error_from_code" [s_4.1, s_3.1] s_4.2; let s_6 := defaultCEnv "PyUnicode_FromStringAndSize" [CVal.null, CVal.null] s_5.2; let s_7 := defaultCEnv "PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_6.1] s_6.2; let s_8 := defaultCEnv "PyModule_Add" [a_module, (CVal.str "SQLITE_KEYWORDS"), s_2.1] s_7.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = true → ((evalUnOp .not s_6.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_add_keyword_tuple_L409_fn (fuel + 2)) [a_module] h = s_8.1))) ∧
    (let s_1 := defaultCEnv "sqlite3_keyword_count" [] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "sqlite3_keyword_name" [(CVal.int 0), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromStringAndSize" [CVal.null, CVal.null] s_3.2; let s_5 := defaultCEnv "PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_4.1] s_4.2; let s_6 := defaultCEnv "PyModule_Add" [a_module, (CVal.str "SQLITE_KEYWORDS"), s_2.1] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_add_keyword_tuple_L409_fn (fuel + 2)) [a_module] h = s_6.1))) ∧
    (let s_1 := defaultCEnv "sqlite3_keyword_count" [] h; let s_2 := defaultCEnv "PyTuple_New" [s_1.1] s_1.2; let s_3 := defaultCEnv "sqlite3_keyword_name" [(CVal.int 0), (evalUnOp .addr CVal.null), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "PyUnicode_FromStringAndSize" [CVal.null, CVal.null] s_3.2; let s_5 := defaultCEnv "PyTuple_SET_ITEM" [s_2.1, (CVal.int 0), s_4.1] s_4.2; let s_6 := defaultCEnv "PyModule_Add" [a_module, (CVal.str "SQLITE_KEYWORDS"), s_2.1] s_5.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) s_1.1)).truthy = true → ((evalBinOp .ne s_3.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_4.1)).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) s_1.1)).truthy = false → (callCFuncRet (c_Modules__sqlite_module_c_add_keyword_tuple_L409_fn (fuel + 2)) [a_module] h = s_6.1)))

theorem c_Modules__sqlite_module_c_add_keyword_tuple_L409_thm : c_Modules__sqlite_module_c_add_keyword_tuple_L409_spec := by unfold c_Modules__sqlite_module_c_add_keyword_tuple_L409_spec c_Modules__sqlite_module_c_add_keyword_tuple_L409_fn; c_wp_loop

/-- Mirror of `Python/instruction_sequence.c:87-111` (`_PyInstructionSequence_ApplyLabelMap`). -/
def c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_fn (fuel : Nat) : CFunc :=
  { name := "_PyInstructionSequence_ApplyLabelMap"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 87
    lineEnd := 111
    params := ["instrs"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "instrs") "s_labelmap") (.int 0)) (.ret (.int 0)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "instrs") "s_used")) (.seq (.seq (.assignLocal "instr" (.unop .addr (.index (.field (.var "instrs") "s_instrs") (.var "i")))) (.seq (.ifElse (.binop .or (.binop .band (.field (.index (.var "_PyOpcode_opcode_metadata") (.field (.var "instr") "i_opcode")) "flags") (.int 8)) (.binop .or (.binop .or (.binop .eq (.field (.var "instr") "i_opcode") (.int 264)) (.binop .eq (.field (.var "instr") "i_opcode") (.int 265))) (.binop .eq (.field (.var "instr") "i_opcode") (.int 263)))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "instr") "i_oparg") (.field (.var "instrs") "s_labelmap_size"))])) (.assignField (.var "instr") "i_oparg" (.index (.field (.var "instrs") "s_labelmap") (.field (.var "instr") "i_oparg")))) .nop) (.seq (.assignLocal "hi" (.unop .addr (.field (.var "instr") "i_except_handler_info"))) (.ifElse (.binop .ge (.field (.var "hi") "h_label") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "hi") "h_label") (.field (.var "instrs") "s_labelmap_size"))])) (.assignField (.var "hi") "h_label" (.index (.field (.var "instrs") "s_labelmap") (.field (.var "hi") "h_label")))) .nop)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "instrs") "s_labelmap")])) (.seq (.assignField (.var "instrs") "s_labelmap" (.int 0)) (.seq (.assignField (.var "instrs") "s_labelmap_size" (.int 0)) (.ret (.int 0))))))) }

def c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_instrs : Nat),
    (((evalBinOp .eq (h.fields o_instrs "s_labelmap") (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_fn (fuel + 2)) [(CVal.ptr o_instrs)] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (h.fields o_instrs "s_labelmap") (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (h.fields o_instrs "s_used"))).truthy = false → ((callCFuncHeap (c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_fn (fuel + 2)) [(CVal.ptr o_instrs)] h).fields o_instrs "s_labelmap" = (CVal.int 0) ∧ (callCFuncHeap (c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_fn (fuel + 2)) [(CVal.ptr o_instrs)] h).fields o_instrs "s_labelmap_size" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "s_labelmap" → f' ≠ "s_labelmap_size" → (callCFuncHeap (c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_fn (fuel + 2)) [(CVal.ptr o_instrs)] h).fields o_instrs f' = h.fields o_instrs f') ∧ callCFuncRet (c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_fn (fuel + 2)) [(CVal.ptr o_instrs)] h = (CVal.int 0)))

theorem c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_thm : c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_spec := by unfold c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_spec c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_fn; c_wp_loop

/-- Mirror of `Python/instruction_sequence.c:134-155` (`_PyInstructionSequence_InsertInstruction`). -/
def c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_fn (fuel : Nat) : CFunc :=
  { name := "_PyInstructionSequence_InsertInstruction"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 134
    lineEnd := 155
    params := ["seq", "pos", "opcode", "oparg", "loc"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "pos") (.int 0)) (.binop .le (.var "pos") (.field (.var "seq") "s_used")))])) (.seq (.callAssign "last_idx" "instr_sequence_next_inst" [(.var "seq")]) (.seq (.ifElse (.binop .eq (.var "last_idx") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.seq (.assignLocal "i" (.binop .sub (.var "last_idx") (.int 1))) (.whileLoop fuel (.binop .ge (.var "i") (.var "pos")) (.seq (.assignIndex (.field (.var "seq") "s_instrs") (.binop .add (.var "i") (.int 1)) (.index (.field (.var "seq") "s_instrs") (.var "i"))) (.assignLocal "i" (.binop .sub (.var "i") (.int 1)))))) (.seq (.assignLocal "ci" (.unop .addr (.index (.field (.var "seq") "s_instrs") (.var "pos")))) (.seq (.assignField (.var "ci") "i_opcode" (.var "opcode")) (.seq (.assignField (.var "ci") "i_oparg" (.var "oparg")) (.seq (.assignField (.var "ci") "i_loc" (.var "loc")) (.seq (.seq (.assignLocal "lbl" (.int 0)) (.whileLoop fuel (.binop .lt (.var "lbl") (.field (.var "seq") "s_labelmap_size")) (.seq (.ifElse (.binop .ge (.index (.field (.var "seq") "s_labelmap") (.var "lbl")) (.var "pos")) (.assignIndex (.field (.var "seq") "s_labelmap") (.var "lbl") (.binop .add (.index (.field (.var "seq") "s_labelmap") (.var "lbl")) (.int 1))) .nop) (.assignLocal "lbl" (.binop .add (.var "lbl") (.int 1)))))) (.ret (.int 0))))))))))) }

def c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_seq : Nat) (i_pos : Int) (a_opcode : CVal) (a_oparg : CVal) (a_loc : CVal),
    (let s_1 := defaultCEnv "instr_sequence_next_inst" [(CVal.ptr o_seq)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = true → (callCFuncRet (c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_fn (fuel + 2)) [(CVal.ptr o_seq), (CVal.int i_pos), a_opcode, a_oparg, a_loc] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "instr_sequence_next_inst" [(CVal.ptr o_seq)] h; (((evalBinOp .eq s_1.1 (evalUnOp .neg (CVal.int 1)))).truthy = false → ((evalBinOp .ge (evalBinOp .sub s_1.1 (CVal.int 1)) (CVal.int i_pos))).truthy = false → ((evalBinOp .lt (CVal.int 0) ((setFieldVal (setFieldVal (setFieldVal s_1.2 (evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_seq "s_instrs") (CVal.int i_pos))) "i_opcode" a_opcode) (evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_seq "s_instrs") (CVal.int i_pos))) "i_oparg" a_oparg) (evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_seq "s_instrs") (CVal.int i_pos))) "i_loc" a_loc).fields o_seq "s_labelmap_size"))).truthy = false → (callCFuncRet (c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_fn (fuel + 2)) [(CVal.ptr o_seq), (CVal.int i_pos), a_opcode, a_oparg, a_loc] h = (CVal.int 0))))

theorem c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_thm : c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_spec := by unfold c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_spec c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_fn; c_wp_loop

/-- Mirror of `Python/instruction_sequence.c:211-229` (`inst_seq_create`). -/
def c_Python_instruction_sequence_c_inst_seq_create_L211_fn : CFunc :=
  { name := "inst_seq_create"
    pyFile := "Python/instruction_sequence.c"
    lineStart := 211
    lineEnd := 229
    params := []
    body := (.seq (.callAssign "seq" "_PyObject_GC_New" [(.unop .addr (.var "_PyInstructionSequence_Type"))]) (.seq (.ifElse (.binop .eq (.var "seq") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "seq") "s_instrs" (.int 0)) (.seq (.assignField (.var "seq") "s_allocated" (.int 0)) (.seq (.assignField (.var "seq") "s_used" (.int 0)) (.seq (.assignField (.var "seq") "s_next_free_label" (.int 0)) (.seq (.assignField (.var "seq") "s_labelmap" (.int 0)) (.seq (.assignField (.var "seq") "s_labelmap_size" (.int 0)) (.seq (.assignField (.var "seq") "s_nested" (.int 0)) (.seq (.assignField (.var "seq") "s_annotations_code" (.int 0)) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "seq")])) (.ret (.var "seq"))))))))))))) }

def c_Python_instruction_sequence_c_inst_seq_create_L211_spec : Prop :=
  ∀ (h : CHeap),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instruction_sequence_c_inst_seq_create_L211_fn [] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_instruction_sequence_c_inst_seq_create_L211_fn [] h = s_1.1)))

theorem c_Python_instruction_sequence_c_inst_seq_create_L211_thm : c_Python_instruction_sequence_c_inst_seq_create_L211_spec := by unfold c_Python_instruction_sequence_c_inst_seq_create_L211_spec c_Python_instruction_sequence_c_inst_seq_create_L211_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-zstd-zstdmodule-c-zstd-get-frame-size-impl-L474"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["_zstd_get_frame_size_impl"]
    statement := "_zstd_get_frame_size_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_zstd/_zstdmodule.c:474-493"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_spec
    thm := some ``c_Modules__zstd__zstdmodule_c__zstd_get_frame_size_impl_L474_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-zstd-get-frame-info-impl-L505"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["_zstd_get_frame_info_impl"]
    statement := "_zstd_get_frame_info_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_zstd/_zstdmodule.c:505-535"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_spec
    thm := some ``c_Modules__zstd__zstdmodule_c__zstd_get_frame_info_impl_L505_thm },
  { id := "c-wp-Modules-zstd-zstdmodule-c-zstd-set-parameter-types-impl-L550"
    pyFile := "Modules/_zstd/_zstdmodule.c"
    pyFns := ["_zstd_set_parameter_types_impl"]
    statement := "_zstd_set_parameter_types_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/_zstdmodule.c:550-562"
    status := .proven
    prop := ``c_Modules__zstd__zstdmodule_c__zstd_set_parameter_types_impl_L550_spec
    thm := some ``c_Modules__zstd__zstdmodule_c__zstd_set_parameter_types_impl_L550_thm },
  { id := "c-wp-Modules-zstd-decompressor-c-get-DDict-L58"
    pyFile := "Modules/_zstd/decompressor.c"
    pyFns := ["_get_DDict"]
    statement := "_get_DDict satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_zstd/decompressor.c:58-81"
    status := .proven
    prop := ``c_Modules__zstd_decompressor_c__get_DDict_L58_spec
    thm := some ``c_Modules__zstd_decompressor_c__get_DDict_L58_thm },
  { id := "c-wp-Modules-zstd-decompressor-c-zstd-set-d-parameters-L84"
    pyFile := "Modules/_zstd/decompressor.c"
    pyFns := ["_zstd_set_d_parameters"]
    statement := "_zstd_set_d_parameters satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_zstd/decompressor.c:84-134"
    status := .proven
    prop := ``c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_spec
    thm := some ``c_Modules__zstd_decompressor_c__zstd_set_d_parameters_L84_thm },
  { id := "c-wp-Modules-zstd-decompressor-c-zstd-load-d-dict-L174"
    pyFile := "Modules/_zstd/decompressor.c"
    pyFns := ["_zstd_load_d_dict"]
    statement := "_zstd_load_d_dict satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_zstd/decompressor.c:174-188"
    status := .proven
    prop := ``c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_spec
    thm := some ``c_Modules__zstd_decompressor_c__zstd_load_d_dict_L174_thm },
  { id := "c-wp-Modules-zstd-decompressor-c-decompressor-reset-session-lock-held-L284"
    pyFile := "Modules/_zstd/decompressor.c"
    pyFns := ["decompressor_reset_session_lock_held"]
    statement := "decompressor_reset_session_lock_held satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_zstd/decompressor.c:284-300"
    status := .proven
    prop := ``c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_spec
    thm := some ``c_Modules__zstd_decompressor_c_decompressor_reset_session_lock_held_L284_thm },
  { id := "c-wp-Modules-zstd-decompressor-c-zstd-ZstdDecompressor-unused-data-get-impl-L584"
    pyFile := "Modules/_zstd/decompressor.c"
    pyFns := ["_zstd_ZstdDecompressor_unused_data_get_impl"]
    statement := "_zstd_ZstdDecompressor_unused_data_get_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_zstd/decompressor.c:584-616"
    status := .proven
    prop := ``c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_spec
    thm := some ``c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_unused_data_get_impl_L584_thm },
  { id := "c-wp-Objects-floatobject-c-float-repr-L339"
    pyFile := "Objects/floatobject.c"
    pyFns := ["float_repr"]
    statement := "float_repr satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/floatobject.c:339-354"
    status := .proven
    prop := ``c_Objects_floatobject_c_float_repr_L339_spec
    thm := some ``c_Objects_floatobject_c_float_repr_L339_thm },
  { id := "c-wp-Python-ast-preprocess-c-push-cf-context-L44"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["push_cf_context"]
    statement := "push_cf_context satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ast_preprocess.c:44-57"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_push_cf_context_L44_spec
    thm := some ``c_Python_ast_preprocess_c_push_cf_context_L44_thm },
  { id := "c-wp-Python-ast-preprocess-c-control-flow-in-finally-warning-L67"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["control_flow_in_finally_warning"]
    statement := "control_flow_in_finally_warning satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ast_preprocess.c:67-79"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_spec
    thm := some ``c_Python_ast_preprocess_c_control_flow_in_finally_warning_L67_thm },
  { id := "c-wp-Python-ast-preprocess-c-has-starred-L158"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["has_starred"]
    statement := "has_starred satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/ast_preprocess.c:158-168"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_has_starred_L158_spec
    thm := some ``c_Python_ast_preprocess_c_has_starred_L158_thm },
  { id := "c-wp-Python-ast-preprocess-c-fold-binop-L371"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["fold_binop"]
    statement := "fold_binop satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/ast_preprocess.c:371-393"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_fold_binop_L371_spec
    thm := some ``c_Python_ast_preprocess_c_fold_binop_L371_thm },
  { id := "c-wp-Python-ast-preprocess-c-stmt-seq-remove-item-L428"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["stmt_seq_remove_item"]
    statement := "stmt_seq_remove_item satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/ast_preprocess.c:428-439"
    status := .proven
    prop := ``c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_spec
    thm := some ``c_Python_ast_preprocess_c_stmt_seq_remove_item_L428_thm },
  { id := "c-wp-Python-ast-preprocess-c-PyAST-Preprocess-L975"
    pyFile := "Python/ast_preprocess.c"
    pyFns := ["_PyAST_Preprocess"]
    statement := "_PyAST_Preprocess satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/ast_preprocess.c:975-996"
    status := .proven
    prop := ``c_Python_ast_preprocess_c__PyAST_Preprocess_L975_spec
    thm := some ``c_Python_ast_preprocess_c__PyAST_Preprocess_L975_thm },
  { id := "c-wp-Python-instruction-sequence-c-instr-sequence-next-inst-L37"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["instr_sequence_next_inst"]
    statement := "instr_sequence_next_inst satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instruction_sequence.c:37-55"
    status := .proven
    prop := ``c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_spec
    thm := some ``c_Python_instruction_sequence_c_instr_sequence_next_inst_L37_thm },
  { id := "c-wp-Modules-blake2module-c-type-to-impl-L335"
    pyFile := "Modules/blake2module.c"
    pyFns := ["type_to_impl"]
    statement := "type_to_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/blake2module.c:335-355"
    status := .proven
    prop := ``c_Modules_blake2module_c_type_to_impl_L335_spec
    thm := some ``c_Modules_blake2module_c_type_to_impl_L335_thm },
  { id := "c-wp-Modules-blake2module-c-new-Blake2Object-L388"
    pyFile := "Modules/blake2module.c"
    pyFns := ["new_Blake2Object"]
    statement := "new_Blake2Object satisfies exact postconditions on all 6 branch path(s)"
    source := "Modules/blake2module.c:388-421"
    status := .proven
    prop := ``c_Modules_blake2module_c_new_Blake2Object_L388_spec
    thm := some ``c_Modules_blake2module_c_new_Blake2Object_L388_thm },
  { id := "c-wp-Modules-blake2module-c-blake2-blake2b-update-impl-L830"
    pyFile := "Modules/blake2module.c"
    pyFns := ["_blake2_blake2b_update_impl"]
    statement := "_blake2_blake2b_update_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/blake2module.c:830-841"
    status := .proven
    prop := ``c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_spec
    thm := some ``c_Modules_blake2module_c__blake2_blake2b_update_impl_L830_thm },
  { id := "c-wp-Modules-blake2module-c-py-blake2-clear-L966"
    pyFile := "Modules/blake2module.c"
    pyFns := ["py_blake2_clear"]
    statement := "py_blake2_clear satisfies exact postconditions on all 9 branch path(s)"
    source := "Modules/blake2module.c:966-1003"
    status := .proven
    prop := ``c_Modules_blake2module_c_py_blake2_clear_L966_spec
    thm := some ``c_Modules_blake2module_c_py_blake2_clear_L966_thm },
  { id := "c-wp-Modules-sqlite-blob-c-check-blob-L68"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["check_blob"]
    statement := "check_blob satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/blob.c:68-81"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_check_blob_L68_spec
    thm := some ``c_Modules__sqlite_blob_c_check_blob_L68_thm },
  { id := "c-wp-Modules-sqlite-blob-c-pysqlite-close-all-blobs-L104"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["pysqlite_close_all_blobs"]
    statement := "pysqlite_close_all_blobs satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_sqlite/blob.c:104-115"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_spec
    thm := some ``c_Modules__sqlite_blob_c_pysqlite_close_all_blobs_L104_thm },
  { id := "c-wp-Modules-sqlite-blob-c-subscript-slice-L442"
    pyFile := "Modules/_sqlite/blob.c"
    pyFns := ["subscript_slice"]
    statement := "subscript_slice satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_sqlite/blob.c:442-481"
    status := .proven
    prop := ``c_Modules__sqlite_blob_c_subscript_slice_L442_spec
    thm := some ``c_Modules__sqlite_blob_c_subscript_slice_L442_thm },
  { id := "c-wp-Modules-remote-debugging-code-objects-c-make-frame-info-L319"
    pyFile := "Modules/_remote_debugging/code_objects.c"
    pyFns := ["make_frame_info"]
    statement := "make_frame_info satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_remote_debugging/code_objects.c:319-337"
    status := .proven
    prop := ``c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_spec
    thm := some ``c_Modules__remote_debugging_code_objects_c_make_frame_info_L319_thm },
  { id := "c-wp-Modules-remote-debugging-frames-c-find-frame-in-chunks-L142"
    pyFile := "Modules/_remote_debugging/frames.c"
    pyFns := ["find_frame_in_chunks"]
    statement := "find_frame_in_chunks satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_remote_debugging/frames.c:142-160"
    status := .proven
    prop := ``c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_spec
    thm := some ``c_Modules__remote_debugging_frames_c_find_frame_in_chunks_L142_thm },
  { id := "c-wp-Modules-remote-debugging-frames-c-clear-last-profiled-frames-L452"
    pyFile := "Modules/_remote_debugging/frames.c"
    pyFns := ["clear_last_profiled_frames"]
    statement := "clear_last_profiled_frames satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/_remote_debugging/frames.c:452-505"
    status := .proven
    prop := ``c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_spec
    thm := some ``c_Modules__remote_debugging_frames_c_clear_last_profiled_frames_L452_thm },
  { id := "c-wp-Modules-sqlite-module-c-pysqlite-connect-L58"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["pysqlite_connect"]
    statement := "pysqlite_connect satisfies universal fuel bounded-unroll postconditions on 5 loop path(s)"
    source := "Modules/_sqlite/module.c:58-81"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_pysqlite_connect_L58_spec
    thm := some ``c_Modules__sqlite_module_c_pysqlite_connect_L58_thm },
  { id := "c-wp-Modules-sqlite-module-c-pysqlite-register-adapter-impl-L113"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["pysqlite_register_adapter_impl"]
    statement := "pysqlite_register_adapter_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/module.c:113-135"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_spec
    thm := some ``c_Modules__sqlite_module_c_pysqlite_register_adapter_impl_L113_thm },
  { id := "c-wp-Modules-sqlite-module-c-pysqlite-register-converter-impl-L148"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["pysqlite_register_converter_impl"]
    statement := "pysqlite_register_converter_impl satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/_sqlite/module.c:148-170"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_spec
    thm := some ``c_Modules__sqlite_module_c_pysqlite_register_converter_impl_L148_thm },
  { id := "c-wp-Modules-sqlite-module-c-add-error-constants-L384"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["add_error_constants"]
    statement := "add_error_constants satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_sqlite/module.c:384-394"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_add_error_constants_L384_spec
    thm := some ``c_Modules__sqlite_module_c_add_error_constants_L384_thm },
  { id := "c-wp-Modules-sqlite-module-c-pysqlite-error-name-L397"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["pysqlite_error_name"]
    statement := "pysqlite_error_name satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_sqlite/module.c:397-406"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_pysqlite_error_name_L397_spec
    thm := some ``c_Modules__sqlite_module_c_pysqlite_error_name_L397_thm },
  { id := "c-wp-Modules-sqlite-module-c-add-keyword-tuple-L409"
    pyFile := "Modules/_sqlite/module.c"
    pyFns := ["add_keyword_tuple"]
    statement := "add_keyword_tuple satisfies universal fuel bounded-unroll postconditions on 6 loop path(s)"
    source := "Modules/_sqlite/module.c:409-440"
    status := .proven
    prop := ``c_Modules__sqlite_module_c_add_keyword_tuple_L409_spec
    thm := some ``c_Modules__sqlite_module_c_add_keyword_tuple_L409_thm },
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-ApplyLabelMap-L87"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["_PyInstructionSequence_ApplyLabelMap"]
    statement := "_PyInstructionSequence_ApplyLabelMap satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/instruction_sequence.c:87-111"
    status := .proven
    prop := ``c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_spec
    thm := some ``c_Python_instruction_sequence_c__PyInstructionSequence_ApplyLabelMap_L87_thm },
  { id := "c-wp-Python-instruction-sequence-c-PyInstructionSequence-InsertInstruction-L134"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["_PyInstructionSequence_InsertInstruction"]
    statement := "_PyInstructionSequence_InsertInstruction satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/instruction_sequence.c:134-155"
    status := .proven
    prop := ``c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_spec
    thm := some ``c_Python_instruction_sequence_c__PyInstructionSequence_InsertInstruction_L134_thm },
  { id := "c-wp-Python-instruction-sequence-c-inst-seq-create-L211"
    pyFile := "Python/instruction_sequence.c"
    pyFns := ["inst_seq_create"]
    statement := "inst_seq_create satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/instruction_sequence.c:211-229"
    status := .proven
    prop := ``c_Python_instruction_sequence_c_inst_seq_create_L211_spec
    thm := some ``c_Python_instruction_sequence_c_inst_seq_create_L211_thm }
]

end PyLean.CWP.CWave28a
