import PyLean.Registry
import PyLean.CWP.Syntax
import PyLean.CWP.Semantics
import PyLean.CWP.WP
import PyLean.CWP.WPTactic
import PyLean.CWP.WPExt

namespace PyLean.CWP.CWave20f

open PyLean.Registry PyLean.CWP

/-- Mirror of `Objects/descrobject.c:1131-1135` (`mappingproxy_keys`). -/
def c_Objects_descrobject_c_mappingproxy_keys_L1131_fn : CFunc :=
  { name := "mappingproxy_keys"
    pyFile := "Objects/descrobject.c"
    lineStart := 1131
    lineEnd := 1135
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "pp") "mapping"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_keys") "_ascii") "ob_base"))]))) }

def c_Objects_descrobject_c_mappingproxy_keys_L1131_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_keys_L1131_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "mapping"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_keys") "_ascii") "ob_base"))] h).1

theorem c_Objects_descrobject_c_mappingproxy_keys_L1131_thm : c_Objects_descrobject_c_mappingproxy_keys_L1131_spec := by unfold c_Objects_descrobject_c_mappingproxy_keys_L1131_spec c_Objects_descrobject_c_mappingproxy_keys_L1131_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1138-1142` (`mappingproxy_values`). -/
def c_Objects_descrobject_c_mappingproxy_values_L1138_fn : CFunc :=
  { name := "mappingproxy_values"
    pyFile := "Objects/descrobject.c"
    lineStart := 1138
    lineEnd := 1142
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "pp") "mapping"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_values") "_ascii") "ob_base"))]))) }

def c_Objects_descrobject_c_mappingproxy_values_L1138_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_values_L1138_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "mapping"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_values") "_ascii") "ob_base"))] h).1

theorem c_Objects_descrobject_c_mappingproxy_values_L1138_thm : c_Objects_descrobject_c_mappingproxy_values_L1138_spec := by unfold c_Objects_descrobject_c_mappingproxy_values_L1138_spec c_Objects_descrobject_c_mappingproxy_values_L1138_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1145-1149` (`mappingproxy_items`). -/
def c_Objects_descrobject_c_mappingproxy_items_L1145_fn : CFunc :=
  { name := "mappingproxy_items"
    pyFile := "Objects/descrobject.c"
    lineStart := 1145
    lineEnd := 1149
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "pp") "mapping"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_items") "_ascii") "ob_base"))]))) }

def c_Objects_descrobject_c_mappingproxy_items_L1145_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_items_L1145_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "mapping"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_items") "_ascii") "ob_base"))] h).1

