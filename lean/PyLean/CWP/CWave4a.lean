import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave4a

open PyLean.Registry PyLean.CWP

/-- Mirror of `Python/interpconfig.c:105-121` (`_config_dict_get_bool`). -/
def c_Python_interpconfig_c__config_dict_get_bool_L105_fn : CFunc :=
  { name := "_config_dict_get_bool"
    pyFile := "Python/interpconfig.c"
    lineStart := 105
    lineEnd := 121
    params := ["dict", "name", "p_flag"]
    body := (.seq (.ifElse (.binop .lt (.call "_config_dict_get" [(.var "dict"), (.var "name"), (.unop .addr (.var "item"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignLocal "flag" (.binop .eq (.var "item") (.unop .addr (.bool true)))) (.seq (.ifElse (.binop .and (.unop .not (.var "flag")) (.binop .ne (.var "item") (.unop .addr (.bool false)))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.call "config_dict_invalid_type" [(.var "name")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "item")])) (.seq (.exprStmt (.var "flag")) (.ret (.int 0))))))) }

def c_Python_interpconfig_c__config_dict_get_bool_L105_spec : Prop :=
  ∀ (h : CHeap) (a_dict : CVal) (a_name : CVal) (a_p_flag : CVal),
    (((evalBinOp .lt (defaultCEnv "_config_dict_get" [a_dict, a_name, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c__config_dict_get_bool_L105_fn [a_dict, a_name, a_p_flag] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_config_dict_get" [a_dict, a_name, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .and (evalUnOp .not (evalBinOp .eq .null (evalUnOp .addr (.bool true)))) (evalBinOp .ne .null (evalUnOp .addr (.bool false))))).truthy = true → (callCFuncRet c_Python_interpconfig_c__config_dict_get_bool_L105_fn [a_dict, a_name, a_p_flag] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "_config_dict_get" [a_dict, a_name, (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → ((evalBinOp .and (evalUnOp .not (evalBinOp .eq .null (evalUnOp .addr (.bool true)))) (evalBinOp .ne .null (evalUnOp .addr (.bool false))))).truthy = false → (callCFuncRet c_Python_interpconfig_c__config_dict_get_bool_L105_fn [a_dict, a_name, a_p_flag] h = (.int 0)))

theorem c_Python_interpconfig_c__config_dict_get_bool_L105_thm : c_Python_interpconfig_c__config_dict_get_bool_L105_spec := by unfold c_Python_interpconfig_c__config_dict_get_bool_L105_spec c_Python_interpconfig_c__config_dict_get_bool_L105_fn; c_wp

/-- Mirror of `Python/interpconfig.c:229-239` (`_PyInterpreterConfig_InitFromDict`). -/
def c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_fn : CFunc :=
  { name := "_PyInterpreterConfig_InitFromDict"
    pyFile := "Python/interpconfig.c"
    lineStart := 229
    lineEnd := 239
    params := ["config", "dict"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "dict expected")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "interp_config_from_dict" [(.var "dict"), (.var "config"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_spec : Prop :=
  ∀ (h : CHeap) (a_config : CVal) (o_dict : Nat),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).1)).truthy = true → ((callCFuncHeap c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_fn [a_config, (.ptr o_dict)] h).exc.isSome = true ∧ callCFuncRet c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_fn [a_config, (.ptr o_dict)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "interp_config_from_dict" [(.ptr o_dict), a_config, (.int 0)] (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_fn [a_config, (.ptr o_dict)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "interp_config_from_dict" [(.ptr o_dict), a_config, (.int 0)] (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_fn [a_config, (.ptr o_dict)] h = (.int 0)))

theorem c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_thm : c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_spec := by unfold c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_spec c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_fn; c_wp

/-- Mirror of `Python/interpconfig.c:242-252` (`_PyInterpreterConfig_UpdateFromDict`). -/
def c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_fn : CFunc :=
  { name := "_PyInterpreterConfig_UpdateFromDict"
    pyFile := "Python/interpconfig.c"
    lineStart := 242
    lineEnd := 252
    params := ["config", "dict"]
    body := (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "dict")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "dict expected")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "interp_config_from_dict" [(.var "dict"), (.var "config"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))) }

def c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_spec : Prop :=
  ∀ (h : CHeap) (a_config : CVal) (o_dict : Nat),
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).1)).truthy = true → ((callCFuncHeap c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_fn [a_config, (.ptr o_dict)] h).exc.isSome = true ∧ callCFuncRet c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_fn [a_config, (.ptr o_dict)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "interp_config_from_dict" [(.ptr o_dict), a_config, (.int 1)] (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_fn [a_config, (.ptr o_dict)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalUnOp .not (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).1)).truthy = false → ((evalBinOp .lt (defaultCEnv "interp_config_from_dict" [(.ptr o_dict), a_config, (.int 1)] (defaultCEnv "PyType_HasFeature" [(h.fields o_dict "__type__"), (evalBinOp .shl (.int 1) (.int 29))] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_fn [a_config, (.ptr o_dict)] h = (.int 0)))

theorem c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_thm : c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_spec := by unfold c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_spec c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_fn; c_wp

/-- Mirror of `Python/interpconfig.c:255-274` (`_PyInterpreterConfig_InitFromState`). -/
def c_Python_interpconfig_c__PyInterpreterConfig_InitFromState_L255_fn : CFunc :=
  { name := "_PyInterpreterConfig_InitFromState"
    pyFile := "Python/interpconfig.c"
    lineStart := 255
    lineEnd := 274
    params := ["config", "interp"]
    body := (.seq (.exprStmt (.opaque "compound_lit" [])) (.ret (.int 0))) }

def c_Python_interpconfig_c__PyInterpreterConfig_InitFromState_L255_spec : Prop :=
  ∀ (h : CHeap) (a_config : CVal) (a_interp : CVal),
    callCFuncRet c_Python_interpconfig_c__PyInterpreterConfig_InitFromState_L255_fn [a_config, a_interp] h = (.int 0)

theorem c_Python_interpconfig_c__PyInterpreterConfig_InitFromState_L255_thm : c_Python_interpconfig_c__PyInterpreterConfig_InitFromState_L255_spec := by unfold c_Python_interpconfig_c__PyInterpreterConfig_InitFromState_L255_spec c_Python_interpconfig_c__PyInterpreterConfig_InitFromState_L255_fn; c_wp

/-- Mirror of `Python/pystrhex.c:51-54` (`v16u8_splat`). -/
def c_Python_pystrhex_c_v16u8_splat_L51_fn : CFunc :=
  { name := "v16u8_splat"
    pyFile := "Python/pystrhex.c"
    lineStart := 51
    lineEnd := 54
    params := ["x"]
    body := (.ret (.opaque "compound_lit" [])) }

def c_Python_pystrhex_c_v16u8_splat_L51_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    callCFuncRet c_Python_pystrhex_c_v16u8_splat_L51_fn [a_x] h = (.opaque "compound_lit" [])

theorem c_Python_pystrhex_c_v16u8_splat_L51_thm : c_Python_pystrhex_c_v16u8_splat_L51_spec := by unfold c_Python_pystrhex_c_v16u8_splat_L51_spec c_Python_pystrhex_c_v16u8_splat_L51_fn; c_wp

/-- Mirror of `Python/pystrhex.c:57-60` (`v16s8_splat`). -/
def c_Python_pystrhex_c_v16s8_splat_L57_fn : CFunc :=
  { name := "v16s8_splat"
    pyFile := "Python/pystrhex.c"
    lineStart := 57
    lineEnd := 60
    params := ["x"]
    body := (.ret (.opaque "compound_lit" [])) }

def c_Python_pystrhex_c_v16s8_splat_L57_spec : Prop :=
  ∀ (h : CHeap) (a_x : CVal),
    callCFuncRet c_Python_pystrhex_c_v16s8_splat_L57_fn [a_x] h = (.opaque "compound_lit" [])

theorem c_Python_pystrhex_c_v16s8_splat_L57_thm : c_Python_pystrhex_c_v16s8_splat_L57_spec := by unfold c_Python_pystrhex_c_v16s8_splat_L57_spec c_Python_pystrhex_c_v16s8_splat_L57_fn; c_wp

/-- Mirror of `Python/pystrhex.c:256-259` (`_Py_strhex`). -/
def c_Python_pystrhex_c__Py_strhex_L256_fn : CFunc :=
  { name := "_Py_strhex"
    pyFile := "Python/pystrhex.c"
    lineStart := 256
    lineEnd := 259
    params := ["argbuf", "arglen"]
    body := (.ret (.call "_Py_strhex_impl" [(.var "argbuf"), (.var "arglen"), (.int 0), (.int 0), (.int 0)])) }

def c_Python_pystrhex_c__Py_strhex_L256_spec : Prop :=
  ∀ (h : CHeap) (a_argbuf : CVal) (a_arglen : CVal),
    callCFuncRet c_Python_pystrhex_c__Py_strhex_L256_fn [a_argbuf, a_arglen] h = (defaultCEnv "_Py_strhex_impl" [a_argbuf, a_arglen, (.int 0), (.int 0), (.int 0)] h).1

theorem c_Python_pystrhex_c__Py_strhex_L256_thm : c_Python_pystrhex_c__Py_strhex_L256_spec := by unfold c_Python_pystrhex_c__Py_strhex_L256_spec c_Python_pystrhex_c__Py_strhex_L256_fn; c_wp

/-- Mirror of `Python/pystrhex.c:263-266` (`_Py_strhex_bytes`). -/
def c_Python_pystrhex_c__Py_strhex_bytes_L263_fn : CFunc :=
  { name := "_Py_strhex_bytes"
    pyFile := "Python/pystrhex.c"
    lineStart := 263
    lineEnd := 266
    params := ["argbuf", "arglen"]
    body := (.ret (.call "_Py_strhex_impl" [(.var "argbuf"), (.var "arglen"), (.int 0), (.int 0), (.int 1)])) }

def c_Python_pystrhex_c__Py_strhex_bytes_L263_spec : Prop :=
  ∀ (h : CHeap) (a_argbuf : CVal) (a_arglen : CVal),
    callCFuncRet c_Python_pystrhex_c__Py_strhex_bytes_L263_fn [a_argbuf, a_arglen] h = (defaultCEnv "_Py_strhex_impl" [a_argbuf, a_arglen, (.int 0), (.int 0), (.int 1)] h).1

theorem c_Python_pystrhex_c__Py_strhex_bytes_L263_thm : c_Python_pystrhex_c__Py_strhex_bytes_L263_spec := by unfold c_Python_pystrhex_c__Py_strhex_bytes_L263_spec c_Python_pystrhex_c__Py_strhex_bytes_L263_fn; c_wp

/-- Mirror of `Python/pystrhex.c:270-274` (`_Py_strhex_with_sep`). -/
def c_Python_pystrhex_c__Py_strhex_with_sep_L270_fn : CFunc :=
  { name := "_Py_strhex_with_sep"
    pyFile := "Python/pystrhex.c"
    lineStart := 270
    lineEnd := 274
    params := ["argbuf", "arglen", "sep", "bytes_per_group"]
    body := (.ret (.call "_Py_strhex_impl" [(.var "argbuf"), (.var "arglen"), (.var "sep"), (.var "bytes_per_group"), (.int 0)])) }

def c_Python_pystrhex_c__Py_strhex_with_sep_L270_spec : Prop :=
  ∀ (h : CHeap) (a_argbuf : CVal) (a_arglen : CVal) (a_sep : CVal) (a_bytes_per_group : CVal),
    callCFuncRet c_Python_pystrhex_c__Py_strhex_with_sep_L270_fn [a_argbuf, a_arglen, a_sep, a_bytes_per_group] h = (defaultCEnv "_Py_strhex_impl" [a_argbuf, a_arglen, a_sep, a_bytes_per_group, (.int 0)] h).1

theorem c_Python_pystrhex_c__Py_strhex_with_sep_L270_thm : c_Python_pystrhex_c__Py_strhex_with_sep_L270_spec := by unfold c_Python_pystrhex_c__Py_strhex_with_sep_L270_spec c_Python_pystrhex_c__Py_strhex_with_sep_L270_fn; c_wp

/-- Mirror of `Python/pystrhex.c:278-282` (`_Py_strhex_bytes_with_sep`). -/
def c_Python_pystrhex_c__Py_strhex_bytes_with_sep_L278_fn : CFunc :=
  { name := "_Py_strhex_bytes_with_sep"
    pyFile := "Python/pystrhex.c"
    lineStart := 278
    lineEnd := 282
    params := ["argbuf", "arglen", "sep", "bytes_per_group"]
    body := (.ret (.call "_Py_strhex_impl" [(.var "argbuf"), (.var "arglen"), (.var "sep"), (.var "bytes_per_group"), (.int 1)])) }

def c_Python_pystrhex_c__Py_strhex_bytes_with_sep_L278_spec : Prop :=
  ∀ (h : CHeap) (a_argbuf : CVal) (a_arglen : CVal) (a_sep : CVal) (a_bytes_per_group : CVal),
    callCFuncRet c_Python_pystrhex_c__Py_strhex_bytes_with_sep_L278_fn [a_argbuf, a_arglen, a_sep, a_bytes_per_group] h = (defaultCEnv "_Py_strhex_impl" [a_argbuf, a_arglen, a_sep, a_bytes_per_group, (.int 1)] h).1

theorem c_Python_pystrhex_c__Py_strhex_bytes_with_sep_L278_thm : c_Python_pystrhex_c__Py_strhex_bytes_with_sep_L278_spec := by unfold c_Python_pystrhex_c__Py_strhex_bytes_with_sep_L278_spec c_Python_pystrhex_c__Py_strhex_bytes_with_sep_L278_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/code_objects.c:132-139` (`read_byte`). -/
def c_Modules__remote_debugging_code_objects_c_read_byte_L132_fn : CFunc :=
  { name := "read_byte"
    pyFile := "Modules/_remote_debugging/code_objects.c"
    lineStart := 132
    lineEnd := 139
    params := ["ptr", "end", "out"]
    body := (.seq (.ifElse (.binop .ge (.unop .deref (.var "ptr")) (.var "end")) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.unop .deref (.binop .add (.unop .deref (.var "ptr")) (.int 1)))) (.ret (.int 0)))) }

def c_Modules__remote_debugging_code_objects_c_read_byte_L132_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_end : CVal) (a_out : CVal),
    (((evalBinOp .ge (evalUnOp .deref a_ptr) a_end)).truthy = true → (callCFuncRet c_Modules__remote_debugging_code_objects_c_read_byte_L132_fn [a_ptr, a_end, a_out] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .ge (evalUnOp .deref a_ptr) a_end)).truthy = false → (callCFuncRet c_Modules__remote_debugging_code_objects_c_read_byte_L132_fn [a_ptr, a_end, a_out] h = (.int 0)))

theorem c_Modules__remote_debugging_code_objects_c_read_byte_L132_thm : c_Modules__remote_debugging_code_objects_c_read_byte_L132_spec := by unfold c_Modules__remote_debugging_code_objects_c_read_byte_L132_spec c_Modules__remote_debugging_code_objects_c_read_byte_L132_fn; c_wp

/-- Mirror of `Modules/_remote_debugging/code_objects.c:165-177` (`scan_signed_varint`). -/
def c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_fn : CFunc :=
  { name := "scan_signed_varint"
    pyFile := "Modules/_remote_debugging/code_objects.c"
    lineStart := 165
    lineEnd := 177
    params := ["ptr", "end"]
    body := (.seq (.callAssign "uval" "scan_varint" [(.var "ptr"), (.var "end")]) (.seq (.ifElse (.binop .lt (.var "uval") (.int 0)) (.ret (.binop .sub (.unop .neg (.int 2147483647)) (.int 1))) .nop) (.ifElse (.binop .band (.var "uval") (.int 1)) (.ret (.unop .neg (.binop .shr (.var "uval") (.int 1)))) (.ret (.binop .shr (.var "uval") (.int 1)))))) }

def c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_spec : Prop :=
  ∀ (h : CHeap) (a_ptr : CVal) (a_end : CVal),
    (((evalBinOp .lt (defaultCEnv "scan_varint" [a_ptr, a_end] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_fn [a_ptr, a_end] h = (evalBinOp .sub (evalUnOp .neg (.int 2147483647)) (.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "scan_varint" [a_ptr, a_end] h).1 (.int 0))).truthy = false → ((evalBinOp .band (defaultCEnv "scan_varint" [a_ptr, a_end] h).1 (.int 1))).truthy = true → (callCFuncRet c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_fn [a_ptr, a_end] h = (evalUnOp .neg (evalBinOp .shr (defaultCEnv "scan_varint" [a_ptr, a_end] h).1 (.int 1))))) ∧
    (((evalBinOp .lt (defaultCEnv "scan_varint" [a_ptr, a_end] h).1 (.int 0))).truthy = false → ((evalBinOp .band (defaultCEnv "scan_varint" [a_ptr, a_end] h).1 (.int 1))).truthy = false → (callCFuncRet c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_fn [a_ptr, a_end] h = (evalBinOp .shr (defaultCEnv "scan_varint" [a_ptr, a_end] h).1 (.int 1))))

theorem c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_thm : c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_spec := by unfold c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_spec c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:134-138` (`_tracemalloc_get_traceback_limit_impl`). -/
def c_Modules__tracemalloc_c__tracemalloc_get_traceback_limit_impl_L134_fn : CFunc :=
  { name := "_tracemalloc_get_traceback_limit_impl"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 134
    lineEnd := 138
    params := ["module"]
    body := (.ret (.call "PyLong_FromLong" [(.call "_PyTraceMalloc_GetTracebackLimit" [])])) }

def c_Modules__tracemalloc_c__tracemalloc_get_traceback_limit_impl_L134_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__tracemalloc_c__tracemalloc_get_traceback_limit_impl_L134_fn [a_module] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "_PyTraceMalloc_GetTracebackLimit" [] h).1] (defaultCEnv "_PyTraceMalloc_GetTracebackLimit" [] h).2).1

theorem c_Modules__tracemalloc_c__tracemalloc_get_traceback_limit_impl_L134_thm : c_Modules__tracemalloc_c__tracemalloc_get_traceback_limit_impl_L134_spec := by unfold c_Modules__tracemalloc_c__tracemalloc_get_traceback_limit_impl_L134_spec c_Modules__tracemalloc_c__tracemalloc_get_traceback_limit_impl_L134_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:149-153` (`_tracemalloc_get_tracemalloc_memory_impl`). -/
def c_Modules__tracemalloc_c__tracemalloc_get_tracemalloc_memory_impl_L149_fn : CFunc :=
  { name := "_tracemalloc_get_tracemalloc_memory_impl"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 149
    lineEnd := 153
    params := ["module"]
    body := (.ret (.call "PyLong_FromSize_t" [(.call "_PyTraceMalloc_GetMemory" [])])) }

def c_Modules__tracemalloc_c__tracemalloc_get_tracemalloc_memory_impl_L149_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__tracemalloc_c__tracemalloc_get_tracemalloc_memory_impl_L149_fn [a_module] h = (defaultCEnv "PyLong_FromSize_t" [(defaultCEnv "_PyTraceMalloc_GetMemory" [] h).1] (defaultCEnv "_PyTraceMalloc_GetMemory" [] h).2).1

theorem c_Modules__tracemalloc_c__tracemalloc_get_tracemalloc_memory_impl_L149_thm : c_Modules__tracemalloc_c__tracemalloc_get_tracemalloc_memory_impl_L149_spec := by unfold c_Modules__tracemalloc_c__tracemalloc_get_tracemalloc_memory_impl_L149_spec c_Modules__tracemalloc_c__tracemalloc_get_tracemalloc_memory_impl_L149_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:166-170` (`_tracemalloc_get_traced_memory_impl`). -/
def c_Modules__tracemalloc_c__tracemalloc_get_traced_memory_impl_L166_fn : CFunc :=
  { name := "_tracemalloc_get_traced_memory_impl"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 166
    lineEnd := 170
    params := ["module"]
    body := (.ret (.call "_PyTraceMalloc_GetTracedMemory" [])) }

def c_Modules__tracemalloc_c__tracemalloc_get_traced_memory_impl_L166_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__tracemalloc_c__tracemalloc_get_traced_memory_impl_L166_fn [a_module] h = (defaultCEnv "_PyTraceMalloc_GetTracedMemory" [] h).1

theorem c_Modules__tracemalloc_c__tracemalloc_get_traced_memory_impl_L166_thm : c_Modules__tracemalloc_c__tracemalloc_get_traced_memory_impl_L166_spec := by unfold c_Modules__tracemalloc_c__tracemalloc_get_traced_memory_impl_L166_spec c_Modules__tracemalloc_c__tracemalloc_get_traced_memory_impl_L166_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:183-188` (`_tracemalloc_reset_peak_impl`). -/
def c_Modules__tracemalloc_c__tracemalloc_reset_peak_impl_L183_fn : CFunc :=
  { name := "_tracemalloc_reset_peak_impl"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 183
    lineEnd := 188
    params := ["module"]
    body := (.seq (.exprStmt (.call "_PyTraceMalloc_ResetPeak" [])) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__tracemalloc_c__tracemalloc_reset_peak_impl_L183_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__tracemalloc_c__tracemalloc_reset_peak_impl_L183_fn [a_module] h = (.opaque "Py_None" [])

theorem c_Modules__tracemalloc_c__tracemalloc_reset_peak_impl_L183_thm : c_Modules__tracemalloc_c__tracemalloc_reset_peak_impl_L183_spec := by unfold c_Modules__tracemalloc_c__tracemalloc_reset_peak_impl_L183_spec c_Modules__tracemalloc_c__tracemalloc_reset_peak_impl_L183_fn; c_wp

/-- Mirror of `Modules/_zstd/decompressor.c:647-658` (`_zstd_ZstdDecompressor_decompress_impl`). -/
def c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_decompress_impl_L647_fn : CFunc :=
  { name := "_zstd_ZstdDecompressor_decompress_impl"
    pyFile := "Modules/_zstd/decompressor.c"
    lineStart := 647
    lineEnd := 658
    params := ["self", "data", "max_length"]
    body := (.seq (.exprStmt (.call "_PyMutex_Lock" [(.unop .addr (.field (.var "self") "lock"))])) (.seq (.callAssign "ret" "stream_decompress_lock_held" [(.var "self"), (.var "data"), (.var "max_length")]) (.seq (.exprStmt (.call "_PyMutex_Unlock" [(.unop .addr (.field (.var "self") "lock"))])) (.ret (.var "ret"))))) }

def c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_decompress_impl_L647_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_data : CVal) (a_max_length : CVal),
    callCFuncRet c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_decompress_impl_L647_fn [(.ptr o_self), a_data, a_max_length] h = (defaultCEnv "stream_decompress_lock_held" [(.ptr o_self), a_data, a_max_length] (defaultCEnv "_PyMutex_Lock" [(evalUnOp .addr (h.fields o_self "lock"))] h).2).1

theorem c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_decompress_impl_L647_thm : c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_decompress_impl_L647_spec := by unfold c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_decompress_impl_L647_spec c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_decompress_impl_L647_fn; c_wp

/-- Mirror of `Objects/floatobject.c:535-539` (`float_hash`). -/
def c_Objects_floatobject_c_float_hash_L535_fn : CFunc :=
  { name := "float_hash"
    pyFile := "Objects/floatobject.c"
    lineStart := 535
    lineEnd := 539
    params := ["op"]
    body := (.seq (.assignLocal "v" (.var "op")) (.ret (.call "_Py_HashDouble" [(.var "op"), (.field (.var "v") "ob_fval")]))) }

def c_Objects_floatobject_c_float_hash_L535_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Objects_floatobject_c_float_hash_L535_fn [(.ptr o_op)] h = (defaultCEnv "_Py_HashDouble" [(.ptr o_op), (h.fields o_op "ob_fval")] h).1

theorem c_Objects_floatobject_c_float_hash_L535_thm : c_Objects_floatobject_c_float_hash_L535_spec := by unfold c_Objects_floatobject_c_float_hash_L535_spec c_Objects_floatobject_c_float_hash_L535_fn; c_wp

/-- Mirror of `Objects/floatobject.c:1725-1741` (`float___format___impl`). -/
def c_Objects_floatobject_c_float___format___impl_L1725_fn : CFunc :=
  { name := "float___format___impl"
    pyFile := "Objects/floatobject.c"
    lineStart := 1725
    lineEnd := 1741
    params := ["self", "format_spec"]
    body := (.seq (.exprStmt (.call "_PyUnicodeWriter_Init" [(.unop .addr (.var "writer"))])) (.seq (.callAssign "ret" "_PyFloat_FormatAdvancedWriter" [(.unop .addr (.var "writer")), (.var "self"), (.var "format_spec"), (.int 0), (.call "PyUnicode_GET_LENGTH" [(.var "format_spec")])]) (.seq (.ifElse (.binop .eq (.var "ret") (.unop .neg (.int 1))) (.seq (.exprStmt (.call "_PyUnicodeWriter_Dealloc" [(.unop .addr (.var "writer"))])) (.ret (.int 0))) .nop) (.ret (.call "_PyUnicodeWriter_Finish" [(.unop .addr (.var "writer"))]))))) }

def c_Objects_floatobject_c_float___format___impl_L1725_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_format_spec : CVal),
    (((evalBinOp .eq (defaultCEnv "_PyFloat_FormatAdvancedWriter" [(evalUnOp .addr .null), a_self, a_format_spec, (.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).2).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Objects_floatobject_c_float___format___impl_L1725_fn [a_self, a_format_spec] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "_PyFloat_FormatAdvancedWriter" [(evalUnOp .addr .null), a_self, a_format_spec, (.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).2).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Objects_floatobject_c_float___format___impl_L1725_fn [a_self, a_format_spec] h = (defaultCEnv "_PyUnicodeWriter_Finish" [(evalUnOp .addr .null)] (defaultCEnv "_PyFloat_FormatAdvancedWriter" [(evalUnOp .addr .null), a_self, a_format_spec, (.int 0), (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).1] (defaultCEnv "PyUnicode_GET_LENGTH" [a_format_spec] (defaultCEnv "_PyUnicodeWriter_Init" [(evalUnOp .addr .null)] h).2).2).2).1))

theorem c_Objects_floatobject_c_float___format___impl_L1725_thm : c_Objects_floatobject_c_float___format___impl_L1725_spec := by unfold c_Objects_floatobject_c_float___format___impl_L1725_spec c_Objects_floatobject_c_float___format___impl_L1725_fn; c_wp

/-- Mirror of `Objects/templateobject.c:304-314` (`_PyTemplate_Concat`). -/
def c_Objects_templateobject_c__PyTemplate_Concat_L304_fn : CFunc :=
  { name := "_PyTemplate_Concat"
    pyFile := "Objects/templateobject.c"
    lineStart := 304
    lineEnd := 314
    params := ["self", "other"]
    body := (.seq (.ifElse (.binop .and (.call "_Py_IS_TYPE_impl" [(.var "self"), (.unop .addr (.var "_PyTemplate_Type"))]) (.call "_Py_IS_TYPE_impl" [(.var "other"), (.unop .addr (.var "_PyTemplate_Type"))])) (.ret (.call "template_concat_templates" [(.var "self"), (.var "other")])) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "can only concatenate string.templatelib.Template (not \\\"%T\\\") to string.template"), (.var "other")])) (.ret (.int 0)))) }

def c_Objects_templateobject_c__PyTemplate_Concat_L304_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_other : CVal),
    (((evalBinOp .and (defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr .null)] h).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr .null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr .null)] h).2).1)).truthy = true → (callCFuncRet c_Objects_templateobject_c__PyTemplate_Concat_L304_fn [a_self, a_other] h = (defaultCEnv "template_concat_templates" [a_self, a_other] (defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr .null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr .null)] h).2).2).1)) ∧
    (((evalBinOp .and (defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr .null)] h).1 (defaultCEnv "_Py_IS_TYPE_impl" [a_other, (evalUnOp .addr .null)] (defaultCEnv "_Py_IS_TYPE_impl" [a_self, (evalUnOp .addr .null)] h).2).1)).truthy = false → ((callCFuncHeap c_Objects_templateobject_c__PyTemplate_Concat_L304_fn [a_self, a_other] h).exc.isSome = true ∧ callCFuncRet c_Objects_templateobject_c__PyTemplate_Concat_L304_fn [a_self, a_other] h = (.int 0)))

theorem c_Objects_templateobject_c__PyTemplate_Concat_L304_thm : c_Objects_templateobject_c__PyTemplate_Concat_L304_spec := by unfold c_Objects_templateobject_c__PyTemplate_Concat_L304_spec c_Objects_templateobject_c__PyTemplate_Concat_L304_fn; c_wp

/-- Mirror of `Objects/unicode_writer.c:90-101` (`_PyUnicodeWriter_Init`). -/
def c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_fn : CFunc :=
  { name := "_PyUnicodeWriter_Init"
    pyFile := "Objects/unicode_writer.c"
    lineStart := 90
    lineEnd := 101
    params := ["writer"]
    body := (.seq (.exprStmt (.call "memset" [(.var "writer"), (.int 0), (.opaque "sizeof_" [])])) (.seq (.assignField (.var "writer") "min_char" (.int 127)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "writer") "kind") (.int 0))])) (.exprStmt (.call "__cwp_assert" [(.binop .lt (.field (.var "writer") "kind") (.var "PyUnicode_1BYTE_KIND"))]))))) }

def c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_spec : Prop :=
  ∀ (h : CHeap) (o_writer : Nat),
    (callCFuncHeap c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_fn [(.ptr o_writer)] h).fields = (((defaultCEnv "memset" [(.ptr o_writer), (.int 0), (.opaque "sizeof_" [])] h).2.setField o_writer "min_char" (.int 127))).fields ∧
    (callCFuncHeap c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_fn [(.ptr o_writer)] h).exc = (((defaultCEnv "memset" [(.ptr o_writer), (.int 0), (.opaque "sizeof_" [])] h).2.setField o_writer "min_char" (.int 127))).exc

theorem c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_thm : c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_spec := by unfold c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_spec c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_fn; c_wp

/-- Mirror of `Objects/unicode_writer.c:147-156` (`_PyUnicodeWriter_InitWithBuffer`). -/
def c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_fn : CFunc :=
  { name := "_PyUnicodeWriter_InitWithBuffer"
    pyFile := "Objects/unicode_writer.c"
    lineStart := 147
    lineEnd := 156
    params := ["writer", "buffer"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyUnstable_Object_IsUniquelyReferenced" [(.var "buffer")])])) (.seq (.exprStmt (.call "memset" [(.var "writer"), (.int 0), (.opaque "sizeof_" [])])) (.seq (.assignField (.var "writer") "buffer" (.var "buffer")) (.seq (.exprStmt (.call "_PyUnicodeWriter_Update" [(.var "writer")])) (.seq (.assignField (.var "writer") "min_length" (.field (.var "writer") "size")) (.exprStmt (.call "__cwp_assert" [(.call "_PyUnicodeWriter_CanWrite" [(.var "writer")])]))))))) }

def c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_spec : Prop :=
  ∀ (h : CHeap) (o_writer : Nat) (a_buffer : CVal),
    (callCFuncHeap c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_fn [(.ptr o_writer), a_buffer] h).fields = (((defaultCEnv "_PyUnicodeWriter_Update" [(.ptr o_writer)] ((defaultCEnv "memset" [(.ptr o_writer), (.int 0), (.opaque "sizeof_" [])] h).2.setField o_writer "buffer" a_buffer)).2.setField o_writer "min_length" ((defaultCEnv "_PyUnicodeWriter_Update" [(.ptr o_writer)] ((defaultCEnv "memset" [(.ptr o_writer), (.int 0), (.opaque "sizeof_" [])] h).2.setField o_writer "buffer" a_buffer)).2.fields o_writer "size"))).fields ∧
    (callCFuncHeap c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_fn [(.ptr o_writer), a_buffer] h).exc = (((defaultCEnv "_PyUnicodeWriter_Update" [(.ptr o_writer)] ((defaultCEnv "memset" [(.ptr o_writer), (.int 0), (.opaque "sizeof_" [])] h).2.setField o_writer "buffer" a_buffer)).2.setField o_writer "min_length" ((defaultCEnv "_PyUnicodeWriter_Update" [(.ptr o_writer)] ((defaultCEnv "memset" [(.ptr o_writer), (.int 0), (.opaque "sizeof_" [])] h).2.setField o_writer "buffer" a_buffer)).2.fields o_writer "size"))).exc

theorem c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_thm : c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_spec := by unfold c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_spec c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_fn; c_wp

/-- Mirror of `Python/perf_jit_trampoline.c:150-165` (`GetElfMachineArchitecture`). -/
def c_Python_perf_jit_trampoline_c_GetElfMachineArchitecture_L150_fn : CFunc :=
  { name := "GetElfMachineArchitecture"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 150
    lineEnd := 165
    params := []
    body := (.ret (.int 62)) }

def c_Python_perf_jit_trampoline_c_GetElfMachineArchitecture_L150_spec : Prop :=
  ∀ (h : CHeap),
    callCFuncRet c_Python_perf_jit_trampoline_c_GetElfMachineArchitecture_L150_fn [] h = (.int 62)

theorem c_Python_perf_jit_trampoline_c_GetElfMachineArchitecture_L150_thm : c_Python_perf_jit_trampoline_c_GetElfMachineArchitecture_L150_spec := by unfold c_Python_perf_jit_trampoline_c_GetElfMachineArchitecture_L150_spec c_Python_perf_jit_trampoline_c_GetElfMachineArchitecture_L150_fn; c_wp

/-- Mirror of `Python/perf_jit_trampoline.c:310-335` (`get_current_monotonic_ticks`). -/
def c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_fn : CFunc :=
  { name := "get_current_monotonic_ticks"
    pyFile := "Python/perf_jit_trampoline.c"
    lineStart := 310
    lineEnd := 335
    params := []
    body := (.seq (.ifElse (.binop .ne (.call "clock_gettime" [(.int 1), (.unop .addr (.var "ts"))]) (.int 0)) (.seq (.exprStmt (.call "__builtin_unreachable" [])) (.ret (.int 0))) .nop) (.seq (.assignLocal "result" (.field (.var "ts") "tv_sec")) (.seq (.assignLocal "result" (.binop .mul (.var "result") (.var "nanoseconds_per_second"))) (.seq (.assignLocal "result" (.binop .add (.var "result") (.field (.var "ts") "tv_nsec"))) (.ret (.var "result")))))) }

def c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_spec : Prop :=
  ∀ (h : CHeap),
    (((evalBinOp .ne (defaultCEnv "clock_gettime" [(.int 1), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_fn [] h = (.int 0))) ∧
    (((evalBinOp .ne (defaultCEnv "clock_gettime" [(.int 1), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_fn [] h = (evalBinOp .add (evalBinOp .mul (match .null with | CVal.ptr o => (defaultCEnv "clock_gettime" [(.int 1), (evalUnOp .addr .null)] h).2.fields o "tv_sec" | v => CVal.opaque "field:tv_sec" [v]) .null) (match .null with | CVal.ptr o => (defaultCEnv "clock_gettime" [(.int 1), (evalUnOp .addr .null)] h).2.fields o "tv_nsec" | v => CVal.opaque "field:tv_nsec" [v]))))

theorem c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_thm : c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_spec := by unfold c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_spec c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_fn; c_wp

/-- Mirror of `Modules/_sqlite/row.c:102-107` (`pysqlite_row_item`). -/
def c_Modules__sqlite_row_c_pysqlite_row_item_L102_fn : CFunc :=
  { name := "pysqlite_row_item"
    pyFile := "Modules/_sqlite/row.c"
    lineStart := 102
    lineEnd := 107
    params := ["op", "idx"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "item" "PyTuple_GetItem" [(.field (.var "self") "data"), (.var "idx")]) (.ret (.call "_Py_XNewRef" [(.var "item")])))) }

def c_Modules__sqlite_row_c_pysqlite_row_item_L102_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_idx : CVal),
    callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_item_L102_fn [(.ptr o_op), a_idx] h = (defaultCEnv "_Py_XNewRef" [(defaultCEnv "PyTuple_GetItem" [(h.fields o_op "data"), a_idx] h).1] (defaultCEnv "PyTuple_GetItem" [(h.fields o_op "data"), a_idx] h).2).1

theorem c_Modules__sqlite_row_c_pysqlite_row_item_L102_thm : c_Modules__sqlite_row_c_pysqlite_row_item_L102_spec := by unfold c_Modules__sqlite_row_c_pysqlite_row_item_L102_spec c_Modules__sqlite_row_c_pysqlite_row_item_L102_fn; c_wp

/-- Mirror of `Modules/_sqlite/row.c:187-191` (`pysqlite_row_length`). -/
def c_Modules__sqlite_row_c_pysqlite_row_length_L187_fn : CFunc :=
  { name := "pysqlite_row_length"
    pyFile := "Modules/_sqlite/row.c"
    lineStart := 187
    lineEnd := 191
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyTuple_GET_SIZE" [(.field (.var "self") "data")]))) }

def c_Modules__sqlite_row_c_pysqlite_row_length_L187_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_length_L187_fn [(.ptr o_op)] h = (defaultCEnv "PyTuple_GET_SIZE" [(h.fields o_op "data")] h).1

theorem c_Modules__sqlite_row_c_pysqlite_row_length_L187_thm : c_Modules__sqlite_row_c_pysqlite_row_length_L187_spec := by unfold c_Modules__sqlite_row_c_pysqlite_row_length_L187_spec c_Modules__sqlite_row_c_pysqlite_row_length_L187_fn; c_wp

/-- Mirror of `Modules/_sqlite/row.c:225-229` (`pysqlite_iter`). -/
def c_Modules__sqlite_row_c_pysqlite_iter_L225_fn : CFunc :=
  { name := "pysqlite_iter"
    pyFile := "Modules/_sqlite/row.c"
    lineStart := 225
    lineEnd := 229
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyObject_GetIter" [(.field (.var "self") "data")]))) }

def c_Modules__sqlite_row_c_pysqlite_iter_L225_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    callCFuncRet c_Modules__sqlite_row_c_pysqlite_iter_L225_fn [(.ptr o_op)] h = (defaultCEnv "PyObject_GetIter" [(h.fields o_op "data")] h).1

theorem c_Modules__sqlite_row_c_pysqlite_iter_L225_thm : c_Modules__sqlite_row_c_pysqlite_iter_L225_spec := by unfold c_Modules__sqlite_row_c_pysqlite_iter_L225_spec c_Modules__sqlite_row_c_pysqlite_iter_L225_fn; c_wp

/-- Mirror of `Modules/_sqlite/row.c:232-244` (`pysqlite_row_hash`). -/
def c_Modules__sqlite_row_c_pysqlite_row_hash_L232_fn : CFunc :=
  { name := "pysqlite_row_hash"
    pyFile := "Modules/_sqlite/row.c"
    lineStart := 232
    lineEnd := 244
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.callAssign "hash_description" "PyObject_Hash" [(.field (.var "self") "description")]) (.seq (.ifElse (.binop .eq (.var "hash_description") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "hash_data" "PyObject_Hash" [(.field (.var "self") "data")]) (.seq (.ifElse (.binop .eq (.var "hash_data") (.unop .neg (.int 1))) (.ret (.unop .neg (.int 1))) .nop) (.ret (.binop .bxor (.var "hash_description") (.var "hash_data")))))))) }

def c_Modules__sqlite_row_c_pysqlite_row_hash_L232_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_hash_L232_fn [(.ptr o_op)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Hash" [((defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).2.fields o_op "data")] (defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).2).1 (evalUnOp .neg (.int 1)))).truthy = true → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_hash_L232_fn [(.ptr o_op)] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).1 (evalUnOp .neg (.int 1)))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyObject_Hash" [((defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).2.fields o_op "data")] (defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).2).1 (evalUnOp .neg (.int 1)))).truthy = false → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_hash_L232_fn [(.ptr o_op)] h = (evalBinOp .bxor (defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).1 (defaultCEnv "PyObject_Hash" [((defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).2.fields o_op "data")] (defaultCEnv "PyObject_Hash" [(h.fields o_op "description")] h).2).1)))

theorem c_Modules__sqlite_row_c_pysqlite_row_hash_L232_thm : c_Modules__sqlite_row_c_pysqlite_row_hash_L232_spec := by unfold c_Modules__sqlite_row_c_pysqlite_row_hash_L232_spec c_Modules__sqlite_row_c_pysqlite_row_hash_L232_fn; c_wp

/-- Mirror of `Modules/_sqlite/row.c:298-307` (`pysqlite_row_setup_types`). -/
def c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_fn : CFunc :=
  { name := "pysqlite_row_setup_types"
    pyFile := "Modules/_sqlite/row.c"
    lineStart := 298
    lineEnd := 307
    params := ["module"]
    body := (.seq (.callAssign "type" "PyType_FromModuleAndSpec" [(.var "module"), (.unop .addr (.var "row_spec")), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "type") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "state" "pysqlite_get_state" [(.var "module")]) (.seq (.assignField (.var "state") "RowType" (.var "type")) (.ret (.int 0)))))) }

def c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_fn [a_module] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "PyType_FromModuleAndSpec" [a_module, (evalUnOp .addr .null), (.int 0)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_fn [a_module] h = (.int 0)))

theorem c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_thm : c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_spec := by unfold c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_spec c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:21-25` (`_tracemalloc_is_tracing_impl`). -/
def c_Modules__tracemalloc_c__tracemalloc_is_tracing_impl_L21_fn : CFunc :=
  { name := "_tracemalloc_is_tracing_impl"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 21
    lineEnd := 25
    params := ["module"]
    body := (.ret (.call "PyBool_FromLong" [(.call "_PyTraceMalloc_IsTracing" [])])) }

def c_Modules__tracemalloc_c__tracemalloc_is_tracing_impl_L21_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__tracemalloc_c__tracemalloc_is_tracing_impl_L21_fn [a_module] h = (defaultCEnv "PyBool_FromLong" [(defaultCEnv "_PyTraceMalloc_IsTracing" [] h).1] (defaultCEnv "_PyTraceMalloc_IsTracing" [] h).2).1

theorem c_Modules__tracemalloc_c__tracemalloc_is_tracing_impl_L21_thm : c_Modules__tracemalloc_c__tracemalloc_is_tracing_impl_L21_spec := by unfold c_Modules__tracemalloc_c__tracemalloc_is_tracing_impl_L21_spec c_Modules__tracemalloc_c__tracemalloc_is_tracing_impl_L21_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:35-40` (`_tracemalloc_clear_traces_impl`). -/
def c_Modules__tracemalloc_c__tracemalloc_clear_traces_impl_L35_fn : CFunc :=
  { name := "_tracemalloc_clear_traces_impl"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 35
    lineEnd := 40
    params := ["module"]
    body := (.seq (.exprStmt (.call "_PyTraceMalloc_ClearTraces" [])) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__tracemalloc_c__tracemalloc_clear_traces_impl_L35_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__tracemalloc_c__tracemalloc_clear_traces_impl_L35_fn [a_module] h = (.opaque "Py_None" [])

theorem c_Modules__tracemalloc_c__tracemalloc_clear_traces_impl_L35_thm : c_Modules__tracemalloc_c__tracemalloc_clear_traces_impl_L35_spec := by unfold c_Modules__tracemalloc_c__tracemalloc_clear_traces_impl_L35_spec c_Modules__tracemalloc_c__tracemalloc_clear_traces_impl_L35_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:55-59` (`_tracemalloc__get_traces_impl`). -/
def c_Modules__tracemalloc_c__tracemalloc__get_traces_impl_L55_fn : CFunc :=
  { name := "_tracemalloc__get_traces_impl"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 55
    lineEnd := 59
    params := ["module"]
    body := (.ret (.call "_PyTraceMalloc_GetTraces" [])) }

def c_Modules__tracemalloc_c__tracemalloc__get_traces_impl_L55_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__tracemalloc_c__tracemalloc__get_traces_impl_L55_fn [a_module] h = (defaultCEnv "_PyTraceMalloc_GetTraces" [] h).1

theorem c_Modules__tracemalloc_c__tracemalloc__get_traces_impl_L55_thm : c_Modules__tracemalloc_c__tracemalloc__get_traces_impl_L55_spec := by unfold c_Modules__tracemalloc_c__tracemalloc__get_traces_impl_L55_spec c_Modules__tracemalloc_c__tracemalloc__get_traces_impl_L55_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:77-81` (`_tracemalloc__get_object_traceback`). -/
def c_Modules__tracemalloc_c__tracemalloc__get_object_traceback_L77_fn : CFunc :=
  { name := "_tracemalloc__get_object_traceback"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 77
    lineEnd := 81
    params := ["module", "obj"]
    body := (.ret (.call "_PyTraceMalloc_GetObjectTraceback" [(.var "obj")])) }

def c_Modules__tracemalloc_c__tracemalloc__get_object_traceback_L77_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_obj : CVal),
    callCFuncRet c_Modules__tracemalloc_c__tracemalloc__get_object_traceback_L77_fn [a_module, a_obj] h = (defaultCEnv "_PyTraceMalloc_GetObjectTraceback" [a_obj] h).1

theorem c_Modules__tracemalloc_c__tracemalloc__get_object_traceback_L77_thm : c_Modules__tracemalloc_c__tracemalloc__get_object_traceback_L77_spec := by unfold c_Modules__tracemalloc_c__tracemalloc__get_object_traceback_L77_spec c_Modules__tracemalloc_c__tracemalloc__get_object_traceback_L77_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:97-104` (`_tracemalloc_start_impl`). -/
def c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_fn : CFunc :=
  { name := "_tracemalloc_start_impl"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 97
    lineEnd := 104
    params := ["module", "nframe"]
    body := (.seq (.ifElse (.binop .lt (.call "_PyTraceMalloc_Start" [(.var "nframe")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_nframe : CVal),
    (((evalBinOp .lt (defaultCEnv "_PyTraceMalloc_Start" [a_nframe] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_fn [a_module, a_nframe] h = (.int 0))) ∧
    (((evalBinOp .lt (defaultCEnv "_PyTraceMalloc_Start" [a_nframe] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_fn [a_module, a_nframe] h = (.opaque "Py_None" [])))

theorem c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_thm : c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_spec := by unfold c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_spec c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_fn; c_wp

/-- Mirror of `Modules/_tracemalloc.c:116-121` (`_tracemalloc_stop_impl`). -/
def c_Modules__tracemalloc_c__tracemalloc_stop_impl_L116_fn : CFunc :=
  { name := "_tracemalloc_stop_impl"
    pyFile := "Modules/_tracemalloc.c"
    lineStart := 116
    lineEnd := 121
    params := ["module"]
    body := (.seq (.exprStmt (.call "_PyTraceMalloc_Stop" [])) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules__tracemalloc_c__tracemalloc_stop_impl_L116_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    callCFuncRet c_Modules__tracemalloc_c__tracemalloc_stop_impl_L116_fn [a_module] h = (.opaque "Py_None" [])

theorem c_Modules__tracemalloc_c__tracemalloc_stop_impl_L116_thm : c_Modules__tracemalloc_c__tracemalloc_stop_impl_L116_spec := by unfold c_Modules__tracemalloc_c__tracemalloc_stop_impl_L116_spec c_Modules__tracemalloc_c__tracemalloc_stop_impl_L116_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Python-interpconfig-c-config-dict-get-bool-L105"
    pyFile := "Python/interpconfig.c"
    pyFns := ["_config_dict_get_bool"]
    statement := "_config_dict_get_bool satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/interpconfig.c:105-121"
    status := .proven
    prop := ``c_Python_interpconfig_c__config_dict_get_bool_L105_spec
    thm := some ``c_Python_interpconfig_c__config_dict_get_bool_L105_thm },
  { id := "c-wp-Python-interpconfig-c-PyInterpreterConfig-InitFromDict-L229"
    pyFile := "Python/interpconfig.c"
    pyFns := ["_PyInterpreterConfig_InitFromDict"]
    statement := "_PyInterpreterConfig_InitFromDict satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/interpconfig.c:229-239"
    status := .proven
    prop := ``c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_spec
    thm := some ``c_Python_interpconfig_c__PyInterpreterConfig_InitFromDict_L229_thm },
  { id := "c-wp-Python-interpconfig-c-PyInterpreterConfig-UpdateFromDict-L242"
    pyFile := "Python/interpconfig.c"
    pyFns := ["_PyInterpreterConfig_UpdateFromDict"]
    statement := "_PyInterpreterConfig_UpdateFromDict satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/interpconfig.c:242-252"
    status := .proven
    prop := ``c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_spec
    thm := some ``c_Python_interpconfig_c__PyInterpreterConfig_UpdateFromDict_L242_thm },
  { id := "c-wp-Python-interpconfig-c-PyInterpreterConfig-InitFromState-L255"
    pyFile := "Python/interpconfig.c"
    pyFns := ["_PyInterpreterConfig_InitFromState"]
    statement := "_PyInterpreterConfig_InitFromState satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/interpconfig.c:255-274"
    status := .proven
    prop := ``c_Python_interpconfig_c__PyInterpreterConfig_InitFromState_L255_spec
    thm := some ``c_Python_interpconfig_c__PyInterpreterConfig_InitFromState_L255_thm },
  { id := "c-wp-Python-pystrhex-c-v16u8-splat-L51"
    pyFile := "Python/pystrhex.c"
    pyFns := ["v16u8_splat"]
    statement := "v16u8_splat satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystrhex.c:51-54"
    status := .proven
    prop := ``c_Python_pystrhex_c_v16u8_splat_L51_spec
    thm := some ``c_Python_pystrhex_c_v16u8_splat_L51_thm },
  { id := "c-wp-Python-pystrhex-c-v16s8-splat-L57"
    pyFile := "Python/pystrhex.c"
    pyFns := ["v16s8_splat"]
    statement := "v16s8_splat satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystrhex.c:57-60"
    status := .proven
    prop := ``c_Python_pystrhex_c_v16s8_splat_L57_spec
    thm := some ``c_Python_pystrhex_c_v16s8_splat_L57_thm },
  { id := "c-wp-Python-pystrhex-c-Py-strhex-L256"
    pyFile := "Python/pystrhex.c"
    pyFns := ["_Py_strhex"]
    statement := "_Py_strhex satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystrhex.c:256-259"
    status := .proven
    prop := ``c_Python_pystrhex_c__Py_strhex_L256_spec
    thm := some ``c_Python_pystrhex_c__Py_strhex_L256_thm },
  { id := "c-wp-Python-pystrhex-c-Py-strhex-bytes-L263"
    pyFile := "Python/pystrhex.c"
    pyFns := ["_Py_strhex_bytes"]
    statement := "_Py_strhex_bytes satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystrhex.c:263-266"
    status := .proven
    prop := ``c_Python_pystrhex_c__Py_strhex_bytes_L263_spec
    thm := some ``c_Python_pystrhex_c__Py_strhex_bytes_L263_thm },
  { id := "c-wp-Python-pystrhex-c-Py-strhex-with-sep-L270"
    pyFile := "Python/pystrhex.c"
    pyFns := ["_Py_strhex_with_sep"]
    statement := "_Py_strhex_with_sep satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystrhex.c:270-274"
    status := .proven
    prop := ``c_Python_pystrhex_c__Py_strhex_with_sep_L270_spec
    thm := some ``c_Python_pystrhex_c__Py_strhex_with_sep_L270_thm },
  { id := "c-wp-Python-pystrhex-c-Py-strhex-bytes-with-sep-L278"
    pyFile := "Python/pystrhex.c"
    pyFns := ["_Py_strhex_bytes_with_sep"]
    statement := "_Py_strhex_bytes_with_sep satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/pystrhex.c:278-282"
    status := .proven
    prop := ``c_Python_pystrhex_c__Py_strhex_bytes_with_sep_L278_spec
    thm := some ``c_Python_pystrhex_c__Py_strhex_bytes_with_sep_L278_thm },
  { id := "c-wp-Modules-remote-debugging-code-objects-c-read-byte-L132"
    pyFile := "Modules/_remote_debugging/code_objects.c"
    pyFns := ["read_byte"]
    statement := "read_byte satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_remote_debugging/code_objects.c:132-139"
    status := .proven
    prop := ``c_Modules__remote_debugging_code_objects_c_read_byte_L132_spec
    thm := some ``c_Modules__remote_debugging_code_objects_c_read_byte_L132_thm },
  { id := "c-wp-Modules-remote-debugging-code-objects-c-scan-signed-varint-L165"
    pyFile := "Modules/_remote_debugging/code_objects.c"
    pyFns := ["scan_signed_varint"]
    statement := "scan_signed_varint satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_remote_debugging/code_objects.c:165-177"
    status := .proven
    prop := ``c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_spec
    thm := some ``c_Modules__remote_debugging_code_objects_c_scan_signed_varint_L165_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-get-traceback-limit-impl-L134"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc_get_traceback_limit_impl"]
    statement := "_tracemalloc_get_traceback_limit_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_tracemalloc.c:134-138"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc_get_traceback_limit_impl_L134_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc_get_traceback_limit_impl_L134_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-get-tracemalloc-memory-impl-L149"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc_get_tracemalloc_memory_impl"]
    statement := "_tracemalloc_get_tracemalloc_memory_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_tracemalloc.c:149-153"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc_get_tracemalloc_memory_impl_L149_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc_get_tracemalloc_memory_impl_L149_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-get-traced-memory-impl-L166"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc_get_traced_memory_impl"]
    statement := "_tracemalloc_get_traced_memory_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_tracemalloc.c:166-170"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc_get_traced_memory_impl_L166_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc_get_traced_memory_impl_L166_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-reset-peak-impl-L183"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc_reset_peak_impl"]
    statement := "_tracemalloc_reset_peak_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_tracemalloc.c:183-188"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc_reset_peak_impl_L183_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc_reset_peak_impl_L183_thm },
  { id := "c-wp-Modules-zstd-decompressor-c-zstd-ZstdDecompressor-decompress-impl-L647"
    pyFile := "Modules/_zstd/decompressor.c"
    pyFns := ["_zstd_ZstdDecompressor_decompress_impl"]
    statement := "_zstd_ZstdDecompressor_decompress_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_zstd/decompressor.c:647-658"
    status := .proven
    prop := ``c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_decompress_impl_L647_spec
    thm := some ``c_Modules__zstd_decompressor_c__zstd_ZstdDecompressor_decompress_impl_L647_thm },
  { id := "c-wp-Objects-floatobject-c-float-hash-L535"
    pyFile := "Objects/floatobject.c"
    pyFns := ["float_hash"]
    statement := "float_hash satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/floatobject.c:535-539"
    status := .proven
    prop := ``c_Objects_floatobject_c_float_hash_L535_spec
    thm := some ``c_Objects_floatobject_c_float_hash_L535_thm },
  { id := "c-wp-Objects-floatobject-c-float-format-impl-L1725"
    pyFile := "Objects/floatobject.c"
    pyFns := ["float___format___impl"]
    statement := "float___format___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/floatobject.c:1725-1741"
    status := .proven
    prop := ``c_Objects_floatobject_c_float___format___impl_L1725_spec
    thm := some ``c_Objects_floatobject_c_float___format___impl_L1725_thm },
  { id := "c-wp-Objects-templateobject-c-PyTemplate-Concat-L304"
    pyFile := "Objects/templateobject.c"
    pyFns := ["_PyTemplate_Concat"]
    statement := "_PyTemplate_Concat satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/templateobject.c:304-314"
    status := .proven
    prop := ``c_Objects_templateobject_c__PyTemplate_Concat_L304_spec
    thm := some ``c_Objects_templateobject_c__PyTemplate_Concat_L304_thm },
  { id := "c-wp-Objects-unicode-writer-c-PyUnicodeWriter-Init-L90"
    pyFile := "Objects/unicode_writer.c"
    pyFns := ["_PyUnicodeWriter_Init"]
    statement := "_PyUnicodeWriter_Init satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/unicode_writer.c:90-101"
    status := .proven
    prop := ``c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_spec
    thm := some ``c_Objects_unicode_writer_c__PyUnicodeWriter_Init_L90_thm },
  { id := "c-wp-Objects-unicode-writer-c-PyUnicodeWriter-InitWithBuffer-L147"
    pyFile := "Objects/unicode_writer.c"
    pyFns := ["_PyUnicodeWriter_InitWithBuffer"]
    statement := "_PyUnicodeWriter_InitWithBuffer satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Objects/unicode_writer.c:147-156"
    status := .proven
    prop := ``c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_spec
    thm := some ``c_Objects_unicode_writer_c__PyUnicodeWriter_InitWithBuffer_L147_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-GetElfMachineArchitecture-L150"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["GetElfMachineArchitecture"]
    statement := "GetElfMachineArchitecture satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/perf_jit_trampoline.c:150-165"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c_GetElfMachineArchitecture_L150_spec
    thm := some ``c_Python_perf_jit_trampoline_c_GetElfMachineArchitecture_L150_thm },
  { id := "c-wp-Python-perf-jit-trampoline-c-get-current-monotonic-ticks-L310"
    pyFile := "Python/perf_jit_trampoline.c"
    pyFns := ["get_current_monotonic_ticks"]
    statement := "get_current_monotonic_ticks satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/perf_jit_trampoline.c:310-335"
    status := .proven
    prop := ``c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_spec
    thm := some ``c_Python_perf_jit_trampoline_c_get_current_monotonic_ticks_L310_thm },
  { id := "c-wp-Modules-sqlite-row-c-pysqlite-row-item-L102"
    pyFile := "Modules/_sqlite/row.c"
    pyFns := ["pysqlite_row_item"]
    statement := "pysqlite_row_item satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/row.c:102-107"
    status := .proven
    prop := ``c_Modules__sqlite_row_c_pysqlite_row_item_L102_spec
    thm := some ``c_Modules__sqlite_row_c_pysqlite_row_item_L102_thm },
  { id := "c-wp-Modules-sqlite-row-c-pysqlite-row-length-L187"
    pyFile := "Modules/_sqlite/row.c"
    pyFns := ["pysqlite_row_length"]
    statement := "pysqlite_row_length satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/row.c:187-191"
    status := .proven
    prop := ``c_Modules__sqlite_row_c_pysqlite_row_length_L187_spec
    thm := some ``c_Modules__sqlite_row_c_pysqlite_row_length_L187_thm },
  { id := "c-wp-Modules-sqlite-row-c-pysqlite-iter-L225"
    pyFile := "Modules/_sqlite/row.c"
    pyFns := ["pysqlite_iter"]
    statement := "pysqlite_iter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_sqlite/row.c:225-229"
    status := .proven
    prop := ``c_Modules__sqlite_row_c_pysqlite_iter_L225_spec
    thm := some ``c_Modules__sqlite_row_c_pysqlite_iter_L225_thm },
  { id := "c-wp-Modules-sqlite-row-c-pysqlite-row-hash-L232"
    pyFile := "Modules/_sqlite/row.c"
    pyFns := ["pysqlite_row_hash"]
    statement := "pysqlite_row_hash satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_sqlite/row.c:232-244"
    status := .proven
    prop := ``c_Modules__sqlite_row_c_pysqlite_row_hash_L232_spec
    thm := some ``c_Modules__sqlite_row_c_pysqlite_row_hash_L232_thm },
  { id := "c-wp-Modules-sqlite-row-c-pysqlite-row-setup-types-L298"
    pyFile := "Modules/_sqlite/row.c"
    pyFns := ["pysqlite_row_setup_types"]
    statement := "pysqlite_row_setup_types satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_sqlite/row.c:298-307"
    status := .proven
    prop := ``c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_spec
    thm := some ``c_Modules__sqlite_row_c_pysqlite_row_setup_types_L298_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-is-tracing-impl-L21"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc_is_tracing_impl"]
    statement := "_tracemalloc_is_tracing_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_tracemalloc.c:21-25"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc_is_tracing_impl_L21_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc_is_tracing_impl_L21_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-clear-traces-impl-L35"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc_clear_traces_impl"]
    statement := "_tracemalloc_clear_traces_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_tracemalloc.c:35-40"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc_clear_traces_impl_L35_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc_clear_traces_impl_L35_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-get-traces-impl-L55"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc__get_traces_impl"]
    statement := "_tracemalloc__get_traces_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_tracemalloc.c:55-59"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc__get_traces_impl_L55_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc__get_traces_impl_L55_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-get-object-traceback-L77"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc__get_object_traceback"]
    statement := "_tracemalloc__get_object_traceback satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_tracemalloc.c:77-81"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc__get_object_traceback_L77_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc__get_object_traceback_L77_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-start-impl-L97"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc_start_impl"]
    statement := "_tracemalloc_start_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_tracemalloc.c:97-104"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc_start_impl_L97_thm },
  { id := "c-wp-Modules-tracemalloc-c-tracemalloc-stop-impl-L116"
    pyFile := "Modules/_tracemalloc.c"
    pyFns := ["_tracemalloc_stop_impl"]
    statement := "_tracemalloc_stop_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_tracemalloc.c:116-121"
    status := .proven
    prop := ``c_Modules__tracemalloc_c__tracemalloc_stop_impl_L116_spec
    thm := some ``c_Modules__tracemalloc_c__tracemalloc_stop_impl_L116_thm }
]

end PyLean.CWP.CWave4a
