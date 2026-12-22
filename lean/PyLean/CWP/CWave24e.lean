import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt
import PyLean.CWP.WPLoop

namespace PyLean.CWP.CWave24e

open PyLean.Registry PyLean.CWP

/-- Mirror of `Modules/_elementtree.c:743-752` (`_elementtree_Element_clear_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_fn : CFunc :=
  { name := "_elementtree_Element_clear_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 743
    lineEnd := 752
    params := ["self"]
    body := (.seq (.exprStmt (.call "clear_extra" [(.var "self")])) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "self") "text")), (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])])) (.seq (.exprStmt (.call "_set_joined_ptr" [(.unop .addr (.field (.var "self") "tail")), (.call "__cwp_Py_NewRef" [(.unop .addr (.opaque "Py_None" []))])])) (.ret (.call "__cwp_Py_None" []))))) }

def c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (callCFuncRet c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_fn [(CVal.ptr o_self)] h = (CVal.opaque "Py_None" []))

theorem c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_thm : c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_spec := by unfold c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_spec c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1453-1467` (`_elementtree_Element_get_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_fn : CFunc :=
  { name := "_elementtree_Element_get_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1453
    lineEnd := 1467
    params := ["self", "key", "default_value"]
    body := (.seq (.ifElse (.binop .and (.field (.var "self") "extra") (.field (.field (.var "self") "extra") "attrib")) (.seq (.callAssign "attrib" "__cwp_Py_NewRef" [(.field (.field (.var "self") "extra") "attrib")]) (.seq (.callAssign "value" "__cwp_Py_XNewRef" [(.call "PyDict_GetItemWithError" [(.var "attrib"), (.var "key")])]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "attrib")])) (.ifElse (.binop .or (.binop .ne (.var "value") (.int 0)) (.call "PyErr_Occurred" [])) (.ret (.var "value")) .nop)))) .nop) (.ret (.call "__cwp_Py_NewRef" [(.var "default_value")]))) }

def c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_key : CVal) (o_default_value : Nat),
    (let s_1 := defaultCEnv "__cwp_Py_NewRef" [(fieldVal h (h.fields o_self "extra") "attrib")] h; let s_2 := defaultCEnv "PyDict_GetItemWithError" [s_1.1, a_key] s_1.2; let s_3 := defaultCEnv "__cwp_Py_XNewRef" [s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .and (h.fields o_self "extra") (fieldVal h (h.fields o_self "extra") "attrib"))).truthy = true → ((evalBinOp .or (evalBinOp .ne s_3.1 (CVal.int 0)) s_5.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_fn [(CVal.ptr o_self), a_key, (CVal.ptr o_default_value)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "__cwp_Py_NewRef" [(fieldVal h (h.fields o_self "extra") "attrib")] h; let s_2 := defaultCEnv "PyDict_GetItemWithError" [s_1.1, a_key] s_1.2; let s_3 := defaultCEnv "__cwp_Py_XNewRef" [s_2.1] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_3.2; let s_5 := defaultCEnv "PyErr_Occurred" [] s_4.2; (((evalBinOp .and (h.fields o_self "extra") (fieldVal h (h.fields o_self "extra") "attrib"))).truthy = true → ((evalBinOp .or (evalBinOp .ne s_3.1 (CVal.int 0)) s_5.1)).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_fn [(CVal.ptr o_self), a_key, (CVal.ptr o_default_value)] h = (CVal.ptr o_default_value)))) ∧
    (((evalBinOp .and (h.fields o_self "extra") (fieldVal h (h.fields o_self "extra") "attrib"))).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_fn [(CVal.ptr o_self), a_key, (CVal.ptr o_default_value)] h = (CVal.ptr o_default_value)))

theorem c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_thm : c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_spec := by unfold c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_spec c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1536-1550` (`element_bool`). -/
def c_Modules__elementtree_c_element_bool_L1536_fn : CFunc :=
  { name := "element_bool"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1536
    lineEnd := 1550
    params := ["op"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.binop .lt (.call "PyErr_WarnEx" [(.var "PyExc_DeprecationWarning"), (.str "Testing an element's truth value will always return True in future versions.  Us"), (.int 1)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.ite (.field (.var "self") "extra") (.field (.field (.var "self") "extra") "length") (.int 0)) (.ret (.int 1)) .nop) (.ret (.int 0))))) }

