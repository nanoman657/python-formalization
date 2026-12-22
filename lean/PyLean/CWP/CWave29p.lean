import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave29p

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/pyexpat.c:171-202` (`set_xml_error`). -/
def c_Modules_pyexpat_c_set_xml_error_L171_fn : CFunc :=
  { name := "set_xml_error"
    pyFile := "Modules/pyexpat.c"
    lineStart := 171
    lineEnd := 202
    params := ["state", "code", "lineno", "column", "errmsg"]
    body := (.seq (.ifElse (.binop .eq (.var "errmsg") (.int 0)) (.callAssign "arg" "PyUnicode_FromFormat" [(.str "%s: line %llu, column %llu"), (.call "PyExpat_XML_ErrorString" [(.var "code")]), (.var "lineno"), (.var "column")]) (.callAssign "arg" "PyUnicode_FromStringAndSize" [(.var "errmsg"), (.call "strlen" [(.var "errmsg")])])) (.seq (.ifElse (.binop .eq (.var "arg") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "PyObject_CallOneArg" [(.field (.var "state") "error"), (.var "arg")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "arg")])) (.seq (.ifElse (.binop .and (.binop .and (.binop .and (.binop .ne (.var "res") (.int 0)) (.call "set_xml_error_attr_code" [(.var "res"), (.var "code")])) (.call "set_xml_error_attr_location" [(.var "res"), (.str "lineno"), (.var "lineno")])) (.call "set_xml_error_attr_location" [(.var "res"), (.str "offset"), (.var "column")])) (.exprStmt (.call "PyErr_SetObject" [(.field (.var "state") "error"), (.var "res")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")])) (.ret (.int 0)))))))) }

def c_Modules_pyexpat_c_set_xml_error_L171_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_code : CVal) (a_lineno : CVal) (a_column : CVal) (a_errmsg : CVal),
    (let s_1 := defaultCEnv "strlen" [a_errmsg] h; let s_2 := defaultCEnv "PyUnicode_FromStringAndSize" [a_errmsg, s_1.1] s_1.2; (((evalBinOp .eq a_errmsg (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_set_xml_error_L171_fn [(CVal.ptr o_state), a_code, a_lineno, a_column, a_errmsg] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyExpat_XML_ErrorString" [a_code] h; let s_2 := defaultCEnv "PyUnicode_FromFormat" [(CVal.str "%s: line %llu, column %llu"), s_1.1, a_lineno, a_column] s_1.2; (((evalBinOp .eq a_errmsg (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_set_xml_error_L171_fn [(CVal.ptr o_state), a_code, a_lineno, a_column, a_errmsg] h = (CVal.int 0))))

theorem c_Modules_pyexpat_c_set_xml_error_L171_thm : c_Modules_pyexpat_c_set_xml_error_L171_spec := by unfold c_Modules_pyexpat_c_set_xml_error_L171_spec c_Modules_pyexpat_c_set_xml_error_L171_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:353-394` (`call_character_handler`). -/
def c_Modules_pyexpat_c_call_character_handler_L353_fn : CFunc :=
  { name := "call_character_handler"
    pyFile := "Modules/pyexpat.c"
    lineStart := 353
    lineEnd := 394
    params := ["self", "buffer", "len"]
    body := (.seq (.ifElse (.unop .not (.call "have_handler" [(.var "self"), (.int 3)])) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "temp" "conv_string_len_to_unicode" [(.var "buffer"), (.var "len")]) (.seq (.ifElse (.binop .eq (.var "temp") (.int 0)) (.seq (.exprStmt (.call "flag_error" [(.var "self")])) (.seq (.exprStmt (.call "PyExpat_XML_SetCharacterDataHandler" [(.field (.var "self") "itself"), (.var "noop_character_data_handler")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "args" "PyTuple_New" [(.int 1)]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.exprStmt (.call "__cwp_PyTuple_SET_ITEM" [(.var "args"), (.int 0), (.var "temp")])) (.seq (.ifElse (.unop .not (.call "have_handler" [(.var "self"), (.int 3)])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "self") "in_callback" (.int 1)) (.seq (.callAssign "temp" "call_with_frame" [(.str "CharacterData"), (.int 381), (.index (.field (.var "self") "handlers") (.int 3)), (.var "args"), (.var "self")]) (.seq (.assignField (.var "self") "in_callback" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.seq (.ifElse (.binop .eq (.var "temp") (.int 0)) (.seq (.exprStmt (.call "flag_error" [(.var "self")])) (.seq (.exprStmt (.call "PyExpat_XML_SetCharacterDataHandler" [(.field (.var "self") "itself"), (.var "noop_character_data_handler")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "temp")])) (.ret (.int 0))))))))))))))) }

def c_Modules_pyexpat_c_call_character_handler_L353_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_buffer : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "have_handler" [(CVal.ptr o_self), (CVal.int 3)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules_pyexpat_c_call_character_handler_L353_fn [(CVal.ptr o_self), a_buffer, a_len] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "have_handler" [(CVal.ptr o_self), (CVal.int 3)] h; let s_2 := defaultCEnv "conv_string_len_to_unicode" [a_buffer, a_len] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_call_character_handler_L353_fn [(CVal.ptr o_self), a_buffer, a_len] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "have_handler" [(CVal.ptr o_self), (CVal.int 3)] h; let s_2 := defaultCEnv "conv_string_len_to_unicode" [a_buffer, a_len] s_1.2; let s_3 := defaultCEnv "PyTuple_New" [(CVal.int 1)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_call_character_handler_L353_fn [(CVal.ptr o_self), a_buffer, a_len] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_pyexpat_c_call_character_handler_L353_thm : c_Modules_pyexpat_c_call_character_handler_L353_spec := by unfold c_Modules_pyexpat_c_call_character_handler_L353_spec c_Modules_pyexpat_c_call_character_handler_L353_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:409-433` (`my_CharacterDataHandler`). -/
def c_Modules_pyexpat_c_my_CharacterDataHandler_L409_fn : CFunc :=
  { name := "my_CharacterDataHandler"
    pyFile := "Modules/pyexpat.c"
    lineStart := 409
    lineEnd := 433
    params := ["userData", "data", "len"]
    body := (.seq (.assignLocal "self" (.var "userData")) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.field (.var "self") "buffer") (.int 0)) (.binop .gt (.var "len") (.binop .sub (.field (.var "self") "buffer_size") (.field (.var "self") "buffer_used")))) (.seq (.ifElse (.binop .lt (.call "flush_character_buffer" [(.var "self")]) (.int 0)) (.ret .void) .nop) (.ifElse (.unop .not (.call "have_handler" [(.var "self"), (.int 3)])) (.ret .void) .nop)) .nop) (.ifElse (.binop .or (.binop .eq (.field (.var "self") "buffer") (.int 0)) (.binop .gt (.var "len") (.binop .sub (.field (.var "self") "buffer_size") (.field (.var "self") "buffer_used")))) (.exprStmt (.call "call_character_handler" [(.var "self"), (.var "data"), (.var "len")])) (.seq (.exprStmt (.call "memcpy" [(.binop .add (.field (.var "self") "buffer") (.field (.var "self") "buffer_used")), (.var "data"), (.binop .mul (.var "len") (.opaque "sizeof_XML_Char" []))])) (.assignField (.var "self") "buffer_used" (.binop .add (.field (.var "self") "buffer_used") (.var "len")))))))) }

def c_Modules_pyexpat_c_my_CharacterDataHandler_L409_spec : Prop :=
  ∀ (h : CHeap) (o_userData : Nat) (a_data : CVal) (a_len : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules_pyexpat_c_my_CharacterDataHandler_L409_fn [(CVal.ptr o_userData), a_data, a_len] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "flush_character_buffer" [(CVal.ptr o_userData)] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .and (evalBinOp .ne (s_1.2.fields o_userData "buffer") (CVal.int 0)) (evalBinOp .gt a_len (evalBinOp .sub (s_1.2.fields o_userData "buffer_size") (s_1.2.fields o_userData "buffer_used"))))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_my_CharacterDataHandler_L409_fn [(CVal.ptr o_userData), a_data, a_len] h = CVal.void)))

theorem c_Modules_pyexpat_c_my_CharacterDataHandler_L409_thm : c_Modules_pyexpat_c_my_CharacterDataHandler_L409_spec := by unfold c_Modules_pyexpat_c_my_CharacterDataHandler_L409_spec c_Modules_pyexpat_c_my_CharacterDataHandler_L409_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:436-528` (`my_StartElementHandler`). -/
def c_Modules_pyexpat_c_my_StartElementHandler_L436_fn (fuel : Nat) : CFunc :=
  { name := "my_StartElementHandler"
    pyFile := "Modules/pyexpat.c"
    lineStart := 436
    lineEnd := 528
    params := ["userData", "name", "atts"]
    body := (.seq (.assignLocal "self" (.var "userData")) (.ifElse (.call "have_handler" [(.var "self"), (.int 0)]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.ifElse (.binop .lt (.call "flush_character_buffer" [(.var "self")]) (.int 0)) (.ret .void) .nop) (.seq (.ifElse (.field (.var "self") "specified_attributes") (.callAssign "max" "PyExpat_XML_GetSpecifiedAttributeCount" [(.field (.var "self") "itself")]) (.seq (.assignLocal "max" (.int 0)) (.whileLoop fuel (.binop .ne (.index (.var "atts") (.var "max")) (.int 0)) (.assignLocal "max" (.binop .add (.var "max") (.int 2)))))) (.seq (.assignLocal "ordered_attributes" (.field (.var "self") "ordered_attributes")) (.seq (.ifElse (.var "ordered_attributes") (.callAssign "container" "PyList_New" [(.var "max")]) (.callAssign "container" "PyDict_New" [])) (.seq (.ifElse (.binop .eq (.var "container") (.int 0)) (.seq (.exprStmt (.call "flag_error" [(.var "self")])) (.ret .void)) .nop) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "max")) (.seq (.seq (.callAssign "n" "string_intern" [(.var "self"), (.index (.var "atts") (.var "i"))]) (.seq (.ifElse (.binop .eq (.var "n") (.int 0)) (.seq (.exprStmt (.call "flag_error" [(.var "self")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "container")])) (.ret .void))) .nop) (.seq (.callAssign "v" "conv_string_to_unicode" [(.index (.var "atts") (.binop .add (.var "i") (.int 1)))]) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "flag_error" [(.var "self")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "container")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "n")])) (.ret .void)))) .nop) (.ifElse (.var "ordered_attributes") (.seq (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "container"), (.var "i"), (.var "n")])) (.exprStmt (.call "__cwp_PyList_SET_ITEM" [(.var "container"), (.binop .add (.var "i") (.int 1)), (.var "v")]))) (.ifElse (.call "PyDict_SetItem" [(.var "container"), (.var "n"), (.var "v")]) (.seq (.exprStmt (.call "flag_error" [(.var "self")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "n")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "container")])) (.ret .void))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "n")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "v")]))))))))) (.assignLocal "i" (.binop .add (.var "i") (.int 2)))))) (.seq (.callAssign "args" "string_intern" [(.var "self"), (.var "name")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "container")])) (.ret .void)) .nop) (.seq (.callAssign "args" "Py_BuildValue" [(.str "(NN)"), (.var "args"), (.var "container")]) (.seq (.ifElse (.binop .eq (.var "args") (.int 0)) (.ret .void) .nop) (.seq (.ifElse (.unop .not (.call "have_handler" [(.var "self"), (.int 0)])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.ret .void)) .nop) (.seq (.assignField (.var "self") "in_callback" (.int 1)) (.seq (.callAssign "rv" "call_with_frame" [(.str "StartElement"), (.int 518), (.index (.field (.var "self") "handlers") (.int 0)), (.var "args"), (.var "self")]) (.seq (.assignField (.var "self") "in_callback" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "args")])) (.seq (.ifElse (.binop .eq (.var "rv") (.int 0)) (.seq (.exprStmt (.call "flag_error" [(.var "self")])) (.ret .void)) .nop) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "rv")]))))))))))))))))))) .nop)) }