theorem c_Objects_descrobject_c_mappingproxy_items_L1145_thm : c_Objects_descrobject_c_mappingproxy_items_L1145_spec := by unfold c_Objects_descrobject_c_mappingproxy_items_L1145_spec c_Objects_descrobject_c_mappingproxy_items_L1145_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1152-1156` (`mappingproxy_copy`). -/
def c_Objects_descrobject_c_mappingproxy_copy_L1152_fn : CFunc :=
  { name := "mappingproxy_copy"
    pyFile := "Objects/descrobject.c"
    lineStart := 1152
    lineEnd := 1156
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "pp") "mapping"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py_copy") "_ascii") "ob_base"))]))) }

def c_Objects_descrobject_c_mappingproxy_copy_L1152_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_copy_L1152_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "mapping"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py_copy") "_ascii") "ob_base"))] h).1

theorem c_Objects_descrobject_c_mappingproxy_copy_L1152_thm : c_Objects_descrobject_c_mappingproxy_copy_L1152_spec := by unfold c_Objects_descrobject_c_mappingproxy_copy_L1152_spec c_Objects_descrobject_c_mappingproxy_copy_L1152_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1159-1163` (`mappingproxy_reversed`). -/
def c_Objects_descrobject_c_mappingproxy_reversed_L1159_fn : CFunc :=
  { name := "mappingproxy_reversed"
    pyFile := "Objects/descrobject.c"
    lineStart := 1159
    lineEnd := 1163
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "pp" (.var "self")) (.ret (.call "PyObject_CallMethodNoArgs" [(.field (.var "pp") "mapping"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___reversed__") "_ascii") "ob_base"))]))) }

def c_Objects_descrobject_c_mappingproxy_reversed_L1159_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_mappingproxy_reversed_L1159_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "PyObject_CallMethodNoArgs" [(h.fields o_self "mapping"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___reversed__") "_ascii") "ob_base"))] h).1

theorem c_Objects_descrobject_c_mappingproxy_reversed_L1159_thm : c_Objects_descrobject_c_mappingproxy_reversed_L1159_spec := by unfold c_Objects_descrobject_c_mappingproxy_reversed_L1159_spec c_Objects_descrobject_c_mappingproxy_reversed_L1159_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1383-1390` (`wrapper_repr`). -/
def c_Objects_descrobject_c_wrapper_repr_L1383_fn : CFunc :=
  { name := "wrapper_repr"
    pyFile := "Objects/descrobject.c"
    lineStart := 1383
    lineEnd := 1390
    params := ["self"]
    body := (.seq (.assignLocal "wp" (.var "self")) (.ret (.call "PyUnicode_FromFormat" [(.str "<method-wrapper '%s' of %s object at %p>"), (.field (.field (.field (.var "wp") "descr") "d_base") "name"), (.field (.call "_Py_TYPE_impl" [(.field (.var "wp") "self")]) "tp_name"), (.field (.var "wp") "self")]))) }

def c_Objects_descrobject_c_wrapper_repr_L1383_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat),
    callCFuncRet c_Objects_descrobject_c_wrapper_repr_L1383_fn [(CVal.ptr o_self)] h = (defaultCEnv "PyUnicode_FromFormat" [(CVal.str "<method-wrapper '%s' of %s object at %p>"), (fieldVal h (fieldVal h (h.fields o_self "descr") "d_base") "name"), (fieldVal (defaultCEnv "_Py_TYPE_impl" [(h.fields o_self "self")] h).2 (defaultCEnv "_Py_TYPE_impl" [(h.fields o_self "self")] h).1 "tp_name"), ((defaultCEnv "_Py_TYPE_impl" [(h.fields o_self "self")] h).2.fields o_self "self")] (defaultCEnv "_Py_TYPE_impl" [(h.fields o_self "self")] h).2).1

theorem c_Objects_descrobject_c_wrapper_repr_L1383_thm : c_Objects_descrobject_c_wrapper_repr_L1383_spec := by unfold c_Objects_descrobject_c_wrapper_repr_L1383_spec c_Objects_descrobject_c_wrapper_repr_L1383_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1427-1431` (`wrapper_doc`). -/
def c_Objects_descrobject_c_wrapper_doc_L1427_fn : CFunc :=
  { name := "wrapper_doc"
    pyFile := "Objects/descrobject.c"
    lineStart := 1427
    lineEnd := 1431
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "wp" (.var "self")) (.ret (.call "_PyType_GetDocFromInternalDoc" [(.field (.field (.field (.var "wp") "descr") "d_base") "name"), (.field (.field (.field (.var "wp") "descr") "d_base") "doc")]))) }

def c_Objects_descrobject_c_wrapper_doc_L1427_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_wrapper_doc_L1427_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "_PyType_GetDocFromInternalDoc" [(fieldVal h (fieldVal h (h.fields o_self "descr") "d_base") "name"), (fieldVal h (fieldVal h (h.fields o_self "descr") "d_base") "doc")] h).1

theorem c_Objects_descrobject_c_wrapper_doc_L1427_thm : c_Objects_descrobject_c_wrapper_doc_L1427_spec := by unfold c_Objects_descrobject_c_wrapper_doc_L1427_spec c_Objects_descrobject_c_wrapper_doc_L1427_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1434-1439` (`wrapper_text_signature`). -/
def c_Objects_descrobject_c_wrapper_text_signature_L1434_fn : CFunc :=
  { name := "wrapper_text_signature"
    pyFile := "Objects/descrobject.c"
    lineStart := 1434
    lineEnd := 1439
    params := ["self", "_unused_ignored"]
    body := (.seq (.assignLocal "wp" (.var "self")) (.ret (.call "_PyType_GetTextSignatureFromInternalDoc" [(.field (.field (.field (.var "wp") "descr") "d_base") "name"), (.field (.field (.field (.var "wp") "descr") "d_base") "doc"), (.int 0)]))) }

def c_Objects_descrobject_c_wrapper_text_signature_L1434_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a__unused_ignored : CVal),
    callCFuncRet c_Objects_descrobject_c_wrapper_text_signature_L1434_fn [(CVal.ptr o_self), a__unused_ignored] h = (defaultCEnv "_PyType_GetTextSignatureFromInternalDoc" [(fieldVal h (fieldVal h (h.fields o_self "descr") "d_base") "name"), (fieldVal h (fieldVal h (h.fields o_self "descr") "d_base") "doc"), (CVal.int 0)] h).1

theorem c_Objects_descrobject_c_wrapper_text_signature_L1434_thm : c_Objects_descrobject_c_wrapper_text_signature_L1434_spec := by unfold c_Objects_descrobject_c_wrapper_text_signature_L1434_spec c_Objects_descrobject_c_wrapper_text_signature_L1434_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1512-1529` (`PyWrapper_New`). -/
def c_Objects_descrobject_c_PyWrapper_New_L1512_fn : CFunc :=
  { name := "PyWrapper_New"
    pyFile := "Objects/descrobject.c"
    lineStart := 1512
    lineEnd := 1529
    params := ["d", "self"]
    body := (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.assignLocal "descr" (.var "d")) (.seq (.exprStmt (.opaque "unop___extension__" [(.opaque "stmt_expr" [])])) (.seq (.callAssign "wp" "_PyObject_GC_New" [(.unop .addr (.var "_PyMethodWrapper_Type"))]) (.seq (.ifElse (.binop .ne (.var "wp") (.int 0)) (.seq (.assignField (.var "wp") "descr" (.call "_Py_NewRef" [(.var "descr")])) (.seq (.assignField (.var "wp") "self" (.call "_Py_NewRef" [(.var "self")])) (.exprStmt (.call "_PyObject_GC_TRACK" [(.str "/tmp/cpython-3.15.2-build/Python-3.15.2/Objects/descrobject.c"), (.int 1526), (.var "wp")])))) .nop) (.ret (.var "wp"))))))) }

def c_Objects_descrobject_c_PyWrapper_New_L1512_spec : Prop :=
  ∀ (h : CHeap) (a_d : CVal) (a_self : CVal),
    (((evalBinOp .ne (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_PyWrapper_New_L1512_fn [a_d, a_self] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1)) ∧
    (((evalBinOp .ne (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_PyWrapper_New_L1512_fn [a_d, a_self] h = (defaultCEnv "_PyObject_GC_New" [(evalUnOp .addr CVal.null)] h).1))

theorem c_Objects_descrobject_c_PyWrapper_New_L1512_thm : c_Objects_descrobject_c_PyWrapper_New_L1512_spec := by unfold c_Objects_descrobject_c_PyWrapper_New_L1512_spec c_Objects_descrobject_c_PyWrapper_New_L1512_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1671-1682` (`property_name`). -/
def c_Objects_descrobject_c_property_name_L1671_fn : CFunc :=
  { name := "property_name"
    pyFile := "Objects/descrobject.c"
    lineStart := 1671
    lineEnd := 1682
    params := ["prop", "name"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "prop") "prop_name") (.int 0)) (.seq (.exprStmt (.call "_Py_NewRef" [(.field (.var "prop") "prop_name")])) (.ret (.int 1))) .nop) (.seq (.ifElse (.binop .eq (.field (.var "prop") "prop_get") (.int 0)) (.seq (.exprStmt (.int 0)) (.ret (.int 0))) .nop) (.ret (.call "PyObject_GetOptionalAttr" [(.field (.var "prop") "prop_get"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "identifiers") "_py___name__") "_ascii") "ob_base")), (.var "name")])))) }

def c_Objects_descrobject_c_property_name_L1671_spec : Prop :=
  ∀ (h : CHeap) (o_prop : Nat) (a_name : CVal),
    (((evalBinOp .ne (h.fields o_prop "prop_name") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_property_name_L1671_fn [(CVal.ptr o_prop), a_name] h = (CVal.int 1))) ∧
    (((evalBinOp .ne (h.fields o_prop "prop_name") (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_prop "prop_get") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_property_name_L1671_fn [(CVal.ptr o_prop), a_name] h = (CVal.int 0))) ∧
    (((evalBinOp .ne (h.fields o_prop "prop_name") (CVal.int 0))).truthy = false → ((evalBinOp .eq (h.fields o_prop "prop_get") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_property_name_L1671_fn [(CVal.ptr o_prop), a_name] h = (defaultCEnv "PyObject_GetOptionalAttr" [(h.fields o_prop "prop_get"), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "identifiers") "_py___name__") "_ascii") "ob_base")), a_name] h).1))

theorem c_Objects_descrobject_c_property_name_L1671_thm : c_Objects_descrobject_c_property_name_L1671_spec := by unfold c_Objects_descrobject_c_property_name_L1671_spec c_Objects_descrobject_c_property_name_L1671_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:243-259` (`getset_set`). -/
def c_Objects_descrobject_c_getset_set_L243_fn : CFunc :=
  { name := "getset_set"
    pyFile := "Objects/descrobject.c"
    lineStart := 243
    lineEnd := 259
    params := ["self", "obj", "value"]
    body := (.seq (.assignLocal "descr" (.var "self")) (.seq (.ifElse (.binop .lt (.call "descr_setcheck" [(.var "descr"), (.var "obj"), (.var "value")]) (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.ifElse (.binop .ne (.field (.field (.var "descr") "d_getset") "set") (.int 0)) (.ret (.call "set" [(.var "obj"), (.var "value"), (.field (.field (.var "descr") "d_getset") "closure")])) .nop) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_AttributeError"), (.str "attribute '%V' of '%.100s' objects is not writable"), (.call "descr_name" [(.var "descr")]), (.str "?"), (.field (.field (.var "descr") "d_type") "tp_name")])) (.ret (.unop .neg (.int 1))))))) }

def c_Objects_descrobject_c_getset_set_L243_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_obj : CVal) (a_value : CVal),
    (((evalBinOp .lt (defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_getset_set_L243_fn [(CVal.ptr o_self), a_obj, a_value] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .lt (defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).2 ((defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).2.fields o_self "d_getset") "set") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_getset_set_L243_fn [(CVal.ptr o_self), a_obj, a_value] h = (defaultCEnv "set" [a_obj, a_value, (fieldVal (defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).2 ((defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).2.fields o_self "d_getset") "closure")] (defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).2).1)) ∧
    (((evalBinOp .lt (defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .ne (fieldVal (defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).2 ((defaultCEnv "descr_setcheck" [(CVal.ptr o_self), a_obj, a_value] h).2.fields o_self "d_getset") "set") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Objects_descrobject_c_getset_set_L243_fn [(CVal.ptr o_self), a_obj, a_value] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_getset_set_L243_fn [(CVal.ptr o_self), a_obj, a_value] h = (evalUnOp .neg (CVal.int 1))))

theorem c_Objects_descrobject_c_getset_set_L243_thm : c_Objects_descrobject_c_getset_set_L243_spec := by unfold c_Objects_descrobject_c_getset_set_L243_spec c_Objects_descrobject_c_getset_set_L243_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:515-533` (`wrapperdescr_raw_call`). -/
def c_Objects_descrobject_c_wrapperdescr_raw_call_L515_fn : CFunc :=
  { name := "wrapperdescr_raw_call"
    pyFile := "Objects/descrobject.c"
    lineStart := 515
    lineEnd := 533
    params := ["descr", "self", "args", "kwds"]
    body := (.seq (.assignLocal "wrapper" (.field (.field (.var "descr") "d_base") "wrapper")) (.seq (.ifElse (.binop .band (.field (.field (.var "descr") "d_base") "flags") (.int 1)) (.seq (.assignLocal "wk" (.var "wrapper")) (.ret (.call "indirect_call" [(.var "self"), (.var "args"), (.field (.var "descr") "d_wrapped"), (.var "kwds")]))) .nop) (.seq (.ifElse (.binop .and (.binop .ne (.var "kwds") (.int 0)) (.binop .or (.unop .not (.call "PyType_HasFeature" [(.call "_Py_TYPE_impl" [(.var "kwds")]), (.binop .shl (.int 1) (.int 29))])) (.binop .ne (.call "PyDict_GET_SIZE" [(.var "kwds")]) (.int 0)))) (.seq (.exprStmt (.call "PyErr_Format" [(.var "PyExc_TypeError"), (.str "wrapper %s() takes no keyword arguments"), (.field (.field (.var "descr") "d_base") "name")])) (.ret (.int 0))) .nop) (.ret (.call "indirect_call" [(.var "self"), (.var "args"), (.field (.var "descr") "d_wrapped")]))))) }

def c_Objects_descrobject_c_wrapperdescr_raw_call_L515_spec : Prop :=
  ∀ (h : CHeap) (o_descr : Nat) (a_self : CVal) (a_args : CVal) (a_kwds : CVal),
    (((evalBinOp .band (fieldVal h (h.fields o_descr "d_base") "flags") (CVal.int 1))).truthy = true → (callCFuncRet c_Objects_descrobject_c_wrapperdescr_raw_call_L515_fn [(CVal.ptr o_descr), a_self, a_args, a_kwds] h = (defaultCEnv "indirect_call" [a_self, a_args, (h.fields o_descr "d_wrapped"), a_kwds] h).1)) ∧
    (((evalBinOp .band (fieldVal h (h.fields o_descr "d_base") "flags") (CVal.int 1))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwds (CVal.int 0)) (evalBinOp .or (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_kwds] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_kwds] h).2).1) (evalBinOp .ne (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_kwds] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_kwds] h).2).2).1 (CVal.int 0))))).truthy = true → ((callCFuncHeap c_Objects_descrobject_c_wrapperdescr_raw_call_L515_fn [(CVal.ptr o_descr), a_self, a_args, a_kwds] h).exc.isSome = true ∧ callCFuncRet c_Objects_descrobject_c_wrapperdescr_raw_call_L515_fn [(CVal.ptr o_descr), a_self, a_args, a_kwds] h = (CVal.int 0))) ∧
    (((evalBinOp .band (fieldVal h (h.fields o_descr "d_base") "flags") (CVal.int 1))).truthy = false → ((evalBinOp .and (evalBinOp .ne a_kwds (CVal.int 0)) (evalBinOp .or (evalUnOp .not (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_kwds] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_kwds] h).2).1) (evalBinOp .ne (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_kwds] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_kwds] h).2).2).1 (CVal.int 0))))).truthy = false → (callCFuncRet c_Objects_descrobject_c_wrapperdescr_raw_call_L515_fn [(CVal.ptr o_descr), a_self, a_args, a_kwds] h = (defaultCEnv "indirect_call" [a_self, a_args, ((defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_kwds] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_kwds] h).2).2).2.fields o_descr "d_wrapped")] (defaultCEnv "PyDict_GET_SIZE" [a_kwds] (defaultCEnv "PyType_HasFeature" [(defaultCEnv "_Py_TYPE_impl" [a_kwds] h).1, (evalBinOp .shl (CVal.int 1) (CVal.int 29))] (defaultCEnv "_Py_TYPE_impl" [a_kwds] h).2).2).2).1))

theorem c_Objects_descrobject_c_wrapperdescr_raw_call_L515_thm : c_Objects_descrobject_c_wrapperdescr_raw_call_L515_spec := by unfold c_Objects_descrobject_c_wrapperdescr_raw_call_L515_spec c_Objects_descrobject_c_wrapperdescr_raw_call_L515_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:584-590` (`method_get_text_signature`). -/
def c_Objects_descrobject_c_method_get_text_signature_L584_fn : CFunc :=
  { name := "method_get_text_signature"
    pyFile := "Objects/descrobject.c"
    lineStart := 584
    lineEnd := 590
    params := ["_descr", "closure"]
    body := (.seq (.assignLocal "descr" (.var "_descr")) (.ret (.call "_PyType_GetTextSignatureFromInternalDoc" [(.field (.field (.var "descr") "d_method") "ml_name"), (.field (.field (.var "descr") "d_method") "ml_doc"), (.field (.field (.var "descr") "d_method") "ml_flags")]))) }

def c_Objects_descrobject_c_method_get_text_signature_L584_spec : Prop :=
  ∀ (h : CHeap) (o__descr : Nat) (a_closure : CVal),
    callCFuncRet c_Objects_descrobject_c_method_get_text_signature_L584_fn [(CVal.ptr o__descr), a_closure] h = (defaultCEnv "_PyType_GetTextSignatureFromInternalDoc" [(fieldVal h (h.fields o__descr "d_method") "ml_name"), (fieldVal h (h.fields o__descr "d_method") "ml_doc"), (fieldVal h (h.fields o__descr "d_method") "ml_flags")] h).1

theorem c_Objects_descrobject_c_method_get_text_signature_L584_thm : c_Objects_descrobject_c_method_get_text_signature_L584_spec := by unfold c_Objects_descrobject_c_method_get_text_signature_L584_spec c_Objects_descrobject_c_method_get_text_signature_L584_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:656-663` (`member_get_doc`). -/
def c_Objects_descrobject_c_member_get_doc_L656_fn : CFunc :=
  { name := "member_get_doc"
    pyFile := "Objects/descrobject.c"
    lineStart := 656
    lineEnd := 663
    params := ["_descr", "closure"]
    body := (.seq (.assignLocal "descr" (.var "_descr")) (.seq (.ifElse (.binop .eq (.field (.field (.var "descr") "d_member") "doc") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "PyUnicode_FromString" [(.field (.field (.var "descr") "d_member") "doc")])))) }

def c_Objects_descrobject_c_member_get_doc_L656_spec : Prop :=
  ∀ (h : CHeap) (o__descr : Nat) (a_closure : CVal),
    (((evalBinOp .eq (fieldVal h (h.fields o__descr "d_member") "doc") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_member_get_doc_L656_fn [(CVal.ptr o__descr), a_closure] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o__descr "d_member") "doc") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_member_get_doc_L656_fn [(CVal.ptr o__descr), a_closure] h = (defaultCEnv "PyUnicode_FromString" [(fieldVal h (h.fields o__descr "d_member") "doc")] h).1))

theorem c_Objects_descrobject_c_member_get_doc_L656_thm : c_Objects_descrobject_c_member_get_doc_L656_spec := by unfold c_Objects_descrobject_c_member_get_doc_L656_spec c_Objects_descrobject_c_member_get_doc_L656_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:672-679` (`getset_get_doc`). -/
def c_Objects_descrobject_c_getset_get_doc_L672_fn : CFunc :=
  { name := "getset_get_doc"
    pyFile := "Objects/descrobject.c"
    lineStart := 672
    lineEnd := 679
    params := ["self", "closure"]
    body := (.seq (.assignLocal "descr" (.var "self")) (.seq (.ifElse (.binop .eq (.field (.field (.var "descr") "d_getset") "doc") (.int 0)) (.ret (.unop .addr (.opaque "Py_None" []))) .nop) (.ret (.call "PyUnicode_FromString" [(.field (.field (.var "descr") "d_getset") "doc")])))) }

def c_Objects_descrobject_c_getset_get_doc_L672_spec : Prop :=
  ∀ (h : CHeap) (o_self : Nat) (a_closure : CVal),
    (((evalBinOp .eq (fieldVal h (h.fields o_self "d_getset") "doc") (CVal.int 0))).truthy = true → (callCFuncRet c_Objects_descrobject_c_getset_get_doc_L672_fn [(CVal.ptr o_self), a_closure] h = (evalUnOp .addr (CVal.opaque "Py_None" [])))) ∧
    (((evalBinOp .eq (fieldVal h (h.fields o_self "d_getset") "doc") (CVal.int 0))).truthy = false → (callCFuncRet c_Objects_descrobject_c_getset_get_doc_L672_fn [(CVal.ptr o_self), a_closure] h = (defaultCEnv "PyUnicode_FromString" [(fieldVal h (h.fields o_self "d_getset") "doc")] h).1))

theorem c_Objects_descrobject_c_getset_get_doc_L672_thm : c_Objects_descrobject_c_getset_get_doc_L672_spec := by unfold c_Objects_descrobject_c_getset_get_doc_L672_spec c_Objects_descrobject_c_getset_get_doc_L672_fn; c_wp_ext

/-- Mirror of `Objects/descrobject.c:1065-1074` (`mappingproxy_or`). -/
def c_Objects_descrobject_c_mappingproxy_or_L1065_fn : CFunc :=
  { name := "mappingproxy_or"
    pyFile := "Objects/descrobject.c"
    lineStart := 1065
    lineEnd := 1074
    params := ["left", "right"]
    body := (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "left"), (.unop .addr (.var "PyDictProxy_Type"))]) (.assignLocal "left" (.field (.var "left") "mapping")) .nop) (.seq (.ifElse (.call "PyObject_TypeCheck" [(.var "right"), (.unop .addr (.var "PyDictProxy_Type"))]) (.assignLocal "right" (.field (.var "right") "mapping")) .nop) (.ret (.call "PyNumber_Or" [(.var "left"), (.var "right")])))) }

def c_Objects_descrobject_c_mappingproxy_or_L1065_spec : Prop :=
  ∀ (h : CHeap) (o_left : Nat) (o_right : Nat),
    (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).1).truthy = true → (callCFuncRet c_Objects_descrobject_c_mappingproxy_or_L1065_fn [(CVal.ptr o_left), (CVal.ptr o_right)] h = (defaultCEnv "PyNumber_Or" [((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2.fields o_left "mapping"), ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).2.fields o_right "mapping")] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).2).1)) ∧
    (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).1).truthy = true → ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).1).truthy = false → (callCFuncRet c_Objects_descrobject_c_mappingproxy_or_L1065_fn [(CVal.ptr o_left), (CVal.ptr o_right)] h = (defaultCEnv "PyNumber_Or" [((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2.fields o_left "mapping"), (CVal.ptr o_right)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).2).1)) ∧
    (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).1).truthy = true → (callCFuncRet c_Objects_descrobject_c_mappingproxy_or_L1065_fn [(CVal.ptr o_left), (CVal.ptr o_right)] h = (defaultCEnv "PyNumber_Or" [(CVal.ptr o_left), ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).2.fields o_right "mapping")] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).2).1)) ∧
    (((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).1).truthy = false → ((defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).1).truthy = false → (callCFuncRet c_Objects_descrobject_c_mappingproxy_or_L1065_fn [(CVal.ptr o_left), (CVal.ptr o_right)] h = (defaultCEnv "PyNumber_Or" [(CVal.ptr o_left), (CVal.ptr o_right)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_right), (evalUnOp .addr CVal.null)] (defaultCEnv "PyObject_TypeCheck" [(CVal.ptr o_left), (evalUnOp .addr CVal.null)] h).2).2).1))