def c_Modules__elementtree_c_element_bool_L1536_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat),
    (let s_1 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "Testing an element's truth value will always return True in future versions.  Us"), (CVal.int 1)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_bool_L1536_fn [(CVal.ptr o_op)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "Testing an element's truth value will always return True in future versions.  Us"), (CVal.int 1)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((if ((s_1.2.fields o_op "extra")).truthy then ((fieldVal s_1.2 (s_1.2.fields o_op "extra") "length"), s_1.2) else ((CVal.int 0), s_1.2)).1).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_bool_L1536_fn [(CVal.ptr o_op)] h = (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyErr_WarnEx" [CVal.null, (CVal.str "Testing an element's truth value will always return True in future versions.  Us"), (CVal.int 1)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((if ((s_1.2.fields o_op "extra")).truthy then ((fieldVal s_1.2 (s_1.2.fields o_op "extra") "length"), s_1.2) else ((CVal.int 0), s_1.2)).1).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_bool_L1536_fn [(CVal.ptr o_op)] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_element_bool_L1536_thm : c_Modules__elementtree_c_element_bool_L1536_spec := by unfold c_Modules__elementtree_c_element_bool_L1536_spec c_Modules__elementtree_c_element_bool_L1536_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:1754-1773` (`_elementtree_Element_set_impl`). -/
def c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_fn : CFunc :=
  { name := "_elementtree_Element_set_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 1754
    lineEnd := 1773
    params := ["self", "key", "value"]
    body := (.seq (.ifElse (.unop .not (.field (.var "self") "extra")) (.ifElse (.binop .lt (.call "create_extra" [(.var "self"), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.seq (.callAssign "attrib" "element_get_attrib" [(.var "self")]) (.seq (.ifElse (.unop .not (.var "attrib")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.call "PyDict_SetItem" [(.var "attrib"), (.var "key"), (.var "value")]) (.int 0)) (.ret (.int 0)) .nop) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_key : CVal) (a_value : CVal),
    (let s_1 := defaultCEnv "create_extra" [(CVal.ptr o_self), (CVal.int 0)] h; (((evalUnOp .not (h.fields o_self "extra"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_fn [(CVal.ptr o_self), a_key, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "create_extra" [(CVal.ptr o_self), (CVal.int 0)] h; let s_2 := defaultCEnv "element_get_attrib" [(CVal.ptr o_self)] s_1.2; (((evalUnOp .not (h.fields o_self "extra"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_fn [(CVal.ptr o_self), a_key, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "create_extra" [(CVal.ptr o_self), (CVal.int 0)] h; let s_2 := defaultCEnv "element_get_attrib" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_2.1, a_key, a_value] s_2.2; (((evalUnOp .not (h.fields o_self "extra"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_fn [(CVal.ptr o_self), a_key, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "create_extra" [(CVal.ptr o_self), (CVal.int 0)] h; let s_2 := defaultCEnv "element_get_attrib" [(CVal.ptr o_self)] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [s_2.1, a_key, a_value] s_2.2; (((evalUnOp .not (h.fields o_self "extra"))).truthy = true → ((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_fn [(CVal.ptr o_self), a_key, a_value] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "element_get_attrib" [(CVal.ptr o_self)] h; (((evalUnOp .not (h.fields o_self "extra"))).truthy = false → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_fn [(CVal.ptr o_self), a_key, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "element_get_attrib" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyDict_SetItem" [s_1.1, a_key, a_value] s_1.2; (((evalUnOp .not (h.fields o_self "extra"))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_fn [(CVal.ptr o_self), a_key, a_value] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "element_get_attrib" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyDict_SetItem" [s_1.1, a_key, a_value] s_1.2; (((evalUnOp .not (h.fields o_self "extra"))).truthy = false → ((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_fn [(CVal.ptr o_self), a_key, a_value] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_thm : c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_spec := by unfold c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_spec c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:4004-4030` (`_elementtree_XMLParser_flush_impl`). -/
def c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_fn : CFunc :=
  { name := "_elementtree_XMLParser_flush_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 4004
    lineEnd := 4030
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.call "_check_xmlparser" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.binop .eq (.field (.field (.var "st") "expat_capi") "SetReparseDeferralEnabled") (.int 0)) (.ret (.call "__cwp_Py_None" [])) .nop) (.seq (.exprStmt (.call "SetReparseDeferralEnabled" [(.field (.var "self") "parser"), (.int 0)])) (.seq (.callAssign "res" "expat_parse" [(.var "st"), (.var "self"), (.str ""), (.int 0), (.int 0)]) (.seq (.exprStmt (.call "SetReparseDeferralEnabled" [(.field (.var "self") "parser"), (.int 1)])) (.ret (.var "res")))))))) }

def c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "state") "expat_capi") "SetReparseDeferralEnabled") (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_fn [(CVal.ptr o_self)] h = (CVal.opaque "Py_None" [])))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "SetReparseDeferralEnabled" [(s_1.2.fields o_self "parser"), (CVal.int 0)] s_1.2; let s_3 := defaultCEnv "expat_parse" [(s_1.2.fields o_self "state"), (CVal.ptr o_self), (CVal.str ""), (CVal.int 0), (CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalBinOp .eq (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_self "state") "expat_capi") "SetReparseDeferralEnabled") (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_fn [(CVal.ptr o_self)] h = s_3.1)))

theorem c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_thm : c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_spec := by unfold c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_spec c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:4041-4069` (`_elementtree_XMLParser_feed_impl`). -/
def c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_fn : CFunc :=
  { name := "_elementtree_XMLParser_feed_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 4041
    lineEnd := 4069
    params := ["self", "data"]
    body := (.seq (.ifElse (.unop .not (.call "_check_xmlparser" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.ifElse (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "data")]), (.binop .shl (.int 1) (.int 28))]) (.seq (.callAssign "data_ptr" "PyUnicode_AsUTF8AndSize" [(.var "data"), (.unop .addr (.var "data_len"))]) (.seq (.ifElse (.binop .eq (.var "data_ptr") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "SetEncoding" [(.field (.var "self") "parser"), (.str "utf-8")])) (.ret (.call "expat_parse_large" [(.var "st"), (.var "self"), (.var "data_ptr"), (.var "data_len"), (.int 0)]))))) (.seq (.ifElse (.binop .lt (.call "PyObject_GetBuffer" [(.var "data"), (.unop .addr (.var "view")), (.int 0)]) (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "res" "expat_parse_large" [(.var "st"), (.var "self"), (.field (.var "view") "buf"), (.field (.var "view") "len"), (.int 0)]) (.seq (.exprStmt (.call "PyBuffer_Release" [(.unop .addr (.var "view"))])) (.ret (.var "res")))))))) }

def c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (o_data : Nat),
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_data "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8AndSize" [(CVal.ptr o_data), (evalUnOp .addr CVal.null)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_data "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyUnicode_AsUTF8AndSize" [(CVal.ptr o_data), (evalUnOp .addr CVal.null)] s_2.2; let s_4 := defaultCEnv "SetEncoding" [(s_3.2.fields o_self "parser"), (CVal.str "utf-8")] s_3.2; let s_5 := defaultCEnv "expat_parse_large" [(s_1.2.fields o_self "state"), (CVal.ptr o_self), s_3.1, CVal.null, (CVal.int 0)] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = true → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_data "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GetBuffer" [(CVal.ptr o_data), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "PyType_HasFeature" [(s_1.2.fields o_data "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] s_1.2; let s_3 := defaultCEnv "PyObject_GetBuffer" [(CVal.ptr o_data), (evalUnOp .addr CVal.null), (CVal.int 0)] s_2.2; let s_4 := defaultCEnv "expat_parse_large" [(s_1.2.fields o_self "state"), (CVal.ptr o_self), (fieldVal s_3.2 CVal.null "buf"), (fieldVal s_3.2 CVal.null "len"), (CVal.int 0)] s_3.2; (((evalUnOp .not s_1.1)).truthy = false → (s_2.1).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_fn [(CVal.ptr o_self), (CVal.ptr o_data)] h = s_4.1)))

theorem c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_thm : c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_spec := by unfold c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_spec c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:2127-2143` (`element_attrib_setter`). -/
def c_Modules__elementtree_c_element_attrib_setter_L2127_fn : CFunc :=
  { name := "element_attrib_setter"
    pyFile := "Modules/_elementtree.c"
    lineStart := 2127
    lineEnd := 2143
    params := ["op", "value", "closure"]
    body := (.seq (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_AttributeError"), (.str "can't delete element attribute")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.ifElse (.unop .not (.binop .or (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "value")]), (.binop .shl (.int 1) (.int 29))]) (.call "__cwp_PyObject_TypeCheck" [(.var "value"), (.unop .addr (.var "PyFrozenDict_Type"))]))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "attrib must be dict or frozendict, not %T"), (.var "value")])) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.unop .not (.field (.var "self") "extra")) (.ifElse (.binop .lt (.call "create_extra" [(.var "self"), (.int 0)]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) .nop) (.seq (.exprStmt (.call "__cwp_Py_XSETREF" [(.unop .addr (.field (.field (.var "self") "extra") "attrib")), (.call "__cwp_Py_NewRef" [(.var "value")])])) (.ret (.int 0))))))) }

def c_Modules__elementtree_c_element_attrib_setter_L2127_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (o_value : Nat) (a_closure : CVal),
    (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_element_attrib_setter_L2127_fn [(CVal.ptr o_op), (CVal.ptr o_value), a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c_element_attrib_setter_L2127_fn [(CVal.ptr o_op), (CVal.ptr o_value), a_closure] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or s_1.1 s_2.1))).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_element_attrib_setter_L2127_fn [(CVal.ptr o_op), (CVal.ptr o_value), a_closure] h).exc.isSome = true ∧ callCFuncRet c_Modules__elementtree_c_element_attrib_setter_L2127_fn [(CVal.ptr o_op), (CVal.ptr o_value), a_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "create_extra" [(CVal.ptr o_op), (CVal.int 0)] s_2.2; (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or s_1.1 s_2.1))).truthy = false → ((evalUnOp .not (s_2.2.fields o_op "extra"))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Modules__elementtree_c_element_attrib_setter_L2127_fn [(CVal.ptr o_op), (CVal.ptr o_value), a_closure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "create_extra" [(CVal.ptr o_op), (CVal.int 0)] s_2.2; (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or s_1.1 s_2.1))).truthy = false → ((evalUnOp .not (s_2.2.fields o_op "extra"))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_attrib_setter_L2127_fn [(CVal.ptr o_op), (CVal.ptr o_value), a_closure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyType_HasFeature" [(h.fields o_value "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 29))] h; let s_2 := defaultCEnv "__cwp_PyObject_TypeCheck" [(CVal.ptr o_value), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq (CVal.ptr o_value) (CVal.int 0))).truthy = false → ((evalUnOp .not (evalBinOp .or s_1.1 s_2.1))).truthy = false → ((evalUnOp .not (s_2.2.fields o_op "extra"))).truthy = false → (callCFuncRet c_Modules__elementtree_c_element_attrib_setter_L2127_fn [(CVal.ptr o_op), (CVal.ptr o_value), a_closure] h = (CVal.int 0))))

theorem c_Modules__elementtree_c_element_attrib_setter_L2127_thm : c_Modules__elementtree_c_element_attrib_setter_L2127_spec := by unfold c_Modules__elementtree_c_element_attrib_setter_L2127_spec c_Modules__elementtree_c_element_attrib_setter_L2127_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3391-3417` (`expat_data_handler`). -/
def c_Modules__elementtree_c_expat_data_handler_L3391_fn : CFunc :=
  { name := "expat_data_handler"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3391
    lineEnd := 3417
    params := ["op", "data_in", "data_len"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.callAssign "data" "PyUnicode_DecodeUTF8" [(.var "data_in"), (.var "data_len"), (.str "strict")]) (.seq (.ifElse (.unop .not (.var "data")) (.ret .void) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")]) (.callAssign "res" "treebuilder_handle_data" [(.field (.var "self") "target"), (.var "data")]) (.ifElse (.field (.var "self") "handle_data") (.callAssign "res" "PyObject_CallOneArg" [(.field (.var "self") "handle_data"), (.var "data")]) (.assignLocal "res" (.int 0)))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "data")])) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")]))))))))) }

def c_Modules__elementtree_c_expat_data_handler_L3391_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_data_in : CVal) (a_data_len : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_data_handler_L3391_fn [(CVal.ptr o_op), a_data_in, a_data_len] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyUnicode_DecodeUTF8" [a_data_in, a_data_len, (CVal.str "strict")] s_1.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_data_handler_L3391_fn [(CVal.ptr o_op), a_data_in, a_data_len] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyUnicode_DecodeUTF8" [a_data_in, a_data_len, (CVal.str "strict")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_2.2.fields o_op "target"), (fieldVal s_2.2 (s_2.2.fields o_op "state") "TreeBuilder_Type")] s_2.2; let s_4 := defaultCEnv "treebuilder_handle_data" [(s_3.2.fields o_op "target"), s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_4.2; let s_6 := defaultCEnv "__cwp_Py_XDECREF" [s_4.1] s_5.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_expat_data_handler_L3391_fn [(CVal.ptr o_op), a_data_in, a_data_len] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_data_handler_L3391_fn [(CVal.ptr o_op), a_data_in, a_data_len] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyUnicode_DecodeUTF8" [a_data_in, a_data_len, (CVal.str "strict")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_2.2.fields o_op "target"), (fieldVal s_2.2 (s_2.2.fields o_op "state") "TreeBuilder_Type")] s_2.2; let s_4 := defaultCEnv "PyObject_CallOneArg" [(s_3.2.fields o_op "handle_data"), s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_4.2; let s_6 := defaultCEnv "__cwp_Py_XDECREF" [s_4.1] s_5.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = false → ((s_3.2.fields o_op "handle_data")).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_expat_data_handler_L3391_fn [(CVal.ptr o_op), a_data_in, a_data_len] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_data_handler_L3391_fn [(CVal.ptr o_op), a_data_in, a_data_len] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "PyUnicode_DecodeUTF8" [a_data_in, a_data_len, (CVal.str "strict")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_2.2.fields o_op "target"), (fieldVal s_2.2 (s_2.2.fields o_op "state") "TreeBuilder_Type")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_XDECREF" [(CVal.int 0)] s_4.2; ((s_1.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = false → ((s_3.2.fields o_op "handle_data")).truthy = false → ((callCFuncHeap c_Modules__elementtree_c_expat_data_handler_L3391_fn [(CVal.ptr o_op), a_data_in, a_data_len] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_data_handler_L3391_fn [(CVal.ptr o_op), a_data_in, a_data_len] h).exc = (s_5.2).exc)))

theorem c_Modules__elementtree_c_expat_data_handler_L3391_thm : c_Modules__elementtree_c_expat_data_handler_L3391_spec := by unfold c_Modules__elementtree_c_expat_data_handler_L3391_spec c_Modules__elementtree_c_expat_data_handler_L3391_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3420-3445` (`expat_end_handler`). -/
def c_Modules__elementtree_c_expat_end_handler_L3420_fn : CFunc :=
  { name := "expat_end_handler"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3420
    lineEnd := 3445
    params := ["op", "tag_in"]
    body := (.seq (.assignLocal "self" (.var "op")) (.seq (.assignLocal "res" (.int 0)) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret .void) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")]) (.callAssign "res" "treebuilder_handle_end" [(.field (.var "self") "target"), (.unop .addr (.opaque "Py_None" []))]) (.ifElse (.field (.var "self") "handle_end") (.seq (.callAssign "tag" "makeuniversal" [(.var "self"), (.var "tag_in")]) (.ifElse (.var "tag") (.seq (.callAssign "res" "PyObject_CallOneArg" [(.field (.var "self") "handle_end"), (.var "tag")]) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "tag")]))) .nop)) .nop)) (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "res")]))))))) }

def c_Modules__elementtree_c_expat_end_handler_L3420_spec : Prop :=
  ∀ (h : CHeap) (o_op : Nat) (a_tag_in : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_end_handler_L3420_fn [(CVal.ptr o_op), a_tag_in] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_1.2.fields o_op "target"), (fieldVal s_1.2 (s_1.2.fields o_op "state") "TreeBuilder_Type")] s_1.2; let s_3 := defaultCEnv "treebuilder_handle_end" [(s_2.2.fields o_op "target"), (evalUnOp .addr (CVal.opaque "Py_None" []))] s_2.2; let s_4 := defaultCEnv "__cwp_Py_XDECREF" [s_3.1] s_3.2; ((s_1.1).truthy = false → (s_2.1).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_expat_end_handler_L3420_fn [(CVal.ptr o_op), a_tag_in] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_end_handler_L3420_fn [(CVal.ptr o_op), a_tag_in] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_1.2.fields o_op "target"), (fieldVal s_1.2 (s_1.2.fields o_op "state") "TreeBuilder_Type")] s_1.2; let s_3 := defaultCEnv "makeuniversal" [(CVal.ptr o_op), a_tag_in] s_2.2; let s_4 := defaultCEnv "PyObject_CallOneArg" [(s_3.2.fields o_op "handle_end"), s_3.1] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_3.1] s_4.2; let s_6 := defaultCEnv "__cwp_Py_XDECREF" [s_4.1] s_5.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → ((s_2.2.fields o_op "handle_end")).truthy = true → (s_3.1).truthy = true → ((callCFuncHeap c_Modules__elementtree_c_expat_end_handler_L3420_fn [(CVal.ptr o_op), a_tag_in] h).fields = (s_6.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_end_handler_L3420_fn [(CVal.ptr o_op), a_tag_in] h).exc = (s_6.2).exc))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_1.2.fields o_op "target"), (fieldVal s_1.2 (s_1.2.fields o_op "state") "TreeBuilder_Type")] s_1.2; let s_3 := defaultCEnv "makeuniversal" [(CVal.ptr o_op), a_tag_in] s_2.2; let s_4 := defaultCEnv "__cwp_Py_XDECREF" [(CVal.int 0)] s_3.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → ((s_2.2.fields o_op "handle_end")).truthy = true → (s_3.1).truthy = false → ((callCFuncHeap c_Modules__elementtree_c_expat_end_handler_L3420_fn [(CVal.ptr o_op), a_tag_in] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_end_handler_L3420_fn [(CVal.ptr o_op), a_tag_in] h).exc = (s_4.2).exc))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_1.2.fields o_op "target"), (fieldVal s_1.2 (s_1.2.fields o_op "state") "TreeBuilder_Type")] s_1.2; let s_3 := defaultCEnv "__cwp_Py_XDECREF" [(CVal.int 0)] s_2.2; ((s_1.1).truthy = false → (s_2.1).truthy = false → ((s_2.2.fields o_op "handle_end")).truthy = false → ((callCFuncHeap c_Modules__elementtree_c_expat_end_handler_L3420_fn [(CVal.ptr o_op), a_tag_in] h).fields = (s_3.2).fields ∧ (callCFuncHeap c_Modules__elementtree_c_expat_end_handler_L3420_fn [(CVal.ptr o_op), a_tag_in] h).exc = (s_3.2).exc)))

theorem c_Modules__elementtree_c_expat_end_handler_L3420_thm : c_Modules__elementtree_c_expat_end_handler_L3420_spec := by unfold c_Modules__elementtree_c_expat_end_handler_L3420_spec c_Modules__elementtree_c_expat_end_handler_L3420_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3681-3698` (`xmlparser_new`). -/
def c_Modules__elementtree_c_xmlparser_new_L3681_fn : CFunc :=
  { name := "xmlparser_new"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3681
    lineEnd := 3698
    params := ["type", "args", "kwds"]
    body := (.seq (.callAssign "self" "tp_alloc" [(.var "type"), (.int 0)]) (.seq (.ifElse (.var "self") (.seq (.assignField (.var "self") "parser" (.int 0)) (.seq (.assignField (.var "self") "target" (.int 0)) (.seq (.assignField (.var "self") "handle_start_ns" (.int 0)) (.seq (.assignField (.var "self") "handle_start" (.int 0)) (.seq (.assignField (.var "self") "handle_comment" (.int 0)) (.seq (.assignField (.var "self") "handle_doctype" (.int 0)) (.seq (.assignField (.var "self") "elementtree_module" (.call "PyType_GetModuleByDef" [(.var "type"), (.unop .addr (.var "elementtreemodule"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "self") "elementtree_module") (.int 0))])) (.seq (.exprStmt (.call "__cwp_Py_INCREF" [(.field (.var "self") "elementtree_module")])) (.assignField (.var "self") "state" (.call "get_elementtree_state" [(.field (.var "self") "elementtree_module")]))))))))))) .nop) (.ret (.var "self")))) }

def c_Modules__elementtree_c_xmlparser_new_L3681_spec : Prop :=
  ∀ (h : CHeap) (a_type : CVal) (a_args : CVal) (a_kwds : CVal),
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; ((s_1.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_xmlparser_new_L3681_fn [a_type, a_args, a_kwds] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "tp_alloc" [a_type, (CVal.int 0)] h; ((s_1.1).truthy = false → (callCFuncRet c_Modules__elementtree_c_xmlparser_new_L3681_fn [a_type, a_args, a_kwds] h = s_1.1)))

theorem c_Modules__elementtree_c_xmlparser_new_L3681_thm : c_Modules__elementtree_c_xmlparser_new_L3681_spec := by unfold c_Modules__elementtree_c_xmlparser_new_L3681_spec c_Modules__elementtree_c_xmlparser_new_L3681_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3918-3941` (`expat_parse`). -/
def c_Modules__elementtree_c_expat_parse_L3918_fn : CFunc :=
  { name := "expat_parse"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3918
    lineEnd := 3941
    params := ["st", "self", "data", "data_len", "final"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "PyErr_Occurred" []))])) (.seq (.callAssign "ok" "Parse" [(.field (.var "self") "parser"), (.var "data"), (.var "data_len"), (.var "final")]) (.seq (.ifElse (.call "PyErr_Occurred" []) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.var "ok")) (.seq (.exprStmt (.call "expat_set_error" [(.var "st"), (.call "GetErrorCode" [(.field (.var "self") "parser")]), (.call "GetErrorLineNumber" [(.field (.var "self") "parser")]), (.call "GetErrorColumnNumber" [(.field (.var "self") "parser")]), (.int 0)])) (.ret (.int 0))) .nop) (.ret (.call "__cwp_Py_None" [])))))) }

def c_Modules__elementtree_c_expat_parse_L3918_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_self : Nat) (a_data : CVal) (a_data_len : CVal) (a_final : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "Parse" [(s_1.2.fields o_self "parser"), a_data, a_data_len, a_final] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_3.1).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_parse_L3918_fn [a_st, (CVal.ptr o_self), a_data, a_data_len, a_final] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "Parse" [(s_1.2.fields o_self "parser"), a_data, a_data_len, a_final] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_3.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c_expat_parse_L3918_fn [a_st, (CVal.ptr o_self), a_data, a_data_len, a_final] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; let s_2 := defaultCEnv "Parse" [(s_1.2.fields o_self "parser"), a_data, a_data_len, a_final] s_1.2; let s_3 := defaultCEnv "PyErr_Occurred" [] s_2.2; ((s_3.1).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (callCFuncRet c_Modules__elementtree_c_expat_parse_L3918_fn [a_st, (CVal.ptr o_self), a_data, a_data_len, a_final] h = (CVal.opaque "Py_None" []))))

theorem c_Modules__elementtree_c_expat_parse_L3918_thm : c_Modules__elementtree_c_expat_parse_L3918_spec := by unfold c_Modules__elementtree_c_expat_parse_L3918_spec c_Modules__elementtree_c_expat_parse_L3918_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3947-3962` (`expat_parse_large`). -/
def c_Modules__elementtree_c_expat_parse_large_L3947_fn (fuel : Nat) : CFunc :=
  { name := "expat_parse_large"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3947
    lineEnd := 3962
    params := ["st", "self", "data", "data_len", "final"]
    body := (.seq (.whileLoop fuel (.binop .gt (.var "data_len") (.binop .shl (.int 1) (.int 20))) (.seq (.callAssign "res" "expat_parse" [(.var "st"), (.var "self"), (.var "data"), (.binop .shl (.int 1) (.int 20)), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "res") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.seq (.assignLocal "data" (.binop .add (.var "data") (.binop .shl (.int 1) (.int 20)))) (.assignLocal "data_len" (.binop .sub (.var "data_len") (.binop .shl (.int 1) (.int 20))))))))) (.ret (.call "expat_parse" [(.var "st"), (.var "self"), (.var "data"), (.var "data_len"), (.var "final")]))) }

def c_Modules__elementtree_c_expat_parse_large_L3947_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_st : CVal) (a_self : CVal) (a_data : CVal) (a_data_len : CVal) (a_final : CVal),
    (let s_1 := defaultCEnv "expat_parse" [a_st, a_self, a_data, a_data_len, a_final] h; (((evalBinOp .gt a_data_len (evalBinOp .shl (CVal.int 1) (CVal.int 20)))).truthy = false → (callCFuncRet (c_Modules__elementtree_c_expat_parse_large_L3947_fn (fuel + 2)) [a_st, a_self, a_data, a_data_len, a_final] h = s_1.1))) ∧
    (let s_1 := defaultCEnv "expat_parse" [a_st, a_self, a_data, (evalBinOp .shl (CVal.int 1) (CVal.int 20)), (CVal.int 0)] h; (((evalBinOp .gt a_data_len (evalBinOp .shl (CVal.int 1) (CVal.int 20)))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Modules__elementtree_c_expat_parse_large_L3947_fn (fuel + 2)) [a_st, a_self, a_data, a_data_len, a_final] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "expat_parse" [a_st, a_self, a_data, (evalBinOp .shl (CVal.int 1) (CVal.int 20)), (CVal.int 0)] h; let s_2 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_1.2; let s_3 := defaultCEnv "expat_parse" [a_st, a_self, (evalBinOp .add a_data (evalBinOp .shl (CVal.int 1) (CVal.int 20))), (evalBinOp .sub a_data_len (evalBinOp .shl (CVal.int 1) (CVal.int 20))), a_final] s_2.2; (((evalBinOp .gt a_data_len (evalBinOp .shl (CVal.int 1) (CVal.int 20)))).truthy = true → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .gt (evalBinOp .sub a_data_len (evalBinOp .shl (CVal.int 1) (CVal.int 20))) (evalBinOp .shl (CVal.int 1) (CVal.int 20)))).truthy = false → (callCFuncRet (c_Modules__elementtree_c_expat_parse_large_L3947_fn (fuel + 2)) [a_st, a_self, a_data, a_data_len, a_final] h = s_3.1)))

theorem c_Modules__elementtree_c_expat_parse_large_L3947_thm : c_Modules__elementtree_c_expat_parse_large_L3947_spec := by unfold c_Modules__elementtree_c_expat_parse_large_L3947_spec c_Modules__elementtree_c_expat_parse_large_L3947_fn; c_wp_loop

/-- Mirror of `Modules/_elementtree.c:3970-3996` (`_elementtree_XMLParser_close_impl`). -/
def c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_fn : CFunc :=
  { name := "_elementtree_XMLParser_close_impl"
    pyFile := "Modules/_elementtree.c"
    lineStart := 3970
    lineEnd := 3996
    params := ["self"]
    body := (.seq (.ifElse (.unop .not (.call "_check_xmlparser" [(.var "self")])) (.ret (.int 0)) .nop) (.seq (.assignLocal "st" (.field (.var "self") "state")) (.seq (.callAssign "res" "expat_parse" [(.var "st"), (.var "self"), (.str ""), (.int 0), (.int 1)]) (.seq (.ifElse (.unop .not (.var "res")) (.ret (.int 0)) .nop) (.ifElse (.call "__cwp_Py_IS_TYPE" [(.field (.var "self") "target"), (.field (.var "st") "TreeBuilder_Type")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.call "treebuilder_done" [(.field (.var "self") "target")]))) (.ifElse (.field (.var "self") "handle_close") (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "res")])) (.ret (.call "PyObject_CallNoArgs" [(.field (.var "self") "handle_close")]))) (.ret (.var "res")))))))) }

def c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; (((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "expat_parse" [(s_1.2.fields o_self "state"), (CVal.ptr o_self), (CVal.str ""), (CVal.int 0), (CVal.int 1)] s_1.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_fn [(CVal.ptr o_self)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "expat_parse" [(s_1.2.fields o_self "state"), (CVal.ptr o_self), (CVal.str ""), (CVal.int 0), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_2.2.fields o_self "target"), (fieldVal s_2.2 (s_1.2.fields o_self "state") "TreeBuilder_Type")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "treebuilder_done" [(s_4.2.fields o_self "target")] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_fn [(CVal.ptr o_self)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "expat_parse" [(s_1.2.fields o_self "state"), (CVal.ptr o_self), (CVal.str ""), (CVal.int 0), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_2.2.fields o_self "target"), (fieldVal s_2.2 (s_1.2.fields o_self "state") "TreeBuilder_Type")] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; let s_5 := defaultCEnv "PyObject_CallNoArgs" [(s_4.2.fields o_self "handle_close")] s_4.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = false → ((s_3.2.fields o_self "handle_close")).truthy = true → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_fn [(CVal.ptr o_self)] h = s_5.1))) ∧
    (let s_1 := defaultCEnv "_check_xmlparser" [(CVal.ptr o_self)] h; let s_2 := defaultCEnv "expat_parse" [(s_1.2.fields o_self "state"), (CVal.ptr o_self), (CVal.str ""), (CVal.int 0), (CVal.int 1)] s_1.2; let s_3 := defaultCEnv "__cwp_Py_IS_TYPE" [(s_2.2.fields o_self "target"), (fieldVal s_2.2 (s_1.2.fields o_self "state") "TreeBuilder_Type")] s_2.2; (((evalUnOp .not s_1.1)).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → (s_3.1).truthy = false → ((s_3.2.fields o_self "handle_close")).truthy = false → (callCFuncRet c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_fn [(CVal.ptr o_self)] h = s_2.1)))

theorem c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_thm : c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_spec := by unfold c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_spec c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:93-103` (`sync_module_capture_exc`). -/
def c_Python_crossinterp_c_sync_module_capture_exc_L93_fn : CFunc :=
  { name := "sync_module_capture_exc"
    pyFile := "Python/crossinterp.c"
    lineStart := 93
    lineEnd := 103
    params := ["tstate", "data"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_PyErr_Occurred" [(.var "tstate")])])) (.seq (.assignLocal "context" (.field (.field (.var "data") "cached") "failed")) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.call "__cwp_Py_NewRef" [(.var "exc")])])) (.seq (.ifElse (.binop .ne (.var "context") (.int 0)) (.exprStmt (.call "PyException_SetContext" [(.var "exc"), (.var "context")])) .nop) (.assignField (.field (.var "data") "cached") "failed" (.var "exc"))))))) }

def c_Python_crossinterp_c_sync_module_capture_exc_L93_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_data : Nat),
    (let s_1 := defaultCEnv "_PyErr_Occurred" [a_tstate] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyErr_SetRaisedException" [a_tstate, s_3.1] s_3.2; let s_5 := defaultCEnv "PyException_SetContext" [s_2.1, (fieldVal s_1.2 (s_1.2.fields o_data "cached") "failed")] s_4.2; (((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_data "cached") "failed") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c_sync_module_capture_exc_L93_fn [a_tstate, (CVal.ptr o_data)] h).fields = ((setFieldVal s_5.2 (s_5.2.fields o_data "cached") "failed" s_2.1)).fields ∧ (callCFuncHeap c_Python_crossinterp_c_sync_module_capture_exc_L93_fn [a_tstate, (CVal.ptr o_data)] h).exc = ((setFieldVal s_5.2 (s_5.2.fields o_data "cached") "failed" s_2.1)).exc))) ∧
    (let s_1 := defaultCEnv "_PyErr_Occurred" [a_tstate] h; let s_2 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] s_1.2; let s_3 := defaultCEnv "__cwp_Py_NewRef" [s_2.1] s_2.2; let s_4 := defaultCEnv "_PyErr_SetRaisedException" [a_tstate, s_3.1] s_3.2; (((evalBinOp .ne (fieldVal s_1.2 (s_1.2.fields o_data "cached") "failed") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c_sync_module_capture_exc_L93_fn [a_tstate, (CVal.ptr o_data)] h).fields = ((setFieldVal s_4.2 (s_4.2.fields o_data "cached") "failed" s_2.1)).fields ∧ (callCFuncHeap c_Python_crossinterp_c_sync_module_capture_exc_L93_fn [a_tstate, (CVal.ptr o_data)] h).exc = ((setFieldVal s_4.2 (s_4.2.fields o_data "cached") "failed" s_2.1)).exc)))

theorem c_Python_crossinterp_c_sync_module_capture_exc_L93_thm : c_Python_crossinterp_c_sync_module_capture_exc_L93_spec := by unfold c_Python_crossinterp_c_sync_module_capture_exc_L93_spec c_Python_crossinterp_c_sync_module_capture_exc_L93_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:208-225` (`apply_isolated_main`). -/
def c_Python_crossinterp_c_apply_isolated_main_L208_fn : CFunc :=
  { name := "apply_isolated_main"
    pyFile := "Python/crossinterp.c"
    lineStart := 208
    lineEnd := 225
    params := ["tstate", "main"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.binop .eq (.field (.field (.var "main") "cached") "loaded") (.int 0)) (.binop .eq (.field (.field (.var "main") "cached") "loaded") (.int 0)))])) (.seq (.ifElse (.binop .ne (.field (.field (.var "main") "cached") "failed") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "main") "cached") "loaded") (.int 0))])) (.seq (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.field (.field (.var "main") "cached") "failed")])) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "main") "cached") "loaded") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "main_mod_matches" [(.field (.field (.var "main") "cached") "module")])])) (.seq (.ifElse (.binop .lt (.call "_PyImport_SetModule" [(.unop .addr (.opaque "_Py_ID:__main__" [])), (.field (.field (.var "main") "cached") "loaded")]) (.int 0)) (.seq (.exprStmt (.call "sync_module_capture_exc" [(.var "tstate"), (.var "main")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))))) }