def c_Modules_pyexpat_c_my_StartElementHandler_L436_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_userData : Nat) (a_name : CVal) (o_atts : Nat),
    (let s_1 := defaultCEnv "have_handler" [(CVal.ptr o_userData), (CVal.int 0)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; ((s_1.1).truthy = true → (s_2.1).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_my_StartElementHandler_L436_fn (fuel + 2)) [(CVal.ptr o_userData), a_name, (CVal.ptr o_atts)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "have_handler" [(CVal.ptr o_userData), (CVal.int 0)] h; let s_2 := defaultCEnv "PyErr_Occurred" [] s_1.2; let s_3 := defaultCEnv "flush_character_buffer" [(CVal.ptr o_userData)] s_2.2; ((s_1.1).truthy = true → (s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_my_StartElementHandler_L436_fn (fuel + 2)) [(CVal.ptr o_userData), a_name, (CVal.ptr o_atts)] h = CVal.void)))

theorem c_Modules_pyexpat_c_my_StartElementHandler_L436_thm : c_Modules_pyexpat_c_my_StartElementHandler_L436_spec := by unfold c_Modules_pyexpat_c_my_StartElementHandler_L436_spec c_Modules_pyexpat_c_my_StartElementHandler_L436_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:927-973` (`pyexpat_xmlparser_Parse_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_fn (fuel : Nat) : CFunc :=
  { name := "pyexpat_xmlparser_Parse_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 927
    lineEnd := 973
    params := ["self", "cls", "data", "isfinal"]
    body := (.seq (.ifElse (.field (.var "self") "in_callback") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "cannot call Parse() from within a handler")])) (.ret (.int 0))) .nop) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "data")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.assignField (.var "view") "buf" (.int 0)) (.seq (.callAssign "s" "PyUnicode_AsUTF8AndSize" [(.var "data"), (.unop .addr (.var "slen"))]) (.seq (.ifElse (.binop .eq (.var "s") (.int 0)) (.ret (.int 0)) .nop) (.exprStmt (.call "PyExpat_XML_SetEncoding" [(.field (.var "self") "itself"), (.str "utf-8")]))))) (.seq (.ifElse (.binop .lt (.call "PyObject_GetBuffer" [(.var "data"), (.unop .addr (.var "view")), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "s" (.field (.var "view") "buf")) (.assignLocal "slen" (.field (.var "view") "len"))))) (.seq (.whileLoop fuel (.binop .gt (.var "slen") (.binop .shl (.int 1) (.int 20))) (.seq (.callAssign "rc" "PyExpat_XML_Parse" [(.field (.var "self") "itself"), (.var "s"), (.binop .shl (.int 1) (.int 20)), (.int 0)]) (.seq (.ifElse (.unop .not (.var "rc")) .nop .nop) (.seq (.assignLocal "s" (.binop .add (.var "s") (.binop .shl (.int 1) (.int 20)))) (.assignLocal "slen" (.binop .sub (.var "slen") (.binop .shl (.int 1) (.int 20)))))))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.var "slen") (.int 2147483647))])) (.seq (.callAssign "rc" "PyExpat_XML_Parse" [(.field (.var "self") "itself"), (.var "s"), (.var "slen"), (.var "isfinal")]) (.seq (.ifElse (.binop .ne (.field (.var "view") "buf") (.int 0)) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) .nop) (.ret (.call "get_parse_result" [(.var "state"), (.var "self"), (.var "rc")]))))))))) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal) (o_data : Nat) (a_isfinal : CVal),
    (((h.fields o_self "in_callback")).truthy = true → ((callCFuncHeap (c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, (CVal.ptr o_data), a_isfinal] h).exc.isSome = true ∧ callCFuncRet (c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, (CVal.ptr o_data), a_isfinal] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_data "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GetBuffer" [(CVal.ptr o_data), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; (((h.fields o_self "in_callback")).truthy = false → (s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, (CVal.ptr o_data), a_isfinal] h = (CVal.int 0))))

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_spec c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:980-1016` (`readinst`). -/
def c_Modules_pyexpat_c_readinst_L980_fn : CFunc :=
  { name := "readinst"
    pyFile := "Modules/pyexpat.c"
    lineStart := 980
    lineEnd := 1016
    params := ["buf", "buf_size", "meth"]
    body := (.seq (.callAssign "str" "PyObject_CallFunction" [(.var "meth"), (.str "i"), (.var "buf_size")]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) .nop .nop) (.seq (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "str")]), (.binop .shl (.int 1) (.int 27))]) (.callAssign "ptr" "__cwp_PyBytes_AS_STRING" [(.var "str")]) (.ifElse (.call "__cwp_PyObject_TypeCheck" [(.var "str"), (.unop .addr (.var "PyByteArray_Type"))]) (.callAssign "ptr" "__cwp_PyByteArray_AS_STRING" [(.var "str")]) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "read() did not return a bytes object (type=%.400s)"), (.field (.call "__cwp_Py_TYPE" [(.var "str")]) "tp_name")])))) (.seq (.callAssign "len" "__cwp_Py_SIZE" [(.var "str")]) (.seq (.ifElse (.binop .gt (.var "len") (.var "buf_size")) (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "read() returned too much data: %i bytes requested, %zd returned"), (.var "buf_size"), (.var "len")])) .nop) (.seq (.exprStmt (.call "memcpy" [(.var "buf"), (.var "ptr"), (.var "len")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "str")])) (.seq (.ret (.var "len")) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "str")])) (.ret (.unop .neg (.int 1)))))))))))) }

def c_Modules_pyexpat_c_readinst_L980_spec : Prop :=
  ∀ (h : CHeap) (a_buf : CVal) (a_buf_size : CVal) (a_meth : CVal),
    (let s_1 := defaultCEnv "PyObject_CallFunction" [a_meth, (CVal.str "i"), a_buf_size] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_2.2; let s_4 := defaultCEnv "__cwp_PyBytes_AS_STRING" [s_1.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_SIZE" [s_1.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (s_3.1).truthy = true → ((evalBinOp .gt s_5.1 a_buf_size)).truthy = false → (callCFuncRet c_Modules_pyexpat_c_readinst_L980_fn [a_buf, a_buf_size, a_meth] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "PyObject_CallFunction" [a_meth, (CVal.str "i"), a_buf_size] h; let s_2 := defaultCEnv "__cwp_Py_TYPE" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 27))] s_2.2; let s_4 := defaultCEnv "__cwp_PyBytes_AS_STRING" [s_1.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_SIZE" [s_1.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → ((evalBinOp .gt s_5.1 a_buf_size)).truthy = false → (callCFuncRet c_Modules_pyexpat_c_readinst_L980_fn [a_buf, a_buf_size, a_meth] h = s_5.1)))

theorem c_Modules_pyexpat_c_readinst_L980_thm : c_Modules_pyexpat_c_readinst_L980_spec := by unfold c_Modules_pyexpat_c_readinst_L980_spec c_Modules_pyexpat_c_readinst_L980_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:1031-1075` (`pyexpat_xmlparser_ParseFile_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_fn (fuel : Nat) : CFunc :=
  { name := "pyexpat_xmlparser_ParseFile_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1031
    lineEnd := 1075
    params := ["self", "cls", "file"]
    body := (.seq (.ifElse (.field (.var "self") "in_callback") (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "cannot call ParseFile() from within a handler")])) (.ret (.int 0))) .nop) (.seq (.assignLocal "rv" (.int 1)) (.seq (.assignLocal "readmethod" (.int 0)) (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.ifElse (.binop .lt (.call "PyObject_GetOptionalAttr" [(.var "file"), (.field (.var "state") "str_read"), (.unop .addr (.var "readmethod"))]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.var "readmethod") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "argument must have 'read' attribute")])) (.ret (.int 0))) .nop) (.seq (.seq .nop (.whileLoop fuel (.bool true) (.seq (.callAssign "buf" "PyExpat_XML_GetBuffer" [(.field (.var "self") "itself"), (.int 2048)]) (.seq (.ifElse (.binop .eq (.var "buf") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "readmethod")])) (.ret (.call "get_parse_result" [(.var "state"), (.var "self"), (.int 0)]))) .nop) (.seq (.callAssign "bytes_read" "readinst" [(.var "buf"), (.int 2048), (.var "readmethod")]) (.seq (.ifElse (.binop .lt (.var "bytes_read") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "readmethod")])) (.ret (.int 0))) .nop) (.seq (.callAssign "rv" "PyExpat_XML_ParseBuffer" [(.field (.var "self") "itself"), (.var "bytes_read"), (.binop .eq (.var "bytes_read") (.int 0))]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "readmethod")])) (.ret (.int 0))) .nop) (.ifElse (.binop .or (.unop .not (.var "rv")) (.binop .eq (.var "bytes_read") (.int 0))) .nop .nop))))))))) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "readmethod")])) (.ret (.call "get_parse_result" [(.var "state"), (.var "self"), (.var "rv")])))))))))) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_file : CVal),
    (((h.fields o_self "in_callback")).truthy = true → ((callCFuncHeap (c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_file] h).exc.isSome = true ∧ callCFuncRet (c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_file] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [a_file, (fieldVal s_1.2 s_1.1 "str_read"), (evalUnOp .addr (CVal.int 0))] s_1.2; (((h.fields o_self "in_callback")).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_file] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "PyObject_GetOptionalAttr" [a_file, (fieldVal s_1.2 s_1.1 "str_read"), (evalUnOp .addr (CVal.int 0))] s_1.2; (((h.fields o_self "in_callback")).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((callCFuncHeap (c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_file] h).exc.isSome = true ∧ callCFuncRet (c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_file] h = (CVal.int 0))))

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_spec c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:1160-1229` (`pyexpat_xmlparser_ExternalEntityParserCreate_impl`). -/
def c_Modules_pyexpat_c_pyexpat_xmlparser_ExternalEntityParserCreate_impl_L1160_fn (fuel : Nat) : CFunc :=
  { name := "pyexpat_xmlparser_ExternalEntityParserCreate_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1160
    lineEnd := 1229
    params := ["self", "cls", "context", "encoding"]
    body := (.seq (.callAssign "state" "PyType_GetModuleState" [(.var "cls")]) (.seq (.callAssign "new_parser" "_PyObject_GC_New" [(.field (.var "state") "xml_parse_type")]) (.seq (.ifElse (.binop .eq (.var "new_parser") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "new_parser") "buffer_size" (.field (.var "self") "buffer_size")) (.seq (.assignField (.var "new_parser") "buffer_used" (.int 0)) (.seq (.assignField (.var "new_parser") "buffer" (.int 0)) (.seq (.assignField (.var "new_parser") "ordered_attributes" (.field (.var "self") "ordered_attributes")) (.seq (.assignField (.var "new_parser") "specified_attributes" (.field (.var "self") "specified_attributes")) (.seq (.assignField (.var "new_parser") "in_callback" (.int 0)) (.seq (.assignField (.var "new_parser") "ns_prefixes" (.field (.var "self") "ns_prefixes")) (.seq (.assignField (.var "new_parser") "reparse_deferral_enabled" (.field (.var "self") "reparse_deferral_enabled")) (.seq (.assignField (.var "new_parser") "itself" (.call "PyExpat_XML_ExternalEntityParserCreate" [(.field (.var "self") "itself"), (.var "context"), (.var "encoding")])) (.seq (.assignField (.var "new_parser") "parent" (.call "__cwp_Py_NewRef" [(.var "self")])) (.seq (.assignField (.var "new_parser") "handlers" (.int 0)) (.seq (.assignField (.var "new_parser") "intern" (.call "__cwp_Py_XNewRef" [(.field (.var "self") "intern")])) (.seq (.ifElse (.binop .ne (.field (.var "self") "buffer") (.int 0)) (.seq (.assignField (.var "new_parser") "buffer" (.call "PyMem_Malloc" [(.field (.var "new_parser") "buffer_size")])) (.ifElse (.binop .eq (.field (.var "new_parser") "buffer") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_parser")])) (.ret (.call "PyErr_NoMemory" []))) .nop)) .nop) (.seq (.ifElse (.unop .not (.field (.var "new_parser") "itself")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_parser")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.seq (.exprStmt (.call "PyExpat_XML_SetUserData" [(.field (.var "new_parser") "itself"), (.var "new_parser")])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "handler_info") (.var "i")) "name") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))) (.seq (.assignField (.var "new_parser") "handlers" (.ite (.binop .gt (.var "i") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_PyObject__" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.var "i") (.opaque "sizeof_PyObject__" []))]))) (.seq (.ifElse (.unop .not (.field (.var "new_parser") "handlers")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "new_parser")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.seq (.exprStmt (.call "clear_handlers" [(.var "new_parser"), (.int 1)])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "handler_info") (.var "i")) "name") (.int 0)) (.seq (.seq (.assignLocal "handler" (.index (.field (.var "self") "handlers") (.var "i"))) (.ifElse (.binop .ne (.var "handler") (.int 0)) (.seq (.assignIndex (.field (.var "new_parser") "handlers") (.var "i") (.call "__cwp_Py_NewRef" [(.var "handler")])) (.seq (.assignLocal "info" (.index (.var "handler_info") (.var "i"))) (.exprStmt (.call "CALL_XML_HANDLER_SETTER" [(.unop .addr (.var "info")), (.field (.var "new_parser") "itself"), (.field (.var "info") "handler")])))) .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "new_parser")])) (.ret (.var "new_parser")))))))))))))))))))))))))) }

def c_Modules_pyexpat_c_pyexpat_xmlparser_ExternalEntityParserCreate_impl_L1160_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_self : Nat) (a_cls : CVal) (a_context : CVal) (a_encoding : CVal),
    (let s_1 := defaultCEnv "PyType_GetModuleState" [a_cls] h; let s_2 := defaultCEnv "_PyObject_GC_New" [(fieldVal s_1.2 s_1.1 "xml_parse_type")] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_pyexpat_xmlparser_ExternalEntityParserCreate_impl_L1160_fn (fuel + 2)) [(CVal.ptr o_self), a_cls, a_context, a_encoding] h = (CVal.int 0))))

theorem c_Modules_pyexpat_c_pyexpat_xmlparser_ExternalEntityParserCreate_impl_L1160_thm : c_Modules_pyexpat_c_pyexpat_xmlparser_ExternalEntityParserCreate_impl_L1160_spec := by unfold c_Modules_pyexpat_c_pyexpat_xmlparser_ExternalEntityParserCreate_impl_L1160_spec c_Modules_pyexpat_c_pyexpat_xmlparser_ExternalEntityParserCreate_impl_L1160_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:1523-1564` (`PyUnknownEncodingHandler`). -/
def c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_fn (fuel : Nat) : CFunc :=
  { name := "PyUnknownEncodingHandler"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1523
    lineEnd := 1564
    params := ["encodingHandlerData", "name", "info"]
    body := (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.seq (.callAssign "u" "PyUnicode_Decode" [(.var "template_buffer"), (.int 256), (.var "name"), (.str "replace")]) (.seq (.ifElse (.binop .eq (.var "u") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "u")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .ne (.call "__cwp_PyUnicode_GET_LENGTH" [(.var "u")]) (.int 256)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "u")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "multi-byte encodings are not supported")])) (.ret (.int 0)))) .nop) (.seq (.assignLocal "kind" (.field (.field (.var "u") "state") "kind")) (.seq (.callAssign "data" "_PyUnicode_DATA" [(.var "u")]) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.int 256)) (.seq (.seq (.callAssign "ch" "PyUnicode_READ" [(.var "kind"), (.var "data"), (.var "i")]) (.ifElse (.binop .ne (.var "ch") (.int 65533)) (.assignIndex (.field (.var "info") "map") (.var "i") (.var "ch")) (.assignIndex (.field (.var "info") "map") (.var "i") (.unop .neg (.int 1))))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.assignField (.var "info") "data" (.int 0)) (.seq (.assignField (.var "info") "convert" (.int 0)) (.seq (.assignField (.var "info") "release" (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "u")])) (.ret (.int 1))))))))))))) }

def c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_encodingHandlerData : CVal) (a_name : CVal) (o_info : Nat),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_fn (fuel + 2)) [a_encodingHandlerData, a_name, (CVal.ptr o_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyUnicode_Decode" [CVal.null, (CVal.int 256), a_name, (CVal.str "replace")] s_1.2; ((s_1.1).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_fn (fuel + 2)) [a_encodingHandlerData, a_name, (CVal.ptr o_info)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyUnicode_Decode" [CVal.null, (CVal.int 256), a_name, (CVal.str "replace")] s_1.2; let s_3 := defaultCEnv "__cwp_PyUnicode_GET_LENGTH" [s_2.1] s_2.2; ((s_1.1).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne s_3.1 (CVal.int 256))).truthy = true → ((callCFuncHeap (c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_fn (fuel + 2)) [a_encodingHandlerData, a_name, (CVal.ptr o_info)] h).exc.isSome = true ∧ callCFuncRet (c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_fn (fuel + 2)) [a_encodingHandlerData, a_name, (CVal.ptr o_info)] h = (CVal.int 0))))

theorem c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_thm : c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_spec := by unfold c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_spec c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:1568-1627` (`newxmlparseobject`). -/
def c_Modules_pyexpat_c_newxmlparseobject_L1568_fn (fuel : Nat) : CFunc :=
  { name := "newxmlparseobject"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1568
    lineEnd := 1627
    params := ["state", "encoding", "namespace_separator", "intern"]
    body := (.seq (.callAssign "self" "_PyObject_GC_New" [(.field (.var "state") "xml_parse_type")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignField (.var "self") "buffer" (.int 0)) (.seq (.assignField (.var "self") "buffer_size" (.int 8192)) (.seq (.assignField (.var "self") "buffer_used" (.int 0)) (.seq (.assignField (.var "self") "ordered_attributes" (.int 0)) (.seq (.assignField (.var "self") "specified_attributes" (.int 0)) (.seq (.assignField (.var "self") "in_callback" (.int 0)) (.seq (.assignField (.var "self") "ns_prefixes" (.int 0)) (.seq (.assignField (.var "self") "handlers" (.int 0)) (.seq (.assignField (.var "self") "intern" (.call "__cwp_Py_XNewRef" [(.var "intern")])) (.seq (.assignField (.var "self") "reparse_deferral_enabled" (.int 1)) (.seq (.assignField (.var "self") "itself" (.call "PyExpat_XML_ParserCreate_MM" [(.var "encoding"), (.unop .addr (.var "ExpatMemoryHandler")), (.var "namespace_separator")])) (.seq (.assignField (.var "self") "parent" (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "self") "itself") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "XML_ParserCreate failed")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "self")])) (.ret (.int 0)))) .nop) (.seq (.exprStmt (.call "XML_SetHashSalt16Bytes" [(.field (.var "self") "itself"), (.field (.field (.var "_Py_HashSecret") "expat") "hashsalt16")])) (.seq (.exprStmt (.call "PyExpat_XML_SetUserData" [(.field (.var "self") "itself"), (.var "self")])) (.seq (.exprStmt (.call "PyExpat_XML_SetUnknownEncodingHandler" [(.field (.var "self") "itself"), (.var "PyUnknownEncodingHandler"), (.int 0)])) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .ne (.field (.index (.var "handler_info") (.var "i")) "name") (.int 0)) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))) (.seq (.assignField (.var "self") "handlers" (.ite (.binop .gt (.var "i") (.binop .div (.int 9223372036854775807) (.opaque "sizeof_PyObject__" []))) (.int 0) (.call "PyMem_Malloc" [(.binop .mul (.var "i") (.opaque "sizeof_PyObject__" []))]))) (.seq (.ifElse (.unop .not (.field (.var "self") "handlers")) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "self")])) (.ret (.call "PyErr_NoMemory" []))) .nop) (.seq (.exprStmt (.call "clear_handlers" [(.var "self"), (.int 1)])) (.seq (.exprStmt (.call "PyObject_GC_Track" [(.var "self")])) (.ret (.var "self"))))))))))))))))))))))))) }

