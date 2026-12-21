import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic

namespace PyLean.CWP.CWave9d

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/pyexpat.c:259-262` (`conv_string_to_unicode_void`). -/
def c_Modules_pyexpat_c_conv_string_to_unicode_void_L259_fn : CFunc :=
  { name := "conv_string_to_unicode_void"
    pyFile := "Modules/pyexpat.c"
    lineStart := 259
    lineEnd := 262
    params := ["arg"]
    body := (.ret (.call "conv_string_to_unicode" [(.var "arg")])) }

def c_Modules_pyexpat_c_conv_string_to_unicode_void_L259_spec : Prop :=
  ∀ (h : CHeap) (a_arg : CVal),
    callCFuncRet c_Modules_pyexpat_c_conv_string_to_unicode_void_L259_fn [a_arg] h = (defaultCEnv "conv_string_to_unicode" [a_arg] h).1

theorem c_Modules_pyexpat_c_conv_string_to_unicode_void_L259_thm : c_Modules_pyexpat_c_conv_string_to_unicode_void_L259_spec := by unfold c_Modules_pyexpat_c_conv_string_to_unicode_void_L259_spec c_Modules_pyexpat_c_conv_string_to_unicode_void_L259_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:265-274` (`conv_string_len_to_unicode`). -/
def c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_fn : CFunc :=
  { name := "conv_string_len_to_unicode"
    pyFile := "Modules/pyexpat.c"
    lineStart := 265
    lineEnd := 274
    params := ["str", "len"]
    body := (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.ret (.call "PyUnicode_DecodeUTF8" [(.var "str"), (.var "len"), (.str "strict")]))) }