def c_Python_crossinterp_c_apply_isolated_main_L208_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_main : Nat),
    (((evalBinOp .ne (fieldVal h (h.fields o_main "cached") "failed") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_apply_isolated_main_L208_fn [a_tstate, (CVal.ptr o_main)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (let s_1 := defaultCEnv "main_mod_matches" [(fieldVal h (h.fields o_main "cached") "module")] h; let s_2 := defaultCEnv "_PyImport_SetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:__main__" [])), (fieldVal s_1.2 (s_1.2.fields o_main "cached") "loaded")] s_1.2; (((evalBinOp .ne (fieldVal h (h.fields o_main "cached") "failed") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c_apply_isolated_main_L208_fn [a_tstate, (CVal.ptr o_main)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "main_mod_matches" [(fieldVal h (h.fields o_main "cached") "module")] h; let s_2 := defaultCEnv "_PyImport_SetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:__main__" [])), (fieldVal s_1.2 (s_1.2.fields o_main "cached") "loaded")] s_1.2; (((evalBinOp .ne (fieldVal h (h.fields o_main "cached") "failed") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c_apply_isolated_main_L208_fn [a_tstate, (CVal.ptr o_main)] h = (CVal.int 0))))

theorem c_Python_crossinterp_c_apply_isolated_main_L208_thm : c_Python_crossinterp_c_apply_isolated_main_L208_spec := by unfold c_Python_crossinterp_c_apply_isolated_main_L208_spec c_Python_crossinterp_c_apply_isolated_main_L208_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:228-241` (`restore_main`). -/
def c_Python_crossinterp_c_restore_main_L228_fn : CFunc :=
  { name := "restore_main"
    pyFile := "Python/crossinterp.c"
    lineStart := 228
    lineEnd := 241
    params := ["tstate", "main"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.field (.var "main") "cached") "failed") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "main") "cached") "module") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.field (.var "main") "cached") "loaded") (.int 0))])) (.seq (.callAssign "exc" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "__cwp_assert" [(.call "main_mod_matches" [(.field (.field (.var "main") "cached") "loaded")])])) (.seq (.callAssign "res" "_PyImport_SetModule" [(.unop .addr (.opaque "_Py_ID:__main__" [])), (.field (.field (.var "main") "cached") "module")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.var "res") (.int 0))])) (.seq (.ifElse (.binop .lt (.var "res") (.int 0)) (.exprStmt (.call "PyErr_FormatUnraisable" [(.str "Exception ignored while restoring __main__")])) .nop) (.exprStmt (.call "_PyErr_SetRaisedException" [(.var "tstate"), (.var "exc")])))))))))) }

def c_Python_crossinterp_c_restore_main_L228_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (o_main : Nat),
    (let s_1 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h; let s_2 := defaultCEnv "main_mod_matches" [(fieldVal s_1.2 (s_1.2.fields o_main "cached") "loaded")] s_1.2; let s_3 := defaultCEnv "_PyImport_SetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:__main__" [])), (fieldVal s_2.2 (s_2.2.fields o_main "cached") "module")] s_2.2; let s_4 := defaultCEnv "PyErr_FormatUnraisable" [(CVal.str "Exception ignored while restoring __main__")] s_3.2; let s_5 := defaultCEnv "_PyErr_SetRaisedException" [a_tstate, s_1.1] s_4.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c_restore_main_L228_fn [a_tstate, (CVal.ptr o_main)] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_crossinterp_c_restore_main_L228_fn [a_tstate, (CVal.ptr o_main)] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "_PyErr_GetRaisedException" [a_tstate] h; let s_2 := defaultCEnv "main_mod_matches" [(fieldVal s_1.2 (s_1.2.fields o_main "cached") "loaded")] s_1.2; let s_3 := defaultCEnv "_PyImport_SetModule" [(evalUnOp .addr (CVal.opaque "_Py_ID:__main__" [])), (fieldVal s_2.2 (s_2.2.fields o_main "cached") "module")] s_2.2; let s_4 := defaultCEnv "_PyErr_SetRaisedException" [a_tstate, s_1.1] s_3.2; (((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c_restore_main_L228_fn [a_tstate, (CVal.ptr o_main)] h).fields = (s_4.2).fields ∧ (callCFuncHeap c_Python_crossinterp_c_restore_main_L228_fn [a_tstate, (CVal.ptr o_main)] h).exc = (s_4.2).exc)))

theorem c_Python_crossinterp_c_restore_main_L228_thm : c_Python_crossinterp_c_restore_main_L228_spec := by unfold c_Python_crossinterp_c_restore_main_L228_spec c_Python_crossinterp_c_restore_main_L228_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:355-376` (`_PyXIData_Init`). -/
def c_Python_crossinterp_c__PyXIData_Init_L355_fn : CFunc :=
  { name := "_PyXIData_Init"
    pyFile := "Python/crossinterp.c"
    lineStart := 355
    lineEnd := 376
    params := ["xidata", "interp", "shared", "obj", "new_object"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "xidata") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "new_object") (.int 0))])) (.seq (.exprStmt (.call "_xidata_init" [(.var "xidata")])) (.seq (.assignField (.var "xidata") "data" (.var "shared")) (.seq (.ifElse (.binop .ne (.var "obj") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "interp") (.int 0))])) (.assignField (.var "xidata") "obj" (.call "__cwp_Py_NewRef" [(.var "obj")]))) .nop) (.seq (.assignField (.var "xidata") "interpid" (.ite (.binop .ne (.var "interp") (.int 0)) (.call "PyInterpreterState_GetID" [(.var "interp")]) (.unop .neg (.int 1)))) (.assignField (.var "xidata") "new_object" (.var "new_object")))))))) }

def c_Python_crossinterp_c__PyXIData_Init_L355_spec : Prop :=
  ∀ (h : CHeap) (o_xidata : Nat) (a_interp : CVal) (a_shared : CVal) (o_obj : Nat) (a_new_object : CVal),
    (let s_1 := defaultCEnv "_xidata_init" [(CVal.ptr o_xidata)] h; let s_2 := defaultCEnv "PyInterpreterState_GetID" [a_interp] (((s_1.2.setField o_xidata "data" a_shared).incRef o_obj).setField o_xidata "obj" (CVal.ptr o_obj)); (((evalBinOp .ne (CVal.ptr o_obj) (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__PyXIData_Init_L355_fn [(CVal.ptr o_xidata), a_interp, a_shared, (CVal.ptr o_obj), a_new_object] h).fields = ((((if ((evalBinOp .ne a_interp (CVal.int 0))).truthy then (s_2.1, s_2.2) else ((evalUnOp .neg (CVal.int 1)), (((s_1.2.setField o_xidata "data" a_shared).incRef o_obj).setField o_xidata "obj" (CVal.ptr o_obj)))).2.setField o_xidata "interpid" (if ((evalBinOp .ne a_interp (CVal.int 0))).truthy then (s_2.1, s_2.2) else ((evalUnOp .neg (CVal.int 1)), (((s_1.2.setField o_xidata "data" a_shared).incRef o_obj).setField o_xidata "obj" (CVal.ptr o_obj)))).1).setField o_xidata "new_object" a_new_object)).fields ∧ (callCFuncHeap c_Python_crossinterp_c__PyXIData_Init_L355_fn [(CVal.ptr o_xidata), a_interp, a_shared, (CVal.ptr o_obj), a_new_object] h).exc = ((((if ((evalBinOp .ne a_interp (CVal.int 0))).truthy then (s_2.1, s_2.2) else ((evalUnOp .neg (CVal.int 1)), (((s_1.2.setField o_xidata "data" a_shared).incRef o_obj).setField o_xidata "obj" (CVal.ptr o_obj)))).2.setField o_xidata "interpid" (if ((evalBinOp .ne a_interp (CVal.int 0))).truthy then (s_2.1, s_2.2) else ((evalUnOp .neg (CVal.int 1)), (((s_1.2.setField o_xidata "data" a_shared).incRef o_obj).setField o_xidata "obj" (CVal.ptr o_obj)))).1).setField o_xidata "new_object" a_new_object)).exc))) ∧
    (let s_1 := defaultCEnv "_xidata_init" [(CVal.ptr o_xidata)] h; let s_2 := defaultCEnv "PyInterpreterState_GetID" [a_interp] (s_1.2.setField o_xidata "data" a_shared); (((evalBinOp .ne (CVal.ptr o_obj) (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__PyXIData_Init_L355_fn [(CVal.ptr o_xidata), a_interp, a_shared, (CVal.ptr o_obj), a_new_object] h).fields = ((((if ((evalBinOp .ne a_interp (CVal.int 0))).truthy then (s_2.1, s_2.2) else ((evalUnOp .neg (CVal.int 1)), (s_1.2.setField o_xidata "data" a_shared))).2.setField o_xidata "interpid" (if ((evalBinOp .ne a_interp (CVal.int 0))).truthy then (s_2.1, s_2.2) else ((evalUnOp .neg (CVal.int 1)), (s_1.2.setField o_xidata "data" a_shared))).1).setField o_xidata "new_object" a_new_object)).fields ∧ (callCFuncHeap c_Python_crossinterp_c__PyXIData_Init_L355_fn [(CVal.ptr o_xidata), a_interp, a_shared, (CVal.ptr o_obj), a_new_object] h).exc = ((((if ((evalBinOp .ne a_interp (CVal.int 0))).truthy then (s_2.1, s_2.2) else ((evalUnOp .neg (CVal.int 1)), (s_1.2.setField o_xidata "data" a_shared))).2.setField o_xidata "interpid" (if ((evalBinOp .ne a_interp (CVal.int 0))).truthy then (s_2.1, s_2.2) else ((evalUnOp .neg (CVal.int 1)), (s_1.2.setField o_xidata "data" a_shared))).1).setField o_xidata "new_object" a_new_object)).exc)))

theorem c_Python_crossinterp_c__PyXIData_Init_L355_thm : c_Python_crossinterp_c__PyXIData_Init_L355_spec := by unfold c_Python_crossinterp_c__PyXIData_Init_L355_spec c_Python_crossinterp_c__PyXIData_Init_L355_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:431-445` (`_PyObject_CheckXIData`). -/
def c_Python_crossinterp_c__PyObject_CheckXIData_L431_fn : CFunc :=
  { name := "_PyObject_CheckXIData"
    pyFile := "Python/crossinterp.c"
    lineStart := 431
    lineEnd := 445
    params := ["tstate", "obj"]
    body := (.seq (.ifElse (.binop .lt (.call "get_lookup_context" [(.var "tstate"), (.unop .addr (.var "ctx"))]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.callAssign "getdata" "lookup_getdata" [(.unop .addr (.var "ctx")), (.var "obj")]) (.seq (.ifElse (.binop .and (.binop .eq (.field (.var "getdata") "basic") (.int 0)) (.binop .eq (.field (.var "getdata") "fallback") (.int 0))) (.seq (.ifElse (.unop .not (.call "_PyErr_Occurred" [(.var "tstate")])) (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.var "obj"), (.int 0), (.int 0)])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0))))) }

def c_Python_crossinterp_c__PyObject_CheckXIData_L431_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_obj : CVal),
    (let s_1 := defaultCEnv "get_lookup_context" [a_tstate, (evalUnOp .addr CVal.null)] h; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyObject_CheckXIData_L431_fn [a_tstate, a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_lookup_context" [a_tstate, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "lookup_getdata" [(evalUnOp .addr CVal.null), a_obj] s_1.2; let s_3 := defaultCEnv "_PyErr_Occurred" [a_tstate] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "basic") (CVal.int 0)) (evalBinOp .eq (fieldVal s_2.2 s_2.1 "fallback") (CVal.int 0)))).truthy = true → ((evalUnOp .not s_3.1)).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyObject_CheckXIData_L431_fn [a_tstate, a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_lookup_context" [a_tstate, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "lookup_getdata" [(evalUnOp .addr CVal.null), a_obj] s_1.2; let s_3 := defaultCEnv "_PyErr_Occurred" [a_tstate] s_2.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "basic") (CVal.int 0)) (evalBinOp .eq (fieldVal s_2.2 s_2.1 "fallback") (CVal.int 0)))).truthy = true → ((evalUnOp .not s_3.1)).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyObject_CheckXIData_L431_fn [a_tstate, a_obj] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "get_lookup_context" [a_tstate, (evalUnOp .addr CVal.null)] h; let s_2 := defaultCEnv "lookup_getdata" [(evalUnOp .addr CVal.null), a_obj] s_1.2; (((evalBinOp .lt s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .and (evalBinOp .eq (fieldVal s_2.2 s_2.1 "basic") (CVal.int 0)) (evalBinOp .eq (fieldVal s_2.2 s_2.1 "fallback") (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyObject_CheckXIData_L431_fn [a_tstate, a_obj] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__PyObject_CheckXIData_L431_thm : c_Python_crossinterp_c__PyObject_CheckXIData_L431_spec := by unfold c_Python_crossinterp_c__PyObject_CheckXIData_L431_spec c_Python_crossinterp_c__PyObject_CheckXIData_L431_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:771-802` (`_PyPickle_LoadFromXIData`). -/
def c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_fn : CFunc :=
  { name := "_PyPickle_LoadFromXIData"
    pyFile := "Python/crossinterp.c"
    lineStart := 771
    lineEnd := 802
    params := ["xidata"]
    body := (.seq (.callAssign "tstate" "_PyThreadState_GET" []) (.seq (.assignLocal "shared" (.field (.var "xidata") "data")) (.seq (.callAssign "pickled" "PyMemoryView_FromMemory" [(.field (.field (.var "shared") "pickled") "bytes"), (.field (.field (.var "shared") "pickled") "len"), (.int 256)]) (.seq (.ifElse (.binop .eq (.var "pickled") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "ctx" (.opaque "init_list" [(.var "tstate"), (.opaque "init_list" [(.field (.field (.field (.var "shared") "ctx") "mainfile") "utf8"), (.opaque "ImplicitValueInitExpr" []), (.opaque "ImplicitValueInitExpr" [])])])) (.seq (.callAssign "obj" "_PyPickle_Loads" [(.unop .addr (.var "ctx")), (.var "pickled")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "pickled")])) (.seq (.exprStmt (.call "_unpickle_context_clear" [(.unop .addr (.var "ctx"))])) (.seq (.ifElse (.binop .eq (.var "obj") (.int 0)) (.seq (.callAssign "cause" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cause") (.int 0))])) (.seq (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.int 0), (.str "object could not be unpickled"), (.var "cause")])) (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cause")]))))) .nop) (.ret (.var "obj"))))))))))) }