def c_Modules_pyexpat_c_newxmlparseobject_L1568_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_state : Nat) (a_encoding : CVal) (a_namespace_separator : CVal) (a_intern : CVal),
    (let s_1 := defaultCEnv "_PyObject_GC_New" [(h.fields o_state "xml_parse_type")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_newxmlparseobject_L1568_fn (fuel + 2)) [(CVal.ptr o_state), a_encoding, a_namespace_separator, a_intern] h = (CVal.int 0))))

theorem c_Modules_pyexpat_c_newxmlparseobject_L1568_thm : c_Modules_pyexpat_c_newxmlparseobject_L1568_spec := by unfold c_Modules_pyexpat_c_newxmlparseobject_L1568_spec c_Modules_pyexpat_c_newxmlparseobject_L1568_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:1695-1740` (`xmlparse_handler_setter`). -/
def c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_fn : CFunc :=
  { name := "xmlparse_handler_setter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1695
    lineEnd := 1740
    params := ["op", "v", "closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "hi" (.var "closure")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.binop .sub (.var "hi") (.var "handler_info")) (.binop .add (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_" [])) (.int 0)))])) (.seq (.assignLocal "handlernum" (.binop .sub (.var "hi") (.var "handler_info"))) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Cannot delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "handlernum") (.int 3)) (.ifElse (.binop .lt (.call "flush_character_buffer" [(.var "self")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.assignLocal "c_handler" (.int 0)) (.seq (.ifElse (.binop .eq (.var "v") (.unop .addr (.opaque "Py_None" []))) (.seq (.ifElse (.binop .and (.binop .eq (.var "handlernum") (.int 3)) (.field (.var "self") "in_callback")) (.assignLocal "c_handler" (.var "noop_character_data_handler")) .nop) (.assignLocal "v" (.int 0))) (.ifElse (.binop .ne (.var "v") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.var "v")])) (.assignLocal "c_handler" (.field (.index (.var "handler_info") (.var "handlernum")) "handler"))) .nop)) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.index (.field (.var "self") "handlers") (.var "handlernum"))), (.var "v")])) (.seq (.exprStmt (.call "CALL_XML_HANDLER_SETTER" [(.unop .addr (.index (.var "handler_info") (.var "handlernum"))), (.field (.var "self") "itself"), (.var "c_handler")])) (.ret (.int 0)))))))))))) }

def c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_v : Nat) (a_closure : CVal),
    (((evalBinOp .eq (CVal.ptr o_v) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_fn [(CVal.ptr o_op), (CVal.ptr o_v), a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_fn [(CVal.ptr o_op), (CVal.ptr o_v), a_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (CVal.ptr o_v) (CVal.int 0))).truthy = false → ((evalBinOp .eq (evalBinOp .sub a_closure CVal.null) (CVal.int 3))).truthy = false → ((evalBinOp .eq (CVal.ptr o_v) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .ne (CVal.ptr o_v) (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_fn [(CVal.ptr o_op), (CVal.ptr o_v), a_closure] h = (CVal.int 0)))

theorem c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_thm : c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_spec := by unfold c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_spec c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:1767-1796` (`xmlparse_buffer_text_setter`). -/
def c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_fn : CFunc :=
  { name := "xmlparse_buffer_text_setter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1767
    lineEnd := 1796
    params := ["op", "v", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Cannot delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "b" "PyObject_IsTrue" [(.var "v")]) (.seq (.ifElse (.binop .lt (.var "b") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.var "b") (.ifElse (.binop .eq (.field (.var "self") "buffer") (.int 0)) (.seq (.assignField (.var "self") "buffer" (.call "PyMem_Malloc" [(.field (.var "self") "buffer_size")])) (.seq (.ifElse (.binop .eq (.field (.var "self") "buffer") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.assignField (.var "self") "buffer_used" (.int 0)))) .nop) (.ifElse (.binop .ne (.field (.var "self") "buffer") (.int 0)) (.seq (.ifElse (.binop .lt (.call "flush_character_buffer" [(.var "self")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "PyMem_Free" [(.field (.var "self") "buffer")])) (.assignField (.var "self") "buffer" (.int 0)))) .nop)) (.ret (.int 0))))))) }

def c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_v : CVal) (a__unused_closure : CVal),
    (((evalBinOp .eq a_v (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_fn [(CVal.ptr o_op), a_v, a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_fn [(CVal.ptr o_op), a_v, a__unused_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyObject_IsTrue" [a_v] h; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_fn [(CVal.ptr o_op), a_v, a__unused_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyObject_IsTrue" [a_v] h; (((evalBinOp .eq a_v (CVal.int 0))).truthy = false → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (s_1.1).truthy = true → ((evalBinOp .eq (s_1.2.fields o_op "buffer") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_fn [(CVal.ptr o_op), a_v, a__unused_closure] h = (CVal.int 0))))

theorem c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_thm : c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_spec := by unfold c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_spec c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:1806-1855` (`xmlparse_buffer_size_setter`). -/
def c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_fn : CFunc :=
  { name := "xmlparse_buffer_size_setter"
    pyFile := "Modules/pyexpat.c"
    lineStart := 1806
    lineEnd := 1855
    params := ["op", "v", "_unused_closure"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .eq (.var "v") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_RuntimeError"), (.str "Cannot delete attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 24))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "buffer_size must be an integer")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "new_buffer_size" "PyLong_AsLong" [(.var "v")]) (.seq (.ifElse (.binop .le (.var "new_buffer_size") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "buffer_size must be greater than zero")])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .eq (.var "new_buffer_size") (.field (.var "self") "buffer_size")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .gt (.var "new_buffer_size") (.int 2147483647)) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "buffer_size must not be greater than %i"), (.int 2147483647)])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "self") "buffer") (.int 0)) (.seq (.ifElse (.binop .ne (.field (.var "self") "buffer_used") (.int 0)) (.ifElse (.binop .lt (.call "flush_character_buffer" [(.var "self")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.exprStmt (.call "PyMem_Free" [(.field (.var "self") "buffer")]))) .nop) (.seq (.assignField (.var "self") "buffer" (.call "PyMem_Malloc" [(.var "new_buffer_size")])) (.seq (.ifElse (.binop .eq (.field (.var "self") "buffer") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "self") "buffer_size" (.var "new_buffer_size")) (.ret (.int 0))))))))))))) }

def c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_v : Nat) (a__unused_closure : CVal),
    (((evalBinOp .eq (CVal.ptr o_v) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_fn [(CVal.ptr o_op), (CVal.ptr o_v), a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_fn [(CVal.ptr o_op), (CVal.ptr o_v), a__unused_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 24))] h; (((evalBinOp .eq (CVal.ptr o_v) (CVal.int 0))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_fn [(CVal.ptr o_op), (CVal.ptr o_v), a__unused_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_fn [(CVal.ptr o_op), (CVal.ptr o_v), a__unused_closure] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_thm : c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_spec := by unfold c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_spec c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:2000-2035` (`pyexpat_ParserCreate_impl`). -/
def c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_fn : CFunc :=
  { name := "pyexpat_ParserCreate_impl"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2000
    lineEnd := 2035
    params := ["module", "encoding", "namespace_separator", "intern"]
    body := (.seq (.assignLocal "intern_decref" (.int 0)) (.seq (.ifElse (.binop .and (.binop .ne (.var "namespace_separator") (.int 0)) (.binop .gt (.call "strlen" [(.var "namespace_separator")]) (.int 1))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "namespace_separator must be at most one character, omitted, or None")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.var "intern") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "intern" (.int 0)) (.ifElse (.binop .eq (.var "intern") (.int 0)) (.seq (.callAssign "intern" "PyDict_New" []) (.seq (.ifElse (.unop .not (.var "intern")) (.ret (.int 0)) .nop) (.assignLocal "intern_decref" (.int 1)))) (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "intern")]), (.binop .shl (.int 1) (.int 29))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "intern must be a dictionary")])) (.ret (.int 0))) .nop))) (.seq (.callAssign "state" "pyexpat_get_state" [(.var "module")]) (.seq (.callAssign "result" "newxmlparseobject" [(.var "state"), (.var "encoding"), (.var "namespace_separator"), (.var "intern")]) (.seq (.ifElse (.var "intern_decref") (.exprStmt (.call "__cwp_Py_DECREF" [(.var "intern")])) .nop) (.ret (.var "result")))))))) }