def c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_spec : Prop :=
  ∀ (h : CHeap) (a_str : CVal) (a_len : CVal),
    (((evalBinOp .eq a_str (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_fn [a_str, a_len] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .eq a_str (.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_fn [a_str, a_len] h = (defaultCEnv "PyUnicode_DecodeUTF8" [a_str, a_len, (.str "strict")] h).1))

theorem c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_thm : c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_spec := by unfold c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_spec c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:284-291` (`error_external_entity_ref_handler`). -/
def c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_fn : CFunc :=
  { name := "error_external_entity_ref_handler"
    pyFile := "Modules/pyexpat.c"
    lineStart := 284
    lineEnd := 291
    params := ["parser", "context", "base", "systemId", "publicId"]
    body := (.ret (.int 0)) }

def c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_spec : Prop :=
  ∀ (h : CHeap) (a_parser : CVal) (a_context : CVal) (a_base : CVal) (a_systemId : CVal) (a_publicId : CVal),
    callCFuncRet c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_fn [a_parser, a_context, a_base, a_systemId, a_publicId] h = (.int 0)

theorem c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_thm : c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_spec := by unfold c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_spec c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:306-311` (`flag_error`). -/
def c_Modules_pyexpat_c_flag_error_L306_fn : CFunc :=
  { name := "flag_error"
    pyFile := "Modules/pyexpat.c"
    lineStart := 306
    lineEnd := 311
    params := ["self"]
    body := (.seq (.exprStmt (.call "clear_handlers" [(.var "self"), (.int 0)])) (.exprStmt (.call "PyExpat_XML_SetExternalEntityRefHandler" [(.field (.var "self") "itself"), (.var "error_external_entity_ref_handler")]))) }

def c_Modules_pyexpat_c_flag_error_L306_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (callCFuncHeap c_Modules_pyexpat_c_flag_error_L306_fn [(.ptr o_self)] h).fields = ((defaultCEnv "PyExpat_XML_SetExternalEntityRefHandler" [((defaultCEnv "clear_handlers" [(.ptr o_self), (.int 0)] h).2.fields o_self "itself"), .null] (defaultCEnv "clear_handlers" [(.ptr o_self), (.int 0)] h).2).2).fields ∧
    (callCFuncHeap c_Modules_pyexpat_c_flag_error_L306_fn [(.ptr o_self)] h).exc = ((defaultCEnv "PyExpat_XML_SetExternalEntityRefHandler" [((defaultCEnv "clear_handlers" [(.ptr o_self), (.int 0)] h).2.fields o_self "itself"), .null] (defaultCEnv "clear_handlers" [(.ptr o_self), (.int 0)] h).2).2).exc

theorem c_Modules_pyexpat_c_flag_error_L306_thm : c_Modules_pyexpat_c_flag_error_L306_spec := by unfold c_Modules_pyexpat_c_flag_error_L306_spec c_Modules_pyexpat_c_flag_error_L306_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:314-327` (`call_with_frame`). -/
def c_Modules_pyexpat_c_call_with_frame_L314_fn : CFunc :=
  { name := "call_with_frame"
    pyFile := "Modules/pyexpat.c"
    lineStart := 314
    lineEnd := 327
    params := ["funcname", "lineno", "func", "args", "self"]
    body := (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "func")])) (.seq (.callAssign "res" "PyObject_Call" [(.var "func"), (.var "args"), (.int 0)]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "func")])) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.seq (.exprStmt (.call "_PyTraceback_Add" [(.var "funcname"), (.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Modules/pyexpat.c"), (.var "lineno")])) (.exprStmt (.call "PyExpat_XML_StopParser" [(.field (.var "self") "itself"), (.int 0)]))) .nop) (.ret (.var "res")))))) }

def c_Modules_pyexpat_c_call_with_frame_L314_spec : Prop :=
  ∀ (h : CHeap) (a_funcname : CVal) (a_lineno : CVal) (o_func : Nat) (a_args : CVal) (o_self : Nat),
    (((evalBinOp .eq (defaultCEnv "PyObject_Call" [(.ptr o_func), a_args, (.int 0)] (h.incRef o_func)).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_call_with_frame_L314_fn [a_funcname, a_lineno, (.ptr o_func), a_args, (.ptr o_self)] h = (defaultCEnv "PyObject_Call" [(.ptr o_func), a_args, (.int 0)] (h.incRef o_func)).1)) ∧
    (((evalBinOp .eq (defaultCEnv "PyObject_Call" [(.ptr o_func), a_args, (.int 0)] (h.incRef o_func)).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_call_with_frame_L314_fn [a_funcname, a_lineno, (.ptr o_func), a_args, (.ptr o_self)] h = (defaultCEnv "PyObject_Call" [(.ptr o_func), a_args, (.int 0)] (h.incRef o_func)).1))

theorem c_Modules_pyexpat_c_call_with_frame_L314_thm : c_Modules_pyexpat_c_call_with_frame_L314_spec := by unfold c_Modules_pyexpat_c_call_with_frame_L314_spec c_Modules_pyexpat_c_call_with_frame_L314_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:859-871` (`get_parse_result`). -/
def c_Modules_pyexpat_c_get_parse_result_L859_fn : CFunc :=
  { name := "get_parse_result"
    pyFile := "Modules/pyexpat.c"
    lineStart := 859
    lineEnd := 871
    params := ["state", "self", "rv"]
    body := (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "rv") (.int 0)) (.ret (.call "set_error" [(.var "state"), (.var "self"), (.call "PyExpat_XML_GetErrorCode" [(.field (.var "self") "itself")])])) .nop) (.seq (.ifElse (.binop .lt (.call "flush_character_buffer" [(.var "self")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "PyLong_FromLong" [(.var "rv")]))))) }

def c_Modules_pyexpat_c_get_parse_result_L859_spec : Prop :=
  ∀ (h : CHeap) (a_state : CVal) (o_self : Nat) (i_rv : Int),
    (((defaultCEnv "PyErr_Occurred" [] h).1).truthy = true → (callCFuncRet c_Modules_pyexpat_c_get_parse_result_L859_fn [a_state, (.ptr o_self), (.int i_rv)] h = (.int 0))) ∧
    (((defaultCEnv "PyErr_Occurred" [] h).1).truthy = false → ((evalBinOp .eq (.int i_rv) (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_get_parse_result_L859_fn [a_state, (.ptr o_self), (.int i_rv)] h = (defaultCEnv "set_error" [a_state, (.ptr o_self), (defaultCEnv "PyExpat_XML_GetErrorCode" [((defaultCEnv "PyErr_Occurred" [] h).2.fields o_self "itself")] (defaultCEnv "PyErr_Occurred" [] h).2).1] (defaultCEnv "PyExpat_XML_GetErrorCode" [((defaultCEnv "PyErr_Occurred" [] h).2.fields o_self "itself")] (defaultCEnv "PyErr_Occurred" [] h).2).2).1)) ∧
    (((defaultCEnv "PyErr_Occurred" [] h).1).truthy = false → ((evalBinOp .eq (.int i_rv) (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "flush_character_buffer" [(.ptr o_self)] (defaultCEnv "PyErr_Occurred" [] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_get_parse_result_L859_fn [a_state, (.ptr o_self), (.int i_rv)] h = (.int 0))) ∧
    (((defaultCEnv "PyErr_Occurred" [] h).1).truthy = false → ((evalBinOp .eq (.int i_rv) (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "flush_character_buffer" [(.ptr o_self)] (defaultCEnv "PyErr_Occurred" [] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_get_parse_result_L859_fn [a_state, (.ptr o_self), (.int i_rv)] h = (defaultCEnv "PyLong_FromLong" [(.int i_rv)] (defaultCEnv "flush_character_buffer" [(.ptr o_self)] (defaultCEnv "PyErr_Occurred" [] h).2).2).1))

theorem c_Modules_pyexpat_c_get_parse_result_L859_thm : c_Modules_pyexpat_c_get_parse_result_L859_spec := by unfold c_Modules_pyexpat_c_get_parse_result_L859_spec c_Modules_pyexpat_c_get_parse_result_L859_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:886-895` (`pyexpat_xmlparser_SetReparseDeferralEnabled_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_SetReparseDeferralEnabled_impl_L886_fn : CFunc :=
  { name := "pyexpat_xmlparser_SetReparseDeferralEnabled_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 886
    lineEnd := 895
    params := ["self", "enabled"]
    body := (.seq (.exprStmt (.call "PyExpat_XML_SetReparseDeferralEnabled" [(.field (.var "self") "itself"), (.ite (.var "enabled") (.int 1) (.int 0))])) (.seq (.assignField (.var "self") "reparse_deferral_enabled" (.var "enabled")) (.ret (.call "__cwp_Py_None" [])))) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_SetReparseDeferralEnabled_impl_L886_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_enabled : CVal),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_SetReparseDeferralEnabled_impl_L886_fn [(.ptr o_self), a_enabled] h = (.opaque "Py_None" [])

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_SetReparseDeferralEnabled_impl_L886_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_SetReparseDeferralEnabled_impl_L886_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_SetReparseDeferralEnabled_impl_L886_spec c_Modules_pyexpat_c_pyexpat_xmlparser_SetReparseDeferralEnabled_impl_L886_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1760-1764` (`xmlparse_buffer_text_getter`). -/
def c_Modules_pyexpat_c_xmlparse_buffer_text_getter_L1760_fn : CFunc :=
  { name := "xmlparse_buffer_text_getter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1760
    lineEnd := 1764
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyBool_FromLong" [(.binop .ne (.field (.var "self") "buffer") (.int 0))]))) }

def c_Modules_pyexpat_c_xmlparse_buffer_text_getter_L1760_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_pyexpat_c_xmlparse_buffer_text_getter_L1760_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyBool_FromLong" [(evalBinOp .ne (h.fields o_op "buffer") (.int 0))] h).1

theorem c_Modules_pyexpat_c_xmlparse_buffer_text_getter_L1760_thm : c_Modules_pyexpat_c_xmlparse_buffer_text_getter_L1760_spec := by unfold c_Modules_pyexpat_c_xmlparse_buffer_text_getter_L1760_spec c_Modules_pyexpat_c_xmlparse_buffer_text_getter_L1760_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1799-1803` (`xmlparse_buffer_size_getter`). -/
def c_Modules_pyexpat_c_xmlparse_buffer_size_getter_L1799_fn : CFunc :=
  { name := "xmlparse_buffer_size_getter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1799
    lineEnd := 1803
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "buffer_size")]))) }

def c_Modules_pyexpat_c_xmlparse_buffer_size_getter_L1799_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_pyexpat_c_xmlparse_buffer_size_getter_L1799_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "buffer_size")] h).1

theorem c_Modules_pyexpat_c_xmlparse_buffer_size_getter_L1799_thm : c_Modules_pyexpat_c_xmlparse_buffer_size_getter_L1799_spec := by unfold c_Modules_pyexpat_c_xmlparse_buffer_size_getter_L1799_spec c_Modules_pyexpat_c_xmlparse_buffer_size_getter_L1799_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1858-1862` (`xmlparse_buffer_used_getter`). -/
def c_Modules_pyexpat_c_xmlparse_buffer_used_getter_L1858_fn : CFunc :=
  { name := "xmlparse_buffer_used_getter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1858
    lineEnd := 1862
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyLong_FromLong" [(.field (.var "self") "buffer_used")]))) }

def c_Modules_pyexpat_c_xmlparse_buffer_used_getter_L1858_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_pyexpat_c_xmlparse_buffer_used_getter_L1858_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyLong_FromLong" [(h.fields o_op "buffer_used")] h).1

theorem c_Modules_pyexpat_c_xmlparse_buffer_used_getter_L1858_thm : c_Modules_pyexpat_c_xmlparse_buffer_used_getter_L1858_spec := by unfold c_Modules_pyexpat_c_xmlparse_buffer_used_getter_L1858_spec c_Modules_pyexpat_c_xmlparse_buffer_used_getter_L1858_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1865-1869` (`xmlparse_namespace_prefixes_getter`). -/
def c_Modules_pyexpat_c_xmlparse_namespace_prefixes_getter_L1865_fn : CFunc :=
  { name := "xmlparse_namespace_prefixes_getter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1865
    lineEnd := 1869
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyBool_FromLong" [(.field (.var "self") "ns_prefixes")]))) }

def c_Modules_pyexpat_c_xmlparse_namespace_prefixes_getter_L1865_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_pyexpat_c_xmlparse_namespace_prefixes_getter_L1865_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_op "ns_prefixes")] h).1