def c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_spec : Prop :=
  ∀ (h : CHeap) (o_xidata : Nat),
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyMemoryView_FromMemory" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_xidata "data") "pickled") "bytes"), (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_xidata "data") "pickled") "len"), (CVal.int 256)] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_fn [(CVal.ptr o_xidata)] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyMemoryView_FromMemory" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_xidata "data") "pickled") "bytes"), (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_xidata "data") "pickled") "len"), (CVal.int 256)] s_1.2; let s_3 := defaultCEnv "_PyPickle_Loads" [(evalUnOp .addr (CVal.opaque "init_list" [s_1.1, (CVal.opaque "init_list" [(fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 (s_1.2.fields o_xidata "data") "ctx") "mainfile") "utf8"), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])])), s_2.1] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_fn [(CVal.ptr o_xidata)] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "_PyThreadState_GET" [] h; let s_2 := defaultCEnv "PyMemoryView_FromMemory" [(fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_xidata "data") "pickled") "bytes"), (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_xidata "data") "pickled") "len"), (CVal.int 256)] s_1.2; let s_3 := defaultCEnv "_PyPickle_Loads" [(evalUnOp .addr (CVal.opaque "init_list" [s_1.1, (CVal.opaque "init_list" [(fieldVal s_2.2 (fieldVal s_2.2 (fieldVal s_2.2 (s_1.2.fields o_xidata "data") "ctx") "mainfile") "utf8"), (CVal.opaque "ImplicitValueInitExpr" []), (CVal.opaque "ImplicitValueInitExpr" [])])])), s_2.1] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_fn [(CVal.ptr o_xidata)] h = s_3.1)))

theorem c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_thm : c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_spec := by unfold c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_spec c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:806-842` (`_PyPickle_GetXIData`). -/
def c_Python_crossinterp_c__PyPickle_GetXIData_L806_fn : CFunc :=
  { name := "_PyPickle_GetXIData"
    pyFile := "Python/crossinterp.c"
    lineStart := 806
    lineEnd := 842
    params := ["tstate", "obj", "xidata"]
    body := (.seq (.assignLocal "ctx" (.opaque "init_list" [(.var "tstate")])) (.seq (.callAssign "bytes" "_PyPickle_Dumps" [(.unop .addr (.var "ctx")), (.var "obj")]) (.seq (.ifElse (.binop .eq (.var "bytes") (.int 0)) (.seq (.callAssign "cause" "_PyErr_GetRaisedException" [(.var "tstate")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "cause") (.int 0))])) (.seq (.exprStmt (.call "_set_xid_lookup_failure" [(.var "tstate"), (.int 0), (.str "object could not be pickled"), (.var "cause")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "cause")])) (.ret (.unop .neg (.int 1))))))) .nop) (.seq (.assignLocal "size" (.opaque "sizeof_struct__shared_pickle_data" [])) (.seq (.callAssign "shared" "_PyBytes_GetXIDataWrapped" [(.var "tstate"), (.var "bytes"), (.var "size"), (.var "_PyPickle_LoadFromXIData"), (.var "xidata")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "bytes")])) (.seq (.ifElse (.binop .eq (.var "shared") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .lt (.call "_set_pickle_xid_context" [(.var "tstate"), (.unop .addr (.field (.var "shared") "ctx"))]) (.int 0)) (.seq (.exprStmt (.call "_xidata_clear" [(.var "xidata")])) (.ret (.unop .neg (.int 1)))) .nop) (.ret (.int 0)))))))))) }

def c_Python_crossinterp_c__PyPickle_GetXIData_L806_spec : Prop :=
  ∀ (h : CHeap) (a_tstate : CVal) (a_obj : CVal) (a_xidata : CVal),
    (let s_1 := defaultCEnv "_PyPickle_Dumps" [(evalUnOp .addr (CVal.opaque "init_list" [a_tstate])), a_obj] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyPickle_GetXIData_L806_fn [a_tstate, a_obj, a_xidata] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyPickle_Dumps" [(evalUnOp .addr (CVal.opaque "init_list" [a_tstate])), a_obj] h; let s_2 := defaultCEnv "_PyBytes_GetXIDataWrapped" [a_tstate, s_1.1, (CVal.opaque "sizeof_struct__shared_pickle_data" []), CVal.null, a_xidata] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyPickle_GetXIData_L806_fn [a_tstate, a_obj, a_xidata] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyPickle_Dumps" [(evalUnOp .addr (CVal.opaque "init_list" [a_tstate])), a_obj] h; let s_2 := defaultCEnv "_PyBytes_GetXIDataWrapped" [a_tstate, s_1.1, (CVal.opaque "sizeof_struct__shared_pickle_data" []), CVal.null, a_xidata] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "_set_pickle_xid_context" [a_tstate, (evalUnOp .addr (fieldVal s_3.2 s_2.1 "ctx"))] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__PyPickle_GetXIData_L806_fn [a_tstate, a_obj, a_xidata] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyPickle_Dumps" [(evalUnOp .addr (CVal.opaque "init_list" [a_tstate])), a_obj] h; let s_2 := defaultCEnv "_PyBytes_GetXIDataWrapped" [a_tstate, s_1.1, (CVal.opaque "sizeof_struct__shared_pickle_data" []), CVal.null, a_xidata] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "_set_pickle_xid_context" [a_tstate, (evalUnOp .addr (fieldVal s_3.2 s_2.1 "ctx"))] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__PyPickle_GetXIData_L806_fn [a_tstate, a_obj, a_xidata] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__PyPickle_GetXIData_L806_thm : c_Python_crossinterp_c__PyPickle_GetXIData_L806_spec := by unfold c_Python_crossinterp_c__PyPickle_GetXIData_L806_spec c_Python_crossinterp_c__PyPickle_GetXIData_L806_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:1035-1069` (`_xidata_release`). -/
def c_Python_crossinterp_c__xidata_release_L1035_fn : CFunc :=
  { name := "_xidata_release"
    pyFile := "Python/crossinterp.c"
    lineStart := 1035
    lineEnd := 1069
    params := ["xidata", "rawfree"]
    body := (.seq (.ifElse (.binop .and (.binop .or (.binop .eq (.field (.var "xidata") "data") (.int 0)) (.binop .eq (.field (.var "xidata") "free") (.int 0))) (.binop .eq (.field (.var "xidata") "obj") (.int 0))) (.seq (.ifElse (.var "rawfree") (.exprStmt (.call "PyMem_RawFree" [(.var "xidata")])) (.assignField (.var "xidata") "data" (.int 0))) (.ret (.int 0))) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_LookUpID" [(.field (.var "xidata") "interpid")]) (.seq (.ifElse (.binop .eq (.var "interp") (.int 0)) (.seq (.exprStmt (.call "__cwp_assert" [(.call "PyErr_Occurred" [])])) (.seq (.ifElse (.var "rawfree") (.exprStmt (.call "PyMem_RawFree" [(.var "xidata")])) .nop) (.ret (.unop .neg (.int 1))))) .nop) (.ifElse (.var "rawfree") (.ret (.call "_Py_CallInInterpreterAndRawFree" [(.var "interp"), (.var "_call_clear_xidata"), (.var "xidata")])) (.ret (.call "_Py_CallInInterpreter" [(.var "interp"), (.var "_call_clear_xidata"), (.var "xidata")])))))) }

def c_Python_crossinterp_c__xidata_release_L1035_spec : Prop :=
  ∀ (h : CHeap) (o_xidata : Nat) (a_rawfree : CVal),
    (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (h.fields o_xidata "data") (CVal.int 0)) (evalBinOp .eq (h.fields o_xidata "free") (CVal.int 0))) (evalBinOp .eq (h.fields o_xidata "obj") (CVal.int 0)))).truthy = true → (a_rawfree).truthy = true → (callCFuncRet c_Python_crossinterp_c__xidata_release_L1035_fn [(CVal.ptr o_xidata), a_rawfree] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (h.fields o_xidata "data") (CVal.int 0)) (evalBinOp .eq (h.fields o_xidata "free") (CVal.int 0))) (evalBinOp .eq (h.fields o_xidata "obj") (CVal.int 0)))).truthy = true → (a_rawfree).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__xidata_release_L1035_fn [(CVal.ptr o_xidata), a_rawfree] h).fields o_xidata "data" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "data" → (callCFuncHeap c_Python_crossinterp_c__xidata_release_L1035_fn [(CVal.ptr o_xidata), a_rawfree] h).fields o_xidata f' = h.fields o_xidata f') ∧ callCFuncRet c_Python_crossinterp_c__xidata_release_L1035_fn [(CVal.ptr o_xidata), a_rawfree] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_LookUpID" [(h.fields o_xidata "interpid")] h; (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (h.fields o_xidata "data") (CVal.int 0)) (evalBinOp .eq (h.fields o_xidata "free") (CVal.int 0))) (evalBinOp .eq (h.fields o_xidata "obj") (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (a_rawfree).truthy = true → (callCFuncRet c_Python_crossinterp_c__xidata_release_L1035_fn [(CVal.ptr o_xidata), a_rawfree] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_LookUpID" [(h.fields o_xidata "interpid")] h; (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (h.fields o_xidata "data") (CVal.int 0)) (evalBinOp .eq (h.fields o_xidata "free") (CVal.int 0))) (evalBinOp .eq (h.fields o_xidata "obj") (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (a_rawfree).truthy = false → (callCFuncRet c_Python_crossinterp_c__xidata_release_L1035_fn [(CVal.ptr o_xidata), a_rawfree] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_LookUpID" [(h.fields o_xidata "interpid")] h; let s_2 := defaultCEnv "_Py_CallInInterpreterAndRawFree" [s_1.1, CVal.null, (CVal.ptr o_xidata)] s_1.2; (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (h.fields o_xidata "data") (CVal.int 0)) (evalBinOp .eq (h.fields o_xidata "free") (CVal.int 0))) (evalBinOp .eq (h.fields o_xidata "obj") (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (a_rawfree).truthy = true → (callCFuncRet c_Python_crossinterp_c__xidata_release_L1035_fn [(CVal.ptr o_xidata), a_rawfree] h = s_2.1))) ∧
    (let s_1 := defaultCEnv "_PyInterpreterState_LookUpID" [(h.fields o_xidata "interpid")] h; let s_2 := defaultCEnv "_Py_CallInInterpreter" [s_1.1, CVal.null, (CVal.ptr o_xidata)] s_1.2; (((evalBinOp .and (evalBinOp .or (evalBinOp .eq (h.fields o_xidata "data") (CVal.int 0)) (evalBinOp .eq (h.fields o_xidata "free") (CVal.int 0))) (evalBinOp .eq (h.fields o_xidata "obj") (CVal.int 0)))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (a_rawfree).truthy = false → (callCFuncRet c_Python_crossinterp_c__xidata_release_L1035_fn [(CVal.ptr o_xidata), a_rawfree] h = s_2.1)))

theorem c_Python_crossinterp_c__xidata_release_L1035_thm : c_Python_crossinterp_c__xidata_release_L1035_spec := by unfold c_Python_crossinterp_c__xidata_release_L1035_spec c_Python_crossinterp_c__xidata_release_L1035_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:1089-1112` (`_copy_string_obj_raw`). -/
def c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn : CFunc :=
  { name := "_copy_string_obj_raw"
    pyFile := "Python/crossinterp.c"
    lineStart := 1089
    lineEnd := 1112
    params := ["strobj", "p_size"]
    body := (.seq (.assignLocal "size" (.unop .neg (.int 1))) (.seq (.callAssign "str" "PyUnicode_AsUTF8AndSize" [(.var "strobj"), (.unop .addr (.var "size"))]) (.seq (.ifElse (.binop .eq (.var "str") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.var "size") (.call "strlen" [(.var "str")])) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "found embedded NULL character")])) (.ret (.int 0))) .nop) (.seq (.callAssign "copied" "PyMem_RawMalloc" [(.binop .add (.var "size") (.int 1))]) (.seq (.ifElse (.binop .eq (.var "copied") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "strcpy" [(.var "copied"), (.var "str")])) (.seq (.ifElse (.binop .ne (.var "p_size") (.int 0)) (.exprStmt (.var "size")) .nop) (.ret (.var "copied")))))))))) }

def c_Python_crossinterp_c__copy_string_obj_raw_L1089_spec : Prop :=
  ∀ (h : CHeap) (a_strobj : CVal) (a_p_size : CVal),
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_strobj, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn [a_strobj, a_p_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_strobj, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; let s_2 := defaultCEnv "strlen" [s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn [a_strobj, a_p_size] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn [a_strobj, a_p_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_strobj, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; let s_2 := defaultCEnv "strlen" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .add (evalUnOp .neg (CVal.int 1)) (CVal.int 1))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn [a_strobj, a_p_size] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn [a_strobj, a_p_size] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_strobj, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; let s_2 := defaultCEnv "strlen" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .add (evalUnOp .neg (CVal.int 1)) (CVal.int 1))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_p_size (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn [a_strobj, a_p_size] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_AsUTF8AndSize" [a_strobj, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] h; let s_2 := defaultCEnv "strlen" [s_1.1] s_1.2; let s_3 := defaultCEnv "PyMem_RawMalloc" [(evalBinOp .add (evalUnOp .neg (CVal.int 1)) (CVal.int 1))] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (evalUnOp .neg (CVal.int 1)) s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne a_p_size (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn [a_strobj, a_p_size] h = s_3.1)))

theorem c_Python_crossinterp_c__copy_string_obj_raw_L1089_thm : c_Python_crossinterp_c__copy_string_obj_raw_L1089_spec := by unfold c_Python_crossinterp_c__copy_string_obj_raw_L1089_spec c_Python_crossinterp_c__copy_string_obj_raw_L1089_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:1175-1200` (`_format_TracebackException`). -/
def c_Python_crossinterp_c__format_TracebackException_L1175_fn : CFunc :=
  { name := "_format_TracebackException"
    pyFile := "Python/crossinterp.c"
    lineStart := 1175
    lineEnd := 1200
    params := ["tbexc"]
    body := (.seq (.callAssign "lines" "PyObject_CallMethod" [(.var "tbexc"), (.str "format"), (.int 0)]) (.seq (.ifElse (.binop .eq (.var "lines") (.int 0)) (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])) (.int 0))])) (.seq (.callAssign "formatted_obj" "PyUnicode_Join" [(.unop .addr (.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), (.var "lines")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "lines")])) (.seq (.ifElse (.binop .eq (.var "formatted_obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "size" (.unop .neg (.int 1))) (.seq (.callAssign "formatted" "_copy_string_obj_raw" [(.var "formatted_obj"), (.unop .addr (.var "size"))]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "formatted_obj")])) (.seq (.ifElse (.binop .or (.binop .eq (.var "formatted") (.int 0)) (.binop .eq (.var "size") (.int 0))) (.ret (.var "formatted")) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "formatted") (.var "size")) (.int 0))])) (.seq (.ifElse (.binop .eq (.index (.var "formatted") (.binop .sub (.var "size") (.int 1))) (.int 10)) (.assignIndex (.var "formatted") (.binop .sub (.var "size") (.int 1)) (.int 0)) .nop) (.ret (.var "formatted")))))))))))))) }

def c_Python_crossinterp_c__format_TracebackException_L1175_spec : Prop :=
  ∀ (h : CHeap) (a_tbexc : CVal),
    (let s_1 := defaultCEnv "PyObject_CallMethod" [a_tbexc, (CVal.str "format"), (CVal.int 0)] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__format_TracebackException_L1175_fn [a_tbexc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethod" [a_tbexc, (CVal.str "format"), (CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicode_Join" [(evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), s_1.1] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__format_TracebackException_L1175_fn [a_tbexc] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethod" [a_tbexc, (CVal.str "format"), (CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicode_Join" [(evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "_copy_string_obj_raw" [s_2.1, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] s_3.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_4.1 (CVal.int 0)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) (CVal.int 0)))).truthy = true → (callCFuncRet c_Python_crossinterp_c__format_TracebackException_L1175_fn [a_tbexc] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethod" [a_tbexc, (CVal.str "format"), (CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicode_Join" [(evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "_copy_string_obj_raw" [s_2.1, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_4.1 (CVal.int 0)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) (CVal.int 0)))).truthy = false → ((evalBinOp .eq (indexVal s_5.2 s_4.1 (evalBinOp .sub (evalUnOp .neg (CVal.int 1)) (CVal.int 1))) (CVal.int 10))).truthy = true → (callCFuncRet c_Python_crossinterp_c__format_TracebackException_L1175_fn [a_tbexc] h = s_4.1))) ∧
    (let s_1 := defaultCEnv "PyObject_CallMethod" [a_tbexc, (CVal.str "format"), (CVal.int 0)] h; let s_2 := defaultCEnv "PyUnicode_Join" [(evalUnOp .addr (CVal.opaque "_PyRuntime:static_objects.singletons.strings.literals._py_empty" [])), s_1.1] s_1.2; let s_3 := defaultCEnv "__cwp_Py_DECREF" [s_1.1] s_2.2; let s_4 := defaultCEnv "_copy_string_obj_raw" [s_2.1, (evalUnOp .addr (evalUnOp .neg (CVal.int 1)))] s_3.2; let s_5 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_4.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → ((evalBinOp .or (evalBinOp .eq s_4.1 (CVal.int 0)) (evalBinOp .eq (evalUnOp .neg (CVal.int 1)) (CVal.int 0)))).truthy = false → ((evalBinOp .eq (indexVal s_5.2 s_4.1 (evalBinOp .sub (evalUnOp .neg (CVal.int 1)) (CVal.int 1))) (CVal.int 10))).truthy = false → (callCFuncRet c_Python_crossinterp_c__format_TracebackException_L1175_fn [a_tbexc] h = s_4.1)))

theorem c_Python_crossinterp_c__format_TracebackException_L1175_thm : c_Python_crossinterp_c__format_TracebackException_L1175_spec := by unfold c_Python_crossinterp_c__format_TracebackException_L1175_spec c_Python_crossinterp_c__format_TracebackException_L1175_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2191-2212` (`_sharednsitem_apply`). -/
def c_Python_crossinterp_c__sharednsitem_apply_L2191_fn : CFunc :=
  { name := "_sharednsitem_apply"
    pyFile := "Python/crossinterp.c"
    lineStart := 2191
    lineEnd := 2212
    params := ["item", "ns", "dflt"]
    body := (.seq (.callAssign "name" "PyUnicode_FromString" [(.field (.var "item") "name")]) (.seq (.ifElse (.binop .eq (.var "name") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.field (.var "item") "xidata") (.int 0)) (.seq (.callAssign "value" "_PyXIData_NewObject" [(.field (.var "item") "xidata")]) (.ifElse (.binop .eq (.var "value") (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.ret (.unop .neg (.int 1)))) .nop)) (.callAssign "value" "__cwp_Py_NewRef" [(.var "dflt")])) (.seq (.callAssign "res" "PyDict_SetItem" [(.var "ns"), (.var "name"), (.var "value")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "name")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "value")])) (.ret (.var "res")))))))) }

def c_Python_crossinterp_c__sharednsitem_apply_L2191_spec : Prop :=
  ∀ (h : CHeap) (o_item : Nat) (a_ns : CVal) (a_dflt : CVal),
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(h.fields o_item "name")] h; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharednsitem_apply_L2191_fn [(CVal.ptr o_item), a_ns, a_dflt] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(h.fields o_item "name")] h; let s_2 := defaultCEnv "_PyXIData_NewObject" [(s_1.2.fields o_item "xidata")] s_1.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_item "xidata") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharednsitem_apply_L2191_fn [(CVal.ptr o_item), a_ns, a_dflt] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(h.fields o_item "name")] h; let s_2 := defaultCEnv "_PyXIData_NewObject" [(s_1.2.fields o_item "xidata")] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_ns, s_1.1, s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_item "xidata") (CVal.int 0))).truthy = true → ((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__sharednsitem_apply_L2191_fn [(CVal.ptr o_item), a_ns, a_dflt] h = s_3.1))) ∧
    (let s_1 := defaultCEnv "PyUnicode_FromString" [(h.fields o_item "name")] h; let s_2 := defaultCEnv "__cwp_Py_NewRef" [a_dflt] s_1.2; let s_3 := defaultCEnv "PyDict_SetItem" [a_ns, s_1.1, s_2.1] s_2.2; (((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (s_1.2.fields o_item "xidata") (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__sharednsitem_apply_L2191_fn [(CVal.ptr o_item), a_ns, a_dflt] h = s_3.1)))

theorem c_Python_crossinterp_c__sharednsitem_apply_L2191_thm : c_Python_crossinterp_c__sharednsitem_apply_L2191_spec := by unfold c_Python_crossinterp_c__sharednsitem_apply_L2191_spec c_Python_crossinterp_c__sharednsitem_apply_L2191_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2224-2242` (`_sharedns_check_counts`). -/
def c_Python_crossinterp_c__sharedns_check_counts_L2224_fn : CFunc :=
  { name := "_sharedns_check_counts"
    pyFile := "Python/crossinterp.c"
    lineStart := 2224
    lineEnd := 2242
    params := ["ns"]
    body := (.seq (.ifElse (.binop .le (.field (.var "ns") "maxitems") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.field (.var "ns") "numnames") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .gt (.field (.var "ns") "numnames") (.field (.var "ns") "maxitems")) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .lt (.field (.var "ns") "numvalues") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .gt (.field (.var "ns") "numvalues") (.field (.var "ns") "numnames")) (.ret (.int 0)) .nop) (.ret (.int 1))))))) }