def c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_encoding : CVal) (a_namespace_separator : CVal) (o_intern : Nat),
    (let s_1 := defaultCEnv "strlen" [a_namespace_separator] h; (((evalBinOp .and (evalBinOp .ne a_namespace_separator (CVal.int 0)) (evalBinOp .gt s_1.1 (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_fn [a_module, a_encoding, a_namespace_separator, (CVal.ptr o_intern)] h).exc.isSome = true ∧ callCFuncRet c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_fn [a_module, a_encoding, a_namespace_separator, (CVal.ptr o_intern)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "strlen" [a_namespace_separator] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; (((evalBinOp .and (evalBinOp .ne a_namespace_separator (CVal.int 0)) (evalBinOp .gt s_1.1 (CVal.int 1)))).truthy = false → ((evalBinOp .eq (CVal.ptr o_intern) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = false → ((evalBinOp .eq (CVal.ptr o_intern) (CVal.int 0))).truthy = true → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_fn [a_module, a_encoding, a_namespace_separator, (CVal.ptr o_intern)] h = (CVal.int 0))))

theorem c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_thm : c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_spec := by unfold c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_spec c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:2198-2248` (`add_error`). -/
def c_Modules_pyexpat_c_add_error_L2198_fn : CFunc :=
  { name := "add_error"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2198
    lineEnd := 2248
    params := ["errors_module", "codes_dict", "rev_codes_dict", "error_index"]
    body := (.seq (.assignLocal "name" (.field (.index (.var "error_info_of") (.var "error_index")) "name")) (.seq (.assignLocal "error_code" (.var "error_index")) (.seq (.callAssign "error_string" "PyExpat_XML_ErrorString" [(.var "error_code")]) (.seq (.ifElse (.binop .eq (.var "error_string") (.int 0)) (.assignLocal "error_string" (.field (.index (.var "error_info_of") (.var "error_index")) "description")) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddStringConstant" [(.var "errors_module"), (.var "name"), (.var "error_string")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "num" "PyLong_FromLong" [(.var "error_code")]) (.seq (.ifElse (.binop .eq (.var "num") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItemString" [(.var "codes_dict"), (.var "error_string"), (.var "num")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "num")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "str" "PyUnicode_FromString" [(.var "error_string")]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "num")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.callAssign "res" "PyDict_SetItem" [(.var "rev_codes_dict"), (.var "num"), (.var "str")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "str")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "num")])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))))))))) }

def c_Modules_pyexpat_c_add_error_L2198_spec : Prop :=
  ∀ (h : CHeap) (a_errors_module : CVal) (a_codes_dict : CVal) (a_rev_codes_dict : CVal) (i_error_index : Int),
    (let s_1 := defaultCEnv "PyExpat_XML_ErrorString" [(CVal.int i_error_index)] h; let s_2 := defaultCEnv "PyModule_AddStringConstant" [a_errors_module, (fieldVal h (indexVal h CVal.null (CVal.int i_error_index)) "name"), s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_add_error_L2198_fn [a_errors_module, a_codes_dict, a_rev_codes_dict, (CVal.int i_error_index)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyExpat_XML_ErrorString" [(CVal.int i_error_index)] h; let s_2 := defaultCEnv "PyModule_AddStringConstant" [a_errors_module, (fieldVal h (indexVal h CVal.null (CVal.int i_error_index)) "name"), (fieldVal s_1.2 (indexVal s_1.2 CVal.null (CVal.int i_error_index)) "description")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_add_error_L2198_fn [a_errors_module, a_codes_dict, a_rev_codes_dict, (CVal.int i_error_index)] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_pyexpat_c_add_error_L2198_thm : c_Modules_pyexpat_c_add_error_L2198_spec := by unfold c_Modules_pyexpat_c_add_error_L2198_spec c_Modules_pyexpat_c_add_error_L2198_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:2251-2300` (`add_errors_module`). -/
def c_Modules_pyexpat_c_add_errors_module_L2251_fn (fuel : Nat) : CFunc :=
  { name := "add_errors_module"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2251
    lineEnd := 2300
    params := ["mod"]
    body := (.seq (.callAssign "errors_module" "add_submodule" [(.var "mod"), (.str "pyexpat.errors")]) (.seq (.ifElse (.binop .eq (.var "errors_module") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "codes_dict" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "codes_dict") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "rev_codes_dict" "PyDict_New" []) (.seq (.ifElse (.binop .eq (.var "rev_codes_dict") (.int 0)) .nop .nop) (.seq (.assignLocal "error_index" (.int 0)) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "error_index") (.binop .div (.opaque "sizeof_" []) (.opaque "sizeof_struct_ErrorInfo" []))) (.seq (.seq (.ifElse (.binop .eq (.field (.index (.var "error_info_of") (.var "error_index")) "name") (.int 0)) .nop .nop) (.ifElse (.binop .lt (.call "add_error" [(.var "errors_module"), (.var "codes_dict"), (.var "rev_codes_dict"), (.var "error_index")]) (.int 0)) .nop .nop)) (.assignLocal "error_index" (.binop .add (.var "error_index") (.int 1)))))) (.seq (.ifElse (.binop .lt (.call "PyModule_AddStringConstant" [(.var "errors_module"), (.str "__doc__"), (.str "Constants used to describe error conditions.")]) (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "errors_module"), (.str "codes"), (.var "codes_dict")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "rev_codes_dict")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_Add" [(.var "errors_module"), (.str "messages"), (.var "rev_codes_dict")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ret (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "codes_dict")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "rev_codes_dict")])) (.ret (.unop .neg (.int 1))))))))))))))))) }

def c_Modules_pyexpat_c_add_errors_module_L2251_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_mod : CVal),
    (let s_1 := defaultCEnv "add_submodule" [a_mod, (CVal.str "pyexpat.errors")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_add_errors_module_L2251_fn (fuel + 2)) [a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "add_submodule" [a_mod, (CVal.str "pyexpat.errors")] h; let s_2 := defaultCEnv "PyDict_New" [] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_pyexpat_c_add_errors_module_L2251_fn (fuel + 2)) [a_mod] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_pyexpat_c_add_errors_module_L2251_thm : c_Modules_pyexpat_c_add_errors_module_L2251_spec := by unfold c_Modules_pyexpat_c_add_errors_module_L2251_spec c_Modules_pyexpat_c_add_errors_module_L2251_fn; c_wp_loop

/-- Mirror of `Modules/pyexpat.c:2303-2335` (`add_model_module`). -/
def c_Modules_pyexpat_c_add_model_module_L2303_fn : CFunc :=
  { name := "add_model_module"
    pyFile := "Modules/pyexpat.c"
    lineStart := 2303
    lineEnd := 2335
    params := ["mod"]
    body := (.seq (.callAssign "model_module" "add_submodule" [(.var "mod"), (.str "pyexpat.model")]) (.seq (.ifElse (.binop .eq (.var "model_module") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddStringConstant" [(.var "model_module"), (.str "__doc__"), (.str "Constants used to interpret content model information.")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CTYPE_EMPTY"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CTYPE_ANY"), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CTYPE_MIXED"), (.int 3)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CTYPE_NAME"), (.int 4)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CTYPE_CHOICE"), (.int 5)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CTYPE_SEQ"), (.int 6)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CQUANT_NONE"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CQUANT_OPT"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CQUANT_REP"), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "model_module"), (.str "XML_CQUANT_PLUS"), (.int 3)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0))))))))))))))) }

def c_Modules_pyexpat_c_add_model_module_L2303_spec : Prop :=
  ∀ (h : CHeap) (a_mod : CVal),
    (let s_1 := defaultCEnv "add_submodule" [a_mod, (CVal.str "pyexpat.model")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_add_model_module_L2303_fn [a_mod] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "add_submodule" [a_mod, (CVal.str "pyexpat.model")] h; let s_2 := defaultCEnv "PyModule_AddStringConstant" [s_1.1, (CVal.str "__doc__"), (CVal.str "Constants used to interpret content model information.")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_pyexpat_c_add_model_module_L2303_fn [a_mod] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_pyexpat_c_add_model_module_L2303_thm : c_Modules_pyexpat_c_add_model_module_L2303_spec := by unfold c_Modules_pyexpat_c_add_model_module_L2303_spec c_Modules_pyexpat_c_add_model_module_L2303_fn; c_wp_loop

/-- Mirror of `Modules/rotatingtree.c:52-105` (`RotatingTree_Get`). -/
def c_Modules_rotatingtree_c_RotatingTree_Get_L52_fn (fuel : Nat) : CFunc :=
  { name := "RotatingTree_Get"
    pyFile := "Modules/rotatingtree.c"
    lineStart := 52
    lineEnd := 105
    params := ["root", "key"]
    body := (.ifElse (.binop .ne (.call "randombits" [(.int 3)]) (.int 4)) (.seq (.assignLocal "node" (.unop .deref (.var "root"))) (.seq (.whileLoop fuel (.binop .ne (.var "node") (.int 0)) (.seq (.ifElse (.binop .eq (.field (.var "node") "key") (.var "key")) (.ret (.var "node")) .nop) (.ifElse (.binop .lt (.var "key") (.field (.var "node") "key")) (.assignLocal "node" (.field (.var "node") "left")) (.assignLocal "node" (.field (.var "node") "right"))))) (.ret (.int 0)))) (.seq (.assignLocal "pnode" (.var "root")) (.seq (.assignLocal "node" (.unop .deref (.var "pnode"))) (.seq (.ifElse (.binop .eq (.var "node") (.int 0)) (.ret (.int 0)) .nop) (.whileLoop fuel (.int 1) (.seq (.ifElse (.binop .eq (.field (.var "node") "key") (.var "key")) (.ret (.var "node")) .nop) (.seq (.assignLocal "rotate" (.unop .not (.call "randombits" [(.int 1)]))) (.seq (.ifElse (.binop .lt (.var "key") (.field (.var "node") "key")) (.seq (.assignLocal "next" (.field (.var "node") "left")) (.seq (.ifElse (.binop .eq (.var "next") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.var "rotate") (.seq (.assignField (.var "node") "left" (.field (.var "next") "right")) (.seq (.assignField (.var "next") "right" (.var "node")) (.exprStmt (.var "next")))) (.assignLocal "pnode" (.unop .addr (.field (.var "node") "left")))))) (.seq (.assignLocal "next" (.field (.var "node") "right")) (.seq (.ifElse (.binop .eq (.var "next") (.int 0)) (.ret (.int 0)) .nop) (.ifElse (.var "rotate") (.seq (.assignField (.var "node") "right" (.field (.var "next") "left")) (.seq (.assignField (.var "next") "left" (.var "node")) (.exprStmt (.var "next")))) (.assignLocal "pnode" (.unop .addr (.field (.var "node") "right"))))))) (.assignLocal "node" (.var "next")))))))))) }

def c_Modules_rotatingtree_c_RotatingTree_Get_L52_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_root : CVal) (a_key : CVal),
    (let s_1 := defaultCEnv "randombits" [(CVal.int 3)] h; (((evalBinOp .ne s_1.1 (CVal.int 4))).truthy = true → ((evalBinOp .ne (evalUnOp .deref a_root) (CVal.int 0))).truthy = false → (callCFuncRet (c_Modules_rotatingtree_c_RotatingTree_Get_L52_fn (fuel + 2)) [a_root, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "randombits" [(CVal.int 3)] h; (((evalBinOp .ne s_1.1 (CVal.int 4))).truthy = false → ((evalBinOp .eq (evalUnOp .deref a_root) (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_rotatingtree_c_RotatingTree_Get_L52_fn (fuel + 2)) [a_root, a_key] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "randombits" [(CVal.int 3)] h; (((evalBinOp .ne s_1.1 (CVal.int 4))).truthy = true → ((evalBinOp .ne (evalUnOp .deref a_root) (CVal.int 0))).truthy = true → ((evalBinOp .eq (fieldVal s_1.2 (evalUnOp .deref a_root) "key") a_key)).truthy = true → (callCFuncRet (c_Modules_rotatingtree_c_RotatingTree_Get_L52_fn (fuel + 2)) [a_root, a_key] h = (evalUnOp .deref a_root))))

theorem c_Modules_rotatingtree_c_RotatingTree_Get_L52_thm : c_Modules_rotatingtree_c_RotatingTree_Get_L52_spec := by unfold c_Modules_rotatingtree_c_RotatingTree_Get_L52_spec c_Modules_rotatingtree_c_RotatingTree_Get_L52_fn; c_wp_loop

/-- Mirror of `Modules/sha1module.c:271-314` (`_sha1_sha1_impl`). -/
def c_Modules_sha1module_c__sha1_sha1_impl_L271_fn : CFunc :=
  { name := "_sha1_sha1_impl"
    pyFile := "Modules/sha1module.c"
    lineStart := 271
    lineEnd := 314
    params := ["module", "data", "usedforsecurity", "string_obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_data_argument" [(.unop .addr (.var "string")), (.var "data"), (.var "string_obj")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "string") (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "string"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) .nop) (.seq (.callAssign "st" "sha1_get_state" [(.var "module")]) (.seq (.ifElse (.binop .eq (.call "newSHA1object" [(.var "st")]) (.int 0)) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.int 0))) .nop) (.seq (.assignField (.var "new") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_SHA1_malloc" [])) (.seq (.ifElse (.binop .eq (.field (.var "new") "hash_state") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new")])) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.call "PyErr_NoMemory" [])))) .nop) (.seq (.ifElse (.var "string") (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "update" [(.field (.var "new") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.exprStmt (.call "update" [(.field (.var "new") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")]))) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))]))) .nop) (.ret (.var "new"))))))))) }

def c_Modules_sha1module_c__sha1_sha1_impl_L271_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_data : CVal) (a_usedforsecurity : CVal) (a_string_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha1module_c__sha1_sha1_impl_L271_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; let s_2 := defaultCEnv "sha1_get_state" [a_module] s_1.2; let s_3 := defaultCEnv "newSHA1object" [s_2.1] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (CVal.null).truthy = false → (callCFuncRet c_Modules_sha1module_c__sha1_sha1_impl_L271_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0))))

theorem c_Modules_sha1module_c__sha1_sha1_impl_L271_thm : c_Modules_sha1module_c__sha1_sha1_impl_L271_spec := by unfold c_Modules_sha1module_c__sha1_sha1_impl_L271_spec c_Modules_sha1module_c__sha1_sha1_impl_L271_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:577-622` (`_sha2_sha256_impl`). -/
def c_Modules_sha2module_c__sha2_sha256_impl_L577_fn : CFunc :=
  { name := "_sha2_sha256_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 577
    lineEnd := 622
    params := ["module", "data", "usedforsecurity", "string_obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_data_argument" [(.unop .addr (.var "string")), (.var "data"), (.var "string_obj")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "string") (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "string"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) .nop) (.seq (.callAssign "state" "sha2_get_state" [(.var "module")]) (.seq (.ifElse (.binop .eq (.call "newSHA256object" [(.var "state")]) (.int 0)) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.int 0))) .nop) (.seq (.assignField (.var "new") "state" (.call "_Py_LibHacl_Hacl_Hash_SHA2_malloc_256" [])) (.seq (.assignField (.var "new") "digestsize" (.int 32)) (.seq (.ifElse (.binop .eq (.field (.var "new") "state") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new")])) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.call "PyErr_NoMemory" [])))) .nop) (.seq (.ifElse (.var "string") (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "update_256" [(.field (.var "new") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.exprStmt (.call "update_256" [(.field (.var "new") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")]))) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))]))) .nop) (.ret (.var "new")))))))))) }

def c_Modules_sha2module_c__sha2_sha256_impl_L577_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_data : CVal) (a_usedforsecurity : CVal) (a_string_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c__sha2_sha256_impl_L577_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; let s_2 := defaultCEnv "sha2_get_state" [a_module] s_1.2; let s_3 := defaultCEnv "newSHA256object" [s_2.1] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (CVal.null).truthy = false → (callCFuncRet c_Modules_sha2module_c__sha2_sha256_impl_L577_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0))))

theorem c_Modules_sha2module_c__sha2_sha256_impl_L577_thm : c_Modules_sha2module_c__sha2_sha256_impl_L577_spec := by unfold c_Modules_sha2module_c__sha2_sha256_impl_L577_spec c_Modules_sha2module_c__sha2_sha256_impl_L577_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:636-680` (`_sha2_sha224_impl`). -/
def c_Modules_sha2module_c__sha2_sha224_impl_L636_fn : CFunc :=
  { name := "_sha2_sha224_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 636
    lineEnd := 680
    params := ["module", "data", "usedforsecurity", "string_obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_data_argument" [(.unop .addr (.var "string")), (.var "data"), (.var "string_obj")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.var "string") (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "string"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) .nop) (.seq (.callAssign "state" "sha2_get_state" [(.var "module")]) (.seq (.ifElse (.binop .eq (.call "newSHA224object" [(.var "state")]) (.int 0)) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.int 0))) .nop) (.seq (.assignField (.var "new") "state" (.call "_Py_LibHacl_Hacl_Hash_SHA2_malloc_224" [])) (.seq (.assignField (.var "new") "digestsize" (.int 28)) (.seq (.ifElse (.binop .eq (.field (.var "new") "state") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new")])) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.call "PyErr_NoMemory" [])))) .nop) (.seq (.ifElse (.var "string") (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "update_256" [(.field (.var "new") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.exprStmt (.call "update_256" [(.field (.var "new") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")]))) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))]))) .nop) (.ret (.var "new")))))))))) }