theorem c_Modules_pyexpat_c_xmlparse_namespace_prefixes_getter_L1865_thm : c_Modules_pyexpat_c_xmlparse_namespace_prefixes_getter_L1865_spec := by unfold c_Modules_pyexpat_c_xmlparse_namespace_prefixes_getter_L1865_spec c_Modules_pyexpat_c_xmlparse_namespace_prefixes_getter_L1865_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1872-1886` (`xmlparse_namespace_prefixes_setter`). -/
def c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_fn : CFunc :=
  { name := "xmlparse_namespace_prefixes_setter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1872
    lineEnd := 1886
    params := ["op", "v", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Cannot delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "b" "PyObject_IsTrue" [(.var "v")]) (.seq (.ifElse (.binop .lt (.var "b") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "ns_prefixes" (.var "b")) (.seq (.exprStmt (.call "PyExpat_XML_SetReturnNSTriplet" [(.field (.var "self") "itself"), (.field (.var "self") "ns_prefixes")])) (.ret (.int 0)))))))) }

def c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_v : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq a_v (.int 0))).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_fn [(.ptr o_op), a_v, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_fn [(.ptr o_op), a_v, a__unused_closure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_v (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_v] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_fn [(.ptr o_op), a_v, a__unused_closure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_v (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_v] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_fn [(.ptr o_op), a_v, a__unused_closure] h = (.int 0)))

theorem c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_thm : c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_spec := by unfold c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_spec c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1889-1893` (`xmlparse_ordered_attributes_getter`). -/
def c_Modules_pyexpat_c_xmlparse_ordered_attributes_getter_L1889_fn : CFunc :=
  { name := "xmlparse_ordered_attributes_getter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1889
    lineEnd := 1893
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyBool_FromLong" [(.field (.var "self") "ordered_attributes")]))) }

def c_Modules_pyexpat_c_xmlparse_ordered_attributes_getter_L1889_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_pyexpat_c_xmlparse_ordered_attributes_getter_L1889_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_op "ordered_attributes")] h).1

theorem c_Modules_pyexpat_c_xmlparse_ordered_attributes_getter_L1889_thm : c_Modules_pyexpat_c_xmlparse_ordered_attributes_getter_L1889_spec := by unfold c_Modules_pyexpat_c_xmlparse_ordered_attributes_getter_L1889_spec c_Modules_pyexpat_c_xmlparse_ordered_attributes_getter_L1889_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1896-1909` (`xmlparse_ordered_attributes_setter`). -/
def c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_fn : CFunc :=
  { name := "xmlparse_ordered_attributes_setter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1896
    lineEnd := 1909
    params := ["op", "v", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Cannot delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "b" "PyObject_IsTrue" [(.var "v")]) (.seq (.ifElse (.binop .lt (.var "b") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "ordered_attributes" (.var "b")) (.ret (.int 0))))))) }

def c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_v : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq a_v (.int 0))).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_fn [(.ptr o_op), a_v, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_fn [(.ptr o_op), a_v, a__unused_closure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_v (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_v] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_fn [(.ptr o_op), a_v, a__unused_closure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_v (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_v] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_fn [(.ptr o_op), a_v, a__unused_closure] h = (.int 0)))

theorem c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_thm : c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_spec := by unfold c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_spec c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1912-1916` (`xmlparse_specified_attributes_getter`). -/
def c_Modules_pyexpat_c_xmlparse_specified_attributes_getter_L1912_fn : CFunc :=
  { name := "xmlparse_specified_attributes_getter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1912
    lineEnd := 1916
    params := ["op", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.ret (.call "PyBool_FromLong" [(.field (.var "self") "specified_attributes")]))) }

def c_Modules_pyexpat_c_xmlparse_specified_attributes_getter_L1912_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a__unused_closure : CVal),
    callCFuncRet c_Modules_pyexpat_c_xmlparse_specified_attributes_getter_L1912_fn [(.ptr o_op), a__unused_closure] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_op "specified_attributes")] h).1

theorem c_Modules_pyexpat_c_xmlparse_specified_attributes_getter_L1912_thm : c_Modules_pyexpat_c_xmlparse_specified_attributes_getter_L1912_spec := by unfold c_Modules_pyexpat_c_xmlparse_specified_attributes_getter_L1912_spec c_Modules_pyexpat_c_xmlparse_specified_attributes_getter_L1912_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1919-1932` (`xmlparse_specified_attributes_setter`). -/
def c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_fn : CFunc :=
  { name := "xmlparse_specified_attributes_setter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1919
    lineEnd := 1932
    params := ["op", "v", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Cannot delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "b" "PyObject_IsTrue" [(.var "v")]) (.seq (.ifElse (.binop .lt (.var "b") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "self") "specified_attributes" (.var "b")) (.ret (.int 0))))))) }

def c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_v : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq a_v (.int 0))).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_fn [(.ptr o_op), a_v, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_fn [(.ptr o_op), a_v, a__unused_closure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_v (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_v] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_fn [(.ptr o_op), a_v, a__unused_closure] h = (evalUnOp .neg (.int 1)))) ∧
    (((evalBinOp .eq a_v (.int 0))).truthy = false → ((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [a_v] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_fn [(.ptr o_op), a_v, a__unused_closure] h = (.int 0)))

theorem c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_thm : c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_spec := by unfold c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_spec c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:2047-2051` (`pyexpat_ErrorString_impl`). -/
def c_Modules_pyexpat_c_pyexpat_ErrorString_impl_L2047_fn : CFunc :=
  { name := "pyexpat_ErrorString_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2047
    lineEnd := 2051
    params := ["module", "code"]
    body := (.ret (.call "conv_string_to_unicode" [(.call "PyExpat_XML_ErrorString" [(.var "code")])])) }