def c_Python_crossinterp_c__sharedns_check_counts_L2224_spec : Prop :=
  ∀ (h : CHeap) (o_ns : Nat),
    (((evalBinOp .le (h.fields o_ns "maxitems") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharedns_check_counts_L2224_fn [(CVal.ptr o_ns)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_ns "maxitems") (CVal.int 0))).truthy = false → ((evalBinOp .lt (h.fields o_ns "numnames") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharedns_check_counts_L2224_fn [(CVal.ptr o_ns)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_ns "maxitems") (CVal.int 0))).truthy = false → ((evalBinOp .lt (h.fields o_ns "numnames") (CVal.int 0))).truthy = false → ((evalBinOp .gt (h.fields o_ns "numnames") (h.fields o_ns "maxitems"))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharedns_check_counts_L2224_fn [(CVal.ptr o_ns)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_ns "maxitems") (CVal.int 0))).truthy = false → ((evalBinOp .lt (h.fields o_ns "numnames") (CVal.int 0))).truthy = false → ((evalBinOp .gt (h.fields o_ns "numnames") (h.fields o_ns "maxitems"))).truthy = false → ((evalBinOp .lt (h.fields o_ns "numvalues") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharedns_check_counts_L2224_fn [(CVal.ptr o_ns)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_ns "maxitems") (CVal.int 0))).truthy = false → ((evalBinOp .lt (h.fields o_ns "numnames") (CVal.int 0))).truthy = false → ((evalBinOp .gt (h.fields o_ns "numnames") (h.fields o_ns "maxitems"))).truthy = false → ((evalBinOp .lt (h.fields o_ns "numvalues") (CVal.int 0))).truthy = false → ((evalBinOp .gt (h.fields o_ns "numvalues") (h.fields o_ns "numnames"))).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharedns_check_counts_L2224_fn [(CVal.ptr o_ns)] h = (CVal.int 0))) ∧
    (((evalBinOp .le (h.fields o_ns "maxitems") (CVal.int 0))).truthy = false → ((evalBinOp .lt (h.fields o_ns "numnames") (CVal.int 0))).truthy = false → ((evalBinOp .gt (h.fields o_ns "numnames") (h.fields o_ns "maxitems"))).truthy = false → ((evalBinOp .lt (h.fields o_ns "numvalues") (CVal.int 0))).truthy = false → ((evalBinOp .gt (h.fields o_ns "numvalues") (h.fields o_ns "numnames"))).truthy = false → (callCFuncRet c_Python_crossinterp_c__sharedns_check_counts_L2224_fn [(CVal.ptr o_ns)] h = (CVal.int 1)))