def c_Modules_sha2module_c__sha2_sha224_impl_L636_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_data : CVal) (a_usedforsecurity : CVal) (a_string_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c__sha2_sha224_impl_L636_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; let s_2 := defaultCEnv "sha2_get_state" [a_module] s_1.2; let s_3 := defaultCEnv "newSHA224object" [s_2.1] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (CVal.null).truthy = false → (callCFuncRet c_Modules_sha2module_c__sha2_sha224_impl_L636_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0))))

theorem c_Modules_sha2module_c__sha2_sha224_impl_L636_thm : c_Modules_sha2module_c__sha2_sha224_impl_L636_spec := by unfold c_Modules_sha2module_c__sha2_sha224_impl_L636_spec c_Modules_sha2module_c__sha2_sha224_impl_L636_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:694-739` (`_sha2_sha512_impl`). -/
def c_Modules_sha2module_c__sha2_sha512_impl_L694_fn : CFunc :=
  { name := "_sha2_sha512_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 694
    lineEnd := 739
    params := ["module", "data", "usedforsecurity", "string_obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_data_argument" [(.unop .addr (.var "string")), (.var "data"), (.var "string_obj")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "sha2_get_state" [(.var "module")]) (.seq (.ifElse (.var "string") (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "string"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) .nop) (.seq (.ifElse (.binop .eq (.call "newSHA512object" [(.var "state")]) (.int 0)) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.int 0))) .nop) (.seq (.assignField (.var "new") "state" (.call "_Py_LibHacl_Hacl_Hash_SHA2_malloc_512" [])) (.seq (.assignField (.var "new") "digestsize" (.int 64)) (.seq (.ifElse (.binop .eq (.field (.var "new") "state") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new")])) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.call "PyErr_NoMemory" [])))) .nop) (.seq (.ifElse (.var "string") (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "update_512" [(.field (.var "new") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.exprStmt (.call "update_512" [(.field (.var "new") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")]))) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))]))) .nop) (.ret (.var "new")))))))))) }

def c_Modules_sha2module_c__sha2_sha512_impl_L694_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_data : CVal) (a_usedforsecurity : CVal) (a_string_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c__sha2_sha512_impl_L694_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; let s_2 := defaultCEnv "sha2_get_state" [a_module] s_1.2; let s_3 := defaultCEnv "newSHA512object" [s_2.1] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (CVal.null).truthy = false → (callCFuncRet c_Modules_sha2module_c__sha2_sha512_impl_L694_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0))))

theorem c_Modules_sha2module_c__sha2_sha512_impl_L694_thm : c_Modules_sha2module_c__sha2_sha512_impl_L694_spec := by unfold c_Modules_sha2module_c__sha2_sha512_impl_L694_spec c_Modules_sha2module_c__sha2_sha512_impl_L694_fn; c_wp_loop

/-- Mirror of `Modules/sha2module.c:753-798` (`_sha2_sha384_impl`). -/
def c_Modules_sha2module_c__sha2_sha384_impl_L753_fn : CFunc :=
  { name := "_sha2_sha384_impl"
    pyFile := "Modules/sha2module.c"
    lineStart := 753
    lineEnd := 798
    params := ["module", "data", "usedforsecurity", "string_obj"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_data_argument" [(.unop .addr (.var "string")), (.var "data"), (.var "string_obj")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "sha2_get_state" [(.var "module")]) (.seq (.ifElse (.var "string") (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "string"), (.unop .addr (.var "buf"))]) (.int 0)) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ret (.int 0))) .nop) .nop) (.seq (.ifElse (.binop .eq (.call "newSHA384object" [(.var "state")]) (.int 0)) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.int 0))) .nop) (.seq (.assignField (.var "new") "state" (.call "_Py_LibHacl_Hacl_Hash_SHA2_malloc_384" [])) (.seq (.assignField (.var "new") "digestsize" (.int 48)) (.seq (.ifElse (.binop .eq (.field (.var "new") "state") (.int 0)) (.seq (.exprStmt (.call "Py_DECREF" [(.var "new")])) (.seq (.ifElse (.var "string") (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.call "PyErr_NoMemory" [])))) .nop) (.seq (.ifElse (.var "string") (.seq (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "update_512" [(.field (.var "new") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.exprStmt (.call "update_512" [(.field (.var "new") "state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")]))) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))]))) .nop) (.ret (.var "new")))))))))) }

def c_Modules_sha2module_c__sha2_sha384_impl_L753_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_data : CVal) (a_usedforsecurity : CVal) (a_string_obj : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha2module_c__sha2_sha384_impl_L753_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data, a_string_obj] h; let s_2 := defaultCEnv "sha2_get_state" [a_module] s_1.2; let s_3 := defaultCEnv "newSHA384object" [s_2.1] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → (CVal.null).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (CVal.null).truthy = false → (callCFuncRet c_Modules_sha2module_c__sha2_sha384_impl_L753_fn [a_module, a_data, a_usedforsecurity, a_string_obj] h = (CVal.int 0))))

theorem c_Modules_sha2module_c__sha2_sha384_impl_L753_thm : c_Modules_sha2module_c__sha2_sha384_impl_L753_spec := by unfold c_Modules_sha2module_c__sha2_sha384_impl_L753_spec c_Modules_sha2module_c__sha2_sha384_impl_L753_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:143-216` (`py_sha3_new_impl`). -/
def c_Modules_sha3module_c_py_sha3_new_impl_L143_fn : CFunc :=
  { name := "py_sha3_new_impl"
    pyFile := "Modules/sha3module.c"
    lineStart := 143
    lineEnd := 216
    params := ["type", "data_obj", "usedforsecurity", "string"]
    body := (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_data_argument" [(.unop .addr (.var "data")), (.var "data_obj"), (.var "string")]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "buf" (.opaque "init_list" [(.int 0), (.int 0), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])) (.seq (.callAssign "state" "_PyType_GetModuleState" [(.var "type")]) (.seq (.callAssign "self" "newSHA3object" [(.var "type")]) (.seq (.ifElse (.binop .eq (.var "self") (.int 0)) .nop .nop) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.ifElse (.binop .eq (.var "type") (.field (.var "state") "sha3_224_type")) (.assignField (.var "self") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_SHA3_malloc" [(.int 9)])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "sha3_256_type")) (.assignField (.var "self") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_SHA3_malloc" [(.int 8)])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "sha3_384_type")) (.assignField (.var "self") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_SHA3_malloc" [(.int 10)])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "sha3_512_type")) (.assignField (.var "self") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_SHA3_malloc" [(.int 11)])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "shake_128_type")) (.assignField (.var "self") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_SHA3_malloc" [(.int 12)])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "shake_256_type")) (.assignField (.var "self") "hash_state" (.call "_Py_LibHacl_Hacl_Hash_SHA3_malloc" [(.int 13)])) (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Modules/sha3module.c"), (.int 180)])))))))) (.seq (.ifElse (.binop .eq (.field (.var "self") "hash_state") (.int 0)) (.exprStmt (.call "PyErr_NoMemory" [])) .nop) (.seq (.callAssign "is_shake" "_Py_LibHacl_Hacl_Hash_SHA3_is_shake" [(.field (.var "self") "hash_state")]) (.seq (.assignField (.var "self") "digest_size" (.ite (.var "is_shake") (.int 0) (.call "_Py_LibHacl_Hacl_Hash_SHA3_hash_len" [(.field (.var "self") "hash_state")]))) (.seq (.assignField (.var "self") "block_size" (.call "_Py_LibHacl_Hacl_Hash_SHA3_block_len" [(.field (.var "self") "hash_state")])) (.seq (.ifElse (.var "data") (.seq (.ifElse (.binop .lt (.call "_Py_hashlib_get_buffer_view" [(.var "data"), (.unop .addr (.var "buf"))]) (.int 0)) (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) .nop) (.ifElse (.binop .gt (.field (.var "buf") "len") (.int 2048)) (.seq (.callAssign "_save" "PyEval_SaveThread" []) (.seq (.exprStmt (.call "sha3_update" [(.field (.var "self") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])) (.exprStmt (.call "PyEval_RestoreThread" [(.var "_save")])))) (.exprStmt (.call "sha3_update" [(.field (.var "self") "hash_state"), (.field (.var "buf") "buf"), (.field (.var "buf") "len")])))) .nop) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) (.seq (.ret (.var "self")) (.seq (.ifElse (.var "self") (.exprStmt (.call "Py_DECREF" [(.var "self")])) .nop) (.seq (.ifElse (.binop .and (.var "data") (.field (.var "buf") "obj")) (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "buf"))])) .nop) (.ret (.int 0)))))))))))))))))) }

def c_Modules_sha3module_c_py_sha3_new_impl_L143_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_data_obj : CVal) (a_usedforsecurity : CVal) (a_string : CVal),
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data_obj, a_string] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_sha3module_c_py_sha3_new_impl_L143_fn [a_type, a_data_obj, a_usedforsecurity, a_string] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_hashlib_data_argument" [(evalUnOp .addr CVal.null), a_data_obj, a_string] h; let s_2 := defaultCEnv "_PyType_GetModuleState" [a_type] s_1.2; let s_3 := defaultCEnv "newSHA3object" [a_type] s_2.2; let s_4 := defaultCEnv "_Py_LibHacl_Hacl_Hash_SHA3_malloc" [(CVal.int 9)] s_3.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq a_type (fieldVal s_3.2 s_2.1 "sha3_224_type"))).truthy = true → ((evalBinOp .eq (fieldVal (setFieldVal s_4.2 s_3.1 "hash_state" s_4.1) s_3.1 "hash_state") (CVal.int 0))).truthy = false → (CVal.null).truthy = false → (callCFuncRet c_Modules_sha3module_c_py_sha3_new_impl_L143_fn [a_type, a_data_obj, a_usedforsecurity, a_string] h = s_3.1)))