theorem c_Objects_descrobject_c_mappingproxy_or_L1065_thm : c_Objects_descrobject_c_mappingproxy_or_L1065_spec := by unfold c_Objects_descrobject_c_mappingproxy_or_L1065_spec c_Objects_descrobject_c_mappingproxy_or_L1065_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:1880-1887` (`const_folding_safe_mod`). -/
def c_Python_flowgraph_c_const_folding_safe_mod_L1880_fn : CFunc :=
  { name := "const_folding_safe_mod"
    pyFile := "Python/flowgraph.c"
    lineStart := 1880
    lineEnd := 1887
    params := ["v", "w"]
    body := (.seq (.ifElse (.binop .or (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 28))]) (.call "PyType_HasFeature" [(.call "__cwp_Py_TYPE" [(.var "v")]), (.binop .shl (.int 1) (.int 27))])) (.ret (.int 0)) .nop) (.ret (.call "PyNumber_Remainder" [(.var "v"), (.var "w")]))) }

def c_Python_flowgraph_c_const_folding_safe_mod_L1880_spec : Prop :=
  ∀ (h : CHeap) (o_v : Nat) (a_w : CVal),
    (((evalBinOp .or (defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).1 (defaultCEnv "PyType_HasFeature" [((defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] (defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).1)).truthy = true → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_mod_L1880_fn [(CVal.ptr o_v), a_w] h = (CVal.int 0))) ∧
    (((evalBinOp .or (defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).1 (defaultCEnv "PyType_HasFeature" [((defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] (defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).1)).truthy = false → (callCFuncRet c_Python_flowgraph_c_const_folding_safe_mod_L1880_fn [(CVal.ptr o_v), a_w] h = (defaultCEnv "PyNumber_Remainder" [(CVal.ptr o_v), a_w] (defaultCEnv "PyType_HasFeature" [((defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 27))] (defaultCEnv "PyType_HasFeature" [(h.fields o_v "__type__"), (evalBinOp .shl (CVal.int 1) (CVal.int 28))] h).2).2).1))

theorem c_Python_flowgraph_c_const_folding_safe_mod_L1880_thm : c_Python_flowgraph_c_const_folding_safe_mod_L1880_spec := by unfold c_Python_flowgraph_c_const_folding_safe_mod_L1880_spec c_Python_flowgraph_c_const_folding_safe_mod_L1880_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:1993-2032` (`eval_const_unaryop`). -/
def c_Python_flowgraph_c_eval_const_unaryop_L1993_fn : CFunc :=
  { name := "eval_const_unaryop"
    pyFile := "Python/flowgraph.c"
    lineStart := 1993
    lineEnd := 2032
    params := ["operand", "opcode", "oparg"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "operand") (.int 0))])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .or (.binop .or (.binop .eq (.var "opcode") (.int 39)) (.binop .eq (.var "opcode") (.int 38))) (.binop .eq (.var "opcode") (.int 40))) (.binop .and (.binop .eq (.var "opcode") (.int 51)) (.binop .eq (.var "oparg") (.int 5))))])) (.seq (.switch (.var "opcode") [(39, (.callAssign "result" "PyNumber_Negative" [(.var "operand")])), (38, (.seq (.ifElse (.call "__cwp_Py_IS_TYPE" [(.var "operand"), (.unop .addr (.var "PyBool_Type"))]) (.ret (.int 0)) .nop) (.callAssign "result" "PyNumber_Invert" [(.var "operand")]))), (40, (.seq (.callAssign "r" "PyObject_IsTrue" [(.var "operand")]) (.seq (.ifElse (.binop .lt (.var "r") (.int 0)) (.ret (.int 0)) .nop) (.callAssign "result" "PyBool_FromLong" [(.unop .not (.var "r"))])))), (51, (.seq (.ifElse (.binop .ne (.var "oparg") (.int 5)) (.exprStmt (.call "__cwp_Py_UNREACHABLE" [])) .nop) (.callAssign "result" "PyNumber_Positive" [(.var "operand")])))] (.exprStmt (.call "__cwp_Py_UNREACHABLE" []))) (.ret (.var "result"))))) }