theorem c_Python_crossinterp_c__sharedns_check_counts_L2224_thm : c_Python_crossinterp_c__sharedns_check_counts_L2224_spec := by unfold c_Python_crossinterp_c__sharedns_check_counts_L2224_spec c_Python_crossinterp_c__sharedns_check_counts_L2224_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2300-2333` (`_sharedns_alloc`). -/
def c_Python_crossinterp_c__sharedns_alloc_L2300_fn : CFunc :=
  { name := "_sharedns_alloc"
    pyFile := "Python/crossinterp.c"
    lineStart := 2300
    lineEnd := 2333
    params := ["maxitems"]
    body := (.seq (.ifElse (.binop .lt (.var "maxitems") (.int 0)) (.seq (.ifElse (.unop .not (.call "PyErr_Occurred" [])) (.exprStmt (.call "_PyErr_BadInternalCall" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Python/crossinterp.c"), (.int 2304)])) .nop) (.ret (.int 0))) (.ifElse (.binop .eq (.var "maxitems") (.int 0)) (.seq (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_ValueError"), (.str "empty namespaces not allowed")])) (.ret (.int 0))) .nop)) (.seq (.assignLocal "fixedsize" (.binop .sub (.opaque "sizeof__PyXI_namespace" []) (.opaque "sizeof__PyXI_namespace_item" []))) (.seq (.ifElse (.binop .gt (.var "maxitems") (.binop .div (.binop .sub (.int 9223372036854775807) (.var "fixedsize")) (.opaque "sizeof__PyXI_namespace_item" []))) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignLocal "size" (.binop .add (.var "fixedsize") (.binop .mul (.opaque "sizeof__PyXI_namespace_item" []) (.var "maxitems")))) (.seq (.callAssign "ns" "PyMem_RawCalloc" [(.var "size"), (.int 1)]) (.seq (.ifElse (.binop .eq (.var "ns") (.int 0)) (.seq (.exprStmt (.call "PyErr_NoMemory" [])) (.ret (.int 0))) .nop) (.seq (.assignField (.var "ns") "maxitems" (.var "maxitems")) (.seq (.exprStmt (.call "__cwp_assert" [(.call "_sharedns_check_consistency" [(.var "ns")])])) (.ret (.var "ns")))))))))) }

def c_Python_crossinterp_c__sharedns_alloc_L2300_spec : Prop :=
  ∀ (h : CHeap) (a_maxitems : CVal),
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; (((evalBinOp .lt a_maxitems (CVal.int 0))).truthy = true → ((evalUnOp .not s_1.1)).truthy = true → (callCFuncRet c_Python_crossinterp_c__sharedns_alloc_L2300_fn [a_maxitems] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyErr_Occurred" [] h; (((evalBinOp .lt a_maxitems (CVal.int 0))).truthy = true → ((evalUnOp .not s_1.1)).truthy = false → (callCFuncRet c_Python_crossinterp_c__sharedns_alloc_L2300_fn [a_maxitems] h = (CVal.int 0)))) ∧
    (((evalBinOp .lt a_maxitems (CVal.int 0))).truthy = false → ((evalBinOp .eq a_maxitems (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__sharedns_alloc_L2300_fn [a_maxitems] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__sharedns_alloc_L2300_fn [a_maxitems] h = (CVal.int 0))) ∧
    (((evalBinOp .lt a_maxitems (CVal.int 0))).truthy = false → ((evalBinOp .eq a_maxitems (CVal.int 0))).truthy = false → ((evalBinOp .gt a_maxitems (evalBinOp .div (evalBinOp .sub (CVal.int 9223372036854775807) (evalBinOp .sub (CVal.opaque "sizeof__PyXI_namespace" []) (CVal.opaque "sizeof__PyXI_namespace_item" []))) (CVal.opaque "sizeof__PyXI_namespace_item" [])))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__sharedns_alloc_L2300_fn [a_maxitems] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__sharedns_alloc_L2300_fn [a_maxitems] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(evalBinOp .add (evalBinOp .sub (CVal.opaque "sizeof__PyXI_namespace" []) (CVal.opaque "sizeof__PyXI_namespace_item" [])) (evalBinOp .mul (CVal.opaque "sizeof__PyXI_namespace_item" []) a_maxitems)), (CVal.int 1)] h; (((evalBinOp .lt a_maxitems (CVal.int 0))).truthy = false → ((evalBinOp .eq a_maxitems (CVal.int 0))).truthy = false → ((evalBinOp .gt a_maxitems (evalBinOp .div (evalBinOp .sub (CVal.int 9223372036854775807) (evalBinOp .sub (CVal.opaque "sizeof__PyXI_namespace" []) (CVal.opaque "sizeof__PyXI_namespace_item" []))) (CVal.opaque "sizeof__PyXI_namespace_item" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__sharedns_alloc_L2300_fn [a_maxitems] h).exc.isSome = true ∧ callCFuncRet c_Python_crossinterp_c__sharedns_alloc_L2300_fn [a_maxitems] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "PyMem_RawCalloc" [(evalBinOp .add (evalBinOp .sub (CVal.opaque "sizeof__PyXI_namespace" []) (CVal.opaque "sizeof__PyXI_namespace_item" [])) (evalBinOp .mul (CVal.opaque "sizeof__PyXI_namespace_item" []) a_maxitems)), (CVal.int 1)] h; (((evalBinOp .lt a_maxitems (CVal.int 0))).truthy = false → ((evalBinOp .eq a_maxitems (CVal.int 0))).truthy = false → ((evalBinOp .gt a_maxitems (evalBinOp .div (evalBinOp .sub (CVal.int 9223372036854775807) (evalBinOp .sub (CVal.opaque "sizeof__PyXI_namespace" []) (CVal.opaque "sizeof__PyXI_namespace_item" []))) (CVal.opaque "sizeof__PyXI_namespace_item" [])))).truthy = false → ((evalBinOp .eq s_1.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__sharedns_alloc_L2300_fn [a_maxitems] h = s_1.1)))

theorem c_Python_crossinterp_c__sharedns_alloc_L2300_thm : c_Python_crossinterp_c__sharedns_alloc_L2300_spec := by unfold c_Python_crossinterp_c__sharedns_alloc_L2300_spec c_Python_crossinterp_c__sharedns_alloc_L2300_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2439-2462` (`_fill_sharedns`). -/
def c_Python_crossinterp_c__fill_sharedns_L2439_fn (fuel : Nat) : CFunc :=
  { name := "_fill_sharedns"
    pyFile := "Python/crossinterp.c"
    lineStart := 2439
    lineEnd := 2462
    params := ["ns", "nsobj", "fallback", "p_err"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_sharedns_check_counts" [(.var "ns")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "ns") "numnames") (.field (.var "ns") "maxitems"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "ns") "numvalues") (.int 0))])) (.seq (.callAssign "tstate" "PyThreadState_Get" []) (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "ns") "maxitems")) (.seq (.seq (.ifElse (.binop .lt (.call "_sharednsitem_copy_from_ns" [(.unop .addr (.index (.field (.var "ns") "items") (.var "i"))), (.var "nsobj"), (.var "fallback")]) (.int 0)) (.seq (.ifElse (.binop .ne (.var "p_err") (.int 0)) (.exprStmt (.call "_propagate_not_shareable_error" [(.var "tstate"), (.var "p_err")])) .nop) (.seq (.seq (.assignLocal "j" (.int 0)) (.whileLoop fuel (.binop .lt (.var "j") (.var "i")) (.seq (.seq (.exprStmt (.call "_sharednsitem_clear_value" [(.unop .addr (.index (.field (.var "ns") "items") (.var "j")))])) (.assignField (.var "ns") "numvalues" (.binop .sub (.field (.var "ns") "numvalues") (.int 1)))) (.assignLocal "j" (.binop .add (.var "j") (.int 1)))))) (.ret (.unop .neg (.int 1))))) .nop) (.assignField (.var "ns") "numvalues" (.binop .add (.field (.var "ns") "numvalues") (.int 1)))) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))))))) }

def c_Python_crossinterp_c__fill_sharedns_L2439_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ns : Nat) (a_nsobj : CVal) (a_fallback : CVal) (a_p_err : CVal),
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; let s_2 := defaultCEnv "PyThreadState_Get" [] s_1.2; (((evalBinOp .lt (CVal.int 0) (s_2.2.fields o_ns "maxitems"))).truthy = false → (callCFuncRet (c_Python_crossinterp_c__fill_sharedns_L2439_fn (fuel + 2)) [(CVal.ptr o_ns), a_nsobj, a_fallback, a_p_err] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; let s_2 := defaultCEnv "PyThreadState_Get" [] s_1.2; let s_3 := defaultCEnv "_sharednsitem_copy_from_ns" [(evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_ns "items") (CVal.int 0))), a_nsobj, a_fallback] s_2.2; (((evalBinOp .lt (CVal.int 0) (s_2.2.fields o_ns "maxitems"))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_p_err (CVal.int 0))).truthy = true → ((evalBinOp .lt (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_crossinterp_c__fill_sharedns_L2439_fn (fuel + 2)) [(CVal.ptr o_ns), a_nsobj, a_fallback, a_p_err] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; let s_2 := defaultCEnv "PyThreadState_Get" [] s_1.2; let s_3 := defaultCEnv "_sharednsitem_copy_from_ns" [(evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_ns "items") (CVal.int 0))), a_nsobj, a_fallback] s_2.2; (((evalBinOp .lt (CVal.int 0) (s_2.2.fields o_ns "maxitems"))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_p_err (CVal.int 0))).truthy = false → ((evalBinOp .lt (CVal.int 0) (CVal.int 0))).truthy = false → (callCFuncRet (c_Python_crossinterp_c__fill_sharedns_L2439_fn (fuel + 2)) [(CVal.ptr o_ns), a_nsobj, a_fallback, a_p_err] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; let s_2 := defaultCEnv "PyThreadState_Get" [] s_1.2; let s_3 := defaultCEnv "_sharednsitem_copy_from_ns" [(evalUnOp .addr (indexVal s_2.2 (s_2.2.fields o_ns "items") (CVal.int 0))), a_nsobj, a_fallback] s_2.2; (((evalBinOp .lt (CVal.int 0) (s_2.2.fields o_ns "maxitems"))).truthy = true → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) ((s_3.2.setField o_ns "numvalues" (evalBinOp .add (s_3.2.fields o_ns "numvalues") (CVal.int 1))).fields o_ns "maxitems"))).truthy = false → (callCFuncRet (c_Python_crossinterp_c__fill_sharedns_L2439_fn (fuel + 2)) [(CVal.ptr o_ns), a_nsobj, a_fallback, a_p_err] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__fill_sharedns_L2439_thm : c_Python_crossinterp_c__fill_sharedns_L2439_spec := by unfold c_Python_crossinterp_c__fill_sharedns_L2439_spec c_Python_crossinterp_c__fill_sharedns_L2439_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2472-2499` (`_destroy_sharedns`). -/
def c_Python_crossinterp_c__destroy_sharedns_L2472_fn : CFunc :=
  { name := "_destroy_sharedns"
    pyFile := "Python/crossinterp.c"
    lineStart := 2472
    lineEnd := 2499
    params := ["ns"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_sharedns_check_counts" [(.var "ns")])])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.field (.var "ns") "numnames") (.field (.var "ns") "maxitems"))])) (.seq (.ifElse (.binop .eq (.field (.var "ns") "numvalues") (.int 0)) (.seq (.exprStmt (.call "_sharedns_free" [(.var "ns")])) (.ret .void)) .nop) (.seq (.ifElse (.unop .not (.call "_sharednsitem_has_value" [(.unop .addr (.index (.field (.var "ns") "items") (.int 0))), (.unop .addr (.var "interpid0"))])) (.seq (.exprStmt (.call "_sharedns_free" [(.var "ns")])) (.ret .void)) .nop) (.seq (.callAssign "interp" "_PyInterpreterState_LookUpID" [(.var "interpid0")]) (.seq (.ifElse (.binop .eq (.var "interp") (.call "PyInterpreterState_Get" [])) (.seq (.exprStmt (.call "_sharedns_free" [(.var "ns")])) (.ret .void)) .nop) (.exprStmt (.call "_Py_CallInInterpreter" [(.var "interp"), (.var "_sharedns_free_pending"), (.var "ns")])))))))) }

def c_Python_crossinterp_c__destroy_sharedns_L2472_spec : Prop :=
  ∀ (h : CHeap) (o_ns : Nat),
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; (((evalBinOp .eq (s_1.2.fields o_ns "numvalues") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__destroy_sharedns_L2472_fn [(CVal.ptr o_ns)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; let s_2 := defaultCEnv "_sharednsitem_has_value" [(evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_ns "items") (CVal.int 0))), (evalUnOp .addr CVal.null)] s_1.2; (((evalBinOp .eq (s_1.2.fields o_ns "numvalues") (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = true → (callCFuncRet c_Python_crossinterp_c__destroy_sharedns_L2472_fn [(CVal.ptr o_ns)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; let s_2 := defaultCEnv "_sharednsitem_has_value" [(evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_ns "items") (CVal.int 0))), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_LookUpID" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyInterpreterState_Get" [] s_3.2; (((evalBinOp .eq (s_1.2.fields o_ns "numvalues") (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 s_4.1)).truthy = true → (callCFuncRet c_Python_crossinterp_c__destroy_sharedns_L2472_fn [(CVal.ptr o_ns)] h = CVal.void))) ∧
    (let s_1 := defaultCEnv "_sharedns_check_counts" [(CVal.ptr o_ns)] h; let s_2 := defaultCEnv "_sharednsitem_has_value" [(evalUnOp .addr (indexVal s_1.2 (s_1.2.fields o_ns "items") (CVal.int 0))), (evalUnOp .addr CVal.null)] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_LookUpID" [CVal.null] s_2.2; let s_4 := defaultCEnv "PyInterpreterState_Get" [] s_3.2; let s_5 := defaultCEnv "_Py_CallInInterpreter" [s_3.1, CVal.null, (CVal.ptr o_ns)] s_4.2; (((evalBinOp .eq (s_1.2.fields o_ns "numvalues") (CVal.int 0))).truthy = false → ((evalUnOp .not s_2.1)).truthy = false → ((evalBinOp .eq s_3.1 s_4.1)).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__destroy_sharedns_L2472_fn [(CVal.ptr o_ns)] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__destroy_sharedns_L2472_fn [(CVal.ptr o_ns)] h).exc = (s_5.2).exc)))

theorem c_Python_crossinterp_c__destroy_sharedns_L2472_thm : c_Python_crossinterp_c__destroy_sharedns_L2472_spec := by unfold c_Python_crossinterp_c__destroy_sharedns_L2472_spec c_Python_crossinterp_c__destroy_sharedns_L2472_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2502-2510` (`_apply_sharedns`). -/
def c_Python_crossinterp_c__apply_sharedns_L2502_fn (fuel : Nat) : CFunc :=
  { name := "_apply_sharedns"
    pyFile := "Python/crossinterp.c"
    lineStart := 2502
    lineEnd := 2510
    params := ["ns", "nsobj", "dflt"]
    body := (.seq (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.field (.var "ns") "maxitems")) (.seq (.ifElse (.binop .ne (.call "_sharednsitem_apply" [(.unop .addr (.index (.field (.var "ns") "items") (.var "i"))), (.var "nsobj"), (.var "dflt")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.assignLocal "i" (.binop .add (.var "i") (.int 1)))))) (.ret (.int 0))) }

def c_Python_crossinterp_c__apply_sharedns_L2502_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_ns : Nat) (a_nsobj : CVal) (a_dflt : CVal),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_ns "maxitems"))).truthy = false → (callCFuncRet (c_Python_crossinterp_c__apply_sharedns_L2502_fn (fuel + 2)) [(CVal.ptr o_ns), a_nsobj, a_dflt] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_sharednsitem_apply" [(evalUnOp .addr (indexVal h (h.fields o_ns "items") (CVal.int 0))), a_nsobj, a_dflt] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_ns "maxitems"))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_crossinterp_c__apply_sharedns_L2502_fn (fuel + 2)) [(CVal.ptr o_ns), a_nsobj, a_dflt] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_sharednsitem_apply" [(evalUnOp .addr (indexVal h (h.fields o_ns "items") (CVal.int 0))), a_nsobj, a_dflt] h; (((evalBinOp .lt (CVal.int 0) (h.fields o_ns "maxitems"))).truthy = true → ((evalBinOp .ne s_1.1 (CVal.int 0))).truthy = false → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (s_1.2.fields o_ns "maxitems"))).truthy = false → (callCFuncRet (c_Python_crossinterp_c__apply_sharedns_L2502_fn (fuel + 2)) [(CVal.ptr o_ns), a_nsobj, a_dflt] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__apply_sharedns_L2502_thm : c_Python_crossinterp_c__apply_sharedns_L2502_spec := by unfold c_Python_crossinterp_c__apply_sharedns_L2502_spec c_Python_crossinterp_c__apply_sharedns_L2502_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2613-2645` (`_exit_session`). -/
def c_Python_crossinterp_c__exit_session_L2613_fn : CFunc :=
  { name := "_exit_session"
    pyFile := "Python/crossinterp.c"
    lineStart := 2613
    lineEnd := 2645
    params := ["session"]
    body := (.seq (.assignLocal "tstate" (.field (.var "session") "init_tstate")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "tstate") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.call "PyThreadState_Get" []) (.var "tstate"))])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "session") "main_ns"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.field (.var "session") "_preserved"))])) (.seq (.ifElse (.field (.var "session") "running") (.seq (.exprStmt (.call "_PyInterpreterState_SetNotRunningMain" [(.field (.var "tstate") "interp")])) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.assignField (.var "session") "running" (.int 0)))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.field (.var "session") "prev_tstate") (.int 0))])) (.seq (.ifElse (.binop .ne (.field (.var "session") "prev_tstate") (.field (.var "session") "init_tstate")) (.seq (.exprStmt (.call "__cwp_assert" [(.field (.var "session") "own_init_tstate")])) (.seq (.assignField (.var "session") "own_init_tstate" (.int 0)) (.seq (.exprStmt (.call "PyThreadState_Clear" [(.var "tstate")])) (.seq (.exprStmt (.call "PyThreadState_Swap" [(.field (.var "session") "prev_tstate")])) (.exprStmt (.call "PyThreadState_Delete" [(.var "tstate")])))))) (.exprStmt (.call "__cwp_assert" [(.unop .not (.field (.var "session") "own_init_tstate"))]))) (.exprStmt (.opaque "compound_lit" []))))))))))) }

def c_Python_crossinterp_c__exit_session_L2613_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat),
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [(h.fields o_session "init_tstate")] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_SetNotRunningMain" [(fieldVal s_2.2 (h.fields o_session "init_tstate") "interp")] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [(h.fields o_session "init_tstate")] s_3.2; let s_5 := defaultCEnv "PyThreadState_Clear" [(h.fields o_session "init_tstate")] ((s_4.2.setField o_session "running" (CVal.int 0)).setField o_session "own_init_tstate" (CVal.int 0)); let s_6 := defaultCEnv "PyThreadState_Swap" [(s_5.2.fields o_session "prev_tstate")] s_5.2; let s_7 := defaultCEnv "PyThreadState_Delete" [(h.fields o_session "init_tstate")] s_6.2; (((s_2.2.fields o_session "running")).truthy = true → ((evalBinOp .ne ((s_4.2.setField o_session "running" (CVal.int 0)).fields o_session "prev_tstate") ((s_4.2.setField o_session "running" (CVal.int 0)).fields o_session "init_tstate"))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__exit_session_L2613_fn [(CVal.ptr o_session)] h).fields = (s_7.2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__exit_session_L2613_fn [(CVal.ptr o_session)] h).exc = (s_7.2).exc))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [(h.fields o_session "init_tstate")] s_1.2; let s_3 := defaultCEnv "_PyInterpreterState_SetNotRunningMain" [(fieldVal s_2.2 (h.fields o_session "init_tstate") "interp")] s_2.2; let s_4 := defaultCEnv "_PyErr_Occurred" [(h.fields o_session "init_tstate")] s_3.2; (((s_2.2.fields o_session "running")).truthy = true → ((evalBinOp .ne ((s_4.2.setField o_session "running" (CVal.int 0)).fields o_session "prev_tstate") ((s_4.2.setField o_session "running" (CVal.int 0)).fields o_session "init_tstate"))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__exit_session_L2613_fn [(CVal.ptr o_session)] h).fields = ((s_4.2.setField o_session "running" (CVal.int 0))).fields ∧ (callCFuncHeap c_Python_crossinterp_c__exit_session_L2613_fn [(CVal.ptr o_session)] h).exc = ((s_4.2.setField o_session "running" (CVal.int 0))).exc))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [(h.fields o_session "init_tstate")] s_1.2; let s_3 := defaultCEnv "PyThreadState_Clear" [(h.fields o_session "init_tstate")] (s_2.2.setField o_session "own_init_tstate" (CVal.int 0)); let s_4 := defaultCEnv "PyThreadState_Swap" [(s_3.2.fields o_session "prev_tstate")] s_3.2; let s_5 := defaultCEnv "PyThreadState_Delete" [(h.fields o_session "init_tstate")] s_4.2; (((s_2.2.fields o_session "running")).truthy = false → ((evalBinOp .ne (s_2.2.fields o_session "prev_tstate") (s_2.2.fields o_session "init_tstate"))).truthy = true → ((callCFuncHeap c_Python_crossinterp_c__exit_session_L2613_fn [(CVal.ptr o_session)] h).fields = (s_5.2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__exit_session_L2613_fn [(CVal.ptr o_session)] h).exc = (s_5.2).exc))) ∧
    (let s_1 := defaultCEnv "PyThreadState_Get" [] h; let s_2 := defaultCEnv "_PyErr_Occurred" [(h.fields o_session "init_tstate")] s_1.2; (((s_2.2.fields o_session "running")).truthy = false → ((evalBinOp .ne (s_2.2.fields o_session "prev_tstate") (s_2.2.fields o_session "init_tstate"))).truthy = false → ((callCFuncHeap c_Python_crossinterp_c__exit_session_L2613_fn [(CVal.ptr o_session)] h).fields = (s_2.2).fields ∧ (callCFuncHeap c_Python_crossinterp_c__exit_session_L2613_fn [(CVal.ptr o_session)] h).exc = (s_2.2).exc)))

theorem c_Python_crossinterp_c__exit_session_L2613_thm : c_Python_crossinterp_c__exit_session_L2613_spec := by unfold c_Python_crossinterp_c__exit_session_L2613_spec c_Python_crossinterp_c__exit_session_L2613_fn; c_wp_loop

/-- Mirror of `Python/crossinterp.c:2937-2967` (`_ensure_main_ns`). -/
def c_Python_crossinterp_c__ensure_main_ns_L2937_fn : CFunc :=
  { name := "_ensure_main_ns"
    pyFile := "Python/crossinterp.c"
    lineStart := 2937
    lineEnd := 2967
    params := ["session", "failure"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "_session_is_active" [(.var "session")])])) (.seq (.assignLocal "tstate" (.field (.var "session") "init_tstate")) (.seq (.ifElse (.binop .ne (.field (.var "session") "main_ns") (.int 0)) (.ret (.int 0)) .nop) (.seq (.callAssign "main_mod" "_Py_GetMainModule" [(.var "tstate")]) (.seq (.ifElse (.binop .lt (.call "_Py_CheckMainModule" [(.var "main_mod")]) (.int 0)) (.seq (.exprStmt (.call "__cwp_Py_XDECREF" [(.var "main_mod")])) (.seq (.ifElse (.binop .ne (.var "failure") (.int 0)) (.exprStmt (.opaque "compound_lit" [])) .nop) (.ret (.unop .neg (.int 1))))) .nop) (.seq (.callAssign "ns" "PyModule_GetDict" [(.var "main_mod")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "main_mod")])) (.seq (.ifElse (.binop .eq (.var "ns") (.int 0)) (.seq (.ifElse (.binop .ne (.var "failure") (.int 0)) (.exprStmt (.opaque "compound_lit" [])) .nop) (.ret (.unop .neg (.int 1)))) .nop) (.seq (.assignField (.var "session") "main_ns" (.call "__cwp_Py_NewRef" [(.var "ns")])) (.ret (.int 0))))))))))) }

def c_Python_crossinterp_c__ensure_main_ns_L2937_spec : Prop :=
  ∀ (h : CHeap) (o_session : Nat) (a_failure : CVal),
    (let s_1 := defaultCEnv "_session_is_active" [(CVal.ptr o_session)] h; (((evalBinOp .ne (s_1.2.fields o_session "main_ns") (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__ensure_main_ns_L2937_fn [(CVal.ptr o_session), a_failure] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_session_is_active" [(CVal.ptr o_session)] h; let s_2 := defaultCEnv "_Py_GetMainModule" [(s_1.2.fields o_session "init_tstate")] s_1.2; let s_3 := defaultCEnv "_Py_CheckMainModule" [s_2.1] s_2.2; (((evalBinOp .ne (s_1.2.fields o_session "main_ns") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_failure (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__ensure_main_ns_L2937_fn [(CVal.ptr o_session), a_failure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_session_is_active" [(CVal.ptr o_session)] h; let s_2 := defaultCEnv "_Py_GetMainModule" [(s_1.2.fields o_session "init_tstate")] s_1.2; let s_3 := defaultCEnv "_Py_CheckMainModule" [s_2.1] s_2.2; (((evalBinOp .ne (s_1.2.fields o_session "main_ns") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_failure (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__ensure_main_ns_L2937_fn [(CVal.ptr o_session), a_failure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_session_is_active" [(CVal.ptr o_session)] h; let s_2 := defaultCEnv "_Py_GetMainModule" [(s_1.2.fields o_session "init_tstate")] s_1.2; let s_3 := defaultCEnv "_Py_CheckMainModule" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyModule_GetDict" [s_2.1] s_3.2; (((evalBinOp .ne (s_1.2.fields o_session "main_ns") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_failure (CVal.int 0))).truthy = true → (callCFuncRet c_Python_crossinterp_c__ensure_main_ns_L2937_fn [(CVal.ptr o_session), a_failure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_session_is_active" [(CVal.ptr o_session)] h; let s_2 := defaultCEnv "_Py_GetMainModule" [(s_1.2.fields o_session "init_tstate")] s_1.2; let s_3 := defaultCEnv "_Py_CheckMainModule" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyModule_GetDict" [s_2.1] s_3.2; (((evalBinOp .ne (s_1.2.fields o_session "main_ns") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = true → ((evalBinOp .ne a_failure (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__ensure_main_ns_L2937_fn [(CVal.ptr o_session), a_failure] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_session_is_active" [(CVal.ptr o_session)] h; let s_2 := defaultCEnv "_Py_GetMainModule" [(s_1.2.fields o_session "init_tstate")] s_1.2; let s_3 := defaultCEnv "_Py_CheckMainModule" [s_2.1] s_2.2; let s_4 := defaultCEnv "PyModule_GetDict" [s_2.1] s_3.2; (((evalBinOp .ne (s_1.2.fields o_session "main_ns") (CVal.int 0))).truthy = false → ((evalBinOp .lt s_3.1 (CVal.int 0))).truthy = false → ((evalBinOp .eq s_4.1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_crossinterp_c__ensure_main_ns_L2937_fn [(CVal.ptr o_session), a_failure] h = (CVal.int 0))))

theorem c_Python_crossinterp_c__ensure_main_ns_L2937_thm : c_Python_crossinterp_c__ensure_main_ns_L2937_spec := by unfold c_Python_crossinterp_c__ensure_main_ns_L2937_spec c_Python_crossinterp_c__ensure_main_ns_L2937_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1104-1131` (`get_tools_for_instruction`). -/
def c_Python_instrumentation_c_get_tools_for_instruction_L1104_fn : CFunc :=
  { name := "get_tools_for_instruction"
    pyFile := "Python/instrumentation.c"
    lineStart := 1104
    lineEnd := 1131
    params := ["code", "interp", "i", "event"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "event") (.int 5))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "event") (.int 6))])) (.seq (.ifElse (.binop .ge (.var "event") (.int 16)) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "event") (.int 17)) (.binop .eq (.var "event") (.int 16)))])) (.assignLocal "event" (.int 4))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .lt (.var "event") (.int 16))])) (.seq (.exprStmt (.call "__cwp_assert" [(.call "debug_check_sanity" [(.var "interp"), (.var "code")])])) (.seq (.ifElse (.binop .le (.var "event") (.int 10)) (.ifElse (.field (.field (.var "code") "_co_monitoring") "tools") (.assignLocal "tools" (.index (.field (.field (.var "code") "_co_monitoring") "tools") (.var "i"))) (.assignLocal "tools" (.index (.field (.field (.field (.var "code") "_co_monitoring") "active_monitors") "tools") (.var "event")))) (.assignLocal "tools" (.index (.field (.field (.field (.var "code") "_co_monitoring") "active_monitors") "tools") (.var "event")))) (.ret (.var "tools")))))))) }