def c_Modules_pyexpat_c_pyexpat_ErrorString_impl_L2047_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_code : CVal),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_ErrorString_impl_L2047_fn [a_module, a_code] h = (defaultCEnv "conv_string_to_unicode" [(defaultCEnv "PyExpat_XML_ErrorString" [a_code] h).1] (defaultCEnv "PyExpat_XML_ErrorString" [a_code] h).2).1

theorem c_Modules_pyexpat_c_pyexpat_ErrorString_impl_L2047_thm : c_Modules_pyexpat_c_pyexpat_ErrorString_impl_L2047_spec := by unfold c_Modules_pyexpat_c_pyexpat_ErrorString_impl_L2047_spec c_Modules_pyexpat_c_pyexpat_ErrorString_impl_L2047_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:2368-2377` (`pyexpat_capsule_destructor`). -/
def c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_fn : CFunc :=
  { name := "pyexpat_capsule_destructor"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2368
    lineEnd := 2377
    params := ["capsule"]
    body := (.seq (.callAssign "p" "PyCapsule_GetPointer" [(.var "capsule"), (.str "pyexpat.expat_CAPI")]) (.seq (.ifElse (.binop .eq (.var "p") (.int 0)) (.seq (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while destroying pyexact capsule")])) (.ret .void)) .nop) (.exprStmt (.call "PyMem_Free" [(.var "p")])))) }

def c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_spec : Prop :=
  ∀ (h : CHeap) (a_capsule : CVal),
    (((evalBinOp .eq (defaultCEnv "PyCapsule_GetPointer" [a_capsule, (.str "pyexpat.expat_CAPI")] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_fn [a_capsule] h = .void)) ∧
    (((evalBinOp .eq (defaultCEnv "PyCapsule_GetPointer" [a_capsule, (.str "pyexpat.expat_CAPI")] h).1 (.int 0))).truthy = false → ((callCFuncHeap c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_fn [a_capsule] h).fields = ((defaultCEnv "PyMem_Free" [(defaultCEnv "PyCapsule_GetPointer" [a_capsule, (.str "pyexpat.expat_CAPI")] h).1] (defaultCEnv "PyCapsule_GetPointer" [a_capsule, (.str "pyexpat.expat_CAPI")] h).2).2).fields ∧ (callCFuncHeap c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_fn [a_capsule] h).exc = ((defaultCEnv "PyMem_Free" [(defaultCEnv "PyCapsule_GetPointer" [a_capsule, (.str "pyexpat.expat_CAPI")] h).1] (defaultCEnv "PyCapsule_GetPointer" [a_capsule, (.str "pyexpat.expat_CAPI")] h).2).2).exc))

theorem c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_thm : c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_spec := by unfold c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_spec c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:2567-2570` (`pyexpat_free`). -/
def c_Modules_pyexpat_c_pyexpat_free_L2567_fn : CFunc :=
  { name := "pyexpat_free"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2567
    lineEnd := 2570
    params := ["module"]
    body := (.exprStmt (.call "pyexpat_clear" [(.var "module")])) }

def c_Modules_pyexpat_c_pyexpat_free_L2567_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal),
    (callCFuncHeap c_Modules_pyexpat_c_pyexpat_free_L2567_fn [a_module] h).fields = ((defaultCEnv "pyexpat_clear" [a_module] h).2).fields ∧
    (callCFuncHeap c_Modules_pyexpat_c_pyexpat_free_L2567_fn [a_module] h).exc = ((defaultCEnv "pyexpat_clear" [a_module] h).2).exc