def c_Python_flowgraph_c_eval_const_unaryop_L1993_spec : Prop :=
  ∀ (h : CHeap) (o_operand : Nat) (i_opcode : Int) (a_oparg : CVal),
    (i_opcode = 39 → (callCFuncRet c_Python_flowgraph_c_eval_const_unaryop_L1993_fn [(CVal.ptr o_operand), (CVal.int i_opcode), a_oparg] h = (defaultCEnv "PyNumber_Negative" [(CVal.ptr o_operand)] h).1)) ∧
    (i_opcode = 38 → ((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_operand), (evalUnOp .addr CVal.null)] h).1).truthy = true → (callCFuncRet c_Python_flowgraph_c_eval_const_unaryop_L1993_fn [(CVal.ptr o_operand), (CVal.int i_opcode), a_oparg] h = (CVal.int 0))) ∧
    (i_opcode = 38 → ((defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_operand), (evalUnOp .addr CVal.null)] h).1).truthy = false → (callCFuncRet c_Python_flowgraph_c_eval_const_unaryop_L1993_fn [(CVal.ptr o_operand), (CVal.int i_opcode), a_oparg] h = (defaultCEnv "PyNumber_Invert" [(CVal.ptr o_operand)] (defaultCEnv "__cwp_Py_IS_TYPE" [(CVal.ptr o_operand), (evalUnOp .addr CVal.null)] h).2).1)) ∧
    (i_opcode = 40 → ((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [(CVal.ptr o_operand)] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_eval_const_unaryop_L1993_fn [(CVal.ptr o_operand), (CVal.int i_opcode), a_oparg] h = (CVal.int 0))) ∧
    (i_opcode = 40 → ((evalBinOp .lt (defaultCEnv "PyObject_IsTrue" [(CVal.ptr o_operand)] h).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_eval_const_unaryop_L1993_fn [(CVal.ptr o_operand), (CVal.int i_opcode), a_oparg] h = (defaultCEnv "PyBool_FromLong" [(evalUnOp .not (defaultCEnv "PyObject_IsTrue" [(CVal.ptr o_operand)] h).1)] (defaultCEnv "PyObject_IsTrue" [(CVal.ptr o_operand)] h).2).1)) ∧
    (i_opcode = 51 → ((evalBinOp .ne a_oparg (CVal.int 5))).truthy = true → (callCFuncRet c_Python_flowgraph_c_eval_const_unaryop_L1993_fn [(CVal.ptr o_operand), (CVal.int i_opcode), a_oparg] h = (defaultCEnv "PyNumber_Positive" [(CVal.ptr o_operand)] h).1)) ∧
    (i_opcode = 51 → ((evalBinOp .ne a_oparg (CVal.int 5))).truthy = false → (callCFuncRet c_Python_flowgraph_c_eval_const_unaryop_L1993_fn [(CVal.ptr o_operand), (CVal.int i_opcode), a_oparg] h = (defaultCEnv "PyNumber_Positive" [(CVal.ptr o_operand)] h).1)) ∧
    ((i_opcode == 39) = false → (i_opcode == 38) = false → (i_opcode == 40) = false → (i_opcode == 51) = false → (callCFuncRet c_Python_flowgraph_c_eval_const_unaryop_L1993_fn [(CVal.ptr o_operand), (CVal.int i_opcode), a_oparg] h = CVal.null))

theorem c_Python_flowgraph_c_eval_const_unaryop_L1993_thm : c_Python_flowgraph_c_eval_const_unaryop_L1993_spec := by unfold c_Python_flowgraph_c_eval_const_unaryop_L1993_spec c_Python_flowgraph_c_eval_const_unaryop_L1993_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:2770-2776` (`ref_stack_pop`). -/
def c_Python_flowgraph_c_ref_stack_pop_L2770_fn : CFunc :=
  { name := "ref_stack_pop"
    pyFile := "Python/flowgraph.c"
    lineStart := 2770
    lineEnd := 2776
    params := ["stack"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "stack") "size") (.int 0))])) (.seq (.assignField (.var "stack") "size" (.binop .sub (.field (.var "stack") "size") (.int 1))) (.seq (.assignLocal "r" (.index (.field (.var "stack") "refs") (.field (.var "stack") "size"))) (.ret (.var "r"))))) }

def c_Python_flowgraph_c_ref_stack_pop_L2770_spec : Prop :=
  ∀ (h : CHeap) (o_stack : Nat),
    (callCFuncHeap c_Python_flowgraph_c_ref_stack_pop_L2770_fn [(CVal.ptr o_stack)] h).fields o_stack "size" = (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1)) ∧
    (∀ f' : String, f' ≠ "size" → (callCFuncHeap c_Python_flowgraph_c_ref_stack_pop_L2770_fn [(CVal.ptr o_stack)] h).fields o_stack f' = h.fields o_stack f') ∧
    callCFuncRet c_Python_flowgraph_c_ref_stack_pop_L2770_fn [(CVal.ptr o_stack)] h = (indexVal (h.setField o_stack "size" (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1))) ((h.setField o_stack "size" (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1))).fields o_stack "refs") ((h.setField o_stack "size" (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1))).fields o_stack "size"))

theorem c_Python_flowgraph_c_ref_stack_pop_L2770_thm : c_Python_flowgraph_c_ref_stack_pop_L2770_spec := by unfold c_Python_flowgraph_c_ref_stack_pop_L2770_spec c_Python_flowgraph_c_ref_stack_pop_L2770_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:2779-2786` (`ref_stack_swap_top`). -/
def c_Python_flowgraph_c_ref_stack_swap_top_L2779_fn : CFunc :=
  { name := "ref_stack_swap_top"
    pyFile := "Python/flowgraph.c"
    lineStart := 2779
    lineEnd := 2786
    params := ["stack", "off"]
    body := (.seq (.assignLocal "idx" (.binop .sub (.field (.var "stack") "size") (.var "off"))) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.var "idx") (.int 0)) (.binop .lt (.var "idx") (.field (.var "stack") "size")))])) (.seq (.assignLocal "tmp" (.index (.field (.var "stack") "refs") (.var "idx"))) (.seq (.assignIndex (.field (.var "stack") "refs") (.var "idx") (.index (.field (.var "stack") "refs") (.binop .sub (.field (.var "stack") "size") (.int 1)))) (.assignIndex (.field (.var "stack") "refs") (.binop .sub (.field (.var "stack") "size") (.int 1)) (.var "tmp")))))) }

def c_Python_flowgraph_c_ref_stack_swap_top_L2779_spec : Prop :=
  ∀ (h : CHeap) (o_stack : Nat) (a_off : CVal),
    (callCFuncHeap c_Python_flowgraph_c_ref_stack_swap_top_L2779_fn [(CVal.ptr o_stack), a_off] h).fields = ((setIndexVal (setIndexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") a_off) (indexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1)))) ((setIndexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") a_off) (indexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1)))).fields o_stack "refs") (evalBinOp .sub ((setIndexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") a_off) (indexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1)))).fields o_stack "size") (CVal.int 1)) (indexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") a_off)))).fields ∧
    (callCFuncHeap c_Python_flowgraph_c_ref_stack_swap_top_L2779_fn [(CVal.ptr o_stack), a_off] h).exc = ((setIndexVal (setIndexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") a_off) (indexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1)))) ((setIndexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") a_off) (indexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1)))).fields o_stack "refs") (evalBinOp .sub ((setIndexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") a_off) (indexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") (CVal.int 1)))).fields o_stack "size") (CVal.int 1)) (indexVal h (h.fields o_stack "refs") (evalBinOp .sub (h.fields o_stack "size") a_off)))).exc

theorem c_Python_flowgraph_c_ref_stack_swap_top_L2779_thm : c_Python_flowgraph_c_ref_stack_swap_top_L2779_spec := by unfold c_Python_flowgraph_c_ref_stack_swap_top_L2779_spec c_Python_flowgraph_c_ref_stack_swap_top_L2779_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:2802-2810` (`ref_stack_fini`). -/
def c_Python_flowgraph_c_ref_stack_fini_L2802_fn : CFunc :=
  { name := "ref_stack_fini"
    pyFile := "Python/flowgraph.c"
    lineStart := 2802
    lineEnd := 2810
    params := ["stack"]
    body := (.seq (.ifElse (.binop .ne (.field (.var "stack") "refs") (.int 0)) (.exprStmt (.call "PyMem_Free" [(.field (.var "stack") "refs")])) .nop) (.seq (.assignField (.var "stack") "refs" (.int 0)) (.seq (.assignField (.var "stack") "capacity" (.int 0)) (.assignField (.var "stack") "size" (.int 0))))) }

def c_Python_flowgraph_c_ref_stack_fini_L2802_spec : Prop :=
  ∀ (h : CHeap) (o_stack : Nat),
    (((evalBinOp .ne (h.fields o_stack "refs") (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_ref_stack_fini_L2802_fn [(CVal.ptr o_stack)] h).fields o_stack "refs" = (CVal.int 0) ∧ (callCFuncHeap c_Python_flowgraph_c_ref_stack_fini_L2802_fn [(CVal.ptr o_stack)] h).fields o_stack "capacity" = (CVal.int 0) ∧ (callCFuncHeap c_Python_flowgraph_c_ref_stack_fini_L2802_fn [(CVal.ptr o_stack)] h).fields o_stack "size" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "capacity" → f' ≠ "refs" → f' ≠ "size" → (callCFuncHeap c_Python_flowgraph_c_ref_stack_fini_L2802_fn [(CVal.ptr o_stack)] h).fields o_stack f' = h.fields o_stack f'))) ∧
    (((evalBinOp .ne (h.fields o_stack "refs") (CVal.int 0))).truthy = false → ((callCFuncHeap c_Python_flowgraph_c_ref_stack_fini_L2802_fn [(CVal.ptr o_stack)] h).fields o_stack "refs" = (CVal.int 0) ∧ (callCFuncHeap c_Python_flowgraph_c_ref_stack_fini_L2802_fn [(CVal.ptr o_stack)] h).fields o_stack "capacity" = (CVal.int 0) ∧ (callCFuncHeap c_Python_flowgraph_c_ref_stack_fini_L2802_fn [(CVal.ptr o_stack)] h).fields o_stack "size" = (CVal.int 0) ∧ (∀ f' : String, f' ≠ "capacity" → f' ≠ "refs" → f' ≠ "size" → (callCFuncHeap c_Python_flowgraph_c_ref_stack_fini_L2802_fn [(CVal.ptr o_stack)] h).fields o_stack f' = h.fields o_stack f')))

theorem c_Python_flowgraph_c_ref_stack_fini_L2802_thm : c_Python_flowgraph_c_ref_stack_fini_L2802_spec := by unfold c_Python_flowgraph_c_ref_stack_fini_L2802_spec c_Python_flowgraph_c_ref_stack_fini_L2802_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:2834-2840` (`store_local`). -/
def c_Python_flowgraph_c_store_local_L2834_fn : CFunc :=
  { name := "store_local"
    pyFile := "Python/flowgraph.c"
    lineStart := 2834
    lineEnd := 2840
    params := ["instr_flags", "refs", "local", "r"]
    body := (.seq (.exprStmt (.call "kill_local" [(.var "instr_flags"), (.var "refs"), (.var "local")])) (.ifElse (.binop .ne (.field (.var "r") "instr") (.unop .neg (.int 1))) (.assignIndex (.var "instr_flags") (.field (.var "r") "instr") (.binop .bor (.index (.var "instr_flags") (.field (.var "r") "instr")) (.int 2))) .nop)) }