def c_Python_instrumentation_c_get_tools_for_instruction_L1104_spec : Prop :=
  ∀ (h : CHeap) (o_code : Nat) (a_interp : CVal) (i_i : Int) (i_event : Int),
    (let s_1 := defaultCEnv "debug_check_sanity" [a_interp, (CVal.ptr o_code)] h; (((evalBinOp .ge (CVal.int i_event) (CVal.int 16))).truthy = true → ((evalBinOp .le (CVal.int 4) (CVal.int 10))).truthy = true → ((fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "tools")).truthy = true → (callCFuncRet c_Python_instrumentation_c_get_tools_for_instruction_L1104_fn [(CVal.ptr o_code), a_interp, (CVal.int i_i), (CVal.int i_event)] h = (indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "tools") (CVal.int i_i))))) ∧
    (let s_1 := defaultCEnv "debug_check_sanity" [a_interp, (CVal.ptr o_code)] h; (((evalBinOp .ge (CVal.int i_event) (CVal.int 16))).truthy = true → ((evalBinOp .le (CVal.int 4) (CVal.int 10))).truthy = true → ((fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "tools")).truthy = false → (callCFuncRet c_Python_instrumentation_c_get_tools_for_instruction_L1104_fn [(CVal.ptr o_code), a_interp, (CVal.int i_i), (CVal.int i_event)] h = (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int 4))))) ∧
    (let s_1 := defaultCEnv "debug_check_sanity" [a_interp, (CVal.ptr o_code)] h; (((evalBinOp .ge (CVal.int i_event) (CVal.int 16))).truthy = false → ((evalBinOp .le (CVal.int i_event) (CVal.int 10))).truthy = true → ((fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "tools")).truthy = true → (callCFuncRet c_Python_instrumentation_c_get_tools_for_instruction_L1104_fn [(CVal.ptr o_code), a_interp, (CVal.int i_i), (CVal.int i_event)] h = (indexVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "tools") (CVal.int i_i))))) ∧
    (let s_1 := defaultCEnv "debug_check_sanity" [a_interp, (CVal.ptr o_code)] h; (((evalBinOp .ge (CVal.int i_event) (CVal.int 16))).truthy = false → ((evalBinOp .le (CVal.int i_event) (CVal.int 10))).truthy = true → ((fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "tools")).truthy = false → (callCFuncRet c_Python_instrumentation_c_get_tools_for_instruction_L1104_fn [(CVal.ptr o_code), a_interp, (CVal.int i_i), (CVal.int i_event)] h = (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int i_event))))) ∧
    (let s_1 := defaultCEnv "debug_check_sanity" [a_interp, (CVal.ptr o_code)] h; (((evalBinOp .ge (CVal.int i_event) (CVal.int 16))).truthy = false → ((evalBinOp .le (CVal.int i_event) (CVal.int 10))).truthy = false → (callCFuncRet c_Python_instrumentation_c_get_tools_for_instruction_L1104_fn [(CVal.ptr o_code), a_interp, (CVal.int i_i), (CVal.int i_event)] h = (indexVal s_1.2 (fieldVal s_1.2 (fieldVal s_1.2 (s_1.2.fields o_code "_co_monitoring") "active_monitors") "tools") (CVal.int i_event)))))

theorem c_Python_instrumentation_c_get_tools_for_instruction_L1104_thm : c_Python_instrumentation_c_get_tools_for_instruction_L1104_spec := by unfold c_Python_instrumentation_c_get_tools_for_instruction_L1104_spec c_Python_instrumentation_c_get_tools_for_instruction_L1104_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1175-1242` (`call_instrumentation_vector`). -/
def c_Python_instrumentation_c_call_instrumentation_vector_L1175_fn (fuel : Nat) : CFunc :=
  { name := "call_instrumentation_vector"
    pyFile := "Python/instrumentation.c"
    lineStart := 1175
    lineEnd := 1242
    params := ["instr", "tstate", "event", "frame", "arg2", "nargs", "args"]
    body := (.seq (.ifElse (.field (.var "tstate") "tracing") (.ret (.int 0)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.unop .not (.call "_PyErr_Occurred" [(.var "tstate")]))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "args") (.int 0)) (.int 0))])) (.seq (.callAssign "code" "_PyFrame_GetCode" [(.var "frame")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "args") (.int 1)) (.int 0))])) (.seq (.assignIndex (.var "args") (.int 1) (.var "code")) (.seq (.assignLocal "offset" (.binop .sub (.var "instr") (.call "_PyFrame_GetBytecode" [(.var "frame")]))) (.seq (.assignLocal "bytes_arg2" (.binop .mul (.binop .sub (.var "arg2") (.call "_PyFrame_GetBytecode" [(.var "frame")])) (.opaque "sizeof__Py_CODEUNIT" []))) (.seq (.callAssign "arg2_obj" "PyLong_FromLong" [(.var "bytes_arg2")]) (.seq (.ifElse (.binop .eq (.var "arg2_obj") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .eq (.index (.var "args") (.int 2)) (.int 0))])) (.seq (.assignIndex (.var "args") (.int 2) (.var "arg2_obj")) (.seq (.assignLocal "interp" (.field (.var "tstate") "interp")) (.seq (.callAssign "tools" "get_tools_for_instruction" [(.var "code"), (.var "interp"), (.var "offset"), (.var "event")]) (.seq (.assignLocal "nargsf" (.binop .bor (.var "nargs") (.binop .shl (.int 1) (.binop .sub (.binop .mul (.int 8) (.opaque "sizeof_size_t" [])) (.int 1))))) (.seq (.assignLocal "callargs" (.unop .addr (.index (.var "args") (.int 1)))) (.seq (.assignLocal "err" (.int 0)) (.seq (.whileLoop fuel (.var "tools") (.seq (.callAssign "tool" "most_significant_bit" [(.var "tools")]) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "tool") (.int 0)) (.binop .lt (.var "tool") (.int 8)))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .band (.var "tools") (.binop .shl (.int 1) (.var "tool")))])) (.seq (.assignLocal "tools" (.binop .bxor (.var "tools") (.binop .shl (.int 1) (.var "tool")))) (.seq (.callAssign "res" "call_one_instrument" [(.var "interp"), (.var "tstate"), (.var "callargs"), (.var "nargsf"), (.var "tool"), (.var "event")]) (.ifElse (.binop .eq (.var "res") (.int 0)) .nop (.ifElse (.binop .lt (.var "res") (.int 0)) (.assignLocal "err" (.unop .neg (.int 1))) (.ifElse (.binop .le (.var "event") (.int 10)) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "remove_tools" [(.var "code"), (.var "offset"), (.var "event"), (.binop .shl (.int 1) (.var "tool"))])) (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])))) (.ifElse (.binop .lt (.var "event") (.int 16)) (.seq (.exprStmt (.call "_PyEval_StopTheWorld" [(.var "interp")])) (.seq (.exprStmt (.call "remove_local_tool" [(.var "code"), (.var "interp"), (.var "event"), (.var "tool")])) (.exprStmt (.call "_PyEval_StartTheWorld" [(.var "interp")])))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_ValueError"), (.str "Cannot disable %s events. Callback removed."), (.index (.var "event_names") (.var "event"))])) (.seq (.exprStmt (.call "__cwp_Py_CLEAR" [(.unop .addr (.index (.index (.field (.var "interp") "monitoring_callables") (.var "tool")) (.var "event")))])) (.assignLocal "err" (.unop .neg (.int 1))))))))))))))) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "arg2_obj")])) (.ret (.var "err"))))))))))))))))))))) }

def c_Python_instrumentation_c_call_instrumentation_vector_L1175_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (a_instr : CVal) (o_tstate : Nat) (i_event : Int) (a_frame : CVal) (a_arg2 : CVal) (a_nargs : CVal) (o_args : Nat),
    (((h.fields o_tstate "tracing")).truthy = true → (callCFuncRet (c_Python_instrumentation_c_call_instrumentation_vector_L1175_fn (fuel + 2)) [a_instr, (CVal.ptr o_tstate), (CVal.int i_event), a_frame, a_arg2, a_nargs, (CVal.ptr o_args)] h = (CVal.int 0))) ∧
    (let s_1 := defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_PyFrame_GetCode" [a_frame] s_1.2; let s_3 := defaultCEnv "_PyFrame_GetBytecode" [a_frame] (s_2.2.setArr o_args 1 s_2.1); let s_4 := defaultCEnv "_PyFrame_GetBytecode" [a_frame] s_3.2; let s_5 := defaultCEnv "PyLong_FromLong" [(evalBinOp .mul (evalBinOp .sub a_arg2 s_4.1) (CVal.opaque "sizeof__Py_CODEUNIT" []))] s_4.2; (((h.fields o_tstate "tracing")).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = true → (callCFuncRet (c_Python_instrumentation_c_call_instrumentation_vector_L1175_fn (fuel + 2)) [a_instr, (CVal.ptr o_tstate), (CVal.int i_event), a_frame, a_arg2, a_nargs, (CVal.ptr o_args)] h = (evalUnOp .neg (CVal.int 1))))) ∧
    (let s_1 := defaultCEnv "_PyErr_Occurred" [(CVal.ptr o_tstate)] h; let s_2 := defaultCEnv "_PyFrame_GetCode" [a_frame] s_1.2; let s_3 := defaultCEnv "_PyFrame_GetBytecode" [a_frame] (s_2.2.setArr o_args 1 s_2.1); let s_4 := defaultCEnv "_PyFrame_GetBytecode" [a_frame] s_3.2; let s_5 := defaultCEnv "PyLong_FromLong" [(evalBinOp .mul (evalBinOp .sub a_arg2 s_4.1) (CVal.opaque "sizeof__Py_CODEUNIT" []))] s_4.2; let s_6 := defaultCEnv "get_tools_for_instruction" [s_2.1, ((s_5.2.setArr o_args 2 s_5.1).fields o_tstate "interp"), (evalBinOp .sub a_instr s_3.1), (CVal.int i_event)] (s_5.2.setArr o_args 2 s_5.1); (((h.fields o_tstate "tracing")).truthy = false → ((evalBinOp .eq s_5.1 (CVal.int 0))).truthy = false → (s_6.1).truthy = false → (callCFuncRet (c_Python_instrumentation_c_call_instrumentation_vector_L1175_fn (fuel + 2)) [a_instr, (CVal.ptr o_tstate), (CVal.int i_event), a_frame, a_arg2, a_nargs, (CVal.ptr o_args)] h = (CVal.int 0))))

theorem c_Python_instrumentation_c_call_instrumentation_vector_L1175_thm : c_Python_instrumentation_c_call_instrumentation_vector_L1175_spec := by unfold c_Python_instrumentation_c_call_instrumentation_vector_L1175_spec c_Python_instrumentation_c_call_instrumentation_vector_L1175_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1272-1296` (`_Py_call_instrumentation_jump`). -/
def c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_fn : CFunc :=
  { name := "_Py_call_instrumentation_jump"
    pyFile := "Python/instrumentation.c"
    lineStart := 1272
    lineEnd := 1296
    params := ["instr", "tstate", "event", "frame", "src", "dest"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .eq (.var "event") (.int 7)) (.binop .eq (.var "event") (.int 9))) (.binop .eq (.var "event") (.int 8)))])) (.seq (.assignLocal "to" (.binop .sub (.var "dest") (.call "_PyFrame_GetBytecode" [(.var "frame")]))) (.seq (.callAssign "to_obj" "PyLong_FromLong" [(.binop .mul (.var "to") (.opaque "sizeof__Py_CODEUNIT" []))]) (.seq (.ifElse (.binop .eq (.var "to_obj") (.int 0)) (.ret (.int 0)) .nop) (.seq (.assignLocal "args" (.opaque "init_list" [(.int 0), (.int 0), (.int 0), (.var "to_obj")])) (.seq (.assignLocal "instr_ptr" (.field (.var "frame") "instr_ptr")) (.seq (.callAssign "err" "call_instrumentation_vector" [(.var "instr"), (.var "tstate"), (.var "event"), (.var "frame"), (.var "src"), (.int 3), (.var "args")]) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "to_obj")])) (.seq (.ifElse (.var "err") (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .ne (.field (.var "frame") "instr_ptr") (.var "instr_ptr")) (.ret (.field (.var "frame") "instr_ptr")) .nop) (.ret (.var "dest")))))))))))) }

def c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_spec : Prop :=
  ∀ (h : CHeap) (a_instr : CVal) (a_tstate : CVal) (a_event : CVal) (o_frame : Nat) (a_src : CVal) (a_dest : CVal),
    (let s_1 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(evalBinOp .mul (evalBinOp .sub a_dest s_1.1) (CVal.opaque "sizeof__Py_CODEUNIT" []))] s_1.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_fn [a_instr, a_tstate, a_event, (CVal.ptr o_frame), a_src, a_dest] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(evalBinOp .mul (evalBinOp .sub a_dest s_1.1) (CVal.opaque "sizeof__Py_CODEUNIT" []))] s_1.2; let s_3 := defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, (CVal.ptr o_frame), a_src, (CVal.int 3), (CVal.opaque "init_list" [(CVal.int 0), (CVal.int 0), (CVal.int 0), s_2.1])] s_2.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = true → (callCFuncRet c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_fn [a_instr, a_tstate, a_event, (CVal.ptr o_frame), a_src, a_dest] h = (CVal.int 0)))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(evalBinOp .mul (evalBinOp .sub a_dest s_1.1) (CVal.opaque "sizeof__Py_CODEUNIT" []))] s_1.2; let s_3 := defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, (CVal.ptr o_frame), a_src, (CVal.int 3), (CVal.opaque "init_list" [(CVal.int 0), (CVal.int 0), (CVal.int 0), s_2.1])] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → ((evalBinOp .ne (s_4.2.fields o_frame "instr_ptr") (s_2.2.fields o_frame "instr_ptr"))).truthy = true → (callCFuncRet c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_fn [a_instr, a_tstate, a_event, (CVal.ptr o_frame), a_src, a_dest] h = (s_4.2.fields o_frame "instr_ptr")))) ∧
    (let s_1 := defaultCEnv "_PyFrame_GetBytecode" [(CVal.ptr o_frame)] h; let s_2 := defaultCEnv "PyLong_FromLong" [(evalBinOp .mul (evalBinOp .sub a_dest s_1.1) (CVal.opaque "sizeof__Py_CODEUNIT" []))] s_1.2; let s_3 := defaultCEnv "call_instrumentation_vector" [a_instr, a_tstate, a_event, (CVal.ptr o_frame), a_src, (CVal.int 3), (CVal.opaque "init_list" [(CVal.int 0), (CVal.int 0), (CVal.int 0), s_2.1])] s_2.2; let s_4 := defaultCEnv "__cwp_Py_DECREF" [s_2.1] s_3.2; (((evalBinOp .eq s_2.1 (CVal.int 0))).truthy = false → (s_3.1).truthy = false → ((evalBinOp .ne (s_4.2.fields o_frame "instr_ptr") (s_2.2.fields o_frame "instr_ptr"))).truthy = false → (callCFuncRet c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_fn [a_instr, a_tstate, a_event, (CVal.ptr o_frame), a_src, a_dest] h = a_dest)))