theorem c_Modules_pyexpat_c_pyexpat_free_L2567_thm : c_Modules_pyexpat_c_pyexpat_free_L2567_spec := by unfold c_Modules_pyexpat_c_pyexpat_free_L2567_spec c_Modules_pyexpat_c_pyexpat_free_L2567_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:905-909` (`pyexpat_xmlparser_GetReparseDeferralEnabled_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_GetReparseDeferralEnabled_impl_L905_fn : CFunc :=
  { name := "pyexpat_xmlparser_GetReparseDeferralEnabled_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 905
    lineEnd := 909
    params := ["self"]
    body := (.ret (.call "PyBool_FromLong" [(.field (.var "self") "reparse_deferral_enabled")])) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_GetReparseDeferralEnabled_impl_L905_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_GetReparseDeferralEnabled_impl_L905_fn [(.ptr o_self)] h = (defaultCEnv "PyBool_FromLong" [(h.fields o_self "reparse_deferral_enabled")] h).1

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_GetReparseDeferralEnabled_impl_L905_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_GetReparseDeferralEnabled_impl_L905_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_GetReparseDeferralEnabled_impl_L905_spec c_Modules_pyexpat_c_pyexpat_xmlparser_GetReparseDeferralEnabled_impl_L905_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1087-1094` (`pyexpat_xmlparser_SetBase_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_fn : CFunc :=
  { name := "pyexpat_xmlparser_SetBase_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1087
    lineEnd := 1094
    params := ["self", "base"]
    body := (.seq (.ifElse (.unop .not (.call "PyExpat_XML_SetBase" [(.field (.var "self") "itself"), (.var "base")])) (.ret (.call "PyErr_NoMemory" [])) .nop) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_base : CVal),
    (((evalUnOp .not (defaultCEnv "PyExpat_XML_SetBase" [(h.fields o_self "itself"), a_base] h).1)).truthy = true → (callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_fn [(.ptr o_self), a_base] h = .null)) ∧
    (((evalUnOp .not (defaultCEnv "PyExpat_XML_SetBase" [(h.fields o_self "itself"), a_base] h).1)).truthy = false → (callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_fn [(.ptr o_self), a_base] h = (.opaque "Py_None" [])))

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_spec c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1103-1107` (`pyexpat_xmlparser_GetBase_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_GetBase_impl_L1103_fn : CFunc :=
  { name := "pyexpat_xmlparser_GetBase_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1103
    lineEnd := 1107
    params := ["self"]
    body := (.ret (.call "conv_string_to_unicode" [(.call "PyExpat_XML_GetBase" [(.field (.var "self") "itself")])])) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_GetBase_impl_L1103_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_GetBase_impl_L1103_fn [(.ptr o_self)] h = (defaultCEnv "conv_string_to_unicode" [(defaultCEnv "PyExpat_XML_GetBase" [(h.fields o_self "itself")] h).1] (defaultCEnv "PyExpat_XML_GetBase" [(h.fields o_self "itself")] h).2).1

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_GetBase_impl_L1103_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_GetBase_impl_L1103_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_GetBase_impl_L1103_spec c_Modules_pyexpat_c_pyexpat_xmlparser_GetBase_impl_L1103_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1122-1145` (`pyexpat_xmlparser_GetInputContext_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_fn : CFunc :=
  { name := "pyexpat_xmlparser_GetInputContext_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1122
    lineEnd := 1145
    params := ["self"]
    body := (.ifElse (.field (.var "self") "in_callback") (.seq (.callAssign "buffer" "PyExpat_XML_GetInputContext64" [(.field (.var "self") "itself"), (.unop .addr (.var "offset")), (.unop .addr (.var "size"))]) (.ifElse (.binop .ne (.var "buffer") (.int 0)) (.ret (.call "PyBytes_FromStringAndSize" [(.binop .add (.var "buffer") (.var "offset")), (.binop .sub (.var "size") (.var "offset"))])) (.ret (.call "__cwp_Py_None" [])))) (.ret (.call "__cwp_Py_None" []))) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (((h.fields o_self "in_callback")).truthy = true → ((evalBinOp .ne (defaultCEnv "PyExpat_XML_GetInputContext64" [(h.fields o_self "itself"), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_fn [(.ptr o_self)] h = (defaultCEnv "PyBytes_FromStringAndSize" [(evalBinOp .add (defaultCEnv "PyExpat_XML_GetInputContext64" [(h.fields o_self "itself"), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1 .null), (evalBinOp .sub .null .null)] (defaultCEnv "PyExpat_XML_GetInputContext64" [(h.fields o_self "itself"), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).2).1)) ∧
    (((h.fields o_self "in_callback")).truthy = true → ((evalBinOp .ne (defaultCEnv "PyExpat_XML_GetInputContext64" [(h.fields o_self "itself"), (evalUnOp .addr .null), (evalUnOp .addr .null)] h).1 (.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_fn [(.ptr o_self)] h = (.opaque "Py_None" []))) ∧
    (((h.fields o_self "in_callback")).truthy = false → (callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_fn [(.ptr o_self)] h = (.opaque "Py_None" [])))

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_spec c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1247-1252` (`pyexpat_xmlparser_SetParamEntityParsing_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_SetParamEntityParsing_impl_L1247_fn : CFunc :=
  { name := "pyexpat_xmlparser_SetParamEntityParsing_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1247
    lineEnd := 1252
    params := ["self", "flag"]
    body := (.seq (.callAssign "flag" "PyExpat_XML_SetParamEntityParsing" [(.field (.var "self") "itself"), (.var "flag")]) (.ret (.call "PyLong_FromLong" [(.var "flag")]))) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_SetParamEntityParsing_impl_L1247_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (i_flag : Int),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_SetParamEntityParsing_impl_L1247_fn [(.ptr o_self), (.int i_flag)] h = (defaultCEnv "PyLong_FromLong" [(defaultCEnv "PyExpat_XML_SetParamEntityParsing" [(h.fields o_self "itself"), (.int i_flag)] h).1] (defaultCEnv "PyExpat_XML_SetParamEntityParsing" [(h.fields o_self "itself"), (.int i_flag)] h).2).1

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_SetParamEntityParsing_impl_L1247_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_SetParamEntityParsing_impl_L1247_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_SetParamEntityParsing_impl_L1247_spec c_Modules_pyexpat_c_pyexpat_xmlparser_SetParamEntityParsing_impl_L1247_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1290-1304` (`set_activation_threshold`). -/
def c_Modules_pyexpat_c_set_activation_threshold_L1290_fn : CFunc :=
  { name := "set_activation_threshold"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1290
    lineEnd := 1304
    params := ["self", "cls", "threshold", "setter"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "self") "itself") (.int 0))])) (.seq (.ifElse (.binop .eq (.call "setter" [(.field (.var "self") "itself"), (.var "threshold")]) (.int 1)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.ret (.call "set_invalid_arg" [(.var "state"), (.var "self"), (.str "parser must be a root parser")]))))) }

def c_Modules_pyexpat_c_set_activation_threshold_L1290_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_threshold : CVal) (a_setter : CVal),
    (((evalBinOp .eq (defaultCEnv "setter" [(h.fields o_self "itself"), a_threshold] h).1 (.int 1))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_set_activation_threshold_L1290_fn [(.ptr o_self), a_cls, a_threshold, a_setter] h = (.opaque "Py_None" []))) ∧
    (((evalBinOp .eq (defaultCEnv "setter" [(h.fields o_self "itself"), a_threshold] h).1 (.int 1))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_set_activation_threshold_L1290_fn [(.ptr o_self), a_cls, a_threshold, a_setter] h = (defaultCEnv "set_invalid_arg" [(defaultCEnv "PyType_GetModuleState" [a_cls] (defaultCEnv "setter" [(h.fields o_self "itself"), a_threshold] h).2).1, (.ptr o_self), (.str "parser must be a root parser")] (defaultCEnv "PyType_GetModuleState" [a_cls] (defaultCEnv "setter" [(h.fields o_self "itself"), a_threshold] h).2).2).1))

theorem c_Modules_pyexpat_c_set_activation_threshold_L1290_thm : c_Modules_pyexpat_c_set_activation_threshold_L1290_spec := by unfold c_Modules_pyexpat_c_set_activation_threshold_L1290_spec c_Modules_pyexpat_c_set_activation_threshold_L1290_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1355-1364` (`pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl_L1355_fn : CFunc :=
  { name := "pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1355
    lineEnd := 1364
    params := ["self", "cls", "threshold"]
    body := (.ret (.call "set_activation_threshold" [(.var "self"), (.var "cls"), (.var "threshold"), (.var "PyExpat_XML_SetBillionLaughsAttackProtectionActivationThreshold")])) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl_L1355_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_threshold : CVal),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl_L1355_fn [a_self, a_cls, a_threshold] h = (defaultCEnv "set_activation_threshold" [a_self, a_cls, a_threshold, .null] h).1

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl_L1355_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl_L1355_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl_L1355_spec c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl_L1355_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1396-1405` (`pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl_L1396_fn : CFunc :=
  { name := "pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1396
    lineEnd := 1405
    params := ["self", "cls", "max_factor"]
    body := (.ret (.call "set_maximum_amplification" [(.var "self"), (.var "cls"), (.var "max_factor"), (.var "PyExpat_XML_SetBillionLaughsAttackProtectionMaximumAmplification")])) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl_L1396_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_max_factor : CVal),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl_L1396_fn [a_self, a_cls, a_max_factor] h = (defaultCEnv "set_maximum_amplification" [a_self, a_cls, a_max_factor, .null] h).1

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl_L1396_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl_L1396_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl_L1396_spec c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl_L1396_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1425-1434` (`pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl_L1425_fn : CFunc :=
  { name := "pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1425
    lineEnd := 1434
    params := ["self", "cls", "threshold"]
    body := (.ret (.call "set_activation_threshold" [(.var "self"), (.var "cls"), (.var "threshold"), (.var "PyExpat_XML_SetAllocTrackerActivationThreshold")])) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl_L1425_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_threshold : CVal),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl_L1425_fn [a_self, a_cls, a_threshold] h = (defaultCEnv "set_activation_threshold" [a_self, a_cls, a_threshold, .null] h).1

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl_L1425_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl_L1425_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl_L1425_spec c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl_L1425_fn; c_wp

/-- Mirror of `Modules/pyexpat.c:1465-1474` (`pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl_L1465_fn : CFunc :=
  { name := "pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1465
    lineEnd := 1474
    params := ["self", "cls", "max_factor"]
    body := (.ret (.call "set_maximum_amplification" [(.var "self"), (.var "cls"), (.var "max_factor"), (.var "PyExpat_XML_SetAllocTrackerMaximumAmplification")])) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl_L1465_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a_cls : CVal) (a_max_factor : CVal),
    callCFuncRet c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl_L1465_fn [a_self, a_cls, a_max_factor] h = (defaultCEnv "set_maximum_amplification" [a_self, a_cls, a_max_factor, .null] h).1

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl_L1465_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl_L1465_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl_L1465_spec c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl_L1465_fn; c_wp

/-- Mirror of `Objects/setobject.c:1829-1839` (`set_intersection_update`). -/
def c_Objects_setobject_c_set_intersection_update_L1829_fn : CFunc :=
  { name := "set_intersection_update"
    pyFile := "Objects/setobject.c"
    lineStart := 1829
    lineEnd := 1839
    params := ["so", "other"]
    body := (.seq (.callAssign "tmp" "set_intersection" [(.var "so"), (.var "other")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "set_swap_bodies" [(.var "so"), (.var "tmp")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Objects_setobject_c_set_intersection_update_L1829_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_other : CVal),
    (((evalBinOp .eq (defaultCEnv "set_intersection" [a_so, a_other] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_intersection_update_L1829_fn [a_so, a_other] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "set_intersection" [a_so, a_other] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_intersection_update_L1829_fn [a_so, a_other] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_setobject_c_set_intersection_update_L1829_thm : c_Objects_setobject_c_set_intersection_update_L1829_spec := by unfold c_Objects_setobject_c_set_intersection_update_L1829_spec c_Objects_setobject_c_set_intersection_update_L1829_fn; c_wp

/-- Mirror of `Objects/setobject.c:1850-1864` (`set_intersection_update_multi_impl`). -/
def c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_fn : CFunc :=
  { name := "set_intersection_update_multi_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 1850
    lineEnd := 1864
    params := ["so", "others", "others_length"]
    body := (.seq (.callAssign "tmp" "set_intersection_multi_impl" [(.var "so"), (.var "others"), (.var "others_length")]) (.seq (.ifElse (.binop .eq (.var "tmp") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "set_swap_bodies" [(.var "so"), (.var "tmp")])) (.seq (.exprStmt (.call "Py_DECREF" [(.var "tmp")])) (.ret (.unop .addr (.opaque "Py_None" []))))))) }

def c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_others : CVal) (a_others_length : CVal),
    (((evalBinOp .eq (defaultCEnv "set_intersection_multi_impl" [a_so, a_others, a_others_length] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_fn [a_so, a_others, a_others_length] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "set_intersection_multi_impl" [a_so, a_others, a_others_length] h).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_fn [a_so, a_others, a_others_length] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_thm : c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_spec := by unfold c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_spec c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_fn; c_wp

/-- Mirror of `Objects/setobject.c:2060-2071` (`set_copy_and_difference_untracked`). -/
def c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_fn : CFunc :=
  { name := "set_copy_and_difference_untracked"
    pyFile := "Objects/setobject.c"
    lineStart := 2060
    lineEnd := 2071
    params := ["so", "other"]
    body := (.seq (.callAssign "result" "set_copy_untracked_lock_held" [(.var "so")]) (.seq (.ifElse (.binop .eq (.var "result") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "set_difference_update_internal" [(.var "result"), (.var "other")]) (.int 0)) (.ret (.var "result")) .nop) (.seq (.exprStmt (.call "Py_DECREF" [(.var "result")])) (.ret (.int 0)))))) }

def c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_other : CVal),
    (((evalBinOp .eq (defaultCEnv "set_copy_untracked_lock_held" [a_so] h).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_fn [a_so, a_other] h = (.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "set_copy_untracked_lock_held" [a_so] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "set_difference_update_internal" [(defaultCEnv "set_copy_untracked_lock_held" [a_so] h).1, a_other] (defaultCEnv "set_copy_untracked_lock_held" [a_so] h).2).1 (.int 0))).truthy = true → (callCFuncRet c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_fn [a_so, a_other] h = (defaultCEnv "set_copy_untracked_lock_held" [a_so] h).1)) ∧
    (((evalBinOp .eq (defaultCEnv "set_copy_untracked_lock_held" [a_so] h).1 (.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "set_difference_update_internal" [(defaultCEnv "set_copy_untracked_lock_held" [a_so] h).1, a_other] (defaultCEnv "set_copy_untracked_lock_held" [a_so] h).2).1 (.int 0))).truthy = false → (callCFuncRet c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_fn [a_so, a_other] h = (.int 0)))

theorem c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_thm : c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_spec := by unfold c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_spec c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_fn; c_wp

/-- Mirror of `Objects/setobject.c:2536-2542` (`set_add_impl`). -/
def c_Objects_setobject_c_set_add_impl_L2536_fn : CFunc :=
  { name := "set_add_impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2536
    lineEnd := 2542
    params := ["so", "key"]
    body := (.seq (.ifElse (.call "set_add_key" [(.var "so"), (.var "key")]) (.ret (.int 0)) .nop) (.ret (.unop .addr (.opaque "Py_None" [])))) }

def c_Objects_setobject_c_set_add_impl_L2536_spec : Prop :=
  ∀ (h : CHeap) (a_so : CVal) (a_key : CVal),
    (((defaultCEnv "set_add_key" [a_so, a_key] h).1).truthy = true → (callCFuncRet c_Objects_setobject_c_set_add_impl_L2536_fn [a_so, a_key] h = (.int 0))) ∧
    (((defaultCEnv "set_add_key" [a_so, a_key] h).1).truthy = false → (callCFuncRet c_Objects_setobject_c_set_add_impl_L2536_fn [a_so, a_key] h = (evalUnOp .addr (.opaque "Py_None" []))))

theorem c_Objects_setobject_c_set_add_impl_L2536_thm : c_Objects_setobject_c_set_add_impl_L2536_spec := by unfold c_Objects_setobject_c_set_add_impl_L2536_spec c_Objects_setobject_c_set_add_impl_L2536_fn; c_wp

/-- Mirror of `Objects/setobject.c:2742-2750` (`set___sizeof___impl`). -/
def c_Objects_setobject_c_set___sizeof___impl_L2742_fn : CFunc :=
  { name := "set___sizeof___impl"
    pyFile := "Objects/setobject.c"
    lineStart := 2742
    lineEnd := 2750
    params := ["so"]
    body := (.seq (.callAssign "res" "_PyObject_SIZE" [(.call "_Py_TYPE_impl" [(.var "so")])]) (.seq (.ifElse (.binop .ne (.field (.var "so") "table") (.field (.var "so") "smalltable")) (.assignLocal "res" (.binop .add (.var "res") (.binop .mul (.binop .add (.field (.var "so") "mask") (.int 1)) (.opaque "sizeof_setentry" [])))) .nop) (.ret (.call "PyLong_FromSize_t" [(.var "res")])))) }

def c_Objects_setobject_c_set___sizeof___impl_L2742_spec : Prop :=
  ∀ (h : CHeap) (o_so : Nat),
    (((evalBinOp .ne ((defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).2).2.fields o_so "table") ((defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).2).2.fields o_so "smalltable"))).truthy = true → (callCFuncRet c_Objects_setobject_c_set___sizeof___impl_L2742_fn [(.ptr o_so)] h = (defaultCEnv "PyLong_FromSize_t" [(evalBinOp .add (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).2).1 (evalBinOp .mul (evalBinOp .add ((defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).2).2.fields o_so "mask") (.int 1)) (.opaque "sizeof_setentry" [])))] (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).2).2).1)) ∧
    (((evalBinOp .ne ((defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).2).2.fields o_so "table") ((defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).2).2.fields o_so "smalltable"))).truthy = false → (callCFuncRet c_Objects_setobject_c_set___sizeof___impl_L2742_fn [(.ptr o_so)] h = (defaultCEnv "PyLong_FromSize_t" [(defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).2).1] (defaultCEnv "_PyObject_SIZE" [(defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).1] (defaultCEnv "_Py_TYPE_impl" [(.ptr o_so)] h).2).2).1))

theorem c_Objects_setobject_c_set___sizeof___impl_L2742_thm : c_Objects_setobject_c_set___sizeof___impl_L2742_spec := by unfold c_Objects_setobject_c_set___sizeof___impl_L2742_spec c_Objects_setobject_c_set___sizeof___impl_L2742_fn; c_wp

/-- Mirror of `Objects/setobject.c:3023-3026` (`PySet_New`). -/
def c_Objects_setobject_c_PySet_New_L3023_fn : CFunc :=
  { name := "PySet_New"
    pyFile := "Objects/setobject.c"
    lineStart := 3023
    lineEnd := 3026
    params := ["iterable"]
    body := (.ret (.call "make_new_set" [(.unop .addr (.var "PySet_Type")), (.var "iterable")])) }

def c_Objects_setobject_c_PySet_New_L3023_spec : Prop :=
  ∀ (h : CHeap) (a_iterable : CVal),
    callCFuncRet c_Objects_setobject_c_PySet_New_L3023_fn [a_iterable] h = (defaultCEnv "make_new_set" [(evalUnOp .addr .null), a_iterable] h).1

theorem c_Objects_setobject_c_PySet_New_L3023_thm : c_Objects_setobject_c_PySet_New_L3023_spec := by unfold c_Objects_setobject_c_PySet_New_L3023_spec c_Objects_setobject_c_PySet_New_L3023_fn; c_wp

def entries : List Entry := [
  { id := "c-wp-Modules-pyexpat-c-conv-string-to-unicode-void-L259"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["conv_string_to_unicode_void"]
    statement := "conv_string_to_unicode_void satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:259-262"
    status := .proven
    prop := ``c_Modules_pyexpat_c_conv_string_to_unicode_void_L259_spec
    thm := some ``c_Modules_pyexpat_c_conv_string_to_unicode_void_L259_thm },
  { id := "c-wp-Modules-pyexpat-c-conv-string-len-to-unicode-L265"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["conv_string_len_to_unicode"]
    statement := "conv_string_len_to_unicode satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/pyexpat.c:265-274"
    status := .proven
    prop := ``c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_spec
    thm := some ``c_Modules_pyexpat_c_conv_string_len_to_unicode_L265_thm },
  { id := "c-wp-Modules-pyexpat-c-error-external-entity-ref-handler-L284"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["error_external_entity_ref_handler"]
    statement := "error_external_entity_ref_handler satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:284-291"
    status := .proven
    prop := ``c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_spec
    thm := some ``c_Modules_pyexpat_c_error_external_entity_ref_handler_L284_thm },
  { id := "c-wp-Modules-pyexpat-c-flag-error-L306"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["flag_error"]
    statement := "flag_error satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/pyexpat.c:306-311"
    status := .proven
    prop := ``c_Modules_pyexpat_c_flag_error_L306_spec
    thm := some ``c_Modules_pyexpat_c_flag_error_L306_thm },
  { id := "c-wp-Modules-pyexpat-c-call-with-frame-L314"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["call_with_frame"]
    statement := "call_with_frame satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/pyexpat.c:314-327"
    status := .proven
    prop := ``c_Modules_pyexpat_c_call_with_frame_L314_spec
    thm := some ``c_Modules_pyexpat_c_call_with_frame_L314_thm },
  { id := "c-wp-Modules-pyexpat-c-get-parse-result-L859"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["get_parse_result"]
    statement := "get_parse_result satisfies exact postconditions on all 4 branch path(s)"
    source := "Modules/pyexpat.c:859-871"
    status := .proven
    prop := ``c_Modules_pyexpat_c_get_parse_result_L859_spec
    thm := some ``c_Modules_pyexpat_c_get_parse_result_L859_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-SetReparseDeferralEnabled-impl-L886"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_SetReparseDeferralEnabled_impl"]
    statement := "pyexpat_xmlparser_SetReparseDeferralEnabled_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:886-895"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetReparseDeferralEnabled_impl_L886_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetReparseDeferralEnabled_impl_L886_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-buffer-text-getter-L1760"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_buffer_text_getter"]
    statement := "xmlparse_buffer_text_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1760-1764"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_buffer_text_getter_L1760_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_buffer_text_getter_L1760_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-buffer-size-getter-L1799"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_buffer_size_getter"]
    statement := "xmlparse_buffer_size_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1799-1803"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_buffer_size_getter_L1799_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_buffer_size_getter_L1799_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-buffer-used-getter-L1858"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_buffer_used_getter"]
    statement := "xmlparse_buffer_used_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1858-1862"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_buffer_used_getter_L1858_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_buffer_used_getter_L1858_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-namespace-prefixes-getter-L1865"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_namespace_prefixes_getter"]
    statement := "xmlparse_namespace_prefixes_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1865-1869"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_namespace_prefixes_getter_L1865_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_namespace_prefixes_getter_L1865_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-namespace-prefixes-setter-L1872"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_namespace_prefixes_setter"]
    statement := "xmlparse_namespace_prefixes_setter satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/pyexpat.c:1872-1886"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_namespace_prefixes_setter_L1872_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-ordered-attributes-getter-L1889"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_ordered_attributes_getter"]
    statement := "xmlparse_ordered_attributes_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1889-1893"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_ordered_attributes_getter_L1889_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_ordered_attributes_getter_L1889_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-ordered-attributes-setter-L1896"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_ordered_attributes_setter"]
    statement := "xmlparse_ordered_attributes_setter satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/pyexpat.c:1896-1909"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_ordered_attributes_setter_L1896_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-specified-attributes-getter-L1912"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_specified_attributes_getter"]
    statement := "xmlparse_specified_attributes_getter satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1912-1916"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_specified_attributes_getter_L1912_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_specified_attributes_getter_L1912_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-specified-attributes-setter-L1919"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_specified_attributes_setter"]
    statement := "xmlparse_specified_attributes_setter satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/pyexpat.c:1919-1932"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_specified_attributes_setter_L1919_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-ErrorString-impl-L2047"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_ErrorString_impl"]
    statement := "pyexpat_ErrorString_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:2047-2051"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_ErrorString_impl_L2047_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_ErrorString_impl_L2047_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-capsule-destructor-L2368"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_capsule_destructor"]
    statement := "pyexpat_capsule_destructor satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/pyexpat.c:2368-2377"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_capsule_destructor_L2368_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-free-L2567"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_free"]
    statement := "pyexpat_free satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Modules/pyexpat.c:2567-2570"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_free_L2567_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_free_L2567_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-GetReparseDeferralEnabled-impl-L905"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_GetReparseDeferralEnabled_impl"]
    statement := "pyexpat_xmlparser_GetReparseDeferralEnabled_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:905-909"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_GetReparseDeferralEnabled_impl_L905_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_GetReparseDeferralEnabled_impl_L905_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-SetBase-impl-L1087"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_SetBase_impl"]
    statement := "pyexpat_xmlparser_SetBase_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/pyexpat.c:1087-1094"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetBase_impl_L1087_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-GetBase-impl-L1103"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_GetBase_impl"]
    statement := "pyexpat_xmlparser_GetBase_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1103-1107"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_GetBase_impl_L1103_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_GetBase_impl_L1103_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-GetInputContext-impl-L1122"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_GetInputContext_impl"]
    statement := "pyexpat_xmlparser_GetInputContext_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/pyexpat.c:1122-1145"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_GetInputContext_impl_L1122_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-SetParamEntityParsing-impl-L1247"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_SetParamEntityParsing_impl"]
    statement := "pyexpat_xmlparser_SetParamEntityParsing_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1247-1252"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetParamEntityParsing_impl_L1247_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetParamEntityParsing_impl_L1247_thm },
  { id := "c-wp-Modules-pyexpat-c-set-activation-threshold-L1290"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["set_activation_threshold"]
    statement := "set_activation_threshold satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/pyexpat.c:1290-1304"
    status := .proven
    prop := ``c_Modules_pyexpat_c_set_activation_threshold_L1290_spec
    thm := some ``c_Modules_pyexpat_c_set_activation_threshold_L1290_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-SetBillionLaughsAttackProtect-c107e7-L1355"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl"]
    statement := "pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1355-1364"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl_L1355_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionActivationThreshold_impl_L1355_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-SetBillionLaughsAttackProtect-ef4bf7-L1396"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl"]
    statement := "pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1396-1405"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl_L1396_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetBillionLaughsAttackProtectionMaximumAmplification_impl_L1396_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-SetAllocTrackerActivationThre-c32bbb-L1425"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl"]
    statement := "pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1425-1434"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl_L1425_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerActivationThreshold_impl_L1425_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-SetAllocTrackerMaximumAmplifi-09e55b-L1465"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl"]
    statement := "pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/pyexpat.c:1465-1474"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl_L1465_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_SetAllocTrackerMaximumAmplification_impl_L1465_thm },
  { id := "c-wp-Objects-setobject-c-set-intersection-update-L1829"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_intersection_update"]
    statement := "set_intersection_update satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:1829-1839"
    status := .proven
    prop := ``c_Objects_setobject_c_set_intersection_update_L1829_spec
    thm := some ``c_Objects_setobject_c_set_intersection_update_L1829_thm },
  { id := "c-wp-Objects-setobject-c-set-intersection-update-multi-impl-L1850"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_intersection_update_multi_impl"]
    statement := "set_intersection_update_multi_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:1850-1864"
    status := .proven
    prop := ``c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_spec
    thm := some ``c_Objects_setobject_c_set_intersection_update_multi_impl_L1850_thm },
  { id := "c-wp-Objects-setobject-c-set-copy-and-difference-untracked-L2060"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_copy_and_difference_untracked"]
    statement := "set_copy_and_difference_untracked satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/setobject.c:2060-2071"
    status := .proven
    prop := ``c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_spec
    thm := some ``c_Objects_setobject_c_set_copy_and_difference_untracked_L2060_thm },
  { id := "c-wp-Objects-setobject-c-set-add-impl-L2536"
    pyFile := "Objects/setobject.c"
    pyFns := ["set_add_impl"]
    statement := "set_add_impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:2536-2542"
    status := .proven
    prop := ``c_Objects_setobject_c_set_add_impl_L2536_spec
    thm := some ``c_Objects_setobject_c_set_add_impl_L2536_thm },
  { id := "c-wp-Objects-setobject-c-set-sizeof-impl-L2742"
    pyFile := "Objects/setobject.c"
    pyFns := ["set___sizeof___impl"]
    statement := "set___sizeof___impl satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/setobject.c:2742-2750"
    status := .proven
    prop := ``c_Objects_setobject_c_set___sizeof___impl_L2742_spec
    thm := some ``c_Objects_setobject_c_set___sizeof___impl_L2742_thm },
  { id := "c-wp-Objects-setobject-c-PySet-New-L3023"
    pyFile := "Objects/setobject.c"
    pyFns := ["PySet_New"]
    statement := "PySet_New satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/setobject.c:3023-3026"
    status := .proven
    prop := ``c_Objects_setobject_c_PySet_New_L3023_spec
    thm := some ``c_Objects_setobject_c_PySet_New_L3023_thm }
]

end PyLean.CWP.CWave9d