theorem c_Modules_sha3module_c_py_sha3_new_impl_L143_thm : c_Modules_sha3module_c_py_sha3_new_impl_L143_spec := by unfold c_Modules_sha3module_c_py_sha3_new_impl_L143_spec c_Modules_sha3module_c_py_sha3_new_impl_L143_fn; c_wp_loop

/-- Mirror of `Modules/sha3module.c:354-377` (`SHA3_get_name`). -/
def c_Modules_sha3module_c_SHA3_get_name_L354_fn : CFunc :=
  { name := "SHA3_get_name"
    pyFile := "Modules/sha3module.c"
    lineStart := 354
    lineEnd := 377
    params := ["self", "_unused_closure"]
    body := (.seq (.callAssign "type" "_Py_TYPE_impl" [(.var "self")]) (.seq (.callAssign "state" "_PyType_GetModuleState" [(.var "type")]) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "sha3_224_type")) (.ret (.call "PyUnicode_FromString" [(.str "sha3_224")])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "sha3_256_type")) (.ret (.call "PyUnicode_FromString" [(.str "sha3_256")])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "sha3_384_type")) (.ret (.call "PyUnicode_FromString" [(.str "sha3_384")])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "sha3_512_type")) (.ret (.call "PyUnicode_FromString" [(.str "sha3_512")])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "shake_128_type")) (.ret (.call "PyUnicode_FromString" [(.str "shake_128")])) (.ifElse (.binop .eq (.var "type") (.field (.var "state") "shake_256_type")) (.ret (.call "PyUnicode_FromString" [(.str "shake_256")])) (.seq (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Modules/sha3module.c"), (.int 374)])) (.ret (.int 0)))))))))))) }

def c_Modules_sha3module_c_SHA3_get_name_L354_spec : Prop :=
  ∀ (h : CHeap) (a_self : CVal) (a__unused_closure : CVal),
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_GetModuleState" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (fieldVal s_2.2 s_2.1 "sha3_224_type"))).truthy = false → ((evalBinOp .eq s_1.1 (fieldVal s_2.2 s_2.1 "sha3_256_type"))).truthy = false → ((evalBinOp .eq s_1.1 (fieldVal s_2.2 s_2.1 "sha3_384_type"))).truthy = false → ((evalBinOp .eq s_1.1 (fieldVal s_2.2 s_2.1 "sha3_512_type"))).truthy = false → ((evalBinOp .eq s_1.1 (fieldVal s_2.2 s_2.1 "shake_128_type"))).truthy = false → ((evalBinOp .eq s_1.1 (fieldVal s_2.2 s_2.1 "shake_256_type"))).truthy = false → (callCFuncRet c_Modules_sha3module_c_SHA3_get_name_L354_fn [a_self, a__unused_closure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_TYPE_impl" [a_self] h; let s_2 := defaultCEnv "_PyType_GetModuleState" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyUnicode_FromString" [(CVal.str "sha3_224")] s_2.2; (((evalBinOp .eq s_1.1 (fieldVal s_2.2 s_2.1 "sha3_224_type"))).truthy = true → (callCFuncRet c_Modules_sha3module_c_SHA3_get_name_L354_fn [a_self, a__unused_closure] h = s_3.1)))

theorem c_Modules_sha3module_c_SHA3_get_name_L354_thm : c_Modules_sha3module_c_SHA3_get_name_L354_spec := by unfold c_Modules_sha3module_c_SHA3_get_name_L354_spec c_Modules_sha3module_c_SHA3_get_name_L354_fn; c_wp_loop

/-- Mirror of `Modules/symtablemodule.c:26-74` (`_symtable_symtable_impl`). -/
def c_Modules_symtablemodule_c__symtable_symtable_impl_L26_fn : CFunc :=
  { name := "_symtable_symtable_impl"
    pyFile := "Modules/symtablemodule.c"
    lineStart := 26
    lineEnd := 74
    params := ["module", "source", "filename", "startstr", "modname"]
    body := (.seq (.assignLocal "cf" (.opaque "compound_lit" [])) (.seq (.assignLocal "source_copy" (.int 0)) (.seq (.assignField (.var "cf") "cf_flags" (.int 256)) (.seq (.callAssign "str" "_Py_SourceAsString" [(.var "source"), (.str "symtable"), (.str "string or bytes"), (.unop .addr (.var "cf")), (.unop .addr (.var "source_copy"))]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "strcmp" [(.var "startstr"), (.str "exec")]) (.int 0)) (.assignLocal "start" (.int 257)) (.ifElse (.binop .eq (.call "strcmp" [(.var "startstr"), (.str "eval")]) (.int 0)) (.assignLocal "start" (.int 258)) (.ifElse (.binop .eq (.call "strcmp" [(.var "startstr"), (.str "single")]) (.int 0)) (.assignLocal "start" (.int 256)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "symtable() arg 3 must be 'exec' or 'eval' or 'single'")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "source_copy")])) (.ret (.int 0))))))) (.seq (.ifElse (.binop .eq (.var "modname") (.unop .addr (.opaque "Py_None" []))) (.assignLocal "modname" (.int 0)) (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "modname")]), (.binop .shl (.int 1) (.int 28))])) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "symtable() argument 'module' must be str or None, not %T"), (.var "modname")])) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "source_copy")])) (.ret (.int 0)))) .nop)) (.seq (.callAssign "st" "_Py_SymtableStringObjectFlags" [(.var "str"), (.var "filename"), (.var "start"), (.unop .addr (.var "cf")), (.var "modname")]) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "source_copy")])) (.seq (.ifElse (.binop .eq (.var "st") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "t" "__cwp_Py_NewRef" [(.field (.var "st") "st_top")]) (.seq (.exprStmt (.call "_PySymtable_Free" [(.var "st")])) (.ret (.var "t")))))))))))))) }

def c_Modules_symtablemodule_c__symtable_symtable_impl_L26_spec : Prop :=
  ∀ (h : CHeap) (a_module : CVal) (a_source : CVal) (a_filename : CVal) (a_startstr : CVal) (o_modname : Nat),
    (let s_1 := defaultCEnv "_Py_SourceAsString" [a_source, (CVal.str "symtable"), (CVal.str "string or bytes"), (evalUnOp .addr (CVal.opaque "compound_lit" [])), (evalUnOp .addr (CVal.int 0))] (setFieldVal h (CVal.opaque "compound_lit" []) "cf_flags" (CVal.int 256)); (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_symtablemodule_c__symtable_symtable_impl_L26_fn [a_module, a_source, a_filename, a_startstr, (CVal.ptr o_modname)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_Py_SourceAsString" [a_source, (CVal.str "symtable"), (CVal.str "string or bytes"), (evalUnOp .addr (CVal.opaque "compound_lit" [])), (evalUnOp .addr (CVal.int 0))] (setFieldVal h (CVal.opaque "compound_lit" []) "cf_flags" (CVal.int 256)); let s_2 := defaultCEnv "strcmp" [a_startstr, (CVal.str "exec")] s_1.2; let s_3 := defaultCEnv "_Py_SymtableStringObjectFlags" [s_1.1, a_filename, (CVal.int 257), (evalUnOp .addr (CVal.opaque "compound_lit" [])), (CVal.int 0)] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → ((evalBinOp .eq (CVal.ptr o_modname) (evalUnOp .addr (CVal.opaque "Py_None" [])))).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_symtablemodule_c__symtable_symtable_impl_L26_fn [a_module, a_source, a_filename, a_startstr, (CVal.ptr o_modname)] h = (CVal.int 0))))

theorem c_Modules_symtablemodule_c__symtable_symtable_impl_L26_thm : c_Modules_symtablemodule_c__symtable_symtable_impl_L26_spec := by unfold c_Modules_symtablemodule_c__symtable_symtable_impl_L26_spec c_Modules_symtablemodule_c__symtable_symtable_impl_L26_fn; c_wp_loop

/-- Mirror of `Modules/symtablemodule.c:82-122` (`symtable_init_constants`). -/
def c_Modules_symtablemodule_c_symtable_init_constants_L82_fn : CFunc :=
  { name := "symtable_init_constants"
    pyFile := "Modules/symtablemodule.c"
    lineStart := 82
    lineEnd := 122
    params := ["m"]
    body := (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "USE"), (.binop .shl (.int 2) (.int 3))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_GLOBAL"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_NONLOCAL"), (.binop .shl (.int 2) (.int 2))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_LOCAL"), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_PARAM"), (.binop .shl (.int 2) (.int 1))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_TYPE_PARAM"), (.binop .shl (.int 2) (.int 9))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_FREE_CLASS"), (.binop .shl (.int 2) (.int 5))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_IMPORT"), (.binop .shl (.int 2) (.int 6))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_BOUND"), (.binop .bor (.binop .bor (.int 2) (.binop .shl (.int 2) (.int 1))) (.binop .shl (.int 2) (.int 6)))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_ANNOT"), (.binop .shl (.int 2) (.int 7))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_COMP_ITER"), (.binop .shl (.int 2) (.int 8))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "DEF_COMP_CELL"), (.binop .shl (.int 2) (.int 10))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "TYPE_FUNCTION"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "TYPE_CLASS"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "TYPE_MODULE"), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "TYPE_ANNOTATION"), (.int 3)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "TYPE_TYPE_ALIAS"), (.int 4)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "TYPE_TYPE_PARAMETERS"), (.int 5)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "TYPE_TYPE_VARIABLE"), (.int 6)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "LOCAL"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "GLOBAL_EXPLICIT"), (.int 2)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "GLOBAL_IMPLICIT"), (.int 3)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "FREE"), (.int 4)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "CELL"), (.int 5)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "SCOPE_OFF"), (.int 12)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "PyModule_AddIntConstant" [(.var "m"), (.str "SCOPE_MASK"), (.binop .bor (.binop .bor (.binop .bor (.int 1) (.int 2)) (.binop .shl (.int 2) (.int 1))) (.binop .shl (.int 2) (.int 2)))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.ret (.int 0)))))))))))))))))))))))))))) }