def c_Python_flowgraph_c_store_local_L2834_spec : Prop :=
  ∀ (h : CHeap) (o_instr_flags : Nat) (a_refs : CVal) (a_local : CVal) (o_r : Nat),
    (((evalBinOp .ne ((defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2.fields o_r "instr") (evalUnOp .neg (CVal.int 1)))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_store_local_L2834_fn [(CVal.ptr o_instr_flags), a_refs, a_local, (CVal.ptr o_r)] h).fields = ((setIndexVal (defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2 (CVal.ptr o_instr_flags) ((defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2.fields o_r "instr") (evalBinOp .bor (indexVal (defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2 (CVal.ptr o_instr_flags) ((defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2.fields o_r "instr")) (CVal.int 2)))).fields ∧ (callCFuncHeap c_Python_flowgraph_c_store_local_L2834_fn [(CVal.ptr o_instr_flags), a_refs, a_local, (CVal.ptr o_r)] h).exc = ((setIndexVal (defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2 (CVal.ptr o_instr_flags) ((defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2.fields o_r "instr") (evalBinOp .bor (indexVal (defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2 (CVal.ptr o_instr_flags) ((defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2.fields o_r "instr")) (CVal.int 2)))).exc)) ∧
    (((evalBinOp .ne ((defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2.fields o_r "instr") (evalUnOp .neg (CVal.int 1)))).truthy = false → ((callCFuncHeap c_Python_flowgraph_c_store_local_L2834_fn [(CVal.ptr o_instr_flags), a_refs, a_local, (CVal.ptr o_r)] h).fields = ((defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2).fields ∧ (callCFuncHeap c_Python_flowgraph_c_store_local_L2834_fn [(CVal.ptr o_instr_flags), a_refs, a_local, (CVal.ptr o_r)] h).exc = ((defaultCEnv "kill_local" [(CVal.ptr o_instr_flags), a_refs, a_local] h).2).exc))

theorem c_Python_flowgraph_c_store_local_L2834_thm : c_Python_flowgraph_c_store_local_L2834_spec := by unfold c_Python_flowgraph_c_store_local_L2834_spec c_Python_flowgraph_c_store_local_L2834_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:2843-2851` (`load_fast_push_block`). -/
def c_Python_flowgraph_c_load_fast_push_block_L2843_fn : CFunc :=
  { name := "load_fast_push_block"
    pyFile := "Python/flowgraph.c"
    lineStart := 2843
    lineEnd := 2851
    params := ["sp", "target", "start_depth"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .and (.binop .ge (.field (.var "target") "b_startdepth") (.int 0)) (.binop .eq (.field (.var "target") "b_startdepth") (.var "start_depth")))])) (.ifElse (.unop .not (.field (.var "target") "b_visited")) (.seq (.assignField (.var "target") "b_visited" (.int 1)) (.exprStmt (.var "target"))) .nop)) }

def c_Python_flowgraph_c_load_fast_push_block_L2843_spec : Prop :=
  ∀ (h : CHeap) (a_sp : CVal) (o_target : Nat) (a_start_depth : CVal),
    (((evalUnOp .not (h.fields o_target "b_visited"))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_load_fast_push_block_L2843_fn [a_sp, (CVal.ptr o_target), a_start_depth] h).fields o_target "b_visited" = (CVal.int 1) ∧ (∀ f' : String, f' ≠ "b_visited" → (callCFuncHeap c_Python_flowgraph_c_load_fast_push_block_L2843_fn [a_sp, (CVal.ptr o_target), a_start_depth] h).fields o_target f' = h.fields o_target f'))) ∧
    (((evalUnOp .not (h.fields o_target "b_visited"))).truthy = false → ((callCFuncHeap c_Python_flowgraph_c_load_fast_push_block_L2843_fn [a_sp, (CVal.ptr o_target), a_start_depth] h) = h))

theorem c_Python_flowgraph_c_load_fast_push_block_L2843_thm : c_Python_flowgraph_c_load_fast_push_block_L2843_spec := by unfold c_Python_flowgraph_c_load_fast_push_block_L2843_spec c_Python_flowgraph_c_load_fast_push_block_L2843_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:3183-3198` (`maybe_push`). -/
def c_Python_flowgraph_c_maybe_push_L3183_fn : CFunc :=
  { name := "maybe_push"
    pyFile := "Python/flowgraph.c"
    lineStart := 3183
    lineEnd := 3198
    params := ["b", "unsafe_mask", "sp"]
    body := (.seq (.assignLocal "both" (.binop .bor (.field (.var "b") "b_unsafe_locals_mask") (.var "unsafe_mask"))) (.ifElse (.binop .ne (.field (.var "b") "b_unsafe_locals_mask") (.var "both")) (.seq (.assignField (.var "b") "b_unsafe_locals_mask" (.var "both")) (.ifElse (.unop .not (.field (.var "b") "b_visited")) (.seq (.exprStmt (.var "b")) (.assignField (.var "b") "b_visited" (.int 1))) .nop)) .nop)) }

def c_Python_flowgraph_c_maybe_push_L3183_spec : Prop :=
  ∀ (h : CHeap) (o_b : Nat) (a_unsafe_mask : CVal) (a_sp : CVal),
    (((evalBinOp .ne (h.fields o_b "b_unsafe_locals_mask") (evalBinOp .bor (h.fields o_b "b_unsafe_locals_mask") a_unsafe_mask))).truthy = true → ((evalUnOp .not ((h.setField o_b "b_unsafe_locals_mask" (evalBinOp .bor (h.fields o_b "b_unsafe_locals_mask") a_unsafe_mask)).fields o_b "b_visited"))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_maybe_push_L3183_fn [(CVal.ptr o_b), a_unsafe_mask, a_sp] h).fields o_b "b_unsafe_locals_mask" = (evalBinOp .bor (h.fields o_b "b_unsafe_locals_mask") a_unsafe_mask) ∧ (callCFuncHeap c_Python_flowgraph_c_maybe_push_L3183_fn [(CVal.ptr o_b), a_unsafe_mask, a_sp] h).fields o_b "b_visited" = (CVal.int 1) ∧ (∀ f' : String, f' ≠ "b_unsafe_locals_mask" → f' ≠ "b_visited" → (callCFuncHeap c_Python_flowgraph_c_maybe_push_L3183_fn [(CVal.ptr o_b), a_unsafe_mask, a_sp] h).fields o_b f' = h.fields o_b f'))) ∧
    (((evalBinOp .ne (h.fields o_b "b_unsafe_locals_mask") (evalBinOp .bor (h.fields o_b "b_unsafe_locals_mask") a_unsafe_mask))).truthy = true → ((evalUnOp .not ((h.setField o_b "b_unsafe_locals_mask" (evalBinOp .bor (h.fields o_b "b_unsafe_locals_mask") a_unsafe_mask)).fields o_b "b_visited"))).truthy = false → ((callCFuncHeap c_Python_flowgraph_c_maybe_push_L3183_fn [(CVal.ptr o_b), a_unsafe_mask, a_sp] h).fields o_b "b_unsafe_locals_mask" = (evalBinOp .bor (h.fields o_b "b_unsafe_locals_mask") a_unsafe_mask) ∧ (∀ f' : String, f' ≠ "b_unsafe_locals_mask" → (callCFuncHeap c_Python_flowgraph_c_maybe_push_L3183_fn [(CVal.ptr o_b), a_unsafe_mask, a_sp] h).fields o_b f' = h.fields o_b f'))) ∧
    (((evalBinOp .ne (h.fields o_b "b_unsafe_locals_mask") (evalBinOp .bor (h.fields o_b "b_unsafe_locals_mask") a_unsafe_mask))).truthy = false → ((callCFuncHeap c_Python_flowgraph_c_maybe_push_L3183_fn [(CVal.ptr o_b), a_unsafe_mask, a_sp] h) = h))

theorem c_Python_flowgraph_c_maybe_push_L3183_thm : c_Python_flowgraph_c_maybe_push_L3183_spec := by unfold c_Python_flowgraph_c_maybe_push_L3183_spec c_Python_flowgraph_c_maybe_push_L3183_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:3740-3746` (`maybe_propagate_location`). -/
def c_Python_flowgraph_c_maybe_propagate_location_L3740_fn : CFunc :=
  { name := "maybe_propagate_location"
    pyFile := "Python/flowgraph.c"
    lineStart := 3740
    lineEnd := 3746
    params := ["b", "i", "loc"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .gt (.field (.var "b") "b_iused") (.var "i"))])) (.ifElse (.binop .eq (.field (.field (.index (.field (.var "b") "b_instr") (.var "i")) "i_loc") "lineno") (.field (.var "NO_LOCATION") "lineno")) (.assignField (.index (.field (.var "b") "b_instr") (.var "i")) "i_loc" (.var "loc")) .nop)) }

def c_Python_flowgraph_c_maybe_propagate_location_L3740_spec : Prop :=
  ∀ (h : CHeap) (o_b : Nat) (i_i : Int) (a_loc : CVal),
    (((evalBinOp .eq (fieldVal h (fieldVal h (indexVal h (h.fields o_b "b_instr") (CVal.int i_i)) "i_loc") "lineno") (fieldVal h CVal.null "lineno"))).truthy = true → ((callCFuncHeap c_Python_flowgraph_c_maybe_propagate_location_L3740_fn [(CVal.ptr o_b), (CVal.int i_i), a_loc] h).fields = ((setFieldVal h (indexVal h (h.fields o_b "b_instr") (CVal.int i_i)) "i_loc" a_loc)).fields ∧ (callCFuncHeap c_Python_flowgraph_c_maybe_propagate_location_L3740_fn [(CVal.ptr o_b), (CVal.int i_i), a_loc] h).exc = ((setFieldVal h (indexVal h (h.fields o_b "b_instr") (CVal.int i_i)) "i_loc" a_loc)).exc)) ∧
    (((evalBinOp .eq (fieldVal h (fieldVal h (indexVal h (h.fields o_b "b_instr") (CVal.int i_i)) "i_loc") "lineno") (fieldVal h CVal.null "lineno"))).truthy = false → ((callCFuncHeap c_Python_flowgraph_c_maybe_propagate_location_L3740_fn [(CVal.ptr o_b), (CVal.int i_i), a_loc] h) = h))

theorem c_Python_flowgraph_c_maybe_propagate_location_L3740_thm : c_Python_flowgraph_c_maybe_propagate_location_L3740_spec := by unfold c_Python_flowgraph_c_maybe_propagate_location_L3740_spec c_Python_flowgraph_c_maybe_propagate_location_L3740_fn; c_wp_ext

/-- Mirror of `Python/symtable.c:505-520` (`_PySymtable_Lookup`). -/
def c_Python_symtable_c__PySymtable_Lookup_L505_fn : CFunc :=
  { name := "_PySymtable_Lookup"
    pyFile := "Python/symtable.c"
    lineStart := 505
    lineEnd := 520
    params := ["st", "key"]
    body := (.seq (.callAssign "k" "PyLong_FromVoidPtr" [(.var "key")]) (.seq (.ifElse (.binop .eq (.var "k") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .eq (.call "PyDict_GetItemRef" [(.field (.var "st") "st_blocks"), (.var "k"), (.unop .addr (.var "v"))]) (.int 0)) (.exprStmt (.call "PyErr_SetString" [(.var "PyExc_KeyError"), (.str "unknown symbol table entry")])) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "k")])) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .or (.binop .eq (.var "v") (.int 0)) (.call "__cwp_Py_IS_TYPE" [(.var "v"), (.unop .addr (.var "PySTEntry_Type"))]))])) (.ret (.var "v"))))))) }

def c_Python_symtable_c__PySymtable_Lookup_L505_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_key : CVal),
    (((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c__PySymtable_Lookup_L505_fn [(CVal.ptr o_st), a_key] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_GetItemRef" [((defaultCEnv "PyLong_FromVoidPtr" [a_key] h).2.fields o_st "st_blocks"), (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).1, (evalUnOp .addr CVal.null)] (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).2).1 (CVal.int 0))).truthy = true → ((callCFuncHeap c_Python_symtable_c__PySymtable_Lookup_L505_fn [(CVal.ptr o_st), a_key] h).exc.isSome = true ∧ callCFuncRet c_Python_symtable_c__PySymtable_Lookup_L505_fn [(CVal.ptr o_st), a_key] h = CVal.null)) ∧
    (((evalBinOp .eq (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).1 (CVal.int 0))).truthy = false → ((evalBinOp .eq (defaultCEnv "PyDict_GetItemRef" [((defaultCEnv "PyLong_FromVoidPtr" [a_key] h).2.fields o_st "st_blocks"), (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).1, (evalUnOp .addr CVal.null)] (defaultCEnv "PyLong_FromVoidPtr" [a_key] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_symtable_c__PySymtable_Lookup_L505_fn [(CVal.ptr o_st), a_key] h = CVal.null))

theorem c_Python_symtable_c__PySymtable_Lookup_L505_thm : c_Python_symtable_c__PySymtable_Lookup_L505_spec := by unfold c_Python_symtable_c__PySymtable_Lookup_L505_spec c_Python_symtable_c__PySymtable_Lookup_L505_fn; c_wp_ext

/-- Mirror of `Python/symtable.c:1665-1678` (`symtable_add_def_ctx`). -/
def c_Python_symtable_c_symtable_add_def_ctx_L1665_fn : CFunc :=
  { name := "symtable_add_def_ctx"
    pyFile := "Python/symtable.c"
    lineStart := 1665
    lineEnd := 1678
    params := ["st", "name", "flag", "loc", "ctx"]
    body := (.seq (.assignLocal "write_mask" (.binop .bor (.binop .bor (.binop .shl (.int 2) (.int 1)) (.int 2)) (.binop .shl (.int 2) (.int 6)))) (.seq (.ifElse (.binop .and (.binop .band (.var "flag") (.var "write_mask")) (.unop .not (.call "check_name" [(.var "st"), (.var "name"), (.var "loc"), (.var "ctx")]))) (.ret (.int 0)) .nop) (.seq (.ifElse (.binop .and (.binop .band (.var "flag") (.binop .shl (.int 2) (.int 9))) (.binop .ne (.field (.field (.var "st") "st_cur") "ste_mangled_names") (.int 0))) (.ifElse (.binop .lt (.call "PySet_Add" [(.field (.field (.var "st") "st_cur") "ste_mangled_names"), (.var "name")]) (.int 0)) (.ret (.int 0)) .nop) .nop) (.ret (.call "symtable_add_def_helper" [(.var "st"), (.var "name"), (.var "flag"), (.field (.var "st") "st_cur"), (.var "loc")]))))) }

def c_Python_symtable_c_symtable_add_def_ctx_L1665_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_name : CVal) (a_flag : CVal) (a_loc : CVal) (a_ctx : CVal),
    (((evalBinOp .and (evalBinOp .band a_flag (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (CVal.int 2) (CVal.int 1)) (CVal.int 2)) (evalBinOp .shl (CVal.int 2) (CVal.int 6)))) (evalUnOp .not (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).1))).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_add_def_ctx_L1665_fn [(CVal.ptr o_st), a_name, a_flag, a_loc, a_ctx] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .band a_flag (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (CVal.int 2) (CVal.int 1)) (CVal.int 2)) (evalBinOp .shl (CVal.int 2) (CVal.int 6)))) (evalUnOp .not (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).1))).truthy = false → ((evalBinOp .and (evalBinOp .band a_flag (evalBinOp .shl (CVal.int 2) (CVal.int 9))) (evalBinOp .ne (fieldVal (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2 ((defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2.fields o_st "st_cur") "ste_mangled_names") (CVal.int 0)))).truthy = true → ((evalBinOp .lt (defaultCEnv "PySet_Add" [(fieldVal (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2 ((defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2.fields o_st "st_cur") "ste_mangled_names"), a_name] (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_add_def_ctx_L1665_fn [(CVal.ptr o_st), a_name, a_flag, a_loc, a_ctx] h = (CVal.int 0))) ∧
    (((evalBinOp .and (evalBinOp .band a_flag (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (CVal.int 2) (CVal.int 1)) (CVal.int 2)) (evalBinOp .shl (CVal.int 2) (CVal.int 6)))) (evalUnOp .not (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).1))).truthy = false → ((evalBinOp .and (evalBinOp .band a_flag (evalBinOp .shl (CVal.int 2) (CVal.int 9))) (evalBinOp .ne (fieldVal (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2 ((defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2.fields o_st "st_cur") "ste_mangled_names") (CVal.int 0)))).truthy = true → ((evalBinOp .lt (defaultCEnv "PySet_Add" [(fieldVal (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2 ((defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2.fields o_st "st_cur") "ste_mangled_names"), a_name] (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_add_def_ctx_L1665_fn [(CVal.ptr o_st), a_name, a_flag, a_loc, a_ctx] h = (defaultCEnv "symtable_add_def_helper" [(CVal.ptr o_st), a_name, a_flag, ((defaultCEnv "PySet_Add" [(fieldVal (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2 ((defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2.fields o_st "st_cur") "ste_mangled_names"), a_name] (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2).2.fields o_st "st_cur"), a_loc] (defaultCEnv "PySet_Add" [(fieldVal (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2 ((defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2.fields o_st "st_cur") "ste_mangled_names"), a_name] (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2).2).1)) ∧
    (((evalBinOp .and (evalBinOp .band a_flag (evalBinOp .bor (evalBinOp .bor (evalBinOp .shl (CVal.int 2) (CVal.int 1)) (CVal.int 2)) (evalBinOp .shl (CVal.int 2) (CVal.int 6)))) (evalUnOp .not (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).1))).truthy = false → ((evalBinOp .and (evalBinOp .band a_flag (evalBinOp .shl (CVal.int 2) (CVal.int 9))) (evalBinOp .ne (fieldVal (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2 ((defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2.fields o_st "st_cur") "ste_mangled_names") (CVal.int 0)))).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_add_def_ctx_L1665_fn [(CVal.ptr o_st), a_name, a_flag, a_loc, a_ctx] h = (defaultCEnv "symtable_add_def_helper" [(CVal.ptr o_st), a_name, a_flag, ((defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2.fields o_st "st_cur"), a_loc] (defaultCEnv "check_name" [(CVal.ptr o_st), a_name, a_loc, a_ctx] h).2).1))

theorem c_Python_symtable_c_symtable_add_def_ctx_L1665_thm : c_Python_symtable_c_symtable_add_def_ctx_L1665_spec := by unfold c_Python_symtable_c_symtable_add_def_ctx_L1665_spec c_Python_symtable_c_symtable_add_def_ctx_L1665_fn; c_wp_ext

/-- Mirror of `Python/symtable.c:1911-1916` (`maybe_set_ste_coroutine_for_module`). -/
def c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_fn : CFunc :=
  { name := "maybe_set_ste_coroutine_for_module"
    pyFile := "Python/symtable.c"
    lineStart := 1911
    lineEnd := 1916
    params := ["st", "s"]
    body := (.ifElse (.call "allows_top_level_await" [(.var "st")]) (.assignField (.field (.var "st") "st_cur") "ste_coroutine" (.int 1)) .nop) }

def c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_s : CVal),
    (((defaultCEnv "allows_top_level_await" [(CVal.ptr o_st)] h).1).truthy = true → ((callCFuncHeap c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_fn [(CVal.ptr o_st), a_s] h).fields = ((setFieldVal (defaultCEnv "allows_top_level_await" [(CVal.ptr o_st)] h).2 ((defaultCEnv "allows_top_level_await" [(CVal.ptr o_st)] h).2.fields o_st "st_cur") "ste_coroutine" (CVal.int 1))).fields ∧ (callCFuncHeap c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_fn [(CVal.ptr o_st), a_s] h).exc = ((setFieldVal (defaultCEnv "allows_top_level_await" [(CVal.ptr o_st)] h).2 ((defaultCEnv "allows_top_level_await" [(CVal.ptr o_st)] h).2.fields o_st "st_cur") "ste_coroutine" (CVal.int 1))).exc)) ∧
    (((defaultCEnv "allows_top_level_await" [(CVal.ptr o_st)] h).1).truthy = false → ((callCFuncHeap c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_fn [(CVal.ptr o_st), a_s] h).fields = ((defaultCEnv "allows_top_level_await" [(CVal.ptr o_st)] h).2).fields ∧ (callCFuncHeap c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_fn [(CVal.ptr o_st), a_s] h).exc = ((defaultCEnv "allows_top_level_await" [(CVal.ptr o_st)] h).2).exc))

theorem c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_thm : c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_spec := by unfold c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_spec c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_fn; c_wp_ext

/-- Mirror of `Python/symtable.c:2849-2860` (`symtable_implicit_arg`). -/
def c_Python_symtable_c_symtable_implicit_arg_L2849_fn : CFunc :=
  { name := "symtable_implicit_arg"
    pyFile := "Python/symtable.c"
    lineStart := 2849
    lineEnd := 2860
    params := ["st", "pos"]
    body := (.seq (.callAssign "id" "PyUnicode_FromFormat" [(.str ".%d"), (.var "pos")]) (.seq (.ifElse (.binop .eq (.var "id") (.int 0)) (.ret (.int 0)) .nop) (.seq (.ifElse (.unop .not (.call "symtable_add_def" [(.var "st"), (.var "id"), (.binop .shl (.int 2) (.int 1)), (.field (.field (.var "st") "st_cur") "ste_loc")])) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) (.ret (.int 0))) .nop) (.seq (.exprStmt (.call "__cwp_Py_DECREF" [(.var "id")])) (.ret (.int 1)))))) }

def c_Python_symtable_c_symtable_implicit_arg_L2849_spec : Prop :=
  ∀ (h : CHeap) (o_st : Nat) (a_pos : CVal),
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_implicit_arg_L2849_fn [(CVal.ptr o_st), a_pos] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).1 (CVal.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "symtable_add_def" [(CVal.ptr o_st), (defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).1, (evalBinOp .shl (CVal.int 2) (CVal.int 1)), (fieldVal (defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).2 ((defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).2.fields o_st "st_cur") "ste_loc")] (defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).2).1)).truthy = true → (callCFuncRet c_Python_symtable_c_symtable_implicit_arg_L2849_fn [(CVal.ptr o_st), a_pos] h = (CVal.int 0))) ∧
    (((evalBinOp .eq (defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).1 (CVal.int 0))).truthy = false → ((evalUnOp .not (defaultCEnv "symtable_add_def" [(CVal.ptr o_st), (defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).1, (evalBinOp .shl (CVal.int 2) (CVal.int 1)), (fieldVal (defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).2 ((defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).2.fields o_st "st_cur") "ste_loc")] (defaultCEnv "PyUnicode_FromFormat" [(CVal.str ".%d"), a_pos] h).2).1)).truthy = false → (callCFuncRet c_Python_symtable_c_symtable_implicit_arg_L2849_fn [(CVal.ptr o_st), a_pos] h = (CVal.int 1)))

theorem c_Python_symtable_c_symtable_implicit_arg_L2849_thm : c_Python_symtable_c_symtable_implicit_arg_L2849_spec := by unfold c_Python_symtable_c_symtable_implicit_arg_L2849_spec c_Python_symtable_c_symtable_implicit_arg_L2849_fn; c_wp_ext

/-- Mirror of `Python/symtable.c:3180-3185` (`symtable_visit_genexp`). -/
def c_Python_symtable_c_symtable_visit_genexp_L3180_fn : CFunc :=
  { name := "symtable_visit_genexp"
    pyFile := "Python/symtable.c"
    lineStart := 3180
    lineEnd := 3185
    params := ["st", "e"]
    body := (.ret (.call "symtable_handle_comprehension" [(.var "st"), (.var "e"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_anon_genexpr") "_ascii") "ob_base")), (.field (.field (.field (.var "e") "v") "GeneratorExp") "generators"), (.field (.field (.field (.var "e") "v") "GeneratorExp") "elt"), (.int 0)])) }

def c_Python_symtable_c_symtable_visit_genexp_L3180_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_e : Nat),
    callCFuncRet c_Python_symtable_c_symtable_visit_genexp_L3180_fn [a_st, (CVal.ptr o_e)] h = (defaultCEnv "symtable_handle_comprehension" [a_st, (CVal.ptr o_e), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_anon_genexpr") "_ascii") "ob_base")), (fieldVal h (fieldVal h (h.fields o_e "v") "GeneratorExp") "generators"), (fieldVal h (fieldVal h (h.fields o_e "v") "GeneratorExp") "elt"), (CVal.int 0)] h).1

theorem c_Python_symtable_c_symtable_visit_genexp_L3180_thm : c_Python_symtable_c_symtable_visit_genexp_L3180_spec := by unfold c_Python_symtable_c_symtable_visit_genexp_L3180_spec c_Python_symtable_c_symtable_visit_genexp_L3180_fn; c_wp_ext

/-- Mirror of `Python/symtable.c:3188-3193` (`symtable_visit_listcomp`). -/
def c_Python_symtable_c_symtable_visit_listcomp_L3188_fn : CFunc :=
  { name := "symtable_visit_listcomp"
    pyFile := "Python/symtable.c"
    lineStart := 3188
    lineEnd := 3193
    params := ["st", "e"]
    body := (.ret (.call "symtable_handle_comprehension" [(.var "st"), (.var "e"), (.unop .addr (.field (.field (.field (.field (.field (.field (.field (.var "_PyRuntime") "static_objects") "singletons") "strings") "literals") "_py_anon_listcomp") "_ascii") "ob_base")), (.field (.field (.field (.var "e") "v") "ListComp") "generators"), (.field (.field (.field (.var "e") "v") "ListComp") "elt"), (.int 0)])) }

def c_Python_symtable_c_symtable_visit_listcomp_L3188_spec : Prop :=
  ∀ (h : CHeap) (a_st : CVal) (o_e : Nat),
    callCFuncRet c_Python_symtable_c_symtable_visit_listcomp_L3188_fn [a_st, (CVal.ptr o_e)] h = (defaultCEnv "symtable_handle_comprehension" [a_st, (CVal.ptr o_e), (evalUnOp .addr (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h (fieldVal h CVal.null "static_objects") "singletons") "strings") "literals") "_py_anon_listcomp") "_ascii") "ob_base")), (fieldVal h (fieldVal h (h.fields o_e "v") "ListComp") "generators"), (fieldVal h (fieldVal h (h.fields o_e "v") "ListComp") "elt"), (CVal.int 0)] h).1

theorem c_Python_symtable_c_symtable_visit_listcomp_L3188_thm : c_Python_symtable_c_symtable_visit_listcomp_L3188_spec := by unfold c_Python_symtable_c_symtable_visit_listcomp_L3188_spec c_Python_symtable_c_symtable_visit_listcomp_L3188_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:345-351` (`cfg_builder_use_next_block`). -/
def c_Python_flowgraph_c_cfg_builder_use_next_block_L345_fn : CFunc :=
  { name := "cfg_builder_use_next_block"
    pyFile := "Python/flowgraph.c"
    lineStart := 345
    lineEnd := 351
    params := ["g", "block"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.binop .ne (.var "block") (.int 0))])) (.seq (.assignField (.field (.var "g") "g_curblock") "b_next" (.var "block")) (.seq (.assignField (.var "g") "g_curblock" (.var "block")) (.ret (.var "block"))))) }

def c_Python_flowgraph_c_cfg_builder_use_next_block_L345_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat) (a_block : CVal),
    callCFuncRet c_Python_flowgraph_c_cfg_builder_use_next_block_L345_fn [(CVal.ptr o_g), a_block] h = a_block

theorem c_Python_flowgraph_c_cfg_builder_use_next_block_L345_thm : c_Python_flowgraph_c_cfg_builder_use_next_block_L345_spec := by unfold c_Python_flowgraph_c_cfg_builder_use_next_block_L345_spec c_Python_flowgraph_c_cfg_builder_use_next_block_L345_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:354-357` (`basicblock_exits_scope`). -/
def c_Python_flowgraph_c_basicblock_exits_scope_L354_fn : CFunc :=
  { name := "basicblock_exits_scope"
    pyFile := "Python/flowgraph.c"
    lineStart := 354
    lineEnd := 357
    params := ["b"]
    body := (.seq (.callAssign "last" "basicblock_last_instr" [(.var "b")]) (.ret (.binop .and (.var "last") (.binop .or (.binop .or (.binop .eq (.field (.var "last") "i_opcode") (.int 33)) (.binop .eq (.field (.var "last") "i_opcode") (.int 103))) (.binop .eq (.field (.var "last") "i_opcode") (.int 104)))))) }

def c_Python_flowgraph_c_basicblock_exits_scope_L354_spec : Prop :=
  ∀ (h : CHeap) (a_b : CVal),
    callCFuncRet c_Python_flowgraph_c_basicblock_exits_scope_L354_fn [a_b] h = (evalBinOp .and (defaultCEnv "basicblock_last_instr" [a_b] h).1 (evalBinOp .or (evalBinOp .or (evalBinOp .eq (fieldVal (defaultCEnv "basicblock_last_instr" [a_b] h).2 (defaultCEnv "basicblock_last_instr" [a_b] h).1 "i_opcode") (CVal.int 33)) (evalBinOp .eq (fieldVal (defaultCEnv "basicblock_last_instr" [a_b] h).2 (defaultCEnv "basicblock_last_instr" [a_b] h).1 "i_opcode") (CVal.int 103))) (evalBinOp .eq (fieldVal (defaultCEnv "basicblock_last_instr" [a_b] h).2 (defaultCEnv "basicblock_last_instr" [a_b] h).1 "i_opcode") (CVal.int 104))))

theorem c_Python_flowgraph_c_basicblock_exits_scope_L354_thm : c_Python_flowgraph_c_basicblock_exits_scope_L354_spec := by unfold c_Python_flowgraph_c_basicblock_exits_scope_L354_spec c_Python_flowgraph_c_basicblock_exits_scope_L354_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:425-435` (`init_cfg_builder`). -/
def c_Python_flowgraph_c_init_cfg_builder_L425_fn : CFunc :=
  { name := "init_cfg_builder"
    pyFile := "Python/flowgraph.c"
    lineStart := 425
    lineEnd := 435
    params := ["g"]
    body := (.seq (.assignField (.var "g") "g_block_list" (.int 0)) (.seq (.callAssign "block" "cfg_builder_new_block" [(.var "g")]) (.seq (.ifElse (.binop .eq (.var "block") (.int 0)) (.ret (.unop .neg (.int 1))) .nop) (.seq (.assignField (.var "g") "g_curblock" (.var "block")) (.seq (.assignField (.var "g") "g_current_label" (.opaque "compound_lit" [])) (.ret (.int 0))))))) }

def c_Python_flowgraph_c_init_cfg_builder_L425_spec : Prop :=
  ∀ (h : CHeap) (o_g : Nat),
    (((evalBinOp .eq (defaultCEnv "cfg_builder_new_block" [(CVal.ptr o_g)] (h.setField o_g "g_block_list" (CVal.int 0))).1 (CVal.int 0))).truthy = true → (callCFuncRet c_Python_flowgraph_c_init_cfg_builder_L425_fn [(CVal.ptr o_g)] h = (evalUnOp .neg (CVal.int 1)))) ∧
    (((evalBinOp .eq (defaultCEnv "cfg_builder_new_block" [(CVal.ptr o_g)] (h.setField o_g "g_block_list" (CVal.int 0))).1 (CVal.int 0))).truthy = false → (callCFuncRet c_Python_flowgraph_c_init_cfg_builder_L425_fn [(CVal.ptr o_g)] h = (CVal.int 0)))

theorem c_Python_flowgraph_c_init_cfg_builder_L425_thm : c_Python_flowgraph_c_init_cfg_builder_L425_spec := by unfold c_Python_flowgraph_c_init_cfg_builder_L425_spec c_Python_flowgraph_c_init_cfg_builder_L425_fn; c_wp_ext

/-- Mirror of `Python/flowgraph.c:707-717` (`push_except_block`). -/
def c_Python_flowgraph_c_push_except_block_L707_fn : CFunc :=
  { name := "push_except_block"
    pyFile := "Python/flowgraph.c"
    lineStart := 707
    lineEnd := 717
    params := ["stack", "setup"]
    body := (.seq (.exprStmt (.call "__cwp_assert" [(.call "is_block_push" [(.var "setup")])])) (.seq (.assignLocal "opcode" (.field (.var "setup") "i_opcode")) (.seq (.assignLocal "target" (.field (.var "setup") "i_target")) (.seq (.ifElse (.binop .or (.binop .eq (.var "opcode") (.int 265)) (.binop .eq (.var "opcode") (.int 263))) (.assignField (.var "target") "b_preserve_lasti" (.int 1)) .nop) (.seq (.exprStmt (.call "__cwp_assert" [(.binop .le (.field (.var "stack") "depth") (.int 21))])) (.seq (.assignIndex (.field (.var "stack") "handlers") (.binop .add (.field (.var "stack") "depth") (.int 1)) (.var "target")) (.ret (.var "target")))))))) }

def c_Python_flowgraph_c_push_except_block_L707_spec : Prop :=
  ∀ (h : CHeap) (o_stack : Nat) (o_setup : Nat),
    (((evalBinOp .or (evalBinOp .eq ((defaultCEnv "is_block_push" [(CVal.ptr o_setup)] h).2.fields o_setup "i_opcode") (CVal.int 265)) (evalBinOp .eq ((defaultCEnv "is_block_push" [(CVal.ptr o_setup)] h).2.fields o_setup "i_opcode") (CVal.int 263)))).truthy = true → (callCFuncRet c_Python_flowgraph_c_push_except_block_L707_fn [(CVal.ptr o_stack), (CVal.ptr o_setup)] h = ((defaultCEnv "is_block_push" [(CVal.ptr o_setup)] h).2.fields o_setup "i_target"))) ∧
    (((evalBinOp .or (evalBinOp .eq ((defaultCEnv "is_block_push" [(CVal.ptr o_setup)] h).2.fields o_setup "i_opcode") (CVal.int 265)) (evalBinOp .eq ((defaultCEnv "is_block_push" [(CVal.ptr o_setup)] h).2.fields o_setup "i_opcode") (CVal.int 263)))).truthy = false → (callCFuncRet c_Python_flowgraph_c_push_except_block_L707_fn [(CVal.ptr o_stack), (CVal.ptr o_setup)] h = ((defaultCEnv "is_block_push" [(CVal.ptr o_setup)] h).2.fields o_setup "i_target")))

theorem c_Python_flowgraph_c_push_except_block_L707_thm : c_Python_flowgraph_c_push_except_block_L707_spec := by unfold c_Python_flowgraph_c_push_except_block_L707_spec c_Python_flowgraph_c_push_except_block_L707_fn; c_wp_ext

def entries : List Entry := [
  { id := "c-wp-Objects-descrobject-c-mappingproxy-keys-L1131"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_keys"]
    statement := "mappingproxy_keys satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1131-1135"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_keys_L1131_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_keys_L1131_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-values-L1138"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_values"]
    statement := "mappingproxy_values satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1138-1142"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_values_L1138_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_values_L1138_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-items-L1145"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_items"]
    statement := "mappingproxy_items satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1145-1149"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_items_L1145_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_items_L1145_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-copy-L1152"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_copy"]
    statement := "mappingproxy_copy satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1152-1156"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_copy_L1152_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_copy_L1152_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-reversed-L1159"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_reversed"]
    statement := "mappingproxy_reversed satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1159-1163"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_reversed_L1159_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_reversed_L1159_thm },
  { id := "c-wp-Objects-descrobject-c-wrapper-repr-L1383"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapper_repr"]
    statement := "wrapper_repr satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1383-1390"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapper_repr_L1383_spec
    thm := some ``c_Objects_descrobject_c_wrapper_repr_L1383_thm },
  { id := "c-wp-Objects-descrobject-c-wrapper-doc-L1427"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapper_doc"]
    statement := "wrapper_doc satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1427-1431"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapper_doc_L1427_spec
    thm := some ``c_Objects_descrobject_c_wrapper_doc_L1427_thm },
  { id := "c-wp-Objects-descrobject-c-wrapper-text-signature-L1434"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapper_text_signature"]
    statement := "wrapper_text_signature satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:1434-1439"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapper_text_signature_L1434_spec
    thm := some ``c_Objects_descrobject_c_wrapper_text_signature_L1434_thm },
  { id := "c-wp-Objects-descrobject-c-PyWrapper-New-L1512"
    pyFile := "Objects/descrobject.c"
    pyFns := ["PyWrapper_New"]
    statement := "PyWrapper_New satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:1512-1529"
    status := .proven
    prop := ``c_Objects_descrobject_c_PyWrapper_New_L1512_spec
    thm := some ``c_Objects_descrobject_c_PyWrapper_New_L1512_thm },
  { id := "c-wp-Objects-descrobject-c-property-name-L1671"
    pyFile := "Objects/descrobject.c"
    pyFns := ["property_name"]
    statement := "property_name satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:1671-1682"
    status := .proven
    prop := ``c_Objects_descrobject_c_property_name_L1671_spec
    thm := some ``c_Objects_descrobject_c_property_name_L1671_thm },
  { id := "c-wp-Objects-descrobject-c-getset-set-L243"
    pyFile := "Objects/descrobject.c"
    pyFns := ["getset_set"]
    statement := "getset_set satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:243-259"
    status := .proven
    prop := ``c_Objects_descrobject_c_getset_set_L243_spec
    thm := some ``c_Objects_descrobject_c_getset_set_L243_thm },
  { id := "c-wp-Objects-descrobject-c-wrapperdescr-raw-call-L515"
    pyFile := "Objects/descrobject.c"
    pyFns := ["wrapperdescr_raw_call"]
    statement := "wrapperdescr_raw_call satisfies exact postconditions on all 3 branch path(s)"
    source := "Objects/descrobject.c:515-533"
    status := .proven
    prop := ``c_Objects_descrobject_c_wrapperdescr_raw_call_L515_spec
    thm := some ``c_Objects_descrobject_c_wrapperdescr_raw_call_L515_thm },
  { id := "c-wp-Objects-descrobject-c-method-get-text-signature-L584"
    pyFile := "Objects/descrobject.c"
    pyFns := ["method_get_text_signature"]
    statement := "method_get_text_signature satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Objects/descrobject.c:584-590"
    status := .proven
    prop := ``c_Objects_descrobject_c_method_get_text_signature_L584_spec
    thm := some ``c_Objects_descrobject_c_method_get_text_signature_L584_thm },
  { id := "c-wp-Objects-descrobject-c-member-get-doc-L656"
    pyFile := "Objects/descrobject.c"
    pyFns := ["member_get_doc"]
    statement := "member_get_doc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:656-663"
    status := .proven
    prop := ``c_Objects_descrobject_c_member_get_doc_L656_spec
    thm := some ``c_Objects_descrobject_c_member_get_doc_L656_thm },
  { id := "c-wp-Objects-descrobject-c-getset-get-doc-L672"
    pyFile := "Objects/descrobject.c"
    pyFns := ["getset_get_doc"]
    statement := "getset_get_doc satisfies exact postconditions on all 2 branch path(s)"
    source := "Objects/descrobject.c:672-679"
    status := .proven
    prop := ``c_Objects_descrobject_c_getset_get_doc_L672_spec
    thm := some ``c_Objects_descrobject_c_getset_get_doc_L672_thm },
  { id := "c-wp-Objects-descrobject-c-mappingproxy-or-L1065"
    pyFile := "Objects/descrobject.c"
    pyFns := ["mappingproxy_or"]
    statement := "mappingproxy_or satisfies exact postconditions on all 4 branch path(s)"
    source := "Objects/descrobject.c:1065-1074"
    status := .proven
    prop := ``c_Objects_descrobject_c_mappingproxy_or_L1065_spec
    thm := some ``c_Objects_descrobject_c_mappingproxy_or_L1065_thm },
  { id := "c-wp-Python-flowgraph-c-const-folding-safe-mod-L1880"
    pyFile := "Python/flowgraph.c"
    pyFns := ["const_folding_safe_mod"]
    statement := "const_folding_safe_mod satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:1880-1887"
    status := .proven
    prop := ``c_Python_flowgraph_c_const_folding_safe_mod_L1880_spec
    thm := some ``c_Python_flowgraph_c_const_folding_safe_mod_L1880_thm },
  { id := "c-wp-Python-flowgraph-c-eval-const-unaryop-L1993"
    pyFile := "Python/flowgraph.c"
    pyFns := ["eval_const_unaryop"]
    statement := "eval_const_unaryop satisfies exact postconditions on all 8 branch path(s)"
    source := "Python/flowgraph.c:1993-2032"
    status := .proven
    prop := ``c_Python_flowgraph_c_eval_const_unaryop_L1993_spec
    thm := some ``c_Python_flowgraph_c_eval_const_unaryop_L1993_thm },
  { id := "c-wp-Python-flowgraph-c-ref-stack-pop-L2770"
    pyFile := "Python/flowgraph.c"
    pyFns := ["ref_stack_pop"]
    statement := "ref_stack_pop satisfies its exact straight-line postcondition (3 clause(s))"
    source := "Python/flowgraph.c:2770-2776"
    status := .proven
    prop := ``c_Python_flowgraph_c_ref_stack_pop_L2770_spec
    thm := some ``c_Python_flowgraph_c_ref_stack_pop_L2770_thm },
  { id := "c-wp-Python-flowgraph-c-ref-stack-swap-top-L2779"
    pyFile := "Python/flowgraph.c"
    pyFns := ["ref_stack_swap_top"]
    statement := "ref_stack_swap_top satisfies its exact straight-line postcondition (2 clause(s))"
    source := "Python/flowgraph.c:2779-2786"
    status := .proven
    prop := ``c_Python_flowgraph_c_ref_stack_swap_top_L2779_spec
    thm := some ``c_Python_flowgraph_c_ref_stack_swap_top_L2779_thm },
  { id := "c-wp-Python-flowgraph-c-ref-stack-fini-L2802"
    pyFile := "Python/flowgraph.c"
    pyFns := ["ref_stack_fini"]
    statement := "ref_stack_fini satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:2802-2810"
    status := .proven
    prop := ``c_Python_flowgraph_c_ref_stack_fini_L2802_spec
    thm := some ``c_Python_flowgraph_c_ref_stack_fini_L2802_thm },
  { id := "c-wp-Python-flowgraph-c-store-local-L2834"
    pyFile := "Python/flowgraph.c"
    pyFns := ["store_local"]
    statement := "store_local satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:2834-2840"
    status := .proven
    prop := ``c_Python_flowgraph_c_store_local_L2834_spec
    thm := some ``c_Python_flowgraph_c_store_local_L2834_thm },
  { id := "c-wp-Python-flowgraph-c-load-fast-push-block-L2843"
    pyFile := "Python/flowgraph.c"
    pyFns := ["load_fast_push_block"]
    statement := "load_fast_push_block satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:2843-2851"
    status := .proven
    prop := ``c_Python_flowgraph_c_load_fast_push_block_L2843_spec
    thm := some ``c_Python_flowgraph_c_load_fast_push_block_L2843_thm },
  { id := "c-wp-Python-flowgraph-c-maybe-push-L3183"
    pyFile := "Python/flowgraph.c"
    pyFns := ["maybe_push"]
    statement := "maybe_push satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/flowgraph.c:3183-3198"
    status := .proven
    prop := ``c_Python_flowgraph_c_maybe_push_L3183_spec
    thm := some ``c_Python_flowgraph_c_maybe_push_L3183_thm },
  { id := "c-wp-Python-flowgraph-c-maybe-propagate-location-L3740"
    pyFile := "Python/flowgraph.c"
    pyFns := ["maybe_propagate_location"]
    statement := "maybe_propagate_location satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:3740-3746"
    status := .proven
    prop := ``c_Python_flowgraph_c_maybe_propagate_location_L3740_spec
    thm := some ``c_Python_flowgraph_c_maybe_propagate_location_L3740_thm },
  { id := "c-wp-Python-symtable-c-PySymtable-Lookup-L505"
    pyFile := "Python/symtable.c"
    pyFns := ["_PySymtable_Lookup"]
    statement := "_PySymtable_Lookup satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/symtable.c:505-520"
    status := .proven
    prop := ``c_Python_symtable_c__PySymtable_Lookup_L505_spec
    thm := some ``c_Python_symtable_c__PySymtable_Lookup_L505_thm },
  { id := "c-wp-Python-symtable-c-symtable-add-def-ctx-L1665"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_add_def_ctx"]
    statement := "symtable_add_def_ctx satisfies exact postconditions on all 4 branch path(s)"
    source := "Python/symtable.c:1665-1678"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_add_def_ctx_L1665_spec
    thm := some ``c_Python_symtable_c_symtable_add_def_ctx_L1665_thm },
  { id := "c-wp-Python-symtable-c-maybe-set-ste-coroutine-for-module-L1911"
    pyFile := "Python/symtable.c"
    pyFns := ["maybe_set_ste_coroutine_for_module"]
    statement := "maybe_set_ste_coroutine_for_module satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/symtable.c:1911-1916"
    status := .proven
    prop := ``c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_spec
    thm := some ``c_Python_symtable_c_maybe_set_ste_coroutine_for_module_L1911_thm },
  { id := "c-wp-Python-symtable-c-symtable-implicit-arg-L2849"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_implicit_arg"]
    statement := "symtable_implicit_arg satisfies exact postconditions on all 3 branch path(s)"
    source := "Python/symtable.c:2849-2860"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_implicit_arg_L2849_spec
    thm := some ``c_Python_symtable_c_symtable_implicit_arg_L2849_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-genexp-L3180"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_genexp"]
    statement := "symtable_visit_genexp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/symtable.c:3180-3185"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_genexp_L3180_spec
    thm := some ``c_Python_symtable_c_symtable_visit_genexp_L3180_thm },
  { id := "c-wp-Python-symtable-c-symtable-visit-listcomp-L3188"
    pyFile := "Python/symtable.c"
    pyFns := ["symtable_visit_listcomp"]
    statement := "symtable_visit_listcomp satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/symtable.c:3188-3193"
    status := .proven
    prop := ``c_Python_symtable_c_symtable_visit_listcomp_L3188_spec
    thm := some ``c_Python_symtable_c_symtable_visit_listcomp_L3188_thm },
  { id := "c-wp-Python-flowgraph-c-cfg-builder-use-next-block-L345"
    pyFile := "Python/flowgraph.c"
    pyFns := ["cfg_builder_use_next_block"]
    statement := "cfg_builder_use_next_block satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/flowgraph.c:345-351"
    status := .proven
    prop := ``c_Python_flowgraph_c_cfg_builder_use_next_block_L345_spec
    thm := some ``c_Python_flowgraph_c_cfg_builder_use_next_block_L345_thm },
  { id := "c-wp-Python-flowgraph-c-basicblock-exits-scope-L354"
    pyFile := "Python/flowgraph.c"
    pyFns := ["basicblock_exits_scope"]
    statement := "basicblock_exits_scope satisfies its exact straight-line postcondition (1 clause(s))"
    source := "Python/flowgraph.c:354-357"
    status := .proven
    prop := ``c_Python_flowgraph_c_basicblock_exits_scope_L354_spec
    thm := some ``c_Python_flowgraph_c_basicblock_exits_scope_L354_thm },
  { id := "c-wp-Python-flowgraph-c-init-cfg-builder-L425"
    pyFile := "Python/flowgraph.c"
    pyFns := ["init_cfg_builder"]
    statement := "init_cfg_builder satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:425-435"
    status := .proven
    prop := ``c_Python_flowgraph_c_init_cfg_builder_L425_spec
    thm := some ``c_Python_flowgraph_c_init_cfg_builder_L425_thm },
  { id := "c-wp-Python-flowgraph-c-push-except-block-L707"
    pyFile := "Python/flowgraph.c"
    pyFns := ["push_except_block"]
    statement := "push_except_block satisfies exact postconditions on all 2 branch path(s)"
    source := "Python/flowgraph.c:707-717"
    status := .proven
    prop := ``c_Python_flowgraph_c_push_except_block_L707_spec
    thm := some ``c_Python_flowgraph_c_push_except_block_L707_thm }
]

end PyLean.CWP.CWave20f