theorem c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_thm : c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_spec := by unfold c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_spec c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_fn; c_wp_loop

/-- Mirror of `Python/instrumentation.c:1678-1688` (`initialize_line_tools`). -/
def c_Python_instrumentation_c_initialize_line_tools_L1678_fn (fuel : Nat) : CFunc :=
  { name := "initialize_line_tools"
    pyFile := "Python/instrumentation.c"
    lineStart := 1678
    lineEnd := 1688
    params := ["code", "all_events"]
    body := (.seq (.assignLocal "line_tools" (.field (.field (.var "code") "_co_monitoring") "line_tools")) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "line_tools") (.int 0))])) (.seq (.callAssign "code_len" "__cwp_Py_SIZE" [(.var "code")]) (.seq (.assignLocal "i" (.int 0)) (.whileLoop fuel (.binop .lt (.var "i") (.var "code_len")) (.seq (.assignIndex (.var "line_tools") (.var "i") (.index (.field (.var "all_events") "tools") (.int 5))) (.assignLocal "i" (.binop .add (.var "i") (.int 1))))))))) }

def c_Python_instrumentation_c_initialize_line_tools_L1678_spec : Prop :=
  ∀ (fuel : Nat) (h : CHeap) (o_code : Nat) (o_all_events : Nat),
    (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = false → ((callCFuncHeap (c_Python_instrumentation_c_initialize_line_tools_L1678_fn (fuel + 2)) [(CVal.ptr o_code), (CVal.ptr o_all_events)] h) = h)) ∧
    (((evalBinOp .lt (CVal.int 0) (h.fields o_code "__size__"))).truthy = true → ((evalBinOp .lt (evalBinOp .add (CVal.int 0) (CVal.int 1)) (h.fields o_code "__size__"))).truthy = false → ((callCFuncHeap (c_Python_instrumentation_c_initialize_line_tools_L1678_fn (fuel + 2)) [(CVal.ptr o_code), (CVal.ptr o_all_events)] h).fields = ((setIndexVal h (fieldVal h (h.fields o_code "_co_monitoring") "line_tools") (CVal.int 0) (indexVal h (h.fields o_all_events "tools") (CVal.int 5)))).fields ∧ (callCFuncHeap (c_Python_instrumentation_c_initialize_line_tools_L1678_fn (fuel + 2)) [(CVal.ptr o_code), (CVal.ptr o_all_events)] h).exc = ((setIndexVal h (fieldVal h (h.fields o_code "_co_monitoring") "line_tools") (CVal.int 0) (indexVal h (h.fields o_all_events "tools") (CVal.int 5)))).exc))

theorem c_Python_instrumentation_c_initialize_line_tools_L1678_thm : c_Python_instrumentation_c_initialize_line_tools_L1678_spec := by unfold c_Python_instrumentation_c_initialize_line_tools_L1678_spec c_Python_instrumentation_c_initialize_line_tools_L1678_fn; c_wp_loop

def entries : List Entry := [
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-clear-impl-L743"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_clear_impl"]
    statement := "_elementtree_Element_clear_impl satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Modules/_elementtree.c:743-752"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_clear_impl_L743_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-get-impl-L1453"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_get_impl"]
    statement := "_elementtree_Element_get_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:1453-1467"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_get_impl_L1453_thm },
  { id := "c-wp-Modules-elementtree-c-element-bool-L1536"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_bool"]
    statement := "element_bool satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:1536-1550"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_bool_L1536_spec
    thm := some ``c_Modules__elementtree_c_element_bool_L1536_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-Element-set-impl-L1754"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_Element_set_impl"]
    statement := "_elementtree_Element_set_impl satisfies exact postconditions on all 7 branch path(s)"
    source := "Modules/_elementtree.c:1754-1773"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_spec
    thm := some ``c_Modules__elementtree_c__elementtree_Element_set_impl_L1754_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-XMLParser-flush-impl-L4004"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_XMLParser_flush_impl"]
    statement := "_elementtree_XMLParser_flush_impl satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:4004-4030"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_spec
    thm := some ``c_Modules__elementtree_c__elementtree_XMLParser_flush_impl_L4004_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-XMLParser-feed-impl-L4041"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_XMLParser_feed_impl"]
    statement := "_elementtree_XMLParser_feed_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_elementtree.c:4041-4069"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_spec
    thm := some ``c_Modules__elementtree_c__elementtree_XMLParser_feed_impl_L4041_thm },
  { id := "c-wp-Modules-elementtree-c-element-attrib-setter-L2127"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["element_attrib_setter"]
    statement := "element_attrib_setter satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_elementtree.c:2127-2143"
    status := .proven
    prop := ``c_Modules__elementtree_c_element_attrib_setter_L2127_spec
    thm := some ``c_Modules__elementtree_c_element_attrib_setter_L2127_thm },
  { id := "c-wp-Modules-elementtree-c-expat-data-handler-L3391"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_data_handler"]
    statement := "expat_data_handler satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_elementtree.c:3391-3417"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_data_handler_L3391_spec
    thm := some ``c_Modules__elementtree_c_expat_data_handler_L3391_thm },
  { id := "c-wp-Modules-elementtree-c-expat-end-handler-L3420"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_end_handler"]
    statement := "expat_end_handler satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_elementtree.c:3420-3445"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_end_handler_L3420_spec
    thm := some ``c_Modules__elementtree_c_expat_end_handler_L3420_thm },
  { id := "c-wp-Modules-elementtree-c-xmlparser-new-L3681"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["xmlparser_new"]
    statement := "xmlparser_new satisfies exact postconditions on all 2 branch path(s)"
    source := "Modules/_elementtree.c:3681-3698"
    status := .proven
    prop := ``c_Modules__elementtree_c_xmlparser_new_L3681_spec
    thm := some ``c_Modules__elementtree_c_xmlparser_new_L3681_thm },
  { id := "c-wp-Modules-elementtree-c-expat-parse-L3918"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_parse"]
    statement := "expat_parse satisfies exact postconditions on all 3 branch path(s)"
    source := "Modules/_elementtree.c:3918-3941"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_parse_L3918_spec
    thm := some ``c_Modules__elementtree_c_expat_parse_L3918_thm },
  { id := "c-wp-Modules-elementtree-c-expat-parse-large-L3947"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["expat_parse_large"]
    statement := "expat_parse_large satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Modules/_elementtree.c:3947-3962"
    status := .proven
    prop := ``c_Modules__elementtree_c_expat_parse_large_L3947_spec
    thm := some ``c_Modules__elementtree_c_expat_parse_large_L3947_thm },
  { id := "c-wp-Modules-elementtree-c-elementtree-XMLParser-close-impl-L3970"
    pyFile := "Modules/_elementtree.c"
    pyFns := ["_elementtree_XMLParser_close_impl"]
    statement := "_elementtree_XMLParser_close_impl satisfies exact postconditions on all 5 branch path(s)"
    source := "Modules/_elementtree.c:3970-3996"
    status := .proven
    prop := ``c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_spec
    thm := some ``c_Modules__elementtree_c__elementtree_XMLParser_close_impl_L3970_thm },
  { id := "c-wp-Python-crossinterp-c-sync-module-capture-exc-L93"
    pyFile := "Python/crossinterp.c"
    pyFns := ["sync_module_capture_exc"]
    statement := "sync_module_capture_exc satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:93-103"
    status := .proven
    prop := ``c_Python_crossinterp_c_sync_module_capture_exc_L93_spec
    thm := some ``c_Python_crossinterp_c_sync_module_capture_exc_L93_thm },
  { id := "c-wp-Python-crossinterp-c-apply-isolated-main-L208"
    pyFile := "Python/crossinterp.c"
    pyFns := ["apply_isolated_main"]
    statement := "apply_isolated_main satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:208-225"
    status := .proven
    prop := ``c_Python_crossinterp_c_apply_isolated_main_L208_spec
    thm := some ``c_Python_crossinterp_c_apply_isolated_main_L208_thm },
  { id := "c-wp-Python-crossinterp-c-restore-main-L228"
    pyFile := "Python/crossinterp.c"
    pyFns := ["restore_main"]
    statement := "restore_main satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:228-241"
    status := .proven
    prop := ``c_Python_crossinterp_c_restore_main_L228_spec
    thm := some ``c_Python_crossinterp_c_restore_main_L228_thm },
  { id := "c-wp-Python-crossinterp-c-PyXIData-Init-L355"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyXIData_Init"]
    statement := "_PyXIData_Init satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/crossinterp.c:355-376"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyXIData_Init_L355_spec
    thm := some ``c_Python_crossinterp_c__PyXIData_Init_L355_thm },
  { id := "c-wp-Python-crossinterp-c-PyObject-CheckXIData-L431"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyObject_CheckXIData"]
    statement := "_PyObject_CheckXIData satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/crossinterp.c:431-445"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyObject_CheckXIData_L431_spec
    thm := some ``c_Python_crossinterp_c__PyObject_CheckXIData_L431_thm },
  { id := "c-wp-Python-crossinterp-c-PyPickle-LoadFromXIData-L771"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyPickle_LoadFromXIData"]
    statement := "_PyPickle_LoadFromXIData satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/crossinterp.c:771-802"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_spec
    thm := some ``c_Python_crossinterp_c__PyPickle_LoadFromXIData_L771_thm },
  { id := "c-wp-Python-crossinterp-c-PyPickle-GetXIData-L806"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_PyPickle_GetXIData"]
    statement := "_PyPickle_GetXIData satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/crossinterp.c:806-842"
    status := .proven
    prop := ``c_Python_crossinterp_c__PyPickle_GetXIData_L806_spec
    thm := some ``c_Python_crossinterp_c__PyPickle_GetXIData_L806_thm },
  { id := "c-wp-Python-crossinterp-c-xidata-release-L1035"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_xidata_release"]
    statement := "_xidata_release satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/crossinterp.c:1035-1069"
    status := .proven
    prop := ``c_Python_crossinterp_c__xidata_release_L1035_spec
    thm := some ``c_Python_crossinterp_c__xidata_release_L1035_thm },
  { id := "c-wp-Python-crossinterp-c-copy-string-obj-raw-L1089"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_copy_string_obj_raw"]
    statement := "_copy_string_obj_raw satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/crossinterp.c:1089-1112"
    status := .proven
    prop := ``c_Python_crossinterp_c__copy_string_obj_raw_L1089_spec
    thm := some ``c_Python_crossinterp_c__copy_string_obj_raw_L1089_thm },
  { id := "c-wp-Python-crossinterp-c-format-TracebackException-L1175"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_format_TracebackException"]
    statement := "_format_TracebackException satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/crossinterp.c:1175-1200"
    status := .proven
    prop := ``c_Python_crossinterp_c__format_TracebackException_L1175_spec
    thm := some ``c_Python_crossinterp_c__format_TracebackException_L1175_thm },
  { id := "c-wp-Python-crossinterp-c-sharednsitem-apply-L2191"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharednsitem_apply"]
    statement := "_sharednsitem_apply satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/crossinterp.c:2191-2212"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharednsitem_apply_L2191_spec
    thm := some ``c_Python_crossinterp_c__sharednsitem_apply_L2191_thm },
  { id := "c-wp-Python-crossinterp-c-sharedns-check-counts-L2224"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharedns_check_counts"]
    statement := "_sharedns_check_counts satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/crossinterp.c:2224-2242"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharedns_check_counts_L2224_spec
    thm := some ``c_Python_crossinterp_c__sharedns_check_counts_L2224_thm },
  { id := "c-wp-Python-crossinterp-c-sharedns-alloc-L2300"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_sharedns_alloc"]
    statement := "_sharedns_alloc satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/crossinterp.c:2300-2333"
    status := .proven
    prop := ``c_Python_crossinterp_c__sharedns_alloc_L2300_spec
    thm := some ``c_Python_crossinterp_c__sharedns_alloc_L2300_thm },
  { id := "c-wp-Python-crossinterp-c-fill-sharedns-L2439"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_fill_sharedns"]
    statement := "_fill_sharedns satisfies universal fuel bounded-unroll postconditions on 4 loop path(s)"
    source := "Python/crossinterp.c:2439-2462"
    status := .proven
    prop := ``c_Python_crossinterp_c__fill_sharedns_L2439_spec
    thm := some ``c_Python_crossinterp_c__fill_sharedns_L2439_thm },
  { id := "c-wp-Python-crossinterp-c-destroy-sharedns-L2472"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_destroy_sharedns"]
    statement := "_destroy_sharedns satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/crossinterp.c:2472-2499"
    status := .proven
    prop := ``c_Python_crossinterp_c__destroy_sharedns_L2472_spec
    thm := some ``c_Python_crossinterp_c__destroy_sharedns_L2472_thm },
  { id := "c-wp-Python-crossinterp-c-apply-sharedns-L2502"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_apply_sharedns"]
    statement := "_apply_sharedns satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/crossinterp.c:2502-2510"
    status := .proven
    prop := ``c_Python_crossinterp_c__apply_sharedns_L2502_spec
    thm := some ``c_Python_crossinterp_c__apply_sharedns_L2502_thm },
  { id := "c-wp-Python-crossinterp-c-exit-session-L2613"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_exit_session"]
    statement := "_exit_session satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/crossinterp.c:2613-2645"
    status := .proven
    prop := ``c_Python_crossinterp_c__exit_session_L2613_spec
    thm := some ``c_Python_crossinterp_c__exit_session_L2613_thm },
  { id := "c-wp-Python-crossinterp-c-ensure-main-ns-L2937"
    pyFile := "Python/crossinterp.c"
    pyFns := ["_ensure_main_ns"]
    statement := "_ensure_main_ns satisfies exact postconditions on all 6 branch path(s)"
    source := "Python/crossinterp.c:2937-2967"
    status := .proven
    prop := ``c_Python_crossinterp_c__ensure_main_ns_L2937_spec
    thm := some ``c_Python_crossinterp_c__ensure_main_ns_L2937_thm },
  { id := "c-wp-Python-instrumentation-c-get-tools-for-instruction-L1104"
    pyFile := "Python/instrumentation.c"
    pyFns := ["get_tools_for_instruction"]
    statement := "get_tools_for_instruction satisfies exact postconditions on all 5 branch path(s)"
    source := "Python/instrumentation.c:1104-1131"
    status := .proven
    prop := ``c_Python_instrumentation_c_get_tools_for_instruction_L1104_spec
    thm := some ``c_Python_instrumentation_c_get_tools_for_instruction_L1104_thm },
  { id := "c-wp-Python-instrumentation-c-call-instrumentation-vector-L1175"
    pyFile := "Python/instrumentation.c"
    pyFns := ["call_instrumentation_vector"]
    statement := "call_instrumentation_vector satisfies universal fuel bounded-unroll postconditions on 3 loop path(s)"
    source := "Python/instrumentation.c:1175-1242"
    status := .proven
    prop := ``c_Python_instrumentation_c_call_instrumentation_vector_L1175_spec
    thm := some ``c_Python_instrumentation_c_call_instrumentation_vector_L1175_thm },
  { id := "c-wp-Python-instrumentation-c-Py-call-instrumentation-jump-L1272"
    pyFile := "Python/instrumentation.c"
    pyFns := ["_Py_call_instrumentation_jump"]
    statement := "_Py_call_instrumentation_jump satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/instrumentation.c:1272-1296"
    status := .proven
    prop := ``c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_spec
    thm := some ``c_Python_instrumentation_c__Py_call_instrumentation_jump_L1272_thm },
  { id := "c-wp-Python-instrumentation-c-initialize-line-tools-L1678"
    pyFile := "Python/instrumentation.c"
    pyFns := ["initialize_line_tools"]
    statement := "initialize_line_tools satisfies universal fuel bounded-unroll postconditions on 2 loop path(s)"
    source := "Python/instrumentation.c:1678-1688"
    status := .proven
    prop := ``c_Python_instrumentation_c_initialize_line_tools_L1678_spec
    thm := some ``c_Python_instrumentation_c_initialize_line_tools_L1678_thm }
]

end PyLean.CWP.CWave24e