def c_Modules_symtablemodule_c_symtable_init_constants_L82_spec : Prop :=
  ∀ (h : CHeap) (a_m : CVal),
    (let s_1 := defaultCEnv "PyModule_AddIntConstant" [a_m, (CVal.str "USE"), (evalBinOp .shl (CVal.int 2) (CVal.int 3))] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_symtablemodule_c_symtable_init_constants_L82_fn [a_m] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyModule_AddIntConstant" [a_m, (CVal.str "USE"), (evalBinOp .shl (CVal.int 2) (CVal.int 3))] h; let s_2 := defaultCEnv "PyModule_AddIntConstant" [a_m, (CVal.str "DEF_GLOBAL"), (CVal.int 1)] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules_symtablemodule_c_symtable_init_constants_L82_fn [a_m] h = (evalUnOp .neg (CVal.int 1)))))

theorem c_Modules_symtablemodule_c_symtable_init_constants_L82_thm : c_Modules_symtablemodule_c_symtable_init_constants_L82_spec := by unfold c_Modules_symtablemodule_c_symtable_init_constants_L82_spec c_Modules_symtablemodule_c_symtable_init_constants_L82_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:611-672` (`gettmarg`). -/
def c_Modules_timemodule_c_gettmarg_L611_fn : CFunc :=
  { name := "gettmarg"
    pyFile := "Modules/timemodule.c"
    lineStart := 611
    lineEnd := 672
    params := ["state", "args", "p", "format"]
    body := (.seq (.exprStmt (.call "memset" [(.var "p"), (.int 0), (.opaque "sizeof_struct_tm" [])])) (.seq (.ifElse (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "args")]), (.binop .shl (.int 1) (.int 26))])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_TypeError"), (.str "Tuple or struct_time argument required")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.var "format"), (.unop .addr (.var "y")), (.unop .addr (.field (.var "p") "tm_mon")), (.unop .addr (.field (.var "p") "tm_mday")), (.unop .addr (.field (.var "p") "tm_hour")), (.unop .addr (.field (.var "p") "tm_min"))])) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.var "y") (.binop .add (.binop .sub (.unop .neg (.int 2147483647)) (.int 1)) (.int 1900))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_OverflowError"), (.str "year out of range")])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "p") "tm_year" (.binop .sub (.var "y") (.int 1900))) (.seq (.assignField (.var "p") "tm_mon" (.binop .sub (.field (.var "p") "tm_mon") (.int 1))) (.seq (.assignField (.var "p") "tm_wday" (.binop .mod (.binop .add (.field (.var "p") "tm_wday") (.int 1)) (.int 7))) (.seq (.assignField (.var "p") "tm_yday" (.binop .sub (.field (.var "p") "tm_yday") (.int 1))) (.seq (.ifElse (.call "_Py_IS_TYPE_impl" [(.var "args"), (.field (.var "state") "struct_time_type")]) (.seq (.callAssign "item" "PyStructSequence_GetItem" [(.var "args"), (.int 9)]) (.seq (.ifElse (.binop .ne (.var "item") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignField (.var "p") "tm_zone" (.call "PyUnicode_AsUTF8" [(.var "item")])) (.ifElse (.binop .eq (.field (.var "p") "tm_zone") (.int 0)) (.ret (.int 0)) .nop)) .nop) (.seq (.callAssign "item" "PyStructSequence_GetItem" [(.var "args"), (.int 10)]) (.ifElse (.binop .ne (.var "item") (.unop .addr (.opaque "Py_None" []))) (.seq (.assignField (.var "p") "tm_gmtoff" (.call "PyLong_AsLong" [(.var "item")])) (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop)) .nop)))) .nop) (.ret (.int 1))))))))))) }

def c_Modules_timemodule_c_gettmarg_L611_spec : Prop :=
  ∀ (h : CHeap) (o_state : Nat) (a_args : CVal) (o_p : Nat) (a_format : CVal),
    (let s_1 := defaultCEnv "memset" [(CVal.ptr o_p), (CVal.int 0), (CVal.opaque "sizeof_struct_tm" [])] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_args] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; (((evalUnOp .not s_3.1)).truthy = true → ((callCFuncHeap c_Modules_timemodule_c_gettmarg_L611_fn [(CVal.ptr o_state), a_args, (CVal.ptr o_p), a_format] h).exc.isSome = true ∧ callCFuncRet c_Modules_timemodule_c_gettmarg_L611_fn [(CVal.ptr o_state), a_args, (CVal.ptr o_p), a_format] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "memset" [(CVal.ptr o_p), (CVal.int 0), (CVal.opaque "sizeof_struct_tm" [])] h; let s_2 := defaultCEnv "_Py_TYPE_impl" [a_args] s_1.2; let s_3 := defaultCEnv "PyType_HasFeature" [s_2.1, (evalBinOp .shl (CVal.int 1) (CVal.int 26))] s_2.2; let s_4 := defaultCEnv "PyArg_ParseTuple" [a_args, a_format, (evalUnOp .addr CVal.null), (evalUnOp .addr (s_3.2.fields o_p "tm_mon")), (evalUnOp .addr (s_3.2.fields o_p "tm_mday")), (evalUnOp .addr (s_3.2.fields o_p "tm_hour")), (evalUnOp .addr (s_3.2.fields o_p "tm_min"))] s_3.2; (((evalUnOp .not s_3.1)).truthy = false → ((evalUnOp .not s_4.1)).truthy = true → (callCFuncRet c_Modules_timemodule_c_gettmarg_L611_fn [(CVal.ptr o_state), a_args, (CVal.ptr o_p), a_format] h = (CVal.int 0))))

theorem c_Modules_timemodule_c_gettmarg_L611_thm : c_Modules_timemodule_c_gettmarg_L611_spec := by unfold c_Modules_timemodule_c_gettmarg_L611_spec c_Modules_timemodule_c_gettmarg_L611_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:679-742` (`checktm`). -/
def c_Modules_timemodule_c_checktm_L679_fn : CFunc :=
  { name := "checktm"
    pyFile := "Modules/timemodule.c"
    lineStart := 679
    lineEnd := 742
    params := ["buf"]
    body := (.seq (.ifElse (.binop .eq (.field (.var "buf") "tm_mon") (.unop .neg (.int 1))) (.assignField (.var "buf") "tm_mon" (.int 0)) (.ifElse (.binop .or (.binop .lt (.field (.var "buf") "tm_mon") (.int 0)) (.binop .gt (.field (.var "buf") "tm_mon") (.int 11))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "month out of range")])) (.ret (.int 0))) .nop)) (.seq (.ifElse (.binop .eq (.field (.var "buf") "tm_mday") (.int 0)) (.assignField (.var "buf") "tm_mday" (.int 1)) (.ifElse (.binop .or (.binop .lt (.field (.var "buf") "tm_mday") (.int 0)) (.binop .gt (.field (.var "buf") "tm_mday") (.int 31))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "day of month out of range")])) (.ret (.int 0))) .nop)) (.seq (.ifElse (.binop .or (.binop .lt (.field (.var "buf") "tm_hour") (.int 0)) (.binop .gt (.field (.var "buf") "tm_hour") (.int 23))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "hour out of range")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .lt (.field (.var "buf") "tm_min") (.int 0)) (.binop .gt (.field (.var "buf") "tm_min") (.int 59))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "minute out of range")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .or (.binop .lt (.field (.var "buf") "tm_sec") (.int 0)) (.binop .gt (.field (.var "buf") "tm_sec") (.int 61))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "seconds out of range")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .lt (.field (.var "buf") "tm_wday") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "day of week out of range")])) (.ret (.int 0))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "buf") "tm_yday") (.unop .neg (.int 1))) (.assignField (.var "buf") "tm_yday" (.int 0)) (.ifElse (.binop .or (.binop .lt (.field (.var "buf") "tm_yday") (.int 0)) (.binop .gt (.field (.var "buf") "tm_yday") (.int 365))) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "day of year out of range")])) (.ret (.int 0))) .nop)) (.ret (.int 1))))))))) }

def c_Modules_timemodule_c_checktm_L679_spec : Prop :=
  ∀ (h : CHeap) (o_buf : Nat),
    (((evalBinOp .eq (h.fields o_buf "tm_mon") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((evalBinOp .eq ((h.setField o_buf "tm_mon" (CVal.int 0)).fields o_buf "tm_mday") (CVal.int 0))).truthy = true → ((evalBinOp .or (evalBinOp .lt (((h.setField o_buf "tm_mon" (CVal.int 0)).setField o_buf "tm_mday" (CVal.int 1)).fields o_buf "tm_hour") (CVal.int 0)) (evalBinOp .gt (((h.setField o_buf "tm_mon" (CVal.int 0)).setField o_buf "tm_mday" (CVal.int 1)).fields o_buf "tm_hour") (CVal.int 23)))).truthy = true → ((callCFuncHeap c_Modules_timemodule_c_checktm_L679_fn [(CVal.ptr o_buf)] h).fields o_buf "tm_mon" = (CVal.int 0) ∧ (callCFuncHeap c_Modules_timemodule_c_checktm_L679_fn [(CVal.ptr o_buf)] h).fields o_buf "tm_mday" = (CVal.int 1) ∧ (∀ f' : String, f' ≠ "tm_mday" → f' ≠ "tm_mon" → (callCFuncHeap c_Modules_timemodule_c_checktm_L679_fn [(CVal.ptr o_buf)] h).fields o_buf f' = h.fields o_buf f') ∧ (callCFuncHeap c_Modules_timemodule_c_checktm_L679_fn [(CVal.ptr o_buf)] h).exc.isSome = true ∧ callCFuncRet c_Modules_timemodule_c_checktm_L679_fn [(CVal.ptr o_buf)] h = (CVal.int 0)))

theorem c_Modules_timemodule_c_checktm_L679_thm : c_Modules_timemodule_c_checktm_L679_spec := by unfold c_Modules_timemodule_c_checktm_L679_spec c_Modules_timemodule_c_checktm_L679_fn; c_wp_loop

/-- Mirror of `Modules/timemodule.c:870-976` (`time_strftime`). -/
def c_Modules_timemodule_c_time_strftime_L870_fn (fuel : Nat) : CFunc :=
  { name := "time_strftime"
    pyFile := "Modules/timemodule.c"
    lineStart := 870
    lineEnd := 976
    params := ["module", "args"]
    body := (.seq (.assignLocal "tup" (.int 0)) (.seq (.assignLocal "outbuf" (.int 0)) (.seq (.assignLocal "bufsize" (.int 1024)) (.seq (.exprStmt (.call "memset" [(.unop .addr (.var "buf")), (.int 0), (.opaque "sizeof_" [])])) (.seq (.ifElse (.unop .not (.call "PyArg_ParseTuple" [(.var "args"), (.str "U|O:strftime"), (.unop .addr (.var "format_arg")), (.unop .addr (.var "tup"))])) (.ret (.int 0)) .nop) (.seq (.callAssign "state" "get_time_state" [(.var "module")]) (.seq (.ifElse (.binop .eq (.var "tup") (.int 0)) (.seq (.callAssign "tt" "time" [(.int 0)]) (.ifElse (.binop .ne (.call "_PyTime_localtime" [(.var "tt"), (.unop .addr (.var "buf"))]) (.int 0)) (.ret (.int 0)) .nop)) (.ifElse (.binop .or (.unop .not (.call "gettmarg" [(.var "state"), (.var "tup"), (.unop .addr (.var "buf")), (.str "iiiiiiiii;strftime(): illegal time tuple argument")])) (.unop .not (.call "checktm" [(.unop .addr (.var "buf"))]))) (.ret (.int 0)) .nop)) (.seq (.ifElse (.binop .lt (.field (.var "buf") "tm_isdst") (.unop .neg (.int 1))) (.assignField (.var "buf") "tm_isdst" (.unop .neg (.int 1))) (.ifElse (.binop .gt (.field (.var "buf") "tm_isdst") (.int 1)) (.assignField (.var "buf") "tm_isdst" (.int 1)) .nop)) (.seq (.callAssign "format_size" "PyUnicode_GET_LENGTH" [(.var "format_arg")]) (.seq (.ifElse (.binop .gt (.var "format_size") (.binop .sub (.binop .div (.int 9223372036854775807) (.opaque "sizeof_wchar_t" [])) (.int 1))) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "format" "PyMem_Malloc" [(.binop .mul (.binop .add (.var "format_size") (.int 1)) (.opaque "sizeof_wchar_t" []))]) (.seq (.ifElse (.binop .eq (.var "format") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.callAssign "writer" "PyUnicodeWriter_Create" [(.int 0)]) (.seq (.ifElse (.binop .eq (.var "writer") (.int 0)) .nop .nop) (.seq (.assignLocal "i" (.int 0)) (.seq (.whileLoop fuel (.binop .lt (.var "i") (.var "format_size")) (.seq (.assignLocal "fmtlen" (.int 0)) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.var "format_size")) (.seq (.seq (.callAssign "c" "PyUnicode_READ_CHAR" [(.var "format_arg"), (.var "i")]) (.seq (.ifElse (.binop .or (.unop .not (.var "c")) (.binop .gt (.var "c") (.int 127))) .nop .nop) (.assignIndex (.var "format") (.binop .add (.var "fmtlen") (.int 1)) (.var "c")))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.seq (.ifElse (.var "fmtlen") (.seq (.assignIndex (.var "format") (.var "fmtlen") (.int 0)) (.seq (.callAssign "unicode" "time_strftime1" [(.unop .addr (.var "outbuf")), (.unop .addr (.var "bufsize")), (.var "format"), (.var "fmtlen"), (.unop .addr (.var "buf"))]) (.seq (.ifElse (.binop .eq (.var "unicode") (.int 0)) .nop .nop) (.seq (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteStr" [(.var "writer"), (.var "unicode")]) (.int 0)) (.exprStmt (.call "Py_DECREF" [(.var "unicode")])) .nop) (.exprStmt (.call "Py_DECREF" [(.var "unicode")])))))) .nop) (.seq (.assignLocal "start" (.var "i")) (.seq (.seq .nop (.whileLoop fuel (.binop .lt (.var "i") (.var "format_size")) (.seq (.seq (.callAssign "c" "PyUnicode_READ_CHAR" [(.var "format_arg"), (.var "i")]) (.ifElse (.binop .eq (.var "c") (.int 37)) .nop .nop)) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ifElse (.binop .lt (.call "PyUnicodeWriter_WriteSubstring" [(.var "writer"), (.var "format_arg"), (.var "start"), (.var "i")]) (.int 0)) .nop .nop))))))) (.seq (.exprStmt (.call "PyMem_Free" [(.var "outbuf")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "format")])) (.seq (.ret (.call "PyUnicodeWriter_Finish" [(.var "writer")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "outbuf")])) (.seq (.exprStmt (.call "PyMem_Free" [(.var "format")])) (.seq (.exprStmt (.call "PyUnicodeWriter_Discard" [(.var "writer")])) (.ret (.int 0)))))))))))))))))))))))) }

def c_Modules_timemodule_c_time_strftime_L870_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_module : CVal) (a_args : CVal),
    (let s_1 := defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_" [])] h; let s_2 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U|O:strftime"), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] s_1.2; (((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet (c_Modules_timemodule_c_time_strftime_L870_fn (fuel + 2)) [a_module, a_args] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "memset" [(evalUnOp .addr CVal.null), (CVal.int 0), (CVal.opaque "sizeof_" [])] h; let s_2 := defaultCEnv "PyArg_ParseTuple" [a_args, (CVal.str "U|O:strftime"), (evalUnOp .addr CVal.null), (evalUnOp .addr (CVal.int 0))] s_1.2; let s_3 := defaultCEnv "get_time_state" [a_module] s_2.2; let s_4 := defaultCEnv "time" [(CVal.int 0)] s_3.2; let s_5 := defaultCEnv "_PyTime_localtime" [s_4.1, (evalUnOp .addr CVal.null)] s_4.2; (((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq (CVal.int 0) (CVal.int 0))).truthy = true → ((evalBinOp .ne s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules_timemodule_c_time_strftime_L870_fn (fuel + 2)) [a_module, a_args] h = (CVal.int 0))))

theorem c_Modules_timemodule_c_time_strftime_L870_thm : c_Modules_timemodule_c_time_strftime_L870_spec := by unfold c_Modules_timemodule_c_time_strftime_L870_spec c_Modules_timemodule_c_time_strftime_L870_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-pyexpat-c-set-xml-error-L171"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["set_xml_error"]
    statement := "set_xml_error satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/pyexpat.c:171-202"
    status := .proven
    prop := ``c_Modules_pyexpat_c_set_xml_error_L171_spec
    thm := some ``c_Modules_pyexpat_c_set_xml_error_L171_thm },
  { id := "c-wp-Modules-pyexpat-c-call-character-handler-L353"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["call_character_handler"]
    statement := "call_character_handler satisfies exact postconditions on 3 branch path(s)"
    source := "Modules/pyexpat.c:353-394"
    status := .proven
    prop := ``c_Modules_pyexpat_c_call_character_handler_L353_spec
    thm := some ``c_Modules_pyexpat_c_call_character_handler_L353_thm },
  { id := "c-wp-Modules-pyexpat-c-my-CharacterDataHandler-L409"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["my_CharacterDataHandler"]
    statement := "my_CharacterDataHandler satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/pyexpat.c:409-433"
    status := .proven
    prop := ``c_Modules_pyexpat_c_my_CharacterDataHandler_L409_spec
    thm := some ``c_Modules_pyexpat_c_my_CharacterDataHandler_L409_thm },
  { id := "c-wp-Modules-pyexpat-c-my-StartElementHandler-L436"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["my_StartElementHandler"]
    statement := "my_StartElementHandler satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/pyexpat.c:436-528"
    status := .proven
    prop := ``c_Modules_pyexpat_c_my_StartElementHandler_L436_spec
    thm := some ``c_Modules_pyexpat_c_my_StartElementHandler_L436_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-Parse-impl-L927"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_Parse_impl"]
    statement := "pyexpat_xmlparser_Parse_impl satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/pyexpat.c:927-973"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_Parse_impl_L927_thm },
  { id := "c-wp-Modules-pyexpat-c-readinst-L980"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["readinst"]
    statement := "readinst satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/pyexpat.c:980-1016"
    status := .proven
    prop := ``c_Modules_pyexpat_c_readinst_L980_spec
    thm := some ``c_Modules_pyexpat_c_readinst_L980_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-ParseFile-impl-L1031"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_ParseFile_impl"]
    statement := "pyexpat_xmlparser_ParseFile_impl satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/pyexpat.c:1031-1075"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_ParseFile_impl_L1031_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-xmlparser-ExternalEntityParserCreate-impl-L1160"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_xmlparser_ExternalEntityParserCreate_impl"]
    statement := "pyexpat_xmlparser_ExternalEntityParserCreate_impl satisfies universal fuel bounded-unroll postconditions on 1 bounded loop path(s)"
    source := "Modules/pyexpat.c:1160-1229"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_xmlparser_ExternalEntityParserCreate_impl_L1160_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_xmlparser_ExternalEntityParserCreate_impl_L1160_thm },
  { id := "c-wp-Modules-pyexpat-c-PyUnknownEncodingHandler-L1523"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["PyUnknownEncodingHandler"]
    statement := "PyUnknownEncodingHandler satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/pyexpat.c:1523-1564"
    status := .proven
    prop := ``c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_spec
    thm := some ``c_Modules_pyexpat_c_PyUnknownEncodingHandler_L1523_thm },
  { id := "c-wp-Modules-pyexpat-c-newxmlparseobject-L1568"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["newxmlparseobject"]
    statement := "newxmlparseobject satisfies universal fuel bounded-unroll postconditions on 1 loop path(s)"
    source := "Modules/pyexpat.c:1568-1627"
    status := .proven
    prop := ``c_Modules_pyexpat_c_newxmlparseobject_L1568_spec
    thm := some ``c_Modules_pyexpat_c_newxmlparseobject_L1568_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-handler-setter-L1695"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_handler_setter"]
    statement := "xmlparse_handler_setter satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/pyexpat.c:1695-1740"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_handler_setter_L1695_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-buffer-text-setter-L1767"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_buffer_text_setter"]
    statement := "xmlparse_buffer_text_setter satisfies exact postconditions on 3 concrete branch path(s)"
    source := "Modules/pyexpat.c:1767-1796"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_buffer_text_setter_L1767_thm },
  { id := "c-wp-Modules-pyexpat-c-xmlparse-buffer-size-setter-L1806"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["xmlparse_buffer_size_setter"]
    statement := "xmlparse_buffer_size_setter satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/pyexpat.c:1806-1855"
    status := .proven
    prop := ``c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_spec
    thm := some ``c_Modules_pyexpat_c_xmlparse_buffer_size_setter_L1806_thm },
  { id := "c-wp-Modules-pyexpat-c-pyexpat-ParserCreate-impl-L2000"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["pyexpat_ParserCreate_impl"]
    statement := "pyexpat_ParserCreate_impl satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/pyexpat.c:2000-2035"
    status := .proven
    prop := ``c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_spec
    thm := some ``c_Modules_pyexpat_c_pyexpat_ParserCreate_impl_L2000_thm },
  { id := "c-wp-Modules-pyexpat-c-add-error-L2198"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["add_error"]
    statement := "add_error satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/pyexpat.c:2198-2248"
    status := .proven
    prop := ``c_Modules_pyexpat_c_add_error_L2198_spec
    thm := some ``c_Modules_pyexpat_c_add_error_L2198_thm },
  { id := "c-wp-Modules-pyexpat-c-add-errors-module-L2251"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["add_errors_module"]
    statement := "add_errors_module satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/pyexpat.c:2251-2300"
    status := .proven
    prop := ``c_Modules_pyexpat_c_add_errors_module_L2251_spec
    thm := some ``c_Modules_pyexpat_c_add_errors_module_L2251_thm },
  { id := "c-wp-Modules-pyexpat-c-add-model-module-L2303"
    pyFile := "Modules/pyexpat.c"
    pyFns := ["add_model_module"]
    statement := "add_model_module satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/pyexpat.c:2303-2335"
    status := .proven
    prop := ``c_Modules_pyexpat_c_add_model_module_L2303_spec
    thm := some ``c_Modules_pyexpat_c_add_model_module_L2303_thm },
  { id := "c-wp-Modules-rotatingtree-c-RotatingTree-Get-L52"
    pyFile := "Modules/rotatingtree.c"
    pyFns := ["RotatingTree_Get"]
    statement := "RotatingTree_Get satisfies universal fuel bounded-unroll postconditions on 3 bounded loop path(s)"
    source := "Modules/rotatingtree.c:52-105"
    status := .proven
    prop := ``c_Modules_rotatingtree_c_RotatingTree_Get_L52_spec
    thm := some ``c_Modules_rotatingtree_c_RotatingTree_Get_L52_thm },
  { id := "c-wp-Modules-sha1module-c-sha1-sha1-impl-L271"
    pyFile := "Modules/sha1module.c"
    pyFns := ["_sha1_sha1_impl"]
    statement := "_sha1_sha1_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/sha1module.c:271-314"
    status := .proven
    prop := ``c_Modules_sha1module_c__sha1_sha1_impl_L271_spec
    thm := some ``c_Modules_sha1module_c__sha1_sha1_impl_L271_thm },
  { id := "c-wp-Modules-sha2module-c-sha2-sha256-impl-L577"
    pyFile := "Modules/sha2module.c"
    pyFns := ["_sha2_sha256_impl"]
    statement := "_sha2_sha256_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/sha2module.c:577-622"
    status := .proven
    prop := ``c_Modules_sha2module_c__sha2_sha256_impl_L577_spec
    thm := some ``c_Modules_sha2module_c__sha2_sha256_impl_L577_thm },
  { id := "c-wp-Modules-sha2module-c-sha2-sha224-impl-L636"
    pyFile := "Modules/sha2module.c"
    pyFns := ["_sha2_sha224_impl"]
    statement := "_sha2_sha224_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/sha2module.c:636-680"
    status := .proven
    prop := ``c_Modules_sha2module_c__sha2_sha224_impl_L636_spec
    thm := some ``c_Modules_sha2module_c__sha2_sha224_impl_L636_thm },
  { id := "c-wp-Modules-sha2module-c-sha2-sha512-impl-L694"
    pyFile := "Modules/sha2module.c"
    pyFns := ["_sha2_sha512_impl"]
    statement := "_sha2_sha512_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/sha2module.c:694-739"
    status := .proven
    prop := ``c_Modules_sha2module_c__sha2_sha512_impl_L694_spec
    thm := some ``c_Modules_sha2module_c__sha2_sha512_impl_L694_thm },
  { id := "c-wp-Modules-sha2module-c-sha2-sha384-impl-L753"
    pyFile := "Modules/sha2module.c"
    pyFns := ["_sha2_sha384_impl"]
    statement := "_sha2_sha384_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/sha2module.c:753-798"
    status := .proven
    prop := ``c_Modules_sha2module_c__sha2_sha384_impl_L753_spec
    thm := some ``c_Modules_sha2module_c__sha2_sha384_impl_L753_thm },
  { id := "c-wp-Modules-sha3module-c-py-sha3-new-impl-L143"
    pyFile := "Modules/sha3module.c"
    pyFns := ["py_sha3_new_impl"]
    statement := "py_sha3_new_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/sha3module.c:143-216"
    status := .proven
    prop := ``c_Modules_sha3module_c_py_sha3_new_impl_L143_spec
    thm := some ``c_Modules_sha3module_c_py_sha3_new_impl_L143_thm },
  { id := "c-wp-Modules-sha3module-c-SHA3-get-name-L354"
    pyFile := "Modules/sha3module.c"
    pyFns := ["SHA3_get_name"]
    statement := "SHA3_get_name satisfies exact postconditions on 2 branch path(s)"
    source := "Modules/sha3module.c:354-377"
    status := .proven
    prop := ``c_Modules_sha3module_c_SHA3_get_name_L354_spec
    thm := some ``c_Modules_sha3module_c_SHA3_get_name_L354_thm },
  { id := "c-wp-Modules-symtablemodule-c-symtable-symtable-impl-L26"
    pyFile := "Modules/symtablemodule.c"
    pyFns := ["_symtable_symtable_impl"]
    statement := "_symtable_symtable_impl satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/symtablemodule.c:26-74"
    status := .proven
    prop := ``c_Modules_symtablemodule_c__symtable_symtable_impl_L26_spec
    thm := some ``c_Modules_symtablemodule_c__symtable_symtable_impl_L26_thm },
  { id := "c-wp-Modules-symtablemodule-c-symtable-init-constants-L82"
    pyFile := "Modules/symtablemodule.c"
    pyFns := ["symtable_init_constants"]
    statement := "symtable_init_constants satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/symtablemodule.c:82-122"
    status := .proven
    prop := ``c_Modules_symtablemodule_c_symtable_init_constants_L82_spec
    thm := some ``c_Modules_symtablemodule_c_symtable_init_constants_L82_thm },
  { id := "c-wp-Modules-timemodule-c-gettmarg-L611"
    pyFile := "Modules/timemodule.c"
    pyFns := ["gettmarg"]
    statement := "gettmarg satisfies exact postconditions on 2 concrete branch path(s)"
    source := "Modules/timemodule.c:611-672"
    status := .proven
    prop := ``c_Modules_timemodule_c_gettmarg_L611_spec
    thm := some ``c_Modules_timemodule_c_gettmarg_L611_thm },
  { id := "c-wp-Modules-timemodule-c-checktm-L679"
    pyFile := "Modules/timemodule.c"
    pyFns := ["checktm"]
    statement := "checktm satisfies exact postconditions on 1 concrete branch path(s)"
    source := "Modules/timemodule.c:679-742"
    status := .proven
    prop := ``c_Modules_timemodule_c_checktm_L679_spec
    thm := some ``c_Modules_timemodule_c_checktm_L679_thm },
  { id := "c-wp-Modules-timemodule-c-time-strftime-L870"
    pyFile := "Modules/timemodule.c"
    pyFns := ["time_strftime"]
    statement := "time_strftime satisfies universal fuel bounded-unroll postconditions on 2 bounded loop path(s)"
    source := "Modules/timemodule.c:870-976"
    status := .proven
    prop := ``c_Modules_timemodule_c_time_strftime_L870_spec
    thm := some ``c_Modules_timemodule_c_time_strftime_L870_thm }
]

end PyLean.CWP.CWave29p
